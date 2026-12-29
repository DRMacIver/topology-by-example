/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Compat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.Preservation.PartialFunctions
import TopologyByExample.Forcing.Cardinals.CountablePowers

/-!
# The matrix forcing has the second uncountable chain condition

An antichain projects injectively onto the set of its bit graphs. Group
these by their countable sets of active rows. Within a class every two
graphs disagree on a common argument, and CH bounds both the size and
the number of the classes by the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B F' B' L r x p q : ZFSet.{u}} {hy : Y ∈ V}

variable {A S : ZFSet.{u}}

/-- An internal relation recording exactly the active rows of a graph. -/
def Rows (S F : ZFSet.{u}) : Prop :=
  (∀ a ∈ F, fst (fst a) ∈ S) ∧ ∀ r ∈ S, Active F r

theorem Rows.iff_active (h : Rows S F) : r ∈ S ↔ Active F r :=
  ⟨h.2 r, fun ⟨a, ha, he⟩ ↦ he ▸ h.1 a ha⟩

theorem definable_rows : Definable2 V Rows := by
  unfold Rows Active
  zfdef [definable_fst (V := V)] <;> exact fun _ h ↦ fst_mem h

theorem good_dom (ha : (order hy).IsAntichain A) (hf : F ∈ dom A) :
    ∃ B, ZFSet.pair F B ∈ A ∧ Good V Y F B := by
  obtain ⟨B, hb⟩ := mem_dom.mp hf
  exact ⟨B, hb, (pair_mem_conditions hy).mp (ha.1 hb)⟩

theorem projection (hm : A ∈ V) (ha : (order hy).IsAntichain A) :
    HasInjectionIn V A (dom A) := by
  refine hasInjectionIn_of_selector (P := fun p F ↦ F = fst p) hm (dom_mem hm)
    (by zfdef [definable_fst (V := V)]) (fun p hp ↦ ⟨fst p,
      mem_dom.mpr ⟨snd p, by rw [pair_eq (ha.1 hp)]; exact hp⟩, rfl⟩) ?_
  rintro p hp q hq _ _ rfl he
  by_contra hne
  apply ha.2 p hp q hq hne
  apply compat (ha.1 hp) (ha.1 hq)
  · rw [he]
    exact fun _ ↦ Iff.rfl
  · rw [he]
    exact (good (ha.1 hq)).fn.2

theorem section_small (hch : CHIn V) (hm : A ∈ V) (ha : (order hy).IsAntichain A)
    (hs : S ∈ V) : HasInjectionIn V (ZFSet.sep (Rows S) (dom A)) (aleph1In V) := by
  have hc : ZFSet.sep (Rows S) (dom A) ∈ V := by
    refine sep_mem_of_definable ?_ (dom_mem hm)
    zfdef [definable_rows (V := V)]
  have hg (F) (hf : F ∈ ZFSet.sep (Rows S) (dom A)) := good_dom ha (ZFSet.mem_sep.mp hf).1
  have ht : HasInjectionIn V (zfNat 2) (aleph1In V) :=
    hasInjectionIn_of_subset two_mem
      ((isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)).trans omega_subset_aleph1In)
  refine hasInjectionIn_of_disagree omega_mem isCardinalIn_omega subset_rfl hch hc
    two_mem ht (fun F hf ↦ (hg F hf).choose_spec.2.fn) (fun F hf ↦ (hg F hf).choose_spec.2.fc)
    (fun F hf b hb ↦ ?_) (fun F hf G hg' hne ↦ ?_)
  · obtain ⟨x, hx⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp ((hg F hf).choose_spec.2.sub hx)).2
  · obtain ⟨B, hp, -⟩ := hg F hf
    obtain ⟨C, hq, -⟩ := hg G hg'
    by_contra! h
    apply ha.2 _ hp _ hq (fun h ↦ hne (ZFSet.pair_inj.mp h).1)
    apply compat (ha.1 hp) (ha.1 hq)
    · rw [fst_pair, fst_pair]
      intro r
      exact (Rows.iff_active (ZFSet.mem_sep.mp hf).2).symm.trans
        (Rows.iff_active (ZFSet.mem_sep.mp hg').2)
    · rw [fst_pair, fst_pair]
      exact h

theorem cc (hy : Y ∈ V) (hch : CHIn V) : HasAleph2CC V (order hy) := by
  intro A hm ha
  have hS := cntSubsetsIn_mem (aleph1In_mem (M := V))
  refine hasInjectionIn_trans hm (dom_mem hm) aleph1In_mem (projection hm ha)
    (hasInjectionIn_of_cover aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      (dom_mem hm) hS (oca_ch_cntSubsets_aleph1_inj hch) definable_rows
      (fun F hf ↦ ?_) fun S hs ↦ section_small hch hm ha (trans hS hs))
  obtain ⟨B, -, h⟩ := good_dom ha hf
  exact ⟨_, h.rows, fun a ha ↦ h.active_iff.mp ⟨a, ha, rfl⟩, fun _ ↦ active_of_dom⟩

end TopologyByExample.Forcing.FinalRows
