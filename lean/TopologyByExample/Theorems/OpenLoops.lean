/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.AlgebraicTopology.FundamentalGroupoid.Basic
import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# First local connectivity via loops in open subspaces

The first local connectivity condition is equivalent to local path
connectedness together with semilocal simple connectivity of every open
subspace. It thus passes to open subspaces. A based loop test in each
member of an open basis already suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every open subspace of an LC¹ space is semilocally simply connected. -/
theorem LCOne.semiSimple_open (h : LCOne X) {U : Set X} (ho : IsOpen U) :
    SemiSimple U := by
  intro x
  obtain ⟨s, hsu, hn, _, hc⟩ := h x.val U (ho.mem_nhds x.property)
  refine ⟨_, continuous_subtypeVal.continuousAt.preimage_mem_nhds hn, fun p hp ↦ ?_⟩
  let y : s := ⟨x.val, mem_of_mem_nhds hn⟩
  let q : Path y y :=
    { toFun t := ⟨(p t).val, hp t⟩
      continuous_toFun := (continuous_subtypeVal.comp p.continuous).subtype_mk _
      source' := Subtype.ext (congrArg (fun z : U ↦ z.val) p.source)
      target' := Subtype.ext (congrArg (fun z : U ↦ z.val) p.target) }
  exact hc q (Path.refl _)

open Path.Homotopic.Quotient in
private theorem cancel_left {a b c : Y} {s : Path.Homotopic.Quotient a b}
    {p q : Path.Homotopic.Quotient b c} (he : s.trans p = s.trans q) : p = q := by
  have := congrArg (s.symm.trans ·) he
  rwa [← trans_assoc, ← trans_assoc, symm_trans, refl_trans, refl_trans] at this

open Path.Homotopic.Quotient in
private theorem cancel_right {a b c : Y} {s : Path.Homotopic.Quotient b c}
    {p q : Path.Homotopic.Quotient a b} (he : p.trans s = q.trans s) : p = q := by
  have := congrArg (·.trans s.symm) he
  rwa [trans_assoc, trans_assoc, trans_symm, trans_refl, trans_refl] at this


/-- To kill all path classes on a path connected domain it suffices to
kill the loops at one basepoint. -/
theorem killsLoops_of_based [PathConnectedSpace X] {f : C(X, Y)} (x : X)
    (h : ∀ p : Path x x, (p.map f.continuous).Homotopic (Path.refl (f x))) :
    KillsLoops f := by
  intro a b p q
  let s := PathConnectedSpace.somePath x a
  let t := PathConnectedSpace.somePath b x
  have he := (h ((s.trans p).trans t)).trans (h ((s.trans q).trans t)).symm
  simp only [Path.map_trans] at he
  have he' := Path.Homotopic.Quotient.eq.mpr he
  simp only [Path.Homotopic.Quotient.mk_trans] at he'
  exact Path.Homotopic.Quotient.eq.mp (cancel_left (cancel_right he'))

/-- A locally path connected space is LC¹ if every point has arbitrarily
small semilocally simply connected neighbourhoods. -/
theorem lcOne_of_semiSimple_basis [LocallyPathConnectedSpace X]
    (h : ∀ x : X, ∀ s ∈ 𝓝 x, ∃ U ∈ 𝓝 x, U ⊆ s ∧ SemiSimple U) : LCOne X := by
  intro x s hs
  obtain ⟨U, hu, hus, he⟩ := h x s hs
  let y : U := ⟨x, mem_of_mem_nhds hu⟩
  obtain ⟨V, hv, hc⟩ := he y
  obtain ⟨W, hw, hwv⟩ := (mem_nhds_subtype U y V).mp hv
  obtain ⟨T, ⟨ht, hp⟩, hsub⟩ := (path_connected_basis x).mem_iff.mp (inter_mem hu hw)
  have htu : T ⊆ U := hsub.trans inter_subset_left
  refine ⟨T, htu.trans hus, ht, hp, ?_⟩
  have := isPathConnected_iff_pathConnectedSpace.mp hp
  apply killsLoops_of_based (⟨x, mem_of_mem_nhds ht⟩ : T)
  intro p
  have hm := hc (p.map (ContinuousMap.inclusion htu).continuous)
    (fun t ↦ hwv (show (p t).val ∈ W from (hsub (p t).property).2))
  exact hm.map (ContinuousMap.inclusion hus)

/-- An intrinsic characterization in terms of all open subspaces. -/
theorem lcOne_iff_semiSimple_open :
    LCOne X ↔ LocallyPathConnectedSpace X ∧ ∀ U : Set X, IsOpen U → SemiSimple U := by
  refine ⟨fun h ↦ ⟨local_of_one h, fun _ ↦ h.semiSimple_open⟩, ?_⟩
  rintro ⟨hl, h⟩
  apply lcOne_of_semiSimple_basis
  intro x s hs
  obtain ⟨U, hus, ho, hx⟩ := mem_nhds_iff.mp hs
  exact ⟨U, ho.mem_nhds hx, hus, h U ho⟩

end TopologyByExample.LocalHomotopy
