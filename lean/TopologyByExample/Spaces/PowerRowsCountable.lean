/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsValues
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Hereditary Lindelöfness of countable powers

For each finite support, use hereditary Lindelöfness of the product
on those coordinates to thin all cylinders refining some given cover member.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof CoverGames

variable {X A B : Type} [TopologicalSpace X]

private theorem thin_support {ι : Type} (U : ι → Set (A → X)) (F : Finset A)
    [HereditarilyLindelofSpace (F → X)] :
    ∃ t : Set ι, t.Countable ∧ ∀ (i : ι) (V : Set (F → X)), IsOpen V →
      (fun x : A → X ↦ fun j : F ↦ x j) ⁻¹' V ⊆ U i →
      (fun x : A → X ↦ fun j : F ↦ x j) ⁻¹' V ⊆ ⋃ k ∈ t, U k := by
  let π := fun x : A → X ↦ fun j : F ↦ x j
  let D := {q : ι × Set (F → X) // IsOpen q.2 ∧ π ⁻¹' q.2 ⊆ U q.1}
  let V : D → Set (F → X) := fun q ↦ q.val.2
  have h := HereditarilyLindelofSpace.isLindelof (⋃ q, V q)
  obtain ⟨s, hs, hc⟩ := h.elim_countable_subcover V (fun q ↦ q.property.1) (Subset.refl _)
  refine ⟨(fun q : D ↦ q.val.1) '' s, hs.image _, fun i W ho hm x hx ↦ ?_⟩
  have hx' : π x ∈ ⋃ q, V q := mem_iUnion.mpr ⟨⟨(i, W), ho, hm⟩, hx⟩
  obtain ⟨q, hq, he⟩ := mem_iUnion₂.mp (hc hx')
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hq, q.property.2 he⟩

/-- If all finite powers are hereditarily Lindelöf, so is each countable power. -/
theorem hereditary_countable (h : ∀ n : ℕ, HereditarilyLindelofSpace (Fin n → X))
    (A : Type) [Countable A] : HereditarilyLindelofSpace (A → X) := by
  classical
  refine ⟨fun S _ ↦ isLindelof_of_countable_subcover fun {ι} U ho hc ↦ ?_⟩
  have hf (F : Finset A) : HereditarilyLindelofSpace (F → X) := by
    have := h (Fintype.card F)
    let e := Homeomorph.piCongrLeft (Y := fun _ ↦ X) (Fintype.equivFin F)
    exact e.isInducing.hereditarilyLindelofSpace
  choose t ht hthin using fun F : Finset A ↦ @thin_support X A _ ι U F (hf F)
  refine ⟨⋃ F, t F, countable_iUnion ht, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨F, u, hu, hs⟩ := isOpen_pi_iff.mp (ho i) x hi
  let V : Set (F → X) := univ.pi (fun j ↦ u j)
  have hV : IsOpen V := isOpen_set_pi finite_univ fun j _ ↦ (hu j j.property).1
  have hsub : (fun z : A → X ↦ fun j : F ↦ z j) ⁻¹' V ⊆ U i := fun _ hv ↦
    hs fun j hj ↦ hv ⟨j, hj⟩ (mem_univ _)
  obtain ⟨k, hk, hkm⟩ := mem_iUnion₂.mp (hthin F i V hV hsub
    (a := x) fun j _ ↦ (hu j j.property).2)
  exact mem_iUnion₂.mpr ⟨k, mem_iUnion.mpr ⟨F, hk⟩, hkm⟩

private def flatten (A B X : Type) [TopologicalSpace X] :
    (A → B → X) ≃ₜ (A × B → X) where
  toFun := uncurry
  invFun := curry
  left_inv := fun _ ↦ rfl
  right_inv := fun _ ↦ rfl
  continuous_toFun := continuous_pi fun i ↦
    (continuous_apply i.2).comp (continuous_apply i.1)
  continuous_invFun := continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_apply (i, j)

/-- Finite powers of the countable power inherit hereditary Lindelöfness. -/
theorem hereditary_block (h : ∀ n : ℕ, HereditarilyLindelofSpace (Fin n → X))
    (A B : Type) [Countable A] [Countable B] :
    HereditarilyLindelofSpace (A → B → X) := by
  have := hereditary_countable h (A × B)
  exact (flatten A B X).isInducing.hereditarilyLindelofSpace

variable {m : Matrix} (h : Prepared m) (A : Type) [Countable A]

include h

theorem Prepared.hereditary : HereditarilyLindelofSpace (A → m.space) :=
  hereditary_countable h.powers A

theorem Prepared.omega_power : CountableSubcover .omega (A → m.space) := by
  apply countableSubcover_omega_iff_lindelof_fin.mpr
  intro n
  have := hereditary_block h.powers (Fin n) A
  infer_instance

theorem Prepared.diagonal : IsGδ (diagonal (A → m.space)) := by
  have hh : HereditarilyLindelofSpace ((A → m.space) × (A → m.space)) := by
    let e : ((A → m.space) × (A → m.space)) ≃ₜ (Bool → A → m.space) :=
      { toFun := fun z b ↦ if b then z.1 else z.2
        invFun := fun f ↦ (f true, f false)
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ funext fun b ↦ by cases b <;> rfl
        continuous_toFun := continuous_pi fun b ↦ by
          cases b
          · exact continuous_snd
          exact continuous_fst
        continuous_invFun := (continuous_apply _).prodMk (continuous_apply _) }
    have := hereditary_block h.powers Bool A
    exact e.isInducing.hereditarilyLindelofSpace
  have : PerfectlyNormalSpace ((A → m.space) × (A → m.space)) :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  exact isClosed_diagonal.isGδ

end TopologyByExample.PowerRows
