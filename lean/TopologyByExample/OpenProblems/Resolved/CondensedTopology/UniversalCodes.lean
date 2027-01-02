/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CondensedTopology.Baire
import Mathlib.Topology.UniformSpace.UniformEmbedding

/-!
# Coding maps into Polish spaces on a residual set

For a continuous map into a Polish space, choose an approximation from a
countable dense set at each scale. The choices can be made locally constant
on a residual subset of the domain, even if the domain is not a Baire space.
Decoding is uniformly continuous on the set of codes. Completion and retraction
give a continuous decoder on all of Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CondensedTopology

variable {Y : Type} [TopologicalSpace Y]

/-- A subset of a subspace with the Baire property has the Baire property
in the ambient space when the subspace itself does. -/
theorem baireMeasurableSet_of_trace {A D : Set Y} (hd : BaireMeasurableSet D)
    (ha : BaireMeasurableSet ((Subtype.val : D → Y) ⁻¹' A)) :
    BaireMeasurableSet (A ∩ D) := by
  obtain ⟨V, ho, he⟩ := ha.residualEq_isOpen
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  let E : Set D := {y | ¬ (y.val ∈ A ↔ y.val ∈ W)}
  have hm : IsMeagre E := by
    exact (eventuallyEqSet_iff.mp he).mono fun _ h ↦ not_not.mpr h
  refine (hw.baireMeasurableSet.inter hd).congr ?_
  rw [eventuallyEqSet_iff]
  filter_upwards [show (Subtype.val '' E)ᶜ ∈ residual Y from hm.image_val] with y hy
  exact and_congr_left fun h ↦ (by_contra fun hn ↦ hy ⟨⟨y, h⟩, hn, rfl⟩ : y ∈ A ↔ y ∈ W).symm

/-- The Baire property can be checked on any residual subset. -/
theorem baireMeasurableSet_of_residual_trace {A D : Set Y} (hd : D ∈ residual Y)
    (ha : BaireMeasurableSet ((Subtype.val : D → Y) ⁻¹' A)) : BaireMeasurableSet A := by
  apply (baireMeasurableSet_of_trace (.of_mem_residual hd) ha).congr
  rw [eventuallyEqSet_iff]
  filter_upwards [hd] with y hy
  exact and_iff_left hy

/-- If every open set has a nonempty open part with a constant choice,
one can make the choices locally constant at a residual set of points. -/
theorem exists_dense_choice {ι : Type} [Nonempty ι] (P : Y → ι → Prop)
    (hp : ∀ V : Set Y, IsOpen V → V.Nonempty →
      ∃ W : Set Y, IsOpen W ∧ W.Nonempty ∧ W ⊆ V ∧ ∃ i, ∀ y ∈ W, P y i) :
    ∃ f : Y → ι, Dense (interior {y | P y (f y) ∧ ∀ᶠ z in 𝓝 y, f z = f y}) := by
  classical
  let U (i : ι) := interior {y | P y i}
  let I (y : Y) := {i | y ∈ U i}
  have hmin (y : Y) : ∃ i : ι, (I y).Nonempty →
      i ∈ I y ∧ ∀ j ∈ I y, ¬ WellOrderingRel j i := by
    by_cases h : (I y).Nonempty
    · obtain ⟨i, hi⟩ := (WellOrderingRel.isWellOrder (α := ι)).wf.has_min _ h
      exact ⟨i, fun _ ↦ hi⟩
    exact ⟨Classical.arbitrary _, fun h' ↦ (h h').elim⟩
  choose f hf using hmin
  let G := {y | P y (f y) ∧ ∀ᶠ z in 𝓝 y, f z = f y}
  refine ⟨f, show Dense (interior G) from ?_⟩
  apply dense_iff_inter_open.mpr
  intro V hv hne
  obtain ⟨W, hw, ⟨y, hy⟩, hWV, i, hi⟩ := hp V hv hne
  obtain ⟨j, ⟨z, hz, hj⟩, hleast⟩ := (WellOrderingRel.isWellOrder (α := ι)).wf.has_min
    {j | (V ∩ U j).Nonempty} ⟨i, y, hWV hy, interior_maximal (fun x hx ↦ hi x hx) hw hy⟩
  have hc : ∀ x ∈ V ∩ U j, f x = j := by
    intro x hx
    obtain ⟨hfx, hminx⟩ := hf x ⟨j, hx.2⟩
    rcases trichotomous_of WellOrderingRel (f x) j with h | h | h
    · exact (hleast _ ⟨x, hx.1, hfx⟩ h).elim
    · exact h
    exact (hminx j hx.2 h).elim
  refine ⟨z, hz, mem_interior_iff_mem_nhds.mpr ?_⟩
  have ho : IsOpen (V ∩ U j) := hv.inter isOpen_interior
  refine mem_of_superset (ho.mem_nhds ⟨hz, hj⟩) fun x hx ↦ ⟨?_, ?_⟩
  · rw [hc x hx]
    exact interior_subset hx.2
  exact (ho.eventually_mem hx).mono fun x' hx' ↦ (hc _ hx').trans (hc _ hx).symm

/-- Uniformly continuous maps on a nonempty subspace of Baire space extend
continuously to the entire space. -/
private theorem extend_code {X : Type} [MetricSpace X] [CompleteSpace X]
    {C : Set (ℕ → ℕ)} (hC : C.Nonempty) {p : C → X} (hp : UniformContinuous p) :
    ∃ g : (ℕ → ℕ) → X, Continuous g ∧ ∀ c : C, g c.val = p c := by
  have hi := (isUniformEmbedding_set_inclusion (subset_closure (s := C))).isUniformInducing
  have hd := (denseRange_inclusion_iff (subset_closure (s := C))).mpr subset_rfl
  have he := hi.isDenseInducing hd
  obtain ⟨r, hr, _, hc⟩ := PiNat.exists_retraction_subtype_of_isClosed
    (isClosed_closure (s := C)) (hC.mono subset_closure)
  refine ⟨he.extend p ∘ r, (uniformContinuous_uniformly_extend hi hd hp).continuous.comp hc, ?_⟩
  intro c
  have h : r c.val = inclusion subset_closure c := hr (inclusion subset_closure c)
  exact (congrArg (he.extend p) h).trans (he.extend_eq hp.continuous c)

/-- Every continuous map to a Polish space factors through Baire space after
restricting its domain to a residual subset. -/
theorem continuous_factor_residual {X : Type} [TopologicalSpace X] [PolishSpace X]
    [Nonempty X] {f : Y → X} (hf : Continuous f) :
    ∃ D ∈ residual Y, ∃ e : D → ℕ → ℕ, Continuous e ∧
      ∃ g : (ℕ → ℕ) → X, Continuous g ∧ ∀ y : D, g (e y) = f y := by
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨u, hu⟩ := exists_dense_seq X
  let R (n : ℕ) := (1 / 2 : ℝ) ^ n
  have hex (n : ℕ) : ∃ t : Y → ℕ, ∀ᵇ y, dist (f y) (u (t y)) < R n ∧
      ∀ᶠ z in 𝓝 y, t z = t y := by
    suffices ∃ t : Y → ℕ, Dense (interior {y | dist (f y) (u (t y)) < R n ∧
        ∀ᶠ z in 𝓝 y, t z = t y}) by
      obtain ⟨t, ht⟩ := this
      exact ⟨t, mem_of_superset (residual_of_dense_open isOpen_interior ht) interior_subset⟩
    apply exists_dense_choice (fun y i ↦ dist (f y) (u i) < R n)
    rintro V hv ⟨y, hy⟩
    obtain ⟨i, hi⟩ := hu.exists_dist_lt (f y) (show 0 < R n by unfold R; positivity)
    exact ⟨V ∩ f ⁻¹' Metric.ball (u i) (R n), hv.inter (Metric.isOpen_ball.preimage hf),
      ⟨y, hy, hi⟩, inter_subset_left, i, fun _ hz ↦ hz.2⟩
  choose t ht using hex
  let D := {y | ∀ n, dist (f y) (u (t n y)) < R n ∧ ∀ᶠ z in 𝓝 y, t n z = t n y}
  let e (y : D) (n : ℕ) := t n y
  have he : Continuous e := by
    refine continuous_pi fun n ↦ continuous_iff_continuousAt.mpr fun y ↦ ?_
    apply (continuousAt_const (y := t n y)).congr
    exact ((continuous_subtypeVal.continuousAt (x := y)).eventually (y.property n).2).mono
      fun _ h ↦ h.symm
  refine ⟨D, eventually_countable_forall.mpr ht, e, he, ?_⟩
  by_cases hD : D.Nonempty
  · let p : range e → X := fun c ↦ f c.property.choose
    have hp (c : range e) (n : ℕ) : dist (p c) (u (c.val n)) < R n := by
      have h := (c.property.choose.property n).1
      change dist (p c) (u (e c.property.choose n)) < R n at h
      rwa [c.property.choose_spec] at h
    have hdist (x y z : X) (ε : ℝ) (h : dist x z < ε / 2) (h' : dist y z < ε / 2) :
        dist x y < ε :=
      (dist_triangle_right x y z).trans_lt ((add_lt_add h h').trans_eq (add_halves ε))
    have hpunif : UniformContinuous p := by
      let : MetricSpace (ℕ → ℕ) := PiNat.metricSpaceNatNat
      refine Metric.uniformContinuous_iff.mpr fun ε hε ↦ ?_
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hε) (show (1 / 2 : ℝ) < 1 by norm_num)
      refine ⟨R n, by unfold R; positivity, fun {a b} hab ↦ ?_⟩
      have heq : a.val n = b.val n := PiNat.apply_eq_of_dist_lt hab le_rfl
      exact hdist _ _ _ _ ((hp a n).trans hn) (heq.symm ▸ (hp b n).trans hn)
    have : Nonempty D := hD.to_subtype
    obtain ⟨g, hg, heq⟩ := extend_code (range_nonempty e) hpunif
    refine ⟨g, hg, fun y ↦ ?_⟩
    let c : range e := ⟨e y, mem_range_self y⟩
    refine (heq c).trans (eq_of_dist_eq_zero (le_antisymm ?_ dist_nonneg))
    apply le_of_forall_pos_lt_add
    intro ε hε
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hε) (show (1 / 2 : ℝ) < 1 by norm_num)
    rw [zero_add]
    exact hdist _ _ _ _ ((hp c n).trans hn) ((y.property n).1.trans hn)
  exact ⟨fun _ ↦ Classical.arbitrary _, continuous_const, fun y ↦ (hD ⟨y, y.property⟩).elim⟩

/-- To test universal Baireness for a subset of a Polish space it suffices to
test the pullbacks along all continuous maps from Baire space. -/
theorem topologicallyUniversallyBaire_iff_pullbacks {X : Type} [TopologicalSpace X]
    [PolishSpace X] {A : Set X} :
    IsTopologicallyUniversallyBaire A ↔
      ∀ g : (ℕ → ℕ) → X, Continuous g → IsTopologicallyUniversallyBaire (g ⁻¹' A) := by
  refine ⟨fun h g hg Y _ f hf ↦ h Y (g ∘ f) (hg.comp hf), ?_⟩
  intro h Y _ f hf
  rcases isEmpty_or_nonempty X with hempty | hX
  · have he : f ⁻¹' A = ∅ := eq_empty_iff_forall_notMem.mpr fun y _ ↦ isEmptyElim (f y)
    exact he.symm ▸ isOpen_empty.baireMeasurableSet
  obtain ⟨D, hd, e, he, g, hg, heq⟩ := continuous_factor_residual hf
  apply baireMeasurableSet_of_residual_trace hd
  change BaireMeasurableSet ((f ∘ Subtype.val : D → X) ⁻¹' A)
  rw [show (f ∘ Subtype.val : D → X) = g ∘ e from (funext heq).symm]
  exact h g hg D e he

/-- The witness sought in Question 14.2 exists precisely if one exists with
Baire space as its target. -/
theorem compactHausdorffBaireNotTopologicalBaire_iff_nat :
    CompactHausdorffBaireNotTopologicalBaire ↔ ∃ A : Set (ℕ → ℕ),
      IsCompactHausdorffUniversallyBaire A ∧ ¬ IsTopologicallyUniversallyBaire A := by
  constructor
  · rintro ⟨X, t, p, A, ha, hn⟩
    rw [topologicallyUniversallyBaire_iff_pullbacks] at hn
    push Not at hn
    obtain ⟨g, hg, h⟩ := hn
    exact ⟨g ⁻¹' A, fun Y _ _ _ f hf ↦ ha Y (g ∘ f) (hg.comp hf), h⟩
  · rintro ⟨A, ha, hn⟩
    exact ⟨ℕ → ℕ, inferInstance, inferInstance, A, ha, hn⟩

end TopologyByExample.OpenProblems.CondensedTopology
