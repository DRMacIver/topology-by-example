/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.JoinRaise
import TopologyByExample.OpenProblems.Resolved.Thresholds
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.JoinSplit
import TopologyByExample.OpenProblems.Resolved.KCut
import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import Mathlib.Tactic

/-!
# Joins of copies of the space of two points

If the join of `n + 1` copies of the space of two points is an absolute extensor for a compact
metrizable space, then the dimension of the space is at most `n`. If two spaces have continuous
injections to disjoint faces of a simplex, then their join has a continuous injection to the
simplex.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TwoPointJoins

open QagtPartQ1 ClosedUnions NbhdExtensor JoinRaise JoinCoord

/-- A map to two points off a closed set gives a partition. -/
theorem exists_partition {X : Type} [TopologicalSpace X] {A B E : Set X} (hE : IsClosed E)
    {φ φ' : X → Bool} (hA : ∀ x ∈ A, φ x = false) (hB : ∀ x ∈ B, φ x = true)
    (hEA : Disjoint (A ∪ B) E) (hφ' : ContinuousOn φ' Eᶜ) (h : EqOn φ' φ (A ∪ B)) :
    ∃ P Q : Set X, IsClosed P ∧ IsClosed Q ∧ univ ⊆ P ∪ Q ∧ Disjoint P B ∧ Disjoint Q A ∧
      univ ∩ (P ∩ Q) = E := by
  have ho : ∀ b, IsOpen (Eᶜ ∩ φ' ⁻¹' {b}) := fun b ↦
    hφ'.isOpen_inter_preimage hE.isOpen_compl (isOpen_discrete _)
  have hmem : ∀ b x, x ∉ (Eᶜ ∩ φ' ⁻¹' {b}) ↔ x ∈ E ∨ φ' x ≠ b := fun b x ↦ by
    by_cases hx : x ∈ E <;> simp [hx]
  refine ⟨(Eᶜ ∩ φ' ⁻¹' {true})ᶜ, (Eᶜ ∩ φ' ⁻¹' {false})ᶜ, (ho _).isClosed_compl,
    (ho _).isClosed_compl, fun x _ ↦ ?_, disjoint_left.2 fun x hx hxB ↦ ?_,
    disjoint_left.2 fun x hx hxA ↦ ?_, ?_⟩
  · by_cases hx : φ' x = true
    · exact Or.inr ((hmem _ _).2 (Or.inr (by simp [hx])))
    · exact Or.inl ((hmem _ _).2 (Or.inr hx))
  · refine ((hmem _ _).1 hx).elim (disjoint_left.1 hEA (Or.inr hxB)) fun h' ↦ h' ?_
    rw [h (Or.inr hxB), hB x hxB]
  · refine ((hmem _ _).1 hx).elim (disjoint_left.1 hEA (Or.inl hxA)) fun h' ↦ h' ?_
    rw [h (Or.inl hxA), hA x hxA]
  · ext x
    rw [univ_inter]
    refine ⟨fun hx ↦ ?_, fun hx ↦ ⟨(hmem _ _).2 (Or.inl hx), (hmem _ _).2 (Or.inl hx)⟩⟩
    rcases (hmem _ _).1 hx.1 with h1 | h1
    · exact h1
    rcases (hmem _ _).1 hx.2 with h2 | h2
    · exact h2
    · cases h3 : φ' x
      exacts [(h2 h3).elim, (h1 h3).elim]

/-- The dimension modulo two points bounds the dimension. -/
public theorem cut_of_lDimLe (hb : NbhdExt Bool) {n : ℕ} : ∀ {X : Type} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X], LDimLe n Bool X → Cut (n + 1) (univ : Set X) := by
  classical
  induction n with
  | zero =>
    intro X _ _ _ h A B hA hB hAB
    let φ : X → Bool := fun x ↦ decide (x ∈ B)
    have h1 : ∀ x ∈ A, φ x = false := fun x hx ↦
      decide_eq_false fun hx' ↦ disjoint_left.1 hAB hx hx'
    have h2 : ∀ x ∈ B, φ x = true := fun x hx ↦ decide_eq_true hx
    obtain ⟨g, hg, hgφ⟩ := h (A ∪ B) (hA.union hB) (fun x ↦ φ x)
      (continuousOn_iff_continuous_domRestrict.1 (((continuousOn_const (c := false)).congr
        h1).union_of_isClosed ((continuousOn_const (c := true)).congr h2) hA hB))
    obtain ⟨P, Q, hP, hQ, h3, h4, h5, h6⟩ := exists_partition (E := ∅) isClosed_empty h1 h2
      (disjoint_empty _) hg.continuousOn fun x hx ↦ hgφ ⟨x, hx⟩
    exact ⟨P, Q, hP, hQ, h3, h4, h5, h6⟩
  | succ n ih =>
    intro X _ _ _ h A B hA hB hAB
    let _ := iteratedJoinTop Bool inferInstance n
    obtain ⟨hn1, hn2, hn3, hn4⟩ := ComplexInd.iterated_nice hb n
    let φ : X → Bool := fun x ↦ decide (x ∈ B)
    have h1 : ∀ x ∈ A, φ x = false := fun x hx ↦
      decide_eq_false fun hx' ↦ disjoint_left.1 hAB hx hx'
    have h2 : ∀ x ∈ B, φ x = true := fun x hx ↦ decide_eq_true hx
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
    let φ₁ : X → Bool := fun x ↦ decide (x ∈ V)
    have hφ₁ : ContinuousOn φ₁ (U ∪ V) := by
      refine ContinuousOn.union_of_isOpen ((continuousOn_const (c := false)).congr fun x hx ↦
        decide_eq_false fun hx' ↦ disjoint_left.1 hUV hx hx')
        ((continuousOn_const (c := true)).congr fun x hx ↦ decide_eq_true hx) hU hV
    obtain ⟨E, φ', hE, hEA, hφ', hφφ, hEL⟩ := JoinSplit.exists_split hn4 h (hA.union hB)
      (hU.union hV) (union_subset_union hAU hBV) hφ₁
    have h3 : EqOn φ₁ φ (A ∪ B) := by
      rintro x (hx | hx)
      · exact (decide_eq_false fun hx' ↦ disjoint_left.1 hUV (hAU hx) hx').trans (h1 x hx).symm
      · exact (decide_eq_true (hBV hx)).trans (h2 x hx).symm
    obtain ⟨P, Q, hP, hQ, h4, h5, h6, h7⟩ := exists_partition hE h1 h2 hEA hφ'
      (hφφ.trans h3)
    refine ⟨P, Q, hP, hQ, h4, h5, h6, ?_⟩
    rw [h7]
    have : CompactSpace E := isCompact_iff_compactSpace.1 hE.isCompact
    exact (GeneralPosition.cut_iff_small hE).2 (cut_univ_iff_small.1 (ih hEL))

/-! ### Joins in a simplex -/

variable {m : ℕ} {A B : Type} [TopologicalSpace A] [TopologicalSpace B]

/-- A continuous injection to the points of a simplex with coordinates in `P`. -/
public structure Emb (P : Finset (Fin m)) (f : A → Fin m → ℝ) : Prop where
  /-- The map is continuous. -/
  cont : Continuous f
  /-- The map is injective. -/
  inj : Function.Injective f
  /-- The coordinates are not negative. -/
  nonneg : ∀ a k, 0 ≤ f a k
  /-- The sum of the coordinates is one. -/
  sum : ∀ a, ∑ k, f a k = 1
  /-- The other coordinates vanish. -/
  zero : ∀ a k, k ∉ P → f a k = 0

/-- Two vertices of a simplex. -/
public theorem emb_vertices {v : Bool → Fin m} (hv : v false ≠ v true) :
    Emb {v false, v true} fun b ↦ (Pi.single (v b) 1 : Fin m → ℝ) where
  cont := continuous_of_discreteTopology
  inj := fun b c h ↦ by
    have h1 : v b = v c := by
      by_contra hne
      have := congrFun h (v b)
      simp [hne] at this
    cases b <;> cases c <;> first | rfl | exact (hv h1).elim | exact (hv h1.symm).elim
  nonneg := fun b k ↦ by
    rw [Pi.single_apply]
    split_ifs <;> norm_num
  sum := fun b ↦ by simp
  zero := fun b k hk ↦ by
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
    cases b
    · exact Pi.single_eq_of_ne hk.1 _
    · exact Pi.single_eq_of_ne hk.2 _

/-- The join of two maps with disjoint sets of coordinates. -/
public theorem Emb.join {P Q : Finset (Fin m)} {f : A → Fin m → ℝ} {g : B → Fin m → ℝ}
    (hf : Emb P f) (hg : Emb Q g) (hPQ : Disjoint P Q) :
    ∃ h : TopJoin A B → Fin m → ℝ, Emb (P ∪ Q) h ∧
      ∀ a b t k, h (JoinCoord.mk a b t) k = (1 - (t : ℝ)) * f a k + t * g b k := by
  let h : TopJoin A B → Fin m → ℝ := Quot.lift
    (fun p k ↦ (1 - (p.2.2 : ℝ)) * f p.1 k + p.2.2 * g p.2.1 k) (by
      rintro ⟨a, b, t⟩ ⟨a', b', t'⟩ (⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩)
      · dsimp only at h1 h2 h3 ⊢
        subst h1 h2 h3
        simp
      · dsimp only at h1 h2 h3 ⊢
        subst h1 h2 h3
        simp)
  have hmk : ∀ a b t k, h (JoinCoord.mk a b t) k = (1 - (t : ℝ)) * f a k + t * g b k :=
    fun _ _ _ _ ↦ rfl
  have hfQ : ∀ a, ∀ k ∈ Q, f a k = 0 := fun a k hk ↦
    hf.zero a k fun hk' ↦ Finset.disjoint_left.1 hPQ hk' hk
  have hgP : ∀ b, ∀ k ∈ P, g b k = 0 := fun b k hk ↦
    hg.zero b k fun hk' ↦ Finset.disjoint_left.1 hPQ hk hk'
  have hgQ : ∀ b, ∑ k ∈ Q, g b k = 1 := fun b ↦ (hg.sum b).symm ▸
    Finset.sum_subset (Finset.subset_univ Q) fun k _ hk ↦ hg.zero b k hk
  have hpar : ∀ a b t, ∑ k ∈ Q, h (JoinCoord.mk a b t) k = t := fun a b t ↦ by
    rw [Finset.sum_congr rfl fun k hk ↦ by rw [hmk, hfQ a k hk, mul_zero, zero_add],
      ← Finset.mul_sum, hgQ, mul_one]
  refine ⟨h, ⟨?_, fun z z' hzz ↦ ?_, fun z k ↦ ?_, fun z ↦ ?_, fun z k hk ↦ ?_⟩, hmk⟩
  · refine isQuotientMap_mk.continuous_iff.2 (continuous_pi fun k ↦ ?_)
    have h1 : Continuous fun p : A × B × I ↦ f p.1 k :=
      (continuous_apply k).comp (hf.cont.comp continuous_fst)
    have h2 : Continuous fun p : A × B × I ↦ g p.2.1 k :=
      (continuous_apply k).comp (hg.cont.comp continuous_snd.fst)
    have h3 : Continuous fun p : A × B × I ↦ (p.2.2 : ℝ) :=
      continuous_subtypeVal.comp continuous_snd.snd
    exact ((continuous_const.sub h3).mul h1).add (h3.mul h2)
  · obtain ⟨a, b, t, rfl⟩ := exists_mk z
    obtain ⟨a', b', t', rfl⟩ := exists_mk z'
    obtain rfl : t = t' := Subtype.ext (by rw [← hpar a b t, hzz, hpar])
    have ha : (t : ℝ) ≠ 1 → a = a' := fun ht ↦ hf.inj (funext fun k ↦ by
      by_cases hk : k ∈ P
      · have := congrFun hzz k
        rw [hmk, hmk, hgP b k hk, hgP b' k hk, mul_zero, add_zero, add_zero] at this
        exact mul_left_cancel₀ (sub_ne_zero.2 ht.symm) this
      · rw [hf.zero a k hk, hf.zero a' k hk])
    have hb : (t : ℝ) ≠ 0 → b = b' := fun ht ↦ hg.inj (funext fun k ↦ by
      by_cases hk : k ∈ Q
      · have := congrFun hzz k
        rw [hmk, hmk, hfQ a k hk, hfQ a' k hk, mul_zero, zero_add, zero_add] at this
        exact mul_left_cancel₀ ht this
      · rw [hg.zero b k hk, hg.zero b' k hk])
    by_cases h0 : (t : ℝ) = 0
    · obtain rfl : t = 0 := Subtype.ext h0
      rw [ha (by simp)]
      exact mk_zero _ _ _
    · by_cases h1 : (t : ℝ) = 1
      · obtain rfl : t = 1 := Subtype.ext h1
        rw [hb h0]
        exact mk_one _ _ _
      · rw [ha h1, hb h0]
  · obtain ⟨a, b, t, rfl⟩ := exists_mk z
    exact add_nonneg (mul_nonneg (sub_nonneg.2 t.property.2) (hf.nonneg a k))
      (mul_nonneg t.property.1 (hg.nonneg b k))
  · obtain ⟨a, b, t, rfl⟩ := exists_mk z
    simp only [hmk, Finset.sum_add_distrib, ← Finset.mul_sum]
    rw [hf.sum, hg.sum]
    ring
  · obtain ⟨a, b, t, rfl⟩ := exists_mk z
    rw [Finset.mem_union, not_or] at hk
    rw [hmk, hf.zero a k hk.1, hg.zero b k hk.2, mul_zero, mul_zero, add_zero]

end TopologyByExample.OpenProblems.Resolved.TwoPointJoins
