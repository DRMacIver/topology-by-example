/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Canonical
public import TopologyByExample.Forcing.Capture.Signs.Small.Images
public import TopologyByExample.Forcing.Capture.Signs.Letters.ConeColumnBorel
public import TopologyByExample.Forcing.Capture.Signs.Stages.ConeChart
public import TopologyByExample.Forcing.Capture.Signs.Stages.ConeCross
public import TopologyByExample.Forcing.Capture.Signs.Stages.ConeGood
public import TopologyByExample.Forcing.Capture.Signs.Stages.ConeReadings
public import TopologyByExample.Forcing.Capture.Signs.Stages.StepColumn

/-!
# A cone step of the iteration

The order of a positive cone, with the guides and the labels of its column,
has all the properties used by the iteration. The main one is that the
projection of an exam of the model at a guide of the model respects the signs.
The exam and its variables are read by tests of a letter. The values at the
letters converge along the guide to the value of a limit series at the signs of
its labels. Generic points at the guide give letters near the guide, so this
series has the same coefficients as the given projection, and its value has the
same bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Filter Topology TransitiveModel Elementary CaptureFrame CaptureTraces CaptureSmall
open CaptureSmall.Program CaptureSmall.Walsh CaptureSmall.Germ CaptureSmall.Language
open CaptureIteration CaptureEvents
open Capture.Trace (Frame Stored)

namespace CaptureSmall.Walsh

variable {α β : Type*} {D : Filter α} {E : α → Filter β} {P : β → Series ℕ} {R : α → Series ℕ}
  {mv : β → ℕ ↪ ℕ} {pos : α → ℕ → ℕ} {G : Series ℕ}

/-- First choose a point and then a letter near the point. -/
def pointed (D : Filter α) (E : α → Filter β) : Filter (α × β) :=
  D.bind fun x ↦ (E x).map (Prod.mk x)

/-- A property holds eventually for pairs exactly when it does near almost every point. -/
theorem eventually_pointed {Q : α × β → Prop} :
    (∀ᶠ p in pointed D E, Q p) ↔ ∀ᶠ x in D, ∀ᶠ z in E x, Q (x, z) := by
  simp only [pointed, eventually_bind, eventually_map]

/-- Pairs of a point and a nearby letter form a proper filter. -/
instance [D.NeBot] [∀ x, (E x).NeBot] : (pointed D E).NeBot := by
  refine ⟨fun h ↦ ?_⟩
  have h : ∀ᶠ _ in pointed D E, False := by rw [h]; exact mem_bot
  obtain ⟨x, hx⟩ := (eventually_pointed.mp h).exists
  exact hx.exists.elim fun _ h ↦ h

/-- A position moved along an embedding carries the same coefficient. -/
theorem carry_imageVar (x : α) (z : β) (m : Finset ℕ) :
    carry (mv z) (P z) (imageVar (fun (p : α × β) i ↦ mv p.2 (pos p.1 i)) (x, z) m) =
      P z (imageVar pos x m) := by
  rw [← carry_map (mv z) (P z), Finset.map_eq_image, imageVar, imageVar, Finset.image_image]
  rfl

variable (hl : ∀ᶠ x in D, RationalLimit (E x) P (R x))

include hl

/-- A projection of the limits at the points is a projection of the letters near them. -/
theorem Projects.pointed (hp : Projects D (imageVar pos) R G) :
    Projects (pointed D E) (imageVar fun p i ↦ mv p.2 (pos p.1 i))
      (fun p ↦ carry (mv p.2) (P p.2)) G := by
  refine fun m ↦ Metric.tendsto_nhds.mpr fun ε he ↦ eventually_pointed.mpr ?_
  filter_upwards [hl, Metric.tendsto_nhds.mp (hp m) (ε / 2) (by positivity)] with x hx hm
  filter_upwards [hx.uniform (show 0 < ε / 2 by positivity)] with z hz
  rw [carry_imageVar]
  have := hz (imageVar pos x m)
  rw [← Real.dist_eq] at this
  exact (dist_triangle _ _ _).trans_lt (by linarith)

/-- Positions representing the limits at the points represent the letters near them. -/
theorem Tight.pointed (hp : Tight D (imageVar pos) R) :
    Tight (pointed D E) (imageVar fun p i ↦ mv p.2 (pos p.1 i))
      fun p ↦ carry (mv p.2) (P p.2) := by
  intro ε he
  obtain ⟨s, hs⟩ := hp (ε / 2) (by positivity)
  refine ⟨s, eventually_pointed.mpr ?_⟩
  filter_upwards [hl, hs] with x hx hs
  filter_upwards [hx.uniform (show 0 < ε / 2 by positivity)] with z hz n hn
  by_cases h : n ∈ Set.range (Finset.map (mv z))
  · obtain ⟨n, rfl⟩ := h
    rw [carry_map] at hn
    have h₁ := hz n
    have h₂ := abs_sub_abs_le_abs_sub (P z n) (R x n)
    obtain ⟨m, hm, rfl⟩ := hs n (by linarith)
    refine ⟨m, hm, ?_⟩
    rw [Finset.map_eq_image, imageVar, imageVar, Finset.image_image]
    rfl
  rw [carry_zero _ _ h, abs_zero] at hn
  exact absurd he (not_lt.mpr hn)

end CaptureSmall.Walsh

namespace PositiveCone

variable {V : CTM.{u}} {X m S U T A F t : ZFSet.{u}} {C : PositiveCone V.carrier X m}
  {r n d K : ℕ} {e : ZFSet.{u}}

/-- A property of letters along a guide holds near every generic point at the guide. -/
theorem Guide.near (g : C.Guide U) (D : C.poset.ConeBasis U.toSet) {Q : ZFSet.{u} → Prop}
    (h : ∀ᶠ z in g.points, Q z) : ∀ᶠ x in D.filter, ∀ᶠ z in C.filter x.property, Q z := by
  obtain ⟨a, ha, hh⟩ := h
  exact (D.eventually_mem ha).mono fun x hx ↦ ⟨a, hx, hh⟩

variable (h : Base V.carrier X S) (hs : Sections V.carrier X)
  (ha : Stored V.carrier S (tests V.carrier X S)) (B : C.FixedBasis S T A)
  (hE : ExamCodes C.poset X S T A F) (he : e ∈ tests V.carrier X S) (hr : C.ExamReading S F e)
  (ht : t ∈ S)

include h hs ha B hE he hr ht

omit hE in
/-- Near a generic point the moved exam has the weight of the exam at the point. -/
theorem moved_weight (x : C.poset.Generics) (hw : Weight (examRow C.poset S F t r x n) d K) :
    ∀ᶠ z in C.filter x.property, Weight (movedExam B.v B.f e r t z n) d K :=
  (hr.weight h (h.frame hs) ha he ht x hw).mono fun _ h ↦ h.carry _

/-- Near a generic point the values of the moved exam at fixed signs converge to the value of
the exam at the point. -/
theorem moved_tendsto (x : C.poset.Generics) (hw : Weight (examRow C.poset S F t r x n) d K)
    (Z : ZFSet.{u}) : Tendsto
      (fun z ↦ Walsh.value (movedExam B.v B.f e r t z n) (signs Z B.v t)) (C.filter x.property)
      (𝓝 (Walsh.value (examRow C.poset S F t r x n) (assignment Z ∘ hE.list ht x))) := by
  simp only [movedExam, value_carry]
  refine (hr.rationalLimit h (h.frame hs) ha he ht x hw).evaluates hw
    (hr.weight h (h.frame hs) ha he ht x hw) fun i ↦ ?_
  filter_upwards [B.eventually_move h hs ha ht x (hE.inj x t ht) i] with z hz
  rw [signs_eq]
  exact congrArg (assignment Z) hz

omit hE in
/-- Along a guide the moved exam has bounded weight, if the exam has near the guide. -/
theorem guide_weight {k : ZFSet.{u}} (g : C.Guide U)
    (p : JointStation V.carrier S X (tests V.carrier X S) U k) (hp : p.letters.filter = g.points)
    (D : C.poset.ConeBasis U.toSet)
    (hw : ∀ᶠ x in D.filter, Weight (examRow C.poset S F t r x n) d K) :
    ∀ᶠ z in p.letters.filter, Weight (movedExam B.v B.f e r t z n) d K := by
  let := numerical p.frame p.stored
  have hc := movedExam_code (m := language p.frame) B.basis B.array he r
  refine (p.decisions.at_arg (α := ℕ)
    (P := fun t z n ↦ Weight (movedExam B.v B.f e r t z n) d K)
    (hc.weight (Fn.const d) (Scalar.of_nat (Fn.const K))) ht n).resolve_right fun hn ↦ ?_
  obtain ⟨x, hx, hx'⟩ := ((g.near D (hp ▸ hn)).and hw).exists
  obtain ⟨z, hz, hz'⟩ := (hx.and (moved_weight h hs ha B he hr ht x hx')).exists
  exact hz hz'

end PositiveCone

namespace CaptureWide.ConeColumn

open PositiveCone (Labelled)

variable {M V : CTM.{u}} {c : ColumnSetup M} {e i W R Z I n : ZFSet.{u}}
  {D : PositiveCone V.carrier c.X n}

section

variable (p : ConeColumn c D i W R)
  (hin : IsInjection I (aleph1In M.carrier) e) (hi : i ∈ I)
  (hz : ∀ k ∈ aleph1In M.carrier, ∀ F ∈ V.carrier, F ⊆ ZFSet.prod D.poset.P
    (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
      LabelAt Z k F y ↔ ConeEntry V.carrier D.poset.P c.S (tests V.carrier c.X c.S)
        (stagePool c.S c.spec.w e (insert i i)) R c.spec.w e i k F y)

include p hin hi hz

/-- The projection of an exam of the model at a guide of the model respects the signs. -/
theorem respects {θ N j δ k : ZFSet.{u}} (a : ReadyModel c V e i W R Z D.poset θ N j δ)
    (hk : k ∈ aleph1In M.carrier) (hkN : k ∈ N) : RespectsAt c e i W Z D.poset N δ k := by
  intro E A F hA hF hE t ht r u G ⟨q⟩ n d K b hw hv
  have h := a.here.base
  have hs := a.here.sections
  have ha := h.stored a.here.ch
  have f := h.frame hs
  have hm := a.model.toElemModel
  obtain ⟨s⟩ := p.station k hk
  have hU := hm.lookup a.guides hkN
  have hRk := hm.lookup a.certificates hkN
  have hg := f.vertex (apply_mem_codomain c.spec.distinct.1 hk)
  have hκ := tag.mem f c.spec.distinct hin hi hg
  have hii : insert i i ⊆ j := fun x hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ a.proper) fun h ↦ a.below h
  have hT := hm.pool_mem (X := c.X) a.space a.number a.stages
    (hm.insert a.current a.current) (a.here.one.symm ▸ c.spec.distinct.1)
    (a.here.one.symm ▸ a.inj.1) hii
  have hTS : stagePool c.S c.spec.w e (insert i i) ⊆ c.S := ZFSet.sep_subset
  obtain ⟨B, hWN, hvN, hfN⟩ := D.exists_basis h hs a.here.full.fresh a.here.full.ccc ha a.forcing
    a.space a.algebra hT hTS (FreshPool.naturals fun _ hn ↦ h.domain.nat hn) hA hE.labels
  obtain ⟨x, hxN, hx, hread⟩ := D.exists_exam h hs a.here.full.ccc a.forcing a.space a.algebra hF
    hE.table
  let st := s.station.retag hκ
  let g := p.guide k hk
  have hL : st.letters.filter = g.points := s.points
  have hfresh {y : ZFSet.{u}} (hy : y ∈ stagePool c.S c.spec.w e (insert i i)) :
      ¬ HasTag (tag c.spec.w e i (apply c.spec.w k)) y := stagePool.fresh hg hy
  have hgood := a.cone_good s hRk a.marked a.passing hg hκ hWN B.pool B.base
    (B.sub.trans (FreshPool.anti (Plan.sub_succ i)))
  have hw : ∀ᶠ y in E.filter, Weight (examRow D.poset c.S F t r y n) d (⌈K⌉₊ : ℝ) :=
    hw.mono fun _ h ↦ h.mono le_rfl (Nat.le_ceil K)
  have hwL := PositiveCone.guide_weight h hs ha B hx hread ht g st hL E hw
  obtain ⟨σ, y, H, hproj, htight, hlab, hlim⟩ := hgood.evaluates_section hm a.space a.algebra
    hvN B.basis ht (arraysOn_model hm a.space a.algebra) a.primitives hU
    (fun q hq ↦ (D.sub (g.filter.subset hq)).trans
      (D.base_subset.trans (h.tuples_sub D.arity)))
    (fun _ hy ↦ hfresh (B.sub hy)) hfN B.array hxN hx hwL
  have hsnd : Tendsto Prod.snd (pointed E.filter fun y ↦ D.filter y.property)
      st.letters.filter :=
    tendsto_iff_eventually.mpr fun _ hQ ↦ eventually_pointed.mpr (g.near E (hL ▸ hQ))
  have hl : ∀ᶠ y in E.filter, RationalLimit (D.filter y.property)
      (fun z ↦ matrix (exam x (ZFSet.pair t z)) r n) (examRow D.poset c.S F t r y n) :=
    hw.mono fun y hy ↦ hread.rationalLimit h f ha hx ht y hy
  have hcmp (i' j' : ℕ) : ∀ᶠ q' in pointed E.filter fun y ↦ D.filter y.property,
      σ q'.2 i' = jointMove B.v B.f t q'.2 (q.pos q'.1 j') ↔ y i' = u j' := by
    obtain ⟨hy, g₁, hg₁, w, hwS, hl₁, hgs⟩ := hlab i'
    obtain ⟨v, hv, C, hC, hl₂⟩ := q.reps j'
    obtain ⟨hu, g₂, -, hg₂, hl₂⟩ :=
      (hz k hk C hC.code.mem hC.code.sub _ (q.mem j')).mp hl₂
    have hl₂ : st.Label g₂ ∅ (u j') := by
      simpa only [st, JointStation.Label, JointStation.retag, s.vertices] using hl₂.read s.stamp
    have hc := st.label_compare hg₁ hg₂.1 hwS h.domain.empty hy hu hl₁ hl₂
      (fun z hz ↦ hgs z hz ▸ hfresh (B.sub (B.basis.pool ht _)))
      (fun z hz ↦ hfresh (hg₂.2.1 z hz))
    refine eventually_pointed.mpr ?_
    filter_upwards [g.near E (hL ▸ hc), hv] with x' h₁ h₂
    filter_upwards [h₁, hg₂.eventually h (hm.inside hT) hC.code hC.iff x',
      B.eventually_move h hs ha ht x' (hE.inj x' t ht) (q.pos x' j'),
      D.eventually_tuple x'.property] with z h₃ h₄ h₅ hz
    rw [hgs z (h.tuples_sub D.arity hz), h₄, h₂] at h₃
    rw [← h₃, ← (B.basis.inj ht).eq_iff, h₅]
    rfl
  have hcan : carry y H = carry u (G n) :=
    Projects.canonical (D := pointed E.filter fun y ↦ D.filter y.property)
      (F := fun q' ↦ movedExam B.v B.f x r t q'.2 n) (σ := imageVar fun q' ↦ σ q'.2)
      (fun m ↦ (hproj m).comp hsnd) ((q.projects n).pointed hl)
      (fun ε he ↦ (htight ε he).imp fun _ h ↦ hsnd.eventually h) ((q.tight n).pointed hl)
      fun _ _ ↦ eventually_image_eq fun i' _ j' _ ↦ hcmp i' j'
  rw [← value_carry, ← hcan, value_carry]
  refine le_of_not_gt fun hlt ↦ ?_
  obtain ⟨b', h₁, h₂⟩ := exists_between hlt
  obtain ⟨y', ⟨h₃, h₄⟩, h₅⟩ := (((g.near E (hL ▸ hlim.eventually (lt_mem_nhds h₂))).and hw).and
    hv).exists
  obtain ⟨z, h₆, h₇⟩ := (h₃.and ((PositiveCone.moved_tendsto h hs ha B hE hx hread ht y' h₄
    _).eventually (gt_mem_nhds (h₅.trans_lt h₁)))).exists
  exact lt_asymm h₆ h₇

end

/-- The order of a positive cone, with its guides and labels, is a step of the iteration. -/
theorem stepColumn (p : ConeColumn c D i W R) (h : Prefix M V c.X c.S) (_ : W ∈ V.carrier)
    (he : e ∈ M.carrier) (hin : IsInjection I (aleph1In M.carrier) e) (hi' : i ∈ M.carrier)
    (hsub : i ⊆ I) (hi : i ∈ I)
    (hz : ∀ k ∈ aleph1In M.carrier, ∀ F ∈ V.carrier, F ⊆ ZFSet.prod D.poset.P
      (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
        LabelAt Z k F y ↔ ConeEntry V.carrier D.poset.P c.S (tests V.carrier c.X c.S)
          (stagePool c.S c.spec.w e (insert i i)) R c.spec.w e i k F y)
    (hc : ∀ {θ N j δ : ZFSet.{u}}, ReadyModel c V e i W R Z D.poset θ N j δ →
      ∀ G, ∀ hg : IsGeneric D.poset G,
        c.Passing (V.extend _ hg) (genericSubmodel D.poset N G) e (insert i i) δ) :
    StepColumn c V e i W R Z D.poset where
  cover := p.cover
  ccc := D.ccc h.full.ccc
  law _ hk := p.labelLaw h he hin hi' hsub hi hk (hz _ hk)
  borel _ hk := p.borelLabels h he hin hi' hi hk (hz _ hk)
  respects a _ hk hkN := p.respects hin hi hz a hk hkN
  crosses a := .inl (hc a)

end CaptureWide.ConeColumn

end TopologyByExample.Forcing
