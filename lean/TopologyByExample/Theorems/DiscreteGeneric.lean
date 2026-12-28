/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sober
public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.DeltaSetSpace
public import TopologyByExample.Theorems.DiscreteCovers
import Mathlib.Topology.Baire.Lemmas

/-!
# Generic points from discrete covers and the Δ property

A completely Baire σ-discrete space has a relatively open part with
a generic point inside every nonempty closed set. In a completely
Baire Δ-space every irreducible closed set is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem discrete_layer [Nonempty X] [BaireSpace X] [SigmaDiscreteSpace X] :
    ∃ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ W ⊆ closure {x} := by
  obtain ⟨D, hc, hd⟩ := SigmaDiscreteSpace.out (X := X)
  have hcov : ⋃ n, closure (D n) = univ :=
    eq_univ_of_univ_subset (hc.ge.trans (iUnion_mono fun _ ↦ subset_closure))
  obtain ⟨n, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ isClosed_closure) hcov
  obtain ⟨x, hx, hxD⟩ := mem_closure_iff.mp (interior_subset hy) _ isOpen_interior hy
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n) x hxD
  refine ⟨x, U ∩ interior (closure (D n)), hu.inter isOpen_interior,
    ⟨(he.ge rfl).1, hx⟩, fun z hz ↦ mem_closure_iff.mpr fun V hv hzv ↦ ?_⟩
  obtain ⟨w, ⟨hw, hwv⟩, hwd⟩ :=
    mem_closure_iff.mp (interior_subset hz.2) _ (hu.inter hv) ⟨hz.1, hzv⟩
  exact ⟨w, hwv, he.le ⟨hw, hwd⟩⟩

/-- In each closed subspace a nonempty open part has a generic point. -/
theorem CompletelyBaire.open_generic [SigmaDiscreteSpace X] (h : CompletelyBaire X)
    (F : Set X) (hc : IsClosed F) (hn : F.Nonempty) :
    ∃ x ∈ F, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ F ∩ U ⊆ closure {x} := by
  have := h F hc
  have := hn.to_subtype
  have : SigmaDiscreteSpace F :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  obtain ⟨x, W, hw, hx, hs⟩ := discrete_layer (X := F)
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hw
  refine ⟨x.val, x.property, U, hu, hx, fun y hy ↦ ?_⟩
  have hy' : x ⤳ (⟨y, hy.1⟩ : F) := specializes_iff_mem_closure.mpr (hs hy.2)
  exact (hy'.map continuous_subtypeVal).mem_closure

/-- Nonempty relatively open subsets of an irreducible closed set are dense there. -/
theorem CompletelyBaire.quasiSober_of_sigmaDiscrete [SigmaDiscreteSpace X]
    (h : CompletelyBaire X) : QuasiSober X := by
  constructor
  intro F hi hc
  obtain ⟨x, hx, U, hu, hxu, hs⟩ := h.open_generic _ hc hi.nonempty
  refine ⟨x, isGenericPoint_def.mpr (subset_antisymm
    (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_)⟩
  intro y hy
  by_contra hn
  obtain ⟨z, hz, hzU, hzx⟩ := hi.2 _ _ hu isClosed_closure.isOpen_compl
    ⟨x, hx, hxu⟩ ⟨y, hy, hn⟩
  exact hzx (hs ⟨hz, hzU⟩)

/-- Tails of a sequence of distinct points cannot expand to opens
with empty intersection in an irreducible Baire subspace. -/
theorem CompletelyBaire.finite_irreducible_of_deltaSet (h : CompletelyBaire X)
    (hd : DeltaSetSpace X) {F : Set X} (hi : IsIrreducible F) (hc : IsClosed F) :
    F.Finite := by
  by_contra hn
  let e := Set.Infinite.natEmbedding F hn
  let H (n : ℕ) := (Subtype.val ∘ e) '' Ici n
  have hm : Antitone H := fun _ _ h ↦ image_mono (Ici_subset_Ici.mpr h)
  have he : ⋂ n, H n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, _, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨j, hj, he⟩ := mem_iInter.mp hx (i + 1)
    exact (Nat.ne_of_gt hj) ((Subtype.val_injective.comp e.injective) he)
  obtain ⟨V, hv, hv'⟩ := hd H hm he
  have := h F hc
  have : IrreducibleSpace F := Subtype.irreducibleSpace hi
  let W (n : ℕ) := (Subtype.val : F → X) ⁻¹' V n
  have ho (n) : IsOpen (W n) := (hv n).1.preimage continuous_subtypeVal
  have hW (n) : Dense (W n) := (ho n).dense ⟨e n, (hv n).2 ⟨n, self_mem_Ici, rfl⟩⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hW).nonempty
  exact notMem_empty x.val (hv' ▸ (show x.val ∈ ⋂ n, V n from
    mem_iInter.mpr fun n ↦ mem_iInter.mp hx n))

/-- A completely Baire Δ-space is quasi-sober. -/
theorem CompletelyBaire.quasiSober_of_deltaSet (h : CompletelyBaire X)
    (hd : DeltaSetSpace X) : QuasiSober X := by
  classical
  constructor
  intro F hi hc
  have hf := h.finite_irreducible_of_deltaSet hd hi hc
  let C := (fun x : X ↦ closure {x}) '' F
  have hC := hf.image fun x : X ↦ closure {x}
  have hcl : ∀ U ∈ C, IsClosed U := by
    rintro _ ⟨_, _, rfl⟩
    exact isClosed_closure
  have hcov : F ⊆ ⋃₀ C :=
    fun x hx ↦ mem_sUnion.mpr ⟨closure {x}, mem_image_of_mem _ hx, subset_closure rfl⟩
  obtain ⟨U, hu, hs⟩ := isIrreducible_iff_sUnion_isClosed.mp hi hC.toFinset
    (by simpa only [Finite.mem_toFinset] using hcl)
    (by simpa only [Finite.coe_toFinset] using hcov)
  obtain ⟨x, hx, rfl⟩ := hC.mem_toFinset.mp hu
  exact ⟨x, isGenericPoint_def.mpr
    (subset_antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) hs)⟩

end TopologyByExample
