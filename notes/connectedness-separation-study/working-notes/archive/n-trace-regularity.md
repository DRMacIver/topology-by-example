# What is proved about regularity of open core traces

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

Assume X is a hypothetical nontrivial Polish biconnected space without a dispersion point, D is a closed discrete countable dispersion set, and T=X minus D. For A subset D put X_A=T union A. Define P to be the family of A for which X_A has a nondegenerate connected component without a dispersion point. This note records exact coding facts and their limitations. It does not establish the Baire property of P.

## 1. The finite-change argument is valid

The family P is upward closed. A nondegenerate connected no-DP subset lies in a nondegenerate component of any larger subspace, and a DP of that larger component would belong to and disperse the smaller subset, a contradiction.

P is also invariant under finite symmetric differences. If a subspace Y has no no-DP component, biconnectedness says it has at most one nondegenerate component. If present, that component has a DP p, and Y minus {p} is totally disconnected. Adding finitely many points therefore gives a finite dispersion set. Every resulting nondegenerate component has a DP by the finite-dispersion theorem. Conversely a no-DP connected subset survives finite deletion as a nondegenerate connected no-DP subset by the existing finite-removal theorem. Neither argument uses a descriptive-set claim about components.

After the finite-trace normalization, P contains every cofinite subset of D and no finite subset. If P had the Baire property, its finite-change invariance would give the category zero-one law. No such regularity has been proved here.

## 2. The parameterized domains really are open

The set

    U={(A,x) in 2^D times X : x belongs to T union A}

is open. At x outside D use an open neighborhood missing D. At d in A use a neighborhood meeting D only at d and require the parameter coordinate A(d)=1. Thus every X_A is open Polish, and the parameter family is open in the product as well.

This fact does not make the connected-component relation Borel. In particular, no analytic witness for a nondegenerate no-DP component has been supplied merely by this openness.

## 3. Exact clopen coding gives only a projective upper bound

The set T is dense in X: a closed discrete subset of a nontrivial connected metric space has empty interior. Fix a countable dense sequence Q in T. A binary assignment b on Q extends continuously to T exactly when, for every x in T, some neighborhood of x has all its Q-points assigned the same value. The common local value gives the unique extension. This condition is coanalytic as a condition on b: it is a universal real quantifier over x followed by quantification over natural numbers and coordinates of b.

For a point d in D, extension of that function continuously across d is equivalent to the analogous local-constant condition at d. This is a Borel condition on b, since d is fixed and the neighborhood radii can be taken from a countable list. Consequently

    X_A is disconnected

is equivalent to the existence of a nonconstant assignment b satisfying the coanalytic extension condition on T and the Borel extension conditions at every d in A. This gives a Sigma^1_2 upper bound for disconnectedness of X_A. It does NOT give an analytic bound or the Baire property in ZFC.

A safe general upper bound for P is Sigma^1_3. A relatively closed connected subset of X_A can be written F intersect X_A for an ambient closed F. Connectedness of such a coded subspace is Pi^1_2: a disconnection is witnessed by two open sets, with the covering requirement universally quantified over points. For a nondegenerate connected subset of this biconnected X, absence of a DP is equivalent to connectedness after deletion of every one of its points. Adding that universal point quantifier keeps the Pi^1_2 bound. Existentially quantify F and two distinct points of F intersect X_A to obtain the Sigma^1_3 upper bound.

This is only an upper-bound calculation. It is not a hardness claim and does not rule out a sharper theorem using biconnectedness, completeness, or the actual topology. It explains precisely why openness and a naive code projection have not yet justified the desired Baire/Ramsey regularity.

## 4. Independent audit: a countable dispersion set exists universally

The coordinator supplied the following transfinite extraction, which passes an independent audit. It uses the already established fact that every nontrivial Polish biconnected space has a countable closed separator. Its conclusion is a countable dispersion set, with no closedness or discreteness assertion.

Maintain nested closed connected nondegenerate subspaces C_α of X, each without a dispersion point, initially C_0=X. At a successor step choose a countable closed separator S_α of C_α. The complement has at most one nondegenerate connected component K. If it has none, stop. If K has a dispersion point p, stop and retain p for the final exceptional set. Otherwise set C_(α+1) to the closure of K in C_α.

This closure is connected, nondegenerate, closed in X and therefore Polish. It still has no dispersion point: such a point would have to lie in K and would disperse K. The decrease is strict. Indeed, choose two nonempty relatively open sides of C_α minus S_α. The connected set K lies wholly in one side, and its closure misses the other side.

At a nonzero limit ordinal λ, let I be the intersection of all previous C_α. This is closed in X. If it has no nondegenerate component, stop. If its unique nondegenerate component has a dispersion point, stop and retain that point. Otherwise use that component as C_λ. It is closed in I and hence closed in X.

The procedure must stop before ω_1. Otherwise, for every α<ω_1 choose a basic open B_α meeting C_α and disjoint from C_(α+1). These basic open sets are distinct: if α<β, then C_β is contained in C_(α+1), so B_α misses C_β whereas B_β meets it. This contradicts second countability.

Let D be the union of the separators chosen before the countable stopping stage, together with the possible terminal dispersion point. It is countable. To verify it disperses X, suppose A is nondegenerate connected and disjoint from D. Inductively A lies in every chosen C_α. At a successor it lies in C_α minus S_α and therefore in its unique nondegenerate component. At a limit it lies in I and therefore in its unique nondegenerate component. At a terminal stage this is impossible: either that remainder is totally disconnected, or A avoids the dispersion point of its unique nondegenerate component. Thus X minus D is totally disconnected.

### A shorter countable-intersection proof

The coordinator subsequently supplied an equivalent proof without ordinal recursion; this also passes audit. Suppose there is no countable dispersion set. For every countable A subset X, the Polish space X minus A has a unique nondegenerate component C_A. It cannot have a dispersion point p, since then A union {p} would disperse X. Put K_A=closure_X(C_A). These are closed and satisfy K_B subset K_A whenever A subset B.

The intersection of all K_A equals the intersection of countably many K_(A_n). Indeed, apply Lindelöfness to the open subspace which is the union of all their complements. Set A*=union_n A_n. Monotonicity gives K_(A*) subset intersection_n K_(A_n), while the reverse inclusion follows because K_(A*) is one of the members of the full family. Hence K_(A*) is its least member.

Choose a countable closed separator S of C_(A*), and put B=A* union S. The connected set C_B lies in C_(A*) minus S and entirely on one side of a separation. Let V be the nonempty other side. It is relatively open in C_(A*), so choose an ambient open O with O intersect C_(A*)=V. The set O is disjoint from C_B and therefore from K_B, but it meets K_(A*) through V. Thus K_B is properly contained in K_(A*), contradicting leastness. S only needs to be closed in C_(A*), not in X.

## 5. Universal G_delta trace domains

For the countable D furnished by §4, every X_A=X minus (D minus A) is G_delta and Polish. The parameterized family is G_delta too, because its complement in 2^D times X is

    union over d in D of ({A:d not in A} times {d}),

a countable union of closed rectangles. This does not assert that the family or its sections are open.

The fixed set T=X minus D is dense: X is crowded, and a countable subset of the Polish space X is meager. Consequently the clopen coding in §3 works with this general core as well. Its stated projective upper bounds remain safe. The finite-change and category arguments therefore become universal countable-core reductions, although the closed-discrete height and Cantor–Bendixson arguments still require their extra hypotheses. No Baire-property conclusion follows from the G_delta parameterization.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
