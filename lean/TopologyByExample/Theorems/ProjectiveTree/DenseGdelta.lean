/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.SplitCube
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Disjoint dense Gδ sets from the early bits

A dense set of restricted codes from one level has dense
inverse image. Since the restricted code has countable range,
any such inverse image is a Gδ set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

namespace Data

variable {Y : Type} (D : Data Y) [TopologicalSpace Y]

/-- A dense set of codes taken from the nodes at a fixed level
pulls back to a dense subset of the entire space. -/
theorem dense_preimage {a : OmegaOne} {A : Set (Iio a → Bool)}
    (ha : A ⊆ D.layer a) (hd : Dense A) : Dense (D.low a ⁻¹' A) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x,hx⟩
  obtain ⟨F,V,-,hm,hs⟩ := D.rectangle ho hx
  let g (i : OmegaOne) (b : Iio a → Bool) := if h : i < a then b ⟨i,h⟩ else D.code x i
  have hg (i) : Continuous (g i) := by
    by_cases h : i < a
    · simpa only [g,h,dite_true] using
        (continuous_apply (⟨i,h⟩ : Iio a) : Continuous fun b : Iio a → Bool ↦ b ⟨i,h⟩)
    simpa only [g,h,dite_false] using
      (continuous_const : Continuous fun _ : Iio a → Bool ↦ D.code x i)
  let W := ⋂ i ∈ F, g i ⁻¹' {D.code x i}
  have hw : IsOpen W := isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (hg i)
  have hn : D.low a x ∈ W := by
    refine mem_iInter₂.mpr fun i _ ↦ ?_
    change g i (D.low a x) = D.code x i
    unfold g
    split <;> rfl
  obtain ⟨b,hb,hb'⟩ := hd.exists_mem_open hw ⟨_,hn⟩
  obtain ⟨s,hsa,rfl⟩ := ha hb
  change D.tree.height s = a at hsa
  have hf (i) (hi : i ∈ F) (ht : i < D.tree.height s) : D.bit s i = D.code x i := by
    have h : g i (D.low a s) = D.code x i := mem_iInter₂.mp hb' i hi
    rw [show g i (D.low a s) = D.bit s i from by
      simp [g,ht.trans_eq hsa,low,code]] at h
    exact h
  obtain ⟨u,hsu,hu⟩ := D.force_bits F (D.code x) s hf
  obtain ⟨z,hz,he⟩ := D.presentation.full u (D.colour x)
  have he' : D.colour z = D.colour x := he
  have hk : D.low a z = D.low a s := funext fun i ↦
    D.bit_prefix (D.tree.prefix_trans hsu hz) (hsa.symm ▸ i.property)
  exact ⟨z,hs z (hu z hz) (he'.symm ▸ hm),show D.low a z ∈ A from hk.symm ▸ hb⟩

/-- There is a sequence of pairwise disjoint dense Gδ sets. -/
theorem dense_gdelta :
    ∃ A : ℕ → Set D.Space, (∀ n, Dense (A n) ∧ IsGδ (A n)) ∧
      Pairwise (fun i j ↦ Disjoint (A i) (A j)) := by
  let f := Infinite.natEmbedding OmegaOne
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  let a := Order.succ b
  let e : ℕ → Iio a := fun n ↦ ⟨_,(hb (mem_range_self n)).trans_lt (Order.lt_succ _)⟩
  have : Infinite (Iio a) := Infinite.of_injective e
    (fun _ _ h ↦ f.injective (congrArg Subtype.val h))
  have := (OmegaOne.countable_Iio a).to_subtype
  obtain ⟨L,hl,hd⟩ := split_dense cube_no_singleton (D.layer_dense a)
  exact ⟨fun n ↦ D.low a ⁻¹' L n,fun n ↦
    ⟨D.dense_preimage (hl n).2 (hl n).1,D.low_gdelta a _⟩,
    fun _ _ h ↦ (hd h).preimage _⟩

/-- Even two dense Gδ sets need not meet. -/
theorem not_weakly_volterra : ¬ WeaklyVolterraSpace D.Space := by
  intro h
  obtain ⟨A,ha,hd⟩ := D.dense_gdelta
  obtain ⟨x,hx,hy⟩ := h _ _ (ha 0).1 (ha 0).2 (ha 1).1 (ha 1).2
  exact disjoint_left.mp (hd zero_ne_one) hx hy

end Data

end TopologyByExample.ProjectiveTree
