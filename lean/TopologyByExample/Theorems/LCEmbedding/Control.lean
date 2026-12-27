/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LCEmbedding.Cycles
public import TopologyByExample.Theorems.LCEmbedding.Pigeonhole

/-!
# Controlling all three-cycles in a large block

If the images of the three-cycles lie in a fixed compact set, a quotient of two of them
is small. Two more cycles suffice to conjugate that quotient to any prescribed cycle.
The compactness bounds can therefore be chosen independently of the homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Set

namespace TopologyByExample.LCEmbedding

open Topology
open scoped Pointwise

variable {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

/-- All three-cycles in a block map into the given set. -/
def Within (f : S →* H) (n : ℕ) (C : Set H) : Prop :=
  ∀ x ∈ block n, ∀ y ∈ block n, ∀ z ∈ block n,
    x ≠ y → x ≠ z → y ≠ z → f (cycle x y z) ∈ C

private theorem enough {N n : ℕ} (hn : N + 3 < n) (x y z : X) :
    N < (block n \ {x, y, z}).card := by
  have he : ({x, y, z} : Finset X).card ≤ 3 := by
    have := Finset.card_insert_le x ({y, z} : Finset X)
    have := Finset.card_insert_le y ({z} : Finset X)
    rw [Finset.card_singleton] at this
    omega
  have := Finset.le_card_sdiff ({x, y, z} : Finset X) (block n)
  rw [card_block] at this
  omega

/-- For sufficiently large blocks, a compact bound on the images of the three-cycles
forces all of them to map into a prescribed identity neighbourhood. -/
theorem control {C V : Set H} (hC : IsCompact C) (hV : V ∈ 𝓝 (1 : H)) :
    ∃ N : ℕ, ∀ n > N, ∀ f : S →* H, Within f n C → Within f n V := by
  obtain ⟨D, hD, hconj⟩ := compact_conj (hC.mul hC) hV
  obtain ⟨N, hN⟩ := compact_pigeonhole hC hD
  refine ⟨N+3, fun n hn f hf x hx y hy z hz hxy hxz hyz ↦ ?_⟩
  have ht (i : X) (hi : i ∈ block n \ {x, y, z}) :
      i ∈ block n ∧ i ≠ x ∧ i ≠ y ∧ i ≠ z := by simpa using hi
  obtain ⟨i, hi, j, hj, hij, hd⟩ := hN _ (fun i ↦ f (cycle x i y)) (enough hn x y z) (by
    intro i hi
    obtain ⟨hi, hix, hiy, -⟩ := ht _ hi
    exact hf _ hx _ hi _ hy hix.symm hxy hiy)
  obtain ⟨hi, hix, hiy, hiz⟩ := ht _ hi
  obtain ⟨hj, hjx, hjy, hjz⟩ := ht _ hj
  have hq : f (cycle x i j) ∈ D := by
    rwa [← cycle_quotient x i j y, map_mul, map_inv]
  have hb : f (cycle y i j * cycle j y z) ∈ C * C := by
    rw [map_mul]
    exact Set.mul_mem_mul (hf _ hy _ hi _ hj hiy.symm hjy.symm hij)
      (hf _ hj _ hy _ hz hjy hjz hyz)
  rw [← cycle_replace x y z i j hxy hxz hix hiz hjx hyz hij, map_mul, map_mul, map_inv]
  exact hconj _ hb _ hq

end TopologyByExample.LCEmbedding
