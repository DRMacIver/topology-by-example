/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphOrbit

/-!
# Adding several fresh orbits at once

One may freely specify one height in each of a countable collection
of unassigned horizontal orbits. The old stabilizers introduce no
inconsistencies and the enlarged graph is still countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

variable {G : Set Skew} {S : Set Plane} {I : Type}

/-- Pairwise distinct horizontal orbits. -/
def Separate (G : Set Skew) (z : I → ℝ) : Prop :=
  ∀ i j, z j ∈ orbit G (z i) → i = j

/-- Old images of fresh assignments, together with the old graph. -/
def extend (G : Set Skew) (S : Set Plane) (p : I → Plane) : Set Plane :=
  S ∪ {q | ∃ i, ∃ g ∈ G, g (p i) = q}

variable {p : I → Plane}

theorem extend_contains (G : Set Skew) (S : Set Plane) (p : I → Plane) :
    S ⊆ extend G S p := subset_union_left

theorem extend_chosen (hc : ClosedGroup G) (S : Set Plane) (p : I → Plane) (i : I) :
    p i ∈ extend G S p := Or.inr ⟨i, _, hc.refl, Skew.refl_apply _⟩

theorem extend_countable [Countable I] (hg : G.Countable) (hs : S.Countable) (p : I → Plane) :
    (extend G S p).Countable := by
  have : Countable G := hg.to_subtype
  apply hs.union
  apply (countable_range fun t : I × G ↦ t.2.val (p t.1)).mono
  rintro _ ⟨i, g, h, rfl⟩
  exact ⟨(i, ⟨g, h⟩), rfl⟩

theorem Stable.extend_many (h : Stable G S) (hc : ClosedGroup G)
    (hp : ∀ i, (p i).1 ∉ domain S) (hz : Separate G (fun i ↦ (p i).1)) :
    Stable G (extend G S p) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro x (hx | ⟨i, g, hg, rfl⟩) y (hy | ⟨j, k, hk, rfl⟩) he
    · exact h.single hx hy he
    · exact (h.fresh_point hc hk (hp j) ⟨x, hx, he⟩).elim
    · exact (h.fresh_point hc hg (hp i) ⟨y, hy, he.symm⟩).elim
    have hij : i = j := by
      refine hz i j ⟨_, hc.trans hg (hc.symm hk), ?_⟩
      change k.base.symm (g (p i)).1 = (p j).1
      rw [he, Skew.fst, AxisMap.symm_apply_apply]
    subst j
    exact h.coherent hc hg hk (hp i) he
  · rintro g hg q (hq | ⟨i, k, hk, rfl⟩)
    · exact Or.inl (h.maps _ hg _ hq)
    exact Or.inr ⟨i, _, hc.trans hk hg, Skew.trans_apply _ _ _⟩
  exact fun g hg q hq ↦ h.safe g hg q (fun ht ↦ hq (domain_mono (extend_contains _ _ _) ht))

theorem Stable.assign (h : Stable G S) (hc : ClosedGroup G) (hg : G.Countable)
    (hs : S.Countable) {a : Plane} (ha : a.1 ∉ domain S) :
    ∃ T ⊇ S, Stable G T ∧ T.Countable ∧ a ∈ T ∧ domain T ⊆ domain S ∪ orbit G a.1 := by
  let q : Unit → Plane := fun _ ↦ a
  have he : Separate G (fun i ↦ (q i).1) := fun i j _ ↦ Subsingleton.elim i j
  refine ⟨extend G S q, extend_contains _ _ _, h.extend_many hc (fun _ ↦ ha) he,
    extend_countable hg hs q, extend_chosen hc S q (), ?_⟩
  rintro _ ⟨y, (hy | ⟨i, g, hi, rfl⟩), rfl⟩
  · exact Or.inl ⟨_, hy, rfl⟩
  exact Or.inr ⟨g, hi, rfl⟩

end TopologyByExample.JonesGraph
