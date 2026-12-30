/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Transport

/-!
# An ordinary test for common open pieces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin

variable {S T : Set Branch} {Y : Type*} [TopologicalSpace Y]

/-- Symmetric difference, recorded as failure of the membership tests
to agree. -/
def difference (S T : Set Branch) := {x | ¬ (x ∈ S ↔ x ∈ T)}

/-- Two open copies of the same space in dense lifts force the
underlying sets to agree throughout an ordinary open patch. -/
theorem overlap (hs : Dense S) (ht : Dense T)
    {e : Y → Lift S} {g : Y → Lift T} (he : IsOpenEmbedding e) (hg : IsOpenEmbedding g)
    (y : Y) : ¬ Dense (difference S T) := by
  intro hd
  obtain ⟨U, hu, hm, hU⟩ := (model direction S).isOpen_iff.mp he.isOpen_range _ (mem_range_self y)
  obtain ⟨V, hv, hn, hV⟩ := (model direction T).isOpen_iff.mp hg.isOpen_range _ (mem_range_self y)
  change U ∈ direction.point (project (e y)) at hm
  rw [agree hs ht he hg y] at hm
  have ho : IsOpen (U ∩ V) := IsOpen.inter hu hv
  obtain ⟨x, ⟨hxu, hxv⟩, hx⟩ := hd.inter_open_nonempty _ ho (Filter.nonempty_of_mem
    (inter_mem hm hn))
  apply hx
  constructor
  · intro hxs
    let z : Lift S := ⟨⟨x, hxs⟩⟩
    obtain ⟨w, hw⟩ := hU (show z ∈ _ from mem_trace hu hxu)
    have heq : x = project (g w) := (congrArg project hw).symm.trans (agree hs ht he hg w)
    rw [heq]
    exact (g w).val.property
  intro hxt
  let z : Lift T := ⟨⟨x, hxt⟩⟩
  obtain ⟨w, hw⟩ := hV (show z ∈ _ from mem_trace hv hxv)
  have heq : x = project (e w) := (congrArg project hw).symm.trans (agree ht hs hg he w)
  rw [heq]
  exact (e w).val.property

/-- Restricting the allowed branches to the intersection with an
ordinary clopen set gives a clopen subspace. -/
theorem clopen_map {D C : Set Branch} (hd : D = S ∩ C) (hc : IsClopen C) :
    ∃ e : Lift D → Lift S, IsOpenEmbedding e ∧ IsClosed (range e) := by
  have hs : D ⊆ S := hd.subset.trans inter_subset_left
  let e (z : Lift D) : Lift S := ⟨⟨project z, hs z.val.property⟩⟩
  have he : IsEmbedding e := (embedding direction S).of_comp_iff.mp (embedding direction D)
  have hr : range e = project ⁻¹' C := by
    ext z
    constructor
    · rintro ⟨w, rfl⟩
      exact (hd.subset w.val.property).2
    intro h
    exact ⟨⟨⟨project z, hd.symm.subset ⟨z.val.property, h⟩⟩⟩, project_injective rfl⟩
  exact ⟨e, ⟨he, hr.symm ▸ hc.2.preimage continuous_project⟩,
    hr.symm ▸ hc.1.preimage continuous_project⟩

/-- Failing the density test gives a common clopen piece. -/
theorem common (hs : Dense S) (hd : ¬ Dense (difference S T)) :
    ∃ D : Set Branch, Nonempty (Lift D) ∧
      (∃ e : Lift D → Lift S, IsOpenEmbedding e ∧ IsClosed (range e)) ∧
      (∃ g : Lift D → Lift T, IsOpenEmbedding g ∧ IsClosed (range g)) := by
  obtain ⟨x, hx⟩ := not_forall.mp hd
  obtain ⟨n, hn⟩ := cyl_basis (isClosed_closure.isOpen_compl.mem_nhds hx)
  have he : S ∩ cyl x n = T ∩ cyl x n := by
    ext a
    by_cases h : a ∈ cyl x n
    · have hst : a ∈ S ↔ a ∈ T := by_contra fun ha ↦ hn h
        (subset_closure (show a ∈ difference S T from ha))
      simp [h, hst]
    simp [h]
  obtain ⟨a, ha, hS⟩ := hs.inter_open_nonempty _ (clopen_cyl x n).2 ⟨x, self_mem_cyl _ _⟩
  exact ⟨S ∩ cyl x n, ⟨⟨⟨a, hS, ha⟩⟩⟩, clopen_map rfl (clopen_cyl x n),
    clopen_map he (clopen_cyl x n)⟩

/-- Dense symmetric difference is exactly the obstruction to having
homeomorphic nonempty open pieces. -/
theorem criterion_pair (hs : Dense S) (ht : Dense T) :
    (∃ (Z : Type) (_ : TopologicalSpace Z) (_ : Nonempty Z)
      (e : Z → Lift S) (g : Z → Lift T), IsOpenEmbedding e ∧ IsOpenEmbedding g) ↔
      ¬ Dense (difference S T) := by
  constructor
  · rintro ⟨Z, _, ⟨z⟩, e, g, he, hg⟩
    exact overlap hs ht he hg z
  intro h
  obtain ⟨D, hn, ⟨e, he, _⟩, ⟨g, hg, _⟩⟩ := common hs h
  exact ⟨_, inferInstance, hn, e, g, he, hg⟩

end TopologyByExample.RigidTraces
