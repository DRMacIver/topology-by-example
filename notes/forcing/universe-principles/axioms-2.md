# Triviality of the autohomeomorphisms of N*, and the open colouring principles: second round

Notation, labels, models, cells and rows are those of `axioms.md` (section 0). Tr is "every automorphism of
P(N)/fin is trivial" (equivalently, every autohomeomorphism of N* = beta N \ N is induced by an almost
permutation). Labels: PROVED HERE, PROVED HERE* (uses a named published result, read), PUBLISHED (read / not read),
LEAN, GUESS; models: REALISED-LEAN, REALISED (named forcing over a Lean model, value proved on paper), LEAD.
Times are the output of `date` (UTC, 23 December 2026). The log of each question is in section 9.

## 1. Results of this round

New, PROVED HERE* (not yet checked by a second reader):

1. **Lemma A.** If W is an extension of V with the same subsets of N, then Tr fails in W whenever it fails in V.
   (Section 4.1.) The converse direction is not automatic.
2. **Theorem B (not Tr with t > aleph1 and a Souslin tree).** Over L, the Shelah-Steprans finite-support
   iteration "Martin's axiom is consistent with the existence of nowhere trivial automorphisms" (2000), with the
   Martin's-axiom bookkeeping restricted to sigma-centred posets (or to posets Q with Q x S ccc for a fixed
   Souslin tree S), keeps a given Souslin tree. The model has MA(sigma-centred), c = 2^aleph1 = aleph2, a Souslin
   tree and a nowhere trivial automorphism. This is **G1 with Tr false**, which was unsettled. (Section 4.2.)
3. **Corollaries (by Lemma A).** Forcing with one tree of a pair, or with a coherent Souslin tree, gives
   **cell 1 plain T and cell 1 plain S with Tr false**. Starting instead from L[Add(omega1, aleph3)] and
   using Cohen, Hechler and ultrafilter Mathias-Prikry posets gives **cell 1 power T with Tr false**. (4.3.)
   Together with section 4.1 of `axioms.md` (Tr true there by OCA), cell 1 plain T, cell 1 plain S and G1 now have
   **both values of Tr**, with all thirteen exact properties fixed.
4. **Moore's theorem bounds the OCA method.** Moore (2021, Thm 2, statement read): over a model of OCA, a ccc
   forcing that adds a real but no dominating real destroys OCA. With Todorcevic's OCA => b = aleph2 (quoted
   there), the route "OCA in a forcing extension of Model 8a" can only reach rows with b > aleph1 reached without
   new reals or with dominating reals. Random and Cohen extensions of Model 8a lose OCA. (Section 3.)
5. **Tr with c > aleph2** is consistent without large cardinals: Dow, "Automorphisms of P(omega)/fin and large
   continuum" (arXiv 2207.10557; statement of Thm 5.1 and Lemmas 2.14, 3.11, 4.1, 4.3 read). His model has
   t = c = kappa. So 'Tr => c = aleph2' is refuted, as a forcing over L. (Section 2.3.)
6. **Obstructions in the random models** (section 5): if r = c (true in every random model listed), there is no
   bowtie of functions (Brian-Dow), no P-point of character aleph1, and the Shelah-Steprans slalom criterion fails.
   PROVED HERE for bowties. None of the known constructions of a nontrivial automorphism works there; no proof of Tr
   either. Unfinished.

7. **Cell 6B, Q T and Q S: Tr and OCA(aleph1) both fail.** PROVED HERE (from Lean pieces). Last round I said the
   measured creature posets had no localisation statement; that was wrong. The structure `SplittingPoset`
   (`Forcing/CreatureModel/Interface.lean`) has a field `localizes`, and `exists_measuredSplitting`
   (`Forcing/MeasuredQSet/Splitting.lean`) gives one with 𝒲 = `widths M` and 𝓑 = `Bound M`. So the final model
   satisfies the same localisation over the CH ground as cells 4 and 9, and Lemma 3.2.1 and 2.9 (d) of `axioms.md`
   apply. (Section 3.1.)
8. **Theorem A (draft, not in the yaml).** A finite-support iteration of Knaster posets, Souslin trees and
   tower-killing posets T_lambda over L should give Tr with c = 2^aleph1 = aleph2 and no OCA, in particular with
   b = aleph1 or s = aleph1. The proof is written in 2.4, with four gaps; if it holds, Tr is realised in G2 and in
   the Q rows of cells 1, 3, 5, 7, 8. It needs a second reader before any value is used.

Leads (not in the yaml): Tr with b = non(M) = aleph1 (Shelah's oracle-c.c. model, with the ground reals kept
nonmeagre; section 2.2); Tr with d = aleph1 or 2^aleph1 > c (Farah-Shelah, measurable cardinal).

## 2. Question 1: consequences of Tr in ZFC

What is known, with the status of each candidate implication 'Tr => P':

| P | status | witness of Tr with not P |
|---|---|---|
| not CH | theorem (Rudin; LEAN `RemainderNontrivialUnderCH`) | none |
| MA(aleph1), t > aleph1, no Souslin tree | refuted | `axioms.md` 4.1 (cell 1 plain T, plain S; G1), checked |
| c = aleph2 | refuted | Dow 2022 (2.3), forcing over L |
| b > aleph1, non(M) > aleph1, s = c (and so I) | not settled; LEAD, and Theorem A (draft) | Shelah's oracle model (2.2); 2.4 |
| d > aleph1, cov(M) > aleph1, 2^aleph1 = c | not settled without large cardinals; LEAD | Farah-Shelah (measurable) |
| s > aleph1 (that is, 'D => ~Tr') | not settled; LEAD | Farah-Shelah, Shelah's oracle model |

### 2.1 Attempts to prove 'Tr => b > aleph1' and 'Tr => d > aleph1'

- *From an unbounded omega1-chain to a bowtie (Brian-Dow, Thm 2.1, read).* A bowtie is an increasing chain D_a
  (a < omega1) with coherent fixed-point-free permutations f_a of D_a such that every A is, from some d_A on,
  almost f_a-invariant on D_a \ D_{d_A}. With b = aleph1 take D_a = {(n,m) : m < g_a(n)} for an unbounded chain
  g_a and let f_a swap neighbours in each column. *Stops at* the third clause: it asks every set A to be eventually
  a union of f_a-orbits, a guessing property over all 2^aleph0 sets. A single unbounded chain predicts nothing. In
  the Cohen model (b = aleph1) the clause fails for a Cohen real, since a Cohen real splits infinitely many orbits
  of every ground permutation without fixed points. So b = aleph1 does not by itself give a bowtie.
- *Slaloms (Shelah-Steprans 2015, Lemma 4.1, read earlier).* The criterion needs aleph1 slaloms of width g
  catching every function below f(n)!, a localisation cardinal. With b = aleph1 and cov(M) = c (Cohen model) a Cohen
  function avoids any ground slalom of width g(n) < f(n)! infinitely often, so the criterion fails there.
- *Small d.* For 'Tr => d > aleph1', Farah-Shelah (arXiv 1112.3571, Theorem 1; read the plan in 1.1, sections 4.4,
  4.5 and 5) give Tr with d = aleph1 from a measurable cardinal; their Question 6.1 asks whether large cardinals are
  needed. The measurable is used only at the end: a Pi^1_2 graph of the automorphism is uniformised by a function
  with the Baire property. *Attempt to weaken it:* Sigma^1_2 sets have the Baire property iff, for every real a,
  the meagre sets coded in L[a] have meagre union; in their omega^omega-bounding extension of a CH ground no Cohen
  reals are added, so this must already hold in the ground, which needs omega1 inaccessible to reals (an inaccessible
  cardinal). That handles Sigma^1_2. The uniformisation of a Pi^1_2 relation with countable sections needs
  Sigma^1_3 sets with the Baire property, and *stops* there: I know no way to get that in their model from an
  inaccessible alone. GUESS: an inaccessible suffices by a finer argument. Not pursued: a measurable is allowed,
  and the iteration is far from the Lean library in either case.

So no ZFC implication from Tr to b > aleph1 or d > aleph1 was found, and none is expected (both are refuted by
leads). What would settle 'Tr => b > aleph1' within the realisation standard is 2.2.

### 2.2 Shelah's oracle model (LEAD)

Shelah's original model of Tr (Proper and Improper Forcing, ch. IV; not read) is a finite-support iteration of
length omega2 over a model of diamond on omega2 (cofinality omega1) of oracle-c.c. posets of size aleph1. Read
instead: the sketch in the survey "Corona rigidity" (arXiv 2201.11618, section 7.1) and the oracle lemmas quoted
in Shelah-Steprans, "Somewhere trivial autohomeomorphisms" (1994), section 1, Lemmas 1.2-1.5: diamond gives, for
aleph1 Pi^1_2 formulas phi_xi with no common solution even after adding a Cohen real, an oracle M such that M-c.c.
posets add no common solution; oracles can be merged diagonally (Lemma 1.3); some oracle makes R cap V second
category (Lemma 1.4).

*Argument (GUESS on one point).* Under CH in the ground enumerate its reals as x_xi. "r codes a meagre F_sigma set
containing x_xi" is a Pi^1_2 (indeed arithmetical in r and x_xi) formula phi_xi; no r satisfies all of them, also
after a Cohen real. If the oracles of the iteration can be chosen to contain this promise from the start (the
diagonal merging of Lemma 1.3), every initial stage keeps R cap V nonmeagre, and so does the whole iteration (a
meagre set is coded at a stage). Then non(M) = aleph1, so b = s = aleph1; Cohen reals at limit stages give
cov(M) = d = c = aleph2. The model would be in **cell 8** (rows plain or Q, T or S unknown) with **Tr true**,
refuting 'Tr => b > aleph1', 'Tr => non(M) > aleph1' and, since s < c, 'Tr => I'.
*Stops at:* whether Shelah's iteration theorem allows an arbitrary extra promise of this form at stage 0. I have not
read chapter IV; the web search (section 9) found no statement of the cardinal invariants of the model.
*Next:* read Proper and Improper Forcing IV, the iteration lemma for oracle-c.c.; the promise is of the same kind
as those Shelah uses (no solution of aleph1 Pi^1_2 formulas, robust under one Cohen real).

### 2.3 Tr with c > aleph2 (Dow 2022). PUBLISHED (read in part)

Dow, Theorem 5.1: if kappa > omega1 is regular, GCH holds below kappa and diamond holds on the ordinals below kappa
of cofinality omega1, there is a finite-support ccc iteration of length kappa forcing Tr. Read: the statement,
Lemma 2.14 (its condition (1): every P_lambda-name of a sigma-centred poset (of size < kappa) is used at some stage
before lambda + lambda), Lemmas 3.11, 3.12 and most of 4.1 and 4.3. L with kappa = aleph3 satisfies the hypotheses.

*Values.* By condition (1), MA(sigma-centred) holds for posets of size < kappa: a sigma-centred poset of size < kappa
and fewer than kappa dense sets lie in an initial stage (kappa regular, ccc), and the poset is used later and is
still sigma-centred there. So p = t = c = kappa = aleph3, hence b = d = s = cov(M) = non(M) = c and 2^aleph1 = c.
Not determined: MA(aleph1), Souslin trees. OCA fails, because OCA implies b = aleph2 (Todorcevic, quoted in Moore
2021, read) while b = aleph3. PFA fails (c > aleph2). The two-column principle fails (b = c, rule 'BE => ~CT').
Status: REALISED (paper) as a forcing over L, with the proof published; not checked here line by line.
*Repair (referee, axioms-check-3.md section 5).* Condition (1) of Lemma 2.14 cannot be met as printed: for lambda = omega1
there are at least aleph2 names and only aleph1 stages before lambda + lambda. Replace it by a bookkeeping function on kappa
minus the guessing stages that lists every name of a poset of size < kappa (there are kappa of them, by GCH below kappa
and ccc) cofinally often. The proof uses (1) only for Cohen, Hechler, the almost disjoint family posets, the posets P_a,
the Q-set posets and closure under sigma-centred posets of size < kappa, so it goes through, and so do the values above.
The yaml entry is therefore `kind: paper` (the published bookkeeping needs this repair).


### 2.4 Theorem A: Tr by a finite-support iteration without OCA. PROVED HERE (DRAFT, NOT CHECKED, four gaps)

*Setting.* Ground L (or CH, 2^aleph1 = aleph2, diamond on omega1 and diamond on S^2_1). A finite-support ccc
iteration of length omega2, iterands of size aleph1. Free coordinates (any bookkeeping, with Cohen reals
cofinally): Knaster posets (sigma-centred, sigma-linked, random, Hechler, the Q-set posets, Mathias-Prikry) and
Souslin trees used as forcings. At lambda in S^2_1 where the diamond sequence guesses a P_lambda-name of a
nontrivial automorphism: the killing poset T_lambda. Claimed conclusion: Tr, c = 2^aleph1 = aleph2.

*Towers.* An omega1-tower is a coherent family (h_a)_{a < omega1} of partial functions N -> N with domains
increasing mod finite; h fills it if h extends every h_a mod finite. A gap is the case h_a = chi_{A_a} on B_a.
- (T1) Knaster posets fill no unfilled tower. If p_a forces "h_a above m is contained in the name h" for
  uncountably many a with one m, take an uncountable pairwise compatible subfamily: those h_a agree pairwise above
  m, and their union fills the tower in the ground. PROVED HERE.
- (T2) Forcings adding no reals fill none. FS limits fill none: at cofinality omega uncountably many of the p_a lie
  in one P_n and the argument runs in V[G_n]; at larger cofinality the filler appears at an earlier stage.
  PROVED HERE.

*Dow's cohering principles hold in V[G]* (Dow 2022, Definitions 2.3 and 2.8, read), with Cohen and almost
disjoint family posets at reflecting stages in place of his use of b = kappa:
- omega^omega-cohere. If a coherent family {h_f : f in omega^omega} had no global h, reflect to a stage lambda of
  cofinality omega1 where it has none in V[G_lambda]; take a cofinal <*-increasing f_xi (CH at the stage) and a
  Cohen c in omega^omega over V[G_lambda]. The tower h_{f_xi} restricted below c is unfilled in V[G_lambda][c]
  (density argument with c(n) > m), stays unfilled by (T1), (T2), and the killing posets if it is designated; but
  h_c fills it. Contradiction.
- P-cohere: the same with an almost disjoint family a(i), i < omega1, added by finite conditions (Knaster).
- With these, Dow's Lemma 2.9 (read with proof): a set outside triv(Phi) contains two disjoint sets outside it; and
  Lemma 2.4 (read): given increasing a_n with complements outside triv(Phi), some b outside triv(Phi) is almost
  disjoint from all a_n. These reflect to Phi_lambda for club many lambda.

*The killing poset* T = T_lambda in N = V[G_lambda] (CH, diamond on omega1, countable models M_d guessed by it).
Build a tower (B_a, A_a)_{a < omega1}, A_b cap B_a =* A_a, with N \ B_a outside triv(Phi). T is the set of p : dom p
-> 2 with p =* chi_{A_a} on B_a for some a, ordered by extension.
- Successor: B_{d+1} = B_d u E with E outside triv(Phi) and the complement still outside (Lemmas 2.4, 2.9);
  A_{d+1} = A_d u A with A a Cohen subset of E over M_d. Predense sets of M_d stay predense.
- Limit: B_d contains all earlier B_a mod finite, complement outside triv(Phi); A_d = X cap B_d for X generic for
  the earlier part over M_d.
- Killing: for the names Y in M_d, A can be chosen so that T forces "Y cap Phi(E) differs infinitely from Phi(A)".
  Otherwise, for comeagre many A, Phi(A) cap Phi(E) agrees mod finite with one of countably many Borel maps
  phi_{p0,Y,m}(A) = {j : some r <= p0 compatible with chi_A on E forces j in Y}, and Phi is trivial on E by
  Velickovic's lemma (quoted with its comeagre form as Lemma 1.1 of Shelah-Steprans 1994, statement read);
  contradiction. Hence T forces the tower (Phi(B_a), Phi(A_a)) unfilled; designate it. T adds X with
  X cap B_a =* A_a; in V[G] the image of X under an extension of Phi would fill it. So Phi_lambda does not extend.
- T is ccc and keeps every designated tower unfilled and every statement "no real meets all of aleph1 given
  conditions" that countable posets keep (the conditions put into the M_d). It keeps a ground Souslin tree.

*Gaps.* (g1) That T keeps an omega-splitting family and an unbounded family: the argument "countable posets keep
it, put the dense sets into the models" is sketched only. (g2) FS limits keeping s = aleph1, b = aleph1 and
cov(N) = aleph1 (for G2 cov(N) = aleph1 is the planned witness of not MA(aleph1)); FS iterations of
sigma-centred posets add no random reals, but the T's are not sigma-centred. (g3) Plain rows (no uncountable
Q-set): the property of `universe-combinations.md` for cell 8 plain S was not shown to be kept by T. (g4) Power
rows: the diamond on S^2_1 gives 2^aleph1 = aleph2; the generic towers added by Add(omega1, .) need the ideal
triv(Phi), so work only for nowhere trivial automorphisms.
*Consequences if (g1), (g2) hold.* Tr with b = s = aleph1 < cov(M) (cell 7 and 8 Q rows with Q-set posets), Tr in
cells 5, 3 and 1, Q rows, and in G2. This would refute, without large cardinals or OCA, 'Tr => b > aleph1',
'Tr => non(M) > aleph1', 'Tr => I', 'D => ~Tr', 'Tr => MA(aleph1)', 'Tr => t > aleph1'.
*Next:* a second reader; then (g1) by Shelah's oracle method (the promise is of the form of his Lemma 1.2), (g2)
by a preservation theorem for "every real of the extension avoids ... " at FS limits (Judah-Shelah), (g3) by
finishing with a Souslin tree from a pair (no reals added, Q-sets destroyed) after killing tree-names of
automorphisms.

## 3. Question 2: Tr in the cells, starting from Model 8a

### 3.1 Cell 6B, Q rows: Tr false and OCA(aleph1) false. PROVED HERE (assembled from LEAN)
Witnesses: `realised_qSet_measured`, `realised_qSet_measured_noSouslin` (`Forcing/MeasuredModel/Final.lean`), a CS
iteration of length omega2 over a ctm M of GCH alternating Laver forcing with the splitting posets with measured
creatures (and Souslin trees in the second).
- The iteration is an `IsAlternation F` for the splitting poset F of `exists_measuredSplitting`, whose fields satisfy
  F.𝒲 = `widths M.carrier` and F.𝓑 = `CreatureQSet.Bound M.carrier` (LEAN, statement read).
- `isAlternation` (`Forcing/LaverAlternation/Iteration.lean`) calls `IsLocalizing.avoiding`
  (`Forcing/CreatureModel/Iteration.lean`), whose proof applies `localizesIn_iteration` to the field
  `F.localizes` at the splitting stages and to `isLocalizing_laver` (Laver property) or `isLocalizing_laverTrees`
  (trees) at the others. Its result, at every stage beta <= omega2 and so at the last, is
  `LocalizesIn (widths M) (Bound M) M W` (LEAN as a term inside that proof; not a named theorem). This is the same
  statement as for cells 4 and 9 (`axioms.md` 3.3), with the same numbers `Num.P`, `Num.s'`.
- **Tr fails**: the computation of `axioms.md` 3.3 applies word for word (g = `Num.s'`, f(j) = 2^{P(j)}), and M
  satisfies CH; Lemma 3.2.1.
- **OCA(aleph1) fails**: the computation of `axioms.md` 9.2, Attempt 1 (L_j = k_j, c = `Num.s'`; the code of
  H_{L_j} is below 2^{P(j)^2} <= tower 2 (P j), a bound in `Bound M`; c(j) 2^{L_j + 1} 4^{-L_j} = 2^{1 - 3k_j/4}
  -> 0), with 2.9 (d) of `axioms.md` in the form for capture at infinitely many levels. Hence also OCA fails.
  This was not decided by b, since b > aleph1 in cell 6B.
- Formalising: state `LocalizesIn (widths M) (Bound M) M W` for the last model as a theorem (it is already proved
  inside `IsLocalizing.avoiding`), then the two lemmas of `axioms.md` 3.2.1 and 2.9 (d).

### 3.2 Other cells

- *OCA is fragile.* Moore 2021, Theorem 2 (statement read): if OCA holds and Q is ccc, adds a real and adds no
  dominating real, OCA fails after Q. Todorcevic: OCA => b = aleph2. So OCA-based Tr in a cell needs b > aleph1
  (cells 1, 2, 2B, 5, 6, 6B), and the forcings applied to Model 8a must add no reals (Souslin trees: done in
  `axioms.md` 4.1) or be proper and not ccc, or add dominating reals.
- *Random reals over Model 8a* (cell 6 plain S): OCA fails (Moore; also a Sierpinski set gives MF, `axioms.md`
  2.9 (b)). Tr there is the question of section 5.
- *Cell 5 (s = aleph1) with OCA.* Attempt: run the iteration of 8a with Hechler reals and keep the splitting family
  a_xi of the ground as in the Hechler-Souslin argument (countable traces). *Stops at:* the OCA posets (finite
  K0-homogeneous subsets of a set Y) need not have countable traces: for p and a countable K the trace
  {q in K : q compatible with p} depends, for each point y of p outside K, on the set {x in Y cap K : {x,y} in K0},
  the trace on a countable set of an open set not coded in K; there can be continuum many. *Next:* use a splitting
  family that is preserved by all posets with the Knaster property together with a "Y-trace" argument, or replace
  s = aleph1 by a property that OCA posets visibly keep.
- *Cell 1, Q rows and power rows.* t = aleph1 must be obtained without adding reals, but forcing with a Souslin tree
  destroys every uncountable Q-set (`axioms.md` 4.1), and the sigma-closed posets that add a Souslin tree or subsets
  of omega1 collapse c when CH fails (a condition can code any ground real at its top level). Power rows: Model 8a
  needs every subset of omega1 of a stage treated, so it cannot start from 2^aleph1 = aleph3. *Stops* in both cases.
- *G2 (t > aleph1, Souslin's hypothesis, no MA(aleph1)) with OCA.* The mixed iteration keeps a filling function f.
  Posets with precaliber aleph1 keep f filling (PROVED HERE: given an uncountable S-dot, take p_xi forcing distinct
  points alpha_xi into it, an uncountable centred subfamily, and a level n at which the alpha_xi of the subfamily
  take all values below n; a common extension of finitely many of them forces the same for S-dot). *Stops at:* the
  OCA posets are ccc but I see no precaliber or Knaster property for them. Unfinished.

## 4. Question 3: Tr false in rows where only Tr or nothing was known

### 4.1 Lemma A. PROVED HERE

*If W is a transitive extension of V with P(N)^W = P(N)^V and Tr fails in V, then Tr fails in W.*
Let Phi in V be a nontrivial automorphism of P(N)/fin. The algebra P(N)/fin is the same in W, and Phi is still an
automorphism of it. If an almost permutation h induced Phi in W, then h, a real, lies in V, and "h induces Phi" is
a statement about h, Phi and P(N) only, so it holds in V. Contradiction. QED
(The converse fails in general: a new automorphism may appear. Todorcevic showed that forcing with the tree S
keeps Tr over PFA(S) (PUBLISHED, not read; found by a web search).)
Forcings to which it applies: Souslin trees, sigma-closed posets, the tree poset R of `universe-combinations.md`
and its countable-support iterations over CH, any forcing adding no reals.

### 4.2 Theorem B. PROVED HERE* (on Shelah-Steprans 2000, Theorem 2.1, read with all its lemmas)

*Recall* (Shelah-Steprans, "Martin's axiom is consistent with the existence of nowhere trivial automorphisms",
arXiv math/0011166). kappa regular uncountable; C a closed unbounded subset of kappa, closed under limits of
omega1-sequences, with kappa \ C unbounded. A finite-support iteration P_kappa: at eta in C (eta > 0) the poset
Q(S_eta) adds a permutation F_eta and a set A_eta extending the tower S_eta = {(A_z, F_z, B_z) : z in C cap eta},
with B_eta = P(N) cap V^{P_eta}; at eta not in C, a ccc poset chosen by bookkeeping. They prove: P_alpha is ccc for
all alpha (Lemma 2.10; for eta not in C any ccc poset is allowed), and the automorphism Psi defined by the towers is
nowhere trivial (Lemmas 2.11, 2.12, Theorem 2.1).

*Repair (referee, axioms-check-3.md section 4).* As printed (B_eta = P(N) cap V^{P_eta}) the map Psi is not onto: the
Cohen real of P_1 is not in its range, so the printed proof gives an embedding, not an automorphism. Put instead
**B_eta = P(N) cap V^{P_{eta+1}}** for eta in C. Then Psi is onto (if Y is in V^{P_{xi+1}}, F_xi^{-1}(Y) is in B_xi),
well defined (coherence of the tower on B_xi), and nowhere trivial (their Lemma 2.11 gives, for psi and A in V^{P_xi},
an infinite Z inside A in V^{P_{xi+1}}, so in B_xi, with psi[Z] disjoint from F_xi(Z)). The chain condition has to be
reworked, because a promise at gamma may now depend on G(zeta), zeta < gamma: the referee uses the dense set D_alpha of
conditions whose support in C contains the levels of all promises and whose promises below each coordinate agree, and
a common extension in which each coordinate follows its predecessor in the merged list of coordinates from k on. Below,
"Lemma 2.10" means this repaired version; the relativisation to V[b] is unchanged (B_alpha, Q(S_alpha) and D_alpha are
the same in V[G_alpha] and V[b][G_alpha], since T adds no reals there). Theorem B and the corollaries of 4.3 hold after
the repair (verdict CORRECT AFTER REPAIR).

*Modification.* V = L, kappa = aleph2, T a Souslin tree of L. At eta not in C use, by bookkeeping, every
sigma-centred poset of size aleph1 of the stages (version 1), or every poset Q of size aleph1 with Q x T ccc at its
stage (version 2; this contains version 1).

*Claim: P_kappa x T is ccc, so T is Souslin in V[G].* Let b be T-generic over V. T is omega-distributive, so V and
V[b] have the same countable sequences of ordinals. Show by induction on alpha that P_alpha (the poset of V) is ccc
in V[b]. Assuming P_alpha is ccc in V[b], i.e. P_alpha x T is ccc, T is Souslin in V[G_alpha] for G_alpha generic
over V[b], so V[G_alpha][b] = V[b][G_alpha] has no reals beyond V[G_alpha]; hence the iterands Q(S_eta) and the
sets B_eta are evaluated in V[b][G_eta] exactly as in V[G_eta], and forcing statements of V about P_alpha remain
true over V[b] (every generic over V[b] is generic over V, and the statements are absolute). Then the steps of
Lemma 2.10 go through in V[b]:
- eta not in C: Q_eta is sigma-centred in V[G_eta], hence in V[b][G_eta]; in version 2, Q_eta x T ccc in V[G_eta]
  means that Q_eta is ccc in V[G_eta][b].
- eta in C, cf(C cap eta) not omega1: Q(S_eta) has a sigma-centred dense subset (cofinality < omega1; persists) or
  the Knaster argument of Lemma 2.9 (cofinality > omega1), which uses only that cofinality, the density
  observation (2.9) and a pigeonhole on finite (a, f); all of these hold in V[b][G_eta], since V[b][G_eta] is a ccc
  extension of V. (Conditions with equal a, f and alpha are even centred: their B-parts can be joined.)
- eta in C with cf(C cap eta) = omega1: the proof of Lemma 2.10 takes omega1 conditions, extends them into the dense
  set P*_alpha (Lemma 2.6, a density statement about the poset of V, absolute), thins them by Delta-system and
  pigeonhole (in V[b], same omega1), chooses mu in C cap eta and the extensions p<mu>+ of Lemma 2.7, uses the
  induction hypothesis at mu + 1 to get compatible restrictions below some r, and finally applies Lemma 2.8 in the
  model V[G_{mu+1}] with G_{mu+1} generic over V[b] through r. The quotient there is the same poset as in V[G_{mu+1}]
  (same reals), Lemma 2.8 gives an explicit common extension, and compatibility in P_alpha is absolute.
So P_kappa x T is ccc; T is a ccc normal omega1-tree in V[G], hence Souslin.

*Conclusion.* In V[G]: Psi is nowhere trivial (their proof is unchanged), MA(sigma-centred) holds for aleph1 dense
sets (bookkeeping, both versions), so t > aleph1 and hence c = 2^aleph1 = aleph2 (CH holds at the stages, which have
size aleph1); T is Souslin, so MA(aleph1) fails. This is **G1 with Tr false**. Values: ~BN, C, TC, ~Co, ~O, C2, ~X,
~Tr, ~PF.

### 4.3 Corollaries

- **Cell 1, plain T, Tr false.** Run version 1 with a pair of Souslin trees S, T of L whose product is ccc (use the
  tree S x T in the Claim; S x T is a two-step iteration of Souslin trees, hence omega-distributive). Then force with
  T. No reals are added, so Tr fails by Lemma A; t = aleph1 (Farah, "OCA and towers", Lemma 2, read last round);
  s, b, d, cov(M), non(M) stay at c by ccc and no new reals; no uncountable Q-set (`axioms.md` 4.1); S stays Souslin.
- **Cell 1, plain S, Tr false.** Run version 2 with a coherent Souslin tree S, then force with S. As in
  `universe-combinations.md` (proved in Lean for the iteration without tower stages,
  `Forcing/CoherentTree/Models.lean`), every S-name of a Souslin tree is destroyed by a poset Q of size aleph1 with
  Q x S ccc, which the bookkeeping has met with aleph1 dense sets. Lemma A gives Tr false.
- **Cell 1, power T, Tr false.** Ground L[Add(omega1, aleph3)] (CH, 2^aleph1 = aleph3, a Souslin tree T of L survives
  the sigma-closed forcing). At eta not in C use, cofinally often, Cohen forcing, Hechler forcing and Mathias-Prikry
  forcing MP(U) for any ultrafilter U of the stage (no bookkeeping over names is needed, so 2^aleph1 = aleph3 does
  no harm; B_eta has size aleph1 since the stages have aleph1 reals). All are
  sigma-centred, so the Claim keeps T. MP(U) gives s > aleph1 (its real is almost inside or almost disjoint from each
  stage set); Hechler gives b > aleph1 and non(M) > aleph1 (a dominating real makes the stage reals meagre); Cohen
  reals give cov(M) > aleph1; c = aleph2 and 2^aleph1 = aleph3 by ccc and counting; then t = aleph1, since t > aleph1
  would give 2^aleph1 = c. Tr fails by Theorem 2.1 of Shelah-Steprans (which does not use CH beyond the sizes of the
  stages). Values: ~BN, X, ~D, Hu, Me, R, M, ~C, ~Co, E, ~O, ~Z, ~Pa, ~Tr.
- Not obtained: cell 1 power S (the tree poset R needs countable supports, which the tower iteration does not
  allow; forcing with R after the tower iteration keeps Tr false by Lemma A, but I could not show that a
  countable-support iteration of R over a model of c = aleph2 adds no reals and keeps aleph2); the Q rows of cell 1
  (t = aleph1 is obtained there by posets that keep an omega1-tower, and Q(S) adds a pseudo-intersection of the tower
  {A_z}, so it may extend such towers); cells with b = aleph1 or s = aleph1 (Q(S) adds a pseudo-intersection of a
  generic tower and may add dominating or unsplit reals).

## 5. Question 4: Tr in the random models (cells 6, 9, 11P, 7; models 9 to 9e, A, A1, random over MA)

In all of them cov(N) = c, hence r = c (cov(N) <= r).

*Obstructions to the known constructions of a nontrivial automorphism.* PROVED HERE.
- **No bowtie when r > aleph1** (or just: when for every aleph1 reals some real is random over a model containing
  them, as in the measure-algebra models). Let (D_a, f_a) be a bowtie. In the measure algebra extension, the D_a and
  f_a lie in V[G|S] for some S of size aleph1, and a real x random over V[G|S] exists. Fix d; take a > d. D_a \ D_d is
  infinite and f_a has no fixed points, so it contains infinitely many disjoint pairs {k, f_a(k)}; x separates each
  with probability 1/2, independently, so x separates infinitely many. Then x cap (D_a \ D_d) is not almost
  f_a-invariant, for every d: contradiction. (In the finite-support random iteration A, A1 the same holds with a
  random real of a later stage over the stage containing the bowtie.)
- No P-point of character aleph1 (u >= r = c); the Baumgartner-Velickovic construction needs one.
- The Shelah-Steprans slalom criterion fails (`axioms.md` 9.5, attempt 1).
- Diamond(LP) fails, since it gives a bowtie (Brian-Dow Thm 3.3).
- The Cohen method (gap recursion of Shelah-Steprans 1989 and Brian-Dow) needs each new real to cut a countable
  gap; attempt 2 of `axioms.md` 9.5 stops there.

*Attempts at Tr.*
- **T1: Borel reading.** In the measure-algebra extension every real is a Borel function of countably many random
  coordinates, coded in V. A name for Phi(a), a in V, is such a code; the map from a to a code lies in V once a name
  for Phi is fixed. One would like to apply Tr of V (in Model 8a) to an automorphism of V built from these codes, for
  example a -> (the value of the code at a measure-generic point). *Stops at:* this map is only defined up to a null
  set depending on the pair (a, a'), and V has no point outside aleph2 null sets; it is not a homomorphism in V.
  The homomorphism property holds almost everywhere for each pair, which is the situation of Farah-Shelah
  Lemma 4.9 and Corollary 4.10 (continuous representations that agree on a conull set agree everywhere). This
  needs a continuous representation of Phi on a large set first, which is what their Q_x steps provide and the
  measure algebra does not.
- **T2: Velickovic's criterion** (quoted in Shelah-Steprans 1994, Lemma 1.1: countably many Borel functions that
  together lift Phi on a comeagre set give triviality). The natural set on which a lifting is "read" from V is
  P(N) cap V, which is meagre (but not null) after a random real. *Stops at:* the criterion needs comeagre; a
  measure version (conull) would be what random reals offer, and I do not know whether Velickovic's argument works
  with "conull" in place of "comeagre" (it uses the Kuratowski-Ulam theorem; Fubini is the measure analogue).
  *Next:* this is the most promising line: prove "countably many Borel functions lifting Phi on a conull set =>
  Phi trivial" by redoing Velickovic's proof with Fubini, then show that in the random extension of a model of Tr
  plus OCA, an automorphism has such a lifting on the set of reals random over V.
- **F1: copy the Cohen argument with random reals.** Over a CH stage M, a random real x realises the trivial
  ideal-gap over M cap P(N), and its image under the automorphism can be chosen freely among reals random over M.
  *Stops at* the next new reals h(x), as before.

Brian and Dow (2603.07214, Question 3.4) ask this for random reals over CH; I found no answer (search in section 9).
Unfinished; not proposed as an open problem of ours, since it is their published question and my attempts are
recorded above.

## 6. Question 5: variants that differ only in Tr

With all thirteen exact properties fixed, both values of Tr are now realised (REALISED, paper) in:
- **G1** (t > aleph1, a Souslin tree, so not MA(aleph1); c = 2^aleph1 = aleph2): Tr true in `axioms.md` 4.1 before the
  last forcing (OCA, checked); Tr false by Theorem B.
- **Cell 1, plain T**: Tr true (`axioms.md` 4.1, pair of trees, checked); Tr false (4.3).
- **Cell 1, plain S**: Tr true (`axioms.md` 4.1, coherent tree, checked); Tr false (4.3).
- **G3** already had both (Model 8a or 12; V^P over Model 12).
Other rows with one value: cell 1 power T now has Tr false only; cell 6B Q T and Q S have Tr false only (3.1). In the principles, the Tr-true and Tr-false models
also differ in OCA (true / unknown) and NSV (false / unknown).

## 7. The principles

### 7.1 OCA(aleph1) in the Q rows of cell 6B: settled, false (section 3.1)
The question of `axioms.md` 9.2 is answered by the localisation already in Lean; Attempt 2 there is no longer
needed. Cell 6 Q rows have no model.

### 7.2 The two-column principle, and NSV in the Laver models
No progress this round beyond `axioms.md` 9.3 and 9.4; see the log for the time spent.

## 8. What to formalise

1. Lemma A: short, a statement about two transitive models with the same subsets of N.
2. Theorem B: needs the Shelah-Steprans iteration in Lean (towers of permutations, the posets Q(S), the ccc proof
   of Lemma 2.10), then the product-with-T relativisation. Large; it would also give Tr false with MA in Lean (their
   theorem itself), a Lean version of G3 with Tr false.
3. Cell 1 plain T / plain S / power T with Tr false then follow from existing Lean tools (Souslin pair extension,
   coherent tree, large power ground) plus Lemma A.

## 9. Log (UTC, 23 December 2026)
Only 00:02:50, 00:04, 00:27:46, 00:30:56 and 00:36:46 were read from `date`; the boundary 00:12:45 is approximate.

- 00:02:50-00:04:00. Started; read the reference list of Brian-Dow 2601.19999 (to find the model of Tr with c > aleph2:
  their [7] is Dow 2207.10557).
- 00:04:00-00:12:45 (Q1, Q3). Downloaded and read Dow 2207.10557 (abstract, sections 2-5 in part) and Shelah-Steprans
  math/0011166 (all of section 2 and section 3). Read Farah et al. 2201.11618, section 7.1 (oracle-c.c., Lemma 7.1
  sketch). Read Shelah-Steprans 1994 (math/9308214), section 1 and the oracle lemmas. Searched the web for the
  cardinal invariants of Shelah's oracle model (query on oracle-c.c., non(M), nonmeagre ground reals): nothing.
- 00:12:45-00:27:46 (Q1, Q2, Q4). Re-read Farah-Shelah sections 4.4-5 and Moore 2021 section 1. Web search on random
  reals and triviality (found: Todorcevic's PFA(S) paper on Souslin forcing keeping Tr; Brian-Dow's remark that the
  random case is open). Worked out 2.1 (bowtie from b = aleph1; slaloms; weakening the measurable), 2.2, 3.
- 00:27:46-00:30:56 (Q3, Q4, Q5). Wrote this file: Theorem B and its corollaries (4.2, 4.3, worked out in the
  previous slot together with Lemma A), the bowtie obstruction (5), attempts T1, T2, F1, the variants (6).
- 00:30:56-00:36:46 (principles, Q2). Read the interfaces `SplittingPoset`, `IsLocalizing`, `IsAlternation` and
  `exists_measuredSplitting`: the measured posets do localise, which settles 6B Q (3.1). Rechecked the successor
  step of Theorem A (the names Y range over T-names whose antichains lie in M_d; the forcing relation must use
  conditions r of the earlier part together with the pattern of A on E, which is why Velickovic's lemma is needed)
  and wrote 2.4 with its gaps. Rechecked the hypotheses of Shelah-Steprans Theorem 2.1 (kappa regular, C closed
  under omega1-limits; no GCH needed beyond the sizes of the stages).
- Time honesty: the attempts recorded above add up to about 34 minutes of this session in all (00:02:50 to 00:36:46), not 30 minutes per
  question. Questions 1 and 3 had most of it (with the reading); question 4 (random models) a few minutes of
  new work beyond `axioms.md` 9.5; the two-column principle and NSV in the Laver models had none this round.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
