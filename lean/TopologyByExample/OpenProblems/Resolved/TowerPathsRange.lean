/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsRows
import all TopologyByExample.OpenProblems.Resolved.TowerPathsDiagonal
import all TopologyByExample.OpenProblems.Resolved.RadialTraces.Step
import all TopologyByExample.Forcing.HechlerQSet.Separate
import all TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# Avoidance and maximality for the same set of walk codes

Retain the exact range in the creation argument. The constant forbidden
assignment for a sparse set shows that only finitely many codes violate
any given ground test.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace Crossing

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset N} {G : Set ZFSet.{u}}
  {B e A T : ZFSet.{u}}

/-- The actual generic range passes each ground test passed almost everywhere
on each growth set. -/
private theorem test (hG : IsGeneric P G) (hc : IsCopy (blocks N P.P B) P.le P.P e)
    (he : e ∈ N) (hB : B ∈ N) {Q : ZFSet.{u} → Prop} (hd : Definable1 N Q)
    (h : ∀ i ∈ P.P, ¬ Often fun k ↦ ZFSet.pair i k ∈ B ∧ ¬ Q k) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ values (blocks N P.P B) e (genericSet P G),
      b ∈ k → Q k := by
  let φ := ZFSet.prod FS (ZFSet.sep (fun k ↦ ¬ Q k) ZFSet.omega)
  have hφ : φ ∈ blocks N P.P B := by
    have hdn : Definable1 N (fun k ↦ ¬ Q k) := hd.not
    refine mem_blocks.mpr ⟨prod_mem FS_mem (sep_mem_of_definable hdn omega_mem), ?_,
      fun _ _ i hi ho ↦ h i hi (ho.mono fun k _ h ↦
        ⟨h.1, (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp h.2).2).2⟩)⟩
    intro z hz
    obtain ⟨s, hs, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs, (ZFSet.mem_sep.mp hk).1⟩
  obtain ⟨p, hp, s, hs, ψ, hψ, hpe, hh⟩ := meet hG hc he P.P_mem hB hφ
  obtain ⟨b, hb, hu⟩ := exists_bound_ran hs
  refine ⟨b, hb, fun k hk hbk ↦ ?_⟩
  obtain ⟨hk, q, hq, t, ht, χ, hχ, hqe, hkt⟩ := ZFSet.mem_sep.mp hk
  obtain ⟨r, hr, _, _, h₁, h₂⟩ := common hG hc hp hs hψ hpe
    ((mem_genericSet hG.subset).mp hq) ht hχ hqe
  obtain ⟨a, ha⟩ := mem_ran.mp hkt
  obtain ⟨u, hu, hsu, hur⟩ := (value_cases hs hr h₁.1 (mem_ran.mpr ⟨a, h₂.1 ha⟩)).resolve_left
    (fun h ↦ ZFSet.mem_asymm hbk (hu k h))
  exact by_contra fun hn ↦ h₁.2.2 u hu k hk hsu hur
    (hh (ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_sep.mpr ⟨hk, hn⟩⟩))

/-- The range is maximal and eventually passes every ground test which is
cofinite in each growth set. -/
theorem create_range (hG : IsGeneric P G) (hc : IsCopy (blocks N P.P B) P.le P.P e)
    (he : e ∈ N) (hB : B ∈ N) (hT : T ∈ N) (hP : P.P = aleph2In N)
    (hb : ∀ i k, ZFSet.pair i k ∈ B → i ∈ aleph1In N)
    (ho : ∀ i ∈ aleph1In N, Often fun k ↦ ZFSet.pair i k ∈ B)
    (hx : ∀ i k, k ∈ ZFSet.omega.{u} → ZFSet.pair i k ∈ B → k ∉ apply A i)
    (ht : ∀ i ∈ aleph1In N, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ T ↔ k ∈ apply A i)
    (ha : Traces (aleph1In N) B T)
    [TransitiveModel (genericExtension N P.P G)] :
    Wide (blocks N P.P B) e G ∧ ∃ C ∈ genericExtension N P.P G,
      C ⊆ ZFSet.omega ∧ (∀ i ∈ aleph1In N, Often fun k ↦ k ∈ C ∧ k ∉ apply A i) ∧
      (∀ x ∈ genericExtension N P.P G, x ⊆ C → Often (· ∈ x) → ∃ i ∈ aleph1In N,
        Often fun k ↦ k ∈ x ∧ k ∈ apply A i) ∧
      ∀ Q : ZFSet.{u} → Prop, Definable1 N Q →
        (∀ i ∈ P.P, ¬ Often fun k ↦ ZFSet.pair i k ∈ B ∧ ¬ Q k) →
        ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ C, b ∈ k → Q k := by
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
  refine ⟨C, hC, ZFSet.sep_subset, fun i hi ↦ (hv i hi).mono fun k hk h ↦
    ⟨h.1, hx i k hk h.2⟩, ?_, fun _ hd h ↦ test hG hc he hB hd h⟩
  intro x hx hsx ho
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
