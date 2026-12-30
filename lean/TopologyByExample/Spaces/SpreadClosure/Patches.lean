/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.Tags
public import TopologyByExample.Spaces.SpreadClosure.Projection
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Continuum many disjoint dense Gδ sets

At each natural-number coordinate, the label may excuse a
disagreement with a prescribed binary sequence. Finitely many
exceptions suffice for density. Repeating every bit infinitely
often guarantees disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Tagged

/-- Test a binary sequence modulo the finitely many natural numbers in a label. -/
def patch (u : ℕ → Bool) : Set Tagged :=
  ⋂ n : ℕ, {z | (n : ℝ) ∈ fixedMark ((tag fixedMark).symm z) ∨
    code ((tag fixedMark).symm z) n = u n}

/-- Each test is a countable intersection of open sets. -/
theorem patch_gdelta (u : ℕ → Bool) : IsGδ (patch u) := by
  refine IsGδ.iInter fun n ↦ IsOpen.isGδ ?_
  have ho : IsOpen {z : Tagged | (n : ℝ) ∈ fixedMark ((tag fixedMark).symm z)} := by
    convert slice_open (ℓ := fixedMark) isOpen_univ {(n : ℝ)} using 1
    ext z
    simp [slice]
  exact ho.union ((isOpen_discrete {u n}).preimage
    ((continuous_apply n).comp (continuous_code.comp continuous_forget)))

/-- Every nonempty open set sees every test. -/
theorem patch_dense (u : ℕ → Bool) : Dense (patch u) := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨W,hw,hwn,p,hp⟩ := exists_slice hu hn
  obtain ⟨V,hv,⟨w,hv'⟩,hs⟩ := code_refine hw hwn
  let a (m n : ℕ) := if n < m then w n else u n
  have ht : Tendsto a atTop (𝓝 w) := by
    refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_
    exact (eventually_gt_atTop n).mono fun _ h ↦ (ite_eq_left h).symm
  obtain ⟨m,hm⟩ := (ht.eventually (hv.mem_nhds hv')).exists
  obtain ⟨x,hx,he⟩ := code_full (a m) (p ∪ (Finset.range m).image (Nat.cast : ℕ → ℝ))
  have hle : p ≤ fixedMark x := by
    rw [hx]
    exact Finset.subset_union_left
  refine ⟨tag fixedMark x,hp ⟨hs (show code x ∈ V from he.symm ▸ hm),hle⟩,
    mem_iInter.mpr fun n ↦ ?_⟩
  · change (n : ℝ) ∈ fixedMark x ∨ code x n = u n
    rw [hx,he]
    by_cases h : n < m
    · exact Or.inl (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr h)))
    exact Or.inr (ite_eq_right h)

/-- A continuum-sized pairwise disjoint family of dense Gδ subsets. -/
theorem disjoint_dense_gdelta :
    ∃ G : (ℕ → Bool) → Set Tagged, (∀ u, Dense (G u) ∧ IsGδ (G u)) ∧
      Pairwise (fun u v ↦ Disjoint (G u) (G v)) := by
  let r (u : ℕ → Bool) (n : ℕ) := u (Nat.unpair n).1
  refine ⟨fun u ↦ patch (r u),fun _ ↦ ⟨patch_dense _,patch_gdelta _⟩,
    fun u v hn ↦ disjoint_left.mpr fun z hu hv ↦ hn ?_⟩
  funext i
  let f (k : ℕ) : ℝ := Nat.pair i k
  have hf : Injective f := by
    intro k m he
    have he' : Nat.pair i k = Nat.pair i m := Nat.cast_injective (R := ℝ) he
    simpa only [Nat.unpair_pair] using congrArg (fun a ↦ (Nat.unpair a).2) he'
  obtain ⟨_,⟨k,rfl⟩,h⟩ := (infinite_range_of_injective hf).exists_notMem_finite
    (fixedMark ((tag fixedMark).symm z)).finite_toSet
  have e := ((mem_iInter.mp hu (Nat.pair i k)).resolve_left h).symm.trans
    ((mem_iInter.mp hv (Nat.pair i k)).resolve_left h)
  simpa only [r,Nat.unpair_pair] using e

/-- Even weak Volterra fails. -/
theorem not_weaklyVolterra : ¬ WeaklyVolterraSpace Tagged := by
  obtain ⟨G,ho,hd⟩ := disjoint_dense_gdelta
  let a := fun _ : ℕ ↦ false
  let b := fun _ : ℕ ↦ true
  intro h
  obtain ⟨z,hz,hy⟩ := h _ _ (ho a).1 (ho a).2 (ho b).1 (ho b).2
  exact disjoint_left.mp (hd (show a ≠ b from fun e ↦ Bool.false_ne_true (congrFun e 0))) hz hy

end Tagged

end TopologyByExample.SpreadClosure
