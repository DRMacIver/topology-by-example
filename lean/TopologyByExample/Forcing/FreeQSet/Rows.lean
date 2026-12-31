/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Rule
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.FreeQSet.Reads

/-!
# The first sequence in later extensions

The table only refers to conditions supported in the first coordinate.
For any prescribed subset of the range in the final model, exclude exactly
the rows outside it. When these indices occur on the listed diagonal, the
reals available for positive promises have exactly the desired trace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {R₀ T U : ZFSet.{u}}

/-- The same sequence is read at a nonzero stage. -/
structure Rows (V : Set ZFSet.{u}) [TransitiveModel V] (T g U : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc (aleph1In V) (cantorRealsIn V) U
  reads : ∀ ξ ∈ aleph1In V, Reads T g ξ (apply U ξ)

private theorem cantor_mono {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : V ⊆ W) : cantorRealsIn V ⊆ cantorRealsIn W :=
  fun _ hx ↦ let ⟨hx, hf⟩ := mem_cantorRealsIn.mp hx
             mem_cantorRealsIn.mpr ⟨h hx, hf⟩

theorem Start.sequence (hs : Start M R₀ T) (hb : Stages B R₀ T)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ∃ U ∈ (M.extend _ hG).carrier, IsInjection (aleph1In (M.extend _ hG).carrier)
      (cantorRealsIn (M.extend _ hG).carrier) U ∧
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier, α ≠ ∅ →
        ∀ hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α),
          Rows (M.extend _ hK).carrier T (genericSet (B.poset (B.index_lt hα)) (B.res G α)) U := by
  have h₀ : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have h₁ := B.index_succ h₀
  have hF := Book.res_generic B.index_top h₁ (B.index_subset h₁) hG
  obtain ⟨U, hu, hi, hr⟩ := hs.rows B (hb.good _ h₀) hb.first h₁ _ hF
  have hf := Book.extend_mono B.index_top h₁ (B.index_subset h₁) hG hF
  refine ⟨U, hf hu, ?_, fun α hα hn hK ↦ ?_⟩
  · rw [B.aleph1_stage B.index_top hG]
    exact isInjection_of_subset hi (cantor_mono hf)
  have ha := B.index_lt hα
  have hsub : (insert ∅ ∅ : ZFSet.{u}) ⊆ α := by
    intro p hp
    obtain rfl := (ZFSet.mem_insert_iff.mp hp).resolve_right (ZFSet.notMem_empty _)
    exact empty_mem_of_isOrdinal (isOrdinal_aleph2In.mem hα) hn
  have he := Book.stage_mono ha h₁ hsub hK hF
  constructor
  · rw [B.aleph1_stage ha hK]
    exact isFunc_mono_right hi.1 (cantor_mono he)
  rw [B.aleph1_stage ha hK]
  intro ξ hξ n hn b hbb
  rw [hr ξ hξ n hn b hbb]
  refine exists_congr fun p ↦ ?_
  rw [mem_genericSet hF.subset, mem_genericSet hK.subset]
  exact ⟨fun ⟨hp, h⟩ ↦ ⟨⟨hp.1, Book.domain_mono_label ha h₁ hsub hp.2⟩, h⟩,
    fun ⟨hp, h⟩ ↦ ⟨⟨hp.1, hs.domain _ _ h⟩, h⟩⟩

/-- A request omitting exactly those rows outside `A`. -/
@[expose] def request (w U A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i j ↦ i = j ∧ apply U i ∉ A) w w

variable {V : Set ZFSet.{u}} [TransitiveModel V] {g w A x : ZFSet.{u}}

theorem request_mem (hw : w ∈ V) (hu : U ∈ V) (ha : A ∈ V) : request w U A ∈ V :=
  pairSep_mem (by zfdef) hw hw

theorem request_subset : request w U A ⊆ ZFSet.prod w w := by
  intro z hz
  obtain ⟨i, hi, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩

private theorem Rows.unique (h : Rows V T g U) (hx : x ∈ cantorRealsIn V)
    {i : ZFSet.{u}} (hi : i ∈ aleph1In V) (hr : Reads T g i x) : apply U i = x := by
  exact (h.reads i hi).unique hr (mem_cantorRealsIn.mp (apply_mem_codomain h.func hi)).2
    (mem_cantorRealsIn.mp hx).2

theorem Rows.trace (h : Rows V T g U) (A : ZFSet.{u}) (hx : x ∈ ran U) :
    x ∈ A ↔ x ∈ target V T g (request (aleph1In V) U A) := by
  have hc := ran_subset_of_isFunc h.func hx
  rw [target, ZFSet.mem_sep, and_iff_right hc]
  constructor
  · rintro ha ⟨i, hi, hd, hr⟩
    exact (pair_mem_pairSep.mp hd).2.2.2 ((h.unique hc hi hr).symm ▸ ha)
  intro hn
  obtain ⟨i, hi⟩ := mem_ran.mp hx
  have hw := (ZFSet.pair_mem_prod.mp (h.func.1 hi)).1
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc h.func) hi
  exact Classical.byContradiction fun ha ↦ hn
    ⟨i, hw, pair_mem_pairSep.mpr ⟨hw, hw, rfl, ha⟩, h.reads i hw⟩

end TopologyByExample.Forcing.FreeQSet
