/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPoint
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals
public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Spaces.NovakScattered
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.OrdinalFan
import all TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.PengWu
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Spaces.SparseTwin033
public import TopologyByExample.Spaces.SparseTwin049
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
import all TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CompactOpenPermutations
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.ExactCardinalityTransfers
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.LeafBundle032`

Sparse DAG bundle of 23 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BingExampleGShrinking
section _Consolidated_001

/-!
# Normal spaces whose non-isolated points form a closed discrete set are shrinking

If `N` is a closed discrete set containing every non-isolated point of a normal space, every open
cover has a shrinking.  Apply this to Bing's Example G, where `N` is the set of principal points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatV2

variable {X : Type*} [TopologicalSpace X]

/-- A normal space with a closed discrete set containing all non-isolated points is shrinking. -/
theorem shrinkingSpace_of_normal_of_isolated [NormalSpace X] (N : Set X)
    (hNd : ∀ T ⊆ N, IsClosed T) (hiso : ∀ x ∉ N, IsOpen ({x} : Set X)) : ShrinkingSpace X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hcov : ∀ x : X, ∃ u ∈ U, x ∈ u := fun x ↦
    mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hU]; trivial)
  choose f hfU hxf using hcov
  -- the points of `N` assigned to each member
  have hV : ∀ u ∈ U, ∃ V : Set X, IsOpen V ∧ {x ∈ N | f x = u} ⊆ V ∧ closure V ⊆ u := fun u hu ↦
    normal_exists_closure_subset (hNd _ fun x hx ↦ hx.1) (hUo u hu) fun x hx ↦ hx.2 ▸ hxf x
  choose! V hVo hNV hVcl using hV
  let R : Set X := (⋃ u ∈ U, V u)ᶜ
  have hRN : ∀ r ∈ R, r ∉ N := fun r hr hrN ↦
    hr (mem_iUnion₂.mpr ⟨f r, hfU r, hNV (f r) (hfU r) ⟨hrN, rfl⟩⟩)
  let T : Set X → Set X := fun u ↦ {r ∈ R | f r = u}
  have hTo : ∀ u, IsOpen (T u) := fun u ↦ by
    refine isOpen_iff_forall_mem_open.mpr fun r hr ↦ ⟨{r}, ?_, hiso r (hRN r hr.1), rfl⟩
    rintro _ rfl
    exact hr
  have hTc : ∀ u, closure (T u) ⊆ T u := by
    intro u y hy
    by_cases hyN : y ∈ N
    · exfalso
      have hyV : y ∈ V (f y) := hNV (f y) (hfU y) ⟨hyN, rfl⟩
      obtain ⟨r, hrV, hrT⟩ := mem_closure_iff.mp hy (V (f y)) (hVo (f y) (hfU y)) hyV
      exact hrT.1 (mem_iUnion₂.mpr ⟨f y, hfU y, hrV⟩)
    · obtain ⟨r, hr, hrT⟩ := mem_closure_iff.mp hy {y} (hiso y hyN) rfl
      obtain rfl : r = y := hr
      exact hrT
  refine ⟨fun u ↦ V u ∪ T u, fun u hu ↦ ⟨(hVo u hu).union (hTo u), ?_⟩, fun x ↦ ?_⟩
  · rw [closure_union]
    refine union_subset (hVcl u hu) ((hTc u).trans ?_)
    rintro r ⟨-, rfl⟩
    exact hxf r
  · by_cases hx : x ∈ R
    · exact ⟨f x, hfU x, Or.inr ⟨hx, rfl⟩⟩
    · obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp (not_not.mp hx)
      exact ⟨u, hu, Or.inl hxu⟩

end TopologyByExample.SatV2

namespace TopologyByExample.BingExampleG

/-- **Bing's Example G is shrinking**: it is normal and its non-isolated points form a closed
discrete set. -/
theorem shrinkingSpace : ShrinkingSpace Space := by
  have hd : DiscreteTopology (range point) :=
    isDiscrete_iff_discreteTopology.mp isDiscrete_principals
  have hc := isClosed_principals
  refine SatV2.shrinkingSpace_of_normal_of_isolated (range point) (fun T hT ↦ ?_)
    (fun x hx ↦ isOpen_singleton_of_not_principal hx)
  have h1 : IsClosed ((↑) ⁻¹' T : Set (range point)) := isClosed_discrete _
  have h2 := hc.isClosedEmbedding_subtypeVal.isClosedMap _ h1
  rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hT] at h2

end TopologyByExample.BingExampleG

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CardinalArithmeticCases
section _Consolidated_002

/-!
# Conditional cardinal arithmetic for source representatives

The statements are hypotheses, not additional Lean axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.CardinalArithmeticCases

/-- The power of aleph one is at least the continuum. -/
theorem continuum_le_power_aleph_one : continuum.{0} ≤ 2 ^ (aleph 1 : Cardinal.{0}) := by
  rw [← two_power_aleph0]
  exact power_le_power_left two_ne_zero (aleph0_le_aleph _)

/-- Failure of the power equality means that the power is strictly larger. -/
theorem power_ne_iff_lt : 2 ^ (aleph 1 : Cardinal.{0}) ≠ continuum ↔
    continuum < 2 ^ (aleph 1 : Cardinal.{0}) :=
  ⟨fun h => lt_of_le_of_ne continuum_le_power_aleph_one h.symm, fun h => h.ne'⟩

/-- Continuum equal to the power of aleph one rules out CH. -/
theorem power_aleph_one_implies_not_ch (h : 2 ^ (aleph 1 : Cardinal.{0}) = continuum) :
    continuum.{0} ≠ aleph 1 := by
  intro hc
  exact (cantor (aleph 1 : Cardinal.{0})).ne' (h.trans hc)

/-- Continuum equal to aleph two rules out CH. -/
theorem aleph_two_implies_not_ch (h : continuum.{0} = aleph 2) :
    continuum.{0} ≠ aleph 1 := by
  intro hc
  have hlt : (aleph 1 : Cardinal.{0}) < aleph 2 := aleph_lt_aleph.mpr (by norm_num)
  exact hlt.ne (hc.symm.trans h)

/-- Continuum greater than aleph two rules out CH. -/
theorem above_aleph_two_implies_not_ch (h : (aleph 2 : Cardinal.{0}) < continuum) :
    continuum.{0} ≠ aleph 1 := by
  intro hc
  rw [hc] at h
  exact (not_lt_of_ge (aleph_le_aleph.mpr (by norm_num))) h

/-- Strictly exceeding aleph two excludes equality to aleph two. -/
theorem above_aleph_two_implies_not_eq (h : (aleph 2 : Cardinal.{0}) < continuum) :
    continuum.{0} ≠ aleph 2 := h.ne'

/-- The lexicographic ordinal integer power has continuum size under the power equality. -/
theorem lexicographic_continuum (h : 2 ^ (aleph 1 : Cardinal.{0}) = continuum) :
    CardinalityContinuum LexicographicIntegerOmegaOne :=
  LexicographicIntegerOmegaOne.cardinality_continuum_iff.mpr h

/-- The lexicographic ordinal integer power does not have continuum size otherwise. -/
theorem lexicographic_not_continuum (h : 2 ^ (aleph 1 : Cardinal.{0}) ≠ continuum) :
    ¬ CardinalityContinuum LexicographicIntegerOmegaOne :=
  fun hc => h (LexicographicIntegerOmegaOne.cardinality_continuum_iff.mp hc)

/-- The aleph-two Fortissimo space has continuum size when continuum is aleph two. -/
theorem fortissimo_continuum (h : continuum.{0} = aleph 2) :
    CardinalityContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  FortissimoCardinalities.alephTwo_continuum_iff.mpr h

/-- The aleph-two Fortissimo space does not have continuum size otherwise. -/
theorem fortissimo_not_continuum (h : continuum.{0} ≠ aleph 2) :
    ¬ CardinalityContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  fun hc => h (FortissimoCardinalities.alephTwo_continuum_iff.mp hc)

/-- The aleph-two Fortissimo space is smaller than continuum exactly under the strict comparison. -/
theorem fortissimo_less (h : (aleph 2 : Cardinal.{0}) < continuum) :
    CardinalityLessThanContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  FortissimoCardinalities.alephTwo_less_iff.mpr h

/-- The aleph-two Fortissimo space is not smaller than continuum when that comparison fails. -/
theorem fortissimo_not_less (h : ¬ (aleph 2 : Cardinal.{0}) < continuum) :
    ¬ CardinalityLessThanContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  fun hc => h (FortissimoCardinalities.alephTwo_less_iff.mp hc)

end TopologyByExample.CardinalArithmeticCases

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CardinalitySpaceCoverage
section _Consolidated_003

/-!
# Countability of further spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal
namespace TopologyByExample.CardinalitySpaceCoverage

/-- The Cantor space is uncountable. -/
theorem cantor_not_countable : ¬ Countable (ℕ → Bool) := by
  intro h
  have hc := mk_le_aleph0 (α := ℕ → Bool)
  rw [← power_def, mk_bool, mk_nat, two_power_aleph0] at hc
  exact (not_le_of_gt aleph0_lt_continuum) hc

/-- The prime spectrum of the integers is countable. -/
theorem primeIdeal_countable : Countable (PrimeSpectrum ℤ) := by
  have h : Function.Injective (fun I : Ideal ℤ => Submodule.IsPrincipal.generator I) := by
    intro I J hij
    change Submodule.IsPrincipal.generator I = Submodule.IsPrincipal.generator J at hij
    rw [← Ideal.span_singleton_generator I, ← Ideal.span_singleton_generator J, hij]
  let : Countable (Ideal ℤ) := h.countable
  exact (show Function.Injective (fun p : PrimeSpectrum ℤ => p.asIdeal) from
    fun _ _ h => PrimeSpectrum.ext h).countable

/-- The interlocking interval space is uncountable. -/
theorem interlocking_not_countable : ¬ Countable InterlockingInterval := by
  intro h
  let f : Ioo (0 : ℝ) 1 → InterlockingInterval :=
    fun x => InterlockingInterval.mk x 0 (by simpa using x.property.1)
      (by simpa using x.property.2)
  have hf : Function.Injective f := by
    intro x y hxy
    exact Subtype.ext (congrArg InterlockingInterval.toReal hxy)
  let : Countable (Ioo (0 : ℝ) 1) := hf.countable
  have hc := mk_le_aleph0 (α := Ioo (0 : ℝ) 1)
  rw [mk_Ioo_real (by norm_num)] at hc
  exact (not_le_of_gt aleph0_lt_continuum) hc

/-- The right order topology on the reals has an uncountable underlying set. -/
theorem rightOrderReals_not_countable : ¬ Countable (Topology.WithUpper ℝ) := by
  change ¬ Countable ℝ
  exact not_countable (α := ℝ)

/-- The chosen bounded right order example has countably many points. -/
theorem rightOrderBounded_countable : Countable (Topology.WithUpper (WithTop ℕ)) := by
  change Countable (WithTop ℕ)
  infer_instance

/-- The open extension of the indiscrete pair is countable. -/
theorem openExtensionPair_countable : Countable (OpenExtension (WithTopology Bool ⊤)) := by
  let : Countable (WithTopology Bool ⊤) :=
    (WithTopology.equiv Bool ⊤).injective.countable
  infer_instance

/-- The closed extension of the indiscrete pair is countable. -/
theorem closedExtensionPair_countable : Countable (ClosedExtension (WithTopology Bool ⊤)) := by
  let : Countable (WithTopology Bool ⊤) :=
    (WithTopology.equiv Bool ⊤).injective.countable
  infer_instance

end TopologyByExample.CardinalitySpaceCoverage

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CofiniteSymmetry
section _Consolidated_004

/-!
# Symmetrizing a cofinite space of arbitrary cardinality

Use countably many levels of a well order with a top. Every nonempty
set passing the ball test contains all sufficiently high levels. On
each level the points of countable cofinality detect infinite sets of
missing coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

private theorem tests (I : Type*) [LinearOrder I] [WellFoundedLT I] [OrderTop I] :
    ∃ R : ℕ → I → Set I, (∀ a, Antitone fun n ↦ R n a) ∧
      (∀ a b, ∀ᶠ n in atTop, b ∉ R n a) ∧
      ∀ s : Set I, s.Infinite → ∃ a, ∀ n, (s ∩ R n a).Nonempty := by
  classical
  let Ladder (a : I) (f : ℕ → I) :=
    Monotone f ∧ (∀ n, f n < a) ∧ ∀ b < a, ∃ n, b < f n
  have chooseCut (a : I) : ∃ g : ℕ → I, Monotone g ∧
      (∀ b < a, ∃ n, b < g n) ∧ ((∃ f, Ladder a f) → ∀ n, g n < a) := by
    by_cases h : ∃ f, Ladder a f
    · obtain ⟨f, hm, hl, he⟩ := h
      exact ⟨f, hm, he, fun _ ↦ hl⟩
    exact ⟨fun _ ↦ a, monotone_const, fun b hb ↦ ⟨0, hb⟩, fun he ↦ (h he).elim⟩
  choose g hm he hl using chooseCut
  refine ⟨fun n a ↦ Ioo (g a n) a, fun a _ _ h ↦ Ioo_subset_Ioo (hm a h) le_rfl,
    fun a b ↦ ?_, fun s hs ↦ ?_⟩
  · by_cases h : b < a
    · obtain ⟨n, hn⟩ := he a b h
      exact (eventually_ge_atTop n).mono fun m h hb ↦ (hn.trans_le (hm a h)).not_ge hb.1.le
    exact Eventually.of_forall fun _ hb ↦ h hb.2
  let : Infinite s := hs.to_subtype
  obtain ⟨f, hf | hf⟩ := Infinite.exists_strictMono_or_strictAnti s
  · let A : Set I := {a | ∀ n, (f n).val ≤ a}
    have hA : A.Nonempty := ⟨⊤, fun _ ↦ le_top⟩
    let a := wellFounded_lt.min A hA
    have ha : a ∈ A := wellFounded_lt.min_mem A hA
    have hab (n) : (f n).val < a := lt_of_lt_of_le (hf (Nat.lt_succ_self n)) (ha _)
    have hco (b : I) (hb : b < a) : ∃ n, b < (f n).val := by
      by_contra! hn
      exact wellFounded_lt.not_lt_min A (show b ∈ A from hn) hb
    have hL : Ladder a (fun n ↦ (f n).val) :=
      ⟨fun _ _ h ↦ hf.monotone h, hab, hco⟩
    refine ⟨a, fun n ↦ ?_⟩
    obtain ⟨k, hk⟩ := hco _ (hl a ⟨_, hL⟩ n)
    exact ⟨_, (f k).property, hk, hab k⟩
  exact (not_strictAnti_of_wellFoundedLT f hf).elim

private theorem via_levels {I : Type*} [LinearOrder I] [WellFoundedLT I] [OrderTop I]
    (e : X ≃ ℕ × I) : Develop.Symmetrizable X := by
  obtain ⟨R, hm, he, ht⟩ := tests I
  let l (x : X) := (e x).1
  let c (x : X) := (e x).2
  let B (n : ℕ) (x : X) := {y | x = y ∨ n ≤ l x ∨ n ≤ l y ∨
    c y ∈ R n (c x) ∨ c x ∈ R n (c y)}
  have hd (x y : X) (h : x ≠ y) : ∀ᶠ n in atTop, y ∉ B n x := by
    filter_upwards [eventually_gt_atTop (l x), eventually_gt_atTop (l y),
      he (c x) (c y), he (c y) (c x)] with n hx hy hxy hyx
    simp [B, h, hx.not_ge, hy.not_ge, hxy, hyx]
  refine ⟨B, fun _ _ ↦ Or.inl rfl, ?_, ?_, ?_, fun U ↦ ?_⟩
  · intro n x y h
    simp only [B, mem_ofPred_eq] at *
    exact h.elim (fun h ↦ Or.inl h.symm) fun h ↦ Or.inr (by tauto)
  · rintro x n m h y (h' | hx | hy | hxy | hyx)
    · exact Or.inl h'
    · exact Or.inr (Or.inl (h.trans hx))
    · exact Or.inr (Or.inr (Or.inl (h.trans hy)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl (hm _ h hxy))))
    exact Or.inr (Or.inr (Or.inr (Or.inr (hm _ h hyx))))
  · intro x y h
    by_contra hn
    obtain ⟨n, hn⟩ := (hd x y hn).exists
    exact hn (h n)
  rw [HasCofiniteTopology.out]
  constructor
  · intro h x hx
    obtain ⟨n, hn⟩ := ((eventually_all_finite (h ⟨x, hx⟩)).mpr fun y hy ↦
      hd x y (fun h ↦ hy (h ▸ hx))).exists
    exact ⟨n, fun y hy ↦ by_contra fun h ↦ hn y h hy⟩
  rintro h ⟨x, hx⟩
  obtain ⟨n, hn⟩ := h x hx
  have hf : (c '' Uᶜ).Finite := by
    by_contra hi
    obtain ⟨a, ha⟩ := ht _ hi
    obtain ⟨w, hw⟩ := e.surjective (n, a)
    have hwU : w ∈ U := hn (Or.inr (Or.inr (Or.inl (by simp [l, hw]))))
    obtain ⟨m, hm⟩ := h w hwU
    obtain ⟨_, ⟨y, hy, rfl⟩, hR⟩ := ha m
    exact hy (hm (Or.inr (Or.inr (Or.inr (Or.inl (by simpa [c, hw] using hR))))))
  refine Set.Finite.of_injOn (f := e) ?_ e.injective.injOn ((finite_Iio n).prod hf)
  exact fun y hy ↦ ⟨lt_of_not_ge fun h ↦ hy (hn (Or.inr (Or.inr (Or.inl h)))),
    mem_image_of_mem _ hy⟩

/-- Every cofinite space is symmetrizable, regardless of cardinality. -/
theorem symmetrizable : Develop.Symmetrizable X := by
  classical
  cases finite_or_infinite X with
  | inl h =>
    refine ⟨fun _ x ↦ {x}, by simp, ?_, fun _ ↦ antitone_const, ?_, fun U ↦ ?_⟩
    · simp [eq_comm]
    · simp [eq_comm]
    rw [HasCofiniteTopology.out]
    simp [Set.toFinite]
  | inr h =>
    let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
    have : WellFoundedLT X := IsWellOrder.wf (r := WellOrderingRel)
    have he : #X = #(ℕ × WithTop X) := by
      change #X = #(ℕ × Option X)
      rw [mk_prod, lift_uzero, mk_nat, lift_aleph0, mk_option, mk_add_one_eq, aleph0_mul_mk_eq]
    exact via_levels (Cardinal.eq.mp he).some

/-- A cofinite space in which every retract is closed must be finite. -/
theorem finite_of_closedRetracts [h : ClosedRetracts X] : Finite X := by
  classical
  by_contra! hinf
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let f : X → X := fun x ↦ if x = a then b else x
  have hc : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ (HasCofiniteTopology.out _).mpr fun ⟨x, hx⟩ ↦ ?_
    have hf := (HasCofiniteTopology.out U).mp hu ⟨f x, hx⟩
    apply (hf.insert a).subset
    intro y hy
    by_cases h : y = a
    · exact Or.inl h
    exact Or.inr (show y ∉ U from fun hu ↦ hy (by simpa [f, h] using hu))
  have he := h.out {a}ᶜ f hc (by intro x; by_cases hh : x = a <;> simp [f, hh, hab.symm])
    (fun x hx ↦ by simp [f, show x ≠ a from hx])
  have ho : IsOpen ({a} : Set X) := by simpa using he.isOpen_compl
  have hf := (HasCofiniteTopology.out _).mp ho (singleton_nonempty a)
  exact infinite_univ ((hf.union (finite_singleton a)).subset (by simp))

end TopologyByExample.HasCofiniteTopology

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.MadPsiDevelopable
section _Consolidated_005

/-!
# Ψ-spaces are developable

For every family `𝒜` of subsets of `ℕ`, the Ψ-space `PsiSpace 𝒜` is developable: at level `n`, an
isolated point `m` is assigned the set `{m}`, and an added point `p_A` the basic neighbourhood
`{p_A} ∪ (A ∖ {0, …, n - 1})`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

open PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- The Ψ-space of any family of subsets of `ℕ` is developable. -/
theorem developable_psiSpace : Develop.Developable (PsiSpace 𝒜) := by
  refine ⟨fun n x ↦ PsiSpace.casesOn x (fun m ↦ {PsiSpace.nat m})
    (fun A ↦ basic A (Finset.range n)), ?_, ?_⟩
  · intro n x
    cases x with
    | nat m => exact ⟨isOpen_singleton_nat m, rfl⟩
    | point A => exact ⟨isOpen_basic A _, mem_basic A _⟩
  · intro x U hU
    cases x with
    | nat m =>
      refine ⟨m + 1, ?_⟩
      intro y hy
      cases y with
      | nat m' =>
        have : m = m' := by simpa using hy
        subst this
        simpa using mem_of_mem_nhds hU
      | point A =>
        exact absurd (Finset.mem_range.mpr (Nat.lt_succ_self m)) (inl_mem_basic_iff.mp hy).2
    | point A =>
      obtain ⟨F, hF⟩ := mem_nhds_point_iff.mp hU
      refine ⟨F.sup id + 1, ?_⟩
      intro y hy
      cases y with
      | nat m' => exact absurd hy (by simp)
      | point B =>
        have hBA : A = B := inr_mem_basic_iff.mp hy
        subst hBA
        refine Subset.trans ?_ hF
        rintro z (hz | ⟨m, hm, rfl⟩)
        · exact Or.inl hz
        · refine Or.inr ⟨m, ⟨hm.1, fun hmF ↦ hm.2 ?_⟩, rfl⟩
          simp only [Finset.coe_range, mem_Iio]
          have := Finset.le_sup (f := id) hmF
          simp only [id] at this
          omega

end TopologyByExample.SatX2

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.MichaelProductDiscreteGraph
section _Consolidated_006

/-!
# A closed discrete subgraph in the Michael product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Cardinal
namespace TopologyByExample.MichaelLineTimesIrrationals

private theorem mul_tail (n : ℕ) (f : ℕ → ℕ) :
    (digit f n : ℝ) * tail n f = 1 + tail (n+1) f := by
  rw [tail_eq n f, ← mul_assoc, mul_inv_cancel₀, one_mul]
  have := three_le_digit f n
  positivity

private theorem unequal_tails {n : ℕ} {f g : ℕ → ℕ} (hf : f n = 0) (hg : g n = 3) :
    tail n f ≠ tail n g := by
  intro he
  have h₀ := mul_tail n f
  have h₃ := mul_tail n g
  rw [he] at h₀
  simp [digit, hf, hg] at h₀ h₃
  have := tail_pos (n+1) f
  have := tail_le (n+1) g
  linarith

private def binaryInputs : Set (ℕ → ℕ) := {f | ∀ n, f n = 0 ∨ f n = 3}

private theorem engel_injOn_binary : binaryInputs.InjOn engel := by
  intro f hf g hg h
  have step (n : ℕ) (he : tail n f = tail n g) :
      f n = g n ∧ tail (n+1) f = tail (n+1) g := by
    have heq : f n = g n := by
      rcases hf n with hf₀ | hf₃ <;> rcases hg n with hg₀ | hg₃
      · exact hf₀.trans hg₀.symm
      · exact (unequal_tails hf₀ hg₃ he).elim
      · exact (unequal_tails hg₀ hf₃ he.symm).elim
      · exact hf₃.trans hg₃.symm
    refine ⟨heq, ?_⟩
    have hd : digit f n = digit g n := by simp only [digit, heq]
    have h₁ := mul_tail n f
    rw [he, hd, mul_tail] at h₁
    linarith
  have all_tails (n : ℕ) : tail n f = tail n g := by
    induction n with
    | zero => exact h
    | succ n ih => exact (step n ih).2
  exact funext fun n ↦ (step n (all_tails n)).1

/-- Restricting the graph of the Engel series to inputs with entries zero or three gives
a closed discrete subset of cardinality at least continuum. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set (MichaelLine × (ℕ → ℕ)), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let G := {z : MichaelLine × (ℕ → ℕ) | MichaelLine.toReal z.1 = engel z.2 ∧ z.2 ∈ binaryInputs}
  have hC : IsClosed binaryInputs := by
    have he : binaryInputs = ⋂ n : ℕ, (fun f : ℕ → ℕ ↦ f n) ⁻¹' ({0, 3} : Set ℕ) := by
      ext f
      simp [binaryInputs]
    rw [he]
    exact isClosed_iInter fun n ↦ (Set.toFinite _).isClosed.preimage (continuous_apply n)
  refine ⟨G, isClosed_graph.inter (hC.preimage continuous_snd), ?_, ?_⟩
  · apply isDiscrete_iff_forall_mem_exists_isOpen.2
    intro z hz
    have hi : Irrational (MichaelLine.toReal z.1) := hz.1 ▸ irrational_engel z.2
    refine ⟨Prod.fst ⁻¹' {z.1}, (MichaelLine.isOpen_singleton hi).preimage continuous_fst, ?_⟩
    ext w
    change (w.1 = z.1 ∧ w ∈ G) ↔ w = z
    refine ⟨fun hw ↦ Prod.ext hw.1 (engel_injOn_binary hw.2.2 hz.2 ?_),
      by rintro rfl; exact ⟨rfl, hz⟩⟩
    exact hw.2.1.symm.trans ((congrArg MichaelLine.toReal hw.1).trans hz.1)
  · let bits (b : ℕ → Bool) (n : ℕ) : ℕ := if b n then 3 else 0
    let f (b : ℕ → Bool) : G := ⟨graphPoint (bits b), rfl, by
      intro n
      cases h : b n <;> simp [graphPoint, bits, h]⟩
    have hf : Function.Injective f := by
      intro a b he
      funext n
      have e := congrArg (fun z : G ↦ z.val.2 n) he
      change bits a n = bits b n at e
      cases ha : a n <;> cases hb : b n <;> simp_all [bits]
    have hc := Cardinal.mk_le_of_injective hf
    simpa [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat] using hc

end TopologyByExample.MichaelLineTimesIrrationals

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.PengWalk
section _Consolidated_007

/-!
# Walks with singleton successor ladders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

theorem ladder_subset {β : Ω} (hp : ⊥ < β) : ladder β ⊆ Iio β := by
  unfold ladder
  split
  · rename_i h
    rintro _ rfl
    exact (lt_succ _).trans_eq h.choose_spec.symm
  exact cSeq_subset hp

theorem exists_ladder_ge {α β : Ω} (h : α < β) : ∃ c ∈ ladder β, α ≤ c := by
  unfold ladder
  split
  · rename_i he
    exact ⟨he.choose, rfl, lt_succ_iff.mp (he.choose_spec ▸ h)⟩
  exact exists_cSeq_ge h

theorem finite_ladder_inter {α γ : Ω} (h : γ < α) : (ladder α ∩ Iio γ).Finite := by
  unfold ladder
  split
  · exact (finite_singleton _).inter_of_left _
  exact finite_cSeq_inter h

/-- The first step from β towards α. -/
def walk (α β : Ω) := sInf {c ∈ ladder β | α ≤ c}

theorem walk_mem {α β : Ω} (h : α < β) : walk α β ∈ {c ∈ ladder β | α ≤ c} :=
  csInf_mem (exists_ladder_ge h)

theorem walk_le {α β c : Ω} (hc : c ∈ ladder β) (hac : α ≤ c) : walk α β ≤ c :=
  csInf_le (OrderBot.bddBelow _) ⟨hc, hac⟩

theorem walk_lt {α β : Ω} (h : α < β) : walk α β < β := ladder_step h

theorem le_walk {α β : Ω} (h : α < β) : α ≤ walk α β := (walk_mem h).2

/-- Greatest ladder point below α, defaulting to zero at an empty segment. -/
def foot (α β : Ω) := sSup (ladder β ∩ Iio α)

theorem foot_lt {α β : Ω} (hp : ⊥ < α) (h : α < β) : foot α β < α := by
  rcases (ladder β ∩ Iio α).eq_empty_or_nonempty with he | hn
  · simpa only [foot, he, csSup_empty] using hp
  exact (hn.csSup_mem (finite_ladder_inter h)).2

theorem le_foot {α β c : Ω} (h : α < β) (hc : c ∈ ladder β) (hca : c < α) :
    c ≤ foot α β :=
  le_csSup (finite_ladder_inter h).bddAbove ⟨hc, hca⟩

theorem trace_lt_eq {α β : Ω} (h : α < β) :
    traceBelow α β =
      insert (foot α β) ((traceBelow α (walk α β)).filter (foot α β ≤ ·)) := by
  rw [traceBelow, WellFounded.fix_eq, dite_eq_left_iff.mpr fun h' ↦ (h' h).elim]
  rfl

theorem trace_of_ge {α β : Ω} (h : ¬α < β) : traceBelow α β = ∅ := by
  rw [traceBelow, WellFounded.fix_eq, dite_eq_right_iff.mpr fun h' ↦ (h h').elim]

end TopologyByExample.PengWu

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.PengAnalysis
section _Consolidated_008

/-!
# Offset matrices for the Peng–Wu construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The constant column differences of Peng and Wu's Theorem 7. We phrase
uncountable disjoint families as cofinal families of increasing tuples,
from which disjoint subfamilies can be extracted by recursion. -/
def OffsetHypothesis (c : Ω → Ω → ℕ) : Prop :=
  ∀ k l : ℕ, ∀ (A : Set (Fin k → Ω)) (B : Set (Fin (l + 1) → Ω)),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
    (∀ a ∈ A, StrictMono a) → (∀ b ∈ B, StrictMono b) →
    ∃ A' ⊆ A, ∃ B' ⊆ B, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      (∀ γ, ∃ b ∈ B', ∀ j, γ < b j) ∧ ∃ d : Fin k → Fin (l + 1) → ℤ,
      ∀ a ∈ A', ∀ b ∈ B', (∀ i, a i < b 0) → ∀ i j,
        (c (a i) (b j) : ℤ) = c (a i) (b 0) + d i j

end TopologyByExample.PengWu

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PengWeight
section _Consolidated_009

/-!
# Coherence and finite fibres of the Peng–Wu weight

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open OpenProblems.Solutions.MooreLSpace

namespace PengWu

theorem weight_lt_eq {α β : Ω} (h : α < β) :
    weight α β = max (ladder β ∩ Iio α).ncard (weight α (walk α β)) := by
  rw [weight, WellFounded.fix_eq, dite_eq_left h]
  rfl

private theorem finite_steps (β : Ω) (n : ℕ) :
    {c ∈ ladder β | c < β ∧ (ladder β ∩ Iio c).ncard ≤ n}.Finite := by
  let rank (c : Ω) := (ladder β ∩ Iio c).ncard
  have hlt {c d : Ω} (hc : c ∈ ladder β) (hd : d < β) (h : c < d) : rank c < rank d := by
    apply ncard_lt_ncard _ (finite_ladder_inter hd)
    exact ⟨inter_subset_inter_right _ (Iio_subset_Iio h.le), fun he ↦
      (lt_irrefl c) (he (show c ∈ ladder β ∩ Iio d from ⟨hc, h⟩)).2⟩
  apply Set.Finite.of_finite_image (f := rank) ((finite_Iic n).subset ?_)
  · intro c hc d hd he
    exact le_antisymm (le_of_not_gt (fun h ↦ (hlt hd.1 hc.2.1 h).ne he.symm))
      (le_of_not_gt (fun h ↦ (hlt hc.1 hd.2.1 h).ne he))
  · rintro _ ⟨c, hc, rfl⟩
    exact hc.2.2

theorem finite_weight_le (β : Ω) (n : ℕ) :
    {α | α < β ∧ weight α β ≤ n}.Finite := by
  induction β using WellFoundedLT.induction with
  | _ β ih =>
    refine ((finite_steps β n).biUnion (fun c hc ↦
      (ih c hc.2.1).insert c)).subset ?_
    rintro α ⟨h, hle⟩
    rw [weight_lt_eq h, max_le_iff] at hle
    have he : ladder β ∩ Iio (walk α β) ⊆ ladder β ∩ Iio α := by
      rintro d ⟨hd, hdw⟩
      exact ⟨hd, lt_of_not_ge fun h' ↦ hdw.not_ge (walk_le hd h')⟩
    exact mem_biUnion ⟨(walk_mem h).1, walk_lt h,
      (ncard_le_ncard he (finite_ladder_inter h)).trans hle.1⟩
      ((le_walk h).eq_or_lt.imp_right fun hlt ↦ ⟨hlt, hle.2⟩)

private theorem finite_weight_ne (β μ : Ω) (h : μ < β) :
    {α | α < μ ∧ weight α β ≠ weight α μ}.Finite := by
  induction β using WellFoundedLT.induction generalizing μ with
  | _ β ih =>
    let C := insert (walk μ β) (ladder β ∩ Iio μ)
    have hf : C.Finite := (finite_ladder_inter h).insert _
    have hdiff (c : Ω) (hc : c ∈ C) :
        {α | α < c ∧ α < μ ∧ weight α c ≠ weight α μ}.Finite := by
      have hcβ : c < β := by
        rcases hc with rfl | hc
        · exact walk_lt h
        · exact lt_trans hc.2 h
      rcases lt_trichotomy c μ with h' | rfl | h'
      · exact (ih μ h c h').subset fun _ ha ↦ ⟨ha.1, Ne.symm ha.2.2⟩
      · simp
      · exact (ih c hcβ μ h').subset fun _ ha ↦ ha.2
    refine ((finite_weight_le μ (ladder β ∩ Iio μ).ncard).union
      (hf.union (hf.biUnion hdiff))).subset ?_
    rintro α ⟨ha, hne⟩
    have hab := ha.trans h
    have hc : walk α β ∈ C := by
      rcases lt_or_ge (walk α β) μ with h' | h'
      · exact Or.inr ⟨(walk_mem hab).1, h'⟩
      · exact Or.inl (le_antisymm (walk_le (walk_mem h).1 (ha.le.trans (le_walk h)))
          (walk_le (walk_mem hab).1 h'))
    by_cases hn : weight α μ ≤ (ladder β ∩ Iio μ).ncard
    · exact Or.inl ⟨ha, hn⟩
    right
    rcases (le_walk hab).eq_or_lt with e | hlt
    · exact Or.inl (e.symm ▸ hc)
    refine Or.inr (mem_biUnion hc ⟨hlt, ha, fun he ↦ hne ?_⟩)
    rw [weight_lt_eq hab, he]
    exact max_eq_right ((ncard_le_ncard
      (inter_subset_inter_right _ (Iio_subset_Iio ha.le)) (finite_ladder_inter h)).trans
        (le_of_not_ge hn))

/-- The walk weights form a coherent family of finite-to-one maps. -/
theorem weight_coherent : CoherentFTO (fun b a ↦ weight a b) :=
  ⟨finite_weight_le, finite_weight_ne⟩

end PengWu

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.PengTrace
section _Consolidated_010

/-!
# Lower traces for the Peng–Wu ladder

Adapted from the lower-trace arguments in MooreLSpace.Walks. The ladder of a
successor consists only of its predecessor, so the initial segment may be empty.

The original file was written by Claude (Anthropic's AI model) working under the
direction of Lucas Wiman. This adaptation was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

theorem foot_mem_traceBelow {α β : Ω} (h : α < β) :
    foot α β ∈ traceBelow α β := by
  rw [trace_lt_eq h]
  exact Finset.mem_insert_self _ _

/-- The least element of the lower trace is `foot α β`. -/
theorem min_traceBelow {α β : Ω} (h : α < β) :
    ∀ x ∈ traceBelow α β, foot α β ≤ x := by
  rw [trace_lt_eq h]
  intro x hx
  rcases Finset.mem_insert.1 hx with rfl | hx
  · exact le_rfl
  · exact (Finset.mem_filter.1 hx).2

theorem traceBelow_self (α : Ω) : traceBelow α α = ∅ :=
  trace_of_ge (lt_irrefl α)

theorem traceBelow_lt {α : Ω} (hα : ⊥ < α) (β : Ω) : ∀ ξ ∈ traceBelow α β, ξ < α := by
  induction β using WellFoundedLT.induction with
  | _ β ih =>
    by_cases h : α < β
    · rw [trace_lt_eq h]
      intro ξ hξ
      rcases Finset.mem_insert.1 hξ with rfl | hξ
      · exact foot_lt hα h
      · exact ih _ (walk_lt h) ξ (Finset.mem_filter.1 hξ).1
    · simp [trace_of_ge h]

theorem traceBelow_nonempty {α β : Ω} (h : α < β) :
    (traceBelow α β).Nonempty :=
  ⟨_, foot_mem_traceBelow h⟩

/-- Moore's Fact 1 for `⊥ < α`: lower traces concatenate along `α ≤ β ≤ γ` when separated. -/
theorem traceBelow_concat_of_bot_lt {α β γ : Ω} (hα : ⊥ < α) (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ traceBelow β γ, ∀ y ∈ traceBelow α β, x < y) :
    traceBelow α γ = traceBelow α β ∪ traceBelow β γ := by
  induction γ using WellFoundedLT.induction with
  | _ γ ih =>
    rcases hαβ.eq_or_lt with rfl | hαβ
    · rw [traceBelow_self, Finset.empty_union]
    rcases hβγ.eq_or_lt with rfl | hβγ
    · rw [traceBelow_self, Finset.union_empty]
    set m := foot β γ with hm
    have hmA : ∀ y ∈ traceBelow α β, m < y := hsep m (foot_mem_traceBelow hβγ)
    have hmα : m < α :=
      (hmA _ (foot_mem_traceBelow hαβ)).trans (foot_lt hα hαβ)
    -- `ladder γ` has no element in `[α, β)`.
    have hgap : ∀ c ∈ ladder γ, c < β → c < α := fun c hc hcβ ↦
      (le_foot hβγ hc hcβ).trans_lt hmα
    have hmax : foot α γ = m := by
      have he : ladder γ ∩ Iio α = ladder γ ∩ Iio β :=
        Subset.antisymm (inter_subset_inter_right _ (Iio_subset_Iio hαβ.le))
          (fun _ hx ↦ ⟨hx.1, hgap _ hx.1 hx.2⟩)
      unfold foot
      rw [he]
      rfl
    have hwalk : walk α γ = walk β γ := by
      have h1 := walk_mem (hαβ.trans hβγ)
      have h2 := walk_mem hβγ
      refine le_antisymm (walk_le h2.1 (hαβ.le.trans h2.2)) (walk_le h1.1 ?_)
      by_contra hlt
      exact (hgap _ h1.1 (not_le.1 hlt)).not_ge h1.2
    set γ₁ := walk β γ
    have hsep' : ∀ x ∈ traceBelow β γ₁, ∀ y ∈ traceBelow α β, x < y := by
      intro x hx y hy
      by_cases hxm : m ≤ x
      · refine hsep x ?_ y hy
        rw [trace_lt_eq hβγ]
        exact Finset.mem_insert_of_mem (Finset.mem_filter.2 ⟨hx, hxm⟩)
      · exact (not_le.1 hxm).trans (hmA y hy)
    have ih' := ih γ₁ (walk_lt hβγ) (le_walk hβγ) hsep'
    rw [trace_lt_eq (hαβ.trans hβγ), hmax, hwalk, ih', trace_lt_eq hβγ, ← hm]
    ext x
    simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_union]
    constructor
    · rintro (rfl | ⟨hx | hx, hmx⟩)
      · exact Or.inr (Or.inl rfl)
      · exact Or.inl hx
      · exact Or.inr (Or.inr ⟨hx, hmx⟩)
    · rintro (hx | rfl | ⟨hx, hmx⟩)
      · exact Or.inr ⟨Or.inl hx, (hmA x hx).le⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨Or.inr hx, hmx⟩

/-- Moore's Fact 2: at a limit `δ`, the traces `L ξ δ` for `ξ` close to `δ` lie above `γ₀`. -/
theorem traceBelow_limit (δ : Ω) (hδ : IsSuccLimit δ) (γ₀ : Ω) (hγ₀ : γ₀ < δ) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ < δ → ∀ x ∈ traceBelow ξ δ, γ₀ < x := by
  obtain ⟨c, hc, hsc⟩ := exists_ladder_ge (hδ.succ_lt hγ₀)
  refine ⟨c, ladder_subset (bot_le.trans_lt hγ₀) hc, fun ξ hcξ hξδ x hx ↦ ?_⟩
  exact (lt_succ γ₀).trans_le
    (hsc.trans ((le_foot hξδ hc hcξ).trans (min_traceBelow hξδ x hx)))

/-- Moore's Fact 1: lower traces concatenate along `α ≤ β ≤ γ` when separated. At `α = ⊥`
the separation hypothesis fails unless a piece is empty, since `traceBelow ⊥ β ⊆ {⊥}`. -/
theorem traceBelow_concat {α β γ : Ω} (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ traceBelow β γ, ∀ y ∈ traceBelow α β, x < y) :
    traceBelow α γ = traceBelow α β ∪ traceBelow β γ := by
  rcases (bot_le : ⊥ ≤ α).lt_or_eq with hα | rfl
  · exact traceBelow_concat_of_bot_lt hα hαβ hβγ hsep
  rcases hαβ.eq_or_lt with rfl | hαβ
  · rw [traceBelow_self, Finset.empty_union]
  rcases hβγ.eq_or_lt with rfl | hβγ
  · rw [traceBelow_self, Finset.union_empty]
  have hbot : foot ⊥ β = ⊥ := by simp [foot]
  have := hsep _ (foot_mem_traceBelow hβγ) _ (foot_mem_traceBelow hαβ)
  exact absurd (this.trans_eq hbot) not_lt_bot

/-- The lower trace satisfies the interface. -/
theorem traceBelowAxioms : LowerTraceAxioms traceBelow where
  self := traceBelow_self
  lt _ β hα := traceBelow_lt hα β
  nonempty _ _ _ h := traceBelow_nonempty h
  concat _ _ _ hαβ hβγ hsep := traceBelow_concat hαβ hβγ hsep
  limit := traceBelow_limit

end TopologyByExample.PengWu

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.PengThin
section _Consolidated_011

/-!
# Thinning two cofinal families

Choose a row and then a marked tuple beyond the row at each ordinal.
At closure points all choices from earlier stages lie below the current stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- Thin two families so that a row below the tuple also lies below its marker. -/
theorem thin_pairs {k l : ℕ} (A : Set (Fin k → Ω)) (T : Set (Ω × (Fin l → Ω)))
    (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (ht : ∀ γ, ∃ p ∈ T, γ < p.1)
    (hb : ∀ p ∈ T, ∀ j, p.1 ≤ p.2 j) (hl : 0 < l) :
    ∃ A' ⊆ A, ∃ T' ⊆ T, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      (∀ γ, ∃ p ∈ T', γ < p.1) ∧
      ∀ a ∈ A', ∀ p ∈ T', (∀ i j, a i < p.2 j) → ∀ i, a i < p.1 := by
  choose a haA hag using ha
  have next (γ : Ω) : ∃ p ∈ T, γ < p.1 ∧ ∀ i, a γ i < p.1 := by
    obtain ⟨b,hb⟩ := (finite_range (a γ)).bddAbove
    obtain ⟨p,hp,h⟩ := ht (max γ b)
    exact ⟨p,hp,(le_max_left ..).trans_lt h,fun i ↦
      (hb (mem_range_self i)).trans_lt ((le_max_right ..).trans_lt h)⟩
  choose p hpT hpg hp using next
  let F (γ : Ω) := range (p γ).2
  let C := {δ | ClosedUnder F δ}
  have hc (γ : Ω) : ∃ δ ∈ C, γ < δ := by
    obtain ⟨δ,h,_,hd,_⟩ := exists_closedUnder F (fun _ ↦ countable_range _) γ
    exact ⟨δ,hd,h⟩
  refine ⟨a '' C,image_subset_iff.mpr (fun x _ ↦ haA x),p '' C,
    image_subset_iff.mpr (fun x _ ↦ hpT x),?_,?_,?_⟩
  · intro γ
    obtain ⟨δ,hd,h⟩ := hc γ
    exact ⟨_,mem_image_of_mem a hd,fun i ↦ h.trans (hag δ i)⟩
  · intro γ
    obtain ⟨δ,hd,h⟩ := hc γ
    exact ⟨_,mem_image_of_mem p hd,h.trans (hpg δ)⟩
  rintro _ ⟨α,hα,rfl⟩ _ ⟨β,hβ,rfl⟩ h i
  let j : Fin l := ⟨0,hl⟩
  rcases lt_trichotomy α β with hlt|rfl|hgt
  · exact (hp α i).trans (((hb _ (hpT α) j).trans_lt
      (hβ α hlt _ (mem_range_self j))).trans (hpg β))
  · exact hp α i
  exact ((hag α i).not_ge ((h i j).trans (hα β hgt _ (mem_range_self j))).le).elim

end TopologyByExample.PengWu

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.PengSquare
section _Consolidated_012

/-!
# A coordinate omega-cover of the Peng–Wu group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The single-row, two-column, positive-offset case of Peng and Wu's Theorem 9. -/
def PairOffset (c : Ω → Ω → ℕ) : Prop :=
  ∀ X : Set Ω, (∀ γ, ∃ α ∈ X, γ < α) → ∀ p : ℕ, 0 < p →
    ∃ A ⊆ X, (∀ γ, ∃ α ∈ A, γ < α) ∧
      ∀ γ : Ω, ∃ β ∈ X, ∃ δ ∈ X, γ < β ∧ γ < δ ∧
        ∀ α ∈ A, α < β → α < δ → c α δ = c α β + p


private theorem irr (α : Ω) : Irrational (theta α) := by
  rintro ⟨q,hq⟩
  let M := hull (theta '' Iio α)
  have h1 : (1 : ℝ) ∈ M := Submodule.subset_span (mem_insert _ _)
  have ht : theta α ∈ M := by simpa [Rat.smul_def,hq] using M.smul_mem q h1
  have h := theta_fresh α 1 one_ne_zero 0 M.zero_mem
  rw [one_smul,add_zero] at h
  exact h (Submodule.subset_span (mem_insert_of_mem _ ⟨_,ht,rfl⟩))

private theorem phase (α : Ω) :
    ∃ p : ℕ, 0 < p ∧ ∃ n : ℤ, 3/8 < theta α * p + n ∧ theta α * p + n < 5/8 := by
  have hd : Dense (AddSubgroup.closure ({theta α,1} : Set ℝ) : Set ℝ) :=
    dense_addSubgroupClosure_pair_iff.mpr (by simpa using irr α)
  obtain ⟨x,hx,hl,hu⟩ := hd.exists_between (show (3 : ℝ)/8 < 5/8 by norm_num)
  obtain ⟨m,n,rfl⟩ := AddSubgroup.mem_closure_pair.mp hx
  simp only [zsmul_eq_mul,mul_one] at hl hu
  rcases lt_trichotomy m 0 with hm|hm|hm
  · obtain ⟨p,hp⟩ := Int.eq_ofNat_of_zero_le (neg_pos.mpr hm).le
    have h : (p : ℝ) = -(m : ℝ) := by exact_mod_cast hp.symm
    refine ⟨p,by omega,1-n,?_⟩
    rw [h]
    push_cast
    constructor <;> nlinarith
  · subst m
    simp only [Int.cast_zero,zero_mul,zero_add] at hl hu
    have h1 : (0 : ℤ) < n := by exact_mod_cast (show (0 : ℝ) < n by linarith)
    have h2 : n < (1 : ℤ) := by exact_mod_cast (show (n : ℝ) < 1 by linarith)
    omega
  obtain ⟨p,rfl⟩ := Int.eq_ofNat_of_zero_le hm.le
  refine ⟨p,by omega,n,?_⟩
  simpa [mul_comm] using And.intro hl hu

private theorem thin :
    ∃ X : Set Ω, (∀ γ, ∃ α ∈ X, γ < α) ∧ ∃ p : ℕ, 0 < p ∧
      ∀ α ∈ X, ∀ β ∈ X, ∀ δ ∈ X,
        ∃ n : ℤ, 1/3 < theta α * p + theta δ - theta β + n ∧
          theta α * p + theta δ - theta β + n < 2/3 := by
  choose p hp h using phase
  let F (α : Ω) := (p α,⌊48 * theta α⌋)
  have he : ∃ z, ∀ γ, ∃ α ∈ {α | F α = z}, γ < α := by
    by_contra! hn
    choose g hg using hn
    obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
    obtain ⟨a,ha⟩ := exists_gt b
    exact ha.not_ge ((hg (F a) a rfl).trans (hb (mem_range_self _)))
  obtain ⟨z,hz⟩ := he
  obtain ⟨a,ha,_⟩ := hz ⊥
  refine ⟨_,hz,z.1,congrArg Prod.fst (show F a = z from ha) ▸ hp a,?_⟩
  intro α hα β hβ δ hδ
  obtain ⟨n,hn,hn'⟩ := h α
  have hx : p α = z.1 := congrArg Prod.fst hα
  have hy : ⌊48 * theta β⌋ = ⌊48 * theta δ⌋ :=
    congrArg Prod.snd ((show F β = z from hβ).trans (Eq.symm hδ))
  rw [hx] at hn hn'
  have h1 := Int.floor_le (48 * theta β)
  have h2 := Int.lt_floor_add_one (48 * theta β)
  rw [hy] at h1 h2
  exact ⟨n,by constructor <;> linarith [Int.floor_le (48 * theta δ),
    Int.lt_floor_add_one (48 * theta δ)]⟩

open Real in
private theorem wave_bound {x : ℝ} (hx : 1 / 3 < x) (hu : x < 1) :
    sin 3 ≤ wave x := by
  have hx' : 0 < x := by linarith
  have h1 : 1 ≤ x⁻¹ := (one_le_inv₀ hx').mpr hu.le
  have h3 : x⁻¹ < 3 := by rw [inv_lt_iff_one_lt_mul₀ hx']; linarith
  have hπ := pi_gt_three
  have hs : sin 3 ≤ sin x⁻¹ := by
    rw [← sin_pi_sub 3]
    rcases le_total x⁻¹ (π/2) with h|h
    · exact sin_le_sin_of_le_of_le_pi_div_two (by linarith) h (by linarith [pi_lt_four])
    rw [← sin_pi_sub x⁻¹]
    exact sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  exact hs.trans (le_mul_of_one_le_left (sin_pos_of_pos_of_lt_pi (by linarith)
    (h3.trans hπ)).le h1)

private theorem offset_bound {x y : ℝ} {n : ℤ} (h1 : 1 / 3 < y - x + n)
    (h2 : y - x + n < 2 / 3) :
    Real.sin 3 ≤ wave (Int.fract x) ∨ Real.sin 3 ≤ wave (Int.fract y) := by
  suffices 1/3 < Int.fract x ∨ 1/3 < Int.fract y from
    this.imp (fun h ↦ wave_bound h (Int.fract_lt_one _))
      (fun h ↦ wave_bound h (Int.fract_lt_one _))
  by_contra! h
  let k := ⌊y⌋ - ⌊x⌋ + n
  have he : (k : ℝ) = y - x + n + Int.fract x - Int.fract y := by
    simp only [k,Int.cast_add,Int.cast_sub,Int.fract]
    ring
  have hl : (0 : ℤ) < k := by
    exact_mod_cast (show (0 : ℝ) < k by linarith [h.2,Int.fract_nonneg x])
  have hu : k < (1 : ℤ) := by
    exact_mod_cast (show (k : ℝ) < 1 by linarith [h.1,Int.fract_nonneg y])
  omega

private theorem misses
    (h : PairOffset (osc (fun b a ↦ weight a b) traceBelow)) :
    ∃ A : Set Ω, (∀ γ, ∃ α ∈ A, γ < α) ∧ ∀ γ : Ω, ∃ u v : Space,
      ∀ α ∈ A, α ≤ γ → Real.sin 3 ≤ u.val α ∨ Real.sin 3 ≤ v.val α := by
  obtain ⟨X,hX,p,hp,hphase⟩ := thin
  obtain ⟨A,hA,hco,hB⟩ := h X hX p hp
  refine ⟨A,hco,fun γ ↦ ?_⟩
  obtain ⟨β,hβ,δ,hδ,hγ,hlt,ho⟩ := hB γ
  refine ⟨point β,point δ,fun α ha hle ↦ ?_⟩
  have hα := hle.trans_lt hγ
  obtain ⟨n,h1,h2⟩ := hphase α (hA ha) β hβ δ hδ
  change Real.sin 3 ≤ generator β α ∨ Real.sin 3 ≤ generator δ α
  rw [generator,generator,ite_eq_left hα,ite_eq_left (hle.trans_lt hlt),
    ho α ha hα (hle.trans_lt hlt),Nat.cast_add]
  exact offset_bound (n := n) (by linarith) (by linarith)

/-- Peng and Wu's two-column offset pattern obstructs the omega-cover property. -/
theorem not_omega_of_pairOffset
    (h : PairOffset (osc (fun b a ↦ weight a b) traceBelow)) :
    ¬CoverGames.CountableSubcover .omega Space := by
  intro hc
  obtain ⟨A,hA,hm⟩ := misses h
  let V (α : Ω) := {x : Space | x.val α < Real.sin 3}
  have legal : CoverGames.Legal .omega (V '' A) := by
    refine ⟨?_,?_,?_,?_⟩
    · obtain ⟨a,ha,_⟩ := hA ⊥
      exact ⟨_,a,ha,rfl⟩
    · rintro _ ⟨α,_,rfl⟩
      exact isOpen_lt ((continuous_apply α).comp continuous_subtypeVal) continuous_const
    · rintro _ ⟨α,ha,he⟩
      obtain ⟨u,v,huv⟩ := hm α
      have ht (x : Space) : x.val α < Real.sin 3 := show x ∈ V α by rw [he]; exact mem_univ _
      exact (huv α ha le_rfl).elim (not_le.mpr (ht u)) (not_le.mpr (ht v))
    intro s hs
    change s.Finite at hs
    choose b hb using bounded_support
    obtain ⟨γ,hγ⟩ := (hs.image b).bddAbove
    obtain ⟨α,ha,hlt⟩ := hA γ
    refine ⟨V α,mem_image_of_mem V ha,fun x hx ↦ ?_⟩
    change x.val α < Real.sin 3
    rw [hb x α ((hγ (mem_image_of_mem b hx)).trans hlt.le)]
    exact Real.sin_pos_of_pos_of_lt_pi (by norm_num) Real.pi_gt_three
  obtain ⟨W,hW,hw,hcov⟩ := hc.out _ legal
  have : Countable W := hw.to_subtype
  choose a ha he using fun w : W ↦ hW w.property
  obtain ⟨γ,hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨u,v,huv⟩ := hm γ
  obtain ⟨w,hw',hs⟩ := hcov {u,v} (show ({u,v} : Set Space).Finite from toFinite _)
  let z : W := ⟨w,hw'⟩
  have hz : ({u,v} : Set Space) ⊆ V (a z) := (he z).symm ▸ hs
  exact (huv _ (ha z) (hγ (mem_range_self z))).elim (not_le.mpr (hz (.inl rfl)))
    (not_le.mpr (hz (.inr rfl)))

end TopologyByExample.PengWu

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.PengReflect
section _Consolidated_013

/-!
# Reflection of finite arrays of walks on the countable ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {k l : ℕ} {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}

/-- A cut below a tuple, separating the initial traces from all later ones. -/
structure Cut (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (γ θ δ : Ω)
    (b : Fin l → Ω) : Prop where
  above : ∀ j, δ ≤ b j
  early : ∀ j, ∀ x ∈ L δ (b j), x < γ
  agree : ∀ j x, γ < x → x < δ → e (b j) x = e δ x
  late : ∀ ξ, θ < ξ → ξ < δ → ∀ x ∈ L ξ δ, γ < x

theorem cut_exists (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {δ : Ω} (hd : IsSuccLimit δ) {b : Fin l → Ω} (hb : ∀ j, δ ≤ b j) :
    ∃ γ < δ, ∃ θ < δ, Cut e L γ θ δ b := by
  obtain ⟨γ, hg, ht⟩ := exists_gt_of_finite hd
    (finite_iUnion fun j ↦ (he.finite_ne' (hb j)).union (L δ (b j)).finite_toSet)
    (fun x hx ↦ by
      obtain ⟨j, hm⟩ := mem_iUnion.mp hx
      exact hm.elim (fun h ↦ h.1) (fun h ↦ hL.lt_of_mem hd.bot_lt h))
  obtain ⟨θ, hθ, hh⟩ := hL.limit δ hd γ hg
  refine ⟨γ, hg, θ, hθ, hb, fun j x hx ↦ ht x (mem_iUnion.mpr ⟨j, .inr hx⟩),
    fun j x hx hx' ↦ ?_, hh⟩
  by_contra hn
  exact hx.not_gt (ht x (mem_iUnion.mpr ⟨j, .inl ⟨hx', hn⟩⟩))

/-- Finite arrays that occur at a reflection point can be reproduced arbitrarily high. -/
def Reflects (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)) (δ : Ω) : Prop :=
  ∀ γ < δ, ∀ θ < δ,
    (∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ ν, ∃ a' ∈ A, (∀ i, ν < a' i) ∧
      ∀ i x, x < γ → e (a' i) x = e (a i) x) ∧
    (∀ b ∈ B, Cut e L γ θ δ b → ∀ ν, ∃ τ > ν, ∃ b' ∈ B, Cut e L γ θ τ b' ∧
      (∀ j, L τ (b' j) = L δ (b j)) ∧ ∀ j x, x < γ → e (b' j) x = e (b j) x)


private abbrev Data (l : ℕ) := Ω × Ω × (Fin l → Ω → ℕ) × (Fin l → Finset Ω)

private def valid (e : Ω → Ω → ℕ) (d : Data l) :=
  (∀ j, d.2.2.1 j ∈ range (restr e d.1)) ∧ ∀ j, ∀ x ∈ d.2.2.2 j, x < d.1

private theorem small (he : CoherentFTO e) (ν : Ω) :
    {d : Data l | valid e d ∧ max d.1 d.2.1 ≤ ν}.Countable := by
  refine ((OmegaOne.countable_Iic ν).biUnion fun γ _ ↦
    (countable_singleton γ).prod ((OmegaOne.countable_Iic ν).prod
      ((countable_pi fun _ ↦ countable_range_restr he γ).prod
        (countable_pi fun _ ↦ countable_finset_lt γ)))).mono ?_
  rintro ⟨γ, θ, f, s⟩ ⟨⟨hf, hs⟩, hr⟩
  exact mem_biUnion (x := γ) (max_le_iff.mp hr).1
    ⟨rfl, (max_le_iff.mp hr).2, hf, hs⟩

theorem reflection (he : CoherentFTO e) (L : Ω → Ω → Finset Ω)
    (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → Reflects e L A B δ := by
  obtain ⟨F, hf, ha⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {τ | ∃ a ∈ A, (∀ i, τ ≤ a i) ∧ ∀ i, restr e p.1 (a i) = p.2.2.2.1 i}
  let D (d : Data l) := {τ | ∃ b ∈ B, Cut e L d.1 d.2.1 τ b ∧
    (∀ j, L τ (b j) = d.2.2.2 j) ∧ ∀ j, restr e d.1 (b j) = d.2.2.1 j}
  obtain ⟨G, hg, hb⟩ := reflect_unbounded (P := {p : Data l // valid e p})
    (fun d ↦ max d.val.1 d.val.2.1)
    (fun ν ↦ ((small (l := l) he ν).preimage Subtype.val_injective).mono
      fun d hd ↦ show valid e d.val ∧ max d.val.1 d.val.2.1 ≤ ν from ⟨d.property, hd⟩)
    (fun d ↦ D d.val)
  refine ⟨F ⊔ G, fun ν ↦ (hf ν).union (hg ν), ?_⟩
  intro δ hc γ hγ θ hθ
  obtain ⟨h₁, h₂⟩ := closedUnder_union.mp hc
  constructor
  · intro a ham had ν
    let p : Param k := (γ, θ, 0, fun i ↦ restr e γ (a i), restr e γ γ, ∅)
    have hv : ParamValid e p := ⟨fun i ↦ restr_mem_range .., restr_mem_range ..,
      by simp [p]⟩
    have hu := ha δ h₁ p hv (max_lt hγ hθ) ⟨a, ham, had, fun _ ↦ rfl⟩
    obtain ⟨τ, ⟨a', ha', hτ, hr⟩, ht⟩ := not_bddAbove_iff.mp hu ν
    exact ⟨a', ha', fun i ↦ ht.trans_le (hτ i), fun i _ hx ↦ eq_of_restr_eq (hr i) hx⟩
  intro b hbm cut ν
  let d : Data l := (γ, θ, fun j ↦ restr e γ (b j), fun j ↦ L δ (b j))
  have hv : valid e d := ⟨fun j ↦ restr_mem_range .., cut.early⟩
  have hu := hb δ h₂ ⟨d, hv⟩ (max_lt hγ hθ) ⟨b, hbm, cut, fun _ ↦ rfl, fun _ ↦ rfl⟩
  obtain ⟨τ, ⟨b', hb', hτ, ht, hr⟩, hlt⟩ := not_bddAbove_iff.mp hu ν
  exact ⟨τ, hlt, b', hb', hτ, ht, fun j _ hx ↦ eq_of_restr_eq (hr j) hx⟩

end TopologyByExample.PengWu

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.PengJoin
section _Consolidated_014

/-!
# A common oscillation increment after a cut

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {k l : ℕ} {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}
  {γ θ δ τ : Ω} {a : Fin k → Ω} {b : Fin l → Ω}

/-- The last comparison in each column has a prescribed truth value. -/
def Aligned (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (δ : Ω)
    (a : Fin k → Ω) (b : Fin l → Ω) : Prop :=
  ∀ i, ∃ P : Prop, ∀ j, ∃ x ∈ L δ (b j), (∀ y ∈ L δ (b j), y ≤ x) ∧
    (e (a i) x ≤ e (b j) x ↔ P)

theorem Cut.join (h : Cut e L γ θ τ b) (hL : LowerTraceAxioms L)
    {α : Ω} (ha : θ < α) (ht : α < τ) (j : Fin l) :
    L α (b j) = L τ (b j) ∪ L α τ := by
  rw [hL.concat α τ _ ht.le (h.above j) (fun x hx y hy ↦
    (h.early j x hx).trans (h.late α ha ht y hy)), Finset.union_comm]

/-- Repeating a cut once gives all columns the same last point with the same value. -/
theorem align (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {A : Set (Fin k → Ω)} {B : Set (Fin l → Ω)} (hd : IsSuccLimit δ)
    (hr : Reflects e L A B δ) (a : Fin k → Ω) (hb : b ∈ B) (hu : ∀ j, δ ≤ b j) :
    ∃ b' ∈ B, (∀ j, δ ≤ b' j) ∧ Aligned e L δ a b' := by
  obtain ⟨γ, hg, θ, ht, h⟩ := cut_exists he hL hd hu
  obtain ⟨τ, hτ, b', hb', h', -, -⟩ := (hr γ hg θ ht).2 b hb h δ
  have hn := hL.nonempty δ τ hd.bot_lt hτ
  let x := (L δ τ).max' hn
  have hx : x ∈ L δ τ := Finset.max'_mem _ _
  have hxg := h'.late δ ht hτ x hx
  refine ⟨b', hb', fun j ↦ hτ.le.trans (h'.above j), fun i ↦
    ⟨e (a i) x ≤ e τ x, fun j ↦ ?_⟩⟩
  rw [h'.join hL ht hτ]
  refine ⟨x, Finset.mem_union_right _ hx, ?_, ?_⟩
  · intro y hy
    rcases Finset.mem_union.mp hy with h₁ | h₂
    · exact ((h'.early j y h₁).trans hxg).le
    exact Finset.le_max' _ _ h₂
  rw [h'.agree j x hxg ((hL.lt_of_mem hd.bot_lt hx).trans hτ)]



/-- The number of crossings before the common tail. -/
def initial (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (δ a b : Ω) :=
  oscList (e a) (e b) ((L δ b).sort (· ≤ ·))

private theorem increment (hL : LowerTraceAxioms L) {a' : Fin k → Ω} {b' : Fin l → Ω}
    (hc : Cut e L γ θ τ b') (hal : Aligned e L δ a b)
    (ht : ∀ j, L τ (b' j) = L δ (b j))
    (ha : ∀ i x, x < γ → e (a' i) x = e (a i) x)
    (hb : ∀ j x, x < γ → e (b' j) x = e (b j) x)
    (i : Fin k) (hs : θ < a' i) (hu : a' i < τ) :
    ∃ n, ∀ j, osc e L (a' i) (b' j) = initial e L δ (a i) (b j) + n := by
  classical
  obtain ⟨P, hp⟩ := hal i
  obtain ⟨y, ys, hy⟩ := List.exists_cons_of_ne_nil
    (sort_ne_nil (hL.nonempty _ _ (bot_le.trans_lt hs) hu))
  let n := oscList (e (a' i)) (e τ) (y :: ys) + if P ∧ e τ y < e (a' i) y then 1 else 0
  refine ⟨n, fun j ↦ ?_⟩
  have sep : ∀ x ∈ L τ (b' j), ∀ z ∈ L (a' i) τ, x < z := fun x hx z hz ↦
    (hc.early j x hx).trans (hc.late _ hs hu z hz)
  have he (x : Ω) (hx : x ∈ (L δ (b j)).sort (· ≤ ·)) : x < γ :=
    hc.early j x (by rw [ht]; exact (Finset.mem_sort _).mp hx)
  have hr (z : Ω) (hz : z ∈ y :: ys) : e (b' j) z = e τ z := by
    rw [← hy] at hz
    have hmem := (Finset.mem_sort _).mp hz
    exact hc.agree j z (hc.late _ hs hu z hmem)
      ((hL.lt_of_mem (bot_le.trans_lt hs) hmem).trans hu)
  obtain ⟨x, hx, hmax, htest⟩ := hp j
  have ht' := List.getLast?_eq_getLast_of_ne_nil
    (sort_ne_nil (show (L δ (b j)).Nonempty from ⟨x, hx⟩))
  obtain ⟨hm, hle⟩ := getLast?_sort ht'
  have hlast : ((L δ (b j)).sort (· ≤ ·)).getLast? = some x :=
    ht'.trans (congrArg some (le_antisymm (hmax _ hm) (hle _ hx)))
  have hxg := hc.early j x (by rwa [ht])
  unfold osc initial
  rw [hc.join hL hs hu, sort_union_of_lt _ _ sep, ht, hy, oscList_append, hlast,
    oscList_congr (fun z hz ↦ ha i z (he z hz)) (fun z hz ↦ hb j z (he z hz)),
    oscList_congr (fun _ _ ↦ rfl) hr]
  simp only [ha i x hxg, hb j x hxg, hr y (by simp), htest, n, add_assoc]


/-- Replicate an aligned finite array on cofinal subfamilies. Each row of the
array acquires one common summand, independent of the column. -/
theorem replicate (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {A : Set (Fin k → Ω)} {B : Set (Fin l → Ω)} (hd : IsSuccLimit δ)
    (hr : Reflects e L A B δ) (ha : a ∈ A) (hu : ∀ i, δ ≤ a i)
    (hb : b ∈ B) (hv : ∀ j, δ ≤ b j) (hal : Aligned e L δ a b) (hl : 0 < l) :
    ∃ A' ⊆ A, ∃ B' ⊆ B, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      (∀ γ, ∃ b ∈ B', ∀ j, γ < b j) ∧
      ∀ a' ∈ A', ∀ b' ∈ B', (∀ i j, a' i < b' j) → ∀ i, ∃ n, ∀ j,
        osc e L (a' i) (b' j) = initial e L δ (a i) (b j) + n := by
  obtain ⟨γ, hg, θ, ht, h⟩ := cut_exists he hL hd hv
  let R := {r ∈ A | (∀ i, θ < r i) ∧ ∀ i x, x < γ → e (r i) x = e (a i) x}
  let T := {p : Ω × (Fin l → Ω) | p.2 ∈ B ∧ Cut e L γ θ p.1 p.2 ∧
    (∀ j, L p.1 (p.2 j) = L δ (b j)) ∧ ∀ j x, x < γ → e (p.2 j) x = e (b j) x}
  have hr' (ν : Ω) : ∃ r ∈ R, ∀ i, ν < r i := by
    obtain ⟨r, hm, hn, hs⟩ := (hr γ hg θ ht).1 a ha hu (max ν θ)
    exact ⟨r, ⟨hm, fun i ↦ (max_lt_iff.mp (hn i)).2, hs⟩, fun i ↦ (max_lt_iff.mp (hn i)).1⟩
  have ht' (ν : Ω) : ∃ p ∈ T, ν < p.1 := by
    obtain ⟨τ, hn, u, hm, hu, hl, he⟩ := (hr γ hg θ ht).2 b hb h ν
    exact ⟨(τ, u), ⟨hm, hu, hl, he⟩, hn⟩
  obtain ⟨A', ha', T', ht'', hA, hT, hsep⟩ :=
    thin_pairs R T hr' ht' (fun _ h ↦ h.2.1.above) hl
  refine ⟨A', fun _ h ↦ (ha' h).1, Prod.snd '' T', ?_, hA, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (ht'' hp).1
  · intro ν
    obtain ⟨p, hp, hn⟩ := hT ν
    exact ⟨_, mem_image_of_mem _ hp, fun j ↦ hn.trans_le ((ht'' hp).2.1.above j)⟩
  rintro r hm _ ⟨p, hp, rfl⟩ hs i
  obtain ⟨-, hc, htr, he⟩ := ht'' hp
  exact increment hL hc hal htr (ha' hm).2.2 he i ((ha' hm).2.1 i) (hsep r hm p hp hs i)

end TopologyByExample.PengWu

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.PengChain
section _Consolidated_015

/-!
# Two traces above a closed ordinal

Apply Lucas Wiman's Moore oscillation chain to one row. The agreement along
the chain lets us use the last row simultaneously at the two endpoint columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The endpoints of a chain of length `p` realize the desired difference on the
initial traces, with strict inequality at the last element of each trace. -/
theorem pair_prototype (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (X : Set Ω) (hX : ∀ γ, ∃ α ∈ X, γ < α) (p : ℕ)
    (F : Ω → Set Ω) (hF : ∀ ν, (F ν).Countable) :
    ∃ δ : Ω, Order.IsSuccLimit δ ∧ ClosedUnder F δ ∧
      ∃ a ∈ X, δ ≤ a ∧ ∃ b ∈ X, δ ≤ b ∧ ∃ c ∈ X, δ ≤ c ∧
        (∀ y ∈ ({b,c} : Set Ω), ∃ x ∈ L δ y, (∀ z ∈ L δ y, z ≤ x) ∧ e y x < e a x) ∧
        oscList (e a) (e c) ((L δ c).sort (· ≤ ·)) =
          oscList (e a) (e b) ((L δ b).sort (· ≤ ·)) + p := by
  let R : Set (Fin 1 → Ω) := {r | r 0 ∈ X}
  obtain ⟨G,hG,hg⟩ := exists_stepEq e L R X he hL
  obtain ⟨H,hH,hh⟩ := exists_stepGt e L R X he hL
  obtain ⟨δ,_,hδ,hclosed,hclub⟩ := exists_closedUnder (F ⊔ (G ⊔ H))
    (fun ν ↦ (hF ν).union ((hG ν).union (hH ν))) ⊥
  obtain ⟨hf,hgh⟩ := closedUnder_union.mp hclosed
  obtain ⟨hgδ,hhδ⟩ := closedUnder_union.mp hgh
  have hs : StepGt e L R X δ := by
    apply hh δ hδ hhδ
    intro β hβ
    obtain ⟨γ,hβγ,hγδ,hl,hc⟩ := hclub β hβ
    exact ⟨γ,hβγ,hγδ,hl,(closedUnder_union.mp (closedUnder_union.mp hc).2).2⟩
  obtain ⟨x,hx,hδx⟩ := hX δ
  obtain ⟨u,v,hm,_,ha,ht,ho⟩ := exists_chain e L R X (hg δ hδ hgδ) hs
    (fun _ ↦ x) hx (fun _ ↦ hδx.le) x hx hδx.le p
  let a := u (Fin.last p) 0
  have agree (i : Fin (p+1)) (z : Ω) (hz : z ∈ L δ (v i)) :
      e a z = e (u i 0) z := ((ha i _ (Fin.le_last i)).1 0).of_mem hz
  have last (i : Fin (p+1)) :
      ∃ y ∈ L δ (v i), (∀ z ∈ L δ (v i), z ≤ y) ∧ e (v i) y < e a y := by
    obtain ⟨y,hy,hymax,hylt⟩ := ht i 0
    exact ⟨y,hy,hymax,by rwa [agree i y hy]⟩
  have h0 := hm 0
  have hp := hm (Fin.last p)
  refine ⟨δ,hδ,hf,a,hp.1,hp.2.1 0,v 0,h0.2.2.1,h0.2.2.2,v (Fin.last p),
    hp.2.2.1,hp.2.2.2,?_,?_⟩
  · intro y hy
    rcases mem_insert_iff.mp hy with rfl | hy
    · exact last 0
    rw [mem_singleton_iff.mp hy]
    exact last _
  have heq : oscList (e a) (e (v 0)) ((L δ (v 0)).sort (· ≤ ·)) =
      oscList (e (u 0 0)) (e (v 0)) ((L δ (v 0)).sort (· ≤ ·)) :=
    oscList_congr (fun z hz ↦ agree 0 z (by simpa using hz)) (fun _ _ ↦ rfl)
  rw [heq]
  exact ho (Fin.last p) 0

end TopologyByExample.PengWu

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.PengAnalysisWave
section _Consolidated_016

/-!
# Approximation by shifted waves in the Peng–Wu group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The parameter at a given stage cannot have a nontrivial affine relation
over the earlier parameters, even modulo the integers. -/
theorem theta_avoid (β : Ω) {q : ℤ} (hq : q ≠ 0) {a : ℝ}
    (ha : a ∈ hull (theta '' Iio β)) : (((q : ℝ) * theta β + a : ℝ) : UnitAddCircle) ≠ 0 := by
  intro he
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp he
  rw [zsmul_one] at hn
  have h := theta_fresh β (q : ℚ) (by exact_mod_cast hq) a ha
  rw [Rat.smul_def, Rat.cast_intCast, ← hn] at h
  have hone : (1 : ℝ) ∈ hull (theta '' Iio β) := Submodule.subset_span (mem_insert _ _)
  have hmem : (n : ℝ) ∈ hull (theta '' Iio β) := by
    simpa [Rat.smul_def] using (hull (theta '' Iio β)).smul_mem (n : ℚ) hone
  exact h (Submodule.subset_span (mem_insert_of_mem _ ⟨_, hmem, rfl⟩))

/-- The parameters are independent in the additive circle. -/
theorem theta_independent : LinearIndependent ℤ (fun α ↦ (theta α : UnitAddCircle)) := by
  refine linearIndependent_iff'.mpr fun s g hsum i hi ↦ ?_
  by_contra h
  let t := s.filter fun j ↦ g j ≠ 0
  have ht : t.Nonempty := ⟨i, Finset.mem_filter.mpr ⟨hi, h⟩⟩
  let β := t.max' ht
  have hb : β ∈ t := Finset.max'_mem _ _
  let a := ∑ j ∈ t.erase β, (g j : ℝ) * theta j
  have ha : a ∈ hull (theta '' Iio β) := by
    refine Submodule.sum_mem _ fun j hj ↦ ?_
    obtain ⟨hne, hj'⟩ := Finset.mem_erase.mp hj
    have hm : theta j ∈ hull (theta '' Iio β) := Submodule.subset_span
      (mem_insert_of_mem _ ⟨j, lt_of_le_of_ne (Finset.le_max' _ _ hj') hne, rfl⟩)
    simpa [Rat.smul_def] using (hull (theta '' Iio β)).smul_mem (g j : ℚ) hm
  apply theta_avoid β (Finset.mem_filter.mp hb).2 ha
  have hh : (g β : ℝ) * theta β + a = ∑ j ∈ t, (g j : ℝ) * theta j := by
    rw [add_comm]
    exact Finset.sum_erase_add _ _ hb
  rw [hh, QuotientAddGroup.mk_sum, ← hsum]
  refine (Finset.sum_congr rfl (g := fun j ↦ g j • (theta j : UnitAddCircle)) ?_).trans ?_
  · intro j _
    rw [← zsmul_eq_mul, AddCircle.coe_zsmul]
  · refine Finset.sum_subset (Finset.filter_subset _ _) ?_
    intro j hj hn
    simp only [t, Finset.mem_filter, hj, true_and, ne_eq, not_not] at hn
    rw [hn, zero_smul]

open Real in
/-- Arbitrarily short right neighbourhoods of zero see every value of the wave. -/
theorem wave_hits (y : ℝ) {r : ℝ} (hr : 0 < r) : ∃ x ∈ Ioo 0 r, wave x = y := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max r⁻¹ |y|)
  let a := π / 2 + n * (2 * π)
  have ha : max r⁻¹ |y| < a := by
    unfold a
    have hp : 1 < 2 * π := by linarith [pi_gt_three]
    have := mul_le_mul_of_nonneg_left hp.le (Nat.cast_nonneg (α := ℝ) n)
    exact hn.trans_le (by linarith [pi_pos])
  have hs : sin a = 1 := by unfold a; rw [sin_add_nat_mul_two_pi, sin_pi_div_two]
  have hy : y ∈ Icc ((a + π) * sin (a + π)) (a * sin a) := by
    rw [sin_add_pi, hs]
    have := abs_lt.mp (lt_of_le_of_lt (le_max_right _ _) ha)
    constructor <;> linarith [pi_pos]
  obtain ⟨t, ht, h⟩ := intermediate_value_Icc' (a := a) (b := a + π)
    (by linarith [pi_pos]) (f := fun x ↦ x * sin x)
    (continuous_id.mul continuous_sin).continuousOn hy
  have ht' : r⁻¹ < t := ((le_max_left _ _).trans_lt ha).trans_le ht.1
  have hp := (inv_pos.mpr hr).trans ht'
  exact ⟨t⁻¹, ⟨inv_pos.mpr hp, (inv_lt_comm₀ hp hr).mpr ht'⟩, by simpa [wave] using h⟩

/-- The periodic extension of the wave from the fundamental interval. -/
def pulse (x : ℝ) := wave (Int.fract x)

/-- Equal phases give the same value after shifting. -/
theorem pulse_shift {x y : ℝ} (h : (x : UnitAddCircle) = y) (s : ℝ) :
    pulse (x + s) = pulse (y + s) := by
  have hd : ((↑(x - y) : UnitAddCircle)) = 0 := by rw [AddCircle.coe_sub, h, sub_self]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp hd
  rw [zsmul_one] at hn
  unfold pulse
  rw [show x + s = y + s + n by linarith, Int.fract_add_intCast]

private theorem continuousAt_pulse {x : ℝ} (h : Int.fract x ≠ 0) : ContinuousAt pulse x := by
  have hf := continuousAt_fract (show x ≠ ↑⌊x⌋ from
    fun he ↦ h (Int.fract_eq_zero_iff.mpr ⟨_, he.symm⟩))
  have hi := hf.inv₀ h
  exact hi.mul (Real.continuous_sin.continuousAt.comp hi)

variable {l : ℕ}

/-- At a phase where precisely the first argument is integral, the first
wave can be given an arbitrary value while all the other terms change
as little as desired. -/
theorem approximate (n : Fin (l + 1) → ℤ) (hn : n 0 ≠ 0) (s : Fin (l + 1) → ℝ)
    (hs : ∀ j : Fin l, Int.fract (-s 0 + s j.succ) ≠ 0)
    {U : Set ℝ} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ x : ℝ, (∑ j, (n j : ℝ) * pulse (x + s j)) ∈ U ∧
      ∀ j, Int.fract (x + s j) ≠ 0 := by
  obtain ⟨y, hy⟩ := hu
  let g := fun t : ℝ ↦ ∑ j : Fin l, (n j.succ : ℝ) * pulse (t - s 0 + s j.succ)
  have hg : ContinuousAt g 0 := by
    refine tendsto_finsetSum _ fun j _ ↦ tendsto_const_nhds.mul ?_
    have hh : ContinuousAt (fun t ↦ t - s 0 + s j.succ) (0 : ℝ) := by fun_prop
    exact (continuousAt_pulse (by simpa using hs j)).comp hh
  have hev : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ j : Fin l, Int.fract (t - s 0 + s j.succ) ≠ 0 := by
    refine eventually_all.mpr fun j ↦ ?_
    have hh : ContinuousAt (fun t ↦ t - s 0 + s j.succ) (0 : ℝ) := by fun_prop
    have h' : Int.fract (0 - s 0 + s j.succ) ≠ 0 := by simpa using hs j
    have hf := continuousAt_fract (show (0 : ℝ) - s 0 + s j.succ ≠ ↑⌊0 - s 0 + s j.succ⌋
      from fun he ↦ h' (Int.fract_eq_zero_iff.mpr ⟨_, he.symm⟩))
    exact (hf.tendsto.comp hh.tendsto).eventually (isOpen_ne.mem_nhds h')
  have hv : ∀ᶠ t in 𝓝 (0 : ℝ), y - g 0 + g t ∈ U :=
    (tendsto_const_nhds.add hg).eventually (ho.mem_nhds (by simpa using hy))
  obtain ⟨r, hr, hr'⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp
    (mem_nhdsWithin_of_mem_nhds (hev.and hv))
  obtain ⟨t, ht, ht'⟩ := wave_hits ((y - g 0) / n 0) (lt_min (show 0 < r from hr) one_pos)
  obtain ⟨h₁, h₂⟩ := hr' ⟨ht.1, ht.2.trans_le (min_le_left _ _)⟩
  have hf : Int.fract (t - s 0 + s 0) = t := by
    rw [sub_add_cancel, Int.fract_eq_self.mpr ⟨ht.1.le, ht.2.trans_le (min_le_right _ _)⟩]
  refine ⟨t - s 0, ?_, Fin.cases (by rw [hf]; exact ht.1.ne') h₁⟩
  rw [Fin.sum_univ_succ, pulse, hf, ht', mul_div_cancel₀ _ (by exact_mod_cast hn)]
  exact h₂

private theorem offset_distinct {α : Ω} {b : Fin (l + 1) → Ω} (hb : StrictMono b)
    (ha : α < b 0) (d : Fin (l + 1) → ℤ) (j : Fin l) :
    Int.fract (-(theta α * d 0 + theta (b 0)) +
      (theta α * d j.succ + theta (b j.succ))) ≠ 0 := by
  have hlt := hb j.succ_pos
  let M := hull (theta '' Iio (b j.succ))
  have hm : theta α ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨α, ha.trans hlt, rfl⟩)
  have hk : theta (b 0) ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨_, hlt, rfl⟩)
  have hd (i) : theta α * d i ∈ M := by
    simpa [Rat.smul_def, mul_comm] using M.smul_mem (d i : ℚ) hm
  intro he
  obtain ⟨n, hn⟩ := Int.fract_eq_zero_iff.mp he
  apply theta_avoid _ (q := 1) one_ne_zero (M.sub_mem (hd j.succ) (M.add_mem (hd 0) hk))
  refine (AddCircle.coe_eq_zero_iff _).mpr ⟨n, ?_⟩
  rw [zsmul_one, hn]
  push_cast
  ring


/-- A target interval can be attained for an open set of phases and for
all nearby choices of the parameters, simultaneously. -/
theorem phase_neighbourhood {α : Ω} {b : Fin (l + 1) → Ω} (hb : StrictMono b)
    (ha : α < b 0) (d n : Fin (l + 1) → ℤ) (hn : n 0 ≠ 0)
    {U : Set ℝ} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ O : Set UnitAddCircle, IsOpen O ∧ O.Nonempty ∧
      ∃ V ∈ 𝓝 (theta α), ∃ W ∈ 𝓝 (theta ∘ b), ∀ x : ℝ, (x : UnitAddCircle) ∈ O →
        ∀ y ∈ V, ∀ z ∈ W, (∑ j, (n j : ℝ) * pulse (x + (y * d j + z j))) ∈ U := by
  let s := fun j ↦ theta α * d j + theta (b j)
  obtain ⟨x, hx, hx'⟩ := approximate n hn s (offset_distinct hb ha d) ho hu
  let F := fun p : ℝ × ℝ × (Fin (l + 1) → ℝ) ↦
    ∑ j, (n j : ℝ) * pulse (p.1 + (p.2.1 * d j + p.2.2 j))
  have hc : ContinuousAt F (x, theta α, theta ∘ b) := by
    refine tendsto_finsetSum _ fun j _ ↦ tendsto_const_nhds.mul ?_
    have hh : Continuous (fun p : ℝ × ℝ × (Fin (l + 1) → ℝ) ↦
        p.1 + (p.2.1 * d j + p.2.2 j)) := by fun_prop
    exact (continuousAt_pulse (hx' j)).tendsto.comp (hh.tendsto _)
  obtain ⟨P, hp, Q, hq, ht⟩ := mem_nhds_prod_iff.mp (hc.preimage_mem_nhds (ho.mem_nhds hx))
  obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp hq
  obtain ⟨P', hP, hP', hxP⟩ := mem_nhds_iff.mp hp
  refine ⟨(fun x : ℝ ↦ (x : UnitAddCircle)) '' P', QuotientAddGroup.isOpenMap_coe P' hP',
    ⟨_, mem_image_of_mem _ hxP⟩, V, hv, W, hw, ?_⟩
  rintro t ⟨r, hr, he⟩ y hy z hz
  simp_rw [pulse_shift (x := t) (y := r) he.symm]
  exact ht (show (r, y, z) ∈ P ×ˢ Q from ⟨hP hr, hs ⟨hy, hz⟩⟩)

end TopologyByExample.PengWu

end
end _Consolidated_016

-- Source: TopologyByExample.Theorems.PengAnalysisDensity
section _Consolidated_017

/-!
# Simultaneous approximation in the Peng–Wu group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {k l : ℕ}

private theorem condensation (A : Set (Fin k → Ω)) (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i)
    (β : Ω) :
    ∃ a ∈ A, (∀ i, β < a i) ∧ ∀ V ∈ 𝓝 (theta ∘ a), ∀ γ,
      ∃ u ∈ A, theta ∘ u ∈ V ∧ ∀ i, γ < u i := by
  choose f hf hg using fun ξ ↦ ha (max β ξ)
  by_contra! h
  have hx (ξ : Ω) : ∃ V ∈ countableBasis (Fin k → ℝ), theta ∘ f ξ ∈ V ∧
      ∃ γ, ∀ u ∈ A, theta ∘ u ∈ V → ∃ i, u i ≤ γ := by
    obtain ⟨U, hu, γ, hγ⟩ := h _ (hf ξ) (fun i ↦ (le_max_left _ _).trans_lt (hg ξ i))
    obtain ⟨V, hv, hx, hvu⟩ := (isBasis_countableBasis _).mem_nhds_iff.mp hu
    exact ⟨V, hv, hx, γ, fun u h' hu' ↦ hγ u h' (hvu hu')⟩
  choose V hv hV γ hγ using hx
  obtain ⟨_, -, hS⟩ := exists_not_bddAbove_fiber_of_mapsTo
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ)
    (f := V) (countable_countableBasis _) (fun ξ _ ↦ hv ξ)
  obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hS
  obtain ⟨η, hη, hη'⟩ := not_bddAbove_iff.mp hS (γ ξ)
  have he : V ξ = V η := Eq.trans hξ.2 (Eq.symm hη.2)
  obtain ⟨i, hi⟩ := hγ ξ _ (hf η) (he.symm ▸ hV η)
  exact (hη'.trans ((le_max_right _ _).trans_lt (hg η i))).not_ge hi

/-- Oscillation count used for the Peng–Wu generators. -/
abbrev count := osc (fun b a ↦ weight a b) traceBelow

private theorem bounded_orbit {A : Set (Fin k → Ω)} (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i)
    (hm : ∀ a ∈ A, StrictMono a) {U : Set (Fin k → UnitAddCircle)} (ho : IsOpen U)
    (hu : U.Nonempty) :
    ∃ N : ℕ, ∃ A' ⊆ A, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      ∀ a ∈ A', ∀ u : Fin k → UnitAddCircle, ∃ m ≤ N,
        u + m • (fun i ↦ (theta (a i) : UnitAddCircle)) ∈ U := by
  choose f hf hg using ha
  choose N hN using fun ξ ↦ uniformKronecker k _ (theta_independent.comp _ (hm _ (hf ξ)).injective)
    U ho hu
  obtain ⟨n, hs⟩ := exists_not_bddAbove_fiber
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ) N
  refine ⟨n, f '' (univ ∩ N ⁻¹' {n}), image_subset_iff.mpr (fun ξ _ ↦ hf ξ), ?_, ?_⟩
  · intro γ
    obtain ⟨ξ, hξ, hh⟩ := not_bddAbove_iff.mp hs γ
    exact ⟨f ξ, mem_image_of_mem _ hξ, fun i ↦ hh.trans (hg ξ i)⟩
  · rintro _ ⟨ξ, hξ, rfl⟩
    rw [← show N ξ = n from hξ.2]
    exact hN ξ

/-- Proposition 11 of Peng and Wu, assuming the two oscillation principles.
The tuple of coordinates can be chosen strictly below the generator indices. -/
theorem simultaneous (hc : OscHypothesis count) (hd : OffsetHypothesis count)
    {A : Set (Fin k → Ω)} {B : Set (Fin (l + 1) → Ω)}
    (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (hb : ∀ γ, ∃ b ∈ B, ∀ j, γ < b j)
    (hma : ∀ a ∈ A, StrictMono a) (hmb : ∀ b ∈ B, StrictMono b)
    (n : Fin (l + 1) → ℤ) (hn : n 0 ≠ 0) (U : Fin k → Set ℝ)
    (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, (U i).Nonempty) :
    ∃ a ∈ A, ∃ b ∈ B, (∀ i, a i < b 0) ∧
      ∀ i, (∑ j, (n j : ℝ) * generator (b j) (a i)) ∈ U i := by
  obtain ⟨A', hA, B', hB, ha', hb', d, he⟩ := hd k l A B ha hb hma hmb
  obtain ⟨σ, hσ, -, hnearA⟩ := condensation A' ha' ⊥
  obtain ⟨δ, hδ⟩ := (finite_range σ).bddAbove
  obtain ⟨η, hη, hη', hnearB⟩ := condensation B' hb' δ
  choose O hO hne V hv W hw hhit using fun i ↦ phase_neighbourhood (hmb _ (hB hη))
    ((hδ (mem_range_self i)).trans_lt (hη' 0)) (d i) n hn (ho i) (hu i)
  let A₀ := {a ∈ A' | ∀ i, theta (a i) ∈ V i}
  let B₀ := {b ∈ B' | ∀ i, theta ∘ b ∈ W i}
  have ha₀ : ∀ γ, ∃ a ∈ A₀, ∀ i, γ < a i := by
    intro γ
    have hev : ∀ᶠ x in 𝓝 (theta ∘ σ), ∀ i, x i ∈ V i :=
      eventually_all.mpr fun i ↦ (continuous_apply i).continuousAt (hv i)
    obtain ⟨a, h, hh, h'⟩ := hnearA _ hev γ
    exact ⟨a, ⟨h, hh⟩, h'⟩
  have hb₀ : ∀ γ, ∃ b ∈ B₀, ∀ j, γ < b j := by
    intro γ
    have hev : ∀ᶠ x in 𝓝 (theta ∘ η), ∀ i, x ∈ W i := eventually_all.mpr hw
    obtain ⟨b, h, hh, h'⟩ := hnearB _ hev γ
    exact ⟨b, ⟨h, hh⟩, h'⟩
  choose t ht using hne
  obtain ⟨N, A₁, hsub, ha₁, horbit⟩ := bounded_orbit ha₀
    (fun a h ↦ hma a (hA h.1)) (isOpen_set_pi (toFinite univ) (fun i _ ↦ hO i))
    ⟨t, fun i _ ↦ ht i⟩
  let C := (fun b : Fin (l + 1) → Ω ↦ b 0) '' B₀
  have hC : ∀ γ, ∃ c ∈ C, γ < c := by
    intro γ
    obtain ⟨b, h, h'⟩ := hb₀ γ
    exact ⟨b 0, mem_image_of_mem _ h, h' 0⟩
  obtain ⟨a, ha₁', f, hf, hlt, hosc⟩ := hc k A₁ C ha₁ hC N
  obtain ⟨m, hm, hphase⟩ := horbit a ha₁' fun i ↦
    count (a i) (f 0) • (theta (a i) : UnitAddCircle)
  let m' : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  obtain ⟨b, hb₀', hb'⟩ := hf m'
  change b 0 = f m' at hb'
  have hab (i) : a i < b 0 := hb'.symm ▸ hlt i m'
  have ha₀' := hsub ha₁'
  refine ⟨a, hA ha₀'.1, b, hB hb₀'.1, hab, fun i ↦ ?_⟩
  let x := theta (a i) * count (a i) (b 0)
  have hx : (x : UnitAddCircle) ∈ O i := by
    unfold x
    rw [hb', hosc, mul_comm, ← nsmul_eq_mul, AddCircle.coe_nsmul, add_smul]
    exact hphase i trivial
  convert hhit i x hx _ (ha₀'.2 i) _ (hb₀'.2 i) using 1
  apply Finset.sum_congr rfl
  intro j _
  have hbj : a i < b j := (hab i).trans_le ((hmb b (hB hb₀'.1)).monotone (Fin.zero_le j))
  rw [generator, ite_eq_left hbj]
  have hij : (count (a i) (b j) : ℝ) = count (a i) (b 0) + (d i j : ℝ) := by
    exact_mod_cast he a ha₀'.1 b hb₀'.1 hab i j
  change _ * pulse (theta (a i) * count (a i) (b j) + theta (b j)) = _
  rw [hij, mul_add, add_assoc]
  rfl

end TopologyByExample.PengWu

end
end _Consolidated_017

-- Source: TopologyByExample.Theorems.PengAnalysisGroup
section _Consolidated_018

/-!
# Hereditary Lindelöfness of the Peng–Wu group from oscillation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- Evaluate an integer linear combination of the generators at a coordinate. -/
def evaluate (s : Finset Ω) (f : Ω → ℤ) (α : Ω) : ℝ :=
  ∑ j ∈ s, (f j : ℝ) * generator j α

/-- Every point has a finite word representation. Its sum can be padded
by zero terms to cover extra coordinates. -/
theorem word_representation (x : Space) :
    ∃ (s : Finset Ω) (f : Ω → ℤ), ∀ t ⊇ s, ∀ α, x.val α = evaluate t f α := by
  obtain ⟨x, hx⟩ := x
  change ∃ (s : Finset Ω) (f : Ω → ℤ), ∀ t ⊇ s, ∀ α, x α = evaluate t f α
  induction hx using AddSubgroup.closure_induction with
  | mem z hz =>
    obtain ⟨j, rfl⟩ := hz
    refine ⟨{j}, fun i ↦ if i = j then 1 else 0, fun t ht α ↦ ?_⟩
    have hj := Finset.singleton_subset_iff.mp ht
    simp [evaluate, ite_mul, hj]
  | zero => exact ⟨∅, 0, fun t _ α ↦ by simp [evaluate]⟩
  | add x y _ _ hx hy =>
    obtain ⟨s, f, hf⟩ := hx
    obtain ⟨u, g, hg⟩ := hy
    refine ⟨s ∪ u, f + g, fun t ht α ↦ ?_⟩
    rw [Pi.add_apply, hf t (Finset.subset_union_left.trans ht),
      hg t (Finset.subset_union_right.trans ht)]
    simp [evaluate, add_mul, Finset.sum_add_distrib]
  | neg x _ hx =>
    obtain ⟨s, f, hf⟩ := hx
    exact ⟨s, -f, fun t ht α ↦ by simp [hf t ht, evaluate]⟩

private theorem basic {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) (ξ : Ω) :
    ∃ (s : Finset Ω) (f : Ω → ℤ) (V : Ω → Set ℝ), ξ ∈ s ∧
      (∀ α, x.val α = evaluate s f α) ∧ (∀ α ∈ s, IsOpen (V α) ∧ x.val α ∈ V α) ∧
      ∀ y : Space, (∀ α ∈ s, y.val α ∈ V α) → y ∈ U := by
  obtain ⟨t, f, hf⟩ := word_representation x
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw x.val hx
  let s := insert ξ (F ∪ t)
  have hF : F ⊆ s := Finset.subset_union_left.trans (Finset.subset_insert _ _)
  have ht : t ⊆ s := Finset.subset_union_right.trans (Finset.subset_insert _ _)
  refine ⟨s, f, fun α ↦ if α ∈ F then V α else univ, Finset.mem_insert_self _ _,
    hf s ht, ?_, ?_⟩
  · intro α _
    dsimp only
    split
    · rename_i h
      exact hv α h
    · exact ⟨isOpen_univ, trivial⟩
  · intro y hy
    apply hs (a := y.val)
    intro α h
    have hh : α ∈ F := h
    simpa [hh] using hy α (hF hh)

private theorem clean (h : ¬HereditarilyLindelofSpace Space) :
    ∃ (S : Set Ω) (D H : Ω → Finset Ω) (f : Ω → Ω → ℤ) (V : Ω → Ω → Set ℝ),
      ¬BddAbove S ∧
      (∀ ξ ∈ S, (H ξ).Nonempty ∧ H ξ ⊆ D ξ ∧ ∀ j ∈ H ξ, f ξ j ≠ 0) ∧
      (∀ ξ ∈ S, ∀ α ∈ D ξ, V ξ α ∈ countableBasis ℝ ∧ evaluate (H ξ) (f ξ) α ∈ V ξ α) ∧
      (∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ D ξ, ∀ β ∈ D η, α < β) ∧
      ∀ ξ ∈ S, ∀ η ∈ S, ξ < η →
        ¬∀ α ∈ D ξ, evaluate (H η) (f η) α ∈ V ξ α := by
  obtain ⟨x, U, ho, hx, hsep⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  choose G f W hm he hw hU using fun ξ ↦ basic (ho ξ) (hx ξ) ξ
  have hunc : ¬(G '' univ).Countable := by
    intro hc
    refine not_countable_univ (α := Ω)
      ((hc.biUnion fun t _ ↦ t.finite_toSet.countable).mono ?_)
    exact fun ξ _ ↦ mem_biUnion (mem_image_of_mem G (mem_univ ξ)) (hm ξ)
  obtain ⟨S₀, -, h₀, hi⟩ := exists_injOn_not_bddAbove G hunc
  obtain ⟨S₁, -, h₁, R, hR⟩ := exists_indexed_deltaSystem h₀ G hi
  have hRG (ξ) (hξ : ξ ∈ S₁) : R ⊆ G ξ := by
    obtain ⟨η, hη, hξη⟩ := not_bddAbove_iff.mp h₁ ξ
    rw [← hR ξ hξ η hη hξη.ne]
    exact Finset.inter_subset_left
  let D := fun ξ ↦ G ξ \ R
  let H := fun ξ ↦ (D ξ).filter (fun j ↦ f ξ j ≠ 0)
  have split (ξ) (hξ : ξ ∈ S₁) (α) :
      (x ξ).val α = evaluate (H ξ) (f ξ) α + evaluate R (f ξ) α := by
    rw [he]
    unfold evaluate H D
    rw [Finset.sum_filter_of_ne, Finset.sum_sdiff (hRG ξ hξ)]
    exact fun j _ hn hj ↦ hn (by rw [hj]; simp)
  obtain ⟨g, h₂⟩ := exists_not_bddAbove_fiber h₁ fun ξ (j : R) ↦ f ξ j
  let S₂ := S₁ ∩ (fun ξ (j : R) ↦ f ξ j) ⁻¹' {g}
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove h₂
  let r := evaluate R (f ζ)
  have he' (ξ) (hξ : ξ ∈ S₂) (α) :
      (x ξ).val α = evaluate (H ξ) (f ξ) α + r α := by
    rw [split ξ hξ.1]
    congr 1
    apply Finset.sum_congr rfl
    intro j hj
    have hh : f ξ j = f ζ j := (congrFun hξ.2 ⟨j, hj⟩).trans (congrFun hζ.2 ⟨j, hj⟩).symm
    rw [hh]
  have bad : {ξ ∈ S₂ | H ξ = ∅}.Subsingleton := by
    intro ξ hξ η hη
    apply injective_of_rightSeparated hx hsep
    exact Subtype.ext (funext fun α ↦ by
      simp [he' ξ hξ.1, he' η hη.1, hξ.2, hη.2, evaluate])
  let S₃ := S₂ \ {ξ ∈ S₂ | H ξ = ∅}
  have h₃ : ¬BddAbove S₃ := not_bddAbove_diff h₂ bad.countable
  have fail (γ) : (S₃ ∩ {ξ | ¬∀ α ∈ D ξ, γ < α}).Countable := by
    refine ((OmegaOne.countable_Iic γ).biUnion fun α _ ↦
      (show {ξ ∈ S₃ | α ∈ D ξ}.Subsingleton from ?_).countable).mono ?_
    · intro ξ hξ η hη
      by_contra hn
      have hmem := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hξ.2).1,
        (Finset.mem_sdiff.mp hη.2).1⟩
      rw [hR ξ hξ.1.1.1 η hη.1.1.1 hn] at hmem
      exact (Finset.mem_sdiff.mp hξ.2).2 hmem
    · rintro ξ ⟨hξ, hh⟩
      push Not at hh
      obtain ⟨α, ha, hα⟩ := hh
      exact mem_biUnion hα ⟨hξ, ha⟩
  obtain ⟨S, hs, hS, hthin⟩ := exists_thin' h₃ (fun ξ ↦ (D ξ).sup id)
    (fun γ ξ ↦ ∀ α ∈ D ξ, γ < α) fail fun _ _ _ h h' α hα ↦ h.trans_lt (h' α hα)
  have hs₂ (ξ) (hξ : ξ ∈ S) : ξ ∈ S₂ := (hs hξ).1
  have aux (ξ) (hξ : ξ ∈ S) (α) (hα : α ∈ G ξ) :
      ∃ T ∈ countableBasis ℝ, evaluate (H ξ) (f ξ) α ∈ T ∧
        ∀ t ∈ T, t + r α ∈ W ξ α := by
    have h₀ := (hw ξ α hα).2
    rw [he' ξ (hs₂ ξ hξ)] at h₀
    exact (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (u := (fun t ↦ t + r α) ⁻¹' W ξ α) h₀
      ((hw ξ α hα).1.preimage (continuous_id.add continuous_const))
  choose! V hv hy hsub using aux
  obtain ⟨v, -, h₄⟩ := exists_not_bddAbove_fiber_of_mapsTo hS
    (f := fun ξ (j : R) ↦ V ξ j) (countable_pi fun _ ↦ countable_countableBasis ℝ)
    (fun ξ hξ j ↦ hv ξ hξ _ (hRG ξ (hs₂ ξ hξ).1 j.property))
  refine ⟨_, D, H, f, V, h₄, ?_, ?_, ?_, ?_⟩
  · intro ξ hξ
    refine ⟨Finset.ne_empty_iff_nonempty.mp (fun heq ↦
      (hs hξ.1).2 ⟨hs₂ ξ hξ.1, heq⟩), Finset.filter_subset _ _,
      fun j hj ↦ (Finset.mem_filter.mp hj).2⟩
  · intro ξ hξ α hα
    have hh := (Finset.mem_sdiff.mp hα).1
    exact ⟨hv ξ hξ.1 α hh, hy ξ hξ.1 α hh⟩
  · intro ξ hξ η hη hlt α hα β hβ
    exact (Finset.le_sup (f := id) hα).trans_lt (hthin ξ hξ.1 η hη.1 hlt β hβ)
  · intro ξ hξ η hη hlt hh
    apply hsep ξ η hlt
    apply hU
    intro α hα
    rw [he' η (hs₂ η hη.1)]
    apply hsub ξ hξ.1 α hα
    by_cases hr : α ∈ R
    · have heq : V ξ α = V η α :=
        (congrFun hξ.2 ⟨α, hr⟩).trans (congrFun hη.2 ⟨α, hr⟩).symm
      rw [heq]
      exact hy η hη.1 α (hRG η (hs₂ η hη.1).1 hr)
    · exact hh α (Finset.mem_sdiff.mpr ⟨hα, hr⟩)


private theorem enum (F : Ω → Finset Ω) {S : Set Ω} {k : ℕ}
    (h : ∀ ξ ∈ S, (F ξ).card = k) :
    ∃ a : Ω → Fin k → Ω, ∀ ξ ∈ S, StrictMono (a ξ) ∧ ∀ α, α ∈ F ξ ↔ ∃ i, a ξ i = α := by
  classical
  refine ⟨fun ξ ↦ if hξ : ξ ∈ S then (F ξ).orderEmbOfFin (h ξ hξ) else fun _ ↦ ⊥, ?_⟩
  intro ξ hξ
  simp only [dite_eq_left hξ]
  refine ⟨(Finset.orderEmbOfFin _ _).strictMono, fun α ↦ ?_⟩
  rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ (h ξ hξ)]
  rfl

private theorem high {S : Set Ω} (hS : ¬BddAbove S) {D : Ω → Finset Ω}
    (h : ∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ D ξ, ∀ β ∈ D η, α < β) (γ : Ω) :
    ∃ ξ ∈ S, ∀ α ∈ D ξ, γ < α := by
  by_contra! hh
  choose! g hg hle using hh
  have hi : InjOn g S := by
    intro ξ hξ η hη he
    by_contra hn
    rcases lt_or_gt_of_ne hn with hlt | hlt
    · exact (h ξ hξ η hη hlt _ (hg ξ hξ) _ (hg η hη)).ne he
    · exact (h η hη ξ hξ hlt _ (hg η hη) _ (hg ξ hξ)).ne he.symm
  exact not_bddAbove_iff_not_countable.mp hS
    (MapsTo.countable_of_injOn (fun ξ hξ ↦ hle ξ hξ) hi (OmegaOne.countable_Iic γ))

/-- Hereditary Lindelöfness of the Peng–Wu group follows from the oscillation
progressions and constant differences of columns. -/
theorem hereditary_of_osc (hc : OscHypothesis count) (hd : OffsetHypothesis count) :
    HereditarilyLindelofSpace Space := by
  by_contra h
  obtain ⟨S, D, H, f, V, hS, hH, hV, hthin, hsep⟩ := clean h
  let widths := fun ξ ↦ ((D ξ).card, (H ξ).card)
  obtain ⟨⟨k, p⟩, hw⟩ := exists_not_bddAbove_fiber hS widths
  obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hw
  have hp : 0 < p := by
    rw [← show (H ξ).card = p from congrArg Prod.snd hξ.2]
    exact Finset.card_pos.mpr (hH ξ hξ.1).1
  obtain ⟨l, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
  let S₁ := S ∩ widths ⁻¹' {(k, l + 1)}
  obtain ⟨a, ha⟩ := enum D (S := S₁) (k := k) (fun _ h ↦ congrArg Prod.fst h.2)
  obtain ⟨b, hb⟩ := enum H (S := S₁) (k := l + 1) (fun _ h ↦ congrArg Prod.snd h.2)
  have ma (ξ) (hξ : ξ ∈ S₁) (i) : a ξ i ∈ D ξ := ((ha ξ hξ).2 _).mpr ⟨i, rfl⟩
  have mb (ξ) (hξ : ξ ∈ S₁) (j) : b ξ j ∈ H ξ := ((hb ξ hξ).2 _).mpr ⟨j, rfl⟩
  obtain ⟨n, hn⟩ := exists_not_bddAbove_fiber hw (fun ξ j ↦ f ξ (b ξ j))
  let S₂ := S₁ ∩ (fun ξ j ↦ f ξ (b ξ j)) ⁻¹' {n}
  obtain ⟨U, hu, ht⟩ := exists_not_bddAbove_fiber_of_mapsTo hn
    (f := fun ξ i ↦ V ξ (a ξ i)) (countable_pi fun _ ↦ countable_countableBasis ℝ)
    (fun ξ hξ i ↦ (hV ξ hξ.1.1 _ (ma ξ hξ.1 i)).1)
  let T := S₂ ∩ (fun ξ i ↦ V ξ (a ξ i)) ⁻¹' {U}
  have hhi := high ht (D := D)
    (fun ξ hξ η hη ↦ hthin ξ hξ.1.1.1 η hη.1.1.1)
  have hA (γ) : ∃ u ∈ a '' T, ∀ i, γ < u i := by
    obtain ⟨ξ, hξ, hh⟩ := hhi γ
    exact ⟨a ξ, mem_image_of_mem _ hξ, fun i ↦ hh _ (ma ξ hξ.1.1 i)⟩
  have hB (γ) : ∃ u ∈ b '' T, ∀ i, γ < u i := by
    obtain ⟨ξ, hξ, hh⟩ := hhi γ
    exact ⟨b ξ, mem_image_of_mem _ hξ, fun j ↦
      hh _ ((hH ξ hξ.1.1.1).2.1 (mb ξ hξ.1.1 j))⟩
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove ht
  have hn₀ : n 0 ≠ 0 := by
    rw [← congrFun (show (fun j ↦ f ζ (b ζ j)) = n from hζ.1.2) 0]
    exact (hH ζ hζ.1.1.1).2.2 _ (mb ζ hζ.1.1 0)
  have hnU (i) : (U i).Nonempty := by
    rw [← congrFun (show (fun i ↦ V ζ (a ζ i)) = U from hζ.2) i]
    exact ⟨_, (hV ζ hζ.1.1.1 _ (ma ζ hζ.1.1 i)).2⟩
  obtain ⟨_, ⟨ξ, hx, rfl⟩, _, ⟨η, hy, rfl⟩, hlt, hh⟩ :=
    simultaneous hc hd hA hB (forall_mem_image.mpr fun ξ hξ ↦ (ha ξ hξ.1.1).1)
      (forall_mem_image.mpr fun ξ hξ ↦ (hb ξ hξ.1.1).1)
      n hn₀ U (fun i ↦ isOpen_of_mem_countableBasis (hu i)) hnU
  have hxy : ξ < η := by
    have h₀ := (hH η hy.1.1.1).2.1 (mb η hy.1.1 0)
    obtain ⟨i, hi⟩ := ((ha η hy.1.1).2 _).mp h₀
    rcases lt_trichotomy ξ η with h | rfl | h
    · exact h
    · exact ((hlt i).ne hi).elim
    · exact ((hlt i).not_ge (hthin η hy.1.1.1 ξ hx.1.1.1 h _ h₀ _ (ma ξ hx.1.1 i)).le).elim
  apply hsep ξ hx.1.1.1 η hy.1.1.1 hxy
  intro α hα
  obtain ⟨i, rfl⟩ := ((ha ξ hx.1.1).2 _).mp hα
  rw [show V ξ (a ξ i) = U i from congrFun hx.2 i]
  suffices (∑ j, (n j : ℝ) * generator (b η j) (a ξ i)) = evaluate (H η) (f η) (a ξ i) by
    rw [← this]
    exact hh i
  refine Finset.sum_bij (fun j _ ↦ b η j) (fun j _ ↦ mb η hy.1.1 j)
    (fun _ _ _ _ he ↦ (hb η hy.1.1).1.injective he) ?_ ?_
  · intro α hα
    obtain ⟨j, rfl⟩ := ((hb η hy.1.1).2 _).mp hα
    exact ⟨j, Finset.mem_univ _, rfl⟩
  · intro j _
    rw [show f η (b η j) = n j from congrFun hy.1.2 j]

end TopologyByExample.PengWu

end
end _Consolidated_018

-- Source: TopologyByExample.Theorems.PengOffsets
section _Consolidated_019

/-!
# Constant offsets for Peng–Wu oscillations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}

/-- Thin two cofinal tuple families so that column differences are constant. -/
theorem offsets (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    OffsetHypothesis (osc e L) := by
  intro k l A B hA hB _ hmono
  obtain ⟨F, hf, h⟩ := reflection he L A B
  obtain ⟨δ, -, hd, hc, -⟩ := exists_closedUnder F hf ⊥
  obtain ⟨a, ha, hu⟩ := hA δ
  obtain ⟨b, hb, hv⟩ := hB δ
  obtain ⟨b', hb', hv', hal⟩ := align he hL hd (h δ hc) a hb (fun j ↦ (hv j).le)
  obtain ⟨A', ha', B', hb'', hA', hB', hr⟩ :=
    replicate he hL hd (h δ hc) ha (fun i ↦ (hu i).le) hb' hv' hal (Nat.succ_pos _)
  refine ⟨A', ha', B', hb'', hA', hB', fun i j ↦
    (initial e L δ (a i) (b' j) : ℤ) - initial e L δ (a i) (b' 0), ?_⟩
  intro r hm s hn hs i j
  obtain ⟨n, hk⟩ := hr r hm s hn
    (fun i j ↦ (hs i).trans_le ((hmono s (hb'' hn)).monotone (Fin.zero_le j))) i
  rw [hk j, hk 0]
  dsimp only
  omega

/-- On any cofinal subset of the ordinals, two columns can be required
to differ by a prescribed positive integer throughout a cofinal row family. -/
theorem prescribed (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    PairOffset (osc e L) := by
  intro X hX p _
  let A := {a : Fin 1 → Ω | a 0 ∈ X}
  let B := {b : Fin 2 → Ω | ∀ j, b j ∈ X}
  obtain ⟨F, hf, h⟩ := reflection he L A B
  obtain ⟨δ, hd, hc, a, ha, hu, b, hb, hv, c, hc', hw, hm, hn⟩ :=
    pair_prototype e L he hL X hX p F hf
  let t (j : Fin 2) := if j = 0 then b else c
  have ht : t ∈ B := by
    intro j
    unfold t
    split <;> assumption
  have hv' (j : Fin 2) : δ ≤ t j := by unfold t; split <;> assumption
  have hal : Aligned e L δ (fun _ : Fin 1 ↦ a) t := by
    intro i
    refine ⟨False, fun j ↦ ?_⟩
    obtain ⟨x, hx, hx', hgt⟩ := hm (t j) (by unfold t; split <;> simp)
    exact ⟨x, hx, hx', iff_false_intro hgt.not_ge⟩
  obtain ⟨A', ha', B', hb', hA', hB', hr⟩ :=
    replicate he hL hd (h δ hc) (a := fun _ ↦ a) ha (fun _ ↦ hu) ht hv' hal (by decide)
  refine ⟨(fun r ↦ r 0) '' A', ?_, ?_, ?_⟩
  · rintro _ ⟨r, h, rfl⟩
    exact ha' h
  · intro γ
    obtain ⟨r, hu, hx⟩ := hA' γ
    exact ⟨_, mem_image_of_mem _ hu, hx 0⟩
  intro γ
  obtain ⟨s, hs, hy⟩ := hB' γ
  refine ⟨s 0, hb' hs 0, s 1, hb' hs 1, hy 0, hy 1, ?_⟩
  rintro _ ⟨r, hr', rfl⟩ h₀ h₁
  have hlt (i : Fin 1) (j : Fin 2) : r i < s j := by
    fin_cases i
    fin_cases j
    · exact h₀
    exact h₁
  obtain ⟨n, hk⟩ := hr r hr' s hs hlt 0
  rw [hk 1, hk 0]
  change initial e L δ a c + n = initial e L δ a b + n + p
  change initial e L δ a c = initial e L δ a b + p at hn
  omega


/-- The Peng–Wu group is hereditarily Lindelöf. -/
theorem hereditary : HereditarilyLindelofSpace Space :=
  hereditary_of_osc (oscHypothesis_of _ _ weight_coherent traceBelowAxioms)
    (offsets weight_coherent traceBelowAxioms)

/-- An open ω-cover without a countable ω-subcover. -/
theorem not_omega : ¬CoverGames.CountableSubcover .omega Space :=
  not_omega_of_pairOffset (prescribed weight_coherent traceBelowAxioms)


end TopologyByExample.PengWu

end
end _Consolidated_019

-- Source: TopologyByExample.Theorems.ScatteredAnticompact
section _Consolidated_020

/-!
# Compact-open homeomorphism groups of scattered anticompact spaces

Scatteredness makes each orbit discrete. Anticompactness makes every compact-open test
depend on the images of just finitely many points. The finite-test criterion for scattered
spaces therefore applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- The compact-open topology on the homeomorphisms of a scattered anticompact space
makes them a topological group. -/
theorem scattered_anticompact_compactOpenHomeoGroup {X : Type*} [TopologicalSpace X]
    [ScatteredSpace X] [AnticompactSpace X] : CompactOpenHomeoGroup X :=
  OpenProblems.Solutions.CompactOpenPermutations.of_scattered fun hK _ _ ↦
    Or.inl (AnticompactSpace.finite_of_isCompact _ hK)

end TopologyByExample.HomeoGroups

end
end _Consolidated_020

-- Source: TopologyByExample.Theorems.ScatteredGaps
section _Consolidated_021

/-!
# Scattered spaces and obstructions to scatteredness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.ScatteredGaps

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A point is the only candidate for an isolated point of its own closure. -/
theorem td [ScatteredSpace X] : TDSpace X := by
  constructor
  intro x
  obtain ⟨y, hy, U, hu, h⟩ := ScatteredSpace.exists_isolated
    (s := closure ({x} : Set X)) ⟨x, subset_closure rfl⟩
  obtain ⟨V, hvu, hv, hyv⟩ := mem_nhds_iff.mp hu
  obtain ⟨z, hzv, he⟩ := mem_closure_iff.mp hy V hv hyv
  have hxv : x ∈ V := (show z = x from he) ▸ hzv
  have he : x = y := h ⟨hvu hxv, subset_closure rfl⟩
  subst y
  exact ⟨V, _, hv, isClosed_closure, Subset.antisymm
    (singleton_subset_iff.mpr ⟨hxv, subset_closure rfl⟩) (inter_subset_inter_left _ hvu |>.trans h)⟩

private theorem finite_remainder [T1Space Y] [ScatteredSpace X] {f : X → Y}
    (hf : IsOpenEmbedding f) (h : (range f)ᶜ.Finite) : ScatteredSpace Y := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hn : (s ∩ range f).Nonempty
  · exact ScatteredSpace.exists_isolated_of_isOpenEmbedding hf hn
  have hfin := h.subset (show s ⊆ (range f)ᶜ from fun y hy hr => hn ⟨y, hy, hr⟩)
  obtain ⟨x, hx⟩ := hs
  exact ⟨x, hx, _, (hfin.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
    (fun h => h.2 rfl), fun z hz => by by_contra h; exact hz.1 ⟨hz.2, h⟩⟩

open RankExtension in
/-- Removing the two new points leaves the open ordinal subspace. -/
theorem rank : ScatteredSpace RankExtension := by
  have := OmegaOne.scatteredSpace
  refine finite_remainder openEmbedding_pt ((finite_range apex).subset ?_)
  rintro (a|b) h
  · exact (h (mem_range_self _)).elim
  · exact mem_range_self _

open OpenProblems.Solutions.T2NotUrysohnSeqCompact in
/-- A scattered product and two poles. -/
theorem poles : ScatteredSpace Pt := by
  have := OmegaOne.scatteredSpace
  have : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.mpr inferInstance
  have he : IsOpenEmbedding Pt.old :=
    .of_continuous_injective_isOpenMap continuous_old old_injective fun _ => isOpen_image_old
  refine finite_remainder he ((finite_range Pt.pole).subset ?_)
  rintro (a|b) h
  · exact (h (mem_range_self _)).elim
  · exact mem_range_self _

open Spaces.DeletedFortCube in
/-- A deleted cube embeds into a triple product of scattered spaces. -/
theorem fort : ScatteredSpace Space := by
  let K := OnePoint DiscreteReal
  have : ScatteredSpace K := scatteredSpace_onePoint_iff.mpr inferInstance
  let f : Space → K × K × K := fun x => (x.val 0, x.val 1, x.val 2)
  refine ScatteredSpace.of_injective (f := f) ?_ ?_
  · intro x y h
    simp only [f, Prod.mk.injEq] at h
    apply Subtype.ext
    funext i
    fin_cases i
    · exact h.1
    · exact h.2.1
    · exact h.2.2
  · exact ((continuous_apply _).comp continuous_subtypeVal).prodMk
      (((continuous_apply _).comp continuous_subtypeVal).prodMk
        ((continuous_apply _).comp continuous_subtypeVal))

open Spaces.CompactT1NonCompactOpenHomeoSpace Point in
/-- Every grid point is isolated and the two remaining points are relatively discrete. -/
theorem grid : ScatteredSpace Point := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hc : ∃ i j, cell i j ∈ s
  · obtain ⟨i, j, hj⟩ := hc
    have ho : IsOpen ({cell i j} : Set Point) := ⟨by simp, by simp⟩
    exact ⟨_, hj, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  have hf : s.Finite := ((finite_singleton infinity).insert apex).subset (by
    rintro (_|_|⟨i,j⟩) h
    · exact .inl rfl
    · exact .inr rfl
    · exact (hc ⟨i,j,h⟩).elim)
  exact ⟨x, hx, _, (hf.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
    (fun h => h.2 rfl), fun z hz => by by_contra h; exact hz.1 ⟨hz.2, h⟩⟩

open Spaces.WilanskyUltrafilterSpace in
/-- Removing all isolated natural numbers leaves a discrete remainder. -/
theorem wilansky : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hn : ∃ n, nat n ∈ s
  · obtain ⟨n, hn⟩ := hn
    have ho : IsOpen ({nat n} : Set Space) := by
      intro b h
      cases (show tip b = nat n from h)
    exact ⟨_, hn, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  cases x with
  | inl n => exact (hn ⟨n, hx⟩).elim
  | inr b =>
    refine ⟨_, hx, _, (open_window b univ_mem).mem_nhds (.inl rfl), ?_⟩
    rintro y ⟨hy | ⟨n, _, rfl⟩, hs⟩
    · exact hy
    exact (hn ⟨n, hs⟩).elim

open NonCoherentAlexandrovSpace in
/-- Each natural is maximal, and the two bottom points are incomparable. -/
theorem alex : ScatteredSpace NonCoherentAlexandrovSpace := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  by_cases hn : ∃ n : ℕ, (⟨.inr n⟩ : NonCoherentAlexandrovSpace) ∈ s
  · obtain ⟨n, hn⟩ := hn
    have ho : IsOpen ({⟨.inr n⟩} : Set NonCoherentAlexandrovSpace) := by
      apply isOpen_iff.mpr
      rintro x (rfl : x = _) y (rfl|h)
      · rfl
      · cases h.1
    exact ⟨_, hn, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  have ho : IsOpen {y | ncle x y} := by
    apply isOpen_iff.mpr
    intro a ha b hb
    exact NonCoherentAlexandrovSpace.specLE_iff.mp
      ((NonCoherentAlexandrovSpace.specLE_iff.mpr ha).trans
        (NonCoherentAlexandrovSpace.specLE_iff.mpr hb))
  refine ⟨_, hx, _, ho.mem_nhds (Or.inl rfl), ?_⟩
  rintro ⟨b|n⟩ ⟨hy, hs⟩
  · exact (hy.resolve_right (fun h => by cases h.2)).symm
  · exact (hn ⟨n, hs⟩).elim

open Spaces.TorsionHomeoNonCompactOpenSpace Point in
/-- The markers form a chain with no maximal point in the specialization order. -/
theorem markers : ¬ScatteredSpace Point := by
  intro h
  obtain ⟨_, ⟨n, rfl⟩, U, hu, hh⟩ := ScatteredSpace.exists_isolated (range_nonempty mark)
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  have he : mark (n+1) = mark n :=
    hh ⟨hvu (hv.1 n hx (show mark (n+1) ∈ tail n from Nat.le_succ _)), mem_range_self _⟩
  exact n.succ_ne_self (mark.inj he)

/-- A sheet contains a continuous injective copy of Novák's space. -/
theorem doubleNovak : ¬ScatteredSpace DoubleNovak.Space := fun _ =>
  NovakSpace.not_scatteredSpace
    (ScatteredSpace.of_injective (WithOrigins.chart_injective (p := DoubleNovak.point) false)
      (WithOrigins.continuous_chart _))

open OpenProblems.Solutions.TbeOp0265 in
/-- The embedding of Rudin's Dowker space obstructs scatteredness. -/
theorem dow :
    ¬ScatteredSpace OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker := by
  intro h
  apply RudinDowker.not_scatteredSpace
  refine ScatteredSpace.of_injective ?_ (continuous_iota RudinDowker.Space)
  intro x y he
  by_contra hn
  obtain ⟨C, hc, hxc, hyc⟩ := exists_isClopen_separating
    (isClosed_singleton (x := x)) (isClosed_singleton (x := y)) (by simpa)
  obtain ⟨_, _, _, _, hd, hx, hy⟩ := exists_separating_open RudinDowker.Space hc
  have e : emb RudinDowker.Space x = emb RudinDowker.Space y := congrArg Subtype.val he
  exact disjoint_left.mp hd (hx x (hxc rfl))
    (e.symm ▸ hy y (fun hh => disjoint_left.mp hyc hh rfl))

open OpenProblems.Solutions.Kulesza in
/-- Binary sequences using zero and one embed into Kulesza's space. -/
theorem kulesza : ¬ScatteredSpace KuleszaSpace := by
  intro h
  let b : Bool → OmegaOne := fun i => if i then Order.succ ⊥ else ⊥
  have hb (i) : ¬ Order.IsSuccLimit (b i) := by
    cases i
    · exact Order.not_isSuccLimit_bot
    · exact Order.not_isSuccLimit_succ _
  let f : (ℕ → Bool) → KuleszaSpace := fun x =>
    ⟨fun n => b (x n), hb _, fun _ h => (hb _ h).elim⟩
  apply not_subsingleton Bool
  apply scatteredSpace_pi_nat_iff.mp
  refine ScatteredSpace.of_injective (f := f) ?_ ?_
  · have hi : Function.Injective b := by
      intro i j he
      cases i <;> cases j <;> simp [b, (Order.lt_succ (⊥ : OmegaOne)).ne,
        (Order.lt_succ (⊥ : OmegaOne)).ne'] at *
    intro x y he
    exact funext fun n => hi (congrFun (congrArg Subtype.val he) n)
  · exact (continuous_pi fun n => (continuous_of_discreteTopology (f := b)).comp
      (continuous_apply n)).subtype_mk _

open S2MillerRefinements S2MillerRefinements.RatNiemytzki in
/-- The rational horizontal line in a single chart has no isolated points. -/
theorem corkscrew : ¬ScatteredSpace DeletedRatNiemytzkiCorkscrew := by
  intro h
  let r : ℚ → RatNiemytzki := fun q => ratPt q 1 one_pos
  have continuous_ratCast : Continuous ((↑) : ℚ → ℝ) := by
    rw [Metric.continuous_iff]
    intro x ε hε
    exact ⟨ε, hε, fun y hy => by rwa [Rat.dist_eq] at hy⟩
  have hr : Continuous r := by
    refine Continuous.subtype_mk ?_ _
    apply continuous_iff_continuousAt.mpr
    intro q
    exact (Niemytzki.continuousAt_ofPlane (q := ((q : ℝ), ((1 : ℚ) : ℝ)))
      (by simp)).comp (f := fun z : ℚ => ((z : ℝ), ((1 : ℚ) : ℝ)))
        (continuous_ratCast.prodMk continuous_const).continuousAt
  let f : ℚ → DeletedRatNiemytzkiCorkscrew := fun q =>
    ⟨ratNiemytzkiGluing.chart 0 (r q), by intro he; cases he⟩
  have hi : Function.Injective f := by
    intro q t he
    have e : r q = r t := (ratNiemytzkiGluing.closedEmbedding_chart 0).injective
      (congrArg Subtype.val he)
    have ee := congrArg (fun p : RatNiemytzki => p.val.toPlane.1) e
    simpa [r, toPlane_ratPt] using ee
  have := ScatteredSpace.of_injective hi
    (((ratNiemytzkiGluing.continuous_chart 0).comp hr).subtype_mk _)
  obtain ⟨x, _, U, hu, h⟩ := ScatteredSpace.exists_isolated (univ_nonempty (α := ℚ))
  obtain ⟨z, hz, hu⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin ({x}ᶜ) hu)
  exact hz (h ⟨hu, trivial⟩)

open OrdinalFan in
/-- Away from the two apices the closed quotient map has singleton fibres. -/
theorem ordinal : ScatteredSpace OrdinalFan := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs => ?_
  let t := s \ range apex
  rcases t.eq_empty_or_nonempty with he | ht
  · have hf : s.Finite := (finite_range apex).subset (sdiff_eq_empty.mp he)
    obtain ⟨x, hx⟩ := hs
    exact ⟨x, hx, _, (hf.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
      (fun h => h.2 rfl), fun z hz => by by_contra h; exact hz.1 ⟨hz.2, h⟩⟩
  obtain ⟨x, hx, U, hu, hh⟩ := ScatteredSpace.exists_isolated
    (ht.preimage surjective_collapse)
  obtain ⟨V, hvu, hv, hxv⟩ := mem_nhds_iff.mp hu
  have hn : collapse x ∉ collapse '' Vᶜ := by
    rintro ⟨z, hz, he⟩
    have hx' : collapse x ∉ range apex := hx.2
    cases x with
    | pt a i =>
      have : z ∈ collapse ⁻¹' {OrdinalFan.grid a i} := he
      rw [preimage_grid] at this
      exact hz ((mem_singleton_iff.mp this).symm ▸ hxv)
    | tip _ _ => exact hx' (mem_range_self _)
    | top _ _ _ => exact hx' (mem_range_self _)
  refine ⟨_, hx.1, _, inter_mem
    ((isClosedMap_collapse _ hv.isClosed_compl).isOpen_compl.mem_nhds hn)
    ((finite_range apex).isClosed.isOpen_compl.mem_nhds hx.2), ?_⟩
  rintro y ⟨⟨hy, hya⟩, hys⟩
  obtain ⟨z, rfl⟩ := surjective_collapse y
  have hz : z ∈ V := by by_contra hh; exact hy ⟨z, hh, rfl⟩
  exact congrArg collapse (show z = x from hh ⟨hvu hz, hys, hya⟩)

end TopologyByExample.ScatteredGaps

end
end _Consolidated_021

-- Source: TopologyByExample.Theorems.ResidualContinuumCardinalities
section _Consolidated_022

/-!
# Residual continuum computations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal Set
open scoped TopologyByExample
namespace TopologyByExample.ResidualContinuumCardinalities

/-- The Franklin–Rajagopalan space has cardinality equal to the tower number. -/
theorem franklinRajagopalan_cardinal : #FranklinRajagopalan = 𝔱 := by
  change #(ℕ ⊕ towerLength.ToType) = 𝔱
  rw [mk_sum, lift_id, lift_id, mk_nat, mk_toType_towerLength, add_comm]
  exact add_eq_left aleph0_lt_towerNumber.le aleph0_lt_towerNumber.le

/-- The countable power of the Franklin–Rajagopalan space has continuum size. -/
theorem franklinRajagopalanPower : CardinalityContinuum (ℕ → FranklinRajagopalan) := by
  let : Infinite FranklinRajagopalan := by
    apply infinite_iff.2
    rw [franklinRajagopalan_cardinal]
    exact aleph0_lt_towerNumber.le
  exact PowerCardinalities.power_of_infinite
    (franklinRajagopalan_cardinal.le.trans towerNumber_le_continuum)

/-- The nested rectangles contain a real line and lie in the real plane. -/
theorem nestedRectangles : CardinalityContinuum NestedRectangles := by
  unfold CardinalityContinuum
  apply le_antisymm
  · exact (mk_subtype_le _).trans_eq (by simp [mk_prod, mk_real, continuum_mul_self])
  · let f : ℝ → NestedRectangles := fun y => ⟨(1,y), Or.inl (by simp)⟩
    simpa only [mk_real] using mk_le_of_injective (f := f)
      (fun a b h => congrArg (fun x : NestedRectangles => x.val.2) h)

/-- Collapsing the integers in the real line preserves continuum cardinality. -/
theorem countableBouquet : CardinalityContinuum CountableBouquet := by
  unfold CardinalityContinuum
  apply le_antisymm
  · simpa only [mk_real] using mk_le_of_surjective
      (Collapse.surjective_mk (A := integerPoints))
  · let f : Ioo (0 : ℝ) 1 → CountableBouquet := fun x =>
      Collapse.mk integerPoints x
    have hf : Function.Injective f := by
      intro x y h
      apply Subtype.ext
      apply Collapse.eq_of_mk_eq_mk_of_notMem h
      rintro ⟨n, hn⟩
      have h0 : (0 : ℤ) < n := by exact_mod_cast (hn ▸ x.property.1)
      have h1 : n < (1 : ℤ) := by exact_mod_cast (hn ▸ x.property.2)
      omega
    simpa only [mk_Ioo_real zero_lt_one] using mk_le_of_injective hf

end TopologyByExample.ResidualContinuumCardinalities

end
end _Consolidated_022

-- Source: TopologyByExample.Theorems.TowerCardinalityCases
section _Consolidated_023

/-!
# Tower-number cardinality cases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
open scoped TopologyByExample
namespace TopologyByExample.TowerCardinalityCases

/-- Under CH the tower number equals continuum. -/
theorem of_ch (h : (𝔠 : Cardinal.{0}) = aleph 1) : 𝔱 = 𝔠 :=
  (towerNumber_eq_aleph_one_of_continuum_eq h).trans h.symm

/-- A space of tower-number size has continuum size when the two cardinals agree. -/
theorem continuum {X : Type} (hX : #X = 𝔱) (h : 𝔱 = 𝔠) : CardinalityContinuum X :=
  hX.trans h

/-- A space of tower-number size is not smaller than continuum when they agree. -/
theorem not_less {X : Type} (hX : #X = 𝔱) (h : 𝔱 = 𝔠) :
    ¬ CardinalityLessThanContinuum X := by
  unfold CardinalityLessThanContinuum
  rw [hX, h]
  exact lt_irrefl _

/-- If the tower number differs from continuum, a space of that size is smaller. -/
theorem less {X : Type} (hX : #X = 𝔱) (h : 𝔱 ≠ 𝔠) : CardinalityLessThanContinuum X := by
  unfold CardinalityLessThanContinuum
  rw [hX]
  exact lt_of_le_of_ne towerNumber_le_continuum h

/-- The corresponding negative continuum-cardinality case. -/
theorem not_continuum {X : Type} (hX : #X = 𝔱) (h : 𝔱 ≠ 𝔠) :
    ¬ CardinalityContinuum X := fun hx => h (hX.symm.trans hx)

/-- Adding one point to the Franklin–Rajagopalan carrier preserves its size. -/
theorem point : #FranklinRajagopalanPoint = 𝔱 := by
  change #(Option FranklinRajagopalan) = 𝔱
  rw [mk_option, ResidualContinuumCardinalities.franklinRajagopalan_cardinal]
  exact add_eq_left aleph0_lt_towerNumber.le (one_le_aleph0.trans aleph0_lt_towerNumber.le)

/-- The product with its one-point compactification also has tower-number size. -/
theorem plank : #(FranklinRajagopalan × OnePoint FranklinRajagopalan) = 𝔱 := by
  rw [mk_prod, lift_id, lift_id, ResidualContinuumCardinalities.franklinRajagopalan_cardinal]
  change 𝔱 * #(Option FranklinRajagopalan) = 𝔱
  rw [show #(Option FranklinRajagopalan) = 𝔱 from point]
  exact mul_eq_self aleph0_lt_towerNumber.le

/-- Adjoining the compactified rational-sequence space gives continuum size. -/
theorem plusCompactification :
    CardinalityContinuum (FranklinRajagopalan ⊕ OnePoint RationalSequence) := by
  unfold CardinalityContinuum
  rw [mk_sum, lift_id, lift_id, ResidualContinuumCardinalities.franklinRajagopalan_cardinal]
  have h : #(OnePoint RationalSequence) = 𝔠 :=
    ExactCardinalityTransfers.onePoint CoordinateCardinalities.rationalSequence
  rw [h, add_comm]
  exact add_eq_left aleph0_le_continuum towerNumber_le_continuum

end TopologyByExample.TowerCardinalityCases

end
end _Consolidated_023
