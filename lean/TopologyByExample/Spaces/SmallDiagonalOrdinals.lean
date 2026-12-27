/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.OrdinalFirstCountable
public import TopologyByExample.Spaces.LongRay

/-!
# Small diagonals on ordinals and long rays

The successive pairs of countable ordinals yield a diagonal limit point
in the closure of every uncountable subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- An uncountable family of successive pairs of countable ordinals
contains a sequence converging to the diagonal. -/
theorem OmegaOne.not_smallDiagonal : ¬ SmallDiagonal OmegaOne := by
  let p (x : OmegaOne) := (x, Order.succ x)
  have hu : ¬ (range p).Countable := by
    intro hc
    apply not_countable_univ (α := OmegaOne)
    apply (hc.image Prod.fst).mono
    intro x _
    exact ⟨p x, mem_range_self x, rfl⟩
  intro h
  obtain ⟨T, ht, htu, ho⟩ := SmallDiagonal.iff_on.mp h (range p) (by
    rintro _ ⟨x, rfl⟩
    exact (Order.lt_succ x).ne) hu
  have hb : ¬ BddAbove (p ⁻¹' T) := by
    rintro ⟨x, hx⟩
    apply htu
    refine ((countable_Iic x).image p).mono fun z hz ↦ ?_
    obtain ⟨y, rfl⟩ := ht hz
    exact ⟨y, hx (show y ∈ p ⁻¹' T from hz), rfl⟩
  rw [not_bddAbove_iff] at hb
  choose f hf hlt using hb
  let c (n : ℕ) : OmegaOne := Nat.rec (f ⊥) (fun _ x ↦ f x) n
  have hc : StrictMono c := strictMono_nat_of_lt_succ fun n ↦ hlt (c n)
  have hl := tendsto_atTop_ciSup hc.monotone (bddAbove_of_countable (countable_range c))
  have hs : Tendsto (fun n ↦ Order.succ (c n)) atTop (𝓝 (⨆ n, c n)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hl (hl.comp (tendsto_add_atTop_nat 1))
      (fun n ↦ Order.le_succ (c n)) fun n ↦ Order.succ_le_of_lt (hlt (c n))
  have hm (n : ℕ) : p (c n) ∈ closure T := by
    apply subset_closure
    cases n <;> exact hf _
  exact ho (isClosed_closure.mem_of_tendsto (hl.prodMk_nhds hs) (.of_forall hm)) rfl

namespace SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

private theorem countable_of_countable_initial [LinearOrder X] [WellFoundedLT X] [OrderTopology X]
    (h : SmallDiagonal X) (hi : ∀ x : X, (Iic x).Countable) : Countable X := by
  by_contra hn
  have : Uncountable X := not_countable_iff.mp hn
  obtain ⟨e⟩ := orderIso_of_countable_initial hi OmegaOne.countable_Iic
  exact OmegaOne.not_smallDiagonal ((invariant e.toHomeomorph).mp h)

/-- An ordinal space with small diagonal is countable. -/
theorem countable_of_ordinal [ho : OrdinalTopologySpace X] (h : SmallDiagonal X) :
    Countable X := by
  obtain ⟨_, _, _⟩ := ho.out
  by_cases hc : ∀ x : X, (Iic x).Countable
  · exact countable_of_countable_initial h hc
  obtain ⟨x, hx, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := X))
    {x : X | ¬ (Iic x).Countable} (not_forall.mp hc)
  exfalso
  apply hx
  rw [← insert_Iio]
  apply Set.Countable.insert
  have : OrderTopology (Iio x) := orderTopology_of_ordConnected
  apply countable_coe_iff.mp
  refine countable_of_countable_initial (of_injective continuous_subtypeVal
    Subtype.val_injective h) fun y ↦ ?_
  have hy : (Iic y.val).Countable := by
    by_contra hn
    exact hmin y.val hn y.property
  exact (hy.preimage Subtype.val_injective).mono fun _ hz ↦ hz

end SmallDiagonal

/-- The countable ordinals embed in the long ray. -/
theorem LongRay.not_smallDiagonal : ¬ SmallDiagonal LongRay :=
  fun h ↦ OmegaOne.not_smallDiagonal (SmallDiagonal.of_injective continuous_ofOmegaOne
    strictMono_ofOmegaOne.injective h)

/-- The positive countable ordinals embed in the open long ray. -/
theorem OpenLongRay.not_smallDiagonal : ¬ SmallDiagonal OpenLongRay := by
  intro h
  have hi : Function.Injective ofIoi := fun _ _ he ↦ Subtype.ext
    (LongRay.strictMono_ofOmegaOne.injective (congrArg Subtype.val he))
  have : OrdinalTopologySpace (Ioi (⊥ : OmegaOne)) :=
    ⟨⟨inferInstance, inferInstance, orderTopology_of_ordConnected⟩⟩
  have hc := countable_coe_iff.mp (SmallDiagonal.countable_of_ordinal
    (SmallDiagonal.of_injective isInducing_ofIoi.continuous hi h))
  exact not_countable_univ (α := OmegaOne)
    ((OmegaOne.countable_Iic ⊥).union hc |>.mono fun x _ ↦ le_or_gt x ⊥)

end TopologyByExample
