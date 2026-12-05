# Sequential root characters and the remaining completion problem

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

This is a direct continuation of the null-path note, with no literature search. It records a simultaneous localization lemma and an obstruction to topological-group completions. Sections 2 and 3 have received independent mathematical review by P3. These are reductions of a possible construction; they do not construct a Polish counterexample or exclude arbitrary nongroup completions.

## 1. The subspace root characters are sequential

Use the full-vector subgroup H_full(V) and its restriction H to I=V minus {0}, as in `n-null-paths.md`. For a subspace U, exhaust it by finite-dimensional U_n. The finite supports U_n minus {0} give a sequential character alpha_U on H with

    alpha_U(1_(L minus {0})) = 1 iff U intersects L nontrivially.

Indeed, once the finite-dimensional intersection U_n intersect L is nontrivial, its nonzero part has odd cardinality; otherwise the pairing is zero. The values stabilize for every infinite-dimensional L and hence for every finite linear combination of generators.

Adding any finite coordinate evaluation to a sequential character preserves sequentiality, by adding that finite support to every approximant. Thus alpha_U and alpha_U+evaluation_at_v can always serve as abstract paired endpoint values whose difference is the coordinate v. This observation supplies algebraic endpoint characters, not their Polish topology.

The class of sequential characters is larger than finite evaluations. If U has infinite codimension, alpha_U cannot in general be replaced by one finite coordinate sum. Conversely, when U has finite codimension, every infinite-dimensional L meets U nontrivially, so alpha_U is the evaluation-at-zero character on H_full transported to H. That character also need not be a finite evaluation on I.

## 2. Simultaneous finite-evaluation localization for countably many sequential characters

Let alpha_i, i in N, be sequential characters on H_full(V), represented by sequences of finite supports F_(i,n). After choosing a coordinatewise convergent subsequence separately for each i, write A_i for its support limit. The pairing limit is still alpha_i. The pointwise-zero uniqueness theorem from `n-null-paths.md` says that alpha_i is determined by A_i among sequences whose pairings converge.

There is an infinite-dimensional subspace Q contained in V such that every alpha_i restricted to H_full(Q) is a FINITE coordinate evaluation. The finite evaluation supports can be chosen triangularly, inside a fixed finite-dimensional initial segment of Q depending on i.

Construct independent vectors q_0,q_1,... and nested infinite-dimensional tails by fusion. At stage n put

    S_n=span(q_0,...,q_(n-1)).

The current tail is disjoint from S_n. Color its nonzero vectors x by the finite vector

    (A_i(s+x) : i<=n, s in S_n).

Hindman's theorem gives an infinite-dimensional homogeneous subspace. Choose q_n in it, then pass to an infinite-dimensional complement to q_n within that homogeneous subspace for the next stage. Put Q=span(q_n:n in N), and Q_n=span(q_n,q_(n+1),...). By construction Q=S_n direct-sum Q_n, and for every i<=n and s in S_n the function A_i is constant on s+(Q_n minus {0}).

For fixed i, take n=i. Define P_i on Q to have the resulting constant value on each whole coset s+Q_i. Then A_i restricted to Q differs from P_i only on the finite set S_i. Write that finite difference as E_i.

The periodic function P_i has null finite approximants within Q. To verify this directly, exhaust Q by finite-dimensional spaces R_m containing S_i. Restrict P_i to R_m and set it zero outside. Given an infinite-dimensional L contained in Q, its intersection with the finite-codimensional Q_i is infinite-dimensional. For all large m there is a nonzero direction in L intersect Q_i intersect R_m. Translation by that direction pairs the terms of the P_i sum over L intersect R_m, so its pairing is zero. This works for every generator and hence all of H_full(Q).

Adding E_i to those null approximants gives finite supports converging coordinatewise to A_i restricted to Q and with pairing limit evaluation at E_i. The original representing sequence, restricted to Q, has the same coordinatewise limit and pairing limit alpha_i restricted to H_full(Q). Sequential uniqueness gives

    alpha_i(h)=sum_(v in E_i) h(v)    for h in H_full(Q),

with E_i contained in S_i, as claimed.

This does NOT simultaneously kill all the alpha_i. The union of the finite sets E_i may exhaust Q. A separate affine restriction can remove the original zero coordinate if desired, but still leaves a countable family of varying finite evaluation supports.

For the special alpha_U family, a weaker direct fusion is also possible: diagonalize the subspaces U_i so that U_i intersect Q is either finite-dimensional or finite-codimensional in Q. In the first case alpha_Ui is the finite sum over the nonzero intersection; in the second case it is evaluation at zero. The general support-pattern fusion above applies to arbitrary sequential root characters and gives the more uniform finite-word reduction.

## 3. A metrizable group completion is impossible

Let D=Fin(I) be the direct sum of copies of F_2 indexed by I. Regard each h in 2^I as the linear character

    f |-> sum_(v in support(f)) h(v)

on D. Suppose D embeds densely as a subgroup of a first-countable Hausdorff topological group G. Let C be the set of characters of D which extend continuously to G.

Then C is F_sigma in 2^I, indeed a countable union of compact annihilators. Take a countable identity-neighborhood base U_n of G and set

    K_n={h : h annihilates D intersect U_n}.

Each K_n is closed in the compact product 2^I, because it is an intersection of finite-coordinate parity equations. Every continuous binary character on G vanishes on some U_n, so C is contained in the union of the K_n.

Conversely, if h belongs to K_n, its character is continuous on D. It extends uniquely to G. One direct argument chooses an identity neighborhood W with W inverse-times W contained in U_n. Any two D-points lying in the same translate of W have the same h-value. Density then supplies local monochromatic neighborhoods and a unique continuous extension; the homomorphism identity follows from density. Hence

    C=union_n K_n.

If C contained H and avoided every nonzero finite support, this would be a sigma-compact Fin-avoiding hull of H, contradicting the compact-hull obstruction in `n-base-refinement.md`. Therefore no such group completion can supply the desired cut model.

In particular, if paired endpoints in G differ by the basis vector e_v, every continuous group character with finite nonzero coefficient support gives exactly that finite cut, independently of the placement of the pairs. The obstruction therefore applies to this natural way of realizing the localized finite-word endpoints.

The group hypothesis is substantive. On a general Polish space of finite-word endpoint values, continuity of a binary function near one point need not make it uniformly continuous under word addition or imply continuity elsewhere. The compact annihilator argument does not apply to such a nongroup completion.

## 4. Current boundary

Countably many sequential root characters can thus be reduced to finite words on a common infinite-dimensional coordinate subspace. The desired completion cannot be a first-countable topological group, and the preceding null-path theorem excludes models whose endpoint forest has a finite dense subfamily of components. These results still leave a countable matching in a nongroup Polish completion, with continuity mediated by sequences through infinitely many components. No valid construction of that remaining model has been obtained here.

## 5. A bounded affine-pair attempt fails on the prefix map

After finite-word localization, write the two endpoint words of edge v as A_v and A_v+{v}, with A_v finite. For two affine subspaces S,T meeting exactly at v, multiplying their potentials and adding suitable constants times the original potentials would give a singleton cut if one common epsilon satisfied

    parity((A_w+A_v) intersect T)=epsilon for w in S minus {v},
    parity((A_w+A_v) intersect S)=epsilon for w in T minus {v}.

Here + denotes symmetric difference. Allowing the same epsilon on both sides is necessary: the map A_w={w} uses epsilon=1, so a zero-only version is already false.

Even with this correction, the universal affine-pair criterion is false. Identify V with the nonnegative integers by binary support, so its n-dimensional initial subspace V_n is {0,...,2^n-1}. Put

    A_w={u in I:u<w}.

These endpoint pairs form the consecutive edges of an infinite path. For any infinite affine subspace S avoiding zero, S intersect V_n is a nonempty positive-dimensional affine space for all sufficiently large n. Its cardinality is therefore even. The prefix potential belonging to 1_S is zero at the initial path vertex and also at the vertices immediately after V_n for all sufficiently large n.

Consequently EVERY Boolean combination of finitely many such affine potentials has the same value at the initial vertex and at those arbitrarily late vertices. It cannot have a singleton edge cut: a single flip along an infinite path would make the later values opposite to the initial one. In particular the affine-pair product construction above cannot work universally.

This does not rescue the prefix lift. Its separately checked finite-cut obstruction uses linear subspaces containing zero, whose nonzero parts have odd parity on sufficiently large V_n. The point of this calculation is only to rule out the proposed universal affine-pair mechanism. A different finite-word argument would be needed; none is asserted here.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
