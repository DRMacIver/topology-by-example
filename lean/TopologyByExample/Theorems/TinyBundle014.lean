/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.TinyBundle007

/-!
# `TopologyByExample.Theorems.TinyBundle014`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DoubleJonesMetacompact
section _Consolidated_001

/-!
# Point-finite neighbourhoods in the double Jones construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A closed surjective image of a space with a point-finite assignment of open
neighbourhoods is metacompact. -/
theorem metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (q : X → Y)
    (hq : IsClosedMap q) (hs : Function.Surjective q) (A : X → Set X)
    (ho : ∀ x, IsOpen (A x)) (hm : ∀ x, x ∈ A x) (hf : ∀ x, {z | x ∈ A z}.Finite) :
    MetacompactSpace Y := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hex (y : Y) := mem_sUnion.mp (hU ▸ mem_univ y : y ∈ ⋃₀ U)
  choose u hu hyu using hex
  let B (y : Y) := kernImage q (⋃ x ∈ q ⁻¹' {y}, A x) ∩ u y
  have hB y : IsOpen (B y) := (isClosedMap_iff_kernImage.mp hq
    (isOpen_biUnion fun x _ ↦ ho x)).inter (hUo _ (hu y))
  have hBy y : y ∈ B y := ⟨fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hm x⟩, hyu y⟩
  refine ⟨range B, forall_mem_range.mpr hB, eq_univ_of_forall (fun y ↦
    mem_sUnion_of_mem (hBy y) (mem_range_self y)), ?_, ?_⟩
  · intro y
    obtain ⟨x, rfl⟩ := hs y
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (((hf x).image q).image B).subset
    rintro _ ⟨⟨_, z, rfl⟩, hz, rfl⟩
    obtain ⟨w, hw, hxw⟩ := mem_iUnion₂.mp (hz.1 (show q x = q x from rfl))
    exact ⟨z, ⟨w, hxw, hw⟩, rfl⟩
  · rintro _ ⟨y, rfl⟩
    exact ⟨u y, hu y, inter_subset_right⟩

namespace DoubleJones.Data
variable {Y : Type*} [TopologicalSpace Y]

/-- Point-finite open neighbourhoods on the level space give metacompactness
of the double Jones space for any two closed disjoint gluing sets. -/
theorem metacompactSpace_of_pointFinite_neighbourhoods (d : Data Y)
    (A : Y → Set Y) (ho : ∀ y, IsOpen (A y)) (hm : ∀ y, y ∈ A y)
    (hf : ∀ y, {z | y ∈ A z}.Finite) : MetacompactSpace (Space d) := by
  let V : Raw Y → Set (Raw Y)
    | .layer n y => Raw.layer n '' A y
    | _ => univ
  apply metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods
    d.quotient d.isClosedMap d.surjective_quotient V
  · rintro (_ | _ | ⟨n, y⟩)
    exacts [isOpen_univ, isOpen_univ, Raw.isOpenMap_layer n _ (ho y)]
  · rintro (_ | _ | ⟨n, y⟩)
    exacts [mem_univ _, mem_univ _, mem_image_of_mem _ (hm y)]
  · rintro (_ | _ | ⟨n, y⟩)
    · apply (show ({Raw.neg, Raw.pos} : Set (Raw Y)).Finite by simp).subset
      rintro (_ | _ | ⟨m, z⟩) h <;> simp_all [V]
    · apply (show ({Raw.neg, Raw.pos} : Set (Raw Y)).Finite by simp).subset
      rintro (_ | _ | ⟨m, z⟩) h <;> simp_all [V]
    · apply (((hf y).image (Raw.layer n)).insert Raw.neg |>.insert Raw.pos).subset
      rintro (_ | _ | ⟨m,z⟩) h
      · simp
      · simp
      · obtain ⟨w, hw, hh⟩ := h
        obtain ⟨rfl, rfl⟩ := Raw.layer.inj hh
        exact Or.inr (Or.inr ⟨z, hw, rfl⟩)

end DoubleJones.Data
end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.FanCardinality
section _Consolidated_002

/-!
# Cardinality of the punctured Knaster–Kuratowski fan

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal
namespace TopologyByExample.FanCardinality
open KnasterKuratowski

/-- Irrational heights on one nonendpoint leg already give continuum many points. -/
theorem punctured : CardinalityContinuum PuncturedKnasterKuratowskiFan := by
  unfold CardinalityContinuum
  apply le_antisymm
  · exact (mk_set_le _).trans_eq (by simp [mk_prod, mk_real, continuum_mul_self])
  · obtain ⟨c, hc, hce, _⟩ := exists_not_mem_endpoints zero_mem_cantorSet one_pos
    let H : Set ℝ := Ioo (0 : ℝ) (1 / 2) \ range ((↑) : ℚ → ℝ)
    have hH : #H = 𝔠 := by
      dsimp [H]
      have hi : (Ioo (0 : ℝ) (1 / 2)).Infinite := aleph0_le_mk_set.1 (by
        rw [mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)]
        exact aleph0_le_continuum)
      rw [mk_sdiff_eq_left hi]
      · exact mk_Ioo_real (by norm_num)
      · rw [mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)]
        exact (le_aleph0_iff_set_countable.2 (countable_range _)).trans_lt aleph0_lt_continuum
    let f : H → PuncturedKnasterKuratowskiFan := fun y =>
      ⟨legPoint (c, y), ⟨(c, y),
        ⟨hc, Ioo_subset_Ico_self y.property.1, iff_of_false hce y.property.2⟩, rfl⟩⟩
    have hf : Function.Injective f := by
      intro y z h
      exact Subtype.ext (congrArg (fun x : PuncturedKnasterKuratowskiFan => x.val.2) h)
    exact hH ▸ mk_le_of_injective hf

end TopologyByExample.FanCardinality
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SelectionImages
section _Consolidated_003

/-!
# Baire-space images of Hurewicz and Menger spaces

Every continuous Baire-space image of a Hurewicz space is eventually bounded;
every such image of a Menger space is not dominating. Increasing covers by
finite-coordinate bounds give the actual witnesses. The gamma-cover argument
passes to distinct selected unions, so repeated enumerated sets cannot create
a spurious eventual bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

/-- A uniform bound on a finite initial segment of a Baire-space-valued map. -/
def prefixBound (f : X → ℕ → ℕ) (n m : ℕ) : Set X := {x | ∀ i ≤ n, f x i ≤ m}

omit [TopologicalSpace X] in
/-- Increasing the bound enlarges the prefix set. -/
theorem prefixBound_mono (f : X → ℕ → ℕ) (n : ℕ) : Monotone (prefixBound f n) := by
  intro m k h x hx i hi
  exact (hx i hi).trans h

/-- Finite-coordinate bound sets of continuous Baire-space maps are open. -/
theorem isOpen_prefixBound {f : X → ℕ → ℕ} (hf : Continuous f) (n m : ℕ) :
    IsOpen (prefixBound f n m) := by
  have he : prefixBound f n m = ⋂ i ∈ Finset.range (n + 1), {x | f x i ≤ m} := by
    ext x
    simp only [prefixBound, mem_ofPred_eq, mem_iInter, Finset.mem_range, Nat.lt_succ_iff]
  rw [he]
  exact isOpen_biInter_finset fun i _ ↦
    (isOpen_discrete {k : ℕ | k ≤ m}).preimage ((continuous_apply i).comp hf)

omit [TopologicalSpace X] in
/-- Every point satisfies some bound on each finite initial segment. -/
theorem exists_mem_prefixBound (f : X → ℕ → ℕ) (n : ℕ) (x : X) :
    ∃ m, x ∈ prefixBound f n m := by
  exact ⟨(Finset.range (n + 1)).sup (f x), fun i hi ↦
    Finset.le_sup (f := f x) (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))⟩

omit [TopologicalSpace X] in
/-- An unbounded evaluation coordinate prevents every later prefix cover from being finite. -/
theorem noFiniteSubcover_prefixBound {f : X → ℕ → ℕ} {j n : ℕ}
    (hj : ¬BddAbove (range fun x ↦ f x j)) (hjn : j ≤ n) :
    NoFiniteSubcover (range (prefixBound f n)) := by
  intro F hF he
  obtain ⟨m, hm⟩ := exists_bound_finite_subfamily (prefixBound_mono f n) F hF
  apply hj
  refine ⟨m, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact hm (he.symm ▸ mem_univ x) j hjn

/-- Above an unbounded coordinate, prefix bounds form a nontrivial open cover. -/
theorem isOpenCover_prefixBound {f : X → ℕ → ℕ} (hf : Continuous f) {j n : ℕ}
    (hj : ¬BddAbove (range fun x ↦ f x j)) (hjn : j ≤ n) :
    IsOpenCover (range (prefixBound f n)) := by
  refine ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨m, hm⟩ := exists_mem_prefixBound f n x
    exact ⟨_, mem_range_self m, hm⟩
  · rintro ⟨m, hm⟩
    apply hj
    refine ⟨m, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact (show x ∈ prefixBound f n m from hm.symm ▸ mem_univ x) j hjn
  · rintro _ ⟨m, rfl⟩
    exact isOpen_prefixBound hf n m

omit [TopologicalSpace X] in
/-- Pointwise bounded Baire-space images have a common eventual bound. -/
theorem isEventuallyBounded_range_of_pointwise {f : X → ℕ → ℕ}
    (hf : ∀ n, BddAbove (range fun x ↦ f x n)) : IsEventuallyBounded (range f) := by
  choose g hg using hf
  refine ⟨g, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact Eventually.of_forall fun n ↦ hg n (mem_range_self x)

/-- Every continuous image of a Hurewicz space in Baire space is eventually bounded. -/
theorem Hurewicz.isEventuallyBounded_range (hX : Hurewicz X)
    {f : X → ℕ → ℕ} (hf : Continuous f) : IsEventuallyBounded (range f) := by
  classical
  by_cases hpoint : ∀ n, BddAbove (range fun x ↦ f x n)
  · exact isEventuallyBounded_range_of_pointwise hpoint
  push Not at hpoint
  obtain ⟨j, hj⟩ := hpoint
  let 𝒰 (n : ℕ) := range (prefixBound f (n + j))
  have h𝒰 (n : ℕ) : IsOpenCover (𝒰 n) :=
    isOpenCover_prefixBound hf hj (Nat.le_add_left _ _)
  have hn (n : ℕ) : NoFiniteSubcover (𝒰 n) :=
    noFiniteSubcover_prefixBound hj (Nat.le_add_left _ _)
  obtain ⟨F, hF, hγ⟩ := hX 𝒰 h𝒰 hn
  let U (n : ℕ) := ⋃₀ (↑(F n) : Set (Set X))
  choose g hg using fun n ↦
    exists_bound_finite_subfamily (prefixBound_mono f (n + j)) (F n) (hF n)
  obtain ⟨e, he, hie⟩ := exists_strictMono_injective_subsequence hγ.2.infinite
  refine ⟨fun n ↦ g (e n), ?_⟩
  rintro _ ⟨x, rfl⟩
  have hx := hγ.2.eventually_mem_of_injective (fun n ↦ mem_range_self (e n)) hie x
  filter_upwards [hx] with n hx
  exact hg (e n) hx n ((he.id_le n).trans (Nat.le_add_right _ _))

/-- Every continuous image of a Menger space in Baire space is not dominating. -/
theorem Menger.not_isDominating_range (hX : Menger X)
    {f : X → ℕ → ℕ} (hf : Continuous f) : ¬IsDominating (range f) := by
  classical
  intro hdom
  by_cases hpoint : ∀ n, BddAbove (range fun x ↦ f x n)
  · exact hdom.isUnbounded (isEventuallyBounded_range_of_pointwise hpoint)
  push Not at hpoint
  obtain ⟨j, hj⟩ := hpoint
  let 𝒰 (n : ℕ) := range (prefixBound f (n + j))
  have h𝒰 (n : ℕ) : IsOpenCover (𝒰 n) :=
    isOpenCover_prefixBound hf hj (Nat.le_add_left _ _)
  obtain ⟨F, hF, hc⟩ := hX.frequently_finite_selections h𝒰
  choose g hg using fun n ↦
    exists_bound_finite_subfamily (prefixBound_mono f (n + j)) (F n) (hF n)
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hdom (fun n ↦ g n + 1)
  obtain ⟨n, hn, hxn⟩ := ((hc x).and_eventually hx).exists
  have hle := hg n hn n (Nat.le_add_right _ _)
  exact Nat.not_succ_le_self _ (hxn.trans hle)

/-- An unbounded Baire-space subspace cannot be Hurewicz. -/
theorem not_hurewicz_of_unbounded {F : Set (ℕ → ℕ)} (hF : IsUnbounded F) :
    ¬Hurewicz F := by
  intro h
  apply hF
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using
    h.isEventuallyBounded_range continuous_subtypeVal

/-- A dominating Baire-space subspace cannot be Menger. -/
theorem not_menger_of_dominating {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    ¬Menger F := by
  intro h
  apply h.not_isDominating_range continuous_subtypeVal
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using hF

end TopologyByExample.SelectionPrinciples
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.GammaImplications
section _Consolidated_004

/-!
# Gamma-cover implications and small-cardinal selections

Increasing finite unions of a countable cover without finite subcovers form
a gamma cover. Consequently single selection from gamma covers gives the
corresponding finite-union selection from open covers on Lindelöf spaces.
Below the bounding number one can select a gamma family from gamma covers;
below the dominating number one can select an open cover from gamma covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

/-- The finite initial unions of an enumerated cover form a gamma cover. -/
theorem gammaCovers_initial_unions {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰)
    (hn : NoFiniteSubcover 𝒰) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰)
    (hc : ∀ x, ∃ n, x ∈ U n) :
    range (fun k ↦ ⋃₀ (↑(initialSelection U k) : Set (Set X))) ∈ gammaCovers X := by
  have hF (k : ℕ) := initialSelection_subset hU k
  have hg := isGammaCover_range_of_eventually
    (fun k ↦ ⋃₀ (↑(initialSelection U k) : Set (Set X)))
    (fun k ↦ hn _ (hF k)) (by
      intro x
      obtain ⟨j, hx⟩ := hc x
      filter_upwards [eventually_ge_atTop j] with k hk
      exact mem_sUnion_initialSelection hk hx)
  refine ⟨⟨hg.toIsCover, ?_⟩, hg⟩
  rintro _ ⟨k, rfl⟩
  exact isOpen_sUnion_selection h𝒰 (hF k)

/-- Single gamma-cover selection yields finite-union selection from open covers. -/
theorem uFinite_open_of_sOne_gamma [LindelofSpace X] {ℬ : Set (Set (Set X))}
    (h : SOne (gammaCovers X) ℬ) : UFinite (openCovers X) ℬ := by
  intro 𝒰 h𝒰 hn
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  let V (n k : ℕ) := ⋃₀ (↑(initialSelection (U n) k) : Set (Set X))
  have hV (n : ℕ) : range (V n) ∈ gammaCovers X :=
    gammaCovers_initial_unions (h𝒰 n) (hn n) (hU n) (hc n)
  obtain ⟨W, hW, hout⟩ := h (fun n ↦ range (V n)) hV
  choose k hk using hW
  refine ⟨fun n ↦ initialSelection (U n) (k n),
    fun n ↦ initialSelection_subset (hU n) _, ?_⟩
  have he : (fun n ↦ V n (k n)) = W := funext hk
  change range (fun n ↦ V n (k n)) ∈ ℬ
  rwa [he]

/-- On Lindelöf spaces, single gamma-to-gamma selection implies Hurewicz selection. -/
theorem hurewicz_of_sOne_gamma_gamma [LindelofSpace X]
    (h : SOne (gammaCovers X) (gammaCovers X)) : Hurewicz X :=
  uFinite_open_of_sOne_gamma h

/-- On Lindelöf spaces, single gamma-to-open selection implies Menger selection. -/
theorem menger_of_sOne_gamma_open [LindelofSpace X]
    (h : SOne (gammaCovers X) (openCovers X)) : Menger X :=
  menger_of_uFinite_open_open (uFinite_open_of_sOne_gamma h)

omit [TopologicalSpace X] in
/-- Each gamma cover admits a distinct countable sequence of its members. -/
theorem IsGammaCover.exists_injective_sequence {𝒰 : Set (Set X)} (h𝒰 : IsGammaCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ Function.Injective U := by
  let e := h𝒰.infinite.natEmbedding 𝒰
  exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property,
    Subtype.val_injective.comp e.injective⟩

/-- Below b, single selections from gamma covers can still form a gamma cover. -/
theorem sOne_gamma_gamma_of_cardinal_lt_boundingNumber (hX : #X < boundingNumber) :
    SOne (gammaCovers X) (gammaCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  have he (x : X) (n : ℕ) : ∃ k, ∀ m ≥ k, x ∈ U n m :=
    eventually_atTop.mp ((h𝒰 n).2.eventually_mem_of_injective (hU n) (hi n) x)
  choose f hf using he
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (mk_range_le.trans_lt hX :
    #(range f) < boundingNumber)
  have hc (x : X) : ∀ᶠ n in atTop, x ∈ U n (g n) := by
    filter_upwards [hg (f x) (mem_range_self x)] with n hn
    exact hf x n (g n) hn
  have hproper (n : ℕ) : U n (g n) ≠ Set.univ := fun h ↦
    (h𝒰 n).1.not_univ (h ▸ hU n (g n))
  have hγ := isGammaCover_range_of_eventually (fun n ↦ U n (g n)) hproper hc
  refine ⟨fun n ↦ U n (g n), fun n ↦ hU n (g n), ⟨⟨hγ.toIsCover, ?_⟩, hγ⟩⟩
  rintro _ ⟨n, rfl⟩
  exact (h𝒰 n).1.isOpen _ (hU n (g n))

/-- Below d, single selections from gamma covers can cover the space. -/
theorem sOne_gamma_open_of_cardinal_lt_dominatingNumber (hX : #X < dominatingNumber) :
    SOne (gammaCovers X) (openCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  have he (x : X) (n : ℕ) : ∃ k, ∀ m ≥ k, x ∈ U n m :=
    eventually_atTop.mp ((h𝒰 n).2.eventually_mem_of_injective (hU n) (hi n) x)
  choose f hf using he
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hX :
    #(range f) < dominatingNumber)
  refine ⟨fun n ↦ U n (g n), fun n ↦ hU n (g n), ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro x
    have hex : ∃ n, f x n ≤ g n := by
      by_contra! h
      exact hg (f x) (mem_range_self x) (Eventually.of_forall fun n ↦ (h n).le)
    obtain ⟨n, hn⟩ := hex
    exact ⟨_, mem_range_self n, hf x n (g n) hn⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hU n (g n))
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hU n (g n))

end TopologyByExample.SelectionPrinciples
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.NoetherianParacompact
section _Consolidated_005

/-!
# Hereditary paracompactness in hyperconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- All subspaces of a Noetherian space are paracompact. -/
theorem hereditarilyParacompactSpace_of_noetherianSpace [NoetherianSpace X] :
    HereditarilyParacompactSpace X :=
  ⟨fun _ ↦ paracompactSpace_of_compactSpace⟩

/-- Hyperconnected hereditarily paracompact spaces are Noetherian. -/
theorem noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace
    [HereditarilyParacompactSpace X] [PreirreducibleSpace X] : NoetherianSpace X := by
  apply (noetherianSpace_iff_opens X).mpr
  intro U
  have : ParacompactSpace U := HereditarilyParacompactSpace.out (U : Set X)
  have : PreirreducibleSpace U := U.isOpen.isOpenEmbedding_subtypeVal.preirreducibleSpace
  have : CountablyCompactSpace U :=
    countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
  exact isCompact_iff_compactSpace.mpr compactSpace_of_paracompactSpace_of_countablyCompactSpace

end TopologyByExample
end

end _Consolidated_005
