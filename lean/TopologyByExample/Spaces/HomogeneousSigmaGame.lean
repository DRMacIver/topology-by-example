/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigma
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Gruenhage's game on Σ-products

Use a separate strategy in each coordinate that has occurred in a
reply away from its target. Each such coordinate starts a game after
finitely many moves, and only finitely many games run at each stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} {b : A → X}

/-- List all discrepancies of a reply from the target, allowing extra indices. -/
theorem list_changes [Nonempty A] (x y : sigmaSet b) :
    ∃ f : ℕ → A, ∀ i, y.val i ≠ x.val i → ∃ r, f r = i := by
  obtain ⟨j⟩ := ‹Nonempty A›
  have hx : (support b x.val).Countable := x.property
  have hy : (support b y.val).Countable := y.property
  obtain ⟨f, hf⟩ := ((hx.union hy).insert j).exists_eq_range (insert_nonempty _ _)
  refine ⟨f, fun i h ↦ show i ∈ range f from ?_⟩
  rw [← hf]
  refine mem_insert_of_mem _ (or_iff_not_imp_left.mpr fun hn he ↦ ?_)
  exact h (he.trans (not_not.mp hn).symm)

variable [TopologicalSpace X] [Nonempty A]

/-- A coordinate first listed after N moves uses only the replies
starting with move N. The index k is the number of elapsed moves. -/
def gameMove (f : sigmaSet b → ℕ → A) (U : A → (k : ℕ) → (Fin k → X) → Set X)
    (n : ℕ) (z : Fin n → sigmaSet b) : Set (sigmaSet b) :=
  ⋂ k : Fin (n + 1), ⋂ j : Fin (n - k.val), ⋂ r : Fin (n - k.val),
    let i := f (z ⟨j.val, by omega⟩) r.val
    project i ⁻¹' U i k.val (fun l ↦ project i (z ⟨l.val + (n - k.val), by omega⟩))

/-- A winning strategy on each factor gives a winning strategy on the Σ-product. -/
theorem game (h : WSpace X) : WSpace (sigmaSet b) := by
  constructor
  intro x
  choose f hf using list_changes x
  choose U hu hw using fun i ↦ h.out (x.val i)
  refine ⟨gameMove f U, fun n z ↦ ?_, fun s hs ↦ ?_⟩
  · exact iInter_mem.mpr fun k ↦ iInter_mem.mpr fun j ↦ iInter_mem.mpr fun r ↦
      (continuous_project _).continuousAt.preimage_mem_nhds (hu _ _ _)
  apply IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro i
  by_cases he : ∀ n, (s n).val i = x.val i
  · exact tendsto_const_nhds.congr fun n ↦ (he n).symm
  obtain ⟨j, hj⟩ := not_forall.mp he
  obtain ⟨r, hr⟩ := hf _ _ hj
  let N := j + r + 1
  apply (tendsto_add_atTop_iff_nat N).mp
  apply hw i
  intro k
  have h₁ := mem_iInter.mp (hs (k + N)) (⟨k, by omega⟩ : Fin (k + N + 1))
  have h₂ := mem_iInter.mp h₁ ⟨j, by dsimp [N]; omega⟩
  have h₃ := mem_iInter.mp h₂ ⟨r, by dsimp [N]; omega⟩
  change (s (k + N)).val i ∈ U i k (fun l ↦ (s (l.val + N)).val i)
  simpa only [past, Nat.add_sub_cancel_left, hr, mem_preimage, Function.comp_apply,
    project] using h₃

theorem game_iff : WSpace (sigmaSet b) ↔ WSpace X := by
  obtain ⟨i⟩ := ‹Nonempty A›
  exact ⟨fun _ ↦ WSpace.of_inducing (embedding_line (base b) i).isInducing, game⟩

omit [Nonempty A] in
/-- The winning player can force convergence even when replies must be
chosen successively from prescribed sets accumulating at the target. -/
theorem convergent_selection (h : WSpace X) (x : X) (D : ℕ → Set X)
    (hd : ∀ n, x ∈ closure (D n)) :
    ∃ s : ℕ → X, (∀ n, s n ∈ D n) ∧ Tendsto s atTop (𝓝 x) := by
  obtain ⟨U, hu, hw⟩ := h.out x
  obtain ⟨s, hs⟩ := WSpace.play (fun n t ↦ U n t ∩ D n) fun n t ↦
    mem_closure_iff_nhds.mp (hd n) _ (hu n t)
  exact ⟨s, fun n ↦ (hs n).2, hw _ fun n ↦ (hs n).1⟩

end TopologyByExample.HomogeneousSigma
