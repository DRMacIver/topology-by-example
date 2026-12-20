/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyExamples

/-!
# A countable family of regular actions on a connected metric network

Vertices are divided into countably many copies of the group and
finitely many singleton layers. Each ordered pair of distinct vertices
carries one rigid square. The label gives the layers at both ends,
and within one ordinary layer it gives the group difference as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.LayeredSquares

open Cayley (Plan)
open Cardinal

variable (G : Type) (n : ℕ)

/-- Countably many regular layers and n individually labelled vertices. -/
abbrev Nodes := (ℕ × G) ⊕ Fin n

/-- A directed edge between any two distinct vertices. -/
abbrev Edges := {p : Nodes G n × Nodes G n // p.1 ≠ p.2}

/-- Index of the layer containing the vertex. -/
def layer : Nodes G n → ℕ ⊕ Fin n := Sum.map Prod.fst id

variable [Group G]

/-- The group difference is used only within a regular layer. -/
def difference : Nodes G n → Nodes G n → G
  | .inl (i, g), .inl (j, h) => if i = j then g⁻¹ * h else 1
  | _, _ => 1

/-- Labels recording two layers and an element of the group. -/
abbrev Labels := (ℕ ⊕ Fin n) × (ℕ ⊕ Fin n) × G

/-- The label of a directed pair. -/
def label (x y : Nodes G n) : Labels G n :=
  (layer G n x, layer G n y, difference G n x y)

theorem many (v : Nodes G n) :
    {e : Edges G n | e.val.1 = v ∨ e.val.2 = v}.Infinite := by
  intro hf
  have hi : (univ \ {v} : Set (Nodes G n)).Infinite :=
    infinite_univ.sdiff (finite_singleton _)
  apply hi
  apply (hf.image (fun e ↦ e.val.2)).subset
  intro w hw
  exact ⟨⟨(v, w), Ne.symm hw.2⟩, Or.inl rfl, rfl⟩

variable [Countable G]

/-- Choose a different positive height for each label. -/
def paint : Labels G n ↪ Ioc (0 : ℝ) 1 :=
  Classical.choice (show #(Labels G n) ≤ #(Ioc (0 : ℝ) 1) by
    rw [mk_Ioc_real zero_lt_one]
    exact Cayley.Fits.bound (A := Labels G n))

/-- The height of a label in the unit interval. -/
def color (l : Labels G n) : I :=
  ⟨paint G n l, (paint G n l).property.1.le, (paint G n l).property.2⟩

omit [Group G] in
theorem color_injective : Injective (color G n) :=
  fun _ _ h ↦ (paint G n).injective (Subtype.ext (congrArg (fun z : I ↦ z.val) h))

/-- The complete oriented network, with the metric topology. -/
def graph : Plan (Nodes G n) (Edges G n) where
  src e := e.val.1
  dst e := e.val.2
  distinct e := e.property
  many := many G n
  mark e := color G n (label G n e.val.1 e.val.2)
  nz e h := (paint G n (label G n e.val.1 e.val.2)).property.1.ne' (congrArg Subtype.val h)
  weak := false

/-- The space obtained from the labelled network. -/
abbrev Space := (graph G n).Space

instance : Nonempty (Space G n) := ⟨(graph G n).vertex (.inl (0, 1))⟩

theorem connected : PreconnectedSpace (Space G n) := by
  let P := graph G n
  let v : Nodes G n := .inl (0, 1)
  let := RigidSquare.preconnectedSpace
  have hr (e) := isPreconnected_range (P.continuous_put e)
  constructor
  apply isPreconnected_of_forall (P.vertex v)
  intro z _
  obtain ⟨e, x, rfl⟩ := P.edge_cases z
  by_cases h : v = e.val.1
  · exact ⟨range (P.put e), subset_univ _, ⟨_, (P.put_src e).trans (congrArg P.vertex h.symm)⟩,
      mem_range_self x, hr e⟩
  let f : Edges G n := ⟨(v, e.val.1), h⟩
  have hm : P.vertex e.val.1 ∈ range (P.put e) := ⟨_, P.put_src e⟩
  have hn : P.vertex e.val.1 ∈ range (P.put f) := ⟨_, P.put_dst f⟩
  exact ⟨range (P.put f) ∪ range (P.put e), subset_univ _, Or.inl ⟨_, P.put_src f⟩,
    Or.inr (mem_range_self x), (hr f).union _ hn hm (hr e)⟩

theorem metrizable : MetrizableSpace (Space G n) := ((graph G n).induced rfl).metrizableSpace

theorem noncompact : ¬CompactSpace (Space G n) :=
  fun _ ↦ (graph G n).no_compact (.inl (0, 1)) univ isCompact_univ Filter.univ_mem

theorem orbits : ¬FinitelyManyOrbitsSpace (Space G n) :=
  let : Nonempty (Edges G n) := ⟨⟨(.inl (0, 1), .inl (1, 1)), by simp⟩⟩
  (graph G n).orbits

theorem separable : SeparableSpace (Space G n) := (graph G n).separates

theorem not_cdh : ¬CountableDenseHomogeneousSpace (Space G n) :=
  let := separable G n
  let : Nonempty (Edges G n) := ⟨⟨(.inl (0, 1), .inl (1, 1)), by simp⟩⟩
  (graph G n).not_cdh

end TopologyByExample.LayeredSquares
