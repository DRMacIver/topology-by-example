/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Partition
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Prod

/-!
# Coloring finite subsets between countable supports

This is the maximum-rank argument from §4, Claim 4.1 of Shelah, *Colouring
and non-productivity of ℵ₂-c.c.* For an upper endpoint of cofinality κ, rank
a pair by the first index in a cofinal enumeration which reaches the lower
endpoint. The enumeration itself need not be increasing. In a suitable pair
of countable supports, only pairs ending at the second distinguished point
can have rank above the common bound on ranks within each support.

## Reference

Saharon Shelah, *Colouring and non-productivity of ℵ₂-c.c.*, Ann. Pure Appl. Logic
84 (1997), 153–174. Section numbers refer to the author's preprint Sh:572
(https://shelah.logic.at/files/198837/572.pdf).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

private theorem exists_rank :
    ∃ r : Ix M → Ix M → Ix K,
      (∀ x z y, x ≤ z → z < y → r x y ≤ r z y) ∧
      (∀ x y, y ≤ x → r x y = r y y) ∧
      ∀ j ∈ E K, ∀ ε, ∃ b < j, ∀ i, b < i → i < j → ε < r i j := by
  classical
  have aux (j : Ix M) (hj : j ∈ E K) :
      ∃ f : Ix K → Ix M, (∀ t, f t < j) ∧ ∀ i < j, ∃ t, i ≤ f t := by
    obtain ⟨s, hs, he⟩ := exists_cof_eq (Iio j)
    obtain ⟨e⟩ := Cardinal.eq.mp ((mk_ix K).trans
      (he.trans (show cof (Iio j) = K from hj)).symm)
    refine ⟨fun t ↦ (e t).val.val, fun t ↦ (e t).val.property, fun i hi ↦ ?_⟩
    obtain ⟨y, hy, hy'⟩ := hs ⟨i, hi⟩
    refine ⟨e.symm ⟨y, hy⟩, ?_⟩
    dsimp only
    rw [e.apply_symm_apply]
    exact hy'
  choose! f hf hcof using aux
  let A (x y : Ix M) := {t | x ≤ f y t}
  let r (x y : Ix M) := if h : y ∈ E K ∧ x < y then
    wellFounded_lt.min (A x y) (hcof y h.1 x h.2) else Classical.arbitrary (Ix K)
  have eq (x y) (hy : y ∈ E K) (hx : x < y) :
      r x y = wellFounded_lt.min (A x y) (hcof y hy x hx) := dite_eq_left ⟨hy, hx⟩
  refine ⟨r, ?_, ?_, ?_⟩
  · intro x z y hx hz
    by_cases hy : y ∈ E K
    · rw [eq _ _ hy (hx.trans_lt hz)]
      apply WellFoundedLT.min_le
      change x ≤ f y (r z y)
      rw [eq _ _ hy hz]
      exact hx.trans (wellFounded_lt.min_mem (A z y) _)
    simp [r, hy]
  · intro x y h
    simp [r, h.not_gt]
  intro j hj ε
  obtain ⟨t, ht⟩ := exists_gt ε
  obtain ⟨b, hb, hb'⟩ := bound_E hj
    (mk_image_le.trans_lt (mk_Iio_ix_lt t) : #↥(f j '' Iio t) < K)
    (by rintro _ ⟨i, -, rfl⟩; exact hf j hj i)
  refine ⟨b, hb, fun i hi hij ↦ ?_⟩
  by_contra! h
  have hx : i ≤ f j (r i j) := by
    rw [eq _ _ hj hij]
    exact wellFounded_lt.min_mem (A i j) _
  exact hi.not_ge (hx.trans (hb' _ ⟨_, h.trans_lt ht, rfl⟩).le)

private theorem exists_winner (r : Ix M → Ix M → Ix K) :
    ∃ p : Finset (Ix M) → Ix M × Ix M, ∀ t, t.Nonempty →
      (p t).1 ∈ t ∧ (p t).2 ∈ t ∧ ∀ x ∈ t, ∀ y ∈ t, r x y ≤ r (p t).1 (p t).2 := by
  classical
  have aux (t : Finset (Ix M)) : ∃ q : Ix M × Ix M, t.Nonempty →
      q.1 ∈ t ∧ q.2 ∈ t ∧ ∀ x ∈ t, ∀ y ∈ t, r x y ≤ r q.1 q.2 := by
    by_cases ht : t.Nonempty
    · obtain ⟨p, hp, hmax⟩ := Finset.exists_max_image (t ×ˢ t) (Function.uncurry r) (ht.product ht)
      exact ⟨p, fun _ ↦ ⟨(Finset.mem_product.mp hp).1, (Finset.mem_product.mp hp).2,
        fun x hx y hy ↦ hmax (x, y) (Finset.mem_product.mpr ⟨hx, hy⟩)⟩⟩
    exact ⟨Classical.arbitrary _, fun h ↦ (ht h).elim⟩
  choose p hp using aux
  exact ⟨p, hp⟩

/-- A common color for every finite subset of the union of two supports
containing both of their distinguished elements. -/
public theorem exists_finite_color :
    ∃ c : Finset (Ix M) → Ix M, ∀ F : Ix M → Set (Ix M),
      (∀ i, (F i).Countable) → (∀ i, i ∈ F i) → ∀ γ,
      ∃ i j, i < j ∧ ∀ t : Finset (Ix M), (t : Set (Ix M)) ⊆ F i ∪ F j →
        i ∈ t → j ∈ t → c t = γ := by
  classical
  obtain ⟨r, mono, rev, unb⟩ := exists_rank
  obtain ⟨p, hp⟩ := exists_winner r
  obtain ⟨h, hs⟩ := stationary_labels (κ := K) (mk_ix M).le
  refine ⟨fun t ↦ h (p t).2, ?_⟩
  intro F hf hi γ
  obtain ⟨S, hS, hs', R, -, hr⟩ :=
    stationary_root countable_power_K F hf (hs γ) inter_subset_left
  have aux (i : Ix M) : ∃ ε, ∀ x ∈ F i, ∀ y ∈ F i, r x y < ε := by
    obtain ⟨ε, he⟩ := gt_countable (((hf i).prod (hf i)).image (Function.uncurry r))
    exact ⟨ε, fun x hx y hy ↦ he _ ⟨(x, y), ⟨hx, hy⟩, rfl⟩⟩
  choose e he using aux
  obtain ⟨ε, ht⟩ := stationary_fiber hs' ((mk_ix K).trans_lt (lt_succ _)) e
  obtain ⟨j, hj, hsep, hlim⟩ := closed_member ht F hf
  obtain ⟨b, hb, hb'⟩ := unb j (hS hj.1).1 ε
  obtain ⟨i, hi', hbi, hij⟩ := hlim b hb
  have int (x) (hx : x ∈ F j) (hxj : x < j) : x ∈ F i := by
    have h : x ∈ F j ∩ Iio j := ⟨hx, hxj⟩
    rw [hr _ hj.1, ← hr _ hi'.1] at h
    exact h.1
  have rank (x y) (hx : x ∈ F i ∪ F j) (hy : y ∈ F i ∪ F j) (hlt : ε < r x y) :
      y = j := by
    have he' (x) (hx : x ∈ F i) (y) (hy : y ∈ F i) : r x y < ε :=
      (he _ x hx y hy).trans_eq (show e i = ε from hi'.2)
    have he'' (x) (hx : x ∈ F j) (y) (hy : y ∈ F j) : r x y < ε :=
      (he _ x hx y hy).trans_eq (show e j = ε from hj.2)
    have hxy : x < y := by
      by_contra! hle
      rw [rev _ _ hle] at hlt
      exact hlt.asymm (hy.elim (fun h ↦ he' _ h _ h) fun h ↦ he'' _ h _ h)
    rcases lt_trichotomy y j with hyj | hyj | hjy
    · exact (hlt.asymm (he' _ (hx.elim id fun h ↦ int _ h (hxy.trans hyj)) _
        (hy.elim id fun h ↦ int _ h hyj))).elim
    · exact hyj
    have hy' := hy.resolve_left fun h ↦ hjy.asymm (hsep i hij y h)
    rcases hx with hx | hx
    · exact (hlt.not_ge ((mono x j y (hsep i hij _ hx).le hjy).trans
        (he'' _ (hi j) _ hy').le)).elim
    · exact (hlt.asymm (he'' _ hx _ hy')).elim
  refine ⟨i, j, hij, fun t hsub hit hjt ↦ ?_⟩
  obtain ⟨hx, hy, hmax⟩ := hp t ⟨i, hit⟩
  have hwin := rank _ _ (hsub hx) (hsub hy) ((hb' _ hbi hij).trans_le (hmax i hit j hjt))
  exact (congrArg h hwin).trans (show h j = γ from (hS hj.1).2)

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
