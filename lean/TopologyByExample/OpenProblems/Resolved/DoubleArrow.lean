/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ExpandableNetwork
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.DoubleArrowNetwork
import TopologyByExample.Spaces.DoubleArrow
import all TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242

/-!
# Covering properties of the function space of the double arrow

Let `K` be the double arrow space, a compact separable linearly ordered space. Every subspace of
`C_p(K)` is subparacompact, submetacompact, metacompact and orthocompact, and `C_p(K)` is a
`σ`-space, because `C_p(K)` has a network which is a countable union of discrete families of
closed sets with point-finite open expansions. On the other hand `C_p(K)` and its closed subspace
`C_p(K, {0, 1})` are not Lindelöf: the characteristic functions of the initial segments ending
at a jump of `K` form an uncountable closed discrete set. This answers thirteen questions
from Tkachuk's problem books and Gruenhage's survey in the negative, in ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DoubleArrowCp

open ExpandableNetwork TkachukCpOpenProblems DoubleArrow
open Solutions.TbeOp1450 (exists_jump)
open Solutions.TbeOp1450.DA (not_countable_Ioo)

/-- The double arrow space. -/
local notation "K" => DoubleArrow

private theorem upper_zero_le' (p : K) : upper 0 zero_lt_one ≤ p := by
  induction p using DoubleArrow.induction with
  | lower y hy => simpa using hy
  | upper y hy => simp

private theorem isClopen_Iic {a : unitInterval} (h0 : 0 < a) (h1 : a < 1) :
    IsClopen (Iic (lower a h0)) := by
  refine ⟨isClosed_Iic, ?_⟩
  rw [← (lower_covBy_upper (hx := h0) (hx' := h1)).Iio_eq]
  exact isOpen_Iio

open Classical in
/-- The characteristic function of the initial segment ending at the lower point over `a`. -/
private noncomputable def chi (a : {a : unitInterval // 0 < a ∧ a < 1}) : CpSpaceBool K :=
  ⟨fun x ↦ decide (x ≤ lower a.val a.property.1), by
    rw [continuous_bool_rng true]
    convert isClopen_Iic a.property.1 a.property.2 using 1
    ext x
    simp⟩

private theorem chi_eq_true {a : {a : unitInterval // 0 < a ∧ a < 1}} {x : K} :
    (chi a).val x = true ↔ x ≤ lower a.val a.property.1 := by simp [chi]

private theorem chi_eq_false {a : {a : unitInterval // 0 < a ∧ a < 1}} {x : K} :
    (chi a).val x = false ↔ lower a.val a.property.1 < x := by simp [chi]

private def toReal (b : Bool) : ℝ := if b then 1 else 0

private theorem isClosedEmbedding_toReal : IsClosedEmbedding toReal := by
  refine continuous_of_discreteTopology.isClosedEmbedding fun a b h ↦ ?_
  cases a <;> cases b <;> simp_all [toReal]

private theorem isOpen_eval (x : K) (b : Bool) : IsOpen {f : CpSpaceBool K | f.val x = b} := by
  have h : Continuous fun f : CpSpaceBool K ↦ f.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  change IsOpen ((fun f : CpSpaceBool K ↦ f.val x) ⁻¹' {b})
  exact (isOpen_discrete _).preimage h

/-- Every function has a neighbourhood containing at most one characteristic function. -/
private theorem exists_nhds (g : CpSpaceBool K) :
    ∃ U ∈ 𝓝 g, {a | chi a ∈ U}.Subsingleton := by
  by_cases h0 : g.val (upper 0 zero_lt_one) = true
  swap
  · refine ⟨_, (isOpen_eval (upper 0 zero_lt_one) false).mem_nhds (by simpa using h0),
      fun a ha ↦ ?_⟩
    have := chi_eq_false.1 ha
    exact absurd this (not_lt.2 (upper_zero_le' _))
  by_cases h1 : g.val (lower 1 zero_lt_one) = false
  swap
  · refine ⟨_, (isOpen_eval (lower 1 zero_lt_one) true).mem_nhds (by simpa using h1),
      fun a ha ↦ ?_⟩
    have := lower_le_lower.1 (chi_eq_true.1 ha)
    exact absurd a.property.2 (not_lt.2 this)
  have hc : Continuous fun x ↦ toReal (g.val x) :=
    isClosedEmbedding_toReal.continuous.comp g.property
  obtain ⟨b, c, hbc, -, -, hb, hc⟩ := exists_jump (fun x ↦ toReal (g.val x)) hc
    (isClosed_singleton (x := (1 : ℝ))) (isClosed_singleton (x := (0 : ℝ))) (by simp)
    (upper_zero_le' (lower 1 zero_lt_one))
    (fun p _ ↦ by cases h : g.val p <;> simp [toReal]) (by simp [toReal, h0])
    (by simp [toReal, h1])
  have hb' : g.val b = true := by
    by_contra h
    simp [toReal, h] at hb
  have hc' : g.val c = false := by
    by_contra h
    simp [toReal, h] at hc
  refine ⟨_, ((isOpen_eval b true).inter (isOpen_eval c false)).mem_nhds ⟨hb', hc'⟩, ?_⟩
  have key : ∀ a, chi a ∈ ({f | f.val b = true} ∩ {f | f.val c = false} : Set (CpSpaceBool K)) →
      lower a.val a.property.1 = b := fun a ha ↦
    le_antisymm (hbc.le_of_lt (chi_eq_false.1 ha.2)) (chi_eq_true.1 ha.1)
  intro a ha a' ha'
  exact Subtype.ext (lower_inj.1 ((key a ha).trans (key a' ha').symm))

private theorem not_lindelof_bool : ¬ LindelofSpace (CpSpaceBool K) := by
  intro h
  choose U hU hsub using exists_nhds
  obtain ⟨s, hs, hcov⟩ := countable_cover_nhds hU
  have hc : (univ : Set {a : unitInterval // 0 < a ∧ a < 1}).Countable := by
    refine (hs.biUnion fun g _ ↦ (hsub g).countable).mono fun a _ ↦ ?_
    obtain ⟨g, hg, hga⟩ := mem_iUnion₂.1 (hcov.symm ▸ mem_univ (chi a))
    exact mem_iUnion₂.2 ⟨g, hg, hga⟩
  exact not_countable_Ioo (countable_coe_iff.1 (countable_univ_iff.1 hc))

/-- Two-valued functions as real functions. -/
private def inclusion (f : CpSpaceBool K) : CpSpace K :=
  ⟨fun x ↦ toReal (f.val x), isClosedEmbedding_toReal.continuous.comp f.property⟩

private theorem isClosedEmbedding_inclusion : IsClosedEmbedding inclusion := by
  have hpi : IsEmbedding fun (f : K → Bool) (x : K) ↦ toReal (f x) :=
    IsEmbedding.piMap fun _ ↦ isClosedEmbedding_toReal.isEmbedding
  have hemb : IsEmbedding inclusion :=
    .of_comp (Continuous.subtype_mk (hpi.continuous.comp continuous_subtypeVal) _)
      continuous_subtypeVal (hpi.comp ⟨⟨rfl⟩, Subtype.val_injective⟩)
  refine ⟨hemb, ?_⟩
  have hr : range inclusion = ⋂ x, {f : CpSpace K | f.val x ∈ range toReal} := by
    ext f
    refine ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨g, rfl⟩
      exact mem_iInter.2 fun x ↦ ⟨g.val x, rfl⟩
    · choose g hg using fun x ↦ mem_iInter.1 h x
      have hgc : Continuous g := by
        rw [isClosedEmbedding_toReal.isInducing.continuous_iff]
        exact f.property.congr fun x ↦ (hg x).symm
      exact ⟨⟨g, hgc⟩, Subtype.ext (funext hg)⟩
  rw [hr]
  exact isClosed_iInter fun x ↦ isClosedEmbedding_toReal.isClosed_range.preimage
    ((continuous_apply x).comp continuous_subtypeVal)

private theorem not_lindelof : ¬ LindelofSpace (CpSpace K) := fun _ ↦
  not_lindelof_bool isClosedEmbedding_inclusion.LindelofSpace

private theorem not_hereditarilyLindelof : ¬ HereditarilyLindelofSpace (CpSpace K) := fun _ ↦
  not_lindelof inferInstance

private theorem network : HasExpandableNetwork (CpSpace K) :=
  DoubleArrowNetwork.hasExpandableNetwork_cp

/-- **TBE-OP-1858**, negative answer. -/
theorem op1858 : ¬ CpTheoryAndFunctionSpaces.CpSubparacompactImpliesLindelof := fun h ↦
  not_lindelof (h K inferInstance network.isSubparacompact)

/-- **TBE-OP-1882**, negative answer. -/
theorem op1882 : ¬ CompactCpSubparacompactImpliesLindelof := fun h ↦
  not_lindelof (h K inferInstance inferInstance inferInstance network.isSubparacompact)

/-- **TBE-OP-3908**, negative answer. -/
theorem op3908 : ¬ CpHereditarilySubparacompactImpliesLindelof := fun h ↦
  not_lindelof (h K inferInstance fun S ↦ (network.subtype S).isSubparacompact)

/-- **TBE-OP-3530**, negative answer. -/
theorem op3530 : ¬ CpHereditarilySubparacompactImpliesHereditarilyLindelof := fun h ↦
  not_hereditarilyLindelof (h K inferInstance fun S ↦ (network.subtype S).isSubparacompact)

/-- **TBE-OP-3895**, negative answer. -/
theorem op3895 : ¬ CompactCpHereditarilySubparacompactImpliesHereditarilyLindelof := fun h ↦
  not_hereditarilyLindelof (h K inferInstance inferInstance inferInstance
    fun S ↦ (network.subtype S).isSubparacompact)

/-- **TBE-OP-3902**, negative answer. -/
theorem op3902 : ¬ CompactZdCpBoolSubparacompactImpliesLindelof := fun h ↦
  not_lindelof_bool (h K inferInstance inferInstance inferInstance inferInstance
    (network.comap isClosedEmbedding_inclusion.isInducing).isSubparacompact)

/-- **TBE-OP-4152**, negative answer. -/
theorem op4152 : ¬ CpHereditarilySubmetacompactImpliesHereditarilyLindelof := fun h ↦
  not_hereditarilyLindelof (h K inferInstance fun S ↦ (network.subtype S).isSubmetacompact)

/-- **TBE-OP-4392**, negative answer. -/
theorem op4392 : ¬ CompactCpHereditarilySubmetacompactImpliesHereditarilyLindelof := fun h ↦
  not_hereditarilyLindelof (h K inferInstance inferInstance inferInstance
    fun S ↦ (network.subtype S).isSubmetacompact)

/-- **TBE-OP-2303**, negative answer. -/
theorem op2303 : ¬ CpHereditarilyMetacompactImpliesHereditarilyLindelof := fun h ↦
  not_hereditarilyLindelof (h K inferInstance fun S ↦ (network.subtype S).metacompactSpace)

/-- **TBE-OP-2746**, negative answer. -/
theorem op2746 : ¬ CompactCpHereditarilyMetacompactImpliesHereditarilyLindelof := fun h ↦
  not_hereditarilyLindelof (h K inferInstance inferInstance inferInstance
    fun S ↦ (network.subtype S).metacompactSpace)

/-- **TBE-OP-2755**, negative answer. -/
theorem op2755 : ¬ CpHereditarilyMetacompactImpliesLindelof := fun h ↦
  not_lindelof (h K inferInstance fun S ↦ (network.subtype S).metacompactSpace)

/-- **TBE-OP-3906**, negative answer. -/
theorem op3906 : ¬ CpHereditarilyOrthocompactImpliesLindelof := fun h ↦
  not_lindelof (h K inferInstance fun S ↦ (network.subtype S).isOrthocompact)

/-- **TBE-OP-1876**, negative answer. -/
theorem op1876 : ¬ RecentProgress2.ArhangelskiiCpSigmaSpaceImpliesCosmic := fun h ↦ by
  have : T35Space (CpSpace K) := inferInstanceAs (T35Space {f : K → ℝ // Continuous f})
  exact not_lindelof (Solutions.TbeOp1242.lindelofSpace_of_isCosmicSpace
    (h K inferInstance network.isSigmaSpace).2)

end TopologyByExample.OpenProblems.Resolved.DoubleArrowCp

end
