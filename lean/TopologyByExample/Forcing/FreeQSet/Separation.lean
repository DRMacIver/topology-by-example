/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Order
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Separation in a larger model

For an old set of reals the separation order does not change, since both parts
of each condition are finite. The directed set of labels supplied by the iteration
therefore gives closed sets in the final extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet.Copy

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {Y R e H : ZFSet.{u}}

private theorem meets (h : Copy V Y R e) (he : e ∈ V) (hy : Y ∈ V)
    (hs : Y ⊆ cantorRealsIn V)
    (hm : ∀ D ∈ V, (∀ i ∈ aleph1In V, ∃ j ∈ D, j ∈ aleph1In V ∧ ZFSet.pair j i ∈ R) →
      ∃ j ∈ H, j ∈ D)
    {n x : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hx : x ∈ cantorRealsIn V) :
    ∃ i ∈ H, SepDense (cantorRealsIn V) Y (sepA V) (sepB V Y) (sepP V Y)
      (ZFSet.pair (ZFSet.pair n x) (apply e i)) := by
  have hX := cantorRealsIn_mem (M := V)
  have hnx := ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩
  have hl := prod_mem omega_mem hX
  have ht := trans hl hnx
  let E := ZFSet.sep (SepDense (cantorRealsIn V) Y (sepA V) (sepB V Y) (sepP V Y))
    (ZFSet.prod (ZFSet.prod ZFSet.omega (cantorRealsIn V)) (sepP V Y))
  have hE : E ∈ V := sep_mem_of_definable (definable1_sepDense hX hy) (prod_mem hl (sepP_mem hy))
  have hd : Definable1 V (fun i ↦ ZFSet.pair (ZFSet.pair n x) (apply e i) ∈ E) := by
    generalize E = E at hE
    generalize ZFSet.pair n x = t at ht
    zfdef
  obtain ⟨i, hi, hi'⟩ := hm _ (sep_mem_of_definable hd aleph1In_mem) fun k hk ↦ by
    obtain ⟨p, hp, hp'⟩ := exists_sepDense hy hs (fun _ h ↦ h) hn hx (h.mem hk)
    obtain ⟨j, hj, rfl⟩ := h.onto p hp.mem_left
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hnx, hp.mem_left⟩, hp'⟩⟩, hj, (h.le_iff hy hj hk).mpr hp⟩
  exact ⟨i, hi, (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hi').2).2⟩

/-- The listed promise set becomes relatively `F_σ` in the old Cantor space. -/
theorem closedSets (h : Copy V Y R e) (he : e ∈ V) (hy : Y ∈ V) (hs : Y ⊆ cantorRealsIn V)
    (hv : V ⊆ W) (hH : H ∈ W) (hh : H ⊆ aleph1In V) (hz : ∅ ∈ H)
    (hd : ∀ i ∈ H, ∀ j ∈ H, ∃ k ∈ H, ZFSet.pair k i ∈ R ∧ ZFSet.pair k j ∈ R)
    (hm : ∀ D ∈ V, (∀ i ∈ aleph1In V, ∃ j ∈ D, j ∈ aleph1In V ∧ ZFSet.pair j i ∈ R) →
      ∃ j ∈ H, j ∈ D) :
    ∃ ℱ ∈ W, IsCountableIn W ℱ ∧ ∀ x ∈ cantorRealsIn V, x ∈ Y ↔ ∃ T ∈ ℱ, InTreeBody x T := by
  have ha : sepA W = sepA V := finSubsetsIn_eq_of_subset hv (prod_mem omega_mem rndBinSeqs_mem)
  have hb : sepB W Y = sepB V Y := finSubsetsIn_eq_of_subset hv (prod_mem omega_mem hy)
  have hp : sepP W Y = sepP V Y := by unfold sepP; rw [ha, hb]
  let P := sepPoset W Y (hv hy)
  have hf : ZFSet.IsFunc (aleph1In V) P.P e := by
    change ZFSet.IsFunc _ (sepP W Y) _
    rw [hp]
    exact h.func
  have hr (i) (hi : i ∈ aleph1In V) (j) (hj : j ∈ aleph1In V) :
      ZFSet.pair i j ∈ R ↔ P.Le (apply e i) (apply e j) := by
    change _ ↔ ZFSet.pair _ _ ∈ ZFSet.pairSep _ _ _
    rw [ha, hb, hp]
    exact h.le_iff hy hi hj
  obtain ⟨K, hk, hsub, -, -, hdir, hmem⟩ :=
    exists_push (Q := P) (hv he) hf h.top hr hH hh hz hd
  apply exists_closed_sets (hv hy) hk hsub hdir
  intro n hn x hx
  obtain ⟨i, hi, hd⟩ := h.meets he hy hs hm hn hx
  exact ⟨_, hmem i hi, by rwa [ha, hb, hp]⟩

end TopologyByExample.Forcing.FreeQSet.Copy
