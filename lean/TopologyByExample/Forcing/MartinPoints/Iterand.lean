/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinPoints.Orders
public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
import TopologyByExample.Forcing.PartitionForcing.SmallSets

/-!
# Scheduling all small ccc orders

The order at a stage is given by one formula. It reads the named
subset of the square of the ground ordinal, and tests boundedness
of antichains in the intermediate model. Conditions are subsets of
the fixed ordinal, so their nice names are small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MartinPoints

open TransitiveModel ProperIteration PartitionForcing

/-- Read the table at the current filter and test every valid reading. -/
def form (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ρ 0 ∈ ρ 2 ∧ ρ 1 ∈ ρ 2 ∧ ∀ R ∈ V, R ⊆ ρ 3 →
    (∀ z ∈ ρ 3, z ∈ R ↔ ∃ q ∈ ρ 10, ZFSet.pair q z ∈ ρ 9) →
      BoundedPreorder V (ρ 2) R → ZFSet.pair (ρ 0) (ρ 1) ∈ R

theorem pure_form : PureFormula form.{u} :=
  (PureDelta0.mem 0 2).toPureFormula.and ((PureDelta0.mem 1 2).toPureFormula.and
    (.all ((PureDelta0.subset 0 4).toPureFormula.imp
      ((PureDelta0.ball 4 ((PureDelta0.mem 0 1).iff
        (.bex 12 (.pair_mem 0 1 12)))).toPureFormula.imp
      ((pureFormula_boundedPreorder' 0 3).imp (PureDelta0.pair_mem 1 2 0).toPureFormula)))))

/-- The ground ordinal and its square. -/
def parameters (W : ZFSet.{u}) (i : ℕ) : ZFSet.{u} :=
  if i = 3 then ZFSet.prod W W else W

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W c g : ZFSet.{u}}

theorem form_iff (hw : W ∈ V) (h0 : ∅ ∈ W) (hc : c ∈ V) (hg : g ∈ V)
    (x y : ZFSet.{u}) :
    form V (Iterand.assign (parameters W) c g x y) ↔ (poset hw h0 hc hg).Le x y := by
  change (x ∈ W ∧ y ∈ W ∧ ∀ R ∈ V, R ⊆ ZFSet.prod W W →
    (∀ z ∈ ZFSet.prod W W, z ∈ R ↔ ∃ q ∈ g, ZFSet.pair q z ∈ c) →
      BoundedPreorder V W R → ZFSet.pair x y ∈ R) ↔ ZFSet.pair x y ∈ chooseOrder V W c g
  constructor
  · rintro ⟨hx, hy, h⟩
    unfold chooseOrder
    split
    · exact h _ (read_mem hw hc hg) ZFSet.sep_subset
        (fun _ hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)) ‹_›
    · exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  · intro h
    obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (chooseOrder_sub h)
    refine ⟨hx, hy, fun R _ hs he hr ↦ ?_⟩
    have heq : R = read W c g := ZFSet.ext fun z ↦ Iff.trans
      ⟨fun hz ↦ ⟨hs hz, (he z (hs hz)).mp hz⟩, fun hz ↦ (he z hz.1).mpr hz.2⟩ ZFSet.mem_sep.symm
    subst R
    rwa [chooseOrder, ite_eq_left hr] at h

/-- A varying order on the fixed set of countable ordinals. -/
def described (V : Set ZFSet.{u}) [TransitiveModel V] : Iterand.Described V where
  form := form
  par := parameters (aleph1In V)
  X := aleph1In V
  one := ∅
  pure := pure_form
  par_mem i := by
    unfold parameters
    split
    · exact prod_mem aleph1In_mem aleph1In_mem
    · exact aleph1In_mem
  X_mem := aleph1In_mem
  one_mem := empty_mem _
  one_subset := ZFSet.empty_subset _
  poset _ _ hN _ _ hc hg := poset (hN aleph1In_mem) (omega_subset_aleph1In ZFSet.omega_zero) hc hg
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ _ _ _ _ _ _ hx := isOrdinal_aleph1In.isTransitive _ hx
  form_iff _ _ hN _ _ hc hg x _ y _ :=
    form_iff (hN aleph1In_mem) (omega_subset_aleph1In ZFSet.omega_zero) hc hg x y

variable {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iterands responding to the bookkeeping entries. -/
abbrev schedule : CSIterSpec M (aleph2In M.carrier) := (described M.carrier).spec hb

theorem supplies_pic : Supplies (schedule hb) fun N Q ↦ IsPicIn N.carrier Q :=
  (described M.carrier).supplies_spec hb fun _ hN _ _ hc hg ↦
    pic (hN aleph1In_mem) (omega_subset_aleph1In ZFSet.omega_zero) hc hg
      (aleph1In_subset_of_subset hN)

theorem small_names : Iterand.HasSmallNames (schedule hb) := by
  intro _ _ hcc hs
  have hw := aleph1In_mem (M := M.carrier)
  have h := aleph1In_mem_heredCardLtIn (aleph2In_mem (M := M.carrier)) isCardinalIn_aleph2In
    aleph1In_mem_aleph2In
  exact (described M.carrier).names_small hcc hs (fun _ ha ↦ small_trans h ha)
    (hasInjectionIn_refl hw)

end TopologyByExample.Forcing.MartinPoints
