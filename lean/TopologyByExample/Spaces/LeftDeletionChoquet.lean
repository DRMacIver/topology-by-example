/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionResponses
import all TopologyByExample.Theorems.PointGames

/-!
# Strong Choquet from a base of Gδ images

When the images of smaller neighbourhoods are Gδ sets in a locally
compact Hausdorff space, compactness of nested closures produces a
common point in every legal play.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.GDeltaResponses

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [LocallyCompactSpace Y] [T2Space Y] {f : X → Y}

/-- It is enough that the continuous injection take a neighbourhood
base to Gδ sets in the ambient space. -/
theorem strongly_choquet (hf : Continuous f) (hi : Injective f)
    (h : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, V ⊆ U ∧ IsGδ (f '' V)) :
    StronglyChoquetSpace X := by
  classical
  obtain ⟨L⟩ := plan_exists h
  choose R hr hs hc using L.replies hf
  refine ⟨R, fun n t p hp ↦ ⟨hr n t p hp, (hs n t p).trans (L.sub p)⟩, ?_⟩
  intro p hp hm
  let U (n : ℕ) := R n (past p n) (p n)
  have hu (n : ℕ) : U n ⊆ L.part (p n) := hs _ _ _
  have hd : Antitone U := antitone_nat_of_succ_le fun n ↦
    (hu (n + 1)).trans ((L.sub (p (n + 1))).trans (hm n))
  have ht (n : ℕ) : (p n).1 ∈ U n := mem_of_mem_nhds (hr _ _ _ (hp n))
  have hnow (n : ℕ) : f (p n).1 ∈ L.due n (past p n) := by
    refine mem_iInter.mpr fun i ↦ mem_iInter.mpr fun j ↦ ?_
    have hk : f (p n).1 ∈ f '' L.part (p i) :=
      mem_image_of_mem _ (hu i (hd i.isLt.le (ht n)))
    rw [L.image] at hk
    exact mem_iInter.mp hk j
  let K (n : ℕ) := closure (f '' U n)
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
    (fun n ↦ closure_mono (image_mono (hd (Nat.le_succ n))))
    (fun n ↦ ⟨f (p n).1, subset_closure (mem_image_of_mem f (ht n))⟩)
    (hc _ _ _ (hnow 0)).1 (fun _ ↦ isClosed_closure)
  have hy' (i : ℕ) : y ∈ f '' (p i).2 := by
    apply image_mono (L.sub (p i))
    rw [L.image]
    refine mem_iInter.mpr fun j ↦ ?_
    let n := max i j + 1
    have hi' : i < n := Nat.lt_succ_of_le (le_max_left _ _)
    have hj' : j < n := Nat.lt_succ_of_le (le_max_right _ _)
    have he := (hc _ _ _ (hnow n)).2 (mem_iInter.mp hy n)
    exact mem_iInter.mp (mem_iInter.mp he ⟨i, hi'⟩) ⟨j, hj'⟩
  obtain ⟨x, -, rfl⟩ := hy' 0
  exact ⟨x, fun n ↦ (hi.mem_set_image).mp (hy' n)⟩

end TopologyByExample.GDeltaResponses
