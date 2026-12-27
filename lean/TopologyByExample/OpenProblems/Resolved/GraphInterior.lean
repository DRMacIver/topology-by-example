/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Separation.Connected
import Mathlib.Tactic

/-!
# Connected subsets of finite graphs

A connected subset with more than one point of a finite union of arcs, any two of which meet at
end points only, has nonempty interior.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.GraphInterior

variable {G : Type*} [TopologicalSpace G] [T2Space G] {k : ℕ} {e : Fin k → I → G}

/-- The interior of an edge is open. -/
public theorem isOpen_edge (he : ∀ i, IsEmbedding (e i)) (hcov : ⋃ i, range (e i) = univ)
    (hd : ∀ i j, i ≠ j → ∀ s t : I, e i s = e j t → (s = 0 ∨ s = 1) ∧ (t = 0 ∨ t = 1))
    (i : Fin k) {O : Set I} (hO : IsOpen O) (hO' : O ⊆ Ioo 0 1) : IsOpen (e i '' O) := by
  have h1 : (e i '' O)ᶜ = (⋃ j : {j // j ≠ i}, range (e j)) ∪ e i '' Oᶜ := by
    ext x
    constructor
    · intro hx
      obtain ⟨j, t, rfl⟩ := mem_iUnion.1 (hcov ▸ mem_univ x)
      by_cases hj : j = i
      · subst hj
        exact Or.inr ⟨t, fun ht ↦ hx ⟨t, ht, rfl⟩, rfl⟩
      · exact Or.inl (mem_iUnion.2 ⟨⟨j, hj⟩, t, rfl⟩)
    · rintro (hx | ⟨t, ht, rfl⟩) ⟨s, hs, hsx⟩
      · obtain ⟨⟨j, hj⟩, t, rfl⟩ := mem_iUnion.1 hx
        rcases (hd i j (Ne.symm hj) s t hsx).1 with rfl | rfl
        · exact (hO' hs).1.ne rfl
        · exact (hO' hs).2.ne rfl
      · exact ht ((he i).injective hsx ▸ hs)
  rw [← isClosed_compl_iff, h1]
  exact (isClosed_iUnion_of_finite fun j : {j // j ≠ i} ↦
    (isCompact_range (he j).continuous).isClosed).union
    (hO.isClosed_compl.isCompact.image (he i).continuous).isClosed

/-- A connected set with more than one point in a finite graph has nonempty interior. -/
public theorem nonempty_interior (he : ∀ i, IsEmbedding (e i)) (hcov : ⋃ i, range (e i) = univ)
    (hd : ∀ i j, i ≠ j → ∀ s t : I, e i s = e j t → (s = 0 ∨ s = 1) ∧ (t = 0 ∨ t = 1))
    {A : Set G} (hA : IsPreconnected A) (hA' : A.Nontrivial) : (interior A).Nonempty := by
  have hinf : A.Infinite := hA.infinite_of_nontrivial hA'
  have hV : ((range fun i ↦ e i 0) ∪ range fun i ↦ e i 1).Finite :=
    (finite_range _).union (finite_range _)
  obtain ⟨a, haA, haV⟩ := (hinf.sdiff hV).nonempty
  obtain ⟨i, t, rfl⟩ := mem_iUnion.1 (hcov ▸ mem_univ a)
  have ht0 : 0 < t := lt_of_le_of_ne t.property.1 fun h ↦
    haV (Or.inl ⟨i, congrArg (e i) h⟩)
  have ht1 : t < 1 := lt_of_le_of_ne t.property.2 fun h ↦
    haV (Or.inr ⟨i, congrArg (e i) h.symm⟩)
  by_contra hint
  have key (a b : I) (hab : a < b) : ∃ c ∈ Ioo a b, e i c ∉ A := by
    by_contra! h
    obtain ⟨c, hc⟩ := exists_between hab
    exact hint ⟨e i c, mem_interior.2 ⟨e i '' Ioo a b, image_subset_iff.2 h,
      isOpen_edge he hcov hd i isOpen_Ioo
        (Ioo_subset_Ioo a.property.1 b.property.2), c, hc, rfl⟩⟩
  obtain ⟨a, ⟨ha0, hat⟩, haA'⟩ := key 0 t ht0
  obtain ⟨b, ⟨htb, hb1⟩, hbA⟩ := key t 1 ht1
  have hopen : IsOpen (e i '' Ioo a b) := isOpen_edge he hcov hd i isOpen_Ioo
    (Ioo_subset_Ioo ha0.le hb1.le)
  have hclosed : IsClosed (e i '' Icc a b) :=
    (isCompact_Icc.image (he i).continuous).isClosed
  have hAsub : A ⊆ e i '' Ioo a b := by
    by_contra hnot
    obtain ⟨y, hyA, hy⟩ := not_subset.1 hnot
    have h2 : ∀ z ∈ A, z ∈ e i '' Icc a b → z ∈ e i '' Ioo a b := by
      rintro _ hz ⟨c, hc, rfl⟩
      refine ⟨c, ⟨lt_of_le_of_ne hc.1 ?_, lt_of_le_of_ne hc.2 ?_⟩, rfl⟩
      · rintro rfl; exact haA' hz
      · rintro rfl; exact hbA hz
    obtain ⟨z, hz, hz1, hz2⟩ := hA _ _ hopen hclosed.isOpen_compl
      (fun z hz ↦ (em (z ∈ e i '' Icc a b)).imp (h2 z hz) id) ⟨_, haA, t, ⟨hat, htb⟩, rfl⟩
      ⟨y, hyA, fun h ↦ hy (h2 y hyA h)⟩
    exact hz2 (image_mono Ioo_subset_Icc_self hz1)
  have himg : e i '' (e i ⁻¹' A) = A := by
    rw [image_preimage_eq_inter_range, inter_eq_left]
    exact hAsub.trans (image_subset_range _ _)
  have hT : IsPreconnected (e i ⁻¹' A) := by
    rw [← (he i).isInducing.isPreconnected_image, himg]; exact hA
  obtain ⟨y, hyA, hy⟩ := hA'.exists_ne (e i t)
  obtain ⟨c, -, rfl⟩ := hAsub hyA
  have hct : c ≠ t := fun h ↦ hy (h ▸ rfl)
  rcases hct.lt_or_gt with h | h
  · obtain ⟨d, hd, hdA⟩ := key c t h
    exact hdA (hT.ordConnected.out hyA haA (Ioo_subset_Icc_self hd))
  · obtain ⟨d, hd, hdA⟩ := key t c h
    exact hdA (hT.ordConnected.out haA hyA (Ioo_subset_Icc_self hd))

end TopologyByExample.OpenProblems.Resolved.GraphInterior
