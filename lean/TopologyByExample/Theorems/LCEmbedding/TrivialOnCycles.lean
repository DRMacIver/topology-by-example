/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LCEmbedding.Propagation

/-!
# Triviality on finite permutations

The conjugacy class of any sufficiently high three-cycle contains every three-cycle.
The resulting identities on transpositions make their images agree even when their
supports are moved out to arbitrarily high blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Set

namespace TopologyByExample.LCEmbedding

open Filter Topology

private theorem three {n : ℕ} (hn : 2 < n) :
    ∃ i ∈ block n, ∃ j ∈ block n, ∃ k ∈ block n, i ≠ j ∧ i ≠ k ∧ j ≠ k := by
  refine ⟨⟨n, ⟨0, by omega⟩⟩, mem_block.mpr rfl, ⟨n, ⟨1, by omega⟩⟩, mem_block.mpr rfl,
    ⟨n, ⟨2, hn⟩⟩, mem_block.mpr rfl, ?_, ?_, ?_⟩ <;>
    intro h <;> have := congrArg (fun a : X ↦ a.2.val) h <;> simp at this

private theorem move_three {x y z i j k : X} (hxy : x ≠ y) (hxz : x ≠ z)
    (hyz : y ≠ z) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hiy : i ≠ y) (hiz : i ≠ z) (hjz : j ≠ z) :
    ∃ p : S, p * cycle i j k * p⁻¹ = cycle x y z := by
  refine ⟨flip i x * flip j y * flip k z, ?_⟩
  rw [conj_cycle]
  simp only [Subgroup.coe_mul, flip, Perm.mul_apply, swap_apply_of_ne_of_ne hik hiz,
    swap_apply_of_ne_of_ne hij hiy, swap_apply_left, swap_apply_of_ne_of_ne hjk hjz,
    swap_apply_of_ne_of_ne hiy.symm hxy.symm, swap_apply_of_ne_of_ne hjz.symm hyz.symm,
    swap_apply_of_ne_of_ne hiz.symm hxz.symm]

variable {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
  [T2Space H] [LocallyCompactSpace H]

/-- Every three-cycle lies in the kernel. -/
theorem trivial_cycle {K : Set H} (hK : IsCompact K) (hgen : Subgroup.closure K = ⊤)
    (f : S →* H) (hf : Continuous f) (x y z : X) (hxy : x ≠ y) (hxz : x ≠ z)
    (hyz : y ≠ z) : f (cycle x y z) = 1 := by
  by_contra hn
  have hU : {f (cycle x y z)}ᶜ ∈ 𝓝 (1 : H) :=
    isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hn)
  obtain ⟨V, hV, hVU, hc⟩ := local_compact_nhds hU
  obtain ⟨N, hN⟩ := propagate hK hgen f hf hV hc
  let n := N + x.1 + y.1 + z.1 + 3
  obtain ⟨i, hi, j, hj, k, hk, hij, hik, hjk⟩ := three (n := n) (by unfold n; omega)
  have hne (a : X) (ha : a ∈ block n) (b : X) (hb : b.1 < n) : a ≠ b := by
    rintro rfl
    exact hb.ne (mem_block.mp ha)
  obtain ⟨p, hp⟩ := move_three hxy hxz hyz hij hik hjk
    (hne i hi y (by unfold n; omega)) (hne i hi z (by unfold n; omega))
    (hne j hj z (by unfold n; omega))
  have hv := hN n (by unfold n; omega) (f p) i hi j hj k hk hij hik hjk
  rw [← map_inv, ← map_mul, ← map_mul, hp] at hv
  exact hVU hv rfl

/-- Every transposition lies in the kernel. -/
theorem trivial_flip {K : Set H} (hK : IsCompact K) (hgen : Subgroup.closure K = ⊤)
    (f : S →* H) (hf : Continuous f) (x y : X) : f (flip x y) = 1 := by
  have he (x y z : X) (hxy : x ≠ y) (hxz : x ≠ z) : f (flip x y) = f (flip x z) := by
    by_cases hyz : y = z
    · rw [hyz]
    have h := trivial_cycle hK hgen f hf x y z hxy hxz hyz
    rw [cycle, map_mul, ← show (flip x z)⁻¹ = flip x z from rfl, map_inv] at h
    exact mul_inv_eq_one.mp h
  by_cases hxy : x = y
  · have h : flip x y = 1 := Subtype.ext (by rw [hxy]; exact swap_self _)
    rw [h, map_one]
  by_contra hn
  have hU : {f (flip x y)}ᶜ ∈ 𝓝 (1 : H) :=
    isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hn)
  obtain ⟨m, hm⟩ := exists_tail (hf.continuousAt (x := 1)
    (show {f (flip x y)}ᶜ ∈ 𝓝 (f 1) by simpa only [map_one] using hU))
  let n := m + x.1 + 3
  obtain ⟨i, hi, j, hj, -, -, hij, -⟩ := three (n := n) (by unfold n; omega)
  have hxi : x ≠ i := fun h ↦ by
    have := mem_block.mp hi
    have := congrArg Sigma.fst h
    unfold n at *
    omega
  have h := hm (flip_tail (show m < n by unfold n; omega) hi hj)
  have hc : flip i x = flip x i := Subtype.ext (swap_comm _ _)
  apply h
  change f (flip i j) = f (flip x y)
  rw [he x y i hxy hxi, ← hc, he i x j hxi.symm hij]

end TopologyByExample.LCEmbedding
