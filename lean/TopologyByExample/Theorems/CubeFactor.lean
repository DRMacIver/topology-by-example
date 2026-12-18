/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteComponents
public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.TinyBundle020

/-!
# Detecting asphericity by light factorizations of cubes

The boundary of a cube of dimension at least two is connected. If a based
cube factors through a contractible space with a light second map, the first
map is constant on the boundary and contracts as a based cube. Its contraction
projects to one in the original target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.MonotoneLight

variable {n : ℕ} {X : Type*} [TopologicalSpace X]

private theorem join_face {u v : Fin n → I} (i : Fin n) (b : I) (hb : b = 0 ∨ b = 1)
    (hu : u i = b) (hv : v i = b) : JoinedIn (Cube.boundary (Fin n)) u v := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  obtain ⟨p⟩ := PathConnectedSpace.joined u v
  refine ⟨⟨⟨fun t ↦ update (p t) i b, p.continuous.update i continuous_const⟩, ?_, ?_⟩,
    fun t ↦ ⟨i, ?_⟩⟩
  · change update (p 0) i b = u
    rw [p.source, ← hu, update_eq_self]
  · change update (p 1) i b = v
    rw [p.target, ← hv, update_eq_self]
  · change update (p t) i b i = 0 ∨ update (p t) i b i = 1
    simpa using hb

/-- A point of the boundary can be joined to the origin in at most two faces. -/
theorem boundary_connected (hn : 2 ≤ n) : IsConnected (Cube.boundary (Fin n)) := by
  suffices IsPathConnected (Cube.boundary (Fin n)) from this.isConnected
  refine ⟨fun _ ↦ 0, ⟨⟨0, by omega⟩, Or.inl rfl⟩, ?_⟩
  rintro u ⟨i, hi | hi⟩
  · exact join_face i 0 (Or.inl rfl) rfl hi
  have : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.mpr hn
  obtain ⟨j, hj⟩ := exists_ne i
  let v := update u j 0
  exact (join_face (v := v) j 0 (Or.inl rfl) rfl (update_self ..)).trans
    (join_face i 1 (Or.inr rfl) ((update_of_ne hj.symm ..).trans hi) hi)

/-- Straight-line contraction of a finite cube. -/
theorem contractible_cube (n : ℕ) : ContractibleSpace (Fin n → I) := by
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨0, ⟨⟨⟨fun p i ↦ unitInterval.symm p.1 * p.2 i, ?_⟩, ?_, ?_⟩⟩⟩
  · fun_prop
  · intro u
    ext i
    simp
  · intro u
    ext i
    simp

/-- A factorization through a contractible space with totally disconnected
fibres for the second map contracts a based cube relative to its boundary. -/
theorem contract_based {Y : Type*} [TopologicalSpace Y] [ContractibleSpace Y]
    (hn : 2 ≤ n) {x : X} (f : GenLoop (Fin n) X x)
    (p : C((Fin n → I), Y)) (q : C(Y, X))
    (hl : ∀ x, IsTotallyDisconnected (q ⁻¹' {x})) (he : q.comp p = f.val) :
    GenLoop.Homotopic f GenLoop.const := by
  obtain ⟨⟨a, ha⟩, hc⟩ := boundary_connected hn
  have hs : p '' Cube.boundary (Fin n) ⊆ q ⁻¹' {x} := by
    rintro _ ⟨b, hb, rfl⟩
    exact (DFunLike.congr_fun he b).trans (f.property b hb)
  have hu := hl x _ hs (hc.image p p.continuous.continuousOn)
  let g : GenLoop (Fin n) Y (p a) := ⟨p, fun b hb ↦
    hu (mem_image_of_mem p hb) (mem_image_of_mem p ha)⟩
  have ht := CWComplexes.contractible_aspherical (X := Y) |>.out (p a) n hn
  have hh : GenLoop.Homotopic g GenLoop.const := Quotient.exact (ht.elim ⟦g⟧ ⟦GenLoop.const⟧)
  have hx : q (p a) = x := hs (mem_image_of_mem p ha)
  change p.HomotopicRel (ContinuousMap.const _ (p a)) (Cube.boundary _) at hh
  have hq := hh.comp_continuousMap q
  rw [he, ContinuousMap.comp_const, hx] at hq
  exact hq

end TopologyByExample.MonotoneLight
