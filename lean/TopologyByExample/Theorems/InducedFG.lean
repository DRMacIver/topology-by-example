/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateKernelGen
public import TopologyByExample.Theorems.InducedGroup

/-!
# Finite generation and torsion in the induced group

At a fixed coset the two gates suffice. Their translates supply every
shift of each gate in every coordinate, so they generate the restricted
direct product together with the acting group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set SemidirectProduct

namespace TopologyByExample.Copies.Induced

private theorem fg_semidirect {A K : Type} [Group A] [Group K] [hk : Group.FG K]
    (φ : K →* MulAut A) (S : Set A) (hf : S.Finite)
    (gen : ∀ H : Subgroup A, (∀ k x, x ∈ S → φ k x ∈ H) → H = ⊤) :
    Group.FG (A ⋊[φ] K) := by
  obtain ⟨T, ht, hft⟩ := Group.fg_iff.mp hk
  let U : Set (A ⋊[φ] K) := inl '' S ∪ inr '' T
  refine Group.fg_iff.mpr ⟨U, ?_, (hf.image _).union (hft.image _)⟩
  let H := Subgroup.closure U
  have hr (k : K) : inr k ∈ H := by
    have h : Subgroup.closure T ≤ H.comap inr := by
      rw [Subgroup.closure_le]
      exact fun g hg ↦ Subgroup.subset_closure (Or.inr (mem_image_of_mem inr hg))
    rw [ht] at h
    exact h (Subgroup.mem_top k)
  have hl : H.comap inl = ⊤ := by
    apply gen
    intro k x hx
    change inl (φ k x) ∈ H
    rw [inl_aut]
    have hm : inl x ∈ H := Subgroup.subset_closure (Or.inl (mem_image_of_mem inl hx))
    exact H.mul_mem (H.mul_mem (hr k) hm) (hr k⁻¹)
  apply eq_top_iff.mpr
  intro w _
  have hm : w.left ∈ H.comap inl := by rw [hl]; trivial
  exact inl_left_mul_inr_right w ▸ H.mul_mem hm (hr w.right)

/-- A subgroup containing every factor is the whole restricted direct product. -/
theorem eq_top_of_single {I : Type} (H : Subgroup (B I))
    (h : ∀ i x, single i x ∈ H) : H = ⊤ := by
  have step (F : Set I) (hf : F.Finite) :
      ∀ x : B I, (∀ j ∉ F, x.val j = 1) → x ∈ H := by
    induction F, hf using Set.Finite.induction_on with
    | empty =>
      intro x hx
      have he : x = 1 := Subtype.ext (funext fun i ↦ hx i (notMem_empty i))
      exact he.symm ▸ H.one_mem
    | @insert i F _ _ ih =>
      intro x hx
      let y := (single i (x.val i))⁻¹ * x
      have hy : y ∈ H := by
        apply ih
        intro j hj
        change ((single i (x.val i)).val j)⁻¹ * x.val j = 1
        by_cases he : j = i
        · rw [he, single_self, inv_mul_cancel]
        · rw [single_ne he, hx j (by simp [he, hj]), inv_one, one_mul]
      simpa only [y, mul_inv_cancel_left] using H.mul_mem (h i (x.val i)) hy
  exact eq_top_iff.mpr fun x _ ↦ step _ x.property x (fun _ hj ↦ not_not.mp hj)

open Gates

private theorem fg_of_moves {K I : Type} [Group K] [Group.FG K] (φ : K →* MulAut (B I))
    (i : I) (hm : ∀ j n, ∃ k : K, ∀ x : N, φ k (single i x) = single j (twist n x)) :
    Group.FG (B I ⋊[φ] K) := by
  let S := ({single i gateA, single i gateB} : Set (B I))
  apply fg_semidirect φ S (by simp [S])
  intro H hH
  apply eq_top_of_single
  intro j x
  have shifted (y : N) (hy : single i y ∈ S) (n : ℤ) : twist n y ∈ H.comap (single j) := by
    obtain ⟨k, hk⟩ := hm j n
    change single j (twist n y) ∈ H
    rw [← hk]
    exact hH k _ hy
  change x ∈ H.comap (single j)
  rw [kernel_gen _ (shifted gateA (by simp [S])) (shifted gateB (by simp [S]))]
  exact Subgroup.mem_top _

private theorem torsion_of_index {K I : Type} [Group K] (φ : K →* MulAut (B I)) (i : I) :
    ∃ w : B I ⋊[φ] K, w ≠ 1 ∧ w * w = 1 := by
  let f : N →* B I ⋊[φ] K := inl.comp (single i)
  have hinj : Function.Injective f := inl_injective.comp (single_injective i)
  exact ⟨f gateA, fun h ↦ gateA_ne (hinj (h.trans (map_one f).symm)),
    by rw [← map_mul, gateA_sq, map_one]⟩

variable {K : Type} [Group K] (t : K) (ht : ∀ n : ℤ, t ^ n = 1 → n = 0)

/-- A finite generating set of the acting group and two gates at a single
coset generate the induced group. -/
theorem fg [Group.FG K] : Group.FG (W t ht) := by
  let i : Index t := QuotientGroup.mk (1 : K)
  exact fg_of_moves (action t ht) i (move_single t ht i)

/-- The first gate at the identity coset gives an involution. -/
theorem torsion : ∃ w : W t ht, w ≠ 1 ∧ w * w = 1 :=
  torsion_of_index (action t ht) (QuotientGroup.mk (1 : K))

end TopologyByExample.Copies.Induced
