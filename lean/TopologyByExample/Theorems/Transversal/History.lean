/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanCompactCovers
import all TopologyByExample.Theorems.FanCompactCovers
import all TopologyByExample.Theorems.CompactGameBounds
import all TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.Consolidated.TbeOp0381
import TopologyByExample.Theorems.SparseTwin081

/-!
# Countable traces of a strategy in the k-Menger game

Given a countable support, retain one continuation for each point of
the support that the strategy can miss. The resulting countable tree
of histories yields a sequence of relatively compact sets cofinal on
the traces of compacta. No separation property is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE

variable {X : Type*} [TopologicalSpace X] {D : Set X}

/-- On any prescribed countable set the compact traces are bounded
by a countable sequence of relatively compact sets. -/
theorem relative_cofinal_on (h : Wins .compact .fin .history X) (hd : D.Countable) :
    ∃ B : ℕ → Set X, (∀ n, WayBelowOpen (B n) univ) ∧
      ∀ K : Set X, IsCompact K → ∃ n, K ∩ D ⊆ B n := by
  classical
  obtain ⟨F, hF, hw⟩ := h.out
  let B := compulsory F
  have hb := compulsory_relative F fun U hU ↦ (hw U hU).1
  have reply (s : History X) (y : X) (hy : y ∉ B s) :
      ∃ V : {U : Set (Set X) // Legal .compact U},
        y ∉ ⋃₀ F (extend s.val.1 s.val.2 V.val) s.val.2 := by
    obtain ⟨U, hU⟩ := not_forall.mp hy
    obtain ⟨hl, hm⟩ := not_imp.mp hU
    exact ⟨⟨U, hl⟩, hm⟩
  let T (s : History X) (y : X) :=
    if hy : y ∉ B s then nextHistory s (reply s y hy).choose else s
  let op (_ : ℕ) (I : Finset (History X)) := ⋃ s ∈ (I : Set (History X)), T s '' D
  have ho (n I) : (op n I).Countable :=
    I.finite_toSet.countable.biUnion fun _ _ ↦ hd.image _
  obtain ⟨H, hs, hc, hcl⟩ :=
    ScreenableDowker.exists_countable_closed op ho (countable_singleton startHistory)
  have h0 : startHistory ∈ H := hs rfl
  obtain ⟨e, he⟩ := hc.exists_eq_range ⟨_, h0⟩
  refine ⟨B ∘ e, fun _ ↦ hb _, fun K hk ↦ ?_⟩
  by_contra! hn
  apply escapes_history F (fun U V n h ↦ hF U V n h) (fun U hu ↦ (hw U hu).2) hk h0
  intro s hsh
  obtain ⟨n, rfl⟩ := show s ∈ range e from he ▸ hsh
  obtain ⟨y, ⟨hy, hyd⟩, hym⟩ := not_subset.mp (hn n)
  have ht : T (e n) y ∈ H := hcl 0 {e n} (by simpa using hsh)
    (mem_iUnion₂.mpr ⟨e n, by simp, mem_image_of_mem _ hyd⟩)
  rw [show T (e n) y = _ from dite_eq_left hym] at ht
  exact ⟨_, fun hsub ↦ (reply (e n) y hym).choose_spec (hsub hy), ht⟩

/-- With compact upper bounds, countably many compacta suffice on each
countable support, even for a history-dependent strategy. -/
theorem compact_cofinal_on (h : Wins .compact .fin .history X) (hb : CompactBounds X)
    (hd : D.Countable) :
    ∃ B : ℕ → Set X, (∀ n, IsCompact (B n)) ∧
      ∀ K : Set X, IsCompact K → ∃ n, K ∩ D ⊆ B n := by
  obtain ⟨V, hv, hc⟩ := relative_cofinal_on h hd
  choose B hk hs using fun n ↦ hb _ (hv n)
  refine ⟨B, hk, fun K hK ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc K hK
  exact ⟨n, hn.trans (hs n)⟩

end TopologyByExample.CoverGames
