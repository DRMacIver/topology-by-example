/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionHomologyPole

/-!
# Moving the copies of a countable wedge apart

Place one copy of a pointed space at each natural number on the real line.
Collapsing the line gives the countable wedge. A cylinder retraction at the
basepoint extends a contraction of the line over the copies. This gives a
homotopy inverse to the collapse and keeps the resulting space locally
compact when the individual copies are compact Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IndependentProjection

variable {X : Type} [TopologicalSpace X]

/-- The real line with copies of `X` attached by the point `b` at all natural numbers. -/
abbrev LineWedge (b : X) := {p : ℝ × X // p.2 = b ∨ p.1 ∈ range ((↑) : ℕ → ℝ)}

namespace LineWedge

open CountableWedge

variable (b : X)

/-- Include the line. -/
def spine (s : ℝ) : LineWedge b := ⟨(s, b), Or.inl rfl⟩

/-- Include the copy at `n`. -/
def tooth (n : ℕ) (x : X) : LineWedge b := ⟨(n, x), Or.inr ⟨n, rfl⟩⟩

@[fun_prop] theorem continuous_spine : Continuous (spine b) := by unfold spine; fun_prop

@[fun_prop] theorem continuous_tooth (n : ℕ) : Continuous (tooth b n) := by unfold tooth; fun_prop

omit [TopologicalSpace X] in
/-- Every point belongs to the real line or one of the attached copies. -/
theorem cases (p : LineWedge b) : (∃ s, p = spine b s) ∨ ∃ n x, p = tooth b n x := by
  obtain ⟨⟨s, x⟩, h⟩ := p
  change x = b ∨ s ∈ range ((↑) : ℕ → ℝ) at h
  rcases h with rfl | ⟨n, rfl⟩
  · exact Or.inl ⟨s, rfl⟩
  · exact Or.inr ⟨n, x, rfl⟩

/-- The whole space is closed in the product. -/
theorem closed [T1Space X] :
    IsClosed {p : ℝ × X | p.2 = b ∨ p.1 ∈ range ((↑) : ℕ → ℝ)} :=
  (isClosed_singleton.preimage continuous_snd).union
    (Nat.isClosedEmbedding_coe_real.isClosed_range.preimage continuous_fst)

private def assemble := Sum.elim (spine b) (fun p : ℕ × X ↦ tooth b p.1 p.2)

private theorem quotient [T1Space X] : IsQuotientMap (assemble b) := by
  have hs : IsClosedMap (spine b) := (isClosedMap_prodMk_right b).subtype_mk _
  have ht : IsClosedMap (fun p : ℕ × X ↦ tooth b p.1 p.2) :=
    (Nat.isClosedEmbedding_coe_real.prodMap
      (IsClosedEmbedding.id (X := X))).isClosedMap.subtype_mk _
  refine (hs.sumElim ht).isQuotientMap (continuous_sumElim.mpr ⟨continuous_spine b,
    continuous_prod_of_discrete_left.mpr (continuous_tooth b)⟩) ?_
  intro p
  rcases cases b p with ⟨s, rfl⟩ | ⟨n, x, rfl⟩
  · exact ⟨.inl s, rfl⟩
  · exact ⟨.inr (n, x), rfl⟩

/-- The line with copies attached is locally path connected whenever each copy is. -/
theorem locallyPathConnected [T1Space X] [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (LineWedge b) :=
  (quotient b).locallyPathConnectedSpace

/-- Open sets missing the attachment point stay open in the whole space. -/
theorem open_tooth [T1Space X] (n : ℕ) {U : Set X} (ho : IsOpen U) (hb : b ∉ U) :
    IsOpen (tooth b n '' U) := by
  apply (quotient b).isCoinducing.isOpen_preimage.mp
  have he : assemble b ⁻¹' (tooth b n '' U) = Sum.inr '' ({n} ×ˢ U) := by
    ext p
    constructor
    · rintro ⟨x, hx, he⟩
      have he' := congrArg Subtype.val he
      rcases p with s | ⟨m, y⟩
      · have hxb : x = b := congrArg Prod.snd he'
        exact (hb (hxb ▸ hx)).elim
      · have hnm : n = m := Nat.cast_injective (R := ℝ) (congrArg Prod.fst he')
        have hxy : x = y := congrArg Prod.snd he'
        subst m y
        exact ⟨(n, x), ⟨rfl, hx⟩, rfl⟩
    · rintro ⟨⟨m, y⟩, ⟨hm, hy⟩, rfl⟩
      change m = n at hm
      subst m
      exact ⟨y, hy, rfl⟩
  rw [he]
  exact isOpenMap_inr _ ((isOpen_discrete _).prod ho)

/-- Collapse the spine to the basepoint of the weak wedge. -/
def collapse (p : LineWedge b) : CountableWedge X b := inc ⌊p.val.1⌋₊ p.val.2

omit [TopologicalSpace X] in
theorem collapse_spine (s : ℝ) : collapse b (spine b s) = .glue := inc_base _

omit [TopologicalSpace X] in
theorem collapse_tooth (n : ℕ) (x : X) : collapse b (tooth b n x) = inc n x := by
  change inc ⌊(n : ℝ)⌋₊ x = _
  rw [Nat.floor_natCast]

theorem continuous_collapse [T1Space X] : Continuous (collapse b) := by
  rw [(quotient b).continuous_iff, continuous_sum_dom]
  constructor
  · change Continuous (fun s ↦ collapse b (spine b s))
    simp only [collapse_spine]
    exact continuous_const
  · apply continuous_prod_of_discrete_left.mpr
    intro n
    change Continuous (fun x ↦ collapse b (tooth b n x))
    simp only [collapse_tooth]
    exact continuous_inc n

variable {b} (R : CylinderRetraction b)

/-- Extend a contraction of the line over each copy by the cylinder retraction. -/
def move (t : I) (p : LineWedge b) : LineWedge b :=
  ⟨((1 - ((R.map (t, p.val.2)).1 : ℝ)) * p.val.1, (R.map (t, p.val.2)).2), by
    rcases R.image (t, p.val.2) with h | h
    · rcases p.property with hb | hp
      · left
        rw [hb, R.fixed]
      right
      simp only [h, Set.Icc.coe_zero, sub_zero, one_mul]
      exact hp
    exact Or.inl h⟩

private theorem continuous_move : Continuous (fun p : I × LineWedge b ↦ move R p.1 p.2) := by
  unfold move
  fun_prop

private theorem move_start (p : LineWedge b) : move R 0 p = p := by
  apply Subtype.ext
  simp [move, R.start]

private theorem move_spine (s : ℝ) : move R 1 (spine b s) = spine b 0 := by
  apply Subtype.ext
  simp [move, spine, R.fixed]

private def expand : CountableWedge X b → LineWedge b
  | .glue => spine b 0
  | .branch n x => move R 1 (tooth b n x.val)

private theorem expand_inc (n : ℕ) (x : X) :
    expand R (inc n x) = move R 1 (tooth b n x) := by
  by_cases hx : x = b
  · subst x
    rw [inc_base]
    exact (move_spine R n).symm
  rw [inc_of_ne n hx]
  rfl

private theorem continuous_expand : Continuous (expand R) := by
  apply CountableWedge.continuous_iff.mpr
  intro n
  simp only [Function.comp_def, expand_inc]
  exact (continuous_move R).comp (continuous_const.prodMk (continuous_tooth b n))

private theorem expand_collapse (p : LineWedge b) : expand R (collapse b p) = move R 1 p := by
  rcases cases b p with ⟨s, rfl⟩ | ⟨n, x, rfl⟩
  · rw [collapse_spine, move_spine]
    rfl
  rw [collapse_tooth, expand_inc]

private def deform (t : I) : CountableWedge X b → CountableWedge X b
  | .glue => .glue
  | .branch n x => inc n (R.map (t, x.val)).2

private theorem deform_inc (t : I) (n : ℕ) (x : X) :
    deform R t (inc n x) = inc n (R.map (t, x)).2 := by
  by_cases hx : x = b
  · subst x
    rw [inc_base, R.fixed]
    exact (inc_base _).symm
  rw [inc_of_ne n hx]
  rfl

private theorem continuous_deform :
    Continuous (fun p : I × CountableWedge X b ↦ deform R p.1 p.2) := by
  have hc (w : CountableWedge X b) : Continuous (fun t ↦ deform R t w) := by
    cases w with
    | glue => exact continuous_const
    | branch n x =>
      exact (continuous_inc n).comp
        (continuous_snd.comp (R.map.continuous.comp (continuous_id.prodMk continuous_const)))
  let f : CountableWedge X b → C(I, CountableWedge X b) := fun w ↦ ⟨_, hc w⟩
  have hf : Continuous f := by
    apply CountableWedge.continuous_iff.mpr
    intro n
    apply ContinuousMap.continuous_of_continuous_uncurry
    change Continuous (fun p : X × I ↦ deform R p.2 (inc n p.1))
    simp only [deform_inc]
    exact (continuous_inc n).comp (continuous_snd.comp (R.map.continuous.comp continuous_swap))
  exact (ContinuousMap.continuous_uncurry_of_continuous (ContinuousMap.mk f hf)).comp
    continuous_swap

private theorem deform_end (w : CountableWedge X b) :
    deform R 1 w = collapse b (expand R w) := by
  cases w with
  | glue => exact (collapse_spine b 0).symm
  | branch n x =>
    change inc n (R.map (1, x.val)).2 =
      inc ⌊(1 - ((R.map (1, x.val)).1 : ℝ)) * (n : ℝ)⌋₊ (R.map (1, x.val)).2
    rcases R.image (1, x.val) with h | h
    · simp [h]
    simp [h]

/-- Collapsing the line is a homotopy equivalence. -/
def equivalence [T1Space X] : ContinuousMap.HomotopyEquiv (LineWedge b) (CountableWedge X b) where
  toFun := ⟨collapse b, continuous_collapse b⟩
  invFun := ⟨expand R, continuous_expand R⟩
  left_inv := ContinuousMap.Homotopic.symm ⟨{
    toFun := fun p ↦ move R p.1 p.2
    continuous_toFun := continuous_move R
    map_zero_left := move_start R
    map_one_left := fun p ↦ (expand_collapse R p).symm
  }⟩
  right_inv := ContinuousMap.Homotopic.symm ⟨{
    toFun := fun p ↦ deform R p.1 p.2
    continuous_toFun := continuous_deform R
    map_zero_left := by
      rintro (_ | ⟨n, x⟩)
      · rfl
      change inc n (R.map (0, x.val)).2 = .branch n x
      rw [R.start]
      exact inc_of_ne n x.property
    map_one_left := deform_end R
  }⟩

end LineWedge

end TopologyByExample.IndependentProjection
