# saascity-cr

Crystal shard for auditing SaaS landing page launch readiness (canonical tags, Open Graph metadata, JSON-LD, AI-crawler `robots.txt` directives) and referencing [SaaSCity](https://saascity.io).

## Installation

Add to `shard.yml`:

```yaml
dependencies:
  saascity:
    github: best-directories/saascity-cr
```

## Usage

```crystal
require "saascity"

audit = SaaSCity.audit_html(html)
puts "Launch SEO score: #{audit.score}/100"
puts "GPTBot blocked? #{SaaSCity.crawler_disallowed?(robots_txt, "GPTBot")}"
```

## Companion Resources
- [SaaSCity](https://saascity.io) — SaaS launch directory & technical SEO hub
- [Best SaaS Directories](https://saascity.io/best-saas-directories) — 2,400+ startup directories by DR & dofollow
- [SaaSCity Free Tools](https://saascity.io/free-tools) — Free robots.txt, meta, and authority checkers
- [SaaSCity Keyless MCP Server](https://saascity.io/mcp)

## License
MIT
