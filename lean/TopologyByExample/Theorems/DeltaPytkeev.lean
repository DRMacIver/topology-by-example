/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaPytkeevCover
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Nat.Pairing

/-!
# The Pytkeev property of pointwise convergence on a δ-space

Intersections of infinite subfamilies of ω-covers yield families of
simultaneous approximants at a closure point of a set of continuous maps.
An indexed version handles repeated approximations and uniform ones.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

open SelectionPrinciples

/-- At every external closure point of a set there is a sequence of infinite
subsets, one of which is contained in each neighbourhood of that point. -/
class PytkeevSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The witnessing infinite subsets at an external closure point. -/
  out : ∀ (A : Set X) (x : X), x ∈ closure A → x ∉ A →
    ∃ B : ℕ → Set X, (∀ n, B n ⊆ A ∧ (B n).Infinite) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Homeomorphisms preserve the Pytkeev property. -/
theorem PytkeevSpace.of_homeomorph (h : PytkeevSpace X) (e : X ≃ₜ Y) : PytkeevSpace Y := by
  constructor
  intro A y hy hn
  have hc : e.symm y ∈ closure (e ⁻¹' A) := by
    rw [← e.preimage_closure]
    simpa using hy
  obtain ⟨B, hb, hp⟩ := h.out _ _ hc (by simpa using hn)
  refine ⟨fun n ↦ e '' B n, fun n ↦ ⟨image_subset_iff.mpr (hb n).1,
    (hb n).2.image e.injective.injOn⟩, fun U ho hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp _ (ho.preimage e.continuous) (by simpa using hu)
  exact ⟨n, image_subset_iff.mpr hn⟩

namespace PointwiseFunctionSpace

private theorem labels {ι : Type*} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ F : Finset X, {i | (F : Set X) ⊆ U i}.Infinite)
    (hp : range U \ {univ} ∈ omegaCovers X →
      HasPytkeevRefinement (range U \ {univ}) univ) :
    ∃ I : ℕ → Set ι, (∀ n, (I n).Infinite) ∧
      ∀ F : Finset X, ∃ n, ∀ i ∈ I n, (F : Set X) ⊆ U i := by
  by_cases h : {i | U i = univ}.Finite
  · have hw : range U \ {univ} ∈ omegaCovers X := by
      refine mem_omegaCovers_of_forall_finset_subset ?_ (fun e ↦ e.2 rfl) fun F ↦ ?_
      · rintro _ ⟨⟨i, rfl⟩, _⟩
        exact ho i
      obtain ⟨i, hi, hn⟩ := ((hc F).sdiff h).nonempty
      exact ⟨_, ⟨mem_range_self i, hn⟩, hi⟩
    obtain ⟨V, hv, hf⟩ := hp hw
    refine ⟨fun n ↦ U ⁻¹' V n,
      fun n ↦ (hv n).2.preimage ((hv n).1.trans sdiff_subset), fun F ↦ ?_⟩
    obtain ⟨n, hn⟩ := hf F (subset_univ _)
    exact ⟨n, fun i hi ↦ hn (U i) hi⟩
  refine ⟨fun _ ↦ {i | U i = univ}, fun _ ↦ h, fun F ↦ ⟨0, fun i hi ↦ ?_⟩⟩
  exact (show U i = univ from hi).symm ▸ subset_univ _

private theorem infinite_approximants {Z : Type*} [MetricSpace Z]
    {A : Set (PointwiseFunctionSpace X Z)}
    {f : PointwiseFunctionSpace X Z} (hf : f ∈ closure A) (hn : f ∉ A)
    (F : Finset X) {r : ℝ} (hr : 0 < r) :
    {g : A | ∀ x ∈ F, dist (g.val.toFun x) (f.toFun x) < r}.Infinite := by
  intro he
  let W (x : X) := {g : PointwiseFunctionSpace X Z | dist (g.toFun x) (f.toFun x) < r}
  let U := ⋂ x ∈ (F : Set X), W x
  have ho : IsOpen U :=
    F.finite_toSet.isOpen_biInter fun x _ ↦ Metric.isOpen_ball.preimage (continuous_eval x)
  have hs : f ∈ U := mem_iInter₂.mpr fun _ _ ↦ Metric.mem_ball_self hr
  have : T1Space (PointwiseFunctionSpace X Z) := isEmbedding_toFun.t1Space
  have hc := (he.image Subtype.val).isClosed.isOpen_compl
  obtain ⟨g, ⟨hg, hg'⟩, ha⟩ := mem_closure_iff.mp hf _ (ho.inter hc)
    ⟨hs, by rintro ⟨g, _, rfl⟩; exact hn g.property⟩
  exact hg' ⟨⟨g, ha⟩, fun x hx ↦ mem_iInter₂.mp hg x hx, rfl⟩

/-- A cover criterion for the Pytkeev property. It suffices to test covers
by open sets of a prescribed kind if these can be interpolated between any
closed set and its open neighbourhood. -/
theorem pytkeev_of_refinements [MetrizableSpace Y] (Q : Set X → Prop)
    (ho : ∀ U, Q U → IsOpen U)
    (hs : ∀ C U : Set X, IsClosed C → IsOpen U → C ⊆ U → ∃ V, Q V ∧ C ⊆ V ∧ V ⊆ U)
    (h : ∀ 𝒰 ∈ omegaCovers X, (∀ U ∈ 𝒰, Q U) → HasPytkeevRefinement 𝒰 univ) :
    PytkeevSpace (PointwiseFunctionSpace X Y) := by
  let := metrizableSpaceMetric Y
  constructor
  intro A f hf hn
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  let d (g : A) (x : X) := dist (g.val.toFun x) (f.toFun x)
  have hd (g : A) : Continuous (d g) :=
    g.val.toContinuousMap.continuous.dist f.toContinuousMap.continuous
  have hv (n : ℕ) (g : A) : ∃ V, Q V ∧ {x | d g x ≤ r n / 2} ⊆ V ∧
      V ⊆ {x | d g x < r n} :=
    hs _ _ (isClosed_le (hd g) continuous_const) (isOpen_lt (hd g) continuous_const)
      fun _ hx ↦ lt_of_le_of_lt hx (half_lt_self (hr n))
  choose V hq hl hu using hv
  have hi (n : ℕ) (F : Finset X) : {g | (F : Set X) ⊆ V n g}.Infinite := by
    refine (infinite_approximants hf hn F (half_pos (hr n))).mono ?_
    exact fun g hg x hx ↦ hl n g (le_of_lt (hg x hx))
  have hp (n : ℕ) (hw : range (V n) \ {univ} ∈ omegaCovers X) :
      HasPytkeevRefinement (range (V n) \ {univ}) univ := by
    refine h _ hw ?_
    rintro _ ⟨⟨g, rfl⟩, _⟩
    exact hq n g
  choose I hI hc using fun n ↦ labels (V n) (fun g ↦ ho _ (hq n g)) (hi n) (hp n)
  let B (i : ℕ) := Subtype.val '' I (Nat.unpair i).1 (Nat.unpair i).2
  refine ⟨B, fun i ↦ ⟨image_subset_iff.mpr fun g _ ↦ g.property,
    (hI _ _).image Subtype.val_injective.injOn⟩, fun W hw hW ↦ ?_⟩
  obtain ⟨F, U, hU, hF⟩ := exists_finset_nhds (hw.mem_nhds hW)
  have he : ∀ᶠ n in atTop, ∀ x ∈ F, Metric.ball (f.toFun x) (r n) ⊆ U x := by
    refine (eventually_all_finset F).mpr fun x _ ↦ ?_
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (hU x)
    exact (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hε).mono
      fun _ he ↦ (Metric.ball_subset_ball he.le).trans hsub
  obtain ⟨n, he⟩ := he.exists
  obtain ⟨k, hk⟩ := hc n F
  refine ⟨Nat.pair n k, ?_⟩
  simp only [B, Nat.unpair_pair]
  rintro _ ⟨g, hg, rfl⟩
  exact hF _ fun x hx ↦ he x hx (hu n g (hk g hg hx))

/-- Pointwise convergence on a δ-space has the Pytkeev property for every
metrizable target. -/
theorem pytkeev_of_delta [MetrizableSpace Y] (h : GerlitsNagyDelta X) :
    PytkeevSpace (PointwiseFunctionSpace X Y) :=
  pytkeev_of_refinements IsOpen (fun _ ho ↦ ho)
    (fun _ U _ ho hs ↦ ⟨U, ho, hs, Subset.rfl⟩) fun _ hw _ ↦ h.pytkeev_refinement _ hw

end PointwiseFunctionSpace

end TopologyByExample
