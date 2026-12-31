/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinPoints.Read
public import TopologyByExample.Forcing.MartinAxiom.Statement
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
import TopologyByExample.Forcing.MixedIteration.Book

/-!
# Martin's axiom at the end of the iteration

Transfer the order and the family of dense sets to relations on
the first uncountable ordinal and use the filter obtained at a late
stage. The image generates the required filter on the original order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MartinPoints

open TransitiveModel ProperIteration BoundedQSet PartitionForcing StageReflect


variable {M : CTM.{u}} {b : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- A countable support iteration with the indicated stages gives Martin's axiom at ℵ₁. -/
theorem martin (hb : b ∈ M.carrier) (hbk : IsBookkeeping M b)
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hPs : (full S).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ∀ β ∈ tasks M b, SameStage S (schedule hb) β)
    (hG : IsGeneric (full S) G) : MartinAxiomAleph1In (finalModel hG).carrier := by
  intro Q hc hq 𝒟 h𝒟 hi hd
  let N := (finalModel hG).carrier
  have hw := aleph1In_mem (M := N)
  have hω := hasInjectionIn_of_subset (omega_mem (M := N)) (omega_subset_aleph1In (M := N))
  obtain ⟨π, hπ, R, hr, E, he, hf, h0, hsur, hrs, hle, hes, hde, hcov⟩ :=
    FilteredBook.exists_transfer Q hq (insert_mem Q.P_mem h𝒟) (ZFSet.mem_insert _ _)
      (hasInjectionIn_insert_of_infinite hw hω h𝒟 Q.P_mem hi) fun D hD ↦ by
        rcases ZFSet.mem_insert_iff.mp hD with rfl | hD
        · exact fun p hp ↦ ⟨p, hp, Q.le_refl _ hp⟩
        · exact hd D hD
  have hbdd := boundedPreorder_of_map hc hπ hf h0 hsur hle
  rw [iter_aleph1 hAll.proper _ hG] at hrs hes hf hle hde hcov hbdd
  obtain ⟨H, hH, hHs, h0H, hDir, hHit⟩ :=
    exists_filter hb hbk (hAll.aleph2CC hCH) hPs hst hG hr hrs he hes hbdd hde
  exact fsIter_ma_sc_push_filter Q hπ hf h0 hle (fun _ h ↦ hcov _ (ZFSet.mem_insert_of_mem _ h))
    hH hHs h0H hDir hHit

end TopologyByExample.Forcing.MartinPoints
