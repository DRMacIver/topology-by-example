/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.SparseTwin023
import TopologyByExample.Theorems.DeLaVega.Traces
import TopologyByExample.Operators.ProductTransfers

/-!
# A second-countable index for countably supported compact resolutions

A Bernstein set of size continuum has enough points to code all countable
sets of reals. Since each of its compact subsets is countable, the union
of the sets coded by a compact subset is still countable. This turns a
monotone compact cover indexed by countable supports into a compact cover
indexed by compact subsets of a second-countable space.

We also record the Lindelöf obstruction for both of the proposed conclusions.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.BernsteinUncountableClosed
open TopologyByExample.OpenProblems.Solutions.TbeOp0080
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpBernstein

private theorem size : 𝔠 ≤ #bern := by
  rw [← BernsteinRecursion.cardinal_index]
  have hinj := BernsteinRecursion.first_injective (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _)
  exact mk_le_of_injective (f := fun a ↦ (⟨(pairs a).1, mem_range_self a⟩ : bern))
    fun _ _ h ↦ hinj (congrArg Subtype.val h)

private theorem compact_countable {K : Set bern} (hK : IsCompact K) : K.Countable := by
  have h : (Subtype.val '' K).Countable := by
    by_contra hn
    obtain ⟨_, ⟨x, _, rfl⟩, hx⟩ := meets_compl (hK.image continuous_subtypeVal).isClosed hn
    exact hx x.property
  exact (h.preimage Subtype.val_injective).mono (subset_preimage_image _ _)

variable {Z : Type} [TopologicalSpace Z]

/-- Every monotone compact cover indexed by countable sets of reals
induces a domination by a second-countable space. -/
public theorem dom (D : Set ℝ → Set Z) (hD : ∀ A : Set ℝ, A.Countable → IsCompact (D A))
    (hm : Monotone D) (hc : ∀ z : Z, ∃ A : Set ℝ, A.Countable ∧ z ∈ D A) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), SecondCountableTopology Y ∧ IsDominatedBy Z Y := by
  let C := {A : Set ℝ // A ⊆ univ ∧ A.Countable}
  have : Nonempty C := ⟨⟨∅, subset_univ _, countable_empty⟩⟩
  have h : #C ≤ #bern :=
    (mk_countable_subsets_le (D := (univ : Set ℝ)) (by rw [mk_univ, mk_real])).trans size
  obtain ⟨e⟩ := h
  let d : bern → C := Function.invFun e
  have hd : Function.Surjective d := (Function.leftInverse_invFun e.injective).surjective
  let S (K : Set bern) := ⋃ y ∈ K, (d y).val
  refine ⟨bern, inferInstance, inferInstance, fun K ↦ D (S K.val), fun K ↦ ?_, ?_, ?_⟩
  · exact hD _ ((compact_countable K.property).biUnion fun y _ ↦ (d y).property.2)
  · apply eq_univ_of_forall
    intro z
    obtain ⟨A, ha, hz⟩ := hc z
    obtain ⟨y, hy⟩ := hd ⟨A, subset_univ _, ha⟩
    refine mem_iUnion.mpr ⟨⟨{y}, isCompact_singleton⟩, hm ?_ hz⟩
    intro x hx
    exact mem_biUnion (mem_singleton y) (show x ∈ (d y).val from hy ▸ hx)
  · intro K L hkl
    apply hm
    exact biUnion_mono hkl (fun _ _ ↦ subset_rfl)

/-- A continuous image of a closed subspace of the product of a compact space
and a separable metrizable space is Lindelöf. -/
public theorem not_sigma (h : ¬ LindelofSpace Z) : ¬ IsLindelofSigmaSpace Z := by
  rintro ⟨_, K, M, tK, tM, F, f, hK, hT, hs, hm, hF, hf, hsur⟩
  let := TopologicalSpace.metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  have : LindelofSpace F := isLindelof_iff_lindelofSpace.mp hF.isLindelof
  exact h (LindelofSpace.of_continuous_surjective hf hsur)

/-- A compact-valued upper semicontinuous cover indexed by Baire space
implies Lindelöfness. -/
public theorem not_analytic (h : ¬ LindelofSpace Z) : ¬ IsKAnalytic Z := by
  rintro ⟨F, hF, hc, hu⟩
  apply h
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hcov ↦ ?_⟩
  let V (s : Finset ι) := {a : ℕ → ℕ | F a ⊆ ⋃ i ∈ s, U i}
  have hV : ∀ s, IsOpen (V s) := fun s ↦ hu _ (isOpen_biUnion fun i _ ↦ ho i)
  have hVc : univ ⊆ ⋃ s, V s := fun a _ ↦
    mem_iUnion.mpr ((hF a).elim_finite_subcover U ho ((subset_univ _).trans hcov))
  obtain ⟨T, ht, hT⟩ := isLindelof_univ.elim_countable_subcover V hV hVc
  refine ⟨⋃ s ∈ T, (s : Set ι), ht.biUnion fun s _ ↦ s.countable_toSet, fun z hz ↦ ?_⟩
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc.symm ▸ hz : z ∈ ⋃ a, F a)
  obtain ⟨s, hs, has⟩ := mem_iUnion₂.mp (hT (mem_univ a))
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (has ha)
  exact mem_iUnion₂.mpr ⟨i, mem_biUnion hs hi, hz⟩

end TopologyByExample.OpenProblems.Resolved.CpBernstein
