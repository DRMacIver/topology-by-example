/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.SmallDiagonalReflection

/-!
# Flagship Set-Theoretic Topology Consistency Resolutions under CH (Batch 2)

This module proves two classical Continuum Hypothesis results resolving two S-tier open problems
from `SetTheoreticFlagship` as consistent half-awards (paired with
`TopologyByExample.Forcing.chIndependentOfZFC`):

1. `TBE-OP-0041` (`HusekSmallDiagonalMetrizable`, `consistent` under CH; I. Juhász and
   Z. Szentmiklóssy, *Convergent free sequences in compact spaces*, Proc. AMS 116 (1992),
   1153–1160): by `SmallDiagonalReflection.metrizable_of_separable_closures`, it suffices to show
   that the closure `K = closure S` of every countable subset `S ⊆ X` is metrizable. Under CH,
   the complements of closures of subsets of `S` form a family of at most `2^{ℵ₀} = ℵ₁` open
   subsets of `K` separating ordered pairs, so `SmallDiagonalReflection.metrizable_of_fibres`
   implies `MetrizableSpace K`.
2. `TBE-OP-0068` (`SzymanskiOmegaStarHomeomorphicOmega1Star`, `consistent_not` under CH):
   under CH, `#BetaNatRemainder ≤ 2 ^ 𝔠 = 2 ^ ℵ₁ < 2 ^ 2 ^ ℵ₁ = #(Ultrafilter OmegaOne)`,
   so `ω*` and `ω₁*` have different cardinalities and cannot be homeomorphic.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryFlagship2

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship

/-! ### 1. Hušek's small diagonal problem under CH (TBE-OP-0041) -/

/-- Under CH (`𝔠 = ℵ₁`), every compact Hausdorff space with a small diagonal is metrizable
(I. Juhász and Z. Szentmiklóssy, 1992). -/
theorem husekSmallDiagonalMetrizable_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    HusekSmallDiagonalMetrizable := by
  classical
  intro X _ _ _ hSD
  refine SmallDiagonalReflection.metrizable_of_separable_closures hSD fun S hScount => ?_
  let K : Type := closure S
  have : CompactSpace K := isCompact_iff_compactSpace.mp (isClosed_closure (s := S)).isCompact
  let S' : Set K := {z : K | z.val ∈ S}
  have hS'count : S'.Countable := hScount.preimage Subtype.val_injective
  have hS'dense : Dense S' := by
    rw [dense_iff_closure_eq]
    ext z
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff]
    intro U hUo hzU
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨x, hxV, hxS⟩ := mem_closure_iff.mp z.property V hVo hzU
    exact ⟨⟨x, subset_closure hxS⟩, hxV, hxS⟩
  have hcard_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ :=
    TopologyByExample.OrdinalCardinalities.omegaOne
  have hcard_pow : #(Set S') ≤ #TopologyByExample.OmegaOne := by
    have hle : #S' ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hS'count
    calc #(Set S') = (2 : Cardinal.{0}) ^ #S' := Cardinal.mk_set
      _ ≤ (2 : Cardinal.{0}) ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero hle
      _ = Cardinal.continuum.{0} := Cardinal.two_power_aleph0
      _ = ℵ₁ := hCH
      _ = #TopologyByExample.OmegaOne := hcard_omegaOne.symm
  obtain ⟨ιinj⟩ : Nonempty (Set S' ↪ TopologyByExample.OmegaOne) := by rwa [← Cardinal.le_def]
  let enum : TopologyByExample.OmegaOne → Set S' := Function.invFun ιinj
  have henum : Function.Surjective enum :=
    Function.LeftInverse.surjective (Function.leftInverse_invFun ιinj.injective)
  let U : TopologyByExample.OmegaOne → Set K := fun α =>
    (closure ((Subtype.val : S' → K) '' enum α))ᶜ
  have hUo : ∀ α, IsOpen (U α) := fun _ => isClosed_closure.isOpen_compl
  have hsep : ∀ y z : K, y ≠ z → ∃ α, y ∈ U α ∧ z ∉ U α := by
    intro y z hyz
    obtain ⟨V, W, hVo, hWo, hyV, hzW, hVW⟩ := t2_separation hyz
    let A : Set S' := {s : S' | s.val ∈ W}
    obtain ⟨α, hα⟩ := henum A
    have himg : (Subtype.val : S' → K) '' A = W ∩ S' := by
      ext x
      simp only [mem_image, A, mem_ofPred_eq, Subtype.exists, exists_and_right,
        exists_eq_right, mem_inter_iff]
      tauto
    refine ⟨α, ?_, ?_⟩
    · simp only [U, hα, himg, mem_compl_iff]
      intro hycl
      obtain ⟨w, hwV, hwW, _⟩ := mem_closure_iff.mp hycl V hVo hyV
      exact disjoint_left.mp hVW hwV hwW
    · simp only [U, hα, himg, mem_compl_iff, not_not]
      rw [mem_closure_iff]
      intro O hOo hzO
      obtain ⟨w, hwOW, hwS⟩ := mem_closure_iff.mp (hS'dense z) (O ∩ W) (hOo.inter hWo) ⟨hzO, hzW⟩
      exact ⟨w, hwOW.1, hwOW.2, hwS⟩
  refine SmallDiagonalReflection.metrizable_of_fibres
    (SmallDiagonalReflection.restrict_small hSD (closure S)) continuous_id U hUo hsep fun y => ?_
  change MetrizableSpace ({y} : Set K)
  infer_instance

/-! ### 2. Szymański's problem refuted under CH (TBE-OP-0068) -/

/-- Under CH (`𝔠 = ℵ₁`), `ω*` and `ω₁*` have different cardinalities and cannot be homeomorphic. -/
theorem not_szymanskiOmegaStarHomeomorphicOmega1Star_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ SzymanskiOmegaStarHomeomorphicOmega1Star := by
  rintro ⟨e⟩
  have hcard_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ :=
    TopologyByExample.OrdinalCardinalities.omegaOne
  have : Infinite TopologyByExample.OmegaOne := by
    rw [← Cardinal.aleph0_le_mk_iff, hcard_omegaOne]
    exact Cardinal.aleph0_le_aleph 1
  have hle_nat : #BetaNatRemainder ≤ (2 : Cardinal.{0}) ^ ℵ₁ := by
    calc #BetaNatRemainder ≤ #(Ultrafilter ℕ) := Cardinal.mk_subtype_le _
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #ℕ := Cardinal.mk_ultrafilter_of_infinite
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₀ := by rw [Cardinal.mk_nat]
      _ = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} := by rw [Cardinal.two_power_aleph0]
      _ = (2 : Cardinal.{0}) ^ ℵ₁ := by rw [hCH]
  have hrem_eq : #(BetaDiscreteRemainder TopologyByExample.OmegaOne) = #BetaNatRemainder :=
    (Cardinal.mk_congr e.toEquiv).symm
  have hsum : #(Ultrafilter TopologyByExample.OmegaOne) ≤
      #(BetaDiscreteRemainder TopologyByExample.OmegaOne) + #TopologyByExample.OmegaOne := by
    classical
    let f : Ultrafilter TopologyByExample.OmegaOne →
        BetaDiscreteRemainder TopologyByExample.OmegaOne ⊕ TopologyByExample.OmegaOne :=
      fun U =>
        if h : ∃ x : TopologyByExample.OmegaOne, U = pure x then
          Sum.inr h.choose
        else
          Sum.inl ⟨U, fun x hx => h ⟨x, hx⟩⟩
    have hfinj : Function.Injective f := by
      intro U V hUV
      dsimp only [f] at hUV
      by_cases hU : ∃ x : TopologyByExample.OmegaOne, U = pure x
      · by_cases hV : ∃ x : TopologyByExample.OmegaOne, V = pure x
        · simp only [dite_eq_left hU, dite_eq_left hV] at hUV
          have hch : hU.choose = hV.choose := Sum.inr.inj hUV
          rw [hU.choose_spec, hV.choose_spec, hch]
        · simp only [dite_eq_left hU, dite_eq_right hV] at hUV
          exact (Sum.inr_ne_inl hUV).elim
      · by_cases hV : ∃ x : TopologyByExample.OmegaOne, V = pure x
        · simp only [dite_eq_right hU, dite_eq_left hV] at hUV
          exact (Sum.inl_ne_inr hUV).elim
        · simp only [dite_eq_right hU, dite_eq_right hV] at hUV
          exact congrArg Subtype.val (Sum.inl.inj hUV)
    have hle := Cardinal.mk_le_of_injective hfinj
    simpa [Cardinal.mk_sum] using hle
  have hlt : (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₁ :=
    Cardinal.cantor ((2 : Cardinal.{0}) ^ ℵ₁)
  have hge : (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₁ ≤ (2 : Cardinal.{0}) ^ ℵ₁ := by
    calc (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₁
        = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #TopologyByExample.OmegaOne := by
          rw [hcard_omegaOne]
      _ = #(Ultrafilter TopologyByExample.OmegaOne) := Cardinal.mk_ultrafilter_of_infinite.symm
      _ ≤ #(BetaDiscreteRemainder TopologyByExample.OmegaOne) + #TopologyByExample.OmegaOne := hsum
      _ = #BetaNatRemainder + ℵ₁ := by rw [hrem_eq, hcard_omegaOne]
      _ ≤ (2 : Cardinal.{0}) ^ ℵ₁ + (2 : Cardinal.{0}) ^ ℵ₁ :=
          add_le_add hle_nat (Cardinal.cantor ℵ₁).le
      _ = (2 : Cardinal.{0}) ^ ℵ₁ := by
          rw [Cardinal.add_eq_self]
          exact (Cardinal.aleph0_le_aleph 1).trans (Cardinal.cantor ℵ₁).le
  exact hlt.not_ge hge

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryFlagship2
