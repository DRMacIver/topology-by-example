/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipSections
public import TopologyByExample.Theorems.ArtinianParallelActions

/-!
# Initial chains on nonclosed points

Removing closed points costs at most the last term of each initial
chain. This gives the long chains needed for the product action.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

/-- Specialisation in the subspace of nonclosed points. -/
theorem base_spec {x y : Base Y} : x ⤳ y ↔ x.val ⤳ y.val :=
  IsInducing.subtypeVal.specializes_iff.symm

/-- Removing the closed points shortens initial chains by at most one point. -/
theorem initial {k : ℕ} (h : InitialChains Y (k + 1)) : InitialChains (Base Y) k := by
  intro b hb
  have hmin (z : Y) (hz : z ⤳ b.val) : z = b.val := by
    by_cases hc : IsClosed ({z} : Set Y)
    · exact (show b.val = z from hz.mem_closed hc (mem_singleton _)).symm
    exact congrArg Subtype.val (hb ⟨z, hc⟩ (base_spec.mpr hz))
  obtain ⟨f, h0, hf, hu, hd⟩ := h b.val hmin
  have hn (i : Fin (k + 2)) : ¬IsClosed ({f i.castSucc} : Set Y) := by
    intro hc
    have he : f (Fin.last (k + 2)) = f i.castSucc :=
      ((hf _ _).mpr (Fin.le_last _)).mem_closed hc (mem_singleton _)
    exact (Fin.castSucc_lt_last i).not_ge ((hf _ _).mp (he ▸ specializes_rfl))
  let g (i : Fin (k + 2)) : Base Y := ⟨f i.castSucc, hn i⟩
  refine ⟨g, Subtype.ext h0, fun i j ↦ base_spec.trans ((hf _ _).trans ?_), ?_, ?_⟩
  · simp
  · intro y hy
    rcases hu y.val (base_spec.mp hy) with ⟨j, hj⟩ | hh
    · induction j using Fin.lastCases with
      | last =>
        exact Or.inr fun i ↦ base_spec.mpr (hj ▸ (hf _ _).mpr (Fin.le_last _))
      | cast j => exact Or.inl ⟨j, Subtype.ext hj⟩
    exact Or.inr fun i ↦ base_spec.mpr (hh _)
  intro i y hy
  obtain ⟨j, hj⟩ := hd i.castSucc y.val (base_spec.mp hy)
  induction j using Fin.lastCases with
  | last =>
    have hs : f (Fin.last (k + 2)) ⤳ f i.castSucc := by
      rw [hj]
      exact base_spec.mp hy
    exact ((Fin.castSucc_lt_last i).not_ge ((hf _ _).mp hs)).elim
  | cast j => exact ⟨j, Subtype.ext hj⟩

/-- In any ordinary fibre, an isolated point has a nonclosed successor. -/
theorem successor [ArtinianSpace F] [ArtinianSpace Y]
    {k : ℕ} (h : InitialChains (Base Y) k)
    (x : TipProduct F Y) (hx : IsOpen ({x} : Set (TipProduct F Y)))
    (hbase : ∀ t : closedPoints Y, ∃ y : Base Y, y.val ⤳ t.val) [Nonempty F] :
    ∃ z, x ⤳ z ∧ x ≠ z ∧ ¬IsClosed ({z} : Set (TipProduct F Y)) := by
  rcases x with ⟨f, y⟩ | t
  · have hm (w : Base Y) (hw : w ⤳ y) : w = y := by
      have hs : old (f, w) ⤳ old (f, y) :=
        old_open.isEmbedding.isInducing.specializes_iff.mpr
          (specializes_prod.mpr ⟨specializes_rfl, hw⟩)
      exact congrArg Prod.snd (old.inj (hs.mem_open hx (mem_singleton _)))
    obtain ⟨g, hg, he, -, -⟩ := h y hm
    refine ⟨old (f, g 1), old_open.isEmbedding.isInducing.specializes_iff.mpr
      (specializes_prod.mpr ⟨specializes_rfl, ?_⟩), ?_, ?_⟩
    · rw [← hg]
      exact (he _ _).mpr (Fin.zero_le _)
    · intro hh
      have eq := hg.trans (congrArg Prod.snd (old.inj hh))
      have hl : (1 : Fin (k + 2)) ≤ 0 := (he _ _).mp (by rw [eq])
      exact one_ne_zero (le_antisymm hl (Fin.zero_le _))
    simp [closed_iff]
  obtain ⟨b, hb⟩ := hbase t
  have hs : old (Classical.arbitrary F, b) ⤳ tip t := across.mpr hb
  have := hs.mem_open hx (mem_singleton _)
  contradiction

end TopologyByExample.TipProduct
