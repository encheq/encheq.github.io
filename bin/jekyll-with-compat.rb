# Ruby 3.2+ removed Object#tainted?/#untaint, but the liquid/jekyll gem
# versions pinned by github-pages (to match GitHub's own build servers)
# still call them. Restoring no-op versions here only affects local runs
# invoked through this wrapper; it has no effect on GitHub's own build.
unless Object.method_defined?(:tainted?)
  class Object
    def tainted?
      false
    end

    def untaint
      self
    end
  end
end

load Gem.bin_path("jekyll", "jekyll")
