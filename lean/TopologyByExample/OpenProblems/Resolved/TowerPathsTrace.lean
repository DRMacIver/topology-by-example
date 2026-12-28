/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsGrowth
public import TopologyByExample.OpenProblems.Resolved.TowerPathsPreserve
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import all TopologyByExample.OpenProblems.Resolved.RadialTraces.Step
import all TopologyByExample.Forcing.HechlerQSet.Separate
import all TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# The growth real is a maximal trace on an increasing tower

Use the consecutive differences as the growth sets in Dow's forcing.
The creation argument adapts RadialTraces.Step to a single forcing.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace Crossing

open Tower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset N} {G : Set ZFSet.{u}}
  {B e A T : ZFSet.{u}}

/-- The combinatorial requirements on the countable trace, interpreted in N. -/
@[expose] def Maximal (N : Set ZFSet.{u}) [TransitiveModel N] (A : ZFSet.{u}) : Prop :=
  ∃ C ∈ powersetIn N ZFSet.omega,
    (∀ i ∈ aleph1In N, Often fun k ↦ k ∈ C ∧ k ∉ apply A i) ∧
    ∀ x ∈ powersetIn N C, Often (· ∈ x) → ∃ i ∈ aleph1In N,
      Often fun k ↦ k ∈ x ∧ k ∈ apply A i

/-- The graph of a tower has two useful relations on ω₁ × ω, its levels
and their successive differences. -/
theorem differences (ha : A ∈ N) (ht : IsIncOmega1TowerIn N A) :
    ∃ B ∈ N, ∃ T ∈ N, (∀ i k, ZFSet.pair i k ∈ B → i ∈ aleph1In N) ∧
      (∀ i ∈ aleph1In N, Often fun k ↦ ZFSet.pair i k ∈ B) ∧
      (∀ i k, ZFSet.pair i k ∈ B → k ∉ apply A i) ∧
      (∀ i ∈ aleph1In N, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ T ↔ k ∈ apply A i) ∧
      Traces (aleph1In N) B T := by
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hpow := powersetIn_mem hw
  let T := ZFSet.pairSep (fun i k ↦ ∃ U ∈ powersetIn N ZFSet.omega,
    ZFSet.pair i U ∈ A ∧ k ∈ U) (aleph1In N) ZFSet.omega
  have hm : T ∈ N := pairSep_mem (by zfdef) hO hw
  have mem {i k} (hi : i ∈ aleph1In N) (hk : k ∈ ZFSet.omega.{u}) :
      ZFSet.pair i k ∈ T ↔ k ∈ apply A i := by
    unfold T
    rw [Filling.pair_mem_pairSep, and_iff_right hi, and_iff_right hk]
    exact ⟨fun ⟨_, _, h, h'⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc ht.1) h).symm ▸ h',
      fun h ↦ ⟨_, apply_mem_codomain ht.1 hi, pair_apply_mem (isFunction_of_isFunc ht.1)
        ((dom_eq_of_isFunc ht.1).symm ▸ hi), h⟩⟩
  let B := ZFSet.pairSep (fun i k ↦ ZFSet.pair (insert i i) k ∈ T ∧ ZFSet.pair i k ∉ T)
    (aleph1In N) ZFSet.omega
  have hb : B ∈ N := pairSep_mem (by zfdef) hO hw
  have succ := (isLimitOrdinal_aleph1In (M := N)).2.2
  refine ⟨B, hb, T, hm, fun _ _ h ↦ (Filling.pair_mem_pairSep.mp h).1, ?_, ?_, ?_, ?_⟩
  · intro i hi m hm
    by_contra h
    refine (ht.2.2 i hi _ (succ i hi) (ZFSet.mem_insert _ _)).2 ⟨m, hm, fun k hk hmk ↦ ?_⟩
    have hkw := (ht.2.1 _ (succ i hi)).1 hk
    exact by_contra fun hn ↦ h ⟨k, hkw, hmk, Filling.pair_mem_pairSep.mpr
      ⟨hi, hkw, (mem (succ i hi) hkw).mpr hk, fun h' ↦ hn ((mem hi hkw).mp h')⟩⟩
  · intro i k h
    obtain ⟨hi, hk, -, hn⟩ := Filling.pair_mem_pairSep.mp h
    exact fun h ↦ hn ((mem hi hk).mpr h)
  · exact fun _ hi _ hk ↦ mem hi hk
  intro i hi j hj hij ho
  have sub : insert i i ⊆ j := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h
    · exact hij
    exact (isOrdinal_aleph1In.mem hj).isTransitive _ hij h
  have le : AlmostSubset (apply A (insert i i)) (apply A j) := by
    rcases (isOrdinal_aleph1In.mem (succ i hi)).mem_trichotomous (isOrdinal_aleph1In.mem hj)
      with h | h | h
    · exact (ht.2.2 _ (succ i hi) _ hj h).1
    · exact h ▸ ⟨_, ZFSet.omega_zero, fun _ h _ ↦ h⟩
    exact (ZFSet.mem_irrefl _ (sub h)).elim
  obtain ⟨m, hm, hu⟩ := le
  obtain ⟨k, hk, hmk, hb, hn⟩ := ho m hm
  exact hn ((mem hj hk).mpr (hu k ((mem (succ i hi) hk).mp
    (Filling.pair_mem_pairSep.mp hb).2.2.1) hmk))


/-- The range of the generic branch works as the trace. -/
theorem create (hG : IsGeneric P G) (hc : IsCopy (blocks N P.P B) P.le P.P e)
    (he : e ∈ N) (hB : B ∈ N) (hT : T ∈ N) (hP : P.P = aleph2In N)
    (hb : ∀ i k, ZFSet.pair i k ∈ B → i ∈ aleph1In N)
    (ho : ∀ i ∈ aleph1In N, Often fun k ↦ ZFSet.pair i k ∈ B)
    (hx : ∀ i k, ZFSet.pair i k ∈ B → k ∉ apply A i)
    (ht : ∀ i ∈ aleph1In N, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ T ↔ k ∈ apply A i)
    (ha : Traces (aleph1In N) B T)
    [TransitiveModel (genericExtension N P.P G)]
    (h1 : aleph1In (genericExtension N P.P G) = aleph1In N) :
    Wide (blocks N P.P B) e G ∧ Maximal (genericExtension N P.P G) A := by
  let F := blocks N P.P B
  let H := genericSet P G
  let C := values F e H
  have hF : F ∈ N := blocks_mem P.P_mem hB
  have hs := subset_genericExtension P hG.one_mem
  have hH : H ∈ genericExtension N P.P G := genericSet_mem_genericExtension _ hG.toIsFilter
  have hC : C ∈ genericExtension N P.P G := values_mem (hs hF) (hs he) hH
  have eq {q} : q ∈ H ↔ q ∈ G := mem_genericSet hG.subset
  have hv (i) (hi : i ∈ aleph1In N) :
      Often fun k ↦ k ∈ C ∧ ZFSet.pair i k ∈ B := by
    have hi' : i ∈ P.P := hP.symm ▸
      (isOrdinal_aleph2In (M := N)).isTransitive _ aleph1In_mem_aleph2In hi
    exact often_values hc hB P.P_mem he (trans P.P_mem hi') (fun D hD hd ↦ by
      obtain ⟨p, hp, h⟩ := hG.meets_dense D hD fun p hp ↦ by
        obtain ⟨q, hq, -, hl⟩ := hd p hp
        exact ⟨q, hq, hl⟩
      exact ⟨p, eq.mpr hp, h⟩) (ho i hi) hi'
  constructor
  · intro j hj
    obtain ⟨k, -, hjk, hk, -⟩ := hv _ (omega_subset_aleph1In ZFSet.omega_zero) j hj
    obtain ⟨-, q, hq, t, ht, φ, hφ, he, hk⟩ := ZFSet.mem_sep.mp hk
    exact ⟨q, eq.mp hq, t, ht, φ, hφ, he, k, hk, hjk⟩
  unfold Maximal
  rw [h1]
  refine ⟨C, (mem_powersetIn omega_mem).mpr ⟨hC, ZFSet.sep_subset⟩,
    fun i hi ↦ (hv i hi).mono fun k _ h ↦ ⟨h.1, hx i k h.2⟩, ?_⟩
  intro x hx ho
  obtain ⟨hx, hsx⟩ := (mem_powersetIn hC).mp hx
  obtain ⟨Y, hy⟩ := table hG omega_mem hx
  let Γ := ZFSet.pairSep (fun j q ↦ ZFSet.pair q j ∈ Y ∧ Occurs F e q j) ZFSet.omega P.P
  have hm : Γ ∈ N := pairSep_mem ((((PureDelta0.pair_mem 1 0 2).and (PureDelta0.bex 3
    (PureDelta0.bex 5 ((code 3 1 0 7).and (PureDelta0.mem_ran 2 1))))).toDefinable2
      (M := N) [Y, FS, F, e] (by simp [hy.mem, FS_mem, hF, he])).of_iff fun _ _ ↦ Iff.rfl)
        omega_mem P.P_mem
  have eval (j) (hj : j ∈ ZFSet.omega.{u}) : j ∈ x ↔ ∃ q ∈ G, ZFSet.pair j q ∈ Γ := by
    constructor
    · intro hjx
      obtain ⟨p, hp, hpy⟩ := (hy.eval j hj).mp hjx
      obtain ⟨-, q, hq, hq'⟩ := ZFSet.mem_sep.mp (hsx hjx)
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp (eq.mp hq)
      exact ⟨r, hr, Filling.pair_mem_pairSep.mpr ⟨hj, hG.subset hr, hy.down p r j hrp hpy,
        occurs_mono hc hrq hq'⟩⟩
    rintro ⟨r, hr, hrj⟩
    exact (hy.eval j hj).mpr ⟨r, hr, (Filling.pair_mem_pairSep.mp hrj).2.2.1⟩
  obtain ⟨ξ, hξ, h⟩ := hit hG hb hc he hB hT hm Filling.pairSep_subset
    (ho.mono fun j hj ↦ (eval j hj).mp)
    (.inr ⟨ha, fun _ _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩)
  have hη := isLimitOrdinal_aleph1In.2.2 ξ hξ
  exact ⟨_, hη, (h _ hη (ZFSet.mem_insert _ _)).mono fun j hj h ↦
    ⟨(eval j hj).mpr h.2, (ht _ hη j hj).mp h.1⟩⟩

end Crossing

end TopologyByExample.Forcing.Dow
