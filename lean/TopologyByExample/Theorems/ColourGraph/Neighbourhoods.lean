/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Support

/-!
# Supporting a realized prescription

At every point, a prescription can be enlarged to a supported one.
For each positive entry take an earlier supported neighbourhood
which guarantees membership in the permitted region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable [LinearOrder J]

namespace Plan

variable (D : Plan I J X)

variable {x : X} {L : Set J}

private def Enlarge (x : X) (L : Set J) : Prop :=
  ∀ P : Pattern I J, P.Countable → Uses P L → x ∈ D.realize P →
    ∃ Q : Pattern I J, D.Good L Q ∧ P ⊆ Q ∧ x ∈ D.realize Q

private theorem enlarge_step (hL : IsLowerSet L)
    (h : ∀ j ∈ L, D.Enlarge x (Iio j)) : D.Enlarge x L := by
  intro P hp hl hx
  let A := {j | (Sum.inr j, true) ∈ P}
  have hm : A ⊆ sites P := fun j hj ↦ ⟨(.inr j, true),hj,rfl⟩
  have ha : A.Countable := (sites_countable hp).mono hm
  have haL : A ⊆ L := hm.trans hl.sites
  have ex (j : A) : ∃ Q : Pattern I J, D.Good (Iio j.val) Q ∧
      x ∈ D.realize Q ∧ D.realize Q ⊆ D.region j := by
    have hr := D.mem_region (j := j.val) (hx (.inr j.val, true) j.property)
    obtain ⟨R,hR,hr',hx',hs⟩ := exists_box (D.open_region _) hr
    obtain ⟨Q,hq,hsub,ht⟩ := h j (haL j.property) R hR hr' hx'
    exact ⟨Q,hq,ht,(box_anti hsub).trans hs⟩
  choose Q hQ hX hS using ex
  have := ha.to_subtype
  let R := P ∪ ⋃ j, Q j
  have hQR (j : A) : Q j ⊆ R := (subset_iUnion Q j).trans subset_union_right
  have hR : x ∈ D.realize R := by
    rintro q (h | h)
    · exact hx q h
    obtain ⟨j,hj⟩ := mem_iUnion.mp h
    exact hX j q hj
  refine ⟨R,⟨hp.union (countable_iUnion fun j ↦ (hQ j).countable),?_,
    consistent_of_mem hR,?_⟩,subset_union_left,hR⟩
  · rintro q (h | h)
    · exact hl q h
    obtain ⟨j,hj⟩ := mem_iUnion.mp h
    exact (hQ j).uses.mono (fun _ h ↦ hL (show _ < j.val from h).le (haL j.property)) q hj
  intro j hj
  rcases hj with hj | hj
  · let i : A := ⟨j,hj⟩
    exact (box_anti (show Q i ⊆ restrictTo R (Iio j) from
      fun q h ↦ ⟨hQR i h,(hQ i).uses q h⟩)).trans (hS i)
  obtain ⟨i,hi⟩ := mem_iUnion.mp hj
  exact (hQ i).supported.retain (hQR i) hi

variable [WellFoundedLT J]

/-- An arbitrary realized countable prescription can be enlarged to
a supported one at the same point and stage. -/
theorem enlarge (hL : IsLowerSet L) {P : Pattern I J} (hp : P.Countable)
    (hl : Uses P L) (hx : x ∈ D.realize P) :
    ∃ Q : Pattern I J, D.Good L Q ∧ P ⊆ Q ∧ x ∈ D.realize Q := by
  have ex (j : J) : D.Enlarge x (Iio j) :=
    wellFounded_lt.induction (C := fun k ↦ D.Enlarge x (Iio k))
      j fun k ih ↦ D.enlarge_step (IsLowerSet.Iio k) ih
  exact D.enlarge_step hL (fun j _ ↦ ex j) P hp hl hx

/-- Supported countable prescriptions give a basis for each initial stage. -/
theorem neighbourhood (hL : IsLowerSet L) {U : Set X}
    (ho : IsOpen[D.topology L] U) (hx : x ∈ U) :
    ∃ P : Pattern I J, D.Good L P ∧ x ∈ D.realize P ∧ D.realize P ⊆ U := by
  obtain ⟨P,hp,hl,hx',hs⟩ := exists_box ho hx
  obtain ⟨Q,hq,hu,hx''⟩ := D.enlarge hL hp hl hx'
  exact ⟨Q,hq,hx'',(box_anti hu).trans hs⟩

end Plan

end TopologyByExample.ColourGraph
