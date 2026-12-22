/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Topology.Order.MonotoneContinuity
public import TopologyByExample.Spaces.RationalCurve.Basic

/-!
# Homeomorphisms of the rational curve

Every order automorphism of `ℚ` extends to an order automorphism of the line, and by a
back-and-forth argument such extensions move any irrational number to any other. Applying one of
them in each coordinate, all but countably many of them fixing `√2`, or permuting the coordinates,
gives homeomorphisms of the rational curve. They have two orbits: the points with a rational
coordinate and the points without one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.RationalCurve

/-! ### Automorphisms of the line preserving the rational numbers -/

section Line

/-- The monotone extension of an automorphism of the rational numbers. -/
private noncomputable def ext' (e : ℚ ≃o ℚ) (t : ℝ) : ℝ :=
  sSup ((fun q : ℚ ↦ (e q : ℝ)) '' {q | (q : ℝ) < t})

private theorem isLUB_ext' (e : ℚ ≃o ℚ) (t : ℝ) :
    IsLUB ((fun q : ℚ ↦ (e q : ℝ)) '' {q | (q : ℝ) < t}) (ext' e t) := by
  refine isLUB_csSup ?_ ?_
  · obtain ⟨q, hq⟩ := exists_rat_lt t
    exact ⟨_, q, hq, rfl⟩
  · obtain ⟨r, hr⟩ := exists_rat_gt t
    refine ⟨e r, ?_⟩
    rintro _ ⟨q, hq, rfl⟩
    exact Rat.cast_le.2 (e.monotone (Rat.cast_le.1 ((mem_ofPred_eq ▸ hq).trans hr).le))

private theorem monotone_ext' (e : ℚ ≃o ℚ) : Monotone (ext' e) := fun s t h ↦
  (isLUB_ext' e s).mono (isLUB_ext' e t) (image_mono fun _ hq ↦ lt_of_lt_of_le hq h)

private theorem ext'_cast (e : ℚ ≃o ℚ) (q : ℚ) : ext' e q = e q := by
  refine (isLUB_ext' e q).unique ⟨?_, fun b hb ↦ le_of_forall_lt fun c hc ↦ ?_⟩
  · rintro _ ⟨r, hr, rfl⟩
    exact Rat.cast_le.2 (e.monotone (Rat.cast_lt.1 (show (r : ℝ) < q from hr)).le)
  · obtain ⟨r, h1, h2⟩ := exists_rat_btwn hc
    refine h1.trans_le (hb ⟨e.symm r, ?_, by simp⟩)
    exact show ((e.symm r : ℚ) : ℝ) < q from
      Rat.cast_lt.2 ((e.symm_apply_lt).2 (Rat.cast_lt.1 h2))

private theorem eq_self_of_monotone {f : ℝ → ℝ} (hf : Monotone f) (h : ∀ q : ℚ, f q = q) (t : ℝ) :
    f t = t := by
  refine le_antisymm (le_of_forall_gt fun c hc ↦ ?_) (le_of_forall_lt fun c hc ↦ ?_)
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hc
    exact ((hf h1.le).trans_eq (h q)).trans_lt h2
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hc
    exact h1.trans_le ((h q).symm.trans_le (hf h2.le))

/-- The extension of an automorphism of the rational numbers to the line. -/
noncomputable def lineIso (e : ℚ ≃o ℚ) : ℝ ≃o ℝ := by
  have h (e : ℚ ≃o ℚ) (t : ℝ) : ext' e.symm (ext' e t) = t :=
    eq_self_of_monotone ((monotone_ext' _).comp (monotone_ext' _))
      (fun q ↦ by simp [ext'_cast]) t
  exact
  { toFun := ext' e
    invFun := ext' e.symm
    left_inv := h e
    right_inv := h e.symm
    map_rel_iff' := fun {s t} ↦ ⟨fun H ↦ (h e s).symm.trans_le
      ((monotone_ext' e.symm H).trans_eq (h e t)),
      fun H ↦ monotone_ext' e H⟩ }

@[simp] theorem lineIso_cast (e : ℚ ≃o ℚ) (q : ℚ) : lineIso e q = e q := ext'_cast e q

theorem lineIso_eq_cast {e : ℚ ≃o ℚ} {t : ℝ} {q : ℚ} : lineIso e t = e q ↔ t = q := by
  rw [← lineIso_cast, (lineIso e).injective.eq_iff]

theorem irrational_lineIso {e : ℚ ≃o ℚ} {t : ℝ} : Irrational (lineIso e t) ↔ Irrational t := by
  refine not_congr ⟨fun ⟨q, hq⟩ ↦ ⟨e.symm q, ?_⟩, fun ⟨q, hq⟩ ↦ ⟨e q, ?_⟩⟩
  · rw [eq_comm, ← lineIso_eq_cast (e := e), ← hq, e.apply_symm_apply]
  · rw [← hq, lineIso_cast]

@[simp] theorem lineIso_refl (t : ℝ) : lineIso (.refl ℚ) t = t :=
  eq_self_of_monotone (lineIso _).monotone (fun q ↦ lineIso_cast _ q) t

/-- Any irrational number can be moved to any other by an automorphism of the line extending one of
the rational numbers. -/
theorem exists_lineIso_eq {a b : ℝ} (ha : Irrational a) (hb : Irrational b) :
    ∃ e : ℚ ≃o ℚ, lineIso e a = b := by
  have low (c : ℝ) : Nonempty ({q : ℚ // (q : ℝ) < c} ≃o ℚ) := by
    have : Nonempty {q : ℚ // (q : ℝ) < c} := nonempty_subtype.2 (exists_rat_lt c)
    have : DenselyOrdered {q : ℚ // (q : ℝ) < c} := ⟨fun p q h ↦ by
      obtain ⟨r, h1, h2⟩ := exists_between (Subtype.coe_lt_coe.2 h)
      exact ⟨⟨r, (Rat.cast_lt.2 h2).trans q.property⟩, h1, h2⟩⟩
    have : NoMinOrder {q : ℚ // (q : ℝ) < c} := ⟨fun p ↦ by
      obtain ⟨r, h⟩ := exists_lt p.val
      exact ⟨⟨r, (Rat.cast_lt.2 h).trans p.property⟩, h⟩⟩
    have : NoMaxOrder {q : ℚ // (q : ℝ) < c} := ⟨fun p ↦ by
      obtain ⟨r, h1, h2⟩ := exists_rat_btwn p.property
      exact ⟨⟨r, h2⟩, Rat.cast_lt.1 h1⟩⟩
    exact Order.iso_of_countable_dense _ _
  have high (c : ℝ) : Nonempty ({q : ℚ // c < (q : ℝ)} ≃o ℚ) := by
    have : Nonempty {q : ℚ // c < (q : ℝ)} := nonempty_subtype.2 (exists_rat_gt c)
    have : DenselyOrdered {q : ℚ // c < (q : ℝ)} := ⟨fun p q h ↦ by
      obtain ⟨r, h1, h2⟩ := exists_between (Subtype.coe_lt_coe.2 h)
      exact ⟨⟨r, p.property.trans (Rat.cast_lt.2 h1)⟩, h1, h2⟩⟩
    have : NoMaxOrder {q : ℚ // c < (q : ℝ)} := ⟨fun p ↦ by
      obtain ⟨r, h⟩ := exists_gt p.val
      exact ⟨⟨r, p.property.trans (Rat.cast_lt.2 h)⟩, h⟩⟩
    have : NoMinOrder {q : ℚ // c < (q : ℝ)} := ⟨fun p ↦ by
      obtain ⟨r, h1, h2⟩ := exists_rat_btwn p.property
      exact ⟨⟨r, h1⟩, Rat.cast_lt.1 h2⟩⟩
    exact Order.iso_of_countable_dense _ _
  obtain ⟨u₁⟩ := low a
  obtain ⟨u₂⟩ := low b
  obtain ⟨v₁⟩ := high a
  obtain ⟨v₂⟩ := high b
  let u := u₁.trans u₂.symm
  let v := v₁.trans v₂.symm
  have gt {c : ℝ} (hc : Irrational c) {q : ℚ} (h : ¬(q : ℝ) < c) : c < q :=
    (not_lt.1 h).lt_of_ne (hc.ne_rat q)
  classical
  let f (q : ℚ) : ℚ := if h : (q : ℝ) < a then u ⟨q, h⟩ else v ⟨q, gt ha h⟩
  have f1 {q : ℚ} (h : (q : ℝ) < a) : f q = u ⟨q, h⟩ := dite_eq_left h
  have f2 {q : ℚ} (h : ¬(q : ℝ) < a) : f q = v ⟨q, gt ha h⟩ := dite_eq_right h
  have hf : StrictMono f := fun p q h ↦ by
    by_cases hq : (q : ℝ) < a
    · have hp : (p : ℝ) < a := (Rat.cast_lt.2 h).trans hq
      rw [f1 hp, f1 hq]
      exact u.strictMono (show (⟨p, hp⟩ : {q : ℚ // (q : ℝ) < a}) < ⟨q, hq⟩ from h)
    · by_cases hp : (p : ℝ) < a
      · rw [f1 hp, f2 hq]
        exact Rat.cast_lt.1 ((u ⟨p, hp⟩).property.trans (v ⟨q, gt ha hq⟩).property)
      · rw [f2 hp, f2 hq]
        exact v.strictMono (show (⟨p, gt ha hp⟩ : {q : ℚ // a < (q : ℝ)}) < ⟨q, gt ha hq⟩ from h)
  have hs : Surjective f := fun q ↦ by
    by_cases hq : (q : ℝ) < b
    · refine ⟨u.symm ⟨q, hq⟩, ?_⟩
      rw [f1 (u.symm ⟨q, hq⟩).property]
      simp
    · refine ⟨v.symm ⟨q, gt hb hq⟩, ?_⟩
      rw [f2 (v.symm ⟨q, gt hb hq⟩).property.not_gt]
      simp
  let e : ℚ ≃o ℚ := hf.orderIsoOfSurjective f hs
  have he (q : ℚ) : (q : ℝ) < a ↔ (e q : ℝ) < b := by
    change _ ↔ (f q : ℝ) < b
    by_cases hq : (q : ℝ) < a
    · rw [f1 hq]
      exact iff_of_true hq (u ⟨q, hq⟩).property
    · rw [f2 hq]
      exact iff_of_false hq (v ⟨q, gt ha hq⟩).property.not_gt
  refine ⟨e, eq_of_forall_rat_lt_iff_lt fun q ↦ ?_⟩
  obtain ⟨p, rfl⟩ := e.surjective q
  rw [← lineIso_cast, (lineIso e).lt_iff_lt, he, lineIso_cast]

end Line

/-! ### Homeomorphisms of the curve -/

variable {κ : Type*}

/-- The points with a prescribed rational value in a prescribed coordinate. -/
@[expose]
def level (p : κ × ℚ) : Set (RationalCurve κ) := {x | x p.1 = p.2}

/-- Apply an automorphism in each coordinate. -/
private noncomputable def act (e : κ → ℚ ≃o ℚ) (h : {j | lineIso (e j) √2 ≠ √2}.Countable) :
    RationalCurve κ ≃ₜ RationalCurve κ := by
  let f (e : κ → ℚ ≃o ℚ) (h : {j | lineIso (e j) √2 ≠ √2}.Countable) (x : RationalCurve κ) :
      RationalCurve κ :=
    ⟨fun j ↦ lineIso (e j) (x j), (x.property.1.union h).mono fun j hj ↦ by
      by_contra hn
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hn
      exact hj ((congrArg (lineIso (e j)) hn.1).trans hn.2), fun i hi j hj ↦
      x.property.2 (mt irrational_lineIso.2 hi) (mt irrational_lineIso.2 hj)⟩
  have hf (e : κ → ℚ ≃o ℚ) (h) : Continuous (f e h) := Continuous.subtype_mk
    (continuous_pi fun j ↦ (lineIso (e j)).continuous.comp (continuous_coord j)) _
  have symm (e : ℚ ≃o ℚ) (t : ℝ) : lineIso e.symm (lineIso e t) = t :=
    eq_self_of_monotone ((lineIso e.symm).monotone.comp (lineIso e).monotone)
      (fun q ↦ by simp) t
  have h' : {j | lineIso (e j).symm √2 ≠ √2}.Countable := h.mono (s₂ := {j | lineIso (e j) √2 ≠ √2})
    fun j hj (hn : lineIso (e j) √2 = √2) ↦ hj (by
    have := symm (e j) √2
    rwa [hn] at this)
  exact
  { toFun := f e h
    invFun := f (fun j ↦ (e j).symm) h'
    left_inv := fun x ↦ ext fun j ↦ symm (e j) (x j)
    right_inv := fun x ↦ ext fun j ↦ symm (e j).symm (x j)
    continuous_toFun := hf e h
    continuous_invFun := hf _ h' }

/-- Permute the coordinates. -/
private def permute (π : κ ≃ κ) : RationalCurve κ ≃ₜ RationalCurve κ := by
  let f (π : κ ≃ κ) (x : RationalCurve κ) : RationalCurve κ :=
    ⟨fun j ↦ x (π j), x.property.1.preimage π.injective,
      fun _ hi _ hj ↦ π.injective (x.property.2 hi hj)⟩
  have hf (π : κ ≃ κ) : Continuous (f π) := Continuous.subtype_mk
    (continuous_pi fun j ↦ continuous_coord (π j)) _
  exact
  { toFun := f π
    invFun := f π.symm
    left_inv := fun x ↦ ext fun j ↦ by simp [f]
    right_inv := fun x ↦ ext fun j ↦ by simp [f]
    continuous_toFun := hf π
    continuous_invFun := hf _ }

/-- Homeomorphisms permuting the level sets. -/
private def Moves (x y : RationalCurve κ) : Prop :=
  ∃ (σ : κ × ℚ ≃ κ × ℚ) (g : RationalCurve κ ≃ₜ RationalCurve κ),
    (∀ p x, g x ∈ level (σ p) ↔ x ∈ level p) ∧ g x = y

private theorem Moves.trans {x y z : RationalCurve κ} (h : Moves x y) (h' : Moves y z) :
    Moves x z := by
  obtain ⟨σ, g, h1, rfl⟩ := h
  obtain ⟨τ, k, h2, rfl⟩ := h'
  exact ⟨σ.trans τ, g.trans k, fun p x ↦ (h2 (σ p) (g x)).trans (h1 p x), rfl⟩

/-- Points with rational coordinates in the same places can be exchanged. -/
private theorem moves_of_iff {x y : RationalCurve κ}
    (h : ∀ j, Irrational (x j) ↔ Irrational (y j)) : Moves x y := by
  have key (j : κ) : ∃ e : ℚ ≃o ℚ, lineIso e (x j) = y j ∧ (x j = y j → e = .refl ℚ) := by
    by_cases hj : x j = y j
    · exact ⟨.refl ℚ, by simpa using hj, fun _ ↦ rfl⟩
    by_cases hx : Irrational (x j)
    · obtain ⟨e, he⟩ := exists_lineIso_eq hx ((h j).1 hx)
      exact ⟨e, he, fun h ↦ (hj h).elim⟩
    · obtain ⟨p, hp⟩ : ∃ p : ℚ, (p : ℝ) = x j := by simpa [Irrational] using hx
      obtain ⟨q, hq⟩ : ∃ q : ℚ, (q : ℝ) = y j := by simpa [Irrational] using mt (h j).2 hx
      refine ⟨OrderIso.addRight (q - p), ?_, fun h ↦ (hj h).elim⟩
      rw [← hp, lineIso_cast, ← hq]
      simp
  choose e he he' using key
  have hc : {j | lineIso (e j) √2 ≠ √2}.Countable :=
    (x.property.1.union y.property.1).mono fun j hj ↦ by
      by_contra hn
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hn
      exact hj (by rw [he' j (hn.1.trans hn.2.symm), lineIso_refl])
  let σ : κ × ℚ ≃ κ × ℚ :=
    { toFun := fun p ↦ (p.1, e p.1 p.2)
      invFun := fun p ↦ (p.1, (e p.1).symm p.2)
      left_inv := fun p ↦ by simp
      right_inv := fun p ↦ by simp }
  exact ⟨σ, act e hc, fun p x ↦ lineIso_eq_cast, ext fun j ↦ he j⟩

private theorem moves_permute (π : κ ≃ κ) (x : RationalCurve κ) : Moves x (permute π x) := by
  refine ⟨π.symm.prodCongr (.refl ℚ), permute π, fun p x ↦ ?_, rfl⟩
  change x (π (π.symm p.1)) = p.2 ↔ x p.1 = p.2
  rw [π.apply_symm_apply]

/-- Two points can be exchanged if both have a rational coordinate or neither has one. -/
theorem exists_homeomorph {x y : RationalCurve κ}
    (h : (∃ j, ¬Irrational (x j)) ↔ ∃ j, ¬Irrational (y j)) :
    ∃ (σ : κ × ℚ ≃ κ × ℚ) (g : RationalCurve κ ≃ₜ RationalCurve κ),
      (∀ p x, g x ∈ level (σ p) ↔ x ∈ level p) ∧ g x = y := by
  classical
  by_cases hx : ∃ j, ¬Irrational (x j)
  · obtain ⟨i, hi⟩ := hx
    obtain ⟨j, hj⟩ := h.1 ⟨i, hi⟩
    refine Moves.trans (moves_permute (.swap i j) x) (moves_of_iff fun k ↦ ?_)
    change Irrational (x (Equiv.swap i j k)) ↔ _
    rw [← not_iff_not]
    refine ⟨fun hk ↦ ?_, fun hk ↦ ?_⟩
    · have := x.property.2 hk hi
      rw [Equiv.swap_apply_eq_iff, Equiv.swap_apply_left] at this
      rwa [this]
    · rw [y.property.2 hk hj, Equiv.swap_apply_right]
      exact hi
  · have hy := mt h.2 hx
    push Not at hx hy
    exact moves_of_iff fun k ↦ iff_of_true (hx k) (hy k)

/-- Boxes are recovered from finitely many level sets. -/
theorem exists_preserved {x : RationalCurve κ} {U : Set (RationalCurve κ)} (hU : IsOpen U)
    (hx : x ∈ U) : ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∃ F : Set (κ × ℚ), F.Finite ∧
      ∀ g : RationalCurve κ ≃ₜ RationalCurve κ, (∀ p ∈ F, ∀ y, g y ∈ level p ↔ y ∈ level p) →
        ∀ y ∈ V, g y ∈ V := by
  classical
  obtain ⟨F, r, s, hrs, hF⟩ := exists_box hU hx
  choose m hm using fun j ↦ exists_between (Rat.cast_lt.1 ((hrs j).1.trans (hrs j).2))
  refine ⟨_, isOpen_box F _ _, fun j _ ↦ hrs j, hF,
    ⋃ j ∈ F, {(j, r j), (j, m j), (j, s j)}, F.finite_toSet.biUnion fun j _ ↦ toFinite _,
    fun g hg y hy j hj ↦ ?_⟩
  have hg' (q : ℚ) (hq : q = r j ∨ q = m j ∨ q = s j) (z : RationalCurve κ) :
      g z j = q ↔ z j = q :=
    hg (j, q) (mem_iUnion₂.2 ⟨j, hj, by rcases hq with rfl | rfl | rfl <;> simp⟩) z
  let S : Set (RationalCurve κ) := box {j} (fun j ↦ r j) (fun j ↦ s j)
  have hS {z : RationalCurve κ} : z ∈ S ↔ z j ∈ Ioo (r j : ℝ) (s j) := by simp [S, box]
  let z : RationalCurve κ := (base κ).set j (m j) (.inr fun _ _ ↦ irrational_sqrt_two)
  have hz : z j = m j := set_same ..
  have hzS : z ∈ S := hS.2 (hz ▸ ⟨Rat.cast_lt.2 (hm j).1, Rat.cast_lt.2 (hm j).2⟩)
  have hI : OrdConnected ((fun x : RationalCurve κ ↦ g x j) '' S) :=
    ((isPreconnected_box _ _ _).image _
      ((continuous_coord j).comp g.continuous).continuousOn).ordConnected
  have h1 : (m j : ℝ) ∈ (fun x : RationalCurve κ ↦ g x j) '' S :=
    ⟨z, hzS, (hg' _ (.inr (.inl rfl)) z).2 hz⟩
  have h2 : g y j ∈ (fun x : RationalCurve κ ↦ g x j) '' S := ⟨y, hS.2 (hy j hj), rfl⟩
  constructor
  · by_contra! hlt
    obtain ⟨w, hw, he⟩ := hI.out h2 h1 ⟨hlt, Rat.cast_le.2 (hm j).1.le⟩
    exact (hS.1 hw).1.ne' ((hg' _ (.inl rfl) w).1 he)
  · by_contra! hlt
    obtain ⟨w, hw, he⟩ := hI.out h1 h2 ⟨Rat.cast_le.2 (hm j).2.le, hlt⟩
    exact (hS.1 hw).2.ne ((hg' _ (.inr (.inr rfl)) w).1 he)

end TopologyByExample.RationalCurve
