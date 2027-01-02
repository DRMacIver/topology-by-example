/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.BoundedTests
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Small carriers and separable Hausdorff spaces

A point is coded by the subsets of a fixed dense set whose closures
contain it. In ZF this gives an injection into the double power set of ω.
No enumeration of the carrier or choice of a local base is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {X τ D : ZFSet.{u}}

/-- The common bound for separable Hausdorff spaces. -/
def sepBound (M : Set ZFSet.{u}) [TransitiveZF M] : ZFSet.{u} :=
  powersetIn M (powersetIn M ZFSet.omega)

theorem sepBound_mem : sepBound M ∈ M := powersetIn_mem (powersetIn_mem omega_mem)

theorem Hausdorff.injection_of_dense (hh : Hausdorff X τ) (hx : X ∈ M) (ht : τ ∈ M)
    (ho : IsTopology M X τ) (hd : D ∈ M) (ha : ∀ x ∈ X, Adherent τ D x) :
    HasInjectionIn M X (powersetIn M (powersetIn M D)) := by
  let code (x : ZFSet.{u}) := ZFSet.sep (fun A ↦ Adherent τ A x) (powersetIn M D)
  have hp := powersetIn_mem hd
  refine hasInjectionIn_of_unique hx (powersetIn_mem hp) (P := fun x c ↦ c = code x)
    (by unfold code Adherent; zfdef) (fun x h ↦ ?_) (fun _ _ _ _ _ _ h k ↦ h.trans k.symm) ?_
  · have hm := trans hx h
    exact ⟨_, (mem_powersetIn hp).mpr
      ⟨sep_mem_of_definable (by unfold Adherent; zfdef) hp, ZFSet.sep_subset⟩, rfl⟩
  rintro x h y k _ _ rfl e
  by_contra hn
  obtain ⟨U, hu, hxu, V, hv, hyv, hdis⟩ := hh x h y k hn
  have hA : D ∩ U ∈ code x := by
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hd).mpr
      ⟨inter_mem hd (trans ht hu), fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩, ?_⟩
    intro W hw hxw
    obtain ⟨z, hz, hzw⟩ := ha _ h _ (ho.inter hu hw) (ZFSet.mem_inter.mpr ⟨hxu, hxw⟩)
    exact ⟨z, ZFSet.mem_inter.mpr ⟨hz, (ZFSet.mem_inter.mp hzw).1⟩,
      (ZFSet.mem_inter.mp hzw).2⟩
  rw [e] at hA
  obtain ⟨z, hz, hzv⟩ := (ZFSet.mem_sep.mp hA).2 V hv hyv
  exact hdis _ (ZFSet.mem_inter.mp hz).2 hzv

theorem Separable.bound (hs : Separable M X τ) (hh : Hausdorff X τ) (hx : X ∈ M)
    (ht : τ ∈ M) (ho : IsTopology M X τ) : HasInjectionIn M X (sepBound M) := by
  obtain ⟨D, h, hc, ha⟩ := hs
  have hd := trans (powersetIn_mem hx) h
  have hp := powersetIn_mem hd
  exact hasInjectionIn_trans hx (powersetIn_mem hp) sepBound_mem
    (hh.injection_of_dense hx ht ho hd ha)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hp (powersetIn_mem omega_mem)
      (hasInjectionIn_powersetIn_of_hasInjectionIn hd omega_mem hc))

theorem T.of_tests (hp : T.law.Tests M (powersetIn M ZFSet.omega)) : T M := by
  intro X hx τ ht ho hc hh hs
  exact hp _ hx _ ht ho hs hc hh hs

theorem J.of_tests (hp : J.law.Tests M (sepBound M)) : J M := by
  intro X hx τ ht ho hc hh hs hn
  exact hp _ hx _ ht ho (hs.bound hh hx ht ho) hc hh hs hn

theorem V.of_tests (hp : V.law.Tests M (sepBound M)) : V M := by
  intro X hx τ ht ho hc hh hs hq
  exact hp _ hx _ ht ho (hs.bound hh hx ht ho) hc hh hs hq

theorem K.of_tests (hp : K.law.Tests M (sepBound M)) : K M := by
  intro X hx τ ht ho hc hh hs
  have hd := hs X ((mem_powersetIn hx).mpr ⟨hx, subset_rfl⟩)
  exact hp _ hx _ ht ho (hd.bound hh hx ht ho) hc hh hs

variable {e : Agreement M N}

omit [TransitiveZF N] in
theorem protects_reals (h : e.Protects (sepBound M)) :
    e.Protects (powersetIn M ZFSet.omega) :=
  h.of_injection (powersetIn_mem omega_mem)
    (hasInjectionIn_self_powersetIn (powersetIn_mem omega_mem))

theorem sepBound_eq (h : e.Protects (sepBound M)) : sepBound N = sepBound M := by
  rw [sepBound, e.reals, (protects_reals h).carrier.powerset]
  rfl

theorem T.agrees (h : e.Protects (powersetIn M ZFSet.omega)) : T N ↔ T M :=
  T.law.compare h e.reals T.of_tests T.of_tests

theorem J.agrees (h : e.Protects (sepBound M)) : J N ↔ J M :=
  J.law.compare h (sepBound_eq h) J.of_tests J.of_tests

theorem V.agrees (h : e.Protects (sepBound M)) : V N ↔ V M :=
  V.law.compare h (sepBound_eq h) V.of_tests V.of_tests

theorem K.agrees (h : e.Protects (sepBound M)) : K N ↔ K M :=
  K.law.compare h (sepBound_eq h) K.of_tests K.of_tests

end TopologyByExample.Forcing.Internal
