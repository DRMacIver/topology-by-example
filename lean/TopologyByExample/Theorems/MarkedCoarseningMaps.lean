/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedCoarsening
public import TopologyByExample.Theorems.CoarseningSequences

/-!
# Continuous maps and the homeomorphism group after marking

The old topology is recovered by testing maps out of sequential spaces. The
additional continuity condition involves only fibres and the closures of the
marks. Consequently homeomorphisms are precisely the old homeomorphisms
carrying one such closure onto the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.MarkedCoarsening

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {A : Set X} {B : Set Y}

/-- The countability conditions on fibres suffice even without sequentiality. -/
theorem continuous_of_fibres {f : X → Y} (hf : Continuous f)
    (hyes : ∀ a ∈ A, f a ∈ closure B → ∀ y ≠ f a, (f ⁻¹' {y}).Countable)
    (hno : ∀ a ∈ A, f a ∉ closure B → {x | f x ≠ f a}.Countable) :
    Continuous (fun x : MarkedCoarsening A ↦ (mk (f x.val) : MarkedCoarsening B)) := by
  refine continuous_def.mpr fun U ho ↦ ⟨ho.1.preimage hf, fun a ha hp ↦ ?_⟩
  change mk (f a) ∈ U at hp
  by_cases he : f a ∈ closure B
  · have hc := countable_compl he ho hp
    refine (hc.biUnion fun y hy ↦ hyes a ha he y ?_).mono ?_
    · exact fun h ↦ hy (show mk y ∈ U from h.symm ▸ hp)
    · exact fun x hx ↦ mem_iUnion₂.mpr ⟨f x, hx, rfl⟩
  apply (hno a ha he).mono
  intro x hx
  change f x ≠ f a
  exact fun h ↦ hx (show mk (f x) ∈ U from h.symm ▸ hp)

/-- Mark-preserving maps with countable fibres remain continuous. -/
theorem continuous_of_mapsTo {f : X → Y} (hf : Continuous f) (hm : MapsTo f A B)
    (hc : ∀ y, (f ⁻¹' {y}).Countable) :
    Continuous (fun x : MarkedCoarsening A ↦ (mk (f x.val) : MarkedCoarsening B)) :=
  continuous_of_fibres hf (fun _ _ _ y _ ↦ hc y) fun _ ha he ↦ (he (subset_closure (hm ha))).elim

section Sequential

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X]

/-- The inverse of the identity is sequentially continuous. -/
theorem seqContinuous_val : SeqContinuous (val : MarkedCoarsening A → X) :=
  seqContinuous_of_countable_closed_preimages fun _ ↦ isClosed_val_preimage

/-- All convergent sequences and their limits survive unchanged. -/
theorem tendsto_iff (u : ℕ → X) (x : X) :
    Tendsto (of A ∘ u) atTop (𝓝 (mk x)) ↔ Tendsto u atTop (𝓝 x) :=
  ⟨fun h ↦ seqContinuous_val h, fun h ↦ (continuous_of.tendsto x).comp h⟩

/-- Sequential domains cannot distinguish the two topologies by maps into them. -/
theorem continuous_val_comp [SequentialSpace Y] {f : Y → MarkedCoarsening A}
    (hf : Continuous f) : Continuous (val ∘ f) :=
  SeqContinuous.continuous fun _ _ hu ↦ seqContinuous_val (hf.seqContinuous hu)

/-- The coarsening has unique sequential limits. -/
theorem uniqueSequentialLimits : UniqueSequentialLimitsSpace (MarkedCoarsening A) :=
  ⟨fun hu hv ↦ congrArg mk (UniqueSequentialLimitsSpace.eq_of_tendsto
    (seqContinuous_val hu) (seqContinuous_val hv))⟩

end Sequential

section Maps

variable [SequentialSpace X] [SequentialSpace Y] [UniqueSequentialLimitsSpace Y]

/-- Continuity on marked spaces is ordinary continuity plus two fibre tests at
each mark. In the target the closure of the marks is what counts. -/
theorem continuous_between_iff (hg : ∀ y : Y, IsGδ ({y} : Set Y)) (f : X → Y) :
    Continuous (fun x : MarkedCoarsening A ↦ (mk (f x.val) : MarkedCoarsening B)) ↔
      Continuous f ∧
      (∀ a ∈ A, f a ∈ closure B → ∀ y ≠ f a, (f ⁻¹' {y}).Countable) ∧
      (∀ a ∈ A, f a ∉ closure B → {x | f x ≠ f a}.Countable) := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := Y)
  refine ⟨fun hf ↦ ?_, fun ⟨hc, hyes, hno⟩ ↦ continuous_of_fibres hc hyes hno⟩
  have hc : Continuous f := continuous_val_comp (hf.comp continuous_of)
  refine ⟨hc, fun a ha _ y hy ↦ ?_, fun a ha hn ↦ ?_⟩
  · have ho := (isClosed_val_preimage (A := B) (countable_singleton y)
      isClosed_singleton).isOpen_compl
    have h := (ho.preimage hf).2 a ha (Ne.symm hy)
    change ((f ⁻¹' {y})ᶜ)ᶜ.Countable at h
    rwa [compl_compl] at h
  have h := countable_compl_of_isGδ (A := A) (a := a) (subset_closure ha)
    ((isGδ_singleton (hg (f a)) hn).preimage hf) rfl
  apply h.mono
  intro x hx he
  exact hx (congrArg val he)

omit [SequentialSpace X] [SequentialSpace Y] [UniqueSequentialLimitsSpace Y] in
/-- Two different values on the marks force all fibres to be countable. -/
theorem countable_fibres [T1Space Y] {f : X → Y}
    (hf : Continuous (fun x : MarkedCoarsening A ↦ (mk (f x.val) : MarkedCoarsening B)))
    {a b : X} (ha : a ∈ A) (hb : b ∈ A) (hne : f a ≠ f b) (y : Y) :
    (f ⁻¹' {y}).Countable := by
  have ho := (isClosed_val_preimage (A := B) (countable_singleton y)
    isClosed_singleton).isOpen_compl
  obtain ⟨x, hx, hy⟩ : ∃ x ∈ A, f x ≠ y := by
    by_cases h : f a = y
    · exact ⟨b, hb, h ▸ Ne.symm hne⟩
    exact ⟨a, ha, h⟩
  have h := (ho.preimage hf).2 x hx hy
  change ((f ⁻¹' {y})ᶜ)ᶜ.Countable at h
  rwa [compl_compl] at h

/-- With no nonempty countable opens a mark going outside the closure of the
marks forces constancy. -/
theorem constant_of_unmarked (hg : ∀ y : Y, IsGδ ({y} : Set Y))
    (large : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable) {f : X → Y}
    (hf : Continuous (fun x : MarkedCoarsening A ↦ (mk (f x.val) : MarkedCoarsening B)))
    {a : X} (ha : a ∈ A) (hm : f a ∉ closure B) : ∀ x, f x = f a := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := Y)
  obtain ⟨hc, _, hs⟩ := (continuous_between_iff hg f).mp hf
  intro x
  by_contra h
  exact large _ (isClosed_singleton.preimage hc).isOpen_compl ⟨x, h⟩ (hs a ha hm)

end Maps

/-- On a space with no countable nonempty open sets one mark forces the fixed
point property, even if the old space was disconnected. -/
theorem fixed_singleton [SequentialSpace X] [UniqueSequentialLimitsSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X))
    (large : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable) (a : X) :
    FixedPointProperty (MarkedCoarsening ({a} : Set X)) := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine ⟨fun f hf ↦ ?_⟩
  by_cases he : f (mk a) = mk a
  · exact ⟨_, he⟩
  let g := val ∘ f ∘ of {a}
  have hm : g a ∉ closure ({a} : Set X) := by
    rw [isClosed_singleton.closure_eq]
    exact fun h ↦ he (congrArg mk h)
  have hc := constant_of_unmarked (A := {a}) hg large (f := g) hf (mem_singleton a) hm
  exact ⟨f (mk a), congrArg mk (hc (g a))⟩

/-- A homeomorphism preserving the closures of the marks coarsens. -/
def coarsen (e : X ≃ₜ Y) (he : ∀ x, e x ∈ closure B ↔ x ∈ closure A) :
    MarkedCoarsening A ≃ₜ MarkedCoarsening B where
  toFun x := mk (e x.val)
  invFun y := mk (e.symm y.val)
  left_inv x := congrArg mk (e.symm_apply_apply x.val)
  right_inv y := congrArg mk (e.apply_symm_apply y.val)
  continuous_toFun := continuous_of_injective e.continuous e.injective
    fun x hx ↦ (he x).mpr (subset_closure hx)
  continuous_invFun := continuous_of_injective e.symm.continuous e.symm.injective
    fun y hy ↦ (he _).mp (by rw [e.apply_symm_apply]; exact subset_closure hy)

variable [SequentialSpace X] [SequentialSpace Y]
  [UniqueSequentialLimitsSpace X] [UniqueSequentialLimitsSpace Y]

/-- Every homeomorphism of the coarsenings restores to an old homeomorphism. -/
def restore (e : MarkedCoarsening A ≃ₜ MarkedCoarsening B) : X ≃ₜ Y where
  toFun x := (e (mk x)).val
  invFun y := (e.symm (mk y)).val
  left_inv x := congrArg val (e.symm_apply_apply (mk x))
  right_inv y := congrArg val (e.apply_symm_apply (mk y))
  continuous_toFun := continuous_val_comp (e.continuous.comp continuous_of)
  continuous_invFun := continuous_val_comp (e.symm.continuous.comp continuous_of)

variable [Uncountable X] [Uncountable Y]

/-- The restored homeomorphism preserves the closures of the marks in both directions. -/
theorem restore_closure (hx : ∀ x : X, IsGδ ({x} : Set X)) (hy : ∀ y : Y, IsGδ ({y} : Set Y))
    (e : MarkedCoarsening A ≃ₜ MarkedCoarsening B) (x : X) :
    restore e x ∈ closure B ↔ x ∈ closure A := by
  have h := mapsTo_of_injective (A := B) (B := A) hx (f := restore e.symm) e.symm.continuous
    (restore e.symm).injective
  refine ⟨fun he ↦ ?_, fun he ↦
    mapsTo_of_injective (A := A) (B := B) hy e.continuous (restore e).injective he⟩
  exact (restore e).symm_apply_apply x ▸ (show (restore e).symm (restore e x) ∈ closure A from h he)

/-- Classification by the old spaces with distinguished closed subsets. -/
theorem homeomorphic_iff (hx : ∀ x : X, IsGδ ({x} : Set X)) (hy : ∀ y : Y, IsGδ ({y} : Set Y)) :
    Nonempty (MarkedCoarsening A ≃ₜ MarkedCoarsening B) ↔
      ∃ e : X ≃ₜ Y, ∀ x, e x ∈ closure B ↔ x ∈ closure A :=
  ⟨fun ⟨e⟩ ↦ ⟨restore e, restore_closure hx hy e⟩, fun ⟨e, he⟩ ↦ ⟨coarsen e he⟩⟩

/-- The setwise stabiliser of a subset of a space. -/
def stabiliser (D : Set X) : Subgroup (X ≃ₜ X) where
  carrier := {e | ∀ x, e x ∈ D ↔ x ∈ D}
  one_mem' _ := Iff.rfl
  mul_mem' {e f} he hf x := (he (f x)).trans (hf x)
  inv_mem' {e} he x := by
    change e.symm x ∈ D ↔ x ∈ D
    simpa using (he (e.symm x)).symm

/-- The homeomorphism group is the setwise stabiliser of the closure of the marks. -/
def stabiliserEquiv (hg : ∀ x : X, IsGδ ({x} : Set X)) (A : Set X) :
    (MarkedCoarsening A ≃ₜ MarkedCoarsening A) ≃* stabiliser (closure A) where
  toFun e := ⟨restore e, restore_closure hg hg e⟩
  invFun e := coarsen e.val e.property
  left_inv e := by ext; rfl
  right_inv e := by apply Subtype.ext; ext; rfl
  map_mul' _ _ := by apply Subtype.ext; ext; rfl

/-- This identification preserves the action on points. -/
theorem stabiliserEquiv_apply (hg : ∀ x : X, IsGδ ({x} : Set X))
    (e : MarkedCoarsening A ≃ₜ MarkedCoarsening A) (x : X) :
    (stabiliserEquiv hg A e).val x = (e (mk x)).val := rfl

end TopologyByExample.MarkedCoarsening
