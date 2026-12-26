# Report on axioms-2.md, and Theorem C with section 1c of menger-alpha-2.md

Scope: cell 6B Q rows, Lemma A, Theorem B, the claims taken from Dow (arXiv 2207.10557), Theorem A with its four gaps, Theorem C, section 1c, and the
entries of values-axioms.yaml that cite axioms-2.md. Proofs were reconstructed on paper. Lean files were read, not compiled; nothing was built or run except
`python -m topology_by_example.universes models --level paper` (read only). Notation is that of axioms-2.md. "Real" means a member of P(N) or N^N. F or Phi: an automorphism of
P(N)/fin with a lifting; triv(F): the ideal of A such that F restricted to P(A) is induced by an almost injection (finite sets included). S21: the ordinals below omega2 of
cofinality omega1. triv is an ideal containing the finite sets.
"This report proves" marks an argument written here which no second reader has seen.

## 1. Errors, largest first

1. **Theorem B rests on a published construction that fails as printed.** In Shelah-Steprans (arXiv math/0011166) B_eta = P(N) cap V^{P_eta}. With this
   choice the map Psi is not onto P(N)/fin: the Cohen real added by P_1 is not in its range (section 4). So "their proof is unchanged" gives an embedding, not an
   automorphism. Repair: B_eta = P(N) cap V^{P_{eta+1}}, with a reworked chain condition. Theorem B and its corollaries hold after it.
2. **Dow, Lemma 2.14 (1), cannot be satisfied as printed**, and axioms-2.md 2.3 derives t = c from it. It asks that every P_lambda-name of a sigma-centred poset be used
   before stage lambda + lambda. For lambda = omega1 there are at least aleph2 names and only aleph1 stages. Repair: bookkeeping below kappa (section 5).
3. **Theorem A, gap (g4) is not closed, and the method cannot close it**: diamond on S21 implies 2^aleph1 = aleph2 (section 6.7). No value of Tr = T in a power row
   may be derived from Theorem A.
4. **Theorem A, gap (g3)**: closed here only for the plain rows of cells 7 and 8. For plain rows of cells 3 and 5 a proof is missing (6.6). Cell 1 plain already has Tr = T by OCA.
5. **Theorem A, statement**: "Knaster" must be forced at the stage for each free iterand, and T_lambda is needed for every guessed nontrivial automorphism, also one with dense triv.
   The draft's "designated towers" are unnecessary: T_lambda fills no earlier unfilled tower.
6. **Theorem C omits a hypothesis**: the iterands must be nontrivial at cofinally many stages. A trivial iteration of length omega1 over the Miller model
   is a finite-support ccc iteration that forces Mp.
7. **Section 1c, Cohen-tail example**: "the k_s are unbounded" does not make the closed set nowhere dense; the k_s must beat log2 |B(s)|. Repair in section 8.
8. axioms-2.md 3.1 cites `exists_measuredSplitting`; the Lean model uses `exists_measuredSplitting_of`. It has the same two equalities for the fields, so nothing changes.
   `exists_isMeasured` discards these equalities, so a Lean proof of the values has to export them.
9. menger-alpha-2.md section 1 cites Szewczak-Tsaban for d <= r => not Mp and marks it paper; the library has it: `not_mengerProductive_of_dominatingNumber_le_reapingNumber`,
   and `meagreCoveringNumber_le_reapingNumber` (`Theorems/UniverseProperties/MengerProducts.lean`).

Tracked copies of both notes are in `notes/forcing/universe-principles/`; the repairs are needed there too.

## 2. Verdicts

| Result | Verdict |
|---|---|
| Cell 6B Q T, Q S: not Tr | CORRECT |
| Cell 6B Q T, Q S: not OCA(aleph1) | CORRECT |
| Lemma A | CORRECT |
| Theorem B (G1 with not Tr) | CORRECT AFTER REPAIR (section 4) |
| Corollaries 4.3: cell 1 plain T, plain S, power T with not Tr | CORRECT AFTER the same REPAIR |
| Dow, Theorem 5.1 for kappa = aleph3 and the values in 2.3 | CORRECT AFTER REPAIR (section 5) |
| Theorem A, gap g1 (T_lambda keeps b, s, ...) | CLOSED (6.4) |
| Theorem A, gap g2 (finite-support limits) | CLOSED (6.5); cov(N) is not needed |
| Theorem A, gap g3 (plain rows) | CLOSED for cells 7, 8; GAP for cells 3, 5 |
| Theorem A, gap g4 (power rows) | GAP; the diamond method cannot give it |
| Theorem A, as Theorem A' of section 6 | CORRECT AFTER REPAIR; proof mostly new, needs its own reader |
| Theorem C | CORRECT AFTER REPAIR (one hypothesis) |
| Section 1c | description of the Lean proof CORRECT; Cohen tail CORRECT AFTER REPAIR; no value claimed |

## 3. Cell 6B Q rows, and Lemma A

**Localisation.** `IsLocalizing.avoiding` applies `localizesIn_iteration` at every beta <= omega2. At beta = omega2 this is
LocalizesIn (widths M) (Bound M) M W, with capture at every level. In `measured` rows F.W = widths M and F.B = Bound M come from `exists_measuredSplitting_of`.
**not Tr.** Let k = `Num.k`(j), P = 2^k, g = s' = 2^{k/4}, f = 2^P. For every m, 2^{m(g+1)} <= f eventually, since g^4 = P. Functions below b = 2^f + f^f lie below a tower
of fixed height in P, so in `Bound M`; g is in `widths M` (`wide_s'`, `grows_s'`). M satisfies CH, so M has aleph1 slaloms, and they catch every function of W below b.
These are the hypotheses of `StoneCechRemainder.exists_homeomorph_not_map_of_slaloms`. So the slalom criterion is already in Lean, and W has a nontrivial autohomeomorphism.
**not OCA(aleph1).** Let X in M be the graph used in axioms.md 2.9 (d) and H a monotone subset of X in W. Its trace at level L_j = k_j has a code below 2^{P^2}, hence at most s'(j) candidates
in M. A monotone candidate has at most 2^{L+1} pairs, so the closed cover has measure at most s'(j) 2^{L+1} 4^{-L} = 2^{1 - 3k/4}, which tends to 0. H lies in a closed
null set of M, and H is countable by the choice of X. Capture at every level is available, so no "infinitely often" version is needed.
**Lemma A.** An almost permutation is coded by a real, so it lies in V; "h induces Phi" quantifies over P(N) only. CORRECT.

*Lean order.* (1) Name the theorem `LocalizesIn (widths M) (Bound M) M W` for the last model, from `localizesIn_iteration`, `isLocalizing_laver`, `isLocalizing_laverTrees`; export it through
`exists_isMeasured`, `exists_ctm_measured`. (2) Turn `Slim` relations of M and `CHIn M` into S : OmegaOne -> N -> Finset N. (3) Internal form of `exists_homeomorph_not_map_of_slaloms`; the pattern is
`BoundedLocalizationIn` (`Forcing/BoundedLocalization/Internal.lean`). `BoundedLocalization` itself asks for all bounds r, which measured rows do not give, so use the `_of_slaloms` form.
(4) Counting lemma for monotone sets, then not `OCAAleph1In`. Attach both to `realised_qSet_measured`, `realised_qSet_measured_noSouslin`.
Lemma A: `IsTrivialBetaNatAutohomeo` is absolute between models with the same reals.

## 4. Theorem B

**Why the printed proof fails.** Let Y be the Cohen real of P_1, and suppose Psi([A]) = [Y]. Let xi in C be least with A in B_xi. If xi = 0 then Psi([A]) = [F_0(A)] is in V. Let xi > 0.
Then A is in no V^{P_alpha}, alpha in C cap xi. Take p in Q(S_xi). Beyond any bound there are i in A and j not in A in one atom of the finite algebra generated by the sets
promised by p and in one block between two members of the set A_alpha to which p is bound. Extending the finite permutation by F_alpha or by F_alpha after the transposition (i j) are both allowed, and one of them makes F_xi(A)
differ from Y there. So F_xi(A) is not almost equal to any Y in V^{P_xi}, and Psi is not onto.

**Repair.** Put B_eta = P(N) cap V^{P_{eta+1}} for eta in C.
* *Onto.* If Y is in V^{P_{xi+1}} then F_xi^{-1}(Y) is in B_xi, and Psi sends its class to [Y]. Every real appears at some stage.
* *Well defined.* If A is in B_xi and xi < eta are in C, then F_eta(A) =* F_xi(A), since A is one of the promises open to the generic of Q(S_eta) and the tower is coherent on B_xi.
* *Nowhere trivial.* Let psi be a one-to-one partial function and A an infinite set, both in V^{P_xi}. Their Lemma 2.11 gives an infinite Z inside A in V^{P_{xi+1}} with
  psi[Z] disjoint from F_xi(Z). Z is in B_xi, so Psi([Z]) = [F_xi(Z)] is not [psi[Z]].
* *Chain condition (their Lemma 2.10).* A promise in p(gamma) may now have a name that depends on G(zeta), zeta < gamma. Let the level of a promise B at gamma be the least zeta in C with B in B_zeta.
  Let D_alpha be the set of conditions p with a finite support Gamma in C (plus coordinates off C) such that p|gamma decides (a, f), the bounding index alpha and the list of promises of p(gamma), and the level of each; all levels and bounding indices lie in Gamma;
  and for gamma' < gamma in Gamma the promises of p(gamma) of level below gamma' are exactly the promises of p(gamma') . D_alpha is dense: go down from the largest coordinate and add
  finitely many levels each time; ordinals decrease, so this ends. The last clause is also needed for the condition p<mu> of their Lemma 2.7.
  Take omega1 members of D_alpha. Only cf(C cap alpha) = omega1 needs an argument (their Lemma 2.9 for other cofinalities is unchanged). Thin to a Delta-system with root below some mu in C,
  the same finite parts, and pairwise disjoint supports above mu. By induction there are p, q in the family with p<mu>^+ and q<mu>^+ compatible in P_{mu+1}, say below r, and k in the set A_mu beyond all finite parts
  (r decides it). Let gamma_1 < ... < gamma_m be the coordinates of p in C above mu and delta_1 < ... < delta_n those of q, with gamma_m < delta_1 after further thinning, the top coordinate alpha last if it occurs. Define a common
  extension by letting each coordinate follow its predecessor in this list from k on. At gamma_i add the promises of q of level below mu, and at delta_i and the top those of p. Promises of p and q of level
  at least mu do not meet, since these levels are distinct coordinates. Each coordinate then respects its promises: those of level below mu by r, the others by the predecessor.
* Coordinates off C: for sigma-centred iterands thin to one centred piece; for version 2 use the induction hypothesis as printed.

**The tree is kept.** Let b be T-generic. By induction on alpha, P_alpha is ccc in V[b]. If so for alpha, then T is Souslin in V[G_alpha], so it adds no reals there and V[G_alpha] and V[b][G_alpha] have the same reals.
Hence Q(S_alpha), B_alpha (which uses V^{P_{alpha+1}}; apply this at alpha + 1) and the dense sets D_alpha are the same, and the proof above works in V[b]. sigma-centred iterands stay so;
in version 2, Q x T is ccc by choice. So P x T is ccc, and T is a Souslin tree in V[G].

**Values.** MA(sigma-centred) for aleph1 dense sets, c = 2^aleph1 = aleph2 = t, a Souslin tree, not Tr (c = aleph2 and the automorphism is nontrivial).
* Plain T: pair S x T, then force with T. Adds no reals, so Lemma A; t = aleph1 (Farah), s, b, cov(M), non(M) > aleph1; S stays Souslin; no uncountable Q-set.
* Plain S: coherent S and version 2, then S.
* Power T: ground L[Add(omega1, aleph3)]. The poset is sigma-closed, and a sigma-closed poset keeps every Souslin tree: at a countable elementary submodel M of height delta, each t in T_delta is generic over M, so
  a decreasing sequence of conditions in M can force a member of the antichain below each of the countably many t. With 2^aleph1 = aleph3 > c = aleph2: t = aleph1, no Q-set, and non(M), cov(M), b, s are aleph2.

*Lean order.* Finite partial-permutation posets; the level function and D_alpha; induction for the ccc over a transitive model with b (use `TreeIteration.SouslinDecides.of_predense`, `IsBinarySouslinTreeIn.exists_settling`); onto and nowhere trivial;
MA(sigma-centred) as in `exists_ctm_sigmaCentred_souslinPair`; Lemma A; then `exists_ctm_martinAxiomFor_coherent` for the coherent tree. The iteration has iterands of size c with names for whole power sets;
its bookkeeping is not an instance of `FSBook` posets on omega1 unless each Q(S_eta) is copied to omega1 under CH at the stage.

## 5. Dow, arXiv 2207.10557

The whole paper was read. In the proof of Theorem 5.1 the condition of Lemma 2.14 (1) is used only for: Cohen forcing, Hechler forcing, the almost disjoint family posets, the posets P_a and the Q-set posets, and closure of
the final model under sigma-centred posets of size less than kappa. By GCH below kappa and ccc, each P_lambda (lambda < kappa) has size less than kappa and there are kappa names in total
for posets of size less than kappa. So a bookkeeping function on kappa minus the guessing stages lists them all, each cofinally often. With this in place of (1) the proof goes through.
Lemma 2.9 was checked with one point made explicit: omega minus (b_0 union a_n) is not in triv, since otherwise omega minus b_0 would be in triv modulo the sets a_n.

*Values for kappa = aleph3 over L.* MA for sigma-centred posets of size < kappa: such a poset and fewer than kappa dense sets lie at one stage, are listed later, and stay sigma-centred. So p = t = c = aleph3,
2^aleph1 <= 2^{<c} = c. Hence s, b, d, cov(M), non(M) > aleph1, uncountable Q-sets exist, the Borel conjecture and the partition of [0,1] fail, c is not aleph2, b = c (no two-column principle), OCA fails as b is not aleph2, PFA fails.
MA(aleph1), Souslin trees and OCA(aleph1) are not determined; the yaml leaves them out. CORRECT.

*Lean.* Far from the library; Theorem A' is the shorter route to a model of Tr without OCA.

## 6. Theorem A

### 6.1 Repaired statement
**Theorem A'.** Let V satisfy CH, 2^aleph1 = aleph2 and diamond on S21 (for example L). Let P be a finite-support iteration of length omega2, with iterands of size at most aleph1, such that
(a) each free iterand is forced to be Knaster or a Souslin tree; (b) Cohen forcing and the poset ADF of finite approximations to an almost disjoint family (a(i))_{i < omega1} occur at cofinally many stages;
(c) at lambda in S21 where the diamond sequence gives a P_lambda-name for a nontrivial automorphism Phi satisfying (S) and (L) below, the poset T_lambda is used. Then V[G] satisfies Tr and c = 2^aleph1 = cov(M) = aleph2.

(S) Each C not in triv(Phi) contains two disjoint sets not in triv(Phi).
(L) If (a_n) is almost increasing with complements not in triv(Phi), some b not in triv(Phi) is almost disjoint from every a_n.
At other lambda in S21 use any poset allowed by (a) or (b). Section 6.3 shows that (S) and (L) hold for every nontrivial automorphism of V[G], hence at club many lambda in S21.

### 6.2 The poset T_lambda (this report proves)
Work in V[G_lambda]. Choose lambda_delta (delta < omega1) in V, increasing with supremum lambda, such that Phi_delta = Phi | V[G_{lambda_delta}] is in V[G_{lambda_delta}], has (S), (L), and triv(Phi) cap V[G_{lambda_delta}] =
triv(Phi_delta). These lambda_delta exist for club many lambda in S21, by a chain of elementary submodels closed under omega-sequences. At limit delta, lambda_delta is still a member of S21, not the supremum of the earlier ones.

Build B_delta, A_delta inside B_delta, with A_a =* A_delta cap B_a, B_a almost inside B_delta for a < delta, and the complement of each B_delta not in triv(Phi). T_delta is the set of functions p into 2 with p =* chi_{A_a} and dom p =* B_a for some a < delta, ordered by
extension; T is the union. Compatible means that the union is a function. T_delta is countable, with a name in V.
* *Limit delta.* By (L) in V[G_{lambda_delta}] choose B_delta above all earlier B_a with complement not in triv (take b from (L), split it by (S), let B_delta be the complement of one half). Let X be T_delta-generic over V[G_{lambda_delta}], and
  A_delta = X cap B_delta. T_delta is a countable atomless poset, so X is a Cohen real, which a later stage below lambda supplies.
* *Successor delta = gamma + 1.* Let E be disjoint from B_gamma, not in triv, with the complement of B_gamma union E not in triv, by (S). B_delta = B_gamma union E and A_delta = A_gamma union (X cap E), with X generic for T_delta as before; here T_delta has only
  promises almost inside B_gamma, so X cap E is Cohen over V[G_{lambda_delta}].
* *Sealing.* A dense D in T_delta, D in V[G_{lambda_delta}], stays predense in T. By induction on eta >= delta, D is predense in T_eta; limits are trivial. Step from eta to eta + 1: let D' be the set of members of T_eta below a member of D. It is dense in T_eta and lies in V[G_{lambda_eta}]. Let
  q =* chi_{A_eta} with dom q =* B_eta. Since A_eta =* X cap B_eta and dom q minus B_eta is finite, some finite change X' of X extends q. X' is generic too, so some p in D' is contained in X'. Then p and q are compatible.
* *ccc.* A name in V for a maximal antichain A of T, indexed in omega1, has all countable initial parts named in some P_{lambda_delta'}, delta' < omega1. For a closed unbounded set of delta, A cap T_delta is maximal in T_delta and, since P_lambda is ccc and has finite supports, is
  in V[G_{lambda_delta}]. By sealing A = A cap T_delta.
* *Killing.* At a successor delta we also handle countably many names Y_i in V[G_{lambda_delta}] for reals (all names are listed, by CH). Claim: X can be chosen so that no condition of T forces Phi(X cap E) =* Y_i cap Phi(E). A finite change of X or a change on a subset D of E lying in V[G_{lambda_delta}] keeps X generic.
  Suppose the claim fails for every choice. For a finite condition rho let phi_{rho,i}(A) = { j in Phi(E) : some r in T_delta compatible with rho union chi_A forces j in Y_i }. This is a Borel function coded in V[G_{lambda_delta}]. For c Cohen and each D inside E there are indices u, v with
  Phi(c cap E) =* phi_u(c) and Phi((c Delta D) cap E) =* phi_v(c Delta D). Hence Phi(D) =* phi_u(c) Delta phi_v(c Delta D). A finite p forces this for given u, v and, after an extension, with a fixed finite error. So D -> { n : p forces n in phi_u(c) Delta phi_v(c Delta D) }, for the countably many (p, u, v),
  are Borel functions that lift Phi on P(E) cap V[G_{lambda_delta}]. By Velickovic's theorem on countably many Borel liftings E is in triv(Phi_delta). Contradiction. (The library form suffices: iterate (S) to split E into infinitely many pieces not in triv; `mem_Jsigma_of_baireMeasurable` and
  `mem_Jcont_of_Jsigma_partition` make all but finitely many of them trivial.) So the comeagre form of the lemma is not needed, and no diamond on omega1 either.
* *Result.* T forces that the tower (Phi(B_a), Phi(A_a)) has no filler. The generic X of T has X cap B_a =* A_a. If Phi extends to an automorphism of a later model in which the tower is still unfilled, the image of X fills it. So Phi does not extend.

### 6.3 Towers stay unfilled, and the cohering principles (this report proves; T1, T2 as in the draft)
* Knaster posets, forcings without new reals, and finite-support limits fill no unfilled tower: T1, T2 of the draft are CORRECT.
* T_mu, mu > lambda, fills none: by 6.4 a filler lies in V[G_nu][c], nu < mu, c Cohen, and Cohen forcing is Knaster.
* omega^omega-cohere: let (h_f) be coherent without a filler. At some stage lambda in S21 the restriction is without a filler; take f_xi (xi < omega1) increasing and cofinal there. The tower stays unfilled until the next Cohen real c. The tower h_{f_xi} restricted below c is unfilled: otherwise uncountably many xi
  have the same Cohen condition p and the same bound m; c is free above p, so the h_{f_xi} agree above m beyond p, and their union fills the tower earlier. It stays unfilled, but h_c fills it. Contradiction.
* P-cohere: the same with ADF at the next stage. The members of the P-ideal I are traced by a tower cofinal in I at the stage. By ccc some a(i) is in I (otherwise uncountably many finite obstructions), the restriction of the tower to a(i) is unfilled by a Delta-system and
  Knaster argument, and h_{a(i)} fills it.
* Dow's Lemmas 2.9 and 2.4 then give (S), (L) in V[G]; both reflect to club many lambda in S21. If a set D has no infinite subset in triv, one may work inside D, where (S) and (L) are immediate.
* *End of the proof.* Let Phi be nontrivial in V[G]. For stationarily many lambda diamond guesses its name, and (S), (L) and nontriviality reflect. T_lambda gives a tower that no later stage fills. The image of X fills it. Contradiction. c = aleph2 and cov(M) = aleph2 by the Cohen reals.

### 6.4 Gap g1: closed (this report proves)
**Key lemma.** Every real of V[G_lambda][H], H generic for T_lambda, lies in V[G_mu][c] with mu < lambda and c Cohen over V[G_mu].
*Proof.* A name for a real is given by countably many maximal antichains. By ccc and sealing there is delta with all of them in T_delta and V[G_{lambda_delta}], and maximal in T_delta. By sealing T_delta-dense sets of V[G_{lambda_delta}] are predense in T, so H cap T_delta is generic for the countable poset T_delta over V[G_{lambda_delta}]. QED
The same holds for ADF, whose countable subposets ADF_K are completely embedded.

*Consequence.* If a property "for every real z, psi(z)", with parameters in V, is kept by Cohen forcing over each V[G_mu], then T_lambda keeps it. This covers:
b = aleph1 (an unbounded increasing family); s = aleph1 and `Narrow` (a sequence eventually meeting every infinite set); non(M) = aleph1 (a Luzin sequence); an escaping sequence (`EscapeData.Escapes`), labelled catching and `LabelledUnbounded`; a ground tower with no pseudointersection (t = aleph1);
the filling function of the mixed iteration in the form "for each h in the product of n, { xi : f_xi(n) != h(n) for all n >= m } is countable", which refutes MA(aleph1); and MF, since a monotone set has a monotone closure, coded by a real, so OCA(aleph1) fails.
A Souslin tree S of V also survives: argue in V[b] as in section 4; T_lambda is ccc there because V[G_{lambda_delta}] has the same countable subsets before and after b.

### 6.5 Gap g2: closed (this report proves)
At cofinality omega1 or more every real is earlier. At a limit alpha of cofinality omega let alpha_n increase to alpha, let z be a name for a real, and p in P_{alpha_n}. In V[G_{alpha_n}] form an approximation:
* unbounded family: g_n(k) = the least value of z(k) allowed by a condition of the quotient; a member not dominated by any g_n is not dominated by z;
* splitting and narrow sequences: E_n = { j : some condition of the quotient forces j in z }, an infinite set; from some xi on the sequence meets all E_n;
* Luzin sequence: for a name of a closed nowhere dense set K, U_n = the union of the basic open sets [s] that some condition makes disjoint from K; U_n is open dense, and only countably many points of the sequence avoid some U_n;
* filling function: by compactness of the product of n there is h_n such that no condition refutes h|k = h_n|k; the exceptional set for h is covered by those for the h_n;
* escaping and labelled catching: the closure form of the property, as in the library's `narrow_iteration` and `catchesLabelled` limits;
* towers: T2.
Sigma-centred iterands keep each property by the same argument with countably many centred pieces instead of the alpha_n (for s and b this needs more, as Hechler forcing shows, and the library proves it for the posets it uses). So **cov(N) is not needed**: in G2 the witness of not MA(aleph1) is the filling function,
and trees, T_lambda, sigma-centred posets and limits all keep it.

### 6.6 Rows with Tr true, and gap g3
Ground L; in each row the library's free posets plus Cohen, ADF and T_lambda. T_lambda and ADF keep the listed properties by 6.4, the rest is the library's proof.

| Row | Free posets | Kept properties |
|---|---|---|
| G2 (t > aleph1, Souslin's hypothesis, not MA(aleph1)) | sigma-centred, all Souslin trees | filling function, MF |
| G1 | sigma-centred | one ground tree |
| Cell 1, Q T, Q S | `TowerQSet` | `Narrow` |
| Cell 3, Q T, Q S | `CanjarQSet` | `LabelledUnbounded` |
| Cell 5, Q T, Q S | `HechlerQSet` | eventually splitting sequence |
| Cell 7, Q T, Q S | `RandomTreeIteration/QSet` | labelled catching |
| Cell 8, Q T, Q S | `QSetIteration` | `Escapes` |
| Cells 7, 8, plain T, plain S | the same without Q-set posets | the row above and (A) |

(A) *For each uncountable set {x_xi : xi < omega1} of reals of a stage there is an uncountable A inside omega1 such that each closed set containing uncountably many x_xi with xi in A contains some x_xi with xi not in A* (the property of
`universe-combinations.md` for the plain rows of cell 8; A is found by CH at the stage). Then {x_xi : xi in A} is not a relative F_sigma, so the set is not a Q-set. The property for a fixed A is in real form, so 6.4 applies. Cohen forcing,
trees, narrow posets, T_lambda and limits keep it. For narrow posets: the cluster set of the pairs (condition label, x_xi) is compact, and its projection is a closed set of the earlier model.
For cells 3 and 5 I have no proof that Hechler forcing or MP(U) keeps (A): the approximating sets that a rank analysis gives are analytic, not closed. Finishing with a Souslin tree S (as in cell 1) would remove Q-sets, but S may add automorphisms, so one must
kill S-names, and one tower must then work for all branches of S. That is what is missing for g3 in cells 3 and 5.

*Consequences.* Over L, without OCA and without large cardinals, each of these implications is refuted: 'Tr => b > aleph1', 'Tr => non(M) > aleph1', 'Tr => I', 'D => ~Tr' (cells 7, 8), 'Tr => MA(aleph1)' (G2), 'Tr => t > aleph1' (cell 1 Q rows). The oracle lead in axioms-2.md 2.2 is then no longer needed.

### 6.7 Gap g4: what is missing
Diamond on S21 implies 2^aleph1 = aleph2: every subset of omega1 is guessed at some lambda < omega2. An iteration of length omega2 with iterands of size aleph1 keeps this. So Theorem A' and any proof guessing automorphisms on S21 give plain or Q rows only. Three attempts for 2^aleph1 > c:
* T_lambda from towers added by Add(omega1, kappa) independently of Phi. If triv(Phi) is dense, a tower generic over Phi can have the complement of some B_a in triv(Phi), and then the tower is filled. This kills only automorphisms nowhere trivial on some set.
* P defined in L, then the product with Add(omega1, omega3)^L. The product is ccc over the closed part and names for Phi use only aleph2 coordinates, but the guess needs the omega1-sequence of deciding conditions of the closed factor, which is not in the generic.
* Closed forcing after P collapses c, because CH fails.
Missing, precisely: a model with 2^aleph1 > aleph2 = c in which each automorphism of the final model has its restriction to some V[G_lambda] treated by some T_lambda. No implication 'X => ~Tr' can be hoped for in place of it: Farah-Shelah (arXiv 1112.3571, as quoted in axioms-2.md; not read by me) give Tr with 2^aleph0 < 2^aleph1 from a measurable cardinal. So "gap", not "false".

### 6.8 Lean order for Theorem A'
1. ZFC part: Phi lifted (`LiftedAut`), `Jcont`, `Jsigma`; `mem_Jsigma_of_baireMeasurable`, `mem_Jcont_of_Jsigma_partition`, `mem_Jcont_of_relComeager`, `exists_perm_of_addMap` (`Theorems/Consolidated/OcaTrivial*.lean`). Lemma: (S) and countably many Borel liftings on P(E) give E in Jcont.
2. Dow's 2.9 and 2.4 from the two cohering principles.
3. Towers: T1, T2. The trace argument for Cohen forcing and ADF.
4. T_lambda: finite changes, sealing, ccc, key lemma (6.4), killing.
5. Preservation: one theorem for "real form" properties kept by Cohen forcing, then instances `Escapes`, `Narrow`, `LabelledUnbounded`, `CatchesLabelled`.
6. Diamond on S21 in L with names, reflection. I did not find diamond on S21 in the library's forcing files that I read; the existing guessing is on omega1.
7. Rows: G2 from `exists_ctm_martinAxiomSigmaCentred_noSouslin_notMartinAxiom` with `fillsRel_*`; cell 8 Q from `QSetIteration/Model.lean`. G2 or cell 8 is the shortest first target.

## 7. Theorem C

**Statement.** Let P be a finite-support iteration of ccc posets of length lambda, cf(lambda) = kappa > omega, with nontrivial (atomless) iterands at cofinally many stages. Then P forces not Mp.
**Proof.** Every real appears before lambda. Cofinally often there is a Cohen real over V_xi at a limit of omega nontrivial stages.
(i) cov(M) >= kappa: fewer than kappa meagre sets are coded in one V_xi, and a later Cohen real avoids them.
(ii) add(Menger) <= kappa: let R_xi = [N]^omega cap V_xi. A continuous f : R_xi -> N^N is coded by a real (extend to a G_delta set), so by some V_eta, eta >= xi; f[R_xi] lies in V_eta, over which a Cohen real is unbounded, so it is not dominating. By Hurewicz's
characterisation R_xi is Menger. [N]^omega is the union of kappa of them and is not Menger.
(iii) Assume Mp. Then r < d and cov(M) <= r, so kappa <= cov(M) <= r < d. By (ii) add(Menger) < d, and then Mp fails. Contradiction. QED
**Inequalities, checked in the sources.** d <= r => not Mp: 1603.03361, Theorems 3.3, 3.2, 2.7. For regular d the family from Lemma 3.4 there (fewer than min(d, r) sets) has length d; for singular d use cf(d). cov(M) <= r: a Cohen real reaps every ground set (also Blass, Theorem 5.19 there).
add(Menger) < d => not Mp: 1903.03170, Lemma 2.15 and Theorems 2.12, 2.14; I reconstructed the proof. The unbounded set of Lemma 2.15 has size add(Menger) < d, so it is Menger, and with the set Y of Theorem 2.12 the image (2X) + Y (symmetric difference) is dominating. Correct.
Only cf(lambda) > omega is used for coding; lambda = omega2 with c = aleph2 is also covered by 'R, C2 => ~Mp'.
The remark "the same argument applies to any iteration ..." is correct as stated. The consequence that a countable-support iteration of length omega2 gives c <= aleph2 needs a ground with CH and iterands of size at most c, as usual.

*Lean order.* `meagreCoveringNumber_le_reapingNumber`; `not_mengerProductive_of_dominatingNumber_le_reapingNumber`; new: add(Menger) and "add(Menger) < d => not MengerProductive" (Lemma 2.13 of 1903.03170 on enumerations, the set Y, the dominating image); Hurewicz's characterisation (the library's
Menger product files use it); then a ZFC form that avoids forcing: *if the reals are an increasing union of kappa sets M_xi, kappa regular uncountable, each closed under continuous maps coded in it, with every real coding in some M_xi, a real unbounded over each M_xi, and kappa <= cov(M), then not MengerProductive.* The forcing part is then
only the usual properties of finite-support limits.

## 8. Section 1c

Read: Approximation, ApproximationStage, Predict, Cone, Width in `Forcing/Miller/`, and Decide, Finite in `Forcing/FilterMiller/`.
* The account of `millerApproximationIn_miller` is accurate. `stage_predictor` takes `hsuccess` as a hypothesis; `exists_predictor` gives one d for all x, T, B, m; `one_cone` has the hypothesis `hw` with one W for all children i, and the values counted are the traces of x below i. `miller_protected_nodes` gives (n+1)^n protected nodes, and `millerWidth` n = (n+1)^(n+1).
* `FilterMiller/Decide.lean`: `exists_pure` states what the docstring says, for definable sequences with `Forced` and `Total`. Its docstring also promises diagonal lower bounds, but that theorem is `exists_diagonal` in `FilterMiller/Windows.lean`; the text should cite it there.
* Bigness is partition regular. CORRECT for the library's `Big` (finite colourings constant on nonempty members beyond each bound): a member homogeneous for the product colouring beyond max(N_1, N_2) lies in Z_1 or Z_2. Lean: `Big.inside_union` (A = univ) and `Big.split`, so it need not be proved again.
* **Cohen tail. CORRECT AFTER REPAIR.** Given B, m in the stage model, let e(s) = |s| + |B(s)| and m*(s) = m(s)(e(s)). By density the Miller real r passes infinitely many splitting nodes s with r(|s|) > m*(s). For these s agreement below k_s >= e(s) is asserted. The set K of y agreeing below e(s) with a member of B(s) at all such s is closed. It is nowhere dense: given a
  finite string u, take such s with |s| >= |u|. There are 2^{e(s) - |u|} >= 2^{|B(s)|} > |B(s)| extensions of u of length e(s), so one of them is not in B(s)|e(s). K is coded in V[r], so a Cohen real over V[G_{alpha+1}] is not in K. QED
  This refutes the Laver-type lemma for such tails, not MA* itself.
* The six rows are correctly left out of the values file. The missing step is as stated: a bounded-width lemma for the tails.

## 9. values-axioms.yaml

`python -m topology_by_example.universes models --level paper` accepts all entries with no contradiction to the rules (the tracked copy of the file was used). Entries that cite axioms-2.md:

| Entry | Model, value, row |
|---|---|
| Tr, O1 fail in `realised_qSet_measured`, `realised_qSet_measured_noSouslin` | right; may be marked checked |
| axioms2-ss-souslin-tree-not-tr | right after the repair of section 4 |
| axioms2-cell1-plain-tree-not-tr | right after the same repair |
| axioms2-cell1-plain-souslin-not-tr | right after the same repair |
| axioms2-cell1-power-tree-not-tr | right after the same repair |
| axioms2-dow-large-continuum | right after the repair of section 5; `kind: ordinary` should be `paper`, as the printed bookkeeping needs a repair |

Sources should point to this report for the repairs, since "their proof is unchanged" and "condition (1)" are not true.
Possible new variants, all with '~BN, ~X, C2, Tr, ~OC, ~PF' and to be entered as checked: false until 6 has had a reader: G2 ('C, ~Co, O, TC, BE, ~O1, ~CT'); G1 ('C, ~Co, ~O, TC, BE, ~CT'); the Q T and Q S rows of cells 1, 3, 5, 7, 8; plain T and plain S of cells 7, 8. ~O1 holds in cells 3, 7, 8 (b = aleph1).

## 10. Sources

Read in the parts used: arXiv math/0011166 (all), 2207.10557 (all), math/9308214 (section 1), 1603.03361 (sections 2, 3), 1903.03170 (section 2). Quoted without reading: Farah-Shelah 1112.3571, Farah "OCA and towers", Moore 2021, Velickovic's papers (only as quoted in math/9308214).

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
