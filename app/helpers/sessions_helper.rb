module SessionsHelper
  def session_paragraphs(text)
    stored_text = text.to_s
    return safe_join([]) if stored_text.empty?

    paragraphs = []
    unless stored_text.start_with?('<div>')
      first_wrapped_paragraph = stored_text.index('<div>')
      return tag.div(stored_text) unless first_wrapped_paragraph

      paragraphs << stored_text[...first_wrapped_paragraph]
      stored_text = stored_text[first_wrapped_paragraph..]
    end

    paragraph_text = stored_text.delete_prefix('<div>').delete_suffix('</div>')
    paragraphs.concat(paragraph_text.empty? ? [''] : paragraph_text.split('</div><div>', -1))

    safe_join(paragraphs.map { |paragraph| tag.div(paragraph) })
  end
end
