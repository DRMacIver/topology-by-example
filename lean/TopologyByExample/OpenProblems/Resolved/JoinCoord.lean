/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import Mathlib.Tactic

/-!
# Coordinates on the join of two compact spaces

A point of the join of `K` and `L` has a parameter `t` in the unit interval, a coordinate in `K` if
`t < 1`, and a coordinate in `L` if `t > 0`. We show that the coordinates are continuous, that maps
to the join are continuous if the coordinates are continuous where they matter, and that the join of
two compact metrizable spaces is compact and metrizable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.JoinCoord

open QagtPartQ1

variable {K L : Type}

/-- The point of the join with the given coordinates. -/
def mk (k : K) (l : L) (t : unitInterval) : TopJoin K L := Quot.mk _ (k, l, t)

/-- The parameter of a point of the join. -/
def par : TopJoin K L → unitInterval := Quot.lift (fun p ↦ p.2.2) (by
  rintro ⟨k, l, t⟩ ⟨k', l', t'⟩ (⟨h, h', -⟩ | ⟨h, h', -⟩)
  · exact h.trans h'.symm
  · exact h.trans h'.symm)

@[simp] theorem par_mk (k : K) (l : L) (t : unitInterval) : par (mk k l t) = t := rfl

theorem exists_mk (z : TopJoin K L) : ∃ k l t, mk k l t = z := by
  obtain ⟨⟨k, l, t⟩, rfl⟩ := Quot.exists_rep z
  exact ⟨k, l, t, rfl⟩

theorem mk_zero (k : K) (l l' : L) : mk k l 0 = mk k l' 0 := Quot.sound (Or.inl ⟨rfl, rfl, rfl⟩)

theorem mk_one (k k' : K) (l : L) : mk k l 1 = mk k' l 1 := Quot.sound (Or.inr ⟨rfl, rfl, rfl⟩)

/-- The first coordinate, or a given point where it is not defined. -/
noncomputable def left (k₀ : K) : TopJoin K L → K := Quot.lift
  (fun p ↦ open Classical in if p.2.2 = 1 then k₀ else p.1) (by
    rintro ⟨k, l, t⟩ ⟨k', l', t'⟩ (⟨h, h', h''⟩ | ⟨h, h', -⟩)
    · simp only at h h' h''
      subst h h' h''
      rfl
    · simp only at h h'
      subst h h'
      simp)

/-- The second coordinate, or a given point where it is not defined. -/
noncomputable def right (l₀ : L) : TopJoin K L → L := Quot.lift
  (fun p ↦ open Classical in if p.2.2 = 0 then l₀ else p.2.1) (by
    rintro ⟨k, l, t⟩ ⟨k', l', t'⟩ (⟨h, h', -⟩ | ⟨h, h', h''⟩)
    · simp only at h h'
      subst h h'
      simp
    · simp only at h h' h''
      subst h h' h''
      rfl)

theorem left_mk (k₀ k : K) (l : L) {t : unitInterval} (ht : t ≠ 1) : left k₀ (mk k l t) = k :=
  ite_eq_right ht

theorem right_mk (l₀ : L) (k : K) (l : L) {t : unitInterval} (ht : t ≠ 0) :
    right l₀ (mk k l t) = l :=
  ite_eq_right ht

theorem mk_left_right (k₀ : K) (l₀ : L) (z : TopJoin K L) :
    mk (left k₀ z) (right l₀ z) (par z) = z := by
  obtain ⟨k, l, t, rfl⟩ := exists_mk z
  rw [par_mk]
  by_cases h0 : t = 0
  · subst h0
    rw [left_mk k₀ k l zero_ne_one]
    exact mk_zero _ _ _
  by_cases h1 : t = 1
  · subst h1
    rw [right_mk l₀ k l one_ne_zero]
    exact mk_one _ _ _
  rw [left_mk k₀ k l h1, right_mk l₀ k l h0]

variable [tK : TopologicalSpace K] [tL : TopologicalSpace L]

/-- The topology of the join. -/
instance instTopJoin : TopologicalSpace (TopJoin K L) := topJoinTop tK tL

theorem isQuotientMap_mk : IsQuotientMap fun p : K × L × unitInterval ↦ mk p.1 p.2.1 p.2.2 :=
  ⟨⟨rfl⟩, fun z ↦ by
    obtain ⟨k, l, t, rfl⟩ := exists_mk z
    exact ⟨(k, l, t), rfl⟩⟩

theorem continuous_mk : Continuous fun p : K × L × unitInterval ↦ mk p.1 p.2.1 p.2.2 :=
  isQuotientMap_mk.continuous

theorem continuous_par : Continuous (par : TopJoin K L → unitInterval) :=
  isQuotientMap_mk.continuous_iff.2 (continuous_snd.comp continuous_snd)

theorem continuousOn_left (k₀ : K) :
    ContinuousOn (left k₀ : TopJoin K L → K) {z | par z ≠ 1} := by
  have ho : IsOpen {z : TopJoin K L | par z ≠ 1} := isOpen_ne.preimage continuous_par
  refine (isQuotientMap_mk.continuousOn_isOpen_iff ho).2 ?_
  exact continuous_fst.continuousOn.congr fun p hp ↦ left_mk k₀ p.1 p.2.1 hp

theorem continuousOn_right (l₀ : L) :
    ContinuousOn (right l₀ : TopJoin K L → L) {z | par z ≠ 0} := by
  have ho : IsOpen {z : TopJoin K L | par z ≠ 0} := isOpen_ne.preimage continuous_par
  refine (isQuotientMap_mk.continuousOn_isOpen_iff ho).2 ?_
  exact (continuous_fst.comp continuous_snd).continuousOn.congr
    fun p hp ↦ right_mk l₀ p.1 p.2.1 hp

variable {X : Type*} [TopologicalSpace X] {S : Set X} {k : X → K} {l : X → L}
  {t : X → unitInterval} {x : X}

theorem continuousWithinAt_mk (hk : ContinuousWithinAt k S x) (hl : ContinuousWithinAt l S x)
    (ht : ContinuousWithinAt t S x) : ContinuousWithinAt (fun x ↦ mk (k x) (l x) (t x)) S x :=
  continuous_mk.continuousAt.comp_continuousWithinAt (hk.prodMk (hl.prodMk ht))

/-- Where the parameter is zero, the second coordinate need not be continuous. -/
theorem continuousWithinAt_mk_zero [CompactSpace L] (hk : ContinuousWithinAt k S x)
    (ht : ContinuousWithinAt t S x) (h0 : t x = 0) :
    ContinuousWithinAt (fun x ↦ mk (k x) (l x) (t x)) S x := by
  intro O hO
  obtain ⟨O', hO'O, hO', hxO'⟩ := mem_nhds_iff.1 hO
  have hopen : IsOpen {p : (K × unitInterval) × L | mk p.1.1 p.2 p.1.2 ∈ O'} :=
    hO'.preimage (continuous_mk.comp (f := fun p : (K × unitInterval) × L ↦
      (p.1.1, p.2, p.1.2)) (by fun_prop))
  obtain ⟨W, V, hW, hV, hxW, hLV, hWV⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (k x, t x))) (isCompact_univ (X := L)) hopen (by
      rintro ⟨-, l'⟩ ⟨rfl, -⟩
      change mk (k x) l' (t x) ∈ O'
      rw [h0, mk_zero _ l' (l x), ← h0]
      exact hxO')
  rw [Filter.mem_map]
  filter_upwards [(hk.prodMk ht) (hW.mem_nhds (hxW rfl))] with y hy
  exact hO'O (hWV (show ((k y, t y), l y) ∈ W ×ˢ V from ⟨hy, hLV trivial⟩))

/-- Where the parameter is one, the first coordinate need not be continuous. -/
theorem continuousWithinAt_mk_one [CompactSpace K] (hl : ContinuousWithinAt l S x)
    (ht : ContinuousWithinAt t S x) (h1 : t x = 1) :
    ContinuousWithinAt (fun x ↦ mk (k x) (l x) (t x)) S x := by
  intro O hO
  obtain ⟨O', hO'O, hO', hxO'⟩ := mem_nhds_iff.1 hO
  have hopen : IsOpen {p : (L × unitInterval) × K | mk p.2 p.1.1 p.1.2 ∈ O'} :=
    hO'.preimage (continuous_mk.comp (f := fun p : (L × unitInterval) × K ↦
      (p.2, p.1.1, p.1.2)) (by fun_prop))
  obtain ⟨W, V, hW, hV, hxW, hLV, hWV⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (l x, t x))) (isCompact_univ (X := K)) hopen (by
      rintro ⟨-, k'⟩ ⟨rfl, -⟩
      change mk k' (l x) (t x) ∈ O'
      rw [h1, mk_one k' (k x), ← h1]
      exact hxO')
  rw [Filter.mem_map]
  filter_upwards [(hl.prodMk ht) (hW.mem_nhds (hxW rfl))] with y hy
  exact hO'O (hWV (show ((l y, t y), k y) ∈ W ×ˢ V from ⟨hy, hLV trivial⟩))

/-- A map to the join is continuous if each coordinate is continuous where it matters. -/
theorem continuousOn_mk [CompactSpace K] [CompactSpace L] (ht : ContinuousOn t S)
    (hk : ∀ x ∈ S, t x ≠ 1 → ContinuousWithinAt k S x)
    (hl : ∀ x ∈ S, t x ≠ 0 → ContinuousWithinAt l S x) :
    ContinuousOn (fun x ↦ mk (k x) (l x) (t x)) S := fun x hx ↦ by
  by_cases h0 : t x = 0
  · exact continuousWithinAt_mk_zero (hk x hx (h0 ▸ zero_ne_one)) (ht x hx) h0
  by_cases h1 : t x = 1
  · exact continuousWithinAt_mk_one (hl x hx h0) (ht x hx) h1
  exact continuousWithinAt_mk (hk x hx h1) (hl x hx h0) (ht x hx)

instance [CompactSpace K] [CompactSpace L] : CompactSpace (TopJoin K L) :=
  isQuotientMap_mk.surjective.compactSpace isQuotientMap_mk.continuous

/-- The join of two compact metrizable spaces is metrizable. -/
theorem metrizableSpace [CompactSpace K] [CompactSpace L] [MetrizableSpace K] [MetrizableSpace L] :
    MetrizableSpace (TopJoin K L) := by
  let _ := metrizableSpaceMetric K
  let _ := metrizableSpaceMetric L
  obtain ⟨a, ha⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  obtain ⟨b, hb⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := L)
  let f : K × L × unitInterval → (ℕ → ℝ) × (ℕ → ℝ) × unitInterval := fun p ↦
    (fun i ↦ (1 - (p.2.2 : ℝ)) * a p.1 i, fun i ↦ (p.2.2 : ℝ) * b p.2.1 i, p.2.2)
  have hf : Continuous f := by
    have := ha.continuous
    have := hb.continuous
    fun_prop
  let g : TopJoin K L → (ℕ → ℝ) × (ℕ → ℝ) × unitInterval := Quot.lift f (by
    rintro ⟨k, l, t⟩ ⟨k', l', t'⟩ (⟨h, h', h''⟩ | ⟨h, h', h''⟩)
    · simp only at h h' h''
      subst h h' h''
      simp [f]
    · simp only at h h' h''
      subst h h' h''
      simp [f])
  have hg : Continuous g := isQuotientMap_mk.continuous_iff.2 hf
  have hgi : Function.Injective g := fun z z' h ↦ by
    obtain ⟨k, l, t, rfl⟩ := exists_mk z
    obtain ⟨k', l', t', rfl⟩ := exists_mk z'
    have h' : f (k, l, t) = f (k', l', t') := h
    simp only [f, Prod.mk.injEq] at h'
    obtain ⟨h1, h2, rfl⟩ := h'
    have hk : t ≠ 1 → k = k' := fun ht ↦ ha.injective (funext fun i ↦ Subtype.ext
      (mul_left_cancel₀ (sub_ne_zero.2 fun h ↦ ht (Subtype.ext h.symm)) (congrFun h1 i)))
    have hl : t ≠ 0 → l = l' := fun ht ↦ hb.injective (funext fun i ↦ Subtype.ext
      (mul_left_cancel₀ (fun h ↦ ht (Subtype.ext h)) (congrFun h2 i)))
    by_cases h0 : t = 0
    · subst h0
      rw [hk zero_ne_one]
      exact mk_zero _ _ _
    by_cases ht1 : t = 1
    · subst ht1
      rw [hl one_ne_zero]
      exact mk_one _ _ _
    rw [hk ht1, hl h0]
  exact (hg.isClosedEmbedding hgi).isEmbedding.metrizableSpace

end TopologyByExample.OpenProblems.Resolved.JoinCoord
