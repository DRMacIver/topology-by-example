/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.MeasureTheory.Constructions.UnitInterval
public import Mathlib.Topology.LocalAtTarget
public import TopologyByExample.Spaces.DowVanMillEDDowker.CantorCube
public import TopologyByExample.Spaces.DowVanMillEDDowker.Main
public import TopologyByExample.Spaces.DowVanMillEDDowker.PSpaceLift
public import TopologyByExample.Spaces.SigmaProductCantorCube
public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Theorems.BoundingScale
public import TopologyByExample.Theorems.LuzinSets
public import TopologyByExample.Theorems.SparseTwin010

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer006`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SigmaProductCantorCube.lean
section _Consolidated_001

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.SigmaProductCantorCube`
-/

end _Consolidated_001

-- Source: TbeOp0265/CantorCube.lean
section _Consolidated_002

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.DowVanMillEDDowker.CantorCube`
-/

end _Consolidated_002

-- Source: TbeOp0265/Main.lean
section _Consolidated_003

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.DowVanMillEDDowker.Main`
-/

end _Consolidated_003

-- Source: TbeOp0265/PSpaceLift.lean
section _Consolidated_004

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.DowVanMillEDDowker.PSpaceLift`
-/

end _Consolidated_004

-- Source: TbeOp1126/Obstruction.lean
section _Consolidated_005

/-!
# A compact completely normal space does not map onto the cube `[0, 1]^{ω₁}`

The Tychonoff plank `[0, ω₁] × [0, ω]` is compact, Hausdorff and has `ℵ₁` clopen sets separating
its points (the sets `[0, α] × [0, ω]` for countable `α` and `[0, ω₁] × {n}` for natural `n`).
Their indicators give a continuous injection of the plank into the cube `[0, 1]^{ω₁ ⊔ ω}`, which
is an embedding because the plank is compact. So the cube `[0, 1]^I`, for any index set `I` of
cardinality `ℵ₁`, contains a copy of the deleted Tychonoff plank, which is not normal.

If `f : X → [0, 1]^I` is a continuous surjection from a compact space, `f` is a closed map, and
for every subset `Y` of the cube the restriction `f⁻¹(Y) → Y` is again a closed continuous
surjection. When `X` is completely normal, `f⁻¹(Y)` is normal, hence so is `Y`. Taking `Y` the
copy of the deleted plank gives a contradiction
(`not_exists_continuous_surjective_cube_of_completelyNormalSpace`). This is a standard argument;
the particular embedding of the plank is written out here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Cardinal OnePoint Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1126

/-- The point `1` or `0` of `[0, 1]`, according to a Boolean. -/
noncomputable def boolToUnit (t : Bool) : Icc (0 : ℝ) 1 := bif t then 1 else 0

/-- `boolToUnit` is injective. -/
theorem boolToUnit_injective : Injective boolToUnit := by
  intro s t h
  cases s <;> cases t <;> first
    | rfl
    | (exfalso; have := congrArg Subtype.val h; norm_num [boolToUnit] at this)

/-- The indicator of a clopen set, as a map into `[0, 1]`, is continuous. -/
theorem continuous_boolToUnit_boolIndicator {X : Type*} [TopologicalSpace X] {S : Set X}
    (hS : IsClopen S) : Continuous fun x ↦ boolToUnit (S.boolIndicator x) :=
  (continuous_of_discreteTopology (f := boolToUnit)).comp
    ((continuous_boolIndicator_iff_isClopen S).2 hS)

/-- Equal indicator values mean equal membership. -/
theorem mem_iff_of_boolToUnit_eq {X : Type*} {S : Set X} {x y : X}
    (h : boolToUnit (S.boolIndicator x) = boolToUnit (S.boolIndicator y)) : x ∈ S ↔ y ∈ S := by
  have h' := boolToUnit_injective h
  simp only [Set.boolIndicator] at h'
  by_cases hx : x ∈ S <;> by_cases hy : y ∈ S <;> simp_all

/-- The clopen set `[0, α]` of `[0, ω₁]`. -/
noncomputable def lowerClopen (α : OmegaOne) : Set (OnePoint OmegaOne) := (↑) '' Iic α

/-- Each `[0, α]` is clopen in `[0, ω₁]`. -/
theorem isClopen_lowerClopen (α : OmegaOne) : IsClopen (lowerClopen α) :=
  ⟨isClosed_image_coe.2 ⟨isClosed_Iic, OmegaOne.isCompact_Iic α⟩,
    isOpen_image_coe.2 (OmegaOne.isOpen_Iic α)⟩

/-- Each finite point is isolated in `[0, ω]`. -/
theorem isClopen_singleton_coe_nat (n : ℕ) : IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  rw [← image_singleton]
  exact ⟨isClosed_image_coe.2 ⟨isClosed_discrete _, isCompact_singleton⟩,
    isOpen_image_coe.2 (isOpen_discrete _)⟩

/-- The embedding of the Tychonoff plank into the cube `[0, 1]^{ω₁ ⊔ ω}`. -/
noncomputable def plankToCube (p : OnePoint OmegaOne × OnePoint ℕ) :
    OmegaOne ⊕ ℕ → Icc (0 : ℝ) 1 :=
  Sum.elim (fun α ↦ boolToUnit ((lowerClopen α).boolIndicator p.1))
    (fun n ↦ boolToUnit (({(n : OnePoint ℕ)} : Set (OnePoint ℕ)).boolIndicator p.2))

/-- The map of the plank into the cube is continuous. -/
theorem continuous_plankToCube : Continuous plankToCube := by
  refine continuous_pi fun i ↦ ?_
  rcases i with α | n
  · exact (continuous_boolToUnit_boolIndicator (isClopen_lowerClopen α)).comp continuous_fst
  · exact (continuous_boolToUnit_boolIndicator (isClopen_singleton_coe_nat n)).comp
      continuous_snd

/-- A countable ordinal `b` lies in `[0, a]` iff `b ≤ a`. -/
theorem coe_mem_lowerClopen {a b : OmegaOne} : (b : OnePoint OmegaOne) ∈ lowerClopen a ↔ b ≤ a := by
  simp [lowerClopen]

/-- The point `ω₁` lies in no `[0, a]`. -/
theorem infty_notMem_lowerClopen (a : OmegaOne) : (∞ : OnePoint OmegaOne) ∉ lowerClopen a := by
  simp [lowerClopen]

/-- The sets `[0, α]` separate the points of `[0, ω₁]`. -/
theorem eq_of_forall_mem_lowerClopen_iff {x y : OnePoint OmegaOne}
    (h : ∀ α, x ∈ lowerClopen α ↔ y ∈ lowerClopen α) : x = y := by
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe b => exact absurd ((h b).2 (coe_mem_lowerClopen.2 le_rfl)) (infty_notMem_lowerClopen b)
  | coe a =>
    induction y using OnePoint.rec with
    | infty => exact absurd ((h a).1 (coe_mem_lowerClopen.2 le_rfl)) (infty_notMem_lowerClopen a)
    | coe b =>
      exact congrArg _ (le_antisymm (coe_mem_lowerClopen.1 ((h b).2 (coe_mem_lowerClopen.2 le_rfl)))
        (coe_mem_lowerClopen.1 ((h a).1 (coe_mem_lowerClopen.2 le_rfl))))

/-- The finite singletons separate the points of `[0, ω]`. -/
theorem eq_of_forall_mem_singleton_iff {x y : OnePoint ℕ}
    (h : ∀ n : ℕ, x ∈ ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) ↔
      y ∈ ({(n : OnePoint ℕ)} : Set (OnePoint ℕ))) : x = y := by
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe m => exact absurd ((h m).2 rfl) (by simp)
  | coe n => exact ((h n).1 rfl).symm

/-- The map of the plank into the cube is injective. -/
theorem injective_plankToCube : Injective plankToCube := by
  rintro ⟨x₁, x₂⟩ ⟨y₁, y₂⟩ h
  refine Prod.ext (eq_of_forall_mem_lowerClopen_iff fun α ↦ ?_)
    (eq_of_forall_mem_singleton_iff fun n ↦ ?_)
  · exact mem_iff_of_boolToUnit_eq (congrFun h (Sum.inl α))
  · exact mem_iff_of_boolToUnit_eq (congrFun h (Sum.inr n))

/-- The plank is embedded as a closed subset of the cube. -/
theorem isClosedEmbedding_plankToCube : IsClosedEmbedding plankToCube :=
  continuous_plankToCube.isClosedEmbedding injective_plankToCube

/-- The type `OmegaOne` of countable ordinals has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  change #(Ordinal.omega 1).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- The index set `ω₁ ⊔ ω` has cardinality `ℵ₁`. -/
theorem mk_omegaOne_sum_nat : #(OmegaOne ⊕ ℕ) = aleph 1 := by
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, mk_nat]
  exact add_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1)

/-- For every index set `I` of cardinality `ℵ₁` the Tychonoff plank embeds in `[0, 1]^I`. -/
theorem exists_isEmbedding_plank_cube (I : Type) (hI : #I = aleph 1) :
    ∃ φ : OnePoint OmegaOne × OnePoint ℕ → (I → Icc (0 : ℝ) 1), IsEmbedding φ := by
  obtain ⟨e⟩ := Cardinal.eq.1 (hI.trans mk_omegaOne_sum_nat.symm)
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ : I ↦ Icc (0 : ℝ) 1) e.symm) ∘ plankToCube,
    (Homeomorph.isEmbedding _).comp isClosedEmbedding_plankToCube.isEmbedding⟩

/-- If `f : X → Y` is a closed continuous surjection from a completely normal space, every
subspace of `Y` is normal. -/
theorem normalSpace_subset_of_closed_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompletelyNormalSpace X] {f : X → Y} (hc : Continuous f)
    (hf : IsClosedMap f) (hs : Surjective f) (S : Set Y) : NormalSpace S :=
  normalSpace_of_closed_continuous_surjective (hc.restrictPreimage (s := S))
    (IsClosedMap.restrictPreimage hf S) (S.restrictPreimage_surjective hs)

/-- **A compact completely normal space admits no continuous surjection onto `[0, 1]^{ω₁}`.**
The cube contains a copy of the deleted Tychonoff plank, which is not normal, while every
subspace of a closed continuous image of a completely normal space is normal. -/
theorem not_exists_continuous_surjective_cube_of_completelyNormalSpace (X : Type*)
    [TopologicalSpace X] [CompactSpace X] [CompletelyNormalSpace X] (I : Type)
    (hI : #I = aleph 1) :
    ¬ ∃ f : X → (I → Icc (0 : ℝ) 1), Continuous f ∧ Surjective f := by
  rintro ⟨f, hc, hs⟩
  obtain ⟨φ, hφ⟩ := exists_isEmbedding_plank_cube I hI
  set D : Set (OnePoint OmegaOne × OnePoint ℕ) := {(∞, ∞)}ᶜ
  have hψ : IsEmbedding (φ ∘ ((↑) : D → OnePoint OmegaOne × OnePoint ℕ)) :=
    hφ.comp IsEmbedding.subtypeVal
  have hY := normalSpace_subset_of_closed_surjective hc hc.isClosedMap hs
    (range (φ ∘ ((↑) : D → OnePoint OmegaOne × OnePoint ℕ)))
  exact TychonoffPlank.not_normalSpace_deleted_onePoint
    hψ.toHomeomorph.isClosedEmbedding.normalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp1126

end

end _Consolidated_005

-- Source: TbeOp1292/Scale.lean
section _Consolidated_006

/-!
# Scales of length `𝔟` as used by Dow

A `DowScale ι` is a family `g : ι → ℕ → ℕ` of nondecreasing functions, indexed by a
well-ordered type, which is nondecreasing in the eventual-domination order, unbounded, and such
that every family indexed by a proper initial segment of `ι` has an eventual bound. These are
exactly the properties of the scale `{g_α : α < 𝔟}` used in A. Dow, `π`-weight and the
Fréchet–Urysohn property, Topology Appl. 174 (2014) 56–61, Section 2. The bounding scale of the
library provides one in ZFC (`boundingDowScale`).

We derive: countable sets of indices are bounded (the cofinality of `ι` is uncountable),
countable sequences of indices have least upper bounds, cofinal subfamilies are unbounded, and
an unbounded family beats any function on an infinite set along an injective sequence of
arguments.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

open TopologyByExample.CardinalCharacteristics

/-- A scale of the kind used by Dow: nondecreasing functions, eventually nondecreasing in the
index, unbounded, with eventually bounded initial segments. -/
structure DowScale (ι : Type*) [LinearOrder ι] where
  /-- The functions of the scale. -/
  g : ι → ℕ → ℕ
  mono : ∀ α, Monotone (g α)
  le : ∀ α β, α ≤ β → g α ≤ᶠ[atTop] g β
  unbounded : IsUnbounded (range g)
  small : ∀ (α : ι) (f : ι → ℕ → ℕ), ∃ F : ℕ → ℕ, ∀ β < α, f β ≤ᶠ[atTop] F

namespace DowScale

variable {ι : Type*} [LinearOrder ι] (D : DowScale ι)

/-- A cofinal subfamily of a scale is unbounded. -/
theorem unbounded_of_cofinal {Γ : Set ι} (hΓ : ∀ β, ∃ α ∈ Γ, β ≤ α) :
    IsUnbounded (D.g '' Γ) := by
  rintro ⟨h, hh⟩
  apply D.unbounded
  refine ⟨h, ?_⟩
  rintro f ⟨β, rfl⟩
  obtain ⟨α, hα, hβα⟩ := hΓ β
  exact (D.le β α hβα).trans (hh _ (mem_image_of_mem _ hα))

/-- Every countable set of indices has an upper bound. -/
theorem exists_upper_bound (D : DowScale ι) {C : Set ι} (hC : C.Countable) :
    ∃ β, ∀ α ∈ C, α ≤ β := by
  by_contra! h
  obtain ⟨b, hb⟩ := isEventuallyBounded_of_countable (hC.image D.g)
  exact D.unbounded_of_cofinal (Γ := C) (fun β ↦ (h β).imp fun α hα ↦ ⟨hα.1, hα.2.le⟩)
    ⟨b, hb⟩

/-- Every sequence of indices has a least upper bound. -/
theorem exists_lub (D : DowScale ι) [WellFoundedLT ι] (a : ℕ → ι) :
    ∃ μ, (∀ ℓ, a ℓ ≤ μ) ∧ ∀ β < μ, ∃ ℓ, β < a ℓ := by
  obtain ⟨β, hβ⟩ := D.exists_upper_bound (countable_range a)
  have hS : {μ | ∀ ℓ, a ℓ ≤ μ}.Nonempty := ⟨β, fun ℓ ↦ hβ _ (mem_range_self ℓ)⟩
  refine ⟨wellFounded_lt.min _ hS, wellFounded_lt.min_mem _ hS, fun γ hγ ↦ ?_⟩
  by_contra! h
  exact wellFounded_lt.not_lt_min _ (x := γ) h hγ

/-- An unbounded scale beats any function `H` infinitely often on an infinite set `L`, along an
injective sequence `k` of arguments. -/
theorem exists_infinite_le (L : Set ℕ) (hL : L.Infinite) {k : ℕ → ℕ}
    (hk : Function.Injective k) (H : ℕ → ℕ) :
    ∃ α, {n | n ∈ L ∧ H n ≤ D.g α (k n)}.Infinite := by
  by_contra! h
  have hK : (k '' L).Infinite := hL.image hk.injOn
  have hex : ∀ m, ∃ n ∈ L, m < k n := fun m ↦ by
    obtain ⟨b, ⟨n, hn, rfl⟩, hb⟩ := hK.exists_gt m
    exact ⟨n, hn, hb⟩
  choose nm hnmL hnm using hex
  apply D.unbounded
  refine ⟨fun m ↦ H (nm m), ?_⟩
  rintro f ⟨α, rfl⟩
  obtain ⟨B, hB⟩ := ((h α).image k).bddAbove
  refine eventually_atTop.2 ⟨B, fun m hm ↦ ?_⟩
  have hnot : nm m ∉ {n | n ∈ L ∧ H n ≤ D.g α (k n)} := fun hmem ↦ by
    have := hB (mem_image_of_mem k hmem)
    have := hnm m
    omega
  have hlt : D.g α (k (nm m)) < H (nm m) := by
    by_contra! hle
    exact hnot ⟨hnmL m, hle⟩
  exact ((D.mono α (hnm m).le).trans hlt.le)

end DowScale

/-- The library's bounding scale indexed by the initial ordinal of `𝔟`. -/
theorem exists_boundingDowScale : Nonempty (DowScale BoundingIndex) := by
  obtain ⟨f, hm, hi, hu⟩ := exists_bounding_scale
  refine ⟨⟨f, fun α ↦ (hm α).monotone, fun α β hαβ ↦ ?_, hu, fun α F ↦ ?_⟩⟩
  · rcases hαβ.eq_or_lt with rfl | h
    · exact Eventually.of_forall fun _ ↦ le_rfl
    · exact (hi α β h).mono fun _ h ↦ h.le
  · obtain ⟨b, hb⟩ := isEventuallyBounded_of_cardinal_lt
      (mk_range_le.trans_lt (cardinal_initial_boundingIndex α) :
        #(range (fun β : Iio α ↦ F β.val)) < boundingNumber)
    exact ⟨b, fun β hβ ↦ hb _ ⟨⟨β, hβ⟩, rfl⟩⟩

/-- A Dow scale on the initial ordinal of `𝔟`, chosen once and for all. -/
noncomputable def boundingDowScale : DowScale BoundingIndex :=
  Classical.choice exists_boundingDowScale

/-- The initial ordinal of `𝔟` is nonempty. -/
instance : Nonempty BoundingIndex := by
  rw [← Cardinal.mk_ne_zero_iff, cardinal_boundingIndex]
  exact (aleph0_pos.trans aleph0_lt_boundingNumber).ne'

end TopologyByExample.OpenProblems.Solutions.TbeOp1292

end

end _Consolidated_006

-- Source: TbeOp1772/Parameters.lean
section _Consolidated_007

/-!
# Parameters of the Cantor-square construction

Under CH the countable ordinals enumerate both the points of Cantor space and all
uncountable closed subsets of its square. A Borel isomorphism transports Lebesgue probability
from the unit interval to an atomless probability on Cantor space.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Function
open Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772.Parameters

/-- Cantor space. -/
abbrev C := ℕ → Bool
/-- The square of Cantor space. -/
abbrev Z := C × C

/-- Cantor space has cardinality continuum. -/
theorem card_C : #C = 𝔠 := by simp [C]

/-- Cantor space is uncountable. -/
theorem not_countable_C : ¬ Countable C := by
  intro h
  exact (not_le_of_gt aleph0_lt_continuum) (card_C ▸ (mk_le_aleph0_iff.mpr h))

/-- Interleaving the coordinates identifies the Cantor square with Cantor space. -/
theorem square_homeo : Nonempty (Z ≃ₜ C) :=
  ⟨(Homeomorph.sumPiEquivProdPi ℕ ℕ (fun _ ↦ Bool)).symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ Bool) Equiv.natSumNatEquivNat)⟩

/-- Cantor space carries an atomless Borel probability measure. -/
theorem exists_measure : ∃ μ : Measure C, IsProbabilityMeasure μ ∧ NullSingletonClass μ := by
  have hI : ¬ Countable unitInterval := by
    intro h
    have hc : (univ : Set unitInterval).Countable := countable_univ
    have hm : (volume : Measure unitInterval) univ = 0 := hc.measure_zero _
    simp at hm
  let e := PolishSpace.measurableEquivNatBoolOfNotCountable hI
  refine ⟨volume.map e, Measure.isProbabilityMeasure_map_iff e.measurable.aemeasurable |>.2
    inferInstance, ⟨fun y ↦ ?_⟩⟩
  rw [Measure.map_apply e.measurable (measurableSet_singleton _)]
  have he : e ⁻¹' {y} = {e.symm y} := by
    ext a
    exact e.toEquiv.eq_symm_apply.symm
  rw [he, measure_singleton]

/-- CH gives an enumeration of Cantor space by the countable ordinals. -/
theorem exists_points (hCH : Cardinal.continuum.{0} = aleph 1) :
    ∃ x : OmegaOne → C, Surjective x := by
  have h : #C ≤ #OmegaOne := by rw [card_C, OrdinalCardinalities.omegaOne, hCH]
  obtain ⟨e⟩ := h
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

/-- CH gives an enumeration of the uncountable closed sets of the Cantor square. -/
theorem exists_closed (hCH : Cardinal.continuum.{0} = aleph 1) :
    ∃ H : OmegaOne → Set Z, (∀ a, ¬ (H a).Countable) ∧
      ∀ s : Set Z, IsClosed s → ¬ s.Countable → ∃ a, H a = s := by
  classical
  obtain ⟨V, hs⟩ := LuzinGeneric.exists_openSequences_enumeration (Y := Z) hCH
  have hu : ¬ (univ : Set Z).Countable := by
    intro h
    have : Countable Z := countable_univ_iff.mp h
    exact not_countable_C ((show Surjective (Prod.fst : Z → C) from Prod.fst_surjective).countable)
  let H (a : OmegaOne) :=
    if (↑(V a 0 0) : Set Z)ᶜ.Countable then Set.univ else (↑(V a 0 0) : Set Z)ᶜ
  refine ⟨H, fun a ↦ ?_, fun s hc hn ↦ ?_⟩
  · dsimp [H]
    split <;> assumption
  · obtain ⟨a, ha⟩ := hs (fun _ _ ↦ ⟨sᶜ, hc.isOpen_compl⟩)
    exact ⟨a, by simp [H, ha, hn]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1772.Parameters

end

end _Consolidated_007
