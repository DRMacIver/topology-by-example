/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitStep
import TopologyByExample.Forcing.PPoint.LimitPairs
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# The internal sequence of master conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w : ZFSet.{u}}

open Setup

/-- The condition built from the increasing sequence of prefixes and
the accompanying sequence of label relations. -/
structure Fusion (H : Setup S hβ U D k₀ p B θ N w) (r : ZFSet.{u})
    (q F : ℕ → ZFSet.{u}) : Prop where
  mem : r ∈ (P S hβ).P
  res : ∀ i, restrict r (stage w i) = q i
  initial : (P S (H.index 0)).Le (q 0) (restrict p (stage w 0))
  internal : ∀ i, F i ∈ M.carrier
  valid : ∀ i, Valid (P S hβ) D B N p (stage w i) (zfNat i) (q i) (F i)
  step : ∀ i, Progress (P S hβ) (stage w i) (stage w (i + 1)) (q i) (F i) (q (i + 1)) (F (i + 1))

namespace Setup

variable (H : Setup S hβ U D k₀ p B θ N w)

include H

private theorem assemble {f : ZFSet.{u}} {q F : ℕ → ZFSet.{u}} (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc ZFSet.omega (ZFSet.prod (P S hβ).P (Pool S hβ)) f)
    (he : ∀ i, apply f (zfNat i) = ZFSet.pair (q i) (F i))
    (hp : ∀ i, q i ∈ (P S (H.index i)).P)
    (hr : ∀ i, restrict (q (i + 1)) (stage w i) = q i) :
    ∃ r ∈ (P S hβ).P, ∀ i, restrict r (stage w i) = q i := by
  let A := N ∪ Pool S hβ
  have ha : A ∈ M.carrier := TransitiveModel.union_mem H.model.elem.1 (pool_mem S hβ)
  have hw : ZFSet.IsFunc ZFSet.omega (A ∩ β) w := by
    refine ⟨fun z hz ↦ ?_, H.func.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (H.func.1 hz)
    obtain ⟨hN, hb⟩ := ZFSet.mem_inter.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (.inl hN), hb⟩⟩
  have hF' : ZFSet.IsFunc ZFSet.omega (ZFSet.prod (P S hβ).P A) f := by
    refine ⟨fun z hz ↦ ?_, hF.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_union.mpr (.inr hy)⟩⟩
  have hfa (i : ℕ) : F i ∈ A := by
    have h := apply_mem_codomain hF' (zfNat_mem_omega i)
    rw [he] at h
    exact (ZFSet.pair_mem_prod.mp h).2
  obtain ⟨r, hr, heq, -⟩ := csIter_limit_union_of_seq S hβ ha hf hw H.inc hF' q F he hp hfa hr
  exact ⟨r, hr, heq⟩

/-- The union of the internally selected prefixes is a condition. -/
theorem fusion : ∃ r q F, Fusion H r q F := by
  obtain ⟨x, hx, y, hy, hgen, hstart, hv⟩ := H.initial_state
  have hd := def_advance S hβ H.colour.table.mem (H.point.mem_model H.diagonal.mem)
    H.model.elem.1 (H.model.trans H.start) H.mem
  obtain ⟨f, hf, hF, q, F, he₁, he₂, he, hs⟩ := partial_sequence (P S hβ).P_mem (pool_mem S hβ)
    hx hy (R := Advance S hβ D B N p w) hd
  subst x y
  have hpool (i : ℕ) : F i ∈ Pool S hβ := by
    have h := apply_mem_codomain hF (zfNat_mem_omega i)
    rw [he] at h
    exact (ZFSet.pair_mem_prod.mp h).2
  have hv' (i : ℕ) : IsNGenericIn M.carrier (P S (H.index i)) N (q i) ∧
      Valid (P S hβ) D B N p (stage w i) (zfNat i) (q i) (F i) := by
    induction i with
    | zero => exact ⟨hgen, hv⟩
    | succ i ih =>
      have h := H.unpack i (hs i (H.step i ih.1 (hpool i) ih.2))
      exact ⟨h.2.1, h.2.2.1⟩
  have hstep (i : ℕ) := H.unpack i
    (hs i (H.step i (hv' i).1 (hpool i) (hv' i).2))
  obtain ⟨r, hr, hres⟩ := H.assemble hf hF he (fun i ↦ (hv' i).1.1) (fun i ↦ (hstep i).1)
  exact ⟨r, q, F, hr, hres, hstart, fun i ↦ M.model.trans (pool_mem S hβ) (hpool i),
    fun i ↦ (hv' i).2, fun i ↦ (hstep i).2.2.2⟩

end Setup

end TopologyByExample.Forcing.PPointLimit
