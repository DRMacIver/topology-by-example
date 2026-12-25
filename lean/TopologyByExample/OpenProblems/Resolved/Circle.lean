/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Extend
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic

/-!
# The polygonal circle as an absolute extensor

The polygonal circle `Sq = {(p, q) : |p| + |q| = 1}` is a compact polyhedron. It is an absolute
extensor for every normal space of covering dimension at most one, and it is not one for the square.
The transfinite dimension modulo an ANR-compactum `L` is at most `0` exactly when `L` is an absolute
extensor.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CircleExtensor

open QagtPartQ1

/-- The polygonal circle in the plane. -/
def Sq : Set (ℝ × ℝ) := {p | |p.1| + |p.2| = 1}

/-- The four-cycle as a simplicial complex. -/
def fourCycle : Set (Finset (Fin 4)) := {s | ¬ (0 ∈ s ∧ 2 ∈ s) ∧ ¬ (1 ∈ s ∧ 3 ∈ s)}

theorem isSimplicialComplex_fourCycle : IsSimplicialComplex 4 fourCycle := by
  refine ⟨by norm_num, fun i ↦ ?_, fun s hs t ht ↦ ?_⟩
  · fin_cases i <;> simp [fourCycle]
  · exact ⟨fun h ↦ hs.1 ⟨ht h.1, ht h.2⟩, fun h ↦ hs.2 ⟨ht h.1, ht h.2⟩⟩

theorem mem_realization {x : Fin 4 → ℝ} (h : x ∈ GeomRealization fourCycle) :
    (∀ i, 0 ≤ x i) ∧ x 0 + x 1 + x 2 + x 3 = 1 ∧ (x 0 = 0 ∨ x 2 = 0) ∧ (x 1 = 0 ∨ x 3 = 0) := by
  obtain ⟨h0, hs, s, hsK, hx⟩ := h
  refine ⟨h0, by simpa [Fin.sum_univ_four] using hs, ?_, ?_⟩
  · by_contra hcon
    push Not at hcon
    exact hsK.1 ⟨hx 0 hcon.1, hx 2 hcon.2⟩
  · by_contra hcon
    push Not at hcon
    exact hsK.2 ⟨hx 1 hcon.1, hx 3 hcon.2⟩

/-- The polygonal circle is the realization of the four-cycle. -/
noncomputable def homeo : Sq ≃ₜ GeomRealization fourCycle where
  toFun p := ⟨![max p.val.1 0, max p.val.2 0, max (-p.val.1) 0, max (-p.val.2) 0], by
    have hp : |p.val.1| + |p.val.2| = 1 := p.property
    refine ⟨fun i ↦ ?_, ?_, {i | ![max p.val.1 0, max p.val.2 0, max (-p.val.1) 0,
      max (-p.val.2) 0] i ≠ 0}.toFinset, ?_, fun i hi ↦ by simpa using hi⟩
    · fin_cases i <;> exact le_max_right _ _
    · rw [Fin.sum_univ_four]
      change max p.val.1 0 + max p.val.2 0 + max (-p.val.1) 0 + max (-p.val.2) 0 = 1
      have h1 : max p.val.1 0 + max (-p.val.1) 0 = |p.val.1| := by
        rcases le_total 0 p.val.1 with h | h
        · rw [max_eq_left h, max_eq_right (by linarith), abs_of_nonneg h, add_zero]
        · rw [max_eq_right h, max_eq_left (by linarith), abs_of_nonpos h, zero_add]
      have h2 : max p.val.2 0 + max (-p.val.2) 0 = |p.val.2| := by
        rcases le_total 0 p.val.2 with h | h
        · rw [max_eq_left h, max_eq_right (by linarith), abs_of_nonneg h, add_zero]
        · rw [max_eq_right h, max_eq_left (by linarith), abs_of_nonpos h, zero_add]
      linarith
    · have key : ∀ r : ℝ, max r 0 = 0 ∨ max (-r) 0 = 0 := fun r ↦ by
        rcases le_total 0 r with h | h
        · exact Or.inr (max_eq_right (by linarith))
        · exact Or.inl (max_eq_right h)
      constructor
      · rintro ⟨h0, h2⟩
        simp only [mem_toFinset] at h0 h2
        exact (key p.val.1).elim h0 h2
      · rintro ⟨h1, h3⟩
        simp only [mem_toFinset] at h1 h3
        exact (key p.val.2).elim h1 h3⟩
  invFun x := ⟨(x.val 0 - x.val 2, x.val 1 - x.val 3), by
    obtain ⟨h0, hs, h1, h2⟩ := mem_realization x.property
    change |x.val 0 - x.val 2| + |x.val 1 - x.val 3| = 1
    have a1 : |x.val 0 - x.val 2| = x.val 0 + x.val 2 := by
      rcases h1 with h | h
      · rw [h, zero_sub, abs_neg, abs_of_nonneg (h0 2), zero_add]
      · rw [h, sub_zero, abs_of_nonneg (h0 0), add_zero]
    have a2 : |x.val 1 - x.val 3| = x.val 1 + x.val 3 := by
      rcases h2 with h | h
      · rw [h, zero_sub, abs_neg, abs_of_nonneg (h0 3), zero_add]
      · rw [h, sub_zero, abs_of_nonneg (h0 1), add_zero]
    rw [a1, a2]
    linarith⟩
  left_inv p := by
    have key : ∀ r : ℝ, max r 0 - max (-r) 0 = r := fun r ↦ by
      rcases le_total 0 r with h | h
      · rw [max_eq_left h, max_eq_right (by linarith), sub_zero]
      · rw [max_eq_right h, max_eq_left (by linarith), zero_sub, neg_neg]
    exact Subtype.ext (Prod.ext (key _) (key _))
  right_inv x := by
    obtain ⟨h0, -, h1, h2⟩ := mem_realization x.property
    have key : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → (a = 0 ∨ b = 0) →
        max (a - b) 0 = a ∧ max (-(a - b)) 0 = b := by
      rintro a b ha hb (rfl | rfl) <;> simp [ha, hb]
    apply Subtype.ext
    funext i
    fin_cases i
    · exact (key _ _ (h0 0) (h0 2) h1).1
    · exact (key _ _ (h0 1) (h0 3) h2).1
    · exact (key _ _ (h0 0) (h0 2) h1).2
    · exact (key _ _ (h0 1) (h0 3) h2).2
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    have h1 : Continuous fun p : Sq ↦ p.val.1 := continuous_subtypeVal.fst
    have h2 : Continuous fun p : Sq ↦ p.val.2 := continuous_subtypeVal.snd
    fin_cases i
    · exact h1.max continuous_const
    · exact h2.max continuous_const
    · exact h1.neg.max continuous_const
    · exact h2.neg.max continuous_const
  continuous_invFun := by
    have h : ∀ i : Fin 4, Continuous fun x : GeomRealization fourCycle ↦ x.val i := fun i ↦
      (continuous_apply i).comp continuous_subtypeVal
    exact (((h 0).sub (h 2)).prodMk ((h 1).sub (h 3))).subtype_mk _

theorem isCompactPolyhedron_sq : IsCompactPolyhedron Sq :=
  ⟨4, fourCycle, isSimplicialComplex_fourCycle, ⟨homeo⟩⟩

/-- Radial projection to the polygonal circle. -/
noncomputable def radial (p : ℝ × ℝ) (hp : p ≠ 0) : Sq :=
  ⟨(p.1 / (|p.1| + |p.2|), p.2 / (|p.1| + |p.2|)), by
    have h : 0 < |p.1| + |p.2| := by
      by_contra hcon
      have h1 := abs_nonneg p.1
      have h2 := abs_nonneg p.2
      exact hp (Prod.ext (abs_eq_zero.1 (by linarith)) (abs_eq_zero.1 (by linarith)))
    change |p.1 / (|p.1| + |p.2|)| + |p.2 / (|p.1| + |p.2|)| = 1
    rw [abs_div, abs_div, abs_of_pos h, ← add_div, div_self h.ne']⟩

theorem abs_add_abs_pos {p : ℝ × ℝ} (hp : p ≠ 0) : 0 < |p.1| + |p.2| := by
  by_contra hcon
  have h1 := abs_nonneg p.1
  have h2 := abs_nonneg p.2
  exact hp (Prod.ext (abs_eq_zero.1 (by linarith)) (abs_eq_zero.1 (by linarith)))

theorem continuous_radial {X : Type*} [TopologicalSpace X] {f : X → ℝ × ℝ} (hf : Continuous f)
    (h0 : ∀ x, f x ≠ 0) : Continuous fun x ↦ radial (f x) (h0 x) := by
  have hn : Continuous fun x ↦ |(f x).1| + |(f x).2| := hf.fst.abs.add hf.snd.abs
  exact ((hf.fst.div hn fun x ↦ (abs_add_abs_pos (h0 x)).ne').prodMk
    (hf.snd.div hn fun x ↦ (abs_add_abs_pos (h0 x)).ne')).subtype_mk _

theorem radial_eq (p : Sq) (hp : p.val ≠ 0) : radial p.val hp = p := by
  have h : |p.val.1| + |p.val.2| = 1 := p.property
  exact Subtype.ext (Prod.ext (by simp [radial, h]) (by simp [radial, h]))

/-- The polygonal circle is an absolute extensor for normal spaces of dimension at most one. -/
theorem isAbsExtensor_sq {X : Type} [TopologicalSpace X] [NormalSpace X]
    (hX : OpenProblems.CoveringDimLe 1 X) : IsAbsExtensor X Sq := by
  intro F hF f hf
  have habs : ∀ x : F, |(f x).val.1| + |(f x).val.2| = 1 := fun x ↦ (f x).property
  let f' : F → Fin 2 → ℝ := fun x ↦ ![((f x).val.1 + 1) / 2, ((f x).val.2 + 1) / 2]
  have h1 : ∀ x : F, |(f x).val.1| ≤ 1 := fun x ↦ by linarith [habs x, abs_nonneg (f x).val.2]
  have h2 : ∀ x : F, |(f x).val.2| ≤ 1 := fun x ↦ by linarith [habs x, abs_nonneg (f x).val.1]
  obtain ⟨h, hc, he, ha⟩ := DimBasic.exists_extension_avoiding (DimBasic.coveringDimLe_iff.1 hX) hF
    (f := f') (by
      refine continuous_pi fun i ↦ ?_
      have hf' : Continuous fun x ↦ (f x).val := continuous_subtypeVal.comp hf
      fin_cases i
      · exact (hf'.fst.add continuous_const).div_const _
      · exact (hf'.snd.add continuous_const).div_const _)
    (fun x i ↦ by
      have a1 := abs_le.1 (h1 x)
      have a2 := abs_le.1 (h2 x)
      fin_cases i
      · exact ⟨by change 0 ≤ ((f x).val.1 + 1) / 2; linarith,
          by change ((f x).val.1 + 1) / 2 ≤ 1; linarith⟩
      · exact ⟨by change 0 ≤ ((f x).val.2 + 1) / 2; linarith,
          by change ((f x).val.2 + 1) / 2 ≤ 1; linarith⟩)
    (fun x ↦ by
      by_cases hx : 1 / 2 ≤ |(f x).val.1|
      · refine ⟨0, ?_⟩
        change 1 / 4 ≤ |((f x).val.1 + 1) / 2 - 1 / 2|
        rw [show ((f x).val.1 + 1) / 2 - 1 / 2 = (f x).val.1 / 2 by ring, abs_div,
          abs_of_pos (two_pos (α := ℝ))]
        linarith
      · refine ⟨1, ?_⟩
        change 1 / 4 ≤ |((f x).val.2 + 1) / 2 - 1 / 2|
        rw [show ((f x).val.2 + 1) / 2 - 1 / 2 = (f x).val.2 / 2 by ring, abs_div,
          abs_of_pos (two_pos (α := ℝ))]
        linarith [habs x])
  let k : X → ℝ × ℝ := fun x ↦ (2 * h x 0 - 1, 2 * h x 1 - 1)
  have hk : Continuous k := by
    have c0 : Continuous fun x ↦ h x 0 := (continuous_apply 0).comp hc
    have c1 : Continuous fun x ↦ h x 1 := (continuous_apply 1).comp hc
    exact ((continuous_const.mul c0).sub continuous_const).prodMk
      ((continuous_const.mul c1).sub continuous_const)
  have hk0 : ∀ x, k x ≠ 0 := fun x hx ↦ by
    obtain ⟨i, hi⟩ := ha x
    have e0 : 2 * h x 0 - 1 = 0 := congrArg Prod.fst hx
    have e1 : 2 * h x 1 - 1 = 0 := congrArg Prod.snd hx
    refine hi ?_
    fin_cases i
    · change h x 0 = 1 / 2
      linarith
    · change h x 1 = 1 / 2
      linarith
  refine ⟨fun x ↦ radial (k x) (hk0 x), continuous_radial hk hk0, fun x ↦ ?_⟩
  have hkx : k x.val = (f x).val := by
    have e0 : h x.val 0 = ((f x).val.1 + 1) / 2 := congrFun (he x) 0
    have e1 : h x.val 1 = ((f x).val.2 + 1) / 2 := congrFun (he x) 1
    refine Prod.ext ?_ ?_
    · change 2 * h x.val 0 - 1 = _
      rw [e0]; ring
    · change 2 * h x.val 1 - 1 = _
      rw [e1]; ring
  have : ∀ (p : ℝ × ℝ) (hp : p ≠ 0) (q : Sq), p = q.val → radial p hp = q := by
    rintro p hp q rfl
    exact radial_eq q hp
  exact this _ _ _ hkx

/-- The polygonal circle is not an absolute extensor for the square. -/
theorem not_isAbsExtensor_sq : ¬ IsAbsExtensor (Fin 2 → unitInterval) Sq := by
  intro h
  let u : (Fin 2 → unitInterval) → ℝ × ℝ := fun y ↦ (2 * (y 0 : ℝ) - 1, 2 * (y 1 : ℝ) - 1)
  have hco : ∀ i : Fin 2, Continuous fun y : Fin 2 → unitInterval ↦ (y i : ℝ) := fun i ↦
    continuous_subtypeVal.comp (continuous_apply i)
  have hu : Continuous u := ((continuous_const.mul (hco 0)).sub continuous_const).prodMk
    ((continuous_const.mul (hco 1)).sub continuous_const)
  let F : Set (Fin 2 → unitInterval) := ⋃ i : Fin 2, ({y | y i = 0} ∪ {y | y i = 1})
  have hF : IsClosed F := isClosed_iUnion_of_finite fun i ↦
    (isClosed_eq (continuous_apply i) continuous_const).union
      (isClosed_eq (continuous_apply i) continuous_const)
  have hu0 : ∀ y : F, u y.val ≠ 0 := fun y hy ↦ by
    have e0 : 2 * (y.val 0 : ℝ) - 1 = 0 := congrArg Prod.fst hy
    have e1 : 2 * (y.val 1 : ℝ) - 1 = 0 := congrArg Prod.snd hy
    obtain ⟨i, hi⟩ := mem_iUnion.1 y.property
    have hval : (y.val i : ℝ) = 0 ∨ (y.val i : ℝ) = 1 :=
      hi.imp (fun h ↦ congrArg Subtype.val h) fun h ↦ congrArg Subtype.val h
    fin_cases i
    · change (y.val 0 : ℝ) = 0 ∨ (y.val 0 : ℝ) = 1 at hval
      rcases hval with h | h <;> rw [h] at e0 <;> norm_num at e0
    · change (y.val 1 : ℝ) = 0 ∨ (y.val 1 : ℝ) = 1 at hval
      rcases hval with h | h <;> rw [h] at e1 <;> norm_num at e1
  obtain ⟨g, hg, he⟩ := h F hF (fun y ↦ radial (u y.val) (hu0 y))
    (continuous_radial (hu.comp continuous_subtypeVal) hu0)
  let c : Fin 2 → (Fin 2 → unitInterval) → ℝ := ![fun y ↦ (g y).val.1, fun y ↦ (g y).val.2]
  have hc : ∀ i, Continuous (c i) := by
    intro i
    fin_cases i
    · exact (continuous_subtypeVal.comp hg).fst
    · exact (continuous_subtypeVal.comp hg).snd
  have hcF : ∀ (i : Fin 2) (y : F), c i y.val = (2 * (y.val i : ℝ) - 1) /
      (|(u y.val).1| + |(u y.val).2|) := by
    intro i y
    fin_cases i
    · change (g y.val).val.1 = _
      rw [he y]
      rfl
    · change (g y.val).val.2 = _
      rw [he y]
      rfl
  obtain ⟨y, hy⟩ := PolishSpaces.cube_partition_nonempty_iInter 2 (fun i ↦ {y | c i y = 0})
    fun i ↦ by
      refine ⟨isClosed_eq (hc i) continuous_const, {y | c i y < 0}, {y | 0 < c i y},
        isOpen_lt (hc i) continuous_const, isOpen_lt continuous_const (hc i),
        disjoint_left.2 fun y h1 h2 ↦ lt_asymm (show c i y < 0 from h1) h2,
        fun y hy ↦ ?_, fun y hy ↦ ?_, ?_⟩
      · have hyF : y ∈ F := mem_iUnion.2 ⟨i, Or.inl hy⟩
        have hyi : y i = 0 := hy
        change c i y < 0
        rw [hcF i ⟨y, hyF⟩]
        refine div_neg_of_neg_of_pos ?_ (abs_add_abs_pos (hu0 ⟨y, hyF⟩))
        change 2 * ((y i : unitInterval) : ℝ) - 1 < 0
        rw [hyi]
        norm_num
      · have hyF : y ∈ F := mem_iUnion.2 ⟨i, Or.inr hy⟩
        have hyi : y i = 1 := hy
        change 0 < c i y
        rw [hcF i ⟨y, hyF⟩]
        refine div_pos ?_ (abs_add_abs_pos (hu0 ⟨y, hyF⟩))
        change 0 < 2 * ((y i : unitInterval) : ℝ) - 1
        rw [hyi]
        norm_num
      · ext y
        exact lt_or_lt_iff_ne (a := c i y) (b := 0)
  rw [mem_iInter] at hy
  have h0 : (g y).val.1 = 0 := hy 0
  have h1 : (g y).val.2 = 0 := hy 1
  have h2 : |(g y).val.1| + |(g y).val.2| = 1 := (g y).property
  rw [h0, h1] at h2
  norm_num at h2

/-- Absolute extensors for a space are absolute extensors for its closed subspaces. -/
theorem isAbsExtensor_of_isClosedEmbedding {X Y L : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace L] {e : Y → X} (he : IsClosedEmbedding e) (h : IsAbsExtensor X L) :
    IsAbsExtensor Y L := by
  intro F hF f hf
  let e' : F ≃ₜ e '' F := he.isEmbedding.homeomorphImage F
  obtain ⟨g, hg, hgf⟩ := h (e '' F) (he.isClosedMap F hF) (f ∘ e'.symm)
    (hf.comp e'.symm.continuous)
  refine ⟨g ∘ e, hg.comp he.continuous, fun y ↦ ?_⟩
  have h1 := hgf (e' y)
  have h2 : (f ∘ e'.symm) (e' y) = f y := congrArg f (e'.symm_apply_apply y)
  exact h1.trans h2

/-- If `L` is an absolute extensor for a nonempty space, all transfinite dimension bounds modulo
`L` hold. -/
theorem trLDimLe_of_isAbsExtensor {X L : Type} [TopologicalSpace X] [TopologicalSpace L]
    (h : IsAbsExtensor X L) (α : Ordinal.{0}) : TrLDimLe α L X := by
  have key : ∀ σ : Set (PartialContMap X L), σ.Finite → σ.Nonempty →
      ¬ ∀ (k : ℕ) (e : Fin k ≃ σ), ¬ IsInessentialPCSeq (fun _ ↦ L) (fun _ ↦ inferInstance)
          (fun j ↦ (e j).val.val.fst) (fun j ↦ (e j).val.val.snd) := by
    intro σ hσ hne hall
    have := hσ.fintype
    let e := (Fintype.equivFin σ).symm
    obtain ⟨p, hp⟩ := hne
    refine hall _ e ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, subset_univ _⟩, ?_, fun i ↦ ?_⟩
    · exact eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨e.symm ⟨p, hp⟩, mem_univ x⟩
    · obtain ⟨g, hg, hgf⟩ := h _ (e i).val.property.1 _ (e i).val.property.2
      exact ⟨fun x ↦ g x.val, hg.comp continuous_subtypeVal, fun x hx _ ↦ hgf ⟨x, hx⟩⟩
  refine ⟨fun _ ↦ 0, zero_le, ?_, ?_⟩
  · rintro σ - ⟨τ, -, hτ, -, hM⟩
    exact absurd hM.2.2 (key _ hM.1 hM.2.1)
  · rintro σ a - - ⟨τ, -, hτ, -, hM⟩
    exact absurd hM.2.2 (key _ hM.1 hM.2.1)

/-- If the transfinite dimension modulo `L` is at most `0`, then `L` is an absolute extensor. -/
theorem isAbsExtensor_of_trLDimLe {X L : Type} [TopologicalSpace X] [TopologicalSpace L]
    (h : TrLDimLe 0 L X) : IsAbsExtensor X L := by
  obtain ⟨r, hr0, hr, -⟩ := h
  intro F hF f hf
  by_contra hcon
  let p : PartialContMap X L := ⟨⟨F, f⟩, hF, hf⟩
  have hpos : 0 < r ∅ := by
    refine hr ∅ finite_empty ⟨{p}, finite_singleton p, singleton_nonempty p, empty_disjoint _, ?_⟩
    rw [empty_union]
    refine ⟨finite_singleton p, singleton_nonempty p, ?_⟩
    rintro k e ⟨U, hU, hcov, hg⟩
    have hsub : ∀ i j : Fin k, i = j := fun i j ↦ e.injective (Subsingleton.elim _ _)
    let i₀ : Fin k := e.symm ⟨p, rfl⟩
    have hUi : U i₀ = univ := eq_univ_of_forall fun x ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ▸ mem_univ x)
      exact hsub i i₀ ▸ hi
    obtain ⟨g, hgc, hgf⟩ := hg i₀
    have hep : (e i₀).val = p := congrArg Subtype.val (e.apply_symm_apply ⟨p, rfl⟩)
    have hmem : ∀ x, x ∈ U i₀ := fun x ↦ hUi ▸ mem_univ x
    refine hcon ⟨fun x ↦ g ⟨x, hmem x⟩, hgc.comp (continuous_id.subtype_mk _), fun x ↦ ?_⟩
    have hgen : ∀ q : PartialContMap X L, q = p → (∀ (x : X) (hx : x ∈ q.val.fst) (hu : x ∈ U i₀),
        g ⟨x, hu⟩ = q.val.snd ⟨x, hx⟩) → g ⟨x.val, hmem x.val⟩ = f x := by
      rintro q rfl hq
      exact hq x.val x.property _
    exact hgen _ hep hgf
  exact absurd hr0 (not_le.2 hpos)

end TopologyByExample.OpenProblems.Resolved.CircleExtensor
