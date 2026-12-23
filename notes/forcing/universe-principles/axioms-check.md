# Referee report on `axioms.md`

Every proof was reconstructed on paper. Lean statements were read, not run: nothing was built, linted or tested. "Read" for a paper means that the
statement (and the proof where noted) was read in the paper itself. Lean paths are under `lean/TopologyByExample/`.
Verdicts: CORRECT, REPAIR (correct after the repair given here), GAP, FALSE.

## 1. Errors and corrections, most important first

1. **3.3, "force with P(F), which adds a member of P above the whole chain": FALSE.** The conclusion survives. P(F) is ordered by true inclusion and its members may be
   changed at finitely many places. So any i outside dom(g) can be added to g inside its interval, and likewise for the range. The generic union is therefore a *total* bijection of N.
   It is above the chain but it is not in P, whose members must miss unboundedly many points. Repair R1.
2. **2.4, "d_cl(omega1) = aleph3 > c. The ground adds aleph3 functions": FALSE for 9a, 9c, 11a, 13a, A1, B1.** These start from `exists_ctm_ch_large_power`, that is, model 5a, L with
   aleph_{omega+1} subsets of omega1 added. There d_cl(omega1) = 2^aleph1 = aleph_{omega+1}. The value aleph3 is right only for 5b, 7b and 9e. The conclusion d_cl > c, and not NSVs, stands. Repair R2.
3. **2.4, the same item, last step: GAP for the proper models 11a, 13a, B1.** Extending q <= p to decide d(delta) may add information about the coordinate s_i at and above delta, after which
   "put s_i(delta) larger" is not available. No reason is given that q can be chosen otherwise. Repair R2 replaces the step.
4. **Section 4, list of missing items: longer than necessary.** Items (c) (internal Fodor, preservation of stationary sets) and (d) (the reflection step with closures) can be dropped, by the
   route in section 3 below. The list also omits a lemma that is needed: naming an enumeration of X in type omega2.
5. **3.2, diamond(LP).** Brian-Dow Theorem 3.3 has one more hypothesis: each iterand is equivalent to its product with the two-element algebra. It holds for Laver, Miller and Sacks forcing. Their Corollary 3.4 names all three models.
6. **2.4, CS iterations 11, 13, B.** The proof rests on an unproved "standard fact" (R3). It is right for these forcings, but it needs a reference before it is used as more than PROVED HERE*.
7. Labels. (a) Diamond in 5a is LEAN: `addOmega1Poset_forces_diamondIn` (`Forcing/Examples/SigmaCentredPart1.lean`:3704) and `exists_ctm_model5a_full`. (b) "Models 9b and 9d finish with a Souslin tree" describes the *realised
   rows* of `universe-combinations.md`. The library models (`exists_ctm_random_over_cohen`, `exists_ctm_random_over_large_bounding`) are plain random extensions. All values hold for both versions. (c) The rule "C, NSVs => ~OCA" can be
   strengthened to ~OCA(aleph1), which is what 2.3 proves.

No value of the table in section 1, no rule of section 5 and no entry of section 8 has to change.

## 2. Verdict per result

| Result | Verdict |
|---|---|
| 2.0 compatibility, linked = centred, separation, suborder remark | CORRECT |
| 2.1 CH => NSV | CORRECT |
| 2.1 Knaster forcing keeps NSV towers | CORRECT |
| 2.2 diamond(non(M)) => NSV | CORRECT; terse, details in R4 |
| 2.3 OCA(aleph1) => (ccc iff sigma-centred); NSV, ~NSVs => ~OCA(aleph1) | CORRECT |
| 2.3 MA(aleph1) => (NSV iff NSVs) | CORRECT |
| 2.3 t > aleph1, OCA(aleph1) => ~NSV, without MA(aleph1) | CORRECT, given the reading of the Lean proof (R5) |
| 2.4 a*(Z,x) < omega1; NSVs => d_cl(omega1) <= c; CH => ~NSVs | CORRECT |
| 2.4 homogeneous extensions (2, 3, 5b, 9, 9a-9c) | CORRECT |
| 2.4 FS sigma-linked iterations (7a, 7b, A, A1) | CORRECT, given the standard length fact |
| 2.4 random reals over 7a (9d) | CORRECT |
| 2.4 2^aleph1 > c models | REPAIR (R2) |
| 2.4 CS iterations 11, 13, B | CORRECT given the cited fact (R3) |
| 2.5 t < c in Model 10 | CORRECT; `compact-convergence.md` 2.4 proves the nonmeagreness directly |
| 2.6 the final Souslin tree | CORRECT |
| 2.7 TC <=> c regular, 2^{<c} = c, TwoColumns(c) | CORRECT (R6) |
| 2.7 2^aleph1 > c, ~CH => ~TC | CORRECT |
| 2.7 b = c => ~TC | CORRECT, also under CH |
| 2.7 cov(N) = c => ~TC | CORRECT |
| 2.8 | CORRECT as quoted |
| 3.1 OCA => Tr | CORRECT (`trivial_of_ocat`, hypothesis is full OCA only) |
| 3.2 | CORRECT with item 5 above |
| 3.3 OCA(aleph1) + MA(aleph1) + c = aleph2 does not prove Tr, relative to PFA | REPAIR (R1) |
| 4 informal proof of OCA + MA(aleph1) + c = aleph2 | CORRECT; a shorter formalisable version is in section 3 |
| 4 Gain: OCA + t = c = aleph2 + Souslin tree, then t = aleph1 | CORRECT (R7) |
| 5 rules; 6; 7; 8 rows | CORRECT |

## 3. OCA + MA(aleph1) + c = aleph2 from ZFC

### 3.1 The proof in the manuscript
* *CH-stage poset.* Right; proof in 3.3.
* *Reflection.* Right. At a of cofinality omega1 the real coding the closed cover appears at an earlier stage; pressing down and CH give one real for stationarily many a.
* *Diamond guess.* Right. The guess only has to be met by a club of the *ground* model, so stationarity in L suffices and need not be preserved.
* *The homogeneous set stays uncountable* because the iteration preserves omega1. It is homogeneous because K0 is given by a basis that is in the stage model.
* *Bookkeeping with MA.* Right; MA needs only cofinally many stages.
* *Is diamond needed?* Plain bookkeeping does not suffice for this proof: there are 2^{aleph2} names for sets X. One cannot simply reflect to a subset of size aleph1 first, since a subset that is not sigma-K1 at one stage may become so later.

### 3.2 Shorter version
The point is to fix the bound on witnesses in the ground model, before guessing. Then one stage suffices, and no Fodor argument in the extension is needed.

*Notation.* M is a countable transitive model of V = L. P is the finite-support iteration `fsIterPoset M book` of length omega2 (omega1 and omega2 are those of M). D_b = `fsDomain M b`, the finite partial functions b -> omega1; it does not depend on `book`.
K0 is given by a symmetric B, a subset of FS x FS with FS = `finSeqs omega`: {x,y} is in K0 iff (x|k, y|l) in B for some k, l.
S' = {a < omega2 : every countable subset of a in M is bounded in a} (`CountablyBounded M a`). Its members are limits of cofinality omega1.

**Lemma 1 (tree codes).** For T a subset of omega x FS let
Cov(T,x): for some n, (n, x|k) in T for all k;
K1c(T): for all n and all (n,s), (n,t) in T there is no (s',t') in B with s' an initial part of s and t' of t.
In every transitive model N containing X and B: X is sigma-K1-homogeneous iff some T in N has K1c(T) and Cov(T,x) for all x in X. Both formulas are Delta_0 in T, B, x, omega, FS.
*Proof.* Given homogeneous H_n covering X, put T = {(n, h|k) : h in H_n}. Suppose (n,h|k), (n,h'|l) are in T and (s',t') in B with s' <= h|k and t' <= h'|l. If h, h' are different they form a K0 pair, a contradiction. If h = h', the pair (s',t') lies in B with both parts initial parts of h.
To exclude this case B is first replaced by B° = {(s',t') in B : s', t' incompatible}. *The replacement is needed.* It does not lose pairs: if x, y are different and (x|k,y|l) is in B, then (x|k',y|l') for large k', l' are incompatible extensions. So also close B upwards:
B° = {(s,t) : s, t incompatible, some (s',t') in B with s' <= s, t' <= t}. B° is symmetric, in N, and defines the same K0 on pairs of different points. K1c is read with B°.
Conversely, given T let H_n = {x in X : (n,x|k) in T for all k}. If x, y in H_n are different and form a K0 pair then some (x|k,y|l) is in B°, against K1c. QED

**Lemma 2 (S' is stationary).** For each club C of omega2 in M some a in S' is in C.
*Proof.* Apply `exists_closure` with the test P(b,a): some c in C has b < c < a. The a obtained is a limit of points of C. QED

**Lemma 3 (coding).** In M fix a bijection e from omega2 onto Z x D_{omega2}, Z = (omega2 x omega x omega) + (FS x FS) + {*}. A triple (tau, tauB, p1), with tau a function from omega2 x omega x omega to countable subsets of D_{omega2}, tauB the same on FS x FS, and p1 in D_{omega2}, is coded by
A = e^{-1}[{(z,t) : t in tau(z) or t in tauB(z), or z = * and t = p1}]. There is a club C_e of a with e[a] = Z_a x D_a, where Z_a uses a x omega x omega. (|D_a| <= aleph1 for a < omega2.)
Fix in M surjections s_a : omega1 -> a for 0 < a < omega2. If A cap a is known, a in C_e, and all conditions in tauB, p1 and tau|a are in D_a, then
inst = (p1, tau^a, tauB), tau^a(i,n,m) = tau(s_a(i),n,m), is recovered. It is in `ocaInstSpace M`, whatever `book` is.

**Definition of the iteration.** By diamond on S' let (g_a) guess subsets of omega2: for each A in M, {a in S' : A cap a = g_a} is stationary.
tag(a) = 1 for a in S', else 0. ocaBook(a) = the decoding of g_a when it is in `ocaInstSpace M`, else a fixed default. maBook(b+1) = the old MA book at b; successors are not in S'.
`book` is then built by the existing recursion: at tag 0 use maBook(a); at tag 1 use the first good pair for ocaBook(a) and P_a, if there is one, else the trivial poset.

**Theorem.** For G generic for P, M[G] satisfies OCA, MA(aleph1) and c = 2^aleph1 = aleph2.
*Proof.* MA(aleph1) and the cardinal arithmetic are as in Model 8. Let X, B be in M[G], X a set of reals that is not sigma-K1-homogeneous. X is nonempty and c = aleph2, so X = {x_i : i < omega2} for some x in M[G]. Take nice names tau, tauB.

*(Bound.)* For b < omega2 let NT_b be the set in M of functions from omega x FS to countable subsets of D_b. GCH gives |NT_b| <= aleph1. For r in NT_b write T_r for its value. By Lemma 1, in M[G]: for every b and every r in NT_b with K1c(T_r) there is i with not Cov(T_r,x_i).
Some p1 in G forces this, together with "tau names a function from omega2 to the reals and B is symmetric". In M let R(b,c) say: p1 forces that for each r in NT_b with K1c(T_r) there is i < c with not Cov(T_r,x_i).
*For each b there is c < omega2 with R(b,c).* In any extension with p1 in the generic filter the least witnesses for the at most aleph1 many r are bounded below omega2, as omega2 stays regular. So the q <= p1 that decide some bound are dense below p1. Take a maximal antichain of them. It is countable; let c be the supremum of the bounds.
R is definable in M and monotone in c. Let h(b) be the least such c; h is in M.

*(Choice of a.)* Let C be the club of a in C_e closed under h, above the supports of p1 and tauB, and with tau(i,n,m) a subset of D_a for i < a. Let A code (tau,tauB,p1). Take a in S' cap C with g_a = A cap a. Then ocaBook(a) = (p1,tau^a,tauB).

*(X^a = {x_i : i < a} is not sigma-K1-homogeneous at stage a.)* Let K be P_a-generic with p1 in K. Extend K to a P-generic G' containing p1, with G' cap D_a = K. The names tau^a and tauB have the same values for K and G'. Suppose X^a is sigma-K1-homogeneous in M[K]; take T in M[K] as in Lemma 1.
T has a nice name r with countable sets of conditions from D_a. Only countably many ordinals occur in them, so, as a is in S', r is in NT_b for some b < a. In M[G'], K1c(T) holds (it is absolute), so by R(b,h(b)) some i < h(b) <= a has not Cov(T,x_i).
But x_i is in X^a. Contradiction, again by absoluteness.

*(Conclusion.)* So the hypothesis of `oca_stage_witness_exists` holds, and the recursion chose a good pair at a. CH holds at stage a. The generic object at a gives an uncountable K0-homogeneous H, a subset of X^a, so of X, by the existing second half of `oca_fsIter_satisfies_OCAAleph1In`. QED

### 3.3 The poset under CH (existing in Lean; written out for the prose)
**Lemma.** CH; X not sigma-K1-homogeneous. There is an uncountable Y in X for which the finite K0-homogeneous subsets of Y form a ccc poset.
*Proof.* List as W_v (v < omega1) all countable subsets of all X^k. For W in X^{k+1} and z in X^k let E(W,z) be the intersection over neighbourhoods O of z of the closures of {w_k : w in W, w|k in O}, and
Bad(W,z) = {x in E(W,z) : no y in E(W,z) has {x,y} in K0}. It is K1-homogeneous. Choose y_v in X different from all y_u (u < v) and outside Bad(W_u,z) for u < v and z a tuple of earlier y's. This is possible, as countably many K1-homogeneous sets do not cover X.
Let F be an uncountable family of finite homogeneous sets. By a Delta-system and thinning, assume that they are r u {a_0,...,a_{m-1}} with the a_i in increasing order of index and in fixed open boxes U_i with U_i x U_j in K0 (i /= j), also against r. Let W be a countable dense subset of the set of these tuples.
Take a tuple a whose indices are beyond those of W and of its projections used below. Put z = a|(m-1). As W is dense, a_{m-1} is in E(W,z), and it is not in Bad(W,z). So some y' in E(W,z) has {a_{m-1},y'} in K0. Take disjoint basic N around y' and N' around a_{m-1} with N x N' in K0.
As y' is in E(W,z), z is in the closure of W' = {w|(m-1) : w in W, w_{m-1} in N}. Repeat with W' and z. After m steps some w in W has {w_i,a_i} in K0 for all i. With the boxes, r u w u a is homogeneous. So two members of F are compatible.
Finally some condition forces the generic set to be uncountable, since the poset is ccc and uncountable. (Lean trims X first and gets this below every condition.) QED

### 3.4 Lemmas in dependency order
All in `Forcing/Examples/OCAModel.lean` unless another file is named. "private" means that the declaration has to be exposed or the new file has to extend this one.

| # | Statement | Status |
|---|---|---|
| E1 | ground: V = L, GCH, diamond for stationary systems | EXISTS `exists_ctm_constructible` (`Forcing/Constructible/Axioms.lean`), `diamondStatIn_of_satisfies_axL` (`Forcing/Constructible/DiamondStat.lean`) |
| E2 | ccc and genericity of stages; extension of a stage generic | EXISTS `fsIter_hasCCC`, `fsIter_generic_restrict`, `fsIter_generic_extend` (`Forcing/Iteration/FiniteSupport.lean`) |
| E3 | CH at stages | EXISTS, private `oca_fsIter_stage_chIn` |
| E4 | 3.3 | EXISTS, private `oca_exists_ccc_hom_subset_of_ch`; input is an omega1-enumeration, repetitions allowed |
| E5 | a good pair exists if every P_a-generic through p1 makes the set not sigma-K1 | EXISTS, private `oca_stage_witness_exists` |
| E6 | from the generic at a good stage to an uncountable homogeneous set | EXISTS, private `oca_final_H'_dir`, `oca_final_J_unb`, `oca_final_J_clique`, `oca_final_build_H`; assembled inside `oca_fsIter_satisfies_OCAAleph1In` |
| E7 | MA(aleph1); cardinal arithmetic | EXISTS `fsIter_satisfies_MA_aleph1` (`Forcing/Examples/MartinAxiom.lean`), `ccc_aleph2_poset_cardinal_bounds` (`Forcing/Examples/ModelProfiles.lean`) |
| E8 | closure at cofinality omega1; regularity of omega2 | EXISTS `exists_closure` (`Forcing/Miller/ReflectClosure.lean`), `CountablyBounded` (`ReflectBound.lean`), `aleph2_regular`, `omega_mem_aleph2` (`Forcing/PartitionForcing/Hereditary.lean`) |
| E9 | the sentence, and OCA from it | EXISTS `OCAIn`, `satisfies_ocaSentence` (`OCAFull.lean`); `satisfies_ocaSentence_univ_iff`, `ocaBaire_iff_oca` (`Axioms/`) |
| L1 | Lemma 1, with B° and absoluteness | MISSING; elementary |
| L2 | Lemma 2; `IsRegularUncountableIn M aleph2` from E8; the constant system S' is an `IsStationarySystemIn` | MISSING; short. The two notions of regular differ only in "omega in" against "omega subset" |
| L3 | Lemma 3 and the decoded function ocaBook in M | MISSING; the longest purely technical item |
| L4 | `oca_build_bookkeeping` for given tag, maBook, ocaBook | REFACTOR: its proof uses only that these are functions in M. Conclusion wanted: at tag 0 book = maBook; at tag 1, if p1 is in D_a and a good pair exists, book(a) is one |
| L5 | nice name for x : omega2 -> reals, and p1 | MISSING; analogue of private `oca_final_step2_names` with omega2 for omega1 and the formula of (Bound) |
| L6 | \|NT_b\| <= aleph1, R, h, and the club C | MISSING; ccc antichain argument plus definability of forcing |
| L7 | X^a is not sigma-K1 for every P_a-generic through p1 | MISSING; replaces private `oca_final_step4_allGen`, which cannot be used, since it needs X^a not sigma-K1 in the final model |
| L8 | split `oca_fsIter_satisfies_OCAAleph1In` after its Step 4 | REFACTOR into: good pair at a => uncountable homogeneous subset |
| L9 | `OCAIn` for the model; with MA, c = aleph2, ~NSV | MISSING; assembly, as in `exists_ctm_model8_oca_aleph1_ma_aleph1` |
| L10 | consistency certificate for `SetTheory.OCA` over ZFC | MISSING; pattern `model8ConsistentWithZFC` (`Axioms/Independence/OCA.lean`) and `ocaConsistentRelativeToSupercompact` (`Axioms/PFAConsequences.lean`) |

Six lemmas are missing (L1-L3, L5-L7), two are refactors (L4, L8), two are assembly. OCA => Tr then gives Tr in the same model.
I did not look for a public definability lemma in the exact form that L6 needs.

## 4. Repairs in full

**R1 (3.3).** Let V satisfy PFA and let D_v (v < omega1) be dense open in P. In V^{Col}, Col = the countable conditions collapsing c to aleph1, diamond holds and P is unchanged and countably closed.
Build an increasing chain F = (f_v : v < omega1) with f_{v+1} in D_v. At limits use Lemma 2.4 of Shelah-Steprans for countable elementary submodels that contain the diamond guesses for antichains. Then P(F) is ccc.
P(F) adds a function f' that contains every f_v up to finitely many points. It is a total bijection. Col * P(F) is proper. PFA gives in V a chain F with f_{v+1} in D_v, and one such f'.
Now apply their Lemma 2.1 **in V**, where MA(aleph1) holds: a chain of length omega1 with an upper bound f', in P or not, has an upper bound f in P.
(For this: the poset of pairs (s,v), s a finite set, where later points avoid dom f_v, is sigma-centred. It adds a set E almost disjoint from every dom f_v and meeting the intervals in unboundedly many points. Take f = f' restricted to the complement of E.)
As f is above f_{v+1} in the order of P and D_v is open, f is in every D_v. Hence P adds no omega1-sequences of ground elements, H(omega2) is unchanged, and the rest of 3.3 follows: OCA(aleph1), MA(aleph1), c = 2^aleph1 = aleph2 and ~NSV are statements about H(omega2).

**R2 (2.4, models with 2^aleph1 > c).** Let V1 = V0[g], g = (g_i : i in I) generic for countable conditions, |I| = aleph3 or aleph_{omega+1}, and P in V1 preserve omega1 and have a dense set of size <= aleph2. (The posets of names in Lean may be larger; the dense set is what matters.)
Suppose a family of size <= c = aleph2 club-dominates in V1[G]. One member d bounds g_i on a club C_i for more than aleph2 many i. The ground forcing has the aleph2-chain condition, so P (its dense set) and a name for d lie in V0[g|J], |J| <= aleph2. Take such an i outside J.
In V1[G] let N be countable and elementary in H(theta), containing g, G, i, C_i, d and the names. Let delta = N cap omega1. So delta is in C_i. Let g'_i agree with g_i except that g'_i(delta) = d(delta)+1.
g' is again generic over V0, V0[g'] = V0[g], and G is generic over it. Conditions of the ground forcing in N have countable domains in N, so contained in delta on coordinate i. So all members of N cap (g*G) remain in the new generic filter. Two consequences: "g_i <= d on the club C_i" is still forced; and
for each b < delta the condition in N that puts a point of C_i between b and delta still holds, so delta is in the new C_i. The value of d has not changed, as it depends on g|J and G. So g'_i(delta) <= d(delta). Contradiction. Hence d_cl(omega1) > c.

**R3 (2.4, CS iterations).** What is used: a condition and a name for a real can be read in the subiteration on a countable set of coordinates, and the forcing relation for arithmetical statements depends only on the order type. For iterated Laver, Miller or Sacks forcing this follows from the representation of
conditions as Borel sets of sequences of reals (Zapletal's treatment of countable-support iterations is the usual reference; not read). I found no proof that avoids it.

**R4 (2.2, details).** For a tower and e -> p_e, choose a club of d such that p_e is supported below d for e < d. The meagre set F(f|d) is a countable union over tasks (r,n0) of the closed nowhere dense set of y that perform the task E_r at no n > n0. In E_r all (n,trace) that occur for unboundedly many e occur already below d, for club many d.
A generic y performs E_r at infinitely many n, each time serving every trace that occurs. Then the last paragraph of 2.1 applies.

**R5 (2.3).** `oca_not_completelyNormal_gammaN` applies OCA once, to `range (tripleCode A)`; the referee report on `compact-convergence.md` reached the same reading independently. In `Spaces/CompactHausdorffBatch13SuslinNSV.lean` the theorem `completelyNormalSpace_gammaN_of_maSigmaCentred` assumes the full axiom but at once
specialises it to aleph1 in `hMA1` (line 408). I did not trace every later use, so the Lean restatement should be checked when it is made. A transfer from subspaces of Bool^3-sequences to Baire space is needed; it is written out in that report.

**R6 (2.7).** `Hypothesis` does not assume that the C_i increase, only that each E is in C_j for all large j. Use D_i = the intersection of the C_j with j >= i; these increase and cover. For the transfer, f : c -> I increasing and cofinal and g(i) = the least v with f(v) >= i.

**R7 (section 4, Gain).** Let T be Souslin in L. It stays Souslin through the iteration if every iterand stays ccc after forcing with T. For the posets of 3.3 this holds: T adds no countable sequences, so X is still not sigma-K1-homogeneous (covers are coded by reals), the list W_v is still complete,
and the proof of 3.3 works in the extension by T. Sigma-centred posets are clear, and limits are ccc. The recursion must choose good pairs with this property, and MA is used for sigma-centred posets only. The result has OCA, t = c = 2^aleph1 = aleph2 and T.
Forcing with T then preserves OCA (Farah, Lemma 1, proof read), makes t = aleph1 (Farah, Lemma 2) and adds no reals. So s, b, cov(M), non(M) stay above aleph1: by ccc a family of aleph1 reals of the extension lies in such a family of the ground.
*No uncountable Q-set*: let X = {x_v : v < omega1} be named, let level e(v) decide x_v, and put x_v in Y iff the branch takes the first of the successors at level e(v). If X were a Q-set, Y would be the trace on X of an F_sigma set, coded by a real. The code is a ground real, so some node s forces it; above s take a node of level e(v). It decides whether x_v is in the F_sigma set, but not whether x_v is in Y.

## 5. Tr against the constructions

| Models | Theorem used | Hypotheses against the construction |
|---|---|---|
| 1, 5a | CH | LEAN |
| 2, 5b | Brian-Dow 2603.07214, Main Theorem (1) | aleph2 Cohen reals over a model of CH: L for 2, L[Add(omega1,aleph3)] for 5b (one Cohen real is added first there, harmless). No condition on 2^aleph1. Holds |
| 3 | the same, (3), singular case | aleph_omega Cohen reals over L; needs a sage Davies tree of length aleph_omega^omega = aleph_{omega+1}. GCH and squares in L give it. The proof for kappa^omega > kappa was read. Holds |
| 11, 13, B | Brian-Dow 2601.19999, 3.3, 3.5, 2.1; Cor. 3.6 | length omega2, countable supports, Borel tree forcings (Laver, Miller, Sacks) equivalent to their product with P(2)+, Laver property preserved, ground L. Holds; named in the corollary |
| 11a, 13a, B1 | the same | ground 5a satisfies CH, the only ground hypothesis. Holds |
| 12 | OCA | LEAN |
| 9, 9a | none | Question 3.4 of 2603.07214 asks exactly this. Correctly left open |
| 9b-9e, A, A1 | none | I found nothing either; left open |

The survey arXiv:2201.11618 calls the cases of more than aleph2 Cohen reals, and of a single Suslin forcing iterated with countable support, open. The two Brian-Dow papers are later and settle the cases used here, so there is no conflict.
Its report of Farah-Shelah (a measurable cardinal, d = aleph1, 2^aleph0 < 2^aleph1) is about quotients by Borel ideals having continuous liftings; for Fin this is Tr. The manuscript uses it correctly.

## 6. Table, rules, rows, and the other reports

* *Table.* Each T and F was checked against its stated reason. No wrong value.
* *Rules.* Each holds, and none contradicts a model.
* *Rows.* OCA is false in 60 of the 96 cell rows and TC in the 32 power rows, as the section states. In row 1 the witness against diamond is right: countable forcing over a CH model without diamond adds none.
* *Section 6, model 10.* Right: Question 2 of Moore's paper. Neeman's paper on small sets (read, introduction) also says that all known models of OCA have c = aleph2 and that c > aleph2 is open.

| Report | Comparison |
|---|---|
| `normality.md` and its check | Theorem B there allows any mu >= aleph3, so it covers the ground 5a. The device of R2 is the one of that theorem. No value differs |
| `perfect-normality.md` and its check | Section 6 has the same slip (aleph3 for the ground 5a), which its check also found. No value differs. Its check treats 6b as a ground step followed by a sigma-centred iteration, which agrees with the values here |
| `menger-alpha.md` and its check | b = aleph2 in 10 and cov(N) = c in 9d, 9e agree with 2.5 and 2.7. The check shows that 6b is *not* a sigma-centred iteration over CH. `axioms.md` does not make that error: 2.4 leaves 6b out |
| `compact-convergence.md` and its check | t = h = s = aleph2 in 10 agrees. V is true in 2, 3, 13, B, where TC is T or open, and V does not refute TC. J follows from OCA(aleph1), so its GUESS that J is consistent with the profile of 7a (t = c = aleph2, Souslin tree) follows from R7. The principle SC refuted there is not used here |

No contradiction between reports was found.

*Not settled by me*: TC in 3, 10, 13, B; NSV in 11, 11a; whether the random models have Tr. I tried TC in 3 and 13 and found neither a proof nor a refutation.

## 7. Citations

| Source | Status | Supports the use? |
|---|---|---|
| Brian-Dow 2601.19999: 2.1, 3.3, 3.5, 3.6 | statements read, proof of 3.3 read | Yes, with item 5 of section 1 |
| Brian-Dow 2603.07214: Main Theorem, Question 3.4 | read; proof of part (3) read | Yes |
| Farah, OCA and towers: Theorem 1, Lemmas 1, 2, 4, Claim | read with proofs | Yes. The OCA iteration itself is only quoted there, "using diamond on omega2 as a reflection device" |
| Moore, Some remarks on OCA: Theorems 2, 3, Question 2 | read | Yes. The OCA iteration is called the standard proof; b = aleph2 is quoted |
| Shelah-Steprans math/9308214: 2.1, 2.2, 2.4-2.6, Theorem 2.1 | read | Yes, with R1 |
| Survey 2201.11618 (d = aleph1; Baumgartner; Farah-Shelah) | passages read | Yes, second-hand for the originals |
| Moore-Hrusak-Dzamonja 6.6 | read | Yes |
| Neeman, OCA for spaces smaller than the continuum | introduction read | Not cited in the manuscript; confirms that OCA with c > aleph2 is open, and reports Farah's unpublished OCA(aleph1) + MA(aleph1) with large c |
| Todorcevic, Partition Problems, 4.4; Shelah-Steprans 2015; Judah-Shelah and Brendle; Bell; Malliaris-Shelah; PFA => c = aleph2; Velickovic | not read | 3.3 and 2.5 do not need the first and third |

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
