/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.FanProducts
import TopologyByExample.OpenProblems.Resolved.LineProducts
import TopologyByExample.OpenProblems.Resolved.Selections
import TopologyByExample.Theorems.PathToArc
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Topology.Separation.Connected
import Mathlib.Tactic

/-!
# Fans have unique second and third symmetric products

If `X` is a fan and `Y` is a metric continuum such that `Fₙ(X)` and `Fₙ(Y)` are homeomorphic, where
`n` is `2` or `3`, then `X` and `Y` are homeomorphic (`op4052`).

For `n = 2` consider the closure of the set of centres of two-dimensional books (products of a
simple triod and an arc) in `F₂(X)`. If `v` is the vertex of the fan, then this is the set of all
`{v, x}`, a copy of `X`. For `n = 3` one takes the centres of two-dimensional books in the closure
of the set of centres of three-dimensional books. The corresponding set for `Y` contains all sets
`{r, y}`, where `r` is the vertex of a simple triod in `Y`. So `Y` embeds in `X`. Hence `Y` contains
no simple closed curve and only one vertex of a simple triod, and the two sets are equal.

The case `n = 2` is contained in a theorem of J. G. Anaya, E. Castañeda-Alvarado and A. Illanes,
*Continua with unique symmetric product*, Comment. Math. Univ. Carolin. 54 (2013), 397–406.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1
open TopologyByExample.OpenProblems.Resolved.SymmetricProducts

namespace TopologyByExample.OpenProblems.Resolved.Fans

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] {m n : ℕ}

/-- A point of an arc is an end point of a shorter arc. -/
theorem exists_leg {A : Set Z} (e : A ≃ₜ I) {v : Z} (hv : v ∈ A) :
    ∃ p : I → Z, Continuous p ∧ Function.Injective p ∧ p 0 = v ∧ ∀ t, p t ∈ A := by
  obtain ⟨b, hb⟩ : ∃ b : I, b ≠ e ⟨v, hv⟩ := exists_ne _
  let q : I → I := fun t ↦ ⟨(1 - (t : ℝ)) * e ⟨v, hv⟩ + t * b,
    (convex_Icc (0 : ℝ) 1) (e ⟨v, hv⟩).property b.property (sub_nonneg.2 t.property.2)
      t.property.1 (sub_add_cancel _ _)⟩
  have hq : Continuous q := Continuous.subtype_mk (by fun_prop) _
  have hqi : Function.Injective q := fun s t h ↦ by
    have h1 : (1 - (s : ℝ)) * e ⟨v, hv⟩ + s * b = (1 - (t : ℝ)) * e ⟨v, hv⟩ + t * b :=
      congrArg Subtype.val h
    have h2 : (b : ℝ) - e ⟨v, hv⟩ ≠ 0 := sub_ne_zero.2 fun h ↦ hb (Subtype.ext h)
    exact Subtype.ext (mul_right_cancel₀ h2 (by linarith))
  refine ⟨fun t ↦ (e.symm (q t)).val, continuous_subtypeVal.comp (e.symm.continuous.comp hq),
    Subtype.val_injective.comp (e.symm.injective.comp hqi), ?_, fun t ↦ Subtype.property _⟩
  have h1 : q 0 = e ⟨v, hv⟩ := Subtype.ext (by simp [q])
  dsimp only
  rw [h1, e.symm_apply_apply]

/-- Ramification points are vertices of simple triods. -/
theorem isVertex_iff [T2Space Z] {v : Z} : IsRamificationPoint v ↔ IsVertex v := by
  constructor
  · rintro ⟨A₁, A₂, A₃, ⟨e₁⟩, ⟨e₂⟩, ⟨e₃⟩, h12, h13, h23⟩
    have hv1 : v ∈ A₁ ∩ A₂ := h12 ▸ rfl
    have hv3 : v ∈ A₁ ∩ A₃ := h13 ▸ rfl
    obtain ⟨p₁, hp₁, hi₁, h01, hm₁⟩ := exists_leg e₁ hv1.1
    obtain ⟨p₂, hp₂, hi₂, h02, hm₂⟩ := exists_leg e₂ hv1.2
    obtain ⟨p₃, hp₃, hi₃, h03, hm₃⟩ := exists_leg e₃ hv3.2
    have key : ∀ {A B : Set Z} {p q : I → Z}, A ∩ B = {v} → (∀ t, p t ∈ A) → (∀ t, q t ∈ B) →
        Function.Injective p → p 0 = v → ∀ s t, p s = q t → s = 0 := by
      intro A B p q hAB hp hq hi h0 s t h
      have h1 : p s ∈ A ∩ B := ⟨hp s, h ▸ hq t⟩
      rw [hAB] at h1
      exact hi (h1.trans h0.symm)
    refine ⟨![p₁, p₂, p₃], fun i ↦ ?_, fun i ↦ ?_, fun i ↦ ?_, fun i j s t h ↦ ?_⟩
    · fin_cases i
      exacts [hp₁, hp₂, hp₃]
    · fin_cases i
      exacts [hi₁, hi₂, hi₃]
    · fin_cases i
      exacts [h01, h02, h03]
    · fin_cases i <;> fin_cases j
      · exact Or.inl rfl
      · exact Or.inr (key h12 hm₁ hm₂ hi₁ h01 s t h)
      · exact Or.inr (key h13 hm₁ hm₃ hi₁ h01 s t h)
      · exact Or.inr (key (inter_comm _ _ ▸ h12) hm₂ hm₁ hi₂ h02 s t h)
      · exact Or.inl rfl
      · exact Or.inr (key h23 hm₂ hm₃ hi₂ h02 s t h)
      · exact Or.inr (key (inter_comm _ _ ▸ h13) hm₃ hm₁ hi₃ h03 s t h)
      · exact Or.inr (key (inter_comm _ _ ▸ h23) hm₃ hm₂ hi₃ h03 s t h)
      · exact Or.inl rfl
  · rintro ⟨p, hp, hi, h0, hpp⟩
    have h1 : ∀ i, Nonempty (range (p i) ≃ₜ I) := fun i ↦
      ⟨((hp i).isClosedEmbedding (hi i)).isEmbedding.toHomeomorph.symm⟩
    have h2 : ∀ i j, i ≠ j → range (p i) ∩ range (p j) = {v} := by
      intro i j hij
      refine Subset.antisymm ?_ (singleton_subset_iff.2 ⟨⟨0, h0 i⟩, ⟨0, h0 j⟩⟩)
      rintro _ ⟨⟨s, rfl⟩, ⟨t, ht⟩⟩
      rcases hpp i j s t ht.symm with h3 | h3
      · exact (hij h3).elim
      · rw [h3, h0]
        rfl
    exact ⟨_, _, _, h1 0, h1 1, h1 2, h2 0 1 (by decide), h2 0 2 (by decide), h2 1 2 (by decide)⟩

/-- A hereditarily unicoherent continuum contains no simple closed curve. -/
theorem noSimpleClosedCurve (hZ : IsHereditarilyUnicoherent Z) : NoSimpleClosedCurve Z := by
  intro f hf
  let A : Set Circle := Circle.exp '' Icc 0 Real.pi
  let B : Set Circle := Circle.exp '' Icc Real.pi (2 * Real.pi)
  have hpi := Real.pi_pos
  have hA : IsCompact A ∧ IsConnected A := ⟨isCompact_Icc.image Circle.exp.continuous,
    (isConnected_Icc hpi.le).image _ Circle.exp.continuous.continuousOn⟩
  have hB : IsCompact B ∧ IsConnected B := ⟨isCompact_Icc.image Circle.exp.continuous,
    (isConnected_Icc (by linarith)).image _ Circle.exp.continuous.continuousOn⟩
  have hf' : ∀ {S : Set Circle}, IsCompact S ∧ IsConnected S →
      IsCompact (f '' S) ∧ IsConnected (f '' S) := fun h ↦
    ⟨h.1.image f.continuous, h.2.image _ f.continuous.continuousOn⟩
  have h1 := hZ.2 (f '' A) (f '' B) (hf' hA) (hf' hB)
  rw [← image_inter hf] at h1
  have h2 : A ∩ B ⊆ {Circle.exp 0, Circle.exp Real.pi} := by
    rintro _ ⟨⟨s, hs, rfl⟩, ⟨t, ht, hst⟩⟩
    obtain ⟨k, hk⟩ := Circle.exp_eq_exp.1 hst
    rcases ht.1.eq_or_lt with h3 | h3
    · right
      rw [mem_singleton_iff, ← hst, ← h3]
    · have hk1 : (0 : ℝ) ≤ k := by
        by_contra h4
        have h6 : k < 0 := by exact_mod_cast not_le.1 h4
        have h5 : (k : ℝ) ≤ -1 := by exact_mod_cast (by omega : k ≤ -1)
        nlinarith [hs.2]
      rcases hk1.eq_or_lt with h4 | h4
      · rw [← h4] at hk
        right
        have h5 : s = Real.pi := le_antisymm hs.2 (by linarith)
        rw [h5]
        rfl
      · have h5 : (1 : ℝ) ≤ k := by exact_mod_cast h4
        left
        have h6 : s = 0 := le_antisymm (by nlinarith [ht.2]) hs.1
        rw [h6]
  have h0 : Circle.exp 0 ∈ A ∩ B := ⟨⟨0, ⟨le_rfl, hpi.le⟩, rfl⟩,
    ⟨2 * Real.pi, ⟨by linarith, le_rfl⟩, by rw [Circle.exp_two_pi, Circle.exp_zero]⟩⟩
  have h3 : Circle.exp Real.pi ∈ A ∩ B := ⟨⟨Real.pi, ⟨hpi.le, le_rfl⟩, rfl⟩,
    ⟨Real.pi, ⟨le_rfl, by linarith⟩, rfl⟩⟩
  have := hZ.1.2.2.2
  have h4 : (f '' (A ∩ B)).Subsingleton := by
    by_contra h
    exact IsPreconnected.infinite_of_nontrivial h1 (not_subsingleton_iff.1 h)
      (((toFinite _).subset h2).image f)
  have h5 := Circle.exp_eq_exp.1 (hf (h4 (mem_image_of_mem f h0) (mem_image_of_mem f h3)))
  obtain ⟨k, hk⟩ := h5
  have h6 : (2 * k + 1 : ℝ) * Real.pi = 0 := by linarith
  have h7 : (2 * k + 1 : ℝ) = 0 := (mul_eq_zero.1 h6).resolve_right hpi.ne'
  have h8 : 2 * k + 1 = 0 := by exact_mod_cast h7
  omega

/-- There are no books in the symmetric product of a circle. -/
theorem not_isBookCenter_circle (hR : LineEmbeds m)
    (A : SymmetricProductSpace Circle (m + 1)) : ¬ IsBookCenter m univ A := by
  intro h
  obtain ⟨ψ, hψ, hψi⟩ := hR
  have : Infinite Circle := by
    have : Nontrivial Circle :=
      ⟨⟨1, -1, fun h ↦ by
        have h1 : (1 : ℝ) = -1 := by simpa using congrArg (fun z : Circle ↦ (z : ℂ).re) h
        norm_num at h1⟩⟩
    exact infinite_univ_iff.1 (isPreconnected_univ.infinite_of_nontrivial nontrivial_univ)
  obtain ⟨w, hw⟩ := (pts_finite A).exists_notMem
  let θ : Circle → ℝ := fun z ↦ Complex.arg (-(z / w : Circle))
  have hθi : Function.Injective θ := by
    intro z z' h
    have h1 : (-(z / w : Circle) : ℂ) = -(z' / w : Circle) :=
      Complex.ext_norm_arg (by rw [norm_neg, norm_neg, Circle.norm_coe, Circle.norm_coe]) h
    exact div_left_injective (Circle.ext (neg_injective h1))
  have hθc : ∀ z, z ≠ w → ContinuousAt θ z := by
    intro z hz
    have h1 : (-(z / w : Circle) : ℂ) ∈ Complex.slitPlane := by
      rw [Complex.mem_slitPlane_iff_arg]
      refine ⟨fun h2 ↦ ?_, neg_ne_zero.2 (Circle.coe_ne_zero _)⟩
      have h3 : (-(z / w : Circle) : ℂ) = -1 := Complex.ext_norm_arg (by simp) (by simpa using h2)
      have h4 : z / w = 1 := Circle.ext (by simpa using neg_injective h3)
      exact hz (div_eq_one.1 h4)
    refine (Complex.continuousAt_arg h1).comp (f := fun z : Circle ↦ (-(z / w : Circle) : ℂ)) ?_
    exact (continuous_subtypeVal.comp (continuous_id.div_const w)).neg.continuousAt
  have hN : {B : SymmetricProductSpace Circle (m + 1) | pts B ⊆ {w}ᶜ} ∈ 𝓝 A :=
    (isOpen_subset isOpen_compl_singleton).mem_nhds (subset_compl_singleton_iff.2 hw)
  refine not_isBookCenter_of_injOn (ψ := fun B ↦ ψ (images B θ)) ?_ ?_ A (h.inter_nhds hN)
  · rw [univ_inter, continuousOn_iff_continuous_domRestrict]
    refine hψ.comp (continuous_images (A := Subtype.val) continuous_subtypeVal (k := fun _ ↦ θ)
      fun B x hx ↦ ?_)
    exact ContinuousAt.comp (g := θ) (f := Prod.snd) (x := (B, x)) (hθc x (B.property hx))
      continuousAt_snd
  · intro B _ B' _ h
    exact pts_injective (hθi.image_injective (congrArg pts (hψi h)))

/-- If a path connected Hausdorff space without vertices of simple triods contains a simple closed
curve, then it is this curve. -/
theorem surjective_of_noVertex [T2Space Z] [PathConnectedSpace Z] (hv : ∀ z : Z, ¬ IsVertex z)
    (f : C(Circle, Z)) (hf : Function.Injective f) : Function.Surjective f := by
  intro y
  by_contra hy
  have : InjectivelyPathConnectedSpace Z := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path y (f 1)
    fun h ↦ hy ⟨1, h.symm⟩
  have hS : IsClosed (p ⁻¹' range f) :=
    (isCompact_range f.continuous).isClosed.preimage p.continuous
  obtain ⟨t₀, ht₀, hmin⟩ := hS.isCompact.exists_isMinOn ⟨1, 1, p.target.symm⟩ continuousOn_id
  obtain ⟨w, hw⟩ := ht₀
  have ht0 : (0 : ℝ) < t₀ := by
    refine lt_of_le_of_ne t₀.property.1 fun h ↦ hy ⟨w, ?_⟩
    have h1 : t₀ = 0 := Subtype.ext h.symm
    rw [hw, h1, p.source]
  let q : I → I := fun t ↦ ⟨(t₀ : ℝ) * (1 - t),
    mul_nonneg t₀.property.1 (sub_nonneg.2 t.property.2),
    (mul_le_of_le_one_right t₀.property.1 (by linarith [t.property.1])).trans t₀.property.2⟩
  have hq : Continuous q := Continuous.subtype_mk (by fun_prop) _
  have hqi : Function.Injective q := fun s t h ↦ by
    have h1 : (t₀ : ℝ) * (1 - s) = t₀ * (1 - t) := congrArg Subtype.val h
    exact Subtype.ext (by linarith [mul_left_cancel₀ ht0.ne' h1])
  have hqf : ∀ t z, p (q t) = f z → t = 0 := fun t z h ↦ by
    have h1 : t₀ ≤ q t := hmin ⟨z, h.symm⟩
    have h2 : (t₀ : ℝ) ≤ t₀ * (1 - t) := h1
    have h3 : (t : ℝ) ≤ 0 := by
      by_contra h3
      nlinarith [not_le.1 h3]
    exact Subtype.ext (le_antisymm h3 t.property.1)
  have hexp : ∀ a ∈ Icc (-2 : ℝ) 2, ∀ b ∈ Icc (-2 : ℝ) 2, Circle.exp a = Circle.exp b → a = b := by
    intro a ha b hb h
    obtain ⟨k, hk⟩ := Circle.exp_eq_exp.1 h
    have hpi := Real.pi_gt_three
    have h1 : k < 1 := by
      by_contra h2
      have h3 : (1 : ℝ) ≤ k := by exact_mod_cast not_lt.1 h2
      nlinarith [ha.2, hb.1]
    have h2 : -1 < k := by
      by_contra h2
      have h3 : (k : ℝ) ≤ -1 := by exact_mod_cast not_lt.1 h2
      nlinarith [ha.1, hb.2]
    have h3 : k = 0 := by omega
    rw [h3] at hk
    simpa using hk
  let c : ℝ → I → Z := fun s t ↦ f (w * Circle.exp (s * t))
  have hc : ∀ s, Continuous (c s) := fun s ↦ f.continuous.comp
    (continuous_const.mul (Circle.exp.continuous.comp (by fun_prop)))
  have hc0 : ∀ s, c s 0 = f w := fun s ↦ by simp [c]
  have hcc : ∀ a ∈ Icc (-2 : ℝ) 2, ∀ b ∈ Icc (-2 : ℝ) 2, ∀ s t, c a s = c b t →
      a * (s : ℝ) = b * t := by
    intro a ha b hb s t h
    refine hexp _ ?_ _ ?_ (mul_left_cancel (hf h))
    · constructor <;> nlinarith [s.property.1, s.property.2, ha.1, ha.2]
    · constructor <;> nlinarith [t.property.1, t.property.2, hb.1, hb.2]
  have h2 : (2 : ℝ) ∈ Icc (-2 : ℝ) 2 := by norm_num
  have h2' : (-2 : ℝ) ∈ Icc (-2 : ℝ) 2 := by norm_num
  refine hv (f w) ⟨![p ∘ q, c 2, c (-2)], fun i ↦ ?_, fun i ↦ ?_, fun i ↦ ?_, fun i j s t h ↦ ?_⟩
  · fin_cases i
    exacts [p.continuous.comp hq, hc 2, hc (-2)]
  · fin_cases i
    · exact hp.comp hqi
    · exact fun s t h ↦ Subtype.ext (by linarith [hcc 2 h2 2 h2 s t h])
    · exact fun s t h ↦ Subtype.ext (by linarith [hcc (-2) h2' (-2) h2' s t h])
  · fin_cases i
    · have h3 : q 0 = t₀ := Subtype.ext (by simp [q])
      change p (q 0) = f w
      rw [h3, hw]
    · exact hc0 2
    · exact hc0 (-2)
  · fin_cases i <;> fin_cases j
    · exact Or.inl rfl
    · exact Or.inr (hqf s _ h)
    · exact Or.inr (hqf s _ h)
    · have h3 := hqf t _ h.symm
      have h4 : c 2 s = c 2 0 := by
        rw [hc0, hw]
        refine h.trans ?_
        change p (q t) = p t₀
        rw [h3]
        exact congrArg p (Subtype.ext (by simp [q]))
      have h5 := hcc 2 h2 2 h2 s 0 h4
      exact Or.inr (Subtype.ext (by simpa using h5))
    · exact Or.inl rfl
    · have h5 := hcc 2 h2 (-2) h2' s t h
      exact Or.inr (Subtype.ext (by
        have := s.property.1
        have := t.property.1
        have : (s : ℝ) = 0 := by linarith
        exact this))
    · have h3 := hqf t _ h.symm
      have h4 : c (-2) s = c (-2) 0 := by
        rw [hc0, hw]
        refine h.trans ?_
        change p (q t) = p t₀
        rw [h3]
        exact congrArg p (Subtype.ext (by simp [q]))
      have h5 := hcc (-2) h2' (-2) h2' s 0 h4
      exact Or.inr (Subtype.ext (by simpa using h5))
    · have h5 := hcc (-2) h2' 2 h2 s t h
      exact Or.inr (Subtype.ext (by
        have := s.property.1
        have := t.property.1
        have : (s : ℝ) = 0 := by linarith
        exact this))
    · exact Or.inl rfl

/-- If the symmetric product of a continuum contains a book, then the continuum contains a simple
triod. -/
theorem exists_isVertex (hR : LineEmbeds m) [CompactSpace Y] [MetrizableSpace Y]
    [PathConnectedSpace Y] {A : SymmetricProductSpace Y (m + 1)} (hA : IsBookCenter m univ A) :
    ∃ r : Y, IsVertex r := by
  by_contra hcon
  push Not at hcon
  by_cases hY : NoSimpleClosedCurve Y
  · exact not_isBookCenter_symmetricProduct hR hY (fun a _ ↦ hcon a) hA
  · unfold NoSimpleClosedCurve at hY
    push Not at hY
    obtain ⟨f, hf⟩ := hY
    let e : Circle ≃ₜ Y := (f.continuous.isClosedEmbedding hf).isEmbedding.toHomeomorphOfSurjective
      (surjective_of_noVertex hcon f hf)
    let E : SymmetricProductSpace Y (m + 1) ≃ₜ SymmetricProductSpace Circle (m + 1) := congr e.symm
    exact not_isBookCenter_circle hR _
      ((hA.map (ψ := E) E.continuous.continuousOn E.injective.injOn).mono (subset_univ _))

/-- The comparison of the sets of pairs. -/
theorem exists_map [CompactSpace X] [T2Space X] [T2Space Y]
    (Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)) {v : X} {r : Y}
    {C : Set (SymmetricProductSpace X (n + 2))} (hX : C ⊆ range (pair n v))
    (hY : ∀ y, pair n r y ∈ Φ '' C) :
    ∃ i : Y → X, Continuous i ∧ Function.Injective i ∧ ∀ y, Φ (pair n v (i y)) = pair n r y := by
  have h1 : ∀ y, ∃ x, Φ (pair n v x) = pair n r y := fun y ↦ by
    obtain ⟨A, hA, hAy⟩ := hY y
    obtain ⟨x, rfl⟩ := hX hA
    exact ⟨x, hAy⟩
  choose i hi using h1
  have he : IsClosedEmbedding (pair n v) := (continuous_pair v).isClosedEmbedding (pair_injective v)
  refine ⟨i, ?_, fun y y' h ↦ pair_injective r (by rw [← hi, ← hi, h]), hi⟩
  rw [he.isEmbedding.continuous_iff]
  have h2 : pair n v ∘ i = Φ.symm ∘ pair n r := funext fun y ↦ by
    rw [Function.comp_apply, Function.comp_apply, ← hi, Φ.symm_apply_apply]
  rw [h2]
  exact Φ.symm.continuous.comp (continuous_pair r)

/-- The main argument, for a set `C` of finite sets which is defined topologically. -/
theorem nonempty_homeomorph {C : ∀ Z : Type, [TopologicalSpace Z] →
      Set (SymmetricProductSpace Z (n + 2))}
    (hC : ∀ (Z : Type) [TopologicalSpace Z] [CompactSpace Z] [MetrizableSpace Z] [Nontrivial Z]
      [PathConnectedSpace Z], (∀ r : Z, IsVertex r → ∀ y, pair n r y ∈ C Z) ∧
      ((C Z).Nonempty → ∃ r : Z, IsVertex r) ∧ (NoSimpleClosedCurve Z → ∀ v : Z,
        (∀ x : Z, IsVertex x → x = v) → C Z ⊆ range (pair n v)))
    (hCΦ : ∀ (Z Z' : Type) [TopologicalSpace Z] [TopologicalSpace Z']
      (Φ : SymmetricProductSpace Z (n + 2) ≃ₜ SymmetricProductSpace Z' (n + 2)), Φ '' C Z = C Z')
    (hX : IsFan X) (hY : IsMetricContinuum Y)
    (Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)) :
    Nonempty (X ≃ₜ Y) := by
  obtain ⟨⟨⟨⟨hX1, hX2, -, hX3⟩, hX4⟩, hXa, hXu⟩, v, hv, hvu⟩ := hX
  obtain ⟨⟨hY1, hY2, -, hY3⟩, hY4⟩ := hY
  let := metrizableSpaceMetric Y
  have : PathConnectedSpace X := by
    refine ⟨inferInstance, fun a b ↦ ?_⟩
    by_cases h : a = b
    · exact h ▸ Joined.refl a
    · exact ⟨(ArcConnectedSpace.exists_arc a b h).choose⟩
  have : PathConnectedSpace (SymmetricProductSpace X (n + 2)) :=
    surjective_tuple.pathConnectedSpace continuous_tuple
  have : PathConnectedSpace (SymmetricProductSpace Y (n + 2)) :=
    Φ.surjective.pathConnectedSpace Φ.continuous
  have : PathConnectedSpace Y := pathConnectedSpace_factor (n := n + 2)
  have hnX := noSimpleClosedCurve hXu
  obtain ⟨hX5, -, hX6⟩ := hC X
  obtain ⟨hY5, hY6, hY7⟩ := hC Y
  have hvX : ∀ x : X, IsVertex x → x = v := fun x hx ↦ hvu x (isVertex_iff.2 hx)
  obtain ⟨r, hr⟩ := hY6 (by
    rw [← hCΦ X Y Φ]
    exact ⟨_, mem_image_of_mem Φ (hX5 v (isVertex_iff.1 hv) v)⟩)
  obtain ⟨i, hi, hii, hiΦ⟩ := exists_map Φ (hX6 hnX v hvX) (r := r) fun y ↦ by
    rw [hCΦ X Y Φ]
    exact hY5 r hr y
  have hiv : ∀ y : Y, IsVertex y → i y = v := fun y ⟨p, hp, hpi, hp0, hpp⟩ ↦
    hvX _ ⟨fun k t ↦ i (p k t), fun k ↦ hi.comp (hp k), fun k ↦ hii.comp (hpi k),
      fun k ↦ congrArg i (hp0 k), fun k j s t h ↦ hpp k j s t (hii h)⟩
  have hnY : NoSimpleClosedCurve Y := fun f hf ↦ hnX ⟨i ∘ f, hi.comp f.continuous⟩ (hii.comp hf)
  obtain ⟨j, hj, -, hjΦ⟩ := exists_map Φ.symm
    (hY7 hnY r fun y hy ↦ hii ((hiv y hy).trans (hiv r hr).symm)) (r := v) fun x ↦ by
    rw [hCΦ Y X Φ.symm]
    exact hX5 v (isVertex_iff.1 hv) x
  refine ⟨⟨⟨j, i, fun x ↦ pair_injective (n := n) v (Φ.injective ?_),
    fun y ↦ pair_injective (n := n) r (Φ.symm.injective ?_)⟩, hj, hi⟩⟩
  · rw [hiΦ, ← hjΦ x, Φ.apply_symm_apply]
  · rw [hjΦ, ← hiΦ y, Φ.symm_apply_apply]

/-- Fans have unique second and third symmetric products. This is
`IllanesAllFansUniqueF2AndF3`. -/
public theorem op4052 : IllanesAllFansUniqueF2AndF3 := by
  intro X _ hX
  constructor
  · intro Y _ hY ⟨Φ⟩
    refine nonempty_homeomorph (n := 0) (C := fun Z _ ↦ core₂ Z) (fun Z _ _ _ _ _ ↦
      ⟨fun r hr y ↦ pair_mem_core₂ hr y, fun h ↦ ?_, fun hZ v hv ↦ core₂_subset hZ hv⟩)
      (fun Z Z' _ _ Φ ↦ ?_) hX hY Φ
    · obtain ⟨A, hA⟩ := closure_nonempty_iff.1 h
      exact exists_isVertex lineEmbeds_one hA
    · change Φ '' closure _ = closure _
      rw [Φ.image_closure, image_centers, image_univ, Φ.surjective.range_eq]
  · intro Y _ hY ⟨Φ⟩
    have hw : ∀ (Z Z' : Type) [TopologicalSpace Z] [TopologicalSpace Z']
        (Φ : SymmetricProductSpace Z 3 ≃ₜ SymmetricProductSpace Z' 3), Φ '' wall₃ Z = wall₃ Z' := by
      intro Z Z' _ _ Φ
      change Φ '' closure _ = closure _
      rw [Φ.image_closure, image_centers, image_univ, Φ.surjective.range_eq]
    refine nonempty_homeomorph (n := 1) (C := fun Z _ ↦ core₃ Z) (fun Z _ _ _ _ _ ↦
      ⟨fun r hr y ↦ pair_mem_core₃ hr y, fun h ↦ ?_, fun hZ v hv ↦ core₃_subset hZ hv⟩)
      (fun Z Z' _ _ Φ ↦ ?_) hX hY Φ
    · obtain ⟨A, β, hβ, h1⟩ := closure_nonempty_iff.1 h
      obtain ⟨B, hB⟩ := closure_nonempty_iff.1 ⟨_, h1 0 0⟩
      exact exists_isVertex lineEmbeds_two hB
    · change Φ '' closure _ = closure _
      rw [Φ.image_closure, image_centers, hw]

end TopologyByExample.OpenProblems.Resolved.Fans
