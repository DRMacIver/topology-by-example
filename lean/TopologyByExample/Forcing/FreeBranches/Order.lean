/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.Poset.Inclusion
public import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Coherent labellings of many relations

An index is a set of tags. Each tag carries a countable ordinal as its
first component. At any index the tags in use are given labels in the
same order as their ordinals. A label shared between two indices
identifies both the tag and the preceding list of labelled tags.

When extending a condition, one may copy an old list onto a new index.
Up to the old cut all labels at any one index must come from a single old
list. For an index in use this must be its own list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I W p q r i j v w a b : ZFSet.{u}}

/-- The possible pairs of a tag and a label. -/
@[expose] def marks (I W : ZFSet.{u}) := ZFSet.prod (ZFSet.sUnion I) W

/-- A record consists of an index together with a tag of that index and its label. -/
@[expose] def records (I W : ZFSet.{u}) :=
  ZFSet.sep (fun a ↦ fst (snd a) ∈ fst a) (ZFSet.prod I (marks I W))

theorem records_mem (hI : I ∈ V) (hW : W ∈ V) : records I W ∈ V := by
  refine sep_mem_of_definable ?_ (prod_mem hI (prod_mem (sUnion_mem hI) hW))
  zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

theorem pair_mem_records : ZFSet.pair i v ∈ records I W ↔
    i ∈ I ∧ v ∈ marks I W ∧ fst v ∈ i := by
  simp only [records, ZFSet.mem_sep, ZFSet.pair_mem_prod, fst_pair, snd_pair, and_assoc]

theorem parts (h : a ∈ records I W) :
    fst a ∈ I ∧ snd a ∈ marks I W ∧ fst (snd a) ∈ fst a ∧
      a = ZFSet.pair (fst a) (snd a) := by
  obtain ⟨i, -, v, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp h).1
  simpa only [fst_pair, snd_pair, and_true] using pair_mem_records.mp h

/-- Ordinal of a labelled tag. -/
@[expose] def ord (v : ZFSet.{u}) := fst (fst v)

/-- The lists at the indices are strictly increasing. Common labels
give identical initial segments through those labels. -/
@[expose] def Coherent (p : ZFSet.{u}) : Prop :=
  ∀ a ∈ p, ∀ b ∈ p,
    (fst a = fst b → snd (snd a) ∈ snd (snd b) → ord (snd a) ∈ ord (snd b)) ∧
    (snd (snd a) = snd (snd b) → snd a = snd b ∧
      ∀ c ∈ p, fst c = fst a → snd (snd c) ∈ snd (snd a) →
        ZFSet.pair (fst b) (snd c) ∈ p)

/-- Indices in use. -/
@[expose] def Active (p i : ZFSet.{u}) : Prop := ∃ a ∈ p, fst a = i

/-- A label at or below the old cut. -/
@[expose] def Old (p y : ZFSet.{u}) : Prop :=
  ∃ a ∈ p, y ∈ snd (snd a) ∨ y = snd (snd a)

/-- The stronger condition goes on the left. -/
@[expose] def Extends (I q p : ZFSet.{u}) : Prop :=
  p ⊆ q ∧ ∀ i ∈ I, ∃ j ∈ I, (Active p i → j = i) ∧
    ∀ a ∈ q, fst a = i → Old p (snd (snd a)) → ZFSet.pair j (snd a) ∈ p

theorem Active.mono (h : Active p i) (hsub : p ⊆ q) : Active q i :=
  h.imp fun _ ha ↦ ⟨hsub ha.1, ha.2⟩

theorem Old.mono (h : Old p v) (hsub : p ⊆ q) : Old q v :=
  h.imp fun _ ha ↦ ⟨hsub ha.1, ha.2⟩

theorem Extends.refl (h : p ⊆ records I W) : Extends I p p := by
  refine ⟨subset_rfl, fun i hi ↦ ⟨i, hi, fun _ ↦ rfl, ?_⟩⟩
  rintro a ha rfl -
  rwa [← (parts (h ha)).2.2.2]

theorem Extends.trans (h₁ : Extends I r q) (h₂ : Extends I q p) : Extends I r p := by
  refine ⟨fun _ hx ↦ h₁.1 (h₂.1 hx), fun i hi ↦ ?_⟩
  obtain ⟨j, hj, hj₁, hj₂⟩ := h₁.2 i hi
  obtain ⟨k, hk, hk₁, hk₂⟩ := h₂.2 j hj
  refine ⟨k, hk, fun h ↦ ?_, fun a ha he ho ↦ ?_⟩
  · obtain rfl := hj₁ (h.mono h₂.1)
    exact hk₁ h
  · have hx := hj₂ a ha he (ho.mono h₂.1)
    simpa only [snd_pair] using hk₂ _ hx fst_pair (by rwa [snd_pair])

theorem Extends.keep (h : Extends I q p) (hi : i ∈ I) (ha : Active p i)
    (hv : ZFSet.pair i v ∈ q) (ho : Old p (snd v)) : ZFSet.pair i v ∈ p := by
  obtain ⟨j, -, h₁, h₂⟩ := h.2 i hi
  simpa only [h₁ ha, snd_pair] using h₂ _ hv fst_pair (by rwa [snd_pair])

/-- The countable coherent systems of records. -/
@[expose] def systems (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) :=
  ZFSet.sep Coherent (cntSubsetsIn V (records I (aleph1In V)))

theorem systems_mem (hI : I ∈ V) : systems V I ∈ V := by
  refine sep_mem_of_definable ?_ (cntSubsetsIn_mem (records_mem hI aleph1In_mem))
  unfold Coherent ord
  zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

theorem mem_systems (hI : I ∈ V) : p ∈ systems V I ↔ p ∈ V ∧
    p ⊆ records I (aleph1In V) ∧ IsCountableIn V p ∧ Coherent p := by
  rw [systems, ZFSet.mem_sep, mem_cntSubsetsIn (records_mem hI aleph1In_mem), and_assoc, and_assoc]

/-- The countably closed preparation for the free set forcing. -/
@[expose] def prep (hI : I ∈ V) : ForcingPoset V :=
  ForcingPoset.ofRelation (R := Extends I) (systems_mem hI)
    (o := ∅) ((mem_systems hI).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)
    (by
      unfold Extends Active Old
      zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
        first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h)
    (fun _ h ↦ Extends.refl ((mem_systems hI).mp h).2.1)
    (fun _ _ _ _ _ _ h k ↦ h.trans k) (fun _ _ ↦
      ⟨ZFSet.empty_subset _, fun i hi ↦ ⟨i, hi, fun _ ↦ rfl,
        fun _ _ _ ⟨_, h, _⟩ ↦ (ZFSet.notMem_empty _ h).elim⟩⟩)

theorem mem_prep {hI : I ∈ V} : p ∈ (prep hI).P ↔ p ∈ V ∧
    p ⊆ records I (aleph1In V) ∧ IsCountableIn V p ∧ Coherent p := mem_systems hI

theorem prep_le {hI : I ∈ V} : (prep hI).Le q p ↔
    q ∈ (prep hI).P ∧ p ∈ (prep hI).P ∧ Extends I q p :=
  ForcingPoset.mem_relation

end TopologyByExample.Forcing.FreeBranches
