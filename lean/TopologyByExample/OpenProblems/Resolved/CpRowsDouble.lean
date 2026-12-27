/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsDiagonal
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.StrongSCpNetwork
import TopologyByExample.OpenProblems.Resolved.CpCompactaSeparability
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Operators.Sum

/-!
# Compacta of uncountable spread over a hereditarily Lindelöf domain

We apply the finite-power criterion of Velichko and Zenor to each compactum,
then evaluate the product on the sum of the two function spaces.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitCp

open TkachukCpOpenProblems Solutions.CpCompactaSeparability

private theorem distinguish {A : Type} [TopologicalSpace A] [T35Space A] {x y : A}
    (h : ∀ f : CpSpace A, f.val x = f.val y) : x = y := by
  by_contra hn
  obtain ⟨f, hf, hx, hy⟩ := CompletelyRegularSpace.completely_regular x {y}
    isClosed_singleton hn
  have he := h ⟨_, continuous_subtypeVal.comp hf⟩
  change (f x : ℝ) = (f y : ℝ) at he
  simp [hx, hy (show y ∈ ({y} : Set A) from rfl)] at he

private theorem evaluate (A B : Type) [TopologicalSpace A] [TopologicalSpace B]
    [CompactSpace A] [CompactSpace B] [T2Space A] [T2Space B] :
    ∃ e : A × B → CpSpace (CpSpace A ⊕ CpSpace B), IsEmbedding e := by
  let X := CpSpace A ⊕ CpSpace B
  let e (a : A × B) : CpSpace X :=
    ⟨Sum.elim (fun f ↦ f.val a.1) (fun f ↦ f.val a.2),
      continuous_sumElim.mpr ⟨(continuous_apply _).comp continuous_subtypeVal,
        (continuous_apply _).comp continuous_subtypeVal⟩⟩
  have hc : Continuous e := by
    refine continuous_induced_rng.mpr (continuous_pi fun x ↦ ?_)
    cases x with
    | inl f => exact f.prop.comp continuous_fst
    | inr f => exact f.prop.comp continuous_snd
  have hi : Injective e := fun a b h ↦ Prod.ext
    (distinguish fun f ↦ congrArg (fun k : CpSpace X ↦ k.val (.inl f)) h)
    (distinguish fun f ↦ congrArg (fun k : CpSpace X ↦ k.val (.inr f)) h)
  have : T2Space (CpSpace X) := by unfold CpSpace; infer_instance
  exact ⟨e, (hc.isClosedEmbedding hi).isEmbedding⟩

private theorem sep {A : Type} [TopologicalSpace A]
    (h : ∀ n : ℕ, HereditarilySeparableSpace (Fin n → A)) : SeparableSpace A := by
  have := (h 1).out Set.univ
  let g : ↥(Set.univ : Set (Fin 1 → A)) → A := fun v ↦ v.val 0
  have hg : Surjective g := fun x ↦ ⟨⟨fun _ ↦ x, mem_univ _⟩, rfl⟩
  exact hg.denseRange.separableSpace ((continuous_apply _).comp continuous_subtypeVal)

/-- The product of the two compactifications is a separable compactum of
uncountable spread in the pointwise space of a hereditarily Lindelöf sum. -/
theorem witness (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ HereditarilyLindelofSpace X ∧
      ∃ K : Set (CpSpace X), IsCompact K ∧ SeparableSpace K ∧ ¬ CountableSpread K := by
  obtain ⟨A, B, _, _, _, _, _, _, ha, hb, h⟩ := compact_pair ch
  have := sep ha
  have := sep hb
  have : T35Space (CpSpace A) := by unfold CpSpace; infer_instance
  have : T35Space (CpSpace B) := by unfold CpSpace; infer_instance
  have : CompletelyRegularSpace (CpSpace A ⊕ CpSpace B) :=
    completelyRegularSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  obtain ⟨e, he⟩ := evaluate A B
  refine ⟨CpSpace A ⊕ CpSpace B, inferInstance, ⟨⟩,
    hereditarilyLindelofSpace_sum_iff.mpr ⟨StrongSCpNetwork.cp_hl ha, StrongSCpNetwork.cp_hl hb⟩,
    range e, isCompact_range he.continuous, ?_, fun hn ↦ h ?_⟩
  · exact he.toHomeomorph.surjective.denseRange.separableSpace he.toHomeomorph.continuous
  · exact countableSpread_of_embedding he.toHomeomorph.isEmbedding

private theorem spread {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    topSpread X ≤ ℵ₀ := by
  unfold topSpread
  apply csSup_le'
  rintro _ ⟨D, hd, rfl⟩
  exact Cardinal.le_aleph0_iff_set_countable.mpr
    (countableSpread_of_hereditarilyLindelof.out _ hd)

/-- The separable compactum fails hereditary separability. -/
theorem op2314 : (𝔠 : Cardinal.{0}) = ℵ₁ →
    ¬ HereditarilyLindelofCpSeparableCompactaHereditarilySeparable := by
  intro ch hp
  obtain ⟨X, _, ht, hl, K, hk, hs, hn⟩ := witness ch
  have := hp X ht hl K hk hs
  exact hn countableSpread_of_hereditarilySeparable

/-- Hereditary Lindelöfness does not suffice for the spread bound under CH. -/
theorem op1464 : (𝔠 : Cardinal.{0}) = ℵ₁ → ¬ HereditarilyLindelofCpCompactaCountableSpread := by
  intro ch hp
  obtain ⟨X, _, ht, hl, K, hk, _, hn⟩ := witness ch
  exact hn ⟨fun _ hd ↦ Solutions.TbeOp0179.countable_of_isDiscrete (hp X ht hl K hk) hd⟩

/-- Countable spread of the domain does not suffice for the spread bound under CH. -/
theorem op1884 : (𝔠 : Cardinal.{0}) = ℵ₁ → ¬ CountableSpreadCpCompactaCountableSpread :=
  fun ch hp ↦ op1464 ch fun X _ ht _ ↦ hp X ht spread

/-- Separability of all compact subspaces would imply hereditary separability. -/
theorem op1103 : (𝔠 : Cardinal.{0}) = ℵ₁ → ¬ HereditarilyLindelofCpCompactaSeparable :=
  fun ch hp ↦ op2314 ch fun X _ ht hl K hk _ ↦ op1465_iff_op1103.mpr hp X ht hl K hk

/-- The same compact obstruction works for domains of countable spread. -/
theorem op1885 : (𝔠 : Cardinal.{0}) = ℵ₁ → ¬ CountableSpreadCpCompactaSeparable :=
  fun ch hp ↦ op1103 ch fun X _ ht _ ↦ hp X ht spread

end TopologyByExample.OpenProblems.Resolved.SplitCp
