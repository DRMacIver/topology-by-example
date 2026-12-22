/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.CodedProperties
public import TopologyByExample.Theorems.PseudocircleRetractions

/-!
# Infinitely many independent loops in the coded space

For each top point there is a retraction onto a four-point circle which sends only that point
to one of the two open points. Every point has a neighbourhood containing at most one member of a
suitable infinite family of top points, so the fundamental group is not finitely generated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open CategoryTheory Function Set Topology TopologicalSpace Filter
open scoped symmDiff

namespace TopologyByExample.FiniteSubsetOrder.Coded

variable {I : Type} [LinearOrder I] [Coding I]

open Pseudocircle

/-- The retraction determined by a top point and a pair of indices below it. -/
noncomputable def retract (y c : Subsets I) : Coded I → Pseudocircle
  | isolated _ => b₁
  | ordered q => by
    classical
    exact if q = ⟨y, 3⟩ then b₀ else if q = ⟨y ∆ c, 0⟩ then a₀ else if q ≤ ⟨y, 3⟩ then a₁ else b₁

omit [Coding I] in
/-- The retraction preserves the order. -/
theorem retract_mono {y c : Subsets I} (hc : IsPair c) {p q : Point I} (h : p ≤ q) :
    retract y c (ordered p) ≤ retract y c (ordered q) := by
  classical
  rcases h.eq_or_lt with rfl | hlt
  · exact le_rfl
  have hp3 : p ≠ ⟨y, 3⟩ := by
    rintro rfl
    exact absurd (Point.level_lt hlt) (not_lt_of_ge (Fin.le_last _))
  have hq0 : q ≠ ⟨y ∆ c, 0⟩ := by
    rintro rfl
    exact absurd (Point.level_lt hlt) (Fin.not_lt_zero _)
  by_cases hq3 : q = ⟨y, 3⟩
  · have hpq : p ≤ ⟨y, 3⟩ := hq3 ▸ h
    have hc3 : (⟨y ∆ c, 0⟩ : Point I) ≠ ⟨y, 3⟩ := fun h ↦
      absurd (congrArg Point.level h) (show (0 : Fin 4) ≠ 3 by decide)
    by_cases hp0 : p = ⟨y ∆ c, 0⟩
    · simp only [retract, hp0, hq3, hc3, ite_true, ite_false]
      decide
    · simp only [retract, hp3, hp0, hq3, hpq, ite_true, ite_false]
      decide
  by_cases hq : q ≤ ⟨y, 3⟩
  · have hpq : p ≤ ⟨y, 3⟩ := h.trans hq
    have hp0 : p ≠ ⟨y ∆ c, 0⟩ := by
      rintro rfl
      have hqlt := hq.lt_of_ne hq3
      obtain ⟨i, j, -, rfl⟩ := hc
      have h1 := Point.link_of_le h
      have h2 := Point.link_of_le hq
      have hl1 := Point.level_lt hlt
      have hl2 := Point.level_lt hqlt
      have hsum : ((y ∆ {Sum.inl i, Sum.inr j}) ∆ q.set) ∆ (q.set ∆ y) =
          ({Sum.inl i, Sum.inr j} : Subsets I) := by
        rw [symmDiff_assoc, symmDiff_left_cancel', symmDiff_comm y, symmDiff_assoc,
          symmDiff_self, symmDiff_bot]
      have hi : (Sum.inl i : I ⊕ I) ∈ ({Sum.inl i, Sum.inr j} : Subsets I) := by simp
      have hj : (Sum.inr j : I ⊕ I) ∈ ({Sum.inl i, Sum.inr j} : Subsets I) := by simp
      generalize (y ∆ {Sum.inl i, Sum.inr j}) ∆ q.set = s at h1 hsum
      generalize q.set ∆ y = t at h2 hsum
      have h0 : s = ∅ ∨ t = ∅ := by
        by_contra! hne
        simp only [Link, hne.1.ne_empty, hne.2.ne_empty, false_or] at h1 h2
        simp only at hl1 hl2
        omega
      have hpair (d : Subsets I) (hd : d = {Sum.inl i, Sum.inr j}) (a b : Fin 4)
          (hl : Link a b d) : a = 0 ∧ b = 3 := by
        subst hd
        rcases hl with h | ⟨-, -, k, h⟩ | ⟨-, -, k, h⟩ | ⟨h, h', -⟩
        · simp at h
        · rw [h] at hj; simp at hj
        · rw [h] at hi; simp at hi
        · exact ⟨h, h'⟩
      rcases h0 with rfl | rfl
      · have := hpair t (by simpa [← Finset.bot_eq_empty] using hsum) _ _ h2
        simp only at hl1 this
        omega
      · have := hpair s (by simpa [← Finset.bot_eq_empty] using hsum) _ _ h1
        simp only at hl2 this
        omega
    simp only [retract, hp3, hp0, hq3, hq0, hpq, hq, ite_true, ite_false]
    exact le_rfl
  · simp only [retract, hp3, hq3, hq0, hq, ite_false]
    split_ifs <;> decide

omit [Coding I] in
private theorem retract_zero {y c : Subsets I} (x : Subsets I) :
    retract y c (ordered ⟨x, 0⟩) ≠ b₀ := by
  classical
  have : (⟨x, 0⟩ : Point I) ≠ ⟨y, 3⟩ := fun h ↦
    absurd (congrArg Point.level h) (show (0 : Fin 4) ≠ 3 by decide)
  simp only [retract, this, ite_false]
  split_ifs <;> decide

/-- These maps are continuous. -/
theorem continuous_retract {y c : Subsets I} (hc : IsPair c) : Continuous (retract y c) := by
  classical
  refine ⟨fun U hU ↦ ?_⟩
  have hup := Pseudocircle.isOpen_iff.mp hU
  refine ⟨fun p q h hp ↦ hup (retract_mono hc h) hp, fun x hx ↦ ?_, fun g hg ↦ ?_⟩
  · have hx3 (x : Subsets I) : (⟨x, 0⟩ : Point I) ≠ ⟨y, 3⟩ := fun h ↦
      absurd (congrArg Point.level h) (show (0 : Fin 4) ≠ 3 by decide)
    have hval (x : Subsets I) : retract y c (ordered ⟨x, 0⟩) =
        if x = y ∆ c then a₀ else if (⟨x, 0⟩ : Point I) ≤ ⟨y, 3⟩ then a₁ else b₁ := by
      simp [retract, hx3 x, Point.ext_iff]
    refine ⟨{n | Sum.inr n ∈ x ∆ y} ∪ {n | Sum.inr n ∈ c}, small_of_finite
      ((finite_right _).union (finite_right _)), fun z hz hn ↦ hup ?_ hx⟩
    have hsub : x ∆ y ⊆ z ∆ y := symmDiff_subset_of_agree hz fun n h ↦ hn n (Or.inl h)
    rw [hval, hval]
    obtain ⟨i, j, hij, rfl⟩ := hc
    have hmem (w : Subsets I) : Sum.inl i ∈ w ∆ y → Sum.inr j ∈ w ∆ y →
        (⟨w, 0⟩ : Point I) ≤ ⟨y, 3⟩ → w = y ∆ {Sum.inl i, Sum.inr j} := by
      intro h1 h2 h3
      rw [← (zero_le_iff.mp h3).eq_pair h1 h2, symmDiff_comm w, symmDiff_left_cancel']
    have hagi : Sum.inl i ∈ z ∆ y ↔ Sum.inl i ∈ x ∆ y := by
      simp only [Finset.mem_symmDiff, hz i]
    have hagj : Sum.inr j ∈ z ∆ y ↔ Sum.inr j ∈ x ∆ y := by
      simp only [Finset.mem_symmDiff, hn j (Or.inr (by simp))]
    have hcc : (y ∆ {Sum.inl i, Sum.inr j}) ∆ y = ({Sum.inl i, Sum.inr j} : Subsets I) := by
      rw [symmDiff_comm, symmDiff_left_cancel']
    have hple : (⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ : Point I) ≤ ⟨y, 3⟩ :=
      zero_le_iff.mpr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, i, j, hij, hcc⟩)))
    by_cases h1 : x = y ∆ {Sum.inl i, Sum.inr j}
    · have hxi : Sum.inl i ∈ x ∆ y := by rw [h1, hcc]; simp
      have hxj : Sum.inr j ∈ x ∆ y := by rw [h1, hcc]; simp
      by_cases h2 : (⟨z, 0⟩ : Point I) ≤ ⟨y, 3⟩
      · have := hmem z (hagi.mpr hxi) (hagj.mpr hxj) h2
        rw [ite_eq_left h1, ite_eq_left this]
      · have hz1 : z ≠ y ∆ {Sum.inl i, Sum.inr j} := by rintro rfl; exact h2 hple
        rw [ite_eq_left h1, ite_eq_right hz1, ite_eq_right h2]
        decide
    · by_cases h2 : (⟨x, 0⟩ : Point I) ≤ ⟨y, 3⟩
      · have h3 : z ≠ y ∆ {Sum.inl i, Sum.inr j} := fun h ↦ h1 (hmem x
          (hagi.mp (by rw [h, hcc]; simp)) (hagj.mp (by rw [h, hcc]; simp)) h2)
        rw [ite_eq_right h1, ite_eq_left h2, ite_eq_right h3]
        split_ifs <;> decide
      · have h3 : ¬(⟨z, 0⟩ : Point I) ≤ ⟨y, 3⟩ := fun h ↦
          h2 (zero_le_iff.mpr ((zero_le_iff.mp h).mono hsub))
        have hz1 : z ≠ y ∆ {Sum.inl i, Sum.inr j} := by rintro rfl; exact h3 hple
        rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right hz1, ite_eq_right h3]
  · have hb : b₁ ∈ U := by
      refine hup (?_ : retract y c (ordered ⟨g, 2⟩) ≤ b₁) hg
      have h1 : (⟨g, 2⟩ : Point I) ≠ ⟨y, 3⟩ := fun h ↦
        absurd (congrArg Point.level h) (show (2 : Fin 4) ≠ 3 by decide)
      have h2 : (⟨g, 2⟩ : Point I) ≠ ⟨y ∆ c, 0⟩ := fun h ↦
        absurd (congrArg Point.level h) (show (2 : Fin 4) ≠ 0 by decide)
      simp only [retract, h1, h2, ite_false]
      split_ifs <;> decide
    exact finite_empty.subset fun s hs ↦ hs.2 hb

/-- A four-point circle below two top points. -/
def circle (y : Subsets I) (i j : I) : Pseudocircle → Coded I
  | a₀ => ordered ⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩
  | a₁ => ordered ⟨y, 0⟩
  | b₀ => ordered ⟨y, 3⟩
  | b₁ => ordered ⟨y ∆ {Sum.inl i}, 3⟩

omit [Coding I] in
/-- The two lower points of the circle lie below both of its upper points. -/
theorem circle_le (y : Subsets I) {i j : I} (hij : i ≤ j) :
    (⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ : Point I) ≤ ⟨y, 3⟩ ∧
      (⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ : Point I) ≤ ⟨y ∆ {Sum.inl i}, 3⟩ ∧
      (⟨y, 0⟩ : Point I) ≤ ⟨y, 3⟩ ∧ (⟨y, 0⟩ : Point I) ≤ ⟨y ∆ {Sum.inl i}, 3⟩ := by
  have hd : (y ∆ {Sum.inl i, Sum.inr j}) ∆ (y ∆ {Sum.inl i}) = ({Sum.inr j} : Subsets I) := by
    rw [symmDiff_translate]
    ext x
    by_cases h1 : x = Sum.inl i <;> by_cases h2 : x = Sum.inr j <;>
      simp_all [Finset.mem_symmDiff]
  have h00 : (⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ : Point I) ≤ ⟨y, 3⟩ :=
    zero_le_iff.mpr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, i, j, hij, by
      rw [symmDiff_comm, symmDiff_left_cancel']⟩)))
  have h01 : (⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ : Point I) ≤ ⟨y ∆ {Sum.inl i}, 3⟩ :=
    zero_le_iff.mpr (Or.inr (Or.inr (Or.inl ⟨show (0 : Fin 4) ≤ 1 by decide, rfl, j, hd⟩)))
  have h11 : (⟨y, 0⟩ : Point I) ≤ ⟨y ∆ {Sum.inl i}, 3⟩ :=
    zero_le_iff.mpr (Or.inr (Or.inl ⟨rfl, show (2 : Fin 4) ≤ 3 by decide, i,
      symmDiff_left_cancel' _ _⟩))
  have h10 : (⟨y, 0⟩ : Point I) ≤ ⟨y, 3⟩ := Point.same_le y (by decide)
  exact ⟨h00, h01, h10, h11⟩

/-- The four-point circle is embedded continuously. -/
theorem continuous_circle (y : Subsets I) {i j : I} (hij : i ≤ j) :
    Continuous (circle y i j) := by
  have hmono {a b : Pseudocircle} (h : a ≤ b) : circle y i j b ⤳ circle y i j a := by
    obtain ⟨h00, h01, h10, h11⟩ := circle_le y hij
    rcases Pseudocircle.le_def.mp h with rfl | hlow
    · exact specializes_rfl
    cases a <;> cases b <;> simp only [IsLow, not_true, not_false_eq_true, and_self,
      and_false, false_and] at hlow
    · exact specializes_iff.mpr h00
    · exact specializes_iff.mpr h01
    · exact specializes_iff.mpr h10
    · exact specializes_iff.mpr h11
  exact ⟨fun U hU ↦ Pseudocircle.isOpen_iff.mpr fun a b h ha ↦ (hmono h).mem_open hU ha⟩

omit [Coding I] in
/-- The map to the circle is a retraction. -/
theorem retract_circle (y : Subsets I) (i j : I) (a : Pseudocircle) :
    retract y {Sum.inl i, Sum.inr j} (circle y i j a) = a := by
  classical
  have h03 (x z : Subsets I) : (⟨x, 0⟩ : Point I) ≠ ⟨z, 3⟩ := fun h ↦
    absurd (congrArg Point.level h) (show (0 : Fin 4) ≠ 3 by decide)
  cases a
  · simp only [circle, retract, h03, ite_true, ite_false]
  · have h1 : (⟨y, 0⟩ : Point I) ≠ ⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ := by
      intro h
      have := congrArg (fun p ↦ y ∆ p.set) h
      simp only [symmDiff_left_cancel', symmDiff_self] at this
      exact (Finset.insert_nonempty _ _).ne_empty this.symm
    simp only [circle, retract, h03, h1, Point.same_le y (show (0 : Fin 4) ≤ 3 by decide),
      ite_true, ite_false]
  · simp only [circle, retract, ite_true]
  · have h1 : (⟨y ∆ {Sum.inl i}, 3⟩ : Point I) ≠ ⟨y, 3⟩ := by
      intro h
      have := congrArg (fun p ↦ y ∆ p.set) h
      simp only [symmDiff_left_cancel', symmDiff_self] at this
      exact (Finset.singleton_nonempty _).ne_empty this
    have h2 : ¬(⟨y ∆ {Sum.inl i}, 3⟩ : Point I) ≤ ⟨y, 3⟩ := fun h ↦
      h1 (Point.le_of_level_eq h rfl)
    have h3 := (h03 (y ∆ {Sum.inl i, Sum.inr j}) (y ∆ {Sum.inl i})).symm
    simp only [circle, retract, h1, h2, h3, ite_false]

/-- Any two points of the ordered part are joined by a path. -/
theorem joined (p q : Point I) : Joined (ordered p : Coded I) (ordered q) := by
  have := eq_of_comparable (fun p ↦ Quotient.mk (pathSetoid (Coded I)) (ordered p))
    (fun p q h ↦ Quotient.sound 
      ((specializes_iff.mpr h).joinedIn (mem_univ _) (mem_univ _)).joined.symm) p q
  exact Quotient.exact this

/-- An infinite family of finite sets, any two of which differ in at least three left elements. -/
noncomputable def separated (e : ℕ ↪ I) (n : ℕ) : Subsets I :=
  ((Finset.range (3 * n)).map e).map ⟨Sum.inl, Sum.inl_injective⟩

omit [Coding I] in
/-- At most one top point over the separated family lies above sets with given left elements. -/
theorem separated_unique (e : ℕ ↪ I) {u v : Subsets I} (huv : SameLeft u v) {n m : ℕ}
    {a b a' b' : Fin 4} (h₁ : Link a b (u ∆ separated e n))
    (h₂ : Link a' b' (v ∆ separated e m)) : n = m := by
  have hy (n k : ℕ) : Sum.inl (e k) ∈ separated e n ↔ k < 3 * n := by simp [separated]
  have key {u v : Subsets I} (huv : SameLeft u v) {n m : ℕ} {a b a' b' : Fin 4}
      (hl1 : Link a b (u ∆ separated e n)) (hl2 : Link a' b' (v ∆ separated e m))
      (hnm : n < m) : False := by
    have hcase (k : ℕ) (h1 : 3 * n ≤ k) (h2 : k < 3 * m) :
        Sum.inl (e k) ∈ u ∆ separated e n ∨ Sum.inl (e k) ∈ v ∆ separated e m := by
      have h3 : Sum.inl (e k) ∉ separated e n := by rw [hy]; omega
      have h4 : Sum.inl (e k) ∈ separated e m := (hy m k).mpr h2
      simp only [Finset.mem_symmDiff, h3, h4, huv (e k)]
      tauto
    have hinj {a b : ℕ} (h : e a = e b) : a = b := e.injective h
    rcases hcase (3 * n) (by omega) (by omega) with h0 | h0 <;>
    rcases hcase (3 * n + 1) (by omega) (by omega) with h1 | h1 <;>
    rcases hcase (3 * n + 2) (by omega) (by omega) with h2 | h2 <;>
    first
    | exact absurd (hinj (hl1.left_unique h0 h1)) (by omega)
    | exact absurd (hinj (hl1.left_unique h0 h2)) (by omega)
    | exact absurd (hinj (hl1.left_unique h1 h2)) (by omega)
    | exact absurd (hinj (hl2.left_unique h0 h1)) (by omega)
    | exact absurd (hinj (hl2.left_unique h0 h2)) (by omega)
    | exact absurd (hinj (hl2.left_unique h1 h2)) (by omega)
  rcases lt_trichotomy n m with h | h | h
  · exact (key huv h₁ h₂ h).elim
  · exact h
  · exact (key (fun i ↦ (huv i).symm) h₂ h₁ h).elim

omit [Coding I] in
/-- The retraction sends only its own top point to the distinguished open point. -/
theorem eq_top_of_retract {y c : Subsets I} {q : Point I} (h : retract y c (ordered q) = b₀) :
    q = ⟨y, 3⟩ := by
  by_contra hq
  simp only [retract, hq, ite_false] at h
  split_ifs at h

/-- No finite set of loops generates the fundamental group at a point of the ordered part. -/
theorem not_finitelyGeneratedFundamentalGroup [Uncountable I] :
    ¬FinitelyGeneratedFundamentalGroupSpace (Coded I) := by
  have : Infinite I := inferInstance
  let e : ℕ ↪ I := Infinite.natEmbedding I
  let i : I := e 0
  refine PseudocircleRetractions.not_finitelyGenerated (ordered ⟨∅, 0⟩)
    (fun n ↦ ⟨retract (separated e n) {Sum.inl i, Sum.inr i},
      continuous_retract ⟨i, i, le_rfl, rfl⟩⟩)
    (fun n ↦ ⟨circle (separated e n) i i, continuous_circle _ le_rfl⟩)
    (fun n ↦ retract_circle (separated e n) i i) (fun n ↦ joined ⟨∅, 0⟩ ⟨separated e n, 0⟩)
    (fun n ↦ ordered ⟨separated e n, 3⟩) (fun n z h ↦ ?_) fun z ↦ ?_
  · rcases z with q | d
    · exact congrArg ordered (eq_top_of_retract h)
    · exact absurd h (by simp [retract])
  · rcases z with ⟨z, k⟩ | d
    · refine ⟨_, isOpen_column z, ordered_mem_column z k, Set.Subsingleton.finite ?_⟩
      intro n hn m hm
      obtain ⟨u, hu, hlu⟩ := hn _ rfl
      obtain ⟨v, hv, hlv⟩ := hm _ rfl
      exact separated_unique e (fun i ↦ (hv i).trans (hu i).symm) (zero_le_iff.mp hlu)
        (zero_le_iff.mp hlv)
    · exact ⟨_, isOpen_singleton_isolated d, rfl, by simp⟩

end TopologyByExample.FiniteSubsetOrder.Coded
