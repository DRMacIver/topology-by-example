/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Usable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Unbounded families of finite sets of any size

A full system has limits for the unbounded families whose members are contained in one countable
ordinal or have bounded size. We prove that it has limits for all unbounded families of finite sets.

Let `N` be a countable elementary submodel containing the family. The parts of the members below
the height of `N` are contained in a countable ordinal, so for each late point one of these parts
is in a given neighbourhood. This part is usable. Some members of one size contain it and have
their other elements outside any given finitely many sets of the system, and the sets of these other
elements form a family of bounded size.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T Y : ZFSet.{u}}

/-- **Full systems have limits for all unbounded families of finite sets.** -/
theorem IsFullIn.hasLimits (hf : IsFullIn V T) (h : IsDenseSystemIn V T) (hT : T ∈ V) (hY : Y ∈ V)
    (hYs : Y ⊆ finSets V) (hYu : Unbdd V T Y) : HasLimits V T Y := by
  have hW := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hi := definable_hasInjectionIn (V := V)
  let R := ZFSet.pairSep (fun j G ↦ HasInjectionIn V G j) ZFSet.omega Y
  have hR : R ∈ V := pairSep_mem (by zfdef [hi]) hω hY
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [R, Y, T, codes V, finSets V]
    (by simp [hR, hY, hT, codes_mem, finSets_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hRK, hYK, hTK, hCK, hSK⟩ := hk
  have hδ := hK.height_mem
  have hδV := TransitiveModel.trans hW hδ
  have hωK := hK.omega_mem hTK
  set δ := Model.height V K
  have hfin {G : ZFSet.{u}} (hG : G ∈ Y) := mem_finSets.mp (hYs hG)
  have hcut {G : ZFSet.{u}} (hG : G ∈ Y) : G ∩ δ ∈ finSets V :=
    mem_finSets.mpr ⟨fun x hx ↦ (hfin hG).1 (ZFSet.mem_inter.mp hx).1,
      (hfin hG).2.subset fun x hx ↦ (ZFSet.mem_inter.mp hx).1⟩
  -- the parts below `δ` form a family with limits
  let Y₀ := ZFSet.sep (fun E ↦ ∃ G ∈ Y, ∀ x ∈ aleph1In V, x ∈ E ↔ x ∈ G ∧ x ∈ δ) (finSets V)
  have hY₀ {E : ZFSet.{u}} (hE : E ∈ Y₀) : ∃ G ∈ Y, E = G ∩ δ := by
    obtain ⟨hE, G, hG, h⟩ := ZFSet.mem_sep.mp hE
    refine ⟨G, hG, ZFSet.ext fun x ↦
      ⟨fun hx ↦ ZFSet.mem_inter.mpr ((h x ((mem_finSets.mp hE).1 hx)).mp hx), fun hx ↦ ?_⟩⟩
    have hx := ZFSet.mem_inter.mp hx
    exact (h x ((hfin hG).1 hx.1)).mpr hx
  obtain ⟨β, hβ, hl⟩ := hf Y₀ (sep_mem_of_definable (by zfdef) finSets_mem) ZFSet.sep_subset
    (.inl ⟨δ, hδ, fun E hE x hx ↦ by
      obtain ⟨G, -, rfl⟩ := hY₀ hE
      exact (ZFSet.mem_inter.mp hx).2⟩) fun c hc ↦ by
        obtain ⟨G, hG, hcG⟩ := hYu c hc
        exact ⟨G ∩ δ, ZFSet.mem_sep.mpr ⟨hcut hG, G, hG, fun _ _ ↦ ZFSet.mem_inter⟩,
          fun x hx ↦ hcG x (ZFSet.mem_inter.mp hx).1⟩
  have hWo := isOrdinal_aleph1In (M := V)
  refine ⟨β ∪ δ, union_mem_of_isOrdinal hWo hβ hδ, fun a ha hβa n hn ↦ ?_⟩
  have hat := (hWo.mem ha)
  have hu := hWo.mem (union_mem_of_isOrdinal hWo hβ hδ)
  have hsub {x : ZFSet.{u}} (hx : x ∈ aleph1In V) (h : x ⊆ β ∪ δ) : x ∈ a := by
    rcases (hWo.mem hx).mem_trichotomous hat with h' | h' | h'
    · exact h'
    · exact (ZFSet.mem_irrefl _ (h (h' ▸ hβa : β ∪ δ ∈ x))).elim
    · exact (ZFSet.mem_asymm hβa (h h')).elim
  obtain ⟨E, hE, hEa⟩ := hl a ha (hsub hβ fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) n hn
  obtain ⟨G, hG, rfl⟩ := hY₀ hE
  -- the members of at most the size of `G` form a family of the submodel
  obtain ⟨j, hj⟩ := ENat.ne_top_iff_exists.mp (Set.encard_ne_top_iff.mpr (hfin hG).2)
  have hjV : zfNat.{u} j ∈ V := TransitiveModel.trans hω (zfNat_mem_omega j)
  have hsize {F : ZFSet.{u}} (hF : F ∈ Y) :
      HasInjectionIn V F (zfNat j) ↔ {x | x ∈ F}.encard ≤ j := by
    rw [hasInjectionIn_iff_size (TransitiveModel.trans hY hF) hjV
      (by rw [size_zfNat]; exact ENat.natCast_ne_top j), size_zfNat, size]
  let B := ZFSet.sep (fun F ↦ ZFSet.pair (zfNat j) F ∈ R) Y
  have hBK : B ∈ K := hK.sep hYK (PureDelta0.pair_mem 1 0 2) [zfNat j, R]
    (by simp [hRK, hK.countable_subset hωK isCountableIn_omega (zfNat_mem_omega j)])
    fun _ _ ↦ Iff.rfl
  have hBm {F : ZFSet.{u}} : F ∈ B ↔ F ∈ Y ∧ {x | x ∈ F}.encard ≤ j := by
    refine ZFSet.mem_sep.trans (and_congr_right fun hF ↦ ?_)
    rw [Filling.pair_mem_pairSep, ← hsize hF]
    exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨zfNat_mem_omega j, hF, h⟩⟩
  have hBs : B ⊆ finSets V := fun F hF ↦ hYs (hBm.mp hF).1
  have hu := usable_cut (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hK hTK hBK hCK hBs
    (hBm.mpr ⟨hG, hj.ge⟩)
  have hEK : G ∩ δ ∈ K := hK.finite_mem hTK (mem_finSets.mp (hcut hG)).2 fun x hx ↦
    (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hx).2).1
  obtain ⟨F, hF, -, hFa⟩ := hu.reflect h hf hK hTK hBK hSK hBs (.inr ⟨j, fun F hF ↦ (hBm.mp hF).2⟩)
    hEK hn ha (fun h' ↦ ZFSet.mem_asymm h' (hsub hδ fun x hx ↦ ZFSet.mem_union.mpr (.inr hx))) hEa
  exact ⟨F, (hBm.mp hF).1, hFa⟩

end TopologyByExample.Forcing.SubOstaszewski
