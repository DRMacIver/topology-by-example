/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.GameBranches
public import TopologyByExample.Theorems.GameCells
public import Mathlib.Data.Set.Countable

/-!
# A Hausdorff topology on the binary tree for the point-picking game

Start with the cells containing whole levels of unbounded index. Refine the
topology by allowing the deletion of finitely many specified branches and all
words below a given length. Every countable family of nonempty opens is met
by a single branch whose complement is open and nonempty.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace
open scoped Topology

namespace TopologyByExample.BranchGame

private def patch (V : Set Word) (F : Finset Path) (n : ℕ) : Set Word :=
  {x | x ∈ V ∧ n ≤ x.1 ∧ misses x F}

private abbrev refined (t : TopologicalSpace Word) (B : Set Path) : TopologicalSpace Word where
  IsOpen W := ∀ x ∈ W, ∃ (V : Set Word) (F : Finset Path) (n : ℕ),
    IsOpen[t] V ∧ (↑F : Set Path) ⊆ B ∧ x ∈ patch V F n ∧ patch V F n ⊆ W
  isOpen_univ _ hx := ⟨univ, ∅, 0, @isOpen_univ Word t, by simp,
    ⟨hx, Nat.zero_le _, by simp [misses]⟩, subset_univ _⟩
  isOpen_inter _ _ hW hZ x hx := by
    classical
    obtain ⟨V, F, n, hV, hF, hxV, h₁⟩ := hW x hx.1
    obtain ⟨Y, G, m, hY, hG, hxY, h₂⟩ := hZ x hx.2
    refine ⟨V ∩ Y, F ∪ G, max n m, hV.inter hY, ?_,
      ⟨⟨hxV.1, hxY.1⟩, max_le hxV.2.1 hxY.2.1, ?_⟩, ?_⟩
    · intro b hb
      exact (Finset.mem_union.mp hb).elim (fun h ↦ hF h) (fun h ↦ hG h)
    · intro b hb
      exact (Finset.mem_union.mp hb).elim (hxV.2.2 b) (hxY.2.2 b)
    · intro y hy
      obtain ⟨hn, hm⟩ := max_le_iff.mp hy.2.1
      exact ⟨h₁ ⟨hy.1.1, hn, fun b hb ↦ hy.2.2 b (Finset.mem_union.mpr (Or.inl hb))⟩,
        h₂ ⟨hy.1.2, hm, fun b hb ↦ hy.2.2 b (Finset.mem_union.mpr (Or.inr hb))⟩⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨W, hW, hw⟩ := mem_sUnion.mp hx
    obtain ⟨V, F, n, hV, hF, hxV, h⟩ := hs W hW x hw
    exact ⟨V, F, n, hV, hF, hxV, h.trans (subset_sUnion_of_mem hW)⟩

private theorem refined_le (t : TopologicalSpace Word) (B : Set Path) : refined t B ≤ t := by
  intro W hW x hx
  exact ⟨W, ∅, 0, hW, by simp, ⟨hx, Nat.zero_le _, by simp [misses]⟩,
    fun _ hy ↦ hy.1⟩

private theorem contains_patch {t : TopologicalSpace Word} {U : ℕ → Set Word}
    (hU : @IsTopologicalBasis Word t (range U)) {B : Set Path} {W : Set Word}
    (ho : IsOpen[refined t B] W) (hne : W.Nonempty) :
    ∃ (i : ℕ) (F : Finset Path) (n : ℕ), (↑F : Set Path) ⊆ B ∧ patch (U i) F n ⊆ W := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, F, n, hV, hF, hxV, h⟩ := ho x hx
  obtain ⟨_, ⟨i, rfl⟩, _, hi⟩ := hU.exists_subset_of_mem_open hxV.1 hV
  exact ⟨i, F, n, hF, fun _ hy ↦ h ⟨hi hy.1, hy.2⟩⟩

/-- For any uncountable family of paths one can make exactly the corresponding
finite branch deletions part of the density test. Every countable family of nonempty
opens then has a nondense transversal. -/
public theorem topology :
    ∃ U : ℕ → Set Word, ∀ B : Set Path, ¬ B.Countable →
      ∃ t : TopologicalSpace Word, @T2Space Word t ∧
        (∀ A, @Dense Word t A ↔ Hit U B A) ∧
        (∀ C : Set (Set Word), C.Countable → (∀ W ∈ C, IsOpen[t] W ∧ W.Nonempty) →
          ∃ L : Set Word, ¬ @Dense Word t L ∧ ∀ W ∈ C, (L ∩ W).Nonempty) := by
  classical
  have onto : Function.Surjective (fun x : Word ↦ x.1) :=
    fun n ↦ ⟨initialWord (fun _ ↦ false) n, rfl⟩
  obtain ⟨t, U, h₂, hU, hlevel⟩ := cells (fun x : Word ↦ x.1) onto
  have meet (i : ℕ) (F : Finset Path) (n : ℕ) {b : Path} (hb : b ∉ F) :
      (line b ∩ patch (U i) F n).Nonempty := by
    obtain ⟨m, hm⟩ := off_line hb
    obtain ⟨k, hk, hall⟩ := hlevel i (max n m)
    obtain ⟨hn, hmk⟩ := max_le_iff.mp hk
    exact ⟨initialWord b k, prefix_mem b k, hall (initialWord b k) rfl, hn,
      hm _ (prefix_mem b k) hmk⟩
  have hop (i : ℕ) : IsOpen[t] (U i) := hU.isOpen (mem_range_self i)
  refine ⟨U, fun B hB ↦ ?_⟩
  let : TopologicalSpace Word := refined t B
  have outside (S : Set Path) (hs : S.Countable) : ∃ b ∈ B, b ∉ S :=
    Set.not_subset.mp fun h ↦ hB (hs.mono h)
  have dense (A : Set Word) : Dense A ↔ Hit U B A := by
    constructor
    · intro hA i F hF n
      obtain ⟨b, _, hb⟩ := outside _ F.finite_toSet.countable
      have ho : IsOpen (patch (U i) F n) := fun _ hx ↦
        ⟨U i, F, n, hop i, hF, hx, Subset.rfl⟩
      exact hA.exists_mem_open ho ((meet i F n hb).mono inter_subset_right)
    · intro hA
      refine dense_iff_inter_open.mpr fun W ho hw ↦ ?_
      obtain ⟨i, F, n, hF, hsub⟩ := contains_patch hU ho hw
      obtain ⟨x, hx, h⟩ := hA i F hF n
      exact ⟨x, hsub h, hx⟩
  refine ⟨refined t B, t2Space_antitone (refined_le t B) h₂, dense, ?_⟩
  intro C hc ho
  let : Countable C := hc.to_subtype
  choose i F n hs using fun W : C ↦
    contains_patch hU (ho W.val W.property).1 (ho W.val W.property).2
  obtain ⟨b, hb, hout⟩ := outside (⋃ W : C, (↑(F W) : Set Path))
    (countable_iUnion fun W ↦ (F W).finite_toSet.countable)
  refine ⟨line b, ?_, ?_⟩
  · intro hd
    obtain ⟨x, hx, _, _, hm⟩ := (dense _).mp hd 0 {b} (by simpa using hb) 0
    exact hm b (Finset.mem_singleton_self _) hx
  · intro W hW
    let w : C := ⟨W, hW⟩
    have hbw : b ∉ F w := fun h ↦ hout (mem_iUnion.mpr ⟨w, h⟩)
    obtain ⟨x, hx, h⟩ := meet (i w) (F w) (n w) hbw
    exact ⟨x, hx, (hs w).2 h⟩

end TopologyByExample.BranchGame
