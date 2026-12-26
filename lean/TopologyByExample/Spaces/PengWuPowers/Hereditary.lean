/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Simultaneous
public import TopologyByExample.Spaces.PengWuPowers.Clean

/-!
# Hereditary Lindelöfness at the prescribed exponent

Thin a hypothetical right-separated sequence to common coefficient and neighbourhood
data. Each target meets the span at its own row. The simultaneous approximation theorem
then places a later tuple inside the earlier neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

namespace Blocks

private theorem enumerate (F : Ω → Finset Ω) {S : Set Ω} {k : ℕ}
    (h : ∀ ξ ∈ S, (F ξ).card = k) :
    ∃ a : Ω → Fin k → Ω, ∀ ξ ∈ S, StrictMono (a ξ) ∧ ∀ b, b ∈ F ξ ↔ ∃ i, a ξ i = b := by
  classical
  refine ⟨fun ξ ↦ if hξ : ξ ∈ S then (F ξ).orderEmbOfFin (h ξ hξ) else fun _ ↦ ⊥, ?_⟩
  intro ξ hξ
  simp only [dite_eq_left hξ]
  refine ⟨(Finset.orderEmbOfFin _ _).strictMono, fun b ↦ ?_⟩
  rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ (h ξ hξ)]
  rfl

/-- Hereditary Lindelöfness of the entire n-th power of the group. -/
theorem hereditary {n : ℕ} (B : Blocks n) :
    HereditarilyLindelofSpace (Fin n → B.group) := by
  by_contra h
  obtain ⟨S, D, f, V, hS, hD, hV, hthin, hsep⟩ := clean h
  let width (ξ) := (D ξ).card
  obtain ⟨m, hw⟩ := exists_not_bddAbove_fiber hS width
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove hw
  have hm : 0 < m := by
    rw [← show (D ζ).card = m from hζ.2]
    exact Finset.card_pos.mpr ⟨ζ, hD ζ hζ.1⟩
  obtain ⟨l, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm.ne'
  let S₁ := S ∩ width ⁻¹' {l + 1}
  obtain ⟨a, ha⟩ := enumerate D (S := S₁) (k := l + 1) (fun _ h ↦ h.2)
  have ma (ξ) (hξ : ξ ∈ S₁) (i) : a ξ i ∈ D ξ := ((ha ξ hξ).2 _).mpr ⟨i, rfl⟩
  obtain ⟨v, hv⟩ := exists_not_bddAbove_fiber hw (fun ξ j ↦ f ξ (a ξ j))
  let S₂ := S₁ ∩ (fun ξ j ↦ f ξ (a ξ j)) ⁻¹' {v}
  obtain ⟨U, hu, ht⟩ := exists_not_bddAbove_fiber_of_mapsTo hv
    (f := fun ξ i ↦ V ξ (a ξ i)) (countable_pi fun _ ↦ countable_countableBasis _)
    (fun ξ hξ i ↦ (hV ξ hξ.1.1 _ (ma ξ hξ.1 i)).1)
  let T := S₂ ∩ (fun ξ i ↦ V ξ (a ξ i)) ⁻¹' {U}
  have hA : CofinalTuples (a '' T) := by
    intro γ
    obtain ⟨ξ, hξ, hγ⟩ := not_bddAbove_iff.mp ht γ
    obtain ⟨η, hη, he⟩ := not_bddAbove_iff.mp ht ξ
    refine ⟨a η, mem_image_of_mem _ hη, fun i ↦ hγ.trans ?_⟩
    exact hthin ξ hξ.1.1.1 η hη.1.1.1 he _ (hD ξ hξ.1.1.1) _ (ma η hη.1.1 i)
  have hma : ∀ u ∈ a '' T, StrictMono u :=
    forall_mem_image.mpr fun ξ hξ ↦ (ha ξ hξ.1.1).1
  have eq (ξ) (hξ : ξ ∈ T) (x) :
      (∑ j, column n (a ξ j) x • sample (v j) x) = value n (D ξ) (f ξ) x := by
    refine Finset.sum_bij (fun j _ ↦ a ξ j) (fun j _ ↦ ma ξ hξ.1.1 j)
      (fun _ _ _ _ he ↦ (ha ξ hξ.1.1).1.injective he) ?_ ?_
    · intro b hb
      obtain ⟨j, rfl⟩ := ((ha ξ hξ.1.1).2 _).mp hb
      exact ⟨j, Finset.mem_univ _, rfl⟩
    · intro j _
      rw [show f ξ (a ξ j) = v j from congrFun hξ.1.2 j]
  have hn : ∀ u ∈ a '' T, ∀ i,
      (U i ∩ ↑(Submodule.span ℝ (range fun j ↦ sample (v j) (u i)))).Nonempty := by
    rintro _ ⟨ξ, hξ, rfl⟩ i
    rw [← show V ξ (a ξ i) = U i from congrFun hξ.2 i]
    refine ⟨_, (hV ξ hξ.1.1.1 _ (ma ξ hξ.1.1 i)).2, ?_⟩
    rw [← eq ξ hξ]
    exact (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨fun j ↦ column n (a ξ j) (a ξ i),
      rfl⟩
  obtain ⟨_, ⟨ξ, hx, rfl⟩, _, ⟨η, hy, rfl⟩, hlt, hh⟩ :=
    simultaneous hA hA hma hma v U (fun i ↦ isOpen_of_mem_countableBasis (hu i)) hn
  have hxy : ξ < η := by
    rcases lt_trichotomy ξ η with h | rfl | h
    · exact h
    · exact (lt_irrefl _ (hlt 0)).elim
    · exact ((hlt 0).not_ge (hthin η hy.1.1.1 ξ hx.1.1.1 h _
        (ma η hy.1.1 0) _ (ma ξ hx.1.1 0)).le).elim
  apply hsep ξ hx.1.1.1 η hy.1.1.1 hxy
  intro b hb
  obtain ⟨i, rfl⟩ := ((ha ξ hx.1.1).2 _).mp hb
  rw [show V ξ (a ξ i) = U i from congrFun hx.2 i, ← eq η hy]
  exact hh i

end Blocks

end TopologyByExample.PengWuPowers
