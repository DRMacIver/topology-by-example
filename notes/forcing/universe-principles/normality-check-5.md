# Referee report on `normality-2.md`

Labels as in the manuscript; N1 = `normality.md`. "Checked" means that I wrote out the proof myself. Nothing was built in Lean.
All statements about the library come from reading the sources. I ran `tools/universe_rows.py` on the values files (section 6).

> **Correction.** This report confirmed Theorems 5 and 5c of `normality-2.md`. Both are false as stated; the
> reason is given at the head of that paper and in `normality-check-6.md`.

## 0. Errors and omissions, by importance

1. **Corollary 6(b) and the log entry on it (Q1) are too weak.** The entry says that diamond at every stage cannot be had from the free
   choice in Lemma 5a. It can. **~UC and Hp hold in the library's own model `realised_continuumHypothesis_souslinHypothesis`**, with no
   Add(omega1,1), and the quoted theorem of Shelah is not needed. Proof in section 3.
2. **Lemma 11 is wrong as written at one point.** The reflecting b < d must be **limit** ordinals. If b = c+1 and c is in ran h_d, there is no
   node of T_{<b} of height above max(ran h_d n b) = c, so t' does not exist. Repair in section 5.
3. **Theorem 12 needs two additions.** (a) T(f) must be built by diamond *at the stage at which it is used*: a tree T(f) built earlier may have been
   destroyed since. (b) T(f) is omega-branching, but `settlingPoset_souslinTree` and `IsBinarySouslinTreeIn` are about binary trees. Repair in section 5.
   The models are new iterations, not the library's models.
4. **Theorem 8, step (2).** "u contained in C_a" does not say that u restricts coordinate a, so the descent need not end at a coordinate with value 1.
   Replace u by a basic clopen subset of u which requires 1 at a.
5. **Theorem 4(i), Theorem 4a.** "e a limit point" does not make c(e,m) < e as a code of a pair or triple. Restrict E0 to the club of e closed under the coding
   (and, in 4a, under the bounds on the coordinates of the boxes).
6. **Theorem 1** needs the convention that a Souslin tree is normal: each node has extensions at all heights and two immediate successors
   at the levels used. Without it, forcing with S may be trivial. Every Souslin tree becomes normal after removing countably many nodes and
   passing to a club of levels.
7. **Omission in Corollary 6(a).** `realised_noSouslin_cohen_power` (`Forcing/ProperModels/CohenModel.lean`, cell 8, power S) is also an instance of
   `realised_souslinFree`, with Cohen forcing as the other poset. Theorem 5c gives Hp and ~UC there too.
8. **Theorem 5, wording.** `IsPicIn` gives some q, which may already decide whether e is in A_x. So q cannot be "extended" at 2x afterwards;
   the choice has to be made in the coordinate step, as Theorem 5c says. The proof is right with that reading.

## 1. Verdicts

| Result | Verdict |
|---|---|
| Theorem 1 | CORRECT (state the convention in item 6) |
| Lemma 2, Corollary 3 | CORRECT |
| Theorem 4 (i) | CORRECT AFTER REPAIR (item 5) |
| Theorem 4 (ii)-(v) | CORRECT |
| Theorem 4a | CORRECT AFTER REPAIR (item 5) |
| Theorem 5 | CORRECT (reading of item 8) |
| Lemma 5a, Lemma 5b, Theorem 5c | CORRECT |
| Corollary 6(a) | CORRECT, and one more model (item 7) |
| Corollary 6(b) | Conditional statement superseded: Hp HOLDS in the library's model (section 3) |
| Lemma 7, Theorem 9, Corollary 10 | CORRECT |
| Theorem 8 | CORRECT AFTER REPAIR (item 4) |
| Lemma 11, Theorem 12 | CORRECT AFTER REPAIR (items 2, 3) |

No gap remains and no statement is false, apart from the log entry in item 1.

## 2. Section 1 and 2 of the manuscript

### Theorem 1
*Step 1.* K_N = {x in K : supp x contained in N}: if x is in K and supp x is in N, then x = r(x) is in cl(K n N); conversely points of K n N have support in N, and this is a
closed condition. X_N = X n K_N is closed in X and open in K_N. If open sets G_a of X_N separate D, then r^{-1}(G_a) n X is open in X and
contains d_a, as r(d_a) = d_a. (D is contained in N since omega1 is.) So D stays unseparated.
*Step 2.* If S* were not stationary, the reduction of N1 for the neighbourhoods O_a would separate D. On a club C0 closed under g, e < e' in S* n C0 gives g(e) < e' <= g(e'), so g is injective.
For e in S* the point d_{g(e)} is in cl V_e, and Frechet-Urysohn gives the sequence y(e,m) in V_e, hence the codes a(e,m) < e and n(e,m).
*Step 3.* The counterexample lies in V[b], and Steps 1 and 2 are done there; its data are countable for each e, or are coded on omega1. A level z(e) of S which decides the countable information at e
exists in V because countably many dense open sets of nodes contain a common final part of the tree. The function z does not depend on A, and A is defined from b, z and S* n C0. The sets D_A and D_{A'} are closed, as D is closed discrete, and disjoint, as g is injective.
Normality gives W and W'. The base must contain the empty set and be closed under finite unions; then r(a,n) exists by compactness.
*Step 4.* By the ccc there is a club E1 at whose members e the values r(a,n), a < e, are decided at level e and are below e. So the node t of level z(e) >= e decides I. For
e in A, y(e,m) is in W for almost all m, and in C(a,n), so in B_r; for e not in A it is in W', so not in B_r. So t decides whether e is in A, but the successors of t give
different answers. The number of e needed is one, in the intersection of a stationary set of V[b] with clubs. Correct.

**Tests against results in the other direction.** Steps 3 and 4 use only the data of UC, so UC fails in V[b]. An uncountable Q-set and U_w(E) each give UC.
So V[b] has no uncountable Q-set and no uniformised ladder system. This agrees with `souslinTree_not_existsQSetIn` and Theorem C of N1.
* "LC and an uncountable Q-set give ~Hp" and "LC and U_w(E) give ~Hp" are never triggered in V[b].
* "A Souslin tree gives LC" is consistent with Hp: LC alone does not give a space which is not hereditarily paracompact.
* The models with a Souslin tree and ~Hp (6b, 7a and similar) use Q-set or uniformising posets after, or cofinally with, the trees. They are not extensions by a tree at the last step.
* In finite-support iterations which use Souslin trees cofinally, UC fails at the stages just after a tree and may return later. No contradiction with Theorem 12.

### Lemma 2, Corollary 3
A space of weight aleph1 is coded by a subset of omega1 and open sets by subsets of the base, so nothing changes if no omega1-sequence is added. Both directions need Step 1
in the model concerned; it is a theorem of ZFC. The plain rows come from `UniverseProfile.realised_withoutTree_of_power` (`PowerCollapse`), whose
posets have a complete enough closure to add no omega1-sequence, so Lemma 2 applies. The count 60 = 15 x 4 is right.

### Theorem 4
(i) with E0 as in item 5: r of Step 3 works at each e closed under it. (ii) clear. (iii) Let {x_a : a in A} = union F_n and its complement = union H_n, relative to the Q-set, with F_n, H_n increasing
and closed. Put r(s) = 1 iff the least n with [s] n F_n nonempty is at most the least n with [s] n H_n nonempty. For a in A, x_a is in some F_n and [x_a|m] misses H_n for large m.
The other case is the same. (iv) F has to be defined on all functions of countable length to omega1; these are coded by functions to 2 on a club, which is the usual
form of the weak diamond. UC for the complement of the guessed A contradicts stationarity. (v) as above.

### Theorem 4a
For e closed under all bounds, membership of x in B(a,n) or its closure, a < e, depends only on x|e. If e is in A then K n (intersection over j of cl b_j) is inside the open set B(a,n), and compactness gives
b_j n K inside B(a,n) for almost all j. If e is not in A then y(e,m) is in b_j n K and not in B(a,n), for each j. Correct.

### Theorem 5, Lemma 5a, Lemma 5b, Theorem 5c
**The Lean forcing is the one treated.** `ProperIteration.souslinFree A = alternate A (TreePoset.iterSpec ...)`: length omega2, countable supports, A at even stages (limits
are even), and at odd stages the tree poset of that stage (`eval_eq_treePoset`). Every theorem of `RealisedSouslinFree.lean` goes through `realised_souslinFree` over a ground model of CH. The other posets are
Mathias, Miller, filter-Miller, Laver, Hechler, narrow, promise, wide, Sacks, and mixtures with Cohen forcing at limits.

*Lemma 5a.* In `TreePoset/Poset.lean` a condition is (a,F) with a an antichain, each tree of a node of a watched by a promise in F, and a height at which every
promise in F spreads (`Good`, `Spread`). `exists_watch` gives the promise Z_T; `Spread.raise` moves the height up to c. Choose z in a member of Z_T, free from a,
of height c, then infinitely many pairwise disjoint free members s of each Z without z. The members of Z above s are a promise, so `exists_spread` applies to it. At a height d which serves countably many
requirements, enumerate them in type omega and choose the nodes w_u and members t alternately. Each requirement has infinitely many disjoint candidates, so finitely many earlier choices do no harm.
The new antichain is a' = a, y and the w_u. At height d the t are free from a': not above a by `Free.above`, not above y as s misses z, and not equal to any w_u. A node of T of height in
[e,c+1] added later would be comparable with y, or above a node of a, or below some w_u. So y is as stated. The new nodes are in T, which Z_T in F watches, so F need not grow. Correct.

*Lemma 5b.* N contains names for X, C and the sequence (g_i); q is N-generic, and may be cut to its restriction to g_e = sup(N n g), which is still N-generic. X n e is in V[G_{g_e}],
because the relevant dense sets lie in P_g n N. Fix in advance a bijection of omega with e and code X n e by a real, so CH below g is not even needed. Only omega many nontrivial coordinates
are needed between g_e and g_{e+1}; so "nontrivial cofinally often" suffices.

*Theorem 5c.* The stage g of cofinality omega1 is even, so A is used there and R at g+1. A Souslin tree T of stage g exists by Lemma 5b. It survives A: `mathias_souslinDecides`,
`preservesSouslin_miller`, `preservesSouslin_laver`, `fmPoset_souslin`, `preservesSouslin_of_finitelyDecisive`, `supplies_wide_preservesSouslin`; Hechler and narrow are sigma-centred, Cohen forcing is
countable; for Sacks forcing `sacksIter_souslin_dense` at length 1. Then R at g+1 acts on T.
Let x < y be moved by the isomorphism h. In the recursion producing q (`Master.exists_master`, `succ_step`) the value at coordinate x may be any lower bound of the generic sequence.
For R, the q of `TreePoset.exists_master` is exactly the union of the sequence and its image, so Lemma 5a applies to it. Take last value 1 at x and 0 at y. The coordinate y is not in N, and x is not in N', so
the choices do not interfere. Later coordinates are treated below this q. Then e is in C_x n C_y, r_x|e = r_y|e, and the clause of UC is both true and false. Correct.
*For Lean*, avoid quotient iterations. The data d lie in V[G_g]. Choose p* in P_g, generic for N_x and N_y and forcing e into E0; P_g has a dense set of size aleph1, so aleph2 many x have the same p*, e and
isomorphism type. Then run `succ_step` from g instead of 0.

## 3. CH with Souslin's hypothesis: settled

**Theorem A.** Let P be the library's iteration in `Forcing/NoNewReals`: countable supports, length omega2, `TreePoset.iterSpec` at every stage, over a constructible ground model. Then diamond holds in V[G_a]
for every a < omega2. Hence UC fails and **Hp holds in V[G_{omega2}]**.

So Hp is true in `realised_continuumHypothesis_souslinHypothesis`. The value of F there does not follow.

*Proof that UC fails, given diamond at each stage.* Diamond gives a Souslin tree at each stage, so R is nontrivial at each stage. CH holds in the ground model and all iterands satisfy `IsPicIn` (`isPicIn_treePoset`).
Theorem 5c applies, and Theorem 4(i) gives Hp.

*Proof of diamond at each stage*, by induction on a. For a = 0 it holds in L. No stage adds reals (`iterSpec_spec`).

**Successor a = c+1.** Work in V' = V[G_c]. Let T be a binary Souslin tree. For b in 2^omega (extended by 0) let T+b be the tree of all x+b restricted to dom x, x in T; it is Souslin. The group H of those b
with T+b = T is countable: fix x0 in T of height omega; then b in H implies that x0+b is in the countable level omega of T. So there are infinitely many distinct trees T_n = T+b_n. In the library a node is a
pair (T,x), so nodes of distinct trees are different and unrelated.

*Lemma 5a for countably many trees.* Let (a,F) be the union of an R-generic sequence for N, with all T_n in N and e = N n omega1, and let i_n in {0,1} be given. There are (a',F) below (a,F) and y_n in T_n n a' with last value i_n, such that in every
extension y_n is the only node of T_n of least height among those of height >= e.
Proof: at height c choose alternately z_n in T_n, in a member of the promise watching T_n, free from a, and members s_{Z,k} (Z in F, k < omega), free from a, pairwise disjoint, such that no z_n is in any s_{Z,k}. Each choice avoids finitely
many nodes, which is what `Spread` allows. Put y_n = z_n followed by i_n. Then use the second recursion of Lemma 5a at one height d, for the nodes u of all T_n with e <= height(u) <= c+1.

*Diamond.* For each e fix an enumeration (alpha^e_n) of e in V'. Let S_e be the set of alpha^e_n such that the generic antichain has a unique node of T_n of least height >= e and its last value is 1. Given names X, C and p, take N
with these and an N-generic sequence below p. Its union decides X n e and forces e into C. Choose i_n = 1 iff alpha^e_n is put in X. The condition (a',F) forces S_e = X n e.

**cf(a) = omega1.** Lemma 5b; the iterands below a are nontrivial by the induction hypothesis.

**cf(a) = omega.** Let c_n increase to a, let T_n name a Souslin tree at stage c_n, and let (alpha^e_n) enumerate e in V. Let S_e be the set of alpha^e_n such that at coordinate c_n the least node of T_n of height >= e is unique with last value 1.
Let X, C, p be given. Take the tower of models of the library's induction (`Ctx`, `Suit`, `Unif`, `Step`) with K containing all the data and e = K n omega1. In V build:
filters g_n on K n P_{c_n}, conditions q_n which are lower bounds of g_n and generic for the models of the tower assigned to [c_n,a), and p_n in K n P_a decreasing from p with p_n|c_n in g_n, such that p_{n+1} meets the n-th dense set of P_a in K and
**decides whether alpha^e_n is in X**. It can be found because g_n is K-generic. It is chosen before anything is done at coordinate c_n.
*Step from n to n+1.* First pass from c_n to c_n+1 (`Ctx.step_succ`): get a K-generic filter g' for P_{c_n+1} containing p_{n+1}|(c_n+1) with g'|c_n = g_n. At coordinate c_n it induces a sequence whose union (a,F) is a condition
below q_n. By Lemma 5a, q_n forces a condition (a',F) below it whose bit is 1 iff p_{n+1} puts alpha^e_n in X. This extension is made inside the next model of the tower. Now restore genericity for the remaining models as in
`Ctx.restore`, with one change: there the lower bounds of g' form a set E used as the starting point; replace E by its subset E n B, where B is the set of conditions of P_{c_n+1} which force the bit to have the prescribed value. B is
downward closed, and the function (c,e,i) -> B belongs to the parameters of the tower; so the argument is unchanged. Finally apply `Step` from c_n+1 to c_{n+1}, which leaves the coordinates up to c_n alone.
*Limit.* q_{n+1}|c_n = q_n, so q = union of the q_n is a condition of P_a, below all p_n. It forces e into C, since the p_n meet all dense sets in K, and S_e = X n e, since each bit is fixed at its own coordinate. QED

*Why the author's objection does not apply.* The special choices needed at earlier coordinates concern the traces on K and the heights of later models in the tower. Within one coordinate, K-genericity fixes only the union (a,F) below height e. The last value of the first node above e is free,
the next model of the tower contains the choice, and further genericity only extends it. The decision about alpha^e_n is made by a condition in K, before coordinate c_n is treated.

**Theorem 5 with Add(omega1,1)** at stages without Souslin trees is therefore not needed. By Theorem A there are no such stages.

## 4. Section 3: Lindelof cones

*Lemma 7.* The space of functions f with f(k) clopen of measure < 2^-k is a product of countable discrete sets, so Polish, and its ground-model part is nonmeagre. "f(k) = v_k infinitely often" is comeagre. The full sequence of complements is in V. Correct.

*Theorem 8.* (1) is right: I and the t_e are in W, LC gives J, and (Nl) is used for countably many null sets t_e n K_e n G. A null G at stage b has null preimages. (2) *Repaired:* let u n G be nonempty and null, u basic, contained in C_a, a >= a'.
Choose a point of u n G; its coordinate a is 1, so replace u by u n {coordinate a is 1}, still basic, meeting G, null on G. Let e >= a be the largest coordinate restricted. If the value required at e is 1, projecting gives a clopen t at stage e with t n K_e n G nonempty and null (half of the
measure over K_e is on the side 1), against (1). If it is 0, then e > a; pass to t n G at stage e, nonempty and null. There are finitely many restricted coordinates, and at a itself the value is 1, so (1) is contradicted after finitely many steps.
(3) In the extension Y has new points. Emptiness of u n G and its measure are properties of the clopen algebra, by compactness, so (1) and (2) keep their meaning. The countable subunion O' of full measure is a countable subset of the algebra, hence in W. The cover of O n G is taken in a space with a countable base.
Point-countability: y|omega is in W, as no countable sequence is added. Correct.

*Theorem 9.* The induction needs LC and (Nl) at all stages. The old reals are nonmeagre at the end, so also at each earlier stage. Limits of cofinality omega: an uncountable set of conditions with supports in one stage; cofinality omega1: Delta-system and finite supports;
above omega1: the family of size aleph1 appears earlier. Correct.

*Corollary 10.* The two classes of iterands are those of `SouslinFree/Preserve.lean` (`Coloured`) and `QSetIteration/Class.lean` (`NiceBy`: `CentredColours` with `Linked`, or `Settles`). Compatibility of a condition below one of colour n with all of colour n gives common
lower bounds of finitely many conditions of colour n by induction, so the poset is sigma-centred. A ccc poset which settles countable families adds no countable sequence. The Luzin set is in the ground model, or consists of the first aleph1 Cohen reals; in the second case V is the model with them, and it satisfies CH. Correct.
There is no conflict with the rules: b = aleph1 in `realised_qset_noTree`, so "LC and a Q-set" does not decide Hp there.

## 5. Lemma 11 and Theorem 12, with repairs

*Lemma 11, repaired.* Fix by diamond guesses A_d for subsets of the tree, coding T_{<d} by d for club many d. Say that b < d reflects A_d if **b is a limit ordinal** and every node of T_{<b} has an extension in T_{<b} above or equal to a member of A_d. At a limit d for which
A_d is a maximal antichain of T_{<d} with cofinally many reflecting b, and for given t, v choose such b above dom t and dom v. For d in E, ran h_d n b is finite and b is a limit, so there is a height c < b above dom t, dom v and all of ran h_d n b. By (P), T_c has t' above t agreeing with v and with f_d on
ran h_d n [dom t, b). Extend t' inside T_{<b} to t'' above a member of A_d. Its domain is below b, and [c,b) contains no point of ran h_d. From t'' go up to d through heights between the points of the ladder, each time using (P) with the finite set of prescribed values. The union s is put in T_d. It disagrees with f_d at most at the points below
max(dom t, dom v), finitely many. (P) holds at d. If A is a maximal antichain, the b which reflect A are a club, those which are limits are a club, and so are the limits of these. Diamond gives d with A_d = A n T_{<d} there, and A is contained in T_{<d}. So T(f) is ccc; it splits everywhere, so it has no uncountable branch.

*Agreement at earlier d'.* A node s of height a must agree with f_{d'} almost everywhere for d' < a. This passes to successors, as only d' <= dom s matter and s|d' is in T_{d'}, and to limits for the same reason.

*Theorem 12, repaired.* (a) At each stage handled by the bookkeeping, take the next name f and construct T(f) **in that stage's model** by diamond. An intermediate stage is an extension by a ccc poset with a dense set of size aleph1, and keeps diamond. There are aleph2 pairs (ladder system, f), all appear at intermediate stages, and each is treated once; the function added stays.
(b) Replace T(f) by its binary form: code the value n by n ones followed by a zero, at limits take unions. The set of all initial segments is a binary Souslin tree, and at a club of heights it has the same branches. Then `settlingPoset_souslinTree` applies. Or prove settling for all ccc omega-distributive trees, with the same proof.
(c) The preservation theorems of `SouslinFree` and `QSetIteration` are for all iterands of the two classes, so the thirteen values are kept, Theorem 9 applies, and LC and U_w(E) hold. By N1, F fails and Hp fails.
*Against Theorem 1:* stages after T(f) satisfy ~UC, but the final stage has no last iterand. U_w(E) gives UC there. Consistent.

## 6. Values and counts

* I loaded `notes/forcing/universe-principles/values-*.yaml` with the rules; 362 models close without a conflict. Adding "UC fails, Hp holds" in `realised_continuumHypothesis_souslinHypothesis` and in `realised_noSouslin_cohen_power` also gives no conflict.
* `values-normality.yaml` may get these two models for UC (fails) and Hp (holds), kind paper.
* The CH S row now has Hp true. Hp false there, and F in this model, are not decided by the arguments here.
* Corollary 6(a): 12 power and 9 plain models are counted correctly; the power model above is the thirteenth.
* The 32 rows of Q5 are counted correctly (26 + 4 + 1 + 1). The claim in Q4 that F refutes UC when each code carries only countably many sets Z is correct.

## 7. Order of lemmas for Lean

**Theorem 1.**
1. Reduction to weight aleph1: the retraction in `CompactHausdorffBatch12GruenhageKoszmider.lean` (`corson_retract_exists`, private there), `corsonCompact_hereditarilyMetaLindelof`, `corsonCompact_frechetUrysohn`.
2. Gruenhage-Koszmider (a) for an open subspace: `MaMetaLindelof.gk_induction`, with `SepProp` at regular cardinals above aleph1 (as in `UniverseProperty.MA1_imp_Hp`), and at aleph1 from aleph1-collectionwise Hausdorff.
3. Stationary reduction: from an unseparated D to S*, g, y(e,m).
4. Define UC (a statement about subsets of omega1) and prove `¬Hp → UC`. Also `U_w(E) → UC` (`ConeSpaces.LadderUniformisation`) and Q-set `→ UC`.
5. Reading of UC in a transitive model.
6. UC fails after a Souslin tree: `IsBinarySouslinTreeIn.exists_level` (dense open sets contain a final part of the tree) and the files on extensions by a tree, for level z(e) and club E1. Then Corollary 3; plain rows by `realised_withoutTree_of_power` and Lemma 2.

**Theorem 5c.**
1. Lemma 5a, for countably many trees at once: `exists_watch`, `Spread.raise`, `exists_spread`, `exists_infinite_level`, `insert_promise`.
2. Lemma 5b, and `diamondIn_implies_existsBinarySouslinTreeIn`.
3. A Souslin tree at the stage after A: the preservation lemmas named in section 2.
4. Variant of `exists_coord` and `succ_step` with a prescribed bit for `treePoset`; `exists_isomorphic_submodels_of_ch` with height in a given stationary set; master conditions from a stage g on.
5. UC fails in `souslinFree A`; add this to `realised_souslinFree`; plain rows by the collapse.

**Theorem A.** 5c.1; diamond at successors; diamond at cofinality omega1 (5c.2); `Ctx.restore` for a downward closed set of lower bounds in place of all; the recursion at cofinality omega with `Ctx.step_succ` and `Step`; then 5c.4-5 for `TreePoset.iterSpec` with `iterSpec_spec`.

**Theorems 8, 9.**
1. The clopen algebra of the family (`Resolved/LindelofCones`, `Forcing/LindelofCones`), LC and (Nl) as statements on it.
2. Lemma 7 from a nonmeagre set of ground-model reals.
3. Theorem 8, steps (1), (2) repaired, (3).
4. Sigma-centred steps from `Coloured` and `CentredColours`; steps with `Settles`; limits.
5. The two models; then LC implies ~L.

**Lemma 11, Theorem 12.** The tree with property (P) and limit reflecting ordinals; its binary form, `IsBinarySouslinTreeIn`; `settlingPoset_souslinTree` (private in `SouslinFree/Model.lean`); diamond at intermediate stages; bookkeeping in `SouslinFree` and `QSetIteration`; U_w(E); Theorem 9; the two implications of N1.

## 8. Sources
`normality-2.md`, `normality.md`, `normality-check-4.md`, `BRIEF.md`, the values files, and the Lean files named above. I took from N1, without proving them again here, its section 5, its Theorems 12 and 13, Theorems C and D, and section 10 A2 as it was used.
Gruenhage-Koszmider, Main Result (a), is used as cited by the author.

*This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
