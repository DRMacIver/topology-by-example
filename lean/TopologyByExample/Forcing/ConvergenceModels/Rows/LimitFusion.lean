/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Rows.Step
public import TopologyByExample.Forcing.PPoint.LimitPairs
import all TopologyByExample.Forcing.LaverHitting.LimitFusion
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Assembling a hitting master at a limit stage

Initially record the requested label wherever the prefix extends its
restriction, and the empty continuation on incompatible prefixes. Fuse
along the internally chosen sequence of successive refinements.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open PPointLimit PPointLimit.Setup TransitiveModel

variable {M : CTM.{u}} {J κ k β θ N E X p τ w e r v q₀ : ZFSet.{u}}
  {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}

/-- The sequence of prefixes together with its union and labelled continuations. -/
structure Run (H : Plan J S hβ θ N w e τ E X) (p q₀ r : ZFSet.{u}) (q F : ℕ → ZFSet.{u}) :
    Prop where
  mem : r ∈ (P S hβ).P
  res : ∀ i, restrict r (stage w i) = q i
  initial : q 0 = q₀
  first : ∀ t, (P S hβ).Le t (restrict p (stage w 0)) → ZFSet.pair t p ∈ F 0
  internal : ∀ i, F i ∈ M.carrier
  valid : ∀ i, Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) (q i) (F i)
  step : ∀ i, Progress (P S hβ) (stage w i) (stage w (i + 1)) (q i) (F i) (q (i + 1)) (F (i + 1))
  recorded : ∀ i, Recorded J (P S hβ) E X (apply e (zfNat i)) (F (i+1))

namespace Plan

variable (H : Plan J S hβ θ N w e τ E X)

include H

private theorem assemble {f : ZFSet.{u}} {q F : ℕ → ZFSet.{u}} (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc ZFSet.omega (ZFSet.prod (P S hβ).P (Pool S hβ)) f)
    (he : ∀ i, apply f (zfNat i) = ZFSet.pair (q i) (F i))
    (hp : ∀ i, q i ∈ (P S (H.index i)).P)
    (hr : ∀ i, restrict (q (i + 1)) (stage w i) = q i) :
    ∃ r ∈ (P S hβ).P, ∀ i, restrict r (stage w i) = q i := by
  let A := N ∪ Pool S hβ
  have ha : A ∈ M.carrier := union_mem H.model.elem.1 (pool_mem S hβ)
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

/-- Perform the fusion in the ambient model. -/
theorem run (hp : p ∈ (P S hβ).P) (hpn : p ∈ N)
    (hg : IsNGenericIn M.carrier (P S (H.index 0)) N q₀)
    (hh : Guard J (P S (H.index 0)) N E X q₀) :
    ∃ r q F, Run H p q₀ r q F := by
  obtain ⟨y, hy, hv, hfirst⟩ := LaverHitting.start H.model (H.sub 0) hg.1 hp hpn
  have hd := def_advance_hit S hβ
    (H.model.trans (H.rows _ (H.index 0) (H.mono (Nat.zero_le _))).index) H.model.elem.1
    (H.model.trans (H.rows _ (H.index 0) (H.mono (Nat.zero_le _))).mem) H.table_mem H.mem H.enum_mem
  have hx := ((prefix_iff (S := S) (hβ := hβ) (H.index 0) (H.sub 0)).mp hg.1).1
  obtain ⟨f, hf, hF, q, F, he₁, he₂, he, hs⟩ := partial_sequence (P S hβ).P_mem (pool_mem S hβ)
    hx hy (R := AdvanceHit J S hβ N E X w e) hd
  subst q₀ y
  have hpool (i : ℕ) : F i ∈ Pool S hβ := by
    have h := apply_mem_codomain hF (zfNat_mem_omega i)
    rw [he] at h
    exact (ZFSet.pair_mem_prod.mp h).2
  have hv' (i : ℕ) : IsNGenericIn M.carrier (P S (H.index i)) N (q i) ∧
      Guard J (P S (H.index i)) N E X (q i) ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) (q i) (F i) := by
    induction i with
    | zero => exact ⟨hg, hh, hv⟩
    | succ i ih =>
      have h := H.unpack i (hs i (H.step i ih.1 ih.2.1 (hpool i) ih.2.2))
      exact ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩
  have hstep (i : ℕ) := H.unpack i
    (hs i (H.step i (hv' i).1 (hv' i).2.1 (hpool i) (hv' i).2.2))
  obtain ⟨r, hr, hres⟩ := H.assemble hf hF he (fun i ↦ (hv' i).1.1) (fun i ↦ (hstep i).1)
  exact ⟨r, q, F, hr, hres, rfl, hfirst, fun i ↦ M.model.trans (pool_mem S hβ) (hpool i),
    fun i ↦ (hv' i).2.2, fun i ↦ (hstep i).2.2.2.2.1, fun i ↦ (hstep i).2.2.2.2.2⟩

end Plan

end TopologyByExample.Forcing.IndexedRows
