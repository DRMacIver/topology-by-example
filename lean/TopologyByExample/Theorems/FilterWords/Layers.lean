/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Stars
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# Discrete layers on trees of words

Levels are discrete. Another kind of layer uses a fixed small
alphabet and allows words of any length. These layers are closed
as well as discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- The words using only a specified alphabet. -/
def words (F : Filter ι) (A : Set ι) : Set (Tree F) := {s | ∀ a, List.Mem a s → a ∈ A}

/-- Each child cone for a forbidden letter misses the entire layer. -/
theorem avoids_layer (s : Tree F) {A : Set ι} {a : ι} (ha : a ∉ A) :
    cone (ext a s) ⊆ (words F A)ᶜ := by
  rintro _ ⟨w,rfl⟩ hm
  exact ha (hm a (List.mem_append_right w List.mem_cons_self))

/-- Words using only letters from a small set form a closed discrete layer. -/
theorem small_layer {A : Set ι} (h : Aᶜ ∈ F) :
    IsClosed (words F A) ∧ IsDiscrete (words F A) := by
  constructor
  · refine isOpen_compl_iff.mp (isOpen_iff.mpr fun s _ ↦ ?_)
    filter_upwards [h] with a ha using avoids_layer s ha
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun s hs ↦
    ⟨_,isOpen_star s h,subset_antisymm ?_ (singleton_subset_iff.mpr ⟨centre _ _,hs⟩)⟩
  rintro t ⟨he | hm,ht⟩
  · exact he
  obtain ⟨a,ha,hm⟩ := mem_iUnion₂.mp hm
  exact (avoids_layer s ha hm ht).elim

/-- The countable intersection property for the filter. -/
def CountablyCentred (F : Filter ι) : Prop :=
  ∀ U : ℕ → Set ι, (∀ n, U n ∈ F) → ∃ a, ∀ n, a ∈ U n

/-- When the filter fails the countable intersection property, the
tree admits a countable cover by closed discrete layers. -/
theorem sigma_closed_discrete (h : ¬ CountablyCentred F) :
    SigmaClosedDiscreteSpace (Tree F) := by
  classical
  unfold CountablyCentred at h
  push Not at h
  obtain ⟨U,hu,hm⟩ := h
  let A (n : ℕ) := {a | ∃ i ≤ n, a ∉ U i}
  have hl (n : ℕ) : (A n)ᶜ ∈ F := by
    have he : ∀ᶠ a in F, ∀ i ∈ Iic n, a ∈ U i :=
      (finite_Iic n).eventually_all.mpr fun i _ ↦ hu i
    exact he.mono fun a ha ⟨i,hi,hn⟩ ↦ hn (ha _ hi)
  refine ⟨fun n ↦ words F (A n),eq_univ_of_forall fun s ↦ ?_,fun n ↦ small_layer (hl n)⟩
  have hf : {a | List.Mem a s}.Finite := List.finite_toSet s
  have he : ∀ᶠ n in atTop, ∀ a ∈ {a | List.Mem a s}, a ∈ A n := by
    refine hf.eventually_all.mpr fun a _ ↦ ?_
    obtain ⟨i,hi⟩ := hm a
    exact (eventually_ge_atTop i).mono fun n hn ↦ ⟨i,hn,hi⟩
  exact mem_iUnion.mpr he.exists

end TopologyByExample.FilterTree
