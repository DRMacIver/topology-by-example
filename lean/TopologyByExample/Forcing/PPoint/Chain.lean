/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Basic
public import TopologyByExample.Forcing.Layer010
import all TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Internal.Selector

/-!
# A P-point from an almost-decreasing deciding chain

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X Y Z T : ZFSet.{u}}

theorem AlmostSubset.of_subset (h : X ⊆ Y) : AlmostSubset X Y :=
  ⟨_, ZFSet.omega_zero, fun _ hx _ ↦ h hx⟩

theorem AlmostSubset.trans (h : AlmostSubset X Y) (h' : AlmostSubset Y Z)
    (hs : X ⊆ ZFSet.omega) : AlmostSubset X Z := almostSubset_trans hs h h'

theorem AlmostSubset.inter (h : AlmostSubset X Y) (h' : AlmostSubset X Z)
    (hs : X ⊆ ZFSet.omega) : AlmostSubset X (Y ∩ Z) := by
  obtain ⟨a, ha, ha'⟩ := h
  obtain ⟨b, hb, hb'⟩ := h'
  obtain ⟨c, hc, hd⟩ := omega_max ha hb
  refine ⟨c, hc, fun k hk hck ↦ ?_⟩
  obtain ⟨hak, hbk⟩ := hd _ (hs hk) hck
  exact ZFSet.mem_inter.mpr ⟨ha' k hk hak, hb' k hk hbk⟩

theorem IsInfiniteSubOmega.mono_almost (h : IsInfiniteSubOmega X) (hs : AlmostSubset X Y)
    (hy : Y ⊆ ZFSet.omega) : IsInfiniteSubOmega Y := by
  obtain ⟨a, ha, ha'⟩ := hs
  refine ⟨hy, fun n hn ↦ ?_⟩
  obtain ⟨c, hc, hd⟩ := omega_max ha hn
  obtain ⟨k, hk, hck⟩ := h.2 c hc
  obtain ⟨hak, hnk⟩ := hd _ (h.1 hk) hck
  exact ⟨k, ha' k hk hak, hnk⟩

theorem definable2_almostSubset : Definable2 M AlmostSubset := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  exact (Delta0Pred.bex_const ht TransitiveModel.omega_mem
    (Delta0Pred.ball ht 1 ((Delta0Pred.mem he 1 0).imp (Delta0Pred.mem he 0 3)))).toDefinable

theorem definable1_infiniteSubOmega : Definable1 M IsInfiniteSubOmega := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  exact ((Delta0Pred.ball ht 0 (Delta0Pred.mem_const hw 0)).and
    (Delta0Pred.ball_const ht hw (Delta0Pred.bex ht 1 (Delta0Pred.mem he 1 0)))).toDefinable

/-- A chain of length ω₁ under almost inclusion which decides all internal
subsets of ω generates an internal P-point. -/
theorem exists_pPoint_of_chain
    (hT : T ∈ M) (hF : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) T)
    (hi : ∀ α ∈ aleph1In M, IsInfiniteSubOmega (apply T α))
    (hmono : ∀ α ∈ aleph1In M, ∀ β ∈ α, AlmostSubset (apply T α) (apply T β))
    (hd : ∀ X ∈ TransitiveModel.powersetIn M ZFSet.omega,
      ∃ α ∈ aleph1In M, apply T α ⊆ X ∨ apply T α ⊆ ZFSet.omega \ X) :
    ∃ U, IsPPointIn M U := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let B := TransitiveModel.powersetIn M ZFSet.omega
  have hB : B ∈ M := TransitiveModel.powersetIn_mem hw
  have hf := isFunction_of_isFunc hF
  have hκ := aleph1In_mem (M := M)
  let R (x α) := ∃ y ∈ B, ZFSet.pair α y ∈ T ∧ AlmostSubset y x
  have hr : Definable2 M R := DefinablePred.bex_const ht hB
    ((Delta0Pred.pair_mem_const ht he hT 2 0).toDefinable.and definable2_almostSubset)
  have hr' (x α) (ha : α ∈ aleph1In M) : R x α ↔ AlmostSubset (apply T α) x := by
    constructor
    · rintro ⟨y, -, h, hs⟩
      rwa [apply_eq_of_mem hf h]
    exact fun h ↦ ⟨_, apply_mem_codomain hF ha,
      pair_apply_mem hf ((dom_eq_of_isFunc hF).symm ▸ ha), h⟩
  let U := ZFSet.sep (fun x ↦ ∃ α ∈ aleph1In M, R x α) B
  have hU : U ∈ M := by
    unfold U
    refine TransitiveModel.sep_mem_of_definable ?_ hB
    exact DefinablePred.bex_const ht hκ (hr.reindex (fun | 0 => 1 | _ => 0))
  have hmem (x) : x ∈ U ↔ x ∈ B ∧ ∃ α ∈ aleph1In M, AlmostSubset (apply T α) x := by
    unfold U
    rw [ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun α ↦ and_congr_right (hr' x α)
  have hTI (α) (ha : α ∈ aleph1In M) : apply T α ∈ U :=
    (hmem _).mpr ⟨apply_mem_codomain hF ha, α, ha, .of_subset fun _ h ↦ h⟩
  refine ⟨U, hU, ?_, ?_, ?_, ?_, ?_⟩
  · intro X hx
    obtain ⟨hx, α, ha, h⟩ := (hmem X).mp hx
    exact (hi _ ha).mono_almost h ((TransitiveModel.mem_powersetIn hw).mp hx).2
  · intro X Y hx hy hs hxy
    obtain ⟨-, α, ha, h⟩ := (hmem X).mp hx
    exact (hmem Y).mpr ⟨(TransitiveModel.mem_powersetIn hw).mpr ⟨hy, hs⟩,
      α, ha, h.trans (.of_subset hxy) (hi _ ha).1⟩
  · intro X Y hx hy
    obtain ⟨hX, α, ha, hx⟩ := (hmem X).mp hx
    obtain ⟨hY, β, hb, hy⟩ := (hmem Y).mp hy
    obtain ⟨hm, hs⟩ := (TransitiveModel.mem_powersetIn hw).mp hX
    have hxy : X ∩ Y ∈ B := (TransitiveModel.mem_powersetIn hw).mpr
      ⟨TransitiveModel.inter_mem hm (ht hB hY), fun _ h ↦ hs (ZFSet.mem_inter.mp h).1⟩
    refine (hmem _).mpr ⟨hxy, ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem ha)
      (isOrdinal_aleph1In.mem hb) with h | rfl | h
    · have hu := (hi _ hb).1
      exact ⟨β, hb, ((hmono _ hb _ h).trans hx hu).inter hy hu⟩
    · exact ⟨_, ha, hx.inter hy (hi _ ha).1⟩
    have hu := (hi _ ha).1
    exact ⟨α, ha, hx.inter ((hmono _ ha _ h).trans hy hu) hu⟩
  · intro X hx hs
    have hxB := (TransitiveModel.mem_powersetIn hw).mpr ⟨hx, hs⟩
    obtain ⟨α, ha, h | h⟩ := hd X hxB
    · exact .inl ((hmem X).mpr ⟨hxB, α, ha, .of_subset h⟩)
    exact .inr ((hmem _).mpr ⟨(TransitiveModel.mem_powersetIn hw).mpr
      ⟨TransitiveModel.sdiff_mem hw hx, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩,
      α, ha, .of_subset h⟩)
  intro C hC hcs hcc
  obtain ⟨f, hfM, hff, hfr⟩ := exists_selector_of_definable hC hκ hr
    (fun _ h ↦ (ZFSet.mem_sep.mp (hcs h)).2)
  have hfn := isFunction_of_isFunc hff
  have hdom := dom_eq_of_isFunc hff
  have hrc : IsCountableIn M (ran f) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hfM) (dom_mem hfM)
      ⟨f, hfM, hfn.isFunc_dom_ran, fun _ h ↦ by
        obtain ⟨n, hn⟩ := mem_ran.mp h
        exact ⟨n, mem_dom.mpr ⟨_, hn⟩, hn⟩⟩ (hdom.symm ▸ hcc)
  have hsub : ran f ⊆ aleph1In M := by
    intro α ha
    obtain ⟨x, hx⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
  obtain ⟨α, ha, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfM) hsub hrc
  refine ⟨_, hTI _ ha, fun x hx ↦ ?_⟩
  have hx' := mem_ran.mpr ⟨_, pair_apply_mem hfn (hdom.symm ▸ hx)⟩
  exact (hmono _ ha _ (hb _ hx')).trans
    ((hr' x _ (hsub hx')).mp (hfr _ hx)) (hi _ ha).1

end TopologyByExample.Forcing
