/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Topology
public import TopologyByExample.Forcing.Internal.Bridge.Sequences
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Order

/-!
# Interpreting the internal binary cube in the full universe

A Boolean function is coded by the subset of coordinates where its value is true.
Under this coding the entire internal topology is the product topology. This identifies
the internal sequential compactness test with the usual one independently of either
splitting-number argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Set Filter Topology

variable {ι : Type} {I : ZFSet.{0}} (c : UniverseCode ι I)

private theorem bits_eq_iff (a b : Bool) : (a = true ↔ b = true) ↔ a = b := by
  cases a <;> cases b <;> decide

/-- Code a Boolean function by its positive set. -/
def cubeCode : UniverseCode (ι → Bool) (powersetIn univ I) where
  enc x := c.subsetCode {i | x i = true}
  inj := by
    intro x y he
    have hs : {i | x i = true} = {i | y i = true} := c.pow.inj he
    funext i
    exact (bits_eq_iff (x i) (y i)).mp (Set.ext_iff.mp hs i)
  mem_iff z := by
    classical
    rw [c.pow.mem_iff]
    refine ⟨?_, fun ⟨x, h⟩ ↦ ⟨{i | x i = true}, h⟩⟩
    rintro ⟨A, rfl⟩
    exact ⟨fun i ↦ decide (i ∈ A), congrArg c.subsetCode (Set.ext fun _ ↦ decide_eq_true_iff)⟩

theorem agrees_code (F : Set ι) (x y : ι → Bool) :
    Agrees (c.subsetCode F) ((cubeCode c).enc x) ((cubeCode c).enc y) ↔
      ∀ i ∈ F, x i = y i := by
  rw [Agrees, c.all_subset_iff]
  refine forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_
  change (c.enc i ∈ c.subsetCode {j | x j = true} ↔
    c.enc i ∈ c.subsetCode {j | y j = true}) ↔ _
  rw [c.enc_mem, c.enc_mem]
  exact bits_eq_iff _ _

/-- Product-open sets have finite-coordinate neighbourhoods at every point. -/
theorem isOpen_iff_finite {T : Set (ι → Bool)} :
    IsOpen T ↔ ∀ x ∈ T, ∃ F : Set ι, F.Finite ∧ ∀ y : ι → Bool,
      (∀ i ∈ F, y i = x i) → y ∈ T := by
  rw [isOpen_iff_mem_nhds]
  constructor
  · intro h x hx
    have hn := h x hx
    rw [nhds_pi, Filter.mem_pi'] at hn
    obtain ⟨F, t, ht, hs⟩ := hn
    exact ⟨F, F.finite_toSet, fun y he ↦ hs fun i hi ↦ he i hi ▸ mem_of_mem_nhds (ht i)⟩
  · intro h x hx
    obtain ⟨F, hF, hs⟩ := h x hx
    exact mem_of_superset (set_pi_mem_nhds (s := fun i ↦ {x i}) hF
      (fun _ _ ↦ (isOpen_discrete _).mem_nhds rfl)) fun y hy ↦ hs y hy

/-- The internal open sets decode to precisely the product-open sets. -/
theorem open_code_iff (T : Set (ι → Bool)) :
    (cubeCode c).subsetCode T ∈ opens univ I ↔ IsOpen T := by
  have hI : I ∈ (Set.univ : Set ZFSet.{0}) := Set.mem_univ _
  rw [mem_opens hI, and_iff_right
    (And.intro (Set.mem_univ _) ((cubeCode c).subsetCode_subset T)),
    (cubeCode c).all_subset_iff, isOpen_iff_finite]
  constructor
  · intro h x hx
    obtain ⟨F, hF, he⟩ := h x hx
    obtain ⟨_, hFs, hfin⟩ := (mem_finSubsetsIn hI).mp hF
    obtain ⟨K, rfl⟩ := (c.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hFs)
    refine ⟨K, c.isFinite_iff.mp hfin, fun y hy ↦ (cubeCode c).enc_mem.mp ?_⟩
    exact he _ ((cubeCode c).mem y) ((agrees_code c K y x).mpr hy)
  · intro h x hx
    obtain ⟨K, hK, he⟩ := h x hx
    refine ⟨c.subsetCode K, (mem_finSubsetsIn hI).mpr
      ⟨Set.mem_univ _, c.subsetCode_subset K, c.isFinite_iff.mpr hK⟩, fun z hz ha ↦ ?_⟩
    obtain ⟨y, rfl⟩ := ((cubeCode c).mem_iff _).mp hz
    exact (cubeCode c).enc_mem.mpr (he y ((agrees_code c K y x).mp ha))

/-- The entire reconstructed topology agrees with the code of the product topology. -/
theorem opens_univ : opens univ I = (cubeCode c).opens := by
  apply ZFSet.ext
  intro U
  by_cases hs : U ⊆ powersetIn univ I
  · obtain ⟨T, rfl⟩ := ((cubeCode c).pow.mem_iff _).mp (mem_powersetIn_univ.mpr hs)
    rw [UniverseCode.pow_enc, open_code_iff, UniverseCode.mem_opens]
  · exact iff_of_false (fun h ↦ hs ((isTopology (Set.mem_univ I)).subset h))
      (fun h ↦ hs ((cubeCode c).isTopology.subset h))

include c in
/-- Faithfulness of the topological sequential compactness test for every index type. -/
theorem seqCompact_univ :
    Internal.SeqCompact univ (powersetIn univ I) (opens univ I) ↔
      SeqCompactSpace (ι → Bool) := by
  rw [opens_univ c]
  exact (cubeCode c).seqCompact_iff

end TopologyByExample.Forcing.InternalCube
