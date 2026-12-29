/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart02

/-!
# Signed chain counts across an ordered union

For two sets in a poset with every point of the first strictly below
every point of the second, a chain splits uniquely at the crossing.
Its sign is the product of the two signs. This applies to the strict
lower and upper intervals at any point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.FiniteT0

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q]

/-- Grouping nonempty chains of a finite poset by their greatest elements. -/
theorem one_sub_chainSum_eq_sum_lower [DecidableRel (α := P) (· < ·)] (s : Finset P) :
    1 - chainSum (· ≤ ·) s = ∑ b ∈ s, chainSum (· ≤ ·) (s.filter (· < b)) := by
  have h := one_sub_chainSum_eq_sum (α := Pᵒᵈ) s
  have hsw (t : Finset P) : chainSum (fun x y : P ↦ y ≤ x) t = chainSum (· ≤ ·) t :=
    chainSum_swap (· ≤ ·) t
  change 1 - chainSum (fun x y : P ↦ y ≤ x) s =
    ∑ b ∈ s, chainSum (fun x y : P ↦ y ≤ x) (s.filter (· < b)) at h
  simpa only [hsw] using h

/-- Signed chain count is invariant under an order isomorphism. -/
theorem chainSum_orderIso [Fintype P] [Fintype Q] (e : P ≃o Q) :
    chainSum (· ≤ ·) (univ : Finset P) = chainSum (· ≤ ·) (univ : Finset Q) := by
  have hm : univ.map e.toEquiv.toEmbedding = univ := by
    ext y
    exact iff_of_true (mem_map.mpr ⟨e.symm y, mem_univ _, e.apply_symm_apply y⟩) (mem_univ _)
  rw [← hm, chainSum_map]
  exact chainSum_congr (fun _ _ ↦ e.le_iff_le.symm) _

/-- Signed chain counts multiply under an ordered union. -/
theorem chainSum_union_of_lt [DecidableEq P] (s t : Finset P)
    (h : ∀ a ∈ s, ∀ b ∈ t, a < b) :
    chainSum (· ≤ ·) (s ∪ t) = chainSum (· ≤ ·) s * chainSum (· ≤ ·) t := by
  classical
  induction t using Finset.strongInduction with
  | H t ih =>
  rcases t.eq_empty_or_nonempty with rfl | ht
  · rw [union_empty, chainSum_empty, mul_one]
  obtain ⟨b, hb, hmax⟩ := t.exists_maximal ht
  have hm (x : P) (hx : x ∈ t) (hbx : b ≤ x) : x = b := le_antisymm (hmax hx hbx) hbx
  have hmu (x : P) (hx : x ∈ s ∪ t) (hbx : b ≤ x) : x = b := by
    rcases mem_union.mp hx with hxs | hxt
    · exact False.elim ((h x hxs b hb).not_ge hbx)
    · exact hm x hxt hbx
  have he : (s ∪ t).erase b = s ∪ t.erase b := by
    ext x
    have hne (hx : x ∈ s) := (h x hx b hb).ne
    simp only [mem_erase, mem_union]
    exact ⟨fun ⟨hn, hx⟩ ↦ hx.imp_right fun hx' ↦ ⟨hn, hx'⟩,
      fun hx ↦ hx.elim (fun hxs ↦ ⟨hne hxs, .inl hxs⟩) (fun hxt ↦ ⟨hxt.1, .inr hxt.2⟩)⟩
  have hf : s.filter (· ≤ b) = s := filter_true_of_mem fun x hx ↦ (h x hx b hb).le
  have ht' := erase_ssubset hb
  have hu (u : Finset P) (hu : u ⊆ t.erase b) :=
    ih u (Finset.ssubset_of_subset_of_ssubset hu ht') fun a ha x hx ↦
      h a ha x (mem_of_mem_erase (hu hx))
  rw [chainSum_eq_erase _ (mem_union_right s hb) hmu, he, filter_union, hf, hu _ Subset.rfl,
    hu _ (filter_subset _ _), chainSum_eq_erase _ hb hm, mul_sub]

/-- The chains in the strict comparability set at a point decompose into
a chain strictly below the point and a chain strictly above it. -/
theorem chainSum_Iio_union_Ioi [Finite P] (p : P)
    [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set P)] [Fintype ↥(Set.Iio p)] [Fintype ↥(Set.Ioi p)] :
    chainSum (· ≤ ·) (univ : Finset ↥(Set.Iio p ∪ Set.Ioi p : Set P)) =
      chainSum (· ≤ ·) (univ : Finset ↥(Set.Iio p)) *
        chainSum (· ≤ ·) (univ : Finset ↥(Set.Ioi p)) := by
  classical
  let := Fintype.ofFinite P
  have hs (s : Set P) [Fintype s] [DecidablePred (· ∈ s)] :
      chainSum (· ≤ ·) (univ : Finset s) =
        chainSum (· ≤ ·) (univ.filter (· ∈ s)) :=
    chainSum_univ_subtype (· ≤ ·) (· ∈ s)
  rw [hs, hs, hs]
  have he : univ.filter (· ∈ (Set.Iio p ∪ Set.Ioi p : Set P)) =
      univ.filter (· ∈ Set.Iio p) ∪ univ.filter (· ∈ Set.Ioi p) := by
    ext x
    simp
  rw [he]
  exact chainSum_union_of_lt _ _ fun _ hx _ hy ↦
    lt_trans (mem_filter.mp hx).2 (mem_filter.mp hy).2

end TopologyByExample.FiniteT0
