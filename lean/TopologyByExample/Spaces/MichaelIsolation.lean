/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MichaelProfiles
public import TopologyByExample.Theorems.CompletelyBaireHits
public import TopologyByExample.Theorems.CompletelyBairePieces
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.DenseSets
import all TopologyByExample.Theorems.CozeroComplements
import Mathlib.Topology.Order.Separable

/-!
# Dense isolated points and cozero sets in Michael modifications

A countable set of isolated points can accumulate at every retained
point. Concentration then bounds each cozero set disjoint from that
countable set. In the Bernstein example the retained points form a
completely Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

/-- The irrational points witness density of the isolated points in the Michael line. -/
theorem MichaelLine.denseIsolatedPoints : DenseIsolatedPoints MichaelLine :=
  MichaelLine.dense_irrationals.mono fun _ hx ↦ MichaelLine.isOpen_singleton hx

namespace MichaelModification

variable {X : Type} [TopologicalSpace X] {D L : Set X}

/-- The points of the dense isolated part remain isolated in the modification. -/
theorem denseIsolatedPoints (hd : Dense (L \ D)) : DenseIsolatedPoints (Space D L) :=
  (dense_isolated hd).mono fun _ hx ↦ open_singleton hx

private theorem cozero_countable (hc : Concentrated D L) {V : Set (Space D L)}
    (hv : IsCozero V) (hs : range (keep L : D → _) ⊆ Vᶜ) : V.Countable := by
  have hg : IsGδ Vᶜ := by
    obtain ⟨f, hf, he⟩ := hv
    rw [← he]
    exact isClosed_singleton.isGδ.preimage hf
  obtain ⟨U, hu, he⟩ := hg.eq_iInter_nat
  have h := countable_iUnion fun n ↦ concentrated_iff.mp hc _ (hu n)
    (hs.trans (he.symm ▸ iInter_subset U n))
  rwa [← compl_iInter, ← he, compl_compl] at h

/-- Concentration at a retained part, with large dense isolated part,
precludes cozero complementation. -/
theorem Large.not_cozero [SecondCountableTopology X] [T1Space X] (hl : Large D L)
    (hd : Dense (L \ D)) (hc : Concentrated D L) : ¬CozeroComplementedSpace (Space D L) := by
  intro h
  obtain ⟨T, ht, he, hT⟩ := hd.exists_countable_dense_subset
  let U := (out : Space D L → X) ⁻¹' T
  have hu : U.Countable := he.preimage injective_out
  have : T1Space (Space D L) := t1
  have hz : IsCozero U := by
    simpa using isCozero_sUnion (hu.image (fun x ↦ ({x} : Set (Space D L)))) (by
      rintro _ ⟨x, hx, rfl⟩
      exact clopen_zero (IsClopen.compl ⟨isClosed_singleton, open_singleton (ht hx).2⟩))
  obtain ⟨V, hv, hdis, hdense⟩ := h.out U hz
  have hsub : range (keep L : D → _) ⊆ Vᶜ := by
    rintro _ ⟨d, rfl⟩ hvd
    obtain ⟨W, hw, hdw, hs⟩ := isOpen_iff.mp hv.isOpen _ hvd d.property
    obtain ⟨x, hx, htx⟩ := hT.inter_open_nonempty W hw ⟨_, hdw⟩
    let p : Space D L := point x (.inr (ht htx).1)
    exact disjoint_left.mp hdis (show p ∈ U from htx) (hs hx)
  refine hl.uncountable ((hu.union (cozero_countable hc hv hsub)).mono fun x hx ↦ ?_)
  obtain ⟨_, rfl, hmem⟩ := mem_closure_iff.mp (hdense x) _ (open_singleton hx) rfl
  exact hmem

/-- A modification is completely Baire precisely when its retained part is. -/
theorem completelyBaire_iff : CompletelyBaire (Space D L) ↔ CompletelyBaire D :=
  CompletelyBaire.iff_isolated_complement closedEmbedding_keep fun _ hp ↦
    open_singleton fun hd ↦ hp ⟨⟨_, hd⟩, injective_out rfl⟩

/-- The Bernstein modification of integer sequence space is completely Baire. -/
theorem bern_completelyBaire : CompletelyBaire (Space bernD bernL) := by
  refine completelyBaire_iff.mpr (CompletelyBaire.of_hits IsEmbedding.subtypeVal
    fun K hk hu ↦ ?_)
  rw [Subtype.range_val]
  exact (bern_meets hk.isClosed hu).2

end MichaelModification

end TopologyByExample
