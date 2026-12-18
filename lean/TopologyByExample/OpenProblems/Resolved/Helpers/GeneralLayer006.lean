/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CriticalPowers/TotalDense.lean
section _Consolidated_001

/-!
# Total density implies total minimality

For a continuous surjection q from a subgroup D of a compact group K, close
the graph of q in the product. Above the identity in the target this closed
graph defines a closed subgroup M of K, intersecting D in the kernel of q.
By total density this kernel is dense in M. Thus if the closure of the graph
restricted to the complement of the saturation of U met a fibre over q(U),
we could translate back into U using a kernel element. Projecting off the
compact factor now shows that q(U) is open.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.CriticalPowers
open Set Function Topology TopologicalSpace

/-- A totally dense subgroup of a compact Hausdorff group is totally minimal. -/
theorem total_of_dense {D K : Type} [CommGroup D] [CommGroup K]
    [TopologicalSpace D] [TopologicalSpace K] [IsTopologicalGroup K]
    [CompactSpace K] [T2Space K] (f : D →* K) (hf : IsEmbedding f)
    (hd : ∀ H : Subgroup K, IsClosed (H : Set K) → ∀ x ∈ H,
      x ∈ closure ((H : Set K) ∩ Set.range f)) : IsTotallyMinimalGroup D := by
  have : IsTopologicalGroup D := hf.toIsInducing.isTopologicalGroup f
  refine ⟨this, hf.t2Space, ?_⟩
  intro H _ _ q hH hT hq hs U hU
  let g := f.prod q
  let M := g.range.topologicalClosure.comap (MonoidHom.inl K H)
  have hMc : IsClosed (M : Set K) :=
    g.range.isClosed_topologicalClosure.preimage
      (show Continuous (MonoidHom.inl K H) from continuous_id.prodMk continuous_const)
  have hker (d : D) (h : f d ∈ M) : q d = 1 := by
    by_contra hne
    obtain ⟨V, W, hv, hw, hvd, hw1, hvw⟩ := t2_separation hne
    obtain ⟨O, ho, he⟩ := hf.toIsInducing.isOpen_iff.mp (hv.preimage hq)
    have hfd : f d ∈ O := show d ∈ f ⁻¹' O by rw [he]; exact hvd
    change (f d, (1 : H)) ∈ closure (Set.range g) at h
    obtain ⟨_, ⟨hx, hy⟩, a, rfl⟩ :=
      mem_closure_iff.mp h (O ×ˢ W) (ho.prod hw) ⟨hfd, hw1⟩
    have ha : a ∈ f ⁻¹' O := hx
    rw [he] at ha
    exact hvw.ne_of_mem ha hy rfl
  let C := closure (g '' (q ⁻¹' (q '' U)ᶜ))
  have he : (q '' U)ᶜ = Prod.snd '' C := by
    ext y
    constructor
    · intro hy
      obtain ⟨d, rfl⟩ := hs y
      exact ⟨g d, subset_closure ⟨d, hy, rfl⟩, rfl⟩
    rintro ⟨⟨k, y⟩, hk, rfl⟩ ⟨d, hdU, rfl⟩
    have hk' : (k, q d) ∈ g.range.topologicalClosure :=
      closure_mono (image_subset_range _ _) hk
    have hm : k⁻¹ * f d ∈ M := by
      have ht := g.range.topologicalClosure.mul_mem
        (g.range.topologicalClosure.inv_mem hk')
        (show (f d, q d) ∈ g.range.topologicalClosure from
          g.range.le_topologicalClosure ⟨d, rfl⟩)
      change (k⁻¹ * f d, (1 : H)) ∈ g.range.topologicalClosure
      change (k⁻¹ * f d, (q d)⁻¹ * q d) ∈ g.range.topologicalClosure at ht
      rwa [inv_mul_cancel] at ht
    obtain ⟨O, ho, hu⟩ := hf.toIsInducing.isOpen_iff.mp hU
    have hfd : f d ∈ O := show d ∈ f ⁻¹' O by rw [hu]; exact hdU
    obtain ⟨_, ha, hm', a, rfl⟩ := mem_closure_iff.mp (hd M hMc _ hm)
      ((k * ·) ⁻¹' O) (ho.preimage (continuous_const.mul continuous_id))
      (show k * (k⁻¹ * f d) ∈ O by simpa)
    obtain ⟨_, hb, b, hbad, rfl⟩ := mem_closure_iff.mp hk
      ((fun z : K × H ↦ z.1 * f a) ⁻¹' O)
      (ho.preimage (continuous_fst.mul continuous_const)) ha
    have hb' : b * a ∈ f ⁻¹' O := by
      rw [mem_preimage, map_mul]
      exact hb
    rw [hu] at hb'
    exact hbad ⟨b * a, hb', by rw [map_mul, hker a hm', mul_one]⟩
  rw [← isClosed_compl_iff, he]
  exact isClosedMap_snd_of_compactSpace C isClosed_closure

end TopologyByExample.OpenProblems.Solutions.CriticalPowers

end

end _Consolidated_001

-- Source: GenericPoints/Basic.lean
section _Consolidated_002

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
    simp only [Set.Nonempty, mem_inter_iff, mem_image, exists_exists_and_eq_and]
  have hgc : Continuous g := by
    refine continuous_def.2 fun V hV => ?_
    have : g ⁻¹' V = ⋃ t ∈ A, (fun x => f (update x j t)) ⁻¹' V := by
      ext x
      simp only [mem_preimage, hgV V hV x, mem_iUnion, exists_prop]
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
      · simp only [hj, update_self, IsEmpty.forall_iff, not_false_eq_true, imp_self, and_self]
      · simp only [update_of_ne hij]
        exact ⟨fun hi => (hy i).1 (Finset.mem_insert_of_mem hi),
          fun hi => (hy i).2 (by simp [hij, hi])⟩
    · simp only [update_idem, update_eq_self]
  · rintro ⟨x, hx, t, ht, rfl⟩ i
    rcases eq_or_ne i j with rfl | hij
    · simp only [Finset.mem_insert, true_or, update_self, ht, imp_self, not_true_eq_false,
        IsEmpty.forall_iff, and_self]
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
      · simpa only [hi, ↓reduceIte, forall_const, not_true_eq_false, IsEmpty.forall_iff, and_true,
          y] using hx i (mem_univ i)
      · simp only [hi, ↓reduceIte, IsEmpty.forall_iff, not_false_eq_true, imp_self, and_self, y]
    have hyu : y ∈ (I : Set ι).pi u := fun i hi => by
      simpa only [Finset.mem_coe.1 hi, ↓reduceIte, y] using (hu i hi).2
    exact ⟨w I, mem_range_self I, (hw I V hV).2 ⟨f y, mem_image_of_mem f hyE, hIu hyu⟩⟩

end Products

end TopologyByExample.OpenProblems.Solutions.GenericPoints

end

end _Consolidated_002

-- Source: LocallyMinimal/Bounded.lean
section _Consolidated_003

/-!
# Countable groups of prime exponent have no non-discrete locally minimal topology

We prove `discreteTopology_of_isLocallyMinimalGroup`: if `G` is a countable commutative group in
which `g ^ p = 1` for every `g`, with `p` prime, then every locally minimal group topology on `G`
(in the sense of `TopologyByExample.OpenProblems.IsLocallyMinimalGroup`: a Hausdorff group
topology with a neighbourhood `W` of `1` such that no strictly coarser Hausdorff group topology
keeps `W` a neighbourhood of `1`) is discrete.

This is the prime-exponent case of a theorem of D. Peng (*Countably infinite bounded abelian
groups admit no non-discrete locally minimal group topologies*, arXiv:1912.12764, preprint), which
covers every countably infinite abelian group of bounded exponent. Peng's proof passes through a
lemma of Peng, Dikranjan, He, Xiao and Xi (small closed subgroups of a locally minimal group are
minimal), the Prodanov–Stoyanov theorem (minimal abelian groups are precompact), the compactness
of the completion and the essentiality criterion for minimality. The proof formalized here does
not follow that route. It is the agents' own elementary argument, which makes explicit a
construction close to the last step of Peng's proof (the quotient of a completion by the finite
cyclic subgroup generated by a point outside the group), with everything expressed inside `G`:

1. Countability and the Hausdorff property give symmetric neighbourhoods `U k` of `1` with
   `U (k + 1) * U (k + 1) ⊆ U k`, `U 0 ⊆ W` and `⋂ U k = {1}` (`exists_shrinkingSeq`).
2. Non-discreteness gives elements `≠ 1` in every `U k`; using them and an enumeration of `G` we
   build products `s m` of ever smaller factors which are Cauchy for the sequence `U`, converge to
   no point of `G`, and all of whose powers stay in `U 1` (`ShrinkingSeq.exists_seq`).
3. The sets `V k = { g | ∃ j, g * (s m ^ j)⁻¹ ∈ U k for all large m }` (morally: the `U k`
   neighbourhood of the finite subgroup generated by `lim s`) form a group filter basis. Its
   topology is a group topology coarser than the given one; it is Hausdorff because `p` is prime
   (if `s m ^ j` converged to `g` with `p ∤ j`, then `s m` would converge to a power of `g`); `W`
   is a neighbourhood of `1` in it because `V 1 ⊆ U 1 * U 1 ⊆ W`; and it differs from the given
   topology because `s` tends to `1` in it but not in the given topology.

So the given topology is not locally minimal unless it is discrete. Not claimed as new.

Sources: Peng's preprint was read in full; the cited background (the survey of Dikranjan and
Megrelishvili in *Recent Progress in General Topology III*, and the papers of Außenhofer, Chasco,
Dikranjan and Domínguez and of Peng, Dikranjan, He, Xiao and Xi) was not consulted, since the
argument here does not use it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LocallyMinimal

open Set Filter Topology Pointwise Function TopologyByExample.OpenProblems

/-- A *shrinking sequence* in a commutative group: symmetric sets `U k` containing `1`, with
`U (k + 1) * U (k + 1) ⊆ U k` and `⋂ k, U k = {1}`. -/
structure ShrinkingSeq (G : Type*) [CommGroup G] where
  /-- The sets of the sequence. -/
  U : ℕ → Set G
  one_mem : ∀ k, (1 : G) ∈ U k
  inv_mem : ∀ k {x : G}, x ∈ U k → x⁻¹ ∈ U k
  mul_mem : ∀ k {x y : G}, x ∈ U (k + 1) → y ∈ U (k + 1) → x * y ∈ U k
  eq_one : ∀ {x : G}, (∀ k, x ∈ U k) → x = 1

/-- A rearrangement in a commutative group: `a * b⁻¹ * (x * a⁻¹) = x * b⁻¹`. -/
theorem mul_inv_eq_aux {G : Type*} [CommGroup G] (a b x : G) :
    a * b⁻¹ * (x * a⁻¹) = x * b⁻¹ := by
  rw [← div_eq_mul_inv, ← div_eq_mul_inv, ← div_eq_mul_inv, div_mul_div_comm, mul_comm a x,
    mul_div_mul_right_eq_div]

namespace ShrinkingSeq

variable {G : Type*} [CommGroup G] (S : ShrinkingSeq G)

/-- The sets of a shrinking sequence decrease. -/
theorem succ_subset (k : ℕ) : S.U (k + 1) ⊆ S.U k := fun x hx => by
  simpa only [mul_one] using S.mul_mem k hx (S.one_mem (k + 1))

/-- The sets of a shrinking sequence form an antitone sequence. -/
theorem antitone : Antitone S.U := antitone_nat_of_succ_le S.succ_subset

/-- Elements of `U (k + c)` have all their powers up to `2 ^ c` in `U k`. -/
theorem pow_mem : ∀ (c k : ℕ) {x : G}, x ∈ S.U (k + c) → ∀ j ≤ 2 ^ c, x ^ j ∈ S.U k
  | 0, k, x, hx, j, hj => by
    interval_cases j
    · simpa only [pow_zero] using S.one_mem k
    · simpa only [pow_one, add_zero] using hx
  | c + 1, k, x, hx, j, hj => by
    have hx' : x ∈ S.U (k + 1 + c) := by rwa [show k + 1 + c = k + (c + 1) by omega]
    have h2c : 2 ^ (c + 1) = 2 * 2 ^ c := by rw [pow_succ, mul_comm]
    have h1 := pow_mem c (k + 1) hx' (min j (2 ^ c)) (min_le_right _ _)
    have h2 := pow_mem c (k + 1) hx' (j - min j (2 ^ c)) (by omega)
    have := S.mul_mem k h1 h2
    rwa [← pow_add, Nat.add_sub_cancel' (min_le_left _ _)] at this

/-- Telescoping: if consecutive quotients of `s` lie in `U (b l + 1)` with `b` increasing by at
least one at each step, then `s (n + len) * (s n)⁻¹ ∈ U (b n)`. -/
theorem telescope (s : ℕ → G) (b : ℕ → ℕ) (hb : ∀ l, b l + 1 ≤ b (l + 1))
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1)) :
    ∀ len n, s (n + len) * (s n)⁻¹ ∈ S.U (b n)
  | 0, n => by simpa only [add_zero, mul_inv_cancel] using S.one_mem (b n)
  | len + 1, n => by
    have h2 : s (n + 1 + len) * (s (n + 1))⁻¹ ∈ S.U (b n + 1) :=
      S.antitone (hb n) (telescope s b hb hs len (n + 1))
    have := S.mul_mem (b n) (hs n) h2
    rw [show n + 1 + len = n + (len + 1) by omega] at this
    rwa [mul_inv_eq_aux] at this

/-- The construction of the sequence `s`: products of ever smaller factors that avoid, at the
`i`-th step, the `i`-th term of the enumeration `e`. -/
theorem exists_seq (c : ℕ) (hnd : ∀ k, ∃ y ∈ S.U k, y ≠ 1) (e : ℕ → G) :
    ∃ (s : ℕ → G) (b : ℕ → ℕ), s 0 = 1 ∧ 1 ≤ b 0 ∧ (∀ l, b l + 1 ≤ b (l + 1)) ∧
      (∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + c)) ∧
      ∀ i, e i * (s (i + 1))⁻¹ ∉ S.U (b (i + 1)) := by
  have step : ∀ (i : ℕ) (st : G × ℕ), ∃ st' : G × ℕ, st.2 + 1 ≤ st'.2 ∧
      st'.1 * st.1⁻¹ ∈ S.U (st.2 + 1 + c) ∧ e i * st'.1⁻¹ ∉ S.U st'.2 := by
    rintro i ⟨x, a⟩
    obtain ⟨y, hy, hy1⟩ := hnd (a + 1 + c)
    obtain ⟨x', hx'U, hx'⟩ : ∃ x', x' * x⁻¹ ∈ S.U (a + 1 + c) ∧ e i * x'⁻¹ ≠ 1 := by
      by_cases h : e i * x⁻¹ = 1
      · rw [mul_inv_eq_one] at h
        subst h
        refine ⟨e i * y, by simpa using hy, ?_⟩
        rw [Ne, mul_inv_eq_one]
        simpa only [left_eq_mul, ne_eq] using hy1
      · exact ⟨x, by simpa using S.one_mem _, h⟩
    obtain ⟨k, hk⟩ : ∃ k, e i * x'⁻¹ ∉ S.U k := by
      by_contra! h
      exact hx' (S.eq_one h)
    exact ⟨(x', max (a + 1) k), le_max_left _ _, hx'U,
      fun hm => hk (S.antitone (le_max_right _ _) hm)⟩
  choose f hf using step
  obtain ⟨st, hst0, hst⟩ : ∃ st : ℕ → G × ℕ, st 0 = ((1 : G), 1) ∧
      ∀ i, st (i + 1) = f i (st i) :=
    ⟨fun n => Nat.rec ((1 : G), 1) (fun i q => f i q) n, rfl, fun _ => rfl⟩
  refine ⟨fun n => (st n).1, fun n => (st n).2, by simp [hst0], by simp [hst0], fun l => ?_,
    fun l => ?_, fun i => ?_⟩
  · simp only [hst]
    exact (hf l (st l)).1
  · simp only [hst]
    exact (hf l (st l)).2.1
  · simp only [hst]
    exact (hf i (st i)).2.2

section Seq

variable {s : ℕ → G} {b : ℕ → ℕ} {c : ℕ} {e : ℕ → G}

/-- The sequence `s` converges to no point of `G`, in the sense of the sequence `U`. -/
theorem not_tendsto (he : Surjective e) (hb : ∀ l, b l + 1 ≤ b (l + 1)) (hc : 1 ≤ c)
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + c))
    (hd : ∀ i, e i * (s (i + 1))⁻¹ ∉ S.U (b (i + 1))) (g : G) :
    ¬ ∀ k, ∀ᶠ m in atTop, g * (s m)⁻¹ ∈ S.U k := by
  intro h
  obtain ⟨i, rfl⟩ := he g
  have htel := S.telescope s (fun l => b l + 1) (fun l => by simpa using hb l)
    (fun l => S.antitone (by omega) (hs l))
  obtain ⟨m, hm, hm'⟩ := ((h (b (i + 1) + 1)).and (eventually_ge_atTop (i + 1))).exists
  obtain ⟨len, rfl⟩ := Nat.exists_eq_add_of_le hm'
  have := S.mul_mem _ hm (htel len (i + 1))
  apply hd i
  convert this using 1
  group

/-- `s` is Cauchy for the sequence `U`. -/
theorem cauchy (hb : ∀ l, b l + 1 ≤ b (l + 1))
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + c)) (k : ℕ) :
    ∀ᶠ n in atTop, ∀ᶠ m in atTop, s n * (s m)⁻¹ ∈ S.U k := by
  have hbn : ∀ n, n ≤ b n := by
    intro n
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact (Nat.succ_le_succ ih).trans (hb n)
  have htel := S.telescope s b hb (fun l => S.antitone (by omega) (hs l))
  filter_upwards [eventually_ge_atTop k] with n hn
  filter_upwards [eventually_ge_atTop n] with m hm
  obtain ⟨len, rfl⟩ := Nat.exists_eq_add_of_le hm
  have := S.inv_mem _ (htel len n)
  rw [mul_inv_rev, inv_inv] at this
  exact S.antitone (hn.trans (hbn n)) this

/-- All powers of all terms of `s` lie in `U 1`. -/
theorem pow_mem_one {p : ℕ} (hp : 0 < p) (hexp : ∀ g : G, g ^ p = 1) (hs0 : s 0 = 1)
    (hb0 : 1 ≤ b 0) (hb : ∀ l, b l + 1 ≤ b (l + 1))
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + p)) (j m : ℕ) : s m ^ j ∈ S.U 1 := by
  rw [pow_eq_pow_mod j (hexp (s m))]
  have hj : j % p ≤ 2 ^ p := ((Nat.mod_lt _ hp).trans (Nat.lt_two_pow_self)).le
  have htel := S.telescope (fun l => s l ^ (j % p)) b hb (fun l => by
    have := S.pow_mem p (b l + 1) (hs l) (j % p) hj
    rwa [mul_pow, inv_pow] at this) m 0
  simp only [zero_add, hs0, one_pow, inv_one, mul_one] at htel
  exact S.antitone hb0 htel

/-- The Hausdorff step: if `x` is, for every `k`, `U k`-close to the tail of some power of `s`,
then `x = 1`. Uses that `p` is prime. -/
theorem eq_one_of_forall {p : ℕ} (hp : p.Prime) (hexp : ∀ g : G, g ^ p = 1)
    (hnot : ∀ g : G, ¬ ∀ k, ∀ᶠ m in atTop, g * (s m)⁻¹ ∈ S.U k) (x : G)
    (hx : ∀ k, ∃ j : ℕ, ∀ᶠ m in atTop, x * (s m ^ j)⁻¹ ∈ S.U k) : x = 1 := by
  choose j hj using hx
  obtain ⟨r, hr⟩ := Finite.exists_infinite_fiber
    (fun k => (⟨j k % p, Nat.mod_lt _ hp.pos⟩ : Fin p))
  have hrinf := Set.infinite_coe_iff.mp hr
  have key : ∀ k, ∀ᶠ m in atTop, x * (s m ^ (r : ℕ))⁻¹ ∈ S.U k := by
    intro k
    obtain ⟨k', hk', hkk'⟩ := hrinf.exists_gt k
    have hk'' : j k' % p = r := by
      simp only [mem_preimage, mem_singleton_iff] at hk'
      rw [← hk']
    filter_upwards [hj k'] with m hm
    rw [pow_eq_pow_mod (j k') (hexp (s m)), hk''] at hm
    exact S.antitone hkk'.le hm
  by_cases hr0 : (r : ℕ) = 0
  · apply S.eq_one
    intro k
    obtain ⟨m, hm⟩ := (key k).exists
    simpa only [hr0, pow_zero, inv_one, mul_one] using hm
  · exfalso
    have hcop : Nat.Coprime r p := by
      rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hp]
      exact fun hd => hr0 (Nat.eq_zero_of_dvd_of_lt hd r.isLt)
    obtain ⟨r', -, hr'⟩ := Nat.exists_mul_mod_eq_one_of_coprime hcop hp.one_lt
    apply hnot (x ^ r')
    intro k
    filter_upwards [key (k + r')] with m hm
    have := S.pow_mem r' k hm r' Nat.lt_two_pow_self.le
    rwa [mul_pow, inv_pow, ← pow_mul, pow_eq_pow_mod _ (hexp (s m)), hr', pow_one] at this

end Seq

/-- The sets `V k` of the coarser topology. -/
def V (s : ℕ → G) (k : ℕ) : Set G :=
  { g | ∃ j : ℕ, ∀ᶠ m in atTop, g * (s m ^ j)⁻¹ ∈ S.U k }

/-- The sets `V k` form an antitone sequence. -/
theorem V_antitone (s : ℕ → G) : Antitone (S.V s) := fun _ _ hkl _ ⟨j, hj⟩ =>
  ⟨j, hj.mono fun _ hm => S.antitone hkl hm⟩

/-- Each `U k` is contained in `V k` (take `j = 0`). -/
theorem subset_V (s : ℕ → G) (k : ℕ) : S.U k ⊆ S.V s k := fun g hg =>
  ⟨0, Eventually.of_forall fun _ => by simpa using hg⟩

/-- The group filter basis made of the sets `V k`. -/
@[instance_reducible]
def basis (s : ℕ → G) {p : ℕ} (hp : 0 < p) (hexp : ∀ g : G, g ^ p = 1) : GroupFilterBasis G :=
  groupFilterBasisOfComm (range (S.V s)) (range_nonempty _)
    (by
      rintro _ _ ⟨k, rfl⟩ ⟨l, rfl⟩
      exact ⟨S.V s (max k l), mem_range_self _,
        subset_inter (S.V_antitone s (le_max_left _ _)) (S.V_antitone s (le_max_right _ _))⟩)
    (by
      rintro _ ⟨k, rfl⟩
      exact S.subset_V s k (S.one_mem k))
    (by
      rintro _ ⟨k, rfl⟩
      refine ⟨S.V s (k + 1), mem_range_self _, ?_⟩
      rintro _ ⟨a, ⟨j₁, h₁⟩, b, ⟨j₂, h₂⟩, rfl⟩
      refine ⟨j₁ + j₂, ?_⟩
      filter_upwards [h₁, h₂] with m h₁ h₂
      have := S.mul_mem k h₁ h₂
      rwa [pow_add, mul_inv (s m ^ j₁), mul_mul_mul_comm] )
    (by
      rintro _ ⟨k, rfl⟩
      refine ⟨S.V s k, mem_range_self _, ?_⟩
      rintro a ⟨j, hj⟩
      refine ⟨j * (p - 1), ?_⟩
      filter_upwards [hj] with m hm
      have hinv : s m ^ (j * (p - 1)) = (s m ^ j)⁻¹ := by
        refine eq_inv_of_mul_eq_one_right ?_
        rw [← pow_add]
        rw [show j + j * (p - 1) = p * j by
          rw [Nat.mul_sub, mul_one, Nat.add_sub_cancel' (Nat.le_mul_of_pos_right j hp),
            mul_comm], pow_mul, hexp, one_pow]
      have := S.inv_mem k hm
      rw [mul_inv, inv_inv] at this
      rwa [hinv, inv_inv])

section BasisTopology

variable {s : ℕ → G} {p : ℕ} (hp : 0 < p) (hexp : ∀ g : G, g ^ p = 1)
include hp hexp

/-- The topology of `basis` is Hausdorff when `p` is prime and `s` converges to no point. -/
theorem t2Space_basis (hpr : p.Prime)
    (hnot : ∀ g : G, ¬ ∀ k, ∀ᶠ m in atTop, g * (s m)⁻¹ ∈ S.U k) :
    @T2Space G (S.basis s hp hexp).topology := by
  let := (S.basis s hp hexp).topology
  have := (S.basis s hp hexp).isTopologicalGroup
  rw [IsTopologicalGroup.t2Space_iff_one_closed, ← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hx' : x⁻¹ ≠ 1 := inv_ne_one.2 hx
  obtain ⟨k, hk⟩ : ∃ k, x⁻¹ ∉ S.V s k := by
    by_contra! h
    exact hx' (S.eq_one_of_forall hpr hexp hnot _ h)
  rw [((S.basis s hp hexp).nhds_hasBasis x).mem_iff]
  refine ⟨S.V s k, mem_range_self k, ?_⟩
  rintro _ ⟨y, hy, rfl⟩ h1
  apply hk
  have : x * y = 1 := by simpa only [mem_singleton_iff] using h1
  rwa [eq_inv_of_mul_eq_one_right this] at hy

/-- The sequence `s` tends to `1` in the topology of `basis`. -/
theorem tendsto_basis {b : ℕ → ℕ} {c : ℕ} (hb : ∀ l, b l + 1 ≤ b (l + 1))
    (hs : ∀ l, s (l + 1) * (s l)⁻¹ ∈ S.U (b l + 1 + c)) :
    Tendsto s atTop (@nhds G (S.basis s hp hexp).topology 1) := by
  rw [(S.basis s hp hexp).nhds_one_hasBasis.tendsto_right_iff]
  rintro _ ⟨k, rfl⟩
  filter_upwards [S.cauchy hb hs k] with n hn
  exact ⟨1, by simpa using hn⟩

end BasisTopology

end ShrinkingSeq

/-- In a countable Hausdorff topological commutative group, every neighbourhood `W` of `1`
contains the first set of a shrinking sequence of neighbourhoods of `1`. -/
theorem exists_shrinkingSeq {G : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T1Space G] [Countable G] {W : Set G} (hW : W ∈ 𝓝 (1 : G)) :
    ∃ S : ShrinkingSeq G, S.U 0 ⊆ W ∧ ∀ k, S.U k ∈ 𝓝 (1 : G) := by
  obtain ⟨e, he⟩ := exists_surjective_nat G
  have step : ∀ (A : Set G) (z : G), ∃ B : Set G, (A ∈ 𝓝 (1 : G) → B ∈ 𝓝 (1 : G)) ∧
      (∀ x ∈ B, x⁻¹ ∈ B) ∧ (∀ x ∈ B, ∀ y ∈ B, x * y ∈ A) ∧ (z ≠ 1 → z ∉ B) := by
    intro A z
    by_cases hA : A ∈ 𝓝 (1 : G)
    · obtain ⟨V, hVo, hV1, hVV⟩ := exists_open_nhds_one_mul_subset hA
      have hB0n : V ∩ ({z}ᶜ ∪ {1}) ∈ 𝓝 (1 : G) := by
        refine inter_mem (hVo.mem_nhds hV1) ?_
        by_cases hz : z = 1
        · subst hz
          simp only [compl_sup_eq_top, top_eq_univ, univ_mem]
        · exact mem_of_superset (isOpen_compl_singleton.mem_nhds (Ne.symm hz))
            subset_union_left
      refine ⟨(V ∩ ({z}ᶜ ∪ {1})) ∩ (V ∩ ({z}ᶜ ∪ {1}))⁻¹,
        fun _ => inter_mem hB0n (inv_mem_nhds_one G hB0n), ?_, ?_, ?_⟩
      · rintro x ⟨h1, h2⟩
        exact ⟨h2, by simpa using h1⟩
      · rintro x ⟨⟨hx, -⟩, -⟩ y ⟨⟨hy, -⟩, -⟩
        exact hVV (mul_mem_mul hx hy)
      · rintro hz ⟨⟨-, hz'⟩, -⟩
        simp only [subset_compl_singleton_iff, mem_singleton_iff, hz, not_false_eq_true,
            sup_of_le_left, mem_compl_iff, not_true_eq_false] at hz'
    · exact ⟨∅, fun h => absurd h hA, by simp, by simp, by simp⟩
  choose f hf1 hf2 hf3 hf4 using step
  obtain ⟨U, hU0, hU⟩ : ∃ U : ℕ → Set G, U 0 = W ∩ W⁻¹ ∧ ∀ k, U (k + 1) = f (U k) (e k) :=
    ⟨fun n => Nat.rec (W ∩ W⁻¹) (fun k A => f A (e k)) n, rfl, fun _ => rfl⟩
  have hUn : ∀ k, U k ∈ 𝓝 (1 : G) := by
    intro k
    induction k with
    | zero =>
      rw [hU0]
      exact inter_mem hW (inv_mem_nhds_one G hW)
    | succ k ih =>
      rw [hU]
      exact hf1 _ _ ih
  refine ⟨⟨U, fun k => mem_of_mem_nhds (hUn k), ?_, ?_, ?_⟩, hU0 ▸ inter_subset_left, hUn⟩
  · intro k x hx
    cases k with
    | zero =>
      rw [hU0] at hx ⊢
      exact ⟨hx.2, by simpa using hx.1⟩
    | succ k =>
      rw [hU] at hx ⊢
      exact hf2 _ _ x hx
  · intro k x y hx hy
    rw [hU] at hx hy
    exact hf3 _ _ x hx y hy
  · intro x hx
    by_contra hx1
    obtain ⟨k, rfl⟩ := he x
    exact hf4 _ _ hx1 (by rw [← hU]; exact hx (k + 1))

/-- **Main theorem.** A countable commutative group of prime exponent `p` carries no
non-discrete locally minimal group topology. -/
theorem discreteTopology_of_isLocallyMinimalGroup {G : Type*} [CommGroup G]
    [t : TopologicalSpace G] [Countable G] {p : ℕ} (hp : p.Prime) (hexp : ∀ g : G, g ^ p = 1)
    (h : IsLocallyMinimalGroup G) : DiscreteTopology G := by
  obtain ⟨hTG, hT2, W, hW, hmin⟩ := h
  by_contra hnd
  have hnd' : ∀ A ∈ 𝓝 (1 : G), ∃ y ∈ A, y ≠ 1 := by
    intro A hA
    by_contra! hA'
    apply hnd
    apply discreteTopology_of_isOpen_singleton_one
    obtain ⟨O, hOA, hO, h1O⟩ := mem_nhds_iff.1 hA
    convert hO
    exact Subset.antisymm (singleton_subset_iff.2 h1O)
      (fun y hy => mem_singleton_iff.2 (hA' y (hOA hy)))
  obtain ⟨S, hS0, hSn⟩ := exists_shrinkingSeq hW
  obtain ⟨e, he⟩ := exists_surjective_nat G
  obtain ⟨s, b, hs0, hb0, hb, hs, hd⟩ := S.exists_seq p (fun k => hnd' _ (hSn k)) e
  have hnot := S.not_tendsto he hb hp.one_lt.le hs hd
  have h1 : @T2Space G (S.basis s hp.pos hexp).topology := S.t2Space_basis hp.pos hexp hp hnot
  have h2 : t ≤ (S.basis s hp.pos hexp).topology := by
    rw [le_iff_nhds]
    intro x
    rw [(S.basis s hp.pos hexp).nhds_eq, ← map_mul_left_nhds_one x]
    refine map_mono ?_
    rw [(S.basis s hp.pos hexp).toFilterBasis.hasBasis.ge_iff]
    rintro _ ⟨k, rfl⟩
    exact mem_of_superset (hSn k) (S.subset_V s k)
  have h3 : W ∈ @nhds G (S.basis s hp.pos hexp).topology 1 := by
    refine mem_of_superset ((S.basis s hp.pos hexp).mem_nhds_one
      (mem_range_self 1 : S.V s 1 ∈ range (S.V s))) ?_
    rintro g ⟨j, hj⟩
    obtain ⟨m, hm⟩ := hj.exists
    have := S.mul_mem 0 hm (S.pow_mem_one hp.pos hexp hs0 hb0 hb hs j m)
    rw [inv_mul_cancel_right] at this
    exact hS0 this
  have heq := hmin _ (S.basis s hp.pos hexp).isTopologicalGroup h1 h2 h3
  have htend := S.tendsto_basis hp.pos hexp hb hs
  apply hnot 1
  intro k
  have hk : S.U k ∈ @nhds G (S.basis s hp.pos hexp).topology 1 := by rw [heq]; exact hSn k
  filter_upwards [htend hk] with m hm
  simpa only [one_mul] using S.inv_mem k hm

end TopologyByExample.OpenProblems.Solutions.LocallyMinimal

end

end _Consolidated_003

-- Source: Moscow/CompactSubgroup.lean
section _Consolidated_004

/-!
# Compact subgroups of countable character in paratopological groups

This file is a step towards the statement that a Tychonoff paratopological group containing a
nonempty compact set of countable character is a Moscow space (Open Problem 6.4.8 of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*). The problem was
recorded as resolved by L.-H. Xie and H.-C. Zhang (Topology Appl. 231 (2017), Corollary 4.9);
that paper was not obtained. The argument below is the agents' own, simplifying an unverified
outline written by OpenAI Codex; the Ellis-type facts about compact subsemigroups are standard.
Nothing here is claimed as new.

## Main results

* `inv_mem_of_isCompact_subsemigroup`: a compact subsemigroup of a Hausdorff paratopological
  group is closed under inverses (an idempotent in the closure of the powers of `x` must be `1`).
* `continuousOn_inv_of_isCompact_subsemigroup`: inversion is continuous on such a set (its graph
  is closed and the set is compact).
* `exists_compact_subgroup_nhds_basis`: in a regular Hausdorff paratopological group, if a
  nonempty compact set `C` has a countable base of open neighbourhoods, then there is a compact
  subgroup `H`, a topological group in the subspace topology, which also has a countable base of
  open neighbourhoods.

## Proof of the last statement

Translate so that `1 ∈ C`. Choose open neighbourhoods `Uₙ` of `1` with `closure U₀ ⊆ O₀`,
`closure Uₙ₊₁ ⊆ Uₙ ∩ Oₙ₊₁` and `Uₙ₊₁ Uₙ₊₁ ⊆ Uₙ`. Then `H = ⋂ Uₙ` is closed, contained in `C`
(since `⋂ Oₙ = C`), contains `1` and is a subsemigroup, hence a compact subgroup. If an open
`W ⊇ H` contained no `Uₙ`, the closed sets `Wᶜ ∩ closure Uₙ ∩ C` would all be nonempty (using
the base `Oₙ` of `C`), and by compactness they would have a common point, which lies in `H`
but not in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Moscow

open TopologyByExample.OpenProblems

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A compact subsemigroup of a Hausdorff paratopological group is closed under inverses. -/
theorem inv_mem_of_isCompact_subsemigroup [T2Space G] (hG : IsParatopologicalGroup G)
    {K : Set G} (hK : IsCompact K) (hmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) {x : G} (hx : x ∈ K) :
    x⁻¹ ∈ K := by
  have : ContinuousMul G := ⟨hG⟩
  have hpow : ∀ n : ℕ, x ^ (n + 1) ∈ K := by
    intro n
    induction n with
    | zero => simpa only [zero_add, pow_one] using hx
    | succ n ih => rw [pow_succ]; exact hmul _ ih _ hx
  set S : Set G := range (fun n : ℕ => x ^ (n + 2)) with hS
  have hSK : closure S ⊆ K := by
    refine closure_minimal ?_ hK.isClosed
    rintro _ ⟨n, rfl⟩
    exact hpow (n + 1)
  have hsemi : ∀ a ∈ closure S, ∀ b ∈ closure S, a * b ∈ closure S := by
    intro a ha b hb
    refine map_mem_closure₂ (f := fun a b : G => a * b) continuous_mul ha hb ?_
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨m + n + 2, by rw [← pow_add]; ring_nf⟩
  obtain ⟨m, hm, hmm⟩ := exists_idempotent_in_compact_subsemigroup
    (fun r => continuous_mul_const r) (closure S)
    ⟨x ^ 2, subset_closure ⟨0, rfl⟩⟩ (hK.of_isClosed_subset isClosed_closure hSK) hsemi
  have hm1 : m = 1 := mul_left_cancel (hmm.trans (mul_one m).symm)
  subst hm1
  have : x⁻¹ * 1 ∈ closure K :=
    map_mem_closure (continuous_const.mul continuous_id) hm (by
      rintro _ ⟨n, rfl⟩
      have : x⁻¹ * x ^ (n + 2) = x ^ (n + 1) := by
        rw [pow_succ' x (n + 1), inv_mul_cancel_left]
      simpa [this] using hpow n)
  simpa only [hK.isClosed.closure_eq, mul_one] using this

/-- A nonempty compact subsemigroup of a Hausdorff paratopological group contains `1`. -/
theorem one_mem_of_isCompact_subsemigroup [T2Space G] (hG : IsParatopologicalGroup G)
    {K : Set G} (hK : IsCompact K) (hmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) (hne : K.Nonempty) :
    (1 : G) ∈ K := by
  obtain ⟨x, hx⟩ := hne
  simpa only [mul_inv_cancel] using hmul x hx _ (inv_mem_of_isCompact_subsemigroup hG hK hmul hx)

/-- Inversion is continuous on a compact subsemigroup of a Hausdorff paratopological group. -/
theorem continuousOn_inv_of_isCompact_subsemigroup [T2Space G] (hG : IsParatopologicalGroup G)
    {K : Set G} (hK : IsCompact K) (hmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) :
    ContinuousOn (fun x : G => x⁻¹) K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let g : K → K := fun x => ⟨(x : G)⁻¹, inv_mem_of_isCompact_subsemigroup hG hK hmul x.property⟩
  have hgraph : g.graph = {p : K × K | (p.2 : G) * p.1 = 1} := by
    ext p
    simp only [Function.graph, Set.mem_ofPred_eq, g]
    rw [← eq_inv_iff_mul_eq_one, Subtype.ext_iff, eq_comm]
  have hg : Continuous g := by
    apply continuous_of_isClosed_graph
    rw [hgraph]
    exact isClosed_eq (hG.comp ((continuous_subtypeVal.comp continuous_snd).prodMk
      (continuous_subtypeVal.comp continuous_fst))) continuous_const
  exact continuousOn_iff_continuous_domRestrict.2 (continuous_subtypeVal.comp hg)

/-- In a regular paratopological group, every neighbourhood `V` of `1` contains the closure of
an open neighbourhood `U` of `1` with `U U ⊆ V`. -/
theorem exists_open_one_closure_mul_subset [RegularSpace G] (hG : IsParatopologicalGroup G)
    {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧ closure U ⊆ V ∧ ∀ a ∈ U, ∀ b ∈ U, a * b ∈ V := by
  have hc : Tendsto (fun p : G × G => p.1 * p.2) (𝓝 ((1 : G), (1 : G))) (𝓝 1) := by
    simpa only [mul_one] using hG.tendsto ((1 : G), (1 : G))
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (hc hV)
  obtain ⟨t, ht, htc, htsub⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu (inter_mem hv hV))
  refine ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.2 ht, ?_, ?_⟩
  · exact (closure_minimal interior_subset htc).trans (fun y hy => (htsub hy).2.2)
  · intro a ha b hb
    exact huv (mk_mem_prod (htsub (interior_subset ha)).1 (htsub (interior_subset hb)).2.1)

/-- The recursive choice of neighbourhoods of `1` used in `exists_compact_subgroup_nhds_basis`. -/
theorem exists_nhds_one_seq [RegularSpace G] (hG : IsParatopologicalGroup G)
    {O : ℕ → Set G} (hO : ∀ n, O n ∈ 𝓝 (1 : G)) :
    ∃ U : ℕ → Set G, (∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n) ∧ closure (U 0) ⊆ O 0 ∧
      ∀ n, closure (U (n + 1)) ⊆ U n ∩ O (n + 1) ∧
        ∀ a ∈ U (n + 1), ∀ b ∈ U (n + 1), a * b ∈ U n := by
  choose! f hf using fun V : Set G => fun hV : V ∈ 𝓝 (1 : G) =>
    exists_open_one_closure_mul_subset hG hV
  let U : ℕ → Set G := fun n => Nat.rec (f (O 0)) (fun n V => f (V ∩ O (n + 1))) n
  have hU0 : U 0 = f (O 0) := rfl
  have hUs : ∀ n, U (n + 1) = f (U n ∩ O (n + 1)) := fun _ => rfl
  have hopen : ∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n := by
    intro n
    induction n with
    | zero => exact ⟨(hf _ (hO 0)).1, (hf _ (hO 0)).2.1⟩
    | succ n ih =>
      have h := hf _ (inter_mem (ih.1.mem_nhds ih.2) (hO (n + 1)))
      rw [hUs]
      exact ⟨h.1, h.2.1⟩
  refine ⟨U, hopen, hU0 ▸ (hf _ (hO 0)).2.2.1, fun n => ?_⟩
  have h := hf _ (inter_mem ((hopen n).1.mem_nhds (hopen n).2) (hO (n + 1)))
  rw [hUs]
  exact ⟨h.2.2.1, fun a ha b hb => (h.2.2.2 a ha b hb).1⟩

/-- `exists_compact_subgroup_nhds_basis` in the case `1 ∈ C`. -/
theorem exists_compact_subgroup_nhds_basis_of_one_mem [T3Space G]
    (hG : IsParatopologicalGroup G) {C : Set G} {O : ℕ → Set G} (hC : IsCompact C)
    (h1 : (1 : G) ∈ C) (hO : ∀ n, IsOpen (O n) ∧ C ⊆ O n)
    (hbase : ∀ W, IsOpen W → C ⊆ W → ∃ n, O n ⊆ W) :
    ∃ (H : Subgroup G) (B : ℕ → Set G), IsCompact (H : Set G) ∧ IsTopologicalGroup H ∧
      (∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n) ∧
      ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W := by
  obtain ⟨U, hU, hU0, hUs⟩ :=
    exists_nhds_one_seq hG (fun n => (hO n).1.mem_nhds ((hO n).2 h1))
  have hUO : ∀ n, U n ⊆ O n := by
    intro n
    cases n with
    | zero => exact subset_closure.trans hU0
    | succ n => exact subset_closure.trans ((hUs n).1.trans inter_subset_right)
  have hsucc : ∀ n, U (n + 1) ⊆ U n :=
    fun n => subset_closure.trans ((hUs n).1.trans inter_subset_left)
  have hanti : Antitone U := antitone_nat_of_succ_le hsucc
  set K : Set G := ⋂ n, U n with hKdef
  have hKcl : IsClosed K := by
    refine isClosed_of_closure_subset fun y hy => mem_iInter.2 fun n => ?_
    exact (hUs n).1 (closure_mono (iInter_subset U (n + 1)) hy) |>.1
  have hKC : K ⊆ C := by
    intro y hy
    by_contra hyC
    obtain ⟨n, hn⟩ := hbase {y}ᶜ isOpen_compl_singleton
      (fun z hz hzy => hyC (hzy ▸ hz))
    exact hn (hUO n (mem_iInter.1 hy n)) rfl
  have hKc : IsCompact K := hC.of_isClosed_subset hKcl hKC
  have hK1 : (1 : G) ∈ K := mem_iInter.2 fun n => (hU n).2
  have hKmul : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K := fun x hx y hy =>
    mem_iInter.2 fun n => (hUs n).2 x (mem_iInter.1 hx _) y (mem_iInter.1 hy _)
  let H : Subgroup G :=
    { carrier := K
      mul_mem' := fun hx hy => hKmul _ hx _ hy
      one_mem' := hK1
      inv_mem' := fun hx => inv_mem_of_isCompact_subsemigroup hG hKc hKmul hx }
  have hinv := continuousOn_inv_of_isCompact_subsemigroup hG hKc hKmul
  refine ⟨H, U, hKc, ?_, fun n => ⟨(hU n).1, iInter_subset U n⟩, ?_⟩
  · exact
      { continuous_mul := (hG.comp (continuous_subtypeVal.prodMap
          continuous_subtypeVal)).subtype_mk _
        continuous_inv := (hinv.comp_continuous continuous_subtypeVal
          (fun x => x.property)).subtype_mk _ }
  · intro W hW hKW
    by_contra hno
    push Not at hno
    let D : ℕ → Set G := fun n => Wᶜ ∩ closure (U n) ∩ C
    have hDcl : ∀ n, IsClosed (D n) :=
      fun n => (hW.isClosed_compl.inter isClosed_closure).inter hC.isClosed
    have hDne : ∀ n, (D n).Nonempty := by
      intro n
      by_contra hDn
      rw [not_nonempty_iff_eq_empty] at hDn
      have hCsub : C ⊆ (Wᶜ ∩ closure (U n))ᶜ := fun z hz hz' =>
        (eq_empty_iff_forall_notMem.1 hDn) z ⟨hz', hz⟩
      obtain ⟨m, hm⟩ := hbase _
        (hW.isClosed_compl.inter isClosed_closure).isOpen_compl hCsub
      obtain ⟨x, hxU, hxW⟩ := not_subset.1 (hno (max m n))
      exact hm (hUO m (hanti (le_max_left m n) hxU))
        ⟨hxW, subset_closure (hanti (le_max_right m n) hxU)⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed D
      (fun n => inter_subset_inter_left _ (inter_subset_inter_right _
        (closure_mono (hsucc n))))
      hDne (hC.of_isClosed_subset (hDcl 0) inter_subset_right) hDcl
    · have hxK : x ∈ K := mem_iInter.2 fun n =>
        ((hUs n).1 (mem_iInter.1 hx (n + 1)).1.2).1
      exact (mem_iInter.1 hx 0).1.1 (hKW hxK)

/-- In a regular Hausdorff paratopological group, a nonempty compact set with a countable base
of open neighbourhoods yields a compact subgroup, which is a topological group in the subspace
topology and has a countable base of open neighbourhoods. -/
theorem exists_compact_subgroup_nhds_basis [T3Space G] (hG : IsParatopologicalGroup G)
    {C : Set G} {O : ℕ → Set G} (hC : IsCompact C) (hne : C.Nonempty)
    (hO : ∀ n, IsOpen (O n) ∧ C ⊆ O n) (hbase : ∀ W, IsOpen W → C ⊆ W → ∃ n, O n ⊆ W) :
    ∃ (H : Subgroup G) (B : ℕ → Set G), IsCompact (H : Set G) ∧ IsTopologicalGroup H ∧
      (∀ n, IsOpen (B n) ∧ (H : Set G) ⊆ B n) ∧
      ∀ W, IsOpen W → (H : Set G) ⊆ W → ∃ n, B n ⊆ W := by
  have : ContinuousMul G := ⟨hG⟩
  obtain ⟨c, hc⟩ := hne
  let e : G ≃ₜ G := Homeomorph.mulLeft c
  refine exists_compact_subgroup_nhds_basis_of_one_mem hG (C := e ⁻¹' C)
    (O := fun n => e ⁻¹' O n) (e.isCompact_preimage.2 hC) (by simpa [e] using hc)
    (fun n => ⟨(hO n).1.preimage e.continuous, preimage_mono (hO n).2⟩) ?_
  intro W hW hCW
  obtain ⟨n, hn⟩ := hbase (e '' W) (e.isOpenMap W hW) (fun y hy =>
    ⟨e.symm y, hCW (by simpa using hy), e.apply_symm_apply y⟩)
  exact ⟨n, (preimage_mono hn).trans (preimage_image_eq W e.injective).subset⟩

end TopologyByExample.OpenProblems.Solutions.Moscow

end

end _Consolidated_004

-- Source: ParatopologicalSubmetrizable.lean
section _Consolidated_005

/-!
# First-countable Hausdorff paratopological groups are submetrizable

Let `G` be a group with a topology in which multiplication `G × G → G` is jointly continuous (a
paratopological group, `IsParatopologicalGroup`). For a set `U` put

`Q U = {(x, y) | a * x = y * b for some a, b ∈ U, and c * y = x * d for some c, d ∈ U}`

(`quasiRoelcke`). When `U` runs over the neighbourhoods of `1`, these relations form a base of a
uniformity on `G` (`uniformSpace`): they contain the diagonal and are symmetric, and if `V * V ⊆ U`
then `Q V ○ Q V ⊆ Q U`. Its topology is coarser than the topology of `G`
(`le_uniformSpace_toTopologicalSpace`), since `Q U [x]` contains the neighbourhood
`{y | y * x⁻¹ ∈ U ∧ x⁻¹ * y ∈ U}` of `x`. If `G` is Hausdorff the uniformity is separated, and if
`G` is first countable it is countably generated, so it is metrizable. Hence every first-countable
Hausdorff paratopological group is submetrizable (`submetrizableSpace`), and in particular
functionally Hausdorff.

The relations `Q U` are the quasi-Roelcke uniformity of T. Banakh and A. Ravsky, *Each regular
paratopological group is completely regular*, Proc. Amer. Math. Soc. 145 (2017), Theorem 4; the
submetrizability statement is their Corollary 8, and also Theorem 6.4 of T. Banakh and
A. Ravsky, *On the submetrizability number and `i`-weight of quasi-uniform spaces and
paratopological groups*, Topology Proc. 47 (2016).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped SetRel

namespace TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

variable {G : Type*} [Group G]

/-- The quasi-Roelcke relation of a set `U` in a group: `x` and `y` are related when
`U * x` meets `y * U` and `U * y` meets `x * U`. -/
def quasiRoelcke (U : Set G) : SetRel G G :=
  {p | (∃ a ∈ U, ∃ b ∈ U, a * p.1 = p.2 * b) ∧ ∃ c ∈ U, ∃ d ∈ U, c * p.2 = p.1 * d}

/-- `quasiRoelcke` is monotone. -/
theorem quasiRoelcke_mono : Monotone (quasiRoelcke (G := G)) := by
  rintro U V hUV p ⟨⟨a, ha, b, hb, hab⟩, c, hc, d, hd, hcd⟩
  exact ⟨⟨a, hUV ha, b, hUV hb, hab⟩, c, hUV hc, d, hUV hd, hcd⟩

/-- If `1 ∈ U`, then `quasiRoelcke U` contains the diagonal. -/
theorem mk_mem_quasiRoelcke_self {U : Set G} (hU : (1 : G) ∈ U) (x : G) :
    (x, x) ∈ quasiRoelcke U :=
  ⟨⟨1, hU, 1, hU, by simp⟩, 1, hU, 1, hU, by simp⟩

/-- `quasiRoelcke U` is symmetric. -/
theorem swap_mem_quasiRoelcke {U : Set G} {p : G × G} (hp : p ∈ quasiRoelcke U) :
    p.swap ∈ quasiRoelcke U :=
  ⟨hp.2, hp.1⟩

/-- If `V * V ⊆ U`, then `quasiRoelcke V ○ quasiRoelcke V ⊆ quasiRoelcke U`. -/
theorem quasiRoelcke_comp_subset {U V : Set G} (hVU : ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U) :
    quasiRoelcke V ○ quasiRoelcke V ⊆ quasiRoelcke U := by
  rintro ⟨x, z⟩ ⟨y, ⟨⟨a, ha, b, hb, hab⟩, a', ha', b', hb', hab'⟩,
    ⟨c, hc, d, hd, hcd⟩, c', hc', d', hd', hcd'⟩
  dsimp only at hab hab' hcd hcd'
  refine ⟨⟨c * a, hVU c hc a ha, d * b, hVU d hd b hb, ?_⟩,
    a' * c', hVU a' ha' c' hc', b' * d', hVU b' hb' d' hd', ?_⟩
  · rw [mul_assoc, hab, ← mul_assoc, hcd, mul_assoc]
  · rw [mul_assoc, hcd', ← mul_assoc, hab', mul_assoc]

variable [TopologicalSpace G] (hG : IsParatopologicalGroup G)
include hG

/-- Left translations of a paratopological group are continuous. -/
theorem continuous_mul_left' (g : G) : Continuous (g * ·) :=
  hG.comp (continuous_const.prodMk continuous_id)

/-- Right translations of a paratopological group are continuous. -/
theorem continuous_mul_right' (g : G) : Continuous (· * g) :=
  hG.comp (continuous_id.prodMk continuous_const)

/-- Every neighbourhood `U` of `1` contains `V * V` for some neighbourhood `V` of `1`. -/
theorem exists_mul_subset {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U := by
  have h : Tendsto (fun p : G × G => p.1 * p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
    rw [← nhds_prod_eq]
    simpa only [mul_one] using hG.tendsto ((1 : G), (1 : G))
  obtain ⟨V, hV, hVU⟩ := mem_prod_self_iff.1 (h hU)
  exact ⟨V, hV, fun a ha b hb => hVU (mk_mem_prod ha hb)⟩

/-- The relations `quasiRoelcke U`, `U ∈ 𝓝 1`, are the base of a uniformity. -/
def uniformCore : UniformSpace.Core G :=
  UniformSpace.Core.mk' ((𝓝 (1 : G)).lift' quasiRoelcke)
    (fun r hr x => by
      obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
      exact hUr (mk_mem_quasiRoelcke_self (mem_of_mem_nhds hU) x))
    (fun r hr => by
      obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
      exact mem_of_superset (mem_lift' hU) fun p hp => hUr (swap_mem_quasiRoelcke hp))
    (fun r hr => by
      obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
      obtain ⟨V, hV, hVU⟩ := exists_mul_subset hG hU
      exact ⟨quasiRoelcke V, mem_lift' hV, (quasiRoelcke_comp_subset hVU).trans hUr⟩)

/-- The quasi-Roelcke uniform structure of a paratopological group. -/
abbrev uniformSpace : UniformSpace G :=
  UniformSpace.ofCore (uniformCore hG)

/-- The quasi-Roelcke uniformity is generated by the `quasiRoelcke U`, `U ∈ 𝓝 1`. -/
theorem uniformity_uniformSpace :
    @uniformity G (uniformSpace hG) = (𝓝 (1 : G)).lift' quasiRoelcke :=
  rfl

/-- For a neighbourhood `U` of `1`, the points related to `x` by `quasiRoelcke U` form a
neighbourhood of `x`. -/
theorem preimage_mk_quasiRoelcke_mem_nhds {U : Set G} (hU : U ∈ 𝓝 (1 : G)) (x : G) :
    Prod.mk x ⁻¹' quasiRoelcke U ∈ 𝓝 x := by
  have h1 : (fun y => y * x⁻¹) ⁻¹' U ∈ 𝓝 x :=
    (continuous_mul_right' hG x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hU)
  have h2 : (fun y => x⁻¹ * y) ⁻¹' U ∈ 𝓝 x :=
    (continuous_mul_left' hG x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hU)
  have h1U : (1 : G) ∈ U := mem_of_mem_nhds hU
  filter_upwards [h1, h2] with y hy1 hy2
  exact ⟨⟨y * x⁻¹, hy1, 1, h1U, by simp⟩, 1, h1U, x⁻¹ * y, hy2, by simp⟩

/-- The quasi-Roelcke topology is coarser than the topology of the group. -/
theorem le_uniformSpace_toTopologicalSpace :
    ‹TopologicalSpace G› ≤ (uniformSpace hG).toTopologicalSpace := by
  rw [le_iff_nhds]
  intro x s hs
  rw [UniformSpace.Core.nhds_toTopologicalSpace] at hs
  obtain ⟨r, hr, hrs⟩ := mem_comap.1 hs
  obtain ⟨U, hU, hUr⟩ := (mem_lift'_sets quasiRoelcke_mono).1 hr
  exact mem_of_superset (preimage_mk_quasiRoelcke_mem_nhds hG hU x)
    ((preimage_mono hUr).trans hrs)

/-- In a Hausdorff paratopological group the quasi-Roelcke uniformity is separated. -/
theorem t0Space_uniformSpace [T2Space G] :
    @T0Space G (uniformSpace hG).toTopologicalSpace := by
  rw [@t0Space_iff_uniformity' G (uniformSpace hG)]
  intro x y hxy
  obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := t2_separation hxy
  have hUx : (fun u => u * x) ⁻¹' A ∈ 𝓝 (1 : G) :=
    (continuous_mul_right' hG x).continuousAt.preimage_mem_nhds
      (by simpa using hA.mem_nhds hxA)
  have hUy : (fun u => y * u) ⁻¹' B ∈ 𝓝 (1 : G) :=
    (continuous_mul_left' hG y).continuousAt.preimage_mem_nhds
      (by simpa using hB.mem_nhds hyB)
  refine ⟨quasiRoelcke ((fun u => u * x) ⁻¹' A ∩ (fun u => y * u) ⁻¹' B),
    mem_lift' (inter_mem hUx hUy), ?_⟩
  rintro ⟨⟨a, ha, b, hb, hab⟩, -⟩
  have haA : a * x ∈ A := ha.1
  have hbB : y * b ∈ B := hb.2
  rw [hab] at haA
  exact hAB.le_bot ⟨haA, hbB⟩

/-- In a first-countable paratopological group the quasi-Roelcke uniformity is countably
generated. -/
theorem isCountablyGenerated_uniformity [FirstCountableTopology G] :
    (@uniformity G (uniformSpace hG)).IsCountablyGenerated := by
  obtain ⟨u, hu⟩ := (𝓝 (1 : G)).exists_antitone_basis
  rw [uniformity_uniformSpace]
  exact (hu.toHasBasis.lift' quasiRoelcke_mono).isCountablyGenerated

/-- In a first-countable Hausdorff paratopological group the quasi-Roelcke topology is
metrizable. -/
theorem metrizableSpace_uniformSpace [T2Space G] [FirstCountableTopology G] :
    @MetrizableSpace G (uniformSpace hG).toTopologicalSpace :=
  @UniformSpace.metrizableSpace G (uniformSpace hG) (isCountablyGenerated_uniformity hG)
    (t0Space_uniformSpace hG)

/-- Every first-countable Hausdorff paratopological group is submetrizable. -/
theorem submetrizableSpace [T2Space G] [FirstCountableTopology G] : SubmetrizableSpace G :=
  ⟨⟨_, le_uniformSpace_toTopologicalSpace hG, metrizableSpace_uniformSpace hG⟩⟩

end TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

end

end _Consolidated_005

-- Source: TbeOp0263/Core.lean
section _Consolidated_006

/-!
# Stratification and separation for the closed image problem

An increasing stratification supplies an expansion of a subset of an open set whose
closure can overshoot that open set only on the closure of the given subset. We use
this both to separate sets and to expand discrete families.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- It suffices to check the difficult inclusion in the definition of closure preservation. -/
theorem cp_of_subset {B : ι → Set X}
    (h : ∀ J : Set ι, closure (⋃ i ∈ J, B i) ⊆ ⋃ i ∈ J, closure (B i)) :
    IsClosurePreserving B := by
  intro J
  exact Subset.antisymm (h J) (iUnion₂_subset
     fun i hi => closure_mono (fun _ hx => mem_iUnion₂.mpr ⟨i, hi, hx⟩))

/-- The closures in a closure-preserving family have closed subunions. -/
theorem closed_subunion {B : ι → Set X} (h : IsClosurePreserving B) (J : Set ι) :
    IsClosed (⋃ i ∈ J, closure (B i)) := by
  rw [← h J]
  exact isClosed_closure

/-- In a regular space a basic neighborhood can be chosen with closure in the given set. -/
theorem exists_basic [RegularSpace X] {I : ℕ → Type*} {B : ∀ n, I n → Set X}
    (hb : IsTopologicalBasis (⋃ n, range (B n))) {W : Set X} (hW : IsOpen W)
    {x : X} (hx : x ∈ W) : ∃ n i, x ∈ B n i ∧ closure (B n i) ⊆ W := by
  obtain ⟨F, hF, hcF, hFW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
  obtain ⟨U, hU, hxU, hUF⟩ := hb.mem_nhds_iff.mp hF
  obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hU
  exact ⟨n, i, hxU, (closure_minimal hUF hcF).trans hFW⟩

/-- A stratification, increasing in the natural number as well as in the open set. -/
structure Stratification (X : Type*) [TopologicalSpace X] where
  /-- The open approximants. -/
  s : ℕ → Set X → Set X
  /-- Each approximant is open. -/
  isOpen : ∀ n U, IsOpen (s n U)
  /-- Even its closure lies in the given set. -/
  small : ∀ n U, closure (s n U) ⊆ U
  /-- Open sets are exhausted by their approximants. -/
  cover : ∀ {U}, IsOpen U → ∀ ⦃x⦄, x ∈ U → ∃ n, x ∈ s n U
  /-- Monotonicity in both variables. -/
  mono : ∀ {m n U V}, m ≤ n → U ⊆ V → s m U ⊆ s n V

/-- The finite initial levels of a closure-preserving base give a stratification. -/
theorem stratification_of_m1 (h : IsM1Space X) : Nonempty (Stratification X) := by
  obtain ⟨hreg, _, I, B, hcp, hb⟩ := h
  let L (n : ℕ) (U : Set X) := ⋃ i ∈ {i | closure (B n i) ⊆ U}, B n i
  let s (n : ℕ) (U : Set X) := ⋃ m ∈ Iic n, L m U
  refine ⟨⟨s, ?_, ?_, ?_, ?_⟩⟩
  · intro n U
    exact isOpen_biUnion fun m _ => isOpen_biUnion fun i _ =>
      hb.isOpen (mem_iUnion.mpr ⟨m, i, rfl⟩)
  · intro n U
    have hL : ∀ m, closure (L m U) ⊆ U := by
      intro m
      unfold L
      rw [hcp m]
      exact iUnion₂_subset fun _ hi => hi
    refine (closure_minimal (t := ⋃ m ∈ Iic n, closure (L m U)) ?_ ?_).trans
      (iUnion₂_subset fun m _ => hL m)
    · exact iUnion₂_mono fun _ _ => subset_closure
    · exact (finite_Iic n).isClosed_biUnion fun _ _ => isClosed_closure
  · intro U hU x hx
    obtain ⟨n, i, hxi, hiU⟩ := exists_basic hb hU hx
    exact ⟨n, mem_iUnion₂.mpr ⟨n, mem_Iic.mpr le_rfl, mem_iUnion₂.mpr ⟨i, hiU, hxi⟩⟩⟩
  · intro m n U V hmn hUV
    exact iUnion₂_mono' fun k hk =>
      ⟨k, le_trans hk hmn, iUnion₂_mono' fun i hi => ⟨i, Subset.trans hi hUV, Subset.rfl⟩⟩

/-- An open set disjoint from a set also misses its closure. -/
theorem avoids_closure {U V : Set X} (hu : IsOpen U) (h : U ⊆ Vᶜ) : U ⊆ (closure V)ᶜ :=
  subset_compl_comm.mpr (closure_minimal (subset_compl_comm.mp h) hu.isClosed_compl)

namespace Stratification

variable (S : Stratification X)

/-- The stratification separates a set from the complement of an open superset. -/
def expand (A W : Set X) : Set X :=
  ⋃ n, S.s n W \ closure (S.s n (closure A)ᶜ)

/-- Expansion is open. -/
theorem isOpen_expand (A W : Set X) : IsOpen (S.expand A W) :=
  isOpen_iUnion fun n => (S.isOpen n W).sdiff isClosed_closure

/-- The expansion contains the given set. -/
theorem subset_expand {A W : Set X} (hw : IsOpen W) (h : A ⊆ W) : A ⊆ S.expand A W := by
  intro x hx
  obtain ⟨n, hn⟩ := S.cover hw (h hx)
  exact mem_iUnion.mpr ⟨n, hn, fun ht => S.small n _ ht (subset_closure hx)⟩

/-- The expansion stays in the open set. -/
theorem expand_subset (A W : Set X) : S.expand A W ⊆ W :=
  iUnion_subset fun n => fun _ hx => S.small n W (subset_closure hx.1)

/-- The only possible points of the closure outside the open set are limit points of
the original set. -/
theorem closure_expand_subset (A W : Set X) : closure (S.expand A W) ⊆ W ∪ closure A := by
  intro x hx
  by_contra h
  obtain ⟨n, hn⟩ := S.cover isClosed_closure.isOpen_compl
    (show x ∈ (closure A)ᶜ from fun ha => h (.inr ha))
  obtain ⟨y, ⟨hy, hy'⟩, hyU⟩ := mem_closure_iff.mp hx _
    ((S.isOpen n (closure A)ᶜ).sdiff (isClosed_closure (s := S.s n W)))
    ⟨hn, fun hxw => h (.inl (S.small n W hxw))⟩
  obtain ⟨m, hym, hym'⟩ := mem_iUnion.mp hyU
  rcases le_total m n with hmn | hnm
  · exact hy' (subset_closure (S.mono hmn Subset.rfl hym))
  · exact hym' (subset_closure (S.mono hnm Subset.rfl hy))

/-- Expansions of two closed sets are disjoint if each of the given open sets misses
the opposite closed set. -/
theorem disjoint_expand {A B U V : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hu : U ⊆ Bᶜ) (hv : V ⊆ Aᶜ) : Disjoint (S.expand A U) (S.expand B V) := by
  unfold expand
  rw [ha.closure_eq, hb.closure_eq]
  refine disjoint_left.mpr ?_
  intro x hx hy
  obtain ⟨m, hm, hm'⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn, hn'⟩ := mem_iUnion.mp hy
  rcases le_total m n with h | h
  · exact hn' (subset_closure (S.mono h hu hm))
  · exact hm' (subset_closure (S.mono h hv hn))

end Stratification

end TopologyByExample.OpenProblems.Op0263

end

end _Consolidated_006
