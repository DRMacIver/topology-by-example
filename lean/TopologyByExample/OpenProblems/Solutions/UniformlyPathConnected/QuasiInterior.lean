/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Quasi-interiors and quasi-interior points of maps

For a subset `A` of a topological space `Y`, the *quasi-interior* `qInt A` is the union of all
open sets `U` such that `U \ A` is meagre. It is open, monotone in `A`, and, when `Y` is second
countable, `qInt A \ A` is meagre; when `A` has the property of Baire, `A \ qInt A` is meagre as
well. Homeomorphisms carry quasi-interiors to quasi-interiors.

A map `f : P → Y` is *quasi-interior at `x` relative to `C ⊆ P`* (`IsQIWithin f C x`) if for every
open `U ∋ x` the value `f x` lies in the quasi-interior of `f '' (U ∩ C)`. The notions follow
J. R. Prajs, *Uniformly path connected homogeneous continua*, Topology Proc. 48 (2016) 299–308,
§1, where they are stated for maps defined on a space rather than relative to a subset; working
relative to `C` avoids subtypes.

The main results:

* `exists_isMeagre_of_not_isQIWithin`: if `P` is second countable and the images
  `f '' (U ∩ C)` of open sets have the property of Baire, a single meagre set contains every value
  `f x` at which `f` fails to be quasi-interior relative to `C`;
* `exists_isQIWithin_pair`: the form of Prajs's Theorem 1.2 used later. If the quasi-interiors of
  `f '' (U ∩ C)` and `g '' (V ∩ D)` meet, in a second-countable Baire space, then some common
  value `f x = g y` is attained at points `x ∈ U ∩ C`, `y ∈ V ∩ D` where `f` and `g` are
  quasi-interior;
* `IsQIWithin.transport`: quasi-interiority is carried along a map `ψ` continuous on `C` and a
  homeomorphism `h` of the target with `f' ∘ ψ = h ∘ f` on `C` (this covers Prajs's
  Proposition 2.4).

The proofs of the last three results are the agents' own short Baire-category arguments, not
those of the paper. In particular, Prajs's proof of his Theorem 1.1 rests on Theorem 1.9 of his
*Pseudo-path connected homogeneous continua*, Adv. Math. 273 (2015) 271–286 (which was not read);
`exists_isMeagre_of_not_isQIWithin` makes that theorem unnecessary here. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

section QInt

variable {Y Y' : Type*} [TopologicalSpace Y] [TopologicalSpace Y']

/-- The quasi-interior of `A`: the union of the open sets `U` with `U \ A` meagre. -/
def qInt (A : Set Y) : Set Y :=
  ⋃₀ {U | IsOpen U ∧ IsMeagre (U \ A)}

/-- A point lies in the quasi-interior of `A` iff some open `U ∋ y` has `U \ A` meagre. -/
theorem mem_qInt {A : Set Y} {y : Y} :
    y ∈ qInt A ↔ ∃ U, IsOpen U ∧ IsMeagre (U \ A) ∧ y ∈ U := by
  simp [qInt, and_assoc]

/-- An open set `U` with `U \ A` meagre lies in the quasi-interior of `A`. -/
theorem subset_qInt {A U : Set Y} (hU : IsOpen U) (hUA : IsMeagre (U \ A)) : U ⊆ qInt A :=
  subset_sUnion_of_mem ⟨hU, hUA⟩

/-- The quasi-interior of a set is open. -/
theorem isOpen_qInt (A : Set Y) : IsOpen (qInt A) :=
  isOpen_sUnion fun _ hU => hU.1

/-- The quasi-interior is monotone. -/
theorem qInt_mono {A B : Set Y} (hAB : A ⊆ B) : qInt A ⊆ qInt B :=
  sUnion_subset_sUnion fun _ hU => ⟨hU.1, hU.2.mono (sdiff_subset_sdiff_right hAB)⟩

/-- The quasi-interior of the whole space is the whole space. -/
theorem qInt_univ : qInt (univ : Set Y) = univ :=
  eq_univ_of_univ_subset (subset_qInt isOpen_univ (by simpa using IsMeagre.empty))

/-- The interior of a set lies in its quasi-interior. -/
theorem interior_subset_qInt (A : Set Y) : interior A ⊆ qInt A :=
  subset_qInt isOpen_interior (by simpa [sdiff_eq_empty.2 interior_subset] using IsMeagre.empty)

/-- In a second-countable space, a set covers its quasi-interior up to a meagre set. -/
theorem isMeagre_qInt_diff [SecondCountableTopology Y] (A : Set Y) : IsMeagre (qInt A \ A) := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis Y
  refine (isMeagre_biUnion (I := {B ∈ b | IsMeagre (B \ A)}) (hbc.mono (sep_subset _ _))
    (f := fun B => B \ A) fun B hB => hB.2).mono ?_
  rintro y ⟨hy, hyA⟩
  obtain ⟨U, hU, hUA, hyU⟩ := mem_qInt.1 hy
  obtain ⟨B, hBb, hyB, hBU⟩ := hb.exists_subset_of_mem_open hyU hU
  exact mem_biUnion (x := B) ⟨hBb, hUA.mono (sdiff_subset_sdiff_left hBU)⟩ ⟨hyB, hyA⟩

/-- If `s` and `t` agree up to a meagre set, then `s \ t` is meagre. -/
private theorem isMeagre_diff_of_eventuallyEq {s t : Set Y} (h : s =ᵇ t) : IsMeagre (s \ t) := by
  unfold IsMeagre
  filter_upwards [h] with y hy
  rintro ⟨hs, ht⟩
  exact ht (hy.1 hs)

/-- A set with the property of Baire is contained in its quasi-interior up to a meagre set. -/
theorem isMeagre_diff_qInt {A : Set Y} (hA : BaireMeasurableSet A) : IsMeagre (A \ qInt A) := by
  obtain ⟨V, hV, hAV⟩ := hA.residualEq_isOpen
  have hVq : V ⊆ qInt A := subset_qInt hV (isMeagre_diff_of_eventuallyEq hAV.symm)
  exact (isMeagre_diff_of_eventuallyEq hAV).mono (sdiff_subset_sdiff_right hVq)

/-- A homeomorphism maps the quasi-interior of a set into the quasi-interior of its image. -/
private theorem image_qInt_subset (h : Y ≃ₜ Y') (A : Set Y) : h '' qInt A ⊆ qInt (h '' A) := by
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨U, hU, hUA, hyU⟩ := mem_qInt.1 hy
  refine mem_qInt.2 ⟨h '' U, h.isOpenMap U hU, ?_, mem_image_of_mem h hyU⟩
  rw [← image_sdiff h.injective]
  exact h.isInducing.isMeagre_image hUA

/-- A homeomorphism carries the quasi-interior of a set to the quasi-interior of its image. -/
theorem _root_.Homeomorph.image_qInt (h : Y ≃ₜ Y') (A : Set Y) : h '' qInt A = qInt (h '' A) := by
  refine (image_qInt_subset h A).antisymm ?_
  have h1 := image_qInt_subset h.symm (h '' A)
  have hA : h.symm '' (h '' A) = A := by ext; simp
  rw [hA] at h1
  calc qInt (h '' A) = h '' (h.symm '' qInt (h '' A)) := (h.image_symm_image _).symm
    _ ⊆ h '' qInt A := image_mono h1

end QInt

section QIWithin

variable {P P' R Y : Type*} [TopologicalSpace P] [TopologicalSpace P'] [TopologicalSpace R]
  [TopologicalSpace Y]

/-- `f` is quasi-interior at `x` relative to `C`: for every open `U ∋ x`, the value `f x` lies
in the quasi-interior of `f '' (U ∩ C)`. -/
def IsQIWithin (f : P → Y) (C : Set P) (x : P) : Prop :=
  ∀ U : Set P, IsOpen U → x ∈ U → f x ∈ qInt (f '' (U ∩ C))

/-- If `P` is second countable and `f` maps relatively open subsets of `C` to sets with the
property of Baire, then the values of `f` at the points of `C` where `f` is not quasi-interior
relative to `C` all lie in one meagre set. -/
theorem exists_isMeagre_of_not_isQIWithin [SecondCountableTopology P] {f : P → Y} {C : Set P}
    (hBP : ∀ U, IsOpen U → BaireMeasurableSet (f '' (U ∩ C))) :
    ∃ M : Set Y, IsMeagre M ∧ ∀ x ∈ C, ¬ IsQIWithin f C x → f x ∈ M := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis P
  refine ⟨⋃ B ∈ b, (f '' (B ∩ C) \ qInt (f '' (B ∩ C))),
    isMeagre_biUnion hbc fun B hB => isMeagre_diff_qInt (hBP B (hb.isOpen hB)), ?_⟩
  intro x hxC hx
  simp only [IsQIWithin, not_forall] at hx
  obtain ⟨U, hU, hxU, hfx⟩ := hx
  obtain ⟨B, hBb, hxB, hBU⟩ := hb.exists_subset_of_mem_open hxU hU
  refine mem_biUnion hBb ⟨mem_image_of_mem f ⟨hxB, hxC⟩, fun h => hfx ?_⟩
  exact qInt_mono (image_mono (inter_subset_inter_left C hBU)) h

/-- Prajs's Theorem 1.2, in the form used later (the agents' proof): if the quasi-interiors of
`f '' (U ∩ C)` and `g '' (V ∩ D)` meet in a second-countable Baire space, then some common value
`f x = g y` is attained at points `x ∈ U ∩ C` and `y ∈ V ∩ D` at which `f` and `g` are
quasi-interior relative to `C` and `D`. -/
theorem exists_isQIWithin_pair [BaireSpace Y] [SecondCountableTopology Y]
    [SecondCountableTopology P] [SecondCountableTopology R] {f : P → Y} {g : R → Y}
    {C : Set P} {D : Set R}
    (hf : ∀ U, IsOpen U → BaireMeasurableSet (f '' (U ∩ C)))
    (hg : ∀ V, IsOpen V → BaireMeasurableSet (g '' (V ∩ D)))
    {U : Set P} {V : Set R} (_hU : IsOpen U) (_hV : IsOpen V)
    (hne : (qInt (f '' (U ∩ C)) ∩ qInt (g '' (V ∩ D))).Nonempty) :
    ∃ x ∈ U ∩ C, ∃ y ∈ V ∩ D, f x = g y ∧ IsQIWithin f C x ∧ IsQIWithin g D y := by
  obtain ⟨Mf, hMf, hfM⟩ := exists_isMeagre_of_not_isQIWithin hf
  obtain ⟨Mg, hMg, hgM⟩ := exists_isMeagre_of_not_isQIWithin hg
  set Af := f '' (U ∩ C)
  set Ag := g '' (V ∩ D)
  have hE : IsMeagre ((qInt Af \ Af) ∪ Mf ∪ ((qInt Ag \ Ag) ∪ Mg)) :=
    ((isMeagre_qInt_diff Af).union hMf).union ((isMeagre_qInt_diff Ag).union hMg)
  have hW : ¬ IsMeagre (qInt Af ∩ qInt Ag) :=
    not_isMeagre_of_isOpen ((isOpen_qInt _).inter (isOpen_qInt _)) hne
  obtain ⟨z, ⟨hzf, hzg⟩, hzE⟩ :
      ((qInt Af ∩ qInt Ag) \ ((qInt Af \ Af) ∪ Mf ∪ ((qInt Ag \ Ag) ∪ Mg))).Nonempty := by
    by_contra hcon
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hcon
    exact hW (hE.mono hcon)
  have hzAf : z ∈ Af := by_contra fun h => hzE (Or.inl (Or.inl ⟨hzf, h⟩))
  have hzAg : z ∈ Ag := by_contra fun h => hzE (Or.inr (Or.inl ⟨hzg, h⟩))
  have hzMf : z ∉ Mf := fun h => hzE (Or.inl (Or.inr h))
  have hzMg : z ∉ Mg := fun h => hzE (Or.inr (Or.inr h))
  obtain ⟨x, hx, rfl⟩ := hzAf
  obtain ⟨y, hy, hxy⟩ := hzAg
  exact ⟨x, hx, y, hy, hxy.symm, Classical.byContradiction fun h => hzMf (hfM x hx.2 h),
    Classical.byContradiction fun h => hzMg (hxy ▸ hgM y hy.2 h)⟩

/-- Quasi-interiority is transported along a map `ψ` continuous on `C` and mapping `C` into `C'`,
and a homeomorphism `h` of the target such that `f' ∘ ψ = h ∘ f` on `C`. -/
theorem IsQIWithin.transport {f : P → Y} {f' : P' → Y} {C : Set P} {C' : Set P'} {ψ : P → P'}
    (hψ : ContinuousOn ψ C) (hmaps : Set.MapsTo ψ C C') (h : Y ≃ₜ Y)
    (hcomm : ∀ r ∈ C, f' (ψ r) = h (f r)) {x : P} (hx : x ∈ C) (hq : IsQIWithin f C x) :
    IsQIWithin f' C' (ψ x) := by
  intro U' hU' hxU'
  obtain ⟨U, hU, hUeq⟩ := continuousOn_iff'.1 hψ U' hU'
  have hxU : x ∈ U := ((hUeq ▸ ⟨hxU', hx⟩ : x ∈ U ∩ C)).1
  have h1 : h (f x) ∈ qInt (h '' (f '' (U ∩ C))) := by
    rw [← h.image_qInt]
    exact mem_image_of_mem h (hq U hU hxU)
  have hsub : h '' (f '' (U ∩ C)) ⊆ f' '' (U' ∩ C') := by
    rintro _ ⟨_, ⟨r, hr, rfl⟩, rfl⟩
    have hr' : r ∈ ψ ⁻¹' U' ∩ C := hUeq ▸ hr
    exact ⟨ψ r, ⟨hr'.1, hmaps hr'.2⟩, hcomm r hr'.2⟩
  rw [hcomm x hx]
  exact qInt_mono hsub h1

end QIWithin

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected
