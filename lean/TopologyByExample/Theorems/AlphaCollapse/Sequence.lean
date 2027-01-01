/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Minimum
public import TopologyByExample.Theorems.AlphaRigidity.Fans
public import TopologyByExample.Theorems.AlphaRowSpectrum.Realization
import all TopologyByExample.Theorems.AlphaMoving.Approach
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Collapsing an arbitrary part of a single convergent sequence

The five families of successful sets are defined at the image of
the limit point. The terms will have disjoint open neighbourhoods
that converge as sets at the respective terms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Disjoint open pieces around the terms of a sequence. The size
of the pieces is unrestricted. -/
structure SequenceBlocks (x : X) (z : ℕ → X) (V : ℕ → Set X) : Prop where
  /-- The sequence converges. -/
  tends : Tendsto z atTop (𝓝 x)
  /-- Disjointness forces distinct terms. -/
  disjoint : Pairwise (Disjoint on V)
  /-- The pieces are open. -/
  opened : ∀ i, IsOpen (V i)
  /-- Each term is in the corresponding piece. -/
  mem : ∀ i, z i ∈ V i
  /-- The limit is outside every piece. -/
  omit_limit : ∀ i, x ∉ V i
  /-- Every neighbourhood at the term covers all but finitely
  many points of the piece. -/
  converges : ∀ i, Converges (z i) (V i)

namespace Along

/-- The part to be collapsed. -/
def fibre (x : X) (z : ℕ → X) (L : Set ℕ) := insert x (z '' L)

/-- The topology before identifying points within the fibre. -/
@[instance_reducible] def induced (x : X) (z : ℕ → X) (L : Set ℕ) : TopologicalSpace X :=
  TopologicalSpace.induced (Collapse.mk (fibre x z L)) inferInstance

/-- The family of sets of terms on which selection holds after
collapse together with the limit. -/
def success (x : X) (z : ℕ → X) (k : Kind) : Set (Set ℕ) :=
  {L | Selects k (Collapse.mk (fibre x z L) x)}

open Motion

variable {x : X} {z : ℕ → X} {k : Kind} {L : Set ℕ}

theorem compact (h : Tendsto z atTop (𝓝 x)) (L : Set ℕ) : IsCompact (fibre x z L) :=
  ((converges_range_of_tendsto h).subset (image_subset_range z L)).isCompact_insert

omit [TopologicalSpace X] in
theorem countable (x : X) (z : ℕ → X) (L : Set ℕ) : (fibre x z L).Countable :=
  ((to_countable L).image z).insert _

variable [T2Space X]

/-- Read convergence at the collapsed point on the original set. -/
theorem converges (h : Tendsto z atTop (𝓝 x)) (A : Set X) :
    @Converges X (induced x z L) x A ↔ Approaches (fibre x z L) A := by
  unfold induced
  rw [Fibres.induced_iff Collapse.continuous_mk
    (Collapse.isClosedMap_mk (compact h L).isClosed) rfl,
    collapse_fibre (show x ∈ fibre x z L from .inl rfl)]

/-- Every selection property can also be read on that same set. -/
theorem selects (h : Tendsto z atTop (𝓝 x)) :
    L ∈ success x z k ↔ @Selects X (induced x z L) k x := by
  have hc := Collapse.isClosedMap_mk (compact h L).isClosed
  refine ⟨Fibres.induced_selects Collapse.continuous_mk hc Collapse.surjective_mk ?_ rfl,
    Fibres.selects_of_induced Collapse.continuous_mk hc Collapse.surjective_mk rfl⟩
  rw [collapse_fibre (show x ∈ fibre x z L from .inl rfl)]
  intro a ha b _ he
  exact (Collapse.mk_eq_mk_iff.mp he).resolve_right fun h ↦ ha h.1

theorem empty_converges (h : Tendsto z atTop (𝓝 x)) (A : Set X) :
    @Converges X (induced x z ∅) x A ↔ Converges x A := by
  rw [converges h, fibre, image_empty]
  refine ⟨fun ha U hu ↦ ?_, fun ha W hw hx ↦ ha _ (hw.mem_nhds (hx (.inl rfl)))⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact (ha V ho (insert_subset hx (empty_subset _))).subset (sdiff_subset_sdiff_right hv)

/-- The empty choice reads the property of the original point. -/
theorem empty (h : Tendsto z atTop (𝓝 x)) : ∅ ∈ success x z k ↔ Selects k x := by
  rw [selects h, ← @selectsOn_univ X k x (induced x z ∅), ← selectsOn_univ]
  exact ⟨fun ht ↦ SelectsOn.congr ht (fun A _ ↦ empty_converges h A),
    fun ht ↦ SelectsOn.congr ht (fun A _ ↦ (empty_converges h A).symm)⟩

end Along

end TopologyByExample.Alpha
