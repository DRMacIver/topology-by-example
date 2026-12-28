/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Spaces.LinkedTracksBasic
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Sequences
import Mathlib.Tactic.TypeStar

/-!
# Linking ultrafilter spaces along the interval

Take all continuous maps from a single-ultrafilter space to the interval
as tracks. The roots represent the points of the interval, and a private
link joins each vertex to its value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample.IntervalTracks

/-- The natural numbers with one free ultrafilter point. -/
abbrev Branch := SingleUltrafilter (hyperfilter ℕ)

namespace Branch

open SingleUltrafilter

variable {Y : Type*} [TopologicalSpace Y]

/-- An ordinary convergent sequence, together with its limit at the
ultrafilter point, is a continuous map from the branch. -/
theorem extend_sequence {u : ℕ → Y} {x : Y} (hu : Tendsto u atTop (𝓝 x)) :
    ∃ t : C(Branch, Y), t (point (hyperfilter ℕ)) = x ∧
      ∀ n, t (nat (hyperfilter ℕ) n) = u n := by
  let w (b : Branch) : Y := Option.elim (equivOption _ b) x u
  have hw : Continuous w := by
    apply continuous_def.mpr
    intro U ho
    exact isOpen_iff.mpr fun h ↦ Nat.hyperfilter_le_atTop (hu (ho.mem_nhds h))
  exact ⟨⟨w, hw⟩, rfl, fun _ ↦ rfl⟩

/-- Closedness in any sequential space can be tested on the tracks. -/
theorem isClosed_of_traces [SequentialSpace Y] {S : Set Y}
    (h : ∀ t : C(Branch, Y), IsClosed (t ⁻¹' S)) : IsClosed S := by
  apply isSeqClosed_iff_isClosed.mp
  intro u x hu hux
  obtain ⟨t, hx, ht⟩ := extend_sequence hux
  have he : Tendsto (nat (hyperfilter ℕ)) (hyperfilter ℕ : Filter ℕ)
      (𝓝 (point (hyperfilter ℕ))) := by
    rw [nhds_point]
    exact le_sup_right
  rw [← hx]
  exact (h t).mem_of_tendsto he (Eventually.of_forall fun n ↦ by
    change t (nat _ n) ∈ S
    rw [ht]
    exact hu n)

end Branch

/-- A continuous map from a branch to the unit interval. -/
abbrev Track := C(Branch, I)

/-- Regard each continuous map as a labelling of its copy of the branch. -/
abbrev family (t : Track) (b : Branch) : I := t b

/-- The space linking the continuous tracks to their values. -/
abbrev Space := LinkedTracks.Space family

namespace Space

/-- The root for a point of the unit interval. -/
abbrev root : I → Space := LinkedTracks.Space.root

/-- A vertex in the copy belonging to one continuous map. -/
abbrev vertex : Track → Branch → Space := LinkedTracks.Space.vertex

/-- The link from a vertex to its matching root. -/
abbrev link : Track → Branch → Space := LinkedTracks.Space.link

end Space

open Space

/-- Points in a copy with their links. -/
abbrev patch := LinkedTracks.patch family

/-- The least neighbourhood of a root. -/
abbrev star := LinkedTracks.star family

theorem isOpen_patch (t : Track) {s : Set Branch} (hs : IsOpen s) :
    IsOpen (patch t s) :=
  LinkedTracks.isOpen_patch family t hs

theorem isOpen_star (x : I) : IsOpen (star x) := LinkedTracks.isOpen_star family x

theorem star_subset {x : I} {U : Set Space} (ho : IsOpen U) (hx : root x ∈ U) :
    star x ⊆ U := LinkedTracks.star_subset family ho hx

theorem isOpen_link (t : Track) (b : Branch) : IsOpen ({link t b} : Set Space) :=
  LinkedTracks.isOpen_link family t b

theorem vertex_continuous (t : Track) : Continuous (vertex t) :=
  LinkedTracks.vertex_continuous family t

theorem link_vertex (t : Track) (b : Branch) : link t b ⤳ vertex t b :=
  LinkedTracks.link_vertex family t b

theorem link_root (t : Track) (b : Branch) : link t b ⤳ root (t b) :=
  LinkedTracks.link_root family t b

/-- The map recording the value on every track and root. -/
abbrev value := LinkedTracks.value family

theorem continuous_value : Continuous value :=
  continuous_def.mpr fun _ ho ↦ ⟨fun t ↦ ho.preimage t.continuous,
    fun _ _ h ↦ h.elim id id⟩

end TopologyByExample.IntervalTracks
