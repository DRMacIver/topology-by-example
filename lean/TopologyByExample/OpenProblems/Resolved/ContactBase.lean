/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactColor
public import TopologyByExample.Spaces.SparseTwin011

/-!
# A topology with large intersections of closures

We use all translates of a three-colour test. Two colours are open. At the third
colour the test imposes no restriction. The closures of any two basic opens
contain all points with this third colour at each of the finitely many tests
in the two basic opens.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

/-- Closures of any two nonempty open sets have infinitely many common points. -/
@[expose] public def Contact (X : Type) [TopologicalSpace X] (D : Set X) : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
    (D ∩ (closure U ∩ closure V)).Infinite

variable {X G : Type} [Group G] [MulAction G X]

/-- A basic neighbourhood fixes the visible colours at finitely many tests. -/
@[expose] public def box (c : X → Color) (x : X) (t : Finset G) : Set X :=
  {y | ∀ g ∈ t, (c (g • x)).1 ≠ 2 → (c (g • y)).1 = (c (g • x)).1}

/-- The initial topology of the translated tests. -/
@[instance_reducible] public def coarse (G : Type) [Group G] [MulAction G X]
    (c : X → Color) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ t : Finset G, box c x t ⊆ U
  isOpen_univ _ _ := ⟨∅, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    classical
    obtain ⟨s, hs⟩ := hu x hx.1
    obtain ⟨t, ht⟩ := hv x hx.2
    exact ⟨s ∪ t, fun _ h ↦
      ⟨hs fun g hg ↦ h g (Finset.mem_union_left _ hg),
       ht fun g hg ↦ h g (Finset.mem_union_right _ hg)⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨s, hs⟩ := h U hu x hxu
    exact ⟨s, hs.trans (subset_sUnion_of_mem hu)⟩

variable {c : X → Color} {D : Set X}

public theorem coarse_open {U : Set X} :
    @IsOpen X (coarse G c) U ↔ ∀ x ∈ U, ∃ t : Finset G, box c x t ⊆ U :=
  Iff.rfl

private theorem open_box (c : X → Color) (x : X) (t : Finset G) :
    @IsOpen X (coarse G c) (box c x t) := by
  refine coarse_open.mpr fun y hy ↦ ⟨t, fun z hz g hg h ↦ ?_⟩
  exact (hz g hg (fun e ↦ h ((hy g hg h).symm.trans e))).trans (hy g hg h)

public theorem coarse_shift (c : X → Color) (g : G) :
    @Continuous X X (coarse G c) (coarse G c) (fun x ↦ g • x) := by
  classical
  rw [continuous_def]
  intro U hu
  refine coarse_open.mpr fun x hx ↦ ?_
  obtain ⟨s, hs⟩ := coarse_open.mp hu (g • x) hx
  refine ⟨s.image (· * g), fun y hy ↦ hs fun a ha ↦ ?_⟩
  simpa only [mul_smul] using hy (a * g) (Finset.mem_image_of_mem _ ha)

/-- Prescribe the colour at a single point. -/
public theorem Rich.color (r : Rich G c D) (i : Color) : ∃ x, c x = i := by
  obtain ⟨x, _, _, hx⟩ := r {1} (fun _ ↦ i) ∅ finite_empty
  exact ⟨x, by simpa using hx 1 (Finset.mem_singleton_self _)⟩

public theorem coarse_t2 (sep : Separates G c) :
    @T2Space X (coarse G c) := by
  refine @T2Space.mk X (coarse G c) fun x y hxy ↦ ?_
  obtain ⟨g, hu, hv⟩ := sep x y hxy
  refine ⟨_, _, open_box c x {g}, open_box c y {g}, fun _ _ _ ↦ rfl,
    fun _ _ _ ↦ rfl, Set.disjoint_left.mpr fun z hz hw ↦ ?_⟩
  have h := hz g (Finset.mem_singleton_self g)
  have h' := hw g (Finset.mem_singleton_self g)
  simp [hu, hv] at h h'
  simp [h] at h'

private theorem star (r : Rich G c D) {x y : X} {t : Finset G}
    (h : ∀ g ∈ t, (c (g • y)).1 = 2) :
    y ∈ @closure X (coarse G c) (box c x t) := by
  classical
  rw [@mem_closure_iff X (coarse G c)]
  intro U hu hy
  obtain ⟨s, hs⟩ := coarse_open.mp hu y hy
  let f (g : G) := if g ∈ t then c (g • x) else c (g • y)
  obtain ⟨z, _, _, hz⟩ := r (s ∪ t) f ∅ finite_empty
  refine ⟨z, hs fun g hg hn ↦ ?_, fun g hg _ ↦ ?_⟩
  · have hgt : g ∉ t := fun ht ↦ hn (h g ht)
    rw [hz g (Finset.mem_union_left _ hg), show f g = _ from ite_eq_right hgt]
  · rw [hz g (Finset.mem_union_right _ hg), show f g = _ from ite_eq_left hg]

public theorem coarse_contact (r : Rich G c D) : @Contact X (coarse G c) D := by
  classical
  rintro U V hu hv ⟨x, hx⟩ ⟨y, hy⟩ hfin
  obtain ⟨s, hs⟩ := coarse_open.mp hu x hx
  obtain ⟨t, ht⟩ := coarse_open.mp hv y hy
  obtain ⟨z, hzD, hz, he⟩ := r (s ∪ t) (fun _ ↦ (2, 0)) _ hfin
  let := coarse G c
  apply hz
  exact ⟨hzD, closure_mono hs (star r fun g hg ↦
    congrArg Prod.fst (he g (Finset.mem_union_left _ hg))),
    closure_mono ht (star r fun g hg ↦
      congrArg Prod.fst (he g (Finset.mem_union_right _ hg)))⟩

/-- Contact can be witnessed outside the fixed set of any nonidentity element.
Two unequal marker colours force movement without changing the first colours. -/
public theorem coarse_moved (r : Rich G c D) (g : G) (hg : g ≠ 1) :
    @Contact X (coarse G c) {x | g • x ≠ x} := by
  classical
  rintro U V hu hv ⟨x, hx⟩ ⟨y, hy⟩ hfin
  obtain ⟨s, hs⟩ := coarse_open.mp hu x hx
  obtain ⟨t, ht⟩ := coarse_open.mp hv y hy
  let f (a : G) : Color := (2, if a = 1 then 0 else 1)
  obtain ⟨z, _, hz, he⟩ := r (insert g (insert 1 (s ∪ t))) f _ hfin
  let := coarse G c
  apply hz
  have h (a : G) (ha : a ∈ s ∪ t) : (c (a • z)).1 = 2 :=
    congrArg Prod.fst (he a (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem ha)))
  refine ⟨?_, closure_mono hs (star r fun a ha ↦ h a (Finset.mem_union_left _ ha)),
    closure_mono ht (star r fun a ha ↦ h a (Finset.mem_union_right _ ha))⟩
  intro e
  have h1 := he 1 (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
  have h2 := he g (Finset.mem_insert_self _ _)
  rw [e, ← one_smul G z, h1] at h2
  simp [f, hg] at h2

end TopologyByExample.OpenProblems.Resolved.ContactRigid
