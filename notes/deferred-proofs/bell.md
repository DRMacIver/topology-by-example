# Bell's theorem at each cardinal

The forward implication in [Bell, §1](https://doi.org/10.4064/fm-114-2-149-157)
works at each cardinal below the pseudointersection number. The proof uses
only the combinatorics of preorders. Larger elements are stronger.

Let P be a nonempty σ-centred preorder with a family of κ open dense sets,
where κ < 𝔭. Starting with one condition, close under chosen upper bounds
of finite bounded sets and chosen extensions into each dense set. Iterate
through the natural numbers. This gives a suborder of size at most
max(ℵ₀, κ) retaining both σ-centredness and density. A directed subset
meeting the restrictions generates a filter meeting the original sets.

In this suborder add, for every pair p,q, the open dense set of conditions
incompatible with one of the pair or extending both. It is dense by first
trying to extend with p, then with q. There are still fewer than 𝔭 dense
sets. A pairwise compatible family meeting them is directed.

List the nonempty centred sets of a countable cover with repetitions.
A state assigns a condition to each dense set, all in one member of this
cover. At a given state consider the requirement for index i that a new
member of the cover contain an extension of its condition belonging to
the ith dense set. Any finite set of requirements is possible. Take a
common upper bound and successively extend into the finitely many dense
sets. An element of the cover containing the result works for them all.

This yields a sequence of new members of the cover eventually satisfying
each requirement. Indeed apply 𝔭 to the pairs (n,j) with j ≤ n, keeping
the pairs whose j satisfies the requirement. Finite satisfiability gives
the strong finite intersection property. An infinite pseudointersection
gives the desired sequence. Choose at each successor conditions satisfying
every possible individual requirement, with arbitrary choices within the
same member of the cover for any remaining indices.

At each node of the tree of finite histories let the ith bound be a
threshold beyond which requirement i succeeds. Since 𝔭 ≤ 𝔟, a single
function on this countable tree dominates each threshold function off a
finite set of nodes. Following the successor indexed by this function
produces a branch. For each i, keep the condition reached after the last
failure and at least one subsequent success. Any two of these conditions
are compatible by following their extensions to a common later state.

The reverse implication applies the existing pseudointersection
construction to a witness for 𝔭. This gives failure at 𝔭 and every larger
cardinal. The full σ-centred axiom is therefore equivalent to 𝔭 = 𝔠.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
