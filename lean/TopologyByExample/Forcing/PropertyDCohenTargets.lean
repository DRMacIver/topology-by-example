/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Density

/-!
# Rows realising a pattern in the generic filter

Represent a pattern by a finite condition on a fixed reference row.
A target row realises it when a condition in the generic filter
copies the prescribed bits under matching of support coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ D F J R S H a p i r : ZFSet.{u}}

/-- A bounded-quantifier version of copying under a row link. -/
def CopiesAt (κ S a p i r : ZFSet.{u}) : Prop :=
  ∀ x ∈ κ, ∀ y ∈ κ, Link S a i x y →
    ∀ m ∈ ZFSet.omega, ∀ b ∈ zfNat 2, Bit p x m b → Bit r y m b

/-- This condition is definable using the numbering and the reference index. -/
theorem copies_def (hk : κ ∈ M) (hs : S ∈ M) (ha : a ∈ M) :
    Definable3 M (CopiesAt κ S a) := by
  have ht := trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  exact DefinablePred.ball_const ht hk (DefinablePred.ball_const ht hk
    (((link_def hs ha).reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).imp
      (DefinablePred.ball_const ht hw (DefinablePred.ball_const ht
        (ht hw (zfNat_mem_omega 2)) ((bit_def 4 3 1 0).imp (bit_def 6 2 1 0))))))

/-- For rows of twins the bounds impose no extra restrictions. -/
theorem copies_iff (h : Twins M D F J R S) (ha : a ∈ J) (hi : i ∈ J)
    (hp : p ∈ (CohenSymmetry.Add M).P) :
    CopiesAt (aleph2In M) S a p i r ↔ Copies (Link S a i) p r := by
  refine ⟨fun hc x y hxy m b hb ↦ ?_, fun hc x _ y _ hxy m _ b _ ↦ hc x y hxy m b⟩
  obtain ⟨hx, hy⟩ := (h.transport _ ha _ hi).valid hxy
  obtain ⟨⟨_, hm⟩, hb'⟩ := bit_bounds aleph2In_mem hp hb
  exact hc x hx y hy hxy m hm b hb' hb

/-- The rows in J at which the pattern p from row a appears. -/
def targets (κ S J H a p : ZFSet.{u}) :=
  ZFSet.sep (fun i ↦ ∃ r ∈ H, CopiesAt κ S a p i r) J

/-- Characterise realisation in the generic extension by actual copying. -/
theorem mem_targets (h : Twins M D F J R S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (Add M) G) (ha : a ∈ J) (hp : p ∈ (CohenSymmetry.Add M).P) :
    i ∈ targets (aleph2In M) S J (genericSet (Add M) G) a p ↔
      i ∈ J ∧ ∃ r ∈ G, Copies (Link S a i) p r := by
  rw [targets, ZFSet.mem_sep]
  constructor
  · rintro ⟨hi, r, hr, hc⟩
    exact ⟨hi, r, (mem_genericSet hG.subset).mp hr, (copies_iff h ha hi hp).mp hc⟩
  rintro ⟨hi, r, hr, hc⟩
  exact ⟨hi, r, (mem_genericSet hG.subset).mpr hr, (copies_iff h ha hi hp).mpr hc⟩

/-- Taking the target set of a condition is internal to every model
containing the data and the filter. -/
theorem internal_targets (hk : κ ∈ M) (hs : S ∈ M) (hj : J ∈ M) (hh : H ∈ M) (ha : a ∈ M) :
    Internal M (targets κ S J H a) := by
  have ht := trans (M := M)
  have hd : Definable2 M (fun p i ↦ ∃ r ∈ H, CopiesAt κ S a p i r) :=
    DefinablePred.bex_const ht hh
      ((copies_def hk hs ha).reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
  refine ⟨?_, ?_⟩
  · intro p hp
    have hd' : Definable1 M (fun i ↦ ∃ r ∈ H, CopiesAt κ S a p i r) := hd.spec hp
    exact sep_mem_of_definable hd' hj
  have he : DefinablePred M (fun ρ ↦ ∀ z ∈ M, z ∈ ρ 1 ↔
      z ∈ J ∧ ∃ r ∈ H, CopiesAt κ S a (ρ 0) z r) :=
    DefinablePred.all ((DefinablePred.mem nonempty 0 2).iff
      ((DefinablePred.mem_const hj 0).and (hd.reindex (fun | 0 => 1 | _ => 0))))
  apply he.of_iff
  intro ρ hρ
  constructor
  · intro h
    ext z
    rw [targets, ZFSet.mem_sep]
    exact ⟨fun hx ↦ (h z (ht (hρ 1) hx)).mp hx, fun hx ↦ (h z (ht hj hx.1)).mpr hx⟩
  exact fun h z _ ↦ by rw [h, targets, ZFSet.mem_sep]


/-- The nonempty target sets of countably many patterns form a countable
family in the model. -/
theorem target_family (hk : κ ∈ M) (hs : S ∈ M) (hj : J ∈ M) (hh : H ∈ M) (ha : a ∈ M)
    {C : ZFSet.{u}} (hc : C ∈ M) (hcc : IsCountableIn M C) :
    ∃ L ∈ M, IsCountableIn M L ∧ ∀ B, B ∈ L ↔
      (∃ p ∈ C, B = targets κ S J H a p) ∧ B ≠ ∅ := by
  have ht := internal_targets hk hs hj hh ha
  obtain ⟨g, hg, hgf, he⟩ := ht.graph_on hc (powersetIn_mem hj)
    (fun p hp ↦ (mem_powersetIn hj).mpr ⟨ht.mem p (trans hc hp), ZFSet.sep_subset⟩)
  have hr := ran_mem hg
  have hrc := isCountableIn_of_hasInjectionIn hr hc (hasInjectionIn_ran_of_func hc hg hgf) hcc
  have hl := sdiff_mem hr (singleton_mem (empty_mem M))
  refine ⟨_, hl, isCountableIn_of_subset hl hr (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) hrc,
    fun B ↦ ?_⟩
  rw [ZFSet.mem_sdiff, ZFSet.mem_singleton, range_iff hgf]
  refine and_congr_left fun _ ↦ ?_
  exact ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, h.symm.trans (he p hp)⟩,
    fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (he p hp).trans h.symm⟩⟩

end TopologyByExample.Forcing.PropertyDCohen
