// Count certified finite sums. See finite_sums.py for the input and proof.
// A term can supply its 1s if none of its requirements (1 or ?) are set to 0.
// By default count exactly the outputs certified on all columns. With
// --adaptive count leaves of a decision tree. Each path may forget different
// columns, but two leaves certify opposite signs at their first divergence.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

using Count = std::uint64_t;
constexpr int width = 256;

struct Set {
    std::array<Count, width / 64> words{};

    bool operator==(const Set&) const = default;
    bool operator<(const Set& other) const {
        // A strict subset must precede its superset.
        return words < other.words;
    }
    bool empty() const { return *this == Set{}; }
    void add(int i) { words[i / 64] |= Count{1} << (i % 64); }
    bool has(int i) const { return (words[i / 64] >> (i % 64)) & 1; }
    int size() const {
        int n = 0;
        for (auto w : words) n += std::popcount(w);
        return n;
    }
    template<class F> void each(F visit) const {
        for (int i = 0; i < width / 64; ++i) {
            for (auto w = words[i]; w; w &= w - 1)
                visit(i * 64 + std::countr_zero(w));
        }
    }
    Set operator|(const Set& other) const {
        Set result;
        for (int i = 0; i < width / 64; ++i) result.words[i] = words[i] | other.words[i];
        return result;
    }
    Set operator&(const Set& other) const {
        Set result;
        for (int i = 0; i < width / 64; ++i) result.words[i] = words[i] & other.words[i];
        return result;
    }
    Set operator-(const Set& other) const {
        Set result;
        for (int i = 0; i < width / 64; ++i) result.words[i] = words[i] & ~other.words[i];
        return result;
    }
};

struct Term {
    Set requires_bits, supplies;
    bool operator==(const Term&) const = default;
};

using Terms = std::vector<Term>;
struct State {
    Set needed;
    Terms terms;
    bool operator==(const State&) const = default;
};

struct Hash {
    std::size_t operator()(const State& state) const {
        Count h = 0;
        for (auto w : state.needed.words) h = h * 37 + w;
        for (auto& t : state.terms) {
            for (auto w : t.requires_bits.words) h = h * 97 + w;
            for (auto w : t.supplies.words) h = h * 97 + w;
        }
        return h ^ (h >> 17) ^ (h >> 35);
    }
};

Count times(Count a, Count b, int spare) {
    if (a == 0 || b == 0) return 0;
    if (spare >= 64 || a > (std::numeric_limits<Count>::max() >> spare) / b)
        throw std::overflow_error("count too large");
    return (a * b) << spare;
}

void simplify(Terms& terms) {
    std::sort(terms.begin(), terms.end(), [](const Term& a, const Term& b) {
        return a.requires_bits < b.requires_bits;
    });
    std::size_t k = 0;
    for (auto& t : terms) {
        if (k && terms[k - 1].requires_bits == t.requires_bits)
            terms[k - 1].supplies = terms[k - 1].supplies | t.supplies;
        else
            terms[k++] = t;
    }
    terms.resize(k);
    // A cheaper term covers these bits whenever a more expensive one does.
    // Skip quadratic pruning on large subproblems.
    if (k >= 180) return;
    k = 0;
    for (auto& t : terms) {
        for (std::size_t i = 0; i < k; ++i)
            if ((terms[i].requires_bits - t.requires_bits).empty())
                t.supplies = t.supplies - terms[i].supplies;
        if (!t.supplies.empty()) terms[k++] = t;
    }
    terms.resize(k);
}

template<bool adaptive>
int pivot(const Terms& terms, const Set& free, const Set& needed) {
    std::array<Count, width> score{}, supply{};
    for (auto& t : terms) {
        int weight = std::max(1, 100 / (t.requires_bits.size() + 1));
        t.requires_bits.each([&](int i) { score[i] += weight; });
        t.supplies.each([&](int i) {
            if constexpr (adaptive) supply[i] += weight;
            else score[i] += weight / 4;
        });
    }
    int best = -1;
    free.each([&](int i) {
        // The adaptive count depends on the tree. Near the leaves, favour
        // actual suppliers over uncertain requirements. Every free bit
        // occurs in some requirement, so the denominator is positive.
        // Preserve column order on ties for reproducible counts.
        if constexpr (adaptive) {
            // Start weighting suppliers while there are still enough
            // alternatives to distinguish partly known summands.
            if (terms.size() >= 96)
                score[i] += supply[i] / 4;
            else if (needed.has(i))
                score[i] = 1000 * supply[i] * supply[i] / score[i];
            else
                score[i] *= 1000;
        }
        if (best < 0 || score[i] > score[best]) best = i;
    });
    if (best < 0) throw std::logic_error("no branch left");
    return best;
}

template<bool adaptive>
struct Counter {
    std::unordered_map<State, Count, Hash> cache;
    std::size_t storage = 0;

    // A needed bit outside free is already selected and still needs a supplier.
    // A needed bit in free only needs a supplier if it is selected later.
    Count count(Terms terms, Set needed, Set free, Set forbidden = {}) {
        int spare = 0;
        while (true) {
            Set satisfied, available, occurs;
            std::size_t k = 0;
            for (auto t : terms) {
                if (!(t.requires_bits & forbidden).empty()) continue;
                t.requires_bits = t.requires_bits & free;
                t.supplies = t.supplies & needed;
                if (t.supplies.empty()) continue;
                if (t.requires_bits.empty()) {
                    satisfied = satisfied | t.supplies;
                    continue;
                }
                // A term whose sole remaining requirement is i supplies i
                // whenever it is needed, so that obligation is automatic.
                if (t.requires_bits.size() == 1)
                    satisfied = satisfied | (t.requires_bits & t.supplies);
                terms[k++] = t;
                available = available | t.supplies;
                occurs = occurs | t.requires_bits;
            }
            terms.resize(k);
            needed = needed - satisfied;
            Set missing = needed - available;
            // A mandatory or previously selected bit cannot be forgotten.
            if (!(missing - free).empty()) return 0;
            // Every fully certified output has 0 on the missing free bits.
            // In adaptive mode forget them instead of excluding terms that
            // require them. The next pass projects requirements onto free.
            forbidden = adaptive ? Set{} : missing;
            Set unused = free - (occurs | needed);
            spare += unused.size();
            free = free - (missing | unused);
            needed = needed - missing;
            if (missing.empty() && satisfied.empty()) break;
        }
        if (terms.empty()) return times(1, 1, spare);
        simplify(terms);

        // Multiply disjoint components of the incidence graph. The suppliers
        // for either path cannot require a bit decided in the other component,
        // so their union witnesses each pair of paths.
        Set group = terms.front().requires_bits | terms.front().supplies;
        Set previous;
        do {
            previous = group;
            for (auto& t : terms) {
                Set all = t.requires_bits | t.supplies;
                if (!(group & all).empty()) group = group | all;
            }
        } while (group != previous);
        if (!(needed - group).empty()) {
            Terms left, right;
            for (auto& t : terms)
                ((t.supplies & group).empty() ? right : left).push_back(t);
            Count a = count(std::move(left), needed & group, free & group);
            Count b = count(std::move(right), needed - group, free - group);
            return times(a, b, spare);
        }

        // Every possible supplier of a selected bit requires these bits.
        Set forced;
        (needed - free).each([&](int i) {
            Set common = free;
            for (auto& t : terms)
                if (t.supplies.has(i)) common = common & t.requires_bits;
            forced = forced | common;
        });
        if (!forced.empty()) {
            // Fully certified outputs agree on 1 here. Forgetting these free
            // bits preserves all their distinctions while removing the need
            // for additional suppliers. The selected bits remain required.
            if constexpr (adaptive) needed = needed - forced;
            return times(count(std::move(terms), needed, free - forced), 1, spare);
        }

        // After pruning, the remaining free set is determined by the terms.
        Set occurs;
        for (auto& t : terms) occurs = occurs | t.requires_bits;
        spare += (free - occurs).size();
        free = occurs;
        State key{needed, std::move(terms)};
        if (auto it = cache.find(key); it != cache.end()) return times(it->second, 1, spare);
        Set bit;
        bit.add(pivot<adaptive>(key.terms, free, needed));
        Count a = count(key.terms, needed - bit, free - bit, bit);
        Count b = count(key.terms, needed, free - bit);
        if (a + b < a) throw std::overflow_error("count too large");
        if (storage >= 13000000) {
            cache.clear();
            storage = 0;
        }
        if (key.terms.size() > 2) {
            storage += key.terms.size() + 2;
            cache.emplace(std::move(key), a + b);
        }
        return times(a + b, 1, spare);
    }
};

// Read one or more matrices. Each of the final mandatory columns must be
// supplied, possibly by different terms. They start selected in both modes.
int main(int argc, char** argv) {
    bool adaptive = argc == 2 && std::string(argv[1]) == "--adaptive";
    if (argc != 1 && !adaptive) {
        std::cerr << "usage: " << argv[0] << " [--adaptive]\n";
        return 2;
    }
    int n, m, mandatory;
    while (std::cin >> n >> m >> mandatory) {
        if (n < 1 || n > width || m < 0 || mandatory < 0 || mandatory > 2 || mandatory > n)
            throw std::invalid_argument("bad dimensions");
        Set all, free;
        for (int i = 0; i < n; ++i) {
            all.add(i);
            if (i < n - mandatory) free.add(i);
        }
        Terms terms;
        bool omit_empty = mandatory == 0;
        for (int k = 0; k < m; ++k) {
            std::string s;
            if (!(std::cin >> s) || int(s.size()) != n || s.find_first_not_of("01?") != s.npos)
                throw std::invalid_argument("bad seed");
            Term t;
            for (int i = 0; i < n; ++i) {
                if (s[i] != '0') t.requires_bits.add(i);
                if (s[i] == '1') t.supplies.add(i);
            }
            if (t.requires_bits.empty()) omit_empty = false;
            terms.push_back(t);
        }
        try {
            Count result = adaptive ? Counter<true>{}.count(std::move(terms), all, free)
                                    : Counter<false>{}.count(std::move(terms), all, free);
            // A positive decision (including a mandatory bit) guarantees a
            // nonempty sum. Otherwise there is just one all-zero path. Unless
            // the zero row witnesses it, discount it even if forgotten bits
            // would allow a witness. Only unsupplied bits can be forgotten
            // on that path, so this never loses a fully certified output.
            std::cout << result - omit_empty << std::endl;
        } catch (const std::overflow_error&) {
            // Request an arbitrary-precision recount of just this matrix.
            std::cout << "overflow" << std::endl;
        }
    }
}
