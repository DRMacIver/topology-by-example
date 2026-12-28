/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Resolved.InterlacedPairs

/-!
# Discrete families of Lindelöf sets in the space of interlaced pairs

We separate the members of a discrete family of closed Lindelöf sets in the space of interlaced
pairs. The terms of the sequences in a Lindelöf set are bounded. So there is a function `next` on
the countable ordinals such that each member of the family has an ordinal `t` with the following
properties: for each sequence `y` in the member the isolating initial segment of `y` ends at or
above `t`, and all terms of `y` are below `next t`.

Assume that `y` and `z` are in different members, with the bounds `δ ≤ δ'`. If small neighbourhoods
of `y` and `z` have a common point, then this is a pair with a member through a long initial segment
of `y` and a member through a long initial segment of `z`. A term of `z` lies between two terms of
`y`, so `δ` is the value of `next` at one of finitely many terms of `z`. The neighbourhoods were
chosen so small that the comparison of the numbers of `y 0` and `z 0` below `δ` is a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.InterlacedPairs

/-- For a function on the finite sequences of countable ordinals there is a function `next`
whose values are closed under the given function. -/
theorem exists_next (f : List OmegaOne → OmegaOne) : ∃ nx : OmegaOne → OmegaOne, (∀ a, a < nx a) ∧
    (∀ a b, b < nx a → nx b ≤ nx a) ∧
      ∀ a (t : List OmegaOne), (∀ x ∈ t, x < nx a) → f t ≤ nx a := by
  let C : Set OmegaOne := {δ | ∀ t : List OmegaOne, (∀ x ∈ t, x < δ) → f t ≤ δ}
  have hs : ∀ b, ∃ c, b < c ∧ ∀ t : List OmegaOne, (∀ x ∈ t, x < b) → f t < c := fun b ↦ by
    have hct : {t : List OmegaOne | ∀ x ∈ t, x < b}.Countable := by
      have := (OmegaOne.countable_Iio b).to_subtype
      refine (countable_range (List.map (Subtype.val : Iio b → OmegaOne))).mono ?_
      rw [Set.range_list_map_coe]
      exact Subset.rfl
    obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (hct.image f)
    obtain ⟨c', hc'⟩ := exists_gt (max b c)
    exact ⟨c', (le_max_left _ _).trans_lt hc', fun t ht ↦
      (hc ⟨t, ht, rfl⟩).trans_lt ((le_max_right _ _).trans_lt hc')⟩
  choose s hs hsf using hs
  have hC : ∀ a, {δ | δ ∈ C ∧ a < δ}.Nonempty := fun a ↦ by
    let d : ℕ → OmegaOne := fun n ↦ s^[n] a
    have hd : ∀ n, d (n + 1) = s (d n) := fun n ↦ iterate_succ_apply' s n a
    have hmono : StrictMono d := strictMono_nat_of_lt_succ fun n ↦ by
      rw [hd]
      exact hs _
    have hb : BddAbove (range d) := OmegaOne.bddAbove_of_countable (countable_range d)
    refine ⟨⨆ n, d n, fun t ht ↦ ?_, (hmono one_pos).trans_le (le_ciSup hb 1)⟩
    obtain ⟨n, hn⟩ : ∃ n, ∀ x ∈ t, x < d n := by
      induction t with
      | nil => exact ⟨0, fun x hx ↦ (List.not_mem_nil hx).elim⟩
      | cons x t ih =>
        obtain ⟨n, hn⟩ := ih fun x hx ↦ ht x (List.mem_cons_of_mem _ hx)
        obtain ⟨m, hm⟩ := exists_lt_of_lt_ciSup (ht x List.mem_cons_self)
        refine ⟨max m n, fun w hw ↦ ?_⟩
        rcases List.mem_cons.1 hw with rfl | hw
        · exact hm.trans_le (hmono.monotone (le_max_left _ _))
        · exact (hn w hw).trans_le (hmono.monotone (le_max_right _ _))
    exact ((hd n).symm ▸ hsf _ t hn).le.trans (le_ciSup hb (n + 1))
  refine ⟨fun a ↦ sInf {δ | δ ∈ C ∧ a < δ}, fun a ↦ (csInf_mem (hC a)).2, fun a b h ↦ ?_,
    fun a t ht ↦ (csInf_mem (hC a)).1 t ht⟩
  exact csInf_le' ⟨(csInf_mem (hC a)).1, h⟩

/-- The terms of the sequences in a Lindelöf set are bounded. -/
theorem exists_bound_of_isLindelof {S : Set Space} (hS : IsLindelof S) :
    ∃ b, ∀ y : Seq, (Sum.inl y : Space) ∈ S → ∀ n, y.val n < b := by
  have h : ∀ n, {a | ∃ y : Seq, (Sum.inl y : Space) ∈ S ∧ y.val n = a}.Countable := fun n ↦ by
    let O (a : OmegaOne) : Set Space :=
      {x | Sum.elim (fun y : Seq ↦ y.val n = a) (fun _ ↦ True) x}
    have hO : ∀ a, IsOpen (O a) := fun a ↦ isOpen_iff.2 fun y hy ↦ by
      refine ⟨n, ?_⟩
      rintro (z | d) hx
      · exact (hx n le_rfl).trans hy
      · exact trivial
    obtain ⟨t, ht, hsub⟩ := hS.elim_countable_subcover O hO fun x _ ↦ by
      rcases x with y | d
      · exact mem_iUnion.2 ⟨y.val n, rfl⟩
      · exact mem_iUnion.2 ⟨⊥, trivial⟩
    refine ht.mono ?_
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 (hsub hy)
    exact (show y.val n = a from hya) ▸ ha
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion h)
  obtain ⟨b, hb⟩ := exists_gt c
  exact ⟨b, fun y hy n ↦ (hc (mem_iUnion.2 ⟨n, y, hy, rfl⟩)).trans_lt hb⟩

theorem isSlCollectionwiseHausdorff :
    HoustonAndNadlerContinua.IsSlCollectionwiseHausdorff Space := by
  intro ι F hF hd
  -- the isolating initial segments
  have hr : ∀ y : Seq, ∃ r, ∀ i j, (Sum.inl y : Space) ∈ F i →
      (tube y.val r ∩ F j).Nonempty → i = j := fun y ↦ by
    obtain ⟨U, hU, hy, h⟩ := hd (Sum.inl y)
    obtain ⟨m, hm⟩ := isOpen_iff.1 hU y hy
    exact ⟨m, fun i j hi ⟨x, hx, hxj⟩ ↦ h i j ⟨_, hy, hi⟩ ⟨x, hm hx, hxj⟩⟩
  choose r hr using hr
  choose σ hσ using fun i ↦ exists_bound_of_isLindelof (isLindelof_iff_lindelofSpace.2 (hF i).2)
  have hf : ∀ t : List OmegaOne, ∃ b, ∀ (i : ι) (y : Seq), (Sum.inl y : Space) ∈ F i →
      res y.val (r y) = t → σ i ≤ b := fun t ↦ by
    by_cases h : ∃ (i : ι) (y : Seq), (Sum.inl y : Space) ∈ F i ∧ res y.val (r y) = t
    · obtain ⟨i, y, hy, ht⟩ := h
      refine ⟨σ i, fun j z hz htz ↦ ?_⟩
      obtain ⟨h1, h2⟩ := res_inj (ht.trans htz.symm)
      have hij : i = j := hr y i j hy ⟨Sum.inl z, fun k hk ↦ (h2 k hk).symm, hz⟩
      rw [hij]
    · exact ⟨⊥, fun i y hy ht ↦ (h ⟨i, y, hy, ht⟩).elim⟩
  choose f hf using hf
  obtain ⟨nx, hlt, hle, hcl⟩ := exists_next f
  have hτ : ∀ i, ∃ τ, (∀ y : Seq, (Sum.inl y : Space) ∈ F i → τ ≤ y.val (r y)) ∧
      ∀ y : Seq, (Sum.inl y : Space) ∈ F i → ∀ n, y.val n < nx τ := fun i ↦ by
    by_cases h : ∃ y : Seq, (Sum.inl y : Space) ∈ F i
    · let S : Set OmegaOne := {a | ∃ y : Seq, (Sum.inl y : Space) ∈ F i ∧ y.val (r y) = a}
      have hS : S.Nonempty := h.imp' (fun y ↦ y.val (r y)) fun y hy ↦ ⟨y, hy, rfl⟩
      refine ⟨sInf S, fun y hy ↦ csInf_le' ⟨y, hy, rfl⟩, fun y hy n ↦ ?_⟩
      obtain ⟨w, hw, hwS⟩ := csInf_mem hS
      refine (hσ i y hy n).trans_le ((hf _ i w hw rfl).trans (hcl _ _ fun x hx ↦ ?_))
      obtain ⟨k, hk, rfl⟩ := List.mem_map.1 hx
      have hk' : k ≤ r w := Nat.lt_succ_iff.1 (List.mem_range.1 hk)
      exact ((w.property.monotone hk').trans_eq hwS).trans_lt (hlt _)
    · push Not at h
      exact ⟨⊥, fun y hy ↦ (h y hy).elim, fun y hy ↦ (h y hy).elim⟩
  choose τ hτ hτ' using hτ
  -- the neighbourhoods
  let B (i : ι) (y : Seq) : Set OmegaOne :=
    insert (nx (τ i)) ((fun a ↦ nx (y.val a)) '' Iic (r y))
  have hm : ∀ (i : ι) (y : Seq), ∃ m, r y + 1 ≤ m ∧ ∀ δ ∈ B i y, ∀ c < δ,
      enum δ c < enum δ (y.val 0) → rho (y.val 0) c < m := fun i y ↦ by
    choose M hM using fun δ ↦ exists_bound δ (y.val 0) (enum δ (y.val 0))
    obtain ⟨N, hN⟩ := ((((finite_Iic (r y)).image fun a ↦ nx (y.val a)).insert
      (nx (τ i))).image M).bddAbove
    exact ⟨max (r y + 1) N, le_max_left _ _, fun δ hδ c hc hc' ↦
      ((hM δ c hc hc').trans_le (hN ⟨δ, hδ, rfl⟩)).trans_le (le_max_right _ _)⟩
  choose m hm hmB using hm
  have key : ∀ (i j : ι) (y z : Seq), (Sum.inl y : Space) ∈ F i → (Sum.inl z : Space) ∈ F j →
      i ≠ j → nx (τ i) ≤ nx (τ j) → ∀ x, x ∈ tube y.val (m i y) → x ∉ tube z.val (m j z) := by
    intro i j y z hy hz hij h x hx hx'
    have hne : ∃ k, k ≤ m i y ∧ k ≤ m j z ∧ y.val k ≠ z.val k := by
      by_contra! hcon
      rcases le_total (m i y) (m j z) with hl | hl
      · refine hij (hr y i j hy ⟨Sum.inl z, fun k hk ↦ ?_, hz⟩)
        have hk' := hk.trans ((Nat.le_succ _).trans (hm i y))
        exact (hcon k hk' (hk'.trans hl)).symm
      · refine hij (hr z j i hz ⟨Sum.inl y, fun k hk ↦ ?_, hy⟩).symm
        have hk' := hk.trans ((Nat.le_succ _).trans (hm j z))
        exact hcon k (hk'.trans hl) hk'
    obtain ⟨p, q, hq, hpq, hpy, hqz, h1, h2, h0⟩ := exists_between hx hx' hne
    have hB : z.val 0 < nx (τ i) ∧ nx (τ i) ∈ B j z := by
      rcases h.eq_or_lt with h | h
      · exact ⟨h ▸ hτ' j z hz 0, Or.inl h⟩
      · obtain ⟨a, ha, ha'⟩ := hpq (r y)
        rw [hpy _ ((Nat.le_succ _).trans (hm i y))] at ha
        rw [hpy _ (hm i y)] at ha'
        have h3 : τ i < q a := (hτ i y hy).trans_lt ha
        have h4 : q a < nx (τ i) := ha'.trans (hτ' i y hy _)
        have h5 : nx (q a) = nx (τ i) := (hle _ _ h4).antisymm (hle _ _ (h3.trans (hlt _)))
        have h6 : nx (τ i) ≤ τ j := by
          by_contra! h6
          exact absurd (hle _ _ h6) (not_le.2 h)
        have h7 : q a < q (r z) := by
          rw [hqz (r z) ((Nat.le_succ _).trans (hm j z))]
          exact h4.trans_le (h6.trans (hτ j z hz))
        have h8 : a < r z := hq.lt_iff_lt.1 h7
        have h9 : q a = z.val a := hqz a (h8.le.trans ((Nat.le_succ _).trans (hm j z)))
        refine ⟨(z.property.monotone a.zero_le).trans_lt (h9 ▸ h4), Or.inr ⟨a, h8.le, ?_⟩⟩
        exact (congrArg nx h9).symm.trans h5
    have hy0 : y.val 0 < nx (τ i) := hτ' i y hy 0
    rcases lt_trichotomy (enum (nx (τ i)) (z.val 0)) (enum (nx (τ i)) (y.val 0)) with h3 | h3 | h3
    · exact absurd h1 (not_le.2 (hmB i y _ (Or.inl rfl) _ hB.1 h3))
    · exact h0 (injOn_enum _ hy0 hB.1 h3.symm)
    · rw [rho_comm] at h2
      exact absurd h2 (not_le.2 (hmB j z _ hB.2 _ hy0 h3))
  let U (i : ι) : Set Space := {x | (∃ y : Seq, (Sum.inl y : Space) ∈ F i ∧
    x ∈ tube y.val (m i y)) ∨ x ∈ F i ∧ ∃ d : Pair, x = Sum.inr d}
  have hUF : ∀ (i j : ι) (y : Seq) (x : Space), i ≠ j → (Sum.inl y : Space) ∈ F i →
      x ∈ tube y.val (m i y) → x ∉ F j := fun i j y x hij hy hx hxj ↦
    hij (hr y i j hy ⟨x, tube_anti _ ((Nat.le_succ _).trans (hm i y)) hx, hxj⟩)
  refine ⟨U, fun i ↦ ⟨isOpen_iff.2 fun w hw ↦ ?_, fun x hx ↦ ?_⟩, fun i j hij ↦
    Set.disjoint_left.2 ?_⟩
  · rcases hw with ⟨y, hy, hwy⟩ | ⟨-, d, hd⟩
    · obtain ⟨n, hn⟩ := isOpen_iff.1 (isOpen_tube y.val (m i y)) w hwy
      exact ⟨n, fun x hx ↦ Or.inl ⟨y, hy, hn hx⟩⟩
    · exact (Sum.inl_ne_inr hd).elim
  · rcases x with y | d
    · exact Or.inl ⟨y, hx, mem_tube_self y _⟩
    · exact Or.inr ⟨hx, d, rfl⟩
  · rintro x (⟨y, hy, hx⟩ | ⟨hx, -⟩) (⟨z, hz, hx'⟩ | ⟨hx', -⟩)
    · rcases le_total (nx (τ i)) (nx (τ j)) with h | h
      · exact key i j y z hy hz hij h x hx hx'
      · exact key j i z y hz hy hij.symm h x hx' hx
    · exact hUF i j y x hij hy hx hx'
    · exact hUF j i z x hij.symm hz hx' hx
    · obtain ⟨V, -, hxV, h⟩ := hd x
      exact hij (h i j ⟨x, hxV, hx⟩ ⟨x, hxV, hx'⟩)

end TopologyByExample.OpenProblems.Resolved.InterlacedPairs
