/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Graph

/-!
# Maps on families of parallel edges

Choose a family of paths with the same endpoints to give a map on a
graph. Homotopies may move both endpoints, provided all paths agree
on them at each instant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Parallel

open Bridge

variable {ι X : Type} [TopologicalSpace X] {x y : X}

/-- Map each edge to the corresponding path. -/
def paths (p : ι → Path x y) : C(Parallel ι, X) :=
  desc _ _ (.const _ x) (.const _ y)
    ⟨fun z ↦ p z.2.1 z.1, continuous_prod_of_discrete_right.mpr fun i ↦ (p i.1).continuous⟩
    (fun i ↦ (p i.1).source) (fun i ↦ (p i.1).target)

@[simp] theorem paths_left (p : ι → Path x y) : paths p (left ()) = x := rfl
@[simp] theorem paths_right (p : ι → Path x y) : paths p (right ()) = y := rfl

@[simp]
theorem paths_edge (p : ι → Path x y) (i : ι) (t : I) : paths p (edge ι i t) = p i t := by
  rw [edge_apply]
  unfold paths
  erw [desc_line]
  rfl

theorem quotientTube (ι : Type) [Finite ι] [Nonempty ι] :
    IsQuotientMap (tube (pole ι) (pole ι)) := by
  refine .of_surjective_continuous ?_ (tube _ _).continuous
  intro z
  obtain ⟨i, t, rfl⟩ := cases_edge ι z
  exact ⟨(t, ⟨i, ()⟩), rfl⟩

/-- Continuity on each edge suffices for joint continuity with a parameter. -/
theorem continuous_family {S : Type} [TopologicalSpace S] [LocallyCompactSpace S]
    [Finite ι] [Nonempty ι] {f : S × Parallel ι → X}
    (h : ∀ i, Continuous fun z : S × I ↦ f (z.1, edge ι i z.2)) : Continuous f := by
  apply (quotientTube ι).continuous_lift_prod_right
  apply (Homeomorph.prodAssoc S I (Labels ι)).isQuotientMap.continuous_iff.mpr
  apply continuous_prod_of_discrete_right.mpr
  rintro ⟨i, ⟨⟩⟩
  exact h i

theorem homotopic [Finite ι] [Nonempty ι] {f g : C(Parallel ι, X)}
    (h : ι → I → I → X)
    (hc : ∀ i, Continuous (fun z : I × I ↦ h i z.1 z.2))
    (h₀ : ∀ s i j, h i s 0 = h j s 0) (h₁ : ∀ s i j, h i s 1 = h j s 1)
    (hf : ∀ i t, h i 0 t = f (edge ι i t)) (hg : ∀ i t, h i 1 t = g (edge ι i t)) :
    f.Homotopic g := by
  let a := Classical.arbitrary ι
  let p (s : I) (i : ι) : Path (h a s 0) (h a s 1) :=
    ⟨⟨h i s, (hc i).comp (continuous_const.prodMk continuous_id)⟩, h₀ s i a, h₁ s i a⟩
  refine ⟨⟨⟨fun z ↦ paths (p z.1) z.2, continuous_family ?_⟩, ?_, ?_⟩⟩
  · intro i
    exact (hc i).congr fun z ↦ (paths_edge (p z.1) i z.2).symm
  · intro z
    obtain ⟨i, t, rfl⟩ := cases_edge ι z
    exact (paths_edge _ i t).trans (hf i t)
  intro z
  obtain ⟨i, t, rfl⟩ := cases_edge ι z
  exact (paths_edge _ i t).trans (hg i t)

/-- Send the two edges of the circle along a pair of paths. -/
def pair (p q : Path x y) : C(Loop, X) := paths fun b ↦ if b then q else p

@[simp] theorem pair_false (p q : Path x y) (t : I) :
    pair p q (edge Bool false t) = p t := paths_edge _ _ _

@[simp] theorem pair_true (p q : Path x y) (t : I) :
    pair p q (edge Bool true t) = q t := paths_edge _ _ _

theorem pair_eq {p q : Path x y} {f : C(Loop, X)}
    (hp : ∀ t, f (edge Bool false t) = p t) (hq : ∀ t, f (edge Bool true t) = q t) :
    f = pair p q := by
  ext z
  obtain ⟨(_ | _), t, rfl⟩ := cases_edge Bool z
  · exact (hp t).trans (pair_false p q t).symm
  exact (hq t).trans (pair_true p q t).symm

end TopologyByExample.CWOctagon.Parallel
