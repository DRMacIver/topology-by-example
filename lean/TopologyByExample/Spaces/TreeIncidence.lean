/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.Spaces.IncidenceEmbed
public import TopologyByExample.Theorems.SparseTwin012

/-!
# A compact topology on finitely supported tuples indexed by a binary tree

Make a proper subset closed if it is closed in the ambient product and all its
points are supported on the union of finitely many branches. This makes the
space compact. Indeed, every such closed set is compact in the product, and
the new topology on it is coarser. Every two nonempty open sets meet, since
there are always unused coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable {M : ℕ → Model}

/-- One common finite family of branches supports the entire set. -/
def Limited (A : Set (GroupOf M)) : Prop :=
  ∃ S : Set ℕ, Tree.Small S ∧ ∀ x ∈ A, ∀ i ∉ S, x.val i = 1

theorem Limited.mono {A B : Set (GroupOf M)} (h : Limited A) (hs : B ⊆ A) : Limited B := by
  obtain ⟨S, hS, h⟩ := h
  exact ⟨S, hS, fun x hx ↦ h x (hs hx)⟩

theorem Limited.union {A B : Set (GroupOf M)} (h : Limited A) (k : Limited B) :
    Limited (A ∪ B) := by
  obtain ⟨S, hS, h⟩ := h
  obtain ⟨T, hT, k⟩ := k
  refine ⟨S ∪ T, hS.union hT, ?_⟩
  rintro x (hx|hx) i hi
  · exact h x hx i (fun he ↦ hi (.inl he))
  · exact k x hx i (fun he ↦ hi (.inr he))

theorem limited_singleton (x : GroupOf M) : Limited {x} := by
  refine ⟨{i | x.val i ≠ 1}, Tree.small_finite x.property, ?_⟩
  rintro _ rfl i hi
  exact not_not.mp hi

theorem Limited.ne_univ {A : Set (GroupOf M)} (h : Limited A) : A ≠ univ := by
  obtain ⟨S, hS, h⟩ := h
  rintro rfl
  apply hS.ne_univ
  apply eq_univ_of_forall
  intro i
  obtain ⟨a, ha⟩ := exists_ne (1 : (M i).G)
  by_contra hi
  exact ha ((put_same (M := M) i _).symm.trans (h (put i a) trivial i hi))

variable (M)

/-- Only the ambient closed sets supported on finitely many paths remain
closed, together with the whole space. -/
scoped instance topology : TopologicalSpace (GroupOf M) where
  IsOpen U := U.Nonempty → Limited Uᶜ ∧ IsClosed (embed M '' Uᶜ)
  isOpen_univ := by
    intro _
    rw [compl_univ, image_empty]
    exact ⟨(limited_singleton (1 : GroupOf M)).mono (empty_subset _), isClosed_empty⟩
  isOpen_inter U V hu hv := by
    rintro ⟨x, hx, hy⟩
    obtain ⟨a, b⟩ := hu ⟨x, hx⟩
    obtain ⟨c, d⟩ := hv ⟨x, hy⟩
    rw [compl_inter, image_union]
    exact ⟨a.union c, b.union d⟩
  isOpen_sUnion S h := by
    rintro ⟨x, hx⟩
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨a, b⟩ := h U hu ⟨x, hx⟩
    refine ⟨a.mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu)), ?_⟩
    let T := {V ∈ S | V.Nonempty}
    have he : embed M '' (⋃₀ S)ᶜ = ⋂ V ∈ T, embed M '' Vᶜ := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact mem_iInter₂.mpr fun V hv ↦ ⟨z, fun he ↦ hz (mem_sUnion.mpr ⟨V, hv.1, he⟩), rfl⟩
      intro hy
      obtain ⟨z, _, rfl⟩ := mem_iInter₂.mp hy U ⟨hu, x, hx⟩
      refine ⟨z, ?_, rfl⟩
      intro hz
      obtain ⟨V, hv, hz⟩ := mem_sUnion.mp hz
      obtain ⟨w, hw, he⟩ := mem_iInter₂.mp hy V ⟨hv, z, hz⟩
      exact hw ((embed_injective M he).symm ▸ hz)
    rw [he]
    exact isClosed_biInter fun V hv ↦ (h V hv.1 hv.2).2

theorem closed_of_limited {A : Set (GroupOf M)} (ha : Limited A)
    (hc : IsClosed (embed M '' A)) : IsClosed A := by
  rw [← isOpen_compl_iff]
  intro _
  rw [compl_compl]
  exact ⟨ha, hc⟩

theorem proper_closed {A : Set (GroupOf M)} (ha : IsClosed A) (hn : A ≠ univ) :
    Limited A ∧ IsClosed (embed M '' A) := by
  have h := ha.isOpen_compl (nonempty_compl.mpr hn)
  rwa [compl_compl] at h

scoped instance t1 : T1Space (GroupOf M) where
  t1 x := closed_of_limited M (limited_singleton x) (by
    rw [image_singleton]
    exact isClosed_singleton)

scoped instance hyper : PreirreducibleSpace (GroupOf M) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨z, hz⟩ := nonempty_compl.mpr (((hu ⟨x, hx⟩).1.union (hv ⟨y, hy⟩).1).ne_univ)
    rw [← compl_inter, compl_compl] at hz
    exact ⟨z, trivial, hz⟩

private theorem compact_of_image {A : Set (GroupOf M)} (hc : IsClosed (embed M '' A)) :
    IsCompact A := by
  classical
  have : ∀ i, CompactSpace (M i).X := by
    intro i
    have : NoetherianSpace (M i).X := noetherian
    infer_instance
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  let V := fun i ↦ (embed M '' (U i)ᶜ)ᶜ
  let J := {i | (U i).Nonempty}
  have hv (i : J) : IsOpen (V i.val) := ((ho i.val i.property).2).isOpen_compl
  have hs : embed M '' A ⊆ ⋃ i : J, V i.val := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hx)
    refine mem_iUnion.mpr ⟨⟨j, x, hj⟩, ?_⟩
    rintro ⟨w, hw, he⟩
    exact hw ((embed_injective M he).symm ▸ hj)
  obtain ⟨s, hs⟩ := hc.isCompact.elim_finite_subcover _ hv hs
  refine ⟨s.image Subtype.val, fun x hx ↦ ?_⟩
  obtain ⟨j, hj, hv⟩ := mem_iUnion₂.mp (hs (mem_image_of_mem _ hx))
  exact mem_iUnion₂.mpr ⟨j.val, Finset.mem_image_of_mem _ hj,
    by_contra fun hn ↦ hv (mem_image_of_mem _ hn)⟩

/-- A subset is compact as soon as its intersection with every proper closed
set is compact. It suffices to remove the first nonempty member of any cover. -/
theorem compact_of_inter (A : Set (GroupOf M))
    (h : ∀ B : Set (GroupOf M), IsClosed B → B ≠ univ → IsCompact (A ∩ B)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  have hn : (U i)ᶜ ≠ univ := fun he ↦ (show x ∈ (U i)ᶜ by rw [he]; trivial) hi
  obtain ⟨s, hs⟩ := (h _ (ho i).isClosed_compl hn).elim_finite_subcover U ho
    (inter_subset_left.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h'⟩

scoped instance compact : CompactSpace (GroupOf M) where
  isCompact_univ := compact_of_inter M _ fun B hb hn ↦ by
    rw [univ_inter]
    exact compact_of_image M (proper_closed M hb hn).2

theorem notT2 : ¬ T2Space (GroupOf M) := by
  have : Nontrivial (GroupOf M) := by
    obtain ⟨a, ha⟩ := exists_ne (1 : (M 0).G)
    exact ⟨put 0 a, 1, fun he ↦ ha (put_inj (M := M) 0 (he.trans (put_one 0).symm))⟩
  intro ht
  obtain ⟨a, b, h⟩ := exists_pair_ne (GroupOf M)
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation h
  obtain ⟨x, _, hx, hy⟩ := PreirreducibleSpace.isPreirreducible_univ U V hu hv
    ⟨a, trivial, ha⟩ ⟨b, trivial, hb⟩
  exact disjoint_left.mp hd hx hy

end TopologyByExample.Spaces.Incidence.BoundedAxes
