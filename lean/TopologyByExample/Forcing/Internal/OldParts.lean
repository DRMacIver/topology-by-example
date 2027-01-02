/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.BoundedTests
public import TopologyByExample.Forcing.Internal.Transfer
public import TopologyByExample.Forcing.Internal.Hereditary

/-!
# Small subspaces of a possibly very large space

The new model may have new opens on the full carrier. A small subset of
an old set can nevertheless be recovered by reading a short enumeration
of it. At a protected subspace, taking traces even of the new opens
gives exactly the old subspace topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {e : Agreement M N} {X Y D : ZFSet.{u}}

/-- Bounded subsets of arbitrary old sets are old. The injection need
only exist in the upper model. -/
theorem Agreement.Bounded.recover_subset (h : e.Bounded D) (hy : Y ∈ N) (hx : X ∈ M)
    (hs : Y ⊆ X) (hi : HasInjectionIn N Y D) : Y ∈ M := by
  obtain ⟨r, hr⟩ := Relabel.exists_of_injection hy hi
  have hm := r.image_mem hy
  have hu := h.of_subset (h.recover hm hr) hr
  obtain ⟨g, hg, _, hf, he⟩ := hasBijectionIn_symm hy hm r.bijection
  have hg' := hu.graph hx hg (isFunc_mono_right hf hs)
  have hrg : ran g = Y := by
    ext y
    refine ⟨fun h ↦ ran_subset_of_isFunc hf h, fun h ↦ ?_⟩
    obtain ⟨x, _, hp⟩ := he y h
    exact mem_ran.mpr ⟨x, hp⟩
  exact hrg ▸ ran_mem hg'

namespace Internal.Space

variable {S : Space M}

/-- A closed old subset stays closed, and conversely. -/
theorem Part.closed_extend (A : S.Part) (i : M ⊆ N) :
    (A.extend i).IsClosed ↔ A.IsClosed :=
  S.old_open_iff i Aᶜ.mem

/-- The topology of an old bounded subspace is unchanged. -/
theorem Part.traces_extend (A : S.Part) (h : e.Bounded A.val) :
    (A.extend e.subset).traces = A.traces := by
  ext V
  constructor
  · intro hv
    have hm := h.recover (trans (A.extend e.subset).traces_mem hv)
      ((A.extend e.subset).traces_topology.subset hv)
    obtain ⟨U, hu, rfl⟩ := (A.extend e.subset).mem_traces.mp hv
    refine A.subspace.open_of_nhds hm fun x hx ↦ ?_
    obtain ⟨hxu, hxa⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨W, hw, hxw, hs⟩ := S.old_neighbourhood e.subset hu hxu
    refine ⟨W ∩ A.val, A.trace_open hw, ZFSet.mem_inter.mpr ⟨hxw, hxa⟩, fun _ hy ↦ ?_⟩
    exact ZFSet.mem_inter.mpr ⟨hs (ZFSet.mem_inter.mp hy).1, (ZFSet.mem_inter.mp hy).2⟩
  · intro hv
    obtain ⟨U, hu, rfl⟩ := A.mem_traces.mp hv
    exact (A.extend e.subset).trace_open (S.opens_subset e.subset hu)

/-- A small subspace of a space with an old basis is an old subspace. -/
theorem Part.recover (h : e.Protects D) (B : (S.extend e.subset).Part)
    (hi : HasInjectionIn N B.val D) :
    ∃ A : S.Part, B = A.extend e.subset ∧ e.Protects A.val := by
  have hm := h.carrier.recover_subset B.mem S.carrier_mem B.subset hi
  exact ⟨⟨B.val, hm, B.subset⟩, rfl, h.of_injection hm ((h.carrier.injection_into hm).mp hi)⟩

theorem Part.compact_extend (A : S.Part) (h : e.Protects A.val) :
    Compact N A.val (A.extend e.subset).traces ↔ Compact M A.val A.traces := by
  rw [A.traces_extend h.carrier]
  exact (Agreement.OnSpace.of_carrier h.carrier h.parts A.traces_mem A.traces_topology).compact

/-- Test compactness on small closed subsets, even when the whole
space is not known to be compact in the upper model. -/
theorem compact_small_closed (S : Space M) (h : e.Protects (powersetIn M ZFSet.omega))
    (hc : ∀ A : S.Part, Small M A.val → A.IsClosed → Compact M A.val A.traces)
    (B : (S.extend e.subset).Part)
    (hs : Small N B.val) (hb : B.IsClosed) : Compact N B.val B.traces := by
  rw [Small, e.reals] at hs
  obtain ⟨A, rfl, ha⟩ := Part.recover h B hs
  exact (A.compact_extend ha).mpr (hc A ((h.carrier.injection_into A.mem).mp hs)
    ((A.closed_extend e.subset).mp hb))

end Internal.Space

end TopologyByExample.Forcing
