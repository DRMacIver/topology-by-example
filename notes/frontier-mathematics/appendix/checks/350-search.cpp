// Finite numerical check for the metric tree invariant. C++20, no external libraries.
// Enumerate unlabelled trees by their vertex centroid(s). Test the weighted
// connected-subtree invariant in the tree reconstruction note at two points.
// No probabilistic test for uniqueness: a difference at either evaluation
// certifies unequal rational functions. Ties are retained, not resolved.
#include <algorithm>
#include <array>
#include <cassert>
#include <charconv>
#include <cstdint>
#include <iostream>
#include <string>
#include <string_view>
#include <utility>
#include <vector>
using namespace std;

constexpr int limit = 27;
constexpr unsigned prime = 2147483647; // 2^31-1
using U = uint64_t;
struct F {
    unsigned x, y;
    constexpr F(unsigned a = 0) : x(a), y(a) {}
    constexpr F(unsigned a, unsigned b) : x(a), y(b) {}
    friend F operator+(F a, F b) {
        unsigned xx = a.x + b.x, yy = a.y + b.y;
        return {xx >= prime ? xx - prime : xx, yy >= prime ? yy - prime : yy};
    }
    friend F operator-(F a, F b) {
        return {a.x >= b.x ? a.x - b.x : a.x + prime - b.x,
                a.y >= b.y ? a.y - b.y : a.y + prime - b.y};
    }
    friend F operator*(F a, F b) {
        return {unsigned((U(a.x) * b.x) % prime), unsigned((U(a.y) * b.y) % prime)};
    }
    friend bool operator==(F, F) = default;
    friend F inverse(F a) {
        F b = 1;
        for (unsigned k = prime - 2; k; k >>= 1) {
            if (k & 1) {
                b = b * a;
            }
            a = a * a;
        }
        return b;
    }
    U key() const { return (U(x) << 32) + y; }
};
constexpr F c(2113, 18941), X(72739, 34993);
F b[limit + 1][limit + 1];
void init() {
    F bin[limit + 1][limit + 1];
    bin[0][0] = 1;
    for (int i = 1; i <= limit; i++) {
        bin[i][0] = 1;
        for (int j = 1; j <= i; j++) {
            bin[i][j] = bin[i - 1][j] + bin[i - 1][j - 1];
        }
    }
    for (int d = 1; d <= limit; d++) {
        for (int k = 1; k <= d; k++) {
            F f = 1;
            for (int j = 0; j <= d - k; j++) {
                auto den = F(1) - F(j) - F(k + j - 1) * (F(1) - F(2) * c);
                auto inv = inverse(den);
                assert(inv * den == F(1));
                b[d][k] = b[d][k] + bin[d - k][j] * f * (F(k) * c - F(j) * (F(1) - c)) * inv;
                f = f * (F(0) - c);
            }
        }
    }
    assert(b[1][1] == c && b[2][1] == F(0) && b[2][2] == F(1));
}

struct Record {
    F open, closed;
    string code;
};
vector<Record> rooted[limit + 1];
struct Parts {
    int size[limit + 1], index[limit + 1];
    string code(int k) const {
        string s = "(";
        for (int i = 0; i < k; i++) {
            s += rooted[size[i]][index[i]].code;
        }
        return s + ")";
    }
    pair<F, F> compute(int k, bool withparent) const {
        F e[limit + 1];
        e[0] = 1;
        F total;
        for (int i = 0; i < k; i++) {
            const auto &a = rooted[size[i]][index[i]];
            total = total + a.closed;
            for (int j = i + 1; j > 0; j--) {
                e[j] = e[j] + a.open * e[j - 1];
            }
        }
        int d = k + int(withparent);
        F p;
        for (int j = 1; j <= k; j++) {
            total = total + b[d][j] * e[j];
        }
        if (withparent) {
            for (int j = 0; j <= k; j++) {
                p = p + b[d][j + 1] * e[j];
            }
            p = p * X; // includes the incoming edge
        }
        return {p, total};
    }
    // Nonincreasing lists of rooted components, first by size then by index.
    template <class Fn> void enumerate(int k, int left, int cap, Fn &emit) {
        if (!left) {
            emit(k);
            return;
        }
        for (int a = min(left, cap); a >= 1; --a) {
            size[k] = a;
            int count = (k && a == size[k - 1]) ? index[k - 1] + 1 : int(rooted[a].size());
            for (int j = count - 1; j >= 0; --j) {
                index[k] = j;
                enumerate(k + 1, left - a, a, emit);
            }
        }
    }
};
void build(int n) {
    Parts parts;
    auto emit = [&](int k) {
        auto [p, z] = parts.compute(k, true);
        rooted[n].push_back({p, z, parts.code(k)});
    };
    parts.enumerate(0, n - 1, n - 1, emit);
}
template <class Fn> void generate(int n, Fn out) {
    Parts parts;
    auto emit = [&](int k) {
        auto a = parts.compute(k, false);
        out(a.second.key(), [&] { return parts.code(k); });
    };
    parts.enumerate(0, n - 1, (n - 1) / 2, emit);
    if (n % 2 == 0) {
        const auto &halves = rooted[n / 2];
        auto scale = inverse(X);
        assert(X * scale == F(1));
        for (size_t i = 0; i < halves.size(); i++) {
            for (size_t j = 0; j <= i; j++) {
                const Record &a = halves[i], &z = halves[j];
                F v = a.closed + z.closed + a.open * z.open * scale;
                out(v.key(), [&] { return a.code + "-" + z.code; });
            }
        }
    }
}

constexpr U counts[] = {0,       1,       1,        1,        2,         3,         6,
                        11,      23,      47,       106,      235,       551,       1301,
                        3159,    7741,    19320,    48629,    123867,    317955,    823065,
                        2144505, 5623756, 14828074, 39299897, 104636890, 279793450, 751065460};
static_assert(size(counts) == limit + 1);

bool parse(const char *s, int &value) {
    const string_view arg(s);
    const auto [end, err] = from_chars(arg.data(), arg.data() + arg.size(), value);
    return err == errc{} && end == arg.data() + arg.size();
}

int main(int argc, char **argv) {
    int first = 2, last = 21;
    if (argc > 3 || (argc > 1 && !parse(argv[1], last)) ||
        (argc > 2 && !parse(argv[2], first)) || last > limit || first < 2 || first > last) {
        cerr << "Usage: 350-search [last [first]], 2 <= first <= last <= 27.\n";
        return 1;
    }
    init();
    for (int n = 1; n <= last / 2; n++) {
        build(n);
    }
    cout << "vertices\tcount\tdistinct\tmin_key\tmax_key" << endl;
    for (int n = first; n <= last; n++) {
        vector<U> keys, ties;
        keys.reserve(counts[n]);
        generate(n, [&](U key, auto) { keys.push_back(key); });
        assert(keys.size() == counts[n]);
        sort(keys.begin(), keys.end());
        size_t equal = 0;
        for (size_t i = 1; i < keys.size(); i++) {
            if (keys[i] == keys[i - 1]) {
                ++equal;
                if (ties.empty() || ties.back() != keys[i]) {
                    ties.push_back(keys[i]);
                }
            }
        }
        cout << n << '\t' << keys.size() << '\t' << keys.size() - equal << '\t' << keys.front()
             << '\t' << keys.back() << endl;
        if (!ties.empty()) {
            generate(n, [&](U key, auto code) {
                if (binary_search(ties.begin(), ties.end(), key)) {
                    cerr << n << '\t' << key << '\t' << code() << '\n';
                }
            });
        }
    }
}
