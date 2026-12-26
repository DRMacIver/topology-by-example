# Lean plan: B fails in the S rows of cells 5, 7 and 8

Sources: `property-B-9.md` 1.4-1.7 ([9]), `property-B-10.md` 1, 2 ([10]), [efimov-space.md](efimov-space.md) ([ES]),
`property-B-check-17.md` (R1). Everything marked PAPER here is by the writer of this file and has no second reader.

## 1. The test of the P_T stage

Result: **no gap found.** R1 of check 17 (hereditary separability at a stage P_T) was gone through line by line. Two
simplifications, both PAPER:

* The permutation posets are not needed. The system of nodes of `Forcing/EfimovTree`, `Forcing/EfimovSpace` (Cohen reals in blocks at
  limit stages, `RefinedSplittingIn`) has the topology, the limits and the steps with new nodes in Lean. The kind of an
  iterand is used only in `StepAt` (`EfimovTree/Descend.lean`).
* `StepAt` as it stands (every relation E between members of the family reflects) needs uncountably many pairwise
  compatible conditions, and **it is not available for P_T**, which has uncountable antichains when T has. But only two special
  relations are used, and for these the following weaker property of P_T is enough.

## 2. Exact statements

**(S) Sorted orders** (`IsSorted`, `PermutedTrees/Sorted.lean`). N a model, P in N an order. In N there are definable relations
Cl(u,p,xi) ("p, attached to u, has sort xi") and Bd(p,b), and a club C, such that: for u in C each p has a sort < u; each p has a
bound; P is ccc; and for each xi there is a number m such that, if v_1 < ... < v_m < u, u in C, p_i has at v_i the sort xi, q has at u the
sort xi, the p_i are pairwise compatible, and p_i has a bound < v_{i+1} and < u, then some p_i is compatible with q.

*sigma-centred orders:* m = 1. *P_T:* sort = (part of p below u, number k of the other elements), m = k + 1: if no p_i were
compatible with q, then for each i an element a_i of p_i at or above v_i is comparable with an element b_i of q of the same colour, b_i at
or above u, so a_i is below b_i. Two i have the same b_i; their a_i are comparable and of one colour, so p_i and p_j are not
compatible.

**(CH) Chains** (`IsSorted.exists_chain`). In a sorted order each unbounded family (v -> p_v) contains, above each b, a sequence as in
(S) of any length m.

**(ML-1), drops of type d1.** Let N' = N[H], P sorted in N, T a larger model with the same omega1. Let F in N' be a set of pairs
(u,t), and let `node` be a function of N which gives for t < omega1 a branch s_t. R in N. Assume: if (w,s), (u,t) are in F, w,s < u, and
s_s, s_t leave each other at q < min(w,lambda), then (q,t) is in R. Assume further that for each m < lambda the set {s_t|m : (u,t) in F}
is countable in N', and that F contains the graph of f on a set A which is stationary in T. *Then there are F' in N and A1, contained in A and
stationary in T, with the same properties for N.* Proof. Let p0 in H force the hypotheses, and let xi be a sort such that for stationarily
many u in A some p <= p0 in H of sort xi at u puts (u,f(u)) into F. Let F0 be the set of the (u,t) which are put into F by some p <= p0 of sort xi at u.
By the ccc and countability the traces s_t|m of the members of F lie in a countable set of N, for each m; only members of F0 with
such traces are kept. Call a node z *large* if the set of the w which have a member of F0 through z is stationary. Remove from F0 the
(u,t) such that for some m < min(u,lambda) the node s_t|m is not large; since the nodes of level m are countably many, the set of the u for
which this happens and u is fixed is a diagonal union of nonstationary sets. Remove also the (u,t) for which there is q < min(u,lambda) with (q,t) not
in R such that the other successor of s_t|q is large. If the set of these u were stationary, one q and one node z would serve for a
stationary set J, and the other successor for a stationary set I; by (CH) and (S) there are v in I, u in J with v < u and compatible
conditions, against p0. The rest satisfies the relation: the node at which the two branches separate has the second one through the
other successor, which is large. QED

**(ML-2), drops of type d2.** Places D_w >= w are replaced by finite sets L(w), contained in [w, omega1). N, N', P as above, R, f in N or T as above, F, L in
N'. Assume for (u,t) in F and w in dom F, w < u, L(w) contained in u: L(w) meets {q : (q,t) in R}. *Then there are F', L' in N with the
same property, and A1 stationary in T, on which F' contains the graph of f.* Proof. p0, xi as before, m the number of xi. Let I in N be the set
of the v with a condition p_v <= p0 of sort xi which puts some (v,s) into F and decides L(v) = l_v. By (CH) choose for each w a sequence v_1 < ... <
v_m in I above w; L'(w) is the union of the l_{v_i}. Let C' be a club closed under these choices, and F' the set of the (u,t), u in C', put into F by a
condition <= p0 of sort xi. By (S) that condition is compatible with some p_{v_i}, so l_{v_i} meets the set of t. QED

**Refinements with finite sets.** In [ES] 4.3 an H-system is then: H_u contained in e_u, H_u contains the drops of type d1, and H_u meets
L(w) for each w < u in T with L(w) contained in u. Drops of type d2 are cofinal, since L(w) >= w; nothing else is used in [ES] 4.1-4.3.

**Limits** (finite supports): conditions with late supports are pairwise compatible, so `reflect_supports` gives both statements; for L
one chooses for w one condition with late support which decides L(w).

**(CC0)** for a model N of the iteration and a branch x of N: *for each countable D in N, D contained in omega1, either D is covered by finitely many
of the sets W_c(x), or for a club of c the set D n c is thick at x|c.* (In [10]: the closure of D in Y_x is compact or contains a
club.) Kept by orders with countable traces ([10] 1.1), at limits ([10] 1.2), and by Hechler and avoiding posets
(`property-B-6.md` 2.2). It gives `separate`. For 8 S Q with R(Y) and for 7 S Q use (NC) of [9] 1.5 instead.

**State in Lean.** `lean/TopologyByExample/Wip/PermutedTrees/`: `Sorted`, `Colour`, `Linked`, `Places`, `Drops`. The
statements proved there are simpler than those above and replace them:

* (ML-2) uses one unbounded family K of finite sets instead of the sets L(w): for (u,t) in F and K contained in u, some member of K is allowed
  for t (`Meets`, `IsUnbounded`).
* (ML-1) does not mention countable sets of traces: it is assumed of f only that for q < u in delta the restriction of the branch f(u) to q+1 is
  that of a branch with number < u (`Local`). In the use, shrink A to a club on which this holds.
* Both hold for linked relations (`IsLinked`), so for sorted orders and for finite supports (`reflect_*_supports`).

Not yet in Lean: that sigma-centred orders are sorted; the two forms of `exists_reflects` along the iteration (copy `Descend`).

## 3. Library parts

| need | from |
|---|---|
| system, compactum, ~A, ~B, ~K | `EfimovTree/{Compactum,Universe}`, `EfimovSpace/{Frames,Space,Bridge}` |
| tables, conditions which force the relation | `EfimovTree/Reflect.exists_realises` |
| Fodor, countable partitions | `IndependentSplitting/Stationary` |
| P_T, its ccc, countable traces | `CoherentTree/{Poset,Antichains}`, `HechlerSouslin/Colour` |
| limits | `EfimovTree/Reflect.reflect_supports`; `RandomSplitting/{Strong,New}` is another form, for (SC) |
| last Souslin tree (5 S plain) | `EfimovSpace/Persist` |
| models | `JointProfiles/Continuum` (`realised_hechler_qset_noTree_continuum` and others) |

## 4. Order and sizes

1. `Sorted`, `Colour` (P_T is sorted), `Linked`, `Drops` (ML-1), `Places` (ML-2): done.
2. Reduction with finite sets L (copy and adapt `Reduce`, `Refine`, `SuccCase`, `LimitCase`, `Refl`): 1500.
3. Sentence, frames, space, bridge, model with L (copy and adapt): 1200.
4. (CC0) and `separate`: 1000. Independent of 2, 3.
5. The profile: 600 to 1000 for each family.

**First row: 5 S Q.** All iterands are sigma-centred or have countable traces, so (CC0) suffices and (NC) is not needed. Then 5 S plain
(by `Persist`), 8 S Q and 7 S Q (these need (NC)), and the power rows last (these need the preparation of [10] 2.2). There is no paper
entry of ~B for 7 S plain and 8 S plain.

## 5. The other rows without a Souslin tree
Not A, not B, not K hold on paper in the rows 1 S (Q, plain, power) as well ([10]; `property-B-6.md` 2.4 = "[6] 2.4"), and for these and the rows above the target in Lean is the same principle, `EfimovTree.TreeSplitting`; LS+ is false in the Q rows. (In the rows 6B, 11 and 11P without a Souslin tree the principle LS is used, `SupportedSplitting`; they are in Lean.)

**`IsCohesive` follows from [9], [10] as follows (PROVED HERE, short).** Let z, w be as in `earlier`, so z_v|v = w_v|v. *Case 1: some {z_u|l0} is uncountable.* Thin out so that all are different, all v >= l0; HS for z gives v < u with z_v leaving z_u at D < l0 in O(z_u,F_u); w_v leaves z_u at the same D. *Case 2: no such l0, and no branch contains z_u|u for stationarily many u.* Q gives D < v, and w_v leaves z_u at D. *Case 3: a branch z\* contains them.* w_v is different from z\* for large v and leaves it at D_v >= v; B1 with L_v = {D_v}; thin out so that D_v < u for v < u; then w_v leaves z_u at D_v. *`later`* is the statement that bounded height is hereditarily Lindelof, [9] 1.3. *`separate`* follows from (NC), or from (CC0) of [10]: a sequence of levels with compact closure, or whose closure contains a club, is divided by some set at a node of x.
So the target for each model is: **ML (that is HS, Q, B1) and `separate` at the last stage.** Use `earlier` and `later` themselves as the induction statements, for the families in V_b with F_u restricted to nodes of level < b. This saves the compactness form 1.1 of [9].

* *A form which covers all of them.* A finite-support iteration of length omega2 over CH with Fn(omega1,2) at limits, and at successors iterands which are sigma-centred, or the colouring poset of an order on omega1 in which predecessors of a point are pairwise comparable and countable in number and which has no uncountable chain; each iterand keeps `separate` for branches of earlier stages (`Sep`). `Sep` passes limits of cofinality omega, and holds for posets with countable traces ([10] 1.1, 1.2), for Hechler and avoiding posets ([6] 2.2), and for R(Y) and the narrow posets by (NC) ([9] 1.5).
* *1 S:* the further step is `Sep` for the Laver-Prikry posets L_U ([6] 2.4).
* *5, 7, 8, 1 S power:* a countable-support preparation of names together with a finite-support iteration ([10] 2.2, 2.3 (c)). The library has nothing like it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
