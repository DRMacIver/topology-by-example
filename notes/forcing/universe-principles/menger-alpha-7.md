# menger-alpha, round 9: Al in cell 6B with a Q-set

> **Correction (2026-12-23, from al-6B.md, Lemmas 1-3).**
> - **Lemma R27 is wrong**, and so is its proof. Miller's decoders are continuous on omega^omega, not on 2^omega, so there is no compactness and no common bound m(n). R27 would also give nu > aleph1 from a Q-set and b > aleph1, against `exists_hechler_qSet_tree_smallHitting` (LEAN).
> - *Depended on it:* the consequence and the test in R27; R32 (both families decoded by finite-valued d_xi, and its heuristic); the entry "Lemma R27" in the status after round 9b. These are withdrawn. R28-R31 do not use it.
> - *Survives:* Miller's decoders on omega^omega. On each compact K inside omega^omega there is a common bound. So with b > aleph1 and nu = aleph1, some sequence (y_xi) is decoded by no point of K (al-6B.md, Lemma 3).
> - **Plan JL is refuted as a route to cell 6B.** Over a model with a real dominating the model of the tower, P(A,X) adds a Cohen real (al-6B.md, Lemma 1). Used cofinally this gives cov(M) = aleph2. Gaps (1) and (2) and the GUESSES that they can be closed no longer matter for 6B.

Labels as in menger-alpha.md. Times from `date` (UTC, 2026-12-23), written only once reached.

The question. In cell 6B, with c = b = aleph2, Al is equivalent to HS (MA 4.7). So the question is whether the following can hold together:
- HS (every omega-hitting family has a hitting subfamily of size aleph1);
- b = d = non(M) = c = aleph2 and s = cov(M) = aleph1;
- Borel's conjecture (BC);
- an uncountable Q-set.
HS gives nu_d = aleph1 for every d (thin sets, menger-alpha-6.md), and cov(N) = s = aleph1.

Notation.
- Str = 2^(<omega).
- A set S inside Str is *thin* if it has at most one node on each level.
- For X inside 2^omega and A inside X, a *code* for A is a set T inside Str with X cap lim T = A, where lim T = {x : x|n in T for infinitely many n}. Every relatively G_delta subset of X has a code.

## Refuting side

### Approach R1: the family of codes with countable trace (start 02:51:02)

For X inside 2^omega put H_X = {T inside Str : X cap lim T is countable}.

**Lemma R1** (PROVED HERE, one reader).
(a) If |X| < b, then H_X is omega-hitting.
(b) If H_X has a hitting subfamily of size kappa, then 2^omega minus X is a union of kappa G_delta sets disjoint from X. Equivalently, X is the intersection of kappa F_sigma sets.
Hence HS together with b > aleph1 implies:
(*) every set of reals of size aleph1 is the intersection of aleph1 F_sigma sets.

*Proof of (a).*
1. Let B_i (i < omega) be infinite subsets of Str. Each level of Str is finite, so the nodes with infinitely many extensions in B_i form an infinite finitely branching tree. Take a branch y_i and an infinite C_i inside B_i that converges to y_i: for each k, all but finitely many members of C_i extend y_i|k. Let Y0 = {y_i : i < omega}.
2. For x in X minus Y0, let k_x(i) be the length of the common initial segment of x and y_i. There are at most aleph1 < b such functions, so some increasing m in omega^omega dominates them all mod finite.
3. Let C'_i be the set of members of C_i extending y_i|m(i). It is cofinite in C_i. Put T = the union of the C'_i. Then T meets every B_i in an infinite set.
4. Let x be in X minus Y0 with infinitely many initial segments in T. If x|n is in C'_i, then x|m(i) = y_i|m(i), so k_x(i) >= m(i). That happens for only finitely many i, so infinitely many initial segments of x lie in one C'_i. A sequence of members of C'_i of growing length converges to y_i, so x = y_i, a contradiction.
5. Hence X cap lim T lies inside Y0, which is countable, so T is in H_X.

*Proof of (b).* Let {T_xi : xi < kappa} be a hitting subfamily of H_X. Every branch set {z|n : n < omega} is infinite, so it meets some T_xi infinitely, and z lies in lim T_xi. lim T_xi is a G_delta set and D_xi = X cap lim T_xi is countable. So G_xi = lim T_xi minus D_xi is G_delta and disjoint from X, and the union of the G_xi together with X is 2^omega. QED

Consequences.
- (*) does not use the Q-set, Borel's conjecture or cov(M). It is a necessary condition for Al in every cell with b = c = aleph2, since there Al is equivalent to HS.
- The Laver model has SH (LEAN `smallHittingIn_laver`), hence HS, and b = aleph2. So by R1, (*) holds there. This is a consistency check: if (*) were refutable in ZFC + b > aleph1, the Lean theorem would be contradicted. So R1 cannot refute Al by itself, and the refuting side must use the Q-set.
- So the refuting side asks: do a Q-set X of size aleph1, BC and b = aleph2 contradict (*) for X or for some other set of size aleph1?

End of approach R1: 02:54:53.

### Approach R2: violating (*) for the Q-set itself (02:54:53-02:57:20)

Aim: show that a Q-set X of size aleph1, with BC and b = aleph2, is not the intersection of aleph1 F_sigma sets. By R1 that would refute Al in cell 6B Q.

- *Restating (*) inside an iteration* (PROVED HERE). In a CS iteration of length omega2 with the aleph2-cc, the aleph1 G_delta sets of (*) are coded in some V[G_alpha]. (*) then says that no real added after alpha lies outside X while lying in every F_sigma set F_xi ⊇ X of that list.
- *A forcing that breaks (*).* Let Q_X be the poset of closed sets K with K cap X uncountable, ordered by inclusion. Its generic real z lies in every Borel set coded in the ground that contains X: given K and F = union of K_n containing X, some K cap K_n still meets X uncountably. And z is not in X: remove a neighbourhood of x from K. So any tail that adds a Q_X-generic real over V[G_alpha], cofinally often, violates (*) and hence HS.
  Not checked: whether Q_X is proper for a set X of size aleph1. It is a Sacks-type forcing for the sigma-ideal of Borel sets with countable trace on X.
- *Do the hypotheses force such a real?* Nothing makes the codings of the Q-set add a Q_X-generic real. The Q-set property (every subset is relatively G_delta) does not obviously interfere with (*): if A = X cap G_A, then A is again an intersection of aleph1 Borel sets. BC gives, for X uncountable, a function h such that every g in prod 2^h(n) is eventually different from some x|h. That is a covering statement, and it sits alongside the nu-family that HS supplies (both hold in the Laver model, by `smallHittingIn_laver` and BC there).
Failure point: no step from the Q-set to a real in every F_sigma set containing X. The obstruction (*) is satisfiable in the Laver model, so it can only work through the codings.

## Realising side

### Approach A: almost disjoint coding by Laver-type trees (02:57:31-02:59:02)

Set-up. In V (CH) fix an almost disjoint family {a_xi : xi < omega1} and let X be the set of the a_xi, viewed as reals. A subset A of omega1 is *coded* by d inside omega if d cap a_xi is infinite exactly for xi in A. Then {y : y cap d infinite} is G_delta, so if every A is coded, X is a Q-set. Coding is absolute upwards. A bookkeeping CS iteration of length omega2 over GCH, which alternates Laver forcing with coding posets, would give the Q-set (2^aleph1 = aleph2). BC and cov(M) = aleph1 would come from the Laver property of all iterands, with Laver reals cofinally (standard, BJ ch. 8, not re-read). HS would come from property (H) (MA 2.12).

The coding poset L_A. Its conditions are Laver trees whose successor sets are positive for the ideal I_A generated by Fin and the a_eta with eta not in A.
- *Avoiding a_eta, eta not in A.* Removing a_eta from every successor set keeps them I_A-positive, so this is dense, and the generic d is almost disjoint from a_eta. (PROVED HERE)
- *Catching a_xi, xi in A.* A node t can be pruned to succ(t) cap a_xi exactly when that set is infinite. Forcing d cap a_xi infinite needs such nodes infinitely often on every branch.
- *Fusion.* A fusion limit q is built in a countable model M. For xi in A minus M, catching needs every branch of q to pass infinitely many nodes whose successor set Y (a set in M) meets a_xi infinitely. The set S_Y = {xi : Y cap a_xi infinite} lies in M but can be any uncountable set, and xi outside M need not lie in it.
- *Repair tried.* Under CH there is an almost disjoint family in which every S_Y is countable or co-countable (PROVED HERE). Build a_xi by recursion: meet each of the countably many earlier Y's that are positive for the a_eta, eta < xi, and stay almost disjoint from those a_eta by the usual diagonal choice. With it, conditions whose branches pass infinitely many "co-countable" nodes survive fusion: the exceptions form a countable set, which lies inside M. Laver dichotomy pruning keeps one co-countable half.
- *Failure point.* That dichotomy property is destroyed by the coding itself. After coding A by d, S_d = A is uncountable and co-uncountable. So the property fails in every later model, which is exactly where the later codings need it. Restricting it to A ("S_Y cap A countable or co-countable in A") fails the same way once two codes A, A' with A cap A' uncountable and co-uncountable in A have been added.
- *The dual coding* (e almost containing a_eta for eta not in A, and not almost containing a_xi for xi in A) meets the same race. A point xi outside M needs infinitely many n in a_xi outside every promise a_(eta_k) above its level l_k. With countably many promises from M and aleph1 such xi, that again needs l in M to beat aleph1 functions.
Status: no coding found. The obstruction is again "uncountably many targets outside M against countably many choices inside M". This is the same failure as the Sacks-type coding of menger-alpha-6.md.

### Approach B: why the library's coding works, and whether its mechanism survives the Laver property (02:59:09-03:00:21)

- *Read* (the docstring of CreatureQSet/Poset.lean). The Q-set is a family of functions f_l that avoid small slaloms. The conditions are finitely branching trees whose label sets are big at the levels of a set T, with exponents tending to infinity. A label at level n is right for l if it contains f_l(n) exactly when l is in Y, and for each l the late nodes carry right labels.
- *How it wins the race* (my reading). At a level n, the labels that a condition can still use are wrong only for the l whose value f_l(n) lies in a small error set. The level is finite, so the union of these error sets over all nodes of the level is still small. Avoidance of small slaloms then makes every l, including those outside M, right at almost all levels. So finite branching is what lets the error sets of a whole level be collected into one small slalom.
- *Tension* (PROVED HERE for this mechanism, GUESS beyond it).
  - Infinitely branching, Laver-type, nodes put infinitely many labels on a level. The union of their error sets is then not small, and slalom avoidance gives nothing.
  - Finitely branching with big label sets is what adds the thin branch, which kills HS (`cofinally_avoidsThin`). It also fails the Laver property.
  - So the mechanism needs either finite levels (killing HS) or a new way to control uncountably many targets outside M. Approach A failed at exactly that point.
- *Variation of the hypothesis.* What is really needed is weaker than the Laver property: no bounded real escaping the thin sets of the stage, cofinally often. Bigness lets the generic label sequence avoid any ground thin set of labels, so it escapes the thin sets of the label tree. Reducing the bigness to keep the labels inside a fixed thin-hitting family would remove the freedom used to make each l right. Not resolved.
Failure point: no Laver-type replacement for "the union of error sets on a level is small".

### Approach C: Judah-Shelah tower coding interleaved with Laver forcing (03:00:21-03:03:17)

*Literature read* (03:00:37-03:02). Judah and Shelah, "Q-sets, Sierpinski sets, and rapid filters", PAMS 111 (1991), section 1, read in full except the second half of the proof of Lemma 1.7.
- Definitions 1.1-1.2. A *suitable sequence* is a tower A_i (i < omega1) of co-infinite sets, increasing mod finite, with a_i an infinite subset of A_(i+1) minus A_i. For X inside omega1, P(A, X) has as conditions the partial functions h from omega to 2 such that, for some i = i(h), dom h is almost contained in A_i and, for each j < i, a_j is almost contained in dom h with h almost constantly 1 on a_j if j is in X, and almost constantly 0 if not. Order is inclusion.
- Lemma 1.4. If every X has a P(A, X)-generic over a model containing it, then {char(a_i)} is a Q-set.
- Theorem 1.6. First Q_0 adds the tower with countable conditions, then a CS iteration of length omega2 runs the P(A, X) over all X. The iteration is proper, has the aleph2-cc and the Sacks property, and gives a Q-set.
- The proof of properness and of the Sacks property is one fusion over all coordinates. It leaves finitely many "holes" u_n undecided at each step (2^(|u_n|) cases), and decides the tower element A_delta (delta = N cap omega1) at the very end, as the complement of the holes.
- Remark after 1.8: the authors suggest the ideas may help with their question on Borel's conjecture with a Q-set, since the Sacks property implies the Laver property.

*Correction to menger-alpha.md, 6.4.* There I wrote that "the Judah-Shelah coding needs d = aleph1". What is true is that their model has d = aleph1, because the Sacks property gives omega^omega-bounding. I did not show that the coding needs d = aleph1. Withdrawn as a claim.

*Plan JL* (GUESS, with the missing lemma stated). Q_0, then a CS iteration of length omega2 that alternates the P(A, X) (bookkeeping all X inside omega1) with Laver forcing, over GCH. If the following lemma holds, the model is in cell 6B Q with Al:
- *Missing lemma JL.* The Judah-Shelah fusion extends to this mixed iteration and gives properness, the Laver property and property (H).
  - Laver coordinates would be handled by the usual Laver fusion, with the Laver property's 2^n-sized sets in place of the 2^(|u_n|) cases.
  - (H) would come from extending each p_n inside N so that it forces a member of B into the relevant name, as for Sacks forcing (menger-alpha.md, (H)).
  - The decision of A_delta stays last.
- *Consequences if JL holds* (standard, not re-proved here):
  - Q-set: Lemma 1.4.
  - BC: the Laver property preserves non-strong-measure-zero sets, and the Laver reals added cofinally make each set of aleph1 reals non-smz.
  - cov(M) = aleph1 and cov(N) = aleph1: no Cohen or random reals, by the Laver property.
  - b = d = c = aleph2: Laver reals.
  - HS: MA 2.12 from (H), together with c = aleph2 and Al <=> HS (MA 4.7).
  - s = aleph1: from HS (Lemma H1 and MA 4.5).
- *Why the iterand-wise route fails, so the lemma is needed* (PROVED HERE). In V[G_beta] the tower is already fixed. Then a fusion for one P(A, X) inside a countable N collects conditions from N whose domains are almost contained in A_i (i < delta) with finite errors outside A_delta. The union of these errors can be infinite, so the limit need not be a condition. A_delta is not in N, so the errors cannot be steered. Judah and Shelah avoid this only by deciding A_delta after the fusion. So JL has to be proved for the whole iteration at once, with the Laver coordinates folded into their induction (*).
Status: a concrete lead, with one lemma open. I did not prove it in this round.

### Approach C, continued: the two points of Lemma JL (03:03:17-03:04:08 and on)

1. *Holes become names.* The proof of Lemma 1.7 needs, at a coding coordinate alpha, a point k outside the domains that avoids the finitely many tower sets A_y named by the conditions. Behind a Laver coordinate these ordinal names take infinitely many values on a front, one for each node.
   - Proposed repair: choose the hole node by node. Each node gets its own k, outside A_(alpha_m) from stage m on. A_delta is then decided last as the complement of all possible holes.
   - A_delta stays co-infinite and almost contains every A_i, i < delta, because the holes chosen after stage m avoid A_(alpha_m). Each a_j (j < delta) is still almost contained in the domains for the same reason.
   - Not checked: that the union of all possible holes is co-infinite. Every hole after stage m lies outside A_(alpha_m), so the union is almost disjoint from each A_(alpha_m). It is co-infinite as long as the holes are chosen from a fixed co-infinite set, for instance the even numbers outside A_(alpha_m). This looks arrangeable.
2. *Finitely many cases.* For the Laver property the iteration must still decide each bounded name h(n) up to 2^(n^2) possibilities. At a Laver coordinate this is Laver's own lemma (prune above a front so that the values form a set of size at most (n+1)!-type). At coding coordinates it is Judah-Shelah's 2^(|u_n|) enumeration. Interleaving them is the standard proof that CS iterations keep the Laver property, applied to the combined fusion and not to iterands. Not written out.
Status after the continuation: JL looks provable along these lines (GUESS), but it is not proved. If it holds, Al is realised in cell 6B Q.

### Approach R3: almost disjoint families (refuting side, 03:04:08 on)

For an almost disjoint family {a_i : i < omega1} let H = {Y inside omega : Y meets only countably many a_i infinitely}.
- *(a) H is omega-hitting when b > aleph1* (PROVED HERE). Given infinite B_n, take C_n inside B_n with S(C_n) countable: either a subset of B_n cap a_i, or B_n itself if it is almost disjoint from all a_i. Then discard the members of C_n below m(n), where m dominates the aleph1 functions n -> max(C_n cap a_i), taken over the i with C_n cap a_i finite. The union Y then meets a_i infinitely only if some C_n does, so S(Y) is countable.
- *(b) A hitting subfamily {Y_xi} of size aleph1.* It needs every infinite B to meet some Y_xi infinitely. The Judah-Shelah coding sets W = H^(-1)(1), which meet uncountably many a_i, are candidates for an escaping B. W meets Y_xi infinitely unless Y_xi is almost disjoint from W. Nothing links the countable sets S(Y_xi) to W outside the union of the a_i. Failure point: no escaping set is produced.
- *(c) (*) for X = B(A) in the model of Plan JL, partial.* Points of the complement are covered by G_delta sets that avoid X:
  - for the infinite subsets f of an a_j with a_j minus f infinite, the sets G(j,N) = {f : a_j minus f infinite and f has at most N points outside a_j} work (G_delta, and free of X by almost disjointness);
  - a real z that meets uncountably many a_j infinitely needs a G_delta set that avoids X. Such a set exists for each single z exactly when X is relatively F_sigma in X together with z, for instance if X with z added is still a Q-set.
  Covering aleph2 such z by aleph1 sets is the open point. This is the same covering question as (*), so R3 adds no leverage.

### Approach C, second continuation: Lemma 1.7 against Laver reals (03:05:00 on)

Read the rest of the proof of Lemma 1.7 (Judah-Shelah, p. 826-827). The hole k is one ground natural number. It is chosen above finitely many decided bounds k_l and outside finitely many tower sets A_(y_l). This needs the names y_l (tower indices of the domains) and k_l (bounds on the domain errors) to take finitely many values. The Sacks property of the earlier coordinates supplies that.

With Laver coordinates in between (PROVED HERE, as an obstruction to the direct extension):
- k_l is a natural-number name with no ground bound, because Laver reals dominate. Its possible values on a front are unbounded, so no single ground k avoids all possible domains, and holes must become names, chosen node by node.
- Making them names costs the key step. Judah-Shelah decide each name for all 2^(|u|) assignments of the hole bits, and then restrict the condition to the complement of the holes. With holes chosen node by node, the holes of one stage form an infinite set H_m (one or more per node of an infinite front), and restricting a condition by H_m removes bits on which its decisions may depend.
- Parts that do go through:
  - The countably many possible values of the y_l at a stage form a set in N, so they are bounded by some gamma_m < delta.
  - Holes can be taken above N_m and outside A_(gamma_m) and A_(lambda_m), where lambda_m is the current length of the tower in the Q_0 coordinate.
  - Later tower elements can be chosen almost disjoint from H_m. This extension of the Q_0 coordinate is dense, and H_m is in N.
  - Then every a_j stays almost inside the restricted domains, and each branch's domain meets the union of all holes in a finite set, so A_delta = complement of the holes works.
- What fails is only the uniform decision: the restricted condition need not still force the decided values, because the generic now chooses the bits on the other branches' holes.
Failure point of JL as sketched: after Laver reals, one stage has infinitely many free bits, so enumerating hole assignments cannot be finite.
A repair would need each decision made at a node to depend only on that node's own holes. That holds if the coding coordinate's conditions above a Laver node are built so that the bits at other nodes' holes are not read by names below that node. I did not check this.

### Literature search (realising side, 03:06:45-03:09:03)

- Miller, *Some interesting problems* (arXiv math/9604209, 1996, and the 2015 version on his web page; problem 11.11 and its neighbours read):
  - Problem 11.11 asks, after Judah and Shelah's 1988 paper, whether Borel's conjecture together with a Q-set is consistent.
  - The 2015 list gives no answer to 11.11.
  - A search snippet attached the answer "No (Brendle, from Dow)" to 11.11. The TeX source shows that this answer belongs to 11.14, which asks whether "every set of size aleph1 is a Q-set" implies p > aleph1. So 11.11 was not answered "No".
- Miller's survey (survey.tex on his page) records the following.
  - Judah-Shelah 1988: one Laver or Mathias real over MA + not CH keeps every uncountable ground set of reals a Q-set, and makes it non-smz.
  - The 1991 Sacks-property model, read above.
- Brendle, arXiv 1611.08152 (introduction read): an FS ccc model in which the square of a Q-set is not Q. It adds Cohen reals, so it is not relevant to BC.
- *Consequence for this question.* The library's `UniverseProfile.realised_qSet_measured` (Forcing/MeasuredModel/Final.lean; the docstring and statement were read, the proof was not checked) asserts the consistency of Borel's conjecture with an uncountable Q-set. As far as these two lists show, that answers the question Miller lists as 11.11. Whether it has been answered elsewhere since 2015, I did not search further than these sources. The coordinator should know that the library's 6B Q rows rest on this. A second reader should check `MeasuredQSet` against the 2.13 obstruction, which the library itself uses to refute HS there, and against the question.
- Nothing found on HS, the property (H) or alpha_1 = alpha_2 together with a Q-set.

### Approach D: the Laver property as the exact test for thin escape (realising side, 03:09:20 on)

**Lemma D1** (PROVED HERE, one reader). Suppose V subset of W, and every function in W bounded by a function of V is caught by a slalom of V of any prescribed width tending to infinity. (This is the Laver property of W over V, in the form with arbitrary widths.) Then every g in W in a product of finite sets prod_n k_n (k in V) is infinitely often equal to some x in V.
*Proof.*
- Choose in V intervals I_j of length j+1 partitioning omega, and put G(j) = g restricted to I_j, an element of the finite set prod over n in I_j of k_n.
- By the Laver property with width j+1, there are t_0^j, ..., t_j^j in V with G(j) among them for every j.
- Let x(n) = t_i^j(n) when n is the i-th element of I_j. Then x is in V.
- For each j some i has t_i^j = G(j), so x(n) = g(n) at the i-th element n of I_j. Hence x and g agree infinitely often. QED

**Corollary D2** (PROVED HERE for the restricted form; correction made at 03:10:38-03:12, see below). Suppose a CS iteration of length omega2 over CH has the Laver property. Then no real of the last model is a thin set that meets every level of a ground infinite set L of levels and is almost disjoint from all thin sets of an intermediate model V_alpha. Proof: apply D1 to the node chosen at each level of L. Then reflect to a stage of cofinality omega1 as in menger-alpha.md 2.12.
*Correction.* A first version claimed this for every escaping thin set. That is not proved.
- An escaping infinite B has a thin infinite subset, but the levels D it meets need not contain a ground infinite set.
- D can be sparser than every ground function, since Laver reals dominate. The pairs (d_k, value) are then not bounded by a ground function, so the Laver property does not apply.
- So the Laver property gives the thin test only for escapes meeting ground-many levels. The general escape needs (H) (or a stronger preservation), as in the Laver model, where SH is LEAN.

*Consequences for the question.*
- The library's measured-creature coding adds thin branches that escape (QSetHitting.lean, docstring). So by D1 it fails the Laver property, as expected of a measure-based poset.
- The Judah-Shelah coding has the Sacks property, so it passes this test. That is the strongest evidence in this round that Plan JL (Approach C) is the right road for the realising side.
- D2 is weaker than HS: HS needs all omega-hitting families, not only the thin family. For the full HS the iterands need property (H). Does the Sacks property give (H)? For Sacks forcing (H) is PROVED HERE in menger-alpha.md by a fusion. For the P(A, X) there are two cases:
  - Inside a model with the tower fixed, P(A, X) adds no new reals only if it is countably closed, which it is not: it adds a generic function.
  - Over N, (H) asks for an N-generic q forcing that B hits every infinite set in N[G]. The JS fusion leaves free only the holes u_n with 2^(|u_n|) cases. A name for an infinite set gives, in each case, a decided finite piece, and B has to hit the union over cases. This is the same step as for Sacks forcing, where finitely many cases also occur.
  - So (H) for the JS iteration looks like the Sacks argument run inside the JS fusion. GUESS, not written out.

### Approach R4: diagonalising against the families of size aleph1 (refuting side, 03:11:03 on)

A Q-set gives 2^aleph1 = c = aleph2. So there are only aleph2 subfamilies of size aleph1 of any family of size c, and a diagonal construction of length omega2 can list them all.
- *Plan.* Build an omega-hitting family {H_alpha : alpha < omega2} of thin sets, together with, for each listed subfamily S of earlier members, an infinite E_S almost disjoint from all members of S.
- *Hitting* (every countable family {B_n} is hit by one member) is a requirement of length c. It is met at stage alpha by choosing H_alpha meeting each B_n^alpha infinitely. Under b > aleph1 this is possible inside the thin sets for the requirements listed so far (Lemma R1(a), proof method).
- *Escaping* S at stage alpha needs S to be non-hitting. A subfamily of size aleph1 of thin sets is non-hitting exactly when it fails the conclusion of HS for the thin family. That is nu_d > aleph1, the negation of what we are trying to refute.
- *Failure point.* The diagonal step is equivalent to the statement being refuted. The Q-set contributes only the count 2^aleph1 = c, and the Laver model has that count too (GCH ground, c = aleph2) together with HS. So R4 is circular.

### Approach R5: an omega-hitting family from the branches of X (refuting side)

- *Attempt.* Let F' be the branches {x|n : n} of the points x of X, together with all sets that meet each such branch in a finite set. Every infinite B meets some member of F' infinitely: either it meets a branch infinitely, or it belongs to F' itself. A hitting subfamily of size aleph1 then gives, for each y not in X, a member C with lim C containing y and missing X. So every set of reals would have its complement a union of aleph1 G_delta sets missing it. For a Bernstein set this is false when c > aleph1, which would refute HS in ZFC.
- *Error found* (PROVED HERE). HS concerns omega-hitting families: a single member must hit all of a countable family {B_n} at once. F' is not omega-hitting. Take B_0 a branch of a point of X and B_1 a set meeting all branches of X finitely: a branch member misses B_1, and a member meeting all branches finitely misses B_0. Repairing this needs the choice of C_n inside B_n and a bound on the X-branches. That is Lemma R1(a), and it uses |X| < b.
- *Lesson.* Every route through families of this shape gives at most (*) of R1, and (*) holds in the Laver model.

### Approach R6: what any refutation must use (refuting side)

- (i) *b > aleph1 and HS without the Q-set are consistent* (Laver model: SH is LEAN `smallHittingIn_laver`, b = c = aleph2).
- (ii) *A Q-set with b > aleph1 and Borel's conjecture, without HS, is consistent* (library `realised_qSet_measured`, LEAN; proof not checked by me).
- (iii) *A Q-set with the Sacks property, b = d = aleph1:* the Judah-Shelah model (PUBLISHED, read). I do not know whether HS holds there. If (H) holds for their iteration, HS holds by MA 2.12.
- (iv) *What b > aleph1 needs without Cohen reals.* With no Cohen reals over intermediate models (needed for cov(M) = aleph1) and the Laver property (needed for D2), the reals that raise b are of Laver or Mathias type. These are known to kill uncountable smz sets of earlier models (Laver's argument), so Borel's conjecture tends to come free. I did not prove this as a theorem. It suggests that a refutation using only "Q-set + b > aleph1 + HS" is the natural target, with BC playing no role.
- *Target R6*: show that a Q-set X of size aleph1, b > aleph1 and HS together are inconsistent. My attempt:
  - Under HS there are thin sets theta_xi (xi < omega1) such that every infinite set of nodes meets some theta_xi infinitely.
  - For x in X put D_x(xi) = {n : x|n in theta_xi}. For fixed xi, the sets D_x(xi) (x in X) are pairwise almost disjoint, with the intersection of D_x(xi) and D_x'(xi) inside the splitting level of x and x'. For fixed x, {D_x(xi) : xi} hits every infinite subset of omega.
  - An escaping set B cannot lie on finitely many branches, so it must have infinitely many nodes s_k on different branches with every xi in only finitely many Xi(s_k) = {xi : s_k in theta_xi}.
  - The Q-set gives, for each A inside X, a node set T_A with X cap lim T_A = A. Choose B inside T_A, one node per antichain W_m, away from the branches of the points of A?
  - The nodes of W_m lie on branches of points of A or off X entirely, and B has to avoid the theta_xi, which may contain all of W_m.
  - *Failure point:* nothing ties the theta_xi to the codes T_A, and HS chooses the theta_xi after X and all T_A are fixed. So any argument has to show that aleph1 thin sets cannot meet all the T_A "correctly". With 2^aleph1 = aleph2 codes against aleph1 thin sets, a counting argument is the natural next idea: try it.

### Approach R7: literature on Q-sets and small cardinals (refuting side, 03:12:43-03:13:27)

Banakh, Machura and Zdomskyy, *On critical cardinalities related to Q-sets*, arXiv 1306.0204. Read: abstract, Theorem 1 (due to Brendle), Theorems 2-4 as statements, and the paragraph on E.
- p <= q_0 <= min{b, non(N), log(c+)}.
- Every Q-set lies in the sigma-ideal E generated by closed null sets.
- Theorem 1 (Brendle). X is a Q-set if and only if, for every A inside X, there is a set D of nodes meeting the branches of the points of A infinitely and the branches of the points of X minus A finitely. This is my code T_A.
- None of the nine models of their Theorem 4 has b > aleph1 together with cov(M) = aleph1 and a Q-set of size aleph1. [Withdrawn as a claim in R24 (iv): read from the statements only; GUESS.]
- Nothing on BC, HS or the Laver property.
- Consequence: no ZFC upper bound found that would forbid a Q-set in cell 6B. q_0 <= b concerns "every set of size kappa is Q", not the existence of one Q-set.

### Approach R8: decomposing the subsets of X under HS (refuting side, 03:13:27 on)

**Lemma R8** (PROVED HERE, one reader). Assume HS. Let theta_xi (xi < omega1) be thin sets hitting every infinite set of nodes; a hitting subfamily of the omega-hitting family of thin sets exists by HS. Let X be a Q-set with codes D_A as in Brendle's Theorem 1. Then every A inside X is the union over xi of the sets
  A_xi = {x in X : the branch of x meets D_A cap theta_xi infinitely},
and each A_xi is X cap lim*(theta'), where theta' = D_A cap theta_xi is thin.
*Proof.*
- If x is in A, then the branch of x meets D_A in an infinite set, and some theta_xi meets that set infinitely. So x is in A_xi.
- If x is not in A, its branch meets D_A only finitely, so x is in no A_xi. QED

So under HS every subset of the Q-set is a union of aleph1 sets, each of the form X cap lim*(theta) with theta a thin set. Equivalently, each piece is "covered by one thin set on the levels that the thin set itself uses".

*Attempt to reach a contradiction with BC.*
- Borel's conjecture says that every uncountable Y is not smz: some infinite set L of levels admits no thin set on L whose lim* contains Y.
- The pieces of R8 are covered on their own level sets L_(xi,A), which may be sparse and change with A. Sparse level sets cover large sets easily. For example, a set Y of size less than cov(M) is covered on every L, since the reals infinitely often equal to a given y form a comeager set. In cell 6B, cov(M) = aleph1, so this is not automatic, but it is also not excluded.
- To refute, one would want an uncountable piece whose thin set can be chosen on every L. That would make the piece smz and contradict BC.
- *Failure point.* HS gives the hitting family once, with no control over the levels of theta_xi cap D_A. Applying HS level set by level set (for each L, a family Theta_L) gives, for each L, a decomposition of A into aleph1 pieces covered on L. The pieces change with L, and there are c = aleph2 level sets, so no single uncountable piece is covered on all L. The Laver model has the same decompositions for every set of size aleph1 (with codes D_A for the sets that happen to be relatively G_delta), so the argument cannot close without a further use of the Q-set.

### Approach C, third continuation: an attempt to prove Lemma JL (realising side, 03:14:00 on)

Set-up: JS iteration with Laver coordinates. At fusion level m the Laver coordinates below a coding coordinate alpha give an infinite front, with nodes t_0, t_1, ... in N.

Step 1 (PROVED HERE, one reader). *Holes per node, kept out of the tower.* For each level m, choose in N an infinite set H_m with the following properties.
- H_m is disjoint from A_(lambda_m), where lambda_m is the current length of the tower in the Q_0 coordinate.
- H_m lies above N_m, where N_m bounds the finite sets A_i minus A_(lambda_m) for the first m indices i < lambda_m in a fixed enumeration of the indices that occur.
- Every later tower element is chosen almost disjoint from H_m. This is dense in Q_0, and H_m is in N.
Then for every i < delta, A_i meets the union of the H_m in a finite set: the levels m beyond the place of i in the enumeration contribute nothing, and each earlier level contributes a finite set. Partition H_m into infinite pieces R_t, one per front node t, and take the holes of t from R_t.

Step 2 (obstruction, PROVED HERE). *Holes of other nodes enlarge the sets of values.*
- At node t_k the decisions are made by conditions in N whose domains may contain finitely many points of R_(t_j), for j different from k.
- Forbidding this breaks the decisions. JS avoid the problem by deciding "for every assignment of the hole bits", which is possible only for finitely many bits.
- Taking as bits at t_k the holes of t_0, ..., t_(k-1) as well makes the set of possible values at t_k have size up to 2^(k|u|). This is unbounded along one front.
- Laver pruning (keeping infinitely many successors with the same set of values) keeps the set the same along the front but does not make it small. So the bound needed for the Laver property fails at this step.

Step 3 (obstruction, PROVED HERE). *Errors along one path versus the single set A_delta.*
- A_delta is in coordinate 0, so it cannot depend on the path. It must almost contain the domain of the fusion condition at alpha along every path.
- Those domains contain error sets E_s outside the current tower element, one for each node s of each front. These are finite, but their size is a name that is unbounded once Laver reals are present.
- Holes chosen later at nodes off the path can fall into E_s.
- Choosing A_delta to contain all the E_s needs their union over a front to be co-infinite, and nothing controls that.
- JS avoid this by choosing one hole k above all the finitely many decided bounds. That is exactly where the Sacks property of the earlier coordinates is used.

Conclusion of the third continuation. The JS fusion uses the Sacks property of the earlier coordinates in Steps 2 and 3, not only as a consequence. Laver coordinates break both steps.
- A repair needs one of two things.
  - (a) A coding poset whose conditions have no finite errors: dom h contained in A_i exactly. That would need tower elements chosen to contain the domains exactly, and the extension in N cannot steer the domains.
  - (b) An order of the iteration in which every coding coordinate comes before all Laver coordinates of the same fusion block. That is impossible in a CS iteration with cofinally many Laver reals, since the coding has to go on cofinally too: a Q-set cannot exist at stages of cofinality omega1, where CH holds.
- So Plan JL, as a direct extension of the JS fusion, fails at Steps 2-3. The lead from Approach C is weakened: what remains is a new coding (a) or a different fusion.

### Approach E: preserving a Q-set through Laver reals (realising side)

- JS 1988 (statement known from Miller's survey, read): one Laver or Mathias real over MA + not CH keeps every ground uncountable set of reals a Q-set.
- *Plan.* Start from MA + c = aleph2 and iterate Laver forcing with countable supports for omega2 steps, hoping the Q-sets of the ground survive.
- *Failure points.*
  - A first version claimed that cov(M) stays aleph2 because the ground reals cannot be covered by aleph1 meager sets. *That was wrong* (corrected at 03:16:57-03:19). After one Laver real d, all ground reals lie in the single meager set {x : x <=* d}, so new meager sets can cover the ground reals.
  - Whether s, cov(M) and HS fall to aleph1 over an MA ground is unknown to me.
    - HS would need aleph1 thin sets of the extension that hit every ground set of nodes, in particular aleph1 null G_delta sets lim*(theta) covering the ground reals.
    - Laver forcing keeps the ground reals of positive outer measure (PUBLISHED, not read), but that does not exclude a cover by aleph1 null sets.
  - Even granting these, the Q-sets of the ground would have to survive omega2 Laver reals and the limits of the iteration. JS 1988 covers only one real. I know of no preservation theorem for Q-sets at limit stages of countable-support iterations, and I did not find one in the sources read.
  - Starting from CH instead makes a Q-set of size aleph1 impossible in the ground: a Q-set of size aleph1 gives 2^aleph1 = c.
  - Hence the Q-set must be created cofinally in the iteration (stages of cofinality omega1 have CH), and preservation results for single reals do not suffice.

### Approach R9: a criterion for a thin escaping set (refuting side, 03:17:35 on)

**Lemma R9** (PROVED HERE, one reader). Assume b > aleph1. Let theta_xi (xi < omega1) be thin sets and G_xi = lim*(theta_xi) = {y : y|n in theta_xi for infinitely many n}, a null G_delta set. Suppose there are distinct reals y_k (k < omega) and a countable set C inside omega1 such that:
- (1) for every xi not in C, y_k lies in G_xi for only finitely many k;
- (2) for every k and every finite F inside C, infinitely many initial segments of y_k lie outside the union of the theta_xi, xi in F.
Then some infinite thin set of nodes is almost disjoint from every theta_xi. So the theta_xi are not a hitting family.
*Proof.*
- Enumerate C as xi_0, xi_1, ... and put F_k = {xi_0, ..., xi_k}.
- For xi not in C, let m_xi(k) be the largest n with y_k|n in theta_xi when y_k is not in G_xi, and 0 otherwise. These are aleph1 functions, so some g dominates them all.
- Choose n_k increasing with n_k > g(k) and y_k|n_k outside the union of the theta_xi, xi in F_k; (2) makes this possible. Put s_k = y_k|n_k. The s_k lie on distinct levels, so S = {s_k} is thin and infinite.
- For xi = xi_j in C, s_k is not in theta_xi for k >= j.
- For xi not in C, take k beyond the finitely many k with y_k in G_xi and beyond the point from which g dominates m_xi. Then n_k > m_xi(k), so s_k is not in theta_xi.
- So S meets every theta_xi finitely. QED

*Use.* Under HS (with b > aleph1, as in cell 6B), the hitting thin sets theta_xi satisfy the following for every countable infinite set Y of reals: either some y in Y has its branch almost covered by finitely many theta_xi, or uncountably many G_xi contain infinitely many points of Y.
- *This is where I tried to bring in the Q-set.* If X is a Q-set of size aleph1, one would want a countable Y inside X that defeats both alternatives, using a subset A of X with code D_A to steer Y away from the G_xi.
- But the condition concerns only countable Y. For countable sets, being relatively G_delta in X is automatic, since b > aleph1 makes every set of size aleph1 a lambda-set (Rothberger; PUBLISHED, not read). So the Q-property adds nothing to the criterion.
- In the Laver model the conclusion holds for every countable Y, since HS holds there. *Failure point:* R9 cannot see the Q-set. Any refutation must use uncountably many subsets of X at once. R1, R4, R8 and R9 all reduce to statements about one subset or one countable set.

### Approach R10: Brendle's proof of ap <= cov(M), transferred to one Q-set (refuting side, 03:18:45 on)

*Literature read* (03:18:55-03:19:04). Brendle, *Dow's principle and Q-sets*, Canad. Math. Bull. 42 (1999) 13-24. Read: introduction, Theorem 3.1, Propositions 3.4-3.5 with proof, Question 3.7.
- Theorem 3.1 (quoted from van Douwen): b = non(lambda-set). This confirms the lambda-set fact used in R9, as a statement read here.
- Proposition 3.5, ap <= cov(M). Given functions f_alpha and an almost disjoint family C_alpha, form A_alpha (the points below the graph of f_alpha on C_alpha) and B_alpha (the graph). Weak separation of the B's from the A's gives a g infinitely often equal to every f_alpha.
- Question 3.7 (Miller): is q <= cov(M)? Open there.

*Transfer attempt.*
- Take X a Q-set of size aleph1, with points x_xi, and functions f_xi (for HS-type use, the thin sets theta_xi read as functions on levels).
- Let C_xi be the branch of x_xi, and A_xi, B_xi as above in Str x omega.
- If the family {A_xi, B_xi} could be weakly separated, we would get g infinitely often equal to all f_xi on branches. For the refutation we need the opposite, an escape.
- The weak separation is a Q-type property of the set X' = {(x_xi, f_xi)}, the graph of xi -> f_xi over X, not of X itself.
- *Failure point* (PROVED HERE, from published results). The Q-property of X does not pass to the graphs X' of arbitrary functions. If it did, the argument of 3.5 would give cov(M) > aleph1 from one Q-set of size aleph1. That contradicts the Judah-Shelah model (a Q-set with the Sacks property, hence no Cohen reals over the ground with CH, so cov(M) = aleph1; standard consequence, not re-proved).
- In the other direction (an escape, as a refutation needs), the separation would have to give a set almost disjoint from the theta_xi, the dual of infinitely-often-equal. Brendle's construction gives infinitely-often-equal, which HS already gives. So R10 gives nothing against HS.

### Approach F: symmetries of the coding poset, to steer errors (realising side, 03:19:54 on)

**Lemma F1** (PROVED HERE, one reader). Let pi be a permutation of omega that moves only finitely many points, and e a finite partial function from omega to 2. Then two maps are automorphisms of P(A, X):
- h -> h o pi^(-1);
- h -> h xor e, which flips the bits of h on dom e cap dom h.
*Proof.* The conditions of Definition 1.2 involve only almost-inclusions and almost-constancy on the sets a_j and A_i. Finite changes of the domain and of the values preserve them. Both maps preserve inclusion and have inverses of the same kind. QED

*Intended use against Steps 2-3 of Approach C.* At a node t of a front, the error points of a deciding condition r (points of dom r outside the current tower element) form a finite set E. A finite permutation pi sending E into a reservoir Z_t, with the reservoirs disjoint and their union co-infinite and almost disjoint from the tower, turns r into r o pi^(-1), whose errors lie in Z_t. This would solve Step 3: A_delta could contain the union of the reservoirs and still be co-infinite.
*Failure point.*
- r o pi^(-1) decides the transported name pi(tau), not tau. The names tau arising in the fusion are names for ordinals of N and for values of the given function h. They are not invariant under pi: pi moves bits of the generic function, and tau may read exactly those bits.
- JS get around the dependence on finitely many bits by enumerating all assignments. With a front of infinitely many nodes, each with its own finite E_t, the enumeration is again node-dependent, which brings back Step 2.
- So F1 converts Step 3 into Step 2, but does not remove it.

*Variation of hypotheses.* What survives if the Laver property is dropped and only "no thin escape" (D2) plus (H) is asked of the iteration? Step 2 was an obstruction to the size bound of the Laver property only. (H) asks instead that B hits every infinite set in N[G], with no bound on the number of cases. In the JS fusion with Laver coordinates, the decision of an infinite set name at a node t needs only the hits by B, which can be chosen node by node. So Step 2 is not an obstruction to (H).
- Step 3 (the errors versus A_delta) remains, and properness itself needs it, since p_omega must be a condition.
- So the core obstacle is properness of the JS coding over models with dominating reals, independently of HS.
- Is properness known for the JS coding interleaved with Laver reals? The JS remark ("these ideas may help with" the BC plus Q-set question) suggests that they did not have it. GUESS from the remark.

### Lemma D3: the Sacks property excludes every thin escape (realising side, 03:20:34 on)

**Lemma D3** (PROVED HERE, one reader). Suppose W has the Sacks property over V: every function in W bounded by a function of V lies in a slalom of V of width j+1 at j. (This also gives omega^omega-bounding.) Then every infinite set B of nodes in W meets some thin set of V infinitely.
*Proof.*
- We may assume B is thin.
- By bounding, there are intervals I_j in V such that B has a node in every one of the j+1 consecutive subintervals I_(j,0), ..., I_(j,j) of I_j. To find them, take the enumeration of the levels of B, dominate it by a ground function, and build the intervals from that function.
- Let G(j) be the tuple of the first nodes of B in these j+1 subintervals. G is bounded by a ground function, so it lies in a ground slalom with candidates t_0^j, ..., t_j^j.
- Let theta be the set containing, for each j and i <= j, the i-th coordinate of t_i^j, which is a node at a level in I_(j,i). Then theta is in V, and it is thin, since distinct pairs (j, i) use disjoint sets of levels.
- If G(j) = t_i^j, then theta contains the node of B in I_(j,i). So theta meets B in each block j, hence infinitely. QED

Consequence. Every iteration with the Sacks property over CH, in particular the Judah-Shelah Q-set model, has nu_d = aleph1 for the thin family, by reflection as in D2. This is evidence toward HS in their model, and so toward Al in its cell (b = aleph1, which is not cell 6B). The full HS needs all omega-hitting families, which this does not cover.

### Approach R11: "every coding for a set of size aleph1 adds a thin escaping real" (refuting side, 03:20:34 on)

This was the coordinator's suggested route to refute.
- *Refuted in the form stated* (PROVED HERE, from JS 1991 Theorem 1.6, read, and Lemma D3). The JS iteration makes a set X of size aleph1 a Q-set, so it codes every subset of X. It has the Sacks property, and by D3 adds no infinite set of nodes escaping the ground thin sets.
- So any refutation along these lines must use b > aleph1: the coding must happen together with dominating reals.
- *Weaker form that remains.* Every coding poset P(A, X) (or any poset making a fixed set relatively G_delta) over a model containing a dominating real over the tower's model adds a thin escape?
  - Test: P(A, X) in V[G_beta], with a Laver real d already added. Could the generic function H, read on blocks given by d, give an escape?
  - H is constant mod finite on every a_j; elsewhere it is generic.
  - At a point k outside all a_j and A_i, i < beta... But the tower's union is almost all of omega in the end: the Q_0 genericity forces each k into some A_i. So H has no "free" region, and its values are determined mod finite on the a_j by the coding of X.
  - A thin escape would have to come from the finite deviations of H on the a_j, the "errors". Those are generic: for each j the finite set where H differs from the constant is a Cohen-like finite object.
  - *Do these errors give a Cohen real?* Read along a ground sequence of distinct j_n, the error sets e_(j_n) are finite subsets of a_(j_n), chosen generically. A condition specifies the error sets for countably many j, those below i(h), and no information for the others. So the sequence (e_(j_n)) for j_n beyond the support of a condition is generic for a countably closed-like part? No: j_n ranges over countably many indices, all below some i of a strong enough condition, which fixes all of them. So h determines H on all of dom h, which is cofinite in each such a_j. Only finitely many points of each a_j are left to later conditions. Read with the remaining freedom, the sequence is generic only in finitely many places per index, and by the Sacks property of the JS iteration it adds no Cohen real (PUBLISHED, read: Theorem 1.6(b)).
  - *Failure point:* P(A, X) adds a new real only through the "limit" behaviour at i(h) as h runs through the generic, and that is exactly what the JS fusion controls. I found no escape. Whether dominating reals change this is the same question as Steps 2-3 of Approach C, from the other side.

### Approach C, fourth continuation: properness alone (realising side, 03:21:44 on)

*Correction to Step 2.* Step 2 obstructs only the size bound of the Laver property, not properness. Properness needs names of ordinals of N to be decided only up to countably many values. A decision at the k-th node of a global omega-enumeration of the fusion nodes can treat all earlier holes as free bits, which gives 2^(finite) cases, countably many in all. Both (H) and properness tolerate this. The Laver property does not, and the preservation of "ground reals non-meager" (for cov(M) = aleph1) would then need another argument. Borel's conjecture also has another route: the library proves it for the measured creatures without the Laver property, by a one-step property for points (MeasuredModel/Borel.lean, docstring read).

*Step 3 reduced to a test name* (PROVED HERE, as an obstruction to the direct construction).
- Let d be a Laver real at a coordinate below the coding coordinate alpha, and let tau be a name for a countable ordinal that depends on the bits of the generic function H at the positions d(0), ..., d(0)+c.
- Deciding tau at the successor node t_k (d(0) = k) puts errors near k into the domain, or leaves those bits free.
- *Free:* the free bits at t_k lie near k. The hole set H* that A_delta must avoid (A_delta = omega minus H*) has to contain them, or the domain along the path must stay off them forever. That is fine on its own.
- *Errors:* the union over k of the errors near k is cofinite, so no single co-infinite A_delta outside them almost contains every path domain... unless the Laver tree is pruned.
  - Pruning successors k to avoid a sparse H* works one node at a time.
  - But H* must be fixed point by point during the fusion, while infinitely many frozen nodes of lower levels already have error sets with unbounded positions.
  - Each path collects at most |H* cap E_s| points at each of its nodes s. Avoiding infinitely many contributions along every path needs h_m outside the errors of all frozen nodes of levels below m, and that union can be cofinite.
- So the direct fusion fails at the choice of H*. Exactly here JS use the Sacks property of the earlier coordinates: their errors are bounded by decided bounds k_l with finitely many values.

*Remaining options for the realising side* (none checked):
- (i) Choose the free-bit option always. Never let a decision put bits near d(m) into the domain, so that every condition's errors are bounded by ground data. Then the domains of the fusion conditions stay inside a ground-bounded region plus the free bits, and the free bits form H*. For this to work, every name for an ordinal would have to be decidable by conditions whose domain extension lies below a ground bound, with all other dependence handled by free bits. That is a "pure decision with bounded support" property of P(A, X) over a model with Laver reals. It looks plausible because P(A, X) is mod-finite homogeneous (F1), but it is not proved.
- (ii) Interleave Laver reals only at coordinates whose names the JS fusion never needs to read, which is impossible for the usual bookkeeping.
Status of the realising side: Plan JL reduced to the pure-decision property (i). No proof.

### Approach R12: Miller's reformulation of Q-sets below b (refuting side, 03:23:34 on)

*Literature.*
- Searched (03:23:34-03:24:04) for Q-sets in the Laver model: nothing states whether the Laver model has a Q-set.
- Miller, *A hodgepodge of sets of reals*, arXiv math/0603691. Read: section 3, Theorem 3.1 and the remarks after it.
  - Theorem 3.1. For kappa < b the following are equivalent:
    - there is a Q-set of size kappa;
    - there are continuous f_alpha from omega^omega to 2^omega (alpha < kappa) such that for every sequence (y_alpha) some x has f_alpha(x) =* y_alpha for every alpha (a third, universal-G_delta form is also given).
  - Miller does not know whether kappa < b is needed, and he lists models with a Q-set and b = aleph1 (Fleissner-Miller, Judah-Shelah, Miller's MAD Q-set). The remarks name no model with a Q-set and b > aleph1 that lacks MA-type hypotheses.

*Attempt.* In cell 6B, kappa = aleph1 < b, so a Q-set gives such f_xi.
- Under HS, fix hitting thin sets theta_xi.
- We want one x and one continuous B(.) such that B(x) is almost disjoint from every theta_xi.
- Choosing y_xi to encode theta_xi makes f_xi(x) =* theta_xi. An escape then needs B(x) almost disjoint from every f_xi(x).
- Any B(.) depends on countably many coordinates. Take for example B(x) as the union over n of the nodes f_n(x)|m, m in L_n, for disjoint infinite level sets L_n. Then B(x) meets theta_xi infinitely as soon as one f_n(x) passes through theta_xi infinitely on L_n. HS gives such a xi for each real, since the restrictions of the hitting family to the branch of f_n(x) on L_n are hit as well.
- *Failure point* (PROVED HERE).
  - The f_xi(x) are controlled only modulo finite, one coordinate at a time.
  - An escape is one real almost disjoint from aleph1 thin sets. Every countable combination of coordinates of x is again a real, which HS hits.
  - Condition 2 adds no escape. It is a statement about simultaneous decoding (a "universality"), not about avoiding.
- *Use on the realising side.* Condition 2 restates the goal: force aleph1 continuous decoders that are onto mod finite, with b > aleph1, preserving (H). This is no easier than the codings above. I record it as the cleanest form of the target.

### Approach R13: pigeonhole over aleph2 almost disjoint subsets (refuting side, 03:24:55 on)

- Take uncountable subsets A^eta of X (eta < omega2) with pairwise countable intersections. I believe ZFC gives such families on omega1, but I did not check a source, so this is GUESS for the existence.
- For each eta, R8 writes A^eta as the union of its pieces A^eta_xi. Pick xi(eta) with the piece nonempty.
- By pigeonhole, one xi* serves aleph2 many eta. All their pieces lie in Z = X cap lim*(theta_xi*).
- If the pieces can be taken uncountable, then Z meets aleph2 almost disjoint uncountable sets in uncountable sets. That is no contradiction, since Z may be all of X.
- Borel's conjecture says that Z, if uncountable, is not smz. But Z is covered by one thin set on the levels of theta_xi*, which is covering on one level set only.
- *Failure point:* the pigeonhole yields one thin set covering a big part of X on its own levels, which BC allows. And the pieces of an uncountable set can all be countable, which breaks the pigeonhole step anyway.

### Literature (realising side, 03:25:42-03:26:00)

Miller, *A MAD Q-set*, arXiv math/0212335 (Fund. Math. 2003). Read: introduction.
- ccc construction, with d = c = aleph2 and b = aleph1. ccc forcing adds Cohen reals.
- It mentions that the Q-set forcing of Dow and Brendle preserves towers, generalises Hechler forcing, and gives b = d = c. Hechler forcing adds Cohen reals.
Neither is compatible with cov(M) = aleph1 and Borel's conjecture. No Q-set forcing with dominating reals and no Cohen reals appears in these sources.

### Approach C, fifth continuation: the simplest case Q_0 * Laver * P(A, X) (realising side, 03:26:00 on)

I tried to prove properness of the three-step iteration directly. N is countable elementary and delta = N cap omega1.
- *Fusion.* At stage n there is a front F_n of Laver nodes. For each t in F_n, a condition h_t in N (an L-name below t) meets the n-th dense set of N. Q_0 is countably closed, so the infinitely many nodes of one stage can be handled one after another with the tower extended each time. The limit is in N.
- *Limit along a path y.* h_y is the union of the h_(t_n(y)). It needs:
  - (a) a_j almost contained in dom h_y for j < delta (dense, fine);
  - (b) h_y constant mod finite on each a_j;
  - (c) dom h_y almost contained in A_delta, with A_delta co-infinite and almost containing every A_i, i < delta.
- (b) is a second accumulation problem, which I had not noticed before: every stage may add finitely many wrong values on a fixed a_j, and the path collects infinitely many. JS control it with their conditions (v)-(vi) in (*), using the Sacks property again. *(PROVED HERE that the naive union can fail (b): stage m may add a wrong value at a point of a_j beyond all earlier domains.)*
- (c) A_delta = omega minus H for an infinite H that every path domain meets finitely.
  - Choosing H in advance and treating its first n+1 points as free bits at stage n (2^(n+1) assignments, uniform over the front) handles the points h_0, ..., h_n.
  - But a decision at stage n may put later points h_m (m > n) into the domain. Treating those as free bits as well needs new decisions for the new assignments, and these may touch still later points. I call this the *free-bit regress*. Nothing makes it stop after finitely many rounds.
  - JS stop it by choosing the hole after all decisions of the stage, beyond the finitely many decided bounds. With a Laver real the bounds are unbounded names, so this point does not exist uniformly.
- *Status.* Even the three-step iteration Q_0 * L * P(A, X) is not shown proper by these means. Its properness is the first concrete test of Plan JL. I suspect it can fail, through (b) or (c), but I have no counterexample. GUESS.

### Approach R14: does the test coding Q_0 * L * P(A, X) add a Cohen real? (refuting side, 03:27:33 on)

If even the simplest coding after one Laver real adds a Cohen real (or a thin escape), the realising side loses its only lead. That is evidence toward the refutation suggested by the coordinator ("every coding adds one").
- *Candidate real.* Fix a ground sequence j_n < omega1 with supremum i*. Let e_j be the finite set where the generic H differs from the constant [j in X] on a_j, and put c(n) = |e_(j_n) cap [0, d(n))| mod 2, with d the Laver real.
- *Analysis* (PROVED HERE).
  - A condition h with i(h) > i* fixes H on dom h, which almost contains each a_(j_n). The free points of a_(j_n) are F_n = a_(j_n) minus dom h.
  - Points of F_n inside A_(i(h)) can be filled by one extension.
  - Points outside A_(i(h)) cannot all be filled at once, since the union of the a_(j_n) minus A_(i(h)) can be infinite. So P(A, X) is not countably closed, as noted by JS.
  - But a_(j_n) minus A_(i(h)) is determined by the tower in V[G_0], not by the generic. By Q_0-genericity the tower can be made to have, at a limit lambda, A_lambda containing the union of the earlier elements whenever that union is co-infinite. In that case all bad points vanish and every c(n) is decided by one condition.
  - So c is not Cohen over V[G_0][d] by this route, at least below conditions of that kind. I did not check that such conditions are dense in the iteration.
- *Failure point:* no Cohen real and no thin escape found. The candidates from the error sets are controlled by the tower, which is generic over V and does not depend on d.

### Literature (refuting side, 03:28:52-03:29:35)

- I tried to obtain Judah-Shelah 1988 (PAMS 102) from the AMS site again. The download was refused by this session's permission system, and I did not try other ways. Its content is known here only from Miller's survey statement.
- Miller, *There are no Q-points in Laver's model for the Borel conjecture* (PAMS 1980). Read: Lemmas 1-2 and their proofs, in outline. This paper concerns Q-points (ultrafilters), not Q-sets, so it gives no refutation. But its lemmas bear on Step 3 of Approach C; see the next entry.

### Approach C, sixth continuation: Miller's Delta-system lemmas against Step 3 (realising side, 03:29:35 on)

Read in Miller's paper (statements and the idea of the proofs):
- *Lemma 1.* Let T be a Laver tree and F_s finite sets for the nodes s, with F_s inside [k_n, k_(n+1)) for s = (k_0, ..., k_(n+1)), and with sizes bounded on the immediate successors of each node. Then there are pure extensions T_0, T_1 of T for which the unions H_(T_0), H_(T_1) of the F_s have finite intersection. Proof: a Delta-system pruning and a double fusion.
- *Lemma 2.* For a P_omega2-name tau of an increasing function bounded by the first Laver real, there are Z_0, Z_1 with finite intersection and p_0, p_1 extending p with p_i forcing that the range of tau lies in Z_i.

*Use* (PROVED HERE from Lemma 1, as a partial repair of Step 3).
- If the error sets E_s of the fusion at a Laver coordinate lie between consecutive values of the Laver real, and have bounded size on the successors of each node, Lemma 1 applies. One of H_(T_0), H_(T_1) is co-infinite, since two cofinite sets cannot have finite intersection.
- Pruning to that T_i makes the union of all errors over the whole tree co-infinite. That is exactly what Step 3 needed in order to choose a path-independent A_delta containing all errors and still co-infinite.
- The remaining requirement, A_delta almost containing every A_i for i < delta, needs an infinite H almost disjoint from that union and from the tower. This looks arrangeable by the tower extension of Step 1, but I did not check it.

*Gaps* (GUESS that they can be closed, not proved):
- (1) Errors must be forced between consecutive Laver values with bounded sizes on successor sets. Sizes either take some value infinitely often, so pruning bounds them, or tend to infinity, in which case Lemma 1 does not apply. Positions need a "continuous reading" normal form for the decisions.
- (2) Several Laver coordinates below alpha need Lemma 2's form (names over the whole iteration), inside the JS fusion.
- (3) Obstruction (b) of the fifth continuation (wrong values accumulating on a fixed a_j) needs the same treatment, with error sets inside a_j.

Status: this is the most concrete lead for the realising side. It turns Plan JL into three checkable lemmas.

### Approach R15: testing gap (1) against bad names (refuting side, 03:30:24 on)

Goal: find a name that forces error sets of unbounded size on successor sets. That would break Lemma 1's hypothesis, and with it the lead.
- *Test name.* sigma = F(H restricted to [0, d(0))), with F in N a map from finite binary strings to omega1. Deciding sigma at the successor t_k (d(0) = k) needs the k bits of H below k.
  - If they are put into the domain, the error sets have size about k, which tends to infinity. Lemma 1 then fails.
  - If they are left free (2^k cases), there are no errors.
  - Free bits need only stay outside the domain along their own path. They do not have to lie outside A_delta, since A_delta must almost contain the domains, not avoid the holes. So the free option costs nothing for (c), and properness tolerates 2^k values.
  - So this test name is harmless (PROVED HERE).
- *Adaptive names.* A name whose bits to be read depend on earlier bits produces a query tree: for each assignment of the current free bits, the deciding condition may read new bits, which are then made free in turn.
  - This tree is finitely branching. By Koenig's lemma it is finite if every branch stops, and then the regress of the fifth continuation stops too.
  - A branch stops when the deciding condition reads no new bits. That holds if the name is decided by finitely many bits of H, together with the other coordinates, below a condition.
  - For P(A, X) this "finite dependence" is not clear. Conditions have infinite domains, and a name may depend on H on an infinite set, through the mod-finite constraints.
  - I could not settle whether such a name exists. If one does, the regress may be infinite and the lead fails at gap (1). That would be the refuting evidence the coordinator suggested, for this coding.
- *Failure point:* no bad name constructed. The candidate class is names that depend on infinitely many bits of H, and every name I wrote down depends on finitely many.

*Addendum to R15 (03:30:55 on).* A name read adaptively along an infinite branch does matter.
- Example: sigma = G(least n with H(d(n)) = 1), with G in N.
- Its all-zeros branch never stops. Fixing one bit (H(d(0)) = 1) cuts it, at the cost of one error of size 1 between Laver values, and Lemma 1 still applies.
- For a name that needs unboundedly many fixed bits on every successor, Lemma 1 would fail. I did not construct one. Every name I tried is cut by O(1) fixed bits per successor.

### Approach R16: codes for sets that were not Q at an earlier stage (refuting side, 03:31:30 on)

- *Setting.* A CS iteration over CH of length omega2 ends with a Q-set X of size aleph1 and HS. At a stage alpha of cofinality omega1, V_alpha has CH, so some A inside X in V_alpha is not relatively G_delta there. A code D_A appears later.
- By HS and reflection to alpha (menger-alpha.md 2.12), every infinite subset of D_A meets a thin set theta of V_alpha infinitely.
- For such theta let Z_theta = X cap lim*(theta), which lies in V_alpha. The theta-nodes of distinct points of Z_theta are almost disjoint. The new set D_A cap theta weakly separates P_theta = {x in Z_theta : D_A meets the theta-nodes of x infinitely} from the rest of Z_theta. A is the union of the P_theta, as in R8.
- *Attempt.* Show that some P_theta must be "new" (not in V_alpha), and derive a thin escape from the separation D_A cap theta.
  - A separation inside a thin set is itself thin. An escape would need D_A cap theta to be almost disjoint from the other thin sets of V_alpha.
  - But D_A cap theta lies inside theta, so it meets theta infinitely and escapes nothing.
- *Failure point* (PROVED HERE). Each piece is separated inside one old thin set, so it never escapes the old thin sets. The construction shows only that codes for non-Q sets can be "thin-local". That is compatible with HS, and in fact is what HS predicts (R8).

### Literature (refuting side, 03:32:05-03:32:32)

- Searched again for an answer to Miller's 11.11. Nothing found beyond the problem lists.
- arXiv 2612.18942 (Lindelof spaces of Baire-one functions). Read: introduction and section 3.
  - Theorem 3.1 there: Lindelofness of B_1(X) forces X to be Rothberger. Its Example 3.3 uses the Judah-Shelah Q-set without strong measure zero.
  - For a Q-set every function is Baire-one, so B_1(X) = R^X, which is not Lindelof for uncountable X. That is consistent with Borel's conjecture and gives no refutation.

## Log (from `date`; times written only after they were reached)

| side | interval (UTC) | seconds | content |
|---|---|---|---|
| refute | 02:51:02-02:57:20 | 378 | R1, R2 |
| realise | 02:57:31-03:00:21 | 170 | A, B |
| realise | 03:00:21-03:04:08 | 227 | C (JS read) |
| refute | 03:04:08-03:04:24 | 16 | R3 written |
| realise | 03:04:24-03:11:03 | 399 | Lean checks, C cont. 2, literature (Miller lists), D, D2 correction |
| refute | 03:11:03-03:14:00 | 177 | R4-R8, q_0 literature |
| realise | 03:14:00-03:17:35 | 215 | C cont. 3, E, E correction |
| refute | 03:17:35-03:19:54 | 139 | R9, R10, Brendle 1999 |
| realise | 03:19:54-03:21:05 (end estimated, see R24 (iii)) | 71 | F, D3 |
| refute | 03:21:05 (estimated)-03:21:44 | 39 | R11 |
| realise | 03:21:44-03:23:34 | 110 | C cont. 4 |
| refute | 03:23:34-03:25:42 | 128 | R12, R13, Miller hodgepodge |
| realise | 03:25:42-03:27:33 | 111 | MAD Q-set literature, C cont. 5 |
| refute | 03:27:33-03:29:35 | 122 | R14, Miller Q-points paper |
| realise | 03:29:35-03:30:24 | 49 | C cont. 6 (Miller's lemmas) |
| refute | 03:30:24-03:32:32 | 128 | R15, addendum, R16, literature |

Totals up to 03:32:32: realising 1352 s, refuting 1127 s. Work continued after the log was written; see the continuation log below.

## Status

Not settled. Nothing here is called open.
- *Realising.* The only concrete lead is Plan JL: the Judah-Shelah tower coding with Laver reals interleaved.
  - Direct extension fails at Steps 2-3. Obstruction (b) of the fifth continuation was withdrawn in the seventh continuation.
  - Miller's Delta-system Lemma 1 repairs Step 3, provided gaps (1) (bounded error sizes) and (2) (a product form for several Laver coordinates) are closed. Gap (3) dissolved with (b).
  - Of the other hypotheses needed, (H) and properness tolerate Step 2. Borel's conjecture and cov(M) = aleph1 would then need preservation arguments other than the Laver property.
- *Refuting.* Every attempt (R1-R16) reduces to a statement that holds in the Laver model, or to a statement about a single subset or a countable set. A refutation must use uncountably many subsets of the Q-set at once.
  - The coordinator's route "every coding adds a thin escape" is false without dominating reals (R11: the JS model, by Lemma D3).
- *Results PROVED HERE this round* (one reader each):
  - Lemma R1 (HS + b > aleph1 gives (*) for sets of size aleph1).
  - Lemmas D1, D3 (the Laver and Sacks properties against thin escapes; D2 only in its restricted form).
  - Lemma R8 (decomposition of the subsets of a Q-set under HS).
  - Lemma R9 (a countable criterion for thin escape).
  - Lemma F1 (symmetries of P(A, X)).
  - The obstructions in Steps 2-3 ((b) was later withdrawn).
- *Corrections made this round*:
  - menger-alpha.md 6.4: "the Judah-Shelah coding needs d = aleph1" is withdrawn. Their model has d = aleph1, but no need was shown.
  - D2 restricted to escapes on ground-many levels.
  - E's cov(M) claim withdrawn.
- *For the coordinator.* Miller's problem list (1996 and 2015) records as 11.11 the Judah-Shelah question whether Borel's conjecture with a Q-set is consistent, with no answer given. The library's `UniverseProfile.realised_qSet_measured` asserts exactly this consistency. The library's 6B Q rows therefore rest on a result that, as far as these sources show, answers a listed question. It deserves an independent check of `MeasuredQSet` and `MeasuredModel`, and no claim of novelty should be made.

## Continuation (after the first log)

### Approach C, seventh continuation: (b) dissolves; gap (1) analysed (realising side, 03:33:01 on)

*Correction: obstruction (b) of the fifth continuation is not real* (PROVED HERE, one reader). Fix j < delta and a path.
- A condition h with i(h) <= j has dom h almost contained in A_(i(h)), which is almost contained in A_j. Also a_j lies inside A_(j+1) minus A_j. So dom h meets a_j in a finite set.
- Hence the conditions along the path before the first stage m_j with j < i(h) touch a_j only finitely in total.
- From stage m_j on, a_j minus dom h_(m_j) is a finite set F, and later conditions can add values on a_j only at points of F.
- So the limit has only finitely many wrong values on a_j. The earlier claim, that the naive union can fail (b), is withdrawn: "points of a_j beyond all earlier domains" are finitely many once j < i(h).

*Gap (1), sizes of the errors.*
- Errors are points of the domain outside the current tower element. A deciding extension may also move up the tower: by Lemma 1.3 of JS it adds the infinite sets a_y minus g(y) inside the tower, which are not errors.
- So the errors of a decision are finite leftovers: bits that the name reads outside every tower element the extension reaches.
- Bits read in a non-adaptive way can be left free (Approach R15), at no cost.
- Adaptive infinite reading can be cut by fixing O(1) bits on each branch to be cut (R15 addendum).
- Lemma 1 needs, at each node, a bound on the sizes of the minimal errors over infinitely many successors. It fails only if the minimal error size tends to infinity along the successors of some node. That would need a name for which, at the successor k, every deciding extension leaves at least about k bits outside every reachable tower element and also cannot leave them free.
- I could not build such a name, and I could not prove that none exists. Status: gap (1) is a precise combinatorial question about P(A, X) below a Laver real. GUESS that it can be closed.

### Approach R17: the sharpest refuting target, tested against all known models (refuting side, 03:34:08 on)

*Target T.* A Q-set of size aleph1 and b > aleph1 imply that some aleph1 thin sets fail to hit, i.e. nu > aleph1 for the thin family. Together with HS => nu = aleph1 (MA 4.5 and menger-alpha.md 2.13), T would refute Al in cell 6B Q. Borel's conjecture is not needed for T. [Wrong, and T is false: see R24.]

*Models checked against T:*
- The library's measured-creature model: Q-set, b = aleph2, nu > aleph1 (QSetHitting.lean). Consistent with T.
- The Judah-Shelah model: Q-set, nu = aleph1 by D3, but b = aleph1. T does not apply.
- The Laver model: b = aleph2, nu = aleph1. I know of no Q-set there (searched; R12 literature). T does not apply unless the Laver model has a Q-set. If it does, T is false and Al holds in 6B Q, since the Laver model has BC.
- MA + c = aleph2: Q-sets, b = aleph2, nu = aleph2. Consistent with T.
So T is consistent with every model I know of. [Wrong: T fails in the cell 5 Q rows, R24.] Deciding T, or deciding whether the Laver model has a Q-set, would settle the question either way.

*Attempt at T.* Using R9 with C empty: if some distinct reals y_k (k < omega) lie in each G_xi = lim*(theta_xi) for only finitely many k, then b > aleph1 gives an escape. So T follows from:
- *(T')* for aleph1 thin sets theta_xi, some countably infinite Y meets every G_xi in a finite set.
T' is about countable sets, so it cannot use the Q-set (R9). In the Laver model T' fails for the hitting family given by HS. So T' is not a ZFC theorem, even with b > aleph1, and T needs more than T'.
*Failure point:* any proof of T has to produce an escape that is not "pointwise" along countably many branches. It has to use a code D_A for a subset A chosen against the theta_xi, and R16 shows that such codes are thin-local.

*Sub-question isolated:* does the Laver model (over GCH) have an uncountable Q-set? 2^aleph1 = c holds there, so there is no cardinal-arithmetic obstruction.
- In the Laver model every set of reals of size aleph1 is a subset of an intermediate model V_alpha with CH. Its subsets in the final model arise at later stages.
- Making a subset relatively G_delta needs a code, and pure Laver iterations add no codes by design. This is a heuristic, not a proof.
- I did not settle it.

### Approach R18: no Q-set of size aleph1 in the Laver model? (refuting side, 03:35:00 on)

This addresses the sub-question of R17. A positive answer removes the Laver model as a possible counterexample to T. It does not refute Al in 6B Q.
- *Argument.* Let X be of size aleph1 in the final model. X lies in V_alpha for a stage alpha of cofinality omega1, where CH holds.
- Suppose X cap G_r = A in the final model, with r a name and q a condition of the tail iteration forcing this. For y in X, q forces "y in G_r" exactly when y is in A. So A = X cap S(q, r), where S(q, r) = {y : q forces y in G_r} is defined in V_alpha from (q, r).
- If the sets S(q, r), as (q, r) range over the tail, take only aleph1 values on X, choose in V_alpha a subset A of X differing from each X cap S at one point, by a diagonalisation of length omega1. That A stays non-relatively-G_delta, and X is not a Q-set.
- *Missing lemma* (GUESS). The forcing relation "q forces y in G_r" for ground reals y depends only on a real coding the countable supports of q and r together with the continuous-reading data. That gives aleph1 possibilities under CH in V_alpha.
  - This needs the restriction of a countable-support Laver iteration to a countable set of coordinates to be a complete suborder, or an absoluteness argument for Suslin iterations.
  - I recall such results for Suslin ccc forcing (Judah-Shelah, *Suslin forcing*) but not for Laver iterations. Not checked.
  - Counting nice names directly gives aleph2 names against aleph2 subsets, which is not enough.
- Status: if the missing lemma holds, the Laver model has no uncountable Q-set. Then every model of cell 6B with a Q-set must contain non-Suslin iterands with parameters of size aleph1, as both known Q-set codings have.

*R18, second route through the Laver property (03:35:47 on).*
- Write a code for A as a node set D (Brendle's form). Cut Str into blocks of levels in V_alpha. The Laver property of the tail puts the pieces of D on the blocks into a ground slalom S of width 2^n, with true index tau(n) in S(n).
- For x in X let c_x(n) be the set of candidates in S(n) that meet the branch of x. Then A = {x : tau(n) is in c_x(n) for infinitely many n}.
- To keep A non-Q, choose A in V_alpha so that no tau in the product of the S(n) gives A, for each of the aleph1 slaloms S in V_alpha.
  - For tau in V_alpha a diagonalisation works.
  - For new tau one needs the following: the cover of the compact space prod S(n) by the aleph1 sets {tau : x witnesses A_tau != A} (F_sigma for x in A, G_delta for x not in A) still covers in the extension.
- The Laver property puts each new tau into a ground closed set, but not into one of the given cover sets. Preserving covers by aleph1 Borel sets is not a consequence of the Laver property in general: Laver reals themselves escape aleph1 ground compact sets.
- *Failure point:* the preservation of this particular cover. Unresolved.

### Approach C, eighth continuation: gap (2), several Laver coordinates (realising side, 03:36:24 on)

- In a countable-support fusion, stage n handles a finite set w_n of coordinates. The condition at the coding coordinate alpha is a P_alpha-name that also depends on coordinates outside w_n.
- The standard device (Laver's Lemma 6, which Miller applies "m+2 many times" in the proof of his Lemma 2; read there as a citation, Laver's lemma itself not read) prunes the Laver coordinates of w_n so that a given name is decided by the nodes at the current level of each Laver coordinate in w_n.
- After this pruning, the error set at stage n is a function of a k-tuple of Laver nodes (k = number of Laver coordinates in w_n). Miller's Lemma 1 is for one tree. A k-dimensional version would prune one coordinate after another, with the Delta-system step applied on the last coordinate for fixed nodes of the others.
- *Gap (2) restated:* a product form of Miller's Lemma 1, with the error sets of each node lying between consecutive values of the last-changed coordinate. Miller's Lemma 2 already treats names over the whole iteration bounded by the first Laver real, which suggests that the product form is within reach of his method. GUESS, not proved.
- *Interaction with gap (1).* The position condition of Lemma 1 (errors between consecutive Laver values) can be met by reindexing: attach the error set of a decision to the successors beyond its maximum, discarding finitely many successors. That fixes the upper end. The lower end (errors not below the previous value) can be met by leaving all bits below the previous value free, a finite set at each node. This is PROVED HERE for one coordinate. The size condition is gap (1).

### Literature settling the sub-question of R17-R18 (refuting side, 03:36:52-03:37:36)

Miller, *Nyikos's joke* (note dated March 2016, TeX source on his web page, ny.tex). Read: the introduction, the statement of Theorem "ramsey", and the statement and proof of the main theorem as far as the claim.
- *Main theorem.* In Laver's model for Borel's conjecture there is no uncountable Q-set.
- The proof is the diagonalisation of R18. In V (CH), build Y inside X against all pairs (canonically determined condition of a countable iteration P_alpha, alpha < omega1; Borel set coded in V). Then show that Y is not even relatively Borel in X in the final model.
- What it uses is exactly my "missing lemma":
  - a Ramsey theorem for Borel sets in countable iterations of Laver forcing (for every Borel B and p there is a determined q <= p with [q] inside B or disjoint from it);
  - an isomorphism between the canonically determined conditions supported on M cap omega2 and those of a countable iteration.
- Miller states that both theorems also hold for iterated Sacks, superperfect, Mathias and Silver forcing, "or mixed versions".

*Consequences* (PUBLISHED, web note, read; consequences drawn here):
- (1) The Laver model is not a counterexample to target T of R17. T remains consistent with every model I know of. [Wrong, R24.]
- (2) Cell 6B Q cannot be realised by an iteration of these tree forcings alone (mixed versions included), even with Al aside. Every realisation needs a coding poset with a parameter of size aleph1, as both known Q-set codings have (JS: the tower; the library: measured creatures with the set X).
- (3) R18 is now PUBLISHED (Miller), and my missing lemma there is Miller's pair of theorems. I read their statements, not their proofs.

## Continuation log

| side | interval (UTC) | seconds | content |
|---|---|---|---|
| realise | 03:33:01-03:34:08 | 67 | C cont. 7 ((b) withdrawn, gap (1)) |
| refute | 03:34:08-03:35:00 | 52 | R17 |
| refute | 03:35:00-03:36:24 | 84 | R18, second route |
| realise | 03:36:24-03:36:52 | 28 | C cont. 8 (gap (2)) |
| refute | 03:36:52-03:37:36 | 44 | Miller's note on Q-sets in the Laver model |

**Totals for the round: realising 1447 s (24.1 min), refuting 1306 s (21.8 min).** Both are short of the 30 minutes per side that the coordinator set. I worked continuously and did not wait. Under the coordinator's rule, this round alone does not allow the question to be listed as open.

*Main changes after the first log:*
- Obstruction (b) is withdrawn.
- The sub-question of whether the Laver model has a Q-set is settled in the negative by Miller's note (PUBLISHED, web note, read).
- The sharpest refuting target is T (R17): a Q-set of size aleph1 and b > aleph1 force nu > aleph1 for the thin family. It is consistent with every model I know of. [Wrong: T is false, R24; the corrected target is T\*.]
- The realising lead is reduced to gaps (1)-(2) of Approach C.
## Round 9b (coordinator's follow-up: target T and the two gaps)

Times are from `date`. The boundary between R19 and C9 (about 03:41:30) is my estimate, because both were thought through between the same two `date` calls.

### Approach R19: T from simultaneous decoding, and nu in the library's 6B Q models (refuting side, 03:39:38 to about 03:41:30)

- *nu in the library's countable-support Q models of cell 6B.* There are exactly two: `realised_qSet_measured` and `realised_qSet_measured_noSouslin`. QSetHitting.lean (read in full this round) proves ¬SmallHittingSubfamiliesIn in both models, through `cofinally_avoidsThin`. The family that has no small hitting subfamily is the thin family `D.N`, so nu > aleph1 there. LEAN (`exists_qSet_measured_not_hitting`; I checked that the statement gives the profile, c = aleph2 and ¬SmallHitting, and read the use of `AvoidsThin` in the proof). Both models therefore agree with T, and the library contains no counterexample to T.
- *Uniform coding.* For kappa = aleph1 < b, Miller's Theorem 3.1 (hodgepodge, read) turns a Q-set into continuous decoders f_xi such that every aleph1-sequence (y_xi) is decoded, modulo finite, by a single x. To prove T one needs a single real escaping the aleph1 thin sets. By R9 it suffices to find a countable Y meeting each G_xi = lim*(theta_xi) in a finite set.
  - *Attempt 1.* Choose y_xi to avoid G_xi, closed under finite changes. Then f_xi(x) is not in G_xi, but this gives one decoded real per xi. An escape needs countably many reals that serve all xi at once. Decoding never merges information across xi.
  - *Attempt 2.* Take y_xi = y for all xi. This needs a y outside every G_xi, which is the statement to be proved: circular.
  - *Attempt 3.* Product-random sequences (y_k) avoid each G_xi almost surely. One sequence for all aleph1 values of xi needs cov(N) > aleph1 for the product measure, and HS rules that out. So T would follow if a Q-set together with b > aleph1 gave cov(N) > aleph1. Decoding only reproduces given reals, so it cannot produce randoms, and I found no argument.
- *Failure point.* A Q-set gives simultaneous decoding: aleph1 arbitrary reals in one real, modulo finite. T needs simultaneous avoidance: one real avoiding aleph1 null G_delta sets. I found no link between the two, and none in Miller, Brendle or Banakh-Machura-Zdomskyy. The known Q-set models do not separate them: JS has b = aleph1; the library models have nu > aleph1.

### Approach C, ninth continuation: the tower swallows errors (realising side, about 03:41:30-03:43:21)

- *Observation* (PROVED HERE, one reader). The Q_0 coordinate is part of every deciding condition, so a decision at the node t_k can extend the tower to contain its own finite error set E_(t_k). This is possible because a finite set added to a co-infinite set keeps it co-infinite.
  - Process the nodes of a stage one after another. The countably many tower extensions have a limit in Q_0, which lies in N.
  - Along every path, the domain then lies inside the union U of the tower elements A_i, i < delta, which are all chosen during the fusion.
  - So set A_delta = U exactly, not merely almost containing each element. Then (c) holds for every path at once, and A_delta almost contains every A_i.
- *What remains.* U must be co-infinite. This is Step 3 in a new form: the tower extensions swallow the union of all error sets of all nodes, and that union may be cofinite.
  - Miller's Lemma 1 gives exactly this co-infiniteness after pruning the successor sets, if gap (1) holds (bounded error sizes on successors).
  - Alternatively, reserve a point h_n at stage n that all later tower extensions avoid. Its bit is free in all later decisions: n+1 free bits at stage n, uniform over the front, with no regress, because the free set is fixed before the decisions. But h_n must lie outside U as built so far, which is again a union of infinitely many error sets.
- *Failure point.* The same as gap (1): an a priori bound on the error sets over the infinite front.
  - A name in N cannot single out the residual set (omega minus U), because U depends on delta. So any bad name would have to force large errors at random places.
  - I believe pruning plus pigeonhole defeats this, but I have no proof. GUESS.
- Gap (2) (several Laver coordinates) is not touched beyond the eighth continuation.

### Approach R20: cov(N) in the library's 6B Q models (refuting side, 03:43:44 on)

This tests Attempt 3 of R19, the route "Q-set + b > aleph1 => cov(N) > aleph1 => T".
- `UniverseProfile.realised_qSet_measured_localization` (JointProfiles/QSetMeasured.lean; statement and docstring read) proves the following for the same last model as `realised_qSet_measured`, with and without Souslin trees: there are w and b, with b(n) at least the double power set of k x w(n) for almost all n, for each k. Also, aleph1 slaloms of width w catch every g in prod b(n) (`OneBoundLocalizationIn`, definition read in OneBoundInternal.lean).
- **Lemma R20** (PROVED HERE from that LEAN statement, one reader). cov(N) = aleph1 in both library 6B Q models.
  - *Proof.* Give prod b(n) the product of the uniform measures. The set of g caught by a slalom S of width w has measure at most the product of w(n)/|b(n)|, which is 0 because w(n)/|b(n)| -> 0.
  - So aleph1 null sets cover prod b(n). This space with this measure is measure-isomorphic to 2^omega with the coin-tossing measure, by a Borel isomorphism mod null sets. So cov(N) <= aleph1.
- *Consequences.*
  - (i) Attempt 3 is refuted: a Q-set, b = aleph2 and Borel's conjecture are consistent with cov(N) = aleph1. So T cannot be proved through cov(N).
  - (ii) In the library models HS fails only through the thin escapes of 2.13. The other known consequences of HS (s = cov(N) = aleph1) hold there.
  - Those models are counterexamples to the converse "Q-set + b > aleph1 + s = cov(N) = aleph1 => HS". (R24 below shows that T itself is false, so this is not a step towards T.)
- *Attempt from this.* Localisation below one bound holds there, yet thin escapes exist. So no localisation property of this "one bound" kind can give nu = aleph1. A realisation of Al needs localisation for all bounds simultaneously (the Laver property), or (H). That again puts the realising side on Plan JL.
- *Failure point for T.* Neither model proves anything about T itself. Both have nu > aleph1, as T predicts, but by design of the coding (2.13), not by a general reason.

### Approach R21: universal G_delta sequences and diagonal choices of A (refuting side, 03:44:31 on)

- *(a) Miller's condition 3* (hodgepodge 3.1, read; kappa = aleph1 < b): there are G_delta sets U_xi in the plane, xi < omega1, such that every aleph1-sequence of G_delta sets V_xi is the sequence of sections (U_xi)_x for one x.
  - For T, take V_xi = G_xi. Then one real x codes the whole hitting family.
  - An escape would follow from a Borel map Phi with Phi(x) a countable set meeting every (U_xi)_x finitely. A diagonal attempt would choose the V_xi to meet Phi(x) infinitely, but x depends on the V_xi, so the diagonal does not close. All it shows is that no Phi works for all x, which is trivial.
  - *Failure point:* universality represents given sets and gives no avoidance.
- *(b) Diagonal choice of A.* Enumerate X = {x_xi} and let A = {x_xi : x_xi not in G_xi}. For x_xi in A, the code D_A meets the branch of x_xi in an infinite set that escapes theta_xi.
  - Combining countably many such branch pieces into one escape is the R9 problem: each theta_eta must contain few of the pieces. Nothing about A controls the theta_eta with eta different from xi.
  - Also R16: codes are thin-local.
  - *Failure point:* a diagonal over xi controls one thin set per point, and an escape must control all of them on one countable set.
- *(c) Variation of hypotheses.* Weaken T to T_0: "a Q-set and b > aleph1 imply that some aleph1 null G_delta sets of the form lim*(theta) do not cover a set of size aleph1 hereditarily". T_0 is implied by T, and it fails in no known model, but my attempts at T_0 stall at the same place as (a). I recorded no proof.

### Approach C, tenth continuation: gap (2), a plan for the product lemma (realising side)

The plan is to prove Miller's Lemma 1 for a product of k Laver trees T_1 x ... x T_k, with error sets F attached to tuples of nodes and lying between consecutive values of the coordinate that changed last.
- Proceed by induction on k. For fixed nodes of the first k-1 trees (countably many tuples), apply the one-tree double fusion to T_k, interleaved by an omega-enumeration of the tuples, so that each tuple is treated infinitely often. Miller's double fusion already interleaves the two trees T_0, T_1 node by node, so the step is to run it over countably many tuples at once.
- The Delta-system step needs, for each tuple and node, the error sizes on the successors bounded. That is gap (1) again, not a new gap.
- *Status.* Gap (2) reduces to gap (1) together with routine fusion bookkeeping (GUESS, the bookkeeping not written out). So the realising side rests on one combinatorial question, gap (1): can every decision in the JS fusion be made with error sets of bounded size on infinitely many successors of each node?

### Approach C, eleventh continuation: gap (1) sharpened (realising side, 03:45:15 on)

- *(i) Many names need no decision* (PROVED HERE). For properness the fusion needs p_omega to force tau into N only for ordinal names tau in N. If tau = G(nu) with G in N and nu a name for a natural number, every value is already in N. So names that read finitely many bits on every branch, adaptively or not, are harmless whatever their query trees look like. That covers the example of R15 (the k-th one beyond k), whose error sizes would otherwise grow.
- *(ii) Errors at a single node can always be swallowed* (PROVED HERE). Given a deciding r, extend its Q_0 coordinate by a new top element containing A_(i(r)) together with the finite set dom r minus A_(i(r)). Then raise i(r) as in JS Lemma 1.3. The result r' decides the same values and has no errors.
- *(iii) The whole difficulty* is the common Q_0 coordinate across the infinitely many nodes of a stage. Swallowing sequentially makes the tower union U contain all errors, so U must stay co-infinite. I tried three ways to keep it co-infinite:
  - protecting a reserved set H = {h_m}: at stage n the points h_0, ..., h_(n+1) are free, a uniform finite set, so no regress;
  - pruning successors so that the swallowed parts of H leave infinitely many h_m untouched;
  - choosing the next protected point adaptively among the untouched ones.
  All three fail in one case: when the decisions at the successors t_k must swallow initial segments of H of length tending to infinity.
- *Sharpened gap (1).* Is there an ordinal name tau in N that reads infinitely many bits on some branch, and is such that every deciding condition at t_k must contain the first L_k points of H, with L_k -> infinity, for every sparse reserved H in N? Such a tau would show that the direct fusion fails. If no such tau exists, the tower-plus-Laver iteration is proper, and the rest of Plan JL (the property (H), Borel's conjecture and cov(M) = aleph1) has to be checked next. I have neither.

### Approach R22: a bad name against the reserve, i.e. non-properness of the test coding (refuting side, 03:46:29 on)

The goal is to refute the realisation route by finding the name asked for in the sharpened gap (1).
- *Candidate.* For a reserve H in N, let tau_H = G(x), where x(m) is the generic bit at h_m and G in N is an injection of the reals into omega1 (CH holds in V[G_0]). Deciding tau_H into N would need all of x fixed, so all of H swallowed. Applied to H = omega, U would have to be cofinite, and the direct fusion would fail.
- *Error in the candidate* (PROVED HERE). G is a ground function, defined on the reals of V[G_0]. x is a new real, so "G(x)" is not a name for an ordinal of the extension in this sense: it is undefined, or a default value. Ordinal names arise from the forcing relation.
- *Genuine ordinal names that read infinitely many bits.* The examples of R14 have the form "the least gamma < omega1 with phi(gamma, H restricted to a_gamma)". They read bits inside the tower (on the a_gamma), and they are decided by filling a_gamma, which creates no errors (R14, C11 (ii)).
  - A harmful name must read infinitely many bits outside every tower element below delta. But the positions it reads are defined in N from ordinals that are decided into N. Each such position lies in some A_i with i < delta, since every point enters the tower densely.
  - So an infinite read outside U would need positions defined from ordinals >= delta, and the decision of those ordinals into N removes this.
  - This is a heuristic argument that the bad name does not exist (GUESS), not a proof. It needs a lemma like "every ordinal name in N is decided below some condition whose domain differs from a tower element by a set swallowable in N".
- *Failure point* (refuting side): no bad name. The candidate fails because ground functions do not act on new reals. The refutation of the route would need a name that reads infinitely many bits outside the tower, and the density of the tower makes this unlikely.

### Approach C, twelfth continuation: one-node-per-step fusion with protected points (realising side, 03:47:06 on)

- *Set-up.* Use Laver fusion that handles one split node per step, in Miller's canonical order. Then at each step only finitely many decisions have been made.
  - At step j, choose a protected point p_j outside the current tower top and outside the finitely many tower differences of the first j enumerated tower elements.
  - From step j on, p_j is a free bit in every decision, handled by JS's enumeration over the finitely many free bits.
  - Put A_delta = omega minus P, where P = {p_j}.
- *What works* (PROVED HERE, one reader):
  - A_delta is co-infinite.
  - Each A_gamma (gamma < delta) contains only finitely many p_j, by the choice of p_j beyond the differences, so A_gamma is almost contained in A_delta.
  - The protected bits are never added to a domain after protection.
  - Obstruction (b) is gone (seventh continuation).
  - Values of names are decided up to 2^(finite) cases per step.
- *What fails.* "p_j outside the domains so far" is false when those domains are names over the Laver coordinates.
  - Example: a domain containing [0, d(0)) puts every point into the domain on almost all branches.
  - Per path this is harmless for a fixed name, since only the p_j below d(0) are hit. But the decisions of later steps can have domains containing [0, L_j) with L_j a name unbounded on every subtree, for example L_j = d(m) with m > j.
  - Then a single path can contain p_j for infinitely many j, and dom along the path is not almost contained in A_delta.
- *Repair candidate.* Miller's Lemma 2 confines a name of an increasing function bounded by the first Laver real to one of two almost disjoint sets Z_0, Z_1. If the increasing enumeration of all error points along the generic path is such a name, choose every p_j outside the co-infinite Z_i, and no path ever meets P.
- *Gap (1), final form.* Can the decisions be made so that the enumeration of all error points along the path is bounded by a Laver real, meaning at most n errors below the n-th value of some Laver real? This is a sparseness condition on errors, weaker than bounded sizes per successor set. Not proved.

### Approach R23: T restated as a bounded form of non(M) (refuting side, 03:48:43 on)

- *Reformulation* (PROVED HERE, one reader). Every infinite set of nodes contains an infinite thin set. A thin set meeting the levels in D is the graph of a partial function g in prod 2^n with domain D. A thin set theta meets it infinitely if and only if the function f_theta agrees with g infinitely often on D; here f_theta is theta extended to all levels, and a thin set that misses some levels can be completed without losing hits.
  So nu (thin family) = non_b, the least size of a family F inside prod 2^n such that every partial g with infinite domain agrees infinitely often with some member of F. For total g and unbounded products this is Bartoszynski's characterisation of non(M) (PUBLISHED, not re-read; BJ 2.4). For the bounded product with partial domains it can be smaller: in the Laver model non(M) = aleph2 while non_b = aleph1 (SH there, LEAN).
- *T restated.* A Q-set of size aleph1 together with b > aleph1 gives non_b > aleph1, i.e. aleph1 functions in prod 2^n always have a partial "eventually different" function with infinite domain.
- *Attempt.* Use the branch map x -> (x|n)_n, which sends X into prod 2^n. A Q-set gives, for every subset A, a set of nodes separating A from X minus A. An eventually different partial g must disagree with every f_xi from some point on.
  - Diagonal: put g(n) = f_xi_n(n) "flipped" for an enumeration xi_n of a countable set. That handles countably many xi; the other aleph1 need the domain D chosen to dodge the agreement sets {n : f_xi(n) = g(n)}.
  - With b > aleph1 this succeeds if each agreement set is finite (R9). It fails if some f_xi agrees with g on an infinite set for every choice of g on a given infinite D, and that is exactly the case non_b = aleph1. HS predicts exactly this, and the Q-set does not enter.
- *Failure point.* The same as R9: the property is decided by countable information, and the Q-set only adds simultaneous decoding (R12, R19).
- *Value of the restatement.* (Written before R24, which shows T false; the restatement is correct, T is not.) T is now one sentence about two standard-looking cardinals: q-type existence of a Q-set of size aleph1, and non_b. I found no literature on non_b for partial functions in bounded products in connection with Q-sets. The search was of the papers read in this round only.

### Approach R24: T is false; corrections (refuting side, 03:49:21 on)

- **T is false** (PROVED HERE from menger-alpha.md 6.1 [2R] and 2.12).
  - The cell 5 Q rows, the avoiding models of HechlerQSet (finite-support omega2-iterations over CH of Hechler forcing and avoiding posets, all tame), have an uncountable Q-set, b = aleph2 and SH.
  - SH gives a hitting subfamily of size aleph1 for every omega-hitting family, and the thin family is omega-hitting, so nu = aleph1 there.
  - A subset of size aleph1 of an uncountable Q-set is a Q-set, so these models satisfy the hypotheses of T with nu = aleph1.
  - *Direct reason.* Tameness (2.12 (i), (v)) gives every name of an infinite set of nodes a countable ground family E, such that whatever hits E hits the name. The ground thin family is omega-hitting, so it stays hitting.
  - The premise of the round-10 message, that the finite-support Q models of cells 1 and 5 have nu large anyway, therefore fails for cell 5. Each Cohen real is infinitely often equal to ground selectors, which is the reason in miniature.
- **Corrections to this note.**
  - (i) R17's sentence "Borel's conjecture is not needed for T", the "Consequences" of the Miller note, and the claim in the continuation log and my round-9 report that T "is consistent with every model I know of" are wrong: T fails in a model we had already settled.
  - (ii) Any proof of nu > aleph1 in a 6B Q row must use cov(M) = aleph1 or Borel's conjecture, which fail in cell 5 (cov(M) > aleph1 there; BC fails there because the Cohen reals of the iteration give a Luzin-type obstruction, no strong measure zero beyond countable, GUESS for the BC claim; cov(M) > aleph1 suffices).
  - So the corrected target is **T\***: a Q-set of size aleph1, b > aleph1 and cov(M) = aleph1 (or Borel's conjecture) imply nu > aleph1. R9-R23 do not use cov(M) or BC, which explains why every one of them stalls. A correct proof of T could not exist.
  - (iii) The split 03:21:05 in the first log above was my estimate, not read from `date`. `date` was read at 03:20:34 and at 03:21:36/44. The log says all its times come from `date`, so that time is marked estimated.
  - (iv) The sentence "None of the nine models of their Theorem 4 has b > aleph1 together with cov(M)=aleph1 and a Q-set" was based on the statements of the models only, not checked against their proofs. It is withdrawn as a claim and stays as a GUESS.

### Approach R25: T\* through the Laver-type structure of cov(M) = aleph1 (refuting side)

- *Idea.* cov(M) = aleph1 means that aleph1 meagre sets cover the reals. The combinatorial form (Bartoszynski, BJ 2.4.1, PUBLISHED not re-read): cov(M) is the least size of a family F of reals such that for every real x some member of F is eventually different from x.
- *Attempt.* Combine F with the thin family. Every infinite set of nodes Y gives a real x_Y (its levels together with the values). Some g in F is eventually different from x_Y, i.e. g "avoids" Y from some point on.
  - This is the opposite direction to the one needed. T\* needs a Y escaping all theta_xi, and cov(M) = aleph1 gives, for every Y, a ground-like g escaping Y. So it says the thin family is "small" in the wrong sense: it supports nu = aleph1 rather than nu > aleph1.
  - (HS does not imply cov(M) = aleph1: cell 5 has HS and cov(M) > aleph1. So the two are independent pieces of smallness, and cov(M) = aleph1 cannot be used as a substitute for nu = aleph1 either.)
- *Failure point.* cov(M) = aleph1 points towards HS, not away from it. So T\* cannot be proved by cov(M) = aleph1 alone; it needs Borel's conjecture or the Q-set to interact with it.
  - This is consistent with the library models, where BC and thin escapes come from the same creature coding. They may come from the same coding by construction rather than by necessity (GUESS).

### Approach R26: T\* through Borel's conjecture (refuting side, 03:50:09 on)

- *Translation* (PROVED HERE, one reader). For a thin set theta and a real x, let A(theta, x) = {n : x|n in theta}. Let Y be the branch of x restricted to the levels in D, i.e. {x|n : n in D}; theta meets this Y infinitely if and only if D meets A(theta, x) infinitely. So if H is a hitting family of thin sets, then for every x the family {A(theta, x) : theta in H} is omega-hitting.
  - In measure terms: for every infinite D the reals are covered by the limsup sets G(theta|D), theta in H.
- *Strong measure zero along D* (PROVED HERE, standard). A set Z is strong measure zero iff for every increasing f some thin set carried by the levels f(n) covers Z infinitely often. Partition the levels into infinitely many infinite blocks to pass from "once" to "infinitely often".
  - Under BC the uncountable Q-set X is not strong measure zero, so there is an f such that no single thin set on D = ran f covers X infinitely often.
- *Attempt.* With nu = aleph1, X is the union of the aleph1 pieces X cap G(theta|D), each covered by one thin set on D. Under BC each piece is countable, or else ... no: a piece covered along one D need not be strong measure zero, which needs all D. So BC gives no bound on the pieces.
  - Uniformising across D would need one decomposition of X serving all D, i.e. (since |X| = aleph1 < b) a "b-uniformity" of the family of D's. That is what b > aleph1 is for. But uniformity over D for each fixed piece demands that a single theta covers it along every D, and a thin set lives on its own levels.
- *Failure point.* BC is a statement about all D at once for a fixed set, while nu = aleph1 allows the covering thin set to depend on D. The Q-set does not convert one into the other, because its relative G_delta codes are again level-local (R16).
- *Assessment.* After R24-R26 T\* is unresolved by me. I make no claim beyond that: the attempts on the refuting side that use the correct hypotheses (R25, R26) total about 2 minutes, which is not a concerted effort.

### Approach C, thirteenth continuation: what Plan JL needs beyond gap (1) (realising side, 03:50:40 on)

Plan JL is a countable-support omega2-iteration alternating JS tower codings P(A,X) with Laver forcing. Suppose the iteration is proper, i.e. gap (1) and gap (2) are closed. Then the 6B Q profile with Al needs the following.
- (a) *Q-set.* As in JS, by bookkeeping all subsets of X. This is not affected by the Laver steps once properness holds, but JS's proof that the coded sets stay relatively G_delta must be checked against the Laver reals. GUESS: it goes through, because the coding uses only the tower and the domains.
- (b) *b = aleph2.* Laver reals cofinally dominate. PROVED (standard).
- (c) *cov(M) = aleph1.* The Laver property is preserved by countable-support iterations of proper posets with it (Shelah; BJ 6.3, PUBLISHED, not re-read). Laver forcing has the Laver property. Whether P(A,X) has it is not known to me: JS prove the Sacks property for their whole iteration (as I recorded in D3, from their statements). So (c) reduces to the Laver property of P(A,X) over models with Laver reals.
- (d) *Borel's conjecture.* In countable-support iterations with Laver reals cofinally, BC follows when the iteration has the Laver property (the argument of Judah-Shelah-Woodin type; PUBLISHED, not read, cited from memory, so a GUESS as to the exact hypothesis).
- (e) *Al.* By 4.7 with b = c this is HS. HS follows from SH, which follows from (H) for every iterand (2.12, countable supports). Laver forcing has (H) (2.12). For P(A,X), (H) is the D3-type argument: D3 used the Sacks property for nu = aleph1 only, while (H) is needed for all omega-hitting families. Not proved.
- *Failure points on the realising side.* Gap (1) for properness, the Laver property of P(A,X) for (c) and (d), and (H) for P(A,X) for (e). The Laver property and (H) are both statements about one P(A,X) step, so they are smaller than gap (1).

### Approach R27: uniform decoders make the thin family a function of one real (refuting side, 03:51:31 on)

- **Lemma R27** (WRONG, withdrawn; see the correction at the head of this file). Let X be a Q-set of size aleph1 and b > aleph1. There are aleph1 reals d_xi with the following properties.
  - d_xi(n) is a map from 2^(m(n)) to 2^n, for one fixed increasing m.
  - For every aleph1-family of thin sets theta_xi, there are x in 2^omega and n_xi such that theta_xi at level n is the node d_xi(n)(x|m(n)) for n >= n_xi. Here theta_xi is completed to a total function in prod 2^n, as in R23.
  - *Proof.* Miller's hodgepodge Theorem 3.1 (read) gives continuous e_xi: 2^omega -> 2^omega that decode every aleph1-sequence modulo finite. Precompose with a homeomorphism of 2^omega onto prod 2^n.
  - [Error: the domain in Miller's theorem is omega^omega, so this step fails.] By compactness each e_xi is uniformly continuous: its n-th value depends only on x|m_xi(n).
  - Since aleph1 < b, one increasing m dominates all m_xi modulo finite, so for n >= n_xi the n-th value depends only on x|m(n). Let d_xi(n) be the induced map.
- *Consequence* (withdrawn with the lemma). nu = aleph1 holds if and only if, for some x, the family {d_xi o x} is hitting. The family of decoders is fixed by X, so T\* asks for every x to have an escape.
  - The decoders form one aleph1-family of reals in a product of finite sets, so the question becomes uniform in x.
- *Test against the known models.*
  - The analogous route on the infinitely-often-equal side would give "Q-set + b > aleph1 => cov(M) > aleph1", which would need a g infinitely often equal to all d_xi o x. (With targets in omega^omega, compactness fails, so the decoders are not finite-valued, and the lemma does not apply verbatim.)
  - That claim is **false**: the library's 6B Q models have a Q-set and b = aleph2, and they lie in cell 6B, which has cov(M) = aleph1 (LEAN, `realised_qSet_measured`; the statement was read in an earlier round, not re-read now).
  - So uniform decoding alone decides neither the infinitely-often-equal side nor the escaping side. In each case the decision depends on the decoders d_xi, i.e. on X, and not only on the existence of X.
- *Failure point.* The lemma turns T\* into a statement about one aleph1-family of finite-valued reals and all x. Escaping {d_xi o x} for a fixed x is the original problem in new coordinates. Neither BC nor cov(M) = aleph1 visibly constrains the decoders.
- *What would finish it.* A proof that the decoders of a Q-set under BC can be chosen "sparse", with |{d_xi(n)(s) : s}| small relative to 2^n, so that a counting escape exists. I see no way to get sparseness from BC.

### Approach R28: does a Q-set with b > aleph1 force a step without (H)? (refuting side, 03:52:22 on)

The idea is to refute Al in 6B Q by showing that every model of the hypotheses must add thin escapes, by analysing how a Q-set and dominating reals can arise.
- (a) In the JS model there is a Q-set, nu = aleph1 (D3) and b = aleph1. So Q-sets do not need thin escapes.
- (b) In the Laver model nu = aleph1 and b = aleph2 (SH, 2.12), but there is no uncountable Q-set (Miller, read). So dominating reals do not need thin escapes either.
- (c) What needs testing is the combination. Miller's argument for the Laver model shows that a Q-set X of size aleph1 has to be "coded" at stages of cofinality omega1 in a way that Laver reals destroy, by the Laver property and the ground reals' approximation. The Laver property is exactly what our realisation (C13 (c)) wants for cov(M) = aleph1 and BC.
  - So Plan JL must code X with codes that survive later Laver reals. JS's tower codes are designed for this kind of survival (they are almost-containment towers, not single reals).
  - Miller's obstruction would apply if every Q-set code were a single real read by a Laver-type name. I could not check whether his argument uses that form. The note is a web note without a theorem number for this step, read in round 9.
- *Failure point.* Miller's no-Q-set argument for the Laver model is the only known obstruction. Whether it extends to a mixed iteration with tower codings is the dual of gap (1). Neither side is settled.

### Approach C, fourteenth continuation (realising side, 03:52:22 on, short)

- The Laver property of one P(A,X) step (C13 (c)) would follow if P(A,X) were sigma-centred with centres decided by finite information. Sigma-centred posets add Cohen reals only if ... (no: sigma-centred posets need not have the Laver property; Hechler forcing is sigma-centred and adds Cohen reals). So sigma-centredness does not help.
- JS's Sacks property proof for P(A,X) (from their statements, D3) is the only route. Over a model with Laver reals the same fusion applies, because the Sacks property of a single step is about names over the current model, whatever that model is. GUESS (not checked against their proof): C13 (c) then holds, leaving gap (1) and (H) of P(A,X).

### Approach R29: contrapositive of T\* with the non-strong-measure-zero witness (refuting side, 03:52:50 on)

- *Form.* Assume nu = aleph1 (hitting thin family H = {theta_xi}), b > aleph1 and BC. Show that there is no Q-set of size aleph1. The Laver model is the test case: all three hold there, and there is no Q-set (Miller).
- *Attempt.* Let X be a Q-set of size aleph1. By BC, X is not strong measure zero; fix the witness levels D (R26).
  - (i) For each xi pick x_xi in X with A(theta_xi, x_xi) cap D finite.
  - (ii) By R26, for every x the family {A(theta_xi, x) cap D} is omega-hitting on D.
  - Now take the subset Z = {x_xi : xi < omega1} of X and use the Q-set property: Z is relatively G_delta.
  - I tried to derive a contradiction by choosing D' inside D that meets every A(theta_xi, x) finitely for x in Z. By (ii) such a D' does not exist for a single x, so the contradiction must come from x outside Z. But the relative G_delta code of Z does not mention the theta_xi.
- *Failure point.* (i) gives one escaping point per thin set, and (ii) gives hitting at every point. They do not conflict: hitting at x can come from xi other than the one chosen at x.
  - A conflict needs a point escaping aleph1 thin sets at once, which is non-SMZ along D "for aleph1 thin sets simultaneously". Under b > aleph1 this would follow if X were not the union of aleph1 sets covered along D.
  - Every set of size aleph1 is such a union (of singletons), so the Q-set property must be used to forbid singleton-type decompositions. I do not see how.
- *Total on T\* with correct hypotheses* (R25-R29): about 4 minutes. This is not enough to call it anything.

### Approach R30: T\* against every model I know with its hypotheses (refuting side, 03:53:13 on)

The hypotheses of T\* are a Q-set of size aleph1, b > aleph1, and cov(M) = aleph1 or BC. The models I know:
- Laver, Mathias and mixed iterations of Sacks, superperfect, Mathias and Silver forcing: no uncountable Q-set (Miller's web note, read in round 9). T\* holds vacuously.
- Cell 5 avoiding models: cov(M) > aleph1, and BC fails by the GUESS of R24 (ii). These are outside the cov(M) form of T\*.
- JS model: b = aleph1, outside.
- Library 6B Q models (`realised_qSet_measured`, with and without Souslin trees): the hypotheses hold and nu > aleph1 (R19). T\* holds there.
- Banakh-Machura-Zdomskyy and Brendle Q-set models: from the statements only, these have b = aleph1 or cov(M) > aleph1, as far as I recorded in round 9. That record was itself only partly checked (correction (iv) of R24).

*Conclusion.* T\* has exactly one family of test models, and it agrees there. Since that family's nu > aleph1 is built in by the coding (2.13), the agreement is no evidence for T\*. Whether a different coding (Plan JL) can give nu = aleph1 is exactly the realising side. The two sides are now one question, and neither is settled.

### Approach R31: escapes assembled from a cov(M) family (refuting side, 03:53:30 on)

- *Set-up.* By cov(M) = aleph1 (Bartoszynski's form, R25) there are reals g_eta, eta < omega1, in prod 2^n, such that every real in prod 2^n is eventually different from some g_eta.
  - The bounded form holds as well: compose with a bijection of each level, and note that eventual difference in omega^omega restricts to prod 2^n after coding values mod 2^n.
  - This bounded form is a GUESS. The coding loses eventual difference when two values agree mod 2^n, so it would need checking. BJ's bounded version (PUBLISHED, not re-read) may need larger bounds.
- *Attempt.* For a thin set t_xi (as a total function) let E_xi = {eta : g_eta is eventually different from t_xi}. Each E_xi is non-empty.
  - Glue a single escape g from countably many g_eta_k: put g = g_eta_k on the k-th block of levels, with the blocks chosen beyond the thresholds. Since aleph1 < b, one block sequence can be fixed beyond all aleph1 thresholds modulo finite.
  - Then g escapes t_xi (on all levels from some point) if almost all eta_k lie in E_xi.
  - So T\* would follow if some countable sequence (eta_k) were almost contained in every E_xi, i.e. if the sets E_xi had a common pseudo-intersection in omega1.
- *Failure point.* cov(M) = aleph1 gives E_xi non-empty and nothing more. A pseudo-intersection needs the E_xi to form a filter-like family, which is the dual (non-type) property. The cov/non duality is the same wall as R25.
  - With BC instead of cov(M) I have no analogue of the g_eta.
- *R31 ends the attempts of this kind.* Every attempt that uses the correct hypotheses (R25-R31) stops at the passage from "an escape for each thin set" to "one escape for all".

### Approach R32: decoding both families at once (refuting side, 03:53:52 on)

- [Withdrawn: this uses Lemma R27, which is wrong.] *Attempt.* Combine R27 and R31 by decoding the hitting family and the cov(M) family with the same decoders: t_xi = d_xi o x and g_eta = d_eta o x' for reals x and x'. The targets g_eta are arbitrary, so choose them to help. For example, take g_xi to be t_xi with every value changed. Then xi lies in E_xi.
  - But a pseudo-intersection of the E_xi still has to be found, and with this choice it is again a single g eventually different from all t_xi: the original problem. Every choice of targets that makes the E_xi large uses the escape that is to be proved.
- *Heuristic* (GUESS, not a theorem). Universality of decoding (Miller 3.1) is invariant under every permutation of the aleph1 coordinates and every change of targets. So it gives no information about a fixed aleph1-family beyond "it is coded by one real through fixed continuous decoders". Coding by one real through an arbitrary map holds whenever 2^aleph1 = c, as in the Laver model, where hitting thin families exist. The continuity of the decoders is the only difference, and none of R19-R31 uses it beyond the finite-valuedness of R27.
  - So a proof of T\* must use more than universality: the specific form of Q-set codes under cov(M) = aleph1 or BC, as in Miller's no-Q-set argument for the Laver model.
  - The nearest real candidate for a proof of T\* is therefore a generalisation of Miller's argument from the Laver model to all models with a hitting thin family and b > aleph1. That would refute "Q-set + HS". I have not attempted it, because I have not read Miller's argument in enough detail (round 9 read the web note's statements).
- *Failure point.* The same as R28 (c): the content of Miller's argument.

## Round 9b log

All times come from `date`, except the boundary at 03:41:30 (estimated: R19 and C9 were worked out between the `date` calls at 03:39:38 and 03:43:21). The boundaries 03:44:50 and 03:52:36 are also estimated; each splits a combined entry.

| side | interval | seconds | approach |
|---|---|---|---|
| refute | 03:39:38-03:41:30 | 112 | R19 |
| realise | 03:41:30-03:43:21 | 111 | C9 |
| refute | 03:43:44-03:44:31 | 47 | R20 |
| refute | 03:44:31-03:44:50 | 19 | R21 |
| realise | 03:44:50-03:45:08 | 18 | C10 |
| realise | 03:45:15-03:46:29 | 74 | C11 |
| refute | 03:46:29-03:47:05 | 36 | R22 |
| realise | 03:47:06-03:48:43 | 97 | C12 |
| refute | 03:48:43-03:49:21 | 38 | R23 |
| refute | 03:49:21-03:50:09 | 48 | R24, R25 |
| refute | 03:50:09-03:50:40 | 31 | R26 |
| realise | 03:50:40-03:51:31 | 51 | C13 |
| refute | 03:51:31-03:52:22 | 51 | R27 |
| refute | 03:52:22-03:52:36 | 14 | R28 |
| realise | 03:52:36-03:52:50 | 14 | C14 |
| refute | 03:52:50-03:53:52 | 62 | R29, R30, R31 |
| refute | 03:53:52-03:54:22 | 30 | R32 |

This round: refuting 488 s (8.1 min), realising 365 s (6.1 min). With the earlier totals (refuting 1306 s, realising 1447 s), refuting is at 1794 s (29.9 min) and realising at 1812 s (30.2 min).

## Status after round 9b

- Target T is **false** (R24), contradicted by our own cell 5 Q rows. My earlier claims that T was consistent with all known models were errors.
- The corrected target is T\*: a Q-set of size aleph1, b > aleph1, and cov(M) = aleph1 or BC, imply nu > aleph1. Its only test models (the library's 6B Q) agree, by construction (R30).
- Proved this round:
  - Lemma R20: cov(N) = aleph1 in both library 6B Q models.
  - ~~Lemma R27: the uniform finite-valued decoders.~~ Wrong; see the correction at the head of this file.
  - The refutation of "Q-set + b > aleph1 => cov(M) > aleph1", by the library models.
  - The reformulation of nu as non_b (R23).
- Refuting fails at: one escape for all thin sets, given an escape for each (R25-R31). The remaining lead is a generalisation of Miller's no-Q-set argument for the Laver model (R28, R32).
- [Plan JL is refuted for 6B, see the head of this file.] Realising (Plan JL) fails at: gap (1) in its final form (C12: the errors along the path bounded by a Laver real), the Laver property of P(A,X) (C13 (c), GUESS that JS's fusion gives it, C14), and (H) of P(A,X) (C13 (e)). Gap (2) reduces to gap (1) (C10, GUESS).
- Al in 6B Q stays unsettled. With 29.9 and 30.2 recorded minutes, the time condition is met on the realising side and short by 6 seconds on the refuting side. I call nothing open: the attempts with the correct hypotheses (R25-R32) make up only about 5 minutes of the refuting total.


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
