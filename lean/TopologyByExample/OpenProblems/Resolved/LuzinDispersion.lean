/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.OmegaRothbergerProduct

/-!
# Under CH, an ω-Rothberger space with a Gδ diagonal and no countable dispersion set

Under the continuum hypothesis take the product of the generic Luzin set
and a countably infinite cofinite space. Both factors have a Gδ diagonal.
The product is ω-Rothberger and has uncountably many pairwise disjoint
nontrivial connected fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined CoverGames

private abbrev Fibre := _root_.CofiniteTopology ℕ
private abbrev Example := GenericLuzinSpace × Fibre

private theorem diagonal_example : IsGδ (diagonal Example) := by
  have hx : IsGδ (diagonal GenericLuzinSpace) := isClosed_diagonal.isGδ
  have : Countable Fibre := .of_equiv ℕ _root_.CofiniteTopology.of
  have hy : IsGδ (diagonal Fibre) := gdeltaDiagonal_of_countable
  let f : Example × Example → GenericLuzinSpace × GenericLuzinSpace :=
    fun p ↦ (p.1.1, p.2.1)
  let g : Example × Example → Fibre × Fibre := fun p ↦ (p.1.2, p.2.2)
  have hf : Continuous f := continuous_fst.prodMap continuous_fst
  have hg : Continuous g := continuous_snd.prodMap continuous_snd
  have he : diagonal Example =
      f ⁻¹' diagonal GenericLuzinSpace ∩ g ⁻¹' diagonal Fibre := by
    ext p
    exact Prod.ext_iff
  rw [he]
  exact (hx.preimage hf).inter (hy.preimage hg)

private theorem no_countable_dispersion (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ HasCountableDispersionSet Example := by
  refine SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left
    (GenericLuzinSpace.not_countable h) ?_
  intro _
  have : Nontrivial Fibre := (_root_.CofiniteTopology.of (X := ℕ)).symm.nontrivial
  exact not_subsingleton Fibre subsingleton_of_preconnected_totallyDisconnected

private theorem omega_example (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Wins .omega .one .sequence Example := by
  have : Countable Fibre := .of_equiv ℕ _root_.CofiniteTopology.of
  exact (generic_luzin h).omegaRothberger_prod_countable

/-- A Rothberger space with a Gδ diagonal and no countable dispersion set under CH. -/
public theorem op11293_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : RankedTriple0160 :=
  ⟨Example, inferInstance, diagonal_example, no_countable_dispersion h,
    rothberger_of_omega (omega_example h)⟩

end TopologyByExample.OpenProblems.Resolved
