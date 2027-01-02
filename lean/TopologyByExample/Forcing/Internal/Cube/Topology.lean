/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.Internal.Cube.Sequence
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# The topology of the Cantor cube inside a transitive model

Basic neighbourhoods specify the values on finitely many coordinates. The topology
consists of all internal sets that contain such a neighbourhood of every point. This
realizes the coordinatewise convergence test as convergence in the internal topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel
open Internal (onTail_finite)

variable {M : Set ZFSet.{u}} [TransitiveZF M] {I U F x y a : ZFSet.{u}}

/-- Points having the same bits on `F`. -/
def Agrees (F x y : ZFSet.{u}) : Prop := ∀ i ∈ F, i ∈ x ↔ i ∈ y

/-- The neighbourhood of `x` determined by its restriction to `F`. -/
def cylinder (M : Set ZFSet.{u}) [TransitiveZF M] (I F x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y ↦ Agrees F y x) (powersetIn M I)

theorem mem_cylinder :
    y ∈ cylinder M I F x ↔ y ∈ powersetIn M I ∧ Agrees F y x := ZFSet.mem_sep

theorem self_mem_cylinder (F : ZFSet.{u}) (hx : x ∈ powersetIn M I) :
    x ∈ cylinder M I F x :=
  mem_cylinder.mpr ⟨hx, fun _ _ ↦ Iff.rfl⟩

/-- The product topology, with all open sets computed in the model. -/
def opens (M : Set ZFSet.{u}) [TransitiveZF M] (I : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun U ↦ ∀ x ∈ U, ∃ F ∈ finSubsetsIn M I,
    ∀ y ∈ powersetIn M I, Agrees F y x → y ∈ U)
    (powersetIn M (powersetIn M I))

theorem mem_opens (hI : I ∈ M) :
    U ∈ opens M I ↔ (U ∈ M ∧ U ⊆ powersetIn M I) ∧
      ∀ x ∈ U, ∃ F ∈ finSubsetsIn M I, ∀ y ∈ powersetIn M I, Agrees F y x → y ∈ U := by
  rw [opens, ZFSet.mem_sep, mem_powersetIn (powersetIn_mem hI)]

theorem opens_mem (hI : I ∈ M) : opens M I ∈ M := by
  unfold opens Agrees
  in_model

theorem cylinder_open (hI : I ∈ M) (hF : F ∈ finSubsetsIn M I) (hx : x ∈ powersetIn M I) :
    cylinder M I F x ∈ opens M I := by
  refine (mem_opens hI).mpr ⟨⟨?_, ZFSet.sep_subset⟩, fun y hy ↦
    ⟨F, hF, fun z hz he ↦ mem_cylinder.mpr ⟨hz, fun i hi ↦
      (he i hi).trans ((mem_cylinder.mp hy).2 i hi)⟩⟩⟩
  unfold cylinder Agrees
  in_model

/-- The cylinder description gives a topology in the model. -/
theorem isTopology (hI : I ∈ M) : Internal.IsTopology M (powersetIn M I) (opens M I) := by
  refine ⟨fun _ hU ↦ ((mem_opens hI).mp hU).1.2, ?_, ?_, ?_⟩
  · exact (mem_opens hI).mpr ⟨⟨powersetIn_mem hI, fun _ h ↦ h⟩,
      fun _ _ ↦ ⟨∅, empty_mem_finSubsetsIn hI, fun _ h _ ↦ h⟩⟩
  · intro U hU V hV
    obtain ⟨⟨hUM, hUs⟩, hU⟩ := (mem_opens hI).mp hU
    obtain ⟨⟨hVM, -⟩, hV⟩ := (mem_opens hI).mp hV
    refine (mem_opens hI).mpr ⟨⟨inter_mem hUM hVM, fun _ h ↦ hUs (ZFSet.mem_inter.mp h).1⟩,
      fun x hx ↦ ?_⟩
    obtain ⟨F, hF, heF⟩ := hU x (ZFSet.mem_inter.mp hx).1
    obtain ⟨G, hG, heG⟩ := hV x (ZFSet.mem_inter.mp hx).2
    exact ⟨F ∪ G, union_mem_finSubsetsIn hI hF hG, fun y hy he ↦ ZFSet.mem_inter.mpr
      ⟨heF y hy fun i hi ↦ he i (ZFSet.mem_union.mpr (.inl hi)),
       heG y hy fun i hi ↦ he i (ZFSet.mem_union.mpr (.inr hi))⟩⟩
  · intro 𝒰 h𝒰
    obtain ⟨h𝒰M, hs⟩ := (mem_powersetIn (opens_mem hI)).mp h𝒰
    refine (mem_opens hI).mpr ⟨⟨sUnion_mem h𝒰M, ?_⟩, fun x hx ↦ ?_⟩
    · intro x hx
      obtain ⟨U, hU, hx⟩ := ZFSet.mem_sUnion.mp hx
      exact ((mem_opens hI).mp (hs hU)).1.2 hx
    · obtain ⟨U, hU, hx⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨F, hF, he⟩ := ((mem_opens hI).mp (hs hU)).2 x hx
      exact ⟨F, hF, fun y hy h ↦ ZFSet.mem_sUnion.mpr ⟨U, hU, he y hy h⟩⟩

/-- The binary cube as a space of the model. -/
def cube (hI : I ∈ M) : Internal.Space M where
  carrier := powersetIn M I
  opens := opens M I
  carrier_mem := powersetIn_mem hI
  opens_mem := opens_mem hI
  topology := isTopology hI

/-- A single coordinate separates any two distinct points. -/
theorem hausdorff (hI : I ∈ M) : Internal.Hausdorff (powersetIn M I) (opens M I) := by
  intro x hx y hy hne
  have hi : ∃ i ∈ I, ¬ (i ∈ x ↔ i ∈ y) := by
    by_contra! hn
    exact hne (ZFSet.ext fun i ↦
      ⟨fun h ↦ (hn i (((mem_powersetIn hI).mp hx).2 h)).mp h,
       fun h ↦ (hn i (((mem_powersetIn hI).mp hy).2 h)).mpr h⟩)
  obtain ⟨i, hi, hn⟩ := hi
  have hF := singleton_mem_finSubsetsIn hI hi
  refine ⟨_, cylinder_open hI hF hx, self_mem_cylinder _ hx,
    _, cylinder_open hI hF hy, self_mem_cylinder _ hy, fun z hz hz' ↦ hn ?_⟩
  have hii : i ∈ ({i} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  exact ((mem_cylinder.mp hz).2 i hii).symm.trans ((mem_cylinder.mp hz').2 i hii)

/-- Convergence in the product topology is exactly coordinatewise convergence. -/
theorem convergesAlong_iff (hI : I ∈ M) (hx : x ∈ funsIn M ZFSet.omega (powersetIn M I))
    (ha : a ⊆ ZFSet.omega) (hy : y ∈ powersetIn M I) :
    Internal.ConvergesAlong (opens M I) x a y ↔ Converges I x a y := by
  constructor
  · intro h i hi
    obtain ⟨k, hk, he⟩ := h _ (cylinder_open hI (singleton_mem_finSubsetsIn hI hi) hy)
      (self_mem_cylinder _ hy)
    exact ⟨k, hk, fun n hn hkn ↦ (mem_cylinder.mp (he n hn hkn)).2 i
      (ZFSet.mem_singleton.mpr rfl)⟩
  · intro h U hU hyU
    obtain ⟨F, hF, he⟩ := ((mem_opens hI).mp hU).2 y hyU
    have hxf := ((mem_funsIn omega_mem (powersetIn_mem hI)).mp hx).2
    obtain ⟨k, hk, he'⟩ := onTail_finite (P := fun i n ↦ i ∈ apply x n ↔ i ∈ y)
      ha (finite_of_mem_finSubsetsIn hI hF) fun i hi ↦ h i (subset_of_mem_finSubsetsIn hI hF hi)
    exact ⟨k, hk, fun n hn hkn ↦ he _ (apply_mem_codomain hxf (ha hn)) (he' n hn hkn)⟩

/-- The topological and coordinatewise formulations of sequential compactness coincide. -/
theorem seqCompact_cube_iff (hI : I ∈ M) :
    Internal.SeqCompact M (powersetIn M I) (opens M I) ↔ SeqCompact M I := by
  constructor
  · intro h x hx
    obtain ⟨a, ha, hai, y, hy, hc⟩ := h x hx
    exact ⟨a, ha, hai, y, hy, (convergesAlong_iff hI hx hai.1 hy).mp hc⟩
  · intro h x hx
    obtain ⟨a, ha, hai, y, hy, hc⟩ := h x hx
    exact ⟨a, ha, hai, y, hy, (convergesAlong_iff hI hx hai.1 hy).mpr hc⟩

end TopologyByExample.Forcing.InternalCube
