/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.SeparationQuotient.Basic
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Theorems.Consolidated.FreeBoolean

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.FreeBoolean`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: FreeBoolean/LindelofFactorizable.lean
section _Consolidated_001

/-!
# Lindelöf topological groups are `ℝ`-factorizable

Tkachenko's theorem: every Lindelöf topological group `G` is `ℝ`-factorizable, that is, every
continuous `f : G → ℝ` factors as `g ∘ π` with `π` a continuous homomorphism onto a Hausdorff
second-countable topological group and `g` continuous. No separation axiom is assumed on `G`, and
`G` need not be commutative.

The proof builds a coarser group topology on `G` in which `f` is still continuous and the identity
has a countable neighbourhood basis.

1. By the Lindelöf property, countably many open neighbourhoods of the identity control the
   oscillation of `f` within `1 / (n + 1)` on suitable translates, for every `n`
   (`exists_countable_oscillation`).
2. Close this countable family off under finite intersections, under "halving" (`V * V ⊆ U`),
   under inversion and under the countable conjugation families of `exists_countable_conj_family`.
   The result is a countable `GroupFilterBasis` made of open neighbourhoods of the identity
   (`exists_countable_groupFilterBasis`).
3. Its group topology is coarser than the given one, keeps `f` continuous and is first countable
   at the identity; being Lindelöf, it is second countable.
4. A second-countable topological group is `ℝ`-factorizable through its separation quotient
   (`isRFactorizableGroup_of_secondCountableTopology`), which is a Hausdorff second-countable
   topological group.

## Main results

* `exists_countable_groupFilterBasis`: a countable family of open neighbourhoods of the identity
  of a Lindelöf group lies in a countable group filter basis of open neighbourhoods.
* `isRFactorizableGroup_of_secondCountableTopology`: second-countable topological groups are
  `ℝ`-factorizable.
* `isRFactorizableGroup_of_lindelofSpace`: Lindelöf topological groups are `ℝ`-factorizable.

## Sources and departure from the published proof

The published proofs were not read in full. Tkachenko's statement of the theorem (Topology Proc.
16, 1991, pp. 201–202) and Guran's theorem on `ω`-narrow groups, with its proof, were read
directly. The textbook proof (Arhangel'skii–Tkachenko, Theorem 8.1.6) was not read; an outline
of Tkachenko's argument (Topology Appl. 86, 1998, Lemma 5.4 and Theorem 5.5) was obtained only
through an OpenAI Codex literature search. That argument embeds the group, via Guran's theorem, in
a product of second-countable groups and projects onto countably many coordinates that control the
oscillation of `f`. The proof here uses the same two ingredients (control of the oscillation by the
Lindelöf property, and Guran's countable conjugation families) but replaces the embedding by the
countable group filter basis of step 2 and the separation quotient of step 4.

## References

* M. G. Tkachenko, *Factorization theorems for topological groups and their applications*,
  Topology Appl. 38 (1991), 21–37.
* M. G. Tkachenko, *Subgroups, quotient groups and products of R-factorizable groups*, Topology
  Proc. 16 (1991), 201–231.
* M. G. Tkachenko, *Introduction to topological groups*, Topology Appl. 86 (1998), 179–231.
* I. I. Guran, *On topological groups close to being Lindelöf*, Dokl. Akad. Nauk SSSR 256 (1981),
  1305–1307.
* A. Arhangel'skii and M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.FreeBoolean

open TopologyByExample.OpenProblems

universe u

section Closure

variable {G : Type*} [Group G]

/-- One closure step for families of subsets of a group: add pairwise intersections, the images
under a "halving" choice `half`, the pointwise inverses, and the conjugation families `conj U`. -/
def nhdsClosureStep (half : Set G → Set G) (conj : Set G → Set (Set G)) (S : Set (Set G)) :
    Set (Set G) :=
  S ∪ image2 (· ∩ ·) S S ∪ half '' S ∪ (fun U => U⁻¹) '' S ∪ ⋃ U ∈ S, conj U

/-- The iterates of `nhdsClosureStep` starting from `seed`. -/
def nhdsClosureSeq (half : Set G → Set G) (conj : Set G → Set (Set G)) (seed : Set (Set G)) :
    ℕ → Set (Set G)
  | 0 => seed
  | n + 1 => nhdsClosureStep half conj (nhdsClosureSeq half conj seed n)

variable {half : Set G → Set G} {conj : Set G → Set (Set G)} {S : Set (Set G)}

theorem subset_nhdsClosureStep : S ⊆ nhdsClosureStep half conj S := fun _ h =>
  Or.inl (Or.inl (Or.inl (Or.inl h)))

theorem inter_mem_nhdsClosureStep {U V : Set G} (hU : U ∈ S) (hV : V ∈ S) :
    U ∩ V ∈ nhdsClosureStep half conj S :=
  Or.inl (Or.inl (Or.inl (Or.inr ⟨U, hU, V, hV, rfl⟩)))

theorem half_mem_nhdsClosureStep {U : Set G} (hU : U ∈ S) :
    half U ∈ nhdsClosureStep half conj S :=
  Or.inl (Or.inl (Or.inr ⟨U, hU, rfl⟩))

theorem inv_mem_nhdsClosureStep {U : Set G} (hU : U ∈ S) : U⁻¹ ∈ nhdsClosureStep half conj S :=
  Or.inl (Or.inr ⟨U, hU, rfl⟩)

theorem conj_subset_nhdsClosureStep {U : Set G} (hU : U ∈ S) :
    conj U ⊆ nhdsClosureStep half conj S :=
  fun _ hW => Or.inr (mem_biUnion hU hW)

theorem nhdsClosureStep_countable (hconj : ∀ U, (conj U).Countable) (hS : S.Countable) :
    (nhdsClosureStep half conj S).Countable :=
  (((hS.union (hS.image2 hS _)).union (hS.image _)).union (hS.image _)).union
    (hS.biUnion fun U _ => hconj U)

theorem monotone_nhdsClosureSeq {seed : Set (Set G)} :
    Monotone (nhdsClosureSeq half conj seed) :=
  monotone_nat_of_le_succ fun _ => subset_nhdsClosureStep

end Closure

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a Lindelöf topological group, every countable family of open neighbourhoods of the
identity is contained in a countable group filter basis consisting of open neighbourhoods of the
identity. -/
theorem exists_countable_groupFilterBasis [LindelofSpace G] (seed : Set (Set G))
    (hseed : seed.Countable) (hopen : ∀ U ∈ seed, IsOpen U ∧ (1 : G) ∈ U) :
    ∃ B : GroupFilterBasis G, B.sets.Countable ∧ seed ⊆ B.sets ∧
      ∀ U ∈ B.sets, IsOpen U ∧ (1 : G) ∈ U := by
  have hhalf : ∀ U : Set G, IsOpen U ∧ (1 : G) ∈ U →
      ∃ V : Set G, (IsOpen V ∧ (1 : G) ∈ V) ∧ V * V ⊆ U := fun U hU => by
    obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_nhds_one_mul_subset (hU.1.mem_nhds hU.2)
    exact ⟨V, ⟨hVo, hV1⟩, hVU⟩
  have hconj : ∀ U : Set G, IsOpen U ∧ (1 : G) ∈ U →
      ∃ 𝒲 : Set (Set G), 𝒲.Countable ∧ (∀ W ∈ 𝒲, IsOpen W ∧ (1 : G) ∈ W) ∧
        ∀ g : G, ∃ W ∈ 𝒲, ∀ x ∈ W, g * x * g⁻¹ ∈ U := fun U hU =>
    exists_countable_conj_family (hU.1.mem_nhds hU.2)
  choose! half hhalfo hhalfU using hhalf
  choose! cf hcfc hcfo hcf using hconj
  -- Make the conjugation families countable everywhere, not only at open neighbourhoods.
  classical
  let cf' : Set G → Set (Set G) := fun U => if IsOpen U ∧ (1 : G) ∈ U then cf U else ∅
  have hcf'c : ∀ U, (cf' U).Countable := fun U => by
    by_cases h : IsOpen U ∧ (1 : G) ∈ U
    · simpa [cf', h] using hcfc U h
    · simp [cf', h]
  let s := nhdsClosureSeq half cf' (insert univ seed)
  have hgood : ∀ n, ∀ U ∈ s n, IsOpen U ∧ (1 : G) ∈ U := by
    intro n
    induction n with
    | zero =>
      rintro U (rfl | hU)
      · exact ⟨isOpen_univ, mem_univ _⟩
      · exact hopen U hU
    | succ n ih =>
      rintro U ((((hU | ⟨V, hV, W, hW, rfl⟩) | ⟨V, hV, rfl⟩) | ⟨V, hV, rfl⟩) | hU)
      · exact ih U hU
      · exact ⟨(ih V hV).1.inter (ih W hW).1, (ih V hV).2, (ih W hW).2⟩
      · exact hhalfo V (ih V hV)
      · exact ⟨(ih V hV).1.inv, by simpa using (ih V hV).2⟩
      · obtain ⟨V, hV, hUV⟩ := mem_iUnion₂.1 hU
        have hV' := ih V hV
        simp only [cf', hV'] at hUV
        exact hcfo V hV' U hUV
  have hcount : ∀ n, (s n).Countable := by
    intro n
    induction n with
    | zero => exact hseed.insert univ
    | succ n ih => exact nhdsClosureStep_countable hcf'c ih
  have hmono : Monotone s := monotone_nhdsClosureSeq
  have hmem : ∀ {U : Set G}, U ∈ ⋃ n, s n → ∃ n, U ∈ s n := fun h => mem_iUnion.1 h
  let B : GroupFilterBasis G :=
    { sets := ⋃ n, s n
      nonempty := ⟨univ, mem_iUnion.2 ⟨0, mem_insert _ _⟩⟩
      inter_sets := fun {U V} hU hV => by
        obtain ⟨n, hn⟩ := hmem hU
        obtain ⟨m, hm⟩ := hmem hV
        refine ⟨U ∩ V, mem_iUnion.2 ⟨max n m + 1, ?_⟩, subset_rfl⟩
        exact inter_mem_nhdsClosureStep (hmono (le_max_left n m) hn)
          (hmono (le_max_right n m) hm)
      one' := fun {U} hU => by
        obtain ⟨n, hn⟩ := hmem hU
        exact (hgood n U hn).2
      mul' := fun {U} hU => by
        obtain ⟨n, hn⟩ := hmem hU
        exact ⟨half U, mem_iUnion.2 ⟨n + 1, half_mem_nhdsClosureStep hn⟩,
          hhalfU U (hgood n U hn)⟩
      inv' := fun {U} hU => by
        obtain ⟨n, hn⟩ := hmem hU
        exact ⟨U⁻¹, mem_iUnion.2 ⟨n + 1, inv_mem_nhdsClosureStep hn⟩, fun x hx => hx⟩
      conj' := fun x₀ {U} hU => by
        obtain ⟨n, hn⟩ := hmem hU
        have hU' := hgood n U hn
        obtain ⟨W, hW, hWU⟩ := hcf U hU' x₀
        have hW' : W ∈ cf' U := by simpa [cf', hU'] using hW
        exact ⟨W, mem_iUnion.2 ⟨n + 1, conj_subset_nhdsClosureStep hn hW'⟩, hWU⟩ }
  refine ⟨B, countable_iUnion hcount, fun U hU => mem_iUnion.2 ⟨0, mem_insert_of_mem _ hU⟩,
    fun U hU => ?_⟩
  obtain ⟨n, hn⟩ := hmem hU
  exact hgood n U hn

/-- A second-countable topological group is `ℝ`-factorizable: every continuous real function
factors through the separation quotient, a Hausdorff second-countable topological group. -/
theorem isRFactorizableGroup_of_secondCountableTopology {G : Type u} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [SecondCountableTopology G] :
    IsRFactorizableGroup G := by
  intro f hf
  exact ⟨SeparationQuotient G, inferInstance, inferInstance, SeparationQuotient.mkMonoidHom,
    SeparationQuotient.lift f fun x y h => (h.map hf).eq, inferInstance, inferInstance,
    SeparationQuotient.isOpenQuotientMap_mk.secondCountableTopology,
    SeparationQuotient.continuous_mk, SeparationQuotient.surjective_mk,
    SeparationQuotient.continuous_lift hf, fun _ => rfl⟩

/-- **Tkachenko's theorem.** Every Lindelöf topological group is `ℝ`-factorizable. -/
theorem isRFactorizableGroup_of_lindelofSpace {G : Type u} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [LindelofSpace G] : IsRFactorizableGroup G := by
  intro f hf
  have hosc : ∀ n : ℕ, ∃ 𝒱 : Set (Set G), 𝒱.Countable ∧ (∀ V ∈ 𝒱, IsOpen V ∧ (1 : G) ∈ V) ∧
      ∀ x : G, ∃ V ∈ 𝒱, ∀ u ∈ V, dist (f (x * u)) (f x) < 1 / ((n : ℝ) + 1) := fun n =>
    exists_countable_oscillation hf Nat.one_div_pos_of_nat
  choose 𝒱 h𝒱c h𝒱o h𝒱 using hosc
  obtain ⟨B, hBc, hseed, hBo⟩ := exists_countable_groupFilterBasis (⋃ n, 𝒱 n)
    (countable_iUnion h𝒱c) fun U hU => by
      obtain ⟨n, hn⟩ := mem_iUnion.1 hU
      exact h𝒱o n U hn
  -- The new topology is coarser than the given one.
  have hle : ‹TopologicalSpace G› ≤ B.topology := by
    refine le_of_nhds_le_nhds fun x => (B.nhds_hasBasis x).ge_iff.2 fun V hV => ?_
    exact (isOpenMap_mul_left x V (hBo V hV).1).mem_nhds ⟨1, (hBo V hV).2, mul_one x⟩
  -- `f` is continuous for the new topology.
  have hf' : Continuous[B.topology, _] f := by
    refine @continuous_iff_continuousAt G ℝ B.topology _ f |>.2 fun x => ?_
    refine ((B.nhds_hasBasis x).tendsto_iff Metric.nhds_basis_ball).2 fun ε hε => ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨V, hV, hVf⟩ := h𝒱 n x
    refine ⟨V, hseed (mem_iUnion_of_mem n hV), ?_⟩
    rintro _ ⟨u, hu, rfl⟩
    exact (hVf u hu).trans hn
  have hgrp : @IsTopologicalGroup G B.topology _ := B.isTopologicalGroup
  have hcg : (@nhds G B.topology 1).IsCountablyGenerated :=
    HasCountableBasis.isCountablyGenerated ⟨B.nhds_one_hasBasis, hBc⟩
  have hlin : @LindelofSpace G B.topology := by
    have h := @IsLindelof.image G G _ B.topology univ id isLindelof_univ (continuous_id_of_le hle)
    rw [Set.image_id] at h
    exact @LindelofSpace.mk G B.topology h
  have hsc : @SecondCountableTopology G B.topology :=
    @secondCountableTopology_of_lindelofSpace G _ B.topology hgrp hlin hcg
  obtain ⟨H, iH, tH, π, g, h1, h2, h3, hπ, hsurj, hg, hfac⟩ :=
    @isRFactorizableGroup_of_secondCountableTopology G _ B.topology hgrp hsc f hf'
  exact ⟨H, iH, tH, π, g, h1, h2, h3, continuous_le_dom hle hπ, hsurj, hg, hfac⟩

end TopologyByExample.FreeBoolean

end
end _Consolidated_001

-- Source: FreeBoolean/Transfer.lean
section _Consolidated_002

/-!
# Separability, Lindelöfness and chain conditions of free Boolean topological groups

Every element of the free Boolean topological group `B(X)` is the value of a word, so `B(X)` is the
union of the ranges of the continuous word maps `Xⁿ → B(X)`. Hence:

* if `X` is separable, so is `B(X)` (`FreeBoolean.separableSpace`): the values of the words in a
  countable dense set form a countable dense set;
* if every finite power `Xⁿ` is Lindelöf, so is `B(X)` (`FreeBoolean.lindelofSpace`), as a countable
  union of continuous images of Lindelöf spaces.

We also record two general facts in the form of the catalogue's predicates: a separable space has
countable cellularity (`topCellularity_le_aleph0_of_separableSpace`), and has caliber `κ` for every
type `κ` whose cardinality has uncountable cofinality (`hasCaliber_of_separableSpace`), in
particular caliber `ω₁` (`hasCaliber_omegaOne_of_separableSpace`). Indeed, if `U` assigns a
nonempty open set to every index, choose a point of a countable dense set in each `U i`; by the
pigeonhole principle a single point is chosen for a set of indices as large as `κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u v

open TopologyByExample.OpenProblems

/-- A separable space has countable cellularity. -/
theorem topCellularity_le_aleph0_of_separableSpace (Z : Type u) [TopologicalSpace Z]
    [SeparableSpace Z] : topCellularity Z ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, hopen, hdisj, rfl⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Z
  have hpick (U : 𝒰) : ∃ d ∈ D, d ∈ (U : Set Z) := by
    obtain ⟨d, hd⟩ := hDd.inter_open_nonempty U (hopen U U.property).1 (hopen U U.property).2
    exact ⟨d, hd.2, hd.1⟩
  choose f hfD hfU using hpick
  have hinj : Function.Injective fun U : 𝒰 ↦ (⟨f U, hfD U⟩ : D) := by
    intro U V h
    simp only [Subtype.mk.injEq] at h
    by_contra hne
    have hne' : (U : Set Z) ≠ V := fun h' ↦ hne (Subtype.ext h')
    exact Set.disjoint_left.1 (hdisj U.property V.property hne') (hfU U) (h ▸ hfU V)
  calc #𝒰 ≤ #D := mk_le_of_injective hinj
    _ ≤ ℵ₀ := mk_le_aleph0_iff.2 hDc.to_subtype

/-- A separable space has caliber `κ` for every index type `κ` whose cardinality has uncountable
cofinality. -/
theorem hasCaliber_of_separableSpace (Z : Type u) [TopologicalSpace Z] [SeparableSpace Z]
    (κ : Type) (hκ : ℵ₀ < (#κ).ord.cof) : HasCaliber Z κ := by
  intro U hU
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Z
  have hpick (i : κ) : ∃ d ∈ D, d ∈ U i := by
    obtain ⟨d, hd⟩ := hDd.inter_open_nonempty (U i) (hU i).1 (hU i).2
    exact ⟨d, hd.2, hd.1⟩
  choose f hfD hfU using hpick
  have : Countable D := hDc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let g : κ → ℕ := fun i => e ⟨f i, hfD i⟩
  have hinf : ℵ₀ ≤ #κ := hκ.le.trans (Ordinal.cof_ord_le _)
  obtain ⟨n, hn⟩ := infinite_pigeonhole_card g (#κ) le_rfl hinf (by rwa [mk_nat])
  refine ⟨g ⁻¹' {n}, le_antisymm (mk_set_le _) hn, ?_⟩
  have hne : (g ⁻¹' {n}).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    rw [h] at hn
    exact absurd (hinf.trans hn) (by simp)
  obtain ⟨i₀, hi₀⟩ := hne
  refine ⟨f i₀, mem_iInter₂.2 fun i hi => ?_⟩
  have : (⟨f i, hfD i⟩ : D) = ⟨f i₀, hfD i₀⟩ := he (hi.trans hi₀.symm)
  have hfi : f i = f i₀ := congrArg Subtype.val this
  exact hfi ▸ hfU i

/-- The type `OrdinalCombinatorics.OmegaOne` of countable ordinals has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OrdinalCombinatorics.OmegaOne = ℵ₁ := by
  change #(Ordinal.omega (0 + 1)).ToType = _
  rw [mk_toType, Ordinal.card_omega, zero_add]

/-- A separable space has caliber `ω₁`. -/
theorem hasCaliber_omegaOne_of_separableSpace (Z : Type u) [TopologicalSpace Z]
    [SeparableSpace Z] : HasCaliber Z OrdinalCombinatorics.OmegaOne :=
  hasCaliber_of_separableSpace Z _ (by
    rw [mk_omegaOne, isRegular_aleph_one.cof_ord]
    exact aleph0_lt_aleph_one)

namespace FreeBoolean

variable {X : Type u} [TopologicalSpace X]

/-- The free Boolean topological group over a separable space is separable. -/
instance separableSpace [SeparableSpace X] : SeparableSpace (FreeBoolean X) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have : Countable D := hDc.to_subtype
  let E : Set (FreeBoolean X) :=
    ⋃ n : ℕ, range fun w : Fin n → D => word n fun i => (w i : X)
  refine ⟨⟨E, countable_iUnion fun n => countable_range _, ?_⟩⟩
  rw [dense_iff_closure_eq, eq_univ_iff_forall]
  intro g
  obtain ⟨w, hw⟩ := exists_word_eq g
  rw [← hw]
  have hsub : range (word (X := X) (support g).card) ⊆
      closure (word _ '' pi univ fun _ => D) :=
    (continuous_word _).range_subset_closure_image_dense (dense_pi _ fun _ _ => hDd)
  refine closure_mono ?_ (hsub (mem_range_self w))
  rintro _ ⟨v, hv, rfl⟩
  exact mem_iUnion.2 ⟨_, fun i => ⟨v i, hv i (mem_univ i)⟩, rfl⟩

/-- If every finite power of `X` is Lindelöf, the free Boolean topological group over `X` is
Lindelöf. -/
theorem lindelofSpace (h : ∀ n : ℕ, LindelofSpace (Fin n → X)) :
    LindelofSpace (FreeBoolean X) := by
  rw [← isLindelof_univ_iff, ← iUnion_range_word]
  exact isLindelof_iUnion fun n => by
    have := h n
    exact isLindelof_range (continuous_word n)

/-- The free Boolean topological group over a separable space has countable cellularity. -/
theorem topCellularity_le_aleph0 [SeparableSpace X] : topCellularity (FreeBoolean X) ≤ ℵ₀ :=
  topCellularity_le_aleph0_of_separableSpace _

/-- The free Boolean topological group over a separable space has caliber `ω₁`. -/
theorem hasCaliber_omegaOne [SeparableSpace X] :
    HasCaliber (FreeBoolean X) OrdinalCombinatorics.OmegaOne :=
  hasCaliber_omegaOne_of_separableSpace _

end FreeBoolean

end TopologyByExample

end
end _Consolidated_002
