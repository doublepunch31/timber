#include <array>
#include <expected>
#include <format>
#include <span>
#include <string>

#include <gtest/gtest.h>

namespace {

std::expected<int, std::string> parse_digit(char c) {
    if (c < '0' || c > '9') {
        return std::unexpected(std::format("not a digit: {}", c));
    }
    return c - '0';
}

TEST(ToolchainSmoke, ExpectedCarriesValueOrError) {
    const auto digit = parse_digit('7');
    ASSERT_TRUE(digit.has_value());
    EXPECT_EQ(*digit, 7);

    const auto not_digit = parse_digit('x');
    ASSERT_FALSE(not_digit.has_value());
    EXPECT_EQ(not_digit.error(), "not a digit: x");
}

TEST(ToolchainSmoke, SpanViewsPartOfAnArray) {
    const std::array values{1, 2, 3, 4};
    const std::span<const int> tail = std::span{values}.subspan(2);
    ASSERT_EQ(tail.size(), 2U);
    EXPECT_EQ(tail.front(), 3);
    EXPECT_EQ(tail.back(), 4);
}

} // namespace
