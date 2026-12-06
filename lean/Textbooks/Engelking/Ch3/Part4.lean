/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch3
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch2.Part1
import Engelking.Ch3.Part1
import Engelking.Ch3.Part2
import Engelking.Ch3.Part3

/-!
# `Engelking.Ch3.Part4` (part 4 of 7)

This module consolidates 60 items of the library, each in its own section, in dependency order:

* `Engelking.Ch3.S3_1.I3_1_11`
* `Engelking.Ch3.S3_1.I3_1_12`
* `Engelking.Ch3.S3_1.I3_1_13`
* `Engelking.Ch3.S3_1.I3_1_14`
* `Engelking.Ch3.S3_1.I3_1_19`
* `Engelking.Ch3.S3_1.I3_1_20`
* `Engelking.Ch3.S3_1.I3_1_21`
* `Engelking.Ch3.S3_1.I3_1_25_c`
* `Engelking.Ch3.S3_1.I3_1_25_d`
* `Engelking.Ch3.S3_1.I3_1_26`
* `Engelking.Ch3.S3_1.I3_1_26_d`
* `Engelking.Ch3.S3_1.I3_1_27_e`
* `Engelking.Ch3.S3_1.I3_1_D_nw_density`
* `Engelking.Ch3.S3_1.I3_1_D_sorgenfrey_nw`
* `Engelking.Ch3.S3_2.I3_2_2`
* `Engelking.Ch3.S3_2.I3_2_3`
* `Engelking.Ch3.S3_3.I3_3_9`
* `Engelking.Ch3.S3_3.I3_3_10`
* `Engelking.Ch3.S3_3.I3_3_12`
* `Engelking.Ch3.S3_3.I3_3_18`
* `Engelking.Ch3.S3_3.I3_3_19`
* `Engelking.Ch3.S3_3.I3_3_20`
* `Engelking.Ch3.S3_3.I3_3_22`
* `Engelking.Ch3.S3_3.I3_3_25`
* `Engelking.Ch3.S3_3.I3_3_26`
* `Engelking.Ch3.S3_3.I3_3_28`
* `Engelking.Ch3.S3_3.I3_3_D_lemma_id_times_quotient`
* `Engelking.Ch3.S3_3.I3_3_D_remark_3_3_18`
* `Engelking.Ch3.S3_5.I3_5_8`
* `Engelking.Ch3.S3_5.I3_5_13`
* `Engelking.Ch3.S3_6.I3_6_13`
* `Engelking.Ch3.S3_7.I3_7_6`
* `Engelking.Ch3.S3_7.I3_7_16`
* `Engelking.Ch3.S3_7.I3_7_17`
* `Engelking.Ch3.S3_7.I3_7_18`
* `Engelking.Ch3.S3_7.I3_7_5`
* `Engelking.Ch3.S3_7.I3_7_25`
* `Engelking.Ch3.S3_7.I3_7_D_compact_to_hausdorff`
* `Engelking.Ch3.S3_8.I3_8_1`
* `Engelking.Ch3.S3_8.I3_8_12`
* `Engelking.Ch3.S3_8.I3_8_14`
* `Engelking.Ch3.S3_9.I3_9_10`
* `Engelking.Ch3.S3_9.I3_9_7`
* `Engelking.Ch3.S3_9.I3_9_D_Tychonoff_hypothesis_essential_remark`
* `Engelking.Ch3.S3_10.I3_10_11`
* `Engelking.Ch3.S3_10.I3_10_12`
* `Engelking.Ch3.S3_10.I3_10_13`
* `Engelking.Ch3.S3_10.I3_10_14`
* `Engelking.Ch3.S3_10.I3_10_15`
* `Engelking.Ch3.S3_10.I3_10_26`
* `Engelking.Ch3.S3_11.I3_11_1`
* `Engelking.Ch3.S3_11.I3_11_9`
* `Engelking.Ch3.S3_11.I3_11_15`
* `Engelking.Ch3.S3_11.I3_11_D_aleph0_in_N`
* `Engelking.Ch3.S3_11.I3_11_D_closure_properties_N`
* `Engelking.Ch3.S3_11.I3_11_D_compact_realcompact`
* `Engelking.Ch3.S3_11.I3_11_D_consistency_non_measurable`
* `Engelking.Ch3.S3_11.I3_11_D_first_strongly_inaccessible_in_N`
* `Engelking.Ch3.S3_11.I3_11_D_not_invariant_open_perfect`
* `Engelking.Ch3.S3_11.I3_11_D_union_of_two_closed`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I3_1_11

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.1.11. For a continuous map from a compact space to a Hausdorff space, the image of
the closure of any set equals the closure of the image of that set. -/
theorem image_closure_eq_closure_image_of_continuous {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : Engelking.IsCompactSpace X) [T2Space Y]
    {f : X → Y} (hf : Continuous f) (A : Set X) :
    f '' closure A = closure (f '' A) := by
  -- The inclusion f(closure A) ⊆ closure (f A) holds for any continuous map.
  -- For the reverse, closure A is closed in the compact space X, hence compact; its image is
  -- compact, hence closed in the Hausdorff space Y, and it contains f(A).
  have : CompactSpace X := (Engelking.isCompactSpace_iff.1 hX).2
  refine Set.Subset.antisymm (image_closure_subset_closure_image hf) ?_
  have hcomp : IsCompact (f '' closure A) := (isClosed_closure.isCompact).image hf
  have hcl : IsClosed (f '' closure A) := isClosed_of_isCompact_of_t2Space hcomp
  exact closure_minimal (Set.image_mono subset_closure) hcl

end Engelking

end I3_1_11

section I3_1_12

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.1.12. A continuous mapping from a compact space to a Hausdorff space is a closed
mapping, i.e. it sends closed sets to closed sets. -/
theorem isClosedMapping_of_isCompactSpace_of_t2Space {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : Engelking.IsCompactSpace X) (hY : T2Space Y) (f : X → Y) (hf : Continuous f) :
    Engelking.IsClosedMapping f := by
  -- A closed subset of a compact space is compact; its continuous image is compact, hence
  -- closed in the Hausdorff space `Y`.
  have : CompactSpace X := (Engelking.isCompactSpace_iff.1 hX).2
  refine ⟨hf, fun A hA => ?_⟩
  exact (hA.isCompact.image hf).isClosed

end Engelking

end I3_1_12

section I3_1_13

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.1.13. A continuous one-to-one mapping of a compact space onto a Hausdorff space
is a homeomorphism. -/
theorem isHomeomorphism_of_isCompactSpace_of_t2Space {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : IsCompactSpace X) [T2Space Y]
    {f : X → Y} (hf : Continuous f) (hinj : Function.Injective f) (hsurj : Function.Surjective f) :
    IsHomeomorphism f := by
  -- A continuous map from a compact space to a Hausdorff space is closed (3.1.12). A closed
  -- bijection is a homeomorphism (1.4.18).
  have hC : IsClosedMapping f :=
    isClosedMapping_of_isCompactSpace_of_t2Space hX inferInstance f hf
  exact (bijective_tfae_isHomeomorphism f ⟨hinj, hsurj⟩).out 1 2 |>.2 hC

end Engelking

end I3_1_13

section I3_1_14

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.14. Let `O₁` be finer than `O₂` on a set `X`. If `(X, O₁)` is compact and
`(X, O₂)` is Hausdorff, then `O₁ = O₂`. So among Hausdorff topologies, compact ones are minimal.
Compactness and the Hausdorff property are the glossary's `IsCompactSpace` (which includes Hausdorff)
and `T2Space`, given with explicit topologies. -/
theorem eq_of_finer_isCompactSpace_of_t2Space {X : Type u} (O₁ O₂ : TopologicalSpace X)
    (hfin : Finer O₁ O₂) (hcompact : @IsCompactSpace X O₁) (hhaus : @T2Space X O₂) :
    O₁ = O₂ := by
  -- The identity is a continuous bijection from `(X, O₁)` onto `(X, O₂)`, hence a homeomorphism
  -- by 3.1.13.
  have hcont : @Continuous X X O₁ O₂ id := continuous_def.2 fun U hU => hfin U hU
  have hH := @isHomeomorphism_of_isCompactSpace_of_t2Space X X O₁ O₂ hcompact hhaus id hcont
    Function.injective_id Function.surjective_id
  obtain ⟨_, _, g, hl, hg⟩ := hH
  have hgid : g = id := funext fun x => hl x
  -- The inverse of the identity is continuous, so `O₂` is finer than `O₁`.
  have hback : Finer O₂ O₁ := by
    intro U hU
    have h : IsOpen[O₂] (g ⁻¹' U) := @Continuous.isOpen_preimage X X O₂ O₁ g hg U hU
    rw [hgid, Set.preimage_id] at h
    exact h
  exact le_antisymm (finer_iff_le.1 hfin) (finer_iff_le.1 hback)

end Engelking

end I3_1_14

section I3_1_19

open Set Topology

namespace Engelking

universe u

/-- A continuous injection cannot increase the weight: pulling back a base of the target along
an embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding_aux_I3_1_19 {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- Engelking 3.1.19. For a compact space `X` the network weight `nw(X)` equals the weight `w(X)`. -/
theorem networkWeight_eq_weight_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    networkWeight X = weight X := by
  refine le_antisymm networkWeight_le_weight ?_
  obtain ⟨hT2, _⟩ := isCompactSpace_iff.1 hX
  have := hT2
  obtain ⟨Y, tY, hYT2, f, hf, hinj, hsurj, hw⟩ :=
    exists_continuous_injective_surjective_t2Space_weight_le_networkWeight (X := X)
  have := hYT2
  have hhom := isHomeomorphism_iff.1 (isHomeomorphism_of_isCompactSpace_of_t2Space hX hf hinj hsurj)
  calc weight X ≤ weight Y := weight_le_of_isEmbedding_aux_I3_1_19 hhom.isEmbedding
    _ ≤ networkWeight X := hw

end Engelking

end I3_1_19

section I3_1_20

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.20. If a compact space `X` is covered by indexed sets `A s` (`s ∈ S`) that each
have weight at most `m`, where `m` is infinite and `|S| ≤ m`, then `X` has weight at most `m`. -/
theorem weight_le_of_isCover_subspace_weight_le {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {S : Type u} (A : S → Set X) (hA : IsCover A)
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hS : Cardinal.mk S ≤ m)
    (hw : ∀ s : S, weight (A s) ≤ m) :
    weight X ≤ m := by
  classical
  -- Each subspace `A s` has a base `B s` of cardinality at most `m`.
  have hB : ∀ s : S, ∃ B : Set (Set (A s)), IsBase B ∧ Cardinal.mk B ≤ m :=
    fun s => weight_le_iff.1 (hw s)
  choose B hBbase hBcard using hB
  -- The images in `X` of all these base members form a network for `X`.
  let g : (Σ s : S, ↥(B s)) → Set X := fun p => Subtype.val '' p.2.1
  have hNet : IsNetwork (Set.range g) := by
    intro x U hU
    obtain ⟨s, hxs⟩ := isCover_iff_forall_exists.1 hA x
    have hV : IsOpen (Subtype.val ⁻¹' U : Set (A s)) := hU.1.preimage continuous_subtypeVal
    have hmem : (⟨x, hxs⟩ : A s) ∈ (Subtype.val ⁻¹' U : Set (A s)) := hU.2
    obtain ⟨U', hU'B, hxU', hsub⟩ :=
      (isBase_iff_forall_isNbhd.1 (hBbase s)).2 ⟨x, hxs⟩ _ ⟨hV, hmem⟩
    refine ⟨Subtype.val '' U', ⟨⟨s, ⟨U', hU'B⟩⟩, rfl⟩, ⟨⟨x, hxs⟩, hxU', rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hsub hy
  -- Count the network: at most `|S| · m = m`.
  have hcard : Cardinal.mk (Set.range g) ≤ m := by
    calc Cardinal.mk (Set.range g)
        ≤ Cardinal.mk (Σ s : S, ↥(B s)) := Cardinal.mk_range_le
      _ = Cardinal.sum (fun s : S => Cardinal.mk ↥(B s)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : S => m) := Cardinal.sum_le_sum _ _ (fun s => hBcard s)
      _ = Cardinal.mk S * m := Cardinal.sum_const' _ _
      _ ≤ m * m := by gcongr
      _ = m := Cardinal.mul_eq_self hm
  -- For compact spaces, network weight equals weight (book item 3.1.19).
  rw [← networkWeight_eq_weight_of_isCompactSpace hX]
  exact (networkWeight_le_mk hNet).trans hcard

end Engelking

end I3_1_20

section I3_1_21

open Set Topology
namespace Engelking

universe u

/-- The family of singletons is a network for any space. -/
private theorem singletons_isNetwork {X : Type u} [TopologicalSpace X] :
    IsNetwork (Set.range fun x : X => ({x} : Set X)) := by
  intro x U hU
  exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x, singleton_subset_iff.2 hU.2⟩

/-- Engelking 3.1.21. The weight of a compact space is at most its cardinality. -/
theorem weight_le_card_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    weight X ≤ Cardinal.mk X := by
  -- For compact spaces the weight equals the network weight (3.1.19), and singletons form a
  -- network of cardinality at most `|X|`.
  calc weight X = networkWeight X := (networkWeight_eq_weight_of_isCompactSpace hX).symm
    _ ≤ Cardinal.mk (Set.range fun x : X => ({x} : Set X)) := networkWeight_le_mk singletons_isNetwork
    _ ≤ Cardinal.mk X := Cardinal.mk_range_le

end Engelking

end I3_1_21

section I3_1_25_c

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: the space `A(𝔪)` is Hausdorff. Two distinct points can be separated: if neither
is the accumulation point `none`, the singleton of one of them and its complement do the job; if
one of them is `none`, then the other point `y` gives the pair `{y}ᶜ ∋ none`, `{y}`. -/
private theorem aSpace_t2_I3_1_25_c (m : Cardinal.{u}) : T2Space (ASpace m) := by
  refine ⟨fun x y hxy => ?_⟩
  by_cases hx : x = none
  · subst hx
    have hy : y ≠ none := fun h => hxy h.symm
    have hOu : IsOpen ({y}ᶜ : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton y))
    have hOv : IsOpen ({y} : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inl fun h => hy (mem_singleton_iff.1 h).symm)
    exact ⟨{y}ᶜ, {y}, hOu, hOv, mem_compl_singleton_iff.2 (fun h => hy (mem_singleton_iff.1 h).symm),
      mem_singleton y, disjoint_compl_left⟩
  · have hOu : IsOpen ({x} : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)
    have hOv : IsOpen ({x}ᶜ : Set (ASpace m)) :=
      (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))
    exact ⟨{x}, {x}ᶜ, hOu, hOv, mem_singleton x, mem_compl_singleton_iff.2 hxy.symm,
      disjoint_compl_right⟩

/-- Auxiliary: the space `A(𝔪)` is compact (quasi-compact). Given an open cover, one member
contains the accumulation point `none`; its complement is finite, so finitely many further
members cover the remaining points. -/
private theorem aSpace_compact_I3_1_25_c (m : Cardinal.{u}) : CompactSpace (ASpace m) := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov (mem_univ (none : ASpace m)))
  have hfin : (U i0)ᶜ.Finite := by
    rcases (isOpen_aSpace_iff m (U i0)).1 (hU i0) with h | h
    · exact absurd hi0 h
    · exact h
  choose g hg using fun x : ASpace m => mem_iUnion.1 (hcov (mem_univ x))
  refine ⟨insert i0 (hfin.toFinset.image g), fun x _ => ?_⟩
  by_cases hx : x ∈ U i0
  · exact mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self _ _, hx⟩
  · have hxF : x ∈ hfin.toFinset := (Set.Finite.mem_toFinset hfin).2 hx
    exact mem_iUnion₂.2 ⟨g x, Finset.mem_insert_of_mem (Finset.mem_image_of_mem g hxF), hg x⟩

/-- Engelking 3.1.25.c. For every infinite cardinal `𝔪`, the space `A(𝔪)` (`ASpace m`, the
space of Example 1.4.20 with the topology of Example 1.1.8) is compact. -/
theorem isCompactSpace_aSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Engelking.IsCompactSpace (ASpace m) := by
  -- The argument does not use `𝔪 ≥ ℵ₀`: the same proof works for every cardinal.
  have _unused := hm
  exact isCompactSpace_iff.2 ⟨aSpace_t2_I3_1_25_c m, aSpace_compact_I3_1_25_c m⟩

end Engelking

end I3_1_25_c

section I3_1_25_d

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.25.d. In the space of Example 1.2.6 on an infinite set `X`, every open cover has a
finite subcover. The index type of the cover is arbitrary. -/
theorem example126Space_open_cover_finite_subcover {X : Type u} [Infinite X] {ι : Type*}
    (U : ι → Set (Example126Space X)) (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = univ) :
    ∃ T : Finset ι, ⋃ i ∈ T, U i = univ := by
  classical
  -- Every point lies in some member of the cover.
  have hcov : ∀ y : Example126Space X, ∃ i, y ∈ U i := fun y => by
    have hy : y ∈ ⋃ i, U i := by rw [hcover]; exact mem_univ y
    exact mem_iUnion.mp hy
  -- Pick one non-empty open set `U i0`; by Example 1.2.6 its complement is finite.
  obtain ⟨x0⟩ := Infinite.nonempty X
  obtain ⟨i0, hi0⟩ := hcov x0
  choose g hg using hcov
  rcases (isOpen_topologyOfFiniteClosedFamily_iff (X := X) (U i0)).mp (hU i0) with h | ⟨F, hF, h⟩
  · exact absurd h (Set.nonempty_of_mem hi0).ne_empty
  · -- The finitely many points outside `U i0` are covered by the images of `g` on `F`.
    refine ⟨insert i0 (hF.toFinset.image g), ?_⟩
    apply eq_univ_of_forall
    intro y
    by_cases hy : y ∈ U i0
    · exact mem_iUnion₂.mpr ⟨i0, Finset.mem_insert_self _ _, hy⟩
    · have hyF : y ∈ F := by
        by_contra hyF'
        apply hy
        rw [h]
        exact hyF'
      exact mem_iUnion₂.mpr
        ⟨g y, Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (hF.mem_toFinset.mpr hyF)),
          hg y⟩

/-- Engelking 3.1.25.d. The space of Example 1.2.6 on an infinite set `X` is not a Hausdorff space. -/
theorem not_t2Space_example126Space {X : Type u} [Infinite X] :
    ¬ T2Space (Example126Space X) := by
  intro h
  -- Two distinct points of `X` cannot be separated: any two non-empty open sets meet.
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hxy' : toExample126Space X x ≠ toExample126Space X y := hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy'
  obtain ⟨z, hzU, hzV⟩ :=
    nonempty_inter_of_isOpen_topologyOfFiniteClosedFamily (X := X) hU hV ⟨x, hxU⟩ ⟨y, hyV⟩
  exact (Set.disjoint_left.mp hUV hzU) hzV

/-- Engelking 3.1.25.d. The space of Example 1.2.6 on an infinite set `X` is not compact in the sense of
`Engelking.IsCompactSpace` (Hausdorff and quasi-compact). -/
theorem not_isCompactSpace_example126Space {X : Type u} [Infinite X] :
    ¬ Engelking.IsCompactSpace (Example126Space X) := by
  -- The space is not Hausdorff, which is one of the two requirements.
  intro h
  exact not_t2Space_example126Space h.1

end Engelking

end I3_1_25_d

section I3_1_26

open Set Topology

namespace Engelking

/-! Engelking 3.1.26 (Alexandroff double circle).

The glossary's `arcOfC1` takes the closed arc, which makes (BP2) fail at endpoints (see the note below).
The statements here use the open-arc reading of `V_j` and are about that neighbourhood system. -/

-- LOCAL DEF: the open arc of `C₁` centred at `z` of length `1/j` (half-angle `1/(2j)`, endpoints excluded).
noncomputable def openArcOfC1 (z : ℝ × ℝ) (j : ℕ+) : Set (ℝ × ℝ) :=
  {w | ∃ t : ℝ, |t| < 1 / (2 * (j : ℝ)) ∧ w = rotPlane t z}

-- LOCAL DEF: `U_j(z) = V_j ∪ p(V_j \ {z})` with the open arc `V_j`, as a subset of the double circle.
noncomputable def openDoubleCircleU (z : AlexandroffDoubleCircle) (j : ℕ+) : Set AlexandroffDoubleCircle :=
  {q | q.1 ∈ openArcOfC1 z.1 j ∪ projC1ToC2 '' (openArcOfC1 z.1 j \ {z.1})}

-- LOCAL DEF: the neighbourhood system `𝓑(z)` of Engelking 3.1.26 with open arcs `V_j`.
noncomputable def openDoubleCircleNbhd (z : AlexandroffDoubleCircle) : Set (Set AlexandroffDoubleCircle) :=
  {U | (z.1 ∈ circleC1 ∧ ∃ j : ℕ+, U = openDoubleCircleU z j) ∨ (z.1 ∈ circleC2 ∧ U = {z})}

/-! ### Auxiliary facts (all private) -/

private lemma mem_arc_iff_I3_1_26 {z w : ℝ × ℝ} {j : ℕ+} :
    w ∈ openArcOfC1 z j ↔ ∃ t : ℝ, |t| < 1 / (2 * (j : ℝ)) ∧ w = rotPlane t z :=
  Iff.rfl

private lemma mem_doubleU_iff {z q : AlexandroffDoubleCircle} {j : ℕ+} :
    q ∈ openDoubleCircleU z j ↔
      q.1 ∈ openArcOfC1 z.1 j ∪ projC1ToC2 '' (openArcOfC1 z.1 j \ {z.1}) :=
  Iff.rfl

private lemma arc_radius_pos (j : ℕ+) : (0 : ℝ) < 1 / (2 * (j : ℝ)) := by
  have hj : (0 : ℝ) < (j : ℝ) := by exact_mod_cast j.pos
  exact one_div_pos.2 (mul_pos two_pos hj)

private lemma rot_zero' (p : ℝ × ℝ) : rotPlane 0 p = p := by
  simp [rotPlane]

private lemma rot_add' (a b : ℝ) (p : ℝ × ℝ) :
    rotPlane a (rotPlane b p) = rotPlane (a + b) p := by
  simp only [rotPlane, Real.cos_add, Real.sin_add, Prod.mk.injEq]
  constructor <;> ring

private lemma rot_norm (t : ℝ) (p : ℝ × ℝ) :
    (rotPlane t p).1 ^ 2 + (rotPlane t p).2 ^ 2 = p.1 ^ 2 + p.2 ^ 2 := by
  simp only [rotPlane]
  linear_combination (p.1 ^ 2 + p.2 ^ 2) * Real.sin_sq_add_cos_sq t

/-- Squared Euclidean distance in the plane. -/
private def alexSq (a b : ℝ × ℝ) : ℝ := (a.1 - b.1) ^ 2 + (a.2 - b.2) ^ 2

private lemma alexSq_pos {p q : ℝ × ℝ} (h : p ≠ q) : 0 < alexSq p q := by
  unfold alexSq
  by_contra hcon
  rw [not_lt] at hcon
  apply h
  have h1 : (p.1 - q.1) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (p.2 - q.2)]) (sq_nonneg _)
  have h2 : (p.2 - q.2) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (p.1 - q.1)]) (sq_nonneg _)
  have e1 : p.1 - q.1 = 0 := (pow_eq_zero_iff two_ne_zero).1 h1
  have e2 : p.2 - q.2 = 0 := (pow_eq_zero_iff two_ne_zero).1 h2
  exact Prod.ext (by linarith) (by linarith)

/-- A rotation of `p ∈ C₁` moves it by at most its angle (in squared distance). -/
private lemma alexSq_rot_le (t : ℝ) (p : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) :
    alexSq (rotPlane t p) p ≤ t ^ 2 := by
  have hc := Real.one_sub_sq_div_two_le_cos (x := t)
  have key : alexSq (rotPlane t p) p = 2 - 2 * Real.cos t := by
    simp only [alexSq, rotPlane]
    linear_combination ((Real.cos t - 1) ^ 2 + Real.sin t ^ 2) * hp + Real.sin_sq_add_cos_sq t
  rw [key]
  linarith

private lemma arc_norm {z w : ℝ × ℝ} {j : ℕ+} (hz : z.1 ^ 2 + z.2 ^ 2 = 1)
    (hw : w ∈ openArcOfC1 z j) : w.1 ^ 2 + w.2 ^ 2 = 1 := by
  obtain ⟨t, _, rfl⟩ := mem_arc_iff_I3_1_26.1 hw
  rw [rot_norm]
  exact hz

private lemma arc_alexSq_le {p w : ℝ × ℝ} {N : ℕ+} (hp : p.1 ^ 2 + p.2 ^ 2 = 1)
    (hw : w ∈ openArcOfC1 p N) : alexSq w p ≤ (1 / (2 * (N : ℝ))) ^ 2 := by
  obtain ⟨s, hs, rfl⟩ := mem_arc_iff_I3_1_26.1 hw
  have hb := abs_lt.1 hs
  have h1 := alexSq_rot_le s p hp
  have h2 : s ^ 2 ≤ (1 / (2 * (N : ℝ))) ^ 2 := sq_le_sq' hb.1.le hb.2.le
  linarith

private lemma exists_pnat_small {ε : ℝ} (hε : 0 < ε) : ∃ N : ℕ+, 1 / (2 * (N : ℝ)) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
  have h1 : 1 < (n : ℝ) * ε := (div_lt_iff₀ hε).1 hn
  show 1 / (2 * ((n + 1 : ℕ) : ℝ)) < ε
  push_cast
  rw [div_lt_iff₀ (by positivity)]
  nlinarith

/-- For `p ∈ C₁` and any `q`, small open arcs about `p` avoid `q` (apart from `p` itself). -/
private lemma exists_avoid {p : ℝ × ℝ} (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (q : ℝ × ℝ) {ε : ℝ}
    (hε : 0 < ε) :
    ∃ N : ℕ+, 1 / (2 * (N : ℝ)) < ε ∧ ∀ w ∈ openArcOfC1 p N, w ≠ p → w ≠ q := by
  by_cases hq : q = p
  · obtain ⟨N, hN⟩ := exists_pnat_small hε
    exact ⟨N, hN, fun w _ hwp hwq => hwp (hwq.trans hq)⟩
  · have hD : 0 < alexSq q p := alexSq_pos hq
    obtain ⟨N, hN⟩ := exists_pnat_small (lt_min hε (lt_min one_pos hD))
    refine ⟨N, lt_of_lt_of_le hN (min_le_left _ _), fun w hw _ hwq => ?_⟩
    obtain ⟨t, ht, rfl⟩ := mem_arc_iff_I3_1_26.1 hw
    have hsq := alexSq_rot_le t p hp
    rw [hwq] at hsq
    have hA : 1 / (2 * (N : ℝ)) < alexSq q p :=
      lt_of_lt_of_le hN ((min_le_right _ _).trans (min_le_right _ _))
    have hB : 1 / (2 * (N : ℝ)) ≤ 1 :=
      le_of_lt (lt_of_lt_of_le hN ((min_le_right _ _).trans (min_le_left _ _)))
    have hpos : 0 < 1 / (2 * (N : ℝ)) := by positivity
    have hbd := abs_lt.1 ht
    nlinarith [mul_pos (sub_pos.2 hbd.2) (show 0 < 1 / (2 * (N : ℝ)) + t by linarith [hbd.1]),
      mul_nonneg hpos.le (sub_nonneg.2 hB)]

/-- Two distinct points of `C₁` have some small open arcs that are disjoint. -/
private lemma exists_arc_disjoint {p q : ℝ × ℝ} (hq : q.1 ^ 2 + q.2 ^ 2 = 1) (hpq : p ≠ q) :
    ∃ N : ℕ+, ∀ w ∈ openArcOfC1 p N, w ∉ openArcOfC1 q N := by
  have hD : 0 < alexSq p q := alexSq_pos hpq
  obtain ⟨N, hN⟩ :=
    exists_pnat_small (lt_min (by norm_num : (0 : ℝ) < 1 / 2) (by linarith : (0 : ℝ) < alexSq p q / 2))
  refine ⟨N, fun w hwp hwq => ?_⟩
  obtain ⟨s, hs, hweq⟩ := mem_arc_iff_I3_1_26.1 hwp
  obtain ⟨r, hr, hreq⟩ := mem_arc_iff_I3_1_26.1 hwq
  have hpeq : rotPlane (r - s) q = p := by
    rw [show r - s = -s + r by ring, ← rot_add', ← hreq, hweq, rot_add',
      show -s + s = 0 by ring, rot_zero']
  have hle : alexSq p q ≤ (r - s) ^ 2 := by
    rw [← hpeq]
    exact alexSq_rot_le _ _ hq
  set h := 1 / (2 * (N : ℝ)) with hh
  have hpos : 0 < h := by rw [hh]; positivity
  have hr' := abs_lt.1 hr
  have hs' := abs_lt.1 hs
  have h1 : -(2 * h) < r - s := by linarith [hr'.1, hs'.2]
  have h2 : r - s < 2 * h := by linarith [hr'.2, hs'.1]
  have hh12 : h < 1 / 2 := lt_of_lt_of_le hN (min_le_left _ _)
  have hD2 : h < alexSq p q / 2 := lt_of_lt_of_le hN (min_le_right _ _)
  nlinarith [mul_pos (show (0 : ℝ) < 2 * h - (r - s) by linarith)
      (show (0 : ℝ) < 2 * h + (r - s) by linarith),
    mul_nonneg hpos.le (show (0 : ℝ) ≤ 1 - 2 * h by linarith)]

private lemma proj_norm {w : ℝ × ℝ} (hw : w.1 ^ 2 + w.2 ^ 2 = 1) :
    (projC1ToC2 w).1 ^ 2 + (projC1ToC2 w).2 ^ 2 = 2 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  simp only [projC1ToC2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  linear_combination (w.1 ^ 2 + w.2 ^ 2) * h2 + 2 * hw

private lemma projC1ToC2_inj {w w' : ℝ × ℝ} (h : projC1ToC2 w = projC1ToC2 w') : w = w' := by
  have hs : Real.sqrt 2 ≠ 0 := by positivity
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [projC1ToC2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at h1 h2
  exact Prod.ext (mul_left_cancel₀ hs h1) (mul_left_cancel₀ hs h2)

private lemma c1_norm {p : ℝ × ℝ} (h : p ∈ circleC1) : p.1 ^ 2 + p.2 ^ 2 = 1 := h

private lemma c2_norm {p : ℝ × ℝ} (h : p ∈ circleC2) : p.1 ^ 2 + p.2 ^ 2 = 2 := h

private lemma not_C1_C2 {p : ℝ × ℝ} (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have e1 := c1_norm h1
  have e2 := c2_norm h2
  linarith

private lemma x_in_C1_or_C2 (x : AlexandroffDoubleCircle) : x.1 ∈ circleC1 ∨ x.1 ∈ circleC2 :=
  (Set.mem_union _ _ _).1 x.2

private lemma inter_eq_empty_of_forall {α : Type*} {U V : Set α}
    (h : ∀ q, q ∈ U → q ∈ V → False) : U ∩ V = ∅ := by
  ext q
  exact ⟨fun hq => (h q hq.1 hq.2).elim, fun hq => False.elim hq⟩

private lemma mem_nbhd_C1_I3_1_26 {z : AlexandroffDoubleCircle} (h : z.1 ∈ circleC1) (j : ℕ+) :
    openDoubleCircleU z j ∈ openDoubleCircleNbhd z :=
  Or.inl ⟨h, j, rfl⟩

private lemma mem_nbhd_C2 {z : AlexandroffDoubleCircle} (h : z.1 ∈ circleC2) :
    ({z} : Set AlexandroffDoubleCircle) ∈ openDoubleCircleNbhd z :=
  Or.inr ⟨h, rfl⟩

private lemma nbhd_cases {z : AlexandroffDoubleCircle} {U : Set AlexandroffDoubleCircle}
    (hU : U ∈ openDoubleCircleNbhd z) :
    (z.1 ∈ circleC1 ∧ ∃ j : ℕ+, U = openDoubleCircleU z j) ∨ (z.1 ∈ circleC2 ∧ U = {z}) :=
  hU

/-- The neighbourhoods `U_j(z)` shrink as `j` grows. -/
private lemma doubleU_anti {x : AlexandroffDoubleCircle} {a b : ℕ+} (hab : a ≤ b) :
    openDoubleCircleU x b ⊆ openDoubleCircleU x a := by
  have hle : 1 / (2 * (b : ℝ)) ≤ 1 / (2 * (a : ℝ)) := by
    have ha : (0 : ℝ) < (a : ℝ) := by exact_mod_cast a.pos
    have hab' : (a : ℝ) ≤ (b : ℝ) := by exact_mod_cast hab
    exact one_div_le_one_div_of_le (mul_pos two_pos ha) (by linarith)
  have harc : ∀ w ∈ openArcOfC1 x.1 b, w ∈ openArcOfC1 x.1 a := by
    intro w hw
    obtain ⟨t, ht, hteq⟩ := mem_arc_iff_I3_1_26.1 hw
    exact mem_arc_iff_I3_1_26.2 ⟨t, lt_of_lt_of_le ht hle, hteq⟩
  intro q hq
  rw [mem_doubleU_iff] at hq ⊢
  rcases hq with hA | ⟨w, ⟨hwV, hwne⟩, hw⟩
  · exact Or.inl (harc _ hA)
  · exact Or.inr ⟨w, ⟨harc w hwV, hwne⟩, hw⟩

/-- Engelking 3.1.26, the separation of a point of `C₁` from a point of `C₂`. -/
private lemma sep_C1_C2 (x y : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC1)
    (hy : y.1 ∈ circleC2) :
    ∃ U ∈ openDoubleCircleNbhd x, ∃ V ∈ openDoubleCircleNbhd y, U ∩ V = ∅ := by
  have hs : Real.sqrt 2 ≠ 0 := by positivity
  obtain ⟨N, -, hN⟩ := exists_avoid (c1_norm hx) ((Real.sqrt 2)⁻¹ • y.1) one_pos
  refine ⟨openDoubleCircleU x N, mem_nbhd_C1_I3_1_26 hx N, {y}, mem_nbhd_C2 hy,
    inter_eq_empty_of_forall ?_⟩
  intro q hqU hqy
  rw [Set.mem_singleton_iff] at hqy
  rw [hqy] at hqU
  rcases mem_doubleU_iff.1 hqU with hA | ⟨w, ⟨hwA, hwne⟩, hw⟩
  · have h1 := arc_norm (c1_norm hx) hA
    have h2 := c2_norm hy
    linarith
  · have hq0 : (Real.sqrt 2)⁻¹ • y.1 = w := by
      rw [← hw]
      unfold projC1ToC2
      rw [smul_smul, inv_mul_cancel₀ hs, one_smul]
    exact hN w hwA hwne hq0.symm

/-- Engelking 3.1.26, (BP1): every `𝓑(z)` is nonempty and each of its members contains `z`
(open-arc reading). -/
theorem alexandroffDoubleCircle_openNbhd_BP1 :
    (∀ z : AlexandroffDoubleCircle, (openDoubleCircleNbhd z).Nonempty) ∧
      ∀ z : AlexandroffDoubleCircle, ∀ U ∈ openDoubleCircleNbhd z, z ∈ U := by
  refine ⟨fun z => ?_, fun z U hU => ?_⟩
  · rcases x_in_C1_or_C2 z with h | h
    · exact ⟨_, mem_nbhd_C1_I3_1_26 h 1⟩
    · exact ⟨_, mem_nbhd_C2 h⟩
  · rcases nbhd_cases hU with ⟨h, j, rfl⟩ | ⟨h, rfl⟩
    · exact mem_doubleU_iff.2 (Or.inl (mem_arc_iff_I3_1_26.2 ⟨0, by rw [abs_zero]; exact arc_radius_pos j,
        (rot_zero' z.1).symm⟩))
    · exact Set.mem_singleton z

/-- Engelking 3.1.26, (BP2): if `x ∈ U ∈ 𝓑(y)` then some `V ∈ 𝓑(x)` satisfies `V ⊆ U`
(open-arc reading). -/
theorem alexandroffDoubleCircle_openNbhd_BP2 :
    ∀ x y : AlexandroffDoubleCircle, ∀ U : Set AlexandroffDoubleCircle,
      x ∈ U → U ∈ openDoubleCircleNbhd y → ∃ V ∈ openDoubleCircleNbhd x, V ⊆ U := by
  intro x y U hxU hU
  by_cases hx2 : x.1 ∈ circleC2
  · exact ⟨{x}, mem_nbhd_C2 hx2, Set.singleton_subset_iff.2 hxU⟩
  have hx1 : x.1 ∈ circleC1 := (x_in_C1_or_C2 x).resolve_right hx2
  rcases nbhd_cases hU with ⟨hy1, j, rfl⟩ | ⟨hy2, rfl⟩
  · by_cases hxy : x = y
    · subst hxy
      exact ⟨_, mem_nbhd_C1_I3_1_26 hx1 j, subset_rfl⟩
    · have hyx : y.1 ≠ x.1 := fun h => hxy (Subtype.ext h).symm
      have hD : 0 < alexSq y.1 x.1 := alexSq_pos hyx
      rcases mem_doubleU_iff.1 hxU with hA | ⟨w, ⟨hwV, _⟩, hw⟩
      · obtain ⟨t, ht, hxt⟩ := mem_arc_iff_I3_1_26.1 hA
        obtain ⟨N, hN⟩ := exists_pnat_small
          (lt_min (sub_pos.2 ht) (lt_min one_pos hD))
        have hδ : 1 / (2 * (N : ℝ)) < 1 / (2 * (j : ℝ)) - |t| :=
          lt_of_lt_of_le hN (min_le_left _ _)
        have hD' : 1 / (2 * (N : ℝ)) < alexSq y.1 x.1 :=
          lt_of_lt_of_le hN ((min_le_right _ _).trans (min_le_right _ _))
        have hB : 1 / (2 * (N : ℝ)) ≤ 1 :=
          le_of_lt (lt_of_lt_of_le hN ((min_le_right _ _).trans (min_le_left _ _)))
        have hpos : 0 < 1 / (2 * (N : ℝ)) := by positivity
        have hsub : ∀ w ∈ openArcOfC1 x.1 N, w ∈ openArcOfC1 y.1 j := by
          intro w hw
          obtain ⟨s, hs, hweq⟩ := mem_arc_iff_I3_1_26.1 hw
          refine mem_arc_iff_I3_1_26.2 ⟨s + t, ?_, ?_⟩
          · have := abs_add_le s t
            linarith
          · rw [hweq, hxt, rot_add']
        refine ⟨openDoubleCircleU x N, mem_nbhd_C1_I3_1_26 hx1 N, ?_⟩
        intro q hq
        rw [mem_doubleU_iff] at hq ⊢
        rcases hq with hqA | ⟨w, ⟨hwV, _⟩, hw⟩
        · exact Or.inl (hsub _ hqA)
        · refine Or.inr ⟨w, ⟨hsub w hwV, ?_⟩, hw⟩
          intro hwm
          have hweq : w = y.1 := Set.mem_singleton_iff.1 hwm
          have h1 := arc_alexSq_le (c1_norm hx1) hwV
          rw [hweq] at h1
          nlinarith [mul_nonneg hpos.le (sub_nonneg.2 hB)]
      · exfalso
        have hn := proj_norm (arc_norm (c1_norm hy1) hwV)
        rw [hw] at hn
        linarith [c1_norm hx1]
  · have hxy : x = y := Set.mem_singleton_iff.1 hxU
    subst hxy
    exact absurd hy2 hx2

/-- Engelking 3.1.26, (BP3): for `U₁, U₂ ∈ 𝓑(x)` some `U ∈ 𝓑(x)` satisfies `U ⊆ U₁ ∩ U₂`
(open-arc reading). -/
theorem alexandroffDoubleCircle_openNbhd_BP3 :
    ∀ x : AlexandroffDoubleCircle, ∀ U₁ ∈ openDoubleCircleNbhd x, ∀ U₂ ∈ openDoubleCircleNbhd x,
      ∃ U ∈ openDoubleCircleNbhd x, U ⊆ U₁ ∩ U₂ := by
  intro x U₁ hU₁ U₂ hU₂
  by_cases hx2 : x.1 ∈ circleC2
  · have e1 : U₁ = {x} := by
      rcases nbhd_cases hU₁ with ⟨h, _⟩ | ⟨_, h⟩
      · exact (not_C1_C2 h hx2).elim
      · exact h
    have e2 : U₂ = {x} := by
      rcases nbhd_cases hU₂ with ⟨h, _⟩ | ⟨_, h⟩
      · exact (not_C1_C2 h hx2).elim
      · exact h
    refine ⟨{x}, mem_nbhd_C2 hx2, ?_⟩
    intro q hq
    rw [e1, e2]
    exact ⟨hq, hq⟩
  · have hx1 : x.1 ∈ circleC1 := (x_in_C1_or_C2 x).resolve_right hx2
    rcases nbhd_cases hU₁ with ⟨_, j1, rfl⟩ | ⟨h, _⟩
    · rcases nbhd_cases hU₂ with ⟨_, j2, rfl⟩ | ⟨h, _⟩
      · refine ⟨openDoubleCircleU x (max j1 j2), mem_nbhd_C1_I3_1_26 hx1 _, ?_⟩
        exact Set.subset_inter (doubleU_anti (le_max_left _ _)) (doubleU_anti (le_max_right _ _))
      · exact (hx2 h).elim
    · exact (hx2 h).elim

/-- Engelking 3.1.26, (BP4): distinct points have disjoint members of their neighbourhood systems
(open-arc reading). -/
theorem alexandroffDoubleCircle_openNbhd_BP4 :
    NbhdSystemSeparated openDoubleCircleNbhd := by
  unfold NbhdSystemSeparated
  intro x y hxy
  have hxy' : x.1 ≠ y.1 := fun h => hxy (Subtype.ext h)
  rcases x_in_C1_or_C2 x with hx1 | hx2
  · rcases x_in_C1_or_C2 y with hy1 | hy2
    · obtain ⟨N, hN⟩ := exists_arc_disjoint (c1_norm hy1) hxy'
      refine ⟨openDoubleCircleU x N, mem_nbhd_C1_I3_1_26 hx1 N, openDoubleCircleU y N,
        mem_nbhd_C1_I3_1_26 hy1 N, inter_eq_empty_of_forall ?_⟩
      intro q hqx hqy
      rcases mem_doubleU_iff.1 hqx with hA | ⟨w, ⟨hwA, _⟩, hw⟩
      · rcases mem_doubleU_iff.1 hqy with hB | ⟨w', ⟨hwB, _⟩, hw'⟩
        · exact hN _ hA hB
        · have n1 := arc_norm (c1_norm hx1) hA
          have n2 := proj_norm (arc_norm (c1_norm hy1) hwB)
          rw [hw'] at n2
          linarith
      · rcases mem_doubleU_iff.1 hqy with hB | ⟨w', ⟨hwB, _⟩, hw'⟩
        · have n1 := proj_norm (arc_norm (c1_norm hx1) hwA)
          rw [hw] at n1
          have n2 := arc_norm (c1_norm hy1) hB
          linarith
        · have heq : w = w' := projC1ToC2_inj (hw.trans hw'.symm)
          exact hN w hwA (by rw [heq]; exact hwB)
    · exact sep_C1_C2 x y hx1 hy2
  · rcases x_in_C1_or_C2 y with hy1 | hy2
    · obtain ⟨U, hU, V, hV, h⟩ := sep_C1_C2 y x hy1 hx2
      exact ⟨V, hV, U, hU, by rw [Set.inter_comm]; exact h⟩
    · exact ⟨{x}, mem_nbhd_C2 hx2, {y}, mem_nbhd_C2 hy2,
        inter_eq_empty_of_forall fun q hqx hqy =>
          hxy ((Set.mem_singleton_iff.1 hqx).symm.trans (Set.mem_singleton_iff.1 hqy))⟩

/-- Engelking 3.1.26: the Alexandroff double circle, with the topology generated by the
neighbourhood system `𝓑` of open arcs, is Hausdorff. -/
theorem alexandroffDoubleCircle_openNbhd_t2Space :
    @T2Space AlexandroffDoubleCircle (topologyOfNbhdSystem openDoubleCircleNbhd) := by
  have hB : NbhdSystemAxioms openDoubleCircleNbhd :=
    ⟨alexandroffDoubleCircle_openNbhd_BP1.1, alexandroffDoubleCircle_openNbhd_BP1.2,
      alexandroffDoubleCircle_openNbhd_BP2, alexandroffDoubleCircle_openNbhd_BP3⟩
  exact t2Space_topologyOfNbhdSystem_of_nbhdSystemSeparated openDoubleCircleNbhd hB
    alexandroffDoubleCircle_openNbhd_BP4

end Engelking

end I3_1_26

section I3_1_26_d

open Set Topology
namespace Engelking

/-- Engelking 3.1.26.d (local helper): the outer circle `C₂` viewed as a subset of the Alexandroff
double circle. A point `q` of the double circle lies in `C₂` iff its underlying point of the plane
lies on the circle of radius `√2`. -/
-- LOCAL DEF
def doubleCircleOuter : Set AlexandroffDoubleCircle := {q | q.1 ∈ circleC2}

/-! ### Helpers

The glossary topology is `topologyOfNbhdSystem doubleCircleNbhd`, which unfolds to the
open-arc system `openDoubleCircleNbhd` of `I3_1_26`. We work with that system and with the
plane. -/

private lemma ad_isNbhdSystem :
    @IsNbhdSystem AlexandroffDoubleCircle (topologyOfNbhdSystem openDoubleCircleNbhd)
      openDoubleCircleNbhd :=
  NbhdSystemAxioms.isNbhdSystem
    ⟨alexandroffDoubleCircle_openNbhd_BP1.1, alexandroffDoubleCircle_openNbhd_BP1.2,
      alexandroffDoubleCircle_openNbhd_BP2, alexandroffDoubleCircle_openNbhd_BP3⟩

private local instance ad_t2 : T2Space AlexandroffDoubleCircle :=
  alexandroffDoubleCircle_openNbhd_t2Space

private lemma ad_mem_U {x q : AlexandroffDoubleCircle} {j : ℕ+} :
    q ∈ openDoubleCircleU x j ↔
      q.1 ∈ openArcOfC1 x.1 j ∪ projC1ToC2 '' (openArcOfC1 x.1 j \ {x.1}) :=
  Iff.rfl

private lemma ad_mem_arc {z w : ℝ × ℝ} {j : ℕ+} :
    w ∈ openArcOfC1 z j ↔ ∃ t : ℝ, |t| < 1 / (2 * (j : ℝ)) ∧ w = rotPlane t z :=
  Iff.rfl

/-- A set is open if each of its points has a neighbourhood of the system inside it. -/
private lemma ad_isOpen_of_nbhd {S : Set AlexandroffDoubleCircle}
    (h : ∀ x ∈ S, ∃ V ∈ openDoubleCircleNbhd x, V ⊆ S) : IsOpen S := by
  refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
  obtain ⟨V, hV, hVS⟩ := h x hx
  exact ⟨V, hVS, ((ad_isNbhdSystem x).1 V hV).1, ((ad_isNbhdSystem x).1 V hV).2⟩

private lemma ad_nbhd_of_isOpen {S : Set AlexandroffDoubleCircle} (hS : IsOpen S)
    {x : AlexandroffDoubleCircle} (hx : x ∈ S) : ∃ V ∈ openDoubleCircleNbhd x, V ⊆ S := by
  obtain ⟨U, hU, _, hUS⟩ := (ad_isNbhdSystem x).2 S ⟨hS, hx⟩
  exact ⟨U, hU, hUS⟩

private lemma ad_exists_nbhd {x : AlexandroffDoubleCircle} {t : Set AlexandroffDoubleCircle}
    (ht : t ∈ 𝓝 x) : ∃ V ∈ openDoubleCircleNbhd x, V ⊆ t := by
  obtain ⟨u, hut, hu, hxu⟩ := mem_nhds_iff.1 ht
  obtain ⟨V, hV, hVu⟩ := ad_nbhd_of_isOpen hu hxu
  exact ⟨V, hV, hVu.trans hut⟩

private lemma ad_nhds_of_mem {x : AlexandroffDoubleCircle} {V : Set AlexandroffDoubleCircle}
    (hV : V ∈ openDoubleCircleNbhd x) : V ∈ 𝓝 x :=
  ((ad_isNbhdSystem x).1 V hV).mem_nhds

private lemma ad_mem_nbhd_C2 {x : AlexandroffDoubleCircle} (h : x.1 ∈ circleC2) :
    ({x} : Set AlexandroffDoubleCircle) ∈ openDoubleCircleNbhd x :=
  Or.inr ⟨h, rfl⟩

private lemma ad_mem_nbhd_C1 {x : AlexandroffDoubleCircle} (h : x.1 ∈ circleC1) (j : ℕ+) :
    openDoubleCircleU x j ∈ openDoubleCircleNbhd x :=
  Or.inl ⟨h, j, rfl⟩

private lemma ad_nbhd_C1_form {x : AlexandroffDoubleCircle} (h : x.1 ∈ circleC1)
    {V : Set AlexandroffDoubleCircle} (hV : V ∈ openDoubleCircleNbhd x) :
    ∃ j : ℕ+, V = openDoubleCircleU x j := by
  rcases hV with ⟨_, j, rfl⟩ | ⟨h2, _⟩
  · exact ⟨j, rfl⟩
  · exfalso
    have e1 : x.1.1 ^ 2 + x.1.2 ^ 2 = 1 := h
    have e2 : x.1.1 ^ 2 + x.1.2 ^ 2 = 2 := h2
    linarith

private lemma ad_nbhd_C2_form {x : AlexandroffDoubleCircle} (h : x.1 ∈ circleC2)
    {V : Set AlexandroffDoubleCircle} (hV : V ∈ openDoubleCircleNbhd x) : V = {x} := by
  rcases hV with ⟨h1, _⟩ | ⟨_, h2⟩
  · exfalso
    have e1 : x.1.1 ^ 2 + x.1.2 ^ 2 = 1 := h1
    have e2 : x.1.1 ^ 2 + x.1.2 ^ 2 = 2 := h
    linarith
  · exact h2

private lemma ad_isOpen_of_c2 {S : Set AlexandroffDoubleCircle} (h : ∀ x ∈ S, x.1 ∈ circleC2) :
    IsOpen S :=
  ad_isOpen_of_nbhd fun x hx => ⟨{x}, ad_mem_nbhd_C2 (h x hx), singleton_subset_iff.2 hx⟩

private lemma ad_hasBasis (x : AlexandroffDoubleCircle) (s : ℕ+ → Set AlexandroffDoubleCircle)
    (hs : ∀ j, s j ∈ openDoubleCircleNbhd x) (hcov : ∀ V ∈ openDoubleCircleNbhd x, ∃ j, s j ⊆ V) :
    Filter.HasBasis (𝓝 x) (fun _ : ℕ+ => True) s := by
  refine Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun ⟨j, _, hj⟩ =>
    Filter.mem_of_superset (ad_nhds_of_mem (hs j)) hj⟩
  obtain ⟨V, hV, hVt⟩ := ad_exists_nbhd ht
  obtain ⟨j, hj⟩ := hcov V hV
  exact ⟨j, trivial, hj.trans hVt⟩

/-! ### Plane facts -/

private lemma ad_rot_zero (p : ℝ × ℝ) : rotPlane 0 p = p := by
  simp [rotPlane]

private lemma ad_rot_norm (t : ℝ) (p : ℝ × ℝ) :
    (rotPlane t p).1 ^ 2 + (rotPlane t p).2 ^ 2 = p.1 ^ 2 + p.2 ^ 2 := by
  simp only [rotPlane]
  linear_combination (p.1 ^ 2 + p.2 ^ 2) * Real.sin_sq_add_cos_sq t

private lemma ad_arc_mem_C1 {z w : ℝ × ℝ} {j : ℕ+} (hz : z ∈ circleC1)
    (hw : w ∈ openArcOfC1 z j) : w ∈ circleC1 := by
  obtain ⟨t, _, rfl⟩ := (ad_mem_arc).1 hw
  show (rotPlane t z).1 ^ 2 + (rotPlane t z).2 ^ 2 = 1
  rw [ad_rot_norm]
  exact hz

private lemma ad_exists_pnat_small {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ+, 1 / (2 * (N : ℝ)) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
  have h1 : 1 < (n : ℝ) * ε := (div_lt_iff₀ hε).1 hn
  show 1 / (2 * ((n + 1 : ℕ) : ℝ)) < ε
  push_cast
  rw [div_lt_iff₀ (by positivity)]
  nlinarith

/-- Continuity of the rotation: an open plane set containing `p` contains small arcs at `p`. -/
private lemma ad_arc_small {p : ℝ × ℝ} {O : Set (ℝ × ℝ)} (hO : IsOpen O) (hp : p ∈ O) :
    ∃ j : ℕ+, openArcOfC1 p j ⊆ O := by
  have hcont : Continuous fun t : ℝ => rotPlane t p := by
    unfold rotPlane
    fun_prop
  have h0 : (0 : ℝ) ∈ (fun t : ℝ => rotPlane t p) ⁻¹' O := by
    show rotPlane 0 p ∈ O
    rw [ad_rot_zero]
    exact hp
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 ((hO.preimage hcont).mem_nhds h0)
  obtain ⟨N, hN⟩ := ad_exists_pnat_small hδ
  refine ⟨N, fun w hw => ?_⟩
  obtain ⟨t, ht, rfl⟩ := (ad_mem_arc).1 hw
  have htb : t ∈ Metric.ball (0 : ℝ) δ := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    exact lt_trans ht hN
  exact hball htb

/-- The plane neighbourhood of a point of `C₁` cut out by an open sector, whose intersection with
`C₁` lies in the open arc of length `1/j` at `p`. -/
private def ad_sector (p : ℝ × ℝ) (s : ℝ) : Set (ℝ × ℝ) :=
  {r | 0 < p.1 * r.1 + p.2 * r.2} ∩ {r | |p.1 * r.2 - p.2 * r.1| < s}

private lemma ad_nbhd_arc {p : ℝ × ℝ} (hp : p ∈ circleC1) (j : ℕ+) :
    ∃ N : Set (ℝ × ℝ), IsOpen N ∧ p ∈ N ∧
      ∀ q ∈ N, q ∈ circleC1 → q ∈ openArcOfC1 p j := by
  have hp1 : p.1 ^ 2 + p.2 ^ 2 = 1 := hp
  have hj : (1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast j.pos
  obtain ⟨δ, hδ⟩ : ∃ δ : ℝ, δ = 1 / (2 * (j : ℝ)) := ⟨_, rfl⟩
  have hδpos : 0 < δ := by
    rw [hδ]
    positivity
  have hδle : δ ≤ 1 / 2 := by
    rw [hδ, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hpi := Real.pi_gt_three
  have hsin : 0 < Real.sin δ := Real.sin_pos_of_pos_of_lt_pi hδpos (by linarith)
  have hsin1 : Real.sin δ ≤ 1 := Real.sin_le_one δ
  have hδπ : δ ≤ Real.pi / 2 := by linarith
  have hδπ' : -(Real.pi / 2) ≤ δ := by linarith
  refine ⟨ad_sector p (Real.sin δ), ?_, ?_, ?_⟩
  · exact IsOpen.inter (isOpen_lt continuous_const (by fun_prop))
      (isOpen_lt (by fun_prop) continuous_const)
  · refine ⟨?_, ?_⟩
    · show 0 < p.1 * p.1 + p.2 * p.2
      nlinarith
    · show |p.1 * p.2 - p.2 * p.1| < Real.sin δ
      rw [show p.1 * p.2 - p.2 * p.1 = 0 by ring, abs_zero]
      exact hsin
  · rintro q ⟨hcq, hsq⟩ hqC
    have hq1 : q.1 ^ 2 + q.2 ^ 2 = 1 := hqC
    have hc : 0 < p.1 * q.1 + p.2 * q.2 := hcq
    have hs : |p.1 * q.2 - p.2 * q.1| < Real.sin δ := hsq
    have hL : (p.1 * q.1 + p.2 * q.2) ^ 2 + (p.1 * q.2 - p.2 * q.1) ^ 2 = 1 := by
      linear_combination (q.1 ^ 2 + q.2 ^ 2) * hp1 + hq1
    obtain ⟨hs1, hs2⟩ := abs_lt.1 hs
    have hsa : Real.arcsin (p.1 * q.2 - p.2 * q.1) < δ := by
      have h := Real.arcsin_lt_arcsin (by linarith) hs2 hsin1
      rwa [Real.arcsin_sin hδπ' hδπ] at h
    have hsb : -Real.arcsin (p.1 * q.2 - p.2 * q.1) < δ := by
      have h := Real.arcsin_lt_arcsin (x := -(p.1 * q.2 - p.2 * q.1)) (y := Real.sin δ)
        (by linarith) (by linarith) hsin1
      rwa [Real.arcsin_neg, Real.arcsin_sin hδπ' hδπ] at h
    have hsin_t : Real.sin (Real.arcsin (p.1 * q.2 - p.2 * q.1)) = p.1 * q.2 - p.2 * q.1 :=
      Real.sin_arcsin (by linarith) (by linarith)
    have hcos_t : Real.cos (Real.arcsin (p.1 * q.2 - p.2 * q.1)) = p.1 * q.1 + p.2 * q.2 := by
      rw [Real.cos_arcsin]
      rw [show 1 - (p.1 * q.2 - p.2 * q.1) ^ 2 = (p.1 * q.1 + p.2 * q.2) ^ 2 by linarith]
      exact Real.sqrt_sq hc.le
    refine (ad_mem_arc).2 ⟨Real.arcsin (p.1 * q.2 - p.2 * q.1), ?_, ?_⟩
    · rw [← hδ]
      exact abs_lt.2 ⟨by linarith, hsa⟩
    · unfold rotPlane
      rw [hsin_t, hcos_t]
      refine Prod.ext ?_ ?_
      · dsimp only
        linear_combination (-q.1) * hp1
      · dsimp only
        linear_combination (-q.2) * hp1

/-! ### The map `ρ` to the circle, and the square root of two -/

private lemma ad_sqrt2_ne : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 two_pos).ne'

private lemma ad_sqrt2_sq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)

private lemma ad_proj_mem_C2 {w : ℝ × ℝ} (hw : w ∈ circleC1) : Real.sqrt 2 • w ∈ circleC2 := by
  show (Real.sqrt 2 • w).1 ^ 2 + (Real.sqrt 2 • w).2 ^ 2 = 2
  simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  linear_combination (w.1 ^ 2 + w.2 ^ 2) * ad_sqrt2_sq + 2 * hw'

/-- The point of the double circle over `p` (the subtype constructor). -/
private def ad_pt (p : ℝ × ℝ) (h : p ∈ circleC1 ∪ circleC2) : AlexandroffDoubleCircle :=
  Subtype.mk p h

open scoped Classical in
/-- Radial projection of the double circle to `C₁`. -/
private noncomputable def ad_rho (q : AlexandroffDoubleCircle) : ℝ × ℝ :=
  if q.1 ∈ circleC1 then q.1 else (Real.sqrt 2)⁻¹ • q.1

private lemma ad_rho_C1 {q : AlexandroffDoubleCircle} (h : q.1 ∈ circleC1) :
    ad_rho q = q.1 := by
  simp [ad_rho, h]

private lemma ad_rho_proj {q : AlexandroffDoubleCircle} {w : ℝ × ℝ} (hw : w ∈ circleC1)
    (hq : q.1 = Real.sqrt 2 • w) : ad_rho q = w := by
  have hnot : q.1 ∉ circleC1 := by
    intro h
    rw [hq] at h
    have e1 : (Real.sqrt 2 • w).1 ^ 2 + (Real.sqrt 2 • w).2 ^ 2 = 1 := h
    have e2 : (Real.sqrt 2 • w).1 ^ 2 + (Real.sqrt 2 • w).2 ^ 2 = 2 := ad_proj_mem_C2 hw
    linarith
  have hgoal : ad_rho q = (Real.sqrt 2)⁻¹ • q.1 := by simp [ad_rho, hnot]
  rw [hgoal, hq, inv_smul_smul₀ ad_sqrt2_ne]

/-- The radial projection `ρ` is continuous on the double circle, in the strong form that
preimages of plane-open sets are open. -/
private lemma ad_isOpen_rho_preimage {O : Set (ℝ × ℝ)} (hO : IsOpen O) :
    IsOpen (ad_rho ⁻¹' O) := by
  refine ad_isOpen_of_nbhd fun x hx => ?_
  by_cases h1 : x.1 ∈ circleC1
  · have hxO : x.1 ∈ O := by
      have hx' : ad_rho x ∈ O := hx
      rwa [ad_rho_C1 h1] at hx'
    obtain ⟨j, hj⟩ := ad_arc_small hO hxO
    refine ⟨openDoubleCircleU x j, ad_mem_nbhd_C1 h1 j, fun q hq => ?_⟩
    have hq' := ad_mem_U.1 hq
    show ad_rho q ∈ O
    rcases hq' with hqA | ⟨w, ⟨hwA, _⟩, hw⟩
    · rw [ad_rho_C1 (ad_arc_mem_C1 h1 hqA)]
      exact hj hqA
    · have hwC : w ∈ circleC1 := ad_arc_mem_C1 h1 hwA
      have hq2 : q.1 = Real.sqrt 2 • w := hw.symm
      rw [ad_rho_proj hwC hq2]
      exact hj hwA
  · have hC2 : x.1 ∈ circleC2 := ((Set.mem_union _ _ _).1 x.2).resolve_left h1
    refine ⟨{x}, ad_mem_nbhd_C2 hC2, ?_⟩
    rw [singleton_subset_iff]
    exact hx

/-! ### Separation in the plane -/

/-- The circle points `p` such that the double-circle point over `p` lies in `M ∩ F`. -/
private def ad_side (M F : Set AlexandroffDoubleCircle) : Set (ℝ × ℝ) :=
  {p | ∃ h : p ∈ circleC1, ad_pt p (Set.mem_union_left _ h) ∈ M ∩ F}

/-- Separation of the `C₁` parts: a point of `C₁` that is not in the closed set `FB` has a plane
neighbourhood which meets `C₁` only in points whose double-circle points avoid `FB`. -/
private lemma ad_sep_nbhd {FB : Set AlexandroffDoubleCircle} (hFB : IsClosed FB)
    {x : AlexandroffDoubleCircle} (hx1 : x.1 ∈ circleC1) (hxB : x ∉ FB) :
    ∃ N : Set (ℝ × ℝ), IsOpen N ∧ x.1 ∈ N ∧
      ∀ q ∈ N, ∀ hq : q ∈ circleC1, ad_pt q (Set.mem_union_left _ hq) ∉ FB := by
  obtain ⟨V, hV, hVsub⟩ := ad_nbhd_of_isOpen hFB.isOpen_compl hxB
  obtain ⟨j, rfl⟩ := ad_nbhd_C1_form hx1 hV
  obtain ⟨N, hNo, hxN, hN⟩ := ad_nbhd_arc hx1 j
  refine ⟨N, hNo, hxN, fun q hqN hq hqB => ?_⟩
  have hmem : ad_pt q (Set.mem_union_left _ hq) ∈ openDoubleCircleU x j :=
    ad_mem_U.2 (Or.inl (hN q hqN hq))
  exact hVsub hmem hqB

private lemma ad_sep_core (M FA FB : Set AlexandroffDoubleCircle) (hA : IsClosed FA)
    (hB : IsClosed FB) (hd : ∀ x ∈ M, x ∈ FA → x ∈ FB → False) :
    ∃ GU GV : Set AlexandroffDoubleCircle, IsOpen GU ∧ IsOpen GV ∧ M ∩ FA ⊆ GU ∧
      M ∩ FB ⊆ GV ∧ ∀ x ∈ M, x ∈ GU → x ∈ GV → False := by
  have hsepA : ∀ p ∈ ad_side M FA, ∃ N : Set (ℝ × ℝ), IsOpen N ∧ p ∈ N ∧
      ∀ q ∈ N, q ∉ ad_side M FB := by
    rintro p ⟨hp1, hpM⟩
    have hxB : ad_pt p (Set.mem_union_left _ hp1) ∉ FB := fun h => hd _ hpM.1 hpM.2 h
    obtain ⟨N, hNo, hpN, hN⟩ := ad_sep_nbhd hB hp1 hxB
    refine ⟨N, hNo, hpN, fun q hqN hqB => ?_⟩
    obtain ⟨hq1, hqM⟩ := hqB
    exact hN q hqN hq1 hqM.2
  have hsepB : ∀ p ∈ ad_side M FB, ∃ N : Set (ℝ × ℝ), IsOpen N ∧ p ∈ N ∧
      ∀ q ∈ N, q ∉ ad_side M FA := by
    rintro p ⟨hp1, hpM⟩
    have hxA : ad_pt p (Set.mem_union_left _ hp1) ∉ FA := fun h => hd _ hpM.1 h hpM.2
    obtain ⟨N, hNo, hpN, hN⟩ := ad_sep_nbhd hA hp1 hxA
    refine ⟨N, hNo, hpN, fun q hqN hqA => ?_⟩
    obtain ⟨hq1, hqM⟩ := hqA
    exact hN q hqN hq1 hqM.2
  have hdis1 : Disjoint (closure (ad_side M FA)) (ad_side M FB) := by
    refine Set.disjoint_left.2 fun p hpc hpB => ?_
    obtain ⟨N, hNo, hpN, hN⟩ := hsepB p hpB
    obtain ⟨q, hqN, hqA⟩ := mem_closure_iff.1 hpc N hNo hpN
    exact hN q hqN hqA
  have hdis2 : Disjoint (ad_side M FA) (closure (ad_side M FB)) := by
    refine Set.disjoint_left.2 fun p hpA hpc => ?_
    obtain ⟨N, hNo, hpN, hN⟩ := hsepA p hpA
    obtain ⟨q, hqN, hqB⟩ := mem_closure_iff.1 hpc N hNo hpN
    exact hN q hqN hqB
  have hsep : SeparatedNhds (ad_side M FA) (ad_side M FB) :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hdis1 hdis2)
  obtain ⟨OA, OB, hOA, hOB, hAOA, hBOB, hdisj⟩ := hsep
  have hGUo : IsOpen ((ad_rho ⁻¹' OA ∩ FBᶜ) ∪
      ({x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ∩ FA)) :=
    ((ad_isOpen_rho_preimage hOA).inter hB.isOpen_compl).union
      (ad_isOpen_of_c2 (S := {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ∩ FA)
        fun x hx => hx.1)
  have hGVo : IsOpen ((ad_rho ⁻¹' OB ∩ FAᶜ) ∪
      ({x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ∩ FB)) :=
    ((ad_isOpen_rho_preimage hOB).inter hA.isOpen_compl).union
      (ad_isOpen_of_c2 (S := {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ∩ FB)
        fun x hx => hx.1)
  refine ⟨_, _, hGUo, hGVo, ?_, ?_, ?_⟩
  · rintro x ⟨hxM, hxA⟩
    by_cases h1 : x.1 ∈ circleC1
    · left
      refine ⟨?_, fun h => hd x hxM hxA h⟩
      show ad_rho x ∈ OA
      rw [ad_rho_C1 h1]
      exact hAOA ⟨h1, hxM, hxA⟩
    · right
      exact ⟨((Set.mem_union _ _ _).1 x.2).resolve_left h1, hxA⟩
  · rintro x ⟨hxM, hxB⟩
    by_cases h1 : x.1 ∈ circleC1
    · left
      refine ⟨?_, fun h => hd x hxM h hxB⟩
      show ad_rho x ∈ OB
      rw [ad_rho_C1 h1]
      exact hBOB ⟨h1, hxM, hxB⟩
    · right
      exact ⟨((Set.mem_union _ _ _).1 x.2).resolve_left h1, hxB⟩
  · intro x hxM hU hV
    rcases hU with ⟨hrA, hxBc⟩ | ⟨_, hxA⟩ <;> rcases hV with ⟨hrB, hxAc⟩ | ⟨_, hxB⟩
    · exact Set.disjoint_left.1 hdisj hrA hrB
    · exact hxBc hxB
    · exact hxAc hxA
    · exact hd x hxM hxA hxB

/-! ### Countability and size facts -/

private lemma ad_c1_not_countable : ¬ circleC1.Countable := by
  intro h
  have hsub : Set.Icc (-1 : ℝ) 1 ⊆ Prod.fst '' circleC1 := by
    intro r hr
    have hr2 : 0 ≤ 1 - r ^ 2 := by nlinarith [hr.1, hr.2]
    refine ⟨(r, Real.sqrt (1 - r ^ 2)), ?_, rfl⟩
    show r ^ 2 + (Real.sqrt (1 - r ^ 2)) ^ 2 = 1
    rw [Real.sq_sqrt hr2]
    ring
  have hc : (Set.Icc (-1 : ℝ) 1).Countable := (h.image Prod.fst).mono hsub
  have h1 : Cardinal.mk (Set.Icc (-1 : ℝ) 1) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 hc)
  rw [Cardinal.mk_Icc_real (by norm_num)] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)

private lemma ad_c2_not_countable :
    ¬ {x : AlexandroffDoubleCircle | x.1 ∈ circleC2}.Countable := by
  intro hc
  apply ad_c1_not_countable
  refine Set.Countable.mono ?_ (hc.image fun x : AlexandroffDoubleCircle => (Real.sqrt 2)⁻¹ • x.1)
  intro z hz
  refine ⟨ad_pt (Real.sqrt 2 • z) (Set.mem_union_right _ (ad_proj_mem_C2 hz)), ?_, ?_⟩
  · show Real.sqrt 2 • z ∈ circleC2
    exact ad_proj_mem_C2 hz
  · show (Real.sqrt 2)⁻¹ • (Real.sqrt 2 • z) = z
    exact inv_smul_smul₀ ad_sqrt2_ne z

private lemma ad_isCompact_C1 : IsCompact circleC1 := by
  refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
  · show IsClosed {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 = 1}
    exact isClosed_eq (by fun_prop) continuous_const
  · refine (Metric.isBounded_closedBall (x := (0 : ℝ × ℝ)) (r := 1)).subset fun p hp => ?_
    have hp' : p.1 ^ 2 + p.2 ^ 2 = 1 := hp
    rw [Metric.mem_closedBall, dist_zero_right, Prod.norm_def]
    refine max_le ?_ ?_ <;> rw [Real.norm_eq_abs] <;>
      exact abs_le.2 ⟨by nlinarith [sq_nonneg p.1, sq_nonneg p.2],
        by nlinarith [sq_nonneg p.1, sq_nonneg p.2]⟩

/-- The sets `T n`: the circle points whose outer point lies in `F n`. -/
private def ad_T (F : Set AlexandroffDoubleCircle) : Set (ℝ × ℝ) :=
  {p | p ∈ circleC1 ∧ ∃ x ∈ F, x.1 = Real.sqrt 2 • p}

private lemma ad_T_mem {F : Set AlexandroffDoubleCircle} {p : ℝ × ℝ} :
    p ∈ ad_T F ↔ p ∈ circleC1 ∧ ∃ x ∈ F, x.1 = Real.sqrt 2 • p :=
  Iff.rfl

/-! ### Main theorems -/

/-- Engelking 3.1.26.d: the outer circle `C₂` is not an `F_σ`-set in the Alexandroff double circle. -/
theorem doubleCircleOuter_not_isFsigma :
    ¬ Engelking.IsFsigma doubleCircleOuter := by
  rintro ⟨F, hFc, hF⟩
  have hFsub : ∀ n, ∀ x ∈ F n, x.1 ∈ circleC2 := by
    intro n x hx
    have hxO : x ∈ doubleCircleOuter := by
      rw [hF]
      exact Set.mem_iUnion.2 ⟨n, hx⟩
    exact hxO
  have hfin : ∀ n, (ad_T (F n)).Finite := by
    intro n
    by_contra hinf
    obtain ⟨z, hzK, hacc⟩ :=
      (show (ad_T (F n)).Infinite from hinf).exists_accPt_of_subset_isCompact
        ad_isCompact_C1 (fun p hp => (ad_T_mem.1 hp).1)
    rw [accPt_iff_nhds] at hacc
    have hxz : ad_pt z (Set.mem_union_left _ hzK) ∉ F n := fun h => by
      have e1 : z.1 ^ 2 + z.2 ^ 2 = 1 := hzK
      have e2 : z.1 ^ 2 + z.2 ^ 2 = 2 := hFsub n _ h
      linarith
    obtain ⟨V, hV, hVsub⟩ := ad_nbhd_of_isOpen (hFc n).isOpen_compl hxz
    obtain ⟨j, rfl⟩ := ad_nbhd_C1_form hzK hV
    obtain ⟨N, hNo, hzN, hN⟩ := ad_nbhd_arc hzK j
    obtain ⟨y, ⟨hyN, hyT⟩, hyz⟩ := hacc N (hNo.mem_nhds hzN)
    obtain ⟨hy1, x', hx'F, hx'eq⟩ := ad_T_mem.1 hyT
    have hyA : y ∈ openArcOfC1 z j := hN y hyN hy1
    have hmemU : x' ∈ openDoubleCircleU (ad_pt z (Set.mem_union_left _ hzK)) j := by
      rw [ad_mem_U]
      exact Or.inr ⟨y, ⟨hyA, fun h => hyz (Set.mem_singleton_iff.1 h)⟩, hx'eq.symm⟩
    exact hVsub hmemU hx'F
  have hcov : circleC1 ⊆ ⋃ n, ad_T (F n) := by
    intro z hz
    have hC2 : Real.sqrt 2 • z ∈ circleC2 := ad_proj_mem_C2 hz
    have hmem : ad_pt (Real.sqrt 2 • z) (Set.mem_union_right _ hC2) ∈ doubleCircleOuter := hC2
    rw [hF] at hmem
    obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hmem
    exact Set.mem_iUnion.2 ⟨n, ad_T_mem.2 ⟨hz, _, hn, rfl⟩⟩
  exact ad_c1_not_countable
    (Set.Countable.mono hcov (Set.countable_iUnion fun n => (hfin n).countable))

/-- Engelking 3.1.26.d: the Alexandroff double circle is not perfectly normal. The reason is that the
complement of the outer circle, which is closed, is not a `G_δ`-set, since the outer circle is not
an `F_σ`-set. -/
theorem alexandroffDoubleCircle_not_isPerfectlyNormal :
    ¬ Engelking.IsPerfectlyNormal AlexandroffDoubleCircle := by
  intro h
  obtain ⟨_, hG⟩ := h
  have hcl : IsClosed doubleCircleOuterᶜ :=
    (ad_isOpen_of_c2 (S := doubleCircleOuter) fun x hx => hx).isClosed_compl
  exact doubleCircleOuter_not_isFsigma (isFsigma_iff_isGδ_compl.2 (hG _ hcl))

/-- Engelking 3.1.26.d: the Alexandroff double circle is hereditarily normal, i.e. every subspace
of it is normal. -/
theorem alexandroffDoubleCircle_isHereditarilyNormal :
    Engelking.IsHereditarilyNormal AlexandroffDoubleCircle := by
  refine isHereditarilyNormal_iff.2 fun M => ?_
  unfold IsNormalSpace
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  obtain ⟨FA, hFA, rfl⟩ := isClosed_induced_iff.1 hA
  obtain ⟨FB, hFB, rfl⟩ := isClosed_induced_iff.1 hB
  have hd : ∀ x ∈ M, x ∈ FA → x ∈ FB → False := fun x hxM hxA hxB =>
    (Set.ext_iff.1 hAB ⟨x, hxM⟩).1 ⟨hxA, hxB⟩
  obtain ⟨GU, GV, hGU, hGV, hAs, hBs, hdis⟩ := ad_sep_core M FA FB hFA hFB hd
  refine ⟨Subtype.val ⁻¹' GU, Subtype.val ⁻¹' GV, hGU.preimage continuous_subtypeVal,
    hGV.preimage continuous_subtypeVal, fun y hy => hAs ⟨y.2, hy⟩,
    fun y hy => hBs ⟨y.2, hy⟩, ?_⟩
  exact Set.eq_empty_of_forall_notMem fun y hy => hdis y.1 y.2 hy.1 hy.2

/-- Engelking 3.1.26.d: the Alexandroff double circle is first-countable. -/
theorem alexandroffDoubleCircle_firstCountable :
    Engelking.FirstCountable AlexandroffDoubleCircle := by
  rw [Engelking.firstCountable_iff]
  refine ⟨fun x => ?_⟩
  by_cases h1 : x.1 ∈ circleC1
  · refine (ad_hasBasis x (fun j => openDoubleCircleU x j) (fun j => ad_mem_nbhd_C1 h1 j) ?_)
      |>.isCountablyGenerated
    intro V hV
    obtain ⟨j, rfl⟩ := ad_nbhd_C1_form h1 hV
    exact ⟨j, subset_rfl⟩
  · have h2 : x.1 ∈ circleC2 := ((Set.mem_union _ _ _).1 x.2).resolve_left h1
    refine (ad_hasBasis x (fun _ => {x}) (fun _ => ad_mem_nbhd_C2 h2) ?_)
      |>.isCountablyGenerated
    intro V hV
    obtain rfl := ad_nbhd_C2_form h2 hV
    exact ⟨1, subset_rfl⟩

/-- Engelking 3.1.26.d: the Alexandroff double circle is not second-countable. -/
theorem alexandroffDoubleCircle_not_secondCountable :
    ¬ Engelking.SecondCountable AlexandroffDoubleCircle := by
  intro h
  rw [Engelking.secondCountable_iff] at h
  have hc : {x : AlexandroffDoubleCircle | x.1 ∈ circleC2}.Countable :=
    Set.PairwiseDisjoint.countable_of_isOpen
      (s := fun x : AlexandroffDoubleCircle => ({x} : Set AlexandroffDoubleCircle))
      (fun x _ y _ hxy => Set.disjoint_singleton.2 hxy)
      (fun x hx => ad_isOpen_of_c2 (S := {x})
        (by
          intro y hy
          rw [Set.mem_singleton_iff.1 hy]
          exact hx))
      (fun x _ => Set.singleton_nonempty x)
  exact ad_c2_not_countable hc

/-- Engelking 3.1.26.d: the Alexandroff double circle is not separable. -/
theorem alexandroffDoubleCircle_not_separable :
    ¬ Engelking.Separable AlexandroffDoubleCircle := by
  intro h
  rw [Engelking.separable_iff] at h
  obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
  apply ad_c2_not_countable
  refine Set.Countable.mono ?_ hDc
  intro x hx
  have hopen : IsOpen ({x} : Set AlexandroffDoubleCircle) :=
    ad_isOpen_of_c2 (S := {x}) (by
      intro y hy
      rw [Set.mem_singleton_iff.1 hy]
      exact hx)
  obtain ⟨d, hdx, hdD⟩ := hDd.inter_open_nonempty _ hopen (Set.singleton_nonempty x)
  have hdx' : d = x := hdx
  exact hdx' ▸ hdD

end Engelking

end I3_1_26_d

section I3_1_27_e

open Set Topology

namespace Engelking

-- LOCAL DEF: the set `F` of countable limit ordinals, viewed inside `W₀ = W ∖ {ω₁}`. Limit means
-- nonzero and not a successor; countable means the set of smaller ordinals is countable.
/-- Engelking 3.1.27.e. The set `F` of all countable limit ordinal numbers, as a subset of `W₀`. -/
def ordinalW0CountableLimits : Set ↥ordinalW0 :=
  {x | 0 < x.1.1 ∧ Order.IsSuccLimit x.1.1 ∧ (Set.Iio x.1.1).Countable}

/-! ## Private helpers -/

/-- A set all of whose points are isolated (in the sense of open singletons) is open. -/
private lemma isOpen_of_singletons {Y : Type*} [TopologicalSpace Y] (E : Set Y)
    (h : ∀ x ∈ E, IsOpen ({x} : Set Y)) : IsOpen E := by
  rw [← Set.biUnion_of_singleton E]
  exact isOpen_biUnion h

/-- Every point of `W₀` is an ordinal strictly below `ω₁`. -/
private lemma lt_omega1_of_mem_W0 (x : ↥ordinalW0) : x.1.1 < Ordinal.omega 1 :=
  lt_of_le_of_ne (Set.mem_Iic.1 x.1.2) x.2

/-- Ordinals below `ω₁` have countably many predecessors. -/
private lemma countable_Iio_of_lt_omega1 (a : Ordinal) (h : a < Ordinal.omega 1) :
    (Set.Iio a).Countable :=
  Cardinal.countable_Iio_of_lt_omega_one h

/-- A point of `W` which is not a successor limit is isolated in `W`, provided it is `0` or a
successor. -/
private lemma isOpen_singleton_of_not_succLimit (x : OrdinalW) (hnl : ¬ Order.IsSuccLimit x.1) :
    IsOpen ({x} : Set OrdinalW) := by
  rcases Ordinal.zero_or_succ_or_isSuccLimit x.1 with h | ⟨b, hb⟩ | h
  · have hx : x = ordinalWZero := Subtype.ext h
    rw [hx]
    exact isOpen_ordinalWZero
  · have hbx : b < x.1 := by
      rw [← hb]
      exact Order.lt_succ b
    have hb1 : b ≤ Ordinal.omega 1 := le_trans hbx.le (Set.mem_Iic.1 x.2)
    let y : OrdinalW := ⟨b, Set.mem_Iic.2 hb1⟩
    have hyx : y < x := hbx
    have hset : {z : OrdinalW | y < z ∧ z ≤ x} = {x} := by
      ext z
      constructor
      · rintro ⟨h1, h2⟩
        have h1' : b < z.1 := h1
        have h2' : z.1 ≤ x.1 := h2
        have hsz : x.1 ≤ z.1 := by
          rw [← hb]
          exact Order.succ_le_of_lt h1'
        exact Set.mem_singleton_iff.2 (Subtype.ext (le_antisymm h2' hsz))
      · intro hz
        rw [Set.mem_singleton_iff] at hz
        rw [hz]
        exact ⟨hyx, le_rfl⟩
    exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨y, x, hyx, hset.symm⟩)
  · exact absurd h hnl

/-- A singleton of `W` that is open in `W` is open in its subspace `W₀`. -/
private lemma isOpen_singleton_W0 (x : ↥ordinalW0) (h : IsOpen ({x.1} : Set OrdinalW)) :
    IsOpen ({x} : Set ↥ordinalW0) := by
  have hpre : ({x} : Set ↥ordinalW0) = Subtype.val ⁻¹' {x.1} := by
    ext y
    simp [Subtype.ext_iff]
  rw [hpre]
  exact h.preimage continuous_subtypeVal

/-- Neighbourhood basis at a non-zero point of `W`: an open set containing `s` contains a
half-open segment `(y, s]` with `y < s`. -/
private lemma nbhd_of_isOpen_ordinalW {U : Set OrdinalW} (hU : IsOpen U) :
    ∀ s ∈ U, s ≠ ordinalWZero → ∃ y : OrdinalW, y < s ∧ ∀ z : OrdinalW, y < z → z ≤ s → z ∈ U := by
  have key : ∀ V : Set OrdinalW, TopologicalSpace.GenerateOpen ordinalWBase V →
      ∀ s ∈ V, s ≠ ordinalWZero →
        ∃ y : OrdinalW, y < s ∧ ∀ z : OrdinalW, y < z → z ≤ s → z ∈ V := by
    intro V hV
    induction hV with
    | basic u hu =>
      intro s hs hs0
      rcases hu with ⟨y, x, hyx, rfl⟩ | h
      · exact ⟨y, hs.1, fun z hz1 hz2 => ⟨hz1, hz2.trans hs.2⟩⟩
      · rw [Set.mem_singleton_iff] at h
        rw [h, Set.mem_singleton_iff] at hs
        exact absurd hs hs0
    | univ =>
      intro s _ hs0
      have hz0 : (0 : Ordinal) ≤ s.1 := zero_le
      have hpos : ordinalWZero < s :=
        lt_of_le_of_ne (show ordinalWZero ≤ s from hz0) (fun h => hs0 h.symm)
      exact ⟨ordinalWZero, hpos, fun _ _ _ => trivial⟩
    | inter u v _ _ ihu ihv =>
      intro s hs hs0
      obtain ⟨y1, hy1, h1⟩ := ihu s hs.1 hs0
      obtain ⟨y2, hy2, h2⟩ := ihv s hs.2 hs0
      refine ⟨max y1 y2, max_lt hy1 hy2, fun z hz1 hz2 => ⟨?_, ?_⟩⟩
      · exact h1 z (lt_of_le_of_lt (le_max_left _ _) hz1) hz2
      · exact h2 z (lt_of_le_of_lt (le_max_right _ _) hz1) hz2
    | sUnion S _ ih =>
      intro s hs hs0
      obtain ⟨t, htS, hst⟩ := hs
      obtain ⟨y, hy, h⟩ := ih t htS s hst hs0
      exact ⟨y, hy, fun z hz1 hz2 => ⟨t, htS, h z hz1 hz2⟩⟩
  intro s hs hs0
  exact key U hU s hs hs0

/-! ## The statements of Engelking 3.1.27.e -/

/-- Engelking 3.1.27.e. The set `F` of countable limit ordinals is closed in `W₀`. -/
theorem ordinalW0CountableLimits_isClosed : IsClosed ordinalW0CountableLimits := by
  rw [← isOpen_compl_iff]
  apply isOpen_of_singletons
  intro x hx
  apply isOpen_singleton_W0
  apply isOpen_singleton_of_not_succLimit
  intro hl
  exact hx ⟨hl.pos, hl, countable_Iio_of_lt_omega1 _ (lt_omega1_of_mem_W0 x)⟩

/-- Engelking 3.1.27.e. There is no continuous function `f : W₀ → I` whose zero set is exactly `F`. -/
theorem not_exists_continuous_zeroSet_ordinalW0CountableLimits :
    ¬ ∃ f : ↥ordinalW0 → unitInterval, Continuous f ∧ f ⁻¹' {0} = ordinalW0CountableLimits := by
  rintro ⟨f, hf, hpre⟩
  have hmem : ∀ x : ↥ordinalW0, f x = 0 ↔ x ∈ ordinalW0CountableLimits := fun x => by
    simpa using Set.ext_iff.1 hpre x
  have hgc : Continuous fun x : ↥ordinalW0 => ((f x : unitInterval) : ℝ) :=
    continuous_subtypeVal.comp hf
  -- Step 1: there is a fixed `ε = 1/(n+1)` such that `f ≥ ε` at successor points above any
  -- given point. Otherwise, the countably many bounds would be dominated by one successor.
  have hA : ∃ n : ℕ, ∀ γ : ↥ordinalW0, ∃ β : ↥ordinalW0,
      γ < β ∧ 1 / ((n : ℝ) + 1) ≤ ((f β : unitInterval) : ℝ) := by
    by_contra hcon
    push Not at hcon
    choose γn hγn using hcon
    have hΓ : (⨆ n : ℕ, (γn n).1.1) < Ordinal.omega 1 :=
      Ordinal.iSup_lt_omega_one fun n => lt_omega1_of_mem_W0 (γn n)
    have hsucc : Order.succ (⨆ n : ℕ, (γn n).1.1) < Ordinal.omega 1 :=
      (Cardinal.isSuccLimit_omega 1).succ_lt hΓ
    let β : ↥ordinalW0 :=
      ⟨⟨Order.succ (⨆ n : ℕ, (γn n).1.1), Set.mem_Iic.2 hsucc.le⟩, ne_of_lt hsucc⟩
    have hβF : β ∉ ordinalW0CountableLimits := by
      intro hβ
      obtain ⟨_, hl, _⟩ := hβ
      exact lt_irrefl _ (hl.succ_lt (Order.lt_succ _))
    have hfβ : f β ≠ 0 := fun h => hβF ((hmem β).1 h)
    have hpos : 0 < ((f β : unitInterval) : ℝ) :=
      lt_of_le_of_ne (unitInterval.nonneg _) (fun h => hfβ (Subtype.ext h.symm))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
    have hlt : γn n < β := by
      show (γn n).1.1 < Order.succ (⨆ n : ℕ, (γn n).1.1)
      exact lt_of_le_of_lt (Ordinal.le_iSup (fun n : ℕ => (γn n).1.1) n) (Order.lt_succ _)
    have h2 := hγn n β hlt
    linarith
  obtain ⟨n, hn⟩ := hA
  choose nxt hlt hge using hn
  -- Step 2: a strictly increasing sequence of points with `f ≥ ε` (after the first one).
  have h0 : (0 : Ordinal) ≠ Ordinal.omega 1 := fun h =>
    (Cardinal.isSuccLimit_omega 1).ne_bot (by rw [bot_eq_zero]; exact h.symm)
  let z0 : ↥ordinalW0 := ⟨ordinalWZero, h0⟩
  let a : ℕ → ↥ordinalW0 := fun k => nxt^[k] z0
  have ha_succ : ∀ k, a (k + 1) = nxt (a k) := fun k => Function.iterate_succ_apply' nxt k z0
  have hmono : StrictMono a :=
    strictMono_nat_of_lt_succ fun k => by rw [ha_succ]; exact hlt _
  have hlt_a : ∀ k, (a k).1.1 < (a (k + 1)).1.1 := fun k => hmono (Nat.lt_succ_self k)
  let s0 : Ordinal := ⨆ k : ℕ, (a k).1.1
  have hs0lt : s0 < Ordinal.omega 1 := Ordinal.iSup_lt_omega_one fun k => lt_omega1_of_mem_W0 (a k)
  have hle : ∀ k, (a k).1.1 ≤ s0 := fun k => Ordinal.le_iSup (fun k : ℕ => (a k).1.1) k
  -- the supremum `s0` is a countable successor limit
  have hsl : Order.IsSuccLimit s0 := by
    rcases Ordinal.zero_or_succ_or_isSuccLimit s0 with h | ⟨b, hb⟩ | h
    · exfalso
      have h1 : (a 0).1.1 < s0 := lt_of_lt_of_le (hlt_a 0) (hle 1)
      rw [h] at h1
      exact absurd h1 (not_lt.2 zero_le)
    · exfalso
      have hb' : b < s0 := by
        rw [← hb]
        exact Order.lt_succ b
      obtain ⟨k, hk⟩ := Ordinal.lt_iSup_iff.1 hb'
      have hsk : s0 ≤ (a k).1.1 := by
        rw [← hb]
        exact Order.succ_le_of_lt hk
      exact lt_irrefl s0 (lt_of_le_of_lt hsk (lt_of_lt_of_le (hlt_a k) (hle (k + 1))))
    · exact h
  let s : ↥ordinalW0 := ⟨⟨s0, Set.mem_Iic.2 hs0lt.le⟩, ne_of_lt hs0lt⟩
  have hsF : s ∈ ordinalW0CountableLimits :=
    ⟨hsl.pos, hsl, countable_Iio_of_lt_omega1 s0 hs0lt⟩
  have hfs : ((f s : unitInterval) : ℝ) = 0 := by
    simp [(hmem s).2 hsF]
  -- Step 3: `f` is continuous at `s`, but `f ≥ ε` along the sequence converging to `s`.
  have hopen : IsOpen {x : ↥ordinalW0 | ((f x : unitInterval) : ℝ) < 1 / ((n : ℝ) + 1)} :=
    isOpen_lt hgc continuous_const
  obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 hopen
  have hsV : s.1 ∈ V := by
    have hs' : s ∈ Subtype.val ⁻¹' V := by
      rw [hVeq]
      show ((f s : unitInterval) : ℝ) < 1 / ((n : ℝ) + 1)
      rw [hfs]
      positivity
    exact hs'
  have hne : s.1 ≠ ordinalWZero := fun h => hsl.ne_zero (congrArg Subtype.val h)
  obtain ⟨y, hy, hyV⟩ := nbhd_of_isOpen_ordinalW hVo s.1 hsV hne
  have hyS : y.1 < s0 := hy
  obtain ⟨k, hk⟩ := Ordinal.lt_iSup_iff.1 hyS
  have hy' : y < (a (k + 1)).1 := lt_of_lt_of_le hk (hlt_a k).le
  have hle' : (a (k + 1)).1 ≤ s.1 := hle (k + 1)
  have hmem' : a (k + 1) ∈ Subtype.val ⁻¹' V := hyV _ hy' hle'
  rw [hVeq] at hmem'
  have h2 : ((f (a (k + 1)) : unitInterval) : ℝ) < 1 / ((n : ℝ) + 1) := hmem'
  have h3 : 1 / ((n : ℝ) + 1) ≤ ((f (a (k + 1)) : unitInterval) : ℝ) := by
    rw [ha_succ]
    exact hge (a k)
  exact absurd h2 (not_lt.2 h3)

/-- Engelking 3.1.27.e. The space `W₀` is not perfectly normal. -/
theorem not_isPerfectlyNormal_ordinalW0 : ¬ IsPerfectlyNormal ↥ordinalW0 := by
  intro h
  have : T1Space ↥ordinalW0 := h.1.1
  have hV := (vedenissoff_tfae (X := ↥ordinalW0)).out 1 3
  obtain ⟨f, hf, hF⟩ := hV.1 h ordinalW0CountableLimits ordinalW0CountableLimits_isClosed
  exact not_exists_continuous_zeroSet_ordinalW0CountableLimits ⟨f, hf, hF.symm⟩

/-- Engelking 3.1.27.e. The space `W` is not perfectly normal either. -/
theorem not_isPerfectlyNormal_ordinalW : ¬ IsPerfectlyNormal OrdinalW := by
  intro h
  have : T1Space OrdinalW := h.1.1
  -- `C` is the set of `ω₁` together with the countable limit ordinals; it is closed in `W`.
  set C : Set OrdinalW := {x | x.1 = Ordinal.omega 1 ∨ (0 < x.1 ∧ Order.IsSuccLimit x.1)} with hCdef
  have hCc : IsClosed C := by
    rw [← isOpen_compl_iff]
    apply isOpen_of_singletons
    intro x hx
    apply isOpen_singleton_of_not_succLimit
    intro hl
    exact hx (Or.inr ⟨hl.pos, hl⟩)
  have hV := (vedenissoff_tfae (X := OrdinalW)).out 1 3
  obtain ⟨g, hg, hC⟩ := hV.1 h C hCc
  apply not_exists_continuous_zeroSet_ordinalW0CountableLimits
  refine ⟨fun x => g x.1, hg.comp continuous_subtypeVal, ?_⟩
  ext x
  have hx1 : x.1.1 ≠ Ordinal.omega 1 := x.2
  have hiff : x.1 ∈ C ↔ g x.1 = 0 := by
    rw [hC]
    exact Iff.rfl
  show g x.1 = 0 ↔ x ∈ ordinalW0CountableLimits
  rw [← hiff]
  constructor
  · rintro (h1 | ⟨h1, h2⟩)
    · exact absurd h1 hx1
    · exact ⟨h1, h2, countable_Iio_of_lt_omega1 _ (lt_omega1_of_mem_W0 x)⟩
  · rintro ⟨h1, h2, _⟩
    exact Or.inr ⟨h1, h2⟩

end Engelking

end I3_1_27_e

section I3_1_D_nw_density

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.nw-density. If a space has a network `𝒩` with at most `m` members, then the
space has a dense subset of cardinality at most `m`. -/
theorem exists_dense_mk_le_of_isNetwork {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} {𝒩 : Set (Set X)} (h𝒩 : IsNetwork 𝒩) (hcard : Cardinal.mk 𝒩 ≤ m) :
    ∃ A : Set X, Dense A ∧ Cardinal.mk A ≤ m := by
  -- Pick one point from each non-empty member of the network; the picked points form `A`.
  let T := {M : 𝒩 // (M : Set X).Nonempty}
  let f : T → X := fun p => p.2.some
  have hA : Dense (Set.range f) := by
    rw [dense_iff_inter_open]
    intro V hV hVne
    obtain ⟨x, hxV⟩ := hVne
    -- A network member `M` with `x ∈ M ⊆ V` exists, and it is non-empty.
    obtain ⟨M, hM𝒩, hxM, hMV⟩ := h𝒩 x V ⟨hV, hxV⟩
    have hMne : (M : Set X).Nonempty := ⟨x, hxM⟩
    let p : T := ⟨⟨M, hM𝒩⟩, hMne⟩
    exact ⟨f p, hMV hMne.some_mem, p, rfl⟩
  -- `|A| ≤ |T| ≤ |𝒩| ≤ m`.
  have hcardA : Cardinal.mk (Set.range f) ≤ Cardinal.mk 𝒩 :=
    (Cardinal.mk_range_le).trans (Cardinal.mk_subtype_le _)
  exact ⟨Set.range f, hA, hcardA.trans hcard⟩

/-- Engelking 3.1.D.nw-density. For every topological space, its density is at most its
network weight. -/
theorem density_le_networkWeight (X : Type u) [TopologicalSpace X] :
    density X ≤ networkWeight X := by
  -- Take a network of cardinality `nw(X)` and apply the previous result.
  obtain ⟨𝒩, h𝒩, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  obtain ⟨A, hA, hA'⟩ := exists_dense_mk_le_of_isNetwork h𝒩 hcard.le
  exact (density_le_iff (X := X)).2 ⟨A, hA, hA'⟩

end Engelking

end I3_1_D_nw_density

section I3_1_D_sorgenfrey_nw

open Set Topology

namespace Engelking

universe u

/-- The identity map from the reals to the Sorgenfrey line (the two have the same points). -/
private def toSorg (t : ℝ) : SorgenfreyLine := t

/-- For `x < q` with `q` rational, the interval `[x, q[` is an open neighbourhood of `x` in the
Sorgenfrey line. -/
private theorem sorg_Ico_isNbhd (x : ℝ) (q : ℚ) (hxq : x < q) :
    @IsNbhd SorgenfreyLine _ (toSorg x) (@Ico ℝ _ x (q : ℝ)) :=
  ⟨sorgenfreyBase_isOpen_aux hxq, (left_mem_Ico.2 hxq : x ∈ @Ico ℝ _ x (q : ℝ))⟩

/-- Engelking 3.1.D.sorgenfrey-nw. The network weight of the Sorgenfrey line is the continuum. -/
theorem sorgenfreyLine_networkWeight :
    networkWeight SorgenfreyLine = Cardinal.continuum := by
  apply le_antisymm
  · rw [← weight_sorgenfreyLine_eq_continuum]
    exact networkWeight_le_weight
  · obtain ⟨𝒩, hN, hmk⟩ := exists_isNetwork_mk_eq_networkWeight (X := SorgenfreyLine)
    rw [← hmk]
    choose g hg using fun x : ℝ => exists_rat_gt x
    have hnet : ∀ x : ℝ, ∃ M : Set SorgenfreyLine, M ∈ 𝒩 ∧ toSorg x ∈ M ∧
        M ⊆ (Ico x (g x : ℝ) : Set ℝ) := fun x => by
      obtain ⟨M, hM, hxM, hMsub⟩ := hN (toSorg x) _ (sorg_Ico_isNbhd x (g x) (hg x))
      exact ⟨M, hM, hxM, hMsub⟩
    choose M hMN hxM hMsub using hnet
    have hinj : Function.Injective (fun x : ℝ => (⟨M x, hMN x⟩ : ↥𝒩)) := by
      intro x y h
      have hxy : M x = M y := congrArg Subtype.val h
      have h1 : y ≤ x := (hMsub y (by rw [← hxy]; exact hxM x)).1
      have h2 : x ≤ y := (hMsub x (by rw [hxy]; exact hxM y)).1
      exact le_antisymm h2 h1
    calc Cardinal.continuum = Cardinal.mk ℝ := Cardinal.mk_real.symm
      _ ≤ Cardinal.mk ↥𝒩 := Cardinal.mk_le_of_injective hinj

/-- The complement of a point of the Sorgenfrey line is open: each point `y ≠ x` has a basic
neighbourhood `[y, r[` (with `r` rational) avoiding `x`. -/
private theorem sorg_isOpen_compl_singleton (x : ℝ) :
    IsOpen (({toSorg x} : Set SorgenfreyLine)ᶜ) := by
  rw [isOpen_iff_forall_mem_open]
  intro (y : ℝ) hy
  have hyx : y ≠ x := fun h => hy (Set.mem_singleton_iff.2 (congrArg toSorg h))
  rcases lt_or_gt_of_ne hyx with h | h
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨(Ico y (r : ℝ) : Set ℝ), ?_, sorgenfreyBase_isOpen_aux hyr,
      (left_mem_Ico.2 hyr : y ∈ @Ico ℝ _ y (r : ℝ))⟩
    intro (w : ℝ) hw hwx
    have hwx' : w = x := Set.mem_singleton_iff.1 hwx
    obtain ⟨hw1, hw2⟩ := hw
    linarith
  · obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨(Ico y (r : ℝ) : Set ℝ), ?_, sorgenfreyBase_isOpen_aux hyr,
      (left_mem_Ico.2 hyr : y ∈ @Ico ℝ _ y (r : ℝ))⟩
    intro (w : ℝ) hw hwx
    have hwx' : w = x := Set.mem_singleton_iff.1 hwx
    obtain ⟨hw1, hw2⟩ := hw
    linarith

/-- The Sorgenfrey line is a `T₁` space. -/
private local instance sorgenfrey_t1_I3_1_D_sorgenfrey_nw : T1Space SorgenfreyLine :=
  ⟨fun x => isOpen_compl_iff.1 (sorg_isOpen_compl_singleton (x : ℝ))⟩

/-- Engelking 3.1.D.sorgenfrey-nw. The density of the Sorgenfrey line is countable (`ℵ₀`). -/
theorem sorgenfreyLine_density :
    density SorgenfreyLine = Cardinal.aleph0 := by
  apply le_antisymm
  · refine (density_le_iff (X := SorgenfreyLine)).2
      ⟨Set.range (fun q : ℚ => toSorg (q : ℝ)), ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U hU hne
      obtain ⟨(x : ℝ), hx⟩ := hne
      obtain ⟨V, hVB, hxV, hVU⟩ :=
        (isBase_iff_forall_isNbhd.1 isBase_sorgenfreyBase).2 (toSorg x) U ⟨hU, hx⟩
      obtain ⟨a, q, -, rfl⟩ := hVB
      obtain ⟨hxa, hxq⟩ := hxV
      obtain ⟨r, hxr, hrq⟩ := exists_rat_btwn hxq
      exact ⟨toSorg (r : ℝ), hVU ⟨le_trans hxa hxr.le, hrq⟩, ⟨r, rfl⟩⟩
    · exact Cardinal.mk_le_aleph0_iff.2 (Set.countable_range _)
  · have : Infinite SorgenfreyLine := inferInstanceAs (Infinite ℝ)
    obtain ⟨A, hA, hmk⟩ := exists_dense_mk_eq_density (X := SorgenfreyLine)
    rw [← hmk]
    have hinf : A.Infinite := by
      intro hfin
      have hcl : IsClosed A := hfin.isClosed
      have huniv : A = univ := hcl.closure_eq.symm.trans (dense_iff_closure_eq_univ'.1 hA)
      have hfin' := hfin
      rw [huniv] at hfin'
      exact (Set.infinite_univ (α := SorgenfreyLine)) hfin'
    exact Cardinal.infinite_iff.1 (Set.infinite_coe_iff.2 hinf)

/-- Engelking 3.1.D.sorgenfrey-nw. For the Sorgenfrey line, the network weight is strictly greater
than the density, so the inequality `nw(X) ≤ d(X)` does not hold in general. -/
theorem sorgenfreyLine_density_lt_networkWeight :
    density SorgenfreyLine < networkWeight SorgenfreyLine := by
  rw [sorgenfreyLine_density, sorgenfreyLine_networkWeight]
  exact Cardinal.aleph0_lt_continuum

end Engelking

end I3_1_D_sorgenfrey_nw

section I3_2_2

open Set Topology

namespace Engelking

universe u

/-- The bijection between the two-point discrete space and the two-point Alexandroff space. -/
private def twoToAlex : TwoPoint ≃ AlexandroffF := Equiv.refl Bool

/-- The identity map of the underlying sets, `D^m → F^m`, coordinatewise. -/
private def toAlexCube (m : Cardinal.{u}) : CantorCube m → AlexandroffCube m :=
  fun x i => twoToAlex (x i)

private theorem continuous_toAlexCube (m : Cardinal.{u}) : Continuous (toAlexCube m) :=
  continuous_pi fun i => _root_.continuous_of_discreteTopology.comp (continuous_apply i)

/-- The preimage in `D^m` of a finite cylinder of `F^m` is closed, since `D` is discrete. -/
private theorem isClosed_cylinder_preimage (m : Cardinal.{u}) (J : Finset m.out) :
    IsClosed (toAlexCube m ⁻¹' {y : AlexandroffCube m | ∀ a ∈ J, y a = alexZero}) := by
  have h : toAlexCube m ⁻¹' {y : AlexandroffCube m | ∀ a ∈ J, y a = alexZero} =
      ⋂ a, ⋂ (_ : a ∈ J), (fun x : CantorCube m => x a) ⁻¹' {b : TwoPoint | twoToAlex b = alexZero} := by
    ext x
    simp [toAlexCube]
  rw [h]
  exact isClosed_iInter fun a => isClosed_iInter fun _ =>
    (isClosed_discrete _).preimage (continuous_apply a)

/-- Compactness step of 3.2.2: if `K` is closed in `F^m` and misses the image of the compact space,
then the closure of the preimage of the image of `X` misses the preimage of `K`. The cover is
built from cylinders, which are clopen in `D^m`. -/
private theorem disjoint_closure_compl {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (m : Cardinal.{u}) (e : X → AlexandroffCube m) (he : Continuous e)
    (K : Set (AlexandroffCube m)) (hK : IsClosed K) (hdisj : ∀ x, e x ∉ K) :
    closure (toAlexCube m ⁻¹' range e) ∩ toAlexCube m ⁻¹' K = ∅ := by
  have hcov : ∀ x : X, ∃ U ∈ cylinderFamilyF m.out, e x ∈ U ∧ U ⊆ Kᶜ := fun x =>
    exists_mem_base_subset (isBase_cylinderFamilyF m.out) hK.isOpen_compl (hdisj x)
  choose U hUmem hxU hUK using hcov
  obtain ⟨T, hTfin, hTcov⟩ := isCompact_exists_finite_subcover (isCompact_range he) U
    (fun x => (isBase_cylinderFamilyF m.out).1 _ (hUmem x))
    (fun y hy => by
      obtain ⟨x, rfl⟩ := hy
      exact mem_iUnion.2 ⟨x, hxU x⟩)
  have hUc : ∀ s, IsClosed (toAlexCube m ⁻¹' U s) := by
    intro s
    have hs := hUmem s
    rw [cylinderFamilyF, Set.mem_range] at hs
    obtain ⟨J, hJ⟩ := hs
    rw [← hJ]
    exact isClosed_cylinder_preimage m J
  have hV : IsClosed (toAlexCube m ⁻¹' ⋃ s ∈ T, U s) := by
    rw [Set.preimage_iUnion₂]
    exact hTfin.isClosed_biUnion fun s _ => hUc s
  have hsub : toAlexCube m ⁻¹' range e ⊆ toAlexCube m ⁻¹' ⋃ s ∈ T, U s :=
    preimage_mono hTcov
  have hcl := closure_minimal hsub hV
  refine Set.eq_empty_iff_forall_notMem.2 fun z hz => ?_
  have hz2 : toAlexCube m z ∈ ⋃ s ∈ T, U s := hcl hz.1
  obtain ⟨s, _, hzs⟩ := mem_iUnion₂.1 hz2
  exact (hUK s hzs) hz.2

/-- Engelking 3.2.2. Every compact space `X` whose weight is an infinite cardinal `m` is a
continuous image of a closed subspace `C` of the Cantor cube `D^m`. -/
theorem isContinuousImage_closed_subspace_cantorCube (X : Type u) [TopologicalSpace X]
    (hX : IsCompactSpace X) (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (hw : weight X = m) :
    ∃ C : Set (CantorCube m), IsClosed C ∧ IsContinuousImage (↥C) X := by
  have : T2Space X := hX.1
  have : CompactSpace X := hX.2
  -- Y ⊂ F^m via Theorem 2.3.26
  obtain ⟨e, he⟩ : IsEmbeddableIn X (AlexandroffCube m) :=
    (alexandroffCube_isUniversalFor m hm).2 X ⟨inferInstance, hw⟩
  have hec : Continuous e := he.continuous
  have hcont := continuous_toAlexCube m
  let E := he.toHomeomorph
  let A : Set (CantorCube m) := toAlexCube m ⁻¹' range e
  let f0 : A → X := fun a => E.symm ⟨toAlexCube m a.1, a.2⟩
  have hf0 : Continuous f0 := by
    show Continuous (fun a : A => E.symm ⟨toAlexCube m a.1, a.2⟩)
    exact E.symm.continuous.comp (Continuous.subtype_mk (hcont.comp continuous_subtypeVal) fun a => a.2)
  have hef0 : ∀ a : A, e (f0 a) = toAlexCube m a.1 := fun a => by
    have := congrArg Subtype.val (E.apply_symm_apply ⟨toAlexCube m a.1, a.2⟩)
    exact this
  -- closed sets of X are traces of closed sets of F^m
  have hKof : ∀ B : Set X, IsClosed B →
      ∃ K : Set (AlexandroffCube m), IsClosed K ∧ ∀ x, x ∈ B ↔ e x ∈ K := by
    intro B hB
    obtain ⟨K, hK, rfl⟩ := he.isInducing.isClosed_iff.1 hB
    exact ⟨K, hK, fun x => Iff.rfl⟩
  -- the extension problem inside the closure of A
  let A' : Set (closure A) := Subtype.val ⁻¹' A
  let f' : A' → X := fun a => f0 ⟨a.1.1, a.2⟩
  have hf' : Continuous f' :=
    hf0.comp (Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal) fun a => a.2)
  have hA' : Dense A' := by
    apply Subtype.dense_iff.2
    rw [Subtype.image_preimage_coe, Set.inter_eq_right.2 subset_closure]
  have hext : IsContinuouslyExtendable A' f' := by
    refine (isContinuouslyExtendable_iff_disjoint_closures_preimage A' hA' f' hf' hX).2 ?_
    intro B1 B2 hB1 hB2 hdis
    obtain ⟨K1, hK1, hK1B⟩ := hKof B1 hB1
    obtain ⟨K2, hK2, hK2B⟩ := hKof B2 hB2
    have hempty : ∀ x, e x ∉ K1 ∩ K2 := fun x hx =>
      Set.disjoint_left.1 hdis ((hK1B x).2 hx.1) ((hK2B x).2 hx.2)
    have hzero := disjoint_closure_compl m e hec (K1 ∩ K2) (hK1.inter hK2) hempty
    have key : ∀ (B : Set X) (K : Set (AlexandroffCube m)), IsClosed K →
        (∀ x, x ∈ B ↔ e x ∈ K) →
        ∀ z ∈ closure (Subtype.val '' (f' ⁻¹' B)), z.1 ∈ closure A ∩ toAlexCube m ⁻¹' K := by
      intro B K hK hBK z hz
      have hsub : Subtype.val '' (Subtype.val '' (f' ⁻¹' B)) ⊆
          A ∩ toAlexCube m ⁻¹' K := by
        rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩
        refine ⟨a.2, ?_⟩
        have h1 : e (f' a) ∈ K := (hBK _).1 ha
        have h2 : e (f' a) = toAlexCube m a.1.1 := hef0 ⟨a.1.1, a.2⟩
        show toAlexCube m a.1.1 ∈ K
        rw [← h2]
        exact h1
      have hz' : z.1 ∈ closure (Subtype.val '' (Subtype.val '' (f' ⁻¹' B))) :=
        closure_subset_preimage_closure_image continuous_subtypeVal hz
      have hmem := closure_mono hsub hz'
      exact ⟨closure_mono Set.inter_subset_left hmem,
        closure_minimal Set.inter_subset_right (hK.preimage hcont) hmem⟩
    rw [Set.disjoint_left]
    intro z hz1 hz2
    have h1 := key B1 K1 hK1 hK1B z hz1
    have h2 := key B2 K2 hK2 hK2B z hz2
    have hmem : z.1 ∈ closure A ∩ toAlexCube m ⁻¹' (K1 ∩ K2) := ⟨h1.1, h1.2, h2.2⟩
    exact (Set.eq_empty_iff_forall_notMem.1 hzero) _ hmem
  obtain ⟨F, hF, hFf⟩ := hext
  refine ⟨closure A, isClosed_closure, F, hF, ?_⟩
  intro x
  let p : CantorCube m := fun i => twoToAlex.symm (e x i)
  have hpe : toAlexCube m p = e x := by
    funext i
    exact twoToAlex.apply_symm_apply (e x i)
  have hpA : p ∈ A := by
    show toAlexCube m p ∈ range e
    rw [hpe]
    exact mem_range_self x
  let z : closure A := ⟨p, subset_closure hpA⟩
  have hz : z ∈ A' := hpA
  refine ⟨z, ?_⟩
  have hFz : F z = f' ⟨z, hz⟩ := congrFun hFf ⟨z, hz⟩
  rw [hFz]
  show E.symm ⟨toAlexCube m p, hpA⟩ = x
  have hpt : (⟨toAlexCube m p, hpA⟩ : range e) = ⟨e x, mem_range_self x⟩ := Subtype.ext hpe
  rw [hpt]
  exact he.toHomeomorph_symm_apply x

end Engelking

end I3_2_2

section I3_2_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.3. A topological sum of a family of nonempty spaces is compact if and only if
every summand is compact and the index set is finite. -/
theorem isCompactSpace_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (_hne : ∀ s, Nonempty (X s)) :
    IsCompactSpace (Σ s, X s) ↔ (∀ s, IsCompactSpace (X s)) ∧ Finite S := by
  constructor
  · intro h
    obtain ⟨hT2, hcpt⟩ := isCompactSpace_iff.1 h
    -- each summand is a closed subspace of the sum, hence compact and Hausdorff
    have hfib : ∀ s, IsCompactSpace (X s) := by
      intro s
      refine isCompactSpace_iff.2 ⟨?_, ?_⟩
      · exact (Topology.IsClosedEmbedding.sigmaMk (i := s)).isEmbedding.t2Space
      · exact (Topology.IsClosedEmbedding.sigmaMk (i := s)).compactSpace
    refine ⟨hfib, ?_⟩
    -- the open sets `range (Sigma.mk s)` cover the sum; a finite subcover meets every summand
    obtain ⟨T, hT⟩ := (isCompact_univ_iff.2 hcpt).elim_finite_subcover
      (fun s : S => Set.range (Sigma.mk s : X s → Σ s, X s))
      (fun s => isOpen_range_sigmaMk)
      (fun p _ => Set.mem_iUnion.2 ⟨p.1, ⟨p.2, rfl⟩⟩)
    have hsub : (Set.univ : Set S) ⊆ (T : Set S) := by
      intro s _
      by_contra hs
      obtain ⟨x⟩ := _hne s
      have hmem : (⟨s, x⟩ : Σ s, X s) ∈ ⋃ i ∈ T, Set.range (Sigma.mk i : X i → Σ s, X s) := by
        exact hT (Set.mem_univ _)
      obtain ⟨i, hi, j, hj⟩ := Set.mem_iUnion₂.1 hmem
      have his : i = s := congrArg Sigma.fst hj
      subst his
      exact hs hi
    rw [← Set.finite_univ_iff]
    exact (T.finite_toSet).subset hsub
  · rintro ⟨hfib, hfin⟩
    have : Finite S := hfin
    have : ∀ s, CompactSpace (X s) := fun s => (isCompactSpace_iff.1 (hfib s)).2
    have : ∀ s, T2Space (X s) := fun s => (isCompactSpace_iff.1 (hfib s)).1
    exact isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩

end Engelking

end I3_2_3

section I3_3_9

open Set Topology
namespace Engelking

universe u

/-- Key step: a set `M` that is locally compact in the subspace topology is locally closed in a
Hausdorff space. Near each point `x ∈ M`, a compact neighbourhood `K` of `x` in `M` gives a compact,
hence closed, set `C ⊆ M` in `X`. Shrinking to an open `O ∋ x` with `O ∩ M ⊆ C`, any point of
`O ∩ M̄` lies in the closure of `O ∩ M`, hence in `C ⊆ M`. -/
private theorem isLocallyClosed_of_locallyCompactSpace_subtype {X : Type u} [TopologicalSpace X]
    [T2Space X] (M : Set X) (hM : LocallyCompactSpace ↥M) : IsLocallyClosed M := by
  rw [isLocallyClosed_iff_isLocallyClosedAt]
  intro x hx
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (⟨x, hx⟩ : ↥M)
  have hCc : IsCompact (Subtype.val '' K : Set X) := hK.image continuous_subtypeVal
  have hCcl : IsClosed (Subtype.val '' K : Set X) := hCc.isClosed
  have hCM : (Subtype.val '' K : Set X) ⊆ M := by
    rintro _ ⟨y, _, rfl⟩
    exact y.2
  obtain ⟨U, hUn, hUK⟩ := (mem_nhds_subtype M ⟨x, hx⟩ K).1 hKn
  have hUC : ∀ z ∈ M, z ∈ U → z ∈ (Subtype.val '' K : Set X) := by
    intro z hzM hzU
    exact ⟨⟨z, hzM⟩, hUK hzU, rfl⟩
  rw [isLocallyClosedAt_iff_exists_inter_closure_subset]
  refine ⟨interior U, interior_mem_nhds.2 hUn, ?_⟩
  rintro y ⟨hyO, hyc⟩
  have h1 : y ∈ closure (interior U ∩ M) := isOpen_interior.inter_closure ⟨hyO, hyc⟩
  have h2 : closure (interior U ∩ M) ⊆ (Subtype.val '' K : Set X) :=
    closure_minimal (fun z hz => hUC z hz.2 (interior_subset hz.1)) hCcl
  exact hCM (h2 h1)

/-- Engelking 3.3.9. A locally compact subspace `M` of a Hausdorff space `X` is open in the closure
`M̄` of `M` in `X`, regarded as a subspace of `M̄`. -/
theorem isOpen_preimage_val_closure_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    [T2Space X] (M : Set X) (hM : IsLocallyCompactSpace ↥M) :
    IsOpen (Subtype.val ⁻¹' M : Set ↥(closure M)) := by
  have hLC : LocallyCompactSpace ↥M :=
    (isLocallyCompactSpace_iff_locallyCompactSpace).1 hM
  exact isLocallyClosed_iff_isOpen_preimage_val_closure.1
    (isLocallyClosed_of_locallyCompactSpace_subtype M hLC)

/-- Engelking 3.3.9. Equivalently, a locally compact subspace `M` of a Hausdorff space `X` has the
form `F ∩ V` for some closed set `F` and open set `V` of `X`. -/
theorem exists_isClosed_isOpen_eq_inter_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    [T2Space X] (M : Set X) (hM : IsLocallyCompactSpace ↥M) :
    ∃ F V : Set X, IsClosed F ∧ IsOpen V ∧ M = F ∩ V := by
  have hLC : LocallyCompactSpace ↥M :=
    (isLocallyCompactSpace_iff_locallyCompactSpace).1 hM
  obtain ⟨U, Z, hU, hZ, h⟩ := isLocallyClosed_of_locallyCompactSpace_subtype M hLC
  exact ⟨Z, U, hZ, hU, by rw [h, inter_comm]⟩

end Engelking

end I3_3_9

section I3_3_10

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.10 (if direction). A subspace `M` of a locally compact space `X` that can be
written as `F ∩ V`, with `F` closed and `V` open in `X`, is locally compact. -/
theorem isLocallyCompactSpace_subtype_of_exists_isClosed_isOpen_eq_inter
    {X : Type u} [TopologicalSpace X] (hX : IsLocallyCompactSpace X) (M : Set X)
    (hM : ∃ F V : Set X, IsClosed F ∧ IsOpen V ∧ M = F ∩ V) :
    IsLocallyCompactSpace ↥M :=
  isLocallyCompactSpace_subspace_of_closed_inter_open hX M hM

/-- Private helper: if `M` is locally compact in the subspace topology and `x ∈ M`, then there is
an open `V ∋ x` of `X` with `V ∩ M̄ ⊆ M`. Take an open `U ∋ x` with Hausdorff compact closure, and
a compact `K ⊆ M` that is a neighbourhood of `x` in `M`. The set `C = K ∩ Ū` is compact and
Hausdorff-closed in `Ū`, hence closed in `X`, and it contains `M ∩ V` for `V = O ∩ U`. -/
private theorem exists_isOpen_mem_forall_closure_mem {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) (M : Set X) (hM : IsLocallyCompactSpace ↥M) {x : X}
    (hx : x ∈ M) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∈ closure M → y ∈ M := by
  obtain ⟨U, ⟨hUo, hxU⟩, hUc⟩ := hX x
  obtain ⟨hT2, -⟩ := Engelking.isCompactSpace_iff.1 hUc
  have : T2Space ↥(closure U) := hT2
  obtain ⟨U', ⟨hU'o, hxU'⟩, hU'c⟩ := hM ⟨x, hx⟩
  obtain ⟨O, hO, hOU'⟩ := isOpen_induced_iff.1 hU'o
  have hxO : x ∈ O := by
    rw [← hOU'] at hxU'
    exact hxU'
  have hcpt' : IsCompact (closure U') :=
    isCompact_iff_compactSpace.2 (Engelking.isCompactSpace_iff.1 hU'c).2
  set K : Set X := Subtype.val '' closure U' with hKdef
  have hKc : IsCompact K := hcpt'.image continuous_subtypeVal
  have hKM : K ⊆ M := by
    rintro _ ⟨c, -, rfl⟩
    exact c.2
  have hKO : ∀ z ∈ M, z ∈ O → z ∈ K := by
    intro z hzM hzO
    refine ⟨⟨z, hzM⟩, subset_closure ?_, rfl⟩
    rw [← hOU']
    exact hzO
  have hCy : IsCompact (Subtype.val ⁻¹' K : Set ↥(closure U)) :=
    (IsClosed.isClosedEmbedding_subtypeVal isClosed_closure).isCompact_preimage hKc
  have hCyc : IsClosed (Subtype.val ⁻¹' K : Set ↥(closure U)) := hCy.isClosed
  set C : Set X := Subtype.val '' (Subtype.val ⁻¹' K : Set ↥(closure U)) with hCdef
  have hCcl : IsClosed C :=
    (IsClosed.isClosedEmbedding_subtypeVal isClosed_closure).isClosedMap _ hCyc
  have hCM : C ⊆ M := by
    rintro _ ⟨c, hc, rfl⟩
    exact hKM hc
  refine ⟨O ∩ U, hO.inter hUo, ⟨hxO, hxU⟩, ?_⟩
  intro y hyV hyc
  have hS : y ∈ closure ((O ∩ U) ∩ M) := (hO.inter hUo).inter_closure ⟨hyV, hyc⟩
  have hSC : (O ∩ U) ∩ M ⊆ C := by
    rintro z ⟨⟨hzO, hzU⟩, hzM⟩
    exact ⟨⟨z, subset_closure hzU⟩, hKO z hzM hzO, rfl⟩
  exact hCM (closure_minimal hSC hCcl hS)

/-- Engelking 3.3.10 (only if direction). A locally compact subspace `M` of a locally compact
(Hausdorff) space `X` can be written as `F ∩ V`, with `F` closed and `V` open in `X`. The
Hausdorff clause is the hypothesis of the book's Proposition 3.3.9, which this corollary uses. -/
theorem exists_isClosed_isOpen_eq_inter_of_isLocallyCompactSpace_subtype
    {X : Type u} [TopologicalSpace X] (hX : IsLocallyCompactSpace X) (M : Set X)
    (hM : IsLocallyCompactSpace ↥M) :
    ∃ F V : Set X, IsClosed F ∧ IsOpen V ∧ M = F ∩ V := by
  have hloc : ∀ x ∈ M, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∈ closure M → y ∈ M :=
    fun x hx => exists_isOpen_mem_forall_closure_mem hX M hM hx
  choose! V hVo hxV hVM using hloc
  refine ⟨closure M, ⋃ x ∈ M, V x, isClosed_closure, isOpen_biUnion fun x hx => hVo x hx, ?_⟩
  ext y
  constructor
  · intro hy
    exact ⟨subset_closure hy, mem_iUnion₂.2 ⟨y, hy, hxV y hy⟩⟩
  · rintro ⟨hyc, hyW⟩
    obtain ⟨x, hx, hyV⟩ := mem_iUnion₂.1 hyW
    exact hVM x hx y hyV hyc

end Engelking

end I3_3_10

section I3_3_12

open Set Topology
namespace Engelking

universe u

/-- If an embedding `f` maps `A` into a Hausdorff set `K`, then `A` is Hausdorff. -/
private theorem t2Space_of_image_subset {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : IsEmbedding f) (A : Set Y) (K : Set Z) [T2Space K]
    (hsub : f '' A ⊆ K) : T2Space ↥A := by
  let g : ↥A → ↥K := fun c => ⟨f c.1, hsub ⟨c.1, c.2, rfl⟩⟩
  have h1 : IsEmbedding (Subtype.val ∘ g) := hf.comp IsEmbedding.subtypeVal
  have h2 : IsEmbedding g := (IsEmbedding.subtypeVal.of_comp_iff).1 h1
  exact h2.t2Space

/-- The image of a Hausdorff set `K` under an embedding `f` is Hausdorff. -/
private theorem t2Space_image {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : IsEmbedding f) (K : Set Y) [T2Space K] : T2Space ↥(f '' K) := by
  have key : ∀ c : ↥(f '' K), ∃ y, y ∈ K ∧ f y = c.1 := fun c => c.2
  let g : ↥(f '' K) → ↥K := fun c => ⟨Classical.choose (key c), (Classical.choose_spec (key c)).1⟩
  have hcomp : f ∘ (Subtype.val ∘ g) = (Subtype.val : ↥(f '' K) → Z) := by
    funext c
    exact (Classical.choose_spec (key c)).2
  have h1 : IsEmbedding (Subtype.val ∘ g) := (hf.of_comp_iff).1 (by
    rw [hcomp]
    exact IsEmbedding.subtypeVal)
  have h2 : IsEmbedding g := (IsEmbedding.subtypeVal.of_comp_iff).1 h1
  exact h2.t2Space

/-- Engelking 3.3.12. A topological sum of spaces is locally compact exactly when each summand
is locally compact. No separation axioms are assumed on the summands. -/
theorem isLocallyCompactSpace_sigma_iff {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] :
    Engelking.IsLocallyCompactSpace (Σ s, X s) ↔ ∀ s, Engelking.IsLocallyCompactSpace (X s) := by
  constructor
  · -- Forward: shrink a compact neighbourhood in the sum to the summand `X s`.
    intro hL s x
    obtain ⟨U, ⟨hUo, hpU⟩, hK⟩ := hL ⟨s, x⟩
    obtain ⟨hT2K, hcpK⟩ := Engelking.isCompactSpace_iff.1 hK
    have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hcpK
    have hcl : IsClosedEmbedding (Sigma.mk s : X s → Σ s, X s) := IsClosedEmbedding.sigmaMk
    have hemb : IsEmbedding (Sigma.mk s : X s → Σ s, X s) := hcl.isEmbedding
    have hfc : Continuous (Sigma.mk s : X s → Σ s, X s) := continuous_sigmaMk
    refine ⟨Sigma.mk s ⁻¹' U, ⟨hUo.preimage hfc, hpU⟩, ?_⟩
    have hsub : Sigma.mk s '' closure (Sigma.mk s ⁻¹' U) ⊆ closure U :=
      (image_closure_subset_closure_image hfc).trans (closure_mono (image_preimage_subset _ _))
    have hclosedImg : IsClosed (Sigma.mk s '' closure (Sigma.mk s ⁻¹' U)) :=
      hcl.isClosedMap _ isClosed_closure
    have hcompImg : IsCompact (Sigma.mk s '' closure (Sigma.mk s ⁻¹' U)) :=
      IsCompact.of_isClosed_subset hKc hclosedImg hsub
    have hcompA : IsCompact (closure (Sigma.mk s ⁻¹' U)) := hemb.isCompact_iff.2 hcompImg
    have hT2A : T2Space ↥(closure (Sigma.mk s ⁻¹' U)) :=
      t2Space_of_image_subset hemb _ _ hsub
    exact Engelking.isCompactSpace_iff.2 ⟨hT2A, isCompact_iff_compactSpace.1 hcompA⟩
  · -- Backward: a compact neighbourhood of `x` in `X s` maps to one of `⟨s, x⟩` in the sum.
    intro h
    rintro ⟨s, x⟩
    obtain ⟨U, ⟨hUo, hxU⟩, hK⟩ := h s x
    obtain ⟨hT2K, hcpK⟩ := Engelking.isCompactSpace_iff.1 hK
    have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hcpK
    have hcl : IsClosedEmbedding (Sigma.mk s : X s → Σ s, X s) := IsClosedEmbedding.sigmaMk
    have hop : IsOpenEmbedding (Sigma.mk s : X s → Σ s, X s) := IsOpenEmbedding.sigmaMk
    have hfc : Continuous (Sigma.mk s : X s → Σ s, X s) := continuous_sigmaMk
    refine ⟨Sigma.mk s '' U, ⟨hop.isOpenMap U hUo, ⟨x, hxU, rfl⟩⟩, ?_⟩
    rw [hcl.closure_image_eq]
    have hcompImg : IsCompact (Sigma.mk s '' closure U) := hKc.image hfc
    have hemb : IsEmbedding (Sigma.mk s : X s → Σ s, X s) := hcl.isEmbedding
    exact Engelking.isCompactSpace_iff.2
      ⟨t2Space_image hemb (closure U), isCompact_iff_compactSpace.1 hcompImg⟩

end Engelking

end I3_3_12

section I3_3_18

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.18. A Hausdorff space is a k-space if and only if a set is closed as soon as its
intersection with every compact subspace is closed in that subspace. The characterisation uses the
glossary's `IsKSpace` and the compact-subspace notion `IsCompactSpace` (§3.1). -/
theorem isKSpace_iff_isClosed_of_forall_compact_inter {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsKSpace X ↔
      ∀ A : Set X,
        (∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z)) → IsClosed A := by
  constructor
  · -- Forward: use a quotient map from a locally compact space; closedness is tested on `Y`.
    rintro hk A hA
    obtain ⟨-, Y, instY, f, hLC, hf⟩ := hk
    obtain ⟨hfc, hq⟩ := isQuotientMapping_iff.1 hf
    have hcl : IsClosed (f ⁻¹' A) := by
      refine closure_subset_iff_isClosed.1 ?_
      intro y hy
      obtain ⟨U, ⟨hUo, hyU⟩, hcomp⟩ := hLC y
      have hcpK : CompactSpace ↥(closure U) := (isCompactSpace_iff.1 hcomp).2
      have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hcpK
      have hZc : IsCompact (f '' closure U) := hKc.image hfc
      have hZcl : IsClosed (f '' closure U) := hZc.isClosed
      have hZcomp : IsCompactSpace ↥(f '' closure U) :=
        isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hZc⟩
      -- `A ∩ f(Ū)` is closed in `X`: it is closed in the compact subspace `f(Ū)`, which is closed.
      have hAZ : IsClosed (f '' closure U ∩ A) := by
        have h1 := hA (f '' closure U) hZcomp
        have h2 := hZcl.isClosedEmbedding_subtypeVal.isClosedMap _ h1
        rwa [Subtype.image_preimage_coe] at h2
      have hpre : IsClosed (f ⁻¹' (f '' closure U ∩ A)) := hAZ.preimage hfc
      have hsub : U ∩ f ⁻¹' A ⊆ f ⁻¹' (f '' closure U ∩ A) := by
        rintro w ⟨hwU, hwA⟩
        exact ⟨⟨w, subset_closure hwU, rfl⟩, hwA⟩
      have hy' : y ∈ closure (U ∩ f ⁻¹' A) := hUo.inter_closure ⟨hyU, hy⟩
      exact (closure_minimal hsub hpre hy').2
    exact ((isQuotientMap_iff_isClosed.1 hq).2 A).2 hcl
  · -- Backward: the fold map from the sum of the compact subspaces is a quotient mapping.
    intro h
    have hsum : ∀ Z : ↥(nonemptyCompactFamily X), Engelking.IsLocallyCompactSpace ↥(Z.1) := by
      intro Z x
      have hZ : Z.1.Nonempty ∧ IsCompactSpace ↥(Z.1) := Z.2
      obtain ⟨hT2, hcp⟩ := isCompactSpace_iff.1 hZ.2
      refine ⟨Set.univ, ⟨isOpen_univ, Set.mem_univ x⟩, ?_⟩
      rw [closure_univ]
      exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ⟩
    have hLC : Engelking.IsLocallyCompactSpace (Xtilde X) :=
      (isLocallyCompactSpace_sigma_iff (X := fun Z : ↥(nonemptyCompactFamily X) => ↥(Z.1))).2 hsum
    have hsurj : Function.Surjective (Xtilde.fold X) := by
      intro x
      have hx : IsCompactSpace ↥({x} : Set X) :=
        isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩
      have hmem : ({x} : Set X) ∈ nonemptyCompactFamily X :=
        ⟨Set.singleton_nonempty x, hx⟩
      exact ⟨⟨⟨{x}, hmem⟩, ⟨x, rfl⟩⟩, rfl⟩
    have hQ : IsQuotientMapping (Xtilde.fold X) := by
      refine isQuotientMapping_iff.2 ⟨Xtilde.continuous_fold X, ?_⟩
      refine isQuotientMap_iff_isClosed.2 ⟨hsurj, fun s => ⟨fun hs => hs.preimage (Xtilde.continuous_fold X), fun hs => ?_⟩⟩
      refine h s (fun Z hZ => ?_)
      by_cases hne : Z.Nonempty
      · have hmem : Z ∈ nonemptyCompactFamily X := ⟨hne, hZ⟩
        have hg : Continuous (fun z : ↥Z => (⟨⟨Z, hmem⟩, z⟩ : Xtilde X)) :=
          continuous_sigmaMk (σ := fun Z : ↥(nonemptyCompactFamily X) => ↥(Z.1)) (i := ⟨Z, hmem⟩)
        have heq : (Subtype.val ⁻¹' s : Set ↥Z) =
            (fun z : ↥Z => (⟨⟨Z, hmem⟩, z⟩ : Xtilde X)) ⁻¹' (Xtilde.fold X ⁻¹' s) := rfl
        rw [heq]
        exact hs.preimage hg
      · have hempty : IsEmpty ↥Z := ⟨fun z => hne ⟨z.1, z.2⟩⟩
        rw [Set.eq_empty_of_isEmpty (Subtype.val ⁻¹' s : Set ↥Z)]
        exact isClosed_empty
    exact ⟨inferInstance, Xtilde X, inferInstance, Xtilde.fold X, hLC, hQ⟩

end Engelking

end I3_3_18

section I3_3_19

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.19. A Hausdorff space is a k-space if and only if a set is open as soon as its
intersection with every compact subspace is open in that subspace. This is the open-set form of
3.3.18. It uses the glossary's `IsKSpace` and the compact-subspace notion `IsCompactSpace` (§3.1). -/
theorem isKSpace_iff_isOpen_of_forall_compact_inter_isOpen {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsKSpace X ↔
      ∀ A : Set X,
        (∀ Z : Set X, IsCompactSpace ↥Z → IsOpen (Subtype.val ⁻¹' A : Set ↥Z)) → IsOpen A := by
  -- Pass to complements: `A` is open iff `Aᶜ` is closed, and the traces of `Aᶜ` on
  -- compact subspaces are the complements of the traces of `A`. Then apply 3.3.18.
  rw [isKSpace_iff_isClosed_of_forall_compact_inter]
  constructor
  · intro h A hA
    have hc : IsClosed Aᶜ := by
      refine h Aᶜ (fun Z hZ => ?_)
      rw [Set.preimage_compl]
      exact (hA Z hZ).isClosed_compl
    simpa using hc.isOpen_compl
  · intro h A hA
    have ho : IsOpen Aᶜ := by
      refine h Aᶜ (fun Z hZ => ?_)
      rw [Set.preimage_compl]
      exact (hA Z hZ).isOpen_compl
    exact isOpen_compl_iff.mp ho

end Engelking

end I3_3_19

section I3_3_20

open Set Filter Topology
namespace Engelking

universe u

/-- Engelking 3.3.20. Every Hausdorff sequential space is a k-space. The glossary's `IsKSpace`
already contains the Hausdorff condition, which is also assumed here as `[T2Space X]`. -/
theorem isKSpace_of_isSequentialSpace {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : IsSequentialSpace X) : IsKSpace X := by
  -- By 3.3.18 it suffices to show that a set meeting every compact subspace in a closed set is
  -- closed. Sequentiality reduces this to showing that limits of sequences in `A` lie in `A`.
  refine (Engelking.isKSpace_iff_isClosed_of_forall_compact_inter).2 fun A hA => ?_
  refine (h A).2 fun s hs x hx => ?_
  by_contra hxA
  have hT : Tendsto s atTop (𝓝 x) := mem_seqLim_iff.1 hx
  -- The set `Z = {x} ∪ {s n}` is compact, and `s` converges to `x` inside it.
  have hK : IsCompact (insert x (range s)) := hT.isCompact_insert_range
  have hZ : IsCompactSpace ↥(insert x (range s)) := isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hK⟩
  have hcl := hA (insert x (range s)) hZ
  have hmem : ∀ n, s n ∈ insert x (range s) := fun n => mem_insert_of_mem _ (mem_range_self n)
  have hxZ : x ∈ insert x (range s) := mem_insert _ _
  have hT' : Tendsto (fun n => (⟨s n, hmem n⟩ : ↥(insert x (range s)))) atTop
      (𝓝 (⟨x, hxZ⟩ : ↥(insert x (range s)))) :=
    tendsto_subtype_rng.2 hT
  have hev : ∀ᶠ n in atTop, (⟨s n, hmem n⟩ : ↥(insert x (range s))) ∈
      Subtype.val ⁻¹' A := Filter.Eventually.of_forall fun n => hs n
  have hxcl := mem_closure_of_tendsto hT' hev
  rw [hcl.closure_eq] at hxcl
  exact hxA hxcl

/-- Engelking 3.3.20 (the "in particular" clause). Every Hausdorff first-countable space is a
k-space, using the glossary's `FirstCountable` (§1.1) and `IsKSpace` (§3.3). -/
theorem isKSpace_of_firstCountable {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : FirstCountable X) : IsKSpace X := by
  -- First countable spaces are Fréchet-Urysohn, hence sequential.
  have : FirstCountableTopology X := Engelking.firstCountable_iff.1 h
  exact isKSpace_of_isSequentialSpace (Engelking.isSequentialSpace_iff.2 inferInstance)

end Engelking

end I3_3_20

section I3_3_22

open Set Topology
namespace Engelking

universe u

/-- Helper: the image of the trace of `A` under the restriction of `f` to `f⁻¹(Z)` is the trace
of `f(A)` on `Z`. -/
private theorem restrictPreimage_image_val {X : Type*} {Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (Z : Set Y) (A : Set X) :
    Set.restrictPreimage Z f '' (Subtype.val ⁻¹' A) = (Subtype.val : Z → Y) ⁻¹' (f '' A) := by
  ext z
  constructor
  · rintro ⟨w, hw, rfl⟩
    exact ⟨w.1, hw, rfl⟩
  · rintro ⟨x, hx, hfx⟩
    have hxZ : x ∈ f ⁻¹' Z := by
      show f x ∈ Z
      rw [hfx]
      exact z.2
    exact ⟨⟨x, hxZ⟩, hx, Subtype.ext hfx⟩

/-- Helper: a compact set of a Hausdorff space is a compact space in Engelking's sense. -/
private theorem isCompactSpace_of_isCompact {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    {K : Set Y} (hK : IsCompact K) : IsCompactSpace ↥K :=
  isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hK⟩

/-- Helper: a compact subspace in Engelking's sense is compact. -/
private theorem isCompact_of_isCompactSpace_I3_3_22 {Y : Type u} [TopologicalSpace Y] {K : Set Y}
    (hK : IsCompactSpace ↥K) : IsCompact K :=
  isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hK).2

/-- Helper: the map `K → g '' K` sending `k` to its image. -/
private def restrictImage {W : Type*} {Y : Type*} (g : W → Y) (K : Set W) : K → g '' K :=
  fun k => ⟨g k.1, mem_image_of_mem g k.2⟩

private theorem continuous_restrictImage {W : Type*} {Y : Type*} [TopologicalSpace W]
    [TopologicalSpace Y] {g : W → Y} (hg : Continuous g) (K : Set W) :
    Continuous (restrictImage g K) :=
  (hg.comp continuous_subtypeVal).subtype_mk _

/-- Helper: a k-space (Hausdorff quotient of a locally compact space) is compactly coherent,
i.e. a set is closed as soon as its trace on every compact set is closed. -/
private theorem compactlyCoherentSpace_of_isKSpace {Y : Type u} [TopologicalSpace Y]
    (hY : IsKSpace Y) : CompactlyCoherentSpace Y := by
  obtain ⟨-, W, _hWt, g, hW, hg⟩ := hY
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  refine CompactlyCoherentSpace.of_isClosed fun B hB => ?_
  apply hgq.isCoinducing.isClosed_preimage.1
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hW x
  set K := closure U with hK_def
  have hKc : IsCompact K := isCompact_of_isCompactSpace_I3_3_22 hc
  have hKn : K ∈ 𝓝 x := Filter.mem_of_superset (hUo.mem_nhds hxU) subset_closure
  have hcl : IsClosed (Subtype.val ⁻¹' B : Set (g '' K)) := hB _ (hKc.image hgc)
  have hcl2 : IsClosed (restrictImage g K ⁻¹' (Subtype.val ⁻¹' B) : Set K) :=
    hcl.preimage (continuous_restrictImage hgc K)
  have hopen : IsOpen ((Subtype.val : K → W) ⁻¹' (g ⁻¹' B)ᶜ) := isOpen_compl_iff.2 hcl2
  obtain ⟨V, hV, hVK⟩ := isOpen_induced_iff.1 hopen
  have hxK : x ∈ K := mem_of_mem_nhds hKn
  refine Filter.mem_of_superset
    (IsOpen.mem_nhds (hV.inter isOpen_interior) ⟨?_, mem_interior_iff_mem_nhds.2 hKn⟩) ?_
  · have hmem : (⟨x, hxK⟩ : K) ∈ (Subtype.val : K → W) ⁻¹' V := by
      rw [hVK]
      exact hx
    exact hmem
  · rintro y ⟨hyV, hyI⟩
    have hyK : y ∈ K := interior_subset hyI
    have hmem : (⟨y, hyK⟩ : K) ∈ (Subtype.val : K → W) ⁻¹' V := hyV
    rw [hVK] at hmem
    exact hmem

/-- Engelking 3.3.22 (closed case). For a continuous map `f` into a k-space `Y`, `f` is a closed
mapping exactly when each restriction of `f` to the full preimage of a compact subspace `Z ⊆ Y` is a closed mapping. -/
theorem isClosedMapping_iff_restrictPreimage_isClosedMapping
    {X : Type*} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsKSpace Y) {f : X → Y} (hf : Continuous f) :
    IsClosedMapping f ↔
      ∀ Z : Set Y, IsCompactSpace ↥Z → IsClosedMapping (Set.restrictPreimage Z f) := by
  have := compactlyCoherentSpace_of_isKSpace hY
  have hT2 : T2Space Y := hY.1
  constructor
  · intro hcl Z _
    exact isClosedMapping_restrict_preimage_of_isClosedMapping hcl Z
  · intro h
    refine ⟨hf, fun A hA => ?_⟩
    refine (CompactlyCoherentSpace.isClosed_iff (f '' A)).2 fun K hK => ?_
    have key := (h K (isCompactSpace_of_isCompact hK)).2 (Subtype.val ⁻¹' A)
      (hA.preimage continuous_subtypeVal)
    rw [restrictPreimage_image_val] at key
    exact key

/-- Engelking 3.3.22 (open case). For a continuous map `f` into a k-space `Y`, `f` is an open
mapping exactly when each restriction of `f` to the full preimage of a compact subspace `Z ⊆ Y` is an open mapping. -/
theorem isOpenMapping_iff_restrictPreimage_isOpenMapping
    {X : Type*} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsKSpace Y) {f : X → Y} (hf : Continuous f) :
    IsOpenMapping f ↔
      ∀ Z : Set Y, IsCompactSpace ↥Z → IsOpenMapping (Set.restrictPreimage Z f) := by
  have := compactlyCoherentSpace_of_isKSpace hY
  have hT2 : T2Space Y := hY.1
  constructor
  · intro hop Z _
    exact isOpenMapping_restrict_preimage_of_isOpenMapping hop Z
  · intro h
    refine ⟨hf, fun A hA => ?_⟩
    refine CompactlyCoherentSpace.isOpen_iff.2 fun K hK => ?_
    have key := (h K (isCompactSpace_of_isCompact hK)).2 (Subtype.val ⁻¹' A)
      (hA.preimage continuous_subtypeVal)
    rw [restrictPreimage_image_val] at key
    exact key

/-- Engelking 3.3.22 (quotient case). For a continuous map `f` into a k-space `Y`, `f` is a
quotient mapping exactly when each restriction of `f` to the full preimage of a compact subspace
`Z ⊆ Y` is a quotient mapping. -/
theorem isQuotientMapping_iff_restrictPreimage_isQuotientMapping
    {X : Type*} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsKSpace Y) {f : X → Y} (hf : Continuous f) :
    IsQuotientMapping f ↔
      ∀ Z : Set Y, IsCompactSpace ↥Z → IsQuotientMapping (Set.restrictPreimage Z f) := by
  have := compactlyCoherentSpace_of_isKSpace hY
  have hT2 : T2Space Y := hY.1
  constructor
  · intro hq Z hZ
    have hZc : IsClosed (Z : Set Y) := (isCompact_of_isCompactSpace_I3_3_22 hZ).isClosed
    exact isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen f hq Z (Or.inl hZc)
  · intro h
    refine isQuotientMapping_iff.2 ⟨hf, ?_⟩
    have hsurj : Function.Surjective f := by
      intro y
      obtain ⟨x, hx⟩ := (isQuotientMapping_iff.1
        (h {y} (isCompactSpace_of_isCompact isCompact_singleton))).2.surjective
        ⟨y, Set.mem_singleton y⟩
      exact ⟨x.1, congrArg Subtype.val hx⟩
    refine ⟨Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed fun s =>
      ⟨fun hs => ?_, fun hs => hs.preimage hf⟩, hsurj⟩
    refine (CompactlyCoherentSpace.isClosed_iff s).2 fun K hK => ?_
    have hqK := isQuotientMapping_iff.1 (h K (isCompactSpace_of_isCompact hK))
    have hcl : IsClosed (Subtype.val ⁻¹' (f ⁻¹' s) : Set (f ⁻¹' K)) := hs.preimage continuous_subtypeVal
    exact hqK.2.isCoinducing.isClosed_preimage.1 hcl

end Engelking

end I3_3_22

section I3_3_25

open Set Topology
namespace Engelking

universe u

/-- Restricting a quotient witness `f : Y → X` of a k-space to the preimage of a closed or open
set `B ⊆ X` gives a quotient witness for the subspace `B`. The preimage `f⁻¹(B)` is locally compact
by 3.3.8, since it is closed (resp. open) in the locally compact space `Y`. -/
private theorem isKSpace_subtype_of_closed_or_open {X : Type u} [TopologicalSpace X]
    (hX : IsKSpace X) (B : Set X) (hB : IsClosed B ∨ IsOpen B) :
    IsKSpace ↥B := by
  obtain ⟨hT2, Y, tY, f, hY, hf⟩ := hX
  have : T2Space X := hT2
  refine ⟨inferInstance, ↥(f ⁻¹' B), inferInstance, B.restrictPreimage f, ?_,
    isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen f hf B hB⟩
  rcases hB with hBc | hBo
  · -- `f⁻¹(B)` is closed in `Y`, and `f⁻¹(B) = f⁻¹(B) ∩ Y`.
    exact isLocallyCompactSpace_subspace_of_closed_inter_open hY (f ⁻¹' B)
      ⟨f ⁻¹' B, univ, hBc.preimage (isQuotientMapping_iff.1 hf).1, isOpen_univ,
        (inter_univ _).symm⟩
  · -- `f⁻¹(B)` is open in `Y`, and `f⁻¹(B) = Y ∩ f⁻¹(B)`.
    exact isLocallyCompactSpace_subspace_of_closed_inter_open hY (f ⁻¹' B)
      ⟨univ, f ⁻¹' B, isClosed_univ, hBo.preimage (isQuotientMapping_iff.1 hf).1,
        (univ_inter _).symm⟩

/-- Engelking 3.3.25 (closed part). Being a k-space is hereditary with respect to closed subsets:
every closed subspace of a k-space is a k-space. -/
theorem isKSpace_subtype_of_isClosed {X : Type u} [TopologicalSpace X] (hX : IsKSpace X)
    (F : Set X) (hF : IsClosed F) :
    IsKSpace ↥F :=
  isKSpace_subtype_of_closed_or_open hX F (Or.inl hF)

/-- Engelking 3.3.25 (open part). Being a k-space is hereditary with respect to open subsets:
every open subspace of a k-space is a k-space. -/
theorem isKSpace_subtype_of_isOpen {X : Type u} [TopologicalSpace X] (hX : IsKSpace X)
    (V : Set X) (hV : IsOpen V) :
    IsKSpace ↥V :=
  isKSpace_subtype_of_closed_or_open hX V (Or.inr hV)

end Engelking

end I3_3_25

section I3_3_26

open Set Topology
namespace Engelking

universe u v

/-- Helper: the image of a Hausdorff set `K` under an embedding `f` is Hausdorff. -/
private theorem t2Space_image_sum {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : IsEmbedding f) (K : Set Y) [T2Space K] : T2Space ↥(f '' K) := by
  have key : ∀ c : ↥(f '' K), ∃ y, y ∈ K ∧ f y = c.1 := fun c => c.2
  let g : ↥(f '' K) → ↥K := fun c => ⟨Classical.choose (key c), (Classical.choose_spec (key c)).1⟩
  have hcomp : f ∘ (Subtype.val ∘ g) = (Subtype.val : ↥(f '' K) → Z) := by
    funext c
    exact (Classical.choose_spec (key c)).2
  have h1 : IsEmbedding (Subtype.val ∘ g) := (hf.of_comp_iff).1 (by
    rw [hcomp]
    exact IsEmbedding.subtypeVal)
  have h2 : IsEmbedding g := (IsEmbedding.subtypeVal.of_comp_iff).1 h1
  exact h2.t2Space

/-- Helper: a sum of locally compact spaces over an index type in a universe possibly smaller than
the index universe is locally compact (the argument of 3.3.12, with the universes separated). -/
private theorem isLocallyCompactSpace_sigma_of_summands {S : Type v} {Y : S → Type u}
    [∀ s, TopologicalSpace (Y s)] (h : ∀ s, Engelking.IsLocallyCompactSpace (Y s)) :
    Engelking.IsLocallyCompactSpace (Σ s, Y s) := by
  rintro ⟨s, y⟩
  obtain ⟨U, ⟨hUo, hyU⟩, hK⟩ := h s y
  obtain ⟨hT2K, hcpK⟩ := Engelking.isCompactSpace_iff.1 hK
  have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hcpK
  have hcl : IsClosedEmbedding (Sigma.mk s : Y s → Σ s, Y s) := IsClosedEmbedding.sigmaMk
  have hop : IsOpenEmbedding (Sigma.mk s : Y s → Σ s, Y s) := IsOpenEmbedding.sigmaMk
  have hfc : Continuous (Sigma.mk s : Y s → Σ s, Y s) := continuous_sigmaMk
  refine ⟨Sigma.mk s '' U, ⟨hop.isOpenMap U hUo, ⟨y, hyU, rfl⟩⟩, ?_⟩
  rw [hcl.closure_image_eq]
  have hcompImg : IsCompact (Sigma.mk s '' closure U) := hKc.image hfc
  have hemb : IsEmbedding (Sigma.mk s : Y s → Σ s, Y s) := hcl.isEmbedding
  exact Engelking.isCompactSpace_iff.2
    ⟨t2Space_image_sum hemb (closure U), isCompact_iff_compactSpace.1 hcompImg⟩

/-- Engelking 3.3.26. A topological sum of a family of spaces is a k-space exactly when every
summand is a k-space. The sum is Mathlib's `Sigma` type, with the glossary's `IsKSpace`. The
index type `S` may be of any size; the sum then lives in the universe `max u v`. -/
theorem isKSpace_sigma_iff {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    IsKSpace (Σ s, X s) ↔ ∀ s, IsKSpace (X s) := by
  constructor
  · intro hk s
    have : T2Space (Σ s, X s) := hk.1
    have hcl : IsClosedEmbedding (Sigma.mk s : X s → Σ s, X s) := IsClosedEmbedding.sigmaMk
    have hemb : IsEmbedding (Sigma.mk s : X s → Σ s, X s) := hcl.isEmbedding
    have : T2Space (X s) := hemb.t2Space
    refine isKSpace_iff_isClosed_of_forall_compact_inter.2 ?_
    intro B hB
    -- The image of `B` in the sum is closed, by the compact-subspace test on the sum.
    have hImg : IsClosed (Sigma.mk s '' B) := by
      refine (isKSpace_iff_isClosed_of_forall_compact_inter.1 hk) _ ?_
      intro Z' hZ'
      have hZc : IsCompact Z' := isCompact_iff_compactSpace.2 hZ'.2
      have hpre : IsCompact (Sigma.mk s ⁻¹' Z' : Set (X s)) :=
        hcl.isProperMap.isCompact_preimage hZc
      have hcompZ : Engelking.IsCompactSpace ↥(Sigma.mk s ⁻¹' Z' : Set (X s)) :=
        Engelking.isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hpre⟩
      have : CompactSpace ↥(Sigma.mk s ⁻¹' Z' : Set (X s)) := isCompact_iff_compactSpace.1 hpre
      have hCcpt : IsCompact (Subtype.val ⁻¹' B : Set ↥(Sigma.mk s ⁻¹' Z' : Set (X s))) :=
        (hB _ hcompZ).isCompact
      let φ : ↥(Sigma.mk s ⁻¹' Z' : Set (X s)) → ↥Z' :=
        fun z => ⟨Sigma.mk s z.1, z.2⟩
      have hφ : Continuous φ :=
        Continuous.subtype_mk (continuous_sigmaMk.comp continuous_subtypeVal) _
      have hclosedImg : IsClosed (φ '' (Subtype.val ⁻¹' B)) :=
        (hCcpt.image hφ).isClosed
      have hset : (Subtype.val ⁻¹' (Sigma.mk s '' B) : Set ↥Z') = φ '' (Subtype.val ⁻¹' B) := by
        ext ⟨w, hw⟩
        constructor
        · intro h
          obtain ⟨b, hb, hbw⟩ := h
          subst hbw
          exact ⟨⟨b, hw⟩, hb, rfl⟩
        · rintro ⟨z, hz, hzeq⟩
          have hw : Sigma.mk s z.1 = w := congrArg Subtype.val hzeq
          exact ⟨z.1, hz, hw⟩
      rw [hset]
      exact hclosedImg
    have h2 : IsClosed (Sigma.mk s ⁻¹' (Sigma.mk s '' B)) := hImg.preimage continuous_sigmaMk
    rwa [hemb.injective.preimage_image] at h2
  · intro h
    choose Y instY f hLC hQ using fun s => (h s).2
    have : ∀ s, T2Space (X s) := fun s => (h s).1
    have hcont : Continuous (fun p : Σ s, Y s => (⟨p.1, f p.1 p.2⟩ : Σ s, X s)) := by
      refine continuous_sigma_iff.2 fun s => ?_
      exact continuous_sigmaMk.comp (isQuotientMapping_iff.1 (hQ s)).1
    have hqm : IsQuotientMap (fun p : Σ s, Y s => (⟨p.1, f p.1 p.2⟩ : Σ s, X s)) := by
      rw [isQuotientMap_iff_isClosed]
      refine ⟨fun ⟨s, x⟩ => ?_, fun B => ?_⟩
      · obtain ⟨y, hy⟩ := (isQuotientMapping_iff.1 (hQ s)).2.surjective x
        exact ⟨⟨s, y⟩, by simp [hy]⟩
      · constructor
        · intro hB
          exact hB.preimage hcont
        · intro hB
          rw [isClosed_sigma_iff]
          intro s
          have hs : IsClosed (f s ⁻¹' (Sigma.mk s ⁻¹' B)) := hB.preimage continuous_sigmaMk
          exact ((isQuotientMap_iff_isClosed.1 (isQuotientMapping_iff.1 (hQ s)).2).2 _).mpr hs
    exact ⟨inferInstance, Σ s, Y s, inferInstance, fun p => ⟨p.1, f p.1 p.2⟩,
      isLocallyCompactSpace_sigma_of_summands hLC, isQuotientMapping_iff.2 ⟨hcont, hqm⟩⟩

end Engelking

end I3_3_26

section I3_3_28

open Set Topology
namespace Engelking

universe u₁ u₂ v₁ v₂

/-! Helpers. The book's argument is in three steps: (a) a product with a compact factor, (b) a
product with a locally compact first factor, (c) the general case via a locally compact cover.
Step (a) is proved below by reducing to compact subsets (the k-space property) and to the
compact case of the Whitehead theorem. The lemmas are copied in the universes they need, so that
this file does not depend on the files that come after 3.3.28. -/

/-- Helper (Whitehead, tube-lemma form): a point of an open set `A` in a locally compact space has
a compact set `K ⊆ A` containing an open neighbourhood `U` of it. -/
private lemma exists_open_compact_between_28 {X : Type*} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {A : Set X} (hA : IsOpen A) {x : X} (hx : x ∈ A) :
    ∃ U K : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact K ∧ U ⊆ K ∧ K ⊆ A := by
  obtain ⟨U₀, ⟨hU₀o, hxU₀⟩, hc⟩ := hX x
  obtain ⟨hT2, hcpt⟩ := isCompactSpace_iff.1 hc
  have : CompactSpace ↥(closure U₀) := hcpt
  have : T2Space ↥(closure U₀) := hT2
  let x' : ↥(closure U₀) := ⟨x, subset_closure hxU₀⟩
  have hO' : IsOpen (Subtype.val ⁻¹' A : Set ↥(closure U₀)) :=
    hA.preimage continuous_subtypeVal
  obtain ⟨C', hC'c, hx'C', hC'O⟩ := exists_compact_subset hO' (show x' ∈ Subtype.val ⁻¹' A from hx)
  have hC : IsCompact (Subtype.val '' C' : Set X) := hC'c.image continuous_subtypeVal
  have hnhd : C' ∈ 𝓝 x' := mem_interior_iff_mem_nhds.1 hx'C'
  obtain ⟨u, hu, huC⟩ := (mem_nhds_subtype _ x' C').1 hnhd
  obtain ⟨t, htu, hto, hxt⟩ := mem_nhds_iff.1 hu
  refine ⟨t ∩ U₀, Subtype.val '' C', hto.inter hU₀o, ⟨hxt, hxU₀⟩, hC, ?_, ?_⟩
  · rintro y ⟨hyt, hyU₀⟩
    refine ⟨⟨y, subset_closure hyU₀⟩, huC (htu hyt), rfl⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact hC'O hs

/-- Helper (Whitehead theorem, left locally compact factor): if `X` is locally compact and
`g` is a quotient mapping, then `id_X × g` is a quotient mapping. -/
private theorem isQuotientMapping_prodMap_id_lc_28 {X : Type*} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {Y : Type*} [TopologicalSpace Y] {Z : Type*}
    [TopologicalSpace Z] {g : Y → Z} (hg : IsQuotientMapping g) :
    IsQuotientMapping (Prod.map (id : X → X) g) := by
  have hgq : IsQuotientMap g := (isQuotientMapping_iff.1 hg).2
  have hgc : Continuous g := (isQuotientMapping_iff.1 hg).1
  have hf : Continuous (Prod.map (id : X → X) g) := continuous_id.prodMap hgc
  have hsurj : Function.Surjective (Prod.map (id : X → X) g) :=
    Function.Surjective.prodMap Function.surjective_id hgq.surjective
  refine isQuotientMapping_iff.2 ⟨hf, ?_⟩
  refine ⟨IsCoinducing.of_isOpen_preimage_iff_isOpen fun W => ⟨fun hW => ?_, fun hW => hW.preimage hf⟩, hsurj⟩
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨x0, z0⟩ hz
  obtain ⟨y0, rfl⟩ := hgq.surjective z0
  have hA : IsOpen {x : X | (x, y0) ∈ Prod.map (id : X → X) g ⁻¹' W} :=
    hW.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨U, K, hUo, hx0U, hKc, hUK, hKA⟩ :=
    exists_open_compact_between_28 hX hA
      (show x0 ∈ {x : X | (x, y0) ∈ Prod.map (id : X → X) g ⁻¹' W} from hz)
  obtain ⟨V, hV⟩ : ∃ V : Set Z, V = {z | ∀ x ∈ K, (x, z) ∈ W} := ⟨_, rfl⟩
  have hVmem : ∀ z, z ∈ V ↔ ∀ x ∈ K, (x, z) ∈ W := by
    intro z
    rw [hV]
    rfl
  have hGopen : IsOpen (g ⁻¹' V) := by
    rw [isOpen_iff_forall_mem_open]
    intro y hy
    rw [Set.mem_preimage, hVmem] at hy
    have hsub : K ×ˢ ({y} : Set Y) ⊆ Prod.map (id : X → X) g ⁻¹' W := by
      rintro ⟨x, y'⟩ ⟨hxK, hy'⟩
      rw [Set.mem_singleton_iff] at hy'
      subst hy'
      exact hy x hxK
    obtain ⟨u, v, _, hv, hKu, hyv, huv⟩ :=
      generalized_tube_lemma hKc isCompact_singleton hW hsub
    refine ⟨v, fun y' hy' => ?_, hv, hyv (Set.mem_singleton y)⟩
    rw [Set.mem_preimage, hVmem]
    intro x hxK
    exact huv (show (x, y') ∈ u ×ˢ v from ⟨hKu hxK, hy'⟩)
  refine ⟨U ×ˢ V, ?_, ?_, ?_⟩
  · rintro ⟨x, z⟩ ⟨hx, hz'⟩
    exact (hVmem z).1 hz' x (hUK hx)
  · exact hUo.prod (hgq.isCoinducing.isOpen_preimage.1 hGopen)
  · exact ⟨hx0U, (hVmem _).2 (fun x hx => hKA hx)⟩

/-- Helper: the mirror image of the previous lemma, with the locally compact factor on the right.
It follows from the previous lemma by conjugating with the swap homeomorphism. -/
private theorem isQuotientMapping_prodMap_id_right_28 {X : Type*} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {Y : Type*} [TopologicalSpace Y] {Z : Type*}
    [TopologicalSpace Z] {g : Y → Z} (hg : IsQuotientMapping g) :
    IsQuotientMapping (Prod.map g (id : X → X)) := by
  obtain ⟨hc, hq⟩ := isQuotientMapping_iff.1 (isQuotientMapping_prodMap_id_lc_28 hX hg)
  have hsw : Prod.map g (id : X → X) = Prod.swap ∘ Prod.map (id : X → X) g ∘ Prod.swap := by
    funext p
    rfl
  rw [hsw]
  exact isQuotientMapping_iff.2
    ⟨continuous_swap.comp (hc.comp continuous_swap),
      (Homeomorph.prodComm _ _).isQuotientMap.comp (hq.comp (Homeomorph.prodComm _ _).isQuotientMap)⟩

/-- Helper: a composite of quotient mappings is a quotient mapping. -/
private theorem isQuotientMapping_comp_28 {X : Type*} [TopologicalSpace X] {Y : Type*}
    [TopologicalSpace Y] {Z : Type*} [TopologicalSpace Z] {f : X → Y} {g : Y → Z}
    (hf : IsQuotientMapping f) (hg : IsQuotientMapping g) : IsQuotientMapping (g ∘ f) :=
  isQuotientMapping_iff.2
    ⟨(isQuotientMapping_iff.1 hg).1.comp (isQuotientMapping_iff.1 hf).1,
      (isQuotientMapping_iff.1 hg).2.comp (isQuotientMapping_iff.1 hf).2⟩

/-- Helper: a k-space is compactly coherent, i.e. a set is closed as soon as its trace on every
compact set is closed. -/
private theorem compactlyCoherentSpace_of_isKSpace_28 {Y : Type*} [TopologicalSpace Y]
    (hY : IsKSpace Y) : CompactlyCoherentSpace Y := by
  obtain ⟨hT2, W, _hWt, g, hW, hg⟩ := hY
  have : T2Space Y := hT2
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  refine CompactlyCoherentSpace.of_isClosed fun B hB => ?_
  apply hgq.isCoinducing.isClosed_preimage.1
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hW x
  set K := closure U with hK_def
  have hKc : IsCompact K := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2
  have hKn : K ∈ 𝓝 x := Filter.mem_of_superset (hUo.mem_nhds hxU) subset_closure
  have hcl : IsClosed (Subtype.val ⁻¹' B : Set (g '' K)) := hB _ (hKc.image hgc)
  have hcl2 : IsClosed ((fun k : K => (⟨g k.1, mem_image_of_mem g k.2⟩ : g '' K)) ⁻¹'
      (Subtype.val ⁻¹' B : Set (g '' K)) : Set K) :=
    hcl.preimage ((hgc.comp continuous_subtypeVal).subtype_mk _)
  have hopen : IsOpen ((Subtype.val : K → W) ⁻¹' (g ⁻¹' B)ᶜ) := isOpen_compl_iff.2 hcl2
  obtain ⟨V, hV, hVK⟩ := isOpen_induced_iff.1 hopen
  have hxK : x ∈ K := mem_of_mem_nhds hKn
  refine Filter.mem_of_superset
    (IsOpen.mem_nhds (hV.inter isOpen_interior) ⟨?_, mem_interior_iff_mem_nhds.2 hKn⟩) ?_
  · have hmem : (⟨x, hxK⟩ : K) ∈ (Subtype.val : K → W) ⁻¹' V := by
      rw [hVK]
      exact hx
    exact hmem
  · rintro y ⟨hyV, hyI⟩
    have hyK : y ∈ K := interior_subset hyI
    have hmem : (⟨y, hyK⟩ : K) ∈ (Subtype.val : K → W) ⁻¹' V := hyV
    rw [hVK] at hmem
    exact hmem

/-- Helper (step (a) of the book): if `T × X` is a k-space and `g` is a quotient mapping, then
`g × id_X` is a quotient mapping. The book reduces to compact subsets: every compact set `K` of
`T × X` lies in `T × S` with `S` the (compact) projection of `K` to `X`, and there the map is the
Whitehead product of a quotient with the identity of a compact space. -/
private theorem isQuotientMapping_prodMap_id_of_isKSpace_28 {T : Type*} [TopologicalSpace T]
    {X : Type*} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
    (hk : IsKSpace (T × X)) {g : Y → T} (hg : IsQuotientMapping g) :
    IsQuotientMapping (Prod.map g (id : X → X)) := by
  have hcc := compactlyCoherentSpace_of_isKSpace_28 hk
  have hT2 : T2Space (T × X) := hk.1
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  have hcont : Continuous (Prod.map g (id : X → X)) := hgc.prodMap continuous_id
  have hsurj : Function.Surjective (Prod.map g (id : X → X)) :=
    Function.Surjective.prodMap hgq.surjective Function.surjective_id
  refine isQuotientMapping_iff.2 ⟨hcont, ⟨Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed
    fun F => ⟨fun hF => ?_, fun hF => hF.preimage hcont⟩, hsurj⟩⟩
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hK
  rcases K.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · have : IsEmpty ↥(∅ : Set (T × X)) := Set.isEmpty_coe_sort.2 rfl
    rw [Set.eq_empty_of_isEmpty (Subtype.val ⁻¹' F : Set (↥(∅ : Set (T × X))))]
    exact isClosed_empty
  -- from a point `(t, x₀)` of `K`, the space `X` embeds in `T × X`, so `X` is Hausdorff
  have hXT2 : T2Space X :=
    (isEmbedding_prodMkRight p.1).t2Space (X := X) (Y := T × X)
  set S : Set X := Prod.snd '' K with hS_def
  have hSc : IsCompact S := hK.image continuous_snd
  have : CompactSpace ↥S := isCompact_iff_compactSpace.1 hSc
  have : T2Space ↥S := inferInstance
  have hSlc : IsLocallyCompactSpace ↥S :=
    isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
  -- the restricted map `Y × S → T × S` is quotient
  have hq : IsQuotientMap (Prod.map g (id : ↥S → ↥S)) :=
    (isQuotientMapping_iff.1 (isQuotientMapping_prodMap_id_right_28 hSlc hg)).2
  -- the preimage of `F` in `T × S`
  have hF' : IsClosed ((fun q : T × ↥S => (q.1, q.2.1)) ⁻¹' F) := by
    apply hq.isCoinducing.isClosed_preimage.1
    have : (Prod.map g (id : ↥S → ↥S)) ⁻¹' ((fun q : T × ↥S => (q.1, q.2.1)) ⁻¹' F) =
        (Prod.map (id : Y → Y) (Subtype.val : ↥S → X)) ⁻¹' (Prod.map g (id : X → X) ⁻¹' F) := by
      ext q
      rfl
    rw [this]
    exact hF.preimage (continuous_id.prodMap continuous_subtypeVal)
  -- the map `K → T × S`
  have hφ : Continuous (fun k : ↥K => ((k : T × X).1,
      (⟨(k : T × X).2, ⟨(k : T × X), k.2, rfl⟩⟩ : ↥S))) :=
    (continuous_fst.comp continuous_subtypeVal).prodMk
      ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)
  have hset : (Subtype.val ⁻¹' F : Set ↥K) =
      (fun k : ↥K => ((k : T × X).1,
        (⟨(k : T × X).2, ⟨(k : T × X), k.2, rfl⟩⟩ : ↥S))) ⁻¹'
        ((fun q : T × ↥S => (q.1, q.2.1)) ⁻¹' F) := by
    ext k
    rfl
  rw [hset]
  exact hF'.preimage hφ

/-- Helper (step (b) of the book): if `X₁` is locally compact, `f₁` and `f₂` are quotient mappings
and `Y₁ × Y₂` is a k-space, then `f₁ × f₂` is a quotient mapping. It factors as
`(f₁ × id) ∘ (id × f₂)`: the second factor is quotient by the Whitehead argument since `X₁` is
locally compact, the first by step (a). -/
private theorem isQuotientMapping_prodMap_of_lc_28 {X₁ : Type u₁} [TopologicalSpace X₁]
    (hX₁ : IsLocallyCompactSpace X₁) {X₂ : Type u₂} [TopologicalSpace X₂] {Y₁ : Type v₁}
    [TopologicalSpace Y₁] {Y₂ : Type v₂} [TopologicalSpace Y₂] {f₁ : X₁ → Y₁} {f₂ : X₂ → Y₂}
    (hf₁ : IsQuotientMapping f₁) (hf₂ : IsQuotientMapping f₂) (hY : IsKSpace (Y₁ × Y₂)) :
    IsQuotientMapping (Prod.map f₁ f₂) := by
  have h1 : IsQuotientMapping (Prod.map (id : X₁ → X₁) f₂) :=
    isQuotientMapping_prodMap_id_lc_28 hX₁ hf₂
  have h2 : IsQuotientMapping (Prod.map f₁ (id : Y₂ → Y₂)) :=
    isQuotientMapping_prodMap_id_of_isKSpace_28 hY hf₁
  have hcomp : Prod.map f₁ f₂ = Prod.map f₁ (id : Y₂ → Y₂) ∘ Prod.map (id : X₁ → X₁) f₂ := by
    funext p
    rfl
  rw [hcomp]
  exact isQuotientMapping_comp_28 h1 h2

/-- Engelking 3.3.28. Product of two quotient mappings: if `f₁` and `f₂` are quotient mappings and
`X₁` and `Y₁ × Y₂` are k-spaces, then `f₁ × f₂` is a quotient mapping. The four spaces are kept in
separate universes. -/
theorem isQuotientMapping_prodMap_of_isKSpace
    {X₁ : Type u₁} {X₂ : Type u₂} {Y₁ : Type v₁} {Y₂ : Type v₂}
    [TopologicalSpace X₁] [TopologicalSpace X₂] [TopologicalSpace Y₁] [TopologicalSpace Y₂]
    {f₁ : X₁ → Y₁} {f₂ : X₂ → Y₂}
    (hf₁ : IsQuotientMapping f₁) (hf₂ : IsQuotientMapping f₂)
    (hX₁ : IsKSpace X₁) (hY : IsKSpace (Y₁ × Y₂)) :
    IsQuotientMapping (Prod.map f₁ f₂) := by
  -- step (c): a k-space is a quotient of a locally compact space `X'`
  obtain ⟨-, X', _, f', hX', hf'⟩ := hX₁
  have hlc : IsQuotientMapping (Prod.map (f₁ ∘ f') f₂) :=
    isQuotientMapping_prodMap_of_lc_28 hX' (isQuotientMapping_comp_28 hf' hf₁) hf₂ hY
  have hcomp : Prod.map (f₁ ∘ f') f₂ = Prod.map f₁ f₂ ∘ Prod.map f' (id : X₂ → X₂) := by
    funext p
    rfl
  rw [hcomp] at hlc
  exact isQuotientMapping_of_isQuotientMapping_comp _
    (Prod.map f₁ f₂)
    ((isQuotientMapping_iff.1 hf').1.prodMap continuous_id)
    ((isQuotientMapping_iff.1 hf₁).1.prodMap (isQuotientMapping_iff.1 hf₂).1) hlc

end Engelking

end I3_3_28

section I3_3_D_lemma_id_times_quotient

open Set Topology
namespace Engelking

universe u

/-- Helper: a compact subspace in Engelking's sense is compact. -/
private theorem isCompact_of_isCompactSpace_lemma {Y : Type u} [TopologicalSpace Y] {K : Set Y}
    (hK : IsCompactSpace ↥K) : IsCompact K :=
  isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hK).2

/-- Helper: a k-space is compactly coherent, i.e. a set is closed as soon as its trace on every
compact set is closed. -/
private theorem compactlyCoherentSpace_of_isKSpace_lemma {Y : Type u} [TopologicalSpace Y]
    (hY : IsKSpace Y) : CompactlyCoherentSpace Y := by
  obtain ⟨-, W, _hWt, g, hW, hg⟩ := hY
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  refine CompactlyCoherentSpace.of_isClosed fun B hB => ?_
  apply hgq.isCoinducing.isClosed_preimage.1
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hW x
  set K := closure U with hK_def
  have hKc : IsCompact K := isCompact_of_isCompactSpace_lemma hc
  have hKn : K ∈ 𝓝 x := Filter.mem_of_superset (hUo.mem_nhds hxU) subset_closure
  have hcl : IsClosed (Subtype.val ⁻¹' B : Set (g '' K)) := hB _ (hKc.image hgc)
  have hcl2 : IsClosed ((fun k : K => (⟨g k.1, mem_image_of_mem g k.2⟩ : g '' K)) ⁻¹'
      (Subtype.val ⁻¹' B) : Set K) :=
    hcl.preimage ((hgc.comp continuous_subtypeVal).subtype_mk _)
  have hopen : IsOpen ((Subtype.val : K → W) ⁻¹' (g ⁻¹' B)ᶜ) := isOpen_compl_iff.2 hcl2
  obtain ⟨V, hV, hVK⟩ := isOpen_induced_iff.1 hopen
  have hxK : x ∈ K := mem_of_mem_nhds hKn
  refine Filter.mem_of_superset
    (IsOpen.mem_nhds (hV.inter isOpen_interior) ⟨?_, mem_interior_iff_mem_nhds.2 hKn⟩) ?_
  · have hmem : (⟨x, hxK⟩ : K) ∈ (Subtype.val : K → W) ⁻¹' V := by
      rw [hVK]
      exact hx
    exact hmem
  · rintro y ⟨hyV, hyI⟩
    have hyK : y ∈ K := interior_subset hyI
    have hmem : (⟨y, hyK⟩ : K) ∈ (Subtype.val : K → W) ⁻¹' V := hyV
    rw [hVK] at hmem
    exact hmem

/-- Engelking 3.3.D.lemma-id-times-quotient. If the product `X × T` is a k-space, then for every
quotient mapping `g : Y → T` the map `id_X × g : X × Y → X × T` is a quotient mapping.

The spaces `X`, `T`, `Y` are taken in the single universe `u`, because the glossary's
`IsQuotientMapping` fixes its domain universe and `IsKSpace` fixes the universe of its argument (D6). -/
theorem isQuotientMapping_prod_map_id_of_isKSpace_prod {X T Y : Type u}
    [TopologicalSpace X] [TopologicalSpace T] [TopologicalSpace Y]
    (hk : IsKSpace (X × T)) {g : Y → T} (hg : IsQuotientMapping g) :
    IsQuotientMapping (Prod.map (id : X → X) g) := by
  have : T2Space (X × T) := hk.1
  have hcc := compactlyCoherentSpace_of_isKSpace_lemma hk
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  have hf : Continuous (Prod.map (id : X → X) g) := continuous_id.prodMap hgc
  have hsurj : Function.Surjective (Prod.map (id : X → X) g) :=
    Function.Surjective.prodMap Function.surjective_id hgq.surjective
  refine isQuotientMapping_iff.2 ⟨hf, ?_⟩
  refine ⟨Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed fun s =>
    ⟨fun hs => ?_, fun hs => hs.preimage hf⟩, hsurj⟩
  refine (CompactlyCoherentSpace.isClosed_iff s).2 fun K hK => ?_
  rcases K.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · -- the compact set is empty, so its trace is closed trivially
    have : IsEmpty ↥(∅ : Set (X × T)) := ⟨fun x => x.2⟩
    convert isClosed_empty using 1
    exact Set.eq_empty_of_isEmpty _
  · -- the projection `K₁` of `K` to `X` is compact, and `K ⊆ K₁ × T`
    have hK1c : IsCompact (Prod.fst '' K) := hK.image continuous_fst
    have hemb : Topology.IsEmbedding (fun x : ↥(Prod.fst '' K) => ((x : X), p.2)) :=
      (isEmbedding_prodMkLeft p.2).comp Topology.IsEmbedding.subtypeVal
    have : T2Space ↥(Prod.fst '' K) := hemb.t2Space
    have : CompactSpace ↥(Prod.fst '' K) := isCompact_iff_compactSpace.1 hK1c
    -- `K₁` is locally compact in Engelking's sense
    have hlc : IsLocallyCompactSpace ↥(Prod.fst '' K) := by
      intro x
      refine ⟨Set.univ, ⟨isOpen_univ, Set.mem_univ x⟩, ?_⟩
      rw [closure_univ]
      exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ⟩
    -- Whitehead: `id_{K₁} × g` is a quotient mapping
    have hq := isQuotientMapping_prodMap_id_of_isLocallyCompactSpace hlc hg
    have hqq : Topology.IsQuotientMap (Prod.map (id : ↥(Prod.fst '' K) → ↥(Prod.fst '' K)) g) :=
      (isQuotientMapping_iff.1 hq).2
    -- the preimage of `s` under `id_{K₁} × g` is closed
    have hφ : Continuous (Prod.map (Subtype.val : ↥(Prod.fst '' K) → X) (id : Y → Y)) :=
      continuous_subtypeVal.prodMap continuous_id
    have hPclosed : IsClosed ((Prod.map (id : ↥(Prod.fst '' K) → ↥(Prod.fst '' K)) g) ⁻¹'
        (Prod.map (Subtype.val : ↥(Prod.fst '' K) → X) (id : T → T) ⁻¹' s)) := by
      have h2 := hs.preimage hφ
      convert h2 using 1
      ext ⟨x, y⟩
      rfl
    have hTclosed : IsClosed (Prod.map (Subtype.val : ↥(Prod.fst '' K) → X) (id : T → T) ⁻¹' s) :=
      hqq.isCoinducing.isClosed_preimage.1 hPclosed
    -- the trace of `s` on `K` is the preimage of this closed set under a continuous map
    have hmemK : ∀ k : K, k.1.1 ∈ Prod.fst '' K := fun k => ⟨k.1, k.2, rfl⟩
    have hj : Continuous (fun k : K => ((⟨k.1.1, hmemK k⟩ : ↥(Prod.fst '' K)), k.1.2)) :=
      ((continuous_fst.comp continuous_subtypeVal).subtype_mk hmemK).prodMk
        (continuous_snd.comp continuous_subtypeVal)
    exact hTclosed.preimage hj

end Engelking

end I3_3_D_lemma_id_times_quotient

section I3_3_D_remark_3_3_18

open Set Topology
namespace Engelking

universe u

/-- If every `A ∩ Z` is compact or closed in `X`, then `A` meets each compact `Z` in a set that is
closed in `Z`. -/
private theorem closed_in_subspace_of_compact_or_closed {X : Type u} [TopologicalSpace X] [T2Space X]
    (A : Set X) (h : ∀ Z : Set X, IsCompactSpace ↥Z → IsCompact (A ∩ Z) ∨ IsClosed (A ∩ Z))
    (Z : Set X) (hZ : IsCompactSpace ↥Z) : IsClosed (Subtype.val ⁻¹' A : Set ↥Z) := by
  -- In a Hausdorff space compact sets are closed, so `A ∩ Z` is closed in `X` in either case.
  have hc : IsClosed (A ∩ Z) := by
    rcases h Z hZ with hc | hc
    · exact hc.isClosed
    · exact hc
  have heq : (Subtype.val ⁻¹' A : Set ↥Z) = Subtype.val ⁻¹' (A ∩ Z) :=
    Set.ext fun z => ⟨fun hz => ⟨hz, z.2⟩, fun hz => hz.1⟩
  rw [heq]
  exact hc.preimage continuous_subtypeVal

/-- Conversely, if every `A ∩ Z` is closed in the subspace `Z` for each compact `Z`, then for each
compact `Z` the set `A ∩ Z` is closed in `X` (compact sets are closed in a Hausdorff space). -/
private theorem compact_or_closed_of_closed_in_subspace {X : Type u} [TopologicalSpace X] [T2Space X]
    (A : Set X) (h : ∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z))
    (Z : Set X) (hZ : IsCompactSpace ↥Z) : IsCompact (A ∩ Z) ∨ IsClosed (A ∩ Z) := by
  right
  have hZc : IsClosed Z := (isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2).isClosed
  have h1 := hZc.isClosedEmbedding_subtypeVal.isClosedMap _ (h Z hZ)
  rw [Subtype.image_preimage_coe] at h1
  rwa [Set.inter_comm] at h1

/-- Engelking 3.3.D.remark-3.3.18. In the characterisation of k-spaces by closed sets (3.3.18), the
hypothesis that each intersection `A ∩ Z` is closed in `Z` may be replaced by the hypothesis that
each `A ∩ Z` is compact or closed in `X`. Stated for a Hausdorff space `X`: `X` is a k-space exactly
when every `A ⊆ X` is closed in `X` whenever, for each compact subspace `Z` of `X`, the set
`A ∩ Z` is compact or closed in `X`. "Compact in `X`" is Mathlib's `IsCompact`, which agrees with
Engelking's notion for subsets of a Hausdorff space. -/
theorem isKSpace_iff_closed_of_compact_or_closed_intersections {X : Type u} [TopologicalSpace X]
    [T2Space X] :
    IsKSpace X ↔
      ∀ A : Set X, (∀ Z : Set X, IsCompactSpace ↥Z → IsCompact (A ∩ Z) ∨ IsClosed (A ∩ Z)) →
        IsClosed A := by
  constructor
  · -- Forward: apply 3.3.18 after showing the compact-or-closed hypothesis gives closedness in `Z`.
    intro hk A hA
    exact (isKSpace_iff_isClosed_of_forall_compact_inter.1 hk) A
      (closed_in_subspace_of_compact_or_closed A hA)
  · -- Backward: apply the remark's hypothesis to the weaker 3.3.18 hypothesis.
    intro h
    exact isKSpace_iff_isClosed_of_forall_compact_inter.2 fun A hA =>
      h A (compact_or_closed_of_closed_in_subspace A hA)

end Engelking

end I3_3_D_remark_3_3_18

section I3_5_8

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.5.8. For a Tychonoff space `X`, local compactness (condition (i)) implies that the
remainder of every compactification of `X` is closed. This is the implication (i) ⇒ (ii). -/
theorem isClosed_remainder_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (hloc : IsLocallyCompactSpace X) :
    ∀ K : Compactification X, IsClosed K.remainder := by
  intro K
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  have hXlc : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hloc
  -- the image of `X` is homeomorphic to `X`, hence locally compact
  have hhomeo : X ≃ₜ Set.range K.c := K.isEmbedding.toHomeomorph
  have hMlc : LocallyCompactSpace (Set.range K.c) := hhomeo.symm.isOpenEmbedding.locallyCompactSpace
  -- by 3.3.9, the image is `F ∩ V` with `F` closed and `V` open in `cX`
  obtain ⟨F, V, hF, hV, hM⟩ :=
    exists_isClosed_isOpen_eq_inter_of_isLocallyCompactSpace (Set.range K.c)
      (isLocallyCompactSpace_iff_locallyCompactSpace.2 hMlc)
  -- the image is dense, so the closed set `F` must be all of `cX`
  have hFu : F = univ := by
    have hsub : Set.range K.c ⊆ F := by
      rw [hM]
      exact inter_subset_left
    have hcl : closure (Set.range K.c) ⊆ F := closure_minimal hsub hF
    rw [K.dense.closure_range] at hcl
    exact eq_univ_of_univ_subset hcl
  have hopen : IsOpen (Set.range K.c) := by
    rw [hM, hFu, univ_inter]
    exact hV
  show IsClosed (Set.range K.c)ᶜ
  exact hopen.isClosed_compl

/-- Engelking 3.5.8. For a Tychonoff space `X`, if the remainder of every compactification of `X` is
closed, then in particular some compactification has a closed remainder. This is the implication (ii) ⇒ (iii). -/
theorem exists_isClosed_remainder_of_forall_isClosed_remainder {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (h : ∀ K : Compactification X, IsClosed K.remainder) :
    ∃ K : Compactification X, IsClosed K.remainder := by
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  -- the Stone–Čech compactification serves as a witness
  let K : Compactification X :=
    { Y := StoneCech X
      c := stoneCechUnit
      isEmbedding := isEmbedding_stoneCechUnit
      dense := denseRange_stoneCechUnit }
  exact ⟨K, h K⟩

/-- Engelking 3.5.8. For a Tychonoff space `X`, if some compactification of `X` has a closed remainder,
then `X` is locally compact. This is the implication (iii) ⇒ (i). -/
theorem isLocallyCompactSpace_of_exists_isClosed_remainder {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (h : ∃ K : Compactification X, IsClosed K.remainder) :
    IsLocallyCompactSpace X := by
  obtain ⟨K, hK⟩ := h
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  -- the remainder is closed, so the image of `X` is open in the compact space `cX`
  have hopen : IsOpen (Set.range K.c) := by
    have hK' : IsClosed (Set.range K.c)ᶜ := hK
    exact isClosed_compl_iff.1 hK'
  -- an open subset of a locally compact Hausdorff space is locally compact
  have hMlc : LocallyCompactSpace (Set.range K.c) := hopen.locallyCompactSpace
  -- transfer back to `X` through the homeomorphism `X ≃ₜ c(X)`
  have hhomeo : X ≃ₜ Set.range K.c := K.isEmbedding.toHomeomorph
  have hXlc : LocallyCompactSpace X := hhomeo.isOpenEmbedding.locallyCompactSpace
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2 hXlc

/-- Engelking 3.5.8. For a Tychonoff space `X`, the three conditions are equivalent: `X` is locally
compact; every compactification of `X` has a closed remainder; some compactification of `X` has a
closed remainder. Stated as a list of propositions that are pairwise equivalent. -/
theorem tfae_isLocallyCompactSpace_remainder_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    List.TFAE [IsLocallyCompactSpace X,
      ∀ K : Compactification X, IsClosed K.remainder,
      ∃ K : Compactification X, IsClosed K.remainder] := by
  tfae_have 1 → 2 := fun h => isClosed_remainder_of_isLocallyCompactSpace hX h
  tfae_have 2 → 3 := fun h => exists_isClosed_remainder_of_forall_isClosed_remainder hX h
  tfae_have 3 → 1 := fun h => isLocallyCompactSpace_of_exists_isClosed_remainder hX h
  tfae_finish

end Engelking

end I3_5_8

section I3_5_13

open Set Topology
namespace Engelking

universe u v

/-- Helper: a point lies in the remainder exactly when it is not in the image of `X`. -/
private theorem mem_remainder_iff {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (y : K.Y) : y ∈ K.remainder ↔ y ∉ Set.range K.c :=
  Iff.rfl

/-- Helper: the remainder is closed once the image of `X` is open. -/
private theorem remainder_isClosed {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (hopen : IsOpen (Set.range K.c)) : IsClosed K.remainder :=
  isClosed_compl_iff.2 hopen

/-- Helper: in a compactification of a locally compact space, the image of `X` is open. -/
private theorem range_isOpen_of_locallyCompact {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) (K : Compactification X) : IsOpen (Set.range K.c) := by
  have hT2X : T2Space X := K.isEmbedding.t2Space
  have hlc : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hX
  have hdense : Dense (Set.range K.c) := K.dense
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨x, rfl⟩
  obtain ⟨K₀, hK₀c, hK₀x⟩ := exists_compact_mem_nhds x
  have hint : interior K₀ ∈ 𝓝 x := isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.2 hK₀x)
  rw [K.isEmbedding.isInducing.nhds_eq_comap x] at hint
  obtain ⟨t, ht, hts⟩ := Filter.mem_comap.1 hint
  have hWopen : IsOpen (interior t) := isOpen_interior
  have hxW : K.c x ∈ interior t := mem_interior_iff_mem_nhds.2 ht
  refine ⟨interior t, ?_, hWopen, hxW⟩
  intro y hy
  have hyc : y ∈ closure (K.c '' K₀) := by
    rw [mem_closure_iff]
    intro o ho hyo
    obtain ⟨_, ⟨p, rfl⟩, hpo⟩ := hdense.exists_mem_open (ho.inter hWopen) ⟨y, hyo, hy⟩
    have hpt : K.c p ∈ t := interior_subset hpo.2
    have hpK : p ∈ K₀ := interior_subset (hts (show p ∈ K.c ⁻¹' t from hpt))
    exact ⟨K.c p, hpo.1, p, hpK, rfl⟩
  have hclosed : IsClosed (K.c '' K₀) := (hK₀c.image K.isEmbedding.continuous).isClosed
  rw [hclosed.closure_eq] at hyc
  obtain ⟨p, -, rfl⟩ := hyc
  exact ⟨p, rfl⟩

section RemainderQuotient

open Classical

/-- Helper: the map `cX → Y ⊔ cX` that sends a point of the remainder to the left copy of its
`f`-value and every other point to the right copy of itself. Its kernel collapses the fibres of `f`. -/
private noncomputable def remG {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) (y : K.Y) : Y ⊕ K.Y :=
  if h : y ∈ K.remainder then Sum.inl (f ⟨y, h⟩) else Sum.inr y

private theorem remG_of_mem {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) {y : K.Y} (h : y ∈ K.remainder) :
    remG K f y = Sum.inl (f ⟨y, h⟩) := by
  simp [remG, h]

private theorem remG_of_not_mem {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) {y : K.Y} (h : y ∉ K.remainder) :
    remG K f y = Sum.inr y := by
  simp [remG, h]

private theorem remG_eq_iff {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) (a b : K.Y) :
    remG K f a = remG K f b ↔
      a = b ∨ ∃ (ha : a ∈ K.remainder) (hb : b ∈ K.remainder), f ⟨a, ha⟩ = f ⟨b, hb⟩ := by
  by_cases ha : a ∈ K.remainder <;> by_cases hb : b ∈ K.remainder
  · rw [remG_of_mem K f ha, remG_of_mem K f hb, Sum.inl.injEq]
    constructor
    · intro h
      exact Or.inr ⟨ha, hb, h⟩
    · rintro (h | ⟨_, _, h⟩)
      · subst h
        rfl
      · exact h
  · rw [remG_of_mem K f ha, remG_of_not_mem K f hb]
    constructor
    · intro h
      exact absurd h Sum.inl_ne_inr
    · rintro (h | ⟨_, hb', _⟩)
      · subst h
        exact absurd ha hb
      · exact absurd hb' hb
  · rw [remG_of_not_mem K f ha, remG_of_mem K f hb]
    constructor
    · intro h
      exact absurd h Sum.inr_ne_inl
    · rintro (h | ⟨ha', _, _⟩)
      · subst h
        exact absurd hb ha
      · exact absurd ha' ha
  · rw [remG_of_not_mem K f ha, remG_of_not_mem K f hb, Sum.inr.injEq]
    constructor
    · intro h
      exact Or.inl h
    · rintro (h | ⟨ha', _, _⟩)
      · exact h
      · exact absurd ha' ha

/-- Helper: the equivalence relation whose classes are the fibres of `f` inside the remainder and
the singletons of points of `cX` outside it. -/
private noncomputable def remSetoid {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) : Setoid K.Y :=
  Setoid.ker (remG K f)

private theorem mk_eq_iff {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) (a b : K.Y) :
    Quotient.mk (remSetoid K f) a = Quotient.mk (remSetoid K f) b ↔
      remG K f a = remG K f b := by
  rw [Quotient.eq]
  exact Iff.rfl

/-- Helper: points of the remainder with the same `f`-value are identified. -/
private theorem f_eq_of_mk_eq {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) {a b : K.Y} (ha : a ∈ K.remainder)
    (hb : b ∈ K.remainder) (h : Quotient.mk (remSetoid K f) a = Quotient.mk (remSetoid K f) b) :
    f ⟨a, ha⟩ = f ⟨b, hb⟩ := by
  rcases (remG_eq_iff K f a b).1 ((mk_eq_iff K f a b).1 h) with e | ⟨_, _, e⟩
  · subst e
    rfl
  · exact e

/-- Helper: the graph of the relation is closed. -/
private theorem isClosed_remG_rel {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hR : IsClosed K.remainder) :
    IsClosed {p : K.Y × K.Y | remG K f p.1 = remG K f p.2} := by
  have hP : IsClosed {p : K.remainder × K.remainder | f p.1 = f p.2} :=
    isClosed_eq (hf.comp continuous_fst) (hf.comp continuous_snd)
  have hemb : IsClosedEmbedding
      (Prod.map (Subtype.val : K.remainder → K.Y) (Subtype.val : K.remainder → K.Y)) :=
    hR.isClosedEmbedding_subtypeVal.prodMap hR.isClosedEmbedding_subtypeVal
  have hT := hemb.isClosedMap _ hP
  have heq : {p : K.Y × K.Y | remG K f p.1 = remG K f p.2} =
      diagonal K.Y ∪ Prod.map (Subtype.val : K.remainder → K.Y) (Subtype.val : K.remainder → K.Y) ''
        {p : K.remainder × K.remainder | f p.1 = f p.2} := by
    ext ⟨a, b⟩
    rw [mem_ofPred_eq, remG_eq_iff]
    constructor
    · rintro (h | ⟨ha, hb, h⟩)
      · exact Set.mem_union_left _ h
      · exact Set.mem_union_right _ ⟨(⟨a, ha⟩, ⟨b, hb⟩), h, rfl⟩
    · rintro (h | ⟨⟨⟨a', ha⟩, ⟨b', hb⟩⟩, h, hab⟩)
      · exact Or.inl h
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hab
        exact Or.inr ⟨ha, hb, h⟩
  rw [heq]
  exact isClosed_diagonal.union hT

/-- Helper: the quotient map is a closed map. -/
private theorem isClosedMap_remMk {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y)
    (hS : IsClosed {p : K.Y × K.Y | remG K f p.1 = remG K f p.2}) :
    IsClosedMap (Quotient.mk (remSetoid K f)) := by
  intro C hC
  have hq : IsQuotientMap (Quotient.mk (remSetoid K f)) := isQuotientMap_quotient_mk'
  have hpre : Quotient.mk (remSetoid K f) ⁻¹' (Quotient.mk (remSetoid K f) '' C) =
      Prod.snd '' ({p : K.Y × K.Y | remG K f p.1 = remG K f p.2} ∩ (C ×ˢ univ)) := by
    ext y
    constructor
    · rintro ⟨c, hcC, hcy⟩
      exact ⟨(c, y), ⟨(mk_eq_iff K f c y).1 hcy, hcC, mem_univ _⟩, rfl⟩
    · rintro ⟨⟨c, y'⟩, ⟨h, hc, _⟩, rfl⟩
      exact ⟨c, hc, (mk_eq_iff K f c y').2 h⟩
  apply hq.isCoinducing.isClosed_preimage.1
  rw [hpre]
  exact isClosedMap_snd_of_compactSpace _ (hS.inter (hC.prod isClosed_univ))

/-- Helper: the quotient of `cX` by the relation is Hausdorff. -/
private theorem t2Space_remQuot {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hR : IsClosed K.remainder) :
    T2Space (Quotient (remSetoid K f)) := by
  have hS := isClosed_remG_rel K f hf hR
  have hcl := isClosedMap_remMk K f hS
  have hfib : ∀ z : Quotient (remSetoid K f), IsCompact (Quotient.mk (remSetoid K f) ⁻¹' {z}) := by
    intro z
    obtain ⟨y, rfl⟩ := Quotient.exists_rep z
    have hpre : Quotient.mk (remSetoid K f) ⁻¹' {Quotient.mk (remSetoid K f) y} =
        (fun a => (a, y)) ⁻¹' {p : K.Y × K.Y | remG K f p.1 = remG K f p.2} := by
      ext a
      exact mk_eq_iff K f a y
    rw [hpre]
    exact (hS.preimage (continuous_id.prodMk continuous_const)).isCompact
  have hpro : IsProperMap (Quotient.mk (remSetoid K f)) :=
    isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨continuous_quotient_mk', hcl, hfib⟩
  rw [t2_iff_isClosed_diagonal]
  have hdiag : Prod.map (Quotient.mk (remSetoid K f)) (Quotient.mk (remSetoid K f)) ''
      {p : K.Y × K.Y | remG K f p.1 = remG K f p.2} =
      diagonal (Quotient (remSetoid K f)) := by
    ext ⟨z1, z2⟩
    constructor
    · rintro ⟨⟨a, b⟩, hab, h⟩
      simp only [Prod.map, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      exact (mk_eq_iff K f a b).2 hab
    · intro h
      have h' : z1 = z2 := h
      subst h'
      obtain ⟨a, rfl⟩ := Quotient.exists_rep z1
      exact ⟨(a, a), rfl, rfl⟩
  rw [← hdiag]
  exact (hpro.prodMap hpro).isClosedMap _ hS

/-- Helper: the quotient map restricted to the open saturated part `c(X)` gives an embedding. -/
private theorem remQuot_isEmbedding {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hopen : IsOpen (Set.range K.c)) :
    IsEmbedding (fun x => Quotient.mk (remSetoid K f) (K.c x)) := by
  have hq : IsQuotientMap (Quotient.mk (remSetoid K f)) := isQuotientMap_quotient_mk'
  have hnot : ∀ x, K.c x ∉ K.remainder := fun x h => h ⟨x, rfl⟩
  have hsat : ∀ O : Set K.Y, O ⊆ Set.range K.c →
      Quotient.mk (remSetoid K f) ⁻¹' (Quotient.mk (remSetoid K f) '' O) = O := by
    intro O hO
    ext y
    constructor
    · rintro ⟨o, ho, hoy⟩
      rcases (remG_eq_iff K f o y).1 ((mk_eq_iff K f o y).1 hoy) with e | ⟨ho', _, _⟩
      · rw [← e]
        exact ho
      · exact absurd ho' (fun h => h (hO ho))
    · intro hy
      exact ⟨y, hy, rfl⟩
  have hopenO : ∀ O : Set K.Y, IsOpen O → O ⊆ Set.range K.c →
      IsOpen (Quotient.mk (remSetoid K f) '' O) := by
    intro O hO hOR
    exact hq.isCoinducing.isOpen_preimage.1 (by rw [hsat O hOR]; exact hO)
  have hcont : Continuous (fun x => Quotient.mk (remSetoid K f) (K.c x)) :=
    continuous_quotient_mk'.comp K.isEmbedding.continuous
  have hinj : Function.Injective (fun x => Quotient.mk (remSetoid K f) (K.c x)) := by
    intro x x' h
    have h1 : Quotient.mk (remSetoid K f) (K.c x) = Quotient.mk (remSetoid K f) (K.c x') := h
    have h2 := (mk_eq_iff K f _ _).1 h1
    rw [remG_of_not_mem K f (hnot x), remG_of_not_mem K f (hnot x'), Sum.inr.injEq] at h2
    exact K.isEmbedding.injective h2
  have hopenmap : IsOpenMap (fun x => Quotient.mk (remSetoid K f) (K.c x)) := by
    intro V hV
    obtain ⟨W, hW, hWV⟩ := (K.isEmbedding.isInducing.isOpen_iff).1 hV
    have hcV : K.c '' V = W ∩ Set.range K.c := by
      rw [← hWV, Set.image_preimage_eq_inter_range]
    have hfun : (fun x => Quotient.mk (remSetoid K f) (K.c x)) '' V =
        Quotient.mk (remSetoid K f) '' (K.c '' V) :=
      (Set.image_image _ _ _).symm
    rw [hfun, hcV]
    exact hopenO _ (hW.inter hopen) inter_subset_right
  exact (IsOpenEmbedding.of_continuous_injective_isOpenMap hcont hinj hopenmap).isEmbedding

/-- Helper: the image of a dense set under the quotient map is dense. -/
private theorem remQuot_dense {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y) :
    DenseRange (fun x => Quotient.mk (remSetoid K f) (K.c x)) :=
  DenseRange.comp
    (Function.Surjective.denseRange (fun z => by
      obtain ⟨a, rfl⟩ := Quotient.exists_rep z
      exact ⟨a, rfl⟩))
    K.dense continuous_quotient_mk'

/-- Helper: the compactification `c'X = q ∘ c` obtained by collapsing the fibres of `f`. -/
private noncomputable def remQuot {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hopen : IsOpen (Set.range K.c)) : Compactification X :=
  haveI : T2Space (Quotient (remSetoid K f)) :=
    t2Space_remQuot K f hf (remainder_isClosed K hopen)
  { Y := Quotient (remSetoid K f)
    c := fun x => Quotient.mk (remSetoid K f) (K.c x)
    isEmbedding := remQuot_isEmbedding K f hopen
    dense := remQuot_dense K f }

/-- Helper: the remainder of `c'X` is the image of the remainder of `cX`. -/
private theorem remQuot_remainder_eq {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hopen : IsOpen (Set.range K.c)) :
    (remQuot K f hf hopen).remainder = Quotient.mk (remSetoid K f) '' K.remainder := by
  ext z
  constructor
  · intro hz
    obtain ⟨y, rfl⟩ := Quotient.exists_rep z
    refine ⟨y, ?_, rfl⟩
    rw [mem_remainder_iff]
    intro hy
    have hz' : Quotient.mk (remSetoid K f) y ∈ Set.range (fun x => Quotient.mk (remSetoid K f) (K.c x)) := by
      obtain ⟨x, hx⟩ := hy
      exact ⟨x, by simp only [hx]⟩
    exact hz hz'
  · rintro ⟨y, hy, rfl⟩ ⟨x, hx⟩
    have hx' : Quotient.mk (remSetoid K f) (K.c x) = Quotient.mk (remSetoid K f) y := hx
    rcases (remG_eq_iff K f (K.c x) y).1 ((mk_eq_iff K f _ _).1 hx') with e | ⟨hcx, _, _⟩
    · exact hy ⟨x, e⟩
    · exact absurd hcx (fun h => h ⟨x, rfl⟩)

/-- Helper: the remainder of `c'X` is homeomorphic to `Y`. -/
private noncomputable def remHomeo {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hsurj : Function.Surjective f) (hopen : IsOpen (Set.range K.c)) :
    ↥(Quotient.mk (remSetoid K f) '' K.remainder) ≃ₜ Y := by
  have hR : IsClosed K.remainder := remainder_isClosed K hopen
  haveI : T2Space (Quotient (remSetoid K f)) := t2Space_remQuot K f hf hR
  haveI : CompactSpace K.remainder := isCompact_iff_compactSpace.1 hR.isCompact
  have hQc : IsCompact (Quotient.mk (remSetoid K f) '' K.remainder) :=
    hR.isCompact.image continuous_quotient_mk'
  haveI : CompactSpace ↥(Quotient.mk (remSetoid K f) '' K.remainder) :=
    isCompact_iff_compactSpace.1 hQc
  -- the map from the remainder onto its image in the quotient
  let ρ : K.remainder → ↥(Quotient.mk (remSetoid K f) '' K.remainder) :=
    fun r => ⟨Quotient.mk (remSetoid K f) r.1, r.1, r.2, rfl⟩
  have hρc : Continuous ρ :=
    Continuous.subtype_mk (continuous_quotient_mk'.comp continuous_subtypeVal) _
  have hρs : Function.Surjective ρ := by
    rintro ⟨z, r, hr, rfl⟩
    exact ⟨⟨r, hr⟩, rfl⟩
  have hρq : IsQuotientMap ρ := IsQuotientMap.of_surjective_continuous hρs hρc
  -- the inverse-image-of-choice definition of the inverse of `ρ`
  let Φ : ↥(Quotient.mk (remSetoid K f) '' K.remainder) → Y :=
    fun z => f (Classical.choose (hρs z))
  have hΦ : ∀ r : K.remainder, Φ (ρ r) = f r := by
    intro r
    have hspec := Classical.choose_spec (hρs (ρ r))
    have hmk : Quotient.mk (remSetoid K f) (Classical.choose (hρs (ρ r))).1 =
        Quotient.mk (remSetoid K f) r.1 := congrArg Subtype.val hspec
    exact f_eq_of_mk_eq K f (Classical.choose (hρs (ρ r))).2 r.2 hmk
  have hcomp : Φ ∘ ρ = f := funext hΦ
  have hΦc : Continuous Φ := hρq.continuous_iff.2 (by rw [hcomp]; exact hf)
  have hΦinj : Function.Injective Φ := by
    intro z1 z2 h
    obtain ⟨a, rfl⟩ := hρs z1
    obtain ⟨b, rfl⟩ := hρs z2
    rw [hΦ a, hΦ b] at h
    apply Subtype.ext
    exact (mk_eq_iff K f a.1 b.1).2
      ((remG_eq_iff K f a.1 b.1).2 (Or.inr ⟨a.2, b.2, h⟩))
  have hΦsurj : Function.Surjective Φ := by
    intro y
    obtain ⟨r, rfl⟩ := hsurj y
    exact ⟨ρ r, hΦ r⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective Φ ⟨hΦinj, hΦsurj⟩) hΦc

end RemainderQuotient

/-- Engelking 3.5.13. Let `X` be a locally compact space, `cX` one of its compactifications, and `Y` a compact
space that is a continuous image of the remainder `cX \ c(X)`. Then `X` has a compactification `c'X ≤ cX`
whose remainder is homeomorphic to `Y`. -/
theorem exists_compactification_le_remainder_homeomorph
    {X : Type u} [TopologicalSpace X] (hX : IsLocallyCompactSpace X)
    (K : Compactification X) {Y : Type v} [TopologicalSpace Y] (hY : IsCompactSpace Y)
    (hImg : ∃ f : K.remainder → Y, Continuous f ∧ Function.Surjective f) :
    ∃ K' : Compactification X, CompactificationLE K' K ∧ Nonempty (K'.remainder ≃ₜ Y) := by
  obtain ⟨hT2Y, -⟩ : T2Space Y ∧ CompactSpace Y := hY
  obtain ⟨f, hf, hsurj⟩ := hImg
  have hopen : IsOpen (Set.range K.c) := range_isOpen_of_locallyCompact hX K
  refine ⟨remQuot K f hf hopen, ⟨Quotient.mk (remSetoid K f), continuous_quotient_mk', fun x => rfl⟩, ?_⟩
  exact ⟨(Homeomorph.setCongr (remQuot_remainder_eq K f hf hopen)).trans
    (remHomeo K f hf hsurj hopen)⟩

end Engelking

end I3_5_13

section I3_6_13

open Set Topology
namespace Engelking

universe u

/-- A discrete space is Tychonoff: it is `T1`, and completely regular since it is discrete. -/
private theorem isTychonoff_discreteSpace (m : Cardinal.{u}) : IsTychonoff (DiscreteSpace m) := by
  rw [isTychonoff_iff]
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.6.13. For an infinite cardinal `m`, the space `βD(m)` (the Čech–Stone compactification of the
discrete space `D(m)`) has a base consisting of open-and-closed sets. -/
theorem isTopologicalBasis_isClopen_stoneCech_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    TopologicalSpace.IsTopologicalBasis {U : Set (StoneCech (DiscreteSpace m)) | IsClopen U} := by
  have _hm := hm
  have hX : IsTychonoff (DiscreteSpace m) := isTychonoff_discreteSpace m
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hU
    exact hU.isOpen
  · intro a u ha hu
    -- Regularity of the compact Hausdorff space `βD(m)` gives an open `W` with `a ∈ W` and `cl W ⊆ u`.
    obtain ⟨t, ht, htc, htu⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds ha)
    set W := interior t with hW_def
    have hWo : IsOpen W := isOpen_interior
    have haW : a ∈ W := mem_interior_iff_mem_nhds.2 ht
    have hcl : closure W ⊆ u := (closure_minimal interior_subset htc).trans htu
    -- `A` is the trace of `W` on `D(m)`; every subset of a discrete space is clopen, so by 3.6.5 its closure
    -- in `βD(m)` is clopen.
    set A : Set (DiscreteSpace m) := stoneCechUnit ⁻¹' W with hA_def
    have hAclopen : IsClopen A := isClopen_discrete A
    have hcl3 := isClopen_closure_image_betaCompactification_of_isClopen hX A hAclopen
    -- By 1.3.6 (density of `D(m)`), `cl W = cl (W ∩ D(m))`.
    have hdense : closure W = closure (stoneCechUnit '' A) := by
      rw [hA_def, Set.image_preimage_eq_inter_range]
      exact closure_eq_closure_inter_of_dense denseRange_stoneCechUnit hWo
    refine ⟨closure (stoneCechUnit '' A), hcl3, ?_, ?_⟩
    · have haC : a ∈ closure W := subset_closure haW
      rw [hdense] at haC
      exact haC
    · rw [← hdense]
      exact hcl

/-- Engelking 3.6.13, literal reading. For an infinite cardinal `m`, the Čech–Stone compactification of the space
`βD(m)` has a base consisting of open-and-closed sets. The hypothesis `hX` records that `βD(m)` is Tychonoff
(it is compact Hausdorff), which is needed to form the compactification `betaCompactification` of §3.6. -/
theorem isTopologicalBasis_isClopen_betaCompactification_stoneCech_discreteSpace (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) (hX : IsTychonoff (StoneCech (DiscreteSpace m))) :
    TopologicalSpace.IsTopologicalBasis
      {U : Set (betaCompactification (StoneCech (DiscreteSpace m)) hX).Y | IsClopen U} := by
  -- `βD(m)` is compact Hausdorff, so its own unit map into `β(βD(m))` is a homeomorphism.
  have hemb : Topology.IsEmbedding
      (stoneCechUnit : StoneCech (DiscreteSpace m) → StoneCech (StoneCech (DiscreteSpace m))) :=
    (betaCompactification (StoneCech (DiscreteSpace m)) hX).isEmbedding
  have hsurj : Function.Surjective
      (stoneCechUnit : StoneCech (DiscreteSpace m) → StoneCech (StoneCech (DiscreteSpace m))) := by
    have hcl : IsClosed (range
        (stoneCechUnit : StoneCech (DiscreteSpace m) → StoneCech (StoneCech (DiscreteSpace m)))) :=
      (isCompact_range continuous_stoneCechUnit).isClosed
    have hy : ∀ y, y ∈ closure (range
        (stoneCechUnit : StoneCech (DiscreteSpace m) → StoneCech (StoneCech (DiscreteSpace m)))) := by
      intro y
      rw [denseRange_stoneCechUnit.closure_range]
      exact mem_univ y
    intro y
    rw [hcl.closure_eq] at hy
    exact Set.mem_range.1 (hy y)
  let e : StoneCech (DiscreteSpace m) ≃ₜ StoneCech (StoneCech (DiscreteSpace m)) :=
    hemb.toHomeomorphOfSurjective hsurj
  have hbase := isTopologicalBasis_isClopen_stoneCech_discreteSpace m hm
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro U hU
    exact hU.isOpen
  · intro a u ha hu
    obtain ⟨x, rfl⟩ := e.surjective a
    have hpre : IsOpen (e ⁻¹' u) := hu.preimage e.continuous
    obtain ⟨v, hv, hxv, hvu⟩ := hbase.exists_subset_of_mem_open (show x ∈ e ⁻¹' u from ha) hpre
    have hvc : IsClopen v := hv
    refine ⟨e '' v, ⟨e.isClosed_image.2 hvc.isClosed, e.isOpen_image.2 hvc.isOpen⟩, ⟨x, hxv, rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hvu hy

end Engelking

end I3_6_13

section I3_7_6

open Set Topology
namespace Engelking

/-- Engelking 3.7.6. If `f` is a perfect mapping, then for every closed set `A` of the domain, the
restriction of `f` to `A`, regarded as a map `A → Y`, is a perfect mapping. -/
theorem isPerfectMapping_restrict_of_isClosed {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f)
    {A : Set X} (hA : IsClosed A) :
    IsPerfectMapping (A.domRestrict f : A → Y) := by
  -- The domain `A` is Hausdorff as a subspace of the Hausdorff space `X`.
  have : T2Space X := hf.t2Space
  -- Closed subsets of `A` are traces of closed subsets of `X`; the map sends them to
  -- images of closed sets under the closed mapping `f`.
  have hcl : ∀ C : Set A, IsClosed C → IsClosed ((A.domRestrict f) '' C) := by
    intro C hC
    have h1 : IsClosed (Subtype.val '' C) := hA.isClosedEmbedding_subtypeVal.isClosedMap C hC
    have h2 : IsClosed (f '' (Subtype.val '' C)) := hf.2.1.2 _ h1
    rw [Set.image_image] at h2
    exact h2
  refine ⟨inferInstance, ⟨?_, hcl⟩, fun y => ?_⟩
  · -- Continuity: composition of the inclusion of `A` with `f`.
    exact hf.2.1.1.comp continuous_subtypeVal
  · -- Fibres are closed subsets of the compact fibres of `f`, hence compact.
    exact hA.isClosedEmbedding_subtypeVal.isProperMap.isCompact_preimage (hf.2.2 y)

/-- Engelking 3.7.6. If `f` is a perfect mapping, then for every subset `B` of the codomain, the
restriction of `f` to the preimage `f⁻¹(B)`, regarded as a map `f⁻¹(B) → B`, is a perfect mapping. -/
theorem isPerfectMapping_mapsTo_restrict_preimage {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f)
    (B : Set Y) :
    IsPerfectMapping (Set.MapsTo.restrict f (f ⁻¹' B) B (fun _ hx => hx)) := by
  -- The domain `f⁻¹(B)` is Hausdorff as a subspace of the Hausdorff space `X`.
  have : T2Space X := hf.t2Space
  -- Closedness of the restriction is the statement of Proposition 2.1.4.
  refine ⟨inferInstance, isClosedMapping_restrict_preimage_of_isClosedMapping hf.2.1 B, fun y => ?_⟩
  -- Each fibre over `y ∈ B` is the trace on `f⁻¹(B)` of the compact fibre `f⁻¹{y}`,
  -- which lies inside `f⁻¹(B)`, so it is compact.
  have hK : IsCompact (f ⁻¹' {y.1}) := hf.2.2 y.1
  have hsub : f ⁻¹' {y.1} ⊆ f ⁻¹' B := fun x hx => by
    have hfx : f x = y.1 := hx
    show f x ∈ B
    rw [hfx]
    exact y.2
  have hfib : (Set.MapsTo.restrict f (f ⁻¹' B) B (fun _ hx => hx)) ⁻¹' {y}
      = Subtype.val ⁻¹' (f ⁻¹' {y.1}) := by
    ext x
    exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩
  rw [hfib]
  refine (Topology.IsEmbedding.subtypeVal.isCompact_iff).2 ?_
  rw [Subtype.image_preimage_coe, inter_eq_right.2 hsub]
  exact hK

end Engelking

end I3_7_6

section I3_7_16

open Set Topology
namespace Engelking

universe u

/-- Helper for (i) ⇒ (ii): if `f` is perfect and `F` extends `K0.c ∘ f` continuously, then `F`
sends the remainder of `K0` into the remainder of `K`. The argument separates a fibre of `f` from a
remainder point and uses that `f` is a closed map. -/
private theorem remainder_of_isPerfectMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (K0 : Compactification X) (K : Compactification Y) {f : X → Y}
    (hf : IsPerfectMapping f) {F : K0.Y → K.Y} (hF : Continuous F)
    (hFc : ∀ x : X, F (K0.c x) = K.c (f x)) :
    ∀ p ∈ K0.remainder, F p ∈ K.remainder := by
  intro p hp hFp
  obtain ⟨y, hy⟩ := hFp
  -- The fibre over `y` is compact, and its image in `K0.Y` misses `p`.
  have hKc : IsCompact (K0.c '' (f ⁻¹' {y})) := (hf.2.2 y).image K0.isEmbedding.continuous
  have hpK : p ∉ K0.c '' (f ⁻¹' {y}) := by
    rintro ⟨x, -, rfl⟩
    exact hp ⟨x, rfl⟩
  obtain ⟨V, U, hV, hU, hKV, hpU, hd⟩ := hKc.separation_of_notMem hpK
  -- The points `x` with `K0.c x ∉ V` form a closed set, whose image under `f` is closed.
  have hA : IsClosed ((K0.c ⁻¹' V)ᶜ) := (hV.preimage K0.isEmbedding.continuous).isClosed_compl
  have hfA : IsClosed (f '' (K0.c ⁻¹' V)ᶜ) := hf.2.1.2 _ hA
  -- `p` lies in the closure of the image of this closed set.
  have hpd : p ∈ closure (Set.range K0.c) := by
    rw [K0.dense.closure_range]
    exact Set.mem_univ p
  have hpcl : p ∈ closure (K0.c '' (K0.c ⁻¹' V)ᶜ) := by
    rw [mem_closure_iff]
    intro O hO hpO
    obtain ⟨_, ⟨⟨hwO, hwU⟩, x, rfl⟩⟩ := mem_closure_iff.1 hpd (O ∩ U) (hO.inter hU) ⟨hpO, hpU⟩
    exact ⟨K0.c x, hwO, x, fun hxV => Set.disjoint_left.1 hd hxV hwU, rfl⟩
  -- Pushing the closure forward by `F` gives a point of the closure of `K.c '' (f '' A)`.
  have hset : F '' (K0.c '' (K0.c ⁻¹' V)ᶜ) = K.c '' (f '' (K0.c ⁻¹' V)ᶜ) := by
    rw [Set.image_image, Set.image_image]
    exact Set.image_congr fun x _ => hFc x
  have hFcl : F p ∈ closure (F '' (K0.c '' (K0.c ⁻¹' V)ᶜ)) :=
    image_closure_subset_closure_image hF ⟨p, hpcl, rfl⟩
  rw [hset, ← hy] at hFcl
  -- So `y` lies in the closure of `f '' A`, which is closed, hence `y = f a` with `a ∈ A`.
  have hyS : y ∈ closure (f '' (K0.c ⁻¹' V)ᶜ) := by
    rw [K.isEmbedding.closure_eq_preimage_closure_image]
    exact hFcl
  rw [hfA.closure_eq] at hyS
  obtain ⟨a, ha, hay⟩ := hyS
  exact ha (hKV ⟨a, hay, rfl⟩)

/-- Helper for (iv) ⇒ (i): an extension `F` of `K0.c ∘ f` that sends the remainder into the
remainder of `K` forces `f` to be perfect. Fibres are the preimages under `F` of points, and
closedness of `f` comes from compactness of `K0.Y`. -/
private theorem isPerfectMapping_of_remainder {X Y : Type u} [TopologicalSpace X] [T2Space X]
    [TopologicalSpace Y] (K0 : Compactification X) (K : Compactification Y) {f : X → Y}
    (hcont : Continuous f) {F : K0.Y → K.Y} (hF : Continuous F)
    (hFc : ∀ x : X, F (K0.c x) = K.c (f x))
    (hrem : ∀ p ∈ K0.remainder, F p ∈ K.remainder) : IsPerfectMapping f := by
  refine ⟨inferInstance, ⟨hcont, ?_⟩, ?_⟩
  · intro A hA
    refine isClosed_of_closure_subset ?_
    intro y' hy'
    have hy'' : K.c y' ∈ closure (K.c '' (f '' A)) := by
      rw [K.isEmbedding.closure_eq_preimage_closure_image] at hy'
      exact hy'
    have hsub : K.c '' (f '' A) ⊆ F '' closure (K0.c '' A) := by
      rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩
      exact ⟨K0.c a, subset_closure ⟨a, ha, rfl⟩, hFc a⟩
    have hQc : IsClosed (F '' closure (K0.c '' A)) :=
      ((isClosed_closure.isCompact).image hF).isClosed
    obtain ⟨p, hp, hpF⟩ := closure_minimal hsub hQc hy''
    have hpX : p ∈ Set.range K0.c := by
      by_contra hn
      exact hrem p hn ⟨y', hpF.symm⟩
    obtain ⟨x, rfl⟩ := hpX
    have hx : K0.c x ∈ closure (K0.c '' A) := hp
    have hxcl : x ∈ closure A := by
      rw [K0.isEmbedding.closure_eq_preimage_closure_image]
      exact hx
    rw [hA.closure_eq] at hxcl
    have hfx : f x = y' := K.isEmbedding.injective ((hFc x).symm.trans hpF)
    exact ⟨x, hxcl, hfx⟩
  · intro y
    have hpre : K0.c '' (f ⁻¹' {y}) = F ⁻¹' {K.c y} := by
      ext p
      constructor
      · rintro ⟨x, hx, rfl⟩
        show F (K0.c x) = K.c y
        rw [hFc x, show f x = y from hx]
      · intro hp
        have hp' : F p = K.c y := hp
        have hpX : p ∈ Set.range K0.c := by
          by_contra hn
          exact hrem p hn ⟨y, hp'.symm⟩
        obtain ⟨x, rfl⟩ := hpX
        exact ⟨x, K.isEmbedding.injective ((hFc x).symm.trans hp'), rfl⟩
    have hc : IsCompact (K0.c '' (f ⁻¹' {y})) := by
      rw [hpre]
      exact (isClosed_singleton.preimage hF).isCompact
    exact K0.isEmbedding.isCompact_iff.2 hc

/-- Engelking 3.7.16. For a continuous map `f : X → Y` between Tychonoff spaces, the following are
equivalent: (i) `f` is perfect; (ii) for every compactification `αY` of `Y` there is an extension
`F_α : βX → αY` of `f` sending the remainder `βX \ X` into the remainder `αY \ Y`; (iii) the extension
`F : βX → βY` of `f` sends `βX \ X` into `βY \ Y`; (iv) for some compactification `αY` of `Y` the
extension `F_α : βX → αY` sends `βX \ X` into `αY \ Y`. Each extension is stated as an existential
over continuous maps with the extension property, which is the same as the book's "the extension",
since such an extension is unique (`X` is dense in `βX` and the target is Hausdorff). -/
theorem isPerfectMapping_tfae_betaCompactification {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsTychonoff X) (hY : IsTychonoff Y) (f : X → Y)
    (hf : Continuous f) :
    [ IsPerfectMapping f,
      ∀ K : Compactification Y,
        ∃ F : (betaCompactification X hX).Y → K.Y, Continuous F ∧
          (∀ x : X, F ((betaCompactification X hX).c x) = K.c (f x)) ∧
          ∀ p ∈ (betaCompactification X hX).remainder, F p ∈ K.remainder,
      ∃ F : (betaCompactification X hX).Y → (betaCompactification Y hY).Y, Continuous F ∧
          (∀ x : X, F ((betaCompactification X hX).c x) = (betaCompactification Y hY).c (f x)) ∧
          ∀ p ∈ (betaCompactification X hX).remainder, F p ∈ (betaCompactification Y hY).remainder,
      ∃ K : Compactification Y,
        ∃ F : (betaCompactification X hX).Y → K.Y, Continuous F ∧
          (∀ x : X, F ((betaCompactification X hX).c x) = K.c (f x)) ∧
          ∀ p ∈ (betaCompactification X hX).remainder, F p ∈ K.remainder ].TFAE := by
  -- (i) ⇒ (ii): the Stone–Čech extension of `K.c ∘ f` works, and perfectness forces the remainder
  -- to go to the remainder.
  tfae_have 1 → 2 := by
    intro hpm K
    have hg : Continuous (K.c ∘ f) := K.isEmbedding.continuous.comp hf
    have hFc : ∀ x : X, stoneCechExtend hg (stoneCechUnit x) = K.c (f x) :=
      fun x => stoneCechExtend_stoneCechUnit hg x
    exact ⟨stoneCechExtend hg, continuous_stoneCechExtend hg, hFc,
      remainder_of_isPerfectMapping (betaCompactification X hX) K hpm
        (continuous_stoneCechExtend hg) hFc⟩
  -- (ii) ⇒ (iii) and (iii) ⇒ (iv) are specialisations.
  tfae_have 2 → 3 := fun h => h (betaCompactification Y hY)
  tfae_have 3 → 4 := fun h => ⟨betaCompactification Y hY, h⟩
  -- (iv) ⇒ (i): the extension identifies the fibres and makes `f` closed.
  tfae_have 4 → 1 := by
    rintro ⟨K, F, hF, hFc, hrem⟩
    have := isTychonoff_iff_t35Space.1 hX
    exact isPerfectMapping_of_remainder (betaCompactification X hX) K hf hF hFc hrem
  tfae_finish

end Engelking

end I3_7_16

section I3_7_17

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.17. For a continuous map `f` between Tychonoff spaces, `f` is perfect exactly when
it admits no continuous extension over any Hausdorff space `Z` in which the domain sits as a dense
proper subspace (via an embedding `e`). -/
theorem isPerfectMapping_iff_forall_not_extendable_over_hausdorff
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (hY : IsTychonoff Y) (f : X → Y) (hf : Continuous f) :
    IsPerfectMapping f ↔
      ∀ (Z : Type u) [TopologicalSpace Z] (e : X → Z),
        T2Space Z → IsEmbedding e → DenseRange e → range e ≠ univ →
          ¬ ∃ F : Z → Y, Continuous F ∧ ∀ x : X, F (e x) = f x := by
  constructor
  · -- A perfect map cannot be extended: the fibre over the value of the extension is compact,
    -- so it can be separated from the remaining point, and closedness of `f` makes the
    -- extension pull the separation back to a contradiction with density.
    rintro hperf Z hZt e hT2 he hdense hne ⟨F', hF', hext⟩
    obtain ⟨z, hz⟩ : ∃ z, z ∉ range e := by
      by_contra hc
      apply hne
      apply Set.eq_univ_of_forall
      intro z
      by_contra hz
      exact hc ⟨z, hz⟩
    have hK : IsCompact (f ⁻¹' {F' z}) := hperf.2.2 (F' z)
    have hC : IsCompact (e '' (f ⁻¹' {F' z})) := hK.image he.continuous
    have hzC : z ∉ e '' (f ⁻¹' {F' z}) := by
      rintro ⟨x, -, rfl⟩
      exact hz ⟨x, rfl⟩
    obtain ⟨W, V, hW, hV, hCW, hzV, hWV⟩ := hC.separation_of_notMem hzC
    have hA : IsClosed ((e ⁻¹' W)ᶜ) := (hW.preimage he.continuous).isClosed_compl
    have hfA : IsClosed (f '' (e ⁻¹' W)ᶜ) := hperf.2.1.2 _ hA
    have hzN : F' z ∈ (f '' (e ⁻¹' W)ᶜ)ᶜ := by
      rintro ⟨a, ha, hay⟩
      apply ha
      exact hCW ⟨a, hay, rfl⟩
    have hG : IsOpen (F' ⁻¹' (f '' (e ⁻¹' W)ᶜ)ᶜ) := hfA.isOpen_compl.preimage hF'
    obtain ⟨x, hxV, hxG⟩ := hdense.exists_mem_open (hV.inter hG) ⟨z, hzV, hzN⟩
    have hxW : e x ∈ W := by
      by_contra hn
      apply hxG
      rw [hext x]
      exact ⟨x, hn, rfl⟩
    exact Set.disjoint_left.1 hWV hxW hxV
  · -- Converse: if `f` is not perfect, the Stone–Čech extension `βX → βY` of `f` sends some point
    -- of `βX \ X` into `Y`; the preimage of `Y` is then a dense proper Hausdorff extension of `X`.
    intro h
    by_contra hnp
    have hT := isPerfectMapping_tfae_betaCompactification hX hY f hf
    have hg : Continuous ((betaCompactification Y hY).c ∘ f) :=
      (betaCompactification Y hY).isEmbedding.continuous.comp hf
    have hF0 : ∃ F₀ : (betaCompactification X hX).Y → (betaCompactification Y hY).Y,
        Continuous F₀ ∧ ∀ x : X, F₀ ((betaCompactification X hX).c x) = (betaCompactification Y hY).c (f x) :=
      ⟨stoneCechExtend hg, continuous_stoneCechExtend hg, fun x => stoneCechExtend_stoneCechUnit hg x⟩
    obtain ⟨F₀, hF₀, hext₀⟩ := hF0
    have hiii : (∃ F : (betaCompactification X hX).Y → (betaCompactification Y hY).Y,
        Continuous F ∧ (∀ x : X, F ((betaCompactification X hX).c x) =
          (betaCompactification Y hY).c (f x)) ∧
        ∀ p ∈ (betaCompactification X hX).remainder, F p ∈ (betaCompactification Y hY).remainder) →
        IsPerfectMapping f := (hT.out 1 3).2
    have hrem : ¬ ∀ p ∈ (betaCompactification X hX).remainder,
        F₀ p ∈ (betaCompactification Y hY).remainder :=
      fun hall => hnp (hiii ⟨F₀, hF₀, hext₀, hall⟩)
    obtain ⟨p, hp, hpY⟩ : ∃ p ∈ (betaCompactification X hX).remainder,
        F₀ p ∈ Set.range (betaCompactification Y hY).c := by
      by_contra hc
      apply hrem
      intro p hp
      by_contra hn
      exact hc ⟨p, hp, by simpa [Compactification.remainder] using hn⟩
    have : Nonempty Y := by
      obtain ⟨y0, -⟩ := hpY
      exact ⟨y0⟩
    obtain ⟨S, hS⟩ : ∃ S : Set (betaCompactification X hX).Y,
        ∀ z, z ∈ S ↔ F₀ z ∈ Set.range (betaCompactification Y hY).c :=
      ⟨{z | F₀ z ∈ Set.range (betaCompactification Y hY).c}, fun z => Iff.rfl⟩
    have hcS : ∀ x : X, (betaCompactification X hX).c x ∈ S := fun x =>
      (hS _).2 ⟨f x, (hext₀ x).symm⟩
    have hemb : IsEmbedding (Set.codRestrict (betaCompactification X hX).c S hcS) :=
      (betaCompactification X hX).isEmbedding.codRestrict S hcS
    have hdense : DenseRange (Set.codRestrict (betaCompactification X hX).c S hcS) := by
      unfold DenseRange
      intro z
      rw [closure_subtype]
      have himg : (Subtype.val : S → (betaCompactification X hX).Y) ''
          Set.range (Set.codRestrict (betaCompactification X hX).c S hcS) =
            Set.range (betaCompactification X hX).c := by
        rw [← Set.range_comp]
        rfl
      rw [himg, (betaCompactification X hX).dense.closure_range]
      exact Set.mem_univ _
    have hne : Set.range (Set.codRestrict (betaCompactification X hX).c S hcS) ≠ Set.univ := by
      intro huniv
      have hq : (⟨p, (hS p).2 hpY⟩ : S) ∈ Set.range (Set.codRestrict (betaCompactification X hX).c S hcS) := by
        rw [huniv]
        exact Set.mem_univ _
      obtain ⟨x, hx⟩ := hq
      exact hp ⟨x, congrArg Subtype.val hx⟩
    obtain ⟨F', hF'⟩ : ∃ F' : S → Y, ∀ z : S,
        (betaCompactification Y hY).c (F' z) = F₀ z.1 :=
      ⟨fun z => Function.invFun (betaCompactification Y hY).c (F₀ z.1),
        fun z => Function.invFun_eq ((hS z.1).1 z.2)⟩
    have hF'c : Continuous F' := by
      rw [(betaCompactification Y hY).isEmbedding.continuous_iff]
      have hfun : (betaCompactification Y hY).c ∘ F' = F₀ ∘ Subtype.val := funext hF'
      rw [hfun]
      exact hF₀.comp continuous_subtypeVal
    have hext' : ∀ x : X, F' (Set.codRestrict (betaCompactification X hX).c S hcS x) = f x := by
      intro x
      apply (betaCompactification Y hY).isEmbedding.injective
      rw [hF']
      exact hext₀ x
    exact h S (Set.codRestrict (betaCompactification X hX).c S hcS) inferInstance hemb hdense hne
      ⟨F', hF'c, hext'⟩

end Engelking

end I3_7_17

section I3_7_18

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.18, implication (i) ⇒ (ii). Let `f : X → Y` be a continuous map of a Hausdorff
space `X` to a k-space `Y`. If `f` is perfect, then for every compact `Z ⊆ Y` the restriction of `f`
to `f⁻¹(Z) → Z` is perfect. -/
theorem isPerfectMapping_restrictPreimage_of_isPerfectMapping
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hX : T2Space X) (hY : IsKSpace Y)
    (hperf : IsPerfectMapping f) :
    ∀ Z : Set Y, IsCompact Z → IsPerfectMapping (Z.restrictPreimage f) := by
  -- The Hausdorffness of `X`, the continuity of `f` and the k-space property of `Y` are not
  -- needed for this implication; they are referenced only so the linter sees them as used.
  have _ := hf
  have _ := hX
  have _ := hY
  intro Z _
  exact isPerfectMapping_mapsTo_restrict_preimage hperf Z

/-- Engelking 3.7.18, implication (ii) ⇒ (iii). Let `f : X → Y` be a continuous map of a Hausdorff
space `X` to a k-space `Y`. If the restriction of `f` to `f⁻¹(Z) → Z` is perfect for every compact
`Z ⊆ Y`, then `f⁻¹(Z)` is compact for every compact `Z ⊆ Y`. -/
theorem isCompact_preimage_of_restrictPreimage_isPerfectMapping
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hX : T2Space X) (hY : IsKSpace Y)
    (hres : ∀ Z : Set Y, IsCompact Z → IsPerfectMapping (Z.restrictPreimage f)) :
    ∀ Z : Set Y, IsCompact Z → IsCompact (f ⁻¹' Z) := by
  -- Only the k-space property of `Y` (through its Hausdorffness) is used here.
  have _ := hf
  have _ := hX
  intro Z hZ
  -- The restriction over `Z` is perfect; applying Theorem 3.7.2 to it, with the whole codomain
  -- `Z` as the compact set, shows its whole domain `f⁻¹(Z)` is compact.
  have : T2Space Y := hY.1
  have hZc : CompactSpace ↥Z := isCompact_iff_compactSpace.1 hZ
  have hU : Engelking.IsCompactSpace (↥(Set.univ : Set ↥Z)) :=
    ⟨inferInstance, isCompact_iff_compactSpace.1 (isCompact_univ_iff.2 hZc)⟩
  have hcs := isCompactSpace_preimage_of_isPerfectMapping (hres Z hZ) hU
  have hcs' : CompactSpace ↥(Z.restrictPreimage f ⁻¹' (Set.univ : Set ↥Z)) := hcs.2
  rw [Set.preimage_univ] at hcs'
  have := hcs'
  exact isCompact_iff_compactSpace.2 (Homeomorph.compactSpace (Homeomorph.Set.univ _))

/-- Engelking 3.7.18, implication (iii) ⇒ (i). Let `f : X → Y` be a continuous map of a Hausdorff
space `X` to a k-space `Y`. If `f⁻¹(Z)` is compact for every compact `Z ⊆ Y`, then `f` is perfect. -/
theorem isPerfectMapping_of_isCompact_preimage
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hX : T2Space X) (hY : IsKSpace Y)
    (hcomp : ∀ Z : Set Y, IsCompact Z → IsCompact (f ⁻¹' Z)) :
    IsPerfectMapping f := by
  refine ⟨hX, ?_, fun y => hcomp {y} isCompact_singleton⟩
  have hT2 : T2Space Y := hY.1
  refine (isClosedMapping_iff_restrictPreimage_isClosedMapping hY hf).2 ?_
  intro Z hZ
  -- Each restriction has compact domain `f⁻¹(Z)` and Hausdorff codomain `Z`, so it is a closed
  -- mapping by Theorem 3.1.12.
  have : T2Space X := hX
  have hZc : CompactSpace ↥Z := hZ.2
  have hpre : IsCompact (f ⁻¹' Z) := hcomp Z (isCompact_iff_compactSpace.2 hZc)
  have hfc : CompactSpace ↥(f ⁻¹' Z) := isCompact_iff_compactSpace.1 hpre
  exact isClosedMapping_of_isCompactSpace_of_t2Space ⟨inferInstance, hfc⟩ inferInstance
    (Z.restrictPreimage f) (hf.restrictPreimage)

end Engelking

end I3_7_18

section I3_7_5

open Set Topology
namespace Engelking

/-- Fibres of `g` restricted to `f(X)` are compact: the fibre over `z` is the image under `f` of
the compact fibre of `g ∘ f` over `z`, viewed inside the subspace `f(X)`. -/
private theorem isCompact_fiber_restrict_range {X Y Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (h : IsPerfectMapping (g ∘ f)) (z : Z) :
    IsCompact ((g ∘ Subtype.val : Set.range f → Z) ⁻¹' {z}) := by
  have hK' : IsCompact (f '' ((g ∘ f) ⁻¹' {z})) := (h.2.2 z).image hf
  have hset : ((g ∘ Subtype.val : Set.range f → Z) ⁻¹' {z})
      = Subtype.val ⁻¹' (f '' ((g ∘ f) ⁻¹' {z})) := by
    ext w
    constructor
    · intro hw
      have hgw : g w.1 = z := hw
      obtain ⟨x, hx⟩ := w.2
      refine ⟨x, ?_, hx⟩
      show g (f x) = z
      rw [hx]
      exact hgw
    · rintro ⟨x, hx, hfx⟩
      show g w.1 = z
      rw [← hfx]
      exact hx
  rw [hset, Topology.IsInducing.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
    Set.inter_eq_right.mpr (Set.image_subset_range _ _)]
  exact hK'

/-- Engelking 3.7.5. Let `f : X → Y` and `g : Y → Z` be continuous, with `Y` Hausdorff. If the
composition `g ∘ f` is perfect, then the restriction of `g` to the image `f(X)` (as a map from the
subspace `f(X)`) is perfect. -/
theorem isPerfectMapping_restrict_range_of_comp_isPerfectMapping {X Y Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Y]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (hg : Continuous g)
    (h : IsPerfectMapping (g ∘ f)) :
    IsPerfectMapping (g ∘ Subtype.val : Set.range f → Z) := by
  refine ⟨inferInstance, isClosedMapping_domRestrict_range_of_comp hf hg h.2.1, ?_⟩
  intro z
  exact isCompact_fiber_restrict_range hf h z

/-- Engelking 3.7.5. Let `f : X → Y` and `g : Y → Z` be continuous, with `Y` Hausdorff. If the
composition `g ∘ f` is perfect, then `f` itself is perfect. -/
theorem isPerfectMapping_of_comp_isPerfectMapping {X Y Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Y]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (hg : Continuous g)
    (h : IsPerfectMapping (g ∘ f)) :
    IsPerfectMapping f := by
  refine ⟨h.1, ⟨hf, ?_⟩, ?_⟩
  · -- Closedness of `f`: a closed set `F` has image closed in `Y`.
    intro F hF
    rw [← closure_subset_iff_isClosed]
    intro y hy
    -- The compact fibre of `g ∘ f` over `g y`, intersected with `F`.
    have hLc : IsCompact (F ∩ (g ∘ f) ⁻¹' {g y}) := (h.2.2 (g y)).inter_left hF
    have key : y ∈ f '' (F ∩ (g ∘ f) ⁻¹' {g y}) := by
      by_contra hyL
      obtain ⟨V, U, hV, hU, hLV, hyU, hd⟩ :=
        (hLc.image hf).separation_of_notMem hyL
      -- The closed set of points of `F` whose images avoid `V`.
      have hM : IsClosed (F ∩ f ⁻¹' Vᶜ) := hF.inter (hV.isClosed_compl.preimage hf)
      have hzcl : g y ∈ closure ((g ∘ f) '' (F ∩ f ⁻¹' Vᶜ)) := by
        rw [mem_closure_iff]
        intro N hN hzN
        obtain ⟨w, ⟨hwU, hwN⟩, x, hxF, rfl⟩ :=
          mem_closure_iff.1 hy (U ∩ g ⁻¹' N) (hU.inter (hN.preimage hg)) ⟨hyU, hzN⟩
        refine ⟨g (f x), hwN, x, ⟨hxF, ?_⟩, rfl⟩
        exact fun hfxV => Set.disjoint_left.1 hd hfxV hwU
      have hcl := (h.2.1.2 _ hM).closure_eq
      rw [hcl] at hzcl
      obtain ⟨x, hxM, hgfx⟩ := hzcl
      have hxK : x ∈ F ∩ (g ∘ f) ⁻¹' {g y} := ⟨hxM.1, hgfx⟩
      exact hxM.2 (hLV ⟨x, hxK, rfl⟩)
    exact Set.image_mono Set.inter_subset_left key
  · -- Fibres of `f`: closed subsets of compact fibres of `g ∘ f`.
    intro y
    have hcl : IsClosed (f ⁻¹' {y}) := isClosed_singleton.preimage hf
    refine IsCompact.of_isClosed_subset (h.2.2 (g y)) hcl ?_
    intro x hx
    have hfx : f x = y := hx
    show g (f x) = g y
    rw [hfx]

end Engelking

end I3_7_5

section I3_7_25

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.25. The property of being a k-space is inherited along perfect mappings, from
the target back to the domain: if a perfect mapping `f : X → Y` is onto a k-space `Y`, then `X` is a
k-space. The domain is Hausdorff, as part of `IsPerfectMapping`. Both spaces live in one universe
(D6). -/
theorem isKSpace_of_isPerfectMapping_surjective
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) (hsurj : Function.Surjective f) (hY : IsKSpace Y) :
    IsKSpace X := by
  -- Surjectivity is not needed for the argument below; it is only part of the statement.
  have _ := hsurj
  have : T2Space X := hf.t2Space
  have : T2Space Y := hY.1
  have hfc : Continuous f := hf.continuous
  -- Step 1: the composite `f ∘ κ_X : kX → Y` (with `κ_X` the identity `kX → X`) is perfect.
  -- It is continuous, its domain is Hausdorff and `Y` is a k-space, so by 3.7.18 it suffices
  -- that preimages of compact sets are compact.
  have hcompact : ∀ Z : Set Y, IsCompact Z → IsCompact ((f ∘ KX.toX) ⁻¹' Z) := by
    intro Z hZ
    have hZs : IsCompactSpace ↥Z :=
      isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hZ⟩
    -- The preimage in `X` is compact by 3.7.2.
    have hpre : IsCompactSpace ↥(f ⁻¹' Z) := isCompactSpace_preimage_of_isPerfectMapping hf hZs
    have hK : IsCompact (f ⁻¹' Z) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hpre).2
    -- A compact subset of `X` is compact in `kX`, since the two topologies agree on it.
    have hS : ((f ∘ KX.toX) ⁻¹' Z : Set (KX X)) = KX.mk '' (f ⁻¹' Z) := by
      ext y
      exact ⟨fun h => ⟨KX.toX y, h, rfl⟩, fun ⟨x, hx, hxy⟩ => by subst hxy; exact hx⟩
    rw [hS]
    exact isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 (KX.isCompactSpace_mk_image hpre)).2
  have hg : IsPerfectMapping (f ∘ KX.toX) :=
    isPerfectMapping_of_isCompact_preimage (hfc.comp KX.continuous_toX) KX.t2Space hY hcompact
  -- Step 2: since `f ∘ κ_X` is perfect, so is `κ_X` (Proposition 3.7.5).
  have hκ : IsPerfectMapping (KX.toX : KX X → X) :=
    isPerfectMapping_of_comp_isPerfectMapping KX.continuous_toX hfc hg
  -- Step 3: `κ_X` is a closed continuous surjection, hence a quotient mapping. Composing with
  -- the quotient from `kX` (a k-space) shows that `X` is a k-space.
  have hcl : IsClosedMap (KX.toX : KX X → X) := (isClosedMapping_iff.1 hκ.2.1).2
  have hq : IsQuotientMapping (KX.toX : KX X → X) :=
    isQuotientMapping_iff.2 ⟨KX.continuous_toX, hcl.isQuotientMap KX.continuous_toX fun x => ⟨x, rfl⟩⟩
  exact isKSpace_of_quotient_image_of_isKSpace KX.isKSpace KX.toX hq

end Engelking

end I3_7_25

section I3_7_D_compact_to_hausdorff

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.7.D.compact-to-hausdorff. Every continuous map from a compact space to a Hausdorff
space is a perfect mapping. (The book obtains this from its results 3.1.2 and 3.1.12; the proof is
left to a later stage.) -/
theorem isPerfectMapping_of_continuous_of_isCompactSpace {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) (hY : T2Space Y) (f : X → Y) (hf : Continuous f) :
    IsPerfectMapping f := by
  -- Engelking's compact spaces are Hausdorff, so the domain condition is part of `hX`.
  obtain ⟨hT, hC⟩ := Engelking.isCompactSpace_iff.1 hX
  have : CompactSpace X := hC
  -- By 3.1.12 the map is closed; each fibre is a closed subset of the compact space `X`
  -- (preimage of a point, which is closed since `Y` is Hausdorff), hence compact.
  refine ⟨hT, Engelking.isClosedMapping_of_isCompactSpace_of_t2Space hX hY f hf, fun y => ?_⟩
  exact (isClosed_singleton.preimage hf).isCompact

end Engelking

end I3_7_D_compact_to_hausdorff

section I3_8_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.1. Every regular space with a countable base (second-countable) is a Lindelöf
space. Regularity is taken in Engelking's sense, which includes the `T₁` axiom. -/
theorem isLindelofSpace_of_isRegularSpace_of_secondCountable {X : Type u} [TopologicalSpace X]
    (hreg : IsRegularSpace X) (hsc : SecondCountable X) :
    IsLindelofSpace X := by
  unfold IsLindelofSpace HasCountableOpenSubcovers
  refine ⟨hreg, fun {S} U hU => ?_⟩
  -- A countable base gives weight at most `ℵ₀`, so by Theorem 1.1.14 the cover can be cut
  -- down to a subfamily indexed by a countable set with the same union.
  obtain ⟨S₀, hS₀, hcov⟩ :=
    exists_subset_card_le_iUnion_eq_iUnion_of_weight_le (m := Cardinal.aleph0) hsc U hU.2
  have hcount : S₀.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hS₀)
  exact ⟨S₀, hcount, hcov.trans hU.1⟩

end Engelking

end I3_8_1

section I3_8_12

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.12. For every topological space, the Lindelöf number is at most the network
weight. Both invariants are the glossary's cardinal functions (3.8.D.lindelof-number and
3.1.D.network-weight), and no regularity is assumed. -/
theorem lindelofNumber_le_networkWeight (X : Type u) [TopologicalSpace X] :
    lindelofNumber X ≤ networkWeight X := by
  -- Fix a network `𝒩` of cardinality `nw(X)`. Given an open cover `𝒰`, keep only the members of
  -- `𝒩` lying inside some member of `𝒰`; these still cover `X`, and each one is assigned a
  -- member of `𝒰` containing it. The assigned family has at most `|𝒩|` members.
  obtain ⟨𝒩, hN, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  rw [← hcard]
  unfold lindelofNumber
  refine csInf_le' ?_
  intro 𝒰 h𝒰
  classical
  let 𝒩' : Set (Set X) := {N | N ∈ 𝒩 ∧ ∃ U ∈ 𝒰, N ⊆ U}
  let f : Set X → Set X := fun N => if h : ∃ U ∈ 𝒰, N ⊆ U then h.choose else ∅
  have hf : ∀ N : Set X, (∃ U ∈ 𝒰, N ⊆ U) → f N ∈ 𝒰 ∧ N ⊆ f N := by
    intro N hN'
    simp only [f, hN', ↓reduceDIte]
    exact hN'.choose_spec
  refine ⟨f '' 𝒩', ⟨?_, ?_⟩, ?_, ?_⟩
  · -- the assigned sets cover `X`
    show ⋃₀ (f '' 𝒩') = univ
    rw [Set.eq_univ_iff_forall]
    intro x
    have hcov : ⋃₀ 𝒰 = univ := h𝒰.1
    obtain ⟨U, hUc, hxU⟩ := Set.mem_sUnion.1 (Set.eq_univ_iff_forall.1 hcov x)
    obtain ⟨M, hM, hxM, hMU⟩ := hN x U ⟨h𝒰.2 U hUc, hxU⟩
    have hM' : M ∈ 𝒩' := ⟨hM, U, hUc, hMU⟩
    exact Set.mem_sUnion.2 ⟨f M, Set.mem_image_of_mem f hM', (hf M ⟨U, hUc, hMU⟩).2 hxM⟩
  · -- every assigned set is open
    rintro V ⟨N, hN', rfl⟩
    exact h𝒰.2 _ (hf N hN'.2).1
  · -- each assigned set lies inside a member of `𝒰`
    rintro V ⟨N, hN', rfl⟩
    exact ⟨f N, (hf N hN'.2).1, subset_rfl⟩
  · -- the cardinality bound
    calc Cardinal.mk (f '' 𝒩') ≤ Cardinal.mk 𝒩' := Cardinal.mk_image_le
      _ ≤ Cardinal.mk 𝒩 := Cardinal.mk_le_mk_of_subset (fun N hN' => hN'.1)

end Engelking

end I3_8_12

section I3_8_14

open Set Topology
namespace Engelking

/-! Helpers for the Sorgenfrey line. A point of the Sorgenfrey line is a real number, and its
basic neighbourhoods are the half-open intervals `[x, q[` with `q` rational. The two abbreviations
below move a set between the Sorgenfrey topology and the usual topology of `ℝ` without any
change of elements; they are needed so that Lean elaborates the topology we mean. -/

/-- The same set of reals, read with the usual topology of `ℝ`. -/
private abbrev rSet (A : Set SorgenfreyLine) : Set ℝ := A

/-- The same set of reals, read with the Sorgenfrey topology. -/
private abbrev sSet (A : Set ℝ) : Set SorgenfreyLine := A

/-- An open set `W` of the Sorgenfrey line contains some `[x, q[` around each of its points. -/
private lemma sorg_nbhd_I3_8_14 (W : Set SorgenfreyLine) (hW : IsOpen W) (x : ℝ)
    (hx : x ∈ rSet W) : ∃ q : ℚ, x < q ∧ Ico x (q : ℝ) ⊆ rSet W := by
  obtain ⟨A, hA, hWA⟩ := (isOpen_sorgenfreyLine_iff W).1 hW
  have hx' : x ∈ ⋃₀ A := by rw [← hWA]; exact hx
  obtain ⟨V, hVA, hxV⟩ := mem_sUnion.1 hx'
  obtain ⟨a, q, -, rfl⟩ := hA hVA
  refine ⟨q, hxV.2, fun z hz => ?_⟩
  have hz' : z ∈ Ico (a : ℝ) (q : ℝ) := ⟨le_trans hxV.1 hz.1, hz.2⟩
  have hz'' : z ∈ ⋃₀ A := mem_sUnion.2 ⟨_, hVA, hz'⟩
  rw [← hWA] at hz''
  exact hz''

/-- A set `W` of reals is open in the Sorgenfrey topology as soon as each of its points `y` has
some rational `r > y` with `[y, r[ ⊆ W`. -/
private lemma sorg_isOpen_of (W : Set ℝ) (hW : ∀ y ∈ W, ∃ r : ℚ, y < r ∧ Ico y (r : ℝ) ⊆ W) :
    IsOpen (sSet W) := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{I | I ∈ sorgenfreyBase ∧ I ⊆ W}, fun I hI => hI.1, ?_⟩
  refine Set.ext fun (y : ℝ) => ?_
  constructor
  · intro hy
    obtain ⟨r, hyr, hsub⟩ := hW y hy
    exact mem_sUnion.2 ⟨@Ico ℝ _ y (r : ℝ), ⟨⟨y, r, hyr, rfl⟩, hsub⟩, ⟨le_rfl, hyr⟩⟩
  · intro hy
    obtain ⟨I, ⟨-, hIW⟩, hyI⟩ := mem_sUnion.1 hy
    exact hIW hyI

/-- The basic set `[x, q[` is open in the Sorgenfrey line. -/
private lemma sorg_isOpen_Ico_I3_8_14 (x : ℝ) (q : ℚ) : IsOpen (sSet (Ico x (q : ℝ))) :=
  sorg_isOpen_of _ fun _ hy => ⟨q, hy.2, fun _ hz => ⟨le_trans hy.1 hz.1, hz.2⟩⟩

/-- The basic set `[x, q[` is closed in the Sorgenfrey line: its complement is open. -/
private lemma sorg_isClosed_Ico (x : ℝ) (q : ℚ) :
    IsClosed (sSet (Ico x (q : ℝ))) := by
  refine isOpen_compl_iff.1 (sorg_isOpen_of (Ico x (q : ℝ))ᶜ fun y hy => ?_)
  by_cases h : y < x
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨r, hyr, fun z hz hzI => ?_⟩
    linarith [hz.2, hzI.1]
  · have hq : (q : ℝ) ≤ y := le_of_not_gt fun hlt => hy ⟨not_lt.1 h, hlt⟩
    obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨r, hyr, fun z hz hzI => ?_⟩
    linarith [hz.1, hzI.2]

/-- Singletons are closed in the Sorgenfrey line. -/
private lemma sorg_isClosed_singleton (x : ℝ) : IsClosed (sSet ({x} : Set ℝ)) := by
  refine isOpen_compl_iff.1 (sorg_isOpen_of ({x} : Set ℝ)ᶜ fun y hy => ?_)
  have hyx : y ≠ x := hy
  rcases lt_or_gt_of_ne hyx with h | h
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨r, hyr, fun z hz hzx => ?_⟩
    have := Set.mem_singleton_iff.1 hzx
    linarith [hz.2]
  · obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨r, hyr, fun z hz hzx => ?_⟩
    have := Set.mem_singleton_iff.1 hzx
    linarith [hz.1]

/-- The Sorgenfrey line is regular in Mathlib's sense: the basic sets are clopen. -/
private lemma sorg_regularSpace : RegularSpace SorgenfreyLine := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨O, hOs, hO, hxO⟩ := mem_nhds_iff.1 hs
  obtain ⟨q, hxq, hsub⟩ := sorg_nbhd_I3_8_14 O hO x hxO
  exact ⟨sSet (Ico x (q : ℝ)), (sorg_isOpen_Ico_I3_8_14 x q).mem_nhds ⟨le_rfl, hxq⟩,
    sorg_isClosed_Ico x q, fun z hz => hOs (hsub hz)⟩

/-- Engelking 3.8.14. The Sorgenfrey line $K$ is a Lindelöf space (in Engelking's sense, which
includes regularity). The named topology of `SorgenfreyLine` is used explicitly. -/
theorem isLindelofSpace_sorgenfreyLine : IsLindelofSpace SorgenfreyLine := by
  refine ⟨isRegularSpace_iff.2 ⟨⟨fun x => sorg_isClosed_singleton x⟩, sorg_regularSpace⟩, ?_⟩
  intro S U hU
  have hcov : (⋃ s, U s) = univ := hU.1
  -- The space `ℝ` is second countable, so its weight is at most `ℵ₀`.
  have hw : weight ℝ ≤ Cardinal.aleph0 := by
    obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis ℝ
    exact weight_le_iff.2 ⟨b, isBase_iff_isTopologicalBasis.2 hb,
      Cardinal.mk_le_aleph0_iff.2 hbc.to_subtype⟩
  -- Theorem 1.1.14 applied to the Euclidean interiors `V_s` of the sets `U_s`: countably many
  -- indices already give the same union `B`.
  obtain ⟨S0, hS0card, hS0eq⟩ := exists_subset_card_le_iUnion_eq_iUnion_of_weight_le hw
    (fun s => interior (rSet (U s))) (fun s => isOpen_interior)
  have hS0c : S0.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hS0card)
  -- The points of `A = ℝ \ B` are countably many: each `x ∈ A` has a rational `r_x` and a real
  -- `q_x` with `(x, q_x) ∩ A = ∅`, so the values `r_x` are distinct.
  have H : ∀ x ∈ (⋃ s, interior (rSet (U s)))ᶜ,
      ∃ r : ℚ, ∃ q : ℝ, x < r ∧ (r : ℝ) < q ∧
        ∀ y ∈ (⋃ s, interior (rSet (U s)))ᶜ, x < y → q ≤ y := by
    intro x _
    have hxU : x ∈ ⋃ s, U s := by rw [hcov]; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hxU
    obtain ⟨q, hxq, hsub⟩ := sorg_nbhd_I3_8_14 (U s) (hU.2 s) x hs
    have hIoo : Ioo x (q : ℝ) ⊆ interior (rSet (U s)) :=
      interior_maximal (fun z hz => hsub ⟨hz.1.le, hz.2⟩) isOpen_Ioo
    obtain ⟨r, hxr, hrq⟩ := exists_rat_btwn hxq
    refine ⟨r, q, hxr, hrq, fun y hy hxy => ?_⟩
    by_contra hlt
    exact hy (mem_iUnion.2 ⟨s, hIoo ⟨hxy, not_le.1 hlt⟩⟩)
  choose! f g hfg using H
  have hAc : ((⋃ s, interior (rSet (U s)))ᶜ).Countable := by
    refine Set.MapsTo.countable_of_injOn (f := f) (t := univ) (fun _ _ => mem_univ _) ?_
      Set.countable_univ
    intro x hx y hy hxy
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have h1 := (hfg x hx).2.1
      have h2 := (hfg x hx).2.2 y hy h
      have h3 := (hfg y hy).1
      have h4 : (f x : ℝ) = f y := by rw [hxy]
      linarith
    · have h1 := (hfg y hy).2.1
      have h2 := (hfg y hy).2.2 x hx h
      have h3 := (hfg x hx).1
      have h4 : (f x : ℝ) = f y := by rw [hxy]
      linarith
  -- Each point of `A` lies in some member of the cover.
  have hkcov : ∀ x ∈ (⋃ s, interior (rSet (U s)))ᶜ, ∃ s, x ∈ U s := by
    intro x _
    have hxU : x ∈ ⋃ s, U s := by rw [hcov]; exact mem_univ _
    exact mem_iUnion.1 hxU
  have hne : Nonempty S := by
    have h0 : (0 : ℝ) ∈ ⋃ s, U s := by rw [hcov]; exact mem_univ _
    obtain ⟨s, -⟩ := mem_iUnion.1 h0
    exact ⟨s⟩
  choose! k hk using hkcov
  refine ⟨S0 ∪ k '' (⋃ s, interior (rSet (U s)))ᶜ, hS0c.union (hAc.image k),
    eq_univ_of_forall fun (x : ℝ) => ?_⟩
  by_cases hx : (x : ℝ) ∈ ⋃ s, interior (rSet (U s))
  · rw [← hS0eq] at hx
    obtain ⟨s, hsS0, hxs⟩ := mem_iUnion₂.1 hx
    have hxs' : x ∈ rSet (U s) := interior_subset hxs
    exact mem_iUnion₂.2 ⟨s, mem_union_left _ hsS0, hxs'⟩
  · exact mem_iUnion₂.2 ⟨k x, mem_union_right _ (mem_image_of_mem k hx), hk x hx⟩

end Engelking

end I3_8_14

section I3_9_10

open Set Topology
namespace Engelking

universe u

/-! Strategy. Given compactifications `K0` of `X` and `K` of `Y`, the closure `W` of the graph of
`f` in `K0.Y × K.Y` is a compactification of `X` mapping onto both `K0.Y` and `K.Y`. Perfectness of
`f` shows that the points of `W` lying over `K.c(Y)` are exactly the graph points, and the same holds
over `K0.c(X)` for the first coordinate. Hence the remainders correspond under the two projections,
and an `F_σ` decomposition transfers through compact images. -/

/-- The graph map `x ↦ (c₀ x, c (f x))` into the product of the two compactifications. -/
private abbrev graphMap {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) (f : X → Y) : X → K0.Y × K.Y :=
  fun x => (K0.c x, K.c (f x))

/-- The closure of the graph of `f` in the product of the two compactifications. -/
private abbrev graphClosure {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) (f : X → Y) : Set (K0.Y × K.Y) :=
  closure (Set.range (graphMap K0 K f))

/-- A point of the graph closure lying over a point `c₀ x` of `c₀(X)` is the graph point at `x`. -/
private lemma graph_eq_of_fst_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hfc : Continuous f)
    {w : K0.Y × K.Y} (hw : w ∈ graphClosure K0 K f) {x : X} (hx : w.1 = K0.c x) :
    w = graphMap K0 K f x := by
  have key : w.2 = K.c (f x) := by
    by_contra hne
    obtain ⟨u, v, hu, hv, hwu, hfv, hd⟩ := t2_separation hne
    have hG : IsOpen (f ⁻¹' (K.c ⁻¹' v)) := (hv.preimage K.isEmbedding.continuous).preimage hfc
    obtain ⟨O0, hO0, hpre⟩ := (K0.isEmbedding.isInducing.isOpen_iff).1 hG
    have hxG : x ∈ f ⁻¹' (K.c ⁻¹' v) := hfv
    rw [← hpre] at hxG
    have hwO0 : w.1 ∈ O0 := by
      rw [hx]
      exact hxG
    obtain ⟨p, ⟨hp1, hp2⟩, x', rfl⟩ :=
      mem_closure_iff.1 hw (O0 ×ˢ u) (hO0.prod hu) ⟨hwO0, hwu⟩
    have hx'G : x' ∈ f ⁻¹' (K.c ⁻¹' v) := by
      rw [← hpre]
      exact hp1
    exact Set.disjoint_left.1 hd hp2 hx'G
  exact Prod.ext hx key

/-- A point of the graph closure lying over a point of `K.c(Y)` is a graph point. -/
private lemma graph_eq_of_snd_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hf : IsPerfectMapping f)
    {w : K0.Y × K.Y} (hw : w ∈ graphClosure K0 K f) {y : Y} (hy : w.2 = K.c y) :
    ∃ x : X, w = graphMap K0 K f x := by
  by_cases ha : w.1 ∈ Set.range K0.c
  · obtain ⟨x, hx⟩ := ha
    exact ⟨x, graph_eq_of_fst_eq K0 K hf.continuous hw hx.symm⟩
  · exfalso
    have hpC : w.1 ∉ K0.c '' (f ⁻¹' {y}) := by
      rintro ⟨x, -, hx⟩
      exact ha ⟨x, hx⟩
    have hC : IsCompact (K0.c '' (f ⁻¹' {y})) :=
      (hf.2.2 y).image K0.isEmbedding.continuous
    obtain ⟨V, U, hV, hU, hCV, hwU, hd⟩ := hC.separation_of_notMem hpC
    have hA : IsClosed ((K0.c ⁻¹' V)ᶜ) := (hV.preimage K0.isEmbedding.continuous).isClosed_compl
    have hfA : IsClosed (f '' (K0.c ⁻¹' V)ᶜ) := hf.2.1.2 _ hA
    have hyO : K.c y ∉ closure (K.c '' (f '' (K0.c ⁻¹' V)ᶜ)) := by
      intro hmem
      have hy' : y ∈ closure (f '' (K0.c ⁻¹' V)ᶜ) := by
        rw [K.isEmbedding.closure_eq_preimage_closure_image]
        exact hmem
      rw [hfA.closure_eq] at hy'
      obtain ⟨x, hxA, hxy⟩ := hy'
      have hxV : K0.c x ∈ V := hCV ⟨x, hxy, rfl⟩
      exact hxA hxV
    have hO : IsOpen (closure (K.c '' (f '' (K0.c ⁻¹' V)ᶜ)))ᶜ :=
      isClosed_closure.isOpen_compl
    obtain ⟨p, ⟨hp1, hp2⟩, x', rfl⟩ :=
      mem_closure_iff.1 hw (U ×ˢ (closure (K.c '' (f '' (K0.c ⁻¹' V)ᶜ)))ᶜ) (hU.prod hO)
        ⟨hwU, by rw [hy]; exact hyO⟩
    have hx'V : K0.c x' ∉ V := Set.disjoint_right.1 hd hp1
    have hmem : K.c (f x') ∈ closure (K.c '' (f '' (K0.c ⁻¹' V)ᶜ)) :=
      subset_closure ⟨f x', ⟨x', hx'V, rfl⟩, rfl⟩
    exact hp2 hmem

/-- The first projection of the graph closure is onto `K0.Y`. -/
private lemma fst_image_graphClosure {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) (f : X → Y) :
    Prod.fst '' graphClosure K0 K f = Set.univ := by
  have hc : IsClosed (Prod.fst '' graphClosure K0 K f) :=
    (isClosed_closure.isCompact.image continuous_fst).isClosed
  have hsub : closure (Set.range K0.c) ⊆ Prod.fst '' graphClosure K0 K f := by
    apply closure_minimal _ hc
    rintro _ ⟨x, rfl⟩
    exact ⟨graphMap K0 K f x, subset_closure ⟨x, rfl⟩, rfl⟩
  rw [K0.dense.closure_range] at hsub
  exact Set.univ_subset_iff.1 hsub

/-- The second projection of the graph closure is onto `K.Y` (uses surjectivity of `f`). -/
private lemma snd_image_graphClosure {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hsurj : Function.Surjective f) :
    Prod.snd '' graphClosure K0 K f = Set.univ := by
  have hc : IsClosed (Prod.snd '' graphClosure K0 K f) :=
    (isClosed_closure.isCompact.image continuous_snd).isClosed
  have hsub : closure (Set.range K.c) ⊆ Prod.snd '' graphClosure K0 K f := by
    apply closure_minimal _ hc
    rintro _ ⟨y, rfl⟩
    obtain ⟨x, rfl⟩ := hsurj y
    exact ⟨graphMap K0 K f x, subset_closure ⟨x, rfl⟩, rfl⟩
  rw [K.dense.closure_range] at hsub
  exact Set.univ_subset_iff.1 hsub

/-- Transfer of `F_σ`-remainders from `X` to `Y`. -/
private lemma isFsigma_remainder_of_fst {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hf : IsPerfectMapping f)
    (hsurj : Function.Surjective f) (hF : IsFsigma K0.remainder) : IsFsigma K.remainder := by
  obtain ⟨F, hFc, hFeq⟩ := hF
  have hrem : K.remainder = Prod.snd '' (graphClosure K0 K f ∩ Prod.fst ⁻¹' K0.remainder) := by
    ext b
    constructor
    · intro hb
      have hb' : b ∈ Prod.snd '' graphClosure K0 K f := by
        rw [snd_image_graphClosure K0 K hsurj]
        exact Set.mem_univ b
      obtain ⟨w, hwW, hwb⟩ := hb'
      refine ⟨w, ⟨hwW, ?_⟩, hwb⟩
      show w.1 ∉ Set.range K0.c
      rintro ⟨x, hx⟩
      have hw : w = graphMap K0 K f x := graph_eq_of_fst_eq K0 K hf.continuous hwW hx.symm
      have hw2 : w.2 = K.c (f x) := congrArg Prod.snd hw
      have hb' : b ∉ Set.range K.c := hb
      exact hb' ⟨f x, hw2.symm.trans hwb⟩
    · intro hb2
      obtain ⟨w, ⟨hwW, hw1⟩, hwb⟩ := hb2
      subst hwb
      show w.2 ∉ Set.range K.c
      rintro ⟨y, hy⟩
      obtain ⟨x, hx⟩ := graph_eq_of_snd_eq K0 K hf hwW hy.symm
      have hw1' : w.1 ∉ Set.range K0.c := hw1
      exact hw1' ⟨x, (congrArg Prod.fst hx).symm⟩
  refine ⟨fun n => Prod.snd '' (graphClosure K0 K f ∩ Prod.fst ⁻¹' F n), fun n => ?_, ?_⟩
  · have hcl : IsClosed (graphClosure K0 K f ∩ Prod.fst ⁻¹' F n) :=
      isClosed_closure.inter ((hFc n).preimage continuous_fst)
    exact (hcl.isCompact.image continuous_snd).isClosed
  · rw [hrem, hFeq]
    simp only [Set.preimage_iUnion, Set.inter_iUnion, Set.image_iUnion]

/-- Transfer of `F_σ`-remainders from `Y` to `X`. -/
private lemma isFsigma_remainder_of_snd {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hf : IsPerfectMapping f)
    (hG : IsFsigma K.remainder) : IsFsigma K0.remainder := by
  obtain ⟨G, hGc, hGeq⟩ := hG
  have hrem : K0.remainder = Prod.fst '' (graphClosure K0 K f ∩ Prod.snd ⁻¹' K.remainder) := by
    ext a
    constructor
    · intro ha
      have ha' : a ∈ Prod.fst '' graphClosure K0 K f := by
        rw [fst_image_graphClosure K0 K f]
        exact Set.mem_univ a
      obtain ⟨w, hwW, hwa⟩ := ha'
      refine ⟨w, ⟨hwW, ?_⟩, hwa⟩
      show w.2 ∉ Set.range K.c
      rintro ⟨y, hy⟩
      obtain ⟨x, hx⟩ := graph_eq_of_snd_eq K0 K hf hwW hy.symm
      have ha'' : a ∉ Set.range K0.c := ha
      exact ha'' ⟨x, (congrArg Prod.fst hx).symm.trans hwa⟩
    · intro ha2
      obtain ⟨w, ⟨hwW, hw2⟩, hwa⟩ := ha2
      subst hwa
      show w.1 ∉ Set.range K0.c
      rintro ⟨x, hx⟩
      have hw : w = graphMap K0 K f x := graph_eq_of_fst_eq K0 K hf.continuous hwW hx.symm
      have hw2' : w.2 = K.c (f x) := congrArg Prod.snd hw
      have hw2'' : w.2 ∉ Set.range K.c := hw2
      exact hw2'' ⟨f x, hw2'.symm⟩
  refine ⟨fun n => Prod.fst '' (graphClosure K0 K f ∩ Prod.snd ⁻¹' G n), fun n => ?_, ?_⟩
  · have hcl : IsClosed (graphClosure K0 K f ∩ Prod.snd ⁻¹' G n) :=
      isClosed_closure.inter ((hGc n).preimage continuous_snd)
    exact (hcl.isCompact.image continuous_fst).isClosed
  · rw [hrem, hGeq]
    simp only [Set.preimage_iUnion, Set.inter_iUnion, Set.image_iUnion]

/-- Engelking 3.9.10. If `X` and `Y` are Tychonoff spaces and a perfect mapping `f` maps `X` onto `Y`,
then `X` is Čech-complete if and only if `Y` is Čech-complete. -/
theorem isCechComplete_iff_of_isPerfectMapping_surjective {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (hY : IsTychonoff Y)
    (f : X → Y) (hf : IsPerfectMapping f) (hsurj : Function.Surjective f) :
    IsCechComplete X ↔ IsCechComplete Y := by
  constructor
  · intro h
    unfold IsCechComplete at h ⊢
    exact ⟨hY, fun K => isFsigma_remainder_of_fst (betaCompactification X hX) K hf hsurj
      (h.2 (betaCompactification X hX))⟩
  · intro h
    unfold IsCechComplete at h ⊢
    exact ⟨hX, fun K0 => isFsigma_remainder_of_snd K0 (betaCompactification Y hY) hf
      (h.2 (betaCompactification Y hY))⟩

end Engelking

end I3_9_10

section I3_9_7

open Set Topology
namespace Engelking

universe u

section Helpers

/-- The remainder of a compactification is the set of points of `K.Y` outside the image of `K.c`. -/
private lemma mem_remainder_iff' {Z : Type u} [TopologicalSpace Z] (K : Compactification Z) (y : K.Y) :
    y ∈ K.remainder ↔ y ∉ Set.range K.c :=
  Iff.rfl

/-- Čech-completeness is invariant under homeomorphisms: a compactification of the target pulls back
along the homeomorphism to a compactification of the source with the same remainder. -/
private lemma isCechComplete_of_homeomorph_I3_9_7 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) (hX : IsCechComplete X) : IsCechComplete Y := by
  refine ⟨?_, fun K => ?_⟩
  · rw [isTychonoff_iff]
    obtain ⟨h1, h2⟩ := (isTychonoff_iff.1 hX.isTychonoff)
    have := h1
    have := h2
    exact ⟨h.symm.isEmbedding.t1Space, h.symm.isEmbedding.isInducing.completelyRegularSpace⟩
  · have hrange : Set.range (K.c ∘ h) = Set.range K.c := by
      rw [Set.range_comp, h.surjective.range_eq, Set.image_univ]
    have hdense : DenseRange (K.c ∘ h) := by
      unfold DenseRange
      rw [hrange]
      exact K.dense
    let K' : Compactification X :=
      { Y := K.Y, c := K.c ∘ h, isEmbedding := K.isEmbedding.comp h.isEmbedding, dense := hdense }
    have hrem : K'.remainder = K.remainder := by
      show (Set.range (K.c ∘ h))ᶜ = (Set.range K.c)ᶜ
      rw [hrange]
    have key : IsFsigma K'.remainder := hX.2 K'
    rw [hrem] at key
    exact key

/-- A space whose points all have compact neighbourhoods and which is Tychonoff is Čech-complete: for
every compactification `K` the image of the space is open (a locally compact dense subspace of a Hausdorff
space is open), so the remainder is closed and hence an `F_σ`-set. -/
private lemma isOpen_range_of_compact_nbhds_I3_9_7 {Z : Type u} [TopologicalSpace Z] (K : Compactification Z)
    (hloc : ∀ z : Z, ∃ N : Set Z, IsCompact N ∧ N ∈ 𝓝 z) : IsOpen (Set.range K.c) := by
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨z, rfl⟩
  obtain ⟨N, hNc, hN⟩ := hloc z
  obtain ⟨V, hVN, hVo, hzV⟩ := mem_nhds_iff.1 hN
  obtain ⟨O, hO, hVpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hVo
  have hC : IsClosed (K.c '' N) := (hNc.image K.isEmbedding.continuous).isClosed
  refine ⟨O, ?_, hO, ?_⟩
  · intro y hy
    have hy' : y ∈ closure (Set.range K.c) := by
      rw [K.dense.closure_range]
      exact mem_univ y
    have h1 : y ∈ closure (O ∩ Set.range K.c) := hO.inter_closure ⟨hy, hy'⟩
    have h2 : O ∩ Set.range K.c ⊆ K.c '' N := by
      rintro w ⟨hwO, a, rfl⟩
      have ha : a ∈ V := by
        rw [← hVpre]
        exact hwO
      exact ⟨a, hVN ha, rfl⟩
    have h3 : closure (O ∩ Set.range K.c) ⊆ K.c '' N := closure_minimal h2 hC
    obtain ⟨a, _, rfl⟩ := h3 h1
    exact ⟨a, rfl⟩
  · rw [← hVpre] at hzV
    exact hzV

/-- A Tychonoff space in which every point has a compact neighbourhoods is Čech-complete. -/
private lemma isCechComplete_of_compact_nbhds {Z : Type u} [TopologicalSpace Z] (hZ : IsTychonoff Z)
    (hloc : ∀ z : Z, ∃ N : Set Z, IsCompact N ∧ N ∈ 𝓝 z) : IsCechComplete Z := by
  refine ⟨hZ, fun K => ?_⟩
  have hc : IsClosed K.remainder := by
    unfold Compactification.remainder
    exact (isOpen_range_of_compact_nbhds_I3_9_7 K hloc).isClosed_compl
  exact IsClosed.isFsigma hc

/-- A topological sum of Tychonoff spaces is Tychonoff, provided the summands are Hausdorff. -/
private lemma isTychonoff_sigma_of_summands {S : Type u} {Y : S → Type u} [∀ s, TopologicalSpace (Y s)]
    [∀ s, T2Space (Y s)] (h : ∀ s, IsTychonoff (Y s)) : IsTychonoff (Σ s, Y s) := by
  refine ⟨inferInstance, fun p F hF hp => ?_⟩
  obtain ⟨s, y⟩ := p
  have hG : IsClosed (Sigma.mk s ⁻¹' F) := hF.preimage continuous_sigmaMk
  have hyG : y ∉ Sigma.mk s ⁻¹' F := hp
  obtain ⟨g, hg, hg0, hg1⟩ := (h s).2 y (Sigma.mk s ⁻¹' F) hG hyG
  classical
  refine ⟨fun q => if hq : q.1 = s then g (hq ▸ q.2) else 1, ?_, ?_, ?_⟩
  · apply continuous_sigma
    intro t
    by_cases ht : t = s
    · subst ht
      exact hg.congr (fun a => by simp)
    · have hc : Continuous (fun _ : Y t => (1 : unitInterval)) := continuous_const
      exact hc.congr (fun a => by simp [ht])
  · simp [hg0]
  · rintro ⟨t, z⟩ hz
    by_cases ht : t = s
    · subst ht
      simpa using hg1 z hz
    · simp [ht]

/-- A sum of embeddings is an embedding of the sums. -/
private lemma isEmbedding_sigma_of_summands {S : Type u} {X Y : S → Type u} [∀ s, TopologicalSpace (X s)]
    [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X s → Y s) (hf : ∀ s, IsEmbedding (f s)) :
    IsEmbedding (fun p : Σ s, X s => (⟨p.1, f p.1 p.2⟩ : Σ s, Y s)) :=
  (isEmbedding_sigmaMap (f₁ := id) (f₂ := f) Function.injective_id).2 hf

end Helpers

/-- Engelking 3.9.7. A sum of spaces is Čech-complete exactly when each summand is Čech-complete. The sum is
Mathlib's `Sigma` type (S2_2), with the sum topology. -/
theorem isCechComplete_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    IsCechComplete (Σ s, X s) ↔ ∀ s, IsCechComplete (X s) := by
  constructor
  · intro hSig s
    have hcl : IsClosed (Set.range (Sigma.mk s : X s → Σ s, X s)) :=
      (Engelking.isClopen_range_sigmaMk s).isClosed
    have hT : IsCechComplete ↥(Set.range (Sigma.mk s : X s → Σ s, X s)) :=
      isCechComplete_of_isClosed hSig hcl
    exact isCechComplete_of_homeomorph_I3_9_7 (IsEmbedding.sigmaMk (i := s)).toHomeomorph.symm hT
  · intro hs
    have hT : ∀ s, IsTychonoff (X s) := fun s => (hs s).isTychonoff
    let K : ∀ s, Compactification (X s) := fun s => betaCompactification (X s) (hT s)
    have hF : ∀ s, ∃ F : ℕ → Set (K s).Y, (∀ n, IsClosed (F n)) ∧ (K s).remainder = ⋃ n, F n :=
      fun s => (hs s).2 (K s)
    choose F hFc hFeq using hF
    -- the sum of the compactifications of the summands
    have hYT : ∀ s, IsTychonoff (K s).Y := fun s => isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    have hZT : IsTychonoff (Σ s, (K s).Y) := isTychonoff_sigma_of_summands hYT
    have hZloc : ∀ z : (Σ s, (K s).Y), ∃ N : Set (Σ s, (K s).Y), IsCompact N ∧ N ∈ 𝓝 z := by
      rintro ⟨s, y⟩
      exact ⟨Set.range (Sigma.mk s), isCompact_range continuous_sigmaMk,
        isOpen_range_sigmaMk.mem_nhds ⟨y, rfl⟩⟩
    have hZC : IsCechComplete (Σ s, (K s).Y) := isCechComplete_of_compact_nbhds hZT hZloc
    -- the sum of the summands, embedded in the sum of the compactifications
    let j : (Σ s, X s) → (Σ s, (K s).Y) := fun p => ⟨p.1, (K p.1).c p.2⟩
    have hj : IsEmbedding j :=
      isEmbedding_sigma_of_summands (Y := fun s => (K s).Y) (fun s => (K s).c)
        (fun s => (K s).isEmbedding)
    let E : ℕ → Set (Σ s, (K s).Y) := fun n => {p | p.2 ∈ F p.1 n}
    have hEc : ∀ n, IsClosed (E n) := by
      intro n
      rw [isClosed_sigma_iff]
      intro s
      exact hFc s n
    have hrange : Set.range j = ⋂ n, (E n)ᶜ := by
      ext p
      rw [mem_iInter]
      constructor
      · rintro ⟨⟨s, x⟩, rfl⟩ n hn
        have hmem : (K s).c x ∈ (K s).remainder := by
          rw [hFeq s]
          exact mem_iUnion.2 ⟨n, hn⟩
        exact (mem_remainder_iff' _ _).1 hmem ⟨x, rfl⟩
      · intro hp
        obtain ⟨s, y⟩ := p
        have hy : y ∈ Set.range (K s).c := by
          by_contra hc
          have hr : y ∈ (K s).remainder := (mem_remainder_iff' _ _).2 hc
          rw [hFeq s] at hr
          obtain ⟨n, hn⟩ := mem_iUnion.1 hr
          exact hp n hn
        obtain ⟨x, rfl⟩ := hy
        exact ⟨⟨s, x⟩, rfl⟩
    have hGδ : IsGδ (Set.range j) := by
      rw [hrange]
      exact IsGδ.iInter_of_isOpen fun n => (hEc n).isOpen_compl
    have hA : IsCechComplete ↥(Set.range j) := isCechComplete_of_isGdelta hZC hGδ
    exact isCechComplete_of_homeomorph_I3_9_7 hj.toHomeomorph.symm hA

end Engelking

end I3_9_7

section I3_9_D_Tychonoff_hypothesis_essential_remark

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.D.Tychonoff-hypothesis-essential-remark (cited). There is a perfect surjection from a
Čech-complete space onto a space that is not Tychonoff. The book takes this from Exercise 3.9.D(c). -/
def Cited.perfectImage_cechComplete_not_tychonoff : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
    IsCechComplete X ∧ ¬ IsTychonoff Y ∧ Function.Surjective f ∧ IsPerfectMapping f

/-- Engelking 3.9.D.Tychonoff-hypothesis-essential-remark (cited). There is an open perfect surjection
from a space that is not Tychonoff onto a Čech-complete space. The book takes this from Exercise 3.9.D(c). -/
def Cited.openPerfect_nonTychonoff_onto_cechComplete : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
    ¬ IsTychonoff X ∧ IsCechComplete Y ∧ Function.Surjective f ∧ IsPerfectMapping f ∧ IsOpenMapping f

/-- Engelking 3.9.D.Tychonoff-hypothesis-essential-remark. Assuming the cited perfect surjection onto a
non-Tychonoff space, the conclusion of the Čech-completeness transfer theorem for perfect maps fails when the
Tychonoff hypothesis on the codomain is dropped. -/
theorem not_forall_cechComplete_iff_of_perfect_codomain
    (h : Cited.perfectImage_cechComplete_not_tychonoff.{u}) :
    ¬ ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      IsPerfectMapping f → Function.Surjective f → (IsCechComplete X ↔ IsCechComplete Y) := by
  intro hall
  obtain ⟨X, _, Y, _, f, hXc, hYn, hsurj, hperf⟩ := h
  have hiff := hall X Y f hperf hsurj
  exact hYn (hiff.mp hXc).isTychonoff

/-- Engelking 3.9.D.Tychonoff-hypothesis-essential-remark. Assuming the cited open perfect surjection from a
non-Tychonoff space onto a Čech-complete space, the conclusion of the Čech-completeness transfer theorem for
perfect maps fails when the Tychonoff hypothesis on the domain is dropped. -/
theorem not_forall_cechComplete_iff_of_perfect_domain
    (h : Cited.openPerfect_nonTychonoff_onto_cechComplete.{u}) :
    ¬ ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      IsPerfectMapping f → Function.Surjective f → (IsCechComplete X ↔ IsCechComplete Y) := by
  intro hall
  obtain ⟨X, _, Y, _, f, hXn, hYc, hsurj, hperf, _⟩ := h
  have hiff := hall X Y f hperf hsurj
  exact hXn (hiff.mpr hYc).isTychonoff

end Engelking

end I3_9_D_Tychonoff_hypothesis_essential_remark

section I3_10_11

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.11 (helper). Over a fibre of a perfect mapping, a locally finite family has an
open neighbourhood of the fibre meeting only finitely many members. The fibre is compact, so finitely
many of the local neighbourhoods already cover it, and their union is the required set. -/
private theorem exists_open_fibre_finite_meets {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {S : Type*} {f : X → Y} (hf : IsPerfectMapping f) {A : S → Set X}
    (hA : LocallyFiniteFamily A) (y : Y) :
    ∃ U : Set X, IsOpen U ∧ f ⁻¹' {y} ⊆ U ∧ {s | (U ∩ A s).Nonempty}.Finite := by
  choose W hW hWfin using (hA : ∀ x : X, ∃ U, IsNbhd x U ∧ {s | (U ∩ A s).Nonempty}.Finite)
  have hcpt : IsCompact (f ⁻¹' {y}) := hf.2.2 y
  obtain ⟨t, -, htcov⟩ :=
    hcpt.elim_nhds_subcover W (fun x _ => (hW x).1.mem_nhds (hW x).2)
  refine ⟨⋃ x ∈ t, W x, isOpen_biUnion fun x _ => (hW x).1, htcov, ?_⟩
  refine ((Finset.finite_toSet t).biUnion fun x _ => hWfin x).subset ?_
  rintro s ⟨z, hzU, hzA⟩
  obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 hzU
  exact mem_iUnion₂.2 ⟨x, hxt, ⟨z, hzx, hzA⟩⟩

/-- Engelking 3.10.11. If `f : X → Y` is a perfect mapping, then the image under `f` of a locally
finite indexed family of subsets of `X` is again a locally finite indexed family in `Y`. The family
is indexed by an arbitrary type `S`, and the local finiteness of the images is counted by index (D1). -/
theorem locallyFiniteFamily_image_of_isPerfectMapping
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {S : Type*} {f : X → Y} (hf : IsPerfectMapping f) {A : S → Set X}
    (hA : LocallyFiniteFamily A) :
    LocallyFiniteFamily (fun s => f '' A s) := by
  intro y
  obtain ⟨U, hUo, hfib, hUfin⟩ := exists_open_fibre_finite_meets hf hA y
  obtain ⟨V, hV, hVU⟩ :=
    (isClosedMapping_iff_forall_nbhd_preimage_subset hf.continuous).1 hf.2.1 y U hUo hfib
  refine ⟨V, hV, hUfin.subset ?_⟩
  rintro s ⟨z, hzV, x, hxA, hfx⟩
  have hfxV : f x ∈ V := hfx ▸ hzV
  exact ⟨x, hVU hfxV, hxA⟩

end Engelking

end I3_10_11

section I3_10_12

open Set Topology

namespace Engelking

universe u

/-- Helper (k-space property, closed form). In a k-space `Y`, a set `F` is closed as soon as
`F ∩ L` is relatively closed in every compact `L ⊆ Y`. The proof pulls the complement back along the
locally compact witness of the quotient description of `Y`, as in the proof of the open form. -/
private theorem isClosed_of_isKSpace_helper {Y : Type u} [TopologicalSpace Y] (hY : IsKSpace Y)
    (F : Set Y) (hF : ∀ L : Set Y, IsCompact L → IsClosed (Subtype.val ⁻¹' F : Set ↥L)) :
    IsClosed F := by
  rw [← isOpen_compl_iff]
  have hA : ∀ L : Set Y, IsCompact L → IsOpen (Subtype.val ⁻¹' Fᶜ : Set ↥L) := by
    intro L hL
    rw [Set.preimage_compl]
    exact (hF L hL).isOpen_compl
  obtain ⟨_, Z, _, g, hZ, hg⟩ := hY
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  apply hgq.isCoinducing.isOpen_preimage.1
  refine isOpen_iff_forall_mem_open.2 fun z hz => ?_
  obtain ⟨U, ⟨hUo, hzU⟩, hc⟩ := hZ z
  have hCc : IsCompact (closure U) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2
  have hC : IsOpen (Subtype.val ⁻¹' (g ⁻¹' Fᶜ) : Set ↥(closure U)) := by
    have hL := hA (g '' closure U) (hCc.image hgc)
    have hφ : Continuous (fun c : ↥(closure U) => (⟨g c, mem_image_of_mem g c.2⟩ : ↥(g '' closure U))) :=
      (hgc.comp continuous_subtypeVal).subtype_mk _
    exact hL.preimage hφ
  obtain ⟨t, ht, htV⟩ := isOpen_induced_iff.1 hC
  have h1 : ∀ w (hw : w ∈ closure U), w ∈ t ↔ w ∈ g ⁻¹' Fᶜ :=
    fun w hw => Set.ext_iff.1 htV ⟨w, hw⟩
  exact ⟨t ∩ U, fun w hw => (h1 w (subset_closure hw.2)).1 hw.1, ht.inter hUo,
    (h1 z (subset_closure hzU)).2 hz, hzU⟩

/-- Helper: restricting a locally finite indexed family to a subfamily keeps it locally finite. -/
private theorem locallyFiniteFamily_subtype_helper {X : Type*} [TopologicalSpace X] {S : Type*}
    (A : S → Set X) (hA : LocallyFiniteFamily A) (S₀ : Set S) :
    LocallyFiniteFamily (fun s : S₀ => A s) := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hA x
  exact ⟨U, hU, (hfin.preimage (fun a _ b _ h => Subtype.ext h)).subset fun s hs => hs⟩

/-- Helper: a family whose members are contained in a locally finite family is locally finite. -/
private theorem locallyFiniteFamily_of_subset_helper {X : Type*} [TopologicalSpace X] {S : Type*}
    (A C : S → Set X) (hsub : ∀ s, A s ⊆ C s) (hC : LocallyFiniteFamily C) :
    LocallyFiniteFamily A := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hC x
  exact ⟨U, hU, hfin.subset fun s hs => hs.mono (inter_subset_inter_right _ (hsub s))⟩

/-- Helper (the book's use of Theorem 3.7.1 and Lemma 3.10.11). Let `Z ⊆ Y` be compact and let
`{A_s × B_s}` be locally finite in `X × Y`, with `X` Hausdorff. If each `closure (B s)` meets `Z`
for `s` in the index set `S₀`, then `{A_s}_{s ∈ S₀}` is locally finite. The family
`{A_s × (Z ∩ closure B_s)}` is locally finite in `Z × X`; projecting along the compact factor `Z`
(a perfect mapping, Theorem 3.7.1) and applying Lemma 3.10.11 gives the claim. -/
private theorem locallyFinite_fst_of_compact_helper {S : Type*} {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y]
    (A : S → Set X) (B : S → Set Y) (hloc : LocallyFiniteFamily (fun s => A s ×ˢ B s))
    (Z : Set Y) (hZ : IsCompact Z) (S₀ : Set S)
    (hS₀ : ∀ s ∈ S₀, (Z ∩ closure (B s)).Nonempty) :
    LocallyFiniteFamily (fun s : S₀ => A s) := by
  have hZc : IsCompactSpace ↥Z := isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hZ⟩
  have hP : IsPerfectMapping (Prod.snd : ↥Z × X → X) :=
    isPerfectMapping_snd_of_isCompactSpace hZc ‹T2Space X›
  have hC : LocallyFiniteFamily
      (fun s : S₀ => (Subtype.val ⁻¹' closure (B s.1) : Set ↥Z) ×ˢ A s.1) := by
    rintro ⟨z, x⟩
    obtain ⟨W, hW, hWfin⟩ := hloc (x, z.1)
    obtain ⟨u, v, hu, hv, hxu, hzv, huv⟩ := isOpen_prod_iff.1 hW.1 x z.1 hW.2
    refine ⟨(Subtype.val ⁻¹' v : Set ↥Z) ×ˢ u,
      ⟨(hv.preimage continuous_subtypeVal).prod hu, hzv, hxu⟩, ?_⟩
    refine (hWfin.preimage (fun a _ b _ h => Subtype.ext h)).subset ?_
    rintro s ⟨⟨z', a⟩, ⟨hz'v, hau⟩, hz'cl, haA⟩
    obtain ⟨b, hbv, hbB⟩ := mem_closure_iff.1 hz'cl v hv hz'v
    exact ⟨(a, b), huv ⟨hau, hbv⟩, haA, hbB⟩
  have heq : (fun s : S₀ => Prod.snd '' ((Subtype.val ⁻¹' closure (B s.1) : Set ↥Z) ×ˢ A s.1))
      = fun s : S₀ => A s.1 := by
    funext s
    ext a
    constructor
    · rintro ⟨⟨z, a'⟩, ⟨_, ha'⟩, rfl⟩
      exact ha'
    · intro ha
      obtain ⟨z, hzZ, hzcl⟩ := hS₀ s.1 s.2
      exact ⟨(⟨z, hzZ⟩, a), ⟨hzcl, ha⟩, rfl⟩
  have himg := locallyFiniteFamily_image_of_isPerfectMapping hP hC
  rw [heq] at himg
  exact himg

/-- Engelking 3.10.12. Let `{A_s × B_s}_{s ∈ S}`, where `|S| ≥ ℵ₀`, be a locally finite family of
non-empty subsets of `X × Y`, where `X` is a Hausdorff space and `Y` is a `k`-space. Then there is an
infinite `S₀ ⊆ S` such that `{A_s}_{s ∈ S₀}` is locally finite, or `{B_s}_{s ∈ S₀}` is locally
finite. -/
theorem exists_infinite_locallyFinite_fst_or_snd_of_locallyFinite_prod
    {S : Type*} {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] (hY : IsKSpace Y) (hS : Cardinal.aleph0 ≤ Cardinal.mk S)
    (A : S → Set X) (B : S → Set Y) (hne : ∀ s, (A s ×ˢ B s).Nonempty)
    (hloc : LocallyFiniteFamily (fun s => A s ×ˢ B s)) :
    ∃ S₀ : Set S, S₀.Infinite ∧
      (LocallyFiniteFamily (fun s : S₀ => A s) ∨ LocallyFiniteFamily (fun s : S₀ => B s)) := by
  -- Non-emptiness of the members is not needed for the argument below.
  have _hneUnused := hne
  have hYT2 : T2Space Y := hY.1
  by_cases hcl : LocallyFiniteFamily (fun s => closure (B s))
  · -- The closures of the `B_s` are locally finite: take `S₀ = S`.
    have hinfS : Infinite S := Cardinal.infinite_iff.2 hS
    refine ⟨Set.univ, Set.infinite_univ, Or.inr ?_⟩
    have hB : LocallyFiniteFamily B :=
      locallyFiniteFamily_of_subset_helper B (fun s => closure (B s))
        (fun s => subset_closure) hcl
    exact locallyFiniteFamily_subtype_helper B hB Set.univ
  · -- Some point `y` has every neighbourhood meeting `B_s` for infinitely many `s`.
    have hy : ∃ y : Y, ∀ U : Set Y, IsOpen U → y ∈ U →
        {s | (U ∩ closure (B s)).Nonempty}.Infinite := by
      by_contra hcon
      apply hcl
      intro y
      by_contra hnb
      apply hcon
      refine ⟨y, fun U hU hyU => ?_⟩
      intro hfin
      apply hnb
      exact ⟨U, ⟨hU, hyU⟩, hfin⟩
    obtain ⟨y, hyinf⟩ := hy
    by_cases hfinSy : {s | y ∈ closure (B s)}.Finite
    · -- `S(y)` is finite. Let `B = ⋃ {closure B_s : s ∉ S(y)}`; it is not closed.
      set T : Set S := {s | y ∉ closure (B s)} with hT
      set Bset : Set Y := ⋃ s ∈ T, closure (B s) with hBset
      have hyB : y ∈ closure Bset := by
        rw [mem_closure_iff]
        intro U hU hyU
        obtain ⟨s, hsU, hsT⟩ : ∃ s, (U ∩ closure (B s)).Nonempty ∧ s ∈ T := by
          by_contra hcon
          push Not at hcon
          apply hyinf U hU hyU
          exact hfinSy.subset fun s hs => by_contra fun hn => hcon s hs hn
        obtain ⟨p, hpU, hpcl⟩ := hsU
        exact ⟨p, hpU, mem_biUnion hsT hpcl⟩
      have hyNotB : y ∉ Bset := by
        intro hyb
        obtain ⟨s, hsT, hys⟩ := mem_iUnion₂.1 hyb
        exact hsT hys
      have hnotclosed : ¬ IsClosed Bset := by
        intro hc
        apply hyNotB
        rw [hc.closure_eq] at hyB
        exact hyB
      obtain ⟨Z, hZc, hZnc⟩ : ∃ Z : Set Y, IsCompact Z ∧
          ¬ IsClosed (Subtype.val ⁻¹' Bset : Set ↥Z) := by
        by_contra hcon
        push Not at hcon
        exact hnotclosed (isClosed_of_isKSpace_helper hY Bset fun L hL => by
          by_contra hn
          exact hn (hcon L hL))
      set S₀ : Set S := {s | s ∈ T ∧ (Z ∩ closure (B s)).Nonempty} with hS₀def
      have hS₀inf : S₀.Infinite := by
        intro hfinS₀
        apply hZnc
        have heq : (Subtype.val ⁻¹' Bset : Set ↥Z) = ⋃ s ∈ S₀, (Subtype.val ⁻¹' closure (B s) : Set ↥Z) := by
          ext z
          simp only [Set.mem_preimage, hBset, mem_iUnion₂]
          constructor
          · rintro ⟨s, hsT, hzs⟩
            exact ⟨s, ⟨hsT, ⟨z.1, z.2, hzs⟩⟩, hzs⟩
          · rintro ⟨s, ⟨hsT, _⟩, hzs⟩
            exact ⟨s, hsT, hzs⟩
        rw [heq]
        exact hfinS₀.isClosed_biUnion fun s _ => isClosed_closure.preimage continuous_subtypeVal
      refine ⟨S₀, hS₀inf, Or.inl ?_⟩
      exact locallyFinite_fst_of_compact_helper A B hloc Z hZc S₀ fun s hs => hs.2
    · -- `S(y)` is infinite: take `Z = {y}` and `S₀ = S(y)`.
      refine ⟨{s | y ∈ closure (B s)}, hfinSy, Or.inl ?_⟩
      refine locallyFinite_fst_of_compact_helper A B hloc {y} isCompact_singleton _ fun s hs => ?_
      exact ⟨y, rfl, hs⟩

end Engelking

end I3_10_12

section I3_10_13

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.13. The product of a countably compact space with a countably compact k-space is
countably compact. -/
theorem isCountablyCompactSpace_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsCountablyCompactSpace Y) (hYk : IsKSpace Y) :
    IsCountablyCompactSpace (X × Y) := by
  have : T2Space X := hX.1
  have : T2Space Y := hY.1
  -- Condition (iii) of 3.10.3 holds for `X` and for `Y`.
  have hiiiX := ((tfae_isCountablyCompactSpace (X := X)).out 1 3).1 hX
  have hiiiY := ((tfae_isCountablyCompactSpace (X := Y)).out 1 3).1 hY
  refine ((tfae_isCountablyCompactSpace (X := X × Y)).out 1 3).2 ?_
  intro S A hA hsing
  by_contra hS
  have hinf : Infinite S := not_finite_iff_infinite.1 hS
  have hcard : Cardinal.aleph0 ≤ Cardinal.mk S := Cardinal.infinite_iff.1 hinf
  -- Each `A s` is a singleton `{(x s, y s)}`; split it into the product of two singletons.
  choose p hp using hsing
  have hfam : (fun s => ({(p s).1} : Set X) ×ˢ ({(p s).2} : Set Y)) = A := by
    funext s
    rw [hp s, Set.singleton_prod_singleton]
  have hloc : LocallyFiniteFamily (fun s => ({(p s).1} : Set X) ×ˢ ({(p s).2} : Set Y)) := by
    rw [hfam]
    exact hA
  have hne : ∀ s, (({(p s).1} : Set X) ×ˢ ({(p s).2} : Set Y)).Nonempty :=
    fun s => ⟨p s, Set.mk_mem_prod (Set.mem_singleton _) (Set.mem_singleton _)⟩
  -- Engelking 3.10.12 gives an infinite `S₀` on which one of the two projections is locally finite.
  obtain ⟨S₀, hS₀inf, hor⟩ := exists_infinite_locallyFinite_fst_or_snd_of_locallyFinite_prod
    hYk hcard (fun s => ({(p s).1} : Set X)) (fun s => ({(p s).2} : Set Y)) hne hloc
  rcases hor with hX' | hY'
  · have hfin : Finite (↥S₀) :=
      hiiiX ↥S₀ (fun s => ({(p s.1).1} : Set X)) hX' (fun s => ⟨(p s.1).1, rfl⟩)
    exact hS₀inf (Set.finite_coe_iff.1 hfin)
  · have hfin : Finite (↥S₀) :=
      hiiiY ↥S₀ (fun s => ({(p s.1).2} : Set Y)) hY' (fun s => ⟨(p s.1).2, rfl⟩)
    exact hS₀inf (Set.finite_coe_iff.1 hfin)

end Engelking

end I3_10_13

section I3_10_14

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.14. The product of a countably compact space and a compact space is countably compact. -/
theorem isCountablyCompactSpace_prod_of_isCountablyCompactSpace_isCompactSpace
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsCompactSpace Y) :
    IsCountablyCompactSpace (X × Y) := by
  -- A compact space is Hausdorff, so it is a k-space: it is locally compact (hence a k-space
  -- by 3.3.D.lc-is-k), and it is countably compact (by the glossary bridge for compact spaces).
  have : T2Space Y := hY.1
  have : CompactSpace Y := hY.2
  have hloc : IsLocallyCompactSpace Y :=
    isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
  have hk : IsKSpace Y := isKSpace_of_isLocallyCompactSpace hloc
  exact isCountablyCompactSpace_prod hX hY.isCountablyCompactSpace hk

end Engelking

end I3_10_14

section I3_10_15

open Set Topology Filter
namespace Engelking

universe u

/-- The disjoint sum of all compact subsets of `Y`, each taken as a subspace. -/
private abbrev CompactPiece (Y : Type u) [TopologicalSpace Y] :=
  Σ K : {K : Set Y // IsCompact K}, ↥K.1

/-- A disjoint sum of compact spaces is locally compact in Engelking's sense. -/
private theorem isLocallyCompactSpace_compactPiece (Y : Type u) [TopologicalSpace Y]
    (hT2 : T2Space Y) : IsLocallyCompactSpace (CompactPiece Y) := by
  rintro ⟨K, x⟩
  refine ⟨range (Sigma.mk K), ⟨isOpen_range_sigmaMk, mem_range_self x⟩, ?_⟩
  -- Each summand is clopen, so the closure of the summand is the summand itself.
  have hcl := (_root_.isClopen_range_sigmaMk (X := fun K : {K : Set Y // IsCompact K} => ↥K.1)
    (i := K)).isClosed.closure_eq
  rw [hcl]
  have : CompactSpace ↥K.1 := isCompact_iff_compactSpace.1 K.2
  have hcont : Continuous (fun x : ↥K.1 => (⟨K, x⟩ : CompactPiece Y)) :=
    continuous_sigmaMk (σ := fun K : {K : Set Y // IsCompact K} => ↥K.1) (i := K)
  have hc : IsCompact (range fun x : ↥K.1 => (⟨K, x⟩ : CompactPiece Y)) := isCompact_range hcont
  exact ⟨inferInstance, isCompact_iff_compactSpace.1 hc⟩

/-- A Hausdorff sequential space is a k-space: it is the image of the disjoint sum of its compact
subsets under a quotient map. -/
private theorem isKSpace_of_isSequentialSpace_I3_10_15 (Y : Type u) [TopologicalSpace Y] (hT2 : T2Space Y)
    (hYseq : IsSequentialSpace Y) : IsKSpace Y := by
  let f : CompactPiece Y → Y := fun p => p.2.1
  have hf : Continuous f := continuous_sigma fun K => continuous_subtypeVal
  have hsurj : Function.Surjective f := fun y =>
    ⟨⟨⟨{y}, isCompact_singleton⟩, ⟨y, Set.mem_singleton y⟩⟩, rfl⟩
  have hquot : IsQuotientMap f := by
    refine isQuotientMap_iff_isClosed.2 ⟨hsurj, fun s => ⟨fun hs => hs.preimage hf, fun hs => ?_⟩⟩
    -- Show `s` is sequentially closed, then use Engelking's sequential property.
    refine (hYseq s).2 ?_
    intro t ht x hx
    have htend : Tendsto t atTop (𝓝 x) := mem_seqLim_iff.1 hx
    -- The range of `t` together with its limit is compact.
    let Kc : {K : Set Y // IsCompact K} := ⟨insert x (range t), htend.isCompact_insert_range⟩
    have hcl := hs.preimage (continuous_sigmaMk (σ := fun K : {K : Set Y // IsCompact K} => ↥K.1)
      (i := Kc) : Continuous (fun x : ↥Kc.1 => (⟨Kc, x⟩ : CompactPiece Y)))
    have hu : Tendsto (fun n => (⟨t n, mem_insert_of_mem x (mem_range_self n)⟩ : ↥Kc.1)) atTop
        (𝓝 ⟨x, mem_insert x _⟩) :=
      tendsto_subtype_rng.2 htend
    exact hcl.mem_of_tendsto hu (Eventually.of_forall fun n => ht n)
  exact ⟨hT2, CompactPiece Y, inferInstance, f, isLocallyCompactSpace_compactPiece Y hT2,
    isQuotientMapping_iff.2 ⟨hf, hquot⟩⟩

/-- Engelking 3.10.15. The product of a countably compact space and a countably compact sequential
space is countably compact. -/
theorem isCountablyCompactSpace_prod_of_isCountablyCompactSpace_of_isSequentialSpace
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsCountablyCompactSpace Y)
    (hYseq : IsSequentialSpace Y) :
    IsCountablyCompactSpace (X × Y) :=
  -- A sequential space is a k-space, so Engelking 3.10.13 applies.
  isCountablyCompactSpace_prod hX hY (isKSpace_of_isSequentialSpace_I3_10_15 Y hY.1 hYseq)

end Engelking

end I3_10_15

section I3_10_26

open Set Topology

namespace Engelking

universe u

/-- Helper: a family whose members are contained in a locally finite family is locally finite. -/
private theorem locallyFiniteFamily_mono_helper {X : Type*} [TopologicalSpace X] {S : Type*}
    (A C : S → Set X) (hsub : ∀ s, A s ⊆ C s) (hC : LocallyFiniteFamily C) :
    LocallyFiniteFamily A := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hC x
  exact ⟨U, hU, hfin.subset fun s hs => hs.mono (inter_subset_inter_right _ (hsub s))⟩

/-- Engelking 3.10.26. The Cartesian product of a pseudocompact space and a pseudocompact k-space
is pseudocompact. -/
theorem isPseudocompactSpace_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPseudocompactSpace X) (hY : IsPseudocompactSpace Y) (hYk : IsKSpace Y) :
    IsPseudocompactSpace (X × Y) := by
  have hXc := isTychonoff_iff.1 hX.1
  have hYc := isTychonoff_iff.1 hY.1
  have : T1Space X := hXc.1
  have : CompletelyRegularSpace X := hXc.2
  have : T1Space Y := hYc.1
  have : CompletelyRegularSpace Y := hYc.2
  have hXT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX.1
    infer_instance
  have hXYT : IsTychonoff (X × Y) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  -- Condition (ii) of 3.10.22 for the two factors.
  have hiiX : ∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s)) → (∀ s, (A s).Nonempty) →
      LocallyFiniteFamily A → Finite S := by
    have T := tfae_isPseudocompactSpace_locallyFinite.{u, u} hX.1
    exact (T.out 1 2).mp hX
  have hiiY : ∀ (S : Type u) (A : S → Set Y), (∀ s, IsOpen (A s)) → (∀ s, (A s).Nonempty) →
      LocallyFiniteFamily A → Finite S := by
    have T := tfae_isPseudocompactSpace_locallyFinite.{u, u} hY.1
    exact (T.out 1 2).mp hY
  -- Condition (ii) of 3.10.22 for the product.
  have hiiXY : ∀ (S : Type u) (A : S → Set (X × Y)), (∀ s, IsOpen (A s)) →
      (∀ s, (A s).Nonempty) → LocallyFiniteFamily A → Finite S := by
    intro S A hopen hne hlf
    by_contra hfin
    have hinf : Infinite S := not_finite_iff_infinite.mp hfin
    have hS : Cardinal.aleph0 ≤ Cardinal.mk S := Cardinal.infinite_iff.1 hinf
    -- Every nonempty open set of the product contains a nonempty open box.
    have hbox : ∀ s, ∃ (u : Set X) (v : Set Y), IsOpen u ∧ IsOpen v ∧ (u ×ˢ v).Nonempty ∧
        u ×ˢ v ⊆ A s := by
      intro s
      obtain ⟨⟨x, y⟩, hxy⟩ := hne s
      obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 (hopen s) x y hxy
      exact ⟨u, v, hu, hv, ⟨(x, y), hxu, hyv⟩, huv⟩
    choose U V hUo hVo hUVne hUVsub using hbox
    have hloc : LocallyFiniteFamily (fun s => U s ×ˢ V s) :=
      locallyFiniteFamily_mono_helper (fun s => U s ×ˢ V s) A hUVsub hlf
    obtain ⟨S₀, hS₀inf, hcase⟩ :=
      exists_infinite_locallyFinite_fst_or_snd_of_locallyFinite_prod hYk hS U V hUVne hloc
    rcases hcase with hUlf | hVlf
    · have hfinS₀ : Finite S₀ :=
        hiiX S₀ (fun s : S₀ => U s) (fun s => hUo s) (fun s => (hUVne s).fst) hUlf
      exact hS₀inf (Set.finite_coe_iff.mp hfinS₀)
    · have hfinS₀ : Finite S₀ :=
        hiiY S₀ (fun s : S₀ => V s) (fun s => hVo s) (fun s => (hUVne s).snd) hVlf
      exact hS₀inf (Set.finite_coe_iff.mp hfinS₀)
  have T := tfae_isPseudocompactSpace_locallyFinite.{u, u} hXYT
  exact (T.out 2 1).mp hiiXY

end Engelking

end I3_10_26

section I3_11_1

open Set Topology

namespace Engelking

universe u

/-- A compact space (Hausdorff and quasi-compact) is Tychonoff: it is normal, hence `T_{3½}`. -/
private lemma isTychonoff_of_isCompact_aux {X : Type u} [TopologicalSpace X] (h : IsCompactSpace X) :
    IsTychonoff X := by
  obtain ⟨h2, h3⟩ := h
  have : T2Space X := h2
  have : CompactSpace X := h3
  rw [isTychonoff_iff_t35Space]
  infer_instance

/-- A compact space is pseudocompact: it is Tychonoff, and every continuous real function has compact,
hence bounded, range. -/
private lemma isPseudocompactSpace_of_isCompact_aux {X : Type u} [TopologicalSpace X]
    (h : IsCompactSpace X) : IsPseudocompactSpace X := by
  have hT := isTychonoff_of_isCompact_aux h
  obtain ⟨h2, h3⟩ := h
  have : CompactSpace X := h3
  refine ⟨hT, fun f hf => ?_⟩
  exact isBoundedFunction_iff.2 ⟨(isCompact_range hf).bddAbove, (isCompact_range hf).bddBelow⟩

/-- A compact space is realcompact: it is Tychonoff, and the image of `X` under any map satisfying (RC1)
is compact, hence closed in the Hausdorff target, so it cannot be dense and non-closed. -/
private lemma isRealcompactSpace_of_isCompact_aux {X : Type u} [TopologicalSpace X] (h : IsCompactSpace X) :
    IsRealcompactSpace X := by
  classical
  have hTych := isTychonoff_of_isCompact_aux h
  obtain ⟨h2, h3⟩ := h
  have : T2Space X := h2
  have : CompactSpace X := h3
  refine ⟨hTych, ?_⟩
  rintro ⟨Y, τ, r, hY, ⟨hemb, hne, hdense⟩, _⟩
  let : TopologicalSpace Y := τ
  have : T2Space Y := by
    have := (isTychonoff_iff_t35Space (X := Y)).mp hY
    infer_instance
  have hcpt : IsCompact (range r) := isCompact_range hemb.continuous
  have hclosed : IsClosed (range r) := hcpt.isClosed
  exact hne (hclosed.closure_eq).symm

/-- Engelking 3.11.1. A topological space is compact exactly when it is both pseudocompact and
realcompact. -/
theorem isCompactSpace_iff_isPseudocompactSpace_and_isRealcompactSpace {X : Type u} [TopologicalSpace X] :
    IsCompactSpace X ↔ IsPseudocompactSpace X ∧ IsRealcompactSpace X := by
  constructor
  · intro h
    exact ⟨isPseudocompactSpace_of_isCompact_aux h, isRealcompactSpace_of_isCompact_aux h⟩
  · rintro ⟨hps, hreal⟩
    -- Work with the Stone-Čech compactification `βX` of the Tychonoff space `X`.
    have hX : IsTychonoff X := hreal.isTychonoff
    have : T35Space X := (isTychonoff_iff_t35Space).mp hX
    have hY : IsTychonoff (StoneCech X) := by
      rw [isTychonoff_iff_t35Space]
      infer_instance
    by_contra hnc
    -- The pair `(βX, unit)` satisfies (RC1): `X` is dense in `βX`, and not all of `βX`, since
    -- otherwise `X` would be homeomorphic to the compact space `βX`.
    have hne : range (stoneCechUnit : X → StoneCech X) ≠ univ := by
      intro heq
      have hcompX : CompactSpace X := by
        have hc : IsCompact (univ : Set X) := by
          rw [isEmbedding_stoneCechUnit.isCompact_iff, image_univ, heq]
          exact isCompact_univ
        exact isCompact_univ_iff.mp hc
      exact hnc (show T2Space X ∧ CompactSpace X from ⟨inferInstance, hcompX⟩)
    have hRC1 : IsRC1 (stoneCechUnit : X → StoneCech X) := by
      refine ⟨isEmbedding_stoneCechUnit, ?_, denseRange_stoneCechUnit.closure_range⟩
      intro heq
      apply hne
      rw [denseRange_stoneCechUnit.closure_range] at heq
      exact heq
    -- Realcompactness rules out (RC1) together with (RC2) for `βX`, so (RC2) fails.
    have hnRC2 : ¬ IsRC2 (stoneCechUnit : X → StoneCech X) :=
      fun h => hreal.2 ⟨StoneCech X, inferInstance, stoneCechUnit, hY, hRC1, h⟩
    -- Hence some continuous `f : X → ℝ` has no continuous extension over `βX`.
    obtain ⟨f, hf, hnext⟩ : ∃ f : X → ℝ, Continuous f ∧
        ¬ ∃ g : StoneCech X → ℝ, Continuous g ∧ g ∘ stoneCechUnit = f := by
      by_contra hcon
      exact hnRC2 (fun f hf => by_contra fun hne' => hcon ⟨f, hf, hne'⟩)
    -- Pseudocompactness makes `f` bounded, and a bounded `f` extends over `βX` (into a compact interval).
    obtain ⟨⟨B, hB⟩, ⟨A, hA⟩⟩ := isBoundedFunction_iff.1 (hps.2 f hf)
    have hmem : ∀ x, f x ∈ Icc A B := fun x => ⟨hA ⟨x, rfl⟩, hB ⟨x, rfl⟩⟩
    have : CompactSpace (Icc A B) := isCompact_iff_compactSpace.mp isCompact_Icc
    have hF : Continuous fun x => (⟨f x, hmem x⟩ : Icc A B) := hf.subtype_mk (fun x => hmem x)
    have hG := continuous_stoneCechExtend hF
    exact hnext ⟨fun y => ((stoneCechExtend hF y : Icc A B) : ℝ), continuous_subtypeVal.comp hG, by
      funext x
      exact congrArg Subtype.val (congrFun (stoneCechExtend_extends hF) x)⟩

end Engelking

end I3_11_1

section I3_11_9

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.9. Let `A` be a subspace of `X`. If every continuous `g : A → ℝ` with `g ≥ 1` on `A`
is continuously extendable over `X`, then every continuous `f : A → ℝ` is continuously extendable over `X`. -/
theorem isContinuouslyExtendable_of_forall_ge_one {X : Type u} [TopologicalSpace X] (A : Set X)
    (h : ∀ g : A → ℝ, Continuous g → (∀ x : A, 1 ≤ g x) → IsContinuouslyExtendable A g) :
    ∀ f : A → ℝ, Continuous f → IsContinuouslyExtendable A f := by
  intro f hf
  -- Shift `f` into the two positive functions `g₁ = 1 + f⁺` and `g₂ = 1 - f⁻`, each at least 1.
  have hg₁ : Continuous (fun x : A => 1 + max (f x) 0) :=
    continuous_const.add (hf.max continuous_const)
  have hg₂ : Continuous (fun x : A => 1 - min (f x) 0) :=
    continuous_const.sub (hf.min continuous_const)
  have hge₁ : ∀ x : A, 1 ≤ 1 + max (f x) 0 := fun x => by
    have := le_max_right (f x) 0
    linarith
  have hge₂ : ∀ x : A, 1 ≤ 1 - min (f x) 0 := fun x => by
    have := min_le_right (f x) 0
    linarith
  obtain ⟨G₁, hG₁, hG₁e⟩ := h _ hg₁ hge₁
  obtain ⟨G₂, hG₂, hG₂e⟩ := h _ hg₂ hge₂
  refine ⟨fun x => G₁ x - G₂ x, hG₁.sub hG₂, ?_⟩
  funext x
  have e₁ := congrFun hG₁e x
  have e₂ := congrFun hG₂e x
  simp only [Set.domRestrict_apply] at e₁ e₂ ⊢
  have hsum := min_add_max (f x) 0
  rw [e₁, e₂]
  linarith

end Engelking

end I3_11_9

section I3_11_15

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.15 (first claim). Let `A` be a subspace of `X`, and suppose every continuous real-valued
function on `A` extends continuously over `X`. Then every continuous map from `A` into a power `R^m` of the
real line also extends continuously over `X`. -/
theorem continuous_extension_realPower_of_real_extension {X : Type u} [TopologicalSpace X] (A : Set X)
    (hA : ∀ g : A → ℝ, Continuous g → ∃ G : X → ℝ, Continuous G ∧ ∀ a : A, G a = g a) :
    ∀ (m : Cardinal.{u}) (f : A → RealPower m), Continuous f →
      ∃ F : X → RealPower m, Continuous F ∧ ∀ a : A, F a = f a := by
  intro m f hf
  -- Extend each coordinate of `f` separately, then glue the extensions into one map.
  choose G hGc hGa using fun s : m.out => hA (fun a : A => f a s) ((continuous_apply s).comp hf)
  exact ⟨fun x s => G s x, continuous_pi fun s => hGc s, fun a => funext fun s => hGa s a⟩

/-- Engelking 3.11.15 (second claim). Under the same hypothesis on real-valued functions, and assuming that
`A` is dense in `X`, every continuous map from `A` into a closed subspace `B` of a power `R^m` of the real
line extends continuously over `X` with values in `B`. -/
theorem continuous_extension_closedSubspace_realPower_of_dense {X : Type u} [TopologicalSpace X] (A : Set X)
    (hA : ∀ g : A → ℝ, Continuous g → ∃ G : X → ℝ, Continuous G ∧ ∀ a : A, G a = g a)
    (hdense : Dense A) :
    ∀ (m : Cardinal.{u}) (B : Set (RealPower m)), IsClosed B → ∀ f : A → B, Continuous f →
      ∃ F : X → B, Continuous F ∧ ∀ a : A, F a = f a := by
  intro m B hB f hf
  -- Extend `f` into the whole power first; the extension takes values in `B` on the dense set `A`,
  -- and `B` is closed, so the extension takes values in `B` everywhere.
  have hf' : Continuous (fun a => ((f a : B) : RealPower m)) := continuous_subtypeVal.comp hf
  obtain ⟨F, hF, hFa⟩ :=
    continuous_extension_realPower_of_real_extension A hA m (fun a => ((f a : B) : RealPower m)) hf'
  have hsub : A ⊆ F ⁻¹' B := by
    intro a ha
    have h1 : F a = ((f ⟨a, ha⟩ : B) : RealPower m) := hFa ⟨a, ha⟩
    show F a ∈ B
    rw [h1]
    exact (f ⟨a, ha⟩).2
  have hcl : closure A ⊆ F ⁻¹' B := closure_minimal hsub (hB.preimage hF)
  have hall : ∀ x, F x ∈ B := fun x => by
    have hx : x ∈ closure A := by
      rw [hdense.closure_eq]
      exact mem_univ x
    exact hcl hx
  exact ⟨fun x => ⟨F x, hall x⟩, Continuous.subtype_mk hF hall, fun a => Subtype.ext (hFa a)⟩

end Engelking

end I3_11_15

section I3_11_D_aleph0_in_N

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.aleph0-in-N. The cardinal `ℵ₀` is non-measurable, i.e. it belongs to the class `𝒩`
of non-measurable cardinal numbers. The book states this as obvious and gives no proof. -/
theorem aleph0_mem_nonMeasurableCardinals :
    (Cardinal.aleph0.{u}) ∈ nonMeasurableCardinals.{u} := by
  intro X hX μ hμ hsing A
  -- A countable set `X` is enumerated by a bijection `e : ℕ ≃ X`.
  have hc : Countable X := Cardinal.mk_le_aleph0_iff.mp hX.le
  have hi : Infinite X := Cardinal.infinite_iff.mpr hX.ge
  obtain ⟨e⟩ : Nonempty (ℕ ≃ X) := nonempty_equiv_of_countable
  -- The empty set has measure `0`: otherwise the countable additivity would force `1 = ∞`.
  have h0 : μ ∅ = 0 := by
    have hadd := hμ.2 (fun _ => ∅) (fun _ => mem_univ _) (fun i j _ => by simp)
    simp only [iUnion_const] at hadd
    rcases hμ.1 ∅ (mem_univ _) with h | h
    · exact h
    · rw [h, ENNReal.tsum_const_eq_top_of_ne_zero one_ne_zero] at hadd
      exact absurd hadd ENNReal.one_ne_top
  -- The pieces `{x | x = e i ∧ x ∈ A}` are pairwise disjoint, and together they cover `A`.
  let B : ℕ → Set X := fun i => {x | x = e i ∧ x ∈ A}
  have hdisj : ∀ i j, i ≠ j → B i ∩ B j = ∅ := by
    intro i j hij
    ext x
    constructor
    · rintro ⟨⟨h1, -⟩, ⟨h2, -⟩⟩
      exact absurd (e.injective (h1.symm.trans h2)) hij
    · intro h
      exact h.elim
  have hcover : A = ⋃ i, B i := by
    ext x
    simp only [B, mem_iUnion]
    constructor
    · intro hx
      exact ⟨e.symm x, by simp, hx⟩
    · rintro ⟨i, -, hx⟩
      exact hx
  -- Each piece has measure `0`: it is either a singleton or empty.
  have hpiece : ∀ i, μ (B i) = 0 := by
    intro i
    by_cases h : e i ∈ A
    · have : B i = {e i} := by
        ext x
        simp only [B, mem_singleton_iff]
        exact ⟨fun hx => hx.1, fun hx => ⟨hx, hx ▸ h⟩⟩
      rw [this]
      exact hsing _
    · have : B i = ∅ := by
        ext x
        constructor
        · rintro ⟨rfl, hx⟩
          exact h hx
        · intro hx
          exact hx.elim
      rw [this]
      exact h0
  rw [hcover, hμ.2 B (fun _ => mem_univ _) hdisj]
  simp [hpiece]

end Engelking

end I3_11_D_aleph0_in_N

section I3_11_D_closure_properties_N

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.11.D.closure-properties-N (cited, not proved here). If `𝔪` is non-measurable, then every
cardinal number below `𝔪` is non-measurable, i.e. lies in `𝒩` (`nonMeasurableCardinals`). This rests on the
book's "one can prove" with no reference given, so it is stated as a `Cited` proposition. -/
def Cited.cardinal_lt_mem_nonMeasurable : Prop :=
  ∀ m : Cardinal.{u}, m ∈ nonMeasurableCardinals →
    ∀ n : Cardinal.{u}, n < m → n ∈ nonMeasurableCardinals

/-- Engelking 3.11.D.closure-properties-N (cited, not proved here). If `𝔪` is non-measurable, then for every
family `{𝔪_s}_{s ∈ S}` of non-measurable cardinals with `|S| ≤ 𝔪`, the sum of the family lies in `𝒩`. The sum is
expressed as the cardinality of the union of a family of pairwise disjoint sets `A s` with `|A s| = 𝔪_s`. This is
the book's "one can prove" claim, stated as a `Cited` proposition. -/
def Cited.sum_mem_nonMeasurable : Prop :=
  ∀ m : Cardinal.{u}, m ∈ nonMeasurableCardinals →
    ∀ (S : Type u) (ms : S → Cardinal.{u}), Cardinal.mk S ≤ m →
      (∀ s : S, ms s ∈ nonMeasurableCardinals) →
      ∀ (β : Type u) (A : S → Set β), (∀ s : S, Cardinal.mk (A s) = ms s) →
        (∀ s s' : S, s ≠ s' → A s ∩ A s' = ∅) →
        Cardinal.mk (⋃ s : S, A s) ∈ nonMeasurableCardinals

/-- Engelking 3.11.D.closure-properties-N (cited, not proved here). If `𝔪` is non-measurable, then the cardinal
`2^𝔪` is non-measurable, i.e. lies in `𝒩`. This is the book's "one can prove" claim, stated as a `Cited`
proposition. -/
def Cited.two_pow_mem_nonMeasurable : Prop :=
  ∀ m : Cardinal.{u}, m ∈ nonMeasurableCardinals → (2 : Cardinal.{u}) ^ m ∈ nonMeasurableCardinals

end Engelking

end I3_11_D_closure_properties_N

section I3_11_D_compact_realcompact

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.compact-realcompact. Every compact space is realcompact. The book leaves this
to the definition of realcompactness, which is not discussed further. -/
theorem isRealcompactSpace_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsCompactSpace X) :
    IsRealcompactSpace X := by
  obtain ⟨h2, h3⟩ := h
  have : T2Space X := h2
  have : CompactSpace X := h3
  -- A compact Hausdorff space is Tychonoff (it is normal, hence T4, hence T3.5).
  have hTych : IsTychonoff X := by
    rw [isTychonoff_iff_t35Space]
    infer_instance
  refine ⟨hTych, ?_⟩
  rintro ⟨Y, τ, r, hY, ⟨hemb, hne, hdense⟩, _⟩
  -- Y is Hausdorff, being Tychonoff.
  have : T2Space Y := by
    have h35 := (@isTychonoff_iff_t35Space Y τ).mp hY
    infer_instance
  -- The image of the compact space X is compact, hence closed in the Hausdorff space Y.
  have hcpt : IsCompact (range r) := isCompact_range hemb.continuous
  have hclosed : IsClosed (range r) := hcpt.isClosed
  exact hne (hclosed.closure_eq).symm

end Engelking

end I3_11_D_compact_realcompact

section I3_11_D_consistency_non_measurable

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.consistency-non-measurable (cited, from the Remark to Exercise 3.1.H(a)). The assumption
that every cardinal number is non-measurable is consistent with set theory. Lean cannot express consistency
(provability in ZFC is not formalized in Mathlib), so the Prop records the assumption whose consistency is
claimed. The consistency itself is a metamathematical claim and is not checked here. -/
def Cited.consistency_all_cardinals_non_measurable : Prop :=
  ∀ m : Cardinal.{u}, IsNonMeasurableCardinal m

/-- Engelking 3.11.D.consistency-non-measurable (cited, from the Remark to Exercise 3.1.H(a)). The stronger
assumption that no cardinal number is strongly inaccessible is consistent with set theory. As above, the Prop
records the assumption, and its consistency is not expressible in Mathlib. -/
def Cited.consistency_no_cardinal_strongly_inaccessible : Prop :=
  ∀ α : Ordinal.{u}, ¬ IsStronglyInaccessibleAleph α

end Engelking

end I3_11_D_consistency_non_measurable

section I3_11_D_first_strongly_inaccessible_in_N

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.first-strongly-inaccessible-in-N (cited, not proved in the book). The first strongly
inaccessible cardinal belongs to the class `𝒩` of non-measurable cardinals. Read as: for every ordinal `α` such
that `ℵ_α` is strongly inaccessible and no smaller `ℵ_β` is, the cardinal `ℵ_α` is non-measurable. The
book gives no reference beyond "one can also prove". -/
def Cited.first_strongly_inaccessible_mem_nonMeasurableCardinals : Prop :=
  ∀ α : Ordinal.{u}, IsStronglyInaccessibleAleph α →
    (∀ β : Ordinal.{u}, β < α → ¬ IsStronglyInaccessibleAleph β) →
      Cardinal.aleph α ∈ nonMeasurableCardinals.{u}

end Engelking

end I3_11_D_first_strongly_inaccessible_in_N

section I3_11_D_not_invariant_open_perfect

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.not-invariant-open-perfect. Realcompactness is not an invariant of open
mappings: some realcompact space is mapped by an open mapping onto a Tychonoff space that is not
realcompact. The book relies on Exercise 3.11.E, which comes later, so the claim is a `Cited`
hypothesis. -/
def Cited.exists_realcompact_openMapping_surjection_onto_non_realcompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsRealcompactSpace X ∧ IsTychonoff Y ∧ ¬ IsRealcompactSpace Y ∧
      Function.Surjective f ∧ IsOpenMapping f

/-- Engelking 3.11.D.not-invariant-open-perfect. Realcompactness is not an invariant of perfect
mappings: some realcompact space is mapped by a perfect mapping onto a Tychonoff space that is not
realcompact. The book relies on Exercise 3.11.G, which comes later, so the claim is a `Cited`
hypothesis. -/
def Cited.exists_realcompact_perfectMapping_surjection_onto_non_realcompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsRealcompactSpace X ∧ IsTychonoff Y ∧ ¬ IsRealcompactSpace Y ∧
      Function.Surjective f ∧ IsPerfectMapping f

end Engelking

end I3_11_D_not_invariant_open_perfect

section I3_11_D_union_of_two_closed

open Set Topology
namespace Engelking

universe u

/-- If a realcompact piece `A` sits in `Z` through an embedding `i` that admits continuous extensions of
real functions, and `r : Z → Y` is an RC-extension of `Z`, then the image of `A` under `r ∘ i` is closed.
Otherwise the closure of `r(i(A))` would be an RC-extension of `A`. -/
private theorem isClosed_range_comp_of_realcompact_piece {Z A : Type u} [TopologicalSpace Z]
    [TopologicalSpace A] (i : A → Z) (hi : IsEmbedding i) (hA : IsRealcompactSpace A)
    (hext : ∀ f : A → ℝ, Continuous f → ∃ F : Z → ℝ, Continuous F ∧ ∀ a, F (i a) = f a)
    {Y : Type u} [TopologicalSpace Y] (r : Z → Y) (hY : IsTychonoff Y)
    (hr1 : IsRC1 r) (hr2 : IsRC2 r) : IsClosed (range (r ∘ i)) := by
  obtain ⟨hT1, hCR⟩ := isTychonoff_iff.1 hY
  obtain ⟨hemb, hne, _⟩ := hr1
  obtain ⟨_, hnot⟩ := hA
  by_contra hnc
  apply hnot
  refine ⟨↥(closure (range (r ∘ i))), inferInstance,
    (fun a => ⟨r (i a), subset_closure ⟨a, rfl⟩⟩), ?_, ?_, ?_⟩
  · exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  · have hsub : range (r ∘ i) ⊆ Subtype.val '' range (fun a => (⟨r (i a), subset_closure ⟨a, rfl⟩⟩ :
        ↥(closure (range (r ∘ i))))) := by
      rintro _ ⟨a, rfl⟩
      exact ⟨⟨r (i a), subset_closure ⟨a, rfl⟩⟩, ⟨a, rfl⟩, rfl⟩
    have hdense : Dense (range (fun a => (⟨r (i a), subset_closure ⟨a, rfl⟩⟩ :
        ↥(closure (range (r ∘ i)))))) :=
      Subtype.dense_iff.2 (closure_mono hsub)
    refine ⟨(hemb.comp hi).codRestrict _ _, ?_, hdense.closure_eq⟩
    intro heq
    rw [hdense.closure_eq] at heq
    apply hnc
    have hsub2 : closure (range (r ∘ i)) ⊆ range (r ∘ i) := by
      intro c hc
      have hmem : (⟨c, hc⟩ : ↥(closure (range (r ∘ i)))) ∈
          range (fun a => (⟨r (i a), subset_closure ⟨a, rfl⟩⟩ :
            ↥(closure (range (r ∘ i))))) := by
        rw [heq]
        exact mem_univ _
      obtain ⟨a, ha⟩ := hmem
      exact ⟨a, congrArg Subtype.val ha⟩
    exact closure_subset_iff_isClosed.1 hsub2
  · intro f hf
    obtain ⟨F, hF, hFf⟩ := hext f hf
    obtain ⟨g, hg, hgr⟩ := hr2 F hF
    refine ⟨fun c => g c.val, hg.comp continuous_subtypeVal, ?_⟩
    funext a
    exact (congrFun hgr (i a)).trans (hFf a)

/-- A disjoint sum of two realcompact spaces is realcompact. -/
private theorem isRealcompactSpace_sum {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (hA : IsRealcompactSpace A) (hB : IsRealcompactSpace B) : IsRealcompactSpace (A ⊕ B) := by
  have hA2 : T2Space A := by
    have h35 := (isTychonoff_iff_t35Space).mp (IsRealcompactSpace.isTychonoff hA)
    infer_instance
  have hB2 : T2Space B := by
    have h35 := (isTychonoff_iff_t35Space).mp (IsRealcompactSpace.isTychonoff hB)
    infer_instance
  refine ⟨⟨inferInstance, ?_⟩, ?_⟩
  · intro x F hF hx
    rcases x with a | b
    · obtain ⟨f, hf, hf0, hf1⟩ :=
        (IsRealcompactSpace.isTychonoff hA).2 a (Sum.inl ⁻¹' F) (hF.preimage continuous_inl) hx
      refine ⟨Sum.elim f (fun _ => 1), hf.sumElim continuous_const, hf0, ?_⟩
      intro p hp
      rcases p with y | y
      · exact hf1 y hp
      · rfl
    · obtain ⟨f, hf, hf0, hf1⟩ :=
        (IsRealcompactSpace.isTychonoff hB).2 b (Sum.inr ⁻¹' F) (hF.preimage continuous_inr) hx
      refine ⟨Sum.elim (fun _ => 1) f, continuous_const.sumElim hf, hf0, ?_⟩
      intro p hp
      rcases p with y | y
      · rfl
      · exact hf1 y hp
  · rintro ⟨Y, τ, r, hY, hr1, hr2⟩
    let _ : TopologicalSpace Y := τ
    have hextA : ∀ f : A → ℝ, Continuous f → ∃ F : A ⊕ B → ℝ, Continuous F ∧ ∀ a, F (Sum.inl a) = f a :=
      fun f hf => ⟨Sum.elim f (fun _ => 0), hf.sumElim continuous_const, fun a => rfl⟩
    have hextB : ∀ f : B → ℝ, Continuous f → ∃ F : A ⊕ B → ℝ, Continuous F ∧ ∀ b, F (Sum.inr b) = f b :=
      fun f hf => ⟨Sum.elim (fun _ => 0) f, continuous_const.sumElim hf, fun b => rfl⟩
    have hL := isClosed_range_comp_of_realcompact_piece Sum.inl Topology.IsEmbedding.inl hA hextA
      r hY hr1 hr2
    have hR := isClosed_range_comp_of_realcompact_piece Sum.inr Topology.IsEmbedding.inr hB hextB
      r hY hr1 hr2
    have hU : range r = range (r ∘ Sum.inl) ∪ range (r ∘ Sum.inr) := by
      ext y
      constructor
      · rintro ⟨p, rfl⟩
        rcases p with a | b
        · exact Or.inl ⟨a, rfl⟩
        · exact Or.inr ⟨b, rfl⟩
      · rintro (⟨a, rfl⟩ | ⟨b, rfl⟩)
        · exact ⟨Sum.inl a, rfl⟩
        · exact ⟨Sum.inr b, rfl⟩
    have hcl : IsClosed (range r) := by
      rw [hU]
      exact hL.union hR
    obtain ⟨_, hne, _⟩ := hr1
    exact hne hcl.closure_eq.symm

/-- The fold map from the disjoint sum of two closed Hausdorff subspaces covering `X` is perfect. -/
private theorem isPerfectMapping_fold {X : Type u} [TopologicalSpace X] (A B : Set X)
    (hAc : IsClosed A) (hBc : IsClosed B) [T2Space ↥A] [T2Space ↥B] :
    IsPerfectMapping (Sum.elim (fun a : ↥A => (a : X)) (fun b : ↥B => (b : X))) := by
  unfold IsPerfectMapping
  refine ⟨inferInstance, ?_, ?_⟩
  · unfold IsClosedMapping
    refine ⟨Continuous.sumElim continuous_subtypeVal continuous_subtypeVal, ?_⟩
    intro S hS
    have hEq : Sum.elim (fun a : ↥A => (a : X)) (fun b : ↥B => (b : X)) '' S
        = Subtype.val '' (Sum.inl ⁻¹' S) ∪ Subtype.val '' (Sum.inr ⁻¹' S) := by
      ext x
      constructor
      · rintro ⟨p, hp, rfl⟩
        rcases p with a | b
        · exact Or.inl ⟨a, hp, rfl⟩
        · exact Or.inr ⟨b, hp, rfl⟩
      · rintro (⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩)
        · exact ⟨Sum.inl a, ha, rfl⟩
        · exact ⟨Sum.inr b, hb, rfl⟩
    rw [hEq]
    exact (hAc.isClosedEmbedding_subtypeVal.isClosedMap _ (hS.preimage continuous_inl)).union
      (hBc.isClosedEmbedding_subtypeVal.isClosedMap _ (hS.preimage continuous_inr))
  · intro x
    have he : (Sum.elim (fun a : ↥A => (a : X)) (fun b : ↥B => (b : X))) ⁻¹' {x}
        = Sum.inl '' (Subtype.val ⁻¹' {x} : Set ↥A) ∪ Sum.inr '' (Subtype.val ⁻¹' {x} : Set ↥B) := by
      ext p
      rcases p with a | b <;> simp
    have hs1 : (Subtype.val ⁻¹' {x} : Set ↥A).Subsingleton := by
      intro a ha b hb
      have ha' : (a : X) = x := ha
      have hb' : (b : X) = x := hb
      exact Subtype.ext (ha'.trans hb'.symm)
    have hs2 : (Subtype.val ⁻¹' {x} : Set ↥B).Subsingleton := by
      intro a ha b hb
      have ha' : (a : X) = x := ha
      have hb' : (b : X) = x := hb
      exact Subtype.ext (ha'.trans hb'.symm)
    rw [he]
    exact (hs1.isCompact.image continuous_inl).union (hs2.isCompact.image continuous_inr)

/-- Engelking 3.11.D.union-of-two-closed (the last result of 3.11.D, on perfect mappings). The book says
that the existence fact above yields the non-invariance of realcompactness under perfect mappings. This
states that implication in full: from the existence fact, some realcompact space is mapped by a perfect
mapping onto a Tychonoff space that is not realcompact. The intended witness is the disjoint sum of the two
closed realcompact pieces with the fold map onto the whole space. -/
theorem perfect_non_invariance_of_union_two_closed
    (hex : ∃ (X : Type u) (_ : TopologicalSpace X) (A B : Set X),
      IsTychonoff X ∧ ¬ IsRealcompactSpace X ∧
        IsClosed A ∧ IsClosed B ∧ A ∪ B = univ ∧
        IsRealcompactSpace ↥A ∧ IsRealcompactSpace ↥B) :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
      (f : X → Y),
      IsRealcompactSpace X ∧ IsTychonoff Y ∧ ¬ IsRealcompactSpace Y ∧
        Function.Surjective f ∧ IsPerfectMapping f := by
  obtain ⟨X, hT, A, B, hX, hnrc, hAc, hBc, hcov, hA, hB⟩ := hex
  have hA2 : T2Space ↥A := by
    have h35 := (isTychonoff_iff_t35Space).mp (IsRealcompactSpace.isTychonoff hA)
    infer_instance
  have hB2 : T2Space ↥B := by
    have h35 := (isTychonoff_iff_t35Space).mp (IsRealcompactSpace.isTychonoff hB)
    infer_instance
  refine ⟨↥A ⊕ ↥B, inferInstance, X, hT,
    Sum.elim (fun a : ↥A => (a : X)) (fun b : ↥B => (b : X)),
    isRealcompactSpace_sum hA hB, hX, hnrc, ?_, isPerfectMapping_fold A B hAc hBc⟩
  intro x
  have hx : x ∈ A ∪ B := by
    rw [hcov]
    exact mem_univ x
  rcases hx with h | h
  · exact ⟨Sum.inl ⟨x, h⟩, rfl⟩
  · exact ⟨Sum.inr ⟨x, h⟩, rfl⟩

/-- Engelking 3.11.D.union-of-two-closed (cited, not proved here; the book refers to Theorem 3.7.22 for its use).
There is a Tychonoff space which is not realcompact but is the union of two closed realcompact subspaces.
(Corrected, D4: the item is cited without proof, so it is a `Cited` proposition, the hypothesis of
`perfect_non_invariance_of_union_two_closed`.) -/
def Cited.exists_tychonoff_not_realcompact_union_two_closed_realcompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (A B : Set X),
    IsTychonoff X ∧ ¬ IsRealcompactSpace X ∧
      IsClosed A ∧ IsClosed B ∧ A ∪ B = univ ∧
      IsRealcompactSpace ↥A ∧ IsRealcompactSpace ↥B

end Engelking

end I3_11_D_union_of_two_closed
