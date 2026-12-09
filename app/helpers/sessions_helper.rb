module SessionsHelper
  # Session text is stored as plain-text paragraphs wrapped in the app's own
  # <div> tags. Escape each paragraph so typed angle brackets show as written.
  def session_paragraphs(text)
    safe_join(text.to_s.split(%r{</?div>}).reject(&:blank?).map { |paragraph| tag.div(paragraph) })
  end
end
