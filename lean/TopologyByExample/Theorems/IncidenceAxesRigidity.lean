/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.IncidenceAxes
import all TopologyByExample.Spaces.IncidenceTopology
import all TopologyByExample.Theorems.IncidenceNeighbours

/-!
# Rigidity of a direct sum with distinct incidence spaces on the axes

A block determines its coordinate line. Each point on the line shares some
block with all but finitely many points of the original block. A point off the
line can share a block with at most one point of that line.

Consequently a permutation preserving the blocks in both directions carries
each line to a line. On those lines it induces a homeomorphism of the original
incidence spaces. Distinct labels force the direction to stay the same, and
sharp transitivity determines the map on each line from its value at one point.
The finite support condition then propagates the value at the identity everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence.Axes

private theorem block_continuous {A B : Model} (f : A.X ≃ B.X)
    (h : ∀ a, ∃ b, MapsTo f (block A.S a) (block B.S b))
    (k : ∀ b, ∃ a, MapsTo f.symm (block B.S b) (block A.S a)) :
    Continuous f := by
  refine continuous_def.mpr fun U hu ↦ Incidence.isOpen_iff.mpr ⟨?_, ?_⟩
  · rintro ⟨x, hx⟩
    obtain ⟨J, hj, hf⟩ := (Incidence.isOpen_iff.mp hu).1 ⟨f x, hx⟩
    choose g hg using k
    refine ⟨g '' J, hj.image _, (hf.preimage f.injective.injOn).subset ?_⟩
    rintro y ⟨hy, hn⟩
    refine ⟨hy, fun hmem ↦ hn ?_⟩
    obtain ⟨b, hb, hfb⟩ := mem_iUnion₂.mp hmem
    exact mem_iUnion₂.mpr ⟨g b, mem_image_of_mem _ hb, by simpa using hg b hfb⟩
  · intro a x hx ha
    obtain ⟨b, hb⟩ := h a
    have hf := (Incidence.isOpen_iff.mp hu).2 b (f x) hx (hb ha)
    exact (hf.preimage f.injective.injOn).subset fun y hy ↦ ⟨hb hy.1, hy.2⟩

private theorem line_equiv {A B Z : Type} {f : A → Z} {g : B → Z}
    (hf : Function.Injective f) (hg : Function.Injective g) (e : Equiv.Perm Z)
    (h : MapsTo e (range f) (range g)) (k : MapsTo e.symm (range g) (range f)) :
    ∃ u : A ≃ B, ∀ a, e (f a) = g (u a) := by
  choose u hu using fun a ↦ (show ∃ b, g b = e (f a) from h (mem_range_self a))
  have hi : Function.Injective u := fun a b hab ↦
    hf (e.injective ((hu a).symm.trans ((congrArg g hab).trans (hu b))))
  have hs : Function.Surjective u := by
    intro b
    obtain ⟨a, ha⟩ := k (mem_range_self b)
    exact ⟨a, hg ((hu a).trans (e.eq_symm_apply.mp ha))⟩
  exact ⟨Equiv.ofBijective u ⟨hi, hs⟩, fun a ↦ (hu a).symm⟩

variable {I : Type} {M : I → Model}

private def Share (p q : GroupOf M) : Prop := ∃ B ∈ blocks M, p ∈ B ∧ q ∈ B

private theorem off_axis {x : GroupOf M} {i j : I} (hne : i ≠ j)
    (u : (M j).X) : (lineMap x j u).val i = x.val i := by
  change x.val i * (put (M := M) j u.val).val i = _
  rw [put_other hne, mul_one]

private theorem in_line {p q x : GroupOf M} {i : I} (hq : q ∈ range (lineMap x i))
    (h : Share p q) (hne : p.val i ≠ q.val i) : p ∈ range (lineMap x i) := by
  obtain ⟨_, ⟨y, j, a, rfl⟩, ⟨u, _, rfl⟩, ⟨v, _, rfl⟩⟩ := h
  have hij : i = j := by
    by_contra hn
    exact hne ((off_axis hn u).trans (off_axis hn v).symm)
  subst j
  rw [← line_of_mem hq, line_of_mem (mem_range_self (f := lineMap y i) v)]
  exact mem_range_self u

private theorem two_neighbours {p q r x : GroupOf M} {i : I}
    (hq : q ∈ range (lineMap x i)) (hr : r ∈ range (lineMap x i)) (hne : q ≠ r)
    (hpq : Share p q) (hpr : Share p r) : p ∈ range (lineMap x i) := by
  by_cases h₁ : p.val i = q.val i
  · apply in_line hr hpr
    intro h₂
    obtain ⟨u, rfl⟩ := hq
    obtain ⟨v, rfl⟩ := hr
    have he := h₁.symm.trans h₂
    change x.val i * (put (M := M) i u.val).val i =
      x.val i * (put (M := M) i v.val).val i at he
    rw [put_same, put_same] at he
    exact hne (congrArg (lineMap x i) (Point.ext (mul_left_cancel he)))
  exact in_line hq hpq h₁

private theorem maps_line (e : Equiv.Perm (GroupOf M))
    (h : ∀ B, B ∈ blocks M → e '' B ∈ blocks M)
    {x y : GroupOf M} {i j : I} {B : Set (GroupOf M)} (hb : B ∈ blocks M)
    (hs : B ⊆ range (lineMap x i)) (ht : e '' B ⊆ range (lineMap y j)) :
    MapsTo e (range (lineMap x i)) (range (lineMap y j)) := by
  obtain ⟨a, rfl⟩ := block_of_subset hb hs
  rintro _ ⟨p, rfl⟩
  have hf : {q : (M i).X | ¬ ∃ b, p ∈ block (M i).S b ∧ q ∈ block (M i).S b}.Finite :=
    (M i).exceptional p
  obtain ⟨q, hq, r, hr, hne⟩ := ((block_inf (M i).labels a).sdiff hf).nontrivial
  have rel (u : (M i).X) (hu : ¬ ¬ ∃ b, p ∈ block (M i).S b ∧ u ∈ block (M i).S b) :
      Share (e (lineMap x i p)) (e (lineMap x i u)) := by
    obtain ⟨b, hp, hb⟩ := not_not.mp hu
    exact ⟨_, h _ ⟨x, i, b, rfl⟩, mem_image_of_mem _ (mem_image_of_mem _ hp),
      mem_image_of_mem _ (mem_image_of_mem _ hb)⟩
  exact two_neighbours (ht (mem_image_of_mem _ (mem_image_of_mem _ hq.1)))
    (ht (mem_image_of_mem _ (mem_image_of_mem _ hr.1)))
    (e.injective.ne ((lineMap_inj x i).ne hne)) (rel q hq.2) (rel r hr.2)

private theorem chart_maps_block (e : Equiv.Perm (GroupOf M))
    (h : ∀ B, B ∈ blocks M → e '' B ∈ blocks M)
    {x y : GroupOf M} {i j : I} {u : (M i).X ≃ (M j).X}
    (hu : ∀ a, e (lineMap x i a) = lineMap y j (u a)) (b : (M i).G) :
    ∃ c, MapsTo u (block (M i).S b) (block (M j).S c) := by
  have hb : e '' (lineMap x i '' block (M i).S b) ∈ blocks M := h _ ⟨x, i, b, rfl⟩
  have hs : e '' (lineMap x i '' block (M i).S b) ⊆ range (lineMap y j) := by
    rintro _ ⟨_, ⟨a, _, rfl⟩, rfl⟩
    exact ⟨u a, (hu a).symm⟩
  obtain ⟨c, hc⟩ := block_of_subset hb hs
  refine ⟨c, fun a ha ↦ ?_⟩
  have hm := mem_image_of_mem e (mem_image_of_mem (lineMap x i) ha)
  rw [hc, hu] at hm
  exact (lineMap_inj y j).mem_set_image.mp hm

private theorem line_homeomorph (e : Equiv.Perm (GroupOf M))
    (h : ∀ B, B ∈ blocks M ↔ e '' B ∈ blocks M) (x : GroupOf M) (i : I) :
    ∃ (j : I) (f : (M i).X ≃ₜ (M j).X), ∀ a, e (lineMap x i a) = lineMap (e x) j (f a) := by
  have hf (B) := (h B).mp
  have hg (B) (hb : B ∈ blocks M) : e.symm '' B ∈ blocks M := by
    apply (h _).mpr
    simpa using hb
  let B := lineMap x i '' block (M i).S 1
  have hb : B ∈ blocks M := ⟨x, i, 1, rfl⟩
  obtain ⟨y, j, b, he⟩ := hf B hb
  have hs : B ⊆ range (lineMap x i) := image_subset_range _ _
  have ht : e '' B ⊆ range (lineMap y j) := he.symm ▸ image_subset_range _ _
  have hxy := maps_line e hf hb hs ht
  have hyx := maps_line e.symm hg (hf B hb) ht (by simpa using hs)
  have heq := line_of_mem (hxy (self_mem_line x i))
  rw [← heq] at hxy hyx
  obtain ⟨u, hu⟩ := line_equiv (lineMap_inj x i) (lineMap_inj (e x) j) e hxy hyx
  have hv (a : (M j).X) : e.symm (lineMap (e x) j a) = lineMap x i (u.symm a) := by
    apply e.injective
    rw [e.apply_symm_apply, hu, u.apply_symm_apply]
  have hu' := chart_maps_block e hf hu
  have hv' := chart_maps_block e.symm hg hv
  exact ⟨j, ⟨u, block_continuous u hu' hv', block_continuous u.symm hv' hu'⟩, hu⟩

/-- For pairwise nonhomeomorphic axes every permutation preserving the family
of blocks is a single left translation. -/
public theorem translations (M : I → Model)
    (distinct : ∀ i j, ((M i).X ≃ₜ (M j).X) → i = j)
    (e : Equiv.Perm (GroupOf M)) (h : ∀ B, B ∈ blocks M ↔ e '' B ∈ blocks M) :
    ∃ g, ∀ x, e x = g * x := by
  refine ⟨e 1, induction_put (P := fun x ↦ e x = e 1 * x) (mul_one _).symm ?_⟩
  intro x hx i a
  obtain ⟨j, f, hf⟩ := line_homeomorph e h x i
  have hij := distinct i j f
  subst j
  have h1 : f ⟨1⟩ = ⟨1⟩ := by
    apply lineMap_inj (e x) i
    rw [← hf, lineMap_one, lineMap_one]
  change e (lineMap x i ⟨a⟩) = _
  rw [hf, (M i).sharp f h1, hx, lineMap, mul_assoc]

end TopologyByExample.Spaces.Incidence.Axes
