/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part06
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part20
public import VaughtConjecture.Knight.Part21
public import VaughtConjecture.Knight.Part22
public import VaughtConjecture.Knight.Part23
public import VaughtConjecture.Knight.Part24
public import VaughtConjecture.Knight.Part25
public import VaughtConjecture.TypeTower.All

/-!
# `VaughtConjecture.Knight.Part26`

Consolidated from 37 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.OrdinaryScopeMute
section _Consolidated_001

/-! # Completing an ordinary scope with a mute highest owner

Use the existing zero-row high layer, not its active-apex modification. The
renderer is specified on every occurrence: old values remain literal and the
only new value is bottom. Thus one external grid and original support inventory
survive scope completion unchanged. The predecessor's bountifulness is consumed;
no bountifulness of a prospective output is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryScopeMute
open Transform Value ExtOrd SourceLayerCarrier SourcePrefixRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (D : CellScheme A)
  (sem : Semantics D) (K l : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K)
  (hKl : K < l) (hlA : l ≤ A.card)

abbrev carrier := MaximalFullLayer.scheme D K l hKl hlA
abbrev old := MaximalFullLayer.old D K l hKl hlA
abbrev apex := MaximalFullLayer.apex D K l hKl hlA
abbrev rows := MaximalFullLayer.base D sem K l hK hKl hlA

def render (p : Cell D → ExtOrd) : Cell (carrier D K l hKl hlA) → ExtOrd :=
  fun d => Sum.elim p (fun _ => ⊥)
    (toOcc D Unit l (MaximalFullLayer.positive K l hKl) hlA d)

theorem render_old (p : Cell D → ExtOrd) (d : Cell D) :
    render D K l hKl hlA p (old D K l hKl hlA d) = p d := by
  simp only [render, old, MaximalFullLayer.old, toOcc_toCell, Sum.elim_inl]

theorem render_apex (p : Cell D → ExtOrd) :
    render D K l hKl hlA p (apex D K l hKl hlA) = ⊥ := by
  simp only [render, apex, MaximalFullLayer.apex, toOcc_toCell, Sum.elim_inr]

theorem covered (d : Cell (carrier D K l hKl hlA)) :
    (∃ c, d = old D K l hKl hlA c) ∨ d = apex D K l hKl hlA := by
  obtain ⟨x, rfl⟩ := (enumeration D Unit l (MaximalFullLayer.positive K l hKl) hlA).surjective d
  cases x with
  | inl c => exact Or.inl ⟨c, rfl⟩
  | inr u => cases u; exact Or.inr rfl

theorem render_lawful {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    RespectsSemantics (rows D sem K l hK hKl hlA) (render D K l hKl hlA p) := by
  obtain ⟨r, hr, hold, hnew⟩ := HighLayerBountiful.exists_zero_tail D Unit l
    (MaximalFullLayer.positive K l hKl) hlA K hK hKl sem
    (rows D sem K l hK hKl hlA) (MaximalFullLayer.inherited_row D sem K l hK hKl hlA) hp
  have he : render D K l hKl hlA p = r := by
    funext d
    rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
    · exact (render_old D K l hKl hlA p c).trans (hold c).symm
    · exact (render_apex D K l hKl hlA p).trans (hnew ()).symm
  exact he.symm ▸ hr

theorem render_bound {p : Cell D → ExtOrd} {θ : ExtOrd} (hp : ∀ d, p d ≤ θ)
    (d : Cell (carrier D K l hKl hlA)) : render D K l hKl hlA p d ≤ θ := by
  rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
  · rw [render_old]; exact hp c
  · rw [render_apex]; exact bot_le

theorem render_proper {p : Cell D → ExtOrd} (hp : ∀ d, p d ≠ ⊤)
    (d : Cell (carrier D K l hKl hlA)) : render D K l hKl hlA p d ≠ ⊤ := by
  rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
  · rw [render_old]; exact hp c
  · rw [render_apex]; exact bot_ne_top

/-- All cut equations survive, not just equations at represented fields. -/
theorem render_agreement {p q : Cell D → ExtOrd} {γ : ExtOrd} (hpq : Agree p q γ) :
    Agree (render D K l hKl hlA p) (render D K l hKl hlA q) γ := by
  intro d
  rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
  · simp only [render_old]; exact hpq c
  · simp only [render_apex]

/-- No new grid point or supporting original field is introduced. -/
theorem render_supported {X : Type*} {v : X → ExtOrd} {k : ℕ} {G : Set ExtOrd}
    {p : Cell D → ExtOrd} (hp : ∀ d, OrbitPrefixSupport.Supported k G v (p d))
    (d : Cell (carrier D K l hKl hlA)) :
    OrbitPrefixSupport.Supported k G v (render D K l hKl hlA p d) := by
  rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
  · rw [render_old]; exact hp c
  · rw [render_apex]; exact Or.inl rfl

theorem apex_row (d : (carrier D K l hKl hlA).below
    ((carrier D K l hKl hlA).cell (apex D K l hKl hlA))) :
    (rows D sem K l hK hKl hlA).E (apex D K l hKl hlA) d = ⊥ := by
  simp only [rows, MaximalFullLayer.base, apex, MaximalFullLayer.apex,
    SeparatedSourceLayerCarrier.base, toOcc_toCell, SeparatedSourceLayerCarrier.oldTable]

theorem apex_short (d : (carrier D K l hKl hlA).below
    ((carrier D K l hKl hlA).cell (apex D K l hKl hlA))) :
    SharpWitnessComposition.Short l ((rows D sem K l hK hKl hlA).E
      (apex D K l hKl hlA) d) := by
  rw [apex_row]
  exact Or.inl rfl

/-- Inactivity follows from the installed zero row for every lawful section,
not just for the selected renderer. -/
theorem apex_inactive {p : Cell (carrier D K l hKl hlA) → ExtOrd}
    (hp : RespectsSemantics (rows D sem K l hK hKl hlA) p) :
    p (apex D K l hKl hlA) = ⊥ := by
  obtain ⟨g, σ, _, _, hb, _, _, hr⟩ := hp.locality (apex D K l hKl hlA)
  have hh := hr ⟨apex D K l hKl hlA, GradedLe.refl _⟩
  simpa only [rows, MaximalFullLayer.base, apex, MaximalFullLayer.apex,
    SeparatedSourceLayerCarrier.base, toOcc_toCell, SeparatedSourceLayerCarrier.oldTable,
    min_self, hb, min_bot_left] using hh

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D sem K l hK hKl hlA).E (old D K l hKl hlA c)
      (MaximalFullLayer.ownerEquiv D K l hK hKl hlA c d) = sem.E c d :=
  MaximalFullLayer.inherited_row D sem K l hK hKl hlA c d

/-- Existing short-row receipts transport, but inherited long rows are allowed. -/
theorem inherited_short (c : Cell D)
    (hc : ∀ d : D.below (D.cell c), SharpWitnessComposition.Short (D.grade c) (sem.E c d))
    (d : (carrier D K l hKl hlA).below
      ((carrier D K l hKl hlA).cell (old D K l hKl hlA c))) :
    SharpWitnessComposition.Short ((carrier D K l hKl hlA).grade (old D K l hKl hlA c))
      ((rows D sem K l hK hKl hlA).E (old D K l hKl hlA c) d) := by
  obtain ⟨e, rfl⟩ := (MaximalFullLayer.ownerEquiv D K l hK hKl hlA c).surjective d
  rw [inherited_row]
  simpa only [CellScheme.grade, old, MaximalFullLayer.old, cell_toCell, index] using hc e

theorem consistent (hs : sem.IsConsistent) : (rows D sem K l hK hKl hlA).IsConsistent :=
  MaximalFullLayer.consistent D sem K l hK hKl hlA hs

theorem coded (hs : sem.IsCoded) : (rows D sem K l hK hKl hlA).IsCoded :=
  MaximalFullLayer.coded D sem K l hK hKl hlA hs

theorem bountiful (hpos : 0 < K) (hs : sem.IsBountiful) :
    (rows D sem K l hK hKl hlA).IsBountiful :=
  MaximalFullLayer.bountiful D sem K l hK hKl hlA hpos hs

theorem complete (hs : ∀ J ∈ AmalgamationPlan.Plan.gradedPlan D.plan,
    J ≠ (A, l) → ∃ d, D.cell d = J) : (carrier D K l hKl hlA).IsComplete :=
  MaximalFullLayer.complete D K l hKl hlA hs

/-- When the one missing level is the scope cardinality, there are no missing
proper indices at that level. This discharges the apex-completeness ledger. -/
theorem complete_last (hcard : A.card = l) (hnext : l = K + 1)
    (hs : ∀ J ∈ AmalgamationPlan.Plan.gradedPlan D.plan, J.2 ≤ K → ∃ d, D.cell d = J) :
    (carrier D K l hKl hlA).IsComplete := by
  apply complete D K l hKl hlA
  intro J hJ hne
  apply hs J hJ
  have hmem := AmalgamationPlan.Plan.mem_gradedPlan.mp hJ
  have hgrade := hmem.2.2
  have hsub := D.isPlan.subset_of_mem hmem.1
  have hc := Finset.card_le_card hsub
  by_contra hn
  have hj : J.2 = l := by omega
  have he : J.1 = A := Finset.eq_of_subset_of_card_le hsub (by omega)
  exact hne (Prod.ext he hj)

end
end VaughtConjecture.Knight.OrdinaryScopeMute

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ScopedSourcePrefixAmbient
section _Consolidated_002

/-! # Arbitrary target-local ambients of a scoped prefix layer

Retained proper owners can have grades above the new controller. Extract one
active source row from an arbitrary lawful full-target ambient.
The existing grade-chart theorem supplies its actual locality witness; clipping
that witness reads every occurrence at the original cap, not merely the top
grade or the original boundary. This is Plan 29's ambient receipt, not a
replacement-section or prescribed-owner alignment theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ScopedSourcePrefixAmbient

open Transform Value ExtOrd SourcePrefixLayer ScopedSourcePrefixLayer
noncomputable section

variable {ι X : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}
variable (F : ScopedSourcePrefixLayer.Data D k X)

def occurrence (a : Controller D k) : D.below (A, k) :=
  ⟨a.1, by rw [a.2]; exact GradedLe.refl _⟩

theorem exists_active_source (seed : Controller D k)
    {q : D.below (A, k) → ExtOrd} (hq : RespectsSemanticsBelow F.rows (A, k) q)
    (d : D.below (A, k)) (hd : D.grade d.1 = k)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hactive : γ ≤ q d) :
    ∃ (a : Controller D k) (τ : ExtOrd → ExtOrd),
      γ ≤ q (occurrence a) ∧ Witness (gTop k) τ ∧
      (∀ x, τ x ≤ γ) ∧ τ F.ceiling = γ ∧
      (∀ x : D.below (A, k), τ (F.profile a x.1) = min (q x) γ) := by
  obtain ⟨C⟩ := AmbientGradeCharts.exists_chart hq
    ⟨occurrence seed, seed.2⟩
  have hc : γ ≤ q C.owner := hactive.trans (C.dominates d hd)
  let a : Controller D k := ⟨C.owner.1, C.index⟩
  let τ : ExtOrd → ExtOrd := fun x => min (C.shift x) γ
  have hread (x : D.below (A, k)) : τ (F.profile a x.1) = min (q x) γ := by
    have he := F.row_new a (C.occurrence x x.2.2)
    change min (C.shift (F.profile a x.1)) γ = _
    exact (congrArg (fun z => min (C.shift z) γ) he.symm).trans
      (C.read_under_cap hc x x.2.2)
  refine ⟨a, τ, hc, FreeDiagonal.clip_witness C.witness hγ,
    fun _ => min_le_right _ _, ?_, hread⟩
  have he := hread C.owner
  rw [F.profile_diagonal a] at he
  exact he.trans (min_eq_right hc)

/-- The first grid cut reaching the output cap is constructed from the finite
grid. Minimality is only among GRID cuts; unused points inside a strip need not
lie strictly below the output cap. -/
theorem exists_first_cut {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop k) τ)
    {γ : ExtOrd} (hb : γ ≠ ⊥) (hbound : ∀ x, τ x ≤ γ) (hC : τ F.ceiling = γ) :
    ∃ h : ExtOrd, h ∈ F.grid ∧ SelfVis k h ∧ ⊥ < h ∧ h ≤ F.ceiling ∧
      τ h = γ ∧ ∀ z ∈ F.grid, z < h → τ z < γ := by
  classical
  let S := F.grid.filter (fun h => γ ≤ τ h)
  have hne : S.Nonempty := ⟨F.ceiling, Finset.mem_filter.mpr
    ⟨F.ceiling_mem, hC.ge⟩⟩
  let h := S.min' hne
  have hm : h ∈ S := Finset.min'_mem S hne
  have hG : h ∈ F.grid := (Finset.mem_filter.mp hm).1
  have he : τ h = γ := le_antisymm (hbound h) (Finset.mem_filter.mp hm).2
  refine ⟨h, hG, F.grid_visible h hG, ?_, F.grid_bound h hG, he, ?_⟩
  · apply bot_lt_iff_ne_bot.mpr
    intro hz
    exact hb (he.symm.trans (hz ▸ hτ.bot))
  · intro z hz hzh
    by_contra hn
    have hzS : z ∈ S := Finset.mem_filter.mpr ⟨hz, le_of_not_gt hn⟩
    exact (not_le_of_gt hzh) (Finset.min'_le S z hzS)

end
end VaughtConjecture.Knight.ScopedSourcePrefixAmbient

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalRecursiveAmbient
section _Consolidated_003

/-! # Arbitrary ambient extraction on the recursive successor

Actual availability chooses a source row; its clipped locality witness reads
the entire target-local cap vector. No canonical-ambient hypothesis or supplied
serving controller is used. Higher proper owners outside the target stay in
the carrier without entering this domain.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalRecursiveAmbient

open Transform Value ExtOrd SourcePrefixRows CanonicalRecursiveSuccessorRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

private def seed : Profile sem n :=
  CanonicalRecursiveInventory.encode sem (n + 1) (p := fun _ => ⊥)
    ((RespectsSemantics.bot sem).toBelow (A, (n + 4))) (fun _ => bot_ne_top)

abbrev target := (carrier sem n hA).below (A, (n + 4))

/-- An arbitrary active ambient has a genuine source-family representation
at the original cap, with a constructed first reaching grid cut. -/
theorem exists_capped_source {q : target sem n hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4)) q)
    (d : target sem n hA)
    (hd : (carrier sem n hA).grade d.1 = (n + 4))
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ) (hb : γ ≠ ⊥) (hactive : γ ≤ q d) :
    ∃ (a : Profile sem n) (τ : ExtOrd → ExtOrd) (h : ExtOrd),
      Witness (gTop (n + 4)) τ ∧ (∀ x, τ x ≤ γ) ∧
      τ (ceiling (D := D) n) = γ ∧
      h ∈ grid (D := D) n ∧ SelfVis (n + 4) h ∧ ⊥ < h ∧
      h ≤ ceiling (D := D) n ∧ τ h = γ ∧
      (∀ z ∈ grid (D := D) n, z < h → τ z < γ) ∧
      (∀ x : target sem n hA,
        τ (source sem n hA hp P a x.1) = min (q x) γ) ∧
      RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4))
        (fun x => τ (source sem n hA hp P a x.1)) := by
  let F := data sem n hA hp P
  obtain ⟨c, τ, _, hτ, hbound, hC, hread⟩ := ScopedSourcePrefixAmbient.exists_active_source F
    (controller sem n hA (seed sem n)) hq d hd hγ hactive
  let a := member sem n hA hp c
  have ha : controller sem n hA a = c :=
    (controllerEquiv sem n hA hp).apply_symm_apply c
  have hr (x : target sem n hA) :
      τ (source sem n hA hp P a x.1) = min (q x) γ := by
    change τ (F.profile (controller sem n hA a) x.1) = _
    rw [ha]
    exact hread x
  obtain ⟨h, hh, hv, hpos, hc, he, hm⟩ :=
    ScopedSourcePrefixAmbient.exists_first_cut F hτ hb hbound hC
  refine ⟨a, τ, h, hτ, hbound, hC, hh, hv, hpos, hc, he, hm, hr, ?_⟩
  have hf : (fun x : target sem n hA =>
      τ (source sem n hA hp P a x.1)) =
      (fun x => min (q x) γ) := funext hr
  rw [hf]
  exact hq.cap hγ

/-- Cap agreement with a prescribed owner above the cap supplies activation.
This uses the actual inclusion of the prescribed lower domain. -/
theorem prescribed_owner_active {CI : Finset ι × ℕ} (hCI : GradedLe CI (A, (n + 4)))
    {p : (carrier sem n hA).below CI → ExtOrd}
    {q : target sem n hA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ x : (carrier sem n hA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (carrier sem n hA).below CI) (hpd : γ < p d) :
    γ ≤ q ⟨d.1, d.2.trans hCI⟩ :=
  (AmbientGradeCharts.cap_reaches_iff (hag d)).mp hpd.le

/-- Source extraction for an active prescribed owner, at the original cap.
Literal restoration above that cap is not asserted here. -/
theorem exists_source_of_prescribed_owner {CI : Finset ι × ℕ}
    (hCI : GradedLe CI (A, (n + 4)))
    {p : (carrier sem n hA).below CI → ExtOrd}
    {q : target sem n hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4)) q)
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ) (hb : γ ≠ ⊥)
    (hag : ∀ x : (carrier sem n hA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (carrier sem n hA).below CI)
    (hd : (carrier sem n hA).grade d.1 = (n + 4)) (hpd : γ < p d) :
    ∃ (a : Profile sem n) (τ : ExtOrd → ExtOrd),
      Witness (gTop (n + 4)) τ ∧ (∀ x, τ x ≤ γ) ∧
      (∀ x : target sem n hA,
        τ (source sem n hA hp P a x.1) = min (q x) γ) ∧
      (∀ x : (carrier sem n hA).below CI,
        τ (source sem n hA hp P a x.1) = min (p x) γ) ∧
      RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4))
        (fun x => τ (source sem n hA hp P a x.1)) := by
  have hactive := prescribed_owner_active sem n hA hCI hag d hpd
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hr, hl⟩ :=
    exists_capped_source sem n hA hp P hq
      ⟨d.1, d.2.trans hCI⟩ hd hγ hb hactive
  refine ⟨a, τ, hτ, hbound, hr, ?_, hl⟩
  intro x
  exact (hr ⟨x.1, x.2.trans hCI⟩).trans (hag x).symm

end
end VaughtConjecture.Knight.CanonicalRecursiveAmbient

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CanonicalRecursiveCutPrefix
section _Consolidated_004

/-! # Current-boundary repair with the complete persistent field inventory

Only the actual grade cut participates in old-face completion. Every other
original field is retained before normalization, so controller caps continue
to refer to the same full inventory.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveCutPrefix
open Transform Value ExtOrd CanonicalRecursiveSuccessorRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

abbrev cut := GradeCutBoundary.scheme D (n + 4)
abbrev cutRows := GradeCutBoundary.rows D (n + 4) sem
abbrev occurrence := GradeCutBoundary.toCell D (n + 4)

def oldTarget (d : Cell (cut (D := D) n)) : CanonicalRecursiveAmbient.target sem n hA :=
  ⟨boundary sem n hA (occurrence (D := D) n d), by
    have he : (carrier sem n hA).cell (boundary sem n hA (occurrence (D := D) n d)) =
        D.cell (occurrence (D := D) n d) :=
      CanonicalRecursiveInventory.boundary_cell sem (n + 4) hA _
    rw [he]
    exact ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), GradeCutBoundary.grade_bound D _ d⟩⟩

theorem oldTarget_cell (d : Cell (cut (D := D) n)) :
    (carrier sem n hA).cell (oldTarget sem n hA d).1 = (cut (D := D) n).cell d :=
  CanonicalRecursiveInventory.boundary_cell sem (n + 4) hA _

theorem exists_section (a : Profile sem n)
    {p : Cell (cut (D := D) n) → ExtOrd} (hpr : RespectsSemantics (cutRows sem n) p)
    (ht : ∀ d, p d ≠ ⊤) {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val (occurrence (D := D) n d)) (CanonicalPairedInverse.grid (n + 4) B) =
      min (p d) (CanonicalPairedInverse.grid (n + 4) B)) :
    ∃ r : Cell (carrier sem n hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) (fun d => r d.1) ∧
      (∀ d, r (oldTarget sem n hA d).1 = p d) ∧
      ∀ d, min (r d) (CanonicalPairedInverse.grid (n + 4) B) =
        min (source sem n hA hp P a d) (CanonicalPairedInverse.grid (n + 4) B) := by
  classical
  let occ := occurrence (D := D) n
  let v := Function.extend occ p a.val
  have hv (d) : v (occ d) = p d := occ.injective.extend_apply p a.val d
  have hvp : RespectsSemantics (cutRows sem n) (v ∘ occ) := by
    simpa only [Function.comp_def, hv] using hpr
  have hl := (GradeCutBoundary.respects_iff D (n + 4) sem (A, n + 4) le_rfl _).mp
    (hvp.toBelow (A, n + 4))
  have hvl : RespectsSemanticsBelow sem (A, n + 4) (fun d => v d.1) := by
    convert hl using 1
    funext d
    exact (congrArg v (congrArg Subtype.val
      ((GradeCutBoundary.belowEquiv D (n + 4) (A, n + 4) le_rfl).apply_symm_apply d))).symm
  have hvt : ∀ x, v x ≠ ⊤ := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact ht d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
      exact a.property.2.2 x
  have hva : ∀ x, min (a.val x) (CanonicalPairedInverse.grid (n + 4) B) =
      min (v x) (CanonicalPairedInverse.grid (n + 4) B) := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact hag d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
  obtain ⟨r, hr, hread, hcap⟩ :=
    CanonicalRecursivePrefix.exists_section sem n hA hp P a hvl hvt hB hva
  exact ⟨r, hr, fun d => (hread (occ d)).trans (hv d), hcap⟩

end
end VaughtConjecture.Knight.CanonicalRecursiveCutPrefix

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CanonicalRecursiveOwnerLift
section _Consolidated_005

/-! # Constructed active-owner capped lifting on the recursive successor

Owner alignment and old-face completion run on the current boundary cut.
The complete persistent field inventory is retained before recursive prefix
completion. Arbitrary target-local ambient caps survive at every coordinate.
Literal lower restoration is the next composition step.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveOwnerLift
open Transform Value ExtOrd SharpWitnessComposition CoatomBoundaryExtension
open CanonicalRecursiveSuccessorRows CanonicalRecursiveCutPrefix
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

theorem exists_owner_capped_lift
    (c : Cell (cut (D := D) n)) (hc : (cut (D := D) n).grade c = n + 4)
    {p : (cut (D := D) n).below ((cut (D := D) n).cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow (cutRows sem n) ((cut (D := D) n).cell c) p)
    {q : CanonicalRecursiveAmbient.target sem n hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem n hA hproper P) (A, n + 4) q)
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e, min (p e) γ = min (q (oldTarget sem n hA e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell (cut (D := D) n),
      GradedLe ((cut (D := D) n).cell d) U ∨ GradedLe ((cut (D := D) n).cell d) V)
    (hcU : GradedLe ((cut (D := D) n).cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell (cut (D := D) n), GradedLe ((cut (D := D) n).cell d) U →
      GradedLe ((cut (D := D) n).cell d) V → GradedLe ((cut (D := D) n).cell d) O)
    (hleft : CappedLift (cutRows sem n) hcU) (hright : CappedLift (cutRows sem n) hOV)
    (hU : U.2 ≤ n + 4) (hV : V.2 ≤ n + 4) :
    ∃ r : CanonicalRecursiveAmbient.target sem n hA → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hproper P) (A, n + 4) r ∧
      (∀ e, r (oldTarget sem n hA e.1) = min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  classical
  let _ := Fintype.ofFinite ((cut (D := D) n).below ((cut (D := D) n).cell c))
  let F := data sem n hA hproper P
  let M := p ⟨c, GradedLe.refl _⟩
  let pp := fun e => min (p e) M
  have hactive : γ ≤ q (oldTarget sem n hA c) :=
    (AmbientGradeCharts.cap_reaches_iff (hag ⟨c, GradedLe.refl _⟩)).mp hpc.le
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hambient, _⟩ :=
    CanonicalRecursiveAmbient.exists_capped_source sem n hA hproper P hq
      (oldTarget sem n hA c) ((congrArg Prod.snd (oldTarget_cell sem n hA c)).trans hc)
      hγ hγb hactive
  have hface (e : (cut (D := D) n).below ((cut (D := D) n).cell c)) :
      τ (a.val (occurrence (D := D) n e.1)) = min (p e) γ := by
    have he := hambient (oldTarget sem n hA e.1)
    change τ (source sem n hA hproper P a
      (boundary sem n hA (occurrence (D := D) n e.1))) = _ at he
    rw [source_boundary] at he
    exact he.trans (hag e).symm
  have H := CanonicalOwnerBoundary.exists_completion (sem := cutRows sem n) (a := a.val) c
    (by simpa only [hc] using a.property.2) (occurrence (D := D) n) a.property.1 hp
    hcover hcU hOU hOV hinter hleft hright
    (by simpa only [hc] using hU) (by simpa only [hc] using hV)
    (by simpa only [hc] using hτ) (by simpa only [hc] using hγ)
    (bot_lt_iff_ne_bot.mpr hγb) hbound hface hpc
  simp only [hc] at H
  obtain ⟨h, ρ, δ, u, _, _, ⟨B, hB, hBeq⟩, hρ, hγδ, hδM, hδvis,
      hρh, hu, hucap, huface, _, hread, hretune⟩ := H
  let tail := 2 * Fintype.card (Cell D) + 1
  have hroom : h < ofOrd (Ordinal.omega0 * tail) := by
    rw [hBeq]
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul
      (Nat.cast_lt.mpr (by dsimp [tail]; omega)) _)
  let S := RelativePrefixEncoding.inventory pp δ
  let T := S.card + tail
  let C := CanonicalPairedInverse.grid (n + 4) (T + 1)
  have hC : SelfVis (n + 4) C := CanonicalPairedInverse.grid_visible (n + 4) (T + 1)
  have hhC : h ≤ C := hroom.le.trans (ofOrd_le_ofOrd.mpr (le_trans
    (by gcongr; dsimp [T]; omega) le_self_add))
  have hfC (e : (cut (D := D) n).below ((cut (D := D) n).cell c)) : u e.1 ≤ C := by
    rw [huface]
    change AlignedCutEncoding.encode (fun e => a.val (occurrence (D := D) n e.1))
      pp (n + 4) tail h δ e ≤ C
    by_cases he : pp e ≤ δ
    · rw [AlignedCutEncoding.encode_of_le _ _ _ _ _ _ e he]
      exact (min_le_right _ _).trans hhC
    · rw [AlignedCutEncoding.encode_of_gt _ _ hroom e (not_le.mp he)]
      rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem S ((n + 4)) tail
          (pp e)) with hb | ⟨b, n, hb, _, he⟩
      · rw [hb]; exact bot_le
      · rw [he]
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (by dsimp [T]; omega)) n).le.trans le_self_add)
  let v : Cell (cut (D := D) n) → ExtOrd := fun d => min (u d) C
  have hv : RespectsSemantics (cutRows sem n) v :=
    ((hu.toBelow (A, (n + 4))).cap hC).toRespects
      (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _),
        GradeCutBoundary.grade_bound D (n + 4) d⟩)
  have hvt : ∀ d, v d ≠ ⊤ := by
    intro d hd
    change min (u d) C = ⊤ at hd
    exact ofOrd_ne_top _ (top_le_iff.mp (hd ▸ min_le_right (u d) C))
  have hvcap (d : Cell (cut (D := D) n)) :
      min (v d) h = min (a.val (occurrence (D := D) n d)) h := by
    dsimp only [v]
    rw [min_assoc, min_eq_right hhC]
    exact hucap d
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalRecursiveCutPrefix.exists_section
    sem n hA hproper P a hv hvt (hB.trans (Nat.le_succ _))
    (fun d => by rw [← hBeq]; exact (hvcap d).symm)
  have hwcap' (d) : min (w d) h = min (source sem n hA hproper P a d) h := by
    rw [hBeq]
    exact hwcap d
  apply RetunedCutDecoding.decode_lift
    (fun d => source sem n hA hproper P a d.1)
    pp (fun e => oldTarget sem n hA e.1)
    (F.profile_respects (controller sem n hA a))
    hw hq (fun d => d.2.2) hρ hδvis hγb hγδ hroom hρh.ge
    (fun d => hwcap' d.1)
  · intro d
    exact (hretune _ (source_short sem n hA hproper P a d.1)).trans
      ((min_eq_left (hbound _)).trans (hambient d))
  · intro e
    change min (pp e) δ = min (ρ (source sem n hA hproper P a
      (boundary sem n hA (occurrence (D := D) n e.1)))) δ
    rw [source_boundary]
    dsimp only [pp]
    rw [min_assoc, min_eq_right hδM]
    exact hread e
  · intro e
    have hs : ((fun d => source sem n hA hproper P a d.1) ∘
        fun e : (cut (D := D) n).below ((cut (D := D) n).cell c) => oldTarget sem n hA e.1) =
        fun e => a.val (occurrence (D := D) n e.1) := by
      funext e
      exact source_boundary sem n hA hproper P a (occurrence (D := D) n e.1)
    rw [hs]
    change w (oldTarget sem n hA e.1).1 = _
    rw [hwold, show v e.1 = u e.1 from min_eq_left (hfC e), huface]

end
end VaughtConjecture.Knight.CanonicalRecursiveOwnerLift

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CanonicalRecursiveActiveLift
section _Consolidated_006

/-! # Literal active-owner lifting on the recursive successor

The prescription and ambient are arbitrary lawful physical sections. A maximal
prescribed owner is constructed by availability. Old-face lifting constructs
the coded boundary repair; predecessor bountifulness restores the complete
lower prescription, including distinct values above the owner and literal top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveActiveLift
open Transform Value ExtOrd CoatomBoundaryExtension
open CanonicalRecursiveSuccessorRows CanonicalRecursiveCutPrefix
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev predecessorState := CanonicalRecursiveSemantics.state sem hp n (Nat.le_of_succ_le hA)
abbrev outputRows := rows sem n hA hp (predecessorState sem n hA hp)

def faceEquiv (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ n + 4) :
    (cut (D := D) n).below J ≃ (carrier sem n hA).below J :=
  (GradeCutBoundary.belowEquiv D (n + 4) J hj).trans
    (CanonicalRecursiveBoundaryTransport.properEquiv sem (n + 1) hA J hJ)

theorem faceEquiv_val (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ n + 4)
    (d : (cut (D := D) n).below J) :
    (faceEquiv sem n hA J hJ hj d).1 = (oldTarget sem n hA d.1).1 :=
  CanonicalRecursiveBoundaryTransport.properEquiv_val sem (n + 1) hA J hJ _

theorem faceEquiv_cell (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ n + 4)
    (d : (cut (D := D) n).below J) :
    (carrier sem n hA).cell (faceEquiv sem n hA J hJ hj d).1 =
      (cut (D := D) n).cell d.1 := by
  rw [faceEquiv_val, oldTarget_cell]

theorem pullback_respects (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ n + 4)
    {p : (carrier sem n hA).below J → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem n hA hp) J p) :
    RespectsSemanticsBelow (cutRows sem n) J (p ∘ faceEquiv sem n hA J hJ hj) :=
  GradeCutBoundary.pullback_respects D (n + 4) sem hj
    (CanonicalRecursiveBoundaryTransport.pullback_respects sem hp (n + 1) hA J hJ hpr)

/-- Uniform active branch. Every auxiliary cap is retained. The only lifting
inputs concern the actual predecessor and the two old boundary faces. -/
theorem exists_lift
    (hb : CanonicalRecursiveRestoration.LowerBountiful sem n hA (predecessorState sem n hA hp))
    {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A) (hCc : n + 4 ≤ C.card)
    (hfull : ∃ c : (cut (D := D) n).below (C, n + 4),
      (cut (D := D) n).cell c.1 = (C, n + 4))
    {p : (carrier sem n hA).below (C, n + 4) → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem n hA hp) (C, n + 4) p)
    {q : CanonicalRecursiveAmbient.target sem n hA → ExtOrd}
    (hqr : RespectsSemanticsBelow (outputRows sem n hA hp) (A, n + 4) q)
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e, min (p e) γ = min (q (CellScheme.below.mono
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e)) γ)
    (hactive : ∃ d : (carrier sem n hA).below (C, n + 4),
      (carrier sem n hA).grade d.1 = n + 4 ∧ γ < p d)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell (cut (D := D) n),
      GradedLe ((cut (D := D) n).cell d) U ∨ GradedLe ((cut (D := D) n).cell d) V)
    (hCU : GradedLe (C, n + 4) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell (cut (D := D) n), GradedLe ((cut (D := D) n).cell d) U →
      GradedLe ((cut (D := D) n).cell d) V → GradedLe ((cut (D := D) n).cell d) O)
    (hleft : CappedLift (cutRows sem n) hCU) (hright : CappedLift (cutRows sem n) hOV)
    (hU : U.2 ≤ n + 4) (hV : V.2 ≤ n + 4) :
    ∃ r : CanonicalRecursiveAmbient.target sem n hA → ExtOrd,
      RespectsSemanticsBelow (outputRows sem n hA hp) (A, n + 4) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  have hCnot : ¬ A ⊆ C := fun h =>
    hCA (Finset.Subset.antisymm (D.isPlan.subset_of_mem hC) h)
  let E := faceEquiv sem n hA (C, n + 4) hCnot le_rfl
  let p₀ := p ∘ E
  have hp₀ := pullback_respects sem n hA hp (C, n + 4) hCnot le_rfl hpr
  obtain ⟨c, hci, hmax⟩ := AmbientGradeCharts.exists_maximizer hp₀ hfull
  let M := p₀ c
  have hpc : γ < M := by
    obtain ⟨d, hd, hpd⟩ := hactive
    obtain ⟨e, rfl⟩ := E.surjective d
    have he : (cut (D := D) n).grade e.1 = n + 4 := by
      change ((carrier sem n hA).cell (E e).1).2 = n + 4 at hd
      rw [faceEquiv_cell] at hd
      exact hd
    exact hpd.trans_le (hmax e he)
  have hc : (cut (D := D) n).grade c.1 = n + 4 := congrArg Prod.snd hci
  have hM : SelfVis (n + 4) M := by simpa only [hc] using (hp₀.orderly c).symm
  have hcle : GradedLe ((cut (D := D) n).cell c.1) (C, n + 4) := c.2
  let pc := fun e : (cut (D := D) n).below ((cut (D := D) n).cell c.1) =>
    p₀ ⟨e.1, e.2.trans hcle⟩
  have hpcLaw : RespectsSemanticsBelow (cutRows sem n)
      ((cut (D := D) n).cell c.1) pc := hp₀.mono hcle
  have hag₀ (e : (cut (D := D) n).below (C, n + 4)) :
      min (p₀ e) γ = min (q (oldTarget sem n hA e.1)) γ := by
    have he : CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E e) = oldTarget sem n hA e.1 :=
      Subtype.ext (faceEquiv_val sem n hA _ hCnot le_rfl e)
    simpa only [p₀, Function.comp_apply, he] using hag (E e)
  have hl : CappedLift (cutRows sem n) (hcle.trans hCU) := by
    simpa only [hci] using hleft
  obtain ⟨u, hu, hread, hcap⟩ := CanonicalRecursiveOwnerLift.exists_owner_capped_lift
    sem n hA hp (predecessorState sem n hA hp) c.1 hc hpcLaw hqr hγ hγb
    (fun e => hag₀ ⟨e.1, e.2.trans hcle⟩) hpc
    hcover (hcle.trans hCU) hOU hOV hinter hl hright hU hV
  have huold (e : (cut (D := D) n).below (C, n + 4)) :
      u (oldTarget sem n hA e.1) = min (p₀ e) M := by
    have he : GradedLe ((cut (D := D) n).cell e.1) ((cut (D := D) n).cell c.1) := by
      rw [hci]; exact e.2
    exact hread ⟨e.1, he⟩
  have hreadPhys (e : (carrier sem n hA).below (C, n + 4)) :
      u (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = min (p e) M := by
    obtain ⟨d, rfl⟩ := E.surjective e
    have hd : CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E d) = oldTarget sem n hA d.1 :=
      Subtype.ext (faceEquiv_val sem n hA _ hCnot le_rfl d)
    rw [hd]
    exact huold d
  have hmaxPhys (e : (carrier sem n hA).below (C, n + 4))
      (he : (carrier sem n hA).grade e.1 = n + 4) : p e ≤ M := by
    obtain ⟨d, rfl⟩ := E.surjective e
    apply hmax d
    change ((carrier sem n hA).cell (E d).1).2 = n + 4 at he
    rw [faceEquiv_cell] at he
    exact he
  obtain ⟨r, hr, hrlit, hrcap, _⟩ := CanonicalRecursiveRestoration.restore
    sem n hA hp (predecessorState sem n hA hp) hb hC (Nat.le_of_succ_le hCc)
    hpr hu hM hpc.le hreadPhys hmaxPhys hcap
  exact ⟨r, hr, hrlit, hrcap⟩

end
end VaughtConjecture.Knight.CanonicalRecursiveActiveLift

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CanonicalRecursiveFullLift
section _Consolidated_007

/-! # All-cap proper-face lifting at the recursive successor grade

Bottom-cap supply first completes the actual old boundary using its two
lifting clauses, then extends through the recursive layers with exact top
decoding. Positive caps split into active and inactive prescribed owners.
No future completion or output bountifulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveFullLift
open Transform Value ExtOrd CoatomBoundaryExtension
open CanonicalRecursiveSuccessorRows CanonicalRecursiveCutPrefix CanonicalRecursiveActiveLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
variable {U V O : Finset ι × ℕ}
variable (hcover : ∀ d : Cell (cut (D := D) n),
  GradedLe ((cut (D := D) n).cell d) U ∨ GradedLe ((cut (D := D) n).cell d) V)
variable (hCU : GradedLe (C, n + 4) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
variable (hinter : ∀ d : Cell (cut (D := D) n), GradedLe ((cut (D := D) n).cell d) U →
  GradedLe ((cut (D := D) n).cell d) V → GradedLe ((cut (D := D) n).cell d) O)
variable (hleft : CappedLift (cutRows sem n) hCU) (hright : CappedLift (cutRows sem n) hOV)

include hC hCA hcover hOU hinter hleft hright in
/-- Local bottom-cap supply, not just extension of an already whole boundary.
The prescription may contain literal top. No ambient is needed. -/
theorem exists_section
    {p : (carrier sem n hA).below (C, n + 4) → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem n hA hp) (C, n + 4) p) :
    ∃ r : CanonicalRecursiveAmbient.target sem n hA → ExtOrd,
      RespectsSemanticsBelow (outputRows sem n hA hp) (A, n + 4) r ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = p e := by
  have hCnot : ¬ A ⊆ C := fun h =>
    hCA (Finset.Subset.antisymm (D.isPlan.subset_of_mem hC) h)
  let E := faceEquiv sem n hA (C, n + 4) hCnot le_rfl
  have hp₀ := pullback_respects sem n hA hp (C, n + 4) hCnot le_rfl hpr
  obtain ⟨b, hbread⟩ := CoatomBoundaryExtension.section_left
    hCU hOU hOV hinter hleft hright (p ∘ E) hp₀
  let F := GradeCutBoundary.belowEquiv D (n + 4) (A, n + 4) le_rfl
  have hu := (GradeCutBoundary.respects_iff D (n + 4) sem (A, n + 4) le_rfl _).mp
    ((b.whole_respects hcover).toBelow (A, n + 4))
  obtain ⟨r, hr, hread⟩ := CanonicalRecursiveTopSections.exists_section sem hp (n + 1) hA hu
  refine ⟨r, hr, ?_⟩
  intro e
  obtain ⟨d, rfl⟩ := E.surjective e
  let dA : (cut (D := D) n).below (A, n + 4) :=
    ⟨d.1, d.2.1.trans (D.isPlan.subset_of_mem hC), d.2.2⟩
  have hd : CellScheme.below.mono
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E d) =
      CanonicalRecursiveTopSections.boundaryTarget sem (n + 1) hA (F dA) :=
    Subtype.ext (faceEquiv_val sem n hA _ hCnot le_rfl d)
  rw [hd, hread]
  change b.whole hcover (F.symm (F dA)).1 = p (E d)
  rw [Equiv.symm_apply_apply]
  exact (b.whole_left hcover (CellScheme.below.mono hCU d)).trans
    ((b.value_left _).symm.trans (hbread d))

include hC hCA hcover hOU hinter hleft hright in
/-- All original permitted caps at the new same-grade proper-to-full pair.
The predecessor supplies only lower restoration. Old-face clauses supply
only boundary completion. Every actual successor auxiliary cap survives. -/
theorem full_lift
    (hb : CanonicalRecursiveRestoration.LowerBountiful sem n hA (predecessorState sem n hA hp))
    (hCc : n + 4 ≤ C.card)
    (hfull : ∃ c : (cut (D := D) n).below (C, n + 4),
      (cut (D := D) n).cell c.1 = (C, n + 4))
    (hU : U.2 ≤ n + 4) (hV : V.2 ≤ n + 4) :
    CappedLift (outputRows sem n hA hp)
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  intro p q γ hpr hqr hγ hag
  by_cases hγb : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := exists_section sem n hA hp hC hCA
      hcover hCU hOU hOV hinter hleft hright hpr
    exact ⟨r, hr, fun _ => by simp only [hγb, min_bot_right], hread⟩
  by_cases hactive : ∃ d : (carrier sem n hA).below (C, n + 4),
      (carrier sem n hA).grade d.1 = n + 4 ∧ γ < p d
  · obtain ⟨r, hr, hread, hcap⟩ := CanonicalRecursiveActiveLift.exists_lift
      sem n hA hp hb hC hCA hCc hfull hpr hqr hγ hγb (fun d => (hag d).symm)
      hactive hcover hCU hOU hOV hinter hleft hright hU hV
    exact ⟨r, hr, hcap, hread⟩
  · exact CanonicalRecursiveRestoration.inactive sem n hA hp
      (predecessorState sem n hA hp) hb hC (Nat.le_of_succ_le hCc) hpr hqr hγ hag
      (fun d hd => not_lt.mp (fun h => hactive ⟨d, hd, h⟩))

end
end VaughtConjecture.Knight.CanonicalRecursiveFullLift

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CanonicalRecursiveBountiful
section _Consolidated_008

/-! # Bountifulness preservation at the recursive current grade

The predecessor retains higher proper owners. Only its current grade cut is
assumed bountiful; the successor supplies bountifulness at the enlarged cut.
Every proper row and occurrence remains literal, and the constructed state
already supplies the selected-section contract. Old coatom geometry and
old-face lifting remain explicit, separate from ordered installation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveBountiful
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveSuccessorRows CanonicalRecursiveCutPrefix CanonicalRecursiveActiveLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (hb : CanonicalRecursiveRestoration.LowerBountiful sem n hA
  (predecessorState sem n hA hp))
variable (hold : CanonicalCoatomBountiful.OldLifts sem) {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
variable (hLc : n + 4 ≤ L.card) (hRc : n + 4 ≤ R.card) (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
variable (hcomplete : ∀ C ∈ D.plan, C ≠ A → n + 4 ≤ C.card →
  ∃ d : Cell D, D.cell d = (C, n + 4))

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_left {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
    (hCc : n + 4 ≤ C.card) (hCL : C ⊆ L) :
    CappedLift (outputRows sem n hA hp)
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  have cover (d : Cell (cut (D := D) n)) :
      GradedLe ((cut (D := D) n).cell d) (L, n + 4) ∨
      GradedLe ((cut (D := D) n).cell d) (R, n + 4) :=
    (hcover _ (D.scope_mem_plan _) (hp (occurrence (D := D) n d))).imp
      (fun h => ⟨h, GradeCutBoundary.grade_bound D _ d⟩)
      (fun h => ⟨h, GradeCutBoundary.grade_bound D _ d⟩)
  have left : CappedLift (cutRows sem n)
      (show GradedLe (C, n + 4) (L, n + 4) from ⟨hCL, le_rfl⟩) :=
    (GradeCutLifting.lift_iff sem (n + 4) _ le_rfl).mpr
      (hold (C, n + 4) (L, n + 4) (Plan.mem_gradedPlan.mpr ⟨hC, by omega, hCc⟩)
        (Plan.mem_gradedPlan.mpr ⟨hL, by omega, hLc⟩) hLA ⟨hCL, le_rfl⟩)
  have right : CappedLift (cutRows sem n)
      (target_le_right (U := (L, n + 4)) (V := (R, n + 4))) := by
    apply (GradeCutLifting.lift_iff sem (n + 4) _ le_rfl).mpr
    by_cases hne : (L ∩ R).Nonempty
    · exact hold _ _ (target_mem_gradedPlan hO
        (by omega : 0 < n + 4) (by omega : 0 < n + 4) hne)
        (Plan.mem_gradedPlan.mpr ⟨hR, by omega, hRc⟩) hRA target_le_right
    · let := target_empty (D := D) (U := (L, n + 4)) (V := (R, n + 4))
        (Finset.not_nonempty_iff_eq_empty.mp hne)
      exact lift_empty target_le_right
  have hfull : ∃ c : (cut (D := D) n).below (C, n + 4),
      (cut (D := D) n).cell c.1 = (C, n + 4) := by
    obtain ⟨d, hd⟩ := hcomplete C hC hCA hCc
    have hgd : D.grade d ≤ n + 4 := (congrArg Prod.snd hd).le
    let c := GradeCutBoundary.fromCell D (n + 4) d hgd
    have hc : (cut (D := D) n).cell c = (C, n + 4) := by
      change D.cell (GradeCutBoundary.toCell D (n + 4) c) = _
      rw [GradeCutBoundary.to_from, hd]
    exact ⟨⟨c, by rw [hc]; exact GradedLe.refl _⟩, hc⟩
  exact CanonicalRecursiveFullLift.full_lift sem n hA hp hC hCA cover
    ⟨hCL, le_rfl⟩ target_le_left target_le_right
    (fun d hl hr => (below_target_iff d).mpr ⟨hl, hr⟩) left right hb hCc hfull le_rfl le_rfl

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_lift {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
    (hCc : n + 4 ≤ C.card) :
    CappedLift (outputRows sem n hA hp)
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  rcases hcover C hC hCA with hl | hr
  · exact full_left sem n hA hp hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete
      hC hCA hCc hl
  · exact full_left sem n hA hp hb hold hR hL hRA hLA hRc hLc
      (Finset.inter_comm L R ▸ hO) (fun C hC hCA => (hcover C hC hCA).symm)
      hcomplete hC hCA hCc hr

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
/-- Exhaustive literal-pair ledger on the enlarged actual grade cut.
The original permitted cap is unchanged, including bottom and literal top. -/
theorem bountiful :
    (GradeCutBoundary.rows (carrier sem n hA) (n + 4) (outputRows sem n hA hp)).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (GradeCutBoundary.grade_bound (carrier sem n hA) (n + 4)) (by omega)
  intro C B i hC hB hi hCB
  change (C, i) ∈ Plan.gradedPlan (carrier sem n hA).plan at hC
  change (B, i) ∈ Plan.gradedPlan (carrier sem n hA).plan at hB
  have hc : (C, i) ∈ Plan.gradedPlan D.plan := by
    simpa only [carrier_eq_recursive, CanonicalRecursiveBoundaryTransport.plan_eq] using hC
  have hb' : (B, i) ∈ Plan.gradedPlan D.plan := by
    simpa only [carrier_eq_recursive, CanonicalRecursiveBoundaryTransport.plan_eq] using hB
  apply (GradeCutLifting.lift_iff (outputRows sem n hA hp) (n + 4) _ hi).mpr
  by_cases hil : i ≤ n + 3
  · apply CanonicalRecursiveLifting.lower_lift sem n hA hp
      (predecessorState sem n hA hp) _ hil
    apply (GradeCutLifting.lift_iff (predecessorState sem n hA hp).rows (n + 3) _ hil).mp
    apply lift_of_bountiful hb
    · change (C, i) ∈ Plan.gradedPlan (predecessor sem n hA).plan
      rw [CanonicalRecursiveBoundaryTransport.plan_eq]; exact hc
    · change (B, i) ∈ Plan.gradedPlan (predecessor sem n hA).plan
      rw [CanonicalRecursiveBoundaryTransport.plan_eq]; exact hb'
  have hik : i = n + 4 := by omega
  subst i
  by_cases hBA : B = A
  · subst B
    by_cases hCA : C = A
    · subst C; exact lift_refl
    · exact full_lift sem n hA hp hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete
        (Plan.mem_gradedPlan.mp hc).1 hCA (Plan.mem_gradedPlan.mp hc).2.2
  · apply CanonicalRecursiveBoundaryTransport.proper_lift sem hp (n + 1) hA _
      (fun h => hBA (Finset.Subset.antisymm
        (D.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hb').1) h))
    exact hold _ _ hc hb' hBA ⟨hCB, le_rfl⟩

end
end VaughtConjecture.Knight.CanonicalRecursiveBountiful

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.CanonicalRecursiveRecurrence
section _Consolidated_009

/-! # Same-contract bountifulness recurrence on the constructed stack

The semantic and selected-section data are the actual recursively constructed
state. Readiness adds consistency of the retained boundary and bountifulness
of the current grade cut. Higher proper owners are retained, not discarded.

Initialization of bountifulness on this exact recursive seed remains explicit.
An unrelated three-grade catalogue equivalence is not used to discharge it.
This is not ordered coatom installation or receiving-family realization.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveRecurrence
open Transform Value ExtOrd
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)

def Ready (m : ℕ) (hm : m + 3 ≤ A.card) : Prop :=
  sem.IsConsistent ∧
    (GradeCutBoundary.rows (CanonicalRecursiveContract.carrier sem m hm) (m + 3)
      (CanonicalRecursiveSemantics.rows sem hp m hm)).IsBountiful

variable (hold : CanonicalCoatomBountiful.OldLifts sem) {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
variable (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)

include hold hL hR hLA hRA hO hcover in
/-- One constructor preserves the identical readiness predicate at the next
grade. All selected-section fields belong to its constructed state. -/
theorem successor (n : ℕ) (hA : n + 4 ≤ A.card)
    (hready : Ready sem hp n (Nat.le_of_succ_le hA))
    (hLc : n + 4 ≤ L.card) (hRc : n + 4 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → n + 4 ≤ C.card →
      ∃ d : Cell D, D.cell d = (C, n + 4)) :
    Ready sem hp (n + 1) hA :=
  ⟨hready.1, CanonicalRecursiveBountiful.bountiful sem n hA hp hready.2 hold
    hL hR hLA hRA hLc hRc hO hcover hcomplete⟩

include hold hL hR hLA hRA hO hcover in
/-- The grade-four case is the same successor theorem. Arbitrary physical
inputs may have distinct lower values above the owner, invisible values,
and literal top; none is excluded by readiness. -/
theorem grade_four (hA : 4 ≤ A.card)
    (hready : Ready sem hp 0 (Nat.le_of_succ_le hA))
    (hLc : 4 ≤ L.card) (hRc : 4 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → 4 ≤ C.card →
      ∃ d : Cell D, D.cell d = (C, 4)) :
    Ready sem hp 1 hA :=
  successor sem hp hold hL hR hLA hRA hO hcover 0 hA hready hLc hRc hcomplete

include hold hL hR hLA hRA hO hcover in
/-- Finite grade iteration, conditional on readiness of the actual seed.
The fixed coatom sizes bound this iteration; it is not arbitrary request or
stage iteration and does not manufacture initial bountifulness. -/
theorem iterate (n : ℕ) (hA : n + 3 ≤ A.card)
    (hseed : Ready sem hp 0 (by omega : 3 ≤ A.card))
    (hLc : n + 3 ≤ L.card) (hRc : n + 3 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ n + 3 →
      ∃ d : Cell D, D.cell d = (C, i)) :
    Ready sem hp n hA := by
  induction n with
  | zero => exact hseed
  | succ n ih =>
    have ha : n + 3 ≤ A.card := Nat.le_of_succ_le hA
    have hl : n + 3 ≤ L.card := Nat.le_of_succ_le hLc
    have hr : n + 3 ≤ R.card := Nat.le_of_succ_le hRc
    have hs := ih ha hseed hl hr
      (fun C hC hCA i hi hic hin => hcomplete C hC hCA i hi hic (by omega))
    exact successor sem hp hold hL hR hLA hRA hO hcover n hA hs hLc hRc
      (fun C hC hCA hic => hcomplete C hC hCA (n + 4) (by omega) hic le_rfl)

theorem consistent {n : ℕ} {hA : n + 3 ≤ A.card} (h : Ready sem hp n hA) :
    (CanonicalRecursiveSemantics.rows sem hp n hA).IsConsistent :=
  CanonicalRecursiveSemantics.consistent sem hp h.1 n hA

end
end VaughtConjecture.Knight.CanonicalRecursiveRecurrence

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.CanonicalSeedAmbient
section _Consolidated_010

/-! # Arbitrary ambient extraction on the recursive seed

Actual availability chooses a source row; its clipped locality witness reads
the entire target-local cap vector. No canonical-ambient hypothesis or supplied
serving controller is used. Higher proper owners outside the target stay in
the carrier without entering this domain.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalSeedAmbient

open Transform Value ExtOrd SourcePrefixRows CanonicalRecursiveSeedRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

private def seed : Profile sem :=
  CanonicalRecursiveInventory.encode sem 0 (p := fun _ => ⊥)
    ((RespectsSemantics.bot sem).toBelow (A, 3)) (fun _ => bot_ne_top)

abbrev target := (carrier sem hA).below (A, 3)

/-- An arbitrary active ambient has a genuine source-family representation
at the original cap, with a constructed first reaching grid cut. -/
theorem exists_capped_source {q : target sem hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem hA hp) (A, 3) q)
    (d : target sem hA)
    (hd : (carrier sem hA).grade d.1 = 3)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hb : γ ≠ ⊥) (hactive : γ ≤ q d) :
    ∃ (a : Profile sem) (τ : ExtOrd → ExtOrd) (h : ExtOrd),
      Witness (gTop 3) τ ∧ (∀ x, τ x ≤ γ) ∧
      τ (ceiling (D := D)) = γ ∧
      h ∈ grid (D := D) ∧ SelfVis 3 h ∧ ⊥ < h ∧
      h ≤ ceiling (D := D) ∧ τ h = γ ∧
      (∀ z ∈ grid (D := D), z < h → τ z < γ) ∧
      (∀ x : target sem hA,
        τ (source sem hA hp a x.1) = min (q x) γ) ∧
      RespectsSemanticsBelow (rows sem hA hp) (A, 3)
        (fun x => τ (source sem hA hp a x.1)) := by
  let F := data sem hA hp
  obtain ⟨c, τ, _, hτ, hbound, hC, hread⟩ := ScopedSourcePrefixAmbient.exists_active_source F
    (controller sem hA (seed sem)) hq d hd hγ hactive
  let a := member sem hA hp c
  have ha : controller sem hA a = c :=
    (controllerEquiv sem hA hp).apply_symm_apply c
  have hr (x : target sem hA) :
      τ (source sem hA hp a x.1) = min (q x) γ := by
    change τ (F.profile (controller sem hA a) x.1) = _
    rw [ha]
    exact hread x
  obtain ⟨h, hh, hv, hpos, hc, he, hm⟩ :=
    ScopedSourcePrefixAmbient.exists_first_cut F hτ hb hbound hC
  refine ⟨a, τ, h, hτ, hbound, hC, hh, hv, hpos, hc, he, hm, hr, ?_⟩
  have hf : (fun x : target sem hA =>
      τ (source sem hA hp a x.1)) =
      (fun x => min (q x) γ) := funext hr
  rw [hf]
  exact hq.cap hγ

/-- Cap agreement with a prescribed owner above the cap supplies activation.
This uses the actual inclusion of the prescribed lower domain. -/
theorem prescribed_owner_active {CI : Finset ι × ℕ} (hCI : GradedLe CI (A, 3))
    {p : (carrier sem hA).below CI → ExtOrd}
    {q : target sem hA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ x : (carrier sem hA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (carrier sem hA).below CI) (hpd : γ < p d) :
    γ ≤ q ⟨d.1, d.2.trans hCI⟩ :=
  (AmbientGradeCharts.cap_reaches_iff (hag d)).mp hpd.le

/-- Source extraction for an active prescribed owner, at the original cap.
Literal restoration above that cap is not asserted here. -/
theorem exists_source_of_prescribed_owner {CI : Finset ι × ℕ}
    (hCI : GradedLe CI (A, 3))
    {p : (carrier sem hA).below CI → ExtOrd}
    {q : target sem hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem hA hp) (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hb : γ ≠ ⊥)
    (hag : ∀ x : (carrier sem hA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (carrier sem hA).below CI)
    (hd : (carrier sem hA).grade d.1 = 3) (hpd : γ < p d) :
    ∃ (a : Profile sem) (τ : ExtOrd → ExtOrd),
      Witness (gTop 3) τ ∧ (∀ x, τ x ≤ γ) ∧
      (∀ x : target sem hA,
        τ (source sem hA hp a x.1) = min (q x) γ) ∧
      (∀ x : (carrier sem hA).below CI,
        τ (source sem hA hp a x.1) = min (p x) γ) ∧
      RespectsSemanticsBelow (rows sem hA hp) (A, 3)
        (fun x => τ (source sem hA hp a x.1)) := by
  have hactive := prescribed_owner_active sem hA hCI hag d hpd
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hr, hl⟩ :=
    exists_capped_source sem hA hp hq
      ⟨d.1, d.2.trans hCI⟩ hd hγ hb hactive
  refine ⟨a, τ, hτ, hbound, hr, ?_, hl⟩
  intro x
  exact (hr ⟨x.1, x.2.trans hCI⟩).trans (hag x).symm

end
end VaughtConjecture.Knight.CanonicalSeedAmbient

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.CanonicalSeedCutPrefix
section _Consolidated_011

/-! # Current-boundary repair with the complete persistent field inventory

Only the actual grade cut participates in old-face completion. Every other
original field is retained before normalization, so controller caps continue
to refer to the same full inventory.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedCutPrefix
open Transform Value ExtOrd CanonicalRecursiveSeedRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev cut := GradeCutBoundary.scheme D 3
abbrev cutRows := GradeCutBoundary.rows D 3 sem
abbrev occurrence := GradeCutBoundary.toCell D 3

def oldTarget (d : Cell (cut (D := D))) : CanonicalSeedAmbient.target sem hA :=
  ⟨boundary sem hA (occurrence (D := D) d), by
    have he : (carrier sem hA).cell (boundary sem hA (occurrence (D := D) d)) =
        D.cell (occurrence (D := D) d) :=
      CanonicalRecursiveInventory.boundary_cell sem 3 hA _
    rw [he]
    exact ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), GradeCutBoundary.grade_bound D _ d⟩⟩

theorem oldTarget_cell (d : Cell (cut (D := D))) :
    (carrier sem hA).cell (oldTarget sem hA d).1 = (cut (D := D)).cell d :=
  CanonicalRecursiveInventory.boundary_cell sem 3 hA _

theorem exists_section (a : Profile sem)
    {p : Cell (cut (D := D)) → ExtOrd} (hpr : RespectsSemantics (cutRows sem) p)
    (ht : ∀ d, p d ≠ ⊤) {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val (occurrence (D := D) d)) (CanonicalPairedInverse.grid 3 B) =
      min (p d) (CanonicalPairedInverse.grid 3 B)) :
    ∃ r : Cell (carrier sem hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hp) (A, 3) (fun d => r d.1) ∧
      (∀ d, r (oldTarget sem hA d).1 = p d) ∧
      ∀ d, min (r d) (CanonicalPairedInverse.grid 3 B) =
        min (source sem hA hp a d) (CanonicalPairedInverse.grid 3 B) := by
  classical
  let occ := occurrence (D := D)
  let v := Function.extend occ p a.val
  have hv (d) : v (occ d) = p d := occ.injective.extend_apply p a.val d
  have hvp : RespectsSemantics (cutRows sem) (v ∘ occ) := by
    simpa only [Function.comp_def, hv] using hpr
  have hl := (GradeCutBoundary.respects_iff D 3 sem (A, 3) le_rfl _).mp
    (hvp.toBelow (A, 3))
  have hvl : RespectsSemanticsBelow sem (A, 3) (fun d => v d.1) := by
    convert hl using 1
    funext d
    exact (congrArg v (congrArg Subtype.val
      ((GradeCutBoundary.belowEquiv D 3 (A, 3) le_rfl).apply_symm_apply d))).symm
  have hvt : ∀ x, v x ≠ ⊤ := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact ht d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
      exact a.property.2.2 x
  have hva : ∀ x, min (a.val x) (CanonicalPairedInverse.grid 3 B) =
      min (v x) (CanonicalPairedInverse.grid 3 B) := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact hag d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
  obtain ⟨r, hr, hread, hcap⟩ :=
    CanonicalSeedPrefix.exists_section sem hA hp a hvl hvt hB hva
  exact ⟨r, hr, fun d => (hread (occ d)).trans (hv d), hcap⟩

end
end VaughtConjecture.Knight.CanonicalSeedCutPrefix

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.CanonicalSeedOwnerLift
section _Consolidated_012

/-! # Constructed active-owner capped lifting on the recursive seed

Owner alignment and old-face completion run on the current boundary cut.
The complete persistent field inventory is retained before recursive prefix
completion. Arbitrary target-local ambient caps survive at every coordinate.
Literal lower restoration is the next composition step.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedOwnerLift
open Transform Value ExtOrd SharpWitnessComposition CoatomBoundaryExtension
open CanonicalRecursiveSeedRows CanonicalSeedCutPrefix
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

theorem exists_owner_capped_lift
    (c : Cell (cut (D := D))) (hc : (cut (D := D)).grade c = 3)
    {p : (cut (D := D)).below ((cut (D := D)).cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow (cutRows sem) ((cut (D := D)).cell c) p)
    {q : CanonicalSeedAmbient.target sem hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem hA hproper) (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e, min (p e) γ = min (q (oldTarget sem hA e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell (cut (D := D)),
      GradedLe ((cut (D := D)).cell d) U ∨ GradedLe ((cut (D := D)).cell d) V)
    (hcU : GradedLe ((cut (D := D)).cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell (cut (D := D)), GradedLe ((cut (D := D)).cell d) U →
      GradedLe ((cut (D := D)).cell d) V → GradedLe ((cut (D := D)).cell d) O)
    (hleft : CappedLift (cutRows sem) hcU) (hright : CappedLift (cutRows sem) hOV)
    (hU : U.2 ≤ 3) (hV : V.2 ≤ 3) :
    ∃ r : CanonicalSeedAmbient.target sem hA → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hproper) (A, 3) r ∧
      (∀ e, r (oldTarget sem hA e.1) = min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  classical
  let _ := Fintype.ofFinite ((cut (D := D)).below ((cut (D := D)).cell c))
  let F := data sem hA hproper
  let M := p ⟨c, GradedLe.refl _⟩
  let pp := fun e => min (p e) M
  have hactive : γ ≤ q (oldTarget sem hA c) :=
    (AmbientGradeCharts.cap_reaches_iff (hag ⟨c, GradedLe.refl _⟩)).mp hpc.le
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hambient, _⟩ :=
    CanonicalSeedAmbient.exists_capped_source sem hA hproper hq
      (oldTarget sem hA c) ((congrArg Prod.snd (oldTarget_cell sem hA c)).trans hc)
      hγ hγb hactive
  have hface (e : (cut (D := D)).below ((cut (D := D)).cell c)) :
      τ (a.val (occurrence (D := D) e.1)) = min (p e) γ := by
    have he := hambient (oldTarget sem hA e.1)
    change τ (source sem hA hproper a
      (boundary sem hA (occurrence (D := D) e.1))) = _ at he
    rw [source_boundary] at he
    exact he.trans (hag e).symm
  have H := CanonicalOwnerBoundary.exists_completion (sem := cutRows sem) (a := a.val) c
    (by simpa only [hc] using a.property.2) (occurrence (D := D)) a.property.1 hp
    hcover hcU hOU hOV hinter hleft hright
    (by simpa only [hc] using hU) (by simpa only [hc] using hV)
    (by simpa only [hc] using hτ) (by simpa only [hc] using hγ)
    (bot_lt_iff_ne_bot.mpr hγb) hbound hface hpc
  simp only [hc] at H
  obtain ⟨h, ρ, δ, u, _, _, ⟨B, hB, hBeq⟩, hρ, hγδ, hδM, hδvis,
      hρh, hu, hucap, huface, _, hread, hretune⟩ := H
  let tail := 2 * Fintype.card (Cell D) + 1
  have hroom : h < ofOrd (Ordinal.omega0 * tail) := by
    rw [hBeq]
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul
      (Nat.cast_lt.mpr (by dsimp [tail]; omega)) _)
  let S := RelativePrefixEncoding.inventory pp δ
  let T := S.card + tail
  let C := CanonicalPairedInverse.grid 3 (T + 1)
  have hC : SelfVis 3 C := CanonicalPairedInverse.grid_visible 3 (T + 1)
  have hhC : h ≤ C := hroom.le.trans (ofOrd_le_ofOrd.mpr (le_trans
    (by gcongr; dsimp [T]; omega) le_self_add))
  have hfC (e : (cut (D := D)).below ((cut (D := D)).cell c)) : u e.1 ≤ C := by
    rw [huface]
    change AlignedCutEncoding.encode (fun e => a.val (occurrence (D := D) e.1))
      pp 3 tail h δ e ≤ C
    by_cases he : pp e ≤ δ
    · rw [AlignedCutEncoding.encode_of_le _ _ _ _ _ _ e he]
      exact (min_le_right _ _).trans hhC
    · rw [AlignedCutEncoding.encode_of_gt _ _ hroom e (not_le.mp he)]
      rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem S (3) tail
          (pp e)) with hb | ⟨b, n, hb, _, he⟩
      · rw [hb]; exact bot_le
      · rw [he]
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (by dsimp [T]; omega)) n).le.trans le_self_add)
  let v : Cell (cut (D := D)) → ExtOrd := fun d => min (u d) C
  have hv : RespectsSemantics (cutRows sem) v :=
    ((hu.toBelow (A, 3)).cap hC).toRespects
      (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _),
        GradeCutBoundary.grade_bound D 3 d⟩)
  have hvt : ∀ d, v d ≠ ⊤ := by
    intro d hd
    change min (u d) C = ⊤ at hd
    exact ofOrd_ne_top _ (top_le_iff.mp (hd ▸ min_le_right (u d) C))
  have hvcap (d : Cell (cut (D := D))) :
      min (v d) h = min (a.val (occurrence (D := D) d)) h := by
    dsimp only [v]
    rw [min_assoc, min_eq_right hhC]
    exact hucap d
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalSeedCutPrefix.exists_section
    sem hA hproper a hv hvt (hB.trans (Nat.le_succ _))
    (fun d => by rw [← hBeq]; exact (hvcap d).symm)
  have hwcap' (d) : min (w d) h = min (source sem hA hproper a d) h := by
    rw [hBeq]
    exact hwcap d
  apply RetunedCutDecoding.decode_lift
    (fun d => source sem hA hproper a d.1)
    pp (fun e => oldTarget sem hA e.1)
    (F.profile_respects (controller sem hA a))
    hw hq (fun d => d.2.2) hρ hδvis hγb hγδ hroom hρh.ge
    (fun d => hwcap' d.1)
  · intro d
    exact (hretune _ (source_short sem hA hproper a d.1)).trans
      ((min_eq_left (hbound _)).trans (hambient d))
  · intro e
    change min (pp e) δ = min (ρ (source sem hA hproper a
      (boundary sem hA (occurrence (D := D) e.1)))) δ
    rw [source_boundary]
    dsimp only [pp]
    rw [min_assoc, min_eq_right hδM]
    exact hread e
  · intro e
    have hs : ((fun d => source sem hA hproper a d.1) ∘
        fun e : (cut (D := D)).below ((cut (D := D)).cell c) => oldTarget sem hA e.1) =
        fun e => a.val (occurrence (D := D) e.1) := by
      funext e
      exact source_boundary sem hA hproper a (occurrence (D := D) e.1)
    rw [hs]
    change w (oldTarget sem hA e.1).1 = _
    rw [hwold, show v e.1 = u e.1 from min_eq_left (hfC e), huface]

end
end VaughtConjecture.Knight.CanonicalSeedOwnerLift

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.CanonicalSeedActiveLift
section _Consolidated_013

/-! # Literal active-owner lifting on the recursive seed

The prescription and ambient are arbitrary lawful physical sections. A maximal
prescribed owner is constructed by availability. Old-face lifting constructs
the coded boundary repair; predecessor bountifulness restores the complete
lower prescription, including distinct values above the owner and literal top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedActiveLift
open Transform Value ExtOrd CoatomBoundaryExtension
open CanonicalRecursiveSeedRows CanonicalSeedCutPrefix
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev outputRows := rows sem hA hp

def faceEquiv (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ 3) :
    (cut (D := D)).below J ≃ (carrier sem hA).below J :=
  (GradeCutBoundary.belowEquiv D 3 J hj).trans
    (CanonicalRecursiveBoundaryTransport.properEquiv sem 0 hA J hJ)

theorem faceEquiv_val (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ 3)
    (d : (cut (D := D)).below J) :
    (faceEquiv sem hA J hJ hj d).1 = (oldTarget sem hA d.1).1 :=
  CanonicalRecursiveBoundaryTransport.properEquiv_val sem 0 hA J hJ _

theorem faceEquiv_cell (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ 3)
    (d : (cut (D := D)).below J) :
    (carrier sem hA).cell (faceEquiv sem hA J hJ hj d).1 =
      (cut (D := D)).cell d.1 := by
  rw [faceEquiv_val, oldTarget_cell]

theorem pullback_respects (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ 3)
    {p : (carrier sem hA).below J → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem hA hp) J p) :
    RespectsSemanticsBelow (cutRows sem) J (p ∘ faceEquiv sem hA J hJ hj) :=
  GradeCutBoundary.pullback_respects D 3 sem hj
    (CanonicalRecursiveBoundaryTransport.pullback_respects sem hp 0 hA J hJ hpr)

/-- Active seed branch. Every auxiliary cap is retained. The only lifting
inputs concern the actual predecessor and the two old boundary faces. -/
theorem exists_lift
    (hb : CanonicalSeedRestoration.LowerBountiful sem hA hp)
    {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A) (hCc : 3 ≤ C.card)
    (hfull : ∃ c : (cut (D := D)).below (C, 3),
      (cut (D := D)).cell c.1 = (C, 3))
    {p : (carrier sem hA).below (C, 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem hA hp) (C, 3) p)
    {q : CanonicalSeedAmbient.target sem hA → ExtOrd}
    (hqr : RespectsSemanticsBelow (outputRows sem hA hp) (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e, min (p e) γ = min (q (CellScheme.below.mono
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e)) γ)
    (hactive : ∃ d : (carrier sem hA).below (C, 3),
      (carrier sem hA).grade d.1 = 3 ∧ γ < p d)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell (cut (D := D)),
      GradedLe ((cut (D := D)).cell d) U ∨ GradedLe ((cut (D := D)).cell d) V)
    (hCU : GradedLe (C, 3) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell (cut (D := D)), GradedLe ((cut (D := D)).cell d) U →
      GradedLe ((cut (D := D)).cell d) V → GradedLe ((cut (D := D)).cell d) O)
    (hleft : CappedLift (cutRows sem) hCU) (hright : CappedLift (cutRows sem) hOV)
    (hU : U.2 ≤ 3) (hV : V.2 ≤ 3) :
    ∃ r : CanonicalSeedAmbient.target sem hA → ExtOrd,
      RespectsSemanticsBelow (outputRows sem hA hp) (A, 3) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  have hCnot : ¬ A ⊆ C := fun h =>
    hCA (Finset.Subset.antisymm (D.isPlan.subset_of_mem hC) h)
  let E := faceEquiv sem hA (C, 3) hCnot le_rfl
  let p₀ := p ∘ E
  have hp₀ := pullback_respects sem hA hp (C, 3) hCnot le_rfl hpr
  obtain ⟨c, hci, hmax⟩ := AmbientGradeCharts.exists_maximizer hp₀ hfull
  let M := p₀ c
  have hpc : γ < M := by
    obtain ⟨d, hd, hpd⟩ := hactive
    obtain ⟨e, rfl⟩ := E.surjective d
    have he : (cut (D := D)).grade e.1 = 3 := by
      change ((carrier sem hA).cell (E e).1).2 = 3 at hd
      rw [faceEquiv_cell] at hd
      exact hd
    exact hpd.trans_le (hmax e he)
  have hc : (cut (D := D)).grade c.1 = 3 := congrArg Prod.snd hci
  have hM : SelfVis 3 M := by simpa only [hc] using (hp₀.orderly c).symm
  have hcle : GradedLe ((cut (D := D)).cell c.1) (C, 3) := c.2
  let pc := fun e : (cut (D := D)).below ((cut (D := D)).cell c.1) =>
    p₀ ⟨e.1, e.2.trans hcle⟩
  have hpcLaw : RespectsSemanticsBelow (cutRows sem)
      ((cut (D := D)).cell c.1) pc := hp₀.mono hcle
  have hag₀ (e : (cut (D := D)).below (C, 3)) :
      min (p₀ e) γ = min (q (oldTarget sem hA e.1)) γ := by
    have he : CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E e) = oldTarget sem hA e.1 :=
      Subtype.ext (faceEquiv_val sem hA _ hCnot le_rfl e)
    simpa only [p₀, Function.comp_apply, he] using hag (E e)
  have hl : CappedLift (cutRows sem) (hcle.trans hCU) := by
    simpa only [hci] using hleft
  obtain ⟨u, hu, hread, hcap⟩ := CanonicalSeedOwnerLift.exists_owner_capped_lift
    sem hA hp  c.1 hc hpcLaw hqr hγ hγb
    (fun e => hag₀ ⟨e.1, e.2.trans hcle⟩) hpc
    hcover (hcle.trans hCU) hOU hOV hinter hl hright hU hV
  have huold (e : (cut (D := D)).below (C, 3)) :
      u (oldTarget sem hA e.1) = min (p₀ e) M := by
    have he : GradedLe ((cut (D := D)).cell e.1) ((cut (D := D)).cell c.1) := by
      rw [hci]; exact e.2
    exact hread ⟨e.1, he⟩
  have hreadPhys (e : (carrier sem hA).below (C, 3)) :
      u (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = min (p e) M := by
    obtain ⟨d, rfl⟩ := E.surjective e
    have hd : CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E d) = oldTarget sem hA d.1 :=
      Subtype.ext (faceEquiv_val sem hA _ hCnot le_rfl d)
    rw [hd]
    exact huold d
  have hmaxPhys (e : (carrier sem hA).below (C, 3))
      (he : (carrier sem hA).grade e.1 = 3) : p e ≤ M := by
    obtain ⟨d, rfl⟩ := E.surjective e
    apply hmax d
    change ((carrier sem hA).cell (E d).1).2 = 3 at he
    rw [faceEquiv_cell] at he
    exact he
  obtain ⟨r, hr, hrlit, hrcap, _⟩ := CanonicalSeedRestoration.restore
    sem hA hp  hb hC (Nat.le_of_succ_le hCc)
    hpr hu hM hpc.le hreadPhys hmaxPhys hcap
  exact ⟨r, hr, hrlit, hrcap⟩

end
end VaughtConjecture.Knight.CanonicalSeedActiveLift

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.CanonicalSeedFullLift
section _Consolidated_014

/-! # All-cap proper-face lifting at the recursive seed grade

Bottom-cap supply first completes the actual old boundary using its two
lifting clauses, then extends through the recursive layers with exact top
decoding. Positive caps split into active and inactive prescribed owners.
No future completion or output bountifulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedFullLift
open Transform Value ExtOrd CoatomBoundaryExtension
open CanonicalRecursiveSeedRows CanonicalSeedCutPrefix CanonicalSeedActiveLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
variable {U V O : Finset ι × ℕ}
variable (hcover : ∀ d : Cell (cut (D := D)),
  GradedLe ((cut (D := D)).cell d) U ∨ GradedLe ((cut (D := D)).cell d) V)
variable (hCU : GradedLe (C, 3) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
variable (hinter : ∀ d : Cell (cut (D := D)), GradedLe ((cut (D := D)).cell d) U →
  GradedLe ((cut (D := D)).cell d) V → GradedLe ((cut (D := D)).cell d) O)
variable (hleft : CappedLift (cutRows sem) hCU) (hright : CappedLift (cutRows sem) hOV)

include hC hCA hcover hOU hinter hleft hright in
/-- Local bottom-cap supply, not just extension of an already whole boundary.
The prescription may contain literal top. No ambient is needed. -/
theorem exists_section
    {p : (carrier sem hA).below (C, 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem hA hp) (C, 3) p) :
    ∃ r : CanonicalSeedAmbient.target sem hA → ExtOrd,
      RespectsSemanticsBelow (outputRows sem hA hp) (A, 3) r ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = p e := by
  have hCnot : ¬ A ⊆ C := fun h =>
    hCA (Finset.Subset.antisymm (D.isPlan.subset_of_mem hC) h)
  let E := faceEquiv sem hA (C, 3) hCnot le_rfl
  have hp₀ := pullback_respects sem hA hp (C, 3) hCnot le_rfl hpr
  obtain ⟨b, hbread⟩ := CoatomBoundaryExtension.section_left
    hCU hOU hOV hinter hleft hright (p ∘ E) hp₀
  let F := GradeCutBoundary.belowEquiv D 3 (A, 3) le_rfl
  have hu := (GradeCutBoundary.respects_iff D 3 sem (A, 3) le_rfl _).mp
    ((b.whole_respects hcover).toBelow (A, 3))
  obtain ⟨r, hr, hread⟩ := CanonicalRecursiveTopSections.exists_section sem hp 0 hA hu
  refine ⟨r, hr, ?_⟩
  intro e
  obtain ⟨d, rfl⟩ := E.surjective e
  let dA : (cut (D := D)).below (A, 3) :=
    ⟨d.1, d.2.1.trans (D.isPlan.subset_of_mem hC), d.2.2⟩
  have hd : CellScheme.below.mono
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E d) =
      CanonicalRecursiveTopSections.boundaryTarget sem 0 hA (F dA) :=
    Subtype.ext (faceEquiv_val sem hA _ hCnot le_rfl d)
  rw [hd, hread]
  change b.whole hcover (F.symm (F dA)).1 = p (E d)
  rw [Equiv.symm_apply_apply]
  exact (b.whole_left hcover (CellScheme.below.mono hCU d)).trans
    ((b.value_left _).symm.trans (hbread d))

include hC hCA hcover hOU hinter hleft hright in
/-- All original permitted caps at the new same-grade proper-to-full pair.
The predecessor supplies only lower restoration. Old-face clauses supply
only boundary completion. Every actual successor auxiliary cap survives. -/
theorem full_lift
    (hb : CanonicalSeedRestoration.LowerBountiful sem hA hp)
    (hCc : 3 ≤ C.card)
    (hfull : ∃ c : (cut (D := D)).below (C, 3),
      (cut (D := D)).cell c.1 = (C, 3))
    (hU : U.2 ≤ 3) (hV : V.2 ≤ 3) :
    CappedLift (outputRows sem hA hp)
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  intro p q γ hpr hqr hγ hag
  by_cases hγb : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := exists_section sem hA hp hC hCA
      hcover hCU hOU hOV hinter hleft hright hpr
    exact ⟨r, hr, fun _ => by simp only [hγb, min_bot_right], hread⟩
  by_cases hactive : ∃ d : (carrier sem hA).below (C, 3),
      (carrier sem hA).grade d.1 = 3 ∧ γ < p d
  · obtain ⟨r, hr, hread, hcap⟩ := CanonicalSeedActiveLift.exists_lift
      sem hA hp hb hC hCA hCc hfull hpr hqr hγ hγb (fun d => (hag d).symm)
      hactive hcover hCU hOU hOV hinter hleft hright hU hV
    exact ⟨r, hr, hcap, hread⟩
  · exact CanonicalSeedRestoration.inactive sem hA hp
       hb hC (Nat.le_of_succ_le hCc) hpr hqr hγ hag
      (fun d hd => not_lt.mp (fun h => hactive ⟨d, hd, h⟩))

end
end VaughtConjecture.Knight.CanonicalSeedFullLift

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.CanonicalSeedBountiful
section _Consolidated_015

/-! # Bountifulness of the actual recursive grade-three seed

The predecessor retains higher proper owners. Only its current grade cut is
supplied by the proved lower-pair theorem at initialization; this layer supplies
bountifulness at the grade-three cut.
Every proper row and occurrence remains literal, and the constructed state
already supplies the selected-section contract. Old coatom geometry and
old-face lifting remain explicit, separate from ordered installation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedBountiful
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveSeedRows CanonicalSeedCutPrefix CanonicalSeedActiveLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (hb : CanonicalSeedRestoration.LowerBountiful sem hA hp)
variable (hold : CanonicalCoatomBountiful.OldLifts sem) {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
variable (hLc : 3 ≤ L.card) (hRc : 3 ≤ R.card) (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
variable (hcomplete : ∀ C ∈ D.plan, C ≠ A → 3 ≤ C.card →
  ∃ d : Cell D, D.cell d = (C, 3))

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_left {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
    (hCc : 3 ≤ C.card) (hCL : C ⊆ L) :
    CappedLift (outputRows sem hA hp)
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  have cover (d : Cell (cut (D := D))) :
      GradedLe ((cut (D := D)).cell d) (L, 3) ∨
      GradedLe ((cut (D := D)).cell d) (R, 3) :=
    (hcover _ (D.scope_mem_plan _) (hp (occurrence (D := D) d))).imp
      (fun h => ⟨h, GradeCutBoundary.grade_bound D _ d⟩)
      (fun h => ⟨h, GradeCutBoundary.grade_bound D _ d⟩)
  have left : CappedLift (cutRows sem)
      (show GradedLe (C, 3) (L, 3) from ⟨hCL, le_rfl⟩) :=
    (GradeCutLifting.lift_iff sem 3 _ le_rfl).mpr
      (hold (C, 3) (L, 3) (Plan.mem_gradedPlan.mpr ⟨hC, by omega, hCc⟩)
        (Plan.mem_gradedPlan.mpr ⟨hL, by omega, hLc⟩) hLA ⟨hCL, le_rfl⟩)
  have right : CappedLift (cutRows sem)
      (target_le_right (U := (L, 3)) (V := (R, 3))) := by
    apply (GradeCutLifting.lift_iff sem 3 _ le_rfl).mpr
    by_cases hne : (L ∩ R).Nonempty
    · exact hold _ _ (target_mem_gradedPlan hO
        (by omega : 0 < 3) (by omega : 0 < 3) hne)
        (Plan.mem_gradedPlan.mpr ⟨hR, by omega, hRc⟩) hRA target_le_right
    · let := target_empty (D := D) (U := (L, 3)) (V := (R, 3))
        (Finset.not_nonempty_iff_eq_empty.mp hne)
      exact lift_empty target_le_right
  have hfull : ∃ c : (cut (D := D)).below (C, 3),
      (cut (D := D)).cell c.1 = (C, 3) := by
    obtain ⟨d, hd⟩ := hcomplete C hC hCA hCc
    have hgd : D.grade d ≤ 3 := (congrArg Prod.snd hd).le
    let c := GradeCutBoundary.fromCell D 3 d hgd
    have hc : (cut (D := D)).cell c = (C, 3) := by
      change D.cell (GradeCutBoundary.toCell D 3 c) = _
      rw [GradeCutBoundary.to_from, hd]
    exact ⟨⟨c, by rw [hc]; exact GradedLe.refl _⟩, hc⟩
  exact CanonicalSeedFullLift.full_lift sem hA hp hC hCA cover
    ⟨hCL, le_rfl⟩ target_le_left target_le_right
    (fun d hl hr => (below_target_iff d).mpr ⟨hl, hr⟩) left right hb hCc hfull le_rfl le_rfl

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_lift {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
    (hCc : 3 ≤ C.card) :
    CappedLift (outputRows sem hA hp)
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  rcases hcover C hC hCA with hl | hr
  · exact full_left sem hA hp hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete
      hC hCA hCc hl
  · exact full_left sem hA hp hb hold hR hL hRA hLA hRc hLc
      (Finset.inter_comm L R ▸ hO) (fun C hC hCA => (hcover C hC hCA).symm)
      hcomplete hC hCA hCc hr

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
/-- Exhaustive literal-pair ledger on the enlarged actual grade cut.
The original permitted cap is unchanged, including bottom and literal top. -/
theorem bountiful :
    (GradeCutBoundary.rows (carrier sem hA) 3 (outputRows sem hA hp)).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (GradeCutBoundary.grade_bound (carrier sem hA) 3) (by omega)
  intro C B i hC hB hi hCB
  change (C, i) ∈ Plan.gradedPlan (carrier sem hA).plan at hC
  change (B, i) ∈ Plan.gradedPlan (carrier sem hA).plan at hB
  have hc : (C, i) ∈ Plan.gradedPlan D.plan := by
    simpa only [carrier_eq_recursive, CanonicalRecursiveBoundaryTransport.plan_eq] using hC
  have hb' : (B, i) ∈ Plan.gradedPlan D.plan := by
    simpa only [carrier_eq_recursive, CanonicalRecursiveBoundaryTransport.plan_eq] using hB
  apply (GradeCutLifting.lift_iff (outputRows sem hA hp) 3 _ hi).mpr
  by_cases hil : i ≤ 2
  · apply CanonicalSeedLifting.lower_lift sem hA hp
      _ hil
    apply (GradeCutLifting.lift_iff (predecessorRows sem hA hp) 2 _ hil).mp
    apply lift_of_bountiful hb
    · change (C, i) ∈ Plan.gradedPlan D.plan
      exact hc
    · change (B, i) ∈ Plan.gradedPlan D.plan
      exact hb'
  have hik : i = 3 := by omega
  subst i
  by_cases hBA : B = A
  · subst B
    by_cases hCA : C = A
    · subst C; exact lift_refl
    · exact full_lift sem hA hp hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete
        (Plan.mem_gradedPlan.mp hc).1 hCA (Plan.mem_gradedPlan.mp hc).2.2
  · apply CanonicalRecursiveBoundaryTransport.proper_lift sem hp 0 hA _
      (fun h => hBA (Finset.Subset.antisymm
        (D.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hb').1) h))
    exact hold _ _ hc hb' hBA ⟨hCB, le_rfl⟩

end
end VaughtConjecture.Knight.CanonicalSeedBountiful

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.CanonicalRecursiveInitialized
section _Consolidated_016

/-! # Initialized bountiful grade recursion on the actual canonical rows

Seed lifting is proved directly on its complete persistent inventory. The
banked lower-pair theorem supplies restoration; no equivalence of catalogues
is used to import three-grade bountifulness. The established successor then
iterates from this constructed base, within the explicit old-coatom bounds.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveInitialized
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveRecurrence
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (hs : sem.IsConsistent) (hold : CanonicalCoatomBountiful.OldLifts sem)
variable {L R : Finset ι} (hL : L ∈ D.plan) (hR : R ∈ D.plan)
variable (hLA : L ≠ A) (hRA : R ≠ A) (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)

include hs hold hL hR hLA hRA hO hcover in
/-- Initialization on the exact recursive seed, including every actual
controller cap and retained higher proper occurrence. -/
theorem seed_ready (hA : 3 ≤ A.card) (hLc : 3 ≤ L.card) (hRc : 3 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ 3 →
      ∃ d : Cell D, D.cell d = (C, i)) : Ready sem hp 0 hA := by
  have hb := CanonicalSeedLifting.predecessor_bountiful sem hA hp hold
    hL hR hLA hRA (Nat.le_of_succ_le hLc) (Nat.le_of_succ_le hRc) hO hcover
    (fun C hC hCA i hi hic hi2 => hcomplete C hC hCA i hi hic (by omega))
  exact ⟨hs, CanonicalSeedBountiful.bountiful sem hA hp hb hold
    hL hR hLA hRA hLc hRc hO hcover
    (fun C hC hCA hc => hcomplete C hC hCA 3 (by decide) hc le_rfl)⟩

include hs hold hL hR hLA hRA hO hcover in
/-- Finite grade iteration with no supplied seed-readiness premise. The rows
are those of the one recursive constructor, not independently chosen tables. -/
theorem ready (n : ℕ) (hA : n + 3 ≤ A.card)
    (hLc : n + 3 ≤ L.card) (hRc : n + 3 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ n + 3 →
      ∃ d : Cell D, D.cell d = (C, i)) : Ready sem hp n hA := by
  have hseed := seed_ready sem hp hs hold hL hR hLA hRA hO hcover
    (by omega : 3 ≤ A.card) (by omega : 3 ≤ L.card) (by omega : 3 ≤ R.card)
    (fun C hC hCA i hi hic hi3 => hcomplete C hC hCA i hi hic (by omega))
  exact CanonicalRecursiveRecurrence.iterate sem hp hold hL hR hLA hRA hO hcover
    n hA hseed hLc hRc hcomplete

include hs hold hL hR hLA hRA hO hcover in
/-- Actual lower-domain lifting at every constructed grade, including equal
indices, arbitrary lawful prescriptions, literal top, and all auxiliary caps.
No serving controller, alignment, completion, or initial bountifulness is supplied. -/
theorem lift (n : ℕ) (hA : n + 3 ≤ A.card)
    (hLc : n + 3 ≤ L.card) (hRc : n + 3 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ n + 3 →
      ∃ d : Cell D, D.cell d = (C, i))
    {I J : Finset ι × ℕ} (hI : I ∈ Plan.gradedPlan D.plan)
    (hJ : J ∈ Plan.gradedPlan D.plan) (h : GradedLe I J) (hJk : J.2 ≤ n + 3) :
    CappedLift (CanonicalRecursiveSemantics.rows sem hp n hA) h := by
  apply (GradeCutLifting.lift_iff (CanonicalRecursiveSemantics.rows sem hp n hA)
    (n + 3) h hJk).mp
  apply lift_of_bountiful (ready sem hp hs hold hL hR hLA hRA hO hcover
    n hA hLc hRc hcomplete).2
  · change I ∈ Plan.gradedPlan (CanonicalRecursiveContract.carrier sem n hA).plan
    rw [CanonicalRecursiveBoundaryTransport.plan_eq]; exact hI
  · change J ∈ Plan.gradedPlan (CanonicalRecursiveContract.carrier sem n hA).plan
    rw [CanonicalRecursiveBoundaryTransport.plan_eq]; exact hJ

include hs hold hL hR hLA hRA hO hcover in
/-- Grade four is now initialized, not conditional on an unidentified seed.
The general lift permits lower values above a maximal prescribed grade-four
owner, including upper-invisible values and literal top. -/
theorem grade_four (hA : 4 ≤ A.card) (hLc : 4 ≤ L.card) (hRc : 4 ≤ R.card)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ 4 →
      ∃ d : Cell D, D.cell d = (C, i)) : Ready sem hp 1 hA :=
  ready sem hp hs hold hL hR hLA hRA hO hcover 1 hA hLc hRc hcomplete

end
end VaughtConjecture.Knight.CanonicalRecursiveInitialized

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.CoatomRecursiveInput
section _Consolidated_017

/-! # Initialized grade recursion from actual legal coatom inputs

The input schemes supply every proper-boundary hypothesis. The output is
consistent and bountiful at all nominal grades, and complete through the
coatom height. The missing highest full index and ordered stage-labelled
installation are separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomRecursiveInput
open AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput
open Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {s : Step A}

theorem oldLifts {m nL nR : ℕ} (I : Input s m nL nR) :
    CanonicalCoatomBountiful.OldLifts I.rows := by
  intro CI BJ hCI hBJ hB h
  by_cases he : CI = BJ
  · subst BJ
    exact lift_refl
  · exact I.proper_lift hCI hBJ h he hB

variable {m n : ℕ} (I : Input s m (n + 3) (n + 3))

include I in
theorem height_le : n + 3 ≤ A.card := by
  rw [← I.card_left]
  exact Finset.card_le_card (Finset.erase_subset _ _)

abbrev scheme := CanonicalRecursiveContract.carrier I.rows n (height_le I)
abbrev rows := CanonicalRecursiveSemantics.rows I.rows I.proper n (height_le I)

theorem ready : CanonicalRecursiveRecurrence.Ready I.rows I.proper n (height_le I) := by
  apply CanonicalRecursiveInitialized.ready I.rows I.proper I.consistent (oldLifts I)
    I.left_visible I.right_visible
    (fun h => Finset.notMem_erase s.a A (h.symm ▸ s.ha))
    (fun h => Finset.notMem_erase s.b A (h.symm ▸ s.hb))
    I.intersection_visible (fun _ hC hCA => I.proper_scope_cover hC hCA)
    n (height_le I) (by rw [I.card_left]) (by rw [I.card_right])
  intro C hC hCA j hj hjC _
  exact I.complete_proper (Plan.mem_gradedPlan.mpr ⟨hC, hj, hjC⟩) hCA

theorem consistent : (rows I).IsConsistent :=
  CanonicalRecursiveSemantics.consistent I.rows I.proper I.consistent n (height_le I)

theorem grade_bound (d : Cell (scheme I)) : (scheme I).grade d ≤ n + 3 :=
  CanonicalRecursiveCoverage.grade_bound I.rows (n + 3) (height_le I)
    (fun d => by simpa only [max_self] using I.grade_le d) d

/-- Effective nominal grades are included; no cap is raised. -/
theorem bountiful : (rows I).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade (grade_bound I) (by omega)
  intro C B j hC hB hj hCB
  apply (GradeCutLifting.lift_iff (rows I) (n + 3)
    (I := (C, j)) (J := (B, j)) ⟨hCB, le_rfl⟩ hj).mp
  exact lift_of_bountiful (ready I).2 hC hB ⟨hCB, le_rfl⟩

theorem complete_through (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (scheme I).plan) (hj : J.2 ≤ n + 3) :
    ∃ d, (scheme I).cell d = J :=
  CanonicalRecursiveCoverage.complete_through I.rows (n + 3) (height_le I)
    (fun _ h hA => I.complete_proper h hA) J hJ hj

/-- Arbitrary compatible legal coatom types initialize the entire recursion;
no overlap, old-lifting, completeness, or source-section premise is supplied. -/
theorem of_compatible {α : Ordinal.{0}} (C : CoatomPair (n + 2))
    {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    let I := (CoatomBoundaryPresentation.of_compatible C h).input
    (rows I).IsConsistent ∧ (rows I).IsBountiful ∧
      ∀ J ∈ Plan.gradedPlan (scheme I).plan, J.2 ≤ n + 3 →
        ∃ d, (scheme I).cell d = J :=
  ⟨consistent _, bountiful _, complete_through _⟩

end
end VaughtConjecture.Knight.CoatomRecursiveInput

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.CanonicalRecursiveCoding
section _Consolidated_018

/-! # Coding of every installed recursive source row

Old rows are literal. New rows use the proved orbit support, finite canonical
fields, and coded grids. The statement is uniform in the constructed height.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveCoding
open Transform Value ExtOrd CanonicalCodingSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)

theorem seed (hA : 3 ≤ A.card) (hc : sem.IsCoded) :
    (CanonicalRecursiveSeedRows.rows sem hA hp).IsCoded := by
  apply layer (CanonicalRecursiveSeedRows.predecessor sem hA) _ 3 (by decide) hA
    (CanonicalRecursiveSeedRows.separation sem hA hp)
    (CanonicalRecursiveSeedRows.predecessorRows sem hA hp) _
    (CanonicalSeedCoding.pair sem _ hp hc)
    (CanonicalRecursiveSeedRows.inherited_row sem hA hp)
  intro q d
  let F := CanonicalRecursiveSeedRows.data sem hA hp
  change IsCodedLabel 3 (F.rows.E (CanonicalRecursiveSeedRows.controller sem hA q).1 d)
  rw [F.row_new (CanonicalRecursiveSeedRows.controller sem hA q) d]
  apply supported (fun _ hh => grid 3 _ hh)
    (field (GradeCutBoundary.rows D 3 sem) 3 (GradeCutBoundary.toCell D 3) q)
  exact CanonicalRecursiveSeedRows.source_supported sem hA hp q d.1

theorem successor (n : ℕ) (hA : n + 4 ≤ A.card)
    (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))
    (hc : P.rows.IsCoded) : (CanonicalRecursiveSuccessorRows.rows sem n hA hp P).IsCoded := by
  apply layer (CanonicalRecursiveSuccessorRows.predecessor sem n hA) _
    (n + 4) (Nat.succ_pos (n + 3)) hA (CanonicalRecursiveSuccessorRows.separation sem n hA hp)
    P.rows _ hc (CanonicalRecursiveSuccessorRows.inherited_row sem n hA hp P)
  intro q d
  let F := CanonicalRecursiveSuccessorRows.data sem n hA hp P
  change IsCodedLabel (n + 4)
    (F.rows.E (CanonicalRecursiveSuccessorRows.controller sem n hA q).1 d)
  rw [F.row_new (CanonicalRecursiveSuccessorRows.controller sem n hA q) d]
  apply supported (fun _ hh => grid (n + 4) _ hh)
    (field (GradeCutBoundary.rows D (n + 4) sem) (n + 4)
      (GradeCutBoundary.toCell D (n + 4)) q)
  exact CanonicalRecursiveSuccessorRows.source_supported sem n hA hp P q d.1

theorem coded (hc : sem.IsCoded) (n : ℕ) (hA : n + 3 ≤ A.card) :
    (CanonicalRecursiveSemantics.rows sem hp n hA).IsCoded := by
  induction n with
  | zero => exact seed sem hp hA hc
  | succ n ih =>
    exact successor sem hp n hA
      (CanonicalRecursiveSemantics.state sem hp n (Nat.le_of_succ_le hA))
      (ih (Nat.le_of_succ_le hA))

/-- The old coding premise comes from the two legal input schemes. -/
theorem coatom {s : AmalgamatedBoundaryPlan.Step A} {m n : ℕ}
    (I : SemSchemeBoundaryInput.Input s m (n + 3) (n + 3)) :
    (CoatomRecursiveInput.rows I).IsCoded :=
  coded I.rows I.proper I.coded n (CoatomRecursiveInput.height_le I)

end
end VaughtConjecture.Knight.CanonicalRecursiveCoding

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.CoatomRecursiveDisplay
section _Consolidated_019

/-! # History-free joint displays on the actual recursive coatom output

The given labels are glued on the literal shared inventory, then extended by
the constructed section operator. This does not combine two independent
cap histories. Truncation at a limit stage fixes every given face label.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomRecursiveDisplay
open AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput
open Transform Value ExtOrd CoatomRecursiveInput
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {s : Step A}
variable {m n : ℕ} (I : Input s m (n + 3) (n + 3))

abbrev boundary := CanonicalRecursiveContract.boundary I.rows n (height_le I)
abbrev left (d : Cell I.left.scheme) : Cell (scheme I) :=
  boundary I (AmalgamatedBoundary.leftCell s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d)
abbrev right (d : Cell I.right.scheme) : Cell (scheme I) :=
  boundary I (AmalgamatedBoundary.rightCell s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d)

/-- The literal-top section theorem now covers the entire output inventory. -/
theorem extend_boundary {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) :
    ∃ r : Cell (scheme I) → ExtOrd, RespectsSemantics (rows I) r ∧
      ∀ d, r (boundary I d) = p d := by
  have oldGrade (d : Cell I.boundary) : I.boundary.grade d ≤ n + 3 := by
    simpa only [max_self] using I.grade_le d
  let all (d : Cell (scheme I)) : (scheme I).below (A, n + 3) :=
    ⟨d, (scheme I).isPlan.subset_of_mem ((scheme I).scope_mem_plan d), grade_bound I d⟩
  obtain ⟨r, hr, he⟩ := CanonicalRecursiveTopSections.exists_section I.rows I.proper
    n (height_le I) (hp.toBelow (A, n + 3))
  refine ⟨fun d => r (all d), hr.toRespects (fun d => (all d).2), ?_⟩
  intro d
  exact he ⟨d, I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), oldGrade d⟩

theorem joint_section {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ r : Cell (scheme I) → ExtOrd, RespectsSemantics (rows I) r ∧
      (∀ d, r (left I d) = p d) ∧ ∀ d, r (right I d) = q d := by
  have hl := (PointImageSemantics.respects_iff I.left.scheme I.placeLeft I.imageLeft
    I.left.rows p).mpr hp
  have hr := (PointImageSemantics.respects_iff I.right.scheme I.placeRight I.imageRight
    I.right.rows q).mpr hq
  obtain ⟨u, hu, hul, hur⟩ :=
    (AmalgamatedBoundarySemantics.section_iff s I.leftScheme I.rightScheme I.shared
      I.planLeft I.planRight I.leftRows I.rightRows I.compatible hl hr).mpr ha
  obtain ⟨r, hrr, he⟩ := extend_boundary I hu
  exact ⟨r, hrr, fun d => (he _).trans (hul d), fun d => (he _).trans (hur d)⟩

/-- Stage bounding changes only newly supplied labels. Both complete input
faces, including literal tops, remain unchanged. -/
theorem joint_bounded {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ r : Cell (scheme I) → ExtOrd, RespectsSemantics (rows I) r ∧
      (∀ d, r d < ofOrd α ∨ r d = ⊤) ∧
      (∀ d, r (left I d) = p d) ∧ ∀ d, r (right I d) = q d := by
  obtain ⟨r, hr, hl, hright⟩ := joint_section I hp hq ha
  refine ⟨fun d => truncExt α (r d), hr.truncate hα, fun d => truncExt_bound α _, ?_, ?_⟩
  · intro d
    change truncExt α (r (left I d)) = p d
    rw [hl]
    exact truncExt_id_of_bound (hpb d)
  · intro d
    change truncExt α (r (right I d)) = q d
    rw [hright]
    exact truncExt_id_of_bound (hqb d)

private theorem faceMap_label {α : Ordinal.{0}} {a b : ℕ}
    (p : S α b) (r : S α a) (f : Fin a ↪ Fin b)
    (hv : Finset.univ.image f ∈ p.scheme.scheme.plan)
    (hs : p.scheme.restrictFace f hv = r.scheme) (h : typeMap f p = some r)
    (d : Cell r.scheme.scheme) :
    p.label (SemSchemeBoundaryInput.faceMap p.scheme r.scheme f hv hs d) = r.label d := by
  have he : p.restrictFace f hv = r := Option.some.inj ((typeMap_eq_some f p hv).symm.trans h)
  subst r
  rfl

/-- Compatibility of stage types supplies literal label agreement as well
as the shared scheme. No extra overlap-label equation is requested. -/
theorem compatible_labels {α : Ordinal.{0}} (C : CoatomPair (n + 2))
    {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    let I := (CoatomBoundaryPresentation.of_compatible C h).input
    ∀ i, pa.label (I.shared.f i) = pb.label (I.shared.g i) := by
  dsimp only
  intro i
  let r := Classical.choose h
  have hl := (Classical.choose_spec h).1
  have hr := (Classical.choose_spec h).2
  exact (faceMap_label pa r C.g₁ _ _ hl i).trans (faceMap_label pb r C.g₂ _ _ hr i).symm

/-- The public joint-display theorem starts with the actual compatible
stage types. It is not yet an ordered amalgam or a maximal-apex supplier. -/
theorem of_compatible {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    (C : CoatomPair (n + 2)) {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    let I := (CoatomBoundaryPresentation.of_compatible C h).input
    ∃ r : Cell (scheme I) → ExtOrd, RespectsSemantics (rows I) r ∧
      (∀ d, r d < ofOrd α ∨ r d = ⊤) ∧
      (∀ d, r (left I d) = pa.label d) ∧ ∀ d, r (right I d) = pb.label d :=
  joint_bounded _ hα pa.respects pb.respects pa.label_bound pb.label_bound
    (compatible_labels C h)

end
end VaughtConjecture.Knight.CoatomRecursiveDisplay

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.CoatomRecursiveApex
section _Consolidated_020

/-! # Complete coded coatom output with an active maximal apex

For input arities at least three, the recursive output supplies every index
below the final grade. The added final cell is activated at literal top.
Both given displays and the stage bound are retained. Ordered restriction
equations and the two small arities are not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomRecursiveApex
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan
open SemSchemeBoundaryInput CoatomRecursiveInput
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {s : Step A} {m n : ℕ}
variable (I : Input s m (n + 3) (n + 3))

include I in
theorem card_eq : A.card = n + 4 := by
  have hh := I.card_left
  rw [Finset.card_erase_of_mem s.ha] at hh
  have := height_le I
  omega

abbrev finalHeight : n + 4 ≤ A.card := (card_eq I).ge
abbrev scheme := MaximalFullLayer.scheme (CoatomRecursiveInput.scheme I)
  (n + 3) (n + 4) (by omega) (finalHeight I)
abbrev old := MaximalFullLayer.old (CoatomRecursiveInput.scheme I)
  (n + 3) (n + 4) (by omega) (finalHeight I)
abbrev apex := MaximalFullLayer.apex (CoatomRecursiveInput.scheme I)
  (n + 3) (n + 4) (by omega) (finalHeight I)
abbrev ownerEquiv := MaximalFullLayer.ownerEquiv (CoatomRecursiveInput.scheme I)
  (n + 3) (n + 4) (grade_bound I) (by omega) (finalHeight I)
abbrev left (d : Cell I.left.scheme) := old I (CoatomRecursiveDisplay.left I d)
abbrev right (d : Cell I.right.scheme) := old I (CoatomRecursiveDisplay.right I d)

theorem complete : (scheme I).IsComplete := by
  apply MaximalFullLayer.complete (CoatomRecursiveInput.scheme I)
    (n + 3) (n + 4) (by omega) (finalHeight I)
  intro J hJ hne
  apply complete_through I J hJ
  have hgrade := (Plan.mem_gradedPlan.mp hJ).2.2
  have hscope := (CoatomRecursiveInput.scheme I).isPlan.subset_of_mem
    (Plan.mem_gradedPlan.mp hJ).1
  have hc := Finset.card_le_card hscope
  by_contra hh
  have hsize : J.1.card = A.card := by rw [card_eq I] at hc ⊢; omega
  have he : J.1 = A := Finset.eq_of_subset_of_card_le hscope hsize.ge
  apply hne
  apply Prod.ext he
  rw [card_eq I] at hc
  omega

theorem exists_display {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ (out : Semantics (scheme I)) (r : Cell (scheme I) → ExtOrd),
      out.IsConsistent ∧ out.IsBountiful ∧ out.IsCoded ∧ RespectsSemantics out r ∧
      (∀ d, r d < ofOrd α ∨ r d = ⊤) ∧
      (∀ c d, out.E (old I c) (ownerEquiv I c d) = (rows I).E c d) ∧
      (∀ d, r (left I d) = p d) ∧ (∀ d, r (right I d) = q d) ∧ r (apex I) = ⊤ := by
  obtain ⟨u, hu, hub, hul, hur⟩ := CoatomRecursiveDisplay.joint_bounded I hα hp hq hpb hqb ha
  obtain ⟨out, r, hc, hb, hcode, hr, he, hread, htop⟩ :=
    MaximalFullLayer.exists_active (CoatomRecursiveInput.scheme I) (rows I)
      (n + 3) (n + 4) (grade_bound I) (by omega) (finalHeight I) (by omega)
      (consistent I) (bountiful I) (CanonicalRecursiveCoding.coatom I) hu
  refine ⟨out, fun d => truncExt α (r d), hc, hb, hcode, hr.truncate hα,
    fun _ => truncExt_bound _ _, he, ?_, ?_, ?_⟩
  · intro d
    change truncExt α (r (old I (CoatomRecursiveDisplay.left I d))) = p d
    rw [hread, hul]
    exact truncExt_id_of_bound (hpb d)
  · intro d
    change truncExt α (r (old I (CoatomRecursiveDisplay.right I d))) = q d
    rw [hread, hur]
    exact truncExt_id_of_bound (hqb d)
  · change truncExt α (r (apex I)) = ⊤
    rw [htop]
    exact truncExt_id_of_bound (Or.inr rfl)

/-- Constructed output data; none of these fields is a hypothesis of the constructor. -/
structure Display (α : Ordinal.{0}) (p : Cell I.left.scheme → ExtOrd)
    (q : Cell I.right.scheme → ExtOrd) where
  rows : Semantics (scheme I)
  label : Cell (scheme I) → ExtOrd
  consistent : rows.IsConsistent
  bountiful : rows.IsBountiful
  coded : rows.IsCoded
  lawful : RespectsSemantics rows label
  bounded : ∀ d, label d < ofOrd α ∨ label d = ⊤
  old_row : ∀ c d, rows.E (old I c) (ownerEquiv I c d) = (CoatomRecursiveInput.rows I).E c d
  left_read : ∀ d, label (left I d) = p d
  right_read : ∀ d, label (right I d) = q d
  top_read : label (apex I) = ⊤

def display {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) : Display I α p q := by
  let result := exists_display I hα hp hq hpb hqb ha
  let out := Classical.choose result
  let r := Classical.choose (Classical.choose_spec result)
  have hs := Classical.choose_spec (Classical.choose_spec result)
  exact ⟨out, r, hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.1, hs.2.2.2.2.1,
    hs.2.2.2.2.2.1, hs.2.2.2.2.2.2.1, hs.2.2.2.2.2.2.2.1, hs.2.2.2.2.2.2.2.2⟩

variable {α : Ordinal.{0}} {s' : Step (Finset.univ : Finset (Fin (n + 4)))}
  {I' : Input s' m (n + 3) (n + 3)} {p : Cell I'.left.scheme → ExtOrd}
  {q : Cell I'.right.scheme → ExtOrd}

/-- An actual legal stage type, including coding and completeness. -/
def Display.toType (O : Display I' α p q) : S α (n + 4) where
  scheme := ⟨scheme I', O.rows, O.coded, O.consistent, O.bountiful, complete I'⟩
  label := O.label
  label_bound := O.bounded
  respects := O.lawful

theorem Display.maximal (O : Display I' α p q) : O.toType.HasMaximalFullCell := by
  refine ⟨apex I', ?_, ?_⟩
  · exact congrArg Prod.snd (MaximalFullLayer.apex_index
      (CoatomRecursiveInput.scheme I') (n + 3) (n + 4) (by omega) (finalHeight I'))
  · intro d
    change O.label d ≤ O.label (apex I')
    rw [O.top_read]
    exact le_top

/-- Arbitrary compatible input types produce a complete coded stage type
with both literal displays and a maximal full-grade top. The two ordered
`typeMap` identities are still a separate theorem. -/
def ofCompatible (hα : Order.IsSuccLimit α) (C : CoatomPair (n + 2))
    {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    Display (CoatomBoundaryPresentation.of_compatible C h).input α pa.label pb.label :=
  display _ hα pa.respects pb.respects pa.label_bound pb.label_bound
    (CoatomRecursiveDisplay.compatible_labels C h)

end
end VaughtConjecture.Knight.CoatomRecursiveApex

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.CoatomRecursiveOrdered
section _Consolidated_021

/-! # Ordered original faces of the activated recursive coatom output

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomRecursiveOrdered
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan
open SemSchemeBoundaryInput CoatomRecursiveApex
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι} {s : Step A} {m n : ℕ}
variable (I : Input s m (n + 3) (n + 3)) {α : Ordinal.{0}}
  {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
  (O : Display I α p q)

abbrev boundary (d : Cell I.boundary) := old I (CoatomRecursiveDisplay.boundary I d)

theorem boundary_index (d : Cell I.boundary) : (scheme I).cell (boundary I d) =
    I.boundary.cell d :=
  (MaximalFullLayer.old_index _ _ _ _ _ _).trans
    (CanonicalRecursiveInventory.boundary_cell _ _ _ d)

theorem boundary_order : StrictMono (boundary I) :=
  (SourceLayerCarrier.old_order _ _ _ _ _).comp
    (CoatomRecursiveDisplay.boundary I).strictMono

theorem boundary_exhaustive (hB : ¬ A ⊆ B) (z : Cell (scheme I))
    (hz : (scheme I).scope z ⊆ B) :
    ∃ d, boundary I d = z := by
  have hn : (scheme I).cell z ≠ (A, n + 4) := fun h => hB (by
    change ((scheme I).cell z).1 ⊆ B at hz
    simpa only [h] using hz)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (CoatomRecursiveInput.scheme I)
    Unit (n + 4) (by omega) (finalHeight I) z hn
  have hx : (CoatomRecursiveInput.scheme I).scope x ⊆ B := by
    change ((scheme I).cell (old I x)).1 ⊆ B at hz
    rwa [MaximalFullLayer.old_index] at hz
  rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
      (n + 3) (CoatomRecursiveInput.height_le I) x with ⟨d, hd⟩ | ⟨j, _, _, he⟩
  · exact ⟨d, congrArg (old I) hd⟩
  · apply False.elim
    apply hB
    change ((CoatomRecursiveInput.scheme I).cell x).1 ⊆ B at hx
    simpa only [he] using hx

theorem boundary_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    O.rows.E (boundary I c) ⟨boundary I d.1, by rw [boundary_index, boundary_index]; exact d.2⟩ =
      I.rows.E c d := by
  let cb := CoatomRecursiveDisplay.boundary I c
  let db : (CoatomRecursiveInput.scheme I).below ((CoatomRecursiveInput.scheme I).cell cb) :=
    ⟨CoatomRecursiveDisplay.boundary I d.1, by
      rw [CanonicalRecursiveInventory.boundary_cell, CanonicalRecursiveInventory.boundary_cell]
      exact d.2⟩
  exact (O.old_row cb db).trans
    (CanonicalRecursiveLiteralRows.row I.rows I.proper n (CoatomRecursiveInput.height_le I) c d)

def face {D : CellScheme B} {sem : Semantics D} (F : ExactSemanticFace sem I.rows)
    (hB : ¬ A ⊆ B) : ExactSemanticFace sem O.rows where
  map := ⟨fun d => boundary I (F.map d), (boundary_order I).injective.comp F.map.injective⟩
  index d := (boundary_index I _).trans (F.index d)
  exhaustive z hz := by
    obtain ⟨d, rfl⟩ := boundary_exhaustive I hB z hz
    have hd : I.boundary.scope d ⊆ B := by
      change ((scheme I).cell (boundary I d)).1 ⊆ B at hz
      rwa [boundary_index] at hz
    obtain ⟨x, rfl⟩ := F.exhaustive d hd
    exact ⟨x, rfl⟩
  row c d := (boundary_row I O (F.map c) (F.belowMap c d)).trans (F.row c d)

end
end VaughtConjecture.Knight.CoatomRecursiveOrdered

namespace VaughtConjecture.Knight
open Transform Value ExtOrd AmalgamationPlan
noncomputable section

/-- Exact physical rows, exhaustive occurrence order, plan, and labels suffice
for literal ordered restriction; no relabelling or equivalence of types. -/
theorem typeMap_of_pointImage_face {α : Ordinal.{0}} {m n : ℕ}
    (t : S α n) (p : S α m) (f : Fin m ↪ Fin n) {B : Finset (Fin n)}
    (hB : Finset.univ.image f = B)
    (F : ExactSemanticFace (PointImageSemantics.rows p.scheme.scheme f hB p.scheme.rows)
      t.scheme.rows) (hmono : StrictMono F.map)
    (hplan : Plan.restrictPlan t.scheme.scheme.plan B = p.scheme.scheme.plan.image (Finset.image f))
    (hlabel : ∀ d, t.label (F.map d) = p.label d) : typeMap f t = some p := by
  have hv : Finset.univ.image f ∈ t.scheme.scheme.plan := by
    have hh : B ∈ Plan.restrictPlan t.scheme.scheme.plan B := by
      rw [hplan, ← hB]
      exact Finset.mem_image.mpr ⟨_, p.scheme.scheme.isPlan.domain_mem, rfl⟩
    exact hB ▸ (Finset.mem_inter.mp hh).1
  have hvis (c : Cell p.scheme.scheme) : t.scheme.scheme.scope (F.map c) ⊆ Finset.univ.image f := by
    change (t.scheme.scheme.cell (F.map c)).1 ⊆ _
    rw [F.index c]
    exact Finset.image_subset_image (Finset.subset_univ _)
  apply typeMap_eq_some_of_emb f t p hv F.map hmono hvis
    (fun d hd => F.exhaustive d (hB ▸ hd))
  · apply Finset.image_injective (Finset.image_injective f.injective)
    rw [image_restrictFace_plan, hB, hplan]
  · intro c
    apply Prod.ext
    · apply Finset.image_injective f.injective
      rw [CellScheme.image_pullCell_fst _ _ (hvis c)]
      exact congrArg Prod.fst (F.index c)
    · exact show t.scheme.scheme.grade (F.map c) = p.scheme.scheme.grade c from
        congrArg Prod.snd (F.index c)
  · exact hlabel
  · intro c d d' hd
    have hh := F.row c (PointImageSemantics.belowEquiv p.scheme.scheme f hB c d)
    exact (congrArg (t.scheme.rows.E (F.map c)) (Subtype.ext hd)).trans hh

end
end VaughtConjecture.Knight

namespace VaughtConjecture.Knight.CoatomRecursiveOrdered
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan
open SemSchemeBoundaryInput CoatomRecursiveApex
noncomputable section
variable {n m : ℕ} {α : Ordinal.{0}}
  {s : Step (Finset.univ : Finset (Fin (n + 4)))}
  (I : Input s m (n + 3) (n + 3))
  {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
  (O : Display I α p q)

theorem left_typeMap (hp : RespectsSemantics I.left.rows p)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) :
    typeMap I.placeLeft O.toType = some (⟨I.left, p, hpb, hp⟩ : S α (n + 3)) := by
  have hn : ¬ (Finset.univ : Finset (Fin (n + 4))) ⊆ Finset.univ.erase s.a :=
    fun h => Finset.notMem_erase s.a Finset.univ (h s.ha)
  apply typeMap_of_pointImage_face O.toType ⟨I.left, p, hpb, hp⟩ I.placeLeft I.imageLeft
    (face I O I.leftFace hn)
  · exact (boundary_order I).comp
      (AmalgamatedBoundary.left_order s I.leftScheme I.rightScheme I.shared I.planLeft I.planRight)
  · have he : (scheme I).plan = s.plan :=
      CanonicalRecursiveBoundaryTransport.plan_eq I.rows (n + 3) (CoatomRecursiveInput.height_le I)
    change Plan.restrictPlan (scheme I).plan (Finset.univ.erase s.a) = _
    rw [he, restrict_left, ← I.planLeft]
  · exact O.left_read

theorem right_typeMap (hq : RespectsSemantics I.right.rows q)
    (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤) :
    typeMap I.placeRight O.toType = some (⟨I.right, q, hqb, hq⟩ : S α (n + 3)) := by
  have hn : ¬ (Finset.univ : Finset (Fin (n + 4))) ⊆ Finset.univ.erase s.b :=
    fun h => Finset.notMem_erase s.b Finset.univ (h s.hb)
  apply typeMap_of_pointImage_face O.toType ⟨I.right, q, hqb, hq⟩ I.placeRight I.imageRight
    (face I O I.rightFace hn)
  · exact (boundary_order I).comp
      (AmalgamatedBoundary.right_order s I.leftScheme I.rightScheme I.shared I.planLeft I.planRight)
  · have he : (scheme I).plan = s.plan :=
      CanonicalRecursiveBoundaryTransport.plan_eq I.rows (n + 3) (CoatomRecursiveInput.height_le I)
    change Plan.restrictPlan (scheme I).plan (Finset.univ.erase s.b) = _
    rw [he, restrict_right, ← I.planRight]
  · exact O.right_read

/-- The complete supplier for coatom input arities at least three. -/
theorem exists_amalgam (hα : Order.IsSuccLimit α) (C : CoatomPair (n + 2))
    {pa pb : S α (n + 3)} (h : C.Compatible pa pb) :
    ∃ t : S α (n + 4), C.IsAmalgam pa pb t ∧ t.HasMaximalFullCell := by
  let I := (CoatomBoundaryPresentation.of_compatible C h).input
  let O := ofCompatible hα C h
  exact ⟨O.toType,
    ⟨left_typeMap I O pa.respects pa.label_bound,
      right_typeMap I O pb.respects pb.label_bound⟩, O.maximal⟩

end
end VaughtConjecture.Knight.CoatomRecursiveOrdered

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.CoatomSeedInstallation
section _Consolidated_022

/-! # Installing a constructed small coatom seed

Internal receipts for the existing one- and two-grade seeds. These are proved
on each seed, not assumptions of the final all-arity supplier.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomSeedInstallation
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput
noncomputable section
variable {n m : ℕ} {s : Step (Finset.univ : Finset (Fin (n + 2)))}
  (I : Input s m (n + 1) (n + 1))

structure Seed where
  scheme : CellScheme (ι := Fin (n + 2)) Finset.univ
  rows : Semantics scheme
  plan : scheme.plan = I.boundary.plan
  boundary : Cell I.boundary ↪o Cell scheme
  index : ∀ d, scheme.cell (boundary d) = I.boundary.cell d
  exhaustive : ∀ (B : Finset (Fin (n + 2))), ¬ Finset.univ ⊆ B →
    ∀ z, scheme.scope z ⊆ B → ∃ d, boundary d = z
  row : ∀ c (d : I.boundary.below (I.boundary.cell c)),
    rows.E (boundary c) ⟨boundary d.1, by rw [index, index]; exact d.2⟩ = I.rows.E c d
  consistent : rows.IsConsistent
  coded : rows.IsCoded
  bountiful : rows.IsBountiful
  grade : ∀ d, scheme.grade d ≤ n + 1
  complete : ∀ J ∈ Plan.gradedPlan scheme.plan, J.2 ≤ n + 1 → ∃ d, scheme.cell d = J
  extend_whole : ∀ p, RespectsSemantics I.rows p →
    ∃ q, RespectsSemantics rows q ∧ ∀ d, q (boundary d) = p d

variable (F : Seed I)
abbrev height : n + 2 ≤ (Finset.univ : Finset (Fin (n + 2))).card := by simp
abbrev scheme := MaximalFullLayer.scheme F.scheme (n + 1) (n + 2) (by omega) (height (n := n))
abbrev old := MaximalFullLayer.old F.scheme (n + 1) (n + 2) (by omega) (height (n := n))
abbrev apex := MaximalFullLayer.apex F.scheme (n + 1) (n + 2) (by omega) (height (n := n))
abbrev ownerEquiv := MaximalFullLayer.ownerEquiv F.scheme (n + 1) (n + 2) F.grade
  (by omega) (height (n := n))
abbrev boundary (d : Cell I.boundary) := old I F (F.boundary d)

theorem boundary_index (d : Cell I.boundary) : (scheme I F).cell (boundary I F d) =
    I.boundary.cell d := (MaximalFullLayer.old_index _ _ _ _ _ _).trans (F.index d)
theorem boundary_order : StrictMono (boundary I F) :=
  (SourceLayerCarrier.old_order _ _ _ _ _).comp F.boundary.strictMono

theorem complete : (scheme I F).IsComplete := by
  apply MaximalFullLayer.complete F.scheme (n + 1) (n + 2) (by omega) (height (n := n))
  intro J hJ hne
  apply F.complete J hJ
  have hg := (Plan.mem_gradedPlan.mp hJ).2.2
  have hs := F.scheme.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hJ).1
  have hc := Finset.card_le_card hs
  have ha : (Finset.univ : Finset (Fin (n + 2))).card = n + 2 := by simp
  by_contra hh
  have he : J.1 = Finset.univ := Finset.eq_of_subset_of_card_le hs (by omega)
  exact hne (Prod.ext he (by dsimp only; omega))

theorem boundary_exhaustive (B : Finset (Fin (n + 2))) (hB : ¬ Finset.univ ⊆ B)
    (z : Cell (scheme I F)) (hz : (scheme I F).scope z ⊆ B) :
    ∃ d, boundary I F d = z := by
  have hn : (scheme I F).cell z ≠ (Finset.univ, n + 2) := fun hh => hB (by
    change ((scheme I F).cell z).1 ⊆ B at hz
    simpa only [hh] using hz)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence F.scheme Unit (n + 2)
    (by omega) (height (n := n)) z hn
  have hx : F.scheme.scope x ⊆ B := by
    change ((scheme I F).cell (old I F x)).1 ⊆ B at hz
    rwa [MaximalFullLayer.old_index] at hz
  obtain ⟨d, hd⟩ := F.exhaustive B hB x hx
  exact ⟨d, congrArg (old I F) hd⟩

def face {B : Finset (Fin (n + 2))} {D : CellScheme B} {sem : Semantics D}
    (G : ExactSemanticFace sem I.rows) (hB : ¬ Finset.univ ⊆ B)
    (out : Semantics (scheme I F))
    (hrow : ∀ c d, out.E (old I F c) (ownerEquiv I F c d) = F.rows.E c d) :
    ExactSemanticFace sem out where
  map := ⟨fun d => boundary I F (G.map d), (boundary_order I F).injective.comp G.map.injective⟩
  index d := (boundary_index I F _).trans (G.index d)
  exhaustive z hz := by
    obtain ⟨d, rfl⟩ := boundary_exhaustive I F B hB z hz
    have hd : I.boundary.scope d ⊆ B := by
      change ((scheme I F).cell (boundary I F d)).1 ⊆ B at hz
      rwa [boundary_index] at hz
    obtain ⟨x, rfl⟩ := G.exhaustive d hd
    exact ⟨x, rfl⟩
  row c d := by
    let e := G.belowMap c d
    let e' : F.scheme.below (F.scheme.cell (F.boundary (G.map c))) :=
      ⟨F.boundary e.1, by rw [F.index, F.index]; exact e.2⟩
    exact (hrow (F.boundary (G.map c)) e').trans ((F.row (G.map c) e).trans (G.row c d))

/-- The already-lawful compatible old displays are glued without cap histories. -/
theorem joint_section {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ r : Cell F.scheme → ExtOrd, RespectsSemantics F.rows r ∧
      (∀ d, r (F.boundary (I.leftFace.map d)) = p d) ∧
      ∀ d, r (F.boundary (I.rightFace.map d)) = q d := by
  have hl := (PointImageSemantics.respects_iff I.left.scheme I.placeLeft I.imageLeft
    I.left.rows p).mpr hp
  have hr := (PointImageSemantics.respects_iff I.right.scheme I.placeRight I.imageRight
    I.right.rows q).mpr hq
  obtain ⟨u, hu, hul, hur⟩ :=
    (AmalgamatedBoundarySemantics.section_iff s I.leftScheme I.rightScheme I.shared
      I.planLeft I.planRight I.leftRows I.rightRows I.compatible hl hr).mpr ha
  obtain ⟨r, hrr, he⟩ := F.extend_whole u hu
  exact ⟨r, hrr, fun d => (he _).trans (hul d), fun d => (he _).trans (hur d)⟩

include F in
theorem install {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ t : S α (n + 2),
      typeMap I.placeLeft t = some (⟨I.left, p, hpb, hp⟩ : S α (n + 1)) ∧
      typeMap I.placeRight t = some (⟨I.right, q, hqb, hq⟩ : S α (n + 1)) ∧
      t.HasMaximalFullCell := by
  obtain ⟨r, hr, hl, hright⟩ := joint_section I F hp hq ha
  obtain ⟨out, u, hc, hb, hcode, hu, he, hread, htop⟩ :=
    MaximalFullLayer.exists_active F.scheme F.rows (n + 1) (n + 2) F.grade
      (by omega) (height (n := n)) (by omega) F.consistent F.bountiful F.coded hr
  let t : S α (n + 2) :=
    ⟨⟨scheme I F, out, hcode, hc, hb, complete I F⟩,
      fun d => truncExt α (u d), fun _ => truncExt_bound _ _, hu.truncate hα⟩
  have hpL : ¬ (Finset.univ : Finset (Fin (n + 2))) ⊆ Finset.univ.erase s.a :=
    fun h => Finset.notMem_erase s.a Finset.univ (h s.ha)
  have hpR : ¬ (Finset.univ : Finset (Fin (n + 2))) ⊆ Finset.univ.erase s.b :=
    fun h => Finset.notMem_erase s.b Finset.univ (h s.hb)
  refine ⟨t, ?_, ?_, ?_⟩
  · apply typeMap_of_pointImage_face t ⟨I.left, p, hpb, hp⟩ I.placeLeft I.imageLeft
      (face I F I.leftFace hpL out he)
    · exact (boundary_order I F).comp
        (AmalgamatedBoundary.left_order s I.leftScheme I.rightScheme I.shared
          I.planLeft I.planRight)
    · change Plan.restrictPlan F.scheme.plan (Finset.univ.erase s.a) = _
      rw [F.plan, show I.boundary.plan = s.plan from rfl, restrict_left, ← I.planLeft]
    · intro d
      change truncExt α (u (old I F (F.boundary (I.leftFace.map d)))) = p d
      rw [hread, hl]
      exact truncExt_id_of_bound (hpb d)
  · apply typeMap_of_pointImage_face t ⟨I.right, q, hqb, hq⟩ I.placeRight I.imageRight
      (face I F I.rightFace hpR out he)
    · exact (boundary_order I F).comp
        (AmalgamatedBoundary.right_order s I.leftScheme I.rightScheme I.shared
          I.planLeft I.planRight)
    · change Plan.restrictPlan F.scheme.plan (Finset.univ.erase s.b) = _
      rw [F.plan, show I.boundary.plan = s.plan from rfl, restrict_right, ← I.planRight]
    · intro d
      change truncExt α (u (old I F (F.boundary (I.rightFace.map d)))) = q d
      rw [hread, hright]
      exact truncExt_id_of_bound (hqb d)
  · refine ⟨apex I F, ?_, ?_⟩
    · exact congrArg Prod.snd (MaximalFullLayer.apex_index _ _ _ _ _)
    · intro d
      change truncExt α (u d) ≤ truncExt α (u (apex I F))
      rw [htop, truncExt_id_of_bound (Or.inr rfl)]
      exact le_top

end
end VaughtConjecture.Knight.CoatomSeedInstallation

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.SeparatedLayerFace
section _Consolidated_023

/-! # Literal face transport through a separated full-scope layer

Proper inherited owners may have grades above the added layer. Only separation
and literal rows are used; no global predecessor grade bound is imposed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.SeparatedLayerFace
open Transform Value ExtOrd CoatomBoundaryExtension SourceLayerCarrier
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
  (D : CellScheme A) (Q : Type*) [Fintype Q] (k : ℕ) (hk : 0 < k) (hA : k ≤ A.card)
  (hs : ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d))
  (sem : Semantics D) (out : Semantics (scheme D Q k hk hA))
  (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
    out.E (toCell D Q k hk hA (.inl c))
      (SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA hs c d) = sem.E c d)

def face {E : CellScheme B} {old : Semantics E}
    (F : ExactSemanticFace old sem) (hB : ¬ A ⊆ B) : ExactSemanticFace old out where
  map := F.map.trans ⟨fun d => toCell D Q k hk hA (.inl d),
    (old_order D Q k hk hA).injective⟩
  index d := (cell_toCell D Q k hk hA (.inl (F.map d))).trans (F.index d)
  exhaustive z hz := by
    obtain ⟨x, rfl⟩ := (enumeration D Q k hk hA).surjective z
    change ((scheme D Q k hk hA).cell (toCell D Q k hk hA x)).1 ⊆ B at hz
    rw [cell_toCell] at hz
    cases x with
    | inl d =>
      obtain ⟨e, rfl⟩ := F.exhaustive d hz
      exact ⟨e, rfl⟩
    | inr q => exact False.elim (hB hz)
  row c d := (hrow (F.map c) ⟨F.map d.1, by rw [F.index, F.index]; exact d.2⟩).trans
    (F.row c d)

include hrow in
theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, k) J)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔ RespectsSemanticsBelow out J
      (p ∘ (HighLayerBountiful.equiv D Q k hk hA J hJ).symm) := by
  apply respects_iff_of_equiv (HighLayerBountiful.equiv D Q k hk hA J hJ)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell D Q k hk hA J hJ d)).symm)
    (fun d e => ?_) (fun c d _ => (hrow c.1 d).symm) p
  simp only [CellScheme.scope, HighLayerBountiful.equiv_cell]

include hrow in
/-- Transport an already proved lower clause, without assuming any output
bountifulness or bounding the grades of retained proper owners. -/
theorem lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, k) J) (hl : CappedLift sem h) : CappedLift out h := by
  intro p q γ hp hq hγ hag
  have hI : ¬ GradedLe (A, k) I := fun hi => hJ (hi.trans h)
  let eI := HighLayerBountiful.equiv D Q k hk hA I hI
  let eJ := HighLayerBountiful.equiv D Q k hk hA J hJ
  have hp' : RespectsSemanticsBelow sem I (p ∘ eI) := by
    apply (respects_iff D Q k hk hA hs sem out hrow I hI _).mpr
    simpa only [eI, Function.comp_def, Equiv.apply_symm_apply] using hp
  have hq' : RespectsSemanticsBelow sem J (q ∘ eJ) := by
    apply (respects_iff D Q k hk hA hs sem out hrow J hJ _).mpr
    simpa only [eJ, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hcap, hread⟩ := hl (p ∘ eI) (q ∘ eJ) γ hp' hq' hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm,
    (respects_iff D Q k hk hA hs sem out hrow J hJ r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · intro d
    obtain ⟨e, rfl⟩ := eI.surjective d
    change r (eJ.symm (eJ (CellScheme.below.mono h e))) = p (eI e)
    rw [Equiv.symm_apply_apply]
    exact hread e

end
end VaughtConjecture.Knight.SeparatedLayerFace

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.SmallCoatomSeeds
section _Consolidated_024

/-! # Constructed seeds for the two small coatom arities

All receipts are derived from the actual compatible legal inputs. No new
catalogue is designed and no output lawfulness or lifting premise is supplied.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.SmallCoatomSeeds
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput
open CoatomBoundaryExtension CoatomSeedInstallation
noncomputable section

private def bottomProfile {ι X : Type*} [DecidableEq ι] [Fintype X]
    {A : Finset ι} {D : CellScheme A} (sem : Semantics D) (j : ℕ) (occ : Cell D → X) :
    CanonicalFieldLayer.Profile sem j X occ := by
  refine ⟨fun _ => ⊥, ⟨?_, ?_, ?_⟩, rfl, fun _ => bot_ne_top⟩
  · intro d
    exact (extVisibilityReplace_bot _ _).symm
  · intro c
    simpa only [Function.comp_apply, min_self] using TransformsTo.to_bot (sem.E c)
  · intro _ b _ _
    exact ⟨b, rfl, le_rfl⟩

section One
variable {s : Step (Finset.univ : Finset (Fin 2))} {m : ℕ} (I : Input s m 1 1)
abbrev oneHeight : 1 ≤ (Finset.univ : Finset (Fin 2)).card := by simp
theorem oneGrade (d : Cell I.boundary) : I.boundary.grade d ≤ 1 := by
  simpa only [max_self] using I.grade_le d

def one : Seed I where
  scheme := CanonicalOneCoatom.scheme I.rows oneHeight
  rows := CanonicalOneCoatom.rows I.rows oneHeight I.proper (oneGrade I)
  plan := rfl
  boundary := OrderEmbedding.ofStrictMono (CanonicalOneCoatom.old I.rows oneHeight)
    (SourceLayerCarrier.old_order _ _ _ _ _)
  index d := SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)
  exhaustive B hB z hz := by
    have hn : (CanonicalOneCoatom.scheme I.rows oneHeight).cell z ≠ (Finset.univ, 1) :=
      fun he => hB (by
        change ((CanonicalOneCoatom.scheme I.rows oneHeight).cell z).1 ⊆ B at hz
        simpa only [he] using hz)
    obtain ⟨d, hd⟩ := SourceLayerCarrier.old_occurrence I.boundary
      (CanonicalFieldLayer.Profile I.rows 1 (Cell I.boundary) id) 1 (by decide) oneHeight z hn
    exact ⟨d, hd.symm⟩
  row c d := CanonicalFieldLayer.inherited_row I.rows 1 (Cell I.boundary) id (by decide)
    oneHeight I.proper (oneGrade I) c d
  consistent := CanonicalFieldLayer.consistent I.rows 1 (Cell I.boundary) id (by decide)
    oneHeight I.proper (oneGrade I) I.consistent
  coded := CanonicalSeedCoding.fieldLayer I.rows 1 (Cell I.boundary) id (by decide)
    oneHeight I.proper (oneGrade I) I.coded
  bountiful := by
    apply CanonicalOneCoatom.bountiful I.rows oneHeight I.proper (oneGrade I)
      (CoatomRecursiveInput.oldLifts I) I.left_visible I.right_visible
      (fun h => Finset.notMem_erase s.a Finset.univ (h.symm ▸ s.ha))
      (fun h => Finset.notMem_erase s.b Finset.univ (h.symm ▸ s.hb))
      (by rw [I.card_left]) (by rw [I.card_right]) I.intersection_visible
      (fun _ hC hCA => I.proper_scope_cover hC hCA)
    intro C hC hCA hCc
    exact I.complete_proper (Plan.mem_gradedPlan.mpr ⟨hC, (by decide : 0 < 1), hCc⟩) hCA
  grade := (CanonicalFieldLayer.data I.rows 1 (Cell I.boundary) id (by decide)
    oneHeight I.proper (oneGrade I)).max_grade
  complete J hJ hj := by
    have hj1 : J.2 = 1 := by have := (Plan.mem_gradedPlan.mp hJ).2.1; omega
    by_cases hfull : J.1 = Finset.univ
    · let q := bottomProfile I.rows 1 id
      exact ⟨(CanonicalFieldLayer.controller I.rows 1 (Cell I.boundary) id
        (by decide) oneHeight q).1,
        (CanonicalFieldLayer.controller I.rows 1 (Cell I.boundary) id
          (by decide) oneHeight q).2.trans (Prod.ext hfull.symm hj1.symm)⟩
    · obtain ⟨d, hd⟩ := I.complete_proper hJ hfull
      exact ⟨CanonicalOneCoatom.old I.rows oneHeight d,
        (SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)).trans hd⟩
  extend_whole _ hp := CanonicalOneCoatom.exists_whole I.rows oneHeight I.proper (oneGrade I) hp
end One

section Two
variable {s : Step (Finset.univ : Finset (Fin 3))} {m : ℕ} (I : Input s m 2 2)
abbrev twoHeight : 2 ≤ (Finset.univ : Finset (Fin 3)).card := by simp
theorem twoGrade (d : Cell I.boundary) : I.boundary.grade d ≤ 2 := by
  simpa only [max_self] using I.grade_le d

def two : Seed I where
  scheme := CanonicalPairLocalSections.carrier I.rows twoHeight
  rows := CanonicalPairLocalSections.semantics I.rows twoHeight I.proper
  plan := rfl
  boundary := CanonicalRecursiveInventory.boundary I.rows 2 twoHeight
  index := CanonicalRecursiveInventory.boundary_cell I.rows 2 twoHeight
  exhaustive B hB z hz := by
    rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
      2 twoHeight z with ⟨d, hd⟩ | ⟨j, _, _, he⟩
    · exact ⟨d, hd⟩
    · exact False.elim (hB (by
        change ((CanonicalPairLocalSections.carrier I.rows twoHeight).cell z).1 ⊆ B at hz
        have he' : (CanonicalPairLocalSections.carrier I.rows twoHeight).cell z =
            (Finset.univ, j) := he
        simpa only [he'] using hz))
  row c d := GradeCutPairRows.old_row I.boundary _ _ 1 2 (by decide)
    (CanonicalPairLocalSections.one_le twoHeight) (by decide) twoHeight I.proper (by decide)
    I.rows (CanonicalPairLocalSections.smallRows I.rows twoHeight I.proper) c d
  consistent := CanonicalPairBoundary.consistent I.rows 1 2 (by decide)
    (CanonicalPairLocalSections.one_le twoHeight) (by decide) twoHeight I.proper (by decide)
    I.consistent
  coded := CanonicalSeedCoding.pair I.rows twoHeight I.proper I.coded
  bountiful := by
    apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
      (CanonicalRecursiveCoverage.grade_bound I.rows 2 twoHeight (twoGrade I)) (by decide : 0 < 2)
    intro C B j hC hB hj hCB
    apply CanonicalPairLowerLifting.lower_lift I.rows I.proper twoHeight
      (CoatomRecursiveInput.oldLifts I) I.left_visible I.right_visible
      (fun h => Finset.notMem_erase s.a Finset.univ (h.symm ▸ s.ha))
      (fun h => Finset.notMem_erase s.b Finset.univ (h.symm ▸ s.hb))
      (by rw [I.card_left]) (by rw [I.card_right]) I.intersection_visible
      (fun _ hC hCA => I.proper_scope_cover hC hCA) _ hC hB ⟨hCB, le_rfl⟩ hj
    intro C hC hCA i hi hiC _
    exact I.complete_proper (Plan.mem_gradedPlan.mpr ⟨hC, hi, hiC⟩) hCA
  grade := CanonicalRecursiveCoverage.grade_bound I.rows 2 twoHeight (twoGrade I)
  complete := CanonicalRecursiveCoverage.complete_through I.rows 2 twoHeight
    (fun _ hJ hproper => I.complete_proper hJ hproper)
  extend_whole _ hp := CanonicalPairBoundary.exists_whole I.rows 1 2 (by decide)
    (CanonicalPairLocalSections.one_le twoHeight) (by decide) twoHeight I.proper (by decide) hp
end Two

end
end VaughtConjecture.Knight.SmallCoatomSeeds

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.CanonicalCoatomFiniteSupply
section _Consolidated_025

/-! # Constructed maximal coatom amalgamation at every arity

The two small seeds and initialized grade recursion give the actual finite
supplier. The Henkin and spectrum applications remain in `CanonicalCoatomSupply`,
which reexports this producer. No model-existence consumer is imported here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalCoatomSupply
open Transform Value ExtOrd AmalgamationPlan SemSchemeBoundaryInput
noncomputable section

private theorem faceMap_label {α : Ordinal.{0}} {a b : ℕ}
    (p : S α b) (r : S α a) (f : Fin a ↪ Fin b)
    (hv : Finset.univ.image f ∈ p.scheme.scheme.plan)
    (hs : p.scheme.restrictFace f hv = r.scheme) (h : typeMap f p = some r)
    (d : Cell r.scheme.scheme) :
    p.label (SemSchemeBoundaryInput.faceMap p.scheme r.scheme f hv hs d) = r.label d := by
  have he : p.restrictFace f hv = r :=
    Option.some.inj ((typeMap_eq_some f p hv).symm.trans h)
  subst r
  rfl

/-- Compatibility supplies label agreement even at empty common roots. -/
theorem compatible_labels {α : Ordinal.{0}} {n : ℕ} (C : CoatomPair n)
    {pa pb : S α (n + 1)} (h : C.Compatible pa pb) :
    let I := (CoatomBoundaryPresentation.of_compatible C h).input
    ∀ i, pa.label (I.shared.f i) = pb.label (I.shared.g i) := by
  dsimp only
  intro i
  let r := Classical.choose h
  have hl := (Classical.choose_spec h).1
  have hr := (Classical.choose_spec h).2
  exact (faceMap_label pa r C.g₁ _ _ hl i).trans (faceMap_label pb r C.g₂ _ _ hr i).symm

theorem arity_one {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (C : CoatomPair 0)
    {pa pb : S α 1} (h : C.Compatible pa pb) :
    ∃ t : S α 2, C.IsAmalgam pa pb t ∧ t.HasMaximalFullCell := by
  let I := (CoatomBoundaryPresentation.of_compatible C h).input
  obtain ⟨t, hl, hr, hm⟩ := CoatomSeedInstallation.install I (SmallCoatomSeeds.one I)
    hα pa.respects pb.respects pa.label_bound pb.label_bound (compatible_labels C h)
  exact ⟨t, ⟨hl, hr⟩, hm⟩

theorem arity_two {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (C : CoatomPair 1)
    {pa pb : S α 2} (h : C.Compatible pa pb) :
    ∃ t : S α 3, C.IsAmalgam pa pb t ∧ t.HasMaximalFullCell := by
  let I := (CoatomBoundaryPresentation.of_compatible C h).input
  obtain ⟨t, hl, hr, hm⟩ := CoatomSeedInstallation.install I (SmallCoatomSeeds.two I)
    hα pa.respects pb.respects pa.label_bound pb.label_bound (compatible_labels C h)
  exact ⟨t, ⟨hl, hr⟩, hm⟩

/-- The finite supplier, with no completion or lifting assumptions on an output. -/
theorem supply {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    MaximalCoatomAmalgamationSupply α := by
  intro n C pa pb h
  rcases n with _ | _ | n
  · exact arity_one hα C h
  · exact arity_two hα C h
  · exact CoatomRecursiveOrdered.exists_amalgam hα C h

end
end VaughtConjecture.Knight.CanonicalCoatomSupply

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.CapReceivingModel
section _Consolidated_026

/-! # Finite-cut receiving supplies the old model requests

This direction uses the constructed finite coface supplier, not ordinary receiving
in an already established model. The reverse implication remains downstream.
Ordinal zero is a positive extended-ordinal observation cutoff, not bottom; we
never assert that capping a lawful labelling at this cutoff is lawful.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower StageType KnightRealization Value ExtOrd
universe w
variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

namespace FiniteCutReceiving

private theorem eq_of_cap_lt {x y δ : ExtOrd}
    (h : min x δ = min y δ) (hy : y < δ) : x = y := by
  rw [min_eq_left hy.le] at h
  rcases le_or_gt x δ with hx | hx
  · rwa [min_eq_left hx] at h
  · rw [min_eq_right hx.le] at h
    exact False.elim (hy.ne h.symm)

/-- The four original clauses, with structural assumptions retained explicitly.
The bottom-pattern source still has no stage bound. -/
theorem isModel (hFC : FiniteCutReceiving R) (hne : Nonempty M)
    (hcons : R.IsExactParentConsistent) (hcover : R.IsInitialSegmentCovering) :
    R.IsModel := by
  refine ⟨hne, hcons, hcover, ?_, ?_, ?_, ?_⟩
  · intro n t p ht D hD
    obtain ⟨q, hqD, hqp⟩ := exists_coface_of_extendsDomain α.2 p D hD
    obtain ⟨y, hy, r, hr, he, _⟩ := hFC t p ht q hqp (ofOrd 0)
      (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr α.2.bot_lt)
    exact ⟨y, hy, r, he.trans hqD, isCoface_of_consistent hcons ht hr, hr⟩
  · intro n t p ht D hD l hl hext
    obtain ⟨q, ⟨hqD, hpat⟩, hqp⟩ := bottomPatternFamily_nonempty α.2 hD l hl hext
    obtain ⟨y, hy, r, hr, he, hcap⟩ := hFC t p ht q hqp (ofOrd 0)
      (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr α.2.bot_lt)
    refine ⟨y, hy, r, ⟨he.trans hqD, ?_⟩, isCoface_of_consistent hcons ht hr, hr⟩
    intro d
    have hc := hcap (SemScheme.castCell (he.trans hqD).symm d.val)
    have hb : r.label (SemScheme.castCell (he.trans hqD).symm d.val) = ⊥ ↔
        q.label (SemScheme.castCell hqD.symm d.val) = ⊥ := by
      have hh := congrArg (fun x : ExtOrd => x = ⊥) hc
      simp only [min_eq_bot, ofOrd_ne_bot, or_false] at hh
      exact Iff.of_eq hh
    exact hb.trans (hpat d)
  · intro n t p ht γ hγ hγα
    obtain ⟨q, ⟨d, hlo, hhi⟩, hqp⟩ :=
      FixedHeight.exists_uniformity_coface (CanonicalCoatomSupply.supply α.2) p γ hγ hγα
    obtain ⟨a, ha⟩ : ∃ a : Ordinal.{0}, q.label d = ofOrd a := by
      rcases ExtOrd.cases (q.label d) with hb | ht | h
      · rw [hb] at hlo
        exact False.elim ((not_le_of_gt (bot_lt_ofOrd γ)) hlo)
      · rw [ht] at hhi
        exact False.elim ((not_lt_of_ge le_top) hhi)
      · exact h
    have haα : a < α.1 := ofOrd_lt_ofOrd.mp
      ((q.label_bound d).resolve_right (by rw [ha]; exact ofOrd_ne_top _) |> fun h => ha ▸ h)
    obtain ⟨y, hy, r, hr, he, hcap⟩ := hFC t p ht q hqp (ofOrd (a + 1))
      (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr (α.2.succ_lt haα))
    have hd : r.label (SemScheme.castCell he.symm d) = q.label d :=
      eq_of_cap_lt (hcap _) (by rw [ha, ofOrd_lt_ofOrd]; exact Order.lt_succ a)
    refine ⟨y, hy, r, ⟨SemScheme.castCell he.symm d, ?_, ?_⟩,
      isCoface_of_consistent hcons ht hr, hr⟩
    · rwa [hd]
    · rwa [hd]
  · intro n t p ht γ hγα
    obtain ⟨q, ⟨d, hgrade, hhigh⟩, hqp⟩ :=
      FixedHeight.exists_highGrade_coface (CanonicalCoatomSupply.supply α.2) p γ hγα
    obtain ⟨y, hy, r, hr, he, hcap⟩ := hFC t p ht q hqp (ofOrd (γ + 1))
      (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr (α.2.succ_lt hγα))
    refine ⟨y, hy, r, ⟨SemScheme.castCell he.symm d, ?_, ?_⟩,
      isCoface_of_consistent hcons ht hr, hr⟩
    · have hgcast : ∀ {X Y : SemScheme (n + 1)} (e : X = Y) (d : Cell X.scheme),
          Y.scheme.grade (SemScheme.castCell e d) = X.scheme.grade d := by
        intro X Y e d
        cases e
        rfl
      exact (hgcast he.symm d).trans hgrade
    · have hc := hcap (SemScheme.castCell he.symm d)
      have hh : ofOrd γ < min (q.label d) (ofOrd (γ + 1)) :=
        lt_min hhigh (ofOrd_lt_ofOrd.mpr (Order.lt_succ γ))
      change min (r.label (SemScheme.castCell he.symm d)) (ofOrd (γ + 1)) =
        min (q.label d) (ofOrd (γ + 1)) at hc
      rw [← hc] at hh
      exact hh.trans_le (min_le_left _ _)

end FiniteCutReceiving
end VaughtConjecture.Knight

end

end _Consolidated_026

-- Source: VaughtConjecture.Knight.CapReceivingPositive
section _Consolidated_027

/-! # Complete positive-root cap receiving using an actual positive chart

The finite singleton attachment is constructed by the ordinary finite supplier.
No actual singleton chart, target modelhood, uniformity or dominance is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCutReceiving
open TypeTower StageType KnightRealization Value ExtOrd CellScheme.restrictFace
universe w
variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- A single positive chart bootstraps empty-root receiving. -/
theorem of_positive_chart (hcons : R.IsExactParentConsistent)
    (hchart : ∃ (m : ℕ) (u : Fin (m + 1) ↪ M) (P : S α.1 (m + 1)), R.eval u = some P)
    (hpos : ∀ {n : ℕ}, 0 < n → ∀ (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ q : S α.1 (n + 1), IsCoface p q →
        ∀ δ : ExtOrd, ⊥ < δ → δ < ofOrd α.1 →
          ∃ (y : M) (hy : y ∉ Set.range t) (r : S α.1 (n + 1)),
            R.eval (snoc t y hy) = some r ∧ ∃ he : r.scheme = q.scheme,
              ∀ d, min (r.label d) δ = min (q.label (SemScheme.castCell he d)) δ) :
    FiniteCutReceiving R := by
  intro n t p hp q hqp δ hδ hδα
  cases n with
  | succ n => exact hpos (Nat.succ_pos n) t p hp q hqp δ hδ hδα
  | zero =>
    obtain ⟨m, u, P, hP⟩ := hchart
    obtain ⟨Q, hQP, hQq, _⟩ := exists_amalgam_point (CanonicalCoatomSupply.supply α.2)
      m (Fin.last (m + 1)) P q
    have hcof : IsCoface P Q := by
      change typeMap Fin.castSuccEmb Q = some P
      rw [castSuccEmb_eq_succAboveEmb_last]
      exact hQP
    obtain ⟨y, hy, r, hr, he, hcap⟩ := hpos (Nat.succ_pos m) u P hP Q hcof δ hδ hδα
    obtain ⟨rs, rl, rb, rr⟩ := r
    dsimp only at he
    subst rs
    let r : S α.1 (m + 2) := ⟨Q.scheme, rl, rb, rr⟩
    let f := pointEmb (Fin.last (m + 1))
    have hv : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
      (typeMap_isSome_iff f Q).mp (by rw [hQq]; rfl)
    have heq : Q.restrictFace f hv = q :=
      Option.some.inj ((typeMap_eq_some f Q hv).symm.trans hQq)
    have hlabels : ∀ {a b : S α.1 1} (h : a = b) (d : Cell a.scheme.scheme),
        a.label d = b.label (SemScheme.castCell (congrArg StageType.scheme h) d) := by
      intro a b h d
      cases h
      rfl
    have hy0 : y ∉ Set.range t := fun ⟨i, _⟩ => i.elim0
    have htup : f.trans (snoc u y hy) = snoc t y hy0 := by
      ext i
      obtain rfl : i = Fin.last 0 := Subsingleton.elim _ _
      change snoc u y hy (Fin.last (m + 1)) = snoc t y hy0 (Fin.last 0)
      simp only [snoc_apply_last]
    have hscheme := congrArg StageType.scheme heq
    change (r.restrictFace f hv).scheme = q.scheme at hscheme
    refine ⟨y, hy0, r.restrictFace f hv, ?_, hscheme, ?_⟩
    · rw [← htup, hcons _ r f hr]
      exact typeMap_eq_some f r hv
    · intro d
      exact (hcap (toCell Q.scheme.scheme f hv d)).trans
        (congrArg (fun x => min x δ) (hlabels heq d))

/-- Nonemptiness and covering supply the positive chart, without a model request clause. -/
theorem of_positive (hne : Nonempty M) (hcons : R.IsExactParentConsistent)
    (hcover : R.IsInitialSegmentCovering)
    (hpos : ∀ {n : ℕ}, 0 < n → ∀ (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ q : S α.1 (n + 1), IsCoface p q →
        ∀ δ : ExtOrd, ⊥ < δ → δ < ofOrd α.1 →
          ∃ (y : M) (hy : y ∉ Set.range t) (r : S α.1 (n + 1)),
            R.eval (snoc t y hy) = some r ∧ ∃ he : r.scheme = q.scheme,
              ∀ d, min (r.label d) δ = min (q.label (SemScheme.castCell he d)) δ) :
    FiniteCutReceiving R := by
  refine of_positive_chart hcons ?_ hpos
  obtain ⟨x⟩ := hne
  let t : Fin 1 ↪ M := ⟨fun _ => x, fun a b _ => Subsingleton.elim a b⟩
  obtain ⟨k, u, _, hu⟩ := hcover t
  obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hu
  refine ⟨k, ?_⟩
  have hh : ∃ (u : Fin (1 + k) ↪ M) (P : S α.1 (1 + k)), R.eval u = some P :=
    ⟨u, P, hP⟩
  rw [Nat.add_comm 1 k] at hh
  exact hh

end VaughtConjecture.Knight.FiniteCutReceiving

end

end _Consolidated_027

-- Source: VaughtConjecture.Knight.FirstLossAcquisitionCore
section _Consolidated_028

/-! # The first-loss acquisition at finite characteristic

The acquisition step of the finite-characteristic residual receiver (newapproach17 new34 §1,
newapproach18 new40 §3), from the residual property of `TopSupportRigidCore`: in an exactly
consistent realization with a constant top-grade tail `K > 0`
and without globally rigid cores, over **any** actual root,

* the root is enlarged to an actual context `B⁺` past which every labelled cover has top grade
  exactly `K` (the explicit coinitial-tail hypothesis); `B⁺` carries a full-scope
  grade-`K` top;
* the residual property supplies an actual cover of `B⁺` with a proper admissible top support
  `H` containing every top of the `B⁺`-face;
* a maximal full visible face above the `B⁺`-face has an immediate nonfull superface,
  giving a **first loss**: consecutive visible
  faces `g ⊂ g ⌢ c` with every top of the `g`-face in `H` and some top `x` of the `g ⌢ c`-face
  outside `H` (`exists_adjacent_loss`, with the `exists_first_loss` compatibility wrapper);
* top availability from the protected grade-`K` top supplies a **surviving full-scope grade-`K`
  owner** `o ∈ H` of the larger face (completeness gives the full-scope grade-`K` index), and
  finite characteristic bounds the grade of the lost top by `K`, so it lies in `o`'s lower
  domain; source separation then gives the **strict source gaps**
  `evr (E o x) K K < E o a` for every retained top `a` below `o`, `o` itself and every top of
  the smaller face included (`first_loss`).

Separately, the donor is **enlarged over the larger root** by the constructed ordinary coatom
supplier and its pinned-coface consumer (`FixedHeight.pinnedCofaceLift` with
`CanonicalCoatomSupply.supply`), and the tops it introduces above grade `K` are **removed** by
the uniform lowering at a cap visible at the enlarged arity: the set of tops of grade at most
`K` is an admissible support (`admissible_gradeTrunc`, new41 §5), so the lowering is lawful,
retains the root literally and restricts to the original donor exactly (`exists_enlarged_donor`).

No physical receiver or realization covering is used or asserted. The tail is eventual
constancy above every starting context, not merely frequent occurrences.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FirstLossAcquisition

open TypeTower StageType KnightRealization Value ExtOrd TopSupport CellScheme.restrictFace
  AmalgamationPlan

universe w

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-! ## Grade truncation of admissible supports -/

/-- **Grade truncation preserves admissibility**: the tops of grade at most `K` in an admissible
support form an admissible support (availability preserves the grade; an omitted top below a
retained owner of grade at most `K` has grade at most `K`, so it was already omitted). -/
theorem admissible_gradeTrunc {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {P : Cell D → ExtOrd} {H : Set (Cell D)} (hH : Admissible sem P H)
    (K : ℕ) : Admissible sem P {d | d ∈ H ∧ D.grade d ≤ K} where
  subset d hd := hH.subset hd.1
  available := by
    intro d hd Xi₀ hsc hgr
    obtain ⟨Xi, hcell, hXi⟩ := hH.available d hd.1 Xi₀ hsc hgr
    refine ⟨Xi, hcell, hXi, ?_⟩
    have hg : D.grade Xi = D.grade Xi₀ := congrArg Prod.snd hcell
    rw [hg, ← hgr]
    exact hd.2
  separated := by
    intro c hc a ha d hdtop hdH
    exact hH.separated c hc.1 a ha.1 d hdtop fun hdmem => hdH ⟨hdmem, d.2.2.trans hc.2⟩

/-! ## Adjacent loss at a maximal full visible face -/

/-- The support `H` is **full on the face `f`**: every top cell of the cover's type whose scope
lies in the face is in `H`. -/
def Full {m : ℕ} (Q : S α.1 m) (H : Set (Cell Q.scheme.scheme)) {n : ℕ} (f : Fin n ↪ Fin m) :
    Prop :=
  ∀ x : Cell Q.scheme.scheme, Q.scheme.scheme.scope x ⊆ Finset.univ.image f → Q.label x = ⊤ →
    x ∈ H

/-! A maximal full face gives the required adjacent loss without choosing a chain. -/

/-- An adjacent full/nonfull pair above the protected root, chosen by finite maximality. -/
theorem exists_adjacent_loss {α : LimitStage} {m n : ℕ} (Q : S α.1 m)
    {H : Set (Cell Q.scheme.scheme)} (hsub : H ⊆ topSet Q.label)
    (hne : H ≠ topSet Q.label) (f : Fin n ↪ Fin m)
    (hvis : Finset.univ.image f ∈ Q.scheme.scheme.plan) (hfull : Full Q H f) :
    ∃ (k : ℕ) (g : Fin k ↪ Fin m) (c : Fin m) (hc : c ∉ Set.range g) (e : Fin n ↪ Fin k),
      e.trans g = f ∧ Finset.univ.image g ∈ Q.scheme.scheme.plan ∧
      Finset.univ.image (snoc g c hc) ∈ Q.scheme.scheme.plan ∧
      Full Q H g ∧ ¬ Full Q H (snoc g c hc) := by
  classical
  let faces : Finset (Finset (Fin m)) := Finset.univ.filter fun B =>
    B ∈ Q.scheme.scheme.plan ∧ ∃ (k : ℕ) (g : Fin k ↪ Fin m) (e : Fin n ↪ Fin k),
      e.trans g = f ∧ Finset.univ.image g = B ∧ Full Q H g
  have hinit : Finset.univ.image f ∈ faces := by
    apply Finset.mem_filter.mpr
    exact ⟨Finset.mem_univ _, hvis, n, f, Function.Embedding.refl _,
      Function.Embedding.refl_trans _, rfl, hfull⟩
  obtain ⟨B, hB, hmax⟩ := faces.exists_max_image Finset.card ⟨_, hinit⟩
  obtain ⟨hBvis, k, g, e, he, hBimage, hBg⟩ := (Finset.mem_filter.mp hB).2
  subst B
  have hneB : Finset.univ.image g ≠ (Finset.univ : Finset (Fin m)) := by
    intro h
    apply hne
    apply Set.Subset.antisymm hsub
    intro d hd
    exact hBg d (by rw [h]; exact Finset.subset_univ _) hd
  obtain ⟨C, hC, hsubC, hcardC⟩ :=
    Q.scheme.scheme.isPlan.exists_visible_card_succ_superface hBvis hneB
  obtain ⟨c, hcC, hcB⟩ := Finset.exists_of_ssubset hsubC
  have hc : c ∉ Set.range g := by
    rintro ⟨i, rfl⟩
    exact hcB (Finset.mem_image_of_mem g (Finset.mem_univ i))
  have hCeq : C = insert c (Finset.univ.image g) := by
    symm
    apply Finset.eq_of_subset_of_card_le
    · exact Finset.insert_subset hcC hsubC.subset
    · rw [Finset.card_insert_of_notMem hcB, hcardC]
  have himage : Finset.univ.image (snoc g c hc) = C := by
    rw [image_snoc_univ, hCeq]
  refine ⟨k, g, c, hc, e, he, hBvis, himage ▸ hC, hBg, ?_⟩
  intro hfullC
  have hCmem : C ∈ faces := by
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _, hC, k + 1, snoc g c hc, e.trans Fin.castSuccEmb,
      ?_, himage, hfullC⟩
    rw [Function.Embedding.trans_assoc, castSuccEmb_trans_snoc, he]
  have hle := hmax C hCmem
  omega

/-- **The first loss**: for a proper support `H` full on a visible face `f`, a saturated chain of
visible faces above `f` contains consecutive faces `g ⊂ g ⌢ c` with `H` full on `g` and not full
on `g ⌢ c`. -/
theorem exists_first_loss {m : ℕ} (Q : S α.1 m) {H : Set (Cell Q.scheme.scheme)}
    (hsub : H ⊆ topSet Q.label) (hne : H ≠ topSet Q.label) (r : ℕ) :
    ∀ {n : ℕ} (f : Fin n ↪ Fin m), n + r = m → Finset.univ.image f ∈ Q.scheme.scheme.plan →
      Full Q H f →
      ∃ (k : ℕ) (g : Fin k ↪ Fin m) (c : Fin m) (hc : c ∉ Set.range g) (e : Fin n ↪ Fin k),
        e.trans g = f ∧ Finset.univ.image g ∈ Q.scheme.scheme.plan ∧
        Finset.univ.image (snoc g c hc) ∈ Q.scheme.scheme.plan ∧
        Full Q H g ∧ ¬ Full Q H (snoc g c hc) := by
  intro n f _ hvis hfull
  exact exists_adjacent_loss Q hsub hne f hvis hfull

/-- The tops of a visible face of a type have grade at most the type's top grade. -/
theorem face_top_grade_le {m n : ℕ} {Q : S α.1 m} {f : Fin n ↪ Fin m} {p : S α.1 n}
    (h : typeMap f Q = some p) (d : Cell p.scheme.scheme) (hd : p.label d = ⊤) :
    p.scheme.scheme.grade d ≤ Q.topGrade := by
  have hv : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
    (typeMap_isSome_iff f Q).mp (by rw [h]; rfl)
  have hs : Q.scheme.restrictFace f hv = p.scheme :=
    congrArg StageType.scheme (Option.some.inj ((typeMap_eq_some f Q hv).symm.trans h))
  have hl := (typeMap_eq_some_iff_labels f Q p hv hs).mp h (SemScheme.castCell hs.symm d)
  have htop : Q.label (toCell Q.scheme.scheme f hv (SemScheme.castCell hs.symm d)) = ⊤ := by
    rw [hl]; exact hd
  have hg : (Q.scheme.restrictFace f hv).scheme.grade (SemScheme.castCell hs.symm d) ≤
      Q.topGrade := grade_le_topGrade_of_top htop
  rw [CappedDonor.castCell_grade hs.symm d] at hg
  exact hg

/-! ## The first-loss acquisition -/

/-- **The first-loss acquisition.**  In a model of characteristic arity `K > 0` without globally
rigid cores, over any actual root `t ↦ p`: an actual cover `C ↦ Q` of top grade `K` containing
the root, an admissible top support `H` of `Q`, consecutive visible faces `g ⊂ g ⌢ c` of the
cover above the root, with `H` full on `g` and a lost top `x` of the larger face outside `H`, a
surviving full-scope grade-`K` owner `o ∈ H` of the larger face, the lost top in `o`'s lower
domain, and the strict source gaps `evr (E o x) K K < E o a` at every retained top `a` below
`o`. -/
theorem first_loss_of_tail (hcons : R.IsExactParentConsistent) {K : ℕ}
    (hcoin : KnightRealization.IsCoinitial {x : R.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore R B)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : R.eval t = some p) :
    ∃ (m : ℕ) (C : Fin m ↪ M) (Q : S α.1 m), R.eval C = some Q ∧ Q.topGrade = K ∧
      ∃ (k : ℕ) (g : Fin k ↪ Fin m) (c : Fin m) (hc : c ∉ Set.range g) (e : Fin n ↪ Fin k),
        (e.trans g).trans C = t ∧
        Finset.univ.image g ∈ Q.scheme.scheme.plan ∧
        Finset.univ.image (snoc g c hc) ∈ Q.scheme.scheme.plan ∧
        ∃ H : Set (Cell Q.scheme.scheme), Admissible Q.scheme.rows Q.label H ∧
          Full Q H g ∧
          ∃ (x o : Cell Q.scheme.scheme),
            Q.scheme.scheme.scope x ⊆ Finset.univ.image (snoc g c hc) ∧ Q.label x = ⊤ ∧
            x ∉ H ∧ o ∈ H ∧ Q.scheme.scheme.cell o = (Finset.univ.image (snoc g c hc), K) ∧
            ∃ hxo : GradedLe (Q.scheme.scheme.cell x) (Q.scheme.scheme.cell o),
              ∀ a : Q.scheme.scheme.below (Q.scheme.scheme.cell o), a.1 ∈ H →
                extVisibilityReplace (Q.scheme.rows.E o ⟨x, hxo⟩) K K < Q.scheme.rows.E o a := by
  -- the context past which every cover has top grade `K`
  let x₀ : LabelledExt R := ⟨n, t, p, hp⟩
  obtain ⟨y, hxy, hy⟩ := hcoin x₀
  have hyK : y.type.topGrade = K := hy (le_refl y)
  -- the flexible cover of that context
  obtain ⟨m, C, Q, hQ, e, he, H, hH, htops, hne⟩ :=
    TopSupportRigidCore.exists_flexible_cover_of_not_rigidCore (hres y.tuple)
  have htyp : typeMap e Q = some y.type := by
    have h := hcons C Q e hQ
    rw [he, y.eval_eq] at h
    exact h.symm
  have hyz : y ≤ (⟨m, C, Q, hQ⟩ : LabelledExt R) := ⟨e, he, htyp⟩
  have hQK : Q.topGrade = K := hy hyz
  have hve : Finset.univ.image e ∈ Q.scheme.scheme.plan :=
    (typeMap_isSome_iff e Q).mp (by rw [htyp]; rfl)
  have hse : Q.scheme.restrictFace e hve = y.type.scheme :=
    congrArg StageType.scheme (Option.some.inj ((typeMap_eq_some e Q hve).symm.trans htyp))
  -- maximality supplies the adjacent loss above the context face
  obtain ⟨k, g, c, hc, e', he', hvg, hvg', hfull, hnot⟩ :=
    exists_adjacent_loss Q hH.subset hne e hve htops
  obtain ⟨f₀, hf₀, -⟩ := hxy
  refine ⟨m, C, Q, hQ, hQK, k, g, c, hc, f₀.trans e', ?_, hvg, hvg', H, hH, hfull, ?_⟩
  · rw [Function.Embedding.trans_assoc, Function.Embedding.trans_assoc,
      ← Function.Embedding.trans_assoc e' g C, he', he]
    exact hf₀
  -- the lost top
  obtain ⟨x, hxs, hxtop, hxH⟩ : ∃ x : Cell Q.scheme.scheme,
      Q.scheme.scheme.scope x ⊆ Finset.univ.image (snoc g c hc) ∧ Q.label x = ⊤ ∧ x ∉ H := by
    by_contra hall
    apply hnot
    intro x hx hxt
    by_contra hxH
    exact hall ⟨x, hx, hxt, hxH⟩
  -- the protected grade-`K` top of the context, as a cell of the cover
  obtain ⟨Θ, hΘs, hΘg, hΘt⟩ := exists_topCell_of_topGrade_pos y.type (by rw [hyK]; exact hKpos)
  set a₀ : Cell Q.scheme.scheme :=
    toCell Q.scheme.scheme e hve (SemScheme.castCell hse.symm Θ) with ha₀def
  have ha₀t : Q.label a₀ = ⊤ := by
    rw [ha₀def, (typeMap_eq_some_iff_labels e Q y.type hve hse).mp htyp]
    exact hΘt
  have ha₀g : Q.scheme.scheme.grade a₀ = K := by
    have h : (Q.scheme.restrictFace e hve).scheme.grade (SemScheme.castCell hse.symm Θ) = K := by
      rw [CappedDonor.castCell_grade hse.symm Θ, hΘg, hyK]
    exact h
  have heg : Finset.univ.image e ⊆ Finset.univ.image g := by
    rw [← he']
    intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    exact Finset.mem_image_of_mem g (Finset.mem_univ _)
  have hgg' : Finset.univ.image g ⊆ Finset.univ.image (snoc g c hc) := by
    intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    rw [← snoc_apply_castSucc g c hc i]
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  have ha₀s : Q.scheme.scheme.scope a₀ ⊆ Finset.univ.image g :=
    (scope_toCell_subset (D := Q.scheme.scheme) e hve _).trans heg
  have ha₀H : a₀ ∈ H := hfull a₀ ha₀s ha₀t
  -- the full-scope grade-`K` index of the larger face is occupied, and a surviving owner there
  have hKcard : K ≤ (Finset.univ.image (snoc g c hc)).card := by
    rw [← ha₀g]
    exact (CellScheme.grade_le_card_scope _ a₀).trans
      (Finset.card_le_card (ha₀s.trans hgg'))
  obtain ⟨Xi₀, hXi₀⟩ := Q.scheme.complete (Finset.univ.image (snoc g c hc), K)
    (Plan.mem_gradedPlan.mpr ⟨hvg', hKpos, hKcard⟩)
  have hXi₀s : Q.scheme.scheme.scope Xi₀ = Finset.univ.image (snoc g c hc) :=
    congrArg Prod.fst hXi₀
  have hXi₀g : Q.scheme.scheme.grade Xi₀ = K := congrArg Prod.snd hXi₀
  obtain ⟨o, hocell, hoH⟩ := hH.available a₀ ha₀H Xi₀
    (by rw [hXi₀s]; exact ha₀s.trans hgg') (by rw [ha₀g, hXi₀g])
  have hocell' : Q.scheme.scheme.cell o = (Finset.univ.image (snoc g c hc), K) :=
    hocell.trans hXi₀
  -- the lost top lies in the owner's lower domain
  have hxo : GradedLe (Q.scheme.scheme.cell x) (Q.scheme.scheme.cell o) := by
    rw [hocell']
    refine ⟨hxs, ?_⟩
    change Q.scheme.scheme.grade x ≤ K
    rw [← hQK]
    exact grade_le_topGrade_of_top hxtop
  refine ⟨x, o, hxs, hxtop, hxH, hoH, hocell', hxo, fun a ha => ?_⟩
  have hog : Q.scheme.scheme.grade o = K := congrArg Prod.snd hocell'
  have hsep := hH.separated o hoH a ha ⟨x, hxo⟩ hxtop hxH
  rwa [hog] at hsep

/-! ## Donor enlargement over the larger root, with the high tops removed -/

/-- **Donor enlargement.**  A legal donor coface `q` of the public root `p`, with tops of grade at
most `K`, enlarges over a larger root `pR ⊇ p` (its tops of grade at most `K`) to a coface `Q`
of `pR` restricting to `q` along `extendFace e`, all of whose tops have grade at most `K`: the
pinned-coface consumer of the constructed coatom supplier enlarges the donor, and the uniform
lowering at a cap visible at the enlarged arity removes the tops above `K`, the support of tops
of grade at most `K` being admissible. -/
theorem exists_enlarged_donor {n k : ℕ} (pR : S α.1 k) (e : Fin n ↪ Fin k) (p : S α.1 n)
    (hep : typeMap e pR = some p) {K : ℕ}
    (hR : ∀ d, pR.label d = ⊤ → pR.scheme.scheme.grade d ≤ K)
    (q : S α.1 (n + 1)) (hq : IsCoface p q)
    (hqK : ∀ d, q.label d = ⊤ → q.scheme.scheme.grade d ≤ K) :
    ∃ Q : S α.1 (k + 1), IsCoface pR Q ∧ typeMap (FixedHeight.extendFace e) Q = some q ∧
      ∀ d, Q.label d = ⊤ → Q.scheme.scheme.grade d ≤ K := by
  have hnk : n ≤ k := by
    have := Fintype.card_le_of_embedding e
    simpa only [Fintype.card_fin] using this
  obtain ⟨Q₀, hQ₀cof, hQ₀e⟩ := FixedHeight.pinnedCofaceLift (CanonicalCoatomSupply.supply α.2)
    (k - n) (by omega) pR e p hep q hq
  -- the tops of grade at most `K`, an admissible support
  let HK : Set (Cell Q₀.scheme.scheme) :=
    {d | d ∈ topSet Q₀.label ∧ Q₀.scheme.scheme.grade d ≤ K}
  have hHK : Admissible Q₀.scheme.rows Q₀.label HK :=
    admissible_gradeTrunc (admissible_of_respects Q₀.respects fun _ _ => rfl) K
  -- the cap: visible at `k + 1`, above every proper label of `Q₀`
  obtain ⟨b, hb, _, hβ, hβgt⟩ := Q₀.exists_lawful_cutoff α.2.pos (k + 1)
  -- the root's tops have grade at most `K`, so they are retained
  have hroot : rootTops hQ₀cof ⊆ HK := by
    rintro c ⟨d, rfl, hd⟩
    refine ⟨hd, ?_⟩
    have h1 : (Q₀.scheme.restrictFace Fin.castSuccEmb hQ₀cof.extendsDomain.visible).scheme.grade
        (SemScheme.castCell hQ₀cof.extendsDomain.restrict.symm d) ≤ K := by
      rw [CappedDonor.castCell_grade]
      apply hR
      rw [← hQ₀cof.label_cellOf d]
      exact hd
    exact h1
  refine ⟨lowerType Q₀ HK hb hβ hβgt hHK, isCoface_lowerType hQ₀cof hb hβ hβgt hHK hroot, ?_, ?_⟩
  · -- the original donor is retained: its tops have grade at most `K`
    have hv' : Finset.univ.image (FixedHeight.extendFace e) ∈ Q₀.scheme.scheme.plan :=
      (typeMap_isSome_iff _ Q₀).mp (by rw [hQ₀e]; rfl)
    have hs' : Q₀.scheme.restrictFace (FixedHeight.extendFace e) hv' = q.scheme :=
      congrArg StageType.scheme (Option.some.inj ((typeMap_eq_some _ Q₀ hv').symm.trans hQ₀e))
    have hlab := (typeMap_eq_some_iff_labels _ Q₀ q hv' hs').mp hQ₀e
    refine (typeMap_eq_some_iff_labels (FixedHeight.extendFace e)
      (lowerType Q₀ HK hb hβ hβgt hHK) q hv' hs').mpr fun i => ?_
    change lower Q₀.label HK _ (toCell Q₀.scheme.scheme (FixedHeight.extendFace e) hv' i) = _
    by_cases htop : Q₀.label (toCell Q₀.scheme.scheme (FixedHeight.extendFace e) hv' i) = ⊤
    · have hmem : toCell Q₀.scheme.scheme (FixedHeight.extendFace e) hv' i ∈ HK := by
        refine ⟨htop, ?_⟩
        have h2 : (Q₀.scheme.restrictFace (FixedHeight.extendFace e) hv').scheme.grade i ≤
            K := by
          rw [← CappedDonor.castCell_grade hs' i]
          apply hqK
          rw [← hlab i]
          exact htop
        exact h2
      rw [lower_of_mem htop hmem]
      exact ((hlab i).symm.trans htop).symm
    · rw [lower_of_ne_top htop]
      exact hlab i
  · intro d hd
    have hmem : d ∈ topSet (lower Q₀.label HK (ofOrd b)) := hd
    rw [topSet_lower hHK.subset (ofOrd_ne_top _)] at hmem
    exact hmem.2

end VaughtConjecture.Knight.FirstLossAcquisition

end

end _Consolidated_028

-- Source: VaughtConjecture.Knight.FirstLossLowFamilyCore
section _Consolidated_029

/-! # From the first-loss acquisition to the gate-free LOW family

The literal adapter from `FirstLossAcquisition` to KVC's `LowOnly.Family`: the two actual legal
cofaces of the finite-characteristic receiver, their literal common root, the actual owner and
low source, every strict-gap hypothesis, and the admissibility of the actual pair.

* **The private face** is the acquired cover's type restricted to the larger first-loss face
  `g ⌢ c`; **the donor** is the enlarged donor over the smaller face `g`
  (`exists_enlarged_donor`), whose tops have grade at most `K`.  Both are cofaces of the type of
  the smaller face along `Fin.castSuccEmb`.
* **The common root** (`commonRoot_of_cofaces`): two cofaces of one type have a literal common
  root along the initial face — the identification is `CappedDonor.commonFace`, and its grade,
  scope and row identities are derived from the two literal restrictions (rows transport along
  the scheme equalities, `rows_castCell`).  The actual labellings agree on the root
  (`shared_of_cofaces`).
* **The source gap**: the surviving full-scope grade-`K` owner and the lost top, read as cells
  of the private face; the strict gap at the owner is the acquired gap, since the restricted
  rows are the cover's rows.
* **The family**: the donor labelling, its top-grade bound, the root inside the owner's scope,
  and the strict gaps at every root top (retained tops of the smaller face lie below the owner,
  and the acquired gap covers them).
* **Admissibility of the actual pair**: for every cutoff `b` visible at `min j K`, the state
  `(donor labels, private labels, b)` is `Admissible j` — both labellings are lawful through
  every grade, agree on the root, are `1`-visible on future fields (orderliness), and LOW's
  conclusion is met since every designated donor top is literally `⊤`.  Higher-grade proper root
  values are retained literally; nothing is truncated to grade `K`.

No physical receiver is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FirstLossLowFamily

open TypeTower StageType KnightRealization Value ExtOrd TopSupport CellScheme.restrictFace
  AmalgamationPlan CappedDonor

universe w

/-! ## Transport lemmas -/

/-- Rows transport along an equality of schemes. -/
theorem rows_castCell {n : ℕ} {X Y : SemScheme n} (h : X = Y) (Sig : Cell X.scheme)
    (d : X.scheme.below (X.scheme.cell Sig))
    (hd : GradedLe (Y.scheme.cell (SemScheme.castCell h d.1))
      (Y.scheme.cell (SemScheme.castCell h Sig))) :
    Y.rows.E (SemScheme.castCell h Sig) ⟨SemScheme.castCell h d.1, hd⟩ = X.rows.E Sig d := by
  subst h; rfl

theorem gradedLe_castCell {n : ℕ} {X Y : SemScheme n} (h : X = Y) {c c' : Cell X.scheme}
    (hc : GradedLe (X.scheme.cell c) (X.scheme.cell c')) :
    GradedLe (Y.scheme.cell (SemScheme.castCell h c))
      (Y.scheme.cell (SemScheme.castCell h c')) := by
  subst h; exact hc

/-- The scope of the image of a transported cell of a literal restriction. -/
theorem scope_toCell_castCell {m n : ℕ} {X : SemScheme n} {f : Fin m ↪ Fin n}
    {hv : Finset.univ.image f ∈ X.scheme.plan} {Z : SemScheme m}
    (h : X.restrictFace f hv = Z) (c : Cell Z.scheme) :
    X.scheme.scope (toCell X.scheme f hv (SemScheme.castCell h.symm c)) =
      (Z.scheme.scope c).image f := by
  subst h
  exact (image_scope_restrictFace X.scheme f hv c).symm

/-- A row entry depends only on the owner and the underlying cell of the argument. -/
theorem E_congr {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    (sem : Semantics D) {Sig Sig' : Cell D} (h : Sig = Sig') (d : D.below (D.cell Sig))
    (d' : D.below (D.cell Sig')) (hd : d.1 = d'.1) : sem.E Sig d = sem.E Sig' d' := by
  subst h
  congr 1
  exact Subtype.ext hd

/-! ## The literal common root of two cofaces -/

section CommonRoot

variable {α : Ordinal.{0}} {k : ℕ} {pR : S α k} {P C : S α (k + 1)} (hP : IsCoface pR P)
  (hC : IsCoface pR C)

/-- The root face on `k + 1` points. -/
abbrev rootFace (k : ℕ) : Finset (Fin (k + 1)) := Finset.univ.image Fin.castSuccEmb

/-- The identification of the two copies of the root. -/
noncomputable def faceOf :
    P.scheme.scheme.below (rootFace k, (rootFace k).card) ≃
      C.scheme.scheme.below (rootFace k, (rootFace k).card) :=
  commonFace Fin.castSuccEmb hP.extendsDomain.visible hP.extendsDomain.restrict
    Fin.castSuccEmb hC.extendsDomain.visible hC.extendsDomain.restrict (rootFace k).card

/-- The root cell of a root-face cell of the donor. -/
noncomputable def rootCell (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    Cell pR.scheme.scheme :=
  SemScheme.castCell hP.extendsDomain.restrict
    ((bP Fin.castSuccEmb hP.extendsDomain.visible (rootFace k).card).symm a).1

theorem toCell_rootCell (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    toCell P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
      (SemScheme.castCell hP.extendsDomain.restrict.symm (rootCell hP a)) = a.1 :=
  toCell_belowEquiv_symm_val P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
    (BJ' := (Finset.univ, (rootFace k).card)) (BJ := (rootFace k, (rootFace k).card)) rfl a

theorem faceOf_val (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    (faceOf hP hC a).1 = toCell C.scheme.scheme Fin.castSuccEmb hC.extendsDomain.visible
      (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a)) :=
  commonFace_val Fin.castSuccEmb hP.extendsDomain.visible hP.extendsDomain.restrict
    Fin.castSuccEmb hC.extendsDomain.visible hC.extendsDomain.restrict (rootFace k).card a

theorem scopeP (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    P.scheme.scheme.scope a.1 =
      (pR.scheme.scheme.scope (rootCell hP a)).image Fin.castSuccEmb := by
  rw [← toCell_rootCell hP a]
  exact scope_toCell_castCell hP.extendsDomain.restrict (rootCell hP a)

theorem scopeC (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    C.scheme.scheme.scope (faceOf hP hC a).1 =
      (pR.scheme.scheme.scope (rootCell hP a)).image Fin.castSuccEmb := by
  rw [faceOf_val hP hC a]
  exact scope_toCell_castCell hC.extendsDomain.restrict (rootCell hP a)

/-- The rows of two cofaces agree on the root, through the identification. -/
theorem row_of_cofaces (a : P.scheme.scheme.below (rootFace k, (rootFace k).card))
    (d : P.scheme.scheme.below (P.scheme.scheme.cell a.1))
    (hd : GradedLe (C.scheme.scheme.cell (faceOf hP hC ⟨d.1, d.2.trans a.2⟩).1)
      (C.scheme.scheme.cell (faceOf hP hC a).1)) :
    P.scheme.rows.E a.1 d =
      C.scheme.rows.E (faceOf hP hC a).1 ⟨(faceOf hP hC ⟨d.1, d.2.trans a.2⟩).1, hd⟩ := by
  have hda : P.scheme.scheme.scope d.1 ⊆ rootFace k := d.2.1.trans a.2.1
  obtain ⟨d'', hd''⟩ := exists_toCell_eq (D := P.scheme.scheme) (f := Fin.castSuccEmb)
    (hr := hP.extendsDomain.visible) hda
  -- the argument as a cell of the restricted donor, below the root cell
  have hle : GradedLe (P.scheme.scheme.cell (toCell P.scheme.scheme Fin.castSuccEmb
      hP.extendsDomain.visible d''))
      (P.scheme.scheme.cell (toCell P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
        (SemScheme.castCell hP.extendsDomain.restrict.symm (rootCell hP a)))) := by
    rw [hd'', toCell_rootCell hP a]
    exact d.2
  have hle' := (gradedLe_restrictFace_iff P.scheme.scheme Fin.castSuccEmb
    hP.extendsDomain.visible).mpr hle
  let dR : pR.scheme.scheme.below (pR.scheme.scheme.cell (rootCell hP a)) :=
    ⟨SemScheme.castCell hP.extendsDomain.restrict d'',
      gradedLe_castCell hP.extendsDomain.restrict hle'⟩
  -- the donor side, read through the root
  have hL : P.scheme.rows.E a.1 d = pR.scheme.rows.E (rootCell hP a) dR := by
    have e1 : P.scheme.rows.E a.1 d = P.scheme.rows.E (toCell P.scheme.scheme Fin.castSuccEmb
        hP.extendsDomain.visible (SemScheme.castCell hP.extendsDomain.restrict.symm
          (rootCell hP a)))
        ⟨toCell P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible d'', hle⟩ :=
      E_congr P.scheme.rows (toCell_rootCell hP a).symm d _ hd''.symm
    have e2 : (P.scheme.restrictFace Fin.castSuccEmb hP.extendsDomain.visible).rows.E
        (SemScheme.castCell hP.extendsDomain.restrict.symm (rootCell hP a)) ⟨d'', hle'⟩ =
        pR.scheme.rows.E (rootCell hP a) dR :=
      (rows_castCell hP.extendsDomain.restrict _ ⟨d'', hle'⟩
        (gradedLe_castCell hP.extendsDomain.restrict hle')).symm
    exact e1.trans e2
  -- the private side, read through the root
  have hd3 : ((bP Fin.castSuccEmb hP.extendsDomain.visible (rootFace k).card).symm
      ⟨d.1, d.2.trans a.2⟩).1 = d'' := by
    apply toCell_injective P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
    rw [hd'']
    exact toCell_belowEquiv_symm_val P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
      (BJ' := (Finset.univ, (rootFace k).card)) (BJ := (rootFace k, (rootFace k).card)) rfl _
  have hrc : rootCell hP ⟨d.1, d.2.trans a.2⟩ =
      SemScheme.castCell hP.extendsDomain.restrict d'' := by
    unfold rootCell
    rw [hd3]
  have hleC : GradedLe ((C.scheme.restrictFace Fin.castSuccEmb hC.extendsDomain.visible).scheme.cell
      (SemScheme.castCell hC.extendsDomain.restrict.symm dR.1))
      ((C.scheme.restrictFace Fin.castSuccEmb hC.extendsDomain.visible).scheme.cell
        (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a))) :=
    gradedLe_castCell hC.extendsDomain.restrict.symm dR.2
  have hR : C.scheme.rows.E (faceOf hP hC a).1 ⟨(faceOf hP hC ⟨d.1, d.2.trans a.2⟩).1, hd⟩ =
      pR.scheme.rows.E (rootCell hP a) dR := by
    have e1 : C.scheme.rows.E (faceOf hP hC a).1 ⟨(faceOf hP hC ⟨d.1, d.2.trans a.2⟩).1, hd⟩ =
        C.scheme.rows.E (toCell C.scheme.scheme Fin.castSuccEmb hC.extendsDomain.visible
          (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a)))
          ⟨toCell C.scheme.scheme Fin.castSuccEmb hC.extendsDomain.visible
            (SemScheme.castCell hC.extendsDomain.restrict.symm dR.1),
            gradedLe_of_restrictFace C.scheme.scheme Fin.castSuccEmb hC.extendsDomain.visible
              hleC⟩ :=
      E_congr C.scheme.rows (faceOf_val hP hC a) _ _ (by
        rw [faceOf_val hP hC ⟨d.1, d.2.trans a.2⟩, hrc])
    have e2 : (C.scheme.restrictFace Fin.castSuccEmb hC.extendsDomain.visible).rows.E
        (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a))
        ⟨SemScheme.castCell hC.extendsDomain.restrict.symm dR.1, hleC⟩ =
        pR.scheme.rows.E (rootCell hP a) dR :=
      rows_castCell hC.extendsDomain.restrict.symm (rootCell hP a) dR hleC
    exact e1.trans e2
  exact hL.trans hR.symm

/-- Two cofaces of one type have a literal common root along the initial face. -/
noncomputable def commonRoot_of_cofaces : LowOnly.CommonRoot P.scheme C.scheme where
  A := rootFace k
  B := rootFace k
  A_mem := hP.extendsDomain.visible
  B_mem := hC.extendsDomain.visible
  card := rfl
  face := faceOf hP hC
  grade a := (commonFace_grade Fin.castSuccEmb hP.extendsDomain.visible
    hP.extendsDomain.restrict Fin.castSuccEmb hC.extendsDomain.visible
    hC.extendsDomain.restrict (rootFace k).card a).symm
  scope a b := by rw [scopeP hP a, scopeP hP b, scopeC hP hC a, scopeC hP hC b]
  row := row_of_cofaces hP hC

/-- The labels of two cofaces agree on the common root. -/
theorem shared_of_cofaces : (commonRoot_of_cofaces hP hC).Shared P.label C.label := by
  intro a
  change P.label a.1 = C.label (faceOf hP hC a).1
  have hPl := (typeMap_eq_some_iff_labels Fin.castSuccEmb P pR hP.extendsDomain.visible
    hP.extendsDomain.restrict).mp hP
    (SemScheme.castCell hP.extendsDomain.restrict.symm (rootCell hP a))
  have hCl := (typeMap_eq_some_iff_labels Fin.castSuccEmb C pR hC.extendsDomain.visible
    hC.extendsDomain.restrict).mp hC
    (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a))
  rw [← toCell_rootCell hP a, faceOf_val hP hC a]
  exact hPl.trans hCl.symm

end CommonRoot

/-! ## The family from the first-loss acquisition -/

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- **The gate-free LOW family from the first-loss acquisition.**  In a model of characteristic
arity `K > 0` without globally rigid cores, over any actual root `t ↦ p` and any legal donor
coface `q` of `p` with tops of grade at most `K`: an actual private context `u ↦ CT` containing
the root, an enlarged donor `Q'` restricting to `q` along the extended root embedding, both
cofaces of one type `pR` along `Fin.castSuccEmb`, and KVC's family `F` on their schemes with the
donor labelling `Q'.label`, the root along the initial face, the owner and low source both `⊤`
in the actual private labelling, and every pair `(Q'.label, CT.label, b)` admissible at every
grade for every cutoff `b` visible at `min j K`. -/
theorem exists_lowOnlyFamily_of_tail (hcons : R.IsExactParentConsistent) {K : ℕ}
    (hcoin : KnightRealization.IsCoinitial {x : R.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K) (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore R B)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : R.eval t = some p) (q : S α.1 (n + 1))
    (hq : IsCoface p q) (hqK : ∀ d, q.label d = ⊤ → q.scheme.scheme.grade d ≤ K) :
    ∃ (k : ℕ) (u : Fin (k + 1) ↪ M) (CT : S α.1 (k + 1)) (e : Fin n ↪ Fin k)
      (pR : S α.1 k) (Q' : S α.1 (k + 1)),
      R.eval u = some CT ∧ (e.trans Fin.castSuccEmb).trans u = t ∧
      IsCoface pR CT ∧ IsCoface pR Q' ∧ typeMap (FixedHeight.extendFace e) Q' = some q ∧
      ∃ F : LowOnly.Family Q'.scheme CT.scheme K,
        F.p = Q'.label ∧ F.root.A = rootFace k ∧ F.root.B = rootFace k ∧
        CT.label F.gap.c = ⊤ ∧ CT.label F.gap.r.1 = ⊤ ∧
        ∀ (j : ℕ) (b : ExtOrd), SelfVis (min j K) b →
          F.Admissible j ⟨Q'.label, CT.label, b⟩ := by
  obtain ⟨m, Cov, Q, hQ, hQK, k, g, c, hc, e, het, hvg, hvg', H, hH, hfull, x, o, hxs, hxtop, hxH,
    hoH, hocell, hxo, hgap⟩ := FirstLossAcquisition.first_loss_of_tail hcons hcoin hKpos hres t p hp
  set g₁ : Fin (k + 1) ↪ Fin m := snoc g c hc with hg₁def
  have hg : Fin.castSuccEmb.trans g₁ = g := castSuccEmb_trans_snoc g c hc
  -- the two face types of the cover: the smaller face `pR`, the larger face `CT`
  set pR : S α.1 k := Q.restrictFace g hvg with hpRdef
  set CT : S α.1 (k + 1) := Q.restrictFace g₁ hvg' with hCTdef
  have hpR : typeMap g Q = some pR := typeMap_eq_some g Q hvg
  have hCT : typeMap g₁ Q = some CT := typeMap_eq_some g₁ Q hvg'
  have hcofCT : IsCoface pR CT := by
    change typeMap Fin.castSuccEmb CT = some pR
    rw [typeMap_trans Fin.castSuccEmb g₁ Q CT hCT, hg]
    exact hpR
  -- the root type is the restriction of `pR` along `e`
  have hep : typeMap e pR = some p := by
    rw [typeMap_trans e g Q pR hpR]
    have h := hcons Cov Q (e.trans g) hQ
    rw [het, hp] at h
    exact h.symm
  have hRtops : ∀ d, pR.label d = ⊤ → pR.scheme.scheme.grade d ≤ K := fun d hd =>
    (FirstLossAcquisition.face_top_grade_le hpR d hd).trans_eq hQK
  -- the enlarged donor
  obtain ⟨Q', hcofQ', hQ'e, hQ'K⟩ :=
    FirstLossAcquisition.exists_enlarged_donor pR e p hep hRtops q hq hqK
  -- the owner and the low source as cells of the private face
  have hos : Q.scheme.scheme.scope o = Finset.univ.image g₁ := congrArg Prod.fst hocell
  have hog : Q.scheme.scheme.grade o = K := congrArg Prod.snd hocell
  obtain ⟨oC, hoC⟩ := exists_toCell_eq (D := Q.scheme.scheme) (f := g₁) (hr := hvg')
    (Finset.subset_of_eq hos)
  obtain ⟨xC, hxC⟩ := exists_toCell_eq (D := Q.scheme.scheme) (f := g₁) (hr := hvg') hxs
  have hxoC : GradedLe (CT.scheme.scheme.cell xC) (CT.scheme.scheme.cell oC) :=
    (gradedLe_restrictFace_iff Q.scheme.scheme g₁ hvg').mpr (by rw [hoC, hxC]; exact hxo)
  have hoCg : CT.scheme.scheme.grade oC = K := by
    change Q.scheme.scheme.grade (toCell Q.scheme.scheme g₁ hvg' oC) = K
    rw [hoC]; exact hog
  have hb1 := gradedLe_of_restrictFace Q.scheme.scheme g₁ hvg' hxoC
  have hb2 := gradedLe_of_restrictFace Q.scheme.scheme g₁ hvg'
    (GradedLe.refl (CT.scheme.scheme.cell oC))
  let gap : LowOnly.SourceGap CT.scheme K :=
    { c := oC
      c_grade := hoCg
      r := ⟨xC, hxoC⟩
      gap_c := by
        have h := hgap ⟨o, GradedLe.refl _⟩ hoH
        change extVisibilityReplace (Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
          ⟨toCell Q.scheme.scheme g₁ hvg' xC, hb1⟩) K K <
          Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
            ⟨toCell Q.scheme.scheme g₁ hvg' oC, hb2⟩
        calc extVisibilityReplace (Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
              ⟨toCell Q.scheme.scheme g₁ hvg' xC, hb1⟩) K K
            = extVisibilityReplace (Q.scheme.rows.E o ⟨x, hxo⟩) K K :=
              congrArg (fun z => extVisibilityReplace z K K)
                (E_congr Q.scheme.rows hoC _ _ hxC)
          _ < Q.scheme.rows.E o ⟨o, GradedLe.refl _⟩ := h
          _ = Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
              ⟨toCell Q.scheme.scheme g₁ hvg' oC, hb2⟩ :=
              (E_congr Q.scheme.rows hoC _ _ hoC).symm }
  -- the common root and the family
  let root := commonRoot_of_cofaces hcofQ' hcofCT
  have hshared : root.Shared Q'.label CT.label := shared_of_cofaces hcofQ' hcofCT
  have hroot_sub : root.B ⊆ CT.scheme.scheme.scope gap.c := by
    intro y _
    change y ∈ Finset.univ.filter (fun j => g₁ j ∈ Q.scheme.scheme.scope
      (toCell Q.scheme.scheme g₁ hvg' oC))
    rw [Finset.mem_filter, hoC, hos]
    exact ⟨Finset.mem_univ _, Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩
  -- a root-face cell of the private face, as a cell of the cover, has scope inside `g`
  have hface_scope : ∀ a : Q'.scheme.scheme.below (rootFace k, (rootFace k).card),
      Q.scheme.scheme.scope (toCell Q.scheme.scheme g₁ hvg' (root.face a).1) ⊆
        Finset.univ.image g := by
    intro a
    have him := image_scope_restrictFace Q.scheme.scheme g₁ hvg' (root.face a).1
    rw [← him]
    intro y hy
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hy
    have hzB : z ∈ rootFace k := (root.face a).2.1 hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hzB
    rw [← hg]
    exact Finset.mem_image_of_mem _ (Finset.mem_univ i)
  have hgg₁ : Finset.univ.image g ⊆ Finset.univ.image g₁ := by
    intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    rw [← snoc_apply_castSucc g c hc i]
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  let F : LowOnly.Family Q'.scheme CT.scheme K :=
    { root := root
      gap := gap
      p := Q'.label
      p_lawful := Q'.respects
      top_grade := hQ'K
      root_sub := hroot_sub
      root_gap := by
        intro a ht
        -- the root top is a retained top of the smaller face, below the owner
        have hlab : Q.label (toCell Q.scheme.scheme g₁ hvg' (root.face a).1) = ⊤ := by
          change CT.label (root.face a).1 = ⊤
          rw [← hshared a]
          exact ht
        have hmem : toCell Q.scheme.scheme g₁ hvg' (root.face a).1 ∈ H :=
          hfull _ (hface_scope a) hlab
        have hbelow : GradedLe (Q.scheme.scheme.cell (toCell Q.scheme.scheme g₁ hvg'
            (root.face a).1)) (Q.scheme.scheme.cell o) := by
          rw [hocell]
          refine ⟨(hface_scope a).trans hgg₁, ?_⟩
          change Q.scheme.scheme.grade _ ≤ K
          rw [← hQK]
          exact grade_le_topGrade_of_top hlab
        have h := hgap ⟨_, hbelow⟩ hmem
        have hb3 : GradedLe (CT.scheme.scheme.cell (root.face a).1) (CT.scheme.scheme.cell oC) :=
          ⟨(root.face a).2.1.trans hroot_sub,
            (root.grade a).symm.trans_le ((hQ'K a.1 ht).trans_eq hoCg.symm)⟩
        have hb3' := gradedLe_of_restrictFace Q.scheme.scheme g₁ hvg' hb3
        change extVisibilityReplace (Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
          ⟨toCell Q.scheme.scheme g₁ hvg' xC, hb1⟩) K K <
          Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
            ⟨toCell Q.scheme.scheme g₁ hvg' (root.face a).1, hb3'⟩
        calc extVisibilityReplace (Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
              ⟨toCell Q.scheme.scheme g₁ hvg' xC, hb1⟩) K K
            = extVisibilityReplace (Q.scheme.rows.E o ⟨x, hxo⟩) K K :=
              congrArg (fun z => extVisibilityReplace z K K)
                (E_congr Q.scheme.rows hoC _ _ hxC)
          _ < Q.scheme.rows.E o ⟨_, hbelow⟩ := h
          _ = Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
              ⟨toCell Q.scheme.scheme g₁ hvg' (root.face a).1, hb3'⟩ :=
              (E_congr Q.scheme.rows hoC _ _ rfl).symm }
  refine ⟨k, g₁.trans Cov, CT, e, pR, Q', ?_, ?_, hcofCT, hcofQ', hQ'e, F, rfl, rfl, rfl,
    ?_, ?_, ?_⟩
  · have h := hcons Cov Q g₁ hQ
    rw [h]
    exact hCT
  · rw [Function.Embedding.trans_assoc, ← Function.Embedding.trans_assoc Fin.castSuccEmb, hg,
      ← Function.Embedding.trans_assoc]
    exact het
  · change Q.label (toCell Q.scheme.scheme g₁ hvg' oC) = ⊤
    rw [hoC]
    exact mem_topSet.mp (hH.subset hoH)
  · change Q.label (toCell Q.scheme.scheme g₁ hvg' xC) = ⊤
    rw [hxC]
    exact hxtop
  · intro j b hb
    exact
      { lawfulP := Q'.respects.toBelow _
        lawfulC := CT.respects.toBelow _
        shared := hshared
        futureP := fun d _ => SelfVis.mono (show SelfVis (Q'.scheme.scheme.grade d) (Q'.label d)
          from (Q'.respects.orderly d).symm) (Q'.scheme.scheme.grade_pos d)
        futureC := fun d _ => SelfVis.mono (show SelfVis (CT.scheme.scheme.grade d) (CT.label d)
          from (CT.respects.orderly d).symm) (CT.scheme.scheme.grade_pos d)
        cutoff := hb
        low := fun _ _ d hd => by
          have hd' : Q'.label d = ⊤ := hd
          exact le_top.trans_eq hd'.symm }

end VaughtConjecture.Knight.FirstLossLowFamily

end

end _Consolidated_029

-- Source: VaughtConjecture.Knight.HollowGrowthPadding
section _Consolidated_030

/-! # Positive-root calibration over arbitrary public roots

Pad the realized root by one actual point and enlarge the legal donor with
the constructed ordinary coatom supplier. The scalar receiving template
then has a positive graded root, while the original donor stays a literal
face. No growth physical receiver or stable occurrence is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthTemplate
open TypeTower StageType KnightRealization Value ExtOrd CappedDonor
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- Arbitrary-root acquisition, including the empty root. The padded donor
is legal and restricts literally to the original donor at `extendFace`.
The extra root point is actual, but the padded donor is not claimed realized. -/
theorem acquire_padded (hM : W.IsModel) (hg : W.HasTopGradeGrowth) (hh : W.IsHollow)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) (floor : ℕ) :
    ∃ (z : M) (hz : z ∉ Set.range t) (pR : S α.1 (n + 1)),
      W.eval (snoc t z hz) = some pR ∧ IsCoface p pR ∧
      ∃ Q : S α.1 (n + 1 + 1), IsCoface pR Q ∧
        typeMap (FixedHeight.extendFace Fin.castSuccEmb) Q = some q ∧
        ∃ D : HollowGrowthReference.Data (W := W) (snoc t z hz) pR (donorRequests Q)
          (n + 1 + 1) floor, Nonempty (Input Q D) := by
  obtain ⟨z, hz, pR, _, hco, heval⟩ := hM.highGradeDominance t p hp 0 stage_pos
  obtain ⟨Q, hQ, hkeep⟩ := FixedHeight.pinnedCofaceLift (CanonicalCoatomSupply.supply α.2)
    1 (by omega) pR Fin.castSuccEmb p hco q hq
  obtain ⟨D, hD⟩ := acquire Q hM hg hh (Nat.succ_pos n) heval hQ floor
  exact ⟨z, hz, pR, heval, hco, Q, hQ, hkeep, D, hD⟩

/-- The donor restriction after padding still has the original public root
and the same new donor point. This is the tuple equation a later model
application will need; padding has not changed the requested one-point support. -/
theorem donor_tuple {n : ℕ} (t : Fin n ↪ M) (z : M) (hz : z ∉ Set.range t)
    (y : M) (hy : y ∉ Set.range (snoc t z hz)) :
    (FixedHeight.extendFace Fin.castSuccEmb).trans (snoc (snoc t z hz) y hy) =
      snoc t y (fun h => hy (by
        obtain ⟨i, hi⟩ := h
        exact ⟨Fin.castSucc i, (snoc_apply_castSucc t z hz i).trans hi⟩)) := by
  apply Function.Embedding.ext
  intro i
  refine Fin.lastCases ?_ (fun k => ?_) i
  · simp only [Function.Embedding.trans_apply, FixedHeight.extendFace_last, snoc_apply_last]
  · simp only [Function.Embedding.trans_apply, FixedHeight.extendFace_castSucc,
      Fin.castSuccEmb_apply, snoc_apply_castSucc]

end VaughtConjecture.Knight.HollowGrowthTemplate

end

end _Consolidated_030

-- Source: VaughtConjecture.Knight.TargetGradeLifting
section _Consolidated_031

/-! # Target-grade induction for original-cap lifting

The induction ranges over all graded pairs on one actual carrier, including
scope-raising clauses. It is not a bountifulness assumption on an unfinished
output. Literal separated-layer transport supplies the lower clauses when a
successor is installed. Native repair and independent bottom supply remain
separate construction obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.TargetGradeLifting
open Transform Value ExtOrd AmalgamationPlan CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  (sem : Semantics D)

/-- Every valid pair up to a target grade; no completeness assertion is included. -/
def Through (r : ℕ) : Prop :=
  ∀ {I J : Finset ι × ℕ}, I ∈ Plan.gradedPlan D.plan →
    J ∈ Plan.gradedPlan D.plan → (h : GradedLe I J) → J.2 ≤ r → CappedLift sem h

theorem zero : Through sem 0 := by
  intro I J _ hJ _ hj
  exact False.elim ((not_lt_of_ge hj) (Plan.mem_gradedPlan.mp hJ).2.1)

/-- The successor ledger requires only the genuinely new same-grade clauses.
All lower-source grade changes are constructed using the lawful upper ambient. -/
theorem successor {r : ℕ} (hprev : Through sem r)
    (hnext : ∀ (C B : Finset ι), (C, r + 1) ∈ Plan.gradedPlan D.plan →
      (B, r + 1) ∈ Plan.gradedPlan D.plan → (h : C ⊆ B) →
      CappedLift sem (show GradedLe (C, r + 1) (B, r + 1) from ⟨h, le_rfl⟩)) :
    Through sem (r + 1) := by
  rintro ⟨C, i⟩ ⟨B, j⟩ hC hB h hj
  by_cases hi : i ≤ r
  · have hBi : (B, i) ∈ Plan.gradedPlan D.plan := Plan.mem_gradedPlan.mpr
      ⟨(Plan.mem_gradedPlan.mp hB).1, (Plan.mem_gradedPlan.mp hC).2.1,
        h.2.trans (Plan.mem_gradedPlan.mp hB).2.2⟩
    exact (hprev hC hBi (show GradedLe (C, i) (B, i) from ⟨h.1, le_rfl⟩) hi).raise_target
      (h := h.1) h.2
  · have hi' : i = r + 1 := by have := h.2; dsimp only at hj this; omega
    have hj' : j = r + 1 := by have := h.2; dsimp only at hj this; omega
    subst i; subst j
    exact hnext C B hC hB h.1

/-- Restore lower labels above the owner from the already proved target-grade
induction hypothesis. The lower ambient is constructed by the splice theorem.
The lawful owner-capped repair is an internal composition input, not a claim
that its source producer has been supplied. -/
theorem restore {C B : Finset ι} {j : ℕ} (hprev : Through sem j)
    (hC : (C, j) ∈ Plan.gradedPlan D.plan) (hB : (B, j) ∈ Plan.gradedPlan D.plan)
    (hCB : C ⊆ B)
    {p : D.below (C, j + 1) → ExtOrd} {u q : D.below (B, j + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (C, j + 1) p)
    (hu : RespectsSemanticsBelow sem (B, j + 1) u)
    {M γ : ExtOrd} (hM : SelfVis (j + 1) M) (hγM : γ ≤ M)
    (hread : ∀ d, u (CellScheme.below.mono
      (show GradedLe (C, j + 1) (B, j + 1) from ⟨hCB, le_rfl⟩) d) = min (p d) M)
    (hmax : ∀ d : D.below (C, j + 1), D.grade d.1 = j + 1 → p d ≤ M)
    (hcap : ∀ d, min (u d) γ = min (q d) γ) :
    ∃ r, RespectsSemanticsBelow sem (B, j + 1) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, r (CellScheme.below.mono
        (show GradedLe (C, j + 1) (B, j + 1) from ⟨hCB, le_rfl⟩) d) = p d := by
  obtain ⟨r, hr, hread', hcap', _⟩ := SingleFaceTailRestoration.exists_restore sem hCB
    (hprev hC hB ⟨hCB, le_rfl⟩ le_rfl) hp hu hM hread hmax
  exact ⟨r, hr, fun d => (GradeTailRestoration.cap_below (hcap' d) hγM).trans (hcap d), hread'⟩

/-- The induction invariant gives bountifulness of the actual grade-cut
semantics, not of the unfilled full carrier. The cut retains the point plan;
this statement does not add missing higher owners. -/
theorem gradeCut_bountiful {r : ℕ} (hr : 0 < r) (hprev : Through sem r) :
    (GradeCutBoundary.rows D r sem).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (fun d => GradeCutBoundary.grade_bound D r d) hr
  intro C B i hC hB hi hCB
  apply (GradeCutLifting.lift_iff sem r
    (show GradedLe (C, i) (B, i) from ⟨hCB, le_rfl⟩) hi).mpr
  exact hprev hC hB ⟨hCB, le_rfl⟩ hi

section Transport
variable (Q : Type*) [Fintype Q] (k : ℕ) (hk : 0 < k) (hA : k ≤ A.card)
  (hs : ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d))
  (out : Semantics (SourceLayerCarrier.scheme D Q k hk hA))
  (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
    out.E (SourceLayerCarrier.toCell D Q k hk hA (.inl c))
      (SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA hs c d) = sem.E c d)

include hrow in
/-- Transfer the complete lower induction invariant through literal installation.
Retained proper owners may be above the new grade; only full-scope separation
is used. The generic row premise must be discharged by the concrete installer. -/
theorem through_separated {r : ℕ} (hrk : r < k) (hprev : Through sem r) :
    Through out r := by
  intro I J hI hJ h hj
  apply SeparatedLayerFace.lift D Q k hk hA hs sem out hrow h
    (fun hn => (not_le_of_gt hrk) (hn.2.trans hj))
  exact hprev hI hJ h hj
end Transport

end
end VaughtConjecture.Knight.TargetGradeLifting

end

end _Consolidated_031

-- Source: VaughtConjecture.Knight.TopFreePinnedExtension
section _Consolidated_032

/-! # Top-free pinned extensions for capped requests

The exact finite supplier is capped only after choosing a proper self-visible bound
above the entire old master and the observation cutoff. The master stays literal;
the donor retains its exact scheme and every observation, but need not retain tops.
No self-visibility of the observation cutoff itself is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.TopFreePinnedExtension
open TypeTower StageType Value ExtOrd FixedHeight CellScheme.restrictFace

variable {β : LimitStage} {n m : ℕ}

noncomputable def cap (Q : S β.1 (n + 1)) (γ : ExtOrd)
    (hγ : extVisibilityReplace γ (n + 1) (n + 1) = γ) (hγβ : γ < ofOrd β.1) :
    S β.1 (n + 1) where
  scheme := Q.scheme
  label d := min (Q.label d) γ
  label_bound _ := Or.inl ((min_le_right _ _).trans_lt hγβ)
  respects := FiniteCutCapping.respects_cap Q.respects hγ

theorem cap_typeMap_fixed (Q : S β.1 (n + 1)) (γ : ExtOrd)
    (hγ : extVisibilityReplace γ (n + 1) (n + 1) = γ) (hγβ : γ < ofOrd β.1)
    (f : Fin m ↪ Fin (n + 1)) (P : S β.1 m) (hf : typeMap f Q = some P)
    (hP : ∀ d, P.label d ≤ γ) : typeMap f (cap Q γ hγ hγβ) = some P := by
  have hv := (typeMap_isSome_iff f Q).mp (by rw [hf]; rfl)
  have he := Option.some.inj ((typeMap_eq_some f Q hv).symm.trans hf)
  subst P
  rw [typeMap_eq_some f (cap Q γ hγ hγβ) hv]
  congr 1
  refine StageType.ext (t₁ := (cap Q γ hγ hγβ).restrictFace f hv)
    (t₂ := Q.restrictFace f hv) rfl ?_
  apply heq_of_eq
  funext d
  exact min_eq_left (hP d)

/-- An arbitrary prescribed donor over a visible face of a top-free master is
received at any proper observation cutoff by a top-free literal master extension.
Includes the empty master/root, bottom cutoff and donor labels equal to top. -/
theorem exists_pinned {N n : ℕ} (P : S β.1 N) (hP : ∀ d, P.label d ≠ ⊤)
    (g : Fin n ↪ Fin N) (p : S β.1 n) (hg : typeMap g P = some p)
    (q : S β.1 (n + 1)) (hq : IsCoface p q)
    (δ : ExtOrd) (hδ : δ < ofOrd β.1) :
    ∃ Q : S β.1 (N + 1), IsCoface P Q ∧ (∀ d, Q.label d ≠ ⊤) ∧
      ∃ q' : S β.1 (n + 1), typeMap (extendFace g) Q = some q' ∧
        ∃ he : q'.scheme = q.scheme,
          ∀ d, min (q'.label d) δ = min (q.label (SemScheme.castCell he d)) δ := by
  classical
  obtain ⟨Q, hQP, hQq⟩ :=
    pinnedCofaceSupply_of_supply (CanonicalCoatomSupply.supply β.2) P g p hg q hq
  let v : Cell P.scheme.scheme ⊕ Unit → ExtOrd := Sum.elim P.label (fun _ => δ)
  have hv : ∀ i, v i < ofOrd β.1 := by
    intro i
    cases i with
    | inl d => exact (P.label_bound d).resolve_right (hP d)
    | inr u => exact hδ
  obtain ⟨γ, hγ, _, hvγ, hγβ⟩ :=
    FiniteCutCapping.exists_cap_below_limit v β.2 hv (N + 1)
  have hδγ : δ ≤ γ := hvγ (.inr ())
  have hPγ : ∀ d, P.label d ≤ γ := fun d => hvγ (.inl d)
  let Q' := cap Q γ hγ hγβ
  have hqvis := (typeMap_isSome_iff (extendFace g) Q).mp (by rw [hQq]; rfl)
  have he := Option.some.inj ((typeMap_eq_some (extendFace g) Q hqvis).symm.trans hQq)
  subst q
  refine ⟨Q', cap_typeMap_fixed Q γ hγ hγβ Fin.castSuccEmb P hQP hPγ,
    fun d => ne_top_of_lt ((min_le_right (Q.label d) γ).trans_lt hγβ),
    Q'.restrictFace (extendFace g) hqvis, typeMap_eq_some (extendFace g) Q' hqvis, rfl, ?_⟩
  intro d
  change min (min _ γ) δ = min _ δ
  rw [min_assoc, min_eq_right hδγ]
  rfl

end VaughtConjecture.Knight.TopFreePinnedExtension

end

end _Consolidated_032

-- Source: VaughtConjecture.Knight.TopFreeCapHenkin
section _Consolidated_033

/-! # Capped scheduling with top-free masters

Requests specify a whole coface and an observation cutoff. The existence endpoint
uses the shared finite-master dense-set scheduler: absorb the root, then resolve
the request permanently. Each finite step uses the constructed top-free pinned
extension, and every union label comes from a top-free finite master.

The historical repeated-run statements remain for compatibility, but neither
existence endpoint uses them. Only the donor is approximated at a cutoff; the old
master is always retained literally. No exact realization of a top donor is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.TopFreeCapHenkin
open TypeTower StageType Value ExtOrd KnightRealization FixedHeight AmalgamationPlan
universe w
variable {β : LimitStage} {M : Type w}

structure State (β : LimitStage) (M : Type w) extends RunState β M where
  proper : ∀ d, P.label d ≠ ⊤

theorem State.topFree (st : State β M) {n : ℕ} (t : Fin n ↪ M)
    (p : S β.1 n) (hp : st.A.eval t = some p) : ∀ d, p.label d ≠ ⊤ := by
  obtain ⟨f, rfl⟩ := st.hM t (by rw [hp]; rfl)
  have hf : typeMap f st.P = some p := (st.hA.consistent _ _ f st.htup).symm.trans hp
  have hv := (typeMap_isSome_iff f st.P).mp (by rw [hf]; rfl)
  have he := Option.some.inj ((typeMap_eq_some f st.P hv).symm.trans hf)
  subst p
  exact fun d => st.proper _

noncomputable def initial (β : LimitStage) (M : Type w) : State β M :=
  { initState β M with
    proper := by
      intro d
      have hp := (initState β M).P.scheme.scheme.grade_pos d
      have h := FiniteCoverReceiving.grade_le_points (initState β M).P.scheme d
      change (initState β M).P.scheme.scheme.grade d ≤ 0 at h
      omega }

theorem install (st : State β M) {y : M} (hy : y ∉ Set.range st.tup)
    (Q : S β.1 (st.N + 1)) (hQ : IsCoface st.P Q) (hproper : ∀ d, Q.label d ≠ ⊤) :
    ∃ st' : State β M, Extends st.A st'.A ∧ Set.range st.tup ⊆ Set.range st'.tup ∧
      st'.A.eval (snoc st.tup y hy) = some Q ∧ y ∈ Set.range st'.tup := by
  let st' : State β M := ⟨RunState.ofMaster ⟨_, snoc st.tup y hy, Q⟩, hproper⟩
  have hm : st.toRunState.master ≤ st'.toRunState.master :=
    ⟨Fin.castSuccEmb, castSuccEmb_trans_snoc st.tup y hy, hQ⟩
  exact ⟨st', RunState.extends_of_master hm, hm.range_mono, st'.htup,
    ⟨Fin.last _, snoc_apply_last st.tup y hy⟩⟩

abbrev Request (β : LimitStage) (M : Type w) :=
  Σ n, (Fin n ↪ M) × Σ p : S β.1 n,
    {q : S β.1 (n + 1) // IsCoface p q} × {ν : Ordinal.{0} // ν < β.1}

def Applicable (A : KnightRealization β M) : Request β M → Prop
  | ⟨_, t, p, _, _⟩ => A.eval t = some p

def Serves (A : KnightRealization β M) : Request β M → Prop
  | ⟨n, t, _, q, ν⟩ =>
    ∃ (y : M) (hy : y ∉ Set.range t) (r : S β.1 (n + 1)),
      A.eval (snoc t y hy) = some r ∧ ∃ he : r.scheme = q.1.scheme,
        ∀ d, min (r.label d) (ofOrd ν.1) =
          min (q.1.label (SemScheme.castCell he d)) (ofOrd ν.1)

theorem service [Infinite M] (st : State β M) (r : Request β M)
    (hr : Applicable st.A r) :
    ∃ st' : State β M, Extends st.A st'.A ∧ Set.range st.tup ⊆ Set.range st'.tup ∧
      Serves st'.A r := by
  obtain ⟨n, t, p, q, ν⟩ := r
  obtain ⟨f, hf⟩ := st.hM t (by rw [show st.A.eval t = some p from hr]; rfl)
  have hface : typeMap f st.P = some p := by
    have hh := st.hA.consistent _ _ f st.htup
    rw [hf] at hh
    exact hh.symm.trans hr
  obtain ⟨Q, hQP, hQtop, q', hQq, he, hcap⟩ := TopFreePinnedExtension.exists_pinned
    st.P st.proper f p hface q.1 q.2 (ofOrd ν.1) (ofOrd_lt_ofOrd.mpr ν.2)
  obtain ⟨y, hy, _⟩ := exists_fresh st.hA.finite st.tup
  obtain ⟨st', hext, hrange, hQ, _⟩ := install st hy Q hQP hQtop
  have hyt : y ∉ Set.range t := by
    rintro ⟨i, rfl⟩
    exact hy ⟨f i, congrArg (fun e : Fin n ↪ M => e i) hf⟩
  refine ⟨st', hext, hrange, y, hyt, q', ?_, he, hcap⟩
  have htup : (extendFace f).trans (snoc st.tup y hy) = snoc t y hyt := by
    subst t
    exact extendFace_trans_snoc f hy hyt
  rw [← htup]
  rw [st'.hA.consistent _ Q (extendFace f) hQ]
  exact hQq

theorem absorb (st : State β M) {x : M} (hx : x ∉ Set.range st.tup) :
    ∃ st' : State β M, Extends st.A st'.A ∧ Set.range st.tup ⊆ Set.range st'.tup ∧
      x ∈ Set.range st'.tup := by
  obtain ⟨q, _, hq⟩ := exists_highGrade_coface (CanonicalCoatomSupply.supply β.2)
    st.P 0 β.2.pos
  obtain ⟨Q, hQ, hproper, _⟩ := TopFreePinnedExtension.exists_pinned st.P st.proper
    (Function.Embedding.refl _) st.P (typeMap_refl _) q hq ⊥ (bot_lt_ofOrd _)
  obtain ⟨st', hext, hrange, _, hx'⟩ := install st hx Q hQ hproper
  exact ⟨st', hext, hrange, hx'⟩

def StepServes (A : KnightRealization β M) (st : State β M) : Request β M ⊕ M → Prop
  | .inl r => Applicable A r → Serves st.A r
  | .inr x => x ∈ Set.range st.tup

theorem step [Infinite M] (st : State β M) (i : Request β M ⊕ M) :
    ∃ st' : State β M, Extends st.A st'.A ∧ Set.range st.tup ⊆ Set.range st'.tup ∧
      StepServes st.A st' i := by
  classical
  cases i with
  | inl r =>
    by_cases hr : Applicable st.A r
    · obtain ⟨st', hext, hrange, hs⟩ := service st r hr
      exact ⟨st', hext, hrange, fun _ => hs⟩
    · exact ⟨st, Extends.refl _, subset_rfl, fun h => False.elim (hr h)⟩
  | inr x =>
    by_cases hx : x ∈ Set.range st.tup
    · exact ⟨st, Extends.refl _, subset_rfl, hx⟩
    · exact absorb st hx

noncomputable def run [Infinite M] (e : ℕ → Request β M ⊕ M) : ℕ → State β M
  | 0 => initial β M
  | k + 1 => (step (run e k) (e k)).choose

theorem run_spec [Infinite M] (e : ℕ → Request β M ⊕ M) (k : ℕ) :
    Extends (run e k).A (run e (k + 1)).A ∧
      Set.range (run e k).tup ⊆ Set.range (run e (k + 1)).tup ∧
      StepServes (run e k).A (run e (k + 1)) (e k) :=
  (step (run e k) (e k)).choose_spec

theorem run_chain [Infinite M] (e : ℕ → Request β M ⊕ M) (k : ℕ) :
    Extends (run e k).A (run e (k + 1)).A := (run_spec e k).1

theorem run_range_mono [Infinite M] (e : ℕ → Request β M ⊕ M) {j k : ℕ} (hjk : j ≤ k) :
    Set.range (run e j).tup ⊆ Set.range (run e k).tup := by
  induction hjk with
  | refl => exact subset_rfl
  | step _ ih => exact ih.trans (run_spec e _).2.1

/-- A serviced observation is a literal finite evaluation, so it persists. -/
theorem Serves.mono {A B : KnightRealization β M} (h : Extends A B)
    {r : Request β M} (hr : Serves A r) : Serves B r := by
  obtain ⟨n, t, p, q, ν⟩ := r
  obtain ⟨y, hy, s, hs, he, hcap⟩ := hr
  exact ⟨y, hy, s, h _ _ hs, he, hcap⟩

/-- The cutoff belongs to the task's answer predicate, not to master extension. -/
def task : Request β M → RootedTask knightTower β M
  | r@⟨n, t, p, _, _⟩ => ⟨n, t, p, fun A => Serves A r, fun h hs => hs.mono h⟩

theorem run_receiving [Infinite M] (e : ℕ → Request β M ⊕ M)
    (he : ∀ x k, ∃ m, k ≤ m ∧ e m = x) :
    FiniteCutReceiving (chainLimit fun k => (run e k).A) := by
  intro n t p hp q hq δ hδ hδβ
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < β.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact False.elim (lt_irrefl _ hδ)
    · exact False.elim ((not_lt_of_ge le_top) hδβ)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδβ⟩
  let r : Request β M := ⟨n, t, p, ⟨q, hq⟩, ⟨ν, hν⟩⟩
  obtain ⟨k, hk⟩ := chainLimit_eval_some_exists hp
  obtain ⟨m, hkm, hem⟩ := he (.inl r) k
  have hs := (run_spec e m).2.2
  rw [hem] at hs
  have hr : Applicable (run e m).A r := extends_of_le (run_chain e) hkm _ _ hk
  exact (hs hr).mono (extends_chainLimit (run_chain e) (m + 1))

theorem run_covering [Infinite M] (e : ℕ → Request β M ⊕ M)
    (he : ∀ x k, ∃ m, k ≤ m ∧ e m = x) :
    (chainLimit fun k => (run e k).A).IsInitialSegmentCovering := by
  intro n t
  have habs : ∀ i : Fin n, ∃ k, t i ∈ Set.range (run e k).tup := by
    intro i
    obtain ⟨m, _, hm⟩ := he (.inr (t i)) 0
    have hs := (run_spec e m).2.2
    rw [hm] at hs
    exact ⟨m + 1, hs⟩
  choose ks hks using habs
  let k := Finset.univ.sup ks
  have ht : ∀ i, t i ∈ Set.range (run e k).tup := fun i =>
    run_range_mono e (Finset.le_sup (Finset.mem_univ i)) (hks i)
  obtain ⟨m, s, hst, hs⟩ := initialSegmentCover_of_mastered (run e k).hA.consistent
    (by rw [(run e k).htup]; rfl) t ht
  obtain ⟨Q, hQ⟩ := Option.isSome_iff_exists.mp hs
  exact ⟨m, s, hst, by rw [extends_chainLimit (run_chain e) k s Q hQ]; rfl⟩

theorem run_topFree [Infinite M] (e : ℕ → Request β M ⊕ M)
    {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n)
    (hp : (chainLimit fun k => (run e k).A).eval t = some p) : ∀ d, p.label d ≠ ⊤ := by
  obtain ⟨k, hk⟩ := chainLimit_eval_some_exists hp
  exact (run e k).topFree t p hk

/-- Invisible faces of an old master remain undefined in the union. Mere
preservation of defined evaluations would not state this receipt. -/
theorem run_invisible [Infinite M] (e : ℕ → Request β M ⊕ M) (k : ℕ)
    {n : ℕ} (f : Fin n ↪ Fin (run e k).N)
    (hf : Finset.univ.image f ∉ (run e k).P.scheme.scheme.plan) :
    (chainLimit fun k => (run e k).A).eval (f.trans (run e k).tup) = none :=
  eval_invisible_of_master (chainLimit_consistent (run_chain e) (fun k => (run e k).hA.consistent))
    (extends_chainLimit (run_chain e) k _ _ (run e k).htup) f hf

theorem run_isModel [Infinite M] (e : ℕ → Request β M ⊕ M)
    (he : ∀ x k, ∃ m, k ≤ m ∧ e m = x) :
    (chainLimit fun k => (run e k).A).IsModel :=
  FiniteCutReceiving.isModel (run_receiving e he) inferInstance
    (chainLimit_consistent (run_chain e) (fun k => (run e k).hA.consistent))
    (run_covering e he)

/-- At every countable limit stage there is a top-free model on any countable
infinite carrier. The request alphabet is countable, not asserted computable. -/
theorem exists_topFree_model [Countable M] [Infinite M]
    (hβ : β.1.card ≤ Cardinal.aleph0) :
    ∃ R : KnightRealization β M, R.IsModel ∧
      ∀ {n} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p → ∀ d, p.label d ≠ ⊤ := by
  have : ∀ n : ℕ, Countable (S β.1 n) := StageType.countable_S hβ
  have : Countable {ν : Ordinal.{0} // ν < β.1} := countable_lt hβ
  have : Countable (Request β M) := by unfold Request; infer_instance
  let master : State β M → FiniteMaster knightTower β M := fun s => s.toRunState.master
  have habs : ∀ s x, ∃ t, master s ≤ master t ∧ x ∈ Set.range (master t).tuple := by
    intro s x
    by_cases hx : x ∈ Set.range s.tup
    · exact ⟨s, le_rfl, hx⟩
    · obtain ⟨t, hext, _, ht⟩ := absorb s hx
      exact ⟨t, RunState.master_extends hext, ht⟩
  have hserve : ∀ s r, (master s).chart.eval (task r).root = some (task r).base →
      ∃ t, master s ≤ master t ∧ (task r).Served (master t).chart := by
    intro s r hr
    obtain ⟨n, t, p, q, ν⟩ := r
    change s.toRunState.master.chart.eval t = some p at hr
    rw [RunState.chart_eq] at hr
    obtain ⟨s', hext, _, hs'⟩ := service s ⟨n, t, p, q, ν⟩ hr
    exact ⟨s', RunState.master_extends hext, s'.toRunState.chart_eq.symm ▸ hs'⟩
  obtain ⟨R, hc, hcover, _, hs, hfinite⟩ :=
    FiniteMasterScheduler.exists_realization master habs task hserve (initial β M)
  have hreceiving : FiniteCutReceiving R := by
    intro n t p hp q hq δ hδ hδβ
    obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < β.1 := by
      rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
      · exact False.elim (lt_irrefl _ hδ)
      · exact False.elim ((not_lt_of_ge le_top) hδβ)
      · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδβ⟩
    exact hs ⟨n, t, p, ⟨q, hq⟩, ⟨ν, hν⟩⟩ hp
  refine ⟨R, hreceiving.isModel inferInstance hc
    (hcover.toInitialSegment knightTower_permTotal hc.isVisibleFaceConsistent), ?_⟩
  intro n t p hp
  obtain ⟨s, hs⟩ := hfinite t p hp
  exact s.topFree t p (s.toRunState.chart_eq ▸ hs)

theorem exists_terminal_model [Countable M] [Infinite M]
    (hβ : β.1.card ≤ Cardinal.aleph0) :
    ∃ R : KnightRealization β M, R.IsModel ∧
      ∀ (γ : LimitStage) (hβγ : β < γ), R.NoProlongationToIn IsModelClass hβγ.le := by
  obtain ⟨R, hR, htop⟩ := exists_topFree_model (M := M) hβ
  exact ⟨R, hR, fun _ hβγ => hR.noProlongation_of_topFree hβγ htop⟩

end VaughtConjecture.Knight.TopFreeCapHenkin

end

end _Consolidated_033

-- Source: VaughtConjecture.Knight.ConstructedTerminalLoss
section _Consolidated_034

/-! # Nonempty losses and the lower spectrum bound without global termination

The top-free capped scheduler constructs a terminal model at every countable
block. Unique expansion puts its base class in that block's successor loss.
These losses are disjoint, so choosing one class in each injects the countable
ordinals into the counted classes. No classification or global termination is
used to produce these witnesses or obtain the lower cardinal bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ExpansionDomain

open TypeTower KnightRealization Cardinal StoppingRankFiltration

/-- Every countable block has a nonempty successor loss, supplied by a locally
constructed top-free terminal model. This includes block zero. -/
theorem loss_nonempty {ξ : Ordinal.{0}} (hξ : ξ < (aleph 1).ord) :
    (domain ξ \ domain (ξ + 1)).Nonempty := by
  obtain ⟨W, hW, hterm⟩ := TopFreeCapHenkin.exists_terminal_model
    (β := blockStage ξ) (M := ℕ)
    (Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp (blockLevel_lt_ord_aleph_one hξ)))
  exact ⟨_, terminalModel_mem_loss ⟨W, hW,
    hterm _ (blockStage_strictMono (Order.lt_add_one_iff.mpr le_rfl))⟩⟩

/-- In particular successor losses are cofinally nonempty below `ω₁`. -/
theorem cofinal_losses (η : Ordinal.{0}) (hη : η < (aleph 1).ord) :
    ∃ ξ, η ≤ ξ ∧ ξ < (aleph 1).ord ∧ (domain ξ \ domain (ξ + 1)).Nonempty :=
  ⟨η, le_rfl, hη, loss_nonempty hη⟩

/-- The lower bound comes from disjoint successor losses, not from a stopping
rank or a theorem asserting that every class eventually departs. -/
theorem aleph_one_le_classes : aleph 1 ≤ #Classes := by
  classical
  choose q hq using fun ξ : Set.Iio (aleph 1).ord => loss_nonempty ξ.2
  have hinj : Function.Injective q := by
    intro ξ η heq
    apply Subtype.ext
    apply le_antisymm
    · by_contra hle
      exact (hq η).2 (domain_antitone (Order.add_one_le_of_lt (lt_of_not_ge hle))
        (heq ▸ (hq ξ).1))
    · by_contra hle
      exact (hq ξ).2 (domain_antitone (Order.add_one_le_of_lt (lt_of_not_ge hle))
        (heq.symm ▸ (hq η).1))
  simpa only [CountableLoss.mk_Iio_ord_aleph_one] using Cardinal.mk_le_of_injective hinj

end VaughtConjecture.Knight.ExpansionDomain

end

end _Consolidated_034

-- Source: VaughtConjecture.Knight.WeightedSourcePrefixLayer
section _Consolidated_035

/-! # Weighted owners on a source-prefix layer

Install weighted nodes and ceiling-height leaves at one actual index. A node's
diagonal is its weight, not the common source ceiling. Its row is the master
source capped at that weight; the master source includes the weighted columns
of *every* sibling. All inherited rows remain literal.

This proves the row-construction step, including cross-grade locality and
availability, from lawful predecessor sources. It does not construct receiving
predecessor sources or prove lifting. No shortness assumption is made on old
rows: in particular, their long ladder rows are retained unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WeightedSourcePrefixLayer
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section

variable {ι X : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}
variable (F : ScopedSourcePrefixLayer.Data D k X)
variable (weight : Controller D k → ExtOrd)

/-- The uncapped master has weighted new columns and literal old columns. -/
def master (q : Controller D k) (d : Cell D) : ExtOrd :=
  if hd : D.cell d = (A, k) then min (F.profile q d) (weight ⟨d, hd⟩)
  else F.profile q d

theorem master_old (q : Controller D k) {d : Cell D} (hd : D.cell d ≠ (A, k)) :
    master F weight q d = F.lower q d := by
  simp only [master, hd, ↓reduceDIte, F.profile_old q hd]

theorem master_new (q p : Controller D k) :
    master F weight q p.1 = min (cut F.grid (F.boundary q) (F.boundary p)) (weight p) := by
  simp only [master, p.2, ↓reduceDIte, F.profile_new]

theorem master_le_profile (q : Controller D k) (d : Cell D) :
    master F weight q d ≤ F.profile q d := by
  unfold master
  split_ifs
  · exact min_le_left _ _
  · exact le_rfl

theorem master_bound (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    master F weight q d ≤ F.ceiling :=
  (master_le_profile F weight q d).trans (F.profile_bound q d hd)

theorem master_agreement (p q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    min (master F weight p d) (cut F.grid (F.boundary p) (F.boundary q)) =
      min (master F weight q d) (cut F.grid (F.boundary p) (F.boundary q)) := by
  unfold master
  split_ifs with he
  · simpa only [min_right_comm] using
      congrArg (fun x => min x (weight ⟨d, he⟩)) (F.profile_agreement p q d hd)
  · exact F.profile_agreement p q d hd

theorem master_prefix {p q : Controller D k} {h : ExtOrd}
    (hh : h ∈ F.grid) (hpq : Agree (F.boundary p) (F.boundary q) h) :
    Agree (fun d : D.below (A, k) => master F weight p d.1)
      (fun d : D.below (A, k) => master F weight q d.1) h := by
  have ha : Agree (fun d : D.below (A, k) => master F weight p d.1)
      (fun d : D.below (A, k) => master F weight q d.1)
      (cut F.grid (F.boundary p) (F.boundary q)) :=
    fun d => master_agreement F weight p q d.1 d.2.2
  exact ha.mono (le_cut hh hpq)

/-- A field node reads the current source's field, not its own catalogue's field,
up to the common source cut. -/
theorem master_field (q p : Controller D k) (x : X)
    (hp : weight p = F.boundary p x) :
    master F weight q p.1 =
      min (F.boundary q x) (cut F.grid (F.boundary q) (F.boundary p)) := by
  rw [master_new, hp, min_comm]
  exact (agree_cut F.bot_mem (F.boundary q) (F.boundary p) x).symm

variable (hvis : ∀ q, SelfVis k (weight q))

include hvis in
theorem master_visible (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    SelfVis (D.grade d) (master F weight q d) := by
  unfold master
  split_ifs with he
  · exact selfVis_min (F.profile_visible q d hd) ((hvis ⟨d, he⟩).mono hd)
  · exact F.profile_visible q d hd

/-- Weighted installation only changes the new index. -/
def rows : Semantics D where
  E c d := if hc : D.cell c = (A, k) then
    min (master F weight ⟨c, hc⟩ d.1) (weight ⟨c, hc⟩) else F.base.E c d
  orderly c d := by
    dsimp only
    split_ifs with hc
    · have hd : D.grade d.1 ≤ k := by
        simpa only [CellScheme.grade, hc] using d.2.2
      exact (selfVis_min (master_visible F weight hvis ⟨c, hc⟩ d.1 hd)
        ((hvis ⟨c, hc⟩).mono hd)).symm
    · exact F.base.orderly c d

theorem row_old {c : Cell D} (hc : D.cell c ≠ (A, k)) :
    (rows F weight hvis).E c = F.base.E c := by
  funext d
  simp only [rows, hc, ↓reduceDIte]

theorem row_new (q : Controller D k) (d : D.below (D.cell q.1)) :
    (rows F weight hvis).E q.1 d = min (master F weight q d.1) (weight q) := by
  simp only [rows, q.2, ↓reduceDIte]

/-- A ceiling leaf retains the complete predecessor vector, without making its
lower values visible at the new grade. -/
theorem leaf_old (q : Controller D k) (hq : weight q = F.ceiling)
    (d : D.below (D.cell q.1)) (hd : D.cell d.1 ≠ (A, k)) :
    (rows F weight hvis).E q.1 d = F.lower q d.1 := by
  rw [row_new, master_old F weight q hd, hq, min_eq_left]
  exact F.lower_bound q d.1 (by simpa only [CellScheme.grade, q.2] using d.2.2) hd

theorem old_respects_iff {c : Cell D} (hc : D.cell c ≠ (A, k))
    {r : D.below (D.cell c) → ExtOrd} :
    RespectsSemanticsBelow (rows F weight hvis) (D.cell c) r ↔
      RespectsSemanticsBelow F.base (D.cell c) r := by
  constructor <;> intro hr <;> refine ⟨hr.orderly, ?_, hr.availability⟩
  · intro d
    simpa only [row_old F weight hvis (F.below_old hc d)] using hr.locality d
  · intro d
    rw [row_old F weight hvis (F.below_old hc d)]
    exact hr.locality d

theorem master_locality (q p : Controller D k) :
    TransformsTo (fun d : D.below (D.cell p.1) => D.grade d.1)
      ((rows F weight hvis).E p.1)
      (fun d => min (master F weight q d.1) (master F weight q p.1)) := by
  have hb (d : D.below (D.cell p.1)) : D.grade d.1 ≤ k := by
    simpa only [CellScheme.grade, p.2] using d.2.2
  have ht := (TransformsTo.refl
    (grade := fun d : D.below (D.cell p.1) => D.grade d.1)
    ((rows F weight hvis).E p.1)).cap
    hb (F.grid_visible _ (cut_mem F.bot_mem (F.boundary q) (F.boundary p)))
  have he : (fun d : D.below (D.cell p.1) =>
      min ((rows F weight hvis).E p.1 d) (cut F.grid (F.boundary q) (F.boundary p))) =
      (fun d => min (master F weight q d.1) (master F weight q p.1)) := by
    funext d
    rw [row_new, master_new, min_right_comm,
      ← master_agreement F weight q p d.1 (hb d)]
    exact min_assoc _ _ _
  rwa [he] at ht

variable (hbound : ∀ q, weight q ≤ F.ceiling)

include hbound in
theorem diagonal (q : Controller D k) :
    (rows F weight hvis).E q.1 ⟨q.1, GradedLe.refl _⟩ = weight q := by
  simp only [rows, q.2, ↓reduceDIte]
  rw [master_new, cut_refl F.ceiling_mem F.grid_bound,
    min_eq_right (hbound q), min_self]

include hbound in
theorem parent_read (q p : Controller D k)
    (hp : F.boundary p = F.boundary q) (hw : weight p = F.ceiling) :
    (rows F weight hvis).E q.1 ⟨p.1, by rw [p.2, q.2]; exact GradedLe.refl _⟩ =
      weight q := by
  simp only [rows, q.2, ↓reduceDIte]
  rw [master_new, hp, hw, cut_refl F.ceiling_mem F.grid_bound, min_self,
    min_eq_right (hbound q)]

include hbound in
/-- Actual locality promotes a top weighted node to its ceiling leaf; this is
about arbitrary lawful sections, not selected source displays. -/
theorem le_parent {BJ : Finset ι × ℕ} (hBJ : GradedLe (A, k) BJ)
    {v : D.below BJ → ExtOrd} (hv : RespectsSemanticsBelow (rows F weight hvis) BJ v)
    (q p : Controller D k) (hp : F.boundary p = F.boundary q)
    (hw : weight p = F.ceiling) :
    v ⟨q.1, q.2.symm ▸ hBJ⟩ ≤ v ⟨p.1, p.2.symm ▸ hBJ⟩ := by
  let c : D.below BJ := ⟨q.1, q.2.symm ▸ hBJ⟩
  let self : D.below (D.cell q.1) := ⟨q.1, GradedLe.refl _⟩
  let parent : D.below (D.cell q.1) :=
    ⟨p.1, by rw [p.2, q.2]; exact GradedLe.refl _⟩
  have he : (rows F weight hvis).E q.1 parent = (rows F weight hvis).E q.1 self :=
    (parent_read F weight hvis hbound q p hp hw).trans
      (diagonal F weight hvis hbound q).symm
  obtain ⟨g, σ, _, _, _, _, _, hr⟩ := hv.locality c
  have ha := hr parent
  have hb := hr self
  have hg : D.grade p.1 = D.grade q.1 :=
    (congrArg Prod.snd p.2).trans (congrArg Prod.snd q.2).symm
  change min (v ⟨p.1, p.2.symm ▸ hBJ⟩) (v c) =
    min (σ ((rows F weight hvis).E q.1 parent)) (g (D.grade p.1)) at ha
  change min (v c) (v c) =
    min (σ ((rows F weight hvis).E q.1 self)) (g (D.grade q.1)) at hb
  rw [he, hg, ← hb, min_self] at ha
  exact min_eq_right_iff.mp ha

include hvis in
/-- Weighted columns introduce no unhosted orbit: below a common cut a field
node's weight is represented by this source's own field vector. -/
theorem master_supported
    (hkind : ∀ p, weight p = F.ceiling ∨ ∃ x, weight p = F.boundary p x)
    (hlower : ∀ q d, D.grade d ≤ k → D.cell d ≠ (A, k) →
      OrbitPrefixSupport.Supported k (F.grid : Set ExtOrd) (F.boundary q) (F.lower q d))
    (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    OrbitPrefixSupport.Supported k (F.grid : Set ExtOrd) (F.boundary q)
      (master F weight q d) := by
  by_cases he : D.cell d = (A, k)
  · let p : Controller D k := ⟨d, he⟩
    change OrbitPrefixSupport.Supported k (F.grid : Set ExtOrd) (F.boundary q)
      (master F weight q p.1)
    rw [master_new]
    by_cases hc : cut F.grid (F.boundary q) (F.boundary p) ≤ weight p
    · rw [min_eq_left hc]
      exact Or.inr (Or.inl (cut_mem F.bot_mem _ _))
    · have hc' := lt_of_not_ge hc
      rw [min_eq_right hc'.le]
      rcases hkind p with hw | ⟨x, hw⟩
      · exact False.elim (hc ((cut_le F.grid_bound _ _).trans_eq hw.symm))
      · have ha := agree_cut F.bot_mem (F.boundary q) (F.boundary p) x
        rw [← hw, min_eq_left hc'.le] at ha
        have hx : F.boundary q x = weight p := by
          by_cases hb : F.boundary q x ≤ cut F.grid (F.boundary q) (F.boundary p)
          · rwa [min_eq_left hb] at ha
          · rw [min_eq_right (le_of_not_ge hb)] at ha
            exact False.elim (ne_of_lt hc' ha.symm)
        exact Or.inr (Or.inr ⟨x, 0, Nat.zero_le _, by
          rw [hx]; exact (evr_eq_self_of_selfVis (hvis p) 0).symm⟩)
  · rw [master_old F weight q he]
    exact hlower q d hd he

/-- A ceiling leaf with the same source supplies availability even for zero nodes. -/
theorem master_respects
    (hleaf : ∀ q, ∃ p, F.boundary p = F.boundary q ∧ weight p = F.ceiling)
    (q : Controller D k) :
    RespectsSemanticsBelow (rows F weight hvis) (A, k)
      (fun d => master F weight q d.1) where
  orderly d := (master_visible F weight hvis q d.1 d.2.2).symm
  locality c := by
    by_cases hc : D.cell c.1 = (A, k)
    · exact master_locality F weight hvis q ⟨c.1, hc⟩
    · have ht := (F.lower_lawful q c.1 c.2.2 hc).locality ⟨c.1, GradedLe.refl _⟩
      simpa only [row_old F weight hvis hc, master_old F weight q hc,
        master_old F weight q (F.below_old hc _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    by_cases ht : D.cell t.1 = (A, k)
    · obtain ⟨p, hp, hw⟩ := hleaf q
      refine ⟨⟨p.1, by rw [p.2]; exact GradedLe.refl _⟩, p.2.trans ht.symm, ?_⟩
      rw [master_new, hp, hw, cut_refl F.ceiling_mem F.grid_bound, min_self]
      exact master_bound F weight q c.1 c.2.2
    · have hc : GradedLe (D.cell c.1) (D.cell t.1) := ⟨hs, hg.le⟩
      obtain ⟨w, hw, hle⟩ := (F.lower_lawful q t.1 t.2.2 ht).availability
        ⟨c.1, hc⟩ ⟨t.1, GradedLe.refl _⟩ hs hg
      refine ⟨⟨w.1, w.2.trans t.2⟩, hw, ?_⟩
      simpa only [master_old F weight q (F.below_old ht ⟨c.1, hc⟩),
        master_old F weight q (F.below_old ht w)] using hle

theorem consistent
    (hleaf : ∀ q, ∃ p, F.boundary p = F.boundary q ∧ weight p = F.ceiling)
    (hbase : ∀ c : Cell D, D.cell c ≠ (A, k) →
      RespectsSemanticsBelow F.base (D.cell c) (F.base.E c)) :
    (rows F weight hvis).IsConsistent := by
  intro c
  by_cases hc : D.cell c = (A, k)
  · have hr := (master_respects F weight hvis hleaf ⟨c, hc⟩).cap (hvis ⟨c, hc⟩)
    have ht := GradeCutLayerRows.cast_respects D (rows F weight hvis) hc.symm hr
    convert ht using 1
    exact funext (row_new F weight hvis ⟨c, hc⟩)
  · rw [row_old F weight hvis hc]
    exact (old_respects_iff F weight hvis hc).mpr (hbase c hc)

/-- The supported inverse repairs every actual weighted column as well as the
inherited lower vector. Positive-cap transport is used only after constructing
the two lawful masters and their full-coordinate prefix equation. -/
theorem decode_master
    (hleaf : ∀ q, ∃ p, F.boundary p = F.boundary q ∧ weight p = F.ceiling)
    (hkind : ∀ p, weight p = F.ceiling ∨ ∃ x, weight p = F.boundary p x)
    (hlower : ∀ q d, D.grade d ≤ k → D.cell d ≠ (A, k) →
      OrbitPrefixSupport.Supported k (F.grid : Set ExtOrd) (F.boundary q) (F.lower q d))
    (q p : Controller D k) {h : ExtOrd} (hh : h ∈ F.grid) (hpos : h ≠ ⊥)
    (hag : Agree (F.boundary p) (F.boundary q) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop k) ν) (hreach : h ≤ ν h)
    (hgrid : ∀ z ∈ F.grid, z < h → ν z = z)
    (hfields : ∀ x, F.boundary q x < h → ν (F.boundary q x) = F.boundary q x) :
    RespectsSemanticsBelow (rows F weight hvis) (A, k)
      (fun d => ν (master F weight p d.1)) ∧
      ∀ d : D.below (A, k),
        min (ν (master F weight p d.1)) h = min (master F weight q d.1) h := by
  exact OrbitPrefixSupport.decode_respects_of_positive_cut hν
    (master_respects F weight hvis hleaf q) (master_respects F weight hvis hleaf p)
    (fun d => d.2.2) (F.grid_visible h hh) hpos hreach hgrid hfields
    (fun d => master_supported F weight hvis hkind hlower q d.1 d.2.2)
    (master_prefix F weight hh hag)

end
end VaughtConjecture.Knight.WeightedSourcePrefixLayer

end

end _Consolidated_035

-- Source: VaughtConjecture.Knight.FinalGateLayer
section _Consolidated_036

/-! # A physical final-grade gate layer

Install two distinct full-scope occurrences per source: a ceiling leaf and a
marked node weighted by the source's gate field. The gate field participates in
the comparison cut. Its value must be visible at the installed grade, not merely
at grade one. The parent exists even when the marked weight is bottom.

This is the weighted final layer of new31 / `uniform_upper_receiving`, built on
the actual ordered source-layer carrier using KVC's weighted installer. Lawful
predecessor sources and their common-grid agreement are inputs; this file does
not construct the ordinary scope recursion, an admitted catalogue, or lifting.
No shortness condition is imposed on inherited rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ}

/-- The predecessor data consumed by the actual weighted installation. -/
structure Input (D : CellScheme A) (N : ℕ) (X Q : Type*) where
  sem : Semantics D
  positive : 0 < N
  height : N ≤ A.card
  separated : ∀ d : Cell D, ¬ GradedLe (A, N) (D.cell d)
  fields : Q → X → ExtOrd
  gate : X
  grid : Finset ExtOrd
  bot_mem : ⊥ ∈ grid
  ceiling : ExtOrd
  ceiling_mem : ceiling ∈ grid
  grid_bound : ∀ h ∈ grid, h ≤ ceiling
  grid_visible : ∀ h ∈ grid, SelfVis N h
  lower : Q → Cell D → ExtOrd
  lower_lawful : ∀ a, RespectsSemanticsBelow sem (A, N) (fun d => lower a d.1)
  lower_bound : ∀ a d, D.grade d ≤ N → lower a d ≤ ceiling
  lower_prefix : ∀ a b h, h ∈ grid → Agree (fields a) (fields b) h →
    ∀ d, D.grade d ≤ N → min (lower a d) h = min (lower b d) h
  gate_visible : ∀ a, SelfVis N (fields a gate)
  gate_bound : ∀ a, fields a gate ≤ ceiling

namespace Input
variable (I : Input D N X Q)

abbrev Node := Q × Bool
abbrev carrier := SourceLayerCarrier.scheme D (Node (Q := Q)) N I.positive I.height
abbrev old (d : Cell D) : Cell I.carrier :=
  SourceLayerCarrier.toCell D (Node (Q := Q)) N I.positive I.height (.inl d)
abbrev added (a : Q) (marked : Bool) : Cell I.carrier :=
  SourceLayerCarrier.toCell D (Node (Q := Q)) N I.positive I.height (.inr (a, marked))
abbrev controller := SeparatedSourceLayerCarrier.controller D (Node (Q := Q))
  N I.positive I.height
abbrev member := (SeparatedSourceLayerCarrier.controllerEquiv D (Node (Q := Q))
  N I.positive I.height I.separated).symm

@[simp] theorem member_controller (a : Q) (marked : Bool) :
    I.member (I.controller (a, marked)) = (a, marked) := Equiv.symm_apply_apply _ _

@[simp] theorem old_index (d : Cell D) : I.carrier.cell (I.old d) = D.cell d :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

@[simp] theorem added_index (a : Q) (marked : Bool) :
    I.carrier.cell (I.added a marked) = (A, N) :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

theorem added_ne_old (a : Q) (marked : Bool) (d : Cell D) :
    I.added a marked ≠ I.old d := by
  intro he
  have hi := congrArg I.carrier.cell he
  rw [added_index, old_index] at hi
  exact I.separated d (hi ▸ GradedLe.refl (A, N))

theorem leaf_ne_marked (a : Q) : I.added a false ≠ I.added a true := by
  intro he
  have h := (SourceLayerCarrier.enumeration D (Node (Q := Q)) N I.positive I.height).injective he
  exact Bool.false_ne_true (congrArg Prod.snd (Sum.inr.inj h))

/-- Moving the physical gate to the full scope excludes it from every proper
face prescription, independently of that prescription's grade. -/
theorem added_not_below {S : Finset ι} {k : ℕ} (hS : S ⊆ A) (hne : S ≠ A)
    (a : Q) (marked : Bool) : ¬ GradedLe (I.carrier.cell (I.added a marked)) (S, k) := by
  rw [I.added_index]
  exact fun h => hne (Finset.Subset.antisymm hS h.1)

theorem old_strictMono : StrictMono I.old :=
  SourceLayerCarrier.old_order D (Node (Q := Q)) N I.positive I.height

/-- The old occurrence inventory is exhaustive on every proper scope. -/
theorem proper_occurrence {S : Finset ι} {k : ℕ} (hS : S ⊆ A) (hne : S ≠ A)
    (d : I.carrier.below (S, k)) :
    ∃ x : D.below (S, k), d.1 = I.old x.1 := by
  have hn : I.carrier.cell d.1 ≠ (A, N) := by
    intro he
    exact hne (Finset.Subset.antisymm hS (he ▸ d.2).1)
  obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
    I.positive I.height d.1 hn
  refine ⟨⟨x, ?_⟩, hx⟩
  simpa only [hx, I.old_index] using d.2

def lowerVector (a : Q) (d : Cell I.carrier) : ExtOrd :=
  match SourceLayerCarrier.toOcc D (Node (Q := Q)) N I.positive I.height d with
  | .inl x => I.lower a x
  | .inr _ => ⊥

theorem lowerVector_old (a : Q) (d : Cell D) :
    I.lowerVector a (I.old d) = I.lower a d := by
  simp only [lowerVector, old, SourceLayerCarrier.toOcc_toCell]

def data : ScopedSourcePrefixLayer.Data I.carrier N X where
  base := SeparatedSourceLayerCarrier.base D (Node (Q := Q)) N
    I.positive I.height I.separated I.sem
  separated c hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact I.separated x
  grid := I.grid
  bot_mem := I.bot_mem
  ceiling := I.ceiling
  ceiling_mem := I.ceiling_mem
  grid_bound := I.grid_bound
  grid_visible := I.grid_visible
  boundary q := I.fields (I.member q).1
  lower q := I.lowerVector (I.member q).1
  lower_bound q d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height d hd
    rw [lowerVector_old]
    exact I.lower_bound _ x (by simpa only [CellScheme.grade, old_index] using hg)
  lower_lawful q c hg hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height c hc
    apply (SeparatedSourceLayerCarrier.base_respects_iff D (Node (Q := Q)) N
      I.positive I.height I.separated I.sem x _).mpr
    have hx : GradedLe (D.cell x) (A, N) :=
      ⟨D.isPlan.subset_of_mem (D.scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell,
          SourceLayerCarrier.index] using hg⟩
    simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
      lowerVector_old, CellScheme.below.mono] using (I.lower_lawful _).mono hx
  grid_agreement p q h hh hag d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height d hd
    simpa only [lowerVector_old] using I.lower_prefix _ _ h hh hag x
      (by simpa only [CellScheme.grade, old_index] using hg)

def nodeWeight (v : Node (Q := Q)) : ExtOrd :=
  if v.2 then I.fields v.1 I.gate else I.ceiling
def weight (q : Controller I.carrier N) : ExtOrd := I.nodeWeight (I.member q)

theorem weight_visible (q : Controller I.carrier N) : SelfVis N (I.weight q) := by
  unfold weight nodeWeight
  split
  · exact I.gate_visible _
  · exact I.grid_visible _ I.ceiling_mem

theorem weight_bound (q : Controller I.carrier N) : I.weight q ≤ I.ceiling := by
  unfold weight nodeWeight
  split
  · exact I.gate_bound _
  · exact le_rfl

theorem weight_kind (q : Controller I.carrier N) :
    I.weight q = I.data.ceiling ∨ ∃ x, I.weight q = I.data.boundary q x := by
  unfold weight nodeWeight
  split
  · exact Or.inr ⟨I.gate, rfl⟩
  · exact Or.inl rfl

theorem parent (q : Controller I.carrier N) :
    ∃ p, I.data.boundary p = I.data.boundary q ∧ I.weight p = I.data.ceiling := by
  refine ⟨I.controller ((I.member q).1, false), ?_, ?_⟩
  · change I.fields (I.member (I.controller _)).1 = _
    rw [member_controller]
    rfl
  · simp only [weight, member_controller, nodeWeight, Bool.false_eq_true, ↓reduceIte]
    rfl

abbrev rows := WeightedSourcePrefixLayer.rows I.data I.weight I.weight_visible
abbrev source (a : Q) :=
  WeightedSourcePrefixLayer.master I.data I.weight (I.controller (a, false))

theorem source_lawful (a : Q) : RespectsSemanticsBelow I.rows (A, N)
    (fun d => I.source a d.1) :=
  WeightedSourcePrefixLayer.master_respects I.data I.weight I.weight_visible I.parent _

theorem source_old (a : Q) (d : Cell D) : I.source a (I.old d) = I.lower a d := by
  rw [source, WeightedSourcePrefixLayer.master_old _ _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separated d)]
  change I.lowerVector (I.member (I.controller (a, false))).1 (I.old d) = _
  rw [member_controller, lowerVector_old]

theorem source_added (a b : Q) (marked : Bool) :
    I.source a (I.added b marked) =
      min (cut I.grid (I.fields a) (I.fields b)) (I.nodeWeight (b, marked)) := by
  rw [source, show I.added b marked = (I.controller (b, marked)).1 from rfl,
    WeightedSourcePrefixLayer.master_new]
  simp only [data, weight, member_controller]

theorem source_marked (a b : Q) : I.source a (I.added b true) =
    min (I.fields a I.gate) (cut I.grid (I.fields a) (I.fields b)) := by
  rw [source_added]
  change min (cut I.grid (I.fields a) (I.fields b)) (I.fields b I.gate) = _
  rw [min_comm]
  exact (agree_cut I.bot_mem _ _ I.gate).symm

theorem source_marked_le (a b : Q) : I.source a (I.added b true) ≤ I.fields a I.gate := by
  rw [source_marked]
  exact min_le_left _ _

theorem source_own_marked (a : Q) : I.source a (I.added a true) = I.fields a I.gate := by
  rw [source_marked, cut_refl I.ceiling_mem I.grid_bound, min_eq_left (I.gate_bound a)]

theorem source_own_leaf (a : Q) : I.source a (I.added a false) = I.ceiling := by
  rw [source_added, cut_refl I.ceiling_mem I.grid_bound]
  exact min_self _

theorem source_bound (a : Q) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ N) :
    I.source a d ≤ I.ceiling :=
  WeightedSourcePrefixLayer.master_bound I.data I.weight _ d hd

theorem leaf_row (a : Q) (d : I.carrier.below (I.carrier.cell (I.added a false))) :
    I.rows.E (I.added a false) d = I.source a d.1 := by
  have hw : I.weight (I.controller (a, false)) = I.ceiling := by
    simp only [weight, member_controller, nodeWeight, Bool.false_eq_true, ↓reduceIte]
  exact (WeightedSourcePrefixLayer.row_new I.data I.weight I.weight_visible
    (I.controller (a, false)) d).trans (by
      rw [hw, min_eq_left]
      exact I.source_bound a d.1
        (by simpa only [CellScheme.grade, added_index] using d.2.2))

/-- Neither a zero weight nor equality of weights identifies the two cells. -/
theorem node_diagonal (a : Q) (marked : Bool) :
    I.rows.E (I.added a marked) ⟨I.added a marked, GradedLe.refl _⟩ =
      I.nodeWeight (a, marked) := by
  have h := WeightedSourcePrefixLayer.diagonal I.data I.weight I.weight_visible I.weight_bound
    (I.controller (a, marked))
  exact h.trans (congrArg I.nodeWeight (I.member_controller a marked))

theorem source_supported
    (hlower : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (I.grid : Set ExtOrd) (I.fields a) (I.lower a d))
    (a : Q) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ N) :
    OrbitPrefixSupport.Supported N (I.grid : Set ExtOrd) (I.fields a) (I.source a d) := by
  have h := WeightedSourcePrefixLayer.master_supported I.data I.weight I.weight_visible
    I.weight_kind (fun q d hg hn => ?_) (I.controller (a, false)) d hd
  · simpa only [source, data, member_controller] using h
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height d hn
    change OrbitPrefixSupport.Supported N (I.grid : Set ExtOrd)
      (I.fields (I.member q).1) (I.lowerVector _ (I.old x))
    rw [lowerVector_old]
    exact hlower _ x (by simpa only [CellScheme.grade, old_index] using hg)

theorem source_prefix (a b : Q) {h : ExtOrd} (hh : h ∈ I.grid)
    (hag : Agree (I.fields a) (I.fields b) h) :
    Agree (fun d : I.carrier.below (A, N) => I.source a d.1)
      (fun d => I.source b d.1) h := by
  apply WeightedSourcePrefixLayer.master_prefix I.data I.weight hh
  simpa only [data, member_controller] using hag

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    I.rows.E (I.old c) (SeparatedSourceLayerCarrier.ownerEquiv D (Node (Q := Q))
      N I.positive I.height I.separated c d) = I.sem.E c d := by
  rw [WeightedSourcePrefixLayer.row_old _ _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separated c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ I.separated _ c d

theorem consistent (hs : I.sem.IsConsistent) : I.rows.IsConsistent := by
  apply WeightedSourcePrefixLayer.consistent I.data I.weight I.weight_visible I.parent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
    I.positive I.height c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff D (Node (Q := Q)) N
    I.positive I.height I.separated I.sem x _).mpr
  simpa only [Function.comp_def, data, SeparatedSourceLayerCarrier.base_old] using hs x

end Input
end
end VaughtConjecture.Knight.FinalGateLayer

end

end _Consolidated_036

-- Source: VaughtConjecture.Knight.FinalGateChart
section _Consolidated_037

/-! # Actual serving charts and activation at the final grade

Availability and the installed parent rows produce a ceiling-leaf chart from
any lawful section and any specified grade-N occurrence. A positive marked node
then forces the serving source's gate field positive. No admission or
synchronization of the arbitrary section is assumed. The one chart retains
every physical coordinate at any external cap below its height.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer.Input
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ} (I : Input D N X Q)

abbrev addedAt (a : Q) (marked : Bool) : I.carrier.below (A, N) :=
  ⟨I.added a marked, by rw [I.added_index]; exact GradedLe.refl _⟩

/-- The bound is forced by locality at the actual node, even at zero weight. -/
theorem node_le_leaf {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v) (a : Q) (marked : Bool) :
    v (I.addedAt a marked) ≤ v (I.addedAt a false) := by
  apply WeightedSourcePrefixLayer.le_parent I.data I.weight I.weight_visible I.weight_bound
    (GradedLe.refl _) hv (I.controller (a, marked)) (I.controller (a, false))
  · change I.fields (I.member (I.controller (a, false))).1 =
      I.fields (I.member (I.controller (a, marked))).1
    rw [I.member_controller, I.member_controller]
  · simp only [weight, member_controller, nodeWeight, Bool.false_eq_true, ↓reduceIte]
    rfl

/-- Normalize the locality of one actual ceiling leaf over its whole domain. -/
theorem leaf_chart {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v) (a : Q) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop N) τ ∧
      (∀ x, τ x ≤ v (I.addedAt a false)) ∧
      ∀ d : I.carrier.below (A, N),
        τ (I.source a d.1) = min (v d) (v (I.addedAt a false)) := by
  let c := I.addedAt a false
  let self : I.carrier.below (I.carrier.cell c.1) := ⟨c.1, GradedLe.refl _⟩
  let qloc : I.carrier.below (I.carrier.cell c.1) → ExtOrd :=
    fun d => v (CellScheme.below.incl c d)
  have hm : ∀ d : I.carrier.below (I.carrier.cell c.1),
      I.carrier.grade d.1 ≤ I.carrier.grade self.1 := fun d => d.2.2
  have hv' : SelfVis (I.carrier.grade self.1) (qloc self) := (hv.orderly c).symm
  have hg : I.carrier.grade self.1 = N := congrArg Prod.snd (I.added_index a false)
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness hm hv' (hv.locality c)
  refine ⟨τ, hg ▸ hτ, hb, ?_⟩
  intro d
  let e : I.carrier.below (I.carrier.cell (I.added a false)) :=
    ⟨d.1, by rw [I.added_index]; exact d.2⟩
  exact (congrArg τ (I.leaf_row a e)).symm.trans (hr e)

/-- Serving one retained owner is sufficient; no global maximum is required. -/
theorem exists_serving_chart {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v)
    (c : I.carrier.below (A, N)) (hc : I.carrier.grade c.1 = N) (seed : Q) :
    ∃ a : Q, v c ≤ v (I.addedAt a false) ∧
      ∃ τ : ExtOrd → ExtOrd, Witness (gTop N) τ ∧
        (∀ x, τ x ≤ v (I.addedAt a false)) ∧
        ∀ d : I.carrier.below (A, N),
          τ (I.source a d.1) = min (v d) (v (I.addedAt a false)) := by
  obtain ⟨e, he, hce⟩ := hv.availability c (I.addedAt seed false)
    (by simpa only [CellScheme.scope, addedAt, I.added_index] using c.2.1)
    (by simpa only [CellScheme.grade, addedAt, I.added_index] using hc)
  have hei : I.carrier.cell e.1 = (A, N) := he.trans (I.added_index seed false)
  let q : Controller I.carrier N := ⟨e.1, hei⟩
  rcases hm : I.member q with ⟨a, marked⟩
  have heq : e = I.addedAt a marked := by
    apply Subtype.ext
    have hh := (congrArg Subtype.val
      ((SeparatedSourceLayerCarrier.controllerEquiv D (Node (Q := Q)) N
        I.positive I.height I.separated).apply_symm_apply q)).symm
    change e.1 = I.added (I.member q).1 (I.member q).2 at hh
    simpa only [hm] using hh
  refine ⟨a, hce.trans ?_, I.leaf_chart hv a⟩
  rw [heq]
  exact I.node_le_leaf hv a marked

/-- The marked reading detects source activation on every serving leaf. -/
theorem gate_pos_of_chart (a b : Q) {v : I.carrier.below (A, N) → ExtOrd}
    {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ)
    (hr : ∀ d : I.carrier.below (A, N),
      τ (I.source a d.1) = min (v d) (v (I.addedAt a false)))
    (hh : v (I.addedAt a false) ≠ ⊥) (hz : v (I.addedAt b true) ≠ ⊥) :
    I.fields a I.gate ≠ ⊥ := by
  intro hzero
  have hs : I.source a (I.added b true) = ⊥ :=
    le_bot_iff.mp ((I.source_marked_le a b).trans_eq hzero)
  have he := hr (I.addedAt b true)
  rw [show I.source a (I.addedAt b true).1 = ⊥ from hs, hτ.bot] at he
  exact (min_ne_bot hz hh) he.symm

/-- One positive installed node activates a chart serving the retained cap. -/
theorem exists_active_chart {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v)
    (c : I.carrier.below (A, N)) (hc : I.carrier.grade c.1 = N)
    (hpos : v c ≠ ⊥) (b : Q) (hz : v (I.addedAt b true) ≠ ⊥) :
    ∃ a : Q, v c ≤ v (I.addedAt a false) ∧ I.fields a I.gate ≠ ⊥ ∧
      ∃ τ : ExtOrd → ExtOrd, Witness (gTop N) τ ∧
        (∀ x, τ x ≤ v (I.addedAt a false)) ∧
        ∀ d : I.carrier.below (A, N),
          τ (I.source a d.1) = min (v d) (v (I.addedAt a false)) := by
  obtain ⟨a, hca, τ, hτ, hb, hr⟩ := I.exists_serving_chart hv c hc b
  have hh : v (I.addedAt a false) ≠ ⊥ := fun he =>
    hpos (le_bot_iff.mp (hca.trans_eq he))
  exact ⟨a, hca, I.gate_pos_of_chart a b hτ hr hh hz, τ, hτ, hb, hr⟩

/-- External-cap representation includes all nodes and every predecessor auxiliary. -/
theorem exists_cap_chart {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v)
    (c : I.carrier.below (A, N)) (hc : I.carrier.grade c.1 = N) (seed : Q)
    {γ : ExtOrd} (hγ : SelfVis N γ) (hreach : γ ≤ v c) :
    ∃ a τ, Witness (gTop N) τ ∧ (∀ x, τ x ≤ γ) ∧
      ∀ d : I.carrier.below (A, N), τ (I.source a d.1) = min (v d) γ := by
  obtain ⟨a, hca, τ, hτ, -, hr⟩ := I.exists_serving_chart hv c hc seed
  refine ⟨a, fun x => min (τ x) γ, FreeDiagonal.clip_witness hτ hγ,
    fun _ => min_le_right _ _, ?_⟩
  intro d
  exact (congrArg (fun x => min x γ) (hr d)).trans (by
    rw [min_assoc, min_eq_right (hreach.trans hca)])

end
end VaughtConjecture.Knight.FinalGateLayer.Input

end

end _Consolidated_037
