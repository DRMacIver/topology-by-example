/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerPoints.Avoidance
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Preserved selectors refute Martin's axiom

A set meeting every row has only countably many finite modifications.
If a partial selector meets all these modifications that meet every row,
then it must meet the original set infinitely often. In fact, deleting
any finite initial segment only affects finitely many rows. One can
repair each affected row by adding a point outside the selector.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerPoints

open TransitiveModel RowHitting PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e Γ t H j : ZFSet.{u}}

private theorem exists_modifications (ht : t ∈ V) (hsub : t ⊆ ZFSet.omega) :
    ∃ K ∈ V, IsCountableIn V K ∧ ∀ j ∈ ZFSet.omega, ∀ D ∈ finSubsetsIn V ZFSet.omega,
      (t \ j) ∪ D ∈ K := by
  have hw := omega_mem (M := V)
  have hf := finSubsetsIn_mem hw
  let I := ZFSet.prod ZFSet.omega (finSubsetsIn V ZFSet.omega)
  let R (W c : ZFSet.{u}) := ∃ j ∈ ZFSet.omega, ∃ D ∈ finSubsetsIn V ZFSet.omega,
    c = ZFSet.pair j D ∧ ∀ i ∈ ZFSet.omega, i ∈ W ↔ (i ∈ t ∧ i ∉ j) ∨ i ∈ D
  have hI : I ∈ V := prod_mem hw hf
  have hR : Definable2 V R := by unfold R; zfdef
  let K := ZFSet.sep (fun W ↦ ∃ c ∈ I, R W c) (powersetIn V ZFSet.omega)
  have hK : K ∈ V := sep_mem_of_definable (by zfdef [hR]) (powersetIn_mem hw)
  refine ⟨K, hK, SouslinPair.countable_of_relation hK hI (isCountableIn_prod hw hf
    isCountableIn_omega isCountableIn_finSubsetsIn_omega) hR
      (fun _ h ↦ (ZFSet.mem_sep.mp h).2) ?_, ?_⟩
  · rintro W hW U hU _ _ ⟨j, -, D, -, rfl, h⟩ ⟨k, -, B, -, heq, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have hw' := ((mem_powersetIn hw).mp (ZFSet.mem_sep.mp hW).1).2
    have hu' := ((mem_powersetIn hw).mp (ZFSet.mem_sep.mp hU).1).2
    exact ZFSet.ext fun i ↦ ⟨fun hi ↦ (h' i (hw' hi)).mpr ((h i (hw' hi)).mp hi),
      fun hi ↦ (h i (hu' hi)).mpr ((h' i (hu' hi)).mp hi)⟩
  · intro j hj D hD
    refine ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hw).mpr ⟨union_mem (sdiff_mem ht (trans hw hj)) (trans hf hD), ?_⟩,
        _, ZFSet.pair_mem_prod.mpr ⟨hj, hD⟩, j, hj, D, hD, rfl, fun i _ ↦
          ZFSet.mem_union.trans (or_congr ZFSet.mem_sdiff Iff.rfl)⟩
    exact fun _ h ↦ (ZFSet.mem_union.mp h).elim
      (fun h ↦ hsub (ZFSet.mem_sdiff.mp h).1) (fun h ↦ subset_of_mem_finSubsetsIn hw hD h)

private theorem repair (V : Set ZFSet.{u}) [TransitiveModel V]
    (h : Rows e) (hs : Sparse e H) (ht : MeetsSet e t) (hj : j ∈ ZFSet.omega) :
    ∃ D ∈ finSubsetsIn V ZFSet.omega, (∀ i ∈ D, i ∉ H) ∧ MeetsSet e ((t \ j) ∪ D) := by
  let B := {m | m ∈ ZFSet.omega ∧ ∃ i ∈ j, i ∈ row e m}
  have hb : B.Finite := by
    choose! i hi hi' using show ∀ m ∈ B, ∃ i ∈ j, i ∈ row e m from fun _ hm ↦ hm.2
    exact Set.Finite.of_injOn (f := i) hi
      (fun m hm n hn he ↦ h.disjoint m n _ (hi' m hm) (he ▸ hi' n hn)) (finite_of_mem_omega hj)
  have hmiss (m) (hm : m ∈ B) : ∃ i ∈ row e m, i ∉ H := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm.1
    obtain ⟨i, hi, hH⟩ := h.missing (k := k) (F := {H}) (fun _ h ↦
      ZFSet.mem_singleton.mp h ▸ hs) (by
        have ht : {x | x ∈ ({H} : ZFSet.{u})} = {H} := Set.ext fun _ ↦ ZFSet.mem_singleton
        change {x | x ∈ ({H} : ZFSet.{u})}.encard < _
        rw [ht, Set.encard_singleton]
        exact_mod_cast (show 1 < k + 2 by omega))
    exact ⟨i, hi, hH H (ZFSet.mem_singleton.mpr rfl)⟩
  choose! i hi hn using hmiss
  obtain ⟨D, hD, hd⟩ := exists_mem_finSubsetsIn (omega_mem (M := V)) (hb.image i) (by
    rintro _ ⟨m, hm, rfl⟩
    exact (hi m hm).1)
  refine ⟨D, hD, ?_, fun _ h ↦ (ZFSet.mem_union.mp h).elim
    (fun h ↦ ht.1 (ZFSet.mem_sdiff.mp h).1) (fun h ↦ subset_of_mem_finSubsetsIn omega_mem hD h),
      fun m hm ↦ ?_⟩
  · intro x hx
    obtain ⟨m, hm, rfl⟩ := (hd x).mp hx
    exact hn m hm
  obtain ⟨a, ha, hma⟩ := ht.2 m hm
  by_cases haj : a ∈ j
  · have hm' : m ∈ B := ⟨hm, a, haj, ht.1 ha, hma⟩
    exact ⟨_, ZFSet.mem_union.mpr (.inr ((hd _).mpr ⟨m, hm', rfl⟩)), (hi m hm').2⟩
  exact ⟨a, ZFSet.mem_union.mpr (.inl (ZFSet.mem_sdiff.mpr ⟨ha, haj⟩)), hma⟩

/-- A small family of partial selectors catching the rows refutes Martin's axiom. -/
theorem Rows.not_martin (h : Rows e) (he : e ∈ V) (hΓ : Γ ∈ V)
    (hs : ∀ H ∈ Γ, Sparse e H) (ht : ∀ H ∈ Γ, ∀ j ∈ ZFSet.omega, H \ j ∈ Γ)
    (hi : HasInjectionIn V Γ (aleph1In V)) (hc : CatchesRows V ZFSet.omega e Γ) :
    ¬ MartinAxiomAleph1In V := by
  intro hma
  obtain ⟨t, htv, ht', hav⟩ := h.exists_avoiding he hΓ hs ht hi hma
  obtain ⟨K, hK, hk, hmod⟩ := exists_modifications htv ht'.1
  obtain ⟨H, hH, hhit⟩ := hc.countable he h.nonempty hK hk
  obtain ⟨j, hj, hjH⟩ := hav H hH
  obtain ⟨D, hD, hDH, hm⟩ := repair V h (hs H hH) ht' hj
  obtain ⟨i, hi, hiH⟩ := hhit _ (hmod j hj D hD) hm
  rcases ZFSet.mem_union.mp hi with hit | hiD
  · obtain ⟨hit, hij⟩ := ZFSet.mem_sdiff.mp hit
    exact hij (hjH i hiH hit)
  exact hDH i hiD hiH

end TopologyByExample.Forcing.TowerPoints
