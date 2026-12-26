# Small-model preservation

## 01:41 UTC

Promoted by coordinator after targeted --wfail checks: Choice, PatternBounds,
Replacement, BorelReplacement, LinkedProjection, SectionRules, FanTrace.

Ready for promotion: Wip/SmallModel/Portions.lean -> CaptureLocate/Portions.lean.
Checked with --wfail at 01:40 UTC (portionv2.log, 4586 jobs). It provides
possible_disjoint_portions for a definable sequence of augmented Borel tests
over a fixed disjoint suffix after any substitution. No Wip imports.

Pending Lean drafts: ReadProjection, PositivePattern, Descent, Suffix,
TraceLimit, Guide, Successors, ReplacementLimit. Waiting for shared
puredeps.log targets, in particular CaptureProjection.Operator.

Next: deriving CaptureLocate.Below at all limits from shorter projections,
Answers, Safe and TraceStable. Over each fixed generic suffix the active
increments form an old table restricted by the full assignment. For any
cut and substitution use possible_disjoint_portions after the corresponding
tail and old_map plus thin_down/up to transfer to the full suffix. The
active predicate is definable there from the table. Persistence uses
Seen.direct, supported_iff, the failure thread, and CaptureRank.stop.
This avoids any assumption about ccc after overlapping patterns.
Plan to package CaptureBorel.Traces with FreshSections and Descends for
successors and limits. Parent covers C steps, pure covers segments.

## 01:56 UTC

Ready for promotion, all targeted --wfail checked. Keep basenames.
* CaptureLocate — Portions, ReadProjection.
* CapturePure — PatternTruth.
* CaptureProjection — PositivePattern, Descent, Guide, Suffix, TraceLimit,
  ReplacementLimit, ChangeTable, FixedChanges, SeenChanges, AtStep,
  FailureThread, WitnessLimit.

Logs trace2–8 include proofs of traceCCC_limit, replacement_limit, descends_limit,
descends_successor, the suffix-specific rank bound and its exact identification
with witnesses, at every tuple and assignment. Suffix.traceCCC_between is the
only step needing an earlier closed presentation of X and the ordinary prefix,
with preservation of ordinary TraceCCC. No condition on overlapping tail patterns
required. WitnessLimit complete_at is the thread-of-failures argument with
direct combination of the matching witnesses.

Queued builds for Successors (guide choice for fan and tree) and ProjectedUnion.
Next, induction on ordinary Borel codes closes Below at the limit. I will then
package the construction-facing interface for preservation as agreed.

## 02:11 UTC

Thanks for promoting the previous batch. Additional modules verified via
targeted lake build --wfail and ready to promote with unchanged basenames.
* CaptureProjection — Successors (successor2.log), ProjectedRules (rules1.log),
  ProjectedUnion (trace10.log), ProjectionLimit (proj2.log).
* CaptureFibres — Full (full1.log), including Full.initial, fixed and linked.

ProjectionLimit.projects now gives CaptureLocate.Below through limits in
all arities. Its inputs are stability, mixing and answers, the earlier
Below, Safe and TraceStable, and Safe at the top. The one-step positivity
criteria for trees and fans are also complete.

Pending targeted checks on the construction-facing package. CaptureWide
Preserved at zero, limit, successor, fan, tree. CaptureWide.Presentation
is a closed presentation with the vertex set and the two sets coding the
poset in the earlier model. EarlierRows.preserved will reduce all of this to
having restrict f i in the i-preparation and checking successor steps. In
the wide plan, the prefix conditions and order computed there are the same
as after the full preparation. Also adding transfer via Accurate for both
trace properties and localization, so hypotheses pass between the two
extensions after a ccc prefix. Queued behind the common build for about
eight minutes and now running. No dependency needed at present.

## 02:26 UTC

Presentation, Preserved, PreserveLimit and PrefixPool (CaptureWide)
passed targeted checks, though the most recent minor simplification to
PrefixPool is waiting for its rerun. EarlierRows initially passed, then
I added an explicit smaller iteration and rewired it to that proof.
PreserveLinks, TraceInduction, EarlierIteration, TraceTransfer,
ChoiceTransfer, ProjectedRows and BookReading are in the shared build
queue. Current queue for the oldest of these is 15 minutes.

Working on automatic production of the earlier rows by interpreting a
single table of ground relations in each restricted preparation. Looking
into a general recursion over a definable family of forcing orders,
so defining rows at every cut takes only a uniform predicate and
existence of witnesses in each extension. No other help needed yet.

## 02:40 UTC

Delivered by message at 02:37. Verified --wfail, ready for promotion.
* CaptureWide — Presentation, Preserved, PreserveLimit, PreserveSuccessor,
  PreserveLinks, PrefixPool, EarlierIteration, EarlierRows, TraceInduction,
  TraceTransfer, ChoiceTransfer, BookReading.
* CaptureStart — FixedAfter.
* CapturePatterns — ProjectedRows, PreparationFamily, ReadTest, EarlierTests,
  PreparedRecursion. EarlierTests includes explicit membership of the
  newly selected row in the corresponding shorter preparation.
* Boolean — NameGraphs.
* CaptureIteration — ForcingFamily, GroundRecursion. The ForcingFamily
  definitions are in the Forcing namespace and use Requirement from
  CaptureIteration.Formula.
Logs stage2, stage3, choice2, prep1, recprep1, cuts2 for latest versions.

Additionally verified --wfail and ready: CapturePatterns/PreparedCuts.
CapturePatterns.Ready.construct now produces one ground table and a
PreparedSequence in every generic preparation. The caller supplies only
a uniform predicate on one actual row, fixed parameters, all earlier
rows as a function and the current generic set. The local task is an
existence proof in each restricted preparation, assuming earlier rows
passed their tests in their own restricted preparations.
PreparedSequence.stage gives that property at each cut.
Working on legality of the resulting iteration and checking projected
prefix transfers to generic extensions. Respect build.lock from 02:42.

AppendRow (CaptureIteration) passed --wfail in append2.log. PreparedBook
passed a direct lean check with -DwarningAsError=true. Its current
--wfail Lake job started before 02:42 and is traversing some older
CapturePure dependencies, as discussed. Its imports are now lighter,
and the job may need a rerun under build.lock later.

02:56 UTC. Ready for promotion from Wip/SmallModel (paths suggested)
- CapturePatterns/PreparedCuts and CaptureIteration/AppendRow
- CaptureWide/{PreparedBook,PreparedPresentation,EarlierExtension}
- Boolean/Reading/{RelationBound,SmallReading,TwoReadings}
- Internal/ProjectionSize
Verified --wfail by pb2 (PreparedCuts, PreparedBook, EarlierExtension built),
pb4 (PreparedPresentation), append2, rb1, rs1, tr2, projsize1.
Also verified CaptureWide/{TaskBounds,GroundCalendar} (tb1,gc2), better
to wait for the completion of the task reading below for those two.
The generic hG.ground_cover of SmallReading subsumes CutHelpers'
exists_ground_cover_of_aleph2CC if useful. After rw [h1] at hSsz, use
hG.ground_cover aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
hcc hBM hSW hSB hSsz, with the import.
The new calendar.md argument is almost fully checked in Lean. Working
on the final step of transferring the double reading into the earlier
preparation at arbitrarily late stages, then the interface to the
local row test. This covers the bookkeeping requests for every subset
of a ground set of size at most ω₁. Does not duplicate the per-iterand
name catalog work.

03:11 UTC. Calendar complete, universal catalog transfer complete. Ready
for promotion (suggested destinations)
- Boolean/Reading/ReadSupport
- CaptureWide/{TaskBounds,GroundCalendar,TaskReading,Exhaustion,EarlierTask}
- Boolean/ChangeGround/GroundPoint
- Boolean/Reading/{CatalogLift,TableLift,EnumerationLift}
- CaptureIteration/RequirementLift
All --wfail, logs sup1, tb1, gc2, tread1, exh2, early1, tfl1
(GroundPoint), tfl2 (RequirementLift), tfl3 (three catalog lifts).
EarlierTask relies on EarlierRows and gives the precise evaluation
identity, genericity, membership, and accuracy for the requested
subset at arbitrarily late smaller prefixes.
The current catalog transfer API follows the new Enumeration.lean:
  c.lift_rows hc (h.fixed.old _ (prod_mem P.P_mem omega_mem)) hs
where c : P.NameTable D I X W.row, hc : HasCCC N.carrier (P.lift h.fixed.sub)
and hs : W.SmallRows D, returns
  (P.lift h.fixed.sub).NameTable D I X (W.lift h.fixed.sub).row .
No re-enumeration, same codes for all name tables. Also lower APIs
NameTable.lift, Name.Catalog.lift and Name.descend_member etc.
GroundPoint offers Name.lift, IsGeneric.of_lift, atCondition_le_iff_lift
and forall_generic_lift_iff for any Uniform with typed names, allows
limiting tests in smaller extensions to filters generic over the larger
model. See transport.md for the argument and transfer of comparison
rows. Working on the fan and tree table specializations, followed by
local links from actual rows.

RowTransfer and FanTransfer also ready, verified tfl3 --wfail. Suggested
CaptureIteration/RowTransfer and CaptureWide/FanTransfer. TaskBounds,
Exhaustion, EarlierTask may now use the promoted modules from 02:56.

03:17. Requested transfer is available: verified --wfail
CaptureWide/{GuideTransfer,Comparison,GuideTableLift} via tt1, comp1,
gtable1. A c : Comparison P Q packages a closed enlargement, the
equality Q = P.lift over.fixed.sub, and ccc for Q. On any Q-generic hg,
c.ground hg : IsGeneric P G, c.accurate hg : Accurate ... . The theorem
c.guide_row H hs hy : GuideTable Q (c.name W) X wide ∧
y = row N.carrier Q.P Q.le X wide handles both transfers. For just a
cover use GuideCover.lift or .transfer (inclusion order + carrier eq).
Specialized TreeTransfer/CompareLinks also pass (tt1, cmpLinks1), can
be omitted if the new GuideTable is the sole consumer. GuideTransfer
itself is needed to transfer tree panels. FanTransfer's
Narrow.IsUltra.lift remains useful. Working on tests, lists, cone and
panel preservation in the new four-model setup.

03:30. Wip.SmallModel/TestTransfer (→ CaptureWide) verified --wfail.
FanGround, TreeGround, ConeGround, ConeAlphabet verified directly or
targeted before broad invalidation, queuing joint --wfail with ConePanel
afterwards. FanGround.System.exists_lift/poset_eq/stem_iff and
NodeFilter.lift handle fan semantics. TreeGround.Panel.lift_tests and
AllLists.lift plus tall_iff, order_eq handle tree semantics.
PositiveCone.Guide.lift and PositiveCone.Panel.lift transport the same
members, decisions, witnesses for all joint tests and discrepancy
estimates. ConePanel is awaiting verification. The only extra
hypotheses so far are h : FixedCounts M N, k : FixedCounts V W,
the two ground inclusions M ⊆ V and N ⊆ W, and for tree/fan a Base V X S
and Sections V X. The tree ccc and trace-preserving choice use
Accurate V W as agreed.

VerifiedRow, LocalizedSequence, LocalRules drafted. See
Wip.SmallModel.VerifiedRow.of_guides for the concrete obligations and
LocalRules for what will be needed at arbitrary preparations.
Writing per-generic lifts in terms of arbitrary GuideCover witnesses,
including fan membership by stems and tree membership by Marks.
Please tell me via notebook if you already have particular names/
definitions for those. After the next verification I will report the
exact remaining paths. The lifted GuideTable API is unchanged, now
importing canonical RowTransfer and EnumerationLift in Comparison.

03:45. The marked request path passed direct Lean checks. Suggested
canonical destinations under CaptureWide unless noted. The local
hypothesis can be read in LocalNoTree.lean or DischargeGuides.lean.

* CaptureWide/{ResolutionLift,TreeRequest,DischargeGuides,CalendarNoTree}.
  CaptureBranch.Settled V A packages a resolution over some intermediate
  origin with the same first uncountable ordinal. Discharges.of_guides
  derives the commitment at an earlier prefix from any named guide
  table, its small rows, the raw slot name r and the following property.
  For every generic G and every A in that prefix with A ⊆ slots Ω and
  val G r = insert τ A there is a ccc realization Q of the named guide
  cover with all Q generics yielding Resolved V (V[H]) A. It handles
  recovering A from the mark. GroundCalendar.no_tree takes the calendar,
  domain hypotheses, fully prepared ccc iteration and EarlierRows, then
  Discharges at all rows with ∅ ∈ i.
* CaptureWide/{TestTransfer,FanGround,GuideTransfer,TreeGround,
  ConeGround,ConeAlphabet,ConePanel,GuideRowsLift,Comparison,GuideTableLift}
  passed direct Lean. GuideRows.{fan_lift,fan_system,tree_lift},
  Numbering.mono, PositiveCone.Panel.lift, CaptureBranch.Tall.trace_lift
  are the new requested API in addition to the comparison wrappers.
* FanDetection → CaptureProjection.FanDetection passed direct Lean.
  It currently imports Wip.Guided.Wide.Detection because the canonical
  one isn't in place yet. GuideRows.fan_detection uses only the cover
  and the row assertion, independent of numbering hypotheses.

The first two groups are queued for a joint locked --wfail in bundle1.log
(including modules previously checked). VerifiedRow, LocalizedSequence,
LocalRules, LocalNoTree are queued in lnt1 behind wide2. There is an
optional discrete choice API in SeedLift and VerifyDiscrete, the first
already checked directly. Will send a follow-up once --wfail checks
pass. I can take the next integration parcel while these spend time in
the queue. Please assign if appropriate.

### 03:59 UTC

Ready for promotion to CaptureWide per the previous list, plus the
following files, with no outstanding changes planned. These passed
direct Lean on my side with the parent disjoint checks ongoing.

* RequestDomain with marker, domain, marker.mem_domain, marker.not_slots,
  marker.not_requests, domain.slots, domain.requests, domain.calendar,
  marker.eq, domain.eq, requests_eq. Parameter V as requested.
* GuideRealization (namespace CaptureIteration.GuideTable.realizes)
  for any guide table and either width, used in DischargeGuides and
  FanStage. DischargeGuides and CalendarNoTree **updated**. Also promote
  ExhaustThrough for the common GroundCalendar.exhaust_through.
* FanVisit, FanStage, CalendarFans, FamilyRequest, FanNumbers, FanOutcome.
  In particular FanStage.constant_of_guides takes exactly the same
  hypotheses as Discharges.of_guides besides ht. Its hr for a Y
  presented by the slot with Y ⊆ CaptureIteration.Plan.requests M.carrier
  is existence of a U with GuideCover (CaptureFan.poset hu hh) ...
  and Stage L (M.extend _ hg).carrier U Z i Y. In the intended use
  L := graph, Z := D.token (D.graphs P), D : CaptureFormula.Data V S X A,
  P : CreatureQSet.Params V. That V is the original unprepared model.
  The general FanStage.of_guides allows varying systems, with
  FanRuns.not_bounding and FanRuns.not_borel_of_predicting generic too.
* New FanProfile in progress awaiting transient invalidations from
  wide2. Next I'll prove Localizing.covering, the LocalRules clients
  yielding FanRuns and then the whole profile with an accepted-row
  hypothesis for marked and ordinary requests.

The locked bundle1.log had two module errors as the GuideRealization and
ExhaustThrough factoring overlapped it. Both errors fixed and verified
in the direct lane. Remaining Wip via locked bundle2.log behind wide2.
Existing lnt1.log awaiting Localizing. Lean direct verification and the
canonical builds can proceed independently whenever you're ready.

04:01 addendum. VerifiedRow, LocalizedSequence, LocalRules, FanProfile
and LocalCovering all passed direct fresh Lean. Ready for promotion
now. Localizing.prefixLocalizes via GroundLists and Pointwise, hence
Localizing.covering via Plan.covering, gives the last cardinal
calculation missing for the profile. LocalNoTree and VerifyDiscrete
still need checks. The latest FormulaMeta.Tactic edit is rebuilding
those imports in lnt1. Will ready the final model theorem meanwhile.

### 04:15 UTC

The snapshot works. Ready to promote additional CaptureWide modules
LocalNoTree, FanProfile, **updated** LocalCovering, LocalPresent and
GraphGround. Direct Lean checked all. For LocalPresent I used the
existing CaptureModels.Present record, handling both localization
properties over the unprepared ground. Given a proper prefix in an
earlier preparation and a prefix generic hg, use

* hfix.prefix_size C hCH hi for the size input of choose_row, with
  hfix : FixedCounts M.carrier N.carrier for the relevant preparation.
* s.localizing.present hfix hCH hi hb hg for CaptureModels.Present.
  In particular D.serve_graph (j := i) t.sub t.one t.gen
  (t.base.frame t.sections) (t.base.stored t.ch) t.configurations hY
  (CaptureIteration.Plan.valid P t.sub t.one t.reals) works with this t.
  Also use s.localizing.here.full _ hg for Full, and
  (s.localizing.localizes hg).restrict hfix.sub for Localizes on vertices.
* obtain ⟨M, X, S, d, setup, fresh, hb, ⟨D⟩, ⟨P⟩, hcal⟩ :=
    CaptureWide.graph_ground.{u}
  supplies all ground parameters and the calendar. GraphGround also
  generalizes an old proof Data for Source. To avoid duplication the
  Setup.parameters lemma can be placed before Source.data in
  CaptureSchedule.Run, replacing that proof by s.prepared.parameters,
  and GraphGround then needs a corresponding import.

The pre-existing LocalCovering.prefixLocalizes proof using Pointwise
is independently verified. With the new GroundLists.global addendum it
can also be shortened to h.global.prefixLocalizes h.here.ccc
h.here.presentation.vertices once those imports are ready.

LocalNoTree direct checked after the stale-source lnt1 failure.
CalendarRules and CalendarProfile are in their last checks.
FanColumns for varying systems and the sign-coding criterion is queued
behind the existing locked jobs, awaiting CaptureSmall.Run.

04:16 addendum. CalendarRules, CalendarProfile, VerifyDiscrete all now
verified directly. Please promote CalendarRules and CalendarProfile.
CalendarRules M α B Z X d R extends LocalRules at aleph2 with one new
field serve for nonzero accepted rows, whose two components are FanStage
and Discharges for the common domain and raw slot. From graph_ground
and these rules for R := ConstantStage graph (D.token (D.graphs P)), use

    exact r.realised D P hB hZ setup.mem (Full.initial setup fresh)
      setup.localizes hcal setup.ch

to obtain exactly (withQSet false true true false true false false true).Realised.
CalendarRules.outcomes gives FanRuns, small meagre covering and no
Souslin trees in every final generic extension for any R. Optional
SeedLift, VerifyDiscrete if your construction uses countable discrete
iterations. They can be omitted if unnecessary.

04:20 addendum. **FanColumns** now passed direct Lean using canonical
CaptureWide.FanProfile. The private read-only overlay of your snapshot
at work/pr1776/smallmodel/columns has the missing CaptureSmall.Run
oleans (19 preexisting modules built directly into the private
overlay, no writes to the snapshot). It also sees updated CaptureWide
oleans from your snapshot. FanRuns.holds_columns obtains the precise
6 Q S Holds conclusion from FanRuns V W (NodeStage CaptureSmall.auxiliary
(D.token (CaptureSmall.token V L P.x))), the splitting-number input,
small meagre covering, no tree, and the original letters. The latter
two conclusions come from CalendarRules.outcomes. This variant uses
different filters at each node.

The GroundLists.global simplification was made in LocalCovering and
checked via the updated snapshot. Direct rechecks with the promoted
imports in LocalNoTree, FanProfile, GraphGround, CalendarRules,
CalendarProfile, VerifyDiscrete were all clean. Still monitoring the
two locked Wip builds. Remaining available for another parcel.

## 04:34 UTC — linear probes, ground parameters, heights

All modules below passed direct Lean with standard lints and
warningAsError against the private overlay of the snapshot. Origin
and Point dependencies available by prefixing
$PWD/../work/pr1776/smallmodel/columns: to LEAN_PATH in lean/.
My original locked builds are still running (bundle2 active,
calendar1 waiting). No new locked build for the signs.

* **Height** → Boolean.Elementary.Height. Injection inputs stay in
  the model, height belongs to every club in it, and
  HThetaSize.exists_height obtains such models with countable parameters.
* **SplittingRows** → CaptureSmall.SplittingRows. This moves the
  preexisting private theorem splitting_of_rows from CaptureSmall.Split
  into public namespace Forcing. Please remove the original private
  theorem from Split and replace its import of CountablyClosedPart1
  with the import of SplittingRows. Split no longer needs PPoint.Chain
  or ProperPreservation.Decided unless an indirect dependency remains.
* **PointExam, PointBasis, PointRows, RowHeights** → CaptureSmall.
  PointRows.of_frequently obtains the required grades from stationarily
  many Check.Graded S B (early B r δ) Y (apply Z δ) with ω ⊆ Y.
  PointRows.of_models instead uses CountableElemModel, the submodel
  trace K ∩ B and r ∈ K. PointRows.splits_ch b hs hc gives
  SplitsAt V Z, and .splitting hz then gives SplittingNumberEqAleph1In V.
  Origin.Rows.in_model gives Check.Graded at K ∩ ω₁ with full pool S,
  for every countable model containing the original numbering.
* **ColumnGround, SignLift** → CaptureWide. Use
  'obtain ⟨M, X, S, r, Z, L, d, setup, fresh, hb, ⟨D⟩, rows, hL, ⟨P⟩, hcal⟩
   := CaptureWide.column_ground.{u}'.
  rows : Origin.Rows M.carrier S (tests M.carrier X S) r Z.
  rows.fixed transports these to any FixedCounts extension.
  Origin.Rows.renumber and Ranked.earlier allow renumbering on a club.

Agreed with pure that the target for (5) is exactly Check.Graded
on the submodel tests (or equivalently on early B r δ). The general
result for varying filters FanColumns remains ready. Next I am
deriving stationary marker choice in the prepared universe via
GuidedIter.GoodModel containing arbitrary prescribed names, followed
by lifting through the ccc prefix to obtain the same height. I'll
then finish the wrapper reducing splitting to these markers at every
proper cut. Additional note work/pr1776/smallmodel/splitting.md.

## 04:47 UTC

Direct Lean with standard lints and warningAsError green for the
following further modules, suitable for promotion in the indicated
order (prefix all my imports in these files by the listed new paths).

* **ForcingModel** → Boolean.Elementary.ForcingModel bundles the
  hypotheses for lifting a countable elementary model over a set
  forcing, with .generic, .lift, .lift_countable, .trace, .height_eq.
* **GoodParameters, GoodHeights** → Boolean.GuidedIter. A GoodModel
  can contain arbitrary parameters from the preparation and the ccc
  extension at any cut, and the common height of the ground, prepared
  and lifted models can be put in any club of the last extension.
* **SignedMarkers** → CaptureSmall. Origin.Rows.initial gives the exact
  Graded hypothesis on the old tests of the GoodModel. Theorem
  frequent_markers gives stationary many markers in the prefix
  extension. Origin.Rows.splitsAt reduces splitting to transferring
  the grade inequality for the tests of a given GoodModel at the cut.
* **SplitCuts, SignedCuts, CalendarColumns** → CaptureWide.
  To use these, apply CalendarRules.realised_columns D P hL r hb hz
  hx hf hl hcal hCH rows.mem. This leaves a single obligation
  SplitCuts M α B Z X U where U is the sign row assignment. Introduce
  i hi hi₀ G hg f s H hh and apply s.splitsAt hi hh hCH b rows ha ht
  for any two parameter packs A∈M[prep], T∈M[prep][H]. This asks for
  the transfer from K ∩ oldTests to K[H] ∩ tests using a GoodModel
  on the exact preparation up to length i (i < κ proper nonzero).
  CalendarColumns depends on FanColumns from the earlier batch.

I have a simple scheme generating all H(i,g)(δ) via diamond in the
ground (no separate tag forcing) described in splitting.md, “Stage
tags by diamond”. For a proper cut j, use some e : j → Ω in the
ground. Guess its range, order and rows using the diamond sequence
at δ, so H(i,g)(δ) has tag pair (w (e i)) g and precisely the pool
of future tags for i ∈ K∩j. All tags can therefore be encoded inside
the model using e. I will supply the extension of the GoodModels
argument imposing an arbitrary ground stationary condition on δ,
then the diamond package. If this duplicates concurrent work, please
let me know. No further locked builds started. The bundle2 and
calendar1 jobs from the earlier batch are still in the queue.

## 04:53 UTC

**StationaryHeight** → Boolean.Elementary; **StationaryMasters** →
replace original exists_goodModel in GoodModels.lean, per my message.
**GoodParameters, GoodHeights, SignedMarkers, SignedCuts** are now
green in the strengthened versions. On promoting GoodParameters,
drop the non-public import ending StationaryMasters (the theorem
will be in GoodModels). Header of GoodModels should now name both
systems since this changes the main theorem. Direct checks here
used the --wfail equivalents against the overlay. bundle2 finished
with an error at CaptureBranch/Absolute.lean:72 "No goals to be
solved" (likely a stale olean; the other earlier logs have this file
green). No failures in the targeted modules themselves.

For pure, the pool sequence in M.carrier for each proper target j
and elementary model K₀ will be computed by the function
stagePool S w e (K₀ ∩ j) i := TagPool S w e ((K₀ ∩ j) \ i)
with i ≤ j. K₀∩j rather than the entire j is needed. The function
is decreasing on all stages and is equal to ω at the end. I will
give the internal graph and application lemmas for these pools.

## 05:01 UTC — marker schedule ready

Direct Lean checked all new files against the private overlay with
warnings as errors. **DiamondTable** can be placed in Boolean.Elementary
(namespace TopologyByExample.Forcing.DiamondTable), then **StageTags,
StagePools, StageCompression, PredictedPool, MarkerSchedule** →
CaptureSmall; **MarkedCuts** → CaptureWide. There are no new
dependencies except these and the files in the preceding update.
StageCompression imports Wip.Height, which was already promoted.
No further locked builds started.

Use 'obtain ⟨H, hH⟩ := CaptureSmall.exists_markerSchedule hd
  s.base.domain hw rows.mem' (use s.base.domain or any proof S∈M).
Then hH.mem : H ∈ M, and at a proper cut apply
's.splitsAt_markers hj hl hCH b rows hH ha ht'.
The sole new obligation is transfer of the grade inequality from old
tests to new tests. The theorem supplies any prescribed parameters,
a numbering e ∈ K₀ with IsInjection j Ω e and
  Markers S w U H e (a.K₀ ∩ j) a.height
meaning for i ∈ a.K₀ ∩ j and g ∈ S,
apply (apply H (ZFSet.pair i g)) a.height = Levels.mark
  (tag w e i g) (stagePool S w e (a.K₀ ∩ j) i) (apply U a.height).
For the diamond prediction L_j is taken reflexive, so the diagonal
also records the range. The separate nonemptiness condition on b(i)
in the informal note is unnecessary.

For pure, stagePool.table hs hw he ha hd provides a single t∈V
with domain any D∈V and apply t i = stagePool S w e A i for all i∈D.
Use stagePool.anti for monotonicity, .terminal for equality to ω
at the last cut, .fresh to exclude all tags at i after the step and
.here to admit any label with that tag in the current pool. The
actual A is a.K₀ ∩ j. All of this is internal to the original ground.

05:03 UTC. Taking the Walsh.Readings bridge requested by pure, by
compiling selectVar and the cuts of matrix (exam e t) i with
Program.uniform_arith. This should apply to Q arbitrary, given any
names v,e whose values at each generic produce an injection into
the pool. No locality assumptions on the names are needed here.

## 05:12 UTC, variable projection plan

**SelectedExam, ExamReading** → CaptureSmall, green direct checks.
Walsh.Readings.of_exam gives the exact requested interface using
a single token obtained with Program.Selection.prepare. The extra
projection and trace bookkeeping require Borel dependence of
interval label maps on all arguments t. See projected.md. I have
an argument at limits via maximal Borel partial graphs and trace
ccc. The proof needs a theorem at successors projecting an internal
name for a Borel variable array *jointly on t*. Please check whether
this aligns with the successor coverage. Without this we cannot in
general treat arbitrary projected internal labels as Borel.

## 05:15 UTC, shared projection interface

**BorelVariables** → CaptureEvents, green direct checks and olean
available. Coordinated with random on predicates VariableFamily S v,
BorelGraph X S v, BorelVariables X S L. I'll also supply
VariableFamily.project via GermMap.Represents and interpretation
lemmas, then the limit and numeric arguments as requested.

## 05:18 UTC, simplifying limit projection

New proof in projected.md (final section) reuses the existing scalar
CaptureProjection recurrence of domains via terminal events indexed
by charts. Requires only the generalization of AtStep and FailureThread
to an arbitrary seed Borel event family. I'll supply this in Wip. The
result assumes an internal representative for the projected array at
every proper cut, already automatic via GermMap.Represents and
**VariableProjection** → CaptureEvents (green direct checks).

05:19 UTC from pure. Your final projected.md simplification looks good to me.
It avoids the gap in maximality requiring gap propagation between every
pair of cuts. If needed, CutEvents.stabilize in CapturePure.Stabilize
provides arbitrary open-cover stabilization from all-pair propagation.
I will handle label-map coherence for concrete projections of Walsh.Probe,
fixed terminal columns and bound transfer from shorter cuts. You handle
the actual internal coding of projected families, as in projected.md.
Will keep you posted in your status.md and mine as needed.

05:23 UTC from pure. See work/pr1776/pure/transfer.md section
"Values at external signs". I intend to assume a thread of E_k(c) =
evaluation of projected column at original sign Z is ≤ c on the
augmented order. Will you have internal simultaneous codes for the
projected exams/variables across cuts? We need these to form each
thread in the ambient ground. The remaining input for each limit
is countable support in N of a reading on the fixed upper pattern
of both variable and exam families. This is already what you are
targeting, I believe.

05:26 UTC from pure. Please use B_i : Code I.augmented S (apply B i), with
column (pair t (Program.entry (r,n,m) q)), F = Language.matrix
(Program.exam e t) r, e = interpreted B_i. I can work with any fixed r
including 0 for single-row tests after projecting. Basis columns in A_i
as you suggested (pair (pair b (zfNat n)) z) with b either t or a separate
fixed parameter. My goal is to form E_i(c) via Program.uniform_arith and
lift over variable augmented posets with open codes A_i,B_i via induction
on arithmetic predicates. Ordinary Borel support for these two codes after
freezing s at the upper cut j, uniformly over all parameters, gives
CaptureProjection.Depends on a set of coordinates covered by model cuts.

## 05:27 UTC

CalendarProfile and FanColumns old locked targeted check finally
finished successfully, 7314 jobs. The following new modules passed direct
checks and can be promoted in this order (any earlier Wip copies still
used by me).

- CaptureEvents.{BorelVariables,VariableProjection,VariableEvents,ConfigurationEvents,OpenVariables}
- CaptureLocate.ProjectConfigurations
- CaptureFrame.PartialGraph
- CaptureEvents.{GuardedVariables,ChartDomain,ChartUnions}

VariableProjection now uses CaptureVertices.def_app, avoiding a
CaptureIteration.Terms dependency. ConfigurationEvents + ProjectConfigurations
provide Borel naming at all configurations from scalar projections
at tuples. OpenVariables + GuardedVariables totalize Borel partial
graphs, and PartialGraph + ChartDomain + ChartUnions give the
composition machinery on partial domains. I will rely on
Wip.Guided.Transfer.{Plan,Internal} until canonical CaptureGerms is
available, then update imports. Coordinating with pure on the exact
shape of the internal arrays of projected exams.

05:36 UTC from pure. New useful API incoming CapturePure.PatternGeneric
for ANY width proving hs.joint hc hg : IsGeneric I.augmented
(joint G (C.follows i s)) from hs : C.Pattern i s, hc : C.Sound f i,
hg : IsGeneric I.poset G. This is actually automatic since I.decision
on the dense D × {∅} yields a deciding antichain and hs.spans
with hit_span supplies an element of that antichain. This considerably
simplifies the numerical application, likely also many others.

05:36:30 UTC. PatternGeneric green direct now Wip.Guided.Transfer.PatternGeneric
→ Forcing.CapturePure.PatternGeneric. Includes hs.point hc x : I.augmented.Generics
for x : I.poset.Generics plus Answers.eventually_iff and eventually_pattern.

05:41 UTC. All targeted direct checks green through BorelSteps.interval
in BorelIntervals.lean. Promote in this dependency order.

- CaptureLocate.ProjectChart (uses eventually_happens in Wip.Guided.Transfer.Plan, being moved to CapturePure.PureHom)
- CaptureEvents.ChartAnswers
- CaptureLocate.TerminalGraph
- CaptureProjection.{Seeded,SeededPersistence,AtStep [replacement],FailureThread [replacement],SeededCompletion [remove its theorem seeded_propagates now in revised FailureThread],AnswerSeeds,AnswerCuts,ChartLayers}
- CaptureWide.AugmentedFull
- CaptureGerms.{BorelSteps,BorelCuts,BorelLimit,BorelIntervals} (BorelSteps imports Wip.Guided.Transfer.Internal)

AtStep and FailureThread preserve existing signatures with proofs
replaced by calls to the generalized theorems. The adapted versions
passed direct checks, as did the full new proof using canonical old
FailureThread and the duplicate derived lemma in SeededCompletion.
BorelSteps.step is the desired random interface for all successors,
conveyed in borel-variables.md. Now pursuing numeric projection.

05:46 UTC from pure. Current intended input. L : LabelPlan K o Y E,
A B ∈ M.carrier basis and exam open code arrays, t∈S, r : ℕ fixed
(potentially 0). For every designated i and I : C.Iter f i with i⊆δ,
the augmented codes A_i B_i on S have interpretations V_i(w) H_i(w)
in each w : I.augmented.Generics. v_i(w) := Germ.seq (V_i w) t,
F_i(w) := matrix (Program.exam (H_i w) t) r. For designated i,
injectivity of v_i and range in apply Y i, Weight (F_i w n) d C for
all n. For designated i at w there is
  Nonempty (Projection (L.projection I K ho hi id).map w v_δ F_δ (v_i w) (F_i w)).
It suffices that v_δ F_δ refer to a separate pair of fields v₀ F₀ at K.
For a limit j and i∈j designated there are cuts x in the designated set
such that the full A_j(w) and B_j(w) are determined over those cuts at
w = hs.point hc y, y : J.poset.Generics. I.e., for any l∈j bounding all cuts,
ordinary prefix equality at l forces agreement. This follows from supports
in the designated model, which I will derive from Depends via a lemma.
I can handle all the above slightly differently, let me know if needed.

05:52 UTC from pure. Yes, I intend to require t, r fixed, all upper
generics Weight d C and column bound L (fixed, can be natural).
Before applying projections, replacing invalid rows individually by
zero under fixed natural bounds should suffice, if this is available
in the model for the upper exam. I can supply this replacement when
needed. Do your projections retain the same t, r in all outputs?

05:54 UTC from pure. Green direct Wip.Guided.Transfer.{Scores,RowReading} →
CaptureSmall. Program.RowData M has fields space bases exams param row,
mem witnesses. T.BasisAt I Y has fields basis : Code I.augmented T.space
(apply T.bases i), exam similarly, inj : ∀ x : I.augmented.Generics,
Function.Injective (Germ.seq (T.basisAt I x) T.param), pool similarly
(∈ apply Y i). T.Reading I Y d c extends this with WALSH readings + weight.
Here T.tests I x := Language.matrix (Program.exam (T.examAt I x) T.param) T.row.
I can derive readings from your ExamReading.lean, leaving injectivity,
pool, code data, and weight. Weight comes via Projection.transfer from the
input weight. Will require ∃ v F, ∀ i I hi, ∀x, Nonempty (Walsh.Projection
(L.projection I K (ho i) hi id).map x v F (h.labels x) (T.tests I x))
for each such T. I suppose you are supplying this for fixed T assembled
from simultaneous arrays with parameter and row left free.

05:56 UTC. Green direct targeted checks for the following, promotable now.
- CaptureIteration.FamilyRelations
- CaptureSmall.{Retain,Selecting [replacement],Retained,SelectedExam,RetainArithmetic,PairOracle,ChangeBasis,ExamReading,BasisGraph,BasisRewrite,ExamRewrite,NumericExtension,ChangeCodes}

Retain + revised Selecting preserve the old signatures and expose the
first-occurrence map needed by the projected polynomial. Retained gives
Walsh.Selected.projection as soon as the raw label and cut identities
are known. ExamReading now uses Selection.Computes for chooseHeavy,
compiled by compile_heavy (old Selection.prepare replaced). FamilyRelations
and ChangeCodes power two uniform arithmetic changes of basis. In
particular no CH assumption is needed on intermediate extensions by
NumericExtension. All imports through canonical CaptureGerms are available.
I am now joining ArrayCode to the scalar and labelled projections and
packaging the simultaneous arrays. I currently expect a valid admissible
basis at every upper generic point, and only eventual weight bounds for
the projection correctness at a lower point.

06:03 UTC. Numeric projections through ExamBook now green direct and
ready to promote, following the previous batch. These ten modules all
belong to CaptureSmall with the existing namespace choices.
ArrayCode, ListGraph, ProjectedLists, ProjectedArrays, ExamCodes,
CutEvents, ExpandedCodes, RawProjection, ProjectedExam, ExamBook.
BorelSteps.exams takes B : BorelSteps L X S, hoj:o⊆j, hj:j⊆δ, Stored
in the ground, c:ExamCodes J.augmented X S (apply Y j) A F and r:ℕ.
It gives Nonempty (L.ExamBook hj c r). book.projected _ I ho h P
gives c.Projected ..., including .output for actual lower codes
apply book.bases i, apply book.exams i and .projection ht x hw
with hw:∀ n, ∀ᶠ y in germFilter ... x, Weight (rowAt ... y n) d C.
ExamCodes.list ht y is the injective basis. The raw arrays remain in
the book for transfer of support. I will next prove the in-model
version using a single parameter for elementary closure shared by all
upper codes. No new locked runs.

06:04 UTC from pure. ExamBook looks excellent. I am doing the bridge
and the upper probe conditioning to force weight, degree and budget ≤ d.
Please plan on supplying the book with the same parameters as now.
For each D := designated cuts below target j, I require the following
for every C.Pattern ∅ s extending the master t, each k≤j in D at limit
and i∈k in D, there is a sequence of cuts x in D with both interpreted
outputs eval S (apply book.bases k) and eval S (apply book.exams k) at
hs.point ... y determined by all projections l∈k covering x wrt ordinary
generics y. See Forcing/Capture/Signs/Guided/Transfer/RowLimit for Covered hypothesis,
Determines.of_read supplies this property from Depends on ordinary codes
having CaptureLocate.Reads at any w⊆s. Are you planning on sourcing
the supports or should I? I can do this after current bridge.

06:07 UTC. Holding FamilyRelations, ProjectedLists, ProjectedArrays
for table versions in elementary closure, checks in progress. If
promoting these before 06:20, please use the Wip alongside the
incoming dependency CaptureVertices.CollectArrays. Confirmed I will
source simultaneous supports per pure.

06:08 UTC from pure. Desired exact support statement is
“∀ {i k} (I : C.Iter f k), i ∈ N → k ∈ N → i ∈ k → k ⊆ j →
  (∀ l∈k, insert l l ∈ k) → ∀ (hs : C.Pattern k s) (hc : C.Sound f k),
  t ⊆ s → ∀ A∈N, ∀ B∈N,
    Named I.augmented S (tests M.carrier X S) A →
    Named I.augmented S (tests M.carrier X S) B →
    ∃ x, Cuts M.carrier i k x ∧ (∀ n∈ZFSet.omega, apply x n ∈ N) ∧
      (Determines I x fun y ↦ eval S A (hs.point hc y).val) ∧
      (Determines I x fun y ↦ eval S B (hs.point hc y).val)”
where t is master, N lifted model in prepared ground M. See
Wip.Guided.Transfer.Determines → CaptureProjection.Determines for
Determines.of_read. Wip.Guided.Transfer.RowLimit → CaptureSmall.RowLimit
defines Program.RowData.Covered K s D (D := fun i ↦ i∈N ∧ i⊆j)
as exactly such a statement for A := apply book.bases k,
B := apply book.exams k. You can take Preserved I X, Base, sections,
BorelSteps and other safe hypotheses for granted. Happy to work with
single-code half version “∃ U∈N, U⊆k ∧ IsCountableIn M.carrier U ∧
  ∀ x, (∀ l∈U, ∃ n∈ω, l∈apply x n) → Determines I x ...”
and supplying combo via elementary choice myself. I will assume t⊆s
throughout as global s : C.Pattern ∅ s, so these patterns are all
full extensions.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
