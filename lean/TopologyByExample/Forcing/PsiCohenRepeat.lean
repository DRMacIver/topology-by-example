/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Density

/-!
# Repetition on a prescribed set of rows

Every finite pattern on one row of a large family of twins can be copied
to some row in any infinite ground subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {J D F R S B i p q : ZFSet.{u}}

namespace Twins

variable (h : Twins M D F J R S)
include h

/-- Some row in the prescribed subfamily avoids the given finite set off the root. -/
theorem fresh_in (hs : B ⊆ J) (hinf : {j | j ∈ B}.Infinite)
    {U : Set ZFSet.{u}} (hU : U.Finite) :
    ∃ j ∈ B, ∀ y ∈ U, y ∈ support (row F D j) → y ∈ R := by
  let T (y j : ZFSet.{u}) := j ∈ B ∧ y ∈ support (row F D j) ∧ y ∉ R
  have hfin : {j | ∃ y ∈ U, T y j}.Finite := by
    refine finite_relation hU T ?_ (fun _ h ↦ h)
    rintro y _ j k ⟨hj, hy, hn⟩ ⟨hk, hy', _⟩
    by_contra he
    exact hn (h.delta _ (hs hj) _ (hs hk) he ▸ ZFSet.mem_inter.mpr ⟨hy, hy'⟩)
  obtain ⟨j, hj, hgood⟩ := hinf.exists_notMem_finite hfin
  exact ⟨j, hj, fun y hy hn ↦ Classical.byContradiction fun hno ↦ hgood ⟨y, hy, hj, hn, hno⟩⟩

private theorem copy_in (hi : i ∈ J) (hs : B ⊆ J) (hinf : {j | j ∈ B}.Infinite)
    (hqp : (Add M).Le q p) :
    ∃ r ∈ (Add M).P, (Add M).Le r q ∧ ∃ j ∈ B, Copies (Link S i j) p r := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hq := hqp.mem_left
  obtain ⟨j, hj, havoid⟩ := h.fresh_in hs hinf
    (finite_domain (finite_domain (finite_bits hk hq)))
  have hr := h.transport i hi j (hs hj)
  have hag : Agree (Link S i j) p q := by
    intro x y hxy m u v hu hv
    have hy := havoid y (mem_dom.mpr ⟨m, mem_dom.mpr ⟨v, hv⟩⟩)
      (h.supported i hi j (hs hj) x y hxy).2
    have he := hr.left hxy (h.fixed _ hi _ (hs hj) _ hy)
    subst x
    exact bit_unique hk hq (((cohenPoset_le_iff hk).mp hqp).2.2 hu) hv
  obtain ⟨r, hr, hl, hc⟩ := hr.copy hk hqp.mem_right hq hag
  exact ⟨r, hr, hl, j, hj, hc⟩

/-- Copy the pattern of a generic condition onto a row in the given family. -/
theorem repeat_bits_in {G : Set ZFSet.{u}} (hG : IsGeneric (Add M) G)
    (hi : i ∈ J) (hp : p ∈ G) (hb : B ∈ M) (hs : B ⊆ J) (hinf : {j | j ∈ B}.Infinite) :
    ∃ j ∈ B, ∃ r ∈ G, Copies (Link S i j) p r := by
  let κ := aleph2In M
  have hk : κ ∈ M := aleph2In_mem
  have ht := trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have him := ht h.large.mem hi
  have hpm := ht (Add M).P_mem (hG.subset hp)
  let Q (r : ZFSet.{u}) := ∃ j ∈ B, ∀ x ∈ κ, ∀ y ∈ κ, Link S i j x y →
    ∀ m ∈ ZFSet.omega, ∀ b ∈ zfNat 2, Bit p x m b → Bit r y m b
  have hd : Definable1 M Q :=
    DefinablePred.bex_const ht hb
      (DefinablePred.ball_const ht hk (DefinablePred.ball_const ht hk
        (((link_def h.numbers him).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).imp
          (DefinablePred.ball_const ht hw (DefinablePred.ball_const ht
            (ht hw (zfNat_mem_omega 2))
            (((bit_def 0 4 2 1).spec hpm).imp (bit_def 5 2 1 0)))))))
  obtain ⟨r, hr, ⟨j, hj, hcp⟩, _⟩ := hG.meets_definable_denseBelow hp hd (by
    intro q _ hqp
    obtain ⟨r, hr, hrq, j, hj, hc⟩ := h.copy_in hi hs hinf hqp
    exact ⟨r, hr, hrq, j, hj, fun x _ y _ hxy m _ b _ ↦ hc x y hxy m b⟩)
  refine ⟨j, hj, r, hr, fun x y hxy m b hb ↦ ?_⟩
  obtain ⟨hx, hy⟩ := (h.transport _ hi _ (hs hj)).valid hxy
  have hz := bit_bounds hk (hG.subset hp) hb
  exact hcp x hx y hy hxy m hz.1.2 b hz.2 hb

end Twins

end TopologyByExample.Forcing.CohenSymmetry
