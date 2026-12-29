/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.LongTower
public import TopologyByExample.Theorems.GammaJordan
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# A γ-set without Borel diagonal bounds

The Borel tests read off when the support of a binary sequence has reached
a given size, accepting all values if the support never reaches that size.
The late enumerations from the tower defeat each sequence of bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open GammaPair MichaelTower MichaelModification SelectionPrinciples

/-- Increasing Borel covers of the line on which no diagonal covers the given set. -/
def Rapid (R : Set ℝ) : Prop :=
  ∃ B : ℕ → ℕ → Set ℝ, (∀ n k, MeasurableSet (B n k)) ∧
    (∀ n, Monotone (B n)) ∧ (∀ n x, ∃ k, x ∈ B n k) ∧
    ∀ f : ℕ → ℕ, ∃ r ∈ R, ∀ n, r ∉ B n (f n)

private def seen (n k : ℕ) : Set Bits :=
  {b | ∃ q : Fin (n + 1) → ℕ, Injective q ∧ ∀ i, q i ≤ k ∧ b (q i) = true}

private theorem seen_open (n k : ℕ) : IsOpen (seen n k) := by
  rw [isOpen_iff_forall_mem_open]
  rintro b ⟨q, hq, h⟩
  refine ⟨⋂ i, {c | c (q i) = true}, ?_, isOpen_iInter_of_finite fun i ↦ ?_, ?_⟩
  · exact fun _ hc ↦ ⟨q, hq, fun i ↦ ⟨(h i).1, mem_iInter.mp hc i⟩⟩
  · change IsOpen ((fun c : Bits ↦ c (q i)) ⁻¹' {true})
    exact (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (q i))
  · exact mem_iInter.mpr fun i ↦ (h i).2

private theorem seen_late {f : ℕ → ℕ} {s : Set ℕ} (hl : Late f s) (n : ℕ) :
    (∃ k, bits s ∈ seen n k) ∧ bits s ∉ seen n (f n) := by
  obtain ⟨p, hp, hf, rfl⟩ := hl
  refine ⟨⟨p n, fun i ↦ p i, hp.injective.comp Fin.val_injective, fun i ↦ ?_⟩, ?_⟩
  · exact ⟨hp.monotone (Nat.le_of_lt_succ i.isLt), (bits_apply ..).mpr (mem_range_self _)⟩
  rintro ⟨q, hq, h⟩
  choose j hj using fun i ↦ (bits_apply ..).mp (h i).2
  have hj' (i) : j i < n := hp.lt_iff_lt.mp ((hj i).trans_le (h i).1 |>.trans_lt (hf n))
  have hi : Injective (fun i ↦ (⟨j i, hj' i⟩ : Fin n)) := by
    intro a b he
    exact hq ((hj a).symm.trans ((congrArg p (congrArg Fin.val he)).trans (hj b)))
  simpa using Fintype.card_le_of_injective _ hi

/-- CH gives a γ-set in the line admitting Borel tests that defeat every bound. -/
theorem gamma_rapid (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ R : Set ℝ, OmegaGamma R ∧ Rapid R := by
  obtain ⟨x, hι, hx, hlate⟩ := long_tower hCH
  let e := (Subtype.val : cantorSet → ℝ) ∘ cantorSetHomeomorphNatToBool.symm
  have he : IsClosedEmbedding e :=
    isClosed_cantorSet.isClosedEmbedding_subtypeVal.comp
      cantorSetHomeomorphNatToBool.symm.isClosedEmbedding
  let r : Tower x → ℝ := e ∘ out
  have hr : Continuous r := he.continuous.comp continuous_out
  refine ⟨range r, (gamma hι hx).of_surjective hr.rangeFactorization
    rangeFactorization_surjective, ?_⟩
  let C (n k : ℕ) := e '' seen n k
  have hm (n k : ℕ) : MeasurableSet (C n k) := by
    let : MeasurableSpace Bits := borel Bits
    let : BorelSpace Bits := ⟨rfl⟩
    exact he.measurableEmbedding.measurableSet_image' (seen_open n k).measurableSet
  refine ⟨fun n k ↦ C n k ∪ (⋃ j, C n j)ᶜ,
    fun n k ↦ (hm ..).union (MeasurableSet.iUnion (hm n)).compl, ?_, ?_, ?_⟩
  · intro n a b hab
    refine union_subset_union ?_ (Subset.refl _)
    exact image_mono fun c ⟨q, hq, h⟩ ↦ ⟨q, hq, fun i ↦ ⟨(h i).1.trans hab, (h i).2⟩⟩
  · intro n z
    by_cases hz : z ∈ ⋃ j, C n j
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hz
      exact ⟨k, Or.inl hk⟩
    exact ⟨0, Or.inr hz⟩
  · intro f
    obtain ⟨i, hi⟩ := hlate f
    refine ⟨e (bits (x i)), ⟨spike x i, rfl⟩, fun n h ↦ ?_⟩
    obtain ⟨⟨k, hk⟩, hn⟩ := seen_late hi n
    rcases h with h | h
    · exact hn ((he.injective.mem_set_image).mp h)
    exact h (mem_iUnion.mpr ⟨k, mem_image_of_mem _ hk⟩)

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
