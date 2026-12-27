/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Resolvability
public import TopologyByExample.Theorems.NodecCompactSets
public import TopologyByExample.Theorems.Subspaces.PiBases
import Mathlib.Tactic.TypeStar

/-!
# Countably many disjoint dense sets

In a crowded T_D space of countable π-character every dense subspace is
again crowded and has countable π-character. Successive splittings give
a countable family of pairwise disjoint dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [TDSpace X]

/-- Crowdedness passes to dense subspaces in a T_D space. -/
theorem TDSpace.crowded_of_dense (hi : ¬ HasIsolatedPoint X) {S : Set X} (hs : Dense S) :
    ¬ HasIsolatedPoint S := by
  rintro ⟨x, hx⟩
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hx
  have hux : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U from he.symm ▸ mem_singleton x
  have hsub : U ∩ S ⊆ {x.val} := by
    rintro y ⟨hy, hys⟩
    have : (⟨y, hys⟩ : S) ∈ Subtype.val ⁻¹' U := hy
    rw [he] at this
    exact congrArg Subtype.val (mem_singleton_iff.mp this)
  have hd : IsNowhereDense ({x.val} : Set X) :=
    TDSpace.nowhereDense_of_discrete subsingleton_singleton.isDiscrete
      fun y _ ho ↦ hi ⟨y, ho⟩
  exact isNowhereDense_iff_forall_notMem_nhds.mp hd x.val (mem_singleton _)
    (mem_of_superset (hu.mem_nhds hux) (hs.open_subset_closure_inter hu |>.trans
      (closure_mono hsub)))

variable [CountablePiCharacter X]

private theorem split (hi : ¬ HasIsolatedPoint X) (S : Set X) (hs : Dense S) :
    ∃ A ⊆ S, Dense A ∧ Dense (S \ A) := by
  have : CountablePiCharacter S := Subspaces.piCharacter_of_dense IsEmbedding.subtypeVal
    hs.denseRange_subtypeVal
  obtain ⟨A, B, ha, hb, hd⟩ := ResolvableSpace.of_countablePiCharacter
    (TDSpace.crowded_of_dense hi hs)
  refine ⟨Subtype.val '' A, image_subset_iff.mpr (fun x _ ↦ x.property),
    hs.denseRange_subtypeVal.dense_image continuous_subtypeVal ha,
    (hs.denseRange_subtypeVal.dense_image continuous_subtypeVal hb).mono ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨x.property, fun ⟨y, hy, he⟩ ↦ disjoint_left.mp hd
    (Subtype.val_injective he ▸ hy) hx⟩

/-- A crowded T_D space of countable π-character is ω-resolvable. -/
theorem exists_disjoint_dense_sequence (hi : ¬ HasIsolatedPoint X) :
    ∃ D : ℕ → Set X, (∀ n, Dense (D n)) ∧ Pairwise (fun i j ↦ Disjoint (D i) (D j)) := by
  let T := {S : Set X // Dense S}
  have hsplit (S : T) : ∃ A : T, A.val ⊆ S.val ∧ Dense (S.val \ A.val) := by
    obtain ⟨A, ha, hd, he⟩ := split hi S.val S.property
    exact ⟨⟨A, hd⟩, ha, he⟩
  choose f hf hd using hsplit
  let g : ℕ → T := Nat.rec ⟨univ, dense_univ⟩ fun _ ↦ f
  let F (n : ℕ) := (g n).val
  have hm : Antitone F := antitone_nat_of_succ_le fun n ↦ hf (g n)
  have hu (m n : ℕ) (h : m < n) : Disjoint (F m \ F (m + 1)) (F n \ F (n + 1)) :=
    disjoint_left.mpr fun _ hx hy ↦ hx.2 (hm h hy.1)
  refine ⟨fun n ↦ F n \ F (n + 1), fun n ↦ hd (g n), fun m n h ↦ ?_⟩
  exact (lt_or_gt_of_ne h).elim (hu m n) (fun h ↦ (hu n m h).symm)

end TopologyByExample
