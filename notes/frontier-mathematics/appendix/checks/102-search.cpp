// Finite search for the symmetric-square question. Standalone, no dependencies.
// See README.md for the argument, size range and exit status.
#include <array>
#include <bit>
#include <cassert>
#include <charconv>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string_view>
#include <utility>
#include <vector>
using namespace std;
using Bits = __uint128_t;
const int MAX = 110;
static Bits bit(int i) { return Bits(1) << i; }
static int first(Bits x) {
    return uint64_t(x) ? countr_zero(uint64_t(x)) : 64 + countr_zero(uint64_t(x >> 64));
}
static int size_b(Bits x) { return popcount(uint64_t(x)) + popcount(uint64_t(x >> 64)); }
struct Poset {
    int n;
    Bits down[MAX]{}, up[MAX]{}, adj[MAX]{};
    using Row = array<Bits, MAX>;
    // The domain of each element lists its possible images. Propagate
    // restrictions across comparable pairs, then branch on a smallest
    // remaining nonsingleton domain.
    bool fpf(Row &dom, Bits queue) const {
        while (queue) {
            int i = first(queue);
            queue ^= bit(i);
            if (!dom[i]) {
                return false;
            }
            Bits higher = 0, lower = 0;
            for (Bits b = dom[i]; b; b &= b - 1) {
                int j = first(b);
                higher |= up[j];
                lower |= down[j];
            }
            for (Bits b = adj[i]; b; b &= b - 1) {
                int j = first(b);
                Bits d = dom[j] & (j < i ? lower : higher);
                if (!d) {
                    return false;
                }
                if (d != dom[j]) {
                    dom[j] = d;
                    queue |= bit(j);
                }
            }
        }
        int k = -1, best = n + 1;
        for (int i = 0; i < n; i++) {
            int x = size_b(dom[i]);
            if (x > 1 && x < best) {
                k = i;
                best = x;
            }
        }
        if (k == -1) {
            for (int i = 0; i < n; i++) {
                assert(dom[i] && !(dom[i] & (dom[i] - 1)));
                assert(!(dom[i] & bit(i)));
                for (int j = i + 1; j < n; j++) {
                    if (up[i] & bit(j)) {
                        assert(up[first(dom[i])] & dom[j]);
                    }
                }
            }
            return true;
        }
        for (Bits b = dom[k]; b; b &= b - 1) {
            Row trial = dom;
            trial[k] = bit(first(b));
            if (fpf(trial, bit(k))) {
                dom = trial;
                return true;
            }
        }
        return false;
    }
    bool has_fixed_point_property(bool dump = false) {
        Row d{};
        for (int i = 0; i < n; i++) {
            up[i] = 0;
            for (int j = i; j < n; j++) {
                if (down[j] & bit(i)) {
                    up[i] |= bit(j);
                }
            }
            adj[i] = (up[i] | down[i]) ^ bit(i);
            // An image comparable to its preimage would give a fixed point
            // by iteration on this finite poset.
            d[i] = (bit(n) - 1) & ~(up[i] | down[i]);
            if (!d[i]) {
                return true;
            }
        }
        bool negative = fpf(d, bit(n) - 1);
        if (negative && dump) {
            cerr << "FPF";
            for (int i = 0; i < n; i++) {
                cerr << " " << first(d[i]);
            }
            cerr << endl;
        }
        return !negative;
    }
    Poset square() const {
        Poset q{};
        vector<pair<int, int>> v;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j <= i; j++) {
                v.emplace_back(i, j);
            }
        }
        q.n = v.size();
        assert(q.n < MAX);
        for (int k = 0; k < q.n; k++) {
            auto [x, y] = v[k];
            for (int l = 0; l < q.n; l++) {
                auto [a, b] = v[l];
                if (((down[x] & bit(a)) && (down[y] & bit(b))) ||
                    ((down[y] & bit(a)) && (down[x] & bit(b)))) {
                    assert(l <= k);
                    q.down[k] |= bit(l);
                }
            }
        }
        return q;
    }
};
struct Enumeration {
    int goal, mins;
    Poset p{};
    int pred[MAX]{}, covers[MAX]{};
    long long complete = 0, eligible = 0, positive = 0;
    void test() {
        int maxima = 0;
        for (int i = 0; i < goal; i++) {
            if (covers[i] == 1) {
                return;
            }
            maxima += !covers[i];
        }
        if (maxima < mins) {
            return;
        }
        for (int i = 0; i < mins; i++) {
            if (!covers[i]) {
                return;
            }
        }
        complete++;
        p.n = goal;
        if (!p.has_fixed_point_property()) {
            return;
        }
        eligible++;
        cout << goal;
        for (int i = 0; i < goal; i++) {
            cout << " " << pred[i];
        }
        cout << endl;
        if (!p.square().has_fixed_point_property(true)) {
            cerr << "Counterexample above" << endl;
            exit(2);
        }
        positive++;
    }
    struct Choice {
        int pred, down;
    };
    void layer(int start, int prev) {
        // Each lower cover set is an antichain meeting the last layer.
        // Repeated choices are allowed.
        if (goal - start < 2) {
            return;
        }
        vector<Choice> menu;
        for (int m = 1 << prev; m < (1 << start); m++) {
            if ((m & (m - 1)) == 0) {
                continue;
            }
            int below = 0;
            for (int b = m; b; b &= b - 1) {
                int i = countr_zero(unsigned(b));
                below |= int(p.down[i]) ^ (1 << i);
            }
            if (!(below & m)) {
                menu.push_back({m, m | below});
            }
        }
        extend(start, start, menu, 0);
    }
    void extend(int i, int start, const vector<Choice> &menu, int lower) {
        for (int j = lower; j < int(menu.size()); j++) {
            auto [m, d] = menu[j];
            pred[i] = m;
            p.down[i] = bit(i) | d;
            for (int b = m; b; b &= b - 1) {
                covers[countr_zero(unsigned(b))]++;
            }
            if (i + 1 == goal) {
                test();
            } else {
                extend(i + 1, start, menu, j);
                if (goal - i - 1 >= 2) {
                    layer(i + 1, start);
                }
            }
            for (int b = m; b; b &= b - 1) {
                covers[countr_zero(unsigned(b))]--;
            }
        }
    }
    void run(int target) {
        goal = target;
        for (mins = 2; 2 * mins + 1 <= goal; mins++) {
            for (int i = 0; i < mins; i++) {
                pred[i] = 0;
                p.down[i] = bit(i);
            }
            layer(mins, 0);
        }
        cerr << goal << " " << complete << " " << eligible << " " << positive << endl;
        assert(eligible == positive);
    }
};
int main(int argc, char **argv) {
    int limit = 10;
    if (argc > 1) {
        const string_view arg(argv[1]);
        const auto [end, err] = from_chars(arg.data(), arg.data() + arg.size(), limit);
        if (argc != 2 || err != errc{} || end != arg.data() + arg.size() || limit < 5 ||
            limit > 14) {
            cerr << "Usage: 102-search [maximum size from 5 to 14]\n";
            return 1;
        }
    }
    for (int n = 5; n <= limit; n++) {
        Enumeration e;
        e.run(n);
    }
}
