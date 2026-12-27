/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.EscapeTruth
public import Mathlib.Data.Set.Finite.Powerset
import all TopologyByExample.Forcing.CoherentTree.Branches
import all TopologyByExample.Forcing.Layer012
import all TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Finitely many prefixes suffice for compatibility

Only finitely many graph pairs occur in the root of the deviations.
At a level containing all these pairs there are finitely many possible
prefixes of a condition whose remaining deviations start sufficiently high.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


open CoherentTree SouslinPair

variable {M : Set Z} [TransitiveModel M] {B v S r δ θ : Z}

/-- Bound a finite set of countable ordinals, including a specified base. -/
theorem finite_bound (hd : δ ∈ aleph1In M) {s : Set Z} (hs : s.Finite)
    (h : ∀ x ∈ s, x ∈ aleph1In M) :
    ∃ θ ∈ aleph1In M, δ ⊆ θ ∧ ∀ x ∈ s, x ⊆ θ := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨δ, hd, fun _ h ↦ h, by simp⟩
  | @insert i s _ _ ih =>
    obtain ⟨θ, ht, hd', hh⟩ := ih fun _ h' ↦ h _ (.inr h')
    have hi := h i (Set.mem_insert _ _)
    have ho := isOrdinal_aleph1In (M := M)
    rcases (ho.mem hi).mem_or_subset (ho.mem ht) with hl | hl
    · exact ⟨θ, ht, hd', Set.forall_mem_insert.mpr ⟨(ho.mem ht).subset_of_mem hl, hh⟩⟩
    exact ⟨i, hi, fun _ hx ↦ hl (hd' hx), Set.forall_mem_insert.mpr
      ⟨fun _ hx ↦ hx, fun _ hx _ hz ↦ hl (hh _ hx hz)⟩⟩

/-- Possible initial segments with all exceptional bits in the root. -/
def Patterns (S B v r δ : Z) : Set Z :=
  {s | s ∈ S ∧ dom s = δ ∧ r ⊆ s ∧ ∀ z ∈ s, z ∉ B → z ∈ v}

/-- The subset of the deviation root used by a prefix determines the prefix. -/
theorem finite_patterns (ht : IsBinarySouslinTreeIn M S)
    (hb : Bin (aleph1In M) B) (hv : v.toSet.Finite) :
    (Patterns S B v r δ).Finite := by
  let F (s : Z) := {z | z ∈ s ∧ z ∉ B}
  have inj (s) (hs : s ∈ Patterns S B v r δ) (t) (ht' : t ∈ Patterns S B v r δ)
      (h : F s = F t) : s ⊆ t := by
    have bs := bin_of_mem ht hs.1
    have bt := bin_of_mem ht ht'.1
    intro z hz
    by_cases hz' : z ∉ B
    · exact (show z ∈ F t from h ▸ (show z ∈ F s from ⟨hz, hz'⟩)).1
    obtain ⟨i, hi, b, -, rfl⟩ := bs.cases hz
    rw [hs.2.1, ← ht'.2.1] at hi
    obtain ⟨c, hc⟩ := bt.total hi
    by_cases hc' : ZFSet.pair i c ∈ B
    · exact (hb.uniq hc' (not_not.mp hz')) ▸ hc
    have hm : ZFSet.pair i c ∈ F s := h.symm ▸ (show ZFSet.pair i c ∈ F t from ⟨hc, hc'⟩)
    exact (bs.uniq hm.1 hz) ▸ hc
  refine Set.Finite.of_injOn (f := F) ?_ ?_ hv.powerset
  · intro _ hs
    exact fun _ hz ↦ hs.2.2.2 _ hz.1 hz.2
  exact fun s hs t ht he ↦ ZFSet.ext fun z ↦ ⟨@inj s hs t ht he z, @inj t ht s hs he.symm z⟩

/-- Take the prefix of a late node at the chosen level. -/
theorem pattern_of_node (ht : IsBinarySouslinTreeIn M S) {t : Z}
    (hr : r ∈ S) (hrd : dom r ⊆ δ) (hts : t ∈ S) (hrt : r ⊆ t) (hdt : δ ∈ dom t)
    (h : ∀ z ∈ t, z ∈ ZFSet.prod δ (zfNat 2) → z ∉ B → z ∈ v) :
    ∃ s ∈ Patterns S B v r δ, s ⊆ t := by
  have ho := isOrdinal_aleph1In.mem (ht.isOrdinal_dom hts)
  refine ⟨restrictBin t δ, ⟨ht.2.2.1 _ hts _ hdt, dom_eq_of_isFunc
    (restrictBin_isFunc (ho.subset_of_mem hdt) (bin_of_mem ht hts)), ?_, ?_⟩,
    restrictBin_subset _ _⟩
  · intro z hz
    obtain ⟨i, hi, b, hb, rfl⟩ := (bin_of_mem ht hr).cases hz
    exact mem_restrictBin.mpr ⟨hrt hz, _, hrd hi, _, hb, rfl⟩
  intro z hz
  obtain ⟨hz', he⟩ := mem_restrictBin.mp hz
  exact h _ hz' (ZFSet.mem_prod.mpr he)

/-- A late node with no new low deviations extends any prescribed node
on the splice, provided the low observation interval is long enough. -/
theorem extends_pattern (ht : IsBinarySouslinTreeIn M S) {s t y : Z}
    (hs : s ∈ Patterns S B v r δ) (hst : s ⊆ t) (hts : t ∈ S)
    (hy : y ∈ S) (hys : y ⊆ replacePrefix s B) (hyt : dom y ⊆ dom t)
    (h : ∀ z ∈ t, z ∈ ZFSet.prod (dom y) (zfNat 2) → z ∉ B → z ∈ v)
    (hv : v ⊆ ZFSet.prod δ (zfNat 2)) (hb : Bin (aleph1In M) B) :
    y ⊆ t := by
  intro z hz
  rcases ZFSet.mem_union.mp (hys hz) with h | h'
  · exact hst h
  obtain ⟨hb', hn⟩ := ZFSet.mem_sdiff.mp h'
  obtain ⟨i, hi, b, hbi, rfl⟩ := (bin_of_mem ht hy).cases hz
  obtain ⟨c, hc⟩ := (bin_of_mem ht hts).total (hyt hi)
  by_cases he : ZFSet.pair i c ∈ B
  · exact (hb.uniq he hb') ▸ hc
  have hic := (bin_of_mem ht hts).digit hc
  have hm := (ZFSet.pair_mem_prod.mp (hv (h _ hc (ZFSet.pair_mem_prod.mpr ⟨hi, hic⟩) he))).1
  exact (hn (mem_restrictBin.mpr ⟨hb', i, hs.2.1.symm ▸ hm, b, hbi, rfl⟩)).elim

end TopologyByExample.Forcing.Incidence
