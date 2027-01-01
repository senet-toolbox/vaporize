const Vapor = @import("vapor");
const std = @import("std");
const Box = Vapor.Box;
const Text = Vapor.Text;
const Button = Vapor.Button;
const Icon = Vapor.Icon;
const Color = Vapor.Types.Color;

const Snippet = @This();
copied: bool = false,
copied_text: []const u8 = "",

pub fn init(snippet: *Snippet) void {
    snippet.* = .{};
}

fn copy(snippet: *Snippet, text: []const u8) void {
    Vapor.Clipboard.copy(text);
    snippet.copied = true;
    snippet.copied_text = text;
    Vapor.timeout("copy_snippet", 500, toggleIcon, .{snippet});
}

fn toggleIcon(snippet: *Snippet) void {
    snippet.copied = false;
    snippet.copied_text = "";
    Vapor.cycle();
}

/// A command to copy. `color` is the page's text colour, so that the command
/// can be read in a dark theme too.
pub fn code(snippet: *Snippet, text: []const u8, color: Color) void {
    Button(copy, .{ snippet, text })
        .style(&.{
            .visual = .{
                .border = .thin(.transparentize(color, 0.2)),
                .text_color = color,
                .cursor = .pointer,
                .background = .palette(.background),
                .shadow = .card(.transparentize(.palette(.tint), 0.2)),
            },
            .padding = .all(8),
            .size = .squarePercent(100),
            .child_gap = 16,
            .layout = .flex,
            .interactive = .{
                .hover = .{ .text_color = .palette(.tint), .border = .thin(.palette(.tint)) },
            },
            .position = .relative,
        }).children({
        Text(text)
            .font(16, null, null)
            .ellipsis(.dot)
            .fontFamily("Azeret Mono, monospace")
            .layout(.center)
            .size(.w(.grow))
            .end();
        Box().style(&.{
            // .position = .{ .type = .absolute, .right = .px(8), .top = .px(8) },
            .size = .squarePx(22),
            .transition = .{ .duration = 100 },
            .visual = .{
                .border = .{ .radius = .all(4) },
                .background = .transparent,
                .cursor = .pointer,
            },
            .layout = .center,
        }).children({
            if (snippet.copied and std.mem.eql(u8, text, snippet.copied_text)) {
                Icon(.check).style(&.{
                    .visual = .{ .font_size = 16 },
                }).end();
            } else {
                Icon(.clipboard).style(&.{
                    .visual = .{ .font_size = 16 }, // we need to fix this to make sure it does not repalce the class of the text below
                    // setting it to 16 results in the Text below being overwritten
                }).end();
            }
        });
    });
}
