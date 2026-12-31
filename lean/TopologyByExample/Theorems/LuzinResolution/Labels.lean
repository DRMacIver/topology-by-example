/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Density
public import TopologyByExample.Theorems.SparseTwin085
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.FunProp

/-!
# Saturation with auxiliary labels

To control all the slices of a homotopy at once, keep track of a
second countable label. For all but countably many sites, every
label over a site occurs on its whole fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {M Y : Type*} [TopologicalSpace M] [TopologicalSpace Y] [PseudocompactSpace M]

/-- A pseudocompact image in a completely regular space with Gδ points
is closed. Each omitted point is detected by a single continuous
real function whose reciprocal must remain bounded on the image. -/
theorem closed_range [CompletelyRegularSpace Y] (h : ∀ y : Y, IsGδ ({y} : Set Y))
    {f : M → Y} (hf : Continuous f) : IsClosed (range f) := by
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  by_contra hn
  obtain ⟨U, ho, he⟩ := (h y).eq_iInter_nat
  choose g hg hg₀ hg₁ using fun n ↦ CompletelyRegularSpace.completely_regular_isOpen
    y (U n) (ho n) (mem_iInter.mp (he ▸ mem_singleton y) n)
  let G (x : Y) (n : ℕ) := g n x
  let := metrizableSpaceMetric (ℕ → I)
  let d (x : Y) := dist (G x) (G y)
  have hd : Continuous d := (continuous_pi hg).dist continuous_const
  have hp (m : M) : d (f m) ≠ 0 := by
    intro hz
    have hh : G (f m) = G y := dist_eq_zero.mp hz
    apply hn
    refine ⟨m, show f m ∈ ({y} : Set Y) from ?_⟩
    rw [he]
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra h'
    exact one_ne_zero ((hg₁ n h').symm.trans ((congrFun hh n).trans (hg₀ n)))
  obtain ⟨K, hk⟩ := PseudocompactSpace.bddAbove_range
    (⟨fun m ↦ (d (f m))⁻¹, (hd.comp hf).inv₀ hp⟩ : C(M, ℝ))
  have hb : range f ⊆ {x | 1 ≤ K * d x} := by
    rintro _ ⟨m, rfl⟩
    exact (inv_le_iff_one_le_mul₀ (lt_of_le_of_ne dist_nonneg (hp m).symm)).mp
      (hk (mem_range_self m))
  have hc := closure_minimal hb (isClosed_le continuous_const (continuous_const.mul hd)) hy
  exact (not_le_of_gt (zero_lt_one : (0 : ℝ) < 1)) (by simpa [d] using hc)

variable {E : Set ℝ}

/-- All but countably many sites are saturated simultaneously for
all labels. The exceptional set depends on the maps f and g. -/
theorem Thin.labelled [T35Space Y] [SecondCountableTopology Y]
    (h : Thin E) {f : M → Space E} (hf : Continuous f) {g : M → Y} (hg : Continuous g) :
    ∃ C : Set E, C.Countable ∧ ∀ x ∉ C, ∀ m, Over (f m) x →
      ∀ q, Over q x → ∃ m', f m' = q ∧ g m' = g m := by
  let S (W : Set Y) := sites (f '' (g ⁻¹' W))
  refine ⟨⋃ W ∈ countableBasis Y, S W \ interiorSites (S W),
    (countable_countableBasis Y).biUnion fun W _ ↦ h (S W), ?_⟩
  intro x hx m hm q hq
  have hc : IsClosed (range (fun n ↦ (f n, g n))) :=
    closed_range IsGδ.singleton (hf.prodMk hg)
  suffices (q, g m) ∈ closure (range (fun n ↦ (f n, g n))) by
    obtain ⟨n, hn⟩ := hc.closure_subset this
    exact ⟨n, Prod.mk.inj hn⟩
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, B, hb, hs⟩ := mem_nhds_prod_iff.mp hu
  obtain ⟨W, hw, hm', hwb⟩ := (isBasis_countableBasis Y).mem_nhds_iff.mp hb
  have hsite : x ∈ S W := ⟨f m, mem_image_of_mem _ hm', hm⟩
  have hi : x ∈ interiorSites (S W) := by
    by_contra hn
    exact hx (mem_iUnion₂.mpr ⟨W, hw, hsite, hn⟩)
  have hq' := hq.forced (K := f '' (g ⁻¹' W)) hi fun _ hy _ ↦ hy
  obtain ⟨_, hp, n, hn, rfl⟩ := mem_closure_iff_nhds.mp hq' V hv
  exact ⟨(f n, g n), hs ⟨hp, hwb hn⟩, mem_range_self n⟩

end TopologyByExample.LuzinResolution
