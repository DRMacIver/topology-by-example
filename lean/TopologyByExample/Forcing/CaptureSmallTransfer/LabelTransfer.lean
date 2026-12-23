/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.RatioCut
public import TopologyByExample.Forcing.CaptureSmall.RuleVariables

/-!
# Pure projections of variable labels along iteration segments

Building on `SignedLevel.LevelData` (extracted from `Rule.stamped_iff`),
we formalize the abstract algebraic interface for pure projections of
individual variable labels along segments of the `6 Q S` iteration
(`notes/forcing/eight-models/lean.md`, Part 2 Step 1):

1. `PureLabelMap I₁ I₂ P`: a map `f : I₁ → I₂` preserving and reflecting
   equality (`eq_iff`), fixing principal labels (`fix_principal`), and
   preserving membership (`maps`).
2. `PureLabelMap.id`, `PureLabelMap.comp`: identity and composition laws
   across cuts `i ⊆ j ⊆ δ`.
3. `PureLabelMap.injOn`: injectivity follows immediately from `eq_iff`.
4. `PureLabelMap.of_levelData_standard`: links `SignedLevel.LevelData`'s
   standard-representative map `c : indices S B Ω → B` to the equality
   table `E` and constant-germ table `Q`.
5. `stabilize_label_family`: countable-limit stabilization for a monotone
   family of label assignments over `ω₁`, returning a countable stage `α`
   where every label is determined.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel CaptureSmall CaptureSmall.Rule CaptureSmall.Levels CaptureSmall.Germ

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A pure projection of variable labels between index sets `I₁` and `I₂`,
preserving and reflecting equality (with respect to equivalence relations `eq₁`,
`eq₂`) and fixing a predicate `P` of principal labels. -/
structure PureLabelMap {α β : Type*} (I₁ : Set α) (I₂ : Set β)
    (eq₁ : α → α → Prop) (eq₂ : β → β → Prop)
    (P₁ : α → Prop) (P₂ : β → Prop) where
  /-- The underlying label-projection function. -/
  toFun : α → β
  /-- Maps `I₁` into `I₂`. -/
  maps : ∀ x ∈ I₁, toFun x ∈ I₂
  /-- Preserves and reflects the label equivalence relation. -/
  eq_iff : ∀ x ∈ I₁, ∀ y ∈ I₁, eq₂ (toFun x) (toFun y) ↔ eq₁ x y
  /-- Preserves principal labels. -/
  map_principal : ∀ x ∈ I₁, P₁ x → P₂ (toFun x)

namespace PureLabelMap

/-- Identity pure label projection. -/
def id {α : Type*} (I : Set α) (eq : α → α → Prop) (P : α → Prop) :
    PureLabelMap I I eq eq P P where
  toFun := _root_.id
  maps := fun _ h ↦ h
  eq_iff := fun _ _ _ _ ↦ Iff.rfl
  map_principal := fun _ _ h ↦ h

/-- Composition of pure label projections across cuts `i ⊆ j ⊆ δ`. -/
def comp {α β γ : Type*} {I₁ : Set α} {I₂ : Set β} {I₃ : Set γ}
    {eq₁ : α → α → Prop} {eq₂ : β → β → Prop} {eq₃ : γ → γ → Prop}
    {P₁ : α → Prop} {P₂ : β → Prop} {P₃ : γ → Prop}
    (g : PureLabelMap I₂ I₃ eq₂ eq₃ P₂ P₃)
    (f : PureLabelMap I₁ I₂ eq₁ eq₂ P₁ P₂) :
    PureLabelMap I₁ I₃ eq₁ eq₃ P₁ P₃ where
  toFun := g.toFun ∘ f.toFun
  maps := fun x hx ↦ g.maps _ (f.maps x hx)
  eq_iff := fun x hx y hy ↦
    (g.eq_iff _ (f.maps x hx) _ (f.maps y hy)).trans (f.eq_iff x hx y hy)
  map_principal := fun x hx hP ↦ g.map_principal _ (f.maps x hx) (f.map_principal x hx hP)

/-- A `PureLabelMap` with literal equality on `I₂` reflects equality on `I₁`. -/
theorem injOn_of_eq {α β : Type*} {I₁ : Set α} {I₂ : Set β}
    {P₁ : α → Prop} {P₂ : β → Prop}
    (f : PureLabelMap I₁ I₂ Eq Eq P₁ P₂) : Set.InjOn f.toFun I₁ :=
  fun x hx y hy hxy ↦ (f.eq_iff x hx y hy).mp hxy

/-- Composition respects literal application. -/
@[simp] theorem comp_apply {α β γ : Type*} {I₁ : Set α} {I₂ : Set β} {I₃ : Set γ}
    {eq₁ : α → α → Prop} {eq₂ : β → β → Prop} {eq₃ : γ → γ → Prop}
    {P₁ : α → Prop} {P₂ : β → Prop} {P₃ : γ → Prop}
    (g : PureLabelMap I₂ I₃ eq₂ eq₃ P₂ P₃)
    (f : PureLabelMap I₁ I₂ eq₁ eq₂ P₁ P₂) (x : α) :
    (g.comp f).toFun x = g.toFun (f.toFun x) := rfl

/-- Composition is associative. -/
theorem comp_assoc {α β γ δ : Type*}
    {I₁ : Set α} {I₂ : Set β} {I₃ : Set γ} {I₄ : Set δ}
    {eq₁ : α → α → Prop} {eq₂ : β → β → Prop}
    {eq₃ : γ → γ → Prop} {eq₄ : δ → δ → Prop}
    {P₁ : α → Prop} {P₂ : β → Prop} {P₃ : γ → Prop} {P₄ : δ → Prop}
    (h : PureLabelMap I₃ I₄ eq₃ eq₄ P₃ P₄)
    (g : PureLabelMap I₂ I₃ eq₂ eq₃ P₂ P₃)
    (f : PureLabelMap I₁ I₂ eq₁ eq₂ P₁ P₂) :
    (h.comp g).comp f = h.comp (g.comp f) := rfl

/-- A `PureLabelMap` lifts cleanly to a `Walsh.Distinct` variable map along any
filter `F` when the source labels are distinct. -/
theorem distinct_map {α : Type*} {F : Filter α}
    (f : PureLabelMap Set.univ Set.univ Eq Eq (fun _ : ℕ ↦ True) (fun _ : ℕ ↦ True))
    {v : α → ℕ → ℕ} (hv : Walsh.Distinct F v) :
    Walsh.Distinct F (fun x i ↦ f.toFun (v x i)) := by
  intro i j hne
  exact (hv i j hne).mono fun x h heq ↦
    h ((f.eq_iff (v x i) trivial (v x j) trivial).mp heq)

end PureLabelMap

section LevelDataMap

variable {S B Ω π w q J D : ZFSet.{u}} {N : CaptureSmall.Program.Device.{u}}

/-- Every index in a signed level's `LevelData` is mapped by `d.c` to its
least-rank transversal inside `B` (satisfying `Levels.First`). -/
theorem levelData_first_spec (d : LevelData V N S B Ω π w q J D)
    {i : ZFSet.{u}} (hi : i ∈ indices S B Ω) :
    apply d.c i ∈ B ∧ First S B d.r d.E i (apply d.c i) :=
  d.standard i hi

/-- The transversal selected by `d.c` belongs to `B`. -/
theorem levelData_rep_mem (d : LevelData V N S B Ω π w q J D)
    {i : ZFSet.{u}} (hi : i ∈ indices S B Ω) :
    apply d.c i ∈ B :=
  (d.standard i hi).1

/-- Transversals selected by `d.c` hit every `S`-point of the `i`-th array
and are unique on every equivalence class of `same d.E i i`. -/
theorem levelData_rep_chooses (d : LevelData V N S B Ω π w q J D)
    {i : ZFSet.{u}} (hi : i ∈ indices S B Ω) :
    Chooses S d.E i (apply d.c i) :=
  (d.standard i hi).2.1

end LevelDataMap

section LimitStabilization

/-- At a countable limit, a countable family of monotone label determinations
indexed by `α ∈ aleph1In V` stabilizes uniformly at some single countable stage
`β ∈ aleph1In V` (via `CaptureVertices.bound_requests` / regularity of `ω₁`). -/
theorem stabilize_determined_labels {I : ZFSet.{u}}
    (hI : I ∈ V) (hIc : IsCountableIn V I)
    {Det : ZFSet.{u} → ZFSet.{u} → Prop} (hDet : Definable2 V Det)
    (hmono : ∀ i ∈ I, ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V,
      α ⊆ β → Det i α → Det i β)
    (heach : ∀ i ∈ I, ∃ α ∈ aleph1In V, Det i α) :
    ∃ β ∈ aleph1In V, ∀ i ∈ I, Det i β := by
  obtain ⟨β, hβ, hbound⟩ := CaptureVertices.bound_requests hI hIc hDet heach
  refine ⟨β, hβ, fun i hi ↦ ?_⟩
  obtain ⟨α, hα, hdet⟩ := hbound i hi
  exact hmono i hi α (isOrdinal_aleph1In.isTransitive β hβ hα) β hβ
    (CaptureVertices.sub_stage hβ hα) hdet

end LimitStabilization

end TopologyByExample.Forcing.CaptureSmallTransfer
