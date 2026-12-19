/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Instances.CantorSet
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
import TopologyByExample.Theorems.LuzinSets

/-!
# Q-sets and their finite powers in Model 7a

A Q-set has size less than the continuum because all its subsets can
be coded by countable sequences of open sets. In Model 7a it therefore
has size ℵ₁, as does every nonempty finite power. We transfer Silver's
theorem from the real line to arbitrary separable metrizable spaces of
that size using a countable clopen basis and the Cantor set.

The same argument supplies a Q-set of size ℵ₁ in this model, so the
universal property in TBE-OP-0571 holds nonvacuously.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.StrongQSets

open Set Topology TopologicalSpace Cardinal SetTheory SuslinLine PearlTopologyProceedings1

variable {X : Type} [TopologicalSpace X]

/-- Coding all subsets by sequences of opens gives the strict cardinal bound. -/
public theorem small (h : IsQSet X) : #X < 𝔠 := by
  obtain ⟨_, hs, hm, hg⟩ := h
  let _ := metrizableSpaceMetric X
  let decode (c : LuzinGeneric.OpenSequences X) : Set X := ⋂ n, (c 0 n : Set X)
  have hd : Function.Surjective decode := by
    intro S
    obtain ⟨U, ho, he⟩ := (hg S).eq_iInter_nat
    exact ⟨fun _ n ↦ ⟨U n, ho n⟩, he.symm⟩
  calc
    #X < 2 ^ #X := cantor _
    _ = #(Set X) := mk_set.symm
    _ ≤ #(LuzinGeneric.OpenSequences X) := mk_le_of_surjective hd
    _ ≤ 𝔠 := LuzinGeneric.cardinal_openSequences

private theorem real_code [SecondCountableTopology X] [T35Space X] [Nonempty X]
    (h : #X < 𝔠) : ∃ f : X → ℝ, Continuous f ∧ Function.Injective f := by
  have hb : IsTopologicalBasis {s : Set X | IsClopen s} :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
      (CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum h)
  obtain ⟨B, hB, hc, ht⟩ := hb.exists_countable
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨U, hu, _⟩ := ht.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  obtain ⟨V, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
  let f (p : X) (n : ℕ) := (V n).boolIndicator p
  have hf : Continuous f := continuous_pi fun n ↦
    (continuous_boolIndicator_iff_isClopen _).mpr (hB (mem_range_self n))
  have hi : Function.Injective f := by
    intro p q he
    by_contra hpq
    obtain ⟨_, ⟨n, rfl⟩, hp, hsub⟩ := ht.exists_subset_of_mem_open
      (show p ∈ ({q} : Set X)ᶜ from hpq) isClosed_singleton.isOpen_compl
    have hq : q ∈ V n := ((V n).mem_iff_boolIndicator q).mpr
      ((congrFun he n).symm.trans (((V n).mem_iff_boolIndicator p).mp hp))
    exact hsub hq rfl
  let e := cantorSetHomeomorphNatToBool.symm
  exact ⟨Subtype.val ∘ e ∘ f, continuous_subtypeVal.comp (e.continuous.comp hf),
    Subtype.val_injective.comp (e.injective.comp hi)⟩

/-- Silver's result for sets of reals extends to all separable metrizable spaces of size ℵ₁. -/
public theorem of_size [SeparableSpace X] [MetrizableSpace X]
    (hMA : MartinsAxiomSigmaCentredFull) (hCH : continuum.{0} ≠ ℵ₁) (hX : #X = ℵ₁) :
    IsQSet X := by
  have hunc : ¬ Countable X := fun hc ↦ aleph0_lt_aleph_one.not_ge
    (hX ▸ (mk_le_aleph0 (α := X)))
  have : Uncountable X := ⟨hunc⟩
  let _ := metrizableSpaceMetric X
  obtain ⟨f, hf, hi⟩ := real_code (X := X) (hX.trans_lt
    (aleph_one_le_continuum.lt_of_ne (Ne.symm hCH)))
  refine ⟨hunc, inferInstance, inferInstance, fun S ↦ ?_⟩
  obtain ⟨U, ho, he⟩ := GruenhageNyikos.exists_gDelta_of_maSigmaCentred_not_ch hMA hCH
    (mk_range_le.trans hX.le) (show f '' S ⊆ range f from image_subset_range _ _)
  have hpre := congrArg (fun T ↦ f ⁻¹' T) he
  simp only [preimage_image_eq _ hi, preimage_inter, preimage_range, univ_inter] at hpre
  exact hpre.symm ▸ (IsGδ.iInter_of_isOpen ho).preimage hf

/-- In Model 7a the positive side of TBE-OP-0571 holds and Q-sets exist. -/
public theorem nonvacuous
    (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
      ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    (∃ A : Set ℝ, #A = ℵ₁ ∧ IsQSet A) ∧ PearlS01EveryQSetIsStrong := by
  obtain ⟨A, ha⟩ := le_mk_iff_exists_set.mp
    (mk_real ▸ aleph_one_le_continuum : ℵ₁ ≤ #ℝ)
  refine ⟨⟨A, ha, of_size h.2.1 h.2.2.1 ha⟩, ?_⟩
  intro Y _ hy n hn
  have hlt := (small hy).trans_eq h.2.2.2
  have hle : #Y ≤ ℵ₁ := by
    rw [← Order.lt_succ_iff, succ_aleph, one_add_one_eq_two]
    exact hlt
  have hlo : ℵ₁ ≤ #Y := le_of_not_gt fun hlt' ↦
    hy.1 (mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp hlt'))
  obtain ⟨_, hs, hm, _⟩ := hy
  let _ := metrizableSpaceMetric Y
  apply of_size h.2.1 h.2.2.1
  rw [mk_arrow, lift_uzero, lift_uzero, mk_fin, power_natCast, hle.antisymm hlo,
    power_nat_eq aleph0_lt_aleph_one.le hn]

/-- TBE-OP-0571, affirmative half in a model with uncountable Q-sets. -/
public theorem every_qSet_strong
    (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
      ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    PearlS01EveryQSetIsStrong :=
  (nonvacuous h).2

assert_standard_axioms nonvacuous
assert_standard_axioms every_qSet_strong

end TopologyByExample.OpenProblems.Resolved.StrongQSets
