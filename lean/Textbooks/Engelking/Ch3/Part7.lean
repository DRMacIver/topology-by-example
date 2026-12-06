/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch3
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch2.Part1
import Engelking.Ch2.Part2
import Engelking.Ch2.Part3
import Engelking.Ch3.Part1
import Engelking.Ch3.Part2
import Engelking.Ch3.Part3
import Engelking.Ch3.Part4
import Engelking.Ch3.Part5
import Engelking.Ch3.Part6

/-!
# `Engelking.Ch3.Part7` (part 7 of 7)

This module consolidates 43 items of the library, each in its own section, in dependency order:

* `Engelking.Ch3.S3_5.I3_5_D_glb`
* `Engelking.Ch3.S3_6.I3_6_11`
* `Engelking.Ch3.S3_6.I3_6_12`
* `Engelking.Ch3.S3_6.I3_6_14`
* `Engelking.Ch3.S3_6.I3_6_D_embedding_in_cube`
* `Engelking.Ch3.S3_7.I3_7_9`
* `Engelking.Ch3.S3_7.I3_7_10`
* `Engelking.Ch3.S3_7.I3_7_11`
* `Engelking.Ch3.S3_7.I3_7_12`
* `Engelking.Ch3.S3_7.I3_7_13`
* `Engelking.Ch3.S3_7.I3_7_14`
* `Engelking.Ch3.S3_7.I3_7_15`
* `Engelking.Ch3.S3_7.I3_7_20`
* `Engelking.Ch3.S3_7.I3_7_26`
* `Engelking.Ch3.S3_7.I3_7_27`
* `Engelking.Ch3.S3_7.I3_7_28`
* `Engelking.Ch3.S3_7.I3_7_D_almost_perfect_validity`
* `Engelking.Ch3.S3_7.I3_7_D_compactness_kspace_invariant`
* `Engelking.Ch3.S3_7.I3_7_D_perfect_classes`
* `Engelking.Ch3.S3_7.I3_7_D_tychonoff_essential`
* `Engelking.Ch3.S3_8.I3_8_9`
* `Engelking.Ch3.S3_8.I3_8_10`
* `Engelking.Ch3.S3_8.I3_8_15`
* `Engelking.Ch3.S3_8.I3_8_D_lindelof_not_k_space`
* `Engelking.Ch3.S3_9.I3_9_8`
* `Engelking.Ch3.S3_9.I3_9_9`
* `Engelking.Ch3.S3_10.I3_10_10`
* `Engelking.Ch3.S3_10.I3_10_19`
* `Engelking.Ch3.S3_10.I3_10_35`
* `Engelking.Ch3.S3_10.I3_10_38`
* `Engelking.Ch3.S3_11.I3_11_5`
* `Engelking.Ch3.S3_11.I3_11_7`
* `Engelking.Ch3.S3_11.I3_11_8`
* `Engelking.Ch3.S3_11.I3_11_10`
* `Engelking.Ch3.S3_11.I3_11_11`
* `Engelking.Ch3.S3_11.I3_11_12`
* `Engelking.Ch3.S3_11.I3_11_13`
* `Engelking.Ch3.S3_11.I3_11_14`
* `Engelking.Ch3.S3_11.I3_11_2`
* `Engelking.Ch3.S3_11.I3_11_6`
* `Engelking.Ch3.S3_11.I3_11_D_hereditary_functionally_open`
* `Engelking.Ch3.S3_11.I3_11_D_non_k_spaces`
* `Engelking.Ch3.S3_11.I3_11_D_not_invariant_continuous`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I3_5_D_glb

open Set Topology
namespace Engelking

universe u

/-- The complement of two points in a Hausdorff space is open. -/
private theorem isOpen_compl_pair_glb {Z : Type u} [TopologicalSpace Z] [T2Space Z] (a b : Z) :
    IsOpen ({a, b} : Set Z)ᶜ :=
  ((Set.finite_singleton b).insert a).isClosed.isOpen_compl

/-- A dense subset `T` of `S` makes `S` noncompact unless `S` is the whole space. -/
private theorem noncompactSpace_of_dense_subset_glb {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    {S T : Set Z} (hTS : T ⊆ S) (hT : Dense T) (hSne : S ≠ univ) : NoncompactSpace S := by
  refine ⟨fun hc => hSne ?_⟩
  have hcS : IsCompact S := by
    have h := hc.image continuous_subtypeVal
    simpa using h
  have hcl : IsClosed S := hcS.isClosed
  have hd : Dense S := hT.mono hTS
  have h := hd.closure_eq
  rwa [hcl.closure_eq] at h

/-- If `S` is open and contains the image of a dense family `g`, the corestriction of `g` to `S` has dense range. -/
private theorem denseRange_restrict_of_dense_glb {Z X : Type u} [TopologicalSpace Z] {S : Set Z}
    (hS : IsOpen S) (g : X → Z) (hg : Dense (Set.range g)) (hgS : ∀ x, g x ∈ S) :
    DenseRange (fun x : X => (⟨g x, hgS x⟩ : S)) := by
  intro p
  rw [closure_subtype]
  have h1 : (p : Z) ∈ closure (S ∩ Set.range g) := hg.open_subset_closure_inter hS p.2
  have h2 : S ∩ Set.range g ⊆ Subtype.val '' Set.range (fun x : X => (⟨g x, hgS x⟩ : S)) := by
    rintro y ⟨_, x, rfl⟩
    exact ⟨⟨g x, hgS x⟩, ⟨x, rfl⟩, rfl⟩
  exact closure_mono h2 h1

/-- Given a compactification `K` and an open set `S` of `K.Y` containing `c(X)` densely, the one-point
compactification of `S` is a compactification of `X`. -/
private def pairCompactification_glb {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (S : Set K.Y) [LocallyCompactSpace S] [NoncompactSpace S] (hS : ∀ x, K.c x ∈ S)
    (hemb : IsEmbedding (fun x : X => (⟨K.c x, hS x⟩ : S)))
    (hdense : DenseRange (fun x : X => (⟨K.c x, hS x⟩ : S))) : Compactification X where
  Y := OnePoint S
  c := fun x => ((⟨K.c x, hS x⟩ : S) : OnePoint S)
  isEmbedding := OnePoint.isOpenEmbedding_coe.isEmbedding.comp hemb
  dense := OnePoint.denseRange_coe.comp hdense OnePoint.continuous_coe

/-- A minimal compactification cannot have two remainder points (the core of the bottom-implies-local-compactness
direction). -/
private theorem exists_two_points_contra_glb {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (hK : InTychonoffCube K) (hbot : IsBot (classOf K hK)) (x1 x2 : K.Y)
    (h1 : x1 ∈ K.remainder) (h2 : x2 ∈ K.remainder) (hne : x1 ≠ x2) : False := by
  have h1' : x1 ∉ Set.range K.c := h1
  have h2' : x2 ∉ Set.range K.c := h2
  obtain ⟨S, hSdef⟩ : ∃ S : Set K.Y, S = ({x1, x2} : Set K.Y)ᶜ := ⟨_, rfl⟩
  have hSopen : IsOpen S := hSdef ▸ isOpen_compl_pair_glb x1 x2
  have hS : ∀ x : X, K.c x ∈ S := by
    intro x
    rw [hSdef, Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff]
    rintro (hx | hx)
    · exact h1' ⟨x, hx⟩
    · exact h2' ⟨x, hx⟩
  have hSne : S ≠ univ := by
    intro h
    have hx1 : x1 ∈ S := by rw [h]; exact Set.mem_univ _
    rw [hSdef] at hx1
    exact hx1 (Set.mem_insert _ _)
  have : LocallyCompactSpace S := hSopen.locallyCompactSpace
  have : NoncompactSpace S :=
    noncompactSpace_of_dense_subset_glb (Set.range_subset_iff.2 hS) K.dense hSne
  have hemb : IsEmbedding (fun x : X => (⟨K.c x, hS x⟩ : S)) :=
    (IsEmbedding.subtypeVal.of_comp_iff (f := fun x : X => (⟨K.c x, hS x⟩ : S))).1 K.isEmbedding
  have hdense := denseRange_restrict_of_dense_glb hSopen K.c K.dense hS
  let A : Compactification X := pairCompactification_glb K S hS hemb hdense
  obtain ⟨K', hAK', hK'⟩ := exists_equiv_inTychonoffCube X A
  have hKK' : CompactificationLE K K' := (classOf_le_classOf_iff hK hK').1 (hbot (classOf K' hK'))
  have hKA : CompactificationLE K A := (compactificationLE_congr_right hAK').2 hKK'
  obtain ⟨f, hfc, hfK⟩ := hKA
  -- `f` is the identity on the open set `S`
  have hid : (fun q : S => f (q : OnePoint S)) = fun q : S => q.1 :=
    Continuous.ext_on hdense (hfc.comp OnePoint.continuous_coe) continuous_subtypeVal
      (by rintro _ ⟨x, rfl⟩; exact hfK x)
  have hf_id : ∀ q : S, f (q : OnePoint S) = q.1 := fun q => congrFun hid q
  -- `f` is onto, since its image is closed and contains the dense set `c(X)`
  have hcl : IsClosed (f '' univ) := (isCompact_univ.image hfc).isClosed
  have hsurj : ∀ y : K.Y, y ∈ f '' univ := by
    intro y
    have hy : y ∈ closure (Set.range K.c) := by
      rw [K.dense.closure_range]
      exact Set.mem_univ y
    have hsub : Set.range K.c ⊆ f '' univ := by
      rintro _ ⟨x, rfl⟩
      exact ⟨A.c x, Set.mem_univ _, hfK x⟩
    exact closure_minimal hsub hcl hy
  -- a preimage of a point of `{x₁, x₂}` must be the point at infinity
  have hpt : ∀ y ∈ ({x1, x2} : Set K.Y), ∀ a, f a = y → a = OnePoint.infty := by
    intro y hy a ha
    by_contra hne'
    obtain ⟨q, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hne'
    rw [hf_id q] at ha
    have hqS : (q : K.Y) ∈ ({x1, x2} : Set K.Y)ᶜ := by
      rw [← hSdef]
      exact q.2
    exact hqS (by rw [ha]; exact hy)
  obtain ⟨a, -, ha⟩ := hsurj x1
  obtain ⟨b, -, hb⟩ := hsurj x2
  have ha' := hpt x1 (Set.mem_insert _ _) a ha
  have hb' := hpt x2 (Set.mem_insert_of_mem _ (Set.mem_singleton _)) b hb
  rw [ha'] at ha
  rw [hb'] at hb
  exact hne (ha.symm.trans hb)

/-- If a compactification `K` in the cube is the smallest element of `C(X)` and `X` is not compact,
then `X` is locally compact. -/
private theorem isLocallyCompactSpace_of_isBot_rep {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    [NoncompactSpace X] (K : Compactification X) (hK : InTychonoffCube K)
    (hbot : IsBot (classOf K hK)) : IsLocallyCompactSpace X := by
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  have hsub : K.remainder.Subsingleton := by
    intro x1 hx1 x2 hx2
    by_contra hne
    exact exists_two_points_contra_glb K hK hbot x1 x2 hx1 hx2 hne
  have hcl : IsClosed K.remainder := hsub.finite.isClosed
  have hopen : IsOpen (Set.range K.c) := by
    simpa [Compactification.remainder] using hcl.isOpen_compl
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2
    (Topology.IsOpenEmbedding.locallyCompactSpace ⟨K.isEmbedding, hopen⟩)

/-- Any compactification `A` that is `≤` every compactification gives a smallest class of `C(X)`. -/
private theorem exists_isBot_of_le_all {X : Type u} [TopologicalSpace X] (A : Compactification X)
    (h : ∀ K : Compactification X, CompactificationLE A K) : ∃ b : CompactificationClass X, IsBot b := by
  obtain ⟨K', hAK', hK'⟩ := exists_equiv_inTychonoffCube X A
  refine ⟨classOf K' hK', fun c => ?_⟩
  obtain ⟨⟨K, hK⟩, rfl⟩ := Quotient.exists_rep c
  exact (classOf_le_classOf_iff hK' hK).2 ((compactificationLE_congr_left hAK'.symm).2 (h K))

/-- The identity compactification of a compact Tychonoff space. -/
private def identityCompactification_I3_5_D_glb (X : Type u) [TopologicalSpace X] [T2Space X] [CompactSpace X] :
    Compactification X where
  Y := X
  c := id
  isEmbedding := IsEmbedding.id
  dense := denseRange_id

/-- For a compact Hausdorff `X`, the identity compactification lies below every compactification. -/
private theorem identity_le_of_compact {X : Type u} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    (K : Compactification X) : CompactificationLE (identityCompactification_I3_5_D_glb X) K := by
  have hrange : Set.range K.c = univ := by
    have hcl : IsClosed (Set.range K.c) := (isCompact_range K.isEmbedding.continuous).isClosed
    have h := K.dense.closure_range
    rwa [hcl.closure_eq] at h
  let e : X ≃ K.Y := Equiv.ofBijective K.c ⟨K.isEmbedding.injective, fun y => by
    have hy : y ∈ Set.range K.c := by rw [hrange]; exact Set.mem_univ y
    exact hy⟩
  let h : X ≃ₜ K.Y := Continuous.homeoOfEquivCompactToT2 (f := e) K.isEmbedding.continuous
  refine ⟨h.symm, h.symm.continuous, fun x => ?_⟩
  have hx : K.c x = h x := rfl
  show h.symm (K.c x) = x
  rw [hx, h.symm_apply_apply]

/-- For a locally compact Hausdorff noncompact `X`, the Alexandroff compactification lies below every compactification.
The map sends `c(X)` back to `X` and the rest of `K` to the point at infinity. -/
private theorem alexandroff_le_of_compactification_glb (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X)
    [T2Space X] [LocallyCompactSpace X] [NoncompactSpace X] (K : Compactification X) :
    CompactificationLE (alexandroff X) K := by
  have hloc : IsLocallyCompactSpace X :=
    isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
  have hclosed : IsClosed K.remainder := isClosed_remainder_of_isLocallyCompactSpace hX hloc K
  have hopen : IsOpen (Set.range K.c) := isClosed_compl_iff.1 hclosed
  let f : K.Y → OnePoint X :=
    Function.extend K.c (fun x : X => (x : OnePoint X)) (fun _ => OnePoint.infty)
  have hf : ∀ x, f (K.c x) = (x : OnePoint X) := fun x =>
    K.isEmbedding.injective.extend_apply _ _ x
  have hf' : ∀ y, y ∉ Set.range K.c → f y = OnePoint.infty := fun y hy =>
    Function.extend_apply' _ _ y (fun ⟨x, hx⟩ => hy ⟨x, hx⟩)
  have hcont : Continuous f := by
    refine continuous_def.2 fun U hU => ?_
    by_cases hm : OnePoint.infty ∈ U
    · obtain ⟨hcomp, -⟩ := (OnePoint.isOpen_iff_of_mem' hm).1 hU
      have hpre : f ⁻¹' U = (K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)ᶜ))ᶜ := by
        ext y
        by_cases hy : y ∈ Set.range K.c
        · obtain ⟨x, rfl⟩ := hy
          show f (K.c x) ∈ U ↔ K.c x ∉ K.c '' _
          rw [hf x, K.isEmbedding.injective.mem_set_image]
          exact not_not.symm
        · have hnot : y ∉ K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)ᶜ) := fun h => by
            obtain ⟨x, -, rfl⟩ := h
            exact hy ⟨x, rfl⟩
          have hfy : f y ∈ U := by
            rw [hf' y hy]
            exact hm
          exact ⟨fun _ => hnot, fun _ => hfy⟩
      rw [hpre]
      exact (hcomp.image K.isEmbedding.continuous).isClosed.isOpen_compl
    · rw [OnePoint.isOpen_iff_of_notMem hm] at hU
      obtain ⟨W, hW, hWS⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hU
      have hpre : f ⁻¹' U = K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)) := by
        ext y
        by_cases hy : y ∈ Set.range K.c
        · obtain ⟨x, rfl⟩ := hy
          show f (K.c x) ∈ U ↔ K.c x ∈ K.c '' _
          rw [hf x, K.isEmbedding.injective.mem_set_image]
          exact Iff.rfl
        · have hnot : y ∉ K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)) := fun h => by
            obtain ⟨x, -, rfl⟩ := h
            exact hy ⟨x, rfl⟩
          have hfy : f y ∉ U := by
            rw [hf' y hy]
            exact hm
          exact ⟨fun h => absurd h hfy, fun h => absurd h hnot⟩
      rw [hpre, ← hWS, Set.image_preimage_eq_inter_range]
      exact hW.inter hopen
  exact ⟨f, hcont, fun x => hf x⟩

/-- Engelking 3.5.D.glb. In the preorder `C(X)` of compactifications, every subfamily has a greatest lower
bound exactly when there is a smallest element. This is stated for an arbitrary space `X`, since `C(X)` is
defined for any space. -/
theorem glb_exists_iff_exists_isBot {X : Type u} [TopologicalSpace X] :
    (∀ S : Set (CompactificationClass X), ∃ a : CompactificationClass X, IsGLB S a) ↔
      ∃ b : CompactificationClass X, IsBot b := by
  constructor
  · intro h
    obtain ⟨a, ha⟩ := h Set.univ
    exact ⟨a, fun c => ha.1 (Set.mem_univ c)⟩
  · rintro ⟨b, hb⟩ S
    -- the lower bounds of `S` form a nonempty family (it contains `b`), so they have a least upper bound
    obtain ⟨g, hg⟩ := compactificationClass_exists_isLUB_of_nonempty X (lowerBounds S)
      ⟨b, by intro a _; exact hb a⟩
    refine ⟨g, ?_, ?_⟩
    · intro s hs
      exact hg.2 (by intro l hl; exact hl hs)
    · exact hg.1

/-- Engelking 3.5.D.glb. For a Tychonoff space `X`, the preorder `C(X)` has a smallest element exactly when
`X` is locally compact. The Tychonoff hypothesis is the standing assumption of §3.5 (compactifications exist
only for Tychonoff spaces, by 3.5.1), and without it `C(X)` may be empty. -/
theorem exists_isBot_iff_isLocallyCompactSpace {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    (∃ b : CompactificationClass X, IsBot b) ↔ IsLocallyCompactSpace X := by
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨⟨K, hK⟩, rfl⟩ := Quotient.exists_rep b
    by_cases hc : CompactSpace X
    · have := hc
      exact isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
    · have : NoncompactSpace X := not_compactSpace_iff.1 hc
      exact isLocallyCompactSpace_of_isBot_rep hX K hK hb
  · intro hloc
    by_cases hc : CompactSpace X
    · have := hc
      exact exists_isBot_of_le_all (identityCompactification_I3_5_D_glb X) identity_le_of_compact
    · have : NoncompactSpace X := not_compactSpace_iff.1 hc
      have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hloc
      exact exists_isBot_of_le_all (alexandroff X)
        (alexandroff_le_of_compactification_glb X hX)

/-- Engelking 3.5.D.glb. For a Tychonoff space `X`, greatest lower bounds exist in `C(X)` (every subfamily
has one) exactly when `X` is locally compact. This combines the two equivalences of 3.5.D.glb. -/
theorem glb_exists_iff_isLocallyCompactSpace {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    (∀ S : Set (CompactificationClass X), ∃ a : CompactificationClass X, IsGLB S a) ↔
      IsLocallyCompactSpace X := by
  rw [glb_exists_iff_exists_isBot, exists_isBot_iff_isLocallyCompactSpace hX]

end Engelking

end I3_5_D_glb

section I3_6_11

open Set Topology
namespace Engelking

universe u

/-! Helpers. The cube `S → ULift I` is compact Hausdorff; `βD(m)` maps onto a cube of weight `|S|`
and of cardinality `2^|S|`, with `|S| = 2^m`. -/

/-- The point of the cube with coordinate `0` at `s` and coordinate `1` elsewhere. -/
private noncomputable def offPoint {S : Type u} (s : S) : S → ULift.{u} unitInterval := by
  classical
  exact fun t => ULift.up (if t = s then 0 else 1)

/-- The indicator-type point of the cube attached to a set `A` of coordinates. -/
private noncomputable def indicatorPoint {S : Type u} (A : Set S) : S → ULift.{u} unitInterval := by
  classical
  exact fun s => ULift.up (if s ∈ A then 0 else 1)

private theorem indicatorPoint_injective {S : Type u} :
    Function.Injective (indicatorPoint (S := S)) := by
  intro A A' h
  ext s
  have hs := congrArg ULift.down (congrFun h s)
  by_cases hA : s ∈ A <;> by_cases hA' : s ∈ A' <;>
    simp [indicatorPoint, hA, hA'] at hs ⊢

/-- The open set of cube points having some coordinate in `A` strictly below `1`. -/
private def lowSet {S : Type u} (A : Set S) : Set (S → ULift.{u} unitInterval) :=
  ⋃ s ∈ A, {x | (x s).down < 1}

private theorem isOpen_lowSet {S : Type u} (A : Set S) : IsOpen (lowSet A) :=
  isOpen_biUnion fun s _ =>
    isOpen_lt (by fun_prop : Continuous fun x : S → ULift.{u} unitInterval => (x s).down)
      continuous_const

private theorem offPoint_mem_lowSet {S : Type u} {s : S} {A : Set S} (hs : s ∈ A) :
    offPoint s ∈ lowSet A :=
  Set.mem_iUnion₂.2 ⟨s, hs, by simp [offPoint]⟩

/-- The point `offPoint s` lies in `lowSet {t}` only when `s = t`. -/
private theorem eq_of_offPoint_mem_lowSet_singleton {S : Type u} {s t : S}
    (h : offPoint s ∈ lowSet ({t} : Set S)) : s = t := by
  obtain ⟨r, hr, hlt⟩ := Set.mem_iUnion₂.1 h
  rw [Set.mem_singleton_iff] at hr
  subst hr
  by_contra hne
  have hne' : r ≠ s := fun h' => hne h'.symm
  simp [offPoint, hne'] at hlt

/-- The weight of the cube `S → I` is at least the cardinality of `S`: the base elements
`M s` around the points `offPoint s` (chosen inside `lowSet {s}`) are pairwise distinct. -/
private theorem mk_le_weight_cube {S : Type u} :
    Cardinal.mk S ≤ weight (S → ULift.{u} unitInterval) := by
  obtain ⟨B, hB, hBcard⟩ := exists_isBase_mk_eq_weight (X := S → ULift.{u} unitInterval)
  choose M hMB hzM hMsub using fun s : S =>
    (isBase_iff_forall_isNbhd.1 hB).2 (offPoint s) (lowSet {s})
      ⟨isOpen_lowSet _, offPoint_mem_lowSet (Set.mem_singleton s)⟩
  have hinj : Function.Injective (fun s : S => (⟨M s, hMB s⟩ : ↥B)) := by
    intro s t h
    have hMeq : M s = M t := congrArg Subtype.val h
    have h1 : offPoint s ∈ M t := by
      rw [← hMeq]
      exact hzM s
    exact eq_of_offPoint_mem_lowSet_singleton (hMsub t h1)
  calc Cardinal.mk S ≤ Cardinal.mk ↥B := Cardinal.mk_le_of_injective hinj
    _ = weight (S → ULift.{u} unitInterval) := hBcard

/-- The density of the discrete space `D(m)` is at most `m`. -/
private theorem density_discreteSpace_le (m : Cardinal.{u}) :
    density (DiscreteSpace m) ≤ m :=
  density_le_iff.2 ⟨univ, dense_univ, by rw [Cardinal.mk_univ, mk_discreteSpace]⟩

/-- A dense subset of a cube over an index set of size at most `2^m` with cardinality at most `m`. -/
private theorem exists_dense_cube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (S : Type u)
    (hS : Cardinal.mk S ≤ (2 : Cardinal.{u}) ^ m) :
    ∃ A : Set (S → ULift.{u} unitInterval), Dense A ∧ Cardinal.mk A ≤ m := by
  have hI : density (ULift.{u} unitInterval) ≤ Cardinal.aleph0 :=
    (Engelking.separable_iff (X := ULift.{u} unitInterval)).2 inferInstance
  have hI' : density (ULift.{u} unitInterval) ≤ m := hI.trans hm
  have hpi : density (S → ULift.{u} unitInterval) ≤ m :=
    density_pi_le_of_density_le (X := fun _ : S => ULift.{u} unitInterval) m hm (fun _ => hI') hS
  exact density_le_iff.1 hpi

/-- A continuous surjection of `βD(m)` onto a cube over an index set `S` with `|S| = 2^m`. -/
private theorem exists_surjective_betaCompactification (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) (hX : IsTychonoff (DiscreteSpace m)) :
    ∃ S : Type u, Cardinal.mk S = (2 : Cardinal.{u}) ^ m ∧
      ∃ F : (betaCompactification (DiscreteSpace m) hX).Y → (S → ULift.{u} unitInterval),
        Continuous F ∧ Function.Surjective F := by
  classical
  obtain ⟨S, hS⟩ : ∃ S : Type u, Cardinal.mk S = (2 : Cardinal.{u}) ^ m :=
    ⟨((2 : Cardinal.{u}) ^ m).out, Cardinal.mk_out _⟩
  refine ⟨S, hS, ?_⟩
  obtain ⟨A, hAd, hAc⟩ := exists_dense_cube m hm S hS.le
  -- a map from the discrete space onto `A`
  obtain ⟨g, hgrange⟩ : ∃ g : DiscreteSpace m → (S → ULift.{u} unitInterval),
      Set.range g = A := by
    have : Nonempty A := hAd.nonempty.to_subtype
    have hle : Cardinal.mk A ≤ Cardinal.mk (DiscreteSpace m) := by
      rw [mk_discreteSpace]; exact hAc
    obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
    refine ⟨fun d => ((Function.invFun e d : A) : S → ULift.{u} unitInterval), ?_⟩
    ext q
    constructor
    · rintro ⟨d, rfl⟩
      exact (Function.invFun e d).2
    · intro hq
      obtain ⟨d, hd⟩ := Function.invFun_surjective e.injective ⟨q, hq⟩
      exact ⟨d, congrArg Subtype.val hd⟩
  have hg : Continuous g := _root_.continuous_of_discreteTopology
  obtain ⟨F, hF, hFc⟩ := exists_continuous_extension_betaCompactification hX
    (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩) g hg
  refine ⟨F, hF, ?_⟩
  have hclosed : IsClosed (Set.range F) := (isCompact_range hF).isClosed
  have hAsub : A ⊆ Set.range F := by
    intro a ha
    rw [← hgrange] at ha
    obtain ⟨d, rfl⟩ := ha
    exact ⟨(betaCompactification (DiscreteSpace m) hX).c d, hFc d⟩
  have hcl : closure A ⊆ Set.range F := closure_minimal hAsub hclosed
  have huniv : closure A = univ := hAd.closure_eq
  intro q
  have hq : q ∈ closure A := by rw [huniv]; exact mem_univ q
  obtain ⟨x, hx⟩ := hcl hq
  exact ⟨x, hx⟩

/-- Engelking 3.6.11 (cardinality). For an infinite cardinal `m`, the Čech–Stone compactification `βD(m)`
of the discrete space `D(m)` of cardinality `m` has cardinality `2^(2^m)`. -/
theorem mk_betaCompactification_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (hX : IsTychonoff (DiscreteSpace m)) :
    Cardinal.mk (betaCompactification (DiscreteSpace m) hX).Y =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ m) := by
  obtain ⟨S, hS, F, hF, hFsurj⟩ := exists_surjective_betaCompactification m hm hX
  have hup : Cardinal.mk (betaCompactification (DiscreteSpace m) hX).Y ≤
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ m) :=
    (compactification_mk_le_exp_exp_density (DiscreteSpace m) (betaCompactification (DiscreteSpace m) hX)).trans
      (Cardinal.power_le_power_left two_ne_zero
        (Cardinal.power_le_power_left two_ne_zero (density_discreteSpace_le m)))
  have hQ : Cardinal.mk (S → ULift.{u} unitInterval) ≤
      Cardinal.mk (betaCompactification (DiscreteSpace m) hX).Y :=
    Cardinal.mk_le_of_surjective hFsurj
  have hset : Cardinal.mk (Set S) ≤ Cardinal.mk (S → ULift.{u} unitInterval) :=
    Cardinal.mk_le_of_injective indicatorPoint_injective
  rw [Cardinal.mk_set, hS] at hset
  exact le_antisymm hup (hset.trans hQ)

/-- Engelking 3.6.11 (weight). For an infinite cardinal `m`, the Čech–Stone compactification `βD(m)`
of the discrete space `D(m)` of cardinality `m` has weight `2^m`. -/
theorem weight_betaCompactification_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (hX : IsTychonoff (DiscreteSpace m)) :
    weight (betaCompactification (DiscreteSpace m) hX).Y = (2 : Cardinal.{u}) ^ m := by
  obtain ⟨S, hS, F, hF, hFsurj⟩ := exists_surjective_betaCompactification m hm hX
  have hup : weight (betaCompactification (DiscreteSpace m) hX).Y ≤ (2 : Cardinal.{u}) ^ m :=
    (compactification_weight_le_exp_density (DiscreteSpace m)
      (betaCompactification (DiscreteSpace m) hX)).trans
      (Cardinal.power_le_power_left two_ne_zero (density_discreteSpace_le m))
  have hQ : weight (S → ULift.{u} unitInterval) ≤
      weight (betaCompactification (DiscreteSpace m) hX).Y :=
    weight_le_weight_of_isCompactSpace_of_continuous_image
      (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩) ⟨F, hF, hFsurj⟩
  have hlow : Cardinal.mk S ≤ weight (S → ULift.{u} unitInterval) := mk_le_weight_cube
  rw [hS] at hlow
  exact le_antisymm hup (hlow.trans hQ)

end Engelking

end I3_6_11

section I3_6_12

open Set Topology
namespace Engelking

universe u

/-! Strategy. `βN` is the Čech–Stone compactification of a countable discrete space. Item 3.6.11
gives the cardinality `2^(2^ℵ₀)` and the weight `2^ℵ₀` for `βD(ℵ₀)`, and `2^ℵ₀ = 𝔠`. The only
remaining step is to move from `ℕ` to `D(ℵ₀)`: the two spaces are homeomorphic (both are discrete
and countably infinite), and a homeomorphism `X ≃ₜ Y` induces a homeomorphism of the
Stone–Čech compactifications, by extending the units in both directions. -/

/-- The discrete space `D(ℵ₀)` is Tychonoff. -/
private theorem isTychonoff_discreteSpace_aleph0 :
    IsTychonoff (DiscreteSpace (Cardinal.aleph0.{0})) := by
  refine ⟨inferInstance, fun x F _ hx => ?_⟩
  classical
  refine ⟨fun y => if y = x then 0 else 1, _root_.continuous_of_discreteTopology, by simp, fun y hy => ?_⟩
  have hyx : y ≠ x := fun h => hx (h ▸ hy)
  simp [hyx]

/-- A homeomorphism `ℕ ≃ₜ D(ℵ₀)`, since both spaces are discrete of cardinality `ℵ₀`. -/
private noncomputable def natHomeoDiscreteAleph0 : ℕ ≃ₜ DiscreteSpace (Cardinal.aleph0.{0}) :=
  { toEquiv := Classical.choice (Cardinal.eq.1 (by rw [Cardinal.mk_nat, mk_discreteSpace]))
    continuous_toFun := _root_.continuous_of_discreteTopology
    continuous_invFun := _root_.continuous_of_discreteTopology }

/-- A homeomorphism of spaces induces a homeomorphism of their Stone–Čech compactifications. -/
private noncomputable def stoneCechHomeoOfHomeo {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (h : X ≃ₜ Y) : StoneCech X ≃ₜ StoneCech Y :=
  let F : StoneCech X → StoneCech Y :=
    stoneCechExtend (continuous_stoneCechUnit.comp h.continuous)
  let G : StoneCech Y → StoneCech X :=
    stoneCechExtend (continuous_stoneCechUnit.comp h.symm.continuous)
  have hFc : Continuous F := continuous_stoneCechExtend _
  have hGc : Continuous G := continuous_stoneCechExtend _
  have hFu : ∀ x, F (stoneCechUnit x) = stoneCechUnit (h x) :=
    fun x => stoneCechExtend_stoneCechUnit _ x
  have hGu : ∀ y, G (stoneCechUnit y) = stoneCechUnit (h.symm y) :=
    fun y => stoneCechExtend_stoneCechUnit _ y
  have hGF : G ∘ F = id :=
    stoneCech_hom_ext (hGc.comp hFc) continuous_id (by funext x; simp [hFu, hGu])
  have hFG : F ∘ G = id :=
    stoneCech_hom_ext (hFc.comp hGc) continuous_id (by funext y; simp [hFu, hGu])
  { toEquiv := ⟨F, G, fun p => congrFun hGF p, fun p => congrFun hFG p⟩
    continuous_toFun := hFc
    continuous_invFun := hGc }

/-- Engelking 3.6.12. The Čech–Stone compactification `βN` of the discrete space of natural numbers
has cardinality `2 ^ 𝔠`, where `𝔠` is the continuum. -/
theorem betaN_mk_eq_two_pow_continuum (hN : IsTychonoff ℕ) :
    Cardinal.mk (betaCompactification ℕ hN).Y = (2 : Cardinal) ^ Cardinal.continuum := by
  have hD := isTychonoff_discreteSpace_aleph0
  have h1 := mk_betaCompactification_discreteSpace.{0} Cardinal.aleph0.{0} le_rfl hD
  have key : Cardinal.mk (betaCompactification ℕ hN).Y =
      Cardinal.mk (betaCompactification (DiscreteSpace (Cardinal.aleph0.{0})) hD).Y :=
    Cardinal.mk_congr (stoneCechHomeoOfHomeo natHomeoDiscreteAleph0).toEquiv
  rw [key, h1, Cardinal.two_power_aleph0]

/-- Engelking 3.6.12. The Čech–Stone compactification `βN` of the discrete space of natural numbers
has weight `𝔠`, where `𝔠` is the continuum. -/
theorem betaN_weight_eq_continuum (hN : IsTychonoff ℕ) :
    weight (betaCompactification ℕ hN).Y = Cardinal.continuum := by
  have hD := isTychonoff_discreteSpace_aleph0
  have h1 := weight_betaCompactification_discreteSpace.{0} Cardinal.aleph0.{0} le_rfl hD
  have hH := stoneCechHomeoOfHomeo natHomeoDiscreteAleph0
  show weight (StoneCech ℕ) = Cardinal.continuum
  have hle : weight (StoneCech ℕ) ≤
      weight (StoneCech (DiscreteSpace (Cardinal.aleph0.{0}))) :=
    weight_le_weight_of_isCompactSpace_of_continuous_image
      (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      ⟨hH.symm, hH.symm.continuous, hH.symm.surjective⟩
  have hge : weight (StoneCech (DiscreteSpace (Cardinal.aleph0.{0}))) ≤
      weight (StoneCech ℕ) :=
    weight_le_weight_of_isCompactSpace_of_continuous_image
      (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      ⟨hH, hH.continuous, hH.surjective⟩
  have h1' : weight (StoneCech (DiscreteSpace (Cardinal.aleph0.{0}))) = 2 ^ Cardinal.aleph0.{0} := h1
  rw [le_antisymm hle hge, h1', Cardinal.two_power_aleph0]

end Engelking

end I3_6_12

section I3_6_14

open Set Topology
namespace Engelking

/-! ## Helpers for 3.6.14

Strategy. Given an infinite closed `F ⊆ βℕ` we build pairwise disjoint open sets `V n` and points
`a n ∈ F ∩ V n` by a recursion that keeps the remainder `F ∖ (V 0 ∪ … ∪ V (n-1))` infinite. Then
`A = cl {a n}` extends every bounded function on `ℕ` (3.6.14, "by induction" step), so by 3.6.3
`A` is `βℕ`. -/

/-- One step of the recursion: if `F ∖ C` is infinite and `C` is closed, pick a point `a` of `F ∖ C`
and an open `V ∋ a` whose closure misses `C`, such that `F ∖ (C ∪ cl V)` is still infinite. -/
private theorem exists_step_open {Z : Type*} [TopologicalSpace Z] [T2Space Z] [CompactSpace Z]
    {F C : Set Z} (hC : IsClosed C) (hinf : (F \ C).Infinite) :
    ∃ a ∈ F \ C, ∃ V : Set Z, IsOpen V ∧ a ∈ V ∧ closure V ∩ C = ∅ ∧
      (F \ (C ∪ closure V)).Infinite := by
  by_cases hiso : ∃ a ∈ F \ C, ∃ O : Set Z, IsOpen O ∧ O ∩ (F \ C) = {a}
  · -- Case 1: `a` is isolated in `F ∖ C`.
    obtain ⟨a, haK, O, hO, hOK⟩ := hiso
    have haO : a ∈ O := by
      have h : a ∈ O ∩ (F \ C) := by rw [hOK]; exact Set.mem_singleton a
      exact h.1
    obtain ⟨u, hu, hau, hucl⟩ := normal_exists_closure_subset (isClosed_singleton (x := a))
      (hC.isOpen_compl.inter hO) (Set.singleton_subset_iff.2 ⟨haK.2, haO⟩)
    refine ⟨a, haK, u, hu, hau (Set.mem_singleton a), ?_, ?_⟩
    · exact Set.eq_empty_iff_forall_notMem.2 fun x hx => (hucl hx.1).1 hx.2
    · apply (hinf.sdiff (Set.finite_singleton a)).mono
      intro x hx
      refine ⟨hx.1.1, ?_⟩
      rintro (hxC | hxu)
      · exact hx.1.2 hxC
      · have hxO : x ∈ O ∩ (F \ C) := ⟨(hucl hxu).2, hx.1⟩
        rw [hOK] at hxO
        exact hx.2 hxO
  · -- Case 2: `F ∖ C` has no isolated point.
    push Not at hiso
    obtain ⟨a, haK, b, hbK, hab⟩ := hinf.nontrivial
    have hcl : IsClosed (C ∪ {b}) := hC.union isClosed_singleton
    have haC : a ∈ (C ∪ {b})ᶜ := by
      simp only [Set.mem_compl_iff, Set.mem_union, Set.mem_singleton_iff, not_or]
      exact ⟨haK.2, hab⟩
    obtain ⟨u, hu, hau, hucl⟩ := normal_exists_closure_subset
      (isClosed_singleton (x := a)) hcl.isOpen_compl (Set.singleton_subset_iff.2 haC)
    have hbnu : b ∉ closure u := fun h => hucl h (Or.inr (Set.mem_singleton b))
    refine ⟨a, haK, u, hu, hau (Set.mem_singleton a), ?_, ?_⟩
    · exact Set.eq_empty_iff_forall_notMem.2 fun x hx =>
        hucl hx.1 (Or.inl hx.2)
    · by_contra hfin
      rw [Set.not_infinite] at hfin
      set H := (F \ (C ∪ closure u)) \ {b} with hH
      have hHf : H.Finite := hfin.sdiff
      have hHc : IsClosed H := hHf.isClosed
      have hO' : IsOpen (Hᶜ ∩ (closure u)ᶜ) := hHc.isOpen_compl.inter isClosed_closure.isOpen_compl
      have heq : (Hᶜ ∩ (closure u)ᶜ) ∩ (F \ C) = {b} := by
        apply Set.Subset.antisymm
        · rintro y ⟨⟨hyH, hyu⟩, hyK⟩
          by_contra hyb
          exact hyH ⟨⟨hyK.1, fun h => h.elim hyK.2 hyu⟩, hyb⟩
        · rw [Set.singleton_subset_iff]
          exact ⟨⟨fun h => h.2 (Set.mem_singleton b), hbnu⟩, hbK⟩
      exact hiso b hbK _ hO' heq

/-- The recursion producing pairwise disjoint open sets `V n` with `a n ∈ V n ∩ F`
in an infinite subset `F` of a compact Hausdorff space. -/
private theorem exists_disjoint_open_seq {Z : Type*} [TopologicalSpace Z] [T2Space Z]
    [CompactSpace Z] {F : Set Z} (hinf : F.Infinite) :
    ∃ (a : ℕ → Z) (V : ℕ → Set Z), (∀ n, a n ∈ F) ∧ (∀ n, IsOpen (V n)) ∧ (∀ n, a n ∈ V n) ∧
      Pairwise (fun m n => Disjoint (V m) (V n)) := by
  classical
  let States := {C : Set Z // IsClosed C ∧ (F \ C).Infinite}
  have hstep : ∀ c : States, ∃ p : Z × Set Z, p.1 ∈ F \ c.1 ∧ IsOpen p.2 ∧ p.1 ∈ p.2 ∧
      closure p.2 ∩ c.1 = ∅ ∧ (F \ (c.1 ∪ closure p.2)).Infinite := by
    intro c
    obtain ⟨a, ha, V, hV, haV, hcl, hi⟩ := exists_step_open c.2.1 c.2.2
    exact ⟨(a, V), ha, hV, haV, hcl, hi⟩
  choose g hg using hstep
  let next : States → States := fun c =>
    ⟨c.1 ∪ closure (g c).2, c.2.1.union isClosed_closure, (hg c).2.2.2.2⟩
  let h0 : States := ⟨∅, isClosed_empty, by rwa [Set.sdiff_empty]⟩
  let S : ℕ → States := fun n => next^[n] h0
  have hSsucc : ∀ n, (S (n + 1)).1 = (S n).1 ∪ closure (g (S n)).2 := by
    intro n
    show (next^[n + 1] h0).1 = _
    rw [Function.iterate_succ_apply']
  have hmono : ∀ m n, m ≤ n → (S m).1 ⊆ (S n).1 := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact subset_rfl
    | succ k _ ih => rw [hSsucc k]; exact ih.trans Set.subset_union_left
  have hVsub : ∀ m, closure (g (S m)).2 ⊆ (S (m + 1)).1 := by
    intro m
    rw [hSsucc m]
    exact Set.subset_union_right
  have hdisj : ∀ m n, m < n → Disjoint (g (S m)).2 (g (S n)).2 := by
    intro m n hmn
    refine Set.disjoint_left.2 fun x hxm hxn => ?_
    have hx1 : x ∈ (S n).1 := hmono (m + 1) n hmn (hVsub m (subset_closure hxm))
    have hempty : closure (g (S n)).2 ∩ (S n).1 = ∅ := (hg (S n)).2.2.2.1
    exact (Set.eq_empty_iff_forall_notMem.1 hempty) x ⟨subset_closure hxn, hx1⟩
  refine ⟨fun n => (g (S n)).1, fun n => (g (S n)).2, fun n => ((hg (S n)).1).1,
    fun n => (hg (S n)).2.1, fun n => (hg (S n)).2.2.1, ?_⟩
  intro m n hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact hdisj m n h
  · exact (hdisj n m h).symm

/-- The weight is monotone along embeddings: this is used for the weight of subspaces. -/
private theorem weight_le_of_isEmbedding_I3_6_14 {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hBc⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := hf.isInducing.isOpen_iff.1 hV
      obtain ⟨x, hx⟩ := hne
      obtain ⟨A0, hA0, hWA⟩ := hB.2 W hW ⟨f x, hx⟩
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A0, Set.image_mono hA0, ?_⟩
      rw [hWA, Set.preimage_sUnion, Set.sUnion_image]
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hBc

private theorem weight_congr_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) : weight X = weight Y :=
  le_antisymm (weight_le_of_isEmbedding_I3_6_14 h h.isEmbedding)
    (weight_le_of_isEmbedding_I3_6_14 h.symm h.symm.isEmbedding)

/-- Given pairwise disjoint open sets `V n ∋ a n` of `βℕ`, the closure of `{a n}` is homeomorphic to `βℕ`:
each bounded function on `ℕ` extends over it, and then 3.6.3 identifies it with `βℕ`. -/
private theorem exists_homeo_closure_range (hN : IsTychonoff ℕ)
    (a : ℕ → (betaCompactification ℕ hN).Y) (V : ℕ → Set (betaCompactification ℕ hN).Y)
    (hVo : ∀ n, IsOpen (V n)) (haV : ∀ n, a n ∈ V n)
    (hdisj : Pairwise fun m n => Disjoint (V m) (V n)) :
    Nonempty (↥(closure (Set.range a)) ≃ₜ (betaCompactification ℕ hN).Y) := by
  classical
  have : CompactSpace (closure (Set.range a)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let c : ℕ → closure (Set.range a) := fun n => ⟨a n, subset_closure ⟨n, rfl⟩⟩
  have hinj : Function.Injective c := by
    intro m n hmn
    have h1 : a m = a n := congrArg Subtype.val hmn
    by_contra hne
    exact Set.disjoint_left.1 (hdisj hne) (haV m) (by rw [h1]; exact haV n)
  have hemb : Topology.IsEmbedding c := by
    refine ⟨⟨?_⟩, hinj⟩
    ext s
    constructor
    · intro _
      rw [isOpen_induced_iff]
      refine ⟨Subtype.val ⁻¹' (⋃ n ∈ s, V n), ?_, ?_⟩
      · exact (isOpen_biUnion fun n _ => hVo n).preimage continuous_subtypeVal
      · ext m
        constructor
        · intro hm
          obtain ⟨n, hn, hmn⟩ := Set.mem_iUnion₂.1 hm
          by_cases hnm : n = m
          · rw [← hnm]
            exact hn
          · exact absurd (haV m) (Set.disjoint_left.1 (hdisj hnm) hmn)
        · intro hm
          exact Set.mem_iUnion₂.2 ⟨m, hm, haV m⟩
    · intro _
      exact isOpen_discrete s
  have hdense : DenseRange c := by
    intro x
    rw [closure_subtype]
    have hsub : Set.range a ⊆ Subtype.val '' Set.range c := by
      rintro _ ⟨n, rfl⟩
      exact ⟨c n, ⟨n, rfl⟩, rfl⟩
    exact closure_mono hsub x.2
  let K : Compactification ℕ :=
    { Y := ↥(closure (Set.range a))
      c := c
      isEmbedding := hemb
      dense := hdense }
  have hK : ∀ f : ℕ → unitInterval, Continuous f →
      ∃ F : K.Y → unitInterval, Continuous F ∧ ∀ x : ℕ, F (K.c x) = f x := by
    intro f _hf
    let hv : ℕ → unitInterval := fun m =>
      if hm : ∃ n, (betaCompactification ℕ hN).c m ∈ V n then f (Classical.choose hm) else 0
    obtain ⟨G, hG, hGc⟩ := exists_continuous_extension_betaCompactification hN
      (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩) hv _root_.continuous_of_discreteTopology
    have hfn : ∀ n, V n ⊆ {x | G x = f n} := by
      intro n
      have hE : IsClosed {x | G x = f n} := isClosed_eq hG continuous_const
      have hsub : V n ∩ Set.range (betaCompactification ℕ hN).c ⊆ {x | G x = f n} := by
        rintro x ⟨hxV, m, rfl⟩
        have hm : ∃ k, (betaCompactification ℕ hN).c m ∈ V k := ⟨n, hxV⟩
        have hk : Classical.choose hm = n := by
          by_contra hne
          exact Set.disjoint_left.1 (hdisj hne) (Classical.choose_spec hm) hxV
        show G ((betaCompactification ℕ hN).c m) = f n
        rw [hGc m]
        simp [hv, hm, hk]
      have hden : V n ⊆ closure (V n ∩ Set.range (betaCompactification ℕ hN).c) :=
        (show Dense (Set.range (betaCompactification ℕ hN).c) from
          (betaCompactification ℕ hN).dense).open_subset_closure_inter (hVo n)
      exact hden.trans (closure_minimal hsub hE)
    refine ⟨fun y => G y.1, hG.comp continuous_subtypeVal, fun x => ?_⟩
    exact hfn x (haV x)
  obtain ⟨e, -⟩ := compactificationEquiv_beta_of_unitInterval_extension ℕ hN K hK
  exact ⟨e⟩

/-- The cardinality and the weight of `βℕ`, transported from `β` of a discrete space of cardinality `ℵ₀`
(3.6.11) along a homeomorphism `ℕ ≃ₜ D(ℵ₀)` through 3.6.1. -/
private theorem card_weight_betaN (hN : IsTychonoff ℕ) :
    Cardinal.mk (betaCompactification ℕ hN).Y = (2 : Cardinal) ^ ((2 : Cardinal) ^ Cardinal.aleph0) ∧
      weight (betaCompactification ℕ hN).Y = (2 : Cardinal) ^ Cardinal.aleph0 := by
  have hD : IsTychonoff (DiscreteSpace (Cardinal.aleph0.{0})) :=
    isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  obtain ⟨e⟩ : Nonempty (ℕ ≃ DiscreteSpace (Cardinal.aleph0.{0})) := by
    rw [← Cardinal.eq, mk_discreteSpace, Cardinal.mk_nat]
  let eh : ℕ ≃ₜ DiscreteSpace (Cardinal.aleph0.{0}) :=
    { toEquiv := e
      continuous_toFun := _root_.continuous_of_discreteTopology
      continuous_invFun := _root_.continuous_of_discreteTopology }
  let β' := betaCompactification (DiscreteSpace (Cardinal.aleph0.{0})) hD
  let α : Compactification ℕ :=
    { Y := β'.Y
      c := fun n => β'.c (eh n)
      isEmbedding := β'.isEmbedding.comp eh.isEmbedding
      dense := by
        show Dense (Set.range (β'.c ∘ eh))
        rw [Function.Surjective.range_comp eh.surjective]
        exact β'.dense }
  have hext : ∀ (Z : Type) [TopologicalSpace Z], IsCompactSpace Z → ∀ f : ℕ → Z, Continuous f →
      ∃ F : α.Y → Z, Continuous F ∧ ∀ x : ℕ, F (α.c x) = f x := by
    intro Z _ hZ f _hf
    obtain ⟨F, hF, hFc⟩ := exists_continuous_extension_betaCompactification hD hZ (f ∘ eh.symm)
      _root_.continuous_of_discreteTopology
    refine ⟨F, hF, fun x => ?_⟩
    show F (β'.c (eh x)) = f x
    rw [hFc (eh x)]
    simp
  obtain ⟨g, -⟩ := compactificationEquiv_betaCompactification_of_forall_extendable hN α hext
  have hcard' := mk_betaCompactification_discreteSpace (Cardinal.aleph0.{0}) le_rfl hD
  have hwt' := weight_betaCompactification_discreteSpace (Cardinal.aleph0.{0}) le_rfl hD
  exact ⟨(Cardinal.mk_congr g.symm.toEquiv).trans hcard',
    (weight_congr_homeomorph g.symm).trans hwt'⟩

/-- Engelking 3.6.14 (first claim). Every infinite closed subset `F` of the Čech–Stone compactification `βℕ`
contains a subset `A` that is homeomorphic to `βℕ`. The space `βℕ` is `betaCompactification ℕ hN`
(the concrete form of `βX` from 3.6.D.beta), with `hN` the Tychonoff hypothesis on `ℕ`, as in the sibling items. -/
theorem exists_subset_homeomorph_betaCompactification_of_isClosed_infinite
    (hN : IsTychonoff ℕ) {F : Set (betaCompactification ℕ hN).Y}
    (hF : IsClosed F) (hinf : F.Infinite) :
    ∃ A : Set (betaCompactification ℕ hN).Y, A ⊆ F ∧
      Nonempty (↥A ≃ₜ (betaCompactification ℕ hN).Y) := by
  obtain ⟨a, V, haF, hVo, haV, hdisj⟩ := exists_disjoint_open_seq hinf
  exact ⟨closure (Set.range a), closure_minimal (Set.range_subset_iff.2 haF) hF,
    exists_homeo_closure_range hN a V hVo haV hdisj⟩

/-- Engelking 3.6.14 (cardinality). An infinite closed subset `F` of `βℕ` has cardinality `2 ^ 𝔠`. -/
theorem mk_of_isClosed_infinite_betaCompactification
    (hN : IsTychonoff ℕ) {F : Set (betaCompactification ℕ hN).Y}
    (hF : IsClosed F) (hinf : F.Infinite) :
    Cardinal.mk (↥F) = (2 : Cardinal) ^ Cardinal.continuum := by
  obtain ⟨a, V, haF, hVo, haV, hdisj⟩ := exists_disjoint_open_seq hinf
  obtain ⟨e⟩ := exists_homeo_closure_range hN a V hVo haV hdisj
  have hAF : closure (Set.range a) ⊆ F := closure_minimal (Set.range_subset_iff.2 haF) hF
  obtain ⟨hmk, -⟩ := card_weight_betaN hN
  apply le_antisymm
  · calc Cardinal.mk (↥F) ≤ Cardinal.mk (betaCompactification ℕ hN).Y := Cardinal.mk_subtype_le _
      _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ Cardinal.aleph0) := hmk
      _ = (2 : Cardinal) ^ Cardinal.continuum := rfl
  · calc (2 : Cardinal) ^ Cardinal.continuum = (2 : Cardinal) ^ ((2 : Cardinal) ^ Cardinal.aleph0) := rfl
      _ = Cardinal.mk (betaCompactification ℕ hN).Y := hmk.symm
      _ = Cardinal.mk (↥(closure (Set.range a))) := Cardinal.mk_congr e.symm.toEquiv
      _ ≤ Cardinal.mk (↥F) := Cardinal.mk_le_mk_of_subset hAF

/-- Engelking 3.6.14 (weight). An infinite closed subset `F` of `βℕ` has weight `𝔠`. -/
theorem weight_of_isClosed_infinite_betaCompactification
    (hN : IsTychonoff ℕ) {F : Set (betaCompactification ℕ hN).Y}
    (hF : IsClosed F) (hinf : F.Infinite) :
    weight (↥F) = Cardinal.continuum := by
  obtain ⟨a, V, haF, hVo, haV, hdisj⟩ := exists_disjoint_open_seq hinf
  obtain ⟨e⟩ := exists_homeo_closure_range hN a V hVo haV hdisj
  have hAF : closure (Set.range a) ⊆ F := closure_minimal (Set.range_subset_iff.2 haF) hF
  obtain ⟨-, hw⟩ := card_weight_betaN hN
  apply le_antisymm
  · calc weight (↥F) ≤ weight (betaCompactification ℕ hN).Y :=
          weight_le_of_isEmbedding_I3_6_14 Subtype.val Topology.IsEmbedding.subtypeVal
      _ = (2 : Cardinal) ^ Cardinal.aleph0 := hw
      _ = Cardinal.continuum := rfl
  · calc Cardinal.continuum = (2 : Cardinal) ^ Cardinal.aleph0 := rfl
      _ = weight (betaCompactification ℕ hN).Y := hw.symm
      _ = weight (↥(closure (Set.range a))) := (weight_congr_homeomorph e).symm
      _ ≤ weight (↥F) :=
          weight_le_of_isEmbedding_I3_6_14 (Set.inclusion hAF) (Topology.IsEmbedding.inclusion hAF)

end Engelking

end I3_6_14

section I3_6_D_embedding_in_cube

open Set Topology
namespace Engelking

universe u

/-- The finite case: when `m` is finite, `D(m)` is a finite discrete space, its Čech–Stone compactification
is the space itself (the image of `D(m)` is closed and dense), and a finite discrete space of `m` points
embeds into the cube of dimension `2^m`, which has more than `m` coordinates' worth of room. -/
private theorem isEmbeddableIn_cube_of_lt_aleph0 (m : Cardinal.{u}) (hm : m < Cardinal.aleph0)
    (hX : IsTychonoff (DiscreteSpace m)) :
    IsEmbeddableIn (betaCompactification (DiscreteSpace m) hX).Y (TychonoffCube (2 ^ m : Cardinal.{u})) := by
  classical
  have hfin : Finite (DiscreteSpace m) := by
    apply Cardinal.lt_aleph0_iff_finite.1
    rw [mk_discreteSpace]
    exact hm
  set K := betaCompactification (DiscreteSpace m) hX with hK
  -- the canonical map of `D(m)` into `βD(m)` is onto
  have hsurj : Function.Surjective K.c := by
    have hcl : IsClosed (Set.range K.c) := (isCompact_range K.isEmbedding.continuous).isClosed
    have hr : Set.range K.c = Set.univ := by
      rw [← hcl.closure_eq]
      exact K.dense.closure_range
    exact Set.range_eq_univ.1 hr
  have hfinY : Finite K.Y := Finite.of_surjective K.c hsurj
  have hdisc : DiscreteTopology K.Y := Finite.instDiscreteTopology
  -- an injection of the `m` points into the `2^m` coordinates
  have hle : Cardinal.mk (DiscreteSpace m) ≤ Cardinal.mk (2 ^ m : Cardinal.{u}).out := by
    rw [mk_discreteSpace, Cardinal.mk_out]
    exact (Cardinal.cantor m).le
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  let G : DiscreteSpace m → TychonoffCube (2 ^ m : Cardinal.{u}) :=
    fun d s => if s = e d then 0 else 1
  have hG : Function.Injective G := by
    intro d d' h
    have h2 : e d = e d' := by
      by_contra hne
      have := congrFun h (e d)
      simp [G, hne] at this
    exact e.injective h2
  let g : K.Y → TychonoffCube (2 ^ m : Cardinal.{u}) := fun y => G (Function.surjInv hsurj y)
  have hg : Continuous g := _root_.continuous_of_discreteTopology
  have hgi : Function.Injective g := by
    intro y y' h
    have h1 : Function.surjInv hsurj y = Function.surjInv hsurj y' := hG h
    calc y = K.c (Function.surjInv hsurj y) := (Function.surjInv_eq hsurj y).symm
      _ = K.c (Function.surjInv hsurj y') := by rw [h1]
      _ = y' := Function.surjInv_eq hsurj y'
  unfold IsEmbeddableIn
  exact ⟨g, (hg.isClosedEmbedding hgi).isEmbedding⟩

/-- Engelking 3.6.D.embedding-in-cube. The Čech–Stone compactification of the discrete space `D(𝔪)`
is embeddable in the Tychonoff cube of weight `2^𝔪`. The hypothesis `hX` is the Tychonoff property of
`D(𝔪)`, which is needed to form `betaCompactification`; it is a proposition, so it carries no content. -/
theorem betaDiscreteSpace_isEmbeddableIn_tychonoffCube (m : Cardinal.{u})
    (hX : IsTychonoff (DiscreteSpace m)) :
    IsEmbeddableIn (betaCompactification (DiscreteSpace m) hX).Y (TychonoffCube (2 ^ m : Cardinal.{u})) := by
  by_cases hm : Cardinal.aleph0 ≤ m
  · -- infinite case: `βD(m)` is Tychonoff of weight `2^m` (3.6.11), so 2.3.23 applies to the cube `I^{2^m}`
    have hT : IsTychonoff (betaCompactification (DiscreteSpace m) hX).Y :=
      isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    have hw := weight_betaCompactification_discreteSpace m hm hX
    have hY : IsTychonoffOfWeight (2 ^ m : Cardinal.{u}) (betaCompactification (DiscreteSpace m) hX).Y :=
      ⟨hT, hw⟩
    exact isEmbeddableIn_tychonoffCube (2 ^ m : Cardinal.{u})
      (hm.trans (Cardinal.cantor m).le) _ hY
  · exact isEmbeddableIn_cube_of_lt_aleph0 m (not_le.1 hm) hX

end Engelking

end I3_6_D_embedding_in_cube

section I3_7_9

open Set Topology
namespace Engelking

universe u

/-- A copy of the factor `X s` inside the product, obtained by fixing the coordinates of a point
`x0` away from `s`. This is a closed embedding when the factors are `T₁`. -/
private theorem isClosedEmbedding_update_base {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] [DecidableEq S] (x0 : ∀ t, X t) (s : S)
    (hT1 : ∀ t, T1Space (X t)) :
    IsClosedEmbedding (fun a : X s => Function.update x0 s a) := by
  have hemb : IsEmbedding (fun a : X s => Function.update x0 s a) :=
    Function.LeftInverse.isEmbedding (f := fun x : ∀ t, X t => x s)
      (fun a => Function.update_self s a x0) (continuous_apply s)
      ((continuous_const (y := x0)).update s continuous_id)
  refine ⟨hemb, ?_⟩
  have hrange : Set.range (fun a : X s => Function.update x0 s a) =
      ⋂ t, ⋂ (_ : t ≠ s), {x : ∀ t, X t | x t = x0 t} := by
    ext x
    simp only [Set.mem_range, Set.mem_iInter, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨a, rfl⟩ t ht
      exact Function.update_of_ne ht a x0
    · intro hx
      refine ⟨x s, ?_⟩
      funext t
      by_cases ht : t = s
      · subst ht
        simp
      · rw [Function.update_of_ne ht]
        exact (hx t ht).symm
  rw [hrange]
  refine isClosed_iInter fun t => isClosed_iInter fun _ => ?_
  exact (isClosed_singleton (x := x0 t)).preimage (continuous_apply t)

/-- Engelking 3.7.9. Let `f_s : X_s → Y_s` be mappings, with every `X_s` nonempty. The Cartesian
product `∏ f_s` is a perfect mapping if and only if every factor `f_s` is a perfect mapping. -/
theorem isPerfectMapping_productMap_iff {S : Type u} {X Y : S → Type u}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X s → Y s) (hne : ∀ s, Nonempty (X s)) :
    IsPerfectMapping (productMap f) ↔ ∀ s, IsPerfectMapping (f s) := by
  classical
  constructor
  · intro hP
    have hPp : IsProperMap (productMap f) := isAlmostPerfectMapping_iff_isProperMap.mp
      hP.isAlmostPerfectMapping
    -- a base point of the product, and its image
    let x0 : ∀ t, X t := fun t => Classical.choice (hne t)
    let y0 : ∀ t, Y t := productMap f x0
    have hT2 : T2Space (∀ t, X t) := hP.t2Space
    have hemb : ∀ s, IsEmbedding (fun a : X s => Function.update x0 s a) := fun s =>
      Function.LeftInverse.isEmbedding (f := fun x : ∀ t, X t => x s)
        (fun a => Function.update_self s a x0) (continuous_apply s)
        ((continuous_const (y := x0)).update s continuous_id)
    intro s
    have hT1 : ∀ t, T1Space (X t) := fun t => by
      have : T2Space (X t) := (hemb t).t2Space
      infer_instance
    have hcl : IsClosedEmbedding (fun a : X s => Function.update x0 s a) :=
      isClosedEmbedding_update_base x0 s hT1
    -- the copy of `Y s` through `y0`
    have hc' : Continuous (fun b : Y s => Function.update y0 s b) :=
      (continuous_const (y := y0)).update s continuous_id
    have hinj' : Function.Injective (fun b : Y s => Function.update y0 s b) := by
      intro a b h
      have := congrFun h s
      simpa using this
    -- the square commutes: `∏ f ∘ e = e' ∘ f_s`
    have hsq : ∀ a : X s, productMap f (Function.update x0 s a) =
        Function.update y0 s (f s a) := by
      intro a
      funext t
      by_cases ht : t = s
      · subst ht
        simp [productMap]
      · rw [Function.update_of_ne ht, productMap, Function.update_of_ne ht]
        rfl
    have hcomp : IsProperMap (productMap f ∘ fun a : X s => Function.update x0 s a) :=
      hPp.comp hcl.isProperMap
    have hcomp' : IsProperMap ((fun b : Y s => Function.update y0 s b) ∘ f s) := by
      have : ((fun b : Y s => Function.update y0 s b) ∘ f s) =
          productMap f ∘ fun a : X s => Function.update x0 s a := by
        funext a
        exact (hsq a).symm
      rw [this]
      exact hcomp
    have hfs_cont : Continuous (f s) := by
      have hEval : f s = (fun x : ∀ t, Y t => x s) ∘ productMap f ∘
          (fun a : X s => Function.update x0 s a) := by
        funext a
        simp [productMap]
      rw [hEval]
      exact (continuous_apply s).comp (hPp.continuous.comp hcl.continuous)
    have hprop : IsProperMap (f s) :=
      isProperMap_of_comp_of_inj hfs_cont hc' hcomp' hinj'
    exact isPerfectMapping_iff_isProperMap.mpr ⟨(hemb s).t2Space, hprop⟩
  · intro h
    have : ∀ s, T2Space (X s) := fun s => (h s).t2Space
    have hprop : IsProperMap (productMap f) :=
      IsProperMap.pi_map fun s => (isPerfectMapping_iff_isProperMap.mp (h s)).2
    exact isPerfectMapping_iff_isProperMap.mpr ⟨inferInstance, hprop⟩

end Engelking

end I3_7_9

section I3_7_10

open Set Topology
namespace Engelking

/-- The diagonal embedding `x ↦ (x, x, …)` of a Hausdorff space into a power indexed by a non-empty
set. It is a closed embedding: its range is cut out by the closed conditions `z s = z s₀`. -/
private theorem isClosedEmbedding_constDiag {X : Type*} [TopologicalSpace X] [T2Space X]
    {S : Type*} [Nonempty S] :
    IsClosedEmbedding (fun x : X => fun _ : S => x) := by
  let s0 : S := Classical.arbitrary S
  have hemb : IsEmbedding (fun x : X => fun _ : S => x) :=
    Function.LeftInverse.isEmbedding (f := fun z : S → X => z s0) (fun _ => rfl)
      (continuous_apply s0) (continuous_pi fun _ => continuous_id)
  refine ⟨hemb, ?_⟩
  have hrange : Set.range (fun x : X => fun _ : S => x) =
      ⋂ s : S, {z : S → X | z s = z s0} := by
    ext z
    simp only [Set.mem_range, Set.mem_iInter, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, rfl⟩ s
      rfl
    · intro h
      exact ⟨z s0, funext fun s => (h s).symm⟩
  rw [hrange]
  exact isClosed_iInter fun s => isClosed_eq (continuous_apply s) (continuous_apply s0)

/-- Engelking 3.7.10. The diagonal of a family of perfect mappings with a common domain is a perfect
mapping. The index set is assumed non-empty (`[Nonempty S]`, the degenerate case of the book's
"any family", see DECISIONS D7): for an empty family the diagonal is a constant map to a point, which
is perfect only when the domain is compact. -/
theorem isPerfectMapping_diagonalMap {X : Type*} [TopologicalSpace X] {S : Type*} [Nonempty S]
    {Y : S → Type*} [∀ s, TopologicalSpace (Y s)] {f : ∀ s, X → Y s}
    (hf : ∀ s, IsPerfectMapping (f s)) :
    IsPerfectMapping (diagonalMap f) := by
  -- the domain is Hausdorff, being the domain of a perfect mapping
  have hT2 : T2Space X := (hf (Classical.arbitrary S)).t2Space
  have := hT2
  have hprop : ∀ s, IsProperMap (f s) := fun s => (isPerfectMapping_iff_isProperMap.mp (hf s)).2
  -- the product of the mappings is proper, and the diagonal is its restriction to the closed
  -- diagonal `{(x, x, …)}` of the power, composed with a homeomorphism onto that diagonal
  have hPp : IsProperMap (productMap f) := IsProperMap.pi_map hprop
  have hcomp : IsProperMap (productMap f ∘ fun x : X => fun _ : S => x) :=
    hPp.comp isClosedEmbedding_constDiag.isProperMap
  rw [isPerfectMapping_iff_isProperMap]
  exact ⟨hT2, hcomp⟩

end Engelking

end I3_7_10

section I3_7_11

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.11. Let `f_s : X → Y_s` (`s ∈ S`) be continuous. If for some index `s₀` the
mapping `f_{s₀}` is perfect and every `Y_s` with `s ≠ s₀` is Hausdorff, then the diagonal
`△_{s∈S} f_s` is a perfect mapping. -/
theorem isPerfectMapping_diagonalMap_of_exists_perfect {X : Type u} [TopologicalSpace X]
    {S : Type u} {Y : S → Type u} [∀ s, TopologicalSpace (Y s)] {f : ∀ s, X → Y s}
    (hf : ∀ s, Continuous (f s))
    (hex : ∃ s₀ : S, IsPerfectMapping (f s₀) ∧ ∀ s : S, s ≠ s₀ → T2Space (Y s)) :
    IsPerfectMapping (diagonalMap f) := by
  classical
  obtain ⟨s₀, hperf, hT2⟩ := hex
  -- The domain `X` is Hausdorff, since `f s₀` is perfect.
  have hX : T2Space X := hperf.t2Space
  have hPP : IsProperMap (f s₀) := (isPerfectMapping_iff_isProperMap.1 hperf).2
  -- The remaining coordinates form one Hausdorff factor `Z`. The diagonal then factors as
  -- `X → X × Z → Y_{s₀} × Z ≅ ∏ Y_s`, where the first map is a closed embedding.
  have hYT2 : ∀ s : {s // s ≠ s₀}, T2Space (Y s.1) := fun s => hT2 s.1 s.2
  have : T2Space (∀ s : {s // s ≠ s₀}, Y s.1) := inferInstance
  let g : X → (∀ s : {s // s ≠ s₀}, Y s.1) := fun x s => f s.1 x
  have hg : Continuous g := continuous_pi fun s => hf s.1
  -- `x ↦ (x, g x)` is a closed embedding, since its target is Hausdorff.
  have hP : IsClosedEmbedding (fun x : X => (x, g x)) := by
    refine ⟨isEmbedding_graph hg, ?_⟩
    convert hg.isClosed_graph using 1
    ext ⟨a, b⟩
    simp [Function.graph, eq_comm]
  have hQ : IsProperMap (Prod.map (f s₀) (id : (∀ s : {s // s ≠ s₀}, Y s.1) → _)) :=
    hPP.prodMap isProperMap_id
  let e := Homeomorph.piSplitAt s₀ Y
  have hF : diagonalMap f = e.symm ∘ (Prod.map (f s₀) id ∘ fun x : X => (x, g x)) := by
    funext x
    ext s
    by_cases hs : s = s₀
    · subst hs
      simp [diagonalMap, e, g]
    · simp [diagonalMap, e, g, hs]
  have hproper : IsProperMap (diagonalMap f) := by
    rw [hF]
    exact e.symm.isProperMap.comp (hQ.comp hP.isProperMap)
  exact isPerfectMapping_iff_isProperMap.2 ⟨hX, hproper⟩

end Engelking

end I3_7_11

section I3_7_12

open Set Topology
namespace Engelking

universe u v w t

/-- Engelking 3.7.12. Let `F` be a mapping of an inverse system `S` to an inverse system `T`. If every
component map `f σ'` of `F` is perfect, then the limit mapping `lim F` is perfect. -/
theorem isPerfectMapping_limitMap_of_forall_isPerfectMapping
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) (hF : ∀ σ' : Idx', IsPerfectMapping (F.f σ')) :
    IsPerfectMapping F.limitMap := by
  -- The limit is embedded (with closed range) in the product of the spaces `X (φ σ')`, and the
  -- limit mapping is the product of the `f σ'` restricted along these embeddings.
  obtain ⟨h, hE, hEq, hClos⟩ := exists_isEmbedding_limitMap_eq_prod_isClosed_range S T F
  have hT2 : ∀ σ' : Idx', T2Space (X (F.phi σ')) := fun σ' => (hF σ').t2Space
  have hcl : IsClosedEmbedding h := ⟨hE, hClos hT2⟩
  -- the product of the component maps is proper
  let pm : (∀ σ' : Idx', X (F.phi σ')) → (∀ σ' : Idx', Y σ') := fun z σ' => F.f σ' (z σ')
  have hpm : IsProperMap pm :=
    IsProperMap.pi_map fun σ' => (isPerfectMapping_iff_isProperMap.mp (hF σ')).2
  have hT2S : T2Space S.Limit := by
    have : ∀ σ' : Idx', T2Space (X (F.phi σ')) := hT2
    exact hE.t2Space
  have hg : ∀ x : S.Limit, (F.limitMap x).1 = pm (h x) := hEq
  -- closed mapping
  have hclosed : IsClosedMap F.limitMap := by
    intro A hA
    have h1 : IsClosed (pm '' (h '' A)) := hpm.isClosedMap _ (hcl.isClosedMap A hA)
    have h2 : F.limitMap '' A = Subtype.val ⁻¹' (pm '' (h '' A)) := by
      ext y
      constructor
      · rintro ⟨x, hx, rfl⟩
        show (F.limitMap x).1 ∈ pm '' (h '' A)
        exact ⟨h x, ⟨x, hx, rfl⟩, (hg x).symm⟩
      · intro hy
        obtain ⟨_, ⟨x, hx, rfl⟩, hxy⟩ := (show y.1 ∈ pm '' (h '' A) from hy)
        exact ⟨x, hx, Subtype.ext ((hg x).trans hxy)⟩
    rw [h2]
    exact h1.preimage continuous_subtypeVal
  -- compact fibres
  have hfib : ∀ y : T.Limit, IsCompact (F.limitMap ⁻¹' {y}) := by
    intro y
    have hK : IsCompact (pm ⁻¹' {y.1}) := hpm.isCompact_preimage isCompact_singleton
    have hpre : F.limitMap ⁻¹' {y} = h ⁻¹' (pm ⁻¹' {y.1}) := by
      ext x
      constructor
      · intro hx
        have hx' : (F.limitMap x).1 = y.1 := congrArg Subtype.val hx
        show pm (h x) = y.1
        exact (hg x).symm.trans hx'
      · intro hx
        apply Subtype.ext
        exact (hg x).trans hx
    rw [hpre]
    exact hcl.isCompact_preimage hK
  have hproper : IsProperMap F.limitMap :=
    isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨F.continuous_limitMap, hclosed, hfib⟩
  exact isPerfectMapping_iff_isProperMap.mpr ⟨hT2S, hproper⟩

end Engelking

end I3_7_12

section I3_7_13

open Set Topology Filter
namespace Engelking

universe u v

/-- Engelking 3.7.13. If all bonding mappings `S.bond σ ρ` (for `ρ ≤ σ`) of an inverse system `S` are
perfect, then every projection `S.limProj σ` of the limit of `S` onto `X σ` is a perfect mapping. -/
theorem isPerfectMapping_limProj_of_bond_perfect {Idx : Type v} [Preorder Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hbond : ∀ σ ρ : Idx, ρ ≤ σ → IsPerfectMapping (S.bond σ ρ)) :
    ∀ σ : Idx, IsPerfectMapping (S.limProj σ) := by
  intro σ
  -- every factor is Hausdorff, being the domain of a perfect bonding map
  have hT2 : ∀ τ, T2Space (X τ) := fun τ => (hbond τ τ le_rfl).t2Space
  refine isPerfectMapping_iff_isProperMap.mpr
    ⟨inferInstance, isProperMap_iff_ultrafilter.mpr ⟨InverseSystem.continuous_limProj S σ, ?_⟩⟩
  intro 𝒰 a ha
  -- for each `w ≥ σ`, the coordinate `w` of the ultrafilter converges to a point over `a`
  have hlim : ∀ w : {w : Idx // σ ≤ w}, ∃ y : X w.1,
      S.bond w.1 σ y = a ∧ Tendsto (fun p : S.Limit => p.1 w.1) (𝒰 : Filter S.Limit) (nhds y) := by
    rintro ⟨w, hw⟩
    have hPM : IsProperMap (S.bond w σ) := (isPerfectMapping_iff_isProperMap.mp (hbond w σ hw)).2
    have hT : Tendsto (S.bond w σ)
        (↑(Ultrafilter.map (fun p : S.Limit => p.1 w) 𝒰) : Filter (X w)) (nhds a) := by
      rw [Ultrafilter.coe_map, Filter.tendsto_map'_iff]
      have h5 : (S.bond w σ ∘ fun p : S.Limit => p.1 w) = fun p => p.1 σ :=
        funext fun p => p.2 w σ hw
      rw [h5]
      exact ha
    obtain ⟨y, hy, hle⟩ := hPM.ultrafilter_le_nhds_of_tendsto hT
    exact ⟨y, hy, by rw [Filter.Tendsto, ← Ultrafilter.coe_map]; exact hle⟩
  choose yy hyy using hlim
  -- the limit points are compatible along bonds
  have lemA : ∀ (v u : Idx) (hv : σ ≤ v) (hu : σ ≤ u), v ≤ u →
      yy ⟨v, hv⟩ = S.bond u v (yy ⟨u, hu⟩) := by
    intro v u hv hu hvu
    have := (hbond v σ hv).t2Space
    have h1 := (hyy ⟨v, hv⟩).2
    have h3 := Filter.Tendsto.comp ((S.continuous_bond u v hvu).tendsto _) (hyy ⟨u, hu⟩).2
    have h4 : (S.bond u v ∘ fun p : S.Limit => p.1 u) = fun p => p.1 v :=
      funext fun p => p.2 u v hvu
    rw [h4] at h3
    exact tendsto_nhds_unique h1 h3
  have hcs : ∀ τ : Idx, ∃ w : Idx, σ ≤ w ∧ τ ≤ w := fun τ => S.directed σ τ
  choose c hc1 hc2 using hcs
  -- the thread `z`, read off from the limit points
  obtain ⟨z, hz⟩ : ∃ z : ∀ τ, X τ, ∀ (τ w : Idx) (hw : σ ≤ w), τ ≤ w →
      z τ = S.bond w τ (yy ⟨w, hw⟩) := by
    refine ⟨fun τ => S.bond (c τ) τ (yy ⟨c τ, hc1 τ⟩), ?_⟩
    intro τ w hw hτw
    obtain ⟨v, hv1, hv2⟩ := S.directed (c τ) w
    have hσv : σ ≤ v := (hc1 τ).trans hv1
    have e1 : S.bond (c τ) τ (S.bond v (c τ) (yy ⟨v, hσv⟩)) = S.bond v τ (yy ⟨v, hσv⟩) :=
      congrFun (S.bond_comp v (c τ) τ (hc2 τ) hv1) _
    have e2 : S.bond v τ (yy ⟨v, hσv⟩) = S.bond w τ (S.bond v w (yy ⟨v, hσv⟩)) :=
      (congrFun (S.bond_comp v w τ hτw hv2) _).symm
    have e3 : yy ⟨w, hw⟩ = S.bond v w (yy ⟨v, hσv⟩) := lemA w v hw hσv hv2
    show S.bond (c τ) τ (yy ⟨c τ, hc1 τ⟩) = S.bond w τ (yy ⟨w, hw⟩)
    rw [lemA (c τ) v (hc1 τ) hσv hv1, e1, e2, ← e3]
  have hthr : S.IsThread z := by
    intro τ ρ hρτ
    obtain ⟨v, hv1, hv2⟩ := S.directed σ τ
    obtain ⟨w, hw1, hw2⟩ := S.directed v ρ
    have hσw : σ ≤ w := hv1.trans hw1
    rw [hz τ w hσw (hv2.trans hw1), hz ρ w hσw hw2]
    exact congrFun (S.bond_comp w τ ρ hρτ (hv2.trans hw1)) _
  -- every coordinate of `𝒰` converges to the corresponding coordinate of `z`
  have hcoord : ∀ τ : Idx, Tendsto (fun p : S.Limit => p.1 τ) (𝒰 : Filter S.Limit) (nhds (z τ)) := by
    intro τ
    obtain ⟨w, hw1, hw2⟩ := S.directed σ τ
    rw [hz τ w hw1 hw2]
    have h3 := Filter.Tendsto.comp ((S.continuous_bond w τ hw2).tendsto _) (hyy ⟨w, hw1⟩).2
    have h4 : (S.bond w τ ∘ fun p : S.Limit => p.1 w) = fun p => p.1 τ :=
      funext fun p => p.2 w τ hw2
    rw [h4] at h3
    exact h3
  refine ⟨⟨z, hthr⟩, ?_, ?_⟩
  · show z σ = a
    rw [hz σ σ le_rfl le_rfl]
    exact (hyy ⟨σ, le_rfl⟩).1
  · show Tendsto id (𝒰 : Filter S.Limit) (nhds ⟨z, hthr⟩)
    exact tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr hcoord)

end Engelking

end I3_7_13

section I3_7_14

open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.7.14, implication (i) ⇒ (ii). If a continuous map `f` from a Hausdorff space `X` is
perfect, then for every Hausdorff space `Y` the product map `f × id_Y` is perfect. -/
theorem isPerfectMapping_prodMap_id_of_isPerfectMapping {X : Type u} {Z : Type v}
    [TopologicalSpace X] [TopologicalSpace Z] (hX : T2Space X) {f : X → Z} (hf : Continuous f)
    (h : IsPerfectMapping f) :
    ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y], IsPerfectMapping (Prod.map f (id : Y → Y)) := by
  -- continuity of `f` is not needed here: properness of `f` is taken from `h`
  have _hf' := hf
  intro Y _ _
  have hp : IsProperMap f := (isPerfectMapping_iff_isProperMap.1 h).2
  exact isPerfectMapping_iff_isProperMap.2 ⟨inferInstance, hp.prodMap isProperMap_id⟩

/-- Engelking 3.7.14, implication (ii) ⇒ (iii). If `f × id_Y` is perfect for every Hausdorff space `Y`,
then `f × id_Y` is closed for every Hausdorff space `Y`. -/
theorem isClosedMapping_prodMap_id_of_forall_isPerfectMapping {X : Type u} {Z : Type v}
    [TopologicalSpace X] [TopologicalSpace Z] (hX : T2Space X) {f : X → Z} (hf : Continuous f)
    (h : ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y], IsPerfectMapping (Prod.map f (id : Y → Y))) :
    ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y], IsClosedMapping (Prod.map f (id : Y → Y)) := by
  -- the hypotheses `hX` and `hf` are not needed for this implication
  have _hX' := hX
  have _hf' := hf
  intro Y _ _
  exact (h Y).isAlmostPerfectMapping.1

/-- Engelking 3.7.14, implication (iii) ⇒ (i). If `f × id_Y` is closed for every Hausdorff space `Y`,
then the continuous map `f` from the Hausdorff space `X` is perfect: its fibres are compact, by the
Kuratowski theorem applied to the restricted projections. -/
theorem isPerfectMapping_of_forall_isClosedMapping_prodMap_id {X : Type u} {Z : Type v}
    [TopologicalSpace X] [TopologicalSpace Z] (hX : T2Space X) {f : X → Z} (hf : Continuous f)
    (h : ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y], IsClosedMapping (Prod.map f (id : Y → Y))) :
    IsPerfectMapping f := by
  have hp : IsProperMap f := by
    rw [isProperMap_iff_isClosedMap_ultrafilter]
    exact ⟨hf, (h (Ultrafilter X)).2⟩
  exact isPerfectMapping_iff_isProperMap.2 ⟨hX, hp⟩

end Engelking

end I3_7_14

section I3_7_15

open Set Topology
namespace Engelking

universe u

-- Helper (copy of the weight-monotonicity argument of 2.3.23, which is private there).
private theorem weight_le_of_isEmbedding_15 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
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

-- Helper: a subspace has weight at most the weight of the ambient space.
private theorem weight_subtype_le_15 {X : Type u} [TopologicalSpace X] (S : Set X) :
    weight S ≤ weight X :=
  weight_le_of_isEmbedding_15 Topology.IsEmbedding.subtypeVal

-- Helper (copy of the separating-family argument of 2.3.23, which is private there).
private theorem family_of_isTychonoff_15 {Y : Type u} [TopologicalSpace Y] {m : Cardinal.{u}}
    (hT : IsTychonoff Y) (hw : weight Y ≤ m) :
    ∃ f : m.out → Y → unitInterval, (∀ s, Continuous (f s)) ∧
      FamilySeparatesPoints f ∧ FamilySeparatesPointsAndClosedSets f := by
  obtain ⟨hT1, hTy⟩ := hT
  have _h1 := hT1
  -- The functionally open sets form a base.
  let Fn : Set (Set Y) := {U | ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0}}
  have hFn : IsBase Fn := by
    rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · rintro _ ⟨g, hg, rfl⟩
      exact (isOpen_ne (x := (0 : unitInterval))).preimage hg
    · intro x V hxV
      obtain ⟨f, hf, hfx, hf1⟩ := hTy x Vᶜ hxV.1.isClosed_compl (fun h => h hxV.2)
      refine ⟨{y | unitInterval.symm (f y) ≠ 0},
        ⟨fun y => unitInterval.symm (f y), unitInterval.continuous_symm.comp hf, rfl⟩, ?_, ?_⟩
      · show unitInterval.symm (f x) ≠ 0
        rw [hfx, unitInterval.symm_zero]
        exact one_ne_zero
      · intro y hy
        by_contra hyV
        have h1 : f y = 1 := hf1 y hyV
        have hy' : unitInterval.symm (f y) ≠ 0 := hy
        rw [h1, unitInterval.symm_one] at hy'
        exact hy' rfl
  obtain ⟨B₀, hB₀, hcard, hsub⟩ := exists_isBase_subset_card_le_of_weight_le hw hFn
  have hG : ∀ U ∈ B₀, ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0} :=
    fun U hU => hsub hU
  choose! g hgc hgU using hG
  -- An injection of the base into the index set `m.out`.
  have hle : Cardinal.mk B₀ ≤ Cardinal.mk m.out := hcard.trans (Cardinal.mk_out m).ge
  obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hle
  let fam : m.out → Y → unitInterval :=
    Function.extend ι (fun U : B₀ => g U.1) (fun _ => fun _ => 0)
  have hfam : ∀ (U : Set Y) (hU : U ∈ B₀), fam (ι ⟨U, hU⟩) = g U :=
    fun U hU => Function.Injective.extend_apply ι.injective _ _ _
  have hcont : ∀ s, Continuous (fam s) := by
    intro s
    by_cases hs : ∃ U : B₀, ι U = s
    · rcases hs with ⟨⟨U, hU⟩, rfl⟩
      rw [hfam U hU]
      exact hgc U hU
    · rw [show fam s = fun _ => 0 from Function.extend_apply' _ _ _ hs]
      exact continuous_const
  have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : m.out => unitInterval) fam := by
    intro x F hF hxF
    obtain ⟨U, hUB, hxU, hUF⟩ := (isBase_iff_forall_isNbhd.1 hB₀).2 x Fᶜ
      ⟨hF.isOpen_compl, hxF⟩
    have hx0 : g U x ≠ 0 := by
      have h := hxU
      rw [hgU U hUB] at h
      exact h
    refine ⟨ι ⟨U, hUB⟩, ?_⟩
    rw [hfam U hUB]
    intro hmem
    have hsub0 : g U '' F ⊆ {0} := by
      rintro _ ⟨y, hyF, rfl⟩
      rw [Set.mem_singleton_iff]
      by_contra hne
      have hyU : y ∈ U := by
        rw [hgU U hUB]
        exact hne
      exact hUF hyU hyF
    have h0 := closure_minimal hsub0 isClosed_singleton hmem
    exact hx0 (Set.mem_singleton_iff.1 h0)
  have hsep : FamilySeparatesPoints (Y := fun _ : m.out => unitInterval) fam := by
    intro x y hxy
    obtain ⟨s, hs⟩ := hsepc x {y} isClosed_singleton
      (fun h => hxy (Set.mem_singleton_iff.1 h))
    refine ⟨s, fun h => hs ?_⟩
    rw [Set.image_singleton, h]
    exact subset_closure (Set.mem_singleton _)
  exact ⟨fam, hcont, hsep, hsepc⟩

-- Helper: a compact Hausdorff space of weight at most `m` embeds in the Tychonoff cube `I^m`.
private theorem embed_tychonoffCube_of_weight_le_15 (m : Cardinal.{u})
    {Y : Type u} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y] (hw : weight Y ≤ m) :
    ∃ e : Y → TychonoffCube m, Topology.IsEmbedding e := by
  have hT : IsTychonoff Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
  obtain ⟨fam, hcont, hsep, hsepc⟩ := family_of_isTychonoff_15 hT hw
  exact ⟨diagonalMap fam,
    isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets fam hcont hsep hsepc⟩

-- Helper: if `f × id_T` is closed for the Tychonoff cube `T = I^m`, then `f × id_Y` is closed for
-- every compact Hausdorff `Y` of weight at most `m`. Embed `Y` into `T` and pull back the closed set.
private theorem isClosedMapping_prodMap_of_tychonoff_15 {X Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Z] {f : X → Z} (hf : Continuous f) (m : Cardinal.{u})
    (hT : IsClosedMapping (Prod.map f (id : TychonoffCube m → TychonoffCube m)))
    {Y : Type u} [TopologicalSpace Y] (hYc : IsCompactSpace Y) (hw : weight Y ≤ m) :
    IsClosedMapping (Prod.map f (id : Y → Y)) := by
  obtain ⟨h2, hc⟩ := hYc
  have := h2
  have := hc
  obtain ⟨e, he⟩ := embed_tychonoffCube_of_weight_le_15 m hw
  have heC : Topology.IsClosedEmbedding e :=
    Continuous.isClosedEmbedding he.continuous he.injective
  have hJ : Topology.IsClosedEmbedding (Prod.map (id : X → X) e) :=
    Topology.IsClosedEmbedding.prodMap Topology.IsClosedEmbedding.id heC
  rw [isClosedMapping_iff]
  refine ⟨hf.prodMap continuous_id, fun D hD => ?_⟩
  have hD' : IsClosed (Prod.map (id : X → X) e '' D) := hJ.isClosedMap D hD
  have hcl : IsClosed (Prod.map f (id : TychonoffCube m → TychonoffCube m) ''
      (Prod.map (id : X → X) e '' D)) :=
    (isClosedMapping_iff.mp hT).2 _ hD'
  have hkey : Prod.map f (id : Y → Y) '' D = (fun p : Z × Y => (p.1, e p.2)) ⁻¹'
      (Prod.map f (id : TychonoffCube m → TychonoffCube m) ''
        (Prod.map (id : X → X) e '' D)) := by
    ext ⟨z, y⟩
    constructor
    · rintro ⟨⟨x, y'⟩, hxy, heq⟩
      have hfx : f x = z := congrArg Prod.fst heq
      have hyy : y' = y := congrArg Prod.snd heq
      refine ⟨(x, e y'), ⟨(x, y'), hxy, rfl⟩, ?_⟩
      show (f x, e y') = (z, e y)
      rw [hfx, hyy]
    · rintro ⟨q, ⟨p, hp, rfl⟩, heq⟩
      obtain ⟨x, y''⟩ := p
      have hfx : f x = z := congrArg Prod.fst heq
      have hee : e y'' = e y := congrArg Prod.snd heq
      have hyy : y'' = y := he.injective hee
      refine ⟨(x, y''), hp, ?_⟩
      show (f x, y'') = (z, y)
      rw [hfx, hyy]
  rw [hkey]
  exact hcl.preimage (continuous_fst.prodMk (he.continuous.comp continuous_snd))

-- Key lemma: `f : X → Z` (X Hausdorff) is perfect as soon as `f × id_Y` is closed for every compact
-- Y of weight at most `w(X)`. The cited test space gives the fibre compactness.
private theorem isPerfectMapping_of_closed_testSpaces_15 {X Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Z] [T2Space X] {f : X → Z} (hf : Continuous f)
    (hY : Cited.exists_compact_weight_le_not_isClosedMapping_snd.{u})
    (hclosed : ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
      IsClosedMapping (Prod.map f (id : Y → Y))) :
    IsPerfectMapping f := by
  -- Step 1: `f` is closed. Test with a one-point subspace when `X` is nonempty.
  have hfClosed : IsClosedMap f := by
    intro A hA
    rcases isEmpty_or_nonempty X with hX | ⟨⟨x0⟩⟩
    · have hA0 : A = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun x _ => isEmptyElim x
      rw [hA0, Set.image_empty]
      exact isClosed_empty
    · have hpt : IsCompactSpace ↥({x0} : Set X) :=
        isCompactSpace_iff.mpr ⟨inferInstance, isCompact_iff_compactSpace.mp isCompact_singleton⟩
      have hg := hclosed ↥({x0} : Set X) hpt (weight_subtype_le_15 _)
      have hAY : IsClosed (A ×ˢ (univ : Set ↥({x0} : Set X))) := hA.prod isClosed_univ
      have hcl := (isClosedMapping_iff.mp hg).2 _ hAY
      have hset : f '' A = (fun z : Z => (z, (⟨x0, rfl⟩ : ↥({x0} : Set X)))) ⁻¹'
          (Prod.map f (id : ↥({x0} : Set X) → ↥({x0} : Set X)) '' (A ×ˢ univ)) := by
        ext z
        constructor
        · rintro ⟨a, ha, rfl⟩
          exact ⟨(a, ⟨x0, rfl⟩), ⟨ha, Set.mem_univ _⟩, rfl⟩
        · rintro ⟨⟨a, y⟩, ⟨ha, _⟩, h⟩
          exact ⟨a, ha, congrArg Prod.fst h⟩
      rw [hset]
      exact hcl.preimage (continuous_id.prodMk continuous_const)
  -- Step 2: every fibre is compact. If `f⁻¹{z}` were not compact, the cited test space `Y` for it
  -- would give a non-closed projection, but the closed set `E` below would contradict that.
  have hfib : ∀ z : Z, IsCompact (f ⁻¹' {z}) := by
    intro z
    by_contra hnc
    have hnc' : ¬ IsCompactSpace ↥(f ⁻¹' {z}) := fun h =>
      hnc (isCompact_iff_compactSpace.mpr (isCompactSpace_iff.mp h).2)
    obtain ⟨Y, tY, hYc, hw, hnot⟩ := hY ↥(f ⁻¹' {z}) inferInstance hnc'
    have hg := hclosed Y hYc (hw.trans (weight_subtype_le_15 _))
    apply hnot
    rw [isClosedMapping_iff]
    refine ⟨continuous_snd, fun C hC => ?_⟩
    have hj : Topology.IsInducing (Prod.map (Subtype.val : ↥(f ⁻¹' {z}) → X) (id : Y → Y)) :=
      Topology.IsInducing.subtypeVal.prodMap Topology.IsInducing.id
    obtain ⟨E, hE, hEC⟩ := hj.isClosed_iff.mp hC
    have hcl : IsClosed (Prod.map f (id : Y → Y) '' E) := (isClosedMapping_iff.mp hg).2 E hE
    have hslice : Prod.snd '' C = (fun y : Y => (z, y)) ⁻¹' (Prod.map f (id : Y → Y) '' E) := by
      ext y
      constructor
      · rintro ⟨⟨x', y'⟩, hp, rfl⟩
        have hp' : (x'.1, y') ∈ E := by
          rw [← hEC] at hp
          exact hp
        have hx' : f x'.1 = z := x'.2
        exact ⟨(x'.1, y'), hp', Prod.ext hx' rfl⟩
      · rintro ⟨⟨x, y'⟩, hxy, heq⟩
        have hfx : f x = z := congrArg Prod.fst heq
        have hyy : y' = y := congrArg Prod.snd heq
        have hxyE : (x, y) ∈ E := by
          rw [← hyy]
          exact hxy
        refine ⟨(⟨x, Set.mem_singleton_iff.mpr hfx⟩, y), ?_, rfl⟩
        rw [← hEC]
        exact hxyE
    rw [hslice]
    exact hcl.preimage (continuous_const.prodMk continuous_id)
  unfold IsPerfectMapping
  exact ⟨inferInstance, isClosedMapping_iff.mpr ⟨hf, hfClosed⟩, hfib⟩

/-- Engelking 3.7.15. Perfectness of a continuous map `f : X → Z` from a Hausdorff space `X` can be
tested by taking the product of `f` with the identity of every compact space `Y` whose weight does
not exceed that of `X`: `f` is perfect exactly when all these product maps are closed. Like the book
("from Remark 3.1.17 it follows"), this rests on the test space cited in 3.1.17. -/
theorem isPerfectMapping_iff_prodMap_isClosedMapping_compact {X Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Z] [T2Space X] {f : X → Z} (hf : Continuous f)
    (hY : Cited.exists_compact_weight_le_not_isClosedMapping_snd.{u}) :
    IsPerfectMapping f ↔
      ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
        IsClosedMapping (Prod.map f (id : Y → Y)) := by
  constructor
  · -- Perfect maps are proper, and products of proper maps are proper.
    intro h Y _ _ _
    have hp : IsProperMap f := (isPerfectMapping_iff_isProperMap.mp h).2
    have hprod : IsProperMap (Prod.map f (id : Y → Y)) := hp.prodMap isProperMap_id
    exact isClosedMapping_iff.mpr ⟨hprod.continuous, hprod.isClosedMap⟩
  · intro h
    exact isPerfectMapping_of_closed_testSpaces_15 hf hY h

/-- Engelking 3.7.15. Perfectness of a continuous map `f : X → Z` from a Hausdorff space `X` can be
tested by taking the product of `f` with the identity of the Tychonoff cube of weight `w(X)`: `f` is
perfect exactly when this product map is closed. -/
theorem isPerfectMapping_iff_prodMap_isClosedMapping_tychonoffCube {X Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Z] [T2Space X] {f : X → Z} (hf : Continuous f)
    (hY : Cited.exists_compact_weight_le_not_isClosedMapping_snd.{u}) :
    IsPerfectMapping f ↔
      IsClosedMapping (Prod.map f (id : TychonoffCube (weight X) → TychonoffCube (weight X))) := by
  constructor
  · -- Perfect maps are proper, and products of proper maps are proper.
    intro h
    have hp : IsProperMap f := (isPerfectMapping_iff_isProperMap.mp h).2
    have hprod : IsProperMap (Prod.map f (id : TychonoffCube (weight X) → TychonoffCube (weight X))) :=
      hp.prodMap isProperMap_id
    exact isClosedMapping_iff.mpr ⟨hprod.continuous, hprod.isClosedMap⟩
  · intro hT
    refine isPerfectMapping_of_closed_testSpaces_15 hf hY ?_
    intro Y _ hYc hw
    exact isClosedMapping_prodMap_of_tychonoff_15 hf (weight X) hT hYc hw

end Engelking

end I3_7_15

section I3_7_20

open Set Topology
namespace Engelking

universe u

/-- The complement of the image of the complement of an open set `U` is open, since the mapping is
closed. This is the open set that will contain the fibre over every point whose fibre lies in `U`. -/
private lemma isOpen_compl_image_compl {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedMapping f) {U : Set X} (hU : IsOpen U) : IsOpen (f '' Uᶜ)ᶜ :=
  (hf.2 _ hU.isClosed_compl).isOpen_compl

/-- If the fibre over `y` lies inside `U`, then `y` lies in the complement of `f '' Uᶜ`. -/
private lemma mem_compl_image_of_fibre_subset {X Y : Type*} {f : X → Y} {U : Set X} {y : Y}
    (h : f ⁻¹' {y} ⊆ U) : y ∈ (f '' Uᶜ)ᶜ := by
  intro hy
  obtain ⟨x, hxU, hxy⟩ := hy
  have e : f x = y := hxy
  exact hxU (h (show x ∈ f ⁻¹' {y} from e))

/-- For disjoint open sets `U` and `V` and a surjective map, the two complements of the images of
the complements are disjoint: a point in both would have a preimage lying in `U ∩ V`. -/
private lemma disjoint_compl_image_compl {X Y : Type*} {f : X → Y} (hs : Function.Surjective f)
    {U V : Set X} (hUV : U ∩ V = ∅) : (f '' Uᶜ)ᶜ ∩ (f '' Vᶜ)ᶜ = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro y ⟨hy1, hy2⟩
  obtain ⟨x, rfl⟩ := hs y
  have h1 : x ∈ U := by
    by_contra h
    exact hy1 ⟨x, h, rfl⟩
  have h2 : x ∈ V := by
    by_contra h
    exact hy2 ⟨x, h, rfl⟩
  exact (Set.eq_empty_iff_forall_notMem.1 hUV) x ⟨h1, h2⟩

/-- If `c` lies in `C`, then the fibre over `c` lies in the full preimage of `C`. -/
private lemma fibre_subset_preimage {X Y : Type*} {f : X → Y} {C : Set Y} {c : Y} (hc : c ∈ C) :
    f ⁻¹' {c} ⊆ f ⁻¹' C := by
  intro x hx
  have e : f x = c := hx
  show f x ∈ C
  rw [e]
  exact hc

/-- Engelking 3.7.20. The property of being a `T₂`-space (Hausdorff) is invariant under perfect
mappings. -/
theorem t2Space_isInvariantOf_perfectMapping :
    IsInvariantOf (T2Space : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM _ hs _
  have hP : IsPerfectMapping f := hM
  obtain ⟨hT2, hf, hfib⟩ := hP
  have : T2Space X := hT2
  constructor
  intro y₁ y₂ hne
  have hAB : f ⁻¹' {y₁} ∩ f ⁻¹' {y₂} = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem]
    rintro x ⟨h1, h2⟩
    have e1 : f x = y₁ := h1
    have e2 : f x = y₂ := h2
    exact hne (e1.symm.trans e2)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    isCompact_isCompact_separated_of_t2Space (hfib y₁) (hfib y₂) hAB
  exact ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, isOpen_compl_image_compl hf hU, isOpen_compl_image_compl hf hV,
    mem_compl_image_of_fibre_subset hAU, mem_compl_image_of_fibre_subset hBV,
    Set.disjoint_iff_inter_eq_empty.2 (disjoint_compl_image_compl hs hUV)⟩

/-- Engelking 3.7.20. The property of being a `T₃`-space (regular, with `T₁`) is invariant under
perfect mappings. -/
theorem t3Space_isInvariantOf_perfectMapping :
    IsInvariantOf (IsRegularSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM hc hs hX
  have hP : IsPerfectMapping f := hM
  obtain ⟨-, hf, hfib⟩ := hP
  have hX' : IsRegularSpace X := hX
  refine ⟨t1Space_of_isClosedMapping_surjective X Y f hf hs hX'.1, ?_⟩
  intro y C hC hyC
  have hAB : f ⁻¹' {y} ∩ f ⁻¹' C = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem]
    rintro x ⟨h1, h2⟩
    have e : f x = y := h1
    have hxC : f x ∈ C := h2
    rw [e] at hxC
    exact hyC hxC
  obtain ⟨U, V, hU, hV, hyU, hCV, hUV⟩ :=
    isCompact_isClosed_separated_of_isRegularSpace hX' (hfib y) (hC.preimage hc) hAB
  refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, isOpen_compl_image_compl hf hU, isOpen_compl_image_compl hf hV,
    mem_compl_image_of_fibre_subset hyU, ?_, disjoint_compl_image_compl hs hUV⟩
  intro c hcC
  exact mem_compl_image_of_fibre_subset ((fibre_subset_preimage hcC).trans hCV)

/-- Engelking 3.7.20. The property of being a `T₄`-space (normal, with `T₁`) is invariant under
perfect mappings. -/
theorem t4Space_isInvariantOf_perfectMapping :
    IsInvariantOf (IsNormalSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM _ hs hX
  have hP : IsPerfectMapping f := hM
  exact isNormalSpace_of_isClosedMapping_surjective X Y f hP.2.1 hs hX

/-- Engelking 3.7.20. The property of being a `T₅`-space (hereditarily normal) is invariant under
perfect mappings. -/
theorem t5Space_isInvariantOf_perfectMapping :
    IsInvariantOf (IsT5Space : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM _ hs hX
  have hP : IsPerfectMapping f := hM
  exact isHereditarilyNormal_of_isClosedMapping_surjective X Y f hP.2.1 hs hX

/-- Engelking 3.7.20. The property of being a `T₆`-space (perfectly normal) is invariant under
perfect mappings. -/
theorem t6Space_isInvariantOf_perfectMapping :
    IsInvariantOf (IsT6Space : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM _ hs hX
  have hP : IsPerfectMapping f := hM
  exact isPerfectlyNormal_of_isClosedMapping_surjective X Y f hP.2.1 hs hX

end Engelking

end I3_7_20

section I3_7_26

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.26. Let `P` be a topological property that is hereditary with respect to closed
subspaces and preserved when a space is multiplied by a compact space. If a Tychonoff space `X`
admits a perfect mapping into a space `Y` with `P`, then `X` has `P`. -/
theorem hasProperty_of_isPerfectMapping_to_hasProperty {P : SpaceProperty.{u}}
    (hP : IsTopologicalProperty P)
    (hHered : IsHereditaryWrtClosed P)
    (hMult : ∀ (Z : Type u) [TopologicalSpace Z], IsCompactSpace Z →
      ∀ (X : Type u) [TopologicalSpace X], P X → P (X × Z))
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (f : X → Y) (hf : IsPerfectMapping f) (hY : P Y) :
    P X := by
  -- Embed `X` into a compact space `K` (Theorem 3.2.6), and form the diagonal `x ↦ (f x, g x)`
  -- into `Y × K`. This is a closed embedding, so `X` is homeomorphic to a closed subspace of
  -- `Y × K`, which has `P` by the hypotheses.
  obtain ⟨K, hKt, hK, hE⟩ := isTychonoff_iff_exists_compact_embedding.1 hX
  obtain ⟨g, hg⟩ := hE
  obtain ⟨hT2, hKc⟩ := hK
  have : T2Space K := hT2
  have hPf : IsProperMap f := isAlmostPerfectMapping_iff_isProperMap.1 hf.isAlmostPerfectMapping
  have hfc : Continuous f := hf.continuous
  -- The graph map `x ↦ (x, g x)` is a closed embedding, since `K` is Hausdorff.
  have hG : IsClosedEmbedding (fun x : X => (x, g x)) := by
    refine ⟨isEmbedding_graph hg.continuous, ?_⟩
    convert hg.continuous.isClosed_graph using 1
    ext ⟨a, b⟩
    simp [Function.graph, eq_comm]
  -- `(f, id)` is proper, hence closed, and the diagonal factors through it.
  have hFp : IsProperMap (Prod.map f (id : K → K)) := hPf.prodMap isProperMap_id
  have hh : IsClosedMap (fun x : X => (f x, g x)) :=
    hFp.isClosedMap.comp hG.isClosedMap
  have hhc : Continuous (fun x : X => (f x, g x)) := hfc.prodMk hg.continuous
  have hhi : Function.Injective (fun x : X => (f x, g x)) := fun x y hxy =>
    hg.injective (Prod.mk.inj hxy).2
  have hCE : IsClosedEmbedding (fun x : X => (f x, g x)) :=
    IsClosedEmbedding.of_continuous_injective_isClosedMap hhc hhi hh
  -- `Y × K` has `P`, so its closed subspace `range h` has `P`, and `X` is homeomorphic to it.
  have hYK : P (Y × K) := hMult K ⟨hT2, hKc⟩ Y hY
  have hRange : P (Set.range (fun x : X => (f x, g x))) :=
    hHered (Y × K) hYK _ hCE.isClosed_range
  let e : X ≃ₜ Set.range (fun x : X => (f x, g x)) := hCE.isEmbedding.toHomeomorph
  exact hP _ X e.symm (isHomeomorphism_iff.2 e.symm.isHomeomorph) e.symm.continuous
    e.symm.surjective hRange

end Engelking

end I3_7_26

section I3_7_27

open Set Topology
namespace Engelking

universe u

/-- Index family for the diagonal: the coordinate `false` carries `Y` and the coordinate `true`
carries `Z`. The index type is `ULift Bool` so that it lives in the universe `u`. -/
private def pairFam (Y Z : Type u) (s : ULift.{u} Bool) : Type u :=
  cond s.down Z Y

private instance pairFam_top (Y Z : Type u) [TopologicalSpace Y] [TopologicalSpace Z]
    (s : ULift.{u} Bool) : TopologicalSpace (pairFam Y Z s) := by
  obtain ⟨b⟩ := s
  cases b
  · exact inferInstanceAs (TopologicalSpace Y)
  · exact inferInstanceAs (TopologicalSpace Z)

/-- The mappings `f` (into `Y`) and `g` (into `Z`) packaged as one family over `ULift Bool`. -/
private def pairMap {X Y Z : Type u} (f : X → Y) (g : X → Z) (s : ULift.{u} Bool) :
    X → pairFam Y Z s :=
  match s with
  | ⟨false⟩ => f
  | ⟨true⟩ => g

/-- Engelking 3.7.27. Let `P` be a topological property that is hereditary with respect to closed
subsets and finitely multiplicative. If a space `X` admits a one-to-one continuous map into a
Hausdorff space `Y` with `P`, and a perfect map onto a space `Z` with `P`, then `X` has `P`. -/
theorem hasProperty_of_injective_into_t2_and_perfect_image {P : SpaceProperty.{u}}
    (hP : IsTopologicalProperty P) (hHer : IsHereditaryWrtClosed P)
    (hMul : IsFinitelyMultiplicative P)
    (X Y Z : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : X → Z}
    (hf : Continuous f) (hfinj : Function.Injective f)
    (hYHaus : T2Space Y) (hYP : P Y)
    (hg : IsPerfectMapping g) (hZP : P Z) :
    P X := by
  -- The diagonal of `f` and `g` is perfect by 3.7.11, since `g` is perfect and `Y` is Hausdorff.
  have hfam : ∀ s, Continuous (pairMap f g s) := by
    intro s
    obtain ⟨b⟩ := s
    cases b
    · exact hf
    · exact hg.continuous
  have hex : ∃ s₀ : ULift.{u} Bool, IsPerfectMapping (pairMap f g s₀) ∧
      ∀ s : ULift.{u} Bool, s ≠ s₀ → T2Space (pairFam Y Z s) := by
    refine ⟨⟨true⟩, hg, ?_⟩
    intro s hs
    obtain ⟨b⟩ := s
    cases b
    · exact hYHaus
    · exact absurd rfl hs
  have hperf := isPerfectMapping_diagonalMap_of_exists_perfect hfam hex
  have hDproper : IsProperMap (diagonalMap (pairMap f g)) :=
    (isPerfectMapping_iff_isProperMap.1 hperf).2
  -- The diagonal is injective because its `false` coordinate is `f`.
  have hDinj : Function.Injective (diagonalMap (pairMap f g)) := by
    intro x x' h
    exact hfinj (congrFun h ⟨false⟩)
  have hDemb : IsClosedEmbedding (diagonalMap (pairMap f g)) :=
    IsClosedEmbedding.of_continuous_injective_isClosedMap (continuous_pi hfam) hDinj
      hDproper.isClosedMap
  -- The finite product of the spaces `Y` and `Z` has `P`.
  have hfamP : ∀ s, P (pairFam Y Z s) := by
    intro s
    obtain ⟨b⟩ := s
    cases b
    · exact hYP
    · exact hZP
  have hprod : P (∀ s, pairFam Y Z s) := hMul (ULift.{u} Bool) (pairFam Y Z) inferInstance hfamP
  -- The image of `X` is a closed subspace of this product, hence has `P`.
  have hclosed : IsClosed (Set.range (diagonalMap (pairMap f g))) := hDemb.isClosed_range
  have hPR : P (Set.range (diagonalMap (pairMap f g))) :=
    hHer (∀ s, pairFam Y Z s) hprod _ hclosed
  have hEq : Homeomorphic X (Set.range (diagonalMap (pairMap f g))) :=
    homeomorphic_iff_nonempty.2 ⟨hDemb.isEmbedding.toHomeomorph⟩
  exact (isTopologicalProperty_iff.1 hP X _ hEq).2 hPR

end Engelking

end I3_7_27

section I3_7_28

open Set Topology
namespace Engelking

universe u

/-- In a `T₁`-space whose network weight is finite, the space is finite and discrete, and its
weight is at most its network weight. A minimal network is found from the definition, then each
point is isolated and the singletons form a base contained in the network. -/
private theorem weight_le_networkWeight_of_lt_aleph0 {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : networkWeight X < Cardinal.aleph0) : weight X ≤ networkWeight X := by
  obtain ⟨𝒩, hN, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  have h' : Cardinal.mk 𝒩 < Cardinal.aleph0 := by rw [hcard]; exact h
  have hfin : Finite ↥𝒩 := Cardinal.lt_aleph0_iff_finite.1 h'
  -- a point is determined by the members of the network that contain it
  have hinj : Function.Injective
      (fun x : X => ({M : ↥𝒩 | x ∈ (M : Set X)} : Set ↥𝒩)) := by
    intro x y hxy
    by_contra hne
    obtain ⟨N, hN', hxN, hNsub⟩ :=
      hN x {y}ᶜ ⟨isOpen_compl_singleton, mem_compl_singleton_iff.2 hne⟩
    have hyN : y ∈ N := (Set.ext_iff.1 hxy ⟨N, hN'⟩).1 hxN
    exact hNsub hyN (mem_singleton y)
  have : Finite X := Finite.of_injective _ hinj
  have : DiscreteTopology X := Finite.instDiscreteTopology
  -- every singleton is a member of the network
  have hsing : ∀ x : X, ({x} : Set X) ∈ 𝒩 := fun x => by
    obtain ⟨M, hM, hxM, hMx⟩ := hN x {x} ⟨isOpen_discrete _, mem_singleton x⟩
    have : M = {x} := Set.Subset.antisymm hMx (singleton_subset_iff.2 hxM)
    exact this ▸ hM
  let B : Set (Set X) := {S | ∃ x : X, S = {x}}
  have hB : IsBase B := by
    refine isBase_iff_forall_isNbhd.2 ⟨?_, fun x V hV => ⟨{x}, ⟨x, rfl⟩, mem_singleton x,
      singleton_subset_iff.2 hV.2⟩⟩
    rintro U ⟨x, rfl⟩
    exact isOpen_discrete _
  have hsub : B ⊆ 𝒩 := by
    rintro U ⟨x, rfl⟩
    exact hsing x
  calc weight X ≤ Cardinal.mk B := weight_le_mk hB
    _ ≤ Cardinal.mk 𝒩 := Cardinal.mk_le_mk_of_subset hsub
    _ = networkWeight X := hcard

/-- Engelking 3.7.28, weight part. If the network weight of `X` is at most `m`, and a perfect
mapping `f` from `X` to a space `Y` of weight at most `m` exists, then `X` has weight at most `m`.
The existential hypothesis of the book is carried by the variables `Y` and `f`. -/
theorem weight_le_of_networkWeight_le_of_isPerfectMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {m : Cardinal.{u}} (hX : networkWeight X ≤ m) {f : X → Y}
    (hf : IsPerfectMapping f) (hY : weight Y ≤ m) :
    weight X ≤ m := by
  have : T2Space X := hf.t2Space
  rcases lt_or_ge m Cardinal.aleph0 with hfin | hinf
  · -- finite `m`: the network weight is finite, so `X` is finite and discrete
    have hnw : networkWeight X < Cardinal.aleph0 := lt_of_le_of_lt hX hfin
    exact (weight_le_networkWeight_of_lt_aleph0 hnw).trans hX
  · -- infinite `m`: apply 3.7.27 to the Hausdorff space `Y'` of 3.1.18 and the perfect map `f`
    obtain ⟨Y', instY, hT2Y', g, hg_cont, hg_inj, _, hw'⟩ :=
      exists_continuous_injective_surjective_t2Space_weight_le_networkWeight (X := X)
    have hYP : weight Y' ≤ m := hw'.trans hX
    exact hasProperty_of_injective_into_t2_and_perfect_image
      (P := fun (Z : Type u) [TopologicalSpace Z] => weight Z ≤ m)
      (isTopologicalProperty_weight_le m) (isHereditary_weight_le m).wrtClosed
      (fun S Z inst hS hZ => weight_pi_le_of_forall_weight_le hinf hZ
        ((Cardinal.lt_aleph0_of_finite S).le.trans hinf))
      X Y' Y hg_cont hg_inj hT2Y' hYP hf hY

/-- Engelking 3.7.28, character part. If the network weight of `X` is at most `m`, and a perfect
mapping `f` from `X` to a space `Y` of character at most `m` exists, then `X` has character at most
`m`. The existential hypothesis of the book is carried by the variables `Y` and `f`. -/
theorem character_le_of_networkWeight_le_of_isPerfectMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {m : Cardinal.{u}} (hX : networkWeight X ≤ m) {f : X → Y}
    (hf : IsPerfectMapping f) (hY : character Y ≤ m) :
    character X ≤ m := by
  have : T2Space X := hf.t2Space
  rcases lt_or_ge m Cardinal.aleph0 with hfin | hinf
  · -- finite `m`: the weight of `X` is at most `m`, and the character is bounded by the weight
    have hnw : networkWeight X < Cardinal.aleph0 := lt_of_le_of_lt hX hfin
    have hw : weight X ≤ m := (weight_le_networkWeight_of_lt_aleph0 hnw).trans hX
    exact character_le_iff.2 fun x => (charAt_le_weight_aux x).trans hw
  · -- infinite `m`: apply 3.7.27 to the Hausdorff space `Y'` of 3.1.18 and the perfect map `f`
    obtain ⟨Y', instY, hT2Y', g, hg_cont, hg_inj, _, hw'⟩ :=
      exists_continuous_injective_surjective_t2Space_weight_le_networkWeight (X := X)
    have hYP : character Y' ≤ m :=
      character_le_iff.2 fun x => (charAt_le_weight_aux x).trans (hw'.trans hX)
    exact hasProperty_of_injective_into_t2_and_perfect_image
      (P := fun (Z : Type u) [TopologicalSpace Z] => character Z ≤ m)
      (isTopologicalProperty_character_le m) (isHereditary_character_le m).wrtClosed
      (fun S Z inst hS hZ => character_pi_le_of_forall_character_le hinf hZ
        ((Cardinal.lt_aleph0_of_finite S).le.trans hinf))
      X Y' Y hg_cont hg_inj hT2Y' hYP hf hY

end Engelking

end I3_7_28

section I3_7_D_almost_perfect_validity

open Set Topology
namespace Engelking

universe u

/-! Helpers. `Two` is a two-point set carrying the indiscrete topology. It is not `T2`, and its
only open sets are `∅` and the whole space; these facts drive the two counterexamples. -/

private def Two : Type u := ULift.{u} Bool

private def Two.tt : Two := ULift.up true

private def Two.ff : Two := ULift.up false

private local instance : TopologicalSpace Two.{u} := ⊤

private local instance : IndiscreteTopology Two.{u} := ⟨rfl⟩

private local instance : Finite Two.{u} := inferInstanceAs (Finite (ULift.{u} Bool))

private local instance : DecidableEq Two.{u} := inferInstanceAs (DecidableEq (ULift.{u} Bool))

private theorem two_tt_ne_ff : Two.tt ≠ Two.ff := by decide

private theorem two_isOpen_eq {U : Set Two} (hU : IsOpen U) {x : Two} (hx : x ∈ U) : U = univ := by
  rcases (IndiscreteTopology.isOpen_iff U).1 hU with h | h
  · subst h
    exact absurd hx (Set.notMem_empty x)
  · exact h

private theorem not_t2_two : ¬ T2Space Two := by
  intro h
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation two_tt_ne_ff
  have hU' : U = univ := two_isOpen_eq hU hxU
  have hV' : V = univ := two_isOpen_eq hV hyV
  have hxV : Two.tt ∈ V := by rw [hV']; exact mem_univ _
  exact Set.disjoint_left.1 hUV hxU hxV

private theorem not_isClosed_singleton_two : ¬ IsClosed ({Two.tt} : Set Two) := by
  intro h
  have ho : IsOpen ({Two.tt}ᶜ : Set Two) := isOpen_compl_iff.2 h
  have hff : Two.ff ∈ ({Two.tt}ᶜ : Set Two) := fun hm => two_tt_ne_ff (Set.mem_singleton_iff.1 hm).symm
  have heq := two_isOpen_eq ho hff
  have htt : Two.tt ∈ ({Two.tt}ᶜ : Set Two) := by rw [heq]; exact mem_univ _
  exact htt (Set.mem_singleton _)

/-- Helper for 3.7.D.almost-perfect-validity: a map from a finite cover by sets `A i` whose
restrictions are almost perfect, and which is continuous, is almost perfect. -/
private theorem isAlmostPerfectMapping_of_cover_pieces {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (k : ℕ) (A : Fin k → Set X) (hcover : ⋃ i, A i = univ)
    (fi : ∀ i : Fin k, A i → Y) (f : X → Y) (hf : ∀ (i : Fin k) (a : A i), f a.1 = fi i a)
    (hfc : Continuous f) (hfi : ∀ i : Fin k, IsAlmostPerfectMapping (fi i)) :
    IsAlmostPerfectMapping f := by
  have hmem : ∀ x : X, ∃ i, x ∈ A i := fun x => by
    have : x ∈ ⋃ i, A i := by rw [hcover]; exact mem_univ x
    exact mem_iUnion.1 this
  refine ⟨⟨hfc, ?_⟩, ?_⟩
  · intro C hC
    have himg : f '' C = ⋃ i, fi i '' (Subtype.val ⁻¹' C) := by
      ext y
      constructor
      · rintro ⟨x, hxC, rfl⟩
        obtain ⟨i, hi⟩ := hmem x
        refine mem_iUnion.2 ⟨i, ⟨⟨x, hi⟩, hxC, ?_⟩⟩
        exact (hf i ⟨x, hi⟩).symm
      · intro hy
        obtain ⟨i, a, ha, rfl⟩ := mem_iUnion.1 hy
        exact ⟨a.1, ha, hf i a⟩
    rw [himg]
    exact isClosed_iUnion_of_finite fun i => (hfi i).1.2 _ (hC.preimage continuous_subtypeVal)
  · intro y
    have hset : f ⁻¹' {y} = ⋃ i, Subtype.val '' (fi i ⁻¹' {y}) := by
      ext x
      constructor
      · intro hx
        have hx' : f x = y := hx
        obtain ⟨i, hi⟩ := hmem x
        refine mem_iUnion.2 ⟨i, ⟨⟨x, hi⟩, ?_, rfl⟩⟩
        exact Set.mem_singleton_iff.2 ((hf i ⟨x, hi⟩).symm.trans hx')
      · intro hx
        obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
        show f p.1 = y
        rw [hf i p]
        exact hp
    rw [hset]
    exact isCompact_iUnion fun i => ((hfi i).2 y).image continuous_subtypeVal

/-- Engelking 3.7.D.almost-perfect-validity. Almost perfect mappings are closed with quasi-compact
fibres. Under the replacements "perfect" to "almost perfect", "compact" to "quasi-compact" and
"Hausdorff space" to "topological space", the projection of a product with a quasi-compact factor
is almost perfect (the almost perfect analogue of 3.7.1). -/
theorem isAlmostPerfectMapping_prod_snd_of_compactSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace X] :
    IsAlmostPerfectMapping (Prod.snd : X × Y → Y) :=
  isAlmostPerfectMapping_iff_isProperMap.2 isProperMap_snd_of_compactSpace

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.2: an almost perfect
mapping pulls back quasi-compact subsets to quasi-compact subsets. -/
theorem isCompact_preimage_of_isAlmostPerfectMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsAlmostPerfectMapping f) (Z : Set Y) (hZ : IsCompact Z) :
    IsCompact (f ⁻¹' Z) :=
  (isAlmostPerfectMapping_iff_isProperMap.1 hf).isCompact_preimage hZ

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.3: a composition of
two almost perfect mappings is almost perfect. -/
theorem isAlmostPerfectMapping_comp {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] {f : X → Y} {g : Y → Z} (hf : IsAlmostPerfectMapping f)
    (hg : IsAlmostPerfectMapping g) : IsAlmostPerfectMapping (g ∘ f) :=
  isAlmostPerfectMapping_iff_isProperMap.2
    ((isAlmostPerfectMapping_iff_isProperMap.1 hg).comp (isAlmostPerfectMapping_iff_isProperMap.1 hf))

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.5: if `f` and `g`
are continuous, the target `Y` of `f` is Hausdorff, and `g ∘ f` is almost perfect, then `f` and the
restriction of `g` to `f(X)` are almost perfect. The Hausdorff hypothesis on `Y` is kept. -/
theorem isAlmostPerfectMapping_of_comp_of_t2 {X Y Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Y] {f : X → Y} {g : Y → Z}
    (hf : Continuous f) (hg : Continuous g) (hgf : IsAlmostPerfectMapping (g ∘ f)) :
    IsAlmostPerfectMapping f ∧ IsAlmostPerfectMapping (fun y : Set.range f => g y.1) := by
  have hgf' := isAlmostPerfectMapping_iff_isProperMap.1 hgf
  have hfp : IsProperMap f := isProperMap_of_comp_of_t2 hf hg hgf'
  refine ⟨isAlmostPerfectMapping_iff_isProperMap.2 hfp, ?_⟩
  have hr : Continuous (Set.rangeFactorization f) := hf.subtype_mk _
  exact isAlmostPerfectMapping_iff_isProperMap.2
    (isProperMap_of_comp_of_surj hr (hg.comp continuous_subtypeVal) hgf'
      Set.rangeFactorization_surjective)

/-- Engelking 3.7.D.almost-perfect-validity (the essentiality remark for 3.7.5). Without the
Hausdorff hypothesis on the target, the conclusion of 3.7.5 fails for almost perfect mappings: there
are continuous `f` and `g`, with `g ∘ f` almost perfect and `Y` not Hausdorff, such that `f` or the
restriction of `g` to `f(X)` is not almost perfect. The counterexample is the one referred to by
Exercise 3.7.A(b). -/
theorem exists_not_t2_counterexample_of_comp :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z), Continuous f ∧ Continuous g ∧ IsAlmostPerfectMapping (g ∘ f) ∧
        ¬ T2Space Y ∧
        ¬ (IsAlmostPerfectMapping f ∧ IsAlmostPerfectMapping (fun y : Set.range f => g y.1)) := by
  refine ⟨PUnit.{u+1}, Two, PUnit.{u+1}, inferInstance, inferInstance, inferInstance,
    fun _ => Two.tt, fun _ => PUnit.unit, continuous_const, continuous_const, ?_, not_t2_two, ?_⟩
  · refine ⟨⟨continuous_const, fun A _ => isClosed_discrete _⟩, fun y => (Set.toFinite _).isCompact⟩
  · rintro ⟨hf', _⟩
    have hcl : IsClosed ((fun _ : PUnit.{u+1} => Two.tt) '' univ) := hf'.1.2 univ isClosed_univ
    rw [Set.image_univ, Set.range_const] at hcl
    exact not_isClosed_singleton_two hcl

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.6, first part: the
restriction of an almost perfect mapping to a closed subset is almost perfect. -/
theorem isAlmostPerfectMapping_restrict_closed {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsAlmostPerfectMapping f) (A : Set X) (hA : IsClosed A) :
    IsAlmostPerfectMapping (fun a : A => f a.1) :=
  isAlmostPerfectMapping_iff_isProperMap.2
    ((isAlmostPerfectMapping_iff_isProperMap.1 hf).restrict hA)

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.6, second part: the
restriction of an almost perfect mapping `f` to `f⁻¹(B)`, with codomain `B`, is almost perfect for
every subset `B` of the target. -/
theorem isAlmostPerfectMapping_restrict_preimage {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsAlmostPerfectMapping f) (B : Set Y) :
    IsAlmostPerfectMapping (fun x : f ⁻¹' B => (⟨f x.1, x.2⟩ : B)) := by
  refine ⟨isClosedMapping_restrict_preimage_of_isClosedMapping hf.1 B, fun y => ?_⟩
  have hK : IsCompact (f ⁻¹' {y.1}) := hf.2 y.1
  have hsub : f ⁻¹' {y.1} ⊆ f ⁻¹' B := fun x hx => by
    have hfx : f x = y.1 := hx
    show f x ∈ B
    rw [hfx]
    exact y.2
  have hfib : (fun x : f ⁻¹' B => (⟨f x.1, x.2⟩ : B)) ⁻¹' {y} = Subtype.val ⁻¹' (f ⁻¹' {y.1}) := by
    ext x
    exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩
  rw [hfib]
  refine (Topology.IsEmbedding.subtypeVal.isCompact_iff).2 ?_
  rw [Subtype.image_preimage_coe, inter_eq_right.2 hsub]
  exact hK

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.7: for a finite
cover of a topological space by sets `A i`, with compatible almost perfect pieces `fi i` and a
continuous combination `f`, the combination is almost perfect. -/
theorem isAlmostPerfectMapping_combination_of_finite_cover {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (k : ℕ) (A : Fin k → Set X) (hcover : ⋃ i, A i = univ)
    (fi : ∀ i : Fin k, A i → Y)
    (hcompat : ∀ (i j : Fin k) (x : X) (hi : x ∈ A i) (hj : x ∈ A j),
      fi i ⟨x, hi⟩ = fi j ⟨x, hj⟩)
    (f : X → Y) (hf : ∀ (i : Fin k) (a : A i), f a.1 = fi i a) (hfc : Continuous f)
    (hfi : ∀ i : Fin k, IsAlmostPerfectMapping (fi i)) :
    IsAlmostPerfectMapping f := by
  -- compatibility is automatic here: the pieces agree with `f` on their domains
  have _hc := hcompat
  exact isAlmostPerfectMapping_of_cover_pieces k A hcover fi f hf hfc hfi

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.8: for a finite
closed cover or a finite open cover of a topological space, with compatible almost perfect pieces,
the combination (which need not be assumed continuous) is almost perfect. -/
theorem isAlmostPerfectMapping_combination_of_closed_or_open_cover {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (k : ℕ) (A : Fin k → Set X)
    (hcover : ⋃ i, A i = univ) (hco : (∀ i : Fin k, IsClosed (A i)) ∨ (∀ i : Fin k, IsOpen (A i)))
    (fi : ∀ i : Fin k, A i → Y)
    (hcompat : ∀ (i j : Fin k) (x : X) (hi : x ∈ A i) (hj : x ∈ A j),
      fi i ⟨x, hi⟩ = fi j ⟨x, hj⟩)
    (f : X → Y) (hf : ∀ (i : Fin k) (a : A i), f a.1 = fi i a)
    (hfi : ∀ i : Fin k, IsAlmostPerfectMapping (fi i)) :
    IsAlmostPerfectMapping f := by
  have _hc := hcompat
  have hloc : ∀ i : Fin k, ContinuousOn f (A i) := fun i => by
    rw [continuousOn_iff_continuous_domRestrict]
    have : (A i).domRestrict f = fi i := funext fun a => hf i a
    rw [this]
    exact (hfi i).1.1
  have hcont : Continuous f := by
    rcases hco with hcl | hop
    · exact (locallyFinite_of_finite A).continuous hcover hcl hloc
    · exact continuous_of_continuousOn_iUnion_of_isOpen hloc hop hcover
  exact isAlmostPerfectMapping_of_cover_pieces k A hcover fi f hf hcont hfi

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.9: a Cartesian
product of mappings `f s : X s → Y s`, where every `X s` is nonempty, is almost perfect if and only
if every factor `f s` is almost perfect. -/
theorem isAlmostPerfectMapping_piMap_iff {S : Type u} (X Y : S → Type u)
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X s → Y s)
    (hX : ∀ s, Nonempty (X s)) :
    IsAlmostPerfectMapping (fun x : (∀ s, X s) => fun s => f s (x s)) ↔
      ∀ s, IsAlmostPerfectMapping (f s) := by
  classical
  constructor
  · intro hP s
    -- base point `x0` and its image `d`; the product is `P`
    let x0 : ∀ t, X t := fun t => Classical.choice (hX t)
    let d : ∀ t, Y t := fun t => f t (x0 t)
    have hPc : Continuous (fun x : (∀ t, X t) => fun t => f t (x t)) := hP.1.1
    have hPcl : ∀ A : Set (∀ t, X t), IsClosed A →
        IsClosed ((fun x : (∀ t, X t) => fun t => f t (x t)) '' A) := hP.1.2
    -- the copy of `X s` through `x0`, and the copy of `Y s` through `d`
    have hι : Continuous (fun a : X s => Function.update x0 s a) :=
      (continuous_const (y := x0)).update s continuous_id
    have hη : Continuous (fun b : Y s => Function.update d s b) :=
      (continuous_const (y := d)).update s continuous_id
    have hsq : ∀ a : X s, (fun x : (∀ t, X t) => fun t => f t (x t)) (Function.update x0 s a) =
        Function.update d s (f s a) := by
      intro a
      funext t
      by_cases ht : t = s
      · subst ht
        simp
      · simp [Function.update_of_ne ht, d]
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · -- continuity of `f s`
      have hEval : f s = (fun y : ∀ t, Y t => y s) ∘
          (fun x : (∀ t, X t) => fun t => f t (x t)) ∘ (fun a : X s => Function.update x0 s a) := by
        funext a
        simp
      rw [hEval]
      exact (continuous_apply s).comp (hPc.comp hι)
    · -- closedness: `f s '' C` is the preimage of the closed set `P '' W` under `η`
      intro C hC
      have hW : IsClosed ((fun x : (∀ t, X t) => x s) ⁻¹' C) := hC.preimage (continuous_apply s)
      have hPW := hPcl _ hW
      have heq : f s '' C = (fun b : Y s => Function.update d s b) ⁻¹'
          ((fun x : (∀ t, X t) => fun t => f t (x t)) '' ((fun x : (∀ t, X t) => x s) ⁻¹' C)) := by
        ext y
        constructor
        · rintro ⟨a, ha, rfl⟩
          refine ⟨Function.update x0 s a, ?_, ?_⟩
          · show Function.update x0 s a s ∈ C
            rw [Function.update_self]
            exact ha
          · exact hsq a
        · intro hy
          obtain ⟨w, hw, hwe⟩ := hy
          refine ⟨w s, hw, ?_⟩
          have := congrFun hwe s
          simpa using this
      rw [heq]
      exact hPW.preimage hη
    · -- fibres: `f s ⁻¹' {y}` is the image of the compact fibre of `P` over `update d s y`
      intro y
      have hK : IsCompact ((fun x : (∀ t, X t) => fun t => f t (x t)) ⁻¹'
          {Function.update d s y}) := (isAlmostPerfectMapping_iff_isProperMap.1 hP).isCompact_preimage
            (isCompact_singleton)
      have heq : f s ⁻¹' {y} = (fun x : (∀ t, X t) => x s) ''
          ((fun x : (∀ t, X t) => fun t => f t (x t)) ⁻¹' {Function.update d s y}) := by
        ext a
        constructor
        · intro ha
          have ha' : f s a = y := ha
          refine ⟨Function.update x0 s a, ?_, by simp⟩
          show (fun x : (∀ t, X t) => fun t => f t (x t)) (Function.update x0 s a) =
            Function.update d s y
          rw [hsq a, ha']
        · rintro ⟨w, hw, rfl⟩
          have hw' : (fun x : (∀ t, X t) => fun t => f t (x t)) w = Function.update d s y := hw
          have := congrFun hw' s
          simpa using this
      rw [heq]
      exact hK.image (continuous_apply s)
  · intro h
    exact isAlmostPerfectMapping_iff_isProperMap.2
      (IsProperMap.pi_map fun s => isAlmostPerfectMapping_iff_isProperMap.1 (h s))

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.11: if the family
`f s : X → Y s` consists of continuous maps, one of them `f s0` is almost perfect, and the targets
`Y s` for `s ≠ s0` are Hausdorff, then the diagonal of the family is almost perfect. The Hausdorff
hypothesis on the targets is kept. -/
theorem isAlmostPerfectMapping_diagonal {S : Type u} {X : Type u} [TopologicalSpace X]
    (Y : S → Type u) [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X → Y s)
    (hf : ∀ s, Continuous (f s)) (s0 : S) (hs0 : IsAlmostPerfectMapping (f s0))
    (hY : ∀ s, s ≠ s0 → T2Space (Y s)) :
    IsAlmostPerfectMapping (fun x : X => fun s => f s x) := by
  classical
  have hPP : IsProperMap (f s0) := isAlmostPerfectMapping_iff_isProperMap.1 hs0
  have hYT2 : ∀ s : {s // s ≠ s0}, T2Space (Y s.1) := fun s => hY s.1 s.2
  have : T2Space (∀ s : {s // s ≠ s0}, Y s.1) := inferInstance
  let g : X → (∀ s : {s // s ≠ s0}, Y s.1) := fun x s => f s.1 x
  have hg : Continuous g := continuous_pi fun s => hf s.1
  -- `x ↦ (x, g x)` is a closed embedding, since its target is Hausdorff.
  have hP : IsClosedEmbedding (fun x : X => (x, g x)) := by
    refine ⟨isEmbedding_graph hg, ?_⟩
    convert hg.isClosed_graph using 1
    ext ⟨a, b⟩
    simp [Function.graph, eq_comm]
  have hQ : IsProperMap (Prod.map (f s0) (id : (∀ s : {s // s ≠ s0}, Y s.1) → _)) :=
    hPP.prodMap isProperMap_id
  let e := Homeomorph.piSplitAt s0 Y
  have hF : diagonalMap f = e.symm ∘ (Prod.map (f s0) id ∘ fun x : X => (x, g x)) := by
    funext x
    ext s
    by_cases hs : s = s0
    · subst hs
      simp [diagonalMap, e, g]
    · simp [diagonalMap, e, g, hs]
  have hproper : IsProperMap (diagonalMap f) := by
    rw [hF]
    exact e.symm.isProperMap.comp (hQ.comp hP.isProperMap)
  exact isAlmostPerfectMapping_iff_isProperMap.2 hproper

/-- Engelking 3.7.D.almost-perfect-validity (the essentiality remark for 3.7.11). Without the
Hausdorff hypothesis on the targets `Y s` for `s ≠ s0`, the diagonal of a family as in 3.7.11 need
not be almost perfect. The counterexample is the one referred to by Exercise 3.7.A(b). -/
theorem exists_not_t2_counterexample_of_diagonal :
    ∃ (S : Type u) (X : Type u) (Y : S → Type u) (_ : TopologicalSpace X)
      (_ : ∀ s, TopologicalSpace (Y s)) (f : ∀ s, X → Y s) (s0 : S),
      (∀ s, Continuous (f s)) ∧ IsAlmostPerfectMapping (f s0) ∧
        ¬ (∀ s, s ≠ s0 → T2Space (Y s)) ∧
        ¬ IsAlmostPerfectMapping (fun x : X => fun s => f s x) := by
  refine ⟨Two, Two, fun _ => Two, inferInstance, fun _ => inferInstance, fun _ => id,
    Two.tt, fun _ => continuous_id, ?_, ?_, ?_⟩
  · exact ⟨⟨continuous_id, fun A hA => by simpa using hA⟩, fun y => (Set.toFinite _).isCompact⟩
  · intro h
    exact not_t2_two (h Two.ff two_tt_ne_ff.symm)
  · rintro hD
    have hcl : IsClosed ((fun x : Two => fun s : Two => x) '' univ) := hD.1.2 univ isClosed_univ
    rw [Set.image_univ] at hcl
    have ho : IsOpen ((Set.range (fun x : Two => fun s : Two => x))ᶜ) := isOpen_compl_iff.2 hcl
    have hcases := (IndiscreteTopology.isOpen_iff _).1 ho
    have hmem : (fun s : Two => Two.tt) ∈ Set.range (fun x : Two => fun s : Two => x) :=
      ⟨Two.tt, rfl⟩
    have hnot : (fun s : Two => s) ∉ Set.range (fun x : Two => fun s : Two => x) := by
      rintro ⟨x, hx⟩
      have h1 : x = Two.tt := congrFun hx Two.tt
      have h2 : x = Two.ff := congrFun hx Two.ff
      exact two_tt_ne_ff (h1.symm.trans h2)
    rcases hcases with h | h
    · have hp : (fun s : Two => s) ∈ (Set.range (fun x : Two => fun s : Two => x))ᶜ := hnot
      rw [h] at hp
      exact hp
    · have hm : (fun s : Two => Two.tt) ∈ (Set.range (fun x : Two => fun s : Two => x))ᶜ := by
        rw [h]; exact mem_univ _
      exact hm hmem

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.14: for a
continuous map `f : X → Z` on a topological space `X`, the following are equivalent: `f` is almost
perfect; for every topological space `Y` the product `f × id_Y` is almost perfect; for every
topological space `Y` the product `f × id_Y` is closed. -/
theorem tfae_isAlmostPerfectMapping_prodMap_id {X Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Z] (f : X → Z) (hf : Continuous f) :
    List.TFAE
      [ IsAlmostPerfectMapping f,
        ∀ (Y : Type u) [TopologicalSpace Y],
          IsAlmostPerfectMapping (fun p : X × Y => (f p.1, p.2)),
        ∀ (Y : Type u) [TopologicalSpace Y],
          IsClosedMapping (fun p : X × Y => (f p.1, p.2)) ] := by
  tfae_have 1 → 2 := fun h Y _ =>
    isAlmostPerfectMapping_iff_isProperMap.2
      ((isAlmostPerfectMapping_iff_isProperMap.1 h).prodMap isProperMap_id)
  tfae_have 2 → 3 := fun h Y _ => (h Y).1
  tfae_have 3 → 1 := fun h => by
    have hp : IsProperMap f := isProperMap_iff_isClosedMap_ultrafilter.2 ⟨hf, (h (Ultrafilter X)).2⟩
    exact isAlmostPerfectMapping_iff_isProperMap.2 hp
  tfae_finish

end Engelking

end I3_7_D_almost_perfect_validity

section I3_7_D_compactness_kspace_invariant

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.compactness-kspace-invariant. Compactness is an invariant of perfect mappings:
if `f : X → Y` is a perfect mapping onto `Y` and `X` is compact, then `Y` is compact. (The book
obtains this from its results 3.7.20 and 3.1.10; the proof is left to a later stage.) -/
theorem isCompactSpace_isInvariantOf_perfectMapping :
    IsInvariantOf (IsCompactSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM hc hs hX
  have hP : IsPerfectMapping f := hM
  -- The target is Hausdorff by 3.7.20, so the compactness result 3.1.10 applies.
  have : T2Space Y := t2Space_isInvariantOf_perfectMapping X Y f hM hc hs hP.t2Space
  exact isCompactSpace_of_continuous_surjective_image hX f hc hs

/-- Engelking 3.7.D.compactness-kspace-invariant. Being a k-space is an invariant of perfect
mappings: if `f : X → Y` is a perfect mapping onto `Y` and `X` is a k-space, then `Y` is a k-space.
(The book obtains this from its results 3.7.20 and 3.3.23; the proof is left to a later stage.) -/
theorem isKSpace_isInvariantOf_perfectMapping :
    IsInvariantOf (IsKSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM hc hs hX
  have hP : IsPerfectMapping f := hM
  -- A closed continuous surjection is a quotient mapping, and the target is Hausdorff by 3.7.20.
  have : T2Space Y := t2Space_isInvariantOf_perfectMapping X Y f hM hc hs hP.t2Space
  have hcl : IsClosedMap f := (isClosedMapping_iff.1 hP.2.1).2
  exact isKSpace_of_quotient_image_of_isKSpace hX f
    (isQuotientMapping_iff.2 ⟨hc, hcl.isQuotientMap hc hs⟩)

end Engelking

end I3_7_D_compactness_kspace_invariant

section I3_7_D_perfect_classes

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.perfect-classes. The class of regular spaces is a perfect class: the property
`IsRegularSpace` is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isRegularSpace :
    IsPerfectProperty (IsRegularSpace : SpaceProperty.{u}) :=
  ⟨t3Space_isInvariantOf_perfectMapping, isInverseInvariantOf_isRegularSpace_perfectMapping⟩

/-- Engelking 3.7.D.perfect-classes. The class of compact spaces is a perfect class: the property
`IsCompactSpace` is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isCompactSpace :
    IsPerfectProperty (IsCompactSpace : SpaceProperty.{u}) :=
  ⟨isCompactSpace_isInvariantOf_perfectMapping, isInverseInvariantOf_isCompactSpace_perfectMapping⟩

/-- Engelking 3.7.D.perfect-classes. The class of locally compact spaces is a perfect class: the
property `IsLocallyCompactSpace` is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isLocallyCompactSpace :
    IsPerfectProperty (IsLocallyCompactSpace : SpaceProperty.{u}) :=
  ⟨isLocallyCompactSpace_isInvariantOf_perfectMapping,
    isInverseInvariantOf_isLocallyCompactSpace_perfectMapping⟩

/-- Engelking 3.7.D.perfect-classes. The class of k-spaces is a perfect class: the property
`IsKSpace` is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isKSpace :
    IsPerfectProperty (IsKSpace : SpaceProperty.{u}) :=
  ⟨isKSpace_isInvariantOf_perfectMapping, fun _ _ _ _ f hM _ hs hY =>
    isKSpace_of_isPerfectMapping_surjective (hM : IsPerfectMapping f) hs hY⟩

end Engelking

end I3_7_D_perfect_classes

section I3_7_D_tychonoff_essential

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.tychonoff-essential: the Tychonoff property is hereditary with respect to closed
subsets: every closed subspace of a Tychonoff space is Tychonoff. -/
theorem isHereditaryWrtClosed_isTychonoff :
    IsHereditaryWrtClosed (fun (X : Type u) [TopologicalSpace X] => IsTychonoff X) := by
  intro X _ hX M _
  -- A subspace of a completely regular space is completely regular, and `T1` passes to subspaces.
  rw [isTychonoff_iff] at hX ⊢
  obtain ⟨_, _⟩ := hX
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.7.D.tychonoff-essential: the Tychonoff property is invariant under Cartesian
multiplication by a compact space: if `K` is compact and `Y` is Tychonoff, then `K × Y` is Tychonoff. -/
theorem isTychonoff_prod_of_isCompactSpace (K Y : Type u) [TopologicalSpace K] [TopologicalSpace Y]
    (hK : IsCompactSpace K) (hY : IsTychonoff Y) :
    IsTychonoff (K × Y) := by
  obtain ⟨hT2, hKc⟩ := hK
  rw [isTychonoff_iff] at hY ⊢
  obtain ⟨hY1, hYr⟩ := hY
  have : T2Space K := hT2
  have : CompactSpace K := hKc
  have : T1Space Y := hY1
  have : CompletelyRegularSpace Y := hYr
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.7.D.tychonoff-essential: the Tychonoff property is not an inverse invariant of perfect
mappings. That is, there is a perfect mapping onto a Tychonoff space whose domain is not Tychonoff. The book gives
no argument here. It cites the counterexample elsewhere (Problem 3.12.20(e), Example 5.1.40), so it is the `Cited`
hypothesis of 3.7.D.separation-axioms-not-inverse (D4). -/
theorem not_isInverseInvariantOf_isTychonoff_perfectMappingClass
    (h : Cited.tychonoff_not_inverse_invariant_of_perfect.{u}) :
    ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsTychonoff X) perfectMappingClass :=
  h

end Engelking

end I3_7_D_tychonoff_essential

section I3_8_9

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.9. The class of Lindelöf spaces is a perfect property: the property `IsLindelofSpace`
is both an invariant and an inverse invariant of perfect mappings. -/
theorem isPerfectProperty_isLindelofSpace :
    IsPerfectProperty (IsLindelofSpace : SpaceProperty.{u}) := by
  unfold IsPerfectProperty
  refine ⟨?_, ?_⟩
  · -- Invariance: the image of a Lindelöf space under a perfect map is Lindelöf (3.8.7),
    -- and regularity passes to the image (3.7.20).
    intro X Y _ _ f hM hc hs hX
    have hP : IsPerfectMapping f := hM
    have hXr : IsRegularSpace X := hX.1
    have hYr : IsRegularSpace Y := t3Space_isInvariantOf_perfectMapping X Y f hM hc hs hXr
    exact isLindelofSpace_of_continuous_surjection_onto_regular f hc hs hX hYr
  · -- Inverse invariance: regularity lifts by 3.7.23, and the Lindelöf property lifts by 3.8.8,
    -- since every fibre of a perfect map is compact.
    intro X Y _ _ f hM hc hs hY
    have hP : IsPerfectMapping f := hM
    obtain ⟨hT2, hcl, hfib⟩ := hP
    have hYr : IsRegularSpace Y := hY.1
    have hXr : IsRegularSpace X := isInverseInvariantOf_isRegularSpace_perfectMapping X Y f hM hc hs hYr
    have hYL : LindelofSpace Y := (isLindelofSpace_iff_mathlib.mp hY).2
    have hY3 : T3Space Y := isRegularSpace_iff_t3Space.mp hYr
    have hZ : IsLindelofSpace ↥(univ : Set Y) :=
      isLindelofSpace_iff_mathlib.mpr ⟨inferInstance, isLindelof_iff_lindelofSpace.mp (isLindelof_univ_iff.mpr hYL)⟩
    have hfibres : ∀ y : Y, IsLindelofSpace ↥(f ⁻¹' {y}) := by
      intro y
      have hc' : CompactSpace ↥(f ⁻¹' {y}) := isCompact_iff_compactSpace.mp (hfib y)
      exact isLindelofSpace_iff_mathlib.mpr ⟨inferInstance, inferInstance⟩
    have hmain := isLindelofSpace_preimage_of_isClosedMapping f hcl hXr hfibres univ hZ
    have hXL : LindelofSpace ↥(f ⁻¹' (univ : Set Y)) := (isLindelofSpace_iff_mathlib.mp hmain).2
    have h1 : IsLindelof (f ⁻¹' (univ : Set Y)) := isLindelof_iff_lindelofSpace.mpr hXL
    rw [Set.preimage_univ] at h1
    exact isLindelofSpace_iff_mathlib.mpr ⟨isRegularSpace_iff_t3Space.mp hXr, isLindelof_univ_iff.mp h1⟩

end Engelking

end I3_8_9

section I3_8_10

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.10. The product of a Lindelöf space and a compact space is a Lindelöf space.
The product carries the ordinary product topology. -/
theorem isLindelofSpace_prod_of_isLindelofSpace_of_isCompactSpace {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsLindelofSpace X) (hY : IsCompactSpace Y) :
    IsLindelofSpace (X × Y) := by
  -- The book's route: project onto the Lindelöf factor `X` along the compact factor `Y`, then use
  -- the closed-mapping lemma 3.8.8 with `Z = X`.
  obtain ⟨hXT3, hXL⟩ := isLindelofSpace_iff_mathlib.mp hX
  have hYcs : CompactSpace Y := hY.2
  have : T2Space Y := hY.1
  -- `Y` is compact and Hausdorff, hence regular, so `X × Y` is regular.
  have : T3Space X := hXT3
  have hPT3 : T3Space (X × Y) := inferInstance
  have hPreg : IsRegularSpace (X × Y) := isRegularSpace_iff_t3Space.mpr hPT3
  -- The projection onto `X` is closed, since `Y` is compact.
  have hcl : IsClosedMapping (Prod.fst : X × Y → X) :=
    ⟨continuous_fst, isClosedMap_fst_of_compactSpace⟩
  -- Every fibre `{x} × Y` is compact, hence Lindelöf.
  have hfibres : ∀ x : X, IsLindelofSpace ↥((Prod.fst : X × Y → X) ⁻¹' {x}) := by
    intro x
    have hset : (Prod.fst : X × Y → X) ⁻¹' {x} = {x} ×ˢ (univ : Set Y) := by
      ext p
      simp
    have hc : IsCompact ((Prod.fst : X × Y → X) ⁻¹' {x}) := by
      rw [hset]
      exact isCompact_singleton.prod isCompact_univ
    have hcS : CompactSpace ↥((Prod.fst : X × Y → X) ⁻¹' {x}) := isCompact_iff_compactSpace.mp hc
    exact isLindelofSpace_iff_mathlib.mpr ⟨inferInstance, inferInstance⟩
  -- The whole space `X` is Lindelöf as a subspace of itself.
  have hZ : IsLindelofSpace ↥(univ : Set X) :=
    isLindelofSpace_iff_mathlib.mpr ⟨inferInstance, isLindelof_iff_lindelofSpace.mp (isLindelof_univ_iff.mpr hXL)⟩
  -- Apply 3.8.8 with `Z = univ`.
  have hmain := isLindelofSpace_preimage_of_isClosedMapping Prod.fst hcl hPreg hfibres univ hZ
  rw [Set.preimage_univ] at hmain
  have h1 : IsLindelof (univ : Set (X × Y)) := isLindelof_iff_lindelofSpace.mpr (isLindelofSpace_iff_mathlib.mp hmain).2
  exact isLindelofSpace_iff_mathlib.mpr ⟨hPT3, isLindelof_univ_iff.mp h1⟩

end Engelking

end I3_8_10

section I3_8_15

open Set Topology
namespace Engelking

/-- Engelking 3.8.15. The product of the Sorgenfrey line with itself is not a normal space.
The product carries the ordinary product topology of the named Sorgenfrey topology. -/
theorem not_isNormalSpace_sorgenfreyLine_prod :
    ¬ IsNormalSpace (SorgenfreyLine × SorgenfreyLine) :=
  sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace

/-- Engelking 3.8.15 (proof remark). The Cartesian product of two Lindelöf spaces need not be a
Lindelöf space: the property is not preserved by products in general. Stated for spaces in
universe `0`, where the Sorgenfrey line lives. -/
theorem not_forall_isLindelofSpace_prod :
    ¬ ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      IsLindelofSpace X → IsLindelofSpace Y → IsLindelofSpace (X × Y) := by
  intro h
  -- Take two copies of the Lindelöf Sorgenfrey line. If their product were Lindelöf it would be
  -- normal by 3.8.2, contradicting the previous theorem.
  have hL : IsLindelofSpace (SorgenfreyLine × SorgenfreyLine) :=
    h SorgenfreyLine SorgenfreyLine isLindelofSpace_sorgenfreyLine isLindelofSpace_sorgenfreyLine
  exact not_isNormalSpace_sorgenfreyLine_prod (isNormalSpace_of_isLindelofSpace _ hL)

end Engelking

end I3_8_15

section I3_8_D_lindelof_not_k_space

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.lindelof-not-k-space (helper, LOCAL DEF): the natural numbers with their
discrete topology are a Tychonoff space, so the Čech–Stone compactification of `ℕ` is available. -/
theorem isTychonoff_nat : IsTychonoff ℕ :=
  isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Local shorthand for the Čech–Stone compactification of `ℕ`. -/
local notation "KN" => betaCompactification ℕ isTychonoff_nat

open scoped Classical in
/-- Every subset of `ℕ` is the pullback of a continuous `Bool`-valued function on `βℕ` through
the embedding `c`. -/
private theorem bool_extension (D : Set ℕ) :
    ∃ g : (KN).Y → Bool, Continuous g ∧ ∀ m : ℕ, g ((KN).c m) = decide (m ∈ D) := by
  have hf : Continuous (fun m : ℕ => decide (m ∈ D)) := _root_.continuous_of_discreteTopology
  exact ⟨stoneCechExtend hf, continuous_stoneCechExtend hf,
    fun m => congrFun (stoneCechExtend_extends hf) m⟩

/-- A point `c n` of `ℕ` is isolated in `βℕ`, so it is never an accumulation point. -/
private theorem not_accPt_c (n : ℕ) (D : Set ℕ) : ¬ AccPt ((KN).c n) (Filter.principal ((KN).c '' D)) := by
  intro hacc
  obtain ⟨g, hg, hgc⟩ := bool_extension ({n} : Set ℕ)
  have hU : g ⁻¹' {true} ∈ 𝓝 ((KN).c n) :=
    (hg.isOpen_preimage _ (isOpen_discrete _)).mem_nhds (by simp [hgc])
  obtain ⟨z, ⟨hzU, m, hm, rfl⟩, hz⟩ := accPt_iff_nhds.1 hacc _ hU
  have hgm : g ((KN).c m) = true := hzU
  rw [hgc] at hgm
  have hmn : m = n := by simpa using hgm
  exact hz (by rw [hmn])

/-- If `x` is a point of `βℕ` and `K` a compact set in `ℕ ∪ {x}` (inside `βℕ`), then every
infinite `D ⊆ ℕ` with `c '' D ⊆ K` has `x` in the closure of `c '' D`. -/
private theorem mem_closure_of_infinite (x : (KN).Y) (K : Set (KN).Y) (hK : IsCompact K)
    (hKsub : K ⊆ Set.range (KN).c ∪ {x}) (D : Set ℕ) (hD : D.Infinite)
    (hDK : (KN).c '' D ⊆ K) : x ∈ closure ((KN).c '' D) := by
  have hinf : ((KN).c '' D).Infinite :=
    Set.Infinite.image (KN).isEmbedding.injective.injOn hD
  obtain ⟨y, hyK, hy⟩ := hinf.exists_accPt_of_subset_isCompact hK hDK
  rcases hKsub hyK with ⟨n, rfl⟩ | hyx
  · exact absurd hy (not_accPt_c n D)
  · rw [Set.mem_singleton_iff.1 hyx] at hy
    exact mem_closure_iff_nhds.2 fun U hU => by
      obtain ⟨z, hz, _⟩ := accPt_iff_nhds.1 hy U hU
      exact ⟨z, hz⟩

/-- Two disjoint subsets of `ℕ` have disjoint closures in `βℕ`. -/
private theorem not_mem_closure_of_disjoint (x : (KN).Y) (D E : Set ℕ) (hDE : Disjoint D E)
    (hD : x ∈ closure ((KN).c '' D)) (hE : x ∈ closure ((KN).c '' E)) : False := by
  obtain ⟨g, hg, hgc⟩ := bool_extension D
  have ht1 : MapsTo g ((KN).c '' D) {true} := by
    rintro _ ⟨m, hm, rfl⟩
    simp [hgc, hm]
  have ht2 : MapsTo g ((KN).c '' E) {false} := by
    rintro _ ⟨m, hm, rfl⟩
    have hmD : m ∉ D := fun h => Set.disjoint_left.1 hDE h hm
    simp [hgc, hmD]
  have h1 := map_mem_closure hg hD ht1
  have h2 := map_mem_closure hg hE ht2
  rw [(Set.finite_singleton (true : Bool)).isClosed.closure_eq] at h1
  rw [(Set.finite_singleton (false : Bool)).isClosed.closure_eq] at h2
  simp only [Set.mem_singleton_iff] at h1 h2
  rw [h1] at h2
  exact absurd h2 (by decide)

/-- The compact subsets of `ℕ ∪ {x}` meet `ℕ` in finite sets. -/
private theorem finite_preimage_of_compact (x : (KN).Y) (K : Set (KN).Y) (hK : IsCompact K)
    (hKsub : K ⊆ Set.range (KN).c ∪ {x}) : {m : ℕ | (KN).c m ∈ K}.Finite := by
  by_contra hinf
  have hC : {m : ℕ | (KN).c m ∈ K}.Infinite := hinf
  obtain ⟨e⟩ : Nonempty (ℕ ↪ {m : ℕ | (KN).c m ∈ K}) := ⟨hC.natEmbedding _⟩
  have hinj : ∀ a b : ℕ, (e a : ℕ) = e b → a = b := fun a b h => e.injective (Subtype.ext h)
  have hD : (Set.range (fun j : ℕ => (e (2 * j) : ℕ))).Infinite :=
    Set.infinite_range_of_injective (fun a b h => by
      have h' := hinj _ _ h
      omega)
  have hE : (Set.range (fun j : ℕ => (e (2 * j + 1) : ℕ))).Infinite :=
    Set.infinite_range_of_injective (fun a b h => by
      have h' := hinj _ _ h
      omega)
  have hDE : Disjoint (Set.range (fun j : ℕ => (e (2 * j) : ℕ)))
      (Set.range (fun j : ℕ => (e (2 * j + 1) : ℕ))) := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have h' := hinj _ _ hj
    omega
  have hsub1 : (KN).c '' Set.range (fun j : ℕ => (e (2 * j) : ℕ)) ⊆ K := by
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    exact (e (2 * i)).2
  have hsub2 : (KN).c '' Set.range (fun j : ℕ => (e (2 * j + 1) : ℕ)) ⊆ K := by
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    exact (e (2 * i + 1)).2
  exact not_mem_closure_of_disjoint x _ _ hDE
    (mem_closure_of_infinite x K hK hKsub _ hD hsub1)
    (mem_closure_of_infinite x K hK hKsub _ hE hsub2)

/-- The subspace `ℕ ∪ {x}` of `βℕ` meets every compact set in finitely many points of `ℕ`. -/
private theorem finite_A0 (x : (KN).Y) (K : Set ↥(Set.range (KN).c ∪ {x})) (hK : IsCompact K) :
    (Subtype.val ⁻¹' Set.range (KN).c ∩ K).Finite := by
  have hKc : IsCompact (Subtype.val '' K) := hK.image continuous_subtypeVal
  have hfin := finite_preimage_of_compact x (Subtype.val '' K) hKc
    (by rintro _ ⟨w, _, rfl⟩; exact w.2)
  refine Set.Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
  refine (hfin.image (KN).c).subset ?_
  rintro _ ⟨w, ⟨hw1, hw2⟩, rfl⟩
  obtain ⟨m, hm⟩ := hw1
  refine ⟨m, ?_, hm⟩
  show (KN).c m ∈ Subtype.val '' K
  rw [hm]
  exact ⟨w, hw2, rfl⟩

/-- The set of points of `ℕ` inside `ℕ ∪ {x}` is not closed there, since `x` is in its closure. -/
private theorem not_isClosed_A0 (x : (KN).Y) (hx : x ∉ Set.range (KN).c) :
    ¬ IsClosed (Subtype.val ⁻¹' Set.range (KN).c : Set ↥(Set.range (KN).c ∪ {x})) := by
  intro hcl
  have hxS : x ∈ Set.range (KN).c ∪ {x} := Or.inr rfl
  have hmem : (⟨x, hxS⟩ : ↥(Set.range (KN).c ∪ {x})) ∈
      closure (Subtype.val ⁻¹' Set.range (KN).c : Set ↥(Set.range (KN).c ∪ {x})) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, Subtype.image_preimage_coe,
      Set.inter_eq_right.2 Set.subset_union_left, (KN).dense.closure_range]
    exact Set.mem_univ _
  rw [hcl.closure_eq] at hmem
  exact hx hmem

/-- A general criterion: a Hausdorff space `W` with a non-closed set `A` meeting compact sets in
finite sets is not a `k`-space. -/
private theorem not_isKSpace_of_compact_finite {W : Type u} [TopologicalSpace W] [T2Space W]
    (A : Set W) (hA : ¬ IsClosed A) (hfin : ∀ K : Set W, IsCompact K → (A ∩ K).Finite) :
    ¬ IsKSpace W := by
  intro hk
  obtain ⟨_, Y, _, f, hloc, hf⟩ := hk
  obtain ⟨hfc, hfq⟩ := isQuotientMapping_iff.1 hf
  have hA' : ¬ IsClosed (f ⁻¹' A) := fun h => hA (hfq.isClosed_preimage.1 h)
  obtain ⟨y, hy1, hy2⟩ : ∃ y, y ∈ closure (f ⁻¹' A) ∧ y ∉ f ⁻¹' A := by
    by_contra h
    exact hA' (isClosed_of_closure_subset fun y hy => by_contra fun hy' => h ⟨y, hy, hy'⟩)
  obtain ⟨K, hK, hKn⟩ : ∃ K : Set Y, IsCompact K ∧ K ∈ 𝓝 y := by
    obtain ⟨U, hUn, hUc⟩ := hloc y
    exact ⟨closure U, isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hUc).2,
      Filter.mem_of_superset (hUn.mem_nhds) subset_closure⟩
  have hsub : f ⁻¹' A ∩ K ⊆ f ⁻¹' (A ∩ f '' K) := fun z hz =>
    ⟨hz.1, Set.mem_image_of_mem f hz.2⟩
  have hT : (A ∩ f '' K).Finite := hfin _ (hK.image hfc)
  have hTc : IsClosed (f ⁻¹' (A ∩ f '' K)) := hT.isClosed.preimage hfc
  have hy3 : y ∈ closure (f ⁻¹' A ∩ K) := by
    rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hy1 (t ∩ K) (Filter.inter_mem ht hKn)
    exact ⟨z, hz1.1, hz2, hz1.2⟩
  have hyT : f y ∈ A ∩ f '' K := closure_minimal hsub hTc hy3
  exact hy2 hyT.1

/-- The subspace `ℕ ∪ {x}` of `βℕ` is countable, hence Lindelöf (ℕ ∪ {x} is regular). -/
private theorem countable_range_union (x : (KN).Y) : (Set.range (KN).c ∪ {x}).Countable :=
  (Set.countable_range _).union (Set.countable_singleton x)

private theorem isLindelofSpace_S (x : (KN).Y) :
    IsLindelofSpace ↥(Set.range (KN).c ∪ {x}) := by
  have : Countable ↥(Set.range (KN).c ∪ {x}) := (countable_range_union x).to_subtype
  exact isLindelofSpace_iff_mathlib.2
    ⟨inferInstance, isLindelof_univ_iff.1 Set.countable_univ.isLindelof⟩

private theorem isLindelofSpace_ULift_S (x : (KN).Y) :
    IsLindelofSpace (ULift.{u} ↥(Set.range (KN).c ∪ {x})) := by
  have : Countable ↥(Set.range (KN).c ∪ {x}) := (countable_range_union x).to_subtype
  exact isLindelofSpace_iff_mathlib.2
    ⟨inferInstance, isLindelof_univ_iff.1 Set.countable_univ.isLindelof⟩

private theorem not_isKSpace_S (x : (KN).Y) (hx : x ∉ Set.range (KN).c) :
    ¬ IsKSpace ↥(Set.range (KN).c ∪ {x}) :=
  not_isKSpace_of_compact_finite _ (not_isClosed_A0 x hx) (fun K hK => finite_A0 x K hK)

private theorem not_isKSpace_ULift_S (x : (KN).Y) (hx : x ∉ Set.range (KN).c) :
    ¬ IsKSpace (ULift.{u} ↥(Set.range (KN).c ∪ {x})) := by
  let h : ULift.{u} ↥(Set.range (KN).c ∪ {x}) ≃ₜ ↥(Set.range (KN).c ∪ {x}) := Homeomorph.ulift
  apply not_isKSpace_of_compact_finite (h ⁻¹' (Subtype.val ⁻¹' Set.range (KN).c))
  · intro hcl
    exact not_isClosed_A0 x hx (h.isClosed_preimage.1 hcl)
  · intro K hK
    have hfin := finite_A0 x (h '' K) (hK.image h.continuous)
    refine Set.Finite.subset (Set.Finite.preimage h.injective.injOn hfin) ?_
    rintro w ⟨hw1, hw2⟩
    exact ⟨hw1, ⟨w, hw2, rfl⟩⟩

/-- Engelking 3.8.D.lindelof-not-k-space: there exist Lindelöf spaces which are not `k`-spaces.
The book obtains these from a countable regular space that is not a `k`-space (3.3.24), since
every countable regular space is Lindelöf. -/
theorem exists_isLindelofSpace_not_isKSpace :
    ∃ (X : Type u) (_ : TopologicalSpace X), IsLindelofSpace X ∧ ¬ IsKSpace X := by
  have hex : ∃ x : (KN).Y, x ∉ Set.range (KN).c := by
    by_contra h
    have hcu : IsCompact (Set.univ : Set ℕ) := by
      rw [IsInducing.isCompact_iff (KN).isEmbedding.isInducing, Set.image_univ,
        Set.eq_univ_of_forall fun y => by_contra fun hy => h ⟨y, hy⟩]
      exact isCompact_univ
    exact Set.infinite_univ (isCompact_iff_finite.1 hcu)
  obtain ⟨x, hx⟩ := hex
  exact ⟨ULift.{u} ↥(Set.range (KN).c ∪ {x}), inferInstance,
    isLindelofSpace_ULift_S x, not_isKSpace_ULift_S x hx⟩

/-- Engelking 3.8.D.lindelof-not-k-space: the subspace `ℕ ∪ {x}` of `βℕ`, for any point `x` of
`βℕ \ ℕ`, is a Lindelöf space. Here `ℕ` is identified with its image under the embedding
`ℕ → βℕ`. -/
theorem isLindelofSpace_range_union_singleton
    (x : (betaCompactification ℕ isTychonoff_nat).Y)
    (hx : x ∉ Set.range (betaCompactification ℕ isTychonoff_nat).c) :
    IsLindelofSpace ↥(Set.range (betaCompactification ℕ isTychonoff_nat).c ∪ {x}) := by
  exact (fun _ => isLindelofSpace_S x) hx

/-- Engelking 3.8.D.lindelof-not-k-space: the subspace `ℕ ∪ {x}` of `βℕ`, for any point `x` of
`βℕ \ ℕ`, is not a `k`-space. -/
theorem not_isKSpace_range_union_singleton
    (x : (betaCompactification ℕ isTychonoff_nat).Y)
    (hx : x ∉ Set.range (betaCompactification ℕ isTychonoff_nat).c) :
    ¬ IsKSpace ↥(Set.range (betaCompactification ℕ isTychonoff_nat).c ∪ {x}) := by
  exact not_isKSpace_S x hx

end Engelking

end I3_8_D_lindelof_not_k_space

section I3_9_8

open Set Topology
namespace Engelking

universe u

/-- If the extension of `K.c` to `βX` sends a point `q` to `K.c x`, then `q` is the image of `x`. -/
private lemma stone_eq_of_extend_eq_I3_9_8 {X : Type u} [TopologicalSpace X] (K : Compactification X) (q : StoneCech X) (x : X)
    (h : stoneCechExtend K.isEmbedding.continuous q = K.c x) : q = stoneCechUnit x := by
  by_contra hne
  obtain ⟨A, B, hA, hB, hxA, hqB, hAB⟩ := t2_separation (Ne.symm hne)
  have hUo : IsOpen (stoneCechUnit ⁻¹' A : Set X) := hA.preimage continuous_stoneCechUnit
  obtain ⟨W, hW, hWpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hUo
  have hcx : K.c x ∈ W := by
    have hx : x ∈ K.c ⁻¹' W := by
      rw [hWpre]
      exact hxA
    exact hx
  have hO : IsOpen (B ∩ stoneCechExtend K.isEmbedding.continuous ⁻¹' W) :=
    hB.inter (hW.preimage (continuous_stoneCechExtend _))
  have hOne : (B ∩ stoneCechExtend K.isEmbedding.continuous ⁻¹' W).Nonempty :=
    ⟨q, hqB, by rw [Set.mem_preimage, h]; exact hcx⟩
  obtain ⟨z, hz⟩ := denseRange_stoneCechUnit.exists_mem_open hO hOne
  have hzW : K.c z ∈ W := by
    have h2 : stoneCechExtend K.isEmbedding.continuous (stoneCechUnit z) ∈ W := hz.2
    rwa [stoneCechExtend_stoneCechUnit] at h2
  have hzA : stoneCechUnit z ∈ A := by
    have hz' : z ∈ K.c ⁻¹' W := hzW
    rw [hWpre] at hz'
    exact hz'
  exact Set.disjoint_left.1 hAB hzA hz.1

/-- A `G_δ` description of `X` in `βX` gives an `F_σ` remainder in every compactification. -/
private lemma isFsigma_remainder_of_range_eq_I3_9_8 {X : Type u} [TopologicalSpace X] (K : Compactification X) (G : ℕ → Set (StoneCech X))
    (hG : ∀ n, IsOpen (G n)) (hrange : Set.range (stoneCechUnit : X → StoneCech X) = ⋂ n, G n) :
    IsFsigma K.remainder := by
  have hφc : Continuous (stoneCechExtend K.isEmbedding.continuous) := continuous_stoneCechExtend _
  have hφι : ∀ x, stoneCechExtend K.isEmbedding.continuous (stoneCechUnit x) = K.c x :=
    fun x => stoneCechExtend_stoneCechUnit _ x
  have hsurj : Set.range (stoneCechExtend K.isEmbedding.continuous) = univ := by
    have hcl : IsClosed (Set.range (stoneCechExtend K.isEmbedding.continuous)) :=
      (isCompact_range hφc).isClosed
    have hsub : Set.range K.c ⊆ Set.range (stoneCechExtend K.isEmbedding.continuous) := by
      rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, hφι x⟩
    have hcl' := closure_minimal hsub hcl
    rw [K.dense.closure_range] at hcl'
    exact eq_univ_of_univ_subset hcl'
  unfold IsFsigma
  refine ⟨fun n => stoneCechExtend K.isEmbedding.continuous '' (G n)ᶜ, fun n => ?_, ?_⟩
  · exact (((hG n).isClosed_compl.isCompact).image hφc).isClosed
  · unfold Compactification.remainder
    ext y
    constructor
    · intro hy
      have hyr : y ∈ Set.range (stoneCechExtend K.isEmbedding.continuous) := by
        rw [hsurj]
        exact mem_univ y
      obtain ⟨q, rfl⟩ := hyr
      have hqG : ∃ n, q ∉ G n := by
        by_contra hcon
        have hmem : q ∈ ⋂ n, G n := mem_iInter.2 fun n => by_contra fun h => hcon ⟨n, h⟩
        rw [← hrange] at hmem
        obtain ⟨x, rfl⟩ := hmem
        exact hy (Set.mem_range.2 ⟨x, (hφι x).symm⟩)
      obtain ⟨n, hn⟩ := hqG
      exact mem_iUnion.2 ⟨n, mem_image_of_mem _ hn⟩
    · intro hy
      obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      obtain ⟨q, hq, rfl⟩ := hn
      rintro ⟨x, hx⟩
      apply hq
      have hq' : q = stoneCechUnit x := stone_eq_of_extend_eq_I3_9_8 K q x hx.symm
      rw [hq']
      have hmem : stoneCechUnit x ∈ Set.range (stoneCechUnit : X → StoneCech X) := ⟨x, rfl⟩
      rw [hrange] at hmem
      exact mem_iInter.1 hmem n

/-- If the remainder of some compactification `K` of a Tychonoff space `Z` is an `F_σ`-set, then `Z` is
Čech-complete. The `F_σ` decomposition of `K` pulls back along the extension `βZ → K` (which reflects `Z`)
to an `F_σ` decomposition of the remainder of `βZ`, and that gives an `F_σ` remainder in every compactification. -/
private lemma isCechComplete_of_fsigma_remainder_I3_9_8 {Z : Type u} [TopologicalSpace Z] (hZ : IsTychonoff Z)
    (K : Compactification Z) (hK : IsFsigma K.remainder) : IsCechComplete Z := by
  obtain ⟨F, hFc, hFeq⟩ := hK
  have hFβ : ∀ n, IsClosed (stoneCechExtend K.isEmbedding.continuous ⁻¹' F n) :=
    fun n => (hFc n).preimage (continuous_stoneCechExtend _)
  have hcompl : (Set.range (stoneCechUnit : Z → StoneCech Z))ᶜ =
      ⋃ n, (stoneCechExtend K.isEmbedding.continuous ⁻¹' F n) := by
    ext q
    constructor
    · intro hq
      have hqK : stoneCechExtend K.isEmbedding.continuous q ∈ K.remainder := by
        unfold Compactification.remainder
        intro hmem
        obtain ⟨z, hz⟩ := hmem
        exact hq ⟨z, (stone_eq_of_extend_eq_I3_9_8 K q z hz.symm).symm⟩
      rw [hFeq] at hqK
      obtain ⟨n, hn⟩ := mem_iUnion.1 hqK
      exact mem_iUnion.2 ⟨n, hn⟩
    · intro hq
      obtain ⟨n, hn⟩ := mem_iUnion.1 hq
      intro hmem
      obtain ⟨z, rfl⟩ := hmem
      have hmemR : stoneCechExtend K.isEmbedding.continuous (stoneCechUnit z) ∈ K.remainder := by
        rw [hFeq]
        exact mem_iUnion.2 ⟨n, hn⟩
      unfold Compactification.remainder at hmemR
      exact hmemR ⟨z, (stoneCechExtend_stoneCechUnit _ z).symm⟩
  have hrange : Set.range (stoneCechUnit : Z → StoneCech Z) =
      ⋂ n, (stoneCechExtend K.isEmbedding.continuous ⁻¹' F n)ᶜ := by
    rw [← compl_compl (Set.range (stoneCechUnit : Z → StoneCech Z)), hcompl, compl_iUnion]
  exact ⟨hZ, fun K' => isFsigma_remainder_of_range_eq_I3_9_8 K' _ (fun n => (hFβ n).isOpen_compl) hrange⟩

/-- A product of countably many Tychonoff spaces is Tychonoff (T₁ and completely regular). -/
private lemma isTychonoff_pi_of_countable {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsTychonoff (X i)) : IsTychonoff (∀ i, X i) := by
  have : ∀ i, T1Space (X i) := fun i => (isTychonoff_iff.1 (hX i)).1
  have : ∀ i, CompletelyRegularSpace (X i) := fun i => (isTychonoff_iff.1 (hX i)).2
  rw [isTychonoff_iff]
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.9.8. The Cartesian product of countably many Čech-complete spaces is Čech-complete.
The family is indexed by `ℕ`, and the product carries the product topology. -/
theorem isCechComplete_pi_of_countable {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsCechComplete (X i)) :
    IsCechComplete (∀ i, X i) := by
  have hT : ∀ i, IsTychonoff (X i) := fun i => (hX i).isTychonoff
  -- Each factor has an `F_σ` remainder in its Stone–Čech compactification.
  have hF : ∀ i, ∃ F : ℕ → Set (betaCompactification (X i) (hT i)).Y,
      (∀ n, IsClosed (F n)) ∧ (betaCompactification (X i) (hT i)).remainder = ⋃ n, F n :=
    fun i => (hX i).2 (betaCompactification (X i) (hT i))
  choose C hCc hCeq using hF
  -- The product of the Stone–Čech compactifications is a compactification of the product.
  let PK : Compactification (∀ i, X i) :=
    { Y := ∀ i, (betaCompactification (X i) (hT i)).Y
      c := fun x i => (betaCompactification (X i) (hT i)).c (x i)
      isEmbedding := IsEmbedding.piMap fun i => (betaCompactification (X i) (hT i)).isEmbedding
      dense := DenseRange.piMap fun i => (betaCompactification (X i) (hT i)).dense }
  -- A point of the product compactification lies in the remainder iff some coordinate does.
  have hkey : ∀ y : ∀ i, (betaCompactification (X i) (hT i)).Y,
      y ∉ Set.range PK.c ↔ ∃ j, y j ∉ Set.range (betaCompactification (X j) (hT j)).c := by
    intro y
    constructor
    · intro hy
      by_contra h
      simp only [not_exists, not_not] at h
      have h' : ∀ j, ∃ a, (betaCompactification (X j) (hT j)).c a = y j := fun j => h j
      choose x hx using h'
      exact hy ⟨x, funext hx⟩
    · rintro ⟨j, hj⟩ ⟨x, hx⟩
      exact hj ⟨x j, congrFun hx j⟩
  -- Pull back the `j`-th coordinate of the `n`-th closed piece, indexed by pairs `(j, n)`.
  let F : ℕ → Set (∀ i, (betaCompactification (X i) (hT i)).Y) := fun m =>
    (fun y => y (Nat.unpair m).1) ⁻¹' C (Nat.unpair m).1 (Nat.unpair m).2
  have hFc : ∀ m, IsClosed (F m) := fun m =>
    (hCc (Nat.unpair m).1 (Nat.unpair m).2).preimage (continuous_apply (Nat.unpair m).1)
  have hFeq : PK.remainder = ⋃ m, F m := by
    ext y
    rw [mem_iUnion]
    change y ∉ Set.range PK.c ↔ _
    rw [hkey y]
    constructor
    · rintro ⟨j, hj⟩
      have hj' : y j ∈ (betaCompactification (X j) (hT j)).remainder := hj
      rw [hCeq j, mem_iUnion] at hj'
      obtain ⟨n, hn⟩ := hj'
      refine ⟨Nat.pair j n, ?_⟩
      show y (Nat.unpair (Nat.pair j n)).1 ∈ C (Nat.unpair (Nat.pair j n)).1 (Nat.unpair (Nat.pair j n)).2
      rw [Nat.unpair_pair]
      exact hn
    · rintro ⟨m, hm⟩
      refine ⟨(Nat.unpair m).1, ?_⟩
      have hm' : y (Nat.unpair m).1 ∈ C (Nat.unpair m).1 (Nat.unpair m).2 := hm
      have hr : y (Nat.unpair m).1 ∈ (betaCompactification (X (Nat.unpair m).1) (hT _)).remainder := by
        rw [hCeq, mem_iUnion]
        exact ⟨_, hm'⟩
      exact hr
  have hPK : IsFsigma PK.remainder := by
    unfold IsFsigma
    exact ⟨F, hFc, hFeq⟩
  exact isCechComplete_of_fsigma_remainder_I3_9_8 (isTychonoff_pi_of_countable hT) PK hPK

end Engelking

end I3_9_8

section I3_9_9

open Set Topology
namespace Engelking

universe u

/-- Čech-completeness is invariant under homeomorphisms: the remainder of a compactification of `Y` is the
remainder of the composite compactification `c ∘ h` of `X`, since the two images coincide. -/
private lemma isCechComplete_of_homeomorph_I3_9_9 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) (hX : IsCechComplete X) : IsCechComplete Y := by
  have hT : IsTychonoff X := hX.isTychonoff
  have : T35Space X := isTychonoff_iff_t35Space.1 hT
  refine ⟨isTychonoff_iff_t35Space.2 h.symm.isEmbedding.t35Space, fun K => ?_⟩
  have hr : Set.range (K.c ∘ h) = Set.range K.c := by
    rw [Set.range_comp, h.surjective.range_eq, Set.image_univ]
  let K' : Compactification X :=
    { Y := K.Y
      c := K.c ∘ h
      isEmbedding := K.isEmbedding.comp h.isEmbedding
      dense := by
        unfold DenseRange
        rw [hr]
        exact K.dense }
  have hF := hX.2 K'
  have hrem : K'.remainder = K.remainder := by
    show (Set.range (K.c ∘ h))ᶜ = (Set.range K.c)ᶜ
    rw [hr]
  rw [hrem] at hF
  exact hF

/-- A closed subset of a product: the set of threads of an inverse sequence is closed in the product. -/
private lemma isClosed_threads {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsCechComplete (X i)) (S : InverseSequence X) :
    IsClosed {x : ∀ i, X i | S.IsThread x} := by
  have hT2 : ∀ i, T2Space (X i) := fun i => by
    have := isTychonoff_iff_t35Space.1 (hX i).isTychonoff
    infer_instance
  have heq : {x : ∀ i, X i | S.IsThread x} =
      ⋂ σ, ⋂ ρ, ⋂ (_ : ρ ≤ σ), {x : ∀ i, X i | S.bond σ ρ (x σ) = x ρ} := by
    ext x
    simp only [Set.mem_ofPred_eq, mem_iInter, InverseSystem.IsThread]
  rw [heq]
  refine isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_iInter fun (h : ρ ≤ σ) => ?_
  exact isClosed_eq ((S.continuous_bond σ ρ h).comp (continuous_apply σ)) (continuous_apply ρ)

/-- Engelking 3.9.9. The limit of an inverse sequence of Čech-complete spaces is Čech-complete.
The sequence is `S : InverseSequence X` (indexed by the positive integers), and its limit `S.Limit`
carries the subspace topology of the product (S2_5). -/
theorem isCechComplete_limit_of_inverseSequence {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)]
    (S : InverseSequence X) (hX : ∀ i, IsCechComplete (X i)) :
    IsCechComplete S.Limit := by
  -- The product over the positive integers is Čech-complete, by 3.9.8 after reindexing by `ℕ`.
  have hP : IsCechComplete (∀ i, X i) :=
    isCechComplete_of_homeomorph_I3_9_9 (Homeomorph.piCongrLeft Equiv.pnatEquivNat.symm)
      (isCechComplete_pi_of_countable (fun n => hX _))
  -- The limit is a closed subspace of this product (3.9.6).
  exact isCechComplete_of_isClosed hP (isClosed_threads hX S)

end Engelking

end I3_9_9

section I3_10_10

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.10. The property of being countably compact is a perfect property: it is both an
invariant and an inverse invariant of perfect mappings, so the class of countably compact spaces is
a perfect class. -/
theorem isPerfectProperty_isCountablyCompactSpace :
    IsPerfectProperty (IsCountablyCompactSpace : SpaceProperty.{u}) := by
  unfold IsPerfectProperty
  refine ⟨?_, ?_⟩
  · -- Invariance: a perfect image of a countably compact space is countably compact (3.10.5),
    -- and the image is Hausdorff by 3.7.20.
    intro X Y _ _ f hM hc hs hX
    have hY2 : T2Space Y := t2Space_isInvariantOf_perfectMapping X Y f hM hc hs hX.1
    exact isCountablyCompactSpace_of_continuous_surjective hX hY2 f hc hs
  · -- Inverse invariance: the domain is Hausdorff since `f` is perfect. For a countable open cover
    -- `U` of `X`, the fibres are compact, so each fibre lies in a finite union of the `U i`.
    -- The sets `V T`, indexed by finite sets `T` of indices, form a countable open cover of `Y`
    -- (the argument of 3.10.9 applied to all of `Y`), and a finite subcover of it yields a
    -- finite subcover of `U`.
    intro X Y _ _ f hM hc hs hY
    have hP : IsPerfectMapping f := hM
    obtain ⟨hT2, hcl, hfib⟩ := hP
    have hYc : IsCountablyCompact (univ : Set Y) :=
      (isCountablyCompactSpace_iff.1 hY).2.isCountablyCompact_univ
    refine isCountablyCompactSpace_iff.2 ⟨hT2, ⟨?_⟩⟩
    refine isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov => ?_
    -- `UT T` is the union of the sets `U i` over a finite set `T` of indices.
    let UT : Finset ℕ → Set X := fun T => ⋃ i ∈ T, U i
    have hUTo : ∀ T, IsOpen (UT T) := fun T => isOpen_biUnion fun i _ => hUo i
    -- Each fibre is compact, so it lies in some `UT T`.
    have hfiber : ∀ y : Y, ∃ T : Finset ℕ, f ⁻¹' {y} ⊆ UT T := by
      intro y
      have hsub : f ⁻¹' {y} ⊆ ⋃ i, U i := fun x _ => hcov (mem_univ x)
      exact (hfib y).elim_finite_subcover U hUo hsub
    choose Tf hTf using hfiber
    -- The sets `Y \ f(X \ UT T)` are open, and they cover `Y`.
    let V : Finset ℕ → Set Y := fun T => (f '' (UT T)ᶜ)ᶜ
    have hVo : ∀ T, IsOpen (V T) := fun T =>
      isOpen_compl_iff.mpr (hcl.2 _ (hUTo T).isClosed_compl)
    have hVcov : (univ : Set Y) ⊆ ⋃ T, V T := by
      intro y _
      refine mem_iUnion.mpr ⟨Tf y, ?_⟩
      rintro ⟨x, hx, hfx⟩
      have e : f x = y := hfx
      exact hx (hTf y (show x ∈ f ⁻¹' {y} from e))
    -- Countable compactness of `Y` gives finitely many `T`; their union `S` covers `X`.
    obtain ⟨𝒯, h𝒯⟩ := hYc.elim_finite_subcover hVo hVcov
    refine ⟨𝒯.sup id, ?_⟩
    have hTS : ∀ T ∈ 𝒯, T ⊆ 𝒯.sup id := fun T hT => Finset.le_sup (f := id) hT
    intro x _
    obtain ⟨T, hT𝒯, hfxV⟩ := mem_iUnion₂.mp (h𝒯 (mem_univ (f x)))
    have hxT : x ∈ UT T := by
      by_contra hxT
      exact hfxV ⟨x, hxT, rfl⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxT
    exact mem_iUnion₂.mpr ⟨i, hTS T hT𝒯 hi, hxi⟩

end Engelking

end I3_10_10

section I3_10_19

open Set Topology Filter

namespace Engelking

universe u

/-! ## Helpers: accumulation points and countable compactness -/

open Classical in
/-- A chosen accumulation point of `A` in `Z`, or a fixed default point when none exists. -/
private noncomputable def accChoice {Z : Type} [TopologicalSpace Z] (z₀ : Z) (A : Set Z) : Z :=
  if h : ∃ p, AccPt p (𝓟 A) then h.choose else z₀

private theorem accChoice_spec {Z : Type} [TopologicalSpace Z] (z₀ : Z) {A : Set Z}
    (hex : ∃ p, AccPt p (𝓟 A)) : AccPt (accChoice z₀ A) (𝓟 A) := by
  unfold accChoice
  simp only [hex, ↓reduceDIte]
  exact hex.choose_spec

private theorem exists_accPt_of_infinite_I3_10_19 {Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    {A : Set Z} (hA : A.Infinite) : ∃ p, AccPt p (𝓟 A) := by
  obtain ⟨a, -, ha⟩ :=
    (isCompact_univ (X := Z)).isCountablyCompact.exists_accPt_of_infinite (B := A) (subset_univ A) hA
  exact ⟨a, ha⟩

/-- A set of points of `Z` in which every countable infinite subset has an accumulation point
inside the set is countably compact (as a subspace). -/
private theorem isCountablyCompactSpace_of_countable_accPt {Z : Type} [TopologicalSpace Z]
    [T2Space Z] {S : Set Z}
    (h : ∀ B ⊆ S, B.Countable → B.Infinite → ∃ a ∈ S, AccPt a (𝓟 B)) :
    IsCountablyCompactSpace ↥S := by
  have hS : IsCountablyCompact S := by
    rw [isCountablyCompact_iff_infinite_subset_has_accPt]
    intro B hBS hBi
    obtain ⟨t, htB, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hBi
    obtain ⟨a, haS, ha⟩ := h t (htB.trans hBS) htc hti
    exact ⟨a, haS, ha.mono (principal_mono.2 htB)⟩
  refine isCountablyCompactSpace_iff.2 ⟨inferInstance, ⟨?_⟩⟩
  refine Topology.IsInducing.subtypeVal.isCountablyCompact_iff.2 ?_
  have himg : (Subtype.val '' (univ : Set ↥S)) = S := by simp
  rw [himg]
  exact hS

private theorem isTychonoff_of_subset {Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    [T2Space Z] (S : Set Z) : IsTychonoff ↥S := by
  rw [isTychonoff_iff_t35Space]
  infer_instance

/-- Countable compactness is preserved by homeomorphisms. -/
private theorem isCountablyCompactSpace_of_homeomorph_I3_10_19 {A B : Type} [TopologicalSpace A]
    [TopologicalSpace B] (e : A ≃ₜ B) (h : IsCountablyCompactSpace A) :
    IsCountablyCompactSpace B := by
  obtain ⟨hT2, hcc⟩ := isCountablyCompactSpace_iff.1 h
  refine isCountablyCompactSpace_iff.2 ⟨e.symm.isEmbedding.t2Space, ⟨?_⟩⟩
  rw [e.symm.isInducing.isCountablyCompact_iff, Set.image_univ_of_surjective e.symm.surjective]
  exact hcc.isCountablyCompact_univ

/-! ## The transfinite construction -/

section Construction

open Cardinal Ordinal

/-- One step of the construction: adjoin to `U` and to the accumulation points of its countable
infinite subsets (chosen by `F`). -/
private noncomputable def stepSetP {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    (U : Set Z) : Set Z :=
  E ∪ U ∪ F '' {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite}

/-- The transfinite sequence `X_α`, defined by well-founded recursion on the ordinals. -/
private noncomputable def chainSet {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z) :
    Ordinal.{0} → Set Z :=
  wellFounded_lt.fix fun α ih =>
    stepSetP E F (⋃ γ : α.ToType, ih (ToType.toOrd γ).1 (ToType.toOrd γ).2)

private theorem chainSet_eq {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    (α : Ordinal.{0}) :
    chainSet E F α = stepSetP E F (⋃ γ : α.ToType, chainSet E F (ToType.toOrd γ).1) :=
  wellFounded_lt.fix_eq _ _

/-- The union of the `X_γ` for `γ < α`. -/
private noncomputable def belowSet {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    (α : Ordinal.{0}) : Set Z :=
  ⋃ γ : α.ToType, chainSet E F (ToType.toOrd γ).1

private theorem chainSet_sub_belowSet {Z : Type} [TopologicalSpace Z] (E : Set Z)
    (F : Set Z → Z) {γ α : Ordinal.{0}} (h : γ < α) :
    chainSet E F γ ⊆ belowSet E F α := by
  intro x hx
  refine mem_iUnion.2 ⟨ToType.mk ⟨γ, h⟩, ?_⟩
  simpa using hx

private theorem subset_chainSet_zero {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z) :
    E ⊆ chainSet E F 0 := by
  rw [chainSet_eq]
  exact fun x hx => Or.inl (Or.inl hx)

private theorem card_stepSetP_le {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    {U : Set Z} (hE : Cardinal.mk E ≤ Cardinal.continuum) (hU : Cardinal.mk U ≤ Cardinal.continuum) :
    Cardinal.mk (stepSetP E F U) ≤ Cardinal.continuum := by
  -- The countable infinite subsets of `U` are ranges of maps `ℕ → U`.
  have hcount : Cardinal.mk {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite} ≤ Cardinal.continuum := by
    let φ : (ℕ → U) → Set Z := fun s => range (fun n => ((s n : U) : Z))
    have hsub : {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite} ⊆ range φ := by
      rintro A ⟨hAU, hAc, hAi⟩
      obtain ⟨f, hf⟩ := hAc.exists_eq_range hAi.nonempty
      have hfU : ∀ n, f n ∈ U := fun n => hAU (by rw [hf]; exact mem_range_self n)
      refine ⟨fun n => ⟨f n, hfU n⟩, ?_⟩
      show range (fun n => f n) = A
      rw [hf]
    have hpow : Cardinal.mk (ℕ → U) = Cardinal.mk U ^ Cardinal.aleph0 := by
      rw [mk_arrow]
      simp
    calc Cardinal.mk {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite}
        ≤ Cardinal.mk (range φ) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.mk (ℕ → U) := Cardinal.mk_range_le
      _ = Cardinal.mk U ^ Cardinal.aleph0 := hpow
      _ ≤ Cardinal.continuum ^ Cardinal.aleph0 := power_le_power_right hU
      _ = Cardinal.continuum := continuum_power_aleph0
  calc Cardinal.mk (stepSetP E F U)
      ≤ Cardinal.mk ((E ∪ U : Set Z)) + Cardinal.mk (F '' {A : Set Z | A ⊆ U ∧ A.Countable ∧ A.Infinite}) :=
        Cardinal.mk_union_le _ _
    _ ≤ (Cardinal.mk E + Cardinal.mk U) + Cardinal.continuum :=
        add_le_add (Cardinal.mk_union_le E U) (le_trans Cardinal.mk_image_le hcount)
    _ ≤ (Cardinal.continuum + Cardinal.continuum) + Cardinal.continuum :=
        add_le_add (add_le_add hE hU) le_rfl
    _ = Cardinal.continuum := by
        rw [Cardinal.add_eq_self Cardinal.aleph0_le_continuum,
          Cardinal.add_eq_self Cardinal.aleph0_le_continuum]

private theorem card_belowSet_le {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    {β : Ordinal.{0}} (hβ : Cardinal.mk (ToType β) ≤ Cardinal.continuum)
    (ih : ∀ γ < β, Cardinal.mk (chainSet E F γ) ≤ Cardinal.continuum) :
    Cardinal.mk (belowSet E F β) ≤ Cardinal.continuum := by
  unfold belowSet
  calc Cardinal.mk (⋃ γ : β.ToType, chainSet E F (ToType.toOrd γ).1)
      ≤ Cardinal.mk (ToType β) * ⨆ i : ToType β, Cardinal.mk (chainSet E F (ToType.toOrd i).1) :=
        Cardinal.mk_iUnion_le _
    _ ≤ Cardinal.continuum * Cardinal.continuum :=
        mul_le_mul' hβ (ciSup_le' fun i => ih _ (ToType.toOrd i).2)
    _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum

private theorem card_chainSet_le {Z : Type} [TopologicalSpace Z] (E : Set Z) (F : Set Z → Z)
    (hE : Cardinal.mk E ≤ Cardinal.continuum) :
    ∀ α : Ordinal.{0}, α < ω_ 1 → Cardinal.mk (chainSet E F α) ≤ Cardinal.continuum := by
  intro α
  induction α using WellFoundedLT.induction with
  | _ β ih =>
    intro hβ
    have hTy : Cardinal.mk (ToType β) ≤ Cardinal.continuum := by
      have := countable_toType_of_lt_omega_one hβ
      exact le_trans Cardinal.mk_le_aleph0 Cardinal.aleph0_le_continuum
    rw [chainSet_eq]
    exact card_stepSetP_le E F hE
      (card_belowSet_le E F hTy (fun γ hγ => ih γ hγ (lt_trans hγ hβ)))

/-- The main existence statement: there is a set `X ⊇ E` of cardinality at most `𝔠` such that
every countable infinite subset of `X` has an accumulation point in `X`. -/
private theorem exists_good_set {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    (E : Set Z) (hE : Cardinal.mk E ≤ Cardinal.continuum) (z₀ : Z) :
    ∃ X : Set Z, E ⊆ X ∧ Cardinal.mk X ≤ Cardinal.continuum ∧
      ∀ B ⊆ X, B.Countable → B.Infinite → ∃ a ∈ X, AccPt a (𝓟 B) := by
  have hlim : Order.IsSuccLimit (ω_ 1 : Ordinal.{0}) := by
    rw [← ord_aleph]
    exact isSuccLimit_ord (aleph0_le_aleph 1)
  have hpos : (0 : Ordinal.{0}) < ω_ 1 := hlim.bot_lt
  have hTy1 : Cardinal.mk (ToType (ω_ 1 : Ordinal.{0})) ≤ Cardinal.continuum := by
    rw [mk_toType, ← ord_aleph, card_ord]
    exact aleph_one_le_continuum
  refine ⟨belowSet E (accChoice z₀) (ω_ 1), ?_, ?_, ?_⟩
  · exact fun x hx => chainSet_sub_belowSet E _ hpos (subset_chainSet_zero E _ hx)
  · exact card_belowSet_le E _ hTy1 (fun γ hγ => card_chainSet_le E _ hE γ hγ)
  · intro B hBX hBc hBi
    have hmem : ∀ a ∈ B, ∃ γ : Ordinal.{0}, γ < ω_ 1 ∧ a ∈ chainSet E (accChoice z₀) γ := by
      intro a ha
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hBX ha)
      exact ⟨(ToType.toOrd j).1, (ToType.toOrd j).2, hj⟩
    choose! g hg1 hg2 using hmem
    have : Countable B := hBc.to_subtype
    have hf : ∀ a : B, Order.succ (g a.1) < ω_ 1 :=
      fun a => hlim.succ_lt (hg1 a.1 a.2)
    obtain ⟨β, hβlt, hβ⟩ : ∃ β : Ordinal.{0}, β < ω_ 1 ∧ ∀ a ∈ B, g a < β := by
      refine ⟨⨆ a : B, Order.succ (g a.1), Ordinal.iSup_lt_omega_one hf, ?_⟩
      intro a ha
      refine lt_of_lt_of_le (Order.lt_succ (g a)) ?_
      exact le_ciSup (Ordinal.bddAbove_of_small) (⟨a, ha⟩ : B)
    have hBsub : B ⊆ belowSet E (accChoice z₀) β := fun a ha =>
      chainSet_sub_belowSet E _ (hβ a ha) (hg2 a ha)
    have hmemF : accChoice z₀ B ∈ chainSet E (accChoice z₀) β := by
      rw [chainSet_eq]
      exact Or.inr (mem_image_of_mem _ ⟨hBsub, hBc, hBi⟩)
    exact ⟨accChoice z₀ B, chainSet_sub_belowSet E _ hβlt hmemF,
      accChoice_spec z₀ (exists_accPt_of_infinite_I3_10_19 hBi)⟩

end Construction

/-! ## Isolated natural points of `βℕ` -/

/-- The natural points of `βℕ` are isolated. The proof uses the continuous extension of the
indicator function of `{n}`: its preimage of `true` is an open set separating `c n` from the other
natural points, and `βℕ` is the union of `{c n}` with the closure of the other natural points. -/
private theorem isOpen_singleton_stoneCechUnit_I3_10_19 (n : ℕ) :
    IsOpen ({stoneCechUnit n} : Set (StoneCech ℕ)) := by
  classical
  let g : ℕ → Bool := fun m => decide (m = n)
  have hg : Continuous g := _root_.continuous_of_discreteTopology
  let G : StoneCech ℕ → Bool := stoneCechExtend hg
  have hG : Continuous G := continuous_stoneCechExtend hg
  have hGc : ∀ m, G (stoneCechUnit m) = decide (m = n) :=
    fun m => stoneCechExtend_stoneCechUnit hg m
  let D : Set (StoneCech ℕ) := stoneCechUnit '' {m | m ≠ n}
  have hV : IsOpen (G ⁻¹' {true}) := hG.isOpen_preimage _ (isOpen_discrete _)
  have hVD : Disjoint (G ⁻¹' {true}) D := by
    refine Set.disjoint_left.2 fun p hp hq => ?_
    obtain ⟨m, hm, rfl⟩ := hq
    have h1 : G (stoneCechUnit m) = true := hp
    rw [hGc] at h1
    exact hm (of_decide_eq_true h1)
  have hcl : Disjoint (G ⁻¹' {true}) (closure D) := hVD.closure_right hV
  have hcover : (univ : Set (StoneCech ℕ)) ⊆ {stoneCechUnit n} ∪ closure D := by
    have hdense : closure (range (stoneCechUnit : ℕ → StoneCech ℕ)) = Set.univ :=
      denseRange_stoneCechUnit.closure_range
    rw [← hdense]
    refine closure_minimal ?_ (isClosed_singleton.union isClosed_closure)
    rintro _ ⟨m, rfl⟩
    by_cases hm : m = n
    · exact Or.inl (by rw [hm]; exact Set.mem_singleton _)
    · exact Or.inr (subset_closure (show stoneCechUnit m ∈ D from ⟨m, hm, rfl⟩))
  have heq : ({stoneCechUnit n} : Set (StoneCech ℕ)) = (closure D)ᶜ := by
    ext x
    constructor
    · rintro rfl hx
      have hxV : stoneCechUnit n ∈ G ⁻¹' {true} := by
        show G (stoneCechUnit n) ∈ ({true} : Set Bool)
        simp [hGc]
      exact Set.disjoint_left.1 hcl hxV hx
    · intro hx
      rcases hcover (mem_univ x) with h | h
      · exact h
      · exact absurd h hx
  rw [heq]
  exact isClosed_closure.isOpen_compl

/-! ## Non-countable-compactness of the product -/

/-- If `X ∩ Y` is the range of an injective sequence of isolated points, then `X × Y` is not
countably compact: the diagonal copy of that sequence is an infinite closed discrete subset. -/
private theorem not_isCountablyCompactSpace_prod {Z : Type} [TopologicalSpace Z] [T2Space Z]
    (c : ℕ → Z) (hc : Function.Injective c) (hiso : ∀ n, IsOpen ({c n} : Set Z))
    {X Y : Set Z} (hXY : X ∩ Y = range c) :
    ¬ IsCountablyCompactSpace (↥X × ↥Y) := by
  intro hK
  have hmem : ∀ n, c n ∈ X ∩ Y := fun n => by rw [hXY]; exact mem_range_self n
  let p : ℕ → ↥X × ↥Y := fun n => (⟨c n, (hmem n).1⟩, ⟨c n, (hmem n).2⟩)
  have hp : Function.Injective p := fun m n h =>
    hc (congrArg (fun q : ↥X × ↥Y => (q.1 : Z)) h)
  have hinf : (range p).Infinite := Set.infinite_range_of_injective hp
  have hK' : IsCountablyCompact (univ : Set (↥X × ↥Y)) :=
    (isCountablyCompactSpace_iff.1 hK).2.isCountablyCompact_univ
  obtain ⟨a, -, ha⟩ :=
    isCountablyCompact_iff_infinite_subset_has_accPt.1 hK' (range p) (subset_univ _) hinf
  rw [accPt_iff_nhds] at ha
  obtain ⟨a1, a2⟩ := a
  have hcont1 : Continuous (fun q : ↥X × ↥Y => (q.1 : Z)) :=
    continuous_subtypeVal.comp continuous_fst
  have hcont2 : Continuous (fun q : ↥X × ↥Y => (q.2 : Z)) :=
    continuous_subtypeVal.comp continuous_snd
  rcases eq_or_ne (a1 : Z) (a2 : Z) with heq | hne
  · -- Both coordinates of the accumulation point are the same natural point `c n₀`.
    have hz : (a1 : Z) ∈ range c := by
      rw [← hXY]
      exact ⟨a1.2, heq ▸ a2.2⟩
    obtain ⟨n₀, hn₀⟩ := hz
    have hW : IsOpen ((fun q : ↥X × ↥Y => (q.1 : Z)) ⁻¹' {c n₀} ∩
        (fun q : ↥X × ↥Y => (q.2 : Z)) ⁻¹' {c n₀}) :=
      ((hiso n₀).preimage hcont1).inter ((hiso n₀).preimage hcont2)
    have haW : (a1, a2) ∈ ((fun q : ↥X × ↥Y => (q.1 : Z)) ⁻¹' {c n₀} ∩
        (fun q : ↥X × ↥Y => (q.2 : Z)) ⁻¹' {c n₀}) := by
      refine ⟨?_, ?_⟩
      · show (a1 : Z) ∈ ({c n₀} : Set Z)
        rw [mem_singleton_iff]
        exact hn₀.symm
      · show (a2 : Z) ∈ ({c n₀} : Set Z)
        rw [mem_singleton_iff, ← heq]
        exact hn₀.symm
    obtain ⟨y, ⟨hyW, n, rfl⟩, hyne⟩ := ha _ (hW.mem_nhds haW)
    have hc1 : c n = c n₀ := hyW.1
    have hnn : n = n₀ := hc hc1
    apply hyne
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
    · show c n = (a1 : Z)
      rw [hnn, hn₀]
    · show c n = (a2 : Z)
      rw [hnn, hn₀]
      exact heq
  · -- The two coordinates differ: separate them by disjoint open sets.
    obtain ⟨u, v, hu, hv, hau, hav, huv⟩ := t2_separation hne
    have hW : IsOpen ((fun q : ↥X × ↥Y => (q.1 : Z)) ⁻¹' u ∩
        (fun q : ↥X × ↥Y => (q.2 : Z)) ⁻¹' v) :=
      (hu.preimage hcont1).inter (hv.preimage hcont2)
    obtain ⟨y, ⟨⟨hyu, hyv⟩, n, rfl⟩, -⟩ := ha _ (hW.mem_nhds ⟨hau, hav⟩)
    exact Set.disjoint_left.1 huv hyu hyv

/-! ## The pair `X`, `Y` in `βℕ` -/

/-- The pair of the construction: `X` has cardinality at most `𝔠` and every countable infinite
subset of `X` or of `Y` has an accumulation point in that set. -/
private theorem exists_pair (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧ X ∩ Y = range (betaCompactification ℕ hN).c ∧
      Cardinal.mk ↥X ≤ Cardinal.continuum ∧
      (∀ B ⊆ X, B.Countable → B.Infinite → ∃ a ∈ X, AccPt a (𝓟 B)) ∧
      (∀ B ⊆ Y, B.Countable → B.Infinite → ∃ a ∈ Y, AccPt a (𝓟 B)) := by
  have hE : Cardinal.mk (range (betaCompactification ℕ hN).c) ≤ Cardinal.continuum :=
    le_trans Cardinal.mk_range_le (by rw [Cardinal.mk_nat]; exact Cardinal.aleph0_le_continuum)
  obtain ⟨X, hEX, hXcard, hXacc⟩ :=
    exists_good_set (range (betaCompactification ℕ hN).c) hE ((betaCompactification ℕ hN).c 0)
  refine ⟨X, range (betaCompactification ℕ hN).c ∪ Xᶜ, ?_, ?_, hXcard, hXacc, ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    by_cases hx : x ∈ X
    · exact Or.inl hx
    · exact Or.inr (Or.inr hx)
  · ext x
    constructor
    · rintro ⟨hx, hxY⟩
      rcases hxY with h | h
      · exact h
      · exact absurd hx h
    · intro h
      exact ⟨hEX h, Or.inl h⟩
  · intro B hBY hBc hBi
    have hcl : (closure B).Infinite := Set.Infinite.mono subset_closure hBi
    have hcard := mk_of_isClosed_infinite_betaCompactification hN isClosed_closure hcl
    obtain ⟨q, hqcl, hqnot⟩ : ∃ q ∈ closure B, q ∉ X ∪ B := by
      by_contra hcon
      push Not at hcon
      have hsub : closure B ⊆ X ∪ B := hcon
      have h1 : Cardinal.mk ↥(closure B) ≤ Cardinal.mk ↥(X ∪ B) :=
        Cardinal.mk_le_mk_of_subset hsub
      have h2 : Cardinal.mk ↥(X ∪ B) ≤ Cardinal.continuum :=
        calc Cardinal.mk ↥(X ∪ B) ≤ Cardinal.mk ↥X + Cardinal.mk ↥B := Cardinal.mk_union_le _ _
          _ ≤ Cardinal.continuum + Cardinal.continuum :=
              add_le_add hXcard (hBc.le_aleph0.trans Cardinal.aleph0_le_continuum)
          _ = Cardinal.continuum := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
      rw [hcard] at h1
      exact absurd (h1.trans h2) (not_le.2 (Cardinal.cantor _))
    have hqX : q ∉ X := fun h => hqnot (Or.inl h)
    have hqB : q ∉ B := fun h => hqnot (Or.inr h)
    refine ⟨q, Or.inr hqX, accPt_iff_nhds.2 fun U hU => ?_⟩
    obtain ⟨y, hyU, hyB⟩ := mem_closure_iff_nhds.1 hqcl U hU
    exact ⟨y, ⟨hyU, hyB⟩, fun h => hqB (h ▸ hyB)⟩

/-- Passing a countable-compactness statement across a homeomorphism of the product factors. -/
private theorem not_kSpace_pair {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (hA : IsCountablyCompactSpace A) (hB : IsCountablyCompactSpace B)
    (hAB : ¬ IsCountablyCompactSpace (A × B)) :
    ¬ IsKSpace A ∧ ¬ IsKSpace B := by
  constructor
  · intro hk
    exact hAB (isCountablyCompactSpace_of_homeomorph_I3_10_19 (Homeomorph.prodComm B A)
      (isCountablyCompactSpace_prod hB hA hk))
  · intro hk
    exact hAB (isCountablyCompactSpace_prod hA hB hk)

/-! ## The statements -/

/-- Engelking 3.10.19. For the Čech–Stone compactification `βℕ` of the discrete space `ℕ`, there are
subsets `X`, `Y` of `βℕ` with `X ∪ Y = βℕ` and `X ∩ Y = ℕ` (the image of `ℕ` under the embedding), such that
`X` and `Y` are countably compact Tychonoff spaces, while their Cartesian product is not countably compact.
The book builds `X` and `Y` by a transfinite recursion; here only the existence of such a pair is stated. -/
theorem exists_countablyCompact_tychonoff_pair_prod_not_countablyCompact (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧
      X ∩ Y = range (betaCompactification ℕ hN).c ∧
      (IsTychonoff ↥X ∧ IsCountablyCompactSpace ↥X) ∧
      (IsTychonoff ↥Y ∧ IsCountablyCompactSpace ↥Y) ∧
      ¬ IsCountablyCompactSpace (↥X × ↥Y) := by
  obtain ⟨X, Y, hu, hi, -, hX, hY⟩ := exists_pair hN
  exact ⟨X, Y, hu, hi,
    ⟨isTychonoff_of_subset X, isCountablyCompactSpace_of_countable_accPt hX⟩,
    ⟨isTychonoff_of_subset Y, isCountablyCompactSpace_of_countable_accPt hY⟩,
    @not_isCountablyCompactSpace_prod (betaCompactification ℕ hN).Y _ (betaCompactification ℕ hN).t2
      (betaCompactification ℕ hN).c (betaCompactification ℕ hN).isEmbedding.injective
      (fun n => isOpen_singleton_stoneCechUnit_I3_10_19 n) _ _ hi⟩

/-- Engelking 3.10.19 (remark in the proof). In the same pair, `X` has cardinality at most the continuum.
This is the cardinality estimate used in the book's construction. -/
theorem exists_countablyCompact_tychonoff_pair_card_le_continuum (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧
      X ∩ Y = range (betaCompactification ℕ hN).c ∧
      (IsTychonoff ↥X ∧ IsCountablyCompactSpace ↥X) ∧
      (IsTychonoff ↥Y ∧ IsCountablyCompactSpace ↥Y) ∧
      Cardinal.mk ↥X ≤ Cardinal.continuum := by
  obtain ⟨X, Y, hu, hi, hcard, hX, hY⟩ := exists_pair hN
  exact ⟨X, Y, hu, hi,
    ⟨isTychonoff_of_subset X, isCountablyCompactSpace_of_countable_accPt hX⟩,
    ⟨isTychonoff_of_subset Y, isCountablyCompactSpace_of_countable_accPt hY⟩, hcard⟩

/-- Engelking 3.10.19 (remark at the end of the proof). In the same pair, neither `X` nor `Y` is a
k-space, and neither is Čech-complete. -/
theorem exists_countablyCompact_tychonoff_pair_not_kSpace_not_cechComplete (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧
      X ∩ Y = range (betaCompactification ℕ hN).c ∧
      (IsTychonoff ↥X ∧ IsCountablyCompactSpace ↥X) ∧
      (IsTychonoff ↥Y ∧ IsCountablyCompactSpace ↥Y) ∧
      ¬ IsKSpace ↥X ∧ ¬ IsKSpace ↥Y ∧
      ¬ IsCechComplete ↥X ∧ ¬ IsCechComplete ↥Y := by
  obtain ⟨X, Y, hu, hi, -, hX, hY⟩ := exists_pair hN
  have hXc := isCountablyCompactSpace_of_countable_accPt hX
  have hYc := isCountablyCompactSpace_of_countable_accPt hY
  have hnp := @not_isCountablyCompactSpace_prod (betaCompactification ℕ hN).Y _ (betaCompactification ℕ hN).t2
    (betaCompactification ℕ hN).c (betaCompactification ℕ hN).isEmbedding.injective
    (fun n => isOpen_singleton_stoneCechUnit_I3_10_19 n) _ _ hi
  obtain ⟨hkX, hkY⟩ := not_kSpace_pair hXc hYc hnp
  exact ⟨X, Y, hu, hi, ⟨isTychonoff_of_subset X, hXc⟩, ⟨isTychonoff_of_subset Y, hYc⟩,
    hkX, hkY, fun h => hkX (isKSpace_of_isCechComplete h),
    fun h => hkY (isKSpace_of_isCechComplete h)⟩

end Engelking

end I3_10_19

section I3_10_35

open Set Topology Filter
namespace Engelking

universe u

/-- Diagonal subsequence machinery: `subSeq ψ k` is the composite of the first `k` extraction maps
`ψ 0 _, ψ 1 _, …`, each applied to the subsequence produced so far. -/
private def subSeq (ψ : ℕ → (ℕ → ℕ) → ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0 => id
  | k + 1 => subSeq ψ k ∘ ψ k (subSeq ψ k)

/-- A strictly increasing self-map of `ℕ` dominates the identity. -/
private lemma le_of_strictMono_nat {f : ℕ → ℕ} (hf : StrictMono f) (n : ℕ) : n ≤ f n := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (hf (Nat.lt_succ_self n)))

private lemma subSeq_strictMono {ψ : ℕ → (ℕ → ℕ) → ℕ → ℕ} (hψ : ∀ k φ, StrictMono (ψ k φ)) :
    ∀ k, StrictMono (subSeq ψ k)
  | 0 => strictMono_id
  | k + 1 => (subSeq_strictMono hψ k).comp (hψ k _)

/-- The diagonal `n ↦ subSeq ψ n n` is strictly increasing. -/
private lemma subSeq_diag_strictMono {ψ : ℕ → (ℕ → ℕ) → ℕ → ℕ} (hψ : ∀ k φ, StrictMono (ψ k φ)) :
    StrictMono (fun n => subSeq ψ n n) := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  have h1 : subSeq ψ n n < subSeq ψ n (n + 1) := subSeq_strictMono hψ n (Nat.lt_succ_self n)
  have h2 : subSeq ψ n (n + 1) ≤ subSeq ψ n (ψ n (subSeq ψ n) (n + 1)) :=
    (subSeq_strictMono hψ n).monotone (le_of_strictMono_nat (hψ n (subSeq ψ n)) (n + 1))
  exact lt_of_lt_of_le h1 h2

/-- Every later stage is a reindexing of an earlier one. -/
private lemma subSeq_add {ψ : ℕ → (ℕ → ℕ) → ℕ → ℕ} (hψ : ∀ k φ, StrictMono (ψ k φ)) (k : ℕ) :
    ∀ j, ∃ ρ : ℕ → ℕ, StrictMono ρ ∧ subSeq ψ (k + j) = subSeq ψ k ∘ ρ
  | 0 => ⟨id, strictMono_id, rfl⟩
  | j + 1 => by
      obtain ⟨ρ, hρ, heq⟩ := subSeq_add hψ k j
      refine ⟨ρ ∘ ψ (k + j) (subSeq ψ (k + j)), hρ.comp (hψ _ _), ?_⟩
      have hsucc : subSeq ψ (k + (j + 1)) = subSeq ψ (k + j) ∘ ψ (k + j) (subSeq ψ (k + j)) := rfl
      rw [hsucc, heq]
      rfl

/-- Engelking 3.10.35. A countable product of sequentially compact spaces is sequentially compact. The
product carries the Cartesian (product) topology, which is Mathlib's `Pi` topology on `∀ i, X i`. -/
theorem isSequentiallyCompactSpace_pi_countable {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (h : ∀ i, IsSequentiallyCompactSpace (X i)) :
    IsSequentiallyCompactSpace (∀ i, X i) := by
  classical
  rw [isSequentiallyCompactSpace_iff]
  have : ∀ i, T2Space (X i) := fun i => (h i).1
  refine ⟨inferInstance, ⟨fun z _ => ?_⟩⟩
  -- Each coordinate has a convergent subsequence along any given subsequence.
  have hstep : ∀ (k : ℕ) (φ : ℕ → ℕ), ∃ ψ : ℕ → ℕ, StrictMono ψ ∧
      ∃ a : X k, Tendsto (fun n => z (φ (ψ n)) k) atTop (𝓝 a) := by
    intro k φ
    have := (h k).2
    obtain ⟨a, ψ, hψ, ha⟩ := SeqCompactSpace.tendsto_subseq (fun n => z (φ n) k)
    exact ⟨ψ, hψ, a, ha⟩
  choose ψ hψmono a ha using hstep
  refine ⟨fun i => a i (subSeq ψ i), mem_univ _, fun n => subSeq ψ n n,
    subSeq_diag_strictMono hψmono, ?_⟩
  rw [tendsto_pi_nhds]
  intro k
  have hg : Tendsto (fun m => z (subSeq ψ (k + 1) m) k) atTop (𝓝 (a k (subSeq ψ k))) :=
    ha k (subSeq ψ k)
  -- Diagonal terms from stage `k+1` on are terms of the stage-`(k+1)` subsequence, shifted forward.
  have key : ∀ n, k + 1 ≤ n → ∃ m, n ≤ m ∧ subSeq ψ n n = subSeq ψ (k + 1) m := by
    intro n hn
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hn
    obtain ⟨ρ, hρ, heq⟩ := subSeq_add hψmono (k + 1) j
    refine ⟨ρ (k + 1 + j), le_of_strictMono_nat hρ _, ?_⟩
    rw [heq, Function.comp_apply]
  rw [tendsto_nhds]
  intro s hs hmem
  obtain ⟨M, hM⟩ := eventually_atTop.1 (tendsto_nhds.1 hg s hs hmem)
  refine eventually_atTop.2 ⟨M + (k + 1), fun n hn => ?_⟩
  obtain ⟨m, hnm, hd⟩ := key n (by omega)
  show z (subSeq ψ n n) k ∈ s
  rw [hd]
  exact hM m (by omega)

end Engelking

end I3_10_35

section I3_10_38

open Set Topology
namespace Engelking

universe u

-- `Engelking.isTychonoff_nat` is also declared, with the same statement, in `Engelking.Ch3.S3_8.I3_8_D_lindelof_not_k_space`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

/-! ### Helpers on `βℕ` (auxiliary, private) -/

/-- Transfer of sequential compactness along a continuous surjection. -/
private lemma seqCompact_of_surj {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] (f : X → Y) (hf : Continuous f) (hs : Function.Surjective f) :
    SeqCompactSpace Y := by
  refine ⟨?_⟩
  have h := IsSeqCompact.range (f := f) hf.seqContinuous
  rwa [hs.range_eq] at h

/-- Transfer of sequential compactness along a homeomorphism. -/
private lemma seqCompact_transfer_homeo {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) (hX : IsSequentiallyCompactSpace X) : IsSequentiallyCompactSpace Y := by
  obtain ⟨h2, h3⟩ := hX
  have := h3
  exact ⟨h.symm.isEmbedding.t2Space, seqCompact_of_surj h h.continuous h.surjective⟩

/-- A subspace-embedding of a sequentially compact space onto a closed set of its image gives a
sequentially compact domain (the closed-subspace argument of 3.10.33 applied through the embedding). -/
private lemma seqCompact_of_embedding_range {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [SeqCompactSpace Z] (e : Y → Z) (he : IsEmbedding e) (hr : IsClosed (Set.range e)) :
    SeqCompactSpace Y := by
  refine ⟨?_⟩
  intro x _
  obtain ⟨q, φ, hφ, hq⟩ := SeqCompactSpace.tendsto_subseq (fun n => e (x n))
  have hmem : q ∈ Set.range e :=
    hr.mem_of_tendsto hq (Filter.Eventually.of_forall fun n => ⟨x (φ n), rfl⟩)
  obtain ⟨p, rfl⟩ := hmem
  exact ⟨p, mem_univ _, φ, hφ, he.isInducing.tendsto_nhds_iff.2 hq⟩

/-- The disjointness of closures in `βℕ` of images of disjoint sets of `ℕ` (the indicator of one of
the sets extends continuously over `βℕ`). -/
private lemma disjoint_closure_image_aux (A B : Set ℕ) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  let h : ℕ → unitInterval := A.indicator fun _ => 1
  have hh : Continuous h := _root_.continuous_of_discreteTopology
  let H := stoneCechExtend hh
  have hHc : Continuous H := continuous_stoneCechExtend hh
  have hHu : ∀ n, H (stoneCechUnit n) = h n := fun n => stoneCechExtend_stoneCechUnit hh n
  have hA : closure (stoneCechUnit '' A) ⊆ {z | H z = 1} := by
    apply closure_minimal _ (isClosed_eq hHc continuous_const)
    rintro _ ⟨n, hn, rfl⟩
    show H (stoneCechUnit n) = 1
    rw [hHu]
    exact Set.indicator_of_mem hn (fun _ => (1 : unitInterval))
  have hB : closure (stoneCechUnit '' B) ⊆ {z | H z = 0} := by
    apply closure_minimal _ (isClosed_eq hHc continuous_const)
    rintro _ ⟨n, hn, rfl⟩
    show H (stoneCechUnit n) = 0
    rw [hHu]
    exact Set.indicator_of_notMem (fun hnA => Set.disjoint_left.1 hAB hnA hn) (fun _ => (1 : unitInterval))
  rw [Set.disjoint_left]
  intro z h1 h2
  have e1 : H z = 1 := hA h1
  have e2 : H z = 0 := hB h2
  rw [e1] at e2
  exact one_ne_zero e2

/-- The two closures `cl(c[A])` and `cl(c[Aᶜ])` cover `βℕ`. -/
private lemma union_closure_image_compl (A : Set ℕ) :
    closure (stoneCechUnit '' A) ∪ closure (stoneCechUnit '' Aᶜ) = univ := by
  rw [← closure_union, ← Set.image_union, Set.union_compl_self, Set.image_univ]
  exact denseRange_stoneCechUnit.closure_range

/-- The closure of the image of a subset of `ℕ` in `βℕ` is open (hence clopen). -/
private lemma isOpen_closure_image (A : Set ℕ) : IsOpen (closure (stoneCechUnit '' A)) := by
  have hdisj := disjoint_closure_image_aux A Aᶜ disjoint_compl_right
  have hcompl : (closure (stoneCechUnit '' A))ᶜ = closure (stoneCechUnit '' Aᶜ) := by
    ext z
    have hz : z ∈ closure (stoneCechUnit '' A) ∪ closure (stoneCechUnit '' Aᶜ) := by
      rw [union_closure_image_compl]
      exact mem_univ z
    constructor
    · intro hz'
      exact hz.resolve_left hz'
    · intro hz' hz''
      exact Set.disjoint_left.1 hdisj hz'' hz'
  exact isClosed_compl_iff.1 (by rw [hcompl]; exact isClosed_closure)

/-- Two distinct points of `βℕ` are separated by the closure of the image of some `A ⊆ ℕ`. -/
private lemma exists_betaSep (p q : StoneCech ℕ) (hpq : p ≠ q) :
    ∃ A : Set ℕ, p ∈ closure (stoneCechUnit '' A) ∧ q ∉ closure (stoneCechUnit '' A) := by
  obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := p))
    (isClosed_singleton (x := q)) (Set.disjoint_singleton.2 hpq)
  have hgp : g p = 0 := hg0 (Set.mem_singleton p)
  have hgq : g q = 1 := hg1 (Set.mem_singleton q)
  have hU : IsOpen {z | g z < 1 / 2} := isOpen_lt g.continuous continuous_const
  have hpU : p ∈ {z | g z < 1 / 2} := by
    show g p < 1 / 2
    rw [hgp]
    norm_num
  refine ⟨{n : ℕ | g (stoneCechUnit n) < 1 / 2}, ?_, ?_⟩
  · refine closure_mono ?_ (Dense.open_subset_closure_inter denseRange_stoneCechUnit hU hpU)
    rintro _ ⟨hz, n, rfl⟩
    exact ⟨n, hz, rfl⟩
  · intro hq
    have hsub : stoneCechUnit '' {n : ℕ | g (stoneCechUnit n) < 1 / 2} ⊆ {z | g z ≤ 1 / 2} := by
      rintro _ ⟨n, hn, rfl⟩
      exact le_of_lt (show g (stoneCechUnit n) < 1 / 2 from hn)
    have h := closure_minimal hsub (isClosed_le g.continuous continuous_const) hq
    have h' : g q ≤ 1 / 2 := h
    rw [hgq] at h'
    norm_num at h'

/-- A Boolean value viewed as a point of the two-point space `D` (the same underlying type). -/
private def ofBool (b : Bool) : TwoPoint := b

private lemma ofBool_ne : ofBool true ≠ ofBool false := fun h => by cases h

open scoped Classical in
/-- The coordinate `p ↦ [p ∈ cl(c[E])]` with values in the two-point space. -/
private noncomputable def betaCoord (E : Set ℕ) (p : StoneCech ℕ) : TwoPoint :=
  ofBool (if p ∈ closure (stoneCechUnit '' E) then true else false)

private lemma betaCoord_eq_true (A : Set ℕ) (p : StoneCech ℕ) :
    betaCoord A p = ofBool true ↔ p ∈ closure (stoneCechUnit '' A) := by
  unfold betaCoord
  split_ifs with h
  · exact ⟨fun _ => h, fun _ => rfl⟩
  · exact ⟨fun H => absurd H.symm ofBool_ne, fun H => absurd H h⟩

private lemma betaCoord_eq_false (A : Set ℕ) (p : StoneCech ℕ) :
    betaCoord A p = ofBool false ↔ p ∉ closure (stoneCechUnit '' A) := by
  unfold betaCoord
  split_ifs with h
  · exact ⟨fun H => absurd H ofBool_ne, fun H => absurd h H⟩
  · exact ⟨fun _ => h, fun _ => rfl⟩

/-- Each coordinate `betaCoord A` is continuous, since `cl(c[A])` is clopen. -/
private lemma continuous_betaCoord (A : Set ℕ) : Continuous (betaCoord A) := by
  refine continuous_discrete_rng.2 fun b => ?_
  by_cases hb : b = ofBool true
  · have hpre : betaCoord A ⁻¹' {b} = closure (stoneCechUnit '' A) := by
      ext p
      rw [Set.mem_preimage, Set.mem_singleton_iff, hb]
      exact betaCoord_eq_true A p
    rw [hpre]
    exact isOpen_closure_image A
  · have hb' : b = ofBool false := by
      obtain h | h := Bool.eq_false_or_eq_true (b : Bool)
      · exact absurd (show b = ofBool true from h) hb
      · exact h
    have hpre : betaCoord A ⁻¹' {b} = (closure (stoneCechUnit '' A))ᶜ := by
      ext p
      rw [Set.mem_preimage, Set.mem_singleton_iff, hb']
      exact betaCoord_eq_false A p
    rw [hpre]
    exact isOpen_compl_iff.2 isClosed_closure

open scoped Classical in
/-- The embedding of `βℕ` into the Cantor cube, indexed by subsets of `ℕ` through a bijection. -/
private noncomputable def betaEmb (E : Cardinal.continuum.{0}.out ≃ Set ℕ) (p : StoneCech ℕ) :
    CantorCube (Cardinal.continuum.{0}) :=
  fun i => betaCoord (E i) p

private lemma betaEmb_isEmbedding (E : Cardinal.continuum.{0}.out ≃ Set ℕ) :
    IsEmbedding (betaEmb E) := by
  have hc : Continuous (betaEmb E) := continuous_pi fun i => continuous_betaCoord (E i)
  have hi : Function.Injective (betaEmb E) := by
    intro p q h
    by_contra hpq
    obtain ⟨A, hpA, hqA⟩ := exists_betaSep p q hpq
    obtain ⟨i, hi⟩ := E.surjective A
    have h' : betaCoord (E i) p = betaCoord (E i) q := congrFun h i
    rw [hi, (betaCoord_eq_true A p).2 hpA, (betaCoord_eq_false A q).2 hqA] at h'
    exact ofBool_ne h'
  exact (hc.isClosedEmbedding hi).isEmbedding

/-- Engelking 3.10.38, the claim that the Čech–Stone compactification `βℕ` is not sequentially compact
(this is the consequence of Corollary 3.6.15 that the item records). -/
theorem not_isSequentiallyCompactSpace_betaN :
    ¬ IsSequentiallyCompactSpace (betaCompactification ℕ isTychonoff_nat).Y := by
  rintro ⟨-, hsc⟩
  obtain ⟨a, φ, hφ, hlim⟩ :=
    SeqCompactSpace.tendsto_subseq (fun n : ℕ => (betaCompactification ℕ isTychonoff_nat).c n)
  have hinj : Function.Injective (fun i => (betaCompactification ℕ isTychonoff_nat).c (φ i)) :=
    (betaCompactification ℕ isTychonoff_nat).isEmbedding.injective.comp hφ.injective
  exact not_exists_injective_tendsto_stoneCech_nat
    ⟨fun i => (betaCompactification ℕ isTychonoff_nat).c (φ i), a, hinj, hlim⟩

/-- Engelking 3.10.38, direct argument: the sequence `1, 2, …` of points of `βℕ` (the images under the
embedding `c` of the natural numbers) has no convergent subsequence. Here the sequence is indexed from
`0` as `n ↦ c n`, and a subsequence is `i ↦ c (k i)` for a strictly increasing `k`. -/
theorem not_exists_tendsto_subsequence_betaN :
    ∀ k : ℕ → ℕ, StrictMono k →
      ¬ ∃ p : (betaCompactification ℕ isTychonoff_nat).Y,
        Filter.Tendsto (fun i => (betaCompactification ℕ isTychonoff_nat).c (k i)) Filter.atTop (𝓝 p) := by
  rintro k hk ⟨p, hp⟩
  have hdisj := disjoint_closure_image_aux (k '' {i | Even i}) (k '' {i | Odd i})
    (by
      rw [Set.disjoint_left]
      rintro n ⟨i, hi, rfl⟩ ⟨j, hj, hij⟩
      have : i = j := hk.injective hij.symm
      subst this
      exact (Nat.not_even_iff_odd.2 hj) hi)
  have h2 : StrictMono (fun i : ℕ => 2 * i) := fun a b h => by
    show 2 * a < 2 * b
    omega
  have h2' : StrictMono (fun i : ℕ => 2 * i + 1) := fun a b h => by
    show 2 * a + 1 < 2 * b + 1
    omega
  have hE : Filter.Tendsto (fun i : ℕ => (betaCompactification ℕ isTychonoff_nat).c (k (2 * i)))
      Filter.atTop (𝓝 p) := hp.comp h2.tendsto_atTop
  have hO : Filter.Tendsto (fun i : ℕ => (betaCompactification ℕ isTychonoff_nat).c (k (2 * i + 1)))
      Filter.atTop (𝓝 p) := hp.comp h2'.tendsto_atTop
  have hpE : p ∈ closure ((betaCompactification ℕ isTychonoff_nat).c '' (k '' {i | Even i})) :=
    mem_closure_of_tendsto hE
      (Filter.Eventually.of_forall fun i => ⟨k (2 * i), ⟨2 * i, even_two_mul i, rfl⟩, rfl⟩)
  have hpO : p ∈ closure ((betaCompactification ℕ isTychonoff_nat).c '' (k '' {i | Odd i})) :=
    mem_closure_of_tendsto hO
      (Filter.Eventually.of_forall fun i => ⟨k (2 * i + 1), ⟨2 * i + 1, odd_two_mul_add_one i, rfl⟩, rfl⟩)
  exact Set.disjoint_left.1 hdisj hpE hpO

/-- Engelking 3.10.38, the step used in the direct argument: for a strictly increasing `k`, the sets
`A = {k₁, k₃, k₅, …}` and `B = {k₂, k₄, k₆, …}` (positions taken from the index parity) have disjoint
closures in `βℕ`. -/
theorem disjoint_closures_even_odd_betaN :
    ∀ k : ℕ → ℕ, StrictMono k →
      Disjoint
        (closure ((betaCompactification ℕ isTychonoff_nat).c '' (k '' {i | Even i})))
        (closure ((betaCompactification ℕ isTychonoff_nat).c '' (k '' {i | Odd i}))) := by
  intro k hk
  refine disjoint_closure_image_aux _ _ ?_
  rw [Set.disjoint_left]
  rintro n ⟨i, hi, rfl⟩ ⟨j, hj, hij⟩
  have : i = j := hk.injective hij.symm
  subst this
  exact (Nat.not_even_iff_odd.2 hj) hi

/-- Engelking 3.10.38, Example 3.6.20 as used here: the Čech–Stone compactification `βℕ` admits a
topological embedding into the Cantor cube `D^𝔠`. -/
theorem exists_isEmbedding_betaN_cantorCube :
    ∃ e : (betaCompactification ℕ isTychonoff_nat).Y → CantorCube (Cardinal.continuum.{0}),
      IsEmbedding e := by
  obtain ⟨E⟩ : Nonempty (Cardinal.continuum.{0}.out ≃ Set ℕ) := Cardinal.eq.1 (by simp)
  exact ⟨betaEmb E, betaEmb_isEmbedding E⟩

/-- Engelking 3.10.38, the two-point discrete space `D` is sequentially compact (a finite Hausdorff
space in which every sequence has a constant subsequence). -/
theorem isSequentiallyCompactSpace_twoPoint : IsSequentiallyCompactSpace TwoPoint := by
  have : Finite TwoPoint := inferInstanceAs (Finite Bool)
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.10.38, the Cantor cube `D^𝔠` is not sequentially compact. This follows from the
embedding of `βℕ` into `D^𝔠` and Theorem 3.10.33 (closed subspaces of sequentially compact spaces). -/
theorem not_isSequentiallyCompactSpace_cantorCube :
    ¬ IsSequentiallyCompactSpace (CantorCube (Cardinal.continuum.{0})) := by
  rintro hcc
  obtain ⟨e, he⟩ := exists_isEmbedding_betaN_cantorCube
  have hcl : IsClosed (Set.range e) := (isCompact_range he.continuous).isClosed
  have : SeqCompactSpace (CantorCube (Cardinal.continuum.{0})) := hcc.2
  exact not_isSequentiallyCompactSpace_betaN ⟨he.t2Space, seqCompact_of_embedding_range e he hcl⟩

/-- Engelking 3.10.38, the countability assumption in Theorem 3.10.35 cannot be dropped: there is an
uncountable family of sequentially compact spaces whose Cartesian product is not sequentially compact. -/
theorem exists_uncountable_product_not_isSequentiallyCompactSpace :
    ∃ (I : Type) (_ : ¬ Countable I) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)),
      (∀ i, IsSequentiallyCompactSpace (X i)) ∧ ¬ IsSequentiallyCompactSpace (∀ i, X i) := by
  have hnc : ¬ Countable Cardinal.continuum.{0}.out := by
    intro hc
    have h1 := Cardinal.mk_le_aleph0_iff.2 hc
    rw [Cardinal.mk_out] at h1
    exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)
  exact ⟨Cardinal.continuum.{0}.out, hnc, fun _ => TwoPoint, fun _ => inferInstance,
    fun _ => isSequentiallyCompactSpace_twoPoint, not_isSequentiallyCompactSpace_cantorCube⟩

/-! ### Finite restriction systems (auxiliary, private) -/

open scoped Classical in
/-- The bonding map of the restriction system on finite sets: restrict a point of `∏_{s∈σ} D` to the
coordinates in `ρ`, with the value `false` on coordinates outside `σ` (only used when `ρ ≰ σ`). -/
private noncomputable def finBond {α : Type} (σ ρ : Finset α) (x : ↥σ → TwoPoint) : ↥ρ → TwoPoint :=
  fun s => if h : s.1 ∈ σ then x ⟨s.1, h⟩ else ofBool false

private lemma finBond_apply {α : Type} (σ ρ : Finset α) (x : ↥σ → TwoPoint) (s : ↥ρ) (hs : s.1 ∈ σ) :
    finBond σ ρ x s = x ⟨s.1, hs⟩ := by
  simp [finBond, hs]

open scoped Classical in
/-- The inverse system of finite restrictions of `D^α` (Engelking 2.5.3 in the form used here). -/
private noncomputable def finSystem_I3_10_38 (α : Type) :
    InverseSystem (Finset α) (fun σ : Finset α => ↥σ → TwoPoint) where
  bond := finBond
  continuous_bond σ ρ h := by
    refine continuous_pi fun s => ?_
    have hfun : (fun x : ↥σ → TwoPoint => finBond σ ρ x s) = fun x => x ⟨s.1, h s.2⟩ :=
      funext fun x => finBond_apply σ ρ x s (h s.2)
    rw [hfun]
    exact continuous_apply _
  bond_comp σ ρ τ hτρ hρσ := funext fun x => funext fun s => by
    rw [Function.comp_apply, finBond_apply ρ τ _ s (hτρ s.2),
      finBond_apply σ ρ x ⟨s.1, hτρ s.2⟩ (hρσ (hτρ s.2)), finBond_apply σ τ x s (hρσ (hτρ s.2))]
  bond_self σ := funext fun x => funext fun s => finBond_apply σ σ x s s.2
  directed σ ρ := ⟨σ ∪ ρ, Finset.subset_union_left, Finset.subset_union_right⟩

/-- The limit of the finite restriction system is homeomorphic to the product `D^α`, by evaluating a
thread at the singletons (Engelking 2.5.3). -/
private noncomputable def finLimitHomeo (α : Type) : (finSystem_I3_10_38 α).Limit ≃ₜ (α → TwoPoint) where
  toFun x := fun a => x.1 {a} ⟨a, Finset.mem_singleton_self a⟩
  invFun y := ⟨fun σ t => y t.1, fun σ ρ h => funext fun t =>
    finBond_apply σ ρ (fun t' => y t'.1) t (h t.2)⟩
  left_inv x := by
    apply Subtype.ext
    funext σ t
    have hsub : ({t.1} : Finset α) ≤ σ := Finset.singleton_subset_iff.2 t.2
    have h1 : (finSystem_I3_10_38 α).bond σ {t.1} (x.1 σ) ⟨t.1, Finset.mem_singleton_self _⟩ =
        x.1 {t.1} ⟨t.1, Finset.mem_singleton_self _⟩ :=
      congrFun (x.2 σ {t.1} hsub) _
    have h2 : finBond σ {t.1} (x.1 σ) ⟨t.1, Finset.mem_singleton_self _⟩ = x.1 σ ⟨t.1, t.2⟩ :=
      finBond_apply σ {t.1} (x.1 σ) _ t.2
    exact (h2.symm.trans h1).symm
  right_inv _ := rfl
  continuous_toFun :=
    continuous_pi fun a => (continuous_apply _).comp ((continuous_apply _).comp continuous_subtypeVal)
  continuous_invFun :=
    Continuous.subtype_mk (continuous_pi fun σ => continuous_pi fun t => continuous_apply t.1) _

/-- Engelking 3.10.38, the limit of an inverse system of sequentially compact spaces need not be
sequentially compact. -/
theorem exists_inverseSystem_limit_not_isSequentiallyCompactSpace :
    ∃ (Idx : Type) (_ : Preorder Idx) (X : Idx → Type) (_ : ∀ σ, TopologicalSpace (X σ))
      (S : InverseSystem Idx X),
      (∀ σ, IsSequentiallyCompactSpace (X σ)) ∧ ¬ IsSequentiallyCompactSpace S.Limit := by
  have : Finite TwoPoint := inferInstanceAs (Finite Bool)
  refine ⟨Finset Cardinal.continuum.{0}.out, inferInstance, fun σ => ↥σ → TwoPoint,
    fun σ => inferInstance, finSystem_I3_10_38 Cardinal.continuum.{0}.out,
    fun σ => ⟨inferInstance, inferInstance⟩, ?_⟩
  intro h
  have hsc : SeqCompactSpace (finSystem_I3_10_38 Cardinal.continuum.{0}.out).Limit := h.2
  have hC : SeqCompactSpace (Cardinal.continuum.{0}.out → TwoPoint) :=
    seqCompact_of_surj (finLimitHomeo Cardinal.continuum.{0}.out)
      (finLimitHomeo Cardinal.continuum.{0}.out).continuous
      (finLimitHomeo Cardinal.continuum.{0}.out).surjective
  exact not_isSequentiallyCompactSpace_cantorCube ⟨inferInstance, hC⟩

/-- Engelking 3.10.38, the limit of an inverse sequence of sequentially compact spaces is sequentially
compact. This follows from Theorems 3.10.33 and 3.10.35. -/
theorem isSequentiallyCompactSpace_limit_of_inverseSequence {X : ℕ+ → Type u}
    [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (hX : ∀ i, IsSequentiallyCompactSpace (X i)) :
    IsSequentiallyCompactSpace S.Limit := by
  let e : ℕ ≃ ℕ+ := Equiv.pnatEquivNat.symm
  have hZ : IsSequentiallyCompactSpace (∀ n, X (e n)) :=
    isSequentiallyCompactSpace_pi_countable (fun n => hX (e n))
  have hP : IsSequentiallyCompactSpace (∀ j, X j) :=
    seqCompact_transfer_homeo (Homeomorph.piCongrLeft (Y := X) e) hZ
  have hM : IsClosed {x : ∀ j, X j | S.IsThread x} := by
    have hset : {x : ∀ j, X j | S.IsThread x} =
        ⋂ σ, ⋂ ρ, ⋂ (_ : ρ ≤ σ), {x : ∀ j, X j | S.bond σ ρ (x σ) = x ρ} := by
      ext x
      simp [InverseSystem.IsThread]
    rw [hset]
    refine isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_iInter fun h => ?_
    have := (hX ρ).1
    exact isClosed_eq ((S.continuous_bond σ ρ h).comp (continuous_apply σ)) (continuous_apply ρ)
  exact isSequentiallyCompactSpace_of_isClosed hP _ hM

end Engelking

end I3_10_38

section I3_11_5

open Set Topology

namespace Engelking

universe u

/-- Private helper: a closed embedding into `ι → ℝ` (with `ι` in the universe `u`) gives a closed
embedding into a power `RealPower m` of the real line, with `m` the cardinality of `ι`. This
reindexes the coordinates along `ι ≃ (#ι).out`. -/
private theorem i3115_exists_realPower_of_isClosedEmbedding {X : Type u} [TopologicalSpace X]
    {ι : Type u} {P : X → (ι → ℝ)} (hP : IsClosedEmbedding P) :
    ∃ (m : Cardinal.{u}) (f : X → RealPower m), IsEmbedding f ∧ IsClosed (Set.range f) := by
  let Q : (ι → ℝ) ≃ₜ RealPower (Cardinal.mk ι) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk ι).out => ℝ)
      (Cardinal.outMkEquiv (α := ι)).symm
  refine ⟨Cardinal.mk ι, Q ∘ P, Q.isEmbedding.comp hP.isEmbedding, ?_⟩
  rw [Set.range_comp]
  exact Q.isClosed_image.2 hP.isClosed_range

/-- Engelking 3.11.5. A Cartesian product of a family of nonempty spaces is realcompact exactly when
each factor is realcompact. -/
theorem isRealcompactSpace_pi_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsRealcompactSpace (∀ s, X s) ↔ ∀ s, IsRealcompactSpace (X s) := by
  classical
  constructor
  · intro h s
    obtain ⟨m, f, hfe, hfc⟩ :=
      (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp h
    -- the product is Tychonoff, in particular `T₁`; every factor embeds in it, so is `T₁` too
    have : T1Space (∀ t, X t) := h.isTychonoff.1
    -- a base point `c` of the product; each factor sits in the product as the fibre through `c`
    let c : ∀ t, X t := fun t => (hne t).some
    have hemb : ∀ t, IsEmbedding (fun x : X t => Function.update c t x) := fun t =>
      Function.LeftInverse.isEmbedding (f := fun y : (∀ t, X t) => y t) (by intro x; simp)
        (continuous_apply t) (continuous_const.update t continuous_id)
    have hT1 : ∀ t, T1Space (X t) := fun t => (hemb t).t1Space
    have hi := hemb s
    -- this fibre is closed in the product, since it is cut out by the coordinates `t ≠ s`
    have hCl : IsClosed (Set.range (fun x : X s => Function.update c s x)) := by
      have key : Set.range (fun x : X s => Function.update c s x) =
          ⋂ t, ⋂ (_ : t ≠ s), (fun y : (∀ t, X t) => y t) ⁻¹' {c t} := by
        ext y
        simp only [Set.mem_range, Set.mem_iInter, Set.mem_preimage, Set.mem_singleton_iff]
        constructor
        · rintro ⟨x, rfl⟩ t ht
          rw [Function.update_of_ne ht]
        · intro hy
          refine ⟨y s, ?_⟩
          funext t
          by_cases ht : t = s
          · subst ht
            simp
          · rw [Function.update_of_ne ht]
            exact (hy t ht).symm
      rw [key]
      exact isClosed_iInter fun t => isClosed_iInter fun _ => by
        have := hT1 t
        exact isClosed_singleton.preimage (continuous_apply t)
    have hfE : IsClosedEmbedding f := ⟨hfe, hfc⟩
    refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
      ⟨m, fun x => f (Function.update c s x), hfe.comp hi, ?_⟩
    rw [show (fun x : X s => f (Function.update c s x)) =
        f ∘ (fun x : X s => Function.update c s x) from rfl, Set.range_comp]
    exact hfE.isClosedMap _ hCl
  · intro h
    choose m f hfe hfc using fun s =>
      (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp (h s)
    -- reindex the coordinates of all the powers `RealPower (m s)` by pairs `⟨s, t⟩`
    let Ψ : (∀ s, (m s).out → ℝ) ≃ₜ ((Σ s, (m s).out) → ℝ) :=
      { toEquiv :=
          { toFun := fun g p => g p.1 p.2
            invFun := fun h s t => h ⟨s, t⟩
            left_inv := fun g => rfl
            right_inv := fun h => funext fun p => rfl }
        continuous_toFun := continuous_pi fun p =>
          (continuous_apply p.2).comp (continuous_apply p.1)
        continuous_invFun := continuous_pi fun s => continuous_pi fun t =>
          continuous_apply (⟨s, t⟩ : Σ s, (m s).out) }
    have hPi : IsClosedEmbedding (Pi.map f) :=
      IsClosedEmbedding.piMap fun s => ⟨hfe s, hfc s⟩
    have hP : IsClosedEmbedding (Ψ ∘ Pi.map f) := Ψ.isClosedEmbedding.comp hPi
    exact (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
      (i3115_exists_realPower_of_isClosedEmbedding hP)

end Engelking

end I3_11_5

section I3_11_7

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.11.7. An intersection of a nonempty family of realcompact subspaces of a
topological space is realcompact, with the subspace topology. The nonemptiness of the index
set is the degenerate-case hypothesis of D7: for an empty family the intersection is the
whole space, which need not be realcompact. -/
theorem isRealcompactSpace_iInter_of_isRealcompactSpace {X : Type u} [TopologicalSpace X] [T2Space X]
    {S : Type v} [Nonempty S] (A : S → Set X)
    (hA : ∀ s, IsRealcompactSpace ↥(A s)) :
    IsRealcompactSpace ↥(⋂ s, A s) := by
  classical
  -- Each point of the intersection lies in every member of the family.
  have hmemT : ∀ (x : ↥(⋂ s, A s)) (t : ↥(Set.range A)), x.1 ∈ t.1 := by
    rintro x ⟨B, s, rfl⟩
    exact Set.mem_iInter.1 x.2 s
  -- The family is re-indexed by its set of members, which lives in `Type u`.
  have hfam : ∀ t : ↥(Set.range A), IsRealcompactSpace ↥(t.1) := by
    rintro ⟨B, s, rfl⟩
    exact hA s
  by_cases hne : (⋂ s, A s).Nonempty
  · obtain ⟨x0, hx0⟩ := hne
    have hne' : ∀ t : ↥(Set.range A), Nonempty ↥(t.1) :=
      fun t => ⟨⟨x0, hmemT ⟨x0, hx0⟩ t⟩⟩
    -- the product of the members is realcompact
    have hprod : IsRealcompactSpace (∀ t : ↥(Set.range A), ↥(t.1)) :=
      (isRealcompactSpace_pi_iff (X := fun t : ↥(Set.range A) => ↥(t.1)) hne').2 hfam
    obtain ⟨m, f, hf, hfc⟩ :=
      (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).1 hprod
    have hfcl : IsClosedEmbedding f := ⟨hf, hfc⟩
    obtain ⟨s0⟩ := ‹Nonempty S›
    let t0 : ↥(Set.range A) := ⟨A s0, s0, rfl⟩
    -- the diagonal map of the intersection into the product
    let δ : ↥(⋂ s, A s) → (∀ t : ↥(Set.range A), ↥(t.1)) :=
      fun x t => ⟨x.1, hmemT x t⟩
    have hδc : Continuous δ :=
      continuous_pi fun t => Continuous.subtype_mk continuous_subtypeVal (fun x => hmemT x t)
    -- the diagonal is an embedding, since its composite with one coordinate is an inclusion
    have hδe : IsEmbedding δ := by
      refine Topology.IsEmbedding.of_comp hδc (continuous_apply t0) ?_
      exact Topology.IsEmbedding.inclusion (fun x hx => hmemT ⟨x, hx⟩ t0)
    -- the diagonal has closed range, because the Hausdorff space `X` has closed diagonal
    have hδcl : IsClosed (Set.range δ) := by
      have hcoord : ∀ t t' : ↥(Set.range A),
          IsClosed {z : (∀ t : ↥(Set.range A), ↥(t.1)) | (z t).1 = (z t').1} :=
        fun t t' => isClosed_eq (f := fun z : (∀ t : ↥(Set.range A), ↥(t.1)) => (z t).1)
          (g := fun z => (z t').1)
          (continuous_subtypeVal.comp (continuous_apply t))
          (continuous_subtypeVal.comp (continuous_apply t'))
      have key : Set.range δ =
          ⋂ t : ↥(Set.range A), ⋂ t' : ↥(Set.range A),
            {z : (∀ t : ↥(Set.range A), ↥(t.1)) | (z t).1 = (z t').1} := by
        ext z
        simp only [Set.mem_range, Set.mem_iInter, Set.mem_ofPred_eq]
        constructor
        · rintro ⟨x, rfl⟩ t t'
          rfl
        · intro h
          have hx : (z t0).1 ∈ ⋂ s, A s := by
            refine Set.mem_iInter.2 fun s => ?_
            have e := h ⟨A s, s, rfl⟩ t0
            rw [← e]
            exact (z ⟨A s, s, rfl⟩).2
          refine ⟨⟨(z t0).1, hx⟩, ?_⟩
          funext t
          exact Subtype.ext (h t t0).symm
      rw [key]
      exact isClosed_iInter fun t => isClosed_iInter fun t' => hcoord t t'
    -- compose the closed embedding of the product with the diagonal
    refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).2
      ⟨m, f ∘ δ, hf.comp hδe, ?_⟩
    rw [Set.range_comp]
    exact hfcl.isClosedMap _ hδcl
  · -- the empty intersection embeds in the empty power `RealPower 0`
    have hempty : IsEmpty ↥(⋂ s, A s) := ⟨fun x => hne ⟨x.1, x.2⟩⟩
    refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).2
      ⟨0, fun x => isEmptyElim x, Topology.IsEmbedding.of_subsingleton _, ?_⟩
    rw [Set.range_eq_empty]
    exact isClosed_empty

end Engelking

end I3_11_7

section I3_11_8

open Set Topology

namespace Engelking

universe u

/-- Private helper: realcompactness is invariant under homeomorphisms. -/
private theorem i3118_realcompact_of_homeomorph {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (hX : IsRealcompactSpace X) : IsRealcompactSpace Y := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, f ∘ e.symm, hf.comp e.symm.isEmbedding, ?_⟩
  rw [e.symm.surjective.range_comp f]
  exact hfc

/-- Private helper: a space admitting a closed embedding into `ι → ℝ`, for a type `ι` in the universe
`u`, is realcompact. The coordinates are reindexed along `ι ≃ (#ι).out`. -/
private theorem i3118_isRealcompactSpace_of_closedEmbedding {Z : Type u} [TopologicalSpace Z]
    {ι : Type u} {P : Z → (ι → ℝ)} (hP : IsClosedEmbedding P) : IsRealcompactSpace Z := by
  let Q : (ι → ℝ) ≃ₜ RealPower (Cardinal.mk ι) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk ι).out => ℝ)
      (Cardinal.outMkEquiv (α := ι)).symm
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨Cardinal.mk ι, Q ∘ P, Q.isEmbedding.comp hP.isEmbedding, ?_⟩
  rw [Set.range_comp]
  exact Q.isClosed_image.2 hP.isClosed_range

/-- Private helper: the product of two realcompact spaces is realcompact. The product embeds as a
closed subspace of `RealPower m × RealPower n`, which is homeomorphic to a power of `ℝ` indexed by the
disjoint union of the two index types. -/
private theorem i3118_isRealcompactSpace_prod {X B : Type u} [TopologicalSpace X]
    [TopologicalSpace B] (hX : IsRealcompactSpace X) (hB : IsRealcompactSpace B) :
    IsRealcompactSpace (X × B) := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  obtain ⟨n, g, hg, hgc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hB
  -- the product of the two closed embeddings is a closed embedding
  have hP : IsClosedEmbedding (Prod.map f g) :=
    Topology.IsClosedEmbedding.prodMap ⟨hf, hfc⟩ ⟨hg, hgc⟩
  -- reindex the two coordinate blocks as one power of `ℝ`
  let e := (Homeomorph.sumArrowHomeomorphProdArrow (X := ℝ) (ι := m.out) (ι' := n.out)).symm
  exact i3118_isRealcompactSpace_of_closedEmbedding (P := e ∘ Prod.map f g)
    (e.isClosedEmbedding.comp hP)

/-- Engelking 3.11.8. If `f : X → Y` is continuous, `X` is realcompact and `Y` is Hausdorff, then for
every realcompact subspace `B` of `Y` the preimage `f⁻¹(B)` is realcompact (with the subspace topology). -/
theorem isRealcompactSpace_preimage_of_continuous {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] (hX : IsRealcompactSpace X) {f : X → Y} (hf : Continuous f) {B : Set Y}
    (hB : IsRealcompactSpace B) :
    IsRealcompactSpace (f ⁻¹' B) := by
  -- the product `X × B` is realcompact
  have hprod : IsRealcompactSpace (X × B) := i3118_isRealcompactSpace_prod hX hB
  -- the graph of `f` restricted to `B` is closed in `X × B`, since `Y` is Hausdorff
  have hGc : IsClosed {p : X × B | ((p.2 : B) : Y) = f p.1} :=
    isClosed_eq (continuous_subtypeVal.comp continuous_snd) (hf.comp continuous_fst)
  -- so the graph is realcompact by 3.11.4
  have hG : IsRealcompactSpace {p : X × B | ((p.2 : B) : Y) = f p.1} :=
    isRealcompactSpace_of_isClosed hprod hGc
  -- a point of the graph has its first coordinate in `f⁻¹(B)`
  have hmem : ∀ p : {p : X × B | ((p.2 : B) : Y) = f p.1}, p.1.1 ∈ f ⁻¹' B := by
    intro p
    have h2 : ((p.1.2 : B) : Y) = f p.1.1 := p.2
    show f p.1.1 ∈ B
    rw [← h2]
    exact p.1.2.2
  -- `f⁻¹(B)` is homeomorphic to this graph, via `x ↦ (x, f x)`
  let e : (f ⁻¹' B) ≃ₜ {p : X × B | ((p.2 : B) : Y) = f p.1} :=
    { toFun := fun x => ⟨(x.1, ⟨f x.1, x.2⟩), rfl⟩
      invFun := fun p => ⟨p.1.1, hmem p⟩
      left_inv := fun x => rfl
      right_inv := by
        rintro ⟨⟨x, b⟩, hxb⟩
        dsimp only
        exact Subtype.ext (Prod.ext rfl (Subtype.ext hxb.symm))
      continuous_toFun := Continuous.subtype_mk
        (continuous_subtypeVal.prodMk
          (Continuous.subtype_mk (hf.comp continuous_subtypeVal) fun x => x.2))
        fun _ => rfl
      continuous_invFun := Continuous.subtype_mk
        (continuous_fst.comp continuous_subtypeVal) hmem }
  exact i3118_realcompact_of_homeomorph e.symm hG

end Engelking

end I3_11_8

section I3_11_10

open Set Topology

namespace Engelking

universe u

/-- Private helper: realcompactness is invariant under homeomorphisms. -/
private theorem i31110_realcompact_of_homeomorph {Z W : Type u} [TopologicalSpace Z]
    [TopologicalSpace W] (e : Z ≃ₜ W) (hZ : IsRealcompactSpace Z) : IsRealcompactSpace W := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hZ
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, f ∘ e.symm, hf.comp e.symm.isEmbedding, ?_⟩
  rw [e.symm.surjective.range_comp f]
  exact hfc

/-- Private helper: a space with a closed embedding into `ℝ` is realcompact. -/
private theorem i31110_realcompact_of_closedEmbedding_real {Z : Type u} [TopologicalSpace Z]
    {e : Z → ℝ} (he : IsClosedEmbedding e) : IsRealcompactSpace Z := by
  let Q : (ULift.{u} Unit → ℝ) ≃ₜ RealPower (Cardinal.mk (ULift.{u} Unit)) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk (ULift.{u} Unit)).out => ℝ)
      (Cardinal.outMkEquiv (α := ULift.{u} Unit)).symm
  let D : ℝ ≃ₜ (ULift.{u} Unit → ℝ) := (Homeomorph.funUnique (ULift.{u} Unit) ℝ).symm
  have hDe : IsClosedEmbedding (D ∘ e) := D.isClosedEmbedding.comp he
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨Cardinal.mk (ULift.{u} Unit), Q ∘ (D ∘ e), ?_, ?_⟩
  · exact Q.isEmbedding.comp hDe.isEmbedding
  · rw [Set.range_comp]
    exact Q.isClosed_image.2 hDe.isClosed_range

/-- Private helper: a compact space satisfying the Tychonoff axioms is realcompact. -/
private theorem i31110_realcompact_of_compact {Z : Type u} [TopologicalSpace Z] [CompactSpace Z]
    (hZ : IsTychonoff Z) : IsRealcompactSpace Z := by
  refine ⟨hZ, ?_⟩
  rintro ⟨Y, τ, r, hY, hRC1, -⟩
  let : TopologicalSpace Y := τ
  have hT := isTychonoff_iff.mp hY
  have : T1Space Y := hT.1
  have : CompletelyRegularSpace Y := hT.2
  have : T2Space Y := inferInstance
  obtain ⟨hemb, hne, -⟩ := hRC1
  have hcl : IsClosed (range r) := (isCompact_range hemb.continuous).isClosed
  exact hne hcl.closure_eq.symm

/-- Private helper: the real interval `(0,1]`, as a subset of `ULift ℝ` (the universe of `βX`). -/
private def i31110_B : Set (ULift.{u} ℝ) := {y | 0 < y.down ∧ y.down ≤ 1}

/-- Private helper: the closed half-line `[1, ∞)`, as a subset of `ULift ℝ`. -/
private def i31110_C : Set (ULift.{u} ℝ) := {y | 1 ≤ y.down}

private theorem i31110_down_continuous : Continuous (fun y : ULift.{u} ℝ => y.down) :=
  Homeomorph.ulift.continuous

/-- Private helper: `(0,1]` is homeomorphic to `[1,∞)` by `t ↦ 1/t`. -/
private noncomputable def i31110_BC : ↥i31110_B.{u} ≃ₜ ↥i31110_C.{u} where
  toFun y := ⟨ULift.up (1 / y.1.down), by
    have h : 0 < y.1.down ∧ y.1.down ≤ 1 := y.2
    show 1 ≤ 1 / y.1.down
    exact (one_le_div h.1).2 h.2⟩
  invFun z := ⟨ULift.up (1 / z.1.down), by
    have h : 1 ≤ z.1.down := z.2
    have hpos : 0 < z.1.down := by linarith
    show 0 < 1 / z.1.down ∧ 1 / z.1.down ≤ 1
    exact ⟨one_div_pos.2 hpos, (div_le_one hpos).2 h⟩⟩
  left_inv y := Subtype.ext (by
    show ULift.up (1 / (1 / y.1.down)) = y.1
    rw [one_div_one_div])
  right_inv z := Subtype.ext (by
    show ULift.up (1 / (1 / z.1.down)) = z.1
    rw [one_div_one_div])
  continuous_toFun := by
    refine Continuous.subtype_mk (Homeomorph.ulift.symm.continuous.comp
      (continuous_const.div (i31110_down_continuous.comp continuous_subtypeVal) ?_)) _
    intro y
    have h : 0 < y.1.down ∧ y.1.down ≤ 1 := y.2
    exact h.1.ne'
  continuous_invFun := by
    refine Continuous.subtype_mk (Homeomorph.ulift.symm.continuous.comp
      (continuous_const.div (i31110_down_continuous.comp continuous_subtypeVal) ?_)) _
    intro z
    have h : 1 ≤ z.1.down := z.2
    exact (lt_of_lt_of_le one_pos h).ne'

/-- Private helper: `(0,1]` (in `ULift ℝ`) is realcompact. -/
private theorem i31110_B_realcompact : IsRealcompactSpace ↥i31110_B.{u} := by
  have hR : IsRealcompactSpace (ULift.{u} ℝ) :=
    i31110_realcompact_of_closedEmbedding_real (e := fun y : ULift.{u} ℝ => y.down)
      Homeomorph.ulift.isClosedEmbedding
  have hCc : IsClosed i31110_C.{u} := isClosed_le continuous_const i31110_down_continuous
  have hC : IsRealcompactSpace ↥i31110_C.{u} := isRealcompactSpace_of_isClosed hR hCc
  exact i31110_realcompact_of_homeomorph i31110_BC.symm hC

/-- Engelking 3.11.10. For a Tychonoff space `X`, realcompactness is equivalent to the following condition on
the Čech–Stone compactification `βX`: every point of `βX` outside `X` is the zero of a continuous map
`βX → I` that is strictly positive at every point of `X`. -/
theorem isRealcompactSpace_iff_forall_beta_remainder_exists_zero (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsRealcompactSpace X ↔
      ∀ x₀ : (betaCompactification X hX).Y, x₀ ∉ range (betaCompactification X hX).c →
        ∃ h : (betaCompactification X hX).Y → unitInterval, Continuous h ∧ h x₀ = 0 ∧
          ∀ x : X, 0 < h ((betaCompactification X hX).c x) := by
  set K := betaCompactification X hX with hKdef
  constructor
  · -- forward direction
    intro hR x₀ hx₀
    rcases hR with ⟨-, hno⟩
    set S : Set K.Y := range K.c ∪ {x₀} with hS
    have hdense : closure (range K.c) = univ := K.dense.closure_range
    have hKT : IsTychonoff K.Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    have hSC : IsTychonoff ↥S := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    let r : X → ↥S := fun x => ⟨K.c x, Or.inl ⟨x, rfl⟩⟩
    have himage : Subtype.val '' range r = range K.c := by
      ext y
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨x, rfl⟩
      · rintro ⟨x, rfl⟩
        exact ⟨r x, ⟨x, rfl⟩, rfl⟩
    have hRC1 : IsRC1 r := by
      refine ⟨?_, ?_, ?_⟩
      · have h : IsEmbedding (Subtype.val ∘ r) := K.isEmbedding
        exact (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp h
      · intro h
        have hmem : (⟨x₀, Or.inr (Set.mem_singleton x₀)⟩ : ↥S) ∈ closure (range r) := by
          rw [closure_subtype]
          show x₀ ∈ closure (Subtype.val '' range r)
          rw [himage, hdense]
          exact mem_univ _
        rw [← h] at hmem
        obtain ⟨x, hx⟩ := hmem
        exact hx₀ ⟨x, congrArg Subtype.val hx⟩
      · refine eq_univ_of_forall fun p => ?_
        rw [closure_subtype]
        show p.1 ∈ closure (Subtype.val '' range r)
        rw [himage, hdense]
        exact mem_univ _
    have hnoext : ∃ K' : X → ℝ, Continuous K' ∧ (∀ x, 1 ≤ K' x) ∧
        ¬ ∃ G : ↥S → ℝ, Continuous G ∧ G ∘ r = K' := by
      by_contra hcon
      have hcon' : ∀ K'' : X → ℝ, Continuous K'' → (∀ x, 1 ≤ K'' x) →
          ∃ G : ↥S → ℝ, Continuous G ∧ G ∘ r = K'' := fun K'' hK'' hK''1 => by
        by_contra hG
        exact hcon ⟨K'', hK'', hK''1, hG⟩
      apply hno
      refine ⟨↥S, inferInstance, r, hSC, hRC1, ?_⟩
      intro F hF
      have hg1 : Continuous (fun x => 1 + max (F x) 0) :=
        continuous_const.add (hF.max continuous_const)
      have hg2 : Continuous (fun x => 1 - min (F x) 0) :=
        continuous_const.sub (hF.min continuous_const)
      have hge1 : ∀ x, 1 ≤ 1 + max (F x) 0 := fun x => by
        have := le_max_right (F x) 0
        linarith
      have hge2 : ∀ x, 1 ≤ 1 - min (F x) 0 := fun x => by
        have := min_le_right (F x) 0
        linarith
      obtain ⟨G1, hG1, hG1e⟩ := hcon' _ hg1 hge1
      obtain ⟨G2, hG2, hG2e⟩ := hcon' _ hg2 hge2
      refine ⟨fun p => G1 p - G2 p, hG1.sub hG2, ?_⟩
      funext x
      have e1 := congrFun hG1e x
      have e2 := congrFun hG2e x
      simp only [Function.comp_apply] at e1 e2 ⊢
      rw [e1, e2]
      have := min_add_max (F x) 0
      linarith
    obtain ⟨K', hK'c, hK'1, hK'no⟩ := hnoext
    have hK'pos : ∀ x, 0 < K' x := fun x => lt_of_lt_of_le one_pos (hK'1 x)
    let k : X → unitInterval := fun x =>
      ⟨(K' x)⁻¹, ⟨(inv_pos.2 (hK'pos x)).le, inv_le_one_of_one_le₀ (hK'1 x)⟩⟩
    have hk : Continuous k :=
      Continuous.subtype_mk (hK'c.inv₀ (fun x => (hK'pos x).ne')) _
    have hHc : Continuous (stoneCechExtend hk) := continuous_stoneCechExtend hk
    have hHk : ∀ x, stoneCechExtend hk (K.c x) = k x := fun x => stoneCechExtend_stoneCechUnit hk x
    refine ⟨stoneCechExtend hk, hHc, ?_, fun x => ?_⟩
    · by_contra hne
      apply hK'no
      have hne' : ∀ p : ↥S, ((stoneCechExtend hk p.1 : unitInterval) : ℝ) ≠ 0 := by
        rintro ⟨p, hp⟩
        rcases hp with ⟨x, rfl⟩ | hp
        · show ((stoneCechExtend hk (K.c x) : unitInterval) : ℝ) ≠ 0
          rw [hHk x]
          show (K' x)⁻¹ ≠ 0
          exact inv_ne_zero (hK'pos x).ne'
        · rw [Set.mem_singleton_iff] at hp
          subst hp
          intro h0
          exact hne (Subtype.ext h0)
      refine ⟨fun p => 1 / ((stoneCechExtend hk p.1 : unitInterval) : ℝ), ?_, ?_⟩
      · exact continuous_const.div
          (continuous_subtypeVal.comp (hHc.comp continuous_subtypeVal)) hne'
      · funext x
        simp only [Function.comp_apply]
        show 1 / ((stoneCechExtend hk (K.c x) : unitInterval) : ℝ) = K' x
        rw [hHk x]
        show 1 / (K' x)⁻¹ = K' x
        rw [one_div, inv_inv]
    · show (0 : unitInterval) < stoneCechExtend hk (K.c x)
      rw [hHk x]
      have hval : (0 : ℝ) < ((K' x)⁻¹) := inv_pos.2 (hK'pos x)
      exact Subtype.coe_lt_coe.mp hval
  · -- backward direction
    intro hP
    have hKT : IsTychonoff K.Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    have hKR : IsRealcompactSpace K.Y := i31110_realcompact_of_compact hKT
    have hPz : ∀ z : {z : K.Y // z ∉ range K.c}, ∃ h : K.Y → unitInterval,
        Continuous h ∧ h z.1 = 0 ∧ ∀ x : X, 0 < h (K.c x) :=
      fun z => hP z.1 z.2
    choose H hHc hHz hHpos using hPz
    have hpre : ∀ z : {z : K.Y // z ∉ range K.c},
        IsRealcompactSpace ↥((fun p : K.Y => (ULift.up (H z p : ℝ) : ULift.{u} ℝ)) ⁻¹' i31110_B.{u}) := by
      intro z
      have hf : Continuous (fun p : K.Y => (ULift.up (H z p : ℝ) : ULift.{u} ℝ)) :=
        Homeomorph.ulift.symm.continuous.comp (continuous_subtypeVal.comp (hHc z))
      exact isRealcompactSpace_preimage_of_continuous hKR hf i31110_B_realcompact
    let A : Option {z : K.Y // z ∉ range K.c} → Set K.Y := fun o =>
      Option.elim o univ (fun z => (fun p : K.Y => (ULift.up (H z p : ℝ) : ULift.{u} ℝ)) ⁻¹' i31110_B.{u})
    have hA : ∀ o, IsRealcompactSpace ↥(A o) := by
      intro o
      cases o with
      | none => exact i31110_realcompact_of_homeomorph (Homeomorph.Set.univ K.Y).symm hKR
      | some z => exact hpre z
    have hset : (⋂ o, A o) = range K.c := by
      ext p
      rw [Set.mem_iInter]
      constructor
      · intro hp
        by_contra hpc
        have hp' : p ∈ A (some ⟨p, hpc⟩) := hp (some ⟨p, hpc⟩)
        have hmem : (0 : ℝ) < (H ⟨p, hpc⟩ p : ℝ) := hp'.1
        have h0 : H ⟨p, hpc⟩ p = 0 := hHz ⟨p, hpc⟩
        have h2 : ((H ⟨p, hpc⟩ p : unitInterval) : ℝ) = 0 := by rw [h0]; rfl
        linarith
      · rintro ⟨x, rfl⟩ o
        cases o with
        | none => exact mem_univ _
        | some z =>
          show ((ULift.up (H z (K.c x) : ℝ) : ULift.{u} ℝ)) ∈ i31110_B.{u}
          refine ⟨?_, ?_⟩
          · exact Subtype.coe_lt_coe.mpr (hHpos z x)
          · exact (H z (K.c x)).2.2
    have hI : IsRealcompactSpace ↥(range K.c) := by
      rw [← hset]
      exact isRealcompactSpace_iInter_of_isRealcompactSpace A hA
    exact i31110_realcompact_of_homeomorph K.isEmbedding.toHomeomorph.symm hI

end Engelking

end I3_11_10

section I3_11_11

open Set Topology

namespace Engelking

universe u

/-! Private helpers. Throughout, `K` is a compactification of `X` (for us `βX`). -/

/-- Clamp a real number into the unit interval. -/
private def clampI (r : ℝ) : unitInterval :=
  ⟨max 0 (min r 1), ⟨le_max_left _ _, max_le zero_le_one (min_le_right _ _)⟩⟩

private theorem continuous_clampI : Continuous clampI := by
  unfold clampI
  exact Continuous.subtype_mk (continuous_const.max (continuous_id.min continuous_const)) _

private theorem clampI_eq_zero_iff (r : ℝ) : clampI r = 0 ↔ r ≤ 0 := by
  constructor
  · intro h
    have h' : max 0 (min r 1) = 0 := congrArg Subtype.val h
    have h2 : min r 1 ≤ 0 := h' ▸ le_max_right 0 (min r 1)
    rcases min_le_iff.1 h2 with h3 | h3
    · exact h3
    · norm_num at h3
  · intro h
    apply Subtype.ext
    exact max_eq_left (le_trans (min_le_left _ _) h)

/-- The truncated sum `min (f + g) 1` of two unit-interval valued maps. -/
private def sumI {Y : Type*} (f g : Y → unitInterval) (y : Y) : unitInterval :=
  ⟨min ((f y : ℝ) + (g y : ℝ)) 1,
    ⟨le_min (add_nonneg (unitInterval.nonneg (f y)) (unitInterval.nonneg (g y))) zero_le_one,
      min_le_right _ _⟩⟩

private theorem continuous_sumI {Y : Type*} [TopologicalSpace Y] {f g : Y → unitInterval}
    (hf : Continuous f) (hg : Continuous g) : Continuous (sumI f g) := by
  unfold sumI
  exact Continuous.subtype_mk
    (((continuous_subtypeVal.comp hf).add (continuous_subtypeVal.comp hg)).min continuous_const) _

private theorem min_sum_eq_zero_iff (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    min (a + b) 1 = 0 ↔ a = 0 ∧ b = 0 := by
  constructor
  · intro h
    rcases le_total (a + b) 1 with h1 | h1
    · rw [min_eq_left h1] at h
      constructor <;> linarith
    · rw [min_eq_right h1] at h
      norm_num at h
  · rintro ⟨rfl, rfl⟩
    norm_num

private theorem sumI_eq_zero_iff {Y : Type*} (f g : Y → unitInterval) (y : Y) :
    sumI f g y = 0 ↔ f y = 0 ∧ g y = 0 := by
  have ha := unitInterval.nonneg (f y)
  have hb := unitInterval.nonneg (g y)
  constructor
  · intro h
    have h' : min ((f y : ℝ) + (g y : ℝ)) 1 = 0 := congrArg Subtype.val h
    obtain ⟨h1, h2⟩ := (min_sum_eq_zero_iff _ _ ha hb).1 h'
    exact ⟨Subtype.ext h1, Subtype.ext h2⟩
  · rintro ⟨h1, h2⟩
    have h1' : (f y : ℝ) = 0 := congrArg Subtype.val h1
    have h2' : (g y : ℝ) = 0 := congrArg Subtype.val h2
    exact Subtype.ext ((min_sum_eq_zero_iff _ _ ha hb).2 ⟨h1', h2'⟩)

private theorem isClosed_of_fc {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := hA
  exact isClosed_singleton.preimage hf

private theorem fc_inter {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFunctionallyClosed A) (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (A ∩ B) := by
  obtain ⟨f, hf, rfl⟩ := hA
  obtain ⟨g, hg, rfl⟩ := hB
  refine ⟨sumI f g, continuous_sumI hf hg, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_preimage, mem_singleton_iff]
  exact (sumI_eq_zero_iff f g x).symm

/-- A zero set of a continuous unit-interval valued map composed with a continuous map is functionally closed. -/
private theorem isFC_zero {X : Type u} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
    (c : X → Y) (hc : Continuous c) (h : Y → unitInterval) (hh : Continuous h) :
    IsFunctionallyClosed {x : X | h (c x) = 0} :=
  ⟨fun x => h (c x), hh.comp hc, rfl⟩

private theorem isFC_clamp {X : Type u} [TopologicalSpace X] (g : X → ℝ) (hg : Continuous g) :
    IsFunctionallyClosed {x : X | clampI (g x) = 0} :=
  ⟨fun x => clampI (g x), continuous_clampI.comp hg, rfl⟩

/-- If `c p` lies in the closure of `c '' Z` for a closed `Z`, then `p ∈ Z`. -/
private theorem mem_of_closure_image {X : Type u} [TopologicalSpace X] (K : Compactification X)
    {Z : Set X} (hZ : IsClosed Z) {p : X} (hp : K.c p ∈ closure (K.c '' Z)) : p ∈ Z := by
  have h := K.isEmbedding.closure_eq_preimage_closure_image Z
  rw [hZ.closure_eq] at h
  exact (Set.ext_iff.1 h p).2 hp

/-- The sum of two summable weighted terms is controlled: `(1/2)^n * a n` is summable for `a n ∈ [0,1]`. -/
private theorem summable_weighted_I3_11_11 (a : ℕ → ℝ) (ha : ∀ n, 0 ≤ a n ∧ a n ≤ 1) :
    Summable (fun n : ℕ => (1 / 2 : ℝ) ^ n * a n) :=
  Summable.of_nonneg_of_le (fun n => mul_nonneg (by positivity) (ha n).1)
    (fun n => mul_le_of_le_one_right (by positivity) (ha n).2) summable_geometric_two

/-- Maximality step: if a functionally closed `A` meets every member of an ultrafilter `𝓕` in `𝒟₀(X)`,
then `A ∈ 𝓕`. -/
private theorem mem_of_meets {X : Type u} [TopologicalSpace X] {𝓕 : Set (Set X)}
    (hU : IsUltrafilterIn (functionallyClosedFamily X) 𝓕) {A : Set X} (hA : IsFunctionallyClosed A)
    (hmeet : ∀ Z ∈ 𝓕, (Z ∩ A).Nonempty) : A ∈ 𝓕 := by
  obtain ⟨Z0, hZ0⟩ := hU.1.nonempty
  set F' : Set (Set X) := {B | B ∈ functionallyClosedFamily X ∧ ∃ Z ∈ 𝓕, Z ∩ A ⊆ B} with hF'
  have hF'f : IsFilterIn (functionallyClosedFamily X) F' :=
    { subset := fun B hB => by
        obtain ⟨hB1, -⟩ := hB
        exact hB1
      nonempty := ⟨A, hA, Z0, hZ0, inter_subset_right⟩
      empty_notMem := by
        rintro ⟨-, Z, hZ, hsub⟩
        obtain ⟨p, hpZ, hpA⟩ := hmeet Z hZ
        exact hsub ⟨hpZ, hpA⟩
      inter_mem := by
        rintro B1 ⟨hB1, Z1, hZ1, h1⟩ B2 ⟨hB2, Z2, hZ2, h2⟩
        refine ⟨fc_inter hB1 hB2, Z1 ∩ Z2, hU.1.inter_mem Z1 hZ1 Z2 hZ2, ?_⟩
        rintro x ⟨⟨hx1, hx2⟩, hxA⟩
        exact ⟨h1 ⟨hx1, hxA⟩, h2 ⟨hx2, hxA⟩⟩
      superset_mem := by
        rintro B ⟨hB, Z, hZ, hsub⟩ B1 hB1 hBB1
        exact ⟨hB1, Z, hZ, hsub.trans hBB1⟩ }
  have hsub : 𝓕 ⊆ F' := fun A' hA' => ⟨hU.1.subset hA', A', hA', inter_subset_left⟩
  have hEq := hU.2 F' hF'f hsub
  have hmem : A ∈ F' := ⟨hA, Z0, hZ0, inter_subset_right⟩
  rw [hEq] at hmem
  exact hmem

/-! ## The theorem -/

/-- Engelking 3.11.11. For a Tychonoff space `X`, realcompactness is equivalent to the following
condition: every ultrafilter in the family `𝒟₀(X)` of functionally closed sets that has the countable
intersection property has nonempty intersection. -/
theorem isRealcompactSpace_iff_forall_ultrafilter_functionallyClosed_countableInter_nonempty
    (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    IsRealcompactSpace X ↔
      ∀ 𝓕 : Set (Set X), IsUltrafilterIn (functionallyClosedFamily X) 𝓕 →
        HasCountableIntersectionPropertySet 𝓕 → (⋂₀ 𝓕).Nonempty := by
  set K : Compactification X := betaCompactification X hX with hK
  constructor
  · -- realcompact implies the condition
    intro hreal 𝓕 hU hCIP
    have hcip : ∀ S₀ : Set 𝓕, S₀.Countable → (⋂ s ∈ S₀, (s : Set X)).Nonempty := hCIP.2
    by_contra hne
    -- a point of `βX` in the closure of every member of `𝓕`
    have hfin : ∀ u : Finset 𝓕,
        (univ ∩ ⋂ i ∈ u, closure (K.c '' (i : Set X))).Nonempty := by
      intro u
      obtain ⟨p, hp⟩ := hcip (u : Set 𝓕) (Finset.countable_toSet u)
      refine ⟨K.c p, mem_univ _, ?_⟩
      simp only [mem_iInter]
      intro i hi
      exact subset_closure (mem_image_of_mem _ (mem_iInter₂.1 hp i (Finset.mem_coe.2 hi)))
    obtain ⟨x0, -, hx0⟩ := isCompact_univ.inter_iInter_nonempty
      (fun Z : 𝓕 => closure (K.c '' (Z : Set X))) (fun Z => isClosed_closure) hfin
    have hx0' : ∀ Z : 𝓕, x0 ∈ closure (K.c '' (Z : Set X)) := fun Z => mem_iInter.1 hx0 Z
    by_cases hin : x0 ∈ range K.c
    · obtain ⟨p, rfl⟩ := hin
      refine hne ⟨p, Set.mem_sInter.2 fun Z hZ => ?_⟩
      exact mem_of_closure_image K (isClosed_of_fc (hU.1.subset hZ)) (hx0' ⟨Z, hZ⟩)
    · -- the book's function `h` on `βX` vanishing at `x0`, positive on `X`
      obtain ⟨h, hh, hh0, hpos⟩ :=
        (isRealcompactSpace_iff_forall_beta_remainder_exists_zero X hX).1 hreal x0 hin
      obtain ⟨Zn, hZn⟩ : ∃ Zn : ℕ → Set X, ∀ n : ℕ, Zn n =
          {x : X | clampI ((h (K.c x) : ℝ) - 1 / ((n : ℝ) + 1)) = 0} :=
        ⟨fun n => {x : X | clampI ((h (K.c x) : ℝ) - 1 / ((n : ℝ) + 1)) = 0}, fun n => rfl⟩
      have hZn_fc : ∀ n : ℕ, IsFunctionallyClosed (Zn n) := by
        intro n
        rw [hZn n]
        exact isFC_clamp _ ((continuous_subtypeVal.comp (hh.comp K.isEmbedding.continuous)).sub
          continuous_const)
      have hZn_meet : ∀ n : ℕ, ∀ Z ∈ 𝓕, (Z ∩ Zn n).Nonempty := by
        intro n Z hZ
        have hUo : IsOpen {y : K.Y | (h y : ℝ) < 1 / ((n : ℝ) + 1)} :=
          isOpen_lt (continuous_subtypeVal.comp hh) continuous_const
        have hx0U : x0 ∈ {y : K.Y | (h y : ℝ) < 1 / ((n : ℝ) + 1)} := by
          show (h x0 : ℝ) < 1 / ((n : ℝ) + 1)
          have h0' : (h x0 : ℝ) = 0 := congrArg Subtype.val hh0
          rw [h0']
          positivity
        obtain ⟨y, hyU, x, hxZ, rfl⟩ := mem_closure_iff.1 (hx0' ⟨Z, hZ⟩) _ hUo hx0U
        refine ⟨x, hxZ, ?_⟩
        rw [hZn n]
        show clampI _ = 0
        rw [clampI_eq_zero_iff]
        have hyU' : (h (K.c x) : ℝ) < 1 / ((n : ℝ) + 1) := hyU
        linarith
      have hZn_mem : ∀ n : ℕ, Zn n ∈ 𝓕 := fun n =>
        mem_of_meets hU (hZn_fc n) (hZn_meet n)
      -- countable intersection property gives a point of `X` in all `Zn n`
      obtain ⟨p, hp⟩ := hcip (Set.range fun n : ℕ => (⟨Zn n, hZn_mem n⟩ : 𝓕))
        (Set.countable_range _)
      have hpZ : ∀ n : ℕ, (h (K.c p) : ℝ) ≤ 1 / ((n : ℝ) + 1) := by
        intro n
        have hpn : p ∈ Zn n := mem_iInter₂.1 hp _ (Set.mem_range_self n)
        rw [hZn n] at hpn
        have h2 := (clampI_eq_zero_iff _).1 hpn
        linarith
      have hpos' : (0 : ℝ) < (h (K.c p) : ℝ) := Subtype.coe_lt_coe.2 (hpos p)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos'
      linarith [hpZ n]
  · -- the condition implies realcompactness
    intro hyp
    refine (isRealcompactSpace_iff_forall_beta_remainder_exists_zero X hX).2 ?_
    intro x0 hx0
    by_contra hno
    -- every `h` on `βX` vanishing at `x0` has a zero in `X`
    have hzero : ∀ h : K.Y → unitInterval, Continuous h → h x0 = 0 →
        ∃ x : X, h (K.c x) = 0 := by
      intro h hc h0
      by_contra hne
      have hne' : ∀ x : X, h (K.c x) ≠ 0 := fun x hx => hne ⟨x, hx⟩
      exact hno ⟨h, hc, h0, fun x => by
        have hle' : (0 : unitInterval) ≤ h (K.c x) := Subtype.coe_le_coe.1 (unitInterval.nonneg _)
        exact lt_of_le_of_ne hle' (Ne.symm (hne' x))⟩
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), 𝓕 = {A : Set X | ∃ h : K.Y → unitInterval,
        Continuous h ∧ h x0 = 0 ∧ A = {x : X | h (K.c x) = 0}} := ⟨_, rfl⟩
    have hmem : ∀ A : Set X, A ∈ 𝓕 ↔ ∃ h : K.Y → unitInterval,
        Continuous h ∧ h x0 = 0 ∧ A = {x : X | h (K.c x) = 0} := by
      intro A
      subst h𝓕
      exact Iff.rfl
    -- the `dmem` step: a functionally closed set meeting all zero sets through `x0` lies in `𝓕`
    have hdmem : ∀ A : Set X, IsFunctionallyClosed A →
        (∀ h : K.Y → unitInterval, Continuous h → h x0 = 0 →
          (A ∩ {x : X | h (K.c x) = 0}).Nonempty) → A ∈ 𝓕 := by
      intro A hA hmeet
      obtain ⟨g, hg, rfl⟩ := hA
      set G : K.Y → unitInterval := stoneCechExtend hg with hGdef
      have hGc : Continuous G := continuous_stoneCechExtend hg
      have hGx : ∀ x : X, G (K.c x) = g x := fun x => congrFun (stoneCechExtend_extends hg) x
      have hG0 : G x0 = 0 := by
        by_contra hne0
        have hne' : (G x0 : ℝ) ≠ 0 := fun e => hne0 (Subtype.ext e)
        have hnn : (0 : ℝ) ≤ (G x0 : ℝ) := unitInterval.nonneg _
        have hpos0 : (0 : ℝ) < (G x0 : ℝ) := lt_of_le_of_ne hnn (Ne.symm hne')
        have hfc : Continuous (fun y : K.Y => clampI (1 - 2 * (G y : ℝ) / (G x0 : ℝ))) :=
          continuous_clampI.comp (continuous_const.sub
            ((continuous_const.mul (continuous_subtypeVal.comp hGc)).div_const _))
        have hf0 : clampI (1 - 2 * (G x0 : ℝ) / (G x0 : ℝ)) = 0 := by
          rw [clampI_eq_zero_iff]
          have h2 : 2 * (G x0 : ℝ) / (G x0 : ℝ) = 2 := by field_simp
          linarith
        obtain ⟨x, hxA, hxf⟩ := hmeet _ hfc hf0
        have hgx : g x = 0 := hxA
        have hfx : (clampI (1 - 2 * (G (K.c x) : ℝ) / (G x0 : ℝ))) = 0 := hxf
        have h2 := (clampI_eq_zero_iff _).1 hfx
        have h0x : (G (K.c x) : ℝ) = 0 := by
          rw [hGx x, hgx]
          simp
        rw [h0x, mul_zero, zero_div] at h2
        linarith
      exact (hmem _).2 ⟨G, hGc, hG0, by ext x; simp [hGx x]⟩
    have hfilt : IsFilterIn (functionallyClosedFamily X) 𝓕 := by
      refine ⟨?_, ?_, ?_, ?_, ?_⟩
      · intro A hA
        obtain ⟨h, hc, h0, rfl⟩ := (hmem A).1 hA
        exact isFC_zero _ K.isEmbedding.continuous h hc
      · exact ⟨{x : X | (fun _ : K.Y => (0 : unitInterval)) (K.c x) = 0},
          (hmem _).2 ⟨fun _ => 0, continuous_const, rfl, rfl⟩⟩
      · intro hE
        obtain ⟨h, hc, h0, hEq⟩ := (hmem ∅).1 hE
        obtain ⟨x, hx⟩ := hzero h hc h0
        have hx' : x ∈ ({x : X | h (K.c x) = 0} : Set X) := hx
        rw [← hEq] at hx'
        exact hx'
      · intro A1 hA1 A2 hA2
        obtain ⟨h1, c1, z1, rfl⟩ := (hmem A1).1 hA1
        obtain ⟨h2, c2, z2, rfl⟩ := (hmem A2).1 hA2
        refine (hmem _).2 ⟨sumI h1 h2, continuous_sumI c1 c2, ?_, ?_⟩
        · exact (sumI_eq_zero_iff h1 h2 x0).2 ⟨z1, z2⟩
        · ext x
          simp only [mem_inter_iff, Set.mem_ofPred_eq, sumI_eq_zero_iff]
      · intro A hA A1 hA1 hsub
        obtain ⟨h, hc, h0, rfl⟩ := (hmem A).1 hA
        refine hdmem A1 hA1 ?_
        intro f hf f0
        obtain ⟨x, hx⟩ := hzero (sumI h f) (continuous_sumI hc hf)
          ((sumI_eq_zero_iff h f x0).2 ⟨h0, f0⟩)
        obtain ⟨hx1, hx2⟩ := (sumI_eq_zero_iff h f _).1 hx
        exact ⟨x, hsub hx1, hx2⟩
    have hmax : ∀ F' : Set (Set X), IsFilterIn (functionallyClosedFamily X) F' → 𝓕 ⊆ F' →
        F' = 𝓕 := by
      intro F' hF' hsub
      refine Set.Subset.antisymm ?_ hsub
      intro B hB
      have hBD : IsFunctionallyClosed B := hF'.subset hB
      apply hdmem B hBD
      intro h hc h0
      have hI : B ∩ {x : X | h (K.c x) = 0} ∈ F' :=
        hF'.inter_mem B hB _ (hsub ((hmem _).2 ⟨h, hc, h0, rfl⟩))
      by_contra hE
      rw [Set.not_nonempty_iff_eq_empty] at hE
      exact hF'.empty_notMem (hE ▸ hI)
    have hU : IsUltrafilterIn (functionallyClosedFamily X) 𝓕 := ⟨hfilt, hmax⟩
    have hne𝓕 : 𝓕.Nonempty :=
      ⟨{x : X | (fun _ : K.Y => (0 : unitInterval)) (K.c x) = 0},
        (hmem _).2 ⟨fun _ => 0, continuous_const, rfl, rfl⟩⟩
    have hCIP : HasCountableIntersectionPropertySet 𝓕 := by
      refine ⟨hne𝓕.to_subtype, ?_⟩
      intro S₀ hS₀
      by_cases hemp : S₀.Nonempty
      · obtain ⟨f, hf⟩ := hS₀.exists_eq_range hemp
        have hch : ∀ n : ℕ, ∃ h : K.Y → unitInterval, Continuous h ∧ h x0 = 0 ∧
            ((f n : 𝓕) : Set X) = {x : X | h (K.c x) = 0} := fun n => (hmem _).1 (f n).2
        choose hn hcont hn0 hnE using hch
        have hsum : ∀ y : K.Y, Summable (fun n : ℕ => (1 / 2 : ℝ) ^ n *
            ((hn n y : unitInterval) : ℝ)) := fun y =>
          summable_weighted_I3_11_11 _ (fun n => ⟨unitInterval.nonneg _, (hn n y).2.2⟩)
        obtain ⟨H, hH⟩ : ∃ H : K.Y → unitInterval, ∀ y, H y = clampI
            (∑' n : ℕ, (1 / 2 : ℝ) ^ n * ((hn n y : unitInterval) : ℝ)) :=
          ⟨fun y => clampI (∑' n : ℕ, (1 / 2 : ℝ) ^ n * ((hn n y : unitInterval) : ℝ)),
            fun y => rfl⟩
        have hHc : Continuous H := by
          have hfun : H = fun y => clampI
              (∑' n : ℕ, (1 / 2 : ℝ) ^ n * ((hn n y : unitInterval) : ℝ)) := funext hH
          rw [hfun]
          refine continuous_clampI.comp (continuous_tsum
            (fun n => continuous_const.mul (continuous_subtypeVal.comp (hcont n)))
            summable_geometric_two ?_)
          intro n y
          show ‖(1 / 2 : ℝ) ^ n * ((hn n y : unitInterval) : ℝ)‖ ≤ (1 / 2 : ℝ) ^ n
          rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (unitInterval.nonneg _))]
          exact mul_le_of_le_one_right (by positivity) (hn n y).2.2
        have hH0 : H x0 = 0 := by
          rw [hH, clampI_eq_zero_iff]
          have hz : ∀ n : ℕ, (1 / 2 : ℝ) ^ n * ((hn n x0 : unitInterval) : ℝ) = 0 := fun n => by
            rw [hn0 n]
            simp
          simp only [hz, tsum_zero, le_refl]
        obtain ⟨x, hx⟩ := hzero H hHc hH0
        rw [hf]
        refine ⟨x, ?_⟩
        rw [mem_iInter₂]
        rintro s ⟨n, rfl⟩
        show x ∈ ((f n : 𝓕) : Set X)
        rw [hnE n]
        have hx2 : clampI (∑' m : ℕ, (1 / 2 : ℝ) ^ m * ((hn m (K.c x) : unitInterval) : ℝ)) = 0 := by
          rw [← hH]
          exact hx
        have hS := (clampI_eq_zero_iff _).1 hx2
        have hterm : (1 / 2 : ℝ) ^ n * ((hn n (K.c x) : unitInterval) : ℝ) ≤
            ∑' m : ℕ, (1 / 2 : ℝ) ^ m * ((hn m (K.c x) : unitInterval) : ℝ) :=
          le_hasSum (hsum (K.c x)).hasSum n
            (fun j _ => mul_nonneg (by positivity) (unitInterval.nonneg _))
        have hz : (1 / 2 : ℝ) ^ n * ((hn n (K.c x) : unitInterval) : ℝ) = 0 :=
          le_antisymm (le_trans hterm hS)
            (mul_nonneg (by positivity) (unitInterval.nonneg _))
        have hv : ((hn n (K.c x) : unitInterval) : ℝ) = 0 :=
          (mul_eq_zero.1 hz).resolve_left (by positivity)
        show hn n (K.c x) = 0
        exact Subtype.ext hv
      · rw [Set.not_nonempty_iff_eq_empty] at hemp
        rw [hemp]
        obtain ⟨x, -⟩ := hzero (fun _ => 0) continuous_const rfl
        exact ⟨x, by simp⟩
    obtain ⟨p, hp⟩ := hyp 𝓕 hU hCIP
    have hne2 : x0 ≠ K.c p := fun e => hx0 ⟨p, e.symm⟩
    obtain ⟨φ, hφ0, hφ1, hφI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x0)) (isClosed_singleton (x := K.c p))
      (Set.disjoint_singleton.2 hne2)
    have hφIc : Continuous (fun y : K.Y => (⟨φ y, hφI y⟩ : unitInterval)) :=
      Continuous.subtype_mk φ.continuous _
    have hmemZ := (hmem _).2 ⟨fun y => ⟨φ y, hφI y⟩, hφIc,
      Subtype.ext (hφ0 (mem_singleton x0)), rfl⟩
    have hpmem := Set.mem_sInter.1 hp _ hmemZ
    have hpZ' : (fun y : K.Y => (⟨φ y, hφI y⟩ : unitInterval)) (K.c p) = 0 := hpmem
    have hφp : φ (K.c p) = 0 := congrArg Subtype.val hpZ'
    have h1 : φ (K.c p) = 1 := hφ1 (mem_singleton _)
    rw [hφp] at h1
    norm_num at h1

end Engelking

end I3_11_11

section I3_11_12

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.12. Every Lindelöf space is realcompact. -/
theorem isRealcompactSpace_of_isLindelofSpace {X : Type u} [TopologicalSpace X]
    (h : IsLindelofSpace X) :
    IsRealcompactSpace X := by
  -- a Lindelöf space is regular, hence (Mathlib) normal, and T1
  obtain ⟨hT3, hL⟩ := (isLindelofSpace_iff_mathlib (X := X)).1 h
  have : NormalSpace X := NormalSpace.of_regularSpace_lindelofSpace
  have : T1Space X := inferInstance
  -- Tychonoff: Urysohn's lemma for disjoint closed sets, a point and a closed set
  have hTych : IsTychonoff X := by
    refine ⟨inferInstance, fun x F hF hx => ?_⟩
    obtain ⟨φ, hφ0, hφ1, hφI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) hF (Set.disjoint_singleton_left.2 hx)
    refine ⟨fun y => ⟨φ y, hφI y⟩, Continuous.subtype_mk φ.continuous _,
      Subtype.ext (hφ0 (mem_singleton x)), fun y hy => Subtype.ext (hφ1 hy)⟩
  -- the characterisation 3.11.11 of realcompactness via ultrafilters in `𝒟₀(X)`
  refine (isRealcompactSpace_iff_forall_ultrafilter_functionallyClosed_countableInter_nonempty
    X hTych).2 ?_
  intro 𝓕 hU hCIP
  by_contra hne
  rw [Set.not_nonempty_iff_eq_empty] at hne
  -- members of `𝓕` are closed
  have hcl : ∀ Z : 𝓕, IsClosed (Z : Set X) := by
    intro Z
    obtain ⟨f, hf, hZe⟩ : IsFunctionallyClosed (Z : Set X) := hU.1.subset Z.2
    rw [hZe]
    exact isClosed_singleton.preimage hf
  -- the complements of the members of `𝓕` cover `X`, since their intersection is empty
  have hcov : (univ : Set X) ⊆ ⋃ Z : 𝓕, (Z : Set X)ᶜ := by
    intro x _
    simp only [mem_iUnion, mem_compl_iff]
    by_contra hx
    push Not at hx
    have hmem : x ∈ ⋂₀ 𝓕 := Set.mem_sInter.2 fun Z hZ => hx ⟨Z, hZ⟩
    rw [hne] at hmem
    simp at hmem
  -- Lindelöf gives a countable subcover, i.e. a countable subfamily with empty intersection
  obtain ⟨r, hrc, hrcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun Z : 𝓕 => (Z : Set X)ᶜ) (fun Z => (hcl Z).isOpen_compl) hcov
  -- the countable intersection property gives a point in the intersection, a contradiction
  obtain ⟨x, hx⟩ := hCIP.2 r hrc
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hrcov (mem_univ x))
  exact hxi (mem_iInter₂.1 hx i hi)

end Engelking

end I3_11_12

section I3_11_13

open Set Topology

namespace Engelking

universe u

/-- Realcompactness is invariant under homeomorphisms: a homeomorphic copy of a realcompact space
embeds in the same power of the real line, with closed range, as the original does. -/
private theorem isRealcompactSpace_of_homeomorph {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (hX : IsRealcompactSpace X) : IsRealcompactSpace Y := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, f ∘ e.symm, hf.comp e.symm.isEmbedding, ?_⟩
  rw [e.symm.surjective.range_comp f]
  exact hfc

/-- Engelking 3.11.13. The Sorgenfrey line is a Lindelöf space, hence realcompact. -/
theorem isRealcompactSpace_sorgenfreyLine :
    IsRealcompactSpace SorgenfreyLine :=
  isRealcompactSpace_of_isLindelofSpace isLindelofSpace_sorgenfreyLine

/-- Engelking 3.11.13. The product of the Sorgenfrey line with itself is realcompact. -/
theorem isRealcompactSpace_sorgenfreyLine_prod :
    IsRealcompactSpace (SorgenfreyLine × SorgenfreyLine) := by
  have hpi : IsRealcompactSpace (∀ _ : Fin 2, SorgenfreyLine) :=
    (isRealcompactSpace_pi_iff (X := fun _ : Fin 2 => SorgenfreyLine)
      (fun _ => ⟨(0 : ℝ)⟩)).2 fun _ => isRealcompactSpace_sorgenfreyLine
  exact isRealcompactSpace_of_homeomorph (Homeomorph.piFinTwo fun _ : Fin 2 => SorgenfreyLine) hpi

-- `Engelking.not_isNormalSpace_sorgenfreyLine_prod` is also declared, with the same statement, in `Engelking.Ch3.S3_8.I3_8_15`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

/-- Engelking 3.11.13. The product of the Sorgenfrey line with itself contains a closed copy of the
discrete space `D(𝔠)` of cardinality the continuum. -/
theorem exists_isClosedEmbedding_discreteSpace_continuum_sorgenfreyLine_prod :
    ∃ f : DiscreteSpace (Cardinal.continuum.{0}) → SorgenfreyLine × SorgenfreyLine,
      IsClosedEmbedding f := by
  -- the antidiagonal is closed, discrete and of cardinality continuum (Example 2.3.12)
  have H1 := sorgenfreyAntidiagonal_homeomorphic_discreteContinuum
  rw [homeomorphic_iff_nonempty] at H1
  obtain ⟨H0⟩ := H1
  -- `D(𝔠)` and the discrete model of the continuum have the same cardinality
  have hcard : Cardinal.mk (DiscreteSpace (Cardinal.continuum.{0})) =
      Cardinal.mk DiscreteContinuum := by
    rw [mk_discreteSpace]
    unfold DiscreteContinuum
    rw [Cardinal.mk_out]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard
  let E : DiscreteSpace (Cardinal.continuum.{0}) ≃ₜ DiscreteContinuum :=
    { toEquiv := e
      continuous_toFun := _root_.continuous_of_discreteTopology
      continuous_invFun := _root_.continuous_of_discreteTopology }
  let T := E.trans H0.symm
  exact ⟨Subtype.val ∘ T,
    (IsClosed.isClosedEmbedding_subtypeVal sorgenfreyAntidiagonal_isClosed).comp
      T.isClosedEmbedding⟩

/-- Engelking 3.11.13. The discrete space `D(𝔠)` is realcompact, being a closed subspace of a
realcompact space. -/
theorem isRealcompactSpace_discreteSpace_continuum :
    IsRealcompactSpace (DiscreteSpace (Cardinal.continuum.{0})) := by
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_discreteSpace_continuum_sorgenfreyLine_prod
  obtain ⟨m, g, hg, hgc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp
      isRealcompactSpace_sorgenfreyLine_prod
  have hgf : IsClosedEmbedding (g ∘ f) :=
    (show IsClosedEmbedding g from ⟨hg, hgc⟩).comp hf
  exact (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, g ∘ f, hgf.isEmbedding, hgf.isClosed_range⟩

end Engelking

end I3_11_13

section I3_11_14

open Set Topology
namespace Engelking

universe u

/-- Private helper: realcompactness is invariant under homeomorphisms. -/
private theorem i3114_realcompact_of_homeomorph {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (hX : IsRealcompactSpace X) : IsRealcompactSpace Y := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, f ∘ e.symm, hf.comp e.symm.isEmbedding, ?_⟩
  rw [e.symm.surjective.range_comp f]
  exact hfc

/-- Private helper: a space with a closed embedding into `ι → ℝ` (with `ι` in the universe `u`) is
realcompact; the coordinates are reindexed along `ι ≃ (#ι).out`. -/
private theorem i3114_realcompact_of_closedEmbedding {Z : Type u} [TopologicalSpace Z]
    {ι : Type u} {P : Z → (ι → ℝ)} (hP : IsClosedEmbedding P) : IsRealcompactSpace Z := by
  let Q : (ι → ℝ) ≃ₜ RealPower (Cardinal.mk ι) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk ι).out => ℝ)
      (Cardinal.outMkEquiv (α := ι)).symm
  refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨Cardinal.mk ι, Q ∘ P, Q.isEmbedding.comp hP.isEmbedding, ?_⟩
  rw [Set.range_comp]
  exact Q.isClosed_image.2 hP.isClosed_range

/-- Private helper: the product of two realcompact spaces is realcompact. -/
private theorem i3114_realcompact_prod {X B : Type u} [TopologicalSpace X]
    [TopologicalSpace B] (hX : IsRealcompactSpace X) (hB : IsRealcompactSpace B) :
    IsRealcompactSpace (X × B) := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  obtain ⟨n, g, hg, hgc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hB
  have hP : IsClosedEmbedding (Prod.map f g) :=
    Topology.IsClosedEmbedding.prodMap ⟨hf, hfc⟩ ⟨hg, hgc⟩
  let e := (Homeomorph.sumArrowHomeomorphProdArrow (X := ℝ) (ι := m.out) (ι' := n.out)).symm
  exact i3114_realcompact_of_closedEmbedding (P := e ∘ Prod.map f g)
    (e.isClosedEmbedding.comp hP)

/-- Engelking 3.11.14. Realcompactness is preserved backwards along a perfect mapping: if a Tychonoff
space `X` admits a perfect mapping `f` onto a realcompact space `Y`, then `X` is realcompact. -/
theorem isRealcompactSpace_of_isPerfectMapping
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (f : X → Y) (hf : IsPerfectMapping f) (hY : IsRealcompactSpace Y) :
    IsRealcompactSpace X := by
  -- Realcompactness is a topological property (invariant under homeomorphisms).
  have hP : IsTopologicalProperty (fun (X : Type u) [TopologicalSpace X] => IsRealcompactSpace X) := by
    intro A B _ _ g hg _ _ hA
    have hg' : IsHomeomorphism g := hg
    obtain ⟨e, rfl⟩ := isHomeomorphism_iff_exists_homeomorph.1 hg'
    exact i3114_realcompact_of_homeomorph e hA
  -- Realcompactness is hereditary with respect to closed subspaces (3.11.4).
  have hHered : IsHereditaryWrtClosed (fun (X : Type u) [TopologicalSpace X] => IsRealcompactSpace X) :=
    fun _ _ hX M hM => isRealcompactSpace_of_isClosed hX hM
  -- Multiplying a realcompact space by a compact space keeps it realcompact.
  have hMult : ∀ (Z : Type u) [TopologicalSpace Z], IsCompactSpace Z →
      ∀ (X : Type u) [TopologicalSpace X], IsRealcompactSpace X → IsRealcompactSpace (X × Z) := by
    intro Z _ hZ X _ hX'
    exact i3114_realcompact_prod hX'
      ((isCompactSpace_iff_isPseudocompactSpace_and_isRealcompactSpace.mp hZ).2)
  exact hasProperty_of_isPerfectMapping_to_hasProperty
    (P := fun (X : Type u) [TopologicalSpace X] => IsRealcompactSpace X) hP hHered hMult
    hX f hf hY

end Engelking

end I3_11_14

section I3_11_2

open Set Topology

namespace Engelking

universe u

/-! Local constructions for the Čech–Stone examples of 3.10.19 and 3.10.29, which the glossary
does not define (see `docs/glossary/3.10.md`). -/

-- LOCAL DEF: the copy of `ℕ` inside `βℝ` (the image of `n ↦ n` under the unit map `ℝ ↦ βℝ`).
/-- Engelking 3.10.29 (local construction): the discrete subspace `ℕ` of `βℝ`, as the image of `ℕ ⊂ ℝ`
under the Čech–Stone unit map. -/
def natInStoneCechReal : Set (StoneCech ℝ) :=
  range fun n : ℕ => stoneCechUnit (n : ℝ)

-- LOCAL DEF: the space `βℝ ∖ (βℕ ∖ ℕ)`, where `βℕ` is the closure of `ℕ` in `βℝ` (Corollary 3.6.8).
/-- Engelking 3.10.29 (local construction): the subspace `X = βℝ ∖ (βℕ ∖ ℕ)` of the Čech–Stone
compactification `βℝ`, with `βℕ` realised as the closure of `ℕ` in `βℝ`. -/
def example31029Set : Set (StoneCech ℝ) :=
  (closure natInStoneCechReal \ natInStoneCechReal)ᶜ

/-- A pseudocompact space is not realcompact unless it is compact (Engelking 3.11.1): if `X` were
realcompact, a pseudocompact `X` would be compact. -/
private theorem not_isRealcompactSpace_of_pseudocompact {X : Type u} [TopologicalSpace X]
    (hps : IsPseudocompactSpace X) (hnc : ¬ IsCompactSpace X) : ¬ IsRealcompactSpace X :=
  fun hR => hnc (isCompactSpace_iff_isPseudocompactSpace_and_isRealcompactSpace.2 ⟨hps, hR⟩)

/-- A countably compact Tychonoff space is pseudocompact: a continuous real function `f` gives an
increasing countable open cover `{|f| < n}`, and a finite subcover bounds `|f|`. -/
private theorem isPseudocompactSpace_of_countablyCompact {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hcc : IsCountablyCompactSpace X) : IsPseudocompactSpace X := by
  refine ⟨hT, fun f hf => ?_⟩
  let U : ℕ → Set X := fun n => {x | |f x| < (n : ℝ)}
  have hUo : ∀ n, IsOpen (U n) := fun n => isOpen_lt hf.abs continuous_const
  have hcov : ⋃₀ (Set.range U) = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨n, hn⟩ := exists_nat_gt |f x|
    exact mem_sUnion.2 ⟨U n, ⟨n, rfl⟩, show |f x| < (n : ℝ) from hn⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ :=
    hcc.2 (Set.range U) (Set.countable_range U) (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hidx : ∀ V ∈ 𝒱, ∃ n : ℕ, U n = V := fun V hV => h𝒱sub hV
  choose! g hg using hidx
  obtain ⟨N, hN⟩ := (h𝒱fin.image g).bddAbove
  have hbound : ∀ x, |f x| < (N : ℝ) := by
    intro x
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; exact mem_univ x
    obtain ⟨V, hV, hxV⟩ := hx
    have h1 : g V ≤ N := hN (mem_image_of_mem g hV)
    have h2 : |f x| < ((g V : ℕ) : ℝ) := by
      have : x ∈ U (g V) := by rw [hg V hV]; exact hxV
      exact this
    exact lt_of_lt_of_le h2 (Nat.cast_le.2 h1)
  refine isBoundedFunction_iff.2 ⟨⟨(N : ℝ), ?_⟩, ⟨-(N : ℝ), ?_⟩⟩
  · rintro _ ⟨x, rfl⟩
    exact (abs_lt.1 (hbound x)).2.le
  · rintro _ ⟨x, rfl⟩
    exact (abs_lt.1 (hbound x)).1.le

/-- A countably compact Tychonoff space which is not compact is not realcompact. -/
private theorem not_isRealcompactSpace_of_countablyCompact {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hcc : IsCountablyCompactSpace X) (hnc : ¬ IsCompactSpace X) :
    ¬ IsRealcompactSpace X :=
  not_isRealcompactSpace_of_pseudocompact (isPseudocompactSpace_of_countablyCompact hT hcc) hnc

/-- The Čech–Stone compactification `βℕ` has a point outside the image of `ℕ`: otherwise the
unit map would be onto, so `ℕ` would be compact, which it is not. -/
private theorem exists_not_mem_range_stoneCechUnit_nat :
    ∃ x : StoneCech ℕ, x ∉ range (stoneCechUnit : ℕ → StoneCech ℕ) := by
  by_contra h
  have hrange : range (stoneCechUnit : ℕ → StoneCech ℕ) = univ :=
    eq_univ_of_forall fun y => by
      by_contra hy
      exact h ⟨y, hy⟩
  have hc : IsCompact (univ : Set ℕ) := by
    rw [isEmbedding_stoneCechUnit.isCompact_iff, image_univ, hrange]
    exact isCompact_univ
  exact noncompact_univ ℕ hc

/-- Engelking 3.11.2. The space `W₀` of countable ordinals of Example 3.10.16 is not realcompact. -/
theorem not_isRealcompactSpace_ordinalW0 : ¬ IsRealcompactSpace ↥ordinalW0 := by
  have hT : IsTychonoff ↥ordinalW0 := by
    have hN : T4Space ↥ordinalW0 := isNormalSpace_iff_t4Space.1 ordinalW0_isNormalSpace
    exact isTychonoff_iff_t35Space.2 inferInstance
  exact not_isRealcompactSpace_of_countablyCompact hT isCountablyCompactSpace_ordinalW0
    not_isCompactSpace_ordinalW0

/-- Engelking 3.11.2. The space of Example 3.10.17, a dense subspace of the cube `I^ℝ` with countable
support, is not realcompact. -/
theorem not_isRealcompactSpace_example31017Space : ¬ IsRealcompactSpace Example31017Space :=
  not_isRealcompactSpace_of_countablyCompact (isTychonoff_iff_t35Space.2 inferInstance)
    example31017Space_isCountablyCompactSpace example31017Space_not_isCompactSpace

/-- Engelking 3.11.2. For every point `x` of `βℕ` outside `ℕ`, the space `βℕ ∖ {x}` of Example 3.10.18
is not realcompact. -/
theorem not_isRealcompactSpace_stoneCech_compl_point (x : StoneCech ℕ)
    (hx : x ∉ range (stoneCechUnit : ℕ → StoneCech ℕ)) :
    ¬ IsRealcompactSpace ↥({x}ᶜ : Set (StoneCech ℕ)) := by
  have hrem : x ∈ betaNat_local.remainder := hx
  exact fun h => not_isRealcompactSpace_of_countablyCompact (isTychonoff_iff_t35Space.2 inferInstance)
    (isCountablyCompactSpace_compl_singleton_betaNat x hrem)
    (not_isCompactSpace_compl_singleton_betaNat x hrem) h

/-- The points `n ↦ stoneCechUnit n` of `βℕ` are isolated. The proof uses the continuous extension of the
indicator function of `{n}`, as in Engelking 3.10.19. -/
private theorem isOpen_singleton_stoneCechUnit_nat_local (n : ℕ) :
    IsOpen ({stoneCechUnit n} : Set (StoneCech ℕ)) := by
  classical
  let g : ℕ → Bool := fun m => decide (m = n)
  have hg : Continuous g := _root_.continuous_of_discreteTopology
  let G : StoneCech ℕ → Bool := stoneCechExtend hg
  have hG : Continuous G := continuous_stoneCechExtend hg
  have hGc : ∀ m, G (stoneCechUnit m) = decide (m = n) :=
    fun m => stoneCechExtend_stoneCechUnit hg m
  let D : Set (StoneCech ℕ) := stoneCechUnit '' {m | m ≠ n}
  have hV : IsOpen (G ⁻¹' {true}) := hG.isOpen_preimage _ (isOpen_discrete _)
  have hVD : Disjoint (G ⁻¹' {true}) D := by
    refine Set.disjoint_left.2 fun p hp hq => ?_
    obtain ⟨m, hm, rfl⟩ := hq
    have h1 : G (stoneCechUnit m) = true := hp
    rw [hGc] at h1
    exact hm (of_decide_eq_true h1)
  have hcl : Disjoint (G ⁻¹' {true}) (closure D) := hVD.closure_right hV
  have hcover : (univ : Set (StoneCech ℕ)) ⊆ {stoneCechUnit n} ∪ closure D := by
    have hdense : closure (range (stoneCechUnit : ℕ → StoneCech ℕ)) = Set.univ :=
      denseRange_stoneCechUnit.closure_range
    rw [← hdense]
    refine closure_minimal ?_ (isClosed_singleton.union isClosed_closure)
    rintro _ ⟨m, rfl⟩
    by_cases hm : m = n
    · exact Or.inl (by rw [hm]; exact Set.mem_singleton _)
    · exact Or.inr (subset_closure (show stoneCechUnit m ∈ D from ⟨m, hm, rfl⟩))
  have heq : ({stoneCechUnit n} : Set (StoneCech ℕ)) = (closure D)ᶜ := by
    ext x
    constructor
    · rintro rfl hx
      have hxV : stoneCechUnit n ∈ G ⁻¹' {true} := by
        show G (stoneCechUnit n) ∈ ({true} : Set Bool)
        simp [hGc]
      exact Set.disjoint_left.1 hcl hxV hx
    · intro hx
      rcases hcover (mem_univ x) with h | h
      · exact h
      · exact absurd h hx
  rw [heq]
  exact isClosed_closure.isOpen_compl

/-- A countably compact subspace `S` of a Hausdorff space: every infinite subset of `S` has an
accumulation point in `S`. -/
private theorem exists_accPt_of_isCountablyCompactSpace_local {Z : Type} [TopologicalSpace Z]
    [T2Space Z] {S B : Set Z} (hS : IsCountablyCompactSpace ↥S) (hBS : B ⊆ S) (hBi : B.Infinite) :
    ∃ a ∈ S, AccPt a (Filter.principal B) :=
  isCountablyCompact_iff_infinite_subset_has_accPt.1
    (isCountablyCompact_iff_isCountablyCompact_univ.2 (isCountablyCompactSpace_iff.1 hS).2.isCountablyCompact_univ)
    B hBS hBi

/-- If `X ∩ Y = range c` with `c` an injective dense sequence of isolated points, `X ∪ Y` covering,
and `Y` countably compact, then `X` is not compact: a compact `X` is closed, hence all of the space,
so `Y = range c` is an infinite discrete set and cannot be countably compact. -/
private theorem not_isCompactSpace_of_pair_local {Z : Type} [TopologicalSpace Z] [T2Space Z]
    (c : ℕ → Z) (hd : DenseRange c) (hiso : ∀ n, IsOpen ({c n} : Set Z))
    (hinj : Function.Injective c) {X Y : Set Z} (hi : X ∩ Y = range c)
    (hY : IsCountablyCompactSpace ↥Y) : ¬ IsCompactSpace ↥X := by
  intro hX
  have hXc : IsClosed X := (isCompact_iff_compactSpace.2 hX.2).isClosed
  have hsub : range c ⊆ X := fun y hy => by
    have h : y ∈ X ∩ Y := by rw [hi]; exact hy
    exact h.1
  have hXu : (univ : Set Z) ⊆ X := by
    rw [← hd.closure_range]
    exact closure_minimal hsub hXc
  have hYsub : Y ⊆ range c := fun y hy => by
    have h : y ∈ X ∩ Y := ⟨hXu (mem_univ y), hy⟩
    rw [← hi]
    exact h
  have hrY : range c ⊆ Y := fun y hy => by
    have h : y ∈ X ∩ Y := by rw [hi]; exact hy
    exact h.2
  obtain ⟨a, haY, ha⟩ :=
    exists_accPt_of_isCountablyCompactSpace_local hY hrY (Set.infinite_range_of_injective hinj)
  obtain ⟨n, rfl⟩ := hYsub haY
  rw [accPt_iff_nhds] at ha
  obtain ⟨y, ⟨hy1, hy2⟩, hy3⟩ := ha {c n} ((hiso n).mem_nhds (Set.mem_singleton _))
  exact hy3 (Set.mem_singleton_iff.1 hy1)

/-- Engelking 3.11.2, for Example 3.10.19. The pair `X`, `Y` of countably compact Tychonoff subspaces of `βℕ`
(with `X ∪ Y = βℕ`, `X ∩ Y = ℕ`, and `X × Y` not countably compact) has both members not realcompact.
The statement asserts that such a pair exists and that its two members are not realcompact. The book's
transfinite construction of the pair is not formalized (see the existence statement in `I3_10_19`). -/
theorem exists_example31019_pair_not_isRealcompactSpace (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧
      X ∩ Y = range (betaCompactification ℕ hN).c ∧
      (IsTychonoff ↥X ∧ IsCountablyCompactSpace ↥X) ∧
      (IsTychonoff ↥Y ∧ IsCountablyCompactSpace ↥Y) ∧
      ¬ IsCountablyCompactSpace (↥X × ↥Y) ∧
      ¬ IsRealcompactSpace ↥X ∧ ¬ IsRealcompactSpace ↥Y := by
  obtain ⟨X, Y, hu, hi, hXT, hYT, hnp⟩ :=
    exists_countablyCompact_tychonoff_pair_prod_not_countablyCompact hN
  have hT2 : T2Space (betaCompactification ℕ hN).Y := (betaCompactification ℕ hN).t2
  have hiso : ∀ n, IsOpen ({(betaCompactification ℕ hN).c n} : Set (betaCompactification ℕ hN).Y) :=
    fun n => isOpen_singleton_stoneCechUnit_nat_local n
  have hd : DenseRange (betaCompactification ℕ hN).c := (betaCompactification ℕ hN).dense
  have hinj : Function.Injective (betaCompactification ℕ hN).c :=
    (betaCompactification ℕ hN).isEmbedding.injective
  refine ⟨X, Y, hu, hi, hXT, hYT, hnp,
    not_isRealcompactSpace_of_countablyCompact hXT.1 hXT.2
      (not_isCompactSpace_of_pair_local _ hd hiso hinj hi hYT.2),
    not_isRealcompactSpace_of_countablyCompact hYT.1 hYT.2
      (not_isCompactSpace_of_pair_local _ hd hiso hinj (by rw [Set.inter_comm]; exact hi) hXT.2)⟩

/-- Engelking 3.11.2. The space `βℝ ∖ (βℕ ∖ ℕ)` of Example 3.10.29 is not realcompact. -/
theorem not_isRealcompactSpace_example31029 : ¬ IsRealcompactSpace ↥example31029Set := by
  have hR : IsTychonoff ℝ := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  have hps : IsPseudocompactSpace ↥example31029Set := isPseudocompactSpace_example3_10_29 hR
  have hnc : ¬ IsCompactSpace ↥example31029Set := by
    rintro ⟨_, hc⟩
    have : CompactSpace (Example3_10_29Space hR) := hc
    -- the copy of `ℕ` is a closed discrete infinite subset of a compact space: impossible
    have hcpt : CompactSpace ↥{x : Example3_10_29Space hR |
        (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} :=
      isCompact_iff_compactSpace.1 (isClosed_natImage_in_example3_10_29 hR).isCompact
    have hdisc := discreteTopology_natImage_in_example3_10_29 hR
    have hfin : Finite ↥{x : Example3_10_29Space hR |
        (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} :=
      finite_of_compact_of_discrete
    have hlt := Cardinal.lt_aleph0_of_finite
      ↥{x : Example3_10_29Space hR |
        (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR}
    rw [card_natImage_in_example3_10_29 hR] at hlt
    exact lt_irrefl _ hlt
  exact not_isRealcompactSpace_of_pseudocompact hps hnc

/-- Engelking 3.11.2. There exist locally compact spaces which are not realcompact. The witness is required
to be Tychonoff, so that non-realcompactness is a genuine failure of the extension property and not just
the failure of Tychonoff. -/
theorem exists_isLocallyCompactSpace_isTychonoff_not_isRealcompactSpace :
    ∃ (X : Type) (_ : TopologicalSpace X), IsLocallyCompactSpace X ∧ IsTychonoff X ∧ ¬ IsRealcompactSpace X := by
  obtain ⟨x, hx⟩ := exists_not_mem_range_stoneCechUnit_nat
  refine ⟨↥({x}ᶜ : Set (StoneCech ℕ)), inferInstance, ?_, ?_, ?_⟩
  · exact isLocallyCompactSpace_iff_locallyCompactSpace.2 (IsOpen.locallyCompactSpace isOpen_compl_singleton)
  · exact isTychonoff_iff_t35Space.2 inferInstance
  · exact not_isRealcompactSpace_stoneCech_compl_point x hx

end Engelking

end I3_11_2

section I3_11_6

open Set Topology
namespace Engelking

universe u

/-- Private helper: a realcompact space is Hausdorff, since it is Tychonoff (so `T₁` and completely
regular, hence `T₃`). -/
private theorem i3116_t2_of_realcompact {Y : Type u} [TopologicalSpace Y]
    (h : IsRealcompactSpace Y) : T2Space Y := by
  obtain ⟨h1, h2⟩ := isTychonoff_iff.mp h.isTychonoff
  have : T1Space Y := h1
  have : CompletelyRegularSpace Y := h2
  infer_instance

/-- Private helper: the empty space is realcompact. Any embedding of it has empty range, which is
closed, so condition (RC1) (which demands the range be non-closed) can never hold. -/
private theorem i3116_realcompact_of_isEmpty {Y : Type u} [TopologicalSpace Y] [IsEmpty Y] :
    IsRealcompactSpace Y := by
  refine ⟨?_, ?_⟩
  · rw [isTychonoff_iff]
    exact ⟨inferInstance, inferInstance⟩
  · rintro ⟨Z, τ, r, _, hRC1, _⟩
    apply hRC1.2.1
    rw [Set.range_eq_empty, closure_empty]

/-- Engelking 3.11.6. The limit of an inverse system whose spaces are all realcompact is realcompact.
The index set and the spaces `X σ` live in the same universe `Type u`, so that the limit (a subspace of
a product of such spaces) lies in `Type u` as well, which is the universe `IsRealcompactSpace` expects. -/
theorem isRealcompactSpace_limit_of_inverseSystem
    {Idx : Type u} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hreal : ∀ σ, IsRealcompactSpace (X σ)) :
    IsRealcompactSpace S.Limit := by
  by_cases hne : ∀ σ, Nonempty (X σ)
  · -- The limit is the set of threads, a closed subset of the product (the spaces are Hausdorff),
    -- and the product of realcompact spaces is realcompact (3.11.5). Closed subspaces of
    -- realcompact spaces are realcompact (3.11.4).
    have : ∀ σ, T2Space (X σ) := fun σ => i3116_t2_of_realcompact (hreal σ)
    have hP : IsRealcompactSpace (∀ σ, X σ) := (isRealcompactSpace_pi_iff hne).mpr hreal
    have hcl : IsClosed {x : ∀ σ, X σ | S.IsThread x} := isClosed_threads_of_t2 S
    exact isRealcompactSpace_of_isClosed hP hcl
  · -- Some factor is empty, so there are no threads and the limit is empty, hence realcompact.
    obtain ⟨σ, hσ⟩ := not_forall.mp hne
    rw [not_nonempty_iff] at hσ
    have : IsEmpty S.Limit :=
      ⟨fun x => IsEmpty.false (x.1 σ)⟩
    exact i3116_realcompact_of_isEmpty

end Engelking

end I3_11_6

section I3_11_D_hereditary_functionally_open

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.hereditary-functionally-open. Realcompactness passes to every functionally open
subspace: if `X` is realcompact and `M ⊆ X` is functionally open, then the subspace `M` is realcompact. -/
theorem isRealcompactSpace_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X]
    (hX : IsRealcompactSpace X) {M : Set X} (hM : IsFunctionallyOpen M) :
    IsRealcompactSpace M := by
  -- a functionally open set is the non-vanishing set of a continuous real function `g`
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hM
  -- the real line placed in the universe of `X`
  let f : X → ULift.{u} ℝ := fun x => ULift.up (g x)
  have hf : Continuous f := continuous_uliftUp.comp hg
  -- the subspace of nonzero reals is Lindelöf (second countable), hence realcompact by 3.11.12
  let B : Set (ULift.{u} ℝ) := {y | y.down ≠ 0}
  have hB : IsRealcompactSpace B :=
    isRealcompactSpace_of_isLindelofSpace
      (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)
  -- the preimage of `B` under `f` is exactly the set `g⁻¹(ℝ \ {0})`
  have hpre : f ⁻¹' B = g ⁻¹' {0}ᶜ := by
    ext x
    simp [f, B]
  rw [← hpre]
  exact isRealcompactSpace_preimage_of_continuous hX hf hB

end Engelking

end I3_11_D_hereditary_functionally_open

section I3_11_D_non_k_spaces

open Set Topology

namespace Engelking

universe u

/-! The example: the points are `ℕ` (as `some n`) together with one extra point `∞ = none`.
Fix a non-principal ultrafilter `p` on `ℕ`. A set `S` is open when `∞ ∉ S`, or when the set of
natural numbers `n` with `some n ∈ S` belongs to `p`. This is a countable space; it is regular, so
Lindelöf, hence realcompact by 3.11.12, and it is not a k-space because `ℕ` is closed in the k-space
sense but not closed. -/

private abbrev PIdx : Type u := ULift.{u} ℕ

private noncomputable def pUlt : Ultrafilter PIdx.{u} := Ultrafilter.of Filter.cofinite

private lemma mem_pUlt_of_finite {s : Set PIdx.{u}} (hs : s.Finite) : sᶜ ∈ pUlt.{u} :=
  Ultrafilter.of_le Filter.cofinite hs.compl_mem_cofinite

private lemma compl_singleton_mem_pUlt (a : PIdx.{u}) : ({a}ᶜ : Set PIdx.{u}) ∈ pUlt.{u} :=
  mem_pUlt_of_finite (Set.finite_singleton a)

private def ptOpen (S : Set (Option PIdx.{u})) : Prop :=
  none ∉ S ∨ Option.some ⁻¹' S ∈ pUlt.{u}

private lemma ptOpen_univ : ptOpen (univ : Set (Option PIdx.{u})) :=
  Or.inr (by rw [Set.preimage_univ]; exact Filter.univ_mem)

private lemma ptOpen_inter {S T : Set (Option PIdx.{u})} (hS : ptOpen S) (hT : ptOpen T) :
    ptOpen (S ∩ T) := by
  rcases hS with hS | hS
  · exact Or.inl fun h => hS h.1
  · rcases hT with hT | hT
    · exact Or.inl fun h => hT h.2
    · exact Or.inr (by rw [Set.preimage_inter]; exact Filter.inter_mem hS hT)

private lemma ptOpen_sUnion {F : Set (Set (Option PIdx.{u}))} (hF : ∀ t ∈ F, ptOpen t) :
    ptOpen (⋃₀ F) := by
  by_cases h : ∃ t ∈ F, none ∈ t
  · obtain ⟨t, ht, hn⟩ := h
    rcases hF t ht with h1 | h1
    · exact absurd hn h1
    · exact Or.inr (Filter.mem_of_superset h1 fun a ha => ⟨t, ht, ha⟩)
  · simp only [not_exists, not_and] at h
    exact Or.inl fun ⟨t, ht, hn⟩ => h t ht hn

private local instance ptSpace : TopologicalSpace (Option PIdx.{u}) where
  IsOpen := ptOpen
  isOpen_univ := ptOpen_univ
  isOpen_inter _ _ hS hT := ptOpen_inter hS hT
  isOpen_sUnion _ hF := ptOpen_sUnion hF

private lemma isOpen_ptOpen {S : Set (Option PIdx.{u})} : IsOpen S ↔ ptOpen S := Iff.rfl

private lemma isOpen_singleton_of_ne {x : Option PIdx.{u}} (hx : x ≠ none) :
    IsOpen ({x} : Set (Option PIdx.{u})) :=
  isOpen_ptOpen.2 (Or.inl fun h => hx (Set.mem_singleton_iff.1 h).symm)

private lemma isOpen_compl_singleton_I3_11_D_non_k_spaces (x : Option PIdx.{u}) :
    IsOpen ({x}ᶜ : Set (Option PIdx.{u})) := by
  cases x with
  | none => exact isOpen_ptOpen.2 (Or.inl fun h => h (Set.mem_singleton none))
  | some a =>
    refine isOpen_ptOpen.2 (Or.inr ?_)
    have h : Option.some ⁻¹' ({some a}ᶜ : Set (Option PIdx.{u})) = ({a}ᶜ : Set PIdx.{u}) := by
      ext b
      simp
    rw [h]
    exact compl_singleton_mem_pUlt a

private local instance ptT1 : T1Space (Option PIdx.{u}) :=
  ⟨fun x => isOpen_compl_iff.1 (isOpen_compl_singleton_I3_11_D_non_k_spaces x)⟩

private lemma isRegularSpace_pt : IsRegularSpace (Option PIdx.{u}) := by
  refine ⟨inferInstance, fun x F hF hx => ?_⟩
  cases x with
  | none =>
    refine ⟨Fᶜ, F, hF.isOpen_compl, isOpen_ptOpen.2 (Or.inl hx), hx, subset_refl F, ?_⟩
    exact Set.compl_inter_self F
  | some a =>
    refine ⟨{some a}, {some a}ᶜ, isOpen_singleton_of_ne (Option.some_ne_none a),
      isOpen_compl_singleton_I3_11_D_non_k_spaces _, rfl, Set.subset_compl_singleton_iff.2 hx, ?_⟩
    exact Set.inter_compl_self _

private lemma isLindelof_pt : IsLindelofSpace (Option PIdx.{u}) := by
  refine ⟨isRegularSpace_pt, fun {S} U hU => ?_⟩
  have hcov' : (⋃ s, U s) = univ := hU.1
  have hcov : ∀ x, ∃ s, x ∈ U s := fun x => by
    have hx : x ∈ ⋃ s, U s := by
      rw [hcov']
      exact Set.mem_univ x
    exact Set.mem_iUnion.1 hx
  choose g hg using hcov
  exact ⟨Set.range g, Set.countable_range g,
    Set.eq_univ_of_forall fun x => Set.mem_iUnion₂.2 ⟨g x, ⟨x, rfl⟩, hg x⟩⟩

/-- For a compact set `K` and a set `C` of `ℕ` whose complement lies in `p`, only finitely many
points of `K` are of the form `some n` with `n ∈ C`. -/
private lemma finite_inter_some_image {K : Set (Option PIdx.{u})} (hK : IsCompact K)
    {C : Set PIdx.{u}} (hC : Cᶜ ∈ pUlt.{u}) : (K ∩ Option.some '' C).Finite := by
  classical
  let V : Set (Option PIdx.{u}) := {x | x ∉ Option.some '' C}
  have hV : IsOpen V := by
    refine isOpen_ptOpen.2 (Or.inr ?_)
    have h : Option.some ⁻¹' V = Cᶜ := by
      ext a
      refine ⟨fun h hac => h ⟨a, hac, rfl⟩, ?_⟩
      rintro hac ⟨b, hb, hba⟩
      have hab : b = a := Option.some_injective _ hba
      exact hac (hab ▸ hb)
    rw [h]
    exact hC
  have hnoneV : (none : Option PIdx.{u}) ∈ V := by
    show none ∉ Option.some '' C
    rintro ⟨a, -, h⟩
    cases h
  let c : Option PIdx.{u} → Set (Option PIdx.{u}) := fun x => if x ∈ V then V else {x}
  have hc : ∀ x, IsOpen (c x) := by
    intro x
    by_cases hx : x ∈ V
    · simp only [c, hx, ↓reduceIte]
      exact hV
    · simp only [c, hx, ↓reduceIte]
      apply isOpen_singleton_of_ne
      rintro rfl
      exact hx hnoneV
  have hcov : K ⊆ ⋃ x, c x := by
    intro x _
    rw [Set.mem_iUnion]
    refine ⟨x, ?_⟩
    by_cases hx : x ∈ V
    · simp only [c, hx, ↓reduceIte]
    · simp only [c, hx, ↓reduceIte]
      exact Set.mem_singleton x
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover c hc hcov
  refine t.finite_toSet.subset ?_
  rintro s ⟨hsK, a, ha, rfl⟩
  have hs := ht hsK
  rw [Set.mem_iUnion₂] at hs
  obtain ⟨i, hi, hsi⟩ := hs
  by_cases hiV : i ∈ V
  · simp only [c, hiV, ↓reduceIte] at hsi
    exact (hsi ⟨a, ha, rfl⟩).elim
  · simp only [c, hiV, ↓reduceIte] at hsi
    rw [Finset.mem_coe, Set.mem_singleton_iff.1 hsi]
    exact hi

/-- A compact set `K` of the space has only finitely many points of `ℕ`, in the form of the
preimage under `some` being finite. -/
private lemma finite_preimage_some_of_isCompact {K : Set (Option PIdx.{u})} (hK : IsCompact K) :
    (Option.some ⁻¹' K : Set PIdx.{u}).Finite := by
  by_contra hD
  set D : Set PIdx.{u} := Option.some ⁻¹' K with hDdef
  have hDi : D.Infinite := hD
  have : Infinite D := hDi.to_subtype
  let e : ℕ ↪ D := Infinite.natEmbedding D
  let g : ℕ → PIdx.{u} := fun n => (e n : PIdx.{u})
  have hg_inj : Function.Injective g := Subtype.val_injective.comp e.injective
  have hgK : ∀ n, some (g n) ∈ K := fun n => (e n).2
  have hE : (Set.range fun k : ℕ => g (2 * k)).Infinite :=
    Set.infinite_range_of_injective fun a b h => by
      have := hg_inj h
      omega
  have hF : (Set.range fun k : ℕ => g (2 * k + 1)).Infinite :=
    Set.infinite_range_of_injective fun a b h => by
      have := hg_inj h
      omega
  have hEF : ∀ x, x ∈ Set.range (fun k : ℕ => g (2 * k)) →
      x ∉ Set.range (fun k : ℕ => g (2 * k + 1)) := by
    rintro x ⟨a, rfl⟩ ⟨b, hb⟩
    have := hg_inj hb
    omega
  have hmemE : ∀ x ∈ Set.range (fun k : ℕ => g (2 * k)), some x ∈ K := by
    rintro x ⟨k, rfl⟩
    exact hgK _
  have hmemF : ∀ x ∈ Set.range (fun k : ℕ => g (2 * k + 1)), some x ∈ K := by
    rintro x ⟨k, rfl⟩
    exact hgK _
  have key : ∀ G : Set PIdx.{u}, (∀ x ∈ G, some x ∈ K) → G.Infinite → Gᶜ ∈ pUlt.{u} → False := by
    intro G hGK hGi hGc
    have hfin := finite_inter_some_image hK hGc
    have hsub : Option.some '' G ⊆ K ∩ Option.some '' G := fun y hy => by
      obtain ⟨x, hx, rfl⟩ := hy
      exact ⟨hGK x hx, ⟨x, hx, rfl⟩⟩
    have hG : G.Finite :=
      Set.Finite.of_finite_image (hfin.subset hsub) (Option.some_injective _).injOn
    exact hGi hG
  by_cases hEm : Set.range (fun k : ℕ => g (2 * k)) ∈ pUlt.{u}
  · have hFn : Set.range (fun k : ℕ => g (2 * k + 1)) ∉ pUlt.{u} := by
      intro hFm
      obtain ⟨x, hxE, hxF⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hEm hFm)
      exact hEF x hxE hxF
    exact key _ hmemF hF (Ultrafilter.compl_mem_iff_notMem.2 hFn)
  · exact key _ hmemE hE (Ultrafilter.compl_mem_iff_notMem.2 hEm)

/-- For a compact set `K`, the points of `K` other than `∞` form a finite set. -/
private lemma finite_of_isCompact {K : Set (Option PIdx.{u})} (hK : IsCompact K) :
    (K ∩ {x | x ≠ none}).Finite := by
  refine ((finite_preimage_some_of_isCompact hK).image Option.some).subset ?_
  rintro x ⟨hxK, hxne⟩
  obtain ⟨a, rfl⟩ := Option.ne_none_iff_exists'.1 hxne
  exact ⟨a, hxK, rfl⟩

/-- The space is not a k-space: the set of points other than `∞` is not closed, but it has closed
intersections with compact sets, and this transfers through the quotient map. -/
private lemma not_isKSpace_pt : ¬ IsKSpace (Option PIdx.{u}) := by
  rintro ⟨-, Y, τY, f, hloc, hf⟩
  obtain ⟨hcont, hqm⟩ := isQuotientMapping_iff.1 hf
  have hBcl : IsClosed (f ⁻¹' {x : Option PIdx.{u} | x ≠ none}) := by
    refine isClosed_of_closure_subset fun y hy => ?_
    by_contra hyB
    have hfy : f y = none := by
      by_contra h
      exact hyB h
    obtain ⟨U, hUn, hUc⟩ := hloc y
    have hKn : closure U ∈ 𝓝 y :=
      Filter.mem_of_superset (hUn.1.mem_nhds hUn.2) subset_closure
    have hK : IsCompact (closure U) := isCompact_iff_compactSpace.2 hUc.2
    have hfin := finite_of_isCompact (hK.image hcont)
    have hclosedS : IsClosed (f '' closure U ∩ {x : Option PIdx.{u} | x ≠ none}) :=
      hfin.isClosed
    have hsub : f ⁻¹' {x : Option PIdx.{u} | x ≠ none} ∩ closure U ⊆
        f ⁻¹' (f '' closure U ∩ {x : Option PIdx.{u} | x ≠ none}) := by
      rintro b ⟨hbB, hbK⟩
      exact ⟨mem_image_of_mem f hbK, hbB⟩
    have hcl : closure (f ⁻¹' {x : Option PIdx.{u} | x ≠ none} ∩ closure U) ⊆
        f ⁻¹' (f '' closure U ∩ {x : Option PIdx.{u} | x ≠ none}) :=
      closure_minimal hsub (hclosedS.preimage hcont)
    have hyc : y ∈ closure (f ⁻¹' {x : Option PIdx.{u} | x ≠ none} ∩ closure U) := by
      rw [mem_closure_iff_nhds]
      intro t ht
      obtain ⟨z, ⟨hzt, hzK⟩, hzB⟩ :=
        mem_closure_iff_nhds.1 hy (t ∩ closure U) (Filter.inter_mem ht hKn)
      exact ⟨z, hzt, hzB, hzK⟩
    have h3 : f y ∈ f '' closure U ∩ {x : Option PIdx.{u} | x ≠ none} := hcl hyc
    have h4 : f y ∈ {x : Option PIdx.{u} | x ≠ none} := h3.2
    exact h4 hfy
  have hAcl : IsClosed {x : Option PIdx.{u} | x ≠ none} := hqm.isClosed_preimage.1 hBcl
  have hnone : (none : Option PIdx.{u}) ∈ closure {x : Option PIdx.{u} | x ≠ none} := by
    rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨U, hUt, hUo, hnU⟩ := mem_nhds_iff.1 ht
    have hU : Option.some ⁻¹' U ∈ pUlt.{u} :=
      (isOpen_ptOpen.1 hUo).resolve_left (fun h => h hnU)
    obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem hU
    exact ⟨some a, hUt (show some a ∈ U from ha), Option.some_ne_none a⟩
  rw [hAcl.closure_eq] at hnone
  exact (hnone : (none : Option PIdx.{u}) ≠ none) rfl

/-- Engelking 3.11.D.non-k-spaces. There exist realcompact spaces that are not k-spaces. -/
theorem exists_isRealcompactSpace_and_not_isKSpace :
    ∃ (X : Type u) (τ : TopologicalSpace X), @IsRealcompactSpace X τ ∧ ¬ @IsKSpace X τ :=
  ⟨Option PIdx.{u}, inferInstance, isRealcompactSpace_of_isLindelofSpace isLindelof_pt,
    not_isKSpace_pt⟩

end Engelking

end I3_11_D_non_k_spaces

section I3_11_D_not_invariant_continuous

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.not-invariant-continuous. The space `W₀` of all countable ordinals is a
continuous image of the discrete space `D(𝔠)` of cardinality the continuum. The space `W₀` lives in
the universe of `OrdinalW` (Type 1), so the discrete space is taken in that universe as well. -/
theorem exists_continuous_surjection_discreteSpace_continuum_onto_ordinalW0 :
    ∃ f : DiscreteSpace (Cardinal.continuum.{1}) → ↥ordinalW0,
      Continuous f ∧ Function.Surjective f := by
  -- `W₀` injects into the ordinals below `ω₁`, which have cardinality `ℵ₁ ≤ 𝔠`; a discrete
  -- domain makes every map continuous, so an inverse of an injection gives the surjection.
  have h0 : (ordinalWZero : OrdinalW).1 ≠ Ordinal.omega 1 := (Ordinal.omega_pos 1).ne
  have hsub : ∀ x : ↥ordinalW0, x.1.1 < Ordinal.omega 1 := fun x =>
    lt_of_le_of_ne (Set.mem_Iic.1 x.1.2) x.2
  let g : ↥ordinalW0 → ↥(Set.Iio (Ordinal.omega 1)) := fun x => ⟨x.1.1, hsub x⟩
  have hg : Function.Injective g := by
    intro a b h
    have := congrArg Subtype.val h
    exact Subtype.ext (Subtype.ext this)
  have hcard : Cardinal.mk ↥(Set.Iio (Ordinal.omega 1)) ≤ Cardinal.continuum.{1} := by
    rw [Ordinal.cardinalMk_Iio, ← Cardinal.ord_aleph, Cardinal.card_ord, Cardinal.lift_aleph,
      Ordinal.lift_one]
    exact Cardinal.aleph_one_le_continuum
  have hle : Cardinal.mk ↥ordinalW0 ≤ Cardinal.mk (DiscreteSpace (Cardinal.continuum.{1})) := by
    rw [mk_discreteSpace]
    exact (Cardinal.mk_le_of_injective hg).trans hcard
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  have hne : Nonempty ↥ordinalW0 := ⟨⟨ordinalWZero, h0⟩⟩
  exact ⟨Function.invFun e, _root_.continuous_of_discreteTopology, Function.invFun_surjective e.injective⟩

/-- Private helper: the cardinal of `W₀` is at most the continuum (of universe `1`). -/
private theorem mk_ordinalW0_le_continuum' : Cardinal.mk ↥ordinalW0 ≤ Cardinal.continuum.{1} := by
  have hsub : ∀ x : ↥ordinalW0, x.1.1 < Ordinal.omega 1 := fun x =>
    lt_of_le_of_ne (Set.mem_Iic.1 x.1.2) x.2
  let g : ↥ordinalW0 → ↥(Set.Iio (Ordinal.omega 1)) := fun x => ⟨x.1.1, hsub x⟩
  have hg : Function.Injective g := by
    intro a b h
    have := congrArg Subtype.val h
    exact Subtype.ext (Subtype.ext this)
  have hcard : Cardinal.mk ↥(Set.Iio (Ordinal.omega 1)) ≤ Cardinal.continuum.{1} := by
    rw [Ordinal.cardinalMk_Iio, ← Cardinal.ord_aleph, Cardinal.card_ord, Cardinal.lift_aleph,
      Ordinal.lift_one]
    exact Cardinal.aleph_one_le_continuum
  exact (Cardinal.mk_le_of_injective hg).trans hcard

/-- Private helper: a homeomorphic image of a Tychonoff space is Tychonoff. -/
private theorem isTychonoff_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (H : X ≃ₜ Y) (hY : IsTychonoff Y) : IsTychonoff X := by
  unfold IsTychonoff at hY ⊢
  obtain ⟨hT1, hcr⟩ := hY
  have := hT1
  refine ⟨H.isEmbedding.t1Space, fun x F hF hxF => ?_⟩
  have hnot : H x ∉ H '' F := by
    rintro ⟨y, hy, hyx⟩
    exact hxF (H.injective hyx ▸ hy)
  obtain ⟨φ, hφ, h0, h1⟩ := hcr (H x) (H '' F) (H.isClosedMap F hF) hnot
  refine ⟨φ ∘ H, hφ.comp H.continuous, by simp [h0], fun y hy => ?_⟩
  simp [h1 (H y) (Set.mem_image_of_mem H hy)]

/-- Private helper: a homeomorphic image of a countably compact space is countably compact. -/
private theorem isCountablyCompactSpace_of_homeomorph_I3_11_D_not_invariant_continuous {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (H : X ≃ₜ Y) (hY : IsCountablyCompactSpace Y) :
    IsCountablyCompactSpace X := by
  obtain ⟨hT2, hcc⟩ := isCountablyCompactSpace_iff.1 hY
  have := hT2
  refine isCountablyCompactSpace_iff.2 ⟨H.isEmbedding.t2Space, ?_⟩
  rw [← isCountablyCompact_univ_iff] at hcc ⊢
  rw [H.isEmbedding.isCountablyCompact_iff, Set.image_univ, H.surjective.range_eq]
  exact hcc

/-- Private helper: a homeomorphic image of a non-compact space is non-compact. -/
private theorem not_isCompactSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (H : X ≃ₜ Y) (hY : ¬ IsCompactSpace Y) : ¬ IsCompactSpace X := by
  rintro ⟨hT2, hc⟩
  refine hY ⟨H.symm.isEmbedding.t2Space, ?_⟩
  have := hc
  exact H.compactSpace

/-- Private helper: a continuous real function on a countably compact Tychonoff space is bounded. -/
private theorem isPseudocompactSpace_of_countablyCompact' {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hcc : IsCountablyCompactSpace X) : IsPseudocompactSpace X := by
  refine ⟨hT, fun f hf => ?_⟩
  let U : ℕ → Set X := fun n => {x | |f x| < (n : ℝ)}
  have hUo : ∀ n, IsOpen (U n) := fun n => isOpen_lt hf.abs continuous_const
  have hcov : ⋃₀ (Set.range U) = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨n, hn⟩ := exists_nat_gt |f x|
    exact mem_sUnion.2 ⟨U n, ⟨n, rfl⟩, show |f x| < (n : ℝ) from hn⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ :=
    hcc.2 (Set.range U) (Set.countable_range U) (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hidx : ∀ V ∈ 𝒱, ∃ n : ℕ, U n = V := fun V hV => h𝒱sub hV
  choose! g hg using hidx
  obtain ⟨N, hN⟩ := (h𝒱fin.image g).bddAbove
  have hbound : ∀ x, |f x| < (N : ℝ) := by
    intro x
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; exact mem_univ x
    obtain ⟨V, hV, hxV⟩ := hx
    have h1 : g V ≤ N := hN (mem_image_of_mem g hV)
    have h2 : |f x| < ((g V : ℕ) : ℝ) := by
      have : x ∈ U (g V) := by rw [hg V hV]; exact hxV
      exact this
    exact lt_of_lt_of_le h2 (Nat.cast_le.2 h1)
  refine isBoundedFunction_iff.2 ⟨⟨(N : ℝ), ?_⟩, ⟨-(N : ℝ), ?_⟩⟩
  · rintro _ ⟨x, rfl⟩
    exact (abs_lt.1 (hbound x)).2.le
  · rintro _ ⟨x, rfl⟩
    exact (abs_lt.1 (hbound x)).1.le

/-- Private helper: a countably compact Tychonoff space which is not compact is not realcompact. -/
private theorem not_isRealcompactSpace_of_countablyCompact' {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hcc : IsCountablyCompactSpace X) (hnc : ¬ IsCompactSpace X) :
    ¬ IsRealcompactSpace X := fun hR =>
  hnc (isCompactSpace_iff_isPseudocompactSpace_and_isRealcompactSpace.2
    ⟨isPseudocompactSpace_of_countablyCompact' hT hcc, hR⟩)

/-- Private helper: the universe lift `ULift X` of a realcompact space `X` (in universe `0`) is
realcompact in an arbitrary universe. It is a closed embedding into a power of `ℝ`, reindexed by
the universe-`u` lift of the index set. -/
private theorem isRealcompactSpace_ulift_of_type0 {X : Type} [TopologicalSpace X]
    (hX : IsRealcompactSpace X) : IsRealcompactSpace (ULift.{u} X) := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  let Φ : (m.out → ℝ) ≃ₜ (ULift.{u} m.out → ℝ) :=
    (Homeomorph.piCongrLeft (Y := fun _ : m.out => ℝ) Equiv.ulift).symm
  let Ψ : (ULift.{u} m.out → ℝ) ≃ₜ RealPower (Cardinal.mk (ULift.{u} m.out)) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk (ULift.{u} m.out)).out => ℝ)
      (Cardinal.outMkEquiv (α := ULift.{u} m.out)).symm
  have hfcl : IsClosedEmbedding f := ⟨hf, hfc⟩
  have hF : IsClosedEmbedding (fun x : ULift.{u} X => Ψ (Φ (f x.down))) :=
    Ψ.isClosedEmbedding.comp
      (Φ.isClosedEmbedding.comp (hfcl.comp Homeomorph.ulift.isClosedEmbedding))
  exact (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨Cardinal.mk (ULift.{u} m.out), _, hF.isEmbedding, hF.isClosed_range⟩

/-- Private helper: there is a Tychonoff space `Z` of universe `0`, homeomorphic to `W₀`, of
cardinality at most the continuum `𝔠` (of universe `0`). -/
private theorem exists_type0_model :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Nonempty (↥ordinalW0 ≃ₜ Z) ∧
      Cardinal.mk Z ≤ Cardinal.continuum.{0} := by
  have hle : Cardinal.mk ↥ordinalW0 ≤ Cardinal.lift.{1} Cardinal.continuum.{0} := by
    rw [Cardinal.lift_continuum]
    exact mk_ordinalW0_le_continuum'
  obtain ⟨a, hac, ha⟩ := Cardinal.le_lift_iff.1 hle
  have heq : Cardinal.lift.{0} (Cardinal.mk ↥ordinalW0) = Cardinal.lift.{1} (Cardinal.mk a.out) := by
    rw [Cardinal.lift_uzero, Cardinal.mk_out, ha]
  obtain ⟨e⟩ := Cardinal.lift_mk_eq'.1 heq
  let _inst : TopologicalSpace a.out := TopologicalSpace.induced e.symm inferInstance
  refine ⟨a.out, inferInstance,
    ⟨{ toEquiv := e
       continuous_toFun := continuous_induced_rng.2
         (continuous_id.congr fun x => (e.symm_apply_apply x).symm)
       continuous_invFun := continuous_induced_dom }⟩, ?_⟩
  rw [Cardinal.mk_out]
  exact hac

theorem exists_realcompact_continuous_surjection_onto_non_realcompact :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
      (f : X → Y),
      IsRealcompactSpace X ∧ IsTychonoff Y ∧ ¬ IsRealcompactSpace Y ∧
        Continuous f ∧ Function.Surjective f := by
  obtain ⟨Z, hZ, ⟨h⟩, hcard⟩ := exists_type0_model
  have h0 : (ordinalWZero : OrdinalW).1 ≠ Ordinal.omega 1 := (Ordinal.omega_pos 1).ne
  have hZne : Nonempty Z := ⟨h ⟨ordinalWZero, h0⟩⟩
  have hle2 : Cardinal.mk Z ≤ Cardinal.mk (DiscreteSpace (Cardinal.continuum.{0})) := by
    rw [mk_discreteSpace]
    exact hcard
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle2
  let g : DiscreteSpace (Cardinal.continuum.{0}) → Z := Function.invFun e
  have hgs : Function.Surjective g := Function.invFun_surjective e.injective
  have hgc : Continuous g := _root_.continuous_of_discreteTopology
  have hfc : Continuous (fun x : ULift.{u} (DiscreteSpace (Cardinal.continuum.{0})) =>
      (ULift.up (g x.down) : ULift.{u} Z)) :=
    continuous_uliftUp.comp (hgc.comp continuous_uliftDown)
  let H : ↥ordinalW0 ≃ₜ ULift.{u} Z := h.trans Homeomorph.ulift.symm
  have hN : T4Space ↥ordinalW0 := isNormalSpace_iff_t4Space.1 ordinalW0_isNormalSpace
  have hTw : IsTychonoff ↥ordinalW0 := isTychonoff_iff_t35Space.2 inferInstance
  have hT : IsTychonoff (ULift.{u} Z) := isTychonoff_of_homeomorph H.symm hTw
  have hcc : IsCountablyCompactSpace (ULift.{u} Z) :=
    isCountablyCompactSpace_of_homeomorph_I3_11_D_not_invariant_continuous H.symm isCountablyCompactSpace_ordinalW0
  have hnc : ¬ IsCompactSpace (ULift.{u} Z) :=
    not_isCompactSpace_of_homeomorph H.symm not_isCompactSpace_ordinalW0
  have hnrc : ¬ IsRealcompactSpace (ULift.{u} Z) :=
    not_isRealcompactSpace_of_countablyCompact' hT hcc hnc
  refine ⟨ULift.{u} (DiscreteSpace (Cardinal.continuum.{0})), inferInstance, ULift.{u} Z,
    inferInstance, fun x => ULift.up (g x.down),
    isRealcompactSpace_ulift_of_type0 isRealcompactSpace_discreteSpace_continuum, hT, hnrc,
    hfc, ?_⟩
  intro y
  obtain ⟨d, hd⟩ := hgs y.down
  exact ⟨ULift.up d, by apply ULift.ext; simpa using hd⟩

end Engelking

end I3_11_D_not_invariant_continuous
