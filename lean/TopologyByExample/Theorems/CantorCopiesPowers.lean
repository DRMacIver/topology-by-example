/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopies
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Countable powers and Cantor copies

Even a single proper nonempty open set gives a discrete
two-point subspace of the square. Reindex its countable power
to obtain a Cantor copy inside the countable power of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace ContainsCantorSet

/-- An indiscrete space cannot contain the Cantor set. -/
theorem not_indiscrete (h : ContainsCantorSet X) : ¬ IndiscreteTopology X := by
  obtain ⟨f, hf⟩ := h
  intro _
  have ho : IsOpen ((fun x : ℕ → Bool ↦ x 0) ⁻¹' ({true} : Set Bool)) :=
    (isOpen_discrete _).preimage (continuous_apply 0)
  obtain ⟨V, hv, he⟩ := hf.isInducing.isOpen_iff.mp ho
  rcases (IndiscreteTopology.isOpen_iff V).mp hv with rfl | rfl
  · exact (show (fun _ ↦ true) ∉ f ⁻¹' ∅ from fun h ↦ h) (he.symm ▸ rfl)
  have hn : (fun _ ↦ false) ∈ f ⁻¹' univ := trivial
  rw [he] at hn
  exact Bool.false_ne_true hn

/-- An exchanged pair of points distinguished by an open set
gives a copy of the two-point discrete space. -/
private theorem discrete_pair (h : ¬ IndiscreteTopology X) :
    ∃ g : Bool → X × X, IsEmbedding g := by
  obtain ⟨V, hv, x, hx, y, hy⟩ : ∃ V : Set X, IsOpen V ∧ ∃ x ∈ V, ∃ y, y ∉ V := by
    by_contra! hn
    refine h ⟨eq_top_iff.mpr fun U hu ↦ (isOpen_top_iff U).mpr ?_⟩
    exact or_iff_not_imp_left.mpr fun he ↦
      let ⟨x, hx⟩ := ne_empty_iff_nonempty.mp he
      eq_univ_of_forall (hn _ hu x hx)
  let g : Bool → X × X := fun b ↦ if b then (y, x) else (x, y)
  have hd : @DiscreteTopology Bool (induced g inferInstance) := by
    refine (@discreteTopology_iff_isOpen_singleton Bool (induced g inferInstance)).mpr ?_
    intro b
    cases b
    · refine isOpen_induced_iff.mpr ⟨Prod.fst ⁻¹' V, hv.preimage continuous_fst, ?_⟩
      ext c
      cases c <;> simp [g, hx, hy]
    refine isOpen_induced_iff.mpr ⟨Prod.snd ⁻¹' V, hv.preimage continuous_snd, ?_⟩
    ext c
    cases c <;> simp [g, hx, hy]
  refine ⟨g, ⟨by rw [hd.eq_bot]; exact DiscreteTopology.eq_bot⟩, ?_⟩
  have he : x ≠ y := fun e ↦ hy (e ▸ hx)
  intro b c hb
  cases b <;> cases c <;> simp [g, he, he.symm] at *

/-- The countable power contains the Cantor set exactly for a
nonindiscrete factor. -/
theorem power_iff : ContainsCantorSet (ℕ → X) ↔ ¬ IndiscreteTopology X := by
  refine ⟨fun h _ ↦ h.not_indiscrete inferInstance, fun hn ↦ ?_⟩
  obtain ⟨g, hg⟩ := discrete_pair hn
  have hp : IsEmbedding (Pi.map (fun _ : ℕ ↦ g)) := IsEmbedding.piMap fun _ ↦ hg
  let F := fun z : ℕ → X × X ↦ (Prod.fst ∘ z, Prod.snd ∘ z)
  let G := fun p : (ℕ → X) × (ℕ → X) ↦ fun n ↦ (p.1 n, p.2 n)
  have he : LeftInverse G F := fun _ ↦ rfl
  have hG : Continuous G := continuous_pi fun n ↦
    ((continuous_apply n).comp continuous_fst).prodMk ((continuous_apply n).comp continuous_snd)
  have hF : Continuous F :=
    (continuous_pi fun n ↦ continuous_fst.comp (continuous_apply n)).prodMk
      (continuous_pi fun n ↦ continuous_snd.comp (continuous_apply n))
  let e : ((ℕ → X) × (ℕ → X)) ≃ₜ (ℕ → X) :=
    Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ ↦ X) Equiv.natSumNatEquivNat)
  exact ⟨_, e.isEmbedding.comp ((he.isEmbedding hG hF).comp hp)⟩

end ContainsCantorSet

/-- A countable power has only countable compacta precisely when the
base space has at most one point. -/
theorem CompactSetsCountable.power_iff : CompactSetsCountable (ℕ → X) ↔ Subsingleton X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ of_countable⟩
  by_contra hn
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let g : Bool → X := fun b ↦ if b then x else y
  have hg : Injective g := by
    intro b c he
    cases b <;> cases c <;> simp [g, hxy, hxy.symm] at *
  let f := fun s : ℕ → Bool ↦ g ∘ s
  have hf : Continuous f := continuous_pi fun n ↦
    (show Continuous g from continuous_of_discreteTopology).comp (continuous_apply n)
  have hi : Injective f := fun _ _ he ↦ funext fun n ↦ hg (congrFun he n)
  exact ContainsCantorSet.not_compactSetsCountable (X := ℕ → Bool)
    ⟨id, IsEmbedding.id⟩ (of_injective h hf hi)

end TopologyByExample
