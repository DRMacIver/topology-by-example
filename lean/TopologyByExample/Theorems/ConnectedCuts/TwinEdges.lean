/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ThinPatterns

/-!
# Two selected edges indistinguishable by a family of null limits

Fix one nonempty thin null limit. It contains infinitely many selected
coordinates and all other thin null limits realize only finitely many
restrictions on it. Two selected coordinates therefore have identical
membership in every support of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {P H : Set Full} {A : Full} {S : Set V}

theorem NullLimit.infinite_support (h : NullLimit A) (hn : A ≠ 0) :
    (support A).Infinite := by
  obtain ⟨a, ha⟩ := Function.ne_iff.mp hn
  refine infinite_pattern (finite_singleton A) (by simpa using h) ⟨a, ha⟩ ?_
  exact fun x hx y he ↦ (he A rfl).trans_ne hx

theorem Thin.infinite_selected (ha : Thin P A) (hn : NullLimit A) (h : A ≠ 0)
    (hs : ∀ u ∈ P, support u ⊆ S) : (support A ∩ S).Infinite := by
  obtain ⟨D, hd, _, E, he, hc⟩ := ha.cover
  intro hf
  apply hn.infinite_support h
  apply (he.union hf).subset
  intro x hx
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  obtain ⟨u, hu, hm⟩ := hc x hx h
  exact ⟨hx, hs _ (hd hu) hm⟩

theorem twin_edges (hs : ∀ u ∈ P, support u ⊆ S)
    (ht : ∀ B ∈ H, Thin P B) (hh : ∀ B ∈ H, NullLimit B)
    (ha : A ∈ H) (hn : A ≠ 0) :
    ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ ∀ B ∈ H, B x = B y := by
  classical
  obtain ⟨J, hj, he⟩ := finite_restrictions (ht _ ha) (hh _ ha) ht hh
  have : Finite J := hj
  let f : V → (↥J → Scalar) := fun x u ↦ u.val x
  have hi : ¬InjOn f (support A ∩ S) := fun hi ↦
    (ht _ ha).infinite_selected (hh _ ha) hn hs
      (finite_univ.of_injOn (f := f) (fun _ _ ↦ trivial) hi)
  unfold InjOn at hi
  push Not at hi
  obtain ⟨x, hx, y, hy, hxy, hne⟩ := hi
  refine ⟨x, hx.2, y, hy.2, hne, fun B hB ↦ ?_⟩
  obtain ⟨C, hc, h⟩ := he B hB
  exact (h hx.1).trans ((congrFun hxy ⟨C, hc⟩).trans (h hy.1).symm)

end TopologyByExample.ConnectedCuts.Boolean
