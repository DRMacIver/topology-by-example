# Fibre calculus and positive guides

## 01:41 UTC

Checked by `lake build --wfail` all requested unary, block, symmetric,
and initial-request results. See `work/pr1776/fibres/guide.log` for
`Finite` and `Requests` on canonical `Joint`. Parent promoting the files.
The measure reflection, all-generic profile and homogeneity client also
passed. Last random-real client waits for `CaptureFinal.Models`.

Working on the Borel decision step. The countable-alphabet assumptions
of `Capture.Trace.Positive` need to be relaxed to accept any subset of
the configuration domain as alphabet. `Scheme`, `Accepts`, `Rule` and
`Frame.choose_bounded` already have the necessary generality. I will
use the new joint tests to obtain configuration-measurable positivity,
then apply that choice machinery. I plan to write the next status by
01:59 UTC, or at an earlier handoff.

## 01:56 UTC

**Ready for promotion of the general decision API.** Checked by
`lake build --wfail TopologyByExample.Wip.CaptureLetters.Simultaneous`
in `work/pr1776/fibres/simultaneous.log`. Please promote the following
replacements at a convenient moment to `Forcing/Capture/` with the
corresponding import rewrite from `Wip.CaptureLetters` to `Forcing.Capture`.

* Positive, Combine, Chains, Limit, Recursion, Generated, Limits,
  Tasks, Ultrafilter, Simultaneous.
* Arity and Stored were only staged for local imports, no copy needed.
* **Three old clients need an extra field** `letters := F.naturals` as
  the first field of their `Positive` constructor before `witness`, in
  `Forcing/Capture/Frame/Base/Ordinary.lean` at line 48, `Forcing/Capture/Frame/Base/QTest.lean`
  at 123 and `Forcing/Capture/Signs/Small/Positive.lean` at 139. No other old
  client edits expected. Since this touches many downstream targets
  I will wait for your promotion before running builds which need both
  chart machinery and the generalized API.

The alphabet is an optional last argument defaulting to ω. A single
`Positive.letters` field makes coding and internal recursion work, even
for an uncountable test alphabet. The existing bounded decision,
all-arity decision, chain and dense-task theorems now cover that case.
The new `deciding_chain` theorem works for all alphabets, specializing
to the previous ω-ultrafilter result. A dedicated `TestGuide` for the
test algebra (no decision of non-Borel sets) is checking. Next I am
proving the chart bridges and concrete `PositiveCone` application.
See `work/pr1776/fibres/choices.md` for the argument. Next routine
report about 02:13 UTC.

## 02:08 UTC — requested interface

See [cone-api.md](cone-api.md). One joint word W for all generics,
with a validity premise if needed, suffices. I can turn W into the
corresponding relation. A directly encoded relation f for all generics
matching read_family is also fine.

Also verified with `--wfail`: `Wip.CaptureLetters.TestGuide` for
`Forcing.Capture.TestGuide`, `Wip.CaptureLetters.JointTests` for
`Forcing.CaptureFrame.JointTests`, `Wip.CaptureLetters.ConeTests` for
`Forcing.CaptureCone.Tests`. The last two are independent of alphabet
generalization. The first uses the new `Capture.Ultrafilter`. Build logs
are testGuide.log, jointTests.log, coneTests.log. I have written the
countable-cover discrepancy proof and am queued to check it. Next
routine report by 02:25 UTC.

## 02:23 UTC

The revised pure estimate allows the list to depend on the chosen
pattern, which is essential for the cone construction. Confirmed the
change with pure. The generic random-extension client is already
verified in restart3.log. Parent promoted Arrays, Finite and Samples.
The remaining cone proofs are written through GuideValues and queued
for targeted builds behind the current dependencies. See
[discrepancy.md](discrepancy.md) and [cone-api.md](cone-api.md).

Plan for the successor call, *pending verification*, in CaptureCone.Words.

    theorem words (C : PositiveCone V.carrier X n) (hmv : M ⊆ V.carrier)
        (hc : TraceCCC V.carrier X) (hm : m ∈ ZFSet.omega)
        (hg : C.Guide U) (hl : C.Captures M U) (hw : Budget M c)
        (ha : Alphabet M Y H) (he : Names C.poset X m H E) :
        ∃ L, Slim V.carrier Y c L ∧ ∀ t ∈ tuples V.carrier X m, ∀ D,
          ((L ∩ H) ∖ D).toSet.Finite → ∃ p ∈ U,
            ∀ K, IsGeneric C.poset K → p ∈ K →
              ∀ a ∈ H, a ∉ D → Happens (apply E a) K t →
                ∃ q ∈ U, CaptureEvents.Forces C.poset (apply E a) q t

For the projection, Guide.forces_iff (hm : m ∈ ZFSet.omega) (he :
Code C.poset (tuples V.carrier X m) E) (hr : C.Reading m E R)
(ht : t ∈ tuples V.carrier X m) gives the equivalence of a forcing
condition in U and Large U (R t). Guide.projected hm he hr is the
Borel test directly.

Planning to supply an internal choice theorem for a panel of guides
indexed by ω₁ via CH. Let me know if you prefer to divide accordingly.
Next progress update by 02:40 UTC.

## 02:28 UTC — promotion checkpoint

Verified --wfail in conea.log for Wip.CaptureLetters.{Cells,Matrix,Lists}
replacing Forcing.CaptureLists.{Cells,Matrix,Lists}. Please promote
these three replacements, rewriting the Wip imports, plus insert
`public import TopologyByExample.Forcing.Capture.Frame.Rank.Frame` in
Forcing/Capture/Localize/Lists/Names.lean after importing CaptureLists.Lists.
The old Cells import of that heavy fan module is now needed only by
Names. I have a downstream CaptureBranch.Catches simplification that
can be checked once these three modules are in place. I will also be
able to check ConeWords then.

Also verified ConeGuide → Forcing.CaptureCone.Guide, GuideValues →
Forcing.CaptureCone.GuideValues, and SelectLists → Forcing.Capture.SelectLists.
The last is needed eventually to integrate the discrepancy proof with
the CH enumeration. Other discrepancy modules queued. See
[cone-api.md](cone-api.md) for the CH enumeration plan.

## 02:30 UTC — discrepancy proof checked

All remaining core discrepancy modules now verified --wfail in
conea.log, conec.log, coned.log and conee.log. Please promote
Wip.CaptureLetters.{Sparsify,Profiles,CountableSamples,CountableLists}
to Forcing.Capture under those names alongside the verified SelectLists
replacement. ConeLists → Forcing.CaptureCone.Lists with imports of
Forcing.CaptureCone.Guide, Forcing.Capture.CountableLists and
Forcing.CaptureLists.Lists. Also verified FormulaGuide and FormulaNode,
replacements for Forcing.CaptureFormula.{Guide,Node}, to provide the
same optional alphabet parameter in ListsFor, and limits_of_sub for
filters on measurable alphabets. These two are used by the panel proof.

Please let me know when Cells, Matrix, Lists are promoted, so that
I can rewrite the single import here and check ConeWords. I can also
work around a delay if needed.

## 02:34 UTC — CH choice service

Verified --wfail FormulaPanel and IndexedSelector in panel3.log and
panel2.log after panel1.log verified IndexedSelector individually.
IndexedSelector → Forcing.Internal.IndexedSelector
and FormulaPanel → Forcing.CaptureFormula.Panel (rewrite imports of
FormulaNode and IndexedSelector to Forcing.CaptureFormula.Node and
Forcing.Internal.IndexedSelector). The specification is fully uniform
in S, B, D, I, A, K, Ω and W, where S is the configuration space,
B the tests, D = C.base, I = C.poset.P, A and K the ground widths
and bounds via CaptureFormula.Scales, Ω the indices (normally ω₁),
W the requested function from indices to guides. See cone-api.md.

The consuming module ConePanel supplies C.panel_formula,
C.panel_of, C.exists_panel and the semantic C.Panel M Ω W. Written,
awaiting promotion of SelectLists (duplicate in FormulaNode closure)
and Cells/Matrix/Lists (duplicate in CaptureCone.Array closure) to
enable compilation of the consuming modules. Next report by 02:52.

## 02:38 UTC — panel verified

ConePanel checked --wfail on canonical dependencies in panel4.log.
Ready to promote as Forcing.CaptureCone.Panel with no import changes.
The family has members .guide and .captures, and axioms .covers and
.positive. Constructor C.exists_panel hmv h hs hf hc hl. For forcing
requests C.panel_formula takes those same arguments and a ground
CaptureFormula.Scales proof, returning a witness for CaptureFormula.panel
with its eight parameters specified in the previous section. Decode
by C.panel_of hmv h hs hf hc hl hk hw ho hw', where hw, ho witness
membership of W, Ω and hw' is the CaptureFormula.Panel proof.

## 02:40 UTC — all promised guide applications verified

All three ready for promotion. Wip.CaptureLetters.ConeWords →
Forcing.CaptureCone.Words, no import rewrite, words2.log --wfail.
Wip.CaptureLetters.ConeProjection → Forcing.CaptureCone.Projection,
rewrite import ConePanel to Forcing.CaptureCone.Panel, project2.log
--wfail. Wip.CaptureLetters.BranchCatches → Forcing.CaptureBranch.Catches,
no import rewrite, branch.log --wfail.

The exact signature of C.words is the one given above at 02:23, now
verified. Use `C.words hmv hc hm (hpanel.guide η hη)
(hpanel.captures η hη) hw ha he`. The result is ∃ L, Slim V.carrier Y c L
∧ ∀ t ∈ tuples V.carrier X m, ∀ D, ((L ∩ H) ∖ D).toSet.Finite →
∃ p ∈ apply W η, ∀ K, IsGeneric C.poset K → p ∈ K → ∀ a ∈ H,
a ∉ D → Happens (apply E a) K t → ∃ q ∈ apply W η,
CaptureEvents.Forces C.poset (apply E a) q t.

Additional concrete projection API now checked. Guide.decide_code hc he ht
takes TraceCCC, an arbitrary Code C.poset T E, t ∈ V.carrier, and
supplies ∃ p ∈ U, CaptureEvents.Forces C.poset E p t ∨
CaptureEvents.Refutes C.poset E p t. Guide.project hc hm he, given a
Borel name, is the Test for its pure answer on the m-tuples. For a
panel h, h.positive_projection hr hc hs hf hm he hp takes reals,
TraceCCC, Sections, FreshSections, m ∈ ω, a Borel family of names E,
and hp : ∃ G, ∃ hg : IsGeneric C.poset G, Positive (V.extend _ hg).carrier
X m (CaptureEvents.eval (tuples V.carrier X m) E G). It returns an
index η ∈ Ω such that the pure projection above is positive.

## 02:46 UTC — choosing a panel by name

Added two practical clients of name% and witness%, both directly
checked on available oleans without warnings and queued for --wfail
under build.lock as names.log. ConePanelName → CaptureCone.PanelName
with the ConePanel import redirected, and ConeCarrier → CaptureCone.Carrier.
The former exposes Base.testsName via generated_extension and
PositiveCone.panel_name. The latter registers uniform expressions for
the power, cylinders, Borel sets, and positivity. Its C.carrier_name
supplies the name for C.poset.P from a name for the arity and one for
the base, even if they vary with the prefix generic.

I intend next to supply the reusable indexing theorem for names for
elements of a family of nonempty sets of size ≤ ω₁, under ccc and CH
at the prefix, using countable labels coding names for ordinal indices
and the internal selector. This would yield the condition tags at each
guide, their surjectivity up to forced equality, and their closure under
mixing. Please let me know if you would prefer to handle this yourself
or have delegated the work elsewhere. Next report by 03:04 UTC.

## 02:58 UTC — cone size and signed guides

Wip.CaptureLetters.ConeSize → Forcing.CaptureCone.Size no import changes,
--wfail conesize.log. This gives `C.size hCH`, `C.size_reals hCH`, and
`hguide.size_reals hCH` with no hypotheses other than internal CH.
`CaptureTraces.borel_size hx hn hCH` is the estimate on the whole power.
ConePanelName and ConeCarrier likewise passed --wfail in names.log.
No work on the universal names catalog, per your request.

New proof proposal `work/pr1776/fibres/signs.md` reduces signed cone
finite intersections to the existing ordinary countable alphabet
sufficiency theorem `ordinary_arrays`. Enumerate **all** rational
profiles independently of t, with prior = positive fibre of a joint
test. Use the existing ℓ¹ bound to trim to finite rational coefficients
at fixed tolerance, never increasing any absolute value. Thus neither
choosing a vertex nor selecting a measurable sequence of positive
profiles is necessary. Candidate variable indices come from countable
name supports. Project through a guide using the existing generic
Walsh kernel. The proof note distinguishes these parts from full
induction through limits, which is still needed.

Planning to formalize the rational approximation and positive fibre
reduction and a compact station extraction from the signed stamps.
These depend on previously unchecked CaptureSmall dependencies
(~160 modules for StationTransfer + RuleStamp). I'll target them on
one thread independently of other directed work. Please let me know
if you're checking the same targets or prefer a different priority.
Next report by 03:15 UTC.

## 03:13 UTC — signed positive fibre reduction verified

Ready! Full theorem `PositiveCone.sign_test` takes a family of numerical
position and field readings on pairs (t,z), a measurable prior, common
degree/weight bound d, tolerance r and bit vector b. Under Sections,
FreshSections, TraceCCC and CH it gives **one exam e in the configuration
tests**. For every t, every cone guide with the earlier constraints,
and any sign set passing `Program.Grade e t v Z`, a positive piece
satisfies the prior, prescribed bits and residual tolerances. The actual
finite sample reduction uses `CaptureSmall.positive_arrays`, applicable
to arbitrary alphabets satisfying Positive + CountableCover. No
predicate over arbitrary external sequences is needed. See
`work/pr1776/fibres/signs.md`. Target --wfail logs codes2, sample3, sample5,
positive2 and conesigns3 all successful.

Modules in Wip.CaptureLetters, canonical destinations:

* `CodeList RationalSeries SignSample SampleCover SampleArithmetic SampleTests PositiveArrays`
  → `Forcing.CaptureSmall` under the same short names, replacing all
  Wip imports by the corresponding Forcing.CaptureSmall imports.
* `ConeSigns` → `Forcing.CaptureCone.Signs`, importing
  `Forcing.CaptureSmall.PositiveArrays`, `Boolean.SetOrder`, plus the current public
  imports of Lists and Grading.
* **Forcing API generalization** `OrderPoints` only needs a small
  refactor within `Forcing.Boolean.SetOrder`. Replace its `def filter`
  through the end of `eventually_mem_iff` with the contents of
  Wip.CaptureLetters.OrderPoints from the doc comment before `def points`
  through `points_mem_iff`. Keep existing `variable (h : P.SetOrder)`,
  so replace the combined declaration in OrderPoints with
  `section` then `variable (hg : IsFilter P G)`, closing the section
  after `points_mem_iff`. Restore existing generic API as
  `abbrev filter (h : P.SetOrder) (hg : IsGeneric P G) := h.points hg.toIsFilter`.
  Restore `variable (hg : IsGeneric P G)`, `eventually_iff`,
  `eventually_mem`, and let `eventually_mem_iff` follow immediately by
  `h.points_mem_iff hg.toIsFilter hp`. NeBot instance generalizes to
  arbitrary order filters because every condition is nonempty. If you'd
  prefer I check a Wip copy with generic calls I can do so, but I can't
  edit the public file directly. If a freeze rules out edits to SetOrder,
  leave OrderPoints and ConeSigns in Wip until convenient. Earlier
  modules do not need this change.

SignedStation extraction is drafted, waiting on --wfail dependencies in
signprep.log. Next I intend the general cone analogue of Station.Chart
for numerical fields. A key input will be the arithmetic projection of
a field on parameters and cone letters to a field on parameters,
including a code for the residue, using the guide limits and reading all
rational cuts. Next report by 03:30 UTC.

### 03:28 UTC — signed stations and arithmetic projection

Ready under `Wip.CaptureLetters` for promotion to `Forcing.CaptureSmall`
with the same short names:

* `SignedStation` extracts the common data of the stamped graph by
  `Rule.Signed.stations`, the single-fan instance of Family by
  `Rule.Signed.fan_family`, and the local station and good row by
  `Rule.Stations.station` and `.good`. This closes step 1 of the old
  sign roadmap. Checked --wfail (station3.log).
* `AlphabetLimits` introduces `Language.Decides` and proves closure under
  arithmetic decisions and limits for arbitrary configuration letters.
  `JointField` imports it and proves that projections are genuine
  coefficient limits and that all residuals together have a single
  measurable code. Both checked --wfail (letters2.log, joint2.log).
* `ConeDecisions` → `Forcing.CaptureCone.Decisions` supplies the
  `Guide.measurable`, `Guide.decisions` instances for arbitrary cones.
  Checked --wfail with Wip.ConeSigns, then switched to the canonical
  `CaptureCone.Signs` and rechecked directly (coned1.log, coned2.log).

The next group uses a simplification explained in signs.md, reusing
the labelled-variable apparatus for an alphabet S. Direct checks are
currently clean (during the central rebuild, using an isolated olean
cache under work) for `JointTables`, `NaturalTables`, `JointPositions`,
`JointChart`. `JointMaps` in progress, followed by the single-station
transport. Please **hold** this second group for the next --wfail run.
After that I propose replacing `CaptureSmall.Relations` with
`NaturalTables`, removing `equal_test` and `principal_test` from
`LettersFilter` and renaming their wrappers in `NaturalTables` by
dropping `natural_`. This will leave one general proof of comparison
tables on either alphabet. `Compare` imports Relations transitively.
If the resulting rebuild is inconvenient only the first group (above)
is needed immediately. Next report by 03:47 UTC.

### 03:45 UTC — direct checks for cone station transport and finite requests

The direct, warning-free Lean checks now cover all modules below.
Locked --wfail batch `jointw1.log` (NaturalTables, ConeMotive) is
queued behind two prior requests. I will check the other targets after
the next closure lemma. If the central rebuild is blocked by this
queue I can use the Wip lock for later batches whose dependencies are
already rebuilt.

* `JointTables` and `NaturalTables` as above. `NaturalTables` is the
  proposed replacement for `CaptureSmall.Relations`. Dropping
  `natural_` in the two indicated declarations is only needed if you
  remove the corresponding original proofs from `LettersFilter`.
* `JointPositions JointChart JointMaps JointTransfer` → `CaptureSmall`.
  `JointStation.chart` constructs the inherited probe basis.
  `JointStation.Chart.transfer` preserves column bounds, weight and
  degree. `.evaluates` proves evaluation commutes under the two row
  commitments `JointStation.Good`. These concern only array codes
  available at the prescribed rank. Each moving variable comes with
  an earlier *countable* list of possible values, as witnessed by
  the input basis.
* `ConeStation` → `CaptureCone.Station`. Every cone guide supplies the
  station with prescribed rankings, vertices, tag and least measurable
  transversals. This statement does not assert the sign commitments.
* `JointMotive` → `CaptureSmall`, `ConeMotive` → `CaptureCone.Motive`.
  The finite positive-intersection theorem now applies directly to
  variables and fields on different bases, with arbitrary positions
  on the indicated countable supports.
* `JointCheck` → `CaptureSmall`, `ConeFilters` → `CaptureCone.Filters`,
  `ConePreserves` → `CaptureCone.Preserves`. These are the first-order
  codings of the finite sign tasks and the ordinal closure property.
  In particular, `PositiveCone.guiding_iff` provides an exact internal
  predicate for `C.Guide U`.
* `Predicates` → `Capture.Predicates`. This is a generalization of
  `Check.basic_def` to any alphabet. Replace the proof of
  `CaptureSmall.Screening/Check.basic_def` by
  `obtain ⟨_, hi⟩ := hr.internal; exact hi.definable omega_mem hd`
  with an import of `Capture.Predicates` if convenient.

I am now proving the club version of the positive-intersection
property. The remaining construction is to combine this club with
the internal chain of decisions to obtain signed guides. I will
investigate a general chain construction along the lines of
`Capture.Trace.recursion`. Next report by 04:04 UTC.

### 04:02 UTC — recorded chain construction on arbitrary alphabets

`jointw1.log` exited cleanly (5056 jobs). This verified NaturalTables,
AlphabetLimits, JointPositions, JointField, JointMotive, ConeMotive.
I subsequently extracted the raw comparison tests `compare_rows` and
`constant_rows` in JointTables for reuse on early parameters. This
is directly checked. It will also be rebuilt as part of the pending
`jointw2.log` (ConeClosure, ConeStation, SignedStation). Please pick
up the updated JointTables at that point. Import paths as above.

Further warning-free direct checks now cover the following.

* ConeTemplates and ConeClosure → CaptureCone.Templates, CaptureCone.Closure.
  `CaptureSmall.JointCheck.closure` gives a club of stages enjoying
  the finite positive-intersection property for earlier templates.
* ChainStates, ChainSchedule, ChainGuide → CaptureGuides, ChainEarly →
  CaptureSmall. These are queued for --wfail in `chainw1.log`. A new
  general `Capture.Trace.Chain.run` upgrades the measurable guide
  construction to keep its earlier states. This permits a definable
  extra request at every ordinal, depending on the current state.
  The result has all required discrepancy lists, and at club many
  stages the state consists of earlier tests and settles every
  earlier test. It reuses `CaptureGuides.schedule` unchanged.
  During promotion please move `Chain.toTestGuide` to just before
  `end Chain` in Capture.TestGuide and replace the duplicated part of
  `testGuide` (after the obtain) by
  `refine ⟨_, h.toTestGuide F hs hP hc hd hi', ?_⟩`
  followed by the final bullet beginning `intro j hj hdense`.
  For `he.mpr` in that bullet use
  `(h.large_selections F.alg hP.letters).mpr`. This will leave one
  construction of the guide of a deciding chain.
* JointPull, JointNumerical, JointOps → CaptureSmall. These supply
  the second club needed by the signed guide, including a choice of
  earlier codes for numerical tests indexed by an arbitrary letter
  and for pulling back array graphs and fields via an expression.

I am next handling the comparison of a provisional guide with the
final one via agreement on these earlier codes. I will continue
working directly against Wip until the listed groups are promoted.
Next report by 04:21 UTC.

### 04:19 UTC — packing the extra requests, agreement and row transfer

The waiting times for the lock are substantial (31 min so far for
`jointw2.log`, now first in line behind Guided.Wide.Ground). Direct
checks are clear on the following modules. I will report the targeted
--wfail results as soon as they are available. The direct checks now
use the independent snapshot via the symlink under fibres/oleans.

* Pack → Capture.Pack, ChainLimit → **replacement** for Capture.Limit.
  `Stored.pack` packs any internal countable family of binary tests
  into one test with the same rows, allowing tautologies. The proof
  of Chain.limit is now 10 lines using that result. Both checked.
  This promotion will trigger a broad rebuild. It is safe to promote
  Pack alone pending that rebuild, and leave ChainLimit until later.
* JointAgreement, JointDemand, JointAction, JointGroups and JointAssembly
  → CaptureSmall. JointCheck.action_def gives the actual definable
  supplemental task for Chain.run. JointCheck.Rows.assemble makes a
  test simultaneously refining all earlier schemes and satisfying the
  sign requirements, with rowwise hypotheses for positivity. These and
  JointOps, JointNumerical and JointPull are in the queued jointw3
  batch alongside Pack and ChainLimit.
* JointAnswers, JointTracked, JointFeasible, JointVariable → CaptureSmall.
  JointStation.good obtains both row laws from one admitted answer.
  The latter three give the closure of finite consequences under one
  additional prior, sign and numerical bound. I am now recording each
  such finite consequence as an earlier template and applying the
  positivity result, following the detailed proof in signs.md.

I have told pure about the one-step transport and made my checked
oleans available. I will report again by 04:38 UTC.

## 04:37 UTC

Signed positive cone guides and CH-indexed signed panels, including
a simultaneous name via witness%, now check. Wip/CaptureLetters is
ready for the following promotion. The proofs in jointseries1 were
rechecked with the snapshot after switching imports to the promoted
modules, using -DwarningAsError=true. The initial cone, station,
alphabet and ChainEarly lake checks passed in jointw2.log (5576 jobs)
and chainw1.log (3324 jobs). jointw3.log is still queued and includes
a Wip dependency on the old ChainGuide through ChainEarly. The
published names and imports of the modules below still expect
ChainEarly and Pack in Wip until you promote those.

* Move JointNumerical JointPull JointOps JointAgreement JointDemand
  JointAction JointGroups JointAssembly JointAnswers JointTracked
  JointFeasible JointVariable JointRows JointRecord to CaptureSmall.
* ConeFeasible ConeScheme ConeAnswers → CaptureCone dropping Cone.
  Feasible.positive, JointStation.scheme and JointCheck.at_rows give
  positivity, the actual sign step and its club of successful stages.
* JointStamp → CaptureSmall. ConeStamp ConeSigned → CaptureCone.
  C.signed_for completes any positive scheme with an internal signed
  guide. Guide.signedStation extracts from the recorded tuple a station
  with the actual tables and rankings. SignedStation.good gives a club
  where the station with the tag for the row has both sign laws.
* SelectFor is a drop-in for Internal.IndexedSelector, renaming
  select_plain to select. In CaptureFormula.Panel replace exists_panel
  by both theorems from PanelWith, add the P variable, and rename
  exists_plain_panel to exists_panel. These give a general picker
  supporting a different constraint at each index.
* ConeSignedPanel → CaptureCone.SignedPanel, SignedPanelName →
  CaptureCone.SignedPanelName. Verified in signedseries1.log (first
  module) and spn2.log. PositiveCone.signed_panel_name accepts the
  same data as panel_name plus hcc, the vertex labelling w, numerical
  token q and family of schedules J (all three P.Name) and returns
  W : P.Name s.t. ∀ G hg, (C G hg).SignedFamily U N S (w.eval hg)
  (q.eval hg) (J.eval hg) (W.eval hg). This extends the ordinary Panel
  with the sign assertions. A different schedule apply J η at each
  index is essential because labels can depend on the guide index.

I am adding the matching witnesses% operation for certificate names
of all the stations at once. I will report by 04:55 UTC. Feel free
to promote any of the above, informing me of path changes. I have
not touched canonical files. No integration blocker discovered.

## 04:46 UTC — signed branch and cone ready

BranchChoice BranchSigned WideSignedCone passed the direct Lean checks
with all project flags, linter.mathlibStandardSet and warningAsError
(signedtrees2.log and wsc2.log). These are the requested signatures,
with no restriction on the structure of J. Use J η = H (i,w η) as
planned. IndexedEval and SignedStationName already promoted, checked in
ieval1.log, stn1.log and cl9d.log.

* In CaptureBranch.ChoosePanel replace the old exists_panel with both
  theorems of Wip/CaptureLetters/BranchChoice.lean and include its P
  binder. Rename exists_plain_panel to exists_panel. Keep the existing
  imports and private helpers. My Wip uses import all just to check
  these two theorems with the existing private helpers in scope.
* BranchSigned → CaptureBranch.Signed with import of
  CaptureBranch.Presented in place of Wip...BranchChoice.
  Formula.SignedPresents V N Ω π S B C K w q J W, Formula.signedPresents N,
  Formula.SignedPresents.presents, Formula.SignedPresents.read,
  Formula.SignedEntry.read and Formula.SignedEntry.stations.
  Existence via H.exists_signed_presentation hv hs hb hf.sections
  hf.ccc hc hl hw hi hn hq hj, with H : Tall, hv : M ⊆ V,
  hs : Scales M C K, hb : Base V X S, hf : Full V X, hc : CHIn V,
  hl : Localizes M V X, hw : w ∈ V, hi : IsInjection (aleph1In V) X w,
  hn : N.Correct q, hq : q ∈ V, hj : J ∈ V.
* WideSignedCone → CaptureWide.SignedCone, no import rewrites.
  SignedConeTest V N X S B C K F w q J W, uniform_signedConeTest N,
  SignedConeTest.coneTest, SignedConeTest.read,
  signedConeTest_exists hv hb hf hc hl hs H.sets hw hi hn hq hj D h.
  Uniform composition via uform_auto works with both lemmas as extras.

I can proceed with any specialized application. Continuing to examine
how to streamline the sign transfer step. Next report by 05:03 UTC.

## 05:01 UTC — verified cone-local label calculations

The informal proof is in successor.md. Snapshot checks (mathlib standard, warnings
fatal) succeeded on these Wip/CaptureLetters modules. Suggested canonical names below.
My later modules will continue importing Wip until notified.

- ReadingArray → CaptureSmall.ReadingArray, providing Capture.Trace.Stored.binary_union
  and CaptureEvents.reading_array (internal countable partial labellings).
- ElementReading → CaptureCone.ElementReading, importing CaptureSmall.ReadingArray.
  C.read_element reads any graph-valued name in an old alphabet, without assuming
  the alphabet is itself a test. Code.deciding thins a code to countably many rows.
- ElementReads → CaptureCone.ElementReads, importing CaptureCone.ElementReading.
  Uniform witness predicate `ElementReads Q.P S B T E f` for a reading array.
- GuideTruth → fold the body after 'variable' into CaptureCone.GuideValues before
  forces_iff, with an extra public import Boolean.TruthFilter. Replace the proof
  of forces_iff with
      have hv := trans (tuples_mem _ C.ground _ (trans omega_mem hm)) ht
      exact (h.answers_event he hv (fun _ ↦ Iff.rfl)).trans
        (h.answers_test (hr.joint.fibre C.ground hm C.arity ht) (fun x ↦ hr.reads _ ht _ x.property))
  Avoid variable conflict either by inserting a new section for GuideTruth with
  explicit M,C and {R : ZFSet → Prop} or by naming its R something else.
- PureLabels → CaptureCone.PureLabels, importing CaptureCone.GuideValues instead
  of Wip.GuideTruth. Theorem PureLabel.eq_iff is the main local transfer.
- LabelFormula → CaptureCone.LabelFormula importing ElementReads, PureLabels,
  Stamp. Internal predicate `Labelled V Q.P S B T σ w k E y` calculated using
  the station certificate σ, numbering w and new tag k. SignedStation.labelled and
  .pureLabel prove existence and correctness. The cone stage needs a name for
  Q.P, the old configuration base, names for w and the σ at each index, a
  GuideLink and a tag k ∈ S. The alphabet T ⊆ S of the upper iteration has no
  variables with tag k, while the lower one contains T and these fresh variables.

Next, obtain common slicing supports on the augmented orders and prove the
successor GermMap. Preliminary plan in successor.md. Reports by ~05:20 UTC.

## 05:17 UTC — successor parts and interface for fan and tree

Verified via direct snapshot checks with --wfail-equivalent flags. Suggested promotions
in relative topological order. Imports under Wip/CaptureLetters map accordingly.

* SeparateName → Boolean.SeparateName (sepname4.log). General Name.separate takes
  a set name, a parameter environment and any uniform predicate, returning the
  name of the subset computed in the extension. Uniform.specialize and
  Term.separate provide the underlying syntax.
* LabelTableName → CaptureIteration.LabelTableName (labtabname2.log).
  labelTable_name uses the above with Φ a Uniform on variables k, F, y, ...params.
  Give it the names of the guide index set, Q.P, T, T', and Name.env [ ... ].
* ConeLaw → CaptureCone.LabelLaw (conelaw1.log). a.labelLaw for a : SignedStation
  specializes to the actual stagePool tags using stagePool.anti, .here and .fresh.
* BorelLabels → CaptureIteration.BorelLabels (borlab1.log), importing
  Wip.SmallModel.BorelVariables until promoted. Please provide this predicate in
  addition to LabelLaw when working on fan and tree. It only uses an arbitrary
  parameterized family v of element names with all graphs stored in the prefix.
* PatternElements → CapturePure.PatternElements (labtabname2.log).
* GuideProjection → CapturePure.GuideProjection (guideproj2.log). B.point_pure
  computes any projected event directly via a single condition in the guide,
  applied to the full variable family interpreted at an assignment.
* AssignedVariable → CapturePure.AssignedVariable (assigned3.log), read_slice
  converts assigned variables to names in Q, Reads.point_equal is the bridge
  from pureHom to comparisons required by LabelLaw. Actual pureHom has a further
  argument (sub_succ _).

Next, the generic successor and specialization to the ColumnGuides cone constructor.
I plan a single witness R of station certificates obtained by internal collection
over η, giving a uniform relation as a function of these data for use with
labelTable_name. More by 05:35 UTC.

## 05:34 UTC — successor and cone table

Verified snapshot direct checks. Promote NameGermMap → CaptureEvents.NameGermMap
(namegerm2.log), JointNames → CapturePatterns.JointNames (jointnames2.log),
LabelSelection, ProjectedLabels, ChooseLabels, SuccessorGerms → CapturePure
(labsel3, projlabs2, choose5, succg1.log). Wip.CaptureLetters imports map to
CapturePure except JointNames and NameGermMap. GuideLink.germMap B Z ha hc ht ht'
h produces ∃ K, (∃ D ∈ M.carrier, K.Represents D) ∧ B.Selects Z K. Here
h : GuideLink.Labels I W Z T T' states every prefix generic gets some Q,
GuideCover Q C.indices (W.eval hg), and LabelLaw for every k ∈ C.indices.
Selects.label_at relates (K.label a).eval ⟨joint G H,hx⟩ directly to any
local graph representing the reading of a on Q via B.Reads.

Promote ConeRows and ConeColumns → CaptureWide (conerows2, conecol2.log).
ConeRows V N X S B Ω w q H i W A R and ConeEntry V A S B T R w e i η F y,
with uniform_coneRows N and uniform_coneEntry on consecutive indices.
A is the poset domain, W the guides, R a certificate table indexed by η.
c.coneRows h hi D p a constructs the certificate from ColumnGuides.cone.
c.coneColumn h hw ha hr a decodes it as ∃ n, ∃ D, A = D.poset.P ∧
ConeColumn c D i W R. The latter has .cover with aleph1In M and .labelLaw
taking the actual stage pools. Sign transfer and Borel follow separately.

Next I am working on Selects.borelVariables, with the local BorelLabels
hypothesis on the same Q's as the local LabelLaw. To avoid duplication I
will use smallmodel's OpenVariables and ConfigurationEvents (Wip paths,
also Wip.BorelLabels for compatibility till those are promoted).
Next report by 05:50 UTC.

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

05:41 UTC from pure. Current exact desired one-step statement:
a : Segment I.prev I s in Wip.Guided.Transfer.Segment
center x : I.prev.poset.Generics, y := a.point x = hs.point (hc.cut ...) x.
v : I.augmented.Generics → ℕ ↪ ZFSet, F : I.augmented.Generics → ℕ → Series ℕ.
A : GermMap (a.answers.pureHom (sub_succ _)) W W'. A = L.one I ...
h : Walsh.Projection A y v F u G.
For all c n and fixed z := fun z ↦ decide (z ∈ Z), desired conclusion
  (∀ᶠ w in a.filter x, Walsh.value (F w n) (z ∘ v w) ≤ c) →
    Walsh.value (G n) (z ∘ u) ≤ c
where a.filter x defeq germFilter (a.answers.pureHom (sub_succ _)) y.
Your B.tendsto_assigned seems exactly right. The array pair (v,F)
over the augmented order comes from two open events A_i, B_i jointly
on S, where for t ∈ S and row r, v w = Germ.seq (CaptureEvents.eval S A_i w.val) t
and F w = Language.matrix (Program.exam (CaptureEvents.eval S B_i w.val) t) r.
Other hypotheses (early etc.) to be supplied separately, common boundedness
degree and cost for all F w n given for free as well as budget.

## 05:49 UTC — successor Borel, projection bridge and cone readings

Verified direct checks against the latest snapshot including PatternGeneric.
Promote in order. All Wip.CaptureLetters imports map according to this list.

* NamedPatterns → CapturePure.NamedPatterns (namedpt4.log). General
  Sound.read_named on both widths over any old basis. To avoid repetition,
  replace the entire proof of CaptureWords.Hypotheses.Sound.read_supported by
      exact h.read_named (cylinders_basis hx (trans omega_mem hm)) he hs
  and add a public import CapturePure.NamedPatterns if desired.
* GuidePoint, AssignedFamilies, BorelSuccessor, PatternLabels → CapturePure
  (configread5.log). B.assignedPoint hg hQ hc hs, B.tendsto_assigned hg hQ hc
  hs ha hk hsk D, B.read_named and B.read_variables. Selects.borelVariables
  gives the exact Borel successor law assuming LabelLaw and BorelLabels for
  each k at the same Q. CapturePatterns.left_sub (in BorelSuccessor) can move to
  CapturePatterns.JointNames, replacing the 5-line hv proof in ProjectedLabels
  with 'have hv := left_sub hg hh hx'.
* GuidedProjection → CaptureSmall.GuidedProjection (guidedproj1.log).
  AssignedProjection → CapturePure.AssignedProjection (configread5.log).
  See below for details.
* ConfigurationReading → CaptureCone.ConfigurationReading (configread5.log).
  C.read_config gives one g ∈ tests M.carrier X S representing every parameter
  of a single configuration event in every cone generic. Main ingredient for
  both labels and scores.

Next, complete cone BorelLabels and transfer scores through joint readings.

05:53 UTC. Proposed abstract sign transfer at a guide D : Q.ConeBasis (apply W η).toSet
and h : GuidedProjection D.filter T T' Z η v F u G as in GuidedProjection.lean.
Let A,E be open Codes Q S, Named over tests, with each generic yielding
an upper basis and exam on all of S. For t∈S, r n:ℕ, c:ℝ and sign row z,
(v : Q.Generics → ℕ ↪ ZFSet) (F : Q.Generics → ℕ → Series ℕ)
(hv : ∀x, ⇑(v x) = Germ.seq (CaptureEvents.eval S A x.val) t)
(hF : ∀x, F x = Language.matrix (Program.exam (CaptureEvents.eval S E x.val) t) r)
(h : GuidedProjection D.filter T T' Z η v F u G)
(upper : ∀ᶠ x in D.filter, Walsh.value (F x n) (z ∘ v x) ≤ c)
: Walsh.value (G n) (z ∘ u) ≤ c
with early, cost, degree, budget hypotheses supplied separately.
The global reduction to this statement uses B.read_named, p.guidedProjection
and (B.tendsto_assigned ...).eventually upper. I'm doing the cone case of this.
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

## 06:05 UTC — BorelLabels and arithmetic transfer

Verified by warning-fatal snapshot checks. Promotion order:

* ConfigValues (confvals4.log), ConfigArray (confarray1.log), ConeBorelLabels
  (cbl1.log) → CaptureCone. ConeColumnBorel (ccb1.log) → CaptureWide,
  statements can be merged into ConeColumns if desired. Gives
  ConeColumn.borelLabels with exactly labelLaw's inputs. The general
  ElementName.countable_range in ConfigValues belongs near Code.deciding.
* ConfigurationQuantifiers (configquant2.log), OracleTransfer (ortransfer3.log),
  ExamReading (er5.log) → CaptureCone. Arithmetic truth commutes with
  generic eventuality for an arbitrary jointly visible family of oracles
  whose lookups are individually correct. Applies to read_exam ht x,
  transferring any arithmetic statement over a ground exam reading.

The cone sign proof is outlined in successor.md. The early tests needed
by the proof come from the upper ExamCodes uniformly over t, r, n.
In particular, W := naturals ∪ all possible upper variables (across all
parameters) is a Borel test contained in the upper pool T. I will
require W ⊆ Y of Good; Y ⊇ T suffices. The next steps implement finite
numerical approximation, then the fixed basis for old variables and
reindexing on generic fibres. Using smallmodel's ArrayCode.names yields
the joint family of variables needed for this basis directly.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
