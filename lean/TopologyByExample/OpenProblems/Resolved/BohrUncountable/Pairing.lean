/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Recover
public import Mathlib.Topology.Instances.ZMod

/-!
# A compact space of tests on a Boolean direct sum

Each binary assignment defines a character. For a fixed tuple length,
the pairs of characters and tuples on which the corresponding scalar
function is constant on the common kernel form a closed relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

open BohrRetract BohrEmbedding

variable {D I : Type} [AddCommGroup D]

/-- The pairing of a binary assignment with a finitely supported vector. -/
def pair (b : I → ZMod 2) : Two I →+ ZMod 2 :=
  Finsupp.liftAddHom fun i ↦ AddMonoidHom.mulLeft (b i)

theorem pair_continuous (x : Two I) : Continuous (fun b ↦ pair b x) := by
  change Continuous (fun b : I → ZMod 2 ↦ ∑ i ∈ x.support, b i * x i)
  exact continuous_finsetSum _ fun i _ ↦
    (show Continuous (fun z : ZMod 2 ↦ z * x i) from continuous_of_discreteTopology).comp
      (continuous_apply i)

theorem pair_add [DecidableEq I] (b : I → ZMod 2) (t : I) (x : Two I) :
    pair (b + Pi.single t 1) x = pair b x + x t := by
  change (∑ i ∈ x.support, (b i + (Pi.single t 1 : I → ZMod 2) i) * x i) =
    (∑ i ∈ x.support, b i * x i) + x t
  simp only [add_mul, Finset.sum_add_distrib]
  congr 1
  rw [Finset.sum_eq_single t]
  · simp
  · intro i _ hi
    simp [Pi.single_eq_of_ne hi]
  · intro h
    simp [Finsupp.notMem_support_iff.mp h]

/-- Tuples witnessing constancy at zero for a given assignment. -/
def rel (f : D → Two I) (n : ℕ) :=
  {p : (I → ZMod 2) × (Fin n → Dual D) | ∀ x ∈ K p.2, pair p.1 (f x - f 0) = 0}

theorem rel_closed (hD : ∀ x : D, 4 • x = 0) (f : D → Two I) (n : ℕ) :
    IsClosed (rel f n) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨b, y⟩ hn
  change ¬ ∀ x ∈ K y, pair b (f x - f 0) = 0 at hn
  push Not at hn
  obtain ⟨x, hx, hne⟩ := hn
  have h₁ : ∀ᶠ p : (I → ZMod 2) × (Fin n → Dual D) in 𝓝 (b, y),
      pair p.1 (f x - f 0) ≠ 0 :=
    (((pair_continuous (f x - f 0)).comp continuous_fst).tendsto (b, y)).eventually
      (eventually_ne_nhds hne)
  have h₂ : ∀ᶠ p : (I → ZMod 2) × (Fin n → Dual D) in 𝓝 (b, y), ∀ i, p.2 i x = 0 := by
    refine Filter.eventually_all.mpr fun i ↦ ?_
    exact (((continuous_apply i).comp continuous_snd).continuousAt.tendsto.eventually
      (eval_fixed hD x (y i))).mono fun _ he ↦ he.trans (mem_K.mp hx i)
  exact (h₁.and h₂).mono fun _ h hg ↦ h.1 (hg x (mem_K.mpr h.2))

theorem has_interior (hD : ∀ x : D, 4 • x = 0) {f : D → Two I} (hf : Matches f) :
    ∃ n, (interior (Prod.fst '' rel f n)).Nonempty := by
  refine nonempty_interior_of_iUnion_of_closed
    (fun n ↦ ((rel_closed hD f n).isCompact.image continuous_fst).isClosed) ?_
  refine eq_univ_of_forall fun b ↦ ?_
  obtain ⟨n, y, hy⟩ := hf (ZMod.toAddCircle.comp (pair b)) 0
  refine mem_iUnion.mpr ⟨n, (b, y), fun x hx ↦ ?_, rfl⟩
  rw [map_sub, sub_eq_zero]
  have he := hy x hx
  rw [zero_add] at he
  exact ZMod.toAddCircle_injective 2 he

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
