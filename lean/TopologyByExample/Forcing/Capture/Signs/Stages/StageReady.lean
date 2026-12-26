/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.AlgebraModel
public import TopologyByExample.Forcing.Capture.Signs.Stages.StepNames
public import TopologyByExample.Forcing.Capture.Signs.Stages.SuccessorForcing
public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnTask
public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnLift
public import TopologyByExample.Forcing.Boolean.GuidedIter.GoodHeights

/-!
# Good models containing the signed iteration

A good model that contains a cut of the signed iteration, its label book and the ground
parameters also contains every earlier stage belonging to it. If the signs at the height
of the model pass at the stage `i`, then the generic submodel at that stage satisfies all
the hypotheses of the step at `i`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CapturePatterns
open CaptureIteration.Plan GuidedIter CaptureStart

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i j f e T θ : ZFSet.{u}} {c : ColumnSetup M}

/-- A good model containing the signed iteration up to `j`, its label book and the ground
parameters, at whose height the schedule is correct. -/
structure BookModel (hj : j ∈ aleph2In M.carrier)
    {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
    (L : LabelBook c e s.iter T)
    (a : GoodModel M (trans aleph2In_mem hj) hg θ) : Prop where
  /-- The iteration belongs to the model. -/
  forcing : ForcingModel s.iter.poset θ a.K
  /-- The vertices belong to the model. -/
  vertices : c.X ∈ a.K
  /-- The configurations belong to the model. -/
  space : c.S ∈ a.K
  /-- The numbering of the vertices belongs to the model. -/
  number : c.spec.w ∈ a.K
  /-- The code of the device belongs to the model. -/
  device : c.spec.q ∈ a.K
  /-- The schedule of markers belongs to the model. -/
  schedule : c.spec.H ∈ a.K
  /-- The numbering of the stems belongs to the model. -/
  stems : c.m ∈ a.K
  /-- The generators of the test algebra belong to the model. -/
  seeds : seeds M.carrier c.X c.S ∈ a.K
  /-- The table of primitive recursive functions belongs to the model. -/
  primitives : PartitionTight.primSet ∈ a.K
  /-- The numbering of the stages belongs to the ground model. -/
  ground : e ∈ M.carrier
  /-- Different stages have different numbers. -/
  inj : IsInjection j (aleph1In M.carrier) e
  /-- The numbering of the stages belongs to the model. -/
  stages : e ∈ a.K₀
  /-- The cut belongs to the model. -/
  cut : j ∈ a.K₀
  /-- The iteration book belongs to the model. -/
  book : f ∈ a.K
  /-- The table of names belongs to the model. -/
  table : T ∈ a.K
  /-- The sequence of alphabets belongs to the model. -/
  alphabets : L.Y ∈ a.K
  /-- The table of projected exams belongs to the model. -/
  exams : L.books ∈ a.K
  /-- The schedule is correct at every stage in the model. -/
  markers : Markers c.S c.spec.w c.signs c.spec.H e (a.K₀ ∩ j) a.height

namespace BookModel

variable {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
  {s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f}
  {L : LabelBook c e s.iter T} {a : GoodModel M (trans aleph2In_mem hj) hg θ}
  (b : BookModel hj s L a)

/-- The ground part of a good model is contained in it. -/
theorem _root_.TopologyByExample.Forcing.GuidedIter.GoodModel.ground_sub {D x : ZFSet.{u}}
    {hD : D ∈ M.carrier} {hg : IsGeneric (prep hD true) G} (a : GoodModel M hD hg θ)
    (hx : x ∈ a.K₀) : x ∈ a.K := ((a.inter_ground x).mpr hx).1

/-- The entries of conditions form a set in the model. -/
theorem _root_.TopologyByExample.Forcing.GuidedIter.GoodModel.entries_mem {D : ZFSet.{u}}
    {hD : D ∈ M.carrier} {hg : IsGeneric (prep hD true) G} (a : GoodModel M hD hg θ) :
    entries (M.extend _ hg).carrier true ∈ a.K :=
  a.hK.toElemModel.prod_mem a.hK.first a.hK.first

include b

/-- Every earlier stage of the iteration belongs to the model. -/
theorem stage (hi : i ∈ a.K₀) (hij : i ⊆ j)
    (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i) : ForcingModel I.poset θ a.K := by
  have h := b.forcing
  have hiK := a.ground_sub hi
  have hE := a.entries_mem
  have hsub : I.poset.P ⊆ s.iter.poset.P := fun p hp ↦
    s.iter.mem_iff.mpr ((I.mem_iff.mp hp).mono hij)
  have hP : I.poset.P ∈ a.K := by
    have he : I.poset.P = ZFSet.sep (fun p ↦ ∀ z ∈ p, ∃ k ∈ i,
        ∃ t ∈ entries (M.extend _ hg).carrier true, z = ZFSet.pair k t) s.iter.poset.P := by
      ext p
      rw [ZFSet.mem_sep]
      refine ⟨fun hp ↦ ⟨hsub hp, fun z hz ↦ ?_⟩, fun ⟨hp, h⟩ ↦ I.mem_iff.mpr ?_⟩
      · have hv := I.mem_iff.mp hp
        obtain ⟨k, -, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hv.sub hz)
        exact ⟨k, hv.bound (mem_dom.mpr ⟨t, hz⟩), t, ht, rfl⟩
      have hv := s.iter.mem_iff.mp hp
      refine ⟨hv.mem, hv.sub, hv.fn, fun k hk ↦ ?_, hv.pattern⟩
      obtain ⟨t, hz⟩ := mem_dom.mp hk
      obtain ⟨k', hk', t', -, he⟩ := h _ hz
      exact (ZFSet.pair_inj.mp he).1 ▸ hk'
    rw [he]
    have hp := h.points
    generalize s.iter.poset.P = P at *
    generalize entries (M.extend _ hg).carrier true = A at *
    have hk := h.toElemModel
    elem_sep_mem
  have hprod := h.toElemModel.prod_mem hP hP
  refine { h with points := hP, order := ?_, one := h.one, power := ?_ }
  · have he : I.poset.le = ZFSet.sep (· ∈ s.iter.poset.le) (ZFSet.prod I.poset.P I.poset.P) := by
      ext z
      rw [ZFSet.mem_sep]
      constructor
      · intro hz
        have hz' := I.poset.le_subset hz
        obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz'
        have := I.le_iff.mp hz
        exact ⟨hz', s.iter.le_iff.mpr ⟨this.1.mono hij, this.2.1.mono hij, this.2.2⟩⟩
      rintro ⟨hz, hz'⟩
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
      exact I.le_iff.mpr ⟨I.mem_iff.mp hp, I.mem_iff.mp hq, (s.iter.le_iff.mp hz').2.2⟩
    have hl := h.order
    rw [he]
    generalize s.iter.poset.le = R at *
    generalize ZFSet.prod I.poset.P I.poset.P = P at *
    have hk := h.toElemModel
    elem_sep_mem
  refine h.subset (powersetIn_mem I.poset.P_mem) h.power fun D hD ↦ ?_
  obtain ⟨hD, hs⟩ := (mem_powersetIn I.poset.P_mem).mp hD
  exact (mem_powersetIn s.iter.poset.P_mem).mpr ⟨hD, fun _ h ↦ hsub (hs h)⟩

/-- Every element of the good model belongs to its generic submodel at a stage. -/
theorem up {x : ZFSet.{u}} (hi : i ∈ a.K₀) (hij : i ⊆ j)
    (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i) {y : Set ZFSet.{u}}
    (hy : IsGeneric I.poset y) (hx : x ∈ a.K) : x ∈ genericSubmodel I.poset a.K y :=
  have h := b.stage hi hij I
  RandomGuess.sub_extend ⟨h.mem, h.regular, h.large, a.hK.toIsCountableElemSubmodel⟩
    h.one hy.one_mem hy hx

omit b in
/-- Every stage up to the cut is a prefix of the iteration. -/
theorem _root_.TopologyByExample.Forcing.CaptureWide.LocalizedSequence.here
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
    (hij : i ⊆ j) (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i) {y : Set ZFSet.{u}}
    (hy : IsGeneric I.poset y) : Prefix M ((M.extend _ hg).extend _ hy) c.X c.S := by
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hv : FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have hi : i ∈ aleph2In M.carrier := by
    rcases (I.ord.subset_iff_eq_or_mem hjo).mp hij with rfl | h
    · exact hj
    exact isOrdinal_aleph2In.isTransitive _ hj h
  exact (column_service c.spec c.base c.numbering).atPrefix hv c.initial.ch hi
    (s.localizing.cut I hij) hy

/-- The test algebra at a stage belongs to the generic submodel. -/
theorem tests_mem (hi : i ∈ a.K₀) (hij : i ⊆ j)
    (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i) {y : Set ZFSet.{u}}
    (hy : IsGeneric I.poset y) :
    tests ((M.extend _ hg).extend _ hy).carrier c.X c.S ∈ genericSubmodel I.poset a.K y :=
  ((b.stage hi hij I).lift (s.localizing.cut I hij).here.ccc hy).tests_mem
    (s.here (hj := hj) hij I hy) (b.up hi hij I hy b.space) (b.up hi hij I hy b.seeds)

/-- If the signs pass at the stage `i` then the generic submodel there satisfies the
hypotheses of the step at `i`, for the names stored in the table. -/
theorem ready (hi : i ∈ j) (hi' : i ∈ a.K₀)
    (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i))
    {W R Z : J.prev.poset.Name} {X : ZFSet.{u}}
    (ht : apply T i = ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)))
    (B : GuideLink J W X) (h : PassesAt c e a J.prev) {y : Set ZFSet.{u}}
    (hy : IsGeneric J.prev.poset y)
    {Q : ForcingPoset ((M.extend _ hg).extend _ hy).carrier}
    (hQ : GuideCover Q (aleph1In M.carrier) (W.eval hy)) :
    ReadyModel c ((M.extend _ hg).extend _ hy) e i (W.eval hy) (R.eval hy) (Z.eval hy) Q θ
      (genericSubmodel J.prev.poset a.K y) j a.height := by
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hsub : i ⊆ j := hjo.isTransitive _ hi
  have hin : insert i i ⊆ j := fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (· ▸ hi) (hsub ·)
  have hii : insert i i ∈ a.K₀ := a.hK₀.toElemModel.insert hi' hi'
  have hv : FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have hp := b.stage hi' hsub J.prev
  have hJ := b.stage hii hin J
  have hcc : HasCCC _ J.prev.poset := (s.localizing.cut J.prev hsub).here.ccc
  have up {x} (hx : x ∈ a.K) := b.up hi' hsub J.prev hy hx
  have ev (σ : J.prev.poset.Name) (hσ : σ.code ∈ a.K) :
      σ.eval hy ∈ genericSubmodel J.prev.poset a.K y :=
    (mem_genericSubmodel_iff _ hy.one_mem).mpr ⟨_, hσ, σ.isName, rfl⟩
  have htk := ht ▸ a.hK.toElemModel.lookup b.table (a.ground_sub hi')
  obtain ⟨hW, h1⟩ := a.hK.unpair htk
  obtain ⟨hR, h2⟩ := a.hK.unpair h1
  obtain ⟨hZ, hX⟩ := a.hK.unpair h2
  have hK₀ : genericSubmodel J.prev.poset a.K y ∩ i = a.K₀ ∩ j ∩ i := by
    rw [hp.trace hcc hy (trans (subset_genericExtension _ hg.one_mem hjM) hi)]
    ext x
    simp only [ZFSet.mem_inter]
    exact ⟨fun ⟨hx, hxi⟩ ↦ ⟨⟨(a.inter_ground x).mp ⟨hx, trans (trans hjM hi) hxi⟩, hsub hxi⟩, hxi⟩,
      fun ⟨⟨hx, _⟩, hxi⟩ ↦ ⟨a.ground_sub hx, hxi⟩⟩
  have hQ' : GuideCover Q (widePlan hg hjo).indices (W.eval hy) := by
    change GuideCover Q (aleph1In (M.extend _ hg).carrier) _
    rwa [hv.aleph1]
  exact {
    here := s.here (hj := hj) hsub J.prev hy
    model := hp.lift_countable hcc hy a.hK.countable
    height := a.height_after hp hcc hy
    vertices := up b.vertices
    space := up b.space
    number := up b.number
    device := up b.device
    schedule := up b.schedule
    stems := up b.stems
    primitives := up b.primitives
    algebra := b.tests_mem hi' hsub J.prev hy
    ground := b.ground
    stages := up (a.ground_sub b.stages)
    inj := b.inj
    cut := hj
    current := up (a.ground_sub hi')
    below := hsub
    proper := hi
    forcing := B.forcingModel hy hQ' hJ hp a.hK.countable hcc hX a.entries_mem
    guides := ev W hW
    certificates := ev R hR
    labels := ev Z hZ
    marked := fun g hg ↦ (b.markers i (ZFSet.mem_inter.mpr ⟨hi', hi⟩) g hg).trans (by rw [hK₀])
    passing := h y hy }

end BookModel

end TopologyByExample.Forcing.CaptureWide
