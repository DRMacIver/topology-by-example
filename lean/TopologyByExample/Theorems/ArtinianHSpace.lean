/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IsolatedUnit
public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Sober
import Mathlib.Tactic.TypeStar

/-!
# Homotopy units in clopen subspaces

A generic or focal point of a clopen subspace can serve as a homotopy unit
on the ambient space. Extremal disconnectedness gives irreducible components
when the space is locally connected. In an Alexandrov space, separating a
minimal closed set from the complement of its least neighbourhood makes
that neighbourhood clopen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A generic point of a clopen set can be made a strict left unit
and a right unit up to pointed homotopy. -/
theorem admitsHSpace_of_clopen_genericPoint {P : Set X} (hp : IsClopen P) {e : X}
    (he : IsGenericPoint e P) : AdmitsHSpaceStructure X := by
  classical
  let m : X × X → X := (Prod.fst ⁻¹' P).piecewise Prod.snd Prod.fst
  have hm : Continuous m := continuous_snd.piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp (hp.preimage continuous_fst)]) continuous_fst
  have hl (x : X) : m (e, x) = x := by simp [m, he.mem]
  let r (x : X) := m (x, e)
  have hr : Continuous r := hm.comp (continuous_id.prodMk continuous_const)
  have hs (x : X) : r x ⤳ x := by
    by_cases hx : x ∈ P
    · simpa [r, m, hx] using he.specializes hx
    · simpa [r, m, hx] using (specializes_rfl : x ⤳ x)
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  refine ⟨⟨⟨m, hm⟩, e, hl e, ?_, ?_⟩⟩
  · convert HomotopyRel.refl (ContinuousMap.id X) {e} using 1
    exact ContinuousMap.ext hl
  · exact {
      toFun := S.piecewise Prod.snd (r ∘ Prod.snd)
      continuous_toFun :=
        (isClosed_singleton.preimage continuous_fst).continuous_piecewise_of_specializes
          continuous_snd (hr.comp continuous_snd) (fun p ↦ hs p.2)
      map_zero_left := fun x ↦ by simp [S, piecewise, r]
      map_one_left := fun x ↦ by simp [S, piecewise]
      prop' := by rintro t _ rfl; simp [piecewise, r, hl] }

/-- Components of a locally connected extremally disconnected space are irreducible. -/
theorem isIrreducible_connectedComponent_of_extremallyDisconnected [LocallyConnectedSpace X]
    [ExtremallyDisconnected X] (x : X) : IsIrreducible (connectedComponent x) := by
  refine ⟨⟨x, mem_connectedComponent⟩,
    (isPreirreducible_iff_subset_closure_inter_open _).mpr ?_⟩
  rintro U ho ⟨y, hy, hu⟩
  exact isPreconnected_connectedComponent.subset_isClopen
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (isOpen_connectedComponent.inter ho)⟩
    ⟨y, hy, subset_closure ⟨hy, hu⟩⟩

/-- Quasi-sobriety gives a generic point in each clopen component. -/
theorem admitsHSpace_of_quasiSober_extremallyDisconnected_locallyConnected [QuasiSober X]
    [ExtremallyDisconnected X] [LocallyConnectedSpace X] [Nonempty X] :
    AdmitsHSpaceStructure X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have hi := isIrreducible_connectedComponent_of_extremallyDisconnected x
  exact admitsHSpace_of_clopen_genericPoint isClopen_connectedComponent
    (hi.isGenericPoint_genericPoint isClosed_connectedComponent)

variable [AlexandrovDiscrete X]

private theorem admitsHSpace_of_separated {F : Set X} {e : X} (he : e ∈ F)
    (hs : SeparatedNhds F (nhdsKer ({e} : Set X))ᶜ) : AdmitsHSpaceStructure X := by
  obtain ⟨U, V, ho, hv, hu, hv', hd⟩ := hs
  have hsub : nhdsKer ({e} : Set X) ⊆ U :=
    nhdsKer_minimal (singleton_subset_iff.mpr (hu he)) ho
  have heq : (nhdsKer ({e} : Set X))ᶜ = V :=
    Subset.antisymm hv' fun _ hy hx ↦ disjoint_left.mp hd (hsub hx) hy
  have hc : IsClosed (nhdsKer ({e} : Set X)) := isOpen_compl_iff.mp (heq.symm ▸ hv)
  exact IsolatedUnit.of_clopen ⟨hc, isOpen_nhdsKer⟩ (subset_nhdsKer (mem_singleton e))
    fun _ h ↦ mem_nhdsKer_singleton.mp h

/-- A closed point of a pseudonormal Alexandrov space is focal in a clopen subspace. -/
theorem admitsHSpace_of_alexandrov_pseudonormal_closedPoint [PseudonormalSpace X]
    [HasClosedPoint X] : AdmitsHSpaceStructure X := by
  obtain ⟨e, he⟩ := HasClosedPoint.exists_isClosed (X := X)
  exact admitsHSpace_of_separated (mem_singleton e)
    (PseudonormalSpace.out (countable_singleton e) he isOpen_nhdsKer.isClosed_compl
      (disjoint_compl_right.mono_left subset_nhdsKer))

/-- Every point of a minimal nonempty closed set in a normal Alexandrov space
is focal in a clopen subspace. Compactness supplies such a set. -/
theorem admitsHSpace_of_alexandrov_normal_compact [NormalSpace X] [CompactSpace X]
    [Nonempty X] : AdmitsHSpaceStructure X := by
  obtain ⟨F, -, ⟨e, he⟩, hc, hmin⟩ :=
    isClosed_univ.exists_minimal_nonempty_closed_subset (univ_nonempty (α := X))
  refine admitsHSpace_of_separated he (normal_separation hc isOpen_nhdsKer.isClosed_compl
    (disjoint_compl_right.mono_left ?_))
  intro x hx
  have h := hmin (closure {x}) (closure_minimal (singleton_subset_iff.mpr hx) hc)
    ⟨x, subset_closure rfl⟩ isClosed_closure
  exact mem_nhdsKer_singleton.mpr (specializes_iff_mem_closure.mpr (h.symm ▸ he))

end TopologyByExample
