/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Incidence

/-!
# Extending a match of attachment points over one edge

A closed edge can be parametrized with any chosen attachment as its
initial endpoint. Then all other attachments have to be the terminal
endpoint. This allows one to prescribe the map at both ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

/-- The closed set of branch points and their limits, as a subspace. -/
abbrev Skeleton (X : Type*) [TopologicalSpace X] := ↥(closure (branches X))

/-- The closed edge as a subspace. -/
abbrev Segment {X : Type*} [TopologicalSpace X] (e : Edge X) := ↥(closure e.val)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [Tree X] [Tree Y]

private theorem endpoint {e : Edge X} {a b : X} (hc : closure e.val = arcHull a b)
    (x : Skeleton X) (hx : x.val ∈ closure e.val) : x.val = a ∨ x.val = b := by
  by_contra! h
  have ha := hc.symm.subset (left_mem_arcHull a b)
  have hb := hc.symm.subset (right_mem_arcHull a b)
  exact e.subset (Edge.interior ha hb (hc.subset hx) h.1 h.2) x.property

/-- Parametrize the closed edge from a given attached endpoint. -/
theorem orient (e : Edge X) (x : Skeleton X) (hx : x.val ∈ closure e.val) :
    ∃ t : unitInterval ≃ₜ Segment e, (t 0).val = x.val ∧
      ∀ y : Skeleton X, y.val ∈ closure e.val → y ≠ x → (t 1).val = y.val := by
  obtain ⟨b, he⟩ : ∃ b, closure e.val = arcHull x.val b := by
    obtain ⟨a, b, hc⟩ := e.arc
    rcases endpoint hc x hx with h | h
    · exact ⟨b, by rwa [h]⟩
    · exact ⟨a, by rwa [h, arcHull_comm]⟩
  have hne : x.val ≠ b := by
    intro h
    rw [← h, arcHull_self] at he
    obtain ⟨z, hz⟩ := e.connected.nonempty
    have heq : z = x.val := he.subset (subset_closure hz)
    exact e.subset (heq ▸ hz) x.property
  obtain ⟨g, hg, h₀, h₁, hr⟩ := parametrize hne
  let t := hg.toHomeomorph.trans (Homeomorph.setCongr (hr.trans he.symm))
  refine ⟨t, h₀, fun y hy hn ↦ ?_⟩
  exact h₁.trans (((endpoint he y hy).resolve_left fun h ↦ hn (Subtype.ext h)).symm)

/-- Extend a correspondence between all attachments of two closed edges. -/
theorem extend_edge (a : Skeleton X ≃ₜ Skeleton Y) (e : Edge X) (f : Edge Y)
    (h : ∀ x : Skeleton X, x.val ∈ closure e.val ↔ (a x).val ∈ closure f.val)
    (x : Skeleton X) (hx : x.val ∈ closure e.val) :
    ∃ g : Segment e ≃ₜ Segment f, ∀ (z : Skeleton X) (hz : z.val ∈ closure e.val),
      (g ⟨z.val, hz⟩).val = (a z).val := by
  obtain ⟨s, hs, hs'⟩ := orient e x hx
  obtain ⟨t, ht, ht'⟩ := orient f (a x) ((h x).mp hx)
  refine ⟨s.symm.trans t, fun z hz ↦ ?_⟩
  change (t (s.symm ⟨z.val, hz⟩)).val = _
  by_cases hzx : z = x
  · subst z
    rw [show (⟨x.val, hz⟩ : Segment e) = s 0 from Subtype.ext hs.symm, s.symm_apply_apply]
    exact ht
  rw [show (⟨z.val, hz⟩ : Segment e) = s 1 from Subtype.ext (hs' z hz hzx).symm,
    s.symm_apply_apply]
  exact ht' (a z) ((h z).mp hz) (a.injective.ne hzx)

/-- Without branching, a nontrivial dendrite is an arc. -/
theorem branchless_arc [Nontrivial X] (hn : ¬ (branches X).Nonempty) :
    Nonempty (unitInterval ≃ₜ X) := by
  obtain ⟨a, b, he⟩ := span (isConnected_univ (α := X)) (fun x _ h ↦ hn ⟨x, h⟩)
  rw [closure_univ] at he
  have hne : a ≠ b := by
    rintro rfl
    rw [arcHull_self] at he
    obtain ⟨z, hz⟩ := exists_ne a
    exact hz (he.subset (mem_univ z))
  obtain ⟨g, hg, -, -, hr⟩ := parametrize hne
  exact ⟨hg.toHomeomorphOfSurjective (range_eq_univ.mp (hr.trans he.symm))⟩

end TopologyByExample.DendriteC2
