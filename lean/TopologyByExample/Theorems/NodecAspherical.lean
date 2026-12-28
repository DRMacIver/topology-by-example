/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecLayer
import TopologyByExample.Theorems.CommonHomology
import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
import TopologyByExample.Theorems.CWComplexExclusionsBase
import all TopologyByExample.Theorems.TinyBundle070
import all TopologyByExample.Theorems.SparseTwin029
import all TopologyByExample.Theorems.LocalOrderCover
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart03

/-!
# Asphericity of nodec spaces

Restrict a cube to its compact image and refine the path component.
A simply connected covering of that component is acyclic, by
Mayer–Vietoris on the lifts of a finite open cover. Thus the cube is
nullhomotopic relative to its boundary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.NodecSpace

open LocalOrderCover CWComplexes AsphericalUnion

variable {X : Type*} [TopologicalSpace X]

private theorem layer_aspherical [CompactSpace X] (h : NodecSpace X) (x : X) :
    AsphericalSpace (Layer x) := by
  let a := root x
  have hp := PathCover.quotientCover (x := a) (h.layer_semilocal x)
  have hπ := hp.isCoveringMap
  have hsc := PathCover.simplyConnected hπ
  have hf : (hyperconnectedPart X)ᶜ.Finite := by
    simpa only [compl_eq_univ_sdiff] using h.finite_outside_part isCompact_univ
  have hhigh (n : ℕ) : Subsingleton (SingularHomology ℤ (PathCover a) (n + 2)) := by
    refine higher_homology_common ((down x).continuous.comp hπ.continuous) hf
      (fun _ hz ↦ h.singleton_closed hz) ?_ n
    intro S hs hd k
    let T := down x ⁻¹' S
    have hv := h.part_layer_weak x hs hd
    have hi : PiOneInjective T := by
      intro s p q _
      exact Quotient.exact ((hv s 1 zero_lt_one).elim ⟦p⟧ ⟦q⟧)
    have : AsphericalSpace T := ⟨fun y j hj ↦ hv y j (by omega)⟩
    exact ModuleCat.isZero_iff_subsingleton.mp
      (singularHomology_isZero_preimage hi hπ ℤ k)
  have ha : AcyclicSpace (PathCover a) := by
    refine ⟨inferInstance, ?_⟩
    intro n hn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    cases k with
    | zero => exact (simplyConnected_trivialFirstHomology (X := PathCover a)).out
    | succ k => exact hhigh k
  have := hurewiczAcyclic _ ha hsc
  exact isCoveringMap_aspherical_of_aspherical hπ hp.toIsQuotientMap.surjective

/-- All higher homotopy groups of every nodec space vanish. -/
theorem aspherical (h : NodecSpace X) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have ht (p : GenLoop (Fin n) X x) : GenLoop.Homotopic p GenLoop.const := by
    let K := range p.val
    have : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_range p.val.continuous)
    have hk : NodecSpace K := h.of_isEmbedding .subtypeVal
    have hx : x ∈ K := ⟨0, p.property _ ⟨⟨0, by omega⟩, .inl rfl⟩⟩
    let a : K := ⟨x, hx⟩
    let f : C((Fin n → I), K) := ⟨_, p.val.continuous.codRestrict mem_range_self⟩
    have hf (s : Fin n → I) (hs : s ∈ Cube.boundary (Fin n)) : f s = a :=
      Subtype.ext (p.property s hs)
    have hj (s : Fin n → I) : Joined a (f s) := by
      have hh := (PathConnectedSpace.joined 0 s).map f.continuous
      rw [hf 0 ⟨⟨0, by omega⟩, .inl rfl⟩] at hh
      exact hh
    let q : GenLoop (Fin n) (Layer a) (root a) :=
      ⟨⟨fun s ↦ ⟨f s, hj s⟩, LocalOrderCover.continuous_iff.mpr f.continuous⟩,
        fun s hs ↦ down_injective a (hf s hs)⟩
    have hz := (hk.layer_aspherical a).out (root a) n hn
    have hu : GenLoop.Homotopic q GenLoop.const := Quotient.exact (hz.elim ⟦q⟧ ⟦GenLoop.const⟧)
    change q.val.HomotopicRel (ContinuousMap.const _ _) (Cube.boundary _) at hu
    exact hu.comp_continuousMap ((ContinuousMap.subtypeVal K).comp (down a))
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((ht p).trans (ht q).symm)⟩

end TopologyByExample.NodecSpace
