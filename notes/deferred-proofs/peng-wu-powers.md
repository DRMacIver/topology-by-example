# Peng–Wu power threshold, S08

The 32 modules in `Spaces.PengWuPowers` culminate in
`TopologyByExample.PengWuPowers.exists_group` in `Threshold`. All 13 original
claims were checked against the promoted modules.

## Target and provenance

The source target in notes/literature-integration/scope.json asks for each positive n for a subgroup G of the product of ℵ₁ copies of the reals such that the n-th power is a nonseparable regular Hausdorff hereditarily Lindelöf space and the next power is neither normal nor metacompact. The cited source is Peng and Wu, *A Lindelöf group with non-Lindelöf square*, Adv. Math. 325 (2018), 215–242, Theorems 1 and 4. The source calls metacompactness weak paracompactness.

The complete assertion above is exactly exists_group. This is an independent proof from the theorem target and the existing oscillation library. The publisher text was inaccessible, so no identification of this particular model with the authors' construction or with the existing PengWu.Space is claimed. The latter remains untouched. The result is in ZFC.

## Stronger conclusions

The concrete family has subgroup n : AddSubgroup (OmegaOne → ℝ) and underlying Space n. For each n > 0 the group itself has hereditary, not_separable, group and not_omega. All positive finite powers have cardinality ℵ₁ by cardinality_power, and all are nonseparable by not_separable_power. For k ≤ n use hereditary_power and perfectlyNormal_power. For n < k use not_lindelof_power, not_normal_power and not_metacompact_power. Additional powers follow using the retraction that truncates a tuple with section given by extension by zero.

## Proof overview

The existing walks with singleton successor ladders supply oscillation counts. Assign n independent frequencies to every row a and one phase to each column b. Below b put the sum of n periodic waves at angles given by the frequency times the oscillation count plus the column phase. Translate each column vertically far enough to be large away from the poles, avoiding the countably many shifts giving a zero below b. At and above b put zero.

A countable dense subgroup of real functions on the rows has injective evaluation at every row. Build it by adjoining arbitrarily accurate approximations to every term of a dense sequence. At each row countably many values are forbidden if evaluation is to remain injective. The desired group consists of finite sums of selected columns with multipliers from this family.

A right-separated sequence in the n-th power would thin to disjoint finite words with a common matrix of coefficient functions and a common tuple of open conditions. At each row the target meets the span of the evaluated column vectors. Each of n independently varying phases can hit a pole in a designated column, and the vector coefficients admit n designated columns spanning this space. The remaining terms have continuous limits. Use the designated terms to correct the discrepancy from the target. Condensation of the real parameters, uniform Kronecker approximation and Moore's oscillation theorem then produce a later tuple satisfying all tests of an earlier neighbourhood.

The selection of columns uses a different application of the oscillation theorem. Retain entire finite chains of initial counts and replicate them on cofinal row and column families. Taking every p-th column, for a suitable common p, gives n + 1 columns with separated phases for each frequency, so some column has large value on any earlier test row. Interleave one such row and one tuple of columns for every countable ordinal.

These tuples form a closed discrete family. The greatest nonzero term of any finite word is detected by evaluation just before its column, excluding all earlier tuples. The next test row excludes later tuples. Disjoint open sets of the ambient separable product have disjoint projections on some countable initial segment. A splitting of the closed discrete family meeting the countable bases of those projections obstructs normality.

The first columns from the blocks, scaled by arbitrary tuples of multipliers, give a dense countable union of continuous images of hereditarily Lindelöf subspaces. A point-finite indexed open family therefore has only countably many nonempty members. The row tests form an open cover with no countable subcover, ruling out a point-finite refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
