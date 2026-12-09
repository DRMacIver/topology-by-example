/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.SakaiOrdStages
public import TopologyByExample.OpenProblems.Solutions.SakaiStages
public import TopologyByExample.OpenProblems.Solutions.SakaiRetract

/-!
# Countable approximations in the finite powers of Sakai's space

For each ordinal cutoff choose countably many tuples whose projections are dense in
the projections of the prescribed sets. Take a sequence of cutoffs with all the chosen
coordinates below the next cutoff. At its supremum the retracted tuples belong to the
closures of the countable samples, by compactness of the auxiliary stages.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Set Topology Function TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinal
open SakaiOrdinalStages

private abbrev Tuples (φ : ℝ → OmegaOne) (n : ℕ) := Fin (n + 1) → X φ

/-- A single retraction onto a space with a countable network reflects every member
of a countable family of sets of finite tuples into the closure of a countable sample. -/
theorem exists_reflection (φ : ℝ → OmegaOne) (F : (n j : ℕ) → Set (Fin (n + 1) → X φ)) :
    ∃ r : X φ → X φ, Continuous r ∧ HasCountableNetwork (range r) ∧
      ∃ E : (n j : ℕ) → Set (Fin (n + 1) → X φ), ∀ n j, (E n j).Countable ∧ E n j ⊆ F n j ∧
        ∀ p ∈ F n j, r ∘ p ∈ closure (E n j) := by
  classical
  let st (a : OmegaOne) (n : ℕ) (p : Tuples φ n) : Fin (n + 1) → P a := trunc a ∘ p
  choose D hc hDF hd using fun a n j ↦ SakaiStages.countable_image_approx (st a n) (F n j)
  let heights (a : OmegaOne) := ⋃ n : ℕ, ⋃ j : ℕ, ⋃ p ∈ D a n j,
    range (fun i ↦ ((p i).val.2 : OmegaOne))
  have hct (a : OmegaOne) : (heights a).Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun j ↦
      (hc a n j).biUnion fun p _ ↦ countable_range _
  choose b hb using fun a ↦ OmegaOne.bddAbove_of_countable (hct a)
  let β : ℕ → OmegaOne := Nat.rec ⊥ (fun _ a ↦ max a (b a))
  have hm : Monotone β := monotone_nat_of_le_succ (fun n ↦ le_max_left _ _)
  let α := ⨆ n, β n
  have hB : BddAbove (range β) := OmegaOne.bddAbove_of_countable (countable_range β)
  have hβα (k : ℕ) : β k ≤ α := le_ciSup hB k
  let E (n j : ℕ) := ⋃ k : ℕ, D (β k) n j
  have bound {n j : ℕ} {d : Tuples φ n} (hd : d ∈ E n j) (i : Fin (n + 1)) :
      (d i).val.2 ≤ α := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp hd
    have hh : (d i).val.2 ∈ heights (β k) :=
      mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨j, mem_iUnion₂.mpr ⟨d, hk, mem_range_self i⟩⟩⟩
    exact (hb (β k) hh).trans ((le_max_right _ _).trans (hβα (k + 1)))
  refine ⟨retract φ α, continuous_retract _ _, countableNetwork_range_retract _ _, E, fun n j ↦
    ⟨countable_iUnion fun k ↦ hc _ _ _, iUnion_subset fun k ↦ hDF _ _ _, ?_⟩⟩
  intro p hp
  let q (k : ℕ) (v : Fin (n + 1) → P α) := link (β k) α ∘ v
  let D' := st α n '' E n j
  have ht (k : ℕ) : q k (st α n p) ∈ closure (q k '' D') := by
    have eqv (v : Tuples φ n) : q k (st α n v) = st (β k) n v := by
      funext i
      exact link_trunc (hβα k) _
    rw [eqv]
    apply closure_mono _ (hd (β k) n j (mem_image_of_mem _ hp))
    rintro _ ⟨v, hv, rfl⟩
    exact ⟨st α n v, mem_image_of_mem _ (mem_iUnion.mpr ⟨k, hv⟩), eqv v⟩
  have ht' : st α n p ∈ closure D' := by
    refine SakaiStages.mem_closure_of_stages q (fun k ↦
      continuous_pi fun i ↦ (continuous_link _ _).comp (continuous_apply i)) ?_ ?_ ht
    · intro k x y he
      funext i
      exact link_succ_refines β hm α k _ _ (congrFun he i)
    · intro x y he
      funext i
      exact links_separate β rfl _ _ (fun k ↦ congrFun (he k) i)
  let amb (v : Tuples φ n) := ambient ∘ v
  let liftStage (v : Fin (n + 1) → P α) := stageIncl α ∘ v
  have he : IsEmbedding amb := IsEmbedding.piMap (fun _ ↦ isEmbedding_ambient)
  have hlift : Continuous liftStage := continuous_pi fun i ↦
    (isEmbedding_stageIncl α).continuous.comp (continuous_apply i)
  rw [he.closure_eq_preimage_closure_image]
  change liftStage (st α n p) ∈ closure (amb '' E n j)
  apply closure_mono _ (mem_closure_image hlift.continuousAt ht')
  rintro _ ⟨_, ⟨d, hd, rfl⟩, rfl⟩
  exact ⟨d, hd, funext fun i ↦ (stageIncl_trunc (bound hd i)).symm⟩

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinal
