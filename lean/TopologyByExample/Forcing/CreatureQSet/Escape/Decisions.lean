/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Escape.Signs
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# The set of reliable decisions belongs to the submodel

One relation records the possible outcomes for each reading tree, node
and class of promises. Its sections require only parameters from the
submodel, even when the individual promise and hitting set are external.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {p B T Y C X u i Z : ZFSet.{u}} {l n : ℕ}

private def ReliableOn (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V]
    (T Y C X p u B n l i : ZFSet.{u}) : Prop :=
  ∀ a ∈ B, (∀ t ∈ p, l ⊆ dom t → dom t ∈ T → ∀ α ∈ a, ∃ d ∈ lab p t,
    ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y) →
  ∃ L ∈ ZFSet.omega, l ∈ L ∧ ∃ G ∈ powersetIn V (ZFSet.prod D.full ZFSet.omega),
    (∀ t ∈ p, l ⊆ dom t → dom t ∈ L → sectionOf G t ⊆ lab p t ∧
      (∃ d ∈ sectionOf G t, d ∈ ZFSet.omega) ∧ (dom t ∈ T →
      ZFSet.pair (dom t) (ZFSet.pair n (sectionOf G t)) ∈ D.β ∧
      ∀ d ∈ sectionOf G t, ∀ α ∈ a, ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y)) ∧
    ∀ v ∈ p, dom v = L → u ⊆ v →
      (∀ s ∈ p, u ⊆ s → ∀ d ∈ ZFSet.omega, snoc s d ⊆ v → ZFSet.pair s d ∈ G) →
      Reports C X p v i

private theorem reliableOn_iff (hp : D.IsTree p) :
    D.ReliableOn V T Y C X p u B (zfNat n) (zfNat l) i ↔ D.Reliable V T Y C X p u B n l i := by
  refine forall₂_congr fun a _ ↦ imp_congr ?_ ?_
  · refine forall₂_congr fun t ht ↦ ?_
    rw [dom_eq (hp.seq ht), zfNat_subset_iff]
    refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ forall₂_congr fun α _ ↦ ?_
    refine ⟨fun ⟨d, hd, hr⟩ ↦ ?_, fun ⟨d, hd, hr⟩ ↦ ⟨_, hd, hr⟩⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
    exact ⟨d, hd, hr⟩
  rw [exists_mem_omega]
  refine exists_congr fun L ↦ and_congr zfNat_mem_iff
    (exists_congr fun G ↦ and_congr_right fun _ ↦ and_congr ?_ ?_)
  · refine forall₂_congr fun t ht ↦ ?_
    rw [dom_eq (hp.seq ht), zfNat_subset_iff, zfNat_mem_iff, D.mem_β]
    refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ and_congr_right fun hs ↦ ?_
    have hc : sectionOf G t ⊆ zfNat (D.N (lh t)) := fun d hd ↦ by
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp (hs hd)).1
      exact zfNat_mem_iff.mpr (lt_of_lab hp.sub ht (hs hd))
    rw [and_iff_right hc]
    refine and_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
    refine and_congr_right fun _ ↦ ⟨fun h d hd ↦ h _ hd, fun h d hd ↦ ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp (hs hd)).1
    exact h d hd
  · refine forall₂_congr fun v hv ↦ ?_
    rw [dom_eq (hp.seq hv), zfNat_injective.eq_iff]
    refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ imp_congr ?_ Iff.rfl
    refine forall₂_congr fun s hs ↦ imp_congr_right fun _ ↦ ?_
    rw [forall_mem_omega]
    exact forall_congr' fun _ ↦ imp_congr_right fun _ ↦ mem_sectionOf.symm

/-- A single parameter provides the reliable sets for all the trees and
tables in each elementary submodel. -/
theorem exists_reliable_param (D : Params M) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hC : C ∈ V) (hZ : Z ∈ V) :
    ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N → ∀ p ∈ N, p ∈ C → D.IsTree p →
      ∀ X ∈ N, X ⊆ ZFSet.prod C ZFSet.omega → ∀ B ∈ N, B ∈ Z → ∀ u ∈ N, u ∈ p →
      ∀ n l, ZFSet.sep (D.Reliable V T Y C X p u B n l) ZFSet.omega ∈ N := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hβ := hMV D.β_mem
  have hE := hMV D.E_mem
  have hF := hMV D.full_mem
  have hG := powersetIn_mem (prod_mem hF hω)
  let A := powersetIn V (ZFSet.prod C ZFSet.omega)
  have hA : A ∈ V := powersetIn_mem (prod_mem hC hω)
  let K := ZFSet.prod C (ZFSet.prod A (ZFSet.prod Z (ZFSet.prod D.full
    (ZFSet.prod ZFSet.omega ZFSet.omega))))
  have hK : K ∈ V := prod_mem hC (prod_mem hA (prod_mem hZ (prod_mem hF (prod_mem hω hω))))
  let R (x i : ZFSet.{u}) : Prop := ∃ p ∈ C, ∃ X ∈ A, ∃ B ∈ Z, ∃ u ∈ D.full,
    ∃ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, x =
      ZFSet.pair p (ZFSet.pair X (ZFSet.pair B (ZFSet.pair u (ZFSet.pair n l)))) ∧
      D.ReliableOn V T Y C X p u B n l i
  have hR : Definable2 V R := by
    unfold R ReliableOn Reports
    zfdef [definable_snoc]
    all_goals first
      | exact .lab (.var _) (.var _)
      | exact .sectionOf (.var _) (.var _)
      | exact .subtreeAt (.var _) (.var _)
      | exact snoc_mem_model
  refine ⟨_, pairSep_mem hR hK hω, fun θ N hm hπ p hpN hpC hp X hXN hX B hBN hB u huN hu n l ↦ ?_⟩
  have hn := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hπ⟩
  have ho := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hπ⟩
  have hx := hm.pair hpN (hm.pair hXN (hm.pair hBN (hm.pair huN
    (hm.pair (hn (zfNat_mem_omega n)) (hn (zfNat_mem_omega l))))))
  convert hm.section_mem ho hπ hx using 1
  refine ZFSet.ext fun i ↦ ?_
  rw [ZFSet.mem_sep, ZFSet.mem_sep, and_congr_right_iff]
  intro hi
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · have hX' : X ∈ A := (mem_powersetIn (prod_mem hC hω)).mpr ⟨hm.trans hXN, hX⟩
    have hK' := ZFSet.pair_mem_prod.mpr ⟨hpC, ZFSet.pair_mem_prod.mpr ⟨hX',
      ZFSet.pair_mem_prod.mpr ⟨hB, ZFSet.pair_mem_prod.mpr ⟨hp.sub hu,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega.{u} n, zfNat_mem_omega.{u} l⟩⟩⟩⟩⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, hK', _, hi, rfl, _, hpC, _, hX', _, hB, _, hp.sub hu,
      _, zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, (reliableOn_iff hp).mpr h⟩
  · obtain ⟨_, _, _, _, e, _, _, _, _, _, _, _, _, _, _, _, _, e', h⟩ :=
      ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    simp only [ZFSet.pair_inj] at e'
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ := e'
    exact (reliableOn_iff hp).mp h

end TopologyByExample.Forcing.CreatureQSet.Params
