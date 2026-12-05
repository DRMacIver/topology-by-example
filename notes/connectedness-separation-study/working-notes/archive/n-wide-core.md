# Widely connected Polish counterexamples: exact core reduction

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

The current universal target is to exclude a nontrivial Polish space X which is both widely connected and biconnected. No exclusion is proved here. This note records the exact simplifications supplied by wide connectedness and the remaining descriptive gap; it uses no literature lookup.

## 1. The subspace dichotomy

Every subspace Y of X is either totally disconnected or connected. Indeed, if it contains a nondegenerate connected C, wide connectedness makes C dense in X, hence dense in Y. Its closure in Y is therefore the connected space Y.

Every nondegenerate connected subspace Y is itself widely connected. It has no dispersion point. To see the latter, if p dispersed Y, its puncture would be nontrivial and totally disconnected, hence have a nontrivial clopen partition H_0,H_1. Each H_i union {p} is connected: a clopen side avoiding p would be clopen in Y. Each is nondegenerate, yet misses the nonempty open set H_(1-i), contradicting wide connectedness of Y.

Consequently every proper closed subset of X is totally disconnected. Every closed separator S is a dispersion set, since the disconnected subspace X minus S must be totally disconnected by the dichotomy.

## 2. A closed countable core and its exact separator supports

The established countable-separator theorem supplies a closed countable separator D. Thus T=X minus D is open, Polish and totally disconnected. It is dense, since the connected Polish space X is crowded and D is countable.

For A subset D put X_A=T union A. It is G_delta and Polish, is dense in X, and is either totally disconnected or connected without a dispersion point. Define P(A) to mean the latter. The finite-removal theorem and the finite-dispersion theorem show that P contains the cofinite subsets, excludes the finite subsets, and is unchanged by finite symmetric differences. It is upward closed.

There is an exact support formulation:

    P(A) iff A meets every closed separator S of X with S subset D.

For the reverse implication, if X_A is disconnected, let U,V be its two nonempty separated relatively open sides. Density gives closure_X(U) union closure_X(V)=X. Their intersection S is closed and lies in X minus X_A=D minus A. The complementary open sets X minus closure_X(V) and X minus closure_X(U) are nonempty and separated, so S separates X. Conversely, if a closed separator S subset D misses A, its two nonempty open sides both meet dense X_A and separate it.

All supports in this formulation are infinite, and each is itself a dispersion set. The formulation concerns separators contained in the fixed D. It does not say that A meets every countable closed separator of X; separators with points in T need separate treatment in a paired Bernstein argument.

## 3. What this has not established

Connectedness of the coded Polish domains X_A has the safe Pi^1_2 upper bound already obtained in the other notes. Wide connectedness avoids an extra existential quantifier over a possible nondegenerate component, but does not by itself lower this to an analytic or coanalytic condition. No Baire property or Ramsey property follows from the displayed bound in ZFC.

The totally disconnected alternative cannot be replaced by total separation or zero-dimensionality. The actual Polish widely connected models have open totally disconnected pieces whose clopens have nontrivial common fibers. Thus coding disconnected sections by arbitrarily small clopen partitions would introduce an unsupported extra hypothesis.

Likewise, intersections of the connected X_A are not known to remain connected, and their intersections with the fixed core are not known to be infinite. The earlier countable Hausdorff double refutes such a core-trace statement without Polishness, while the complete nonseparable CH example refutes several stronger core intersection assertions. Neither example settles this widely connected Polish case.

The bounded direct attempt has not produced a generic partition theorem, a pair of disjoint connected subsets, or a counterexample. The remaining task is to use Polishness and the actual topology to constrain this separator-support family; abstract tail invariance and the subspace dichotomy alone have not done so.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
