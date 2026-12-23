/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# A list of neighbourhoods meeting all late neighbourhoods

For a dense system of neighbourhoods and a countable ordinal `δ` there is a list of countably many
neighbourhoods of points from `δ` on such that every neighbourhood of a sufficiently late point
contains one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T δ : ZFSet.{u}}

/-- There is a sequence of pairs of a point from `δ` on and a natural number such that every
neighbourhood of a point after `β` contains the neighbourhood given by one of these pairs. -/
theorem IsDenseSystemIn.exists_list (h : IsDenseSystemIn V T) (hT : T ∈ V)
    (hδ : δ ∈ aleph1In V) : ∃ e ∈ V, ∃ x : ℕ → ZFSet.{u}, ∃ m : ℕ → ℕ,
      (∀ j, x j ∈ aleph1In V ∧ x j ∉ δ) ∧
      (∀ j z, ZFSet.pair (zfNat j) z ∈ e ↔ z = ZFSet.pair (x j) (zfNat (m j))) ∧
      ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u},
        ∃ j, ∀ v, Nb T (x j) (zfNat (m j)) v → Nb T a n v := by
  have hW := aleph1In_mem (M := V)
  have hWo := isOrdinal_aleph1In (M := V)
  have hδM : δ ∈ V := trans hW hδ
  have hnot {x y : ZFSet.{u}} (hx : x ∈ aleph1In V) (hy : y ∈ aleph1In V)
      (hxy : x ∉ y) : y ⊆ x := by
    rcases (hWo.mem hx).mem_trichotomous (hWo.mem hy) with h' | rfl | h'
    exacts [(hxy h').elim, subset_rfl, (hWo.mem hx).isTransitive _ h']
  let Y := ZFSet.sep (fun x ↦ x ∉ δ) (aleph1In V)
  have hY : Y ∈ V := sep_mem_of_definable (by zfdef) hW
  obtain ⟨β', hβ', hcl⟩ := h.exists_height hT hY ZFSet.sep_subset
    (not_isCountableIn_of_unbounded hY ZFSet.sep_subset fun b hb ↦ by
      have hs {c : ZFSet.{u}} (hc : c ∈ aleph1In V) : insert c c ∈ aleph1In V :=
        isLimitOrdinal_aleph1In.2.2 c hc
      rcases (hWo.mem hb).mem_trichotomous (hWo.mem hδ) with h' | h' | h'
      · exact ⟨δ, ZFSet.mem_sep.mpr ⟨hδ, ZFSet.mem_irrefl _⟩, h'⟩
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hs hb, fun hc ↦ ZFSet.mem_asymm hc
          (h' ▸ ZFSet.mem_insert _ _)⟩, ZFSet.mem_insert _ _⟩
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hs hb, fun hc ↦ ZFSet.mem_asymm hc
          (ZFSet.mem_insert_of_mem _ h')⟩, ZFSet.mem_insert _ _⟩)
  have hβM : β' ∈ V := trans hW hβ'
  let I := ZFSet.sep (fun z ↦ ∃ x ∈ β', ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair x n ∧ x ∉ δ)
    (ZFSet.prod β' ZFSet.omega)
  have hIp : ZFSet.prod β' ZFSet.omega.{u} ∈ V := prod_mem hβM omega_mem
  have hI : I ∈ V := sep_mem_of_definable (by zfdef) hIp
  have hIi {x n : ZFSet.{u}} (hx : x ∈ β') (hn : n ∈ ZFSet.omega) (hxδ : x ∉ δ) :
      ZFSet.pair x n ∈ I :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, x, hx, n, hn, rfl, hxδ⟩
  obtain ⟨z₀, hz₀⟩ : ∃ z, z ∈ I := by
    obtain ⟨b, hb, hbβ, -⟩ := hcl β' hβ' (ZFSet.mem_irrefl _) _ (zfNat_mem_omega 0)
    exact ⟨_, hIi hbβ (zfNat_mem_omega 0) (ZFSet.mem_sep.mp hb).2⟩
  have hIc : IsCountableIn V I := isCountableIn_of_subset hI hIp ZFSet.sep_subset
    (isCountableIn_prod hβM omega_mem (isCountableIn_of_mem_aleph1In hβ') isCountableIn_omega)
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hI omega_mem hz₀ hIc
  have hff := isFunction_of_isFunc hef
  have hval (j : ℕ) : ∃ x ∈ aleph1In V, x ∉ δ ∧ ∃ m : ℕ,
      apply e (zfNat j) = ZFSet.pair x (zfNat m) := by
    obtain ⟨-, x, hx, n, hn, hz, hxδ⟩ := ZFSet.mem_sep.mp
      (apply_mem_codomain hef (zfNat_mem_omega j))
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨x, hWo.isTransitive.mem_trans hx hβ', hxδ, m, hz⟩
  choose x hx hxδ m hxm using hval
  refine ⟨e, he, x, m, fun j ↦ ⟨hx j, hxδ j⟩, fun j z ↦ ⟨fun hz ↦ ?_, ?_⟩, β', hβ',
    fun a ha hβa n hn ↦ ?_⟩
  · exact (apply_eq_of_mem hff hz).symm.trans (hxm j)
  · rintro rfl
    exact hxm j ▸ pair_apply_mem hff ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega j)
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨y, hyY, hy, hay⟩ := hcl a ha (fun h ↦ ZFSet.mem_asymm h hβa) _ hn
    obtain ⟨k, hsub⟩ := h.exists_nb_subset hay
    obtain ⟨j, hj, hjy⟩ := hes _ (hIi hy (zfNat_mem_omega k) (ZFSet.mem_sep.mp hyY).2)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp ((hxm j).symm.trans (apply_eq_of_mem hff hjy))
    exact ⟨j, h1 ▸ h2 ▸ hsub⟩

end TopologyByExample.Forcing.SubOstaszewski
