/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.PointChain
public import TopologyByExample.Forcing.SplittingLimit.Capture
import TopologyByExample.Forcing.SplittingLimit.Limit.Result

/-!
# Preserving the capturing principle by a point-family iteration

Keep good traces throughout the iteration, using the ground stock of good
models to initialise the induction. This yields good models in each extension,
with the same splitting system.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.PointChain

open TransitiveModel TreePoset PPointLimit NoNewReals

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {o H J I a : ZFSet.{u}} (h : PointChain S o) (hs : System M.carrier H J)
  (hr : Rich M.carrier H J) (ht : I ∈ M.carrier) (hi : Instructions M.carrier I H J)

include h hs hr ht hi

theorem traces : TraceInduction S o (goodTraces M.carrier H J)
    (fun _ ↦ Equipped M.carrier H J (full S).P) := by
  refine ⟨h.fusion, ?_, ?_, ?_⟩
  · intro l hl
    let d := (full S).P :: (full S).le :: powersetIn M.carrier (full S).P :: o ::
      binPairs M.carrier :: readers M.carrier (full S).P :: (parameters M.carrier H J ++ l)
    have hd : ∀ x ∈ d, x ∈ M.carrier := by
      simp only [d, List.forall_mem_cons]
      refine ⟨(full S).P_mem, (full S).le_mem, powersetIn_mem (full S).P_mem, h.top.mem,
        binPairs_mem, readers_mem (full S).P_mem, fun x hx ↦ ?_⟩
      exact (List.mem_append.mp hx).elim (parameters_mem hs x) (hl x)
    obtain ⟨θ, K, hK, hk, hg⟩ := hr d hd
    simp only [d, List.forall_mem_cons] at hk
    obtain ⟨hP, hL, hW, ho, hb, hn, hk⟩ := hk
    have h₀ : ∅ ∈ K := (ZFSet.mem_inter.mp (subset_height hK hP ZFSet.omega_zero)).1
    exact ⟨θ, K, ⟨hK, hP, hL, hK.hered hW, ho, hb⟩,
      ⟨data_of_parameters (fun x hx ↦ hk x (List.mem_append.mpr (.inl hx))), hn⟩,
      fun x hx ↦ hk x (List.mem_append.mpr (.inr hx)), fun c hc ↦ h.filters c hc θ K,
      goodTraces_mem hs.mem hs.reg hK.elem.1, (mem_goodTraces hK.elem.1).mpr
        ⟨⟨singleton_mem (empty_mem _), fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ h₀⟩, hg⟩⟩
  · intro θ₀ θ K X n c hx hd hc hck hn hm
    have hc' := ZFSet.mem_insert_of_mem κ hc
    exact h.step hc hck hn hx ⟨hs, ht, hi, (full S).P_mem, fun _ hp ↦ ((mem_stage hc').mp hp).1,
      hd, many_of_masters hc' hm, fun _ hG ↦ aleph1_stage h.proper hc' hG⟩
  · intro θ₀ θ K X n a hx hd ha hak hl hm hsteps
    have atLimit : AtLimit S o H J θ₀ θ K X n a :=
      ⟨hx, hs, hd, ha, hak, hl, hsteps,
        fun _ _ hc ↦ h.fusion.noNew (ZFSet.mem_insert_of_mem κ hc),
        fun c hca hc ↦ many_of_masters (ZFSet.mem_insert_of_mem κ hc) (hm c hca)⟩
    exact atLimit.run hi

theorem rich (ha : a ∈ insert κ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S ha) G) : Rich (M.extend _ hG).carrier H J :=
  (many_of_masters ha ((h.traces hs hr ht hi).masters ha)).rich hG
    (extension_stage h.proper ha (h.fusion.noNew ha) hG) hs.mem hs.reg

theorem capturing (ha : a ∈ insert κ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S ha) G) : CapturingIn (M.extend _ hG).carrier :=
  (h.rich hs hr ht hi ha hG).capturingIn
    ((extension_stage h.proper ha (h.fusion.noNew ha) hG).system hs)

end TopologyByExample.Forcing.SplittingLimit.PointChain
