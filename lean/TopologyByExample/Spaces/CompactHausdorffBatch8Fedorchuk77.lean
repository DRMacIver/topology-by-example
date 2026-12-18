/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import Mathlib.Tactic.Linter.HaveILetI
import Mathlib.Tactic.TypeStar

/-!
# Fedorchuk (1977) compacta under `𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠`

Under the consistent pair of cardinal axioms `𝔰 = ℵ₁`
(`TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1`) and
`2^{ℵ₁} = 𝔠` (`(2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum`),
we construct three compact Hausdorff spaces in `Type`:

1. `TopologyByExample.Fedorchuk77Zd.Space hs h2`: a zero-dimensional compact Hausdorff space of
   cardinality and weight at most `𝔠` that fails the countable chain condition, fails countable
   tightness, has no nontrivial convergent sequence, and contains no copy of `βℕ`.
2. `TopologyByExample.Fedorchuk77SepZd.Space hs h2`: a closed separable subspace of
   `Fedorchuk77Zd.Space hs h2`, which is therefore zero-dimensional, separable, ccc, compact
   Hausdorff, of cardinality and weight at most `𝔠`, has no nontrivial convergent sequence,
   contains no copy of `βℕ`, and still fails countable tightness (mapping continuously onto
   `{0, 1}^{ω₁}` via an independent family on `ℕ`).
3. `TopologyByExample.Fedorchuk77Conn.Space hs h2`: a connected compact Hausdorff space of
   cardinality and weight at most `𝔠` that fails the countable chain condition, fails countable
   tightness, has no nontrivial convergent sequence, and contains no copy of `βℕ`.

All three spaces are built by an elementary `ω₁`-stage transfinite pullback-resolution inverse
system using Watson resolutions with fibers `Bool` (for the zero-dimensional constructions) or
`unitInterval` (for the connected construction). At successor stage `δ + 1` with scheduled pair
`(α, γ)` (`α ≤ δ`), a resolution of the stage-`α` factor is pulled back along the projection from
stage `δ`; at limit stages and at `ω₁`, the inverse-limit topology is taken. Because every
countable stage is compact, Hausdorff, and first countable, a splitting family of size `ℵ₁`
destroys all nontrivial convergent sequences across the entire `ω₁`-limit.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped Ordinal TopologyByExample unitInterval

namespace TopologyByExample

open CardinalCharacteristics

namespace Fedorchuk77Internal

/-! ### Part 1: General topological, ordinal, and combinatorial helpers -/

/-- `OmegaOne` has cardinality `ℵ₁`. -/
private theorem mk_omegaOne : #OmegaOne = Cardinal.aleph.{0} 1 := by
  change #(ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- `ℕ → Bool` has cardinality `𝔠`. -/
private theorem mk_cantor : #(ℕ → Bool) = 𝔠 := by
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.two_power_aleph0]

/-- Abstract transport of `Tendsto` along a continuous map between explicit topologies, avoiding
global product-topology instance interference. -/
private theorem tendsto_comp_top {A B : Type} (τA : TopologicalSpace A) (τB : TopologicalSpace B)
    {f : A → B} (hf : @Continuous A B τA τB f) {g : ℕ → A} {z : A}
    (hg : @Tendsto ℕ A g atTop (@nhds A τA z)) :
    @Tendsto ℕ B (f ∘ g) atTop (@nhds B τB (f z)) := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  exact (hf.tendsto z).comp hg

/-- Abstract `ContinuousAt` composition with explicit domain topology. -/
private theorem continuousAt_comp_top {A B C : Type}
    (τA : TopologicalSpace A) [TopologicalSpace B] [TopologicalSpace C]
    {f : A → B} {g : B → C} {x : A}
    (hg : ContinuousAt g (f x)) (hf : @Continuous A B τA _ f) :
    @ContinuousAt A C τA _ (g ∘ f) x := by
  let : TopologicalSpace A := τA
  exact hg.comp hf.continuousAt

/-- Abstract `IsOpen.preimage` with explicit topologies. -/
private theorem isOpen_preimage_top {A B : Type}
    (τA : TopologicalSpace A) (τB : TopologicalSpace B)
    {f : A → B} (hf : @Continuous A B τA τB f) {U : Set B} (hU : @IsOpen B τB U) :
    @IsOpen A τA (f ⁻¹' U) := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  exact hU.preimage hf

/-- Abstract `IsClopen.preimage` with explicit topologies. -/
private theorem isClopen_preimage_top {A B : Type}
    (τA : TopologicalSpace A) (τB : TopologicalSpace B)
    {f : A → B} (hf : @Continuous A B τA τB f) {U : Set B} (hU : @IsClopen B τB U) :
    @IsClopen A τA (f ⁻¹' U) := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  exact hU.preimage hf

/-- Abstract `IsOpen.sdiff` with explicit topology. -/
private theorem isOpen_sdiff_top {A : Type} (τA : TopologicalSpace A) {U V : Set A}
    (hU : @IsOpen A τA U) (hV : @IsClosed A τA V) : @IsOpen A τA (U \ V) := by
  let : TopologicalSpace A := τA
  exact hU.sdiff hV

/-- Abstract closed-embedding transfer for a binary product `B × C`. -/
private theorem closedEmbedding_prod_invariants {A B C : Type}
    (τA : TopologicalSpace A) (τB : TopologicalSpace B) (τC : TopologicalSpace C)
    (hKB : @CompactSpace B τB) (hKC : @CompactSpace C τC)
    (hT2B : @T2Space B τB) (hT2C : @T2Space C τC)
    (hFCB : @FirstCountableTopology B τB) (hFCC : @FirstCountableTopology C τC)
    {f : A → B × C}
    (hf : @IsClosedEmbedding A (B × C) τA (@instTopologicalSpaceProd B C τB τC) f) :
    @CompactSpace A τA ∧ @T2Space A τA ∧ @FirstCountableTopology A τA ∧
      @Continuous A B τA τB (Prod.fst ∘ f) := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  let : TopologicalSpace C := τC
  exact ⟨hf.compactSpace, hf.isEmbedding.t2Space, hf.isEmbedding.firstCountableTopology,
    continuous_fst.comp hf.continuous⟩

/-- Abstract `Continuous.comp` with explicit topologies. -/
private theorem continuous_comp_top {A B C : Type}
    (τA : TopologicalSpace A) (τB : TopologicalSpace B) (τC : TopologicalSpace C)
    {f : A → B} {g : B → C}
    (hg : @Continuous B C τB τC g) (hf : @Continuous A B τA τB f) :
    @Continuous A C τA τC (g ∘ f) := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  let : TopologicalSpace C := τC
  exact hg.comp hf

/-- Abstract `IsOpen.mem_nhds` with explicit topology. -/
private theorem isOpen_mem_nhds_top {A : Type} (τA : TopologicalSpace A)
    {U : Set A} {x : A} (hU : @IsOpen A τA U) (hx : x ∈ U) : U ∈ @nhds A τA x := by
  let : TopologicalSpace A := τA
  exact hU.mem_nhds hx

/-- Abstract closed-embedding transfer for a dependent product `∀ i : J, Y i`. -/
private theorem closedEmbedding_pi_compact {J A : Type} {Y : J → Type}
    (τA : TopologicalSpace A) (τY : ∀ i, TopologicalSpace (Y i))
    (hKY : ∀ i, @CompactSpace (Y i) (τY i))
    {f : A → ∀ i, Y i}
    (hf : @IsClosedEmbedding A (∀ i, Y i) τA (@Pi.topologicalSpace J Y τY) f) :
    @CompactSpace A τA := by
  let : TopologicalSpace A := τA
  let : ∀ i, TopologicalSpace (Y i) := τY
  exact hf.compactSpace

private theorem closedEmbedding_pi_t2 {J A : Type} {Y : J → Type}
    (τA : TopologicalSpace A) (τY : ∀ i, TopologicalSpace (Y i))
    (hT2Y : ∀ i, @T2Space (Y i) (τY i))
    {f : A → ∀ i, Y i}
    (hf : @IsClosedEmbedding A (∀ i, Y i) τA (@Pi.topologicalSpace J Y τY) f) :
    @T2Space A τA := by
  let : TopologicalSpace A := τA
  let : ∀ i, TopologicalSpace (Y i) := τY
  exact hf.isEmbedding.t2Space

private theorem closedEmbedding_pi_zeroDimensional {J A : Type} {Y : J → Type}
    (τA : TopologicalSpace A) (τY : ∀ i, TopologicalSpace (Y i))
    (hZDY : ∀ i, @ZeroDimensionalSpace (Y i) (τY i))
    {f : A → ∀ i, Y i}
    (hf : @IsClosedEmbedding A (∀ i, Y i) τA (@Pi.topologicalSpace J Y τY) f) :
    @ZeroDimensionalSpace A τA := by
  classical
  let : TopologicalSpace A := τA
  let : ∀ i, TopologicalSpace (Y i) := τY
  have : ZeroDimensionalSpace (∀ i, Y i) := by
    refine ZeroDimensionalSpace.of_isTopologicalBasis
      (u := {S : Set (∀ i, Y i) | ∃ (F : Finset J) (t : ∀ i, Set (Y i)),
        (∀ i ∈ F, IsClopen (t i)) ∧ S = Set.pi (F : Set J) t})
      (by
        rintro _ ⟨F, t, ht, rfl⟩
        have hEq : Set.pi (F : Set J) t = ⋂ i ∈ F, (fun g : ∀ i, Y i ↦ g i) ⁻¹' t i := by
          ext g; simp only [Set.mem_pi, SetLike.mem_coe, mem_iInter, mem_preimage]
        rw [hEq]
        exact isClopen_biInter_finset fun i hi ↦ (ht i hi).preimage (continuous_apply i)) ?_
    refine isTopologicalBasis_of_isOpen_of_nhds
      (by
        rintro _ ⟨F, t, ht, rfl⟩
        exact isOpen_set_pi F.finite_toSet fun i hi ↦ (ht i hi).isOpen) ?_
    intro g G hgG hGo
    obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 hGo g hgG
    have hcl : ∀ i : J, ∃ C : Set (Y i), (i ∈ F → IsClopen C ∧ g i ∈ C ∧ C ⊆ t i) := by
      intro i
      by_cases hi : i ∈ F
      · obtain ⟨C, hCc, hgC, hCt⟩ :=
          isTopologicalBasis_isClopen.exists_subset_of_mem_open (ht i hi).2 (ht i hi).1
        exact ⟨C, fun _ ↦ ⟨hCc, hgC, hCt⟩⟩
      · exact ⟨Set.univ, fun h ↦ False.elim (hi h)⟩
    choose C hC using hcl
    refine ⟨Set.pi (F : Set J) C, ⟨F, C, fun i hi ↦ (hC i hi).1, rfl⟩,
      fun i hi ↦ (hC i hi).2.1, fun g' hg' ↦ hFt fun i hi ↦ (hC i hi).2.2 (hg' i hi)⟩
  exact zeroDimensionalSpace_of_isInducing hf.isEmbedding.isInducing

/-- Abstract zero-dimensionality transfer along an embedding into a product `B × C`. -/
private theorem closedEmbedding_prod_zeroDimensional {A B C : Type}
    (τA : TopologicalSpace A) (τB : TopologicalSpace B) (τC : TopologicalSpace C)
    (hZDB : @ZeroDimensionalSpace B τB) (hZDC : @ZeroDimensionalSpace C τC)
    {f : A → B × C}
    (hf : @IsClosedEmbedding A (B × C) τA (@instTopologicalSpaceProd B C τB τC) f) :
    @ZeroDimensionalSpace A τA := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  let : TopologicalSpace C := τC
  have : ZeroDimensionalSpace (B × C) := by
    refine ZeroDimensionalSpace.of_isTopologicalBasis
      (u := {S : Set (B × C) | ∃ U V, IsClopen U ∧ IsClopen V ∧ S = U ×ˢ V})
      (by rintro _ ⟨U, V, hU, hV, rfl⟩; exact hU.prod hV) ?_
    refine isTopologicalBasis_of_isOpen_of_nhds
      (by rintro _ ⟨U, V, hU, hV, rfl⟩; exact hU.isOpen.prod hV.isOpen) ?_
    rintro ⟨b, c⟩ G hbc hGo
    obtain ⟨U, V, hUo, hVo, hbU, hcV, hUV⟩ := isOpen_prod_iff.1 hGo b c hbc
    obtain ⟨U', hU'c, hbU', hU's⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hbU hUo
    obtain ⟨V', hV'c, hcV', hV's⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hcV hVo
    exact ⟨U' ×ˢ V', ⟨U', V', hU'c, hV'c, rfl⟩, ⟨hbU', hcV'⟩, (prod_mono hU's hV's).trans hUV⟩
  exact zeroDimensionalSpace_of_isInducing hf.isEmbedding.isInducing

/-- Homeomorphism induced by an equivalence `e : A ≃ B` with `τA = induced e τB`. -/
private def inducedEquivHomeomorph {A B : Type} (τB : TopologicalSpace B) (e : A ≃ B) :
    @Homeomorph A B (TopologicalSpace.induced e τB) τB := by
  letI : TopologicalSpace B := τB
  letI : TopologicalSpace A := TopologicalSpace.induced e τB
  exact
    { toEquiv := e
      continuous_toFun := continuous_induced_dom
      continuous_invFun := continuous_induced_rng.2 (by
        have hEq : (e ∘ e.invFun) = id := funext e.right_inv
        rw [hEq]
        exact continuous_id) }

/-- Abstract transport along an explicit bijection `e : A ≃ B` with `τA = induced e τB`. -/
private theorem induced_equiv_compactSpace {A B : Type}
    (τB : TopologicalSpace B) (hKB : @CompactSpace B τB) (e : A ≃ B) :
    @CompactSpace A (TopologicalSpace.induced e τB) := by
  let : TopologicalSpace B := τB
  let : TopologicalSpace A := TopologicalSpace.induced e τB
  exact (inducedEquivHomeomorph τB e).symm.compactSpace

private theorem induced_equiv_t2Space {A B : Type}
    (τB : TopologicalSpace B) (hT2B : @T2Space B τB) (e : A ≃ B) :
    @T2Space A (TopologicalSpace.induced e τB) := by
  let : TopologicalSpace B := τB
  let : TopologicalSpace A := TopologicalSpace.induced e τB
  exact (inducedEquivHomeomorph τB e).isEmbedding.t2Space

private theorem induced_equiv_zeroDimensional {A B : Type}
    (τB : TopologicalSpace B) (hZDB : @ZeroDimensionalSpace B τB) (e : A ≃ B) :
    @ZeroDimensionalSpace A (TopologicalSpace.induced e τB) := by
  let : TopologicalSpace B := τB
  let : TopologicalSpace A := TopologicalSpace.induced e τB
  exact zeroDimensionalSpace_of_isInducing (f := e) ⟨rfl⟩

private theorem induced_equiv_preconnectedSpace {A B : Type}
    (τB : TopologicalSpace B) (hPB : @PreconnectedSpace B τB) (e : A ≃ B) :
    @PreconnectedSpace A (TopologicalSpace.induced e τB) := by
  let : TopologicalSpace B := τB
  let : TopologicalSpace A := TopologicalSpace.induced e τB
  exact preconnectedSpace_of_surjective
    (inducedEquivHomeomorph τB e).symm.surjective (inducedEquivHomeomorph τB e).symm.continuous

private theorem induced_equiv_not_hasNontrivialConvergentSequence {A B : Type}
    (τB : TopologicalSpace B) (hnot : ¬@HasNontrivialConvergentSequence B τB) (e : A ≃ B) :
    ¬@HasNontrivialConvergentSequence A (TopologicalSpace.induced e τB) := by
  let : TopologicalSpace B := τB
  let : TopologicalSpace A := TopologicalSpace.induced e τB
  intro h
  exact hnot ((Homeomorph.hasNontrivialConvergentSequence_iff (inducedEquivHomeomorph τB e)).1 h)

private theorem induced_equiv_not_countablyTightSpace {A B : Type}
    (τB : TopologicalSpace B) (hnot : ¬@CountablyTightSpace B τB) (e : A ≃ B) :
    ¬@CountablyTightSpace A (TopologicalSpace.induced e τB) := by
  let : TopologicalSpace B := τB
  let : TopologicalSpace A := TopologicalSpace.induced e τB
  intro h
  exact hnot ((Homeomorph.countablyTightSpace_iff (inducedEquivHomeomorph τB e)).1 h)

private theorem induced_equiv_not_ccc {A B : Type}
    (τB : TopologicalSpace B)
    (hnot : ¬ ∀ S : Set (Set B),
      (∀ s ∈ S, @IsOpen B τB s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    (e : A ≃ B) :
    ¬ ∀ S : Set (Set A),
      (∀ s ∈ S, @IsOpen A (TopologicalSpace.induced e τB) s ∧ s.Nonempty) →
        S.PairwiseDisjoint id → S.Countable := by
  let : TopologicalSpace B := τB
  let : TopologicalSpace A := TopologicalSpace.induced e τB
  intro hccc
  exact hnot (ccc_of_continuous_surjective (f := e) continuous_induced_dom e.surjective hccc)

/-- Continuous surjections from compact spaces onto Hausdorff spaces preserve countable
tightness. -/
private theorem countablyTightSpace_of_continuous_surjective_compact_t2
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space Y] [CountablyTightSpace X]
    {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    CountablyTightSpace Y := ⟨fun A y hy ↦ by
  have hclosed : IsClosedMap f := hf.isClosedMap
  have hex : ∃ x ∈ closure (f ⁻¹' A), f x = y := by
    by_contra hno
    push Not at hno
    have hsub : A ⊆ f '' closure (f ⁻¹' A) := fun a ha ↦ by
      obtain ⟨x, rfl⟩ := hsurj a
      exact ⟨x, subset_closure ha, rfl⟩
    obtain ⟨x, hxcl, hfx⟩ := closure_minimal hsub (hclosed _ isClosed_closure) hy
    exact hno x hxcl hfx
  obtain ⟨x, hxcl, rfl⟩ := hex
  obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out (f ⁻¹' A) x hxcl
  refine ⟨f '' C, ?_, hCc.image f, ?_⟩
  · rintro _ ⟨c, hc, rfl⟩
    exact hCA hc
  · exact image_closure_subset_closure_image hf ⟨x, hxC, rfl⟩⟩

/-- A closed surjection onto a preconnected space with preconnected fibers has a preconnected
domain. -/
private theorem preconnectedSpace_of_isClosedMap_surjective_preconnected_fibers
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace Y]
    {f : X → Y} (hclosed : IsClosedMap f) (hsurj : Surjective f)
    (hfib : ∀ y : Y, IsPreconnected (f ⁻¹' {y})) : PreconnectedSpace X := by
  rw [preconnectedSpace_iff_clopen]
  intro A hAcl
  let S : Set Y := {y : Y | f ⁻¹' {y} ⊆ A}
  have hpre : f ⁻¹' S = A := by
    ext x
    constructor
    · intro hx
      exact hx rfl
    · intro hxA y hy
      by_contra hyA
      have hne := hfib (f x) A Aᶜ hAcl.isOpen hAcl.isClosed.isOpen_compl
        (fun z _ ↦ em (z ∈ A)) ⟨x, rfl, hxA⟩ ⟨y, hy, hyA⟩
      rcases hne with ⟨z, -, hzA, hzAc⟩
      exact hzAc hzA
  have hScl : IsClosed S := by
    have hEq : f '' A = S := by
      rw [← hpre, image_preimage_eq _ hsurj]
    rw [← hEq]
    exact hclosed A hAcl.isClosed
  have hSccl : IsClosed Sᶜ := by
    have hEq : f '' Aᶜ = Sᶜ := by
      rw [← hpre, ← preimage_compl, image_preimage_eq _ hsurj]
    rw [← hEq]
    exact hclosed Aᶜ hAcl.isOpen.isClosed_compl
  have hSclop : IsClopen S := ⟨hScl, isClosed_compl_iff.1 hSccl⟩
  rcases isClopen_iff.1 hSclop with hS | hS
  · left; rw [← hpre, hS, preimage_empty]
  · right; rw [← hpre, hS, preimage_univ]

/-- Equivalence `OmegaOne ≃ OmegaOne × OmegaOne`. -/
private def equivOmegaOneProd : OmegaOne ≃ OmegaOne × OmegaOne := by
  have h : #OmegaOne = #(OmegaOne × OmegaOne) := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, mk_omegaOne,
      Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
  exact (Cardinal.eq.1 h).some

/-- Strictly increasing scheduling map `OmegaOne → OmegaOne` above the first coordinate of
`equivOmegaOneProd`. -/
private def schedulePos : OmegaOne → OmegaOne :=
  WellFounded.fix wellFounded_lt fun ξ rec ↦
    max (equivOmegaOneProd ξ).1
      (sSup ((fun η : Iio ξ ↦ Order.succ (rec η.val η.property)) '' Set.univ))

private theorem schedulePos_eq (ξ : OmegaOne) :
    schedulePos ξ =
      max (equivOmegaOneProd ξ).1
        (sSup ((fun η : Iio ξ ↦ Order.succ (schedulePos η.val)) '' Set.univ)) := by
  conv_lhs => unfold schedulePos
  rw [WellFounded.fix_eq]
  rfl

private theorem schedulePos_strictMono : StrictMono schedulePos := by
  intro η ξ hlt
  have hcnt : ((fun ζ : Iio ξ ↦ Order.succ (schedulePos ζ.val)) '' Set.univ).Countable := by
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    exact Set.countable_univ.image _
  have hbdd : BddAbove ((fun ζ : Iio ξ ↦ Order.succ (schedulePos ζ.val)) '' Set.univ) :=
    OmegaOne.bddAbove_of_countable hcnt
  have hmem : Order.succ (schedulePos η) ∈
      (fun ζ : Iio ξ ↦ Order.succ (schedulePos ζ.val)) '' Set.univ :=
    ⟨⟨η, hlt⟩, mem_univ _, rfl⟩
  have hle : Order.succ (schedulePos η) ≤ schedulePos ξ := by
    rw [schedulePos_eq ξ]
    exact (le_csSup hbdd hmem).trans (le_max_right _ _)
  exact lt_of_lt_of_le (Order.lt_succ (schedulePos η)) hle

private theorem fst_le_schedulePos (ξ : OmegaOne) :
    (equivOmegaOneProd ξ).1 ≤ schedulePos ξ := by
  rw [schedulePos_eq ξ]
  exact le_max_left _ _

/-- Injective pairing `OmegaOne × OmegaOne → OmegaOne` satisfying `α ≤ pair (α, γ)`. -/
private def pair (p : OmegaOne × OmegaOne) : OmegaOne :=
  schedulePos (equivOmegaOneProd.symm p)

private theorem pair_injective : Injective pair :=
  schedulePos_strictMono.injective.comp equivOmegaOneProd.symm.injective

private theorem fst_le_pair (p : OmegaOne × OmegaOne) : p.1 ≤ pair p := by
  have h := fst_le_schedulePos (equivOmegaOneProd.symm p)
  simpa only [pair, Equiv.apply_symm_apply] using h

/-- Decoding map `unpair : OmegaOne → OmegaOne × OmegaOne` with `(unpair β).1 ≤ β` and
`unpair (pair p) = p`. -/
private def unpair (β : OmegaOne) : OmegaOne × OmegaOne := by
  classical
  exact if h : ∃ p : OmegaOne × OmegaOne, pair p = β then Classical.choose h else (⊥, ⊥)

private theorem unpair_fst_le (β : OmegaOne) : (unpair β).1 ≤ β := by
  classical
  unfold unpair
  split_ifs with h
  · exact (fst_le_pair (Classical.choose h)).trans_eq (Classical.choose_spec h)
  · exact bot_le

private theorem unpair_pair (p : OmegaOne × OmegaOne) : unpair (pair p) = p := by
  classical
  have hex : ∃ q : OmegaOne × OmegaOne, pair q = pair p := ⟨p, rfl⟩
  unfold unpair
  rw [dite_eq_left hex]
  exact pair_injective (Classical.choose_spec hex)

/-- Witness splitting family of size `splittingNumber`. -/
private def chosenSplittingSet : Set (Set ℕ) :=
  Classical.choose exists_splitting_cardinal_eq

private theorem chosenSplittingSet_spec :
    IsSplitting chosenSplittingSet ∧ #chosenSplittingSet = splittingNumber :=
  Classical.choose_spec exists_splitting_cardinal_eq

/-- Bijection between `OmegaOne` and `chosenSplittingSet` under `splittingNumber = ℵ₁`. -/
private def splittingEquiv (hs : splittingNumber = Cardinal.aleph 1) :
    OmegaOne ≃ chosenSplittingSet :=
  (Cardinal.eq.1 (by rw [mk_omegaOne, chosenSplittingSet_spec.2, hs])).some

/-- A splitting family indexed by `OmegaOne`, extracted from `splittingNumber = ℵ₁`. -/
private def splittingFamily
    (hs : splittingNumber = Cardinal.aleph 1) (ξ : OmegaOne) : Set ℕ :=
  (splittingEquiv hs ξ).val

private theorem splittingFamily_splits (hs : splittingNumber = Cardinal.aleph 1)
    {A : Set ℕ} (hA : A.Infinite) : ∃ ξ : OmegaOne, Splits (splittingFamily hs ξ) A := by
  obtain ⟨S, hSmem, hSsplit⟩ := chosenSplittingSet_spec.1 A hA
  refine ⟨(splittingEquiv hs).symm ⟨S, hSmem⟩, ?_⟩
  simpa only [splittingFamily, Equiv.apply_symm_apply] using hSsplit

/-- A fixed dense sequence `ℕ → (OmegaOne → Bool)` from `CantorCubeOmegaOne.separableSpace`. -/
private def denseCantorSeq : ℕ → (OmegaOne → Bool) :=
  (@TopologicalSpace.exists_dense_seq (OmegaOne → Bool) _
    CantorCubeOmegaOne.separableSpace ⟨fun _ ↦ false⟩).choose

private theorem denseRange_denseCantorSeq : DenseRange denseCantorSeq :=
  (@TopologicalSpace.exists_dense_seq (OmegaOne → Bool) _
    CantorCubeOmegaOne.separableSpace ⟨fun _ ↦ false⟩).choose_spec

/-- The independent family of subsets of `ℕ` determined by `denseCantorSeq`. -/
private def indepFamily (ξ : OmegaOne) : Set ℕ :=
  {n : ℕ | denseCantorSeq n ξ = true}

/-! ### Part 2: Generic Watson resolution `resTop` on `Z × F` -/

/-- Basic open neighborhood `W(p, U, V)` in the Watson resolution on `Z × F`. -/
private def resNbhd {Z F : Type} (h : Z → Z → F) (p : Z) (U : Set Z) (V : Set F) :
    Set (Z × F) :=
  {x | (x.1 = p ∧ x.2 ∈ V) ∨ (x.1 ∈ U ∧ x.1 ≠ p ∧ h p x.1 ∈ V)}

/-- The Watson resolution topology on `Z × F` induced by `h : Z → Z → F`. -/
@[instance_reducible]
private def resTop {Z F : Type} [TopologicalSpace Z] [TopologicalSpace F]
    (h : Z → Z → F) : TopologicalSpace (Z × F) :=
  TopologicalSpace.generateFrom
    {S : Set (Z × F) | ∃ (p : Z) (U : Set Z) (V : Set F),
      IsOpen U ∧ p ∈ U ∧ IsOpen V ∧ S = resNbhd h p U V}

private theorem resNbhd_mono {Z F : Type} {h : Z → Z → F} {p : Z}
    {U₁ U₂ : Set Z} {V₁ V₂ : Set F}
    (hU : U₁ ⊆ U₂) (hV : V₁ ⊆ V₂) :
    resNbhd h p U₁ V₁ ⊆ resNbhd h p U₂ V₂ := by
  rintro ⟨q, s⟩ (⟨rfl, hs⟩ | ⟨hqU, hqp, hhq⟩)
  · exact Or.inl ⟨rfl, hV hs⟩
  · exact Or.inr ⟨hU hqU, hqp, hV hhq⟩

private theorem resNbhd_inter_same {Z F : Type} {h : Z → Z → F} {p : Z}
    {U₁ U₂ : Set Z} {V₁ V₂ : Set F} :
    resNbhd h p U₁ V₁ ∩ resNbhd h p U₂ V₂ = resNbhd h p (U₁ ∩ U₂) (V₁ ∩ V₂) := by
  ext ⟨q, s⟩
  simp only [mem_inter_iff, resNbhd, mem_ofPred_eq]
  by_cases hqp : q = p
  · subst hqp; simp only [true_and, ne_eq, not_true_eq_false, false_and, and_false, or_false]
  · simp only [hqp, false_and, ne_eq, not_false_eq_true, true_and, false_or, and_left_comm,
      and_assoc]

private theorem resNbhd_univ_eq {Z F : Type} {h : Z → Z → F} {p : Z} {U : Set Z} (hp : p ∈ U) :
    resNbhd h p U Set.univ = Prod.fst ⁻¹' U := by
  ext ⟨q, s⟩
  simp only [resNbhd, mem_ofPred_eq, mem_univ, and_true, mem_preimage]
  by_cases hqp : q = p
  · subst hqp; simp only [hp, ne_eq, not_true_eq_false, and_false, or_false]
  · simp only [hqp, ne_eq, not_false_eq_true, and_true, false_or]

section WatsonResolution

variable {Z F : Type} [TopologicalSpace Z] [TopologicalSpace F]

private theorem resNbhd_open_refinement [T1Space Z] {h : Z → Z → F}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q)
    {p : Z} {U : Set Z} {V : Set F} (hUo : IsOpen U) (hpU : p ∈ U) (hVo : IsOpen V)
    {x : Z × F} (hx : x ∈ resNbhd h p U V) :
    ∃ (U' : Set Z) (V' : Set F),
      IsOpen U' ∧ x.1 ∈ U' ∧ IsOpen V' ∧ x.2 ∈ V' ∧ resNbhd h x.1 U' V' ⊆ resNbhd h p U V := by
  rcases hx with ⟨hxp, hxV⟩ | ⟨hxU, hxp, hhx⟩
  · refine ⟨U, V, hUo, hxp.symm ▸ hpU, hVo, hxV, ?_⟩
    rw [hxp]
  · have hopen1 : IsOpen (U \ {p}) := hUo.sdiff isClosed_singleton
    have hx1 : x.1 ∈ U \ {p} := ⟨hxU, hxp⟩
    have hnhd : (h p) ⁻¹' V ∈ 𝓝 x.1 := (hh p x.1 hxp).preimage_mem_nhds (hVo.mem_nhds hhx)
    obtain ⟨W, hWsub, hWo, hxW⟩ := mem_nhds_iff.1 hnhd
    let U' : Set Z := (U \ {p}) ∩ W
    have hU'o : IsOpen U' := hopen1.inter hWo
    have hxU' : x.1 ∈ U' := ⟨hx1, hxW⟩
    refine ⟨U', Set.univ, hU'o, hxU', isOpen_univ, mem_univ _, ?_⟩
    rw [resNbhd_univ_eq hxU']
    rintro ⟨q, s⟩ hqU'
    have hq1 : q ∈ U \ {p} := hqU'.1
    have hqW : q ∈ W := hqU'.2
    exact Or.inr ⟨hq1.1, hq1.2, hWsub hqW⟩

private theorem isTopologicalBasis_resTop [T1Space Z] {h : Z → Z → F}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) :
    @IsTopologicalBasis (Z × F) (resTop h)
      {S : Set (Z × F) | ∃ (p : Z) (U : Set Z) (V : Set F),
        IsOpen U ∧ p ∈ U ∧ IsOpen V ∧ S = resNbhd h p U V} := by
  let : TopologicalSpace (Z × F) := resTop h
  refine ⟨?_, ?_, rfl⟩
  · rintro S₁ ⟨p₁, U₁, V₁, hU₁, hp₁, hV₁, rfl⟩ S₂ ⟨p₂, U₂, V₂, hU₂, hp₂, hV₂, rfl⟩ x ⟨hx₁, hx₂⟩
    obtain ⟨U₁', V₁', hU₁'o, hxU₁', hV₁'o, hxV₁', hsub₁⟩ :=
      resNbhd_open_refinement hh hU₁ hp₁ hV₁ hx₁
    obtain ⟨U₂', V₂', hU₂'o, hxU₂', hV₂'o, hxV₂', hsub₂⟩ :=
      resNbhd_open_refinement hh hU₂ hp₂ hV₂ hx₂
    refine ⟨resNbhd h x.1 (U₁' ∩ U₂') (V₁' ∩ V₂'),
      ⟨x.1, U₁' ∩ U₂', V₁' ∩ V₂', hU₁'o.inter hU₂'o, ⟨hxU₁', hxU₂'⟩, hV₁'o.inter hV₂'o, rfl⟩,
      Or.inl ⟨rfl, hxV₁', hxV₂'⟩, ?_⟩
    rw [← resNbhd_inter_same]
    exact inter_subset_inter hsub₁ hsub₂
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    exact ⟨resNbhd h x.1 Set.univ Set.univ,
      ⟨x.1, Set.univ, Set.univ, isOpen_univ, mem_univ _, isOpen_univ, rfl⟩,
      Or.inl ⟨rfl, mem_univ _⟩⟩

private theorem isOpen_resNbhd {h : Z → Z → F} {p : Z} {U : Set Z} {V : Set F}
    (hUo : IsOpen U) (hpU : p ∈ U) (hVo : IsOpen V) :
    @IsOpen (Z × F) (resTop h) (resNbhd h p U V) :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨p, U, V, hUo, hpU, hVo, rfl⟩

private theorem resNbhd_mem_nhds {h : Z → Z → F} {p : Z} {t : F} {U : Set Z} {V : Set F}
    (hUo : IsOpen U) (hpU : p ∈ U) (hVo : IsOpen V) (htV : t ∈ V) :
    resNbhd h p U V ∈ @nhds (Z × F) (resTop h) (p, t) :=
  @IsOpen.mem_nhds (Z × F) (resTop h) (p, t) (resNbhd h p U V)
    (isOpen_resNbhd hUo hpU hVo) (Or.inl ⟨rfl, htV⟩)

private theorem continuous_fst_resTop {h : Z → Z → F} :
    @Continuous (Z × F) Z (resTop h) _ Prod.fst := by
  let : TopologicalSpace (Z × F) := resTop h
  refine continuous_def.2 fun U hUo ↦ ?_
  by_cases hne : U.Nonempty
  · obtain ⟨p, hpU⟩ := hne
    rw [← resNbhd_univ_eq (h := h) hpU]
    exact isOpen_resNbhd hUo hpU isOpen_univ
  · rw [not_nonempty_iff_eq_empty.1 hne, preimage_empty]
    exact @isOpen_empty _ (resTop h)

private theorem isEmbedding_fiber_resTop [T1Space Z] {h : Z → Z → F}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) (p : Z) :
    @IsEmbedding F (Z × F) _ (resTop h) (fun t ↦ (p, t)) := by
  let : TopologicalSpace (Z × F) := resTop h
  have hB := isTopologicalBasis_resTop hh
  refine ⟨⟨?_⟩, fun t₁ t₂ ht ↦ congrArg Prod.snd ht⟩
  ext S
  rw [isOpen_induced_iff]
  constructor
  · intro hSo
    refine ⟨resNbhd h p Set.univ S, isOpen_resNbhd isOpen_univ (mem_univ p) hSo, ?_⟩
    ext t
    simp only [resNbhd, mem_univ, ne_eq, true_and, preimage_ofPred_eq, not_true_eq_false,
        false_and, or_false, ofPred_mem_eq]
  · rintro ⟨G, hGo, rfl⟩
    refine isOpen_iff_forall_mem_open.2 fun t ht ↦ ?_
    obtain ⟨B, ⟨q, U, V, hUo, hqU, hVo, rfl⟩, hptB, hBG⟩ := hB.isOpen_iff.1 hGo (p, t) ht
    obtain ⟨U', V', -, -, hV'o, htV', hsub⟩ :=
      resNbhd_open_refinement hh hUo hqU hVo hptB
    refine ⟨V', fun s hs ↦ hBG (hsub (Or.inl ⟨rfl, hs⟩)), hV'o, htV'⟩

private theorem t2Space_resTop [T2Space Z] [T2Space F] {h : Z → Z → F} :
    @T2Space (Z × F) (resTop h) := by
  let : TopologicalSpace (Z × F) := resTop h
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases h1 : x.1 = y.1
  · have h2 : x.2 ≠ y.2 := fun h2 ↦ hxy (Prod.ext h1 h2)
    obtain ⟨V₁, V₂, hV₁o, hV₂o, hxV₁, hyV₂, hdisj⟩ := t2_separation h2
    refine ⟨resNbhd h x.1 Set.univ V₁, resNbhd h x.1 Set.univ V₂,
      isOpen_resNbhd isOpen_univ (mem_univ _) hV₁o,
      isOpen_resNbhd isOpen_univ (mem_univ _) hV₂o,
      Or.inl ⟨rfl, hxV₁⟩, Or.inl ⟨h1.symm, hyV₂⟩, ?_⟩
    rw [disjoint_left]
    rintro ⟨q, s⟩ (⟨rfl, hs₁⟩ | ⟨-, hqp, hhq₁⟩) (⟨hqp', hs₂⟩ | ⟨-, hqp', hhq₂⟩)
    · exact disjoint_left.1 hdisj hs₁ hs₂
    · exact hqp' rfl
    · exact hqp hqp'
    · exact disjoint_left.1 hdisj hhq₁ hhq₂
  · obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hyU₂, hdisj⟩ := t2_separation h1
    refine ⟨Prod.fst ⁻¹' U₁, Prod.fst ⁻¹' U₂,
      hU₁o.preimage continuous_fst_resTop, hU₂o.preimage continuous_fst_resTop,
      hxU₁, hyU₂, hdisj.preimage Prod.fst⟩

private theorem compactSpace_resTop [CompactSpace Z] [T2Space Z] [CompactSpace F] {h : Z → Z → F}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) :
    @CompactSpace (Z × F) (resTop h) := by
  classical
  let : TopologicalSpace (Z × F) := resTop h
  have hB := isTopologicalBasis_resTop hh
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι G hGo hcov
  have hpt : ∀ (p : Z) (t : F),
      ∃ (i : ι) (U : Set Z) (V : Set F),
        IsOpen U ∧ p ∈ U ∧ IsOpen V ∧ t ∈ V ∧ resNbhd h p U V ⊆ G i := by
    intro p t
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (p, t)))
    obtain ⟨S, ⟨q, U, V, hUo, hqU, hVo, rfl⟩, hptS, hSG⟩ := hB.isOpen_iff.1 (hGo i) (p, t) hi
    obtain ⟨U', V', hU'o, hpU', hV'o, htV', hsub⟩ :=
      resNbhd_open_refinement hh hUo hqU hVo hptS
    exact ⟨i, U', V', hU'o, hpU', hV'o, htV', hsub.trans hSG⟩
  choose idx Uf Vf hUfo hpUf hVfo htVf hsubf using hpt
  have hfiber : ∀ p : Z,
      ∃ (U : Set Z) (s : Finset ι),
        IsOpen U ∧ p ∈ U ∧ Prod.fst ⁻¹' U ⊆ ⋃ i ∈ s, G i := by
    intro p
    obtain ⟨tF, htF⟩ := isCompact_univ.elim_finite_subcover (fun t : F ↦ Vf p t)
      (fun t ↦ hVfo p t) (fun t _ ↦ mem_iUnion.2 ⟨t, htVf p t⟩)
    refine ⟨⋂ t ∈ tF, Uf p t, tF.image (idx p),
      isOpen_biInter_finset fun t _ ↦ hUfo p t,
      mem_iInter₂.2 fun t _ ↦ hpUf p t, ?_⟩
    rintro ⟨q, s⟩ hqU
    have hq_all : ∀ t ∈ tF, q ∈ Uf p t := fun t ht ↦ mem_iInter₂.1 hqU t ht
    by_cases hqp : q = p
    · subst hqp
      obtain ⟨t, ht, hst⟩ := mem_iUnion₂.1 (htF (mem_univ s))
      exact mem_iUnion₂.2 ⟨idx q t, Finset.mem_image_of_mem _ ht, hsubf q t (Or.inl ⟨rfl, hst⟩)⟩
    · obtain ⟨t, ht, hht⟩ := mem_iUnion₂.1 (htF (mem_univ (h p q)))
      exact mem_iUnion₂.2 ⟨idx p t, Finset.mem_image_of_mem _ ht,
        hsubf p t (Or.inr ⟨hq_all t ht, hqp, hht⟩)⟩
  choose Up sp hUpo hpUp hsubp using hfiber
  obtain ⟨tZ, htZ⟩ := isCompact_univ.elim_finite_subcover Up hUpo
    (fun p _ ↦ mem_iUnion.2 ⟨p, hpUp p⟩)
  refine ⟨tZ.biUnion sp, fun x _ ↦ ?_⟩
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.1 (htZ (mem_univ x.1))
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hsubp p hxp)
  exact mem_iUnion₂.2 ⟨i, Finset.mem_biUnion.2 ⟨p, hp, hi⟩, hxi⟩

private theorem firstCountable_resTop [T2Space Z] [FirstCountableTopology Z]
    [FirstCountableTopology F] {h : Z → Z → F}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) :
    @FirstCountableTopology (Z × F) (resTop h) := by
  let : TopologicalSpace (Z × F) := resTop h
  have hB := isTopologicalBasis_resTop hh
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝 x.1)
  obtain ⟨V, hV⟩ := exists_antitone_basis (𝓝 x.2)
  have hhas : HasAntitoneBasis (@nhds (Z × F) (resTop h) x)
      (fun n ↦ resNbhd h x.1 (interior (U n)) (interior (V n))) := by
    refine ⟨⟨fun s ↦ ?_⟩, fun m n hmn ↦
      resNbhd_mono (interior_mono (hU.antitone hmn)) (interior_mono (hV.antitone hmn))⟩
    constructor
    · intro hs
      obtain ⟨G, hGs, hGo, hxG⟩ := mem_nhds_iff.1 hs
      obtain ⟨S, ⟨q, U₀, V₀, hU₀o, hqU₀, hV₀o, rfl⟩, hxS, hSG⟩ := hB.isOpen_iff.1 hGo x hxG
      obtain ⟨U₁, V₁, hU₁o, hxU₁, hV₁o, hxV₁, hsub⟩ :=
        resNbhd_open_refinement hh hU₀o hqU₀ hV₀o hxS
      obtain ⟨n₁, hn₁⟩ := hU.mem_iff.1 (hU₁o.mem_nhds hxU₁)
      obtain ⟨n₂, hn₂⟩ := hV.mem_iff.1 (hV₁o.mem_nhds hxV₁)
      refine ⟨max n₁ n₂, trivial, ?_⟩
      refine (resNbhd_mono ?_ ?_).trans (hsub.trans (hSG.trans hGs))
      · exact interior_subset.trans ((hU.antitone (le_max_left n₁ n₂)).trans hn₁)
      · exact interior_subset.trans ((hV.antitone (le_max_right n₁ n₂)).trans hn₂)
    · rintro ⟨n, -, hn⟩
      have hxU : x.1 ∈ interior (U n) := mem_interior_iff_mem_nhds.2 (hU.mem n)
      have hxV : x.2 ∈ interior (V n) := mem_interior_iff_mem_nhds.2 (hV.mem n)
      exact Filter.mem_of_superset
        (resNbhd_mem_nhds isOpen_interior hxU isOpen_interior hxV) hn
  exact hhas.isCountablyGenerated

private theorem isClopen_resNbhd {h : Z → Z → F} {p : Z} {U : Set Z} {V : Set F}
    (hUcl : IsClopen U) (hpU : p ∈ U) (hVcl : IsClopen V) :
    @IsClopen (Z × F) (resTop h) (resNbhd h p U V) := by
  let : TopologicalSpace (Z × F) := resTop h
  refine ⟨?_, isOpen_resNbhd hUcl.isOpen hpU hVcl.isOpen⟩
  rw [← isOpen_compl_iff]
  have hEq : (resNbhd h p U V)ᶜ = Prod.fst ⁻¹' Uᶜ ∪ resNbhd h p U Vᶜ := by
    ext ⟨q, s⟩
    simp only [mem_compl_iff, mem_union, mem_preimage, resNbhd, mem_ofPred_eq]
    by_cases hqp : q = p
    · subst hqp
      simp only [true_and, hpU, ne_eq, not_true_eq_false, false_and, and_false, or_false, false_or]
    · by_cases hqU : q ∈ U
      · simp only [hqp, false_and, hqU, ne_eq, not_false_eq_true, true_and, false_or,
          not_true_eq_false]
      · simp only [hqp, false_and, hqU, ne_eq, not_false_eq_true, true_and, or_self, or_false]
  rw [hEq]
  have h1 : @IsOpen (Z × F) (resTop h) (Prod.fst ⁻¹' Uᶜ) :=
    continuous_fst_resTop.isOpen_preimage Uᶜ hUcl.isClosed.isOpen_compl
  have h2 : @IsOpen (Z × F) (resTop h) (resNbhd h p U Vᶜ) :=
    isOpen_resNbhd hUcl.isOpen hpU hVcl.isClosed.isOpen_compl
  exact h1.union h2

private theorem zeroDimensional_resTop [T2Space Z] [ZeroDimensionalSpace Z]
    [ZeroDimensionalSpace F] {h : Z → Z → F}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) :
    @ZeroDimensionalSpace (Z × F) (resTop h) := by
  let : TopologicalSpace (Z × F) := resTop h
  have hB := isTopologicalBasis_resTop hh
  let Bcl : Set (Set (Z × F)) :=
    {S | ∃ (p : Z) (U : Set Z) (V : Set F),
      IsClopen U ∧ p ∈ U ∧ IsClopen V ∧ S = resNbhd h p U V}
  have hBcl_clop : ∀ S ∈ Bcl, IsClopen S := by
    rintro _ ⟨p, U, V, hUcl, hpU, hVcl, rfl⟩
    exact isClopen_resNbhd hUcl hpU hVcl
  have hBcl_basis : IsTopologicalBasis Bcl := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun S hS ↦ (hBcl_clop S hS).isOpen) ?_
    intro x G hxG hGo
    obtain ⟨S, ⟨q, U, V, hUo, hqU, hVo, rfl⟩, hxS, hSG⟩ := hB.isOpen_iff.1 hGo x hxG
    obtain ⟨U₁, V₁, hU₁o, hxU₁, hV₁o, hxV₁, hsub⟩ :=
      resNbhd_open_refinement hh hUo hqU hVo hxS
    obtain ⟨U', hU'cl, hxU', hU'sub⟩ :=
      (isTopologicalBasis_isClopen (X := Z)).exists_subset_of_mem_open hxU₁ hU₁o
    obtain ⟨V', hV'cl, hxV', hV'sub⟩ :=
      (isTopologicalBasis_isClopen (X := F)).exists_subset_of_mem_open hxV₁ hV₁o
    refine ⟨resNbhd h x.1 U' V', ⟨x.1, U', V', hU'cl, hxU', hV'cl, rfl⟩,
      Or.inl ⟨rfl, hxV'⟩, (resNbhd_mono hU'sub hV'sub).trans (hsub.trans hSG)⟩
  exact ZeroDimensionalSpace.of_isTopologicalBasis hBcl_clop hBcl_basis

end WatsonResolution

/-! ### Part 3: Generic transfinite pullback-resolution inverse system -/

/-- Stage-`β` carrier `X₀ × (Iio β → F)` in `Type`. -/
abbrev Carrier (X₀ F : Type) (β : OmegaOne) : Type :=
  X₀ × (Iio β → F)

/-- Projection from stage `β` to stage `α ≤ β`. -/
private def restrict {X₀ F : Type} {α β : OmegaOne} (h : α ≤ β)
    (x : Carrier X₀ F β) : Carrier X₀ F α :=
  (x.1, fun ξ ↦ x.2 ⟨ξ.val, lt_of_lt_of_le ξ.property h⟩)

/-- Projection from the full `ω₁`-carrier `X₀ × (OmegaOne → F)` to stage `α`. -/
private def restrictTop {X₀ F : Type} (α : OmegaOne)
    (x : X₀ × (OmegaOne → F)) : Carrier X₀ F α :=
  (x.1, fun ξ ↦ x.2 ξ.val)

/-- Map from stage `succ δ` to the resolution `Carrier (unpair δ).1 × F`. -/
private def toRes {X₀ F : Type} (δ : OmegaOne)
    (x : Carrier X₀ F (Order.succ δ)) : Carrier X₀ F (unpair δ).1 × F :=
  (restrict (unpair_fst_le δ) (restrict (Order.le_succ δ) x), x.2 ⟨δ, Order.lt_succ δ⟩)

/-- Map from the full `ω₁`-carrier to the resolution at stage `δ`. -/
private def toResTop {X₀ F : Type} (δ : OmegaOne)
    (x : X₀ × (OmegaOne → F)) : Carrier X₀ F (unpair δ).1 × F :=
  (restrictTop (unpair δ).1 x, x.2 δ)

private theorem restrict_restrictTop {X₀ F : Type} {α β : OmegaOne}
    (h : α ≤ β) (x : X₀ × (OmegaOne → F)) :
    restrict h (restrictTop β x) = restrictTop α x := rfl

private theorem restrict_surjective {X₀ F : Type} [Nonempty F] {α β : OmegaOne} (h : α ≤ β) :
    Surjective (restrict (X₀ := X₀) (F := F) h) := by
  classical
  intro y
  obtain ⟨f₀⟩ := ‹Nonempty F›
  refine ⟨(y.1, fun ξ ↦ if hξ : ξ.val < α then y.2 ⟨ξ.val, hξ⟩ else f₀), ?_⟩
  refine Prod.ext rfl (funext fun ξ ↦ ?_)
  exact dite_eq_left ξ.property

private theorem restrictTop_surjective {X₀ F : Type} [Nonempty F] (α : OmegaOne) :
    Surjective (restrictTop (X₀ := X₀) (F := F) α) := by
  classical
  intro y
  obtain ⟨f₀⟩ := ‹Nonempty F›
  refine ⟨(y.1, fun ξ ↦ if hξ : ξ < α then y.2 ⟨ξ, hξ⟩ else f₀), ?_⟩
  refine Prod.ext rfl (funext fun ξ ↦ ?_)
  exact dite_eq_left ξ.property

/-- Type of a resolution step rule defining `h_β` on `Carrier X₀ F α` from `(α, γ, τ_α)`. -/
abbrev StepRule (X₀ F : Type) : Type :=
  ∀ (α _γ : OmegaOne), TopologicalSpace (Carrier X₀ F α) →
    Carrier X₀ F α → Carrier X₀ F α → F

/-- Transfinite stage topologies `stageTop stepH β` on `Carrier X₀ F β`. -/
@[instance_reducible]
private def stageTop {X₀ F : Type} [TopologicalSpace X₀] [TopologicalSpace F]
    (stepH : StepRule X₀ F) : ∀ β : OmegaOne, TopologicalSpace (Carrier X₀ F β) := by
  classical
  exact WellFounded.fix wellFounded_lt fun β rec ↦
    if hbot : β = ⊥ then
      @instTopologicalSpaceProd X₀ (Iio β → F) _ Pi.topologicalSpace
    else if hsucc : ∃ δ : OmegaOne, β = Order.succ δ then
      let δ := Classical.choose hsucc
      have hβ : β = Order.succ δ := Classical.choose_spec hsucc
      have hδβ : δ < β := hβ ▸ Order.lt_succ δ
      have hαβ : (unpair δ).1 < β := lt_of_le_of_lt (unpair_fst_le δ) hδβ
      let τδ := rec δ hδβ
      let τα := rec (unpair δ).1 hαβ
      let τres := @resTop (Carrier X₀ F (unpair δ).1) F τα _ (stepH (unpair δ).1 (unpair δ).2 τα)
      TopologicalSpace.induced (restrict (hβ ▸ Order.le_succ δ)) τδ ⊓
        TopologicalSpace.induced (fun x : Carrier X₀ F β ↦ toRes δ (hβ ▸ x)) τres
    else
      ⨅ α : Iio β, TopologicalSpace.induced (restrict α.property.le) (rec α.val α.property)

private theorem stageTop_bot {X₀ F : Type} [TopologicalSpace X₀] [TopologicalSpace F]
    (stepH : StepRule X₀ F) :
    stageTop stepH ⊥ =
      @instTopologicalSpaceProd X₀ (Iio (⊥ : OmegaOne) → F) _ Pi.topologicalSpace := by
  classical
  conv_lhs => unfold stageTop
  rw [WellFounded.fix_eq]
  exact dite_eq_left rfl

private theorem stageTop_succ_cast {X₀ F : Type} [TopologicalSpace X₀] [TopologicalSpace F]
    (stepH : StepRule X₀ F) (δ : OmegaOne)
    (rec : ∀ y, y < Order.succ δ → TopologicalSpace (Carrier X₀ F y))
    (hrec : ∀ y (hy : y < Order.succ δ), rec y hy = stageTop stepH y)
    {δ' : OmegaOne} (hδ' : δ' = δ) (hβ : Order.succ δ = Order.succ δ') :
    let hδβ : δ' < Order.succ δ := hβ ▸ Order.lt_succ δ'
    let hαβ : (unpair δ').1 < Order.succ δ := lt_of_le_of_lt (unpair_fst_le δ') hδβ
    let τδ := rec δ' hδβ
    let τα := rec (unpair δ').1 hαβ
    let τres := @resTop (Carrier X₀ F (unpair δ').1) F τα _ (stepH (unpair δ').1 (unpair δ').2 τα)
    TopologicalSpace.induced (restrict (hβ ▸ Order.le_succ δ')) τδ ⊓
      TopologicalSpace.induced (fun x : Carrier X₀ F (Order.succ δ) ↦ toRes δ' (hβ ▸ x)) τres =
    TopologicalSpace.induced (restrict (Order.le_succ δ)) (stageTop stepH δ) ⊓
      TopologicalSpace.induced (toRes δ)
        (@resTop (Carrier X₀ F (unpair δ).1) F (stageTop stepH (unpair δ).1) _
          (stepH (unpair δ).1 (unpair δ).2 (stageTop stepH (unpair δ).1))) := by
  subst hδ'
  dsimp only
  rw [hrec δ' (Order.lt_succ δ'),
    hrec (unpair δ').1 (lt_of_le_of_lt (unpair_fst_le δ') (Order.lt_succ δ'))]

private theorem stageTop_succ {X₀ F : Type} [TopologicalSpace X₀] [TopologicalSpace F]
    (stepH : StepRule X₀ F) (δ : OmegaOne) :
    stageTop stepH (Order.succ δ) =
      TopologicalSpace.induced (restrict (Order.le_succ δ)) (stageTop stepH δ) ⊓
        TopologicalSpace.induced (toRes δ)
          (@resTop (Carrier X₀ F (unpair δ).1) F (stageTop stepH (unpair δ).1) _
            (stepH (unpair δ).1 (unpair δ).2 (stageTop stepH (unpair δ).1))) := by
  classical
  conv_lhs => unfold stageTop
  rw [WellFounded.fix_eq]
  have hbot : Order.succ δ ≠ ⊥ := (Order.lt_succ δ).ne_bot
  have hsucc : ∃ δ' : OmegaOne, Order.succ δ = Order.succ δ' := ⟨δ, rfl⟩
  rw [dite_eq_right hbot, dite_eq_left hsucc]
  exact stageTop_succ_cast stepH δ _ (fun _ _ ↦ rfl)
    (Order.succ_injective (Classical.choose_spec hsucc).symm) (Classical.choose_spec hsucc)

private theorem stageTop_limit {X₀ F : Type} [TopologicalSpace X₀] [TopologicalSpace F]
    (stepH : StepRule X₀ F) {β : OmegaOne} (hbot : β ≠ ⊥)
    (hlim : ∀ α < β, Order.succ α < β) :
    stageTop stepH β =
      ⨅ α : Iio β, TopologicalSpace.induced (restrict α.property.le) (stageTop stepH α.val) := by
  classical
  conv_lhs => unfold stageTop
  rw [WellFounded.fix_eq]
  have hnsucc : ¬ ∃ δ : OmegaOne, β = Order.succ δ := by
    rintro ⟨δ, rfl⟩
    exact lt_irrefl (Order.succ δ) (hlim δ (Order.lt_succ δ))
  rw [dite_eq_right hbot, dite_eq_right hnsucc]
  rfl

/-- The `ω₁`-inverse-limit topology on `X₀ × (OmegaOne → F)`. -/
@[instance_reducible]
def topTop {X₀ F : Type} [TopologicalSpace X₀] [TopologicalSpace F]
    (stepH : StepRule X₀ F) : TopologicalSpace (X₀ × (OmegaOne → F)) :=
  ⨅ α : OmegaOne, TopologicalSpace.induced (restrictTop α) (stageTop stepH α)

/-! #### Generic closed-embedding, directed-basis, connectedness, tightness, and non-ccc lemmas -/

section GenericInverseSystem

variable {X₀ F : Type} [TopologicalSpace X₀] [TopologicalSpace F]

omit [TopologicalSpace X₀] in
/-- Successor stage embeds as a closed subspace of `Carrier δ × Res (Carrier α) F`. -/
private theorem stage_succ_isClosedEmbedding
    {δ : OmegaOne}
    {τδ : TopologicalSpace (Carrier X₀ F δ)}
    {τα : TopologicalSpace (Carrier X₀ F (unpair δ).1)}
    (hT2α : @T2Space (Carrier X₀ F (unpair δ).1) τα)
    (hcont : @Continuous _ _ τδ τα (restrict (unpair_fst_le δ)))
    (h : Carrier X₀ F (unpair δ).1 → Carrier X₀ F (unpair δ).1 → F) :
    @IsClosedEmbedding (Carrier X₀ F (Order.succ δ))
      (Carrier X₀ F δ × (Carrier X₀ F (unpair δ).1 × F))
      (TopologicalSpace.induced (restrict (Order.le_succ δ)) τδ ⊓
        TopologicalSpace.induced (toRes δ) (@resTop (Carrier X₀ F (unpair δ).1) F τα _ h))
      (@instTopologicalSpaceProd _ _ τδ (@resTop (Carrier X₀ F (unpair δ).1) F τα _ h))
      (fun x ↦ (restrict (Order.le_succ δ) x, toRes δ x)) := by
  let τres := @resTop (Carrier X₀ F (unpair δ).1) F τα _ h
  let τsucc := TopologicalSpace.induced (restrict (Order.le_succ δ)) τδ ⊓
    TopologicalSpace.induced (toRes δ) τres
  let Φ : Carrier X₀ F (Order.succ δ) →
      Carrier X₀ F δ × (Carrier X₀ F (unpair δ).1 × F) :=
    fun x ↦ (restrict (Order.le_succ δ) x, toRes δ x)
  have hind : @IsInducing _ _ τsucc (@instTopologicalSpaceProd _ _ τδ τres) Φ := by
    refine ⟨?_⟩
    change τsucc = TopologicalSpace.induced Φ
      (TopologicalSpace.induced Prod.fst τδ ⊓ TopologicalSpace.induced Prod.snd τres)
    rw [induced_inf, induced_compose, induced_compose]
    rfl
  have hinj : Injective Φ := by
    intro x y hxy
    have h1 : restrict (Order.le_succ δ) x = restrict (Order.le_succ δ) y := congrArg Prod.fst hxy
    have h2 : toRes δ x = toRes δ y := congrArg Prod.snd hxy
    refine Prod.ext (Prod.ext_iff.1 h1).1 (funext fun ξ ↦ ?_)
    have hle : ξ.val ≤ δ := Order.le_of_lt_succ ξ.property
    rcases lt_or_eq_of_le hle with hlt | heq
    · exact congrFun (Prod.ext_iff.1 h1).2 ⟨ξ.val, hlt⟩
    · have hξ : ξ = ⟨δ, Order.lt_succ δ⟩ := Subtype.ext heq
      rw [hξ]
      exact (Prod.ext_iff.1 h2).2
  have hrange : range Φ =
      {p : Carrier X₀ F δ × (Carrier X₀ F (unpair δ).1 × F) |
        restrict (unpair_fst_le δ) p.1 = p.2.1} := by
    classical
    ext ⟨u, r, t⟩
    constructor
    · rintro ⟨x, hx⟩
      have h1 : restrict (Order.le_succ δ) x = u := congrArg Prod.fst hx
      have h2 : toRes δ x = (r, t) := congrArg Prod.snd hx
      change restrict (unpair_fst_le δ) u = r
      rw [← h1]
      exact (Prod.ext_iff.1 h2).1
    · intro heq
      change restrict (unpair_fst_le δ) u = r at heq
      let x0 : Carrier X₀ F (Order.succ δ) :=
        (u.1, fun ξ ↦ if hξ : ξ.val < δ then u.2 ⟨ξ.val, hξ⟩ else t)
      have hrest : restrict (Order.le_succ δ) x0 = u := by
        refine Prod.ext rfl (funext fun ξ ↦ ?_)
        exact dite_eq_left ξ.property
      refine ⟨x0, Prod.ext hrest (Prod.ext ?_ ?_)⟩
      · change restrict (unpair_fst_le δ) (restrict (Order.le_succ δ) x0) = r
        rw [hrest, heq]
      · exact dite_eq_right (lt_irrefl δ)
  have hcl : @IsClosed _ (@instTopologicalSpaceProd _ _ τδ τres) (range Φ) := by
    rw [hrange]
    have hf1 : @Continuous _ _ (@instTopologicalSpaceProd _ _ τδ τres) τα
        (fun p : Carrier X₀ F δ × (Carrier X₀ F (unpair δ).1 × F) ↦
          restrict (unpair_fst_le δ) p.1) :=
      hcont.comp (@continuous_fst _ _ τδ τres)
    have hf2 : @Continuous _ _ (@instTopologicalSpaceProd _ _ τδ τres) τα
        (fun p : Carrier X₀ F δ × (Carrier X₀ F (unpair δ).1 × F) ↦ p.2.1) :=
      (@continuous_fst_resTop _ F τα _ h).comp (@continuous_snd _ _ τδ τres)
    exact @isClosed_eq (Carrier X₀ F (unpair δ).1)
      (Carrier X₀ F δ × (Carrier X₀ F (unpair δ).1 × F))
      τα (@instTopologicalSpaceProd _ _ τδ τres) hT2α _ _ hf1 hf2
  exact ⟨⟨hind, hinj⟩, hcl⟩

omit [TopologicalSpace X₀] in
/-- The fiber of `restrict (Order.le_succ δ)` over `u : Carrier X₀ F δ` is preconnected when `F` is
preconnected. -/
private theorem stage_succ_fiber_isPreconnected
    [PreconnectedSpace F] {δ : OmegaOne}
    {τδ : TopologicalSpace (Carrier X₀ F δ)}
    {τα : TopologicalSpace (Carrier X₀ F (unpair δ).1)}
    (hT1α : @T1Space (Carrier X₀ F (unpair δ).1) τα)
    {h : Carrier X₀ F (unpair δ).1 → Carrier X₀ F (unpair δ).1 → F}
    (hh : ∀ p q, q ≠ p → @ContinuousAt _ _ τα _ (h p) q)
    (u : Carrier X₀ F δ) :
    @IsPreconnected (Carrier X₀ F (Order.succ δ))
      (TopologicalSpace.induced (restrict (Order.le_succ δ)) τδ ⊓
        TopologicalSpace.induced (toRes δ) (@resTop (Carrier X₀ F (unpair δ).1) F τα _ h))
      (restrict (Order.le_succ δ) ⁻¹' {u}) := by
  classical
  let τres := @resTop (Carrier X₀ F (unpair δ).1) F τα _ h
  let emb : F → Carrier X₀ F (Order.succ δ) :=
    fun t ↦ (u.1, fun ξ ↦ if hξ : ξ.val < δ then u.2 ⟨ξ.val, hξ⟩ else t)
  have hrest_emb : ∀ t : F, restrict (Order.le_succ δ) (emb t) = u := fun t ↦ by
    refine Prod.ext rfl (funext fun ξ ↦ ?_)
    exact dite_eq_left ξ.property
  have hemb_cont : @Continuous F (Carrier X₀ F (Order.succ δ)) _
      (TopologicalSpace.induced (restrict (Order.le_succ δ)) τδ ⊓
        TopologicalSpace.induced (toRes δ) τres) emb := by
    rw [continuous_inf_rng]
    constructor
    · rw [continuous_induced_rng]
      have hconst : (restrict (Order.le_succ δ) ∘ emb) = fun _ ↦ u := funext hrest_emb
      rw [hconst]
      exact @continuous_const _ _ _ τδ u
    · rw [continuous_induced_rng]
      have hcomp : (toRes δ ∘ emb) = fun t ↦ (restrict (unpair_fst_le δ) u, t) := by
        funext t
        refine Prod.ext ?_ ?_
        · change restrict (unpair_fst_le δ) (restrict (Order.le_succ δ) (emb t)) = _
          rw [hrest_emb t]
        · exact dite_eq_right (lt_irrefl δ)
      rw [hcomp]
      exact (@isEmbedding_fiber_resTop _ F τα _ hT1α h hh (restrict (unpair_fst_le δ) u)).continuous
  have hrange : range emb = restrict (Order.le_succ δ) ⁻¹' {u} := by
    ext x
    constructor
    · rintro ⟨t, rfl⟩
      exact hrest_emb t
    · intro hx
      refine ⟨x.2 ⟨δ, Order.lt_succ δ⟩, ?_⟩
      refine Prod.ext (Prod.ext_iff.1 hx).1.symm (funext fun ξ ↦ ?_)
      have hle : ξ.val ≤ δ := Order.le_of_lt_succ ξ.property
      rcases lt_or_eq_of_le hle with hlt | heq
      · change (if hξ : ξ.val < δ then u.2 ⟨ξ.val, hξ⟩ else x.2 ⟨δ, Order.lt_succ δ⟩) = x.2 ξ
        rw [dite_eq_left hlt]
        exact (congrFun (Prod.ext_iff.1 hx).2 ⟨ξ.val, hlt⟩).symm
      · have hξ : ξ = ⟨δ, Order.lt_succ δ⟩ := Subtype.ext heq
        subst hξ
        exact dite_eq_right (lt_irrefl δ)
  rw [← hrange]
  exact @isPreconnected_range F (Carrier X₀ F (Order.succ δ)) _
    (TopologicalSpace.induced (restrict (Order.le_succ δ)) τδ ⊓
      TopologicalSpace.induced (toRes δ) τres) _ _ hemb_cont

omit [TopologicalSpace X₀] [TopologicalSpace F] in
/-- Limit stage `β` embeds as a closed subspace of `∀ α : Iio β, Carrier X₀ F α`. -/
private theorem stage_limit_isClosedEmbedding
    {β : OmegaOne} (hbot : β ≠ ⊥) (hlim : ∀ α < β, Order.succ α < β)
    (τ : ∀ α : Iio β, TopologicalSpace (Carrier X₀ F α.val))
    (hT2 : ∀ α : Iio β, @T2Space (Carrier X₀ F α.val) (τ α))
    (hcont : ∀ (α γ : Iio β) (h : α.val ≤ γ.val), @Continuous _ _ (τ γ) (τ α) (restrict h)) :
    @IsClosedEmbedding (Carrier X₀ F β) (∀ α : Iio β, Carrier X₀ F α.val)
      (⨅ α : Iio β, TopologicalSpace.induced (restrict α.property.le) (τ α))
      (@Pi.topologicalSpace (Iio β) (fun α ↦ Carrier X₀ F α.val) τ)
      (fun x α ↦ restrict α.property.le x) := by
  let : ∀ α : Iio β, TopologicalSpace (Carrier X₀ F α.val) := τ
  have : ∀ α : Iio β, T2Space (Carrier X₀ F α.val) := hT2
  let Ψ : Carrier X₀ F β → (∀ α : Iio β, Carrier X₀ F α.val) :=
    fun x α ↦ restrict α.property.le x
  let τlim := ⨅ α : Iio β, TopologicalSpace.induced (restrict α.property.le) (τ α)
  have hind : @IsInducing _ _ τlim Pi.topologicalSpace Ψ := by
    refine ⟨?_⟩
    change τlim = TopologicalSpace.induced Ψ
      (⨅ α : Iio β, TopologicalSpace.induced (fun f ↦ f α) (τ α))
    rw [induced_iInf]
    refine iInf_congr fun α ↦ ?_
    rw [induced_compose]
    rfl
  have hbot_lt : (⊥ : OmegaOne) < β := bot_lt_iff_ne_bot.2 hbot
  have hinj : Injective Ψ := by
    intro x y hxy
    refine Prod.ext ?_ (funext fun ξ ↦ ?_)
    · have h0 : restrict bot_le x = restrict bot_le y := congrFun hxy ⟨⊥, hbot_lt⟩
      exact (Prod.ext_iff.1 h0).1
    · have hsucc_lt : Order.succ ξ.val < β := hlim ξ.val ξ.property
      have h1 : restrict hsucc_lt.le x = restrict hsucc_lt.le y :=
        congrFun hxy ⟨Order.succ ξ.val, hsucc_lt⟩
      exact congrFun (Prod.ext_iff.1 h1).2 ⟨ξ.val, Order.lt_succ ξ.val⟩
  have hrange : range Ψ =
      {f : ∀ α : Iio β, Carrier X₀ F α.val |
        ∀ (α γ : Iio β) (h : α.val ≤ γ.val), restrict h (f γ) = f α} := by
    ext f
    constructor
    · rintro ⟨x, rfl⟩ α γ h
      rfl
    · intro hcoh
      let x : Carrier X₀ F β :=
        ((f ⟨⊥, hbot_lt⟩).1,
          fun ξ ↦ (f ⟨Order.succ ξ.val, hlim ξ.val ξ.property⟩).2 ⟨ξ.val, Order.lt_succ ξ.val⟩)
      refine ⟨x, funext fun α ↦ Prod.ext ?_ (funext fun ξ ↦ ?_)⟩
      · have h1 : restrict bot_le (f α) = f ⟨⊥, hbot_lt⟩ := hcoh ⟨⊥, hbot_lt⟩ α bot_le
        exact (Prod.ext_iff.1 h1).1.symm
      · have hle : Order.succ ξ.val ≤ α.val := Order.succ_le_of_lt ξ.property
        have h1 : restrict hle (f α) =
            f ⟨Order.succ ξ.val, hlim ξ.val (lt_trans ξ.property α.property)⟩ :=
          hcoh ⟨Order.succ ξ.val, hlim ξ.val (lt_trans ξ.property α.property)⟩ α hle
        exact (congrFun (Prod.ext_iff.1 h1).2 ⟨ξ.val, Order.lt_succ ξ.val⟩).symm
  have hcl : IsClosed (range Ψ) := by
    rw [hrange]
    have hEq : {f : ∀ α : Iio β, Carrier X₀ F α.val |
        ∀ (α γ : Iio β) (h : α.val ≤ γ.val), restrict h (f γ) = f α} =
        ⋂ (α : Iio β) (γ : Iio β) (h : α.val ≤ γ.val),
          {f : ∀ α : Iio β, Carrier X₀ F α.val | restrict h (f γ) = f α} := by
      ext f; simp only [Subtype.coe_le_coe, Subtype.forall, mem_Iio, Subtype.mk_le_mk,
          mem_ofPred_eq, iInter_coe_set, mem_iInter]
    rw [hEq]
    refine isClosed_iInter fun α ↦ isClosed_iInter fun γ ↦ isClosed_iInter fun h ↦ ?_
    exact isClosed_eq ((hcont α γ h).comp (continuous_apply γ)) (continuous_apply α)
  exact ⟨⟨hind, hinj⟩, hcl⟩

omit [TopologicalSpace X₀] [TopologicalSpace F] in
/-- The `ω₁`-limit embeds as a closed subspace of `∀ α : OmegaOne, Carrier X₀ F α`. -/
private theorem topTop_isClosedEmbedding
    (τ : ∀ α : OmegaOne, TopologicalSpace (Carrier X₀ F α))
    (hT2 : ∀ α : OmegaOne, @T2Space (Carrier X₀ F α) (τ α))
    (hcont : ∀ (α γ : OmegaOne) (h : α ≤ γ), @Continuous _ _ (τ γ) (τ α) (restrict h)) :
    @IsClosedEmbedding (X₀ × (OmegaOne → F)) (∀ α : OmegaOne, Carrier X₀ F α)
      (⨅ α : OmegaOne, TopologicalSpace.induced (restrictTop α) (τ α))
      (@Pi.topologicalSpace OmegaOne (fun α ↦ Carrier X₀ F α) τ)
      (fun x α ↦ restrictTop α x) := by
  let : ∀ α : OmegaOne, TopologicalSpace (Carrier X₀ F α) := τ
  have : ∀ α : OmegaOne, T2Space (Carrier X₀ F α) := hT2
  let Ψ : X₀ × (OmegaOne → F) → (∀ α : OmegaOne, Carrier X₀ F α) :=
    fun x α ↦ restrictTop α x
  let τtop := ⨅ α : OmegaOne, TopologicalSpace.induced (restrictTop α) (τ α)
  have hind : @IsInducing _ _ τtop Pi.topologicalSpace Ψ := by
    refine ⟨?_⟩
    change τtop = TopologicalSpace.induced Ψ
      (⨅ α : OmegaOne, TopologicalSpace.induced (fun f ↦ f α) (τ α))
    rw [induced_iInf]
    refine iInf_congr fun α ↦ ?_
    rw [induced_compose]
    rfl
  have hinj : Injective Ψ := by
    intro x y hxy
    refine Prod.ext ?_ (funext fun ξ ↦ ?_)
    · have h0 : restrictTop ⊥ x = restrictTop ⊥ y := congrFun hxy ⊥
      exact (Prod.ext_iff.1 h0).1
    · have h1 : restrictTop (Order.succ ξ) x = restrictTop (Order.succ ξ) y :=
        congrFun hxy (Order.succ ξ)
      exact congrFun (Prod.ext_iff.1 h1).2 ⟨ξ, Order.lt_succ ξ⟩
  have hrange : range Ψ =
      {f : ∀ α : OmegaOne, Carrier X₀ F α |
        ∀ (α γ : OmegaOne) (h : α ≤ γ), restrict h (f γ) = f α} := by
    ext f
    constructor
    · rintro ⟨x, rfl⟩ α γ h
      rfl
    · intro hcoh
      let x : X₀ × (OmegaOne → F) :=
        ((f ⊥).1, fun ξ ↦ (f (Order.succ ξ)).2 ⟨ξ, Order.lt_succ ξ⟩)
      refine ⟨x, funext fun α ↦ Prod.ext ?_ (funext fun ξ ↦ ?_)⟩
      · have h1 : restrict bot_le (f α) = f ⊥ := hcoh ⊥ α bot_le
        exact (Prod.ext_iff.1 h1).1.symm
      · have hle : Order.succ ξ.val ≤ α := Order.succ_le_of_lt ξ.property
        have h1 : restrict hle (f α) = f (Order.succ ξ.val) := hcoh (Order.succ ξ.val) α hle
        exact (congrFun (Prod.ext_iff.1 h1).2 ⟨ξ.val, Order.lt_succ ξ.val⟩).symm
  have hcl : IsClosed (range Ψ) := by
    rw [hrange]
    have hEq : {f : ∀ α : OmegaOne, Carrier X₀ F α |
        ∀ (α γ : OmegaOne) (h : α ≤ γ), restrict h (f γ) = f α} =
        ⋂ (α : OmegaOne) (γ : OmegaOne) (h : α ≤ γ),
          {f : ∀ α : OmegaOne, Carrier X₀ F α | restrict h (f γ) = f α} := by
      ext f; simp only [mem_ofPred_eq, mem_iInter]
    rw [hEq]
    refine isClosed_iInter fun α ↦ isClosed_iInter fun γ ↦ isClosed_iInter fun h ↦ ?_
    exact isClosed_eq ((hcont α γ h).comp (continuous_apply γ)) (continuous_apply α)
  exact ⟨⟨hind, hinj⟩, hcl⟩

/-- In a directed inverse limit over a nonempty linear order `J`, every open neighborhood of `x`
contains the preimage of an open set from a single factor. -/
private theorem exists_factor_open_of_directed_iInf
    {J A : Type*} [Nonempty J] [LinearOrder J]
    {Y : J → Type*} (τY : ∀ i, TopologicalSpace (Y i))
    (π : ∀ i, A → Y i)
    (hcoh : ∀ (i j : J), i ≤ j → ∃ r : Y j → Y i, @Continuous _ _ (τY j) (τY i) r ∧ r ∘ π j = π i)
    {G : Set A} {x : A}
    (hGo : @IsOpen A (⨅ i, TopologicalSpace.induced (π i) (τY i)) G) (hxG : x ∈ G) :
    ∃ (m : J) (U : Set (Y m)), @IsOpen (Y m) (τY m) U ∧ π m x ∈ U ∧ π m ⁻¹' U ⊆ G := by
  let : ∀ i, TopologicalSpace (Y i) := τY
  let τinf := ⨅ i, TopologicalSpace.induced (π i) (τY i)
  have hEq : τinf = TopologicalSpace.induced (fun a i ↦ π i a) Pi.topologicalSpace := by
    change τinf = TopologicalSpace.induced (fun a i ↦ π i a)
      (⨅ i, TopologicalSpace.induced (fun f ↦ f i) (τY i))
    rw [induced_iInf]
    refine iInf_congr fun i ↦ ?_
    rw [induced_compose]
    rfl
  change @IsOpen A τinf G at hGo
  rw [hEq, isOpen_induced_iff] at hGo
  obtain ⟨W, hWo, rfl⟩ := hGo
  obtain ⟨S, t, ht, hSt⟩ := isOpen_pi_iff.1 hWo (fun i ↦ π i x) hxG
  by_cases hS : S.Nonempty
  · let m : J := S.max' hS
    have hm : ∀ i ∈ S, i ≤ m := fun i hi ↦ Finset.le_max' S i hi
    have hmap : ∀ i : S, ∃ r : Y m → Y i.val, Continuous r ∧ r ∘ π m = π i.val :=
      fun i ↦ hcoh i.val m (hm i.val i.property)
    choose r hr_cont hr_eq using hmap
    let U : Set (Y m) := ⋂ i : S, r i ⁻¹' t i.val
    have hUo : IsOpen U :=
      isOpen_iInter_of_finite fun i ↦ (ht i.val i.property).1.preimage (hr_cont i)
    have hxm : π m x ∈ U := by
      refine mem_iInter.2 fun i ↦ ?_
      change r i (π m x) ∈ t i.val
      have : r i (π m x) = π i.val x := congrFun (hr_eq i) x
      rw [this]
      exact (ht i.val i.property).2
    refine ⟨m, U, hUo, hxm, fun a ha ↦ hSt fun i hi ↦ ?_⟩
    have hmem := mem_iInter.1 ha ⟨i, hi⟩
    change r ⟨i, hi⟩ (π m a) ∈ t i at hmem
    have : r ⟨i, hi⟩ (π m a) = π i a := congrFun (hr_eq ⟨i, hi⟩) a
    rwa [this] at hmem
  · obtain ⟨m⟩ := ‹Nonempty J›
    refine ⟨m, Set.univ, isOpen_univ, mem_univ _, fun a _ ↦ hSt fun i hi ↦ ?_⟩
    exact False.elim (hS ⟨i, hi⟩)

/-- A compact Hausdorff directed inverse limit of preconnected spaces with surjective projections is
preconnected. -/
private theorem preconnectedSpace_of_directed_iInf
    {J A : Type*} [Nonempty J] [LinearOrder J]
    {Y : J → Type*} (τY : ∀ i, TopologicalSpace (Y i))
    (π : ∀ i, A → Y i)
    (hK : @CompactSpace A (⨅ i, TopologicalSpace.induced (π i) (τY i)))
    (hT2Y : ∀ i, @T2Space (Y i) (τY i))
    (hPreY : ∀ i, @PreconnectedSpace (Y i) (τY i))
    (hsurj : ∀ i, Surjective (π i))
    (hcoh : ∀ (i j : J), i ≤ j → ∃ r : Y j → Y i, @Continuous _ _ (τY j) (τY i) r ∧ r ∘ π j = π i) :
    @PreconnectedSpace A (⨅ i, TopologicalSpace.induced (π i) (τY i)) := by
  classical
  let : TopologicalSpace A := ⨅ i, TopologicalSpace.induced (π i) (τY i)
  let : ∀ i, TopologicalSpace (Y i) := τY
  have : ∀ i, T2Space (Y i) := hT2Y
  have : ∀ i, PreconnectedSpace (Y i) := hPreY
  rw [preconnectedSpace_iff_clopen]
  intro S hScl
  have hpt : ∀ x : S, ∃ (m : J) (U : Set (Y m)), IsOpen U ∧ π m x.val ∈ U ∧ π m ⁻¹' U ⊆ S :=
    fun x ↦ exists_factor_open_of_directed_iInf τY π hcoh hScl.isOpen x.property
  choose mx Ux hUxo hxUx hUxsub using hpt
  have hK_S : IsCompact S := hScl.isClosed.isCompact
  have hπ_cont : ∀ i, Continuous (π i) := fun i ↦
    continuous_iff_le_induced.2 (iInf_le _ i)
  obtain ⟨F, hF⟩ := hK_S.elim_finite_subcover
    (fun x : S ↦ π (mx x) ⁻¹' Ux x)
    (fun x ↦ (hUxo x).preimage (hπ_cont (mx x)))
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hxUx ⟨x, hx⟩⟩)
  by_cases hFe : F.Nonempty
  · let m : J := (F.image mx).max' (hFe.image mx)
    have hmap : ∀ x : F, ∃ r : Y m → Y (mx x.val), Continuous r ∧ r ∘ π m = π (mx x.val) :=
      fun x ↦ hcoh (mx x.val) m (Finset.le_max' _ _ (Finset.mem_image_of_mem mx x.property))
    choose r hr_cont hr_eq using hmap
    let W : Set (Y m) := ⋃ x : F, r x ⁻¹' Ux x.val
    have hpre : π m ⁻¹' W = S := by
      ext a
      constructor
      · intro ha
        obtain ⟨x, hx⟩ := mem_iUnion.1 ha
        change r x (π m a) ∈ Ux x.val at hx
        have heq : r x (π m a) = π (mx x.val) a := congrFun (hr_eq x) a
        rw [heq] at hx
        exact hUxsub x.val hx
      · intro haS
        obtain ⟨x, hxF, hax⟩ := mem_iUnion₂.1 (hF haS)
        refine mem_iUnion.2 ⟨⟨x, hxF⟩, ?_⟩
        change r ⟨x, hxF⟩ (π m a) ∈ Ux x
        have heq : r ⟨x, hxF⟩ (π m a) = π (mx x) a := congrFun (hr_eq ⟨x, hxF⟩) a
        rw [heq]
        exact hax
    have hclosed_π : IsClosedMap (π m) := (hπ_cont m).isClosedMap
    have hWcl : IsClosed W := by
      have : π m '' S = W := by rw [← hpre, image_preimage_eq _ (hsurj m)]
      rw [← this]
      exact hclosed_π S hScl.isClosed
    have hWccl : IsClosed Wᶜ := by
      have : π m '' Sᶜ = Wᶜ := by rw [← hpre, ← preimage_compl, image_preimage_eq _ (hsurj m)]
      rw [← this]
      exact hclosed_π Sᶜ hScl.isOpen.isClosed_compl
    have hWclop : IsClopen W := ⟨hWcl, isClosed_compl_iff.1 hWccl⟩
    rcases isClopen_iff.1 hWclop with hW | hW
    · left; rw [← hpre, hW, preimage_empty]
    · right; rw [← hpre, hW, preimage_univ]
  · left
    rw [Finset.not_nonempty_iff_eq_empty.1 hFe] at hF
    simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, subset_empty_iff] using hF

/-- Generic failure of countable tightness for `topTop stepH` whenever `F` is nontrivial Hausdorff
and every stage satisfies `toResTop` continuity and coherent restrictions. -/
private theorem topTop_not_countablyTightSpace
    [Nonempty X₀] [T2Space F] [Nontrivial F]
    (stepH : StepRule X₀ F)
    (hcont_res : ∀ (α β : OmegaOne) (h : α ≤ β),
      @Continuous _ _ (stageTop stepH β) (stageTop stepH α) (restrict h))
    (hcont_toRes : ∀ β : OmegaOne,
      @Continuous _ _ (topTop stepH)
        (@resTop (Carrier X₀ F (unpair β).1) F (stageTop stepH (unpair β).1) _
          (stepH (unpair β).1 (unpair β).2 (stageTop stepH (unpair β).1)))
        (toResTop β)) :
    ¬@CountablyTightSpace (X₀ × (OmegaOne → F)) (topTop stepH) := by
  classical
  intro hCT
  obtain ⟨p₀⟩ := ‹Nonempty X₀›
  obtain ⟨c₀, c₁, hne⟩ := exists_pair_ne F
  obtain ⟨V₀, V₁, -, hV₁o, hc₀V₀, hc₁V₁, hdisj⟩ := t2_separation hne
  have hc₀_not_V₁ : c₀ ∉ V₁ := fun hc₀ ↦ disjoint_left.1 hdisj hc₀V₀ hc₀
  let xSeq : OmegaOne → X₀ × (OmegaOne → F) := fun α ↦
    (p₀, fun β ↦ if ∃ ξ < α, β = pair (⊥, ξ) then c₁ else c₀)
  let z : X₀ × (OmegaOne → F) :=
    (p₀, fun β ↦ if ∃ ξ : OmegaOne, β = pair (⊥, ξ) then c₁ else c₀)
  have hz_cl : z ∈ @closure _ (topTop stepH) (range xSeq) := by
    rw [@mem_closure_iff _ (topTop stepH)]
    intro G hGo hzG
    obtain ⟨δ, U, -, hzU, hUG⟩ := exists_factor_open_of_directed_iInf
      (stageTop stepH) restrictTop
      (fun α β h ↦ ⟨restrict h, hcont_res α β h, rfl⟩) hGo hzG
    have hcnt : {ξ : OmegaOne | pair (⊥, ξ) < δ}.Countable := by
      have hinj : Injective (fun ξ : OmegaOne ↦ pair (⊥, ξ)) :=
        fun ξ₁ ξ₂ h ↦ congrArg Prod.snd (pair_injective h)
      exact (OmegaOne.countable_Iio δ).preimage hinj
    obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable hcnt
    let α : OmegaOne := Order.succ α₀
    have hagree : restrictTop δ (xSeq α) = restrictTop δ z := by
      refine Prod.ext rfl (funext fun β ↦ ?_)
      change (if ∃ ξ < α, β.val = pair (⊥, ξ) then c₁ else c₀) =
        (if ∃ ξ : OmegaOne, β.val = pair (⊥, ξ) then c₁ else c₀)
      by_cases h : ∃ ξ : OmegaOne, β.val = pair (⊥, ξ)
      · rcases h with ⟨ξ, hξ⟩
        have hlt_δ : pair (⊥, ξ) < δ := hξ ▸ β.property
        have hξ_lt : ξ < α := Order.lt_succ_of_le (hα₀ hlt_δ)
        rw [ite_eq_left ⟨ξ, hξ_lt, hξ⟩, ite_eq_left ⟨ξ, hξ⟩]
      · have h' : ¬ ∃ ξ < α, β.val = pair (⊥, ξ) := fun ⟨ξ, _, hξ⟩ ↦ h ⟨ξ, hξ⟩
        rw [ite_eq_right h', ite_eq_right h]
    refine ⟨xSeq α, hUG ?_, ⟨α, rfl⟩⟩
    change restrictTop δ (xSeq α) ∈ U
    rw [hagree]
    exact hzU
  obtain ⟨C, hCsub, hCcnt, hzC⟩ := hCT.out (range xSeq) z hz_cl
  have hidx : ∀ c : C, ∃ α : OmegaOne, xSeq α = c.val := fun c ↦ hCsub c.property
  choose αOf hαOf using hidx
  have : Countable C := hCcnt.to_subtype
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range αOf)
  let αstar : OmegaOne := Order.succ α₀
  let βstar : OmegaOne := pair (⊥, αstar)
  have hunp : unpair βstar = (⊥, αstar) := unpair_pair (⊥, αstar)
  have hunp1 : (unpair βstar).1 = ⊥ := congrArg Prod.fst hunp
  let pbot : Carrier X₀ F (unpair βstar).1 := restrictTop (unpair βstar).1 z
  let W : Set (X₀ × (OmegaOne → F)) :=
    toResTop βstar ⁻¹'
      resNbhd (stepH (unpair βstar).1 (unpair βstar).2 (stageTop stepH (unpair βstar).1))
        pbot Set.univ V₁
  have hWo : @IsOpen _ (topTop stepH) W :=
    isOpen_preimage_top (topTop stepH)
      (@resTop _ F (stageTop stepH (unpair βstar).1) _
        (stepH (unpair βstar).1 (unpair βstar).2 (stageTop stepH (unpair βstar).1)))
      (hcont_toRes βstar)
      (@isOpen_resNbhd _ F (stageTop stepH (unpair βstar).1) _ _ _ _ _
        (@isOpen_univ _ (stageTop stepH (unpair βstar).1)) (mem_univ _) hV₁o)
  have hzW : z ∈ W := by
    refine Or.inl ⟨rfl, ?_⟩
    change (if ∃ ξ : OmegaOne, βstar = pair (⊥, ξ) then c₁ else c₀) ∈ V₁
    rw [ite_eq_left ⟨αstar, rfl⟩]
    exact hc₁V₁
  obtain ⟨c, hcW, hcC⟩ := (@mem_closure_iff _ (topTop stepH)).1 hzC W hWo hzW
  have hc_eq : xSeq (αOf ⟨c, hcC⟩) = c := hαOf ⟨c, hcC⟩
  have hproj_eq : restrictTop (unpair βstar).1 c = pbot := by
    rw [← hc_eq]
    refine Prod.ext rfl (funext fun ξ ↦ ?_)
    exact False.elim (not_lt_bot (lt_of_lt_of_eq ξ.property hunp1))
  have hc_val : c.2 βstar = c₀ := by
    rw [← hc_eq]
    change (if ∃ ξ < αOf ⟨c, hcC⟩, βstar = pair (⊥, ξ) then c₁ else c₀) = c₀
    refine ite_eq_right fun hex ↦ ?_
    rcases hex with ⟨ξ, hξlt, hξeq⟩
    have hEq : αstar = ξ := congrArg Prod.snd (pair_injective hξeq)
    have hle : αOf ⟨c, hcC⟩ ≤ α₀ := hα₀ ⟨⟨c, hcC⟩, rfl⟩
    have hlt1 : αstar < αstar :=
      lt_of_lt_of_le (hEq ▸ hξlt) (hle.trans (Order.le_succ α₀))
    exact lt_irrefl _ hlt1
  rcases hcW with ⟨-, hcV₁⟩ | ⟨-, hne_p, -⟩
  · exact hc₀_not_V₁ (hc_val ▸ hcV₁)
  · exact hne_p hproj_eq

/-- Generic failure of ccc for `topTop stepH` whenever `X₀` is uncountable and some stage
`β₀ = pair (⊥, γ₀)` has a nonempty open `V ⊆ F` avoided by `stepH ⊥ γ₀` off the diagonal. -/
private theorem topTop_not_ccc
    [Uncountable X₀]
    (stepH : StepRule X₀ F)
    (γ₀ : OmegaOne) (V : Set F) (hVo : IsOpen V) (t₀ : F) (ht₀ : t₀ ∈ V)
    (havoid : ∀ (p q : Carrier X₀ F ⊥), q ≠ p → stepH ⊥ γ₀ (stageTop stepH ⊥) p q ∉ V)
    (hcont_toRes : ∀ β : OmegaOne,
      @Continuous _ _ (topTop stepH)
        (@resTop (Carrier X₀ F (unpair β).1) F (stageTop stepH (unpair β).1) _
          (stepH (unpair β).1 (unpair β).2 (stageTop stepH (unpair β).1)))
        (toResTop β)) :
    ¬ ∀ S : Set (Set (X₀ × (OmegaOne → F))),
        (∀ s ∈ S, @IsOpen _ (topTop stepH) s ∧ s.Nonempty) →
          S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let β₀ : OmegaOne := pair (⊥, γ₀)
  have hunp : unpair β₀ = (⊥, γ₀) := unpair_pair (⊥, γ₀)
  have hunp1 : (unpair β₀).1 = ⊥ := congrArg Prod.fst hunp
  have hunp2 : (unpair β₀).2 = γ₀ := congrArg Prod.snd hunp
  have havoid' : ∀ (p q : Carrier X₀ F (unpair β₀).1), q ≠ p →
      stepH (unpair β₀).1 (unpair β₀).2 (stageTop stepH (unpair β₀).1) p q ∉ V := by
    generalize (unpair β₀).1 = α₀ at hunp1
    generalize (unpair β₀).2 = γ₁ at hunp2
    subst hunp1; subst hunp2
    exact havoid
  let mkPt : X₀ → Carrier X₀ F (unpair β₀).1 := fun p ↦
    (p, fun ξ ↦ False.elim (not_lt_bot (lt_of_lt_of_eq ξ.property hunp1)))
  let O : X₀ → Set (X₀ × (OmegaOne → F)) := fun p ↦
    toResTop β₀ ⁻¹'
      resNbhd (stepH (unpair β₀).1 (unpair β₀).2 (stageTop stepH (unpair β₀).1))
        (mkPt p) Set.univ V
  have hO_open : ∀ p : X₀, @IsOpen _ (topTop stepH) (O p) := fun p ↦
    isOpen_preimage_top (topTop stepH)
      (@resTop _ F (stageTop stepH (unpair β₀).1) _
        (stepH (unpair β₀).1 (unpair β₀).2 (stageTop stepH (unpair β₀).1)))
      (hcont_toRes β₀)
      (@isOpen_resNbhd _ F (stageTop stepH (unpair β₀).1) _ _ _ _ _
        (@isOpen_univ _ (stageTop stepH (unpair β₀).1)) (mem_univ _) hVo)
  have hO_sub : ∀ (p : X₀) (x : X₀ × (OmegaOne → F)), x ∈ O p → x.1 = p := by
    intro p x hx
    rcases hx with ⟨heq, -⟩ | ⟨-, hne, hmem⟩
    · exact (Prod.ext_iff.1 heq).1
    · exact False.elim (havoid' _ _ hne hmem)
  have hO_ne : ∀ p : X₀, (O p).Nonempty := by
    intro p
    refine ⟨(p, fun _ ↦ t₀), Or.inl ⟨?_, ht₀⟩⟩
    refine Prod.ext rfl (funext fun ξ ↦ ?_)
    exact False.elim (not_lt_bot (lt_of_lt_of_eq ξ.property hunp1))
  have hO_inj : Injective O := by
    intro p₁ p₂ h
    obtain ⟨x, hx⟩ := hO_ne p₁
    have hx₂ : x ∈ O p₂ := h ▸ hx
    exact (hO_sub p₁ x hx).symm.trans (hO_sub p₂ x hx₂)
  have hdisj : (range O).PairwiseDisjoint id := by
    rintro _ ⟨p₁, rfl⟩ _ ⟨p₂, rfl⟩ hne
    rw [Function.onFun, id_eq, disjoint_left]
    intro x hx₁ hx₂
    exact hne (congrArg O ((hO_sub p₁ x hx₁).symm.trans (hO_sub p₂ x hx₂)))
  have hcnt : (range O).Countable :=
    hccc (range O) (by rintro _ ⟨p, rfl⟩; exact ⟨hO_open p, hO_ne p⟩) hdisj
  have hXcnt : (Set.univ : Set X₀).Countable := by
    have : Set.univ = O ⁻¹' (range O) := by ext p; simp only [mem_univ, preimage_range]
    rw [this]
    exact hcnt.preimage hO_inj
  exact not_countable (Set.countable_univ_iff.1 hXcnt)

/-- Extract a countable stage `α` where an injective convergent sequence stays away from its
limit. -/
private theorem exists_stage_ne_of_injective_tendsto
    (stepH : StepRule X₀ F)
    {f : ℕ → X₀ × (OmegaOne → F)} {z : X₀ × (OmegaOne → F)}
    (hinj : Injective f)
    (htend : @Tendsto ℕ (X₀ × (OmegaOne → F)) f atTop (@nhds _ (topTop stepH) z)) :
    ∃ (g : ℕ → X₀ × (OmegaOne → F)) (α : OmegaOne),
      (∀ k, restrictTop α (g k) ≠ restrictTop α z) ∧
      @Tendsto ℕ (X₀ × (OmegaOne → F)) g atTop (@nhds _ (topTop stepH) z) := by
  classical
  have hshift : ∃ N : ℕ, ∀ k, f (k + N) ≠ z := by
    by_cases h : ∃ k₀ : ℕ, f k₀ = z
    · rcases h with ⟨k₀, hk₀⟩
      refine ⟨k₀ + 1, fun k hk ↦ ?_⟩
      have : k + (k₀ + 1) = k₀ := hinj (hk.trans hk₀.symm)
      omega
    · push Not at h
      exact ⟨0, fun k ↦ h (k + 0)⟩
  obtain ⟨N, hN⟩ := hshift
  let g : ℕ → X₀ × (OmegaOne → F) := fun k ↦ f (k + N)
  have hg_tend : @Tendsto ℕ (X₀ × (OmegaOne → F)) g atTop (@nhds _ (topTop stepH) z) :=
    htend.comp (tendsto_add_atTop_nat N)
  have hsep : ∀ k : ℕ, ∃ α : OmegaOne, restrictTop α (g k) ≠ restrictTop α z := by
    intro k
    by_cases h1 : (g k).1 ≠ z.1
    · exact ⟨⊥, fun heq ↦ h1 (Prod.ext_iff.1 heq).1⟩
    · push Not at h1
      have h2 : ∃ ξ : OmegaOne, (g k).2 ξ ≠ z.2 ξ := by
        by_contra hall
        push Not at hall
        exact hN k (Prod.ext h1 (funext hall))
      obtain ⟨ξ, hξ⟩ := h2
      refine ⟨Order.succ ξ, fun heq ↦ hξ ?_⟩
      exact congrFun (Prod.ext_iff.1 heq).2 ⟨ξ, Order.lt_succ ξ⟩
  choose αk hαk using hsep
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range αk)
  refine ⟨g, α, fun k heq ↦ hαk k ?_, hg_tend⟩
  have hle : αk k ≤ α := hα ⟨k, rfl⟩
  rw [← restrict_restrictTop hle (g k), ← restrict_restrictTop hle z, heq]

end GenericInverseSystem

/-! ### Part 4: Zero-dimensional step (`Fedorchuk77Zd` and `Fedorchuk77SepZd`) -/

/-- Every point of a first-countable zero-dimensional `T₂` space has a decreasing clopen
neighborhood basis starting at `Set.univ`. -/
private theorem exists_clopen_antitone_basis {Z : Type} [TopologicalSpace Z]
    [FirstCountableTopology Z] [ZeroDimensionalSpace Z] (p : Z) :
    ∃ U : ℕ → Set Z, U 0 = Set.univ ∧ (∀ n, IsClopen (U n)) ∧ (∀ n, p ∈ U n) ∧
      Antitone U ∧ (∀ V ∈ 𝓝 p, ∃ n, U n ⊆ V) := by
  obtain ⟨B, hB⟩ := exists_antitone_basis (𝓝 p)
  have hcl : ∀ n : ℕ, ∃ C : Set Z, IsClopen C ∧ p ∈ C ∧ C ⊆ B n := by
    intro n
    obtain ⟨W, hWB, hWo, hpW⟩ := mem_nhds_iff.1 (hB.mem n)
    obtain ⟨C, hCcl, hpC, hCW⟩ :=
      (isTopologicalBasis_isClopen (X := Z)).exists_subset_of_mem_open hpW hWo
    exact ⟨C, hCcl, hpC, hCW.trans hWB⟩
  choose C hCcl hpC hCB using hcl
  let U : ℕ → Set Z := fun n ↦ Nat.rec Set.univ (fun k prev ↦ prev ∩ C k) n
  have hU0 : U 0 = Set.univ := rfl
  have hUcl : ∀ n, IsClopen (U n) := by
    intro n
    induction n with
    | zero => exact isClopen_univ
    | succ k ih => exact ih.inter (hCcl k)
  have hpU : ∀ n, p ∈ U n := by
    intro n
    induction n with
    | zero => exact mem_univ p
    | succ k ih => exact ⟨ih, hpC k⟩
  have hUanti : Antitone U := antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  have hUsub : ∀ V ∈ 𝓝 p, ∃ n, U n ⊆ V := by
    intro V hV
    obtain ⟨n, hn⟩ := hB.mem_iff.1 hV
    refine ⟨n + 1, ?_⟩
    exact inter_subset_right.trans ((hCB n).trans hn)
  exact ⟨U, hU0, hUcl, hpU, hUanti, hUsub⟩

/-- Decreasing clopen neighborhood basis at stage `α` for the zero-dimensional inverse system.
At `α = ⊥`, this is the explicit cylinder basis `{q | ∀ k < n, q.1 k = p.1 k}`. -/
private def zdBasis (α : OmegaOne) (τ : TopologicalSpace (Carrier (ℕ → Bool) Bool α))
    (p : Carrier (ℕ → Bool) Bool α) (n : ℕ) : Set (Carrier (ℕ → Bool) Bool α) := by
  classical
  exact if α = ⊥ then
    {q | ∀ k < n, q.1 k = p.1 k}
  else if h : @T2Space _ τ ∧ @FirstCountableTopology _ τ ∧ @ZeroDimensionalSpace _ τ then
    @Classical.choose _ _ (@exists_clopen_antitone_basis _ τ h.2.1 h.2.2 p) n
  else
    Set.univ

private theorem zdBasis_spec (α : OmegaOne) (τ : TopologicalSpace (Carrier (ℕ → Bool) Bool α))
    (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ)
    (hZD : @ZeroDimensionalSpace _ τ)
    (hbot_eq : α = ⊥ →
      τ = @instTopologicalSpaceProd (ℕ → Bool) (Iio α → Bool) _ Pi.topologicalSpace)
    (p : Carrier (ℕ → Bool) Bool α) :
    zdBasis α τ p 0 = Set.univ ∧
    (∀ n, @IsClopen _ τ (zdBasis α τ p n)) ∧
    (∀ n, p ∈ zdBasis α τ p n) ∧
    Antitone (zdBasis α τ p) ∧
    (∀ V ∈ @nhds _ τ p, ∃ n, zdBasis α τ p n ⊆ V) := by
  classical
  by_cases hα : α = ⊥
  · have hEq : zdBasis α τ p = fun n ↦ {q | ∀ k < n, q.1 k = p.1 k} := by
      funext n; simp only [zdBasis, hα, ↓reduceIte]
    rw [hEq, hbot_eq hα]
    let : TopologicalSpace (Carrier (ℕ → Bool) Bool α) :=
      @instTopologicalSpaceProd (ℕ → Bool) (Iio α → Bool) _ Pi.topologicalSpace
    refine ⟨by ext q; simp, fun n ↦ ?_, fun n k _ ↦ rfl,
      fun m n hmn q hq k hk ↦ hq k (lt_of_lt_of_le hk hmn), ?_⟩
    · dsimp only
      have hSet : {q : Carrier (ℕ → Bool) Bool α | ∀ k < n, q.1 k = p.1 k} =
          ⋂ k : Fin n, (fun q : Carrier (ℕ → Bool) Bool α ↦ q.1 k.val) ⁻¹' {p.1 k.val} := by
        ext q
        simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
        exact ⟨fun h k ↦ h k.val k.isLt, fun h k hk ↦ h ⟨k, hk⟩⟩
      rw [hSet]
      exact isClopen_iInter_of_finite fun k ↦
        (isClopen_discrete _).preimage ((continuous_apply k.val).comp continuous_fst)
    · intro V hV
      obtain ⟨G, hGV, hGo, hpG⟩ := mem_nhds_iff.1 hV
      rw [isOpen_prod_iff] at hGo
      obtain ⟨U₁, U₂, hU₁o, _, hpU₁, hpU₂, hUsub⟩ := hGo p.1 p.2 hpG
      obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 hU₁o p.1 hpU₁
      let N : ℕ := F.sup (· + 1)
      refine ⟨N, fun q hq ↦ hGV (hUsub ⟨hFt fun k hk ↦ ?_, ?_⟩)⟩
      · have hkn : k < N := lt_of_lt_of_le (Nat.lt_succ_self k) (Finset.le_sup (f := (· + 1)) hk)
        rw [hq k hkn]
        exact (ht k hk).2
      · have hq2 : q.2 = p.2 :=
          funext fun ξ ↦ False.elim (not_lt_bot (lt_of_lt_of_eq ξ.property hα))
        rwa [hq2]
  · have hgood : @T2Space _ τ ∧ @FirstCountableTopology _ τ ∧ @ZeroDimensionalSpace _ τ :=
      ⟨hT2, hFC, hZD⟩
    have hEq : zdBasis α τ p =
        @Classical.choose _ _ (@exists_clopen_antitone_basis _ τ hFC hZD p) := by
      funext n
      unfold zdBasis
      rw [ite_eq_right hα, dite_eq_left hgood]
    rw [hEq]
    exact @Classical.choose_spec _ _ (@exists_clopen_antitone_basis _ τ hFC hZD p)

/-- Equivalence tagging the splitting family, the independent family, and the empty set inside
`OmegaOne`. -/
private def eTagZd : OmegaOne ⊕ OmegaOne ⊕ Unit ≃ OmegaOne := by
  have h : #(OmegaOne ⊕ OmegaOne ⊕ Unit) = #OmegaOne := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mk_punit, mk_omegaOne]
    have h1 : Cardinal.aleph.{0} 1 + (1 : Cardinal.{0}) = Cardinal.aleph.{0} 1 :=
      Cardinal.add_eq_left Cardinal.aleph0_lt_aleph_one.le
        (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_lt_aleph_one.le)
    rw [h1, Cardinal.add_eq_left Cardinal.aleph0_lt_aleph_one.le le_rfl]
  exact (Cardinal.eq.1 h).some

/-- The combined `ω₁`-indexed family of subsets of `ℕ` used in `Fedorchuk77Zd`. -/
private def zdFamily (hs : splittingNumber = Cardinal.aleph 1) (γ : OmegaOne) : Set ℕ :=
  match eTagZd.symm γ with
  | Sum.inl ξ => splittingFamily hs ξ
  | Sum.inr (Sum.inl ξ) => indepFamily ξ
  | Sum.inr (Sum.inr ()) => ∅

/-- Shell index of `q ≠ p` relative to `zdBasis α τ p`. -/
private def zdFirstDiff (α : OmegaOne) (τ : TopologicalSpace (Carrier (ℕ → Bool) Bool α))
    (p q : Carrier (ℕ → Bool) Bool α) : ℕ := by
  classical
  exact if h : ∃ n : ℕ, q ∉ zdBasis α τ p n then Nat.find h - 1 else 0

/-- Step rule `h_β` for the zero-dimensional Fedorchuk-77 inverse system. -/
def zdStepH (hs : splittingNumber = Cardinal.aleph 1) : StepRule (ℕ → Bool) Bool := by
  classical
  exact fun α γ τ p q ↦
    if q = p then false else decide (zdFirstDiff α τ p q ∈ zdFamily hs γ)

private theorem zdFirstDiff_spec (α : OmegaOne) (τ : TopologicalSpace (Carrier (ℕ → Bool) Bool α))
    (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ)
    (hZD : @ZeroDimensionalSpace _ τ)
    (hbot_eq : α = ⊥ →
      τ = @instTopologicalSpaceProd (ℕ → Bool) (Iio α → Bool) _ Pi.topologicalSpace)
    {p q : Carrier (ℕ → Bool) Bool α} (hqp : q ≠ p) :
    q ∈ zdBasis α τ p (zdFirstDiff α τ p q) ∧
    q ∉ zdBasis α τ p (zdFirstDiff α τ p q + 1) := by
  classical
  obtain ⟨h0, -, -, -, hsub⟩ := zdBasis_spec α τ hT2 hFC hZD hbot_eq p
  have hex : ∃ n, q ∉ zdBasis α τ p n := by
    have hnhd : ({q}ᶜ : Set (Carrier (ℕ → Bool) Bool α)) ∈ @nhds _ τ p :=
      @IsOpen.mem_nhds _ τ p _
        (@IsClosed.isOpen_compl _ τ _ (@isClosed_singleton _ τ (@T2Space.t1Space _ τ hT2) q))
        hqp.symm
    obtain ⟨n, hn⟩ := hsub {q}ᶜ hnhd
    exact ⟨n, fun hq ↦ hn hq rfl⟩
  have hval : zdFirstDiff α τ p q = Nat.find hex - 1 := by
    unfold zdFirstDiff
    exact dite_eq_left hex
  have hpos : 0 < Nat.find hex := by
    by_contra hle
    have hz : Nat.find hex = 0 := Nat.eq_zero_of_not_pos hle
    have hnot : q ∉ zdBasis α τ p 0 := hz ▸ Nat.find_spec hex
    rw [h0] at hnot
    exact hnot (mem_univ q)
  rw [hval, Nat.sub_add_cancel hpos]
  exact ⟨not_not.1 (Nat.find_min hex (Nat.sub_lt hpos Nat.one_pos)), Nat.find_spec hex⟩

private theorem zdFirstDiff_eq_of_mem_shell (α : OmegaOne)
    (τ : TopologicalSpace (Carrier (ℕ → Bool) Bool α))
    (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ)
    (hZD : @ZeroDimensionalSpace _ τ)
    (hbot_eq : α = ⊥ →
      τ = @instTopologicalSpaceProd (ℕ → Bool) (Iio α → Bool) _ Pi.topologicalSpace)
    {p q : Carrier (ℕ → Bool) Bool α} {n : ℕ}
    (h1 : q ∈ zdBasis α τ p n) (h2 : q ∉ zdBasis α τ p (n + 1)) :
    zdFirstDiff α τ p q = n := by
  classical
  obtain ⟨-, -, -, hanti, -⟩ := zdBasis_spec α τ hT2 hFC hZD hbot_eq p
  have hex : ∃ m, q ∉ zdBasis α τ p m := ⟨n + 1, h2⟩
  unfold zdFirstDiff
  rw [dite_eq_left hex]
  have hfind : Nat.find hex = n + 1 := by
    refine le_antisymm (Nat.find_min' hex h2) ?_
    by_contra hlt
    have hle : Nat.find hex ≤ n := Nat.le_of_lt_succ (not_le.1 hlt)
    exact Nat.find_spec hex (hanti hle h1)
  omega

private theorem zdStepH_continuousAt (hs : splittingNumber = Cardinal.aleph 1)
    (α γ : OmegaOne) (τ : TopologicalSpace (Carrier (ℕ → Bool) Bool α))
    (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ)
    (hZD : @ZeroDimensionalSpace _ τ)
    (hbot_eq : α = ⊥ →
      τ = @instTopologicalSpaceProd (ℕ → Bool) (Iio α → Bool) _ Pi.topologicalSpace)
    (p q : Carrier (ℕ → Bool) Bool α) (hqp : q ≠ p) :
    @ContinuousAt _ _ τ _ (zdStepH hs α γ τ p) q := by
  classical
  obtain ⟨-, hcl, hpU, -, -⟩ := zdBasis_spec α τ hT2 hFC hZD hbot_eq p
  set n := zdFirstDiff α τ p q
  obtain ⟨hq1, hq2⟩ := zdFirstDiff_spec α τ hT2 hFC hZD hbot_eq hqp
  let A : Set (Carrier (ℕ → Bool) Bool α) := zdBasis α τ p n \ zdBasis α τ p (n + 1)
  have hAo : @IsOpen _ τ A := isOpen_sdiff_top τ (hcl n).isOpen (hcl (n + 1)).isClosed
  have hqA : q ∈ A := ⟨hq1, hq2⟩
  have hconst : ∀ q' ∈ A, zdStepH hs α γ τ p q' = zdStepH hs α γ τ p q := by
    intro q' hq'
    have hq'p : q' ≠ p := fun heq ↦ hq'.2 (heq ▸ hpU (n + 1))
    have hfd : zdFirstDiff α τ p q' = n :=
      zdFirstDiff_eq_of_mem_shell α τ hT2 hFC hZD hbot_eq hq'.1 hq'.2
    simp only [zdStepH, ite_eq_right hq'p, ite_eq_right hqp, hfd]
    rfl
  exact (@continuousAt_const _ _ τ _ q (zdStepH hs α γ τ p q)).congr
    (Filter.eventuallyEq_iff_exists_mem.2
      ⟨A, @IsOpen.mem_nhds _ τ q A hAo hqA, fun q' hq' ↦ (hconst q' hq').symm⟩)

/-- Master transfinite induction establishing compactness, `T₂`, first countability,
zero-dimensionality, and continuity of restrictions at every stage `β : OmegaOne` for `zdStepH`. -/
private theorem zdStage_invariants (hs : splittingNumber = Cardinal.aleph 1) :
    ∀ β : OmegaOne,
      @CompactSpace _ (stageTop (zdStepH hs) β) ∧
      @T2Space _ (stageTop (zdStepH hs) β) ∧
      @FirstCountableTopology _ (stageTop (zdStepH hs) β) ∧
      @ZeroDimensionalSpace _ (stageTop (zdStepH hs) β) ∧
      (∀ α (h : α ≤ β),
        @Continuous _ _ (stageTop (zdStepH hs) β) (stageTop (zdStepH hs) α) (restrict h)) := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    by_cases hbot : β = ⊥
    · subst hbot
      rw [stageTop_bot]
      let : TopologicalSpace (Carrier (ℕ → Bool) Bool ⊥) :=
        @instTopologicalSpaceProd (ℕ → Bool) (Iio (⊥ : OmegaOne) → Bool) _ Pi.topologicalSpace
      have : Countable (Iio (⊥ : OmegaOne)) := (OmegaOne.countable_Iio ⊥).to_subtype
      refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, fun α hle ↦ ?_⟩
      have hα : α = ⊥ := le_bot_iff.1 hle
      subst hα
      rw [stageTop_bot]
      exact continuous_id
    · by_cases hsucc : ∃ δ : OmegaOne, β = Order.succ δ
      · rcases hsucc with ⟨δ, rfl⟩
        have hδ := ih δ (Order.lt_succ δ)
        have hα := ih (unpair δ).1 (lt_of_le_of_lt (unpair_fst_le δ) (Order.lt_succ δ))
        rcases hδ with ⟨hKδ, hT2δ, hFCδ, hZDδ, hcontδ⟩
        rcases hα with ⟨hKα, hT2α, hFCα, hZDα, -⟩
        have hbotα : (unpair δ).1 = ⊥ → stageTop (zdStepH hs) (unpair δ).1 =
            @instTopologicalSpaceProd (ℕ → Bool) (Iio (unpair δ).1 → Bool) _ Pi.topologicalSpace :=
          fun h ↦ h ▸ stageTop_bot (zdStepH hs)
        have hh : ∀ p q, q ≠ p →
            @ContinuousAt _ _ (stageTop (zdStepH hs) (unpair δ).1) _
              (zdStepH hs (unpair δ).1 (unpair δ).2 (stageTop (zdStepH hs) (unpair δ).1) p) q :=
          zdStepH_continuousAt hs (unpair δ).1 (unpair δ).2 _ hT2α hFCα hZDα hbotα
        let τres := @resTop (Carrier (ℕ → Bool) Bool (unpair δ).1) Bool
          (stageTop (zdStepH hs) (unpair δ).1) _
          (zdStepH hs (unpair δ).1 (unpair δ).2 (stageTop (zdStepH hs) (unpair δ).1))
        have hKres : @CompactSpace _ τres := @compactSpace_resTop _ Bool
          (stageTop (zdStepH hs) (unpair δ).1) _ hKα hT2α inferInstance _ hh
        have hT2res : @T2Space _ τres := @t2Space_resTop _ Bool
          (stageTop (zdStepH hs) (unpair δ).1) _ hT2α inferInstance _
        have hFCres : @FirstCountableTopology _ τres := @firstCountable_resTop _ Bool
          (stageTop (zdStepH hs) (unpair δ).1) _ hT2α hFCα inferInstance _ hh
        have hZDres : @ZeroDimensionalSpace _ τres := @zeroDimensional_resTop _ Bool
          (stageTop (zdStepH hs) (unpair δ).1) _ hT2α hZDα inferInstance _ hh
        have hemb := stage_succ_isClosedEmbedding hT2α (hcontδ (unpair δ).1 (unpair_fst_le δ))
          (zdStepH hs (unpair δ).1 (unpair δ).2 (stageTop (zdStepH hs) (unpair δ).1))
        rw [← stageTop_succ] at hemb
        obtain ⟨hKsucc, hT2succ, hFCsucc, hcont_step⟩ :=
          closedEmbedding_prod_invariants (stageTop (zdStepH hs) (Order.succ δ))
            (stageTop (zdStepH hs) δ) τres hKδ hKres hT2δ hT2res hFCδ hFCres hemb
        have hZDsucc : @ZeroDimensionalSpace _ (stageTop (zdStepH hs) (Order.succ δ)) :=
          closedEmbedding_prod_zeroDimensional (stageTop (zdStepH hs) (Order.succ δ))
            (stageTop (zdStepH hs) δ) τres hZDδ hZDres hemb
        refine ⟨hKsucc, hT2succ, hFCsucc, hZDsucc, fun α hle ↦ ?_⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact @continuous_id _ (stageTop (zdStepH hs) (Order.succ δ))
        · have hαδ : α ≤ δ := Order.le_of_lt_succ hlt
          exact continuous_comp_top (stageTop (zdStepH hs) (Order.succ δ))
            (stageTop (zdStepH hs) δ) (stageTop (zdStepH hs) α) (hcontδ α hαδ) hcont_step
      · have hlim : ∀ α < β, Order.succ α < β := fun α hα ↦
          lt_of_le_of_ne (Order.succ_le_of_lt hα) (fun heq ↦ hsucc ⟨α, heq.symm⟩)
        have hemb := stage_limit_isClosedEmbedding hbot hlim
          (fun α : Iio β ↦ stageTop (zdStepH hs) α.val)
          (fun α ↦ (ih α.val α.property).2.1)
          (fun α γ h ↦ (ih γ.val γ.property).2.2.2.2 α.val h)
        rw [← stageTop_limit (zdStepH hs) hbot hlim] at hemb
        let : ∀ α : Iio β, TopologicalSpace (Carrier (ℕ → Bool) Bool α.val) :=
          fun α ↦ stageTop (zdStepH hs) α.val
        have : ∀ α : Iio β, CompactSpace (Carrier (ℕ → Bool) Bool α.val) :=
          fun α ↦ (ih α.val α.property).1
        have : ∀ α : Iio β, T2Space (Carrier (ℕ → Bool) Bool α.val) :=
          fun α ↦ (ih α.val α.property).2.1
        have : ∀ α : Iio β, FirstCountableTopology (Carrier (ℕ → Bool) Bool α.val) :=
          fun α ↦ (ih α.val α.property).2.2.1
        have : ∀ α : Iio β, ZeroDimensionalSpace (Carrier (ℕ → Bool) Bool α.val) :=
          fun α ↦ (ih α.val α.property).2.2.2.1
        have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
        let : TopologicalSpace (Carrier (ℕ → Bool) Bool β) := stageTop (zdStepH hs) β
        refine ⟨hemb.compactSpace, hemb.isEmbedding.t2Space,
          hemb.isEmbedding.firstCountableTopology,
          zeroDimensionalSpace_of_isInducing hemb.isEmbedding.isInducing, fun α hle ↦ ?_⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact continuous_id
        · exact (continuous_apply (⟨α, hlt⟩ : Iio β)).comp hemb.continuous

private theorem zdTop_isClosedEmbedding (hs : splittingNumber = Cardinal.aleph 1) :
    @IsClosedEmbedding ((ℕ → Bool) × (OmegaOne → Bool))
      (∀ α : OmegaOne, Carrier (ℕ → Bool) Bool α)
      (topTop (zdStepH hs))
      (@Pi.topologicalSpace OmegaOne (fun α ↦ Carrier (ℕ → Bool) Bool α)
        (fun α ↦ stageTop (zdStepH hs) α))
      (fun x α ↦ restrictTop α x) :=
  topTop_isClosedEmbedding
    (fun α ↦ stageTop (zdStepH hs) α)
    (fun α ↦ (zdStage_invariants hs α).2.1)
    (fun α γ h ↦ (zdStage_invariants hs γ).2.2.2.2 α h)

private theorem zdTop_compactSpace (hs : splittingNumber = Cardinal.aleph 1) :
    @CompactSpace ((ℕ → Bool) × (OmegaOne → Bool)) (topTop (zdStepH hs)) :=
  closedEmbedding_pi_compact (topTop (zdStepH hs))
    (fun α ↦ stageTop (zdStepH hs) α)
    (fun α ↦ (zdStage_invariants hs α).1)
    (zdTop_isClosedEmbedding hs)

private theorem zdTop_t2Space (hs : splittingNumber = Cardinal.aleph 1) :
    @T2Space ((ℕ → Bool) × (OmegaOne → Bool)) (topTop (zdStepH hs)) :=
  closedEmbedding_pi_t2 (topTop (zdStepH hs))
    (fun α ↦ stageTop (zdStepH hs) α)
    (fun α ↦ (zdStage_invariants hs α).2.1)
    (zdTop_isClosedEmbedding hs)

private theorem zdTop_zeroDimensionalSpace (hs : splittingNumber = Cardinal.aleph 1) :
    @ZeroDimensionalSpace ((ℕ → Bool) × (OmegaOne → Bool)) (topTop (zdStepH hs)) :=
  closedEmbedding_pi_zeroDimensional (topTop (zdStepH hs))
    (fun α ↦ stageTop (zdStepH hs) α)
    (fun α ↦ (zdStage_invariants hs α).2.2.2.1)
    (zdTop_isClosedEmbedding hs)

private theorem zdTop_continuous_toResTop (hs : splittingNumber = Cardinal.aleph 1)
    (β : OmegaOne) :
    @Continuous _ _ (topTop (zdStepH hs))
      (@resTop (Carrier (ℕ → Bool) Bool (unpair β).1) Bool
        (stageTop (zdStepH hs) (unpair β).1) _
        (zdStepH hs (unpair β).1 (unpair β).2 (stageTop (zdStepH hs) (unpair β).1)))
      (toResTop β) := by
  have h1 : @Continuous _ _ (topTop (zdStepH hs)) (stageTop (zdStepH hs) (Order.succ β))
      (restrictTop (Order.succ β)) :=
    continuous_iff_le_induced.2 (iInf_le _ (Order.succ β))
  have h2 : @Continuous _ _ (stageTop (zdStepH hs) (Order.succ β))
      (@resTop (Carrier (ℕ → Bool) Bool (unpair β).1) Bool
        (stageTop (zdStepH hs) (unpair β).1) _
        (zdStepH hs (unpair β).1 (unpair β).2 (stageTop (zdStepH hs) (unpair β).1)))
      (toRes β) := by
    rw [continuous_iff_le_induced, stageTop_succ]
    exact inf_le_right
  exact continuous_comp_top (topTop (zdStepH hs)) (stageTop (zdStepH hs) (Order.succ β)) _ h2 h1

private theorem zdTop_not_hasNontrivialConvergentSequence
    (hs : splittingNumber = Cardinal.aleph 1) :
    ¬@HasNontrivialConvergentSequence ((ℕ → Bool) × (OmegaOne → Bool)) (topTop (zdStepH hs)) := by
  classical
  rintro ⟨⟨f, z, hinj, htend⟩⟩
  obtain ⟨g, α, hne, hg_tend⟩ := exists_stage_ne_of_injective_tendsto (zdStepH hs) hinj htend
  have hinv := zdStage_invariants hs α
  rcases hinv with ⟨-, hT2α, hFCα, hZDα, -⟩
  have hbotα : α = ⊥ → stageTop (zdStepH hs) α =
      @instTopologicalSpaceProd (ℕ → Bool) (Iio α → Bool) _ Pi.topologicalSpace :=
    fun h ↦ h ▸ stageTop_bot (zdStepH hs)
  let p := restrictTop α z
  let q : ℕ → Carrier (ℕ → Bool) Bool α := fun k ↦ restrictTop α (g k)
  have hq_tend : @Tendsto ℕ _ q atTop (@nhds _ (stageTop (zdStepH hs) α) p) := by
    have hcont : @Continuous _ _ (topTop (zdStepH hs)) (stageTop (zdStepH hs) α)
        (restrictTop α) := continuous_iff_le_induced.2 (iInf_le _ α)
    exact tendsto_comp_top (topTop (zdStepH hs)) (stageTop (zdStepH hs) α) hcont hg_tend
  let nSeq : ℕ → ℕ := fun k ↦ zdFirstDiff α (stageTop (zdStepH hs) α) p (q k)
  obtain ⟨-, hcl, hpU, hanti, -⟩ :=
    zdBasis_spec α (stageTop (zdStepH hs) α) hT2α hFCα hZDα hbotα p
  have hn_top : Tendsto nSeq atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro N
    have hev : ∀ᶠ k in atTop, q k ∈ zdBasis α (stageTop (zdStepH hs) α) p N :=
      hq_tend.eventually (isOpen_mem_nhds_top (stageTop (zdStepH hs) α)
        (@IsClopen.isOpen _ (stageTop (zdStepH hs) α) _ (hcl N)) (hpU N))
    obtain ⟨K, hK⟩ := eventually_atTop.1 hev
    refine ⟨K, fun k hk ↦ ?_⟩
    have hqmem := hK k hk
    have hnot := (zdFirstDiff_spec α (stageTop (zdStepH hs) α) hT2α hFCα hZDα hbotα (hne k)).2
    by_contra hlt
    have hle : nSeq k + 1 ≤ N := Nat.succ_le_of_lt (not_le.1 hlt)
    exact hnot (hanti hle hqmem)
  have hAinf : (range nSeq).Infinite := by
    intro hfin
    obtain ⟨M, hM⟩ := hfin.bddAbove
    obtain ⟨K, hK⟩ := tendsto_atTop_atTop.1 hn_top (M + 1)
    have h1 : M + 1 ≤ nSeq K := hK K le_rfl
    have h2 : nSeq K ≤ M := hM ⟨K, rfl⟩
    omega
  obtain ⟨ξ, hξsplit⟩ := splittingFamily_splits hs hAinf
  let γ : OmegaOne := eTagZd (Sum.inl ξ)
  let β : OmegaOne := pair (α, γ)
  have hunp : unpair β = (α, γ) := unpair_pair (α, γ)
  have hres_tend := tendsto_comp_top (topTop (zdStepH hs))
    (@resTop _ Bool (stageTop (zdStepH hs) (unpair β).1) _
      (zdStepH hs (unpair β).1 (unpair β).2 (stageTop (zdStepH hs) (unpair β).1)))
    (zdTop_continuous_toResTop hs β) hg_tend
  let b : Bool := z.2 β
  have hWnhd : resNbhd (zdStepH hs (unpair β).1 (unpair β).2 (stageTop (zdStepH hs) (unpair β).1))
      (restrictTop (unpair β).1 z) Set.univ {b} ∈
      @nhds _ (@resTop _ Bool (stageTop (zdStepH hs) (unpair β).1) _
        (zdStepH hs (unpair β).1 (unpair β).2 (stageTop (zdStepH hs) (unpair β).1)))
        (toResTop β z) :=
    @resNbhd_mem_nhds _ Bool (stageTop (zdStepH hs) (unpair β).1) _ _ _ _ _ _
      (@isOpen_univ _ (stageTop (zdStepH hs) (unpair β).1)) (mem_univ _) (isOpen_discrete _) rfl
  obtain ⟨K, hK⟩ := eventually_atTop.1 (hres_tend.eventually hWnhd)
  have hev_dec : ∀ k ≥ K, decide (nSeq k ∈ splittingFamily hs ξ) = b := by
    intro k hk
    have hmem := hK k hk
    have hαeq : (unpair β).1 = α := congrArg Prod.fst hunp
    have hγeq : (unpair β).2 = γ := congrArg Prod.snd hunp
    have hne' : restrictTop (unpair β).1 (g k) ≠ restrictTop (unpair β).1 z := by
      revert hne; intro hne; rw [hαeq]; exact hne k
    rcases hmem with ⟨heq, -⟩ | ⟨-, -, hdec⟩
    · exact False.elim (hne' heq)
    · change zdStepH hs (unpair β).1 (unpair β).2 (stageTop (zdStepH hs) (unpair β).1)
        (restrictTop (unpair β).1 z) (restrictTop (unpair β).1 (g k)) = b at hdec
      revert hdec hne'
      generalize (unpair β).1 = α' at hαeq
      generalize (unpair β).2 = γ' at hγeq
      subst hαeq; subst hγeq
      intro hne' hdec
      change (if restrictTop α' (g k) = restrictTop α' z then false
        else decide (zdFirstDiff α' (stageTop (zdStepH hs) α')
          (restrictTop α' z) (restrictTop α' (g k)) ∈ zdFamily hs γ)) = b at hdec
      rw [ite_eq_right hne'] at hdec
      simpa only [γ, zdFamily, Equiv.symm_apply_apply, nSeq, p, q] using hdec
  cases hb : b with
  | true =>
    have hsub : range nSeq \ splittingFamily hs ξ ⊆ nSeq '' Iio K := by
      rintro _ ⟨⟨k, rfl⟩, hnot⟩
      refine ⟨k, ?_, rfl⟩
      by_contra hge
      have hdec := hev_dec k (not_lt.1 hge)
      rw [hb, decide_eq_true_eq] at hdec
      exact hnot hdec
    exact hξsplit.2 (((Set.finite_lt_nat K).image nSeq).subset hsub)
  | false =>
    have hsub : range nSeq ∩ splittingFamily hs ξ ⊆ nSeq '' Iio K := by
      rintro _ ⟨⟨k, rfl⟩, hmem⟩
      refine ⟨k, ?_, rfl⟩
      by_contra hge
      have hdec := hev_dec k (not_lt.1 hge)
      rw [hb, decide_eq_false_iff_not] at hdec
      exact hdec hmem
    exact hξsplit.1 (((Set.finite_lt_nat K).image nSeq).subset hsub)

/-! ### Part 5: Connected step (`Fedorchuk77Conn`) -/

/-- Every point of a compact Hausdorff first-countable space is the exact zero set of a continuous
function into `unitInterval`. -/
private theorem exists_continuous_zero_iff_eq {Z : Type} [TopologicalSpace Z]
    [CompactSpace Z] [T2Space Z] [FirstCountableTopology Z] (p : Z) :
    ∃ d : Z → unitInterval, Continuous d ∧ ∀ q : Z, d q = 0 ↔ q = p := by
  obtain ⟨B, hB⟩ := exists_antitone_basis (𝓝 p)
  have hury : ∀ n : ℕ, ∃ f : Z → ℝ, Continuous f ∧ f p = 0 ∧
      (∀ q ∉ interior (B n), f q = 1) ∧ ∀ q, f q ∈ Icc (0 : ℝ) 1 := by
    intro n
    have hp : p ∈ interior (B n) := mem_interior_iff_mem_nhds.2 (hB.mem n)
    have hdisj : Disjoint ({p} : Set Z) (interior (B n))ᶜ := by
      rw [disjoint_singleton_left]
      exact not_not.2 hp
    obtain ⟨f, hf0, hf1, hfb⟩ := exists_continuous_zero_one_of_isClosed
      isClosed_singleton isOpen_interior.isClosed_compl hdisj
    exact ⟨f, f.continuous, hf0 rfl, fun q hq ↦ hf1 hq, hfb⟩
  choose f hf_cont hf0 hf1 hfb using hury
  have hgeom : Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1)) := by
    have h := summable_geometric_two
    have : (fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1)) = fun n ↦ (1 / 2 : ℝ) * (1 / 2 : ℝ) ^ n := by
      funext n; rw [pow_succ']
    rw [this]
    exact h.mul_left _
  have hsum_one : ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1) = 1 := by
    have h : (fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1)) = fun n ↦ (1 / 2 : ℝ) * (1 / 2 : ℝ) ^ n := by
      funext n; rw [pow_succ']
    rw [h, tsum_mul_left, tsum_geometric_two]
    norm_num
  let g : Z → ℝ := fun q ↦ ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1) * f n q
  have hg_cont : Continuous g := by
    refine continuous_tsum (fun n ↦ continuous_const.mul (hf_cont n)) hgeom fun n q ↦ ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (hfb n q).1)]
    exact mul_le_of_le_one_right (by positivity) (hfb n q).2
  have hg_mem : ∀ q : Z, g q ∈ Icc (0 : ℝ) 1 := by
    intro q
    constructor
    · exact tsum_nonneg fun n ↦ mul_nonneg (by positivity) (hfb n q).1
    · rw [← hsum_one]
      have hsumm : Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1) * f n q) :=
        Summable.of_norm_bounded hgeom fun n ↦ by
          rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (hfb n q).1)]
          exact mul_le_of_le_one_right (by positivity) (hfb n q).2
      exact hsumm.tsum_le_tsum (fun n ↦ mul_le_of_le_one_right (by positivity) (hfb n q).2) hgeom
  refine ⟨fun q ↦ ⟨g q, hg_mem q⟩, hg_cont.subtype_mk hg_mem, fun q ↦ ?_⟩
  constructor
  · intro hzero
    have hg0 : g q = 0 := congrArg Subtype.val hzero
    by_contra hqp
    have hpq : p ≠ q := Ne.symm hqp
    obtain ⟨n, hn⟩ := hB.mem_iff.1 (isClosed_singleton.isOpen_compl.mem_nhds hpq)
    have hq_not : q ∉ interior (B n) := fun hq ↦ hn (interior_subset hq) rfl
    have hsumm : Summable (fun k : ℕ ↦ (1 / 2 : ℝ) ^ (k + 1) * f k q) :=
      Summable.of_norm_bounded hgeom fun k ↦ by
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (hfb k q).1)]
        exact mul_le_of_le_one_right (by positivity) (hfb k q).2
    have hle : (1 / 2 : ℝ) ^ (n + 1) * f n q ≤ g q :=
      hsumm.le_tsum n fun k _ ↦ mul_nonneg (by positivity) (hfb k q).1
    rw [hf1 n q hq_not, mul_one, hg0] at hle
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (n + 1) := by positivity
    linarith
  · intro hqp
    rw [hqp]
    apply Subtype.ext
    change g p = 0
    simp only [one_div, inv_pow, hf0, mul_zero, tsum_zero, g]

/-- Continuous piecewise-linear interpolation of `c : ℤ → ℝ` across unit intervals `[k, k + 1]`. -/
private def pwLinear (c : ℤ → ℝ) (x : ℝ) : ℝ :=
  (1 - (x - (⌊x⌋ : ℝ))) * c ⌊x⌋ + (x - (⌊x⌋ : ℝ)) * c (⌊x⌋ + 1)

private theorem pwLinear_continuous (c : ℤ → ℝ) : Continuous (pwLinear c) := by
  rw [continuous_iff_continuousAt]
  intro x₀
  by_cases hint : x₀ = (⌊x₀⌋ : ℝ)
  · set k : ℤ := ⌊x₀⌋
    have hval : pwLinear c x₀ = c k := by
      unfold pwLinear
      rw [hint, Int.floor_intCast]
      ring
    rw [Metric.continuousAt_iff]
    intro ε hε
    let M : ℝ := |c (k + 1) - c k| + |c (k - 1) - c k| + 1
    have hMpos : 0 < M := by positivity
    refine ⟨min (1 / 2) (ε / M), lt_min (by norm_num) (div_pos hε hMpos), fun x hx ↦ ?_⟩
    rw [Real.dist_eq] at hx ⊢
    rw [hval]
    have hx1 : |x - (k : ℝ)| < 1 / 2 := lt_of_lt_of_le (hint ▸ hx) (min_le_left _ _)
    have hx2 : |x - (k : ℝ)| < ε / M := lt_of_lt_of_le (hint ▸ hx) (min_le_right _ _)
    by_cases hkx : (k : ℝ) ≤ x
    · have hlt : x < (k : ℝ) + 1 := by
        have := (abs_lt.1 hx1).2
        linarith
      have hfl : ⌊x⌋ = k := Int.floor_eq_iff.2 ⟨hkx, hlt⟩
      have hdiff : pwLinear c x - c k = (x - (k : ℝ)) * (c (k + 1) - c k) := by
        simp only [pwLinear, hfl]; ring
      rw [hdiff, abs_mul]
      have hleM : |c (k + 1) - c k| ≤ M := by
        dsimp only [M]
        have : 0 ≤ |c (k - 1) - c k| := abs_nonneg _
        linarith
      calc |x - (k : ℝ)| * |c (k + 1) - c k|
          ≤ |x - (k : ℝ)| * M := mul_le_mul_of_nonneg_left hleM (abs_nonneg _)
        _ < (ε / M) * M := mul_lt_mul_of_pos_right hx2 hMpos
        _ = ε := div_mul_cancel₀ ε hMpos.ne'
    · push Not at hkx
      have hge : ((k - 1 : ℤ) : ℝ) ≤ x := by
        push_cast
        have := (abs_lt.1 hx1).1
        linarith
      have hlt : x < ((k - 1 : ℤ) : ℝ) + 1 := by push_cast; linarith
      have hfl : ⌊x⌋ = k - 1 := Int.floor_eq_iff.2 ⟨hge, hlt⟩
      have hdiff : pwLinear c x - c k = ((k : ℝ) - x) * (c (k - 1) - c k) := by
        simp only [pwLinear, hfl, sub_add_cancel]
        push_cast
        ring
      rw [hdiff, abs_mul, abs_sub_comm]
      have hleM : |c (k - 1) - c k| ≤ M := by
        dsimp only [M]
        have : 0 ≤ |c (k + 1) - c k| := abs_nonneg _
        linarith
      calc |x - (k : ℝ)| * |c (k - 1) - c k|
          ≤ |x - (k : ℝ)| * M := mul_le_mul_of_nonneg_left hleM (abs_nonneg _)
        _ < (ε / M) * M := mul_lt_mul_of_pos_right hx2 hMpos
        _ = ε := div_mul_cancel₀ ε hMpos.ne'
  · set k : ℤ := ⌊x₀⌋
    have hgt : (k : ℝ) < x₀ := lt_of_le_of_ne (Int.floor_le x₀) (Ne.symm hint)
    have hlt : x₀ < (k : ℝ) + 1 := Int.lt_floor_add_one x₀
    let U : Set ℝ := Ioo (k : ℝ) ((k : ℝ) + 1)
    have hUo : IsOpen U := isOpen_Ioo
    have hxU : x₀ ∈ U := ⟨hgt, hlt⟩
    have hlin : ContinuousAt
        (fun x : ℝ ↦ (1 - (x - (k : ℝ))) * c k + (x - (k : ℝ)) * c (k + 1)) x₀ := by fun_prop
    refine hlin.congr (Filter.eventuallyEq_iff_exists_mem.2 ⟨U, hUo.mem_nhds hxU, fun x hx ↦ ?_⟩)
    have hfl : ⌊x⌋ = k := Int.floor_eq_iff.2 ⟨hx.1.le, hx.2⟩
    simp only [pwLinear, hfl]

private theorem pwLinear_mem_Icc {c : ℤ → ℝ} (hc : ∀ k, c k ∈ Icc (0 : ℝ) 1) (x : ℝ) :
    pwLinear c x ∈ Icc (0 : ℝ) 1 := by
  unfold pwLinear
  set r : ℝ := x - (⌊x⌋ : ℝ)
  have hr0 : 0 ≤ r := sub_nonneg.2 (Int.floor_le x)
  have hr1 : r ≤ 1 := by
    have := Int.lt_floor_add_one x
    linarith
  have h1 := hc ⌊x⌋
  have h2 := hc (⌊x⌋ + 1)
  constructor
  · exact add_nonneg (mul_nonneg (by linarith) h1.1) (mul_nonneg hr0 h2.1)
  · calc (1 - r) * c ⌊x⌋ + r * c (⌊x⌋ + 1)
        ≤ (1 - r) * 1 + r * 1 := add_le_add
          (mul_le_mul_of_nonneg_left h1.2 (by linarith))
          (mul_le_mul_of_nonneg_left h2.2 hr0)
      _ = 1 := by ring

/-- Oscillating map `ℝ → unitInterval` controlled by a set `A ⊆ ℕ` and parity shift `shift : Bool`,
continuous on `(0, ∞)` and taking constant `0/1` values on `[2*n, 2*n + 1)` of `1/t - 1 (+ 1)`. -/
private def oscCoeff (A : Set ℕ) (k : ℤ) : ℝ := by
  classical
  exact if 0 ≤ k ∧ (k.toNat / 2) ∈ A then 1 else 0

private theorem oscCoeff_mem_Icc (A : Set ℕ) (k : ℤ) : oscCoeff A k ∈ Icc (0 : ℝ) 1 := by
  classical
  unfold oscCoeff
  split_ifs <;> norm_num

private def oscVal (A : Set ℕ) (shift : Bool) (t : ℝ) : unitInterval :=
  ⟨pwLinear (oscCoeff A) (1 / t - 1 + if shift then 1 else 0),
    pwLinear_mem_Icc (oscCoeff_mem_Icc A) _⟩

private theorem oscVal_continuousAt (A : Set ℕ) (shift : Bool) {t : ℝ} (ht : 0 < t) :
    ContinuousAt (oscVal A shift) t := by
  rw [ContinuousAt, tendsto_subtype_rng]
  have hu : ContinuousAt (fun s : ℝ ↦ 1 / s - 1 + if shift then 1 else 0) t :=
    ((continuousAt_const.div continuousAt_id ht.ne').sub continuousAt_const).add continuousAt_const
  exact (pwLinear_continuous (oscCoeff A)).continuousAt.comp hu

private theorem oscVal_eq_of_even_floor (A : Set ℕ) (shift : Bool) {t : ℝ} {n : ℕ}
    (hfl : ⌊1 / t - 1 + if shift then 1 else 0⌋ = (2 * n : ℤ)) :
    oscVal A shift t = by classical exact if n ∈ A then 1 else 0 := by
  classical
  apply Subtype.ext
  change pwLinear (oscCoeff A) _ = _
  unfold pwLinear
  rw [hfl]
  have h1 : oscCoeff A (2 * (n : ℤ)) = if n ∈ A then 1 else 0 := by
    unfold oscCoeff
    have hnonneg : (0 : ℤ) ≤ 2 * (n : ℤ) := by omega
    have htoNat : (2 * (n : ℤ)).toNat / 2 = n := by omega
    simp only [hnonneg, htoNat, true_and]
  have h2 : oscCoeff A (2 * (n : ℤ) + 1) = if n ∈ A then 1 else 0 := by
    unfold oscCoeff
    have hnonneg : (0 : ℤ) ≤ 2 * (n : ℤ) + 1 := by omega
    have htoNat : (2 * (n : ℤ) + 1).toNat / 2 = n := by omega
    simp only [hnonneg, htoNat, true_and]
  rw [h1, h2]
  by_cases hn : n ∈ A
  · rw [ite_eq_left hn, ite_eq_left hn]
    change (1 - _) * 1 + _ * 1 = (1 : ℝ)
    ring
  · rw [ite_eq_right hn, ite_eq_right hn]
    change (1 - _) * 0 + _ * 0 = (0 : ℝ)
    ring

/-- Equivalence tagging `(OmegaOne × Bool) ⊕ Unit` inside `OmegaOne`. -/
private def eTagConn : (OmegaOne × Bool) ⊕ Unit ≃ OmegaOne := by
  have h : #((OmegaOne × Bool) ⊕ Unit) = #OmegaOne := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mk_bool, Cardinal.mk_punit, mk_omegaOne]
    have h2 : (2 : Cardinal.{0}) ≤ Cardinal.aleph.{0} 1 :=
      (by norm_num : (2 : Cardinal.{0}) ≤ ℵ₀).trans Cardinal.aleph0_lt_aleph_one.le
    rw [Cardinal.mul_eq_left Cardinal.aleph0_lt_aleph_one.le h2 (by norm_num),
      Cardinal.add_eq_left Cardinal.aleph0_lt_aleph_one.le
        (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_lt_aleph_one.le)]
  exact (Cardinal.eq.1 h).some

/-- Chosen continuous function `d_p : Carrier α → unitInterval` with `d_p q = 0 ↔ q = p`
whenever `τ` is compact, `T₂`, and first countable. -/
private def connDist (α : OmegaOne) (τ : TopologicalSpace (Carrier unitInterval unitInterval α))
    (p : Carrier unitInterval unitInterval α) :
    Carrier unitInterval unitInterval α → unitInterval := by
  classical
  exact if h : @CompactSpace _ τ ∧ @T2Space _ τ ∧ @FirstCountableTopology _ τ then
    @Classical.choose _ _ (@exists_continuous_zero_iff_eq _ τ h.1 h.2.1 h.2.2 p)
  else
    fun _ ↦ 0

private theorem connDist_spec (α : OmegaOne)
    (τ : TopologicalSpace (Carrier unitInterval unitInterval α))
    (hK : @CompactSpace _ τ) (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ)
    (p : Carrier unitInterval unitInterval α) :
    @Continuous _ _ τ _ (connDist α τ p) ∧ ∀ q, connDist α τ p q = 0 ↔ q = p := by
  classical
  have hgood : @CompactSpace _ τ ∧ @T2Space _ τ ∧ @FirstCountableTopology _ τ := ⟨hK, hT2, hFC⟩
  unfold connDist
  rw [dite_eq_left hgood]
  exact @Classical.choose_spec _ _ (@exists_continuous_zero_iff_eq _ τ hK hT2 hFC p)

/-- Step rule `h_β` for the connected Fedorchuk-77 inverse system. -/
def connStepH (hs : splittingNumber = Cardinal.aleph 1) :
    StepRule unitInterval unitInterval := by
  classical
  exact fun α γ τ p q ↦
    match eTagConn.symm γ with
    | Sum.inl (ξ, shift) =>
      if q = p then 0 else oscVal (splittingFamily hs ξ) shift (connDist α τ p q : ℝ)
    | Sum.inr () => 0

private theorem connStepH_continuousAt (hs : splittingNumber = Cardinal.aleph 1)
    (α γ : OmegaOne) (τ : TopologicalSpace (Carrier unitInterval unitInterval α))
    (hK : @CompactSpace _ τ) (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ)
    (p q : Carrier unitInterval unitInterval α) (hqp : q ≠ p) :
    @ContinuousAt _ _ τ _ (connStepH hs α γ τ p) q := by
  classical
  unfold connStepH
  cases htag : eTagConn.symm γ with
  | inr u =>
    exact @continuousAt_const _ _ τ _ q 0
  | inl pair_ξ =>
    rcases pair_ξ with ⟨ξ, shift⟩
    obtain ⟨hd_cont, hd_zero⟩ := connDist_spec α τ hK hT2 hFC p
    have hd_pos : (0 : ℝ) < (connDist α τ p q : ℝ) := by
      have hne0 : connDist α τ p q ≠ 0 := fun h ↦ hqp ((hd_zero q).1 h)
      have hne0' : (connDist α τ p q : ℝ) ≠ 0 := fun h ↦ hne0 (Subtype.ext h)
      exact lt_of_le_of_ne (connDist α τ p q).property.1 hne0'.symm
    have hd_real : @Continuous _ _ τ _ (fun q' ↦ (connDist α τ p q' : ℝ)) :=
      continuous_subtypeVal.comp hd_cont
    have hcomp : @ContinuousAt _ _ τ _
        (fun q' ↦ oscVal (splittingFamily hs ξ) shift (connDist α τ p q' : ℝ)) q :=
      continuousAt_comp_top τ (oscVal_continuousAt (splittingFamily hs ξ) shift hd_pos) hd_real
    have hnhd : ({p}ᶜ : Set (Carrier unitInterval unitInterval α)) ∈ @nhds _ τ q :=
      @IsOpen.mem_nhds _ τ q _
        (@IsClosed.isOpen_compl _ τ _ (@isClosed_singleton _ τ (@T2Space.t1Space _ τ hT2) p)) hqp
    refine hcomp.congr (Filter.eventuallyEq_iff_exists_mem.2 ⟨{p}ᶜ, hnhd, fun q' hq' ↦ ?_⟩)
    exact (ite_eq_right hq').symm

/-- Master transfinite induction establishing compactness, `T₂`, first countability,
preconnectedness, and continuity of restrictions at every stage `β : OmegaOne` for `connStepH`. -/
private theorem connStage_invariants (hs : splittingNumber = Cardinal.aleph 1) :
    ∀ β : OmegaOne,
      @CompactSpace _ (stageTop (connStepH hs) β) ∧
      @T2Space _ (stageTop (connStepH hs) β) ∧
      @FirstCountableTopology _ (stageTop (connStepH hs) β) ∧
      @PreconnectedSpace _ (stageTop (connStepH hs) β) ∧
      (∀ α (h : α ≤ β),
        @Continuous _ _ (stageTop (connStepH hs) β) (stageTop (connStepH hs) α) (restrict h)) := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    by_cases hbot : β = ⊥
    · subst hbot
      rw [stageTop_bot]
      let : TopologicalSpace (Carrier unitInterval unitInterval ⊥) :=
        @instTopologicalSpaceProd unitInterval (Iio (⊥ : OmegaOne) → unitInterval) _
          Pi.topologicalSpace
      have : Countable (Iio (⊥ : OmegaOne)) := (OmegaOne.countable_Iio ⊥).to_subtype
      refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, fun α hle ↦ ?_⟩
      have hα : α = ⊥ := le_bot_iff.1 hle
      subst hα
      rw [stageTop_bot]
      exact continuous_id
    · by_cases hsucc : ∃ δ : OmegaOne, β = Order.succ δ
      · rcases hsucc with ⟨δ, rfl⟩
        have hδ := ih δ (Order.lt_succ δ)
        have hα := ih (unpair δ).1 (lt_of_le_of_lt (unpair_fst_le δ) (Order.lt_succ δ))
        rcases hδ with ⟨hKδ, hT2δ, hFCδ, hPreδ, hcontδ⟩
        rcases hα with ⟨hKα, hT2α, hFCα, -, -⟩
        have hh : ∀ p q, q ≠ p →
            @ContinuousAt _ _ (stageTop (connStepH hs) (unpair δ).1) _
              (connStepH hs (unpair δ).1 (unpair δ).2 (stageTop (connStepH hs) (unpair δ).1) p) q :=
          connStepH_continuousAt hs (unpair δ).1 (unpair δ).2 _ hKα hT2α hFCα
        let τres := @resTop (Carrier unitInterval unitInterval (unpair δ).1) unitInterval
          (stageTop (connStepH hs) (unpair δ).1) _
          (connStepH hs (unpair δ).1 (unpair δ).2 (stageTop (connStepH hs) (unpair δ).1))
        have hKres : @CompactSpace _ τres := @compactSpace_resTop _ unitInterval
          (stageTop (connStepH hs) (unpair δ).1) _ hKα hT2α inferInstance _ hh
        have hT2res : @T2Space _ τres := @t2Space_resTop _ unitInterval
          (stageTop (connStepH hs) (unpair δ).1) _ hT2α inferInstance _
        have hFCres : @FirstCountableTopology _ τres := @firstCountable_resTop _ unitInterval
          (stageTop (connStepH hs) (unpair δ).1) _ hT2α hFCα inferInstance _ hh
        have hemb := stage_succ_isClosedEmbedding hT2α (hcontδ (unpair δ).1 (unpair_fst_le δ))
          (connStepH hs (unpair δ).1 (unpair δ).2 (stageTop (connStepH hs) (unpair δ).1))
        rw [← stageTop_succ] at hemb
        obtain ⟨hKsucc, hT2succ, hFCsucc, hcont_step⟩ :=
          closedEmbedding_prod_invariants (stageTop (connStepH hs) (Order.succ δ))
            (stageTop (connStepH hs) δ) τres hKδ hKres hT2δ hT2res hFCδ hFCres hemb
        have hPresucc : @PreconnectedSpace _ (stageTop (connStepH hs) (Order.succ δ)) := by
          refine @preconnectedSpace_of_isClosedMap_surjective_preconnected_fibers
            _ _ (stageTop (connStepH hs) (Order.succ δ)) (stageTop (connStepH hs) δ) hPreδ
            _
            (@Continuous.isClosedMap _ _ (stageTop (connStepH hs) (Order.succ δ))
              (stageTop (connStepH hs) δ) hKsucc hT2δ _ hcont_step)
            (restrict_surjective (Order.le_succ δ)) fun u ↦ ?_
          have hfib := stage_succ_fiber_isPreconnected
            (τδ := stageTop (connStepH hs) δ)
            (τα := stageTop (connStepH hs) (unpair δ).1)
            (@T2Space.t1Space _ (stageTop (connStepH hs) (unpair δ).1) hT2α) hh u
          rwa [← stageTop_succ] at hfib
        refine ⟨hKsucc, hT2succ, hFCsucc, hPresucc, fun α hle ↦ ?_⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact @continuous_id _ (stageTop (connStepH hs) (Order.succ δ))
        · exact continuous_comp_top (stageTop (connStepH hs) (Order.succ δ))
            (stageTop (connStepH hs) δ) (stageTop (connStepH hs) α)
            (hcontδ α (Order.le_of_lt_succ hlt)) hcont_step
      · have hlim : ∀ α < β, Order.succ α < β := fun α hα ↦
          lt_of_le_of_ne (Order.succ_le_of_lt hα) (fun heq ↦ hsucc ⟨α, heq.symm⟩)
        have hemb := stage_limit_isClosedEmbedding hbot hlim
          (fun α : Iio β ↦ stageTop (connStepH hs) α.val)
          (fun α ↦ (ih α.val α.property).2.1)
          (fun α γ h ↦ (ih γ.val γ.property).2.2.2.2 α.val h)
        rw [← stageTop_limit (connStepH hs) hbot hlim] at hemb
        let : ∀ α : Iio β, TopologicalSpace (Carrier unitInterval unitInterval α.val) :=
          fun α ↦ stageTop (connStepH hs) α.val
        have : ∀ α : Iio β, CompactSpace (Carrier unitInterval unitInterval α.val) :=
          fun α ↦ (ih α.val α.property).1
        have : ∀ α : Iio β, T2Space (Carrier unitInterval unitInterval α.val) :=
          fun α ↦ (ih α.val α.property).2.1
        have : ∀ α : Iio β, FirstCountableTopology (Carrier unitInterval unitInterval α.val) :=
          fun α ↦ (ih α.val α.property).2.2.1
        have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
        let : TopologicalSpace (Carrier unitInterval unitInterval β) :=
          stageTop (connStepH hs) β
        have hKlim : CompactSpace (Carrier unitInterval unitInterval β) := hemb.compactSpace
        have hPrelim : PreconnectedSpace (Carrier unitInterval unitInterval β) := by
          have : Nonempty (Iio β) := ⟨⟨⊥, bot_lt_iff_ne_bot.2 hbot⟩⟩
          have h := preconnectedSpace_of_directed_iInf
            (fun α : Iio β ↦ stageTop (connStepH hs) α.val)
            (fun α : Iio β ↦ restrict (X₀ := unitInterval) (F := unitInterval) α.property.le)
            (by rw [← stageTop_limit (connStepH hs) hbot hlim]; exact hKlim)
            (fun α ↦ (ih α.val α.property).2.1)
            (fun α ↦ (ih α.val α.property).2.2.2.1)
            (fun α ↦ restrict_surjective α.property.le)
            (fun α γ hle ↦ ⟨restrict hle, (ih γ.val γ.property).2.2.2.2 α.val hle, rfl⟩)
          rwa [← stageTop_limit (connStepH hs) hbot hlim] at h
        refine ⟨hKlim, hemb.isEmbedding.t2Space,
          hemb.isEmbedding.firstCountableTopology, hPrelim, fun α hle ↦ ?_⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact continuous_id
        · exact (continuous_apply (⟨α, hlt⟩ : Iio β)).comp hemb.continuous

private theorem connTop_isClosedEmbedding (hs : splittingNumber = Cardinal.aleph 1) :
    @IsClosedEmbedding (unitInterval × (OmegaOne → unitInterval))
      (∀ α : OmegaOne, Carrier unitInterval unitInterval α)
      (topTop (connStepH hs))
      (@Pi.topologicalSpace OmegaOne (fun α ↦ Carrier unitInterval unitInterval α)
        (fun α ↦ stageTop (connStepH hs) α))
      (fun x α ↦ restrictTop α x) :=
  topTop_isClosedEmbedding
    (fun α ↦ stageTop (connStepH hs) α)
    (fun α ↦ (connStage_invariants hs α).2.1)
    (fun α γ h ↦ (connStage_invariants hs γ).2.2.2.2 α h)

private theorem connTop_compactSpace (hs : splittingNumber = Cardinal.aleph 1) :
    @CompactSpace (unitInterval × (OmegaOne → unitInterval)) (topTop (connStepH hs)) :=
  closedEmbedding_pi_compact (topTop (connStepH hs))
    (fun α ↦ stageTop (connStepH hs) α)
    (fun α ↦ (connStage_invariants hs α).1)
    (connTop_isClosedEmbedding hs)

private theorem connTop_t2Space (hs : splittingNumber = Cardinal.aleph 1) :
    @T2Space (unitInterval × (OmegaOne → unitInterval)) (topTop (connStepH hs)) :=
  closedEmbedding_pi_t2 (topTop (connStepH hs))
    (fun α ↦ stageTop (connStepH hs) α)
    (fun α ↦ (connStage_invariants hs α).2.1)
    (connTop_isClosedEmbedding hs)

private theorem connTop_preconnectedSpace (hs : splittingNumber = Cardinal.aleph 1) :
    @PreconnectedSpace (unitInterval × (OmegaOne → unitInterval)) (topTop (connStepH hs)) :=
  preconnectedSpace_of_directed_iInf
    (fun α : OmegaOne ↦ stageTop (connStepH hs) α)
    (fun α : OmegaOne ↦ restrictTop (X₀ := unitInterval) (F := unitInterval) α)
    (connTop_compactSpace hs)
    (fun α ↦ (connStage_invariants hs α).2.1)
    (fun α ↦ (connStage_invariants hs α).2.2.2.1)
    (fun α ↦ restrictTop_surjective α)
    (fun α γ hle ↦ ⟨restrict hle, (connStage_invariants hs γ).2.2.2.2 α hle, rfl⟩)

private theorem connTop_continuous_toResTop (hs : splittingNumber = Cardinal.aleph 1)
    (β : OmegaOne) :
    @Continuous _ _ (topTop (connStepH hs))
      (@resTop (Carrier unitInterval unitInterval (unpair β).1) unitInterval
        (stageTop (connStepH hs) (unpair β).1) _
        (connStepH hs (unpair β).1 (unpair β).2 (stageTop (connStepH hs) (unpair β).1)))
      (toResTop β) := by
  have h1 : @Continuous _ _ (topTop (connStepH hs)) (stageTop (connStepH hs) (Order.succ β))
      (restrictTop (Order.succ β)) :=
    continuous_iff_le_induced.2 (iInf_le _ (Order.succ β))
  have h2 : @Continuous _ _ (stageTop (connStepH hs) (Order.succ β))
      (@resTop (Carrier unitInterval unitInterval (unpair β).1) unitInterval
        (stageTop (connStepH hs) (unpair β).1) _
        (connStepH hs (unpair β).1 (unpair β).2 (stageTop (connStepH hs) (unpair β).1)))
      (toRes β) := by
    rw [continuous_iff_le_induced, stageTop_succ]
    exact inf_le_right
  exact continuous_comp_top (topTop (connStepH hs)) (stageTop (connStepH hs) (Order.succ β)) _ h2 h1

private theorem connTop_not_hasNontrivialConvergentSequence
    (hs : splittingNumber = Cardinal.aleph 1) :
    ¬@HasNontrivialConvergentSequence (unitInterval × (OmegaOne → unitInterval))
      (topTop (connStepH hs)) := by
  classical
  rintro ⟨⟨f, z, hinj, htend⟩⟩
  obtain ⟨g, α, hne, hg_tend⟩ := exists_stage_ne_of_injective_tendsto (connStepH hs) hinj htend
  have hinv := connStage_invariants hs α
  rcases hinv with ⟨hKα, hT2α, hFCα, -, -⟩
  let p := restrictTop α z
  let q : ℕ → Carrier unitInterval unitInterval α := fun k ↦ restrictTop α (g k)
  have hq_tend : @Tendsto ℕ _ q atTop (@nhds _ (stageTop (connStepH hs) α) p) := by
    have hcont : @Continuous _ _ (topTop (connStepH hs)) (stageTop (connStepH hs) α)
        (restrictTop α) := continuous_iff_le_induced.2 (iInf_le _ α)
    exact tendsto_comp_top (topTop (connStepH hs)) (stageTop (connStepH hs) α) hcont hg_tend
  obtain ⟨hd_cont, hd_zero⟩ := connDist_spec α (stageTop (connStepH hs) α) hKα hT2α hFCα p
  let d : ℕ → ℝ := fun k ↦ (connDist α (stageTop (connStepH hs) α) p (q k) : ℝ)
  have hd_pos : ∀ k, 0 < d k := fun k ↦ by
    have hne0 : connDist α (stageTop (connStepH hs) α) p (q k) ≠ 0 :=
      fun h ↦ hne k ((hd_zero (q k)).1 h)
    exact lt_of_le_of_ne (connDist α (stageTop (connStepH hs) α) p (q k)).property.1
      (fun h ↦ hne0 (Subtype.ext h.symm))
  have hd_le1 : ∀ k, d k ≤ 1 := fun k ↦ (connDist α (stageTop (connStepH hs) α) p (q k)).property.2
  have hd_tend : Tendsto d atTop (𝓝 (0 : ℝ)) := by
    have h0 : (connDist α (stageTop (connStepH hs) α) p p : ℝ) = 0 := by
      rw [(hd_zero p).2 rfl]; rfl
    rw [← h0]
    have hd_real : @Continuous _ _ (stageTop (connStepH hs) α) _
        (fun x ↦ (connDist α (stageTop (connStepH hs) α) p x : ℝ)) :=
      continuous_comp_top (stageTop (connStepH hs) α) inferInstance inferInstance
        continuous_subtypeVal hd_cont
    exact tendsto_comp_top (stageTop (connStepH hs) α) inferInstance hd_real hq_tend
  let u : ℕ → ℝ := fun k ↦ 1 / d k - 1
  have hu_nonneg : ∀ k, 0 ≤ u k := fun k ↦ by
    dsimp only [u]
    have h1 : 1 ≤ 1 / d k := (one_le_div (hd_pos k)).2 (hd_le1 k)
    linarith
  have hu_top : Tendsto u atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro M
    let ε : ℝ := 1 / (max M 0 + 2)
    have hε : 0 < ε := by positivity
    obtain ⟨K, hK⟩ := eventually_atTop.1
      (hd_tend.eventually (Metric.ball_mem_nhds (0 : ℝ) hε))
    refine ⟨K, fun k hk ↦ ?_⟩
    have hball : |d k| < ε := by
      simpa only [Metric.mem_ball, Real.dist_eq, sub_zero] using hK k hk
    have hdk_lt : d k < ε := by rwa [abs_of_pos (hd_pos k)] at hball
    have hinv : max M 0 + 2 < 1 / d k := by
      rw [lt_div_iff₀ (hd_pos k)]
      have hmul : (max M 0 + 2) * d k < (max M 0 + 2) * ε :=
        mul_lt_mul_of_pos_left hdk_lt (by positivity)
      have hcancel : (max M 0 + 2) * ε = 1 := by
        dsimp only [ε]
        exact mul_one_div_cancel (by positivity)
      linarith
    have hMle : M ≤ max M 0 := le_max_left M 0
    dsimp only [u]
    linarith
  let m : ℕ → ℕ := fun k ↦ ⌊u k⌋₊
  have hm_top : Tendsto m atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro N
    obtain ⟨K, hK⟩ := tendsto_atTop_atTop.1 hu_top (N : ℝ)
    refine ⟨K, fun k hk ↦ Nat.le_floor (hK k hk)⟩
  have hparity : ∃ shift : Bool,
      ({k : ℕ | Even (m k + if shift then 1 else 0)}).Infinite := by
    by_cases he : ({k : ℕ | Even (m k)}).Infinite
    · exact ⟨false, by simpa using he⟩
    · refine ⟨true, ?_⟩
      have hfin : ({k : ℕ | Even (m k)}).Finite := Set.not_infinite.1 he
      refine (Set.infinite_univ.sdiff hfin).mono fun k hk ↦ ?_
      have hodd : Odd (m k) := Nat.not_even_iff_odd.1 hk.2
      simpa only [↓reduceIte, mem_ofPred_eq] using hodd.add_one
  obtain ⟨shift, hpar_inf⟩ := hparity
  let idxSeq : ℕ → ℕ := fun k ↦ (m k + if shift then 1 else 0) / 2
  let A : Set ℕ := idxSeq '' {k : ℕ | Even (m k + if shift then 1 else 0)}
  have hAinf : A.Infinite := by
    intro hfin
    obtain ⟨M, hM⟩ := hfin.bddAbove
    obtain ⟨K, hK⟩ := tendsto_atTop_atTop.1 hm_top (2 * M + 2)
    have hsub : {k : ℕ | Even (m k + if shift then 1 else 0)} ⊆ Iio K := by
      intro k hk
      by_contra hge
      have hm_ge : 2 * M + 2 ≤ m k := hK k (not_lt.1 hge)
      have hidx_le : idxSeq k ≤ M := hM ⟨k, hk, rfl⟩
      dsimp only [idxSeq] at hidx_le
      omega
    exact hpar_inf ((Set.finite_lt_nat K).subset hsub)
  obtain ⟨ξ, hξsplit⟩ := splittingFamily_splits hs hAinf
  let γ : OmegaOne := eTagConn (Sum.inl (ξ, shift))
  let β : OmegaOne := pair (α, γ)
  have hunp : unpair β = (α, γ) := unpair_pair (α, γ)
  have hres_tend := tendsto_comp_top (topTop (connStepH hs))
    (@resTop _ unitInterval (stageTop (connStepH hs) (unpair β).1) _
      (connStepH hs (unpair β).1 (unpair β).2 (stageTop (connStepH hs) (unpair β).1)))
    (connTop_continuous_toResTop hs β) hg_tend
  have hex_avoid : ∃ (c : unitInterval), z.2 β ≠ c ∧ (c = 0 ∨ c = 1) ∧
      (c = 0 → ∀ K : ℕ, ∃ k ≥ K, Even (m k + if shift then 1 else 0) ∧
        idxSeq k ∉ splittingFamily hs ξ) ∧
      (c = 1 → ∀ K : ℕ, ∃ k ≥ K, Even (m k + if shift then 1 else 0) ∧
        idxSeq k ∈ splittingFamily hs ξ) := by
    have hinf_in : ∀ K : ℕ, ∃ k ≥ K, Even (m k + if shift then 1 else 0) ∧
        idxSeq k ∈ splittingFamily hs ξ := by
      intro K
      by_contra hno
      push Not at hno
      have hsub : A ∩ splittingFamily hs ξ ⊆ idxSeq '' Iio K := by
        rintro _ ⟨⟨k, hke, rfl⟩, hkS⟩
        refine ⟨k, ?_, rfl⟩
        by_contra hge
        exact hno k (not_lt.1 hge) hke hkS
      exact hξsplit.1 (((Set.finite_lt_nat K).image idxSeq).subset hsub)
    have hinf_out : ∀ K : ℕ, ∃ k ≥ K, Even (m k + if shift then 1 else 0) ∧
        idxSeq k ∉ splittingFamily hs ξ := by
      intro K
      by_contra hno
      push Not at hno
      have hsub : A \ splittingFamily hs ξ ⊆ idxSeq '' Iio K := by
        rintro _ ⟨⟨k, hke, rfl⟩, hkS⟩
        refine ⟨k, ?_, rfl⟩
        by_contra hge
        exact hkS (hno k (not_lt.1 hge) hke)
      exact hξsplit.2 (((Set.finite_lt_nat K).image idxSeq).subset hsub)
    by_cases hz0 : z.2 β = 0
    · exact ⟨1, by rw [hz0]; exact zero_ne_one, Or.inr rfl,
        fun h ↦ False.elim (one_ne_zero h), fun _ ↦ hinf_in⟩
    · exact ⟨0, hz0, Or.inl rfl,
        fun _ ↦ hinf_out, fun h ↦ False.elim (zero_ne_one h)⟩
  obtain ⟨c, hzc, hc01, hc0, hc1⟩ := hex_avoid
  have hWnhd :
      resNbhd (connStepH hs (unpair β).1 (unpair β).2 (stageTop (connStepH hs) (unpair β).1))
      (restrictTop (unpair β).1 z) Set.univ {c}ᶜ ∈
      @nhds _ (@resTop _ unitInterval (stageTop (connStepH hs) (unpair β).1) _
        (connStepH hs (unpair β).1 (unpair β).2 (stageTop (connStepH hs) (unpair β).1)))
        (toResTop β z) :=
    @resNbhd_mem_nhds _ unitInterval (stageTop (connStepH hs) (unpair β).1) _ _ _ _ _ _
      (@isOpen_univ _ (stageTop (connStepH hs) (unpair β).1)) (mem_univ _)
      isClosed_singleton.isOpen_compl hzc
  obtain ⟨K, hK⟩ := eventually_atTop.1 (hres_tend.eventually hWnhd)
  have heval : ∀ k ≥ K, Even (m k + if shift then 1 else 0) →
      (if idxSeq k ∈ splittingFamily hs ξ then (1 : unitInterval) else 0) ≠ c := by
    intro k hk hke
    have hmem := hK k hk
    have hαeq : (unpair β).1 = α := congrArg Prod.fst hunp
    have hγeq : (unpair β).2 = γ := congrArg Prod.snd hunp
    have hne' : restrictTop (unpair β).1 (g k) ≠ restrictTop (unpair β).1 z := by
      revert hne; intro hne; rw [hαeq]; exact hne k
    rcases hmem with ⟨heq, -⟩ | ⟨-, -, hnotc⟩
    · exact False.elim (hne' heq)
    · change connStepH hs (unpair β).1 (unpair β).2 (stageTop (connStepH hs) (unpair β).1)
        (restrictTop (unpair β).1 z) (restrictTop (unpair β).1 (g k)) ≠ c at hnotc
      revert hnotc hne'
      generalize (unpair β).1 = α' at hαeq
      generalize (unpair β).2 = γ' at hγeq
      subst hαeq; subst hγeq
      intro hne' hnotc
      change (match eTagConn.symm γ with
        | Sum.inl (ξ', shift') =>
          if restrictTop α' (g k) = restrictTop α' z then 0
          else oscVal (splittingFamily hs ξ') shift'
            (connDist α' (stageTop (connStepH hs) α')
              (restrictTop α' z) (restrictTop α' (g k)) : ℝ)
        | Sum.inr () => 0) ≠ c at hnotc
      simp only [γ, Equiv.symm_apply_apply, ite_eq_right hne'] at hnotc
      have hfl : ⌊u k + if shift then 1 else 0⌋ = (2 * idxSeq k : ℤ) := by
        have hnat_fl : ⌊u k⌋ = (m k : ℤ) :=
          Int.floor_eq_iff.2 ⟨Nat.floor_le (hu_nonneg k), Nat.lt_floor_add_one (u k)⟩
        have heven : 2 * idxSeq k = m k + if shift then 1 else 0 := by
          rcases hke with ⟨r, hr⟩
          dsimp only [idxSeq]
          omega
        cases shift with
        | false =>
          simp only [Bool.false_eq_true, ↓reduceIte, add_zero] at heven ⊢
          rw [hnat_fl]
          omega
        | true =>
          simp only [↓reduceIte] at heven ⊢
          rw [show (1 : ℝ) = ((1 : ℤ) : ℝ) by norm_num, Int.floor_add_intCast, hnat_fl]
          omega
      have hosc := oscVal_eq_of_even_floor (splittingFamily hs ξ) shift (t := d k) hfl
      change oscVal (splittingFamily hs ξ) shift (d k) ≠ c at hnotc
      rwa [hosc] at hnotc
  rcases hc01 with rfl | rfl
  · obtain ⟨k, hk, hke, hkout⟩ := hc0 rfl K
    have h := heval k hk hke
    rw [ite_eq_right hkout] at h
    exact h rfl
  · obtain ⟨k, hk, hke, hkin⟩ := hc1 rfl K
    have h := heval k hk hke
    rw [ite_eq_left hkin] at h
    exact h rfl

end Fedorchuk77Internal

/-! ### Part 6: Public spaces and verified properties -/

open Fedorchuk77Internal

/-! #### 1. Zero-dimensional Fedorchuk (1977) space -/

namespace Fedorchuk77Zd

/-- Fedorchuk's 1977 zero-dimensional compact Hausdorff space under `𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠`,
realized in `Type` as `(ℕ → Bool) × (OmegaOne → Bool)` with the `ω₁`-resolution topology. -/
structure Space
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Type where
  /-- Underlying point in `(ℕ → Bool) × (OmegaOne → Bool)`. -/
  toProd : (ℕ → Bool) × (OmegaOne → Bool)

/-- Underlying equivalence between `Space hs h2` and `(ℕ → Bool) × (OmegaOne → Bool)`. -/
private def equivProd
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Space hs h2 ≃ (ℕ → Bool) × (OmegaOne → Bool) where
  toFun := Space.toProd
  invFun := Space.mk
  left_inv := fun ⟨_⟩ ↦ rfl
  right_inv := fun _ ↦ rfl

/-- The `ω₁`-resolution topology on `Fedorchuk77Zd.Space hs h2`. -/
instance instTopologicalSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    TopologicalSpace (Space hs h2) :=
  TopologicalSpace.induced Space.toProd (topTop (zdStepH hs))

/-- `Fedorchuk77Zd.Space hs h2` is compact. -/
instance instCompactSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CompactSpace (Space hs h2) :=
  induced_equiv_compactSpace (topTop (zdStepH hs)) (zdTop_compactSpace hs) (equivProd hs h2)

/-- `Fedorchuk77Zd.Space hs h2` is compact. -/
theorem compactSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CompactSpace (Space hs h2) := instCompactSpace hs h2

/-- `Fedorchuk77Zd.Space hs h2` is Hausdorff. -/
instance instT2Space
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    T2Space (Space hs h2) :=
  induced_equiv_t2Space (topTop (zdStepH hs)) (zdTop_t2Space hs) (equivProd hs h2)

/-- `Fedorchuk77Zd.Space hs h2` is Hausdorff. -/
theorem t2Space
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    T2Space (Space hs h2) := instT2Space hs h2

/-- `Fedorchuk77Zd.Space hs h2` is nonempty. -/
theorem nonempty
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Nonempty (Space hs h2) :=
  ⟨⟨(fun _ ↦ false, fun _ ↦ false)⟩⟩

/-- `Fedorchuk77Zd.Space hs h2` is nontrivial. -/
theorem nontrivial
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Nontrivial (Space hs h2) :=
  ⟨⟨⟨(fun _ ↦ false, fun _ ↦ false)⟩, ⟨(fun _ ↦ true, fun _ ↦ false)⟩, fun h ↦
    Bool.false_ne_true (congrFun (congrArg (fun x : Space hs h2 ↦ x.toProd.1) h) 0)⟩⟩

/-- `Fedorchuk77Zd.Space hs h2` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CardinalityAtMostContinuum (Space hs h2) := by
  change #(Space hs h2) ≤ 𝔠
  have heq : #(Space hs h2) = #((ℕ → Bool) × (OmegaOne → Bool)) :=
    Cardinal.mk_congr (equivProd hs h2)
  rw [heq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_cantor,
    Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool, mk_omegaOne, h2,
    Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]

/-- `Fedorchuk77Zd.Space hs h2` has weight at most `𝔠`. -/
theorem weightAtMostContinuum
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    WeightAtMostContinuum (Space hs h2) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hs h2)

/-- `Fedorchuk77Zd.Space hs h2` is zero-dimensional. -/
theorem zeroDimensionalSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ZeroDimensionalSpace (Space hs h2) :=
  induced_equiv_zeroDimensional (topTop (zdStepH hs)) (zdTop_zeroDimensionalSpace hs)
    (equivProd hs h2)

/-- `Fedorchuk77Zd.Space hs h2` fails the countable chain condition. -/
theorem not_ccc
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬ ∀ S : Set (Set (Space hs h2)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have : Uncountable (ℕ → Bool) := by
    rw [← Cardinal.aleph0_lt_mk_iff, mk_cantor]
    exact Cardinal.aleph0_lt_continuum
  refine induced_equiv_not_ccc (topTop (zdStepH hs)) ?_ (equivProd hs h2)
  refine topTop_not_ccc (zdStepH hs) (eTagZd (Sum.inr (Sum.inr ()))) {true}
    (isOpen_discrete _) true rfl ?_ (zdTop_continuous_toResTop hs)
  intro p q hqp
  simp only [zdStepH, hqp, ↓reduceIte, zdFamily, Equiv.symm_apply_apply, mem_empty_iff_false,
      decide_false, mem_singleton_iff, Bool.false_eq_true, not_false_eq_true]

/-- `Fedorchuk77Zd.Space hs h2` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬HasNontrivialConvergentSequence (Space hs h2) :=
  induced_equiv_not_hasNontrivialConvergentSequence (topTop (zdStepH hs))
    (zdTop_not_hasNontrivialConvergentSequence hs) (equivProd hs h2)

/-- `Fedorchuk77Zd.Space hs h2` contains no copy of `βℕ`. -/
theorem not_containsBetaNat
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬ContainsBetaNat (Space hs h2) := fun hβ ↦
  @CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum (Space hs h2) _ hβ
    (cardinalityAtMostContinuum hs h2)

/-- `Fedorchuk77Zd.Space hs h2` does not have countable tightness. -/
theorem not_countablyTightSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬CountablyTightSpace (Space hs h2) :=
  induced_equiv_not_countablyTightSpace (topTop (zdStepH hs))
    (topTop_not_countablyTightSpace (zdStepH hs)
      (fun α β hle ↦ (zdStage_invariants hs β).2.2.2.2 α hle)
      (zdTop_continuous_toResTop hs))
    (equivProd hs h2)

end Fedorchuk77Zd

/-! #### 2. Separable zero-dimensional Fedorchuk (1977) subspace -/

namespace Fedorchuk77SepZd

/-- Generating sequence inside `Fedorchuk77Zd.Space hs h2` whose first coordinates occupy each
cylinder shell around the all-`false` point of `ℕ → Bool`. -/
def sepSeq
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)
    (n : ℕ) : Fedorchuk77Zd.Space hs h2 :=
  ⟨(fun k ↦ decide (k = n), fun _ ↦ false)⟩

/-- Separable zero-dimensional compact Hausdorff subspace of `Fedorchuk77Zd.Space hs h2` under
`𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠`. -/
structure Space
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Type where
  /-- Underlying point in `Fedorchuk77Zd.Space hs h2`. -/
  val : Fedorchuk77Zd.Space hs h2
  /-- Membership in the closure of the generating sequence. -/
  property : val ∈ closure (range (sepSeq hs h2))

/-- Underlying equivalence between `Space hs h2` and the closed subtype. -/
private def equivSubtype
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Space hs h2 ≃ {x : Fedorchuk77Zd.Space hs h2 // x ∈ closure (range (sepSeq hs h2))} where
  toFun := fun x ↦ ⟨x.val, x.property⟩
  invFun := fun x ↦ ⟨x.val, x.property⟩
  left_inv := fun ⟨_, _⟩ ↦ rfl
  right_inv := fun ⟨_, _⟩ ↦ rfl

/-- Subspace topology on `Fedorchuk77SepZd.Space hs h2`. -/
instance instTopologicalSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    TopologicalSpace (Space hs h2) :=
  TopologicalSpace.induced Space.val (Fedorchuk77Zd.instTopologicalSpace hs h2)

private theorem instTopologicalSpace_eq_induced_equivSubtype
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    instTopologicalSpace hs h2 =
      TopologicalSpace.induced (equivSubtype hs h2) instTopologicalSpaceSubtype := by
  change TopologicalSpace.induced Space.val (Fedorchuk77Zd.instTopologicalSpace hs h2) =
    TopologicalSpace.induced (equivSubtype hs h2)
      (TopologicalSpace.induced Subtype.val (Fedorchuk77Zd.instTopologicalSpace hs h2))
  rw [induced_compose]
  rfl

/-- `Fedorchuk77SepZd.Space hs h2` is compact. -/
instance instCompactSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CompactSpace (Space hs h2) := by
  have hK : CompactSpace {x : Fedorchuk77Zd.Space hs h2 // x ∈ closure (range (sepSeq hs h2))} :=
    isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  rw [instTopologicalSpace_eq_induced_equivSubtype hs h2]
  exact induced_equiv_compactSpace instTopologicalSpaceSubtype hK (equivSubtype hs h2)

/-- `Fedorchuk77SepZd.Space hs h2` is compact. -/
theorem compactSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CompactSpace (Space hs h2) := instCompactSpace hs h2

/-- `Fedorchuk77SepZd.Space hs h2` is Hausdorff. -/
instance instT2Space
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    T2Space (Space hs h2) := by
  rw [instTopologicalSpace_eq_induced_equivSubtype hs h2]
  exact induced_equiv_t2Space instTopologicalSpaceSubtype inferInstance (equivSubtype hs h2)

/-- `Fedorchuk77SepZd.Space hs h2` is Hausdorff. -/
theorem t2Space
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    T2Space (Space hs h2) := instT2Space hs h2

/-- `Fedorchuk77SepZd.Space hs h2` is nonempty. -/
theorem nonempty
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Nonempty (Space hs h2) :=
  ⟨⟨sepSeq hs h2 0, subset_closure ⟨0, rfl⟩⟩⟩

/-- `Fedorchuk77SepZd.Space hs h2` is nontrivial. -/
theorem nontrivial
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Nontrivial (Space hs h2) :=
  ⟨⟨⟨sepSeq hs h2 0, subset_closure ⟨0, rfl⟩⟩, ⟨sepSeq hs h2 1, subset_closure ⟨1, rfl⟩⟩,
    fun h ↦ by
      have hval := congrFun (congrArg (fun x : Space hs h2 ↦ x.val.toProd.1) h) 0
      simp [sepSeq] at hval⟩⟩

/-- `Fedorchuk77SepZd.Space hs h2` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CardinalityAtMostContinuum (Space hs h2) := by
  change #(Space hs h2) ≤ 𝔠
  have hinj : Injective (Space.val (hs := hs) (h2 := h2)) := fun ⟨a, _⟩ ⟨b, _⟩ h ↦ by
    cases h; rfl
  exact (Cardinal.mk_le_of_injective hinj).trans (Fedorchuk77Zd.cardinalityAtMostContinuum hs h2)

/-- `Fedorchuk77SepZd.Space hs h2` has weight at most `𝔠`. -/
theorem weightAtMostContinuum
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    WeightAtMostContinuum (Space hs h2) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hs h2)

/-- `Fedorchuk77SepZd.Space hs h2` is zero-dimensional. -/
theorem zeroDimensionalSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ZeroDimensionalSpace (Space hs h2) := by
  have : ZeroDimensionalSpace (Fedorchuk77Zd.Space hs h2) :=
    Fedorchuk77Zd.zeroDimensionalSpace hs h2
  exact zeroDimensionalSpace_of_isInducing (f := Space.val) ⟨rfl⟩

/-- `Fedorchuk77SepZd.Space hs h2` is separable. -/
theorem separableSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    SeparableSpace (Space hs h2) := by
  let D : Set (Space hs h2) :=
    range fun n : ℕ ↦ (⟨sepSeq hs h2 n, subset_closure ⟨n, rfl⟩⟩ : Space hs h2)
  refine ⟨⟨D, Set.countable_range _, ?_⟩⟩
  rw [dense_iff_closure_eq]
  ext ⟨x, hx⟩
  simp only [mem_univ, iff_true]
  rw [mem_closure_iff]
  intro U hUo hxU
  rw [isOpen_induced_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  obtain ⟨y, hyV, ⟨n, rfl⟩⟩ := mem_closure_iff.1 hx V hVo hxU
  exact ⟨⟨sepSeq hs h2 n, subset_closure ⟨n, rfl⟩⟩, hyV, ⟨n, rfl⟩⟩

/-- `Fedorchuk77SepZd.Space hs h2` satisfies the countable chain condition. -/
theorem ccc
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ∀ S : Set (Set (Space hs h2)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have : SeparableSpace (Space hs h2) := separableSpace hs h2
  countableChainCondition_of_separableSpace

/-- `Fedorchuk77SepZd.Space hs h2` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬HasNontrivialConvergentSequence (Space hs h2) := by
  rintro ⟨⟨f, x, hinj, htend⟩⟩
  have hval_inj : Injective (Space.val (hs := hs) (h2 := h2)) := fun ⟨a, _⟩ ⟨b, _⟩ h ↦ by
    cases h; rfl
  have hval_cont : Continuous (Space.val (hs := hs) (h2 := h2)) := continuous_induced_dom
  exact Fedorchuk77Zd.not_hasNontrivialConvergentSequence hs h2
    ⟨⟨Space.val ∘ f, x.val, hval_inj.comp hinj, (hval_cont.tendsto x).comp htend⟩⟩

/-- `Fedorchuk77SepZd.Space hs h2` contains no copy of `βℕ`. -/
theorem not_containsBetaNat
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬ContainsBetaNat (Space hs h2) := fun hβ ↦
  @CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum (Space hs h2) _ hβ
    (cardinalityAtMostContinuum hs h2)

/-- `Fedorchuk77SepZd.Space hs h2` does not have countable tightness (it maps continuously onto
`{0, 1}^{ω₁}` via the independent-family clopen indicators). -/
theorem not_countablyTightSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬CountablyTightSpace (Space hs h2) := by
  classical
  intro hCT
  let γOf : OmegaOne → OmegaOne := fun ξ ↦ eTagZd (Sum.inr (Sum.inl ξ))
  let βOf : OmegaOne → OmegaOne := fun ξ ↦ pair (⊥, γOf ξ)
  let O : OmegaOne → Set (Space hs h2) := fun ξ ↦
    {x : Space hs h2 |
      toResTop (βOf ξ) x.val.toProd ∈
        resNbhd (zdStepH hs (unpair (βOf ξ)).1 (unpair (βOf ξ)).2
          (stageTop (zdStepH hs) (unpair (βOf ξ)).1))
          (restrictTop (unpair (βOf ξ)).1 (fun _ ↦ false, fun _ ↦ false))
          Set.univ {true} }
  have hO_clop : ∀ ξ : OmegaOne, IsClopen (O ξ) := by
    intro ξ
    have hcl_res : @IsClopen _ (@resTop _ Bool (stageTop (zdStepH hs) (unpair (βOf ξ)).1) _
        (zdStepH hs (unpair (βOf ξ)).1 (unpair (βOf ξ)).2
          (stageTop (zdStepH hs) (unpair (βOf ξ)).1)))
        (resNbhd (zdStepH hs (unpair (βOf ξ)).1 (unpair (βOf ξ)).2
          (stageTop (zdStepH hs) (unpair (βOf ξ)).1))
          (restrictTop (unpair (βOf ξ)).1 (fun _ ↦ false, fun _ ↦ false))
          Set.univ {true}) :=
      @isClopen_resNbhd _ Bool (stageTop (zdStepH hs) (unpair (βOf ξ)).1) _ _ _ _ _
        (@isClopen_univ _ (stageTop (zdStepH hs) (unpair (βOf ξ)).1)) (mem_univ _)
        (isClopen_discrete _)
    have htoProd1 : @Continuous (Fedorchuk77Zd.Space hs h2) ((ℕ → Bool) × (OmegaOne → Bool))
        (Fedorchuk77Zd.instTopologicalSpace hs h2) (topTop (zdStepH hs))
        Fedorchuk77Zd.Space.toProd :=
      @continuous_induced_dom _ _ Fedorchuk77Zd.Space.toProd (topTop (zdStepH hs))
    have htoProd : @Continuous (Space hs h2) ((ℕ → Bool) × (OmegaOne → Bool))
        (instTopologicalSpace hs h2) (topTop (zdStepH hs))
        (fun x : Space hs h2 ↦ x.val.toProd) :=
      continuous_comp_top (instTopologicalSpace hs h2) (Fedorchuk77Zd.instTopologicalSpace hs h2)
        (topTop (zdStepH hs)) htoProd1 continuous_induced_dom
    have hcont : @Continuous (Space hs h2) _ (instTopologicalSpace hs h2)
        (@resTop _ Bool (stageTop (zdStepH hs) (unpair (βOf ξ)).1) _
          (zdStepH hs (unpair (βOf ξ)).1 (unpair (βOf ξ)).2
            (stageTop (zdStepH hs) (unpair (βOf ξ)).1)))
        (fun x : Space hs h2 ↦ toResTop (βOf ξ) x.val.toProd) :=
      continuous_comp_top (instTopologicalSpace hs h2) (topTop (zdStepH hs)) _
        (zdTop_continuous_toResTop hs (βOf ξ)) htoProd
    exact isClopen_preimage_top (instTopologicalSpace hs h2) _ hcont hcl_res
  let Φ : Space hs h2 → (OmegaOne → Bool) := fun x ξ ↦ decide (x ∈ O ξ)
  have hΦ_cont : Continuous Φ := by
    refine continuous_pi fun ξ ↦ continuous_discrete_rng.2 fun b ↦ ?_
    cases b with
    | true =>
      have hEq : (fun x : Space hs h2 ↦ decide (x ∈ O ξ)) ⁻¹' {true} = O ξ := by
        ext x; simp only [mem_preimage, mem_singleton_iff, decide_eq_true_eq]
      rw [hEq]
      exact (hO_clop ξ).isOpen
    | false =>
      have hEq : (fun x : Space hs h2 ↦ decide (x ∈ O ξ)) ⁻¹' {false} = (O ξ)ᶜ := by
        ext x; simp only [mem_preimage, mem_singleton_iff, decide_eq_false_iff_not, mem_compl_iff]
      rw [hEq]
      exact (hO_clop ξ).isClosed.isOpen_compl
  have hΦ_seq : ∀ (n : ℕ) (ξ : OmegaOne),
      Φ ⟨sepSeq hs h2 n, subset_closure ⟨n, rfl⟩⟩ ξ = denseCantorSeq n ξ := by
    intro n ξ
    have hunp : unpair (βOf ξ) = (⊥, γOf ξ) := unpair_pair (⊥, γOf ξ)
    have hαeq : (unpair (βOf ξ)).1 = ⊥ := congrArg Prod.fst hunp
    have hγeq : (unpair (βOf ξ)).2 = γOf ξ := congrArg Prod.snd hunp
    have hiff : (⟨sepSeq hs h2 n, subset_closure ⟨n, rfl⟩⟩ : Space hs h2) ∈ O ξ ↔
        denseCantorSeq n ξ = true := by
      dsimp only [O, mem_ofPred_eq, toResTop]
      generalize (unpair (βOf ξ)).1 = α' at hαeq
      generalize (unpair (βOf ξ)).2 = γ' at hγeq
      subst hαeq; subst hγeq
      have hne : restrictTop ⊥ (sepSeq hs h2 n).toProd ≠
          restrictTop ⊥ (fun _ ↦ false, fun _ ↦ false) := by
        intro heq
        have hv := congrFun (Prod.ext_iff.1 heq).1 n
        simp only [restrictTop, sepSeq, decide_true, Bool.true_eq_false] at hv
      have hfd : zdFirstDiff ⊥ (stageTop (zdStepH hs) ⊥)
          (restrictTop ⊥ (fun _ ↦ false, fun _ ↦ false))
          (restrictTop ⊥ (sepSeq hs h2 n).toProd) = n := by
        have hinv := zdStage_invariants hs ⊥
        refine zdFirstDiff_eq_of_mem_shell ⊥ (stageTop (zdStepH hs) ⊥)
          hinv.2.1 hinv.2.2.1 hinv.2.2.2.1 (fun _ ↦ stageTop_bot (zdStepH hs)) ?_ ?_
        · simp only [zdBasis, ↓reduceIte, mem_ofPred_eq, restrictTop, sepSeq]
          intro k hk
          simp only [Nat.ne_of_lt hk, decide_false]
        · simp only [zdBasis, ↓reduceIte, mem_ofPred_eq, restrictTop, sepSeq, not_forall]
          exact ⟨n, Nat.lt_succ_self n, by simp⟩
      simp only [resNbhd, mem_ofPred_eq, mem_univ, true_and, mem_singleton_iff, hne,
        false_and, false_or]
      rw [and_iff_right hne]
      change (if restrictTop ⊥ (sepSeq hs h2 n).toProd =
          restrictTop ⊥ (fun _ ↦ false, fun _ ↦ false) then false
        else decide (zdFirstDiff ⊥ (stageTop (zdStepH hs) ⊥)
          (restrictTop ⊥ (fun _ ↦ false, fun _ ↦ false))
          (restrictTop ⊥ (sepSeq hs h2 n).toProd) ∈ zdFamily hs (γOf ξ))) = true ↔ _
      rw [ite_eq_right hne, hfd]
      simp only [zdFamily, Equiv.symm_apply_apply, indepFamily, mem_ofPred_eq, Bool.decide_eq_true,
          γOf]
    cases hval : denseCantorSeq n ξ with
    | true =>
      simp only [Φ, decide_eq_true_eq]
      exact hiff.2 hval
    | false =>
      simp only [Φ, decide_eq_false_iff_not]
      intro hmem
      exact Bool.false_ne_true (hval.symm.trans (hiff.1 hmem))
  have hΦ_surj : Surjective Φ := by
    have hcl : IsClosed (range Φ) := (isCompact_range hΦ_cont).isClosed
    have hsub : range denseCantorSeq ⊆ range Φ := by
      rintro _ ⟨n, rfl⟩
      refine ⟨⟨sepSeq hs h2 n, subset_closure ⟨n, rfl⟩⟩, funext fun ξ ↦ hΦ_seq n ξ⟩
    have huniv : range Φ = Set.univ := by
      rw [← hcl.closure_eq]
      exact Set.eq_univ_of_subset (closure_mono hsub) denseRange_denseCantorSeq.closure_eq
    exact Set.range_eq_univ.1 huniv
  exact CantorCubeOmegaOne.not_countablyTightSpace
    (countablyTightSpace_of_continuous_surjective_compact_t2 hΦ_cont hΦ_surj)

end Fedorchuk77SepZd

/-! #### 3. Connected Fedorchuk (1977) space -/

namespace Fedorchuk77Conn

/-- Fedorchuk's 1977 connected compact Hausdorff space under `𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠`,
realized in `Type` as `unitInterval × (OmegaOne → unitInterval)` with the `ω₁`-resolution
topology. -/
structure Space
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Type where
  /-- Underlying point in `unitInterval × (OmegaOne → unitInterval)`. -/
  toProd : unitInterval × (OmegaOne → unitInterval)

/-- Underlying equivalence between `Space hs h2` and `unitInterval × (OmegaOne → unitInterval)`. -/
private def equivProd
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Space hs h2 ≃ unitInterval × (OmegaOne → unitInterval) where
  toFun := Space.toProd
  invFun := Space.mk
  left_inv := fun ⟨_⟩ ↦ rfl
  right_inv := fun _ ↦ rfl

/-- The `ω₁`-resolution topology on `Fedorchuk77Conn.Space hs h2`. -/
instance instTopologicalSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    TopologicalSpace (Space hs h2) :=
  TopologicalSpace.induced Space.toProd (topTop (connStepH hs))

/-- `Fedorchuk77Conn.Space hs h2` is compact. -/
instance instCompactSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CompactSpace (Space hs h2) :=
  induced_equiv_compactSpace (topTop (connStepH hs)) (connTop_compactSpace hs) (equivProd hs h2)

/-- `Fedorchuk77Conn.Space hs h2` is compact. -/
theorem compactSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CompactSpace (Space hs h2) := instCompactSpace hs h2

/-- `Fedorchuk77Conn.Space hs h2` is Hausdorff. -/
instance instT2Space
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    T2Space (Space hs h2) :=
  induced_equiv_t2Space (topTop (connStepH hs)) (connTop_t2Space hs) (equivProd hs h2)

/-- `Fedorchuk77Conn.Space hs h2` is Hausdorff. -/
theorem t2Space
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    T2Space (Space hs h2) := instT2Space hs h2

/-- `Fedorchuk77Conn.Space hs h2` is nonempty. -/
theorem nonempty
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Nonempty (Space hs h2) :=
  ⟨⟨(0, fun _ ↦ 0)⟩⟩

/-- `Fedorchuk77Conn.Space hs h2` is nontrivial. -/
theorem nontrivial
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Nontrivial (Space hs h2) :=
  ⟨⟨⟨(0, fun _ ↦ 0)⟩, ⟨(1, fun _ ↦ 0)⟩, fun h ↦
    zero_ne_one (congrArg (fun x : Space hs h2 ↦ x.toProd.1) h)⟩⟩

/-- `Fedorchuk77Conn.Space hs h2` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CardinalityAtMostContinuum (Space hs h2) := by
  change #(Space hs h2) ≤ 𝔠
  have heq : #(Space hs h2) = #(unitInterval × (OmegaOne → unitInterval)) :=
    Cardinal.mk_congr (equivProd hs h2)
  have hpow : #(OmegaOne → unitInterval) = 𝔠 := by
    rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne,
      Cardinal.mk_unitInterval]
    calc
      𝔠 ^ Cardinal.aleph.{0} 1 = (2 ^ ℵ₀) ^ Cardinal.aleph.{0} 1 := by
        rw [Cardinal.two_power_aleph0]
      _ = 2 ^ (ℵ₀ * Cardinal.aleph.{0} 1) := by rw [← Cardinal.power_mul]
      _ = 2 ^ Cardinal.aleph.{0} 1 := by
        rw [Cardinal.mul_eq_right Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_lt_aleph_one.le
          Cardinal.aleph0_pos.ne']
      _ = 𝔠 := h2
  rw [heq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_unitInterval, hpow,
    Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]

/-- `Fedorchuk77Conn.Space hs h2` has weight at most `𝔠`. -/
theorem weightAtMostContinuum
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    WeightAtMostContinuum (Space hs h2) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hs h2)

/-- `Fedorchuk77Conn.Space hs h2` is preconnected (hence connected). -/
theorem preconnectedSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    PreconnectedSpace (Space hs h2) :=
  induced_equiv_preconnectedSpace (topTop (connStepH hs)) (connTop_preconnectedSpace hs)
    (equivProd hs h2)

/-- `Fedorchuk77Conn.Space hs h2` fails the countable chain condition. -/
theorem not_ccc
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬ ∀ S : Set (Set (Space hs h2)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  let V : Set unitInterval := {t : unitInterval | (1 / 2 : ℝ) < (t : ℝ)}
  have hVo : IsOpen V := isOpen_lt continuous_const continuous_subtypeVal
  have h1V : (1 : unitInterval) ∈ V := by
    change (1 / 2 : ℝ) < (1 : ℝ)
    norm_num
  refine induced_equiv_not_ccc (topTop (connStepH hs)) ?_ (equivProd hs h2)
  refine topTop_not_ccc (connStepH hs) (eTagConn (Sum.inr ())) V hVo 1 h1V ?_
    (connTop_continuous_toResTop hs)
  intro p q _
  change ¬((1 / 2 : ℝ) < (connStepH hs ⊥ (eTagConn (Sum.inr ())) _ p q : ℝ))
  simp only [connStepH, Equiv.symm_apply_apply]
  change ¬((1 / 2 : ℝ) < (0 : ℝ))
  norm_num

/-- `Fedorchuk77Conn.Space hs h2` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬HasNontrivialConvergentSequence (Space hs h2) :=
  induced_equiv_not_hasNontrivialConvergentSequence (topTop (connStepH hs))
    (connTop_not_hasNontrivialConvergentSequence hs) (equivProd hs h2)

/-- `Fedorchuk77Conn.Space hs h2` contains no copy of `βℕ`. -/
theorem not_containsBetaNat
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬ContainsBetaNat (Space hs h2) := fun hβ ↦
  @CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum (Space hs h2) _ hβ
    (cardinalityAtMostContinuum hs h2)

/-- `Fedorchuk77Conn.Space hs h2` does not have countable tightness. -/
theorem not_countablyTightSpace
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬CountablyTightSpace (Space hs h2) :=
  induced_equiv_not_countablyTightSpace (topTop (connStepH hs))
    (topTop_not_countablyTightSpace (connStepH hs)
      (fun α β hle ↦ (connStage_invariants hs β).2.2.2.2 α hle)
      (connTop_continuous_toResTop hs))
    (equivProd hs h2)

end Fedorchuk77Conn

end TopologyByExample
