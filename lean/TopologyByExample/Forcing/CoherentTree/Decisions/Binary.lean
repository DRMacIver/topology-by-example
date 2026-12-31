/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Decisions.Levels

/-!
# A normal binary Souslin tree of decisions

The records with uncountable fibres give a normal binary Souslin tree, splitting at
each successor level. This construction will also transfer cofinal branches back to
chains in the original order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree.SouslinOrder

open TransitiveModel SouslinPair

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X D B r t s α β b : ZFSet.{u}}

theorem mem_tree (ht : t ∈ decisionTree V X D B) :
    t ∈ V ∧ dom t ∈ aleph1In V ∧ Bin (dom t) t := by
  obtain ⟨hv, _, hα, hf⟩ := mem_binSeqsIn.mp (ZFSet.mem_sep.mp ht).1
  exact ⟨hv, hf.dom_eq.symm ▸ hα, hf.dom_eq.symm ▸ hf⟩

theorem realized (ht : t ∈ decisionTree V X D B) : ∃ x, x ∈ fibre X D B t := by
  obtain ⟨_, hx, -, h⟩ := (ZFSet.mem_sep.mp ht).2 _ (empty_mem V) isCountableIn_empty
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hx, h⟩⟩

theorem cut_tree (ht : t ∈ decisionTree V X D B) (hβ : β ∈ dom t) :
    restrictBin t β ∈ decisionTree V X D B := by
  obtain ⟨hv, hd, hf⟩ := mem_tree ht
  have hβ' := isOrdinal_aleph1In.mem_trans hβ hd
  have hg := restrictBin_isFunc ((isOrdinal_aleph1In.mem hd).isTransitive _ hβ) hf
  refine ZFSet.mem_sep.mpr ⟨mem_binSeqsIn.mpr
    ⟨restrictBin_mem hv (trans aleph1In_mem hβ'), _, hβ', hg⟩, fun C hc hs ↦ ?_⟩
  obtain ⟨x, hx, hn, ha⟩ := (ZFSet.mem_sep.mp ht).2 C hc hs
  have he : x ∈ fibre X D B t := ZFSet.mem_sep.mpr ⟨hx, ha⟩
  exact ⟨_, hx, hn, (ZFSet.mem_sep.mp (fibre_anti hg hf (restrictBin_subset _ _) he)).2⟩

namespace History

variable (H : History V X D r B)
include H

/-- Both possible answers leave uncountably many points. -/
theorem successor (ht : t ∈ decisionTree V X D B) (hb : b ∈ zfNat 2) :
    insert (ZFSet.pair (dom t) b) t ∈ decisionTree V X D B := by
  obtain ⟨hv, hd, hf⟩ := mem_tree ht
  let s := insert (ZFSet.pair (dom t) b) t
  have hs : Bin (insert (dom t) (dom t)) s :=
    insert_bin_isFunc (isOrdinal_aleph1In.mem hd) hf hb
  have hv' := insert_mem (pair_mem (trans aleph1In_mem hd) (trans (zfNat_mem 2) hb)) hv
  refine ZFSet.mem_sep.mpr ⟨mem_binSeqsIn.mpr ⟨hv', _, succ_mem_aleph1 hd, hs⟩, fun C hc hcc ↦ ?_⟩
  obtain ⟨-, h₁, h₀⟩ := H.split _ (H.fibre_pow hv)
    ((H.many_fibre hv).mp (ZFSet.mem_sep.mp ht).2)
  have he : ∃ x ∈ fibre X D B t, x ∉ C ∧ Answer D (apply r (fibre X D B t)) x b := by
    rcases mem_zfNat_two_iff.mp hb with rfl | rfl
    · obtain ⟨x, hx, hn, ha⟩ := h₀ C hc hcc
      exact ⟨_, hx, hn, .inl ⟨rfl, ha⟩⟩
    obtain ⟨x, hx, hn, ha⟩ := h₁ C hc hcc
    exact ⟨_, hx, hn, .inr ⟨rfl, ha⟩⟩
  obtain ⟨x, hx, hn, ha⟩ := he
  refine ⟨x, (ZFSet.mem_sep.mp hx).1, hn, fun i hi ↦ ?_⟩
  change Answer D _ _ (apply s _)
  rcases ZFSet.mem_insert_iff.mp (show i ∈ insert (dom t) (dom t) from hs.dom_eq ▸ hi)
    with rfl | hi
  · rwa [H.same _ hd _ hf x hx, apply_eq_of_mem (isFunction_of_isFunc hs) (ZFSet.mem_insert _ _)]
  rw [apply_eq_of_mem (isFunction_of_isFunc hs)
    (ZFSet.mem_insert_of_mem _ (pair_apply_mem_of_isFunc hf hi))]
  exact (ZFSet.mem_sep.mp hx).2 _ hi

/-- The uncountably realized decision records form a normal binary Souslin tree. -/
theorem souslin : IsBinarySouslinTreeIn V (decisionTree V X D B) := by
  refine ⟨fun t ht ↦ ⟨_, (mem_tree ht).2⟩, ?_, fun _ ht _ hi ↦ cut_tree ht hi,
    fun _ ht _ hb ↦ H.successor ht hb, fun t ht β hβ hle ↦ ?_, fun A ha hs hh ↦
      H.countable_antichain ha (fun _ he ↦ (ZFSet.mem_sep.mp (hs he)).1)
        (fun _ he ↦ realized (hs he)) hh⟩
  · have hz : (∅ : ZFSet.{u}) ∈ decisionTree V X D B := by
      have he : Bin ∅ (∅ : ZFSet.{u}) :=
        ⟨ZFSet.empty_subset _, fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
      refine ZFSet.mem_sep.mpr ⟨mem_binSeqsIn.mpr
        ⟨empty_mem V, _, omega_subset_aleph1In ZFSet.omega_zero, he⟩, fun C hc hcc ↦ ?_⟩
      by_contra hn
      refine H.large (isCountableIn_of_subset H.points hc (fun x hx ↦ ?_) hcc)
      exact by_contra fun hh ↦ hn ⟨_, hx, hh, fun _ hi ↦
        (ZFSet.notMem_empty _ (show _ ∈ (∅ : ZFSet.{u}) from dom_empty ▸ hi)).elim⟩
    exact fun e ↦ ZFSet.notMem_empty _ (e ▸ hz)
  obtain ⟨x, hx, s, hs, he, hx'⟩ := H.reaches ht hβ
  obtain ⟨-, hd, hf⟩ := mem_tree ht
  exact ⟨_, hs, he, H.comparable hd hf (mem_tree hs).2.2 (he.symm ▸ hle) hx hx' (fun h ↦ h.1 rfl)⟩

end History

end TopologyByExample.Forcing.CoherentTree.SouslinOrder
