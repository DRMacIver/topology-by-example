/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Diagonal.Lift
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Tests for a representation by a map of the integers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Diagonal

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {R S A x y F : ZFSet.{u}}

local notation "ω₀" => ZFSet.omega
local notation "v" => read (genericSet P G)

variable {hG : IsGeneric P G} {g d : ZFSet.{u}}

local notation "U" => powersetIn (CTM.carrier (CTM.extend M P hG)) ω₀

theorem Lift.map_on_table (f : Lift P A hG F) (a : Orbit.Action P ω₀ A)
    (hf : EventuallyFixed P A) (hg : ZFSet.IsFunc ω₀ ω₀ g) (hm : GivenByMap ω₀ U F g)
    (hr : R ∈ M.carrier) :
    ∃ k ∈ ω₀, ∀ n ∈ ω₀, k ∈ n →
      (n ∈ v (twist P.P A R) ↔ apply g n ∈ v R) := by
  have hx : v R ∈ U := (mem_powersetIn omega_mem).mpr
    ⟨read_mem (V := (M.extend P hG).carrier) (genericSet_mem_genericExtension P hG.toIsFilter)
      (subset_genericExtension P hG.one_mem hr), ZFSet.sep_subset⟩
  obtain ⟨k, hk, ha⟩ := f.agrees a hf hr
  obtain ⟨l, hl, hb⟩ := hm _ hx _ (apply_mem_codomain f.func hx)
    (pair_apply_mem_of_isFunc f.func hx)
  obtain ⟨j, hj, hc⟩ := exists_omega_bound_finite (T := {k, l}) (by simp) (by simp [hk, hl])
  refine ⟨j, hj, fun n hn hjn ↦ ?_⟩
  have htr := (isOrdinal_omega.mem hn).isTransitive
  rw [← ha n hn (htr.mem_trans (hc k (by simp)) hjn),
    hb n hn (htr.mem_trans (hc l (by simp)) hjn)]
  simp only [pair_mem_iff_eq_apply hg hn, exists_eq_right]

theorem Lift.fixes_ground (f : Lift P A hG F) (a : Orbit.Action P ω₀ A)
    (hf : EventuallyFixed P A) (hg : ZFSet.IsFunc ω₀ ω₀ g) (hm : GivenByMap ω₀ U F g)
    (hx : x ∈ M.carrier) :
    ∃ k ∈ ω₀, ∀ n ∈ ω₀, k ∈ n → (n ∈ x ↔ apply g n ∈ x) := by
  let R := ZFSet.prod x P.P
  have he (L) (hl : IsGeneric P L) (n) (hn : n ∈ ω₀) :
      n ∈ read (genericSet P L) R ↔ n ∈ x := by
    rw [mem_read hl hn]
    exact ⟨fun ⟨_, _, h⟩ ↦ (ZFSet.pair_mem_prod.mp h).1,
      fun h ↦ ⟨P.one, hl.one_mem, ZFSet.pair_mem_prod.mpr ⟨h, P.one_mem_P⟩⟩⟩
  obtain ⟨k, hk, hk'⟩ := f.map_on_table a hf hg hm (show R ∈ M.carrier from prod_mem hx P.P_mem)
  refine ⟨k, hk, fun n hn hkn ↦ ?_⟩
  have h := hk' n hn hkn
  rwa [mem_twist a hG hn, he _ (a.generic (singleton_mem_finSubsetsIn a.indices hn) hG) n hn,
    he _ hG _ (apply_mem_codomain hg hn)] at h

/-- A real complemented by the transformation forces any representing map to
move every sufficiently large integer. -/
theorem Lift.moves (f : Lift P A hG F) (a : Orbit.Action P ω₀ A)
    (hf : EventuallyFixed P A) (hg : ZFSet.IsFunc ω₀ ω₀ g) (hm : GivenByMap ω₀ U F g)
    (hd : d ∈ M.carrier) (hflip : ∀ n ∈ ω₀, (∃ p ∈ G, p ∈ apply d n) ↔
      ¬ ∃ p ∈ Orbit.move P A {n} G, p ∈ apply d n) :
    ∃ k ∈ ω₀, ∀ n ∈ ω₀, k ∈ n → apply g n ≠ n := by
  let R := ZFSet.pairSep (fun n p ↦ p ∈ apply d n) ω₀ P.P
  have hr : R ∈ M.carrier := pairSep_mem (by zfdef) omega_mem P.P_mem
  have he (L) (hl : IsGeneric P L) (n) (hn : n ∈ ω₀) :
      n ∈ read (genericSet P L) R ↔ ∃ p ∈ L, p ∈ apply d n := by
    rw [mem_read hl hn]
    exact exists_congr fun p ↦ and_congr_right fun hp ↦
      pair_mem_pairSep.trans ((and_iff_right hn).trans (and_iff_right (hl.subset hp)))
  obtain ⟨k, hk, hk'⟩ := f.map_on_table a hf hg hm hr
  refine ⟨k, hk, fun n hn hkn heq ↦ ?_⟩
  have h := hk' n hn hkn
  rw [heq, mem_twist a hG hn, he _ (a.generic (singleton_mem_finSubsetsIn a.indices hn) hG) n hn,
    he _ hG n hn, hflip n hn] at h
  exact iff_not_self h

end TopologyByExample.Forcing.Diagonal
