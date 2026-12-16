/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Nth
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.Lattice
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.CompactPrefixes
public import TopologyByExample.Theorems.ContinuousSelections
public import TopologyByExample.Theorems.GammaImplications
public import TopologyByExample.Theorems.ScaleCodes
public import TopologyByExample.Theorems.SelectionImages
public import TopologyByExample.Theorems.SparseTwin020
public import TopologyByExample.Theorems.SparseTwin036

/-!
# `TopologyByExample.Theorems.MengerNotHurewicz`

Sparse DAG bundle of 16 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ConcentratedSelection
section _Consolidated_001

/-!
# Single gamma-cover selections for concentrated spaces

A set d-concentrated on a nonempty countable core has S1(Gamma,O).
One subsequence covers the core, leaving fewer than d points outside the
resulting open set. On the other subsequence, a missed domination target
selects members covering those remaining points. In particular every actual
d-scale with finite supports is Menger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- Concentration on a countable core gives single gamma-to-open selections. -/
theorem sOne_gamma_open_of_concentrated {A Q : Set (ℕ → Bool)}
    (hA : ConcentratedOn A Q dominatingNumber) (hQ : Q.Countable) (hQn : Q.Nonempty)
    (hQA : Q ⊆ A) : SOne (gammaCovers A) (openCovers A) := by
  classical
  intro 𝒰 h𝒰
  let E := Equiv.natSumNatEquivNat
  obtain ⟨q, hq⟩ := hQ.exists_eq_range hQn
  have hqQ (n : ℕ) : q n ∈ Q := hq ▸ mem_range_self n
  let qa (n : ℕ) : A := ⟨q n, hQA (hqQ n)⟩
  choose V hV hqV using fun n ↦ (h𝒰 (E (Sum.inl n))).1.covers (qa n)
  have hVo : IsOpen (⋃ n, V n) := isOpen_iUnion fun n ↦
    (h𝒰 (E (Sum.inl n))).1.isOpen _ (hV n)
  obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.mp hVo
  have hQW : Q ⊆ W := by
    intro x hx
    obtain ⟨n, rfl⟩ := hq ▸ hx
    have hm : qa n ∈ ⋃ k, V k := mem_iUnion.mpr ⟨n, hqV n⟩
    rw [← hWV] at hm
    exact hm
  let R := A \ W
  have hR : #R < dominatingNumber := hA W hWo hQW
  choose U hU hi using fun n ↦ (h𝒰 (E (Sum.inr n))).2.exists_injective_sequence
  let ra (x : R) : A := ⟨x.val, x.property.1⟩
  have he (x : R) (n : ℕ) : ∃ k, ∀ m ≥ k, ra x ∈ U n m :=
    eventually_atTop.mp ((h𝒰 (E (Sum.inr n))).2.eventually_mem_of_injective
      (hU n) (hi n) (ra x))
  choose f hf using he
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    (mk_range_le.trans_lt hR : #(range f) < dominatingNumber)
  let T : ℕ ⊕ ℕ → Set A := Sum.elim V (fun n ↦ U n (g n))
  have hT (s : ℕ ⊕ ℕ) : T s ∈ 𝒰 (E s) := by
    cases s with
    | inl n => exact hV n
    | inr n => exact hU n (g n)
  let S (n : ℕ) := T (E.symm n)
  have hS (n : ℕ) : S n ∈ 𝒰 n := by
    simpa only [S, E.apply_symm_apply] using hT (E.symm n)
  refine ⟨S, hS, ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro x
    by_cases hx : x ∈ ⋃ n, V n
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      refine ⟨S (E (Sum.inl n)), mem_range_self _, ?_⟩
      simpa only [S, E.symm_apply_apply, T, Sum.elim_inl] using hn
    · have hxW : x.val ∉ W := by
        intro h
        exact hx (hWV ▸ h)
      let r : R := ⟨x.val, x.property, hxW⟩
      obtain ⟨n, hn⟩ : ∃ n, f r n ≤ g n := by
        by_contra! h
        exact hg (f r) (mem_range_self r) (Eventually.of_forall fun n ↦ (h n).le)
      refine ⟨S (E (Sum.inr n)), mem_range_self _, ?_⟩
      simpa only [S, E.symm_apply_apply, T, Sum.elim_inr] using hf r n (g n) hn
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hS n)
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hS n)

/-- The finite-support core is nonempty. -/
theorem finiteSupport_nonempty : finiteSupport.Nonempty := by
  refine ⟨fun _ ↦ false, ?_⟩
  change (support (fun _ ↦ false)).Finite
  simp [support]

/-- Every d-scale with finite supports has S1(Gamma,O). -/
theorem sOne_gamma_open_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a)
    (hd : IsDominating (range f)) :
    SOne (gammaCovers (withFiniteSupport f)) (openCovers (withFiniteSupport f)) :=
  sOne_gamma_open_of_concentrated (concentrated_dominatingScale f hf hi hd)
    countable_finiteSupport finiteSupport_nonempty (finiteSupport_subset_withFiniteSupport f)

/-- Every d-scale with finite supports is Menger. -/
theorem menger_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a)
    (hd : IsDominating (range f)) : Menger (withFiniteSupport f) :=
  menger_of_sOne_gamma_open (sOne_gamma_open_dominatingScale f hf hi hd)

end TopologyByExample.ScaleSets

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.TaggedCantor
section _Consolidated_002

/-!
# Tagged disjoint subspaces of Cantor space

Prepending a binary tag places two embedded spaces in disjoint clopen
regions of Cantor space. Their topological sum therefore embeds into Cantor
space. The Baire-space code reuses the singleton-coordinate encoding already
used for its real embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

open SelectionPrinciples

/-- The existing singleton code viewed in Cantor space before its real embedding. -/
def baireCantor (f : ℕ → ℕ) : ℕ → Bool :=
  cantorSpaceHomeomorphNatToCantorSpace.symm (fun n ↦ singletonCode (f n))

/-- The Baire code is a topological embedding into Cantor space. -/
theorem isEmbedding_baireCantor : IsEmbedding baireCantor :=
  cantorSpaceHomeomorphNatToCantorSpace.symm.isEmbedding.comp
    (IsEmbedding.piMap (fun _ : ℕ ↦ isEmbedding_singletonCode))

/-- Prepend a fixed binary tag to a sequence. -/
def tagged (b : Bool) (x : ℕ → Bool) : ℕ → Bool
  | 0 => b
  | n + 1 => x n

/-- Prepending a fixed tag is continuous. -/
theorem continuous_tagged (b : Bool) : Continuous (tagged b) := by
  apply continuous_pi
  intro n
  cases n with
  | zero => exact continuous_const
  | succ n => exact continuous_apply n

/-- The tail map continuously recovers the input, so tagging is an embedding. -/
theorem isEmbedding_tagged (b : Bool) : IsEmbedding (tagged b) :=
  (show Function.LeftInverse (fun x : ℕ → Bool ↦ fun n ↦ x (n + 1)) (tagged b)
    from fun _ ↦ rfl).isEmbedding (continuous_pi fun _ ↦ continuous_apply _) (continuous_tagged b)

/-- The condition of having a fixed first binary coordinate is closed. -/
theorem isClosed_first_coordinate (b : Bool) : IsClosed {x : ℕ → Bool | x 0 = b} :=
  isClosed_eq (continuous_apply 0) continuous_const

/-- Two differently tagged Cantor embeddings jointly embed their topological sum. -/
theorem isEmbedding_tagged_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → ℕ → Bool} {g : Y → ℕ → Bool} (hf : IsEmbedding f) (hg : IsEmbedding g) :
    IsEmbedding (Sum.elim (tagged false ∘ f) (tagged true ∘ g)) := by
  have hfc : closure (range (tagged false ∘ f)) ⊆ {x : ℕ → Bool | x 0 = false} :=
    closure_minimal (by rintro _ ⟨x, rfl⟩; rfl) (isClosed_first_coordinate false)
  have hgc : closure (range (tagged true ∘ g)) ⊆ {x : ℕ → Bool | x 0 = true} :=
    closure_minimal (by rintro _ ⟨x, rfl⟩; rfl) (isClosed_first_coordinate true)
  apply ((isEmbedding_tagged false).comp hf).sumElim ((isEmbedding_tagged true).comp hg)
  · apply Set.disjoint_left.mpr
    rintro x hx ⟨y, rfl⟩
    have h := hfc hx
    cases h
  · apply Set.disjoint_left.mpr
    rintro x ⟨y, rfl⟩ hx
    have h := hgc hx
    cases h

end TopologyByExample.ScaleSets

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.SupportEnumeration
section _Consolidated_003

/-!
# Continuous increasing enumeration of infinite supports

An infinite binary support has a unique increasing enumeration. Each value
of this enumeration is determined by a finite binary prefix, so enumeration
is continuous into Baire space. Range coding and enumeration are inverse on
strictly increasing functions. These interfaces are used for the Menger
example whose complement enumerations remain unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

/-- The binary sequences with infinite support. -/
def infiniteSupport : Set (ℕ → Bool) := finiteSupportᶜ

/-- Increasing enumeration of the true coordinates of an infinite-support sequence. -/
def supportEnum (x : infiniteSupport) : ℕ → ℕ := Nat.nth (fun k ↦ x.val k = true)

/-- The enumeration is strictly increasing. -/
theorem strictMono_supportEnum (x : infiniteSupport) : StrictMono (supportEnum x) :=
  Nat.nth_strictMono x.property

/-- Its range is the original support. -/
theorem range_supportEnum (x : infiniteSupport) : range (supportEnum x) = support x.val :=
  Nat.range_nth_of_infinite x.property

/-- Each enumerated coordinate belongs to the support. -/
theorem supportEnum_mem (x : infiniteSupport) (n : ℕ) : x.val (supportEnum x n) = true :=
  Nat.nth_mem_of_infinite x.property n

/-- The initial count before the n-th enumerated coordinate is exactly n. -/
theorem count_supportEnum (x : infiniteSupport) (n : ℕ) :
    Nat.count (fun k ↦ x.val k = true) (supportEnum x n) = n :=
  Nat.count_nth_of_infinite x.property n

/-- Coding an enumeration recovers its binary sequence. -/
theorem rangeCode_supportEnum (x : infiniteSupport) : rangeCode (supportEnum x) = x.val := by
  funext n
  have he : (rangeCode (supportEnum x) n = true) ↔ (x.val n = true) := by
    change n ∈ support (rangeCode (supportEnum x)) ↔ n ∈ support x.val
    rw [support_rangeCode, range_supportEnum]
  cases h₁ : rangeCode (supportEnum x) n <;> cases h₂ : x.val n <;> simp_all

/-- Enumerating the range code of an increasing function recovers the function. -/
theorem supportEnum_rangeCode {f : ℕ → ℕ} (hf : StrictMono f) :
    supportEnum ⟨rangeCode f, rangeCode_notMem_finiteSupport hf⟩ = f := by
  apply eq_of_strictMono_of_range_eq (strictMono_supportEnum _) hf
  rw [range_supportEnum, support_rangeCode]

/-- A prefix through the n-th true coordinate determines that enumeration value. -/
theorem supportEnum_eq_of_prefix {x y : infiniteSupport} (n : ℕ)
    (h : y.val ∈ PiNat.cylinder x.val (supportEnum x n + 1)) :
    supportEnum y n = supportEnum x n := by
  classical
  have htrue : y.val (supportEnum x n) = true :=
    (h _ (Nat.lt_succ_self _)).trans (supportEnum_mem x n)
  have he : (Finset.range (supportEnum x n)).filter (fun k ↦ y.val k = true) =
      (Finset.range (supportEnum x n)).filter (fun k ↦ x.val k = true) := by
    apply Finset.filter_congr
    intro k hk
    rw [h k ((Finset.mem_range.mp hk).trans (Nat.lt_succ_self _))]
  have hcount : Nat.count (fun k ↦ y.val k = true) (supportEnum x n) = n := by
    rw [Nat.count_eq_card_filter_range, he, ← Nat.count_eq_card_filter_range]
    exact count_supportEnum x n
  have hn := Nat.nth_count (p := fun k ↦ y.val k = true) htrue
  rw [hcount] at hn
  exact hn

/-- Increasing support enumeration is continuous into Baire space. -/
theorem continuous_supportEnum : Continuous supportEnum := by
  apply continuous_pi
  intro n
  apply continuous_discrete_rng.mpr
  intro k
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hV : Subtype.val ⁻¹' PiNat.cylinder x.val (supportEnum x n + 1) ∈ 𝓝 x :=
    IsOpen.mem_nhds
      ((PiNat.isOpen_cylinder (fun _ ↦ Bool) x.val _).preimage continuous_subtypeVal)
      (fun _ _ ↦ rfl)
  filter_upwards [hV] with y hy
  exact (supportEnum_eq_of_prefix n hy).trans hx

end TopologyByExample.ScaleSets

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.ConcentratedOperations
section _Consolidated_004

/-!
# Operations on concentrated Cantor subspaces

Continuous images preserve concentration on the image of the core. Adjoining
a set smaller than the concentration cardinal preserves concentration as
well. The exact cardinality calculation for a coded dominating scale is
included for the strict-inequality branch of the size-d example.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Continuous images preserve concentration on the image of the same core. -/
theorem ConcentratedOn.image {A Q : Set (ℕ → Bool)} {κ : Cardinal}
    (hA : ConcentratedOn A Q κ) (f : (ℕ → Bool) → ℕ → Bool) (hf : Continuous f) :
    ConcentratedOn (f '' A) (f '' Q) κ := by
  intro U hU hQU
  have hQpre : Q ⊆ f ⁻¹' U := fun _ hq ↦ hQU (mem_image_of_mem f hq)
  have hs : f '' A \ U ⊆ f '' (A \ f ⁻¹' U) := by
    rintro y ⟨⟨x, hx, rfl⟩, hy⟩
    exact ⟨x, ⟨hx, hy⟩, rfl⟩
  exact ((mk_le_mk_of_subset hs).trans mk_image_le).trans_lt
    (hA _ (hU.preimage hf) hQpre)

/-- Adjoining a smaller set preserves concentration on the original core. -/
theorem ConcentratedOn.union_small {A B Q : Set (ℕ → Bool)} {κ : Cardinal}
    (hA : ConcentratedOn A Q κ) (hB : #B < κ) (hκ : ℵ₀ ≤ κ) :
    ConcentratedOn (B ∪ A) Q κ := by
  intro U hU hQU
  have hs : (B ∪ A) \ U ⊆ B ∪ (A \ U) := by
    rintro x ⟨hx, hxU⟩
    exact hx.elim Or.inl (fun ha ↦ Or.inr ⟨ha, hxU⟩)
  exact ((mk_le_mk_of_subset hs).trans (mk_union_le _ _)).trans_lt
    (Cardinal.add_lt_of_lt hκ hB (hA U hU hQU))

/-- A family in which no later member lies eventually below an earlier one is injective. -/
theorem injective_of_no_later_eventually_le {J : Type*} [LinearOrder J]
    (f : J → ℕ → ℕ) (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a) :
    Function.Injective f := by
  intro a b he
  rcases lt_trichotomy a b with hab | hab | hba
  · exact False.elim (hi a b hab (Eventually.of_forall fun n ↦ (congrFun he n).symm.le))
  · exact hab
  · exact False.elim (hi b a hba (Eventually.of_forall fun n ↦ (congrFun he n).le))

/-- A coded d-scale with finite supports has exactly d points. -/
theorem cardinal_withFiniteSupport_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a) :
    #(withFiniteSupport f) = dominatingNumber := by
  have hc : #(range (fun a ↦ rangeCode (f a))) = dominatingNumber :=
    (mk_range_eq _ (injective_scale_codes f hf
      (injective_of_no_later_eventually_le f hi))).trans cardinal_dominatingIndex
  apply le_antisymm
  · calc
      #(withFiniteSupport f) ≤ #finiteSupport + #(range (fun a ↦ rangeCode (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + dominatingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport) hc.le
      _ = dominatingNumber := Cardinal.add_eq_right aleph0_lt_dominatingNumber.le
        aleph0_lt_dominatingNumber.le
  · rw [← hc]
    exact mk_le_mk_of_subset subset_union_right

end TopologyByExample.ScaleSets

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.StrictCardinalExample
section _Consolidated_005

/-!
# The exact-size-d construction when b is smaller than d

A size-b unbounded Baire family is placed in one clopen part of Cantor space,
and an actual d-scale with finite supports in the other. The former adds
fewer than d points to a d-concentrated set, so the union has S1(Gamma,O).
The topological-sum presentation retains an unbounded continuous Baire image,
which rules out Hurewicz selection. The cardinality of the union is exactly d.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- Under b<d, a Cantor subset of exact size d has S1(Gamma,O) but is not Hurewicz. -/
theorem exists_cantor_menger_not_hurewicz_of_bounding_lt_dominating
    (hbd : boundingNumber < dominatingNumber) :
    ∃ A : Set (ℕ → Bool), #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A := by
  obtain ⟨F, hF, hFc⟩ := exists_unbounded_cardinal_eq
  obtain ⟨f, hf, hi, hd⟩ := exists_dominating_scale
  let C := withFiniteSupport f
  let j : F ⊕ C → ℕ → Bool :=
    Sum.elim (tagged false ∘ baireCantor ∘ Subtype.val) (tagged true ∘ Subtype.val)
  have hj : IsEmbedding j := isEmbedding_tagged_sum
    (isEmbedding_baireCantor.comp IsEmbedding.subtypeVal) IsEmbedding.subtypeVal
  let A := range j
  let B := tagged false '' (baireCantor '' F)
  let D := tagged true '' C
  have hAD : A = B ∪ D := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      cases x with
      | inl x => exact Or.inl ⟨baireCantor x.val, ⟨x.val, x.property, rfl⟩, rfl⟩
      | inr x => exact Or.inr ⟨x.val, x.property, rfl⟩
    · rintro (⟨_, ⟨x, hx, rfl⟩, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
      · exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩
  have hBc : #B < dominatingNumber :=
    (mk_image_le.trans (mk_image_le.trans hFc.le)).trans_lt hbd
  have hconcD : ConcentratedOn D (tagged true '' finiteSupport) dominatingNumber :=
    (concentrated_dominatingScale f hf hi hd).image (tagged true) (continuous_tagged true)
  have hconcA : ConcentratedOn A (tagged true '' finiteSupport) dominatingNumber :=
    hAD ▸ hconcD.union_small hBc aleph0_lt_dominatingNumber.le
  have hQA : tagged true '' finiteSupport ⊆ A := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨Sum.inr ⟨x, finiteSupport_subset_withFiniteSupport f hx⟩, rfl⟩
  have hS := sOne_gamma_open_of_concentrated hconcA
    (countable_finiteSupport.image (tagged true)) (finiteSupport_nonempty.image _) hQA
  have hcard : #A = dominatingNumber := by
    change #(range j) = dominatingNumber
    rw [mk_range_eq _ hj.injective, mk_sum, lift_id, lift_id, hFc,
      cardinal_withFiniteSupport_dominatingScale f hf hi]
    exact Cardinal.add_eq_right aleph0_lt_dominatingNumber.le boundingNumber_le_dominatingNumber
  refine ⟨A, hcard, hS, menger_of_sOne_gamma_open hS, ?_⟩
  intro hH
  let E : (F ⊕ C) ≃ₜ A := hj.toHomeomorph
  let Ψ : F ⊕ C → ℕ → ℕ := Sum.elim Subtype.val (fun _ _ ↦ 0)
  have hΨ : Continuous Ψ := continuous_subtypeVal.sumElim continuous_const
  have hb := hH.isEventuallyBounded_range (hΨ.comp E.symm.continuous)
  rw [E.symm.surjective.range_comp] at hb
  apply hF (hb.mono ?_)
  intro g hg
  exact ⟨Sum.inl ⟨g, hg⟩, rfl⟩

end TopologyByExample.ScaleSets

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.SelectionTransfers
section _Consolidated_006

/-!
# Selection properties under continuous surjections

Single gamma-to-open selection passes to continuous surjective images.
Distinct enumerated target covers have proper point-cofinite pullbacks, so
the family conventions and possible repeated selections remain explicit.
The bounded-image characterizations also transfer Menger and Hurewicz
selection to zero-dimensional Lindelof images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Single gamma-to-open selections pass through continuous surjections. -/
theorem sOne_gamma_open_of_continuous_surjective (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) (hX : SOne (gammaCovers X) (openCovers X)) :
    SOne (gammaCovers Y) (openCovers Y) := by
  classical
  intro 𝒰 h𝒰
  choose V hV hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  let W (n k : ℕ) := f ⁻¹' V n k
  have hproper (n k : ℕ) : W n k ≠ Set.univ := by
    intro he
    have hfull : V n k = Set.univ := by
      apply Set.eq_univ_of_forall
      intro y
      obtain ⟨x, rfl⟩ := hs y
      exact (he.symm ▸ mem_univ x : x ∈ W n k)
    exact (h𝒰 n).1.not_univ (hfull ▸ hV n k)
  have hW (n : ℕ) : range (W n) ∈ gammaCovers X := by
    have hγ := isGammaCover_range_of_eventually (W n) (hproper n) fun x ↦
      (h𝒰 n).2.eventually_mem_of_injective (hV n) (hi n) (f x)
    refine ⟨⟨hγ.toIsCover, ?_⟩, hγ⟩
    rintro _ ⟨k, rfl⟩
    exact ((h𝒰 n).1.isOpen _ (hV n k)).preimage hf
  obtain ⟨R, hR, hc⟩ := hX (fun n ↦ range (W n)) hW
  choose k hk using hR
  refine ⟨fun n ↦ V n (k n), fun n ↦ hV n _, ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro y
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨_, ⟨n, rfl⟩, hxn⟩ := hc.covers x
    refine ⟨V n (k n), mem_range_self n, ?_⟩
    change x ∈ W n (k n)
    rwa [hk n]
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hV n (k n))
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hV n (k n))

variable [ZeroDimensionalSpace Y] [LindelofSpace Y]

/-- A continuous surjective image with the stated base conditions remains Hurewicz. -/
theorem hurewicz_of_continuous_surjective (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) (hX : Hurewicz X) : Hurewicz Y := by
  apply hurewicz_of_continuous_images_bounded
  intro Ψ hΨ
  have h := hX.isEventuallyBounded_range (hΨ.comp hf)
  rwa [hs.range_comp] at h

/-- A continuous surjective image with the stated base conditions remains Menger. -/
theorem menger_of_continuous_surjective (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) (hX : Menger X) : Menger Y := by
  apply menger_of_continuous_images_not_dominating
  intro Ψ hΨ
  have h := hX.not_isDominating_range (hΨ.comp hf)
  rwa [hs.range_comp] at h

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.ScaleImageControl
section _Consolidated_007

/-!
# Compact-core control of continuous scale images

For a Cantor subspace containing every finite-support sequence, continuity
on compact finite-support cores bounds an output coordinate whenever every
input has few true coordinates before a suitable common cutoff. This is the
finite-prefix control lemma used to prove the finite-power scale properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

variable {ι : Type*} [Finite ι] {A : Set (ℕ → Bool)}

/-- Forget the subspace membership of every coordinate in a tuple. -/
def tupleVal (x : ι → A) : ι → ℕ → Bool := fun i ↦ (x i).val

omit [Finite ι] in
/-- Coordinatewise subspace inclusion is a topological embedding. -/
theorem isEmbedding_tupleVal : IsEmbedding (tupleVal (ι := ι) (A := A)) :=
  IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal

/-- A compact core bounds a continuous natural-valued function near sparse finite prefixes. -/
theorem exists_sparse_prefix_bound (hA : finiteSupport ⊆ A)
    (Ψ : (ι → A) → ℕ) (hΨ : Continuous Ψ) (n : ℕ) :
    ∃ g : ℕ, ∀ x : ι → A,
      (∀ i, ((Finset.range g).filter fun k ↦ (x i).val k = true).card ≤ n) → Ψ x ≤ g := by
  classical
  let K : Set (ι → ℕ → Bool) := Set.univ.pi fun _ ↦ supportBound n
  have hK : IsCompact K := by
    simpa only [K, Set.pi, mem_univ, forall_true_left] using
      (isCompact_pi_infinite (fun _ : ι ↦ isCompact_supportBound n))
  have hKR : K ⊆ range (tupleVal (ι := ι) (A := A)) := by
    intro x hx
    exact ⟨fun i ↦ ⟨x i, hA (supportBound_subset_finiteSupport n (hx i (mem_univ i)))⟩, rfl⟩
  let L := tupleVal (ι := ι) (A := A) ⁻¹' K
  have hL : IsCompact L := isEmbedding_tupleVal.isInducing.isCompact_preimage' hK hKR
  obtain ⟨b, hb⟩ := (hL.image hΨ).bddAbove
  have ho : IsOpen {x : ι → A | Ψ x ≤ b} :=
    (isOpen_discrete {k : ℕ | k ≤ b}).preimage hΨ
  obtain ⟨U, hU, he⟩ := isEmbedding_tupleVal.isInducing.isOpen_iff.mp ho
  have hKU : K ⊆ U := by
    intro x hx
    obtain ⟨z, rfl⟩ := hKR hx
    have hz : z ∈ L := hx
    have hbound : Ψ z ≤ b := hb (mem_image_of_mem Ψ hz)
    exact (congrArg (fun S : Set (ι → A) ↦ z ∈ S) he).mpr hbound
  obtain ⟨m, hm⟩ := IsCompact.exists_uniform_prefix hK hU hKU
  refine ⟨max m b, ?_⟩
  intro x hx
  let y (i : ι) := truncate (x i).val (max m b)
  have hy : y ∈ K := fun i _ ↦ truncate_mem_supportBound (hx i)
  have hxy : tupleVal x ∈ prefixBox y m := by
    intro i k hk
    exact (truncate_apply_of_lt (x i).val (hk.trans_le (le_max_left _ _))).symm
  have hxU := hm y hy hxy
  have hbound : Ψ x ≤ b := (congrArg (fun S : Set (ι → A) ↦ x ∈ S) he).mp hxU
  exact hbound.trans (le_max_right _ _)

/-- Every continuous Baire-space-valued map has a common sequence of sparse-prefix bounds. -/
theorem exists_sparse_prefix_control (hA : finiteSupport ⊆ A)
    (Ψ : (ι → A) → ℕ → ℕ) (hΨ : Continuous Ψ) :
    ∃ g : ℕ → ℕ, ∀ x : ι → A, ∀ n,
      (∀ i, ((Finset.range (g n)).filter fun k ↦ (x i).val k = true).card ≤ n) →
      Ψ x n ≤ g n := by
  choose g hg using fun n ↦ exists_sparse_prefix_bound hA (fun x ↦ Ψ x n)
    ((continuous_apply n).comp hΨ) n
  exact ⟨g, fun x n ↦ hg n x⟩

end TopologyByExample.ScaleSets

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.MonotoneImages
section _Consolidated_008

/-!
# Increasing output functions and bounds on infinite sets

A continuous recursive normalization majorizes each Baire-space function by
a strictly increasing one. For increasing functions, a common eventual bound
along an infinite set extends to a common eventual bound on all coordinates.
Both constructions retain explicit witnesses for the scale-space argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A continuous pointwise majorant which increases strictly at every step. -/
def increasingMajorant (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => f 0
  | n + 1 => max (f (n + 1)) (increasingMajorant f n + 1)

/-- The normalized function majorizes the original function pointwise. -/
theorem le_increasingMajorant (f : ℕ → ℕ) (n : ℕ) : f n ≤ increasingMajorant f n := by
  cases n with
  | zero => exact le_rfl
  | succ n => exact le_max_left _ _

/-- The normalized function is strictly increasing. -/
theorem strictMono_increasingMajorant (f : ℕ → ℕ) : StrictMono (increasingMajorant f) :=
  strictMono_nat_of_lt_succ fun _ ↦ (Nat.lt_succ_self _).trans_le (le_max_right _ _)

/-- The entire normalization map is continuous in the product topology. -/
theorem continuous_increasingMajorant : Continuous increasingMajorant := by
  apply continuous_pi
  intro n
  induction n with
  | zero => exact continuous_apply 0
  | succ n ih =>
    exact (continuous_apply (n + 1)).max
      ((continuous_of_discreteTopology : Continuous (fun k : ℕ ↦ k + 1)).comp ih)

/-- Every infinite set of natural indices has a member at or above any given index. -/
theorem exists_mem_ge_of_infinite {I : Set ℕ} (hI : I.Infinite) (n : ℕ) :
    ∃ k ∈ I, n ≤ k := by
  obtain ⟨k, hk, hkn⟩ := (hI.sdiff (finite_Iio n)).nonempty
  exact ⟨k, hk, le_of_not_gt hkn⟩

/-- An eventual bound along an infinite set bounds every increasing family on all indices. -/
theorem isEventuallyBounded_of_monotone_of_bound_on_infinite
    {F : Set (ℕ → ℕ)} {I : Set ℕ} (hI : I.Infinite)
    (hmono : ∀ f ∈ F, Monotone f) (g : ℕ → ℕ)
    (hg : ∀ f ∈ F, ∀ᶠ n in atTop, n ∈ I → f n ≤ g n) : IsEventuallyBounded F := by
  choose k hkI hkn using exists_mem_ge_of_infinite hI
  refine ⟨fun n ↦ g (k n), ?_⟩
  intro f hf
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg f hf)
  filter_upwards [eventually_ge_atTop N] with n hn
  exact (hmono f hf (hkn n)).trans (hN (k n) (hn.trans (hkn n)) (hkI n))

/-- A bound on normalized image functions also bounds the original image. -/
theorem isEventuallyBounded_range_of_majorant {X : Type*} (f : X → ℕ → ℕ)
    (h : IsEventuallyBounded (range fun x ↦ increasingMajorant (f x))) :
    IsEventuallyBounded (range f) := by
  obtain ⟨g, hg⟩ := h
  refine ⟨g, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hfx : f x ≤ᶠ[atTop] increasingMajorant (f x) :=
    Eventually.of_forall (le_increasingMajorant (f x))
  exact hfx.trans (hg _ (mem_range_self x))

end TopologyByExample.ScaleSets

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.ScaleTails
section _Consolidated_009

/-!
# Bounded continuous images on a common scale tail

An unbounded increasing scale exceeds the compact-core control function on
an infinite set of indices. Every tuple of later scale points and finite-support
points satisfies the sparse-prefix condition eventually along those indices.
For increasing output functions this gives an eventual bound on the image of
one common tail in every finite power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Finite-support sequences satisfy the sparse-prefix condition eventually for any cutoffs. -/
theorem finiteSupport_sparse_eventually {x : ℕ → Bool} (hx : x ∈ finiteSupport)
    (g : ℕ → ℕ) :
    ∀ᶠ n in atTop, ((Finset.range (g n)).filter fun k ↦ x k = true).card ≤ n := by
  classical
  filter_upwards [eventually_ge_atTop hx.toFinset.card] with n hn
  apply (Finset.card_le_card ?_).trans hn
  intro k hk
  exact hx.mem_toFinset.mpr (Finset.mem_filter.mp hk).2

/-- A scale tail together with all finite-support points. -/
def tailPoints (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) : Set (ℕ → Bool) :=
  finiteSupport ∪ range (fun b : Ici a ↦ rangeCode (f b.val))

/-- A tuple belongs to the common tail when each coordinate does. -/
def tailTuples {ι : Type*} (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) :
    Set (ι → withFiniteSupport f) := {x | ∀ i, (x i).val ∈ tailPoints f a}

/-- All finite-power tail images of a continuous increasing-output map have a common bound. -/
theorem exists_bounded_tail_image {ι : Type*} [Finite ι]
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f))
    (Ψ : (ι → withFiniteSupport f) → ℕ → ℕ) (hΨ : Continuous Ψ)
    (hmono : ∀ x, Monotone (Ψ x)) :
    ∃ a : BoundingIndex, IsEventuallyBounded (Ψ '' tailTuples f a) := by
  classical
  obtain ⟨g, hg⟩ := exists_sparse_prefix_control (finiteSupport_subset_withFiniteSupport f) Ψ hΨ
  have hex : ∃ a, ¬f a ≤ᶠ[atTop] g := by
    by_contra! h
    exact hunbounded ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  obtain ⟨a, ha⟩ := hex
  let I : Set ℕ := {n | g n < f a n}
  have hI : I.Infinite := by
    apply Nat.frequently_atTop_iff_infinite.mp
    change ¬(∀ᶠ n in atTop, f a n ≤ g n) at ha
    simpa only [Filter.Frequently, not_lt] using ha
  refine ⟨a, isEventuallyBounded_of_monotone_of_bound_on_infinite hI ?_ g ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact hmono x
  · rintro _ ⟨x, hx, rfl⟩
    have hi (i : ι) : ∀ᶠ n in atTop, n ∈ I →
        ((Finset.range (g n)).filter fun k ↦ (x i).val k = true).card ≤ n := by
      rcases hx i with hfin | ⟨b, hb⟩
      · exact (finiteSupport_sparse_eventually hfin g).mono fun _ hn _ ↦ hn
      · have he : ∀ᶠ n in atTop, f a n ≤ f b.val n := by
          have hba : a ≤ b.val := b.property
          rcases hba.eq_or_lt with he | he
          · exact Eventually.of_forall fun _ ↦ he ▸ le_rfl
          · exact (hinc a b.val he).mono fun _ hn ↦ hn.le
        filter_upwards [he] with n hn hI
        rw [← hb]
        exact rangeCode_sparse_prefix (hf b.val) (hI.trans_le hn)
    filter_upwards [eventually_all.mpr hi] with n hn hI
    exact hg x n (fun i ↦ hn i hI)

end TopologyByExample.ScaleSets

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.ScaleNonSigmaCompact
section _Consolidated_010

/-!
# Bounding-scale spaces are not sigma compact

Concentration on the countable finite-support core forces every compact
subset of the scale space to be countable. Since its cardinality is b, the
space cannot be sigma compact. It also contains no nonempty perfect subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Every compact subset of the bounding-scale space is countable. -/
theorem countable_compact_scale (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {K : Set (ℕ → Bool)} (hK : IsCompact K)
    (hKA : K ⊆ withFiniteSupport f) : K.Countable :=
  countable_compact_of_concentrated (concentrated_withFiniteSupport f hf hi hu)
    countable_finiteSupport boundingNumber_le_continuum hK hKA

/-- The uncountable scale space is not sigma compact. -/
theorem not_sigmaCompactSpace_scale (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) : ¬SigmaCompactSpace (withFiniteSupport f) := by
  intro h
  obtain ⟨K, hK, hcover⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr h
  have hc : (withFiniteSupport f).Countable := by
    rw [← hcover]
    exact Set.countable_iUnion fun n ↦ countable_compact_scale f hf hi hu (hK n)
      (hcover ▸ subset_iUnion K n)
  have hle := le_aleph0_iff_set_countable.mpr hc
  rw [cardinal_withFiniteSupport f hf hi] at hle
  exact not_le_of_gt aleph0_lt_boundingNumber hle

attribute [local instance] PiNat.metricSpace in
/-- The scale space contains no nonempty perfect subset of Cantor space. -/
theorem no_perfect_subset_scale (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {P : Set (ℕ → Bool)} (hP : Perfect P)
    (hPA : P ⊆ withFiniteSupport f) : P = ∅ := by
  by_contra hp
  obtain ⟨e, heP, _, hei⟩ := hP.exists_nat_bool_injection (Set.ne_empty_iff_nonempty.mp hp)
  have hc := countable_compact_scale f hf hi hu hP.isClosed.isCompact hPA
  have hpre : e ⁻¹' P = Set.univ := Set.eq_univ_of_forall
    (fun x : ℕ → Bool ↦ heP (mem_range_self x))
  have hcount := hc.preimage hei
  rw [hpre, countable_univ_iff] at hcount
  exact not_countable_cantor hcount

end TopologyByExample.ScaleSets

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.ScaleFinitePowerImages
section _Consolidated_011

/-!
# Bounded images of every finite power of a scale space

A continuous map is bounded on one common scale tail. The remaining tuples
have a coordinate fixed at an earlier scale point, so their images are
bounded by induction on the number of coordinates. There are fewer than b
such slices, and the defining minimum of b combines their bounds. This proves
the full finite-power image theorem for the actual scale plus finite supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Every continuous image of any finite power of the scale space is eventually bounded. -/
theorem finite_power_images_bounded_aux
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f)) (n : ℕ) :
    ∀ (ι : Type) [Fintype ι], Fintype.card ι = n →
      ∀ Ψ : (ι → withFiniteSupport f) → ℕ → ℕ, Continuous Ψ → IsEventuallyBounded (range Ψ) := by
  classical
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro ι _ hcard Ψ hΨ
    let A := withFiniteSupport f
    let Φ (x : ι → A) := increasingMajorant (Ψ x)
    have hΦ : Continuous Φ := continuous_increasingMajorant.comp hΨ
    obtain ⟨a, gtail, htail⟩ := exists_bounded_tail_image f hf hinc hunbounded Φ hΦ
      (fun x ↦ (strictMono_increasingMajorant (Ψ x)).monotone)
    let K := ι × Iio a
    let J (k : K) := {j : ι // j ≠ k.1}
    let p (k : K) : A := ⟨rangeCode (f k.2.val), Or.inr (mem_range_self _)⟩
    let q (k : K) (z : J k → A) : ι → A :=
      (Homeomorph.funSplitAt A k.1).symm (p k, z)
    have hq (k : K) : Continuous (q k) :=
      (Homeomorph.funSplitAt A k.1).symm.continuous.comp
        (continuous_const.prodMk continuous_id)
    have hs (k : K) : IsEventuallyBounded (range (Φ ∘ q k)) := by
      have hJ : Fintype.card (J k) < n := by
        rw [← hcard]
        exact Fintype.card_subtype_lt (x := k.1) (not_not_intro rfl)
      exact ih (Fintype.card (J k)) hJ (J k) rfl (Φ ∘ q k) (hΦ.comp (hq k))
    choose g hg using hs
    have hK : #K < boundingNumber := by
      change #(ι × Iio a) < boundingNumber
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      exact Cardinal.mul_lt_of_lt aleph0_lt_boundingNumber.le
        (Cardinal.mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) (cardinal_initial_boundingIndex a)
    obtain ⟨gbad, hbad⟩ := isEventuallyBounded_of_cardinal_lt
      (Cardinal.mk_range_le.trans_lt hK : #(range g) < boundingNumber)
    apply isEventuallyBounded_range_of_majorant Ψ
    refine ⟨fun m ↦ max (gtail m) (gbad m), ?_⟩
    rintro _ ⟨x, rfl⟩
    by_cases hx : x ∈ tailTuples f a
    · exact (htail _ (mem_image_of_mem Φ hx)).mono fun m hm ↦ hm.trans (le_max_left _ _)
    · have hxi : ∃ i, (x i).val ∉ tailPoints f a := by
        simpa only [tailTuples, mem_ofPred_eq, not_forall] using hx
      obtain ⟨i, hi⟩ := hxi
      have hex : ∃ b : Iio a, (x i).val = rangeCode (f b.val) := by
        rcases (x i).property with hfin | ⟨b, hb⟩
        · exact False.elim (hi (Or.inl hfin))
        · have hba : b < a := by
            by_contra! hab
            exact hi (Or.inr ⟨⟨b, hab⟩, hb⟩)
          exact ⟨⟨b, hba⟩, hb.symm⟩
      obtain ⟨b, hb⟩ := hex
      let k : K := (i, b)
      let z : J k → A := fun j ↦ x j.val
      have hp : x i = p k := Subtype.ext hb
      have hqx : q k z = x := by
        have he : (Homeomorph.funSplitAt A i) x = (p k, z) := Prod.ext hp rfl
        exact (congrArg (Homeomorph.funSplitAt A i).symm he).symm.trans
          ((Homeomorph.funSplitAt A i).symm_apply_apply x)
      have hslice : Φ x ≤ᶠ[atTop] g k := by
        have hh := hg k (Φ (q k z)) (mem_range_self z)
        rwa [hqx] at hh
      exact (hslice.trans (hbad (g k) (mem_range_self k))).mono
        fun m hm ↦ hm.trans (le_max_right _ _)

/-- The finite-power image theorem without a chosen cardinality presentation of the index set. -/
theorem finite_power_images_bounded {ι : Type} [Finite ι]
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f))
    (Ψ : (ι → withFiniteSupport f) → ℕ → ℕ) (hΨ : Continuous Ψ) :
    IsEventuallyBounded (range Ψ) := by
  let : Fintype ι := Fintype.ofFinite ι
  exact finite_power_images_bounded_aux f hf hinc hunbounded (Fintype.card ι) ι rfl Ψ hΨ

end TopologyByExample.ScaleSets

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.ScaleHurewicz
section _Consolidated_012

/-!
# The finite-power Hurewicz theorem for bounding scales

The Cantor subspace consisting of a bounding scale and all finite-support
points has the Hurewicz property in every finite power. The continuous-image
proof and the zero-dimensional Lindelöf characterization give the actual
covering property. The previously constructed ZFC scale supplies a witness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- Every finite power of the bounding scale plus finite supports is Hurewicz. -/
theorem hurewicz_finite_power {ι : Type} [Finite ι]
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f)) : Hurewicz (ι → withFiniteSupport f) := by
  let : ZeroDimensionalSpace (withFiniteSupport f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  apply hurewicz_of_continuous_images_bounded
  intro Ψ hΨ
  exact finite_power_images_bounded f hf hinc hunbounded Ψ hΨ

/-- ZFC supplies an actual increasing scale whose finite-support extension has Hurewicz powers. -/
theorem exists_scale_hurewicz_finite_powers :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsUnbounded (range f) ∧
      ∀ n : ℕ, Hurewicz (Fin n → withFiniteSupport f) := by
  obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
  exact ⟨f, hf, hi, hu, fun _ ↦ hurewicz_finite_power f hf hi hu⟩

end TopologyByExample.ScaleSets

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.ScaleRealExamples
section _Consolidated_013

/-!
# An actual real Hurewicz example in every finite power

The canonical real Cantor embedding transfers the bounding-scale construction
to a set of reals of exact cardinality b. Every finite power is Hurewicz, but
the space is not sigma compact and contains no nonempty perfect real subset.
All statements follow from the actual ZFC scale construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- The standard embedding of binary sequences into the real Cantor set. -/
def cantorReal (x : ℕ → Bool) : ℝ := (cantorSetHomeomorphNatToBool.symm x).val

/-- The standard real Cantor code is a topological embedding. -/
theorem isEmbedding_cantorReal : IsEmbedding cantorReal :=
  IsEmbedding.subtypeVal.comp cantorSetHomeomorphNatToBool.symm.isEmbedding

/-- The real copy of the scale with finite supports. -/
def realScaleSet (f : BoundingIndex → ℕ → ℕ) : Set ℝ := cantorReal '' withFiniteSupport f

/-- The real scale set has exactly b points. -/
theorem cardinal_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    #(realScaleSet f) = boundingNumber :=
  (Cardinal.mk_image_eq isEmbedding_cantorReal.injective).trans
    (cardinal_withFiniteSupport f hf hi)

/-- Every finite power of the real scale set has the Hurewicz covering property. -/
theorem hurewicz_realScaleSet_finite_power (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) (n : ℕ) : Hurewicz (Fin n → realScaleSet f) := by
  let E : withFiniteSupport f ≃ₜ realScaleSet f :=
    isEmbedding_cantorReal.homeomorphImage _
  let : ZeroDimensionalSpace (withFiniteSupport f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  let : ZeroDimensionalSpace (realScaleSet f) :=
    zeroDimensionalSpace_of_isInducing E.symm.isInducing
  let EP := Homeomorph.piCongrRight (fun _ : Fin n ↦ E)
  apply hurewicz_of_continuous_images_bounded
  intro Ψ hΨ
  have h := finite_power_images_bounded f hf hi hu (Ψ ∘ EP) (hΨ.comp EP.continuous)
  rwa [EP.surjective.range_comp] at h

/-- The real scale set is not sigma compact. -/
theorem not_sigmaCompactSpace_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) : ¬SigmaCompactSpace (realScaleSet f) := by
  intro h
  let E : withFiniteSupport f ≃ₜ realScaleSet f :=
    isEmbedding_cantorReal.homeomorphImage _
  exact not_sigmaCompactSpace_scale f hf hi hu E.isClosedEmbedding.sigmaCompactSpace

/-- Compact real subsets of the scale set are countable. -/
theorem countable_compact_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {K : Set ℝ} (hK : IsCompact K)
    (hKA : K ⊆ realScaleSet f) : K.Countable := by
  have hKr : K ⊆ range cantorReal := hKA.trans (image_subset_range _ _)
  have hp := isEmbedding_cantorReal.isInducing.isCompact_preimage' hK hKr
  have hsub : cantorReal ⁻¹' K ⊆ withFiniteSupport f := by
    intro x hx
    obtain ⟨y, hy, he⟩ := hKA hx
    exact isEmbedding_cantorReal.injective he ▸ hy
  have hc := (countable_compact_scale f hf hi hu hp hsub).image cantorReal
  rwa [image_preimage_eq_of_subset hKr] at hc

/-- The real scale set contains no nonempty perfect real subset. -/
theorem no_perfect_subset_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {P : Set ℝ} (hP : Perfect P)
    (hPA : P ⊆ realScaleSet f) : P = ∅ := by
  by_contra hp
  have hPr : P ⊆ range cantorReal := hPA.trans (image_subset_range _ _)
  have hPc : IsCompact P := IsCompact.of_isClosed_subset
    (isCompact_range isEmbedding_cantorReal.continuous) hP.isClosed hPr
  have hc := countable_compact_realScaleSet f hf hi hu hPc hPA
  obtain ⟨e, heP, _, hei⟩ := hP.exists_nat_bool_injection (Set.ne_empty_iff_nonempty.mp hp)
  have hpre : e ⁻¹' P = Set.univ := Set.eq_univ_of_forall fun x ↦ heP (mem_range_self x)
  have hcount := hc.preimage hei
  rw [hpre, countable_univ_iff] at hcount
  exact not_countable_cantor hcount

/-- A ZFC real set of cardinality b is Hurewicz in every finite power but not sigma compact. -/
theorem exists_real_hurewicz_finite_powers_not_sigmaCompact :
    ∃ A : Set ℝ, #A = boundingNumber ∧ (∀ n : ℕ, Hurewicz (Fin n → A)) ∧
      ¬SigmaCompactSpace A ∧ ∀ P : Set ℝ, Perfect P → P ⊆ A → P = ∅ := by
  obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
  exact ⟨realScaleSet f, cardinal_realScaleSet f hf hi,
    hurewicz_realScaleSet_finite_power f hf hi hu,
    not_sigmaCompactSpace_realScaleSet f hf hi hu,
    fun _ hP hPA ↦ no_perfect_subset_realScaleSet f hf hi hu hP hPA⟩

end TopologyByExample.ScaleSets

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.ComplementEscape
section _Consolidated_014

/-!
# Complementary infinite supports escaping a prescribed bound

Alternating intervals with sufficiently rapidly increasing endpoints form
an infinite set with infinite complement. At the beginning of every omitted
interval, its increasing enumeration jumps beyond the prescribed bound.
The complementary intervals give the same conclusion for its complement.
This is the explicit splitting step for the Menger/non-Hurewicz example.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

/-- Coordinatewise complementation of a binary sequence. -/
def bitComplement (x : ℕ → Bool) (n : ℕ) : Bool := !(x n)

/-- Complementing a binary sequence complements its support. -/
theorem support_bitComplement (x : ℕ → Bool) : support (bitComplement x) = (support x)ᶜ := by
  ext n
  cases hx : x n <;> simp [support, bitComplement, hx]

/-- Coordinatewise complementation is continuous. -/
theorem continuous_bitComplement : Continuous bitComplement := by
  apply continuous_pi
  intro n
  exact continuous_of_discreteTopology.comp (continuous_apply n)

/-- Complementation is an involution. -/
theorem bitComplement_involutive : Function.Involutive bitComplement := by
  intro x
  funext n
  simp [bitComplement]

/-- Empty intervals in the support force jumps of the increasing enumeration. -/
theorem le_supportEnum_of_gap (x : infiniteSupport) {L R : ℕ}
    (hgap : ∀ k ∈ Ico L R, x.val k = false) : R ≤ supportEnum x L := by
  by_contra! h
  have hx := hgap _ ⟨(strictMono_supportEnum x).id_le L, h⟩
  rw [supportEnum_mem x L] at hx
  cases hx

namespace ComplementEscape

/-- Endpoints grow beyond both the previous endpoint and its prescribed bound. -/
def endpoint (s : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => max (endpoint s n + 1) (s (endpoint s n) + 1)

/-- The endpoints form a strictly increasing sequence. -/
theorem strictMono_endpoint (s : ℕ → ℕ) : StrictMono (endpoint s) :=
  strictMono_nat_of_lt_succ fun n ↦
    (Nat.lt_succ_self (endpoint s n)).trans_le (le_max_left _ _)

/-- Each next endpoint exceeds the prescribed bound at the current endpoint. -/
theorem bound_lt_endpoint (s : ℕ → ℕ) (n : ℕ) : s (endpoint s n) < endpoint s (n + 1) :=
  (Nat.lt_succ_self _).trans_le (le_max_right _ _)

/-- The union of the even numbered intervals. -/
def evenIntervals (s : ℕ → ℕ) : Set ℕ :=
  ⋃ n, Ico (endpoint s (2 * n)) (endpoint s (2 * n + 1))

/-- Its binary characteristic sequence. -/
def code (s : ℕ → ℕ) (k : ℕ) : Bool := by
  classical
  exact decide (k ∈ evenIntervals s)

/-- The characteristic sequence has exactly the chosen support. -/
theorem support_code (s : ℕ → ℕ) : support (code s) = evenIntervals s := by
  ext k
  simp [support, code]

/-- Every even interval lies in the selected support. -/
theorem mem_evenIntervals (s : ℕ → ℕ) (n : ℕ) {k : ℕ}
    (hk : k ∈ Ico (endpoint s (2 * n)) (endpoint s (2 * n + 1))) :
    k ∈ evenIntervals s := mem_iUnion.mpr ⟨n, hk⟩

/-- Every odd interval is disjoint from the selected support. -/
theorem notMem_evenIntervals (s : ℕ → ℕ) (n : ℕ) {k : ℕ}
    (hk : k ∈ Ico (endpoint s (2 * n + 1)) (endpoint s (2 * n + 2))) :
    k ∉ evenIntervals s := by
  intro h
  obtain ⟨j, hj⟩ := mem_iUnion.mp h
  change endpoint s (2 * j) ≤ k ∧ k < endpoint s (2 * j + 1) at hj
  by_cases hjn : j ≤ n
  · have he := (strictMono_endpoint s).monotone (show 2 * j + 1 ≤ 2 * n + 1 by omega)
    exact (not_lt_of_ge (he.trans hk.1)) hj.2
  · have he := (strictMono_endpoint s).monotone (show 2 * n + 2 ≤ 2 * j by omega)
    exact (not_lt_of_ge (he.trans hj.1)) hk.2

/-- Infinitely many even interval starts belong to the selected support. -/
theorem infinite_evenIntervals (s : ℕ → ℕ) : (evenIntervals s).Infinite := by
  apply Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ endpoint s (2 * n))
  · exact (strictMono_endpoint s).injective.comp (fun _ _ h ↦ by omega)
  · intro n
    exact mem_evenIntervals s n ⟨le_rfl, strictMono_endpoint s (by omega)⟩

/-- Infinitely many odd interval starts belong to the complementary support. -/
theorem infinite_compl_evenIntervals (s : ℕ → ℕ) : (evenIntervals s)ᶜ.Infinite := by
  apply Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ endpoint s (2 * n + 1))
  · exact (strictMono_endpoint s).injective.comp (fun _ _ h ↦ by omega)
  · intro n
    exact notMem_evenIntervals s n ⟨le_rfl, strictMono_endpoint s (by omega)⟩

/-- The selected binary sequence has infinite support. -/
theorem code_infiniteSupport (s : ℕ → ℕ) : code s ∈ infiniteSupport := by
  change (support (code s)).Infinite
  rw [support_code]
  exact infinite_evenIntervals s

/-- Its complement has infinite support too. -/
theorem complement_code_infiniteSupport (s : ℕ → ℕ) : bitComplement (code s) ∈ infiniteSupport := by
  change (support (bitComplement (code s))).Infinite
  rw [support_bitComplement, support_code]
  exact infinite_compl_evenIntervals s

/-- The increasing enumeration escapes s at the beginnings of the odd intervals. -/
theorem code_not_eventually_le (s : ℕ → ℕ) :
    ¬supportEnum ⟨code s, code_infiniteSupport s⟩ ≤ᶠ[atTop] s := by
  intro h
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  let L := endpoint s (2 * N + 1)
  have hNL : N ≤ L := (show N ≤ 2 * N + 1 by omega).trans ((strictMono_endpoint s).id_le _)
  have hgap : ∀ k ∈ Ico L (endpoint s (2 * N + 2)), code s k = false := by
    intro k hk
    simp only [code, decide_eq_false_iff_not]
    exact notMem_evenIntervals s N hk
  have hbound := le_supportEnum_of_gap ⟨code s, code_infiniteSupport s⟩ hgap
  have hlt : s L < endpoint s (2 * N + 2) := bound_lt_endpoint s (2 * N + 1)
  exact (not_lt_of_ge (hbound.trans (hN L hNL))) hlt

/-- The complementary enumeration escapes s at the beginnings of the even intervals. -/
theorem complement_code_not_eventually_le (s : ℕ → ℕ) :
    ¬supportEnum ⟨bitComplement (code s), complement_code_infiniteSupport s⟩ ≤ᶠ[atTop] s := by
  intro h
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  let L := endpoint s (2 * N)
  have hNL : N ≤ L := (show N ≤ 2 * N by omega).trans ((strictMono_endpoint s).id_le _)
  have hgap : ∀ k ∈ Ico L (endpoint s (2 * N + 1)), bitComplement (code s) k = false := by
    intro k hk
    have hk' := mem_evenIntervals s N hk
    simp [bitComplement, code, hk']
  have hbound := le_supportEnum_of_gap
    ⟨bitComplement (code s), complement_code_infiniteSupport s⟩ hgap
  have hlt : s L < endpoint s (2 * N + 1) := bound_lt_endpoint s (2 * N)
  exact (not_lt_of_ge (hbound.trans (hN L hNL))) hlt

end ComplementEscape

/-- Every bound is escaped by the increasing enumerations of a set and its infinite complement. -/
theorem exists_complement_escape (s : ℕ → ℕ) :
    ∃ x : ℕ → Bool, ∃ hx : x ∈ infiniteSupport, ∃ hcx : bitComplement x ∈ infiniteSupport,
      (¬supportEnum ⟨x, hx⟩ ≤ᶠ[atTop] s) ∧
        ¬supportEnum ⟨bitComplement x, hcx⟩ ≤ᶠ[atTop] s :=
  ⟨ComplementEscape.code s, ComplementEscape.code_infiniteSupport s,
    ComplementEscape.complement_code_infiniteSupport s, ComplementEscape.code_not_eventually_le s,
    ComplementEscape.complement_code_not_eventually_le s⟩

end TopologyByExample.ScaleSets

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.EqualCardinalExample
section _Consolidated_015

/-!
# The Menger/non-Hurewicz construction when b equals d

The bounding-scale recursion applied to dominating targets produces a
dominating increasing scale under b=d. Each stage gives complementary
infinite supports whose enumerations escape that stage. The selected supports
with all finite supports are d-concentrated, but their complement enumeration
has unbounded continuous image. Thus the space has S1(Gamma,O), is Menger,
and fails the Hurewicz property, with exact cardinality d.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.CardinalCharacteristics

/-- Under b=d, the bounding-scale recursion can dominate all Baire functions. -/
theorem exists_increasing_dominating_scale (hbd : boundingNumber = dominatingNumber) :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsDominating (range f) := by
  obtain ⟨D, hD, hc⟩ := exists_dominating_cardinal_eq
  let E : BoundingIndex ≃ D := Classical.choice (Cardinal.eq.mp
    (cardinal_boundingIndex.trans (hbd.trans hc.symm)))
  let d (a : BoundingIndex) := (E a).val
  refine ⟨BoundingScale.family d, BoundingScale.strictMono_family d,
    fun _ _ hab ↦ BoundingScale.eventually_lt_family d hab, ?_⟩
  intro g
  obtain ⟨h, hh, hgh⟩ := hD g
  obtain ⟨a, ha⟩ := E.surjective ⟨h, hh⟩
  have he : d a = h := congrArg Subtype.val ha
  refine ⟨BoundingScale.family d a, mem_range_self a, ?_⟩
  rw [← he] at hgh
  exact hgh.trans (Eventually.of_forall (BoundingScale.le_family d a))

end TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- The actual alternating-interval supports, with every finite support adjoined. -/
def escapedScaleSet (f : BoundingIndex → ℕ → ℕ) : Set (ℕ → Bool) :=
  finiteSupport ∪ range (fun a ↦ ComplementEscape.code (f a))

/-- Every point of this space has infinite complementary support. -/
theorem complement_infinite_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (x : escapedScaleSet f) : bitComplement x.val ∈ infiniteSupport := by
  rcases x.property with hfin | ⟨a, ha⟩
  · change (support (bitComplement x.val)).Infinite
    rw [support_bitComplement]
    exact hfin.infinite_compl
  · rw [← ha]
    exact ComplementEscape.complement_code_infiniteSupport (f a)

/-- Increasing enumeration of complements defines the obstruction map. -/
def complementEnumeration (f : BoundingIndex → ℕ → ℕ) (x : escapedScaleSet f) : ℕ → ℕ :=
  supportEnum ⟨bitComplement x.val, complement_infinite_escapedScaleSet f x⟩

/-- The obstruction map is continuous into Baire space. -/
theorem continuous_complementEnumeration (f : BoundingIndex → ℕ → ℕ) :
    Continuous (complementEnumeration f) := by
  apply continuous_supportEnum.comp
  exact (continuous_bitComplement.comp continuous_subtypeVal).subtype_mk _

/-- Domination by the original scale forces unboundedness of the complement image. -/
theorem unbounded_complementEnumeration (f : BoundingIndex → ℕ → ℕ)
    (hd : IsDominating (range f)) : IsUnbounded (range (complementEnumeration f)) := by
  rintro ⟨g, hg⟩
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  let x : escapedScaleSet f := ⟨ComplementEscape.code (f a), Or.inr (mem_range_self a)⟩
  exact ComplementEscape.complement_code_not_eventually_le (f a)
    ((hg _ (mem_range_self x)).trans hga)

/-- The unbounded continuous complement image rules out the Hurewicz property. -/
theorem not_hurewicz_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hd : IsDominating (range f)) : ¬Hurewicz (escapedScaleSet f) := by
  intro h
  exact unbounded_complementEnumeration f hd
    (h.isEventuallyBounded_range (continuous_complementEnumeration f))

/-- The escaping scale space remains concentrated on its finite-support core. -/
theorem concentrated_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hd : IsDominating (range f)) :
    ConcentratedOn (escapedScaleSet f) finiteSupport boundingNumber := by
  intro U hU hQU
  have hdisj : Disjoint Uᶜ finiteSupport := Set.disjoint_left.mpr fun _ hx hq ↦ hx (hQU hq)
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport hU.isClosed_compl.isCompact hdisj
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  have hs : escapedScaleSet f \ U ⊆ range (fun b : Iio a ↦ ComplementEscape.code (f b.val)) := by
    rintro x ⟨hx, hxU⟩
    rcases hx with hfin | ⟨b, rfl⟩
    · exact False.elim (hxU (hQU hfin))
    · let z : infiniteSupport :=
        ⟨ComplementEscape.code (f b), ComplementEscape.code_infiniteSupport (f b)⟩
      have hbg : supportEnum z ≤ᶠ[atTop] g := by
        apply Eventually.of_forall
        apply hg _ (strictMono_supportEnum z)
        rwa [rangeCode_supportEnum]
      have hba : b < a := by
        by_contra! hab
        have hab' : f a ≤ᶠ[atTop] f b := by
          rcases hab.eq_or_lt with he | hlt
          · exact Eventually.of_forall fun _ ↦ he ▸ le_rfl
          · exact (hi a b hlt).mono fun _ hn ↦ hn.le
        exact ComplementEscape.code_not_eventually_le (f b) (hbg.trans (hga.trans hab'))
      exact ⟨⟨b, hba⟩, rfl⟩
  exact (mk_le_mk_of_subset hs).trans_lt
    (mk_range_le.trans_lt (cardinal_initial_boundingIndex a))

/-- The escaping support space has exactly b points. -/
theorem cardinal_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hd : IsDominating (range f)) : #(escapedScaleSet f) = boundingNumber := by
  apply le_antisymm
  · calc
      #(escapedScaleSet f) ≤ #finiteSupport + #(range (fun a ↦ ComplementEscape.code (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + boundingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport)
        (mk_range_le.trans cardinal_boundingIndex.le)
      _ = boundingNumber := Cardinal.add_eq_right aleph0_lt_boundingNumber.le
        aleph0_lt_boundingNumber.le
  · exact (unbounded_complementEnumeration f hd).boundingNumber_le.trans mk_range_le

/-- Under b=d, an actual Cantor subspace of size d has S1(Gamma,O) but is not Hurewicz. -/
theorem exists_cantor_menger_not_hurewicz_of_bounding_eq_dominating
    (hbd : boundingNumber = dominatingNumber) :
    ∃ A : Set (ℕ → Bool), #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A := by
  obtain ⟨f, _, hi, hd⟩ := exists_increasing_dominating_scale hbd
  have hc : ConcentratedOn (escapedScaleSet f) finiteSupport dominatingNumber :=
    hbd ▸ concentrated_escapedScaleSet f hi hd
  have hs := sOne_gamma_open_of_concentrated hc countable_finiteSupport
    finiteSupport_nonempty (show finiteSupport ⊆ escapedScaleSet f from subset_union_left)
  exact ⟨escapedScaleSet f, (cardinal_escapedScaleSet f hd).trans hbd,
    hs, menger_of_sOne_gamma_open hs, not_hurewicz_escapedScaleSet f hd⟩

end TopologyByExample.ScaleSets

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.MengerNotHurewicz
section _Consolidated_016

/-!
# A ZFC Menger but non-Hurewicz real set of exact size d

The two proved cardinal cases give an actual Cantor subspace with single
gamma-to-open selection and an obstruction to Hurewicz selection. The
canonical real Cantor embedding transfers both conclusions and preserves
the exact cardinality d. No equality between cardinal characteristics is
assumed in the final real-space theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- ZFC supplies a Cantor subset of size d with S1(Gamma,O) but without Hurewicz selection. -/
theorem exists_cantor_menger_not_hurewicz_cardinal_d :
    ∃ A : Set (ℕ → Bool), #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A := by
  rcases boundingNumber_le_dominatingNumber.eq_or_lt with hbd | hbd
  · exact exists_cantor_menger_not_hurewicz_of_bounding_eq_dominating hbd
  · exact exists_cantor_menger_not_hurewicz_of_bounding_lt_dominating hbd

/-- An actual real subset of size d is Menger, even S1(Gamma,O), but not Hurewicz. -/
theorem exists_real_menger_not_hurewicz_cardinal_d :
    ∃ A : Set ℝ, #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧
        ¬Hurewicz A ∧ ¬SigmaCompactSpace A := by
  obtain ⟨A, hAc, hS, _, hH⟩ := exists_cantor_menger_not_hurewicz_cardinal_d
  let E := isEmbedding_cantorReal.homeomorphImage A
  let : ZeroDimensionalSpace A :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  have hR := sOne_gamma_open_of_continuous_surjective E E.continuous E.surjective hS
  have hn : ¬Hurewicz (cantorReal '' A) := by
    intro h
    exact hH (hurewicz_of_continuous_surjective E.symm E.symm.continuous E.symm.surjective h)
  refine ⟨cantorReal '' A, (mk_image_eq isEmbedding_cantorReal.injective).trans hAc,
    hR, menger_of_sOne_gamma_open hR, hn, ?_⟩
  intro h
  exact hn hurewicz_of_sigmaCompact

end TopologyByExample.ScaleSets

end
end _Consolidated_016
