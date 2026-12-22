/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedTailMotion
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# Extending all closed points or keeping one group of them

If all isolated points are unmarked, the motion fixes at least one
generisation of each point. Consequently every clopen set is invariant.
Tails may be placed above all closed points of one clopen set, leaving
a pair with a common generisation in its complement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.UpperTails

open MarkedFibres Moving

universe u

variable {X : Type u} [TopologicalSpace X] {P : X → Prop} {A B C D H : Prop}

private theorem closed_map (f : X ≃ₜ X) (x : X) :
    IsClosed ({x} : Set X) ↔ IsClosed ({f x} : Set X) := by
  rw [← image_singleton, f.isClosedEmbedding.isClosed_iff_image_isClosed]

/-- When every closed point is marked, extend all of them. -/
theorem all_sites (h : Motion P A True H True C) :
    ∃ S : Set X, S.Nonempty ∧ Sites P S False ∧ ∀ x, IsClosed ({x} : Set X) → x ∈ S := by
  obtain ⟨_, y, _, _, _, hy, -⟩ := h.low
  obtain ⟨e, he, hk, hm⟩ := h.move
  exact ⟨{x | IsClosed ({x} : Set X)}, ⟨y, hy⟩,
    ⟨fun _ hx ↦ hx, h.kernel.mpr trivial, ⟨e, he, hk, hm, closed_map e⟩,
      fun _ hx hn _ ↦ hn hx, False.elim⟩, fun _ hx ↦ hx⟩

variable [Finite X] [T0Space X]

private theorem clopen_invariant {f : X ≃ₜ X} (h : Motion P False B H D C)
    (hc : Controlled P) (hf : ∀ x, P (f x) ↔ P x) {U : Set X} (hu : IsClopen U) (x : X) :
    x ∈ U ↔ f x ∈ U := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens X))
  obtain ⟨y, hy, hyx⟩ := InfiniteBase.isolated x
  have hf' := hyx.map f.continuous
  rw [hc.2 f hf y (h.opens _ hy)] at hf'
  exact ⟨fun hx ↦ hf'.mem_closed hu.1 (hyx.mem_open hu.2 hx),
    fun hx ↦ hyx.mem_closed hu.1 (hf'.mem_open hu.2 hx)⟩

/-- Extend the closed points in a nonempty clopen set, keeping two marked
closed points with a common generisation in its complement. -/
theorem some_sites (hn : ¬PreconnectedSpace X) (h : Motion P False True H True C)
    (hc : Controlled P) : ∃ S : Set X, S.Nonempty ∧ Sites P S True := by
  obtain ⟨x, y, z, hy, hz, hcy, hcz, hne, _⟩ := h.low
  obtain ⟨e, he, hk, hm⟩ := h.move
  rw [preconnectedSpace_iff_clopen] at hn
  push Not at hn
  obtain ⟨V, hv, hi, hv'⟩ := hn
  obtain ⟨U, hu, hx, w, hw⟩ : ∃ U : Set X, IsClopen U ∧ x ∉ U ∧ U.Nonempty := by
    by_cases ht : x ∈ V
    · exact ⟨Vᶜ, hv.compl, fun h ↦ h ht, (ne_univ_iff_exists_notMem V).mp hv'⟩
    exact ⟨V, hv, ht, hi⟩
  obtain ⟨t, hwt, hct⟩ := closed_above w
  have hm' := h.kernel.mpr trivial
  exact ⟨{u | IsClosed ({u} : Set X) ∧ u ∈ U}, ⟨t, hct, hwt.mem_closed hu.1 hw⟩,
    ⟨fun _ ht ↦ ht.1, fun _ ht ↦ hm' _ ht.1,
      ⟨e, he, hk, hm, fun u ↦ and_congr (closed_map _ _) (clopen_invariant h hc hk hu u)⟩,
      fun _ _ _ _ ↦ trivial, fun _ ↦ ⟨x, y, z, hy, hz, hcy, hcz,
        fun h ↦ hx (hy.mem_open hu.2 h.2), fun h ↦ hx (hz.mem_open hu.2 h.2),
        hm' _ hcy, hm' _ hcz, hne.symm⟩⟩⟩

end TopologyByExample.UpperTails
