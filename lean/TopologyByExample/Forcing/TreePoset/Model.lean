/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Bounded reflection for countable elementary submodels

Closure properties of a countable elementary submodel `K` of `H(θ)`, stated for predicates which
are bounded in a list of parameters from `K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit.Model

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K A x y : ZFSet.{u}}

/-- Elements of the submodel are in `H(θ)`. -/
theorem hered (h : Model V θ K) (hx : x ∈ K) : x ∈ heredCardLtIn V θ := h.elem.2.2.1 hx

/-- Bounded separation in the submodel. -/
theorem sep (h : Model V θ K) (hA : A ∈ K) {P : ZFSet.{u} → Prop} {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : PureDelta0 R) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ K)
    (he : ∀ x ∈ A, R (envCons x (envOfList l)) ↔ P x) : ZFSet.sep P A ∈ K :=
  elemSubmodel_sep_mem_of_pureDelta0 h.mem h.regular h.omega h.elem hA hR l hl he

/-- Bounded existential statements have witnesses in the submodel. -/
theorem witness (h : Model V θ K) (hA : A ∈ K) {P : ZFSet.{u} → Prop}
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ K)
    (he : ∀ x ∈ A, R (envCons x (envOfList l)) ↔ P x) (hx : ∃ x ∈ A, P x) :
    ∃ x ∈ K, x ∈ A ∧ P x := by
  obtain ⟨x, hx, hp⟩ := hx
  obtain ⟨y, hy, hyA⟩ := h.pick (h.sep hA hR l hl he) ⟨x, ZFSet.mem_sep.mpr ⟨hx, hp⟩⟩
  exact ⟨y, hy, ZFSet.mem_sep.mp hyA⟩

/-- The submodel is closed under pairs. -/
theorem pair (h : Model V θ K) (hx : x ∈ K) (hy : y ∈ K) : ZFSet.pair x y ∈ K :=
  elemSubmodel_pair_mem h.mem h.regular h.omega h.elem.2.2 hx hy

/-- The submodel contains the components of its pairs. -/
theorem unpair (h : Model V θ K) (hx : ZFSet.pair x y ∈ K) : x ∈ K ∧ y ∈ K :=
  elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 hx

/-- A nonempty submodel contains `ω₁`. -/
theorem aleph1 (h : Model V θ K) (hx : x ∈ K) : aleph1In V ∈ K :=
  elemSubmodel_aleph1In_mem h.mem h.regular h.large h.elem.2.2 ⟨x, hx⟩

/-- A nonempty submodel contains `ω`. -/
theorem omega_mem (h : Model V θ K) (hx : x ∈ K) : ZFSet.omega.{u} ∈ K :=
  elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨x, hx⟩

/-- Countable elements of the submodel are subsets of it. -/
theorem countable_subset (h : Model V θ K) (hx : x ∈ K) (hc : IsCountableIn V x) : x ⊆ K :=
  elemSubmodel_countable_subset h.mem h.regular h.omega h.elem.2.2 hx hc

/-- A finite subset of the submodel belongs to the submodel. -/
theorem finite_mem (h : Model V θ K) (hy : y ∈ K) (hf : Set.Finite {z | z ∈ x})
    (hs : ∀ z ∈ x, z ∈ K) : x ∈ K := by
  have key {s : Set ZFSet.{u}} (hf : s.Finite) (hs : ∀ z ∈ s, z ∈ K) :
      ∃ w ∈ K, ∀ z, z ∈ w ↔ z ∈ s := by
    induction s, hf using Set.Finite.induction_on with
    | empty => exact ⟨∅, elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 ⟨y, hy⟩,
        fun z ↦ by simp⟩
    | @insert a s _ _ ih =>
      obtain ⟨w, hw, he⟩ := ih fun z hz ↦ hs z (Set.mem_insert_of_mem _ hz)
      exact ⟨insert a w, elemSubmodel_insert_mem h.mem h.regular h.omega h.elem.2.2
        (hs a (Set.mem_insert _ _)) hw, fun z ↦ by simp [ZFSet.mem_insert_iff, he]⟩
  obtain ⟨w, hw, he⟩ := key hf hs
  exact (show w = x from ZFSet.ext he) ▸ hw

/-- The countable ordinal cut out by the submodel. -/
abbrev height (V : Set ZFSet.{u}) [TransitiveModel V] (K : ZFSet.{u}) : ZFSet.{u} :=
  K ∩ aleph1In V

/-- The height of the submodel is a countable ordinal of the model. -/
theorem height_mem (h : Model V θ K) : height V K ∈ aleph1In V :=
  (elemSubmodel_inter_aleph1In_isOrdinal h.mem h.regular h.large h.elem).2

/-- Every countable set of parameters is contained in a countable elementary submodel. -/
theorem _root_.TopologyByExample.Forcing.PPointLimit.exists_model {S : ZFSet.{u}} (hS : S ∈ V)
    (hc : IsCountableIn V S) : ∃ θ K, Model V θ K ∧ S ⊆ K := by
  obtain ⟨θ, hθ, hr, h1, hH⟩ := exists_regular_uncountable_cardinal_with hS
  have ht := heredCardLtIn_isTransitive hθ hr.1
  obtain ⟨K, -, hSK, hK⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem hθ) hS (ht _ hH) hc
  exact ⟨θ, K, ⟨hθ, hr, h1, hK⟩, hSK⟩

/-- A set determined by a bounded property belongs to the submodel. -/
theorem of_unique (h : Model V θ K) {d : ZFSet.{u}} (hd : d ∈ heredCardLtIn V θ)
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ K)
    (hK : ∃ x, x ∈ K) (he : ∀ x ∈ heredCardLtIn V θ, R (envCons x (envOfList l)) ↔ x = d) :
    d ∈ K := by
  obtain ⟨φ, -, hφ⟩ := hR
  have hl' (i) : envOfList l i ∈ K := by
    unfold envOfList
    by_cases hj : i < l.length
    · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
    simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), Option.getD_none]
      using elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 hK
  refine elemSubmodel_mem_of_unique_def h.elem.2.2 (φ := φ) hl' hd fun x hx ↦ ?_
  have ht := heredCardLtIn_isTransitive h.mem h.regular.1
  rw [hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ ht _ hu hv) _ fun i ↦ by
    cases i with
    | zero => exact hx
    | succ i => exact h.hered (hl' i)]
  exact he x hx

/-- The submodel is closed under unions. -/
theorem sUnion_mem (h : Model V θ K) (hx : x ∈ K) : ZFSet.sUnion x ∈ K := by
  refine h.of_unique (sUnion_mem_heredCardLtIn h.mem h.regular h.omega (h.hered hx))
    (PureDelta0.isSUnion 1 0) [x] (by simpa using hx) ⟨x, hx⟩ fun _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.PPointLimit.Model
