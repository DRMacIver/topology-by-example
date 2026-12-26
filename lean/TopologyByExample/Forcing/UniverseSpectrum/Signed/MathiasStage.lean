/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.MathiasGround
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.MathiasMixed
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.ShortMathias.Model

/-!
# The mixed extension and the property of its future extensions

The Hechler stages lower the bounding number, proving strictness. As in
`ShortMathias.Model`, the other stages build an ultrafilter tower.
The first extension supplies a tower family in every later extension
preserving cardinals with continuum ℵ₂. Keeping this conclusion for
arbitrary later extensions avoids tying it to a particular final forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel UniverseProfile TowerFamily CompactnessFails

/-- Simultaneous conclusions of the mixed iteration. -/
structure MathiasStage (W : CTM.{u}) : Prop where
  cell : (withTree false true false false false false false true).Cell W.carrier
  pair : SouslinPairIn W.carrier
  continuum : ContinuumEqAleph2In W.carrier
  ultrafilter : UltrafilterTowerIn W.carrier
  towers : ∀ N : CTM.{u}, KeepsCardinals W N → ContinuumEqAleph2In N.carrier →
    LargeTowerFamilyIn N.carrier

theorem next_mathias (M : CTM.{u}) (h : MathiasGround M) : M.Next MathiasStage := by
  obtain ⟨⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, -, hb⟩ := h
  obtain ⟨P, hP, hs, hall⟩ := mixed_poset M hc hp
  refine CTM.Next.of_change M P (fun h ↦ Bool.false_ne_true (h.cell.largeBounding.mpr hb))
    fun G hG ↦ ?_
  obtain ⟨V, hT, hV, h⟩ := hall G hG
  obtain ⟨hd, hr, hu⟩ := ShortMathias.cofinal hV h
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  obtain ⟨hc', hp'⟩ := continuum_of_ccc M P hP hs hc hp hG
  have hC := hV.closedPartitionIn hd
  have hd := hV.dominatingNumberEqAleph1In hd
  have hM := hV.meagreUniformityEqAleph1In hr
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have h0 := continuumEqAleph2In_implies_not_chIn hc'
  have h1 := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hM
  have h2 := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  refine ⟨by constructor <;> simp [withTree, *],
    hN _ hsub (ccc_aleph1In_eq M P hP hG) (hT W hW hWT), hc', hu, fun N hk hcN ↦ ?_⟩
  have ht := pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
    (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA)
  exact ((keepsCardinals_of_ccc M P hP hG).trans hk).largeTowerFamilyIn ht hCH hcN.2

theorem builds_mathiasStage : CTM.Builds Ground.{u} MathiasStage :=
  builds_mathiasGround.step next_mathias

end TopologyByExample.Forcing.Signed
