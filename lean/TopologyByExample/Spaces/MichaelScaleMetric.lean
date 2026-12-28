/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelBases
public import TopologyByExample.Spaces.MichaelCovers

/-!
# Metrizability of Michael modifications

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open MichaelModification

variable {X : Type} [TopologicalSpace X] [MetrizableSpace X] {D L : Set X}

/-- A Michael modification of a metric space is metrizable exactly when its
retained points form a Gδ. The discrete labels in the embedding are blank
on the respective open neighbourhoods of the retained set. -/
theorem metric_iff : MetrizableSpace (Space D L) ↔ IsGδ (range (keep L : D → _)) := by
  classical
  refine ⟨fun _ ↦ closed_keep.isGδ, ?_⟩
  intro h
  obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
  have hk (n : ℕ) (p : Space D L) (hp : out p ∈ D) : p ∈ U n :=
    iInter_subset U n (he ▸ (show p ∈ range (keep L : D → _) from
      ⟨⟨out p, hp⟩, injective_out rfl⟩))
  let : TopologicalSpace (Option X) := ⊥
  have : DiscreteTopology (Option X) := ⟨rfl⟩
  let label (p : Space D L) (n : ℕ) := if p ∈ U n then none else some (out p)
  let e (p : Space D L) := (out p, label p)
  have hc : Continuous e := by
    refine continuous_out.prodMk (continuous_pi fun n ↦ continuous_def.mpr fun V _ ↦ ?_)
    refine MichaelModification.isOpen_iff.mpr fun p hp hd ↦ ?_
    obtain ⟨W, hw, hx, hs⟩ := MichaelModification.isOpen_iff.mp (ho n) p (hk n p hd) hd
    refine ⟨W, hw, hx, fun q hq ↦ ?_⟩
    change label q n ∈ V
    change label p n ∈ V at hp
    simpa only [label, ite_eq_left (hk n p hd), ite_eq_left (hs hq)] using hp
  have hi : IsEmbedding e := by
    refine ⟨isInducing_iff_nhds.mpr fun p ↦ le_antisymm (hc.tendsto p).le_comap ?_,
      fun _ _ h ↦ injective_out (congrArg Prod.fst h)⟩
    intro V hv
    by_cases hp : out p ∈ D
    · rw [nhds_keep hp] at hv
      obtain ⟨W, hw, hs⟩ := mem_comap.mp hv
      exact mem_comap.mpr ⟨_, (continuous_fst.tendsto (e p)) hw, hs⟩
    have hn : p ∉ range (keep L : D → _) := by rintro ⟨d, rfl⟩; exact hp d.property
    rw [he, mem_iInter] at hn
    obtain ⟨n, hn⟩ := not_forall.mp hn
    let c (z : X × (ℕ → Option X)) := z.2 n
    have ht : Continuous c := (continuous_apply n).comp continuous_snd
    refine mem_comap.mpr ⟨c ⁻¹' {some (out p)}, ((isOpen_discrete _).preimage ht).mem_nhds
      (show label p n = _ from ite_eq_right hn), fun q hq ↦ ?_⟩
    change label q n = some (out p) at hq
    have heq : q = p := by
      by_cases h : q ∈ U n
      · simp [label, h] at hq
      · exact injective_out (Option.some.inj ((ite_eq_right h).symm.trans hq))
    exact heq.symm ▸ mem_of_mem_nhds hv
  exact hi.metrizableSpace

end TopologyByExample.MichaelScale
