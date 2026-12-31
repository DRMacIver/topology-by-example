/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Pairs
public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.ProjectiveSizes
import TopologyByExample.Theorems.TinyBundle014
import all TopologyByExample.Spaces.SpecialLuzinMenger
import all TopologyByExample.Theorems.CoverGames

/-!
# Local selection obstructions on Boolean orbits

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch Free)
open BooleanLuzin CoverGames

/-- A continuous surjection onto Baire space obstructs even projective
Menger selection. -/
theorem not_projectively_menger {Y : Type*} [TopologicalSpace Y]
    (h : ∃ f : Y → Branch, Continuous f ∧ Surjective f) : ¬ ProjectivelyMenger Y := by
  intro hp
  obtain ⟨f, hf, hs⟩ := h
  have hm := menger_iff_selection.mp (hp _ f hf hs)
  exact hm.not_isDominating_range continuous_id fun g ↦
    ⟨g, mem_range_self _, Eventually.of_forall fun _ ↦ le_rfl⟩

/-- The discrete code of a pair is bounded by one of its entries. -/
theorem code_le (x y : ℕ) : code x y ≤ x ∨ code x y ≤ y := by
  unfold code
  split
  · exact .inr (Nat.unpair_left_le _)
  exact .inl (Nat.unpair_left_le _)

/-- Mapping the square onto Baire space by the code defeats
ω-Menger selection in the factor. -/
theorem not_omega_of_pairs {Y : Type*} [TopologicalSpace Y]
    {p : Y → Branch} (hp : Continuous p) (hs : ∀ f : Branch, ∃ x y : Y,
      ∀ n, code (p x n) (p y n) = f n) : ¬ Wins .omega .fin .sequence Y := by
  apply ForbiddenTriples.no_bound (k := .omega) _ (fun y n ↦ (p y n : ℤ))
    (fun n ↦ (continuous_of_discreteTopology (f := fun k : ℕ ↦ (k : ℤ))).comp
      ((continuous_apply n).comp hp)) (fun _ h ↦ h)
  intro b
  obtain ⟨x, y, he⟩ := hs (fun n ↦ (b n).toNat)
  refine ⟨{x, y}, (finite_singleton _).insert _, fun n ↦ ?_⟩
  have h := code_le (p x n) (p y n)
  rw [he] at h
  rcases h with h | h
  · exact ⟨x, .inl rfl, by omega⟩
  exact ⟨y, .inr rfl, by omega⟩

namespace Good

variable {S : Set Branch} (hs : Good S) {r s : Free}

include hs

theorem bad_patch {W : Set (Lift r S × Lift s S)} (ho : IsOpen W) (hn : W.Nonempty) :
    ¬ ProjectivelyMenger W :=
  not_projectively_menger (hs.onto_patch ho hn)

theorem bad_product : ¬ ProjectivelyMenger (Lift r S × Lift s S) :=
  not_projectively_menger hs.onto

theorem no_omega_open {U : Set (Lift r S)} (ho : IsOpen U) (hn : U.Nonempty) :
    ¬ Wins .omega .fin .sequence U := by
  obtain ⟨k, hk⟩ := hs.onto_tails ho hn ho hn
  let p : U → Branch := fun x n ↦ project x.val (n + k)
  have hp : Continuous p := continuous_pi fun n ↦ (continuous_apply _).comp
    (continuous_project.comp continuous_subtypeVal)
  apply not_omega_of_pairs hp
  intro f
  obtain ⟨x, hx, y, hy, he⟩ := hk f
  exact ⟨⟨x, hx⟩, ⟨y, hy⟩, he⟩

theorem no_omega : ¬ Wins .omega .fin .sequence (Lift r S) := by
  apply not_omega_of_pairs continuous_project
  intro f
  obtain ⟨x, hx, y, hy, he⟩ := hs.hits f
  exact ⟨⟨⟨x, hx⟩⟩, ⟨⟨y, hy⟩⟩, congrFun he⟩

end Good

end TopologyByExample.NodecOrbit
