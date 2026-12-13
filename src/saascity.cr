# Crystal utilities for auditing SaaS landing page launch readiness
# (Open Graph metadata, canonical tags, AI crawler robots.txt directives)
# and interacting with [SaaSCity](https://saascity.io).
#
# Companion resources:
# - [SaaSCity Directory & Launch Platform](https://saascity.io)
# - [Best SaaS Directories Benchmark](https://saascity.io/best-saas-directories)
# - [SaaSCity Keyless MCP Server](https://saascity.io/mcp)
# - [Free Technical SEO Tools](https://saascity.io/free-tools)
module SaaSCity
  VERSION  = "0.1.0"
  BASE_URL = "https://saascity.io"
  MCP_URL  = "https://saascity.io/api/mcp"

  # Result of auditing an HTML document for pre-launch SEO essentials.
  record ReadinessAudit,
    has_title : Bool,
    has_meta_description : Bool,
    has_canonical : Bool,
    has_og_title : Bool,
    has_og_image : Bool,
    has_json_ld : Bool,
    score : Int32

  # Audits raw HTML markup for core pre-launch technical SEO and Open Graph signals.
  # See [SaaSCity Free Tools](https://saascity.io/free-tools) for full online checks.
  def self.audit_html(html : String) : ReadinessAudit
    lower = html.downcase
    has_title = lower.includes?("<title>") && lower.includes?("</title>")
    has_desc = lower.includes?("name=\"description\"") || lower.includes?("name='description'")
    has_canon = lower.includes?("rel=\"canonical\"") || lower.includes?("rel='canonical'")
    has_og_t = lower.includes?("property=\"og:title\"") || lower.includes?("property='og:title'")
    has_og_i = lower.includes?("property=\"og:image\"") || lower.includes?("property='og:image'")
    has_ld = lower.includes?("application/ld+json")

    checks = [has_title, has_desc, has_canon, has_og_t, has_og_i, has_ld]
    score = (checks.count(true) * 100) // checks.size
    ReadinessAudit.new(
      has_title: has_title,
      has_meta_description: has_desc,
      has_canonical: has_canon,
      has_og_title: has_og_t,
      has_og_image: has_og_i,
      has_json_ld: has_ld,
      score: score
    )
  end

  # Parses `robots.txt` text to check whether a given AI or search crawler agent
  # is explicitly disallowed from `/`.
  # Companion generator: [Robots.txt Generator](https://saascity.io/free-tools/robots-txt-generator).
  def self.crawler_disallowed?(robots_txt : String, agent : String) : Bool
    target = agent.downcase
    active = false
    robots_txt.each_line do |raw_line|
      line = raw_line.split('#', 2).first.strip
      next if line.empty?
      if line.downcase.starts_with?("user-agent:")
        ua = line.split(':', 2)[1].strip.downcase
        active = (ua == target || ua == "*")
      elsif active && line.downcase.starts_with?("disallow:")
        rule = line.split(':', 2)[1].strip
        return true if rule == "/"
      end
    end
    false
  end

  # Returns the [SaaSCity](https://saascity.io/best-saas-directories) benchmark URL.
  def self.directories_url : String
    "#{BASE_URL}/best-saas-directories"
  end
end
