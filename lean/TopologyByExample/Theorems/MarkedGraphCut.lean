/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedGraph

/-!
# A moving cut on a finite graph

Along a path avoiding the simultaneously traversed point of an edge, the
two endpoints cannot switch components of the graph with that edge deleted.
This gives a finite necessary condition for a fixed-point-free map on a
fully marked graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.MarkedGraph

open CWComplexes FinGraph MarkedCoarsening

variable {G : FinGraph}

private def side (C : Set G.V) (t : I) : G.Space → Prop
  | .vtx v => v ∈ C
  | .edgePt d r => (coord r ≤ t ∧ G.src d ∈ C) ∨ (t ≤ coord r ∧ G.tgt d ∈ C)

private theorem side_edge (C : Set G.V) (d : G.E) (s t : I)
    (h : s = t → (G.src d ∈ C ↔ G.tgt d ∈ C)) :
    side C t (G.edge d s) ↔ (s ≤ t ∧ G.src d ∈ C) ∨ (t ≤ s ∧ G.tgt d ∈ C) := by
  rcases unitInterval_cases s with rfl | rfl | ⟨h₀, h₁⟩
  · rw [edge_zero]
    exact ⟨fun h ↦ Or.inl ⟨bot_le, h⟩, fun hs ↦ hs.elim And.right fun hs ↦
      (h (le_antisymm bot_le hs.1)).mpr hs.2⟩
  · rw [edge_one]
    exact ⟨fun h ↦ Or.inr ⟨le_top, h⟩, fun hs ↦
      hs.elim (fun hs ↦ (h (le_antisymm hs.1 le_top)).mp hs.2) And.right⟩
  rw [edge_of_mem_Ioo _ h₀ h₁]
  exact Iff.rfl

private theorem on_edge (h : NoIsolates G) (x : G.Space) : ∃ d s, G.edge d s = x := by
  cases x with
  | vtx v =>
    obtain ⟨d, hd⟩ := h v
    exact ⟨d, mem_edge_iff.mpr hd⟩
  | edgePt d r => exact ⟨d, coord r, edge_coord d r⟩

private theorem closed_side (h : NoIsolates G) {γ : I → G.Space} (hc : Continuous γ)
    {C : Set G.V} (hok : ∀ d t, γ t = G.edge d t → (G.src d ∈ C ↔ G.tgt d ∈ C)) :
    IsClosed {t | side C t (γ t)} := by
  let F (d : G.E) : Set (I × I) := {p | γ p.1 = G.edge d p.2 ∧
    ((p.2 ≤ p.1 ∧ G.src d ∈ C) ∨ (p.1 ≤ p.2 ∧ G.tgt d ∈ C))}
  have hd (d) : IsClosed (F d) :=
    (isClosed_eq (hc.comp continuous_fst) ((continuous_edge d).comp continuous_snd)).inter
      (((isClosed_le continuous_snd continuous_fst).inter isClosed_const).union
        ((isClosed_le continuous_fst continuous_snd).inter isClosed_const))
  have he : {t | side C t (γ t)} = ⋃ d, Prod.fst '' F d := by
    ext t
    constructor
    · intro ht
      obtain ⟨d, s, hs⟩ := on_edge h (γ t)
      refine mem_iUnion.mpr ⟨d, (t, s), ⟨hs.symm, ?_⟩, rfl⟩
      apply (side_edge C d s t (fun h ↦ hok d _ (h ▸ hs.symm))).mp
      rwa [hs]
    · intro ht
      obtain ⟨d, ⟨t, s⟩, ⟨hs, hr⟩, rfl⟩ := mem_iUnion.mp ht
      change γ t = G.edge d s at hs
      change side C t (γ t)
      rw [hs]
      exact (side_edge _ _ _ _ (fun h ↦ hok _ _ (h ▸ hs))).mpr hr
  rw [he]
  exact isClosed_iUnion_of_finite fun d ↦ isClosedMap_fst_of_compactSpace _ (hd d)

private theorem clopen_side (h : NoIsolates G) {γ : I → G.Space} (hc : Continuous γ)
    {C : Set G.V} (hok : ∀ d t, γ t = G.edge d t → (G.src d ∈ C ↔ G.tgt d ∈ C)) :
    IsClopen {t | side C t (γ t)} := by
  refine ⟨closed_side h hc hok, isClosed_compl_iff.mp ?_⟩
  have he : {t | side C t (γ t)}ᶜ = {t | side Cᶜ t (γ t)} := by
    ext t
    change ¬ side C t (γ t) ↔ side Cᶜ t (γ t)
    obtain ⟨d, s, hs⟩ := on_edge h (γ t)
    have hm : s = t → (G.src d ∈ C ↔ G.tgt d ∈ C) := fun h ↦ hok _ _ (h ▸ hs.symm)
    rw [← hs, side_edge _ _ _ _ hm, side_edge _ _ _ _ (fun h ↦ (hm h).not)]
    rcases lt_trichotomy s t with hlt | he | hgt
    · simp [hlt.le, hlt.not_ge]
    · simp [he, hm he]
    · simp [hgt.le, hgt.not_ge]
  rw [he]
  exact closed_side h hc fun d t ht ↦ (hok d t ht).not

/-- Moving along an edge without meeting its instantaneous point cannot take
a path between different components of the graph with the open edge removed. -/
theorem reach_of_avoids (h : NoIsolates G) (e : G.E) {γ : I → G.Space} (hc : Continuous γ)
    {a b : G.V} (ha : γ 0 = Space.vtx a) (hb : γ 1 = Space.vtx b)
    (hn : ∀ t, γ t ≠ G.edge e t) : G.GraphReach (Finset.univ.erase e) a b := by
  let C := {v | G.GraphReach (Finset.univ.erase e) a v}
  have hok (d : G.E) (t) (ht : γ t = G.edge d t) : G.src d ∈ C ↔ G.tgt d ∈ C := by
    have hd : d ∈ Finset.univ.erase e :=
      Finset.mem_erase.mpr ⟨fun he ↦ hn t (he ▸ ht), Finset.mem_univ _⟩
    exact ⟨fun hs ↦ Relation.ReflTransGen.tail hs ⟨d, hd, Or.inl ⟨rfl, rfl⟩⟩,
      fun hs ↦ Relation.ReflTransGen.tail hs ⟨d, hd, Or.inr ⟨rfl, rfl⟩⟩⟩
  have h0 : side C 0 (γ 0) := by rw [ha]; exact Relation.ReflTransGen.refl
  have h1 : side C 1 (γ 1) := by
    change (1 : I) ∈ {t | side C t (γ t)}
    rw [(clopen_side h hc hok).eq_univ ⟨0, h0⟩]
    exact mem_univ _
  rw [hb] at h1
  exact h1

/-- A vertex map moves all vertices and can route the endpoints of each
edge along a walk avoiding that edge. No bijectivity is required. -/
def AvoidsEdges (G : FinGraph) (f : G.V → G.V) : Prop :=
  (∀ v, f v ≠ v) ∧
    ∀ e, G.GraphReach (Finset.univ.erase e) (f (G.src e)) (f (G.tgt e))

/-- A continuous self-map of the fully marked graph moving every point
induces a vertex map satisfying the finite avoidance test. -/
theorem avoidsEdges_of_map (h : NoIsolates G) (F : Full G → Full G)
    (hc : Continuous F) (hn : ∀ x, F x ≠ x) :
    ∃ f, AvoidsEdges G f ∧ ∀ v, F (mk (Space.vtx v)) = mk (Space.vtx (f v)) := by
  have hm (v : G.V) : ∃ w : G.V, (F (mk (Space.vtx v))).val = Space.vtx w := by
    obtain ⟨w, _, hw⟩ := maps_marks h F hc hn (mem_vertices.mpr (mem_univ v))
    exact ⟨w, hw.symm⟩
  choose f hf using hm
  refine ⟨f, ⟨fun v hv ↦ hn (mk (Space.vtx v)) (congrArg mk (by rw [hf, hv])), fun e ↦ ?_⟩,
    fun v ↦ congrArg mk (hf v)⟩
  let g (x : G.Space) := (F (mk x)).val
  have hg : Continuous g := (probes univ g).mp (hc.comp continuous_of)
  refine reach_of_avoids h e (hg.comp (continuous_edge e)) ?_ ?_
    (fun t he ↦ hn (mk (G.edge e t)) (congrArg mk he))
  · rw [comp_apply, edge_zero]
    exact hf _
  rw [comp_apply, edge_one]
  exact hf _

end TopologyByExample.MarkedGraph
