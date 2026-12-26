/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.Shift

/-!
# Hausdorff topological vector spaces are basically homogeneous

Every Hausdorff real topological vector space has a base of open sets any two of which are mapped
onto each other by a homeomorphism of the space onto itself.

If some neighbourhood of `0` contains no line, then the translates of the open unit balls of gauges
without nontrivial zeros form such a base. Otherwise the base consists of the images of an open half
space `{x | 0 < s x}` under homeomorphisms of the space. Here `s : V → ℝ` is continuous and
satisfies `s (x + t • e) = s x + t` for some vector `e ≠ 0`; in general there is no linear function
with this property. Any two half spaces of this kind are equivalent, and a half space can be mapped
onto a set which lies close to a small line.

The question is due to M. Matveev; the locally convex case was settled by S. Shkarin (see
*Open Problems in Topology II*, Chapter 67).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BasicHomogeneity

section equivalence

variable {V : Type*} [TopologicalSpace V]

/-- Two sets are equivalent if a homeomorphism of the space maps one onto the other. -/
@[expose] def Eqv (U W : Set V) : Prop := ∃ h : V ≃ₜ V, h '' U = W

theorem Eqv.symm {U W : Set V} (h : Eqv U W) : Eqv W U := by
  obtain ⟨h, rfl⟩ := h
  exact ⟨h.symm, h.symm_image_image U⟩

theorem Eqv.trans {U W O : Set V} (h : Eqv U W) (h' : Eqv W O) : Eqv U O := by
  obtain ⟨h, rfl⟩ := h
  obtain ⟨h', rfl⟩ := h'
  exact ⟨h.trans h', by rw [image_image]; rfl⟩

/-- Two mutually inverse continuous maps define an equivalence. -/
theorem Eqv.of_maps {U W : Set V} (f f' : V → V) (hf : Continuous f) (hf' : Continuous f')
    (h : ∀ x, f' (f x) = x) (h' : ∀ x, f (f' x) = x) (H : ∀ x, f x ∈ W ↔ x ∈ U) : Eqv U W := by
  refine ⟨⟨⟨f, f', h, h'⟩, hf, hf'⟩, ?_⟩
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact (H x).2 hx
  · intro hy
    refine ⟨f' y, (H _).1 ?_, h' y⟩
    rwa [h']

end equivalence

section half

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V] [IsTopologicalAddGroup V]
  [ContinuousSMul ℝ V]

/-- Half spaces for the same direction are equivalent. -/
theorem eqv_half {e : V} {s s' : V → ℝ} (h : IsShift e s) (h' : IsShift e s') :
    Eqv {x | 0 < s x} {x | 0 < s' x} := by
  have hc := h.continuous
  have hc' := h'.continuous
  refine Eqv.of_maps (fun x => x + (s x - s' x) • e) (fun x => x + (s' x - s x) • e)
    (by fun_prop) (by fun_prop) (fun x => ?_) (fun x => ?_) fun x => ?_
  · rw [h.add_smul, h'.add_smul, add_assoc, ← add_smul]
    ring_nf
    simp
  · rw [h.add_smul, h'.add_smul, add_assoc, ← add_smul]
    ring_nf
    simp
  · rw [mem_ofPred_eq, h'.add_smul, add_sub_cancel]
    rfl

/-- The two half spaces of a coordinate are equivalent. -/
theorem eqv_neg {e : V} {s : V → ℝ} (h : IsShift e s) : Eqv {x | 0 < s x} {x | s x < 0} := by
  have hc := h.continuous
  have hf : ∀ x, x + (-2 * s x) • e + (-2 * s (x + (-2 * s x) • e)) • e = x := fun x => by
    rw [h.add_smul, add_assoc, ← add_smul]
    ring_nf
    simp
  refine Eqv.of_maps (fun x => x + (-2 * s x) • e) (fun x => x + (-2 * s x) • e)
    (by fun_prop) (by fun_prop) hf hf fun x => ?_
  rw [mem_ofPred_eq, h.add_smul, mem_ofPred_eq]
  constructor <;> intro h <;> linarith

/-- Half spaces for proportional directions are equivalent. -/
theorem eqv_half_smul {e : V} {c : ℝ} (hc : c ≠ 0) {s s' : V → ℝ} (h : IsShift e s)
    (h' : IsShift (c • e) s') : Eqv {x | 0 < s x} {x | 0 < s' x} := by
  have h1 : IsShift e fun x => c * s' x := ⟨h'.continuous.const_mul c, fun x t => by
    have := h'.add_smul x (t / c)
    rw [smul_smul, div_mul_cancel₀ _ hc] at this
    rw [this, mul_add, mul_div_cancel₀ _ hc]⟩
  rcases hc.lt_or_gt with hc | hc
  · have h2 := (eqv_half h h1).trans (eqv_neg h1)
    have h3 : {x | c * s' x < 0} = {x | 0 < s' x} := by
      ext x
      exact ⟨fun h => pos_of_mul_neg_right h hc.le, fun h => mul_neg_of_neg_of_pos hc h⟩
    rwa [h3] at h2
  · have h2 := eqv_half h h1
    have h3 : {x | 0 < c * s' x} = {x | 0 < s' x} := by
      ext x
      exact mul_pos_iff_of_pos_left hc
    rwa [h3] at h2

/-- A coordinate for `e` which does not depend on the direction `e'`. -/
theorem exists_isShift_invariant [T2Space V] {e e' : V} (h : e ∉ Submodule.span ℝ {e'}) :
    ∃ s, IsShift e s ∧ ∀ x (t : ℝ), s (x + t • e') = s x := by
  let P := Submodule.span ℝ {e'}
  have hP : IsClosed (P : Set V) := P.isClosed_of_finiteDimensional
  have : T3Space (V ⧸ P) := inferInstance
  obtain ⟨s, hs⟩ := exists_isShift (V := V ⧸ P) (e := P.mkQ e)
    fun h0 => h ((Submodule.Quotient.mk_eq_zero P).1 h0)
  refine ⟨fun x => s (P.mkQ x), ⟨hs.continuous.comp P.continuous_mkQ, fun x t => ?_⟩, fun x t => ?_⟩
  · rw [map_add, map_smul, hs.add_smul]
  · have h1 : P.mkQ (t • e') = 0 :=
      (Submodule.Quotient.mk_eq_zero P).2 (P.smul_mem t (Submodule.mem_span_singleton_self e'))
    beta_reduce
    rw [map_add, h1, add_zero]

/-- Any two half spaces are equivalent. -/
theorem eqv_half_half [T2Space V] {e e' : V} (he' : e' ≠ 0) {s s' : V → ℝ}
    (h : IsShift e s) (h' : IsShift e' s') : Eqv {x | 0 < s x} {x | 0 < s' x} := by
  by_cases h1 : e' ∈ Submodule.span ℝ {e}
  · obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 h1
    exact eqv_half_smul (fun hc => he' (by rw [hc, zero_smul])) h h'
  by_cases h2 : e ∈ Submodule.span ℝ {e'}
  · obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 h2
    have hc : c ≠ 0 := by
      rintro rfl
      have h3 := h.add_smul 0 1
      rw [zero_smul, smul_zero, add_zero] at h3
      linarith
    exact (eqv_half_smul hc h' h).symm
  obtain ⟨r, hr, hr'⟩ := exists_isShift_invariant h2
  obtain ⟨r', hq, hq'⟩ := exists_isShift_invariant h1
  refine (eqv_half h hr).trans (Eqv.trans ?_ (eqv_half hq h'))
  have hc := hr.continuous
  have hc' := hq.continuous
  have h3 : ∀ x, r (x + (r' x - r x) • e + (r x - r' x) • e') = r' x := fun x => by
    rw [hr', hr.add_smul, add_sub_cancel]
  have h4 : ∀ x, r' (x + (r' x - r x) • e + (r x - r' x) • e') = r x := fun x => by
    rw [hq.add_smul, hq', add_sub_cancel]
  have hf : ∀ x, (fun x => x + (r' x - r x) • e + (r x - r' x) • e')
      ((fun x => x + (r' x - r x) • e + (r x - r' x) • e') x) = x := fun x => by
    beta_reduce
    rw [h3, h4]
    module
  have hfc : Continuous fun x => x + (r' x - r x) • e + (r x - r' x) • e' := by fun_prop
  refine Eqv.of_maps _ _ hfc hfc hf hf fun x => ?_
  rw [mem_ofPred_eq, h4]
  rfl

/-- A half space is equivalent to a set which is thin in the directions transversal to `e`. -/
theorem eqv_thin {e : V} {s g : V → ℝ} (h : IsShift e s) (hg : IsGauge g)
    (hge : ∀ x (t : ℝ), g (x + t • e) = g x) :
    Eqv {x | 0 < s x} {x | g x * (1 + |s x|) < s x} := by
  have hc := h.continuous
  have hc' := hg.continuous
  have h1 : Eqv {x | 0 < s x} {x | g x < s x} := by
    refine Eqv.of_maps (fun x => x + g x • e) (fun x => x + (-g x) • e) (by fun_prop)
      (by fun_prop) (fun x => ?_) (fun x => ?_) fun x => ?_
    · rw [hge]
      module
    · rw [hge]
      module
    · rw [mem_ofPred_eq, hge, h.add_smul, mem_ofPred_eq]
      exact lt_add_iff_pos_left _
  refine h1.trans ?_
  let f : (ℝ → ℝ) → V → V := fun l x => l (s x) • x + (s x - s (l (s x) • x)) • e
  have hs : ∀ l x, s (f l x) = s x := fun l x => by
    rw [show f l x = l (s x) • x + (s x - s (l (s x) • x)) • e from rfl, h.add_smul, add_sub_cancel]
  have hgf : ∀ l x, g (f l x) = |l (s x)| * g x := fun l x => by
    rw [show f l x = l (s x) • x + (s x - s (l (s x) • x)) • e from rfl, hge, hg.smul]
  have hinv : ∀ l l' : ℝ → ℝ, (∀ t, l' t * l t = 1) → ∀ x, f l' (f l x) = x := fun l l' hl x => by
    have h2 : l' (s x) • f l x = x + (l' (s x) * (s x - s (l (s x) • x))) • e := by
      rw [show f l x = l (s x) • x + (s x - s (l (s x) • x)) • e from rfl, smul_add, smul_smul,
        smul_smul, hl, one_smul]
    rw [show f l' (f l x) = l' (s (f l x)) • f l x +
      (s (f l x) - s (l' (s (f l x)) • f l x)) • e from rfl, hs, h2, h.add_smul]
    module
  have hpos : ∀ t : ℝ, 0 < 1 + |t| := fun t => by positivity
  have hl : Continuous fun t : ℝ => (1 + |t|)⁻¹ :=
    (continuous_const.add continuous_abs).inv₀ fun t => (hpos t).ne'
  refine Eqv.of_maps (f fun t => (1 + |t|)⁻¹) (f fun t => 1 + |t|) ?_ ?_
    (hinv _ _ fun t => mul_inv_cancel₀ (hpos t).ne')
    (hinv _ _ fun t => inv_mul_cancel₀ (hpos t).ne') fun x => ?_
  · have h2 : Continuous fun x => (1 + |s x|)⁻¹ • x := (hl.comp hc).smul continuous_id
    exact h2.add ((hc.sub (hc.comp h2)).smul continuous_const)
  · have h2 : Continuous fun x => (1 + |s x|) • x :=
      ((continuous_const.add continuous_abs).comp hc).smul continuous_id
    exact h2.add ((hc.sub (hc.comp h2)).smul continuous_const)
  · rw [mem_ofPred_eq, hs (fun t => (1 + |t|)⁻¹), hgf (fun t => (1 + |t|)⁻¹),
      abs_of_pos (inv_pos.2 (hpos _)), mul_right_comm,
      inv_mul_cancel₀ (hpos _).ne', one_mul]
    rfl

/-- The base in the case that every neighbourhood of `0` contains a line. -/
theorem exists_basis_of_lines [T2Space V]
    (hB : ∀ O ∈ 𝓝 (0 : V), ∃ e ≠ 0, ∀ t : ℝ, t • e ∈ O) :
    ∃ ℬ : Set (Set V), IsTopologicalBasis ℬ ∧ ∀ U ∈ ℬ, ∀ W ∈ ℬ, Eqv U W := by
  let ℬ : Set (Set V) := {W | ∃ e s, e ≠ 0 ∧ IsShift e s ∧ Eqv {x | 0 < s x} W}
  refine ⟨ℬ, isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU => ?_, ?_⟩
  · rintro _ ⟨e, s, -, hs, h, rfl⟩
    exact h.isOpenMap _ (isOpen_lt continuous_const hs.continuous)
  · have hN : (fun v => x + v) ⁻¹' U ∈ 𝓝 (0 : V) :=
      (continuous_const_add x).continuousAt.preimage_mem_nhds (by
        rw [add_zero]
        exact hU.mem_nhds hx)
    obtain ⟨N, hN, hNU⟩ := exists_nhds_half_neg hN
    obtain ⟨O, hO, hON⟩ := exists_nhds_zero_half hN
    obtain ⟨e, he, heO⟩ := hB O hO
    obtain ⟨s, hs⟩ := exists_isShift he
    let P := Submodule.span ℝ {e}
    have hO' : P.mkQ '' O ∈ 𝓝 0 := by
      have := P.isOpenMap_mkQ.image_mem_nhds hO
      rwa [map_zero] at this
    obtain ⟨g, hg, hgO⟩ := exists_gauge hO'
    have hG : IsGauge fun x => g (P.mkQ x) := ⟨hg.continuous.comp P.continuous_mkQ,
      fun x => hg.nonneg _, fun c x => by rw [map_smul, hg.smul]⟩
    have hGe : ∀ x (t : ℝ), g (P.mkQ (x + t • e)) = g (P.mkQ x) := fun x t => by
      have h1 : P.mkQ (t • e) = 0 :=
        (Submodule.Quotient.mk_eq_zero P).2 (P.smul_mem t (Submodule.mem_span_singleton_self e))
      rw [map_add, h1, add_zero]
    have hE := eqv_thin hs hG hGe
    let W : Set V := {x | g (P.mkQ x) * (1 + |s x|) < s x}
    have hWN : W ⊆ N := by
      intro z hz
      have hz : g (P.mkQ z) * (1 + |s z|) < s z := hz
      have h0 := hg.nonneg (P.mkQ z)
      have h1 : g (P.mkQ z) < 1 := by
        by_contra hge
        have h2 := le_abs_self (s z)
        nlinarith [abs_nonneg (s z), not_lt.1 hge]
      obtain ⟨o, ho, hoz⟩ := hgO h1
      have h2 : z - o ∈ P := (Submodule.Quotient.eq P).1 hoz.symm
      obtain ⟨t, ht⟩ := Submodule.mem_span_singleton.1 h2
      have := hON o ho _ (heO t)
      rwa [ht, add_sub_cancel] at this
    obtain ⟨w, hw⟩ : W.Nonempty := by
      obtain ⟨h, hW⟩ := hE
      refine ⟨h ((1 - s 0) • e), ?_⟩
      change _ ∈ {x | g (P.mkQ x) * (1 + |s x|) < s x}
      rw [← hW]
      refine mem_image_of_mem h ?_
      have := hs.add_smul 0 (1 - s 0)
      rw [zero_add] at this
      rw [mem_ofPred_eq, this]
      norm_num
    refine ⟨(fun y => (x - w) + y) '' W, ⟨e, s, he, hs, hE.trans
      ⟨Homeomorph.addLeft (x - w), rfl⟩⟩, ⟨w, hw, sub_add_cancel x w⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    have := hNU y (hWN hy) w (hWN hw)
    change x - w + y ∈ U
    rw [show x - w + y = x + (y - w) by abel]
    exact this
  · rintro U ⟨e, s, he, hs, h⟩ W ⟨e', s', he', hs', h'⟩
    exact h.symm.trans ((eqv_half_half he' hs hs').trans h')

end half

section ball

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V] [IsTopologicalAddGroup V]
  [ContinuousSMul ℝ V]

omit [IsTopologicalAddGroup V] in
/-- A map which multiplies each vector by a number, and is the identity near `0`. -/
private theorem continuous_radial [T1Space V] {g m : V → ℝ} (hg : IsGauge g)
    (hm : ContinuousOn m {0}ᶜ) (h : ∀ x, g x ≤ 1 / 2 → m x • x = x) :
    Continuous fun x => m x • x := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  by_cases hx : x = 0
  · subst hx
    refine continuousAt_id.congr ?_
    have : ∀ᶠ x in 𝓝 (0 : V), g x < 1 / 2 :=
      hg.continuous.continuousAt.eventually_lt_const (by rw [hg.zero]; norm_num)
    exact this.mono fun y hy => (h y hy.le).symm
  · exact (hm.continuousAt (isOpen_compl_singleton.mem_nhds hx)).smul continuousAt_id

private noncomputable def th (c t : ℝ) : ℝ := min t (1 / 2 + c * (t - 1 / 2))

private noncomputable def et (c t : ℝ) : ℝ := max t (1 / 2 + (t - 1 / 2) / c)

private theorem th_of_le {c t : ℝ} (hc : c ≤ 1) (ht : t ≤ 1 / 2) : th c t = t :=
  min_eq_left (by nlinarith)

private theorem et_of_le {c t : ℝ} (hc0 : 0 < c) (hc : c ≤ 1) (ht : t ≤ 1 / 2) : et c t = t := by
  refine max_eq_left ?_
  have : (t - 1 / 2) / c ≤ t - 1 / 2 := by
    rw [div_le_iff₀ hc0]
    nlinarith
  linarith

private theorem th_of_ge {c t : ℝ} (hc : c ≤ 1) (ht : 1 / 2 ≤ t) :
    th c t = 1 / 2 + c * (t - 1 / 2) := min_eq_right (by nlinarith)

private theorem et_of_ge {c t : ℝ} (hc0 : 0 < c) (hc : c ≤ 1) (ht : 1 / 2 ≤ t) :
    et c t = 1 / 2 + (t - 1 / 2) / c := by
  refine max_eq_right ?_
  have : t - 1 / 2 ≤ (t - 1 / 2) / c := by
    rw [le_div_iff₀ hc0]
    nlinarith
  linarith

private theorem et_th {c t : ℝ} (hc0 : 0 < c) (hc : c ≤ 1) : et c (th c t) = t := by
  rcases le_total t (1 / 2) with h | h
  · rw [th_of_le hc h, et_of_le hc0 hc h]
  · rw [th_of_ge hc h, et_of_ge hc0 hc (by nlinarith)]
    field_simp
    ring

private theorem th_et {c t : ℝ} (hc0 : 0 < c) (hc : c ≤ 1) : th c (et c t) = t := by
  rcases le_total t (1 / 2) with h | h
  · rw [et_of_le hc0 hc h, th_of_le hc h]
  · have : 0 ≤ (t - 1 / 2) / c := div_nonneg (by linarith) hc0.le
    rw [et_of_ge hc0 hc h, th_of_ge hc (by linarith)]
    field_simp
    ring

private theorem th_pos {c t : ℝ} (hc0 : 0 < c) (hc : c ≤ 1) (ht : 0 < t) : 0 < th c t := by
  rcases le_total t (1 / 2) with h | h
  · rwa [th_of_le hc h]
  · rw [th_of_ge hc h]
    nlinarith

private theorem et_pos {c t : ℝ} (ht : 0 < t) : 0 < et c t := ht.trans_le (le_max_left _ _)

omit [IsTopologicalAddGroup V] in
/-- The open unit balls of two comparable gauges without nontrivial zeros are equivalent. -/
private theorem eqv_ball_of_le [T1Space V] {g g' : V → ℝ} (hg : IsGauge g) (hg' : IsGauge g')
    (h0 : ∀ x, g x = 0 → x = 0) (hle : ∀ x, g x ≤ g' x) : Eqv {x | g x < 1} {x | g' x < 1} := by
  have hpos : ∀ x ≠ 0, 0 < g x := fun x hx =>
    lt_of_le_of_ne (hg.nonneg x) fun h => hx (h0 x h.symm)
  have hpos' : ∀ x ≠ 0, 0 < g' x := fun x hx => (hpos x hx).trans_le (hle x)
  let c : V → ℝ := fun x => g x / (2 * g' x - g x)
  have hden : ∀ x ≠ 0, 0 < 2 * g' x - g x := fun x hx => by linarith [hle x, hpos' x hx]
  have hc0 : ∀ x ≠ 0, 0 < c x := fun x hx => div_pos (hpos x hx) (hden x hx)
  have hc1 : ∀ x ≠ 0, c x ≤ 1 := fun x hx => (div_le_one (hden x hx)).2 (by linarith [hle x])
  have hcs : ∀ (a : ℝ) x, a ≠ 0 → c (a • x) = c x := fun a x ha => by
    simp only [c]
    rw [hg.smul, hg'.smul, show 2 * (|a| * g' x) - |a| * g x = |a| * (2 * g' x - g x) by ring,
      mul_div_mul_left _ _ (abs_ne_zero.2 ha)]
  have hgc := hg.continuous
  have hgc' := hg'.continuous
  have hcc : ContinuousOn c {0}ᶜ :=
    hgc.continuousOn.div (by fun_prop) fun x hx => (hden x hx).ne'
  have hg'0 : ∀ x ∈ ({0}ᶜ : Set V), g' x ≠ 0 := fun x hx => (hpos' x hx).ne'
  let m : V → ℝ := fun x => th (c x) (g' x) / g' x
  let m' : V → ℝ := fun x => et (c x) (g' x) / g' x
  have hmc : ContinuousOn m {0}ᶜ := by
    refine ContinuousOn.div ?_ hgc'.continuousOn hg'0
    exact ContinuousOn.inf hgc'.continuousOn
      (continuousOn_const.add (hcc.mul (hgc'.continuousOn.sub continuousOn_const)))
  have hmc' : ContinuousOn m' {0}ᶜ := by
    refine ContinuousOn.div ?_ hgc'.continuousOn hg'0
    exact ContinuousOn.sup hgc'.continuousOn (continuousOn_const.add
      ((hgc'.continuousOn.sub continuousOn_const).div hcc fun x hx => (hc0 x hx).ne'))
  have hmpos : ∀ x ≠ 0, 0 < m x := fun x hx =>
    div_pos (th_pos (hc0 x hx) (hc1 x hx) (hpos' x hx)) (hpos' x hx)
  have hmpos' : ∀ x ≠ 0, 0 < m' x := fun x hx => div_pos (et_pos (hpos' x hx)) (hpos' x hx)
  have hgm : ∀ x ≠ 0, g' (m x • x) = th (c x) (g' x) := fun x hx => by
    rw [hg'.smul, abs_of_pos (hmpos x hx), div_mul_cancel₀ _ (hpos' x hx).ne']
  have hgm' : ∀ x ≠ 0, g' (m' x • x) = et (c x) (g' x) := fun x hx => by
    rw [hg'.smul, abs_of_pos (hmpos' x hx), div_mul_cancel₀ _ (hpos' x hx).ne']
  refine Eqv.of_maps (fun x => m x • x) (fun x => m' x • x)
    (continuous_radial hg' hmc fun x hx => ?_) (continuous_radial hg' hmc' fun x hx => ?_)
    (fun x => ?_) (fun x => ?_) fun x => ?_
  · by_cases h : x = 0
    · rw [h, smul_zero]
    · rw [show m x = 1 by
        change th (c x) (g' x) / g' x = 1
        rw [th_of_le (hc1 x h) hx, div_self (hpos' x h).ne'], one_smul]
  · by_cases h : x = 0
    · rw [h, smul_zero]
    · rw [show m' x = 1 by
        change et (c x) (g' x) / g' x = 1
        rw [et_of_le (hc0 x h) (hc1 x h) hx, div_self (hpos' x h).ne'], one_smul]
  · by_cases h : x = 0
    · simp [h]
    · have h1 : m' (m x • x) = g' x / th (c x) (g' x) := by
        change et (c (m x • x)) (g' (m x • x)) / g' (m x • x) = _
        rw [hgm x h, hcs _ _ (hmpos x h).ne', et_th (hc0 x h) (hc1 x h)]
      rw [h1, smul_smul, div_mul_div_cancel₀ (th_pos (hc0 x h) (hc1 x h) (hpos' x h)).ne',
        div_self (hpos' x h).ne', one_smul]
  · by_cases h : x = 0
    · simp [h]
    · have h1 : m (m' x • x) = g' x / et (c x) (g' x) := by
        change th (c (m' x • x)) (g' (m' x • x)) / g' (m' x • x) = _
        rw [hgm' x h, hcs _ _ (hmpos' x h).ne', th_et (hc0 x h) (hc1 x h)]
      rw [h1, smul_smul, div_mul_div_cancel₀ (et_pos (hpos' x h)).ne',
        div_self (hpos' x h).ne', one_smul]
  · rw [mem_ofPred_eq, mem_ofPred_eq]
    by_cases h : x = 0
    · rw [h, smul_zero, hg.zero, hg'.zero]
    · rw [hgm x h]
      have h1 := hle x
      have h2 := hden x h
      have h3 : c x * (2 * g' x - g x) = g x := div_mul_cancel₀ _ h2.ne'
      have h4 := hpos' x h
      rcases le_total (g' x) (1 / 2) with h5 | h5
      · rw [th_of_le (hc1 x h) h5]
        constructor <;> intro _ <;> linarith
      · rw [th_of_ge (hc1 x h) h5]
        have h6 : (1 - (1 / 2 + c x * (g' x - 1 / 2))) * (2 * g' x - g x) = g' x * (1 - g x) := by
          linear_combination (-(g' x - 1 / 2)) * h3
        constructor
        · intro h7
          have h8 : 0 < g' x * (1 - g x) := h6 ▸ mul_pos (by linarith) h2
          linarith [(mul_pos_iff_of_pos_left h4).1 h8]
        · intro h7
          have h8 : 0 < (1 - (1 / 2 + c x * (g' x - 1 / 2))) * (2 * g' x - g x) :=
            h6 ▸ mul_pos h4 (by linarith)
          linarith [(mul_pos_iff_of_pos_right h2).1 h8]

/-- The base in the case that some neighbourhood of `0` contains no line. -/
theorem exists_basis_of_no_line [T1Space V] {O : Set V} (hO : O ∈ 𝓝 0)
    (h : ∀ e : V, (∀ t : ℝ, t • e ∈ O) → e = 0) :
    ∃ ℬ : Set (Set V), IsTopologicalBasis ℬ ∧ ∀ U ∈ ℬ, ∀ W ∈ ℬ, Eqv U W := by
  let ℬ : Set (Set V) :=
    {W | ∃ x g, IsGauge g ∧ (∀ x, g x = 0 → x = 0) ∧ W = (fun y => x + y) '' {y | g y < 1}}
  refine ⟨ℬ, isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU => ?_, ?_⟩
  · rintro _ ⟨x, g, hg, -, rfl⟩
    exact (Homeomorph.addLeft x).isOpenMap _ (isOpen_lt hg.continuous continuous_const)
  · have hN : (fun v => x + v) ⁻¹' U ∈ 𝓝 (0 : V) :=
      (continuous_const_add x).continuousAt.preimage_mem_nhds (by
        rw [add_zero]
        exact hU.mem_nhds hx)
    obtain ⟨g, hg, hgO⟩ := exists_gauge (inter_mem hN hO)
    refine ⟨_, ⟨x, g, hg, fun y hy => h y fun t => (hgO ?_).2, rfl⟩, ⟨0, ?_, add_zero x⟩, ?_⟩
    · rw [mem_ofPred_eq, hg.smul, hy, mul_zero]
      exact one_pos
    · rw [mem_ofPred_eq, hg.zero]
      exact one_pos
    · rintro _ ⟨y, hy, rfl⟩
      exact (hgO hy).1
  · rintro _ ⟨x, g, hg, hg0, rfl⟩ _ ⟨x', g', hg', hg0', rfl⟩
    have h1 : Eqv {y | g y < 1} {y | max (g y) (g' y) < 1} :=
      eqv_ball_of_le hg (hg.max hg') hg0 fun x => le_max_left _ _
    have h2 : Eqv {y | g' y < 1} {y | max (g y) (g' y) < 1} :=
      eqv_ball_of_le hg' (hg.max hg') hg0' fun x => le_max_right _ _
    have h3 : ∀ (x : V) (U : Set V), Eqv U ((fun y => x + y) '' U) := fun x U =>
      ⟨Homeomorph.addLeft x, rfl⟩
    exact (h3 _ _).symm.trans ((h1.trans h2.symm).trans (h3 _ _))

end ball

/-- Every Hausdorff real topological vector space is basically homogeneous. -/
theorem op2193 : Opit2Ch57To70.GeorgeMasonTopologicalVectorSpaceBasicallyHomogeneous := by
  intro V _ _ _ hV
  obtain ⟨h2, hadd, hneg, hsmul⟩ := hV
  have : ContinuousAdd V := ⟨hadd⟩
  have : ContinuousNeg V := ⟨hneg⟩
  have : IsTopologicalAddGroup V := {}
  have : ContinuousSMul ℝ V := ⟨hsmul⟩
  by_cases h : ∀ O ∈ 𝓝 (0 : V), ∃ e ≠ 0, ∀ t : ℝ, t • e ∈ O
  · exact exists_basis_of_lines h
  · push Not at h
    obtain ⟨O, hO, h⟩ := h
    refine exists_basis_of_no_line hO fun e he => ?_
    by_contra hne
    obtain ⟨t, ht⟩ := h e hne
    exact ht (he t)

end TopologyByExample.OpenProblems.Resolved.BasicHomogeneity
