/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Order.Extension.Well
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.OrderIsoNat
import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.SeparationQuotient.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactification.OnePoint.Sphere
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Order.Completion
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Order.WithTop
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UniformSpace.Real
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Consolidated.GeneralPart02
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.GeneralPart04
public import TopologyByExample.Theorems.Consolidated.Sapirovskii
import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle06
public import TopologyByExample.Theorems.Separation

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart08`

Consolidated from 22 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: RFactorizable/Reflection.lean
section _Consolidated_001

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
end _Consolidated_001

-- Source: RealPowerDiagonal.lean
section _Consolidated_002

/-!
# A diagonal obstruction for continuous images in an uncountable real power

In a first-countable space, each point has a neighbourhood on which uncountably many
coordinates of a continuous map are bounded above. In a countable family of spaces of
weight at most ℵ₁, we can assign a distinct such coordinate to each basic neighbourhood
of this kind. A function exceeding the assigned bounds misses all the images.

The choice of distinct coordinates adapts the indexing argument from
`TbeOp2572.exists_injective_mem`, written by Claude under the direction of Lucas Wiman.

Codex (OpenAI's AI model) wrote the present formalization under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Cardinal Function Filter Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.RealPowerDiagonal

/-- Coordinates on which the values of `f` on `U` have an upper bound. -/
def boundedCoords {I X : Type} (f : X → I → ℝ) (U : Set X) : Set I :=
  {i | ∃ b : ℝ, ∀ x ∈ U, f x i < b}

/-- A countable collection of neighbourhoods that bounds each coordinate somewhere contains
a neighbourhood with uncountably many bounded coordinates. -/
theorem local_of_sequence {I X : Type} (hI : #I = ℵ₁) (f : X → I → ℝ) (U : ℕ → Set X)
    (hcoord : ∀ i, ∃ n, i ∈ boundedCoords f (U n)) :
    ∃ k, ℵ₁ ≤ #(boundedCoords f (U k)) := by
  choose n hn using hcoord
  obtain ⟨k, hk⟩ := infinite_pigeonhole_card_lt n (by rw [mk_nat, hI]; simp)
    (by rw [hI]; exact aleph0_lt_aleph_one.le)
  refine ⟨k, aleph_one_le_iff.mpr (?_ : ℵ₀ < _)⟩
  rw [mk_nat] at hk
  exact hk.trans_le (mk_le_mk_of_subset fun i hi ↦ (show n i = k from hi) ▸ hn i)

/-- If the image of each piece is bounded on uncountably many coordinates and the
pieces cover the domains, assign distinct coordinates to the pieces and miss all images. -/
theorem misses_of_local {I : Type} (hI : #I = ℵ₁) (X : ℕ → Type)
    (B : ∀ n, Set (Set (X n))) (hcard : ∀ n, #(B n) ≤ ℵ₁)
    (f : ∀ n, X n → I → ℝ)
    (hloc : ∀ n x, ∃ U ∈ B n, x ∈ U ∧ ℵ₁ ≤ #(boundedCoords (f n) U)) :
    ∃ g : I → ℝ, ∀ n x, f n x ≠ g := by
  classical
  let R := (n : ℕ) × {U : B n // ℵ₁ ≤ #(boundedCoords (f n) U.val)}
  have hr : #R ≤ ℵ₁ := by
    calc
      #R = Cardinal.sum _ := mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ (ℵ₁ : Cardinal.{0})) :=
        sum_le_sum _ _ fun n ↦ (mk_le_of_injective Subtype.val_injective).trans (hcard n)
      _ = ℵ₁ := by simp [sum_const]
  let opts (r : R) := boundedCoords (f r.1) r.2.val.val
  obtain ⟨e⟩ : Nonempty (R ↪ NovakRecursion.Index ℵ₁) := by
    rw [← Cardinal.le_def, mk_ord_toType]
    exact hr
  let C : NovakRecursion.Index ℵ₁ → Set I := fun a ↦
    if h : ∃ r, e r = a then opts h.choose else univ
  have he (r : R) : C (e r) = opts r := by
    have h : ∃ s, e s = e r := ⟨r, rfl⟩
    simp only [C, dite_eq_left h, e.injective h.choose_spec]
  have hc a : ℵ₁ ≤ #(C a) := by
    by_cases h : ∃ r, e r = a
    · rw [← h.choose_spec, he]
      exact h.choose.2.property
    · simp [C, h, hI]
  let j := NovakRecursion.points ℵ₁ aleph0_lt_aleph_one.le id C hc ∘ e
  have hj : Injective j := (NovakRecursion.points_injective _ _ _ _ _).comp e.injective
  have hbound (r : R) : j r ∈ opts r := he r ▸
    (NovakRecursion.points_spec ℵ₁ aleph0_lt_aleph_one.le id C hc (e r)).1
  choose b hb using hbound
  refine ⟨Function.extend j b 0, ?_⟩
  intro n x h
  obtain ⟨U, hU, hx, hlarge⟩ := hloc n x
  let r : R := ⟨n, ⟨⟨U, hU⟩, hlarge⟩⟩
  have hlt := hb r x hx
  change f n x (j r) < b r at hlt
  rw [h, hj.extend_apply] at hlt
  exact hlt.false

/-- Continuous maps from a countable family of first-countable spaces of weight at most
ℵ₁ cannot jointly cover the product of ℵ₁ real lines. -/
theorem misses_point {I : Type} (hI : #I = ℵ₁) (X : ℕ → Type)
    [∀ n, TopologicalSpace (X n)] [∀ n, FirstCountableTopology (X n)]
    (small : ∀ n, ∃ B : Set (Set (X n)), IsTopologicalBasis B ∧ #B ≤ ℵ₁)
    (f : ∀ n, X n → I → ℝ) (hf : ∀ n, Continuous (f n)) :
    ∃ g : I → ℝ, ∀ n x, f n x ≠ g := by
  choose B hB hcard using small
  apply misses_of_local hI X B hcard f
  intro n x
  obtain ⟨s, hs⟩ := (𝓝 x).exists_antitone_basis
  choose U hUB hxU hUs using fun k ↦ (hB n).mem_nhds_iff.mp (hs.mem k)
  have hcoord (i : I) : ∃ k, i ∈ boundedCoords (f n) (U k) := by
    have ho := isOpen_lt ((continuous_apply i).comp (hf n)) (continuous_const (y := f n x i + 1))
    have hx : f n x i < f n x i + 1 := by linarith
    obtain ⟨k, -, hk⟩ := hs.toHasBasis.mem_iff.mp (ho.mem_nhds hx)
    exact ⟨k, _, fun y hy ↦ hk (hUs k hy)⟩
  obtain ⟨k, hk⟩ := local_of_sequence hI (f n) U hcoord
  exact ⟨U k, hUB k, hxU k, hk⟩

end TopologyByExample.OpenProblems.Solutions.RealPowerDiagonal

end
end _Consolidated_002

-- Source: SakaiOrdStages.lean
section _Consolidated_003

/-!
# Compact ordinal stages of Sakai's space

The stage of height `α` compactifies the real coordinate and truncates the ordinal
coordinate at `α`. The linking maps at a sequence of heights with supremum `α`
jointly distinguish all the points at stage `α`.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinalStages

open SakaiOrdinal (X)

/-- A compact stage of the construction. -/
abbrev P (α : OmegaOne) := OnePoint ℝ × Set.Iic α

instance compactSpace_P (α : OmegaOne) : CompactSpace (P α) := by
  have : CompactSpace (Set.Iic α) := isCompact_iff_compactSpace.mp (OmegaOne.isCompact_Iic α)
  infer_instance

instance secondCountableTopology_P (α : OmegaOne) : SecondCountableTopology (P α) := by
  have : Countable (Set.Iic α) := (OmegaOne.countable_Iic α).to_subtype
  have : SecondCountableTopology (OnePoint ℝ) :=
    (onePointEquivSphereOfFinrankEq (ι := Fin 2) (V := ℝ) (by simp)).isEmbedding
      |>.secondCountableTopology
  infer_instance

variable {φ : ℝ → OmegaOne}

/-- Truncate the ordinal coordinate at `α`. -/
noncomputable def trunc (α : OmegaOne) (p : X φ) : P α :=
  ((p.val.1 : OnePoint ℝ), ⟨min p.val.2 α, show min p.val.2 α ≤ α from min_le_right _ _⟩)

/-- The map between two stages which truncates the ordinal coordinate at `β`. -/
noncomputable def link (β α : OmegaOne) (p : P α) : P β :=
  (p.1, ⟨min p.2.val β, show min p.2.val β ≤ β from min_le_right _ _⟩)

theorem continuous_trunc (α : OmegaOne) : Continuous (trunc (φ := φ) α) :=
  (OnePoint.continuous_coe.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
    (((continuous_snd.comp continuous_subtypeVal).min continuous_const).subtype_mk _)

theorem continuous_link (β α : OmegaOne) : Continuous (link β α) :=
  continuous_fst.prodMk
    (((continuous_subtypeVal.comp continuous_snd).min continuous_const).subtype_mk _)

theorem link_trunc {β α : OmegaOne} (hβα : β ≤ α) (p : X φ) :
    link β α (trunc α p) = trunc β p := by
  exact Prod.ext rfl (Subtype.ext (by simp [link, trunc, min_assoc, min_eq_right hβα]))

theorem link_comp_trunc {β α : OmegaOne} (hβα : β ≤ α) :
    link β α ∘ trunc (φ := φ) α = trunc β := funext (link_trunc hβα)

theorem link_link {γ β : OmegaOne} (hγβ : γ ≤ β) (α : OmegaOne) (p : P α) :
    link γ β (link β α p) = link γ α p := by
  exact Prod.ext rfl (Subtype.ext (by simp [link, min_assoc, min_eq_right hγβ]))

/-- Include the whole variable-height space in a common ambient space. -/
def ambient (p : X φ) : OnePoint ℝ × OmegaOne := ((p.val.1 : OnePoint ℝ), p.val.2)

theorem isEmbedding_ambient : IsEmbedding (ambient (φ := φ)) :=
  (OnePoint.isOpenEmbedding_coe.isEmbedding.prodMap IsEmbedding.id).comp IsEmbedding.subtypeVal

/-- Include a stage in the common ambient space. -/
def stageIncl (α : OmegaOne) (p : P α) : OnePoint ℝ × OmegaOne := (p.1, p.2.val)

theorem isEmbedding_stageIncl (α : OmegaOne) : IsEmbedding (stageIncl α) :=
  IsEmbedding.id.prodMap IsEmbedding.subtypeVal

theorem stageIncl_trunc {α : OmegaOne} {p : X φ} (h : p.val.2 ≤ α) :
    stageIncl α (trunc α p) = ambient p := by
  exact Prod.ext rfl (min_eq_left h)

theorem link_succ_refines (β : ℕ → OmegaOne) (hβ : Monotone β) (α : OmegaOne)
    (n : ℕ) (x y : P α) (h : link (β (n + 1)) α x = link (β (n + 1)) α y) :
    link (β n) α x = link (β n) α y := by
  simpa only [link_link (hβ (Nat.le_succ n))] using congrArg (link (β n) (β (n + 1))) h

/-- All the linking maps taken together distinguish points at their supremum stage. -/
theorem links_separate (β : ℕ → OmegaOne) {α : OmegaOne} (hα : α = ⨆ n, β n)
    (x y : P α) (h : ∀ n, link (β n) α x = link (β n) α y) : x = y := by
  have hmin (n : ℕ) : min x.2.val (β n) = min y.2.val (β n) :=
    congrArg (fun p : P (β n) => p.2.val) (h n)
  have le_of_eq (u v : Set.Iic α)
      (he : ∀ n, min u.val (β n) = min v.val (β n)) : u.val ≤ v.val := by
    by_contra! hvu
    have hβv (n : ℕ) : β n ≤ v.val := by
      by_contra! hvβ
      exact (not_lt_of_ge (min_le_left v.val (β n))) (he n ▸ lt_min hvu hvβ)
    have hav : α ≤ v.val := hα.le.trans (ciSup_le hβv)
    exact (not_lt_of_ge (u.property.trans hav)) hvu
  exact Prod.ext (congrArg (fun p : P (β 0) => p.1) (h 0))
    (Subtype.ext (le_antisymm (le_of_eq _ _ hmin) (le_of_eq _ _ fun n => (hmin n).symm)))

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinalStages

end
end _Consolidated_003

-- Source: DiscreteSelection/PerfectTree.lean
section _Consolidated_004

/-!
# A non-scattered compact Hausdorff space maps onto the square

Inside a nonempty perfect set, split each closed perfect piece into two disjoint nonempty
perfect subsets. The closed sets collecting each bit at each depth form a countable dyadic
system. The dyadic mapping theorem yields a continuous map onto the Hilbert cube.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.DiscreteSelection

/-- The classical square-image characterization, in the direction needed for the game. -/
theorem exists_square_of_not_scattered {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hX : ¬ScatteredSpace X) :
    ∃ p : X → unitInterval × unitInterval, Continuous p ∧ Surjective p := by
  classical
  rw [scatteredSpace_iff] at hX
  push Not at hX
  obtain ⟨S, hS, hne⟩ := hX
  let Cell := {s : Set X // Perfect s ∧ s.Nonempty}
  let root : Cell := ⟨closure S, hS.perfect_closure, hne.mono subset_closure⟩
  have branch (s : Cell) : ∃ l r : Cell,
      l.val ⊆ s.val ∧ r.val ⊆ s.val ∧ Disjoint l.val r.val := by
    obtain ⟨l, r, ⟨hl, hln, hls⟩, ⟨hr, hrn, hrs⟩, hd⟩ := s.property.1.splitting s.property.2
    exact ⟨⟨l, hl, hln⟩, ⟨r, hr, hrn⟩, hls, hrs, hd⟩
  choose L R hL hR hd using branch
  let child (s : Cell) (b : Bool) := if b then R s else L s
  let A : ℕ → Cell → Bool → Set X := Nat.rec (fun s b ↦ (child s b).val)
    (fun _ prev s b ↦ prev (L s) b ∪ prev (R s) b)
  have closed (n : ℕ) (s : Cell) (b : Bool) : IsClosed (A n s b) := by
    induction n generalizing s with
    | zero => exact (child s b).property.1.isClosed
    | succ n ih => exact (ih (L s)).union (ih (R s))
  have sub (n : ℕ) (s : Cell) (b : Bool) : A n s b ⊆ s.val := by
    induction n generalizing s with
    | zero => cases b <;> first | exact hL s | exact hR s
    | succ n ih => exact union_subset ((ih _).trans (hL s)) ((ih _).trans (hR s))
  have dis (n : ℕ) (s : Cell) : Disjoint (A n s false) (A n s true) := by
    induction n generalizing s with
    | zero => exact hd s
    | succ n ih =>
      refine disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨ih _, ?_⟩,
        disjoint_union_right.mpr ⟨?_, ih _⟩⟩
      · exact (hd s).mono (sub _ _ _) (sub _ _ _)
      · exact (hd s).symm.mono (sub _ _ _) (sub _ _ _)
  have realize (b : ℕ → Bool) : ∃ x, ∀ n, x ∈ A n root (b n) := by
    let p : ℕ → Cell := Nat.rec root (fun n s ↦ child s (b n))
    have dec (n : ℕ) : (p (n + 1)).val ⊆ (p n).val := by
      cases hb : b n
      · simpa [p, child, hb] using hL (p n)
      · simpa [p, child, hb] using hR (p n)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ (p n).val) dec (fun n ↦ (p n).property.2) (p 0).property.1.isClosed.isCompact
      (fun n ↦ (p n).property.1.isClosed)
    have aux (k n : ℕ) : x ∈ A k (p n) (b (n + k)) := by
      induction k generalizing n with
      | zero => exact mem_iInter.mp hx (n + 1)
      | succ k ih =>
        have hh := ih (n + 1)
        rw [show n + 1 + k = n + (k + 1) by omega] at hh
        cases hb : b n
        · exact Or.inl (by simpa [p, child, hb] using hh)
        · exact Or.inr (by simpa [p, child, hb] using hh)
    exact ⟨x, fun n ↦ by simpa [p] using aux n 0⟩
  have system : Sapirovskii.IsDyadicSystem (fun n ↦ A n root false) (fun n ↦ A n root true) := by
    refine ⟨fun n ↦ closed _ _ _, fun n ↦ closed _ _ _, fun n ↦ dis _ _, fun F G h ↦ ?_⟩
    obtain ⟨x, hx⟩ := realize (fun n ↦ decide (n ∈ G))
    refine ⟨x, mem_iInter₂.mpr (fun n hn ↦ ?_), mem_iInter₂.mpr (fun n hn ↦ ?_)⟩
    · simpa [Finset.disjoint_left.mp h hn] using hx n
    · simpa [hn] using hx n
  obtain ⟨g, hg, hs⟩ := system.exists_continuous_surjective_cube
  refine ⟨fun x ↦ (g x 0, g x 1),
    ((continuous_apply 0).comp hg).prodMk ((continuous_apply 1).comp hg), fun ⟨a, b⟩ ↦ ?_⟩
  obtain ⟨x, hx⟩ := hs (fun i ↦ if i = 0 then a else b)
  exact ⟨x, by simp [hx]⟩

end TopologyByExample.OpenProblems.Solutions.DiscreteSelection

end
end _Consolidated_004

-- Source: SeparateContinuity/GroupContinuity.lean
section _Consolidated_005

/-!
# Continuity of the operations in `Δ`-nonmeager groups

Let `G` be a group with a topology in which left and right translations are continuous (a
semitopological group, `SeparatelyContinuousMul G`). If `G` is `Δ`-nonmeager as a space, the
operations of `G` are much better behaved than separate continuity alone suggests.

## Main results

* `exists_mul_inv_mem_closure`: for every open `U ∋ 1` there is an open `W ∋ 1` such that
  `y * x⁻¹ ∈ closure (U * V)` for all `x, y ∈ W` and every open `V ∋ 1`. This is the density
  form of Reznichenko's Proposition 26.
* `isTopologicalGroup_of_deltaNonmeager_of_continuousMul`: a regular `Δ`-nonmeager group with
  jointly continuous multiplication (a paratopological group) is a topological group.
* `isTopologicalGroup_of_deltaNonmeager`: a regular `Δ`-nonmeager semitopological group is a
  topological group, provided that every nonempty open `A` contains a nonempty open `A'` with
  `V * A' ⊆ A` for some open `V ∋ 1`.

The last hypothesis is a weak form of continuity of multiplication.

## Implementation notes

The proofs work with preimages under translations (for instance `(· * x⁻¹) ⁻¹' U` in place of
`U * {x}`), which keeps the pointwise set arithmetic to a minimum.

## References

* E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math. Bull. 77 (2022) 199–203
  (arXiv:2106.01803), Theorem 1: `Δ`-Baire paratopological groups are topological groups. Our
  `isTopologicalGroup_of_deltaNonmeager_of_continuousMul` is a variant of it for the density form
  of the definition, using regularity.
* E. Reznichenko, *Continuity in right semitopological groups*, arXiv:2205.06316v5 (published
  in Topology Appl. 351 (2024)), Proposition 26 and Theorem 10 with Lemmas 5 and 6; the numbering
  is that of the arXiv version, which was read in part (Sections 6 to 8); the published version
  was not read. The proof of `isTopologicalGroup_of_deltaNonmeager` is a reconstruction of that
  argument, written for this file, in the two-sided semitopological setting and with the
  hypothesis on open sets above in place of feeble continuity of multiplication.
* E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
  in separable semitopological groups*, arXiv:2611.04891v2 (2026), preprint, which cites this
  result as its Theorem 1.3, from W. B. Moors, Topology Appl. 230 (2017) (not read), and from
  Theorem 7.8 of the published version of the paper above.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Pointwise

namespace TopologyByExample.SeparateContinuity

variable {G : Type*} [Group G] [TopologicalSpace G]

section Semitopological

variable [SeparatelyContinuousMul G]

/-- In a `Δ`-nonmeager semitopological group, for every open `U ∋ 1` there is a nonempty open
`W₀` such that `y * x⁻¹ ∈ closure (U * V)` for all `x, y ∈ W₀` and every open `V ∋ 1`. -/
theorem exists_open_nonempty_mul_inv_mem_closure (hG : DeltaNonmeager G) {U : Set G}
    (hU : IsOpen U) (h1 : (1 : G) ∈ U) : ∃ W₀ : Set G, IsOpen W₀ ∧ W₀.Nonempty ∧
      ∀ x ∈ W₀, ∀ y ∈ W₀, ∀ V : Set G, IsOpen V → (1 : G) ∈ V →
        y * x⁻¹ ∈ closure (U * V) := by
  obtain ⟨W₀, hW₀o, hW₀ne, hW₀⟩ := hG (fun x => (· * x⁻¹) ⁻¹' U) fun x =>
    ((continuous_mul_const x⁻¹).isOpen_preimage U hU).mem_nhds (by simpa using h1)
  refine ⟨W₀, hW₀o, hW₀ne, fun x hx y hy V hV h1V => ?_⟩
  have hy' : y ∈ closure ((· * x⁻¹) ⁻¹' (U * V)) := by
    rw [mem_closure_iff]
    intro B hB hyB
    obtain ⟨a, ⟨haV, -⟩, b, ⟨hbB, -⟩, hab⟩ := hW₀ ((· * x⁻¹) ⁻¹' V ∩ W₀) (B ∩ W₀)
      (((continuous_mul_const x⁻¹).isOpen_preimage V hV).inter hW₀o) (hB.inter hW₀o)
      ⟨x, by simpa using h1V, hx⟩ ⟨y, hyB, hy⟩ inter_subset_right inter_subset_right
    refine ⟨b, hbB, ?_⟩
    have hb : b * x⁻¹ = (b * a⁻¹) * (a * x⁻¹) := by group
    change b * x⁻¹ ∈ U * V
    rw [hb]
    exact mul_mem_mul hab haV
  exact (continuous_mul_const x⁻¹).closure_preimage_subset (U * V) hy'

/-- **Reznichenko, Proposition 26 (density form).** In a `Δ`-nonmeager semitopological group,
for every open `U ∋ 1` there is an open `W ∋ 1` such that `y * x⁻¹ ∈ closure (U * V)` for all
`x, y ∈ W` and every open `V ∋ 1`. -/
theorem exists_mul_inv_mem_closure (hG : DeltaNonmeager G) {U : Set G} (hU : IsOpen U)
    (h1 : (1 : G) ∈ U) : ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧
      ∀ x ∈ W, ∀ y ∈ W, ∀ V : Set G, IsOpen V → (1 : G) ∈ V → y * x⁻¹ ∈ closure (U * V) := by
  obtain ⟨W₀, hW₀o, ⟨g, hg⟩, hW₀⟩ := exists_open_nonempty_mul_inv_mem_closure hG hU h1
  refine ⟨(· * g) ⁻¹' W₀, (continuous_mul_const g).isOpen_preimage _ hW₀o,
    by simpa using hg, fun x hx y hy V hV h1V => ?_⟩
  have h := hW₀ (x * g) hx (y * g) hy V hV h1V
  rwa [show y * g * (x * g)⁻¹ = y * x⁻¹ by group] at h

/-- A semitopological group in which multiplication is continuous at `(1, 1)` and inversion is
continuous at `1` is a topological group. -/
theorem isTopologicalGroup_of_tendsto
    (hmul : Tendsto (Function.uncurry ((· * ·) : G → G → G)) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1))
    (hinv : Tendsto (fun x : G => x⁻¹) (𝓝 1) (𝓝 1)) : IsTopologicalGroup G :=
  IsTopologicalGroup.of_nhds_one hmul hinv
    (fun x₀ => by simpa using ((Homeomorph.mulLeft x₀).map_nhds_eq 1).symm)
    (fun x₀ => by simpa using (IsTopologicalGroup.continuous_conj x₀).tendsto 1)

end Semitopological

section Paratopological

variable [ContinuousMul G]

/-- **Regular `Δ`-nonmeager paratopological groups are topological groups** (a variant of
Reznichenko, *Continuity of the inverse*, Theorem 1). -/
theorem isTopologicalGroup_of_deltaNonmeager_of_continuousMul [RegularSpace G]
    (hG : DeltaNonmeager G) : IsTopologicalGroup G := by
  refine isTopologicalGroup_of_tendsto ?_ (tendsto_def.2 fun O hO => ?_)
  · rw [← nhds_prod_eq]
    simpa [Function.uncurry_def] using (continuous_mul.tendsto ((1 : G), (1 : G)))
  obtain ⟨C, hC, hCc, hCO⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨U, hUo, h1U, hUU⟩ := exists_open_nhds_one_mul_subset hC
  obtain ⟨W, hWo, h1W, hW⟩ := exists_mul_inv_mem_closure hG hUo h1U
  refine mem_of_superset (hWo.mem_nhds h1W) fun x hx => hCO ?_
  have h := hW x hx 1 h1W U hUo h1U
  rw [one_mul] at h
  exact closure_minimal hUU hCc h

end Paratopological

section Semitopological

variable [SeparatelyContinuousMul G]

omit [SeparatelyContinuousMul G] in
/-- Under the hypothesis `hL` of `isTopologicalGroup_of_deltaNonmeager`, every nonempty open set
`S` contains `Q * Q * {q}` for some point `q` and some open `Q ∋ 1`. -/
theorem exists_mul_mul_mem_of_hL
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A)
    {S : Set G} (hS : IsOpen S) (hne : S.Nonempty) :
    ∃ q : G, ∃ Q : Set G, IsOpen Q ∧ (1 : G) ∈ Q ∧ ∀ a ∈ Q, ∀ b ∈ Q, a * b * q ∈ S := by
  obtain ⟨A₁, V₁, hA₁, hA₁ne, -, hV₁, h1V₁, hV₁A₁⟩ := hL S hS hne
  obtain ⟨A₂, V₂, -, ⟨q, hq⟩, -, hV₂, h1V₂, hV₂A₂⟩ := hL A₁ hA₁ hA₁ne
  refine ⟨q, V₁ ∩ V₂, hV₁.inter hV₂, ⟨h1V₁, h1V₂⟩, fun a ha b hb => ?_⟩
  rw [mul_assoc]
  exact hV₁A₁ (mul_mem_mul ha.1 (hV₂A₂ (mul_mem_mul hb.2 hq)))

/-- Under the hypotheses of `isTopologicalGroup_of_deltaNonmeager`, inversion is feebly
continuous: every nonempty open set `S` contains the inverses of all points of some nonempty
open set `T`. -/
theorem exists_inv_mem_of_hL [RegularSpace G] (hG : DeltaNonmeager G)
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A)
    {S : Set G} (hS : IsOpen S) (hne : S.Nonempty) :
    ∃ T : Set G, IsOpen T ∧ T.Nonempty ∧ ∀ t ∈ T, t⁻¹ ∈ S := by
  obtain ⟨S', hS'o, hS'ne, hS'S⟩ := exists_open_nonempty_closure_subset hS hne
  obtain ⟨q, Q, hQo, h1Q, hQ⟩ := exists_mul_mul_mem_of_hL hL hS'o hS'ne
  obtain ⟨W, hWo, h1W, hW⟩ := exists_mul_inv_mem_closure hG hQo h1Q
  refine ⟨(q * ·) ⁻¹' W, (continuous_const_mul q).isOpen_preimage _ hWo,
    ⟨q⁻¹, by simpa using h1W⟩, fun t ht => hS'S ?_⟩
  have h := hW (q * t) ht 1 h1W Q hQo h1Q
  rw [one_mul] at h
  have h2 : (q * t)⁻¹ * q ∈ closure ((· * q) '' (Q * Q)) :=
    image_closure_subset_closure_image (continuous_mul_const q) (mem_image_of_mem _ h)
  rw [show t⁻¹ = (q * t)⁻¹ * q by group]
  refine closure_mono ?_ h2
  rintro _ ⟨_, ⟨a, ha, b, hb, rfl⟩, rfl⟩
  exact hQ a ha b hb

/-- Under the hypotheses of `isTopologicalGroup_of_deltaNonmeager`, for every set `U` the
interior of the set of points lying in `closure (U * V)` for every open `V ∋ 1` is contained in
`closure U`. -/
theorem interior_subset_closure_of_hL [RegularSpace G] (hG : DeltaNonmeager G)
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A) (U : Set G) :
    interior {g : G | ∀ V : Set G, IsOpen V → (1 : G) ∈ V → g ∈ closure (U * V)} ⊆
      closure U := by
  by_contra hsub
  obtain ⟨g₀, hg₀, hg₀U⟩ := not_subset.1 hsub
  obtain ⟨q, Q, hQo, h1Q, hQ⟩ := exists_mul_mul_mem_of_hL hL
    (isOpen_interior.inter isClosed_closure.isOpen_compl) ⟨g₀, hg₀, hg₀U⟩
  obtain ⟨T, hTo, ⟨p, hp⟩, hT⟩ := exists_inv_mem_of_hL hG hL
    ((continuous_mul_const q⁻¹).isOpen_preimage Q hQo) ⟨q, by simpa using h1Q⟩
  -- the point `p⁻¹` lies in the set `S` produced above
  have hgS := hQ (p⁻¹ * q⁻¹) (hT p hp) 1 h1Q
  rw [mul_one, inv_mul_cancel_right] at hgS
  have hcl : ∀ V : Set G, IsOpen V → (1 : G) ∈ V → p⁻¹ ∈ closure (U * V) :=
    interior_subset hgS.1
  have hcl' := hcl ((· * p) ⁻¹' T) ((continuous_mul_const p).isOpen_preimage T hTo)
    (by simpa using hp)
  rw [mem_closure_iff] at hcl'
  obtain ⟨z, hzN, u, hu, v, hv, rfl⟩ := hcl' ((· * p) ⁻¹' Q)
    ((continuous_mul_const p).isOpen_preimage Q hQo) (by simpa using h1Q)
  have h := hQ (u * v * p) hzN ((v * p)⁻¹ * q⁻¹) (hT (v * p) hv)
  rw [show u * v * p * ((v * p)⁻¹ * q⁻¹) * q = u by group] at h
  exact h.2 (subset_closure hu)

/-- Under the hypotheses of `isTopologicalGroup_of_deltaNonmeager`, every neighbourhood `O` of
`1` contains `y * x⁻¹` for all `x, y` in some open `W ∋ 1`. -/
theorem exists_mul_inv_mem_of_hL [RegularSpace G] (hG : DeltaNonmeager G)
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A)
    {O : Set G} (hO : O ∈ 𝓝 (1 : G)) :
    ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧ ∀ x ∈ W, ∀ y ∈ W, y * x⁻¹ ∈ O := by
  obtain ⟨C, hC, hCc, hCO⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨W, hWo, h1W, hW⟩ :=
    exists_mul_inv_mem_closure hG isOpen_interior (mem_interior_iff_mem_nhds.2 hC)
  have hD : (⋃ x ∈ W, (· * x) ⁻¹' W) ⊆ interior {g : G | ∀ V : Set G, IsOpen V →
      (1 : G) ∈ V → g ∈ closure (interior C * V)} := by
    refine interior_maximal (fun z hz => ?_)
      (isOpen_biUnion fun x _ => (continuous_mul_const x).isOpen_preimage W hWo)
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 hz
    simp only [mem_ofPred_eq]
    intro V hV h1V
    have h := hW x hx (z * x) hzx V hV h1V
    rwa [mul_inv_cancel_right] at h
  refine ⟨W, hWo, h1W, fun x hx y hy => hCO ?_⟩
  have hyx : y * x⁻¹ ∈ ⋃ x ∈ W, (· * x) ⁻¹' W := mem_biUnion hx (by simpa using hy)
  exact closure_minimal interior_subset hCc (interior_subset_closure_of_hL hG hL _ (hD hyx))

/-- **Reznichenko, Theorem 10 (semitopological form).** A regular `Δ`-nonmeager semitopological
group is a topological group, provided that every nonempty open set `A` contains a nonempty open
set `A'` with `V * A' ⊆ A` for some open `V ∋ 1`. -/
theorem isTopologicalGroup_of_deltaNonmeager [RegularSpace G] (hG : DeltaNonmeager G)
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A) : IsTopologicalGroup G := by
  refine isTopologicalGroup_of_tendsto (tendsto_def.2 fun O hO => ?_)
    (tendsto_def.2 fun O hO => ?_)
  · obtain ⟨W, hWo, h1W, hW⟩ := exists_mul_inv_mem_of_hL hG hL hO
    obtain ⟨W₂, hW₂o, h1W₂, hW₂⟩ := exists_mul_inv_mem_of_hL hG hL (hWo.mem_nhds h1W)
    have hN : W ∩ W₂ ∈ 𝓝 (1 : G) := inter_mem (hWo.mem_nhds h1W) (hW₂o.mem_nhds h1W₂)
    refine mem_of_superset (prod_mem_prod hN hN) ?_
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    have hb' : b⁻¹ ∈ W := by simpa using hW₂ b hb.2 1 h1W₂
    simpa using hW b⁻¹ hb' a ha.1
  · obtain ⟨W, hWo, h1W, hW⟩ := exists_mul_inv_mem_of_hL hG hL hO
    exact mem_of_superset (hWo.mem_nhds h1W) fun x hx => by simpa using hW x hx 1 h1W

end Semitopological

end TopologyByExample.SeparateContinuity

end
end _Consolidated_005

-- Source: SeparateContinuity/ProductDeltaNonmeager.lean
section _Consolidated_006

/-!
# Products of complete metric spaces are `Δ`-nonmeager

We show that the product `∀ i, M i` of an arbitrary family of nonempty complete (pseudo)metric
spaces, with the product topology, is `Δ`-nonmeager (`deltaNonmeager_pi`). In particular every
power `I → ℝ` of the real line and every power `I → ℤ` of the discrete space of integers is
`Δ`-nonmeager, for an index set `I` of any cardinality.

The argument is a direct one, written for this file, without topological games. Given a
neighbourhood assignment `P` such that every nonempty open set `W` contains nonempty open sets
`A`, `B` with `y ∉ P x` for all `x ∈ A`, `y ∈ B`, we build a decreasing sequence of basic open
cylinders `O n` (each restricting finitely many coordinates to balls) and points `w n ∈ O n`
such that `O (n + 1) ⊆ A n` and `w n ∈ B n`, where `A n`, `B n ⊆ O n` are the sets given for
`W = O n`. The point `w n` agrees with a fixed base point off the coordinates used so far, the
radii tend to zero and the centres of the balls are nested, so by completeness the centres
converge coordinatewise to a point `x` lying in every `O n`, and `w n → x` in the product
topology. Since `P x` is a neighbourhood of `x`, some `w n` lies in `P x` although `x ∈ A n` and
`w n ∈ B n`, a contradiction. The argument is in the spirit of the `Σ`-product argument of
Moors and of Reznichenko's theorem that products of Čech-complete spaces are `Δ`-Baire.

## Main results

* `exists_distCylinder_subset`: every open set of the product contains a basic cylinder
  around each of its points.
* `deltaNonmeager_pi`: a product of nonempty complete pseudometric spaces is `Δ`-nonmeager.
* `deltaNonmeager_pi_real`, `deltaNonmeager_pi_int`: the powers `I → ℝ` and `I → ℤ` are
  `Δ`-nonmeager.

## References

* W. B. Moors, *Any semitopological group that is homeomorphic to a product of Čech-complete
  spaces is a topological group*, Set-Valued Var. Anal. 21 (2013) 627–633, Example 1.
* E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math. Bull. 77 (2022) 199–203,
  Theorem 3 (products of Čech-complete spaces are `Δ`-Baire; proved there with topological
  games).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

/-- A finite family of positive reals has a positive lower bound. -/
theorem exists_pos_le_of_finset {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, 0 < f a) : ∃ δ > 0, ∀ a ∈ s, δ ≤ f a := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert b s _ ih =>
    obtain ⟨δ, hδ, h⟩ := ih fun a ha => hf a (Finset.mem_insert_of_mem ha)
    refine ⟨min δ (f b), lt_min hδ (hf b (Finset.mem_insert_self b s)), fun a ha => ?_⟩
    rcases Finset.mem_insert.1 ha with rfl | ha
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (h a ha)

variable {ι : Type*} {M : ι → Type*} [∀ i, PseudoMetricSpace (M i)]

/-- The basic cylinder of the points whose coordinates in the finite set `E` lie within `ρ` of
those of `c`. -/
def distCylinder (E : Finset ι) (c : ∀ i, M i) (ρ : ℝ) : Set (∀ i, M i) :=
  {x | ∀ s ∈ E, dist (x s) (c s) < ρ}

/-- A basic cylinder is open. -/
theorem isOpen_distCylinder (E : Finset ι) (c : ∀ i, M i) (ρ : ℝ) :
    IsOpen (distCylinder E c ρ) := by
  have : distCylinder E c ρ = ⋂ s ∈ E, (fun x : ∀ i, M i => x s) ⁻¹' Metric.ball (c s) ρ := by
    ext x
    simp [distCylinder, Metric.mem_ball]
  rw [this]
  exact isOpen_biInter_finset fun s _ => Metric.isOpen_ball.preimage (continuous_apply s)

/-- A cylinder of positive radius contains its centre. -/
theorem mem_distCylinder_self (E : Finset ι) (c : ∀ i, M i) {ρ : ℝ} (hρ : 0 < ρ) :
    c ∈ distCylinder E c ρ := fun s _ => by simpa using hρ

/-- Cylinders shrink when coordinates are added or the radius decreases. -/
theorem distCylinder_mono {E E' : Finset ι} {c : ∀ i, M i} {ρ ρ' : ℝ} (hE : E ⊆ E')
    (hρ : ρ' ≤ ρ) : distCylinder E' c ρ' ⊆ distCylinder E c ρ :=
  fun _ hx s hs => (hx s (hE hs)).trans_le hρ

/-- Every open subset of the product contains a basic cylinder around each of its points. -/
theorem exists_distCylinder_subset {U : Set (∀ i, M i)} (hU : IsOpen U) {x : ∀ i, M i}
    (hx : x ∈ U) : ∃ E : Finset ι, ∃ ε > 0, distCylinder E x ε ⊆ U := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hU x hx
  have : ∀ i ∈ I, ∃ ε > 0, Metric.ball (x i) ε ⊆ u i := fun i hi =>
    Metric.isOpen_iff.1 (hu i hi).1 _ (hu i hi).2
  choose! ε hε hεu using this
  obtain ⟨δ, hδ, hδε⟩ := exists_pos_le_of_finset I ε hε
  exact ⟨I, δ, hδ, fun y hy => hIu fun i hi =>
    hεu i hi (Metric.mem_ball.2 ((hy i hi).trans_le (hδε i hi)))⟩

/-- A stage of the construction: a basic cylinder given by a finite set of coordinates, a centre
and a positive radius. -/
structure CylinderStage (M : ι → Type*) where
  /-- The finite set of restricted coordinates. -/
  E : Finset ι
  /-- The centre. -/
  c : ∀ i, M i
  /-- The radius. -/
  ρ : ℝ
  /-- The radius is positive. -/
  ρ_pos : 0 < ρ

/-- One step of the construction. If every nonempty open set `W` contains nonempty open sets
`A`, `B` with `y ∉ P x` for `x ∈ A`, `y ∈ B`, then from a stage `S` we get a smaller stage `T`
whose centre is nested in that of `S`, and a point `w` of the cylinder of `S`, equal to `a` off
the coordinates of `T`, with `w ∉ P x` for every `x` in the cylinder of `T`. -/
theorem exists_next_stage (a : ∀ i, M i) (P : (∀ i, M i) → Set (∀ i, M i))
    (H : ∀ W : Set (∀ i, M i), IsOpen W → W.Nonempty → ∃ A B : Set (∀ i, M i),
      IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧ A ⊆ W ∧ B ⊆ W ∧
        ∀ x ∈ A, ∀ y ∈ B, y ∉ P x)
    (S : CylinderStage M) :
    ∃ T : CylinderStage M, ∃ w : ∀ i, M i, S.E ⊆ T.E ∧
      (∀ s ∈ S.E, dist (T.c s) (S.c s) + T.ρ < S.ρ) ∧ T.ρ ≤ S.ρ / 2 ∧
      (∀ s ∉ T.E, w s = a s) ∧ w ∈ distCylinder S.E S.c S.ρ ∧
      ∀ x ∈ distCylinder T.E T.c T.ρ, w ∉ P x := by
  classical
  obtain ⟨A, B, hA, hB, ⟨p, hp⟩, ⟨q, hq⟩, hAO, hBO, hAB⟩ :=
    H _ (isOpen_distCylinder S.E S.c S.ρ) ⟨S.c, mem_distCylinder_self _ _ S.ρ_pos⟩
  obtain ⟨J, δ, hδ, hJ⟩ := exists_distCylinder_subset hB hq
  obtain ⟨I, ε, hε, hI⟩ := exists_distCylinder_subset hA hp
  obtain ⟨η, hη, hηle⟩ := exists_pos_le_of_finset S.E (fun s => S.ρ - dist (p s) (S.c s))
    fun s hs => sub_pos.2 (hAO hp s hs)
  obtain ⟨w, hwB, hwa⟩ : ∃ w : ∀ i, M i, w ∈ B ∧ ∀ s ∉ J, w s = a s :=
    ⟨fun s => if s ∈ J then q s else a s, hJ fun s hs => by simp [hs, hδ],
      fun s hs => by simp [hs]⟩
  have hρpos : 0 < min (min ε (S.ρ / 2)) (η / 2) :=
    lt_min (lt_min hε (half_pos S.ρ_pos)) (half_pos hη)
  refine ⟨⟨S.E ∪ I ∪ J, p, min (min ε (S.ρ / 2)) (η / 2), hρpos⟩, w, ?_, ?_, ?_, ?_,
    hBO hwB, ?_⟩
  · intro s hs
    simp [hs]
  · intro s hs
    have h1 := hηle s hs
    have h2 : min (min ε (S.ρ / 2)) (η / 2) ≤ η / 2 := min_le_right _ _
    dsimp only at h1 ⊢
    linarith
  · exact (min_le_left _ _).trans (min_le_right _ _)
  · intro s hs
    exact hwa s fun h => hs (Finset.mem_union_right _ h)
  · intro x hx hwx
    refine hAB x (hI ?_) w hwB hwx
    exact distCylinder_mono (fun s hs => by simp [hs])
      ((min_le_left _ _).trans (min_le_left _ _)) hx

section Stages

variable {S : ℕ → CylinderStage M}

omit [∀ i, PseudoMetricSpace (M i)] in
/-- The radii of a halving sequence of stages starting at radius at most `1` are at most
`(1 / 2) ^ n`. -/
theorem stage_ρ_le (h0 : (S 0).ρ ≤ 1) (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2) (n : ℕ) :
    (S n).ρ ≤ (1 / 2) ^ n := by
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    rw [pow_succ]
    linarith [hρ n]

omit [∀ i, PseudoMetricSpace (M i)] in
/-- The radii of a halving sequence of stages tend to zero. -/
theorem tendsto_stage_ρ (h0 : (S 0).ρ ≤ 1) (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2) :
    Tendsto (fun n => (S n).ρ) atTop (𝓝 0) :=
  squeeze_zero (fun n => (S n).ρ_pos.le) (stage_ρ_le h0 hρ)
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))

/-- The balls of a nested sequence of stages are nested: from stage `m` on, the ball around
`(S k).c s` of radius `(S k).ρ` lies in the closed ball around `(S m).c s` of radius `(S m).ρ`. -/
theorem stage_dist_add_ρ_le (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    {m k : ℕ} (hmk : m ≤ k) {s : ι} (hs : s ∈ (S m).E) :
    dist ((S k).c s) ((S m).c s) + (S k).ρ ≤ (S m).ρ := by
  induction k, hmk using Nat.le_induction with
  | base => simp
  | succ k hmk ih =>
    have hsk : s ∈ (S k).E := monotone_nat_of_le_succ hE hmk hs
    have := hc k s hsk
    have := dist_triangle ((S (k + 1)).c s) ((S k).c s) ((S m).c s)
    linarith

/-- Each restricted coordinate of the centres of a nested sequence of stages with radii tending
to zero is a Cauchy sequence. -/
theorem cauchySeq_stage_c (h0 : (S 0).ρ ≤ 1) (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2)
    (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    {m : ℕ} {s : ι} (hs : s ∈ (S m).E) : CauchySeq fun n => (S n).c s := by
  rw [Metric.cauchySeq_iff']
  intro ε hε
  obtain ⟨N, hNε, hmN⟩ :=
    (((tendsto_stage_ρ h0 hρ).eventually (gt_mem_nhds hε)).and (eventually_ge_atTop m)).exists
  refine ⟨N, fun n hn => ?_⟩
  have := stage_dist_add_ρ_le hE hc hn (monotone_nat_of_le_succ hE hmN hs)
  linarith [(S n).ρ_pos]

/-- A limit of the centres in a restricted coordinate lies in each closed ball of the stages. -/
theorem dist_limit_le (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    {s : ι} {y : M s} (hy : Tendsto (fun n => (S n).c s) atTop (𝓝 y)) {m : ℕ}
    (hs : s ∈ (S m).E) : dist y ((S m).c s) ≤ (S m).ρ := by
  refine le_of_tendsto (hy.dist tendsto_const_nhds) (eventually_atTop.2 ⟨m, fun k hk => ?_⟩)
  have := stage_dist_add_ρ_le hE hc hk hs
  linarith [(S k).ρ_pos]

/-- The contradiction at the end of the construction: a sequence of stages and points with the
properties produced by `exists_next_stage` cannot exist. -/
theorem false_of_stages [∀ i, CompleteSpace (M i)] (a : ∀ i, M i)
    (P : (∀ i, M i) → Set (∀ i, M i)) (hP : ∀ x, P x ∈ 𝓝 x) (w : ℕ → ∀ i, M i)
    (h0 : (S 0).ρ ≤ 1) (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2) (hwa : ∀ n, ∀ s ∉ (S (n + 1)).E, w n s = a s)
    (hwO : ∀ n, w n ∈ distCylinder (S n).E (S n).c (S n).ρ)
    (hwP : ∀ n, ∀ x ∈ distCylinder (S (n + 1)).E (S (n + 1)).c (S (n + 1)).ρ, w n ∉ P x) :
    False := by
  have hlim : ∀ s, ∃ y : M s, ((∃ m, s ∈ (S m).E) →
      Tendsto (fun n => (S n).c s) atTop (𝓝 y)) ∧ ((¬ ∃ m, s ∈ (S m).E) → y = a s) := by
    intro s
    by_cases hs : ∃ m, s ∈ (S m).E
    · obtain ⟨m, hm⟩ := hs
      obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete (cauchySeq_stage_c h0 hρ hE hc hm)
      exact ⟨y, fun _ => hy, fun h => (h ⟨m, hm⟩).elim⟩
    · exact ⟨a s, fun h => (hs h).elim, fun _ => rfl⟩
  choose x hxlim hxa using hlim
  -- `x` lies in every cylinder.
  have hxO : ∀ m, x ∈ distCylinder (S m).E (S m).c (S m).ρ := by
    intro m s hs
    have h1 := dist_limit_le hE hc (hxlim s ⟨m + 1, hE m hs⟩) (hE m hs)
    have h2 := hc m s hs
    have h3 := dist_triangle (x s) ((S (m + 1)).c s) ((S m).c s)
    linarith
  -- `w n → x` in the product topology.
  have hwx : Tendsto w atTop (𝓝 x) := by
    refine tendsto_pi_nhds.2 fun s => ?_
    by_cases hs : ∃ m, s ∈ (S m).E
    · obtain ⟨m, hm⟩ := hs
      rw [tendsto_iff_dist_tendsto_zero]
      refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg)
        (eventually_atTop.2 ⟨m, fun n hn => ?_⟩)
        (by simpa using (tendsto_stage_ρ h0 hρ).const_mul 2)
      have hsn : s ∈ (S n).E := monotone_nat_of_le_succ hE hn hm
      have h1 := hwO n s hsn
      have h2 := dist_limit_le hE hc (hxlim s ⟨m, hm⟩) hsn
      have h3 := dist_triangle_right (w n s) (x s) ((S n).c s)
      change dist (w n s) (x s) ≤ 2 * (S n).ρ
      linarith
    · rw [hxa s hs]
      exact tendsto_const_nhds.congr fun n => (hwa n s fun h => hs ⟨n + 1, h⟩).symm
  obtain ⟨n, hn⟩ := (hwx.eventually (hP x)).exists
  exact hwP n x (hxO (n + 1)) hn

end Stages

/-- An arbitrary product of nonempty complete pseudometric spaces is `Δ`-nonmeager. -/
theorem deltaNonmeager_pi [∀ i, CompleteSpace (M i)] [∀ i, Nonempty (M i)] :
    DeltaNonmeager (∀ i, M i) := by
  intro P hP
  by_contra hcon
  have H : ∀ W : Set (∀ i, M i), IsOpen W → W.Nonempty → ∃ A B : Set (∀ i, M i),
      IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧ A ⊆ W ∧ B ⊆ W ∧
        ∀ x ∈ A, ∀ y ∈ B, y ∉ P x := by
    intro W hW hWne
    by_contra hAB
    refine hcon ⟨W, hW, hWne, fun A B hA hB hAne hBne hAW hBW => ?_⟩
    by_contra h
    push Not at h
    exact hAB ⟨A, B, hA, hB, hAne, hBne, hAW, hBW, h⟩
  let a : ∀ i, M i := Classical.arbitrary _
  choose next w hEsub hc hρ hwa hwO hwP using exists_next_stage a P H
  let S : ℕ → CylinderStage M := fun n =>
    Nat.rec ⟨∅, a, 1, one_pos⟩ (fun _ T => next T) n
  exact false_of_stages (S := S) a P hP (fun n => w (S n)) le_rfl (fun n => hEsub (S n))
    (fun n => hc (S n)) (fun n => hρ (S n)) (fun n => hwa (S n)) (fun n => hwO (S n))
    (fun n => hwP (S n))

/-- Every power `I → ℝ` of the real line is `Δ`-nonmeager. -/
theorem deltaNonmeager_pi_real (I : Type*) : DeltaNonmeager (I → ℝ) :=
  deltaNonmeager_pi

/-- Every power `I → ℤ` of the discrete space of integers is `Δ`-nonmeager. -/
theorem deltaNonmeager_pi_int (I : Type*) : DeltaNonmeager (I → ℤ) :=
  deltaNonmeager_pi

end TopologyByExample.SeparateContinuity

end
end _Consolidated_006

-- Source: SeparateContinuity/StrongQuasicontinuity.lean
section _Consolidated_007

/-!
# Strong quasicontinuity of separately continuous maps

Let `f : X → Y → Z` be separately continuous. We say that `f` is *strongly quasicontinuous* (with
respect to the second variable) at `(x, y)` if for every neighbourhood `U` of `x` and every
neighbourhood `O` of `f x y` there are a nonempty open set `U' ⊆ U` and a neighbourhood `V'` of `y`
with `f a b ∈ O` for all `a ∈ U'` and `b ∈ V'`.

A point `y` is a *feebly q-point* if it has a sequence of neighbourhoods `Q n` such that every
sequence of nonempty open sets `S n ⊆ Q n` accumulates at some point. Every point of a space with
open accumulation (in particular of a feebly compact space) is a feebly q-point.

## Main results

* `stronglyQuasicontinuousAt_of_separable`: if `X` is a separable Baire space, `Z` is regular and
  `y` is a feebly q-point of `Y`, then every separately continuous `f : X → Y → Z` is strongly
  quasicontinuous at `(x, y)` for every `x`.
* `stronglyQuasicontinuousAt_of_hasOpenAccumulation`: the same at every point when `Y` has open
  accumulation.

## Implementation notes

We follow the proof of Theorem 3.1 of Reznichenko's paper, except for one step: where the paper
applies Oxtoby's theorem on the Banach–Mazur game, we use a direct Baire category argument. For
each `n` the set of `a ∈ U*` such that `f a b` lies in a fixed open set `B` for some `b` in the
`n`-th neighbourhood `W n` of `y` is open and meets every nonempty open subset of `U*`; the Baire
property then gives a single point `a` that works for every `n` simultaneously.

## References

* E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
  in separable semitopological groups*, arXiv:2611.04891v2 (2026), preprint: Theorem 3.1 (read
  directly).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A map `f : X → Y → Z` is *strongly quasicontinuous* (with respect to the second variable) at
`(x, y)` if for every neighbourhood `U` of `x` and every neighbourhood `O` of `f x y` there are a
nonempty open set `U' ⊆ U` and a neighbourhood `V'` of `y` such that `f a b ∈ O` whenever `a ∈ U'`
and `b ∈ V'`. -/
def StronglyQuasicontinuousAt (f : X → Y → Z) (x : X) (y : Y) : Prop :=
  ∀ U ∈ 𝓝 x, ∀ O ∈ 𝓝 (f x y), ∃ U' : Set X, IsOpen U' ∧ U'.Nonempty ∧ U' ⊆ U ∧
    ∃ V' ∈ 𝓝 y, ∀ a ∈ U', ∀ b ∈ V', f a b ∈ O

/-- A point `y` is a *feebly q-point* if it has a sequence of neighbourhoods `Q n` such that every
sequence of nonempty open sets `S n ⊆ Q n` accumulates at some point. -/
def IsFeeblyQPoint (y : Y) : Prop :=
  ∃ Q : ℕ → Set Y, (∀ n, Q n ∈ 𝓝 y) ∧ ∀ S : ℕ → Set Y, (∀ n, IsOpen (S n)) →
    (∀ n, (S n).Nonempty) → (∀ n, S n ⊆ Q n) → ∃ p, AccumulatesAt S p

/-- In a space with open accumulation every point is a feebly q-point. -/
theorem HasOpenAccumulation.isFeeblyQPoint (h : HasOpenAccumulation Y) (y : Y) :
    IsFeeblyQPoint y :=
  ⟨fun _ => univ, fun _ => univ_mem, fun S hS hne _ => h S hS hne⟩

/-- **Reznichenko, Theorem 3.1.** Let `X` be a separable Baire space and `Z` a regular space. A
separately continuous map `f : X → Y → Z` is strongly quasicontinuous at `(x, y)` whenever `y` is a
feebly q-point of `Y`. -/
theorem stronglyQuasicontinuousAt_of_separable [TopologicalSpace.SeparableSpace X] [BaireSpace X]
    [RegularSpace Z] {f : X → Y → Z} (hfx : ∀ y, Continuous fun x => f x y)
    (hfy : ∀ x, Continuous (f x)) (x : X) {y : Y} (hy : IsFeeblyQPoint y) :
    StronglyQuasicontinuousAt f x y := by
  intro U hU O hO
  by_contra! H
  -- Step 1: open sets `A ∋ f x y` and `B ⊇ Oᶜ` with disjoint closures.
  obtain ⟨A₂, hA₂, hA₂c, hA₂O⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨A₁, hA₁, hA₁c, hA₁A₂⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.2 hA₂)
  set A := interior A₁ with hAdef
  set B := A₂ᶜ with hBdef
  have hAo : IsOpen A := isOpen_interior
  have hzA : f x y ∈ A := mem_interior_iff_mem_nhds.2 hA₁
  have hBo : IsOpen B := hA₂c.isOpen_compl
  have hOB : Oᶜ ⊆ B := compl_subset_compl.2 hA₂O
  have hAB : ∀ z, z ∈ closure A → z ∈ closure B → False := by
    intro z hzA hzB
    have h1 : z ∈ interior A₂ :=
      hA₁A₂ (closure_minimal interior_subset hA₁c hzA)
    rw [hBdef, closure_compl] at hzB
    exact hzB h1
  -- the open set `U*`
  set Us := interior U ∩ (fun u => f u y) ⁻¹' A with hUsdef
  have hUso : IsOpen Us := isOpen_interior.inter (hAo.preimage (hfx y))
  have hxUs : x ∈ Us := ⟨mem_interior_iff_mem_nhds.2 hU, hzA⟩
  have hUsU : Us ⊆ U := inter_subset_left.trans interior_subset
  -- a countable dense subset of `U*`, enumerated
  obtain ⟨s, hsc, hsd⟩ := TopologicalSpace.exists_countable_dense X
  have hUsD : Us ⊆ closure (Us ∩ s) := hsd.open_subset_closure_inter hUso
  have hDne : (Us ∩ s).Nonempty := hsd.inter_open_nonempty Us hUso ⟨x, hxUs⟩
  obtain ⟨d, hd⟩ := (hsc.mono inter_subset_right).exists_eq_range hDne
  have hdUs : ∀ n, d n ∈ Us := fun n => (hd ▸ mem_range_self n : d n ∈ Us ∩ s).1
  -- Step 2: the neighbourhoods `W n` of `y`
  obtain ⟨Q, hQ, hacc⟩ := hy
  set G : ℕ → Set Y := fun n => interior (Q n) ∩ f (d n) ⁻¹' A with hGdef
  have hGo : ∀ n, IsOpen (G n) := fun n => isOpen_interior.inter (hAo.preimage (hfy (d n)))
  have hyG : ∀ n, y ∈ G n := fun n => ⟨mem_interior_iff_mem_nhds.2 (hQ n), (hdUs n).2⟩
  set W : ℕ → Set Y := fun n => ⋂ k ∈ Iic n, G k with hWdef
  have hWo : ∀ n, IsOpen (W n) := fun n => (finite_Iic n).isOpen_biInter fun k _ => hGo k
  have hyW : ∀ n, y ∈ W n := fun n => mem_iInter₂.2 fun k _ => hyG k
  have hWG : ∀ n, W n ⊆ G n := fun n => biInter_subset_of_mem (mem_Iic.2 le_rfl)
  have hWanti : ∀ {n k : ℕ}, n ≤ k → W k ⊆ W n := fun hk =>
    biInter_subset_biInter_left (Iic_subset_Iic.2 hk)
  -- (a): on the "limit set" of the `W n`, every `f u` with `u ∈ U*` takes values in `closure A`
  have ha : ∀ c, (∀ n, c ∈ closure (W n)) → ∀ u ∈ Us, f u c ∈ closure A := by
    intro c hc u hu
    have hdn : ∀ n, f (d n) c ∈ closure A := fun n =>
      map_mem_closure (hfy (d n)) (hc n) fun b hb => (hWG n hb).2
    have hu' : u ∈ closure (range d) := hd ▸ hUsD hu
    have := map_mem_closure (hfx c) hu' (t := closure A) (by
      rintro _ ⟨n, rfl⟩
      exact hdn n)
    rwa [closure_closure] at this
  -- (d): from the failure of strong quasicontinuity
  have hdd : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ Us → ∀ n,
      ∃ a ∈ V, ∃ b ∈ W n, f a b ∈ B := by
    intro V hV hVne hVUs n
    obtain ⟨a, ha, b, hb, hab⟩ :=
      H V hV hVne (hVUs.trans hUsU) (W n) ((hWo n).mem_nhds (hyW n))
    exact ⟨a, ha, b, hb, hOB hab⟩
  -- Step 3: a Baire category argument
  set E : ℕ → Set X := fun n => Us ∩ ⋃ b ∈ W n, (fun a => f a b) ⁻¹' B with hEdef
  have hEo : ∀ n, IsOpen (E n ∪ (closure Us)ᶜ) := fun n =>
    (hUso.inter (isOpen_biUnion fun b _ => hBo.preimage (hfx b))).union
      isClosed_closure.isOpen_compl
  have hEd : ∀ n, Dense (E n ∪ (closure Us)ᶜ) := by
    intro n
    rw [dense_iff_inter_open]
    rintro V hV ⟨v, hv⟩
    by_cases hvc : v ∈ closure Us
    · obtain ⟨a, ⟨haV, haUs⟩, b, hb, hab⟩ :=
        hdd (V ∩ Us) (hV.inter hUso) (mem_closure_iff.1 hvc V hV hv) inter_subset_right n
      exact ⟨a, haV, Or.inl ⟨haUs, mem_biUnion hb hab⟩⟩
    · exact ⟨v, hv, Or.inr hvc⟩
  obtain ⟨xh, hxhUs, hxhE⟩ :=
    (dense_iInter_of_isOpen_nat hEo hEd).inter_open_nonempty Us hUso ⟨x, hxUs⟩
  have hseq : ∀ n, ∃ b ∈ W n, f xh b ∈ B := by
    intro n
    rcases mem_iInter.1 hxhE n with h | h
    · obtain ⟨b, hb, hfb⟩ := mem_iUnion₂.1 h.2
      exact ⟨b, hb, hfb⟩
    · exact absurd (subset_closure hxhUs) h
  choose yn hynW hynB using hseq
  -- Step 4: accumulation gives a point where `f xh` lies in both closures
  set S : ℕ → Set Y := fun n => W n ∩ f xh ⁻¹' B with hSdef
  obtain ⟨p, hp⟩ := hacc S (fun n => (hWo n).inter (hBo.preimage (hfy xh)))
    (fun n => ⟨yn n, hynW n, hynB n⟩)
    (fun n => inter_subset_left.trans ((hWG n).trans (inter_subset_left.trans interior_subset)))
  have hpW : ∀ n, p ∈ closure (W n) := fun n =>
    hp.mem_closure (m := n) fun _ hk => inter_subset_left.trans (hWanti hk)
  have hpB : f xh p ∈ closure B :=
    map_mem_closure (hfy xh) (hp.mem_closure (B := S 0) (m := 0) fun k _ b hb =>
      ⟨hWanti (Nat.zero_le k) hb.1, hb.2⟩) fun _ hb => hb.2
  exact hAB _ (ha p hpW xh hxhUs) hpB

/-- If `X` is a separable Baire space, `Y` has open accumulation and `Z` is regular, then every
separately continuous map `f : X → Y → Z` is strongly quasicontinuous at every point. -/
theorem stronglyQuasicontinuousAt_of_hasOpenAccumulation [TopologicalSpace.SeparableSpace X]
    [BaireSpace X] [RegularSpace Z] (hY : HasOpenAccumulation Y) {f : X → Y → Z}
    (hfx : ∀ y, Continuous fun x => f x y) (hfy : ∀ x, Continuous (f x)) (x : X) (y : Y) :
    StronglyQuasicontinuousAt f x y :=
  stronglyQuasicontinuousAt_of_separable hfx hfy x (hY.isFeeblyQPoint y)

end TopologyByExample.SeparateContinuity

end
end _Consolidated_007

-- Source: Shani/Chain.lean
section _Consolidated_008

/-!
# Oscillation along a chain of tuples

The columnwise count is the single-column argument in Lucas Wiman's
`MooreLSpace.Oscillation`. The simultaneous extension lemmas allow one sequence
of tuple witnesses to work for every column.

The original single-column formalization was written by Claude (Anthropic) under
the direction of Lucas Wiman. Codex (OpenAI) adapted that proof for tuples and
wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace
namespace TopologyByExample.OpenProblems.Solutions.Shani

variable {k l : ℕ} (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))

/-- At the top of each current trace the right function is strictly smaller. -/
def Good (δ : Ω) (a : Tup k) (b : Tup l) : Prop :=
  a ∈ A ∧ Above δ a ∧ b ∈ B ∧ Above δ b ∧ ∀ j i, ∃ x ∈ L δ (b j),
    (∀ y ∈ L δ (b j), y ≤ x) ∧ e (b j) x < e (a i) x

/-- Oscillation in the portion of the trace below the reflection ordinal. -/
noncomputable def count (δ : Ω) (a : Tup k) (b : Tup l) (i : Fin k) (j : Fin l) : ℕ :=
  oscList (e (a i)) (e (b j)) ((L δ (b j)).sort (· ≤ ·))

/-- An initial stage with suitable terminal inequalities. -/
theorem base {δ : Ω} (hGt : Step e L A B (· > ·) δ)
    {a₀ : Tup k} (ha : a₀ ∈ A) (haa : Above δ a₀) {b₀ : Tup l} (hb : b₀ ∈ B)
    (hbb : Above δ b₀) : ∃ a b, Good e L A B δ a b := by
  obtain ⟨a',ha',haa',b',hb',hbb',P,hP,h⟩ := hGt a₀ ha haa b₀ hb hbb
  refine ⟨a',b',ha',haa',hb',hbb',fun j ↦ ?_⟩
  obtain ⟨_,_,hsep,ht,hgt⟩ := h j
  exact exists_max_of_gt e L hP hsep ht hgt

/-- Two synchronized extensions raise every one of the counts by one. -/
theorem advance {δ : Ω} (hEq : Step e L A B Eq δ) (hGt : Step e L A B (· > ·) δ)
    {a : Tup k} {b : Tup l} (h : Good e L A B δ a b) :
    ∃ a' b', Good e L A B δ a' b' ∧
      (∀ j, ChainRel e L δ a (b j) a' (b' j)) ∧
      ∀ i j, count e L δ a' b' i j = count e L δ a b i j + 1 := by
  obtain ⟨ha,haa,hb,hbb,hmax⟩ := h
  obtain ⟨a₁,ha₁,haa₁,b₁,hb₁,hbb₁,L₁,hL₁ne,E⟩ := hEq a ha haa b hb hbb
  obtain ⟨a₂,ha₂,haa₂,b₂,hb₂,hbb₂,L₂,hL₂ne,G⟩ := hGt a₁ ha₁ haa₁ b₁ hb₁ hbb₁
  have col (j : Fin l) : ChainRel e L δ a (b j) a₂ (b₂ j) ∧
      ∀ i, count e L δ a₂ b₂ i j = count e L δ a b i j + 1 := by
    obtain ⟨hag₁,hbg₁,hsep₁,hcat₁,heq₁⟩ := E j
    obtain ⟨hag₂,hbg₂,hsep₂,hcat₂,hgt₂⟩ := G j
    unfold count
    have hsub₁ : L δ (b j) ⊆ L δ (b₁ j) := hcat₁ ▸ Finset.subset_union_left
    have hsub₂ : L δ (b₁ j) ⊆ L δ (b₂ j) := hcat₂ ▸ Finset.subset_union_left
    have hagA : ∀ i, AgreeUpTo e L δ (b j) (a i) (a₂ i) :=
      fun i ↦ (hag₁ i).trans ((hag₂ i).mono hsub₁)
    have hagB : AgreeUpTo e L δ (b j) (b j) (b₂ j) := hbg₁.trans (hbg₂.mono hsub₁)
    have hL₁sub : L₁ ⊆ L δ (b₁ j) := hcat₁ ▸ Finset.subset_union_right
    have hL₁eq : ∀ i, ∀ x ∈ L₁, e (a₂ i) x = e (b₂ j) x := fun i x hx ↦ by
      rw [(hag₂ i).of_mem (hL₁sub hx), hbg₂.of_mem (hL₁sub hx), heq₁ x hx i]
    refine ⟨⟨hsub₁.trans hsub₂, fun x hx y hy ↦ ?_, hagA, hagB⟩, fun i ↦ ?_⟩
    · obtain ⟨hy, hyn⟩ := Finset.mem_sdiff.1 hy
      rw [hcat₂, hcat₁] at hy
      rcases Finset.mem_union.1 hy with hy | hy
      · rcases Finset.mem_union.1 hy with hy | hy
        · exact absurd hy hyn
        · exact hsep₁ x hx y hy
      · exact hsep₂ x (hsub₁ hx) y hy
    have hs₂ : ∀ x ∈ L δ (b j) ∪ L₁, ∀ y ∈ L₂, x < y := hcat₁ ▸ hsep₂
    rw [hcat₂, hcat₁, sort_union_of_lt _ _ hs₂, sort_union_of_lt _ _ hsep₁]
    obtain ⟨y₂, r₂, hr₂⟩ := List.exists_cons_of_ne_nil (sort_ne_nil hL₂ne)
    cases hx₁ : (L₁.sort (· ≤ ·)).getLast? with
    | none => exact absurd (List.getLast?_eq_none_iff.1 hx₁) (sort_ne_nil hL₁ne)
    | some x₁ =>
    have hx₁L : x₁ ∈ L₁ := by simpa using List.mem_of_getLast? hx₁
    have hy₂L : y₂ ∈ L₂ := by
      rw [← Finset.mem_sort (· ≤ ·), hr₂]
      exact List.mem_cons_self
    rw [hr₂, oscList_append_of_last_le r₂ (x := x₁) (by simp [hx₁]) (hL₁eq i x₁ hx₁L).le
        (hgt₂ y₂ hy₂L i),
      oscList_eq_zero_of_lt (l := y₂ :: r₂) (fun x hx ↦ hgt₂ x
        (by rw [← hr₂] at hx; simpa using hx) i),
      oscList_append_of_last_gt _ (fun x hx ↦ ?_),
      oscList_eq_zero_of_le (l := L₁.sort (· ≤ ·)) (fun x hx ↦ (hL₁eq i x (by simpa using hx)).le),
      oscList_congr (s := e (a i)) (t := e (b j)) (fun x hx ↦ (hagA i).of_mem (by simpa using hx))
        (fun x hx ↦ hagB.of_mem (by simpa using hx))]
    obtain ⟨hxL, hxmax⟩ := getLast?_sort hx
    obtain ⟨x', hx'L, hx'max, hx'gt⟩ := hmax j i
    have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
    subst hxx'
    rw [(hagA i).of_mem hxL, hagB.of_mem hxL]
    exact hx'gt
  refine ⟨a₂,b₂,⟨ha₂,haa₂,hb₂,hbb₂,fun j ↦ ?_⟩,fun j ↦ (col j).1,fun i j ↦ (col j).2 i⟩
  obtain ⟨_,_,hsep,ht,hgt⟩ := G j
  exact exists_max_of_gt e L hL₂ne hsep ht hgt

/-- Iterate from the prescribed good pair, preserving its initial count matrix. -/
theorem chain {δ : Ω} (hEq : Step e L A B Eq δ) (hGt : Step e L A B (· > ·) δ)
    {a₀ : Tup k} {b₀ : Tup l} (hg : Good e L A B δ a₀ b₀) :
    ∃ (a : ℕ → Tup k) (b : ℕ → Tup l),
      (∀ m, Good e L A B δ (a m) (b m)) ∧
      (∀ m n, m ≤ n → ∀ j, ChainRel e L δ (a m) (b m j) (a n) (b n j)) ∧
      ∀ m i j, count e L δ (a m) (b m) i j = count e L δ a₀ b₀ i j + m := by
  classical
  let W := {p : Tup k × Tup l // Good e L A B δ p.1 p.2}
  have hs (p : W) : ∃ q : W, (∀ j, ChainRel e L δ p.val.1 (p.val.2 j) q.val.1 (q.val.2 j)) ∧
      ∀ i j, count e L δ q.val.1 q.val.2 i j = count e L δ p.val.1 p.val.2 i j + 1 := by
    obtain ⟨a,b,h,h',h''⟩ := advance e L A B hEq hGt p.property
    exact ⟨⟨(a,b),h⟩,h',h''⟩
  choose f hf using hs
  let seq (m : ℕ) : W := f^[m] ⟨(a₀,b₀),hg⟩
  have hsucc (m : ℕ) : seq (m + 1) = f (seq m) := Function.iterate_succ_apply' f m _
  refine ⟨fun m ↦ (seq m).val.1,fun m ↦ (seq m).val.2,fun m ↦ (seq m).property,?_,?_⟩
  · intro m n h j
    change ChainRel e L δ (seq m).val.1 ((seq m).val.2 j) (seq n).val.1 ((seq n).val.2 j)
    induction n,h using Nat.le_induction with
    | base => exact chainRel_refl e L δ _ _
    | succ n _ ih => rw [hsucc]; exact ih.trans e L ((hf (seq n)).1 j)
  · intro m i j
    change count e L δ (seq m).val.1 (seq m).val.2 i j = _
    induction m with
    | zero => rfl
    | succ n ih => rw [hsucc,(hf (seq n)).2 i j,ih]; omega

end TopologyByExample.OpenProblems.Solutions.Shani

end
end _Consolidated_008

-- Source: CandidateSpaceBounds.lean
section _Consolidated_009

/-!
# Covering and compactness obstructions for candidate spaces

Perfect normality and failure of first countability rule out weak local compactness and
countable compactness for Bing’s Example H. The general obstructions for complete arc and
Bernstein spaces apply to its two edge constructions. Uncountably many disjoint open sets
rule out perfect normality for the compact lexicographic Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CandidateSpaceBounds

/-- Bing's Example H fails weak local compactness. -/
theorem bing_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace BingExampleH.Space :=
  fun _ => BingExampleH.not_firstCountableTopology
    firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

/-- Bing's Example H fails countable compactness. -/
theorem bing_not_countablyCompact : ¬ CountablyCompactSpace BingExampleH.Space :=
  fun _ => BingExampleH.not_firstCountableTopology
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- The complete arc space over Bing's Example H fails weak local compactness. -/
theorem arc_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace BingHArcSpace :=
  Sweep30BCompactness.completeArcSpace_not_weaklyLocallyCompactSpace

/-- The complete Bernstein space over Bing's Example H fails weak local compactness. -/
theorem bernstein_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace BingHBernsteinSpace :=
  Sweep30BCompactness.completeBernsteinSpace_not_weaklyLocallyCompactSpace

/-- The complete arc space over Bing's Example H fails countable compactness. -/
theorem arc_not_countablyCompact : ¬ CountablyCompactSpace BingHArcSpace :=
  Sweep30BCompactness.completeArcSpace_not_countablyCompactSpace

/-- The complete Bernstein space over Bing's Example H fails countable compactness. -/
theorem bernstein_not_countablyCompact : ¬ CountablyCompactSpace BingHBernsteinSpace :=
  Sweep30BCompactness.completeBernsteinSpace_not_countablyCompactSpace

/-- The lexicographic Hilbert cube fails perfect normality. -/
theorem lexCube_not_perfectlyNormal : ¬ PerfectlyNormalSpace LexicographicHilbertCube := by
  intro _
  have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    (X := LexicographicHilbertCube)
  exact LexicographicHilbertCube.not_countableChainCondition
    countableChainCondition_of_hereditarilyLindelofSpace

end TopologyByExample.OpenProblems.Solutions.CandidateSpaceBounds

end
end _Consolidated_009

-- Source: TbeOp0276/Incomparable.lean
section _Consolidated_010

/-!
# Finitely many Rudin–Keisler incomparable OK ultrafilters

For every `n` we build `n` OK ultrafilters `u 0, …, u (n-1)` on a countable set, none of which is an
image of another: `(u j).map f ≠ u i` for all `i ≠ j` and all maps `f`. Simon proved much more
(continuum-to-the-continuum many pairwise Rudin–Keisler incomparable `ℵ₁`-OK points, in
P. Simon, *Applications of independent linked families*, 1985, which we have not read); the finite
statement suffices for embedding finite partial orders, as in Poliakov and Saveliev, *On embedding
of partially ordered sets in (βω, ≤RK)*, arXiv:2511.19354 (preprint), Theorem 3.

The construction runs Kunen's linked-family recursion (as formalised in
`TopologyByExample.Theorems.LinkedFilterRecursion`) for `n` filters simultaneously, through the
multi-filter recursion of `MultiRecursion`. Besides the OK requirements of each coordinate, a
requirement `(f, i, j)` with `i ≠ j` is met as follows (our own argument). Take an unused column
`y` and two rows `x₁ ≠ x₂`; the matrix sets `S₁ = A x₁ y 1` and `S₂ = A x₂ y 1` can each be added
to the `i`-th filter, and `S₁ ∩ S₂` is finite. Decide `f⁻¹ S₁` in the `j`-th filter: if its
complement can be added, add `S₁` to the `i`-th filter and the complement to the `j`-th one.
Otherwise add `f⁻¹ S₁` and decide `f⁻¹ S₂` likewise; if `f⁻¹ S₂` must be added as well, the
`j`-th filter contains the preimage of the finite set `S₁ ∩ S₂`, so the image of the eventual
ultrafilter is principal and differs from the free `i`-th ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.LinkedFilters

variable {ι α : Type}

/-- A pair of filters witnesses that the image of the second along `f` differs from the first. -/
def KillHandled (f : α → α) (F G : Filter α) : Prop :=
  (∃ S, S ∈ F ∧ (f ⁻¹' S)ᶜ ∈ G) ∨ ∃ s : Set α, s.Finite ∧ f ⁻¹' s ∈ G

/-- Being killed survives strengthening both filters. -/
theorem KillHandled.mono {f : α → α} {F G F' G' : Filter α} (h : KillHandled f F G)
    (hF : F' ≤ F) (hG : G' ≤ G) : KillHandled f F' G' := by
  rcases h with ⟨S, hS, hS'⟩ | ⟨s, hs, hs'⟩
  · exact Or.inl ⟨S, hF hS, hG hS'⟩
  · exact Or.inr ⟨s, hs, hG hs'⟩

/-- A one-column, one-row pattern of degree one. -/
def cell (x y : ι) : Pattern ι :=
  ⟨{y}, fun _ ↦ {x}, fun _ ↦ 1, fun _ _ ↦ by simp⟩

/-- The realization of a one-cell pattern is the matrix entry. -/
theorem cell_realization (A : ι → ι → ℕ → Set α) (x y : ι) :
    (cell x y).realization A = A x y 1 := by
  ext z
  simp [cell, Pattern.realization]

/-- Removing finitely many columns in two rounds. -/
theorem diff_diff_finset [DecidableEq ι] (K : Set ι) (D₁ D₂ : Finset ι) :
    (K \ (D₁ : Set ι)) \ (D₂ : Set ι) = K \ ((D₁ ∪ D₂ : Finset ι) : Set ι) := by
  rw [Finset.coe_union, sdiff_sdiff]

/-- A requirement `(f, i, j)` can be met at the cost of finitely many columns. -/
theorem Independent.kill {A : ι → ι → ℕ → Set α}
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {x₁ x₂ : ι} (hx : x₁ ≠ x₂) {F G : Filter α} {K : Set ι} (hF : Independent A F K)
    (hG : Independent A G K) {y : ι} (hy : y ∈ K) (f : α → α) :
    ∃ F' G' : Filter α, ∃ D : Finset ι, F' ≤ F ∧ G' ≤ G ∧ (D : Set ι) ⊆ K ∧
      Independent A F' (K \ D) ∧ Independent A G' (K \ D) ∧ KillHandled f F' G' := by
  classical
  have hcell (x : ι) : Independent A (F ⊓ 𝓟 (A x y 1)) (K \ {y}) := by
    have h := hF.extend_pattern (cell x y) (by simpa [cell] using hy)
    rw [cell_realization] at h
    simpa [cell] using h
  have hinter : (A x₁ y 1 ∩ A x₂ y 1).Finite := by
    apply (hfinite y 1 {x₁, x₂} (by simp [hx])).subset
    intro z hz
    simp only [Finset.mem_insert, Finset.mem_singleton, mem_iInter]
    rintro x (rfl | rfl)
    · exact hz.1
    · exact hz.2
  have hsub (D : Finset ι) : K \ ((insert y D : Finset ι) : Set ι) ⊆ K \ {y} := by
    intro z hz
    exact ⟨hz.1, fun h ↦ hz.2 (by simp [show z = y from h])⟩
  have hsub' (D : Finset ι) : K \ ((insert y D : Finset ι) : Set ι) ⊆ K \ D := by
    intro z hz
    exact ⟨hz.1, fun h ↦ hz.2 (Finset.mem_insert_of_mem h)⟩
  have hins {D : Finset ι} (hD : (D : Set ι) ⊆ K) : ((insert y D : Finset ι) : Set ι) ⊆ K := by
    rw [Finset.coe_insert]
    exact insert_subset hy hD
  obtain ⟨G₁, D₁, hG₁G, hD₁K, hG₁, h₁⟩ := hG.decide (f ⁻¹' A x₁ y 1)
  rcases h₁ with h₁ | h₁
  · obtain ⟨G₂, D₂, hG₂G₁, hD₂K, hG₂, h₂⟩ := hG₁.decide (f ⁻¹' A x₂ y 1)
    have hD : ((D₁ ∪ D₂ : Finset ι) : Set ι) ⊆ K := by
      rw [Finset.coe_union]
      exact union_subset hD₁K fun z hz ↦ (hD₂K hz).1
    rw [diff_diff_finset] at hG₂
    rcases h₂ with h₂ | h₂
    · refine ⟨F, G₂, D₁ ∪ D₂, le_rfl, hG₂G₁.trans hG₁G, hD, hF.restrict sdiff_subset, hG₂,
        Or.inr ⟨_, hinter, ?_⟩⟩
      rw [preimage_inter]
      exact inter_mem (hG₂G₁ h₁) h₂
    · refine ⟨F ⊓ 𝓟 (A x₂ y 1), G₂, insert y (D₁ ∪ D₂), inf_le_left, hG₂G₁.trans hG₁G,
        hins hD, (hcell x₂).restrict (hsub _), hG₂.restrict (hsub' _),
        Or.inl ⟨_, mem_inf_of_right (mem_principal_self _), h₂⟩⟩
  · exact ⟨F ⊓ 𝓟 (A x₁ y 1), G₁, insert y D₁, inf_le_left, hG₁G, hins hD₁K,
      (hcell x₁).restrict (hsub _), hG₁.restrict (hsub' _),
      Or.inl ⟨_, mem_inf_of_right (mem_principal_self _), h₁⟩⟩

/-- The requirements: an OK requirement for one coordinate, or a pair of coordinates and a map. -/
abbrev Req (n : ℕ) (α : Type) : Type :=
  Option ((Fin n × (ℕ → Set α)) ⊕ ((α → α) × Fin n × Fin n))

/-- When a family of filters has handled a requirement. -/
def ReqHandled (ι : Type) {n : ℕ} : Req n α → (Fin n → Filter α) → Prop
  | none, _ => True
  | some (Sum.inl (i, U)), F => SequenceHandled ι (F i) (decreasingSequence U)
  | some (Sum.inr (f, i, j)), F => i ≠ j → KillHandled f (F i) (F j)

/-- Handling survives strengthening every coordinate. -/
theorem ReqHandled.mono {n : ℕ} (r : Req n α) (F G : Fin n → Filter α)
    (h : ReqHandled ι r F) (hGF : ∀ k, G k ≤ F k) : ReqHandled ι r G := by
  rcases r with _ | (⟨i, U⟩ | ⟨f, i, j⟩)
  · trivial
  · exact SequenceHandled.mono h (hGF i)
  · exact fun hij ↦ (h hij).mono (hGF i) (hGF j)

/-- Each requirement can be handled at the cost of finitely many columns. -/
theorem reqStep {n : ℕ} {A : ι → ι → ℕ → Set α} (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {x₁ x₂ : ι} (hx : x₁ ≠ x₂) (r : Req n α) (F : Fin n → Filter α) (K : Set ι)
    (hF : ∀ k, Independent A (F k) K) (hK : K.Nonempty) :
    ∃ G : Fin n → Filter α, ∃ D : Finset ι, (∀ k, G k ≤ F k) ∧ (D : Set ι) ⊆ K ∧
      (∀ k, Independent A (G k) (K \ D)) ∧ ReqHandled ι r G := by
  classical
  rcases r with _ | (⟨i, U⟩ | ⟨f, i, j⟩)
  · exact ⟨F, ∅, fun _ ↦ le_rfl, by simp, fun k ↦ by simpa using hF k, trivial⟩
  · obtain ⟨G', D, hG'F, hDK, hG', hU⟩ := (hF i).handleSequence hmono hfinite hK
      (decreasingSequence U) (decreasingSequence_antitone U)
    refine ⟨fun k ↦ if k = i then G' else F k, D, fun k ↦ ?_, hDK, fun k ↦ ?_, ?_⟩
    · by_cases hk : k = i
      · subst hk; simpa using hG'F
      · simp [hk]
    · by_cases hk : k = i
      · subst hk; simpa using hG'
      · simpa [hk] using (hF k).restrict sdiff_subset
    · simpa [ReqHandled] using hU
  · by_cases hij : i = j
    · exact ⟨F, ∅, fun _ ↦ le_rfl, by simp, fun k ↦ by simpa using hF k,
        fun h ↦ (h hij).elim⟩
    obtain ⟨y, hy⟩ := hK
    obtain ⟨F', G', D, hF'F, hG'G, hDK, hF', hG', hkill⟩ :=
      Independent.kill hfinite hx (hF i) (hF j) hy f
    refine ⟨fun k ↦ if k = i then F' else if k = j then G' else F k, D, fun k ↦ ?_, hDK,
      fun k ↦ ?_, fun _ ↦ ?_⟩
    · by_cases hk : k = i
      · subst hk; simpa using hF'F
      · by_cases hk' : k = j
        · subst hk'; simpa [hk] using hG'G
        · simp [hk, hk']
    · by_cases hk : k = i
      · subst hk; simpa using hF'
      · by_cases hk' : k = j
        · subst hk'; simpa [hk] using hG'
        · simpa [hk, hk'] using (hF k).restrict sdiff_subset
    · simpa [Ne.symm hij] using hkill

/-- Countably many sets carry at most continuum many self-maps. -/
theorem selfMaps_cardinal_le [Countable α] : #(α → α) ≤ 𝔠 := by
  have hinj : Function.Injective (fun g : α → α ↦ {z : α × α | z.2 = g z.1}) := by
    intro g h hgh
    funext a
    have h1 : (a, g a) ∈ {z : α × α | z.2 = g z.1} := rfl
    rw [show {z : α × α | z.2 = g z.1} = {z | z.2 = h z.1} from hgh] at h1
    exact h1
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_set]
  exact power_le_power_left two_ne_zero mk_le_aleph0 |>.trans (by simp)

/-- The requirements have at most continuum many members. -/
theorem req_cardinal_le [Countable α] (n : ℕ) : #(Req n α) ≤ 𝔠 := by
  have hfin : #(Fin n) ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  have h1 : #(Fin n × (ℕ → Set α)) ≤ 𝔠 := by
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' hfin sequences_cardinal_le).trans (by simp)
  have h2 : #((α → α) × Fin n × Fin n) ≤ 𝔠 := by
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' selfMaps_cardinal_le (mul_le_mul' hfin hfin)).trans (by simp)
  rw [mk_option, mk_sum, lift_id, lift_id]
  exact (add_le_add (add_le_add h1 h2) (one_le_aleph0.trans aleph0_le_continuum)).trans
    (by simp)

/-- Some surjection schedules every requirement at some stage. -/
theorem exists_req_schedule [Countable α] (n : ℕ) :
    ∃ e : Stage → Req n α, Function.Surjective e := by
  have h : #(Req n α) ≤ #Stage := by
    simpa only [BernsteinRecursion.cardinal_index] using req_cardinal_le (α := α) n
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- An initially independent continuum-sized linked matrix over a free filter produces any finite
number of OK ultrafilters, none of which is an image of another. -/
theorem exists_ok_incomparable [Countable α] (A : ι → ι → ℕ → Set α)
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    (F : Filter α) (hF : Independent A F univ) (hfree : F ≤ cofinite) (hι : #ι = 𝔠) (n : ℕ) :
    ∃ u : Fin n → Ultrafilter α, (∀ i, (u i : Filter α) ≤ F) ∧ (∀ i, IsOKUltrafilter ι (u i)) ∧
      ∀ i j, i ≠ j → ∀ f : α → α, (u j).map f ≠ u i := by
  have hnt : Nontrivial ι := by
    rw [← one_lt_iff_nontrivial, hι]
    exact one_lt_aleph0.trans aleph0_lt_continuum
  obtain ⟨x₁, x₂, hx⟩ := exists_pair_ne ι
  obtain ⟨e, he⟩ := exists_req_schedule (α := α) n
  let p : MultiProgramme n ι α (Req n α) := ⟨A, F, hF, hι, e, ReqHandled ι, ReqHandled.mono,
    fun r G K hG hK ↦ reqStep hmono hfinite hx r G K hG hK⟩
  let u : Fin n → Ultrafilter α := fun i ↦ @Ultrafilter.of _ (p.result i) (p.result_neBot i)
  have hu (i : Fin n) : (u i : Filter α) ≤ p.result i :=
    @Ultrafilter.of_le _ (p.result i) (p.result_neBot i)
  have huF (i : Fin n) : (u i : Filter α) ≤ F := (hu i).trans (p.result_le_initial i)
  refine ⟨u, huF, fun i U hU ↦ ?_, fun i j hij f hf ↦ ?_⟩
  · obtain ⟨a, ha⟩ := he (some (Sum.inl (i, U)))
    have hh : SequenceHandled ι (u i : Filter α) (decreasingSequence U) := by
      have := p.result_handles a
      simp only [p, ha, ReqHandled] at this
      exact this.mono (hu i)
    rcases hh with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
    · exact False.elim (compl_notMem (decreasingSequence_mem hU n) hn)
    · refine ⟨V, hV, fun E hE ↦ (hVU E hE).subset ?_⟩
      intro z hz
      exact ⟨hz.1, fun hzU ↦ hz.2 (decreasingSequence_subset U E.card hzU)⟩
  · obtain ⟨a, ha⟩ := he (some (Sum.inr (f, i, j)))
    have hk : KillHandled f (u i : Filter α) (u j : Filter α) := by
      have := p.result_handles a
      simp only [p, ha, ReqHandled] at this
      exact (this hij).mono (hu i) (hu j)
    rcases hk with ⟨S, hS, hS'⟩ | ⟨s, hs, hs'⟩
    · rw [← hf] at hS
      exact compl_notMem (Ultrafilter.mem_map.mp hS) hS'
    · have hsi : s ∈ u i := by
        rw [← hf]
        exact Ultrafilter.mem_map.mpr hs'
      exact compl_notMem hsi (huF i (hfree hs.compl_mem_cofinite))

end TopologyByExample.OpenProblems.Solutions.TbeOp0276

end
end _Consolidated_010

-- Source: TbeOp0328/Boundary.lean
section _Consolidated_011

/-!
# Generic boundary points of open subsets of `ℝ × ℂ`

* `exists_frontier_transcendental`: every open set `V ∋ 0` inside the unit ball of `ℝ × ℂ` has a
  boundary point whose real coordinate is transcendental over a given small set of reals and whose
  complex coordinate is transcendental over a given small set of complex numbers. The boundary point
  is found on a segment `t ↦ (a, a + t i)`; the real part of its complex coordinate is `a`, which is
  chosen outside the (small) set of real parts of the excluded complex numbers.
* `GoodOpen`: the open sets of `ℝ × ℂ` containing `0` and contained in the unit ball; there are at
  most `𝔠` of them, so they are enumerated by the well-ordered type `𝔠.ord.ToType`.

These are steps of the transfinite construction of a totally disconnected topological field that
is not zero-dimensional (TBE-OP-0328).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- A preconnected set meeting an open set `V` and its complement meets the frontier of `V`. -/
theorem exists_mem_frontier_of_isPreconnected {X : Type*} [TopologicalSpace X] {s V : Set X}
    (hs : IsPreconnected s) (hV : IsOpen V) {x y : X} (hx : x ∈ s) (hxV : x ∈ V) (hy : y ∈ s)
    (hyV : y ∉ V) : ∃ p ∈ s, p ∈ frontier V := by
  by_contra! h
  have hsub : s ⊆ V ∪ (closure V)ᶜ := by
    intro p hp
    by_cases hpV : p ∈ V
    · exact Or.inl hpV
    · refine Or.inr fun hc => h p hp ?_
      rw [hV.frontier_eq]
      exact ⟨hc, hpV⟩
  have hdisj : s ∩ (V ∩ (closure V)ᶜ) = ∅ := by
    ext p
    simp only [mem_inter_iff, mem_compl_iff, mem_empty_iff_false, iff_false, not_and, not_not]
    exact fun _ hp => subset_closure hp
  rcases isPreconnected_iff_subset_of_disjoint.mp hs _ _ hV isClosed_closure.isOpen_compl hsub
    hdisj with hsV | hsV
  · exact hyV (hsV hy)
  · exact hsV hx (subset_closure hxV)

/-- Every open set `V ∋ 0` inside the unit ball of `ℝ × ℂ` has a boundary point `p` with `p.1`
transcendental over the subalgebra generated by a set `S` of fewer than `𝔠` reals and `p.2`
transcendental over the subalgebra generated by a set `T` of fewer than `𝔠` complex numbers. -/
theorem exists_frontier_transcendental {V : Set (ℝ × ℂ)} (hV : IsOpen V) (h0 : (0 : ℝ × ℂ) ∈ V)
    (hB : V ⊆ Metric.ball 0 1) {S : Set ℝ} {T : Set ℂ} (hS : #S < 𝔠) (hT : #T < 𝔠) :
    ∃ p ∈ frontier V, Transcendental (Algebra.adjoin ℚ S) p.1 ∧
      Transcendental (Algebra.adjoin ℚ T) p.2 := by
  set g : ℝ → ℝ × ℂ := fun a => (a, (a : ℂ)) with hg
  have hgc : Continuous g := continuous_id.prodMk Complex.continuous_ofReal
  have hg0 : g 0 = 0 := by simp [g]
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hV.preimage hgc) 0
    (by rw [mem_preimage, hg0]; exact h0)
  have hI : #(Metric.ball (0 : ℝ) ε) = 𝔠 := by
    rw [Real.ball_eq_Ioo, mk_Ioo_real (by linarith)]
  set Z : Set ℝ := Complex.re '' {z : ℂ | ¬ Transcendental (Algebra.adjoin ℚ T) z}
  have hZ : #Z < 𝔠 := mk_image_le.trans_lt (mk_setOf_not_transcendental_lt hT)
  obtain ⟨a, haI, haZ, haS⟩ := exists_transcendental_real_notMem hS hZ hI
  set h : ℝ → ℝ × ℂ := fun t => (a, (a : ℂ) + (t : ℂ) * Complex.I) with hh
  have hhc : Continuous h := continuous_const.prodMk
    (continuous_const.add (Complex.continuous_ofReal.mul continuous_const))
  have hs : IsPreconnected (h '' Icc 0 2) := isPreconnected_Icc.image h hhc.continuousOn
  have h0V : h 0 ∈ V := by
    have := hball haI
    simpa [h, g] using this
  have h2V : h 2 ∉ V := by
    intro h2
    have hd := hB h2
    rw [Metric.mem_ball, dist_zero_right] at hd
    have h1 : ‖(h 2).2‖ ≤ ‖h 2‖ := norm_snd_le _
    have h3 : |((h 2).2).im| ≤ ‖(h 2).2‖ := Complex.abs_im_le_norm _
    have h4 : ((h 2).2).im = 2 := by simp [h]
    rw [h4] at h3
    norm_num at h3
    linarith
  obtain ⟨p, ⟨t, -, rfl⟩, hp⟩ := exists_mem_frontier_of_isPreconnected hs hV ⟨0, by simp, rfl⟩ h0V
    ⟨2, by simp, rfl⟩ h2V
  refine ⟨h t, hp, haS, fun hT' => haZ ⟨(h t).2, not_not.mpr hT', by simp [h]⟩⟩

/-- The open sets of `ℝ × ℂ` that contain `0` and are contained in the unit ball. -/
abbrev GoodOpen : Type := {V : Set (ℝ × ℂ) // IsOpen V ∧ (0 : ℝ × ℂ) ∈ V ∧ V ⊆ Metric.ball 0 1}

/-- There are at most `𝔠` open sets of `ℝ × ℂ` containing `0` inside the unit ball. -/
theorem mk_goodOpen_le : #GoodOpen ≤ 𝔠 := by
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis (ℝ × ℂ)
  have hinj : Function.Injective fun V : GoodOpen => {β : b | (β : Set (ℝ × ℂ)) ⊆ V.val} := by
    intro V W hVW
    apply Subtype.ext
    have key : ∀ β (hβ : β ∈ b), β ⊆ V.val ↔ β ⊆ W.val := fun β hβ => by
      have := congrArg (fun s : Set b => (⟨β, hβ⟩ : b) ∈ s) hVW
      simpa using this
    rw [hb.open_eq_sUnion' V.property.1, hb.open_eq_sUnion' W.property.1]
    congr 1
    ext β
    exact and_congr_right fun hβ => key β hβ
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_set]
  exact power_le_power_left two_ne_zero (mk_le_aleph0_iff.mpr hbc.to_subtype)

/-- The index type of the construction: the initial well-order of cardinality `𝔠`. -/
abbrev Idx : Type := (Cardinal.ord 𝔠).ToType

/-- The good open sets are enumerated (with repetitions) by the well-ordered type
`Idx`. -/
theorem exists_surjective_goodOpen : ∃ U : Idx → GoodOpen, Function.Surjective U := by
  have hne : Nonempty GoodOpen :=
    ⟨⟨Metric.ball 0 1, Metric.isOpen_ball, Metric.mem_ball_self one_pos, subset_rfl⟩⟩
  have hle : #GoodOpen ≤ #Idx := by rw [mk_ord_toType]; exact mk_goodOpen_le
  obtain ⟨f⟩ := hle
  exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end
end _Consolidated_011

-- Source: ConnectedFilter/Cuts.lean
section _Consolidated_012

/-!
# Independent coordinates for Cvid's connected-set filter problem

Following G. Gruenhage, *Spaces in which the nondegenerate connected sets are the
cofinite sets*, Proc. Amer. Math. Soc. 122 (1994), Lemma 1.1, use pairs of disjoint
opens with a third label for their omitted boundary. Here we choose a maximal filter
preserving independence before defining the cuts. Failure to belong to this filter
is witnessed by a finite pattern, so each cut can use a coordinate of higher level
than all those needed to witness the failure.

The independent family and filter lemmas come from Lucas Wiman's solution of
TBE-OP-0375. This file was written by Codex (OpenAI GPT-6) under the direction of
Evgenii Pavlov.
-/

noncomputable section

open Set Filter Cardinal Function

namespace TopologyByExample.FilterCuts

open OpenProblems.Solutions.TbeOp0375

private abbrev X := ℕ × ℕ
private abbrev Request := Set X × X × X
private abbrev Index := ℕ × Request
private abbrev Family := Index → ℕ → Option Bool

private theorem independent : ∃ h : Family, FunIndependent h := by
  classical
  have hcard : #Index = #(Set ℕ) := by
    simp only [Index, Request, X, mk_prod, lift_id, mk_set, mk_nat, aleph0_mul_aleph0,
      two_power_aleph0, continuum_mul_aleph0, aleph0_mul_continuum]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard.le
  obtain ⟨g, hg⟩ := exists_funIndependent (M := ℕ) (V := Option Bool)
    (by rw [mk_nat]; exact mk_le_aleph0)
  refine ⟨fun i ↦ g (e i), fun E v ↦ ?_⟩
  obtain ⟨n, hn⟩ := hg (E.image e) (v ∘ invFun e)
  refine ⟨n, fun i hi ↦ ?_⟩
  simpa only [comp_apply, leftInverse_invFun e.injective i] using
    hn (e i) (Finset.mem_image_of_mem e hi)

private abbrev Admissible (h : Family) (F : Filter X) :=
  Ind h Prod.snd F univ

private theorem maximal {h : Family} (hh : FunIndependent h) :
    ∃ F : Filter X, F ≤ cofinite ∧ Minimal (Admissible h) F := by
  obtain ⟨F, hF, hm⟩ := zorn_ge_nonempty₀ {G : Filter X | Admissible h G} (by
    intro C hC hc G hG
    have : Nonempty C := ⟨⟨G, hG⟩⟩
    refine ⟨⨅ i : C, i.val, Ind.iInf (fun i ↦ hC i.property) hc.directedOn.directed_val,
      fun H hH ↦ iInf_le _ (⟨H, hH⟩ : C)⟩) _ (ind_comap_fst hh (cofinite : Filter ℕ))
  refine ⟨F, hF.trans ?_, hm⟩
  rw [le_cofinite_iff_compl_singleton_mem]
  intro z
  refine mem_comap.mpr ⟨_, (finite_singleton z.1).compl_mem_cofinite, ?_⟩
  exact fun x hx he ↦ hx (congrArg Prod.fst (show x = z from he))

private structure Block (h : Family) (F : Filter X) (A : Set X) where
  support : Finset Index
  value : Index → Option Bool
  large : Set X
  mem : large ∈ F
  avoid : ∀ z ∈ large, z ∈ pattern h Prod.snd support value → z ∉ A

private theorem has_block {h : Family} {F : Filter X} (hm : Minimal (Admissible h) F)
    (A : Set X) (hA : A ∉ F) : Nonempty (Block h F A) := by
  have hf : ¬Ind h Prod.snd (F ⊓ 𝓟 A) univ := fun he ↦
    hA (hm.2 he inf_le_left (mem_inf_of_right (mem_principal_self A)))
  simp only [Ind, not_forall] at hf
  obtain ⟨E, -, v, U, hU, hmiss⟩ := hf
  rw [mem_inf_principal] at hU
  exact ⟨⟨E, v, _, hU, fun z hz hp ha ↦ hmiss ⟨z, hz ha, hp⟩⟩⟩

private structure Data where
  h : Family
  F : Filter X
  free : F ≤ cofinite
  ind : Admissible h F
  block : ∀ A ∉ F, Block h F A

private theorem has_data : Nonempty Data := by
  obtain ⟨h, hh⟩ := independent
  obtain ⟨F, hf, hm⟩ := maximal hh
  exact ⟨⟨h, F, hf, hm.1, fun A hA ↦ Classical.choice (has_block hm A hA)⟩⟩

namespace Data

variable (d : Data)

private abbrev Cut := {t : Request // t.1 ∉ d.F ∧ t.2.1 ≠ t.2.2}

private def witness (i : d.Cut) := d.block i.val.1 i.property.1

private def level (i : d.Cut) := (d.witness i).support.sup Prod.fst + 1

private def key (i : d.Cut) : Index := (d.level i, i.val)

private theorem key_injective : Injective d.key :=
  fun _ _ h ↦ Subtype.ext (congrArg Prod.snd h)

private theorem fresh {i t : d.Cut} (ht : d.level i ≤ d.level t) :
    d.key t ∉ (d.witness i).support := by
  intro h
  have hle : d.level t ≤ (d.witness i).support.sup Prod.fst :=
    Finset.le_sup (f := Prod.fst) h
  exact Nat.not_succ_le_self _ (ht.trans hle)

open scoped Classical in
private def label (i : d.Cut) (z : X) : Option Bool :=
  if z = i.val.2.1 then some false
  else if z = i.val.2.2 then some true
  else if z ∈ i.val.1 then some ((d.h (d.key i) z.2).getD false)
  else d.h (d.key i) z.2

private def Raw (i : d.Cut) (z : X) (b : Option Bool) : Prop :=
  z ≠ i.val.2.1 ∧ z ≠ i.val.2.2 ∧ d.h (d.key i) z.2 = b

private theorem bit {i : d.Cut} {z : X} {b : Bool} (h : d.Raw i z (some b)) :
    d.label i z = some b := by
  obtain ⟨hx, hy, hc⟩ := h
  simp [label, hx, hy, hc]

private theorem boundary {i : d.Cut} {z : X} (hz : z ∉ i.val.1) (h : d.Raw i z none) :
    d.label i z = none := by
  obtain ⟨hx, hy, hc⟩ := h
  simp [label, hx, hy, hz, hc]

private theorem realize {S : Set X} (hS : S ∈ d.F) (E : Finset Index) (v : Index → Option Bool)
    (K : Finset d.Cut) (w : d.Cut → Option Bool) (hk : ∀ t ∈ K, d.key t ∉ E) :
    ∃ z ∈ S, z ∈ pattern d.h Prod.snd E v ∧ ∀ t ∈ K, d.Raw t z (w t) := by
  classical
  let bad := ((fun t : d.Cut ↦ t.val.2.1) '' (K : Set d.Cut)) ∪
    ((fun t : d.Cut ↦ t.val.2.2) '' (K : Set d.Cut))
  have hb : bad.Finite := (K.finite_toSet.image _).union (K.finite_toSet.image _)
  obtain ⟨z, ⟨hz, hn⟩, hp⟩ := d.ind (E ∪ K.image d.key) (subset_univ _)
    (fun j ↦ if j ∈ E then v j else Function.extend d.key w (fun _ ↦ none) j)
    _ (inter_mem hS (d.free hb.compl_mem_cofinite))
  refine ⟨z, hz, fun j hj ↦ ?_, fun t ht ↦ ⟨?_, ?_, ?_⟩⟩
  · simpa only [ite_eq_left hj] using hp j (Finset.mem_union_left _ hj)
  · exact fun e ↦ hn (Or.inl ⟨t, ht, e.symm⟩)
  · exact fun e ↦ hn (Or.inr ⟨t, ht, e.symm⟩)
  · simpa only [ite_eq_right (hk t ht), d.key_injective.extend_apply] using
      hp (d.key t) (Finset.mem_union_right _ (Finset.mem_image_of_mem d.key ht))

end Data

/-- A filter on a countable set and graded cuts separating every pair on every
set outside the filter. Filter members realize all finite bit patterns and may
also meet a prescribed boundary at or below the levels of those bits. -/
public theorem exists_cuts :
    ∃ (I : Type) (c : I → ℕ × ℕ → Option Bool) (r : I → ℕ) (F : Filter (ℕ × ℕ)),
      (∀ S ∈ F, Set.Nontrivial S) ∧
      (∀ S ∈ F, ∀ (K : Finset I) (v : I → Bool), ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t)) ∧
      (∀ S ∈ F, ∀ (i : I) (K : Finset I) (v : I → Bool), i ∉ K → (∀ t ∈ K, r i ≤ r t) →
        ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t)) ∧
      (∀ S ∉ F, ∀ x y, x ≠ y → ∃ i, c i x = some false ∧ c i y = some true ∧
        ∀ z ∈ S, (c i z).isSome) := by
  classical
  obtain ⟨d⟩ := has_data
  refine ⟨d.Cut, d.label, d.level, d.F, ?_, ?_, ?_, ?_⟩
  · intro S hS
    have : d.F.NeBot := d.ind.neBot
    obtain ⟨x, hx⟩ := d.F.nonempty_of_mem hS
    obtain ⟨y, hy, hn⟩ :=
      d.F.nonempty_of_mem (inter_mem hS (d.free (finite_singleton x).compl_mem_cofinite))
    exact ⟨y, hy, x, hx, hn⟩
  · intro S hS K v
    obtain ⟨z, hz, -, h⟩ := d.realize hS ∅ (fun _ ↦ none) K (fun t ↦ some (v t)) (by simp)
    exact ⟨z, hz, fun t ht ↦ d.bit (h t ht)⟩
  · intro S hS i K v hi hr
    let b := d.witness i
    have hk : ∀ t ∈ insert i K, d.key t ∉ b.support := by
      intro t ht
      rcases Finset.mem_insert.mp ht with rfl | ht
      · exact d.fresh le_rfl
      · exact d.fresh (hr t ht)
    obtain ⟨z, ⟨hz, hb⟩, hp, h⟩ := d.realize (inter_mem hS b.mem) b.support b.value
      (insert i K) (fun t ↦ if t = i then none else some (v t)) hk
    refine ⟨z, hz, d.boundary (b.avoid z hb hp) ?_, fun t ht ↦ d.bit ?_⟩
    · simpa only [ite_true, eq_self] using h i (Finset.mem_insert_self _ _)
    · have hn : t ≠ i := fun he ↦ hi (he ▸ ht)
      simpa only [ite_eq_right hn] using h t (Finset.mem_insert_of_mem ht)
  · intro S hS x y hxy
    let i : d.Cut := ⟨(S, x, y), hS, hxy⟩
    refine ⟨i, ?_, ?_, fun z hz ↦ ?_⟩
    · simp [Data.label, i]
    · simp [Data.label, i, hxy.symm]
    · simp [Data.label, i, hz]
      split_ifs <;> rfl

end TopologyByExample.FilterCuts

end
end _Consolidated_012

-- Source: TbeOp0375/Recursion.lean
section _Consolidated_013

/-!
# Pair-good ultrafilters over a given ultrafilter

An ultrafilter `p` on `J` is *pair-good* if every family of members of `p` indexed by pairs of
points of `J` is refined by a family indexed by points: `W a ∩ W b ⊆ G a b` for `a ≠ b`. Every
good ultrafilter in Keisler's sense is pair-good.

Given an ultrafilter `r` on an infinite set `B`, we build a pair-good ultrafilter on
`B × Set B` whose image under the first projection is `r`. This is Kunen's construction of good
ultrafilters (Kunen, *Ultrafilters and independent sets*, Trans. Amer. Math. Soc. 172 (1972),
Theorem 3.2), with three changes: the recursion starts from the pullback of `r` (the independent
functions depend only on the second coordinate); each stage decides one set and then refines one
family indexed by pairs (only when all its members are already present); and stages are
scheduled through a bijection `Stage ≃ Stage × Data`, so each datum recurs at arbitrarily late
stages, while König's theorem bounds the stages at which the members of a family appear.

The stage bookkeeping (histories, the past filter, the well-founded recursion) is adapted from
`TopologyByExample.Theorems.LinkedFilterRecursion`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- An ultrafilter is *pair-good* for an index type `ι` if every family of its members indexed
by pairs is refined by a family of members indexed by points. -/
def PairGood {K : Type} (p : Ultrafilter K) (ι : Type) : Prop :=
  ∀ G : ι → ι → Set K, (∀ a b, G a b ∈ p) →
    ∃ W : ι → Set K, (∀ a, W a ∈ p) ∧ ∀ a b, a ≠ b → W a ∩ W b ⊆ G a b

/-- Pair-goodness passes to index types that inject into the given one. -/
theorem PairGood.of_injective {K ι ι' : Type} {p : Ultrafilter K} (hp : PairGood p ι)
    (e : ι' → ι) (he : Function.Injective e) : PairGood p ι' := by
  classical
  intro G hG
  let G' : ι → ι → Set K := fun a b ↦
    if h : (∃ a', e a' = a) ∧ ∃ b', e b' = b then G h.1.choose h.2.choose else univ
  have hG' : ∀ a b, G' a b ∈ p := by
    intro a b
    simp only [G']
    split_ifs
    · exact hG _ _
    · exact univ_mem
  obtain ⟨W, hW, hWG⟩ := hp G' hG'
  refine ⟨fun a ↦ W (e a), fun a ↦ hW _, fun a b hab ↦ ?_⟩
  have hex : (∃ a', e a' = e a) ∧ ∃ b', e b' = e b := ⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩
  have := hWG (e a) (e b) (he.ne hab)
  simp only [G', dite_eq_left hex] at this
  rwa [he hex.1.choose_spec, he hex.2.choose_spec] at this

variable (B : Type) [Infinite B]

/-- The points of the new level: pairs of a point of `B` and a subset of `B`. -/
abbrev Pt := B × Set B

/-- Indices of the independent functions. -/
abbrev Idx := Set (Set B)

/-- The data handled at one stage: a set to decide and a family indexed by pairs. -/
abbrev Data := Set (Pt B ⊕ Pt B × Pt B × Pt B)

/-- The stages, indexed by the initial ordinal of cardinality `|Idx B|`. -/
abbrev Stage := (#(Idx B)).ord.ToType

instance : Infinite (Set B) :=
  Infinite.of_injective (fun b : B ↦ ({b} : Set B)) Set.singleton_injective

instance : Infinite (Pt B) := inferInstance

theorem card_pt : #(Pt B) = #(Set B) := by
  rw [mk_prod, lift_id, lift_id, mk_set]
  exact mul_eq_right (aleph0_le_mk _ |>.trans (cantor _).le) (cantor _).le (mk_ne_zero B)

omit [Infinite B] in
theorem card_prod3 (T : Type) [Infinite T] : #(T × T × T) = #T := by
  simp only [mk_prod, lift_id, mul_eq_self (aleph0_le_mk T)]

theorem card_data : #(Data B) = #(Idx B) := by
  have h3 : #(Pt B × Pt B × Pt B) = #(Pt B) := card_prod3 _
  have hs : #(Pt B ⊕ Pt B × Pt B × Pt B) = #(Set B) := by
    rw [mk_sum, lift_id, lift_id, h3, add_eq_self (aleph0_le_mk _), card_pt]
  rw [mk_set, mk_set, hs, mk_set]

theorem aleph0_lt_card_idx : ℵ₀ < #(Idx B) :=
  (aleph0_le_mk (Set B)).trans_lt (cantor _ |>.trans_eq (mk_set (α := Set B)).symm)

omit [Infinite B] in
theorem card_stage : #(Stage B) = #(Idx B) := mk_ord_toType _

omit [Infinite B] in
theorem card_Iio_stage (a : Stage B) : #(Iio a) < #(Idx B) := by
  have h : Cardinal.ord #(Stage B) = Ordinal.type (α := Stage B) (· < ·) := by
    rw [card_stage, Ordinal.type_toType]
  simpa only [card_stage] using Cardinal.mk_Iio_lt a h

theorem exists_fam : ∃ h : Idx B → Set B → Finset (Pt B), FunIndependent h :=
  exists_funIndependent (by rw [mk_finset_of_infinite, card_pt])

/-- A fixed independent family of `2^(2^|B|)` functions from `Set B` to `Finset (Pt B)`. -/
def fam : Idx B → Set B → Finset (Pt B) := (exists_fam B).choose

theorem fam_independent : FunIndependent (fam B) := (exists_fam B).choose_spec

/-- The set decoded from a datum. -/
def decodeA (d : Data B) : Set (Pt B) := {x | Sum.inl x ∈ d}

/-- The family indexed by pairs decoded from a datum. -/
def decodeG (d : Data B) (a b : Pt B) : Set (Pt B) := {x | Sum.inr (a, b, x) ∈ d}

theorem exists_schedule_equiv : Nonempty (Stage B ≃ Stage B × Data B) := by
  rw [← Cardinal.eq, mk_prod, lift_id, lift_id, card_stage, card_data,
    mul_eq_self (aleph0_lt_card_idx B).le]

/-- The schedule: each datum is handled at arbitrarily late stages. -/
def schedule (a : Stage B) : Data B := ((exists_schedule_equiv B).some a).2

theorem schedule_cofinal (d : Data B) (a : Stage B) : ∃ b, a < b ∧ schedule B b = d := by
  classical
  let e := (exists_schedule_equiv B).some
  by_contra hc
  push Not at hc
  have hsub : range (fun c : Stage B ↦ e.symm (c, d)) ⊆ Iic a := by
    rintro _ ⟨c, rfl⟩
    by_contra hlt
    exact hc _ (lt_of_not_ge hlt) (by simp [schedule, e])
  have hinj : Function.Injective fun c : Stage B ↦ e.symm (c, d) := by
    intro c c' h
    simpa using e.symm.injective h
  have h1 := mk_le_mk_of_subset hsub
  rw [mk_range_eq _ hinj, card_stage, ← insert_Iio] at h1
  have h2 : #(insert a (Iio a) : Set (Stage B)) < #(Idx B) := by
    refine (mk_insert_le).trans_lt ?_
    exact add_lt_of_lt (aleph0_lt_card_idx B).le (card_Iio_stage B a)
      (one_lt_aleph0.trans (aleph0_lt_card_idx B))
  exact h1.not_gt h2

/-- The data retained after one stage. -/
structure StageData where
  /-- The filter after this stage. -/
  filter : Filter (Pt B)
  /-- The finitely many functions consumed at this stage. -/
  spent : Finset (Idx B)

variable {B} (r : Ultrafilter B)

/-- The starting filter: the pullback of `r` along the first projection. -/
def initial : Filter (Pt B) := comap Prod.fst (r : Filter B)

/-- The functions consumed strictly before the current stage. -/
def usedBefore {a : Stage B} (old : Iio a → StageData B) : Set (Idx B) :=
  ⋃ b : Iio a, ((old b).spent : Set (Idx B))

theorem card_usedBefore_lt {a : Stage B} (old : Iio a → StageData B) :
    #(usedBefore old) < #(Idx B) := by
  have hb : #(usedBefore old) ≤ #(Iio a) * ℵ₀ :=
    (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun _ ↦ (Finset.finite_toSet _).lt_aleph0.le))
  exact hb.trans_lt (mul_lt_of_lt (aleph0_lt_card_idx B).le (card_Iio_stage B a)
    (aleph0_lt_card_idx B))

/-- The invariants needed from an earlier history. -/
structure GoodHistory {a : Stage B} (old : Iio a → StageData B) : Prop where
  /-- Every earlier filter extends the initial filter. -/
  extends_initial : ∀ b, (old b).filter ≤ initial r
  /-- Later filters extend earlier filters. -/
  antitone : ∀ b c, b ≤ c → (old c).filter ≤ (old b).filter
  /-- Every earlier filter supports all functions still available now. -/
  independent : ∀ b, Ind (fam B) Prod.snd (old b).filter (usedBefore old)ᶜ

/-- The filter generated by the initial filter and the earlier chain. -/
def pastFilter {a : Stage B} (old : Iio a → StageData B) : Filter (Pt B) :=
  ⨅ b : Option (Iio a), b.elim (initial r) (fun b ↦ (old b).filter)

variable {r}

theorem GoodHistory.directed {a : Stage B} {old : Iio a → StageData B}
    (h : GoodHistory r old) :
    Directed (· ≥ ·) (fun b : Option (Iio a) ↦ b.elim (initial r) (fun b ↦ (old b).filter)) := by
  intro b c
  cases b with
  | none =>
    cases c with
    | none => exact ⟨none, le_rfl, le_rfl⟩
    | some c => exact ⟨some c, h.extends_initial c, le_rfl⟩
  | some b =>
    cases c with
    | none => exact ⟨some b, le_rfl, h.extends_initial b⟩
    | some c =>
      rcases le_total b c with hbc | hcb
      · exact ⟨some c, h.antitone b c hbc, le_rfl⟩
      · exact ⟨some b, le_rfl, h.antitone c b hcb⟩

theorem GoodHistory.past_independent {a : Stage B} {old : Iio a → StageData B}
    (h : GoodHistory r old) : Ind (fam B) Prod.snd (pastFilter r old) (usedBefore old)ᶜ := by
  apply Ind.iInf _ h.directed
  intro b
  cases b with
  | none => exact (ind_comap_fst (fam_independent B) (r : Filter B)).mono (subset_univ _)
  | some b => exact h.independent b

variable (r)

/-- The guarantees supplied by one completed stage. -/
structure StepProperty (a : Stage B) (old : Iio a → StageData B) (d : StageData B) : Prop where
  /-- The new filter extends the past filter. -/
  le_past : d.filter ≤ pastFilter r old
  /-- All remaining functions are independent. -/
  independent : Ind (fam B) Prod.snd d.filter (usedBefore old ∪ (d.spent : Set (Idx B)))ᶜ
  /-- The scheduled set has been decided. -/
  decided : decodeA B (schedule B a) ∈ d.filter ∨ (decodeA B (schedule B a))ᶜ ∈ d.filter
  /-- The scheduled family has been refined if all its members were present. -/
  refined : (∀ x y, decodeG B (schedule B a) x y ∈ pastFilter r old) →
    ∃ W : Pt B → Set (Pt B), (∀ x, W x ∈ d.filter) ∧
      ∀ x y, x ≠ y → W x ∩ W y ⊆ decodeG B (schedule B a) x y

theorem exists_step (a : Stage B) (old : Iio a → StageData B) (h : GoodHistory r old) :
    ∃ d : StageData B, StepProperty r a old d := by
  classical
  obtain ⟨F₁, hF₁, E, hE, hdec, hI₁⟩ := h.past_independent.decide (decodeA B (schedule B a))
  by_cases hG : ∀ x y, decodeG B (schedule B a) x y ∈ F₁
  · have hsmall : #↥(usedBefore old ∪ (E : Set (Idx B))) < #(Idx B) :=
      (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_lt_card_idx B).le
        (card_usedBefore_lt old) ((Finset.finite_toSet E).lt_aleph0.trans
          (aleph0_lt_card_idx B)))
    obtain ⟨φ₀, hφ₀⟩ : (usedBefore old ∪ (E : Set (Idx B)))ᶜ.Nonempty := by
      by_contra hn
      rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hn
      have := mk_le_mk_of_subset (subset_univ (usedBefore old ∪ (E : Set (Idx B))))
      rw [hn, mk_univ] at hsmall
      exact hsmall.false
    have hφ₀' : φ₀ ∈ (usedBefore old)ᶜ \ (E : Set (Idx B)) := by
      simpa [not_or] using hφ₀
    obtain ⟨F₂, hF₂, W, hW, hWG, hI₂⟩ := hI₁.refine hφ₀' _ hG
    refine ⟨⟨F₂, insert φ₀ E⟩, hF₂.trans hF₁, hI₂.mono ?_, ?_, fun _ ↦ ⟨W, hW, hWG⟩⟩
    · intro φ hφ
      simp only [Finset.coe_insert, mem_compl_iff, mem_union, mem_insert_iff, not_or] at hφ
      exact ⟨⟨hφ.1, hφ.2.2⟩, hφ.2.1⟩
    · rcases hdec with hA | hA
      · exact Or.inl (hF₂ hA)
      · exact Or.inr (hF₂ hA)
  · refine ⟨⟨F₁, E⟩, hF₁, hI₁.mono ?_, hdec, fun hpast ↦ ?_⟩
    · intro φ hφ
      simp only [mem_compl_iff, mem_union, not_or] at hφ
      exact ⟨hφ.1, hφ.2⟩
    · exact absurd (fun x y ↦ hF₁ (hpast x y)) hG

/-- One recursion step; the fallback is unused on the constructed valid history. -/
def step (a : Stage B) (old : Iio a → StageData B) : StageData B := by
  classical
  exact if h : GoodHistory r old then (exists_step r a old h).choose else ⟨initial r, ∅⟩

theorem step_spec (a : Stage B) (old : Iio a → StageData B) (h : GoodHistory r old) :
    StepProperty r a old (step r a old) := by
  simpa only [step, dite_eq_left h] using (exists_step r a old h).choose_spec

/-- The sequence of filter extensions. -/
def stages : Stage B → StageData B :=
  wellFounded_lt.fix fun a old ↦ step r a (fun b : Iio a ↦ old b b.property)

theorem stages_eq (a : Stage B) : stages r a = step r a (fun b : Iio a ↦ stages r b) := by
  rw [stages, WellFounded.fix_eq]

omit [Infinite B] in
theorem pastFilter_le_initial {a : Stage B} (old : Iio a → StageData B) :
    pastFilter r old ≤ initial r :=
  iInf_le _ none

omit [Infinite B] in
theorem pastFilter_le {a : Stage B} (old : Iio a → StageData B) (b : Iio a) :
    pastFilter r old ≤ (old b).filter :=
  iInf_le (fun b : Option (Iio a) ↦ b.elim (initial r) (fun b ↦ (old b).filter)) (some b)

theorem stages_spec (a : Stage B) :
    StepProperty r a (fun b : Iio a ↦ stages r b) (stages r a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage B → Stage B → Prop)).induction
    with
  | h a ih =>
    have hh : GoodHistory r (fun b : Iio a ↦ stages r b) := by
      constructor
      · intro b
        exact (ih b b.property).le_past.trans (pastFilter_le_initial r _)
      · intro b c hbc
        rcases lt_or_eq_of_le hbc with hbc | rfl
        · exact (ih c c.property).le_past.trans (pastFilter_le r _ ⟨b, hbc⟩)
        · exact le_rfl
      · intro b
        apply (ih b b.property).independent.mono
        intro x hx hbad
        rcases hbad with hbad | hbad
        · obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          have hca : (c.val : Stage B) < a :=
            lt_trans (show (c.val : Stage B) < b.val from c.property) b.property
          exact hx (mem_iUnion.mpr ⟨⟨c, hca⟩, hc⟩)
        · exact hx (mem_iUnion.mpr ⟨b, hbad⟩)
    rw [stages_eq r a]
    exact step_spec r a _ hh

theorem stages_antitone : Antitone (fun a ↦ (stages r a).filter) := by
  intro a b hab
  rcases lt_or_eq_of_le hab with hab | rfl
  · exact (stages_spec r b).le_past.trans (pastFilter_le r _ ⟨a, hab⟩)
  · exact le_rfl

instance : Nonempty (Stage B) := by
  rw [← Cardinal.mk_ne_zero_iff, card_stage]
  exact (aleph0_lt_card_idx B).ne_bot

/-- The final filter. -/
def result : Filter (Pt B) := ⨅ a, (stages r a).filter

theorem result_neBot : NeBot (result r) := by
  apply iInf_neBot_of_directed' (stages_antitone r).directed_ge
  intro a
  have := (stages_spec r a).independent
  exact this.neBot

theorem result_le_initial : result r ≤ initial r :=
  (iInf_le _ (Classical.arbitrary (Stage B))).trans
    ((stages_spec r _).le_past.trans (pastFilter_le_initial r _))

theorem result_decides (A : Set (Pt B)) : A ∈ result r ∨ Aᶜ ∈ result r := by
  obtain ⟨a, -, ha⟩ := schedule_cofinal B (Sum.inl '' A) (Classical.arbitrary _)
  have hA : decodeA B (schedule B a) = A := by
    ext x; simp [decodeA, ha]
  have hle : result r ≤ (stages r a).filter := iInf_le _ a
  rcases (stages_spec r a).decided with h | h <;> rw [hA] at h
  · exact Or.inl (hle h)
  · exact Or.inr (hle h)

/-- The constructed ultrafilter. -/
def goodExt : Ultrafilter (Pt B) :=
  Ultrafilter.ofComplNotMemIff (result r) fun s ↦ by
    have := result_neBot r
    constructor
    · intro hs
      exact (result_decides r s).resolve_right hs
    · intro hs hsc
      exact (result r).empty_notMem (by simpa using inter_mem hs hsc) |> fun h ↦ h.elim

theorem mem_goodExt {s : Set (Pt B)} : s ∈ goodExt r ↔ s ∈ result r := Iff.rfl

theorem goodExt_map_fst : (goodExt r).map Prod.fst = r := by
  apply Ultrafilter.coe_le_coe.mp
  rw [Ultrafilter.coe_map, map_le_iff_le_comap]
  exact result_le_initial r

theorem goodExt_pairGood : PairGood (goodExt r) (Pt B) := by
  classical
  intro G hG
  have hd : Directed (· ≥ ·) fun a ↦ (stages r a).filter := (stages_antitone r).directed_ge
  have hξ : ∀ xy : Pt B × Pt B, ∃ a, G xy.1 xy.2 ∈ (stages r a).filter := fun xy ↦
    (mem_iInf_of_directed hd _).mp (hG xy.1 xy.2)
  choose ξ hξ using hξ
  have hnc : ¬ IsCofinal (range ξ) := by
    intro hc
    have h1 := Order.cof_le hc
    rw [Ordinal.cof_toType] at h1
    have h2 : #(range ξ) < (#(Idx B)).ord.cof := by
      refine mk_range_le.trans_lt ?_
      rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk _), card_pt, mk_set (α := Set B)]
      exact lt_cof_ord_power (aleph0_le_mk _) one_lt_two
    exact h1.not_gt h2
  obtain ⟨a₀, ha₀⟩ := BddAbove.of_not_isCofinal hnc
  let d : Data B := Sum.inr '' {t : Pt B × Pt B × Pt B | t.2.2 ∈ G t.1 t.2.1}
  obtain ⟨b, hab, hb⟩ := schedule_cofinal B d a₀
  have hG' : decodeG B (schedule B b) = G := by
    ext x y z; simp [decodeG, hb, d]
  have hpast : ∀ x y, decodeG B (schedule B b) x y ∈
      pastFilter r (fun c : Iio b ↦ stages r c) := by
    intro x y
    rw [hG']
    have hlt : ξ (x, y) < b := lt_of_le_of_lt (ha₀ ⟨(x, y), rfl⟩) hab
    exact pastFilter_le r _ ⟨ξ (x, y), hlt⟩ (hξ (x, y))
  obtain ⟨W, hW, hWG⟩ := (stages_spec r b).refined hpast
  rw [hG'] at hWG
  exact ⟨W, fun x ↦ (iInf_le _ b : result r ≤ _) (hW x), hWG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end
end _Consolidated_013

-- Source: TbeOp0461/Decay.lean
section _Consolidated_014

/-!
# Decay of Thom's words under a length function

A *Thom length* on a group `H` is a function `ℓ : H → ℝ` with `0 ≤ ℓ ≤ 2`, invariant under
conjugation, subadditive, and with `ℓ ⁅g, h⁆ ≤ 2 ℓ(g) ℓ(h)`. The function `u ↦ ‖1 - u‖` on a unitary
group is the motivating example (Lemma 2.1 of A. Thom, *Convergent sequences in discrete groups*,
Canad. Math. Bull. 56 (2013)).

For a homomorphism `ρ : F₂ → H` the numbers `x n k = ℓ (ρ (thomWord n k))` satisfy
`x (n + 1) k ≤ 4 x n (k - 1) · x n k · x n (k + 1)`. Following the proof of Thom's Proposition 3.1,
smallness of one `x n₀ k₀` spreads in `k` and decays geometrically in `n`
(`spread_of_small`). We use a single two-step estimate `x (n + 2) k ≤ 2¹¹ (x n k')²` for
`|k - k'| ≤ 1` in place of Thom's separate spreading and decay estimates; the threshold becomes
`2⁻¹²` and the decay rate `1/2` per two steps.

The main result `thomLength_le` says: if `ℓ (ρ a ^ m) ≤ 2⁻¹²` for some `1 ≤ m ≤ q`, then
`ℓ (ρ (thomWord (2 j) 0)) ≤ 2⁻¹² / 2 ^ j` for every `j ≥ q`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open FreeGroup
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- A *Thom length* on a group: values in `[0, 2]`, conjugation invariant, subadditive, and with
the commutator estimate `ℓ ⁅g, h⁆ ≤ 2 ℓ(g) ℓ(h)`. -/
structure IsThomLength {H : Type*} [Group H] (ℓ : H → ℝ) : Prop where
  /-- Lengths are nonnegative. -/
  nonneg : ∀ g, 0 ≤ ℓ g
  /-- Lengths are at most `2`. -/
  le_two : ∀ g, ℓ g ≤ 2
  /-- Lengths are invariant under conjugation. -/
  conj : ∀ g h, ℓ (g * h * g⁻¹) = ℓ h
  /-- Lengths are subadditive. -/
  mul_le : ∀ g h, ℓ (g * h) ≤ ℓ g + ℓ h
  /-- The commutator estimate. -/
  comm : ∀ g h, ℓ ⁅g, h⁆ ≤ 2 * ℓ g * ℓ h

section Real

variable {x : ℕ → ℤ → ℝ}

/-- One step of the recursion bounds `x (n + 1) j` by `16 x n k'` when `|j - k'| ≤ 1`. -/
theorem one_step (h0 : ∀ n k, 0 ≤ x n k) (h2 : ∀ n k, x n k ≤ 2)
    (hrec : ∀ n k, x (n + 1) k ≤ 4 * x n (k - 1) * x n k * x n (k + 1))
    {n : ℕ} {j k' : ℤ} (hj : |j - k'| ≤ 1) : x (n + 1) j ≤ 16 * x n k' := by
  have hr := hrec n j
  have a := h0 n (j - 1); have b := h0 n j; have c := h0 n (j + 1)
  have a' := h2 n (j - 1); have b' := h2 n j; have c' := h2 n (j + 1)
  rcases abs_le.1 hj with ⟨hl, hu⟩
  have : j = k' - 1 ∨ j = k' ∨ j = k' + 1 := by omega
  rcases this with rfl | rfl | rfl
  · simp only [sub_add_cancel] at hr c c'
    nlinarith [mul_nonneg a b, mul_le_mul_of_nonneg_left a' b]
  · nlinarith [mul_nonneg a c, mul_le_mul_of_nonneg_right a' c, mul_nonneg b c]
  · simp only [add_sub_cancel_right] at hr a a'
    nlinarith [mul_nonneg b c, mul_le_mul_of_nonneg_right b' c]

/-- Two steps of the recursion: `x (n + 2) k ≤ 2¹¹ (x n k')²` when `|k - k'| ≤ 1`. -/
theorem two_step (h0 : ∀ n k, 0 ≤ x n k) (h2 : ∀ n k, x n k ≤ 2)
    (hrec : ∀ n k, x (n + 1) k ≤ 4 * x n (k - 1) * x n k * x n (k + 1))
    {n : ℕ} {k k' : ℤ} (hk : |k - k'| ≤ 1) : x (n + 2) k ≤ 2 ^ 11 * x n k' ^ 2 := by
  have hr := hrec (n + 1) k
  have os := fun j (hj : |j - k'| ≤ 1) => one_step h0 h2 hrec (n := n) hj
  have hx := h0 n k'
  have a := h0 (n + 1) (k - 1); have b := h0 (n + 1) k; have c := h0 (n + 1) (k + 1)
  have a' := h2 (n + 1) (k - 1); have c' := h2 (n + 1) (k + 1)
  have hb := os k hk
  rcases abs_le.1 hk with ⟨hl, hu⟩
  have : k = k' - 1 ∨ k = k' ∨ k = k' + 1 := by omega
  rcases this with rfl | rfl | rfl
  · have hc := os (k' - 1 + 1) (by simp)
    -- `x (n+1) (k'-2) ≤ 2`, `x (n+1) (k'-1) ≤ 16 x`, `x (n+1) k' ≤ 16 x`
    have e1 : 4 * x (n + 1) (k' - 1 - 1) * x (n + 1) (k' - 1) ≤ 8 * (16 * x n k') := by
      nlinarith [mul_le_mul_of_nonneg_left hb a]
    nlinarith [mul_le_mul e1 hc c (by positivity)]
  · have ha := os (k - 1) (by simp)
    have e1 : 4 * x (n + 1) (k - 1) * x (n + 1) k ≤ 4 * (16 * x n k) * (16 * x n k) := by
      have := mul_le_mul ha hb b (by positivity)
      nlinarith
    nlinarith [mul_le_mul e1 c' c (by positivity)]
  · have ha := os (k' + 1 - 1) (by simp)
    have e1 : 4 * x (n + 1) (k' + 1 - 1) * x (n + 1) (k' + 1) ≤
        4 * (16 * x n k') * (16 * x n k') := by
      have := mul_le_mul ha hb b (by positivity)
      nlinarith
    nlinarith [mul_le_mul e1 c' c (by positivity)]

/-- **Spreading and decay.** If `x n₀ k₀ ≤ 2⁻¹²`, then `x (n₀ + 2 j) k ≤ 2⁻¹² / 2 ^ j` whenever
`|k - k₀| ≤ j`. -/
theorem spread_of_small (h0 : ∀ n k, 0 ≤ x n k) (h2 : ∀ n k, x n k ≤ 2)
    (hrec : ∀ n k, x (n + 1) k ≤ 4 * x n (k - 1) * x n k * x n (k + 1))
    {n₀ : ℕ} {k₀ : ℤ} (hs : x n₀ k₀ ≤ (2 ^ 12)⁻¹) :
    ∀ j : ℕ, ∀ k : ℤ, |k - k₀| ≤ j → x (n₀ + 2 * j) k ≤ (2 ^ 12)⁻¹ / 2 ^ j := by
  intro j
  induction j with
  | zero =>
    intro k hk
    have : k = k₀ := by simpa [sub_eq_zero] using hk
    subst this
    simpa using hs
  | succ j ih =>
    intro k hk
    obtain ⟨k', hk'₀, hkk'⟩ : ∃ k', |k' - k₀| ≤ j ∧ |k - k'| ≤ 1 := by
      rcases abs_le.1 hk with ⟨hl, hu⟩
      push_cast at hl hu
      by_cases h1 : k - k₀ ≤ -(j : ℤ) - 1
      · exact ⟨k + 1, abs_le.2 ⟨by omega, by omega⟩, abs_le.2 ⟨by omega, by omega⟩⟩
      · by_cases h3 : (j : ℤ) + 1 ≤ k - k₀
        · exact ⟨k - 1, abs_le.2 ⟨by omega, by omega⟩, abs_le.2 ⟨by omega, by omega⟩⟩
        · exact ⟨k, abs_le.2 ⟨by omega, by omega⟩, by simp⟩
    have hx := ih k' hk'₀
    have hx0 := h0 (n₀ + 2 * j) k'
    have hts := two_step h0 h2 hrec (n := n₀ + 2 * j) hkk'
    have hpow : (0 : ℝ) < 2 ^ j := by positivity
    have hsmall : x (n₀ + 2 * j) k' ≤ (2 ^ 12)⁻¹ := by
      refine hx.trans ?_
      rw [div_le_iff₀ hpow]
      have : (1 : ℝ) ≤ 2 ^ j := one_le_pow₀ (by norm_num)
      nlinarith
    have e : n₀ + 2 * (j + 1) = n₀ + 2 * j + 2 := by ring
    rw [e]
    calc x (n₀ + 2 * j + 2) k ≤ 2 ^ 11 * x (n₀ + 2 * j) k' ^ 2 := hts
      _ ≤ 2 ^ 11 * ((2 ^ 12)⁻¹ * x (n₀ + 2 * j) k') := by
          rw [sq]; gcongr
      _ = x (n₀ + 2 * j) k' / 2 := by ring
      _ ≤ (2 ^ 12)⁻¹ / 2 ^ j / 2 := by gcongr
      _ = (2 ^ 12)⁻¹ / 2 ^ (j + 1) := by rw [pow_succ]; ring

end Real

section Group

variable {H : Type*} [Group H] {ℓ : H → ℝ}

/-- The commutator estimate for a double commutator. -/
theorem IsThomLength.comm_comm (hℓ : IsThomLength ℓ) (g h k : H) :
    ℓ ⁅⁅g, h⁆, k⁆ ≤ 4 * ℓ g * ℓ h * ℓ k := by
  have h1 := hℓ.comm ⁅g, h⁆ k
  have h2 := hℓ.comm g h
  have := hℓ.nonneg k
  nlinarith

/-- The recursion estimate for Thom's words. -/
theorem thomLength_rec (hℓ : IsThomLength ℓ) (ρ : FreeGroup (Fin 2) →* H) (n : ℕ) (k : ℤ) :
    ℓ (ρ (thomWord (n + 1) k)) ≤ 4 * ℓ (ρ (thomWord n (k - 1))) * ℓ (ρ (thomWord n k)) *
      ℓ (ρ (thomWord n (k + 1))) := by
  rw [thomWord_succ, _root_.map_mul, _root_.map_mul, _root_.map_inv, hℓ.conj]
  simp only [commutatorElement_def, _root_.map_mul, _root_.map_inv]
  exact hℓ.comm_comm _ _ _

/-- The base words: `ℓ (ρ (thomWord 0 k)) = ℓ (ρ a ^ e(k))`. -/
theorem thomLength_zero (hℓ : IsThomLength ℓ) (ρ : FreeGroup (Fin 2) →* H) (k : ℤ) :
    ℓ (ρ (thomWord 0 k)) = ℓ (ρ (of 0) ^ baseExp k) := by
  rw [thomWord_zero, _root_.map_mul, _root_.map_mul, _root_.map_inv, hℓ.conj, _root_.map_pow]

/-- **Thom's estimate (uniform form).** If `ℓ (ρ a ^ m) ≤ 2⁻¹²` for some `1 ≤ m ≤ q`, then
`ℓ (ρ (thomWord (2 j) 0)) ≤ 2⁻¹² / 2 ^ j` for all `j ≥ q`. -/
theorem thomLength_le (hℓ : IsThomLength ℓ) (ρ : FreeGroup (Fin 2) →* H) {q m : ℕ}
    (hm1 : 1 ≤ m) (hmq : m ≤ q) (hsmall : ℓ (ρ (of 0) ^ m) ≤ (2 ^ 12)⁻¹) {j : ℕ} (hj : q ≤ j) :
    ℓ (ρ (thomWord (2 * j) 0)) ≤ (2 ^ 12)⁻¹ / 2 ^ j := by
  set x : ℕ → ℤ → ℝ := fun n k => ℓ (ρ (thomWord n k))
  have hs : x 0 m ≤ (2 ^ 12)⁻¹ := by
    simp only [x]
    rw [thomLength_zero hℓ]
    have : baseExp (m : ℤ) = m := by
      have := baseExp_of_pos (k := (m : ℤ)) (by exact_mod_cast hm1)
      exact_mod_cast this
    rwa [this]
  have := spread_of_small (x := x) (fun _ _ => hℓ.nonneg _) (fun _ _ => hℓ.le_two _)
    (fun n k => thomLength_rec hℓ ρ n k) hs j 0 (by
      rw [zero_sub, abs_neg, Nat.abs_cast]; exact_mod_cast hmq.trans hj)
  simpa [x] using this

end Group

end TopologyByExample.OpenProblems.Solutions.TbeOp0461

end
end _Consolidated_014

-- Source: TbeOp0465/Group.lean
section _Consolidated_015

/-!
# The acting group: lifted shifts of the slots

A *slot* is a quintuple `(x, y, n, s, k)` naming the chain of points `fan x y n (Pos.slot s k j)`,
`j : ℤ`. A shift assignment `a : Slot → ℤ` acts on `Pt` by `lift a`: it shifts the index `j` of
every point of the slot `(x, y, n, s, k)` by `a (x, y, n, s, k)` and transports every double fan
along with its base points (`lift a (fan x y n p) = fan (lift a x) (lift a y) n _`). This is a
version of the generalized wreath products of Pestov (*A topological transformation group
without non-trivial equivariant compactifications*, Adv. Math. 311 (2017), §§4.3–5.1), here
obtained in one step for the whole union of the stages.

The maps `lift a` are bijections (`liftPerm`), closed under composition and inverses, so they form
a subgroup `Gsub` of `Equiv.Perm Pt`. As in Pestov §3.4 and §5.1, `Gsub` carries the topology of
pointwise convergence on `Pt` viewed as a discrete space; it is a Hausdorff topological group,
and every neighbourhood of the identity contains the pointwise stabilizer of a finite set
(`exists_finset_of_mem_nhds_one`).

The single shift `shiftElt sl d` moves the slot `sl` by `d` and fixes every point whose term does
not involve `sl` (`shiftElt_apply_of_not_mem`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

open Pt

/-- A slot `(x, y, n, s, k)`: the chain of points `fan x y n (Pos.slot s k j)`, `j : ℤ`. -/
abbrev Slot := Pt × Pt × ℕ × Bool × ℕ

/-- Shift the index of a slot position by `e s k`; other positions are unchanged. -/
def shiftPos (e : Bool → ℕ → ℤ) : Pos → Pos
  | .slot s k j => .slot s k (j + e s k)
  | p => p

theorem shiftPos_shiftPos (e e' : Bool → ℕ → ℤ) (p : Pos) :
    shiftPos e (shiftPos e' p) = shiftPos (fun s k => e' s k + e s k) p := by
  cases p <;> simp [shiftPos, add_assoc]

theorem shiftPos_eq_self {e : Bool → ℕ → ℤ} (p : Pos)
    (h : ∀ s k j, p = .slot s k j → e s k = 0) : shiftPos e p = p := by
  cases p with
  | slot s k j => simp [shiftPos, h s k j rfl]
  | _ => rfl

/-- The action of a shift assignment on `Pt`. -/
def lift (a : Slot → ℤ) : Pt → Pt
  | .base b => .base b
  | .fan x y n p => .fan (lift a x) (lift a y) n (shiftPos (fun s k => a (x, y, n, s, k)) p)

/-- The inverse of `lift a`. -/
def liftInv (a : Slot → ℤ) : Pt → Pt
  | .base b => .base b
  | .fan x y n p => .fan (liftInv a x) (liftInv a y) n
      (shiftPos (fun s k => -a (liftInv a x, liftInv a y, n, s, k)) p)

theorem lift_fan (a : Slot → ℤ) (x y : Pt) (n : ℕ) (p : Pos) :
    lift a (.fan x y n p) =
      .fan (lift a x) (lift a y) n (shiftPos (fun s k => a (x, y, n, s, k)) p) := rfl

theorem lift_liftInv (a : Slot → ℤ) (q : Pt) : lift a (liftInv a q) = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [liftInv, lift, ihx, ihy, shiftPos_shiftPos, neg_add_cancel]
    rw [shiftPos_eq_self]
    intro s k j _; rfl

theorem liftInv_lift (a : Slot → ℤ) (q : Pt) : liftInv a (lift a q) = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [liftInv, lift, ihx, ihy, shiftPos_shiftPos, add_neg_cancel]
    rw [shiftPos_eq_self]
    intro s k j _; rfl

theorem lift_zero (q : Pt) : lift 0 q = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [lift, ihx, ihy]
    rw [shiftPos_eq_self]
    intro s k j _; rfl

/-- The shift assignment of a composite `lift a ∘ lift b`. -/
def compA (a b : Slot → ℤ) : Slot → ℤ := fun t =>
  b t + a (lift b t.1, lift b t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2)

theorem lift_lift (a b : Slot → ℤ) (q : Pt) : lift a (lift b q) = lift (compA a b) q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [lift, ihx, ihy, shiftPos_shiftPos]
    rfl

/-- The shift assignment of the inverse `liftInv a`. -/
def invA (a : Slot → ℤ) : Slot → ℤ := fun t =>
  -a (liftInv a t.1, liftInv a t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2)

theorem liftInv_eq_lift (a : Slot → ℤ) (q : Pt) : liftInv a q = lift (invA a) q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [liftInv, lift, ← ihx, ← ihy]
    rfl

/-- `lift a` as a permutation of `Pt`. -/
def liftPerm (a : Slot → ℤ) : Equiv.Perm Pt where
  toFun := lift a
  invFun := liftInv a
  left_inv := liftInv_lift a
  right_inv := lift_liftInv a

/-- The acting group: all permutations of the form `lift a`. -/
def Gsub : Subgroup (Equiv.Perm Pt) where
  carrier := {σ | ∃ a, ⇑σ = lift a}
  one_mem' := ⟨0, funext fun q => (lift_zero q).symm⟩
  mul_mem' := by
    rintro σ τ ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨compA a b, funext fun q => ?_⟩
    simp only [Equiv.Perm.coe_mul, Function.comp_apply, ha, hb, lift_lift]
  inv_mem' := by
    rintro σ ⟨a, ha⟩
    refine ⟨invA a, funext fun q => ?_⟩
    rw [← liftInv_eq_lift, Equiv.Perm.inv_def, Equiv.symm_apply_eq, ha, lift_liftInv]

theorem exists_lift (g : Gsub) : ∃ a, ⇑(g : Equiv.Perm Pt) = lift a := g.property

/-- The element `lift a` of the acting group. -/
def liftElt (a : Slot → ℤ) : Gsub := ⟨liftPerm a, a, rfl⟩

theorem liftElt_apply (a : Slot → ℤ) (q : Pt) :
    ((liftElt a : Gsub) : Equiv.Perm Pt) q = lift a q := rfl

/-! ### The topology of pointwise convergence -/

/-- A copy of `Pt`, to be given the discrete topology. -/
structure Dsc where
  /-- The underlying point. -/
  pt : Pt

instance : TopologicalSpace Dsc := ⊥

instance : DiscreteTopology Dsc := ⟨rfl⟩

/-- The evaluation map of the acting group into `Pt → Dsc`. -/
def ev (σ : Gsub) : Pt → Dsc := fun p => ⟨(σ : Equiv.Perm Pt) p⟩

/-- The topology of pointwise convergence on `Pt` viewed as discrete. -/
instance : TopologicalSpace Gsub := TopologicalSpace.induced ev inferInstance

theorem continuous_ev : Continuous (ev : Gsub → Pt → Dsc) := continuous_induced_dom

theorem continuous_ev_apply (p : Pt) : Continuous fun σ : Gsub => ev σ p :=
  (continuous_apply p).comp continuous_ev

theorem isOpen_setOf_apply_eq (p q : Pt) :
    IsOpen {σ : Gsub | (σ : Equiv.Perm Pt) p = q} := by
  have : {σ : Gsub | (σ : Equiv.Perm Pt) p = q} = (fun σ => ev σ p) ⁻¹' {⟨q⟩} := by
    ext σ; simp [ev]
  rw [this]
  exact (continuous_ev_apply p).isOpen_preimage _ (isOpen_discrete _)

theorem ev_injective : Function.Injective ev := by
  intro σ τ h
  apply Subtype.ext
  apply Equiv.ext
  intro p
  exact congrArg Dsc.pt (congrFun h p)

instance : T2Space Gsub := T2Space.of_injective_continuous ev_injective continuous_induced_dom

instance : IsTopologicalGroup Gsub where
  continuous_mul := by
    refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
    refine continuous_discrete_rng.2 fun r => ?_
    rw [isOpen_iff_forall_mem_open]
    rintro ⟨σ, τ⟩ h
    refine ⟨{σ' : Gsub | (σ' : Equiv.Perm Pt) ((τ : Equiv.Perm Pt) p) = r.pt} ×ˢ
      {τ' : Gsub | (τ' : Equiv.Perm Pt) p = (τ : Equiv.Perm Pt) p}, ?_,
      (isOpen_setOf_apply_eq _ _).prod (isOpen_setOf_apply_eq _ _), ?_, rfl⟩
    · rintro ⟨σ', τ'⟩ ⟨h1, h2⟩
      simp only [Set.mem_ofPred_eq] at h1 h2
      change (⟨((σ' * τ' : Gsub) : Equiv.Perm Pt) p⟩ : Dsc) = r
      rw [Subgroup.coe_mul, Equiv.Perm.mul_apply, h2, h1]
    · change (⟨((σ * τ : Gsub) : Equiv.Perm Pt) p⟩ : Dsc) = r at h
      rw [← h]; rfl
  continuous_inv := by
    refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
    refine continuous_discrete_rng.2 fun r => ?_
    have : (fun σ : Gsub => ev σ⁻¹ p) ⁻¹' {r} =
        {σ : Gsub | (σ : Equiv.Perm Pt) r.pt = p} := by
      ext σ
      simp only [mem_preimage, mem_singleton_iff, Set.mem_ofPred_eq]
      change (⟨((σ⁻¹ : Gsub) : Equiv.Perm Pt) p⟩ : Dsc) = r ↔ _
      rw [Subgroup.coe_inv]
      constructor
      · rintro rfl; simp
      · intro h; cases r; simp [← h]
    rw [Function.comp_def, this]
    exact isOpen_setOf_apply_eq _ _

/-- Every neighbourhood of the identity contains the pointwise stabilizer of a finite set. -/
theorem exists_finset_of_mem_nhds_one {A : Set Gsub} (hA : A ∈ 𝓝 (1 : Gsub)) :
    ∃ F : Finset Pt, ∀ g : Gsub, (∀ p ∈ F, (g : Equiv.Perm Pt) p = p) → g ∈ A := by
  rw [nhds_induced] at hA
  obtain ⟨V, hV, hVA⟩ := hA
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, t, ht, hIt⟩ := hV
  refine ⟨hI.toFinset, fun g hg => hVA (hIt fun i hi => ?_)⟩
  have hi' : i ∈ hI.toFinset := hI.mem_toFinset.2 hi
  have h1 : (ev g) i = (ev 1) i := congrArg Dsc.mk (hg i hi')
  rw [h1]
  exact mem_of_mem_nhds (ht i)

/-- The set of group elements agreeing with `σ` on a finite set is a neighbourhood of `σ`. -/
theorem setOf_agree_mem_nhds (σ : Gsub) (F : Finset Pt) :
    {g : Gsub | ∀ p ∈ F, (g : Equiv.Perm Pt) p = (σ : Equiv.Perm Pt) p} ∈ 𝓝 σ :=
  (Filter.eventually_all_finset F).2 fun p _ =>
    (isOpen_setOf_apply_eq p ((σ : Equiv.Perm Pt) p)).mem_nhds rfl

/-! ### Slots occurring in a point, and single shifts -/

/-- The slots occurring in the term of a point. -/
def slots : Pt → Finset Slot
  | .base _ => ∅
  | .fan x y n p => slots x ∪ slots y ∪
      (match p with
        | .slot s k _ => {(x, y, n, s, k)}
        | _ => ∅)

theorem lift_eq_self {a : Slot → ℤ} {q : Pt} (h : ∀ t ∈ slots q, a t = 0) : lift a q = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    have hx : ∀ t ∈ slots x, a t = 0 := fun t ht => h t (by simp [slots, ht])
    have hy : ∀ t ∈ slots y, a t = 0 := fun t ht => h t (by simp [slots, ht])
    rw [lift_fan, ihx hx, ihy hy, shiftPos_eq_self]
    rintro s k j rfl
    exact h _ (by simp [slots])

theorem rank_lt_of_mem_slots {t : Slot} {q : Pt} (h : t ∈ slots q) :
    rank t.1 < rank q ∧ rank t.2.1 < rank q := by
  induction q with
  | base b => simp [slots] at h
  | fan x y n p ihx ihy =>
    simp only [slots, Finset.mem_union] at h
    have hr : max (rank x) (rank y) < rank (.fan x y n p) := by
      simp only [rank]; omega
    rcases h with (h | h) | h
    · have := ihx h; omega
    · have := ihy h; omega
    · cases p with
      | slot s k j =>
        simp only [Finset.mem_singleton] at h
        subst h; simp only; omega
      | _ => simp at h

/-- The single shift of the slot `t` by `d`. -/
def shiftElt (t : Slot) (d : ℤ) : Gsub := liftElt (Pi.single t d)

theorem shiftElt_apply_of_not_mem {t : Slot} {q : Pt} (d : ℤ) (h : t ∉ slots q) :
    ((shiftElt t d : Gsub) : Equiv.Perm Pt) q = q := by
  refine lift_eq_self fun t' ht' => ?_
  have : t' ≠ t := fun e => h (e ▸ ht')
  simp [this]

theorem shiftElt_apply_slot (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (d j : ℤ) :
    ((shiftElt (x, y, n, s, k) d : Gsub) : Equiv.Perm Pt) (.fan x y n (.slot s k j)) =
      .fan x y n (.slot s k (j + d)) := by
  have hx : (x, y, n, s, k) ∉ slots x := fun h => by
    have := (rank_lt_of_mem_slots h).1; simp at this
  have hy : (x, y, n, s, k) ∉ slots y := fun h => by
    have := (rank_lt_of_mem_slots h).2; simp at this
  change lift _ _ = _
  rw [lift_fan]
  have ex := shiftElt_apply_of_not_mem d hx
  have ey := shiftElt_apply_of_not_mem d hy
  change lift _ x = x at ex
  change lift _ y = y at ey
  rw [ex, ey]
  simp [shiftPos]

end TopologyByExample.OpenProblems.Solutions.TbeOp0465

end
end _Consolidated_015

-- Source: TbeOp0532/Graph.lean
section _Consolidated_016

/-!
# The graph compactification for Nyikos’s question

A word specifies a clopen cylinder in a countable product of the marker space. Encode which
cylinders a sequence meets at stage n and take the closure of these graphs over the convergent
sequence. At the limit, the set of true coordinates is an initial segment of the countable
ordinals.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample
open scoped Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
noncomputable section
variable {D : Type} [TopologicalSpace D] (m : OmegaOne → D)
/-- Countable sequences in the marker space. -/
abbrev Seq (D : Type) := ℕ → D
/-- Time, the marker sequence, and the Boolean cylinder coordinates. -/
abbrev Ambient (D : Type) := OnePoint ℕ × Seq D × (OmegaOne → Bool)

/-- Sequences beginning with the marked points in a prescribed word. -/
def cyl : List OmegaOne → Set (Seq D)
  | [] => univ
  | a :: w => {z | z 0 = m a ∧ (fun n ↦ z (n+1)) ∈ cyl w}

/-- A finite word specifies a clopen cylinder. -/
theorem clopen_cyl (hm : ∀ a, IsClopen ({m a} : Set D)) (w : List OmegaOne) :
    IsClopen (cyl m w) := by
  induction w with
  | nil => exact isClopen_univ
  | cons a w ih =>
    exact ((hm a).preimage (continuous_apply 0)).inter
      (ih.preimage (continuous_pi fun i ↦ continuous_apply (i+1)))

omit [TopologicalSpace D] in
/-- Every finite word of markers extends to an infinite sequence. -/
theorem cyl_nonempty (w : List OmegaOne) : (cyl m w).Nonempty := by
  induction w with
  | nil => exact ⟨fun _ ↦ m ⊥,trivial⟩
  | cons a w ih =>
    obtain ⟨z,hz⟩ := ih
    exact ⟨(fun | 0 => m a | i+1 => z i), rfl,hz⟩

omit [TopologicalSpace D] in
/-- Extending a word shrinks its cylinder. -/
theorem cyl_mono {u v : List OmegaOne} (h : u <+: v) : cyl m v ⊆ cyl m u := by
  obtain ⟨v,rfl⟩ := h
  induction u with
  | nil => exact subset_univ _
  | cons a w ih => exact fun _ hz ↦ ⟨hz.1,ih hz.2⟩

omit [TopologicalSpace D] in
/-- Every letter of a satisfied word occurs as a marker in the sequence. -/
theorem marker_mem {a : OmegaOne} {w : List OmegaOne} (h : a ∈ w) {z : Seq D}
    (hz : z ∈ cyl m w) : m a ∈ range z := by
  induction w generalizing z with
  | nil => simp at h
  | cons b w ih =>
    rcases List.mem_cons.mp h with rfl|h
    · exact ⟨0,hz.1⟩
    · obtain ⟨n,hn⟩ := ih h hz.2
      exact ⟨n+1,hn⟩

/-- Whether the given point meets the cylinder for each ordinal. -/
noncomputable def code (n : ℕ) (z : Seq D) (a : OmegaOne) : Bool :=
  (cyl m (Tower.row a n)).boolIndicator z

/-- Cylinder tests are continuous in the sequence variable. -/
theorem continuous_code (hm : ∀ a, IsClopen ({m a} : Set D)) (n : ℕ) :
    Continuous (code m n) :=
  continuous_pi fun _ ↦ (continuous_boolIndicator_iff_isClopen _).2 (clopen_cyl m hm _)

/-- A point of the graph at finite time. -/
noncomputable def graph (n : ℕ) (z : Seq D) : Ambient D := (n,z,code m n z)

/-- The union of the finite-time graphs. -/
def graphs : Set (Ambient D) := ⋃ n, range (graph m n)

/-- The compact closure of the union of the graphs. -/
abbrev Z := ↥(closure (graphs m))

/-- The points of the compactification with a false ordinal bit. -/
def Xset : Set (Z m) := {p | ∃ a, p.val.2.2 a = false}

/-- The space obtained by omitting the points whose bits are all true. -/
abbrev X := ↥(Xset m)

omit [TopologicalSpace D] in
/-- A finite-time code has at most countably many true bits. -/
theorem small_code (hi : Injective m) (n : ℕ) (z : Seq D) :
    {a | code m n z a = true}.Countable := by
  apply ((countable_range z).preimage hi).mono
  intro a ha
  exact marker_mem m (Tower.mem_row a n)
    ((Set.mem_iff_boolIndicator _ _).mpr ha)

omit [TopologicalSpace D] in
/-- Every finite-time graph point has some false bit. -/
theorem graph_mem (hi : Injective m) (n : ℕ) (z : Seq D) :
    ∃ a, code m n z a = false := by
  by_contra! h
  exact not_countable_univ (α := OmegaOne)
    ((small_code m hi n z).mono fun a _ ↦ Bool.eq_true_of_not_eq_false (h a))

/-- The parametrization of each graph slice is continuous. -/
theorem cont_graph (hm : ∀ a, IsClopen ({m a} : Set D)) (n : ℕ) : Continuous (graph m n) :=
  continuous_const.prodMk (continuous_id.prodMk (continuous_code m hm n))

/-- Taking the closure adds no points at a finite time. -/
theorem finite_slice [CompactSpace D] [T2Space D] (hm : ∀ a, IsClopen ({m a} : Set D))
    {p : Ambient D} (hp : p ∈ closure (graphs m)) {n : ℕ} (hn : p.1 = n) :
    p ∈ range (graph m n) := by
  let E : Set (OnePoint ℕ) := {(n : OnePoint ℕ)}
  have openE : IsOpen E := by
    convert OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete ({n} : Set ℕ)) using 1
    simp [E]
  have hc : IsClosed ((Prod.fst ⁻¹' E)ᶜ ∪ range (graph m n)) :=
    (openE.preimage continuous_fst).isClosed_compl.union
      (isCompact_range (cont_graph m hm _)).isClosed
  apply (closure_minimal ?_ hc hp).resolve_left
  · exact fun h ↦ h (show p.1 ∈ E from hn)
  · intro x hx
    obtain ⟨k,z,rfl⟩ := mem_iUnion.mp hx
    by_cases h : k = n
    · subst k; exact Or.inr (mem_range_self _)
    · exact Or.inl fun bad ↦ h (OnePoint.coe_injective (show (k : OnePoint ℕ) = n from bad))

/-- At time infinity a true bit forces all earlier bits to be true. -/
theorem remainder_order {p : Ambient D} (hp : p ∈ closure (graphs m)) (hinf : p.1 = ∞)
    {a b : OmegaOne} (ab : a < b) (hb : p.2.2 b = true) : p.2.2 a = true := by
  obtain ⟨N,hN⟩ := eventually_atTop.1 (Tower.eventually_prefix b a ab)
  let E : Set (OnePoint ℕ) := (↑) '' (Iio N : Set ℕ)
  have cE : IsClosed E := ((finite_lt_nat N).image _).isClosed
  let A : Set (Ambient D) := {p | p.2.2 a = true}
  let B : Set (Ambient D) := {p | p.2.2 b = false}
  have bit (i : OmegaOne) : Continuous (fun p : Ambient D ↦ p.2.2 i) :=
    (continuous_apply _).comp (continuous_snd.comp continuous_snd)
  have hc : IsClosed ((Prod.fst ⁻¹' E) ∪ B ∪ A) :=
    ((cE.preimage continuous_fst).union (isClosed_singleton.preimage (bit b))).union
      (isClosed_singleton.preimage (bit a))
  have sub : graphs m ⊆ (Prod.fst ⁻¹' E) ∪ B ∪ A := by
    rintro x hx
    obtain ⟨k,z,rfl⟩ := mem_iUnion.mp hx
    rcases lt_or_ge k N with h|h
    · exact Or.inl (Or.inl ⟨k,h,rfl⟩)
    · by_cases e : code m k z b = false
      · exact Or.inl (Or.inr e)
      · exact Or.inr ((Set.mem_iff_boolIndicator _ _).mp (cyl_mono m (hN k h)
          ((Set.mem_iff_boolIndicator _ _).mpr (Bool.eq_true_of_not_eq_false e))))
  rcases closure_minimal sub hc hp with (e|e)|e
  · obtain ⟨k,_,hk⟩ := e
    exact (OnePoint.coe_ne_infty k (hk.trans hinf)).elim
  · exact nomatch (hb.symm.trans e : true = false)
  · exact e
end
end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph

end
end _Consolidated_016

-- Source: TbeOp0635/BlockPointFinite.lean
section _Consolidated_017

/-!
# Point-countable families of sets with σ-compact traces are block-point-finite

Let `X` be a scattered subset of a Hausdorff space and let `𝒰` be a family of sets such that each
point of `X` lies in only countably many members of `𝒰`, and each trace `U ∩ X` is σ-compact.
Then `𝒰` splits into countable blocks whose unions form a family that is point-finite on `X`.

This is Lemma 2.4 of Avilés and Krupski, in the special case of their proof where the refinement
`V` is `𝒰` itself (their construction always returns `V = 𝒰`: the base case takes `V = 𝒰` and
the inductive step returns the union of the families obtained for the pieces `W_β`, whose union
is `𝒰`). We follow their proof: induction on the cardinality `κ` of `𝒰`; for uncountable `κ`
enumerate `𝒰` in order type `κ` and close initial segments under the operation which adds every
member of `𝒰` meeting the set `Z(𝒲')` of top Cantor–Bendixson levels of finite intersections of
the compact pieces of members of `𝒲`. Instead of their recursively defined chain `U_β` we use the
closures of the initial segments `{U_j : j ≤ i}` directly, and take as pieces the differences
`cl {U_j : j ≤ i} \ ⋃_{j < i} cl {U_j : j ≤ j'}`; the rest of the argument (Claims 1–2 and the
final contradiction via a stabilising sequence of Cantor–Bendixson heights) is theirs.

## References

* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Lemma 2.4.
* K. Alster, *Some remarks on Eberlein compacts*, Fund. Math. 104 (1979) 43–46 (not read; cited
  by Avilés and Krupski as the model for the argument).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

variable {K : Type} [TopologicalSpace K]

/-- The hypotheses of Lemma 2.4 for a family `𝒰`, with a chosen decomposition `k U n` of each
trace `U ∩ X` into compact pieces. -/
structure AlsterData (X : Set K) (𝒰 : Set (Set K)) (k : Set K → ℕ → Set K) : Prop where
  /-- `X` is scattered. -/
  scattered : IsScatteredSet X
  /-- `𝒰` is point-countable on `X`. -/
  countable : ∀ x ∈ X, {U ∈ 𝒰 | x ∈ U}.Countable
  /-- The pieces are compact. -/
  compact : ∀ U ∈ 𝒰, ∀ n, IsCompact (k U n)
  /-- The pieces lie in the trace. -/
  subset : ∀ U ∈ 𝒰, ∀ n, k U n ⊆ U ∩ X
  /-- The pieces cover the trace. -/
  cover : ∀ U ∈ 𝒰, U ∩ X ⊆ ⋃ n, k U n

namespace AlsterData

variable {X : Set K} {𝒰 : Set (Set K)} {k : Set K → ℕ → Set K}

/-- The hypotheses pass to subfamilies. -/
theorem mono (h : AlsterData X 𝒰 k) {𝒲 : Set (Set K)} (h𝒲 : 𝒲 ⊆ 𝒰) : AlsterData X 𝒲 k where
  scattered := h.scattered
  countable x hx := (h.countable x hx).mono fun U (hU : U ∈ 𝒲 ∧ x ∈ U) ↦
    (⟨h𝒲 hU.1, hU.2⟩ : U ∈ 𝒰 ∧ x ∈ U)
  compact U hU := h.compact U (h𝒲 hU)
  subset U hU := h.subset U (h𝒲 hU)
  cover U hU := h.cover U (h𝒲 hU)

end AlsterData

/-- The compact pieces of the members of `𝒲` (the family `𝒲'` of Avilés and Krupski). -/
def pieces (k : Set K → ℕ → Set K) (𝒲 : Set (Set K)) : Set (Set K) :=
  ⋃ U ∈ 𝒲, range (k U)

/-- The union of the top Cantor–Bendixson levels of the nonempty finite intersections of members
of `𝒜` (the set `Z(𝒜)` of Avilés and Krupski). -/
def zSet (𝒜 : Set (Set K)) : Set K :=
  ⋃ l : List 𝒜, ⋃ (_ : l ≠ []), cbTop (⋂ A ∈ l, (A : Set K))

/-- One step of the closure: add the members of `𝒰` meeting `Z(𝒜')`. -/
def cstep (𝒰 : Set (Set K)) (k : Set K → ℕ → Set K) (𝒜 : Set (Set K)) : Set (Set K) :=
  𝒜 ∪ {U ∈ 𝒰 | (U ∩ zSet (pieces k 𝒜)).Nonempty}

/-- The closure of `𝒜` under `cstep`. -/
def clo (𝒰 : Set (Set K)) (k : Set K → ℕ → Set K) (𝒜 : Set (Set K)) : Set (Set K) :=
  ⋃ n : ℕ, (cstep 𝒰 k)^[n] 𝒜

variable {X : Set K} {𝒰 : Set (Set K)} {k : Set K → ℕ → Set K}

omit [TopologicalSpace K] in
/-- `pieces` is monotone. -/
theorem pieces_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : pieces k 𝒜 ⊆ pieces k ℬ :=
  biUnion_subset_biUnion_left h

/-- `zSet` is monotone. -/
theorem zSet_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : zSet 𝒜 ⊆ zSet ℬ := by
  intro z hz
  simp only [zSet, mem_iUnion] at hz ⊢
  obtain ⟨l, hl, hz⟩ := hz
  refine ⟨l.map (inclusion h), by simpa using hl, ?_⟩
  convert hz using 2
  ext x
  simp only [mem_iInter, List.mem_map]
  constructor
  · intro H A hA
    exact H _ ⟨A, hA, rfl⟩
  · rintro H B ⟨A, hA, rfl⟩
    exact H A hA

/-- `cstep` is monotone. -/
theorem cstep_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : cstep 𝒰 k 𝒜 ⊆ cstep 𝒰 k ℬ :=
  union_subset_union h fun _ hU ↦
    ⟨hU.1, hU.2.mono (inter_subset_inter_right _ (zSet_mono (pieces_mono h)))⟩

/-- `cstep` is inflationary. -/
theorem subset_cstep (𝒜 : Set (Set K)) : 𝒜 ⊆ cstep 𝒰 k 𝒜 := subset_union_left

/-- The iterates of `cstep` are monotone. -/
theorem iterate_mono (n : ℕ) {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) :
    (cstep 𝒰 k)^[n] 𝒜 ⊆ (cstep 𝒰 k)^[n] ℬ := by
  induction n generalizing 𝒜 ℬ with
  | zero => exact h
  | succ n ih => exact ih (cstep_mono h)

/-- The iterates of `cstep` increase. -/
theorem iterate_le {m n : ℕ} (hmn : m ≤ n) (𝒜 : Set (Set K)) :
    (cstep 𝒰 k)^[m] 𝒜 ⊆ (cstep 𝒰 k)^[n] 𝒜 := by
  induction hmn with
  | refl => exact le_rfl
  | step _ ih =>
    rw [Function.iterate_succ_apply']
    exact ih.trans (subset_cstep _)

/-- `clo` is inflationary. -/
theorem subset_clo (𝒜 : Set (Set K)) : 𝒜 ⊆ clo 𝒰 k 𝒜 :=
  subset_iUnion_of_subset 0 le_rfl

/-- `clo` is monotone. -/
theorem clo_mono {𝒜 ℬ : Set (Set K)} (h : 𝒜 ⊆ ℬ) : clo 𝒰 k 𝒜 ⊆ clo 𝒰 k ℬ :=
  iUnion_mono fun n ↦ iterate_mono n h

/-- The closure of a subfamily of `𝒰` stays in `𝒰`. -/
theorem clo_subset {𝒜 : Set (Set K)} (h : 𝒜 ⊆ 𝒰) : clo 𝒰 k 𝒜 ⊆ 𝒰 := by
  refine iUnion_subset fun n ↦ ?_
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact union_subset ih fun _ hU ↦ hU.1

/-- The closure is closed: a member of `𝒰` meeting `Z` of its pieces belongs to it. -/
theorem mem_clo_of_meets {𝒜 : Set (Set K)} {U : Set K} (hU : U ∈ 𝒰)
    (hmeet : (U ∩ zSet (pieces k (clo 𝒰 k 𝒜))).Nonempty) : U ∈ clo 𝒰 k 𝒜 := by
  classical
  obtain ⟨z, hzU, hz⟩ := hmeet
  simp only [zSet, mem_iUnion] at hz
  obtain ⟨l, hl, hz⟩ := hz
  -- each member of `l` is a piece of some iterate
  have hmem : ∀ A : pieces k (clo 𝒰 k 𝒜), ∃ n, (A : Set K) ∈
      pieces k ((cstep 𝒰 k)^[n] 𝒜) := by
    rintro ⟨A, hA⟩
    simp only [pieces, clo, mem_iUnion, mem_range] at hA
    obtain ⟨V, ⟨n, hV⟩, m, rfl⟩ := hA
    exact ⟨n, mem_biUnion hV (mem_range_self m)⟩
  choose N hN using hmem
  set M := (l.map N).foldr max 0 with hM
  have hle : ∀ A ∈ l, N A ≤ M := by
    intro A hA
    rw [hM]
    clear hM hz hl
    induction l with
    | nil => simp at hA
    | cons a l ih =>
      simp only [List.mem_cons] at hA
      simp only [List.map_cons, List.foldr_cons]
      rcases hA with rfl | hA
      · exact le_max_left _ _
      · exact (ih hA).trans (le_max_right _ _)
  have hsub : ∀ A ∈ l, (A : Set K) ∈ pieces k ((cstep 𝒰 k)^[M] 𝒜) := fun A hA ↦
    pieces_mono (iterate_le (hle A hA) 𝒜) (hN A)
  have hzM : z ∈ zSet (pieces k ((cstep 𝒰 k)^[M] 𝒜)) := by
    simp only [zSet, mem_iUnion]
    refine ⟨l.attach.map fun A ↦ ⟨A.val.val, hsub A.val A.property⟩, by simpa using hl, ?_⟩
    convert hz using 2
    ext x
    simp only [List.mem_map, List.mem_attach, true_and, Subtype.exists, mem_iInter]
    constructor
    · intro h A hA
      exact h _ ⟨_, A.property, hA, rfl⟩
    · rintro h B ⟨A, hA, hAl, rfl⟩
      exact h ⟨A, hA⟩ hAl
  refine mem_iUnion.2 ⟨M + 1, ?_⟩
  rw [Function.iterate_succ_apply']
  exact Or.inr ⟨hU, z, hzU, hzM⟩

/-! ### Cardinality bounds (Claim 2) -/

/-- A union of at most `μ` sets of size at most `μ` has size at most `μ`, for infinite `μ`. -/
theorem mk_biUnion_le_of {α ι : Type} {μ : Cardinal} (hμ : ℵ₀ ≤ μ) {s : Set ι}
    {A : ι → Set α} (hs : #s ≤ μ) (hA : ∀ x ∈ s, #(A x) ≤ μ) :
    #(⋃ x ∈ s, A x) ≤ μ :=
  (mk_biUnion_le A s).trans <| mul_le_of_le hμ hs (ciSup_le' fun x ↦ hA x x.property)

/-- The pieces of a subfamily of `𝒰` are compact subsets of `X`. -/
theorem pieces_subset (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)} (h𝒜 : 𝒜 ⊆ 𝒰) :
    ∀ A ∈ pieces k 𝒜, IsCompact A ∧ A ⊆ X := by
  intro A hA
  simp only [pieces, mem_iUnion, mem_range] at hA
  obtain ⟨U, hU, n, rfl⟩ := hA
  exact ⟨h.compact U (h𝒜 hU) n, (h.subset U (h𝒜 hU) n).trans inter_subset_right⟩

/-- `Z(𝒜)` lies in `X` and has size at most `μ` when `𝒜` does (Claim 2). -/
theorem zSet_subset_and_mk [T2Space K] (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)}
    (h𝒜 : ∀ A ∈ 𝒜, IsCompact A ∧ A ⊆ X) {μ : Cardinal} (hμ : ℵ₀ ≤ μ) (hcard : #𝒜 ≤ μ) :
    zSet 𝒜 ⊆ X ∧ #(zSet 𝒜) ≤ μ := by
  constructor
  · intro z hz
    simp only [zSet, mem_iUnion] at hz
    obtain ⟨l, hl, hz⟩ := hz
    obtain ⟨A, hA⟩ := List.exists_mem_of_ne_nil l hl
    exact (h𝒜 A A.property).2 (iInter₂_subset A hA (cbTop_subset _ hz))
  · have hfin : ∀ l : List 𝒜, (⋃ (_ : l ≠ []), cbTop (⋂ A ∈ l, (A : Set K))).Finite := by
      intro l
      by_cases hl : l = []
      · simp [hl]
      · simp only [ne_eq, hl, not_false_eq_true, iUnion_true]
        obtain ⟨A₀, hA₀⟩ := List.exists_mem_of_ne_nil l hl
        have hc : IsCompact (⋂ A ∈ l, (A : Set K)) :=
          (h𝒜 A₀ A₀.property).1.of_isClosed_subset
            (isClosed_iInter fun A ↦ isClosed_iInter fun _ ↦ (h𝒜 A A.property).1.isClosed)
            (iInter₂_subset A₀ hA₀)
        refine cbTop_finite hc (h.scattered.mono ?_)
        exact (iInter₂_subset A₀ hA₀).trans (h𝒜 A₀ A₀.property).2
    refine (mk_iUnion_le _).trans (mul_le_of_le hμ ?_ (ciSup_le' fun l ↦ ?_))
    · exact (mk_list_le_max _).trans (max_le hμ hcard)
    · exact ((lt_aleph0_iff_set_finite.2 (hfin l)).le).trans hμ

/-- One closure step does not increase an infinite bound on the size (Claim 2). -/
theorem mk_cstep_le [T2Space K] (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)} (h𝒜 : 𝒜 ⊆ 𝒰) {μ : Cardinal}
    (hμ : ℵ₀ ≤ μ) (hcard : #𝒜 ≤ μ) : #(cstep 𝒰 k 𝒜) ≤ μ := by
  have hp : #(pieces k 𝒜) ≤ μ := mk_biUnion_le_of hμ hcard fun U _ ↦
    (mk_range_le.trans (mk_le_aleph0)).trans hμ
  obtain ⟨hZX, hZ⟩ := zSet_subset_and_mk h (pieces_subset h h𝒜) hμ hp
  have hsub : {U ∈ 𝒰 | (U ∩ zSet (pieces k 𝒜)).Nonempty} ⊆
      ⋃ z ∈ zSet (pieces k 𝒜), {U ∈ 𝒰 | z ∈ U} := by
    rintro U ⟨hU, z, hzU, hz⟩
    exact mem_biUnion hz ⟨hU, hzU⟩
  refine (mk_union_le _ _).trans (add_le_of_le hμ hcard ((mk_le_mk_of_subset hsub).trans ?_))
  exact mk_biUnion_le_of hμ hZ fun z hz ↦ (h.countable z (hZX hz)).le_aleph0.trans hμ

/-- The closure does not increase an infinite bound on the size (Claim 2). -/
theorem mk_clo_le [T2Space K] (h : AlsterData X 𝒰 k) {𝒜 : Set (Set K)} (h𝒜 : 𝒜 ⊆ 𝒰) {μ : Cardinal}
    (hμ : ℵ₀ ≤ μ) (hcard : #𝒜 ≤ μ) : #(clo 𝒰 k 𝒜) ≤ μ := by
  have hit : ∀ n, (cstep 𝒰 k)^[n] 𝒜 ⊆ 𝒰 ∧ #((cstep 𝒰 k)^[n] 𝒜) ≤ μ := by
    intro n
    induction n with
    | zero => exact ⟨h𝒜, hcard⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ⟨union_subset ih.1 fun _ hU ↦ hU.1, mk_cstep_le h ih.1 hμ ih.2⟩
  refine (mk_iUnion_le _).trans (mul_le_of_le hμ (by simpa using hμ) (ciSup_le' fun n ↦ ?_))
  exact (hit n).2

/-! ### Well-foundedness helpers -/

/-- A sequence in a well-founded order has a step that does not decrease. -/
theorem exists_not_lt_succ {α : Type*} [Preorder α] [WellFoundedLT α] (f : ℕ → α) :
    ∃ n, ¬ f (n + 1) < f n := by
  obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range f) ⟨f 0, 0, rfl⟩
  exact ⟨n, hmin _ ⟨n + 1, rfl⟩⟩

/-- An infinite subset of a well-order contains a strictly increasing sequence. -/
theorem exists_strictMono_of_infinite {α : Type*} [LinearOrder α] [WellFoundedLT α]
    {T : Set α} (hT : T.Infinite) : ∃ β : ℕ → α, StrictMono β ∧ ∀ n, β n ∈ T := by
  let f : ℕ → α := fun n ↦ (hT.natEmbedding T n : α)
  have hf : Function.Injective f := fun a b hab ↦
    (hT.natEmbedding T).injective (Subtype.ext hab)
  obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) f
  rcases hg with hg | hg
  · exact ⟨fun n ↦ f (g n), strictMono_nat_of_lt_succ fun n ↦ hg n (n + 1) n.lt_succ_self,
      fun n ↦ (hT.natEmbedding T (g n)).property⟩
  · exfalso
    obtain ⟨n, hn⟩ := exists_not_lt_succ fun n ↦ f (g n)
    have h1 : f (g (n + 1)) ≤ f (g n) := not_lt.1 (hg n (n + 1) n.lt_succ_self)
    have h2 : f (g (n + 1)) ≠ f (g n) := fun h ↦
      (g.lt_iff_lt.2 n.lt_succ_self).ne' (hf h)
    exact hn (lt_of_le_of_ne h1 h2)

/-! ### Lemma 2.4 -/

/-- **Avilés–Krupski, Lemma 2.4** (in the form `V = 𝒰`). If `X` is a scattered subset of a
Hausdorff space and `𝒰` is a point-countable family on `X` whose traces on `X` are σ-compact (with
the chosen compact pieces `k`), then `𝒰` is the union of countable blocks such that each point of
`X` lies in the union of only finitely many blocks. -/
theorem exists_blocks [T2Space K] (𝒰 : Set (Set K)) (h : AlsterData X 𝒰 k) :
    ∃ B : Set (Set (Set K)), (∀ b ∈ B, b.Countable ∧ b ⊆ 𝒰) ∧ (∀ U ∈ 𝒰, ∃ b ∈ B, U ∈ b) ∧
      ∀ x ∈ X, {b ∈ B | x ∈ ⋃₀ b}.Finite := by
  suffices H : ∀ κ : Cardinal.{0}, ∀ 𝒰 : Set (Set K), #𝒰 = κ → AlsterData X 𝒰 k →
      ∃ B : Set (Set (Set K)), (∀ b ∈ B, b.Countable ∧ b ⊆ 𝒰) ∧
        (∀ U ∈ 𝒰, ∃ b ∈ B, U ∈ b) ∧ ∀ x ∈ X, {b ∈ B | x ∈ ⋃₀ b}.Finite from
    H _ 𝒰 rfl h
  intro κ
  induction κ using WellFoundedLT.induction with
  | _ κ ih =>
  intro 𝒰 hκ h
  by_cases hc : κ ≤ ℵ₀
  · refine ⟨{𝒰}, ?_, fun U hU ↦ ⟨𝒰, rfl, hU⟩, fun x _ ↦
      (finite_singleton 𝒰).subset (sep_subset _ _)⟩
    rintro b (rfl : b = 𝒰)
    exact ⟨le_aleph0_iff_set_countable.1 (hκ ▸ hc), subset_rfl⟩
  rw [not_le] at hc
  -- enumerate `𝒰` in order type `κ`
  let I := κ.ord.ToType
  have hIio : ∀ i : I, #(Iio i) < κ := fun i ↦ by
    have := mk_Iio_lt (α := I) i (by simp [I])
    rwa [mk_ord_toType] at this
  obtain ⟨eq⟩ : Nonempty (I ≃ 𝒰) := Cardinal.eq.1 ((mk_ord_toType κ).trans hκ.symm)
  let E : I → Set K := fun i ↦ (eq i : Set K)
  have hE : ∀ i, E i ∈ 𝒰 := fun i ↦ (eq i).property
  have hEI : ∀ i, E '' Iic i ⊆ 𝒰 := fun i ↦ by
    rintro _ ⟨j, -, rfl⟩
    exact hE j
  -- the closed initial segments and the pieces `W i`
  let D : I → Set (Set K) := fun i ↦ clo 𝒰 k (E '' Iic i)
  have hD𝒰 : ∀ i, D i ⊆ 𝒰 := fun i ↦ clo_subset (hEI i)
  have hDmono : ∀ {i j : I}, i ≤ j → D i ⊆ D j := fun hij ↦
    clo_mono (image_mono (Iic_subset_Iic.2 hij))
  let Wf : I → Set (Set K) := fun i ↦ D i \ ⋃ j ∈ Iio i, D j
  have hWcard : ∀ i, #(Wf i) < κ := by
    intro i
    have hIic : #(Iic i) < κ := by
      rw [← insert_Iio]
      exact mk_insert_le.trans_lt (add_lt_of_lt hc.le (hIio i) (one_lt_aleph0.trans hc))
    have hcl := mk_clo_le h (hEI i) (le_max_right #(Iic i) ℵ₀)
      (mk_image_le.trans (le_max_left _ _))
    exact (mk_le_mk_of_subset sdiff_subset).trans_lt (hcl.trans_lt (max_lt hIic hc))
  have IH : ∀ i, ∃ B : Set (Set (Set K)), (∀ b ∈ B, b.Countable ∧ b ⊆ Wf i) ∧
      (∀ U ∈ Wf i, ∃ b ∈ B, U ∈ b) ∧ ∀ x ∈ X, {b ∈ B | x ∈ ⋃₀ b}.Finite :=
    fun i ↦ ih _ (hWcard i) (Wf i) rfl (h.mono (sdiff_subset.trans (hD𝒰 i)))
  choose B hBc hBcov hBfin using IH
  refine ⟨⋃ i, B i, ?_, ?_, ?_⟩
  · intro b hb
    obtain ⟨i, hb⟩ := mem_iUnion.1 hb
    exact ⟨(hBc i b hb).1, (hBc i b hb).2.trans (sdiff_subset.trans (hD𝒰 i))⟩
  · intro U hU
    have hex : ∃ i, U ∈ D i :=
      ⟨eq.symm ⟨U, hU⟩, subset_clo _ ⟨eq.symm ⟨U, hU⟩, mem_Iic.2 le_rfl, by simp [E]⟩⟩
    obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min {i | U ∈ D i} hex
    have hUW : U ∈ Wf i := ⟨hi, fun hU' ↦ by
      obtain ⟨j, hj, hUj⟩ := mem_iUnion₂.1 hU'
      exact hmin j hUj hj⟩
    obtain ⟨b, hb, hUb⟩ := hBcov i U hUW
    exact ⟨b, mem_iUnion.2 ⟨i, hb⟩, hUb⟩
  · intro x hx
    by_contra hinf
    set S := {b ∈ ⋃ i, B i | x ∈ ⋃₀ b} with hS
    have hidx : ∀ b ∈ S, ∃ i, b ∈ B i := fun b hb ↦ mem_iUnion.1 hb.1
    have : Nonempty I := by
      rw [← mk_ne_zero_iff, mk_ord_toType]
      exact (aleph0_pos.trans hc).ne'
    choose! idx hidx using hidx
    have hT : (idx '' S).Infinite := by
      intro hfin
      apply hinf
      refine (hfin.biUnion fun i _ ↦ hBfin i x hx).subset ?_
      intro b hb
      exact mem_biUnion (mem_image_of_mem idx hb) ⟨hidx b hb, hb.2⟩
    obtain ⟨β, hβ, hβT⟩ := exists_strictMono_of_infinite hT
    have hpick : ∀ n, ∃ W ∈ Wf (β n), ∃ m, x ∈ k W m := by
      intro n
      obtain ⟨b, hbS, hbi⟩ := hβT n
      obtain ⟨V, hVb, hxV⟩ := hbS.2
      have hVW : V ∈ Wf (β n) := (hBc _ b (hbi ▸ hidx b hbS)).2 hVb
      obtain ⟨m, hm⟩ := mem_iUnion.1 (h.cover V (hD𝒰 _ hVW.1) ⟨hxV, hx⟩)
      exact ⟨V, hVW, m, hm⟩
    choose W hW m hm using hpick
    have hW𝒰 : ∀ n, W n ∈ 𝒰 := fun n ↦ hD𝒰 _ (hW n).1
    let A : ℕ → Set K := fun n ↦ k (W n) (m n)
    have hAc : ∀ n, IsCompact (A n) := fun n ↦ h.compact _ (hW𝒰 n) _
    have hAX : ∀ n, A n ⊆ W n ∩ X := fun n ↦ h.subset _ (hW𝒰 n) _
    have hApiece : ∀ n j, j ≤ n → A j ∈ pieces k (D (β n)) := fun n j hj ↦
      mem_biUnion (hDmono (hβ.monotone hj) (hW j).1) (mem_range_self _)
    let C : ℕ → Set K := fun n ↦ ⋂ j ∈ List.range (n + 1), A j
    have hC0 : ∀ n, C n ⊆ A 0 := fun n ↦ iInter₂_subset 0 (by simp)
    have hxC : ∀ n, x ∈ C n := fun n ↦ mem_iInter₂.2 fun j _ ↦ hm j
    have hCc : ∀ n, IsCompact (C n) := fun n ↦ (hAc 0).of_isClosed_subset
      (isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ (hAc j).isClosed) (hC0 n)
    have hCX : ∀ n, C n ⊆ X := fun n ↦ (hC0 n).trans ((hAX 0).trans inter_subset_right)
    have hCanti : ∀ n, C (n + 1) ⊆ C n := fun n ↦
      iInter₂_mono' fun j hj ↦ ⟨j, by simp only [List.mem_range] at hj ⊢; omega, subset_rfl⟩
    -- the Cantor–Bendixson heights stabilise
    obtain ⟨n, hn⟩ := exists_not_lt_succ fun n ↦ cbHeight (C n)
    have heq : cbHeight (C (n + 1)) = cbHeight (C n) :=
      le_antisymm (cbHeight_mono (hCanti n) (h.scattered.mono (hCX n))) (not_lt.1 hn)
    obtain ⟨z, hz⟩ := cbTop_nonempty (hCc (n + 1)) ⟨x, hxC _⟩
    have hzW : z ∈ W (n + 1) := ((iInter₂_subset (n + 1) (by simp)).trans
      ((hAX _).trans inter_subset_left)) (cbTop_subset _ hz)
    have hzZ : z ∈ zSet (pieces k (D (β n))) := by
      simp only [zSet, mem_iUnion]
      refine ⟨(List.range (n + 1)).attach.map fun j ↦ ⟨A j.val, hApiece n j.val (by
        have := j.property
        simp only [List.mem_range] at this
        omega)⟩, by simp, ?_⟩
      convert cbTop_mono (hCanti n) heq hz using 2
      ext y
      simp only [mem_iInter, List.mem_map, List.mem_attach, true_and, Subtype.exists, C]
      constructor
      · intro H j hj
        exact H _ ⟨j, hj, rfl⟩
      · rintro H B ⟨j, hj, rfl⟩
        exact H j hj
    have hmem : W (n + 1) ∈ D (β n) := mem_clo_of_meets (hW𝒰 _) ⟨z, hzW, hzZ⟩
    exact (hW (n + 1)).2 (mem_iUnion₂.2 ⟨β n, hβ n.lt_succ_self, hmem⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0635

end
end _Consolidated_017

-- Source: TbeOp0793/Evaluation.lean
section _Consolidated_018

/-!
# A Baire space and a separately continuous function with no point of joint continuity

Let `K` be a nonempty compact Hausdorff totally disconnected space such that

* any two disjoint countable unions of clopen sets are separated by a clopen set (`HasFSep`),
* every point of `K` lies in a closed nowhere dense P-set.

Let `E` be the set `C(K, Bool)` with the topology generated by the sets
`N(f, L) = {g | g = f on L}`, `L` a closed nowhere dense P-set (`EvalSpace K`), and let
`F(g, x) = 1` if `g x` is true and `0` otherwise (`evalFun`). We prove:

* `F` is separately continuous: in `x` because `g` is continuous, in `g` because `F(·, x)` is
  constant on `N(g, L)` for a closed nowhere dense P-set `L` containing `x`;
* `F` has no point of joint continuity: a neighbourhood of `(g₀, x₀)` contains `N(g₀, L) × V`,
  and changing `g₀` on a clopen set meeting `V` and missing `L` moves `F` by `1`;
* `E` is a Baire space (`EvalSpace.baireSpace`): the main step (`exists_extend_of_chain`) glues
  an increasing sequence of compatible partial prescriptions `g_n` on `L_n` into one continuous
  map, using that a closed P-set inside a countable intersection of open sets has a clopen
  neighbourhood inside it, and the separation property `HasFSep`;
* `E` is zero-dimensional (the sets `N(f, L)` are clopen) and Hausdorff, hence a Tychonoff space
  (`EvalSpace.t35Space`).

## Sources

The space and the function follow §2 (Theorem 2.1) of V. Mykhaylyuk and R. Pol, *On a problem
of Talagrand concerning separately continuous functions*, arXiv:1809.05799 (v2, 2019), published
in J. Inst. Math. Jussieu 20 (2021); the arXiv version was read. There `K` is an extremally
disconnected compact space, `E = C(K, {0, 1})` carries the topology of uniform convergence on
the members of a cover of `K` by closed nowhere dense P-sets that is closed under finite unions,
and `e(f, x) = f(x)` is the evaluation map (a construction the authors take from an earlier
paper of Mykhaylyuk). Departures, which are the agents' own arrangement:

* the topology uses all closed nowhere dense P-sets of `K` rather than a chosen cover, and only
  the consequence `HasFSep` of extremal disconnectedness is assumed;
* the gluing step is isolated as `exists_extend_of_chain`, and `E` is shown to be Baire directly
  (the paper shows that `E` is a Choquet space and proves a stronger statement, that no
  restriction of `e` to a non-meagre Borel subset of `E × K` is continuous, which is not
  formalized here);
* the absence of points of joint continuity is proved directly by modifying a function on a
  clopen set, instead of being deduced from the paper's stronger statement.

Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Filter TopologyByExample.SpecialPoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

variable {K : Type} [TopologicalSpace K]

/-! ### Closed nowhere dense P-sets -/

/-- The closed nowhere dense P-sets of `K`. -/
def NDPSets (K : Type) [TopologicalSpace K] : Set (Set K) :=
  {L | IsClosed L ∧ IsNowhereDense L ∧ IsPSet L}

/-- The empty set is a closed nowhere dense P-set. -/
theorem empty_mem_NDPSets : (∅ : Set K) ∈ NDPSets K :=
  ⟨isClosed_empty, isNowhereDense_empty, isPSet_empty⟩

/-- The closed nowhere dense P-sets are closed under binary unions. -/
theorem union_mem_NDPSets {A B : Set K} (hA : A ∈ NDPSets K) (hB : B ∈ NDPSets K) :
    A ∪ B ∈ NDPSets K :=
  ⟨hA.1.union hB.1, hA.2.1.union hB.2.1, isPSet_union hA.2.2 hB.2.2⟩

/-- The part of a P-set where a continuous `Bool`-valued map takes a given value is a P-set. -/
theorem isPSet_inter_eq {L : Set K} (hL : IsPSet L) (g : C(K, Bool)) (d : Bool) :
    IsPSet (L ∩ {x | g x = d}) :=
  isPSet_inter_isClopen hL ⟨(isClosed_discrete {d}).preimage g.continuous,
    (isOpen_discrete {d}).preimage g.continuous⟩

/-- In a compact zero-dimensional space, a closed P-set contained in a countable intersection of
open sets has a clopen neighbourhood contained in that intersection. -/
theorem exists_isClopen_of_isPSet [CompactSpace K] [ZeroDimensionalSpace K] {A : Set K}
    (hAc : IsClosed A) (hA : IsPSet A) {G : ℕ → Set K} (hG : ∀ n, IsOpen (G n))
    (hAG : ∀ n, A ⊆ G n) : ∃ U, IsClopen U ∧ A ⊆ U ∧ ∀ n, U ⊆ G n := by
  obtain ⟨V, hV, hAV, hVG⟩ := isPSet_iff.1 hA G hG hAG
  obtain ⟨U, hU, hAU, hUV⟩ := exists_clopen_of_closed_subset_open hAc hV hAV
  exact ⟨U, hU, hAU, fun n => hUV.trans (hVG.trans (iInter_subset _ n))⟩

/-- **Chain lemma.** In a compact zero-dimensional space with `HasFSep`, if `L n` is an
increasing sequence of closed P-sets and the continuous maps `g n` satisfy `g (n + 1) = g n`
on `L n`, then some continuous map agrees with `g n` on `L n` for every `n`. -/
theorem exists_extend_of_chain [CompactSpace K] [ZeroDimensionalSpace K] (hsep : HasFSep K)
    (g : ℕ → C(K, Bool)) (L : ℕ → Set K) (hLc : ∀ n, IsClosed (L n))
    (hLp : ∀ n, IsPSet (L n)) (hmono : Monotone L)
    (hg : ∀ n, ∀ x ∈ L n, g (n + 1) x = g n x) :
    ∃ h : C(K, Bool), ∀ n, ∀ x ∈ L n, h x = g n x := by
  have hcons : ∀ m k, m ≤ k → ∀ x ∈ L m, g k x = g m x := by
    intro m k hmk
    induction k, hmk using Nat.le_induction with
    | base => intro x _; rfl
    | succ k hmk ih => intro x hx; rw [hg k x (hmono hmk hx), ih x hx]
  have hcons' : ∀ m n x, x ∈ L m → x ∈ L n → g m x = g n x := by
    intro m n x hm hn
    rcases le_total m n with h | h
    · exact (hcons m n h x hm).symm
    · exact hcons n m h x hn
  let A : ℕ → Bool → Set K := fun n d => L n ∩ {x | g n x = d}
  have hAc : ∀ n d, IsClosed (A n d) := fun n d =>
    (hLc n).inter ((isClosed_discrete {d}).preimage (g n).continuous)
  have hAp : ∀ n d, IsPSet (A n d) := fun n d => isPSet_inter_eq (hLp n) (g n) d
  have hdisj : ∀ n m, Disjoint (A n false) (A m true) := by
    intro n m
    rw [Set.disjoint_left]
    rintro x ⟨hxn, hx0⟩ ⟨hxm, hx1⟩
    have h := hcons' n m x hxn hxm
    have hx0' : g n x = false := hx0
    have hx1' : g m x = true := hx1
    rw [hx0', hx1'] at h
    exact Bool.false_ne_true h
  have h0 : ∀ n, ∃ U, IsClopen U ∧ A n false ⊆ U ∧ ∀ m, U ⊆ (A m true)ᶜ := fun n =>
    exists_isClopen_of_isPSet (hAc n false) (hAp n false) (fun m => (hAc m true).isOpen_compl)
      (fun m => (hdisj n m).subset_compl_right)
  choose U0 hU0c hAU0 hU0 using h0
  have h1 : ∀ n, ∃ U, IsClopen U ∧ A n true ⊆ U ∧ ∀ m, U ⊆ (U0 m)ᶜ := fun n =>
    exists_isClopen_of_isPSet (hAc n true) (hAp n true)
      (fun m => (hU0c m).isClosed.isOpen_compl) (fun m _ hx hxU => hU0 m n hxU hx)
  choose U1 hU1c hAU1 hU1 using h1
  obtain ⟨W, hW, hUW, hWU⟩ := hsep U0 U1 hU0c hU1c (by
    rw [Set.disjoint_iUnion_left]
    intro n
    rw [Set.disjoint_iUnion_right]
    intro m
    exact Set.disjoint_left.2 fun x hx hx' => hU1 m n hx' hx)
  refine ⟨⟨Wᶜ.boolIndicator, (continuous_boolIndicator_iff_isClopen _).2 hW.compl⟩, ?_⟩
  intro n x hx
  change Wᶜ.boolIndicator x = g n x
  cases hgx : g n x
  · have hxW : x ∈ W := hUW (mem_iUnion.2 ⟨n, hAU0 n ⟨hx, hgx⟩⟩)
    exact (notMem_iff_boolIndicator _ _).1 fun h => h hxW
  · have hxW : x ∉ W := fun hxW =>
      Set.disjoint_left.1 hWU hxW (mem_iUnion.2 ⟨n, hAU1 n ⟨hx, hgx⟩⟩)
    exact (mem_iff_boolIndicator _ _).1 hxW

/-! ### The space `E` -/

/-- The set `C(K, Bool)`, to be given the topology of agreement on closed nowhere dense
P-sets. -/
def EvalSpace (K : Type) [TopologicalSpace K] : Type := C(K, Bool)

namespace EvalSpace

/-- The underlying continuous map of a point of `EvalSpace K`. -/
def toMap (g : EvalSpace K) : C(K, Bool) := g

/-- The point of `EvalSpace K` given by a continuous map. -/
def ofMap (g : C(K, Bool)) : EvalSpace K := g

/-- `toMap` inverts `ofMap`. -/
@[simp] theorem toMap_ofMap (g : C(K, Bool)) : toMap (ofMap g) = g := rfl

/-- The set `N(f, L)` of the points that agree with `f` on `L`. -/
def agreeSet (f : EvalSpace K) (L : Set K) : Set (EvalSpace K) :=
  {g | ∀ x ∈ L, toMap g x = toMap f x}

/-- The sets `N(f, L)` with `L` a closed nowhere dense P-set. -/
def basisSets : Set (Set (EvalSpace K)) :=
  {S | ∃ f L, L ∈ NDPSets K ∧ S = agreeSet f L}

/-- The topology generated by the sets `N(f, L)`. -/
instance : TopologicalSpace (EvalSpace K) := generateFrom basisSets

/-- `f ∈ N(f, L)`. -/
theorem mem_agreeSet_self {f : EvalSpace K} {L : Set K} : f ∈ agreeSet f L := fun _ _ => rfl

/-- `N(f, L)` shrinks as `L` grows. -/
theorem agreeSet_anti {f : EvalSpace K} {L M : Set K} (h : L ⊆ M) :
    agreeSet f M ⊆ agreeSet f L := fun _ hg x hx => hg x (h hx)

/-- If `g ∈ N(f, L)` then `N(g, L) = N(f, L)`. -/
theorem agreeSet_eq_of_mem {f g : EvalSpace K} {L : Set K} (h : g ∈ agreeSet f L) :
    agreeSet g L = agreeSet f L := by
  ext k
  exact ⟨fun hk x hx => (hk x hx).trans (h x hx), fun hk x hx => (hk x hx).trans (h x hx).symm⟩

/-- The sets `N(f, L)` form a basis of the topology of `EvalSpace K`. -/
theorem isTopologicalBasis : IsTopologicalBasis (basisSets (K := K)) where
  exists_subset_inter := by
    rintro _ ⟨f₁, L₁, hL₁, rfl⟩ _ ⟨f₂, L₂, hL₂, rfl⟩ g ⟨hg₁, hg₂⟩
    refine ⟨agreeSet g (L₁ ∪ L₂), ⟨g, _, union_mem_NDPSets hL₁ hL₂, rfl⟩, mem_agreeSet_self, ?_⟩
    rw [← agreeSet_eq_of_mem hg₁, ← agreeSet_eq_of_mem hg₂]
    exact subset_inter (agreeSet_anti subset_union_left) (agreeSet_anti subset_union_right)
  sUnion_eq := eq_univ_of_forall fun g =>
    mem_sUnion.2 ⟨agreeSet g ∅, ⟨g, ∅, empty_mem_NDPSets, rfl⟩, mem_agreeSet_self⟩
  eq_generateFrom := rfl

/-- `N(f, L)` is open for a closed nowhere dense P-set `L`. -/
theorem isOpen_agreeSet {f : EvalSpace K} {L : Set K} (hL : L ∈ NDPSets K) :
    IsOpen (agreeSet f L) :=
  isTopologicalBasis.isOpen ⟨f, L, hL, rfl⟩

/-- An open set contains a basic neighbourhood `N(g, L)` of each of its points. -/
theorem exists_agreeSet_subset {g : EvalSpace K} {U : Set (EvalSpace K)} (hU : IsOpen U)
    (hg : g ∈ U) : ∃ L ∈ NDPSets K, agreeSet g L ⊆ U := by
  obtain ⟨_, ⟨f, L, hL, rfl⟩, hgf, hsub⟩ := isTopologicalBasis.exists_subset_of_mem_open hg hU
  exact ⟨L, hL, (agreeSet_eq_of_mem hgf).symm ▸ hsub⟩

/-- A neighbourhood of `g` contains some `N(g, L)`. -/
theorem exists_agreeSet_subset_of_mem_nhds {g : EvalSpace K} {u : Set (EvalSpace K)}
    (hu : u ∈ 𝓝 g) : ∃ L ∈ NDPSets K, agreeSet g L ⊆ u := by
  obtain ⟨t, htu, ht, hgt⟩ := mem_nhds_iff.1 hu
  obtain ⟨L, hL, hLt⟩ := exists_agreeSet_subset ht hgt
  exact ⟨L, hL, hLt.trans htu⟩

/-- `N(f, L)` is clopen for a closed nowhere dense P-set `L`. -/
theorem isClopen_agreeSet {f : EvalSpace K} {L : Set K} (hL : L ∈ NDPSets K) :
    IsClopen (agreeSet f L) := by
  refine ⟨isOpen_compl_iff.1 ?_, isOpen_agreeSet hL⟩
  refine isOpen_iff_forall_mem_open.2 fun g hg => ⟨agreeSet g L, fun k hk hkf => hg ?_,
    isOpen_agreeSet hL, mem_agreeSet_self⟩
  rw [← agreeSet_eq_of_mem hkf]
  exact fun x hx => (hk x hx).symm

/-- `EvalSpace K` is zero-dimensional: the sets `N(f, L)` form a basis of clopen sets. -/
instance : ZeroDimensionalSpace (EvalSpace K) :=
  ZeroDimensionalSpace.of_isTopologicalBasis
    (by rintro _ ⟨f, L, hL, rfl⟩; exact isClopen_agreeSet hL) isTopologicalBasis

/-- If every point of `K` lies in a closed nowhere dense P-set, `EvalSpace K` is Hausdorff. -/
theorem t2Space (hK : ∀ x : K, ∃ A ∈ NDPSets K, x ∈ A) : T2Space (EvalSpace K) := by
  refine (t2Space_iff _).2 fun f g hfg => ?_
  obtain ⟨x, hx⟩ : ∃ x, toMap f x ≠ toMap g x := by
    by_contra h
    exact hfg (ContinuousMap.ext fun x => not_not.1 fun hx => h ⟨x, hx⟩)
  obtain ⟨A, hA, hxA⟩ := hK x
  refine ⟨agreeSet f A, agreeSet g A, isOpen_agreeSet hA, isOpen_agreeSet hA,
    mem_agreeSet_self, mem_agreeSet_self, disjoint_left.2 fun k hkf hkg => hx ?_⟩
  exact (hkf x hxA).symm.trans (hkg x hxA)

/-- If every point of `K` lies in a closed nowhere dense P-set, `EvalSpace K` is a Tychonoff
(completely regular Hausdorff) space, as the spaces in the source are assumed to be. -/
theorem t35Space (hK : ∀ x : K, ∃ A ∈ NDPSets K, x ∈ A) : T35Space (EvalSpace K) :=
  have := t2Space hK
  inferInstance

/-- `EvalSpace K` is a Baire space. -/
theorem baireSpace [CompactSpace K] [ZeroDimensionalSpace K] (hsep : HasFSep K) :
    BaireSpace (EvalSpace K) := by
  refine ⟨fun D hDo hDd => ?_⟩
  rw [dense_iff_inter_open]
  rintro O hO ⟨g₀, hg₀⟩
  obtain ⟨L₀, hL₀, hsub₀⟩ := exists_agreeSet_subset hO hg₀
  have step : ∀ (n : ℕ) (p : EvalSpace K × Set K), p.2 ∈ NDPSets K →
      ∃ q : EvalSpace K × Set K, q.2 ∈ NDPSets K ∧ p.2 ⊆ q.2 ∧ q.1 ∈ agreeSet p.1 p.2 ∧
        agreeSet q.1 q.2 ⊆ D n := by
    rintro n ⟨g, L⟩ hL
    obtain ⟨h, hhN, hhD⟩ :=
      (hDd n).inter_open_nonempty _ (isOpen_agreeSet hL) ⟨g, mem_agreeSet_self⟩
    obtain ⟨M, hM, hMsub⟩ :=
      exists_agreeSet_subset ((hDo n).inter (isOpen_agreeSet hL)) ⟨hhD, hhN⟩
    exact ⟨(h, M ∪ L), union_mem_NDPSets hM hL, subset_union_right, hhN,
      (agreeSet_anti subset_union_left).trans (hMsub.trans inter_subset_left)⟩
  choose! next hnextP hsubL hagree hD using step
  let seq : ℕ → EvalSpace K × Set K := fun n => Nat.rec (g₀, L₀) (fun k p => next k p) n
  have hseqS : ∀ n, seq (n + 1) = next n (seq n) := fun _ => rfl
  have hP : ∀ n, (seq n).2 ∈ NDPSets K := by
    intro n
    induction n with
    | zero => exact hL₀
    | succ n ih => rw [hseqS]; exact hnextP n _ ih
  obtain ⟨h, hh⟩ := exists_extend_of_chain hsep (fun n => toMap (seq n).1) (fun n => (seq n).2)
    (fun n => (hP n).1) (fun n => (hP n).2.2)
    (monotone_nat_of_le_succ fun n => by rw [hseqS]; exact hsubL n _ (hP n))
    (fun n x hx => by
      change toMap (next n (seq n)).1 x = toMap (seq n).1 x
      exact hagree n _ (hP n) x hx)
  refine ⟨ofMap h, hsub₀ fun x hx => hh 0 x hx, mem_iInter.2 fun n => ?_⟩
  refine hD n (seq n) (hP n) fun x hx => ?_
  change h x = toMap (next n (seq n)).1 x
  exact hh (n + 1) x hx

end EvalSpace

open EvalSpace

/-! ### The evaluation map -/

/-- The indicator `Bool → ℝ`: `1` for `true`, `0` for `false`. -/
def boolToReal (b : Bool) : ℝ := cond b 1 0

/-- The evaluation map `F(g, x) = 1` if `g x` is true, `0` otherwise. -/
def evalFun (p : EvalSpace K × K) : ℝ := boolToReal (toMap p.1 p.2)

/-- `F(g, ·)` is continuous. -/
theorem continuous_evalFun_left (g : EvalSpace K) : Continuous fun x : K => evalFun (g, x) :=
  continuous_of_discreteTopology.comp (toMap g).continuous

/-- If every point lies in a closed nowhere dense P-set, `F(·, x)` is continuous. -/
theorem continuous_evalFun_right (hK : ∀ x : K, ∃ A ∈ NDPSets K, x ∈ A) (x : K) :
    Continuous fun g : EvalSpace K => evalFun (g, x) := by
  have hc : Continuous fun g : EvalSpace K => toMap g x := by
    rw [continuous_discrete_rng]
    intro b
    rw [isOpen_iff_forall_mem_open]
    intro g hg
    obtain ⟨A, hA, hxA⟩ := hK x
    exact ⟨agreeSet g A, fun k hk => (hk x hxA).trans hg, isOpen_agreeSet hA, mem_agreeSet_self⟩
  exact continuous_of_discreteTopology.comp hc

/-- In a zero-dimensional space, `F` has no point of joint continuity. -/
theorem not_continuousAt_evalFun [ZeroDimensionalSpace K] (p : EvalSpace K × K) :
    ¬ ContinuousAt evalFun p := by
  classical
  obtain ⟨g₀, x₀⟩ := p
  intro hc
  have hmem : evalFun ⁻¹' Metric.ball (evalFun (g₀, x₀)) (1 / 2) ∈ 𝓝 (g₀, x₀) :=
    hc (Metric.ball_mem_nhds _ (by norm_num))
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hmem
  obtain ⟨L, hL, hLu⟩ := exists_agreeSet_subset_of_mem_nhds hu
  have hnot : ¬ interior v ⊆ L := fun h => by
    have hx := interior_maximal h isOpen_interior (mem_interior_iff_mem_nhds.2 hv)
    rw [hL.1.isNowhereDense_iff.1 hL.2.1] at hx
    exact hx
  obtain ⟨y, hyV, hyL⟩ := not_subset.1 hnot
  obtain ⟨W, hW, hyW, hWL⟩ := exists_isClopen_mem_of_isOpen hL.1.isOpen_compl hyL
  let g : C(K, Bool) := ⟨fun x => if x ∈ W then !toMap g₀ x₀ else toMap g₀ x,
    continuous_if (fun a ha => by simp [hW.frontier_eq] at ha) continuousOn_const
      (toMap g₀).continuous.continuousOn⟩
  have hgN : ofMap g ∈ agreeSet g₀ L := fun x hx => by
    change (if x ∈ W then !toMap g₀ x₀ else toMap g₀ x) = toMap g₀ x
    have hxW : x ∉ W := fun hxW => hWL hxW hx
    simp [hxW]
  have hball := huv (show (ofMap g, y) ∈ u ×ˢ v from ⟨hLu hgN, interior_subset hyV⟩)
  change dist (boolToReal (if y ∈ W then !toMap g₀ x₀ else toMap g₀ y))
    (boolToReal (toMap g₀ x₀)) < 1 / 2 at hball
  simp only [hyW] at hball
  revert hball
  cases toMap g₀ x₀ <;> norm_num [boolToReal, Real.dist_eq]

end TopologyByExample.OpenProblems.Solutions.TbeOp0793

end
end _Consolidated_018

-- Source: TbeOp0793/MonotoneMaps.lean
section _Consolidated_019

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
end _Consolidated_019

-- Source: TbeOp0793/ProjectiveCover.lean
section _Consolidated_020

/-!
# Lifting closed nowhere dense P-sets to an extremally disconnected cover

Let `X` be a nonempty compact Hausdorff space in which every point lies in a closed nowhere
dense P-set. We build a nonempty compact Hausdorff, totally disconnected space `K` with the same
property in which any two disjoint countable unions of clopen sets are separated by a clopen set
(`exists_fsep_cover`).

The construction is Gleason's projective cover (A. M. Gleason, *Projective topological spaces*,
Illinois J. Math. 2 (1958)), as used in §3.2 of V. Mykhaylyuk and R. Pol, *On a problem of
Talagrand concerning separately continuous functions* (arXiv:1809.05799). Let `S` be the
Stone–Čech compactification of `X` with the discrete topology and `π : S → X` the extension of
the identity. Mathlib provides the projectivity of `S` and Gleason's Lemma 2.4 (a closed
`E ⊆ S` that `π` maps onto `X` and that is minimal with this property). Then:

* `ρ = π|E` is *irreducible*: no proper closed subset of `E` maps onto `X`;
* a continuous `φ : E → E` with `ρ ∘ φ = ρ` is the identity, so the lift `S → E` of `π` through
  `ρ` given by projectivity is a retraction, and `E`, a retract of the extremally disconnected
  space `S`, is extremally disconnected; in particular it is totally disconnected and has the
  clopen separation property (the closure of the first union is the separating clopen set);
* preimages under `ρ` of closed nowhere dense sets are nowhere dense (irreducibility), and
  preimages of P-sets are P-sets (`ρ` is a closed map).

The paper of Mykhaylyuk and Pol was read; Gleason's paper was not. The retraction argument for
extremal disconnectedness, the transfer of nowhere density and of the P-set property, and the
clopen separation are the agents' own write-up of standard facts. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologyByExample.SpecialPoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

/-- A copy of `X` carrying the discrete topology. -/
structure DiscreteCopy (X : Type) : Type where
  /-- The underlying point of `X`. -/
  val : X

instance (X : Type) : TopologicalSpace (DiscreteCopy X) := ⊥

instance (X : Type) : DiscreteTopology (DiscreteCopy X) := ⟨rfl⟩

section Irreducible

variable {E A : Type*} [TopologicalSpace E]

/-- A continuous self-map `φ` of the domain of an irreducible surjection `ρ` from a Hausdorff
space with `ρ ∘ φ = ρ` is the identity. -/
theorem eq_id_of_comp_eq [T2Space E] {ρ : E → A} (hsurj : Surjective ρ)
    (hmin : ∀ E₀ : Set E, E₀ ≠ univ → IsClosed E₀ → ρ '' E₀ ≠ univ)
    {φ : E → E} (hφ : Continuous φ) (hρφ : ρ ∘ φ = ρ) : φ = id := by
  funext e
  by_contra hne
  obtain ⟨V, V', hV, hV', hφe, he, hVV'⟩ := t2_separation hne
  set U := V' ∩ φ ⁻¹' V with hUdef
  have hU : IsOpen U := hV'.inter (hV.preimage hφ)
  have heU : e ∈ U := ⟨he, hφe⟩
  have hne' : Uᶜ ≠ univ := fun h => (h ▸ mem_univ e : e ∈ Uᶜ) heU
  obtain ⟨x, hx⟩ := ne_univ_iff_exists_notMem _ |>.mp (hmin Uᶜ hne' hU.isClosed_compl)
  obtain ⟨e', rfl⟩ := hsurj x
  have he' : e' ∈ U := by
    by_contra h
    exact hx ⟨e', h, rfl⟩
  have hφe' : φ e' ∈ U := by
    by_contra h
    exact hx ⟨φ e', h, congrFun hρφ e'⟩
  exact disjoint_left.mp hVV' he'.2 hφe'.1

variable [TopologicalSpace A] [CompactSpace E] [T2Space A] {ρ : E → A}

/-- Under an irreducible continuous surjection from a compact space onto a Hausdorff space, the
preimage of a closed nowhere dense set is nowhere dense. -/
theorem isNowhereDense_preimage (hρ : Continuous ρ) (hsurj : Surjective ρ)
    (hmin : ∀ E₀ : Set E, E₀ ≠ univ → IsClosed E₀ → ρ '' E₀ ≠ univ)
    {s : Set A} (hs : IsClosed s) (hnd : IsNowhereDense s) : IsNowhereDense (ρ ⁻¹' s) := by
  rw [(hs.preimage hρ).isNowhereDense_iff]
  rw [hs.isNowhereDense_iff] at hnd
  by_contra hW
  obtain ⟨w, hw⟩ := Set.ne_empty_iff_nonempty.mp hW
  set W := interior (ρ ⁻¹' s)
  have hne' : Wᶜ ≠ univ := fun h => (h ▸ mem_univ w : w ∈ Wᶜ) hw
  obtain ⟨x, hx⟩ :=
    ne_univ_iff_exists_notMem _ |>.mp (hmin Wᶜ hne' isOpen_interior.isClosed_compl)
  have hO : IsOpen (ρ '' Wᶜ)ᶜ :=
    ((isOpen_interior.isClosed_compl.isCompact.image hρ).isClosed).isOpen_compl
  have hOs : (ρ '' Wᶜ)ᶜ ⊆ s := by
    intro y hy
    obtain ⟨k, rfl⟩ := hsurj y
    have hk : k ∈ W := by
      by_contra h
      exact hy ⟨k, h, rfl⟩
    exact (interior_subset hk : k ∈ ρ ⁻¹' s)
  have : x ∈ interior s := interior_maximal hOs hO hx
  rw [hnd] at this
  exact this

/-- Under a continuous map from a compact space to a Hausdorff space, the preimage of a P-set is
a P-set. -/
theorem isPSet_preimage (hρ : Continuous ρ) {s : Set A} (hs : IsPSet s) :
    IsPSet (ρ ⁻¹' s) := by
  rw [isPSet_iff] at hs ⊢
  intro G hG hsG
  have hO : ∀ n, IsOpen (ρ '' (G n)ᶜ)ᶜ := fun n =>
    (((hG n).isClosed_compl.isCompact.image hρ).isClosed).isOpen_compl
  have hsO : ∀ n, s ⊆ (ρ '' (G n)ᶜ)ᶜ := by
    rintro n a ha ⟨k, hk, rfl⟩
    exact hk (hsG n ha)
  obtain ⟨U, hU, hsU, hUO⟩ := hs _ hO hsO
  refine ⟨ρ ⁻¹' U, hU.preimage hρ, preimage_mono hsU, ?_⟩
  intro k hk
  refine mem_iInter.mpr fun n => ?_
  by_contra h
  exact (mem_iInter.mp (hUO hk) n) ⟨k, h, rfl⟩

end Irreducible

/-- A retract of an extremally disconnected space is extremally disconnected. -/
theorem extremallyDisconnected_of_retract {S : Type*} [TopologicalSpace S]
    [ExtremallyDisconnected S] {E : Set S} {h : S → E} (hh : Continuous h)
    (hid : ∀ e : E, h e = e) : ExtremallyDisconnected E := by
  refine ⟨fun U hU => ?_⟩
  have hC : IsOpen (closure (h ⁻¹' U)) :=
    ExtremallyDisconnected.open_closure _ (hU.preimage hh)
  suffices closure U = (↑) ⁻¹' closure (h ⁻¹' U) by
    rw [this]
    exact hC.preimage continuous_subtypeVal
  apply Subset.antisymm
  · refine closure_minimal (fun u hu => subset_closure ?_)
      (isClosed_closure.preimage continuous_subtypeVal)
    change h u ∈ U
    rw [hid]
    exact hu
  · intro e he
    have := map_mem_closure hh he (fun _ hx => hx)
    rwa [hid] at this

/-- An extremally disconnected space has the clopen separation property `HasFSep`. -/
theorem hasFSep_of_extremallyDisconnected {Z : Type*} [TopologicalSpace Z]
    [ExtremallyDisconnected Z] : HasFSep Z := by
  intro U V hU hV hUV
  refine ⟨closure (⋃ n, U n), ⟨isClosed_closure, ExtremallyDisconnected.open_closure _
    (isOpen_iUnion fun n => (hU n).isOpen)⟩, subset_closure, ?_⟩
  exact hUV.closure_left (isOpen_iUnion fun n => (hV n).isOpen)

/-- **Gleason cover.** If every point of a nonempty compact Hausdorff space lies in a closed
nowhere dense P-set, there is a nonempty compact Hausdorff, totally disconnected space with the
same property and with the clopen separation property `HasFSep`. -/
theorem exists_fsep_cover {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Nonempty X]
    (hX : ∀ x : X, ∃ A : Set X, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A) :
    ∃ (K : Type) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧
      TotallyDisconnectedSpace K ∧ Nonempty K ∧ HasFSep K ∧
      ∀ x : K, ∃ A : Set K, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A := by
  set S := StoneCech (DiscreteCopy X)
  have hS : CompactT2.Projective S := StoneCech.projective
  have : ExtremallyDisconnected S := hS.extremallyDisconnected
  have hid : Continuous (DiscreteCopy.val : DiscreteCopy X → X) := continuous_of_discreteTopology
  set π : S → X := stoneCechExtend hid
  have hπ : Continuous π := continuous_stoneCechExtend hid
  have hπsurj : Surjective π := fun x =>
    ⟨stoneCechUnit (⟨x⟩ : DiscreteCopy X), congrFun (stoneCechExtend_extends hid) ⟨x⟩⟩
  obtain ⟨E, hEc, hEonto, hEmin⟩ := exists_compact_surjective_zorn_subset hπ hπsurj
  set ρ : E → X := E.domRestrict π
  have hρ : Continuous ρ := hπ.continuousOn.domRestrict
  have hρsurj : Surjective ρ := fun x => by
    obtain ⟨d, hd, rfl⟩ := (hEonto ▸ mem_univ x : x ∈ π '' E)
    exact ⟨⟨d, hd⟩, rfl⟩
  obtain ⟨h, hh, hρh⟩ := hS hπ hρ hρsurj
  have hφ : h ∘ Subtype.val = id := eq_id_of_comp_eq hρsurj hEmin
    (hh.comp continuous_subtypeVal) (by rw [← comp_assoc, hρh]; rfl)
  have : ExtremallyDisconnected E :=
    extremallyDisconnected_of_retract hh (fun e => congrFun hφ e)
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨e₀, -⟩ := hρsurj x₀
  refine ⟨E, inferInstance, hEc, inferInstance, inferInstance, ⟨e₀⟩,
    hasFSep_of_extremallyDisconnected, fun k => ?_⟩
  obtain ⟨A, hAc, hAnd, hAP, hkA⟩ := hX (ρ k)
  exact ⟨ρ ⁻¹' A, hAc.preimage hρ, isNowhereDense_preimage hρ hρsurj hEmin hAc hAnd,
    isPSet_preimage hρ hAP, hkA⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0793

end
end _Consolidated_020

-- Source: TbeOp1059/Baire.lean
section _Consolidated_021

/-!
# Countable sums of nowhere separable compacta have no separable compact condensation

Let `K` be a nonempty compact space in which no nonempty open set is separable, and let `ι` be a
countable nonempty space (in the application, `ℕ` with the discrete topology, so that `ι × K` is
the sum of countably many copies of `K`). Then `ι × K` admits no continuous bijection onto a
separable compact Hausdorff space. By the Baire category theorem one copy of `K` would map onto a
set with nonempty interior; an open subset of a separable space is separable, and the copy of `K`
is embedded, so `K` would have a nonempty separable open subset.

This is the case of compact summands of Theorem 3.2(1) of I. Juhász, J. van Mill and L. Soukup,
*Condensations with extra properties*, arXiv:2511.13850v1 (2025), an unrefereed preprint, which
was read in full. The transfer of non-separability through the embedding is written out here.
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- For a countable nonempty space `ι` (for instance a countable discrete one, giving a sum of
copies of `K`) and a nonempty, nowhere separable compact space `K`, the product `ι × K` admits no
continuous bijection onto a separable compact Hausdorff space. -/
theorem no_compact_separable_condensation {ι K C : Type*} [TopologicalSpace ι]
    [Countable ι] [Nonempty ι] [TopologicalSpace K] [CompactSpace K] [Nonempty K]
    (hK : NowhereSeparable K) [TopologicalSpace C] [CompactSpace C] [T2Space C]
    [SeparableSpace C] (g : ι × K → C) (hg : Continuous g) (hbij : Bijective g) :
    False := by
  have hφc : ∀ i : ι, Continuous fun k : K => g (i, k) := fun i =>
    hg.comp (Continuous.prodMk_right i)
  have hcl : ∀ i : ι, IsClosed (range fun k : K => g (i, k)) := fun i =>
    (isCompact_range (hφc i)).isClosed
  have hU : ⋃ i : ι, range (fun k : K => g (i, k)) = univ := by
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨⟨i, k⟩, rfl⟩ := hbij.2 y
    exact mem_iUnion.mpr ⟨i, k, rfl⟩
  have : Nonempty C := ⟨g (Classical.arbitrary ι, Classical.arbitrary K)⟩
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hcl hU
  set φ : K → C := fun k => g (i, k) with hφdef
  set U := interior (range φ)
  have hφinj : Injective φ := fun a b h => (Prod.ext_iff.mp (hbij.1 h)).2
  have hemb : IsClosedEmbedding φ := (hφc i).isClosedEmbedding hφinj
  obtain ⟨c, hcc, hcd⟩ := exists_countable_dense C
  have hUc : U ⊆ closure (U ∩ c) := hcd.open_subset_closure_inter isOpen_interior
  have hUφ : U ⊆ range φ := interior_subset
  refine hK (φ ⁻¹' U) (isOpen_interior.preimage (hφc i)) ?_ ⟨φ ⁻¹' (U ∩ c), ?_, ?_⟩
  · obtain ⟨y, hy⟩ := hi
    obtain ⟨k, rfl⟩ := hUφ hy
    exact ⟨k, hy⟩
  · exact (hcc.mono inter_subset_right).preimage hφinj
  · intro v hv
    rw [hemb.isInducing.closure_eq_preimage_closure_image, mem_preimage,
      image_preimage_eq_of_subset (inter_subset_left.trans hUφ)]
    exact hUc hv

end TopologyByExample.OpenProblems.Solutions.TbeOp1059

end
end _Consolidated_021

-- Source: TbeOp1126/Compactification.lean
section _Consolidated_022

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
end _Consolidated_022
