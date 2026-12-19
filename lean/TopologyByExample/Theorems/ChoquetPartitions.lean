/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.RadialMore
public import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Tactic.TypeStar

/-!
# Strong Choquet games and countable closed partitions

Every nonempty subset of a strongly Choquet space has a nonempty relatively
open part contained in one member of a given countable closed cover. For a
partition, local connectedness then makes each member open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.StronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X] [StronglyChoquetSpace X]

/-- For every countable closed cover and every nonempty subset, one cover
member contains a nonempty relatively open part of that subset. -/
theorem exists_relative_open_of_closed_cover (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hcov : ∀ x, ∃ n, x ∈ F n) {A : Set X} (ha : A.Nonempty) :
    ∃ U : Set X, IsOpen U ∧ (U ∩ A).Nonempty ∧ ∃ n, U ∩ A ⊆ F n := by
  classical
  by_contra! hn
  obtain ⟨V, hv, hw⟩ := StronglyChoquetSpace.out (X := X)
  let B (n : ℕ) (t : Fin n → X × Set X) : Set X :=
    match n with
    | 0 => univ
    | n + 1 => if (t (Fin.last n)).2 ∈ 𝓝 (t (Fin.last n)).1 ∧ (t (Fin.last n)).1 ∈ A then
        V n (t ∘ Fin.castSucc) (t (Fin.last n)) else univ
  have hb (n : ℕ) (t : Fin n → X × Set X) : (interior (B n t) ∩ A).Nonempty := by
    cases n with
    | zero => simpa [B] using ha
    | succ n =>
      simp only [B]
      split
      · rename_i hp
        exact ⟨_, mem_interior_iff_mem_nhds.mpr (hv _ _ _ hp.1).1, hp.2⟩
      simpa using ha
  obtain ⟨p, hp⟩ := WSpace.play (fun n t ↦ {p : X × Set X |
      (p.2 ∈ 𝓝 p.1 ∧ p.1 ∈ A) ∧ p.2 ⊆ (F n)ᶜ ∧ p.2 ⊆ B n t}) (fun n t ↦ by
    obtain ⟨x, ⟨hx, hxa⟩, hxn⟩ :=
      Set.not_subset.mp (hn _ isOpen_interior (hb n t) n)
    exact ⟨(x, interior (B n t) ∩ (F n)ᶜ),
      ⟨inter_mem (isOpen_interior.mem_nhds hx) ((hc n).isOpen_compl.mem_nhds hxn), hxa⟩,
      inter_subset_right, inter_subset_left.trans interior_subset⟩)
  obtain ⟨x, hx⟩ := hw p (fun n ↦ (hp n).1.1) fun n ↦ by
    have hh : (past p (n + 1) (Fin.last n)).2 ∈ 𝓝 (past p (n + 1) (Fin.last n)).1 ∧
        (past p (n + 1) (Fin.last n)).1 ∈ A := (hp n).1
    have hs := (hp (n + 1)).2.2
    simp only [B, ite_eq_left hh] at hs
    exact hs
  obtain ⟨n, hn'⟩ := hcov x
  exact (hp n).2.1 (hx n) hn'

variable [LocallyConnectedSpace X]

/-- Every countable closed partition of a locally connected strongly Choquet
space is an open partition. -/
theorem isOpen_fibre_of_closed_fibres (f : X → ℕ) (hc : ∀ n, IsClosed {x | f x = n})
    (n : ℕ) : IsOpen {x | f x = n} := by
  let F (m : ℕ) := {x | f x = m}
  let A := {x | x ∉ interior (F (f x))}
  refine subset_interior_iff_isOpen.mp ?_
  intro a ha
  by_contra hn
  have haA : a ∈ A := by
    change f a = n at ha
    change a ∉ interior (F (f a))
    rwa [ha]
  obtain ⟨U, hu, ⟨b, hbu, hb⟩, m, hm⟩ :=
    exists_relative_open_of_closed_cover F hc (fun x ↦ ⟨f x, rfl⟩) ⟨a, haA⟩
  have hbm : f b = m := hm ⟨hbu, hb⟩
  obtain ⟨W, hwu, hw, hbw, hconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X›
      b U (hu.mem_nhds hbu)
  have hnw : ¬ W ⊆ F m := by
    intro hs
    exact hb (hbm.symm ▸ interior_maximal hs hw hbw)
  obtain ⟨x, hx, hxm⟩ := Set.not_subset.mp hnw
  have hi : F (f x) ∩ W ⊆ interior (F (f x)) := by
    rintro y ⟨hy, hyw⟩
    change f y = f x at hy
    by_contra h
    have hyA : y ∈ A := by
      change y ∉ interior (F (f y))
      rwa [hy]
    exact hxm (hy.symm.trans (hm ⟨hwu hyw, hyA⟩))
  have hs := hconn.isPreconnected.subset_of_closure_inter_subset isOpen_interior
    ⟨x, hx, hi ⟨rfl, hx⟩⟩ ((inter_subset_inter_left W
      (closure_minimal interior_subset (hc (f x)))).trans hi)
  have hbx : f b = f x := interior_subset (hs hbw)
  exact hxm (hbx.symm.trans hbm)

/-- Every connected, locally connected strongly Choquet space is σ-connected. -/
theorem sigmaConnected [PreconnectedSpace X] : RadialMore.SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have hc : IsClopen {z | f z = f y} :=
    ⟨hf _, isOpen_fibre_of_closed_fibres f hf _⟩
  exact isPreconnected_univ.subset_isClopen hc ⟨y, mem_univ y, rfl⟩ (mem_univ x)

end TopologyByExample.StronglyChoquetSpace
