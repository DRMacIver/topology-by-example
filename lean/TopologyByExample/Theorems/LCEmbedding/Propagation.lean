/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LCEmbedding.Topology
public import TopologyByExample.Theorems.LCEmbedding.Control
import Mathlib.Algebra.Group.Subgroup.Pointwise

/-!
# Propagation along a compact generating set

Once all three-cycles in a sufficiently large block map into a fixed compact identity
neighbourhood, the same is true after conjugation by any element of the target. It is
enough to check one step at a time, since the same bound works for every conjugate
homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Set

namespace TopologyByExample.LCEmbedding

open Topology
open scoped Pointwise

variable {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

private def twist (f : S →* H) (b : H) : S →* H :=
  (MulAut.conj b).toMonoidHom.comp f

/-- Beyond a single cutoff, the images of all three-cycles on any one block stay in the
given neighbourhood under all conjugations in the target group. -/
theorem propagate {K : Set H} (hK : IsCompact K) (hgen : Subgroup.closure K = ⊤)
    (f : S →* H) (hf : Continuous f) {V : Set H} (hV : V ∈ 𝓝 (1 : H)) (hc : IsCompact V) :
    ∃ N : ℕ, ∀ n > N, ∀ b : H, ∀ x ∈ block n, ∀ y ∈ block n, ∀ z ∈ block n,
      x ≠ y → x ≠ z → y ≠ z → b * f (cycle x y z) * b⁻¹ ∈ V := by
  let L := K ∪ K⁻¹
  have hL : IsCompact L := hK.union hK.inv
  obtain ⟨N, hN⟩ := control ((hL.mul hc).mul hL.inv) hV
  obtain ⟨m, hm⟩ := exists_tail (hf.continuousAt (x := 1) (show V ∈ 𝓝 (f 1) by simpa))
  refine ⟨max m N, fun n hn b ↦ ?_⟩
  have hmn : m < n := (le_max_left _ _).trans_lt hn
  have step (a : H) (ha : a ∈ L) (b : H) (hb : Within (twist f b) n V) :
      Within (twist f (a * b)) n V := by
    apply hN n ((le_max_right _ _).trans_lt hn)
    intro x hx y hy z hz hxy hxz hyz
    have h := hb x hx y hy z hz hxy hxz hyz
    change b * f (cycle x y z) * b⁻¹ ∈ V at h
    change a * b * f (cycle x y z) * (a * b)⁻¹ ∈ L * V * L⁻¹
    rw [mul_inv_rev, ← mul_assoc, mul_assoc a, mul_assoc a]
    exact Set.mul_mem_mul (Set.mul_mem_mul ha h) (Set.inv_mem_inv.mpr ha)
  have hb : b ∈ Subgroup.closure K := by rw [hgen]; exact Subgroup.mem_top _
  change Within (twist f b) n V
  refine Subgroup.closure_induction_left (p := fun b _ ↦ Within (twist f b) n V) ?_
    (fun a ha b _ ↦ step a (.inl ha) b)
    (fun a ha b _ ↦ step a⁻¹ (.inr (Set.inv_mem_inv.mpr ha)) b) hb
  intro x hx y hy z hz _ _ _
  change 1 * f (cycle x y z) * 1⁻¹ ∈ V
  rw [one_mul, inv_one, mul_one]
  exact hm ((tail m).mul_mem (flip_tail hmn hx hy) (flip_tail hmn hx hz))

end TopologyByExample.LCEmbedding
