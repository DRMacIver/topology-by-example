/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsGroup
import Mathlib.Tactic

/-!
# Closed embedding by letters

Near a reduced word with at least two letters, every reduced word has at
least two letters. Near a singleton the only other singleton words are
obtained from nearby original points. The identity has a neighborhood of
even words.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Pairing


open FreeBoolean
namespace Gauge

variable {X : Type} {D : Gauge X}

private theorem short_pair {x y : X} {r : ℝ} (h : D.q x y < r) :
    ι x * ι y ∈ D.ball r :=
  ⟨_, _, .pair x y .nil, by rw [word_cons, word_cons, word_zero, mul_one], by simpa using h⟩

private theorem even {x : X} {r : ℝ} : ι x ∉ D.ball r := by
  intro h
  obtain ⟨c, _, hs⟩ := D.ball_subset (8 * r) (show ι x ∈ D.ball (8 * r / 8) by
    rwa [mul_div_cancel_left₀ _ (by norm_num : (8 : ℝ) ≠ 0)])
  have aux {t : Multiset X} (ht : D.Sweep t c) : t.card ≠ 1 := by
    cases ht <;> simp
  exact aux hs (by simp)

private theorem near {x y : X} {e r : ℝ}
    (h : D.Moves (support (ι x)).val r (support (ι y)).val e) : D.q x y ≤ 4 * r := by
  obtain ⟨f, m, h, hn, -, hf⟩ := h
  have hx : x ∈ (support (ι x)).val := by simp
  have hy : f x ∈ (support (ι y)).val := by
    rw [h]
    exact Multiset.mem_add.mpr (.inl (Multiset.mem_map_of_mem f hx))
  have he : f x = y := by simpa using hy
  have hh := hf x hx
  rw [he] at hh
  linarith [hn.nonneg]

variable [TopologicalSpace X]

/-- The generator map is a closed embedding for the matching topology. -/
theorem embedding (h : D.Fits) :
    let _ : TopologicalSpace (FreeBoolean X) := D.basis.topology
    IsClosedEmbedding (ι : X → FreeBoolean X) := by
  let _ : TopologicalSpace (FreeBoolean X) := D.basis.topology
  dsimp only
  rw [IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap]
  refine ⟨continuous_iff_continuousAt.mpr ?_, ι_injective, ?_⟩
  · intro x
    refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨r, hr, hk⟩ := (D.mem_nhds _ _).mp hu
    refine mem_of_superset (h.1 x r hr) fun y hy ↦ ?_
    have := hk _ (short_pair (show D.q x y < r from hy))
    rwa [← mul_assoc, FreeBoolean.mul_self, one_mul] at this
  · intro F hF
    refine isClosed_of_closure_subset fun g hg ↦ ?_
    have close (r : ℝ) (hr : 0 < r) : ∃ y ∈ F, ∃ k ∈ D.ball r, g * k = ι y := by
      have hm : (fun k ↦ g * k) '' D.ball r ∈ 𝓝 g :=
        (D.mem_nhds _ _).mpr ⟨r, hr, fun k hk ↦ ⟨k, hk, rfl⟩⟩
      obtain ⟨_, ⟨k, hk, rfl⟩, y, hy, hy'⟩ := mem_closure_iff_nhds.mp hg _ hm
      exact ⟨y, hy, k, hk, hy'.symm⟩
    obtain ⟨r, hr, hs⟩ := D.safe_exists (support g).val
    obtain ⟨y, -, k, hk, he⟩ := close r hr
    obtain ⟨_, -, hm⟩ := perturb hs hk
    have hh := hm.card_le
    rw [he] at hh
    have hc : (support g).card ≤ 1 := by simpa using hh
    have hp : 0 < (support g).card := by
      by_contra! hn
      have hg' := support_eq_empty.mp (Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hn))
      rw [hg', one_mul] at he
      exact even (he ▸ hk : ι y ∈ D.ball r)
    obtain ⟨x, hx⟩ := Finset.card_eq_one.mp (le_antisymm hc hp)
    have hg' : g = ι x := support_injective (hx.trans (support_ι _).symm)
    subst g
    refine ⟨x, hF.closure_subset ?_, rfl⟩
    · rw [mem_closure_iff_nhds]
      intro U hu
      obtain ⟨s, hs', hU⟩ := h.2 x U hu
      obtain ⟨z, hz, l, hl, he'⟩ := close (s / 8) (by positivity)
      have hsafe : D.Safe (support (ι x)).val (s / 8) := by simp [Safe]
      obtain ⟨_, -, hm'⟩ := perturb hsafe hl
      rw [he'] at hm'
      exact ⟨z, hU z (by linarith [near hm']), hz⟩

end Gauge
end TopologyByExample.OpenProblems.Resolved.Pairing
