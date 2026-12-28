/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# The unit interval split at the points of a sequence of reals

Given distinct points `e ξ` of the open unit interval, indexed by `ω₁`, split each of them into
two points. The resulting compact ordered space is written here as a closed subspace of the product
of the interval with a Cantor cube: a point is a real `t` of the interval together with a function
`h` on the indices that is `false` at the `ξ` with `t < e ξ`, `true` at the `ξ` with `e ξ < t`, and
arbitrary at the index with `e ξ = t`, if there is one.

Every open set is described by three countable kinds of data: the pairs of members of a fixed
countable dense set of reals bounding an interval whose preimage lies in the open set, and, for
every member `q` of the dense set, the split point, if there is one, whose right half is in the
open set, whose left half is not, and for which `q` is the first witness that the right half is in
the open set; and similarly for left halves.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.SplitUniversal

/-- The points of the split interval. -/
def splitSet (e : OmegaOne → ℝ) : Set (ℝ × (OmegaOne → Bool)) :=
  {p | p.1 ∈ Icc (0 : ℝ) 1 ∧ ∀ ξ, (p.1 < e ξ → p.2 ξ = false) ∧ (e ξ < p.1 → p.2 ξ = true)}

/-- The unit interval split at the points `e ξ`. -/
abbrev Split (e : OmegaOne → ℝ) : Type := ↥(splitSet e)

variable {e : OmegaOne → ℝ}

/-- The underlying real of a point of the split interval. -/
def pos (x : Split e) : ℝ := x.val.1

/-- The side of a point of the split interval. -/
def side (x : Split e) (ξ : OmegaOne) : Bool := x.val.2 ξ

theorem continuous_pos : Continuous (pos : Split e → ℝ) :=
  continuous_fst.comp continuous_subtypeVal

theorem continuous_side (ξ : OmegaOne) : Continuous fun x : Split e ↦ side x ξ :=
  (continuous_apply ξ).comp (continuous_snd.comp continuous_subtypeVal)

theorem side_of_lt {x : Split e} {ξ : OmegaOne} (h : pos x < e ξ) : side x ξ = false :=
  (x.property.2 ξ).1 h

theorem side_of_gt {x : Split e} {ξ : OmegaOne} (h : e ξ < pos x) : side x ξ = true :=
  (x.property.2 ξ).2 h

theorem le_pos_of_side {x : Split e} {ξ : OmegaOne} (h : side x ξ = true) : e ξ ≤ pos x := by
  by_contra hlt
  rw [side_of_lt (not_le.1 hlt)] at h
  exact Bool.false_ne_true h

theorem pos_le_of_side {x : Split e} {ξ : OmegaOne} (h : side x ξ = false) : pos x ≤ e ξ := by
  by_contra hlt
  rw [side_of_gt (not_le.1 hlt)] at h
  exact Bool.false_ne_true h.symm

theorem ext_split {x y : Split e} (h : pos x = pos y) (hs : ∀ ξ, side x ξ = side y ξ) : x = y :=
  Subtype.ext (Prod.ext h (funext hs))

theorem isClosed_splitSet : IsClosed (splitSet e) := by
  have h : splitSet e = {p | p.1 ∈ Icc (0 : ℝ) 1} ∩ ⋂ ξ,
      ({p | e ξ ≤ p.1} ∪ {p | p.2 ξ = false}) ∩ ({p | p.1 ≤ e ξ} ∪ {p | p.2 ξ = true}) := by
    ext p
    simp only [splitSet, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_union]
    refine and_congr_right fun _ ↦ forall_congr' fun ξ ↦ and_congr ?_ ?_
    · rw [← not_lt, imp_iff_not_or]
    · rw [← not_lt, imp_iff_not_or]
  rw [h]
  have hb (ξ : OmegaOne) (b : Bool) : IsClosed {p : ℝ × (OmegaOne → Bool) | p.2 ξ = b} :=
    isClosed_eq ((continuous_apply ξ).comp continuous_snd) continuous_const
  exact (isClosed_Icc.preimage continuous_fst).inter <| isClosed_iInter fun ξ ↦
    ((isClosed_le continuous_const continuous_fst).union (hb ξ _)).inter
      ((isClosed_le continuous_fst continuous_const).union (hb ξ _))

instance : CompactSpace (Split e) := by
  refine isCompact_iff_compactSpace.1 ?_
  refine (isCompact_Icc.prod (isCompact_univ (X := OmegaOne → Bool))).of_isClosed_subset
    isClosed_splitSet fun p hp ↦ ⟨hp.1, mem_univ _⟩

/-- Near a point, a set is open if it contains the points of the same side. -/
theorem exists_nhds {U : Set (Split e)} (hU : IsOpen U) {x : Split e} (hx : x ∈ U) :
    ∃ ε > 0, ∀ y : Split e, |pos y - pos x| < ε → (∀ ξ, e ξ = pos x → side y ξ = side x ξ) →
      y ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨S, T, hS, hT, hxS, hxT, hST⟩ := isOpen_prod_iff.1 hV x.val.1 x.val.2 hx
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hS _ hxS
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hT _ hxT
  have key : ∃ ε > 0, ∀ ξ ∈ I, e ξ ≠ pos x → ε ≤ |e ξ - pos x| := by
    clear hu hIu
    induction I using Finset.induction_on with
    | empty => exact ⟨1, one_pos, by simp⟩
    | insert ξ I _ ih =>
      obtain ⟨ε, hε, h⟩ := ih
      by_cases hξ : e ξ = pos x
      · refine ⟨ε, hε, fun η hη hne ↦ ?_⟩
        rcases Finset.mem_insert.1 hη with rfl | hη
        · exact (hne hξ).elim
        · exact h η hη hne
      · refine ⟨min ε |e ξ - pos x|, lt_min hε (abs_pos.2 (sub_ne_zero.2 hξ)), fun η hη hne ↦ ?_⟩
        rcases Finset.mem_insert.1 hη with rfl | hη
        · exact min_le_right _ _
        · exact (min_le_left _ _).trans (h η hη hne)
  obtain ⟨ε, hε, hsep⟩ := key
  refine ⟨min r ε, lt_min hr hε, fun y hy hs ↦ hST ⟨hball ?_, hIu fun ξ hξ ↦ ?_⟩⟩
  · rw [Metric.mem_ball, Real.dist_eq]
    exact hy.trans_le (min_le_left _ _)
  · have hsame : side y ξ = side x ξ := by
      by_cases hξx : e ξ = pos x
      · exact hs ξ hξx
      · have hlt := hy.trans_le ((min_le_right r ε).trans (hsep ξ hξ hξx))
        rcases lt_or_gt_of_ne hξx with h | h
        · rw [abs_of_neg (sub_neg.2 h)] at hlt
          rw [side_of_gt h, side_of_gt (by linarith [(abs_lt.1 hlt).1])]
        · rw [abs_of_pos (sub_pos.2 h)] at hlt
          rw [side_of_lt h, side_of_lt (by linarith [(abs_lt.1 hlt).2])]
    change side y ξ ∈ u ξ
    rw [hsame]
    exact (hu ξ hξ).2

/-! ### The two halves of a split point -/

open Classical in
/-- The two halves of the split point with index `ξ`. -/
def half (he : ∀ ξ, e ξ ∈ Ioo (0 : ℝ) 1) (hi : Function.Injective e) (ξ : OmegaOne) (b : Bool) :
    Split e :=
  ⟨(e ξ, fun η ↦ if η = ξ then b else decide (e η < e ξ)), Ioo_subset_Icc_self (he ξ), fun η ↦ by
    by_cases h : η = ξ
    · subst h
      simp
    · have hne : e η ≠ e ξ := fun h' ↦ h (hi h')
      simp only [h, ite_false, decide_eq_false_iff_not, decide_eq_true_eq]
      exact ⟨fun h' ↦ not_lt.2 h'.le, id⟩⟩

/-- The points to the right of the split point `ξ` and to the left of `q`. -/
def rightPart (ξ : OmegaOne) (q : ℝ) : Set (Split e) := {x | side x ξ = true ∧ pos x < q}

/-- The points to the left of the split point `ξ` and to the right of `q`. -/
def leftPart (ξ : OmegaOne) (q : ℝ) : Set (Split e) := {x | side x ξ = false ∧ q < pos x}

theorem isOpen_rightPart (ξ : OmegaOne) (q : ℝ) : IsOpen (rightPart ξ q : Set (Split e)) :=
  ((isOpen_discrete {true}).preimage (continuous_side ξ)).inter
    (isOpen_Iio.preimage continuous_pos)

theorem isOpen_leftPart (ξ : OmegaOne) (q : ℝ) : IsOpen (leftPart ξ q : Set (Split e)) :=
  ((isOpen_discrete {false}).preimage (continuous_side ξ)).inter
    (isOpen_Ioi.preimage continuous_pos)

section

variable (he : ∀ ξ, e ξ ∈ Ioo (0 : ℝ) 1) (hi : Function.Injective e)

theorem side_half_self (ξ : OmegaOne) (b : Bool) : side (half he hi ξ b) ξ = b := by
  simp [side, half]

theorem eq_half {x : Split e} {ξ : OmegaOne} (h : e ξ = pos x) : x = half he hi ξ (side x ξ) := by
  refine ext_split h.symm fun η ↦ ?_
  by_cases hη : η = ξ
  · subst hη
    exact (side_half_self he hi _ _).symm
  · have hne : e η ≠ e ξ := fun h' ↦ hη (hi h')
    rcases lt_or_gt_of_ne hne with hl | hl
    · rw [side_of_gt (h ▸ hl), side_of_gt (show e η < pos (half he hi ξ _) from hl)]
    · rw [side_of_lt (h ▸ hl), side_of_lt (show pos (half he hi ξ _) < e η from hl)]

include he hi in
/-- The split interval is not second countable. -/
theorem not_secondCountable : ¬SecondCountableTopology (Split e) := by
  intro _
  let B := countableBasis (Split e)
  have h (ξ : OmegaOne) : ∃ V ∈ B, half he hi ξ true ∈ V ∧ V ⊆ {x | side x ξ = true} :=
    (isBasis_countableBasis _).exists_subset_of_mem_open
      (show half he hi ξ true ∈ {x : Split e | side x ξ = true} from side_half_self he hi ξ true)
      ((isOpen_discrete {true}).preimage (continuous_side ξ))
  choose V hVB hV hVs using h
  have hinj : Function.Injective fun ξ ↦ (⟨V ξ, hVB ξ⟩ : B) := by
    have key (ξ η : OmegaOne) (hV' : V ξ = V η) : e η ≤ e ξ :=
      le_pos_of_side (x := half he hi ξ true) (hVs η (hV' ▸ hV ξ))
    intro ξ η h
    have h' : V ξ = V η := congrArg Subtype.val h
    exact hi (le_antisymm (key η ξ h'.symm) (key ξ η h'))
  have : Countable B := (countable_countableBasis _).to_subtype
  exact not_countable (α := OmegaOne) hinj.countable

include he hi in
/-- The split interval is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace (Split e) := by
  intro _
  let := metrizableSpaceMetric (Split e)
  exact not_secondCountable he hi inferInstance

/-! ### The data describing an open set -/

/-- A fixed sequence of reals with dense range. -/
def den : ℕ → ℝ := denseSeq ℝ

theorem exists_den {a b : ℝ} (h : a < b) : ∃ n, a < den n ∧ den n < b := by
  obtain ⟨n, hn⟩ := (denseRange_denseSeq ℝ).exists_mem_open isOpen_Ioo (nonempty_Ioo.2 h)
  exact ⟨n, hn⟩

/-- The right half of the split point `ξ` is in `U`, its left half is not, and `n` is the first
witness for the former. -/
def LeftEnd (U : Set (Split e)) (ξ : OmegaOne) (n : ℕ) : Prop :=
  half he hi ξ false ∉ U ∧ IsLeast {m | e ξ < den m ∧ rightPart ξ (den m) ⊆ U} n

/-- The left half of the split point `ξ` is in `U`, its right half is not, and `n` is the first
witness for the former. -/
def RightEnd (U : Set (Split e)) (ξ : OmegaOne) (n : ℕ) : Prop :=
  half he hi ξ true ∉ U ∧ IsLeast {m | den m < e ξ ∧ leftPart ξ (den m) ⊆ U} n

variable {he hi}

theorem LeftEnd.unique {U : Set (Split e)} {ξ η : OmegaOne} {n : ℕ} (h : LeftEnd he hi U ξ n)
    (h' : LeftEnd he hi U η n) : ξ = η := by
  have key {ξ η : OmegaOne} (h : LeftEnd he hi U ξ n) (h' : LeftEnd he hi U η n) :
      ¬e ξ < e η := fun hlt ↦
    h'.1 (h.2.1.2 ⟨side_of_gt (x := half he hi η false) hlt, h'.2.1.1⟩)
  exact hi (le_antisymm (not_lt.1 (key h' h)) (not_lt.1 (key h h')))

theorem RightEnd.unique {U : Set (Split e)} {ξ η : OmegaOne} {n : ℕ} (h : RightEnd he hi U ξ n)
    (h' : RightEnd he hi U η n) : ξ = η := by
  have key {ξ η : OmegaOne} (h : RightEnd he hi U ξ n) (h' : RightEnd he hi U η n) :
      ¬e η < e ξ := fun hlt ↦
    h'.1 (h.2.1.2 ⟨side_of_lt (x := half he hi η true) hlt, h'.2.1.1⟩)
  exact hi (le_antisymm (not_lt.1 (key h h')) (not_lt.1 (key h' h)))

theorem LeftEnd.not_rightEnd {U : Set (Split e)} {ξ : OmegaOne} {n m : ℕ}
    (h : LeftEnd he hi U ξ n) : ¬RightEnd he hi U ξ m := fun h' ↦
  h'.1 (h.2.1.2 ⟨side_half_self he hi ξ true, h.2.1.1⟩)

theorem LeftEnd.index_unique {U : Set (Split e)} {ξ : OmegaOne} {n m : ℕ}
    (h : LeftEnd he hi U ξ n) (h' : LeftEnd he hi U ξ m) : n = m :=
  h.2.unique h'.2

theorem RightEnd.index_unique {U : Set (Split e)} {ξ : OmegaOne} {n m : ℕ}
    (h : RightEnd he hi U ξ n) (h' : RightEnd he hi U ξ m) : n = m :=
  h.2.unique h'.2

variable (he hi)

/-- Every point of an open set lies in an interval between two members of the dense sequence whose
preimage is contained in the set, or right of a left end, or left of a right end. -/
theorem mem_cases {U : Set (Split e)} (hU : IsOpen U) {x : Split e} (hx : x ∈ U) :
    (∃ i j, pos x ∈ Ioo (den i) (den j) ∧ pos ⁻¹' Ioo (den i) (den j) ⊆ U) ∨
      (∃ ξ n, LeftEnd he hi U ξ n ∧ x ∈ rightPart ξ (den n)) ∨
      ∃ ξ n, RightEnd he hi U ξ n ∧ x ∈ leftPart ξ (den n) := by
  classical
  have inner {ε : ℝ} (hε : 0 < ε) (h : ∀ y : Split e, |pos y - pos x| < ε → y ∈ U) :
      ∃ i j, pos x ∈ Ioo (den i) (den j) ∧ pos ⁻¹' Ioo (den i) (den j) ⊆ U := by
    obtain ⟨i, hi₁, hi₂⟩ := exists_den (show pos x - ε < pos x by linarith)
    obtain ⟨j, hj₁, hj₂⟩ := exists_den (show pos x < pos x + ε by linarith)
    exact ⟨i, j, ⟨hi₂, hj₁⟩, fun y hy ↦ h y (abs_lt.2 ⟨by linarith [hy.1], by linarith [hy.2]⟩)⟩
  obtain ⟨ε, hε, hεU⟩ := exists_nhds hU hx
  by_cases hs : ∃ ξ, e ξ = pos x
  swap
  · exact Or.inl (inner hε fun y hy ↦ hεU y hy fun ξ hξ ↦ (hs ⟨ξ, hξ⟩).elim)
  obtain ⟨ξ, hξ⟩ := hs
  have hbU : half he hi ξ (side x ξ) ∈ U := eq_half he hi hξ ▸ hx
  by_cases hother : half he hi ξ (!side x ξ) ∈ U
  · left
    obtain ⟨ε', hε', hε'U⟩ := exists_nhds hU hother
    refine inner (lt_min hε hε') fun y hy ↦ ?_
    by_cases hy' : side y ξ = side x ξ
    · refine hεU y (hy.trans_le (min_le_left _ _)) fun η hη ↦ ?_
      rw [hi (hη.trans hξ.symm)]
      exact hy'
    · refine hε'U y ?_ fun η hη ↦ ?_
      · have : pos (half he hi ξ (!side x ξ)) = pos x := hξ
        rw [this]
        exact hy.trans_le (min_le_right _ _)
      · have hηξ : η = ξ := hi hη
        rw [hηξ, side_half_self]
        exact Bool.eq_not.2 hy'
  right
  rcases hb : side x ξ with _ | _
  · right
    rw [hb] at hother
    have hne : {m | den m < e ξ ∧ (leftPart ξ (den m) : Set (Split e)) ⊆ U}.Nonempty := by
      obtain ⟨m, hm₁, hm₂⟩ := exists_den (show pos x - ε < pos x by linarith)
      refine ⟨m, hξ ▸ hm₂, fun y hy ↦ hεU y ?_ fun η hη ↦ ?_⟩
      · have h₁ := pos_le_of_side hy.1
        have h₂ : den m < pos y := hy.2
        rw [hξ] at h₁
        exact abs_lt.2 ⟨by linarith, by linarith⟩
      · rw [hi (hη.trans hξ.symm), hb]
        exact hy.1
    have hl : IsLeast _ (Nat.find hne) := ⟨Nat.find_spec hne, fun m hm ↦ Nat.find_min' hne hm⟩
    exact ⟨ξ, _, ⟨hother, hl⟩, hb, hξ ▸ hl.1.1⟩
  · left
    rw [hb] at hother
    have hne : {m | e ξ < den m ∧ (rightPart ξ (den m) : Set (Split e)) ⊆ U}.Nonempty := by
      obtain ⟨m, hm₁, hm₂⟩ := exists_den (show pos x < pos x + ε by linarith)
      refine ⟨m, hξ ▸ hm₁, fun y hy ↦ hεU y ?_ fun η hη ↦ ?_⟩
      · have h₁ := le_pos_of_side hy.1
        have h₂ : pos y < den m := hy.2
        rw [hξ] at h₁
        exact abs_lt.2 ⟨by linarith, by linarith⟩
      · rw [hi (hη.trans hξ.symm), hb]
        exact hy.1
    have hl : IsLeast _ (Nat.find hne) := ⟨Nat.find_spec hne, fun m hm ↦ Nat.find_min' hne hm⟩
    exact ⟨ξ, _, ⟨hother, hl⟩, hb, hξ ▸ hl.1.1⟩

end

end TopologyByExample.OpenProblems.Resolved.SplitUniversal
