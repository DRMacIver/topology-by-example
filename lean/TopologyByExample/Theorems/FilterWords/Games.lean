/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Walk
public import TopologyByExample.Theorems.FilterWords.Layers
public import TopologyByExample.Theorems.FilterWords.Compact
public import TopologyByExample.Theorems.FortissimoPowers
public import TopologyByExample.Operators.StrategicMenger
import all TopologyByExample.Theorems.CoverGames

/-!
# Full-history Rothberger strategies on filter trees

A filter tree is Lindelöf precisely when every member of the
filter has countable complement. Then the second player wins
the ordinary Rothberger game on every finite power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

open CoverGames hiding cocountable

/-- For a Lindelöf tree, the small alphabet of any closed discrete
layer must be countable. -/
theorem cocountable_of_lindelof [LindelofSpace (Tree F)] : cocountable ≤ F := by
  intro S hs
  obtain ⟨hc,hd⟩ := small_layer (F := F) (A := Sᶜ) (by rwa [compl_compl])
  let f (a : ι) : Tree F := [a]
  have hi : Injective f := fun _ _ he ↦ (List.cons.inj he).1
  refine mem_cocountable.mpr
    (((hc.isLindelof.countable_of_isDiscrete hd).preimage hi).mono ?_)
  intro a ha
  change [a] ∈ words F Sᶜ
  intro b hb
  exact (List.mem_singleton.mp hb).symm ▸ ha

/-- The finite-depth maps express the tree as a countable union of
continuous images of finite powers of a Fortissimo space. -/
theorem strategic (h : cocountable ≤ F) : Wins .point .one .history (Tree F) := by
  let s : Tree F := []
  refine SumMenger.one_countable_images (by intro he; cases he) (fun n ↦ walk n s)
    (fun n ↦ continuous_walk h n s) (fun x ↦ ?_) (fun _ ↦ Fortissimo.power_wins _)
  exact ⟨List.length x,walk_reaches _ ⟨x,List.append_nil x⟩ (by simp [s])⟩

/-- A filter tree is Lindelöf if and only if all filter members
have countable complement. -/
theorem lindelof_iff : LindelofSpace (Tree F) ↔ cocountable ≤ F :=
  ⟨fun _ ↦ cocountable_of_lindelof,
    fun h ↦ menger_lindelof (strategic h).finite.selection⟩

/-- Finite products of the walk maps cover all finite powers.
A common step bound suffices because the tuple is finite. -/
theorem strategic_power (h : cocountable ≤ F) (K : Type) [Finite K] :
    Wins .point .one .history (K → Tree F) := by
  let s : Tree F := []
  let f (n : ℕ) (z : K × Fin n → Fortissimo ι) (k : K) := walk n s (fun i ↦ z (k,i))
  refine SumMenger.one_countable_images (by intro he; cases he) f (fun n ↦ continuous_pi
    fun k ↦ (continuous_walk h n s).comp (continuous_pi fun i ↦ continuous_apply (k,i)))
    (fun x ↦ ?_) (fun _ ↦ Fortissimo.power_wins _)
  obtain ⟨n,hn⟩ := (finite_range fun k ↦ List.length (x k)).bddAbove
  have hex (k) : ∃ y, walk n s y = x k := walk_reaches n
    ⟨x k,List.append_nil (x k)⟩ ((hn (mem_range_self k)).trans (Nat.le_add_left _ _))
  choose y hy using hex
  exact ⟨n,fun p ↦ y p.1 p.2,funext hy⟩

/-- The finite powers suffice for the game with finite-set covers. -/
theorem strategic_omega (h : cocountable ≤ F) : Wins .omega .one .history (Tree F) :=
  strategic_of_finite_powers (fun _ ↦ Iff.rfl) (fun _ ↦ strategic_power h _)

/-- When no sequence tends to the filter the same strategy works
for compact-set covers. -/
theorem strategic_compact (h : cocountable ≤ F) (hl : NoLimit F) :
    Wins .compact .one .history (Tree F) := by
  have := anticompact hl
  exact strategic_of_finite_powers
    (fun t ↦ ⟨AnticompactSpace.finite_of_isCompact t,Set.Finite.isCompact⟩)
    (fun _ ↦ strategic_power h _)

end TopologyByExample.FilterTree
