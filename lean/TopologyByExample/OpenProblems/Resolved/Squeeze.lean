/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricCircle
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.Theorems.DendriteContraction
import all TopologyByExample.Theorems.TinyBundle056
import Mathlib.Tactic

/-!
# Squeezing a dendrite to an arc

A dendrite can be deformed to any subcontinuum `K` in such a way that each point `x` moves along
the arc from `x` to the first point of `K` on the way to `K` (`exists_squeeze`). If `a` is not the
vertex of a simple triod, then for a suitable arc `K` through `a` no other point ever passes
through `a` (`exists_squeeze_arc`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X]

/-- The point `v` is the vertex of a simple triod. -/
@[expose] public def IsVertex (v : X) : Prop :=
  ∃ p : Fin 3 → I → X, (∀ i, Continuous (p i)) ∧ (∀ i, Function.Injective (p i)) ∧
    (∀ i, p i 0 = v) ∧ ∀ i j s t, p i s = p j t → i = j ∨ s = 0

/-- The arc measure is injective on arcs from the base point. -/
theorem injOn_arcMeasure {X : Type} [MetricSpace X] [LocallyPathConnectedSpace X]
    [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X) {q : ℕ → X}
    (hq : DenseRange q) (e : X) : InjOn (arcMeasure q a) (arcHull a e) := by
  by_cases h : a = e
  · subst h
    rw [arcHull_self]
    exact injOn_singleton _ _
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a e h
    rw [← range_eq_arcHull hX p hp]
    have key : ∀ s t, s < t → arcMeasure q a (p s) < arcMeasure q a (p t) := fun s t hst ↦
      arcMeasure_strictMono hX a q hq (by
        rw [arcHull_prefix_of_injective_path hX p hp t]
        exact ⟨s, ⟨bot_le, hst.le⟩, rfl⟩) (hp.ne hst.ne)
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
    rcases lt_trichotomy s t with h1 | h1 | h1
    · exact absurd hst (key s t h1).ne
    · rw [h1]
    · exact absurd hst (key t s h1).ne'

/-- A dendrite can be deformed to a subcontinuum along the arcs to the subcontinuum. -/
public theorem exists_squeeze (hX : DendriteSpace X) {K : Set X} (hK : IsClosed K)
    (hKc : IsPreconnected K) (hne : K.Nonempty) : ∃ (g : ℝ × X → X) (m : X → X), Continuous g ∧
      Continuous m ∧ (∀ x, IsGate K x (m x)) ∧ (∀ x, g (0, x) = x) ∧ (∀ x, g (1, x) = m x) ∧
      ∀ t x, g (t, x) ∈ arcHull (m x) x := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  have := hX.2.2.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let := metrizableSpaceMetric X
  obtain ⟨a, haK⟩ := hne
  obtain ⟨q, hq⟩ := exists_dense_seq X
  let m := gateMap K hK ⟨a, haK⟩
  have hm : Continuous m := continuous_gateMap hn hK ⟨a, haK⟩ hKc
  let L := arcMeasure q a
  have hL : Continuous L := continuous_arcMeasure hn a q
  let C := contractFun hn a q hq
  have hC : Continuous C := continuous_contractFun hn a q hq
  have hma : ∀ x, m x ∈ arcHull a x := fun x ↦
    arcHull_comm x a ▸ gateMap_mem_arcHull hn hK ⟨a, haK⟩ hKc x haK
  have hLm : ∀ x, L (m x) ≤ L x := fun x ↦ arcMeasure_mono hn a q (hma x)
  have hLa : ∀ x, L a ≤ L x := fun x ↦ arcMeasure_mono hn a q (left_mem_arcHull a x)
  have hLlt : ∀ x, x ≠ a → L a < L x := fun x hx ↦
    arcMeasure_strictMono hn a q hq (left_mem_arcHull a x) hx.symm
  let r : X → ℝ := fun x ↦ (L x - L (m x)) / (L x - L a)
  have hr : ∀ x, r x ∈ Icc (0 : ℝ) 1 := fun x ↦
    ⟨div_nonneg (sub_nonneg.2 (hLm x)) (sub_nonneg.2 (hLa x)),
      div_le_one_of_le₀ (by linarith [hLa (m x)]) (sub_nonneg.2 (hLa x))⟩
  have hrm : ∀ x, r x * (L x - L a) = L x - L (m x) := fun x ↦ by
    by_cases hx : x = a
    · have h1 : L (m x) = L a := le_antisymm (hx ▸ hLm x) (hLa _)
      rw [h1, hx]
      simp
    · exact div_mul_cancel₀ _ (sub_pos.2 (hLlt x hx)).ne'
  let ρ : ℝ × X → I := fun p ↦ projIcc 0 1 zero_le_one p.1 * ⟨r p.2, hr p.2⟩
  have hρ : ∀ p, ((ρ p : I) : ℝ) = (projIcc 0 1 zero_le_one p.1 : ℝ) * r p.2 := fun p ↦ rfl
  let g : ℝ × X → X := fun p ↦ C (ρ p, p.2)
  have hspec : ∀ p, g p ∈ arcHull a p.2 ∧
      L (g p) = L p.2 - (projIcc 0 1 zero_le_one p.1 : ℝ) * (L p.2 - L (m p.2)) := fun p ↦ by
    have h1 := contractFun_spec hn a q hq (ρ p) p.2
    refine ⟨h1.1, h1.2.trans ?_⟩
    rw [hρ, ← hrm]
    ring
  refine ⟨g, m, continuous_iff_continuousAt.2 fun p ↦ ?_, hm,
    fun x ↦ gateMap_isGate hK ⟨a, haK⟩ x, fun x ↦ ?_, fun x ↦ ?_, fun t x ↦ ?_⟩
  · by_cases hp : p.2 = a
    · have h0 : g p = a := by
        have h1 := (hspec p).1
        rw [hp, arcHull_self] at h1
        exact h1
      rw [ContinuousAt, h0]
      intro N hN
      obtain ⟨N', hN', hNo, haN⟩ := mem_nhds_iff.1 hN
      obtain ⟨u, v, -, hv, h1u, hav, huv⟩ := generalized_tube_lemma (s := (univ : Set I))
        isCompact_univ (t := ({a} : Set X)) isCompact_singleton (hNo.preimage hC) (by
          rintro ⟨s, z⟩ ⟨-, rfl⟩
          have h1 := (contractFun_spec hn z q hq s z).1
          rw [arcHull_self] at h1
          have h2 : C (s, z) = z := h1
          rw [mem_preimage, h2]
          exact haN)
      have h2 : Prod.snd ⁻¹' v ∈ 𝓝 p :=
        continuous_snd.continuousAt.preimage_mem_nhds (hv.mem_nhds (hp ▸ hav rfl))
      change g ⁻¹' N ∈ 𝓝 p
      exact mem_of_superset h2 fun z hz ↦
        hN' (huv (show (ρ z, z.2) ∈ u ×ˢ v from ⟨h1u (mem_univ _), hz⟩))
    · have h1 : ContinuousAt r p.2 := (hL.continuousAt.sub (hL.comp hm).continuousAt).div
        (hL.continuousAt.sub continuousAt_const) (sub_pos.2 (hLlt _ hp)).ne'
      have h2 : ContinuousAt ρ p := by
        refine ContinuousAt.mul ?_ ?_
        · exact (continuous_projIcc.comp continuous_fst).continuousAt
        · exact IsInducing.subtypeVal.continuousAt_iff.2 (h1.comp continuous_snd.continuousAt)
      exact hC.continuousAt.comp (h2.prodMk continuous_snd.continuousAt)
  · have h1 : ρ (0, x) = 0 := Subtype.ext (by
      rw [hρ, projIcc_of_le_left zero_le_one le_rfl]
      simp)
    change C (ρ (0, x), x) = x
    rw [h1]
    exact contractFun_zero hn a q hq x
  · have h1 := hspec (1, x)
    rw [projIcc_of_right_le zero_le_one le_rfl] at h1
    refine injOn_arcMeasure hn a hq x h1.1 (hma x) (h1.2.trans ?_)
    change L x - 1 * (L x - L (m x)) = L (m x)
    ring
  · have h1 := hspec (t, x)
    have h2 := (projIcc (0 : ℝ) 1 zero_le_one t).property
    have h3 : L (m x) ≤ L (g (t, x)) := by
      rw [h1.2]
      nlinarith [hLm x, h2.1, h2.2]
    rcases arcHull_triangle_subset hn a (m x) x h1.1 with h4 | h4
    · have h5 : g (t, x) = m x := by
        by_contra h6
        exact (arcMeasure_strictMono hn a q hq h4 h6).not_ge h3
      rw [h5]
      exact left_mem_arcHull _ _
    · exact h4

/-- A dendrite can be deformed to an arc through a point `a` which is not the vertex of a simple
triod in such a way that no other point passes through `a`. -/
public theorem exists_squeeze_arc (hX : DendriteSpace X) {a : X} (ha : ¬ IsVertex a) :
    ∃ (g : ℝ × X → X) (J : Set X) (φ : X → ℝ), Continuous g ∧ Continuous φ ∧ InjOn φ J ∧
      (∀ x, g (0, x) = x) ∧ (∀ x, g (1, x) ∈ J) ∧ (∀ t x, g (t, x) ∈ arcHull a x) ∧
      ∀ t x, g (t, x) = a → x = a := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  have := hX.2.2.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let := metrizableSpaceMetric X
  -- at most two directions at `a`
  obtain ⟨e₁, e₂, he, hdir⟩ : ∃ e₁ e₂, arcHull a e₁ ∩ arcHull a e₂ = {a} ∧
      ∀ x, arcHull a x ∩ (arcHull a e₁ ∪ arcHull a e₂) = {a} → x = a := by
    by_contra hcon
    push Not at hcon
    have hs : ∀ e, arcHull a e ∩ arcHull a a = {a} := fun e ↦ by
      rw [arcHull_self, inter_eq_right, singleton_subset_iff]
      exact left_mem_arcHull a e
    obtain ⟨x₁, h1, hx1⟩ := hcon a a (hs a)
    obtain ⟨x₂, h2, hx2⟩ := hcon x₁ a (hs x₁)
    have hsub : ∀ {x e : X} {S : Set X}, arcHull a x ∩ S = {a} → arcHull a e ⊆ S →
        arcHull a x ∩ arcHull a e = {a} := fun h h' ↦
      Subset.antisymm (h ▸ inter_subset_inter_right _ h')
        (singleton_subset_iff.2 ⟨left_mem_arcHull _ _, left_mem_arcHull _ _⟩)
    have h12 := hsub h2 subset_union_left
    obtain ⟨x₃, h3, hx3⟩ := hcon x₁ x₂ (by rwa [inter_comm])
    have h13 := hsub h3 subset_union_left
    have h23 := hsub h3 subset_union_right
    let x : Fin 3 → X := ![x₁, x₂, x₃]
    have hxa : ∀ i, a ≠ x i := by
      intro i
      fin_cases i
      · exact hx1.symm
      · exact hx2.symm
      · exact hx3.symm
    have hij : ∀ i j, i ≠ j → arcHull a (x i) ∩ arcHull a (x j) = {a} := by
      intro i j h
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | assumption |
        rwa [inter_comm]
    choose p hp using fun i ↦
      InjectivelyPathConnectedSpace.exists_injective_path a (x i) (hxa i)
    refine ha ⟨fun i ↦ p i, fun i ↦ (p i).continuous, hp, fun i ↦ (p i).source,
      fun i j s t h ↦ or_iff_not_imp_left.2 fun hne ↦ hp i ?_⟩
    have h4 : p i s ∈ arcHull a (x i) ∩ arcHull a (x j) := by
      rw [← range_eq_arcHull hn _ (hp i), ← range_eq_arcHull hn _ (hp j)]
      exact ⟨mem_range_self _, t, h.symm⟩
    rw [hij i j hne] at h4
    exact h4.trans (p i).source.symm
  let K₁ := arcHull a e₁
  let K₂ := arcHull a e₂
  have hK₁ : IsClosed K₁ := (isCompact_arcHull hn a e₁).isClosed
  have hK₂ : IsClosed K₂ := (isCompact_arcHull hn a e₂).isClosed
  have ha₁ : a ∈ K₁ := left_mem_arcHull _ _
  have ha₂ : a ∈ K₂ := left_mem_arcHull _ _
  obtain ⟨g, m, hg, -, hgate, hg0, hg1, hgm⟩ := exists_squeeze hX (hK₁.union hK₂)
    ((isPreconnected_arcHull hn a e₁).union a ha₁ ha₂ (isPreconnected_arcHull hn a e₂))
    ⟨a, Or.inl ha₁⟩
  obtain ⟨q, hq⟩ := exists_dense_seq X
  let L := arcMeasure q a
  have hL : Continuous L := continuous_arcMeasure hn a q
  let m₁ := gateMap K₁ hK₁ ⟨a, ha₁⟩
  let m₂ := gateMap K₂ hK₂ ⟨a, ha₂⟩
  have hm₁ : Continuous m₁ :=
    continuous_gateMap hn hK₁ ⟨a, ha₁⟩ (isPreconnected_arcHull hn a e₁)
  have hm₂ : Continuous m₂ :=
    continuous_gateMap hn hK₂ ⟨a, ha₂⟩ (isPreconnected_arcHull hn a e₂)
  have h11 : ∀ x ∈ K₁, m₁ x = x := fun x hx ↦
    gateMap_eq_self hn hK₁ _ (isPreconnected_arcHull hn a e₁) hx
  have h22 : ∀ x ∈ K₂, m₂ x = x := fun x hx ↦
    gateMap_eq_self hn hK₂ _ (isPreconnected_arcHull hn a e₂) hx
  have h12 : ∀ x ∈ K₁, m₂ x = a := fun x hx ↦
    gateMap_eq_of_gate hn hK₂ _ (isPreconnected_arcHull hn a e₂) ⟨ha₂, Subset.antisymm
      (fun z hz ↦ he ▸ ⟨arcHull_subset_arcHull hn hx ha₁ hz.1, hz.2⟩)
      (singleton_subset_iff.2 ⟨right_mem_arcHull _ _, ha₂⟩)⟩
  have h21 : ∀ x ∈ K₂, m₁ x = a := fun x hx ↦
    gateMap_eq_of_gate hn hK₁ _ (isPreconnected_arcHull hn a e₁) ⟨ha₁, Subset.antisymm
      (fun z hz ↦ he ▸ ⟨hz.2, arcHull_subset_arcHull hn hx ha₂ hz.1⟩)
      (singleton_subset_iff.2 ⟨right_mem_arcHull _ _, ha₁⟩)⟩
  have hLlt : ∀ x, x ≠ a → L a < L x := fun x hx ↦
    arcMeasure_strictMono hn a q hq (left_mem_arcHull a x) hx.symm
  have hLle : ∀ x, L a ≤ L x := fun x ↦ arcMeasure_mono hn a q (left_mem_arcHull a x)
  have hzero : ∀ x, L x ≤ L a → x = a := fun x h ↦ by
    by_contra hne
    exact (hLlt x hne).not_ge h
  refine ⟨g, K₁ ∪ K₂, fun x ↦ L (m₁ x) - L (m₂ x), hg, (hL.comp hm₁).sub (hL.comp hm₂), ?_, hg0,
    fun x ↦ hg1 x ▸ (hgate x).1, fun t x ↦ ?_, fun t x h ↦ ?_⟩
  · rintro x (hx | hx) y (hy | hy) hxy <;> dsimp only at hxy
    · rw [h11 x hx, h11 y hy, h12 x hx, h12 y hy] at hxy
      exact injOn_arcMeasure hn a hq e₁ hx hy (sub_left_injective hxy)
    · rw [h11 x hx, h21 y hy, h12 x hx, h22 y hy] at hxy
      rw [hzero x (by linarith [hLle y]), hzero y (by linarith [hLle x])]
    · rw [h21 x hx, h11 y hy, h22 x hx, h12 y hy] at hxy
      rw [hzero x (by linarith [hLle y]), hzero y (by linarith [hLle x])]
    · rw [h21 x hx, h21 y hy, h22 x hx, h22 y hy] at hxy
      exact injOn_arcMeasure hn a hq e₂ hx hy (sub_right_injective hxy)
  · have h1 : m x ∈ arcHull a x := by
      have h3 : (K₁ ∪ K₂).Nonempty := ⟨a, Or.inl ha₁⟩
      have h4 := (isPreconnected_arcHull hn a e₁).union a ha₁ ha₂ (isPreconnected_arcHull hn a e₂)
      have h5 : gateMap (K₁ ∪ K₂) (hK₁.union hK₂) h3 x = m x :=
        gateMap_eq_of_gate hn (hK₁.union hK₂) h3 h4 (hgate x)
      rw [arcHull_comm, ← h5]
      exact gateMap_mem_arcHull hn (hK₁.union hK₂) h3 h4 x (Or.inl ha₁)
    exact arcHull_subset_arcHull hn h1 (right_mem_arcHull a x) (hgm t x)
  · have h1 : a ∈ arcHull x (m x) ∩ (K₁ ∪ K₂) :=
      ⟨by rw [arcHull_comm, ← h]; exact hgm t x, Or.inl ha₁⟩
    rw [(hgate x).2] at h1
    have h2 := (hgate x).2
    rw [← mem_singleton_iff.1 h1, arcHull_comm] at h2
    exact hdir x h2

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
