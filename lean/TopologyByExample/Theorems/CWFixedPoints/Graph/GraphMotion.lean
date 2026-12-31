/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.GraphPaste
public import Mathlib.Topology.Homotopy.Basic

/-!
# A deformation with prescribed edge maps

Interpolate on each edge from the identity to an interval map constant
near its endpoints. This is stationary at every terminal fixed point and
makes the final graph map constant near every vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.EdgeSpace

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] (G : EdgeSpace Y)

theorem motion (d : G.E → C(ℝ, ℝ)) (hd : ∀ e, MapsTo (d e) I I)
    (h₀ : ∀ e, ∀ᶠ t in 𝓝 0, d e t = 0) (h₁ : ∀ e, ∀ᶠ t in 𝓝 1, d e t = 1) :
    ∃ f : C(Y, Y), (ContinuousMap.id Y).HomotopicRel f {y | f y = y} ∧
      (∀ v, ∀ᶠ y in 𝓝 (G.vertex v), f y = G.vertex v) ∧
      ∀ e t, t ∈ I → f (G.edge e t) = G.edge e (d e t) := by
  let a (e : G.E) : C(I × ℝ, ℝ) :=
    ⟨fun p ↦ p.2 + (p.1 : ℝ) * (d e p.2 - p.2), by fun_prop⟩
  have ha (e : G.E) (u : I) (t : ℝ) (ht : d e t = t) : a e (u, t) = t := by
    simp [a, ht]
  obtain ⟨F, hv, he⟩ := G.paste a (fun e u ↦ ha e u _ (h₀ e).self_of_nhds)
    (fun e u ↦ ha e u _ (h₁ e).self_of_nhds)
  let f : C(Y, Y) := ⟨fun y ↦ F (1, y), F.continuous.comp (continuous_const.prodMk continuous_id)⟩
  have hf (e : G.E) (t : ℝ) (ht : t ∈ I) : f (G.edge e t) = G.edge e (d e t) := by
    change F _ = _
    rw [he _ _ _ ht]
    simp [a]
  refine ⟨f, ⟨⟨⟨F, ?_, fun _ ↦ rfl⟩, ?_⟩⟩, ?_, hf⟩
  · intro y
    rcases G.cover y with ⟨v, rfl⟩ | ⟨e, t, ht, rfl⟩
    · exact hv _ _
    change F (0, G.edge e t) = G.edge e t
    rw [he _ _ _ (Ioo_subset_Icc_self ht)]
    simp [a]
  · intro u y hy
    change f y = y at hy
    rcases G.cover y with ⟨v, rfl⟩ | ⟨e, t, ht, rfl⟩
    · exact hv _ _
    have ht' : t ∈ I := Ioo_subset_Icc_self ht
    rw [hf _ _ ht', G.fixed_iff (hd _ ht') ht] at hy
    change F (u, G.edge e t) = G.edge e t
    rw [he _ _ _ ht', ha _ _ _ hy]
  intro v
  refine G.eventually (fun w hw ↦ (hv 1 w).trans hw) ?_
  intro e t ht
  rcases G.endpoints t.property (show G.edge e t ∈ range G.vertex from ⟨v, ht.symm⟩)
    with h | h
  · rw [h] at ht ⊢
    filter_upwards [h₀ e] with s hs hs'
    rw [hf _ _ hs', hs, ht]
  rw [h] at ht ⊢
  filter_upwards [h₁ e] with s hs hs'
  rw [hf _ _ hs', hs, ht]

end TopologyByExample.FixedPointIndex.EdgeSpace
