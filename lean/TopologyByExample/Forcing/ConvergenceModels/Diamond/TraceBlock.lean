/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import Mathlib.MeasureTheory.Covering.Besicovitch
import TopologyByExample.Forcing.Cardinals.ClosureOrdinals
import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.DiamondModels.Iteration
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.JointProfiles.Profiles

/-!
# A block of `ω₁` coordinates

After an ordinal `α` below `ω₂` we choose the coordinates `α + δ` for the countable ordinals `δ`.
Their supremum is below `ω₂`, and limit ordinals give limit ordinals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel StageReflect ProperIteration MillerReflect

/-- The function `e` sends the countable ordinals increasingly and continuously to coordinates
which contain `α` and have the supremum `x`. -/
structure Block (V : Set ZFSet.{u}) [TransitiveModel V] (α x e : ZFSet.{u}) : Prop where
  mem : e ∈ V
  func : ZFSet.IsFunc (aleph1In V) x e
  above : ∀ δ d, ZFSet.pair δ d ∈ e → α ⊆ d
  inc : ∀ ξ δ c d, ZFSet.pair ξ c ∈ e → ZFSet.pair δ d ∈ e → ξ ∈ δ → c ∈ d
  cont : ∀ δ d, ZFSet.pair δ d ∈ e → IsLimitOrdinal δ → ∀ z ∈ d,
    ∃ ξ ∈ δ, ∃ c, ZFSet.pair ξ c ∈ e ∧ z ∈ c
  cof : ∀ z ∈ x, ∃ ξ c, ZFSet.pair ξ c ∈ e ∧ z ∈ c
  limit : ∀ δ d, ZFSet.pair δ d ∈ e → IsLimitOrdinal δ → IsLimitOrdinal d

variable {V : Set ZFSet.{u}} [TransitiveModel V] {α : ZFSet.{u}}

private theorem ordAdd_mem_aleph2 (hα : α ∈ aleph2In V) :
    ∀ ξ : ZFSet.{u}, ξ ∈ aleph1In V → ordAdd α ξ ∈ aleph2In V := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have h2 : aleph2In V ∈ V := aleph2In_mem
  have hαV := trans h2 hα
  have hαo := isOrdinal_aleph2In.mem hα
  have hreg : IsRegularCardinalIn V (aleph2In V) :=
    (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).1
  have hd3 := definable3_ordAdd (M := V)
  have hd : Definable2 V fun ξ z ↦ z = ordAdd α ξ :=
    (hd3.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).spec hαV
  intro ξ
  induction ξ using ZFSet.inductionOn with | _ ξ ih
  intro hξ
  have hξo := isOrdinal_aleph1In.mem hξ
  have hξW := isOrdinal_aleph1In.isTransitive ξ hξ
  obtain ⟨β, hβ, h⟩ := regular_bound h2 hreg aleph1In_mem_aleph2In (trans h1 hξ)
    (hasInjectionIn_of_subset (trans h1 hξ) hξW) hd fun x hx ↦ ⟨_, ih x hx (hξW hx), rfl⟩
  have hle : ordAdd α ξ ⊆ α ∪ β := fun z hz ↦ by
    rw [ordAdd_eq_toZFSet hαo hξo] at hz
    obtain ⟨c, hc, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hz
    by_cases hca : c < α.rank
    · refine ZFSet.mem_union.mpr (.inl ?_)
      rw [← hαo.toZFSet_rank_eq]
      exact Ordinal.mem_toZFSet_iff.mpr ⟨c, hca, rfl⟩
    · obtain ⟨d, rfl⟩ := le_iff_exists_add.mp (not_lt.mp hca)
      have hdξ : d.toZFSet ∈ ξ := by
        rw [← hξo.toZFSet_rank_eq]
        exact Ordinal.mem_toZFSet_iff.mpr ⟨d, (add_lt_add_iff_left _).mp hc, rfl⟩
      obtain ⟨_, hy, rfl⟩ := h _ hdξ
      rw [ordAdd_eq_toZFSet hαo (hξo.mem hdξ), Ordinal.rank_toZFSet] at hy
      exact ZFSet.mem_union.mpr (.inr hy)
  have hβo := isOrdinal_aleph2In.mem hβ
  obtain ⟨μ, hμ, hμs⟩ : ∃ μ ∈ aleph2In V, ordAdd α ξ ⊆ μ := by
    rcases ZFSet.IsOrdinal.subset_total hαo hβo with h' | h'
    · exact ⟨β, hβ, fun z hz ↦ (ZFSet.mem_union.mp (hle hz)).elim (fun h ↦ h' h) id⟩
    · exact ⟨α, hα, fun z hz ↦ (ZFSet.mem_union.mp (hle hz)).elim id fun h ↦ h' h⟩
  exact (isOrdinal_ordAdd hαo hξo).mem_of_subset_of_mem isOrdinal_aleph2In hμs hμ

/-- After each ordinal below `ω₂` there is a block. -/
theorem exists_block (hα : α ∈ aleph2In V) : ∃ x ∈ aleph2In V, ∃ e, Block V α x e := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have h2 : aleph2In V ∈ V := aleph2In_mem
  have hαV := trans h2 hα
  have hαo := isOrdinal_aleph2In.mem hα
  have hreg : IsRegularCardinalIn V (aleph2In V) :=
    (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).1
  have hd3 := definable3_ordAdd (M := V)
  have hd : Definable2 V fun ξ z ↦ z = ordAdd α ξ :=
    (hd3.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).spec hαV
  have key := ordAdd_mem_aleph2 hα
  have ho {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) := isOrdinal_aleph1In.mem hξ
  have hlt {ξ z : ZFSet.{u}} (hξ : ZFSet.IsOrdinal ξ) : z ∈ ordAdd α ξ ↔
      ∃ c < α.rank + ξ.rank, z = c.toZFSet := by
    rw [ordAdd_eq_toZFSet hαo hξ, Ordinal.mem_toZFSet_iff]
    exact exists_congr fun c ↦ and_congr_right fun _ ↦ eq_comm
  have hsub {ξ : ZFSet.{u}} (hξ : ZFSet.IsOrdinal ξ) : α ⊆ ordAdd α ξ := by
    intro z hz
    rw [← hαo.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hz
    obtain ⟨c, hc, rfl⟩ := hz
    exact (hlt hξ).mpr ⟨c, hc.trans_le le_self_add, rfl⟩
  have hinc {ξ δ : ZFSet.{u}} (hδ : ZFSet.IsOrdinal δ) (h : ξ ∈ δ) : ordAdd α ξ ∈ ordAdd α δ :=
    (hlt hδ).mpr ⟨_, (add_lt_add_iff_left _).mpr (ZFSet.rank_lt_of_mem h),
      ordAdd_eq_toZFSet hαo (hδ.mem h)⟩
  have hcont {δ z : ZFSet.{u}} (hδ : IsLimitOrdinal δ) (hz : z ∈ ordAdd α δ) :
      ∃ ξ ∈ δ, z ∈ ordAdd α ξ := by
    obtain ⟨c, hc, rfl⟩ := (hlt hδ.1).mp hz
    by_cases hca : c < α.rank
    · obtain ⟨ξ, hξ⟩ := (ZFSet.eq_empty_or_nonempty δ).resolve_left hδ.2.1
      exact ⟨ξ, hξ, (hlt (hδ.1.mem hξ)).mpr ⟨c, hca.trans_le le_self_add, rfl⟩⟩
    · obtain ⟨d, rfl⟩ := le_iff_exists_add.mp (not_lt.mp hca)
      have hd : d.toZFSet ∈ δ := by
        rw [← hδ.1.toZFSet_rank_eq]
        exact Ordinal.mem_toZFSet_iff.mpr ⟨d, (add_lt_add_iff_left _).mp hc, rfl⟩
      refine ⟨_, hδ.2.2 _ hd, (hlt (hδ.1.mem (hδ.2.2 _ hd))).mpr ⟨_, ?_, rfl⟩⟩
      rw [add_lt_add_iff_left]
      have := ZFSet.rank_lt_of_mem (ZFSet.mem_insert d.toZFSet d.toZFSet)
      rwa [Ordinal.rank_toZFSet] at this
  have hl1 : IsLimitOrdinal (aleph1In V) := isLimitOrdinal_aleph1In
  have hm {ξ d : ZFSet.{u}} : ZFSet.pair ξ d ∈ ZFSet.pairSep (fun ξ z ↦ z = ordAdd α ξ)
      (aleph1In V) (aleph2In V) ↔ ξ ∈ aleph1In V ∧ d = ordAdd α ξ := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨ξ', hξ, d', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hξ, h⟩
    · rintro ⟨hξ, rfl⟩
      exact ⟨ξ, hξ, _, key ξ hξ, rfl, rfl⟩
  have hx : ordAdd α (aleph1In V) ∈ aleph2In V := by
    obtain ⟨β, hβ, h⟩ := regular_bound h2 hreg aleph1In_mem_aleph2In h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) hd fun ξ hξ ↦ ⟨_, key ξ hξ, rfl⟩
    refine (isOrdinal_ordAdd hαo isOrdinal_aleph1In).mem_of_subset_of_mem isOrdinal_aleph2In
      (fun z hz ↦ ?_) hβ
    obtain ⟨ξ, hξ, hz⟩ := hcont hl1 hz
    obtain ⟨_, hy, rfl⟩ := h ξ hξ
    exact (isOrdinal_aleph2In.mem hβ).isTransitive _ hy hz
  refine ⟨_, hx, _, pairSep_mem hd h1 h2, ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨_, hm.mpr ⟨hξ, rfl⟩,
    fun d h ↦ (hm.mp h).2⟩⟩, fun δ d h ↦ ?_, fun ξ δ c d h h' hξ ↦ ?_, fun δ d h hδ z hz ↦ ?_,
    fun z hz ↦ ?_, fun δ d h hδ ↦ ?_⟩
  · obtain ⟨ξ, hξ, d, -, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hinc isOrdinal_aleph1In hξ⟩
  · obtain ⟨h3, rfl⟩ := hm.mp h
    exact hsub (ho h3)
  · obtain ⟨-, rfl⟩ := hm.mp h
    obtain ⟨h3, rfl⟩ := hm.mp h'
    exact hinc (ho h3) hξ
  · obtain ⟨h3, rfl⟩ := hm.mp h
    obtain ⟨ξ, hξ, hz⟩ := hcont hδ hz
    exact ⟨ξ, hξ, _, hm.mpr ⟨isOrdinal_aleph1In.isTransitive _ h3 hξ, rfl⟩, hz⟩
  · obtain ⟨ξ, hξ, hz⟩ := hcont hl1 hz
    exact ⟨ξ, _, hm.mpr ⟨hξ, rfl⟩, hz⟩
  · obtain ⟨h3, rfl⟩ := hm.mp h
    refine ⟨isOrdinal_ordAdd hαo hδ.1, fun h0 ↦ ?_, fun z hz ↦ ?_⟩
    · obtain ⟨ξ, hξ⟩ := (ZFSet.eq_empty_or_nonempty δ).resolve_left hδ.2.1
      exact ZFSet.notMem_empty _ (h0 ▸ hinc hδ.1 hξ)
    · obtain ⟨ξ, hξ, hz⟩ := hcont hδ hz
      have hz2 := (hδ.1.mem hξ)
      obtain ⟨c, hc, rfl⟩ := (hlt hz2).mp hz
      refine (hlt hδ.1).mpr ⟨Order.succ c, (Order.succ_le_of_lt hc).trans_lt
        ((add_lt_add_iff_left _).mpr (ZFSet.rank_lt_of_mem hξ)), ?_⟩
      ext y
      rw [ZFSet.mem_insert_iff, Ordinal.mem_toZFSet_iff, Ordinal.mem_toZFSet_iff]
      constructor
      · rintro (rfl | ⟨b, hb, rfl⟩)
        exacts [⟨c, Order.lt_succ c, rfl⟩, ⟨b, hb.trans (Order.lt_succ c), rfl⟩]
      · rintro ⟨b, hb, rfl⟩
        rcases (Order.lt_succ_iff.mp hb).eq_or_lt with rfl | h
        exacts [.inl rfl, .inr ⟨b, h, rfl⟩]

end TopologyByExample.Forcing.TraceIteration
