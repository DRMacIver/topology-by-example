/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Instructions
public import TopologyByExample.Forcing.Cardinals.CountablePowers

/-!
# A CH schedule of all countable codes

Each requirement is read from a countable code. Closed sets use their omitted
cylinders, and sequences of registered sets use their ranks. Repeating each
code cofinally lets us wait until the ranks in a request have all occurred.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B b X Y : ZFSet.{u}}

/-- A single table with cofinal repetitions of each kind of code. -/
structure Calendar (V : Set ZFSet.{u}) [TransitiveModel V] (g : ZFSet.{u}) : Prop where
  mem : g ∈ V
  point : ∀ b ∈ aleph1In V, ∀ x ∈ powersetIn V b,
    ∃ a ∈ aleph1In V, b ∈ a ∧ apply g a = ZFSet.pair b x
  perfect : ∀ b ∈ aleph1In V, ∀ U ∈ powersetIn V (basic V b),
    ∃ a ∈ aleph1In V, b ∈ a ∧ apply g a = ZFSet.pair b U
  tree : ∀ b ∈ aleph1In V, ∀ C ∈ codes V b,
    ∃ a ∈ aleph1In V, b ∈ a ∧ apply g a = ZFSet.pair b C
  sequence : ∀ f ∈ funsIn V ZFSet.omega (aleph1In V), ∀ b ∈ aleph1In V,
    ∃ a ∈ aleph1In V, b ∈ a ∧ apply g a = f

private def Small (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop :=
  X ∈ V ∧ HasInjectionIn V X (aleph1In V)

private theorem Small.prod (hx : Small V X) (hy : Small V Y) : Small V (ZFSet.prod X Y) :=
  ⟨prod_mem hx.1 hy.1, hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In hx.1 hy.1 hx.2 hy.2⟩

private theorem Small.union (hx : Small V X) (hy : Small V Y) : Small V (X ∪ Y) :=
  ⟨union_mem hx.1 hy.1, hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In hx.1 hy.1 hx.2 hy.2⟩

private theorem Small.countableSets (hx : Small V X) (h : CHIn V) :
    Small V (cntSubsetsIn V X) :=
  ⟨cntSubsetsIn_mem hx.1, oca_ch_cntSubsets_inj h hx.1 hx.2⟩

private theorem small_ordinals : Small V (aleph1In V) :=
  ⟨aleph1In_mem, hasInjectionIn_refl aleph1In_mem⟩

private theorem Small.cofinal (hx : Small V X) :
    ∃ g ∈ V, ∀ x ∈ X, ∀ b ∈ aleph1In V,
      ∃ a ∈ aleph1In V, b ∈ a ∧ apply g a = x := by
  have ho := aleph1In_mem (M := V)
  have hX := hx.1
  obtain ⟨e, he, hi⟩ := (hx.prod small_ordinals).2
  let P := fun a y ↦ ∀ x ∈ X, ∀ i ∈ aleph1In V, apply e (ZFSet.pair x i) = a → y = x
  have hd : Definable2 V P := by unfold P; zfdef
  have hs : ∀ a ∈ aleph1In V, ∃ y ∈ insert ∅ X, P a y := by
    intro a _
    by_cases hp : ∃ x ∈ X, ∃ i ∈ aleph1In V, apply e (ZFSet.pair x i) = a
    · obtain ⟨x, h, i, hm, rfl⟩ := hp
      refine ⟨x, ZFSet.mem_insert_of_mem _ h, fun y hy j hj heq ↦ ?_⟩
      exact (ZFSet.pair_inj.mp (hi.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h, hm⟩)
        (ZFSet.pair_mem_prod.mpr ⟨hy, hj⟩) heq.symm)).1
    exact ⟨∅, ZFSet.mem_insert _ _, fun _ h _ hm he ↦ (hp ⟨_, h, _, hm, he⟩).elim⟩
  obtain ⟨g, hg, _, ht⟩ := exists_selector_of_definable ho (insert_mem (empty_mem V) hX) hd hs
  refine ⟨g, hg, fun x h b hb ↦ ?_⟩
  have hl (i) (hm : i ∈ aleph1In V) : apply e (ZFSet.pair x i) ∈ aleph1In V :=
    apply_mem_codomain hi.1 (ZFSet.pair_mem_prod.mpr ⟨h, hm⟩)
  by_contra hn
  have hv := trans hX h
  have hm := succ_ordinal_mem (trans ho hb)
  apply not_isCountableIn_aleph1In (M := V)
  refine SouslinPair.countable_of_relation ho hm (isCountableIn_of_mem_aleph1In
    (succ_mem_aleph1 hb)) (R := fun i y ↦ apply e (ZFSet.pair x i) = y) (by zfdef)
    (fun i hi ↦ ⟨_, ?_, rfl⟩) (fun i h' j hj y _ h₁ h₂ ↦ ?_)
  · rcases (isOrdinal_aleph1In.mem hb).mem_trichotomous
      (isOrdinal_aleph1In.mem (hl _ hi)) with hlt | heq | hgt
    · exact (hn ⟨_, hl _ hi, hlt, ht _ (hl _ hi) x h _ hi rfl⟩).elim
    · exact ZFSet.mem_insert_iff.mpr (.inl heq.symm)
    exact ZFSet.mem_insert_of_mem _ hgt
  exact (ZFSet.pair_inj.mp (hi.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h, h'⟩)
    (ZFSet.pair_mem_prod.mpr ⟨h, hj⟩) (h₁.trans h₂.symm))).2

private theorem countable_subset (ha : A ∈ V) (hb : B ∈ V) (hs : A ⊆ B)
    (hc : IsCountableIn V A) : powersetIn V A ⊆ cntSubsetsIn V B := by
  intro X hx
  obtain ⟨hm, hsub⟩ := (mem_powersetIn ha).mp hx
  exact (mem_cntSubsetsIn hb).mpr
    ⟨hm, fun _ h ↦ hs (hsub h), isCountableIn_of_subset hm ha hsub hc⟩

private theorem basic_small : Small V (basic V (aleph1In V)) := by
  have ho := aleph1In_mem (M := V)
  have hf : Small V (finSubsetsIn V (aleph1In V)) :=
    ⟨finSubsetsIn_mem ho, hasInjectionIn_finSubsetsIn ho ho isCardinalIn_aleph1In
      omega_subset_aleph1In (hasInjectionIn_refl ho)⟩
  have hb := basic_mem ho
  refine ⟨hb, hasInjectionIn_trans hb (hf.prod hf).1 ho (hasInjectionIn_of_subset hb ?_)
    (hf.prod hf).2⟩
  intro U hu
  obtain ⟨x, hx, y, hy, rfl, _⟩ := ZFSet.mem_pairSep.mp hu
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

private theorem codes_small (h : CHIn V) :
    ∃ X, Small V X ∧ ∀ b ∈ aleph1In V, codes V b ⊆ X := by
  have hw := omega_mem (M := V)
  have ho := small_ordinals (V := V)
  have hs : Small V ZFSet.omega := ⟨hw, hasInjectionIn_of_subset hw omega_subset_aleph1In⟩
  have ht := hs.prod (ho.prod (ho.prod ho))
  refine ⟨_, ((hs.prod hs).countableSets h).prod (ht.countableSets h), fun b hb C hc ↦ ?_⟩
  obtain ⟨E, he, F, hf, rfl⟩ := ZFSet.mem_prod.mp hc
  have hm := trans ho.1 hb
  have hn := isCountableIn_of_mem_aleph1In hb
  have hc := isCountableIn_omega (M := V)
  have hl := isCountableIn_prod hw (triples_mem hm) hc
    (isCountableIn_prod hm (prod_mem hm hm) hn (isCountableIn_prod hm hm hn hn))
  refine ZFSet.pair_mem_prod.mpr
    ⟨countable_subset (prod_mem hw hw) (prod_mem hw hw) (fun _ h ↦ h)
      (isCountableIn_prod hw hw hc hc) he,
      countable_subset (prod_mem hw (triples_mem hm)) ht.1 ?_ hl hf⟩
  intro p hp
  obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨x, hx, u, hu, rfl⟩ := ZFSet.mem_prod.mp ht
  obtain ⟨y, hy, z, hz, rfl⟩ := ZFSet.mem_prod.mp hu
  exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨mem_aleph1_trans hx hb,
    ZFSet.pair_mem_prod.mpr ⟨mem_aleph1_trans hy hb, mem_aleph1_trans hz hb⟩⟩⟩

theorem exists_calendar (h : CHIn V) : ∃ g, Calendar V g := by
  have ho := small_ordinals (V := V)
  have hf : Small V (funsIn V ZFSet.omega (aleph1In V)) :=
    ⟨funsIn_mem omega_mem ho.1, hasInjectionIn_funsIn_omega_aleph1_of_ch h⟩
  obtain ⟨X, hx, ht⟩ := codes_small h
  have hp := ho.prod ((ho.countableSets h).union ((basic_small.countableSets h).union hx))
  obtain ⟨g, hg, hs⟩ := (hp.union hf).cofinal
  refine ⟨g, hg, fun b hb x h' ↦ ?_, fun b hb U hu ↦ ?_, fun b hb C hc ↦ ?_,
    fun f h' ↦ hs f (ZFSet.mem_union.mpr (.inr h'))⟩
  · have hd := countable_subset (trans ho.1 hb) ho.1 (isOrdinal_aleph1In.subset_of_mem hb)
      (isCountableIn_of_mem_aleph1In hb) h'
    exact hs _ (ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr
      ⟨hb, ZFSet.mem_union.mpr (.inl hd)⟩))) _ hb
  · have hm := trans ho.1 hb
    have hd := countable_subset (basic_mem hm) (basic_mem ho.1)
      (basic_mono hm ho.1 (isOrdinal_aleph1In.subset_of_mem hb))
      (basic_countable hm (isCountableIn_of_mem_aleph1In hb)) hu
    exact hs _ (ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr
      ⟨hb, ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hd)))⟩))) _ hb
  exact hs _ (ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr
    ⟨hb, ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ht b hb hc))))⟩))) _ hb

end TopologyByExample.Forcing.SplittingLimit.Build
