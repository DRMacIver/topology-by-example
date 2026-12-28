# Report on property-I-2.md

I did not write the manuscript. I reconstructed each step and compared section 3 with Dow, *An Efimov space with character less than s*
(arXiv 2012.02758, sections 1-5 read, Lemmas 12-15, 18-23, 30 and Theorems 22, 24, 31 with proofs). Nothing here is checked in Lean.

## 1. Verdicts

| Item | Verdict |
|---|---|
| 4.3, last paragraph: "split sets that map onto 2^{omega1} are unavoidable" | **GAP** (the statement on G_delta sets is right, the conclusion does not follow; section 5) |
| 4.4, last sentence: a tower of T-algebras "has exactly such points" | **CORRECT AFTER REPAIR** (proof missing; supplied in a more general form, section 5) |
| 4.2, remark "finite products give no trouble" | **CORRECT AFTER REPAIR** (absence of beta N in a finite product needs a theorem; section 5) |
| A8, "uniform splitting would contradict Lemma Pi"; A6, first countable base in place of omega | **GAP** (not argued; the second is marked GUESS there) |
| A9 | **CORRECT** as two facts; the conclusion drawn from them is only heuristic (section 5) |
| Lemma O of property-I.md | **FALSE**, and the counterexample is **CORRECT** |
| Lemmas 1-9 | **CORRECT** (small points to write out in section 2) |
| **Theorem A** | **CORRECT** |
| Remark t = aleph1 | **CORRECT** |
| 4.1, 4.2 (statement and consequence of Lemma Pi), 4.3 criterion, weakened criterion in A6, 4.4 | **CORRECT** |
| A2, A4, A7 (exchange step, fibres), A10 | **CORRECT** |
| property-I.md Theorem 1, and the values derived from it | not re-refereed; the library now has `OpenProblems/Resolved/EfimovSplitting/FreeTower.lean` |

Further results of this check (PROVED HERE, need an independent reader): Lemma 9' (section 3) gives not I with an uncountable Q-set;
the plain and power rows with a Souslin tree follow from Theorem A and the collapse. So not I holds in three rows of cell 1 (section 6).

## 2. Theorem A, step by step

**The space.** n_sigma(x) exists: if x does not extend sigma and the free bits agree, take the least eta where the special bits differ or x ends. x cannot
end at eta < |sigma|, since then x|eta = sigma|eta is in Gamma. Points extending sigma are in no w^sigma_eta. On the cell "n is least with x in w_{e(n)}" the set b_sigma
is constant, and the cell is a Boolean combination of earlier sets. This gives the ultrafilter argument for compactness, and Hausdorffness, truncation and locality (c).
*(d)*: by (b) and (c) only countably many nodes and coordinates matter. "There is a point (s,r) of the countable truncated system and a membership function satisfying the
recursion which violates the inclusion" is Sigma^1_1 in a code. Correct. For a long x the sets w_gamma cover X minus {x}, so finite intersections of
their complements have intersection {x} and form a base there: character <= aleph1.

**Lemma 2.** Finite traces D cap a_gamma of a countable D take one value E on a stationary S; cov(F,S) puts D in w_F u E, a set with finitely many points of D. Correct.

**Lemma 3.** Needs all pairs (s,r) to be points, which holds in the last model. Membership in V_n depends on the bits below delta, and changing r(eta), eta >= delta, leaves V_n.
So the clopen set {y : r_y(eta) = r_x(eta)} contains no V_n, for any countable family. *Every* point has uncountable pi-character. Correct; Shapirovskii is not used.

**Lemma 4.** G_gamma cap gamma = G on a stationary set, the rest of G_gamma lies in S minus gamma. Correct. (Shorter than Dow's Lemma 14.)

**Lemma 5 (limit stages).** The reals used are: S1 is stationary because p0 forces S. inside S1; Delta-system on a stationary set by pressing down on an enumeration
of the union of supports; some condition forces S4 stationary (else a ground club C misses S4, and p_xi|mu for xi in C cap S1 refutes this); S4 minus gamma, for gamma beyond the finitely many xi
whose tail support meets supp q, still satisfies cov with the *same* F by Lemma 4. This last point is where Lemma 4 is needed. The finitely many p_xi, xi in S', and q restricted to mu are in G_mu and their tails have
disjoint supports, so they amalgamate. The cofinality of lambda plays no role. Correct. When x appears only at stage alpha', the lemma is applied over V[G_{alpha'}].

**Sigma-centred.** Fn(omega,2) is countable. In L(D) finitely many trees with the same stem intersect in a tree with this stem, since D is a filter; there are countably many stems. The initial segments P_alpha, alpha < omega2, are
sigma-centred because CH holds in the ground model and alpha < (2^{aleph0})^+; the same holds for tails over V[G_{alpha'}] (CH there). P_{omega2} itself need not be, and the proof does not use it: for alpha = omega2 a long point is in an
earlier model by ccc. Correct.

**Lemma 6.** Correct: decisions made by members of one centred piece cohere.

**Lemma 7 (in place of Dow's Lemma 30).** Checked in detail.
* alpha(gamma) is strictly increasing because x|gamma enters only when all its proper restrictions are already in Gamma_eps. Both sup_{gamma<delta} alpha(gamma) and mu_delta are continuous and cofinal, so they agree on a club, which contains a ground club by ccc.
* For delta in C, x|delta is not in Gamma_{mu_delta}, all its proper restrictions are, and x|delta is in V[G_{mu_delta}]. There is no member of E in [mu_delta, eps_delta), so Gamma_{eps_delta} = Gamma_{mu_delta} and x|delta enters at eps_delta. The index eps_delta is computed in V.
* supp(p_delta) cap mu_delta is a finite subset of mu_delta = sup_{i<delta} mu_i, so it is inside some mu_i, i < delta; pressing down gives zeta. e_delta[dom psi] is a finite subset of delta; pressing down gives F.
* q and p_delta are amalgamated: common extension on zeta in G_zeta, q on [zeta, mu_delta), p_delta from mu_delta on. Then the coordinate eps_delta is lengthened by the values 1-i on n <= N outside dom psi. The condition still forces delta in S. and s_x(delta) = i.
* For y in w_beta minus w_F the first n with y in w_{e(n)} is <= N and not in dom psi, so y is on the side 1-i of b_{x|delta}, which is a_delta.
So one gamma in S. covers w_beta modulo w_F. No hypothesis on earlier ScP is used. Correct.

**Lemma 8 (in place of Dow's Lemmas 21, 23 and Theorem 24).** Checked in detail. Points to write out in a final version:
* restrict to infinite delta with e_delta defined on omega, and to the club where W_j cap delta is a P_delta-name; "W_j nonempty" is forced only by p, so replace W_j below conditions incompatible with p by a nonempty set;
* p is first strengthened to decide x, which is in V' by Lemma 6. The y_j need not be long, nor in V';
* "delta-th factor" adds first d and then t, so it is Cohen; "u_0 and u_1 are both infinite" is decided before t. With delta > dom p, a condition forcing it can be extended by t = 1-i, i = x's special bit at delta, which is in V'. Then D_delta is inside {j : y_j in a_delta}, against x = D-lim y_j. This is the step that cannot be replaced by guessing: diamond
  guesses x|delta, not the next bit (x could be chosen to disagree with every guess), so a coin which is generic over the names is needed.
* If u_{1-i} is finite, some (t,H), m force it, and adding any other j > max(t),m of the intersection of D_xi, xi in H, to t is legitimate. So the conclusion holds for *all* such j. H is a finite subset of delta: pressing down in V'[c], where A is still stationary, gives constant H and m. Then ScP_x covers {y_j : j in Q}, with Q in D, by finitely many w_gamma.
* D is an ultrafilter: every subset of omega has a name Y_delta which is a P_delta-name, and D_delta decides it. D_delta is almost contained in every earlier D_xi.
The hypothesis ScP(Gamma) in V'[c] is supplied by the induction, not circularly: it concerns Gamma_{theta_nu+1} at the limit stage theta_nu + omega1, before L(D) is chosen. Correct.

**Lemma 9.** S_{t0} is stationary for some t0 in T, since S. is forced into the countable union of the S_t. H contains t0. If H were closed under D-many successors, the tree T' would force cov(F,S.): for each beta and each extension with stem t in H,
finitely many trees with stem t can be intersected. So, D being an ultrafilter, J is in D for some t in H. The limit z differs from x by Lemma 8, is outside w_F, and lies in some a_gamma, gamma in S_t. A tree with stem t forcing gamma in S. has D-many
j above t, and its part above t^j has stem t^j. So y_j in a_gamma and gamma in S_{t^j} for D-many j in J, against the choice of y_j. Correct.

**The induction.** Successors: Gamma_{alpha+1} has no more long points than Gamma_alpha, and Lemma 6 excludes new ones. Limits: either x is long for an earlier Gamma_{alpha'} (Lemmas 6 and 5) or cf(alpha) = omega1 and E is cofinal in alpha (Lemma 7). At theta_nu + omega1 the first case applies. At cofinality omega only the
first case can occur, because alpha(gamma) is a strictly increasing omega1-sequence. At omega2 the same (cofinality omega2). So no sequence converges to a long point *at any stage*. (Before the end X_Gamma has short points, where sequences may converge; the claim is only about long points.) In the last model all points are long.
Diamond persists: P_alpha is ccc with a dense set of size aleph1. Correct.

**Cardinals.** A family of aleph1 reals is in some V[G_alpha]. A later L(D) real f satisfies f(n) in A for almost all n for each A in D, so range(f) is not split; it dominates; a later Cohen real avoids aleph1 meagre sets. c = aleph2 by CH, ccc and size aleph2. **s = c holds together with ScP**: the
two requirements on D (ultrafilter, and no sequence of points D-converging to a long point) are met by the same D, and s > aleph1 only forbids infinite closed subspaces of weight aleph1. The space has weight c and character aleph1. No conflict.

**beta N.** It has a point of character c > aleph1, and character is monotone in subspaces. **t = aleph1**: a compact space without convergent sequences has a point in the closure of a countable set not containing it, of character aleph1; so p = aleph1, hence t = aleph1. Correct.
2^{aleph1} is that of the ground model when it is >= aleph2. Correct.

### Comparison with Dow
| Dow | Manuscript |
|---|---|
| T-algebra on 2^{<omega1}; permutation poset; Lemma 30 | nodes carry free bits as well; one Cohen g per stage; Lemma 7 is the same argument |
| ScP, Lemmas 13-15 | same, S ranges over special indices, covered sets include f_gamma |
| Lemma 21: name reduced to a system (S_t, F_t, beta_t); Lemma 23 and Koppelberg: the space becomes sequentially compact in a Cohen extension, so the points indexed by beta_t converge along D | not needed: Lemma 9 takes one t and the D-limit z |
| Theorem 24: diamond guesses points of the space through ordinals beta_t | Lemma 8: diamond guesses the sets W_j of indices |
Dow's points are coded by ordinals below omega1 relative to x, which fails with free coordinates (2^{aleph1} many points at the same level). The new argument avoids this. With no free bits it also gives a shorter proof of Dow's Theorem 31.
The parts taken from Dow (Lemmas 5, 7) agree with his proofs.

## 3. A more general Lemma 9, and Q-sets (new here)

**Lemma 9'.** Let 𝓕 be a filter on omega containing the cofinite sets, x long and ScP_x true. Suppose that for every 𝓕-positive J and points y_j != x (j in J) there is an ultrafilter U containing 𝓕 and J with U-lim y_j != x. Then L(𝓕) forces ScP_x.
*Proof.* As Lemma 9. If no T' exists, there is t in H such that {j : t^j in T and not cov(F,S_{t^j})} is not in the dual ideal; call it J. Choose y_j as before and U for them. z = U-lim y_j is in some a_gamma, gamma in S_t. {j : y_j in a_gamma} is in U,
and {j : gamma in S_{t^j}} is in 𝓕, so in U. Contradiction. QED

**Corollary.** If every 𝓕-positive set contains an infinite D almost contained in every member of 𝓕, then L(𝓕) forces ScP_x.
*Proof.* Take such D inside J. By Lemma 2 (y_j), j in D, does not converge to x (if infinitely many y_j are equal, or if they are distinct). So some neighbourhood of x misses y_j for all j in an infinite D' in D. Any nonprincipal U containing D' contains 𝓕, and U-lim y_j != x. QED

This applies to Hechler forcing in tree form (𝓕 cofinite) and to the *avoiding posets* of `Forcing/HechlerQSet/Poset.lean`: there b_xi (xi in A) are given and c is small if every infinite subset of c meets some b_xi in an infinite set. If c is not small it has an infinite subset D with D cap b_xi finite for all xi in A.
Then D cap c' is finite for each small c'. So the hypothesis of the Corollary holds, for **every** index set A.

**Theorem A_Q.** Over diamond and 2^{aleph1} = aleph2 there is an iteration as in Theorem A in which, in addition, a fixed set of aleph1 reals becomes a Q-set.
*Proof.* Use blocks of length omega1 + 2: after L(D_nu) force with the avoiding poset for the subset A_nu of omega1 given by a bookkeeping of all subsets of omega1 in all V[G_alpha] (aleph2 many). The b_xi are the almost disjoint codes of the aleph1 reals. The poset is sigma-centred of size aleph1 under CH, so Lemmas 5-8 are
unaffected, and the successor step is the Corollary. The generic range is almost disjoint from b_xi exactly for xi in A_nu, so the reals with index in A_nu form a relative F_sigma set. QED

**Souslin tree at the end.** Let S be a Souslin tree of V, b generic for S over V[G]. Theorem A's conclusion remains true in V[G][b] if the coin in Lemma 8 also picks a node: diamond guesses S x P_delta-names of x and W_j; for club many delta each of the countably many nodes s in S_delta decides x|delta and reduces W_j cap delta to P_delta-names;
the delta-th Cohen factor first picks s, then continues as before for the pair (x|delta, W_j cap delta) given by s. A condition below p can pick the node on b. The statement obtained by genericity ("all j > m in the intersection over H have k_j = i") does not mention the choice, so pressing down works in V'[b][c]. Lemmas 4, 5, 6, 7 and 9 are applied over V[b],
where the iteration is still a finite-support iteration of the same sigma-centred posets, since S adds no countable sequences over V[G_alpha]. The next bit x(delta) is decided by extending in S only. This is a second way to remove Q-sets; it is not needed below.
*The step where the node is changed.* Let (u,p) force D-lim y_j = x, delta > dom p a correct guess, and suppose that some (u',p') <= (u,p), u' of height above delta, forces that u_0 and u_1, computed for the node s = u'|delta, are both infinite. The condition p' may already have picked another node. The statement depends only on the generic below delta, on d and on s, and not on the pick; so the pick in p' can be changed to s, and the result is still below p, as delta is not in dom p.
Extend u' to decide i = s_x(delta) and let the coin be 1-i. Then D_delta is inside {j : y_j in a_delta}, a contradiction. So for the node of b at level delta one of u_0, u_1 is finite. It is u_{1-i}: if u_i were finite, D_delta, being inside d, would be almost contained in {j : k_j = 1-i} for every pick. The rest is as in Lemma 8, with the pressing down in V'[b][c].
*What it gives.* X_Gamma computed in V[G][b] refutes I there. There is no uncountable Q-set in V[G][b] (LEAN: `souslinTree_not_existsQSetIn`), so over the model of Theorem A_Q one arrives in the plain row, and over a ground with 2^{aleph1} = aleph3 one stays in the power row. If S x S' is ccc for a second Souslin tree S' of V, which diamond allows, S' remains Souslin. So no row is obtained beyond the three of section 6.

## 4. Lemma O
The regular open O is not clopen, so it has a boundary point x. A' = cl int(complement of O) is the complement of O, because O is regular open. So A u A' is everything, g is onto, and x is in both. Each copy of O, O' is dense in its half, g is injective over O u O', so g is irreducible. x is not isolated in A or in A', so F minus {x} is the union of two disjoint open
sets with x in the closure of both. The counterexample is correct and Lemma O is false. Its use in property-I.md, as the guess that chains of simple extensions cannot work, loses its support; this does not produce such a chain.

## 5. Section 4 and the attempts
* **4.1** Correct. The converse needs no Shapirovskii: for an irreducible h : K -> 2^{omega1} and a countable local pi-base (V_n) at x, the sets int h(V_n) form one at h(x), which is impossible. So every point of St(B) already has uncountable pi-character. It is a reduction for zero-dimensional spaces only, as stated.
* **4.2** Correct. cf(c) is uncountable by König, so cf(c) != omega1 means cf(c) > omega1 and one stage has c of the independent sets. A closed subspace with c independent clopen sets maps onto 2^c, which contains beta N, and a lifted copy of N has closure beta N. The consequence of Lemma Pi is correct; at a limit eps the bonding maps to all earlier stages are onto and commute.
  *Repair of the remark:* that a finite product of spaces without beta N has no beta N is the theorem that beta N is prime (Malykhin, 1979; PUBLISHED, not read, from memory). It should be cited. Lemma Pi's statement and use do not depend on it.
* **4.3** Correct. One reading is enough: Z_beta cap (preimage of Z_alpha) lies on one side e of b_alpha, for alpha < beta of one colour. By Ramsey e is constant on an infinite set; the parts of Z_alpha on side 1-e are then pairwise disjoint of measure >= delta. For the other alpha, b_alpha minus V is in B_alpha because b_alpha is locally decided off Z_alpha.
  The A6 version is also correct: if b_beta has constant value v on Z_alpha, the part of Z_beta with b_beta = 1-v misses all earlier Z_alpha.
  *GAP in the last paragraph.* "In a counterexample every closed G_delta set maps, on a closed subset, onto 2^{omega1}" is right. But a split set Z_alpha is not shown to contain a nonempty closed G_delta set, so "allowing large Z_alpha is unavoidable" is not proved. Either delete it or say that it is so for G_delta split sets, as in Theorem A.
* **4.4** Correct (n_m < ... < n_1 makes n_i the least n with y_n <= zeta_i). *Repair and generalisation:* let T be a zero-dimensional compactum with a point p of character kappa. Choose recursively clopen w_zeta not containing p (zeta < kappa), w_zeta not covered by finitely many earlier ones; this is possible, since fewer than kappa sets do not
  give a base at p. Put phi_zeta(y) = least n with y_n in w_zeta. For zeta_1 < ... < zeta_m choose z_j in w_{zeta_j} minus the earlier w_{zeta_i}, n_m < ... < n_1, y_{n_j} = z_j and y_n = p otherwise. Then phi_{zeta_i}(y) = n_i. So free killing over T^omega gives kappa independent sets for *every* T with a point of character kappa,
  in particular beta N if the character is c. This includes the Dow-Shelah spaces and every Efimov space under MA (it has a point of character c by section 5 of the manuscript).
* **A4, A7** Correct. In the fibre over a fixed r a node whose free part disagrees with r gives a set decided by finitely many earlier ones, and a node compatible with r has a one-point boundary. So the fibres are minimally generated.
* **A9** Both facts are correct. The tree condition is not used. For *clopen* sets the first fact holds at every limit beta in which C is cofinal, because a clopen set lives at an earlier stage; cofinality omega1 is needed only for G_delta sets. In the second fact add that a clopen set splitting a sequence is a Boolean combination of generators, one of which splits it,
  and that B_0 (fewer than c sets) treats only boundedly many beta. *What it does not show:* the criterion 4.3 restricts the split set Z_beta only, not the neighbourhoods U_k of the points z^k_beta. So the obstruction concerns the plan "U_k inside the earlier sides". It is not evidence that a colouring as in 4.3 fails, nor that Lemma Pi fails.
* **A10** Correct. A new long point z = U-lim y_j exists whenever all ground nodes are treated, and the Mathias real is almost contained in {j : y_j not in w_gamma} for every gamma. So that space does acquire a convergent sequence.
* **Section 5** Correct for points in the closure of a countable set not containing them: these have character >= p. "Under MA the points must have character c" should say this. The sentence about nodes being G_delta describes the construction only.

## 6. Rows

**Cell.** s, b, cov(M) > aleph1, hence d and non(M) > aleph1, and t = aleph1, not CH, not MA(aleph1). This is **cell 1**, category "D false, Hu true, R true, M true". Souslin trees of the ground model survive a finite-support iteration of sigma-centred posets, and diamond gives one. So **Souslin's hypothesis fails**: only the three T rows of cell 1 are possible for the iteration of 3.4.

| Row of cell 1 | not I | reason |
|---|---|---|
| power, tree (library: `realised_all_large_power`) | **yes** | ground with diamond and 2^{aleph1} = aleph3; then 2^{aleph1} > c and there is no uncountable Q-set |
| plain, tree (`realised_all_large`) | **yes** | the last model, then collapse 2^{aleph1} to aleph2 by conditions of size aleph1 (below) |
| Q-set, tree (`realised_tower_qset_tree`) | **yes** | Theorem A_Q (section 3) |
| power, no tree; plain, no tree; Q-set, no tree | not settled | below |

*Plain row.* The collapse is <aleph2-closed, so it adds no reals and no subsets of omega1. Points, clubs, Gamma, ScP, compactness, characters, the five cardinals, the Souslin tree and the failure of being a Q-set (no new subset and no new code) are unchanged, and 2^{aleph1} = aleph2 = c. The library does this in `Forcing/PowerCollapse/Realised.lean`.
By the product lemma this is also the iteration of 3.4 over the collapsed ground, which satisfies diamond and 2^{aleph1} = aleph2.
*Q-sets in Theorem A as stated.* With 2^{aleph1} > c there are none. With 2^{aleph1} = aleph2 the description alone does not decide them: a suitable ground gives none, and adding the avoiding posets gives one. The usual argument with definable iterands does not apply, as L(D) depends on D.

**Other rows with s > aleph1 = t.** What each needs:
* *Cell 1 without Souslin trees.* Forcing with a Souslin tree T adds long points of Gamma_alpha (Lemma 6 fails). If T is in V[G_zeta] and the branch enters Gamma at stages cofinal above zeta, Lemma 7 over V[G_zeta][branch] gives ScP there. Missing: ScP at the branch when T only appears at the limit of the stages where its nodes enter.
  The posets specialising T have all finite powers ccc, so they add no long points; missing for them: preservation of ScP_x. Next step: prove the second by a Delta-system argument as in Lemma 5.
* *Cell 3 (b = aleph1).* L(D) adds a dominating real, so use the pairs (s,A), A in D, with D as in the Canjar iteration of the library. The proof of Lemma 9 carries over if no family (y_s : s finite) converges to x along the sets [A]^{<omega}, A in D, restricted to a positive set of stems. Missing: one D with this property and the Canjar property.
* *Cells 2, 2B, 4 (cov(M) = aleph1).* Finite supports add Cohen reals, and Lemmas 7 and 8 use them. A countable-support version needs replacements for both; for Mathias forcing A10 shows that the direct one fails.
* *Rows with t > aleph1.* Impossible with this space, or any with points of character aleph1.
For cells 5-12 and not CH, s = aleph1 < c gives not I already (Lean).

## 7. Order of lemmas for Lean

Separate the topology from the forcing by one combinatorial statement.
1. **Space (ZFC, no forcing).** Data g : nodes of length < omega1 -> (N -> Bool), all nodes. Membership in b_sigma by well-founded recursion on |sigma|; locality; compactness by ultrafilters; Hausdorff; base at x; Lemma 2; Lemma 3. Define ScP_x with cov(F,S) in the finite form "for each beta some finite S'".
   Statement K: *there is g such that ScP_x holds for all x*. Prove **K and not CH imply not I** (`PearlC52CompactContainsBetaNatOrPiCharOrConvSeq`). Models: `EfimovSplittingTower.lean` (threads, bits), `EfimovSplitting/FreeTower.lean` (flipping a free bit; character bound against beta N).
   Also K implies t = aleph1. This part is independent and gives a new hypothesis for the working list.
2. **Partial systems.** Nodes Gamma in a transitive model, truncation, and the inclusion w_beta inside w_F u a_{S'} as a statement about countable data; its absoluteness. Best avoid Sigma^1_1 absoluteness: state it as the existence of a finite certificate (a finite subcover with a finite propositional derivation from the defining cells), which is upward absolute, and get the converse from compactness inside the model.
3. **Lemma 4**, with pressing down inside the model (`Forcing/ShortIteration/Guess.lean` and `Forcing/SouslinPair/` already use diamond and clubs internally).
4. **Lemma 6** for one sigma-centred poset, next to the preservation of Souslin trees (`fsIter_sigmaCentred_preserves_binarySouslinTree`). For stages use induction on the length instead of sigma-centredness of the iteration: successor by Lemma 6; at limits a new branch would be in an earlier model (cofinality omega: one stage decides uncountably many restrictions;
   cofinality omega1: Delta-system). This avoids the theorem on iterations of length up to c.
5. **Lemma 5** for `fsIterPoset` (`Forcing/Iteration/FiniteSupport.lean`: restriction, amalgamation, Delta-system). Compare the limit step in `Forcing/TowerQSet/Narrow.lean`.
6. **Lemma 9'** for the Laver-Prikry poset of a filter (`Forcing/TowerQSet/Poset.lean`). The sets S_t are the analogue of F(t) in `TowerQSet/Step.lean`. Then the Corollary for the avoiding posets (`Forcing/HechlerQSet/Poset.lean`), which also covers Hechler forcing.
7. **Lemma 8**: diamond in the stage model, names for the W_j, construction of the tower D_delta. Compare `exists_good` in `TowerQSet/Ultrafilter.lean`, where CH suffices. Here diamond at stages (preservation by ccc posets of size aleph1) is needed.
8. **Bookkeeping**: extend `exists_tower_book` by blocks of omega1 Cohen stages before each Laver-Prikry stage, and by the recursion Gamma_alpha. The library's iterands are given by first-order properties of the stage model. The property "copy of L(D) with D as in Lemma 9' for Gamma_alpha" needs Gamma_alpha as a parameter, so Gamma should be definable from the generic at stage alpha.
9. **Lemma 7** at stages of cofinality omega1; then the induction; then K in the final model.
10. **Cardinals and rows**: s from `TowerQSet/Splitting.lean`, b and cov(M) as in `TowerQSet/Model.lean`, tree from the sigma-centred preservation, Q-set from `HechlerQSet/Separate.lean`, the power row from `LargePower/Ground.lean` (its docstring claims only CH, a Souslin tree and 2^{aleph1} > aleph2; diamond must be added), the plain row from `PowerCollapse/Realised.lean`
    (it needs the added clause that K persists).
The model `Tower.exists_ctm_qset` has nearly the iteration of Theorem A_Q. What is new is the choice of D (step 7), the system Gamma (steps 2, 8, 9) and the invariant ScP in place of "narrow".

## 8. Proposed entries once a second reader has confirmed sections 3 and 6
Rules: `K => ~I` (with not CH), `K => t = aleph1`. Variants (paper): cell 1 with ~I in the rows power/tree, plain/tree, Q-set/tree. Models 4, 6, 6b, 7a, 7b, 8, 12 get no value from Theorem A.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
