/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Book
public import TopologyByExample.Forcing.RandomFree.Read
public import TopologyByExample.Forcing.RandomFree.Rows
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Unbounded good sets in the final model

Reflect the array of forbidden slots and its table of good finite
sets to the same CH stage. Sparsity passes down. There is a labelled
order at this stage, so the scheduled request produces one. The labels
on its generic filter give the required unbounded set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel CanjarIteration

/-- Each sparse array admits an unbounded set all of whose finite subsets are good. -/
@[expose] def HasGoodSets (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ T, Sparse V T → T ⊆ ZFSet.prod (aleph1In V) (ZFSet.prod (aleph1In V) ZFSet.omega) →
    ∃ X ∈ V, X ⊆ aleph1In V ∧ IsCofinalAleph1In V X ∧
      ∀ s ∈ finSubsetsIn V (aleph1In V), s ⊆ X → Good V T s

variable {M : CTM.{u}} {A : ZFSet.{u}} {B : Book M}

local notation "W" => aleph1In M.carrier

/-- The schedule supplies the unbounded good set for every sparse array,
including arrays first appearing in the extension. -/
theorem Schedule.selection (h : Schedule M A B) (hc : CHIn M.carrier) (ha : A ∈ M.carrier)
    (hi : Increasing W A) (hu : Unbounded M.carrier W A) (hd : Downward A)
    {G} (hG : IsGeneric (B.poset B.index_top) G) : HasGoodSets (M.extend _ hG).carrier := by
  intro T ht hts
  let V := (M.extend _ hG).carrier
  have hv := B.aleph1_stage B.index_top hG
  have hw := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hww := hasInjectionIn_refl hw
  have hωw := hasInjectionIn_of_subset hω (omega_subset_aleph1In (M := M.carrier))
  obtain ⟨S, hs, hss, h0, hcov, hrow⟩ := exists_rows ht.mem
  rw [hv] at hss hts
  obtain ⟨α, hα, hK, -, htk, hsel⟩ := h.late.exists_stage_subset hG hs hss ht.mem
    (prod_mem hw (prod_mem hw hω)) (size_product 1 hw (prod_mem hw hω) hww
      (size_product 1 hw hω hww hωw)) hts
  let N := (M.extend _ hK).carrier
  have hn := B.aleph1_stage (B.index_lt hα) hK
  have hsub : N ⊆ V := Book.extend_mono B.index_top (B.index_lt hα)
    (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  have he := hn.trans hv.symm
  have hinc : Increasing (aleph1In N) A := by rw [hn]; exact hi
  have hub : Unbounded N (aleph1In N) A := by
    rw [hn]
    exact fun D hD ↦ h.unbounded ha hi hu hG D (hsub hD)
  have hmn : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  obtain ⟨D, hD, hds, hdk, hdl⟩ := (ht.anti hsub he htk).labelled (B.chIn_stage hc hα hK)
    (hmn ha) hinc hub hd (hcov.anti he)
  rw [hn] at hds hdk hdl
  have hl := (hsel.2 D hD hds hdk).2
    (fun hk ↦ h0 (hk.refl _ (omega_subset_aleph1In ZFSet.omega_zero))) hdl
  obtain ⟨H, hh, hH, hz, hdir, hmeet⟩ := Book.exists_stage_filter hG hα (h.good hα) hK
  rw [← hv] at hl hH hmeet
  exact read_labels hsub (hv.symm ▸ hmn hw) hl hrow hh hH hz hdir hmeet

end TopologyByExample.Forcing.RandomFree
