/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Carrier

/-!
# Solid bands and the blocks filling missing gaps

Bands extend from their own strip all the way to the right edge.
A missing word contributes a further rectangle across its gap.
All these rectangles lie in the planar section. Their closure will
be the Cantor manifold in the well-founded case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory

/-- A closed rectangle extending from strip `n` to the right edge. -/
def rect (n : ℕ) (D : Band) : Set Plane := Icc (edge n) 1 ×ˢ D.closed

/-- The unconditional rectangles. -/
def band (u : Word) (i : ℕ) := rect u.length ((gap u).solid i)

/-- The rectangle included when the `i`-th child of `u` is absent. -/
def block (u : Word) (i : ℕ) := rect u.length ((gap u).child i)

/-- The union of the unconditional bands and all missing-node blocks. -/
def blocks (z : Cantor) : Set Plane :=
  {p | ∃ u i, p ∈ band u i ∨ (¬ tree z (u ++ [i]) ∧ p ∈ block u i)}

/-- The candidate for a Cantor manifold. -/
def body (z : Cantor) := closure (blocks z)

theorem band_in (z : Cantor) (u : Word) (i : ℕ) : band u i ⊆ blocks z :=
  fun _ h ↦ ⟨u, i, Or.inl h⟩

theorem block_in {z : Cantor} {u : Word} {i : ℕ} (h : ¬ tree z (u ++ [i])) :
    block u i ⊆ blocks z :=
  fun _ hp ↦ ⟨u, i, Or.inr ⟨h, hp⟩⟩

private theorem strip_depth {v : Word} {n : ℕ} {x : ℝ} (hx : x ∈ Icc (edge n) 1)
    (he : x < edge v.length) : n < v.length :=
  edge_mono.lt_iff_lt.mp (hx.1.trans_lt he)

theorem band_fibre (z : Cantor) (u : Word) (i : ℕ) : band u i ⊆ fibre z := by
  intro p hp
  refine ⟨⟨⟨(edge_nonneg _).trans hp.1.1, hp.1.2⟩,
    gap_in_unit u ((gap u).solid_closed i hp.2)⟩, ?_⟩
  rintro v ⟨_, hv⟩
  exact deeper_avoids_solid i hp.2 hv.2 (strip_depth hp.1 hv.1.2)

theorem block_fibre {z : Cantor} {u : Word} {i : ℕ} (h : ¬ tree z (u ++ [i])) :
    block u i ⊆ fibre z := by
  intro p hp
  have hy : p.2 ∈ (gap (u ++ [i])).closed := by rw [gap_append]; exact hp.2
  refine ⟨⟨⟨(edge_nonneg _).trans hp.1.1, hp.1.2⟩, gap_in_unit _ hy⟩, ?_⟩
  rintro v ⟨ht, hv⟩
  have hd : u.length < v.length := strip_depth hp.1 hv.1.2
  exact h (tree_prefix (gap_meet_prefix hy ((gap v).inside_closed hv.2) (by simpa using hd)) ht)

theorem blocks_fibre (z : Cantor) : blocks z ⊆ fibre z := by
  rintro p ⟨u, i, h | ⟨ht, h⟩⟩
  · exact band_fibre z u i h
  · exact block_fibre ht h

theorem body_fibre (z : Cantor) : body z ⊆ fibre z :=
  closure_minimal (blocks_fibre z) (fibre_closed z)

theorem body_compact (z : Cantor) : IsCompact (body z) :=
  (fibre_compact z).of_isClosed_subset isClosed_closure (body_fibre z)

/-- The distinguished bottom point is a limit of the first generation of bands. -/
theorem tip_body (z : Cantor) : tip ∈ body z := by
  let p (i : ℕ) : Plane := (1, (Band.unit.solid i).hi)
  have ht : Tendsto p atTop (𝓝 tip) :=
    tendsto_const_nhds.prodMk_nhds Band.unit.solid_limit
  apply mem_closure_of_tendsto ht
  exact Eventually.of_forall fun i ↦ band_in z [] i
    ⟨⟨(edge_lt _).le, le_rfl⟩, (Band.unit.solid i).lt.le, le_rfl⟩

end TopologyByExample.JacksonMauldin
