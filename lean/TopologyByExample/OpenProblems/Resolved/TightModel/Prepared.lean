/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RowTags

/-!
# The parameters for the master row

A model needs the row spaces, the chosen reference nodes and the
operations on rows, as well as the individual avoidance tests.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

/-- Closure properties used for the master tuple. -/
structure Prepared (K : ZFSet.{u}) : Prop where
  /-- The tree is present. -/
  tree : D.T ∈ K
  /-- The reference nodes at low levels are present. -/
  node : ∀ α ∈ Model.height V K, apply S.c α ∈ K
  /-- All earlier row spaces are present. -/
  rows : ∀ α ∈ Model.height V K, D.rows α ∈ K
  /-- Earlier projections preserve the submodel. -/
  view : ∀ α ∈ Model.height V K, ∀ β ∈ aleph1In V,
    ∀ w ∈ D.T, w ∈ K → ∀ z ∈ D.rows β, z ∈ K → D.view (level D.T α) w z ∈ K
  /-- Lifted tests preserve the submodel. -/
  pull : ∀ α ∈ Model.height V K, ∀ w ∈ D.T, w ∈ K → ∀ F ∈ apply S.f α,
    F ∈ K → D.pull α (dom w) (apply S.c α) w F ∈ K
  /-- Every earlier basic index has its test. -/
  avoid : ∀ i ∈ D.I, i ∈ K → D.avoid i ∈ K

/-- A single tag ensures preparedness. -/
theorem tagged_prepared : Tagged V S.Prepared := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hc := S.nodes
  have hd : Definable2 V (fun y x ↦ y = apply S.c x) := by
    zfdef [Deck.def_apply (V := V)]
  have ha := Tagged.unary ho hd
  have hr := Tagged.unary ho D.def_rows
  have hi := Tagged.unary D.opens D.def_avoid
  have h := (((((Tagged.has D.tree).both ha).both hr).both (tagged_view D)).both
    S.tagged_pull).both hi
  apply h.imp
  rintro θ K H ⟨⟨⟨⟨⟨ht, hn⟩, hr⟩, hv⟩, hp⟩, hi⟩
  refine ⟨ht, ?_, ?_, hv, hp, fun i h hk ↦ hi i h hk (D.avoid_mem (H.trans hk))⟩
  · intro α h
    obtain ⟨hk, ha⟩ := ZFSet.mem_inter.mp h
    exact hn α ha hk (apply_mem hc (H.trans hk))
  intro α h
  obtain ⟨hk, ha⟩ := ZFSet.mem_inter.mp h
  exact hr α ha hk (D.rows_mem ha)

namespace Prepared

variable {S} (P : S.Prepared K) (N : Model V θ K)
include P N

/-- Every node at an earlier level belongs to the model. -/
theorem early (ht : t ∈ D.T) (he : dom t ∈ Model.height V K) : t ∈ K :=
  TreePoset.level_subset N (TreePoset.mem_trees.mpr ⟨D.tree, D.souslin⟩) P.tree ht
    (ZFSet.mem_inter.mp he).1

omit P in
/-- Conversely a node in the model has earlier height. -/
theorem short (ht : t ∈ D.T) (hk : t ∈ K) : dom t ∈ Model.height V K :=
  ZFSet.mem_inter.mpr ⟨TreePoset.model_dom_mem N hk, D.souslin.isOrdinal_dom ht⟩

/-- Lifting to an earlier level preserves membership in the submodel. -/
theorem lifted (ha : α ∈ Model.height V K) (hb : β ∈ Model.height V K)
    (hv : v ∈ level D.T β) (hf : F ∈ apply S.f α) (hk : F ∈ K) :
    D.pull α β (apply S.c α) v F ∈ K := by
  obtain ⟨ht, he⟩ := ZFSet.mem_sep.mp hv
  have hvk := P.early N ht (he.symm ▸ hb)
  rw [← he]
  exact P.pull _ ha _ ht hvk _ hf hk

end Prepared

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
