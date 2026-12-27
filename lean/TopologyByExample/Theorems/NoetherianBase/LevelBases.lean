/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Levels

/-!
# Noetherian outer bases at a fixed trace size

First work at fixed trace and regular open cardinalities. There the two
colourings, by a trace colour and by a label in a trace fiber, make each class
an antichain. After compression one can drop the second colour since equal
traces determine equal regular open cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase


namespace Decomposition

variable {X : Type} [TopologicalSpace X] [RegularSpace X] [T1Space X] (G : Decomposition X)

/-- The joint level admits a Noetherian regular open outer base. -/
theorem band_outer (κ μ : Cardinal.{0}) : HasOuter (G.band κ μ) := by
  by_cases h : (G.band κ μ).Nonempty
  · have hμ := G.band_bound h
    let K := μ.ord.ToType
    have hk : #K = μ := mk_ord_toType _
    have hi := (colorSize_infinite κ).trans (hμ.trans_eq hk.symm)
    have : Nonempty K := mk_ne_zero_iff.mp (aleph0_pos.trans_le hi).ne'
    let F := G.restrict {V : Set X | IsRegularOpen V} κ μ
    have hf : Outer (G.band κ μ) F := by
      apply G.restrict_outer
      refine ⟨fun _ hu ↦ hu, fun x _ U hx hu ↦ ?_⟩
      obtain ⟨V, hv, hxv, hs⟩ := regular_inside hu hx
      exact ⟨V, hv, hxv, subset_closure.trans hs⟩
    obtain ⟨c, hc⟩ := color_exact G.cells K (hμ.trans_eq hk.symm)
    have hl (U) (hu : U ∈ F) : #{V ∈ F | G.trace V = G.trace U} ≤ #K := by
      have hs : {V ∈ F | G.trace V = G.trace U} ⊆ G.supported U :=
        fun _ hv ↦ ⟨hv.1.1, hv.2.subset⟩
      exact (mk_le_mk_of_subset hs).trans
        ((G.supported_le hu.1).trans_eq (hu.2.2.trans hk.symm))
    obtain ⟨l, he⟩ := label_fibers F G.trace hl
    have hp : #(K × K) = μ := by rw [mk_prod, lift_id, mul_eq_self hi, hk]
    refine compress hf (fun U ↦ (c (G.trace U), l U)) (hi.trans_eq (hk.trans hp.symm))
      (fun k S hs hn ↦ ?_) ((G.rich_band κ μ).weaken hp.le)
    obtain ⟨A, ha⟩ := hn
    refine ⟨A, ha, fun B hb hab ↦ ?_⟩
    have hx := (hs ha).2.trans (hs hb).2.symm
    have ht := hc _ _ (hs ha).1.2.1 (hs hb).1.2.1 (G.trace_mono hab) (congrArg Prod.fst hx)
    exact (he A (hs ha).1 B (hs hb).1 ht (congrArg Prod.snd hx)).symm.subset
  · exact (isolated_outer univ).mono fun x hx ↦ (h ⟨x, hx⟩).elim

/-- All the nonisolated points with a fixed local trace size have one Noetherian
regular open outer base. This includes the finite trace sizes. -/
theorem level_outer (κ : Cardinal.{0}) : HasOuter (G.level κ) := by
  choose B hb hn using G.band_outer κ
  let F := {U : Set X | #(G.trace U) = κ ∧ U ∈ B (rho U)}
  have hf : Outer (G.level κ) F := by
    refine ⟨fun U hu ↦ (hb (rho U)).1 U hu.2, ?_⟩
    intro x hx U hxu hu
    obtain ⟨A, ⟨ha, ht, hr⟩, hxa, hs⟩ :=
      (G.restrict_outer (hb (atPoint rho x))).2 x ⟨hx, rfl⟩ U hxu hu
    exact ⟨A, ⟨ht, hr.symm ▸ ha⟩, hxa, hs⟩
  let K := (colorSize κ).ord.ToType
  have hk : #K = colorSize κ := mk_ord_toType _
  obtain ⟨c, hc⟩ := color_exact G.cells K hk.ge
  refine compress hf (fun U ↦ c (G.trace U)) ((colorSize_infinite κ).trans_eq hk.symm)
    (fun k ↦ ?_) ((G.rich_level κ).weaken hk.le)
  apply Noetherian.upper
  rintro A ⟨ha, ea⟩
  refine ⟨_, hn (rho A), ?_⟩
  rintro D ⟨hd, ed⟩ had
  have ht := hc _ _ ha.1 hd.1 (G.trace_mono had) (ea.trans ed.symm)
  rw [G.rho_eq (hf.1 A ha) (hf.1 D hd) ht]
  exact hd.2

end Decomposition


end TopologyByExample.NoetherianBase
