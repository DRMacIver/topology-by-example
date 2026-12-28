/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDiscreteQuasiSober
public import Mathlib.Topology.NoetherianSpace

/-!
# Sobrification of Noetherian spaces

The open sets of a space and its sobrification correspond. Every irreducible
closed family in the sobrification has a generic point, obtained by closing
the union of the family. For Noetherian spaces this gives complete Baireness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The space of irreducible closed subsets, with the topology of meeting open sets. -/
structure Sobrification (X : Type*) [TopologicalSpace X] where
  /-- The irreducible closed set represented by this point. -/
  block : IrreducibleCloseds X

namespace Sobrification

variable {X : Type*} [TopologicalSpace X]

/-- All irreducible closed sets meeting a fixed set. -/
def meeting (U : Set X) : Set (Sobrification X) :=
  {K | ((K.block : Set X) ∩ U).Nonempty}

instance : TopologicalSpace (Sobrification X) where
  IsOpen V := ∃ U : Set X, IsOpen U ∧ meeting U = V
  isOpen_univ := by
    refine ⟨univ, isOpen_univ, eq_univ_of_forall fun K ↦ ?_⟩
    obtain ⟨x, hx⟩ := K.block.isIrreducible.nonempty
    exact ⟨x, hx, mem_univ _⟩
  isOpen_inter := by
    rintro _ _ ⟨U, hu, rfl⟩ ⟨V, hv, rfl⟩
    refine ⟨U ∩ V, hu.inter hv, Set.ext fun K ↦ ⟨?_, ?_⟩⟩
    · rintro ⟨x, hx, hxu, hxv⟩
      exact ⟨⟨x, hx, hxu⟩, ⟨x, hx, hxv⟩⟩
    · exact fun h ↦ K.block.isIrreducible.2 U V hu hv h.1 h.2
  isOpen_sUnion := by
    intro S hS
    choose U ho he using fun V : S ↦ hS _ V.property
    refine ⟨⋃ V, U V, isOpen_iUnion ho, Set.ext fun K ↦ ⟨?_, ?_⟩⟩
    · rintro ⟨x, hx, hm⟩
      obtain ⟨V, hv⟩ := mem_iUnion.mp hm
      exact mem_sUnion_of_mem (he V ▸ (show K ∈ meeting (U V) from ⟨x, hx, hv⟩)) V.property
    · rintro ⟨V, hv, hK⟩
      have hh : meeting (U ⟨V, hv⟩) = V := he _
      rw [← hh] at hK
      obtain ⟨x, hx, hm⟩ := hK
      exact ⟨x, hx, mem_iUnion.mpr ⟨_, hm⟩⟩

theorem isOpen_meeting {U : Set X} (hu : IsOpen U) : IsOpen (meeting U) :=
  ⟨U, hu, rfl⟩

/-- The natural map sends a point to its closure. -/
def point (x : X) : Sobrification X :=
  ⟨⟨closure {x}, isIrreducible_singleton.closure, isClosed_closure⟩⟩

theorem preimage_meeting {U : Set X} (hu : IsOpen U) : point ⁻¹' meeting U = U :=
  Set.ext fun _ ↦ (isGenericPoint_closure.mem_open_set_iff hu).symm

theorem isInducing_point : IsInducing (point (X := X)) := by
  refine ⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩
  change IsOpen U ↔ @IsOpen _ (induced point inferInstance) U
  rw [isOpen_induced_iff]
  refine ⟨fun hu ↦ ⟨meeting U, isOpen_meeting hu, preimage_meeting hu⟩, ?_⟩
  rintro ⟨_, ⟨V, hv, rfl⟩, rfl⟩
  rwa [preimage_meeting hv]

theorem isEmbedding_point [T0Space X] : IsEmbedding (point (X := X)) := by
  refine ⟨isInducing_point, fun x y h ↦ ?_⟩
  have he : closure {y} = closure {x} :=
    congrArg (fun K : Sobrification X ↦ (K.block : Set X)) h.symm
  exact isGenericPoint_closure.eq he

theorem noetherian [NoetherianSpace X] : NoetherianSpace (Sobrification X) := by
  let r : Opens (Sobrification X) → Opens X := fun U ↦
    ⟨point ⁻¹' U, U.isOpen.preimage isInducing_point.continuous⟩
  have reflect {U V : Opens (Sobrification X)} (h : r U ≤ r V) : U ≤ V := by
    change point ⁻¹' (U : Set (Sobrification X)) ⊆
      point ⁻¹' (V : Set (Sobrification X)) at h
    change (U : Set (Sobrification X)) ⊆ (V : Set (Sobrification X))
    obtain ⟨A, ha, he⟩ := U.isOpen
    obtain ⟨B, hb, hf⟩ := V.isOpen
    rw [← he, ← hf] at h ⊢
    rw [preimage_meeting ha, preimage_meeting hb] at h
    rintro K ⟨x, hx, hm⟩
    exact ⟨x, hx, h hm⟩
  refine Subrelation.wf ?_ (InvImage.wf r wellFounded_gt)
  intro A B h
  change r B < r A
  exact lt_of_le_not_ge (preimage_mono h.le) (fun he ↦ h.not_ge (reflect he))

/-- An irreducible family has irreducible union. -/
private theorem irreducible_union {F : Set (Sobrification X)} (h : IsIrreducible F) :
    IsIrreducible {x | ∃ K ∈ F, x ∈ K.block} := by
  constructor
  · obtain ⟨K, hk⟩ := h.nonempty
    obtain ⟨x, hx⟩ := K.block.isIrreducible.nonempty
    exact ⟨x, K, hk, hx⟩
  rintro U V hu hv ⟨x, ⟨K, hk, hx⟩, hxu⟩ ⟨y, ⟨L, hl, hy⟩, hyv⟩
  obtain ⟨M, hm, hmu, hmv⟩ := h.2 _ _ (isOpen_meeting hu) (isOpen_meeting hv)
    ⟨K, hk, x, hx, hxu⟩ ⟨L, hl, y, hy, hyv⟩
  obtain ⟨z, hz, hw⟩ := M.block.isIrreducible.2 U V hu hv hmu hmv
  exact ⟨z, ⟨M, hm, hz⟩, hw⟩

/-- The closure of the union of an irreducible closed family is its generic point. -/
instance : QuasiSober (Sobrification X) where
  sober := by
    intro F hi hc
    let Q : Sobrification X :=
      ⟨⟨_, (irreducible_union hi).closure, isClosed_closure⟩⟩
    have meet {U : Set (Sobrification X)} (hu : IsOpen U) :
        Q ∈ U ↔ (F ∩ U).Nonempty := by
      obtain ⟨V, hv, rfl⟩ := hu
      change (closure {x | ∃ K ∈ F, x ∈ K.block} ∩ V).Nonempty ↔ _
      rw [closure_inter_open_nonempty_iff hv]
      constructor
      · rintro ⟨x, ⟨K, hk, h⟩, hx⟩
        exact ⟨K, hk, x, h, hx⟩
      · rintro ⟨K, hk, x, h, hx⟩
        exact ⟨x, ⟨K, hk, h⟩, hx⟩
    have hq : Q ∈ F := by
      by_contra hn
      obtain ⟨_, hf, hs⟩ := (meet hc.isOpen_compl).mp hn
      exact hs hf
    refine ⟨Q, (isGenericPoint_iff_forall_closed hc hq).mpr ?_⟩
    intro Z hz hZ K hk
    exact by_contra fun hn ↦ (meet hz.isOpen_compl).mpr ⟨K, hk, hn⟩ hZ

end Sobrification

/-- In a Noetherian quasi-sober space, every point is specialized by a generic
point common to all dense open sets. The same holds in every closed subspace. -/
theorem completelyBaire_of_noetherian_quasiSober {X : Type*} [TopologicalSpace X]
    [NoetherianSpace X] [QuasiSober X] : CompletelyBaire X := by
  have : NoInfiniteDiscreteSubspace X := NoInfiniteDiscreteSubspace.of_noetherian
  exact NoInfiniteDiscreteSubspace.completelyBaire

end TopologyByExample
