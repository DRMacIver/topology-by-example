# Al in cells 5 and 6B: Lean notebook (Wip/AlphaModels)

Principle HS (`Alpha.SmallHittingSubfamilies`): every omega-hitting family has a HITTING subfamily of size <= aleph1.
SH => HS; C2, ~HS => ~Al (b > aleph1 from Al itself). Internal form, sentence and `univ_iff`: HittingBridge.

Files (all built with --wfail, standard axioms): HittingSubfamilies, HittingIn, HittingBridge, ThinSets,
CreatureBranch, QSetHitting (6B Q T and Q S, ~HS), SubfamilyRules (the only file importing OpenProblems).

6B Q rows: thin sets are omega-hitting; the branch of a measured creature tree avoids all thin sets of its stage;
the poset is used cofinally for the tag {empty set} (QSetHitting, `cofinally_avoidsThin`).

Left for 6B power T, power S, plain S (Theorem 12):
- `IsAlternation` contains `last : LastModel`, with 2^aleph1 = c, so it does not fit CH + 2^aleph1 = aleph3; a variant
  without it is needed, as is a check of what `borelIn_of_pointSteps` uses (it seemed: allPic, laver, and
  `SuppliedRates.exists_large`, which uses the iterand list; not checked in full).
- the empty index set for the measured poset; R added for the S rows.
- HS under `LastStep`: copy souslinTree_/collapseAleph2_smallHittingIn_iff (only the plain row needs it).
Left for cell 5 (Theorem 11), all six rows: s = aleph1 with random mixed with Hechler/avoiding posets
(Lemmas 6-10). Rule C2_and_NE_imp_not_Al and `NullCoveringEqContinuumIn` exist already.

Possible merge: `not_smallHittingSubfamiliesIn_of_unrelated` (ThinSets) repeats the proof of
`not_smallHittingIn_of_unrelated` (MillerModels/SparseHitting) with small changes.

## Cell 5 (Theorem 11), rows power T and plain T: the route in Lean (checked parts marked [L])

The library models of cell 5 cannot simply be given random reals: s = aleph1 is kept there by an eventually splitting
sequence (or tailRows), which random forcing need not preserve. Instead ONE sigma-centred poset is iterated with
finite supports, length omega_2; ~HS (not SmallHittingSubfamiliesIn) replaces c = cov(N) (C2, ~HS => ~Al).

- RealPoset [L]: sigma-centred posets given by bounded formulas; copies; books for the iteration.
- SummablePoset [L]: conditions (stem s in Str^{<omega}, assignment u -> set of strings of finite weight).
- MeasureLimit [L]: `exists_limit`. Codes f = (list, q), IsCode m f; net f a = (sum of +-1/2)/q.
- Catching [L]: Catches N E H O and `catches_limit` (limit stages, no loss); `exists_uniform`; `exists_definable`.
- Fair N X: for every b, Catches with E m = codes of f with IsCode m f, H_b = {(eta, f) : net f x_eta > -1/(b+1)};
  also for complements. Point masses with b = 1 give s = aleph1.
- Successor step in N: A(t,i) = "some condition with stem t is in Pos with i".
  Claim phi x m v k f: some t, i with Reach phi v t, IsCode m i, A t i, net f x - 1/k <= net i x.
  Good m v k f: IsCode m f and there is xi0 < omega_1 such that for eta > xi0 and phi in N small, Claim phi x_eta m v k f.
  Base: A v i, IsCode m i => Good m v k i. Step: if for all W there are a finite c of pairs (s,g), W <= |s|,
  Good m (v++[s]) (4K) g, and E with IsCode W E, such that for all a and all d of weight <= 1/(16K) some (s,g) in c has
  s not in d and net g a >= net f a + net E a - 1/(2K), then Good m v K f. Fair is applied to the E's (threshold 1/(4K)).
  End: kappa(v) = K0*4^|v|; if no f with Good m s kappa(s) f then phi(v) = {i : exists g, Good m (v++[i]) (4 kappa v) g}
  (when of finite weight) gives a condition with no reachable t, i with A t i.
- Reals added: |g n| dominates; first letters are Cohen; ran g is almost disjoint from ground sets with one string per length.
- Ground: CH; for each eta choose x with net >= 0 for x and its complement on codes in each of countably many sets.
- Models: follow HechlerIteration/Model (exists_ctm_hechler_souslinPair, exists_ctm_hechler_large_power).

## Cell 5, state 2026-12-23: the two T rows are proved in Lean

All files in `lean/TopologyByExample/Wip/AlphaModels/` build with `--wfail`:
MeasureLimit, RealPoset, SummablePoset, Catching, FairStep, FairModel, FairIteration, FairGround,
SummableStems, SummableReals (`EscapesIn`, `not_bounding_not_meagreCovering_escapes`),
SummableModels (`realised_hechler_not_hitting`, `realised_hechler_power_not_hitting`,
both with `assert_standard_axioms`).

- Last step: `EscapesIn` passes to an extension by a Souslin tree (no new reals, and
  `ccc_exists_ground_cover`). The same argument is open for the collapse step.
- Remaining rows of cell 5 (S and Q): mixed books as in HechlerSouslin and HechlerQSet. To do:
  `Fair` must survive the other iterands (`Catches` for posets of size at most `ℵ₁` or for the
  `Q`-set posets), and the reals argument must use only cofinally many stages with the string poset.
- Merge of the two `of_unrelated` theorems: hitting is weaker than `ω`-hitting for the subfamily, so
  the `SmallHittingIn` version is a corollary of the `SmallHittingSubfamiliesIn` version. But
  `ThinSets` imports `SparseHitting`, so the strong proof has to move to `SparseHitting` (which
  then imports `HittingIn`) and be deleted from `ThinSets`: both files change.

## Cell 5, S rows, state 2026-12-23: proved in Lean

`Wip/AlphaModels/StringRows.lean`: `UniverseProfile.realised_noSouslin_hechler_not_hitting (power)`.

- One relation with `RowPreservingAt`/`CatchesRows` does not suffice: each step of the fairness
  argument loses error, so all error levels are needed together with the same hitting set.
  `LevelName`, `LevelLimit`, `LevelStep`, `LevelFamily`: preservation theorem for a sequence of
  relations (`catchesLevels_iterate`). `LevelPosets`: totally proper and countable iterands.
  `LevelCCC`: ccc iterands with countably many tests (`HasLevelTests.rowsPreservingAt`).
- Tests for the string poset (`LevelTests.exists_tests`): not from a least closed set (this would need
  ranks), but by diagonalising under CH to a fair sequence. CH holds at all stages below omega_2.
- `LevelMeasures`: the relations (`measureRows`), `hitFamily`, ground condition `exists_hit`,
  `hasLevelTests_of_copy`. `StringSpec`: `RealPoset.spec` (countable support iterand from any
  RealPoset), reals, `escapesIn_of_cofinally`. `StringSplitting`: splitting number aleph1.
- `EscapesIn` also passes through the collapse step (no new omega_1-sequences).
- The merge of the two `of_unrelated` theorems is done (SparseHitting, ThinSets).

Q rows (not started in Lean). Sketch: finite support book with the string poset cofinally, the poset
avoiding each relation, and the slim posets for Q-sets (as in HechlerQSet). Fairness should survive slim
posets by trace covers. For the avoiding poset: inside each non-small set take an infinite D almost
disjoint from the small sets, and use Frechet limits of measures along D in place of `exists_limit`.
Not checked in detail.

## Cell 5, Q rows: the avoiding step HOLDS (checked on paper 2026-12-23), and is simpler than for strings

N = the model at the stage (CH holds), X fair over N, stems v = finite sequences of naturals, assignments
in N with small sections. HechlerQSet/Step: each non-small P in N contains an infinite D in N with finite
intersection with every small set of N.
- Good(v, m, f, K): f is a code on [m, oo), and for some xi_0 < omega_1, for all eta > xi_0, below every
  condition with stem v there is one which puts some code i on [m, oo) into the name, with
  net f x_eta <= net i x_eta + 1/K. (Quantify over conditions, not assignments: definability is then trivial.)
- Limit: P(v) = {i : some g has Good(v i, m, g, 4K)}. If P(v) is not small, take D inside P(v), g_i for i in D;
  a subsequence of the g_i converges pointwise to p, sum p <= 1; f = code of p up to a small tail. For each W
  there are a SINGLE i in D, i >= W, and E on [W, oo) with net f a + net E a <= net g_i a + 1/(2K) for all a
  (no averaging, no weights). The set of these E is arithmetical in N and has members on all final segments, so
  for almost all eta and every W there is one with net E x_eta >= -1/(4K). The assignment of a given condition
  meets D in a finite set, so for large W the value i is allowed. Hence Good(v, m, f, K).
- If no f is good for s, then v -> P(v) (if small, else empty) is a small assignment which avoids the name.
- Slim posets: apply Fair.sections to the countably many traces. So all iterands share one property of the pair
  (N, R): `KeepsFair` (statement about names for sets of codes, no iteration), and one successor step.

## Cell 5, Q rows, state 2026-12-23: proved in Lean

`UniverseProfile.realised_hechler_qset_not_hitting (sh)` in `Wip/AlphaModels/QSetRows.lean` (standard axioms).
- `FrechetLimit`: limit along an infinite set. `StemFair`: `KeepsFair` (one-step property of an order),
  `Stems` (axioms for stems and small sets), `Stems.keepsFair`. `AvoidFair`: the avoiding poset.
- `TraceFair`: ccc with countable traces, copies of the poset of strings. `FairMixed`: one successor step
  for every order with `KeepsFair`, `fair_mixed`.
- `RealBook`: book with any RealPoset cofinally, avoiding posets, slim posets. `CofinalReals`: b, cov(M),
  `EscapesIn` when the strings are used cofinally. No Hechler stages: strings add the same reals.
- Checked with universe_rows (level lean): Al neither forced nor seen in these two rows; C2, ~HS gives ~Al.
- All six rows of cell 5 are now done. Remaining `gap.py '~Al'` rows are the three of cell 6B (Theorem 12).

## Cell 6B, power T, plain S, power S: proved in Lean (2026-12-23)

`Wip/AlphaModels2/MeasuredAlternation.lean` and `MeasuredRows.lean` (built with --wfail, standard axioms).
- `MeasuredModel.IsMixed F S`: CS iteration over CH; iterands are those of `LaverAlternation.IsIterand` or
  arbitrary totally proper posets; Laver and the creature posets cofinally. No Q-set, no GCH, no bookkeeping
  (the book is the empty set, so the creature poset is used for an arbitrary index set).
- R needs no large-power bound: `oneStepR_pair_of_totallyProper` and `oneStepR_point_pair` do not use it.
- `IsMixed.splitting_and_borel`, `.valid`, `.cofinally_avoidsThin`, `.invariantValues`; `isMixed_alternate`.
- `UniverseProfile.realised_laver_power_not_hitting`, `realised_noSouslin_laver_not_hitting (power)`.
- Plain S: "aleph1 thin sets can be escaped" passes through `LastStep`.
- No KeepsFair-type theorem was needed. Such a theorem for countable supports is
  `catchesLevels_iterate` / `RowsPreservingAt` (Forcing/AlphaModels). HitSystems is about neighbourhood systems
  on omega1 and does not contain it.

## J and V rows (Wip/ConvergenceRows, 2026-12-23)

- Cell 3 Q, T and S: DONE. `CompatibleStage` (stage given by an ultrafilter is locally compatible: J = F x F, pairs
  (stem t, stem s), neighbourhood = conditions (t, A) with s \ t in A; first-order property `exists_compatibleProperty`),
  `CompatibleIteration` (`exists_compatible_iteration`), `SplittingSteps` (the two rows with C2 and IP).
  The first two files repeat proofs of CanjarQSet/{Stage,Coding,Iteration,Model} because `Order` is private and hidden
  behind an existential there; on integration put the clause into the originals and delete the copies.
- C with a tree: PW is registered on the row, only the rule PW => OC / PW => J was missing: `ProperTreeRule`
  (imports Wip/ProperTreeAxiom2/Consequences). Large cardinal (supercompact). Without one: axioms.md 4.1, needs
  "T forces the poset ccc" in the good pairs of Forcing/OCAZFC.
- C, no tree, not MA: property-B-proof-side-2.md 1.12 (b); not begun. J only needs O1, not the space L.
- V in cell 11 plain T: SC => V and the principle of `ColumnModels/ContinuumReadings` exist. Missing: property-V.md 1.4
  (avoiding ground => no closed partition after random reals) and `SuccessorBase` (c = aleph2, 2^aleph2 = aleph3) for the
  countable-support model `exists_ctm_avoiding_large_uniformity` (`SuccessorBase.of_ccc` is for ccc posets only).

## V in cell 11 plain T: DONE (Wip/ConvergenceRows2, 2026-12-23)

Built with --wfail, standard axioms. Shorter than property-V.md 1.4: no conditional measures.
- `MeasuredFamilies`: `exists_forced_set` (a bounded property of a set of M[G] is forced for a relation of M),
  `Avoiding.exists_outside` (Avoiding M, MeasureRep; S in M[G] codes aleph1 closed sets, each point of M in boundedly
  many, each cone contains for each index a point outside given by F in M => a point of M in none).
  Proof: rows (i,k) = nodes put in S_i by a condition below p0 of measure >= mu(p0)/k.
- `PartitionCoding`: `Partitions.exists_recoding` (0-digits follow a fixed function on the thin tree, 1-digits leave
  the first pieces of a countable list), `Avoiding.not_closedPartitionIn_of_measureRep` (needs only omega1 kept).
- `AvoidingReadings`: `powerset_aleph2_le_of_small`, `exists_successorBase_avoiding`,
  `UniverseProfile.realised_random_avoiding_readings`. Registration: profile realised_noPartition_uniformity,
  also '~C2, NE, ~NU, CR'.
- Next: J with C and SH where MA(aleph1) fails (O1).

## J with C and SH where MA(aleph1) fails: DONE (Wip/ConvergenceRows4, 2026-12-23)

Ten files, all built with --wfail; `realised_largeTowerNumber_noTree_openColouring` (t > aleph1, C2, SH, not MA(aleph1),
OCA(aleph1)) has standard axioms. J by the rule O1 => J.
- `ColouringTraces`, `ColourPair`, `CohenColours`, `ColourStages`: as in section 5 of property-B-proof-side.md. The pair
  is a pair of relations D i on omega1; E_i = colouring poset (finite relations, several colours per ordinal allowed).
- `ColourBook`: `exists_colour_book`. The formula of the bookkeeping only says "allowed relation with a clique map for
  A", OCA is not mentioned there.
- `SquareChains`: a ccc square adds no uncountable chain to a Souslin tree. `ColourTrees`: E x E is ccc if E is (code
  two conditions by one with disjoint colours), so no Souslin trees in the last model.
- `NamedSlices`, `CliquePoset`: Lemma 5.4a. Shorter than the paper proof: the sequence y chosen in the ground model
  against ground bad slices also works for E: a point in the bad slice of R[g] is in the bad slice of the shadow
  {u : (a,u) in R, a compatible with p} for some p in g, and countable traces give countably many shadows. No forcing
  relation and no elementary submodels.
- `OpenColouringStep`, `OpenColouringRow`: codes of points, decoding at stages, final model.

## Parcel 11 (~A, ~B in the rows without Souslin trees): plan only, stopped for the pull request; no Lean file written
**Coverage** (docstrings and statements read, nothing rebuilt). CD => ~A is a Lean rule. Waiting in Wip with CD and O: GradedFull3/Row (12 Q), GradedFull4 (12P, 11, 11P Q),
HitSystems4/Rows (4, 9, 10 Q), HitSystems4/HechlerRows (5 Q), HitSystems5/MathiasRows (1 Q), SouslinCompactum3/BigRows (3, 4 plain and power).
Not covered for ~A: 3 Q S (SouslinCompactum4 seems to prepare this cell), 2B Q S, 6B Q S, the two rows of cell C (OCA/Dow), 7 Q and 8 Q (excluded).
~B outside 5, 7, 8: 6B plain/power, 11 and 11P power (LS: random over Laver/promises/Hirschorn; NarrowRows2, RandomTrees work on this), cell 1 (three rows, Dow's space as in 5, 7, 8).
**Plan for 6B Q and 2B Q (perfect-normality-4 par. 5; NOT formalised, my simplifications unchecked by a second reader)**
1. A measure = nonempty member F of `codes N` (finite subset of w1 x w), mass_F(P) = #{z in F : P(z.1)}/#F. Restriction off a set is then normalisation. Comparisons of masses are definable by HasInjectionIn between products.
 Miss' c F: (#c+1)*#(F in Cov c) <= #F. Near' x n F: (n+1)*#(F off Nb x n) <= #F. Measured: every unbounded family of measures (no smallness condition) has all late points as limits. It gives IsHitIn k for all finite k.
2. Limit stages: copy HitSystems/Limit with Near', Miss'.
3. Cluster lemma: for f : w -> measures and eps there is F such that for each c infinitely many n have F(Cov c) <= f_n(Cov c)+eps. Proof: sup of |F| over finite submeasures F with
 {n : F <= f_n+d on all subsets of c} infinite for all c, d; if the sup is < 1, apply Measured to the restrictions of f_n off Cov c, with f_n compared to a fixed f_m on the subsets of e
 (countably many (e,i,m), so one internal bound), and add a late point to F.
4. Laver: pure limit at depth l with error 1/(N+l); 1/(N+l)-1/(N+l+1) pays for the cluster lemma. 5. Measured creatures: call H good for (l, theta) if for each c with H(Cov c) >= 1-1/theta some step at l has a level
 all of whose nodes put a member with mass >= 1-eps in Cov c; averages are good by MeasuredQSet.exists_thin_tree.
6. Small tree poset: totally proper and keeps IsHitIn k for all k; an unbounded family then has a countable unbounded subfamily (pressing down), which is in the ground model.
7. 6B Q: replace the iterands `withTrees` by `smallTreeSpec` (forcing with a given Souslin tree is not known to keep the system). 2B Q: Mathias forcing for the coideal of a tower is still to be done; smallTreeSpec in place of Miller forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
