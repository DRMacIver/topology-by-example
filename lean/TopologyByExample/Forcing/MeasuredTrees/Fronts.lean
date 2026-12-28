/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Meeting

/-!
# Reading genericity from fronts

Number the dense subsets of the order in the submodel. It suffices to
meet each set on a front of the tree, since the cone at any node on
the front witnesses compatibility.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.PPointLimit Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess

variable {W : Set ZFSet.{u}} [TransitiveModel W]
  {q θ N : ZFSet.{u}} {M : CTM.{u}} {hw : M.carrier ⊆ W}

namespace Numbering

variable (e : Numbering W (N ∩ (measured hw).P))

/-- A numbering of the dense sets, with the arithmetic relation saying that
a given condition in the submodel extends a member of the numbered set. -/
theorem number_dense (hm : Model W θ N) (hp : (measured hw).P ∈ N) :
    ∃ f : Numbering W (ZFSet.sep (measured hw).IsDense N),
      Ar (reals W) fun p : ℕ × ℕ ↦ ∃ z ∈ f.x p.1, (measured hw).Le (e.x p.2) z := by
  have hP := (measured hw).P_mem
  have hl := (measured hw).le_mem
  have hN := hm.elem.1
  have hD : ZFSet.sep (measured hw).IsDense N ∈ W := sep_mem_of_definable
    (by unfold ForcingPoset.IsDense ForcingPoset.Le; zfdef) hN
  obtain ⟨f⟩ := Numbering.exists_of_model hm hD ZFSet.sep_subset
    (ZFSet.mem_sep.mpr ⟨hp, fun _ h ↦ ⟨_, h, (measured hw).le_refl _ h⟩⟩)
  have hf := f.mem
  refine ⟨f, (e.ar (R := fun i p ↦ ∃ D ∈ N, ZFSet.pair i D ∈ f.graph ∧
    ∃ z ∈ D, ZFSet.pair p z ∈ (measured hw).le) (by zfdef)).of_iff fun a ↦ ?_⟩
  exact ⟨fun ⟨D, _, h, hd⟩ ↦ by rwa [f.eq h], fun h ↦
    ⟨_, (ZFSet.mem_sep.mp (f.hit _)).1, f.pair _, h⟩⟩

theorem generic_of_front (h : ArithModel W θ N) (hl : (measured hw).le ∈ N)
    (f : Numbering W (ZFSet.sep (measured hw).IsDense N)) (hq : q ∈ (measured hw).P)
    (hf : ∀ n, Front e.A (fun j ↦ ∃ z ∈ f.x n, (measured hw).Le (e.x j) z) (mass q)) :
    IsNGenericIn W (measured hw) N q := by
  have hne := h.nonempty
  refine ⟨hq, fun D hd _ hD r hr ↦ ?_⟩
  obtain ⟨n, rfl⟩ := f.surj (ZFSet.mem_sep.mpr ⟨hd, hD⟩)
  obtain ⟨b, L, hL⟩ := hf n
  obtain ⟨t, ht, hlt⟩ := exists_level hr.mem_left L
  have hs := ((measured_le hw).mp hr).2.2
  obtain ⟨j, -, ⟨z, hz, hj⟩, h'⟩ := hL t hlt.ge (hs ht)
  have hjn := e.inN j
  have hx : ZFSet.sep (fun z ↦ ZFSet.pair (e.x j) z ∈ (measured hw).le) (f.x n) ∈ N :=
    sep_mem_model h.model hd (by bdef hne)
  obtain ⟨z, hzn, hz⟩ := h.model.pick hx ⟨z, ZFSet.mem_sep.mpr ⟨hz, hj⟩⟩
  obtain ⟨hz, hj⟩ := ZFSet.mem_sep.mp hz
  have hu : BelowAt r t (e.x j) := fun s hu h ↦ h' s hu (hs h)
  obtain ⟨w, hw, hwr, hwj⟩ := hu.compat hr.mem_left ht (e.inP j)
  exact ⟨z, ZFSet.mem_inter.mpr ⟨hz, hzn⟩, w, hw, hwr, hwj.trans hj⟩


end Numbering

end TopologyByExample.MeasuredTrees
