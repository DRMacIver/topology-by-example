/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CircleLogs
import Mathlib.Tactic

/-!
# Maps of the circle through which maps can be lifted

A map `g` of the circle to itself which is homotopic to the identity is called good if every map
`f` of a compact space with nested subcontinua to the circle is close to a composition `g ∘ h`,
where `h` can be prescribed on a subcontinuum on which it is essential. We prove that compositions
and uniform limits of good maps are good, and that `g₁` is good if `g₁ ∘ g₂` and `g₂` are good.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.GoodMaps

open CircleLogs

/-- A map of the circle which is homotopic to the identity. -/
@[expose] public def DegOne (g : Circle → Circle) : Prop :=
  ∃ p : Circle → ℝ, Continuous p ∧ ∀ z, g z = z * Circle.exp (p z)

public theorem DegOne.continuous {g : Circle → Circle} (hg : DegOne g) : Continuous g := by
  obtain ⟨p, hp, h⟩ := hg
  rw [funext h]
  fun_prop

public theorem DegOne.comp {g₁ g₂ : Circle → Circle} (h₁ : DegOne g₁) (h₂ : DegOne g₂) :
    DegOne (g₁ ∘ g₂) := by
  have hc := h₂.continuous
  obtain ⟨p, hp, h⟩ := h₁
  obtain ⟨q, hq, h'⟩ := h₂
  refine ⟨fun z ↦ q z + p (g₂ z), by fun_prop, fun z ↦ ?_⟩
  rw [comp_apply, h (g₂ z), Circle.exp_add, ← mul_assoc, ← h' z]

public theorem DegOne.inessential_iff {g : Circle → Circle} (hg : DegOne g) {X : Type*}
    [TopologicalSpace X] {f : X → Circle} (hf : Continuous f) :
    Inessential (fun x ↦ g (f x)) ↔ Inessential f := by
  obtain ⟨p, hp, h⟩ := hg
  constructor <;> intro h1
  · refine h1.congr (s := fun x ↦ -p (f x)) (by fun_prop) fun x ↦ ?_
    rw [h, Circle.exp_neg, mul_inv_cancel_right]
  · exact h1.congr (s := fun x ↦ p (f x)) (by fun_prop) fun x ↦ h _

public theorem inessential_iff_of_dist {X : Type*} [TopologicalSpace X] {f g : X → Circle}
    (hf : Continuous f) (hg : Continuous g) (h : ∀ x, dist (f x) (g x) < 1) :
    Inessential f ↔ Inessential g := by
  obtain ⟨s, hs, h1, -⟩ := exists_log hf hg h
  constructor <;> intro h2
  · refine h2.congr (s := fun x ↦ -s x) (by fun_prop) fun x ↦ ?_
    rw [h1, Circle.exp_neg, mul_inv_cancel_right]
  · exact h2.congr hs h1

/-- Maps of compact spaces with nested subcontinua can be lifted approximately through the map,
relative to a subcontinuum. -/
@[expose] public def Good (g : Circle → Circle) : Prop :=
  DegOne g ∧ ∀ ε : ℝ, 0 < ε → ∀ (X C : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologicalSpace C] [PreconnectedSpace C], HasNestedSubcontinua X → ∀ e : C → X,
    IsClosedEmbedding e → ∀ (f : X → Circle) (π : C → Circle), Continuous f → Continuous π →
    (IsEmpty C ∨ ¬ Inessential π) → (∀ c, f (e c) = g (π c)) →
    ∃ h : X → Circle, Continuous h ∧ (∀ c, h (e c) = π c) ∧ ∀ x, dist (g (h x)) (f x) ≤ ε

private theorem exists_modulus {g : Circle → Circle} (hg : Continuous g) {ε : ℝ} (hε : 0 < ε) :
    ∃ r : ℝ, 0 < r ∧ r < 1 / 2 ∧ ∀ a b, dist a b ≤ 2 * r → dist (g a) (g b) ≤ ε := by
  obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hg) ε hε
  refine ⟨min (1 / 4) (δ / 4), by positivity, (min_le_left _ _).trans_lt (by norm_num),
    fun a b hab ↦ (h (hab.trans_lt ?_)).le⟩
  linarith [min_le_right (1 / 4 : ℝ) (δ / 4)]

/-- A version for maps which lift on the subcontinuum only approximately. -/
public theorem Good.exists_lift {g : Circle → Circle} (hg : Good g) {ε r : ℝ} (hε : 0 < ε)
    (hr : 0 ≤ r) (hr1 : r < 1) {X C : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologicalSpace C] [PreconnectedSpace C] (hN : HasNestedSubcontinua X) {e : C → X}
    (he : IsClosedEmbedding e) {f : X → Circle} {π : C → Circle} (hf : Continuous f)
    (hπ : Continuous π) (hC : IsEmpty C ∨ ¬ Inessential π)
    (h : ∀ c, dist (g (π c)) (f (e c)) ≤ r) :
    ∃ h : X → Circle, Continuous h ∧ (∀ c, h (e c) = π c) ∧
      ∀ x, dist (g (h x)) (f x) ≤ ε + 2 * r := by
  have hgc := hg.1.continuous
  obtain ⟨F, hF, hF1, hF2⟩ := exists_correction he hf (hgc.comp hπ) hr hr1 h
  obtain ⟨H, hH, hH1, hH2⟩ := hg.2 ε hε X C hN e he F π hF hπ hC hF1
  exact ⟨H, hH, hH1, fun x ↦ (dist_triangle _ (F x) _).trans (add_le_add (hH2 x) (hF2 x))⟩

public theorem good_mul_right (a : Circle) : Good fun z ↦ z * a := by
  obtain ⟨t, ht⟩ := Circle.exp_surjective a
  refine ⟨⟨fun _ ↦ t, continuous_const, fun z ↦ by rw [ht]⟩, fun ε hε X C _ _ _ _ _ _ e _ f π hf _ _
    h ↦ ⟨fun x ↦ f x * a⁻¹, by fun_prop, fun c ↦ ?_, fun x ↦ ?_⟩⟩
  · beta_reduce
    rw [h, mul_inv_cancel_right]
  · beta_reduce
    rw [inv_mul_cancel_right, dist_self]
    exact hε.le

public theorem Good.comp {g₁ g₂ : Circle → Circle} (h₁ : Good g₁) (h₂ : Good g₂) :
    Good (g₁ ∘ g₂) := by
  refine ⟨h₁.1.comp h₂.1, fun ε hε X C _ _ _ _ _ hN e he f π hf hπ hC h ↦ ?_⟩
  obtain ⟨r, hr, hr1, hrg⟩ := exists_modulus h₁.1.continuous (half_pos hε)
  obtain ⟨u, hu, hu1, hu2⟩ := h₁.2 (ε / 2) (half_pos hε) X C hN e he f (fun c ↦ g₂ (π c)) hf
    (h₂.1.continuous.comp hπ) (hC.imp_right fun h ↦ by rwa [h₂.1.inessential_iff hπ]) h
  obtain ⟨v, hv, hv1, hv2⟩ := h₂.2 r hr X C hN e he u π hu hπ hC hu1
  refine ⟨v, hv, hv1, fun x ↦ (dist_triangle _ (g₁ (u x)) _).trans ?_⟩
  have := add_le_add (hrg _ _ ((hv2 x).trans (by linarith))) (hu2 x)
  rwa [add_halves] at this

/-- A left factor of a good map is good if the right factor is good. -/
public theorem Good.of_comp {g₁ g₂ : Circle → Circle} (h₁ : DegOne g₁) (h₂ : Good g₂)
    (h : Good (g₁ ∘ g₂)) : Good g₁ := by
  refine ⟨h₁, fun ε hε X C _ _ _ _ _ hN e he f π hf hπ hC hfπ ↦ ?_⟩
  have hg1 := h₁.continuous
  have hg2 := h₂.1.continuous
  obtain ⟨ρ, hρ, hρ1, hρε⟩ : ∃ ρ : ℝ, 0 < ρ ∧ ρ < 1 ∧ 4 * ρ ≤ ε :=
    ⟨min (1 / 2) (ε / 4), by positivity, (min_le_left _ _).trans_lt (by norm_num), by
      linarith [min_le_right (1 / 2) (ε / 4)]⟩
  obtain ⟨r, hr, hr1, hrg⟩ := exists_modulus hg1 hρ
  have : CompactSpace C := he.compactSpace
  have : T2Space C := he.isEmbedding.t2Space
  obtain ⟨c, hc, -, hcπ⟩ := h₂.2 r hr C Empty (hN.of_injective he.continuous he.injective)
    Empty.elim (.of_continuous_injective_isClosedMap (by fun_prop) (fun x ↦ x.elim) fun s _ ↦ by
      rw [Subsingleton.elim s ∅, image_empty]; exact isClosed_empty) π Empty.elim hπ
    (by fun_prop) (.inl inferInstance) fun x ↦ x.elim
  have hc' : IsEmpty C ∨ ¬ Inessential c := hC.imp_right fun h3 ↦ by
    rwa [← h₂.1.inessential_iff hc, inessential_iff_of_dist (f := fun x ↦ g₂ (c x)) (hg2.comp hc) hπ
      fun x ↦ (hcπ x).trans_lt (by linarith)]
  obtain ⟨u, hu, hu1, hu2⟩ := h.exists_lift hρ hρ.le hρ1 hN he hf hc hc' fun x ↦ by
    rw [hfπ]
    exact hrg _ _ ((hcπ x).trans (by linarith))
  obtain ⟨H, hH, hH1, hH2⟩ := exists_correction he (hg2.comp hu) hπ hr.le (by linarith)
    fun x ↦ by rw [comp_apply, hu1, dist_comm]; exact hcπ x
  refine ⟨H, hH, hH1, fun x ↦ (dist_triangle _ (g₁ (g₂ (u x))) _).trans ?_⟩
  have h3 := hrg _ _ (hH2 x)
  have h4 : dist (g₁ (g₂ (u x))) (f x) ≤ ρ + 2 * ρ := hu2 x
  exact (add_le_add h3 h4).trans (by linarith)

/-- Uniform limits of good maps are good. -/
public theorem good_of_approx {g : Circle → Circle} (hg : DegOne g)
    (h : ∀ r : ℝ, 0 < r → ∃ g' : Circle → Circle, Good g' ∧ ∀ z, dist (g' z) (g z) ≤ r) :
    Good g := by
  refine ⟨hg, fun ε hε X C _ _ _ _ _ hN e he f π hf hπ hC hfπ ↦ ?_⟩
  obtain ⟨ρ, hρ, hρ1, hρε⟩ : ∃ ρ : ℝ, 0 < ρ ∧ ρ < 1 ∧ 4 * ρ ≤ ε :=
    ⟨min (1 / 2) (ε / 4), by positivity, (min_le_left _ _).trans_lt (by norm_num), by
      linarith [min_le_right (1 / 2) (ε / 4)]⟩
  obtain ⟨g', hg', hgg⟩ := h ρ hρ
  obtain ⟨u, hu, hu1, hu2⟩ := hg'.exists_lift hρ hρ.le hρ1 hN he hf hπ hC fun c ↦ by
    rw [hfπ]
    exact hgg _
  refine ⟨u, hu, hu1, fun x ↦ (dist_triangle _ (g' (u x)) _).trans ?_⟩
  rw [dist_comm]
  exact (add_le_add (hgg _) (hu2 x)).trans (by linarith)

end TopologyByExample.OpenProblems.Resolved.GoodMaps
