/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Evaluate

/-!
# A diagonal obstruction to a convergent sequence

For a sequence tending to zero, suppose every subsequence agrees along
a free ultrafilter with a member of a family determined by any one term.
Only countably many members can meet the range. Unless the sequence is
eventually zero, a diagonal subsequence avoids them all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open MixedGroups

variable {G : Type} [AddCommGroup G] [TopologicalSpace G]

/-- All sequences converging to zero are eventually zero. -/
def Stops (G : Type) [AddCommGroup G] [TopologicalSpace G] :=
  ∀ x : ℕ → G, Tendsto x atTop (𝓝 0) → ∀ᶠ n in atTop, x n = 0

theorem diagonal [T1Space G] {W : Type} (w : W → ℕ → G)
    (hi : ∀ n, Injective (fun z ↦ w z n)) {p : Ultrafilter ℕ}
    (hp : (p : Filter ℕ) ≤ atTop)
    (h : ∀ y : ℕ → G, Tendsto y p (𝓝 0) →
      ∃ z : W, ∀ᶠ n in (p : Filter ℕ), y n = w z n) : Stops G := by
  intro x hx
  let T := ⋃ n : ℕ, (fun z ↦ w z n) ⁻¹' range x
  have : Countable T := (countable_iUnion fun n ↦
    (countable_range x).preimage (hi n)).to_subtype
  have hm {σ : ℕ → ℕ} {z : W} (he : ∀ᶠ n in (p : Filter ℕ), x (σ n) = w z n) :
      z ∈ T := by
    obtain ⟨n, hn⟩ := he.exists
    exact mem_iUnion.mpr ⟨n, σ n, hn⟩
  obtain ⟨a, ha⟩ := h x (hx.mono_left hp)
  have : Nonempty T := ⟨a, hm (σ := id) ha⟩
  obtain ⟨u, hu⟩ := exists_surjective_nat T
  by_contra hne
  have hd (n : ℕ) : ∃ k ≥ n, ∀ j ∈ Iic n, x k ≠ w (u j).val n := by
    by_contra! hn
    have hev : ∀ᶠ k in atTop, ∀ j ∈ Iic n, 0 ≠ w (u j).val n → x k ≠ w (u j).val n := by
      refine (Filter.eventually_all_finite (Set.finite_Iic n)).mpr fun j _ ↦ ?_
      by_cases he : 0 = w (u j).val n
      · exact .of_forall fun _ h ↦ (h he).elim
      exact (hx.eventually (eventually_ne_nhds he)).mono fun _ hk _ ↦ hk
    apply hne
    filter_upwards [hev, eventually_ge_atTop n] with k hk hkn
    obtain ⟨j, hj, he⟩ := hn k hkn
    exact he.trans (by_contra fun hh ↦ hk j hj (Ne.symm hh) he)
  choose σ hσ hd' using hd
  have ht : Tendsto σ atTop atTop := tendsto_atTop_mono hσ tendsto_id
  obtain ⟨z, hz⟩ := h (x ∘ σ) ((hx.comp ht).mono_left hp)
  obtain ⟨j, hj⟩ := hu ⟨z, hm (σ := σ) hz⟩
  obtain ⟨n, hn, he⟩ := (hz.and ((eventually_ge_atTop j).filter_mono hp)).exists
  exact hd' n j he (by rw [hj]; exact hn)

end TopologyByExample.OpenProblems.Resolved.Fibres
