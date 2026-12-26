# Notebook: a forcing axiom for proper posets which keep a Souslin tree (Wip/ProperTreeAxiom)

Labels: LIB = read in the library (the statement and hypotheses checked), PAPER = argument written here or in the
files named, PLAN = to be done in Lean, GUESS. All paths are under lean/TopologyByExample/.

Statement wanted. M a countable transitive model, kappa supercompact in M, W in M a Souslin tree of M. Then there is
a generic extension N of M with the same omega1 such that W is a Souslin tree in N and, in N, for every proper poset Q
which forces that W is a Souslin tree and every family of at most aleph1 dense sets of Q, some filter meets them all.

## 1. How the class is preserved

LIB. `Forcing/PartitionForcing/Different/Iterate.lean`, `souslin_iteration_of_step`: for ANY specification S of a
countable support iteration of ANY length kappa in M (an ordinal), if all iterands are proper (`CSIterAllProper`) and
each iterand, over each generic K for its stage such that the tree is Souslin in M[K], keeps the tree, then the tree is
Souslin in the extension by every stage beta <= kappa. No CH, no bound on the size of the iterands, no chain condition,
no hypothesis on the length. So the preservation goes through for an inaccessible length. Parts: `souslin_zero`,
`SouslinLimit.lean: souslin_limit` (limits of every cofinality), `Iterate.lean: exists_split`, `stage_induction`.
The versions in `Forcing/ProperIteration/Souslin.lean` and `SouslinIterate.lean` have length omega2 or more
hypotheses and are not needed.

What it needs from each iterand is semantic: for every generic H over M[K], the tree is Souslin in M[K][H].

## 2. What the PFA files state only for all proper posets

In `Forcing/Examples/PFAModelCore.lean` (iteration `pfaIterPoset M ... f`):
* only proper: `IsGoodStageTriple`, `PFAStageGood`, `mixProperPosetNames`, `isProperIn_ultrapower_transfer`,
  `PFAIn` (PFADefs), `pfa_reflection_lemma`, `pfaIter_satisfies_PFAIn`, and the cardinal arithmetic of section 5, which
  is stated with a Laver function.
* for every f in M: `pfaIterSpec`, `pfaIterSpec_allProper`, `pfaIterPoset_isProper`, `pfaIterPoset_preserves_aleph1`,
  the formula `isPfaIterGraphF` with its two realisation lemmas (for every countable transitive model).
* for every f : kappa -> V_kappa in M, Laver or not: `pfaIter_stage_mem_vStageIn`, `pfaIterPoset_hasKappaCC`,
  `pfaIterPoset_subset_vStageIn`, `pfaIter_ultrapower_eq`, `ultrapower_generic_lift`, `exists_lifted_H_mem`.
* the Laver property is used once in `pfa_reflection_lemma`, for one triple of names.

## 3. Construction (formalised, see section 6)

Keep the iteration and change the guide. Let f be a Laver function. By recursion on beta < kappa define f'(beta) =
f(beta) if f(beta) is a triple of names for which P_beta (the stage of the iteration guided by f' below beta) forces "the
poset named keeps W", and f'(beta) = empty (a trivial iterand) otherwise.
(a) P_beta depends only on f' below beta. So f' is in M, f' : kappa -> V_kappa, and the clause above holds in M with
    P_beta computed from f'. All lemmas of the second and third group apply to f'.
(b) Each iterand is proper and keeps W: section 1 applies, and W is Souslin in M[G].
(c) Let Q in M[G] be proper and keep W. By the truth lemma some p0 in G forces both; mixing with the trivial poset below
    conditions incompatible with p0 gives names which every condition forces to be proper and to keep W (the trivial
    poset keeps W by (b)).
(d) Let j : M -> N be an ultrapower with j(f)(kappa) = the triple x of (c). The clause of f' holds in N for j(f'), and
    stage kappa of the iteration guided by j(f') is P_kappa. So j(f')(kappa) = x as soon as N satisfies that P_kappa
    forces Q to keep W. Let K be N-generic for P_kappa and H be N[K]-generic for Q_K. Then K is M-generic and H is
    M[K]-generic, by closure of N. So W is Souslin in M[K][H]; it has the same omega1, hence W is Souslin in the
    smaller model N[K][H]: antichains of N[K][H] are antichains of M[K][H], and a set countable in M[K][H] is countable
    in N[K][H] if omega1 is the same.
(e) The rest of the proof of PFA is unchanged.

Class as parameter. The only facts about "W is Souslin" used in (a)-(e): it is a formula phi(W); it is preserved by countable support
iterations of proper posets if each step preserves it; it goes down to a smaller model with the same omega1; W is in
V_kappa. The Lean files take phi as a parameter with these properties (`IsIterable`), then specialise.

## 4. Edits of existing files which would avoid duplication (none made)

* `pfa_reflection_lemma`: replace the hypothesis `IsLaverFunctionIn` by `IsFunc kappa V_kappa f` and the hit for the
  one triple; then the lemma here is an instance. Conversely the existing one follows.
* `pfaIter_satisfies_PFAIn`: split into "reflection for Q gives filters for Q" and the application; it uses only the
  output of the reflection lemma.
* `pfaIter_collapses_lt_kappa`, `pfaIter_aleph2_eq_kappa` and the two theorems on the continuum: same change (hit for
  the names of Col(omega1, mu)).
* `mixProperPosetNames`: any formula in place of `isProperPosetF`.
* Not private: `triple_components_mem`, the lemmas on `vStageIn`, `existsMeetingFilterF` and its realisation,
  `exists_lifted_H_mem`, `souslin_zero`. (Here they are reached by `import all`.)
* `pfaIter_collapses_lt_kappa`: all after the use of the reflection lemma is `collapse_of_reflection` (Cardinals);
  `pfaIter_powerset_aleph1_le_kappa` is an instance of `powersetIn_aleph1_le_of_hasKappaCC`.
* Axioms/Independence/BinarySouslinTree: the two private existence proofs should return `IsTreeCode` (TreeCode.lean
  repeats about 200 lines of them, with credit to Lucas Wiman).
* Axioms/Independence/PFA: `pfaIn_univ_iff` should use `exists_isGenericFilter_of_hasFiltersIn` and
  `hasFiltersIn_univ_of_forall` (Bridge.lean).
* Not private: `b3MAaleph1SigmaCentred` with its three consequences (SuslinNSVModel), `isProper_of_orderIso`,
  `isProper_withBot` (Axioms/Independence/PFA).
* From Wip/ProperTreeAxiom2 (section 9): `oca_exists_ccc_poset_of_ch` and `oca_Q0_hasCCC` (Forcing/Examples/PFAModelOCA)
  should conclude `ThinOver X Q`, which gives `HasCCC`; then most of OpenColouring.lean goes.
* `collapsePoset_oca_namedForcedPosetData` (same file) can be proved with `PureFormula.exists_name` (ChooseName.lean),
  or be replaced by `collapsePoset_exists_keeping_poset` without its last part.
* `pfaIn_implies_ocaIn` (PFAImpliesOCA): its second half is `exists_homogeneous_of_hasFiltersIn`
  (OpenColouringAxiom.lean, a copy with `HasFiltersIn` as hypothesis); use that.
* From Wip/ProperTreeAxiom3 (section 10): `Forcing/SymmetricSystems` (Data, Sys, Poset, MainLemma, Levels) with H(theta),
  a set of points and a set of requirements as parameters, in place of omega1 and H(aleph2); then ChainData, ChainPoset,
  ChainLemma, ChainLevels are the case where the isomorphism relation is equality. `Points` (Far.lean, FarData.lean,
  FreeSequence.lean): state the lemmas for a set of ultrafilters (`FarPoints`), not for a list of length omega1.
* `PureFormula.exists_name` (ChooseName) is a special case of `PureFormula.exists_name_of_forall` (NamedKeeping), and
  `exists_data`, `name_step` (NamedPoset) are repeated there. `collapsePoset_exists_keeping_poset` could use
  `exists_forcedPosetData_keeping`. `isFreeSequenceOn_def` and `Ult`, `ult_iff` should not be private.
* From Wip/ProperTreeAxiom4 (section 11): `PointList` and its closure lemmas (CompactPointsStep) with any index set I in
  place of omega1 (`PointFamily`); then `clPoset` replaces the first poset there, `Omits.exists_pointList` needs no CH and
  is the case I = P(omega) of `exists_pointFamily`. `exists_formula_free` (ProperTreeAxiom3/FreeSequences) should not be
  private, and its two-step assembly should be a lemma used by both principles. The final case analysis in
  `FarPoints.hasFreeSequenceOver` and `PointFamily.hasFreeSequenceOver` is the same.
* `mathiasTowerPoset` lemmas (MartinAxiomConsequences) not private and for families with infinite finite intersections, not
  only towers; then `exists_pseudointersection` is short.

## 5. The 14 two-sided properties in cell 1 with the Souslin tree W

Codes as in notes/forcing/universe-properties.yaml. The rules named are in universe-theorems.yaml (all proved in Lean).
Exact properties of the model: from sigma-centred posets, which keep every Souslin tree (standard; the library has
it for iterations, `fsIter_sigmaCentred_preserves_binarySouslinTree`; the statement for one poset is to be connected): C, so Hu, Me, R, M, ~D, ~BN, ~E, ~Z, ~Pa; from W: ~O, ~Co. These need only the axiom.
~X and t = c (TC) need c = aleph2 = 2^aleph1 (C2): PLAN, from the model as for PFA; Col(omega1,mu) keeps W by
`countablyClosed_preserves_souslin_tree`, and kappa becomes aleph2.

| property | value | why |
|---|---|---|
| L, K | false | the tree alone (rules `binary-souslin-tree => ~L`, `~O => ~K`) |
| N | true | C => N |
| Hp | false | ~O, ~E => ~Hp |
| F | false | martins-axiom-sigma-centred, ~ch => ~F |
| T | true | t = c (needs C2) |
| V | false | t = c (needs C2) |
| Mp | false | t = c (needs C2) |
| J | true | IN LEAN (section 9): PW => OCA => O1 => J |
| A | true for every W | IN LEAN (section 11): PW => P and SA => A; for coherent W: Dow, PFA(S) and countable tightness, Theorem 2.1 |
| B | true | property-B-lean-plan.md section 1 with the repairs of property-B-check-9.md (Q*P keeps every Souslin tree); not in Lean |
| Tr | true | IN LEAN (section 9): PW => OCA, and the rule `oca => Tr` |
| I, Al | not decided here | no rule applies |

So the axiom adds J, Tr, B and A, to what the small cardinals give. Nothing beyond the entry `pfa-tree-A-B` of
values-B-proof.yaml was found. A row counts only when both the axiom and the consequence are in Lean.

## 6. Done in Lean (2026-12-23): first milestone

All built with `--wfail`; `exists_properTreeAxiom` uses only propext, Classical.choice, Quot.sound.
Files in `Wip/ProperTreeAxiom/`, in order of import:
* `Kept`: `Holds`, `Keeps`, `IsIterable` (the class parameter), `keepF` (one formula for all models), `forcesAt_iff`.
* `Guide`: `pfaIter_stage_congr` (stage alpha depends on the guide below alpha), `Closed`, `exists_guide` (the new guide).
* `Stages`: `IsIterable.holds_guided` (section 3 (b)).
* `Names`: `NamesKeeping`, `exists_namesKeeping` (3 (c)).
* `Transfer`: `aleph1In_ultrapower`, `NamesKeeping.ultrapower` (3 (d)).
* `Reflect`: `reflection_of_hit` (general form of `pfa_reflection_lemma`), `hit_of_closed`, `reflection_of_keeps`.
* `Axiom`: `KeepingAxiomIn`, `filter_of_reflection`, `IsIterable.exists_keepingAxiom`.
* `Souslin`: `isIterable_souslinF`, `ProperTreeAxiomIn`, `ProperTreeAxiomIn.hasFiltersIn`, `exists_properTreeAxiom`.
Section 3 went through without a change. Not used: that W is coherent, or normal beyond the definition of the library.

## 7. Done in Lean (2026-12-23): second milestone

The eight modules above are now in `Forcing/ProperTreeAxiom/`; the new ones are in `Wip/ProperTreeAxiom/`. All built with
`--wfail`; the main theorems use only propext, Classical.choice, Quot.sound.
* `SmallForcing`: `isSupercompactIn_extend_of_small` (a poset of size gamma < kappa keeps kappa supercompact).
* `Ground`: `exists_supercompact_coherent_souslin` (kappa supercompact, diamond, a coherent Souslin tree).
* `Cardinals`: `collapse_of_reflection`, `powersetIn_aleph1_le_of_hasKappaCC`, `IsIterable.exists_keepingAxiom_cardinals`
  (class as a parameter; extra hypothesis: countably closed posets keep the property), `exists_properTreeAxiom_cardinals`.
* `Combinatorial`: `KeepsTreeIn` (names for antichains as sets of pairs, no forcing relation), `keepsTreeIn_iff` (for
  proper posets: the same as Souslin in all generic extensions, both directions), `ProperTreePrincipleIn`,
  `properTreePrincipleIn_iff`.
* `Model`: `ProperTreeAxiomIn.not_chIn`, `.martinAxiomSigmaCentredIn`, `.holds`; `exists_ctm_properTreeAxiom`: coherent W,
  the axiom, c = 2^aleph1 = aleph2, MA(sigma-centred), profile `largeTowerNumber false`.
* `Principle`: `SetTheory.KeepsTree`, `SetTheory.ProperTreeAxiom`, `IsSigmaCentred.keepsTree`,
  `ProperTreeAxiom.existsBinarySouslinTree`, `.martinsAxiomSigmaCentred` (at aleph1).
* `TreeCode`: `IsTreeCode`, both translations of a given tree. `Bridge`: `properTreePrincipleIn_univ_iff`.
* `Consistent`: `properTreeSentence`, `properTreeAxiomConsistent`, `properTreeAxiomAleph2Consistent`.
* `Consequences`: `ProperTreeAxiom.aleph_one_lt_towerNumber`, `.continuum_ne`, `.martinsAxiomSigmaCentredFull` (c = aleph2).

Rules: PW => binary-souslin-tree; PW => ~tower-number-aleph-one; PW => ~ch; PW, continuum-aleph-two =>
martins-axiom-sigma-centred. With the rules in the list these give ~L, ~O, ~K, C, N, ~E, ~Hp, ~F from PW alone, and T, ~V,
~Mp with c = aleph2.

## 8. Not covered

1. Coherence of W is in the theorem on the model, but not in the sentence: `ProperTreeAxiom` says "some Souslin tree".
   No longer needed for A and B: they hold for every W (sections 10, 11).
2. J: done, section 9.
3. That c = aleph2 follows from the axiom: not looked at.

## 9. A, B, J in the row "t > aleph1, Souslin tree, uncountable Q-set" (2026-12-23)

Which paper result decides what (PW = `ProperTreeAxiom`, W any Souslin tree unless said):

| property | value | paper result | state |
|---|---|---|---|
| J | true | property-B-proof-side-4.md 1.2 (OCA part), then O1 => J | LEAN, type level |
| B | true | property-B-proof-side-4.md 1.2 (SA and J => B); or FP by property-B-lean-plan.md section 1 with the repairs (H''), (4'') of property-B-check-9.md, then FP and J => B | paper; J is now there, so FP (or SA) from PW is all that is missing |
| A | true | section 11, for every W (Dow, Theorem 2.1, for coherent W) | LEAN |

J was the shortest. Proof in Lean, files in Wip/ProperTreeAxiom2:
1. OpenColouring: under CH the ccc poset of finite homogeneous sets has no uncountable antichain in any larger model
   with the same omega1 and no new countable sets of finite sequences from X (`ThinOver`). The extension by W is one.
2. ThinKeeps: so (poset) x W is ccc and the poset keeps W.
3. ChooseName: maximum principle for pure formulas. NamedPoset: name for the poset over Col(omega1, c).
4. TwoStep: M[H] lies in M[G1][G2], so a two-step iteration keeps W if the second step does.
5. OpenColouringAxiom: `ProperTreeAxiomIn.ocaIn`. Consequences: `ProperTreeAxiom.oca`, `.ocaAleph1`,
   `.separableCompletelyNormalTightness` (J), `properTreeAxiomTightConsistent`.

The passage from countable transitive models to the universe is `satisfies_univ_imp_of_forall_ctm`, so the rules
`PW => oca`, `PW => O1` hold as implications of types. The coherent form of the principle is not added: nothing here needs it.

## 10. FP, SA and B from PW (2026-12-23), in Lean

Files in Wip/ProperTreeAxiom3. No continuum hypothesis is used, and W is any Souslin tree.
Let N satisfy the axiom for W, R a splitting relation of being far in N, U generic for (infinite sets, almost inclusion).
1. FarPoints: points = all ultrafilters of N. Settle: in N[U], if there is no free sequence for R over N, then for each
   set Y of points some b in U belongs to no point of Y or is in the closure of a countable part of Y (else a recursion
   of length omega1 gives a free sequence). Since t > aleph1, aleph1 members of U have a lower bound in U.
2. ChainData, ChainPoset, ChainLemma, ChainKeeps, ChainLevels: finite chains of countable elementary submodels of
   H(theta), each with a point; proper, keeps W. ChainFar: the data from R and U (requirement b in U: the point contains b).
3. ChainSequence: the levels give a free sequence. If N[U] has one already, the trivial poset is used.
4. NamedKeeping: maximum principle without a bound for the named set; `exists_forcedPosetData_keeping` for any formula
   with one parameter; the extension by a two-step iteration equals the extension by the two steps.
5. FreeFilter: filters meeting aleph1 dense sets give a free sequence in N if all extensions have one.
6. FreeSequences: `ProperTreeAxiomIn.splittingFarHasFreeSequenceIn`. Consequences: `ProperTreeAxiom.splittingFarHasFreeSequence`,
   `.seqCompactSpace`, `.existsQSet`. Rules: `properTreeAxiom_imp_SA`, `properTreeAxiom_imp_B`, `properTreeAxiomBConsistent`.

Other principles: FB fails, since FB => L and a Souslin tree gives ~L (both in Lean).

## 11. Task 7: PW implies P, hence A (paper argument, for every Souslin tree W)

**Result.** For every binary Souslin tree W the axiom PW(W) implies P (`SeqCompactPointsFull`). W need not be coherent.
Dow, *PFA(S) and countable tightness*, Theorem 2.1 (read, preprint of July 2017), has A for coherent trees; there the
coherence enters only through "P keeps S iff P x S is proper". The forcing below keeps every W by the lemma of
section 10 (`chainPoset_keeps_souslin`). Point by point I found no place where the proof needs a special W.

*Setting.* N satisfies PW(W); R is far; X is the family of points y_x, x in I = P(omega); z is an ultrafilter which is not
the place of a point of X; R has no free sequence in N. "cl" is the closure in the space of R. By MA(sigma-centred)
aleph1 sets of naturals with infinite finite intersections have a pseudo-intersection. *Tightness* (T): if D, a subset of
X, is closed under limits of its countable subsets and z is in cl D, then z is in cl c for a countable c in D (aa50, from no
free sequence; the number of points plays no role).

*First poset Q.* Countable c in X with z in cl c; d <= c if d is in cl c. Countably closed by (T). So W stays Souslin,
and there are no new reals or countable sequences of old sets.

**11.1 Sets.** Let D_j, j in J, |J| <= aleph1, be sets around z, b in Q. Then some a <= b in Q has cl a inside all D_j. *Proof.*
Enumerate b with each point infinitely often. For one more D around z the traces of finitely many of the sets meet, so
there is a pseudo-intersection; a cluster point of it in X is in cl b, in all D_j and in D. So z is in the closure of the
set of the points of cl b in all D_j; apply (T).

**11.2 Predense fusion.** Let H be a relation on a countably closed poset x W, hereditary in both coordinates, such that
below each (p,t) with p <= p0 there is (p',t') in H. Then some p' <= p0 has (p',t') in H for a dense set of t'. *Proof.* Otherwise
choose (p_i,t_i), i < omega1, in H, with p_i decreasing and t_i pairwise incompatible, against the ccc of W.

Let Phi be in N, a hereditary relation on Q x X x W (for a Q-name Y of a subset of X x W: q forces (y,s) in Y for some s above
or equal to t in the order of the poset). Good(q,t): there is c in Q with q <= c and Phi(q,y,t) for all y in c. Poor(q,t): there are no q'' <= q,
t'' <= t, c <= q with Phi(q'',y,t'') for all y in c. Miss(q,b,t): there are no q'' <= q, t'' <= t, y in cl b with Phi(q'',y,t'').

**11.3** Below each (q,t) there is (q',t') which is Good or Poor. *Proof.* If none is Poor, then by 11.2 there are
q = q_0 >= q_1 >= ... such that for a dense open set of s there is c <= q_n with Phi(q_{n+1},y,s) for y in c. Take one s for
all n (W is omega-distributive), and c_n. The sets e_m = union of c_n, n >= m, are in Q, decrease, and e_m <= q_m. A lower bound q'
of all e_m is below e_0 and below all q_n, so Good(q',s).

**11.4** If Poor(q,t), q1 <= q, b <= q, then there are q' <= q1, b' <= b, t' <= t with Miss(q',b',t'). *Proof.* Let
Y(q',s) be the set of y with Phi(q'',y,s) for some q'' <= q'. (i) If for some q' <= q1, b' <= b, t1 <= t and all s <= t1 the point z is not
in the closure of Y(q',s) in cl b', then 11.1 with J = the nodes s <= t1 (this is where aleph1 many nodes are treated at once)
gives a <= b' with cl a disjoint from all Y(q',s); so Miss(q',a,t1). (ii) Otherwise, by (T), for all such q', b', t1 there are
s <= t1 and c <= b' in Q with c in Y(q',s). Take a countable elementary K with everything in it and a node t* <= t of
height at least K cap omega1; t* is below a member of each dense set of K. Enumerate K cap Q as q_j, and choose a_j in K decreasing,
a_0 = b, a_{j+1} in Y(q_j,s_j) with s_j in K, t* <= s_j (for q_j <= q1). The closed set Z, the intersection of the cl a_j, has a countable
pi-base at z (this is `FarRel.exists_family`, from no free sequence in N, with J = the sets which some a_j avoids). Go through the
pi-base infinitely often: y_m in a_{j+1} and in the current set, with q_j the current condition and j >= m; then
the next condition is below q_j, in K, with Phi( . ,y_m,s_j). So z is in the closure of c = {y_m}, c <= b <= q, and a lower bound
q'' has Phi(q'',y,t*) for all y in c, against Poor(q,t). (No new reals, and nothing about t* beyond its height.)

**11.5** By 11.2 for Q and for Q x Q: the q' with the following property are dense. For all q1 <= q', b <= q' there are q2 <= q1 and
a <= b such that for a dense set of t', Good(q2,t') or Miss(q2,a,t').

**11.6 ChainData in V = N[G].** Points I. Requirements: the g in G ("x in cl g"), and *the sets Y themselves*, where x
meets Y if for each t with (x,t) in Y some t' <= t is good: there are a countable c and g in G with g in cl c and each y in c has
(y,s) in Y for some s with t' <= s. With this choice `key` holds by definition, and the content is in `ok_ex`: countably many
requirements have a common point. *Proof.* For Y_n take q_n in G as in 11.5, and S in G below all q_n and all given g. By
genericity and 11.5 each b <= S has a <= b all of whose points in cl a meet Y_n. Q is still countably closed in V, so there is
one a <= S for all n; take a point of a. `nb`: x and z have disjoint closed neighbourhoods, and some g in G lies in that of z.

**11.7** The forcing with chains of models for these data is proper, keeps W and gives a free sequence (as in section 10). Two-step
iteration, one filter for aleph1 dense sets: a free sequence in N, a contradiction. So P holds. With SA (section 10), A.

*What does not work.* The stronger form of `key` with one g in G for all t is not needed and I do not know it: G has no lower
bounds for aleph1 members. Here the a of 11.6 is not in G.

**11.8 Done in Lean (2026-12-23).** Files in Wip/ProperTreeAxiom4, all built with `--wfail`, only the standard axioms:
PointFamily, PointPoset (Q, countably closed), Pseudointersection, DeepPoints (11.1), TreeFusion (11.2), CountableClosure,
TreeGround, Settle (11.3-11.5: `exists_settled`), GenericPoints (requirements in N[G]: `exists_meets`,
`exists_common_point`, `exists_nbhds`), PointChain (`exists_chainData`), PointSequence (`TreeGround.exists_poset`), PointsFull
(`ProperTreeAxiomIn.seqCompactPointsFullIn`), Rules (`ProperTreeAxiom.seqCompactPointsFull`, `properTreeAxiom_imp_A`,
`properTreeAxiomABConsistent`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

## 12. Task 8: the whole row under PW (started 2026-12-23)

**State of the values** (rules in notes/forcing/universe-theorems.yaml, all Lean): PW => Souslin tree, t > aleph1, OCA, Q-set, J, SA, B, P, A. So
~O, ~Co, ~L, ~K (tree); C, Hu, Me, R, M, ~D, ~BN (t); N (C => N); ~Al (C => ~Al); ~E (Q-set); ~Hp (~O, ~E); Tr (OCA => Tr); ~F, ~Pa, T, ~V, ~Mp by
TC. TC needs c = aleph2, which until now came only from the model. So c = aleph2 from PW is the missing step (12.1).
I: not decided by any rule; this is the open entry "I, ~D" of universe-principles.yaml (I under t = c). PW gives b = c, so there is a Dow-Shelah space, which
has points of countable pi-character and so does not refute I. No new idea here; I left it.

**12.1 PW => c = aleph2 (also PFA => c = aleph2).** The idea of Moore's set mapping reflection (Set mapping reflection, 2005: coding by comparing two
ladders), with a poset made directly, without elementary submodels in the conditions. For limit v < omega1 fix h_v : v -> omega monotone and
unbounded, for y < omega2 of cofinality omega g_y : y -> omega monotone and unbounded; S_n disjoint stationary sets in omega1. For r in P(omega) let
b_r(v) say "v in S_n for some n in r".
*Poset.* Countable subsets c of omega1 x omega2 with a last point, strictly increasing in both coordinates, closed under limits of strictly increasing
sequences, such that for each limit (v,y) of c, for all earlier (x,z) in c near (v,y): h_v(x) < g_y(z) iff b_r(v). Order: end-extension.
*Decoding.* aleph1 dense sets give an uncountable closed chain C with sup y-coordinate d < omega2. If r, r' have the same d, then C and C' meet in an
unbounded closed set (interleaving), whose limits meet each S_n. At a limit of common points in S_n both conditions hold for the same points, so
n in r iff n in r'. So r -> d is injective, c <= aleph2.
*Step.* Let D be dense, p a condition. (1) There is a < omega1 such that for each z0 < omega2 some extension in D has all new points with x <= a, z > z0
(pigeonhole). (2) There is e < omega2 such that for each x0 < omega1 some extension in D has all new points with x > x0, z <= e. Let M be a countable set
of conditions closed under choice functions for (1), (2), v and y the suprema of its last points. If b_r(v), use (1) with g_y(z0) > h_v(a); otherwise (2) with
h_v(x0) >= g_y(e). So the new points obey the rule for (v,y), and the union of a sequence of steps with (v,y) on top is a condition below all of them.
*W.* The same with, for each node t of level v (countably many), an extension p' in M and s < t with (p',s) in a dense open subset of P x W: for p and a set E
of extensions which is open, the s with (p',s) in the set for some p' in E contain a whole level (W Souslin). So the poset is proper and keeps W.

**12.2 State at the stop (2026-12-23; the project is being wrapped up).** Settled on paper only: 12.1, my own proof sketch, not checked by a second reader. Only the
decoding step (file 1 below) is in Lean, so the rule PW => c = aleph2 must not be listed. The values which do not need c = aleph2 follow from Lean rules
already listed, once PW => SA, B, P, A are moved. T, ~V, ~Mp, and ~F through the rule TC => ~F, need c = aleph2; in the model of `properTreeAxiomABConsistent`
it holds. I stays open.
*Lean plan for 12.1, at the level of types* (no models of set theory needed; `SetTheory.IsProper` is a game and `KeepsTree` speaks of the order only):
1. ClosedChain: counting functions, conditions, order, one more point, decoding (`Code.exists_agree`). Written and built with `--wfail`: Wip/ProperTreeAxiom5/ClosedChain.lean; nothing uses it yet.
2. Fusion: a countable set M of conditions closed under choice functions for the two steps; then the sequence with (v,y) on top. Not written.
3. Properness (strategy: the closure under the functions of the dense sets played so far) and `KeepsTree` (uses `exists_forall_mem_of_dense` in
   Theorems/SubOstaszewski/Tree, private). Not written.
4. c <= aleph2 with K = omega2 and `StationaryPsi.statT`; PFA => c = aleph2 is the same without the tree. Not written.
