/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMorePermutations
public import TopologyByExample.Spaces.WeakMoreCompactOpen
public import Mathlib.Logic.Equiv.Option
public import Mathlib.Order.Filter.Curry

/-!
# Exchanging rows in the compact-open topology

The row labels carry an extra distinguished coordinate. Swapping rows
with both indices tending to infinity tends to the identity even
uniformly on each coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

namespace Row

/-- One distinguished position besides the rows. -/
abbrev Labels := Option (ℕ × ℕ)

variable {I G : Type} [One G] [TopologicalSpace G] {L : Set I} (c : Coordinates L Labels)

/-- The row positions as a single injection. -/
def table : ℕ × ℕ ↪ I :=
  (⟨some, fun _ _ h ↦ Option.some.inj h⟩ : ℕ × ℕ ↪ Labels).trans c.index

/-- Exchange the two indicated rows. -/
def swapRows (p : ℕ × ℕ) : Equiv.Perm Labels :=
  Equiv.optionCongr ((Equiv.swap p.1 p.2).prodCongr (Equiv.refl ℕ))

/-- Eventually in the first coordinate and then eventually in the second. -/
def along : Filter (ℕ × ℕ) := atTop.curry atTop

variable (G) in
/-- The homeomorphism induced by exchanging two rows. -/
def exchange (p : ℕ × ℕ) : Mixed G L ≃ₜ Mixed G L := c.perm G (swapRows p)

theorem exchange_moved (r n k : ℕ) (x : Mixed G L) :
    exchange G c (r, n) x ∈ moved G L (table c (r, k)) ↔
      x ∈ moved G L (table c (n, k)) := by
  have he : swapRows (r, n) (some (r, k)) = some (n, k) := by
    change some (Equiv.swap r n r, k) = _
    rw [Equiv.swap_apply_left]
  exact (c.perm_moved _ _ (some (r, k))).trans (by rw [he]; rfl)

theorem exchange_limit :
    let : TopologicalSpace (Mixed G L ≃ₜ Mixed G L) := compactOpenHomeoTopology _
    Tendsto (exchange G c) along (𝓝 (Homeomorph.refl _)) := by
  intro
  apply compact_open_of_coords
  intro i
  by_cases hi : i ∈ range c.index
  · obtain ⟨_ | ⟨m, k⟩, rfl⟩ := hi
    · exact Eventually.of_forall fun p x ↦ c.perm_at _ x none
    rw [along, eventually_curry_iff]
    filter_upwards [eventually_ne_atTop m] with r hr
    filter_upwards [eventually_ne_atTop m] with n hn
    intro x
    have he : swapRows (r, n) (some (m, k)) = some (m, k) := by
      change some (Equiv.swap r n m, k) = _
      rw [Equiv.swap_apply_of_ne_of_ne hr.symm hn.symm]
    rw [exchange, c.perm_at, he]
  exact Eventually.of_forall fun p x ↦ c.perm_off _ x hi

end Row

end TopologyByExample.WeakProduct.Switch
