/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StringMeasure.Guesses

/-!
# Trees whose exceptions lie in a light set

We consider trees of finite sequences whose `j`-th terms are binary strings of length `(j + 1)²`.
A node of a tree is big if it has at least two successors. A tree is a condition if every node lies
below a big node, if the successors of the other nodes and the missing successors of the big nodes
lie, from some level on, in a set of strings of finite weight in the ground model, and if the
following holds for each point `x l` of a given family. If `l ∈ Y` then almost all big nodes have
the initial segment of `x l` as a successor, and if `l ∉ Y` then the successor of almost all other
nodes is not an initial segment of `x l`.

We show that conditions can be restricted to a node, that the points `x l` with `l ∈ Y` can be
followed at arbitrarily large levels, and that the points `x l` with `l ∉ Y` can be avoided.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight Encodable
open scoped ENNReal

/-- Finite sequences of strings. -/
abbrev Seq := List Str

/-- The length of the strings at level `j`. -/
def len (j : ℕ) : ℕ := (j + 1) * (j + 1)

/-- The length of the strings at a level is primitive recursive. -/
theorem primrec_len : Primrec len :=
  Primrec.nat_mul.comp (Primrec.succ.comp .id) (Primrec.succ.comp .id)

variable {𝒱 𝒩 : Set (Set ℕ)} {ι : Type*} {x : ι → ℕ → Bool} {Y : Set ι} {T T' : Set Seq}
  {s t : Seq} {v w : Str} {l : ι}

/-- The initial segment of the point which is used at the level `j`. -/
def lab (y : ℕ → Bool) (j : ℕ) : Str := seg y (len j)

/-- The length of the initial segment used at a level. -/
theorem length_lab (y : ℕ → Bool) (j : ℕ) : (lab y j).length = len j := length_seg ..

/-- The sets of strings of finite weight in the family `𝒱`. -/
def Small (𝒱 : Set (Set ℕ)) (S : Set Str) : Prop := (Ar 𝒱 fun s ↦ s ∈ S) ∧ weight S ≠ ∞

/-- The node `s` has at least two successors. -/
def Big (T : Set Seq) (s : Seq) : Prop := ∃ v w : Str, ¬ v = w ∧ s ++ [v] ∈ T ∧ s ++ [w] ∈ T

/-- The successors of the nodes which are not big, and the missing successors of the big nodes, lie
in `S` from the level `n` on. -/
def Within (T : Set Seq) (S : Set Str) (n : ℕ) : Prop := ∀ s ∈ T, n ≤ s.length → ∀ v : Str,
  (¬ Big T s → s ++ [v] ∈ T → v ∈ S) ∧ (Big T s → v.length = len s.length → s ++ [v] ∉ T → v ∈ S)

/-- The conditions of the forcing which codes the set `Y`. -/
structure IsCond (𝒱 : Set (Set ℕ)) (x : ι → ℕ → Bool) (Y : Set ι) (T : Set Seq) : Prop where
  root : [] ∈ T
  tree : ∀ s v, s ++ [v] ∈ T → s ∈ T ∧ v.length = len s.length
  big : ∀ s ∈ T, ∃ t ∈ T, s <+: t ∧ Big T t
  small : ∃ S, Small 𝒱 S ∧ ∃ n, Within T S n
  off : ∀ l, l ∉ Y → ∃ n : ℕ, ∀ s ∈ T, n ≤ s.length → ¬ Big T s → s ++ [lab (x l) s.length] ∉ T
  on : ∀ l, l ∈ Y → ∃ n : ℕ, ∀ s ∈ T, n ≤ s.length → Big T s → s ++ [lab (x l) s.length] ∈ T

/-! ### Light sets -/

/-- The union of two light sets is light. -/
theorem Small.union {S S' : Set Str} (h𝒱 : ArithClosed 𝒱) (h : Small 𝒱 S) (h' : Small 𝒱 S') :
    Small 𝒱 (S ∪ S') := by
  refine ⟨?_, ne_top_of_le_ne_top (ENNReal.add_ne_top.mpr ⟨h.2, h'.2⟩) (weight_union_le _ _)⟩
  have h1 := h.1
  have h2 := h'.1
  simp only [Set.mem_union]
  arith h𝒱 [h1, h2]

/-- The empty set is light. -/
theorem small_empty (h𝒱 : ArithClosed 𝒱) : Small 𝒱 ∅ := by
  refine ⟨?_, by simp [weight]⟩
  have : Ar 𝒱 fun s : Str ↦ s.length < 0 := by arith h𝒱
  exact this.of_iff fun s ↦ by simp

/-- The weight of a single string. -/
theorem weight_singleton (v : Str) : weight {v} = 2⁻¹ ^ v.length := by
  unfold weight
  rw [tsum_eq_single v fun s hs ↦ Set.indicator_of_notMem (by simpa using hs) _,
    Set.indicator_of_mem (by simp)]

/-- The initial segments of a point form a set of finite weight. -/
theorem small_segs (h𝒱 : ArithClosed 𝒱) {y : ℕ → Bool} (hy : Ar 𝒱 fun i ↦ y i = true) :
    Small 𝒱 {s | s = seg y s.length} := by
  constructor
  · have : Ar 𝒱 fun s : Str ↦ ∀ i : ℕ, i < s.length → (s[i]? = some true ∧ y i = true) ∨
        (s[i]? = some false ∧ ¬ y i = true) := by arith h𝒱 [hy]
    refine this.of_iff fun s ↦ ?_
    constructor
    · refine fun h ↦ List.ext_getElem? fun i ↦ ?_
      by_cases hi : i < s.length
      · have := h i hi
        simp only [seg, List.getElem?_map, List.getElem?_range hi, Option.map_some]
        cases hy : y i <;> simp_all
      · rw [List.getElem?_eq_none (by omega), List.getElem?_eq_none (by simpa using hi)]
    · intro (h : s = seg y s.length) i hi
      rw [h]
      cases hy : y i <;> simp [seg, List.getElem?_range hi, hy]
  · have h1 : {s | s = seg y s.length} ⊆ ⋃ k, {seg y k} := fun s hs ↦
      Set.mem_iUnion.mpr ⟨_, hs⟩
    have h2 (k : ℕ) : weight {seg y k} = 2⁻¹ ^ k := by rw [weight_singleton, length_seg]
    refine ne_top_of_le_ne_top (b := (∑' n : ℕ, 2⁻¹ ^ (n + (0 + 1))) * 2) (by
      rw [tsum_pow_add]
      simp) ((weight_mono h1).trans ((weight_iUnion_le _).trans (le_of_eq ?_)))
    rw [← ENNReal.tsum_mul_right]
    refine tsum_congr fun k ↦ ?_
    rw [h2, zero_add, pow_succ, mul_assoc, ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]

/-- A set of finite weight contains at most a small part of almost all levels. -/
theorem exists_level {S : Set Str} (hS : weight S ≠ ∞) (e : ℕ) :
    ∃ n : ℕ, ∀ L, n ≤ L → weight {v | v ∈ S ∧ v.length = L} ≤ 2⁻¹ ^ e := by
  obtain ⟨n, hn⟩ := exists_tail_le hS e
  refine ⟨n, fun L hL ↦ (weight_mono fun v hv ↦ ?_).trans hn⟩
  exact ⟨hv.1, hv.2.symm ▸ hL⟩

/-- The strings at a level are longer than the number of the level. -/
theorem le_len (j : ℕ) : j < len j := by
  unfold len
  nlinarith

/-- A light set misses at least two strings of a given length. -/
theorem exists_two {A : Set Str} {L : ℕ} (hL : 2 ≤ L)
    (hA : weight {v | v ∈ A ∧ v.length = L} ≤ 2⁻¹ ^ 2) (u : Str) :
    ∃ v w : Str, ¬ v = w ∧ (v.length = L ∧ v ∉ A ∧ v ≠ u) ∧ (w.length = L ∧ w ∉ A ∧ w ≠ u) := by
  by_contra! hc
  have hs (v : Str) : weight {s | s = v ∧ s.length = L} ≤ 2⁻¹ ^ 2 := by
    by_cases hv : v.length = L
    · have hv' : {s | s = v ∧ s.length = L} ⊆ {v} := by
        rintro s ⟨h, -⟩
        exact h
      refine (weight_mono hv').trans ?_
      rw [weight_singleton, hv]
      exact pow_le_pow_of_le_one zero_le (by simp) hL
    · have : {s | s = v ∧ s.length = L} = ∅ := Set.eq_empty_of_forall_notMem fun s hs ↦
        hv (hs.1 ▸ hs.2)
      simp [this, weight]
  obtain ⟨v₀, hv₀⟩ : ∃ v₀, {s : Str | s.length = L} ⊆ {v | v ∈ A ∧ v.length = L} ∪
      ({s | s = u ∧ s.length = L} ∪ {s | s = v₀ ∧ s.length = L}) := by
    by_cases h : ∃ v : Str, v.length = L ∧ v ∉ A ∧ v ≠ u
    · obtain ⟨v, hv⟩ := h
      refine ⟨v, fun w hw ↦ ?_⟩
      by_cases h1 : w ∈ A
      · exact .inl ⟨h1, hw⟩
      · by_cases h2 : w = u
        · exact .inr (.inl ⟨h2, hw⟩)
        · refine .inr (.inr ⟨?_, hw⟩)
          by_contra h3
          exact h2 (hc v w (Ne.symm h3) hv hw h1)
    · push Not at h
      refine ⟨[], fun w hw ↦ ?_⟩
      by_cases h1 : w ∈ A
      · exact .inl ⟨h1, hw⟩
      · exact .inr (.inl ⟨h w hw h1, hw⟩)
  have h1 := (weight_level L).symm.le.trans ((weight_mono hv₀).trans ((weight_union_le _ _).trans
    (add_le_add hA ((weight_union_le _ _).trans (add_le_add (hs u) (hs v₀))))))
  have h2 : (2⁻¹ : ℝ≥0∞) ^ 2 + (2⁻¹ ^ 2 + 2⁻¹ ^ 2) < 1 := by
    have h3 : (2⁻¹ : ℝ≥0∞) ^ 2 + 2⁻¹ ^ 2 = 2⁻¹ := by
      rw [pow_two, ← mul_add, ENNReal.inv_two_add_inv_two, mul_one]
    have h4 : (2⁻¹ : ℝ≥0∞) ^ 2 < 2⁻¹ := by
      have h5 : (2⁻¹ : ℝ≥0∞) ^ 2 ≠ ∞ := ENNReal.pow_ne_top (by simp)
      have h6 : (2⁻¹ : ℝ≥0∞) ^ 2 ≠ 0 := pow_ne_zero _ (by simp)
      exact (ENNReal.lt_add_right h5 h6).trans_eq h3
    rw [h3]
    calc (2⁻¹ : ℝ≥0∞) ^ 2 + 2⁻¹ < 2⁻¹ + 2⁻¹ := ENNReal.add_lt_add_right (by simp) h4
      _ = 1 := ENNReal.inv_two_add_inv_two
  exact absurd h1 (not_le.mpr h2)

namespace IsCond

/-- Trees are closed under initial segments. -/
theorem mem_of_prefix (h : IsCond 𝒱 x Y T) (ht : t ∈ T) (hs : s <+: t) : s ∈ T := by
  obtain ⟨r, rfl⟩ := hs
  induction r using List.reverseRecOn with
  | nil => simpa using ht
  | append_singleton r v ih => exact ih (h.tree _ v (by simpa using ht)).1

/-- The terms of the nodes have the right length. -/
theorem length_get (h : IsCond 𝒱 x Y T) (ht : t ∈ T) {i : ℕ} (hv : t[i]? = some v) :
    v.length = len i := by
  obtain ⟨hi, hv⟩ := List.getElem?_eq_some_iff.mp hv
  have h1 : t.take i ++ [v] <+: t := by
    rw [← hv, List.take_append_getElem]
    exact List.take_prefix ..
  have := (h.tree _ _ (h.mem_of_prefix ht h1)).2
  simpa [Nat.min_eq_left hi.le] using this

/-- There are nodes of arbitrary length above each node. -/
theorem exists_length (h : IsCond 𝒱 x Y T) (hs : s ∈ T) (n : ℕ) :
    ∃ t ∈ T, s <+: t ∧ n ≤ t.length := by
  induction n with
  | zero => exact ⟨s, hs, List.prefix_rfl, Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨t, ht, hst, hl⟩ := ih
    obtain ⟨r, -, htr, v, -, -, hv, -⟩ := h.big t ht
    refine ⟨_, hv, hst.trans (htr.trans (List.prefix_append ..)), ?_⟩
    have := htr.length_le
    simp
    omega

/-- There are big nodes of arbitrary length above each node. -/
theorem exists_big (h : IsCond 𝒱 x Y T) (hs : s ∈ T) (n : ℕ) :
    ∃ t ∈ T, s <+: t ∧ n ≤ t.length ∧ Big T t := by
  obtain ⟨t, ht, hst, hl⟩ := h.exists_length hs n
  obtain ⟨r, hr, htr, hb⟩ := h.big t ht
  exact ⟨r, hr, hst.trans htr, hl.trans htr.length_le, hb⟩

end IsCond

/-- The nodes comparable with `s`. -/
def restrict (T : Set Seq) (s : Seq) : Set Seq := {t | t ∈ T ∧ (t <+: s ∨ s <+: t)}

/-- The restriction is a subset. -/
theorem restrict_subset : restrict T s ⊆ T := fun _ h ↦ h.1

/-- Above `s` the restriction does not change the successors. -/
theorem append_mem_restrict (h : s <+: t) : t ++ [v] ∈ restrict T s ↔ t ++ [v] ∈ T :=
  and_iff_left (.inr (h.trans (List.prefix_append ..)))

/-- Above `s` the restriction does not change the big nodes. -/
theorem big_restrict (h : s <+: t) : Big (restrict T s) t ↔ Big T t := by
  simp only [Big, append_mem_restrict h]

/-- Nodes of the restriction which are as long as `s` lie above `s`. -/
theorem le_of_mem_restrict (h : t ∈ restrict T s) (hl : s.length ≤ t.length) : s <+: t := by
  rcases h.2 with h | h
  · rw [h.eq_of_length (le_antisymm h.length_le hl)]
  · exact h

/-- **Conditions can be restricted to a node.** -/
theorem IsCond.restrict (h : IsCond 𝒱 x Y T) (hs : s ∈ T) :
    IsCond 𝒱 x Y (RandomGuess.restrict T s) := by
  refine ⟨⟨h.root, .inl List.nil_prefix⟩, fun t v ht ↦ ⟨⟨(h.tree _ _ ht.1).1, ?_⟩,
    (h.tree _ _ ht.1).2⟩, fun t ht ↦ ?_, ?_, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
  · rcases ht.2 with h | h
    · exact .inl ((List.prefix_append ..).trans h)
    · exact List.prefix_or_prefix_of_prefix (List.prefix_append ..) h
  · obtain ⟨u, hu, htu, hsu⟩ : ∃ u ∈ T, t <+: u ∧ s <+: u := by
      rcases ht.2 with h | h
      · exact ⟨s, hs, h, List.prefix_rfl⟩
      · exact ⟨t, ht.1, List.prefix_rfl, h⟩
    obtain ⟨r, hr, hur, hb⟩ := h.big u hu
    exact ⟨r, ⟨hr, .inr (hsu.trans hur)⟩, htu.trans hur, (big_restrict (hsu.trans hur)).mpr hb⟩
  · obtain ⟨S, hS, n, hn⟩ := h.small
    refine ⟨S, hS, max n s.length, fun t ht hl v ↦ ?_⟩
    have hst := le_of_mem_restrict ht (le_trans (le_max_right _ _) hl)
    rw [append_mem_restrict hst, big_restrict hst]
    exact hn t ht.1 (le_trans (le_max_left _ _) hl) v
  · obtain ⟨n, hn⟩ := h.off l hl
    refine ⟨max n s.length, fun t ht hl ↦ ?_⟩
    have hst := le_of_mem_restrict ht (le_trans (le_max_right _ _) hl)
    rw [append_mem_restrict hst, big_restrict hst]
    exact hn t ht.1 (le_trans (le_max_left _ _) hl)
  · obtain ⟨n, hn⟩ := h.on l hl
    refine ⟨max n s.length, fun t ht hl ↦ ?_⟩
    have hst := le_of_mem_restrict ht (le_trans (le_max_right _ _) hl)
    rw [append_mem_restrict hst, big_restrict hst]
    exact hn t ht.1 (le_trans (le_max_left _ _) hl)

/-- **The points with index in `Y` can be followed at arbitrarily large levels.** -/
theorem IsCond.exists_hit (h : IsCond 𝒱 x Y T) (hl : l ∈ Y) (hs : s ∈ T) (n : ℕ) :
    ∃ t, s <+: t ∧ n ≤ t.length ∧ t ++ [lab (x l) t.length] ∈ T := by
  obtain ⟨m, hm⟩ := h.on l hl
  obtain ⟨t, ht, hst, hlt, hb⟩ := h.exists_big hs (max n m)
  exact ⟨t, hst, le_trans (le_max_left _ _) hlt, hm t ht (le_trans (le_max_right _ _) hlt) hb⟩

/-- The nodes which do not follow the point `y` from the level `n` on. -/
def avoid (T : Set Seq) (y : ℕ → Bool) (n : ℕ) : Set Seq :=
  {t | t ∈ T ∧ ∀ i : ℕ, n ≤ i → ¬ t[i]? = some (lab y i)}

/-- The successors in the subtree of the nodes which avoid a point. -/
theorem append_mem_avoid {y : ℕ → Bool} {n : ℕ} (hs : s ∈ avoid T y n) (hn : n ≤ s.length) :
    s ++ [v] ∈ avoid T y n ↔ s ++ [v] ∈ T ∧ v ≠ lab y s.length := by
  refine and_congr_right fun _ ↦ ⟨fun h he ↦ h _ hn (by simp [he]), fun h i hi ↦ ?_⟩
  rcases Nat.lt_trichotomy i s.length with h1 | rfl | h1
  · rw [List.getElem?_append_left h1]
    exact hs.2 i hi
  · simpa using h
  · rw [List.getElem?_eq_none (by simp; omega)]
    simp

/-- **The points with index outside `Y` can be avoided.** This is possible from each large
level on. -/
theorem IsCond.exists_avoid (h𝒱 : ArithClosed 𝒱) (hx : ∀ l, Ar 𝒱 fun i ↦ x l i = true)
    (hinj : Function.Injective x) (h : IsCond 𝒱 x Y T) (hl : l ∉ Y) :
    ∃ n₀ : ℕ, ∀ n ≥ n₀, IsCond 𝒱 x Y (avoid T (x l) n) := by
  obtain ⟨S, hS, m, hm⟩ := h.small
  obtain ⟨e, he⟩ := exists_level hS.2 2
  obtain ⟨a, ha⟩ := h.off l hl
  refine ⟨m + e + a + 1, fun n hn ↦ ?_⟩
  -- the big nodes stay big
  have hbig {s : Seq} (hs : s ∈ avoid T (x l) n) (hns : n ≤ s.length) (hb : Big T s) :
      Big (avoid T (x l) n) s := by
    have h1 := le_len s.length
    obtain ⟨v, w, hvw, ⟨hv, hvS, hvx⟩, hw, hwS, hwx⟩ :=
      exists_two (A := S) (L := len s.length) (by omega) (he _ (by omega)) (lab (x l) s.length)
    have key {v : Str} (hv : v.length = len s.length) (hvS : v ∉ S) : s ++ [v] ∈ T := by
      by_contra hc
      exact hvS ((hm s hs.1 (by omega) v).2 hb hv hc)
    exact ⟨v, w, hvw, (append_mem_avoid hs hns).mpr ⟨key hv hvS, hvx⟩,
      (append_mem_avoid hs hns).mpr ⟨key hw hwS, hwx⟩⟩
  have hbig' {s : Seq} (hb : Big (avoid T (x l) n) s) : Big T s := by
    obtain ⟨v, w, hvw, hv, hw⟩ := hb
    exact ⟨v, w, hvw, hv.1, hw.1⟩
  have hiff {s : Seq} (hs : s ∈ avoid T (x l) n) (hns : n ≤ s.length) :
      Big (avoid T (x l) n) s ↔ Big T s := ⟨hbig', hbig hs hns⟩
  -- a node below `n` belongs to the set
  have hlow {s : Seq} (hs : s ∈ T) (hns : s.length ≤ n) : s ∈ avoid T (x l) n :=
    ⟨hs, fun i hi ↦ by rw [List.getElem?_eq_none (by omega)]; simp⟩
  -- each node has an extension of length one
  have hstep {s : Seq} (hs : s ∈ avoid T (x l) n) : ∃ v, s ++ [v] ∈ avoid T (x l) n := by
    obtain ⟨r, hr, hsr, v, -, -, hv, -⟩ := h.big s hs.1
    obtain ⟨u, hu⟩ : s <+: r ++ [v] := hsr.trans (List.prefix_append ..)
    cases u with
    | nil =>
      have h1 := hsr.length_le
      have h2 := congrArg List.length hu
      simp at h2
      omega
    | cons w u =>
      have hw : s ++ [w] ∈ T := h.mem_of_prefix hv ⟨u, by simpa using hu⟩
      by_cases hns : n ≤ s.length
      · by_cases hb : Big T s
        · obtain ⟨v, -, -, hv, -⟩ := hbig hs hns hb
          exact ⟨v, hv⟩
        · refine ⟨w, (append_mem_avoid hs hns).mpr ⟨hw, fun he ↦ ?_⟩⟩
          exact ha s hs.1 (by omega) hb (he ▸ hw)
      · exact ⟨w, hlow hw (by simp; omega)⟩
  refine ⟨hlow h.root (Nat.zero_le _), fun s v hs ↦ ⟨⟨(h.tree _ _ hs.1).1, fun i hi hc ↦ ?_⟩,
    (h.tree _ _ hs.1).2⟩, fun s hs ↦ ?_, ?_, fun l' hl' ↦ ?_, fun l' hl' ↦ ?_⟩
  · have h1 := (List.getElem?_eq_some_iff.mp hc).1
    exact hs.2 i hi (by rw [List.getElem?_append_left h1]; exact hc)
  · -- follow nodes which are not big until a big node is reached
    obtain ⟨r₀, hr₀, hsr₀, hnr₀⟩ : ∃ r ∈ avoid T (x l) n, s <+: r ∧ n ≤ r.length := by
      have key (k : ℕ) : ∃ r ∈ avoid T (x l) n, s <+: r ∧ k ≤ r.length := by
        induction k with
        | zero => exact ⟨s, hs, List.prefix_rfl, Nat.zero_le _⟩
        | succ k ih =>
          obtain ⟨r, hr, hsr, hk⟩ := ih
          obtain ⟨v, hv⟩ := hstep hr
          exact ⟨_, hv, hsr.trans (List.prefix_append ..), by simp; omega⟩
      exact key n
    obtain ⟨r, hr, ⟨u, rfl⟩, hb⟩ := h.big r₀ hr₀.1
    have key (u₁ u₂ : Seq) (hu : r₀ ++ u₁ ++ u₂ ∈ T) (hb : Big T (r₀ ++ u₁ ++ u₂))
        (h1 : r₀ ++ u₁ ∈ avoid T (x l) n) : ∃ t ∈ avoid T (x l) n, r₀ <+: t ∧ Big T t := by
      induction u₂ generalizing u₁ with
      | nil => exact ⟨_, h1, List.prefix_append .., by simpa using hb⟩
      | cons w u₂ ih =>
        by_cases hb1 : Big T (r₀ ++ u₁)
        · exact ⟨_, h1, List.prefix_append .., hb1⟩
        · have hw : r₀ ++ u₁ ++ [w] ∈ T := h.mem_of_prefix hu ⟨u₂, by simp⟩
          have hln : n ≤ (r₀ ++ u₁).length := by simp; omega
          refine ih (u₁ ++ [w]) (by simpa using hu) (by simpa using hb) ?_
          rw [← List.append_assoc]
          refine (append_mem_avoid h1 hln).mpr ⟨hw, fun he ↦ ?_⟩
          exact ha _ h1.1 (by omega) hb1 (he ▸ hw)
    obtain ⟨t, ht, hrt, hbt⟩ := key [] u (by simpa using hr) (by simpa using hb)
      (by simpa using hr₀)
    exact ⟨t, ht, hsr₀.trans hrt, hbig ht (hnr₀.trans hrt.length_le) hbt⟩
  · refine ⟨_, hS.union h𝒱 (small_segs h𝒱 (hx l)), n, fun s hs hns v ↦ ?_⟩
    rw [append_mem_avoid hs hns, hiff hs hns]
    refine ⟨fun hb hv ↦ .inl ((hm s hs.1 (by omega) v).1 hb hv.1), fun hb hv hc ↦ ?_⟩
    by_cases hvT : s ++ [v] ∈ T
    · refine .inr ?_
      have : v = lab (x l) s.length := by
        by_contra he
        exact hc ⟨hvT, he⟩
      change v = seg _ _
      rw [hv]
      exact this
    · exact .inl ((hm s hs.1 (by omega) v).2 hb hv hvT)
  · obtain ⟨b, hb⟩ := h.off l' hl'
    refine ⟨n + b, fun s hs hns ↦ ?_⟩
    rw [append_mem_avoid hs (by omega), hiff hs (by omega)]
    exact fun h1 h2 ↦ hb s hs.1 (by omega) h1 h2.1
  · -- a point with index in `Y` differs from the point `x l` almost everywhere
    obtain ⟨b, hb⟩ := h.on l' hl'
    have hne : x l' ≠ x l := fun he ↦ hl (hinj he ▸ hl')
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hne
    refine ⟨n + b + k, fun s hs hns hbs ↦ (append_mem_avoid hs (by omega)).mpr
      ⟨hb s hs.1 (by omega) (hbig' hbs), fun he ↦ hk ?_⟩⟩
    have h1 : k < len s.length := lt_of_le_of_lt (by omega) (le_len s.length)
    have h2 := congrArg (fun u : Str ↦ u[k]?) he
    simpa [lab, seg, List.getElem?_range h1] using h2

/-! ### The coding -/

/-- All nodes are comparable with the node `s`. -/
def Stem (T : Set Seq) (s : Seq) : Prop := s ∈ T ∧ ∀ t ∈ T, t <+: s ∨ s <+: t

/-- The restriction to a node has this node as a stem. -/
theorem stem_restrict (hs : s ∈ T) : Stem (restrict T s) s :=
  ⟨⟨hs, .inl List.prefix_rfl⟩, fun _ h ↦ h.2⟩

/-- The pairs of a level and the term at this level of the branch given by a set of trees. -/
def branch (𝒢 : Set (Set Seq)) : Set (ℕ × Str) :=
  {p | ∃ T ∈ 𝒢, ∃ s : Seq, Stem T s ∧ s[p.1]? = some p.2}

/-- **The branch given by a filter codes the set `Y`.** The hypotheses `hit` and `miss` follow from
genericity by `IsCond.exists_hit` and `IsCond.exists_avoid`. -/
theorem mem_iff_branch {𝒢 : Set (Set Seq)} (hc : ∀ T ∈ 𝒢, IsCond 𝒱 x Y T)
    (hd : ∀ T ∈ 𝒢, ∀ T' ∈ 𝒢, ∃ R ∈ 𝒢, R ⊆ T ∧ R ⊆ T')
    (hit : ∀ l ∈ Y, ∀ n : ℕ, ∃ T ∈ 𝒢, ∃ t : Seq, n ≤ t.length ∧ Stem T (t ++ [lab (x l) t.length]))
    (miss : ∀ l, l ∉ Y → ∃ T ∈ 𝒢, ∃ n : ℕ, T ⊆ avoid T (x l) n) (l : ι) :
    l ∈ Y ↔ ∀ n : ℕ, ∃ j ≥ n, (j, lab (x l) j) ∈ branch 𝒢 := by
  refine ⟨fun hl n ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨T, hT, t, hn, hs⟩ := hit l hl n
    exact ⟨t.length, hn, T, hT, _, hs, by simp⟩
  · by_contra hl
    obtain ⟨T, hT, n, hn⟩ := miss l hl
    obtain ⟨j, hj, T', hT', s, hs, hsj⟩ := h n
    obtain ⟨R, hR, hRT, hRT'⟩ := hd T hT T' hT'
    obtain ⟨t, ht, -, hlt⟩ := (hc R hR).exists_length (hc R hR).root s.length
    have hst : s <+: t := by
      rcases hs.2 t (hRT' ht) with h | h
      · rw [h.eq_of_length (le_antisymm h.length_le hlt)]
      · exact h
    obtain ⟨r, rfl⟩ := hst
    refine (hn (hRT ht)).2 j hj ?_
    rwa [List.getElem?_append_left (List.getElem?_eq_some_iff.mp hsj).1]

end TopologyByExample.Forcing.RandomGuess
