/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.BlockColours
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Exact reaping and the absence of a simultaneous splitting set

An exact reaping family cannot admit a simultaneous splitting set. Conversely,
if no infinite set in the model splits a family, the model contains an exact
reaping family of at most the same size. This justifies using the simpler
bounded formula for exact reaping even when cardinal bounds vary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- Some infinite subset of ω in the model splits every member of a family. -/
@[expose] def HasSplitter (M : Set ZFSet.{u}) [TransitiveModel M] (F : ZFSet.{u}) : Prop :=
  ∃ x ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega x ∧
    ∀ y ∈ F, IsInfiniteSubOmega (y ∩ x) ∧ IsInfiniteSubOmega (y \ x)

derive_zf HasSplitter unfolding IsInfiniteSubOmega

variable {M : Set ZFSet.{u}} [TransitiveModel M] {B F I : ZFSet.{u}}

/-- A simultaneous splitter cannot decide any member by exact containment. -/
theorem Reaps.no_splitter (h : Reaps M B) : ¬ HasSplitter M B := by
  rintro ⟨x, hx, -, hs⟩
  obtain ⟨b, hb, hr⟩ := h.2 x hx
  obtain ⟨hi, hd⟩ := hs b hb
  rcases hr with hsub | he
  · obtain ⟨i, h, -⟩ := hd.2 _ ZFSet.omega_zero
    exact (ZFSet.mem_sdiff.mp h).2 (hsub (ZFSet.mem_sdiff.mp h).1)
  · obtain ⟨i, h, -⟩ := hi.2 _ ZFSet.omega_zero
    exact ZFSet.notMem_empty _ (he ▸ h)

private theorem splitter (hF : F ∈ M) (hi : ∀ y ∈ F, IsInfiniteSubOmega y)
    (hn : ¬ ReapingLe M (ZFSet.prod F ZFSet.omega)) : HasSplitter M F := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨b, hb⟩
  · exact ⟨_, (mem_powersetIn hw).mpr ⟨hw, fun _ h ↦ h⟩,
      ⟨fun _ h ↦ h, fun m hm ↦ ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert m m⟩⟩,
      fun y hy ↦ (ZFSet.notMem_empty _ hy).elim⟩
  obtain ⟨x, hx, hsplit⟩ := exists_two_colours hn hF (P := fun y i ↦ i ∈ y)
    (by zfdef) fun y hy m hm ↦ by
      obtain ⟨i, h, hl⟩ := (hi y hy).2 m hm
      have hiw := (hi y hy).1 h
      exact ⟨i, hiw, (isOrdinal_omega.mem hiw).isTransitive _ hl, h⟩
  have hleft (y) (hy : y ∈ F) : IsInfiniteSubOmega (y ∩ x) := by
    refine ⟨fun _ h ↦ (hi y hy).1 (ZFSet.mem_inter.mp h).1, fun m hm ↦ ?_⟩
    obtain ⟨i, -, hle, hiy, hix⟩ := hsplit y hy _ zfNat_one_mem_two _ (ZFSet.omega_succ hm)
    exact ⟨i, ZFSet.mem_inter.mpr ⟨hiy, hix.mp rfl⟩, hle (ZFSet.mem_insert _ _)⟩
  refine ⟨x, hx, ⟨((mem_powersetIn hw).mp hx).2, fun m hm ↦ ?_⟩, fun y hy ↦ ⟨hleft y hy,
    fun _ h ↦ (hi y hy).1 (ZFSet.mem_sdiff.mp h).1, fun m hm ↦ ?_⟩⟩
  · obtain ⟨i, hi, hlt⟩ := (hleft b hb).2 m hm
    exact ⟨i, (ZFSet.mem_inter.mp hi).2, hlt⟩
  · obtain ⟨i, -, hle, hiy, hix⟩ := hsplit y hy _ zero_mem_two _ (ZFSet.omega_succ hm)
    exact ⟨i, ZFSet.mem_sdiff.mpr ⟨hiy, fun h ↦ empty_ne_zfNat_one (hix.mpr h)⟩,
      hle (ZFSet.mem_insert _ _)⟩

/-- Closing a family with no splitter under tails suffices for exact reaping,
and does not increase its size. -/
theorem ReapingLe.of_no_splitter (hF : F ∈ M) (hi : ∀ y ∈ F, IsInfiniteSubOmega y)
    (hn : ¬ HasSplitter M F) : ReapingLe M F := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hprod : ReapingLe M (ZFSet.prod F ZFSet.omega) :=
    of_not_not fun h ↦ hn (splitter hF hi h)
  have hf := prod_mem hF hw
  have hω : HasInjectionIn M ZFSet.omega F := by
    refine hasInjectionIn_trans hw aleph1In_mem hF
      (hasInjectionIn_of_subset hw omega_subset_aleph1In)
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hF hw fun hc ↦ ?_)
    exact not_reapingLe_omega (hprod.mono hf hw
      (hasInjectionIn_prod_of_infinite hw (hasInjectionIn_refl hw) hF hw hc
        (hasInjectionIn_refl hw)))
  exact hprod.mono hf hF (hasInjectionIn_prod_of_infinite hF hω hF hw
    (hasInjectionIn_refl hF) hω)

/-- Reaping bounds can equivalently be witnessed by an unsplittable family. -/
theorem ReapingLe.iff_no_splitter (hI : I ∈ M) :
    ReapingLe M I ↔ ∃ F ∈ M, HasInjectionIn M F I ∧
      (∀ y ∈ F, IsInfiniteSubOmega y) ∧ ¬ HasSplitter M F := by
  constructor
  · rintro ⟨F, hF, hs, hr⟩
    exact ⟨F, hF, hs, hr.1, hr.no_splitter⟩
  · rintro ⟨F, hF, hs, hi, hn⟩
    exact (ReapingLe.of_no_splitter hF hi hn).mono hF hI hs

end TopologyByExample.Forcing.Internal
