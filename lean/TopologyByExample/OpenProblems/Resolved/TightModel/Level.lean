/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Guards
public import TopologyByExample.Forcing.PartitionForcing.Souslin
import TopologyByExample.Forcing.CoherentTree.Branches
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve

/-!
# Tree tasks and bounded dense markings

For a dense marking below a given condition, a run need only meet one
task per node on a countable level. We use the criterion for Souslin
preservation from PartitionForcing.Souslin.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {θ K L h U p q a b t w : ZFSet.{u}}
open PartitionForcing

variable {T E δ : ZFSet.{u}}

/-- Nodes of a fixed level. -/
def level (T δ : ZFSet.{u}) := ZFSet.sep (fun t ↦ dom t = δ) T

/-- Levels are internal. -/
theorem level_mem (hT : T ∈ V) (hδ : δ ∈ aleph1In V) : level T δ ∈ V := by
  have hd := trans aleph1In_mem hδ
  exact sep_mem_of_definable (by zfdef) hT

/-- The nodes at one height form a countable antichain. -/
theorem level_count (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T)
    (hδ : δ ∈ aleph1In V) : IsCountableIn V (level T δ) :=
  isCountableIn_treeLevel hT ht hδ

/-- Each countable level is inhabited. -/
theorem level_nonempty (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T)
    (hδ : δ ∈ aleph1In V) : ∃ t, t ∈ level T δ := by
  have he : dom (∅ : ZFSet.{u}) ⊆ δ := by
    intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (ZFSet.notMem_empty _ hy).elim
  obtain ⟨t, ht, hd, -⟩ := ht.2.2.2.2.1 _ (souslinTree_empty_and_inj hT ht).1 δ hδ he
  exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, hd⟩⟩

/-- Meeting a marking below p at t, allowing a condition incompatible with p. -/
def MarkAt (S : System V) (p E t q : ZFSet.{u}) : Prop :=
  ∀ r ∈ S.poset.P, p ⊆ r → q ⊆ r → ZFSet.pair r t ∈ E

/-- If each marking task can be met within a bound, all can be met by
the limit. Here z denotes the union before the optional last entry. -/
theorem marks_tasks (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T)
    (hδ : δ ∈ aleph1In V) (hm : Marks S.poset p T E) (hp : p ∈ S.poset.P)
    (he : ∀ q ∈ side S K, ∀ a ∈ U, both h q ⊆ a → ∀ t ∈ level T δ,
      ∃ r ∈ side S K, q ⊆ r ∧ both h r ⊆ a ∧ MarkAt S p E t r) :
    Achievable S K h U (fun z ↦ ∀ r ∈ S.poset.P, p ⊆ r → z ⊆ r →
      Bounded S.poset T E r δ) := by
  have hs := S.poset.P_mem
  have hv := trans hs hp
  have hE := hm.mem
  refine ⟨level T δ, fun t q _ ↦ MarkAt S p E t q, ⟨level_mem hT hδ, level_count hT ht hδ,
    level_nonempty hT ht hδ, ?_, ?_⟩, ?_⟩
  · unfold MarkAt
    zfdef
  · intro t hx q hq a ha hqa
    obtain ⟨r, hr, hqr, hra, hm⟩ := he q hq a ha hqa t hx
    exact ⟨r, hr, a, ha, hra, hqr, fun _ h ↦ h, hm⟩
  intro z hz r hr hpr hzr x hx hdx y hy
  obtain ⟨t, htl, htx⟩ : ∃ t ∈ level T δ, t ⊆ x := by
    obtain ⟨α, hα, hf⟩ := ht.1 x hx
    have ho := isOrdinal_aleph1In.mem hδ
    have ho' : (dom x).IsOrdinal := (dom_eq_of_isFunc hf).symm ▸ isOrdinal_aleph1In.mem hα
    rcases ho.mem_trichotomous ho' with h | h | h
    · obtain ⟨t, ht, hs, hd⟩ := exists_restriction ht hx h
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ht, hd⟩, hs⟩
    · exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, h.symm⟩, fun _ h ↦ h⟩
    exact (ZFSet.mem_irrefl _ (hdx h)).elim
  obtain ⟨q, -, -, -, hqz, -, -, hq⟩ := hz t htl ∅
  have hry := (S.le_iff.mp hy).2.2
  exact ⟨y, S.poset.le_refl _ hy.mem_left, hm.up _ _ _ hx
    (hq y hy.mem_left (fun _ h ↦ hry (hpr h))
      (fun _ h ↦ hry (hzr (hqz (ZFSet.mem_union.mpr (.inl h)))))) htx⟩

end TopologyByExample.Forcing.TreePromises
