/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Theorems.BorelSelection
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.CpGamma
import TopologyByExample.Theorems.CpInterpolation
import Mathlib.Tactic

/-!
# Exponential ω-domination in Fréchet function spaces

Under Borel's conjecture a γ-space has only countable metrizable
continuous images. Exponential ω-domination in the function space
would turn any family separating ℵ₁ points into such an image
separating the same points.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileSmallImages

open SelectionPrinciples

open QagtPartQ3

private theorem countable {X : Type} [TopologicalSpace X] [T35Space X]
    (hd : HasExpOmegaDomination (CpSpace X)) (hr : Rothberger X)
    (h : BorelConjecture) : Countable X := by
  classical
  by_contra hX
  let I := (ℵ_ 1 : Cardinal.{0}).out
  have hI : #I = ℵ_ 1 := mk_out _
  obtain ⟨e⟩ := (le_def I X).mp (hI.trans_le (aleph_one_le_iff.mpr
    (lt_of_not_ge (mt mk_le_aleph0_iff.mp hX))))
  have ht (p : I × I) : ∃ f : CpSpace X, f.val (e p.1) = f.val (e p.2) → p.1 = p.2 := by
    let u (x : X) : ℝ := if x = e p.1 then 0 else 1
    obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant
      ((finite_singleton (e p.2)).insert (e p.1)) u
    refine ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, fun he ↦ ?_⟩
    by_contra hn
    change g.toFun _ = g.toFun _ at he
    rw [hg _ (mem_insert _ _), hg _ (.inr rfl)] at he
    simp [u] at he
    exact hn he.symm
  choose f hf using ht
  have hf' : #(range f) ≤ 𝔠 := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, hI]
    exact (mul_le_mul' aleph_one_le_continuum aleph_one_le_continuum).trans_eq continuum_mul_self
  obtain ⟨A, ha, hs⟩ := hd (range f) hf'
  have : Countable A := ha.to_subtype
  let F (x : X) (g : A) := g.val.val x
  have hc : (range F).Countable :=
    hr.countable_range h (continuous_pi fun g ↦ g.val.property)
  have hi : Injective (rangeFactorization F ∘ e) := by
    intro i j hij
    have he : F (e i) = F (e j) := congrArg Subtype.val hij
    have ev (x : X) : Continuous (fun g : CpSpace X ↦ g.val x) :=
      (continuous_apply x).comp continuous_subtypeVal
    have hsub : A ⊆ {g : CpSpace X | g.val (e i) = g.val (e j)} :=
      fun g hg ↦ congrFun he ⟨g, hg⟩
    exact hf (i, j) (closure_minimal hsub (isClosed_eq (ev _) (ev _))
      (hs (mem_range_self (i, j))))
  have : Countable (range F) := hc.to_subtype
  exact aleph0_lt_aleph_one.not_ge (hI.symm.trans_le ((mk_le_of_injective hi).trans mk_le_aleph0))

/-- TBE-OP-3161 under Borel's conjecture. In fact the domain is countable. -/
public theorem op3161 (h : BorelConjecture) : TkachukFrechetCpExpOmegaDominationSeparable := by
  intro X _ _ hf hd
  let e : PointwiseFunctionSpace X ℝ ≃ₜ CpSpace X := PointwiseFunctionSpace.homeomorphSubtype
  have hg : GerlitsNagy X :=
    PointwiseFunctionSpace.frechet_iff_gerlitsNagy.mp
      ((Homeomorph.frechetUrysohnSpace_iff e).mpr hf)
  have : Countable X := countable hd hg.rothberger h
  have : SecondCountableTopology (X → ℝ) := inferInstance
  have : SecondCountableTopology (CpSpace X) :=
    IsInducing.secondCountableTopology (f := fun f : CpSpace X ↦ f.val) ⟨rfl⟩
  infer_instance

assert_standard_axioms op3161

end TopologyByExample.OpenProblems.Resolved.ProfileSmallImages
