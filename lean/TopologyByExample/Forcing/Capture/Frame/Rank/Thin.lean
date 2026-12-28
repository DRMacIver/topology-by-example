/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Descent
public import TopologyByExample.Forcing.Capture.Frame.Traces.Represent
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Bounding disjoint changes

For a fixed coordinate of a monotone approximation, the sets of tuples
on which it changes at successive ranks are disjoint. The chain condition
makes these sets thin beyond some countable rank. The same bound works
for countably many coordinates after taking a countable union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I X m t A B C D α β γ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- From some countable stage on, all the slices are small. -/
def EventuallyThin (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ β ∈ aleph1In V, ∀ α ∈ aleph1In V, β ⊆ α → Thin V X m (R α)

/-- Even if a sequence is disjoint only modulo the ideal, its positive
members are bounded in the first uncountable ordinal. -/
theorem of_pairwise_thin (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hc : TraceCCC V X)
    (hd : Definable2 V R) (hb : ∀ α ∈ aleph1In V, Test V X m (R α))
    (hj : ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V,
      Positive V X m (ZFSet.sep (R α) (tuples V X m) ∩ ZFSet.sep (R β) (tuples V X m)) →
        α = β) :
    EventuallyThin V X m R := by
  have hmv := trans (omega_mem (M := V)) hm
  have h1 := aleph1In_mem (M := V)
  obtain ⟨F, hf, hff, hh⟩ := collect_sets h1 (tuples_mem _ hx _ hmv) hd
  have he (α) (hα : α ∈ aleph1In V) : apply F α = ZFSet.sep (R α) (tuples V X m) :=
    ZFSet.ext fun _ ↦ (hh α hα _).trans ZFSet.mem_sep.symm
  let C := ZFSet.sep (Positive V X m) (ran F)
  have hC : C ∈ V := sep_mem_of_definable (by zfdef [def_positive]) (ran_mem hf)
  have idx (A) (ha : A ∈ C) : ∃ α ∈ aleph1In V, apply F α = A :=
    (CohenSymmetry.range_iff hff).mp (ZFSet.mem_sep.mp ha).1
  have pos (A) (ha : A ∈ C) : Positive V X m A := (ZFSet.mem_sep.mp ha).2
  have sub : C ⊆ borel V X m := by
    intro A ha
    obtain ⟨α, hα, rfl⟩ := idx _ ha
    rw [he _ hα]
    exact hb _ hα
  have hcnt : IsCountableIn V C := by
    refine hc _ hm _ hC sub pos fun A ha B hb hne hi ↦ ?_
    obtain ⟨α, hα, rfl⟩ := idx _ ha
    obtain ⟨β, hβ, rfl⟩ := idx _ hb
    rw [he _ hα, he _ hβ] at hi
    exact hne (congrArg _ (hj _ hα _ hβ hi))
  have hi : Definable2 V fun A α ↦ apply F α = A := by zfdef
  obtain ⟨β, hβ, h⟩ := exists_countable_bound hC hcnt hi idx
  refine ⟨_, hβ, fun α hα hba ↦ thin_iff.mpr fun hp ↦ ?_⟩
  rw [← he _ hα] at hp
  have ha : apply F α ∈ C :=
    ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hα⟩, hp⟩
  obtain ⟨γ, hγ, e⟩ := h _ ha
  have hγ' := smaller hβ hγ
  have heq : α = γ := by
    apply hj _ hα _ hγ'
    rw [← he _ hα, ← he _ hγ', e]
    intro D hd hs hc
    obtain ⟨t, ht, dt, at', hu⟩ := hp D hd hs hc
    exact ⟨_, ht, dt, at', ZFSet.mem_inter.mpr ⟨hu, hu⟩⟩
  exact ZFSet.mem_irrefl α (hba (heq.symm ▸ hγ))

/-- The positive members of a definable disjoint sequence of Borel tests
are bounded in the first uncountable ordinal. -/
theorem of_disjoint (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hc : TraceCCC V X)
    (hd : Definable2 V R) (hb : ∀ α ∈ aleph1In V, Test V X m (R α))
    (hj : ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, ∀ t ∈ tuples V X m, R α t → R β t → α = β) :
    EventuallyThin V X m R := by
  refine of_pairwise_thin hx hm hc hd hb fun α hα β hβ hi ↦ ?_
  obtain ⟨t, ht, -, -, hu⟩ := hi _ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
  obtain ⟨ha, hb⟩ := ZFSet.mem_inter.mp hu
  exact hj _ hα _ hβ _ ht (ZFSet.mem_sep.mp ha).2 (ZFSet.mem_sep.mp hb).2

variable {P : ZFSet.{u} → ZFSet.{u} → Prop}
  {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Smallness at one stage is preserved by taking a countable union in the model. -/
theorem thin_union (hx : X ∈ V) (hm : m ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I)
    (hd : Definable2 V P) (ht : ∀ i ∈ I, Thin V X m (P i)) :
    Thin V X m fun t ↦ ∃ i ∈ I, P i t := by
  have hv := tuples_mem _ hx _ hm
  let R i D := ∀ t ∈ tuples V X m, Distinct m t → Avoids m t D → ¬ P i t
  have hr : Definable2 V R := by unfold R; zfdef [definable_distinct, definable_avoids, hd]
  obtain ⟨D, hd, hs, hc, h⟩ := witness_union hi hc hx hr ht
  refine ⟨_, hd, hs, hc, fun t ht he ha ↦ ?_⟩
  rintro ⟨i, hi, hp⟩
  obtain ⟨E, -, hs, h⟩ := h i hi
  exact h t ht he (ha.mono hs) hp

/-- The countable union bound also holds eventually in the rank. -/
theorem union (hx : X ∈ V) (hm : m ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I)
    (hd : Definable3 V Q) (ht : ∀ i ∈ I, EventuallyThin V X m (Q i)) :
    EventuallyThin V X m fun α t ↦ ∃ i ∈ I, Q i α t := by
  have h1 := aleph1In_mem (M := V)
  have hv := tuples_mem _ hx _ hm
  let R i β := ∀ α ∈ aleph1In V, β ⊆ α → Thin V X m (Q i α)
  have hr : Definable2 V R := by
    unfold R Thin
    zfdef [definable1_isCountableIn, definable_distinct, definable_avoids, hd]
  obtain ⟨δ, hδ, h⟩ := exists_countable_bound hi hc hr ht
  refine ⟨_, hδ, fun α hα hda ↦ ?_⟩
  have hαv := trans h1 hα
  have he : Definable2 V fun i t ↦ Q i α t := by zfdef [hd]
  apply thin_union hx hm hi hc he
  intro i hii
  obtain ⟨β, hβ, h⟩ := h _ hii
  exact h α hα (fun _ hx ↦ hda (sub_stage hδ hβ hx))

end TopologyByExample.Forcing.CaptureRank
