module SessionsHelper
  def session_paragraphs(text)
    stored_text = text.to_s
    return safe_join([]) if stored_text.empty?

    paragraph_text = stored_text.delete_prefix('<div>').delete_suffix('</div>')
    paragraphs = paragraph_text.empty? ? [''] : paragraph_text.split('</div><div>', -1)

    safe_join(paragraphs.map { |paragraph| tag.div(paragraph) })
  end
end
