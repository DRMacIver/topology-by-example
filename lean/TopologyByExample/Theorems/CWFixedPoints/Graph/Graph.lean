/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Interval
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Finite topological graphs

Edges may be loops and different edges can have the same endpoints.
The closed intervals together with the finite set of vertices detect
continuity and neighbourhoods. Edge parametrizations are extended to
the real line for convenience.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- A description of a space by finitely many edges and vertices. -/
structure EdgeSpace (Y : Type) [TopologicalSpace Y] where
  /-- Vertex labels. -/
  V : Type
  /-- Edge labels. -/
  E : Type
  /-- A finite vertex set. -/
  [vertices : Fintype V]
  /-- A finite edge set. -/
  [edges : Fintype E]
  /-- Points representing the vertices. -/
  vertex : V → Y
  /-- Distinct vertex labels represent distinct points. -/
  inj : Function.Injective vertex
  /-- Paths parametrizing the edges. -/
  edge : E → C(ℝ, Y)
  /-- Left endpoints are vertices. -/
  left : ∀ e, edge e 0 ∈ range vertex
  /-- Right endpoints are vertices. -/
  right : ∀ e, edge e 1 ∈ range vertex
  /-- No edge meets a vertex in its interior. -/
  away : ∀ e t, t ∈ Ioo (0 : ℝ) 1 → edge e t ∉ range vertex
  /-- Injectivity on each edge interior. -/
  injective : ∀ e, InjOn (edge e) (Ioo 0 1)
  /-- Different edges have disjoint interiors. -/
  separate : Pairwise fun e f ↦ Disjoint (edge e '' Ioo 0 1) (edge f '' Ioo 0 1)
  /-- The vertices and open edges cover the space. -/
  cover : ∀ y, y ∈ range vertex ∨ ∃ e, y ∈ edge e '' Ioo 0 1

attribute [instance] EdgeSpace.vertices EdgeSpace.edges

namespace EdgeSpace

variable {Y : Type} [TopologicalSpace Y] (G : EdgeSpace Y)

theorem interior {e : G.E} {t : ℝ} (ht : t ∈ I)
    (h : G.edge e t ∉ range G.vertex) : t ∈ Ioo (0 : ℝ) 1 :=
  ⟨ht.1.lt_of_ne fun he ↦ h (he ▸ G.left e), ht.2.lt_of_ne fun he ↦ h (he.symm ▸ G.right e)⟩

theorem same {e f : G.E} {s t : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) (ht : t ∈ Ioo (0 : ℝ) 1)
    (h : G.edge e s = G.edge f t) : e = f ∧ s = t := by
  have he : e = f := by
    by_contra hn
    exact disjoint_left.mp (G.separate hn) (mem_image_of_mem _ hs) ⟨t, ht, h.symm⟩
  subst f
  exact ⟨rfl, G.injective _ hs ht h⟩

theorem fixed_iff {e : G.E} {s t : ℝ} (hs : s ∈ I) (ht : t ∈ Ioo (0 : ℝ) 1) :
    G.edge e s = G.edge e t ↔ s = t := by
  refine ⟨fun h ↦ ?_, congrArg _⟩
  exact G.injective _ (G.interior hs (h.symm ▸ G.away e t ht)) ht h

variable [T2Space Y]

theorem eventually {P : Y → Prop} {y : Y}
    (hv : ∀ v, G.vertex v = y → P (G.vertex v))
    (he : ∀ e (t : I), G.edge e t = y → ∀ᶠ s in 𝓝 (t : ℝ), s ∈ I → P (G.edge e s)) :
    ∀ᶠ z in 𝓝 y, P z := by
  have hv' (v : G.V) : ∀ᶠ z in 𝓝 y, G.vertex v = z → P (G.vertex v) := by
    by_cases h : G.vertex v = y
    · exact Eventually.of_forall fun _ _ ↦ hv v h
    exact (eventually_ne_nhds (Ne.symm h)).mono fun _ hz hz' ↦ (hz hz'.symm).elim
  let q (e : G.E) (t : I) := G.edge e t
  have he' (e : G.E) : ∀ᶠ z in 𝓝 y, ∀ t ∈ q e ⁻¹' {z}, P (q e t) := by
    have hc : Continuous (q e) := (G.edge e).continuous.comp continuous_subtypeVal
    exact hc.isClosedMap.eventually_nhds_fiber _ (fun t ht ↦
      ((continuous_subtypeVal.tendsto t).eventually (he e t ht)).mono fun s hs ↦ hs s.property)
  filter_upwards [eventually_all.mpr hv', eventually_all.mpr he'] with z hz hz'
  rcases G.cover z with ⟨v, rfl⟩ | ⟨e, t, ht, rfl⟩
  · exact hz v rfl
  exact hz' e ⟨t, Ioo_subset_Icc_self ht⟩ rfl

theorem eventually_edge {P : Y → Prop} {e : G.E} {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1)
    (h : ∀ᶠ s in 𝓝 t, P (G.edge e s)) : ∀ᶠ z in 𝓝 (G.edge e t), P z := by
  apply G.eventually
  · exact fun v hv ↦ (G.away e t ht ⟨v, hv⟩).elim
  intro f s hs
  have hs' := G.interior s.property (hs.symm ▸ G.away e t ht)
  obtain ⟨rfl, he⟩ := G.same hs' ht hs
  rw [he]
  exact h.mono fun _ hs _ ↦ hs

end EdgeSpace

end TopologyByExample.FixedPointIndex
