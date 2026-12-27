/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Projected

/-!
# From a local dense-set request to a record

Combine the bounded projection of a request with the
translation of sources. Every record so obtained can be used
in the finite reflection induction.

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

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

/-- Uniform domain for bounded separation at a given height. -/
theorem def_domain : Definable2 V (fun Z α ↦ Z = ZFSet.prod D.T (D.blocks α)) := by
  have ht := D.tree
  have h : DefinablePred V (fun ρ ↦ ∀ p ∈ V, p ∈ ρ 0 ↔
      ∃ t ∈ D.T, ∃ X ∈ D.blocks (ρ 1), p = ZFSet.pair t X) := by
    zfdef [D.def_blocks]
    exact fun _ h ↦ D.blocks_mem h
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (prod_mem ht (D.blocks_mem (hv 1)))]
  simp only [ZFSet.mem_prod]

/-- All parameters for the diagrams can be tagged together. -/
theorem tagged_informed (hl : L ∈ V) : Tagged V (fun K ↦ D.Informed K L) := by
  have hv : aleph1In V ∈ V := aleph1In_mem
  have h := ((((Tagged.has D.tree).both (Tagged.has (prod_mem D.tree D.tree))).both
    (Tagged.unary hv D.def_blocks)).both (Tagged.unary hv D.def_domain))
  apply (((h.both (Tagged.has (powersetIn_mem hl))).both
    (Tagged.has D.switches_mem)).both (Tagged.has (D.diagram_mem hl))).imp
  rintro θ K N ⟨⟨⟨⟨⟨⟨ht, hp⟩, hb⟩, hd⟩, hs⟩, hu⟩, hm⟩
  refine ⟨ht, hp, ?_, ?_, hs, hu, hm⟩
  · intro α ha
    obtain ⟨hk, ha'⟩ := ZFSet.mem_inter.mp ha
    exact hb _ ha' hk (D.blocks_mem (N.trans hk))
  intro α ha
  obtain ⟨hk, ha'⟩ := ZFSet.mem_inter.mp ha
  exact hd _ ha' hk (prod_mem D.tree (D.blocks_mem (N.trans hk)))

variable (Λ : Kit V) (hτ : τ ∈ V)

/-- The record used to answer the local request Q. -/
def report (r α b : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → Prop) :=
  D.probe Λ.L α b (Λ.project τ (Λ.deck hτ).lists D.T r α Q)

/-- The parameters at the moment of reflection. -/
structure Request (θ K r α b : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The submodel. -/
  model : Model V θ K
  /-- Awareness of the parameters of the token order. -/
  aware : Λ.Aware K D.T
  /-- The parameters of the row diagrams. -/
  informed : D.Informed K Λ.L
  /-- The common tag. -/
  tag : τ ∈ K
  /-- The underlying set of conditions. -/
  lists : (Λ.deck hτ).lists ∈ K
  /-- The original request from the model. -/
  localSet : Copies.Local K D.T Q
  /-- The retained part. -/
  lower : r ∈ (Λ.deck hτ).lists
  /-- The retained part is in the model. -/
  old : r ∈ K
  /-- The common cut. -/
  low : α ∈ Model.height V K
  /-- The original prefix. -/
  node : b ∈ level D.T α
  /-- The prefix is in the model. -/
  prefix_mem : b ∈ K

namespace Request

variable {D Λ hτ} {Q : ZFSet.{u} → ZFSet.{u} → Prop}
  (H₀ : D.Request Λ hτ θ K r α b Q)
include H₀

/-- The label request is in the model. -/
theorem projected : Λ.project τ (Λ.deck hτ).lists D.T r α Q ∈ K :=
  H₀.aware.inside H₀.model H₀.localSet H₀.tag (ZFSet.mem_inter.mp H₀.low).1 H₀.old H₀.lists

/-- The final record is in the model. -/
theorem inside : D.report Λ hτ r α b Q ∈ K :=
  H₀.informed.inside H₀.model H₀.prefix_mem H₀.projected H₀.low

/-- The original request persists on extension. -/
theorem up (hp : Q p d) (he : e ∈ D.T) (hle : d ⊆ e) : Q p e := by
  rcases H₀.localSet with ⟨E, _, rfl⟩ | ⟨E, _, rfl, hu⟩
  · exact hp
  exact hu _ _ _ he hp hle

/-- The report is a persistent record. -/
theorem record (hm : Merging D.T) : Filters.Record D α (D.report Λ hτ r α b Q) := by
  apply D.record_probe hm (ZFSet.mem_sep.mp H₀.node).1 (ZFSet.mem_inter.mp H₀.low).2
    (H₀.model.trans H₀.inside)
  intro d _ e he hle Y hp
  obtain ⟨_, hy, p, hp, hq, hh⟩ := mem_relation.mp hp
  exact mem_relation.mpr ⟨he, hy, p, hp, H₀.up hq he hle, hh⟩

end Request

end Chart

end TopologyByExample.Forcing.LevelSelection
