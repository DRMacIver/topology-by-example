# Audit: a P-point restoration ultrafilter gives a closed discrete core

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

The parent's proposed reduction passes independent mathematical review.
No existence or impossibility result for the final closed-discrete-core
case is asserted. The P-point hypothesis is explicit and is not inferred
from projective definability or from freeness of an ultrafilter.

## Hypotheses and conclusion

Let X be a nontrivial Polish biconnected space without a dispersion point.
Suppose D is a countable dispersion set and U is a free ultrafilter on D
such that, for T=X minus D and A contained in D,

    T union A is TD exactly when A is not in U,

and every U-large restoration has a nondegenerate component without a
dispersion point. Assume U is a P-point: every countable family of its
members has a U-large pseudointersection modulo finite sets.

Then one can pass to a nondegenerate connected Polish subspace without a
dispersion point, delete at most one point, and obtain a countably infinite
closed discrete dispersion set E with a free P-point ultrafilter V on E
for which the stronger exact restoration rule holds:

    (ambient space minus E) union A is connected and has no DP if A is V-large,
    and is TD if A is V-small.

The ambient space remains Polish, biconnected and without a dispersion point.

## 1. Least closure using a pseudointersection

For A in U, let C_A be the unique nondegenerate component of T union A and
let F_A=closure_X(C_A). The component C_A has no dispersion point by the
hypotheses. If A is almost contained in B, deleting the finite set A minus B
from C_A leaves a nondegenerate connected subspace of T union B, so it lies
in C_B. That finite puncture is dense in C_A: a nondegenerate connected T1
space is crowded. Therefore F_A is contained in F_B.

Second countability selects countably many A_n in U with

    intersection_n F_(A_n) = intersection_(A in U) F_A.

Apply Lindelofness to the union of the open complements. A U-large
pseudointersection B of the A_n satisfies F_B contained in every F_(A_n).
Since F_B itself occurs in the family, it is its least member.

Let Z=C_B and D'=D intersect Z. The trace rule in the normalized ultrafilter
case gives D' in U. Also D' is contained in B. For every U-large A contained
in D', leastness and monotonicity imply F_A=F_B. Relative closedness of
components gives

    C_A=F_A minus (D minus A).

Consequently

    C_A=(Z minus D') union A.

These restorations are connected and have no dispersion point. Small
restorations are TD because they are subsets of the corresponding original
small restoration in X. The space Z is G_delta in X, hence Polish. This
argument proves connectedness of the ENTIRE new large restoration, not
merely existence of a nondegenerate component.

Restriction of a P-point ultrafilter to a large member is again a free
P-point: take a pseudointersection in the original ultrafilter and intersect
it with the large member. We henceforth use U for its restriction to D'.

## 2. A closed countable large subcore

The TD complement Z minus D' is dense and has more than one point. Density
and nondegeneracy follow because Z is nondegenerate connected Polish and
D' is countable. Choose a nonempty clopen partition H,K of this complement.
Their closures in Z cover Z, and

    S=closure_Z(H) intersect closure_Z(K)

is a closed separator contained in D'. The two closure complements form
nonempty open sides of Z minus S; thus Z minus S is disconnected.

The exact restoration rule implies that D' minus S is small, since a large
support would give a connected restoration. Hence S is U-large, and the
same rule shows Z minus S is TD. Thus S is a closed countable dispersion
set, not merely a countable separator.

More generally, replacing a core D' by any U-large subset S preserves the
exact restoration rule. A restoration with A contained in S has old support

    (D' minus S) union A.

Because D' minus S is small, this support is large exactly when A is large.
This observation justifies both the current replacement by S and the final
replacement by a discrete pseudointersection.

## 3. Remove at most one limit point

Since S is closed in the Hausdorff space Z, the ultrafilter on S cannot
converge to a point outside S. It has at most one limit point. If it converges
to p in S, replace Z by Z minus {p} and S by S minus {p}. The space remains
connected, Polish, biconnected and without a dispersion point. The residual
S remains closed in the punctured space.

The ultrafilter ignores the removed singleton, so its restriction is still
a free P-point. It has no limit in the punctured ambient space: any such
limit would also be a limit of the original ultrafilter in Z, contradicting
Hausdorff uniqueness. Exact restoration persists, since for A contained in
S minus {p} the new restoration is the same old restoration with support A.

If no limit point existed initially, no puncture is made. This is the only
point deletion needed by this reduction after passing to Z.

## 4. The discrete pseudointersection

Rename the punctured space and residual core Z,S. For each s in S, choose
an ambient neighborhood N_s whose trace on S is U-small; this is exactly
what failure of convergence to s means. There are only countably many such
neighborhoods. The P-point property gives B' in U which is almost contained
in every S minus N_s. Therefore B' meets each N_s in finitely many points.

This makes B' locally finite in S. Because S is closed in Z, points outside
S have neighborhoods missing B' altogether; hence B' is locally finite in
Z as well. In a T1 space a locally finite set of points is closed and
discrete. The free ultrafilter makes B' countably infinite.

Finally B' is a large subcore, so section 2 preserves the exact restoration
rule when the core is changed from S to B'. Its restricted ultrafilter is
again a free P-point. This proves the stated reduction with no hidden
closedness assumption on the original D.

This notebook was written by Codex (OpenAI's AI model), working under the
direction of David R. MacIver, who reviews it and is responsible for it.
