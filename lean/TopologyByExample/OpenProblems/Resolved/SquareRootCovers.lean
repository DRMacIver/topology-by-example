/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic

/-!
# Double covers by square roots

A map `a` of a compact space `Z` to the circle defines the double cover
`Cover a = {(z, w) | w ^ 2 = a z}` of `Z`. It is connected if `Z` is connected and `a` is not the
square of a map to the circle. We call `Z` flexible if for every nonempty open set `O` there is
such a map `a` which is constantly `1` outside `O`. We show that `Cover a` is flexible if `Z` is:
a map which is not a square and has a small support is lifted to one sheet of the cover. If the
lifted map were the square of `b`, the product of `b` with its translate by the involution of
`Cover a` would give a square root of the original map.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.OpenImagesOfIndecomposables

/-- Every nonempty open set supports a map to the circle which is not a square. -/
@[expose] public def Flexible (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ O : Set Z, IsOpen O → O.Nonempty → ∃ a : C(Z, Circle), (∀ z ∉ O, a z = 1) ∧
    ¬ ∃ b : C(Z, Circle), ∀ z, b z ^ 2 = a z

public theorem Flexible.of_homeomorph {Z Z' : Type*} [TopologicalSpace Z] [TopologicalSpace Z']
    (h : Flexible Z) (e : Z ≃ₜ Z') : Flexible Z' := by
  intro O hO hne
  obtain ⟨a, ha, hb⟩ := h (e ⁻¹' O) (hO.preimage e.continuous) (hne.preimage e.surjective)
  refine ⟨a.comp ⟨e.symm, e.symm.continuous⟩, fun z hz ↦ ha _ (by simpa using hz), ?_⟩
  rintro ⟨b, hb'⟩
  exact hb ⟨b.comp ⟨e, e.continuous⟩, fun z ↦ by simpa using hb' (e z)⟩

/-! ### Square roots in the circle -/

public theorem exists_sq (u : Circle) : ∃ w : Circle, w ^ 2 = u := by
  obtain ⟨t, rfl⟩ := Circle.exp_surjective u
  refine ⟨Circle.exp (t / 2), ?_⟩
  rw [sq, ← Circle.exp_add, add_halves]

public theorem eq_or_eq_neg {v w : Circle} (h : v ^ 2 = w ^ 2) : v = w ∨ v = -w := by
  have h1 : (v : ℂ) ^ 2 = (w : ℂ) ^ 2 := by exact_mod_cast congrArg (fun z : Circle ↦ (z : ℂ)) h
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 h1 with h | h
  · exact Or.inl (Circle.ext h)
  · exact Or.inr (Circle.ext h)

public theorem neg_ne_self (w : Circle) : -w ≠ w := by
  intro h
  have h1 : -(w : ℂ) = w := congrArg (fun z : Circle ↦ (z : ℂ)) h
  exact Circle.coe_ne_zero w (neg_eq_self.1 h1)

public theorem isOpenMap_sq : IsOpenMap fun w : Circle ↦ w ^ 2 := by
  intro V hV
  have h1 : (fun w : Circle ↦ w ^ 2) '' V =
      Circle.exp '' ((fun t : ℝ ↦ 2 * t) '' (Circle.exp ⁻¹' V)) := by
    ext u
    constructor
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨t, rfl⟩ := Circle.exp_surjective w
      exact ⟨2 * t, ⟨t, hw, rfl⟩, by dsimp only; rw [sq, ← Circle.exp_add, two_mul]⟩
    · rintro ⟨_, ⟨t, ht, rfl⟩, rfl⟩
      exact ⟨_, ht, by dsimp only; rw [sq, ← Circle.exp_add, two_mul]⟩
  rw [h1]
  exact isLocalHomeomorph_circleExp.isOpenMap _
    ((Homeomorph.mulLeft₀ (2 : ℝ) two_ne_zero).isOpenMap _ (hV.preimage Circle.exp.continuous))

/-! ### The cover -/

section Cover

variable {Z : Type*} [TopologicalSpace Z]

/-- The double cover given by the square roots of `a`. -/
@[expose] public def Cover (a : C(Z, Circle)) : Set (Z × Circle) := {p | p.2 ^ 2 = a p.1}

public theorem isClosed_cover (a : C(Z, Circle)) : IsClosed (Cover a) :=
  isClosed_eq (by fun_prop) (by fun_prop)

private theorem surjective_fst (a : C(Z, Circle)) : Surjective fun p : Cover a ↦ p.val.1 := by
  intro z
  obtain ⟨w, hw⟩ := exists_sq (a z)
  exact ⟨⟨(z, w), hw⟩, rfl⟩

/-- The projection of the cover is open. -/
public theorem isOpenMap_fst (a : C(Z, Circle)) : IsOpenMap fun p : Cover a ↦ p.val.1 := by
  intro O hO
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  refine isOpen_iff_mem_nhds.2 ?_
  rintro _ ⟨⟨⟨z, w⟩, hp⟩, hpO, rfl⟩
  obtain ⟨A, B, hA, hB, hz, hw, hAB⟩ := isOpen_prod_iff.1 hO' z w hpO
  have h1 : IsOpen ((fun w : Circle ↦ w ^ 2) '' B) := isOpenMap_sq B hB
  filter_upwards [hA.mem_nhds hz,
    (h1.preimage a.continuous).mem_nhds
      (show a z ∈ (fun w : Circle ↦ w ^ 2) '' B from ⟨w, hw, hp⟩)] with z' hz' hz''
  obtain ⟨w', hw', h⟩ := hz''
  exact ⟨⟨(z', w'), h⟩, hAB ⟨hz', hw'⟩, rfl⟩

private instance [CompactSpace Z] (a : C(Z, Circle)) : CompactSpace (Cover a) :=
  isCompact_iff_compactSpace.1 (isClosed_cover a).isCompact

/-- The cover is connected if the map is not a square. -/
public theorem connectedSpace_cover [CompactSpace Z] [T2Space Z] [ConnectedSpace Z]
    {a : C(Z, Circle)} (ha : ¬ ∃ b : C(Z, Circle), ∀ z, b z ^ 2 = a z) :
    ConnectedSpace (Cover a) := by
  have hc : Continuous fun p : Cover a ↦ p.val.1 := by fun_prop
  have hne : Nonempty (Cover a) := ⟨(surjective_fst a (Classical.arbitrary Z)).choose⟩
  refine { toPreconnectedSpace := preconnectedSpace_iff_clopen.2 fun P hP ↦ ?_, toNonempty := hne }
  by_contra! H
  have himg {Q : Set (Cover a)} (hQ : IsClopen Q) (h : Q.Nonempty) :
      (fun p : Cover a ↦ p.val.1) '' Q = univ :=
    (isClopen_iff.1 ⟨hc.isClosedMap _ hQ.1, isOpenMap_fst a _ hQ.2⟩).resolve_left
      (h.image _).ne_empty
  have h1 := himg hP H.1
  have h2 := himg hP.compl (nonempty_compl.2 H.2)
  have hinj {p q : Cover a} (hp : p ∈ P) (hq : q ∈ P) (h : p.val.1 = q.val.1) : p = q := by
    by_contra hpq
    obtain ⟨r, hr, hrp⟩ : p.val.1 ∈ (fun p : Cover a ↦ p.val.1) '' Pᶜ := h2 ▸ mem_univ _
    have hrp : r.val.1 = p.val.1 := hrp
    have hp2 : p.val.2 ^ 2 = a p.val.1 := p.property
    have hq2 : q.val.2 ^ 2 = a q.val.1 := q.property
    have hr2 : r.val.2 ^ 2 = a r.val.1 := r.property
    rcases eq_or_eq_neg (show r.val.2 ^ 2 = p.val.2 ^ 2 by rw [hr2, hp2, hrp]) with h3 | h3
    · exact hr ((Subtype.ext (Prod.ext hrp h3) : r = p) ▸ hp)
    · rcases eq_or_eq_neg (show q.val.2 ^ 2 = p.val.2 ^ 2 by rw [hq2, hp2, h]) with h4 | h4
      · exact hpq (Subtype.ext (Prod.ext h h4.symm))
      · exact hr ((Subtype.ext (Prod.ext (hrp.trans h) (h3.trans h4.symm)) : r = q) ▸ hq)
  let e : P ≃ Z := Equiv.ofBijective (fun p ↦ p.val.val.1)
    ⟨fun p q h ↦ Subtype.ext (hinj p.property q.property h), fun z ↦ by
      obtain ⟨p, hp, hpz⟩ : z ∈ (fun p : Cover a ↦ p.val.1) '' P := h1 ▸ mem_univ z
      exact ⟨⟨p, hp⟩, hpz⟩⟩
  have hPc : CompactSpace P := isCompact_iff_compactSpace.1 hP.1.isCompact
  let e' : P ≃ₜ Z := Continuous.homeoOfEquivCompactToT2 (f := e) (by
    change Continuous fun p : P ↦ p.val.val.1
    fun_prop)
  refine ha ⟨⟨fun z ↦ (e'.symm z).val.val.2, by fun_prop⟩, fun z ↦ ?_⟩
  have h3 : (e'.symm z).val.val.2 ^ 2 = a (e'.symm z).val.val.1 := (e'.symm z).val.property
  have h4 : (e'.symm z).val.val.1 = z := e'.apply_symm_apply z
  rw [h4] at h3
  exact h3

/-- The cover of a flexible space is flexible. -/
public theorem Flexible.cover (hZ : Flexible Z) (a : C(Z, Circle)) : Flexible (Cover a) := by
  classical
  intro O hO hne
  obtain ⟨⟨⟨z₀, w₀⟩, hp₀⟩, h₀⟩ := hne
  have hp₀' : w₀ ^ 2 = a z₀ := hp₀
  -- the side of a point
  let s (p : Cover a) : ℝ := (p.val.2 * w₀⁻¹ : Circle).val.re
  have hs : Continuous s := by fun_prop
  let S : Set (Cover a) := {p | 0 < s p}
  have hS : IsOpen S := isOpen_lt continuous_const hs
  let U₁ : Set Z := {z | 0 < (a z * (w₀⁻¹) ^ 2 : Circle).val.re}
  have hU₁ : IsOpen U₁ := isOpen_lt continuous_const (by fun_prop)
  have hsU (p : Cover a) (hp : p.val.1 ∈ U₁) : s p ≠ 0 := by
    intro h0
    have h1 : p.val.2 ^ 2 = a p.val.1 := p.property
    have h2 : 0 < ((p.val.2 * w₀⁻¹ : Circle) ^ 2 : Circle).val.re := by
      rw [mul_pow, h1]; exact hp
    rw [sq, Circle.coe_mul, Complex.mul_re] at h2
    have h0 : (p.val.2 * w₀⁻¹ : Circle).val.re = 0 := h0
    rw [h0] at h2
    nlinarith [mul_self_nonneg (p.val.2 * w₀⁻¹ : Circle).val.im]
  let U : Set Z := U₁ ∩ (fun p : Cover a ↦ p.val.1) '' (O ∩ S)
  have hU : IsOpen U := hU₁.inter (isOpenMap_fst a _ (hO.inter hS))
  have hz₀ : z₀ ∈ U := by
    refine ⟨?_, ⟨⟨(z₀, w₀), hp₀⟩, ⟨h₀, ?_⟩, rfl⟩⟩
    · change 0 < (a z₀ * (w₀⁻¹) ^ 2 : Circle).val.re
      rw [← hp₀', ← mul_pow, mul_inv_cancel]
      simp
    · change 0 < (w₀ * w₀⁻¹ : Circle).val.re
      rw [mul_inv_cancel]
      simp
  obtain ⟨c, hc, hcb⟩ := hZ U hU ⟨z₀, hz₀⟩
  -- the involution
  let τ (p : Cover a) : Cover a := ⟨(p.val.1, -p.val.2), by
    change (-p.val.2) ^ 2 = _
    rw [neg_sq]
    exact p.property⟩
  have hτ : Continuous τ := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  have hsτ (p) : s (τ p) = - s p := by
    simp only [s, τ, neg_mul]
    rw [show ((-(p.val.2 * w₀⁻¹) : Circle) : ℂ) = -((p.val.2 * w₀⁻¹ : Circle) : ℂ) by rfl,
      Complex.neg_re]
  have hττ (p) : τ (τ p) = p := Subtype.ext (Prod.ext rfl (neg_neg _))
  have hc0 (p : Cover a) (h : s p = 0) : c p.val.1 = 1 := hc _ fun h' ↦ hsU p h'.1 h
  let g (p : Cover a) : Circle := if 0 ≤ s p then c p.val.1 else 1
  have hg : Continuous g := Continuous.if_le (by fun_prop) continuous_const continuous_const hs
    fun p hp ↦ hc0 p hp.symm
  have hgg (p) : g p * g (τ p) = c p.val.1 := by
    simp only [g, hsτ]
    have h1 : (τ p).val.1 = p.val.1 := rfl
    rcases lt_trichotomy (s p) 0 with h | h | h
    · rw [ite_eq_right h.not_ge, ite_eq_left (by linarith), one_mul, h1]
    · rw [h, neg_zero, ite_eq_left le_rfl, h1, hc0 p h, one_mul]
    · rw [ite_eq_left h.le, ite_eq_right (by linarith), mul_one]
  refine ⟨⟨g, hg⟩, fun p hp ↦ ?_, ?_⟩
  · change g p = 1
    by_contra h
    have h1 : 0 ≤ s p := by
      by_contra h2
      exact h (ite_eq_right h2)
    have h2 : p.val.1 ∈ U := by
      by_contra h2
      exact h ((ite_eq_left h1).trans (hc _ h2))
    have h3 : 0 < s p := lt_of_le_of_ne h1 (hsU p h2.1).symm
    obtain ⟨q, ⟨hqO, hqS⟩, hqp⟩ := h2.2
    have hqp : q.val.1 = p.val.1 := hqp
    have hp2 : p.val.2 ^ 2 = a p.val.1 := p.property
    have hq2 : q.val.2 ^ 2 = a q.val.1 := q.property
    rcases eq_or_eq_neg (show q.val.2 ^ 2 = p.val.2 ^ 2 by rw [hp2, hq2, hqp]) with h4 | h4
    · exact hp ((Subtype.ext (Prod.ext hqp h4) : q = p) ▸ hqO)
    · have h5 : q = τ p := Subtype.ext (Prod.ext hqp h4)
      have h6 : 0 < s q := hqS
      rw [h5, hsτ] at h6
      linarith
  · rintro ⟨b, hb⟩
    have hq : IsQuotientMap fun p : Cover a ↦ p.val.1 :=
      (isOpenMap_fst a).isQuotientMap (by fun_prop) (surjective_fst a)
    let bb : C(Cover a, Circle) := ⟨fun p ↦ b p * b (τ p), by fun_prop⟩
    have hbb (p q : Cover a) (h : p.val.1 = q.val.1) : bb p = bb q := by
      have hp2 : p.val.2 ^ 2 = a p.val.1 := p.property
      have hq2 : q.val.2 ^ 2 = a q.val.1 := q.property
      rcases eq_or_eq_neg (show p.val.2 ^ 2 = q.val.2 ^ 2 by rw [hp2, hq2, h]) with h4 | h4
      · rw [(Subtype.ext (Prod.ext h h4) : p = q)]
      · rw [(Subtype.ext (Prod.ext h h4) : p = τ q)]
        change b (τ q) * b (τ (τ q)) = b q * b (τ q)
        rw [hττ, mul_comm]
    choose l hl using surjective_fst a
    have hl' : Continuous fun z ↦ bb (l z) := by
      refine hq.continuous_iff.2 ?_
      convert! bb.continuous using 1
      ext1 p
      exact hbb _ _ (hl _)
    refine hcb ⟨⟨_, hl'⟩, fun z ↦ ?_⟩
    change (b (l z) * b (τ (l z))) ^ 2 = c z
    rw [mul_pow, hb, hb]
    refine (hgg (l z)).trans ?_
    rw [show (l z).val.1 = z from hl z]

end Cover

end TopologyByExample.OpenProblems.Resolved.OpenImagesOfIndecomposables
