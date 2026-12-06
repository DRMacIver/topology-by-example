/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch3

/-!
# `Engelking.Ch3.Part1` (part 1 of 7)

This module consolidates 49 items of the library, each in its own section, in dependency order:

* `Engelking.Ch3.S3_1.I3_1_1`
* `Engelking.Ch3.S3_1.I3_1_10`
* `Engelking.Ch3.S3_1.I3_1_2`
* `Engelking.Ch3.S3_1.I3_1_3`
* `Engelking.Ch3.S3_1.I3_1_6`
* `Engelking.Ch3.S3_1.I3_1_8`
* `Engelking.Ch3.S3_1.I3_1_15`
* `Engelking.Ch3.S3_1.I3_1_16`
* `Engelking.Ch3.S3_1.I3_1_17`
* `Engelking.Ch3.S3_1.I3_1_18`
* `Engelking.Ch3.S3_1.I3_1_23`
* `Engelking.Ch3.S3_1.I3_1_24`
* `Engelking.Ch3.S3_1.I3_1_25`
* `Engelking.Ch3.S3_1.I3_1_25_a`
* `Engelking.Ch3.S3_1.I3_1_25_b`
* `Engelking.Ch3.S3_1.I3_1_25_e`
* `Engelking.Ch3.S3_1.I3_1_26_b`
* `Engelking.Ch3.S3_1.I3_1_26_c`
* `Engelking.Ch3.S3_1.I3_1_27`
* `Engelking.Ch3.S3_1.I3_1_27_a`
* `Engelking.Ch3.S3_1.I3_1_27_b`
* `Engelking.Ch3.S3_1.I3_1_27_c`
* `Engelking.Ch3.S3_1.I3_1_27_d`
* `Engelking.Ch3.S3_1.I3_1_27_f`
* `Engelking.Ch3.S3_1.I3_1_4`
* `Engelking.Ch3.S3_1.I3_1_5`
* `Engelking.Ch3.S3_1.I3_1_7`
* `Engelking.Ch3.S3_1.I3_1_9`
* `Engelking.Ch3.S3_1.I3_1_D_base_cover_criterion`
* `Engelking.Ch3.S3_1.I3_1_D_finite_refinement`
* `Engelking.Ch3.S3_1.I3_1_D_nw_bounds`
* `Engelking.Ch3.S3_1.I3_1_D_quasi_compact_cardinality`
* `Engelking.Ch3.S3_1.I3_1_D_quasi_compact_transfer`
* `Engelking.Ch3.S3_1.I3_1_E_b_`
* `Engelking.Ch3.S3_2.I3_2_1`
* `Engelking.Ch3.S3_2.I3_2_16`
* `Engelking.Ch3.S3_2.I3_2_18`
* `Engelking.Ch3.S3_2.I3_2_19`
* `Engelking.Ch3.S3_2.I3_2_20`
* `Engelking.Ch3.S3_2.I3_2_21`
* `Engelking.Ch3.S3_2.I3_2_22`
* `Engelking.Ch3.S3_2.I3_2_8`
* `Engelking.Ch3.S3_2.I3_2_9`
* `Engelking.Ch3.S3_2.I3_2_D_finite_product`
* `Engelking.Ch3.S3_2.I3_2_D_hereditary`
* `Engelking.Ch3.S3_2.I3_2_D_weierstrass`
* `Engelking.Ch3.S3_3.I3_3_2`
* `Engelking.Ch3.S3_3.I3_3_8`
* `Engelking.Ch3.S3_3.I3_3_15`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I3_1_1

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.1.1. A Hausdorff space is compact exactly when every indexed family of closed
sets with the finite intersection property has nonempty intersection. -/
theorem isCompactSpace_iff_closed_fip_iInter_nonempty {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsCompactSpace X ↔ ∀ {S : Type u} (F : S → Set X), (∀ s, IsClosed (F s)) →
      FiniteIntersectionProperty F → (⋂ s, F s).Nonempty := by
  classical
  unfold IsCompactSpace
  constructor
  · -- Compact to FIP: if the intersection were empty, the complements would cover `X`,
    -- a finite subcover would make some finite intersection empty, contradicting the FIP.
    intro h S F hF hfip
    obtain ⟨-, hC⟩ := h
    obtain ⟨⟨s0⟩, hfip'⟩ := hfip
    by_contra hne
    rw [Set.not_nonempty_iff_eq_empty] at hne
    have hcov : univ ⊆ ⋃ s, (F s)ᶜ := by
      intro x _
      have hx : ¬ ∀ s, x ∈ F s := fun h' => by
        have hmem : x ∈ ⋂ s, F s := mem_iInter.2 h'
        simp [hne] at hmem
      simpa using hx
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun s => (F s)ᶜ)
      (fun s => (hF s).isOpen_compl) hcov
    obtain ⟨x, hx⟩ := hfip' (insert s0 t) (Finset.insert_nonempty _ _)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht (mem_univ x))
    exact hxi (mem_iInter₂.1 hx i (Finset.mem_insert_of_mem hi))
  · -- FIP to compact: given an open cover with no finite subcover, the complements form a
    -- family of closed sets with the FIP and empty intersection, a contradiction.
    intro h
    refine ⟨inferInstance, ⟨?_⟩⟩
    refine isCompact_of_finite_subcover fun U hU hcov => ?_
    by_contra hne
    simp only [not_exists] at hne
    have hfip : FiniteIntersectionProperty (fun i => (U i)ᶜ) := by
      refine ⟨?_, fun T _ => ?_⟩
      · obtain ⟨x, -, -⟩ := Set.not_subset.1 (hne ∅)
        obtain ⟨i, -⟩ := mem_iUnion.1 (hcov (mem_univ x))
        exact ⟨i⟩
      · by_contra hne'
        apply hne T
        intro x _
        by_contra hxn
        apply hne'
        have key : ∀ i ∈ T, x ∉ U i := fun i hi hUi => hxn (mem_iUnion₂.2 ⟨i, hi, hUi⟩)
        exact ⟨x, mem_iInter₂.2 fun i hi => key i hi⟩
    obtain ⟨x, hx⟩ := h (fun i => (U i)ᶜ) (fun i => (hU i).isClosed_compl) hfip
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ x))
    exact mem_iInter.1 hx i hi

end Engelking

end I3_1_1

section I3_1_10

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.1.10. A continuous surjective image of a compact space is compact, provided the
target is Hausdorff. -/
theorem isCompactSpace_of_continuous_surjective_image {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : IsCompactSpace X) [T2Space Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    IsCompactSpace Y := by
  -- The Hausdorff part is the instance `T2Space Y`; compactness is the cover argument below.
  refine isCompactSpace_iff.mpr ⟨inferInstance, ⟨?_⟩⟩
  -- Take an arbitrary open cover `{U i}` of `Y`, with index type in the universe of `Y`.
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  -- Pull the cover back along `f`: the sets `f⁻¹(U i)` are open and cover `X`.
  have hcovX : (univ : Set X) ⊆ ⋃ i, f ⁻¹' (U i) := by
    intro x _
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (f x)))
    exact mem_iUnion.mpr ⟨i, hi⟩
  have hUX : ∀ i, IsOpen (f ⁻¹' (U i)) := fun i => (hU i).preimage hf
  -- Compactness of `X` gives a finite subfamily covering `X`.
  have : CompactSpace X := (isCompactSpace_iff.mp hX).2
  obtain ⟨t, ht⟩ := (isCompact_univ : IsCompact (univ : Set X)).elim_finite_subcover
    (fun i => f ⁻¹' (U i)) hUX hcovX
  refine ⟨t, ?_⟩
  -- Surjectivity transfers the finite subcover back down to `Y`.
  intro y _
  obtain ⟨x, rfl⟩ := hsurj y
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  exact mem_iUnion₂.mpr ⟨i, hi, hxi⟩

end Engelking

end I3_1_10

section I3_1_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.2. A closed subset of a compact space, with the subspace topology, is again a
compact space. -/
theorem isCompactSpace_subtype_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : Engelking.IsCompactSpace X) {M : Set X} (hM : IsClosed M) :
    Engelking.IsCompactSpace ↥M := by
  obtain ⟨hT, hC⟩ := isCompactSpace_iff.1 hX
  have := hT
  have := hC
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hM.isCompact⟩

end Engelking

end I3_1_2

section I3_1_3

open Set Topology
namespace Engelking

/-- Engelking 3.1.3. If a subset `A` of a space `X` is compact, then from any indexed family of open
sets whose union contains `A` one can pick finitely many members whose union still contains `A`. -/
theorem isCompact_exists_finite_subcover {X : Type*} [TopologicalSpace X] {S : Type*}
    {A : Set X} (hA : IsCompact A) (U : S → Set X) (hU : ∀ s, IsOpen (U s))
    (hcov : A ⊆ ⋃ s, U s) :
    ∃ T : Set S, T.Finite ∧ A ⊆ ⋃ s ∈ T, U s := by
  -- Compactness gives a finite subfamily covering `A`; a finset is in particular a finite set.
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover U hU hcov
  exact ⟨(t : Set S), t.finite_toSet, ht⟩

end Engelking

end I3_1_3

section I3_1_6

open Set Topology

namespace Engelking

universe u

/-- Pointwise separation implies the separation of a compact set from an arbitrary set `B`:
if each point of the compact set `A` has an open neighbourhood disjoint from an open set around
`B`, finitely many such neighbourhoods cover `A`, and their union and the intersection of the
corresponding `B`-neighbourhoods are the required sets. -/
private lemma separated_of_pointwise {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsCompact A)
    (H : ∀ x ∈ A, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ B ⊆ V ∧ U ∩ V = ∅) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  choose! U V hUo hVo hxU hBV hUV using H
  have hcov : A ⊆ ⋃ s : A, U (s : X) := fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, hxU x hx⟩
  obtain ⟨T, hTfin, hTcov⟩ :=
    isCompact_exists_finite_subcover hA (fun s : A => U (s : X)) (fun s => hUo s s.2) hcov
  refine ⟨⋃ s ∈ T, U (s : X), ⋂ s ∈ T, V (s : X), ?_, hTfin.isOpen_biInter ?_, hTcov, ?_, ?_⟩
  · exact isOpen_biUnion fun s _ => hUo s s.2
  · exact fun s _ => hVo s s.2
  · exact subset_iInter₂ fun s hs => hBV s s.2
  · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    obtain ⟨hx1, hx2⟩ := hx
    obtain ⟨s, hsT, hxs⟩ := mem_iUnion₂.1 hx1
    have hxV : x ∈ V (s : X) := mem_iInter₂.1 hx2 s hsT
    exact (Set.eq_empty_iff_forall_notMem.1 (hUV s s.2)) x ⟨hxs, hxV⟩

/-- Engelking 3.1.6. A compact set and a disjoint closed set can be separated by disjoint open
sets in a regular space: if `A` is compact, `B` is closed and `A ∩ B = ∅`, then there are open sets
`U ⊇ A` and `V ⊇ B` with `U ∩ V = ∅`. -/
theorem isCompact_isClosed_separated_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) {A B : Set X} (hA : IsCompact A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  unfold IsRegularSpace at hX
  refine separated_of_pointwise hA fun x hx => ?_
  have hxB : x ∉ B := fun h => (Set.eq_empty_iff_forall_notMem.1 hAB) x ⟨hx, h⟩
  obtain ⟨U₁, U₂, h1, h2, hx1, hB2, hd⟩ := hX.2 x B hB hxB
  exact ⟨U₁, U₂, h1, h2, hx1, hB2, hd⟩

/-- Engelking 3.1.6. The same separation holds in a Hausdorff space when both sets are compact:
if `A` and `B` are disjoint compact sets in a Hausdorff space, there are disjoint open sets
`U ⊇ A` and `V ⊇ B`. No regularity is assumed. -/
theorem isCompact_isCompact_separated_of_t2Space {X : Type u} [TopologicalSpace X] [T2Space X]
    {A B : Set X} (hA : IsCompact A) (hB : IsCompact B) (hAB : A ∩ B = ∅) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  refine separated_of_pointwise hA fun x hx => ?_
  have hxB : x ∉ B := fun h => (Set.eq_empty_iff_forall_notMem.1 hAB) x ⟨hx, h⟩
  -- One-point observation: a compact set and a point outside it are separated in a Hausdorff space.
  obtain ⟨W, W', hW, hW', hBW, hxW', hd⟩ := hB.separation_of_notMem hxB
  exact ⟨W', W, hW', hW, hxW', hBW, Set.disjoint_iff_inter_eq_empty.1 hd.symm⟩

end Engelking

end I3_1_6

section I3_1_8

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.8. In a Hausdorff space, every compact subspace is a closed subset. -/
theorem isClosed_of_isCompact_of_t2Space {X : Type u} [TopologicalSpace X] [T2Space X]
    {A : Set X} (hA : IsCompact A) : IsClosed A := by
  -- Show the complement is open: each point outside `A` has an open neighbourhood disjoint from `A`,
  -- obtained by separating the compact set `A` from the compact singleton `{x}` (Engelking 3.1.6).
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hAx : Disjoint A {x} := Set.disjoint_singleton_right.2 hx
  obtain ⟨U, V, hU, hV, hAU, hxV, hUV⟩ :=
    isCompact_isCompact_separated_of_t2Space hA isCompact_singleton (Set.disjoint_iff_inter_eq_empty.1 hAx)
  refine ⟨V, fun y hy hyA => ?_, hV, hxV (mem_singleton x)⟩
  exact (Set.eq_empty_iff_forall_notMem.1 hUV) y ⟨hAU hyA, hy⟩

end Engelking

end I3_1_8

section I3_1_15

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.1.15. If a compact set `A` in `X` and a point `y` of `Y` lie inside an open set `W`
of the product, then `A × {y}` lies in a box `U × V` of open sets contained in `W`. -/
theorem exists_open_prod_between_isCompact_prod_singleton {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set X} (hA : IsCompact A) (y : Y)
    {W : Set (X × Y)} (hW : IsOpen W) (hAW : A ×ˢ ({y} : Set Y) ⊆ W) :
    ∃ U : Set X, ∃ V : Set Y, IsOpen U ∧ IsOpen V ∧
      A ×ˢ ({y} : Set Y) ⊆ U ×ˢ V ∧ U ×ˢ V ⊆ W := by
  -- The book covers `A` by finitely many boxes `U_x × V_x` and takes unions of the `U_x` and
  -- intersections of the `V_x`. Mathlib's generalized tube lemma packages exactly this argument.
  obtain ⟨U, V, hU, hV, hAU, hyV, hUVW⟩ :=
    generalized_tube_lemma hA (isCompact_singleton (x := y)) hW hAW
  refine ⟨U, V, hU, hV, ?_, hUVW⟩
  rintro ⟨x, z⟩ ⟨hxA, hzy⟩
  exact ⟨hAU hxA, hyV (Set.mem_singleton_iff.1 hzy ▸ Set.mem_singleton y)⟩

end Engelking

end I3_1_15

section I3_1_16

open Set Topology
namespace Engelking

universe u

/-- A topology on `Option X` (the space `X` together with one extra point `none`): every set not
containing `none` is open, and a set `U` containing `none` is open when its trace on `X` belongs to
the filter `F`. -/
private abbrev testTopology_I3_1_16 {X : Type u} (F : Filter X) : TopologicalSpace (Option X) where
  IsOpen U := none ∈ U → Option.some ⁻¹' U ∈ F
  isOpen_univ := fun _ => by
    simp only [Set.preimage_univ]
    exact Filter.univ_mem
  isOpen_inter U V hU hV h := Filter.inter_mem (hU h.1) (hV h.2)
  isOpen_sUnion S hS h := by
    obtain ⟨U, hU, hn⟩ := Set.mem_sUnion.1 h
    exact Filter.mem_of_superset (hS U hU hn) (fun x hx => ⟨U, hU, hx⟩)

private theorem testTopology_isOpen_iff_I3_1_16 {X : Type u} {F : Filter X} {U : Set (Option X)} :
    IsOpen[testTopology_I3_1_16 F] U ↔ (none ∈ U → Option.some ⁻¹' U ∈ F) :=
  Iff.rfl

/-- The test space is `T₁` as soon as each point of `X` is separated from the others by a set of `F`. -/
private theorem testSpace_t1_I3_1_16 {X : Type u} (F : Filter X) (hF : ∀ x : X, ({x}ᶜ : Set X) ∈ F) :
    @T1Space (Option X) (testTopology_I3_1_16 F) := by
  let _inst : TopologicalSpace (Option X) := testTopology_I3_1_16 F
  refine ⟨fun y => ?_⟩
  refine isOpen_compl_iff.1 ?_
  refine (testTopology_isOpen_iff_I3_1_16 (F := F)).2 (fun h => ?_)
  rcases y with _ | x
  · exact (h (Set.mem_singleton _)).elim
  · have hpre : Option.some ⁻¹' ({some x}ᶜ : Set (Option X)) = ({x}ᶜ : Set X) := by
      ext z
      simp
    rw [hpre]
    exact hF x

/-- The test space is normal. -/
private theorem testSpace_normal_I3_1_16 {X : Type u} (F : Filter X) (hF : ∀ x : X, ({x}ᶜ : Set X) ∈ F) :
    @IsNormalSpace (Option X) (testTopology_I3_1_16 F) := by
  let _inst : TopologicalSpace (Option X) := testTopology_I3_1_16 F
  unfold IsNormalSpace
  refine ⟨testSpace_t1_I3_1_16 F hF, fun A B hA hB hAB => ?_⟩
  have hdisj : ∀ z, z ∈ A → z ∈ B → False := fun z h1 h2 => by
    have h3 : z ∈ A ∩ B := ⟨h1, h2⟩
    rw [hAB] at h3
    simp at h3
  by_cases hnB : (none : Option X) ∈ B
  · have hnA : (none : Option X) ∉ A := fun hnA => hdisj none hnA hnB
    have hAo : IsOpen A :=
      (testTopology_isOpen_iff_I3_1_16 (F := F)).2 (fun h => absurd h hnA)
    refine ⟨A, Aᶜ, hAo, hA.isOpen_compl, subset_rfl, fun b hb ha => hdisj b ha hb, ?_⟩
    exact Set.inter_compl_self A
  · have hBo : IsOpen B :=
      (testTopology_isOpen_iff_I3_1_16 (F := F)).2 (fun h => absurd h hnB)
    refine ⟨Bᶜ, B, hB.isOpen_compl, hBo, fun a ha hb => hdisj a ha hb, subset_rfl, ?_⟩
    exact Set.compl_inter_self B

/-- Engelking 3.1.16, implication (i) ⇒ (ii). If a Hausdorff space `X` is compact, then the
projection `X × Y → Y` is a closed mapping for every topological space `Y` in the same universe.
Closed mappings include continuity, as in the glossary (§1.4). -/
theorem projection_isClosedMapping_of_isCompactSpace {X : Type u} [TopologicalSpace X] [T2Space X]
    (hX : IsCompactSpace X) :
    ∀ (Y : Type u) [TopologicalSpace Y], IsClosedMapping (Prod.snd : X × Y → Y) := by
  intro Y _
  have : CompactSpace X := ((Engelking.isCompactSpace_iff).1 hX).2
  unfold IsClosedMapping
  exact ⟨continuous_snd, fun A hA => isClosedMap_snd_of_compactSpace A hA⟩

/-- Engelking 3.1.16, implication (ii) ⇒ (iii). If the projection `X × Y → Y` is a closed mapping for
every topological space `Y`, then it is one for every normal space `Y`. This is immediate from the
hypothesis, since the normal spaces form a subclass of the spaces. -/
theorem projection_isClosedMapping_of_normal {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : ∀ (Y : Type u) [TopologicalSpace Y], IsClosedMapping (Prod.snd : X × Y → Y)) :
    ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      IsClosedMapping (Prod.snd : X × Y → Y) := by
  intro Y _ _
  exact h Y

/-- Engelking 3.1.16, implication (iii) ⇒ (i). If a Hausdorff space `X` has the property that the
projection `X × Y → Y` is closed for every normal space `Y` (in the same universe), then `X` is
compact. The proof uses a normal test space built from `X` together with an extra point, and
a family of closed sets with the finite intersection property. -/
theorem isCompactSpace_of_projection_isClosedMapping_normal {X : Type u} [TopologicalSpace X]
    [T2Space X]
    (h : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      IsClosedMapping (Prod.snd : X × Y → Y)) :
    IsCompactSpace X := by
  rw [Engelking.isCompactSpace_iff]
  refine ⟨inferInstance, ?_⟩
  rw [← isCompact_univ_iff, isCompact_iff_ultrafilter_le_nhds]
  intro f _
  by_contra hcon
  have hnc : ∀ x : X, ¬ (f : Filter X) ≤ 𝓝 x := fun x hx => hcon ⟨x, Set.mem_univ x, hx⟩
  -- Every point has a neighbourhood whose complement lies in the ultrafilter.
  have hT1 : ∀ x : X, ({x}ᶜ : Set X) ∈ (f : Filter X) := by
    intro x
    have hx := hnc x
    rw [Filter.le_def] at hx
    obtain ⟨s, hs⟩ := not_forall.1 hx
    obtain ⟨hs1, hsf⟩ := not_imp.1 hs
    obtain ⟨t, hts, _, hxt⟩ := mem_nhds_iff.1 hs1
    have htf : t ∉ (f : Filter X) := fun ht => hsf (Filter.mem_of_superset ht hts)
    have htc : tᶜ ∈ (f : Filter X) := (f.mem_or_compl_mem t).resolve_left htf
    refine Filter.mem_of_superset htc (fun y hy hyx => hy ?_)
    rw [Set.mem_singleton_iff.1 hyx]
    exact hxt
  let _inst : TopologicalSpace (Option X) := testTopology_I3_1_16 (f : Filter X)
  have hN : IsNormalSpace (Option X) := testSpace_normal_I3_1_16 (f : Filter X) hT1
  have hclosed := (h (Option X) hN).2
  have hmemD : ∀ x : X, ((x, some x) : X × Option X) ∈
      closure (Set.range fun y : X => ((y, some y) : X × Option X)) :=
    fun x => subset_closure ⟨x, rfl⟩
  have hsubset : Set.range (fun x : X => (some x : Option X)) ⊆
      Prod.snd '' closure (Set.range fun y : X => ((y, some y) : X × Option X)) := by
    rintro _ ⟨x, rfl⟩
    exact ⟨(x, some x), hmemD x, rfl⟩
  have hnone_cl : (none : Option X) ∈ closure (Set.range fun x : X => (some x : Option X)) := by
    rw [mem_closure_iff]
    intro U hU hnU
    have hpre : Option.some ⁻¹' U ∈ (f : Filter X) :=
      (testTopology_isOpen_iff_I3_1_16 (F := (f : Filter X))).1 hU hnU
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hpre
    exact ⟨some x, hx, Set.mem_range_self x⟩
  have hC := hclosed (closure (Set.range fun y : X => ((y, some y) : X × Option X)))
    isClosed_closure
  have hnone : (none : Option X) ∈
      Prod.snd '' closure (Set.range fun y : X => ((y, some y) : X × Option X)) :=
    closure_minimal hsubset hC hnone_cl
  obtain ⟨⟨x0, y⟩, hp, hpn⟩ := hnone
  change y = none at hpn
  subst hpn
  have hclaim : ∀ A ∈ (f : Filter X), x0 ∈ closure A := by
    intro A hA
    rw [mem_closure_iff]
    intro U hU hx0U
    have hV : IsOpen (insert (none : Option X) (Option.some '' A)) := by
      refine (testTopology_isOpen_iff_I3_1_16 (F := (f : Filter X))).2 (fun _ => ?_)
      refine Filter.mem_of_superset hA (fun a ha => ?_)
      exact Set.mem_insert_of_mem _ ⟨a, ha, rfl⟩
    have hW : IsOpen (U ×ˢ insert (none : Option X) (Option.some '' A)) := hU.prod hV
    have hmem : ((x0, none) : X × Option X) ∈ U ×ˢ insert (none : Option X) (Option.some '' A) :=
      ⟨hx0U, Set.mem_insert _ _⟩
    obtain ⟨p, hpW, hpD⟩ := mem_closure_iff.1 hp _ hW hmem
    obtain ⟨x, rfl⟩ := hpD
    obtain ⟨hxU, hsV⟩ := hpW
    have hsV' : some x = none ∨ ∃ a, a ∈ A ∧ some a = some x := hsV
    rcases hsV' with h1 | ⟨a, ha, hax⟩
    · exact absurd h1 (Option.some_ne_none x)
    · have hax' : a = x := Option.some.inj hax
      rw [hax'] at ha
      exact ⟨x, hxU, ha⟩
  have hconv : (f : Filter X) ≤ 𝓝 x0 := by
    rw [Filter.le_def]
    intro N hN
    by_contra hNf
    have hNc : Nᶜ ∈ (f : Filter X) := (f.mem_or_compl_mem N).resolve_left hNf
    obtain ⟨z, hzN, hzNc⟩ := (mem_closure_iff_nhds.1 (hclaim Nᶜ hNc)) N hN
    exact hzNc hzN
  exact hcon ⟨x0, Set.mem_univ x0, hconv⟩

end Engelking

end I3_1_16

section I3_1_17

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.17 (cited, not proved here; Problem 3.12.14(a)). A slight change in the proof of
3.1.16 (iii) ⇒ (i): for every Hausdorff space `X` that is not compact there is a compact space `Y` with
`w(Y) ≤ w(X)` such that the projection `X × Y → Y` is not closed. (Corrected, D4: the earlier version
only asserted that some compact `Y` with `w(Y) ≤ w(X)` exists.) -/
def Cited.exists_compact_weight_le_not_isClosedMapping_snd : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], T2Space X → ¬ IsCompactSpace X →
    ∃ (Y : Type u) (_ : TopologicalSpace Y), IsCompactSpace Y ∧ weight Y ≤ weight X ∧
      ¬ IsClosedMapping (Prod.snd : X × Y → Y)

/-- Compact `X` gives closed projections along every space `Y`: the projection is closed when the
first factor is compact (Mathlib's `isClosedMap_snd_of_compactSpace`). -/
private theorem forward_isClosedMapping_snd {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (Y : Type u) [TopologicalSpace Y] :
    IsClosedMapping (Prod.snd : X × Y → Y) := by
  obtain ⟨_, _⟩ := hX
  rw [isClosedMapping_iff]
  exact ⟨continuous_snd, isClosedMap_snd_of_compactSpace⟩

/-- Engelking 3.1.17. For a Hausdorff space `X`, compactness is equivalent to the closedness of
the projections `X × Y → Y` along all compact spaces `Y` of weight at most `w(X)`. The
converse direction uses the cited test space (`Cited.exists_compact_weight_le_not_isClosedMapping_snd`),
and the forward direction is the implication (i) ⇒ (ii) of 3.1.16. -/
theorem isCompactSpace_iff_forall_isClosedMapping_snd_of_weight_le {X : Type u}
    [TopologicalSpace X] [T2Space X] (hY : Cited.exists_compact_weight_le_not_isClosedMapping_snd.{u}) :
    IsCompactSpace X ↔
      ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
        IsClosedMapping (Prod.snd : X × Y → Y) := by
  constructor
  · intro hX Y _ _ _
    exact forward_isClosedMapping_snd hX Y
  · intro h
    -- Contrapositive: if `X` is not compact, the cited test space `Y` has `w(Y) ≤ w(X)` and
    -- the projection is not closed, which contradicts the hypothesis `h`.
    by_contra hX
    obtain ⟨Y, tY, hYc, hw, hnot⟩ := hY X inferInstance hX
    exact hnot (h Y hYc hw)

end Engelking

end I3_1_17

section I3_1_18

open Set Topology Cardinal
namespace Engelking

universe u

/-- A finite-subset bound: if `α` has at most `m` elements and `m` is infinite, then so does
the type of finite subsets of `α`. -/
private theorem mk_finset_le_of_aleph0_le {α : Type u} {m : Cardinal.{u}} (hm : ℵ₀ ≤ m)
    (h : #α ≤ m) : #(Finset α) ≤ m := by
  rcases finite_or_infinite α with hα | hα
  · have := Fintype.ofFinite α
    exact (Cardinal.lt_aleph0_iff_finite.2 inferInstance).le.trans hm
  · rw [Cardinal.mk_finset_of_infinite]
    exact h

/-- Finite intersections of a family `S` of sets form a base of the topology generated by `S`,
so when `S` has at most `m` members (and `m` is infinite) the generated topology has weight at most
`m`. -/
private theorem weight_generateFrom_le {X : Type u} (S : Set (Set X)) {m : Cardinal.{u}}
    (hm : ℵ₀ ≤ m) (hS : #S ≤ m) :
    @weight X (TopologicalSpace.generateFrom S) ≤ m := by
  classical
  let _ : TopologicalSpace X := TopologicalSpace.generateFrom S
  have hB : IsBase ((fun f => ⋂₀ f) '' {f : Set (Set X) | f.Finite ∧ f ⊆ S}) :=
    isBase_iff_isTopologicalBasis.2 (TopologicalSpace.isTopologicalBasis_of_subbasis rfl)
  refine (weight_le_mk hB).trans ?_
  refine (mk_image_le).trans ?_
  -- the finite subfamilies of `S` are images of finsets of `S`
  let g : Finset S → ↥{f : Set (Set X) | f.Finite ∧ f ⊆ S} := fun A =>
    ⟨((A.map (Function.Embedding.subtype (· ∈ S)) : Finset (Set X)) : Set (Set X)), by
      refine ⟨Finset.finite_toSet _, fun s hs => ?_⟩
      obtain ⟨a, _, rfl⟩ := Finset.mem_map.1 (Finset.mem_coe.1 hs)
      exact a.2⟩
  have hsurj : Function.Surjective g := by
    rintro ⟨f, hfin, hfS⟩
    refine ⟨Finset.subtype (· ∈ S) hfin.toFinset, Subtype.ext ?_⟩
    show ((Finset.map (Function.Embedding.subtype (· ∈ S))
      (Finset.subtype (· ∈ S) hfin.toFinset) : Finset (Set X)) : Set (Set X)) = f
    rw [Finset.subtype_map_of_mem]
    · exact hfin.coe_toFinset
    · intro s hs
      exact hfS (hfin.mem_toFinset.1 hs)
  have hle : #↥{f : Set (Set X) | f.Finite ∧ f ⊆ S} ≤ #(Finset S) :=
    Cardinal.mk_le_of_surjective hsurj
  exact hle.trans (mk_finset_le_of_aleph0_le hm hS)

/-- The Hausdorff topology `O₂` used in the proof of 3.1.18, obtained from a network of size `m`
in an infinite cardinal `m`. -/
private theorem exists_generateFrom_t2 {X : Type u} [TopologicalSpace X] [T2Space X]
    (𝒩 : Set (Set X)) (hN : IsNetwork 𝒩) (hinf : ℵ₀ ≤ #𝒩) :
    ∃ S : Set (Set X), (∀ s ∈ S, IsOpen s) ∧ #S ≤ #𝒩 ∧
      @T2Space X (TopologicalSpace.generateFrom S) := by
  -- for each pair of members of `𝒩`, choose disjoint open sets around them (if possible)
  have hpair : ∀ p : ↥𝒩 × ↥𝒩, ∃ q : Set X × Set X,
      IsOpen q.1 ∧ IsOpen q.2 ∧
      ((∃ U₁ U₂ : Set X, IsOpen U₁ ∧ IsOpen U₂ ∧ (p.1 : Set X) ⊆ U₁ ∧ (p.2 : Set X) ⊆ U₂ ∧
          Disjoint U₁ U₂) →
        ((p.1 : Set X) ⊆ q.1 ∧ (p.2 : Set X) ⊆ q.2 ∧ Disjoint q.1 q.2)) := by
    intro p
    by_cases h : ∃ U₁ U₂ : Set X, IsOpen U₁ ∧ IsOpen U₂ ∧ (p.1 : Set X) ⊆ U₁ ∧
        (p.2 : Set X) ⊆ U₂ ∧ Disjoint U₁ U₂
    · obtain ⟨U₁, U₂, h₁, h₂, h₃, h₄, h₅⟩ := h
      exact ⟨(U₁, U₂), h₁, h₂, fun _ => ⟨h₃, h₄, h₅⟩⟩
    · exact ⟨(∅, ∅), isOpen_empty, isOpen_empty, fun h' => absurd h' h⟩
  choose G hG using hpair
  let S : Set (Set X) :=
    Set.range (fun p => (G p).1) ∪ Set.range (fun p => (G p).2)
  have hopen : ∀ s ∈ S, IsOpen s := by
    rintro s (⟨p, rfl⟩ | ⟨p, rfl⟩)
    · exact (hG p).1
    · exact (hG p).2.1
  have hcardS : #S ≤ #𝒩 := by
    have hprod : #(↥𝒩 × ↥𝒩) = #𝒩 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mul_eq_self hinf]
    calc #S ≤ #(Set.range (fun p => (G p).1)) + #(Set.range (fun p => (G p).2)) :=
          Cardinal.mk_union_le _ _
      _ ≤ #(↥𝒩 × ↥𝒩) + #(↥𝒩 × ↥𝒩) := add_le_add Cardinal.mk_range_le Cardinal.mk_range_le
      _ = #𝒩 := by rw [hprod, Cardinal.add_eq_self hinf]
  have hsep : ∀ x y : X, x ≠ y →
      ∃ u v : Set X, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v :=
    fun x y h => t2_separation h
  refine ⟨S, hopen, hcardS, @T2Space.mk X (TopologicalSpace.generateFrom S) (fun x y hxy => ?_)⟩
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := hsep x y hxy
  obtain ⟨M1, hM1, hxM1, hM1u⟩ := hN x u ⟨hu, hxu⟩
  obtain ⟨M2, hM2, hyM2, hM2v⟩ := hN y v ⟨hv, hyv⟩
  let p : ↥𝒩 × ↥𝒩 := (⟨M1, hM1⟩, ⟨M2, hM2⟩)
  obtain ⟨_, _, hpr⟩ := hG p
  obtain ⟨hsub1, hsub2, hdisj⟩ := hpr ⟨u, v, hu, hv, hM1u, hM2v, huv⟩
  refine ⟨(G p).1, (G p).2,
    TopologicalSpace.isOpen_generateFrom_of_mem (Set.mem_union_left _ (Set.mem_range_self p)),
    TopologicalSpace.isOpen_generateFrom_of_mem (Set.mem_union_right _ (Set.mem_range_self p)),
    hsub1 hxM1, hsub2 hyM2, hdisj⟩

/-- Engelking 3.1.18. Every Hausdorff space `X` admits a continuous one-to-one map onto a
Hausdorff space `Y` whose weight is at most the network weight of `X`. The space `Y` lives in
the same universe as `X`, as in the rest of the chapter (D6). -/
theorem exists_continuous_injective_surjective_t2Space_weight_le_networkWeight
    {X : Type u} [TopologicalSpace X] [T2Space X] :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), T2Space Y ∧
      ∃ f : X → Y, Continuous f ∧ Function.Injective f ∧ Function.Surjective f ∧
        weight Y ≤ networkWeight X := by
  obtain ⟨𝒩, hN, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  rcases lt_or_ge (Cardinal.mk 𝒩) ℵ₀ with hfin | hinf
  · -- finite network: `X` is finite and discrete, and it is its own witness
    have hfinN : Finite ↥𝒩 := Cardinal.lt_aleph0_iff_finite.1 hfin
    have hinj : Function.Injective
        (fun x : X => ({M : ↥𝒩 | x ∈ (M : Set X)} : Set ↥𝒩)) := by
      intro x y hxy
      by_contra hne
      obtain ⟨M, hM, hxM, hMsub⟩ := hN x {y}ᶜ ⟨isOpen_compl_singleton, hne⟩
      have hy : y ∉ M := fun hyM => hMsub hyM rfl
      have h2 := Set.ext_iff.1 hxy ⟨M, hM⟩
      simp only [Set.mem_ofPred_eq] at h2
      exact hy (h2.1 hxM)
    have : Finite X := Finite.of_injective _ hinj
    have : DiscreteTopology X := Finite.instDiscreteTopology
    have hsing : ∀ x : X, ∃ M ∈ 𝒩, x ∈ M ∧ M ⊆ {x} :=
      fun x => hN x {x} ⟨isOpen_discrete _, rfl⟩
    choose M hMmem hxM hMsub using hsing
    have hXle : #X ≤ Cardinal.mk 𝒩 := by
      refine Cardinal.mk_le_of_injective (f := fun x => (⟨M x, hMmem x⟩ : ↥𝒩)) ?_
      intro x y h
      have hv : M x = M y := congrArg Subtype.val h
      have hx : ({x} : Set X) = M x :=
        Set.Subset.antisymm (Set.singleton_subset_iff.2 (hxM x)) (hMsub x)
      have hy : ({y} : Set X) = M y :=
        Set.Subset.antisymm (Set.singleton_subset_iff.2 (hxM y)) (hMsub y)
      exact Set.singleton_eq_singleton_iff.1 (hx.trans (hv.trans hy.symm))
    refine ⟨X, ‹_›, ‹_›, id, continuous_id, Function.injective_id, Function.surjective_id, ?_⟩
    rw [← hcard]
    have hset : {s : Set X | ∃ x, s = {x}} = Set.range (fun x : X => ({x} : Set X)) := by
      ext s
      exact ⟨fun ⟨x, hx⟩ => ⟨x, hx.symm⟩, fun ⟨x, hx⟩ => ⟨x, hx.symm⟩⟩
    have hB := isBase_iff_isTopologicalBasis.2 (isTopologicalBasis_singletons X)
    calc weight X ≤ Cardinal.mk {s : Set X | ∃ x, s = {x}} := weight_le_mk hB
      _ = Cardinal.mk (Set.range (fun x : X => ({x} : Set X))) := by rw [hset]
      _ ≤ #X := Cardinal.mk_range_le
      _ ≤ Cardinal.mk 𝒩 := hXle
  · -- infinite network: the topology generated by the chosen sets
    obtain ⟨S, hS, hcardS, hT2⟩ := exists_generateFrom_t2 𝒩 hN hinf
    refine ⟨X, TopologicalSpace.generateFrom S, hT2, id, ?_, Function.injective_id,
      Function.surjective_id, ?_⟩
    · exact continuous_generateFrom_iff.2 fun s hs => hS s hs
    · rw [← hcard]
      exact weight_generateFrom_le S hinf hcardS

end Engelking

end I3_1_18

section I3_1_23

open Set Topology
namespace Engelking

universe u v

/-- Index type for the net of an ultrafilter `U`: members of `U`, ordered by reverse inclusion
(a larger index means a smaller set). -/
private abbrev UltIdx_I3_1_23 {X : Type u} (U : Ultrafilter X) : Type u :=
  OrderDual {A : Set X // A ∈ U}

/-- The set attached to an index of the ultrafilter net. -/
private def ultSet_I3_1_23 {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx_I3_1_23 U)) : Set X :=
  (OrderDual.ofDual σ.down).1

private theorem ultSet_mem_I3_1_23 {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx_I3_1_23 U)) :
    ultSet_I3_1_23 σ ∈ U :=
  (OrderDual.ofDual σ.down).2

private theorem ultSet_nonempty_I3_1_23 {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx_I3_1_23 U)) :
    (ultSet_I3_1_23 σ).Nonempty :=
  Ultrafilter.nonempty_of_mem (ultSet_mem_I3_1_23 σ)

/-- Directedness of the ultrafilter index: the intersection of two members of `U` is again
a member, and it is above both of them. -/
private instance ultIdx_isDirected_I3_1_23 {X : Type u} {U : Ultrafilter X} :
    IsDirected (ULift.{v} (UltIdx_I3_1_23 U)) (· ≤ ·) where
  directed a b :=
    ⟨ULift.up (OrderDual.toDual ⟨ultSet_I3_1_23 a ∩ ultSet_I3_1_23 b, Filter.inter_mem (ultSet_mem_I3_1_23 a) (ultSet_mem_I3_1_23 b)⟩),
      Set.inter_subset_left, Set.inter_subset_right⟩

/-- The net indexed by the members of an ultrafilter, with a chosen point in each member. -/
private noncomputable def ultNet_I3_1_23 {X : Type u} (U : Ultrafilter X) : Net.{u, max u v} X where
  Idx := ULift.{v} (UltIdx_I3_1_23 U)
  pt σ := (ultSet_nonempty_I3_1_23 σ).some
  nonempty := ⟨ULift.up (OrderDual.toDual ⟨univ, Filter.univ_mem⟩)⟩

/-- A cluster point of the ultrafilter net is a limit of the ultrafilter. -/
private theorem ultrafilter_le_nhds_of_isCluster_I3_1_23 {X : Type u} [TopologicalSpace X]
    (U : Ultrafilter X) (x : X) (hx : (ultNet_I3_1_23.{u, v} U).IsCluster x) :
    (U : Filter X) ≤ 𝓝 x := by
  have hopen : ∀ O : Set X, IsOpen O → x ∈ O → O ∈ U := by
    intro O hO hxO
    by_contra hnot
    have hc : Oᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.2 hnot
    obtain ⟨σ, hσ, hpt⟩ := hx O ⟨hO, hxO⟩ (ULift.up (OrderDual.toDual ⟨Oᶜ, hc⟩))
    have hsub : ultSet_I3_1_23 σ ⊆ Oᶜ := hσ
    exact hsub (ultSet_nonempty_I3_1_23 σ).some_mem hpt
  intro V hV
  obtain ⟨O, hOV, hOo, hxO⟩ := mem_nhds_iff.1 hV
  exact Filter.mem_of_superset (hopen O hOo hxO) hOV

/-- Engelking 3.1.23. A Hausdorff space is compact exactly when every net in it has a cluster point.
Nets are the glossary's `Net.{u, max u v} X`, indexed in a universe at least as large as `X`
(decision D5). "Cluster point" is `Net.IsCluster`. -/
theorem isCompactSpace_iff_forall_net_exists_isCluster {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsCompactSpace X ↔ ∀ S : Net.{u, max u v} X, ∃ x : X, S.IsCluster x := by
  constructor
  · intro hX S
    have hc : CompactSpace X := (Engelking.isCompactSpace_iff.1 hX).2
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (Filter.map S.pt Filter.atTop)
    exact ⟨x, Net.isCluster_iff_mapClusterPt.2 hx⟩
  · intro h
    refine Engelking.isCompactSpace_iff.2 ⟨inferInstance, ⟨isCompact_iff_ultrafilter_le_nhds.2 fun U _ => ?_⟩⟩
    obtain ⟨x, hx⟩ := h (ultNet_I3_1_23 U)
    exact ⟨x, mem_univ x, ultrafilter_le_nhds_of_isCluster_I3_1_23 U x hx⟩

end Engelking

end I3_1_23

section I3_1_24

open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 3.1.24. For a Hausdorff space, compactness is equivalent to the
property that every filter (in the book's sense, an `IsEFilter`) has a cluster point.
This is the filter counterpart of 3.1.23. -/
theorem isCompactSpace_iff_forall_isEFilter_exists_isFilterCluster [T2Space X] :
    IsCompactSpace X ↔ ∀ F : Set (Set X), IsEFilter F → ∃ x : X, IsFilterCluster F x := by
  constructor
  · intro hX
    have hc : CompactSpace X := (isCompactSpace_iff.1 hX).2
    -- Compactness gives, for an E-filter `F = {A | A ∈ f}`, a cluster point of `f`.
    intro F hF
    obtain ⟨f, hfne, rfl⟩ := isEFilter_iff.1 hF
    have : f.NeBot := hfne
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace f
    exact ⟨x, (isFilterCluster_setOf_mem_iff f).2 hx⟩
  · intro h
    refine isCompactSpace_iff.2 ⟨inferInstance, ?_⟩
    rw [← isCompact_univ_iff]
    -- Every ultrafilter defines an E-filter, whose cluster point is a limit of the ultrafilter.
    refine isCompact_iff_ultrafilter_le_nhds.2 fun U _ => ?_
    obtain ⟨x, hx⟩ := h {A | A ∈ (U : Filter X)} (isEFilter_setOf_mem _)
    exact ⟨x, mem_univ x, Ultrafilter.clusterPt_iff.1 ((isFilterCluster_setOf_mem_iff _).1 hx)⟩

end Engelking

end I3_1_24

section I3_1_25

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.25. The discrete space `D(𝔪)` of cardinality `𝔪` is compact exactly when `𝔪` is
finite (`𝔪 < ℵ₀`). Compactness is the glossary's `IsCompactSpace`, which includes the Hausdorff
clause; discrete spaces are Hausdorff. This restates 3.1.25.a. -/
theorem isCompactSpace_discreteSpace_iff_lt_aleph0 (m : Cardinal.{u}) :
    Engelking.IsCompactSpace (DiscreteSpace m) ↔ m < Cardinal.aleph0 := by
  rw [isCompactSpace_iff]
  constructor
  · rintro ⟨-, hc⟩
    -- The cover by singletons has a finite subcover, so the space is finite.
    obtain ⟨t, ht⟩ := (isCompact_univ_iff.2 hc).elim_finite_subcover
      (fun x : DiscreteSpace m => ({x} : Set (DiscreteSpace m)))
      (fun x => isOpen_discrete _)
      (fun x _ => mem_iUnion.2 ⟨x, rfl⟩)
    have hsub : (univ : Set (DiscreteSpace m)) ⊆ (t : Set (DiscreteSpace m)) := by
      intro x hx
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
      rw [mem_singleton_iff.1 hxi]
      exact_mod_cast hi
    have hfin : Finite (DiscreteSpace m) :=
      Set.finite_univ_iff.1 (t.finite_toSet.subset hsub)
    have := Cardinal.lt_aleph0_iff_finite.2 hfin
    rwa [mk_discreteSpace] at this
  · intro hm
    have hfin : Finite (DiscreteSpace m) :=
      Cardinal.lt_aleph0_iff_finite.1 (by rwa [mk_discreteSpace])
    exact ⟨inferInstance, inferInstance⟩

end Engelking

end I3_1_25

section I3_1_25_a

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.25.a. For a cardinal `m`, the discrete space `D(m)` is compact exactly when `m` is
finite (`m < ℵ₀`). Compactness here is the glossary's `IsCompactSpace`, which includes the Hausdorff
clause; discrete spaces are Hausdorff, so this is the same as quasi-compactness. -/
theorem isCompactSpace_discreteSpace_iff (m : Cardinal.{u}) :
    Engelking.IsCompactSpace (DiscreteSpace m) ↔ m < Cardinal.aleph0 := by
  rw [isCompactSpace_iff]
  constructor
  · rintro ⟨_, hc⟩
    have hfin : Finite (DiscreteSpace m) := finite_of_compact_of_discrete
    have h := Cardinal.lt_aleph0_iff_finite.mpr hfin
    rwa [mk_discreteSpace] at h
  · intro h
    have hfin : Finite (DiscreteSpace m) :=
      Cardinal.lt_aleph0_iff_finite.mp (by rwa [mk_discreteSpace])
    exact ⟨inferInstance, inferInstance⟩

end Engelking

end I3_1_25_a

section I3_1_25_b

open Set Topology

namespace Engelking

/-! Both spaces are covered by the increasing open sets `(-(n+1), n+1)`, `n ∈ ℕ`. A compact space
has a directed open cover with a member covering everything, which no member of this cover does. -/

/-- The interval `(-(n+1), n+1)` in `ℝ`. -/
private def ballN (n : ℕ) : Set ℝ := Ioo (-((n : ℝ) + 1)) ((n : ℝ) + 1)

private theorem ballN_mono : Monotone ballN := by
  intro m n hmn
  have hmn' : (m : ℝ) ≤ n := by exact_mod_cast hmn
  exact Ioo_subset_Ioo (by linarith) (by linarith)

private theorem ballN_cover (x : ℝ) : ∃ n : ℕ, x ∈ ballN n := by
  obtain ⟨n, hn⟩ := exists_nat_gt |x|
  refine ⟨n, ?_⟩
  simp only [ballN, mem_Ioo]
  constructor <;> linarith [le_abs_self x, neg_abs_le x]

private theorem ballN_not_mem (n : ℕ) : ∃ x : ℝ, x ∉ ballN n :=
  ⟨(n : ℝ) + 1, by simp [ballN]⟩

/-- A space with an increasing sequence of open sets covering it, none of which is everything
(in the sense that each is missed by some point), is not compact. -/
private theorem not_compact_of_cover {X : Type*} [TopologicalSpace X] (U : ℕ → Set X)
    (hU : Monotone U) (hO : ∀ n, IsOpen (U n)) (hcov : ∀ x : X, ∃ n, x ∈ U n)
    (hne : ∀ n, ∃ x : X, x ∉ U n) : ¬ CompactSpace X := by
  intro h
  obtain ⟨n, hn⟩ := (isCompact_univ : IsCompact (univ : Set X)).elim_directed_cover U hO
    (fun x _ => mem_iUnion.2 (hcov x)) hU.directed_le
  obtain ⟨x, hx⟩ := hne n
  exact hx (hn (mem_univ x))

/-- Engelking 3.1.25.b. The real line, with its usual topology, is not compact in the sense of
`IsCompactSpace` (Hausdorff and quasi-compact). -/
theorem not_isCompactSpace_real : ¬ IsCompactSpace ℝ := by
  intro h
  exact not_compact_of_cover ballN ballN_mono (fun n => isOpen_Ioo) ballN_cover ballN_not_mem
    (isCompactSpace_iff.1 h).2

/-- Preimages in the Sorgenfrey line of open sets of `ℝ` are open: the Sorgenfrey topology is
finer than the usual one. -/
private theorem isOpen_sorgenfrey_preimage (V : Set ℝ) (hV : IsOpen V) :
    IsOpen {x : SorgenfreyLine | (x : ℝ) ∈ V} := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{I | I ∈ sorgenfreyBase ∧ I ⊆ V}, fun I hI => hI.1, ?_⟩
  refine Set.ext fun (y : ℝ) => ?_
  change y ∈ V ↔ y ∈ ⋃₀ {I | I ∈ sorgenfreyBase ∧ I ⊆ V}
  constructor
  · intro hy
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV y hy
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show y < y + ε by linarith)
    have hsub : Ico y q ⊆ V := by
      intro z hz
      apply hball
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hz.1, hz.2]
    exact ⟨Ico y q, ⟨⟨y, q, hq1, rfl⟩, hsub⟩, ⟨le_rfl, hq1⟩⟩
  · rintro ⟨t, ⟨_, ht⟩, hy⟩
    exact ht hy

/-- Engelking 3.1.25.b. The Sorgenfrey line is not compact in the sense of `IsCompactSpace`. -/
theorem not_isCompactSpace_sorgenfreyLine : ¬ IsCompactSpace SorgenfreyLine := by
  intro h
  refine not_compact_of_cover (fun n => {x : SorgenfreyLine | (x : ℝ) ∈ ballN n}) ?_ ?_ ?_ ?_
    (isCompactSpace_iff.1 h).2
  · intro m n hmn x hx
    exact ballN_mono hmn hx
  · intro n
    exact isOpen_sorgenfrey_preimage _ isOpen_Ioo
  · intro x
    obtain ⟨n, hn⟩ := ballN_cover (x : ℝ)
    exact ⟨n, hn⟩
  · intro n
    obtain ⟨x, hx⟩ := ballN_not_mem n
    exact ⟨(x : SorgenfreyLine), hx⟩

end Engelking

end I3_1_25_b

section I3_1_25_e

open Set Topology
namespace Engelking

universe u

/-- Book's least-upper-bound induction, for a finite-subcover criterion on `[a, b]`. Let `A` be the
set of `x ∈ [a, b]` such that `[a, x]` lies in finitely many of the open sets. We take the supremum
`c` of `A`, cover `c` by one open set, use a small ball around `c` to push past `c` by a bit, and
get a contradiction unless `b ∈ A`. -/
private theorem icc_finite_subcover_aux (a b : ℝ) (hab : a ≤ b) {S : Type*} (V : S → Set ℝ)
    (hV : ∀ s, IsOpen (V s)) (hcov : Icc a b ⊆ ⋃ s, V s) :
    ∃ T : Finset S, Icc a b ⊆ ⋃ s ∈ T, V s := by
  classical
  -- the set of `x` in `[a, b]` such that `[a, x]` is covered by finitely many `V s`
  let A : Set ℝ := {x | a ≤ x ∧ x ≤ b ∧ ∃ T : Finset S, Icc a x ⊆ ⋃ s ∈ T, V s}
  have haA : a ∈ A := by
    obtain ⟨s, hs⟩ := Set.mem_iUnion.mp (hcov ⟨le_rfl, hab⟩)
    refine ⟨le_rfl, hab, {s}, ?_⟩
    intro z hz
    have hza : z = a := le_antisymm hz.2 hz.1
    rw [hza]
    exact Set.mem_iUnion₂.mpr ⟨s, Finset.mem_singleton_self s, hs⟩
  have hbdd : BddAbove A := ⟨b, fun x hx => hx.2.1⟩
  have hne : A.Nonempty := ⟨a, haA⟩
  -- the supremum `c` of `A`
  have hac : a ≤ sSup A := le_csSup hbdd haA
  have hcb : sSup A ≤ b := csSup_le hne (fun x hx => hx.2.1)
  obtain ⟨s0, hs0⟩ := Set.mem_iUnion.mp (hcov ⟨hac, hcb⟩)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hV s0) (sSup A) hs0
  -- some `x ∈ A` lies within `ε` of `c` from below
  obtain ⟨x, hxA, hcx⟩ := exists_lt_of_lt_csSup hne (show sSup A - ε < sSup A by linarith)
  obtain ⟨-, -, T, hT⟩ := hxA
  -- push a little past `c`: the point `min (c + ε/2) b` also lies in `A`
  have hyA : min (sSup A + ε / 2) b ∈ A := by
    refine ⟨le_min (by linarith) hab, min_le_right _ _, insert s0 T, ?_⟩
    intro z hz
    obtain ⟨hza, hzy⟩ := hz
    rcases le_total z x with hzx | hzx
    · obtain ⟨s, hsT, hs⟩ := Set.mem_iUnion₂.mp (hT ⟨hza, hzx⟩)
      exact Set.mem_iUnion₂.mpr ⟨s, Finset.mem_insert_of_mem hsT, hs⟩
    · refine Set.mem_iUnion₂.mpr ⟨s0, Finset.mem_insert_self _ _, ?_⟩
      apply hball
      have h1 : z ≤ sSup A + ε / 2 := le_trans hzy (min_le_left _ _)
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith
  have hle : min (sSup A + ε / 2) b ≤ sSup A := le_csSup hbdd hyA
  -- hence `b ≤ c`, so `b` itself is in `A`
  have hbc : b ≤ sSup A := by
    rcases min_choice (sSup A + ε / 2) b with h | h
    · rw [h] at hle
      linarith
    · rw [h] at hle
      exact hle
  have hmin : min (sSup A + ε / 2) b = b := min_eq_right (by linarith)
  have hbA : b ∈ A := by
    have := hyA
    rw [hmin] at this
    exact this
  obtain ⟨-, -, T', hT'⟩ := hbA
  exact ⟨T', hT'⟩

/-- Engelking 3.1.25.e. For real numbers `a ≤ b`, the closed interval `[a, b]` with its subspace
topology from `ℝ` is compact in the glossary's sense (Hausdorff and quasi-compact). The Hausdorff
part comes from `ℝ`; the covering argument is the book's least-upper-bound induction. -/
theorem isCompactSpace_Icc (a b : ℝ) (hab : a ≤ b) :
    Engelking.IsCompactSpace (Icc a b) := by
  have hK : IsCompact (Icc a b) := by
    rw [isCompact_iff_finite_subcover]
    intro ι V hV hcov
    exact icc_finite_subcover_aux a b hab V hV hcov
  exact Engelking.isCompactSpace_iff.mpr ⟨inferInstance, isCompact_iff_compactSpace.mp hK⟩

end Engelking

end I3_1_25_e

section I3_1_26_b

open Set Topology
namespace Engelking

universe u

/-! ### Rotations and arcs of `C₁` -/

private lemma rotPlane_add (s t : ℝ) (p : ℝ × ℝ) :
    rotPlane s (rotPlane t p) = rotPlane (s + t) p := by
  simp only [rotPlane, Real.cos_add, Real.sin_add, Prod.mk.injEq]
  constructor <;> ring

private lemma rotPlane_zero (p : ℝ × ℝ) : rotPlane 0 p = p := by
  simp [rotPlane]

private lemma rotPlane_sq (t : ℝ) (p : ℝ × ℝ) :
    (rotPlane t p).1 ^ 2 + (rotPlane t p).2 ^ 2 = p.1 ^ 2 + p.2 ^ 2 := by
  simp only [rotPlane]
  linear_combination (p.1 ^ 2 + p.2 ^ 2) * Real.sin_sq_add_cos_sq t

/-- A nontrivial small rotation has no fixed point on the circle. -/
private lemma rotPlane_fix (p : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (s : ℝ)
    (hs : |s| < 2 * Real.pi) (h : rotPlane s p = p) : s = 0 := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [rotPlane] at h1 h2
  have hc : Real.cos s = 1 := by
    linear_combination p.1 * h1 + p.2 * h2 - (Real.cos s - 1) * hp
  obtain ⟨hs1, hs2⟩ := abs_lt.1 hs
  exact (Real.cos_eq_one_iff_of_lt_of_lt hs1 hs2).1 hc

private lemma circleC1_disjoint {p : ℝ × ℝ} (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have a : p.1 ^ 2 + p.2 ^ 2 = 1 := h1
  have b : p.1 ^ 2 + p.2 ^ 2 = 2 := h2
  linarith

private lemma proj_mem_C2 (w : ℝ × ℝ) (hw : w.1 ^ 2 + w.2 ^ 2 = 1) : projC1ToC2 w ∈ circleC2 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  show (projC1ToC2 w).1 ^ 2 + (projC1ToC2 w).2 ^ 2 = 2
  simp only [projC1ToC2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  linear_combination (w.1 ^ 2 + w.2 ^ 2) * h2 + 2 * hw

/-- Points of `C₁` on an open arc of half-angle `δ` around `p` are exactly the points of the
circle whose inner product with `p` exceeds `cos δ`. -/
private lemma mem_arc_iff_I3_1_26_b (p : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (δ : ℝ) (hδ : 0 < δ)
    (hδπ : δ ≤ Real.pi) (w : ℝ × ℝ) :
    (∃ t, |t| < δ ∧ w = rotPlane t p) ↔
      (w.1 ^ 2 + w.2 ^ 2 = 1 ∧ Real.cos δ < w.1 * p.1 + w.2 * p.2) := by
  constructor
  · rintro ⟨t, ht, rfl⟩
    refine ⟨by rw [rotPlane_sq]; exact hp, ?_⟩
    have hc : (rotPlane t p).1 * p.1 + (rotPlane t p).2 * p.2 = Real.cos t := by
      simp only [rotPlane]
      linear_combination (Real.cos t) * hp
    rw [hc, ← Real.cos_abs t]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg t) hδπ ht
  · rintro ⟨hw, hc⟩
    obtain ⟨z, hzre, hzim⟩ : ∃ z : ℂ, z.re = w.1 * p.1 + w.2 * p.2 ∧
        z.im = w.2 * p.1 - w.1 * p.2 := ⟨⟨_, _⟩, rfl, rfl⟩
    have hnorm2 : ‖z‖ ^ 2 = 1 := by
      rw [Complex.sq_norm, Complex.normSq_apply, hzre, hzim]
      linear_combination (w.1 ^ 2 + w.2 ^ 2) * hp + hw
    have hn : ‖z‖ = 1 := (pow_eq_one_iff_of_nonneg (norm_nonneg z) two_ne_zero).1 hnorm2
    have hz0 : z ≠ 0 := by
      intro h0
      rw [h0, norm_zero] at hn
      norm_num at hn
    have hcos : Real.cos (Complex.arg z) = w.1 * p.1 + w.2 * p.2 := by
      rw [Complex.cos_arg hz0, hn, div_one, hzre]
    have hsin : Real.sin (Complex.arg z) = w.2 * p.1 - w.1 * p.2 := by
      rw [Complex.sin_arg, hn, div_one, hzim]
    have hlt : |Complex.arg z| < δ := by
      by_contra hne
      rw [not_lt] at hne
      have h1 := Real.cos_le_cos_of_nonneg_of_le_pi hδ.le (Complex.abs_arg_le_pi z) hne
      rw [Real.cos_abs, hcos] at h1
      linarith
    refine ⟨Complex.arg z, hlt, ?_⟩
    apply Prod.ext
    · simp only [rotPlane]
      rw [hcos, hsin]
      linear_combination -w.1 * hp
    · simp only [rotPlane]
      rw [hcos, hsin]
      linear_combination -w.2 * hp

private lemma arc_delta_pos (j : ℕ+) : (0 : ℝ) < 1 / (2 * (j : ℝ)) := by
  have hj : (0 : ℝ) < (j : ℝ) := Nat.cast_pos.2 j.pos
  exact div_pos one_pos (by linarith)

private lemma arc_delta_le (j : ℕ+) : 1 / (2 * (j : ℝ)) ≤ 1 / 2 := by
  have hj : (1 : ℝ) ≤ (j : ℝ) := Nat.one_le_cast.2 j.pos
  exact one_div_le_one_div_of_le (by norm_num) (by linarith)

private lemma mem_arcOfC1_iff (p : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (j : ℕ+) (w : ℝ × ℝ) :
    w ∈ arcOfC1 p j ↔
      (w.1 ^ 2 + w.2 ^ 2 = 1 ∧ Real.cos (1 / (2 * (j : ℝ))) < w.1 * p.1 + w.2 * p.2) :=
  mem_arc_iff_I3_1_26_b p hp _ (arc_delta_pos j) ((arc_delta_le j).trans (by linarith [Real.pi_gt_three])) w

private lemma arcOfC1_anti (p : ℝ × ℝ) {j m : ℕ+} (h : j ≤ m) : arcOfC1 p m ⊆ arcOfC1 p j := by
  rintro w ⟨t, ht, rfl⟩
  refine ⟨t, lt_of_lt_of_le ht ?_, rfl⟩
  have hj : (0 : ℝ) < (j : ℝ) := Nat.cast_pos.2 j.pos
  have hjm : (j : ℝ) ≤ (m : ℝ) := by exact_mod_cast h
  exact one_div_le_one_div_of_le (by linarith) (by linarith)

/-- Close points of `C₁` on an arc: the coordinates are within `δ` of those of `p`. -/
private lemma close_of_cos (p w : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (hw : w.1 ^ 2 + w.2 ^ 2 = 1)
    {δ : ℝ} (hδ : 0 < δ) (h : Real.cos δ < w.1 * p.1 + w.2 * p.2) :
    |w.1 - p.1| < δ ∧ |w.2 - p.2| < δ := by
  have hcos := Real.one_sub_sq_div_two_le_cos (x := δ)
  have key : (w.1 - p.1) ^ 2 + (w.2 - p.2) ^ 2 < δ ^ 2 := by nlinarith
  have h1 : (w.1 - p.1) ^ 2 < δ ^ 2 := by nlinarith [sq_nonneg (w.2 - p.2)]
  have h2 : (w.2 - p.2) ^ 2 < δ ^ 2 := by nlinarith [sq_nonneg (w.1 - p.1)]
  exact ⟨abs_lt_of_sq_lt_sq h1 hδ.le, abs_lt_of_sq_lt_sq h2 hδ.le⟩

/-! ### The neighbourhoods `U_j(z)` -/

private lemma mem_doubleCircleU (z q : AlexandroffDoubleCircle) (j : ℕ+) :
    q ∈ doubleCircleU z j ↔ q.1 ∈ arcOfC1 z.1 j ∪ projC1ToC2 '' (arcOfC1 z.1 j \ {z.1}) :=
  Iff.rfl

private lemma doubleCircleU_anti (z : AlexandroffDoubleCircle) {j m : ℕ+} (h : j ≤ m) :
    doubleCircleU z m ⊆ doubleCircleU z j := by
  intro q hq
  rw [mem_doubleCircleU] at hq ⊢
  rcases hq with hq | ⟨w, hw, hwq⟩
  · exact Or.inl (arcOfC1_anti _ h hq)
  · exact Or.inr ⟨w, ⟨arcOfC1_anti _ h hw.1, hw.2⟩, hwq⟩

/-- A point of `C₁` lying in `U_k(y)` lies on the arc of `y` (the `C₂`-part is disjoint). -/
private lemma arc_of_mem (y x : AlexandroffDoubleCircle) (k : ℕ+) (hy : y.1 ∈ circleC1)
    (hx : x.1 ∈ circleC1) (h : x ∈ doubleCircleU y k) : x.1 ∈ arcOfC1 y.1 k := by
  rw [mem_doubleCircleU] at h
  rcases h with h | ⟨w, hw, hwx⟩
  · exact h
  · exfalso
    have hwC1 := ((mem_arcOfC1_iff y.1 hy k w).1 hw.1).1
    have h2 := proj_mem_C2 w hwC1
    rw [hwx] at h2
    exact circleC1_disjoint hx h2

private lemma mem_self_doubleCircleU (x : AlexandroffDoubleCircle) (_hx : x.1 ∈ circleC1) (k : ℕ+) :
    x ∈ doubleCircleU x k := by
  rw [mem_doubleCircleU]
  exact Or.inl ⟨0, by rw [abs_zero]; exact arc_delta_pos k, (rotPlane_zero _).symm⟩

private lemma nbhd_exists (x : AlexandroffDoubleCircle) : ∃ G, G ∈ doubleCircleNbhd x := by
  by_cases h : x.1 ∈ circleC2
  · exact ⟨{x}, Or.inr ⟨h, rfl⟩⟩
  · have hx1 : x.1 ∈ circleC1 := x.2.resolve_right h
    exact ⟨doubleCircleU x 1, Or.inl ⟨hx1, 1, rfl⟩⟩

private lemma mem_nbhd_C1_I3_1_26_b {x : AlexandroffDoubleCircle} (hx : x.1 ∈ circleC1)
    {G : Set AlexandroffDoubleCircle} (hG : G ∈ doubleCircleNbhd x) :
    ∃ j, G = doubleCircleU x j := by
  rcases hG with ⟨_, j, rfl⟩ | ⟨hx2, _⟩
  · exact ⟨j, rfl⟩
  · exact absurd hx2 (fun h => circleC1_disjoint hx h)

private lemma isOpen_doubleCircleU (x : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC1) (k : ℕ+) :
    IsOpen (doubleCircleU x k) :=
  TopologicalSpace.isOpen_generateFrom_of_mem (Set.mem_iUnion.2 ⟨x, Or.inl ⟨hx, k, rfl⟩⟩)

private lemma isOpen_singleton_C2 (x : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC2) :
    IsOpen ({x} : Set AlexandroffDoubleCircle) :=
  TopologicalSpace.isOpen_generateFrom_of_mem (Set.mem_iUnion.2 ⟨x, Or.inr ⟨hx, rfl⟩⟩)

/-- Every open set is a union of members of the neighbourhood system around each of its points. -/
private lemma nbhd_of_generateOpen (V : Set AlexandroffDoubleCircle)
    (hV : TopologicalSpace.GenerateOpen (⋃ x, doubleCircleNbhd x) V) :
    ∀ x ∈ V, ∃ G ∈ doubleCircleNbhd x, G ⊆ V := by
  induction hV with
  | basic s hs =>
    obtain ⟨y, hy⟩ := Set.mem_iUnion.1 hs
    rcases hy with ⟨hy1, k, rfl⟩ | ⟨hy2, rfl⟩
    · intro x hx
      by_cases hx2 : x.1 ∈ circleC2
      · exact ⟨{x}, Or.inr ⟨hx2, rfl⟩, Set.singleton_subset_iff.2 hx⟩
      · have hx1 : x.1 ∈ circleC1 := x.2.resolve_right hx2
        obtain ⟨a, ha, hxa⟩ := arc_of_mem y x k hy1 hx1 hx
        by_cases hxy : x.1 = y.1
        · refine ⟨doubleCircleU x k, Or.inl ⟨hx1, k, rfl⟩, ?_⟩
          intro q hq
          rw [mem_doubleCircleU] at hq ⊢
          rw [hxy] at hq
          exact hq
        · have ha0 : a ≠ 0 := by
            rintro rfl
            apply hxy
            rw [hxa, rotPlane_zero]
          have hapos : 0 < |a| := abs_pos.2 ha0
          have hkle := arc_delta_le k
          have hdpos : 0 < min |a| (1 / (2 * (k : ℝ)) - |a|) := lt_min hapos (by linarith)
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hdpos
          obtain ⟨j, hj⟩ : ∃ j : ℕ+, 1 / (2 * (j : ℝ)) < min |a| (1 / (2 * (k : ℝ)) - |a|) := by
            refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
            show 1 / (2 * ((n + 1 : ℕ) : ℝ)) < _
            push_cast
            calc 1 / (2 * ((n : ℝ) + 1)) ≤ 1 / ((n : ℝ) + 1) :=
                  one_div_le_one_div_of_le (by positivity) (by linarith)
              _ < _ := hn
          have hj1 : 1 / (2 * (j : ℝ)) < |a| := lt_of_lt_of_le hj (min_le_left _ _)
          have hj2 : 1 / (2 * (j : ℝ)) < 1 / (2 * (k : ℝ)) - |a| :=
            lt_of_lt_of_le hj (min_le_right _ _)
          have transfer : ∀ w ∈ arcOfC1 x.1 j, w ∈ arcOfC1 y.1 k := by
            rintro w ⟨t, ht, rfl⟩
            refine ⟨t + a, ?_, ?_⟩
            · have := abs_add_le t a
              linarith
            · rw [hxa, rotPlane_add]
          have key : ∀ w ∈ arcOfC1 x.1 j, w ≠ y.1 := by
            rintro w ⟨t, ht, rfl⟩ hwy
            have hfix : rotPlane (t + a) y.1 = y.1 := by
              rw [← rotPlane_add, ← hxa]
              exact hwy
            have hs : |t + a| < 2 * Real.pi := by
              have := abs_add_le t a
              have := arc_delta_le j
              have := arc_delta_le k
              linarith [Real.pi_gt_three]
            have hta : t + a = 0 := rotPlane_fix y.1 hy1 (t + a) hs hfix
            have habs : |t| = |a| := by
              rw [show t = -a by linarith, abs_neg]
            linarith
          refine ⟨doubleCircleU x j, Or.inl ⟨hx1, j, rfl⟩, ?_⟩
          intro q hq
          rw [mem_doubleCircleU] at hq ⊢
          rcases hq with hq | ⟨w, hw, hwq⟩
          · exact Or.inl (transfer _ hq)
          · exact Or.inr ⟨w, ⟨transfer w hw.1, key w hw.1⟩, hwq⟩
    · intro x hx
      rw [Set.mem_singleton_iff] at hx
      subst hx
      exact ⟨{x}, Or.inr ⟨hy2, rfl⟩, subset_rfl⟩
  | univ =>
    intro x _
    obtain ⟨G, hG⟩ := nbhd_exists x
    exact ⟨G, hG, Set.subset_univ _⟩
  | inter s t _ _ ihs iht =>
    intro x hx
    by_cases hx2 : x.1 ∈ circleC2
    · exact ⟨{x}, Or.inr ⟨hx2, rfl⟩, Set.singleton_subset_iff.2 ⟨hx.1, hx.2⟩⟩
    · have hx1 : x.1 ∈ circleC1 := x.2.resolve_right hx2
      obtain ⟨G1, hG1, hG1s⟩ := ihs x hx.1
      obtain ⟨G2, hG2, hG2t⟩ := iht x hx.2
      obtain ⟨j, rfl⟩ := mem_nbhd_C1_I3_1_26_b hx1 hG1
      obtain ⟨k, rfl⟩ := mem_nbhd_C1_I3_1_26_b hx1 hG2
      refine ⟨doubleCircleU x (max j k), Or.inl ⟨hx1, _, rfl⟩, ?_⟩
      exact Set.subset_inter
        (fun q hq => hG1s (doubleCircleU_anti x (le_max_left j k) hq))
        (fun q hq => hG2t (doubleCircleU_anti x (le_max_right j k) hq))
  | sUnion S _ ih =>
    intro x hx
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨G, hG, hGs⟩ := ih s hs x hxs
    exact ⟨G, hG, hGs.trans (Set.subset_sUnion_of_mem hs)⟩

private lemma nbhd_of_isOpen {U : Set AlexandroffDoubleCircle} (hU : IsOpen U) :
    ∀ x ∈ U, ∃ G ∈ doubleCircleNbhd x, G ⊆ U :=
  nbhd_of_generateOpen U hU

/-! ### Subspace `C₂` -/

/-- Engelking 3.1.26.b. The subspace `C₂` of the Alexandroff double circle is a discrete space. -/
theorem discreteTopology_circleC2_subspace :
    DiscreteTopology ↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC2} := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨x, hx⟩
  rw [isOpen_induced_iff]
  refine ⟨{x}, isOpen_singleton_C2 x hx, ?_⟩
  ext y
  simp [Subtype.ext_iff]

private lemma sq_lt_two_of_mem {a : ℝ} (ha : a ∈ Set.Ioo (-Real.sqrt 2) (Real.sqrt 2)) :
    a ^ 2 < 2 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  nlinarith [ha.1, ha.2, Real.sqrt_nonneg 2]

/-- Engelking 3.1.26.b. The subspace `C₂` of the Alexandroff double circle has cardinality `𝔠`. -/
theorem mk_circleC2_subspace :
    Cardinal.mk ↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC2} = Cardinal.continuum := by
  let e : ↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ≃ ↥circleC2 :=
    { toFun := fun x => ⟨x.1.1, x.2⟩
      invFun := fun p => ⟨⟨p.1, Or.inr p.2⟩, p.2⟩
      left_inv := fun x => rfl
      right_inv := fun p => rfl }
  rw [Cardinal.mk_congr e]
  apply le_antisymm
  · calc Cardinal.mk ↥circleC2 ≤ Cardinal.mk (ℝ × ℝ) := Cardinal.mk_subtype_le _
      _ = Cardinal.continuum := by
        simp [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.continuum_mul_self]
  · have hmem : ∀ a : Set.Ioo (-Real.sqrt 2) (Real.sqrt 2),
        (a.1, Real.sqrt (2 - a.1 ^ 2)) ∈ circleC2 := by
      intro a
      have h := sq_lt_two_of_mem a.2
      show a.1 ^ 2 + (Real.sqrt (2 - a.1 ^ 2)) ^ 2 = 2
      rw [Real.sq_sqrt (by linarith)]
      ring
    let f : Set.Ioo (-Real.sqrt 2) (Real.sqrt 2) → ↥circleC2 :=
      fun a => ⟨(a.1, Real.sqrt (2 - a.1 ^ 2)), hmem a⟩
    have hf : Function.Injective f := by
      intro a b hab
      have := congrArg (fun p : ↥circleC2 => p.1.1) hab
      exact Subtype.ext this
    have hlt : -Real.sqrt 2 < Real.sqrt 2 := by
      have := Real.sqrt_pos.2 (show (0 : ℝ) < 2 by norm_num)
      linarith
    calc Cardinal.continuum = Cardinal.mk (Set.Ioo (-Real.sqrt 2) (Real.sqrt 2)) :=
          (Cardinal.mk_Ioo_real hlt).symm
      _ ≤ Cardinal.mk ↥circleC2 := Cardinal.mk_le_of_injective hf

/-- Engelking 3.1.26.b. The subspace `C₂` of the Alexandroff double circle is an open subset. -/
theorem isOpen_circleC2_subspace :
    IsOpen {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} := by
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  exact ⟨{x}, Set.singleton_subset_iff.2 hx, isOpen_singleton_C2 x hx, rfl⟩

/-- Engelking 3.1.26.b. The subspace `C₂` of the Alexandroff double circle is a dense subset. -/
theorem dense_circleC2_subspace :
    Dense {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} := by
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hxU⟩ := hne
  by_cases hx2 : x.1 ∈ circleC2
  · exact ⟨x, hxU, hx2⟩
  · have hx1 : x.1 ∈ circleC1 := x.2.resolve_right hx2
    obtain ⟨G, hG, hGU⟩ := nbhd_of_isOpen hU x hxU
    obtain ⟨k, rfl⟩ := mem_nbhd_C1_I3_1_26_b hx1 hG
    have hk0 : (0 : ℝ) < (k : ℝ) := Nat.cast_pos.2 k.pos
    have hspos : 0 < 1 / (4 * (k : ℝ)) := div_pos one_pos (by linarith)
    have hs_lt : |1 / (4 * (k : ℝ))| < 1 / (2 * (k : ℝ)) := by
      rw [abs_of_pos hspos]
      exact one_div_lt_one_div_of_lt (by linarith) (by linarith)
    have hwC1 : (rotPlane (1 / (4 * (k : ℝ))) x.1).1 ^ 2 + (rotPlane (1 / (4 * (k : ℝ))) x.1).2 ^ 2
        = 1 := by
      rw [rotPlane_sq]
      exact hx1
    have hwne : rotPlane (1 / (4 * (k : ℝ))) x.1 ≠ x.1 := by
      intro h
      have hbound : |1 / (4 * (k : ℝ))| < 2 * Real.pi :=
        lt_of_lt_of_le hs_lt (le_trans (arc_delta_le k) (by linarith [Real.pi_gt_three]))
      have hfix := rotPlane_fix x.1 hx1 _ hbound h
      linarith
    have hzmem : projC1ToC2 (rotPlane (1 / (4 * (k : ℝ))) x.1) ∈ circleC2 := proj_mem_C2 _ hwC1
    let z : AlexandroffDoubleCircle := ⟨projC1ToC2 (rotPlane (1 / (4 * (k : ℝ))) x.1), Or.inr hzmem⟩
    have hz : z ∈ doubleCircleU x k := by
      rw [mem_doubleCircleU]
      exact Or.inr ⟨rotPlane (1 / (4 * (k : ℝ))) x.1,
        ⟨⟨1 / (4 * (k : ℝ)), hs_lt, rfl⟩, hwne⟩, rfl⟩
    exact ⟨z, hGU hz, hzmem⟩

/-! ### Subspace `C₁` is homeomorphic to `S¹` -/

private lemma sphere_of_C1 (p : ℝ × ℝ) (hp : p ∈ circleC1) :
    (![p.1, p.2] : Fin 2 → ℝ) ∈ unitSphere 1 := by
  show ∑ i : Fin (1 + 1), ((![p.1, p.2] : Fin 2 → ℝ) i) ^ 2 = 1
  rw [Fin.sum_univ_succ, Fin.sum_univ_one]
  have hp' : p.1 ^ 2 + p.2 ^ 2 = 1 := hp
  simpa using hp'

private lemma C1_of_sphere (q : Circle) : (q.1 0, q.1 1) ∈ circleC1 := by
  have h : ∑ i : Fin (1 + 1), q.1 i ^ 2 = 1 := q.2
  rw [Fin.sum_univ_succ, Fin.sum_univ_one] at h
  exact h

private def circleEquiv : {x : AlexandroffDoubleCircle | x.1 ∈ circleC1} ≃ Circle where
  toFun x := ⟨![x.1.1.1, x.1.1.2], sphere_of_C1 x.1.1 x.2⟩
  invFun q := ⟨⟨(q.1 0, q.1 1), Or.inl (C1_of_sphere q)⟩, C1_of_sphere q⟩
  left_inv x := Subtype.ext (Subtype.ext (Prod.ext rfl rfl))
  right_inv q := Subtype.ext (funext fun i => by fin_cases i <;> rfl)

/-- The inverse map is continuous when `C₁` carries the subspace topology. -/
private lemma continuous_F :
    Continuous (fun x : {x : AlexandroffDoubleCircle | x.1 ∈ circleC1} =>
      (![x.1.1.1, x.1.1.2] : Fin 2 → ℝ)) := by
  rw [continuous_iff_continuousAt]
  intro x
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨k, hk⟩ : ∃ k : ℕ+, 1 / (2 * (k : ℝ)) < ε := by
    refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
    show 1 / (2 * ((n + 1 : ℕ) : ℝ)) < ε
    push_cast
    calc 1 / (2 * ((n : ℝ) + 1)) ≤ 1 / ((n : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by linarith)
      _ < ε := hn
  have hx1 : x.1.1 ∈ circleC1 := x.2
  have hnhd : doubleCircleU x.1 k ∈ 𝓝 x.1 :=
    (isOpen_doubleCircleU x.1 hx1 k).mem_nhds (mem_self_doubleCircleU x.1 hx1 k)
  have hev := (continuous_subtypeVal.tendsto x).eventually
    (p := fun z => z ∈ doubleCircleU x.1 k) hnhd
  filter_upwards [hev] with y hy
  have hyC1 : y.1.1 ∈ circleC1 := y.2
  have harc := arc_of_mem x.1 y.1 k hx1 hyC1 hy
  obtain ⟨h1, h2⟩ := close_of_cos x.1.1 y.1.1 hx1 hyC1 (arc_delta_pos k)
    ((mem_arcOfC1_iff x.1.1 hx1 k y.1.1).1 harc).2
  rw [dist_pi_lt_iff hε]
  intro i
  fin_cases i
  · show dist y.1.1.1 x.1.1.1 < ε
    rw [Real.dist_eq]
    linarith
  · show dist y.1.1.2 x.1.1.2 < ε
    rw [Real.dist_eq]
    linarith

private lemma continuous_circleEquiv : Continuous circleEquiv := by
  show Continuous (fun x : {x : AlexandroffDoubleCircle | x.1 ∈ circleC1} =>
    (⟨![x.1.1.1, x.1.1.2], sphere_of_C1 x.1.1 x.2⟩ : Circle))
  exact Continuous.subtype_mk continuous_F _

/-- The point of the Alexandroff double circle with underlying point `p`. -/
private def mkX (p : ℝ × ℝ) (h : p ∈ circleC1 ∪ circleC2) : AlexandroffDoubleCircle := ⟨p, h⟩

/-- The map from the circle into the subspace `C₁` is continuous: its preimages of the
generators are open arcs of the circle. -/
private lemma continuous_ofCircle :
    Continuous (fun q : Circle => mkX (q.1 0, q.1 1) (Or.inl (C1_of_sphere q))) := by
  refine continuous_generateFrom_iff.2 ?_
  intro s hs
  obtain ⟨x, hx⟩ := Set.mem_iUnion.1 hs
  rcases hx with ⟨hx1, k, rfl⟩ | ⟨hx2, rfl⟩
  · have hset : ((fun q : Circle => mkX (q.1 0, q.1 1) (Or.inl (C1_of_sphere q))) ⁻¹'
          doubleCircleU x k) =
        {q : Circle | Real.cos (1 / (2 * (k : ℝ))) < q.1 0 * x.1.1 + q.1 1 * x.1.2} := by
      ext q
      simp only [Set.mem_preimage, Set.mem_ofPred_eq]
      rw [mem_doubleCircleU]
      constructor
      · rintro (h | ⟨w, hw, hwq⟩)
        · exact ((mem_arcOfC1_iff x.1 hx1 k _).1 h).2
        · exfalso
          have hwC1 := ((mem_arcOfC1_iff x.1 hx1 k w).1 hw.1).1
          have h' : (q.1 0, q.1 1) ∈ circleC2 := by
            have := proj_mem_C2 w hwC1
            rw [hwq] at this
            exact this
          exact circleC1_disjoint (C1_of_sphere q) h'
      · intro h
        exact Or.inl ((mem_arcOfC1_iff x.1 hx1 k _).2 ⟨C1_of_sphere q, h⟩)
    rw [hset]
    have hc0 : Continuous fun q : Circle => q.1 0 := (continuous_apply 0).comp continuous_subtypeVal
    have hc1 : Continuous fun q : Circle => q.1 1 := (continuous_apply 1).comp continuous_subtypeVal
    exact isOpen_lt continuous_const ((hc0.mul continuous_const).add (hc1.mul continuous_const))
  · have hset : ((fun q : Circle => mkX (q.1 0, q.1 1) (Or.inl (C1_of_sphere q))) ⁻¹' {x}) = ∅ := by
      ext q
      simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_empty_iff_false, iff_false]
      intro h
      have h' : (q.1 0, q.1 1) = x.1 := congrArg Subtype.val h
      exact circleC1_disjoint (C1_of_sphere q) (by rw [h']; exact hx2)
    rw [hset]
    exact isOpen_empty

private lemma continuous_circleEquiv_symm : Continuous circleEquiv.symm := by
  show Continuous (fun q : Circle =>
    (⟨mkX (q.1 0, q.1 1) (Or.inl (C1_of_sphere q)), C1_of_sphere q⟩ :
      {x : AlexandroffDoubleCircle | x.1 ∈ circleC1}))
  exact Continuous.subtype_mk continuous_ofCircle _

private lemma isCompact_unitSphere : IsCompact (unitSphere 1) := by
  apply IsCompact.of_isClosed_subset
    (isCompact_univ_pi fun _ : Fin (1 + 1) => isCompact_Icc (a := (-1 : ℝ)) (b := 1))
  · unfold unitSphere
    exact isClosed_eq (by fun_prop) continuous_const
  · intro x hx
    have h2 : ∑ j, x j ^ 2 = 1 := hx
    have hle : ∀ i, x i ^ 2 ≤ 1 := by
      intro i
      have h1 := Finset.single_le_sum (f := fun j => x j ^ 2)
        (fun j _ => sq_nonneg (x j)) (Finset.mem_univ i)
      linarith
    rw [Set.mem_pi]
    intro i _
    rw [Set.mem_Icc]
    constructor <;> nlinarith [hle i]

private lemma compactSpace_K : CompactSpace ↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC1} := by
  have : CompactSpace Circle := isCompact_iff_compactSpace.1 isCompact_unitSphere
  have h1 : IsCompact (Set.univ : Set Circle) := isCompact_univ
  have h2 := h1.image continuous_circleEquiv_symm
  rw [Set.image_univ, Set.range_eq_univ.2 circleEquiv.symm.surjective] at h2
  exact isCompact_univ_iff.1 h2

/-- Engelking 3.1.26.b. The subspace `C₁` of the Alexandroff double circle is homeomorphic to the
unit circle `S¹` with its usual topology (`Circle`). -/
theorem nonempty_homeomorph_circleC1_subspace_circle :
    Nonempty (↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC1} ≃ₜ Circle) := by
  have := compactSpace_K
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := circleEquiv) continuous_circleEquiv⟩

/-- Engelking 3.1.26.b. The subspace `C₁` of the Alexandroff double circle is a compact subspace. -/
theorem isCompact_circleC1_subspace :
    IsCompact {x : AlexandroffDoubleCircle | x.1 ∈ circleC1} :=
  isCompact_iff_compactSpace.2 compactSpace_K

end Engelking

end I3_1_26_b

section I3_1_26_c

open Set Topology

namespace Engelking

/-! Proof plan (our own wording). A finite subcover is built in three moves. First, every point of
the inner circle `C₁` lies in a small arc whose neighbourhood sits inside some member of the cover.
Second, compactness of `C₁` (checked in the plane, with the arcs described by a dot-product
inequality) gives finitely many such arcs covering `C₁`. Third, the projected point `p(z)` of each
chosen centre `z` gets one more member of the cover. -/

private lemma dc_disjoint (p : ℝ × ℝ) (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have a : p.1 ^ 2 + p.2 ^ 2 = 1 := h1
  have b : p.1 ^ 2 + p.2 ^ 2 = 2 := h2
  linarith

private lemma dc_union_or (p : ℝ × ℝ) (h : p ∈ circleC1 ∪ circleC2) :
    p ∈ circleC1 ∨ p ∈ circleC2 := h

private lemma dc_rot_zero (p : ℝ × ℝ) : rotPlane 0 p = p := by
  simp [rotPlane]

private lemma dc_rot_mem {y : ℝ × ℝ} (hy : y ∈ circleC1) (t : ℝ) :
    rotPlane t y ∈ circleC1 := by
  have h1 : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  show (rotPlane t y).1 ^ 2 + (rotPlane t y).2 ^ 2 = 1
  simp only [rotPlane]
  linear_combination (y.1 ^ 2 + y.2 ^ 2) * Real.sin_sq_add_cos_sq t + h1

private lemma dc_rot_add (s t : ℝ) (y : ℝ × ℝ) :
    rotPlane (s + t) y = rotPlane s (rotPlane t y) := by
  simp only [rotPlane, Real.cos_add, Real.sin_add]
  ext <;> dsimp only <;> ring

private lemma dc_pnat_pos (j : ℕ+) : (0 : ℝ) < (j : ℝ) := by
  exact_mod_cast j.pos

private lemma dc_delta_bounds (j : ℕ+) :
    0 < 1 / (2 * (j : ℝ)) ∧ 1 / (2 * (j : ℝ)) ≤ 1 := by
  have hj : (1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast j.pos
  refine ⟨div_pos one_pos (by linarith), ?_⟩
  rw [div_le_one (by linarith)]
  linarith

private lemma dc_arc_self (y : ℝ × ℝ) (j : ℕ+) : y ∈ arcOfC1 y j := by
  refine ⟨0, ?_, (dc_rot_zero y).symm⟩
  rw [abs_zero]
  exact (dc_delta_bounds j).1

private lemma dc_arc_anti {y : ℝ × ℝ} {j k : ℕ+} (h : j ≤ k) :
    arcOfC1 y k ⊆ arcOfC1 y j := by
  rintro w ⟨t, ht, rfl⟩
  refine ⟨t, lt_of_lt_of_le ht ?_, rfl⟩
  have hjk : (j : ℝ) ≤ (k : ℝ) := by exact_mod_cast h
  have hj0 : (0 : ℝ) < (j : ℝ) := dc_pnat_pos j
  exact one_div_le_one_div_of_le (by linarith) (by linarith)

private lemma dc_zeta_norm {w y : ℝ × ℝ} (hw : w ∈ circleC1) (hy : y ∈ circleC1) :
    ‖(⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩ : ℂ)‖ = 1 := by
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  have hy' : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  have h2 : ‖(⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩ : ℂ)‖ ^ 2 = 1 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    linear_combination (y.1 ^ 2 + y.2 ^ 2) * hw' + hy'
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h2

/-- Membership in an arc, read off from the dot product `w · y`: the arc of length `1/j` is
exactly the set of points of `C₁` whose dot product with the centre exceeds `cos (1/(2j))`. -/
private lemma dc_mem_arc_iff {w y : ℝ × ℝ} (hw : w ∈ circleC1) (hy : y ∈ circleC1) (j : ℕ+) :
    w ∈ arcOfC1 y j ↔ Real.cos (1 / (2 * (j : ℝ))) < w.1 * y.1 + w.2 * y.2 := by
  have hyp : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  have hδ0 := (dc_delta_bounds j).1
  constructor
  · rintro ⟨t, ht, rfl⟩
    have hdot : (rotPlane t y).1 * y.1 + (rotPlane t y).2 * y.2 = Real.cos t := by
      simp only [rotPlane]
      linear_combination (Real.cos t) * hyp
    rw [hdot, ← Real.cos_abs t]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg t)
      (le_trans (dc_delta_bounds j).2 (by linarith [Real.pi_gt_three])) ht
  · intro hc
    have hn := dc_zeta_norm hw hy
    have hζ0 : (⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩ : ℂ) ≠ 0 := by
      intro h
      rw [h, norm_zero] at hn
      exact zero_ne_one hn
    have hcos : Real.cos (Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩) =
        w.1 * y.1 + w.2 * y.2 := by
      rw [Complex.cos_arg hζ0, hn, div_one]
    have hsin : Real.sin (Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩) =
        w.2 * y.1 - w.1 * y.2 := by
      rw [Complex.sin_arg, hn, div_one]
    have hlt : |Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩| <
        1 / (2 * (j : ℝ)) := by
      by_contra hcon
      have hcon' : 1 / (2 * (j : ℝ)) ≤ |Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩| :=
        not_lt.1 hcon
      have hpi : |Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩| ≤ Real.pi :=
        abs_le.2 ⟨(Complex.neg_pi_lt_arg _).le, Complex.arg_le_pi _⟩
      have h3 := Real.cos_le_cos_of_nonneg_of_le_pi hδ0.le hpi hcon'
      rw [Real.cos_abs, hcos] at h3
      linarith
    refine ⟨Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩, hlt, ?_⟩
    apply Prod.ext
    · simp only [rotPlane]
      rw [hcos, hsin]
      linear_combination (-w.1) * hyp
    · simp only [rotPlane]
      rw [hcos, hsin]
      linear_combination (-w.2) * hyp

private lemma dc_exists_small {ε : ℝ} (hε : 0 < ε) : ∃ j : ℕ+, 1 / (2 * (j : ℝ)) ≤ ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
  have h1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have h2 : 1 / (2 * (((n + 1 : ℕ)) : ℝ)) ≤ 1 / ((n : ℝ) + 1) := by
    apply one_div_le_one_div_of_le h1
    push_cast
    linarith
  exact h2.trans hn.le

private lemma dc_one_sub_le_cos {a : ℝ} (h0 : 0 ≤ a) (h1 : a ≤ 1) : 1 - a ≤ Real.cos a := by
  have := Real.one_sub_sq_div_two_le_cos (x := a)
  nlinarith

private lemma dc_dot_lt_one {w y : ℝ × ℝ} (hw : w ∈ circleC1) (hy : y ∈ circleC1)
    (hne : w ≠ y) : w.1 * y.1 + w.2 * y.2 < 1 := by
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  have hy' : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  by_contra h
  have h' : 1 ≤ w.1 * y.1 + w.2 * y.2 := not_lt.1 h
  apply hne
  have e1 : (w.1 - y.1) ^ 2 = 0 :=
    le_antisymm (by nlinarith [sq_nonneg (w.2 - y.2)]) (sq_nonneg _)
  have e2 : (w.2 - y.2) ^ 2 = 0 :=
    le_antisymm (by nlinarith [sq_nonneg (w.1 - y.1)]) (sq_nonneg _)
  exact Prod.ext (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 e1))
    (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 e2))

private lemma dc_exists_arc_not_mem {w y : ℝ × ℝ} (hw : w ∈ circleC1) (hy : y ∈ circleC1)
    (hne : w ≠ y) : ∃ j : ℕ+, w ∉ arcOfC1 y j := by
  have hd := dc_dot_lt_one hw hy hne
  obtain ⟨j, hj⟩ := dc_exists_small
    (ε := min 1 (1 - (w.1 * y.1 + w.2 * y.2))) (lt_min one_pos (by linarith))
  refine ⟨j, fun hmem => ?_⟩
  rw [dc_mem_arc_iff hw hy] at hmem
  have ha0 : 0 ≤ 1 / (2 * (j : ℝ)) := (dc_delta_bounds j).1.le
  have ha1 : 1 / (2 * (j : ℝ)) ≤ 1 := hj.trans (min_le_left _ _)
  have ha2 : 1 / (2 * (j : ℝ)) ≤ 1 - (w.1 * y.1 + w.2 * y.2) := hj.trans (min_le_right _ _)
  have e1 := dc_one_sub_le_cos ha0 ha1
  linarith

private lemma dc_arcs_disjoint {x y : ℝ × ℝ} (hx : x ∈ circleC1) (hy : y ∈ circleC1)
    (hne : x ≠ y) : ∃ j : ℕ+, ∀ v ∈ circleC1, v ∈ arcOfC1 x j → v ∉ arcOfC1 y j := by
  have hd := dc_dot_lt_one hx hy hne
  have hx' : x.1 ^ 2 + x.2 ^ 2 = 1 := hx
  have hy' : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  obtain ⟨j, hj⟩ := dc_exists_small
    (ε := min 1 ((1 - (x.1 * y.1 + x.2 * y.2)) / 4)) (lt_min one_pos (by linarith))
  refine ⟨j, fun v hv hvx hvy => ?_⟩
  have hv' : v.1 ^ 2 + v.2 ^ 2 = 1 := hv
  rw [dc_mem_arc_iff hv hx] at hvx
  rw [dc_mem_arc_iff hv hy] at hvy
  have ha0 : 0 ≤ 1 / (2 * (j : ℝ)) := (dc_delta_bounds j).1.le
  have ha1 : 1 / (2 * (j : ℝ)) ≤ 1 := hj.trans (min_le_left _ _)
  have ha2 : 1 / (2 * (j : ℝ)) ≤ (1 - (x.1 * y.1 + x.2 * y.2)) / 4 :=
    hj.trans (min_le_right _ _)
  have e1 := dc_one_sub_le_cos ha0 ha1
  have key : 2 - 2 * (x.1 * y.1 + x.2 * y.2) ≤
      4 * (1 - (v.1 * x.1 + v.2 * x.2)) + 4 * (1 - (v.1 * y.1 + v.2 * y.2)) := by
    nlinarith [sq_nonneg (x.1 - 2 * v.1 + y.1), sq_nonneg (x.2 - 2 * v.2 + y.2)]
  linarith

private lemma dc_arc_sub_c1 {y : ℝ × ℝ} (hy : y ∈ circleC1) {j : ℕ+} {v : ℝ × ℝ}
    (hv : v ∈ arcOfC1 y j) : v ∈ circleC1 := by
  obtain ⟨t, _, rfl⟩ := hv
  exact dc_rot_mem hy t

/-- Arcs around a point of `C₁` nest inside arcs around any nearby centre, provided the
centre is not itself in the smaller arc. -/
private lemma dc_arc_nest {x y : ℝ × ℝ} (hx : x ∈ circleC1) (hy : y ∈ circleC1) {j : ℕ+}
    (hxj : x ∈ arcOfC1 y j) :
    ∃ k : ℕ+, arcOfC1 x k ⊆ arcOfC1 y j ∧ (x = y ∨ y ∉ arcOfC1 x k) := by
  by_cases hxy : x = y
  · exact ⟨j, by subst hxy; exact subset_rfl, Or.inl hxy⟩
  · obtain ⟨t0, ht0, hx_eq⟩ := hxj
    have hd := dc_dot_lt_one hx hy hxy
    have he : 0 < 1 / (2 * (j : ℝ)) - |t0| := sub_pos.2 ht0
    obtain ⟨k, hk⟩ := dc_exists_small
      (ε := min (1 / (2 * (j : ℝ)) - |t0|) (min 1 (1 - (x.1 * y.1 + x.2 * y.2))))
      (lt_min he (lt_min one_pos (by linarith)))
    have hk1 : 1 / (2 * (k : ℝ)) ≤ 1 / (2 * (j : ℝ)) - |t0| := hk.trans (min_le_left _ _)
    have hk2 : 1 / (2 * (k : ℝ)) ≤ 1 := (hk.trans (min_le_right _ _)).trans (min_le_left _ _)
    have hk3 : 1 / (2 * (k : ℝ)) ≤ 1 - (x.1 * y.1 + x.2 * y.2) :=
      (hk.trans (min_le_right _ _)).trans (min_le_right _ _)
    refine ⟨k, ?_, Or.inr ?_⟩
    · rintro w ⟨s, hs, rfl⟩
      refine ⟨s + t0, ?_, ?_⟩
      · have := abs_add_le s t0
        linarith
      · rw [hx_eq, dc_rot_add]
    · intro hyk
      rw [dc_mem_arc_iff hy hx] at hyk
      have e1 := dc_one_sub_le_cos (dc_delta_bounds k).1.le hk2
      have hcomm : y.1 * x.1 + y.2 * x.2 = x.1 * y.1 + x.2 * y.2 := by ring
      linarith

private lemma dc_proj_mem_c2 {z : ℝ × ℝ} (hz : z ∈ circleC1) : projC1ToC2 z ∈ circleC2 := by
  have hz' : z.1 ^ 2 + z.2 ^ 2 = 1 := hz
  have hs2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  show (Real.sqrt 2 * z.1) ^ 2 + (Real.sqrt 2 * z.2) ^ 2 = 2
  linear_combination (z.1 ^ 2 + z.2 ^ 2) * hs2 + 2 * hz'

private lemma dc_proj_not_c1 {w : ℝ × ℝ} (hw : w ∈ circleC1) : projC1ToC2 w ∉ circleC1 :=
  fun h => dc_disjoint _ h (dc_proj_mem_c2 hw)

private lemma dc_proj_inj {a b : ℝ × ℝ} (h : projC1ToC2 a = projC1ToC2 b) : a = b := by
  have hs : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 (by norm_num)).ne'
  have h1 : Real.sqrt 2 * a.1 = Real.sqrt 2 * b.1 := congrArg Prod.fst h
  have h2 : Real.sqrt 2 * a.2 = Real.sqrt 2 * b.2 := congrArg Prod.snd h
  exact Prod.ext (mul_left_cancel₀ hs h1) (mul_left_cancel₀ hs h2)

private lemma dc_proj_surj {p : ℝ × ℝ} (hp : p ∈ circleC2) :
    ∃ w ∈ circleC1, projC1ToC2 w = p := by
  have hp' : p.1 ^ 2 + p.2 ^ 2 = 2 := hp
  have hs2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hsne : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 (by norm_num)).ne'
  refine ⟨((Real.sqrt 2)⁻¹ * p.1, (Real.sqrt 2)⁻¹ * p.2), ?_, ?_⟩
  · show ((Real.sqrt 2)⁻¹ * p.1) ^ 2 + ((Real.sqrt 2)⁻¹ * p.2) ^ 2 = 1
    have h : (Real.sqrt 2)⁻¹ ^ 2 = 1 / 2 := by
      rw [inv_pow, hs2]
      norm_num
    linear_combination (p.1 ^ 2 + p.2 ^ 2) * h + (1 / 2 : ℝ) * hp'
  · apply Prod.ext
    · show Real.sqrt 2 * ((Real.sqrt 2)⁻¹ * p.1) = p.1
      rw [← mul_assoc, mul_inv_cancel₀ hsne, one_mul]
    · show Real.sqrt 2 * ((Real.sqrt 2)⁻¹ * p.2) = p.2
      rw [← mul_assoc, mul_inv_cancel₀ hsne, one_mul]

private lemma dc_mem_U_cases {x q : AlexandroffDoubleCircle} {j : ℕ+}
    (h : q ∈ doubleCircleU x j) :
    q.1 ∈ arcOfC1 x.1 j ∨ ∃ v ∈ arcOfC1 x.1 j, v ≠ x.1 ∧ q.1 = projC1ToC2 v := by
  rcases h with h | ⟨v, ⟨hv, hvne⟩, hqv⟩
  · exact Or.inl h
  · exact Or.inr ⟨v, hv, hvne, hqv.symm⟩

private lemma dc_U_anti (x : AlexandroffDoubleCircle) {j k : ℕ+} (h : j ≤ k) :
    doubleCircleU x k ⊆ doubleCircleU x j := by
  intro q hq
  rcases dc_mem_U_cases hq with h' | ⟨v, hv, hvne, hqv⟩
  · exact Or.inl (dc_arc_anti h h')
  · exact Or.inr ⟨v, ⟨dc_arc_anti h hv, hvne⟩, hqv.symm⟩

private lemma dc_sing_mem (x : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC2) :
    ({x} : Set AlexandroffDoubleCircle) ∈ doubleCircleNbhd x :=
  Or.inr ⟨hx, rfl⟩

private lemma dc_arc_mem (x : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC1) (j : ℕ+) :
    doubleCircleU x j ∈ doubleCircleNbhd x :=
  Or.inl ⟨hx, j, rfl⟩

/-- Separation of a point of `C₂` from a point of `C₁`: the one-point set is a member of the
system at the `C₂` point, and a small arc around the `C₁` point misses it. -/
private lemma dc_sep_c2_c1 (x y : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC2)
    (hy : y.1 ∈ circleC1) :
    ∃ U ∈ doubleCircleNbhd x, ∃ V ∈ doubleCircleNbhd y, U ∩ V = ∅ := by
  obtain ⟨w, hw, hxw⟩ := dc_proj_surj hx
  obtain ⟨j, hj⟩ : ∃ j : ℕ+, w ∈ arcOfC1 y.1 j → w = y.1 := by
    by_cases hwy : w = y.1
    · exact ⟨1, fun _ => hwy⟩
    · obtain ⟨j, hj⟩ := dc_exists_arc_not_mem hw hy hwy
      exact ⟨j, fun h => absurd h hj⟩
  refine ⟨{x}, dc_sing_mem x hx, doubleCircleU y j, dc_arc_mem y hy j, ?_⟩
  refine Set.eq_empty_iff_forall_notMem.2 ?_
  rintro q ⟨h1, h2⟩
  rw [Set.mem_singleton_iff.1 h1] at h2
  rcases dc_mem_U_cases h2 with h | ⟨v, hv, hvne, hxv⟩
  · exact dc_disjoint x.1 (dc_arc_sub_c1 hy h) hx
  · have hvw : v = w := dc_proj_inj (hxv.symm.trans hxw.symm)
    rw [hvw] at hv hvne
    exact hvne (hj hv)

private lemma dc_bp1_nonempty (x : AlexandroffDoubleCircle) : (doubleCircleNbhd x).Nonempty := by
  rcases dc_union_or x.1 x.2 with h | h
  · exact ⟨_, dc_arc_mem x h 1⟩
  · exact ⟨_, dc_sing_mem x h⟩

private lemma dc_bp1_mem (x : AlexandroffDoubleCircle) (U : Set AlexandroffDoubleCircle)
    (hU : U ∈ doubleCircleNbhd x) : x ∈ U := by
  rcases hU with ⟨hx, j, rfl⟩ | ⟨_, rfl⟩
  · exact Or.inl (dc_arc_self x.1 j)
  · exact Set.mem_singleton x

private lemma dc_bp2 (x y : AlexandroffDoubleCircle) (U : Set AlexandroffDoubleCircle)
    (hx : x ∈ U) (hU : U ∈ doubleCircleNbhd y) : ∃ V ∈ doubleCircleNbhd x, V ⊆ U := by
  rcases hU with ⟨hy, j, rfl⟩ | ⟨hy, rfl⟩
  · rcases dc_union_or x.1 x.2 with hx1 | hx2
    · have harc : x.1 ∈ arcOfC1 y.1 j := by
        rcases dc_mem_U_cases hx with h | ⟨v, hv, _, hxv⟩
        · exact h
        · exfalso
          rw [hxv] at hx1
          exact dc_proj_not_c1 (dc_arc_sub_c1 hy hv) hx1
      obtain ⟨k, hk1, hk2⟩ := dc_arc_nest hx1 hy harc
      refine ⟨doubleCircleU x k, dc_arc_mem x hx1 k, ?_⟩
      intro q hq
      rcases dc_mem_U_cases hq with h | ⟨w, hw, hwne, hqw⟩
      · exact Or.inl (hk1 h)
      · have hne' : w ≠ y.1 := by
          rcases hk2 with e | hnot
          · rw [e] at hwne
            exact hwne
          · intro hwy
            rw [hwy] at hw
            exact hnot hw
        exact Or.inr ⟨w, ⟨hk1 hw, hne'⟩, hqw.symm⟩
    · exact ⟨{x}, dc_sing_mem x hx2, singleton_subset_iff.2 hx⟩
  · have hxy : x = y := hx
    subst hxy
    exact ⟨_, dc_sing_mem _ hy, subset_rfl⟩

private lemma dc_bp3 (x : AlexandroffDoubleCircle) :
    ∀ U₁ ∈ doubleCircleNbhd x, ∀ U₂ ∈ doubleCircleNbhd x,
      ∃ U ∈ doubleCircleNbhd x, U ⊆ U₁ ∩ U₂ := by
  intro U₁ h₁ U₂ h₂
  rcases h₁ with ⟨hx, j, rfl⟩ | ⟨hx, rfl⟩
  · rcases h₂ with ⟨_, k, rfl⟩ | ⟨hx2, _⟩
    · have hjk : j ≤ j + k := by
        rw [← PNat.coe_le_coe, PNat.add_coe]
        omega
      have hkjk : k ≤ j + k := by
        rw [← PNat.coe_le_coe, PNat.add_coe]
        omega
      exact ⟨doubleCircleU x (j + k), dc_arc_mem x hx (j + k),
        subset_inter (dc_U_anti x hjk) (dc_U_anti x hkjk)⟩
    · exact (dc_disjoint x.1 hx hx2).elim
  · rcases h₂ with ⟨hx1, _⟩ | ⟨_, rfl⟩
    · exact (dc_disjoint x.1 hx1 hx).elim
    · exact ⟨{x}, dc_sing_mem x hx, subset_inter subset_rfl subset_rfl⟩

private lemma dc_bp4 : NbhdSystemSeparated doubleCircleNbhd := by
  intro x y hxy
  rcases dc_union_or x.1 x.2 with hx1 | hx2 <;> rcases dc_union_or y.1 y.2 with hy1 | hy2
  · have hne : x.1 ≠ y.1 := fun h => hxy (Subtype.ext h)
    obtain ⟨j, hj⟩ := dc_arcs_disjoint hx1 hy1 hne
    refine ⟨doubleCircleU x j, dc_arc_mem x hx1 j, doubleCircleU y j, dc_arc_mem y hy1 j, ?_⟩
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro q ⟨hqx, hqy⟩
    rcases dc_mem_U_cases hqx with h1 | ⟨v, hv, _, hqv⟩ <;>
      rcases dc_mem_U_cases hqy with h2 | ⟨v', hv', _, hqv'⟩
    · exact hj q.1 (dc_arc_sub_c1 hx1 h1) h1 h2
    · exact dc_disjoint q.1 (dc_arc_sub_c1 hx1 h1)
        (by rw [hqv']; exact dc_proj_mem_c2 (dc_arc_sub_c1 hy1 hv'))
    · exact dc_disjoint q.1 (dc_arc_sub_c1 hy1 h2)
        (by rw [hqv]; exact dc_proj_mem_c2 (dc_arc_sub_c1 hx1 hv))
    · have hvv : v = v' := dc_proj_inj (hqv.symm.trans hqv')
      rw [← hvv] at hv'
      exact hj v (dc_arc_sub_c1 hx1 hv) hv hv'
  · obtain ⟨A, hA, B, hB, h⟩ := dc_sep_c2_c1 y x hy2 hx1
    exact ⟨B, hB, A, hA, by rw [Set.inter_comm]; exact h⟩
  · exact dc_sep_c2_c1 x y hx2 hy1
  · refine ⟨{x}, dc_sing_mem x hx2, {y}, dc_sing_mem y hy2, ?_⟩
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro q ⟨h1, h2⟩
    exact hxy ((Set.mem_singleton_iff.1 h1).symm.trans (Set.mem_singleton_iff.1 h2))

private lemma dc_nbhd_axioms_I3_1_26_c : NbhdSystemAxioms doubleCircleNbhd :=
  ⟨dc_bp1_nonempty, dc_bp1_mem, dc_bp2, dc_bp3⟩

private lemma dc_isOpen_of_nbhd {x : AlexandroffDoubleCircle}
    {U : Set AlexandroffDoubleCircle} (hU : U ∈ doubleCircleNbhd x) : IsOpen U :=
  (NbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff dc_nbhd_axioms_I3_1_26_c).2
    ⟨{U}, singleton_subset_iff.2 (mem_iUnion.2 ⟨x, hU⟩), (sUnion_singleton U).symm⟩

private lemma dc_nbhd_subset {U : Set AlexandroffDoubleCircle} (hU : IsOpen U)
    {x : AlexandroffDoubleCircle} (hx : x ∈ U) : ∃ V ∈ doubleCircleNbhd x, V ⊆ U := by
  obtain ⟨A, hA, rfl⟩ := (NbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff dc_nbhd_axioms_I3_1_26_c).1 hU
  obtain ⟨W, hWA, hxW⟩ := mem_sUnion.1 hx
  obtain ⟨y, hy⟩ := mem_iUnion.1 (hA hWA)
  obtain ⟨V, hV, hVW⟩ := dc_bp2 x y W hxW hy
  exact ⟨V, hV, hVW.trans (subset_sUnion_of_mem hWA)⟩

private lemma dc_t2_I3_1_26_c : T2Space AlexandroffDoubleCircle := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, hU, V, hV, hUV⟩ := dc_bp4 x y hxy
  exact ⟨U, V, dc_isOpen_of_nbhd hU, dc_isOpen_of_nbhd hV, dc_bp1_mem x U hU,
    dc_bp1_mem y V hV, Set.disjoint_iff_inter_eq_empty.2 hUV⟩

private lemma dc_isOpen_dotSet (c : ℝ) (y : ℝ × ℝ) :
    IsOpen {p : ℝ × ℝ | c < p.1 * y.1 + p.2 * y.2} :=
  isOpen_lt continuous_const (by fun_prop)

/-- The point of `C₁` with coordinates `z`, as a point of the double circle. -/
private def dcPtC1 (z : circleC1) : AlexandroffDoubleCircle :=
  Subtype.mk z.1 (Or.inl z.2)

/-- The projection `p(z)` of a point `z` of `C₁` to `C₂`, as a point of the double circle. -/
private noncomputable def dcProjPt (z : circleC1) : AlexandroffDoubleCircle :=
  Subtype.mk (projC1ToC2 z.1) (Or.inr (dc_proj_mem_c2 z.2))

private lemma dc_compact : CompactSpace AlexandroffDoubleCircle := by
  classical
  refine ⟨isCompact_iff_finite_subcover.2 ?_⟩
  intro ι U hU hcov
  -- a basic neighbourhood of each point of `C₁`, inside one member of the cover
  have hA : ∀ z : circleC1, ∃ i : ι, ∃ j : ℕ+, doubleCircleU (dcPtC1 z) j ⊆ U i := by
    intro z
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (dcPtC1 z)))
    obtain ⟨V, hV, hVU⟩ := dc_nbhd_subset (hU i) hi
    rcases hV with ⟨_, j, rfl⟩ | ⟨hz2, _⟩
    · exact ⟨i, j, hVU⟩
    · exact (dc_disjoint z.1 z.2 hz2).elim
  choose ia ja hsub using hA
  -- a member of the cover through each projected point
  have hB : ∀ z : circleC1, ∃ i : ι, dcProjPt z ∈ U i := fun z =>
    mem_iUnion.1 (hcov (mem_univ (dcProjPt z)))
  choose ib hib using hB
  -- the arcs around the centres cover `C₁`, and they are open in the plane
  have hcover : circleC1 ⊆ ⋃ z : circleC1,
      {p : ℝ × ℝ | Real.cos (1 / (2 * ((ja z : ℕ+) : ℝ))) < p.1 * z.1.1 + p.2 * z.1.2} := by
    intro w hw
    exact mem_iUnion.2 ⟨⟨w, hw⟩, (dc_mem_arc_iff hw hw (ja ⟨w, hw⟩)).1 (dc_arc_self w _)⟩
  have hK : IsCompact circleC1 := by
    apply Metric.isCompact_of_isClosed_isBounded
    · show IsClosed {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 = 1}
      exact isClosed_eq (by fun_prop) continuous_const
    · refine (Metric.isBounded_closedBall (x := (0 : ℝ × ℝ)) (r := 1)).subset (fun p hp => ?_)
      have hp' : p.1 ^ 2 + p.2 ^ 2 = 1 := hp
      rw [mem_closedBall_zero_iff, Prod.norm_def]
      refine max_le ?_ ?_ <;> rw [Real.norm_eq_abs, abs_le] <;> constructor <;>
        nlinarith [sq_nonneg p.1, sq_nonneg p.2]
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover
    (fun z : circleC1 => {p : ℝ × ℝ | Real.cos (1 / (2 * ((ja z : ℕ+) : ℝ))) < p.1 * z.1.1 + p.2 * z.1.2})
    (fun z => dc_isOpen_dotSet _ _) hcover
  refine ⟨T.image ia ∪ T.image ib, fun x _ => ?_⟩
  rw [mem_iUnion₂]
  by_cases hx1 : x.1 ∈ circleC1
  · obtain ⟨z, hzT, hzx⟩ := mem_iUnion₂.1 (hT hx1)
    have harc : x.1 ∈ arcOfC1 z.1 (ja z) := (dc_mem_arc_iff hx1 z.2 (ja z)).2 hzx
    exact ⟨ia z, Finset.mem_union_left _ (Finset.mem_image_of_mem ia hzT),
      hsub z (Or.inl harc)⟩
  · have hx2 : x.1 ∈ circleC2 := (dc_union_or x.1 x.2).resolve_left hx1
    obtain ⟨w, hw, hxw⟩ := dc_proj_surj hx2
    obtain ⟨z, hzT, hzw⟩ := mem_iUnion₂.1 (hT hw)
    have harc : w ∈ arcOfC1 z.1 (ja z) := (dc_mem_arc_iff hw z.2 (ja z)).2 hzw
    by_cases hwz : w = z.1
    · have hxeq : x = dcProjPt z := Subtype.ext (by
        show x.1 = projC1ToC2 z.1
        rw [← hxw, hwz])
      exact ⟨ib z, Finset.mem_union_right _ (Finset.mem_image_of_mem ib hzT), by
        rw [hxeq]
        exact hib z⟩
    · have hxU : x ∈ doubleCircleU (dcPtC1 z) (ja z) :=
        Or.inr ⟨w, ⟨harc, hwz⟩, hxw⟩
      exact ⟨ia z, Finset.mem_union_left _ (Finset.mem_image_of_mem ia hzT), hsub z hxU⟩

/-- Engelking 3.1.26.c. The Alexandroff double circle (`AlexandroffDoubleCircle`, the space
built from the neighbourhood system `doubleCircleNbhd`) is a compact space in the book's sense,
that is, Hausdorff and quasi-compact. -/
theorem alexandroffDoubleCircle_isCompactSpace :
    Engelking.IsCompactSpace AlexandroffDoubleCircle := by
  unfold IsCompactSpace
  exact ⟨dc_t2_I3_1_26_c, dc_compact⟩

end Engelking

end I3_1_26_c

section I3_1_27

open Set Topology
namespace Engelking

-- LOCAL HELPERS (private): the least point of `W` is below every point, and every point below
-- `ω₁` has an open neighbourhood lying below it.

private theorem zero_le_ordinalW (x : OrdinalW) : ordinalWZero ≤ x := by
  change (0 : Ordinal) ≤ x.1
  exact zero_le

private theorem exists_open_le (x : OrdinalW) :
    ∃ W : Set OrdinalW, IsOpen W ∧ x ∈ W ∧ ∀ z ∈ W, z ≤ x := by
  by_cases hx : x = ordinalWZero
  · refine ⟨{ordinalWZero}, isOpen_ordinalWZero, Set.mem_singleton_iff.2 hx, ?_⟩
    intro z hz
    rw [Set.mem_singleton_iff.1 hz, hx]
  · have h0 : ordinalWZero < x := lt_of_le_of_ne (zero_le_ordinalW x) (Ne.symm hx)
    refine ⟨{z | ordinalWZero < z ∧ z ≤ x},
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨_, _, h0, rfl⟩), ⟨h0, le_rfl⟩, fun z hz => hz.2⟩

private theorem sep_of_lt {x y : OrdinalW} (h : x < y) :
    ∃ u v : Set OrdinalW, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v := by
  obtain ⟨W, hWo, hxW, hWle⟩ := exists_open_le x
  refine ⟨W, {z | x < z ∧ z ≤ y}, hWo,
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨x, y, h, rfl⟩), hxW, ⟨h, le_rfl⟩, ?_⟩
  exact Set.disjoint_left.2 fun z hzW hzv => absurd (hWle z hzW) (not_le.2 hzv.1)

/-- Engelking 3.1.27. The natural order on the ordinal space `W` (ordinals up to `ω₁`) is a well-order. -/
theorem ordinalW_isWellOrder : IsWellOrder OrdinalW (· < ·) := by
  have : WellFoundedLT OrdinalW := inferInstanceAs (WellFoundedLT (Set.Iic (Ordinal.omega 1)))
  infer_instance

/-- Engelking 3.1.27. The segments `{y, x]` (with `y < x`) together with `{0}` form a base for the
topology of `W`, so the topology is the one generated by this base. -/
theorem ordinalWBase_isBase : IsBase ordinalWBase := by
  have hax : BaseAxioms ordinalWBase := by
    refine ⟨?_, ?_⟩
    · rintro U₁ (⟨a, b, hab, rfl⟩ | rfl) U₂ (⟨c, d, hcd, rfl⟩ | rfl) x hx
      · obtain ⟨⟨ha, hb⟩, ⟨hc, hd⟩⟩ := hx
        refine ⟨{z | max a c < z ∧ z ≤ min b d},
          Or.inl ⟨_, _, lt_of_lt_of_le (max_lt ha hc) (le_min hb hd), rfl⟩,
          ⟨max_lt ha hc, le_min hb hd⟩, ?_⟩
        rintro z ⟨h1, h2⟩
        exact ⟨⟨lt_of_le_of_lt (le_max_left a c) h1, le_trans h2 (min_le_left b d)⟩,
          ⟨lt_of_le_of_lt (le_max_right a c) h1, le_trans h2 (min_le_right b d)⟩⟩
      · obtain ⟨⟨ha, _⟩, hx0⟩ := hx
        rw [Set.mem_singleton_iff.1 hx0] at ha
        exact absurd ha (not_lt.2 (zero_le_ordinalW _))
      · obtain ⟨hx0, ⟨hc, _⟩⟩ := hx
        rw [Set.mem_singleton_iff.1 hx0] at hc
        exact absurd hc (not_lt.2 (zero_le_ordinalW _))
      · exact ⟨{ordinalWZero}, Or.inr rfl, hx.1, fun z hz => ⟨hz, hz⟩⟩
    · intro x
      by_cases hx : x = ordinalWZero
      · exact ⟨{ordinalWZero}, Or.inr rfl, Set.mem_singleton_iff.2 hx⟩
      · have h0 : ordinalWZero < x := lt_of_le_of_ne (zero_le_ordinalW x) (Ne.symm hx)
        exact ⟨{z | ordinalWZero < z ∧ z ≤ x}, Or.inl ⟨_, _, h0, rfl⟩, h0, le_rfl⟩
  exact hax.isBase

/-- Engelking 3.1.27. The ordinal space `W` is a Hausdorff space. -/
theorem ordinalW_t2Space : T2Space OrdinalW := by
  refine ⟨fun x y hxy => ?_⟩
  rcases lt_or_gt_of_ne hxy with h | h
  · exact sep_of_lt h
  · obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := sep_of_lt h
    exact ⟨v, u, hv, hu, hyv, hxu, hd.symm⟩

end Engelking

end I3_1_27

section I3_1_27_a

open Set Topology

namespace Engelking

/-! Helpers for the ordinal space `W`. Ordinals below `ω₁` (inclusive) form a well-order, and the
topology of `W` is generated by the segments `(y, x]` and `{0}`. -/

private instance ordinalW_wellFoundedLT_I3_1_27_a : WellFoundedLT OrdinalW :=
  inferInstanceAs (WellFoundedLT (Set.Iic (Ordinal.omega 1)))

private theorem ordinalWZero_le_I3_1_27_a (z : OrdinalW) : ordinalWZero ≤ z :=
  show (0 : Ordinal) ≤ z.1 from zero_le

/-- The top point `ω₁` of `W`. -/
private noncomputable def ordinalWTop_I3_1_27_a : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private theorem le_ordinalWTop_I3_1_27_a (z : OrdinalW) : z ≤ ordinalWTop_I3_1_27_a :=
  show z.1 ≤ Ordinal.omega 1 from Set.mem_Iic.1 z.2

/-- Every open set of `W` containing a point `x ≠ 0` contains a whole segment `(y, x]` with `y < x`.
Proved by induction on how the open set is built from the base. -/
private theorem ordinalW_gen_open_I3_1_27_a {U : Set OrdinalW}
    (hU : TopologicalSpace.GenerateOpen ordinalWBase U) :
    ∀ x ∈ U, x ≠ ordinalWZero → ∃ y, y < x ∧ {z | y < z ∧ z ≤ x} ⊆ U := by
  induction hU with
  | basic s hs =>
    intro x hx hx0
    rcases hs with ⟨y, x', _, rfl⟩ | hs0
    · obtain ⟨h1, h2⟩ := hx
      exact ⟨y, h1, fun z hz => ⟨hz.1, hz.2.trans h2⟩⟩
    · rw [Set.mem_singleton_iff] at hs0
      subst hs0
      exact absurd (Set.mem_singleton_iff.1 hx) hx0
  | univ =>
    intro x _ hx0
    exact ⟨ordinalWZero, lt_of_le_of_ne (ordinalWZero_le_I3_1_27_a x) (Ne.symm hx0), fun _ _ => trivial⟩
  | inter s t _ _ ihs iht =>
    intro x hx hx0
    obtain ⟨ys, hys, hsub⟩ := ihs x hx.1 hx0
    obtain ⟨yt, hyt, htsub⟩ := iht x hx.2 hx0
    refine ⟨max ys yt, max_lt hys hyt, fun z hz => ⟨?_, ?_⟩⟩
    · exact hsub ⟨lt_of_le_of_lt (le_max_left ys yt) hz.1, hz.2⟩
    · exact htsub ⟨lt_of_le_of_lt (le_max_right ys yt) hz.1, hz.2⟩
  | sUnion S _ ih =>
    intro x hx hx0
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨y, hy, hsub⟩ := ih s hs x hxs hx0
    exact ⟨y, hy, fun z hz => ⟨s, hs, hsub hz⟩⟩

private theorem ordinalW_exists_Ioc_I3_1_27_a {U : Set OrdinalW} (hU : IsOpen U) {x : OrdinalW}
    (hx : x ∈ U) (hx0 : x ≠ ordinalWZero) :
    ∃ y, y < x ∧ {z | y < z ∧ z ≤ x} ⊆ U :=
  ordinalW_gen_open_I3_1_27_a hU x hx hx0

/-- Separation of two points `a < b`: the point `a` gets the open set `{0}` or `(0, a]`, and `b`
gets the segment `(a, b]`. -/
private theorem ordinalW_sep {a b : OrdinalW} (hab : a < b) :
    ∃ u v : Set OrdinalW, IsOpen u ∧ IsOpen v ∧ a ∈ u ∧ b ∈ v ∧ Disjoint u v := by
  by_cases ha : a = ordinalWZero
  · refine ⟨{ordinalWZero}, {z | a < z ∧ z ≤ b}, isOpen_ordinalWZero,
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, b, hab, rfl⟩), ?_, ⟨hab, le_rfl⟩, ?_⟩
    · rw [Set.mem_singleton_iff, ha]
    · rw [Set.disjoint_left]
      intro z hz hz'
      obtain ⟨h1, -⟩ := hz'
      rw [Set.mem_singleton_iff.1 hz, ha] at h1
      exact lt_irrefl _ h1
  · have ha' : ordinalWZero < a := lt_of_le_of_ne (ordinalWZero_le_I3_1_27_a a) (Ne.symm ha)
    refine ⟨{z | ordinalWZero < z ∧ z ≤ a}, {z | a < z ∧ z ≤ b},
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨ordinalWZero, a, ha', rfl⟩),
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, b, hab, rfl⟩), ⟨ha', le_rfl⟩, ⟨hab, le_rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    intro z hz hz'
    exact (lt_irrefl a) (lt_of_lt_of_le hz'.1 hz.2)

private theorem ordinalW_t2 : T2Space OrdinalW := by
  refine ⟨fun x y hxy => ?_⟩
  rcases lt_or_gt_of_ne hxy with h | h
  · obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := ordinalW_sep h
    exact ⟨u, v, hu, hv, hxu, hyv, hd⟩
  · obtain ⟨u, v, hu, hv, hyu, hxv, hd⟩ := ordinalW_sep h
    exact ⟨v, u, hv, hu, hxv, hyu, hd.symm⟩

/-- Transfinite argument: for every open cover, the initial segment `[0, x]` is covered by finitely
many members, for every `x ∈ W`. -/
private theorem ordinalW_cover_finite {S : Type 1} (U : S → Set OrdinalW)
    (hU : ∀ s, IsOpen (U s)) (hcov : Engelking.IsCover U) :
    ∃ T : Finset S, ⋃ s ∈ T, U s = univ := by
  classical
  have hcov' : ⋃ s, U s = univ := hcov
  have key : ∀ x : OrdinalW, ∃ T : Finset S, ∀ z, z ≤ x → z ∈ ⋃ s ∈ T, U s := by
    intro x
    refine WellFoundedLT.induction (motive := fun x => ∃ T : Finset S, ∀ z, z ≤ x → z ∈ ⋃ s ∈ T, U s)
      x ?_
    intro x ih
    have hx : x ∈ ⋃ s, U s := by rw [hcov']; exact mem_univ x
    obtain ⟨s0, hs0⟩ := mem_iUnion.1 hx
    by_cases hx0 : x = ordinalWZero
    · refine ⟨{s0}, fun z hz => ?_⟩
      have hxz : x ≤ z := by rw [hx0]; exact ordinalWZero_le_I3_1_27_a z
      have hzx : z = x := le_antisymm hz hxz
      exact mem_iUnion₂.2 ⟨s0, Finset.mem_singleton_self s0, by rw [hzx]; exact hs0⟩
    · obtain ⟨y, hyx, hsub⟩ := ordinalW_exists_Ioc_I3_1_27_a (hU s0) hs0 hx0
      obtain ⟨T, hT⟩ := ih y hyx
      refine ⟨insert s0 T, fun z hz => ?_⟩
      rcases le_or_gt z y with h | h
      · obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 (hT z h)
        exact mem_iUnion₂.2 ⟨s, Finset.mem_insert_of_mem hs, hzs⟩
      · exact mem_iUnion₂.2 ⟨s0, Finset.mem_insert_self s0 T,
          hsub (show z ∈ {z | y < z ∧ z ≤ x} from ⟨h, hz⟩)⟩
  obtain ⟨T, hT⟩ := key ordinalWTop_I3_1_27_a
  refine ⟨T, Set.eq_univ_of_forall fun z => hT z (le_ordinalWTop_I3_1_27_a z)⟩

/-- Engelking 3.1.27.a. The ordinal space `W` (`OrdinalW`, the ordinals up to `ω₁` with the
topology generated by the segments and `{0}`) is a compact space in the book's sense,
that is, Hausdorff and quasi-compact. -/
theorem ordinalW_isCompactSpace : Engelking.IsCompactSpace OrdinalW := by
  rw [Engelking.isCompactSpace_iff]
  exact ⟨ordinalW_t2, Engelking.compactSpace_iff_finite_subcover.2
    (fun {S} U hU hcov => ordinalW_cover_finite U hU hcov)⟩

end Engelking

end I3_1_27_a

section I3_1_27_b

open Set Topology

namespace Engelking

/-! Strategy. The topology of `W` is the order topology of `[0, ω₁]`, so Mathlib's
`OrderTopology` gives `T5Space W`, and no compactness is needed. Closures in `W` of `A`, `B` can
only meet at `ω₁`; if they both did, we could build an increasing countable sequence alternating
between `A` and `B` whose supremum `λ < ω₁` lies in both closures, a contradiction. -/

/-- The top point `ω₁` of `W`. -/
private noncomputable def wTop : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private lemma val_le_omega (x : OrdinalW) : x.1 ≤ Ordinal.omega 1 := Set.mem_Iic.1 x.2

private lemma lt_wTop_iff (x : OrdinalW) : x < wTop ↔ x.1 ≠ Ordinal.omega 1 := by
  show x.1 < Ordinal.omega 1 ↔ _
  exact ⟨fun h => h.ne, fun h => lt_of_le_of_ne (val_le_omega x) h⟩

/-- Open rays of `W` are open in the base topology. -/
private lemma isOpen_Ioi_W (a : OrdinalW) : IsOpen {z : OrdinalW | a < z} := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  refine ⟨{w | a < w ∧ w ≤ z}, fun w hw => hw.1, ?_, hz, le_rfl⟩
  exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, z, hz, rfl⟩)

private lemma isOpen_Iio_W (a : OrdinalW) : IsOpen {z : OrdinalW | z < a} := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  by_cases h0 : z = ordinalWZero
  · refine ⟨{ordinalWZero}, ?_, TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr rfl), ?_⟩
    · intro w hw
      have hw' : w = z := (Set.mem_singleton_iff.1 hw).trans h0.symm
      show w < a
      rw [hw']
      exact hz
    · exact Set.mem_singleton_iff.2 h0
  · have hle : ordinalWZero ≤ z := show (0 : Ordinal) ≤ z.1 from zero_le
    have hpos : ordinalWZero < z := lt_of_le_of_ne hle (fun h => h0 h.symm)
    refine ⟨{w | ordinalWZero < w ∧ w ≤ z}, fun w hw => lt_of_le_of_lt hw.2 hz, ?_, ⟨hpos, le_rfl⟩⟩
    exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨ordinalWZero, z, hpos, rfl⟩)

private lemma preorder_isOpen_Ioi (a : OrdinalW) :
    IsOpen[Preorder.topology OrdinalW] {z : OrdinalW | a < z} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩

private lemma preorder_isOpen_Iio (a : OrdinalW) :
    IsOpen[Preorder.topology OrdinalW] {z : OrdinalW | z < a} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inr rfl⟩

/-- The base topology of `W` is the order topology. -/
private lemma topology_eq_preorder :
    (inferInstance : TopologicalSpace OrdinalW) = Preorder.topology OrdinalW := by
  apply le_antisymm
  · unfold Preorder.topology
    refine le_generateFrom ?_
    rintro S ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi_W a
    · exact isOpen_Iio_W a
  · show _ ≤ TopologicalSpace.generateFrom ordinalWBase
    refine le_generateFrom ?_
    rintro S (⟨y, x, hyx, rfl⟩ | rfl)
    · by_cases hx : x.1 = Ordinal.omega 1
      · have hset : {w : OrdinalW | y < w ∧ w ≤ x} = {w | y < w} := by
          ext w
          refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
          show w.1 ≤ x.1
          rw [hx]
          exact val_le_omega w
        rw [hset]
        exact preorder_isOpen_Ioi y
      · have hx' : x.1 < Ordinal.omega 1 := lt_of_le_of_ne (val_le_omega x) hx
        let x' : OrdinalW := ⟨Order.succ x.1, Set.mem_Iic.2 (Order.succ_le_of_lt hx')⟩
        have key : ∀ w : OrdinalW, w ≤ x ↔ w < x' := by
          intro w
          show w.1 ≤ x.1 ↔ w.1 < Order.succ x.1
          exact (Order.lt_succ_iff_of_not_isMax (not_isMax _)).symm
        have hset : {w : OrdinalW | y < w ∧ w ≤ x} = {w | y < w} ∩ {w | w < x'} := by
          ext w
          exact ⟨fun h => ⟨h.1, (key w).1 h.2⟩, fun h => ⟨h.1, (key w).2 h.2⟩⟩
        rw [hset]
        exact @IsOpen.inter OrdinalW (Preorder.topology OrdinalW) _ _
          (preorder_isOpen_Ioi y) (preorder_isOpen_Iio x')
    · let one : OrdinalW := ⟨1, Set.mem_Iic.2 (Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one).le⟩
      have hset : ({ordinalWZero} : Set OrdinalW) = {z | z < one} := by
        ext w
        constructor
        · intro h
          have h0 : w.1 = 0 := congrArg Subtype.val (Set.mem_singleton_iff.1 h)
          show w.1 < 1
          rw [h0]
          exact zero_lt_one
        · intro h
          apply Set.mem_singleton_iff.2
          apply Subtype.ext
          show w.1 = 0
          exact Order.lt_one_iff.1 h
      rw [hset]
      exact preorder_isOpen_Iio one

private instance : OrderTopology OrdinalW := ⟨topology_eq_preorder⟩

/-- Closure criterion in an order topology: a point that is a limit from below of `S`. -/
private lemma mem_closure_of_forall {S : Set OrdinalW} {p : OrdinalW} (hpos : ∃ l, l < p)
    (h : ∀ y : OrdinalW, y < p → ∃ s ∈ S, y < s ∧ s ≤ p) : p ∈ closure S := by
  rw [mem_closure_iff]
  intro U hU hpU
  obtain ⟨l, hl, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hpU) hpos
  obtain ⟨s, hsS, hls, hsp⟩ := h l hl
  exact ⟨s, hsub ⟨hls, hsp⟩, hsS⟩

/-- A point of `W₀` in the closure in `W` of a set closed in `W₀` lies in that set. -/
private lemma mem_of_closure_sub {A : Set ↥ordinalW0} (hA : IsClosed A) {p : OrdinalW}
    (hp : p ∈ closure (Subtype.val '' A : Set OrdinalW)) (hp0 : p ∈ ordinalW0) :
    ∃ a ∈ A, (a : OrdinalW) = p := by
  obtain ⟨C, hC, hAC⟩ := isClosed_induced_iff.1 hA
  have hsub : (Subtype.val '' A : Set OrdinalW) ⊆ C := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← hAC] at ha
    exact ha
  have hpA : (⟨p, hp0⟩ : ↥ordinalW0) ∈ A := by
    rw [← hAC]
    exact closure_minimal hsub hC hp
  exact ⟨_, hpA, rfl⟩

/-- If `A` and `B` are closed in `W₀` and both are cofinal in `W₀`, we get a contradiction. -/
private lemma not_both_cofinal {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅)
    (hpA : wTop ∈ closure (Subtype.val '' A : Set OrdinalW))
    (hpB : wTop ∈ closure (Subtype.val '' B : Set OrdinalW)) : False := by
  have unbA : ∀ g : ↥ordinalW0, ∃ a : ↥ordinalW0, a ∈ A ∧ g.1 < a.1 := by
    intro g
    have hg : g.1 < wTop := (lt_wTop_iff _).2 g.2
    obtain ⟨z, hz, a, ha, rfl⟩ := (mem_closure_iff.1 hpA) {z | g.1 < z} (isOpen_Ioi_W _) hg
    exact ⟨a, ha, hz⟩
  have unbB : ∀ g : ↥ordinalW0, ∃ b : ↥ordinalW0, b ∈ B ∧ g.1 < b.1 := by
    intro g
    have hg : g.1 < wTop := (lt_wTop_iff _).2 g.2
    obtain ⟨z, hz, b, hb, rfl⟩ := (mem_closure_iff.1 hpB) {z | g.1 < z} (isOpen_Ioi_W _) hg
    exact ⟨b, hb, hz⟩
  choose fA hfAmem hfAlt using unbA
  choose fB hfBmem hfBlt using unbB
  have z0 : ↥ordinalW0 :=
    ⟨ordinalWZero, (lt_trans Ordinal.omega0_pos Ordinal.omega0_lt_omega_one).ne⟩
  let a : ℕ → ↥ordinalW0 := fun n => (fun x => fA (fB x))^[n] z0
  have ha_succ : ∀ n, a (n + 1) = fA (fB (a n)) := fun n => Function.iterate_succ_apply' _ _ _
  have ha_mem : ∀ n, a (n + 1) ∈ A := fun n => by rw [ha_succ]; exact hfAmem _
  have hstep : ∀ n, (a n).1.1 < (a (n + 1)).1.1 := by
    intro n
    have h := (hfBlt (a n)).trans (hfAlt (fB (a n)))
    rw [ha_succ]
    exact h
  have hlt : ∀ n, (a n).1.1 < Ordinal.omega 1 := fun n => lt_of_le_of_ne (val_le_omega _) (a n).2
  obtain ⟨lam, hlam_def⟩ : ∃ l : Ordinal, l = ⨆ n, (a n).1.1 := ⟨_, rfl⟩
  have hbdd : BddAbove (Set.range fun n => (a n).1.1) :=
    ⟨Ordinal.omega 1, by rintro _ ⟨n, rfl⟩; exact (hlt n).le⟩
  have hle : ∀ n, (a n).1.1 ≤ lam := by
    intro n
    rw [hlam_def]
    exact le_ciSup hbdd n
  have hlam : lam < Ordinal.omega 1 := by
    rw [hlam_def]
    exact Ordinal.iSup_lt_omega_one (f := fun n => (a n).1.1) hlt
  let p : OrdinalW := ⟨lam, Set.mem_Iic.2 hlam.le⟩
  have hpos : ∃ l, l < p := ⟨(a 0).1, show (a 0).1.1 < lam from lt_of_lt_of_le (hstep 0) (hle 1)⟩
  have hpW0 : p ∈ ordinalW0 := hlam.ne
  have hcA : p ∈ closure (Subtype.val '' A : Set OrdinalW) := by
    apply mem_closure_of_forall hpos
    intro y hy
    have hy1 : y.1 < lam := hy
    have hy2 : y.1 < ⨆ n, (a n).1.1 := by rw [← hlam_def]; exact hy1
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hy2
    refine ⟨(a (n + 1)).1, ⟨a (n + 1), ha_mem n, rfl⟩, ?_, ?_⟩
    · show y.1 < (a (n + 1)).1.1
      exact lt_trans hn (hstep n)
    · show (a (n + 1)).1.1 ≤ lam
      exact hle (n + 1)
  have hcB : p ∈ closure (Subtype.val '' B : Set OrdinalW) := by
    apply mem_closure_of_forall hpos
    intro y hy
    have hy1 : y.1 < lam := hy
    have hy2 : y.1 < ⨆ n, (a n).1.1 := by rw [← hlam_def]; exact hy1
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hy2
    have hfB' : (a n).1.1 < (fB (a n)).1.1 := hfBlt (a n)
    have hnext : (fB (a n)).1.1 < (a (n + 1)).1.1 := by
      rw [ha_succ]
      exact hfAlt (fB (a n))
    refine ⟨(fB (a n)).1, ⟨fB (a n), hfBmem _, rfl⟩, ?_, ?_⟩
    · show y.1 < (fB (a n)).1.1
      exact lt_trans hn hfB'
    · show (fB (a n)).1.1 ≤ lam
      exact le_trans hnext.le (hle (n + 1))
  obtain ⟨a', ha'A, ha'p⟩ := mem_of_closure_sub hA hcA hpW0
  obtain ⟨b', hb'B, hb'p⟩ := mem_of_closure_sub hB hcB hpW0
  have hab : a' = b' := Subtype.ext (ha'p.trans hb'p.symm)
  exact (Set.eq_empty_iff_forall_notMem.1 hAB) a' ⟨ha'A, by rw [hab]; exact hb'B⟩

/-- The closure statement, proved before the normality theorem uses it. -/
private lemma closures_disjoint_aux
    {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    closure (Subtype.val '' A : Set OrdinalW) ∩ closure (Subtype.val '' B : Set OrdinalW) = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro p ⟨hpA, hpB⟩
  by_cases hp : p.1 = Ordinal.omega 1
  · have hpt : p = wTop := Subtype.ext hp
    rw [hpt] at hpA hpB
    exact not_both_cofinal hA hB hAB hpA hpB
  · have hp0 : p ∈ ordinalW0 := hp
    obtain ⟨a, haA, hap⟩ := mem_of_closure_sub hA hpA hp0
    obtain ⟨b, hbB, hbp⟩ := mem_of_closure_sub hB hpB hp0
    have hab : a = b := Subtype.ext (hap.trans hbp.symm)
    exact (Set.eq_empty_iff_forall_notMem.1 hAB) a ⟨haA, by rw [hab]; exact hbB⟩

/-- Engelking 3.1.27.b. The subspace `W₀ = W ∖ {ω₁}` of the ordinal space is normal, in the
book's sense (includes `T₁`). -/
theorem ordinalW0_isNormalSpace :
    Engelking.IsNormalSpace ↥ordinalW0 := by
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  have hcl := closures_disjoint_aux hA hB hAB
  have hd : Disjoint (closure (Subtype.val '' A : Set OrdinalW))
      (closure (Subtype.val '' B : Set OrdinalW)) :=
    Set.disjoint_iff_inter_eq_empty.2 hcl
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    NormalSpace.normal _ _ isClosed_closure isClosed_closure hd
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
    hV.preimage continuous_subtypeVal, ?_, ?_, ?_⟩
  · intro a ha
    exact hAU (subset_closure ⟨a, ha, rfl⟩)
  · intro b hb
    exact hBV (subset_closure ⟨b, hb, rfl⟩)
  · rw [← Set.preimage_inter, Set.disjoint_iff_inter_eq_empty.1 hUV, Set.preimage_empty]

/-- Engelking 3.1.27.b. If `A` and `B` are disjoint closed subsets of `W₀`, their closures in the
whole space `W` are still disjoint. -/
theorem ordinalW0_closure_disjoint_of_disjoint_closed
    {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    closure (Subtype.val '' A : Set OrdinalW) ∩ closure (Subtype.val '' B : Set OrdinalW) = ∅ := by
  exact closures_disjoint_aux hA hB hAB

end Engelking

end I3_1_27_b

section I3_1_27_c

open Set Topology

namespace Engelking

/-! Strategy. The book reads 3.1.27.c off Theorem 3.2.1 (a dense subspace `A` of `X` and a
continuous map into a compact space extend iff preimages of disjoint closed sets have disjoint
closures) together with the closure property of 3.1.27.b. Those results are later in the book
or still unproved here, so the argument is carried out directly:

* `W₀` is dense in `W`, and the closures in `W` of disjoint closed subsets of `W₀` are disjoint
  (3.1.27.b, reproved below; the only point needing an argument is `ω₁`, where we use that two
  closed unbounded subsets of `ω₁` meet).
* For `f : W₀ → I` and `x ∈ W`, the closures of the images of the open neighbourhoods of `x`
  form a directed family of nonempty compact sets. Their intersection is a single point `F x`
  (two different points would separate the closures of two disjoint closed sets), and `F` is
  the continuous extension of `f`. -/

/-! ## Basic facts about `W` and `W₀` -/

/-- The point `ω₁` of `W`, the one point removed to obtain `W₀`. -/
private noncomputable def ow0Top_I3_1_27_c : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- The point of `W` given by an ordinal `a ≤ ω₁`. -/
private def ow0Pt_I3_1_27_c (a : Ordinal) (h : a ≤ Ordinal.omega 1) : OrdinalW := ⟨a, Set.mem_Iic.2 h⟩

private lemma ow0_lt_iff_I3_1_27_c {x y : OrdinalW} : x < y ↔ x.1 < y.1 := Iff.rfl

private lemma ow0_le_iff_I3_1_27_c {x y : OrdinalW} : x ≤ y ↔ x.1 ≤ y.1 := Iff.rfl

/-- Every point of `W₀` is below `ω₁`. -/
private lemma ow0_val_lt_omega_I3_1_27_c (p : ↥ordinalW0) : p.1.1 < Ordinal.omega 1 :=
  lt_of_le_of_ne (Set.mem_Iic.1 p.1.2) p.2

/-- If `c ≠ 0` lies in an open set `O`, then some `y < c` satisfies `(y, c] ⊆ O`. -/
private lemma ow0_exists_Ioc_subset_I3_1_27_c {c : OrdinalW} (hc : c ≠ ordinalWZero) {O : Set OrdinalW}
    (hO : IsOpen O) (hcO : c ∈ O) :
    ∃ y : OrdinalW, y < c ∧ {z : OrdinalW | y < z ∧ z ≤ c} ⊆ O := by
  obtain ⟨V, hVB, hcV, hVO⟩ :=
    (isBase_iff_forall_isNbhd.1 ordinalWBase_isBase).2 c O (show IsOpen O ∧ c ∈ O from ⟨hO, hcO⟩)
  rcases hVB with ⟨y, x, hyx, hV⟩ | hV
  · rw [hV] at hcV hVO
    obtain ⟨hyc, hcx⟩ := hcV
    exact ⟨y, hyc, fun z hz => hVO ⟨hz.1, hz.2.trans hcx⟩⟩
  · rw [Set.mem_singleton_iff] at hV
    rw [hV, Set.mem_singleton_iff] at hcV
    exact absurd hcV hc

/-- `W₀` is dense in `W`. -/
private lemma ow0_dense_I3_1_27_c : Dense (ordinalW0 : Set OrdinalW) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨c, hcU⟩
  by_cases h : c.1 = Ordinal.omega 1
  · have hc0 : c ≠ ordinalWZero := by
      intro h0
      have h1 := congrArg Subtype.val h0
      exact (Ordinal.omega_pos 1).ne' (h.symm.trans h1)
    obtain ⟨y, hyc, hsub⟩ := ow0_exists_Ioc_subset_I3_1_27_c hc0 hU hcU
    have hyω : y.1 < Ordinal.omega 1 := by
      have := ow0_lt_iff_I3_1_27_c.1 hyc
      rwa [h] at this
    have hzlt : Order.succ y.1 < Ordinal.omega 1 := (Cardinal.isSuccLimit_omega 1).succ_lt hyω
    refine ⟨⟨Order.succ y.1, Set.mem_Iic.2 hzlt.le⟩, hsub ⟨?_, ?_⟩, ne_of_lt hzlt⟩
    · exact ow0_lt_iff_I3_1_27_c.2 (Order.lt_succ _)
    · refine ow0_le_iff_I3_1_27_c.2 ?_
      show Order.succ y.1 ≤ c.1
      rw [h]
      exact hzlt.le
  · exact ⟨c, hcU, h⟩

/-- A point of `W₀` lying in the closure (in `W`) of a closed subset `P` of `W₀` belongs to `P`. -/
private lemma ow0_mem_of_closure_I3_1_27_c {P : Set ↥ordinalW0} (hP : IsClosed P) {x : OrdinalW}
    (hx : x ∈ ordinalW0) (h : x ∈ closure (Subtype.val '' P : Set OrdinalW)) :
    (⟨x, hx⟩ : ↥ordinalW0) ∈ P := by
  rw [← hP.closure_eq, closure_subtype]
  exact h

/-- If `ω₁` lies in the closure of `P ⊆ W₀`, then `P` is unbounded below `ω₁`. -/
private lemma ow0_unbounded_I3_1_27_c {P : Set ↥ordinalW0} {α : Ordinal} (hα : α < Ordinal.omega 1)
    (hx : ow0Top_I3_1_27_c ∈ closure (Subtype.val '' P : Set OrdinalW)) :
    ∃ p ∈ P, α < p.1.1 := by
  have hlt : ow0Pt_I3_1_27_c α hα.le < ow0Top_I3_1_27_c := ow0_lt_iff_I3_1_27_c.2 hα
  have hO : IsOpen {z : OrdinalW | ow0Pt_I3_1_27_c α hα.le < z ∧ z ≤ ow0Top_I3_1_27_c} :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨_, _, hlt, rfl⟩)
  obtain ⟨w, ⟨hwO, p, hpP, rfl⟩⟩ := mem_closure_iff.1 hx _ hO ⟨hlt, le_rfl⟩
  exact ⟨p, hpP, ow0_lt_iff_I3_1_27_c.1 hwO.1⟩

/-- The club argument. Alternate choices from `P` and `Q` produce an increasing sequence
`t₀ < t₁ < …` below `ω₁`; its supremum `δ` is below `ω₁` and lies in both closures, hence in both
`P` and `Q`, which is impossible. -/
private lemma ow0_club_contra_I3_1_27_c (P Q : Set ↥ordinalW0) (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : Disjoint P Q) (gP gQ : Ordinal → ↥ordinalW0)
    (hgP : ∀ α, gP α ∈ P ∧ (α < Ordinal.omega 1 → α < (gP α).1.1))
    (hgQ : ∀ α, gQ α ∈ Q ∧ (α < Ordinal.omega 1 → α < (gQ α).1.1)) : False := by
  let t : ℕ → Ordinal := fun n => Nat.rec 0 (fun _ a => (gQ (gP a).1.1).1.1) n
  have ht0 : t 0 = 0 := rfl
  have htS : ∀ n, t (n + 1) = (gQ (gP (t n)).1.1).1.1 := fun n => rfl
  have hlt1 : ∀ n, t n < Ordinal.omega 1 := by
    intro n
    induction n with
    | zero => rw [ht0]; exact Ordinal.omega_pos 1
    | succ n _ => rw [htS]; exact ow0_val_lt_omega_I3_1_27_c _
  have hstep : ∀ n, t n < (gP (t n)).1.1 := fun n => (hgP _).2 (hlt1 n)
  have hstep2 : ∀ n, (gP (t n)).1.1 < t (n + 1) := fun n => by
    rw [htS]
    exact (hgQ _).2 (ow0_val_lt_omega_I3_1_27_c _)
  have hmono : ∀ n, t n < t (n + 1) := fun n => (hstep n).trans (hstep2 n)
  have hbdd : BddAbove (Set.range t) :=
    ⟨Ordinal.omega 1, by rintro _ ⟨n, rfl⟩; exact (hlt1 n).le⟩
  have hδlt : (⨆ n, t n) < Ordinal.omega 1 := Ordinal.iSup_lt_omega_one hlt1
  set δ : Ordinal := ⨆ n, t n with hδdef
  have hδ0 : 0 < δ := lt_of_le_of_lt zero_le (lt_of_lt_of_le (hmono 0) (le_ciSup hbdd 1))
  have hδne : ow0Pt_I3_1_27_c δ hδlt.le ≠ ordinalWZero := by
    intro h0
    exact hδ0.ne' (congrArg Subtype.val h0)
  have hne : ow0Pt_I3_1_27_c δ hδlt.le ∈ ordinalW0 := ne_of_lt hδlt
  -- `δ` lies in the closure of `P` and of `Q`
  have hclosP : ow0Pt_I3_1_27_c δ hδlt.le ∈
      closure (Subtype.val '' P : Set OrdinalW) := by
    refine mem_closure_iff.2 fun O hO hδO => ?_
    obtain ⟨y, hyδ, hsub⟩ := ow0_exists_Ioc_subset_I3_1_27_c hδne hO hδO
    obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 (ow0_lt_iff_I3_1_27_c.1 hyδ)
    refine ⟨_, hsub ⟨ow0_lt_iff_I3_1_27_c.2 (hn.trans (hstep n)), ow0_le_iff_I3_1_27_c.2 ?_⟩, gP (t n), (hgP _).1, rfl⟩
    exact ((hstep2 n).le).trans (le_ciSup hbdd (n + 1))
  have hclosQ : ow0Pt_I3_1_27_c δ hδlt.le ∈
      closure (Subtype.val '' Q : Set OrdinalW) := by
    refine mem_closure_iff.2 fun O hO hδO => ?_
    obtain ⟨y, hyδ, hsub⟩ := ow0_exists_Ioc_subset_I3_1_27_c hδne hO hδO
    obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 (ow0_lt_iff_I3_1_27_c.1 hyδ)
    refine ⟨_, hsub ⟨ow0_lt_iff_I3_1_27_c.2 (hn.trans (hmono n)), ow0_le_iff_I3_1_27_c.2 (le_ciSup hbdd (n + 1))⟩,
      gQ (gP (t n)).1.1, (hgQ _).1, rfl⟩
  have hPδ := ow0_mem_of_closure_I3_1_27_c hP hne hclosP
  have hQδ := ow0_mem_of_closure_I3_1_27_c hQ hne hclosQ
  exact Set.disjoint_left.1 hPQ hPδ hQδ

/-- Two disjoint closed subsets of `W₀` have disjoint closures in `W` (3.1.27.b). -/
private lemma ow0_closure_disjoint_I3_1_27_c (P Q : Set ↥ordinalW0) (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : Disjoint P Q) :
    Disjoint (closure (Subtype.val '' P : Set OrdinalW))
      (closure (Subtype.val '' Q : Set OrdinalW)) := by
  rw [Set.disjoint_left]
  intro x hxP hxQ
  by_cases hx : x.1 = Ordinal.omega 1
  · have hxT : x = ow0Top_I3_1_27_c := Subtype.ext hx
    rw [hxT] at hxP hxQ
    have hPunb : ∀ α : Ordinal, ∃ p : ↥ordinalW0, p ∈ P ∧ (α < Ordinal.omega 1 → α < p.1.1) := by
      intro α
      by_cases hα : α < Ordinal.omega 1
      · obtain ⟨p, hp, hlt⟩ := ow0_unbounded_I3_1_27_c hα hxP
        exact ⟨p, hp, fun _ => hlt⟩
      · obtain ⟨p, hp, _⟩ := ow0_unbounded_I3_1_27_c (Ordinal.omega_pos 1) hxP
        exact ⟨p, hp, fun h => absurd h hα⟩
    have hQunb : ∀ α : Ordinal, ∃ p : ↥ordinalW0, p ∈ Q ∧ (α < Ordinal.omega 1 → α < p.1.1) := by
      intro α
      by_cases hα : α < Ordinal.omega 1
      · obtain ⟨p, hp, hlt⟩ := ow0_unbounded_I3_1_27_c hα hxQ
        exact ⟨p, hp, fun _ => hlt⟩
      · obtain ⟨p, hp, _⟩ := ow0_unbounded_I3_1_27_c (Ordinal.omega_pos 1) hxQ
        exact ⟨p, hp, fun h => absurd h hα⟩
    choose gP hgP using hPunb
    choose gQ hgQ using hQunb
    exact ow0_club_contra_I3_1_27_c P Q hP hQ hPQ gP gQ hgP hgQ
  · have hx0 : x ∈ ordinalW0 := hx
    exact Set.disjoint_left.1 hPQ (ow0_mem_of_closure_I3_1_27_c hP hx0 hxP)
      (ow0_mem_of_closure_I3_1_27_c hQ hx0 hxQ)

/-! ## Extending `f` by cluster values -/

/-- The neighbourhood images: the closure of the image under `f` of the points of `W₀` in `U`. -/
private def ow0NbhdImage_I3_1_27_c (f : ↥ordinalW0 → unitInterval) (U : Set OrdinalW) : Set unitInterval :=
  closure (f '' {a : ↥ordinalW0 | (a : OrdinalW) ∈ U})

private lemma ow0NbhdImage_mono_I3_1_27_c (f : ↥ordinalW0 → unitInterval) {U V : Set OrdinalW}
    (h : U ⊆ V) : ow0NbhdImage_I3_1_27_c f U ⊆ ow0NbhdImage_I3_1_27_c f V :=
  closure_mono (Set.image_mono fun _ ha => h ha)

private lemma ow0NbhdImage_nonempty_I3_1_27_c (f : ↥ordinalW0 → unitInterval) {U : Set OrdinalW}
    (hU : IsOpen U) {x : OrdinalW} (hx : x ∈ U) : (ow0NbhdImage_I3_1_27_c f U).Nonempty := by
  obtain ⟨y, hyW, hyU⟩ := ow0_dense_I3_1_27_c.exists_mem_open hU ⟨x, hx⟩
  exact ⟨f ⟨y, hyW⟩, subset_closure ⟨⟨y, hyW⟩, hyU, rfl⟩⟩

/-- Compactness of `I`: a directed family of nonempty closed sets has nonempty intersection. -/
private lemma ow0_inter_nonempty_I3_1_27_c {ι : Type*} [Nonempty ι] (K : ι → Set unitInterval)
    (hdir : Directed (· ⊇ ·) K) (hne : ∀ i, (K i).Nonempty) (hcl : ∀ i, IsClosed (K i)) :
    (⋂ i, K i).Nonempty :=
  IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hdir hne
    (fun i => (hcl i).isCompact) hcl

/-- Open neighbourhoods of a point `x` of `W`. -/
private abbrev ow0Nbhd_I3_1_27_c (x : OrdinalW) := {U : Set OrdinalW // IsOpen U ∧ x ∈ U}

private instance ow0Nbhd_nonempty_I3_1_27_c (x : OrdinalW) : Nonempty (ow0Nbhd_I3_1_27_c x) :=
  ⟨⟨Set.univ, isOpen_univ, Set.mem_univ x⟩⟩

private lemma ow0Nbhd_directed_I3_1_27_c (f : ↥ordinalW0 → unitInterval) (x : OrdinalW)
    (K : ow0Nbhd_I3_1_27_c x → Set unitInterval) (hK : ∀ i, K i = ow0NbhdImage_I3_1_27_c f i.1) :
    Directed (· ⊇ ·) K := by
  intro i j
  refine ⟨⟨i.1 ∩ j.1, (i.2.1.inter j.2.1), i.2.2, j.2.2⟩, ?_, ?_⟩
  · rw [hK, hK]
    exact ow0NbhdImage_mono_I3_1_27_c f Set.inter_subset_left
  · rw [hK, hK]
    exact ow0NbhdImage_mono_I3_1_27_c f Set.inter_subset_right

/-- Two distinct points cannot both be approached by `f` from a neighbourhood of `x`. -/
private lemma ow0_not_both_approach_I3_1_27_c (f : ↥ordinalW0 → unitInterval) (hf : Continuous f)
    (x : OrdinalW) (s t : unitInterval) (hst : s < t)
    (hs : ∀ U : ow0Nbhd_I3_1_27_c x, s ∈ ow0NbhdImage_I3_1_27_c f U.1)
    (ht : ∀ U : ow0Nbhd_I3_1_27_c x, t ∈ ow0NbhdImage_I3_1_27_c f U.1) : False := by
  obtain ⟨a, hsa, hat⟩ := exists_between hst
  obtain ⟨b, hab, hbt⟩ := exists_between hat
  have hPc : IsClosed (f ⁻¹' Set.Iic a) := IsClosed.preimage hf isClosed_Iic
  have hQc : IsClosed (f ⁻¹' Set.Ici b) := IsClosed.preimage hf isClosed_Ici
  have hPQ : Disjoint (f ⁻¹' Set.Iic a) (f ⁻¹' Set.Ici b) := by
    rw [Set.disjoint_left]
    intro p hp hq
    exact absurd (lt_of_lt_of_le hab (show b ≤ f p from hq)) (not_lt.2 (show f p ≤ a from hp))
  have hdisj := ow0_closure_disjoint_I3_1_27_c _ _ hPc hQc hPQ
  have hxP : x ∈ closure (Subtype.val '' (f ⁻¹' Set.Iic a) : Set OrdinalW) := by
    refine mem_closure_iff.2 fun O hO hxO => ?_
    obtain ⟨v, hvO, hvS⟩ := mem_closure_iff.1 (hs ⟨O, hO, hxO⟩) (Set.Iio a) isOpen_Iio hsa
    obtain ⟨a', ha'U, rfl⟩ := hvS
    exact ⟨a'.1, ha'U, a', (show f a' ≤ a from le_of_lt hvO), rfl⟩
  have hxQ : x ∈ closure (Subtype.val '' (f ⁻¹' Set.Ici b) : Set OrdinalW) := by
    refine mem_closure_iff.2 fun O hO hxO => ?_
    obtain ⟨v, hvO, hvS⟩ := mem_closure_iff.1 (ht ⟨O, hO, hxO⟩) (Set.Ioi b) isOpen_Ioi hbt
    obtain ⟨a', ha'U, rfl⟩ := hvS
    exact ⟨a'.1, ha'U, a', (show b ≤ f a' from le_of_lt hvO), rfl⟩
  exact Set.disjoint_left.1 hdisj hxP hxQ

/-- The extension of `f` over `W` is given by the unique point of the intersection of the
neighbourhood images. -/
private lemma ow0_inter_nonempty_all_I3_1_27_c (f : ↥ordinalW0 → unitInterval) (x : OrdinalW) :
    (⋂ U : ow0Nbhd_I3_1_27_c x, ow0NbhdImage_I3_1_27_c f U.1).Nonempty := by
  have h := ow0_inter_nonempty_I3_1_27_c (ι := ow0Nbhd_I3_1_27_c x) (fun U => ow0NbhdImage_I3_1_27_c f U.1)
    (ow0Nbhd_directed_I3_1_27_c f x _ fun _ => rfl)
    (fun U => ow0NbhdImage_nonempty_I3_1_27_c f U.2.1 U.2.2)
    (fun U => isClosed_closure)
  exact h

/-- Engelking 3.1.27.c. Every continuous real-valued function with values in the unit interval
`I` on the subspace `W₀ = W ∖ {ω₁}` of the ordinal space `W` extends continuously over `W`.
The book obtains this from Theorem 3.2.1 or Corollary 3.6.4, so the proof is deferred. -/
private theorem ordinalW0_continuous_extendable_I3_1_27_c (f : ↥ordinalW0 → unitInterval) (hf : Continuous f) :
    IsContinuouslyExtendable ordinalW0 f := by
  choose F hF using ow0_inter_nonempty_all_I3_1_27_c f
  have hFmem : ∀ (x : OrdinalW) (U : ow0Nbhd_I3_1_27_c x), F x ∈ ow0NbhdImage_I3_1_27_c f U.1 :=
    fun x U => Set.mem_iInter.1 (hF x) U
  -- uniqueness: any point in all neighbourhood images equals `F x`
  have huniq : ∀ (x : OrdinalW) (s : unitInterval),
      (∀ U : ow0Nbhd_I3_1_27_c x, s ∈ ow0NbhdImage_I3_1_27_c f U.1) → s = F x := by
    intro x s hs
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact ow0_not_both_approach_I3_1_27_c f hf x s (F x) h hs (hFmem x)
    · exact ow0_not_both_approach_I3_1_27_c f hf x (F x) s h (hFmem x) hs
  -- `F` extends `f`
  have hext : ∀ a : ↥ordinalW0, F a.1 = f a := fun a =>
    (huniq a.1 (f a) fun U => subset_closure ⟨a, U.2.2, rfl⟩).symm
  -- continuity of `F`
  have hcont : Continuous F := by
    refine continuous_def.2 fun V hV => isOpen_iff_mem_nhds.2 fun x hx => ?_
    obtain ⟨U, hUsub⟩ : ∃ U : ow0Nbhd_I3_1_27_c x, ow0NbhdImage_I3_1_27_c f U.1 ⊆ V := by
      by_contra hcon
      have hK : ∀ U : ow0Nbhd_I3_1_27_c x, (ow0NbhdImage_I3_1_27_c f U.1 ∩ Vᶜ).Nonempty := fun U => by
        by_contra hc
        exact hcon ⟨U, fun s hs => by by_contra hsV; exact hc ⟨s, hs, hsV⟩⟩
      have hdir : Directed (· ⊇ ·) (fun U : ow0Nbhd_I3_1_27_c x => ow0NbhdImage_I3_1_27_c f U.1 ∩ Vᶜ) := by
        intro i j
        refine ⟨⟨i.1 ∩ j.1, (i.2.1.inter j.2.1), i.2.2, j.2.2⟩, ?_, ?_⟩
        · exact Set.inter_subset_inter_left _ (ow0NbhdImage_mono_I3_1_27_c f Set.inter_subset_left)
        · exact Set.inter_subset_inter_left _ (ow0NbhdImage_mono_I3_1_27_c f Set.inter_subset_right)
      obtain ⟨s, hs⟩ := ow0_inter_nonempty_I3_1_27_c (fun U : ow0Nbhd_I3_1_27_c x => ow0NbhdImage_I3_1_27_c f U.1 ∩ Vᶜ) hdir
        hK (fun U => by unfold ow0NbhdImage_I3_1_27_c; exact isClosed_closure.inter hV.isClosed_compl)
      have hsU : ∀ U : ow0Nbhd_I3_1_27_c x, s ∈ ow0NbhdImage_I3_1_27_c f U.1 := fun U =>
        (Set.mem_iInter.1 hs U).1
      have hsV : s ∉ V := (Set.mem_iInter.1 hs ⟨Set.univ, isOpen_univ, Set.mem_univ x⟩).2
      exact hsV (huniq x s hsU ▸ hx)
    refine Filter.mem_of_superset (U.2.1.mem_nhds U.2.2) fun y hy => ?_
    exact hUsub (hFmem y ⟨U.1, U.2.1, hy⟩)
  exact ⟨F, hcont, funext fun a => hext a⟩

end Engelking

end I3_1_27_c

section I3_1_27_d

open Set Topology Filter

namespace Engelking

-- Small order facts about `W`: `0` is the least point, and the order on `W` is that of ordinals.

private theorem ordinalWZero_le' (x : OrdinalW) : ordinalWZero ≤ x := by
  change (0 : Ordinal) ≤ x.1
  exact zero_le

private theorem ordW_le_iff (x y : OrdinalW) : x ≤ y ↔ x.1 ≤ y.1 := Iff.rfl

private theorem ordW_lt_iff (x y : OrdinalW) : x < y ↔ x.1 < y.1 := Iff.rfl

-- A monotone sequence in `W` whose values stay below `c` and approach `c` from below converges to
-- `c`. We check this on the defining base: a segment `(a, b]` containing `c` has `a < c`, so some
-- term already lies above `a`, and then all later terms lie in `(a, c] ⊆ (a, b]`.

private theorem tendsto_of_sup (y : ℕ → OrdinalW) (hmono : Monotone y) (c : OrdinalW)
    (hle : ∀ n, y n ≤ c) (hsup : ∀ z, z < c → ∃ n, z < y n) :
    Tendsto y atTop (𝓝 c) := by
  refine TopologicalSpace.tendsto_nhds_generateFrom_iff.2 ?_
  rintro s (⟨a, b, _, rfl⟩ | rfl) hc
  · obtain ⟨hac, hcb⟩ := hc
    obtain ⟨n0, hn0⟩ := hsup a hac
    filter_upwards [eventually_ge_atTop n0] with n hn
    show a < y n ∧ y n ≤ b
    exact ⟨lt_of_lt_of_le hn0 (hmono hn), (hle n).trans hcb⟩
  · have hc0 : c = ordinalWZero := hc
    refine Eventually.of_forall fun n => ?_
    show y n ∈ ({ordinalWZero} : Set OrdinalW)
    rw [Set.mem_singleton_iff]
    have hn := hle n
    rw [hc0] at hn
    exact le_antisymm hn (ordinalWZero_le' _)

-- The key step: if `f` is continuous and `ε > 0`, then `f` is `ε`-constant on a final segment.
-- Otherwise we build an increasing sequence along which consecutive values stay `ε` apart; its
-- supremum `c` is a countable ordinal, the sequence converges to `c`, and continuity at `c` forces
-- consecutive values to become arbitrarily close, which is a contradiction.

private theorem eventually_close (f : ↥ordinalW0 → unitInterval) (hf : Continuous f) (ε : ℝ)
    (hε : 0 < ε) :
    ∃ x₀ : ↥ordinalW0, ∀ x : ↥ordinalW0, x₀ ≤ x →
      |((f x : unitInterval) : ℝ) - ((f x₀ : unitInterval) : ℝ)| < ε := by
  by_contra H
  push Not at H
  choose g hg1 hg2 using H
  have base : ↥ordinalW0 := ⟨ordinalWZero, (Ordinal.omega_pos 1).ne⟩
  obtain ⟨y, hy0, hyS⟩ : ∃ y : ℕ → ↥ordinalW0, y 0 = base ∧ ∀ n, y (n + 1) = g (y n) :=
    ⟨fun n => Nat.rec (motive := fun _ => ↥ordinalW0) base (fun _ p => g p) n, rfl, fun n => rfl⟩
  have hstep : ∀ n, y n ≤ y (n + 1) := fun n => by
    rw [hyS]
    exact hg1 (y n)
  have hdist : ∀ n, ε ≤ |((f (y (n + 1)) : unitInterval) : ℝ) - ((f (y n) : unitInterval) : ℝ)| :=
    fun n => by
      rw [hyS]
      exact hg2 (y n)
  have hmono : Monotone y := monotone_nat_of_le_succ hstep
  -- The supremum of the sequence, as a countable ordinal below `ω₁`.
  have hlt : ∀ n, (y n).1.1 < Ordinal.omega 1 := fun n =>
    lt_of_le_of_ne (Set.mem_Iic.1 (y n).1.2) (show (y n).1.1 ≠ Ordinal.omega 1 from (y n).2)
  obtain ⟨c, hc⟩ : ∃ c : Ordinal, c = ⨆ n, (y n).1.1 := ⟨_, rfl⟩
  have hclt : c < Ordinal.omega 1 := by
    rw [hc]
    exact Ordinal.iSup_lt_omega_one hlt
  obtain ⟨cW, hcWval⟩ : ∃ cW : OrdinalW, cW.1 = c :=
    ⟨⟨c, Set.mem_Iic.2 hclt.le⟩, rfl⟩
  have hcW : cW ∈ ordinalW0 := by
    show cW.1 ≠ Ordinal.omega 1
    rw [hcWval]
    exact hclt.ne
  let c0 : ↥ordinalW0 := ⟨cW, hcW⟩
  have hle : ∀ n, (y n : OrdinalW) ≤ cW := fun n => by
    rw [ordW_le_iff, hcWval, hc]
    exact Ordinal.le_iSup (fun n => (y n).1.1) n
  have hsup : ∀ z : OrdinalW, z < cW → ∃ n, z < (y n : OrdinalW) := by
    intro z hz
    by_contra h
    push Not at h
    have hcz : c ≤ z.1 := by
      rw [hc]
      exact ciSup_le' fun n => (ordW_le_iff _ _).1 (h n)
    rw [ordW_lt_iff, hcWval] at hz
    exact absurd hz (not_lt.2 hcz)
  -- The sequence converges to `c0` in `W₀`, so `f ∘ y` converges to `f c0`.
  have ht : Tendsto (fun n => (y n : OrdinalW)) atTop (𝓝 cW) :=
    tendsto_of_sup _ (fun a b hab => hmono hab) cW hle hsup
  have ht0 : Tendsto y atTop (𝓝 c0) := tendsto_subtype_rng.2 ht
  have hfc : Tendsto (fun n => ((f (y n) : unitInterval) : ℝ)) atTop
      (𝓝 ((f c0 : unitInterval) : ℝ)) :=
    ((continuous_subtypeVal.comp hf).tendsto c0).comp ht0
  -- Hence consecutive values converge to each other, contradicting `ε ≤ |difference|`.
  have hd : Tendsto (fun n => ((f (y (n + 1)) : unitInterval) : ℝ) - ((f (y n) : unitInterval) : ℝ))
      atTop (𝓝 0) := by
    have h1 := hfc.comp (tendsto_add_atTop_nat 1)
    have h2 := h1.sub hfc
    rw [sub_self] at h2
    exact h2
  obtain ⟨n, hn⟩ := ((Metric.tendsto_nhds.1 hd) ε hε).exists
  simp only [Real.dist_eq, sub_zero] at hn
  exact absurd hn (not_lt.2 (hdist n))

/-- Engelking 3.1.27.d. Every continuous map from the space `W₀` (the subspace `ordinalW0` of the
ordinal space `W`) into the unit interval is eventually constant: there is a point `x₀ ∈ W₀`,
below the ordinal `ω₁`, from which on the map takes the constant value `f x₀`. -/
theorem ordinalW0_continuous_eventually_const
    (f : ↥ordinalW0 → unitInterval) (hf : Continuous f) :
    ∃ x₀ : ↥ordinalW0, (x₀.1.1 < Ordinal.omega 1) ∧ ∀ x : ↥ordinalW0, x₀ ≤ x → f x = f x₀ := by
  -- For each `n` there is a starting point beyond which values are within `1/(n+1)` of each other.
  have hN : ∀ n : ℕ, ∃ x₀ : ↥ordinalW0, ∀ x : ↥ordinalW0, x₀ ≤ x →
      |((f x : unitInterval) : ℝ) - ((f x₀ : unitInterval) : ℝ)| < 1 / ((n : ℝ) + 1) :=
    fun n => eventually_close f hf _ (by positivity)
  choose xs hxs using hN
  -- Take the supremum of these starting points: it is still a countable ordinal.
  obtain ⟨c, hc⟩ : ∃ c : Ordinal, c = ⨆ n, (xs n).1.1 := ⟨_, rfl⟩
  have hclt : c < Ordinal.omega 1 := by
    rw [hc]
    exact Ordinal.iSup_lt_omega_one fun n =>
      lt_of_le_of_ne (Set.mem_Iic.1 (xs n).1.2)
        (show (xs n).1.1 ≠ Ordinal.omega 1 from (xs n).2)
  obtain ⟨x₀, hx₀⟩ : ∃ x₀ : ↥ordinalW0, x₀.1.1 = c :=
    ⟨⟨⟨c, Set.mem_Iic.2 hclt.le⟩, hclt.ne⟩, rfl⟩
  have hle : ∀ n, xs n ≤ x₀ := fun n => by
    show (xs n).1 ≤ x₀.1
    rw [ordW_le_iff, hx₀, hc]
    exact Ordinal.le_iSup (fun n => (xs n).1.1) n
  refine ⟨x₀, by rw [hx₀]; exact hclt, fun x hx => ?_⟩
  by_contra hne
  have hpos : 0 < |((f x : unitInterval) : ℝ) - ((f x₀ : unitInterval) : ℝ)| := by
    apply abs_pos.2
    intro h
    exact hne (Subtype.ext (sub_eq_zero.1 h))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hpos)
  have h1 := hxs n x ((hle n).trans hx)
  have h2 := hxs n x₀ (hle n)
  have h3 := abs_sub_le ((f x : unitInterval) : ℝ) ((f (xs n) : unitInterval) : ℝ)
    ((f x₀ : unitInterval) : ℝ)
  rw [abs_sub_comm ((f (xs n) : unitInterval) : ℝ)] at h3
  linarith

end Engelking

end I3_1_27_d

section I3_1_27_f

open Set Topology
namespace Engelking

-- LOCAL DEF
/-- Engelking 3.1.27.f (local): the point `ω₁` of the ordinal space `W`, the largest point of `W`. -/
noncomputable def ordinalWOmega1 : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- Engelking 3.1.27.f (cited, Problems 3.12.3(c) and 2.7.5(c), not proved here). The ordinal space
`W` is hereditarily normal: every subspace of `W` is normal. -/
def Cited.ordinalW_isHereditarilyNormal : Prop :=
  IsHereditarilyNormal OrdinalW

-- Helpers. Every open set of `W` containing a point `x ≠ 0` contains a segment `(y, x]`.

private theorem ordinalW_gen_open_I3_1_27_f {U : Set OrdinalW}
    (hU : TopologicalSpace.GenerateOpen ordinalWBase U) :
    ∀ x ∈ U, x ≠ ordinalWZero → ∃ y, y < x ∧ {z | y < z ∧ z ≤ x} ⊆ U := by
  induction hU with
  | basic s hs =>
    intro x hx hx0
    rcases hs with ⟨y, x', _, rfl⟩ | hs0
    · obtain ⟨h1, h2⟩ := hx
      exact ⟨y, h1, fun z hz => ⟨hz.1, hz.2.trans h2⟩⟩
    · rw [Set.mem_singleton_iff] at hs0
      subst hs0
      exact absurd (Set.mem_singleton_iff.1 hx) hx0
  | univ =>
    intro x _ hx0
    exact ⟨ordinalWZero, lt_of_le_of_ne (show (0 : Ordinal) ≤ x.1 from zero_le) (Ne.symm hx0),
      fun _ _ => trivial⟩
  | inter s t _ _ ihs iht =>
    intro x hx hx0
    obtain ⟨ys, hys, hsub⟩ := ihs x hx.1 hx0
    obtain ⟨yt, hyt, htsub⟩ := iht x hx.2 hx0
    refine ⟨max ys yt, max_lt hys hyt, fun z hz => ⟨?_, ?_⟩⟩
    · exact hsub ⟨lt_of_le_of_lt (le_max_left ys yt) hz.1, hz.2⟩
    · exact htsub ⟨lt_of_le_of_lt (le_max_right ys yt) hz.1, hz.2⟩
  | sUnion S _ ih =>
    intro x hx hx0
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨y, hy, hsub⟩ := ih s hs x hxs hx0
    exact ⟨y, hy, fun z hz => ⟨s, hs, hsub hz⟩⟩

private theorem ordinalW_exists_Ioc_I3_1_27_f {U : Set OrdinalW} (hU : IsOpen U) {x : OrdinalW}
    (hx : x ∈ U) (hx0 : x ≠ ordinalWZero) :
    ∃ y, y < x ∧ {z | y < z ∧ z ≤ x} ⊆ U :=
  ordinalW_gen_open_I3_1_27_f hU x hx hx0

private theorem ordinalW_omega1_ne_zero : ordinalWOmega1 ≠ ordinalWZero := by
  intro h
  have h' := congrArg Subtype.val h
  exact (Ordinal.omega_pos 1).ne' h'

/-- The successor of a point strictly below `ω₁` is still strictly below `ω₁`, since `ω₁` is a
limit ordinal. -/
private theorem ordinalW_succ_lt {y : OrdinalW} (hy : y < ordinalWOmega1) :
    Order.succ y.1 < Ordinal.omega 1 :=
  (Cardinal.isSuccLimit_omega 1).succ_lt (show y.1 < Ordinal.omega 1 from hy)

/-- Every point strictly below `ω₁` has only countably many predecessors. -/
private theorem ordinalW_countable_Iio {x : OrdinalW} (hx : x ≠ ordinalWOmega1) :
    (Iio x).Countable := by
  have hxlt : x.1 < Ordinal.omega 1 :=
    lt_of_le_of_ne (Set.mem_Iic.1 x.2) (fun h => hx (Subtype.ext h))
  have hxlt' : x.1 < (Cardinal.ord (Cardinal.aleph 1)) := by
    rw [Cardinal.ord_aleph]; exact hxlt
  have hc : Ordinal.card x.1 ≤ Cardinal.aleph0 := Cardinal.lt_aleph_one_iff.1 (Cardinal.lt_ord.1 hxlt')
  have hmk : Cardinal.mk (Set.Iio x.1) ≤ Cardinal.aleph0 := by
    rw [Ordinal.cardinalMk_Iio]
    exact (Cardinal.lift_le.2 hc).trans_eq Cardinal.lift_aleph0
  have hcount : (Set.Iio x.1).Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hmk)
  exact (hcount.preimage Subtype.val_injective).mono fun z hz => show z.1 < x.1 from hz

/-- Countable bound: a countable set of ordinals below `ω₁` is bounded by an ordinal below `ω₁`. -/
private theorem ordinal_bound_omega1 (T : Set Ordinal.{0}) (hT : T.Countable)
    (hlt : ∀ a ∈ T, a < Ordinal.omega 1) :
    ∃ γ : Ordinal.{0}, γ < Ordinal.omega 1 ∧ ∀ a ∈ T, a ≤ γ := by
  have hT' : (insert (0 : Ordinal.{0}) T).Countable := hT.insert 0
  obtain ⟨f, hf⟩ := hT'.exists_eq_range (Set.insert_nonempty _ _)
  have hfl : ∀ n, f n < Ordinal.omega 1 := by
    intro n
    have hmem : f n ∈ range f := ⟨n, rfl⟩
    rw [← hf] at hmem
    rcases hmem with h | h
    · rw [h]; exact Ordinal.omega_pos 1
    · exact hlt _ h
  have hcof : Cardinal.mk ℕ < (Ordinal.omega 1).cof := by
    rw [← Cardinal.ord_aleph 1, Cardinal.isRegular_aleph_one.cof_ord, Cardinal.mk_nat]
    exact Cardinal.aleph0_lt_aleph_one
  refine ⟨⨆ n, f n, Ordinal.iSup_lt_of_lt_cof hcof hfl, fun a ha => ?_⟩
  have ha' : a ∈ range f := hf ▸ Set.mem_insert_of_mem _ ha
  obtain ⟨n, rfl⟩ := ha'
  have : Countable (range f) := (Set.countable_range f).to_subtype
  exact le_ciSup (Ordinal.bddAbove_of_small (s := range f)) n

private theorem ordinalW_isBaseAt_countable {x : OrdinalW} (hx : x ≠ ordinalWOmega1) :
    ∃ B : Set (Set OrdinalW), IsBaseAt x B ∧ B.Countable := by
  by_cases h0 : x = ordinalWZero
  · refine ⟨{{ordinalWZero}}, ⟨?_, ?_⟩, Set.countable_singleton _⟩
    · intro U hU
      rw [Set.mem_singleton_iff.1 hU]
      exact ⟨isOpen_ordinalWZero, Set.mem_singleton_iff.2 h0⟩
    · intro V hV
      refine ⟨{ordinalWZero}, Set.mem_singleton _, Set.mem_singleton_iff.2 h0, ?_⟩
      exact Set.singleton_subset_iff.2 (by rw [← h0]; exact hV.2)
  · refine ⟨(fun y => {z | y < z ∧ z ≤ x}) '' Iio x, ⟨?_, ?_⟩, (ordinalW_countable_Iio hx).image _⟩
    · rintro U ⟨y, hy, rfl⟩
      exact ⟨TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨y, x, hy, rfl⟩), ⟨hy, le_rfl⟩⟩
    · intro V hV
      obtain ⟨y, hy, hsub⟩ := ordinalW_exists_Ioc_I3_1_27_f hV.1 hV.2 h0
      exact ⟨_, ⟨y, hy, rfl⟩, ⟨hy, le_rfl⟩, hsub⟩

private theorem ordinalW_nhds_countable {x : OrdinalW} (hx : x ≠ ordinalWOmega1) :
    (𝓝 x).IsCountablyGenerated := by
  obtain ⟨B, hB, hBc⟩ := ordinalW_isBaseAt_countable hx
  exact Filter.HasCountableBasis.isCountablyGenerated ⟨(isBaseAt_iff.1 hB).2, hBc⟩

/-- Engelking 3.1.27.f. The subspace `W₀ = W ∖ {ω₁}` of the ordinal space is first-countable. -/
theorem ordinalW0_firstCountable : FirstCountable ↥ordinalW0 := by
  refine firstCountable_iff.2 ⟨fun x => ?_⟩
  have hx : (x : OrdinalW) ≠ ordinalWOmega1 := fun h => x.2 (congrArg Subtype.val h)
  rw [nhds_subtype]
  have := ordinalW_nhds_countable hx
  infer_instance

/-- Engelking 3.1.27.f. The ordinal space `W` has no countable base at the point `ω₁`. -/
theorem ordinalW_no_countable_isBaseAt_omega1 :
    ¬ ∃ B : Set (Set OrdinalW), IsBaseAt ordinalWOmega1 B ∧ B.Countable := by
  rintro ⟨B, hB, hBc⟩
  -- every member of `B` contains a point `w ≠ ω₁`
  have hnb : ∀ U : Set OrdinalW, ∃ w : OrdinalW, U ∈ B → w ∈ U ∧ w ≠ ordinalWOmega1 := by
    intro U
    by_cases hU : U ∈ B
    · obtain ⟨hUo, hωU⟩ := hB.1 U hU
      obtain ⟨y, hy, hsub⟩ := ordinalW_exists_Ioc_I3_1_27_f hUo hωU ordinalW_omega1_ne_zero
      let z : OrdinalW := ⟨Order.succ y.1, Set.mem_Iic.2 (ordinalW_succ_lt hy).le⟩
      have hyz : y < z := Order.lt_succ y.1
      have hzω : z ≤ ordinalWOmega1 := (ordinalW_succ_lt hy).le
      have hzne : z ≠ ordinalWOmega1 := fun h => (ordinalW_succ_lt hy).ne (congrArg Subtype.val h)
      exact ⟨z, fun _ => ⟨hsub ⟨hyz, hzω⟩, hzne⟩⟩
    · exact ⟨ordinalWOmega1, fun h => absurd h hU⟩
  choose w hw using hnb
  have hTc : ((fun U => (w U).1) '' B).Countable := hBc.image _
  have hTlt : ∀ a ∈ (fun U => (w U).1) '' B, a < Ordinal.omega 1 := by
    rintro _ ⟨U, hU, rfl⟩
    exact lt_of_le_of_ne (Set.mem_Iic.1 (w U).2) (fun h => (hw U hU).2 (Subtype.ext h))
  obtain ⟨γ, hγ, hle⟩ := ordinal_bound_omega1 _ hTc hTlt
  let γW : OrdinalW := ⟨γ, Set.mem_Iic.2 hγ.le⟩
  have hγω : γW < ordinalWOmega1 := hγ
  have hVn : IsNbhd ordinalWOmega1 {z | γW < z ∧ z ≤ ordinalWOmega1} :=
    ⟨TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨γW, ordinalWOmega1, hγω, rfl⟩),
      ⟨hγω, le_rfl⟩⟩
  obtain ⟨U, hU, _, hUV⟩ := hB.2 _ hVn
  have h1 : w U ∈ {z | γW < z ∧ z ≤ ordinalWOmega1} := hUV (hw U hU).1
  have h2 : (w U).1 ≤ γ := hle _ ⟨U, hU, rfl⟩
  have h3 : γ < (w U).1 := h1.1
  exact absurd h2 (not_le.2 h3)

/-- Engelking 3.1.27.f. The ordinal space `W` is not a sequential space. -/
theorem ordinalW_not_isSequentialSpace : ¬ IsSequentialSpace OrdinalW := by
  intro h
  -- `W₀` is sequentially closed: no sequence in `W₀` converges to `ω₁`
  have hseq : ∀ s : ℕ → OrdinalW, (∀ n, s n ∈ ordinalW0) → ∀ x ∈ seqLim s, x ∈ ordinalW0 := by
    intro s hs x hx
    by_contra hxW
    have hxω : x.1 = Ordinal.omega 1 := by
      by_contra hne
      exact hxW hne
    have hxeq : x = ordinalWOmega1 := Subtype.ext hxω
    have hT : ∀ n, (s n).1 < Ordinal.omega 1 := fun n =>
      lt_of_le_of_ne (Set.mem_Iic.1 (s n).2) (hs n)
    obtain ⟨γ, hγ, hle⟩ := ordinal_bound_omega1 (range fun n => (s n).1) (Set.countable_range _)
      (by rintro _ ⟨n, rfl⟩; exact hT n)
    let γW : OrdinalW := ⟨γ, Set.mem_Iic.2 hγ.le⟩
    have hγω : γW < ordinalWOmega1 := hγ
    have hVn : IsNbhd ordinalWOmega1 {z | γW < z ∧ z ≤ ordinalWOmega1} :=
      ⟨TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨γW, ordinalWOmega1, hγω, rfl⟩),
        ⟨hγω, le_rfl⟩⟩
    have hV : {z : OrdinalW | γW < z ∧ z ≤ ordinalWOmega1} ∈ 𝓝 x := by
      rw [hxeq]
      exact hVn.1.mem_nhds hVn.2
    have hev := (mem_seqLim_iff.1 hx).eventually_mem hV
    obtain ⟨n, hn⟩ := hev.exists
    have h1 : γW < s n := hn.1
    have h2 : (s n).1 ≤ γ := hle _ ⟨n, rfl⟩
    exact absurd h2 (not_le.2 h1)
  -- `W₀` is not closed: `ω₁` lies in its closure
  have hnc : ¬ IsClosed ordinalW0 := by
    intro hc
    have hmem : ordinalWOmega1 ∈ closure ordinalW0 := by
      rw [mem_closure_iff]
      intro o ho hωo
      obtain ⟨y, hy, hsub⟩ := ordinalW_exists_Ioc_I3_1_27_f ho hωo ordinalW_omega1_ne_zero
      let z : OrdinalW := ⟨Order.succ y.1, Set.mem_Iic.2 (ordinalW_succ_lt hy).le⟩
      have hyz : y < z := Order.lt_succ y.1
      have hzω : z ≤ ordinalWOmega1 := (ordinalW_succ_lt hy).le
      exact ⟨z, hsub ⟨hyz, hzω⟩, (ordinalW_succ_lt hy).ne⟩
    have h2 : ordinalWOmega1 ∈ ordinalW0 := (hc.closure_subset_iff.2 subset_rfl) hmem
    exact h2 rfl
  exact hnc ((h ordinalW0).2 hseq)

end Engelking

end I3_1_27_f

section I3_1_4

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.4. In a Hausdorff space, a finite union of closed sets is compact (as a subspace)
exactly when each of the closed sets is compact. -/
theorem isCompact_iUnion_fin_iff {X : Type u} [TopologicalSpace X] [T2Space X] {k : ℕ}
    (F : Fin k → Set X) (hF : ∀ i, IsClosed (F i)) :
    IsCompact (⋃ i, F i) ↔ ∀ i, IsCompact (F i) := by
  constructor
  · -- each piece is a closed subset of the compact union, hence compact
    intro hU i
    exact hU.of_isClosed_subset (hF i) (subset_iUnion F i)
  · -- a finite union of compact sets is compact
    intro h
    exact isCompact_iUnion h

end Engelking

end I3_1_4

section I3_1_5

open Set Topology
namespace Engelking

universe u v

/-- Auxiliary form of 3.1.5 for a compact set `K`: the open sets `(F s)ᶜ` cover the compact set
`K \ U`, so 3.1.3 yields finitely many members whose intersection, together with `K`, lies in `U`. -/
private theorem finite_reduction_of_isCompact_inter {X : Type u} [TopologicalSpace X] {S : Type v}
    {U : Set X} (hU : IsOpen U) (F : S → Set X) (hF : ∀ s, IsClosed (F s))
    {K : Set X} (hK : IsCompact K) (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Set S, T.Finite ∧ (K ∩ ⋂ s ∈ T, F s) ⊆ U := by
  -- The part of `K` outside `U` is compact, being a closed subset of `K`.
  have hA : IsCompact (K ∩ Uᶜ) := hK.inter_right hU.isClosed_compl
  -- Each point of it lies outside some `F s`, since the full intersection lies inside `U`.
  have hcov : K ∩ Uᶜ ⊆ ⋃ s, (F s)ᶜ := by
    intro x hx
    rw [mem_iUnion]
    by_contra h
    simp only [not_exists, mem_compl_iff, not_not] at h
    exact hx.2 (hsub (mem_iInter.2 h))
  obtain ⟨T, hT, hTcov⟩ := isCompact_exists_finite_subcover hA (fun s => (F s)ᶜ)
    (fun s => (hF s).isOpen_compl) hcov
  refine ⟨T, hT, ?_⟩
  rintro x ⟨hxK, hxT⟩
  by_contra hxU
  have hxA : x ∈ K ∩ Uᶜ := ⟨hxK, hxU⟩
  obtain ⟨s, hsT, hxs⟩ := mem_iUnion₂.1 (hTcov hxA)
  exact hxs (mem_iInter₂.1 hxT s hsT)

/-- Engelking 3.1.5. Finite reduction of intersections inside an open set: if a family of closed
sets contains a compact member and its intersection lies in an open set `U`, then finitely many
members of the family already have intersection inside `U`. -/
theorem exists_finset_iInter_subset_of_isCompact_member
    {X : Type u} [TopologicalSpace X] {S : Type v}
    {U : Set X} (hU : IsOpen U) (F : S → Set X) (hF : ∀ s, IsClosed (F s))
    (hcpt : ∃ s₀, IsCompact (F s₀)) (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Finset S, (⋂ s ∈ T, F s) ⊆ U := by
  classical
  obtain ⟨s₀, hs₀⟩ := hcpt
  obtain ⟨T, hT, hTsub⟩ := finite_reduction_of_isCompact_inter hU F hF hs₀ hsub
  refine ⟨insert s₀ hT.toFinset, ?_⟩
  have heq : (⋂ s ∈ hT.toFinset, F s) = ⋂ s ∈ T, F s := by
    ext x
    simp
  -- `F s₀` is the compact member; adding it to the finite family keeps the intersection in `U`.
  rw [Finset.set_biInter_insert, heq]
  exact hTsub

/-- Engelking 3.1.5 (the case "in particular, if `X` is compact"). If the ambient space is
compact, the finite reduction holds for any family of closed sets whose intersection lies in an
open set `U`. -/
theorem exists_finset_iInter_subset_of_compactSpace
    {X : Type u} [TopologicalSpace X] {S : Type v}
    {U : Set X} (hU : IsOpen U) (hX : Engelking.IsCompactSpace X)
    (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Finset S, (⋂ s ∈ T, F s) ⊆ U := by
  classical
  have huniv : IsCompact (univ : Set X) := @isCompact_univ X _ hX.2
  obtain ⟨T, hT, hTsub⟩ := finite_reduction_of_isCompact_inter hU F hF huniv hsub
  have heq : (⋂ s ∈ hT.toFinset, F s) = ⋂ s ∈ T, F s := by
    ext x
    simp
  refine ⟨hT.toFinset, ?_⟩
  rw [heq]
  intro x hx
  exact hTsub ⟨mem_univ x, hx⟩

end Engelking

end I3_1_5

section I3_1_7

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: a finite pointwise infimum of continuous maps into the unit interval is continuous. -/
private lemma continuous_finset_inf_unitInterval {X : Type*} [TopologicalSpace X] {ι : Type*}
    (t : Finset ι) (F : ι → X → unitInterval) (hF : ∀ i, Continuous (F i)) :
    Continuous (t.inf F) := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    simp only [Finset.inf_empty, Pi.top_def]
    exact continuous_const
  | insert a s ha ih =>
    rw [Finset.inf_insert]
    exact (hF a).inf' ih

/-- Engelking 3.1.7. In a Tychonoff space, a compact set and a disjoint closed set can be separated
by a continuous function to the unit interval, taking the value `0` on the compact set and `1` on
the closed set. -/
theorem exists_continuous_zero_one_of_isCompact_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : Engelking.IsTychonoff X) {A B : Set X} (hA : IsCompact A) (hB : IsClosed B)
    (hAB : Disjoint A B) :
    ∃ f : X → unitInterval, Continuous f ∧ (∀ x ∈ A, f x = 0) ∧ (∀ x ∈ B, f x = 1) := by
  classical
  -- For each point of `A`, a function vanishing there and equal to `1` on `B`.
  have hpt : ∀ x ∈ A, ∃ f : X → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ B, f y = 1 :=
    fun x hx => hX.2 x B hB (Set.disjoint_left.1 hAB hx)
  choose! F hFc hF0 hF1 using hpt
  -- The sets `{F x < 1/2}`, `x ∈ A`, are open and cover `A`; extract a finite subcover.
  let U : A → Set X := fun x => {y | (F x y : ℝ) < 1 / 2}
  have hUo : ∀ x, IsOpen (U x) := fun x =>
    isOpen_lt (continuous_subtypeVal.comp (hFc x x.2)) continuous_const
  have hcov : A ⊆ ⋃ x : A, U x := by
    intro y hy
    simp only [mem_iUnion]
    refine ⟨⟨y, hy⟩, ?_⟩
    show ((F y y : unitInterval) : ℝ) < 1 / 2
    rw [hF0 y hy]
    norm_num
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover U hUo hcov
  -- The finite pointwise minimum `g` of the functions `F x`, `x ∈ t`.
  let g : X → unitInterval := t.inf (fun i : A => F (i : X))
  have hgc : Continuous g := continuous_finset_inf_unitInterval t _ (fun i => hFc i i.2)
  have hgle : ∀ (i : A), i ∈ t → ∀ y, g y ≤ F (i : X) y := fun i hi y =>
    (Finset.inf_le (f := fun i : A => F (i : X)) hi) y
  -- `g < 1/2` on `A`.
  have hlt : ∀ y ∈ A, (g y : ℝ) < 1 / 2 := by
    intro y hy
    have hy' := ht hy
    simp only [mem_iUnion, exists_prop] at hy'
    obtain ⟨i, hi, hyi⟩ := hy'
    have h1 : g y ≤ F (i : X) y := hgle i hi y
    have h2 : (g y : ℝ) ≤ (F (i : X) y : ℝ) := Subtype.coe_le_coe.2 h1
    have h3 : (F (i : X) y : ℝ) < 1 / 2 := hyi
    linarith
  -- `g = 1` on `B`.
  have hge : ∀ y ∈ B, (1 : ℝ) ≤ g y := by
    intro y hy
    have hinf : g y = t.inf (fun i : A => F (i : X) y) := by
      simp only [g, Finset.inf_apply]
    have : (1 : unitInterval) ≤ g y := by
      rw [hinf]
      apply Finset.le_inf
      intro i _
      rw [hF1 (i : X) i.2 y hy]
    exact Subtype.coe_le_coe.2 this
  -- Rescale: `f = 2 * max (g - 1/2) 0`, written as `max 0 (2 g - 1)`.
  have hmem : ∀ y, max 0 (2 * (g y : ℝ) - 1) ∈ unitInterval := fun y =>
    ⟨le_max_left _ _, max_le zero_le_one (by linarith [(g y).2.2])⟩
  refine ⟨fun y => ⟨max 0 (2 * (g y : ℝ) - 1), hmem y⟩, ?_, ?_, ?_⟩
  · apply Continuous.subtype_mk
    exact continuous_const.max
      ((continuous_const.mul (continuous_subtypeVal.comp hgc)).sub continuous_const)
  · intro x hx
    apply Subtype.ext
    have := hlt x hx
    show max 0 (2 * (g x : ℝ) - 1) = 0
    exact max_eq_left (by linarith)
  · intro y hy
    apply Subtype.ext
    have heq : (g y : ℝ) = 1 := le_antisymm (g y).2.2 (hge y hy)
    show max 0 (2 * (g y : ℝ) - 1) = 1
    rw [heq]
    norm_num

end Engelking

end I3_1_7

section I3_1_9

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.9. Every compact space (Hausdorff and quasi-compact) is a normal space. -/
theorem isNormalSpace_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : Engelking.IsCompactSpace X) : Engelking.IsNormalSpace X := by
  -- Unpack the compact space into its Hausdorff and quasi-compact parts.
  obtain ⟨hT, hC⟩ := isCompactSpace_iff.1 hX
  have := hT
  have := hC
  -- T1 comes from Hausdorff. For disjoint closed sets, both are compact (closed in a compact
  -- space), so the separation for disjoint compact sets in a Hausdorff space applies.
  refine ⟨inferInstance, fun A B hA hB hd => ?_⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    isCompact_isCompact_separated_of_t2Space hA.isCompact hB.isCompact hd
  exact ⟨U, V, hU, hV, hAU, hBV, hUV⟩

end Engelking

end I3_1_9

section I3_1_D_base_cover_criterion

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.base-cover-criterion. Every open cover of a space has a refinement made of
members of any fixed base: keep the base members that lie inside some member of the cover. -/
theorem exists_base_refinement_of_isOpenCover {X : Type u} [TopologicalSpace X]
    {B : Set (Set X)} (hB : IsBase B) {S : Type*} {A : S → Set X} (hA : IsOpenCover A) :
    ∃ 𝓑 : Set (Set X), 𝓑 ⊆ B ∧ IsCoverSet 𝓑 ∧ ∀ V ∈ 𝓑, ∃ s, V ⊆ A s := by
  obtain ⟨hcov, hopen⟩ := hA
  refine ⟨{V | V ∈ B ∧ ∃ s, V ⊆ A s}, fun V hV => hV.1, ?_, fun V hV => hV.2⟩
  show ⋃₀ {V | V ∈ B ∧ ∃ s, V ⊆ A s} = univ
  refine eq_univ_of_forall fun x => ?_
  have hx : x ∈ ⋃ s, A s := by
    rw [hcov]
    exact mem_univ x
  obtain ⟨s, hs⟩ := mem_iUnion.1 hx
  obtain ⟨U, hUB, hxU, hUs⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x (A s) ⟨hopen s, hs⟩
  exact mem_sUnion.2 ⟨U, ⟨hUB, s, hUs⟩, hxU⟩

/-- Engelking 3.1.D.base-cover-criterion (cited, Problem 3.12.2). For a Hausdorff space `X` and a
base `B` of `X`, `X` is compact if and only if every open cover of `X` by members of `B` has a
finite subcover. The book does not prove this here; the proof is deferred to a later problem. -/
def Cited.base_cover_criterion : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [T2Space X] (B : Set (Set X)), IsBase B →
    (IsCompactSpace X ↔
      ∀ 𝒰 : Set (Set X), 𝒰 ⊆ B → IsOpenCoverSet 𝒰 →
        ∃ 𝒱 : Set (Set X), 𝒱 ⊆ 𝒰 ∧ 𝒱.Finite ∧ IsCoverSet 𝒱)

end Engelking

end I3_1_D_base_cover_criterion

section I3_1_D_finite_refinement

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.D.finite-refinement. For a Hausdorff space `X`, `X` is compact if and only if
every open cover of `X` has a finite open refinement. The cover is indexed by a type `S` in
universe `u`, and the finite refinement is indexed by `Fin n`. -/
theorem isCompactSpace_iff_forall_exists_finite_open_refinement
    (X : Type u) [TopologicalSpace X] [T2Space X] :
    IsCompactSpace X ↔ ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (n : ℕ) (B : Fin n → Set X), IsOpenCover B ∧ IsRefinement B A := by
  constructor
  · -- Compact: take a finite subcover and index it by `Fin` via the card of the finset.
    intro hX S A hA
    obtain ⟨T, hT⟩ := (Engelking.compactSpace_iff_finite_subcover.1
      (Engelking.isCompactSpace_iff.1 hX).2) A (fun s => hA.2 s) hA.1
    refine ⟨T.card, fun i => A (T.equivFin.symm i).1, ⟨?_, fun i => hA.2 _⟩,
      fun i => ⟨(T.equivFin.symm i).1, subset_rfl⟩⟩
    apply eq_univ_of_univ_subset
    intro x _
    have hx : x ∈ ⋃ s ∈ T, A s := by
      rw [hT]
      exact mem_univ x
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
    refine mem_iUnion.2 ⟨T.equivFin ⟨s, hs⟩, ?_⟩
    simpa using hxs
  · -- Finitely refinable: from a finite refinement, extract a finite subcover of the original cover.
    intro h
    refine Engelking.isCompactSpace_iff.2 ⟨inferInstance, Engelking.compactSpace_iff_finite_subcover.2 ?_⟩
    intro S U hU hcov
    classical
    obtain ⟨n, B, hBc, href⟩ := h S U ⟨hcov, hU⟩
    have href' : ∀ i, ∃ s, B i ⊆ U s := href
    choose σ hσ using href'
    refine ⟨Finset.univ.image σ, ?_⟩
    apply eq_univ_of_univ_subset
    intro x _
    have hx : x ∈ ⋃ i, B i := by
      rw [hBc.1]
      exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion₂.2 ⟨σ i, Finset.mem_image_of_mem σ (Finset.mem_univ i), hσ i hi⟩

end Engelking

end I3_1_D_finite_refinement

section I3_1_D_nw_bounds

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.nw-bounds. The network weight of a topological space is at most its weight. -/
theorem networkWeight_le_weight_bound {X : Type u} [TopologicalSpace X] :
    networkWeight X ≤ weight X :=
  -- A base is a network, so the glossary bridge lemma applies directly.
  networkWeight_le_weight

/-- Engelking 3.1.D.nw-bounds. The network weight of a topological space is at most its cardinality. -/
theorem networkWeight_le_card_bound {X : Type u} [TopologicalSpace X] :
    networkWeight X ≤ Cardinal.mk X := by
  -- The singletons form a network: for `x ∈ U` open, the set `{x}` lies between `x` and `U`.
  have hnet : IsNetwork (Set.range (fun x : X => ({x} : Set X))) :=
    fun x U hU => ⟨{x}, ⟨x, rfl⟩, rfl, Set.singleton_subset_iff.2 hU.2⟩
  exact (networkWeight_le_mk hnet).trans Cardinal.mk_range_le

end Engelking

end I3_1_D_nw_bounds

section I3_1_D_quasi_compact_cardinality

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.D.quasi-compact-cardinality (cited from Exercise 3.1.F(a), not proved here). For
every infinite quasi-compact `T₁`-space `X`, the cardinality of `X` is at most `exp ψ(X)`, where
`exp κ = 2 ^ κ` and `ψ(X)` is the pseudocharacter of `X` (`pseudocharacter`, from 3.1.F(a)-def). -/
def Cited.card_le_exp_pseudocharacter : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], Infinite X → CompactSpace X → T1Space X →
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ pseudocharacter X

end Engelking

end I3_1_D_quasi_compact_cardinality

section I3_1_D_quasi_compact_transfer

open Set Topology
namespace Engelking

universe u v

/-- A topology on `Option X`: sets not containing `none` are open, and a set containing `none` is open
when its trace on `X` belongs to the filter `F`. -/
private abbrev testTopology_I3_1_D_quasi_compact_transfer {X : Type u} (F : Filter X) : TopologicalSpace (Option X) where
  IsOpen U := none ∈ U → Option.some ⁻¹' U ∈ F
  isOpen_univ := fun _ => by
    simp only [Set.preimage_univ]
    exact Filter.univ_mem
  isOpen_inter U V hU hV h := Filter.inter_mem (hU h.1) (hV h.2)
  isOpen_sUnion S hS h := by
    obtain ⟨U, hU, hn⟩ := Set.mem_sUnion.1 h
    exact Filter.mem_of_superset (hS U hU hn) (fun x hx => ⟨U, hU, hx⟩)

private theorem testTopology_isOpen_iff_I3_1_D_quasi_compact_transfer {X : Type u} {F : Filter X} {U : Set (Option X)} :
    IsOpen[testTopology_I3_1_D_quasi_compact_transfer F] U ↔ (none ∈ U → Option.some ⁻¹' U ∈ F) :=
  Iff.rfl

private theorem testSpace_t1_I3_1_D_quasi_compact_transfer {X : Type u} (F : Filter X) (hF : ∀ x : X, ({x}ᶜ : Set X) ∈ F) :
    @T1Space (Option X) (testTopology_I3_1_D_quasi_compact_transfer F) := by
  let _inst : TopologicalSpace (Option X) := testTopology_I3_1_D_quasi_compact_transfer F
  refine ⟨fun y => ?_⟩
  refine isOpen_compl_iff.1 ?_
  refine (testTopology_isOpen_iff_I3_1_D_quasi_compact_transfer (F := F)).2 (fun h => ?_)
  rcases y with _ | x
  · exact (h (Set.mem_singleton _)).elim
  · have hpre : Option.some ⁻¹' ({some x}ᶜ : Set (Option X)) = ({x}ᶜ : Set X) := by
      ext z
      simp
    rw [hpre]
    exact hF x

private theorem testSpace_normal_I3_1_D_quasi_compact_transfer {X : Type u} (F : Filter X) (hF : ∀ x : X, ({x}ᶜ : Set X) ∈ F) :
    @IsNormalSpace (Option X) (testTopology_I3_1_D_quasi_compact_transfer F) := by
  let _inst : TopologicalSpace (Option X) := testTopology_I3_1_D_quasi_compact_transfer F
  unfold IsNormalSpace
  refine ⟨testSpace_t1_I3_1_D_quasi_compact_transfer F hF, fun A B hA hB hAB => ?_⟩
  have hdisj : ∀ z, z ∈ A → z ∈ B → False := fun z h1 h2 => by
    have h3 : z ∈ A ∩ B := ⟨h1, h2⟩
    rw [hAB] at h3
    simp at h3
  by_cases hnB : (none : Option X) ∈ B
  · have hnA : (none : Option X) ∉ A := fun hnA => hdisj none hnA hnB
    have hAo : IsOpen A :=
      (testTopology_isOpen_iff_I3_1_D_quasi_compact_transfer (F := F)).2 (fun h => absurd h hnA)
    refine ⟨A, Aᶜ, hAo, hA.isOpen_compl, subset_rfl, fun b hb ha => hdisj b ha hb, ?_⟩
    exact Set.inter_compl_self A
  · have hBo : IsOpen B :=
      (testTopology_isOpen_iff_I3_1_D_quasi_compact_transfer (F := F)).2 (fun h => absurd h hnB)
    refine ⟨Bᶜ, B, hB.isOpen_compl, hBo, fun a ha hb => hdisj a ha hb, subset_rfl, ?_⟩
    exact Set.compl_inter_self B

/-- If the projection `X × Y → Y` is closed for every normal `Y`, then `X` is quasi-compact. -/
private theorem compactSpace_of_proj_closed_normal {X : Type u} [TopologicalSpace X]
    (h : ∀ (Y : Type u) [TopologicalSpace Y], Engelking.IsNormalSpace Y →
      IsClosedMap (Prod.snd : X × Y → Y)) :
    CompactSpace X := by
  rw [← isCompact_univ_iff, isCompact_iff_ultrafilter_le_nhds]
  intro f _
  by_contra hcon
  have hnc : ∀ x : X, ¬ (f : Filter X) ≤ 𝓝 x := fun x hx => hcon ⟨x, Set.mem_univ x, hx⟩
  have hT1 : ∀ x : X, ({x}ᶜ : Set X) ∈ (f : Filter X) := by
    intro x
    have hx := hnc x
    rw [Filter.le_def] at hx
    obtain ⟨s, hs⟩ := not_forall.1 hx
    obtain ⟨hs1, hsf⟩ := not_imp.1 hs
    obtain ⟨t, hts, _, hxt⟩ := mem_nhds_iff.1 hs1
    have htf : t ∉ (f : Filter X) := fun ht => hsf (Filter.mem_of_superset ht hts)
    have htc : tᶜ ∈ (f : Filter X) := (f.mem_or_compl_mem t).resolve_left htf
    refine Filter.mem_of_superset htc (fun y hy hyx => hy ?_)
    rw [Set.mem_singleton_iff.1 hyx]
    exact hxt
  let _inst : TopologicalSpace (Option X) := testTopology_I3_1_D_quasi_compact_transfer (f : Filter X)
  have hN : Engelking.IsNormalSpace (Option X) := testSpace_normal_I3_1_D_quasi_compact_transfer (f : Filter X) hT1
  have hclosed := h (Option X) hN
  have hmemD : ∀ x : X, ((x, some x) : X × Option X) ∈
      closure (Set.range fun y : X => ((y, some y) : X × Option X)) :=
    fun x => subset_closure ⟨x, rfl⟩
  have hsubset : Set.range (fun x : X => (some x : Option X)) ⊆
      Prod.snd '' closure (Set.range fun y : X => ((y, some y) : X × Option X)) := by
    rintro _ ⟨x, rfl⟩
    exact ⟨(x, some x), hmemD x, rfl⟩
  have hnone_cl : (none : Option X) ∈ closure (Set.range fun x : X => (some x : Option X)) := by
    rw [mem_closure_iff]
    intro U hU hnU
    have hpre : Option.some ⁻¹' U ∈ (f : Filter X) :=
      (testTopology_isOpen_iff_I3_1_D_quasi_compact_transfer (F := (f : Filter X))).1 hU hnU
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hpre
    exact ⟨some x, hx, Set.mem_range_self x⟩
  have hC := hclosed (closure (Set.range fun y : X => ((y, some y) : X × Option X)))
    isClosed_closure
  have hnone : (none : Option X) ∈
      Prod.snd '' closure (Set.range fun y : X => ((y, some y) : X × Option X)) :=
    closure_minimal hsubset hC hnone_cl
  obtain ⟨⟨x0, y⟩, hp, hpn⟩ := hnone
  change y = none at hpn
  subst hpn
  have hclaim : ∀ A ∈ (f : Filter X), x0 ∈ closure A := by
    intro A hA
    rw [mem_closure_iff]
    intro U hU hx0U
    have hV : IsOpen (insert (none : Option X) (Option.some '' A)) := by
      refine (testTopology_isOpen_iff_I3_1_D_quasi_compact_transfer (F := (f : Filter X))).2 (fun _ => ?_)
      refine Filter.mem_of_superset hA (fun a ha => ?_)
      exact Set.mem_insert_of_mem _ ⟨a, ha, rfl⟩
    have hW : IsOpen (U ×ˢ insert (none : Option X) (Option.some '' A)) := hU.prod hV
    have hmem : ((x0, none) : X × Option X) ∈ U ×ˢ insert (none : Option X) (Option.some '' A) :=
      ⟨hx0U, Set.mem_insert _ _⟩
    obtain ⟨p, hpW, hpD⟩ := mem_closure_iff.1 hp _ hW hmem
    obtain ⟨x, rfl⟩ := hpD
    obtain ⟨hxU, hsV⟩ := hpW
    have hsV' : some x = none ∨ ∃ a, a ∈ A ∧ some a = some x := hsV
    rcases hsV' with h1 | ⟨a, ha, hax⟩
    · exact absurd h1 (Option.some_ne_none x)
    · have hax' : a = x := Option.some.inj hax
      rw [hax'] at ha
      exact ⟨x, hxU, ha⟩
  have hconv : (f : Filter X) ≤ 𝓝 x0 := by
    rw [Filter.le_def]
    intro N hN
    by_contra hNf
    have hNc : Nᶜ ∈ (f : Filter X) := (f.mem_or_compl_mem N).resolve_left hNf
    obtain ⟨z, hzN, hzNc⟩ := (mem_closure_iff_nhds.1 (hclaim Nᶜ hNc)) N hN
    exact hzNc hzN
  exact hcon ⟨x0, Set.mem_univ x0, hconv⟩

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.1 without the Hausdorff clause: a topological
space is quasi-compact exactly when every indexed family of closed sets with the finite intersection
property has nonempty intersection. -/
theorem quasiCompact_iff_closed_fip_iInter_nonempty {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ {S : Type u} (F : S → Set X), (∀ s, IsClosed (F s)) →
      FiniteIntersectionProperty F → (⋂ s, F s).Nonempty := by
  constructor
  · intro hc S F hF hfip
    have hst : ∀ u : Finset S, (univ ∩ ⋂ i ∈ u, F i).Nonempty := by
      intro u
      rw [univ_inter]
      rcases u.eq_empty_or_nonempty with rfl | hu
      · obtain ⟨s0⟩ := hfip.1
        obtain ⟨x, hx⟩ := hfip.2 {s0} (Finset.singleton_nonempty s0)
        exact ⟨x, by simp⟩
      · exact hfip.2 u hu
    have := IsCompact.inter_iInter_nonempty isCompact_univ F hF hst
    simpa using this
  · intro h
    exact compactSpace_iff_closed_fip.2 h

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.2 without the Hausdorff clause: every closed
subset of a quasi-compact space is quasi-compact. -/
theorem isCompact_of_isClosed_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (F : Set X) (hF : IsClosed F) : IsCompact F :=
  hF.isCompact

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.3 (no change needed): for a quasi-compact
subset `A` and any open cover of `A` by a family of open sets, some finitely many members already
cover `A`. -/
theorem exists_finset_cover_of_isCompact_subset {X : Type u} [TopologicalSpace X]
    (A : Set X) (hA : IsCompact A) {S : Type v} (U : S → Set X) (hU : ∀ s, IsOpen (U s))
    (hcov : A ⊆ ⋃ s, U s) : ∃ T : Finset S, A ⊆ ⋃ s ∈ T, U s :=
  hA.elim_finite_subcover U hU hcov

/-- Engelking 3.1.D.quasi-compact-transfer. Corollary 3.1.4 without the Hausdorff clause: a finite union
of closed sets is quasi-compact if and only if each of the sets is quasi-compact. -/
theorem isCompact_iUnion_fin_iff' {X : Type u} [TopologicalSpace X] {k : ℕ}
    (F : Fin k → Set X) (hF : ∀ i, IsClosed (F i)) :
    IsCompact (⋃ i, F i) ↔ ∀ i, IsCompact (F i) := by
  constructor
  · intro h i
    exact h.of_isClosed_subset (hF i) (subset_iUnion F i)
  · intro h
    exact isCompact_iUnion h

/-- Engelking 3.1.D.quasi-compact-transfer. Corollary 3.1.5 without the Hausdorff clause: if an
intersection of closed sets lies in an open set `U`, and one of the closed sets is quasi-compact,
then finitely many of the closed sets already have intersection inside `U`. -/
theorem exists_finset_inter_subset_of_isCompact_member {X : Type u} [TopologicalSpace X]
    (U : Set X) (hU : IsOpen U) {S : Type v} (F : S → Set X) (hF : ∀ s, IsClosed (F s))
    (hc : ∃ s, IsCompact (F s)) (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Finset S, (⋂ s ∈ T, F s) ⊆ U := by
  classical
  obtain ⟨s0, hs0⟩ := hc
  have hK : IsCompact (F s0 ∩ Uᶜ) := hs0.inter_right hU.isClosed_compl
  have hdisj : Disjoint (F s0 ∩ Uᶜ) (⋂ s, F s) :=
    Set.disjoint_left.2 fun x hx hxF => hx.2 (hsub hxF)
  obtain ⟨T, hT⟩ := hK.elim_finite_subfamily_closed F hF hdisj
  refine ⟨insert s0 T, fun x hx => ?_⟩
  by_contra hxU
  have hx0 : x ∈ F s0 := Set.mem_iInter₂.1 hx s0 (Finset.mem_insert_self _ _)
  have hxT : x ∈ ⋂ s ∈ T, F s :=
    Set.mem_iInter₂.2 (fun s hs => Set.mem_iInter₂.1 hx s (Finset.mem_insert_of_mem hs))
  exact Set.disjoint_left.1 hT ⟨hx0, hxU⟩ hxT

/-- Engelking 3.1.D.quasi-compact-transfer. The special case of Corollary 3.1.5 in which the whole space
is quasi-compact. -/
theorem exists_finset_inter_subset_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (U : Set X) (hU : IsOpen U) {S : Type v} (F : S → Set X) (hF : ∀ s, IsClosed (F s))
    (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Finset S, (⋂ s ∈ T, F s) ⊆ U := by
  have hK : IsCompact (Uᶜ) := hU.isClosed_compl.isCompact
  have hdisj : Disjoint Uᶜ (⋂ s, F s) := Set.disjoint_left.2 fun x hx hxF => hx (hsub hxF)
  obtain ⟨T, hT⟩ := hK.elim_finite_subfamily_closed F hF hdisj
  refine ⟨T, fun x hx => ?_⟩
  by_contra hxU
  exact Set.disjoint_left.1 hT hxU (Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 hx s hs)

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.10 without the Hausdorff clause: a continuous
image of a quasi-compact space, onto a topological space, is quasi-compact. -/
theorem compactSpace_of_continuous_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    CompactSpace Y := by
  have h : IsCompact (Set.range f) := isCompact_range hf
  rw [hsurj.range_eq] at h
  exact isCompact_univ_iff.1 h

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.16 (Kuratowski), first equivalence, without the
Hausdorff clause: a topological space is quasi-compact exactly when the projection `X × Y → Y` is closed
for every topological space `Y`. -/
theorem compactSpace_iff_prodSnd_isClosedMap {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ (Y : Type u) [TopologicalSpace Y], IsClosedMap (Prod.snd : X × Y → Y) := by
  constructor
  · intro hc Y _
    exact isClosedMap_snd_of_compactSpace
  · intro h
    exact compactSpace_of_proj_closed_normal (fun Y _ _ => h Y)

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.16 (Kuratowski), second equivalence, without the
Hausdorff clause: a topological space is quasi-compact exactly when the projection `X × Y → Y` is closed
for every normal space `Y`. -/
theorem compactSpace_iff_prodSnd_isClosedMap_of_normal {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ (Y : Type u) [TopologicalSpace Y], Engelking.IsNormalSpace Y →
      IsClosedMap (Prod.snd : X × Y → Y) := by
  constructor
  · intro hc Y _ _
    exact isClosedMap_snd_of_compactSpace
  · intro h
    exact compactSpace_of_proj_closed_normal h

/-- Index type for the net of an ultrafilter `U`: members of `U`, ordered by reverse inclusion. -/
private abbrev UltIdx_I3_1_D_quasi_compact_transfer {X : Type u} (U : Ultrafilter X) : Type u :=
  OrderDual {A : Set X // A ∈ U}

private def ultSet_I3_1_D_quasi_compact_transfer {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx_I3_1_D_quasi_compact_transfer U)) : Set X :=
  (OrderDual.ofDual σ.down).1

private theorem ultSet_mem_I3_1_D_quasi_compact_transfer {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx_I3_1_D_quasi_compact_transfer U)) :
    ultSet_I3_1_D_quasi_compact_transfer σ ∈ U :=
  (OrderDual.ofDual σ.down).2

private theorem ultSet_nonempty_I3_1_D_quasi_compact_transfer {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx_I3_1_D_quasi_compact_transfer U)) :
    (ultSet_I3_1_D_quasi_compact_transfer σ).Nonempty :=
  Ultrafilter.nonempty_of_mem (ultSet_mem_I3_1_D_quasi_compact_transfer σ)

private local instance ultIdx_isDirected_I3_1_D_quasi_compact_transfer {X : Type u} {U : Ultrafilter X} :
    IsDirected (ULift.{v} (UltIdx_I3_1_D_quasi_compact_transfer U)) (· ≤ ·) where
  directed a b :=
    ⟨ULift.up (OrderDual.toDual ⟨ultSet_I3_1_D_quasi_compact_transfer a ∩ ultSet_I3_1_D_quasi_compact_transfer b, Filter.inter_mem (ultSet_mem_I3_1_D_quasi_compact_transfer a) (ultSet_mem_I3_1_D_quasi_compact_transfer b)⟩),
      Set.inter_subset_left, Set.inter_subset_right⟩

private noncomputable def ultNet_I3_1_D_quasi_compact_transfer {X : Type u} (U : Ultrafilter X) : Net.{u, max u v} X where
  Idx := ULift.{v} (UltIdx_I3_1_D_quasi_compact_transfer U)
  pt σ := (ultSet_nonempty_I3_1_D_quasi_compact_transfer σ).some
  nonempty := ⟨ULift.up (OrderDual.toDual ⟨univ, Filter.univ_mem⟩)⟩

private theorem ultrafilter_le_nhds_of_isCluster_I3_1_D_quasi_compact_transfer {X : Type u} [TopologicalSpace X]
    (U : Ultrafilter X) (x : X) (hx : (ultNet_I3_1_D_quasi_compact_transfer.{u, v} U).IsCluster x) :
    (U : Filter X) ≤ 𝓝 x := by
  have hopen : ∀ O : Set X, IsOpen O → x ∈ O → O ∈ U := by
    intro O hO hxO
    by_contra hnot
    have hc : Oᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.2 hnot
    obtain ⟨σ, hσ, hpt⟩ := hx O ⟨hO, hxO⟩ (ULift.up (OrderDual.toDual ⟨Oᶜ, hc⟩))
    have hsub : ultSet_I3_1_D_quasi_compact_transfer σ ⊆ Oᶜ := hσ
    exact hsub (ultSet_nonempty_I3_1_D_quasi_compact_transfer σ).some_mem hpt
  intro V hV
  obtain ⟨O, hOV, hOo, hxO⟩ := mem_nhds_iff.1 hV
  exact Filter.mem_of_superset (hopen O hOo hxO) hOV

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.23 without the Hausdorff clause: a topological
space is quasi-compact exactly when every net in it has a cluster point. The index sets of the nets range
over `Type (max u v)` (see D5). -/
theorem compactSpace_iff_net_has_isCluster {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ S : Net.{u, max u v} X, ∃ x : X, S.IsCluster x := by
  constructor
  · intro hc S
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (Filter.map S.pt Filter.atTop)
    exact ⟨x, Net.isCluster_iff_mapClusterPt.2 hx⟩
  · intro h
    refine isCompact_univ_iff.1 (isCompact_iff_ultrafilter_le_nhds.2 fun U _ => ?_)
    obtain ⟨x, hx⟩ := h (ultNet_I3_1_D_quasi_compact_transfer U)
    exact ⟨x, mem_univ x, ultrafilter_le_nhds_of_isCluster_I3_1_D_quasi_compact_transfer U x hx⟩

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.24 without the Hausdorff clause: a topological
space is quasi-compact exactly when every filter on it has a cluster point. -/
theorem compactSpace_iff_filter_has_cluster {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ F : Set (Set X), IsEFilter F → ∃ x : X, IsFilterCluster F x := by
  constructor
  · intro hc F hF
    obtain ⟨f, hfne, rfl⟩ := isEFilter_iff.1 hF
    have : f.NeBot := hfne
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace f
    exact ⟨x, (isFilterCluster_setOf_mem_iff f).2 hx⟩
  · intro h
    refine isCompact_univ_iff.1 (isCompact_iff_ultrafilter_le_nhds.2 fun U _ => ?_)
    obtain ⟨x, hx⟩ := h {A | A ∈ (U : Filter X)} (isEFilter_setOf_mem _)
    exact ⟨x, mem_univ x, Ultrafilter.clusterPt_iff.1 ((isFilterCluster_setOf_mem_iff _).1 hx)⟩

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.2.3 without the Hausdorff clause: a topological sum
of nonempty spaces is quasi-compact exactly when every summand is quasi-compact and the index set is
finite. -/
theorem compactSpace_sigma_iff {S : Type v} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    CompactSpace (Sigma X) ↔ (∀ s, CompactSpace (X s)) ∧ Finite S := by
  constructor
  · intro hc
    obtain ⟨T, hT⟩ := (isCompact_univ (X := Sigma X)).elim_finite_subcover
      (fun s : S => range (Sigma.mk s : X s → Sigma X)) (fun s => isOpen_range_sigmaMk)
      (fun p _ => Set.mem_iUnion.2 ⟨p.1, ⟨p.2, rfl⟩⟩)
    have hfin : Finite S := by
      refine Set.finite_univ_iff.1 (T.finite_toSet.subset fun s _ => ?_)
      obtain ⟨p⟩ := hne s
      have hp : (⟨s, p⟩ : Sigma X) ∈ ⋃ t ∈ T, range (Sigma.mk t : X t → Sigma X) :=
        hT (mem_univ _)
      obtain ⟨t, ht, q, hq⟩ := Set.mem_iUnion₂.1 hp
      have hts : t = s := congrArg Sigma.fst hq
      exact Finset.mem_coe.2 (hts ▸ ht)
    refine ⟨fun s => ?_, hfin⟩
    have hk : IsCompact (range (Sigma.mk s : X s → Sigma X)) :=
      (isClopen_range_sigmaMk (i := s)).isClosed.isCompact
    have hemb : Topology.IsEmbedding (Sigma.mk s : X s → Sigma X) :=
      Topology.IsEmbedding.sigmaMk
    exact isCompact_univ_iff.1 (hemb.isCompact_iff.2 (by rwa [Set.image_univ]))
  · rintro ⟨hX, hS⟩
    have : Finite S := hS
    have : ∀ s, CompactSpace (X s) := hX
    infer_instance

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.2.4 (Tychonoff) without the Hausdorff clause: a
product of nonempty spaces is quasi-compact exactly when every factor is quasi-compact. -/
theorem compactSpace_pi_iff {S : Type v} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    CompactSpace (∀ s, X s) ↔ ∀ s, CompactSpace (X s) := by
  classical
  constructor
  · intro hc s
    have hsurj : Function.Surjective (fun f : ∀ t, X t => f s) := fun x =>
      ⟨Function.update (fun t => (hne t).some) s x, by simp⟩
    exact compactSpace_of_continuous_surjective (fun f : ∀ t, X t => f s)
      (continuous_apply s) hsurj
  · intro h
    have : ∀ s, CompactSpace (X s) := h
    infer_instance

/-! ### Wallace's theorem (3.2.10) -/

/-- Finite-coordinate tube step. For a finite set `I` of coordinates, the set `K` consisting of
`A s` on `I` and the single points `x0 s` off `I` is compact; any open set containing it contains a
box whose sides are open and equal the whole space off a finite set of coordinates. The induction
adds one coordinate at a time, using the two-factor tube lemma on `X t × ∏ X`. -/
private theorem finite_box_inside_open {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] [DecidableEq S]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s)) (x0 : ∀ s, X s) :
    ∀ (I : Finset S) (O : Set (∀ s, X s)), IsOpen O →
      Set.pi univ (fun s => if s ∈ I then A s else {x0 s}) ⊆ O →
      ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧
        (∀ s, (if s ∈ I then A s else {x0 s}) ⊆ U s) ∧
        {s | U s ≠ univ}.Finite ∧ Set.pi univ U ⊆ O := by
  intro I
  induction I using Finset.induction_on with
  | empty =>
    intro O hO hsub
    have hx0 : x0 ∈ O := hsub (by simp)
    obtain ⟨J, u, hu, hJO⟩ := isOpen_pi_iff.1 hO x0 hx0
    refine ⟨fun s => if s ∈ J then u s else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      by_cases hs : s ∈ J
      · simp only [hs, ite_true]; exact (hu s hs).1
      · simp only [hs, ite_false]; exact isOpen_univ
    · intro s
      by_cases hs : s ∈ J
      · simp only [Finset.notMem_empty, ite_false, hs, ite_true, singleton_subset_iff]
        exact (hu s hs).2
      · simp [hs]
    · refine J.finite_toSet.subset (fun s hs => ?_)
      by_contra h
      have h' : s ∉ J := fun hJ => h (Finset.mem_coe.2 hJ)
      exact hs (by simp [h'])
    · intro y hy
      apply hJO
      intro s hs
      have hsJ : s ∈ J := Finset.mem_coe.1 hs
      simpa [hsJ] using hy s
  | @insert t I ht ih =>
    intro O hO hsub
    have hn : IsOpen ((fun p : X t × (∀ s, X s) => Function.update p.2 t p.1) ⁻¹' O) :=
      (continuous_snd.update t continuous_fst).isOpen_preimage O hO
    have hK : IsCompact (Set.pi univ (fun s => if s ∈ I then A s else {x0 s})) := by
      apply isCompact_univ_pi
      intro s
      by_cases hs : s ∈ I
      · simp only [hs, ite_true]; exact hA s
      · simp only [hs, ite_false]; exact isCompact_singleton
    have hp : A t ×ˢ Set.pi univ (fun s => if s ∈ I then A s else {x0 s}) ⊆
        (fun p : X t × (∀ s, X s) => Function.update p.2 t p.1) ⁻¹' O := by
      rintro ⟨a, y⟩ ⟨ha, hy⟩
      show Function.update y t a ∈ O
      apply hsub
      refine Set.mem_univ_pi.2 (fun s => ?_)
      by_cases hst : s = t
      · subst hst
        simp [ha]
      · have h1 := Set.mem_univ_pi.1 hy s
        have hmem : s ∈ insert t I ↔ s ∈ I := by
          simp [Finset.mem_insert, hst]
        simp only [Function.update_of_ne hst]
        simp only [hmem]
        exact h1
    obtain ⟨u, v, hu, hv, hAu, hKv, huv⟩ := generalized_tube_lemma (hA t) hK hn hp
    obtain ⟨U', hU'o, hU'B, hU'f, hU'sub⟩ := ih v hv hKv
    refine ⟨Function.update U' t u, ?_, ?_, ?_, ?_⟩
    · intro s
      by_cases hs : s = t
      · subst hs
        simpa using hu
      · simpa [Function.update_of_ne hs] using hU'o s
    · intro s
      by_cases hs : s = t
      · subst hs
        simpa [Finset.mem_insert] using hAu
      · have hmem : (if s ∈ insert t I then A s else {x0 s}) =
            (if s ∈ I then A s else {x0 s}) := by
          simp [Finset.mem_insert, hs]
        rw [hmem, Function.update_of_ne hs]
        exact hU'B s
    · refine (hU'f.insert t).subset (fun s hs => ?_)
      by_cases hst : s = t
      · simp [hst]
      · right
        simp only [Set.mem_ofPred_eq, Function.update_of_ne hst] at hs
        exact hs
    · intro z hz
      have hz' : Function.update z t (x0 t) ∈ Set.pi univ U' := by
        refine Set.mem_univ_pi.2 (fun s => ?_)
        by_cases hs : s = t
        · subst hs
          have h0 := hU'B s
          simp only [ht, ite_false] at h0
          simp only [Function.update_self]
          exact h0 (mem_singleton _)
        · have hzs := Set.mem_univ_pi.1 hz s
          rw [Function.update_of_ne hs] at hzs
          simpa [Function.update_of_ne hs] using hzs
      have hzv : Function.update z t (x0 t) ∈ v := hU'sub hz'
      have hzt : z t ∈ u := by
        have := Set.mem_univ_pi.1 hz t
        simpa using this
      have hin := huv (show (z t, Function.update z t (x0 t)) ∈ u ×ˢ v from ⟨hzt, hzv⟩)
      simpa [Function.update_idem] using hin

/-- Engelking 3.2.10 (Wallace) without the Hausdorff clause: if `A s` is a quasi-compact subset of `X s`,
then every open set `W` of the product containing `∏ A s` contains a box `∏ U s` with `∏ A s ⊆ ∏ U s`,
where all but finitely many `U s` equal `X s`. -/
theorem wallace_quasiCompact {S : Type v} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s))
    (W : Set (∀ s, X s)) (hW : IsOpen W) (hAW : Set.pi univ A ⊆ W) :
    ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧ {s | U s ≠ univ}.Finite ∧
      Set.pi univ A ⊆ Set.pi univ U ∧ Set.pi univ U ⊆ W := by
  classical
  by_cases hne : ∀ s, (A s).Nonempty
  · choose x0 hx0 using hne
    -- Local boxes around the points of `∏ A`.
    have hloc : ∀ x : {x : ∀ s, X s // x ∈ Set.pi univ A}, ∃ (I : Finset S)
        (u : ∀ s, Set (X s)), (∀ s, s ∈ I → IsOpen (u s) ∧ x.1 s ∈ u s) ∧
          (I : Set S).pi u ⊆ W :=
      fun x => isOpen_pi_iff.1 hW x.1 (hAW x.2)
    choose I u hIu hIW using hloc
    have hopen : ∀ x, IsOpen ((I x : Set S).pi (u x)) := fun x =>
      isOpen_set_pi (I x).finite_toSet (fun s hs => (hIu x s (Finset.mem_coe.1 hs)).1)
    have hcov : Set.pi univ A ⊆ ⋃ x, (I x : Set S).pi (u x) := by
      intro y hy
      refine Set.mem_iUnion.2 ⟨⟨y, hy⟩, fun s hs => ?_⟩
      exact (hIu ⟨y, hy⟩ s (Finset.mem_coe.1 hs)).2
    obtain ⟨T, hT⟩ := (isCompact_univ_pi hA).elim_finite_subcover
      (fun x => (I x : Set S).pi (u x)) hopen hcov
    obtain ⟨J, hJ⟩ : ∃ J : Finset S, ∀ x ∈ T, ∀ s ∈ I x, s ∈ J :=
      ⟨T.biUnion (fun x => I x), fun x hx s hs => Finset.mem_biUnion.2 ⟨x, hx, hs⟩⟩
    set O : Set (∀ s, X s) := ⋃ x ∈ T, (I x : Set S).pi (u x) with hO_def
    have hOopen : IsOpen O := isOpen_iUnion fun x => isOpen_iUnion fun _ => hopen x
    have hOW : O ⊆ W := Set.iUnion₂_subset fun x _ => hIW x
    have hKO : Set.pi univ (fun s => if s ∈ J then A s else {x0 s}) ⊆ O := by
      intro y hy
      have hyA : y ∈ Set.pi univ A := by
        refine Set.mem_univ_pi.2 (fun s => ?_)
        have hys := Set.mem_univ_pi.1 hy s
        by_cases hs : s ∈ J
        · simp only [hs, ite_true] at hys
          exact hys
        · simp only [hs, ite_false, mem_singleton_iff] at hys
          rw [hys]
          exact hx0 s
      exact (hT hyA)
    obtain ⟨U, hUo, hUB, hUf, hUsub⟩ :=
      finite_box_inside_open A hA x0 J O hOopen hKO
    refine ⟨fun s => if s ∈ J then U s else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      by_cases hs : s ∈ J
      · simp only [hs, ite_true]; exact hUo s
      · simp only [hs, ite_false]; exact isOpen_univ
    · refine hUf.subset (fun s hs => ?_)
      by_cases hsJ : s ∈ J
      · simpa [hsJ] using hs
      · simp [hsJ] at hs
    · intro x hx
      refine Set.mem_univ_pi.2 (fun s => ?_)
      have hxs := Set.mem_univ_pi.1 hx s
      by_cases hsJ : s ∈ J
      · have hB := hUB s
        simp only [hsJ, ite_true] at hB
        simp only [hsJ, ite_true]
        exact hB hxs
      · simp [hsJ]
    · intro y hy
      have hyV := Set.mem_univ_pi.1 hy
      have hy' : (fun s => if s ∈ J then y s else x0 s) ∈ Set.pi univ U := by
        refine Set.mem_univ_pi.2 (fun s => ?_)
        by_cases hsJ : s ∈ J
        · have := hyV s
          simp only [hsJ, ite_true] at this
          simp only [hsJ, ite_true]
          exact this
        · have hB := hUB s
          simp only [hsJ, ite_false, singleton_subset_iff] at hB
          simp only [hsJ, ite_false]
          exact hB
      have hyO := hUsub hy'
      obtain ⟨x, hxT, hyx⟩ := Set.mem_iUnion₂.1 hyO
      have hyx' : y ∈ (I x : Set S).pi (u x) := by
        intro s hs
        have hsJ : s ∈ J := hJ x hxT s (Finset.mem_coe.1 hs)
        have := hyx s hs
        simpa [hsJ] using this
      exact hOW (Set.mem_iUnion₂.2 ⟨x, hxT, hyx'⟩)
  · -- Some factor is empty, so `∏ A` is empty.
    obtain ⟨s0, hs0'⟩ : ∃ s, A s = ∅ := by
      by_contra hc
      exact hne (fun s => Set.ne_empty_iff_nonempty.1 (fun h => hc ⟨s, h⟩))
    refine ⟨fun r => (if r = s0 then (∅ : Set (X r)) else univ), ?_, ?_, ?_, ?_⟩
    · intro r
      by_cases hr : r = s0
      · simp [hr]
      · simp [hr]
    · refine (Set.finite_singleton s0).subset (fun r hr => ?_)
      by_contra h
      have h' : r ≠ s0 := fun e => h (by simp [e])
      exact hr (by simp [h'])
    · intro x hx
      have := Set.mem_univ_pi.1 hx s0
      rw [hs0'] at this
      exact absurd this (Set.notMem_empty _)
    · intro y hy
      have := Set.mem_univ_pi.1 hy s0
      simp at this

end Engelking

end I3_1_D_quasi_compact_transfer

section I3_1_E_b_

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a set `F` of character at most `ℵ₀` in `X` has character at most `ℵ₀`, as a subset
of a closed subspace `A`, when viewed as the preimage of `F` in `A`. -/
private theorem charSet_preimage_val_le {X : Type u} [TopologicalSpace X] (A F : Set X)
    (hA : IsClosed A) (hF : charSet X F ≤ Cardinal.aleph0) :
    charSet A (Subtype.val ⁻¹' F) ≤ Cardinal.aleph0 := by
  obtain ⟨B, hB, hcard⟩ := charSet_le_iff.1 hF
  refine charSet_le_iff.2 ⟨(fun U : Set X => Subtype.val ⁻¹' U) '' B, ⟨?_, ?_⟩,
    Cardinal.mk_image_le.trans hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    obtain ⟨hUo, hFU⟩ := hB.1 U hU
    exact ⟨hUo.preimage continuous_subtypeVal, fun a ha => hFU ha⟩
  · intro V hV hKV
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
    have hZ : IsOpen (W ∪ Aᶜ) := hW.union hA.isOpen_compl
    have hFZ : F ⊆ W ∪ Aᶜ := by
      intro x hx
      by_cases hxA : x ∈ A
      · exact Or.inl (hKV (show (⟨x, hxA⟩ : A) ∈ Subtype.val ⁻¹' F from hx))
      · exact Or.inr hxA
    obtain ⟨U, hU, hFU, hUZ⟩ := hB.2 (W ∪ Aᶜ) hZ hFZ
    refine ⟨Subtype.val ⁻¹' U, ⟨U, hU, rfl⟩, fun a ha => hFU ha, ?_⟩
    intro a ha
    rcases hUZ ha with h | h
    · exact h
    · exact absurd a.2 h

/-- Engelking 3.1.E(b). Every compact space is of pointwise countable type: the whole space is a
compact set through each point, and its character is at most `ℵ₀`. -/
theorem isPointwiseCountableType_of_isCompactSpace (X : Type u) [TopologicalSpace X]
    (hX : IsCompactSpace X) : IsPointwiseCountableType X := by
  unfold IsCompactSpace at hX
  obtain ⟨hT2, hcpt⟩ := hX
  unfold IsPointwiseCountableType
  refine ⟨hT2, fun x => ⟨univ, isCompact_univ, mem_univ x, ?_⟩⟩
  have hB : IsBaseAtSet (univ : Set X) ({univ} : Set (Set X)) := by
    refine ⟨fun U hU => ?_, fun V _ hUV => ⟨univ, mem_singleton _, subset_rfl, fun y _ => hUV (mem_univ y)⟩⟩
    rw [mem_singleton_iff.1 hU]
    exact ⟨isOpen_univ, subset_rfl⟩
  refine (charSet_le_mk hB).trans ?_
  rw [Cardinal.mk_singleton]
  exact Cardinal.one_lt_aleph0.le

/-- Engelking 3.1.E(b). Every first-countable Hausdorff space is of pointwise countable type: each
point is a compact set (a singleton) of character at most `ℵ₀`. -/
theorem isPointwiseCountableType_of_firstCountable_t2 (X : Type u) [TopologicalSpace X] [T2Space X]
    (hX : FirstCountable X) : IsPointwiseCountableType X := by
  unfold FirstCountable at hX
  unfold IsPointwiseCountableType
  refine ⟨inferInstance, fun x => ⟨{x}, isCompact_singleton, mem_singleton x, ?_⟩⟩
  rw [charSet_singleton]
  exact (charAt_le_character x).trans hX

/-- Engelking 3.1.E(b). A closed subspace of a space of pointwise countable type is of pointwise
countable type. -/
theorem isPointwiseCountableType_subtype_of_isClosed (X : Type u) [TopologicalSpace X] (A : Set X)
    (hX : IsPointwiseCountableType X) (hA : IsClosed A) : IsPointwiseCountableType ↥A := by
  unfold IsPointwiseCountableType at hX ⊢
  obtain ⟨hT2, hpc⟩ := hX
  refine ⟨inferInstance, fun a => ?_⟩
  obtain ⟨F, hFc, haF, hchar⟩ := hpc a.1
  refine ⟨Subtype.val ⁻¹' F, ?_, haF, charSet_preimage_val_le A F hA hchar⟩
  exact (hA.isClosedEmbedding_subtypeVal).isCompact_preimage hFc

/-- Auxiliary: in a Hausdorff space, given a compact `F` and an open `W ∋ x`, there is an open
`G ∋ x` inside `W` whose closure meets `F` only inside `W`. -/
private theorem exists_open_closure_inter_subset {X : Type u} [TopologicalSpace X] [T2Space X]
    {F W : Set X} {x : X} (hF : IsCompact F) (hW : IsOpen W) (hxW : x ∈ W) :
    ∃ G : Set X, IsOpen G ∧ x ∈ G ∧ G ⊆ W ∧ closure G ∩ F ⊆ W := by
  have hdisj : Disjoint ({x} : Set X) (F \ W) :=
    disjoint_singleton_left.2 fun h => h.2 hxW
  obtain ⟨P, Q, hP, hQ, hxP, hFQ, hPQ⟩ :=
    SeparatedNhds.of_isCompact_isCompact isCompact_singleton (hF.diff hW) hdisj
  refine ⟨P ∩ W, hP.inter hW, ⟨hxP rfl, hxW⟩, inter_subset_right, ?_⟩
  rintro y ⟨hyc, hyF⟩
  by_contra hyW
  have hcl : Disjoint (closure P) Q := hPQ.closure_left hQ
  exact hcl.ne_of_mem (closure_mono inter_subset_left hyc) (hFQ ⟨hyF, hyW⟩) rfl

/-- Auxiliary: a countable base at `K ⊆ A` in `X` restricts to a countable base at `K` in `A`. -/
private theorem charSet_subtype_le_of_base {X : Type u} [TopologicalSpace X] (A K : Set X)
    (hKA : K ⊆ A) (B : Set (Set X)) (hB : IsBaseAtSet K B) (hBc : B.Countable) :
    charSet A (Subtype.val ⁻¹' K) ≤ Cardinal.aleph0 := by
  refine charSet_le_iff.2 ⟨(fun U : Set X => Subtype.val ⁻¹' U) '' B, ⟨?_, ?_⟩,
    Cardinal.mk_le_aleph0_iff.2 (hBc.image _).to_subtype⟩
  · rintro _ ⟨U, hU, rfl⟩
    obtain ⟨hUo, hKU⟩ := hB.1 U hU
    exact ⟨hUo.preimage continuous_subtypeVal, fun a ha => hKU ha⟩
  · intro V hV hKV
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
    have hKW : K ⊆ W := fun x hx =>
      hKV (show (⟨x, hKA hx⟩ : A) ∈ Subtype.val ⁻¹' K from hx)
    obtain ⟨U, hU, hKU, hUW⟩ := hB.2 W hW hKW
    exact ⟨Subtype.val ⁻¹' U, ⟨U, hU, rfl⟩, fun a ha => hKU ha, fun a ha => hUW ha⟩

/-- Engelking 3.1.E(b). A `G_δ` subspace of a space of pointwise countable type is of pointwise
countable type. -/
theorem isPointwiseCountableType_subtype_of_isGδ (X : Type u) [TopologicalSpace X] (A : Set X)
    (hX : IsPointwiseCountableType X) (hA : IsGδ A) : IsPointwiseCountableType ↥A := by
  obtain ⟨hT2, hpc⟩ := hX
  refine ⟨inferInstance, fun a => ?_⟩
  obtain ⟨U, hUo, hAU⟩ := hA.eq_iInter_nat
  have haU : ∀ n, a.1 ∈ U n := fun n => mem_iInter.1 (hAU ▸ a.2) n
  obtain ⟨F, hFc, haF, hchar⟩ := hpc a.1
  obtain ⟨B, hB, hBcard⟩ := charSet_le_iff.1 hchar
  have hBc : B.Countable := Cardinal.mk_le_aleph0_iff.1 hBcard
  -- Open neighbourhoods of `a`, shrunk step by step so that each closure meets `F` inside the
  -- previous set and inside `U n`.
  let S := {W : Set X // IsOpen W ∧ a.1 ∈ W}
  have step : ∀ W : S, ∃ G : S, G.1 ⊆ W.1 ∧ closure G.1 ∩ F ⊆ W.1 := fun W => by
    obtain ⟨G, hG, haG, hGW, hcl⟩ := exists_open_closure_inter_subset hFc W.2.1 W.2.2
    exact ⟨⟨G, hG, haG⟩, hGW, hcl⟩
  choose next hnext using step
  let seq : ℕ → S := fun n => Nat.rec (motive := fun _ => S) ⟨univ, isOpen_univ, mem_univ _⟩
    (fun n s => next ⟨s.1 ∩ U n, s.2.1.inter (hUo n), s.2.2, haU n⟩) n
  let G : ℕ → Set X := fun n => (seq n).1
  have hGo : ∀ n, IsOpen (G n) := fun n => (seq n).2.1
  have haG : ∀ n, a.1 ∈ G n := fun n => (seq n).2.2
  have hGsucc : ∀ n, G (n + 1) ⊆ G n ∩ U n := fun n => (hnext _).1
  have hGcl : ∀ n, closure (G (n + 1)) ∩ F ⊆ G n ∩ U n := fun n => (hnext _).2
  have hGanti : Antitone G :=
    antitone_nat_of_succ_le fun n => (hGsucc n).trans inter_subset_left
  let K : Set X := F ∩ ⋂ n, closure (G n)
  have hKG : ∀ n, K ⊆ G n ∩ U n := fun n y hy =>
    hGcl n ⟨mem_iInter.1 hy.2 (n + 1), hy.1⟩
  have hKA : K ⊆ A := fun y hy => by
    rw [hAU]
    exact mem_iInter.2 fun n => (hKG n hy).2
  have hKc : IsCompact K := hFc.inter_right (isClosed_iInter fun _ => isClosed_closure)
  have haK : a.1 ∈ K := ⟨haF, mem_iInter.2 fun n => subset_closure (haG n)⟩
  -- A countable base at `K` in `X`: the sets `V ∩ G n` with `V ∈ B`.
  let B' : Set (Set X) := (fun p : Set X × ℕ => p.1 ∩ G p.2) '' (B ×ˢ univ)
  have hB'c : B'.Countable := (hBc.prod countable_univ).image _
  have hB' : IsBaseAtSet K B' := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨⟨V, n⟩, ⟨hV, -⟩, rfl⟩
      obtain ⟨hVo, hFV⟩ := hB.1 V hV
      exact ⟨hVo.inter (hGo n), subset_inter (inter_subset_left.trans hFV)
        fun y hy => (hKG n hy).1⟩
    · intro O hO hKO
      have hdisj : Disjoint (F \ O) (⋂ n, closure (G n)) := by
        rw [Set.disjoint_left]
        intro y hy hyI
        exact hy.2 (hKO ⟨hy.1, hyI⟩)
      obtain ⟨u, hu⟩ := (hFc.diff hO).elim_finite_subfamily_closed (fun n => closure (G n))
        (fun _ => isClosed_closure) hdisj
      set N := u.sup id
      have hNsub : closure (G N) ⊆ ⋂ i ∈ u, closure (G i) := by
        refine subset_iInter₂ fun i hi => closure_mono (hGanti ?_)
        exact Finset.le_sup (f := id) hi
      have hFsub : F ⊆ O ∪ (closure (G N))ᶜ := by
        intro y hyF
        by_cases hyO : y ∈ O
        · exact Or.inl hyO
        · exact Or.inr fun hy => Set.disjoint_left.1 hu ⟨hyF, hyO⟩ (hNsub hy)
      obtain ⟨V, hV, hFV, hVsub⟩ :=
        hB.2 _ (hO.union isClosed_closure.isOpen_compl) hFsub
      refine ⟨V ∩ G N, ⟨(V, N), ⟨hV, mem_univ _⟩, rfl⟩,
        subset_inter (inter_subset_left.trans hFV) fun y hy => (hKG N hy).1, ?_⟩
      rintro y ⟨hyV, hyG⟩
      rcases hVsub hyV with h | h
      · exact h
      · exact absurd (subset_closure hyG) h
  refine ⟨Subtype.val ⁻¹' K, ?_, haK, charSet_subtype_le_of_base A K hKA B' hB' hB'c⟩
  rw [Subtype.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_coe,
    inter_eq_left.2 hKA]
  exact hKc

/-! Auxiliary material for the normal counterexample: the one-point Lindelöfication `Option S` of an
uncountable set `S`. The points `some s` are isolated; a set containing the extra point `none` is
open exactly when its complement in `S` is countable. -/

/-- Auxiliary: the open-set predicate of the one-point Lindelöfication. -/
private def opOpen {S : Type u} (U : Set (Option S)) : Prop :=
  none ∈ U → {s : S | some s ∉ U}.Countable

private local instance opTop (S : Type u) : TopologicalSpace (Option S) where
  IsOpen := opOpen
  isOpen_univ := fun _ => by simp
  isOpen_inter := fun U V hU hV h => by
    refine ((hU h.1).union (hV h.2)).mono fun s hs => ?_
    by_cases h1 : some s ∈ U
    · exact Or.inr fun h2 => hs ⟨h1, h2⟩
    · exact Or.inl h1
  isOpen_sUnion := fun F hF h => by
    obtain ⟨U, hUF, hnU⟩ := h
    refine Set.Countable.mono ?_ ((hF U hUF) hnU)
    intro s hs h'
    exact hs ⟨U, hUF, h'⟩

private theorem op_isOpen_singleton {S : Type u} (x : S) : IsOpen ({some x} : Set (Option S)) :=
  fun h => by simp at h

private theorem op_isOpen_co_some {S : Type u} (x : S) : IsOpen {y : Option S | y ≠ some x} :=
  fun _ => (Set.countable_singleton x).mono fun s hs => by simpa using hs

private local instance opT2 (S : Type u) : T2Space (Option S) := by
  rw [t2Space_iff]
  rintro (_ | a) (_ | b) hab
  · exact absurd rfl hab
  · exact ⟨{y : Option S | y ≠ some b}, {some b}, op_isOpen_co_some b, op_isOpen_singleton b,
      hab, rfl, disjoint_singleton_right.2 fun h => h rfl⟩
  · exact ⟨{some a}, {y : Option S | y ≠ some a}, op_isOpen_singleton a, op_isOpen_co_some a,
      rfl, hab.symm, disjoint_singleton_left.2 fun h => h rfl⟩
  · exact ⟨{some a}, {some b}, op_isOpen_singleton a, op_isOpen_singleton b, rfl, rfl,
      Set.disjoint_singleton.2 hab⟩

/-- Auxiliary: two disjoint open sets, one containing `s` and one containing `a`, separate `𝓝ˢ s`
from `𝓝 a`. -/
private theorem op_disjoint_nhds {S : Type u} (s : Set (Option S)) (a : Option S)
    (t u : Set (Option S)) (ht : IsOpen t) (hu : IsOpen u) (hst : s ⊆ t) (hau : a ∈ u)
    (hdisj : Disjoint t u) : Disjoint (𝓝ˢ s) (𝓝 a) :=
  Filter.disjoint_iff.2 ⟨t, ht.mem_nhdsSet.2 hst, u, hu.mem_nhds hau, hdisj⟩

private local instance opRegular (S : Type u) : RegularSpace (Option S) := by
  refine ⟨fun {s a} hs ha => ?_⟩
  rcases a with _ | x
  · exact op_disjoint_nhds s none s sᶜ (fun h => absurd h ha) hs.isOpen_compl subset_rfl ha
      disjoint_compl_right
  · exact op_disjoint_nhds s (some x) {y : Option S | y ≠ some x} {some x} (op_isOpen_co_some x)
      (op_isOpen_singleton x) (fun y hy hyx => ha (hyx ▸ hy)) rfl
      (disjoint_singleton_right.2 fun h => h rfl)

private local instance opLindelof (S : Type u) : LindelofSpace (Option S) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov (mem_univ none))
  have hC : {s : S | some s ∉ U i0}.Countable := hU i0 hi0
  have hj : ∀ s : S, ∃ i, some s ∈ U i := fun s => mem_iUnion.1 (hcov (mem_univ _))
  choose j hj using hj
  refine ⟨insert i0 (j '' {s : S | some s ∉ U i0}), (hC.image j).insert i0, fun x _ => ?_⟩
  rcases x with _ | s
  · exact mem_biUnion (mem_insert _ _) hi0
  · by_cases h : some s ∈ U i0
    · exact mem_biUnion (mem_insert _ _) h
    · exact mem_biUnion (mem_insert_of_mem _ (mem_image_of_mem _ h)) (hj s)

/-- Auxiliary: a compact set through the extra point `none` meets only countably many isolated
points. -/
private theorem op_compact_countable {S : Type u} {F : Set (Option S)} (hF : IsCompact F) :
    {s : S | some s ∈ F}.Countable := by
  by_contra hG
  have hinf : {s : S | some s ∈ F}.Infinite := fun hfin => hG hfin.countable
  set e := Set.Infinite.natEmbedding _ hinf with he
  set D : Set S := Set.range fun n : ℕ => (e n : S) with hD
  have hDc : D.Countable := Set.countable_range _
  have hDinf : D.Infinite :=
    Set.infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  have hDF : ∀ d ∈ D, some d ∈ F := by
    rintro _ ⟨n, rfl⟩
    exact (e n).2
  set U0 : Set (Option S) := {x | ∀ s, x = some s → s ∉ D} with hU0
  have hU0o : IsOpen U0 := by
    intro _
    have : {s : S | some s ∉ U0} = D := by
      ext s
      simp [hU0]
    rw [this]
    exact hDc
  set U : Option S → Set (Option S) := fun i => i.elim U0 fun s => {some s} with hU
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (_ | s)
    · exact hU0o
    · exact op_isOpen_singleton s
  have hcov : F ⊆ ⋃ i, U i := by
    intro x hx
    rcases x with _ | s
    · exact mem_iUnion.2 ⟨none, fun t ht => absurd ht (by simp)⟩
    · by_cases hsD : s ∈ D
      · exact mem_iUnion.2 ⟨some s, mem_singleton _⟩
      · exact mem_iUnion.2 ⟨none, fun t ht => by
          rw [← Option.some_injective _ ht]
          exact hsD⟩
  obtain ⟨t, hcovt⟩ := hF.elim_finite_subcover U hUo hcov
  have hfin : (some ⁻¹' (t : Set (Option S))).Finite :=
    Set.Finite.preimage (Option.some_injective S).injOn t.finite_toSet
  have hsub : D ⊆ some ⁻¹' (t : Set (Option S)) := by
    intro d hd
    obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.1 (hcovt (hDF d hd))
    rcases i with _ | s
    · exact absurd hd (hmem d rfl)
    · have hds : d = s := Option.some_injective _ (Set.mem_singleton_iff.1 hmem)
      rw [Set.mem_preimage, hds]
      exact Finset.mem_coe.2 hi
  exact hDinf (hfin.subset hsub)

/-- Auxiliary: for a compact set `F` through `none`, the character `χ(F)` exceeds `ℵ₀`: a base at
`F` would have to be cofinal among countable subsets of the uncountable set `S`. -/
private theorem op_charSet_not_le {S : Type u} (hS : ¬ (Set.univ : Set S).Countable)
    (F : Set (Option S)) (hF : IsCompact F) (hnone : none ∈ F) :
    ¬ charSet (Option S) F ≤ Cardinal.aleph0 := by
  intro hle
  obtain ⟨B, hB, hcard⟩ := charSet_le_iff.1 hle
  have hBc : B.Countable := Cardinal.mk_le_aleph0_iff.1 hcard
  have hG := op_compact_countable hF
  have hK : (⋃ U ∈ B, {s : S | some s ∉ U}).Countable :=
    hBc.biUnion fun U hU => (hB.1 U hU).1 ((hB.1 U hU).2 hnone)
  obtain ⟨α, hα⟩ : ∃ α : S, α ∉ {s : S | some s ∈ F} ∪ ⋃ U ∈ B, {s : S | some s ∉ U} := by
    by_contra hne
    simp only [not_exists, not_not] at hne
    exact hS ((hG.union hK).mono fun α _ => hne α)
  have hV : IsOpen {x : Option S | x ≠ some α} := op_isOpen_co_some α
  have hFV : F ⊆ {x : Option S | x ≠ some α} := by
    intro x hx hxα
    subst hxα
    exact hα (Or.inl hx)
  obtain ⟨U, hUB, -, hUV⟩ := hB.2 _ hV hFV
  have hαU : some α ∈ U := by
    by_contra h
    exact hα (Or.inr (mem_biUnion hUB h))
  exact hUV hαU rfl

/-- Auxiliary: `Option S` is not of pointwise countable type, witnessed at the point `none`. -/
private theorem op_not_isPointwiseCountableType {S : Type u}
    (hS : ¬ (Set.univ : Set S).Countable) : ¬ IsPointwiseCountableType (Option S) := by
  intro hX
  unfold IsPointwiseCountableType at hX
  obtain ⟨-, h⟩ := hX
  obtain ⟨F, hFc, hnF, hle⟩ := h none
  exact op_charSet_not_le hS F hFc hnF hle

/-- Engelking 3.1.E(b). There is a normal space which is not of pointwise countable type. -/
theorem exists_isNormalSpace_not_isPointwiseCountableType :
    ∃ (X : Type u) (_ : TopologicalSpace X), IsNormalSpace X ∧ ¬ IsPointwiseCountableType X := by
  have hS : ¬ (Set.univ : Set (ULift.{u} ℝ)).Countable := by
    intro h
    have : Countable (ULift.{u} ℝ) := Set.countable_univ_iff.1 h
    have : Countable ℝ :=
      Function.Injective.countable (f := (ULift.up : ℝ → ULift.{u} ℝ))
        (fun a b h => congrArg ULift.down h)
    exact Cardinal.not_countable_real (Set.countable_univ_iff.2 this)
  refine ⟨Option (ULift.{u} ℝ), inferInstance, ⟨inferInstance, fun A B hA hB hAB => ?_⟩,
    op_not_isPointwiseCountableType hS⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    normal_separation hA hB (disjoint_iff_inter_eq_empty.2 hAB)
  exact ⟨U, V, hU, hV, hAU, hBV, disjoint_iff_inter_eq_empty.1 hUV⟩

/-- Auxiliary: the preimage under a homeomorphism of a set of character at most `ℵ₀` has character
at most `ℵ₀`. -/
private theorem charSet_preimage_homeo_le {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : Y ≃ₜ X) (F : Set X) (hF : charSet X F ≤ Cardinal.aleph0) :
    charSet Y (f ⁻¹' F) ≤ Cardinal.aleph0 := by
  obtain ⟨B, hB, hcard⟩ := charSet_le_iff.1 hF
  refine charSet_le_iff.2 ⟨(fun U : Set X => f ⁻¹' U) '' B, ⟨?_, ?_⟩,
    Cardinal.mk_image_le.trans hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    obtain ⟨hUo, hFU⟩ := hB.1 U hU
    exact ⟨hUo.preimage f.continuous, fun a ha => hFU ha⟩
  · intro W hW hKW
    have hV : IsOpen (f.symm ⁻¹' W) := hW.preimage f.symm.continuous
    have hFV : F ⊆ f.symm ⁻¹' W := fun x hx => hKW (by simpa using hx)
    obtain ⟨U, hU, hFU, hUV⟩ := hB.2 (f.symm ⁻¹' W) hV hFV
    refine ⟨f ⁻¹' U, ⟨U, hU, rfl⟩, fun a ha => hFU ha, ?_⟩
    intro a ha
    simpa using hUV ha

/-- Auxiliary: a homeomorphism transports pointwise countable type. -/
private theorem pct_of_homeo {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsPointwiseCountableType X) : IsPointwiseCountableType Y := by
  obtain ⟨hT2, hpc⟩ := hX
  have := hT2
  refine ⟨e.symm.isEmbedding.t2Space, fun y => ?_⟩
  obtain ⟨F, hFc, hxF, hle⟩ := hpc (e.symm y)
  exact ⟨e.symm ⁻¹' F, e.symm.isCompact_preimage.2 hFc, hxF,
    charSet_preimage_homeo_le e.symm F hle⟩

/-- Engelking 3.1.E(b). Pointwise countable type is not hereditary: there are a space of pointwise
countable type and a subspace of it that is not of pointwise countable type. -/
theorem exists_isPointwiseCountableType_subspace_not :
    ∃ (X : Type u) (_ : TopologicalSpace X) (A : Set X),
      IsPointwiseCountableType X ∧ ¬ IsPointwiseCountableType ↥A := by
  have hS : ¬ (Set.univ : Set (ULift.{u} ℝ)).Countable := by
    intro h
    have : Countable (ULift.{u} ℝ) := Set.countable_univ_iff.1 h
    have : Countable ℝ :=
      Function.Injective.countable (f := (ULift.up : ℝ → ULift.{u} ℝ))
        (fun a b h => congrArg ULift.down h)
    exact Cardinal.not_countable_real (Set.countable_univ_iff.2 this)
  let L := Option (ULift.{u} ℝ)
  have hT35 : T35Space L := inferInstance
  let e : L ≃ₜ Set.range (stoneCechUnit : L → StoneCech L) :=
    isEmbedding_stoneCechUnit.toHomeomorph
  refine ⟨StoneCech L, inferInstance, Set.range (stoneCechUnit : L → StoneCech L),
    isPointwiseCountableType_of_isCompactSpace (StoneCech L) ⟨inferInstance, inferInstance⟩, ?_⟩
  intro hA
  exact op_not_isPointwiseCountableType hS (pct_of_homeo e.symm hA)

end Engelking

end I3_1_E_b_

section I3_2_1

open Set Topology
namespace Engelking

universe u

/-- For a mapping `f` of a subspace `A` and a point `x`, the set of all points of `Y` that are
limit points of `f` along every neighbourhood of `x`: the intersection of the closures of the
images `f(A ∩ U)` over all neighbourhoods `U` of `x`. -/
private def clusterSet {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {A : Set X}
    (f : A → Y) (x : X) : Set Y :=
  ⋂ s : {s : Set X // s ∈ 𝓝 x}, closure (f '' (Subtype.val ⁻¹' s.1))

private theorem mem_clusterSet {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set X} (f : A → Y) (x : X) (y : Y) :
    y ∈ clusterSet f x ↔ ∀ s : Set X, s ∈ 𝓝 x → y ∈ closure (f '' (Subtype.val ⁻¹' s)) := by
  simp only [clusterSet, mem_iInter, Subtype.forall]

/-- A dense subspace meets every neighbourhood. -/
private theorem nonempty_preimage_of_nhds {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : Dense A) {x : X} {s : Set X} (hs : s ∈ 𝓝 x) : (Subtype.val ⁻¹' s : Set A).Nonempty := by
  obtain ⟨a, haA, has⟩ := hA.inter_nhds_nonempty hs
  exact ⟨⟨a, haA⟩, has⟩

/-- The sets `closure (f (A ∩ U))` have the finite intersection property, so by compactness of
`Y` their intersection is nonempty. -/
private theorem clusterSet_nonempty {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set X} (hA : Dense A) (f : A → Y) (hY : Engelking.IsCompactSpace Y) (x : X) :
    (clusterSet f x).Nonempty := by
  have := hY.2
  have key := (Engelking.compactSpace_iff_closed_fip (X := Y)).1 inferInstance
    (S := {s : Set X // s ∈ 𝓝 x})
    (fun s => closure (f '' (Subtype.val ⁻¹' s.1))) (fun s => isClosed_closure) ?_
  · exact key
  · refine ⟨⟨⟨univ, Filter.univ_mem⟩⟩, fun T hT => ?_⟩
    have hW : (⋂ s ∈ T, s.1) ∈ 𝓝 x := (Filter.biInter_finset_mem T).2 fun s _ => s.2
    obtain ⟨a, ha⟩ := nonempty_preimage_of_nhds hA hW
    have ha' : (a : X) ∈ ⋂ s ∈ T, s.1 := ha
    refine ⟨f a, ?_⟩
    simp only [mem_iInter]
    intro s hs
    apply subset_closure
    refine ⟨a, ?_, rfl⟩
    exact (mem_iInter₂.1 ha') s hs

/-- If `x ∈ X`, `y₁, y₂` both lie in `clusterSet f x`, and `Y` is compact Hausdorff, then `y₁ = y₂`.
This is the step where the disjoint-closure condition is used. -/
private theorem clusterSet_subsingleton {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set X} (f : A → Y) (hY : Engelking.IsCompactSpace Y)
    (H : ∀ B₁ B₂ : Set Y, IsClosed B₁ → IsClosed B₂ → Disjoint B₁ B₂ →
      Disjoint (closure (Subtype.val '' (f ⁻¹' B₁))) (closure (Subtype.val '' (f ⁻¹' B₂))))
    (x : X) {y₁ y₂ : Y} (h₁ : y₁ ∈ clusterSet f x) (h₂ : y₂ ∈ clusterSet f x) : y₁ = y₂ := by
  by_contra hne
  have := hY.2
  have := hY.1
  obtain ⟨u, hy₁u, hu, v, hy₂v, hv, huv⟩ := exists_open_nhds_disjoint_closure hne
  have hdisj := H (closure u) (closure v) isClosed_closure isClosed_closure
    huv
  -- Key step: if `x` lies outside the closure of the preimage of `B ⊇ u`, then a point of
  -- `clusterSet f x` in `u` is impossible.
  have aux : ∀ (B u : Set Y), IsOpen u → u ⊆ B → ∀ y : Y, y ∈ clusterSet f x → y ∈ u →
      x ∉ closure (Subtype.val '' (f ⁻¹' B)) → False := by
    intro B u hu' hsub y hy hyu hx
    have hUc : (closure (Subtype.val '' (f ⁻¹' B)))ᶜ ∈ 𝓝 x :=
      isOpen_compl_iff.2 isClosed_closure |>.mem_nhds hx
    have hy' := (mem_clusterSet f x y).1 hy _ hUc
    have hsub' : closure (f '' (Subtype.val ⁻¹' (closure (Subtype.val '' (f ⁻¹' B)))ᶜ))
        ⊆ uᶜ := by
      apply closure_minimal _ hu'.isClosed_compl
      rintro _ ⟨a, ha, rfl⟩ hfa
      exact ha (subset_closure ⟨a, hsub hfa, rfl⟩)
    exact hsub' hy' hyu
  by_cases hx : x ∈ closure (Subtype.val '' (f ⁻¹' closure u))
  · have hx' := Set.disjoint_left.1 hdisj hx
    exact aux (closure v) v hv subset_closure y₂ h₂ hy₂v hx'
  · exact aux (closure u) u hu subset_closure y₁ h₁ hy₁u hx

/-- Engelking 3.2.1. Let `A` be a dense subspace of `X` and `f : A → Y` a continuous map into a
compact space `Y`. Then `f` is continuously extendable over `X` if and only if, for every pair of
disjoint closed subsets `B₁, B₂` of `Y`, the preimages `f⁻¹(B₁)` and `f⁻¹(B₂)` have disjoint closures
in `X`. -/
theorem isContinuouslyExtendable_iff_disjoint_closures_preimage
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f)
    (hY : Engelking.IsCompactSpace Y) :
    Engelking.IsContinuouslyExtendable A f ↔
      ∀ B₁ B₂ : Set Y, IsClosed B₁ → IsClosed B₂ → Disjoint B₁ B₂ →
        Disjoint (closure (Subtype.val '' (f ⁻¹' B₁))) (closure (Subtype.val '' (f ⁻¹' B₂))) := by
  -- Continuity of `f` is not needed for this equivalence; referenced only to keep the signature.
  have _hfCont : Continuous f := hf
  constructor
  · rintro ⟨F, hF, hFf⟩ B₁ B₂ h₁ h₂ hdis
    have hval : ∀ B : Set Y, IsClosed B →
        closure (Subtype.val '' (f ⁻¹' B)) ⊆ F ⁻¹' B := by
      intro B hB
      apply closure_minimal _ (hB.preimage hF)
      rintro _ ⟨a, ha, rfl⟩
      have hFa : F a = f a := congrFun hFf a
      show F a ∈ B
      rw [hFa]
      exact ha
    exact Disjoint.mono (hval B₁ h₁) (hval B₂ h₂) (hdis.preimage F)
  · intro H
    have hsing : ∀ x : X, ∃! y : Y, y ∈ clusterSet f x := by
      intro x
      obtain ⟨y₀, hy₀⟩ := clusterSet_nonempty hA f hY x
      exact ⟨y₀, hy₀, fun y hy => clusterSet_subsingleton f hY H x hy hy₀⟩
    choose F hF hu using hsing
    refine ⟨F, ?_, ?_⟩
    · -- Continuity: use the finite reduction of Lemma 3.1.5 in the compact space `Y`.
      refine continuous_iff_continuousAt.2 fun x => ?_
      show Filter.Tendsto F (𝓝 x) (𝓝 (F x))
      rw [tendsto_nhds]
      intro V hV hFxV
      have hsub : (⋂ s : {s : Set X // s ∈ 𝓝 x},
          closure (f '' (Subtype.val ⁻¹' s.1))) ⊆ V := by
        intro y hy
        have hyc : y ∈ clusterSet f x := hy
        have := hu x y hyc
        rw [this]
        exact hFxV
      obtain ⟨T, hT⟩ := Engelking.exists_finset_iInter_subset_of_compactSpace (X := Y) hV hY
        (fun s : {s : Set X // s ∈ 𝓝 x} => closure (f '' (Subtype.val ⁻¹' s.1)))
        (fun s => isClosed_closure) hsub
      have hW : (⋂ s ∈ T, s.1) ∈ 𝓝 x := (Filter.biInter_finset_mem T).2 fun s _ => s.2
      have hUx : interior (⋂ s ∈ T, s.1) ∈ 𝓝 x := interior_mem_nhds.2 hW
      have hsub2 : closure (f '' (Subtype.val ⁻¹' interior (⋂ s ∈ T, s.1))) ⊆
          ⋂ s ∈ T, closure (f '' (Subtype.val ⁻¹' s.1)) :=
        subset_iInter₂ fun s hs => closure_mono
          (image_mono (preimage_mono (interior_subset.trans (iInter₂_subset s hs))))
      filter_upwards [hUx] with z hz
      have hzU : interior (⋂ s ∈ T, s.1) ∈ 𝓝 z :=
        isOpen_interior.mem_nhds hz
      have hFz : F z ∈ closure (f '' (Subtype.val ⁻¹' interior (⋂ s ∈ T, s.1))) :=
        (mem_clusterSet f z (F z)).1 (hF z) _ hzU
      exact hT (hsub2 hFz)
    · funext a
      have hfa : f a ∈ clusterSet f (a : X) := by
        rw [mem_clusterSet]
        intro s hs
        have has : (a : X) ∈ s := mem_of_mem_nhds hs
        exact subset_closure ⟨a, has, rfl⟩
      exact (hu (a : X) (f a) hfa).symm

end Engelking

end I3_2_1

section I3_2_16

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.16. Let `S` be an inverse system of `T₁`-spaces over a nonempty directed index set,
let `X` be a compact space, and let `f_σ : X → X_σ` be a family of mappings onto that is compatible
with the bonding maps (`π^σ_ρ ∘ f_σ = f_ρ` for `ρ ≤ σ`). Then the induced limit mapping
`lim f_σ : X → lim S` is a mapping onto: it is continuous and surjective. -/
theorem limitMapFrom_continuous_and_surjective
    {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {Y : Idx → Type u} [∀ σ, TopologicalSpace (Y σ)]
    (S : InverseSystem Idx Y) (hT1 : ∀ σ, T1Space (Y σ))
    {X : Type u} [TopologicalSpace X] (hX : Engelking.IsCompactSpace X)
    (f : ∀ σ, X → Y σ) (hc : ∀ σ, Continuous (f σ)) (hs : ∀ σ, Function.Surjective (f σ))
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → S.bond σ ρ ∘ f σ = f ρ) :
    Continuous (S.limitMapFrom f hf) ∧ Function.Surjective (S.limitMapFrom f hf) := by
  refine ⟨InverseSystem.continuous_limitMapFrom S f hf hc, ?_⟩
  -- Surjectivity: for a thread `y`, the fibres `f_σ⁻¹ {y_σ}` form a directed family of
  -- non-empty compact closed sets, so by Cantor's intersection theorem their intersection
  -- contains a point `x`, which is mapped to `y`.
  obtain ⟨_, hXc⟩ := isCompactSpace_iff.1 hX
  intro y
  -- If `x` lies in the fibre over `τ` and `σ ≤ τ`, then it lies in the fibre over `σ`.
  have key : ∀ σ τ : Idx, σ ≤ τ → ∀ x : X, f τ x = y.1 τ → f σ x = y.1 σ := by
    intro σ τ h x hx
    calc f σ x = S.bond τ σ (f τ x) := (congrFun (hf τ σ h) x).symm
      _ = S.bond τ σ (y.1 τ) := by rw [hx]
      _ = y.1 σ := y.2 τ σ h
  have hcl : ∀ σ, IsClosed (f σ ⁻¹' {y.1 σ}) := fun σ => by
    have := hT1 σ
    exact isClosed_singleton.preimage (hc σ)
  have hne : ∀ σ, (f σ ⁻¹' {y.1 σ}).Nonempty := fun σ => by
    obtain ⟨x, hx⟩ := hs σ (y.1 σ)
    exact ⟨x, hx⟩
  have hdir : Directed (· ⊇ ·) (fun σ => f σ ⁻¹' {y.1 σ}) := by
    intro σ ρ
    obtain ⟨τ, hστ, hρτ⟩ := S.directed σ ρ
    refine ⟨τ, ?_, ?_⟩
    · intro x hx
      exact key σ τ hστ x hx
    · intro x hx
      exact key ρ τ hρτ x hx
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun σ => f σ ⁻¹' {y.1 σ}) hdir hne (fun σ => (hcl σ).isCompact) hcl
  refine ⟨x, Subtype.ext (funext fun σ => ?_)⟩
  have h1 : f σ x ∈ ({y.1 σ} : Set (Y σ)) := Set.mem_iInter.1 hx σ
  exact Set.mem_singleton_iff.1 h1

end Engelking

end I3_2_16

section I3_2_18

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.18 (Dini's theorem). If `X` is a compact space and `f : ℕ → X → ℝ` is a sequence of
continuous real-valued functions which is pointwise nondecreasing, and `g : X → ℝ` is the pointwise
limit of this sequence, then the sequence converges to `g` uniformly on `X`.
Indices start at `0`, following the glossary convention for sequences. -/
theorem isUniformLimit_of_monotone_of_tendsto_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    (f : ℕ → X → ℝ) (hf : ∀ i, Continuous (f i))
    (hmono : ∀ i x, f i x ≤ f (i + 1) x)
    (g : X → ℝ) (hgc : Continuous g) (hg : ∀ x, Filter.Tendsto (fun i => f i x) Filter.atTop (𝓝 (g x))) :
    IsUniformLimit f g := by
  -- For fixed `ε > 0`, the sets `U i = {x | g x - ε < f i x}` are open (continuity of `g` and `f i`),
  -- increase with `i` (monotonicity of `f`), and cover `X` (pointwise convergence). Compactness
  -- gives one `k` with `U k = X`, and then the bound holds from `k` on.
  unfold IsUniformLimit
  intro ε hε
  have hcu : IsCompact (Set.univ : Set X) := @isCompact_univ X _ hX.2
  have hmon : ∀ x, Monotone (fun i => f i x) := fun x => monotone_nat_of_le_succ (fun i => hmono i x)
  let U : ℕ → Set X := fun i => {x | g x - ε < f i x}
  have hUo : ∀ i, IsOpen (U i) := fun i => isOpen_lt (hgc.sub continuous_const) (hf i)
  have hUm : Monotone U := by
    intro i j hij x hx
    exact lt_of_lt_of_le hx (hmon x hij)
  have hcov : (Set.univ : Set X) ⊆ ⋃ i, U i := by
    intro x _
    have hev : ∀ᶠ i in Filter.atTop, f i x ∈ Set.Ioi (g x - ε) :=
      (hg x).eventually (Ioi_mem_nhds (show g x - ε < g x by linarith))
    obtain ⟨i, hi⟩ := hev.exists
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨k, hk⟩ := hcu.elim_directed_cover U hUo hcov hUm.directed_le
  refine ⟨k, fun x i hi => ?_⟩
  have h1 : g x - ε < f k x := hk (Set.mem_univ x)
  have h2 : f i x ≤ g x :=
    ge_of_tendsto (hg x) (Filter.eventually_atTop.2 ⟨i, fun j hj => hmon x hj⟩)
  have h3 : f k x ≤ f i x := hmon x hi
  rw [abs_lt]
  constructor <;> linarith

end Engelking

end I3_2_18

section I3_2_19

open Set Topology
namespace Engelking

universe u

/-- The recursively defined polynomials `w_i` of the book: `w_0 = 0` (this is the book's `w_1`)
and `w_{i+1} = w_i + (1/2) (X - w_i^2)`. -/
private noncomputable def wSeq : ℕ → Polynomial ℝ
  | 0 => 0
  | i + 1 => wSeq i + Polynomial.C (1 / 2 : ℝ) * (Polynomial.X - wSeq i ^ 2)

private lemma wSeq_eval_zero (t : ℝ) : (wSeq 0).eval t = 0 := by
  simp [wSeq]

private lemma wSeq_eval_succ (i : ℕ) (t : ℝ) :
    (wSeq (i + 1)).eval t = (wSeq i).eval t + (t - ((wSeq i).eval t) ^ 2) / 2 := by
  simp only [wSeq, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
    Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_pow]
  ring

/-- Induction for `0 ≤ w_i(t) ≤ √t` on `[0, 1]`. -/
private lemma wSeq_bounds (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (i : ℕ) :
    0 ≤ (wSeq i).eval t ∧ (wSeq i).eval t ≤ Real.sqrt t := by
  induction i with
  | zero => simp [wSeq_eval_zero, Real.sqrt_nonneg]
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    rw [wSeq_eval_succ]
    have hs : Real.sqrt t ^ 2 = t := Real.sq_sqrt ht0
    have hs0 : 0 ≤ Real.sqrt t := Real.sqrt_nonneg t
    have hs1 : Real.sqrt t ≤ 1 := by nlinarith
    constructor
    · nlinarith [mul_nonneg (sub_nonneg.2 h1) (add_nonneg h0 hs0)]
    · nlinarith [mul_nonneg (sub_nonneg.2 h1)
        (show (0 : ℝ) ≤ 2 - (Real.sqrt t + (wSeq n).eval t) by linarith)]

/-- The sequence `w_i` is pointwise nondecreasing on `[0, 1]`. -/
private lemma wSeq_mono (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (i : ℕ) :
    (wSeq i).eval t ≤ (wSeq (i + 1)).eval t := by
  obtain ⟨h0, h1⟩ := wSeq_bounds t ht0 ht1 i
  have hs : Real.sqrt t ^ 2 = t := Real.sq_sqrt ht0
  rw [wSeq_eval_succ]
  nlinarith [mul_nonneg (sub_nonneg.2 h1) (add_nonneg h0 (Real.sqrt_nonneg t))]

/-- For `t ∈ [0, 1]` the sequence `w_i(t)` converges to `√t`. -/
private lemma wSeq_tendsto (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    Filter.Tendsto (fun i => (wSeq i).eval t) Filter.atTop (𝓝 (Real.sqrt t)) := by
  have hmono : Monotone (fun i => (wSeq i).eval t) :=
    monotone_nat_of_le_succ (wSeq_mono t ht0 ht1)
  have hbdd : BddAbove (Set.range fun i => (wSeq i).eval t) :=
    ⟨Real.sqrt t, by rintro _ ⟨i, rfl⟩; exact (wSeq_bounds t ht0 ht1 i).2⟩
  obtain ⟨L, hL⟩ : ∃ L, Filter.Tendsto (fun i => (wSeq i).eval t) Filter.atTop (𝓝 L) :=
    ⟨_, tendsto_atTop_ciSup hmono hbdd⟩
  have hL0 : 0 ≤ L :=
    ge_of_tendsto hL (Filter.Eventually.of_forall fun i => (wSeq_bounds t ht0 ht1 i).1)
  have hsucc : Filter.Tendsto (fun i => (wSeq (i + 1)).eval t) Filter.atTop (𝓝 L) :=
    (Filter.tendsto_add_atTop_iff_nat 1).2 hL
  have hfun : (fun i => (wSeq (i + 1)).eval t) =
      fun i => (wSeq i).eval t + (t - ((wSeq i).eval t) ^ 2) / 2 :=
    funext fun i => wSeq_eval_succ i t
  have h2 : Filter.Tendsto (fun i => (wSeq (i + 1)).eval t) Filter.atTop
      (𝓝 (L + (t - L ^ 2) / 2)) := by
    rw [hfun]
    exact hL.add ((tendsto_const_nhds.sub (hL.pow 2)).div_const 2)
  have hLeq : L = L + (t - L ^ 2) / 2 := tendsto_nhds_unique hsucc h2
  have hsq : L ^ 2 = t := by linarith
  have hsqrt : Real.sqrt t = L := by
    rw [← hsq, Real.sqrt_sq hL0]
  rw [hsqrt]
  exact hL

/-- Engelking 3.2.19. There is a sequence of real polynomials, indexed by the natural numbers,
whose evaluations on the closed unit interval `I` converge uniformly to the square-root function
`t ↦ √t` on `I`. -/
theorem exists_polynomial_seq_isUniformLimit_sqrt_on_unitInterval :
    ∃ w : ℕ → Polynomial ℝ,
      IsUniformLimit (fun i (t : unitInterval) => (w i).eval (t : ℝ))
        (fun t : unitInterval => Real.sqrt (t : ℝ)) := by
  refine ⟨wSeq, ?_⟩
  refine isUniformLimit_of_monotone_of_tendsto_of_isCompactSpace (X := unitInterval)
    ⟨inferInstance, inferInstance⟩
    (fun i (t : unitInterval) => (wSeq i).eval (t : ℝ)) ?_ ?_ (fun t : unitInterval => Real.sqrt (t : ℝ))
    (Real.continuous_sqrt.comp continuous_subtypeVal) ?_
  · intro i
    exact (Polynomial.continuous _).comp continuous_subtypeVal
  · intro i x
    exact wSeq_mono x.1 x.2.1 x.2.2 i
  · intro x
    exact wSeq_tendsto x.1 x.2.1 x.2.2

end Engelking

end I3_2_19

section I3_2_20

open Set Topology
namespace Engelking

/-- Evaluating a real polynomial at a member of `P` stays in `P`: constants lie in `P`, and `P` is
closed under sums and products. -/
private lemma poly_eval_mem {X : Type*} [TopologicalSpace X] {P : Set (X → ℝ)}
    (hP : IsRingOfFunctions P) (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    {G : X → ℝ} (hG : G ∈ P) (p : Polynomial ℝ) :
    (fun x => p.eval (G x)) ∈ P := by
  induction p using Polynomial.induction_on with
  | C a => simpa using hconst a
  | add p q hp hq =>
    have e : (fun x => (p + q).eval (G x)) = (fun x => p.eval (G x)) + (fun x => q.eval (G x)) := by
      funext x
      simp
    rw [e]
    exact hP.add_mem hp hq
  | monomial n a ih =>
    have e : (fun x => (Polynomial.C a * Polynomial.X ^ (n + 1)).eval (G x)) =
        (fun x => (Polynomial.C a * Polynomial.X ^ n).eval (G x)) * G := by
      funext x
      simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X,
        Pi.mul_apply]
      ring
    rw [e]
    exact hP.mul_mem ih hG

/-- If `g ∈ P` takes values in `[-1, 1]`, then `|g| ∈ P`. This uses the polynomial approximations
of the square root on the unit interval, applied to `g · g`. -/
private lemma abs_mem_of_abs_le_one {X : Type*} [TopologicalSpace X] {P : Set (X → ℝ)}
    (hP : IsRingOfFunctions P) (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    (hclosed : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P)
    {g : X → ℝ} (hg : g ∈ P) (hb : ∀ x, |g x| ≤ 1) :
    (fun x => |g x|) ∈ P := by
  obtain ⟨w, hw⟩ := exists_polynomial_seq_isUniformLimit_sqrt_on_unitInterval
  have hG : (fun x => g x * g x) ∈ P := hP.mul_mem hg hg
  have hsq : ∀ x, 0 ≤ g x * g x ∧ g x * g x ≤ 1 := fun x =>
    ⟨mul_self_nonneg _, by nlinarith [abs_nonneg (g x), hb x, abs_mul_abs_self (g x)]⟩
  have hlim : IsUniformLimit (fun i x => (w i).eval (g x * g x)) (fun x => |g x|) := by
    intro ε hε
    obtain ⟨k, hk⟩ := hw ε hε
    refine ⟨k, fun x i hi => ?_⟩
    have h := hk ⟨g x * g x, (hsq x).1, (hsq x).2⟩ i hi
    simp only [Real.sqrt_mul_self_eq_abs] at h
    exact h
  exact hclosed (fun i x => (w i).eval (g x * g x)) (fun x => |g x|)
    (fun i => poly_eval_mem hP hconst hG (w i)) hlim

/-- If `g ∈ P` is bounded, then `|g| ∈ P`. We rescale `g` into `[-1, 1]` using a constant. -/
private lemma abs_mem_of_bdd {X : Type*} [TopologicalSpace X] {P : Set (X → ℝ)}
    (hP : IsRingOfFunctions P) (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    (hclosed : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P)
    {g : X → ℝ} (hg : g ∈ P) (hbdd : IsBoundedFunction g) :
    (fun x => |g x|) ∈ P := by
  obtain ⟨c, hcpos, hc⟩ : ∃ c : ℝ, 0 < c ∧ ∀ x, |g x| < c := by
    obtain ⟨hA, hB⟩ := isBoundedFunction_iff.1 hbdd
    obtain ⟨a, ha⟩ := hA
    obtain ⟨b, hb⟩ := hB
    refine ⟨|a| + |b| + 1, by positivity, fun x => ?_⟩
    have h1 : b ≤ g x := hb ⟨x, rfl⟩
    have h2 : g x ≤ a := ha ⟨x, rfl⟩
    rw [abs_lt]
    constructor
    · linarith [neg_abs_le b, abs_nonneg a]
    · linarith [le_abs_self a, abs_nonneg b]
  have hh : (fun x => c⁻¹ * g x) ∈ P := hP.mul_mem (hconst c⁻¹) hg
  have hb1 : ∀ x, |c⁻¹ * g x| ≤ 1 := fun x => by
    rw [abs_mul, abs_of_pos (inv_pos.2 hcpos), inv_mul_le_iff₀ hcpos]
    linarith [hc x]
  have hA1 := abs_mem_of_abs_le_one hP hconst hclosed hh hb1
  have e : (fun x => |g x|) = (fun _ : X => c) * (fun x => |c⁻¹ * g x|) := by
    funext x
    simp only [Pi.mul_apply, abs_mul, abs_of_pos (inv_pos.2 hcpos)]
    rw [← mul_assoc, mul_inv_cancel₀ hcpos.ne', one_mul]
  rw [e]
  exact hP.mul_mem (hconst c) hA1

/-- Engelking 3.2.20 (maximum). Let `P` be a ring of continuous bounded real-valued functions on a
space `X`, containing all constant functions and closed under uniform limits of sequences from `P`.
Then for `f, g ∈ P` the pointwise maximum of `f` and `g` lies in `P`. -/
theorem max_mem_of_isRingOfFunctions_bounded_const_closed {X : Type*} [TopologicalSpace X]
    {P : Set (X → ℝ)} (hP : IsRingOfFunctions P) (hbdd : ∀ φ ∈ P, IsBoundedFunction φ)
    (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    (hclosed : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P)
    {f g : X → ℝ} (hf : f ∈ P) (hg : g ∈ P) :
    (fun x => max (f x) (g x)) ∈ P := by
  have habs : (fun x => |(f - g) x|) ∈ P :=
    abs_mem_of_bdd hP hconst hclosed (hP.sub_mem hf hg) (hbdd _ (hP.sub_mem hf hg))
  have hsum : (fun x => f x + g x + |(f - g) x|) ∈ P :=
    hP.add_mem (hP.add_mem hf hg) habs
  have key := hP.mul_mem (hconst (1 / 2)) hsum
  have e : (fun x => max (f x) (g x)) =
      (fun _ : X => (1 / 2 : ℝ)) * (fun x => f x + g x + |(f - g) x|) := by
    funext x
    simp only [Pi.mul_apply, Pi.sub_apply]
    rcases le_total (f x) (g x) with h | h
    · rw [abs_of_nonpos (sub_nonpos.2 h), max_eq_right h]
      ring
    · rw [abs_of_nonneg (sub_nonneg.2 h), max_eq_left h]
      ring
  rw [e]
  exact key

/-- Engelking 3.2.20 (minimum). Under the same hypotheses as the maximum statement, the pointwise
minimum of two members `f, g ∈ P` lies in `P`. -/
theorem min_mem_of_isRingOfFunctions_bounded_const_closed {X : Type*} [TopologicalSpace X]
    {P : Set (X → ℝ)} (hP : IsRingOfFunctions P) (hbdd : ∀ φ ∈ P, IsBoundedFunction φ)
    (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    (hclosed : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P)
    {f g : X → ℝ} (hf : f ∈ P) (hg : g ∈ P) :
    (fun x => min (f x) (g x)) ∈ P := by
  have habs : (fun x => |(f - g) x|) ∈ P :=
    abs_mem_of_bdd hP hconst hclosed (hP.sub_mem hf hg) (hbdd _ (hP.sub_mem hf hg))
  have hdiff : (fun x => f x + g x - |(f - g) x|) ∈ P :=
    hP.sub_mem (hP.add_mem hf hg) habs
  have key := hP.mul_mem (hconst (1 / 2)) hdiff
  have e : (fun x => min (f x) (g x)) =
      (fun _ : X => (1 / 2 : ℝ)) * (fun x => f x + g x - |(f - g) x|) := by
    funext x
    simp only [Pi.mul_apply, Pi.sub_apply]
    rcases le_total (f x) (g x) with h | h
    · rw [abs_of_nonpos (sub_nonpos.2 h), min_eq_left h]
      ring
    · rw [abs_of_nonneg (sub_nonneg.2 h), min_eq_right h]
      ring
  rw [e]
  exact key

end Engelking

end I3_2_20

section I3_2_21

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.21 (Stone-Weierstrass). Let `X` be a compact space and `P ⊂ ℝ^X` a ring of
continuous real-valued functions on `X` that contains all constant functions, separates points, and
is closed in `ℝ^X` with the topology of uniform convergence. Then `P` is the whole ring of
continuous real-valued functions on `X`. -/
theorem eq_continuous_of_isRingOfFunctions_const_separates_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {P : Set (X → ℝ)} (hP : IsRingOfFunctions P)
    (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P) (hsep : Set.SeparatesPoints P)
    (hclosed : IsClosed[uniformTopologyFun X] P) :
    P = {f : X → ℝ | Continuous f} := by
  have : CompactSpace X := hX.2
  -- `P` is closed under uniform limits of sequences from `P`.
  have hcl : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P := by
    intro fi h hfi hlim
    have hmem : h ∈ uniformClosureFun P := ⟨fi, hfi, hlim⟩
    rw [isClosed_uniformTopologyFun_iff.1 hclosed] at hmem
    exact hmem
  -- Continuous functions on a compact space are bounded.
  have hbdd : ∀ φ ∈ P, IsBoundedFunction φ := by
    intro φ hφ
    have hc : Continuous φ := hP.continuous hφ
    have hK : IsCompact (φ '' univ) := isCompact_univ.image hc
    rw [Set.image_univ] at hK
    exact isBoundedFunction_iff.2 ⟨hK.bddAbove, hK.bddBelow⟩
  -- Pointwise lattice operations stay in `P`.
  have hmeet : ∀ u ∈ P, ∀ v ∈ P, u ⊓ v ∈ P := by
    intro u hu v hv
    have h := min_mem_of_isRingOfFunctions_bounded_const_closed hP hbdd hconst hcl hu hv
    exact h
  have hjoin : ∀ u ∈ P, ∀ v ∈ P, u ⊔ v ∈ P := by
    intro u hu v hv
    have h := max_mem_of_isRingOfFunctions_bounded_const_closed hP hbdd hconst hcl hu hv
    exact h
  ext f
  show f ∈ P ↔ Continuous f
  constructor
  · intro hfP
    exact hP.continuous hfP
  intro hfc
  -- For `a, b` there is `k ∈ P` with `k a = f a` and `k b = f b`.
  have hpair : ∀ a b : X, ∃ k ∈ P, k a = f a ∧ k b = f b := by
    intro a b
    by_cases hab : a = b
    · subst hab
      exact ⟨fun _ => f a, hconst (f a), rfl, rfl⟩
    · obtain ⟨h, hhP, hne⟩ := hsep hab
      have hd : h b - h a ≠ 0 := sub_ne_zero.2 (Ne.symm hne)
      refine ⟨fun x => (f b - f a) * ((h b - h a)⁻¹ * (h x - h a)) + f a, ?_, ?_, ?_⟩
      · exact hP.add_mem (hP.mul_mem (hconst _) (hP.mul_mem (hconst _) (hP.sub_mem hhP (hconst _))))
          (hconst _)
      · simp
      · show (f b - f a) * ((h b - h a)⁻¹ * (h b - h a)) + f a = f b
        rw [inv_mul_cancel₀ hd]
        ring
  choose K hKP hKa hKb using hpair
  -- Approximation with error `ε`.
  have hkey : ∀ ε : ℝ, 0 < ε → ∃ g ∈ P, ∀ x, |f x - g x| < ε := by
    intro ε hε
    rcases isEmpty_or_nonempty X with hXe | hXne
    · exact ⟨fun _ => 0, hconst 0, fun x => isEmptyElim x⟩
    -- Step one: for each `b`, a function `g_b ∈ P` below `f + ε` everywhere and above `f - ε`
    -- on a neighbourhood `V` of `b`.
    have hb : ∀ b : X, ∃ g ∈ P, ∃ V : Set X, IsOpen V ∧ b ∈ V ∧ (∀ x, g x < f x + ε) ∧
        ∀ x ∈ V, f x - ε < g x := by
      intro b
      have hUmem : ∀ a ∈ (univ : Set X), {x | K a b x < f x + ε} ∈ 𝓝 a := fun a _ =>
        (isOpen_lt (hP.continuous (hKP a b)) (hfc.add continuous_const)).mem_nhds
          (by simp [hKa a b, hε])
      obtain ⟨T, -, hcover⟩ := isCompact_univ.elim_nhds_subcover _ hUmem
      obtain ⟨x0⟩ := hXne
      obtain ⟨a0, ha0, -⟩ := mem_iUnion₂.1 (hcover (mem_univ x0))
      have hTne : T.Nonempty := ⟨a0, ha0⟩
      obtain ⟨V, hVdef⟩ : ∃ V : Set X, V = ⋂ a ∈ T, {x | f x - ε < K a b x} := ⟨_, rfl⟩
      have hVopen : IsOpen V := by
        rw [hVdef]
        exact isOpen_biInter_finset fun a _ =>
          isOpen_lt (hfc.sub continuous_const) (hP.continuous (hKP a b))
      have hbV : b ∈ V := by
        rw [hVdef]
        simp only [mem_iInter, Set.mem_ofPred_eq]
        intro a _
        simp [hKb a b, hε]
      refine ⟨T.inf' hTne (fun a => K a b), ?_, V, hVopen, hbV, ?_, ?_⟩
      · exact Finset.inf'_mem P hmeet T hTne (fun a => K a b) (fun a _ => hKP a b)
      · intro x
        obtain ⟨a, ha, hlt⟩ := mem_iUnion₂.1 (hcover (mem_univ x))
        have hle : (T.inf' hTne (fun a => K a b)) x ≤ K a b x := by
          rw [Finset.inf'_apply]
          exact Finset.inf'_le (fun a => K a b x) ha
        exact lt_of_le_of_lt hle hlt
      · intro x hx
        rw [hVdef] at hx
        simp only [mem_iInter, Set.mem_ofPred_eq] at hx
        rw [Finset.inf'_apply, Finset.lt_inf'_iff]
        intro a ha
        exact hx a ha
    -- Step two: a finite subcover of the open cover `{V b}` gives the approximating function,
    -- as the pointwise maximum of finitely many `g_b`.
    choose G hGP V hVopen hbV hGup hGlow using hb
    obtain ⟨S, -, hScover⟩ :=
      isCompact_univ.elim_nhds_subcover V (fun b _ => (hVopen b).mem_nhds (hbV b))
    obtain ⟨x0⟩ := hXne
    obtain ⟨b0, hb0, -⟩ := mem_iUnion₂.1 (hScover (mem_univ x0))
    have hSne : S.Nonempty := ⟨b0, hb0⟩
    refine ⟨S.sup' hSne G, Finset.sup'_mem P hjoin S hSne G (fun b _ => hGP b), ?_⟩
    intro x
    obtain ⟨b, hb', hxb⟩ := mem_iUnion₂.1 (hScover (mem_univ x))
    have h1 : f x - ε < (S.sup' hSne G) x := by
      rw [Finset.sup'_apply]
      exact lt_of_lt_of_le (hGlow b x hxb) (Finset.le_sup' (fun b => G b x) hb')
    have h2 : (S.sup' hSne G) x < f x + ε := by
      rw [Finset.sup'_apply, Finset.sup'_lt_iff hSne]
      intro b' _
      exact hGup b' x
    rw [abs_sub_lt_iff]
    constructor <;> linarith
  have hmem : f ∈ uniformClosureFun P := mem_uniformClosureFun_iff.2 hkey
  rw [isClosed_uniformTopologyFun_iff.1 hclosed] at hmem
  exact hmem

end Engelking

end I3_2_21

section I3_2_22

open Set Topology
namespace Engelking

universe u

/-! Local definitions for Engelking 3.2.22 (none of these is in the glossary). -/

-- LOCAL DEF
/-- Engelking 3.2.22: the continuous real functions on `ℝ` that are constant outside some closed
bounded interval `[a, b]`. -/
def constantBeyondIntervalFuns : Set (ℝ → ℝ) :=
  {f | Continuous f ∧ ∃ a b c : ℝ, ∀ x : ℝ, x ∉ Icc a b → f x = c}

-- LOCAL DEF
/-- Engelking 3.2.22: the ring `P` of the example, namely the closure of
`constantBeyondIntervalFuns` in `ℝ^ℝ` with the topology of uniform convergence (the book's
formula for closures, bridged in S2_6 as `uniformClosureFun`). -/
def stoneWeierstrassExampleRing : Set (ℝ → ℝ) :=
  uniformClosureFun constantBeyondIntervalFuns

-- LOCAL DEF
/-- Engelking 3.2.22: a space `X` *satisfies the Stone-Weierstrass theorem* if the conclusion of
Theorem 3.2.21 holds on `X` for every ring of continuous real functions on `X` containing the
constants, separating points and closed in `ℝ^X` (uniform topology). -/
def SatisfiesStoneWeierstrass (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ P : Set (X → ℝ), IsRingOfFunctions P → (∀ c : ℝ, (fun _ : X => c) ∈ P) →
    Set.SeparatesPoints P → uniformClosureFun P = P →
    P = {f : X → ℝ | Continuous f}

/-! ## Helper facts -/

/-- Membership in `constantBeyondIntervalFuns`, unfolded. -/
private theorem mem_constantBeyondIntervalFuns {f : ℝ → ℝ} :
    f ∈ constantBeyondIntervalFuns ↔
      Continuous f ∧ ∃ a b c : ℝ, ∀ x : ℝ, x ∉ Icc a b → f x = c :=
  Iff.rfl

/-- A continuous function on `ℝ` that is constant outside a compact interval is bounded. -/
private theorem bdd_of_mem_constantBeyondIntervalFuns {f : ℝ → ℝ}
    (hf : f ∈ constantBeyondIntervalFuns) : ∃ M : ℝ, ∀ x, |f x| ≤ M := by
  rw [mem_constantBeyondIntervalFuns] at hf
  obtain ⟨hc, a, b, c, hK⟩ := hf
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := a) (b := b)).exists_bound_of_continuousOn hc.continuousOn
  refine ⟨max C |c|, fun x => ?_⟩
  by_cases hx : x ∈ Icc a b
  · have h := hC x hx
    rw [Real.norm_eq_abs] at h
    exact h.trans (le_max_left _ _)
  · rw [hK x hx]
    exact le_max_right _ _

/-- The class `constantBeyondIntervalFuns` is closed under sum, difference and product. -/
private theorem constantBeyondIntervalFuns_ring {f g : ℝ → ℝ}
    (hf : f ∈ constantBeyondIntervalFuns) (hg : g ∈ constantBeyondIntervalFuns) :
    f + g ∈ constantBeyondIntervalFuns ∧ f - g ∈ constantBeyondIntervalFuns ∧
      f * g ∈ constantBeyondIntervalFuns := by
  rw [mem_constantBeyondIntervalFuns] at hf hg
  obtain ⟨hfc, a, b, c, hfK⟩ := hf
  obtain ⟨hgc, a', b', d, hgK⟩ := hg
  have key : ∀ x, x ∉ Icc (min a a') (max b b') → x ∉ Icc a b ∧ x ∉ Icc a' b' := by
    intro x hx
    refine ⟨fun h => hx ⟨?_, ?_⟩, fun h => hx ⟨?_, ?_⟩⟩
    · exact (min_le_left a a').trans h.1
    · exact h.2.trans (le_max_left b b')
    · exact (min_le_right a a').trans h.1
    · exact h.2.trans (le_max_right b b')
  refine ⟨?_, ?_, ?_⟩
  · rw [mem_constantBeyondIntervalFuns]
    refine ⟨hfc.add hgc, min a a', max b b', c + d, fun x hx => ?_⟩
    show f x + g x = c + d
    rw [hfK x (key x hx).1, hgK x (key x hx).2]
  · rw [mem_constantBeyondIntervalFuns]
    refine ⟨hfc.sub hgc, min a a', max b b', c - d, fun x hx => ?_⟩
    show f x - g x = c - d
    rw [hfK x (key x hx).1, hgK x (key x hx).2]
  · rw [mem_constantBeyondIntervalFuns]
    refine ⟨hfc.mul hgc, min a a', max b b', c * d, fun x hx => ?_⟩
    show f x * g x = c * d
    rw [hfK x (key x hx).1, hgK x (key x hx).2]

/-- A continuous-approximation criterion: a function uniformly approximable by continuous functions
is continuous. -/
private theorem continuous_of_approx {f : ℝ → ℝ}
    (h : ∀ ε : ℝ, 0 < ε → ∃ g : ℝ → ℝ, Continuous g ∧ ∀ x, |f x - g x| < ε) :
    Continuous f := by
  rw [Metric.continuous_iff]
  intro b ε hε
  obtain ⟨g, hg, hfg⟩ := h (ε / 3) (by linarith)
  obtain ⟨δ, hδ, hgδ⟩ := Metric.continuous_iff.1 hg b (ε / 3) (by linarith)
  refine ⟨δ, hδ, fun a ha => ?_⟩
  have h1 := hgδ a ha
  rw [Real.dist_eq] at h1 ⊢
  have h2 := hfg a
  have h3 := hfg b
  have key : |f a - f b| ≤ |f a - g a| + |g a - g b| + |g b - f b| := by
    rw [show f a - f b = (f a - g a) + (g a - g b) + (g b - f b) by ring]
    exact (abs_add_le _ _).trans (by gcongr; exact abs_add_le _ _)
  rw [abs_sub_comm (g b) (f b)] at key
  linarith

/-- Elements of the uniform closure of `A` are bounded when the elements of `A` are. -/
private theorem bdd_of_uniformClosureFun {A : Set (ℝ → ℝ)} {f : ℝ → ℝ}
    (hf : f ∈ uniformClosureFun A) (hA : ∀ g ∈ A, ∃ M : ℝ, ∀ x, |g x| ≤ M) :
    ∃ M : ℝ, ∀ x, |f x| ≤ M := by
  obtain ⟨g, hg, hfg⟩ := mem_uniformClosureFun_iff.1 hf 1 one_pos
  obtain ⟨M, hM⟩ := hA g hg
  refine ⟨M + 1, fun x => ?_⟩
  have h1 := hfg x
  have h2 := hM x
  have h3 := abs_sub_abs_le_abs_sub (f x) (g x)
  linarith

/-- Closure of a ring of bounded continuous functions is again a ring of functions. -/
private theorem isRingOfFunctions_uniformClosureFun {A : Set (ℝ → ℝ)}
    (hcont : ∀ g ∈ A, Continuous g) (hbdd : ∀ g ∈ A, ∃ M : ℝ, ∀ x, |g x| ≤ M)
    (hring : ∀ f ∈ A, ∀ g ∈ A, f + g ∈ A ∧ f - g ∈ A ∧ f * g ∈ A) :
    IsRingOfFunctions (uniformClosureFun A) := by
  have hcontU : ∀ f ∈ uniformClosureFun A, Continuous f := by
    intro f hf
    refine continuous_of_approx fun ε hε => ?_
    obtain ⟨k, hk, hfk⟩ := mem_uniformClosureFun_iff.1 hf ε hε
    exact ⟨k, hcont k hk, hfk⟩
  refine ⟨hcontU, fun f hf g hg => ⟨?_, ?_, ?_⟩⟩
  · -- sum
    refine mem_uniformClosureFun_iff.2 fun ε hε => ?_
    obtain ⟨k₁, hk₁, h₁⟩ := mem_uniformClosureFun_iff.1 hf (ε / 2) (by linarith)
    obtain ⟨k₂, hk₂, h₂⟩ := mem_uniformClosureFun_iff.1 hg (ε / 2) (by linarith)
    refine ⟨k₁ + k₂, (hring k₁ hk₁ k₂ hk₂).1, fun x => ?_⟩
    have e1 := h₁ x
    have e2 := h₂ x
    simp only [Pi.add_apply]
    rw [abs_lt] at e1 e2 ⊢
    constructor <;> linarith [e1.1, e1.2, e2.1, e2.2]
  · -- difference
    refine mem_uniformClosureFun_iff.2 fun ε hε => ?_
    obtain ⟨k₁, hk₁, h₁⟩ := mem_uniformClosureFun_iff.1 hf (ε / 2) (by linarith)
    obtain ⟨k₂, hk₂, h₂⟩ := mem_uniformClosureFun_iff.1 hg (ε / 2) (by linarith)
    refine ⟨k₁ - k₂, (hring k₁ hk₁ k₂ hk₂).2.1, fun x => ?_⟩
    have e1 := h₁ x
    have e2 := h₂ x
    simp only [Pi.sub_apply]
    rw [abs_lt] at e1 e2 ⊢
    constructor <;> linarith [e1.1, e1.2, e2.1, e2.2]
  · -- product
    obtain ⟨Af, hAf⟩ := bdd_of_uniformClosureFun hf hbdd
    obtain ⟨Bg, hBg⟩ := bdd_of_uniformClosureFun hg hbdd
    have hAf0 : 0 ≤ Af := (abs_nonneg _).trans (hAf 0)
    have hBg0 : 0 ≤ Bg := (abs_nonneg _).trans (hBg 0)
    refine mem_uniformClosureFun_iff.2 fun ε hε => ?_
    have hden : 0 < Af + Bg + 2 := by linarith
    have hδpos : 0 < min 1 (ε / (Af + Bg + 2)) := lt_min one_pos (div_pos hε hden)
    set δ := min 1 (ε / (Af + Bg + 2)) with hδdef
    have hδ1 : δ ≤ 1 := min_le_left _ _
    have hδ2 : δ * (Af + Bg + 2) ≤ ε := by
      have h := min_le_right 1 (ε / (Af + Bg + 2))
      rw [← hδdef, le_div_iff₀ hden] at h
      exact h
    obtain ⟨p, hp, hfp⟩ := mem_uniformClosureFun_iff.1 hf δ hδpos
    obtain ⟨q, hq, hgq⟩ := mem_uniformClosureFun_iff.1 hg δ hδpos
    refine ⟨p * q, (hring p hp q hq).2.2, fun x => ?_⟩
    have e1 : |f x - p x| < δ := hfp x
    have e2 : |g x - q x| < δ := hgq x
    have b1 : |g x| ≤ Bg := hBg x
    have b2 : |p x| ≤ Af + 1 := by
      have h := abs_sub_abs_le_abs_sub (p x) (f x)
      rw [abs_sub_comm (p x) (f x)] at h
      have := hAf x
      linarith
    have key : f x * g x - p x * q x = (f x - p x) * g x + p x * (g x - q x) := by ring
    have tri := abs_add_le ((f x - p x) * g x) (p x * (g x - q x))
    rw [abs_mul, abs_mul] at tri
    have m1 : |f x - p x| * |g x| ≤ δ * Bg :=
      mul_le_mul e1.le b1 (abs_nonneg _) hδpos.le
    have m2 : |p x| * |g x - q x| ≤ (Af + 1) * δ :=
      mul_le_mul b2 e2.le (abs_nonneg _) (by linarith)
    show |f x * g x - p x * q x| < ε
    rw [key]
    nlinarith [hδ2, hδpos, m1, m2, tri]

/-! ## The example -/

/-- Engelking 3.2.22 (assumptions): the ring `P` of the example is a ring of continuous real
functions on `ℝ`. -/
theorem stoneWeierstrassExampleRing_isRingOfFunctions :
    IsRingOfFunctions stoneWeierstrassExampleRing :=
  isRingOfFunctions_uniformClosureFun (fun _ hg => (mem_constantBeyondIntervalFuns.1 hg).1)
    (fun _ hg => bdd_of_mem_constantBeyondIntervalFuns hg)
    (fun _ hf _ hg => constantBeyondIntervalFuns_ring hf hg)

/-- Engelking 3.2.22 (assumptions): the ring `P` of the example contains all constant functions. -/
theorem stoneWeierstrassExampleRing_const_mem (c : ℝ) :
    (fun _ : ℝ => c) ∈ stoneWeierstrassExampleRing := by
  refine subset_uniformClosureFun (mem_constantBeyondIntervalFuns.2 ⟨continuous_const, 0, 0, c,
    fun x _ => rfl⟩)

/-- Engelking 3.2.22 (assumptions): the ring `P` of the example separates points of `ℝ`. -/
theorem stoneWeierstrassExampleRing_separatesPoints :
    Set.SeparatesPoints stoneWeierstrassExampleRing := by
  intro x y hxy
  have hd : 0 < |x - y| := abs_pos.2 (sub_ne_zero.2 hxy)
  have hS : (fun t : ℝ => max 0 (1 - |t - x| / |x - y|)) ∈ constantBeyondIntervalFuns := by
    refine mem_constantBeyondIntervalFuns.2 ⟨by fun_prop, x - |x - y|, x + |x - y|, 0,
      fun t ht => ?_⟩
    show max 0 (1 - |t - x| / |x - y|) = 0
    have h' : |x - y| < |t - x| := by
      by_contra hc
      have hl := abs_le.1 (not_lt.1 hc)
      exact ht ⟨by linarith [hl.1], by linarith [hl.2]⟩
    have h1 : 1 < |t - x| / |x - y| := (one_lt_div hd).2 h'
    exact max_eq_left (by linarith)
  refine ⟨_, subset_uniformClosureFun hS, ?_⟩
  show max 0 (1 - |x - x| / |x - y|) ≠ max 0 (1 - |y - x| / |x - y|)
  have h1 : max 0 (1 - |x - x| / |x - y|) = 1 := by
    rw [sub_self, abs_zero, zero_div, sub_zero]
    exact max_eq_right zero_le_one
  have h2 : max 0 (1 - |y - x| / |x - y|) = 0 := by
    rw [abs_sub_comm y x, div_self hd.ne', sub_self]
    exact max_self 0
  rw [h1, h2]
  norm_num

/-- Engelking 3.2.22 (assumptions): the ring `P` of the example is closed in `ℝ^ℝ` with the
topology of uniform convergence. -/
theorem stoneWeierstrassExampleRing_uniformClosure :
    uniformClosureFun stoneWeierstrassExampleRing = stoneWeierstrassExampleRing :=
  uniformClosureFun_uniformClosureFun _

/-- Engelking 3.2.22: the sine function is not in the ring `P` of the example. -/
theorem sin_not_mem_stoneWeierstrassExampleRing :
    Real.sin ∉ stoneWeierstrassExampleRing := by
  intro hmem
  obtain ⟨g, hg, hsg⟩ := mem_uniformClosureFun_iff.1 hmem (1 / 2) (by norm_num)
  obtain ⟨hgc, a, b, c, hK⟩ := mem_constantBeyondIntervalFuns.1 hg
  obtain ⟨n, hn⟩ := exists_nat_gt (|a| + |b| + 4)
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have hbig : |a| + |b| + 4 < (n : ℝ) * (2 * Real.pi) := by
    nlinarith [Real.pi_gt_three, mul_nonneg hn0 (sub_nonneg.2 Real.pi_gt_three.le),
      abs_nonneg a, abs_nonneg b]
  have hsp : Real.sin (Real.pi / 2 + (n : ℝ) * (2 * Real.pi)) = 1 := by
    rw [Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two]
  have hsq : Real.sin (-(Real.pi / 2) - (n : ℝ) * (2 * Real.pi)) = -1 := by
    rw [Real.sin_sub_nat_mul_two_pi, Real.sin_neg, Real.sin_pi_div_two]
  have hp : Real.pi / 2 + (n : ℝ) * (2 * Real.pi) ∉ Icc a b := fun h => by
    have hb := h.2
    linarith [Real.pi_pos, le_abs_self b, abs_nonneg a, abs_nonneg b]
  have hq : -(Real.pi / 2) - (n : ℝ) * (2 * Real.pi) ∉ Icc a b := fun h => by
    have ha := h.1
    linarith [Real.pi_pos, neg_abs_le a, abs_nonneg a, abs_nonneg b]
  have e1 := hsg (Real.pi / 2 + (n : ℝ) * (2 * Real.pi))
  have e2 := hsg (-(Real.pi / 2) - (n : ℝ) * (2 * Real.pi))
  rw [hsp, hK _ hp] at e1
  rw [hsq, hK _ hq] at e2
  rw [abs_lt] at e1 e2
  linarith [e1.1, e1.2, e2.1, e2.2]

/-- Engelking 3.2.22: the ring `P` of the example is not the whole ring of continuous real
functions on `ℝ`, since it omits `sin`. -/
theorem stoneWeierstrassExampleRing_ne_continuous :
    stoneWeierstrassExampleRing ≠ {f : ℝ → ℝ | Continuous f} := by
  intro h
  apply sin_not_mem_stoneWeierstrassExampleRing
  rw [h]
  exact Real.continuous_sin

/-- Engelking 3.2.22: compactness cannot be dropped from Theorem 3.2.21. On `ℝ` the ring `P` of the
example satisfies the algebraic and topological hypotheses of 3.2.21 (ring of continuous functions,
constants, separation of points, closed in the uniform topology), yet `P` is not the ring of all
continuous functions. -/
theorem stoneWeierstrass_compactness_essential :
    IsRingOfFunctions stoneWeierstrassExampleRing ∧
      (∀ c : ℝ, (fun _ : ℝ => c) ∈ stoneWeierstrassExampleRing) ∧
      Set.SeparatesPoints stoneWeierstrassExampleRing ∧
      uniformClosureFun stoneWeierstrassExampleRing = stoneWeierstrassExampleRing ∧
      stoneWeierstrassExampleRing ≠ {f : ℝ → ℝ | Continuous f} :=
  ⟨stoneWeierstrassExampleRing_isRingOfFunctions, stoneWeierstrassExampleRing_const_mem,
    stoneWeierstrassExampleRing_separatesPoints, stoneWeierstrassExampleRing_uniformClosure,
    stoneWeierstrassExampleRing_ne_continuous⟩

/-- Engelking 3.2.22: the compactness assumption of Theorem 3.2.21 is essential, so the space `ℝ` of
the example must be non-compact. -/
theorem real_not_isCompactSpace : ¬ IsCompactSpace ℝ := by
  intro h
  exact not_compactSpace_iff.2 inferInstance h.2

/-! ## The cited claim (Exercise 3.2.K) -/

/-- Engelking 3.2.22 (cited from Exercise 3.2.K): a completely regular (Tychonoff) space that
satisfies the Stone-Weierstrass theorem is compact. -/
def Cited.completelyRegular_stoneWeierstrass_isCompact : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X → SatisfiesStoneWeierstrass X →
    IsCompactSpace X

end Engelking

end I3_2_22

section I3_2_8

open Set Topology

namespace Engelking

/-- Engelking 3.2.8. A subspace of Euclidean `n`-space is compact exactly when it is closed and
bounded. Here "compact" is the subspace notion (Mathlib's `IsCompact`), and "bounded" is
`IsBoundedRn` from the glossary. -/
theorem isCompact_iff_isClosed_and_isBoundedRn {n : ℕ} (A : Set (Fin n → ℝ)) :
    IsCompact A ↔ IsClosed A ∧ IsBoundedRn A := by
  constructor
  · intro hA
    refine ⟨isClosed_of_isCompact_of_t2Space hA, ?_⟩
    -- The open "cubes" `K_i^n` with `K_i = (-i, i)` cover `ℝ^n`, increase with `i`, and
    -- compactness gives a single one containing `A`.
    let K : ℕ → Set (Fin n → ℝ) := fun i => Set.pi univ (fun _ : Fin n => Ioo (-(i : ℝ)) (i : ℝ))
    have hKo : ∀ i, IsOpen (K i) := fun i => isOpen_set_pi finite_univ (fun _ _ => isOpen_Ioo)
    have hKmono : Monotone K := fun i j hij =>
      Set.pi_mono fun _ _ => Ioo_subset_Ioo (neg_le_neg (Nat.cast_le.2 hij)) (Nat.cast_le.2 hij)
    have hcover : A ⊆ ⋃ i, K i := by
      intro x _
      obtain ⟨i, hi⟩ := exists_nat_gt ‖x‖
      refine Set.mem_iUnion.2 ⟨i, Set.mem_pi.2 fun k _ => ?_⟩
      have h1 : ‖x k‖ ≤ ‖x‖ := norm_le_pi_norm x k
      rw [Real.norm_eq_abs] at h1
      exact abs_lt.1 (h1.trans_lt hi)
    obtain ⟨i, hi⟩ := hA.elim_directed_cover K hKo hcover hKmono.directed_le
    refine ⟨-(i : ℝ), i, fun x hx => Set.mem_pi.2 fun k _ => ?_⟩
    exact Ioo_subset_Icc_self (Set.mem_pi.1 (hi hx) k (Set.mem_univ k))
  · rintro ⟨hC, a, b, hab⟩
    -- A closed subset of the compact cube `[a,b]^n` (Tychonoff) is compact.
    exact (isCompact_univ_pi fun _ => isCompact_Icc).of_isClosed_subset hC hab

end Engelking

end I3_2_8

section I3_2_9

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.9. A real-valued function that is continuous on a compact space is bounded. -/
theorem isBoundedFunction_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] (hX : Engelking.IsCompactSpace X)
    (f : X → ℝ) (hf : Continuous f) :
    Engelking.IsBoundedFunction f := by
  -- The image of a compact space under a continuous map is compact, hence bounded in `ℝ`.
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  unfold IsBoundedFunction
  exact isBoundedReal_iff.2 (isCompact_range hf).isBounded

/-- Engelking 3.2.9. A real-valued continuous function on a (nonempty) compact space attains its
supremum: some point of the space is mapped to the least upper bound of the values. -/
theorem exists_eq_sSup_range_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] [Nonempty X] (hX : Engelking.IsCompactSpace X)
    (f : X → ℝ) (hf : Continuous f) :
    ∃ x : X, f x = sSup (range f) := by
  -- The range is a nonempty compact subset of `ℝ`, so its supremum belongs to it.
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  obtain ⟨x, hx⟩ := (isCompact_range hf).sSup_mem (range_nonempty f)
  exact ⟨x, hx⟩

/-- Engelking 3.2.9. A real-valued continuous function on a (nonempty) compact space attains its
infimum: some point of the space is mapped to the greatest lower bound of the values. -/
theorem exists_eq_sInf_range_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] [Nonempty X] (hX : Engelking.IsCompactSpace X)
    (f : X → ℝ) (hf : Continuous f) :
    ∃ x : X, f x = sInf (range f) := by
  -- The range is a nonempty compact subset of `ℝ`, so its infimum belongs to it.
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  obtain ⟨x, hx⟩ := (isCompact_range hf).sInf_mem (range_nonempty f)
  exact ⟨x, hx⟩

end Engelking

end I3_2_9

section I3_2_D_finite_product

open Set Topology
namespace Engelking

universe u

/-- Splitting off the first factor of a dependent product over `Fin (k + 1)`, as a homeomorphism
onto `X 0` times the product of the remaining factors. -/
private def piSplitHead {k : ℕ} (X : Fin (k + 1) → Type u) [∀ i, TopologicalSpace (X i)] :
    ((i : Fin (k + 1)) → X i) ≃ₜ X 0 × ((i : Fin k) → X i.succ) where
  toFun x := (x 0, Fin.tail x)
  invFun q := Fin.cons (α := X) q.1 q.2
  left_inv x := Fin.cons_self_tail x
  right_inv q := by simp [Fin.cons_zero, Fin.tail_cons]
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun j => continuous_apply j.succ)
  continuous_invFun := by
    refine continuous_pi fun i => ?_
    induction i using Fin.cases with
    | zero => simp only [Fin.cons_zero]; exact continuous_fst
    | succ j => simp only [Fin.cons_succ]; exact (continuous_apply j).comp continuous_snd

/-- Engelking 3.2.D.finite-product. A finite Cartesian product of compact spaces is compact.
The book remarks that this can be proved directly, and that it also follows from Kuratowski's
theorem; only the conclusion is stated here. -/
theorem isCompactSpace_pi_fin {k : ℕ} {X : Fin k → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsCompactSpace (X i)) :
    IsCompactSpace ((i : Fin k) → X i) := by
  have : ∀ i, T2Space (X i) := fun i => (isCompactSpace_iff.mp (hX i)).1
  have : ∀ i, CompactSpace (X i) := fun i => (isCompactSpace_iff.mp (hX i)).2
  exact isCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩

/-- Engelking 3.2.D.finite-product. For compact factors, the projection of a finite product
times an arbitrary space `Y` onto `Y` is a closed mapping. This is the key step of the book's
argument for the compactness of finite products. -/
theorem isClosedMapping_snd_pi {k : ℕ} {X : Fin k → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsCompactSpace (X i)) {Y : Type u} [TopologicalSpace Y] :
    IsClosedMapping (fun p : ((i : Fin k) → X i) × Y => p.2) := by
  have : ∀ i, CompactSpace (X i) := fun i => (isCompactSpace_iff.mp (hX i)).2
  rw [isClosedMapping_iff]
  exact ⟨continuous_snd, isClosedMap_snd_of_compactSpace⟩

/-- Engelking 3.2.D.finite-product. Forgetting the first compact factor is a closed mapping:
for compact factors `X 0, …, X k`, the projection of `X 0 × ⋯ × X k × Y` onto
`X 1 × ⋯ × X k × Y` (the step `p_1` in the book's proof) is closed for every space `Y`.
The book's later steps `p_2, …, p_k` have the same form at smaller arity, so this statement
(quantified over every `k`) covers each of them; the book's chain is their composition. -/
theorem isClosedMapping_tail_pi {k : ℕ} {X : Fin (k + 1) → Type u}
    [∀ i, TopologicalSpace (X i)] (hX : ∀ i, IsCompactSpace (X i))
    {Y : Type u} [TopologicalSpace Y] :
    IsClosedMapping (fun p : ((i : Fin (k + 1)) → X i) × Y => (Fin.tail p.1, p.2)) := by
  have : CompactSpace (X 0) := (isCompactSpace_iff.mp (hX 0)).2
  let H' : (((i : Fin (k + 1)) → X i) × Y) ≃ₜ X 0 × (((i : Fin k) → X i.succ) × Y) :=
    ((piSplitHead X).prodCongr (Homeomorph.refl Y)).trans (Homeomorph.prodAssoc _ _ _)
  have hfun : (fun p : ((i : Fin (k + 1)) → X i) × Y => (Fin.tail p.1, p.2)) =
      (fun q : X 0 × (((i : Fin k) → X i.succ) × Y) => q.2) ∘ H' := by
    funext p
    rfl
  rw [hfun, isClosedMapping_iff]
  exact ⟨continuous_snd.comp H'.continuous, isClosedMap_snd_of_compactSpace.comp H'.isClosedMap⟩

end Engelking

end I3_2_D_finite_product

section I3_2_D_hereditary

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.2.D.hereditary. A closed subspace of a compact space is compact
(the first half of the hereditary property of compactness, from 3.1.2). -/
theorem isCompactSpace_subtype_of_isClosed' {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (F : Set X) (hF : IsClosed F) :
    IsCompactSpace F :=
  -- Engelking 3.1.2 gives exactly this: a closed subset of a compact space is compact.
  Engelking.isCompactSpace_subtype_of_isClosed hX hF

/-- Engelking 3.2.D.hereditary. In a Hausdorff space, a compact subspace is closed
(the converse half of the hereditary property: compactness is inherited only by closed
subspaces, from 3.1.8). The ambient space is only assumed Hausdorff, as in the book. -/
theorem isClosed_of_isCompact_subset {X : Type u} [TopologicalSpace X] [T2Space X]
    (A : Set X) (hA : IsCompact A) :
    IsClosed A :=
  -- Engelking 3.1.8 gives exactly this: compact subsets of a Hausdorff space are closed.
  Engelking.isClosed_of_isCompact_of_t2Space hA

end Engelking

end I3_2_D_hereditary

section I3_2_D_weierstrass

open Set Filter Topology

namespace Engelking

universe u

/-- Every member of the algebra generated by a family `F` of functions is a polynomial with
coefficients in the reals in finitely many members of `F`. The induction runs over the generators,
constants, sums and products; sums and products are handled by concatenating the index sets. -/
private lemma exists_polyForm {X : Type*} [TopologicalSpace X] (F : Set (X → ℝ))
    (g : C(X, ℝ)) (hg : g ∈ Algebra.adjoin ℝ {h : C(X, ℝ) | (h : X → ℝ) ∈ F}) :
    ∃ (n : ℕ) (φ : Fin n → X → ℝ) (p : MvPolynomial (Fin n) ℝ),
      (∀ i, φ i ∈ F) ∧ ⇑g = fun x => MvPolynomial.eval (fun i => φ i x) p := by
  refine Algebra.adjoin_induction (p := fun (g : C(X, ℝ)) _ => ∃ (n : ℕ) (φ : Fin n → X → ℝ)
    (p : MvPolynomial (Fin n) ℝ), (∀ i, φ i ∈ F) ∧ ⇑g = fun x => MvPolynomial.eval (fun i => φ i x) p)
    ?_ ?_ ?_ ?_ hg
  · intro x hx
    exact ⟨1, fun _ => x, MvPolynomial.X 0, fun _ => hx, by funext y; simp⟩
  · intro r
    exact ⟨0, fun i => Fin.elim0 i, MvPolynomial.C r, fun i => Fin.elim0 i, by funext y; simp⟩
  · intro x y _ _ hx hy
    obtain ⟨n, φ, p, hφ, hxe⟩ := hx
    obtain ⟨m, ψ, q, hψ, hye⟩ := hy
    have hx' : ∀ z, (x : X → ℝ) z = MvPolynomial.eval (fun i => φ i z) p :=
      fun z => congrFun hxe z
    have hy' : ∀ z, (y : X → ℝ) z = MvPolynomial.eval (fun i => ψ i z) q :=
      fun z => congrFun hye z
    have e1 : ∀ z, MvPolynomial.eval (fun i => Fin.append φ ψ i z)
        (MvPolynomial.rename (Fin.castAdd m) p) = MvPolynomial.eval (fun i => φ i z) p := by
      intro z
      rw [MvPolynomial.eval_rename]
      have hc : ((fun i => Fin.append φ ψ i z) ∘ Fin.castAdd m) = fun i => φ i z := by
        funext i
        simp [Fin.append_left]
      rw [hc]
    have e2 : ∀ z, MvPolynomial.eval (fun i => Fin.append φ ψ i z)
        (MvPolynomial.rename (Fin.natAdd n) q) = MvPolynomial.eval (fun i => ψ i z) q := by
      intro z
      rw [MvPolynomial.eval_rename]
      have hc : ((fun i => Fin.append φ ψ i z) ∘ Fin.natAdd n) = fun i => ψ i z := by
        funext i
        simp [Fin.append_right]
      rw [hc]
    refine ⟨n + m, Fin.append φ ψ,
      MvPolynomial.rename (Fin.castAdd m) p + MvPolynomial.rename (Fin.natAdd n) q, ?_, ?_⟩
    · intro i
      refine Fin.addCases (fun j => ?_) (fun j => ?_) i
      · simpa [Fin.append_left] using hφ j
      · simpa [Fin.append_right] using hψ j
    · funext z
      rw [ContinuousMap.coe_add, Pi.add_apply, map_add, e1, e2, hx', hy']
  · intro x y _ _ hx hy
    obtain ⟨n, φ, p, hφ, hxe⟩ := hx
    obtain ⟨m, ψ, q, hψ, hye⟩ := hy
    have hx' : ∀ z, (x : X → ℝ) z = MvPolynomial.eval (fun i => φ i z) p :=
      fun z => congrFun hxe z
    have hy' : ∀ z, (y : X → ℝ) z = MvPolynomial.eval (fun i => ψ i z) q :=
      fun z => congrFun hye z
    have e1 : ∀ z, MvPolynomial.eval (fun i => Fin.append φ ψ i z)
        (MvPolynomial.rename (Fin.castAdd m) p) = MvPolynomial.eval (fun i => φ i z) p := by
      intro z
      rw [MvPolynomial.eval_rename]
      have hc : ((fun i => Fin.append φ ψ i z) ∘ Fin.castAdd m) = fun i => φ i z := by
        funext i
        simp [Fin.append_left]
      rw [hc]
    have e2 : ∀ z, MvPolynomial.eval (fun i => Fin.append φ ψ i z)
        (MvPolynomial.rename (Fin.natAdd n) q) = MvPolynomial.eval (fun i => ψ i z) q := by
      intro z
      rw [MvPolynomial.eval_rename]
      have hc : ((fun i => Fin.append φ ψ i z) ∘ Fin.natAdd n) = fun i => ψ i z := by
        funext i
        simp [Fin.append_right]
      rw [hc]
    refine ⟨n + m, Fin.append φ ψ,
      MvPolynomial.rename (Fin.castAdd m) p * MvPolynomial.rename (Fin.natAdd n) q, ?_, ?_⟩
    · intro i
      refine Fin.addCases (fun j => ?_) (fun j => ?_) i
      · simpa [Fin.append_left] using hφ j
      · simpa [Fin.append_right] using hψ j
    · funext z
      rw [ContinuousMap.coe_mul, Pi.mul_apply, map_mul, e1, e2, hx', hy']

/-- Engelking 3.2.D.weierstrass. Stone-Weierstrass in its approximation form: on a compact space
`X`, every continuous real-valued function is uniformly approximable, to any positive accuracy,
by polynomials in finitely many members of a fixed family of continuous functions that separates
points. The members of the family are assumed continuous, as in 3.2.21. -/
theorem exists_mvPolynomial_approx_of_separatesPoints {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (F : Set (X → ℝ)) (hF : ∀ g ∈ F, Continuous g)
    (hsep : Set.SeparatesPoints F) (f : X → ℝ) (hf : Continuous f) (ε : ℝ) (hε : 0 < ε) :
    ∃ (n : ℕ) (φ : Fin n → X → ℝ) (p : MvPolynomial (Fin n) ℝ),
      (∀ i, φ i ∈ F) ∧ ∀ x : X, |f x - MvPolynomial.eval (fun i => φ i x) p| < ε := by
  have : CompactSpace X := hX.2
  -- The subalgebra of `C(X, ℝ)` generated by `F` separates points, since `F` does.
  have hw : (Algebra.adjoin ℝ {h : C(X, ℝ) | (h : X → ℝ) ∈ F}).SeparatesPoints := by
    intro x y hxy
    obtain ⟨h, hhF, hne⟩ := hsep hxy
    exact ⟨h, ⟨⟨h, hF h hhF⟩, Algebra.subset_adjoin (show (⟨h, hF h hhF⟩ : C(X, ℝ)) ∈
      {g : C(X, ℝ) | (g : X → ℝ) ∈ F} from hhF), rfl⟩, hne⟩
  -- Stone-Weierstrass: an element of the generated algebra is close to `f` everywhere.
  obtain ⟨g, hg⟩ := ContinuousMap.exists_mem_subalgebra_near_continuous_of_separatesPoints
    (Algebra.adjoin ℝ {h : C(X, ℝ) | (h : X → ℝ) ∈ F}) hw f hf ε hε
  obtain ⟨n, φ, p, hφ, heq⟩ := exists_polyForm F g.1 g.2
  refine ⟨n, φ, p, hφ, fun x => ?_⟩
  have h1 := hg x
  rw [heq] at h1
  rw [← abs_sub_comm, ← Real.norm_eq_abs]
  exact h1

/-- Engelking 3.2.D.weierstrass. The identity function on a closed interval `J = [a, b]` (the
function `t ↦ t`) by itself separates points of `J`. -/
theorem separatesPoints_identity_closedInterval (a b : ℝ) :
    Set.SeparatesPoints ({fun t : Icc a b => (t : ℝ)} : Set (Icc a b → ℝ)) := by
  intro x y hxy
  exact ⟨fun t : Icc a b => (t : ℝ), Set.mem_singleton _, fun h => hxy (Subtype.ext h)⟩

/-- Evaluating the polynomial obtained by substituting `X` for all variables at `t` gives the
value of the multivariable polynomial at constant point `t`. -/
private lemma eval_aeval_X_eq {k : ℕ} (p : MvPolynomial (Fin k) ℝ) (t : ℝ) :
    (MvPolynomial.aeval (fun _ : Fin k => (Polynomial.X : Polynomial ℝ)) p).eval t =
      MvPolynomial.eval (fun _ => t) p := by
  induction p using MvPolynomial.induction_on with
  | C c => simp
  | add p q hp hq => simp [hp, hq]
  | mul_X p i ih => simp [ih]

/-- Engelking 3.2.D.weierstrass (classical Weierstrass theorem). Every continuous real-valued
function on a closed interval `J = [a, b]` is the uniform limit of a sequence of real polynomials
restricted to `J`. -/
theorem exists_polynomial_seq_tendstoUniformly_closedInterval (a b : ℝ)
    (f : Icc a b → ℝ) (hf : Continuous f) :
    ∃ p : ℕ → Polynomial ℝ,
      TendstoUniformly (fun (n : ℕ) (t : Icc a b) => (p n).eval (t : ℝ)) f atTop := by
  have hX : IsCompactSpace (Icc a b) := Engelking.isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hFc : ∀ g ∈ ({fun t : Icc a b => (t : ℝ)} : Set (Icc a b → ℝ)), Continuous g := by
    intro g hg
    rw [Set.mem_singleton_iff] at hg
    subst hg
    exact continuous_subtypeVal
  have key : ∀ n : ℕ, ∃ q : Polynomial ℝ, ∀ t : Icc a b,
      |f t - q.eval (t : ℝ)| < 1 / ((n : ℝ) + 1) := by
    intro n
    obtain ⟨k, φ, p, hφ, hbd⟩ := exists_mvPolynomial_approx_of_separatesPoints hX
      ({fun t : Icc a b => (t : ℝ)} : Set (Icc a b → ℝ)) hFc
      (separatesPoints_identity_closedInterval a b) f hf (1 / ((n : ℝ) + 1))
      (by positivity)
    have hφ' : ∀ i, φ i = fun t : Icc a b => (t : ℝ) := fun i => by
      have := hφ i
      rwa [Set.mem_singleton_iff] at this
    refine ⟨MvPolynomial.aeval (fun _ : Fin k => (Polynomial.X : Polynomial ℝ)) p, fun t => ?_⟩
    have h1 := hbd t
    simp only [hφ'] at h1
    rw [eval_aeval_X_eq]
    exact h1
  choose Q hQ using key
  refine ⟨Q, ?_⟩
  rw [Metric.tendstoUniformly_iff]
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  rw [Filter.eventually_atTop]
  refine ⟨N, fun n hn t => ?_⟩
  have h2 : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
    have hNn : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  rw [Real.dist_eq]
  exact lt_of_lt_of_le (hQ n t) (h2.trans hN.le)

end Engelking

end I3_2_D_weierstrass

section I3_3_2

open Set Topology

namespace Engelking

universe u

/-- A locally compact space in Engelking's sense is Hausdorff: if two distinct points could not be
separated, then, taking a neighbourhood `U` of one of them with compact Hausdorff closure, the other
point lies in that closure, and separating it from the first point inside the closure yields a
separation in the whole space. -/
private theorem t2Space_of_isLocallyCompactSpace_aux_I3_3_2 {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) : T2Space X := by
  refine (t2Space_iff X).2 fun p q hpq => ?_
  obtain ⟨U, ⟨hUo, hpU⟩, hK⟩ := hX p
  have hK' := (Engelking.isCompactSpace_iff).1 hK
  have : T2Space ↥(closure U) := hK'.1
  by_cases hqK : q ∈ closure U
  · have hpK : p ∈ closure U := subset_closure hpU
    have hne : (⟨p, hpK⟩ : ↥(closure U)) ≠ ⟨q, hqK⟩ := fun h => hpq (congrArg Subtype.val h)
    obtain ⟨G, H, hG, hH, hpG, hqH, hGH⟩ := t2_separation hne
    obtain ⟨O, hO, hOG⟩ := isOpen_induced_iff.mp hG
    obtain ⟨O', hO', hOG'⟩ := isOpen_induced_iff.mp hH
    refine ⟨O ∩ U, O', hO.inter hUo, hO', ⟨?_, hpU⟩, ?_, ?_⟩
    · have : (⟨p, hpK⟩ : ↥(closure U)) ∈ Subtype.val ⁻¹' O := by rw [hOG]; exact hpG
      exact this
    · have : (⟨q, hqK⟩ : ↥(closure U)) ∈ Subtype.val ⁻¹' O' := by rw [hOG']; exact hqH
      exact this
    · refine Set.disjoint_left.2 fun z hz1 hz2 => ?_
      have hzK : z ∈ closure U := subset_closure hz1.2
      have hzG : (⟨z, hzK⟩ : ↥(closure U)) ∈ G := by rw [← hOG]; exact hz1.1
      have hzH : (⟨z, hzK⟩ : ↥(closure U)) ∈ H := by rw [← hOG']; exact hz2
      exact Set.disjoint_left.1 hGH hzG hzH
  · refine ⟨U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl, hpU, hqK, ?_⟩
    exact Set.disjoint_left.2 fun z hz1 hz2 => hz2 (subset_closure hz1)

/-- Engelking 3.3.2. Given a locally compact space `X`, a compact subspace `A` of `X`, and an open
set `V ⊇ A`, there is an open set `U` with `A ⊆ U`, whose closure lies in `V` and is compact. -/
theorem exists_isOpen_subset_closure_subset_of_isLocallyCompactSpace_isCompactSpace
    {X : Type u} [TopologicalSpace X] (hX : IsLocallyCompactSpace X)
    {A V : Set X} (hA : IsCompactSpace ↥A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧ IsCompactSpace ↥(closure U) := by
  have : T2Space X := t2Space_of_isLocallyCompactSpace_aux_I3_3_2 hX
  have hLC : LocallyCompactSpace X := (Engelking.isLocallyCompactSpace_iff_locallyCompactSpace).1 hX
  have hAc : IsCompact A := isCompact_iff_compactSpace.2 ((Engelking.isCompactSpace_iff).1 hA).2
  obtain ⟨L, hL, hAL, hLV⟩ := exists_compact_between hAc hV hAV
  have hclU : closure (interior L) ⊆ L := closure_minimal interior_subset hL.isClosed
  have hcl : IsCompact (closure (interior L)) :=
    hL.of_isClosed_subset isClosed_closure hclU
  refine ⟨interior L, isOpen_interior, hAL, hclU.trans hLV, ?_⟩
  exact (Engelking.isCompactSpace_iff).2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcl⟩

end Engelking

end I3_3_2

section I3_3_8

open Set Topology
namespace Engelking

universe u

/-- A space that embeds into a Hausdorff subspace `K` of `X` is Hausdorff. -/
private theorem t2Space_of_isEmbedding_range_subset {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] {K : Set X} [T2Space K] {f : Y → X}
    (hf : IsEmbedding f) (hK : Set.range f ⊆ K) : T2Space Y := by
  let g : Y → K := fun y => ⟨f y, hK ⟨y, rfl⟩⟩
  have hg : IsEmbedding g := (IsEmbedding.subtypeVal.of_comp_iff).1 hf
  exact hg.t2Space

/-- Engelking 3.3.8. A subspace of a locally compact space that can be written as the intersection
of a closed set with an open set is itself locally compact. -/
theorem isLocallyCompactSpace_subspace_of_closed_inter_open
    {X : Type u} [TopologicalSpace X] (hX : Engelking.IsLocallyCompactSpace X) :
    ∀ Z : Set X, (∃ F V : Set X, IsClosed F ∧ IsOpen V ∧ Z = F ∩ V) →
      Engelking.IsLocallyCompactSpace ↥Z := by
  rintro Z ⟨F, V, hF, hV, rfl⟩
  intro z
  obtain ⟨W, ⟨hWo, hzW⟩, hK⟩ := hX z.1
  obtain ⟨hT2, hcpt⟩ := Engelking.isCompactSpace_iff.1 hK
  have : T2Space ↥(closure W) := hT2
  have : CompactSpace ↥(closure W) := hcpt
  have hKc : IsCompact (closure W) := isCompact_iff_compactSpace.2 hcpt
  have hzK : z.1 ∈ closure W := subset_closure hzW
  -- Shrink to a closed neighbourhood of `z` inside `V`, using regularity of the compact
  -- Hausdorff space `closure W`.
  have hVK : (Subtype.val ⁻¹' V : Set ↥(closure W)) ∈ nhds (⟨z.1, hzK⟩ : ↥(closure W)) :=
    (hV.preimage continuous_subtypeVal).mem_nhds z.2.2
  obtain ⟨t, htn, htc, hts⟩ := exists_mem_nhds_isClosed_subset hVK
  obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype _ _ _).1 htn
  obtain ⟨O0, hO0u, hO0o, hzO0⟩ := mem_nhds_iff.1 hu
  -- The closed set `C ⊆ V` in `X`, compact, contains a neighbourhood of `z`.
  have hCcl : IsClosed (Subtype.val '' t) :=
    (IsClosed.isClosedEmbedding_subtypeVal isClosed_closure).isClosedMap t htc
  have hCK : Subtype.val '' t ⊆ closure W := Subtype.coe_image_subset _ _
  have hCV : Subtype.val '' t ⊆ V := by
    rintro _ ⟨c, hc, rfl⟩
    exact hts hc
  have hCc : IsCompact (Subtype.val '' t) :=
    IsCompact.of_isClosed_subset hKc hCcl hCK
  set O : Set X := O0 ∩ W with hOdef
  have hOC : O ⊆ Subtype.val '' t := by
    rintro y ⟨hyO0, hyW⟩
    exact ⟨⟨y, subset_closure hyW⟩, hut (hO0u hyO0), rfl⟩
  have hOo : IsOpen O := hO0o.inter hWo
  have hzO : z.1 ∈ O := ⟨hzO0, hzW⟩
  have hclO : closure O ⊆ Subtype.val '' t := closure_minimal hOC hCcl
  -- The neighbourhood of `z` in the subspace `F ∩ V`.
  set N : Set ↥(F ∩ V) := Subtype.val ⁻¹' O with hNdef
  have hNo : IsOpen N := hOo.preimage continuous_subtypeVal
  have hzN : z ∈ N := hzO
  have hImg : Subtype.val '' N ⊆ O := by
    rintro _ ⟨c, hc, rfl⟩
    exact hc
  have hGC : closure (Subtype.val '' N) ⊆ Subtype.val '' t := (closure_mono hImg).trans hclO
  have hGV : closure (Subtype.val '' N) ⊆ V := hGC.trans hCV
  have hcl : ∀ c : ↥(F ∩ V), c ∈ closure N ↔ c.1 ∈ closure (Subtype.val '' N) := fun c => by
    rw [Topology.IsEmbedding.subtypeVal.isInducing.closure_eq_preimage_closure_image]
    rfl
  have hEq : Subtype.val '' closure N = F ∩ closure (Subtype.val '' N) := by
    ext y
    constructor
    · rintro ⟨c, hc, rfl⟩
      exact ⟨c.2.1, (hcl c).1 hc⟩
    · rintro ⟨hyF, hyG⟩
      have hyV : y ∈ V := hGV hyG
      exact ⟨⟨y, ⟨hyF, hyV⟩⟩, (hcl _).2 hyG, rfl⟩
  have hFG : F ∩ closure (Subtype.val '' N) ⊆ Subtype.val '' t := fun y hy => hGC hy.2
  have hFGc : IsCompact (F ∩ closure (Subtype.val '' N)) :=
    IsCompact.of_isClosed_subset hCc (hF.inter isClosed_closure) hFG
  have hcptN : IsCompact (closure N) := by
    rw [Topology.IsInducing.isCompact_iff Topology.IsEmbedding.subtypeVal.isInducing, hEq]
    exact hFGc
  have hcptNs : CompactSpace ↥(closure N) := isCompact_iff_compactSpace.1 hcptN
  have hemb : IsEmbedding (fun c : ↥(closure N) => (c.1.1 : X)) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hrange : Set.range (fun c : ↥(closure N) => (c.1.1 : X)) ⊆ closure W := by
    rintro _ ⟨c, rfl⟩
    have hmem : c.1.1 ∈ Subtype.val '' closure N := ⟨c.1, c.2, rfl⟩
    rw [hEq] at hmem
    exact hCK (hFG hmem)
  refine ⟨N, ⟨hNo, hzN⟩, ?_⟩
  exact Engelking.isCompactSpace_iff.2
    ⟨t2Space_of_isEmbedding_range_subset hemb hrange, hcptNs⟩

end Engelking

end I3_3_8

section I3_3_15

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.3.15. The image of a locally compact space under an open mapping onto a
Hausdorff space is locally compact. -/
theorem isLocallyCompactSpace_of_isOpenMapping {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    (f : X → Y) (hf : IsOpenMapping f) (hsurj : Function.Surjective f)
    (hX : IsLocallyCompactSpace X) :
    IsLocallyCompactSpace Y := by
  intro y
  obtain ⟨x, rfl⟩ := hsurj y
  -- A compact closure of a neighbourhood of `x` in `X`.
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hX x
  have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2
  -- Its image under `f` is compact, hence closed in the Hausdorff space `Y`.
  have himg : IsCompact (f '' closure U) := hKc.image hf.1
  have hcl : IsClosed (f '' closure U) := himg.isClosed
  -- So the closure of `f '' U` lies inside the compact set `f '' closure U`.
  have hsub : closure (f '' U) ⊆ f '' closure U :=
    closure_minimal (image_mono subset_closure) hcl
  have hcomp : IsCompact (closure (f '' U)) :=
    himg.of_isClosed_subset isClosed_closure hsub
  -- `f '' U` is open (f is open) and contains `f x`.
  exact ⟨f '' U, ⟨hf.2 U hUo, mem_image_of_mem f hxU⟩,
    isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcomp⟩⟩

end Engelking

end I3_3_15
