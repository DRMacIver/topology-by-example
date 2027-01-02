/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Lifting
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Closed maps and finite fibres

All five α-properties descend along closed continuous surjections from
Hausdorff spaces with finite fibres. Four ascend. Bounded fibre sizes
suffice even for the remaining case α₁.₅, by splitting the projection
into finitely many injective pieces near the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

open Fibres

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    {k : Kind} {x : X} {y : Y}

private theorem on_image (h : Selects k x) (hf : Continuous f) (hc : IsClosedMap f)
    {D : Set X} (hd : IsClosed D) (hx : ∀ z ∈ D, f z = f x → z = x) (he : f x = y)
    (hy : y ∈ f '' D) : Selects k (⟨y, hy⟩ : f '' D) := by
  choose g hg hfg using fun z : f '' D ↦ z.property
  have hi : Injective g := fun a b h' ↦
    Subtype.ext ((hfg a).symm.trans ((congrArg f h').trans (hfg b)))
  refine h.restrict hi fun T ↦ ?_
  have hm : f '' (g '' T) = Subtype.val '' T := by
    rw [image_image, show (fun z ↦ f (g z)) = Subtype.val from funext hfg]
  rw [← converges_image_iff IsEmbedding.subtypeVal (x := f x)
    (y := (⟨y, hy⟩ : f '' D)) he.symm T, ← hm]
  refine ⟨fun h' ↦ h'.map hf, reflects hc hd hx (image_subset_iff.mpr fun z _ ↦ hg z) ?_⟩
  intro b
  apply Set.Subsingleton.finite
  rintro _ ⟨⟨u, _, rfl⟩, hu⟩ _ ⟨⟨v, _, rfl⟩, hv⟩
  have huv : f (g u) = f (g v) := (show f (g u) = b from hu).trans (Eq.symm hv)
  exact congrArg g (Subtype.ext ((hfg u).symm.trans (huv.trans (hfg v))))

/-- At a point with finite fibre in a closed image, any one of the five
selection properties follows from its validity at the preimages. No
finiteness of other fibres is required. -/
theorem selects_of_finite_fibre [T2Space X] (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Surjective f) (hy : (f ⁻¹' {y}).Finite) (h : ∀ z, f z = y → Selects k z) :
    Selects k y := by
  let I := f ⁻¹' {y}
  have : Finite I := hy
  choose D hd hD hx using fun i : I ↦ isolate (f := f) i.val (by
    rw [show f i.val = y from i.property]
    exact hy)
  have hm (i : I) : y ∈ f '' D i := ⟨_, mem_of_mem_nhds (hd i), i.property⟩
  refine Selects.of_finite_cover (E := fun i ↦ f '' D i) hm ?_ fun i ↦
    on_image (h i.val i.property) hf hc (hD i) (hx i) i.property (hm i)
  let U := ⋃ i, interior (D i)
  have ho : IsOpen U := isOpen_iUnion fun _ ↦ isOpen_interior
  have hn : y ∉ f '' Uᶜ := by
    rintro ⟨z, hz, he⟩
    exact hz (mem_iUnion.mpr ⟨⟨z, he⟩, mem_interior_iff_mem_nhds.mpr (hd ⟨z, he⟩)⟩)
  refine mem_of_superset ((hc _ ho.isClosed_compl).isOpen_compl.mem_nhds hn) ?_
  intro b hb
  obtain ⟨z, rfl⟩ := hs b
  have hz : z ∈ U := by_contra fun h' ↦ hb ⟨z, h', rfl⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hz
  exact mem_iUnion.mpr ⟨i, z, interior_subset hi, rfl⟩

/-- All five properties descend through closed continuous finite-to-one
surjections from Hausdorff spaces. -/
theorem of_finite_to_one [T2Space X] (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Surjective f) (hfin : ∀ y, (f ⁻¹' {y}).Finite) (h : Space k X) : Space k Y :=
  ⟨fun y ↦ selects_of_finite_fibre hf hc hs (hfin y) fun z _ ↦ h.out z⟩

private theorem on_preimage (h : Selects k (f x)) (hf : Continuous f) (hc : IsClosedMap f)
    (hfin : ∀ y, (f ⁻¹' {y}).Finite) {D E : Set X} (hd : IsClosed D)
    (hx : ∀ z ∈ D, f z = f x → z = x) (he : E ⊆ D) (hm : x ∈ E)
    (hi : k = .half → InjOn f E) : Selects k (⟨x, hm⟩ : E) := by
  let g : E → Y := f ∘ Subtype.val
  have hconv (T : Set E) : Converges (f x) (g '' T) ↔ Converges (⟨x, hm⟩ : E) T := by
    rw [← converges_image_iff IsEmbedding.subtypeVal (x := x)
      (y := (⟨x, hm⟩ : E)) rfl T, show g '' T = f '' (Subtype.val '' T) by
        rw [image_image]; rfl]
    exact ⟨reflects hc hd hx (image_subset_iff.mpr fun z _ ↦ he z.property)
      (fun y ↦ (hfin y).inter_of_right _), fun h' ↦ h'.map hf⟩
  by_cases hk : k = .half
  · exact h.restrict (f := g) (fun a b h' ↦
      Subtype.ext (hi hk a.property b.property h')) hconv
  exact h.restrict_finite hk (f := g)
    (fun y ↦ (hfin y).preimage (f := (Subtype.val : E → X))
      Subtype.val_injective.injOn) hconv

/-- Except at α₁.₅, the property lifts through a closed continuous
finite-to-one map to a Hausdorff domain. -/
theorem Selects.lift_finite [T2Space X] (h : Selects k (f x)) (hk : k ≠ .half)
    (hf : Continuous f) (hc : IsClosedMap f) (hfin : ∀ y, (f ⁻¹' {y}).Finite) :
    Selects k x := by
  obtain ⟨D, hd, hD, hx⟩ := isolate x (hfin (f x))
  exact .of_neighbourhood hd (on_preimage h hf hc hfin hD hx Subset.rfl _
    (fun he ↦ (hk he).elim))

/-- The four properties other than α₁.₅ are invariant under closed
continuous finite-to-one surjections from Hausdorff spaces. -/
theorem finite_to_one_iff [T2Space X] (hk : k ≠ .half) (hf : Continuous f)
    (hc : IsClosedMap f) (hs : Surjective f) (hfin : ∀ y, (f ⁻¹' {y}).Finite) :
    Space k X ↔ Space k Y :=
  ⟨of_finite_to_one hf hc hs hfin, fun h ↦
    ⟨fun x ↦ Selects.lift_finite (f := f) (x := x) (h.out (f x)) hk hf hc hfin⟩⟩

/-- A finite colouring which separates each fibre permits lifting all
five selection problems, including the one about disjoint rows. -/
theorem Selects.lift_coloured [T2Space X] (h : Selects k (f x)) (hf : Continuous f)
    (hc : IsClosedMap f) {I : Type*} [Finite I] (q : X → I)
    (hq : ∀ a b, f a = f b → q a = q b → a = b) : Selects k x := by
  have hfin (y : Y) : (f ⁻¹' {y}).Finite :=
    Set.Finite.of_injOn (f := q) (fun _ _ ↦ mem_univ _) (fun a ha b hb ↦
      hq a b ((show f a = y from ha).trans (Eq.symm hb))) finite_univ
  obtain ⟨D, hd, hD, hx⟩ := isolate x (hfin (f x))
  let E (i : I) := insert x {z ∈ D | q z = i}
  have hm (i : I) : x ∈ E i := mem_insert _ _
  have he (i : I) : E i ⊆ D := insert_subset (mem_of_mem_nhds hd) (fun _ h' ↦ h'.1)
  refine .of_finite_cover hm (mem_of_superset hd ?_) fun i ↦
    on_preimage h hf hc hfin hD hx (he i) (hm i) ?_
  · exact fun z hz ↦ mem_iUnion.mpr ⟨q z, .inr ⟨hz, rfl⟩⟩
  rintro _ a (rfl | ⟨ha, ha'⟩) b hb hab
  · exact (hx b (he i hb) hab.symm).symm
  rcases hb with rfl | ⟨_, hb'⟩
  · exact hx a ha hab
  exact hq a b hab (ha'.trans hb'.symm)

/-- All five α-properties are invariant under closed continuous
surjections with uniformly bounded finite fibres from Hausdorff spaces. -/
theorem bounded_fibres_iff [T2Space X] (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Surjective f) {m : ℕ} (hb : ∀ y, Nonempty ((f ⁻¹' {y}) ↪ Fin m)) :
    Space k X ↔ Space k Y := by
  let c (y : Y) := (hb y).some
  let q (x : X) := c (f x) ⟨x, rfl⟩
  have hi (a b : X) (he : f a = f b) (h : q a = q b) : a = b := by
    have hl (y : Y) (z : X) (hz : f z = y) : c y ⟨z, hz⟩ = q z := by subst y; rfl
    exact congrArg Subtype.val ((c (f b)).injective ((hl _ a he).trans h))
  have hfin (y : Y) : (f ⁻¹' {y}).Finite :=
    Finite.of_injective (c y) (c y).injective
  exact ⟨of_finite_to_one hf hc hs hfin, fun h ↦
    ⟨fun x ↦ Selects.lift_coloured (f := f) (x := x) (h.out (f x)) hf hc q hi⟩⟩

end TopologyByExample.Alpha
