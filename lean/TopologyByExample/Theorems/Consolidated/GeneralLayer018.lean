/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Measure.RegularityCompacts
public import Mathlib.Topology.Order.Completion
public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Theorems.BardylaOsipov.Plank
public import TopologyByExample.Theorems.BardylaOsipov.Wallman
public import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Consolidated.GeneralLayer034
public import TopologyByExample.Theorems.Consolidated.GeneralLayer035
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer018`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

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
  simpa only [inv_mul_cancel, one_mul, mul_assoc, mul_inv_cancel, mul_one] using this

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
  exact ⟨fun a => by simpa only [not_le] using exists_not_le a⟩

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
    | top => simp only [mem_Iic, top_le_iff, WithTop.coe_ne_top, mem_Iio, not_top_lt]
    | coe s => simp only [mem_Iic, WithTop.coe_le_coe, mem_Iio, WithTop.coe_lt_coe, lt_succ_iff]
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
  have : B ξ = ⋂ β, (fun x : X => x.val β) ⁻¹' Iic (ξ : T) := by ext; simp only [B, mem_ofPred_eq,
      mem_iInter, mem_preimage, mem_Iic]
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
      simp only [h, WithTop.coe_le_coe.2 hδ, inf_of_le_left, y]
  · refine Eventually.of_forall fun δ => ?_
    simp only [A, mem_compl_iff, mem_ofPred_eq, y]
    exact ne_top_of_le_ne_top WithTop.coe_ne_top (min_le_right _ _)

/-- The complement of `B ξ` is dense. -/
theorem dense_compl_B (ξ : OmegaOne) : Dense (B ξ)ᶜ := by
  intro x
  let z : L → X := fun β₀ => ⟨fun β => if β < β₀ then x.val β else ⊤, by
    intro β β' h
    by_cases h' : β' < β₀
    · simp only [h.trans_lt h', ↓reduceIte, h', x.property h]
    · simp only [h', ↓reduceIte, le_top]⟩
  refine mem_closure_of_tendsto (f := z) (b := atTop) (tendsto_X fun β => ?_) ?_
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop β] with β₀ hβ₀
    simp only [hβ₀, ↓reduceIte, z]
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
    refine ⟨fun h => ?_, fun h γ => by simp only [h, le_top]⟩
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
    simp only [mem_ofPred_eq, hx, WithTop.coe_lt_top]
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
  have hinter : ⋂ β, E β = B ξ := by ext x; simp only [mem_iInter, mem_ofPred_eq, B, E]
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
    simpa only [sub_self, abs_zero] using rad_pos j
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
  simp only [shift, atom, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same]

private theorem shift_other (a : K →₀ ℤ) {x y : K} (h : x ≠ y) :
    shift a x y = a y := by
  classical
  simp only [shift, atom, Finsupp.coe_add, Pi.add_apply, ne_eq, h, not_false_eq_true,
      Finsupp.single_eq_of_ne', add_zero]

private theorem le_shift (a : K →₀ ℤ) (x y : K) : a y ≤ shift a x y := by
  rcases eq_or_ne x y with rfl | h
  · simp only [shift_same, le_add_iff_nonneg_right, zero_le_one]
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
      exact Eventually.of_forall fun t => Or.inl ⟨t, by simp only [shift, zero_add]⟩
    · have hax : a x < 0 := by
        have h := congrArg (fun b : K →₀ ℤ => b x) hz
        change atom z x = shift a x x at h
        classical
        simp only [atom, ne_eq, hzx, not_false_eq_true, Finsupp.single_eq_of_ne', shift_same] at h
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
