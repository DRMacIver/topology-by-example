/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
import all TopologyByExample.Forcing.CoherentTree.Antichains
import all TopologyByExample.Forcing.CoherentTree.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Uncountable families of finite sets for a relation with sparse conflicts

Let `D` be a relation on a set `X` such that any two uncountable subsets of `X` have uncountable
subsets for which each member of the first is related, in one order or the other, to only countably
many members of the second. Then the poset of finite partial functions from `X` to `ω` which take
different values at related points has no uncountable antichain: refine an uncountable family of
conditions, first to a `Δ`-system with numbered members and then once for each pair of numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel CoherentTree SouslinPair

/-- Two uncountable subsets of `X` have uncountable subsets between which each member of the first
has countably many conflicts. -/
@[expose] def Sparse (K : Set ZFSet.{u}) (X D : ZFSet.{u}) : Prop :=
  ∀ Y₁ ∈ K, ∀ Y₂ ∈ K, Y₁ ⊆ X → Y₂ ⊆ X → ¬ IsCountableIn K Y₁ → ¬ IsCountableIn K Y₂ →
    ∃ Y₁' ∈ K, Y₁' ⊆ Y₁ ∧ ¬ IsCountableIn K Y₁' ∧ ∃ Y₂' ∈ K, Y₂' ⊆ Y₂ ∧ ¬ IsCountableIn K Y₂' ∧
      ∀ x ∈ Y₁', IsCountableIn K (ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D) Y₂')

variable {K : Set ZFSet.{u}} [TransitiveModel K] {X D C C₁ C₂ g g₁ g₂ : ZFSet.{u}}

/-- Members of the second family whose selected element is in conflict with that of `p`. -/
private def bad (X D C₂ g₁ g₂ p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∃ x ∈ X, ∃ y ∈ X, ∃ n ∈ ZFSet.omega, ZFSet.pair p (ZFSet.pair x n) ∈ g₁ ∧
    ZFSet.pair q (ZFSet.pair y n) ∈ g₂ ∧ (ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D)) C₂

private theorem bad_mem (hX : X ∈ K) (hD : D ∈ K) (hC : C₂ ∈ K) (hg₁ : g₁ ∈ K) (hg₂ : g₂ ∈ K)
    {p : ZFSet.{u}} (hp : p ∈ K) : bad X D C₂ g₁ g₂ p ∈ K :=
  sep_mem_of_definable (by zfdef) hC

/-- The elements selected from an uncountable family have uncountably many first coordinates, or
else uncountably many members of the family have no selected element. -/
private theorem exists_selected (hX : X ∈ K) (hC : C ∈ K) (hg : g ∈ K)
    (hinj : ∀ p ∈ C, ∀ q ∈ C, ∀ y, ZFSet.pair p y ∈ g → ZFSet.pair q y ∈ g → p = q)
    (hu : ¬ IsCountableIn K C) :
    (∃ C' ∈ K, C' ⊆ C ∧ ¬ IsCountableIn K C' ∧ ∀ p ∈ C', ∀ x ∈ X, ∀ n ∈ ZFSet.omega,
      ZFSet.pair p (ZFSet.pair x n) ∉ g) ∨
    ¬ IsCountableIn K (ZFSet.sep (fun x ↦ ∃ p ∈ C, ∃ n ∈ ZFSet.omega,
      ZFSet.pair p (ZFSet.pair x n) ∈ g) X) := by
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  refine or_iff_not_imp_right.mpr fun h ↦ ?_
  rw [not_not] at h
  let Y := ZFSet.sep (fun x ↦ ∃ p ∈ C, ∃ n ∈ ZFSet.omega, ZFSet.pair p (ZFSet.pair x n) ∈ g) X
  have hY : Y ∈ K := sep_mem_of_definable (by zfdef) hX
  let C₀ := ZFSet.sep (fun p ↦ ∃ x ∈ X, ∃ n ∈ ZFSet.omega, ZFSet.pair p (ZFSet.pair x n) ∈ g) C
  let C' := ZFSet.sep (fun p ↦ ¬ ∃ x ∈ X, ∃ n ∈ ZFSet.omega,
    ZFSet.pair p (ZFSet.pair x n) ∈ g) C
  have hC₀ : C₀ ∈ K := sep_mem_of_definable (by zfdef) hC
  have hC' : C' ∈ K := sep_mem_of_definable (by zfdef) hC
  have hC₀c : IsCountableIn K C₀ := by
    refine countable_of_relation hC₀ (prod_mem hY hw)
      (isCountableIn_prod hY hw h isCountableIn_omega) (R := fun p y ↦ ZFSet.pair p y ∈ g)
      (by zfdef) (fun p hp ↦ ?_) fun p hp q hq y _ h h' ↦
        hinj p (ZFSet.mem_sep.mp hp).1 q (ZFSet.mem_sep.mp hq).1 y h h'
    obtain ⟨hp, x, hx, n, hn, h⟩ := ZFSet.mem_sep.mp hp
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hx, p, hp, n, hn, h⟩, hn⟩, h⟩
  refine ⟨C', hC', ZFSet.sep_subset, fun h ↦ hu (isCountableIn_of_subset hC (union_mem hC₀ hC')
    (fun p hp ↦ ?_) (isCountableIn_union hC₀ hC' hC₀c h)), fun p hp x hx n hn h ↦
      (ZFSet.mem_sep.mp hp).2 ⟨x, hx, n, hn, h⟩⟩
  by_cases h : ∃ x ∈ X, ∃ n ∈ ZFSet.omega, ZFSet.pair p (ZFSet.pair x n) ∈ g
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hp, h⟩))
  · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hp, h⟩))

/-- Refine two families for one pair of selected elements. -/
private theorem exists_refine (hsp : Sparse K X D) (hX : X ∈ K) (hD : D ∈ K) (hC₁ : C₁ ∈ K)
    (hC₂ : C₂ ∈ K) (hg₁ : g₁ ∈ K) (hg₂ : g₂ ∈ K)
    (hf₁ : ∀ q y z, ZFSet.pair q y ∈ g₁ → ZFSet.pair q z ∈ g₁ → y = z)
    (hf₂ : ∀ q y z, ZFSet.pair q y ∈ g₂ → ZFSet.pair q z ∈ g₂ → y = z)
    (hi₁ : ∀ p ∈ C₁, ∀ q ∈ C₁, ∀ y, ZFSet.pair p y ∈ g₁ → ZFSet.pair q y ∈ g₁ → p = q)
    (hi₂ : ∀ p ∈ C₂, ∀ q ∈ C₂, ∀ y, ZFSet.pair p y ∈ g₂ → ZFSet.pair q y ∈ g₂ → p = q)
    (hu₁ : ¬ IsCountableIn K C₁) (hu₂ : ¬ IsCountableIn K C₂) :
    ∃ B₁ ∈ K, B₁ ⊆ C₁ ∧ ¬ IsCountableIn K B₁ ∧ ∃ B₂ ∈ K, B₂ ⊆ C₂ ∧ ¬ IsCountableIn K B₂ ∧
      ∀ p ∈ B₁, IsCountableIn K (bad X D B₂ g₁ g₂ p) := by
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  have empty {B p} (h : ∀ q, q ∉ bad X D B g₁ g₂ p) : IsCountableIn K (bad X D B g₁ g₂ p) :=
    (ZFSet.eq_empty _).mpr h ▸ isCountableIn_empty
  rcases exists_selected hX hC₁ hg₁ hi₁ hu₁ with ⟨B, hB, hBC, hBu, h⟩ | hv₁
  · refine ⟨B, hB, hBC, hBu, C₂, hC₂, fun _ h ↦ h, hu₂, fun p hp ↦ empty fun q hq ↦ ?_⟩
    obtain ⟨-, x, hx, y, -, n, hn, h', -⟩ := ZFSet.mem_sep.mp hq
    exact h p hp x hx n hn h'
  rcases exists_selected hX hC₂ hg₂ hi₂ hu₂ with ⟨B, hB, hBC, hBu, h⟩ | hv₂
  · refine ⟨C₁, hC₁, fun _ h ↦ h, hu₁, B, hB, hBC, hBu, fun p hp ↦ empty fun q hq ↦ ?_⟩
    obtain ⟨hq, x, -, y, hy, n, hn, -, h', -⟩ := ZFSet.mem_sep.mp hq
    exact h q hq y hy n hn h'
  obtain ⟨Y₁, hY₁, hs₁, hy₁, Y₂, hY₂, hs₂, hy₂, hc⟩ := hsp _ (sep_mem_of_definable (by zfdef) hX) _
    (sep_mem_of_definable (by zfdef) hX) ZFSet.sep_subset ZFSet.sep_subset hv₁ hv₂
  let sel (B Y g : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun p ↦ ∃ x ∈ Y, ∃ n ∈ ZFSet.omega, ZFSet.pair p (ZFSet.pair x n) ∈ g) B
  have hsel {B Y g} (hB : B ∈ K) (hY : Y ∈ K) (hg : g ∈ K) : sel B Y g ∈ K :=
    sep_mem_of_definable (by zfdef) hB
  have hselu {B Y g} (hB : B ∈ K) (hY : Y ∈ K) (hg : g ∈ K)
      (hf : ∀ q y z, ZFSet.pair q y ∈ g → ZFSet.pair q z ∈ g → y = z)
      (hs : Y ⊆ ZFSet.sep (fun x ↦ ∃ p ∈ B, ∃ n ∈ ZFSet.omega, ZFSet.pair p (ZFSet.pair x n) ∈ g) X)
      (hu : ¬ IsCountableIn K Y) : ¬ IsCountableIn K (sel B Y g) := by
    refine fun h ↦ hu (countable_of_relation hY (hsel hB hY hg) h
      (R := fun x p ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair p (ZFSet.pair x n) ∈ g) (by zfdef)
      (fun x hx ↦ ?_) ?_)
    · obtain ⟨-, p, hp, n, hn, h⟩ := ZFSet.mem_sep.mp (hs hx)
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, x, hx, n, hn, h⟩, n, hn, h⟩
    · rintro x - x' - p - ⟨n, -, h⟩ ⟨n', -, h'⟩
      exact (ZFSet.pair_inj.mp (hf _ _ _ h h')).1
  refine ⟨_, hsel hC₁ hY₁ hg₁, ZFSet.sep_subset, hselu hC₁ hY₁ hg₁ hf₁ hs₁ hy₁, _,
    hsel hC₂ hY₂ hg₂, ZFSet.sep_subset, hselu hC₂ hY₂ hg₂ hf₂ hs₂ hy₂, fun p hp ↦ ?_⟩
  obtain ⟨hp, x, hx, n, hn, h⟩ := ZFSet.mem_sep.mp hp
  have hpK := trans hC₁ hp
  have hxK := trans hY₁ hx
  let Z := ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D) Y₂
  have hZ : Z ∈ K := sep_mem_of_definable (by zfdef) hY₂
  refine countable_of_relation (bad_mem hX hD (hsel hC₂ hY₂ hg₂) hg₁ hg₂ hpK) (prod_mem hZ hw)
    (isCountableIn_prod hZ hw (hc x hx) isCountableIn_omega) (R := fun q y ↦ ZFSet.pair q y ∈ g₂)
    (by zfdef) (fun q hq ↦ ?_) fun q hq q' hq' y _ h h' ↦
      hi₂ q (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hq).1).1 q'
        (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hq').1).1 y h h'
  obtain ⟨hq, x', -, y, -, m, hm, hx', hy, hxy⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨-, y', hy', m', -, hy''⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hf₁ _ _ _ h hx')
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hf₂ _ _ _ hy hy'')
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hy', hxy⟩, hm⟩, hy⟩

/-- Refine two families for each of finitely many pairs of selected elements. -/
private theorem exists_refine_list (hsp : Sparse K X D) (hX : X ∈ K) (hD : D ∈ K) (hC : C ∈ K)
    {g : ℕ → ZFSet.{u}} (hg : ∀ j, g j ∈ K)
    (hf : ∀ j q y z, ZFSet.pair q y ∈ g j → ZFSet.pair q z ∈ g j → y = z)
    (hi : ∀ j, ∀ p ∈ C, ∀ q ∈ C, ∀ y, ZFSet.pair p y ∈ g j → ZFSet.pair q y ∈ g j → p = q)
    (hu : ¬ IsCountableIn K C) (L : List (ℕ × ℕ)) :
    ∃ B₁ ∈ K, B₁ ⊆ C ∧ ¬ IsCountableIn K B₁ ∧ ∃ B₂ ∈ K, B₂ ⊆ C ∧ ¬ IsCountableIn K B₂ ∧
      ∀ a ∈ L, ∀ p ∈ B₁, IsCountableIn K (bad X D B₂ (g a.1) (g a.2) p) := by
  induction L with
  | nil => exact ⟨C, hC, fun _ h ↦ h, hu, C, hC, fun _ h ↦ h, hu, fun _ h ↦ by simp at h⟩
  | cons a L ih =>
    obtain ⟨B₁, hB₁, hs₁, hu₁, B₂, hB₂, hs₂, hu₂, hL⟩ := ih
    obtain ⟨C₁, hC₁, ht₁, hv₁, C₂, hC₂, ht₂, hv₂, h⟩ := exists_refine hsp hX hD hB₁ hB₂ (hg a.1)
      (hg a.2) (hf _) (hf _) (fun p hp q hq ↦ hi _ p (hs₁ hp) q (hs₁ hq))
      (fun p hp q hq ↦ hi _ p (hs₂ hp) q (hs₂ hq)) hu₁ hu₂
    refine ⟨C₁, hC₁, fun _ h ↦ hs₁ (ht₁ h), hv₁, C₂, hC₂, fun _ h ↦ hs₂ (ht₂ h), hv₂,
      fun a' ha' p hp ↦ ?_⟩
    rcases List.mem_cons.mp ha' with rfl | ha'
    · exact h p hp
    have hpK := trans hC₁ hp
    exact isCountableIn_of_subset (bad_mem hX hD hC₂ (hg _) (hg _) hpK)
      (bad_mem hX hD hB₂ (hg _) (hg _) hpK) (fun q hq ↦
        ZFSet.mem_sep.mpr ⟨ht₂ (ZFSet.mem_sep.mp hq).1, (ZFSet.mem_sep.mp hq).2⟩)
      (hL a' ha' p (ht₁ hp))

/-- If the conflicts of `D` are sparse in a larger model, then this model has no uncountable
antichain of the poset of finite functions which take different values at related points. -/
theorem Sparse.thinIn {N : Set ZFSet.{u}} [TransitiveModel N] {hX : X ∈ N} {hD : D ∈ N}
    (hNK : N ⊆ K) (hsp : Sparse K X D) : ThinIn K (colourPoset N X D hX hD) := by
  intro A hA hAP hanti
  have hn := TransitiveModel.nonempty (M := K)
  have hXK := hNK hX
  have hDK := hNK hD
  have hm {p} (hp : p ∈ A) := (mem_colourConditions hX).mp (hAP hp)
  have hfin (p) (hp : p ∈ A) : IsFiniteIn K p := by
    obtain ⟨n, f, hf, hb⟩ := (hm hp).2.2.1
    exact ⟨n, f, hNK hf, hb⟩
  by_contra hu
  obtain ⟨B, hB, hBA, hBu, r, hr, hBr⟩ := delta_system_lemma hA hu hfin
  obtain ⟨k, g, C, hC, hCB, hCu, hg, hgf, hgr, hgs⟩ := exists_numbering
    (prod_mem hXK omega_mem) hB hr hBu (fun p h ↦ hfin p (hBA h)) fun p h ↦ (hm (hBA h)).2.1
  have hCA {p} (h : p ∈ C) : p ∈ A := hBA (hCB h)
  let L := (Finset.range k ×ˢ Finset.range k).toList
  obtain ⟨B₁, hB₁, hs₁, hu₁, B₂, hB₂, hs₂, hu₂, hL⟩ := exists_refine_list hsp hXK hDK hC hg hgf
    (fun j p hp q hq y h h' ↦ by
      by_contra hne
      refine (hgr j p y h).2 (hBr p (hCB hp) q (hCB hq) hne ▸ ZFSet.mem_inter.mpr
        ⟨(hgr j p y h).1, (hgr j q y h').1⟩)) hCu L
  obtain ⟨p, hp⟩ : ∃ p, p ∈ B₁ := by
    by_contra h
    push Not at h
    exact hu₁ ((ZFSet.eq_empty B₁).mpr h ▸ isCountableIn_empty)
  have hpK := trans hB₁ hp
  obtain ⟨U, hU, hUc, hUs⟩ := exists_countable_cover L
    (s := fun a ↦ bad X D B₂ (g a.1) (g a.2) p) fun a ha ↦
      ⟨bad_mem hXK hDK hB₂ (hg _) (hg _) hpK, hL a ha p hp⟩
  obtain ⟨q, hq, hqU⟩ : ∃ q ∈ B₂, q ∉ insert p U := by
    by_contra h
    push Not at h
    exact hu₂ (isCountableIn_of_subset hB₂ (insert_mem hpK hU) h (isCountableIn_insert hpK hU hUc))
  have hne : p ≠ q := fun h ↦ hqU (h ▸ ZFSet.mem_insert _ _)
  have hpC := hs₁ hp
  have hqC := hs₂ hq
  obtain ⟨hpN, hpY, hpf, hpD⟩ := hm (hCA hpC)
  obtain ⟨hqN, hqY, hqf, hqD⟩ := hm (hCA hqC)
  have hrs {y} (h : y ∈ r) : y ∈ p ∧ y ∈ q :=
    ZFSet.mem_inter.mp (hBr p (hCB hpC) q (hCB hqC) hne ▸ h)
  have key : ∀ a ∈ p, ∀ b ∈ q, ZFSet.pair a b ∉ colourOrder X D ∧
      ZFSet.pair b a ∉ colourOrder X D := by
    intro a ha b hb
    by_contra h
    rw [not_and_or, not_not, not_not] at h
    have har (h' : a ∈ r) : False :=
      h.elim (hqD a (hrs h').2 b hb) (hqD b hb a (hrs h').2)
    have hbr (h' : b ∈ r) : False :=
      h.elim (hpD a ha b (hrs h').1) (hpD b (hrs h').1 a ha)
    obtain ⟨i, hi, hia⟩ := hgs p hpC a ha har
    obtain ⟨j, hj, hjb⟩ := hgs q hqC b hb hbr
    refine hqU (ZFSet.mem_insert_of_mem _ (hUs (i, j) (Finset.mem_toList.mpr (Finset.mem_product.mpr
      ⟨Finset.mem_range.mpr hi, Finset.mem_range.mpr hj⟩)) (ZFSet.mem_sep.mpr ⟨hq, ?_⟩)))
    rcases h with h | h
    · obtain ⟨x, hx, y, hy, n, hn, rfl, rfl, hxy⟩ := mem_colourOrder.mp h
      exact ⟨x, hx, y, hy, n, hn, hia, hjb, .inl hxy⟩
    · obtain ⟨y, hy, x, hx, n, hn, rfl, rfl, hxy⟩ := mem_colourOrder.mp h
      exact ⟨x, hx, y, hy, n, hn, hia, hjb, .inr hxy⟩
  have hc : p ∪ q ∈ colourConditions N X D := by
    refine (mem_colourConditions hX).mpr ⟨union_mem hpN hqN, fun z hz ↦
      (ZFSet.mem_union.mp hz).elim (hpY ·) (hqY ·), isFiniteIn_union hpN hqN hpf hqf,
        fun a ha b hb ↦ ?_⟩
    rcases ZFSet.mem_union.mp ha with ha | ha <;> rcases ZFSet.mem_union.mp hb with hb | hb
    exacts [hpD a ha b hb, (key a ha b hb).1, (key b hb a ha).2, hqD a ha b hb]
  exact hanti p (hCA hpC) q (hCA hqC) hne ⟨p ∪ q, hc,
    colourPoset_le_iff.mpr ⟨hc, hAP (hCA hpC), fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    colourPoset_le_iff.mpr ⟨hc, hAP (hCA hqC), fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

end TopologyByExample.Forcing.CoherentNormality
