/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedInitialSegments
public import TopologyByExample.Theorems.TorontoClosureBounds

/-!
# Initial segments of proper closed sets in a Toronto space

When few points lie in the closures of nondense subsets of earlier
points, choose a well-ordered subspace avoiding these closures. The
resulting order transfers to the whole space by a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample

namespace TorontoSpace

open TorontoTraces

universe u

variable {X : Type u} [TopologicalSpace X] [Infinite X]

private theorem fresh_point (ha : ∀ A : Set X, #A < #X → #(attracted A) < #X)
    {A : Set X} (h : #A < #X) :
    ∃ x ∉ A, ∀ B ⊆ A, x ∈ closure B → closure B = Set.univ := by
  have he := mk_compl_of_infinite (A ∪ attracted A)
    ((mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_mk X) h (ha A h)))
  obtain ⟨⟨x, hx⟩⟩ := mk_ne_zero_iff.mp (he.symm ▸ mk_ne_zero X :
    #↥((A ∪ attracted A)ᶜ : Set X) ≠ 0)
  have hn : x ∉ A := fun h ↦ hx (Or.inl h)
  refine ⟨x, hn, fun B hB hc ↦ ?_⟩
  by_contra he
  have heq : Subtype.val '' (Subtype.val ⁻¹' B : Set A) = B :=
    image_preimage_eq_of_subset (by rwa [Subtype.range_val])
  exact hx (Or.inr ⟨hn, Subtype.val ⁻¹' B, by rwa [heq], by rwa [heq]⟩)

private theorem thin (ha : ∀ A : Set X, #A < #X → #(attracted A) < #X) :
    ∃ f : (#X).ord.ToType → X, Function.Injective f ∧
      ∀ i, ∀ B ⊆ f '' Iio i, f i ∈ closure B → closure B = Set.univ := by
  let J := (#X).ord.ToType
  have step (i : J) (prev : ∀ j, j < i → X) :
      ∃ x ∉ range (fun j : Iio i ↦ prev j j.property),
        ∀ B ⊆ range (fun j : Iio i ↦ prev j j.property), x ∈ closure B →
          closure B = Set.univ := by
    have hlt : #(Iio i) < #J := mk_Iio_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
    exact fresh_point ha (mk_range_le.trans_lt (hlt.trans_eq (mk_ord_toType _)))
  let f : J → X := wellFounded_lt.fix fun i prev ↦ (step i prev).choose
  have spec (i : J) : f i ∉ f '' Iio i ∧
      ∀ B ⊆ f '' Iio i, f i ∈ closure B → closure B = Set.univ := by
    have he : f i = (step i (fun j _ ↦ f j)).choose := by
      unfold f
      rw [WellFounded.fix_eq]
    have hr : f '' Iio i = range (f ∘ (Subtype.val : Iio i → J)) := by
      rw [range_comp, Subtype.range_val]
    rw [hr, he]
    exact (step i (fun j _ ↦ f j)).choose_spec
  refine ⟨f, ?_, fun i ↦ (spec i).2⟩
  intro i j he
  by_contra hne
  exact (lt_or_gt_of_ne hne).elim (fun hlt ↦ (spec j).1 ⟨i, hlt, he⟩)
    (fun hlt ↦ (spec i).1 ⟨j, hlt, he.symm⟩)

variable [TorontoSpace X]

/-- A well-order of initial ordinal type with closed initial segments
in each proper closed set, given the bound on closures of nondense subsets. -/
theorem exists_rank_of_small_attracted
    (ha : ∀ A : Set X, #A < #X → #(attracted A) < #X) :
    ∃ r : X ≃ (#X).ord.ToType, HasClosedInitialSegments r := by
  obtain ⟨f, hf, hs⟩ := thin ha
  have hfull : #(range f) = #X := (mk_range_eq f hf).trans (mk_ord_toType _)
  obtain ⟨e⟩ := out (range f) (Cardinal.eq.mp hfull.symm)
  let v := Subtype.val ∘ e
  have hv : IsEmbedding v := IsEmbedding.subtypeVal.comp e.isEmbedding
  let r := e.toEquiv.trans (Equiv.ofInjective f hf).symm
  have hfr (x : X) : f (r x) = v x :=
    congrArg Subtype.val ((Equiv.ofInjective f hf).apply_symm_apply (e x))
  refine ⟨r, fun F hc hn i ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  have hf' : x ∈ F := closure_minimal inter_subset_left hc hx
  refine ⟨hf', show r x < i from ?_⟩
  by_contra! h
  have sub : v '' (F ∩ r ⁻¹' Iio i) ⊆ f '' Iio (r x) := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨r z, lt_of_lt_of_le hz.2 h, hfr z⟩
  rw [hv.closure_eq_preimage_closure_image, mem_preimage, ← hfr] at hx
  have hall := hs (r x) _ sub hx
  apply hn
  apply Set.eq_univ_of_forall
  intro y
  exact closure_minimal inter_subset_left hc (show y ∈ closure (F ∩ r ⁻¹' Iio i) by
    rw [hv.closure_eq_preimage_closure_image, hall]; trivial)

/-- Regularity and a strict gap between the number of subsets of X
and the number of subsets of each smaller set suffice. -/
theorem exists_rank (hi : ¬HasIsolatedPoint X) (hreg : (#X).IsRegular)
    (gap : ∀ A : Set X, #A < #X → (2 : Cardinal) ^ #A < (2 : Cardinal) ^ #X) :
    ∃ r : X ≃ (#X).ord.ToType, HasClosedInitialSegments r :=
  exists_rank_of_small_attracted fun A h ↦ small_attracted hi hreg (gap A h)

/-- Under GCH every infinite Toronto space of regular cardinality with
no isolated points admits the order. -/
theorem exists_rank_gch (hi : ¬HasIsolatedPoint X) (hreg : (#X).IsRegular)
    (hgch : Cardinals.GCH.{u}) :
    ∃ r : X ≃ (#X).ord.ToType, HasClosedInitialSegments r :=
  exists_rank hi hreg fun _ h ↦ gap_gch hgch h

end TorontoSpace

end TopologyByExample
