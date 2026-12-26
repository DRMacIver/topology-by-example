# Referee report on `compact-convergence.md`

Every result labelled PROVED HERE was reconstructed on paper. Lean statements and proofs were read, not run. "Read" for a paper means
that I read the statement (and the proof where noted) in the paper itself. Table and rules were compared by script with the
table of `universe-properties.md` and with the 101 rows.

## Errors, most important first

1. **Section 3.3, the principle SC: FALSE as stated.** Let I be nonempty, L the principal filter at 0 and A_i = B_i = {0}. The hypothesis on L in `TwoColumns` holds:
   if some A_j or B_j lies in E then 0 is in E. The conclusion of SC fails, as no infinite M meets {0} in an infinite set. So SC is refutable. *Repair*: require
   L to contain all cofinite sets. This is harmless for V (R3 below). Two further cautions. SC is called a weakening of `TwoColumns`, but no proof is given that the library's `Hypothesis`
   implies it. And the proof of 3.3 gives the repaired SC in model 2 (and 3.4 gives it in 13 and B), but not in model 3: there the index set must have cofinality c = aleph_{omega+1}, and the
   proof handles only aleph2 indices. V itself is proved in model 3.
2. **Section 3.4: the genericity step is a gap as written.** "Each p has some such i for which its copy is in G" needs the choice of N_i and of the names to depend only on G_i. If they are
   chosen in V[G] they can be chosen so that the copy of p is never in G. Repair R2.
3. **Section 3.4: the projection of dense sets is misstated, and the limit step is missing.** Complete proof in R1.
4. **Section 4.1, models A and A1: the coding is not justified as written.** A countable trace of a name on an arbitrary dense subset of the iteration does not determine a good partition. One needs
   that subiterations are complete suborders. Also the Lean ground theorem for A1 (`exists_ctm_ch_large_power`) states only CH and a Souslin tree. Diamond comes from the construction: its proof takes
   model 5a, whose theorem includes `DiamondIn`. Repair R4.
5. **Section 5.3: "a restatement in Lean only needs the hypothesis weakened" is not quite right.** `SetTheory.OCAAleph1` is about subsets of omega^omega and colourings open in the whole square. The proof uses a subspace of
   omega -> Bool^3 and a relatively open colouring. A short transfer is needed. Repair R5. The mathematics is correct.
6. Section 3.3: the sequence of names must be chosen in V. Repair R3.
7. Unproved remarks that should be labelled as heuristics: 3.5 (failure of (*) for random and Laver forcing), the last two attempts in section 6, the first and third points of section 7. No value or rule uses them.

No table value and no rule has to change.

## Verdicts

| Result | Verdict |
|---|---|
| 2.1 T => c < 2^h | CORRECT |
| 2.2 h = aleph1: T <=> 2^aleph1 > c | CORRECT |
| 2.2 c < n(omega*) => T | CORRECT |
| 2.2 c <= aleph2: T <=> 2^aleph1 > c or n > c | CORRECT |
| 2.2 h = c = 2^{<c}: T <=> every matrix has a full branch | CORRECT |
| 2.3 T after forcing with a Souslin tree over t = c = 2^aleph1 = aleph2 | CORRECT |
| 2.4 T fails in model 10 | CORRECT |
| 2.5 rows for T | CORRECT |
| 3.1 separable sequentially compact compactum with at least 2^t points; V => 2^t = c | CORRECT |
| 3.2 V => 2^k = c for k < s | CORRECT |
| 3.3 V in models 2, 3 | CORRECT AFTER REPAIR (R3) |
| 3.3 SC | FALSE as stated; after repair SC => V is CORRECT |
| 3.4 (*) for Sacks and Miller forcing, and its preservation | CORRECT AFTER REPAIR (R1) |
| 3.4 V in models 13, B | CORRECT AFTER REPAIR (R1, R2) |
| 3.6 rows for V | CORRECT |
| 4.1 diamond(s^omega) => not A, not N | CORRECT |
| 4.1 not A in 2, 3, 5b, 9, 9a-9e, 11, 11a, 13, 13a, B, B1 | CORRECT |
| 4.1 not A in A, A1 | CORRECT AFTER REPAIR (R4) |
| 4.2 CH, and MA(aleph1) + c = aleph2, do not decide A | CORRECT, from the cited theorems |
| 5.1 J fails iff some gamma(A) is completely normal | CORRECT |
| 5.2 a completely normal gamma(A) gives an uncountable Q-set; E => J | CORRECT |
| 5.3 OCA(aleph1) => J | CORRECT AFTER REPAIR (R5) |
| 6 A, J => B; A, E => B; discrete sets of G_delta points | CORRECT |
| 7 I: values, equivalent form | CORRECT (Lean); nothing new is claimed |
| Table, rules of section 8 | CORRECT |

## The statements

The manuscript proves things about the right statements. T is the negation of 4944 (`ContinuumSizeSequences`), A of 1340, B of 1343, V of 4999; I is 0562 itself; J is the conclusion of
`oca_compact_t2_separable_completelyNormal_countablyTight`. All spaces are of type `Type`. The examples used have size at most 2^c, so universe level is no issue. The library's
`CompletelyNormalSpace` is separation of separated sets, which is what 5.1 and 5.2 use.

## Repairs in full

**R1. (*) and its preservation.** Let N be countable, elementary in H(theta), P in N. (*) says: for p in P n N and countably many dense subsets D_j of P n N, not necessarily in N, some q <= p forces G to meet
every D_j. (Applied to D n N for D in N this includes N-genericity.)

*Sacks.* Build p_0 = p, p_1, ... in N. At step j let s run over the finitely many nodes just above the j-th splitting level of p_j. Each cone p_j|s is in P n N. Replace it by a member of D_j below it. The union is
again in N, being a finite union. The fusion q forces that G contains one of finitely many members of D_j, for each j.

*Miller.* Choose t in D_0 below p, with first splitting node a. For each successor a^n in t choose t_{a^n} in D_1 below the cone of t at a^n, and continue. The choices are made one at a time, each in N; the whole tree
of choices need not be in N. Let q consist of the nodes that survive all choices. A splitting node of a chosen tree keeps all its successors, so q is a Miller tree.
Every branch of q passes through a chosen tree of level j, whose cone in q lies below that tree. So q forces G to meet D_j. (For Laver forcing the new stems destroy the splitting at the
intermediate nodes, so this argument does not apply.)

*Iterations.* Let P_z be a countable-support iteration, with each iterand forced to have (*), in N. For w < w' in N n (z+1), D dense in P_{w'} n N and r in P_{w'} n N put

  D[w,r] = {d|w : d in D, d <= r} u {s in P_w n N : s incompatible with r|w}.

This is dense in P_w n N: if s_0 is compatible with r|w take s_1 in N below both, then d in D below s_1 followed by r on [w,w'); now d|w <= s_0. Starting from the given D_j on P_z, close under D -> D[w,r].
This gives a countable family F_w of dense subsets of P_w n N for each w in N n (z+1).

Claim, by induction on w' in N: let w < w', w in N, let q_w in P_w force that G_w meets every member of F_w, and let q_w force that the name rho denotes an element of P_{w'} n N with rho|w in G_w. Then there is q in P_{w'} with q|w = q_w which
forces rho in G_{w'} and forces G_{w'} to meet every member of F_{w'}.

* *w' = u+1.* By induction we may take w = u. In V[G_u] the model N[G_u] is elementary in H(theta)[G_u]. For D in F_{u+1} let D/G_u be the set of d(u)[G_u] with d in D and d|u in G_u. It is dense in Q_u n N[G_u]:
  an element of this poset is the value of some name r' in N; as G_u meets D[u, (1,r')], some d in D with d|u in G_u has d(u)[G_u] below that value. Now apply (*) for Q_u in V[G_u] to N[G_u], rho(u)[G_u] and these countably many sets.
* *w' limit.* Take w = w_0 < w_1 < ... in N cofinal in sup(N n w') and list F_{w'} as D_0, D_1, .... Build q_n in P_{w_n} with q_{n+1}|w_n = q_n and names rho_n (rho_0 = rho) for elements of P_{w'} n N such that q_n forces rho_n|w_n in G_{w_n}
  and G_{w_n} meets F_{w_n}. In V[G_{w_n}] let r = rho_n. G_{w_n} meets D_n[w_n,r], and not in an element incompatible with r|w_n. So there is d in D_n with d <= r and d|w_n in G_{w_n}. Let
  rho_{n+1} be such a d. Apply the induction hypothesis to w_n < w_{n+1} and rho_{n+1}|w_{n+1}. Let q be the union of the q_n. For m >= n it forces rho_n|w_m in G_{w_m}, because rho_m <= rho_n. The support of rho_n is a countable set in N, so it lies in N and below sup(N n w').
  Hence q forces rho_n in G_{w'}, so G_{w'} meets each D_n.

With w = 0 this is (*) for P_z. The same applies to the tail of an iteration in V[G_i], which is again such an iteration.

**R2. V in models 13 and B.** The hypotheses hold: the ground is L, the iterands are Sacks or Miller forcing (`Forcing/Sacks/Tree.lean`, `Forcing/Miller/Tree.lean`) with countable supports and length omega2, every intermediate model has CH, and c = 2^aleph1 = aleph2.
* Fix in V names for X, the dense set omega, x and the sequences y_i, A_i, B_i. For i of cofinality omega1 the names for A_i, B_i become names for the tail P_{i,omega2} in V[G_i]. Let N_i and an enumeration of it be chosen in V[G_i] by names fixed in V.
  The real t_i that codes the collapse of N_i with the images of the tail and the two names depends only on G_i. By properness it is in V[G_{i'}] for some i' < i.
* Pressing down in V[G], and CH in the V[G_h], give h and t in V[G_h] such that T = {i : t_i = t} is stationary. **Whether i is in T is decided in V[G_i].**
* *Genericity.* Let d >= h, and let q in P_{d,omega2} force T to be stationary. Its support is bounded by some e < omega2. Extend q to q' forcing i in T for some i > e. By the previous point q'|i already forces this. So q'|i may be followed by any condition of
  the tail P_{i,omega2}, and it is still below q. This gives, in V[G]: for every p in the collapsed poset there are unboundedly many i in T for which the copy of p is in G.
* If n is in A_i, some condition of G below the copy of p forces this. By elementarity n is in A*_p. So A_i is a subset of A*_p, and A*_p is in L(x). In the same way B*_p is in L(y_i). It is in V[G_h], hence in C_i, so it is in L(x).
  No finite set is in L(x): otherwise x is isolated, {x} is in every C_i and in L(x), so in L(y_i), and y_i = x. Hence these countably many sets have a pseudointersection M0 in V[G_h].
* Let M be an infinite subset of M0 in V[G_d], d >= h. For i > d in T the sets of p in P_{i,omega2} n N_i forcing some n > j of M into A_i (or into B_i) are dense in P_{i,omega2} n N_i, since M is almost contained in A*_p and B*_p. They are in V[G_i], not in N_i.
  By (*) in V[G_i] some condition of the tail forces G to meet all of them. By the genericity argument this happens for some i in T above d. Then M meets A_i and B_i in infinite sets, and A_i, B_i have disjoint closures. So M does not converge. QED

**R3. V in models 2 and 3.** Choose in V, by recursion on v < omega2, names i_v, A_v, B_v and countable sets S_v containing the supports of the names A_v, B_v, so that i_v is forced to exceed the indices of all reals of V[G restricted to the union of the S_w, w < v]. That model has at most aleph1 reals, as CH holds in V,
and c is regular and above aleph1. The Delta-system is then formed in V. Use only v above the first member of the system, so that R is in the union of the earlier S_w. For the fact that
B*_p is in L(x), one v with the copy of p in G is enough. In the enumeration of the dense set omit repetitions. In the repaired SC the extra condition holds because L(x) has no finite member.

**R4. Not A in models A and A1.**
* *The iteration.* In Lean the iterand is a copy of random forcing given by an enumeration (`FSRandomStageWith`). By induction the iteration is equivalent to the finite-support iteration of the random forcing of each stage, and has the same extensions.
* *Subiterations.* For S a subset of omega2 let P_S use only the stages in S, with the random forcing of the P_{S n a}-extension at stage a. P_S is a complete suborder of the whole iteration, because random forcing is Suslin ccc: a countable maximal antichain
  of the smaller random forcing stays maximal, by absoluteness (Judah-Shelah, *Souslin forcing*; from memory). P_S is isomorphic to the iteration whose length is the order type of S.
* *Codes.* Let D be a name for a subset of omega1. By ccc there are S of size aleph1, a bijection e from omega1 to S, and for each x < omega1 a hereditarily countable P_{S_x}-name for the truth value of "x in D", with S_x a countable subset of S.
  Code the order that e induces on omega1 and these names, with e(a) replaced by a, by a subset of omega1. For a club of d, S_x is a subset of e[d] for all x < d. So the code up to d determines the order type g < omega1 of e[d] and a P_g-name for D n d.
* *Partition.* P_g is an initial segment of the iteration, so `fsRandom_ground_bound` applies to every function in its extension. Given a P_g-name Y for an infinite subset of omega, ccc gives countably many possible bounds for its next-point function, and one b above them all mod finite. Take b
  strictly increasing with b(n) > n, cut omega into intervals such that each right end exceeds the value of b at the left end, and colour them so that each colour occurs infinitely often. If Y met colour k in a finite set, the next-point function of the complement of that colour would be
  eventually below that of Y, so eventually below b. It exceeds b at the left ends of the intervals of colour k. Contradiction. So Y meets every colour in an infinite set, and is split by every piece.
* *Construction.* Work in the ground, where diamond holds: L for A, and L with aleph_{omega+1} subsets of omega1 added for A1. At a limit d decode the guess. If it gives a name for a subset of d, let Y name the set F(d, B|d, D n d) of MHD 5.2, or omega where that set is not infinite, and use the partition for Y.
* *In the extension.* Stationary sets stay stationary (ccc). Compactness of a countable open set of the space is absolute. If D does not have compact closure, then D n d does not have compact closure in d for a club of d. Otherwise, by pressing down, D n d lies below one fixed bound for stationarily many d, so D is countable,
  and its closure is compact. So at some d the guess is right and D n d accumulates at every d+n. As in MHD the closure of D is co-bounded. Hence closed sets are compact or co-countable, and
  the space is countably compact, first countable, hereditarily separable and not compact.

**R5. Uses of OCA in Lean.** In `CompactHausdorffBatch13NSVOCA.lean` the hypothesis occurs in three theorems.
* `oca_not_completelyNormal_of_gammaNSpace` passes it to `oca_not_completelyNormal_gammaN`.
* `oca_compact_t2_separable_completelyNormal_countablyTight` passes it to the same theorem, after two reductions that have no axiom among their hypotheses.
* `compact_t2_completelyNormal_sequentiallyCompact_of_oca_and_mooreMrowka` passes it to the previous one.

`oca_not_completelyNormal_gammaN` is in `Spaces/CompactHausdorffBatch10NSVGammaN.lean`. It applies `hOCA` once, to S = range (tripleCode A), the image of the triples from omega1. The lemmas for the two alternatives (`oca_half1_contradiction`, `oca_half2_contradiction`) take only the resulting set H or cover C.
So size aleph1 suffices. *Transfer*: an injection of Bool^3 into omega gives a closed embedding j of omega -> Bool^3 into omega^omega. The colouring is the restriction of `ocaEdge` or its converse, an open set U of the whole square. The set
{(x,y) : x, y not both in the range of j} u (j x j)[U] is open and symmetric, and it agrees with the colouring on j[S]. Apply `OCAAleph1` to j[S] and pull back.

## Notes on the correct proofs

* **2.1.** The levels met by an ultrafilter form an initial segment of h, since a member of a level is almost contained in a member of each earlier level. So the count is the sum of c^|b| over b <= h, which is 2^h.
* **2.2, c = aleph2 = 2^aleph1.** The chains have length less than c, so there are at most c^aleph1 = 2^aleph1 = c of them. The matrix must also refine a shattering family; this can be arranged at the same steps. The direction from "n > c" does not need c <= aleph2.
* **2.3.** Work below a node that forces the assumptions on X. The nodes t chosen along the aleph1 steps are dense in S, and D_a is open under almost inclusion, so the final set is forced into D_a by all of S. The hypotheses hold for 7a (`exists_ctm_model7a_st_ma_sigma_centred` gives t = c = aleph2 = 2^aleph1) and
  for the coherent tree model as constructed in `universe-combinations.md`. The conclusion agrees with 2.2, since the argument shows h = aleph2 there.
* **2.4.** For q in Q and a name for a closed nowhere dense set K, the set of ground reals that q forces into K is closed and nowhere dense. For a limit of cofinality omega, use for each earlier stage the set of reals which that stage already forces into K. In both cases a meagre set contains at most aleph1 of the chosen
  aleph2 Cohen reals. The construction is a finite-support iteration of length aleph_{omega+1} over L (`LargeMAModel.lean`), so 2^aleph2 = c.
* **3.1.** The length of s is a supremum of countably many ordinals below t, and t is regular and uncountable. A finite set of naturals gives a finite set of indices n because the x_n are distinct.
* **4.1.** Hereditary separability follows from MHD 5.2: if D has noncompact closure, some countable D n d is dense in a final segment. The space is locally countable, so a set with compact closure is countable. For 9b and 9d,
  the library models 9b and 9d themselves (`exists_ctm_random_over_cohen`, `exists_ctm_random_over_large_bounding`) are plain random extensions; the extra Souslin-tree forcing used for the *realised* rows of `universe-combinations.md` is not part of them.
* **5.1, 5.2.** Successors are isolated in omega1, so the closure of a set of successors in gamma(A) adds only limits. The sets a_e are almost disjoint, hence distinct, and Z is uncountable.

## Cited theorems

| Source | Status | Supports the use? |
|---|---|---|
| Moore-Hrusak-Dzamonja, arXiv math/0608641: 5.1, 5.2, 6.1, 6.6 | statements and proofs read | Yes. 6.1 has no hypothesis on the ground. 6.6 needs Borel iterands equivalent to their product with P(2)+, a proper countable-support iteration of length omega2, and invariant at most aleph1; it needs no CH. In 5.1 the map on infinite sets should be the complement of the set printed (a slip there) |
| Dow, *Compact C-closed spaces need not be sequential* | read section 2 | Yes: "at least n" is remarked after Proposition 2.1. Corollary 2.3 needs more than \|I\| Cohen reals, true for a space of weight aleph1 in models 2, 3 and 5b |
| Dow-Eisworth, *CH and the Moore-Mrowka problem* | read abstract and introduction | Yes, no large cardinal |
| Dow, *Generalized side-conditions and Moore-Mrowka*, Theorem 0.1 | read the statement | Yes: a separable countably tight compactum of size 2^c is not sequential |
| Dow-Pichardo-Mendoza, Theorem 6.2 | read the statement | Yes. The ground satisfies CH |
| Nyikos, *Sequential extensions*, Theorem D | read in the author's version | Yes. That version credits [Ny2]; a search result says the published version credits [BN] |
| Judah-Shelah, *The Kunen-Miller chart* | abstract, through a search | Yes: the old reals keep outer measure one after omega2 Laver reals, so non(N) = aleph1 over CH |
| Nyikos-Soukup-Velickovic 0.10 | no accessible copy found | Not needed: 5.1 is proved directly |
| Balcar-Pelant-Simon (h) | not read | Only t <= h <= s, b and the definition are used; standard |
| Balogh's theorem; PFA(S)[S] gives B | not read | The first is in Lean (model 12). The second is not used |

## Table, rules and rows

* No value contradicts the table of `universe-properties.md`. The newly filled values are A in 17 models, V in 18, J in 10.
* The rules X => T, X => ~V, E => J, ~X & ~Hu => ~T, ~X & D => ~T, A & J => B, and (D: I <=> BN) hold in all 27 models.
* Over the 101 rows the rules decide T in 86 (34 true, 52 false), J in 66 (true), V in 34 (false) and I in 68 (2 true, 66 false), with no conflict. T stays open in 15: cells 1, 2, 2B plain and Q, and the three rows with t > aleph1. If c = aleph2 the last three have T and not V.
* Section 2.3 decides T only for the *constructed* models of cell 1 plain, not for the rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
