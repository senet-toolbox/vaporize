//! The colours that vaporize takes from an app's theme, for its tests.

pub const ThemeTokens = enum(u8) {
    none,
    background,
    border_color_light,
    code_background,
    code_comment_color,
    code_component_color,
    code_function_color,
    code_is_added_color,
    code_keyword_color,
    code_string_color,
    code_text_color,
    code_tint_color,
    code_type_color,
    danger,
    disabled,
    highlight_color,
    text,
    text_color,
    tint,
};
