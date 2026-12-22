# Parcel `axioms`: Tr, and the relations among the principles

Labels: PROVED HERE (paper proof below, no independent check), PROVED HERE* (same, but uses a standard fact that is
named and not proved), PUBLISHED (read), PUBLISHED (not read), LEAN, GUESS. Nothing here was formalised and no Lean
was compiled; LEAN means the declaration was read. Lean paths are under `lean/TopologyByExample/`.

Notation. Tr: every autohomeomorphism of beta N \ N is trivial. DS: diamond for stationary systems. OCA(aleph1): OCA
for sets of size aleph1. NSVs: sigma-centred NSV tower. TC: the two-column principle (`Hypothesis`). FS, CS: finite,
countable support. Models 9b and 9d finish with a Souslin tree T forcing (see 2.6).

## 1. Values in the library models

"dep": not decided by what the construction (a bookkeeping) guarantees; see section 6. "open": not settled here.

| Model | Tr | diamond | DS | t=c, MA(s-c) | c=aleph2 | OCA | PFA | NSV | NSVs | TC |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| 1  | F | T | T | T | F | F | F | T | F | F |
| 2  | F | F | F | F | T | F | F | T | F | T |
| 3  | F | F | F | F | F | F | F | T | F | open |
| 4  | dep | F | F | T | T | dep | F | dep | dep (= NSV) | F |
| 5a | F | T | F | T | F | F | F | T | F | F |
| 5b | F | F | F | F | T | F | F | T | F | F |
| 6  | dep | F | F | T | T | F | F | T | T | F |
| 6b | dep | F | F | T | T | F | F | T | T | F |
| 7a | dep | F | F | T | T | F | F | T | F | F |
| 7b | dep | F | F | F | T | F | F | T | F | F |
| 8  | dep | F | F | T | T | dep | F | F | F | F |
| 9, 9a | open | F | F | F | T | F | F | T | F | F |
| 9b, 9c, 9d, 9e | open | F | F | F | T | F | F | T | F | F |
| 10 | dep | F | F | F | F | dep | F | dep | dep (= NSV) | open |
| 11, 11a | F | F | F | F | T | F | F | open | F | F |
| 12 | T | F | F | T | T | T | T | F | F | F |
| 13 | F | F | F | F | T | F | F | T | F | open |
| 13a | F | F | F | F | T | F | F | T | F | F |
| A, A1 | open | F | F | F | T | F | F | T | F | F |
| B  | F | F | F | F | T | F | F | T | F | open |
| B1 | F | F | F | F | T | F | F | T | F | F |

Hypothesis and status, by column.

* **Tr.** 1, 5a: CH, LEAN (`OpenProblems/Resolved/RemainderNontrivialUnderCH.lean`). 2, 5b: Cohen reals over CH
  (3.2), PUBLISHED (read). 3: the same with a sage Davies tree, PUBLISHED (read). 11, 11a, 13, 13a, B, B1: Laver
  property over CH (3.2), PUBLISHED (read). 12: OCA, LEAN.
* **diamond.** 1 LEAN; 5a: Add(omega1, k) adds a diamond sequence, standard (not re-read). F elsewhere, not CH.
* **DS.** 1 LEAN. 5a: DS gives diamond at every regular uncountable k, hence GCH, but 2^aleph1 > aleph2 there.
* **t = c.** 4, 5a, 6, 6b, 7a, 8, 12: MA(sigma-centred) with c = aleph2, or CH. F in 7b by the notes' t < b; in 2, 3,
  5b, 9*, 11*, 13*, A*, B* since t = aleph1 < c. 10: section 2.5.
* **OCA.** b = aleph1 refutes it in 1-3, 5a, 5b, 9-9c, 13, 13a, A, A1, B, B1. NSVs + t > aleph1 in 6, 6b (2.3).
  NSV + not NSVs in 7a, 7b, 9d, 9e (2.3). In 11, 11a: OCA => Tr, and Tr fails.
* **PFA.** Fails without MA(aleph1) or with c =/= aleph2. In 4, 6, 8: set forcing over L keeps square at large
  cardinals, which PFA refutes (Todorcevic; PUBLISHED, not read).
* **NSV.** 1, 5a: CH (2.1). 2, 3, 5b, 7a, 7b, 9-9e, A, A1: CH then Knaster forcing (2.1). 13, 13a, B, B1: the
  parametrised diamond of non(M) (2.2). 6, 6b: LEAN. 8, 12: LEAN, from OCA(aleph1) + MA(aleph1).
* **NSVs.** 6, 6b T (6: MA(aleph1) makes the ccc poset sigma-centred). 8, 12 F, no NSV tower. The rest: 2.4.
* **TC.** 2 LEAN (`Axioms/Independence/CohenTwoColumns.lean`). F: b = c in 1, 4, 5a, 6, 6b, 7a, 7b, 8, 11, 11a, 12;
  cov(N) = c in 9-9e, A, A1; 2^aleph1 > c > aleph1 in 5b, 13a, B1 (2.7).

## 2. Hypotheses with proofs, Part 2

### 2.0 Notation for NSV towers
A is an increasing omega1-tower, C a club. A triple (x,a,k) of C has x < a and (x,a] disjoint from C; its set is
(A_a \ A_x) \ k. A condition p has two finite sets of triples with unions U0(p), U1(p) disjoint. Conditions p, q are
compatible iff U0(p) and U1(q) are disjoint and U1(p) and U0(q) are disjoint. So pairwise compatible finite sets have
a common bound, **linked = centred**, and P(A,C) is sigma-centred iff some countable family Z of subsets of N
*separates* every condition p: some z in Z has U0(p) inside z and U1(p) disjoint from z.
If C' contains C, then P(A,C') is a suborder of P(A,C) with the same compatibility.

### 2.1 CH => NSV; Knaster forcing keeps NSV towers. PROVED HERE
*Construction.* By CH list as E_v (v < omega1) all countable sets of pairs of finite sets of triples. Build A_d
recursively, keeping N \ A_d infinite. Successor: add half of the complement. Limit d: go through all v < d with E_v
supported below d, each infinitely often, with points t_0,...,t_{s-1} already omitted. At a step for v choose n larger
than all omitted points and all numbers used. For each of the finitely many traces (U0 cap n, U1 cap n) that occur in
E_v choose one q in E_v with that trace and put (U0(q) u U1(q)) \ n into A_d. Then add A_a \ m for the next a of a
sequence cofinal in d, m large. What is in A_d so far is almost inside one A_a, so a new point t_s can be omitted.
*ccc.* Let W be an uncountable antichain in P(A,C). For limit points d of C choose distinct p_d in W not supported
below d. No triple straddles d: either a < d or x >= d. Press down so that on a stationary S the part of p_d below d
is constant, r. Let h_d be the part above. Take a countable E of h_d (d in S) with every (n, trace) that occurs in
some h_d (d in S), and let E = E_v. Take d in S beyond v and the supports in E. As A_d is almost inside A_x for x >= d,
the sets of h_d meet A_d inside some n0. Take a step n > n0 for v and the chosen q in E with the trace of h_d on n.
Beyond n the sets of q lie in A_d and those of h_d miss A_d. Below n they agree with those of h_d. So q and h_d are
compatible, and r is compatible with both. Hence two members of W are compatible, a contradiction.
*Preservation.* If Q is Knaster, P(A,C) stays ccc for C in the ground. A club of the extension contains a ground club
since Q is ccc; use the last remark of 2.0.

### 2.2 diamond(non(M)) => NSV. PROVED HERE
This is the parametrised diamond of Moore, Hrusak and Dzamonja; it holds in CS iterations of length omega2 of the usual
definable proper forcings when non(M) = aleph1 (their Thm 6.6, PUBLISHED (read)).
Run 2.1 with the limit step driven by a real y, all choices read from y. Given f coding the tower below d and a function
e -> p_e (e < d), let F(f|d) be the meagre set of y for which A_d fails some task E_r = {part of p_e above e : e < d,
part of p_e below e is r}. Let g(d), avoiding F(f|d) stationarily often, define A_d. Given an antichain, code it with
the tower into f. On the stationary set of correct guesses press down as before; discard the (n, trace) that occur only
boundedly often; at a late d the trace of the part of p_d above d occurs in E_r, and the proof of 2.1 ends the same way.

### 2.3 OCA(aleph1) and NSV
* **OCA(aleph1) => (P(A,C) ccc iff sigma-centred).** PROVED HERE. Colour pairs of the at most aleph1 points
  (U0(p),U1(p)) in P(N)^2, open colour = incompatible. An uncountable open-homogeneous set is an uncountable antichain;
  a countable cover by the other colour is a cover by linked, so centred, pieces. Hence **NSV, ~NSVs => ~OCA(aleph1)**.
* **MA(aleph1) => (NSV iff NSVs).** Standard: under MA(aleph1) a ccc poset of size aleph1 is sigma-centred.
* **t > aleph1, NSVs => ~OCA(aleph1).** With MA_aleph1(sigma-centred) an NSVs tower gives a completely normal GammaN A
  (LEAN, `Spaces/CompactHausdorffBatch13SuslinNSV.lean`; stated for
  MA(sigma-centred) and not CH; that only its aleph1 case is needed is my reading of the argument, not a Lean statement).
  OCA refutes that (LEAN, `oca_not_completelyNormal_gammaN`); the proof applies OCA only to
  `range (tripleCode A)`, a set of size at most aleph1. Hence **t > aleph1, OCA(aleph1) => ~NSV**, without MA(aleph1).

### 2.4 Failure of NSVs
Let a*(Z,x) be the least b > x such that Z does not separate the condition with sets A_b \ A_x and A_{b+1} \ A_b.
**a*(Z,x) < omega1 for countable Z.** Otherwise one z in Z works for b < b'. Then z contains A_{b'} \ A_x, which almost
contains the infinite set (A_{b+1} \ A_b) \ A_x, but z misses A_{b+1} \ A_b. Contradiction.

* **NSVs => d_cl(omega1) <= c**, d_cl being the least size of a family of functions omega1 -> omega1 such that every h
  is bounded by a member at all points of a club. PROVED HERE. Given h take a club C whose consecutive members
  satisfy c' > h(c) + 1. A family Z for P(A,C) has a*(Z,c) + 1 >= c' > h(c) + 1 on C. There are c families Z.
  As d_cl(omega1) >= aleph2 by diagonalisation, **CH => ~NSVs**.
* **Homogeneous extensions of CH** (2, 3, 5b, 9, 9a-9c). PROVED HERE. The forcing is Cohen, random, or Cohen
  followed by random, on index sets. A name for the tower uses aleph1 coordinates S. By CH there are aleph1 names for
  countable Z up to permutations of coordinates fixing S. By ccc bound a*(Z_v,.) by a ground function a_v for each
  type v. A ground club with c' > sup_{v<c} a_v(c) + 1 defeats every Z.
* **FS iterations of length omega2 of sigma-linked posets over CH** (7a, 7b, A, A1). PROVED HERE*. The tower lies in an
  intermediate model of CH; choose C there with P(A,C) not sigma-centred. Z appears at a stage before omega2, by a
  sigma-linked tail (standard for lengths < c+). If R = union R_m is linked and forces P(A,C) = union Q_n centred, then
  {p : some r in R_m forces p in Q_n} is linked, so P(A,C) was sigma-centred already. Contradiction.
* **Random reals over 7a** (9d). PROVED HERE. Let V be a stage (CH) with the tower in V[x], x random on aleph1
  coordinates, Q = union Q_m the sigma-centred tail that adds a name for Z, and K the countably many new random
  coordinates. In V[x] let P(A,C) fail to be sigma-centred. Let b(r,n) be the Q-name for the Borel set forcing r into
  the n-th centred piece. Extend Q_m to an ultrafilter and take limits along it: D -> lim_m mu(b(r,n) cap (D x N)) is
  finitely additive on V-Borel sets and at most mu(D)mu(N), so it has a density f(r,n,m,N) in V. The pieces
  {r : f(r,n,m,N)(x) > mu(N)/2}, N clopen in 2^K, are linked: if r, r' lie in one and are incompatible for x in D of
  positive measure, some condition makes b(r,n) and b(r',n) meet in D x N, and forces compatibility. They cover, by
  Lebesgue density. So P(A,C) was sigma-centred in V[x], a contradiction.
* **2^aleph1 > c models** (5b, 7b, 9a, 9c, 9e, 11a, 13a, A1, B1). PROVED HERE. d_cl(omega1) = aleph3 > c. The ground
  adds aleph3 functions g_i with countable conditions. Suppose aleph2 functions club-dominate after the proper (or ccc)
  forcing P, which has a dense set of size at most aleph2. For aleph3 many i the same p forces g_i <= d on a club C_i, with the same name d. P
  and d lie in the model of some aleph2 coordinates; take i outside. Let N be a countable elementary submodel,
  delta = N cap omega1, s a lower bound of an N-generic sequence for the ground forcing with s_i of domain delta, and
  q <= p generic over N. Then delta is forced into C_i; extend q to decide d(delta) and put s_i(delta) larger.
* **CS iterations 11, 13, B** (Laver, Miller, Sacks). PROVED HERE*. The tower lies in an intermediate model V of CH.
  For a condition p and name Z, sup{b : p forces Z to separate everything in [x,b]} < omega1. By the standard fact that
  (p,Z) can be read in a countable closed sub-iteration, and that this value depends only on its isomorphism type, there
  are aleph1 types under CH. Choose C against all of them.

### 2.5 t < c in Model 10. PROVED HERE*
The iterands have size at most aleph1, so the first aleph2 Cohen reals stay nonmeagre (standard preservation, Judah-Shelah
and Brendle; not read). So t <= b <= non(M) <= aleph2 < c. MA(aleph1) therefore does not give t = c there.

### 2.6 The final Souslin tree in 9b and 9d. PROVED HERE
Take T a Souslin tree of the CH ground V. T adds no countable sequences, so V[T] satisfies CH and the Cohen, random and
FS sigma-centred posets of V are such posets in V[T]. The final model is that extension of V[T], and 2.1, 2.4, 2.7 apply.
The countable sets E_v are the same, so a tower of V built by 2.1 also works in V[T].

### 2.7 The two-column principle
* **TC <=> c regular, 2^{<c} = c and TwoColumns(c).** PROVED HERE. The injection gives |I| <= c and 2^|C_i| <= c. If I
  has a last element, 2^c <= c. So P(N) is an increasing union of cf(I) sets of sizes k with 2^k <= c, all < c. If c is
  singular, the sizes are cofinal in c, so 2^{<c} = c and c^{cf c} = 2^{cf c} <= c, against Konig. So c is regular,
  cf(I) = c and 2^{<c} = c. Transfer columns along a cofinal map c -> I. Conversely take I = c and initial segments of
  an enumeration of P(N). Hence **2^aleph1 > c, ~CH => ~TC**.
* **b = c => ~TC.** PROVED HERE. On N x N let L = {E : almost all columns of E are cofinite}, a proper filter; let E_v
  (v < c) list the sets not in L. Choose by recursion functions l_i < h_i < k_i with l_i eventually above all k_j (j < i),
  h_i eventually above, for each v < i, the first point of the column >= l_i(n) outside E_v (for the infinitely many
  columns where the complement is infinite), and k_i likewise above h_i. Put A_i = {l_i <= m < h_i}, B_i = {h_i <= m < k_i}.
  No A_i or B_i with i > v lies in E_v, so the premise of TwoColumns holds with L. All these sets are almost disjoint
  and A_i, B_i are disjoint. Given u, disjointness makes u injective. The set A_{u(S1)} cap A_{u(S2)} is finite, but it
  must realise all 2^k patterns of k further sets. Contradiction.
* **cov(N) = c => ~TC.** PROVED HERE. Split N into finite J_n with sum 1/|J_n| finite. L = {E : sum |J_n \ E|/|J_n| finite}.
  For E not in L a random g in the product of the J_n leaves E infinitely often (Borel-Cantelli), and is eventually
  different from any given function. As fewer than c null sets do not cover, choose graphs A_i, B_i of functions f_i, g_i
  leaving all earlier E_v, eventually different from all earlier functions and disjoint from each other. End as before.
* TC => every separable compact Hausdorff space of size > c contains beta N: LEAN (`containsBetaNat`). A topological
  consequence only; no converse found.

### 2.8 Other implications
* diamond => CH LEAN (`Axioms/SetTheoryFoundation.lean`); diamond => Souslin tree LEAN (`Forcing/Layer012.lean`, internal).
* PFA => OCA, not NSV LEAN (`Axioms/PFAConsequences.lean`); PFA => MA(aleph1) LEAN (`Axioms/ProperForcingAxiom.lean`);
  PFA => c = aleph2 PUBLISHED (not read).
* OCA => b = aleph2: Todorcevic, stated in Moore's 2021 OCA paper, PUBLISHED (read there, original not read). Whether
  OCA => c = aleph2 is treated as open there. OCA with OCA[ARS] gives c = aleph2 (same source).
* MA(sigma-centred) <=> t = c: Bell; Malliaris-Shelah. PUBLISHED (not read).
* **OCA does not give t > aleph1.** Farah, "OCA and towers in P(N)/fin", Thm 1, PUBLISHED (read): a forcing extension
  of L has OCA and t = aleph1. Lemma 1: a Souslin tree forcing preserves OCA. Lemma 4: OCA with a Souslin tree over L.
* Moore, Thm 2 (read): over OCA, a ccc forcing that adds a real and no dominating real destroys OCA.

## 3. Part 1: Tr

### 3.1 Positive: OCA
OCA => Tr. LEAN, `trivial_of_ocat` in `OpenProblems/Resolved/Helpers/OcaTrivial.lean` (De Bondt, Farah, Vignati). No MA is
used. OCA is applied, through `ocaSharp_of_ocat`, to coloured sets indexed by all reals or branches, of size c
(`selector_dichotomy`; `tree_branch_mem_Jsigma` with `nonempty_coverData`). The remainder is ZFC. So the proof does not
go through with OCA(aleph1), and 3.3 shows that no proof can.

### 3.2 Negative. Each of these gives a nontrivial autohomeomorphism
* CH: LEAN.
* A bowtie (D_a, f_a), a < omega1: Brian-Dow arXiv:2601.19999, Thm 2.1, PUBLISHED (read).
* diamond(LP) of the same paper: holds in CS iterations of length omega2 over CH of proper Borel posets with the Laver
  property (Laver, Mathias, Miller, Sacks, Silver). PUBLISHED (read).
* d_{f!,g}(F) = aleph1 for a filter F generated by an omega1-tower, f/(g k^g) -> infinity: Shelah-Steprans 2015, Lemmas 2.1,
  4.1, Cors 4.2, 4.3, PUBLISHED (read). In particular cof(N) = aleph1.
* A P-point generated by aleph1 sets (Baumgartner). PUBLISHED (not read; quoted in the survey arXiv:2201.11618).
* k Cohen reals over CH: Brian-Dow arXiv:2603.07214, Main Theorem, PUBLISHED (read). k < aleph_omega with no more
  hypothesis; k >= aleph_omega if there is a sage Davies tree of length k (k regular) or k^omega (k singular). Such trees
  follow from SCH and square at cardinals of countable cofinality, so exist over L. This gives Model 3 (k = aleph_omega).

**d = aleph1 is not enough**: Farah-Shelah, "Trivial automorphisms" (2014), from a measurable cardinal, has Tr with d = aleph1
and 2^aleph0 < 2^aleph1. PUBLISHED (read as reported in the survey).

### 3.3 OCA(aleph1) + MA(aleph1) + c = aleph2 does not prove Tr
Relative to PFA. Let P be the poset of one-to-one partial f on N preserving the intervals [2^n,2^{n+1}), with the number of
missing points of the intervals unbounded, ordered by almost-extension.
* P is countably closed and adds a nontrivial autohomeomorphism: Shelah-Steprans, arXiv:math/9308214, Lemma 2.2 and
  Thm 2.1, PUBLISHED (read). There MA is quoted to hold after forcing with P over PFA (Velickovic).
* P adds no omega1-sequence over PFA. PROVED HERE* from their Lemmas 2.1, 2.4-2.6: given aleph1 dense sets, collapse c to
  aleph1 with countable conditions, build a chain F of length omega1 meeting them with P(F) ccc, force with P(F), which adds a
  member of P above the whole chain. This iteration is proper, so PFA gives such a chain and bound in V, and the bound
  decides the sequence. (Lemma 2.1 alone gives no bound: P is only countably closed.)
* So H(omega2) is unchanged. OCA(aleph1), MA(aleph1), c = 2^aleph1 = aleph2 and not NSV persist, and Tr fails. By 3.1, full
  OCA fails there.
* From ZFC alone: GUESS, with the plan to guess P-names by diamond on omega2 in an FS iteration over L and force with
  P(F) at those stages.
Consequence: no hypothesis about sets of size aleph1 of this kind proves Tr.

### 3.4 Not settled
* 9, 9a: stated as an open question for the random model, Brian-Dow arXiv:2603.07214, Question 3.4 (read), and in the survey.
* 9b-9e, A, A1: no result found in the searches made; none of the tests in 3.2 applies (cof(N) > aleph1; no aleph1-generated
  P-point or Laver property argument was found).
* 4, 6, 6b, 7a, 7b, 8, 10: section 6.

## 4. Plan: OCA + MA(aleph1) + c = aleph2 from ZFC
Farah (proof of Lemma 4) and Moore (proof of Thm 3) both refer to this as the standard construction, with diamond on
omega2 or on S = {a < omega2 : cf a = omega1}. PUBLISHED (both references read, the original construction not read).

**Informal proof.** Over L do an FS iteration of ccc posets of size aleph1, length omega2. CH holds at stages < omega2.
1. Fix a diamond sequence on S. At a in S, if it codes a P_a-name for an open colouring of X_a in Baire space, forced to be
   not sigma-K1-homogeneous, choose by CH an uncountable Y in X_a for which the poset of finite K0-homogeneous subsets
   is ccc (Todorcevic, Partition Problems, Thm 4.4), below a condition forcing an uncountable generic set. Force with it.
   At other stages do the MA(aleph1) bookkeeping.
2. Let X in V[G] be not sigma-K1-homogeneous, X_a = X cap V[G_a]. For club many a in S, X_a is in V[G_a].
3. *Reflection.* The set of a in S with X_a sigma-K1-homogeneous in V[G_a] is not stationary. Closures of homogeneous
   sets are homogeneous since K0 is open, so a cover is coded by a real r_a, which is in V[G_b] with b < a. By Fodor and
   CH in V[G_b] one real r works for stationarily many a. Its closed sets have homogeneous trace on every such X_a,
   so on X, and cover X. Contradiction.
4. The set of a in S where the name is guessed is stationary in L, so in V[G] by ccc. Pick such an a off the exceptional
   set. Stage a adds an uncountable K0-homogeneous subset of X, and it stays uncountable.
5. MA(aleph1), c = 2^aleph1 = aleph2 as in Model 8. OCA for separable metric spaces follows from Baire space (LEAN, `oca_of_ocaBaire`).

**Exists** (`Forcing/Examples/OCAModel.lean`): the CH poset and its ccc proof (`oca_build_y_seq`), CH at stages, the FS iteration,
MA and OCA(aleph1) bookkeeping, `oca_fsIter_satisfies_OCAAleph1In`, `exists_ctm_model8_oca_aleph1_ma_aleph1`; full `OCAIn` and
`ocaSentence` in `OCAFull.lean`; `ocaBaire_iff_oca`.
**Missing**, in order: (a) diamond on S inside the model, from the constructible DS at omega2 with constant system S;
(b) coding of names for arbitrary subsets of Baire space (size aleph2) as subsets of omega2, with restriction to a club of
stages; (c) internal Fodor on omega2 and preservation of stationary subsets of S by ccc; (d) step 3; (e) a selector
that uses the diamond sequence at S and the present bookkeeping elsewhere; (f) the certificate for `SetTheory.OCA`.
The present bookkeeping cannot do it: it lists names for sets of size aleph1 only.
**Gain**: OCA and Tr without a supercompact. Using only sigma-centred posets for MA and Farah's Claim, a Souslin tree survives:
OCA + t = c = aleph2 + Souslin tree (PROVED HERE* from Farah). Forcing with that tree gives OCA with t = aleph1, no uncountable
Q-set and s, b, d, cov(M), non(M) > aleph1, that is, cell 1, plain row.

## 5. Rules
With the thirteen exact letters (BN = CH, X = 2^aleph1 > c, Hu = b > aleph1, C = t > aleph1, Co = MA(aleph1)):

    diamond => BN, Souslin tree          DS => diamond, GCH
    BN => t=c, ~c=aleph2, NSV, ~NSVs, ~TC, ~OCA, ~PFA, ~Tr
    t=c, ~BN => C, ~X                    t=c <=> MA(sigma-centred)
    c=aleph2, C => t=c
    PFA => OCA, Co, c=aleph2, t=c, ~NSV, ~TC, Tr
    OCA => Hu, Tr, ~BN                   OCA, c=aleph2 => ~TC
    OCA(aleph1), NSV => NSVs             Co, NSV => NSVs          NSVs => NSV
    C, OCA(aleph1) => ~NSV               C, NSVs => ~OCA
    X, ~BN => ~TC                        b=c => ~TC               cov(N)=c => ~TC
    d_cl(omega1) > c => ~NSVs            TC => c regular, 2^{<c}=c

**Redundant sentences.** MA(sigma-centred) (= t = c). With c = aleph2, t = c is the exact letter C. With MA(aleph1) or
OCA(aleph1), NSVs is NSV. With CH, only diamond and DS carry information. No other equivalence was found.
**Added to the working list**: OCA(aleph1); OCA[ARS]; b = c; cov(N) = c; diamond(non(M)); diamond(LP); d_cl(omega1) <= c;
omega1-bowtie; aleph1-generated P-point; sage Davies trees.

## 6. Values that depend on the bookkeeping
The library theorem for 4, 6, 6b, 7a, 7b, 8, 10 does not fix the generic extension enough to settle "dep" entries.
Replace the model by variants:
* 4+, 8+: the iteration of section 4. OCA, Tr, not NSV, not NSVs.
* 4-, 8-: 3.3. OCA fails, Tr fails. Certified on paper only over PFA.
* 4 with NSV = Model 6; so MA(aleph1) + c = aleph2 decides neither NSV nor OCA.
* 6, 6b, 7a, 7b: OCA fails, so 3.1 does not apply; both values of Tr are open to me. Forcing with P after them should give
  not Tr (GUESS).
* 10: OCA with c > aleph2 by ccc forcing over CH is Question 2 in Moore's paper (read), so OCA in 10 is at least that hard.

## 7. Open values and what is missing
* Tr in 9-family, A, A1: 3.4.
* NSV in 11, 11a. One Laver step keeps ccc posets ccc; a preservation theorem for "P(A,C) is ccc" at CS limits is missing.
  2.2 does not apply, since non(M) >= b = aleph2 there.
* TC in 3: the Delta-system argument of Model 2 fails for aleph_{omega+1} countable subsets of aleph_omega.
* TC in 10: b, cov(N) <= non(M) <= aleph2 < c, so neither refutation applies.
* TC in 13: b = aleph1 and cov(N) = aleph1. I tried columns built from an aleph1-generated ultrafilter; no proof.
* TC in B: homogeneous names give generic patterns, but the cofinal premise needs a canonical Ramsey argument; not found.

## 8. The 101 rows

Only implications of section 5 are used. "Decided" is a ZFC statement about the row; "undecided" means that both
values are witnessed; everything not listed is not decided by any implication known here, with no claim that both values
occur. Certain values follow from the row alone in every row outside CH: diamond F, DS F.

Known witnesses in the 96 cell rows are the library models of section 1, in the row where the library places them, and
the model of section 4 (OCA, Tr, in cell 1, plain row).

| # | Row | Decided | Undecided (witnesses) |
|---|---|---|---|
| 1 | CH, T | t=c T, MA(s-c) T, NSV T; c=aleph2, OCA, PFA, NSVs, TC, Tr F | diamond (1; add a Cohen real to CH + SH without diamond, PROVED HERE*), DS (1, 5a) |
| 2 | CH, S | t=c T, MA(s-c) T, NSV T; c=aleph2, OCA, PFA, NSVs, TC, Tr F; diamond, DS F |  |
| 3 | t>aleph1, T | diamond, DS, PFA F; TC F if c=aleph2 | OCA (section 4*, 7a); NSV (7a, section 4*); NSVs (6b, 7a) |
| 4 | t>aleph1, S, not MA(aleph1) | diamond, DS, PFA F; TC F if c=aleph2 |  |
| 5 | MA(aleph1) | diamond, DS F; NSVs = NSV; TC F if c=aleph2 | t=c, MA(s-c), c=aleph2 (12, 10); OCA, NSV, NSVs (12, 6); PFA (12, 6); Tr (12, 3.3) |
| 6 | cell 1, power, T | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 7 | cell 1, power, S | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 8 | cell 1, plain, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 9 | cell 1, plain, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 10 | cell 1, Q, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 11 | cell 1, Q, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 12 | cell 2, power, T | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 13 | cell 2, power, S | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 14 | cell 2, plain, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 15 | cell 2, plain, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 16 | cell 2, Q, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 17 | cell 2, Q, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 18 | cell 2B, power, T | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 19 | cell 2B, power, S | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 20 | cell 2B, plain, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 21 | cell 2B, plain, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 22 | cell 2B, Q, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 23 | cell 2B, Q, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 24 | cell 3, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 25 | cell 3, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 26 | cell 3, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 27 | cell 3, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 28 | cell 3, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 29 | cell 3, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 30 | cell 4, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 31 | cell 4, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 32 | cell 4, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 33 | cell 4, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 34 | cell 4, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 35 | cell 4, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 36 | cell 5, power, T | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 37 | cell 5, power, S | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 38 | cell 5, plain, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 39 | cell 5, plain, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 40 | cell 5, Q, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 41 | cell 5, Q, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 42 | cell 6, power, T | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 43 | cell 6, power, S | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 44 | cell 6, plain, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 45 | cell 6, plain, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 46 | cell 6, Q, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 47 | cell 6, Q, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 48 | cell 6B, power, T | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 49 | cell 6B, power, S | diamond, DS, t=c, MA(s-c), PFA F; TC F |  |
| 50 | cell 6B, plain, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 51 | cell 6B, plain, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 52 | cell 6B, Q, T | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 53 | cell 6B, Q, S | diamond, DS, t=c, MA(s-c), PFA F; TC F if c=aleph2 |  |
| 54 | cell 7, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 55 | cell 7, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 56 | cell 7, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 57 | cell 7, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 58 | cell 7, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 59 | cell 7, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 60 | cell 8, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 61 | cell 8, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 62 | cell 8, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 63 | cell 8, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 64 | cell 8, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 65 | cell 8, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 66 | cell 9, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 67 | cell 9, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 68 | cell 9, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 69 | cell 9, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 70 | cell 9, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 71 | cell 9, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 72 | cell 10, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 73 | cell 10, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 74 | cell 10, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 75 | cell 10, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 76 | cell 10, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 77 | cell 10, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 78 | cell 11, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 79 | cell 11, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 80 | cell 11, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 81 | cell 11, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 82 | cell 11, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 83 | cell 11, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 84 | cell 11P, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 85 | cell 11P, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 86 | cell 11P, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 87 | cell 11P, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 88 | cell 11P, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 89 | cell 11P, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 90 | cell 12, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 91 | cell 12, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 92 | cell 12, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 93 | cell 12, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 94 | cell 12, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 95 | cell 12, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 96 | cell 12P, power, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 97 | cell 12P, power, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F; TC F |  |
| 98 | cell 12P, plain, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 99 | cell 12P, plain, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 100 | cell 12P, Q, T | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |
| 101 | cell 12P, Q, S | diamond, DS, t=c, MA(s-c), PFA F; OCA F |  |

Summary: in the 96 cell rows, t=c, MA(sigma-centred), PFA, diamond and DS are always false. OCA is false in the 60 rows of
cells 3, 4, 7-12P. TC is false in the 32 power rows. The rows do not decide c = aleph2, NSV, NSVs or Tr by any
implication found here. For the t>aleph1, T row, F for OCA and T for NSV come from 7a, and T for OCA with F for NSV
from section 4 (NSV fails by 2.3).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
