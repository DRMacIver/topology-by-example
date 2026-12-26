/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Rows

/-!
# Closed rows and omitted labels

A forbidden section containing a countable set witnesses an open
set missing that set. If this happens arbitrarily far down the rows,
the closure cannot contain a row. Restriction of tests amounts to
intersecting their forbidden sets with the retained points.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace Catalogue

open BasicSpace SpaceData TreePoset StageChoice

variable {I J g i j x y u z t n β α γ D F H U W A B r s c : ZFSet.{u}}

variable {T : SpaceData V}

/-- The closed rows detect all countable subsets that are not small. -/
theorem Data.detects (h : Data T I g) : ∀ i ∈ T.I, T.Detects i := by
  intro i hi A ha hs hc ht
  obtain ⟨D, F, H, e⟩ := h.full.entry (h.subset hi)
  rcases e.good.2.2.2.1 A ha hs hc with hA | ⟨γ, hγ, h'⟩
  · have hm := (mem_powersetIn aleph1In_mem).mpr ⟨ha, hs⟩
    exact ⟨A, hm, (h.ideal hi e hm).mpr hA, fun _ h ↦ h⟩
  obtain ⟨β, hb, he, u, hu, hiu, z, hz, hr, hz'⟩ := ht _ hγ
  obtain ⟨U, hU, ⟨x, hx, hf⟩, hcomp⟩ := h.permitted e hu hiu hb hz hr
  have hx' := e.subset hU hx
  exact (h' x hx' (e.good.1.2.1 _ hγ _ hb he _ hx' hf)
    ⟨U, hU, hx, fun _ hy hm ↦ (hcomp _ (hs hm)).mp (hz' _ hm) hy⟩).elim

/-- Intersecting a test with the retained family and dropping the one
omitted label gives a legal test on the smaller support. -/
theorem Data.restricts (h : Data T I g) (hj : J ∈ V) (hs : J ⊆ T.I) :
    T.Restricts (T.select hj hs) := by
  let S := T.select hj hs
  refine ⟨hs, fun _ _ _ _ _ _ ↦ Iff.rfl, fun _ _ _ _ h ↦ h, ?_⟩
  intro i hi hi' u hu β hb r hr ht
  obtain ⟨hu', hf⟩ := (mem_finSubsetsIn_iff hj).mp hu
  have hv : insert i u ∈ T.supports := by
    refine (mem_finSubsetsIn_iff T.labels).mpr ⟨fun j h ↦ ?_,
      (hf.insert i).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩
    exact (ZFSet.mem_insert_iff.mp h).elim (fun e ↦ e.symm ▸ hi) fun h ↦ hs (hu' h)
  obtain ⟨hsub, htest⟩ := (h.tables.2.2.1 _ hv _ hb _ hr).mp ht
  have hz : r ∩ S.points ∈ S.scheme.sets := S.scheme.mem_sets.mpr
    ⟨inter_mem (trans T.scheme.sets_mem hr) S.points_mem, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  refine ((h.select hj hs).tables.2.2.1 _ hu _ hb _ hz).mpr ⟨?_, ?_⟩
  · intro t h
    obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp h
    obtain ⟨j, hj', x, hx, rfl⟩ := ZFSet.mem_prod.mp h₂
    have he := ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (hsub h₁)).1
    exact ZFSet.pair_mem_prod.mpr ⟨he.resolve_left (fun e ↦ hi' (e ▸ hj')), hx⟩
  intro j hju
  obtain ⟨D, hd, F, hF, H, hH, he, U, hU, hx, hc⟩ :=
    htest j (ZFSet.mem_insert_of_mem _ hju)
  refine ⟨D, hd, F, hF, H, hH, he, U, hU, hx, fun y hy ↦ ?_⟩
  have hm : ZFSet.pair j y ∈ S.points := ZFSet.pair_mem_prod.mpr ⟨hu' hju, hy⟩
  rw [ZFSet.mem_inter, and_iff_left hm, hc _ hy]

end Catalogue

end TopologyByExample.Forcing.ENS
