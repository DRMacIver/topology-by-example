/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# From compact tests to finite tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

open CoverGames

universe u

variable (X : Type u) [TopologicalSpace X]

/-- A finite part of an ω-cover handles all extensions of a fixed finite set by at most
`n` points in a neighbourhood of a given compactum. -/
private theorem extend_finite_cover (K : Set X) (hk : IsCompact K)
    (U : Set (Set X)) (hu : Legal .omega U) (n : ℕ) (F : Set X) (hf : F.Finite) :
    ∃ V : Set X, IsOpen V ∧ K ⊆ V ∧ ∃ W ⊆ U, W.Finite ∧
      ∀ G : Finset X, G.card ≤ n → (G : Set X) ⊆ V → ∃ w ∈ W, F ∪ (G : Set X) ⊆ w := by
  classical
  induction n generalizing F with
  | zero =>
    obtain ⟨u, hmem, hsub⟩ := hu.2.2.2 F hf
    refine ⟨univ, isOpen_univ, subset_univ _, {u}, singleton_subset_iff.mpr hmem,
      finite_singleton _, fun G hG _ ↦ ⟨u, rfl, ?_⟩⟩
    have he := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hG)
    simpa only [he, Finset.coe_empty, union_empty] using hsub
  | succ n ih =>
    choose V ho hkv W hw hfin hcov using fun x : X ↦ ih (insert x F) (hf.insert x)
    let B (x : X) := ⋂₀ {w ∈ W x | x ∈ w}
    have hb (x : X) : IsOpen (B x) :=
      ((hfin x).subset (sep_subset _ _)).isOpen_sInter fun w h ↦ hu.2.1 w (hw x h.1)
    obtain ⟨T, ht⟩ := hk.elim_finite_subcover B hb fun x _ ↦
      mem_iUnion.mpr ⟨x, mem_sInter.mpr fun _ h ↦ h.2⟩
    obtain ⟨u, hmem, hsub⟩ := hu.2.2.2 F hf
    refine ⟨(⋃ x ∈ T, B x) ∩ (⋂ x ∈ T, V x),
      (isOpen_biUnion fun x _ ↦ hb x).inter (isOpen_biInter_finset fun x _ ↦ ho x),
      subset_inter ht (subset_iInter₂ fun x _ ↦ hkv x),
      insert u (⋃ x ∈ T, W x), insert_subset hmem (iUnion₂_subset fun x _ ↦ hw x),
      (T.finite_toSet.biUnion fun x _ ↦ hfin x).insert _, ?_⟩
    intro G hG hsubG
    rcases G.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
    · exact ⟨u, Or.inl rfl, by simpa using hsub⟩
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (hsubG hy).1
    have hcard : (G.erase y).card ≤ n := by
      rw [Finset.card_erase_of_mem hy]
      omega
    have hgv : (↑(G.erase y) : Set X) ⊆ V x := fun z hz ↦
      mem_iInter₂.mp (hsubG (Finset.mem_of_mem_erase hz)).2 x hx
    obtain ⟨w, hwm, hwsub⟩ := hcov x _ hcard hgv
    refine ⟨w, Or.inr (mem_iUnion₂.mpr ⟨x, hx, hwm⟩), ?_⟩
    rintro z (hz | hz)
    · exact hwsub (Or.inl (Or.inr hz))
    by_cases he : z = y
    · subst z
      exact mem_sInter.mp hyx w ⟨hwm, hwsub (Or.inl (Or.inl rfl))⟩
    exact hwsub (Or.inr (Finset.mem_erase.mpr ⟨he, hz⟩))

/-- Handle a fixed bound on the sizes of the finite subsets in one block of turns. -/
private theorem bounded_selection (h : Wins .compact .fin .sequence X)
    (U : ℕ → Set (Set X)) (hu : ∀ i, Legal .omega (U i)) (n : ℕ) :
    ∃ W : ℕ → Set (Set X), (∀ i, W i ⊆ U i ∧ (W i).Finite) ∧
      ∀ G : Finset X, G.card ≤ n → ∃ w ∈ ⋃ i, W i, (G : Set X) ⊆ w := by
  classical
  let B (i : ℕ) := {V : Set X | IsOpen V ∧ ∃ W ⊆ U i, W.Finite ∧
    ∀ G : Finset X, G.card ≤ n → (G : Set X) ⊆ V → ∃ w ∈ W, (G : Set X) ⊆ w}
  by_cases he : ∃ i, univ ∈ B i
  · obtain ⟨i, _, W, hw, hf, hc⟩ := he
    refine ⟨fun j ↦ if j = i then W else ∅, fun j ↦ ?_, fun G hg ↦ ?_⟩
    · by_cases hj : j = i
      · subst j
        simpa using And.intro hw hf
      · simp [hj]
    · obtain ⟨w, hmem, hsub⟩ := hc G hg (subset_univ _)
      exact ⟨w, mem_iUnion.mpr ⟨i, by simpa using hmem⟩, hsub⟩
  have hb (i : ℕ) : Covers .compact (B i) := by
    intro K hk
    obtain ⟨V, ho, hkv, W, hw, hf, hc⟩ :=
      extend_finite_cover X K hk (U i) (hu i) n ∅ (finite_empty)
    exact ⟨V, ⟨ho, W, hw, hf, by simpa only [empty_union] using hc⟩, hkv⟩
  have hl (i : ℕ) : Legal .compact (B i) := by
    obtain ⟨V, hv, _⟩ := hb i ∅ isCompact_empty
    exact ⟨⟨V, hv⟩, fun _ h ↦ h.1, fun _ h ↦ he ⟨i, h⟩, hb i⟩
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hs, hc⟩ := hw _ hl
  choose! W hw' hf hcov using fun i v (hv : v ∈ F B i) ↦ ((hs i).1 hv).2
  refine ⟨fun i ↦ ⋃ v ∈ F B i, W i v, fun i ↦
    ⟨iUnion₂_subset (hw' i), Set.Finite.biUnion (hs i).2 (hf i)⟩, ?_⟩
  intro G hg
  obtain ⟨v, hv, hsub⟩ := hc _ G.finite_toSet.isCompact
  obtain ⟨i, hi⟩ := mem_iUnion.mp hv
  obtain ⟨w, hmem, hw⟩ := hcov i v hi G hg hsub
  exact ⟨_, mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨v, hi, hmem⟩⟩, hw⟩

/-- k-Menger implies ω-Menger by reserving one block for each finite cardinality. -/
theorem k14_1 (h : Wins .compact .fin .sequence X) (hn : ¬ Wins .omega .fin .sequence X) :
    False := by
  classical
  apply hn
  choose! W hw hc using fun (U : ℕ → Set (Set X)) (hU : ∀ i, Legal .omega (U i)) (n : ℕ) ↦
    bounded_selection X h (fun i ↦ U (Nat.pair n i)) (fun i ↦ hU _) n
  refine ⟨fun U i ↦ W U i.unpair.1 i.unpair.2, ?_, fun U hU ↦ ⟨?_, ?_⟩⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro i
    simpa only [Nat.pair_unpair, Size.allows] using hw U hU i.unpair.1 i.unpair.2
  · intro s hs
    change s.Finite at hs
    obtain ⟨w, hw, hsub⟩ := hc U hU _ hs.toFinset le_rfl
    obtain ⟨j, hj⟩ := mem_iUnion.mp hw
    exact ⟨w, mem_iUnion.mpr ⟨Nat.pair hs.toFinset.card j,
      by simpa only [Nat.unpair_pair] using hj⟩, by simpa using hsub⟩

end TopologyByExample.ForbiddenTriples
