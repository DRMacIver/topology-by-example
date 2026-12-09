/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0626.Lattice
public import Mathlib.Order.Lattice.Nat

/-!
# The cuts other than the top form a Scott closed set

The key point is that a directed family of cuts, none of them the top, has an upper bound
`principal y` with `y ∈ Pt` (this is the content of Lemma 4.4 of Miao, Xi, Li and Zhao). Let `U`
be the union of the left sets of the family. Either some left set contains a top `top r`, and
then every member lies below `principal (top r)`; or `U` contains chain nodes of some row `q` with
unbounded indices, or tree nodes of some row `q` with unbounded lengths, and then `U` lies below
`top q`; or `U` is finite (it meets at most four rows, and finitely many nodes of each), and then
`U` lies in a single member of the family.

## Main results

* `exists_upper_bound`: the upper bound described above.
* `isClosed_A`: the set `A` of cuts other than the top is Scott closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

open Row Pt

/-! ### Bounds attached to points -/

/-- The last letter of the word of a gadget row. -/
def rowA : Row → ℕ
  | base => 0
  | gad _ _ a _ => a

/-- The length of the word of a gadget row, minus one. -/
def rowLen : Row → ℕ
  | base => 0
  | gad _ _ _ l => l.length

/-- A bound used when chain nodes of a row have unbounded indices. -/
def bndC : Pt → ℕ
  | top r => rowA r
  | cnode r _ => rowA r
  | tnode r a _ => rowA r + a

/-- A bound used when tree nodes of a row have unbounded lengths. -/
def bndT (z : Pt) : ℕ := rowLen z.rowOf + 1

/-- The rows other than `r` meeting the principal ideal of `top r`. -/
def infRows : Row → Finset Row
  | base => ∅
  | gad n m _ l => {n, par n m l}

lemma card_infRows_le (r : Row) : (infRows r).card ≤ 2 := by
  cases r with
  | base => simp [infRows]
  | gad n m a l => exact (Finset.card_insert_le _ _).trans (by simp)

lemma rowOf_mem_infRows {z : Pt} {r : Row} (h : InF z r) : z.rowOf ∈ infRows r := by
  cases r with
  | base => cases z <;> exact h.elim
  | gad n m a l =>
    cases z with
    | top _ => exact h.elim
    | cnode q j => obtain ⟨rfl, -⟩ := h; simp [infRows, rowOf]
    | tnode q b l' => obtain ⟨rfl, -⟩ := h; simp [infRows, rowOf]

lemma rowOf_eq_of_le_node {z y : Pt} (hy : ∀ r, y ≠ top r) (h : z ≤ y) : z.rowOf = y.rowOf := by
  cases y with
  | top r => exact absurd rfl (hy r)
  | cnode r k =>
    cases z with
    | top _ => exact absurd (top_le_iff.1 h) (by simp)
    | cnode q j => exact h.1
    | tnode _ _ _ => exact h.elim
  | tnode r a l =>
    cases z with
    | top _ => exact absurd (top_le_iff.1 h) (by simp)
    | cnode _ _ => exact h.elim
    | tnode q b l' => exact h.1

/-- If a top above a chain node of row `q` with a large index lies above `z`, then `z` lies below
`top q`. -/
lemma le_top_of_cnode {q : Row} {k : ℕ} {z w : Pt} (hcw : cnode q k ≤ w) (hzw : z ≤ w)
    (hk : bndC z < k) : z ≤ top q := by
  cases w with
  | top r =>
    rcases hcw with rfl | hcw
    · exact hzw
    cases r with
    | base => exact hcw.elim
    | gad n m a l =>
      obtain ⟨rfl, hka⟩ := hcw
      cases z with
      | top r' =>
        rw [top_le_top] at hzw
        subst hzw
        simp only [bndC, rowA] at hk
        omega
      | cnode q' j =>
        rcases hzw with rfl | ⟨rfl, -⟩
        · simp only [bndC, rowA] at hk
          omega
        · exact Or.inl rfl
      | tnode q' b l' =>
        rcases hzw with rfl | ⟨rfl, hs⟩
        · simp only [bndC, rowA] at hk
          omega
        rcases List.suffix_cons_iff.1 hs with he | hs
        · simp only [List.cons.injEq] at he
          simp only [bndC] at hk
          omega
        cases l with
        | nil => exact absurd (List.suffix_nil.1 hs) (by simp)
        | cons c l'' => exact Or.inr ⟨rfl, hs⟩
  | cnode q' k' =>
    obtain ⟨rfl, -⟩ := hcw
    cases z with
    | top _ => exact absurd (top_le_iff.1 hzw) (by simp)
    | cnode q'' j => obtain ⟨rfl, -⟩ := hzw; exact Or.inl rfl
    | tnode _ _ _ => exact hzw.elim
  | tnode _ _ _ => exact hcw.elim

/-- If a top above a long tree node of row `q` lies above `z`, then `z` lies below `top q`. -/
lemma le_top_of_tnode {q : Row} {a : ℕ} {l : List ℕ} {z w : Pt} (htw : tnode q a l ≤ w)
    (hzw : z ≤ w) (hl : bndT z < l.length) : z ≤ top q := by
  cases w with
  | top r =>
    rcases htw with rfl | htw
    · exact hzw
    cases r with
    | base => exact htw.elim
    | gad n m a' l₀ =>
      obtain ⟨rfl, hs⟩ := htw
      have hlen := hs.length_le
      simp only [List.length_cons] at hlen
      cases z with
      | top r' =>
        rw [top_le_top] at hzw
        subst hzw
        simp only [bndT, rowOf, rowLen] at hl
        omega
      | cnode q' j =>
        rcases hzw with rfl | ⟨rfl, -⟩
        · simp only [bndT, rowOf, rowLen] at hl
          omega
        cases l₀ with
        | nil => simp only [List.length_nil] at hlen; omega
        | cons c l₁ =>
          simp only [bndT, rowOf, par_cons, rowLen, List.length_cons] at hl hlen
          omega
      | tnode q' b l' =>
        rcases hzw with rfl | ⟨rfl, -⟩
        · simp only [bndT, rowOf, rowLen] at hl
          omega
        · exact Or.inl rfl
  | cnode _ _ => exact htw.elim
  | tnode q' a' l' =>
    obtain ⟨rfl, -⟩ := htw
    cases z with
    | top _ => exact absurd (top_le_iff.1 hzw) (by simp)
    | cnode _ _ => exact hzw.elim
    | tnode q'' b l'' => obtain ⟨rfl, -⟩ := hzw; exact Or.inl rfl

/-- A set of lists, pairwise comparable for the suffix order and of bounded length, is finite. -/
lemma finite_of_suffix_chain {S : Set (List ℕ)} {B : ℕ} (hB : ∀ s ∈ S, s.length ≤ B)
    (hc : ∀ s ∈ S, ∀ t ∈ S, s <:+ t ∨ t <:+ s) : S.Finite := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact finite_empty
  have hbdd : BddAbove (List.length '' S) := ⟨B, by rintro _ ⟨s, hs, rfl⟩; exact hB s hs⟩
  obtain ⟨s₀, hs₀, hlen⟩ := Nat.sSup_mem (hne.image _) hbdd
  refine (List.finite_toSet s₀.tails).subset fun t ht ↦ ?_
  change t ∈ s₀.tails
  rw [List.mem_tails]
  rcases hc t ht s₀ hs₀ with h | h
  · exact h
  · have : t.length ≤ s₀.length := hlen ▸ le_csSup hbdd ⟨t, ht, rfl⟩
    rw [h.eq_of_length (le_antisymm h.length_le this)]

/-! ### Directed families of cuts -/

section Directed

variable {d : Set (DedekindCut Pt)} (hne : d.Nonempty) (hdir : DirectedOn (· ≤ ·) d)

include hne hdir in
lemma exists_mem_forall_mem_left (S : Finset Pt) (hS : ∀ z ∈ S, ∃ X ∈ d, z ∈ X.left) :
    ∃ Z ∈ d, ∀ z ∈ S, z ∈ Z.left := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    obtain ⟨X, hX⟩ := hne
    exact ⟨X, hX, by simp⟩
  | insert z S _ ih =>
    obtain ⟨Z₁, hZ₁, h₁⟩ := ih fun y hy ↦ hS y (Finset.mem_insert_of_mem hy)
    obtain ⟨X, hX, hz⟩ := hS z (Finset.mem_insert_self z S)
    obtain ⟨Z, hZ, hZ₁Z, hXZ⟩ := hdir Z₁ hZ₁ X hX
    refine ⟨Z, hZ, fun y hy ↦ ?_⟩
    rcases Finset.mem_insert.1 hy with rfl | hy
    · exact left_subset_left_iff.2 hXZ hz
    · exact left_subset_left_iff.2 hZ₁Z (h₁ y hy)

include hdir in
lemma exists_mem_two {z₁ z₂ : Pt} (h₁ : ∃ X ∈ d, z₁ ∈ X.left) (h₂ : ∃ X ∈ d, z₂ ∈ X.left) :
    ∃ Z ∈ d, z₁ ∈ Z.left ∧ z₂ ∈ Z.left := by
  obtain ⟨X₁, hX₁, hz₁⟩ := h₁
  obtain ⟨X₂, hX₂, hz₂⟩ := h₂
  obtain ⟨Z, hZ, h₁Z, h₂Z⟩ := hdir X₁ hX₁ X₂ hX₂
  exact ⟨Z, hZ, left_subset_left_iff.2 h₁Z hz₁, left_subset_left_iff.2 h₂Z hz₂⟩

end Directed

lemma exists_right_ne_top {Z : DedekindCut Pt} {r : Row} (hr : top r ∉ Z.left) :
    ∃ w ∈ Z.right, w ≠ top r := by
  by_contra! h
  exact hr (mem_left_iff.2 fun w hw ↦ (h w hw).symm ▸ le_rfl)

/-- A cut other than the top whose left set contains no top has its left set inside at most four
rows. -/
lemma exists_rows {Z : DedekindCut Pt} (hZ : Z ∈ A) (hT : ∀ r, top r ∉ Z.left) :
    ∃ R : Finset Row, R.card ≤ 4 ∧ ∀ z ∈ Z.left, z.rowOf ∈ R := by
  classical
  obtain ⟨w₁, hw₁⟩ := hZ
  by_cases h₁ : ∃ r, w₁ = top r
  · obtain ⟨r₁, rfl⟩ := h₁
    obtain ⟨w₂, hw₂, hne⟩ := exists_right_ne_top (hT r₁)
    by_cases h₂ : ∃ r, w₂ = top r
    · obtain ⟨r₂, rfl⟩ := h₂
      have hr : r₁ ≠ r₂ := fun e ↦ hne (e ▸ rfl)
      refine ⟨infRows r₁ ∪ infRows r₂, ?_, fun z hz ↦ ?_⟩
      · exact (Finset.card_union_le _ _).trans
          (by have := card_infRows_le r₁; have := card_infRows_le r₂; omega)
      · rcases InF_of_le_top_of_le_top hr (mem_left_iff.1 hz _ hw₁)
          (mem_left_iff.1 hz _ hw₂) with h | h
        · exact Finset.mem_union_left _ (rowOf_mem_infRows h)
        · exact Finset.mem_union_right _ (rowOf_mem_infRows h)
    · push Not at h₂
      exact ⟨{w₂.rowOf}, by simp, fun z hz ↦ by
        rw [Finset.mem_singleton]; exact rowOf_eq_of_le_node h₂ (mem_left_iff.1 hz _ hw₂)⟩
  · push Not at h₁
    exact ⟨{w₁.rowOf}, by simp, fun z hz ↦ by
      rw [Finset.mem_singleton]; exact rowOf_eq_of_le_node h₁ (mem_left_iff.1 hz _ hw₁)⟩

/-- **Directed families are bounded** (after Miao–Xi–Li–Zhao, Lemma 4.4): a nonempty directed
family of cuts, none of them the top, lies below the principal cut of some point. -/
theorem exists_upper_bound {d : Set (DedekindCut Pt)} (hne : d.Nonempty)
    (hdir : DirectedOn (· ≤ ·) d) (hA : d ⊆ A) : ∃ y : Pt, ∀ X ∈ d, X.left ⊆ Iic y := by
  classical
  set U : Set Pt := {z | ∃ X ∈ d, z ∈ X.left} with hU
  have hsub : ∀ X ∈ d, X.left ⊆ U := fun X hX z hz ↦ ⟨X, hX, hz⟩
  -- Case 1: some left set contains a top.
  by_cases hT : ∃ X ∈ d, ∃ r, top r ∈ X.left
  · obtain ⟨X, hX, r, hr⟩ := hT
    refine ⟨top r, fun X' hX' z hz ↦ ?_⟩
    obtain ⟨Z, hZ, hXZ, hX'Z⟩ := hdir X hX X' hX'
    obtain ⟨w, hw⟩ := hA hZ
    have hrw : top r ≤ w := mem_left_iff.1 (left_subset_left_iff.2 hXZ hr) w hw
    rw [top_le_iff] at hrw
    subst hrw
    exact mem_left_iff.1 (left_subset_left_iff.2 hX'Z hz) _ hw
  push Not at hT
  -- Case 2: unbounded chain nodes in some row.
  by_cases hC : ∃ q, ∀ N, ∃ k, N ≤ k ∧ cnode q k ∈ U
  · obtain ⟨q, hq⟩ := hC
    refine ⟨top q, fun X hX z hz ↦ ?_⟩
    obtain ⟨k, hk, hkU⟩ := hq (bndC z + 1)
    obtain ⟨Z, hZ, hzZ, hkZ⟩ := exists_mem_two hdir ⟨X, hX, hz⟩ hkU
    obtain ⟨w, hw⟩ := hA hZ
    exact le_top_of_cnode (mem_left_iff.1 hkZ w hw) (mem_left_iff.1 hzZ w hw) (by omega)
  push Not at hC
  -- Case 3: unbounded tree nodes in some row.
  by_cases hTr : ∃ q, ∀ N, ∃ a l, N ≤ l.length ∧ tnode q a l ∈ U
  · obtain ⟨q, hq⟩ := hTr
    refine ⟨top q, fun X hX z hz ↦ ?_⟩
    obtain ⟨a, l, hl, hlU⟩ := hq (bndT z + 1)
    obtain ⟨Z, hZ, hzZ, hlZ⟩ := exists_mem_two hdir ⟨X, hX, hz⟩ hlU
    obtain ⟨w, hw⟩ := hA hZ
    exact le_top_of_tnode (mem_left_iff.1 hlZ w hw) (mem_left_iff.1 hzZ w hw) (by omega)
  push Not at hTr
  -- Case 4: `U` is finite.
  have hnoTop : ∀ r, top r ∉ U := fun r ⟨X, hX, h⟩ ↦ hT X hX r h
  -- Tree nodes of a row in `U` are pairwise comparable.
  have hcomp : ∀ q a l a' l', tnode q a l ∈ U → tnode q a' l' ∈ U →
      (a :: l) <:+ (a' :: l') ∨ (a' :: l') <:+ (a :: l) := by
    intro q a l a' l' h h'
    obtain ⟨Z, hZ, hz, hz'⟩ := exists_mem_two hdir h h'
    obtain ⟨w, hw, hwne⟩ := exists_right_ne_top (hT Z hZ q)
    have e := mem_left_iff.1 hz w hw
    have e' := mem_left_iff.1 hz' w hw
    cases w with
    | top r =>
      rcases e with rfl | e
      · exact absurd rfl hwne
      rcases e' with rfl | e'
      · exact absurd rfl hwne
      cases r with
      | base => exact e.elim
      | gad n m b l₀ => exact List.suffix_or_suffix_of_suffix e.2 e'.2
    | cnode _ _ => exact e.elim
    | tnode _ _ _ => exact List.suffix_or_suffix_of_suffix e.2 e'.2
  -- Each row meets `U` in a finite set.
  have hrow : ∀ q, (U ∩ {z | z.rowOf = q}).Finite := by
    intro q
    obtain ⟨N, hN⟩ := hC q
    obtain ⟨N', hN'⟩ := hTr q
    let S : Set (List ℕ) := {s | ∃ a l, s = a :: l ∧ tnode q a l ∈ U}
    have hS : S.Finite := by
      refine finite_of_suffix_chain (B := N') ?_ ?_
      · rintro _ ⟨a, l, rfl, h⟩
        by_contra! hlt
        exact hN' a l (by simp only [List.length_cons] at hlt; omega) h
      · rintro _ ⟨a, l, rfl, h⟩ _ ⟨a', l', rfl, h'⟩
        exact hcomp q a l a' l' h h'
    refine ((hS.image (tn q)).union ((finite_Iio N).image (cnode q))).subset ?_
    rintro z ⟨hzU, hzq⟩
    cases z with
    | top r => exact absurd hzU (hnoTop r)
    | cnode q' k =>
      simp only [rowOf, mem_ofPred_eq] at hzq
      subst hzq
      exact Or.inr ⟨k, lt_of_not_ge fun h ↦ hN k h hzU, rfl⟩
    | tnode q' a l =>
      simp only [rowOf, mem_ofPred_eq] at hzq
      subst hzq
      exact Or.inl ⟨a :: l, ⟨a, l, rfl, hzU⟩, rfl⟩
  -- `U` meets finitely many rows.
  have hrows : (Pt.rowOf '' U).Finite := by
    by_contra hinf
    obtain ⟨R, hRsub, hRcard⟩ := Set.Infinite.exists_subset_card_eq hinf 5
    have hch : ∀ q, ∃ z, q ∈ Pt.rowOf '' U → z ∈ U ∧ z.rowOf = q := fun q ↦ by
      by_cases hq : q ∈ Pt.rowOf '' U
      · obtain ⟨z, hz, rfl⟩ := hq
        exact ⟨z, fun _ ↦ ⟨hz, rfl⟩⟩
      · exact ⟨top base, fun h ↦ absurd h hq⟩
    choose g hg using hch
    obtain ⟨Z, hZ, hgZ⟩ := exists_mem_forall_mem_left hne hdir (R.image g) fun z hz ↦ by
      obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hz
      exact (hg q (hRsub hq)).1
    obtain ⟨R₄, hR₄, hR₄mem⟩ := exists_rows (hA hZ) (hT Z hZ)
    have hRR : R ⊆ R₄ := fun q hq ↦ by
      have := hR₄mem _ (hgZ _ (Finset.mem_image_of_mem g hq))
      rwa [(hg q (hRsub hq)).2] at this
    have := Finset.card_le_card hRR
    omega
  have hUfin : U.Finite := by
    refine (hrows.biUnion fun q _ ↦ hrow q).subset fun z hz ↦ ?_
    exact mem_biUnion (mem_image_of_mem _ hz) ⟨hz, rfl⟩
  obtain ⟨Z, hZ, hUZ⟩ := exists_mem_forall_mem_left hne hdir hUfin.toFinset
    fun z hz ↦ (hUfin.mem_toFinset.1 hz)
  obtain ⟨w, hw⟩ := hA hZ
  refine ⟨w, fun X hX z hz ↦ ?_⟩
  exact mem_left_iff.1 (hUZ z (hUfin.mem_toFinset.2 (hsub X hX hz))) w hw

/-- The set `A` of cuts other than the top is closed in the Scott topology. -/
theorem isClosed_A : IsClosed A := by
  rw [Topology.IsScott.isClosed_iff_isLowerSet_and_dirSupClosed]
  refine ⟨fun X Y hYX hX ↦ ?_, fun d hdA hne hdir a ha ↦ ?_⟩
  · obtain ⟨w, hw⟩ := hX
    exact ⟨w, right_subset_right_iff.2 hYX hw⟩
  · obtain ⟨y, hy⟩ := exists_upper_bound hne hdir hdA
    have hle : a ≤ principal y := ha.2 fun X hX ↦ by
      rw [← left_subset_left_iff, left_principal]
      exact hy X hX
    exact ⟨y, right_subset_right_iff.2 hle (mem_right_principal y)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0626
