/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactQuotient

/-!
# The components of the compact bipartite network off its vertices

The open edges need not be open subsets of the whole network. Removing
all vertices makes them the connected components, since the edge parameters
are totally separated. If only the opposite vertex family is removed,
connected sets can still meet at most one remaining vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


open Plan (inside)

namespace Diagram

variable {B E : Type} [TopologicalSpace B] [TopologicalSpace E] (D : Diagram B E)

/-- Interior points whose edge belongs to the selected set. -/
def zone (U : Set E) : Set D.Point := {z | match z with
  | .node _ _ => False
  | .edge e _ _ => e ∈ U}

/-- A set of vertices on side i together with all adjacent edge interiors. -/
def wing (i : Bool) (U : Set B) : Set D.Point := {z | match z with
  | .node j b => j = i ∧ b ∈ U
  | .edge e _ _ => D.endpoint i e ∈ U}

/-- The open edge as a subset of the graph. -/
def strip (e : E) := D.zone {e}

theorem strip_inside (e : E) : D.strip e = D.put e '' inside (D.mark e) := by
  apply Subset.antisymm
  · rintro (⟨i, b⟩ | ⟨f, x, hx⟩) h
    · exact (show False from h).elim
    change f = e at h
    subst f
    exact ⟨x, hx, D.put_edge _ _ _⟩
  rintro _ ⟨x, hx, rfl⟩
  rw [D.put_edge _ _ hx]
  exact rfl

theorem connected_strip (e : E) : IsConnected (D.strip e) := by
  rw [D.strip_inside]
  exact (Plan.connected_inside _).image _ (D.continuous_put e).continuousOn

theorem strip_zone (e : E) : D.strip e ⊆ D.zone univ := by
  rintro (⟨i, b⟩ | ⟨f, x, hx⟩) h
  · exact (show False from h).elim
  trivial

theorem strip_unique (e f : E) {x : D.Point} (he : x ∈ D.strip e) (hf : x ∈ D.strip f) :
    e = f := by
  rcases x with ⟨i, b⟩ | ⟨g, x, hx⟩
  · exact (show False from he).elim
  exact (show g = e from he).symm.trans hf

theorem cover {x : D.Point} (h : x ∈ D.zone univ) : ∃ e, x ∈ D.strip e := by
  rcases x with ⟨i, b⟩ | ⟨e, x, hx⟩
  · exact (show False from h).elim
  exact ⟨e, rfl⟩

theorem put_ne_pin (e : E) (x : RigidSquare) (hx : x ∈ inside (D.mark e)) (i : Bool) :
    x ≠ D.pin i e := by
  cases i
  · exact hx.1
  exact hx.2

local instance : T2Space RigidSquare := RigidSquare.t2Space

theorem open_zone (U : Set E) (hu : IsOpen U) : IsOpen (D.zone U) := by
  apply D.quotient.isOpen_preimage.mp
  let A (i : Bool) := {z : E × RigidSquare | z.2 ≠ D.pin i z.1}
  have ha (i) : IsOpen (A i) :=
    isOpen_ne_fun continuous_snd ((D.continuous_pin i).comp continuous_fst)
  convert (hu.preimage (continuous_fst (Y := RigidSquare))).inter ((ha false).inter (ha true))
    using 1
  ext ⟨e, x⟩
  change D.put e x ∈ D.zone U ↔ e ∈ U ∧ x ≠ D.pin false e ∧ x ≠ D.pin true e
  rcases D.put_cases e x with ⟨i, rfl⟩ | hx
  · rw [D.put_pin]
    cases i <;> simp [zone, vertex]
  rw [D.put_edge _ _ hx]
  exact ⟨fun h ↦ ⟨h, hx.1, hx.2⟩, fun h ↦ h.1⟩

theorem open_wing (i : Bool) (U : Set B) (hu : IsOpen U) : IsOpen (D.wing i U) := by
  apply D.quotient.isOpen_preimage.mp
  have ha : IsOpen {z : E × RigidSquare | z.2 ≠ D.pin (!i) z.1} :=
    isOpen_ne_fun continuous_snd ((D.continuous_pin _).comp continuous_fst)
  convert (hu.preimage ((D.endpoint_cont i).comp continuous_fst)).inter ha using 1
  ext ⟨e, x⟩
  change D.put e x ∈ D.wing i U ↔ D.endpoint i e ∈ U ∧ x ≠ D.pin (!i) e
  rcases D.put_cases e x with ⟨j, rfl⟩ | hx
  · rw [D.put_pin]
    cases i <;> cases j <;> simp [wing, vertex, pin, puncture_injective.ne (D.nz e),
      puncture_injective.ne (D.nz e).symm]
  rw [D.put_edge _ _ hx]
  exact ⟨fun h ↦ ⟨h, D.put_ne_pin e x hx _⟩, fun h ↦ h.1⟩

theorem vertex_injective_chart [TotallySeparatedSpace B] (i : Bool) {S : Set D.Point}
    (hs : IsPreconnected S) (hsub : S ⊆ D.wing i univ)
    {a : B} (ha : D.vertex i a ∈ S) {j : Bool} {b : B} (hb : D.vertex j b ∈ S) :
    D.vertex j b = D.vertex i a := by
  obtain ⟨rfl, -⟩ := (show j = i ∧ b ∈ (univ : Set B) from hsub hb)
  by_cases h : a = b
  · rw [h]
  obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated h
  have hc : S ⊆ D.wing j U ∪ D.wing j Uᶜ := by
    rintro (⟨k, v⟩ | ⟨e, x, he⟩) hz
    · have he := (show k = j ∧ v ∈ (univ : Set B) from hsub hz).1
      exact (em (v ∈ U)).imp (fun hv ↦ ⟨he, hv⟩) (fun hv ↦ ⟨he, hv⟩)
    exact em (D.endpoint j e ∈ U)
  obtain ⟨x, -, h1, h2⟩ := hs _ _ (D.open_wing _ _ hu.isOpen)
    (D.open_wing _ _ hu.compl.isOpen) hc
    ⟨_, ha, ⟨rfl, hx⟩⟩ ⟨_, hb, ⟨rfl, hy⟩⟩
  rcases x with ⟨k, c⟩ | ⟨e, z, he⟩
  · exact (h2.2 h1.2).elim
  exact (h2 h1).elim

theorem constant_edge [TotallySeparatedSpace E] {S : Set D.Point}
    (hs : IsPreconnected S) (hsub : S ⊆ D.zone univ)
    {e f : E} (he : (S ∩ D.strip e).Nonempty) (hf : (S ∩ D.strip f).Nonempty) :
    e = f := by
  by_contra hn
  obtain ⟨U, hu, ha, hb⟩ := exists_isClopen_of_totally_separated hn
  have hc : S ⊆ D.zone U ∪ D.zone Uᶜ := by
    rintro (⟨k, v⟩ | ⟨g, x, hg⟩) hz
    · exact (show False from hsub hz).elim
    exact em (g ∈ U)
  have hit (T : Set E) (g : E) (hg : g ∈ T) (h : (S ∩ D.strip g).Nonempty) :
      (S ∩ D.zone T).Nonempty := by
    obtain ⟨x, hx, hy⟩ := h
    refine ⟨x, hx, ?_⟩
    rcases x with ⟨k, c⟩ | ⟨l, y, hl⟩
    · exact (show False from hy).elim
    exact (show l = g from hy).symm ▸ hg
  obtain ⟨x, -, h1, h2⟩ := hs _ _ (D.open_zone _ hu.isOpen) (D.open_zone _ hu.compl.isOpen)
    hc (hit _ _ ha he) (hit _ _ hb hf)
  rcases x with ⟨k, c⟩ | ⟨g, y, hg⟩
  · exact h1
  exact h2 h1

variable [CompactSpace E] [T2Space E] [T2Space B]

theorem closure_strip (e : E) : closure (D.strip e) = range (D.put e) := by
  rw [D.strip_inside]
  refine Subset.antisymm (closure_minimal (image_subset_range _ _)
    (D.embeds e).isClosed_range) ?_
  rintro _ ⟨x, rfl⟩
  exact image_closure_subset_closure_image (D.continuous_put e)
    (mem_image_of_mem _ (Plan.dense_inside _ x))

end Diagram

end TopologyByExample.Cayley.Compact
