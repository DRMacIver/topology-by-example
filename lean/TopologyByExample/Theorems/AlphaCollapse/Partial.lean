/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Realization
import all TopologyByExample.Theorems.AlphaQuotients.PairedTest
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# The properties of the intermediate quotients

Selection away from the collapsed point cannot fail since the
other points either are isolated or have an open neighbourhood
converging to them as a set. This holds for slices of any size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {k : Kind}

/-- The diagonal of the image is the proper image of the diagonal. -/
theorem FirstFibres.hausdorff [T2Space X] (h : FirstFibres f) : T2Space Y := by
  have he : Prod.map f f '' Set.diagonal X = Set.diagonal Y := by
    ext p
    constructor
    · rintro ⟨⟨c, d⟩, hd, rfl⟩
      exact congrArg f (show c = d from hd)
    intro he
    obtain ⟨a, b⟩ := p
    obtain rfl : a = b := he
    obtain ⟨c, rfl⟩ := h.onto a
    exact ⟨(c, c), rfl, rfl⟩
  rw [t2_iff_isClosed_diagonal, ← he]
  exact (h.proper.prodMap h.proper).isClosedMap _ isClosed_diagonal

namespace Along

variable {x : X} {z : ℕ → X} {V : ℕ → Set X} {L : Set ℕ}

/-- Everything before any collapse satisfies the first property. -/
theorem Model.space (h : Model x z V) : Space .one X := by
  refine ⟨fun a ↦ ?_⟩
  by_cases he : a ∈ fibre x z univ
  · rcases he with rfl | ⟨i, _, rfl⟩
    · exact h.one
    exact selects_iff_disjoint.mpr fun s hs _ ↦
      ⟨V i, h.converges i, fun n ↦ (hs n).2.2 _ ((h.opened i).mem_nhds (h.mem i))⟩
  exact selects_iff_disjoint.mpr fun s hs _ ↦
    ⟨{a}, fun _ _ ↦ (finite_singleton a).sdiff,
      fun n ↦ (hs n).2.2 _ ((h.isolated a he).mem_nhds rfl)⟩

variable [T2Space X]

theorem first (ht : Tendsto z atTop (𝓝 x)) (L : Set ℕ) :
    FirstFibres (Collapse.mk (fibre x z L)) := by
  have hk := compact ht L
  have hp := proper_collapse hk (countable_compact_first hk (countable x z L))
  exact ⟨hp.1, Collapse.surjective_mk, hp.2⟩

/-- The partial collapse passes the indicated property everywhere
exactly when it passes it at the collapsed point. -/
theorem Model.space_iff (h : Model x z V) :
    Space k (Collapse (fibre x z L)) ↔ L ∈ success x z k := by
  refine ⟨fun h ↦ h.out _, fun hs ↦ ⟨fun a ↦ ?_⟩⟩
  let K := fibre x z L
  by_cases he : a = Collapse.mk K x
  · subst a
    exact hs
  have hf := first h.tends L
  apply selects_of_finite_fibre hf.proper.continuous hf.proper.isClosedMap hf.onto
  · apply Subsingleton.finite
    intro b hb c hc
    have hb' : Collapse.mk K b = a := hb
    exact (Collapse.mk_eq_mk_iff.mp (hb'.trans (Eq.symm hc))).resolve_right fun e ↦
      he (hb'.symm.trans (Collapse.mk_eq_mk_of_mem e.1 (mem_insert _ _)))
  exact fun b _ ↦ (h.space.weaken (by cases k <;> decide : Kind.one.index ≤ k.index)).out b

end Along

end TopologyByExample.Alpha
