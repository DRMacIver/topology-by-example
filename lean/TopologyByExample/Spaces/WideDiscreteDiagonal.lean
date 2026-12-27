/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import Mathlib.Data.Nat.Nth
import all TopologyByExample.Theorems.AlphaProperties

/-!
# An increasing diagonal from an α₄ amalgamation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.WideDiscrete

variable {X : Type*} [TopologicalSpace X]

/-- On a matrix of distinct points, the α₄ amalgamation supplies
a convergent diagonal on a strictly increasing family of rows. -/
theorem diagonal {x : X} {p : ℕ → ℕ → X} (h : Alpha.Space .four X)
    (hi : ∀ i j m n, p i m = p j n → i = j ∧ m = n)
    (ht : ∀ n, Tendsto (p n) atTop (𝓝 x)) :
    ∃ l k : ℕ → ℕ, StrictMono l ∧ Tendsto (fun m ↦ p (l m) (k m)) atTop (𝓝 x) := by
  classical
  have hs (n : ℕ) : Alpha.Converges x (range (p n)) := by
    intro U hu
    have hfin : (p n ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht n hu)
    exact (hfin.image (p n)).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  obtain ⟨A, _, _, _, ha, hk⟩ := h.out x (fun n ↦ range (p n))
    (fun n ↦ ⟨countable_range _, infinite_range_of_injective
      (fun a b e ↦ (hi n n a b e).2), hs n⟩) (by simp)
  let P (n : ℕ) := (range (p n) ∩ A).Nonempty
  have hf : (ofPred P).Infinite := hk
  let l := Nat.nth P
  have hl : StrictMono l := Nat.nth_strictMono hf
  have hit (m) : ∃ k, p (l m) k ∈ A := by
    obtain ⟨_, ⟨k, rfl⟩, h'⟩ := (show P (l m) from Nat.nth_mem_of_infinite hf m)
    exact ⟨k, h'⟩
  choose k he using hit
  let d := fun m ↦ p (l m) (k m)
  have hd : Injective d := fun a b hab ↦ hl.injective (hi _ _ _ _ hab).1
  refine ⟨l, k, hl, ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  intro U hu
  exact mem_cofinite.mpr (((ha U hu).preimage hd.injOn).subset fun m hm ↦ ⟨he m, hm⟩)

end TopologyByExample.WideDiscrete
