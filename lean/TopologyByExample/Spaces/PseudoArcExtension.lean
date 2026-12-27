/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RelativeIntervalLift
public import TopologyByExample.Spaces.PseudoArcNotPseudoContractible
import TopologyByExample.Theorems.ChartWalks
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith

/-!
# Uniform control of extensions into the pseudo-arc

Every map from a closed connected set in a compact Hausdorff space
with nested intersecting subcontinua to the pseudo-arc extends.
Moreover a uniformly small perturbation on the closed connected set
extends to a uniformly small perturbation on the ambient space, with
a modulus independent of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.PseudoArcConstruction

open PolishSpaces OpenProblems.Solutions.PseudoArcExtension

open PseudoArcPseudoContraction in
/-- The retained endpoints of the planar construction admit arbitrarily
fine interval coordinates. -/
public theorem retained_endpoint_charts : HasEndpointCharts p q := by
  intro ε hε
  obtain ⟨w, hs, hp, hq, hw⟩ := charts hε
  refine ⟨fun x => w x, continuous_subtypeVal.comp w.continuous, fun x => (w x).property,
    ?_, congrArg Subtype.val hp, congrArg Subtype.val hq, fun x y h => hw x y (Subtype.ext h)⟩
  intro t ht
  obtain ⟨x, hx⟩ := hs ⟨t, ht⟩
  exact ⟨x, congrArg Subtype.val hx⟩

private def Good (ε δ : ℝ) (a : Space) : Prop :=
  ∃ (b : Space) (u : Space → ℝ) (η : ℝ), HasEndpointCharts a b ∧
    Continuous u ∧ (∀ x, u x ∈ Icc (0 : ℝ) 1) ∧ u a = 0 ∧ u b = 1 ∧ 0 < η ∧
    (∀ x y, dist x y < δ → |u x - u y| ≤ η) ∧
    ∀ x y, |u x - u y| ≤ 2 * η → dist x y < ε

private theorem second_endpoint (a : Space) {U : Set Space} (ho : IsOpen U)
    (hu : U.Nonempty) : ∃ b ∈ U, HasEndpointCharts a b := by
  have hn : ¬ U ⊆ composant a := by
    intro h
    have h' := interior_maximal h ho
    rw [pseudoArc_indecomposable.interior_composant_eq_empty] at h'
    exact hu.ne_empty (subset_empty_iff.mp h')
  obtain ⟨b, hb, hba⟩ := not_subset.mp hn
  exact ⟨b, hb, endpoint_charts hasNestedSubcontinua fineChains_pseudoArc hba⟩

private theorem locally_good {ε : ℝ} (hε : 0 < ε) (p : Space) :
    ∃ δ : ℝ, 0 < δ ∧ p ∈ interior {a | Good ε δ a} := by
  obtain ⟨q, -, hk⟩ := second_endpoint p isOpen_univ univ_nonempty
  obtain ⟨w, hw, hwI, -, hp, hq, hf⟩ := hk ε hε
  obtain ⟨ρ, hρ, hr⟩ := OpenProblems.Resolved.Walks.exists_radius hw hf
  let s := ρ / 8
  have hs : 0 < s := by unfold s; positivity
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hw) s hs
  refine ⟨δ, hδ, mem_interior_iff_mem_nhds.mpr ?_⟩
  refine Filter.mem_of_superset ((isOpen_lt hw continuous_const).mem_nhds
    (show w p < s by rwa [hp])) ?_
  intro a ha
  change w a < s at ha
  obtain ⟨b, hb, hab⟩ := second_endpoint a (isOpen_lt (continuous_const (y := 1 - s)) hw)
    ⟨q, show 1 - s < w q by rw [hq]; linarith⟩
  change 1 - s < w b at hb
  have hne : a ≠ b := by
    obtain ⟨u, -, -, -, hu, hu', -⟩ := hab 1 one_pos
    exact fun h => zero_ne_one (hu.symm.trans ((congrArg u h).trans hu'))
  obtain ⟨g, hg₀, hg₁, hg⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := a)) (isClosed_singleton (x := b))
    (disjoint_singleton.mpr hne)
  obtain ⟨u, hu, huI, he, hw'⟩ := extend_interval_perturbation
    (isClosed_singleton.union isClosed_singleton : IsClosed ({a} ∪ {b} : Set Space))
    hs.le hw hwI g.continuous.continuousOn (fun x _ => hg x) (by
      rintro x (rfl | rfl)
      · rw [show g x = 0 from hg₀ rfl]
        exact abs_le.mpr ⟨by linarith, by linarith [(hwI x).1]⟩
      rw [show g x = 1 from hg₁ rfl]
      exact abs_le.mpr ⟨by linarith [(hwI x).2], by linarith⟩)
  refine ⟨b, u, 3 * s, hab, hu, huI, (he (Or.inl rfl)).trans (hg₀ rfl),
    (he (Or.inr rfl)).trans (hg₁ rfl), by positivity, ?_, ?_⟩
  · intro x y hxy
    have hd' := hd hxy
    rw [Real.dist_eq] at hd'
    have h₁ := abs_le.mp (hw' x)
    have h₂ := abs_le.mp (hw' y)
    have h₃ := abs_lt.mp hd'
    rw [abs_le]
    constructor <;> linarith only [h₁.1, h₁.2, h₂.1, h₂.2, h₃.1, h₃.2]
  intro x y hxy
  apply hr
  have h₁ := abs_le.mp (hw' x)
  have h₂ := abs_le.mp (hw' y)
  have h₃ := abs_le.mp hxy
  rw [abs_le]
  unfold s at h₁ h₂ h₃
  constructor <;> linarith only [h₁.1, h₁.2, h₂.1, h₂.2, h₃.1, h₃.2]

private theorem uniformly_good {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ a, Good ε δ a := by
  let U (d : Set.Ioi (0 : ℝ)) := interior {a | Good ε d a}
  have hmono {d e : Set.Ioi (0 : ℝ)} (h : d.val ≤ e.val) : U e ⊆ U d := by
    apply interior_mono
    rintro a ⟨b, u, η, hk, hu, hi, ha, hb, hp, h₁, h₂⟩
    exact ⟨b, u, η, hk, hu, hi, ha, hb, hp, fun x y hxy => h₁ x y (hxy.trans_le h), h₂⟩
  obtain ⟨d, hd⟩ := isCompact_univ.elim_directed_cover U (fun _ => isOpen_interior)
    (by
      intro p _
      obtain ⟨δ, hδ, hg⟩ := locally_good hε p
      exact mem_iUnion.mpr ⟨⟨δ, hδ⟩, hg⟩)
    (by
      intro d e
      exact ⟨⟨min d.val e.val, lt_min d.property e.property⟩,
        hmono (min_le_left _ _), hmono (min_le_right _ _)⟩)
  exact ⟨d, d.property, fun a => interior_subset (hd (mem_univ a))⟩

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Every map from a subcontinuum of a compact Hausdorff space with
nested intersecting subcontinua into the pseudo-arc extends continuously. -/
public theorem extend_from_subcontinuum (hn : HasNestedSubcontinua X)
    {A : Set X} (hA : IsClosed A) (hc : IsConnected A)
    {π : X → Space} (hπ : ContinuousOn π A) :
    ∃ r : X → Space, Continuous r ∧ EqOn r π A := by
  obtain ⟨x, hx⟩ := hc.nonempty
  obtain ⟨b, -, hk⟩ := second_endpoint (π x) isOpen_univ univ_nonempty
  obtain ⟨u, hu, huI, -, ha, hb, -⟩ := hk 1 one_pos
  obtain ⟨v, hv, hvI, he, -⟩ := extend_interval_perturbation hA zero_le_one
    (continuous_const (y := (0 : ℝ))) (fun _ => ⟨le_rfl, zero_le_one⟩)
    (hu.comp_continuousOn hπ) (fun _ _ => huI _) (by
      intro y _
      rw [sub_zero, Function.comp_apply, abs_of_nonneg (huI (π y)).1]
      exact (huI _).2)
  obtain ⟨r, hr, hr', -⟩ := hk.approximate_lift hn hA hc.2 hx hπ rfl
    hu huI ha hb hv hvI (fun _ hy => (he hy).symm) one_pos
  exact ⟨r, hr, hr'⟩

universe u

/-- The modulus of extension of small perturbations can be chosen
independently of the compact domain, closed subcontinuum and initial map. -/
public theorem extend_small_perturbation (ε : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ {Y : Type u} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y],
      HasNestedSubcontinua Y → ∀ {A : Set Y}, IsClosed A → IsConnected A →
      ∀ {f π : Y → Space}, Continuous f → ContinuousOn π A → (∀ x ∈ A, dist (π x) (f x) < δ) →
        ∃ r : Y → Space, Continuous r ∧ EqOn r π A ∧ ∀ x, dist (r x) (f x) < ε := by
  obtain ⟨δ, hδ, hg⟩ := uniformly_good hε
  refine ⟨δ, hδ, ?_⟩
  intro Y _ _ _ hn A hA hc f π hf hπ hd
  obtain ⟨x, hx⟩ := hc.nonempty
  obtain ⟨b, u, η, hk, hu, huI, ha, hb, hη, h₁, h₂⟩ := hg (π x)
  obtain ⟨v, hv, hvI, he, hw⟩ := extend_interval_perturbation hA hη.le
    (hu.comp hf) (fun _ => huI _) (hu.comp_continuousOn hπ)
    (fun _ _ => huI _) (fun y hy => h₁ _ _ (hd y hy))
  obtain ⟨r, hr, hr', hru⟩ := hk.approximate_lift hn hA hc.2 hx hπ rfl
    hu huI ha hb hv hvI (fun _ hy => (he hy).symm) hη
  refine ⟨r, hr, hr', fun y => h₂ _ _ ?_⟩
  rw [two_mul]
  exact (abs_sub_le _ (v y) _).trans (add_le_add (hru y) (hw y))

end TopologyByExample.PseudoArcConstruction
