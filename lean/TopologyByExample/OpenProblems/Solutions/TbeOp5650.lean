/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Monotone.Union
public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Theorems.OrderIntervals
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# TBE-OP-5650: the long line is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchLongLineHasStrongly2Homogeneous`: any ordered pair of distinct
points of the long line can be carried to any other by a homeomorphism.

Every nontrivial closed interval of the long line is order-isomorphic to `[0, 1]`. Gluing the
identity outside `[a, b]` with order isomorphisms `[a, c] ≅ [a, d]` and `[c, b] ≅ [d, b]` gives an
order automorphism moving `c` to `d` and fixing everything outside `(a, b)`. Moving the first point
into place and then the second one above it gives an order automorphism carrying any increasing
pair to any increasing pair. The reversal exchanging the two halves of the long line is an
order-reversing self-homeomorphism, and handles pairs in opposite orders. Order isomorphisms of the
long line are homeomorphisms since it carries the order topology. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology OrderDual

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5650

open TopologyByExample TopologyByExample.OpenProblems

/-! ### Moving one point inside an interval -/

section Glue

variable {X : Type*} [LinearOrder X]
variable {X : Type*} [LinearOrder X]

private lemma iso_left {a c a' c' : X} (hac : a ≤ c) (hac' : a' ≤ c')
    (e : Icc a c ≃o Icc a' c') : (e ⟨a, le_rfl, hac⟩ : X) = a' := by
  apply le_antisymm
  · have h := e.monotone (show (⟨a, le_rfl, hac⟩ : Icc a c) ≤ e.symm ⟨a', le_rfl, hac'⟩
      from (e.symm _).property.1)
    simpa using (Subtype.coe_le_coe.2 h)
  · exact (e _).property.1

private lemma iso_right {a c a' c' : X} (hac : a ≤ c) (hac' : a' ≤ c')
    (e : Icc a c ≃o Icc a' c') : (e ⟨c, hac, le_rfl⟩ : X) = c' := by
  apply le_antisymm
  · exact (e _).property.2
  · have h := e.monotone (show e.symm ⟨c', hac', le_rfl⟩ ≤ (⟨c, hac, le_rfl⟩ : Icc a c)
      from (e.symm _).property.2)
    simpa using (Subtype.coe_le_coe.2 h)

/-- Glue the identity below `a`, `e₁` on `[a, c]`, `e₂` on `[c, b]` and the identity above
`b`. -/
private noncomputable def moveFun {a c d b : X} (e₁ : Icc a c ≃o Icc a d)
    (e₂ : Icc c b ≃o Icc d b) (z : X) : X :=
  if h₁ : z ≤ a then z else
  if h₂ : z ≤ c then (e₁ ⟨z, (lt_of_not_ge h₁).le, h₂⟩ : X) else
  if h₃ : z ≤ b then (e₂ ⟨z, (lt_of_not_ge h₂).le, h₃⟩ : X) else z

variable {a c d b : X} (e₁ : Icc a c ≃o Icc a d) (e₂ : Icc c b ≃o Icc d b)

private lemma moveFun_of_le {z : X} (hz : z ≤ a) : moveFun e₁ e₂ z = z := by
  simp [moveFun, hz]

private lemma moveFun_of_ge (hcb : c < b) (hdb : d < b) {z : X} (hz : b ≤ z) :
    moveFun e₁ e₂ z = z := by
  unfold moveFun
  by_cases h₁ : z ≤ a
  · simp [h₁]
  by_cases h₂ : z ≤ c
  · exact absurd (hcb.trans_le hz) (not_lt.2 h₂)
  by_cases h₃ : z ≤ b
  · have hzb : z = b := le_antisymm h₃ hz
    subst hzb
    simp only [h₁, h₂, h₃, dite_false, dite_true]
    exact iso_right (hcb.le) (hdb.le) e₂
  · simp [h₁, h₂, h₃]

private lemma moveFun_mem₁ (hac : a < c) (had : a < d) (z : Icc a c) : moveFun e₁ e₂ z = e₁ z := by
  unfold moveFun
  by_cases h₁ : (z : X) ≤ a
  · have hz : (z : X) = a := le_antisymm h₁ z.property.1
    have : z = ⟨a, le_rfl, hac.le⟩ := Subtype.ext hz
    subst this
    simp only [le_refl, dite_true]
    exact (iso_left hac.le had.le e₁).symm
  · simp [h₁, z.property.2]

private lemma moveFun_mem₂ (hac : a < c) (hcb : c < b) (had : a < d) (hdb : d < b)
    (z : Icc c b) : moveFun e₁ e₂ z = e₂ z := by
  by_cases h₂ : (z : X) ≤ c
  · have hz : (z : X) = c := le_antisymm h₂ z.property.1
    have : z = ⟨c, le_rfl, hcb.le⟩ := Subtype.ext hz
    subst this
    rw [show ((⟨c, le_rfl, hcb.le⟩ : Icc c b) : X) = ((⟨c, hac.le, le_rfl⟩ : Icc a c) : X) from rfl,
      moveFun_mem₁ e₁ e₂ hac had, iso_right hac.le had.le e₁, iso_left hcb.le hdb.le e₂]
  · unfold moveFun
    have h₁ : ¬ (z : X) ≤ a := fun h ↦ h₂ (h.trans hac.le)
    simp [h₁, h₂, z.property.2]

private lemma strictMono_moveFun (hac : a < c) (hcb : c < b) (had : a < d) (hdb : d < b) :
    StrictMono (moveFun e₁ e₂) := by
  have s1 : StrictMonoOn (moveFun e₁ e₂) (Iic a) := fun x hx y hy hxy ↦ by
    rwa [moveFun_of_le e₁ e₂ hx, moveFun_of_le e₁ e₂ hy]
  have s2 : StrictMonoOn (moveFun e₁ e₂) (Icc a c) := fun x hx y hy hxy ↦ by
    rw [moveFun_mem₁ e₁ e₂ hac had ⟨x, hx⟩, moveFun_mem₁ e₁ e₂ hac had ⟨y, hy⟩]
    exact e₁.strictMono (show (⟨x, hx⟩ : Icc a c) < ⟨y, hy⟩ from hxy)
  have s3 : StrictMonoOn (moveFun e₁ e₂) (Icc c b) := fun x hx y hy hxy ↦ by
    rw [moveFun_mem₂ e₁ e₂ hac hcb had hdb ⟨x, hx⟩, moveFun_mem₂ e₁ e₂ hac hcb had hdb ⟨y, hy⟩]
    exact e₂.strictMono (show (⟨x, hx⟩ : Icc c b) < ⟨y, hy⟩ from hxy)
  have s4 : StrictMonoOn (moveFun e₁ e₂) (Ici b) := fun x hx y hy hxy ↦ by
    rwa [moveFun_of_ge e₁ e₂ hcb hdb hx, moveFun_of_ge e₁ e₂ hcb hdb hy]
  have s12 : StrictMonoOn (moveFun e₁ e₂) (Iic c) := by
    have := s1.union s2 isGreatest_Iic (isLeast_Icc hac.le)
    rwa [Iic_union_Icc_eq_Iic hac.le] at this
  have s123 : StrictMonoOn (moveFun e₁ e₂) (Iic b) := by
    have := s12.union s3 isGreatest_Iic (isLeast_Icc hcb.le)
    rwa [Iic_union_Icc_eq_Iic hcb.le] at this
  exact s123.Iic_union_Ici s4

private lemma surjective_moveFun (hac : a < c) (hcb : c < b) (had : a < d) (hdb : d < b) :
    Function.Surjective (moveFun e₁ e₂) := by
  intro y
  rcases le_total y a with hya | hay
  · exact ⟨y, moveFun_of_le e₁ e₂ hya⟩
  rcases le_total y d with hyd | hdy
  · refine ⟨e₁.symm ⟨y, hay, hyd⟩, ?_⟩
    rw [moveFun_mem₁ e₁ e₂ hac had, OrderIso.apply_symm_apply]
  rcases le_total y b with hyb | hby
  · refine ⟨e₂.symm ⟨y, hdy, hyb⟩, ?_⟩
    rw [moveFun_mem₂ e₁ e₂ hac hcb had hdb, OrderIso.apply_symm_apply]
  · exact ⟨y, moveFun_of_ge e₁ e₂ hcb hdb hby⟩


/-- In a linear order whose nontrivial closed intervals are all order-isomorphic to `[0, 1]`, for
`a < c, d < b` some order automorphism sends `c` to `d` and fixes every point outside `(a, b)`. -/
theorem exists_orderIso_move (hI : ∀ a b : X, a < b → Nonempty (Icc a b ≃o Icc (0 : ℝ) 1))
    {a c d b : X} (hac : a < c) (hcb : c < b) (had : a < d) (hdb : d < b) :
    ∃ f : X ≃o X, f c = d ∧ ∀ z, (z ≤ a ∨ b ≤ z) → f z = z := by
  obtain ⟨φ₁⟩ := hI a c hac
  obtain ⟨ψ₁⟩ := hI a d had
  obtain ⟨φ₂⟩ := hI c b hcb
  obtain ⟨ψ₂⟩ := hI d b hdb
  let e₁ : Icc a c ≃o Icc a d := φ₁.trans ψ₁.symm
  let e₂ : Icc c b ≃o Icc d b := φ₂.trans ψ₂.symm
  refine ⟨StrictMono.orderIsoOfSurjective (moveFun e₁ e₂)
    (strictMono_moveFun e₁ e₂ hac hcb had hdb) (surjective_moveFun e₁ e₂ hac hcb had hdb),
    ?_, ?_⟩
  · change moveFun e₁ e₂ ((⟨c, hac.le, le_rfl⟩ : Icc a c) : X) = d
    rw [moveFun_mem₁ e₁ e₂ hac had, iso_right hac.le had.le e₁]
  · rintro z (hz | hz)
    · exact moveFun_of_le e₁ e₂ hz
    · exact moveFun_of_ge e₁ e₂ hcb hdb hz

/-- Under the same hypothesis, with no least or greatest element, order automorphisms act
transitively on increasing pairs. -/
theorem exists_orderIso_pair [NoMinOrder X] [NoMaxOrder X]
    (hI : ∀ a b : X, a < b → Nonempty (Icc a b ≃o Icc (0 : ℝ) 1))
    {x₁ x₂ y₁ y₂ : X} (hx : x₁ < x₂) (hy : y₁ < y₂) :
    ∃ f : X ≃o X, f x₁ = y₁ ∧ f x₂ = y₂ := by
  obtain ⟨a, ha⟩ := exists_lt (min x₁ y₁)
  obtain ⟨b, hb⟩ := exists_gt (max x₁ y₁)
  obtain ⟨f, hf, -⟩ := exists_orderIso_move hI (lt_of_lt_of_le ha (min_le_left _ _))
    (lt_of_le_of_lt (le_max_left _ _) hb) (lt_of_lt_of_le ha (min_le_right _ _))
    (lt_of_le_of_lt (le_max_right _ _) hb)
  have hfx : y₁ < f x₂ := hf ▸ f.strictMono hx
  obtain ⟨b', hb'⟩ := exists_gt (max (f x₂) y₂)
  obtain ⟨g, hg, hgfix⟩ := exists_orderIso_move hI hfx (lt_of_le_of_lt (le_max_left _ _) hb')
    hy (lt_of_le_of_lt (le_max_right _ _) hb')
  refine ⟨f.trans g, ?_, hg⟩
  change g (f x₁) = y₁
  rw [hf, hgfix y₁ (Or.inl le_rfl)]

end Glue

/-! ### The reversal of the long line -/

section Reversal

open Sum

/-- The reversal of the long line, exchanging its two halves. -/
noncomputable def rev (x : LongLine) : LongLine :=
  match ofLex x with
  | inl p => toLex (inr ((ofDual p : OpenLongRay) : LongRay))
  | inr q => if h : q = ⊥ then toLex (inr ⊥) else
      toLex (inl (toDual (⟨q, bot_lt_iff_ne_bot.2 h⟩ : OpenLongRay)))

/-- The reversal on the left half. -/
theorem rev_inl (p : OpenLongRay) : rev (toLex (inl (toDual p))) = toLex (inr (p : LongRay)) := rfl

/-- The reversal fixes `0`. -/
theorem rev_inr_bot : rev (toLex (inr ⊥)) = toLex (inr ⊥) := by simp [rev]

/-- The reversal on the right half. -/
theorem rev_inr {q : LongRay} (h : q ≠ ⊥) :
    rev (toLex (inr q)) = toLex (inl (toDual (⟨q, bot_lt_iff_ne_bot.2 h⟩ : OpenLongRay))) := by
  simp [rev, h]

/-- The reversal is an involution. -/
theorem rev_rev (x : LongLine) : rev (rev x) = x := by
  rcases x with (p | q)
  · change rev (rev (toLex (inl (toDual (ofDual p))))) = _
    rw [rev_inl, rev_inr (ne_of_gt (ofDual p).property)]
    rfl
  · by_cases h : q = ⊥
    · subst h; change rev (rev (toLex (inr ⊥))) = _; rw [rev_inr_bot, rev_inr_bot]; rfl
    · change rev (rev (toLex (inr q))) = _; rw [rev_inr h, rev_inl]; rfl

/-- The reversal is strictly decreasing. -/
theorem strictAnti_rev : StrictAnti rev := by
  intro x y hxy
  rcases x with (p | q) <;> rcases y with (p' | q')
  · change rev (toLex (inl (toDual (ofDual p')))) < rev (toLex (inl (toDual (ofDual p))))
    rw [rev_inl, rev_inl]
    simp only [Sum.Lex.inr_lt_inr_iff]
    change toLex (inl p) < toLex (inl p') at hxy
    rw [Sum.Lex.inl_lt_inl_iff] at hxy
    exact hxy
  · change toLex (inl p) < toLex (inr q') at hxy
    change rev (toLex (inr q')) < rev (toLex (inl (toDual (ofDual p))))
    rw [rev_inl]
    by_cases h : q' = ⊥
    · subst h; rw [rev_inr_bot, Sum.Lex.inr_lt_inr_iff]; exact (ofDual p).property
    · rw [rev_inr h]; exact Sum.Lex.inl_lt_inr _ _
  · change toLex (inr q) < toLex (inl p') at hxy
    exact absurd hxy (Sum.Lex.not_inr_lt_inl)
  · change toLex (inr q) < toLex (inr q') at hxy
    rw [Sum.Lex.inr_lt_inr_iff] at hxy
    have hq' : q' ≠ ⊥ := ne_bot_of_gt hxy
    change rev (toLex (inr q')) < rev (toLex (inr q))
    rw [rev_inr hq']
    by_cases h : q = ⊥
    · subst h; rw [rev_inr_bot]; exact Sum.Lex.inl_lt_inr _ _
    · rw [rev_inr h, Sum.Lex.inl_lt_inl_iff]
      exact hxy


/-- The reversal of the long line as a self-homeomorphism. -/
noncomputable def revHomeomorph : LongLine ≃ₜ LongLine :=
  have hcont : Continuous rev := by
    let r : LongLine ≃o LongLineᵒᵈ := StrictMono.orderIsoOfSurjective (toDual ∘ rev)
      strictAnti_rev.dual_right (fun y ↦ ⟨rev (ofDual y), by simp [rev_rev]⟩)
    exact continuous_ofDual.comp r.toHomeomorph.continuous
  { toFun := rev
    invFun := rev
    left_inv := rev_rev
    right_inv := rev_rev
    continuous_toFun := hcont
    continuous_invFun := hcont }

/-- The reversal reverses the order. -/
theorem revHomeomorph_strictAnti : StrictAnti revHomeomorph := fun _ _ h ↦ strictAnti_rev h

end Reversal

/-- Every nontrivial closed interval of the long line is order-isomorphic to `[0, 1]`. -/
theorem nonempty_orderIso_Icc {a b : LongLine} (h : a < b) :
    Nonempty (Icc a b ≃o Icc (0 : ℝ) 1) :=
  let ⟨_, hD, hd⟩ := LongLine.exists_countable_dense a b
  nonempty_orderIso_Icc_of_countable_dense h hD hd

/-- Homeomorphisms of the long line carry any increasing pair to any increasing pair. -/
theorem exists_homeomorph_pair {x₁ x₂ y₁ y₂ : LongLine} (hx : x₁ < x₂) (hy : y₁ < y₂) :
    ∃ h : LongLine ≃ₜ LongLine, h x₁ = y₁ ∧ h x₂ = y₂ :=
  let ⟨f, hf₁, hf₂⟩ := exists_orderIso_pair (fun _ _ ↦ nonempty_orderIso_Icc) hx hy
  ⟨f.toHomeomorph, hf₁, hf₂⟩

/-- TBE-OP-5650 holds: the long line is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchLongLineHasStrongly2Homogeneous := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  rcases hx.lt_or_gt with hx | hx <;> rcases hy.lt_or_gt with hy | hy
  · exact exists_homeomorph_pair hx hy
  · obtain ⟨h, h₁, h₂⟩ := exists_homeomorph_pair (revHomeomorph_strictAnti hx) hy
    exact ⟨revHomeomorph.trans h, h₂, h₁⟩
  · obtain ⟨h, h₁, h₂⟩ := exists_homeomorph_pair (revHomeomorph_strictAnti hx) hy
    exact ⟨revHomeomorph.trans h, h₁, h₂⟩
  · obtain ⟨h, h₁, h₂⟩ := exists_homeomorph_pair hx hy
    exact ⟨h, h₂, h₁⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5650
