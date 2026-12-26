/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RowsAbove
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Generic

/-!
# Total properness, isomorphisms and preservation of the reading tree

These results apply to every branch ladder. The assumptions about the
absence of stationary orthogonal sets enter in the separate argument
for a stationary witness. Here we also give the master with one extra
entry whenever all promises of the submodel tolerate that entry.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

/-- The preservation criterion holds for the forcing of every branch ladder. -/
theorem preserves : Preserves B.table.forcing B.T := by
  apply B.table.preserves
  intro θ K L h H _ hp _ he _
  have C := B.limits H hp he
  refine ⟨_, B.reads C, B.supply C (empty_mem _) (B.extra_empty K) (B.extra_empty L),
    fun γ hγ hδγ ↦ ⟨_, B.traceTests C isCountableIn_empty (ZFSet.empty_subset _)
      (empty_fin aleph1In_mem) (fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim) hγ hδγ⟩⟩

/-- Paired total masters without a restriction on the isomorphisms. -/
theorem paired (A : ZFSet.{u}) : TotalPicOn A B.poset := B.preserves.totalPic A

/-- The ordinary isomorphism condition at ℵ₂. -/
theorem pic : IsPicIn V B.poset := B.preserves.pic

/-- The order is totally proper. -/
theorem total : RowHitting.TotallyProper V B.poset := B.preserves.total

/-- Each stage is proper. -/
theorem proper : IsProperIn V B.poset := B.preserves.proper

/-- A master may include one prescribed positive entry provided it
respects each of the submodel's promises. -/
theorem insert_master {θ K : ZFSet.{u}} (H : Model V θ K)
    (hP : B.poset.P ∈ K) (hp : p ∈ B.poset.P) (hpk : p ∈ K)
    (hx : x ∈ B.X) (hE : B.Extra K {x}) :
    ∃ q, B.poset.Le q p ∧ x ∈ q ∧
      ∀ D ∈ K, D ⊆ B.poset.P → B.poset.IsDense D → ∃ r ∈ D, r ∈ K ∧ B.poset.Le q r := by
  obtain ⟨g, hg, ha⟩ := IsoPair.refl H.mem H.regular H.large H.elem
  have C := B.limits hg hP (ha _ hP)
  have hv := trans B.points hx
  have hs := B.supply C (singleton_mem hv) hE hE
  obtain ⟨s, -, i, hi, rfl⟩ := ZFSet.mem_prod.mp (B.sub hx)
  have he : ({i} : ZFSet) ∈ b3FinSubsetsIn V (aleph1In V) := by
    refine (mem_finSubsetsIn_iff aleph1In_mem).mpr
      ⟨fun j hj ↦ (ZFSet.mem_singleton.mp hj).symm ▸ hi, ?_⟩
    exact (Set.finite_singleton i).subset fun _ h ↦ ZFSet.mem_singleton.mp h
  obtain ⟨W, R, ht⟩ := hs.tests _ H.height_mem fun γ hγ hδγ ↦
    ⟨_, B.traceTests C (isCountableIn_singleton hv)
      (fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hx) he
      (fun _ _ h ↦ ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).2)
      hγ hδγ⟩
  obtain ⟨q, hq, hy, hm⟩ := (B.reads C).master ht (ZFSet.mem_inter.mpr ⟨hpk, hp⟩)
  refine ⟨q, hq, hy (ZFSet.mem_singleton.mpr rfl), fun D hd hsub hden ↦ ?_⟩
  obtain ⟨r, hr, hrk, hqr, -⟩ := hm D hd hsub hden
  exact ⟨r, hr, hrk, hqr⟩

section

variable {M : CTM.{u}} (C : BranchLadder M.carrier) {G : Set ZFSet.{u}}

/-- Preservation of the fixed Souslin tree at a successor step. -/
theorem souslin_extension (hG : IsGeneric C.poset G) :
    IsBinarySouslinTreeIn (M.extend C.poset hG).carrier C.T :=
  C.preserves.souslin C.tree C.souslin hG

/-- A countable set of recorded pairs in the generic union is already
present in one condition. -/
theorem capture (hG : IsGeneric C.poset G) (ha : a ∈ (M.extend C.poset hG).carrier)
    (hc : IsCountableIn (M.extend C.poset hG).carrier a)
    (hs : ∀ x ∈ a, ∃ p ∈ G, x ∈ p) : ∃ p ∈ G, a ⊆ p :=
  ENS.capture C.total hG ha hc hs

end

end BranchLadder

end TopologyByExample.Forcing.TreePromises
