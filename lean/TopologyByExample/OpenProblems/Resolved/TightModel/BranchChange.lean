/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Campaign
public import TopologyByExample.OpenProblems.Resolved.TightModel.Substitute
public import TopologyByExample.OpenProblems.Resolved.TightModel.Switch
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Splice

/-!
# Reading shifted branches by positive labels

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open TreeTrace SouslinPair

namespace Through

variable {v s w : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- Prefix replacement is monotone in the second argument. -/
theorem mono (v : ZFSet.{u}) (h : s ⊆ t) : replacePrefix v s ⊆ replacePrefix v t := by
  intro p hp
  rcases ZFSet.mem_union.mp hp with hl | hr
  · exact ZFSet.mem_union.mpr (.inl hl)
  obtain ⟨hp, hn⟩ := ZFSet.mem_sdiff.mp hr
  exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr
    ⟨h hp, fun hq ↦ hn (ZFSet.mem_sep.mpr ⟨hp, (ZFSet.mem_sep.mp hq).2⟩)⟩))

/-- Read the replacement on initial segments of the original branch. -/
theorem read (hs : IsBinarySouslinTreeIn V T) (hb : IsBranch V T H)
    (hv : v ∈ T) (hu : ∀ z, z ∈ B ↔ ∃ t ∈ H, z ∈ t) (hx : x ∈ T) :
    x ⊆ replacePrefix v B ↔ ∃ t ∈ H, x ⊆ replacePrefix v t := by
  constructor
  · intro h
    obtain ⟨t, ht, hd⟩ := hb.cofinal _ (union_mem_of_isOrdinal isOrdinal_aleph1In
      (hs.isOrdinal_dom hx) (hs.isOrdinal_dom hv))
    have ht' := bin_of_mem hs (hb.subset t ht)
    have hle : dom v ⊆ dom t := fun _ he ↦ hd (ZFSet.mem_union.mpr (.inr he))
    have hsub := mono v (show t ⊆ B from fun _ hp ↦ (hu _).mpr ⟨t, ht, hp⟩)
    have h₁ := splice_bin (bin_of_mem hs hv) ht' hle
    have h₂ := splice_bin (bin_of_mem hs hv) (hb.union_bin hs hu)
      (isOrdinal_aleph1In.subset_of_mem (hs.isOrdinal_dom hv))
    refine ⟨t, ht, fun p hp ↦ ?_⟩
    obtain ⟨i, hi, b, _, rfl⟩ := (bin_of_mem hs hx).cases hp
    exact h₁.mem_of_subset h₂ hsub (hd (ZFSet.mem_union.mpr (.inl hi))) (h hp)
  rintro ⟨t, ht, h⟩ p hp
  exact mono v (show t ⊆ B from fun _ hp ↦ (hu _).mpr ⟨t, ht, hp⟩) (h hp)

/-- The branch is unchanged if it already goes through v. -/
theorem fixed (hs : IsBinarySouslinTreeIn V T) (hb : IsBranch V T H)
    (hv : v ∈ H) (hu : ∀ z, z ∈ B ↔ ∃ t ∈ H, z ∈ t) : replacePrefix v B = B := by
  have hvb : v ⊆ B := fun _ hp ↦ (hu _).mpr ⟨v, hv, hp⟩
  ext p
  constructor
  · intro h
    rcases ZFSet.mem_union.mp h with h | h
    · exact hvb h
    exact (ZFSet.mem_sdiff.mp h).1
  intro hp
  by_cases hr : p ∈ restrictBin B (dom v)
  · obtain ⟨i, hi, b, _, rfl⟩ := (ZFSet.mem_sep.mp hr).2
    exact ZFSet.mem_union.mpr (.inl ((bin_of_mem hs (hb.subset v hv)).mem_of_subset
      (hb.union_bin hs hu) hvb hi hp))
  exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨hp, hr⟩))

/-- An alternative generic on the same extension. -/
structure Shift (T v : ZFSet.{u}) (H K : Set ZFSet.{u}) : Prop where
  /-- Membership can be tested by an initial segment. -/
  reads : ∀ s ∈ T, s ∈ K ↔ ∃ t ∈ H, s ⊆ replacePrefix v t
  /-- Identity on the designated cone. -/
  same : v ∈ H → K = H

/-- Change the branch to go through any prescribed condition without
changing the extension. The change admits a single reading on all branches. -/
theorem shift (ht : T ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier T) (hm : Merging T)
    (hv : v ∈ T) (hh : IsGeneric (b3SouslinTreePoset T ht hs) H) :
    ∃ K, ∃ hk : IsGeneric (b3SouslinTreePoset T ht hs) K, v ∈ K ∧
      Shift T v H K ∧ (M.extend _ hk).carrier = (M.extend _ hh).carrier := by
  let W := (M.extend _ hh).carrier
  have hw : M.carrier ⊆ W := subset_genericExtension _ hh.one_mem
  let B := ZFSet.sUnion (genericSet (b3SouslinTreePoset T ht hs) H)
  have hB : B ∈ W := sUnion_mem (genericSet_mem_genericExtension _ hh.toIsFilter)
  have hu (z) : z ∈ B ↔ ∃ t ∈ H, z ∈ t := by
    simp only [B, ZFSet.mem_sUnion, mem_genericSet hh.subset]
  have hb := isBranch_of_isGeneric ht hs hh
  have hk := hb.withPrefix hs hm hv hu
  have hp := Chart.subst_mem (hw (trans ht hv)) hB
  have hc : ZFSet.sep (fun x ↦ x ⊆ replacePrefix v B) T ∈ W :=
    sep_mem_of_definable (by zfdef) (hw ht)
  refine ⟨_, hk.isGeneric ht hs, ⟨hv, BranchLadder.prefix_sub _ _⟩, ⟨fun s h ↦
    (and_iff_right h).trans (read hs hb hv hu h), ?_⟩,
    extension_eq_of_branch M ht hs (hm.coherent ht hs) hh hk hc (fun _ ↦ ZFSet.mem_sep)⟩
  intro h
  ext s
  change (s ∈ T ∧ s ⊆ replacePrefix v B) ↔ s ∈ H
  rw [fixed hs hb h hu]
  exact ⟨fun h ↦ (mem_branch_iff hs hb hu h.1).mpr h.2,
    fun h ↦ ⟨hh.subset h, (mem_branch_iff hs hb hu (hh.subset h)).mp h⟩⟩

end Through

end TopologyByExample.Forcing.TightIteration
