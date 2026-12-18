/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.FiberBounds
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.SeparationMore
import all TopologyByExample.Theorems.FiberBounds
import all TopologyByExample.Theorems.InseparableActions
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Tactic.TypeStar

/-!
# Counting points by network membership and multiplicity

The network code may distinguish points even when opens do not. Equality of
codes still implies equality of neighbourhood filters. Thus any bound on
the size of each indistinguishability class also bounds each code fibre.
This extends the basis argument in the solutions to TBE-OP-11028 and 11030.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.NetworkMultiplicity

open HomeoGroups

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The two factors in the bound are the number of possible network codes and
a uniform bound on the number of indistinguishable copies of any point. -/
theorem network_bound {N : Set (Set X)} (hN : Cardinals.IsNetwork N)
    {μ : Cardinal.{u}} (hμ : ∀ x : X, #{y : X | Inseparable y x} ≤ μ) :
    #X ≤ 2 ^ #N * μ := by
  let code (x : X) : Set N := {V | x ∈ V.val}
  have transfer {x y : X} (he : code x = code y) {U : Set X} (ho : IsOpen U)
      (hx : x ∈ U) : y ∈ U := by
    obtain ⟨V, hv, hxv, hsub⟩ := hN x U ho hx
    have hm : (⟨V, hv⟩ : N) ∈ code x := hxv
    rw [he] at hm
    exact hsub hm
  rw [← mk_set]
  apply mk_le_mk_mul_of_mk_preimage_le code
  intro t
  rcases (code ⁻¹' {t}).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · simp [he]
  change code x = t at hx
  refine (mk_le_mk_of_subset ?_).trans (hμ x)
  intro y hy
  have he := (show code y = t from hy).trans hx.symm
  exact inseparable_iff_forall_isOpen.mpr fun _ ho ↦ ⟨transfer he ho, transfer he.symm ho⟩

private abbrev Small (X : Type u) [TopologicalSpace X] :=
  ∀ x : X, {y : X | Inseparable y x}.Countable

private theorem small_network [h : CountableNetwork X] (hf : Small X) : #X ≤ 𝔠 := by
  obtain ⟨N, hn, hN⟩ := h.out
  have hcard : 2 ^ #N ≤ 𝔠 := by
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hn)
  exact (network_bound hN (μ := 𝔠) fun x ↦
    (le_aleph0_iff_set_countable.mpr (hf x)).trans aleph0_le_continuum).trans
      ((mul_le_mul' hcard le_rfl).trans_eq (mul_eq_self aleph0_le_continuum))

private theorem small_basis [h : WeightAtMostContinuum X] (hf : Small X) : #X ≤ 2 ^ 𝔠 := by
  obtain ⟨B, hb, hs⟩ := h.out
  have hn : Cardinals.IsNetwork B := fun _ _ ho hx ↦ hb.exists_subset_of_mem_open hx ho
  have hle := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (network_bound hn (μ := 2 ^ 𝔠) fun x ↦
    (le_aleph0_iff_set_countable.mpr (hf x)).trans hle).trans
      ((mul_le_mul' (power_le_power_left two_ne_zero hs) le_rfl).trans_eq (mul_eq_self hle))

private theorem dispersion [h : HasCountableDispersionSet X] : Small X := by
  obtain ⟨D, hd, ht⟩ := h.exists_set
  intro x
  let F := {y : X | Inseparable y x}
  have hs : (F \ D).Subsingleton := by
    apply ht _ (sdiff_subset_compl _ _)
    intro U V hu _ _ hU hV
    obtain ⟨a, ha, hua⟩ := hU
    obtain ⟨b, hb, hvb⟩ := hV
    have he : Inseparable a b := (show Inseparable a x from ha.1).trans
      (show Inseparable b x from hb.1).symm
    exact ⟨b, hb, (he.mem_open_iff hu).mp hua, hvb⟩
  exact (hs.countable.union hd).mono fun _ hy ↦ or_iff_not_imp_right.mpr fun h ↦ ⟨hy, h⟩

private theorem sequence (h : ¬ HasNontrivialConvergentSequence X) : Small X := by
  intro x
  apply Set.Finite.countable
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  apply h
  refine ⟨fun n ↦ (e n).val, x, Subtype.val_injective.comp e.injective, ?_⟩
  intro U hU
  change ∀ᶠ n in atTop, (e n).val ∈ U
  exact Eventually.of_forall fun n ↦ mem_of_mem_nhds
    ((show Inseparable (e n).val x from (e n).property).specializes hU)

private theorem abelian [AbelianHomeomorphismGroup X] : Small X :=
  fun x ↦ (finite_coe_iff.mp (finite_fiber_abelian (𝓝 x)) :
    {y : X | 𝓝 y = 𝓝 x}.Finite).countable

/-- Counting points using a countable network and an abelian homeomorphism group. -/
theorem network_abelian [CountableNetwork X] [AbelianHomeomorphismGroup X] :
    #X ≤ 𝔠 :=
  small_network abelian

/-- Counting points using weight at most the continuum and an abelian homeomorphism group. -/
theorem basis_abelian [WeightAtMostContinuum X] [AbelianHomeomorphismGroup X] :
    #X ≤ 2 ^ 𝔠 :=
  small_basis abelian

private theorem torsion [TorsionHomeomorphismGroup X] : Small X :=
  fun x ↦ (finite_coe_iff.mp (finite_fiber_torsion (𝓝 x)) :
    {y : X | 𝓝 y = 𝓝 x}.Finite).countable

/-- Counting points using a countable network and a torsion homeomorphism group. -/
theorem network_torsion [CountableNetwork X] [TorsionHomeomorphismGroup X] :
    #X ≤ 𝔠 :=
  small_network torsion

/-- Counting points using weight at most the continuum and a torsion homeomorphism group. -/
theorem basis_torsion [WeightAtMostContinuum X] [TorsionHomeomorphismGroup X] :
    #X ≤ 2 ^ 𝔠 :=
  small_basis torsion

private theorem countable [CountableHomeomorphismGroup X] : Small X :=
  fun x ↦ (finite_coe_iff.mp (finite_fiber (𝓝 x)) :
    {y : X | 𝓝 y = 𝓝 x}.Finite).countable

/-- Counting points using a countable network and a countable homeomorphism group. -/
theorem network_countable [CountableNetwork X] [CountableHomeomorphismGroup X] :
    #X ≤ 𝔠 :=
  small_network countable

/-- Counting points using weight at most the continuum and a countable homeomorphism group. -/
theorem basis_countable [WeightAtMostContinuum X] [CountableHomeomorphismGroup X] :
    #X ≤ 2 ^ 𝔠 :=
  small_basis countable

/-- Counting points using a countable network and a countable dispersion set. -/
theorem network_dispersion [CountableNetwork X] [HasCountableDispersionSet X] :
    #X ≤ 𝔠 :=
  small_network dispersion

/-- Counting points using weight at most the continuum and a countable dispersion set. -/
theorem basis_dispersion [WeightAtMostContinuum X] [HasCountableDispersionSet X] :
    #X ≤ 2 ^ 𝔠 :=
  small_basis dispersion

/-- Counting points using a countable network and no injective convergent sequence. -/
theorem network_sequence [CountableNetwork X] (h : ¬ HasNontrivialConvergentSequence X) :
    #X ≤ 𝔠 :=
  small_network (sequence h)

/-- Counting points using weight at most the continuum and no injective convergent sequence. -/
theorem basis_sequence [WeightAtMostContinuum X] (h : ¬ HasNontrivialConvergentSequence X) :
    #X ≤ 2 ^ 𝔠 :=
  small_basis (sequence h)


/-- Regular open sets are recovered by taking the interior of the closure
of their traces on a dense set. This needs no separation hypothesis. -/
theorem regular_open_bound {D : Set X} (hd : Dense D) :
    #{U : Set X | IsRegularOpen U} ≤ 2 ^ #D := by
  let B := {U : Set X | IsRegularOpen U}
  let trace (U : B) := (Subtype.val : D → X) ⁻¹' U.val
  have recover (U : B) : interior (closure (Subtype.val '' trace U)) = U.val := by
    have hp : IsRegularOpen U.val := U.property
    have hs : Subtype.val '' trace U = D ∩ U.val := by
      ext z
      exact ⟨by rintro ⟨d, h, rfl⟩; exact ⟨d.property, h⟩,
        fun hz ↦ ⟨⟨z, hz.1⟩, hz.2, rfl⟩⟩
    rw [hs, show closure (D ∩ U.val) = closure U.val from
      Subset.antisymm (closure_mono inter_subset_right)
        (closure_minimal (fun z hz ↦ hp.isOpen.closure_inter ⟨hd z, hz⟩) isClosed_closure)]
    exact hp
  rw [← mk_set]
  apply mk_le_of_injective (f := trace)
  intro U V he
  exact Subtype.ext (by rw [← recover U, ← recover V, he])

/-- The regular open basis of a separable semiregular space has size at most
the continuum. This is the obstruction in TBE-OP-10868. -/
theorem weight_of_semiregular_separable [h : SemiregularSpace X] [SeparableSpace X] :
    WeightAtMostContinuum X := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense X
  refine ⟨{U : Set X | IsRegularOpen U}, h.isTopologicalBasis, (regular_open_bound hdense).trans ?_⟩
  rw [← two_power_aleph0]
  exact power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hd)

/-- In a semi-Hausdorff space, regular open membership codes are injective
even when regular open sets do not form a basis. -/
theorem cardinal_of_semiHausdorff_separable [h : SemiHausdorffSpace X] [SeparableSpace X] :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense X
  let B := {U : Set X | IsRegularOpen U}
  let code (x : X) : Set B := {U | x ∈ U.val}
  have hi : Function.Injective code := by
    intro x y he
    by_contra hn
    obtain ⟨U, hu, hx, hy⟩ := h.out hn
    have hm : (⟨U, hu⟩ : B) ∈ code x := hx
    rw [he] at hm
    exact hy hm
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set]
  apply power_le_power_left two_ne_zero
  rw [← two_power_aleph0]
  exact (regular_open_bound hdense).trans
    (power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hd))

end TopologyByExample.NetworkMultiplicity
