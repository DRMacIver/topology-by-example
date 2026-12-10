/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Generic points of images of products

A point `z` is *generic* for a set `S` if `closure S = closure {z}`; equivalently, an open set
contains `z` exactly when it meets `S` (`isGen_iff_closure_eq`). For a class `C` of spaces, a set
`S ⊆ X` has the *`C`-image property* if for every continuous map `f` from `X` into a member of `C`
the image `f '' S` has a generic point. The class has *directed generics* if every nonempty
directed set (in the specialization order) of a member of `C` has a generic point.

## Main results

* `directedGenerics_wellFiltered`: well-filtered spaces have directed generics (no `T₀` needed).
* `directedGenerics_monotoneConvergence`: so do `d`-spaces.
* `hasImageProp_image2_update`: replacing one coordinate of the points of a set with the
  `C`-image property by the points of another such set gives a set with the `C`-image property.
* `hasImageProp_pi`: if `C` has directed generics, a product `Set.pi univ A` of nonempty sets with
  the `C`-image property has the `C`-image property.

These lemmas are used to answer Questions 5.24 and 7.16 of Xu and Zhao, *Some open problems on
well-filtered spaces and sober spaces*, arXiv:2005.00539 (read directly), in
`TopologyByExample.OpenProblems.Solutions.TbeOp3866` and
`TopologyByExample.OpenProblems.Solutions.TbeOp2270`. For finitely many factors, products of
well-filtered determined spaces are well-filtered determined by Xu, Shen, Xi and Zhao,
*On `T₀` spaces determined by well-filtered spaces*, arXiv:1909.09303, Theorem 6.30 (read
directly); the argument here for arbitrary products, through the directed family of generic points
of the finite-coordinate sets `boxSet`, is different. It was proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) and checked by the agents and by Lean; no published source for it was read.
Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.GenericPoints

open Set Function Topology TopologyByExample.OpenProblems

section Generic

variable {Y : Type*} [TopologicalSpace Y]

/-- `z` is a *generic point* of `S`: an open set contains `z` exactly when it meets `S`. -/
def IsGen (z : Y) (S : Set Y) : Prop :=
  ∀ V : Set Y, IsOpen V → (z ∈ V ↔ (S ∩ V).Nonempty)

/-- In terms of the specialization order, `x ∈ closure {z}` says that every open set containing
`x` contains `z`. -/
theorem mem_closure_singleton_iff {x z : Y} :
    x ∈ closure ({z} : Set Y) ↔ ∀ V : Set Y, IsOpen V → x ∈ V → z ∈ V := by
  rw [← specializes_iff_mem_closure, specializes_iff_forall_open]

/-- The specialization order is transitive. -/
theorem mem_closure_singleton_trans {x y z : Y} (hxy : x ∈ closure ({y} : Set Y))
    (hyz : y ∈ closure ({z} : Set Y)) : x ∈ closure ({z} : Set Y) := by
  rw [← specializes_iff_mem_closure] at *
  exact hyz.trans hxy

/-- `z` is generic for `S` iff `closure S = closure {z}`. -/
theorem isGen_iff_closure_eq {z : Y} {S : Set Y} : IsGen z S ↔ closure S = closure {z} := by
  constructor
  · intro h
    apply Subset.antisymm
    · refine closure_minimal (fun x hx => mem_closure_singleton_iff.2 fun V hV hxV => ?_)
        isClosed_closure
      exact (h V hV).2 ⟨x, hx, hxV⟩
    · refine closure_minimal (singleton_subset_iff.2 (mem_closure_iff.2 fun V hV hzV => ?_))
        isClosed_closure
      rw [inter_comm]
      exact (h V hV).1 hzV
  · intro h V hV
    constructor
    · intro hzV
      have hz : z ∈ closure S := h ▸ subset_closure rfl
      rw [inter_comm]
      exact mem_closure_iff.1 hz V hV hzV
    · rintro ⟨x, hxS, hxV⟩
      have hx : x ∈ closure ({z} : Set Y) := h ▸ subset_closure hxS
      exact mem_closure_singleton_iff.1 hx V hV hxV

/-- Generic points of nested sets are ordered by specialization. -/
theorem IsGen.mem_closure_of_subset {z z' : Y} {S S' : Set Y} (h : IsGen z S) (h' : IsGen z' S')
    (hSS' : S ⊆ S') : z ∈ closure ({z'} : Set Y) :=
  mem_closure_singleton_iff.2 fun V hV hzV =>
    (h' V hV).2 (((h V hV).1 hzV).mono (inter_subset_inter_left V hSS'))

/-- Two generic points of the same set are inseparable. -/
theorem IsGen.inseparable {z z' : Y} {S : Set Y} (h : IsGen z S) (h' : IsGen z' S) :
    Inseparable z z' :=
  inseparable_iff_forall_isOpen.2 fun V hV => (h V hV).trans (h' V hV).symm

/-- In a `T₀` space a set has at most one generic point. -/
theorem IsGen.eq [T0Space Y] {z z' : Y} {S : Set Y} (h : IsGen z S) (h' : IsGen z' S) :
    z = z' :=
  (h.inseparable h').eq

/-- A point is generic for its singleton. -/
theorem isGen_singleton (z : Y) : IsGen z {z} := fun _ _ =>
  ⟨fun h => ⟨z, rfl, h⟩, fun ⟨_, hx, hV⟩ => hx ▸ hV⟩

end Generic

/-- A set `S ⊆ X` has the *`C`-image property* if for every continuous map `f` from `X` into a
space of the class `C`, the image `f '' S` has a generic point. -/
def HasImageProp (C : ∀ Y : Type, TopologicalSpace Y → Prop) {X : Type} [TopologicalSpace X]
    (S : Set X) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], C Y ‹_› → ∀ f : X → Y, Continuous f →
    ∃ z : Y, IsGen z (f '' S)

/-- A class `C` of spaces has *directed generics* if in every member of `C` each nonempty set,
directed in the specialization order, has a generic point. -/
def DirectedGenerics (C : ∀ Y : Type, TopologicalSpace Y → Prop) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], C Y ‹_› → ∀ D : Set Y, D.Nonempty →
    (∀ x ∈ D, ∀ y ∈ D, ∃ z ∈ D, x ∈ closure ({z} : Set Y) ∧ y ∈ closure ({z} : Set Y)) →
    ∃ w : Y, IsGen w D

section Lemma1

variable {Y : Type*} [TopologicalSpace Y]

/-- The upper set `{z | d ≤ z}` of a point in the specialization order. -/
def upSet (d : Y) : Set Y := {z | d ∈ closure ({z} : Set Y)}

/-- A point lies in its own upper set. -/
theorem mem_upSet_self (d : Y) : d ∈ upSet d := subset_closure rfl

/-- An open set containing `d` contains `upSet d`. -/
theorem upSet_subset_of_isOpen {d : Y} {V : Set Y} (hV : IsOpen V) (hd : d ∈ V) :
    upSet d ⊆ V := fun _ hz => mem_closure_singleton_iff.1 hz V hV hd

/-- The upper set of a point is compact. -/
theorem isCompact_upSet (d : Y) : IsCompact (upSet d) := by
  refine isCompact_of_finite_subcover fun U hU hcov => ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_upSet_self d))
  exact ⟨{i}, by simpa using upSet_subset_of_isOpen (hU i) hi⟩

/-- The upper set of a point is saturated. -/
theorem isSaturatedSet_upSet (d : Y) : IsSaturatedSet (upSet d) := by
  refine Subset.antisymm (fun z hz => mem_sInter.2 fun V hV => hV.2 hz) fun z hz => ?_
  refine mem_closure_singleton_iff.2 fun V hV hdV => ?_
  exact mem_sInter.1 hz V ⟨hV, upSet_subset_of_isOpen hV hdV⟩

end Lemma1

/-- **Lemma 1.** Well-filtered spaces have directed generics (without assuming `T₀`). -/
theorem directedGenerics_wellFiltered :
    DirectedGenerics (fun Y t => @IsWellFilteredSpace Y t) := by
  intro Y _ hY D hDne hD
  have key : (⋂₀ (upSet '' D) ∩ closure D).Nonempty := by
    by_contra hcon
    obtain ⟨K, ⟨d, hd, rfl⟩, hK⟩ := hY (upSet '' D) (closure D)ᶜ (hDne.image _)
      isClosed_closure.isOpen_compl
      (by rintro _ ⟨d, -, rfl⟩; exact ⟨isCompact_upSet d, isSaturatedSet_upSet d⟩)
      (by
        rintro _ ⟨d₁, hd₁, rfl⟩ _ ⟨d₂, hd₂, rfl⟩
        obtain ⟨d₃, hd₃, h₁, h₂⟩ := hD d₁ hd₁ d₂ hd₂
        exact ⟨upSet d₃, ⟨d₃, hd₃, rfl⟩, fun z hz =>
          ⟨mem_closure_singleton_trans h₁ hz, mem_closure_singleton_trans h₂ hz⟩⟩)
      (fun x hx hxD => hcon ⟨x, hx, hxD⟩)
    exact hK (mem_upSet_self d) (subset_closure hd)
  obtain ⟨z, hz, hzD⟩ := key
  refine ⟨z, isGen_iff_closure_eq.2 (Subset.antisymm ?_ ?_)⟩
  · exact closure_minimal (fun d hd => mem_sInter.1 hz _ ⟨d, hd, rfl⟩) isClosed_closure
  · exact closure_minimal (singleton_subset_iff.2 hzD) isClosed_closure

/-- `d`-spaces have directed generics: the supremum is generic. -/
theorem directedGenerics_monotoneConvergence :
    DirectedGenerics (fun Y t => @IsMonotoneConvergenceSpace Y t) := by
  intro Y _ hY D hDne hD
  obtain ⟨s, hub, -, hconv⟩ := hY.2 D hDne hD
  refine ⟨s, fun V hV => ⟨fun hs => hconv V hV hs, ?_⟩⟩
  rintro ⟨x, hxD, hxV⟩
  exact mem_closure_singleton_iff.1 (hub x hxD) V hV hxV

section Products

variable {ι : Type} {X : ι → Type}

/-- **Lemma 2.** Updating coordinate `j` of the points of a set with the `C`-image property by
the points of a set with the `C`-image property gives a set with the `C`-image property. -/
theorem hasImageProp_image2_update [∀ i, TopologicalSpace (X i)] [DecidableEq ι]
    {C : ∀ Y : Type, TopologicalSpace Y → Prop}
    {S : Set (∀ i, X i)} (hS : HasImageProp C S) (j : ι) {A : Set (X j)}
    (hA : HasImageProp C A) : HasImageProp C (image2 (fun x t => update x j t) S A) := by
  intro Y _ hY f hf
  have hgen : ∀ x : ∀ i, X i, ∃ z : Y, IsGen z ((fun t => f (update x j t)) '' A) := fun x =>
    hA Y hY _ (hf.comp (continuous_const.update j continuous_id))
  choose g hg using hgen
  have hgV : ∀ V : Set Y, IsOpen V → ∀ x, (g x ∈ V ↔ ∃ t ∈ A, f (update x j t) ∈ V) := by
    intro V hV x
    rw [hg x V hV]
    simp [Set.Nonempty]
  have hgc : Continuous g := by
    refine continuous_def.2 fun V hV => ?_
    have : g ⁻¹' V = ⋃ t ∈ A, (fun x => f (update x j t)) ⁻¹' V := by
      ext x
      simp [hgV V hV x]
    rw [this]
    exact isOpen_biUnion fun t _ =>
      hV.preimage (hf.comp (continuous_id.update j continuous_const))
  obtain ⟨z, hz⟩ := hS Y hY g hgc
  refine ⟨z, fun V hV => ?_⟩
  rw [hz V hV]
  simp only [Set.Nonempty, mem_inter_iff, mem_image, exists_exists_and_eq_and, hgV V hV,
    mem_image2]
  constructor
  · rintro ⟨x, hx, t, ht, hft⟩
    exact ⟨_, ⟨x, hx, t, ht, rfl⟩, hft⟩
  · rintro ⟨_, ⟨x, hx, t, ht, rfl⟩, hft⟩
    exact ⟨x, hx, t, ht, hft⟩

/-- The set of points that lie in `A i` for `i ∈ J` and agree with `a` off `J`. -/
def boxSet (A : ∀ i, Set (X i)) (a : ∀ i, X i) (J : Finset ι) : Set (∀ i, X i) :=
  {x | ∀ i, (i ∈ J → x i ∈ A i) ∧ (i ∉ J → x i = a i)}

/-- With no free coordinates, `boxSet` is the singleton of the base point. -/
theorem boxSet_empty (A : ∀ i, Set (X i)) (a : ∀ i, X i) : boxSet A a ∅ = {a} := by
  ext x
  refine ⟨fun hx => funext fun i => (hx i).2 (Finset.notMem_empty i), ?_⟩
  rintro rfl i
  exact ⟨fun h => absurd h (Finset.notMem_empty i), fun _ => rfl⟩

/-- Freeing one more coordinate is the one-coordinate update of Lemma 2. -/
theorem boxSet_insert [DecidableEq ι] (A : ∀ i, Set (X i)) {a : ∀ i, X i}
    {j : ι} {J : Finset ι} (hj : j ∉ J) :
    boxSet A a (insert j J) = image2 (fun x t => update x j t) (boxSet A a J) (A j) := by
  ext y
  constructor
  · intro hy
    refine ⟨update y j (a j), fun i => ?_, y j, (hy j).1 (Finset.mem_insert_self j J), ?_⟩
    · rcases eq_or_ne i j with rfl | hij
      · simp [hj]
      · simp only [update_of_ne hij]
        exact ⟨fun hi => (hy i).1 (Finset.mem_insert_of_mem hi),
          fun hi => (hy i).2 (by simp [hij, hi])⟩
    · simp
  · rintro ⟨x, hx, t, ht, rfl⟩ i
    rcases eq_or_ne i j with rfl | hij
    · simp [ht]
    · simp only [update_of_ne hij, Finset.mem_insert, hij, false_or]
      exact hx i

/-- `boxSet` is monotone in the set of free coordinates. -/
theorem boxSet_mono (A : ∀ i, Set (X i)) {a : ∀ i, X i} (ha : ∀ i, a i ∈ A i)
    {J K : Finset ι} (hJK : J ⊆ K) : boxSet A a J ⊆ boxSet A a K := by
  intro x hx i
  refine ⟨fun hi => ?_, fun hi => (hx i).2 fun h => hi (hJK h)⟩
  by_cases hiJ : i ∈ J
  · exact (hx i).1 hiJ
  · exact (hx i).2 hiJ ▸ ha i

/-- Every `boxSet` lies in the product `Set.pi univ A`. -/
theorem boxSet_subset_pi (A : ∀ i, Set (X i)) {a : ∀ i, X i} (ha : ∀ i, a i ∈ A i)
    (J : Finset ι) : boxSet A a J ⊆ pi univ A := by
  intro x hx i _
  by_cases hiJ : i ∈ J
  · exact (hx i).1 hiJ
  · exact (hx i).2 hiJ ▸ ha i

/-- **Lemma 3.** If `C` has directed generics, a product of nonempty sets with the `C`-image
property has the `C`-image property. -/
theorem hasImageProp_pi [∀ i, TopologicalSpace (X i)] {C : ∀ Y : Type, TopologicalSpace Y → Prop}
    (hC : DirectedGenerics C)
    {A : ∀ i, Set (X i)} (hne : ∀ i, (A i).Nonempty) (hA : ∀ i, HasImageProp C (A i)) :
    HasImageProp C (pi univ A) := by
  classical
  choose a ha using hne
  have hE : ∀ J : Finset ι, HasImageProp C (boxSet A a J) := by
    intro J
    induction J using Finset.induction_on with
    | empty =>
      rw [boxSet_empty]
      intro Y _ _ f _
      exact ⟨f a, by simpa using isGen_singleton (f a)⟩
    | insert j J hj ih =>
      rw [boxSet_insert A hj]
      exact hasImageProp_image2_update ih j (hA j)
  intro Y _ hY f hf
  choose w hw using fun J => hE J Y hY f hf
  obtain ⟨z, hz⟩ := hC Y hY (range w) (range_nonempty w) (by
    rintro _ ⟨J, rfl⟩ _ ⟨K, rfl⟩
    exact ⟨w (J ∪ K), mem_range_self _,
      (hw J).mem_closure_of_subset (hw (J ∪ K))
        (image_mono (boxSet_mono A ha Finset.subset_union_left)),
      (hw K).mem_closure_of_subset (hw (J ∪ K))
        (image_mono (boxSet_mono A ha Finset.subset_union_right))⟩)
  refine ⟨z, fun V hV => ?_⟩
  rw [hz V hV]
  constructor
  · rintro ⟨_, ⟨J, rfl⟩, hJ⟩
    exact ((hw J V hV).1 hJ).mono
      (inter_subset_inter_left V (image_mono (boxSet_subset_pi A ha J)))
  · rintro ⟨_, ⟨x, hx, rfl⟩, hxV⟩
    obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 (hV.preimage hf) x hxV
    let y : ∀ i, X i := fun i => if i ∈ I then x i else a i
    have hyE : y ∈ boxSet A a I := fun i => by
      by_cases hi : i ∈ I
      · simpa [y, hi] using hx i (mem_univ i)
      · simp [y, hi]
    have hyu : y ∈ (I : Set ι).pi u := fun i hi => by
      simpa [y, Finset.mem_coe.1 hi] using (hu i hi).2
    exact ⟨w I, mem_range_self I, (hw I V hV).2 ⟨f y, mem_image_of_mem f hyE, hIu hyu⟩⟩

end Products

end TopologyByExample.OpenProblems.Solutions.GenericPoints
