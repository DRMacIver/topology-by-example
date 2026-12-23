# Referee report on axioms-7.md, section 1 (Theorem H): not Tr in cell 5, power T and plain T

Subject: `axioms-7.md` section 1 and the entries `axioms7-cell5-power-tree-not-tr`, `axioms7-cell5-plain-tree-not-tr`. Sections 2 to 4 of that file are not refereed.
Labels: PROVED HERE (in this report), LEAN (statement read, nothing rebuilt), PUBLISHED (read / not read). r <= q means that r is stronger.
Used as confirmed: `axioms-6.md` 4.1, 4.2 in the form of `axioms-check-11.md` 2.0 to 2.2 (the set D_alpha, Lemma M). The definition of Q(S) was read again in the source (Shelah-Steprans, arXiv math/0011166, Definition 2.1).

## 0. Errors first

1. **~O1 is claimed in both entries and nowhere proved.** In the rows of `axioms-6.md` it came from b = aleph1 (rule O1 => Hu). In cell 5 Hu holds, so that rule says nothing, and ~OC does not give ~O1.
   The value is right. *Repair:* the whole iteration is Knaster (2.6), so a ground injection witnessing MF is kept, and MF => ~O1.
2. **(a), limit stages.** "The iterand is the same, so G' is generic" is a successor step. At a limit, genericity of every G'|beta does not give genericity of G'. *Repair:* define pi on conditions, by recursion (2.1).
3. **(a), the parameters.** Q(S_eta) is not defined from ordinals, C and the pairs (A_xi,F_xi) alone; it also needs the algebras B_xi = P(omega) cap V[G_(xi+)]. *Repair:* these models are the same for G and G', by the same induction (2.1).
4. **(c), "all conditions in D and Q(S_eta) are reals".** Conditions of Q(S_eta) also contain an ordinal, the index in C cap eta. *Repair:* a name of an ordinal is also given by countably many conditions (2.3).
5. **Coordinate 0.** It is in C and carries the Cohen reals, not a tower poset. So Gamma = supp(p) cap C in the definition of D_alpha has to be read as supp(p) cap C minus {0}. Error 5 of `axioms-check-11.md` (all aleph1 reals at one coordinate) is respected; Theorem Z is not used.
6. **2^aleph1 = aleph3 in the ground.** LEAN `exists_ctm_ch_large_power` states CH, a Souslin tree and that P(omega1) does not inject into omega2, not the exact value. Only this is needed.

None of these changes a value. **Theorem H and both rows stand after the repairs.** No counterexample and no gap was found.

## 1. Verdicts

| Item | Verdict |
|---|---|
| (a) the towers are moved to themselves; pi is an automorphism of P | CORRECT AFTER REPAIR (errors 2, 3; section 2.1) |
| (a) names of posets are moved to equivalent names | CORRECT AFTER REPAIR (2.1) |
| (b) conditions with actual stems are dense | CORRECT (2.2) |
| (b) p and pi(p) are compatible | CORRECT (2.2) |
| (c) pi fixes the name x | CORRECT AFTER REPAIR (error 4; 2.3) |
| (d) the aleph1 Cohen reals split every real of V[G], s = aleph1 | CORRECT (2.4) |
| Hechler stages do not harm the towers; Tr is false | CORRECT (2.5) |
| Chain condition of the mixed iteration | CORRECT (through the repaired 4.2); in fact Knaster (2.6) |
| The Souslin tree survives | CORRECT; shorter proof in 2.6 |
| t = aleph1; b, d, cov(M), non(M) > aleph1; c = aleph2 | CORRECT (3) |
| No uncountable Q-set, power row | CORRECT: 2^aleph1 > c |
| No uncountable Q-set, plain row | CORRECT: by the collapse, not by the iteration (3) |
| ~O1 in both entries | CORRECT AFTER REPAIR (error 1; 2.6). As written it was a GAP |
| All other values of the two entries | CORRECT (3) |

## 2. Reconstruction

Setting: V satisfies CH; C is a club in omega2, 0 in C, omega2 minus C unbounded (for example the limit ordinals and 0); xi+ is the next member of C. P has finite supports; coordinate 0 is Add(omega, omega1), eta in C minus {0} carries Q(S_eta), all other coordinates carry Hechler forcing D.
For 0 the tower has the ground pair (omega, identity) and B_0 = P(omega) cap V[G_(0+)].

### 2.1 The automorphism (PROVED HERE)
Fix alpha < omega1, M < omega. By recursion on beta we define an automorphism pi_beta of the separative quotient of P_beta such that pi_beta extends pi_gamma for gamma < beta and, for every generic G_beta and G'_beta = pi_beta[G_beta]:
(i) V[G'_gamma] = V[G_gamma] for all gamma <= beta; (ii) G'(gamma) = G(gamma) for 0 < gamma < beta, as subsets of the same poset.

- *beta = 1:* pi_1 changes the values of a condition at (alpha, j), j >= M. It is an involution in V.
- *beta to beta + 1.* The name of the iterand is given by a definition in V[G_beta] whose parameters are ground sets, the sequence (V[G_gamma] : gamma <= beta), that is, the algebras B_xi, and the pairs (A_xi,F_xi), which are computed from G(xi), xi in C cap beta, xi > 0. By (i), (ii) all of these are the same for G_beta and G'_beta.
  Hence the iterand, its order included, has the same value, for every G_beta. In terms of names: 1 forces pi_beta(Q_beta-name) = Q_beta-name. So pi_(beta+1)(p) = (pi_beta(p|beta), pi_beta(p(beta))) is well defined, modulo equivalence, and an automorphism, with inverse defined in the same way from pi^(-1) = pi.
  The value of pi_beta(q) under G'_beta is the value of q under G_beta. So G'(beta) = G(beta), and (i), (ii) go on.
- *beta a limit:* supports are finite, so P_beta is the union of the P_gamma, and pi_beta is the union of the pi_gamma. It is an automorphism as each pi_gamma is one. (Here the definition on conditions is needed.) (i): G_beta is computed from G_beta|1 and (G(gamma) : 0 < gamma < beta), and so is G'_beta, with the first coordinate changed by a ground involution.

*Attack: the towers are generic objects chosen along the way.* They are chosen by the generic filter and by nothing else. There is no bookkeeping, no well-order of the reals and no ground name that is selected. F_xi is the union of the f of the conditions in G(xi). So the tower is not definable from ordinals, but it is a function of G(xi) = G'(xi).
The name of F_xi is moved to a name that has the same value under G'. It need not be fixed as a name, and this is not used: only x has to be fixed. The step would fail for an iterand picked by a bookkeeping of names, since pi moves the picked name.

### 2.2 Stems (PROVED HERE)
*Dense.* Let the largest coordinate of p be beta. Extend p|beta so that it decides the stem of p(beta): t for D, (a, f, xi) for Q(S_eta), all from a ground set. Then treat the condition below beta. The largest coordinate decreases, so this ends; the decided stems are not changed.

*Same stems.* Let p have actual stems and let M be larger than all j with (alpha, j) in dom p(0). Then pi(p)(0) = p(0). A stem is a check name, so pi(p) has the same support and the same stems.
Build r by recursion on the finite support, r|beta <= p|beta, pi(p)|beta. Then r|beta forces that p(beta) and pi(p)(beta) are both conditions of the poset at beta (for pi(p) by 2.1).
 - D: (t, g) and (t, g') have the extension (t, max(g, g')).
 - Q(S_eta): (a, f, xi, E) and (a, f, xi, E'). Both E and E' are finite subalgebras of the union of the B_zeta. This union is an algebra, since the B_zeta increase; let E'' be the algebra generated. In the definition of the order, the conditions on new points and new blocks are void when stem and index do not change. So (a, f, xi, E'') is below both. The only demand on a condition, max(a) in A_xi, does not mention E.
So p and pi(p) are compatible. This is where centredness with stems from the ground model is used; ccc is not enough.

### 2.3 The name is fixed (PROVED HERE)
Let x be a name of a subset of omega, N a countable elementary submodel of H(theta) with x, P, C in N, and alpha in omega1 minus N. N does not contain pi. Claim: pi_beta(q) is equivalent to q for q in N cap P_beta, beta in N. Induction on beta.
- beta = 1: q(0) is finite and in N, so its domain is inside N and does not meet {alpha} x omega.
- beta + 1: q(beta) is forced to be equal to a condition given by finitely many finite objects, one ordinal in C cap beta, and finitely many reals. For each of these take in N the countably many maximal antichains deciding it. They are countable by the chain condition, so they are subsets of N. By induction pi_beta fixes their members up to equivalence, so 1 forces pi_beta(q(beta)) = q(beta).
- Limits: supp(q) is finite and in N, so it is inside N and bounded by some gamma in N cap beta.
The same step for x: 1 forces pi(x) = x. This holds for every M.

### 2.4 Splitting (PROVED HERE)
Suppose p forces that x is infinite and split by no a_xi. Take N as in 2.3 and alpha in omega1 minus N. Extend p to p' with actual stems that decides m and one of the cases x cap a_alpha inside m, x minus a_alpha inside m. Only now choose M as in 2.2 for p', and let pi be the automorphism for alpha and M.
Then pi(p') forces the same statement for pi(x) = x and pi(a_alpha) = a_alpha + 1_[M,omega). Let r <= p', pi(p'). An n >= max(m, M) in x would be outside both a_alpha and its change, or inside both. Exactly one of them contains n. So r forces x inside max(m, M). Contradiction.
omega1 is preserved, so s <= aleph1, and s >= aleph1 always. QED

The order of the choices (x, N, alpha, p', M, pi, r) is sound: pi(x) = x does not depend on M.

### 2.5 Tr
`UniverseProperty.Tr` (LEAN) says that every homeomorphism h of the remainder has a bijection e : A -> B of cofinite sets with S in h(U) iff e^(-1)[S] in U. Let Phi(B) = F_xi[B] for B in V[G_(xi+)], and h(U) = {Phi(B) : B in U}. If e were such a bijection, then Phi(B) =* e[B] for all B.
- *Phi is an automorphism of P(omega)/fin.* A tower element F_eta agrees modulo finite sets with F_xi on B_xi, by the density of raising the index and of adding promises. This statement is about reals that are present at stage eta+1, and it is absolute. No later stage can spoil it.
- *Hechler stages.* A Hechler real added between xi+1 and xi+ is in B_xi. The permutation F_xi acts on it, and the next tower element promises it. If C cap eta is unbounded in eta, the stages between are of the same kind. A Hechler stage therefore neither fills a tower nor breaks a promise. That (A_xi) has pseudo-intersections at each stage below omega2 is part of the construction. The length is omega2, and nothing is claimed about t from it.
- *Not trivial.* Let e be in V[G_xi], xi in C, xi > 0. Given a condition of Q(S_xi) with height k and index zeta, and a number j, choose m in A_zeta so large that [k,m) has two points i, i' > j in one atom of E. Both F_zeta on [k,m) and F_zeta composed with the exchange of i and i' are legitimate, since the members of E are unions of atoms. One of them differs from e at i.
  So F_xi differs from e at infinitely many points; both are one-to-one, so there is an infinite Z in V[G_(xi+1)] with F_xi[Z] cap e[Z] empty. Z is in B_xi, so Phi(Z) = F_xi[Z] is almost disjoint from e[Z]. Contradiction.

### 2.6 Knaster (PROVED HERE); the tree, MF, ~O1
**Claim.** Each P_beta is Knaster: among aleph1 conditions there are aleph1 pairwise compatible ones.
Induction on beta. Coordinate 0: standard. Limits: cofinality omega by thinning to one earlier stage; cofinality omega1 by a Delta-system of supports; cofinality omega2 is trivial. A Hechler stage: thin to one decided stem, then use P_beta.
A stage eta in C such that C cap eta has a largest element or cofinality omega: a countable cofinal set of indices is in V, conditions with such an index are dense, so thin to one decided (a, f, xi).
A stage eta with C cap eta of cofinality omega1: take the conditions in D_(eta+1), with one height and one stem at eta and a Delta-system of supports below eta. Take mu in C cap eta above the root and outside all but one of the supports, and add the coordinate mu.
By induction uncountably many of the p_xi|mu+ are pairwise compatible. For two of these, below a common extension of the lower parts, Lemma M of `axioms-check-11.md` with n' = k applies: (1) and (2) hold, (3) is void. So p_xi and p_zeta are compatible. QED

*The tree.* A Knaster poset times a ccc poset is ccc. So P x T0 is ccc, P forces T0 to be ccc, and T0 stays Souslin. The author's argument in V[b0] (same reals, same P, ccc there) is also correct.

*MF and ~O1.* CH in V gives an injection e of an uncountable set of reals with no uncountable monotone restriction (LEAN `existsMonotoneFreeInjection_of_ch`). If p forces that H is an uncountable increasing (or decreasing) part of its graph, choose p_v <= p and distinct z_v with p_v forcing z_v in H. For aleph1 pairwise compatible p_v the points z_v are pairwise in increasing (decreasing) position, and this set is in V. Contradiction.
So MF holds in V[G]. MF => ~O1 (LEAN `ExistsMonotoneFreeInjection.not_ocaAleph1`).

## 3. The values

*Power T.* In V[G], omega1 and omega2 are those of V.
- P_beta, beta < omega2, has a dense set of size aleph1 (names of reals and of ordinals below omega2 are countable, CH), so CH holds at each stage before omega2. c = aleph2 (~BN, C2).
- Every set of aleph1 reals is in some V[G_beta]. A Hechler real at a later free stage dominates it, and a Hechler real gives a Cohen real over the stage. So b = cov(M) = aleph2, and d, non(M) >= b (Hu, Me, R, M). Towers give non(M) > aleph1 a second time.
- s = aleph1 by Theorem H (D). t <= s (LEAN `towerNumber_le_splittingNumber`) gives t = aleph1 (~C); hence ~TC and ~Co. b = c gives BE, and BE => ~CT.
- ~Z from R (LEAN `R_imp_not_Z`), ~Pa from Me (LEAN `Pa_imp_not_Me`).
- ~Tr by 2.5; so ~OC (OC => Tr) and ~PF (PF => OC). ~O1 by 2.6.
- X: P(omega1) of V has more than aleph2 members in V, and cardinals are preserved. So 2^aleph1 > c. An uncountable Q-set would give 2^aleph1 <= c. So E. T0 gives ~O.

*Plain T.* Force over V[G] with the <omega2-closed collapse of 2^aleph1 to aleph2. It adds no sequences of length omega1 of old objects, so no reals and no subsets of omega1.
- The same reals and the same families of aleph1 reals: s, t, b, d, cov(M), non(M) stay as above, c = aleph2, MF stays.
- The same automorphism and the same bijections of cofinite sets: Tr stays false. T0 has the same subsets of size aleph1: it stays Souslin.
- *Q-sets.* 2^aleph1 = c now, so the argument of the power row is gone. An uncountable Q-set has a subset of size aleph1 that is a Q-set. This set, its subsets and the codes of F_sigma sets all belong to V[G], so it was an uncountable Q-set in V[G]. Contradiction. So E, by the collapse step (LEAN `realised_of_collapse`, `realised_withTree_of_power`).
- One cannot get the plain row by starting from GCH with the same proof: then nothing in section 1 excludes a Q-set. The manuscript does not claim this.

The two entries were compared with this list code by code: they agree. MF, BE and ~CT may be added to both.

## 4. Does it prove too much?

*Rules that give Tr.* OC => Tr is the only one (PF gives OC). There is no contradiction as long as OCA fails, and 2.5 shows that it does, whatever the free iterands are. The rules BN, BL, LB => ~Tr are not involved. The entries Tr in cell 5 (`values-Tr.yaml`, `values-Tr-2.yaml`) come from iterations without tower stages, with guessed posets T_lambda or countable supports. No conflict; Tr is independent of the 13 values in these rows.

*Other posets that raise s.* The argument would be refuted by a ccc iteration, definable from the earlier generic objects, with compatible conditions for equal stems, that adds an unsplit real.
- *Mathias-Prikry and Laver-Prikry forcing with an ultrafilter U of the stage.* U contains a_alpha or its complement. If the change of a_alpha is done after M, U is moved to a different ultrafilter: a_alpha and a_alpha + 1_[M,omega) are complementary beyond M. So 2.1 fails, and it must.
- *Adding U generically first* (P(omega)/fin followed by the poset for U, that is, Mathias forcing). This is definable, so 2.1 holds. But the condition a_alpha at the first step and its image are incompatible: 2.2 fails, and it must, as s becomes large.
- *All ultrafilters at once,* as a finite-support product: the indices are names of new objects and not stems from the ground model. The image can put a different index in the same place, and 2.2 is not available.
- *Direct check that no definable poset with stems does it (PROVED HERE).* Suppose Q is such a poset over V[a_alpha : alpha < omega1] with countably many stems and x a name of a real not split by the ground reals. For a stem t let W_t be the set of A such that some condition with stem t forces x to be almost inside A. W_t is centred, and each a_alpha or its complement is in some W_t.
  Take alpha not in a countable model containing the definition of Q, x and t; say a_alpha is in W_t. By the change of digits after a late M, the set a_alpha + 1_[M,omega) is in W_t as well. The two sets are almost disjoint, but W_t is centred and x is infinite. Contradiction. So the theorem agrees with a one-step computation.
- *Random forcing* has no centred stems, so the proof says nothing about it as it stands.

*Other invariants.* Does the change of digits also keep the first Cohen reals unbounded or nonmeagre? It should not, since b = non(M) = aleph2 here.
- *b:* let x bound c_alpha in omega^omega from m on, and change c_alpha by adding a function h of V after M. The condition r forces x >= c_alpha and x >= c_alpha + h beyond some point. This is no contradiction, since x may also grow above h.
- *non(M):* let x code a partition (I_n) and z with a_alpha different from z on almost all I_n. Finitely many changes of a_alpha by ground reals can all differ from z on I_n, as I_n grows. No contradiction.
- *Block splitting,* whose number is max(s, b): x codes (I_n) such that a_alpha contains almost no I_n. Again finitely many changes do not cover all patterns on I_n. No contradiction, and the number is aleph2.
The argument needs that two changes exhaust the possibilities at each single digit. That is special to splitting.

*Theorem Z.* (Pr) of `axioms-6.md` 4.3 gives b = aleph1, and Hechler forcing destroys it. Theorem H does not use (Pr), so the exclusion of Hechler forcing there is no objection.

*Long towers.* Is A_eta itself unsplit by the a_alpha? It would have to be split, by 2.4. Directly: a condition may be extended by any m in A_zeta above k, where a_alpha splits A_zeta by induction. So by density A_eta is split by a_alpha. Consistent.

## 5. Entries

`axioms7-cell5-power-tree-not-tr` and `axioms7-cell5-plain-tree-not-tr` **may be marked `checked: true`**, with the source extended by "as repaired in axioms-check-15.md 2 (~O1 by 2.6)" and "towers as repaired in axioms-check-11.md 2". Optional additions for both: MF, BE, ~CT. I have not changed the file.

## 6. What was not checked
- That D_alpha is dense, and Lemma M, were taken from `axioms-check-11.md`; I went through the proof of Lemma M for n' = k, the only case used here. Lemma M is that referee's own repair, and the Knaster claim of 2.6 is mine and has had no second reader. Without that claim the tree is still kept by the author's argument in V[b0], but ~O1 depends on it.
- Lean statements were read and nothing was built. lake, lint and pytest were not run.
- The theorem of Baumgartner and Dordal is not read; it is not needed.
- No literature search was made and nothing here is claimed to be new. No memory note was used. No tracked file and no other manuscript was changed.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
