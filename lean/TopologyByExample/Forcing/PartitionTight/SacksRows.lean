/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Sacks
public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Sacks forcing is row preserving

Countably many sets which are dense in a countable elementary submodel are predense below some Sacks
tree. All trees of the fusion sequence belong to the submodel, since they are finite unions of
members of the submodel. So Sacks forcing is row preserving. The argument adapts the one for Miller
forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PartitionForcing RowHitting
open LaverHitting (definable2_predense)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N E T : ZFSet.{u}}

private theorem sacksUnion_mem_submodel (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hw : ZFSet.omega ∈ θ) (hn : IsCountableElemSubmodel V N (heredCardLtIn V θ)) :
    ∀ {k : ℕ} {W : (Fin k → Bool) → ZFSet.{u}}, (∀ w, W w ∈ N) → sacksUnion k W ∈ N
  | 0, _, h => h _
  | _ + 1, _, h => elemSubmodel_union_mem hθ hr hw hn.2.2
    (sacksUnion_mem_submodel hθ hr hw hn fun _ ↦ h _)
    (sacksUnion_mem_submodel hθ hr hw hn fun _ ↦ h _)

/-- One step of the fusion inside the submodel. -/
private theorem exists_sacks_refine (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hw : ZFSet.omega ∈ θ) (hn : IsCountableElemSubmodel V N (heredCardLtIn V θ))
    (hd : ∀ W ∈ N, W ∈ (sacksPoset V).P → ∃ X ∈ N, X ∈ E ∧ (sacksPoset V).Le X W)
    (hT : IsSacksTree V T) (hTN : T ∈ N) (n : ℕ) :
    ∃ S ∈ N, SacksLeAt V (zfNat n) S T ∧ IsPredenseBelow (sacksPoset V) E S := by
  have hsub : T ⊆ N := elemSubmodel_countable_subset hθ hr hw hn.2.2 hTN
    (isCountableIn_of_subset hT.1 rndBinSeqs_mem hT.2.1 isCountableIn_rndBinSeqs)
  have hex (w : Fin (n - 1) → Bool) : ∃ X ∈ N, X ∈ E ∧
      (sacksPoset V).Le X (sacksSubtree T (sacksBranch T (n - 1) w)) := by
    have hb := sacksBranch_mem hT (n - 1) w
    refine hd _ ?_ (mem_sacksP.mpr (hT.subtree hb))
    exact elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn hTN
      ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)) [_] (by simpa using hsub hb)
      fun _ _ ↦ Iff.rfl
  choose W hWN hWE hW using hex
  obtain ⟨h1, h2⟩ := sacks_keep_pieces hT n W hW
  refine ⟨_, sacksUnion_mem_submodel hθ hr hw hn hWN, h1, fun r hr ↦ ?_⟩
  obtain ⟨w, r', h3, h4⟩ := h2 r hr
  exact ⟨W w, hWE w, r', h3.mem_left, h3, h4⟩

/-- Sacks forcing meets countably many traces on a countable elementary submodel. -/
theorem meetsTraces_sacks : MeetsTraces V (sacksPoset V) := by
  intro θ N A T hθ hr hw hn hP hl ha hc hd hTN hTP
  have hNV := hn.1
  rcases (isCountableIn_iff_empty_or_surj ha).mp hc with rfl | ⟨g, hg, hfunc, hsur⟩
  · exact ⟨T, .refl hTP, fun E hE ↦ (ZFSet.notMem_empty E hE).elim⟩
  have hL : sacksOrd V ∈ V := fusing_sacks.mem
  let B := N ∩ (sacksPoset V).P
  have hb : B ∈ V := inter_mem hNV (sacksPoset V).P_mem
  let R (j U W : ZFSet.{u}) := ZFSet.pair j (ZFSet.pair W U) ∈ sacksOrd V ∧
    ∃ E ∈ A, ZFSet.pair j E ∈ g ∧ IsPredenseBelow (sacksPoset V) E W
  have hR : Definable3 V R := by
    have h1 := definable2_predense (sacksPoset V)
    unfold R
    zfdef [h1]
  obtain ⟨f, hf, hF, hstart, hstep⟩ := exists_sequence_of_definable hb
    (ZFSet.mem_inter.mpr ⟨hTN, hTP⟩) hR (fun j hj U hu ↦ by
      obtain ⟨huN, huP⟩ := ZFSet.mem_inter.mp hu
      have he := apply_mem_codomain hfunc hj
      have hje := pair_apply_mem (isFunction_of_isFunc hfunc) ((dom_eq_of_isFunc hfunc).symm ▸ hj)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨W, hW, h1, h2⟩ := exists_sacks_refine hθ hr hw hn (hd _ he) (mem_sacksP.mp huP) huN n
      exact ⟨W, ZFSet.mem_inter.mpr ⟨hW, h1.le.mem_left⟩, mem_sacksOrd.mpr ⟨hj, h1⟩, _, he, hje,
        h2⟩)
  have hF' : ZFSet.IsFunc ZFSet.omega (sacksPoset V).P f := by
    refine ⟨fun p hp ↦ ?_, hF.2⟩
    obtain ⟨j, hj, U, hu, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.mem_inter.mp hu).2⟩
  obtain ⟨S, -, hs⟩ := sacks_fusion hf hF' fun j hj ↦ (mem_sacksOrd.mp (hstep j hj).1).2
  refine ⟨S, hstart ▸ (hs ∅ ZFSet.omega_zero).le, fun E he ↦ ?_⟩
  obtain ⟨j, hj, hjE⟩ := hsur E he
  obtain ⟨-, E', -, hjE', hh⟩ := hstep j hj
  obtain rfl := (isFunction_of_isFunc hfunc).2 _ _ _ hjE hjE'
  exact fun W hW ↦ hh W (hW.trans (hs _ (ZFSet.omega_succ hj)).le)

/-- Sacks forcing is row preserving. -/
theorem rowPreserving_sacks : RowPreserving V (sacksPoset V) :=
  meetsTraces_sacks.rowPreserving

end TopologyByExample.Forcing.PartitionTight
