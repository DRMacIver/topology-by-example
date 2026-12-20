/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ReflectTests

/-!
# Encoding an ω-sequence of sets of naturals by its rows

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerReflect

open TransitiveModel

variable {A N : Set ZFSet.{u}} [TransitiveModel A] [TransitiveModel N] {a b x : ZFSet.{u}}

/-- A relation on the natural numbers with rows given by a. -/
@[expose] def Rows (N : Set ZFSet.{u}) [TransitiveModel N] (x a : ZFSet.{u}) :=
  ∀ i ∈ ZFSet.omega, ∀ y ∈ powersetIn N ZFSet.omega, ZFSet.pair i y ∈ a →
    ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ x ↔ n ∈ y

/-- The coding relation is definable in N. -/
theorem rows_def : Definable2 N (Rows N) :=
  DefinablePred.ball_const trans omega_mem
    (DefinablePred.ball_const trans (powersetIn_mem omega_mem)
      ((PureDelta0.pair_mem 1 0 3).toDefinablePred.imp
        (DefinablePred.ball_const trans omega_mem
          ((PureDelta0.pair_mem 2 0 3).iff (PureDelta0.mem 0 1)).toDefinablePred)))

/-- The code belongs to every transitive model containing the sequence. -/
theorem rows_exist (ha : a ∈ A) (hf : ZFSet.IsFunc ZFSet.omega (powersetIn N ZFSet.omega) a) :
    ∃ x ∈ powersetIn A (ZFSet.prod ZFSet.omega ZFSet.omega), Rows N x a := by
  let R i n := ∃ y ∈ ran a, ZFSet.pair i y ∈ a ∧ n ∈ y
  let x := ZFSet.pairSep R ZFSet.omega ZFSet.omega
  have hd : Definable2 A R := DefinablePred.bex_const trans (ran_mem ha)
    ((Delta0Pred.pair_mem_const trans nonempty ha 1 0).toDefinable.and
      (PureDelta0.mem 2 0).toDefinablePred)
  refine ⟨x, (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr
    ⟨pairSep_mem hd omega_mem omega_mem, fun z hz ↦ ?_⟩, fun i hi y _ hy n hn ↦ ?_⟩
  · obtain ⟨i, hi, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  · constructor
    · intro he
      obtain ⟨j, _, m, _, he', t, _, ht, hmem⟩ := ZFSet.mem_pairSep.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact (isFunction_of_isFunc hf).2 i t y ht hy ▸ hmem
    · exact fun hv ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, n, hn, rfl, y, mem_ran.mpr ⟨i, hy⟩, hy, hv⟩


/-- A sequence is uniquely determined by the rows. -/
theorem rows_unique (ha : a ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega))
    (hb : b ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega)) (hra : Rows N x a)
    (hrb : Rows N x b) : a = b := by
  have hh {c} (hc : c ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega))
      (hr : Rows N x c) (i) (hi : i ∈ ZFSet.omega) :
      apply c i ⊆ ZFSet.omega ∧
        ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ x ↔ n ∈ apply c i := by
    have hf := ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp hc).2
    have hv := apply_mem_codomain hf hi
    exact ⟨((mem_powersetIn omega_mem).mp hv).2, hr i hi _ hv
      (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi))⟩
  have he : (fun i : ZFSet.omega.{u} ↦ apply a i.val) = fun i ↦ apply b i.val := by
    funext i
    obtain ⟨sa, ea⟩ := hh ha hra _ i.property
    obtain ⟨sb, eb⟩ := hh hb hrb _ i.property
    ext n
    exact ⟨fun hn ↦ (eb n (sa hn)).mp ((ea n (sa hn)).mpr hn),
      fun hn ↦ (ea n (sb hn)).mp ((eb n (sb hn)).mpr hn)⟩
  have h := congrArg (funGraph ZFSet.omega) he
  rwa [funGraph_apply_eq ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha).2,
    funGraph_apply_eq ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp hb).2] at h

end TopologyByExample.Forcing.MillerReflect
