/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Measure.RegularityCompacts
public import Mathlib.MeasureTheory.Measure.Typeclasses.NullSingletonClass
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.ConditionallyCompleteLattice.WithTop
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.SeparationQuotient.Basic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.Completion
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Order.WithTop
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Consolidated.GeneralLayer032
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Consolidated.GeneralLayer034
public import TopologyByExample.Theorems.Consolidated.GeneralLayer035
public import TopologyByExample.Theorems.SparseTwin009

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer018`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ProperFsigma/Codes.lean
section _Consolidated_001

/-!
# Coding countable unions of closed sets in Baire space

A row of bits specifies open basis elements whose union is the complement of a closed set.
A sequence of rows codes a countable union of such sets.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

/-- The common parameter and section space. -/
abbrev Baire := ℕ → ℕ

/-- The chosen countable open basis of Baire space. -/
noncomputable abbrev Basic := countableBasis Baire

/-- A code marking countably many families of basic open sets. -/
abbrev Bits := ℕ → Basic → Bool

/-- The closed set specified by one row of a code. -/
def Row (b : Bits) (n : ℕ) (x : Baire) : Prop := ∀ U : Basic, b n U = true → x ∉ U.val

/-- The Fσ set specified by all rows of a code. -/
def eval (b : Bits) : Set Baire := {x | ∃ n, Row b n x}

theorem closed_row (n : ℕ) : IsClosed {z : Bits × Baire | Row z.1 n z.2} := by
  have he : {z : Bits × Baire | Row z.1 n z.2} =
      ⋂ U : Basic, {z | z.1 n U ≠ true} ∪ {z | z.2 ∉ U.val} := by
    ext z
    simp only [mem_ofPred_eq, mem_iInter, mem_union, Row]
    grind
  rw [he]
  apply isClosed_iInter
  intro U
  have hf : Continuous (fun z : Bits × Baire => z.1 n U) :=
    (continuous_apply U).comp ((continuous_apply n).comp continuous_fst)
  exact ((isOpen_discrete ({true} : Set Bool)).preimage hf).isClosed_compl.union
    ((isOpen_of_mem_countableBasis U.property).preimage continuous_snd).isClosed_compl

/-- Every sequence of closed sets can be represented by a single code. -/
theorem code_for (F : ℕ → Set Baire) (hF : ∀ n, IsClosed (F n)) :
    ∃ b : Bits, ∀ n x, Row b n x ↔ x ∈ F n := by
  classical
  refine ⟨fun n U ↦ decide (U.val ⊆ (F n)ᶜ), ?_⟩
  intro n x
  constructor
  · intro h
    by_contra hx
    obtain ⟨U,hU,hxU,hs⟩ := (isBasis_countableBasis Baire).isOpen_iff.mp
      (hF n).isOpen_compl x hx
    exact h ⟨U,hU⟩ (decide_eq_true hs) hxU
  · intro h U hU hx
    exact of_decide_eq_true hU hx h

/-- A code together with two sequences of points in Baire space. -/
abbrev Witness := Bits × (ℕ → Baire) × (ℕ → Baire)

/-- One countable family of tests for two sequences having the same closure. -/
def Hits (p : ℕ → Baire) (U : Basic) : Prop := ∃ n, p n ∈ U.val

theorem hits_iff_closures (p q : ℕ → Baire) :
    (∀ U, Hits p U ↔ Hits q U) ↔ closure (range p) = closure (range q) := by
  have hpq (a b : ℕ → Baire) (h : ∀ U, Hits a U → Hits b U) :
      closure (range a) ⊆ closure (range b) := by
    intro x hx
    apply (isBasis_countableBasis Baire).mem_closure_iff.mpr
    intro U hU hxU
    obtain ⟨_,hy, n,rfl⟩ := (isBasis_countableBasis Baire).mem_closure_iff.mp hx U hU hxU
    obtain ⟨k,hk⟩ := h ⟨U,hU⟩ ⟨n,hy⟩
    exact ⟨_, hk, mem_range_self k⟩
  have rev (a b : ℕ → Baire) (h : closure (range a) ⊆ closure (range b)) (U : Basic) :
      Hits a U → Hits b U := by
    rintro ⟨n,hn⟩
    obtain ⟨_,hy,k,rfl⟩ := (isBasis_countableBasis Baire).mem_closure_iff.mp
      (h (subset_closure (mem_range_self n))) U.val U.property hn
    exact ⟨k,hy⟩
  constructor
  · intro h
    exact Subset.antisymm (hpq p q fun U ↦ (h U).mp) (hpq q p fun U ↦ (h U).mpr)
  · intro h U
    exact ⟨rev p q h.le U, rev q p h.ge U⟩

end TopologyByExample.OpenProblems.Solutions.ProperFsigma

end

end _Consolidated_001

-- Source: RFactorizable/Reflection.lean
section _Consolidated_002

/-!
# The regular reflection of a paratopological group

Let `G` be a *paratopological group*: a group with a topology for which multiplication is jointly
continuous (`ContinuousMul G`); inversion need not be continuous, and no separation axiom is
assumed. This file builds a continuous surjective homomorphism from `G` onto a `T₃`
paratopological group through which every continuous map from `G` to a `T₃` space factors.

The construction has two steps.

* The semiregularization `Semireg G` is a regular paratopological group (Ravsky's theorem,
  `TopologyByExample.Semireg.instRegularSpace`), and a continuous map from `G` to a regular
  space stays continuous on it.
* The `T₀` quotient `SeparationQuotient` of a paratopological group is again a group: points
  with the same neighbourhoods have inverses with the same neighbourhoods, because translations
  are continuous (`TopologyByExample.Inseparable.inv_of_continuousMul`). The `T₀` quotient of
  a regular space is `T₃`.

The composite `G → SeparationQuotient (Semireg G)` is `TopologyByExample.RegularReflection.mk`.
It is open onto its image when `G` is second countable, so the reflection is second countable.

We also record that the quotient of a paratopological group by a normal subgroup is a
paratopological group (`TopologyByExample.QuotientGroup.continuousMul`).

## Main definitions

* `TopologyByExample.SeparationQuotient.groupOfContinuousMul`: the group structure on the `T₀`
  quotient of a paratopological group.
* `TopologyByExample.RegularReflection G`: the `T₀` quotient of the semiregularization of `G`.
* `TopologyByExample.RegularReflection.mk`: the canonical homomorphism onto it.
* `TopologyByExample.RegularReflection.lift`: the factorization of a continuous map to a `T₃`
  space.

## References

* O. V. Ravsky, *Paratopological groups II*, Mat. Stud. 17 (2002), 93–101.

The statement is quoted from Xie and Yan (arXiv:1905.09577, Theorem 1.5); Ravsky's paper was not
consulted, and the proof here was written directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

section Inseparable

variable {G : Type*} [TopologicalSpace G] [Group G] [ContinuousMul G] {x y : G}

/-- In a paratopological group, specialization reverses under inversion. -/
theorem Specializes.inv_of_continuousMul (h : x ⤳ y) : y⁻¹ ⤳ x⁻¹ := by
  have := (h.map (continuous_const_mul x⁻¹)).map (continuous_mul_const y⁻¹)
  simpa [mul_assoc] using this

/-- In a paratopological group, inversion preserves inseparability. -/
theorem Inseparable.inv_of_continuousMul (h : Inseparable x y) : Inseparable x⁻¹ y⁻¹ :=
  inseparable_iff_specializes_and.2
    ⟨Specializes.inv_of_continuousMul h.specializes',
      Specializes.inv_of_continuousMul h.specializes⟩

end Inseparable

namespace SeparationQuotient

variable (G : Type*) [TopologicalSpace G] [Group G] [ContinuousMul G]

/-- The `T₀` quotient of a paratopological group is a group. This is not an instance, since for
topological groups Mathlib already provides one (`SeparationQuotient.instGroup`). -/
@[reducible] def groupOfContinuousMul : Group (SeparationQuotient G) :=
  { SeparationQuotient.instMonoid with
    inv := Quotient.map' (·⁻¹) fun _ _ h => Inseparable.inv_of_continuousMul h
    inv_mul_cancel := by
      refine SeparationQuotient.surjective_mk.forall.2 fun x => ?_
      change SeparationQuotient.mk x⁻¹ * SeparationQuotient.mk x = 1
      rw [← SeparationQuotient.mk_mul, inv_mul_cancel, SeparationQuotient.mk_one] }

end SeparationQuotient

namespace QuotientGroup

variable {G : Type*} [TopologicalSpace G] [Group G] [ContinuousMul G]

/-- The quotient of a paratopological group by a normal subgroup is a paratopological group. -/
instance continuousMul (N : Subgroup G) [N.Normal] : ContinuousMul (G ⧸ N) where
  continuous_mul := by
    rw [← (QuotientGroup.isOpenQuotientMap_mk.prodMap
      QuotientGroup.isOpenQuotientMap_mk).continuous_comp_iff]
    exact QuotientGroup.continuous_mk.comp continuous_mul

end QuotientGroup

/-- The regular reflection of a topological space `G`: the `T₀` quotient of its
semiregularization. For a paratopological group it is a `T₃` paratopological group. -/
def RegularReflection (G : Type*) [TopologicalSpace G] : Type _ :=
  SeparationQuotient (Semireg G)

namespace RegularReflection

variable {G : Type*} [TopologicalSpace G]

/-- The topology of the regular reflection: that of the `T₀` quotient of the semiregularization. -/
instance instTopologicalSpace : TopologicalSpace (RegularReflection G) :=
  inferInstanceAs (TopologicalSpace (SeparationQuotient (Semireg G)))

/-- The quotient map from `G` to its regular reflection. -/
def proj (x : G) : RegularReflection G :=
  SeparationQuotient.mk (X := Semireg G) (Semireg.toSemireg x)

/-- The quotient map onto the regular reflection is continuous. -/
theorem continuous_proj : Continuous (proj : G → RegularReflection G) :=
  SeparationQuotient.continuous_mk.comp Semireg.continuous_toSemireg

/-- The quotient map onto the regular reflection is surjective. -/
theorem surjective_proj : Function.Surjective (proj : G → RegularReflection G) :=
  SeparationQuotient.surjective_mk (X := Semireg G)

/-- The regular reflection of a paratopological group is `T₃`. -/
instance instT3Space [Group G] [ContinuousMul G] : T3Space (RegularReflection G) :=
  inferInstanceAs (T3Space (SeparationQuotient (Semireg G)))

/-- The regular reflection of a second-countable space is second countable. -/
instance instSecondCountableTopology [SecondCountableTopology G] :
    SecondCountableTopology (RegularReflection G) :=
  SeparationQuotient.isOpenQuotientMap_mk.secondCountableTopology

/-- The lift to the regular reflection of a continuous map from `G` to a `T₃` space. -/
noncomputable def lift {Y : Type*} [TopologicalSpace Y] [T3Space Y] (f : G → Y)
    (hf : Continuous f) : RegularReflection G → Y :=
  SeparationQuotient.lift (fun x : Semireg G => f (Semireg.ofSemireg x))
    fun _ _ h => (h.map (Semireg.continuous_comp_ofSemireg hf)).eq

/-- The lift of `f` to the regular reflection extends `f`. -/
theorem lift_proj {Y : Type*} [TopologicalSpace Y] [T3Space Y] {f : G → Y} (hf : Continuous f)
    (x : G) : lift f hf (proj x) = f x :=
  rfl

/-- The lift of a continuous map to the regular reflection is continuous. -/
theorem continuous_lift {Y : Type*} [TopologicalSpace Y] [T3Space Y] {f : G → Y}
    (hf : Continuous f) : Continuous (lift f hf) :=
  SeparationQuotient.continuous_lift (Semireg.continuous_comp_ofSemireg hf)

section Group

variable [Group G] [ContinuousMul G]

/-- The group structure of the regular reflection of a paratopological group. -/
instance instGroup : Group (RegularReflection G) :=
  SeparationQuotient.groupOfContinuousMul (Semireg G)

/-- The regular reflection of a paratopological group is a paratopological group. -/
instance instContinuousMul : ContinuousMul (RegularReflection G) :=
  inferInstanceAs (ContinuousMul (SeparationQuotient (Semireg G)))

/-- The canonical homomorphism from a paratopological group onto its regular reflection. -/
def mk : G →* RegularReflection G where
  toFun := proj
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The canonical homomorphism is the quotient map. -/
@[simp] theorem mk_apply (x : G) : mk x = proj x := rfl

/-- The canonical homomorphism onto the regular reflection is continuous. -/
theorem continuous_mk : Continuous (mk : G → RegularReflection G) := continuous_proj

/-- The canonical homomorphism onto the regular reflection is surjective. -/
theorem surjective_mk : Function.Surjective (mk : G → RegularReflection G) := surjective_proj

end Group

end RegularReflection

end TopologyByExample

end

end _Consolidated_002

-- Source: TbeOp0793/MonotoneMaps.lean
section _Consolidated_003

/-!
# A compact space covered by closed nowhere dense P-sets

We prove `exists_compact_pSet_cover`: there is a nonempty compact
Hausdorff space in which every point lies in a closed nowhere dense P-set.

The space is the subspace `X` of monotone maps `ω₂ → ω₁ + 1` of the product `(ω₁ + 1) ^ ω₂`.
It is closed in the product, hence compact Hausdorff. The covering sets are
`A α = {x | x α = ω₁}` for `α < ω₂` and `B ξ = {x | x β ≤ ξ for all β}` for `ξ < ω₁`. They are
closed, and nowhere dense because their complements are dense: a point is the limit of its
truncations `min x ξ` as `ξ → ω₁` (which avoid `A α`), and of the maps equal to `x` below `β₀`
and to `ω₁` from `β₀` on, as `β₀ → ω₂` (which avoid `B ξ`). They are P-sets by compactness:
`A α` is the intersection of the decreasing closed sets `{x | γ ≤ x α}` and `B ξ` that of the
decreasing clopen sets `{x | x β ≤ ξ}`, so each of countably many open supersets contains a
member of the family, and countable sets are bounded in `ω₁` and in `ω₂`. They cover `X`
because `ω₂` has cofinality greater than `ℵ₁`.

## References

The space and its cover by closed nowhere dense P-sets are due to K. Kunen, J. van Mill and
C. F. Mills (*On nowhere dense closed P-sets*, Proc. Amer. Math. Soc. 78 (1980), 119–123,
Example 1.2), as described in §3.1 of V. Mykhaylyuk and R. Pol, *On a problem of Talagrand
concerning separately continuous functions*, arXiv:1809.05799 (J. Inst. Math. Jussieu 20
(2021)). The Kunen–van Mill–Mills paper was not read; Mykhaylyuk–Pol state these facts without
proof, and the proofs here are the agents' own. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Ordinal Set Order Filter Topology TopologyByExample.SpecialPoints
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

namespace MonotoneMaps

/-- The ordinal `ω₂`, as a well-ordered type. -/
def L : Type := (ω_ 2 : Ordinal.{0}).ToType
noncomputable instance : LinearOrder L :=
  inferInstanceAs (LinearOrder (ω_ 2 : Ordinal.{0}).ToType)
instance : WellFoundedLT L :=
  inferInstanceAs (WellFoundedLT (ω_ 2 : Ordinal.{0}).ToType)

/-- `ω₂` has cofinality `ℵ₂`. -/
theorem cof_L : Order.cof L = ℵ_ 2 := by
  have : Order.cof L = (ω_ 2 : Ordinal.{0}).cof := cof_toType _
  rw [this]
  have := cof_omega_add_one (1 : Ordinal.{0})
  norm_num at this
  exact this

/-- A subset of `ω₂` of cardinality less than `ℵ₂` is bounded above. -/
theorem bddAbove_of_mk_lt {s : Set L} (hs : #s < ℵ_ 2) : BddAbove s :=
  BddAbove.of_not_isCofinal fun h => (Order.cof_le h).not_gt (cof_L ▸ hs)

instance : Nonempty L := by
  by_contra h; rw [not_nonempty_iff] at h
  have h1 := Order.cof_le_cardinalMk L
  rw [mk_eq_zero, cof_L] at h1
  exact (aleph_pos 2).not_ge h1

instance : NoMaxOrder L := by
  have h1 : 1 < Order.cof L := by
    rw [cof_L]; exact one_lt_aleph0.trans_le (aleph0_le_aleph _)
  have := (Order.one_lt_cof_iff).1 h1
  exact ⟨fun a => by simpa using exists_not_le a⟩

/-- A countable subset of `ω₂` is bounded above. -/
theorem bddAbove_of_countable {s : Set L} (hs : s.Countable) : BddAbove s :=
  bddAbove_of_mk_lt <| hs.le_aleph0.trans_lt <|
    aleph0_lt_aleph_one.trans (aleph_lt_aleph.2 (by norm_num))

/-- An `ω₁`-indexed family in `ω₂` is bounded above. -/
theorem bddAbove_range_omegaOne (f : OmegaOne → L) : BddAbove (range f) := by
  apply bddAbove_of_mk_lt
  refine (mk_range_le).trans_lt ?_
  have : #OmegaOne = ℵ₁ := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, card_omega]
  rw [this]; exact aleph_lt_aleph.2 (by norm_num)

/-- The successor ordinal `ω₁ + 1`, as `ω₁` with a top element added. -/
abbrev T : Type := WithTop OmegaOne

/-- Closed initial segments below `ω₁` are open in `ω₁ + 1`. -/
theorem isOpen_Iic_coe (ξ : OmegaOne) : IsOpen (Iic (ξ : T)) := by
  have : Iic (ξ : T) = Iio ((succ ξ : OmegaOne) : T) := by
    ext t
    induction t with
    | top => simp
    | coe s => simp [WithTop.coe_le_coe, WithTop.coe_lt_coe, Order.lt_succ_iff]
  rw [this]; exact isOpen_Iio

/-- The countable ordinals converge to `ω₁` in `ω₁ + 1`. -/
theorem tendsto_coe_atTop : Tendsto ((↑) : OmegaOne → T) atTop (𝓝 ⊤) := by
  refine tendsto_order.2 ⟨fun a ha => ?_, fun b hb => absurd hb (not_top_lt)⟩
  induction a with
  | top => exact absurd ha (lt_irrefl _)
  | coe s =>
    filter_upwards [eventually_gt_atTop s] with δ hδ
    exact WithTop.coe_lt_coe.2 hδ

/-- The Kunen–van Mill–Mills space: monotone maps `ω₂ → ω₁ + 1`, with the product topology. -/
abbrev X : Type := {x : L → T // Monotone x}

instance : CompactSpace X :=
  isCompact_iff_compactSpace.1 (isClosed_monotone).isCompact

/-- The set of points taking the value `ω₁` at `α`. -/
def A (α : L) : Set X := {x | x.val α = ⊤}

/-- The set of points with all values at most `ξ`. -/
def B (ξ : OmegaOne) : Set X := {x | ∀ β, x.val β ≤ ξ}

/-- Evaluation at a coordinate is continuous. -/
theorem continuous_eval (β : L) : Continuous fun x : X => x.val β :=
  (continuous_apply β).comp continuous_subtypeVal

/-- `A α` is closed. -/
theorem isClosed_A (α : L) : IsClosed (A α) :=
  isClosed_singleton.preimage (continuous_eval α)

/-- `B ξ` is closed. -/
theorem isClosed_B (ξ : OmegaOne) : IsClosed (B ξ) := by
  have : B ξ = ⋂ β, (fun x : X => x.val β) ⁻¹' Iic (ξ : T) := by ext; simp [B]
  rw [this]; exact isClosed_iInter fun β => isClosed_Iic.preimage (continuous_eval β)

/-- Convergence in `X` is coordinatewise convergence. -/
theorem tendsto_X {ι : Type*} {l : Filter ι} {y : ι → X} {x : X}
    (h : ∀ β, Tendsto (fun i => (y i).val β) l (𝓝 (x.val β))) : Tendsto y l (𝓝 x) :=
  tendsto_subtype_rng.2 (tendsto_pi_nhds.2 h)

/-- The complement of `A α` is dense. -/
theorem dense_compl_A (α : L) : Dense (A α)ᶜ := by
  intro x
  let y : OmegaOne → X := fun δ => ⟨fun β => min (x.val β) δ, x.property.min monotone_const⟩
  refine mem_closure_of_tendsto (f := y) (b := atTop) (tendsto_X fun β => ?_) ?_
  · by_cases h : x.val β = ⊤
    · simpa [y, h] using tendsto_coe_atTop
    · obtain ⟨s, hs⟩ := WithTop.ne_top_iff_exists.1 h
      have h := hs.symm
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop s] with δ hδ
      simp [y, h, WithTop.coe_le_coe.2 hδ]
  · refine Eventually.of_forall fun δ => ?_
    simp only [A, mem_compl_iff, mem_ofPred_eq, y]
    exact ne_top_of_le_ne_top WithTop.coe_ne_top (min_le_right _ _)

/-- The complement of `B ξ` is dense. -/
theorem dense_compl_B (ξ : OmegaOne) : Dense (B ξ)ᶜ := by
  intro x
  let z : L → X := fun β₀ => ⟨fun β => if β < β₀ then x.val β else ⊤, by
    intro β β' h
    by_cases h' : β' < β₀
    · simp [h', h.trans_lt h', x.property h]
    · simp [h']⟩
  refine mem_closure_of_tendsto (f := z) (b := atTop) (tendsto_X fun β => ?_) ?_
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop β] with β₀ hβ₀
    simp [z, hβ₀]
  · refine Eventually.of_forall fun β₀ => ?_
    simp only [B, mem_compl_iff, mem_ofPred_eq, not_forall, z]
    exact ⟨β₀, by simp⟩

/-- In a compact space, an open superset of the intersection of a directed family of closed
sets contains a member. -/
theorem exists_subset_of_iInter {Z ι : Type*} [TopologicalSpace Z] [CompactSpace Z]
    [Nonempty ι] (D : ι → Set Z) (hD : ∀ i, IsClosed (D i)) (hdir : Directed (· ⊇ ·) D)
    {G : Set Z} (hG : IsOpen G) (h : ⋂ i, D i ⊆ G) : ∃ i, D i ⊆ G := by
  obtain ⟨i, hi⟩ := hG.isClosed_compl.isCompact.elim_directed_family_closed D hD
    (disjoint_compl_left_iff_subset.2 h) hdir
  exact ⟨i, disjoint_compl_left_iff_subset.1 hi⟩

/-- `A α` is a P-set. -/
theorem isPSet_A (α : L) : IsPSet (A α) := by
  rw [isPSet_iff]
  intro G hG hAG
  let D : OmegaOne → Set X := fun γ => {x | (γ : T) ≤ x.val α}
  have hD : ∀ γ, IsClosed (D γ) := fun γ => isClosed_Ici.preimage (continuous_eval α)
  have hanti : Antitone D := fun γ γ' h x hx => (WithTop.coe_le_coe.2 h).trans hx
  have hinter : ⋂ γ, D γ = A α := by
    ext x
    simp only [mem_iInter, A, mem_ofPred_eq, D]
    refine ⟨fun h => ?_, fun h γ => by simp [h]⟩
    by_contra hne
    obtain ⟨s, hs⟩ := WithTop.ne_top_iff_exists.1 hne
    have := h (succ s)
    rw [← hs, WithTop.coe_le_coe] at this
    exact (Order.lt_succ s).not_ge this
  have := fun n => exists_subset_of_iInter D hD hanti.directed_ge (hG n) (hinter ▸ hAG n)
  choose γ hγ using this
  obtain ⟨g, -, hg⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ γ
  refine ⟨{x | (g : T) < x.val α}, isOpen_lt continuous_const (continuous_eval α), ?_, ?_⟩
  · intro x hx
    simp only [A, mem_ofPred_eq] at hx
    simp [hx]
  · intro x hx
    refine mem_iInter.2 fun n => hγ n ?_
    exact (WithTop.coe_le_coe.2 (hg n).le).trans hx.le

/-- `B ξ` is a P-set. -/
theorem isPSet_B (ξ : OmegaOne) : IsPSet (B ξ) := by
  rw [isPSet_iff]
  intro G hG hBG
  let E : L → Set X := fun β => {x | x.val β ≤ (ξ : T)}
  have hE : ∀ β, IsClosed (E β) := fun β => isClosed_Iic.preimage (continuous_eval β)
  have hEo : ∀ β, IsOpen (E β) := fun β => (isOpen_Iic_coe ξ).preimage (continuous_eval β)
  have hanti : Antitone E := fun β β' h x hx => (x.property h).trans hx
  have hinter : ⋂ β, E β = B ξ := by ext x; simp [B, E]
  have := fun n => exists_subset_of_iInter E hE hanti.directed_ge (hG n) (hinter ▸ hBG n)
  choose β hβ using this
  obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range β)
  refine ⟨E b, hEo b, hinter ▸ iInter_subset E b, ?_⟩
  exact subset_iInter fun n => (hanti (hb (mem_range_self n))).trans (hβ n)

/-- The sets `A α` and `B ξ` cover `X`. -/
theorem mem_A_or_B (x : X) : (∃ α, x ∈ A α) ∨ ∃ ξ, x ∈ B ξ := by
  by_contra hcon
  simp only [not_or, not_exists, A, B, mem_ofPred_eq, not_forall, not_le] at hcon
  obtain ⟨hA, hB⟩ := hcon
  choose f hf using hB
  obtain ⟨b, hb⟩ := bddAbove_range_omegaOne f
  obtain ⟨s, hs⟩ := WithTop.ne_top_iff_exists.1 (hA b)
  have := (hf s).trans_le (x.property (hb (mem_range_self s)))
  rw [← hs, WithTop.coe_lt_coe] at this
  exact lt_irrefl _ this

end MonotoneMaps

open MonotoneMaps in
/-- There is a nonempty compact Hausdorff space in which every point lies in a closed nowhere
dense P-set. -/
theorem exists_compact_pSet_cover :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ Nonempty X ∧
      ∀ x : X, ∃ A : Set X, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A := by
  refine ⟨X, inferInstance, inferInstance, inferInstance, ⟨⟨fun _ => ⊤, monotone_const⟩⟩,
    fun x => ?_⟩
  rcases mem_A_or_B x with ⟨α, h⟩ | ⟨ξ, h⟩
  · exact ⟨A α, isClosed_A α, (isClosed_A α).isNowhereDense_iff.2
      (interior_eq_empty_iff_dense_compl.2 (dense_compl_A α)), isPSet_A α, h⟩
  · exact ⟨B ξ, isClosed_B ξ, (isClosed_B ξ).isNowhereDense_iff.2
      (interior_eq_empty_iff_dense_compl.2 (dense_compl_B ξ)), isPSet_B ξ, h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0793

end

end _Consolidated_003

-- Source: TbeOp1126/Compactification.lean
section _Consolidated_004

/-!
# The Dedekind completion of `LexGroup` as a compactification

`LexCut` is the Dedekind–MacNeille completion of the densely ordered group `LexGroup`, with its
order topology. It is a complete linear order, so it is compact and Hausdorff, and as a linearly
ordered space it is completely normal. The principal cut map `LexGroup → LexCut` is a topological
embedding (`isEmbedding_principal`): since `LexGroup` and its completion are densely ordered, every
cut strictly between two points is approximated by principal cuts, so the induced topology is the
order topology. Its range is dense (`dense_range_principal`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1126

/-- The Dedekind completion of `LexGroup`. -/
abbrev LexCut : Type := DedekindCut LexGroup

namespace LexCut

/-- The order topology on `LexCut`. -/
noncomputable instance : TopologicalSpace LexCut := Preorder.topology _

instance : OrderTopology LexCut := ⟨rfl⟩

/-- `LexCut` has two distinct points. -/
instance : Nontrivial LexCut :=
  ⟨⟨principal 0, principal (LexGroup.unit ⊥),
    (principal_lt_principal.2 (LexGroup.unit_pos ⊥)).ne⟩⟩

/-- `LexCut` is compact, Hausdorff and completely normal. -/
example : CompactSpace LexCut ∧ T2Space LexCut ∧ CompletelyNormalSpace LexCut :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- The principal cut map `LexGroup → LexCut` is a topological embedding. -/
theorem isEmbedding_principal : IsEmbedding (principal : LexGroup → LexCut) := by
  refine ⟨⟨(induced_topology_eq_preorder principal_lt_principal ?_ ?_).symm⟩,
    fun _ _ h ↦ principal_inj.1 h⟩
  · intro a b _ hb _
    obtain ⟨c, hbc, hca⟩ := exists_between hb
    obtain ⟨y, hby, hyc⟩ := lt_iff_exists.1 hbc
    exact ⟨y, principal_lt_principal.1 (hyc.trans_lt hca), hby.le⟩
  · intro a b _ hb _
    obtain ⟨c, hac, hcb⟩ := exists_between hb
    obtain ⟨y, hcy, hyb⟩ := lt_iff_exists'.1 hcb
    exact ⟨y, principal_lt_principal.1 (hac.trans_le hcy), hyb.le⟩

/-- The principal cuts are dense in `LexCut`. -/
theorem dense_range_principal : Dense (range (principal : LexGroup → LexCut)) := by
  refine dense_of_exists_between fun a b hab ↦ ?_
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨y, hay, hyc⟩ := lt_iff_exists.1 hac
  exact ⟨principal y, mem_range_self y, hay, hyc.trans_lt hcb⟩

end LexCut

end TopologyByExample.OpenProblems.Solutions.TbeOp1126

end

end _Consolidated_004

-- Source: TbeOp1443/Construction.lean
section _Consolidated_005

/-!
# No assignment of compact sets to clopen and compact subsets of `ℚ` hits every meeting

Let `F` send each set `W ⊆ ℚ` to a compact subset of `W`, and `φ` send each set to a compact set.
`not_hitting` shows that for every family `𝒦` of subsets of a bounded part of `ℚ` that is not
thin (in the sense of `IsThin`) there are a member `K ∈ 𝒦` and a clopen set `W` meeting `K` with
`F W` disjoint from `φ K`.

The proof builds clopen sets `B₀, B₁, …` and shrinking subfamilies `𝒦₀ ⊇ 𝒦₁ ⊇ ⋯` such that
`φ K` misses `B_i` for `K ∈ 𝒦_{i+1}`, some member of `𝒦_n` meets `B_n`, and `B_m` misses a clopen
neighbourhood `V_n` of the `n`-th rational for `m > n`; the last condition makes `W = ⋃ B_n`
clopen. The compact set `F W` lies in finitely many of the `B_i`, which gives the contradiction.
Each `B_n` is the set of rationals near an irrational point in the closure of the current family's
union, minus the neighbourhoods `V_i` chosen so far.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

/-- The rationals at distance less than `r` from a real number `c`. -/
def ballQ (c r : ℝ) : Set ℚ := {x | |(x : ℝ) - c| < r}

/-- The set `ballQ c r` is open in `ℚ`. -/
theorem isOpen_ballQ (c r : ℝ) : IsOpen (ballQ c r) :=
  isOpen_lt (continuous_abs.comp (Rat.continuous_coe_real.sub continuous_const)) continuous_const

/-- If no rational lies at distance exactly `r` from `c`, then `ballQ c r` is clopen. -/
theorem isClopen_ballQ {c r : ℝ} (h : ∀ x : ℚ, |(x : ℝ) - c| ≠ r) : IsClopen (ballQ c r) := by
  refine ⟨?_, isOpen_ballQ c r⟩
  have : ballQ c r = {x : ℚ | |(x : ℝ) - c| ≤ r} := by
    ext x
    exact ⟨fun hlt ↦ (show |(x : ℝ) - c| < r from hlt).le, fun hle ↦ lt_of_le_of_ne hle (h x)⟩
  rw [this]
  exact isClosed_le (continuous_abs.comp (Rat.continuous_coe_real.sub continuous_const))
    continuous_const

/-- No rational lies at a rational distance from an irrational number. -/
theorem abs_sub_ne_of_irrational {y : ℝ} (hy : Irrational y) (r x : ℚ) :
    |(x : ℝ) - y| ≠ r := by
  intro h
  have hr : (0 : ℝ) ≤ r := h ▸ abs_nonneg _
  rcases (abs_eq hr).1 h with h1 | h1
  · exact hy ⟨x - r, by push_cast; linarith⟩
  · exact hy ⟨x + r, by push_cast; linarith⟩

/-- No rational lies at an irrational distance from a rational number. -/
theorem abs_sub_ne_irrational {r : ℝ} (hr : Irrational r) (c x : ℚ) : |(x : ℝ) - c| ≠ r := by
  intro h
  exact hr ⟨|x - c|, by push_cast; exact h⟩

/-- A family of subsets of a bounded part of `ℚ` that is not thin has an irrational point in the
closure of its union. -/
theorem exists_irrational_mem_closure {𝒢 : Set (Set ℚ)} {A : Set ℚ}
    (hA : A ⊆ Metric.ball 0 1) (h : ¬ IsThin 𝒢) (h𝒢 : ∀ K ∈ 𝒢, K ⊆ A) :
    ∃ y : ℝ, Irrational y ∧ y ∈ closure (((↑) : ℚ → ℝ) '' A) := by
  by_contra! hcon
  set S := closure (((↑) : ℚ → ℝ) '' A) with hSdef
  have hSr : S ⊆ range ((↑) : ℚ → ℝ) := fun y hy ↦ by
    by_contra hy'
    exact hcon y hy' hy
  have hb : Bornology.IsBounded S := by
    refine (Metric.isBounded_ball (x := (0 : ℝ)) (r := 1)).subset ?_ |>.closure
    rintro _ ⟨x, hx, rfl⟩
    have := hA hx
    rw [Metric.mem_ball] at this ⊢
    rw [← Rat.cast_zero, Rat.dist_cast]
    exact this
  have hS : IsCompact S := Metric.isCompact_of_isClosed_isBounded isClosed_closure hb
  have hM : IsCompact (((↑) : ℚ → ℝ) ⁻¹' S) :=
    (Rat.isUniformEmbedding_coe_real.isInducing.isCompact_preimage_iff hSr).2 hS
  refine h (isThin_of_subset_compact hM (Set.to_countable _) fun K hK ↦ (h𝒢 K hK).trans ?_)
  intro x hx
  exact subset_closure ⟨x, hx, rfl⟩

/-- The irrational radii used for the neighbourhoods of the rationals. -/
noncomputable def rad (j : ℕ) : ℝ := √2 / ((j + 1 : ℕ) : ℝ)

/-- The radii `rad j` are irrational. -/
theorem irrational_rad (j : ℕ) : Irrational (rad j) :=
  irrational_sqrt_two.div_natCast (Nat.succ_ne_zero j)

/-- The radii `rad j` are positive. -/
theorem rad_pos (j : ℕ) : 0 < rad j := by
  unfold rad
  positivity

/-- The radii `rad j` tend to `0`. -/
theorem tendsto_rad : Tendsto rad atTop (𝓝 0) :=
  (tendsto_add_atTop_iff_nat 1).2 (tendsto_const_div_atTop_nhds_zero_nat √2)

/-- The balls `ballQ q (rad j)` shrink to the point `q`. -/
theorem iInter_ballQ_rad_subset (q : ℚ) : ⋂ j, ballQ q (rad j) ⊆ {q} := by
  intro x hx
  have hle : |(x : ℝ) - q| ≤ 0 :=
    ge_of_tendsto' tendsto_rad fun j ↦ (mem_iInter.1 hx j : |(x : ℝ) - q| < rad j).le
  have : (x : ℝ) - q = 0 := abs_nonpos_iff.1 hle
  have : (x : ℝ) = q := by linarith
  exact_mod_cast this

/-- One step of the construction. -/
theorem exists_step (φ : Set ℚ → Set ℚ) (hφ : ∀ K, IsCompact (φ K)) (𝒦 : Set (Set ℚ))
    (D : Set ℚ) (hD : IsClopen D) (hthick : ¬ IsThin ((· \ D) '' 𝒦))
    (hbdd : ∀ K ∈ 𝒦, K ⊆ Metric.ball 0 1) (q : ℚ) :
    ∃ B V : Set ℚ, ∃ 𝒦' : Set (Set ℚ), 𝒦' ⊆ 𝒦 ∧ IsClopen B ∧ Disjoint B D ∧
      (∃ K ∈ 𝒦, (B ∩ K).Nonempty) ∧ (∀ K ∈ 𝒦', Disjoint (φ K) B) ∧ IsClopen V ∧ q ∈ V ∧
      ¬ IsThin ((· \ (D ∪ V)) '' 𝒦') := by
  set A := ⋃ K ∈ 𝒦, K \ D with hAdef
  have hA : A ⊆ Metric.ball 0 1 := iUnion₂_subset fun K hK ↦ sdiff_subset.trans (hbdd K hK)
  obtain ⟨y, hy, hycl⟩ := exists_irrational_mem_closure hA hthick (by
    rintro _ ⟨K, hK, rfl⟩
    exact subset_iUnion₂ (s := fun K _ ↦ K \ D) K hK)
  set r : ℕ → ℚ := fun j ↦ 1 / (j + 1) with hr
  set C : ℕ → Set ℚ := fun j ↦ ballQ y (r j) with hC
  have hCcl : ∀ j, IsClopen (C j) := fun j ↦ isClopen_ballQ fun x ↦
    abs_sub_ne_of_irrational hy (r j) x
  have hmiss : ∀ K, ∃ j, Disjoint (φ K) (C j) := by
    intro K
    have hSc : IsClosed (((↑) : ℚ → ℝ) '' φ K) :=
      ((hφ K).image Rat.continuous_coe_real).isClosed
    have hyS : y ∉ ((↑) : ℚ → ℝ) '' φ K := by
      rintro ⟨x, -, hx⟩
      exact hy ⟨x, hx⟩
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hSc.isOpen_compl y hyS
    obtain ⟨j, hj⟩ := exists_nat_one_div_lt hδ
    refine ⟨j, disjoint_left.2 fun x hxφ hxC ↦ hball ?_ ⟨x, hxφ, rfl⟩⟩
    rw [Metric.mem_ball, Real.dist_eq]
    have : |(x : ℝ) - y| < ((r j : ℚ) : ℝ) := hxC
    refine this.trans ?_
    simp only [hr]
    push_cast
    exact hj
  have hcover : (· \ D) '' 𝒦 ⊆ ⋃ j, (· \ D) '' {K ∈ 𝒦 | Disjoint (φ K) (C j)} := by
    rintro _ ⟨K, hK, rfl⟩
    obtain ⟨j, hj⟩ := hmiss K
    exact mem_iUnion.2 ⟨j, K, ⟨hK, hj⟩, rfl⟩
  obtain ⟨j₀, hj₀⟩ : ∃ j, ¬ IsThin ((· \ D) '' {K ∈ 𝒦 | Disjoint (φ K) (C j)}) := by
    by_contra! hall
    exact hthick ((isThin_iUnion hall).mono hcover)
  set 𝒦' := {K ∈ 𝒦 | Disjoint (φ K) (C j₀)} with h𝒦'
  obtain ⟨j, hj⟩ : ∃ j, ¬ IsThin ((· \ ballQ q (rad j)) '' ((· \ D) '' 𝒦')) := by
    by_contra! hall
    exact hj₀ (isThin_of_forall_diff
      (fun j ↦ (isClopen_ballQ fun x ↦ abs_sub_ne_irrational (irrational_rad j) q x).isClosed)
      (iInter_ballQ_rad_subset q) hall)
  refine ⟨C j₀ \ D, ballQ q (rad j), 𝒦', fun K hK ↦ hK.1, (hCcl j₀).diff ?_, ?_, ?_,
    fun K hK ↦ hK.2.mono_right sdiff_subset,
    isClopen_ballQ fun x ↦ abs_sub_ne_irrational (irrational_rad j) q x, ?_, ?_⟩
  · exact hD
  · exact disjoint_sdiff_left
  · obtain ⟨a, ha, hya⟩ := Metric.mem_closure_iff.1 hycl ((r j₀ : ℚ) : ℝ) (by
      simp only [hr]; positivity)
    obtain ⟨x, hxA, rfl⟩ := ha
    obtain ⟨K, hK, hxK⟩ := mem_iUnion₂.1 hxA
    refine ⟨K, hK, x, ⟨?_, hxK.2⟩, hxK.1⟩
    change |(x : ℝ) - y| < ((r j₀ : ℚ) : ℝ)
    rw [abs_sub_comm]
    exact hya
  · change |((q : ℚ) : ℝ) - q| < rad j
    simpa using rad_pos j
  · rw [image_image] at hj
    simpa only [sdiff_sdiff] using hj


/-- For every family `𝒦` of subsets of the unit ball of `ℚ` that is not thin, every assignment
`F` of a compact subset `F W ⊆ W` to each `W`, and every compact-valued `φ`, some clopen set `W`
meets a member `K ∈ 𝒦` while `F W` misses `φ K`. -/
theorem not_hitting (F : Set ℚ → Set ℚ) (hF : ∀ W, IsCompact (F W) ∧ F W ⊆ W)
    (φ : Set ℚ → Set ℚ) (hφ : ∀ K, IsCompact (φ K)) (𝒦 : Set (Set ℚ)) (h𝒦 : ¬ IsThin 𝒦)
    (hbdd : ∀ K ∈ 𝒦, K ⊆ Metric.ball 0 1) :
    ∃ K ∈ 𝒦, ∃ W, IsClopen W ∧ (W ∩ K).Nonempty ∧ Disjoint (F W) (φ K) := by
  by_contra! hGR
  obtain ⟨q, hq⟩ : ∃ q : ℕ → ℚ, Function.Surjective q := exists_surjective_nat ℚ
  let Good : Set (Set ℚ) × Set ℚ → Prop := fun s ↦
    s.1 ⊆ 𝒦 ∧ IsClopen s.2 ∧ ¬ IsThin ((· \ s.2) '' s.1)
  have hstep : ∀ (n : ℕ) (s : {s // Good s}), ∃ t : {s // Good s} × Set ℚ × Set ℚ,
      t.1.val.1 ⊆ s.val.1 ∧ t.1.val.2 = s.val.2 ∪ t.2.2 ∧ IsClopen t.2.1 ∧
      Disjoint t.2.1 s.val.2 ∧ (∃ K ∈ s.val.1, (t.2.1 ∩ K).Nonempty) ∧
      (∀ K ∈ t.1.val.1, Disjoint (φ K) t.2.1) ∧ IsOpen t.2.2 ∧ q n ∈ t.2.2 := by
    rintro n ⟨⟨𝒦₁, D⟩, h𝒦₁, hD, hthick⟩
    obtain ⟨B, V, 𝒦', hsub, hB, hBD, hmeet, hdisj, hV, hqV, hthick'⟩ :=
      exists_step φ hφ 𝒦₁ D hD hthick (fun K hK ↦ hbdd K (h𝒦₁ hK)) (q n)
    exact ⟨(⟨(𝒦', D ∪ V), hsub.trans h𝒦₁, hD.union hV, hthick'⟩, B, V), hsub, rfl, hB, hBD,
      hmeet, hdisj, hV.isOpen, hqV⟩
  choose next hnext using hstep
  have h0 : Good (𝒦, ∅) := ⟨subset_rfl, isClopen_empty, by simpa using h𝒦⟩
  let seq : ℕ → {s // Good s} := fun n ↦ Nat.rec ⟨(𝒦, ∅), h0⟩ (fun n s ↦ (next n s).1) n
  have hseq : ∀ n, seq (n + 1) = (next n (seq n)).1 := fun n ↦ rfl
  set B : ℕ → Set ℚ := fun n ↦ (next n (seq n)).2.1 with hBdef
  set V : ℕ → Set ℚ := fun n ↦ (next n (seq n)).2.2 with hVdef
  have hKanti : Antitone fun n ↦ (seq n).val.1 := antitone_nat_of_succ_le fun n ↦ by
    rw [hseq]
    exact (hnext n (seq n)).1
  have hDmono : Monotone fun n ↦ (seq n).val.2 := monotone_nat_of_le_succ fun n ↦ by
    rw [hseq, (hnext n (seq n)).2.1]
    exact subset_union_left
  have hVD : ∀ n, V n ⊆ (seq (n + 1)).val.2 := fun n ↦ by
    rw [hseq, (hnext n (seq n)).2.1]
    exact subset_union_right
  have hBopen : ∀ n, IsClopen (B n) := fun n ↦ (hnext n (seq n)).2.2.1
  set W := ⋃ n, B n with hWdef
  have hWopen : IsOpen W := isOpen_iUnion fun n ↦ (hBopen n).isOpen
  have hWclosed : IsClosed W := by
    refine LocallyFinite.isClosed_iUnion ?_ fun n ↦ (hBopen n).isClosed
    intro x
    obtain ⟨i, rfl⟩ := hq x
    obtain ⟨-, -, -, -, -, -, hVo, hqV⟩ := hnext i (seq i)
    refine ⟨V i, hVo.mem_nhds hqV, (finite_le_nat i).subset fun m hm ↦ ?_⟩
    by_contra hmi
    obtain ⟨z, hzB, hzV⟩ := hm
    have hdisj := (hnext m (seq m)).2.2.2.1
    exact disjoint_left.1 hdisj hzB
      (hDmono (Nat.succ_le_of_lt (not_le.1 hmi)) (hVD i hzV))
  obtain ⟨t, ht⟩ := (hF W).1.elim_finite_subcover B (fun n ↦ (hBopen n).isOpen) (hF W).2
  set N := t.sup id
  obtain ⟨K, hK, hKB⟩ := (hnext (N + 1) (seq (N + 1))).2.2.2.2.1
  have hK𝒦 : K ∈ 𝒦 := (seq (N + 1)).property.1 hK
  refine hGR K hK𝒦 W ⟨hWclosed, hWopen⟩ ?_ ?_
  · obtain ⟨z, hzB, hzK⟩ := hKB
    exact ⟨z, mem_iUnion.2 ⟨N + 1, hzB⟩, hzK⟩
  · rw [disjoint_left]
    intro z hzF hzφ
    obtain ⟨m, hmt, hzm⟩ := mem_iUnion₂.1 (ht hzF)
    have hmN : m ≤ N := Finset.le_sup (f := id) hmt
    have hKm : K ∈ (seq (m + 1)).val.1 := hKanti (by omega : m + 1 ≤ N + 1) hK
    rw [hseq] at hKm
    exact disjoint_left.1 ((hnext m (seq m)).2.2.2.2.2.1 K hKm) hzφ hzm

end TopologyByExample.OpenProblems.Solutions.TbeOp1443

end

end _Consolidated_005

-- Source: TbeOp1772/Recursion.lean
section _Consolidated_006

/-!
# Choosing a projecting Hurewicz set by transfinite recursion

At a countable ordinal the accumulated restrictions still have conull vertical fibers.
We select a point in a prescribed fiber, omit one point of a prescribed uncountable closed
set, and handle one array of open sets. If an array can cover the final set, we choose one
term per row and retain only points eventually covered by these terms.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Topology Function
open scoped ENNReal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

/-- Cantor space. -/
abbrev C := ℕ → Bool
/-- The square of Cantor space. -/
abbrev Z := C × C

/-- An array of open sets with increasing rows. -/
structure Array where
  /-- The entries of the array. -/
  U : ℕ → ℕ → Set Z
  /-- Each entry is open. -/
  op : ∀ n m, IsOpen (U n m)
  /-- Each row increases with the column index. -/
  mono : ∀ n, Monotone (U n)

/-- Every row covers the designated set. -/
def Array.Covers (u : Array) (s : Set Z) : Prop := ∀ z ∈ s, ∀ n, ∃ m, z ∈ u.U n m

/-- A selection of one column per row eventually covers every point. -/
def Array.Captures (u : Array) (s : Set Z) : Prop :=
  ∃ g : ℕ → ℕ, ∀ z ∈ s, ∀ᶠ n in atTop, z ∈ u.U n (g n)

/-- Each vertical section contains almost every point of Cantor space. -/
def Full (μ : Measure C) (R : Set Z) := ∀ x : C, ∀ᵐ y ∂μ, (x, y) ∈ R

private theorem capture_old (u : Array) (P : Set Z) (hc : P.Countable) (h : u.Covers P) :
    u.Captures P := by
  classical
  choose k hk using fun (z : P) n ↦ h z z.property n
  let : Countable P := hc.to_subtype
  obtain ⟨g, hg⟩ := CardinalCharacteristics.isEventuallyBounded_of_countable
    (countable_range k)
  exact ⟨g, fun z hz ↦ (hg (k ⟨z, hz⟩) (mem_range_self _)).mono
    fun n hn ↦ u.mono n hn (hk ⟨z, hz⟩ n)⟩

variable (μ : Measure C) [IsProbabilityMeasure μ]
  [NullSingletonClass μ]

/-- The points and restrictions introduced at one stage of the recursion. -/
structure Stage where
  /-- The points selected at this stage. -/
  take : Set Z
  /-- Only finitely many points are selected at one stage. -/
  finite_take : take.Finite
  /-- All later stages must select points from this set. -/
  allow : Set Z
  /-- The new restriction leaves every vertical section conull. -/
  full : Full μ allow

private def Valid (u : Array) (x : C) (H P R : Set Z) (s : Stage μ) : Prop :=
  s.take ⊆ R ∧ (∃ y, (x, y) ∈ s.take) ∧
  (∃ z ∈ H, z ∉ P ∧ z ∉ s.take ∧ z ∉ s.allow) ∧
  (¬ u.Covers (P ∪ s.take) ∨ u.Captures (P ∪ s.take ∪ s.allow))

private theorem step_exists (u : Array) (x : C) (H P R : Set Z)
    (hH : ¬ H.Countable) (hP : P.Countable) (hR : Full μ R) :
    ∃ s : Stage μ, Valid μ u x H P R s := by
  classical
  obtain ⟨y, hy⟩ := (hR x).exists
  let p : Z := (x, y)
  have hp : p ∈ R := hy
  have avoid (T : Set Z) (ht : T.Finite) : ∃ z ∈ H, z ∉ P ∧ z ∉ T := by
    by_contra! h
    exact hH ((hP.union ht.countable).mono (fun z hz ↦ or_iff_not_imp_left.mpr (h z hz)))
  have full_compl (z : Z) : Full μ ({z}ᶜ : Set Z) := by
    intro a
    filter_upwards [μ.ae_ne z.2] with b hb
    exact fun he ↦ hb (congrArg Prod.snd he)
  by_cases hh : u.Covers (P ∪ R)
  · obtain ⟨g, hg⟩ := uniform_diagonal μ u.U u.op u.mono fun n a ↦
      (hR a).mono (fun b hb ↦ hh (a, b) (Or.inr hb) n)
    obtain ⟨f, hf⟩ := capture_old u (P ∪ {p}) (hP.union (countable_singleton _))
      fun z hz n ↦ hh z (hz.imp_right (fun he ↦ by simpa only [mem_singleton_iff.mp he] using hp)) n
    let W : Set Z := {z | ∀ᶠ n in atTop, z ∈ u.U n (g n)}
    obtain ⟨b, hb, hbP, hbp⟩ := avoid {p} (finite_singleton _)
    refine ⟨⟨{p}, finite_singleton _, W ∩ {b}ᶜ, fun a ↦ (hg a).and (full_compl b a)⟩,
      singleton_subset_iff.mpr hp, ⟨y, rfl⟩, ⟨b, hb, hbP, hbp, fun h ↦ h.2 rfl⟩,
      Or.inr ⟨fun n ↦ max (f n) (g n), ?_⟩⟩
    rintro z (hz | hz)
    · exact (hf z hz).mono fun n hn ↦ u.mono n (le_max_left _ _) hn
    · exact hz.1.mono fun n hn ↦ u.mono n (le_max_right _ _) hn
  · unfold Array.Covers at hh
    push Not at hh
    obtain ⟨z, hz, n, hn⟩ := hh
    let T : Set Z := insert p ({z} ∩ R)
    have ht : T.Finite := ((finite_singleton z).inter_of_left R).insert p
    obtain ⟨b, hb, hbP, hbT⟩ := avoid T ht
    refine ⟨⟨T, ht, {b}ᶜ, full_compl b⟩, insert_subset hp inter_subset_right, ⟨y, Or.inl rfl⟩,
      ⟨b, hb, hbP, hbT, fun he ↦ he rfl⟩, Or.inl ?_⟩
    intro hc
    have hzin : z ∈ P ∪ T := hz.imp_right (fun hr ↦ Or.inr ⟨rfl, hr⟩)
    exact (hc z hzin n).elim fun m hm ↦ hn m hm

include μ in
/-- The recursion selects a projecting set, omits a point of each designated
uncountable set and meets the eventual-selection requirement for every designated array. -/
theorem select_set (u : OmegaOne → Array) (x : OmegaOne → C)
    (H : OmegaOne → Set Z) (hH : ∀ a, ¬ (H a).Countable) :
    ∃ X : Set Z, (∀ a, ∃ y, (x a, y) ∈ X) ∧ (∀ a, ¬ H a ⊆ X) ∧
      ∀ a, (u a).Covers X → (u a).Captures X := by
  classical
  let step (a : OmegaOne) (p : ∀ b, b < a → Stage μ) := by
    let P := ⋃ i : Iio a, (p i.val i.property).take
    let R := ⋂ i : Iio a, (p i.val i.property).allow
    let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    have hP : P.Countable := countable_iUnion fun i ↦ (p i i.property).finite_take.countable
    have hR : Full μ R := by
      intro b
      simpa [R] using (ae_all_iff.mpr (fun i : Iio a ↦ (p i i.property).full b))
    exact (step_exists μ (u a) (x a) (H a) P R (hH a) hP hR).choose
  let t : OmegaOne → Stage μ := wellFounded_lt.fix step
  let P (a : OmegaOne) := ⋃ i : Iio a, (t i).take
  let R (a : OmegaOne) := ⋂ i : Iio a, (t i).allow
  have hv (a : OmegaOne) : Valid μ (u a) (x a) (H a) (P a) (R a) (t a) := by
    have heq : t a = step a (fun b _ ↦ t b) := wellFounded_lt.fix_eq _ _
    rw [heq]
    exact Classical.choose_spec _
  let X := ⋃ a, (t a).take
  have ht (a : OmegaOne) : (t a).take ⊆ X := subset_iUnion (fun b ↦ (t b).take) a
  have hprev (a : OmegaOne) : P a ⊆ X := iUnion_subset fun i ↦ ht i
  have hlater {a b : OmegaOne} (hab : a < b) : (t b).take ⊆ (t a).allow := by
    exact (hv b).1.trans (iInter_subset _ (⟨a, hab⟩ : Iio b))
  refine ⟨X, ?_, ?_, ?_⟩
  · intro a
    obtain ⟨y, hy⟩ := (hv a).2.1
    exact ⟨y, ht a hy⟩
  · intro a hsub
    obtain ⟨z, hz, hP, hT, hA⟩ := (hv a).2.2.1
    obtain ⟨b, hb⟩ := mem_iUnion.mp (hsub hz)
    rcases lt_trichotomy b a with h | rfl | h
    · exact hP (mem_iUnion.mpr ⟨⟨b, h⟩, hb⟩)
    · exact hT hb
    · exact hA (hlater h hb)
  · intro a hcov
    have hs : P a ∪ (t a).take ⊆ X := union_subset (hprev a) (ht a)
    obtain ⟨g, hg⟩ := (hv a).2.2.2.resolve_left
      (fun he ↦ he (fun z hz n ↦ hcov z (hs hz) n))
    refine ⟨g, ?_⟩
    rintro z hz
    obtain ⟨b, hb⟩ := mem_iUnion.mp hz
    apply hg z
    rcases lt_trichotomy b a with h | rfl | h
    · exact Or.inl (Or.inl (mem_iUnion.mpr ⟨⟨b, h⟩, hb⟩))
    · exact Or.inl (Or.inr hb)
    · exact Or.inr (hlater h hb)

end TopologyByExample.OpenProblems.Solutions.TbeOp1772

end

end _Consolidated_006

-- Source: TbeOp1920/GeneratingSet.lean
section _Consolidated_007

/-!
# The generators form a Gδ in the translated-generator topology

Near a generator, replacing one generator by a nearby generator creates opposite signs at
nearby coordinates. Any fixed group element has only finitely many pairs of such coordinates.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1920

variable {K : Type}

private theorem shift_same (a : K →₀ ℤ) (x : K) : shift a x x = a x + 1 := by
  simp [shift, atom]

private theorem shift_other (a : K →₀ ℤ) {x y : K} (h : x ≠ y) :
    shift a x y = a y := by
  classical
  simp [shift, atom, h]

private theorem le_shift (a : K →₀ ℤ) (x y : K) : a y ≤ shift a x y := by
  rcases eq_or_ne x y with rfl | h
  · simp [shift_same]
  · exact (shift_other a h).ge

private def near (D : K → Set K) : Set (K →₀ ℤ) :=
  range atom ∪ {a | ∃ y z, a y < 0 ∧ 0 < a z ∧ z ∈ D y}

variable [TopologicalSpace K] [T1Space K]

private theorem fresh (a : K →₀ ℤ) (x : K) : ∀ᶠ t in 𝓝 x, t = x ∨ a t = 0 := by
  classical
  let E := a.support.erase x
  have hE : (E : Set K)ᶜ ∈ 𝓝 x :=
    E.finite_toSet.isClosed.isOpen_compl.mem_nhds (Finset.notMem_erase x _)
  filter_upwards [hE] with t ht
  exact or_iff_not_imp_left.mpr fun htx => by
    by_contra ha
    exact ht (Finset.mem_erase.mpr ⟨htx, Finsupp.mem_support_iff.mpr ha⟩)

private theorem near_open (D : K → Set K) (hd : ∀ y, y ∈ D y ∧ IsOpen (D y)) :
    @IsOpen _ (shiftTopology K) (near D) := by
  intro a
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  change shift a x ∈ near D at hx
  change ∀ᶠ t in 𝓝 x, shift a t ∈ near D
  rcases hx with ⟨z, hz⟩ | ⟨y, z, hy, hz, hzy⟩
  · rcases eq_or_ne z x with rfl | hzx
    · have ha : a = 0 := by
        change atom z = a + atom z at hz
        exact add_right_cancel (show a + atom z = 0 + atom z by simpa using hz.symm)
      subst a
      exact Eventually.of_forall fun t => Or.inl ⟨t, by simp [shift]⟩
    · have hax : a x < 0 := by
        have h := congrArg (fun b : K →₀ ℤ => b x) hz
        change atom z x = shift a x x at h
        classical
        simp [atom, hzx, shift_same] at h
        omega
      filter_upwards [fresh a x, (hd x).2.mem_nhds (hd x).1] with t ht htD
      rcases ht with rfl | ht
      · exact Or.inl ⟨z, hz⟩
      · have htx : t ≠ x := fun he => by subst t; omega
        exact Or.inr ⟨x, t, by rwa [shift_other a htx], by simp [shift_same, ht], htD⟩
  · have hay : a y < 0 := lt_of_le_of_lt (le_shift a x y) hy
    rcases eq_or_ne z x with rfl | hzx
    · filter_upwards [fresh a z, (hd y).2.mem_nhds hzy] with t ht htD
      rcases ht with rfl | ht
      · exact Or.inr ⟨y, t, hy, hz, hzy⟩
      · have hty : t ≠ y := fun he => by subst t; omega
        exact Or.inr ⟨y, t, by rwa [shift_other a hty], by simp [shift_same, ht], htD⟩
    · have haz : 0 < a z := by rwa [shift_other a hzx.symm] at hz
      filter_upwards [fresh a x] with t ht
      rcases ht with rfl | ht
      · exact Or.inr ⟨y, z, hy, hz, hzy⟩
      · have hty : t ≠ y := fun he => by subst t; omega
        have htz : t ≠ z := fun he => by subst t; omega
        exact Or.inr ⟨y, z, by rwa [shift_other a hty], by rwa [shift_other a htz], hzy⟩

/-- For a first-countable T1 base, the copy of the base in the free abelian group is Gδ. -/
theorem generating_gdelta [FirstCountableTopology K] :
    @IsGδ _ (shiftTopology K) (range atom) := by
  classical
  choose D hD hb using fun x : K => (nhds_basis_opens x).exists_antitone_subbasis
  let U (n : ℕ) := near (fun x => D x n)
  have hopen (n : ℕ) : @IsOpen _ (shiftTopology K) (U n) := near_open _ fun x => hD x n
  have hsep (x y : K) : ∀ᶠ n in atTop, x ≠ y → y ∉ D x n := by
    by_cases h : x = y
    · exact Eventually.of_forall fun _ h' => (h' h).elim
    have hN : ({y}ᶜ : Set K) ∈ 𝓝 x := isOpen_compl_singleton.mem_nhds h
    obtain ⟨k, -, hk⟩ := (hb x).toHasBasis.mem_iff.mp hN
    filter_upwards [eventually_ge_atTop k] with n hn
    exact fun _ hy => hk ((hb x).antitone hn hy) rfl
  have eq : range atom = ⋂ n, U n := by
    ext a
    constructor
    · exact fun h => mem_iInter.mpr fun _ => Or.inl h
    · intro ha
      by_contra hn
      have ev : ∀ᶠ n in atTop, ∀ x ∈ a.support, ∀ y ∈ a.support, x ≠ y → y ∉ D x n :=
        (eventually_all_finset _).mpr fun x _ =>
          (eventually_all_finset _).mpr fun y _ => hsep x y
      obtain ⟨n, h⟩ := ev.exists
      obtain ⟨x, y, hx, hy, hxy⟩ := (mem_iInter.mp ha n).resolve_left hn
      exact h x (Finsupp.mem_support_iff.mpr (ne_of_lt hx)) y
        (Finsupp.mem_support_iff.mpr (ne_of_gt hy)) (fun he => by subst y; omega) hxy
  rw [eq]
  let _ := shiftTopology K
  exact IsGδ.iInter fun n => (hopen n).isGδ

end TopologyByExample.OpenProblems.Solutions.TbeOp1920

end

end _Consolidated_007

-- Source: TbeOp3709/Plank.lean
section _Consolidated_008

/-!
# A deleted plank on which maps into a `T₁` space agree at the two edges

For a `T₁` space `R` we build a regular `T₁` `ω`-bounded space `Y` with two disjoint closed sets
`T`, `K` carrying non-trivial filters `FT ≤ 𝓟 T`, `FK ≤ 𝓟 K`, such that every continuous map
`Y → R` is eventually constant, with the same value, along `FT` and along `FK`
(`exists_plank`). This is the plank step of S. Bardyla and A. Osipov, *On regular κ-bounded
spaces admitting only constant continuous mappings into T₁ spaces of pseudo-character ≤ κ*
(arXiv:1912.10423, preprint), Lemmas 2–4, specialised to what the construction needs.

`Y` is the deleted plank `(M × N) \ {(⊤, ⊤)}` where `M`, `N` are complete linear orders with the
order topology whose top is not reached by small suprema (`SupLtTop`). Concretely `M`, `N` are
`λ + 1` and `ξ + 1` for the successor cardinals `λ = (|R| + ℵ₀)⁺` and `ξ = λ⁺`.

Departures from the paper (the agents' own simplifications, not claimed as new): the lemma that a
continuous map from `λ` to a `T₁` space of size `< λ` is eventually constant
(`eventually_const_of_continuous`) is proved without Fodor's lemma, by showing that at most one
fibre is unbounded (two disjoint closed unbounded sets would meet at the supremum of an
interleaved sequence) and then bounding all bounded fibres at once; and only `ω`-boundedness is
proved for the plank.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Cardinal Order

namespace TopologyByExample.BardylaOsipov

section Generic

/-- In a complete lattice `M`, suprema of `ι`-indexed families below `⊤` stay below `⊤`. -/
def SupLtTop (M : Type*) [CompleteLattice M] (ι : Type*) : Prop :=
  ∀ b : ι → M, (∀ i, b i < ⊤) → ⨆ i, b i < ⊤

/-- In an order with a top, `⊤` is not the successor of any smaller element. -/
def TopIsLimit (M : Type*) [Preorder M] [OrderTop M] : Prop :=
  ∀ a : M, a < ⊤ → ∃ b, a < b ∧ b < ⊤

variable {M : Type*} [CompleteLinearOrder M]

/-- In a nontrivial complete linear order, `⊥` lies below `⊤`. -/
instance instNonemptyIioTop [Nontrivial M] : Nonempty (Iio (⊤ : M)) :=
  ⟨⟨⊥, bot_lt_top⟩⟩

/-- Countable sets below `⊤` have supremum below `⊤`. -/
theorem sSup_lt_top_of_countable [Nontrivial M] (hℕ : SupLtTop M ℕ) {S : Set M}
    (hS : S.Countable) (hS' : ∀ s ∈ S, s < ⊤) : sSup S < ⊤ := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨f, rfl⟩ := hS.exists_eq_range hne
  rw [sSup_range]
  exact hℕ f fun n ↦ hS' _ ⟨n, rfl⟩

variable [TopologicalSpace M]

section OrderTop

variable [OrderTopology M]

/-- The points below `⊤` converge to `⊤`. -/
theorem tendsto_val_atTop (hlim : TopIsLimit M) :
    Tendsto (Subtype.val : Iio (⊤ : M) → M) atTop (𝓝 ⊤) := by
  rw [tendsto_order]
  refine ⟨fun a ha ↦ ?_, fun a ha ↦ (not_top_lt ha).elim⟩
  obtain ⟨b, hab, hb⟩ := hlim a ha
  exact (eventually_ge_atTop (⟨b, hb⟩ : Iio (⊤ : M))).mono fun x hx ↦ hab.trans_le hx

variable {R : Type*} [TopologicalSpace R] [T1Space R]

/-- Two values of a continuous map from `M \ {⊤}` into a `T₁` space whose fibres are both
cofinal in `M \ {⊤}` coincide: they are both the value at the supremum of an interleaved
sequence. -/
theorem eq_of_cofinal_fibres [Nontrivial M] (hℕ : SupLtTop M ℕ) {f : Iio (⊤ : M) → R}
    (hf : Continuous f) {r r' : R}
    (hr : ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r)
    (hr' : ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r') : r = r' := by
  choose u hu hfu using hr
  choose u' hu' hfu' using hr'
  let nxt : Iio (⊤ : M) → Iio (⊤ : M) × Iio (⊤ : M) := fun z ↦
    (u z z.property, u' (u z z.property) (u z z.property).property)
  let v : ℕ → Iio (⊤ : M) × Iio (⊤ : M) := fun n ↦
    Nat.rec (nxt ⟨⊥, bot_lt_top⟩) (fun _ p ↦ nxt p.2) n
  have h1 : ∀ n, ((v n).1 : M) < (v n).2 := fun n ↦ by
    cases n <;> exact hu' _ _
  have h2 : ∀ n, ((v n).2 : M) < (v (n + 1)).1 := fun n ↦ hu _ _
  have hr1 : ∀ n, f (v n).1 = r := fun n ↦ by cases n <;> exact hfu _ _
  have hr2 : ∀ n, f (v n).2 = r' := fun n ↦ by cases n <;> exact hfu' _ _
  let a : ℕ → M := fun n ↦ (v n).1
  let b : ℕ → M := fun n ↦ (v n).2
  have ha : Monotone a := (strictMono_nat_of_lt_succ fun n ↦ (h1 n).trans (h2 n)).monotone
  have hb : Monotone b :=
    (strictMono_nat_of_lt_succ fun n ↦ (h2 n).trans (h1 (n + 1))).monotone
  have hab : ⨆ n, a n = ⨆ n, b n :=
    le_antisymm (iSup_le fun n ↦ (h1 n).le.trans (le_iSup b n))
      (iSup_le fun n ↦ (h2 n).le.trans (le_iSup a (n + 1)))
  have hs : ⨆ n, a n < ⊤ := hℕ a fun n ↦ (v n).1.property
  have hs' : ⨆ n, b n < ⊤ := hab ▸ hs
  have ta : Tendsto (fun n ↦ (v n).1) atTop (𝓝 (⟨⨆ n, a n, hs⟩ : Iio (⊤ : M))) := by
    rw [tendsto_subtype_rng]
    exact tendsto_atTop_iSup ha
  have tb : Tendsto (fun n ↦ (v n).2) atTop (𝓝 (⟨⨆ n, b n, hs'⟩ : Iio (⊤ : M))) := by
    rw [tendsto_subtype_rng]
    exact tendsto_atTop_iSup hb
  have ea : r = f ⟨⨆ n, a n, hs⟩ := by
    refine tendsto_const_nhds_iff (l := (atTop : Filter ℕ)).mp ?_
    exact ((hf.tendsto _).comp ta).congr fun n ↦ hr1 n
  have eb : r' = f ⟨⨆ n, b n, hs'⟩ := by
    refine tendsto_const_nhds_iff (l := (atTop : Filter ℕ)).mp ?_
    exact ((hf.tendsto _).comp tb).congr fun n ↦ hr2 n
  rw [ea, eb]
  congr 2

/-- **Eventual constancy** (Bardyla–Osipov, Lemma 2, with the agents' simpler proof): a
continuous map from `M \ {⊤}` into a `T₁` space `R` is constant on a tail, provided countable and
`R`-indexed families below `⊤` have suprema below `⊤`. -/
theorem eventually_const_of_continuous [Nontrivial M] (hlim : TopIsLimit M)
    (hℕ : SupLtTop M ℕ) (hR : SupLtTop M R) {f : Iio (⊤ : M) → R} (hf : Continuous f) :
    ∃ y, ∀ᶠ x in atTop, f x = y := by
  have hβ : ∀ r : R, ∃ a : M, a < ⊤ ∧
      ((¬ ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r) →
        ∀ x : Iio (⊤ : M), a < x → f x ≠ r) := by
    intro r
    by_cases h : ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r
    · exact ⟨⊥, bot_lt_top, fun h' ↦ (h' h).elim⟩
    · push Not at h
      obtain ⟨a, ha, h⟩ := h
      exact ⟨a, ha, fun _ ↦ h⟩
  choose β hβ hβ' using hβ
  have hα : ⨆ r, β r < ⊤ := hR β hβ
  obtain ⟨c, hαc, hc⟩ := hlim _ hα
  have hcof : ∀ x : Iio (⊤ : M), ⨆ r, β r < x →
      ∀ a : M, a < ⊤ → ∃ z : Iio (⊤ : M), a < z ∧ f z = f x := by
    intro x hx
    by_contra h
    exact hβ' (f x) h x ((le_iSup β (f x)).trans_lt hx) rfl
  refine ⟨f ⟨c, hc⟩, eventually_atTop.2 ⟨⟨c, hc⟩, fun x hx ↦ ?_⟩⟩
  exact eq_of_cofinal_fibres hℕ hf (hcof x (hαc.trans_le hx)) (hcof _ hαc)

end OrderTop

/-! ### The deleted plank -/

variable (M) (N : Type*) [CompleteLinearOrder N] [TopologicalSpace N]

/-- The deleted plank `(M × N) \ {(⊤, ⊤)}`. -/
abbrev Plank : Type _ := {p : M × N // p ≠ (⊤, ⊤)}

/-- The top edge `{(x, ⊤) : x < ⊤}` of the plank. -/
def topEdge : Set (Plank M N) := {p | p.val.2 = ⊤}

/-- The right edge `{(⊤, η) : η < ⊤}` of the plank. -/
def rightEdge : Set (Plank M N) := {p | p.val.1 = ⊤}

variable {M N}

/-- The point `(x, η)` of the plank, for `x < ⊤`. -/
def colPt (x : Iio (⊤ : M)) (η : N) : Plank M N :=
  ⟨(x.val, η), fun h ↦ x.property.ne (congrArg Prod.fst h)⟩

/-- The point `(x, η)` of the plank, for `η < ⊤`. -/
def rowPt (η : Iio (⊤ : N)) (x : M) : Plank M N :=
  ⟨(x, η.val), fun h ↦ η.property.ne (congrArg Prod.snd h)⟩

/-- Vertical lines `η ↦ (x, η)` are continuous. -/
theorem continuous_colPt (x : Iio (⊤ : M)) : Continuous (colPt (N := N) x) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- Horizontal lines `x ↦ (x, η)` are continuous. -/
theorem continuous_rowPt (η : Iio (⊤ : N)) : Continuous (rowPt (M := M) η) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

variable (M N)

/-- The filter on the top edge: `(x, ⊤)` as `x → ⊤`. -/
def topFilter : Filter (Plank M N) := map (fun x ↦ colPt x ⊤) atTop

/-- The filter on the right edge: `(⊤, η)` as `η → ⊤`. -/
def rightFilter : Filter (Plank M N) := map (fun η ↦ rowPt η ⊤) atTop

/-- The top edge is closed. -/
theorem isClosed_topEdge [OrderTopology N] : IsClosed (topEdge M N) :=
  isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const

/-- The right edge is closed. -/
theorem isClosed_rightEdge [OrderTopology M] : IsClosed (rightEdge M N) :=
  isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const

omit [TopologicalSpace M] [TopologicalSpace N] in
/-- The two edges are disjoint, since the corner is deleted. -/
theorem disjoint_topEdge_rightEdge : Disjoint (topEdge M N) (rightEdge M N) :=
  Set.disjoint_left.2 fun p h1 h2 ↦ p.property (Prod.ext h2 h1)

omit [TopologicalSpace M] [TopologicalSpace N] in
/-- The top filter lives on the top edge. -/
theorem topFilter_le : topFilter M N ≤ 𝓟 (topEdge M N) :=
  le_principal_iff.2 (mem_map.2 (univ_mem' fun _ ↦ rfl))

omit [TopologicalSpace M] [TopologicalSpace N] in
/-- The right filter lives on the right edge. -/
theorem rightFilter_le : rightFilter M N ≤ 𝓟 (rightEdge M N) :=
  le_principal_iff.2 (mem_map.2 (univ_mem' fun _ ↦ rfl))

/-- The top filter is non-trivial. -/
instance instNeBotTopFilter [Nontrivial M] : (topFilter M N).NeBot := map_neBot

/-- The right filter is non-trivial. -/
instance instNeBotRightFilter [Nontrivial N] : (rightFilter M N).NeBot := map_neBot

variable {M N} {R : Type*} [TopologicalSpace R] [T1Space R]

/-- **Maps on the plank** (Bardyla–Osipov, Lemma 3): a continuous map from the plank to a `T₁`
space `R` is eventually constant along the top edge and along the right edge, with the same
value. -/
theorem plank_eventually_eq [OrderTopology M] [OrderTopology N] [Nontrivial M] [Nontrivial N]
    (hlimM : TopIsLimit M) (hlimN : TopIsLimit N) (hMℕ : SupLtTop M ℕ) (hMR : SupLtTop M R)
    (hNR : SupLtTop N (Iio (⊤ : M) × R)) {g : Plank M N → R} (hg : Continuous g) :
    ∃ y, (∀ᶠ p in topFilter M N, g p = y) ∧ (∀ᶠ p in rightFilter M N, g p = y) := by
  obtain ⟨y, hy⟩ := eventually_const_of_continuous hlimM hMℕ hMR
    (hg.comp ((continuous_subtypeVal.prodMk continuous_const).subtype_mk _ :
      Continuous fun x : Iio (⊤ : M) ↦ colPt (N := N) x ⊤))
  obtain ⟨a0, ha0⟩ := eventually_atTop.1 hy
  have hμ : ∀ i : Iio (⊤ : M) × R, ∃ m : N, m < ⊤ ∧
      (g (colPt i.1 ⊤) ≠ i.2 → ∀ η, m < η → g (colPt i.1 η) ≠ i.2) := by
    intro i
    by_cases h : g (colPt i.1 ⊤) = i.2
    · exact ⟨⊥, bot_lt_top, fun h' ↦ (h' h).elim⟩
    have hmem : {η : N | g (colPt i.1 η) ≠ i.2} ∈ 𝓝 ⊤ :=
      (hg.comp (continuous_colPt i.1)).continuousAt.preimage_mem_nhds
        (isOpen_compl_singleton.mem_nhds h)
    obtain ⟨m, hm, hmU⟩ := (nhds_top_basis).mem_iff.1 hmem
    exact ⟨m, hm, fun _ η hη ↦ hmU hη⟩
  choose μ hμ hμ' using hμ
  have hμs : ⨆ i, μ i < ⊤ := hNR μ hμ
  have key : ∀ x : Iio (⊤ : M), a0 ≤ x → ∀ η, ⨆ i, μ i < η → g (colPt x η) = y := by
    intro x hx η hη
    by_contra hne
    have h0 : g (colPt x ⊤) = y := ha0 x hx
    exact hμ' (x, g (colPt x η)) (by rw [h0]; exact Ne.symm hne) η
      ((le_iSup μ _).trans_lt hη) rfl
  obtain ⟨η0, hμη0, hη0⟩ := hlimN _ hμs
  refine ⟨y, hy, eventually_map.2 (eventually_atTop.2 ⟨⟨η0, hη0⟩, fun η hη ↦ ?_⟩)⟩
  have hη' : ⨆ i, μ i < η := hμη0.trans_le hη
  have t : Tendsto (fun x : Iio (⊤ : M) ↦ g (rowPt η x.val)) atTop (𝓝 (g (rowPt η ⊤))) :=
    ((hg.comp (continuous_rowPt η)).tendsto ⊤).comp (tendsto_val_atTop hlimM)
  refine (tendsto_const_nhds_iff.mp (t.congr' ?_)).symm
  exact eventually_atTop.2 ⟨a0, fun x hx ↦ key x hx η hη'⟩

/-- **The plank is `ω`-bounded** (cf. Bardyla–Osipov, Corollary 1): a countable set has first
coordinates (below `⊤`) bounded by some `α < ⊤` and second coordinates bounded by some `β < ⊤`,
so it lies in the compact set `{x ≤ α} ∪ {η ≤ β}`, which misses the corner. -/
theorem omegaBounded_plank [OrderTopology M] [OrderTopology N] [Nontrivial M] [Nontrivial N]
    (hMℕ : SupLtTop M ℕ) (hNℕ : SupLtTop N ℕ) : OmegaBounded (Plank M N) := by
  intro S hS
  set α := sSup ((fun p : Plank M N ↦ p.val.1) '' S ∩ Iio ⊤)
  set β := sSup ((fun p : Plank M N ↦ p.val.2) '' S ∩ Iio ⊤)
  have hα : α < ⊤ := sSup_lt_top_of_countable hMℕ ((hS.image _).mono inter_subset_left)
    fun _ h ↦ h.2
  have hβ : β < ⊤ := sSup_lt_top_of_countable hNℕ ((hS.image _).mono inter_subset_left)
    fun _ h ↦ h.2
  let Q : Set (M × N) := {q | q.1 ≤ α} ∪ {q | q.2 ≤ β}
  have hQc : IsClosed Q :=
    (isClosed_le continuous_fst continuous_const).union
      (isClosed_le continuous_snd continuous_const)
  have hQ : IsCompact (Subtype.val ⁻¹' Q : Set (Plank M N)) := by
    refine Topology.IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hQc.isCompact ?_
    rintro q hq
    refine ⟨⟨q, fun h ↦ ?_⟩, rfl⟩
    rcases hq with hq | hq
    · rw [h] at hq
      exact hα.not_ge hq
    · rw [h] at hq
      exact hβ.not_ge hq
  refine hQ.of_isClosed_subset isClosed_closure
    (closure_minimal (fun p hp ↦ ?_) (hQc.preimage continuous_subtypeVal))
  by_cases h1 : p.val.1 = ⊤
  · have h2 : p.val.2 ≠ ⊤ := fun h2 ↦ p.property (Prod.ext h1 h2)
    exact Or.inr (le_sSup ⟨⟨p, hp, rfl⟩, lt_top_iff_ne_top.2 h2⟩)
  · exact Or.inl (le_sSup ⟨⟨p, hp, rfl⟩, lt_top_iff_ne_top.2 h1⟩)

example [OrderTopology M] [OrderTopology N] : T1Space (Plank M N) := inferInstance
example [OrderTopology M] [OrderTopology N] : RegularSpace (Plank M N) := inferInstance

end Generic

/-! ### The concrete cardinals -/

section Concrete

attribute [local instance]
  WellFoundedLT.toOrderBot WellFoundedLT.conditionallyCompleteLinearOrderBot

/-- In the well-ordered type of a regular cardinal `κ`, families of fewer than `κ` points are
bounded above. -/
theorem bddAbove_range_toType {κ : Cardinal.{0}} (hκ : κ.IsRegular) {ι : Type} (hι : #ι < κ)
    (c : ι → κ.ord.ToType) : BddAbove (range c) := by
  by_contra h
  have hcof : IsCofinal (range c) := by
    intro x
    by_contra hx
    push Not at hx
    exact h ⟨x, fun y hy ↦ (hx y hy).le⟩
  have h1 := Order.cof_le hcof
  rw [Ordinal.cof_toType, hκ.cof_ord] at h1
  exact (h1.trans mk_range_le).not_gt hι

/-- The well-ordered type of a regular cardinal has no maximum. -/
theorem noMaxOrder_toType {κ : Cardinal.{0}} (hκ : κ.IsRegular) : NoMaxOrder κ.ord.ToType where
  exists_gt a := by
    by_contra! h
    have hc : Order.cof κ.ord.ToType = 1 := Order.cof_eq_one_iff.mpr ⟨a, h⟩
    rw [Ordinal.cof_toType, hκ.cof_ord] at hc
    exact (one_lt_aleph0.trans_le hκ.aleph0_le).ne' hc

variable {L : Type} [LinearOrder L] [WellFoundedLT L] [Nonempty L]

/-- Bounded families in `L` give `SupLtTop` in `WithTop L`. -/
theorem supLtTop_withTop {ι : Type} (h : ∀ c : ι → L, BddAbove (range c)) :
    SupLtTop (WithTop L) ι := by
  intro b hb
  choose c hc using fun i ↦ WithTop.ne_top_iff_exists.1 (hb i).ne
  obtain ⟨B, hB⟩ := h c
  refine (iSup_le fun i ↦ ?_).trans_lt (WithTop.coe_lt_top B)
  rw [← hc i]
  exact WithTop.coe_le_coe.2 (hB ⟨i, rfl⟩)

/-- If `L` has no maximum, `⊤` is a limit in `WithTop L`. -/
theorem topIsLimit_withTop [NoMaxOrder L] : TopIsLimit (WithTop L) := by
  intro a ha
  obtain ⟨x, rfl⟩ := WithTop.ne_top_iff_exists.1 ha.ne
  obtain ⟨y, hy⟩ := exists_gt x
  exact ⟨y, WithTop.coe_lt_coe.2 hy, WithTop.coe_lt_top y⟩

/-- `Iio ⊤` in `WithTop L` is no larger than `L`. -/
theorem mk_Iio_top_withTop_le : #(Iio (⊤ : WithTop L)) ≤ #L := by
  refine mk_le_of_surjective (f := fun x : L ↦ (⟨x, WithTop.coe_lt_top x⟩ : Iio (⊤ : WithTop L)))
    ?_
  rintro ⟨a, ha⟩
  obtain ⟨x, rfl⟩ := WithTop.ne_top_iff_exists.1 (ne_of_lt (show a < ⊤ from ha))
  exact ⟨x, rfl⟩

end Concrete

/-- **The plank** (Bardyla–Osipov, Lemmas 2–4, as needed here): for every `T₁` space `R` there is
a regular `T₁` `ω`-bounded space `Y` with disjoint closed sets `T`, `K` and non-trivial filters
`FT ≤ 𝓟 T`, `FK ≤ 𝓟 K` along which every continuous map `Y → R` is eventually equal to one and
the same value. `Y` is the deleted plank `(λ + 1) × (ξ + 1) \ {(λ, ξ)}` with
`λ = (|R| + ℵ₀)⁺` and `ξ = λ⁺`. -/
theorem exists_plank (R : Type) [TopologicalSpace R] [T1Space R] :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (T K : Set Y) (FT FK : Filter Y),
      T1Space Y ∧ RegularSpace Y ∧ OmegaBounded Y ∧ IsClosed T ∧ IsClosed K ∧ Disjoint T K ∧
      FT.NeBot ∧ FK.NeBot ∧ FT ≤ 𝓟 T ∧ FK ≤ 𝓟 K ∧
      ∀ g : Y → R, Continuous g → ∃ y, (∀ᶠ p in FT, g p = y) ∧ (∀ᶠ p in FK, g p = y) := by
  set κ₁ : Cardinal.{0} := succ (max #R ℵ₀)
  set κ₂ : Cardinal.{0} := succ κ₁
  have h₁ : κ₁.IsRegular := isRegular_succ (le_max_right _ _)
  have h₂ : κ₂.IsRegular := isRegular_succ h₁.aleph0_le
  have hR : #R < κ₁ := (le_max_left _ _).trans_lt (lt_succ _)
  have hℕ : #ℕ < κ₁ := by rw [mk_nat]; exact (le_max_right _ _).trans_lt (lt_succ _)
  have hℕ₂ : #ℕ < κ₂ := hℕ.trans (lt_succ _)
  have : Nonempty κ₁.ord.ToType := nonempty_ord_toType h₁.ne_zero
  have : Nonempty κ₂.ord.ToType := nonempty_ord_toType h₂.ne_zero
  have := noMaxOrder_toType h₁
  have := noMaxOrder_toType h₂
  let : OrderBot κ₁.ord.ToType := WellFoundedLT.toOrderBot _
  let : OrderBot κ₂.ord.ToType := WellFoundedLT.toOrderBot _
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot κ₁.ord.ToType
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot κ₂.ord.ToType
  let : TopologicalSpace (WithTop κ₁.ord.ToType) := Preorder.topology _
  let : TopologicalSpace (WithTop κ₂.ord.ToType) := Preorder.topology _
  have : OrderTopology (WithTop κ₁.ord.ToType) := ⟨rfl⟩
  have : OrderTopology (WithTop κ₂.ord.ToType) := ⟨rfl⟩
  have hNR : #(Iio (⊤ : WithTop κ₁.ord.ToType) × R) < κ₂ := by
    rw [mk_prod, lift_id, lift_id]
    refine lt_of_le_of_lt ?_ (lt_succ κ₁)
    calc #(Iio (⊤ : WithTop κ₁.ord.ToType)) * #R ≤ κ₁ * κ₁ :=
          mul_le_mul' (mk_Iio_top_withTop_le.trans (mk_ord_toType κ₁).le) hR.le
      _ = κ₁ := mul_eq_self h₁.aleph0_le
  refine ⟨Plank (WithTop κ₁.ord.ToType) (WithTop κ₂.ord.ToType), inferInstance, topEdge _ _,
    rightEdge _ _, topFilter _ _, rightFilter _ _, inferInstance, inferInstance,
    omegaBounded_plank (supLtTop_withTop (bddAbove_range_toType h₁ hℕ))
      (supLtTop_withTop (bddAbove_range_toType h₂ hℕ₂)),
    isClosed_topEdge _ _, isClosed_rightEdge _ _, disjoint_topEdge_rightEdge _ _, inferInstance,
    inferInstance, topFilter_le _ _, rightFilter_le _ _, fun g hg ↦ ?_⟩
  exact plank_eventually_eq topIsLimit_withTop topIsLimit_withTop
    (supLtTop_withTop (bddAbove_range_toType h₁ hℕ))
    (supLtTop_withTop (bddAbove_range_toType h₁ hR))
    (supLtTop_withTop (bddAbove_range_toType h₂ hNR)) hg

end TopologyByExample.BardylaOsipov

end
end

end _Consolidated_008

-- Source: TbeOp3709/Wallman.lean
section _Consolidated_009

/-!
# The Wallman `ω`-bounded extension

For a topological space `H`, `Wallman H` is the space of families `p` of subsets of `H` such that

* (W1) every member of `p` is closed;
* (W2) `∅ ∉ p`;
* (W3) `p` is closed under binary intersections;
* (W4) a closed set meeting every member of `p` belongs to `p`;
* (W5) `p` contains the closure of some countable set,

topologised by the sets `⟨U⟩ = {p | ∃ F ∈ p, F ⊆ U}` with `U` open, which form a basis.

Main results:

* `Wallman.instT1Space`: `Wallman H` is `T₁` (for every `H`);
* `Wallman.regularSpace`: `Wallman H` is regular when `H` is totally countably normal;
* `Wallman.instCountablyCompactSpace`: `Wallman H` is countably compact (more precisely,
  `Wallman.isCompact_setOf_closure_mem`: for countable `C ⊆ H` the points containing `closure C`
  form a compact set);
* `Wallman.embed`: for `T₁` spaces `H`, the map `x ↦ {F closed | x ∈ F}` is a continuous
  injection `H → Wallman H` with dense range.

This is the case `κ = ω` of the construction in §1 of S. Bardyla and A. Osipov, *On regular
κ-bounded spaces admitting only constant continuous mappings into T₁ spaces of pseudo-character
≤ κ* (arXiv:1912.10423, preprint), where the corresponding facts are their Propositions 1 and 3
(the direction used here). The space and the statements follow the paper; the proofs written
here are the agents' own reconstruction (the cover argument for compactness goes through
Alexander's subbasis theorem and Zorn's lemma). Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

universe u

namespace TopologyByExample.BardylaOsipov

variable (H : Type u) [TopologicalSpace H]

/-- A point of the Wallman `ω`-bounded extension: a family of closed sets (W1) not containing the
empty set (W2), closed under binary intersections (W3), maximal in the sense that a closed set
meeting every member is a member (W4), and containing the closure of a countable set (W5). -/
structure IsWallmanPoint (p : Set (Set H)) : Prop where
  /-- (W1) every member is closed. -/
  isClosed_of_mem : ∀ F ∈ p, IsClosed F
  /-- (W2) the empty set is not a member. -/
  empty_notMem : ∅ ∉ p
  /-- (W3) closure under binary intersections. -/
  inter_mem : ∀ F ∈ p, ∀ G ∈ p, F ∩ G ∈ p
  /-- (W4) a closed set meeting every member is a member. -/
  mem_of_forall_nonempty : ∀ G, IsClosed G → (∀ F ∈ p, (G ∩ F).Nonempty) → G ∈ p
  /-- (W5) some member is the closure of a countable set. -/
  exists_countable : ∃ C : Set H, C.Countable ∧ closure C ∈ p

/-- The underlying set of the Wallman `ω`-bounded extension of `H`. -/
def Wallman : Type u := {p : Set (Set H) // IsWallmanPoint H p}

variable {H}

namespace IsWallmanPoint

variable {p : Set (Set H)} (hp : IsWallmanPoint H p)
include hp

/-- Members of a Wallman point are nonempty. -/
theorem nonempty_of_mem {F : Set H} (hF : F ∈ p) : F.Nonempty :=
  ne_empty_iff_nonempty.1 fun h => hp.empty_notMem (h ▸ hF)

/-- A closed set outside a Wallman point misses some member. -/
theorem exists_disjoint_of_notMem {G : Set H} (hG : IsClosed G) (hGp : G ∉ p) :
    ∃ F ∈ p, G ∩ F = ∅ := by
  by_contra h
  push Not at h
  exact hGp (hp.mem_of_forall_nonempty G hG h)

/-- A Wallman point is upward closed among closed sets. -/
theorem mem_of_subset {F G : Set H} (hF : F ∈ p) (hG : IsClosed G) (hFG : F ⊆ G) : G ∈ p :=
  hp.mem_of_forall_nonempty G hG fun M hM =>
    (hp.nonempty_of_mem (hp.inter_mem F hF M hM)).mono (inter_subset_inter_left M hFG)

/-- The whole space belongs to every Wallman point. -/
theorem univ_mem : univ ∈ p := by
  obtain ⟨C, -, hC⟩ := hp.exists_countable
  exact hp.mem_of_subset hC isClosed_univ (subset_univ _)

/-- A Wallman point is closed under finite intersections. -/
theorem biInter_mem {ι : Type*} {s : Set ι} (hs : s.Finite) {f : ι → Set H}
    (hf : ∀ i ∈ s, f i ∈ p) : (⋂ i ∈ s, f i) ∈ p := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simpa using hp.univ_mem
  | insert _ _ ih =>
    rw [biInter_insert]
    exact hp.inter_mem _ (hf _ (mem_insert _ _)) _
      (ih fun i hi => hf i (mem_insert_of_mem _ hi))

/-- Wallman points are pairwise incomparable: one contained in another is equal to it. -/
theorem eq_of_subset {q : Set (Set H)} (hq : IsWallmanPoint H q) (hpq : p ⊆ q) : p = q := by
  refine hpq.antisymm fun G hGq => ?_
  by_contra hGp
  obtain ⟨F, hFp, hGF⟩ := hp.exists_disjoint_of_notMem (hq.isClosed_of_mem G hGq) hGp
  exact hq.empty_notMem (hGF ▸ hq.inter_mem G hGq F (hpq hFp))

end IsWallmanPoint

namespace Wallman

/-- The basic set `⟨U⟩` of the points having a member inside `U`. -/
def basicOpen (U : Set H) : Set (Wallman H) := {p | ∃ F ∈ p.val, F ⊆ U}

variable (H) in
/-- The basis of the Wallman topology: the sets `⟨U⟩` for `U` open. -/
def basis : Set (Set (Wallman H)) := {s | ∃ U, IsOpen U ∧ s = basicOpen U}

/-- The Wallman topology, generated by the sets `⟨U⟩`, `U` open. -/
instance : TopologicalSpace (Wallman H) := generateFrom (basis H)

/-- `⟨·⟩` is monotone. -/
theorem basicOpen_mono {U V : Set H} (h : U ⊆ V) : basicOpen U ⊆ basicOpen V :=
  fun _ ⟨F, hF, hFU⟩ => ⟨F, hF, hFU.trans h⟩

/-- `⟨U ∩ V⟩ = ⟨U⟩ ∩ ⟨V⟩`. -/
theorem basicOpen_inter (U V : Set H) : basicOpen (U ∩ V) = basicOpen U ∩ basicOpen V := by
  refine Subset.antisymm (fun p ⟨F, hF, hFUV⟩ => ⟨⟨F, hF, hFUV.trans inter_subset_left⟩,
    ⟨F, hF, hFUV.trans inter_subset_right⟩⟩) ?_
  rintro p ⟨⟨F, hF, hFU⟩, ⟨G, hG, hGV⟩⟩
  exact ⟨F ∩ G, p.property.inter_mem F hF G hG, inter_subset_inter hFU hGV⟩

/-- `⟨univ⟩` is the whole space. -/
theorem basicOpen_univ : basicOpen (univ : Set H) = univ :=
  eq_univ_of_forall fun p => ⟨univ, p.property.univ_mem, subset_rfl⟩

/-- For `U` open, a point lies outside `⟨U⟩` exactly when it contains `Uᶜ`. -/
theorem notMem_basicOpen_iff {U : Set H} (hU : IsOpen U) {p : Wallman H} :
    p ∉ basicOpen U ↔ Uᶜ ∈ p.val := by
  constructor
  · intro h
    refine p.property.mem_of_forall_nonempty _ hU.isClosed_compl fun F hF => ?_
    by_contra hne
    exact h ⟨F, hF, fun x hx => by_contra fun hxU => hne ⟨x, hxU, hx⟩⟩
  · rintro h ⟨F, hF, hFU⟩
    refine p.property.empty_notMem ?_
    have := p.property.inter_mem _ h F hF
    have hUF : Uᶜ ∩ F = ∅ := eq_empty_iff_forall_notMem.2 fun x hx => hx.1 (hFU hx.2)
    rwa [hUF] at this

/-- The sets `⟨U⟩`, `U` open, form a basis of the Wallman topology. -/
theorem isTopologicalBasis : IsTopologicalBasis (basis H) where
  exists_subset_inter := by
    rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ p hp
    exact ⟨basicOpen (U ∩ V), ⟨U ∩ V, hU.inter hV, rfl⟩, by rwa [basicOpen_inter],
      (basicOpen_inter U V).subset⟩
  sUnion_eq := sUnion_eq_univ_iff.2 fun p =>
    ⟨basicOpen (univ : Set H), ⟨univ, isOpen_univ, rfl⟩, by rw [basicOpen_univ]; exact mem_univ p⟩
  eq_generateFrom := rfl

/-- `⟨U⟩` is open for `U` open. -/
theorem isOpen_basicOpen {U : Set H} (hU : IsOpen U) : IsOpen (basicOpen U) :=
  isTopologicalBasis.isOpen ⟨U, hU, rfl⟩

/-- For `G` closed, the points containing `G` form a closed set (its complement is `⟨Gᶜ⟩`). -/
theorem isClosed_setOf_mem {G : Set H} (hG : IsClosed G) :
    IsClosed {p : Wallman H | G ∈ p.val} := by
  have : {p : Wallman H | G ∈ p.val}ᶜ = basicOpen Gᶜ := by
    ext p
    rw [mem_compl_iff, mem_ofPred_eq, ← compl_compl G,
      ← notMem_basicOpen_iff hG.isOpen_compl, compl_compl, not_not]
  exact isOpen_compl_iff.1 (this ▸ isOpen_basicOpen hG.isOpen_compl)

/-- The Wallman extension is `T₁`. -/
instance instT1Space : T1Space (Wallman H) := by
  rw [t1Space_iff_exists_open]
  intro p q hpq
  have : ¬ p.val ⊆ q.val := fun h => hpq (Subtype.ext (p.property.eq_of_subset q.property h))
  obtain ⟨F, hFp, hFq⟩ := not_subset.1 this
  obtain ⟨G, hGq, hFG⟩ :=
    q.property.exists_disjoint_of_notMem (p.property.isClosed_of_mem F hFp) hFq
  have hG := q.property.isClosed_of_mem G hGq
  refine ⟨basicOpen Gᶜ, isOpen_basicOpen hG.isOpen_compl,
    ⟨F, hFp, subset_compl_iff_disjoint_right.2 (disjoint_iff_inter_eq_empty.2 hFG)⟩, ?_⟩
  rwa [notMem_basicOpen_iff hG.isOpen_compl, compl_compl]

/-- The Wallman extension of a totally countably normal space is regular. -/
theorem regularSpace (h : TotallyCountablyNormal H) : RegularSpace (Wallman H) := by
  refine .of_exists_mem_nhds_isClosed_subset fun p s hs => ?_
  obtain ⟨_, ⟨U, hU, rfl⟩, ⟨F, hFp, hFU⟩, hUs⟩ := isTopologicalBasis.mem_nhds_iff.1 hs
  obtain ⟨C, hC, hCp⟩ := p.property.exists_countable
  have hF' : F ∩ closure C ∈ p.val := p.property.inter_mem _ hFp _ hCp
  obtain ⟨V, hV, hFV, hVU⟩ := h C hC (F ∩ closure C)
    ((p.property.isClosed_of_mem F hFp).inter isClosed_closure) inter_subset_right U hU
    (inter_subset_left.trans hFU)
  refine ⟨{q | closure V ∈ q.val}, ?_, isClosed_setOf_mem isClosed_closure,
    fun q hq => hUs ⟨_, hq, hVU⟩⟩
  refine mem_of_superset ((isOpen_basicOpen hV).mem_nhds ⟨_, hF', hFV⟩) ?_
  rintro q ⟨G, hGq, hGV⟩
  exact q.property.mem_of_subset hGq isClosed_closure (hGV.trans subset_closure)

/-- For a countable set `C ⊆ H`, the points of the Wallman extension containing `closure C` form
a compact set. -/
theorem isCompact_setOf_closure_mem {C : Set H} (hC : C.Countable) :
    IsCompact {q : Wallman H | closure C ∈ q.val} := by
  refine isCompact_generateFrom rfl fun P hPB hcov => ?_
  by_contra hfin
  push Not at hfin
  set 𝒰 : Set (Set H) := {U | IsOpen U ∧ basicOpen U ∈ P} with h𝒰
  -- the closed sets `closure C` and `Uᶜ`, `U ∈ 𝒰`, have the finite intersection property
  have key : ∀ s ⊆ 𝒰, s.Finite → (closure C ∩ ⋂ U ∈ s, Uᶜ).Nonempty := by
    intro s hs hsf
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    refine hfin (basicOpen '' s) (image_subset_iff.2 fun U hU => (hs hU).2) (hsf.image _) ?_
    intro q hq
    by_contra hq'
    have hc : ∀ U ∈ s, Uᶜ ∈ q.val := fun U hU =>
      (notMem_basicOpen_iff (hs hU).1).1 fun h => hq' ⟨_, mem_image_of_mem _ hU, h⟩
    have := q.property.inter_mem _ hq _ (q.property.biInter_mem hsf hc)
    rw [hne] at this
    exact q.property.empty_notMem this
  -- Zorn: extend to a maximal family of nonempty closed sets closed under intersections
  set S : Set (Set (Set H)) :=
    {m | (∀ M ∈ m, IsClosed M ∧ M.Nonempty) ∧ ∀ M ∈ m, ∀ N ∈ m, M ∩ N ∈ m} with hS
  set x0 : Set (Set H) := {A | ∃ s ⊆ 𝒰, s.Finite ∧ A = closure C ∩ ⋂ U ∈ s, Uᶜ} with hx0
  have hx0S : x0 ∈ S := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨s, hs, hsf, rfl⟩
      exact ⟨isClosed_closure.inter (isClosed_biInter fun U hU => (hs hU).1.isClosed_compl),
        key s hs hsf⟩
    · rintro _ ⟨s, hs, hsf, rfl⟩ _ ⟨t, ht, htf, rfl⟩
      refine ⟨s ∪ t, union_subset hs ht, hsf.union htf, ?_⟩
      rw [biInter_union]
      ext x
      simp only [mem_inter_iff]
      tauto
  obtain ⟨m, hxm, hmax⟩ := zorn_subset_nonempty S (fun c hcS hc _ =>
    ⟨⋃₀ c, ⟨fun M ⟨_, hm, hM⟩ => (hcS hm).1 M hM,
      fun M ⟨m₁, hm₁, hM⟩ N ⟨m₂, hm₂, hN⟩ => by
        rcases hc.total hm₁ hm₂ with h | h
        · exact ⟨m₂, hm₂, (hcS hm₂).2 _ (h hM) _ hN⟩
        · exact ⟨m₁, hm₁, (hcS hm₁).2 _ hM _ (h hN)⟩⟩,
      fun _ hs => subset_sUnion_of_mem hs⟩) x0 hx0S
  have hm := hmax.prop
  have hCm : closure C ∈ m := hxm ⟨∅, empty_subset _, finite_empty, by simp⟩
  have hW : IsWallmanPoint H m :=
    { isClosed_of_mem := fun M hM => (hm.1 M hM).1
      empty_notMem := fun h => not_nonempty_empty (hm.1 ∅ h).2
      inter_mem := hm.2
      mem_of_forall_nonempty := by
        intro G hG hGm
        have hm' : {N | IsClosed N ∧ ∃ M ∈ m, G ∩ M ⊆ N} ∈ S :=
          ⟨fun N ⟨hN, M, hM, hGMN⟩ => ⟨hN, (hGm M hM).mono hGMN⟩,
            fun N₁ ⟨h₁, M₁, hM₁, s₁⟩ N₂ ⟨h₂, M₂, hM₂, s₂⟩ =>
              ⟨h₁.inter h₂, M₁ ∩ M₂, hm.2 _ hM₁ _ hM₂,
                fun y hy => ⟨s₁ ⟨hy.1, hy.2.1⟩, s₂ ⟨hy.1, hy.2.2⟩⟩⟩⟩
        exact hmax.2 hm' (fun M hM => ⟨(hm.1 M hM).1, M, hM, inter_subset_right⟩)
          ⟨hG, _, hCm, inter_subset_left⟩
      exists_countable := ⟨C, hC, hCm⟩ }
  obtain ⟨t, htP, hqt⟩ := hcov (show (⟨m, hW⟩ : Wallman H) ∈ _ from hCm)
  obtain ⟨U, hU, rfl⟩ := hPB htP
  have hUm : Uᶜ ∈ m := hW.mem_of_subset
    (hxm ⟨{U}, singleton_subset_iff.2 ⟨hU, htP⟩, finite_singleton _, rfl⟩)
    hU.isClosed_compl (inter_subset_right.trans (biInter_subset_of_mem rfl))
  exact (notMem_basicOpen_iff hU).2 hUm hqt

/-- The Wallman extension is countably compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace (Wallman H) := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_seq_clusterPt]
  intro x _
  choose C hC hCx using fun n => (x n).property.exists_countable
  have hK := isCompact_setOf_closure_mem (countable_iUnion hC)
  have hxK : ∀ n, x n ∈ {q : Wallman H | closure (⋃ n, C n) ∈ q.val} := fun n =>
    (x n).property.mem_of_subset (hCx n) isClosed_closure (closure_mono (subset_iUnion C n))
  obtain ⟨a, -, ha⟩ := hK.exists_clusterPt (f := map x atTop)
    (tendsto_principal.2 (Eventually.of_forall hxK))
  exact ⟨a, mem_univ a, ha⟩

/-- For `H` a `T₁` space and `x ∈ H`, the closed sets containing `x` form a Wallman point. -/
theorem isWallmanPoint_setOf_mem [T1Space H] (x : H) :
    IsWallmanPoint H {F | IsClosed F ∧ x ∈ F} where
  isClosed_of_mem _ hF := hF.1
  empty_notMem h := notMem_empty x h.2
  inter_mem _ hF _ hG := ⟨hF.1.inter hG.1, hF.2, hG.2⟩
  mem_of_forall_nonempty G hG h := by
    refine ⟨hG, ?_⟩
    obtain ⟨y, hyG, rfl⟩ := h {x} ⟨isClosed_singleton, rfl⟩
    exact hyG
  exists_countable := ⟨{x}, countable_singleton x, isClosed_closure, subset_closure rfl⟩

variable (H) in
/-- The canonical map `H → Wallman H`, `x ↦ {F closed | x ∈ F}`, for `H` a `T₁` space. -/
def embed [T1Space H] (x : H) : Wallman H := ⟨_, isWallmanPoint_setOf_mem x⟩

/-- The preimage of `⟨U⟩` under `embed` is `U`, for `U` open. -/
theorem embed_preimage_basicOpen [T1Space H] {U : Set H} :
    embed H ⁻¹' basicOpen U = U := by
  ext x
  exact ⟨fun ⟨_, ⟨_, hxF⟩, hFU⟩ => hFU hxF,
    fun hx => ⟨{x}, ⟨isClosed_singleton, rfl⟩, singleton_subset_iff.2 hx⟩⟩

/-- The canonical map `H → Wallman H` is continuous. -/
theorem continuous_embed [T1Space H] : Continuous (embed H) := by
  refine isTopologicalBasis.continuous_iff.2 ?_
  rintro _ ⟨U, hU, rfl⟩
  rwa [embed_preimage_basicOpen]

/-- The canonical map `H → Wallman H` is injective. -/
theorem embed_injective [T1Space H] : Function.Injective (embed H) := by
  intro x y hxy
  have : {x} ∈ (embed H y).val := hxy ▸ ⟨isClosed_singleton, rfl⟩
  exact this.2.symm

/-- The canonical map `H → Wallman H` has dense range. -/
theorem denseRange_embed [T1Space H] : DenseRange (embed H) := by
  refine isTopologicalBasis.dense_iff.2 ?_
  rintro _ ⟨U, hU, rfl⟩ ⟨p, F, hFp, hFU⟩
  obtain ⟨x, hx⟩ := p.property.nonempty_of_mem hFp
  exact ⟨embed H x, ⟨{x}, ⟨isClosed_singleton, rfl⟩, singleton_subset_iff.2 (hFU hx)⟩, x, rfl⟩

end Wallman

end TopologyByExample.BardylaOsipov

end

end _Consolidated_009
