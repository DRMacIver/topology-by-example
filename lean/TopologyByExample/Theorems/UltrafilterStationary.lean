/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterMotion

/-!
# Self-maps preserving an ultrafilter fix almost every point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.UltrafilterMotion

noncomputable section

/-- If $g$ preserves the ultrafilter, then it is the identity almost everywhere. -/
theorem fixed {p : Ultrafilter ℕ} {g : ℕ → ℕ}
    (h : ∀ A ∈ p, g ⁻¹' A ∈ p) : {n | g n = n} ∈ p := by
  by_contra he
  have hm := Ultrafilter.compl_mem_iff_notMem.mpr he
  let f (n : ℕ) := if g n = n then n + 1 else g n
  have hf (n : ℕ) : f n ≠ n := by
    dsimp only [f]
    split
    · exact Nat.succ_ne_self _
    · assumption
  obtain ⟨A, hA, ha⟩ := exists_free p hf
  obtain ⟨n, hn, hg, hne⟩ := Ultrafilter.nonempty_of_mem (inter_mem hA (inter_mem (h A hA) hm))
  apply ha n hn
  simpa only [f, ite_eq_right (show g n ≠ n from hne)] using (show g n ∈ A from hg)

theorem map_eq_iff (p : Ultrafilter ℕ) (g : ℕ → ℕ) :
    p.map g = p ↔ {n | g n = n} ∈ p := by
  constructor
  · intro he
    exact fixed fun A hA ↦ Ultrafilter.mem_map.mp (he.symm ▸ hA : A ∈ p.map g)
  · intro he
    apply Ultrafilter.coe_injective
    rw [Ultrafilter.coe_map]
    exact Filter.map_congr (show g =ᶠ[(p : Filter ℕ)] id from he) |>.trans Filter.map_id

end

end TopologyByExample.UltrafilterMotion
