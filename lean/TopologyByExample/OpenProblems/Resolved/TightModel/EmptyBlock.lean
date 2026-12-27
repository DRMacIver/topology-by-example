/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BlockTags

/-!
# Reflection at the empty set of rows

The existence of a sufficiently early prefix here follows just
from the chain condition. It starts the finite induction.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

/-- The earlier ordinal zero belongs to the cut. -/
theorem zero_early (N : Model V θ K) (hk : X ∈ K) : ∅ ∈ Model.height V K := by
  have hc := N.countable_subset (N.omega_mem hk) isCountableIn_omega
  exact ZFSet.mem_inter.mpr ⟨hc ZFSet.omega_zero, omega_subset_aleph1In ZFSet.omega_zero⟩

/-- Above a single earlier level all nodes decide success of the empty set. -/
theorem early_decisions (N : Model V θ K) (ht : D.T ∈ K) (hr : R ∈ K)
    (ha : α ∈ aleph1In V) (h : Persistent D α R) :
    ∃ β ∈ Model.height V K, ∀ s ∈ D.T, β ⊆ dom s →
      ZFSet.pair s ∅ ∈ R ∨ ∀ t ∈ D.T, s ⊆ t → ZFSet.pair t ∅ ∉ R := by
  let Good (s : ZFSet.{u}) := ZFSet.pair s ∅ ∈ R ∨ ∀ t ∈ D.T, s ⊆ t → ZFSet.pair t ∅ ∉ R
  have hT := D.tree
  have hR := N.trans hr
  have hd : Definable1 V Good := by unfold Good; zfdef
  have hup (s) (hs : s ∈ D.T) (t) (ht : t ∈ D.T) (hst : s ⊆ t) (hg : Good s) : Good t :=
    hg.imp (h s hs t ht hst _ (D.empty_block ha))
      (fun hh r hr htr ↦ hh r hr fun _ h ↦ htr (hst h))
  have he (s) (hs : s ∈ D.T) : ∃ t ∈ D.T, s ⊆ t ∧ Good t := by
    by_cases hx : ∃ t ∈ D.T, s ⊆ t ∧ ZFSet.pair t ∅ ∈ R
    · obtain ⟨t, ht, hst, hp⟩ := hx
      exact ⟨t, ht, hst, .inl hp⟩
    exact ⟨s, hs, fun _ h ↦ h, .inr fun t ht hst hh ↦ hx ⟨t, ht, hst, hh⟩⟩
  have h₀ := (ZFSet.mem_inter.mp (zero_early N ht)).1
  have hn : ∃ x, x ∈ K := ⟨_, ht⟩
  let P (β : ZFSet.{u}) := ∀ s ∈ D.T, β ⊆ dom s → Good s
  have hp : BDef K (fun ρ ↦ P (ρ 0)) := by
    unfold P Good
    simp only [dom_test]
    change BDef K (fun ρ ↦ ∀ s ∈ D.T,
      (∀ i ∈ ρ 0, ∃ p ∈ s, ∃ a ∈ p, ∃ y ∈ a, ZFSet.pair i y ∈ s) →
      ZFSet.pair s ∅ ∈ R ∨ ∀ t ∈ D.T, (∀ z ∈ s, z ∈ t) → ZFSet.pair t ∅ ∉ R)
    bdef hn
  obtain ⟨β, hk, hb, hh⟩ := pick_bounded N (N.aleph1 ht) (R := P) hp
    (D.souslin.exists_level hT hd hup he)
  exact ⟨β, ZFSet.mem_inter.mpr ⟨hk, hb⟩, hh⟩

/-- An earlier witness to a successful block. -/
def EarlierAt (K α w R X : ZFSet.{u}) :=
  ∃ d ∈ D.T, dom d ∈ Model.height V K ∧ apply S.c α ⊆ d ∧
    d ⊆ replacePrefix (apply S.c α) w ∧ ZFSet.pair d X ∈ R

/-- If the empty block is successful on the extended source, it was
already successful on an earlier prefix. -/
theorem earlier_empty (hm : Merging D.T) (N : Model V θ K) (hp : S.Prepared K)
    (ha : α ∈ Model.height V K) (hw : w ∈ level D.T (Model.height V K))
    (ht : t ∈ D.T) (hwt : replacePrefix (apply S.c α) w ⊆ t)
    (hr : R ∈ K) (h : Record D α R) (he : ZFSet.pair t ∅ ∈ R) :
    S.EarlierAt K α w R ∅ := by
  have hα := (ZFSet.mem_inter.mp ha).2
  obtain ⟨β, hb, hd⟩ := early_decisions N hp.tree hr hα h.2
  have ho := isOrdinal_aleph1In.mem N.height_mem
  have hu := union_mem_of_isOrdinal ho ha hb
  obtain ⟨hs, hs'⟩ := ZFSet.mem_sep.mp (D.change_level hm (S.node hα) hw (ho.isTransitive _ ha))
  obtain ⟨d, hdt, hdd, hds⟩ := TreePoset.exists_restrict D.souslin hs (ZFSet.mem_inter.mp hu).2
    (by rw [hs']; exact ho.isTransitive _ hu)
  have hbd := TreePoset.subset_of_dom (TreePoset.tree_isFunction D.souslin hs)
    (prefix_sub _ _) hds (by
      rw [(ZFSet.mem_sep.mp (S.node hα)).2, hdd]
      exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  have hd' := hd d hdt (by rw [hdd]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  exact ⟨d, hdt, hdd.symm ▸ hu, hbd, hds, hd'.resolve_right
    fun hn ↦ hn t ht (fun _ h ↦ hwt (hds h)) he⟩

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
