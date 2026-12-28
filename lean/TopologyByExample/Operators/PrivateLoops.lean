/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.PairLoops
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PrivatePaths

/-!
# Based loops and quasicomponents in a private extension

The deformation onto the original copy fixes all original points,
and adjoining all leaves above a connected set keeps it connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private theorem project_loop {x : X} (p : Path (base x) (base x)) :
    p.Homotopic ((p.map continuous_proj).map embedding.continuous) := by
  classical
  let S : Set (I × I) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  let q := (p.map continuous_proj).map embedding.continuous
  refine ⟨{
    toFun := S.piecewise (q ∘ Prod.snd) (p ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (q.continuous.comp continuous_snd) (p.continuous.comp continuous_snd)
      (fun z ↦ specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h)
    map_zero_left := fun t ↦ by simp [S, Set.piecewise]
    map_one_left := fun t ↦ by simp [S, Set.piecewise, q]
    prop' := fun s t ht ↦ ?_ }⟩
  change S.piecewise (q ∘ Prod.snd) (p ∘ Prod.snd) (s, t) = p t
  unfold Set.piecewise
  split
  · rcases ht with rfl | rfl
    · exact q.source.trans p.source.symm
    exact q.target.trans p.target.symm
  rfl

/-- A private extension preserves and reflects semilocal simple connectedness. -/
theorem semiSimple_iff :
    LocalHomotopy.SemiSimple (PrivateExtension X) ↔ LocalHomotopy.SemiSimple X := by
  refine ⟨fun h ↦ h.of_retract ⟨base, embedding.continuous⟩ ⟨proj, continuous_proj⟩
    (fun _ ↦ rfl), ?_⟩
  rintro h (x | ⟨x, i⟩)
  · obtain ⟨V, hv, hc⟩ := h x
    refine ⟨expand V, continuous_proj.continuousAt
      (show V ∈ 𝓝 (proj (base x)) from hv), fun p hp ↦ ?_⟩
    exact (project_loop p).trans ((hc (p.map continuous_proj) hp).map
      (⟨base, embedding.continuous⟩ : C(X, PrivateExtension X)))
  refine ⟨{leaf x i}, (open_leaf x i).mem_nhds rfl, fun p hp ↦ ?_⟩
  have he : p = Path.refl (leaf x i) := Path.ext (funext hp)
  exact he ▸ Path.Homotopic.refl _

/-- Clopen sets separate components exactly when they do on the original copy. -/
theorem connectedQuasicomponents_iff :
    ConnectedQuasicomponents (PrivateExtension X) ↔ ConnectedQuasicomponents X := by
  constructor
  · intro _
    constructor
    intro x y hy
    have hn : base y ∉ connectedComponent (base x) := fun h ↦ hy
      (continuous_proj.image_connectedComponent_subset (base x) (mem_image_of_mem _ h))
    obtain ⟨s, hs, hx, hys⟩ := ConnectedQuasicomponents.out hn
    exact ⟨_, hs.preimage embedding.continuous, hx, hys⟩
  intro _
  constructor
  intro x y hy
  have hn : proj y ∉ connectedComponent (proj x) := by
    intro h
    have hx : x ∈ expand (connectedComponent (proj x)) := mem_connectedComponent
    exact hy ((pre_expand isPreconnected_connectedComponent).subset_connectedComponent hx h)
  obtain ⟨s, hs, hx, hys⟩ := ConnectedQuasicomponents.out hn
  exact ⟨_, hs.preimage continuous_proj, hx, hys⟩

end TopologyByExample.PrivateExtension
