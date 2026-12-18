/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.PiLex
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Sierpiński's characterization of the rational numbers

Every nonempty countable metrizable space without isolated points is homeomorphic to `ℚ`.
In particular, every countable homogeneous non-discrete metrizable space is homeomorphic to `ℚ`
and therefore admits a topological group structure.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SierpinskiRationals

universe u

/-- Partition a nonempty clopen subset `U` of a countable zero-dimensional metric space without
isolated points into a `ℤ`-indexed sequence of pairwise disjoint nonempty clopen subsets of
diameter `< ε`. -/
private theorem exists_int_clopen_partition {X : Type u} [MetricSpace X] [Countable X]
    [ZeroDimensionalSpace X] (hnoiso : ∀ x : X, ¬IsOpen ({x} : Set X))
    {U : Set X} (hUclop : IsClopen U) (hUne : U.Nonempty) {ε : ℝ} (hε : 0 < ε) :
    ∃ P : ℤ → Set X,
      (∀ i, IsClopen (P i)) ∧
      (∀ i, (P i).Nonempty) ∧
      (∀ i j, i ≠ j → Disjoint (P i) (P j)) ∧
      (⋃ i, P i) = U ∧
      (∀ i, ∀ x ∈ P i, ∀ y ∈ P i, dist x y < ε) := by
  classical
  have : Nonempty U := hUne.to_subtype
  obtain ⟨u, hu⟩ := exists_surjective_nat U
  -- Step: given nonempty clopen W ⊆ U and a target point a ∈ W, peel off a nonempty clopen L ⊆ W
  -- containing a with diameter < ε and W \ L still nonempty!
  have peel : ∀ (W : Set X), IsClopen W → W.Nonempty → ∀ a ∈ W,
      ∃ L : Set X, IsClopen L ∧ a ∈ L ∧ L ⊆ W ∧ (W \ L).Nonempty ∧
        ∀ x ∈ L, ∀ y ∈ L, dist x y < ε := by
    intro W hWclop _ a haW
    -- Since {a} is not open and W is open containing a, W \ {a} is nonempty
    have hWa_ne : (W \ {a}).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have hWeq : W = {a} :=
        subset_antisymm (sdiff_eq_empty.mp hemp) (singleton_subset_iff.mpr haW)
      exact hnoiso a (hWeq ▸ hWclop.isOpen)
    obtain ⟨b, hbW, hba⟩ := hWa_ne
    have hnhds : W ∩ Metric.ball a (ε / 2) ∩ ({b} : Set X)ᶜ ∈ 𝓝 a :=
      ((hWclop.isOpen.inter Metric.isOpen_ball).inter isClosed_singleton.isOpen_compl).mem_nhds
        ⟨⟨haW, Metric.mem_ball_self (half_pos hε)⟩, fun h ↦ hba (mem_singleton_iff.mpr h.symm)⟩
    obtain ⟨L, ⟨hLclop, haL⟩, hLsub⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance a).mem_iff.mp hnhds
    refine ⟨L, hLclop, haL, hLsub.trans (inter_subset_left.trans inter_subset_left),
      ⟨b, hbW, fun hbL ↦ (hLsub hbL).2 rfl⟩, fun x hx y hy ↦ ?_⟩
    have hxB : dist x a < ε / 2 := Metric.mem_ball.mp (hLsub hx).1.2
    have hyB : dist y a < ε / 2 := Metric.mem_ball.mp (hLsub hy).1.2
    calc dist x y ≤ dist x a + dist a y := dist_triangle x a y
      _ = dist x a + dist y a := by rw [dist_comm a y]
      _ < ε / 2 + ε / 2 := add_lt_add hxB hyB
      _ = ε := add_halves ε
  -- Recursively peel L_k from W_k, ensuring (u k).val is peeled at or before step k
  let State := {W : Set X // IsClopen W ∧ W.Nonempty}
  let step : ℕ → State → Set X × State := fun k s ↦
    let a : X := if h : (u k).val ∈ s.val then (u k).val else s.property.2.some
    have ha : a ∈ s.val := by
      dsimp only [a]; split_ifs with h
      · exact h
      · exact s.property.2.some_mem
    let h := peel s.val s.property.1 s.property.2 a ha
    (h.choose, ⟨s.val \ h.choose, s.property.1.inter h.choose_spec.1.compl,
      h.choose_spec.2.2.2.1⟩)
  let seq : ℕ → State :=
    fun n ↦ Nat.rec ⟨U, hUclop, hUne⟩ (fun k s ↦ (step k s).2) n
  let L : ℕ → Set X := fun n ↦ (step n (seq n)).1
  have hseq_sub : ∀ n, (seq (n + 1)).val = (seq n).val \ L n := fun _ ↦ rfl
  have hL_props : ∀ n, IsClopen (L n) ∧ (L n).Nonempty ∧ L n ⊆ (seq n).val ∧
      ((u n).val ∈ (seq n).val → (u n).val ∈ L n) ∧
      (∀ x ∈ L n, ∀ y ∈ L n, dist x y < ε) := by
    intro n
    dsimp only [L, step]
    have ha : (if h : (u n).val ∈ (seq n).val then (u n).val else (seq n).property.2.some) ∈
        (seq n).val := by
      split_ifs with h
      · exact h
      · exact (seq n).property.2.some_mem
    have hp := (peel (seq n).val (seq n).property.1 (seq n).property.2 _ ha).choose_spec
    refine ⟨hp.1, ⟨_, hp.2.1⟩, hp.2.2.1, fun hun ↦ ?_, hp.2.2.2.2⟩
    simpa [hun] using hp.2.1
  have hseq_mono : ∀ {m n}, m ≤ n → (seq n).val ⊆ (seq m).val := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step k _ ih => exact (hseq_sub k ▸ sdiff_subset).trans ih
  have hL_disj : ∀ m n, m ≠ n → Disjoint (L m) (L n) := by
    intro m n hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact disjoint_left.mpr fun z hzm hzn ↦
        (hseq_mono (Nat.succ_le_of_lt hlt) ((hL_props n).2.2.1 hzn)).2 hzm
    · exact disjoint_left.mpr fun z hzm hzn ↦
        (hseq_mono (Nat.succ_le_of_lt hgt) ((hL_props m).2.2.1 hzm)).2 hzn
  have hL_cov : (⋃ n : ℕ, L n) = U := by
    ext x
    simp only [mem_iUnion]
    constructor
    · rintro ⟨n, hxn⟩
      exact hseq_mono (Nat.zero_le n) ((hL_props n).2.2.1 hxn)
    · intro hxU
      obtain ⟨k, hk⟩ := hu ⟨x, hxU⟩
      have hxk : (u k).val = x := congrArg Subtype.val hk
      by_cases hmem : x ∈ (seq k).val
      · exact ⟨k, hxk ▸ (hL_props k).2.2.2.1 (hxk.symm ▸ hmem)⟩
      · have hex : ∃ n : ℕ, x ∉ (seq n).val := ⟨k, hmem⟩
        let m := Nat.find hex
        have hm_pos : 0 < m := by
          by_contra hm0
          have hm0' : m = 0 := by omega
          have hnot0 := Nat.find_spec hex
          change x ∉ (seq m).val at hnot0
          rw [hm0'] at hnot0
          exact hnot0 hxU
        have hprev : x ∈ (seq (m - 1)).val :=
          not_not.mp (Nat.find_min hex (by omega : m - 1 < m))
        have hnot : x ∉ (seq ((m - 1) + 1)).val := by
          have : (m - 1) + 1 = m := by omega
          rw [this]; exact Nat.find_spec hex
        rw [hseq_sub] at hnot
        exact ⟨m - 1, by_contra fun hnotL ↦ hnot ⟨hprev, hnotL⟩⟩
  let e : ℤ ≃ ℕ := Equiv.intEquivNat
  refine ⟨fun i ↦ L (e i), fun i ↦ (hL_props (e i)).1, fun i ↦ (hL_props (e i)).2.1,
    fun i j hij ↦ hL_disj (e i) (e j) (fun h ↦ hij (e.injective h)), ?_,
    fun i ↦ (hL_props (e i)).2.2.2.2⟩
  rw [← hL_cov]
  ext x
  simp only [mem_iUnion]
  exact ⟨fun ⟨i, hi⟩ ↦ ⟨e i, hi⟩, fun ⟨n, hn⟩ ↦ ⟨e.symm n, by simpa using hn⟩⟩

/-- Every countable metric space is zero-dimensional. -/
private theorem zeroDimensionalSpace_of_countable_metric {X : Type u} [MetricSpace X]
    [Countable X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨U, ⟨hUclop, hxU⟩, hUs⟩ ↦
    mem_of_superset (hUclop.isOpen.mem_nhds hxU) hUs⟩⟩
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hs
  have hcnt : (range (fun y : X ↦ dist y x)).Countable := countable_range _
  have hunc : ¬(Ioo (0 : ℝ) ε).Countable := fun hc ↦ by
    have hcard := Cardinal.mk_Ioo_real hε
    have hle : Cardinal.mk (Ioo (0 : ℝ) ε) ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
    rw [hcard] at hle
    exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum
  have hne : (Ioo (0 : ℝ) ε \ range (fun y : X ↦ dist y x)).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    exact hunc (hcnt.mono (sdiff_eq_empty.mp hemp))
  obtain ⟨r, ⟨hr0, hrε⟩, hrnot⟩ := hne
  have hclop : IsClopen (Metric.ball x r) := by
    refine ⟨?_, Metric.isOpen_ball⟩
    have heq : Metric.ball x r = Metric.closedBall x r := by
      ext y
      simp only [Metric.mem_ball, Metric.mem_closedBall]
      exact ⟨le_of_lt, fun hle ↦ lt_of_le_of_ne hle fun heq ↦ hrnot ⟨y, heq⟩⟩
    rw [heq]; exact Metric.isClosed_closedBall
  exact ⟨Metric.ball x r, ⟨hclop, Metric.mem_ball_self hr0⟩,
    (Metric.ball_subset_ball hrε.le).trans hball⟩

/-- Build a `ℤ`-branching clopen address coding on a nonempty countable metric space without
isolated points. -/
private theorem exists_int_address_coding {X : Type u} [MetricSpace X] [Countable X] [Nonempty X]
    (hnoiso : ∀ x : X, ¬IsOpen ({x} : Set X)) :
    ∃ (addr : X → ℕ → ℤ) (cell : List ℤ → {U : Set X // IsClopen U ∧ U.Nonempty}),
      (∀ x n, x ∈ (cell ((List.range n).map (addr x))).val) ∧
      (∀ x l, x ∈ (cell l).val → (List.range l.length).map (addr x) = l) ∧
      (∀ (n : ℕ) (l : List ℤ), l.length = n + 1 → ∀ x ∈ (cell l).val, ∀ y ∈ (cell l).val,
        dist x y < 1 / (n + 1 : ℝ)) ∧
      Function.Injective addr := by
  classical
  have : ZeroDimensionalSpace X := zeroDimensionalSpace_of_countable_metric
  let Cell := {U : Set X // IsClopen U ∧ U.Nonempty}
  let splitCell : ℕ → Cell → (ℤ → Cell) := fun n c ↦
    let h := exists_int_clopen_partition hnoiso c.property.1 c.property.2
      (show (0 : ℝ) < 1 / (n + 1 : ℝ) by positivity)
    fun i ↦ ⟨h.choose i, h.choose_spec.1 i, h.choose_spec.2.1 i⟩
  have hsplit : ∀ (n : ℕ) (c : Cell),
      (∀ i j, i ≠ j → Disjoint (splitCell n c i).val (splitCell n c j).val) ∧
      (⋃ i, (splitCell n c i).val) = c.val ∧
      (∀ i, ∀ x ∈ (splitCell n c i).val, ∀ y ∈ (splitCell n c i).val,
        dist x y < 1 / (n + 1 : ℝ)) := by
    intro n c
    dsimp only [splitCell]
    have h := (exists_int_clopen_partition hnoiso c.property.1 c.property.2
      (show (0 : ℝ) < 1 / (n + 1 : ℝ) by positivity)).choose_spec
    exact ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩
  let cell : List ℤ → Cell := fun l ↦
    l.foldl (fun (acc : ℕ × Cell) i ↦ (acc.1 + 1, splitCell acc.1 acc.2 i))
      (0, ⟨univ, isClopen_univ, univ_nonempty⟩) |>.2
  have hfold_fst : ∀ (l : List ℤ) (k : ℕ) (c : Cell),
      (l.foldl (fun (acc : ℕ × Cell) i ↦ (acc.1 + 1, splitCell acc.1 acc.2 i)) (k, c)).1 =
      k + l.length := by
    intro l
    induction l with
    | nil => intro k c; simp
    | cons a t ih =>
      intro k c
      simp only [List.foldl_cons, List.length_cons, ih]
      omega
  have hcell_snoc : ∀ (l : List ℤ) (i : ℤ),
      cell (l ++ [i]) = splitCell l.length (cell l) i := by
    intro l i
    dsimp only [cell]
    rw [List.foldl_append, List.foldl_cons, List.foldl_nil]
    have hfst := hfold_fst l 0 ⟨univ, isClopen_univ, univ_nonempty⟩
    simp only [zero_add] at hfst
    rw [hfst]
  have hcell_sub : ∀ (l : List ℤ) (i : ℤ), (cell (l ++ [i])).val ⊆ (cell l).val := by
    intro l i
    rw [hcell_snoc, ← (hsplit l.length (cell l)).2.1]
    exact subset_iUnion _ i
  have hex_word : ∀ (x : X) (n : ℕ), ∃ l : List ℤ, l.length = n ∧ x ∈ (cell l).val := by
    intro x n
    induction n with
    | zero => exact ⟨[], rfl, mem_univ x⟩
    | succ k ih =>
      obtain ⟨l, hlen, hxl⟩ := ih
      rw [← (hsplit l.length (cell l)).2.1] at hxl
      obtain ⟨i, hxi⟩ := mem_iUnion.mp hxl
      exact ⟨l ++ [i], by simp [hlen], (hcell_snoc l i).symm ▸ hxi⟩
  have hword_uniq : ∀ {x : X} {l₁ l₂ : List ℤ},
      l₁.length = l₂.length → x ∈ (cell l₁).val → x ∈ (cell l₂).val → l₁ = l₂ := by
    intro x l₁ l₂ hlen
    induction l₁ using List.reverseRecOn generalizing l₂ with
    | nil =>
      cases l₂ with
      | nil => intro _ _; rfl
      | cons _ _ => simp at hlen
    | append_singleton w₁ a₁ ih =>
      cases l₂ using List.reverseRecOn with
      | nil => simp at hlen
      | append_singleton w₂ a₂ =>
        intro hx1 hx2
        have hwlen : w₁.length = w₂.length := by simp at hlen; omega
        have hw : w₁ = w₂ := ih hwlen (hcell_sub w₁ a₁ hx1) (hcell_sub w₂ a₂ hx2)
        subst hw
        have ha : a₁ = a₂ := by
          by_contra hne
          rw [hcell_snoc] at hx1 hx2
          exact disjoint_left.mp ((hsplit w₁.length (cell w₁)).1 a₁ a₂ hne) hx1 hx2
        rw [ha]
  let word : X → ℕ → List ℤ := fun x n ↦ (hex_word x n).choose
  have hword_len : ∀ x n, (word x n).length = n := fun x n ↦ (hex_word x n).choose_spec.1
  have hword_mem : ∀ x n, x ∈ (cell (word x n)).val := fun x n ↦ (hex_word x n).choose_spec.2
  have hword_succ : ∀ x n, ∃ i : ℤ, word x (n + 1) = word x n ++ [i] := by
    intro x n
    have hxn := hword_mem x n
    rw [← (hsplit (word x n).length (cell (word x n))).2.1] at hxn
    obtain ⟨i, hxi⟩ := mem_iUnion.mp hxn
    refine ⟨i, hword_uniq ?_ (hword_mem x (n + 1)) ((hcell_snoc (word x n) i).symm ▸ hxi)⟩
    simp [hword_len]
  let addr : X → ℕ → ℤ := fun x n ↦ (hword_succ x n).choose
  have hword_eq_pref : ∀ x n, word x n = (List.range n).map (addr x) := by
    intro x n
    induction n with
    | zero => exact List.eq_nil_of_length_eq_zero (hword_len x 0)
    | succ k ih =>
      rw [List.range_succ, List.map_append, List.map_singleton, ← ih]
      exact (hword_succ x k).choose_spec
  have hdiam : ∀ (n : ℕ) (l : List ℤ), l.length = n + 1 →
      ∀ x ∈ (cell l).val, ∀ y ∈ (cell l).val, dist x y < 1 / (n + 1 : ℝ) := by
    intro n l hlen x hx y hy
    cases l using List.reverseRecOn with
    | nil => simp at hlen
    | append_singleton w a =>
      have hwlen : w.length = n := by simp at hlen; omega
      rw [hcell_snoc, hwlen] at hx hy
      exact (hsplit n (cell w)).2.2 a x hx y hy
  have haddr_inj : Function.Injective addr := by
    intro x y hxy
    by_contra hne
    have hpos : 0 < dist x y := dist_pos.mpr hne
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
    have hweq : word x (n + 1) = word y (n + 1) := by
      rw [hword_eq_pref, hword_eq_pref, hxy]
    have hlt := hdiam n (word x (n + 1)) (hword_len x (n + 1)) x (hword_mem x (n + 1))
      y (hweq ▸ hword_mem y (n + 1))
    linarith
  refine ⟨addr, cell, fun x n ↦ hword_eq_pref x n ▸ hword_mem x n,
    fun x l hxl ↦ hword_eq_pref x l.length ▸ hword_uniq (hword_len x l.length)
      (hword_mem x l.length) hxl, hdiam, haddr_inj⟩

/-- Every nonempty countable metrizable space without isolated points is homeomorphic to `ℚ`. -/
theorem nonempty_homeomorph_rat {X : Type u} [TopologicalSpace X] [Countable X]
    [Nonempty X] [MetrizableSpace X] (hnoiso : ∀ x : X, ¬IsOpen ({x} : Set X)) :
    Nonempty (X ≃ₜ ℚ) := by
  classical
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨addr, cell, hpref_mem, hpref_uniq, hdiam, haddr_inj⟩ :=
    exists_int_address_coding hnoiso
  let word : X → ℕ → List ℤ := fun x n ↦ (List.range n).map (addr x)
  have hword_len : ∀ x n, (word x n).length = n := fun x n ↦ by simp [word]
  have hword_mem : ∀ x n, x ∈ (cell (word x n)).val := hpref_mem
  have hword_uniq : ∀ {x : X} {l : List ℤ}, x ∈ (cell l).val → word x l.length = l :=
    fun hxl ↦ hpref_uniq _ _ hxl
  have hword_eq_pref : ∀ x n, word x n = (List.range n).map (addr x) := fun _ _ ↦ rfl
  -- Pull back the lexicographic linear order on `Pi.Lex (· < ·) (fun _ : ℕ ↦ ℤ)` to `X`!
  let φ : X → Lex (ℕ → ℤ) := fun x ↦ toLex (addr x)
  have hφ_inj : Function.Injective φ := fun _ _ h ↦ haddr_inj (toLex.injective h)
  let oX : LinearOrder X := LinearOrder.lift' φ hφ_inj
  let : LinearOrder X := oX
  -- Helper: comparing `x < y` in `oX` via first differing coordinate of `addr`
  have hlt_iff : ∀ x y : X, x < y ↔
      ∃ n : ℕ, (∀ k < n, addr x k = addr y k) ∧ addr x n < addr y n :=
    fun _ _ ↦ Iff.rfl
  -- Verify `DenselyOrdered X`, `NoMinOrder X`, `NoMaxOrder X`
  have hDense : DenselyOrdered X := by
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨n, hpre, hlt⟩ := (hlt_iff x y).mp hxy
    let l := word x (n + 1) ++ [addr x (n + 1) + 1]
    obtain ⟨z, hz⟩ := (cell l).property.2
    have hzw : word z (n + 2) = l := by
      have hlen : l.length = n + 2 := by simp [l, hword_len]
      simpa [hlen] using hword_uniq hz
    have hz_eq : ∀ k ≤ n, addr z k = addr x k := by
      intro k hk
      have h1 := congrArg (fun w : List ℤ ↦ w[k]?) hzw
      rw [hword_eq_pref] at h1
      have hlt_len : k < ((List.range (n + 1)).map (addr x)).length := by simp; omega
      simp only [l, hword_eq_pref, List.getElem?_append_left hlt_len,
        List.getElem?_map, List.getElem?_range (by omega : k < n + 2),
        List.getElem?_range (by omega : k < n + 1), Option.map_some, Option.some.injEq] at h1
      exact h1
    have hz_n1 : addr z (n + 1) = addr x (n + 1) + 1 := by
      have h1 := congrArg (fun w : List ℤ ↦ w[n + 1]?) hzw
      have hL : (word z (n + 2))[n + 1]? = some (addr z (n + 1)) := by
        rw [hword_eq_pref, List.getElem?_map, List.getElem?_range (by omega : n + 1 < n + 2)]
        rfl
      have hR : l[n + 1]? = some (addr x (n + 1) + 1) := by
        dsimp only [l]
        rw [List.getElem?_append_right (by simp [hword_len]), hword_len, Nat.sub_self]
        rfl
      rw [hL, hR] at h1
      exact Option.some.inj h1
    refine ⟨z, (hlt_iff x z).mpr ⟨n + 1, fun k hk ↦ (hz_eq k (by omega)).symm, by omega⟩,
      (hlt_iff z y).mpr ⟨n, fun k hk ↦ (hz_eq k (by omega)).trans (hpre k hk), by
        rw [hz_eq n le_rfl]; exact hlt⟩⟩
  have hNoMin : NoMinOrder X := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨z, hz⟩ := (cell [addr x 0 - 1]).property.2
    have hzw : word z 1 = [addr x 0 - 1] := hword_uniq hz
    have hz0 : addr z 0 = addr x 0 - 1 := by
      have h1 := congrArg (fun w : List ℤ ↦ w[0]?) hzw
      rw [hword_eq_pref] at h1
      simpa using h1
    exact ⟨z, (hlt_iff z x).mpr ⟨0, fun _ h ↦ (Nat.not_lt_zero _ h).elim, by omega⟩⟩
  have hNoMax : NoMaxOrder X := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨z, hz⟩ := (cell [addr x 0 + 1]).property.2
    have hzw : word z 1 = [addr x 0 + 1] := hword_uniq hz
    have hz0 : addr z 0 = addr x 0 + 1 := by
      have h1 := congrArg (fun w : List ℤ ↦ w[0]?) hzw
      rw [hword_eq_pref] at h1
      simpa using h1
    exact ⟨z, (hlt_iff x z).mpr ⟨0, fun _ h ↦ (Nat.not_lt_zero _ h).elim, by omega⟩⟩
  -- Verify `OrderTopology X` = metric topology on `X`!
  have hOrdTop : OrderTopology X := by
    refine ⟨le_antisymm ?_ ?_⟩
    · -- Every order ray `Ioi a` and `Iio a` is open in `X`
      rw [Preorder.topology, le_generateFrom_iff_subset_isOpen]
      rintro U ⟨a, rfl | rfl⟩
      · change IsOpen (Ioi a)
        rw [isOpen_iff_forall_mem_open]
        intro x hax
        obtain ⟨n, hpre, hlt⟩ := (hlt_iff a x).mp hax
        refine ⟨(cell (word x (n + 1))).val, fun z hz ↦ ?_, (cell _).property.1.isOpen,
          hword_mem x (n + 1)⟩
        have hzw : word z (n + 1) = word x (n + 1) := by
          simpa [hword_len] using hword_uniq hz
        have hzeq : ∀ k ≤ n, addr z k = addr x k := by
          intro k hk
          have h1 := congrArg (fun w : List ℤ ↦ w[k]?) hzw
          rw [hword_eq_pref, hword_eq_pref] at h1
          simp only [List.getElem?_map, List.getElem?_range (by omega : k < n + 1),
            Option.map_some, Option.some.injEq] at h1
          exact h1
        exact (hlt_iff a z).mpr ⟨n, fun k hk ↦ (hpre k hk).trans (hzeq k (by omega)).symm,
          by rw [hzeq n le_rfl]; exact hlt⟩
      · change IsOpen (Iio a)
        rw [isOpen_iff_forall_mem_open]
        intro x hxa
        obtain ⟨n, hpre, hlt⟩ := (hlt_iff x a).mp hxa
        refine ⟨(cell (word x (n + 1))).val, fun z hz ↦ ?_, (cell _).property.1.isOpen,
          hword_mem x (n + 1)⟩
        have hzw : word z (n + 1) = word x (n + 1) := by
          simpa [hword_len] using hword_uniq hz
        have hzeq : ∀ k ≤ n, addr z k = addr x k := by
          intro k hk
          have h1 := congrArg (fun w : List ℤ ↦ w[k]?) hzw
          rw [hword_eq_pref, hword_eq_pref] at h1
          simp only [List.getElem?_map, List.getElem?_range (by omega : k < n + 1),
            Option.map_some, Option.some.injEq] at h1
          exact h1
        exact (hlt_iff z a).mpr ⟨n, fun k hk ↦ (hzeq k (by omega)).trans (hpre k hk),
          by rw [hzeq n le_rfl]; exact hlt⟩
    · -- Conversely, every metric open set is order-open: every `cell (word x (n + 1))` contains
      -- an order interval `Ioo z₁ z₂` around `x`!
      let τOrd : TopologicalSpace X := Preorder.topology X
      have hOrd : @OrderTopology X τOrd _ := ⟨rfl⟩
      intro U hUo
      rw [@isOpen_iff_mem_nhds X τOrd]
      intro x hxU
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo x hxU
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      let l₁ := word x (n + 1) ++ [addr x (n + 1) - 1]
      let l₂ := word x (n + 1) ++ [addr x (n + 1) + 1]
      obtain ⟨z₁, hz₁⟩ := (cell l₁).property.2
      obtain ⟨z₂, hz₂⟩ := (cell l₂).property.2
      have hzw₁ : word z₁ (n + 2) = l₁ := by
        have hlen : l₁.length = n + 2 := by simp [l₁, hword_len]
        simpa [hlen] using hword_uniq hz₁
      have hzw₂ : word z₂ (n + 2) = l₂ := by
        have hlen : l₂.length = n + 2 := by simp [l₂, hword_len]
        simpa [hlen] using hword_uniq hz₂
      have hz₁_pre : ∀ k ≤ n, addr z₁ k = addr x k := by
        intro k hk
        have h1 := congrArg (fun w : List ℤ ↦ w[k]?) hzw₁
        rw [hword_eq_pref] at h1
        have hlt_len : k < ((List.range (n + 1)).map (addr x)).length := by simp; omega
        simp only [l₁, hword_eq_pref, List.getElem?_append_left hlt_len,
          List.getElem?_map, List.getElem?_range (by omega : k < n + 2),
          List.getElem?_range (by omega : k < n + 1), Option.map_some, Option.some.injEq] at h1
        exact h1
      have hz₂_pre : ∀ k ≤ n, addr z₂ k = addr x k := by
        intro k hk
        have h1 := congrArg (fun w : List ℤ ↦ w[k]?) hzw₂
        rw [hword_eq_pref] at h1
        have hlt_len : k < ((List.range (n + 1)).map (addr x)).length := by simp; omega
        simp only [l₂, hword_eq_pref, List.getElem?_append_left hlt_len,
          List.getElem?_map, List.getElem?_range (by omega : k < n + 2),
          List.getElem?_range (by omega : k < n + 1), Option.map_some, Option.some.injEq] at h1
        exact h1
      have hz₁_n1 : addr z₁ (n + 1) = addr x (n + 1) - 1 := by
        have h1 := congrArg (fun w : List ℤ ↦ w[n + 1]?) hzw₁
        have hL : (word z₁ (n + 2))[n + 1]? = some (addr z₁ (n + 1)) := by
          rw [hword_eq_pref, List.getElem?_map, List.getElem?_range (by omega : n + 1 < n + 2)]
          rfl
        have hR : l₁[n + 1]? = some (addr x (n + 1) - 1) := by
          dsimp only [l₁]
          rw [List.getElem?_append_right (by simp [hword_len]), hword_len, Nat.sub_self]
          rfl
        rw [hL, hR] at h1
        exact Option.some.inj h1
      have hz₂_n1 : addr z₂ (n + 1) = addr x (n + 1) + 1 := by
        have h1 := congrArg (fun w : List ℤ ↦ w[n + 1]?) hzw₂
        have hL : (word z₂ (n + 2))[n + 1]? = some (addr z₂ (n + 1)) := by
          rw [hword_eq_pref, List.getElem?_map, List.getElem?_range (by omega : n + 1 < n + 2)]
          rfl
        have hR : l₂[n + 1]? = some (addr x (n + 1) + 1) := by
          dsimp only [l₂]
          rw [List.getElem?_append_right (by simp [hword_len]), hword_len, Nat.sub_self]
          rfl
        rw [hL, hR] at h1
        exact Option.some.inj h1
      have hx_mem : x ∈ Ioo z₁ z₂ :=
        ⟨(hlt_iff z₁ x).mpr ⟨n + 1, fun k hk ↦ hz₁_pre k (by omega), by omega⟩,
         (hlt_iff x z₂).mpr ⟨n + 1, fun k hk ↦ (hz₂_pre k (by omega)).symm, by omega⟩⟩
      have hIoo_sub : Ioo z₁ z₂ ⊆ U := by
        intro y ⟨h1y, hy2⟩
        -- Since z₁ < y < z₂ and z₁, z₂ agree with x on all k ≤ n, y must agree with x on all k ≤ n!
        have hy_pre : ∀ k ≤ n, addr y k = addr x k := by
          intro k hk
          induction k using Nat.strong_induction_on with
          | ind k ih =>
            by_contra hne
            rcases lt_or_gt_of_ne hne with hlt | hgt
            · have hy_lt_z1 : y < z₁ :=
                (hlt_iff y z₁).mpr ⟨k,
                  fun j hj ↦ (ih j hj (by omega)).trans (hz₁_pre j (by omega)).symm,
                  by rw [hz₁_pre k hk]; exact hlt⟩
              exact not_lt_of_gt h1y hy_lt_z1
            · have hz2_lt_y : z₂ < y :=
                (hlt_iff z₂ y).mpr ⟨k,
                  fun j hj ↦ (hz₂_pre j (by omega)).trans (ih j hj (by omega)).symm,
                  by rw [hz₂_pre k hk]; exact hgt⟩
              exact not_lt_of_gt hy2 hz2_lt_y
        have hyw : word y (n + 1) = word x (n + 1) := by
          rw [hword_eq_pref, hword_eq_pref, List.map_inj_left]
          intro k hk
          exact hy_pre k (Nat.lt_succ_iff.mp (List.mem_range.mp hk))
        have hdist := hdiam n (word x (n + 1)) (hword_len x (n + 1)) y (hyw ▸ hword_mem y (n + 1))
          x (hword_mem x (n + 1))
        exact hball (Metric.mem_ball.mpr (hdist.trans hn))
      have hIoo_nhds : Ioo z₁ z₂ ∈ @nhds X τOrd x := by
        let : TopologicalSpace X := τOrd
        exact isOpen_Ioo.mem_nhds hx_mem
      exact Filter.mem_of_superset hIoo_nhds hIoo_sub
  obtain ⟨e⟩ := Order.iso_of_countable_dense (α := X) (β := ℚ)
  exact ⟨e.toHomeomorph⟩

/-- Every countable homogeneous non-discrete metrizable space admits a topological group structure
(since it is homeomorphic to `ℚ`). -/
theorem admitsTopologicalGroup_of_countable_homogeneous_metrizable_not_discrete {X : Type u}
    [TopologicalSpace X] [Countable X] [hH : HomogeneousSpace X] [MetrizableSpace X]
    (hnd : ¬DiscreteTopology X) : AdmitsTopologicalGroupStructure X := by
  have hnoiso : ∀ x : X, ¬IsOpen ({x} : Set X) := by
    intro x hxo
    apply hnd
    rw [discreteTopology_iff_isOpen_singleton]
    intro y
    obtain ⟨f, hf⟩ := hH.out x y
    have heq : f '' ({x} : Set X) = {y} := by rw [image_singleton, hf]
    exact heq ▸ f.isOpenMap _ hxo
  have : Nonempty X := by
    by_contra hne
    rw [not_nonempty_iff] at hne
    exact hnd inferInstance
  obtain ⟨e⟩ := nonempty_homeomorph_rat (X := X) hnoiso
  let gX : Group X :=
    { mul := fun a b ↦ e.symm (e a + e b)
      one := e.symm 0
      inv := fun a ↦ e.symm (-e a)
      mul_assoc := fun a b c ↦ by
        change e.symm (e (e.symm (e a + e b)) + e c) = e.symm (e a + e (e.symm (e b + e c)))
        simp [add_assoc]
      one_mul := fun a ↦ by
        change e.symm (e (e.symm 0) + e a) = a
        simp
      mul_one := fun a ↦ by
        change e.symm (e a + e (e.symm 0)) = a
        simp
      inv_mul_cancel := fun a ↦ by
        change e.symm (e (e.symm (-e a)) + e a) = e.symm 0
        simp }
  refine ⟨gX, ?_⟩
  let : Group X := gX
  have hcmul : Continuous (fun p : X × X ↦ p.1 * p.2) :=
    e.symm.continuous.comp ((e.continuous.comp continuous_fst).add
      (e.continuous.comp continuous_snd))
  have hcinv : Continuous (fun a : X ↦ a⁻¹) :=
    e.symm.continuous.comp e.continuous.neg
  exact { continuous_mul := hcmul, continuous_inv := hcinv }

end TopologyByExample.SierpinskiRationals
