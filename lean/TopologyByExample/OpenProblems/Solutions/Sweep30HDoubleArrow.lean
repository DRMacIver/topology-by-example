/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# The double arrow is strongly 2-homogeneous

We show that any ordered pair of distinct points of the double arrow space
`TopologyByExample.DoubleArrow` can be carried to any other by a self-homeomorphism.

The argument uses three kinds of self-maps. For `0 ≤ a < b ≤ 1`, the affine map
`x ↦ a + (b - a) x`, applied to the first coordinate, is an order isomorphism of the double arrow
onto its clopen interval `[(a, 1), (b, 0)]`; order isomorphisms between order topologies are
homeomorphisms. The map `(x, i) ↦ (1 - x, 1 - i)` reverses the order and is a homeomorphism
exchanging the least and greatest points. Finally, cutting at a jump `(a, 0) ⋖ (a, 1)` splits the
space into two clopen intervals, each homeomorphic to the whole space, so that homeomorphisms of the
two halves can be glued. Using these, any point can be moved to the least point, and any pair
`p < q` (cut between them) to the pair (least point, greatest point); the reversal handles pairs in
the opposite order. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set unitInterval OrderDual

namespace TopologyByExample.OpenProblems.Solutions.Sweep30HDoubleArrow

open TopologyByExample TopologyByExample.DoubleArrow

/-! ### Affine self-maps of the unit interval -/

/-- The affine map `x ↦ a + (b - a) x` from `[0, 1]` onto `[a, b]`. -/
noncomputable def aff (a b : I) (hab : a < b) (x : I) : I :=
  ⟨a + (b - a) * x, by
    have ha := a.property.1
    have hb := b.property.2
    have hx0 := x.property.1
    have hx1 := x.property.2
    have h : (a : ℝ) < b := hab
    constructor <;> nlinarith⟩

variable {a b : I} (hab : a < b)

/-- The affine map is strictly increasing. -/
theorem strictMono_aff : StrictMono (aff a b hab) := by
  intro x y hxy
  have h : (a : ℝ) < b := hab
  have hxy' : (x : ℝ) < y := hxy
  change (a : ℝ) + (b - a) * x < a + (b - a) * y
  nlinarith

/-- The affine map sends `0` to `a`. -/
theorem aff_zero : aff a b hab 0 = a := Subtype.ext (by simp [aff])

/-- The affine map sends `1` to `b`. -/
theorem aff_one : aff a b hab 1 = b := Subtype.ext (by simp [aff])

/-- The affine map is onto `[a, b]`. -/
theorem exists_aff_eq {t : I} (ht : a ≤ t) (ht' : t ≤ b) : ∃ x, aff a b hab x = t := by
  have h : (a : ℝ) < b := hab
  have h1 : (a : ℝ) ≤ t := ht
  have h2 : (t : ℝ) ≤ b := ht'
  have hba : (0 : ℝ) < b - a := by linarith
  refine ⟨⟨(t - a) / (b - a), div_nonneg (by linarith) hba.le,
    (div_le_one hba).2 (by linarith)⟩, Subtype.ext ?_⟩
  change (a : ℝ) + (b - a) * ((t - a) / (b - a)) = t
  field_simp
  ring

/-! ### Lifting increasing maps to the double arrow -/

section Lift

variable {φ : I → I} (hφ : StrictMono φ)

include hφ in
/-- The lifted point lies in the double arrow. -/
theorem lift_mem (p : DoubleArrow) :
    toLex (φ (ofLex p.val).1, (ofLex p.val).2) ∈ Icc leftEnd rightEnd := by
  have hp : (0 < (ofLex p.val).1 ∨ (ofLex p.val).2 = true) ∧
      ((ofLex p.val).1 < 1 ∨ (ofLex p.val).2 = false) := mem_iff.1 p.property
  refine mem_iff.2 ⟨hp.1.imp_left fun h ↦ ?_, hp.2.imp_left fun h ↦ ?_⟩
  · exact unitInterval.nonneg'.trans_lt (hφ h)
  · exact (hφ h).trans_le unitInterval.le_one'

/-- The map `(x, i) ↦ (φ x, i)` of the double arrow, for a strictly increasing `φ`. -/
def lift (p : DoubleArrow) : DoubleArrow := ⟨_, lift_mem hφ p⟩

include hφ in
/-- A strictly increasing self-map of `[0, 1]` keeps positive points positive. -/
theorem lt_of_pos {x : I} (hx : 0 < x) : 0 < φ x :=
  unitInterval.nonneg'.trans_lt (hφ hx)

include hφ in
/-- A strictly increasing self-map of `[0, 1]` keeps points below `1` below `1`. -/
theorem lt_one_of {x : I} (hx : x < 1) : φ x < 1 :=
  (hφ hx).trans_le unitInterval.le_one'

/-- The lift on the lower arrow. -/
theorem lift_lower {x : I} (hx : 0 < x) :
    lift hφ (lower x hx) = lower (φ x) (lt_of_pos hφ hx) := rfl

/-- The lift on the upper arrow. -/
theorem lift_upper {x : I} (hx : x < 1) :
    lift hφ (upper x hx) = upper (φ x) (lt_one_of hφ hx) := rfl

/-- The lift is strictly increasing. -/
theorem strictMono_lift : StrictMono (lift hφ) := by
  intro p q hpq
  induction p using DoubleArrow.induction with
  | lower x hx =>
    induction q using DoubleArrow.induction with
    | lower y hy =>
      rw [lift_lower, lift_lower, lower_lt_lower, hφ.lt_iff_lt]; exact lower_lt_lower.1 hpq
    | upper y hy =>
      rw [lift_lower, lift_upper, lower_lt_upper, hφ.le_iff_le]; exact lower_lt_upper.1 hpq
  | upper x hx =>
    induction q using DoubleArrow.induction with
    | lower y hy =>
      rw [lift_upper, lift_lower, upper_lt_lower, hφ.lt_iff_lt]; exact upper_lt_lower.1 hpq
    | upper y hy =>
      rw [lift_upper, lift_upper, upper_lt_upper, hφ.lt_iff_lt]; exact upper_lt_upper.1 hpq

end Lift

/-! ### Clopen intervals as copies of the double arrow -/

section Interval

variable (ha : a < 1) (hb : 0 < b)

/-- The clopen interval `[(a, 1), (b, 0)]` of the double arrow. -/
abbrev piece : Set DoubleArrow := Icc (upper a ha) (lower b hb)

include hab in
/-- The lift of the affine map lands in the interval `[(a, 1), (b, 0)]`. -/
theorem lift_mem_piece (p : DoubleArrow) : lift (strictMono_aff hab) p ∈ piece ha hb := by
  induction p using DoubleArrow.induction with
  | lower x hx =>
    rw [lift_lower]
    refine ⟨upper_le_lower.2 ?_, lower_le_lower.2 ?_⟩
    · have := strictMono_aff hab hx; rwa [aff_zero] at this
    · have := (strictMono_aff hab).monotone (unitInterval.le_one' (t := x)); rwa [aff_one] at this
  | upper x hx =>
    rw [lift_upper]
    refine ⟨upper_le_upper.2 ?_, upper_le_lower.2 ?_⟩
    · have := (strictMono_aff hab).monotone (unitInterval.nonneg' (t := x)); rwa [aff_zero] at this
    · have := strictMono_aff hab hx; rwa [aff_one] at this

/-- The order isomorphism of the double arrow onto its interval `[(a, 1), (b, 0)]`. -/
noncomputable def pieceIso : DoubleArrow ≃o piece ha hb :=
  StrictMono.orderIsoOfSurjective (fun p ↦ ⟨_, lift_mem_piece hab ha hb p⟩)
    (fun _ _ h ↦ strictMono_lift (strictMono_aff hab) h) (by
      rintro ⟨q, hq1, hq2⟩
      induction q using DoubleArrow.induction with
      | lower t ht =>
        have h1 : a < t := upper_le_lower.1 hq1
        have h2 : t ≤ b := lower_le_lower.1 hq2
        obtain ⟨x, rfl⟩ := exists_aff_eq hab h1.le h2
        have hx : 0 < x := by
          rw [← (strictMono_aff hab).lt_iff_lt, aff_zero]; exact h1
        exact ⟨lower x hx, rfl⟩
      | upper t ht =>
        have h1 : a ≤ t := upper_le_upper.1 hq1
        have h2 : t < b := upper_le_lower.1 hq2
        obtain ⟨x, rfl⟩ := exists_aff_eq hab h1 h2.le
        have hx : x < 1 := by
          rw [← (strictMono_aff hab).lt_iff_lt, aff_one]; exact h2
        exact ⟨upper x hx, rfl⟩)

/-- The homeomorphism of the double arrow onto its interval `[(a, 1), (b, 0)]`. -/
noncomputable def pieceHomeo : DoubleArrow ≃ₜ piece ha hb := (pieceIso hab ha hb).toHomeomorph

/-- The homeomorphism onto the interval is the lift of the affine map. -/
theorem pieceHomeo_apply (p : DoubleArrow) :
    (pieceHomeo hab ha hb p : DoubleArrow) = lift (strictMono_aff hab) p := rfl

end Interval

/-! ### The least and greatest points and the reversal -/

/-- The least point `(0, 1)` of the double arrow. -/
def bot : DoubleArrow := upper 0 zero_lt_one

/-- The greatest point `(1, 0)` of the double arrow. -/
def top : DoubleArrow := lower 1 zero_lt_one

/-- The reversal `(x, i) ↦ (1 - x, 1 - i)` of the double arrow. -/
def rev (p : DoubleArrow) : DoubleArrow :=
  ⟨toLex (σ (ofLex p.val).1, !(ofLex p.val).2), by
    have hp : (0 < (ofLex p.val).1 ∨ (ofLex p.val).2 = true) ∧
        ((ofLex p.val).1 < 1 ∨ (ofLex p.val).2 = false) := mem_iff.1 p.property
    refine mem_iff.2 ⟨?_, ?_⟩
    · rcases hp.2 with h | h
      · exact Or.inl (by rw [← symm_one, symm_lt_symm]; exact h)
      · exact Or.inr (by simp [h])
    · rcases hp.1 with h | h
      · exact Or.inl (by rw [← symm_zero, symm_lt_symm]; exact h)
      · exact Or.inr (by simp [h])⟩

/-- `1 - x` is positive for `x < 1`. -/
theorem symm_pos {x : I} (hx : x < 1) : 0 < σ x := by
  rw [← symm_one, symm_lt_symm]; exact hx

/-- `1 - x` is below `1` for `0 < x`. -/
theorem symm_lt_one {x : I} (hx : 0 < x) : σ x < 1 := by
  rw [← symm_zero, symm_lt_symm]; exact hx

/-- The reversal on the lower arrow. -/
theorem rev_lower {x : I} (hx : 0 < x) : rev (lower x hx) = upper (σ x) (symm_lt_one hx) := rfl

/-- The reversal on the upper arrow. -/
theorem rev_upper {x : I} (hx : x < 1) : rev (upper x hx) = lower (σ x) (symm_pos hx) := rfl

/-- The reversal is an involution. -/
theorem rev_rev (p : DoubleArrow) : rev (rev p) = p := by
  induction p using DoubleArrow.induction with
  | lower x hx => rw [rev_lower, rev_upper, lower_inj, symm_symm]
  | upper x hx => rw [rev_upper, rev_lower, upper_inj, symm_symm]

/-- The reversal is strictly decreasing. -/
theorem strictAnti_rev : StrictAnti rev := by
  intro p q hpq
  induction p using DoubleArrow.induction with
  | lower x hx =>
    induction q using DoubleArrow.induction with
    | lower y hy =>
      rw [rev_lower, rev_lower, upper_lt_upper, symm_lt_symm]; exact lower_lt_lower.1 hpq
    | upper y hy =>
      rw [rev_lower, rev_upper, lower_lt_upper, symm_le_symm]; exact lower_lt_upper.1 hpq
  | upper x hx =>
    induction q using DoubleArrow.induction with
    | lower y hy =>
      rw [rev_upper, rev_lower, upper_lt_lower, symm_lt_symm]; exact upper_lt_lower.1 hpq
    | upper y hy =>
      rw [rev_upper, rev_upper, lower_lt_lower, symm_lt_symm]; exact upper_lt_upper.1 hpq

/-- The reversal as a self-homeomorphism of the double arrow. -/
noncomputable def revHomeo : DoubleArrow ≃ₜ DoubleArrow :=
  have hcont : Continuous rev := by
    let r : DoubleArrow ≃o DoubleArrowᵒᵈ := StrictMono.orderIsoOfSurjective (toDual ∘ rev)
      strictAnti_rev.dual_right (fun y ↦ ⟨rev (ofDual y), by simp [rev_rev]⟩)
    exact continuous_ofDual.comp r.toHomeomorph.continuous
  { toFun := rev
    invFun := rev
    left_inv := rev_rev
    right_inv := rev_rev
    continuous_toFun := hcont
    continuous_invFun := hcont }

/-- The reversal sends the least point to the greatest. -/
theorem revHomeo_bot : revHomeo bot = top := by
  change rev (upper 0 _) = lower 1 _
  rw [rev_upper, lower_inj, symm_zero]

/-- The reversal sends the greatest point to the least. -/
theorem revHomeo_top : revHomeo top = bot := by
  rw [← revHomeo_bot]; exact rev_rev _

/-! ### Splitting at a jump -/

/-- A space is the sum of a clopen set and its complement. -/
noncomputable def clopenSum {X : Type*} [TopologicalSpace X] (S : Set X)
    (hS : IsClopen S) : S ⊕ ↥Sᶜ ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl S).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hS.isOpen.isOpenMap_subtypeVal.sumElim hS.compl.isOpen.isOpenMap_subtypeVal)

section Split

variable {c : I} (h0 : 0 < c) (h1 : c < 1)

/-- The left piece is an open initial interval. -/
theorem piece_left_eq : piece zero_lt_one h0 = Iio (upper c h1) := by
  ext p
  induction p using DoubleArrow.induction with
  | lower x hx => simp [hx]
  | upper y hy => simp

/-- The right piece is the complement of the left piece. -/
theorem piece_right_eq : piece h1 zero_lt_one = (piece zero_lt_one h0)ᶜ := by
  ext p
  induction p using DoubleArrow.induction with
  | lower x hx => simp [hx, unitInterval.le_one']
  | upper y hy => simp [hy]

include h1 in
/-- The left piece is clopen. -/
theorem isClopen_piece_left : IsClopen (piece zero_lt_one h0) :=
  ⟨isClosed_Icc, piece_left_eq h0 h1 ▸ isOpen_Iio⟩

/-- The double arrow as the sum of two copies of itself, cut at the jump `(c, 0) ⋖ (c, 1)`. -/
noncomputable def split : DoubleArrow ⊕ DoubleArrow ≃ₜ DoubleArrow :=
  ((pieceHomeo h0 zero_lt_one h0).sumCongr ((pieceHomeo h1 h1 zero_lt_one).trans
    (Homeomorph.setCongr (piece_right_eq h0 h1)))).trans
    (clopenSum _ (isClopen_piece_left h0 h1))

/-- The left copy is the lift of `x ↦ c x`. -/
theorem split_inl (p : DoubleArrow) : split h0 h1 (Sum.inl p) = lift (strictMono_aff h0) p := rfl

/-- The right copy is the lift of `x ↦ c + (1 - c) x`. -/
theorem split_inr (p : DoubleArrow) : split h0 h1 (Sum.inr p) = lift (strictMono_aff h1) p := rfl

/-- The left copy lies below `(c, 0)`. -/
theorem split_inl_le (p : DoubleArrow) : split h0 h1 (Sum.inl p) ≤ lower c h0 :=
  (lift_mem_piece h0 zero_lt_one h0 p).2

/-- The right copy lies above `(c, 1)`. -/
theorem le_split_inr (p : DoubleArrow) : upper c h1 ≤ split h0 h1 (Sum.inr p) :=
  (lift_mem_piece h1 h1 zero_lt_one p).1

/-- The least point of the left copy is the least point. -/
theorem split_inl_bot : split h0 h1 (Sum.inl bot) = bot := by
  rw [split_inl, bot, lift_upper]; exact upper_inj.2 (aff_zero h0)

/-- The greatest point of the right copy is the greatest point. -/
theorem split_inr_top : split h0 h1 (Sum.inr top) = top := by
  rw [split_inr, top, lift_lower]; exact lower_inj.2 (aff_one h1)

/-- The least point of the right copy is `(c, 1)`. -/
theorem split_inr_bot : split h0 h1 (Sum.inr bot) = upper c h1 := by
  rw [split_inr, bot, lift_upper]; exact upper_inj.2 (aff_zero h1)

end Split

/-! ### Moving points -/

/-- Every point can be moved to the least point by a self-homeomorphism. -/
theorem exists_eq_bot (p : DoubleArrow) : ∃ h : DoubleArrow ≃ₜ DoubleArrow, h p = bot := by
  have key : ∀ (x : I) (hx : x < 1), ∃ h : DoubleArrow ≃ₜ DoubleArrow, h (upper x hx) = bot := by
    intro x hx
    rcases unitInterval.nonneg'.lt_or_eq with h0 | h0
    · let s := split h0 hx
      refine ⟨s.symm.trans ((Homeomorph.sumComm _ _).trans s), ?_⟩
      have hs : s.symm (upper x hx) = Sum.inr bot :=
        s.symm_apply_eq.2 (split_inr_bot h0 hx).symm
      simp only [Homeomorph.trans_apply, hs]
      exact split_inl_bot h0 hx
    · subst h0; exact ⟨Homeomorph.refl _, rfl⟩
  induction p using DoubleArrow.induction with
  | upper x hx => exact key x hx
  | lower x hx =>
    obtain ⟨h, hh⟩ := key (σ x) (symm_lt_one hx)
    exact ⟨revHomeo.trans h, hh⟩

/-- Every point can be moved to the greatest point by a self-homeomorphism. -/
theorem exists_eq_top (p : DoubleArrow) : ∃ h : DoubleArrow ≃ₜ DoubleArrow, h p = top := by
  obtain ⟨h, hh⟩ := exists_eq_bot p
  exact ⟨h.trans revHomeo, by simp [hh, revHomeo_bot]⟩

/-- Between two points `p < q` of the double arrow there is a jump `(c, 0) ⋖ (c, 1)` with
`p ≤ (c, 0)` and `(c, 1) ≤ q` (the proof follows that of
`TopologyByExample.DoubleArrow.exists_covBy_between`, which states this with an unnamed jump). -/
theorem exists_jump {p q : DoubleArrow} (h : p < q) :
    ∃ c h0 h1, p ≤ lower c h0 ∧ upper c h1 ≤ q := by
  rcases (monotone_proj h.le).lt_or_eq with hpq | hpq
  · obtain ⟨z, hpz, hzq⟩ := exists_between hpq
    refine ⟨z, unitInterval.nonneg'.trans_lt hpz, hzq.trans_le unitInterval.le_one', ?_, ?_⟩
    · induction p using DoubleArrow.induction <;> simp only [proj_lower, proj_upper] at hpz <;>
        simp [hpz, hpz.le]
    · induction q using DoubleArrow.induction <;> simp only [proj_lower, proj_upper] at hzq <;>
        simp [hzq, hzq.le]
  · induction p using DoubleArrow.induction with
    | lower x hx =>
      induction q using DoubleArrow.induction with
      | lower y hy => exact absurd hpq (lower_lt_lower.1 h).ne
      | upper y hy =>
        obtain rfl : x = y := hpq
        exact ⟨x, hx, hy, le_rfl, le_rfl⟩
    | upper x hx =>
      induction q using DoubleArrow.induction with
      | lower y hy => exact absurd hpq (upper_lt_lower.1 h).ne
      | upper y hy => exact absurd hpq (upper_lt_upper.1 h).ne

/-- Any pair `p < q` can be moved to the pair (least point, greatest point). -/
theorem exists_bot_top_of_lt {p q : DoubleArrow} (hpq : p < q) :
    ∃ h : DoubleArrow ≃ₜ DoubleArrow, h p = bot ∧ h q = top := by
  obtain ⟨c, h0, h1, hpc, hcq⟩ := exists_jump hpq
  have hjump : lower c h0 < upper c h1 := lower_lt_upper.2 le_rfl
  let s := split h0 h1
  obtain ⟨p', hp'⟩ : ∃ p', s.symm p = Sum.inl p' := by
    rcases hs : s.symm p with p' | r
    · exact ⟨p', rfl⟩
    · have : s (Sum.inr r) = p := by rw [← hs]; exact s.apply_symm_apply p
      exact absurd (hpc.trans_lt (hjump.trans_le (this ▸ le_split_inr h0 h1 r))) (lt_irrefl _)
  obtain ⟨q', hq'⟩ : ∃ q', s.symm q = Sum.inr q' := by
    rcases hs : s.symm q with r | q'
    · have : s (Sum.inl r) = q := by rw [← hs]; exact s.apply_symm_apply q
      exact absurd ((this ▸ split_inl_le h0 h1 r).trans_lt (hjump.trans_le hcq)) (lt_irrefl _)
    · exact ⟨q', rfl⟩
  obtain ⟨f, hf⟩ := exists_eq_bot p'
  obtain ⟨g, hg⟩ := exists_eq_top q'
  refine ⟨s.symm.trans ((f.sumCongr g).trans s), ?_, ?_⟩
  · simp only [Homeomorph.trans_apply, hp']
    change s (Sum.inl (f p')) = bot
    rw [hf]
    exact split_inl_bot h0 h1
  · simp only [Homeomorph.trans_apply, hq']
    change s (Sum.inr (g q')) = top
    rw [hg]
    exact split_inr_top h0 h1

/-- Any pair of distinct points can be moved to the pair (least point, greatest point). -/
theorem exists_bot_top {p q : DoubleArrow} (hpq : p ≠ q) :
    ∃ h : DoubleArrow ≃ₜ DoubleArrow, h p = bot ∧ h q = top := by
  rcases hpq.lt_or_gt with h | h
  · exact exists_bot_top_of_lt h
  · obtain ⟨g, hq, hp⟩ := exists_bot_top_of_lt h
    exact ⟨g.trans revHomeo, by simp [hp, revHomeo_top], by simp [hq, revHomeo_bot]⟩

/-- The double arrow is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace DoubleArrow := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨f, hf₁, hf₂⟩ := exists_bot_top hx
  obtain ⟨g, hg₁, hg₂⟩ := exists_bot_top hy
  refine ⟨f.trans g.symm, ?_, ?_⟩
  · rw [Homeomorph.trans_apply, hf₁, ← hg₁, Homeomorph.symm_apply_apply]
  · rw [Homeomorph.trans_apply, hf₂, ← hg₂, Homeomorph.symm_apply_apply]

end TopologyByExample.OpenProblems.Solutions.Sweep30HDoubleArrow
