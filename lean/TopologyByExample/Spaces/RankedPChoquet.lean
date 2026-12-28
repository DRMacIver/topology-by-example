/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPFamily
public import TopologyByExample.Theorems.PointGames

/-!
# The strong Choquet game on spaces containing countable supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {I : Type} {F : Set (Set I)} {W : Set I}

/-- The union of the positive tests realizes a nested sequence of cylinders. -/
theorem realization (ht : parts W ⊆ F) (hs : ∀ S ∈ F, S ⊆ W)
    (x : ℕ → Row F) (K : ℕ → Set I) (hk : ∀ n, (K n).Countable)
    (hn : Antitone fun n ↦ box (x n) (K n)) :
    ∃ y, ∀ n, y ∈ box (x n) (K n) := by
  let S := ⋃ n, (x n).val ∩ K n
  have h : S ∈ parts W :=
    ⟨countable_iUnion (fun n ↦ (hk n).mono inter_subset_right),
      iUnion_subset (fun n ↦ inter_subset_left.trans (hs _ (x n).mem))⟩
  refine ⟨⟨S, ht h⟩, ?_⟩
  intro n i hi
  refine ⟨fun h ↦ ?_, fun hx ↦ mem_iUnion.mpr ⟨n, hx, hi⟩⟩
  obtain ⟨m, hm, hm'⟩ := mem_iUnion.mp h
  rcases le_total m n with hle | hle
  · exact (hn hle mem_box i hm').mpr hm
  exact (hn hle mem_box i hi).mp hm

theorem choquet_of_countable (ht : parts W ⊆ F) (hs : ∀ S ∈ F, S ⊆ W) :
    StronglyChoquetSpace (Row F) := by
  choose! K hk hsub using fun p : Row F × Set (Row F) ↦
    fun h : p.2 ∈ 𝓝 p.1 ↦ basic h
  refine ⟨fun _ _ p ↦ box p.1 (K p), fun _ _ p hp ↦
    ⟨(box_clopen p.1 (hk p hp)).isOpen.mem_nhds mem_box, hsub _ hp⟩, ?_⟩
  intro p hp hn
  have ha : Antitone fun n ↦ box (p n).1 (K (p n)) :=
    antitone_nat_of_succ_le fun n ↦ (hsub _ (hp (n + 1))).trans (hn n)
  obtain ⟨y, hy⟩ := realization ht hs (fun n ↦ (p n).1) (K ∘ p) (fun n ↦ hk _ (hp n)) ha
  exact ⟨y, fun n ↦ hsub _ (hp n) (hy n)⟩

theorem choquet (A : Type) [Nonempty A] (q : Mode) : StronglyChoquetSpace (Space A q) :=
  choquet_of_countable (W := valids A) (countable_subset q)
    (fun _ h ↦ (subset_full q h).2)

end TopologyByExample.RankedP
