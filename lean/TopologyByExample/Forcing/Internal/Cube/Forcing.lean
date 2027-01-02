/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Threshold
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.MartinAxiom.AlephOneModel
import TopologyByExample.Forcing.Cardinals.SplittingTower

/-!
# Two ccc extensions of one model and the cube on its first uncountable ordinal

The index set is fixed to the ground model's first uncountable ordinal. The two
extensions recompute the cube and its topology from that one index set. Adding
`ℵ₂` Cohen reals over GCH produces a small compact Hausdorff counterexample to T.
A finite-support iteration giving Martin's axiom at `ℵ₁` makes the cube sequentially
compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

/-- Adding any number of Cohen reals over CH preserves failure of sequential compactness. -/
theorem cohen_not_seqCompact (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) :
    let N := (M.extend (cohenPoset M.carrier κ hκ) hG).carrier
    let I := aleph1In M.carrier
    ¬ Internal.SeqCompact N (powersetIn N I) (opens N I) := by
  intro N I
  have he : aleph1In N = I := ccc_aleph1In_eq M _ (cohenPoset_hasCCC hκ) hG
  rw [← he, seqCompact_alephOne_cube_iff]
  exact not_not_intro (cohenPoset_preserves_splitting_aleph1 M hCH hκ hG)

/-- Over GCH the Cohen cube at `ω₁` is small enough to refute T. -/
theorem cohen_alephTwo_not_T (M : CTM.{u}) (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    let N := (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier
    PowerAleph1EqContinuumIn N ∧ SplittingNumberEqAleph1In N ∧ ¬ Internal.T N := by
  have hp := (cohenPoset_aleph2_cardinal_axioms M hGCH hG).2.1
  have hs := cohenPoset_preserves_splitting_aleph1 M (gchIn_implies_chIn hGCH) aleph2In_mem hG
  exact ⟨hp, hs, not_T_of_power_splitting hp hs⟩

/-- A ccc poset over the same ground model forces sequential compactness of the cube. -/
theorem exists_ccc_forces_seqCompact (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ P : ForcingPoset M.carrier, HasCCC M.carrier P ∧ ∀ G (hG : IsGeneric P G),
      let N := (M.extend P hG).carrier
      let I := aleph1In M.carrier
      MartinAxiomAleph1In N ∧ Internal.SeqCompact N (powersetIn N I) (opens N I) := by
  obtain ⟨book, hb, hbf, hh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  let P := fsIterPoset M.carrier book hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ (ZFSet.mem_insert _ _)
  refine ⟨P, hc, fun G hG ↦ ?_⟩
  have hMA := fsIter_satisfies_MA_aleph1 M hb hbf hh hG
  refine ⟨hMA, ?_⟩
  rw [← ccc_aleph1In_eq M P hc hG, seqCompact_alephOne_cube_iff]
  exact martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA

/-- An actual transitive model in which the cube witnesses failure of T. -/
theorem exists_ctm_not_T :
    ∃ N : CTM.{u}, PowerAleph1EqContinuumIn N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      ¬ Internal.T N.carrier := by
  obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{u}
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, cohen_alephTwo_not_T M hg hG⟩

/-- An actual transitive model satisfying sequential compactness of the `ω₁` cube. -/
theorem exists_ctm_seqCompact :
    ∃ N : CTM.{u}, Internal.SeqCompact N.carrier (powersetIn N.carrier (aleph1In N.carrier))
      (opens N.carrier (aleph1In N.carrier)) := by
  obtain ⟨N, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨N, (seqCompact_alephOne_cube_iff _).mpr
    (martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA)⟩

end TopologyByExample.Forcing.InternalCube
