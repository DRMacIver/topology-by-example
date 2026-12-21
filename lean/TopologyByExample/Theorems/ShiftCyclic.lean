/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftStages

/-!
# Passing from the kernel to an infinite cyclic extension

Translation by the lift of a generator has no finite orbits on the kernel
orbits of a free action. Its difference operator is therefore injective on
kernel coinvariants. This lets us reduce a cycle in degree at least two to
two positive-degree cycles modulo the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

universe u

variable {G : Type u} [Group G]

private theorem shift_step (T : ShiftExtension G) : BasisStep T.p.ker ⊤ T.s := by
  refine ⟨le_top, trivial, ?_, ?_⟩
  · intro t _
    let z := (T.p t).toAdd
    have he : T.p (T.s ^ z) = T.p t := by
      rw [map_zpow, T.step]
      apply Multiplicative.toAdd.injective
      simp [z]
    refine ⟨z, t * (T.s ^ z)⁻¹, MonoidHom.mem_ker.mpr ?_, by simp⟩
    rw [map_mul, map_inv, he, mul_inv_cancel]
  · intro i j t ht he
    have h := congrArg (fun x ↦ (T.p x).toAdd) he
    simpa [T.step, MonoidHom.mem_ker.mp ht] using h

private theorem diff_rels_normal {S : Type u} [MulAction G S] {H : Subgroup G} [hn : H.Normal]
    (g : G) {z : S →₀ ℤ} (hz : z ∈ rels H S) : diff g z ∈ rels H S := by
  refine sub_mem (map_relations H H ((MulAut.conj g).toMonoidHom.comp H.subtype)
    (fun h ↦ hn.conj_mem _ h.property g) (translate g) ?_ hz) hz
  intro h y
  change translate g (translate (h : G) y) = translate (g * (h : G) * g⁻¹) (translate g y)
  rw [← translate_mul, ← translate_mul, inv_mul_cancel_right]

variable (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
  (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))

include dd de in
/-- If all positive cycles fill modulo the kernel of an infinite cyclic quotient,
then all cycles of degree at least two fill modulo the entire group. -/
public theorem shift_fills (T : ShiftExtension G)
    (hN : ∀ n, Fills A d T.p.ker n) (n : ℕ) :
    Fills A d (⊤ : Subgroup G) (n + 1) := by
  intro z hz
  have step := shift_step T
  have hd (m : ℕ) (v) : d m (diff T.s v) = diff T.s (d m v) := by
    simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, de]
  obtain ⟨y, hy⟩ := step.decompose hz
  have hdy := map_rels (d n) (de n) hy
  rw [map_sub, dd, hd, zero_sub, neg_mem_iff] at hdy
  obtain ⟨v, hv⟩ := hN n y (step.inject hdy)
  have cycle : d (n + 1) (z - diff T.s v) ∈ rels T.p.ker (A (n + 1)) := by
    have he := add_mem hy (diff_rels_normal T.s hv)
    rwa [map_sub, sub_add_sub_cancel, ← hd, ← map_sub] at he
  obtain ⟨w, hw⟩ := hN (n + 1) _ cycle
  have h := add_mem (rels_mono step.le hw) (diff_mem_rels step.mem v)
  exact ⟨w, by rwa [sub_right_comm, sub_add_cancel] at h⟩

end TopologyByExample.Copies
