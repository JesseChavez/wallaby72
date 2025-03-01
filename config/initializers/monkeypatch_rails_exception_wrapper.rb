
unless RUBY_PLATFORM == 'java'
  # This monkey patch is not needed for not java platform
  return
end

module ActionDispatch
  class ExceptionWrapper
    private
    def build_backtrace
      built_methods = {}

      ActionView::PathRegistry.all_resolvers.each do |resolver|
        resolver.built_templates.each do |template|
          built_methods[template.method_name] = template
        end
      end

      # Below line is required for java platform, native java exceptions don't
      # define :backtrace_locations
      return [] unless @exception&.respond_to?(:backtrace_locations)

      (@exception.backtrace_locations || []).map do |loc|
        if built_methods.key?(loc.label.to_s)
          thread_backtrace_location = if loc.respond_to?(:__getobj__)
            loc.__getobj__
          else
            loc
          end
          SourceMapLocation.new(thread_backtrace_location, built_methods[loc.label.to_s])
        else
          loc
        end
      end
    end
  end
end

# This constant is defined only in CRuby
module RubyVM
  class AbstractSyntaxTree
  end
end
