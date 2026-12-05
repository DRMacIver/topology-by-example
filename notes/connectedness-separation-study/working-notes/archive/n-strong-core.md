# Countable strong cores: exact failure normal form

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

The universal upgrade from a countable dispersion set to a countable strong core has not been proved in this parcel. No counterexample to that upgrade in the Polish biconnected setting has been constructed. The following necessary form of a failure is established directly; it uses the actual topology and Polishness, not an abstract hypergraph replacement.

Let X be a nontrivial Polish biconnected space and D a countable dispersion set. A strong core is a countable E meeting C intersect C' for every pair of nondegenerate connected subsets of X. Enlarging a strong core preserves the property, so it is enough to consider E containing D.

## 1. Every failure has Polish connected witnesses

Fix countable E containing D. Suppose connected nondegenerate C,C' satisfy

    C intersect C' intersect E = empty set.

The traces C intersect E and C' intersect E are disjoint. Extend them to a partition E=A disjoint-union B, with C intersect E contained in A and C' intersect E contained in B. The space

    X_A = X minus (E minus A)

is Polish, being the complement of a countable set. Let K_A be its component containing C, and define K_B similarly. They are nondegenerate connected Polish subspaces: components are closed relative to their ambient Polish spaces. Their E-traces are contained in A and B, respectively, and therefore remain disjoint.

Let F_A=closure_X(K_A) and F_B=closure_X(K_B). Relative closedness gives the exact identities

    K_A = F_A minus (E minus A),
    K_B = F_B minus (E minus B),
    I := K_A intersect K_B = (F_A intersect F_B) minus E.

In particular I is closed in the Polish totally disconnected space X minus E. It is nonempty by biconnectedness. Each K is G_delta in X, so their finite union Y is also G_delta, Polish, connected, and biconnected. This gives a Polish pair-witness to every failure of E, even when the original C,C' were arbitrary subspaces.

No openness of the two pieces in Y is inferred. They can fail to be closed in Y as well: their ambient closures may acquire points in the other piece's E-trace. Their possible dispersion points have not been removed by this argument.

## 2. A precise countable/perfect alternative

For the preceding witness, either:

* I is countable. Then Z=F_A intersect F_B is closed and countable in X, since Z minus I is contained in E.
* I is uncountable. As a Polish space, I contains a nonempty compact perfect subset, which is disjoint from E and is compact also in X.

In the countable case, neither F_A nor F_B is contained in the other: otherwise the smaller nondegenerate connected set would be contained in countable Z. Thus Z separates their closed connected union F_A union F_B into the two nonempty relatively open sets F_A minus Z and F_B minus Z. This is a separator of that closed subspace; it has **not** been shown to separate all of X.

In fact, Z is a closed countable dispersion set of U=F_A union F_B. Each exclusive part is totally disconnected: a nondegenerate connected subset of F_A minus F_B would be disjoint from the nondegenerate connected set F_B, contrary to biconnectedness, and likewise with A,B reversed. These exclusive parts form a separated partition of U minus Z, since F_A and F_B are closed. Any connected subset of U minus Z therefore lies in one of the two totally disconnected parts. This proves total disconnectedness of U minus Z; it does not rely on the generally false claim that every union of two totally disconnected sets is totally disconnected.

The space U is closed, Polish, connected and biconnected. If U has no dispersion point, it is a closed Polish subcandidate with a closed countable dispersion set, namely Z. If U has a dispersion point p, every nondegenerate connected subset of U contains p. In particular p belongs to both K_A and K_B, so p lies in I and is outside E. Adjoining p to E resolves every strong-core failure witnessed by two nondegenerate connected subsets both contained in this U. This is a local correction only; no countable global family of such U or apex corrections has been obtained.

The identities also make clear why merely passing to closed connected hulls loses the desired avoidance. Although K_A intersect K_B misses E, their hull intersection Z may meet E. One cannot therefore replace the original witnesses by the closed F_A,F_B and retain failure of the strong-core condition.

The parent supplied a further useful precision, checked independently here. Because A,B partition E, closure_X(I) is contained in K_A union K_B. A limit point outside E already belongs to I. A limit point in A belongs to F_A and to X_A, hence to K_A; one in B belongs to K_B. Also Z minus closure_X(I) is contained in E and is therefore countable.

Consequently, if closure_X(I) is totally disconnected, then Z is totally disconnected. Indeed, a nondegenerate connected component L of the closed Polish set Z is itself Polish and crowded. The set L minus closure_X(I) is countable and open in L, hence empty: a nonempty open subset of a crowded Polish space cannot be countable. Then L would be contained in the totally disconnected closed set closure_X(I), a contradiction. This is conditional on total disconnectedness of the ambient closure of I; total disconnectedness of I alone does not imply it.

## 3. What failure of every countable strong core forces

Assume no countable strong core exists. There is then the following dichotomy.

Either there is a countable E_* containing D such that every pair of nondegenerate connected components obtained as in section 1, with disjoint E_*-traces, has uncountable intersection; or there is an omega_1-indexed family of pairwise disjoint nonempty countable Polish intersections I_alpha, each with countable closed ambient hull intersection Z_alpha as in section 2.

For the proof, start with E_0=D. At a countable stage alpha, if a normalized witness with countable I_alpha exists, adjoin its entire countable closed set Z_alpha. At a countable limit take the union. All E_alpha remain countable. Every later I_beta avoids all earlier Z_alpha, so the I_alpha are pairwise disjoint. If the recursion stops at a countable stage, no countable normalized witness remains; since E_alpha is still not strong, section 1 supplies normalized witnesses, all of whose intersections are uncountable and hence contain compact perfect subsets avoiding E_alpha. Otherwise the recursion runs through omega_1 and gives the stated family.

This is a necessary obstruction, not an impossibility result. The countable interfaces are separators only of varying closed connected unions, not known ambient separators. The perfect-intersection branch does not make those intersections open or supply a countable transversal.

## 4. Exact trace formulation and the remaining gap

For a fixed countable ordinary core E, strongness is equivalent to:

    for every A subset E, at least one of X_A and X_(E minus A)
    is totally disconnected.

If both contain nondegenerate connected subsets, their E-traces are disjoint, so E is not strong. Conversely, disjoint traces of a witnessing pair can be enlarged to a partition A,E minus A, giving the two nondegenerate components in section 1.

Biconnectedness alone says those two components intersect somewhere in the common totally disconnected part X minus E. It does not, as presently established, rule them out. Polishness lets us normalize the witnesses and apply the countable/perfect alternative, but no argument here removes their common overlap or chooses countably many points meeting every such overlap.

The existing CH example has a strong countable core for the additional curve-trace reason recorded in `n-helly.md`. That property is not being transferred to arbitrary candidates.

## 5. A countable core inside one side of a Polish intersection

The following further lemma has passed independent checks by the parent and P3.

**Pairwise core localization.** Let C_0,C_1 be nondegenerate connected Polish subspaces of a biconnected space X. Put I=C_0 intersect C_1. Then for at least one i in {0,1}, there is a countable D_i subset I such that C_i minus D_i is totally disconnected.

No Polishness of X, no closedness of the C_i or I in X, and no absence of dispersion points are needed. The proof takes closures within the Polish C_i, not in an unverified Polish ambient space.

Suppose to the contrary that neither side has such a countable dispersion set. Fix i. For each countable A subset I, C_i minus A has a unique nondegenerate connected component N_i(A). It exists by the assumed failure of a countable dispersion set and is unique by biconnectedness. It is closed in the Polish space C_i minus A and is therefore Polish. Write F_i(A)=closure_(C_i)(N_i(A)). If A is contained in B, the nondegenerate connected N_i(B) must lie in N_i(A), so the closed sets F_i(A) decrease with A.

Second countability of C_i implies that the intersection of all F_i(A) equals the intersection of countably many of them: apply Lindelofness to the union of their open complements. Let A_i* be the union of the associated countably many A's. Monotonicity implies that F_i(A_i*) is the least member of the entire family. Set Y_i=N_i(A_i*). Because components are closed relative to their punctured ambient spaces,

    N_i(A) = F_i(A) minus A.

For every countable B subset I intersect Y_i, minimality and monotonicity give F_i(A_i* union B)=F_i(A_i*). Consequently

    Y_i minus B = N_i(A_i* union B)

is connected and nondegenerate. Thus each Y_i is a connected nondegenerate Polish space robust under every countable deletion from its trace on I. Its dispersion-point status is irrelevant.

We now allocate the entire overlap Y_0 intersect Y_1 between the two sides, while leaving each exclusive part Y_i minus Y_(1-i) with side i. The allocation can be made so that each resulting Z_i subset Y_i meets every nonempty compact perfect subset of Y_i. There are at most continuum many such requirements. A compact perfect K already meeting the exclusive part is automatically met. Every remaining requirement K lies wholly in Y_0 intersect Y_1 and has cardinality continuum. Enumerate these requirements in length at most continuum, and at each stage choose a previously unassigned point of K for its requested side. Fewer than continuum points have been assigned at every stage, even when the continuum is singular. Assign any leftover overlap points arbitrarily.

The resulting Z_0,Z_1 are disjoint. Each Z_i is dense in Y_i: every nonempty open subset of the crowded Polish Y_i contains a nonempty compact perfect subset. Density also ensures nondegeneracy.

Suppose Z_i has a nontrivial separation into sides U,V. Its density makes their closures in Y_i cover Y_i. Their common interface S is closed in Y_i, disjoint from Z_i, and contained in the deleted overlap, hence in I intersect Y_i. If S were uncountable, the perfect-set theorem would supply a nonempty compact perfect subset of S, contradicting the fact that Z_i meets every such subset. Thus S is countable. The two closure complements form a separation of Y_i minus S, contrary to its established robustness. Therefore each Z_i is connected. The two disjoint nondegenerate connected Z_i contradict biconnectedness, proving the lemma.

### Consequence for the strong-core failure normal form

Apply the lemma to K_A,K_B from section 1. Their intersection I, which avoids E, contains a countable dispersion set of at least one of these two Polish connected witnesses. This strengthens the earlier countable/perfect dichotomy: even if I is uncountable, a countable subset of it disperses at least one side. It need not disperse both sides or the ambient X, and it need not be closed.

### What this says about a three-set Helly failure

For three connected nondegenerate Polish subspaces C_0,C_1,C_2 with empty triple intersection, define a directed relation

    C_i -> C_j if C_i intersect C_j contains a countable dispersion set of C_i.

Every pair has at least one direction by the lemma. Such a dispersion set is disjoint from the third member. If every C_i has no dispersion point, these cores must be infinite by the finite-dispersion theorem. Two opposite directions can be combined by taking the union of the two countable cores, obtaining a countable subset of the pairwise intersection dispersing both members.

This relation is not shown to be transitive. An arbitrary three-vertex orientation can be cyclic; and two outgoing directions from one member merely give that member two disjoint countable dispersion sets. The complete nonseparable example already permits two disjoint countable dispersion sets, so this alone is not a contradiction. Finite Helly, including the closed no-dispersion-point Polish case, is therefore not concluded. The actual result of this parcel is the pairwise core-localization theorem.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
