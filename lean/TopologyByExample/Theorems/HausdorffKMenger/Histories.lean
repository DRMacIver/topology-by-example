/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Retained histories of a winning strategy

For every target there is a retained history at which every retained
continuation has a response hitting that target. In a Hausdorff space,
a set without a compact bound gives a legal cover by open sets whose
closures each omit a point of the set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames

namespace CountableHistories

variable {X : Type*} [TopologicalSpace X] {k : Kind} {r : Size}

private abbrev Move (k : Kind) (X : Type*) [TopologicalSpace X] :=
  {U : Set (Set X) // Legal k U}

-- The stream stores past moves in its first n entries. Unused entries are legal fillers.
private abbrev State (k : Kind) (X : Type*) [TopologicalSpace X] :=
  ℕ × (ℕ → Move k X)

private def step (s : State k X) (u : Move k X) : State k X :=
  (s.1 + 1, Function.update s.2 s.1 u)

-- At some retained state every continuation staying within the retained states
-- must hit the given target. Otherwise one can play inside them forever and miss it.
private theorem barrier (h : Wins k r .history X) (u₀ : Move k X) :
    ∃ (start : State k X) (F : State k X → Move k X → Set (Set X)),
      (∀ s u, F s u ⊆ u.val ∧ r.allows (F s u)) ∧
      ∀ S : Set (State k X), start ∈ S → ∀ K : Set X, k.target K →
        ∃ s ∈ S, ∀ u, step s u ∈ S → ∃ W ∈ F s u, K ⊆ W := by
  classical
  obtain ⟨R, hR, hw⟩ := h.out
  let start : State k X := (0, fun _ ↦ u₀)
  let stream (s : State k X) (u : Move k X) (i : ℕ) := ((step s u).2 i).val
  let F (s : State k X) (u : Move k X) := R (stream s u) s.1
  refine ⟨start, F, fun s u ↦ ?_, fun S hs K hk ↦ ?_⟩
  · have hl (i) : Legal k (stream s u i) := ((step s u).2 i).property
    obtain ⟨hf, hr⟩ := (hw _ hl).1 s.1
    rw [show stream s u s.1 = u.val by simp only [stream, step, Function.update_self]] at hf
    exact ⟨hf, hr⟩
  by_contra! hn
  have : Nonempty (Move k X) := ⟨u₀⟩
  choose! a ha hmiss using hn
  let path : ℕ → State k X := Nat.rec start fun _ s ↦ step s (a s)
  have hmem (n : ℕ) : path n ∈ S := by
    induction n with
    | zero => exact hs
    | succ n ih => exact ha _ ih
  have hlen (n : ℕ) : (path n).1 = n := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg Nat.succ ih
  let U (i : ℕ) := (a (path i)).val
  have hentry (i n : ℕ) (hi : i < n) : ((path n).2 i).val = U i := by
    induction n, hi using Nat.le_induction with
    | base =>
      change (Function.update (path i).2 (path i).1 (a (path i)) i).val = _
      rw [hlen, Function.update_self]
    | succ n hi ih =>
      change (Function.update (path n).2 (path n).1 (a (path n)) i).val = _
      rw [hlen, Function.update_of_ne (Nat.ne_of_lt hi)]
      exact ih
  obtain ⟨W, hm, hsW⟩ := (hw U (fun i ↦ (a (path i)).property)).2 K hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  have he : F (path n) (a (path n)) = R U n := by
    unfold F
    rw [hlen]
    exact hR _ _ _ fun i hi ↦ hentry i (n + 1) (Nat.lt_succ_of_le hi)
  exact hmiss _ (hmem n) W (he.symm ▸ hn) hsW

/-- If no compact set contains the given set, open sets whose closures miss
at least one of its points form a k-cover. -/
theorem miss_cover [T2Space X] {A : Set X}
    (h : ¬ ∃ C : Set X, IsCompact C ∧ A ⊆ C) :
    Legal .compact {W : Set X | IsOpen W ∧ ∃ x ∈ A, x ∉ closure W} := by
  have hc : Covers .compact {W : Set X | IsOpen W ∧ ∃ x ∈ A, x ∉ closure W} := by
    intro K hk
    obtain ⟨x, hx, hm⟩ := not_subset.mp (show ¬ A ⊆ K from fun hs ↦ h ⟨K, hk, hs⟩)
    obtain ⟨U, V, hu, hv, hku, hxv, hd⟩ := IsCompact.separation_of_notMem hk hm
    have huv : U ⊆ Vᶜ := fun _ hy ↦ disjoint_left.mp hd hy
    exact ⟨U, ⟨hu, x, hx, fun he ↦
      closure_minimal huv hv.isClosed_compl he hxv⟩, hku⟩
  obtain ⟨W, hw, -⟩ := hc ∅ isCompact_empty
  refine ⟨⟨W, hw⟩, fun _ hw ↦ hw.1, ?_, hc⟩
  rintro _ ⟨-, x, -, hx⟩
  exact hx (subset_closure (mem_univ x))

end CountableHistories

end TopologyByExample.CoverGames
