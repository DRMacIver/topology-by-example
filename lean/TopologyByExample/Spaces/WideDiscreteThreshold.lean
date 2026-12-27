/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteScale
public import TopologyByExample.Spaces.WideDiscreteSmall
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# The bounding number is the exact threshold for the α-properties of powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.WideDiscrete

open Cardinal CardinalCharacteristics

variable {I X : Type} [TopologicalSpace X]

open Scale

/-- A diagonal through infinitely many rows bounds the whole family. -/
theorem eventual_bound {a b : X} {V : Set X} (hb : V ∈ 𝓝 b) (ha : a ∉ V)
    {F : Set (ℕ → ℕ)} {e : I → Index F} (he : Surjective e)
    {l k : ℕ → ℕ} (hl : StrictMono l)
    (ht : Tendsto (fun m ↦ entry a b e (l m) (k m)) atTop (𝓝 fun _ ↦ b)) :
    IsEventuallyBounded F := by
  classical
  refine ⟨k, fun f hf ↦ ?_⟩
  obtain ⟨i, hi⟩ := he (.inr ⟨f, hf⟩)
  filter_upwards [(tendsto_pi_nhds.mp ht i).eventually hb] with m hm
  by_contra! hn
  have hs : test (l m) (k m) (e i) := by
    rw [hi]
    exact ⟨m, hl.id_le m, hn.le⟩
  change entry a b e (l m) (k m) i ∈ V at hm
  rw [entry, ite_eq_left hs] at hm
  exact ha hm

/-- A nonempty proper open set in the factor suffices for the obstruction. -/
theorem obstruction_four {a b : X} {V : Set X} (hb : V ∈ 𝓝 b) (ha : a ∉ V)
    (hi : boundingNumber ≤ #I) : ¬Alpha.Space .four (I → X) := by
  classical
  obtain ⟨F, hf, hs⟩ := exists_unbounded_cardinal_eq
  have hc : #(Index F) ≤ #I := by
    rw [Index, mk_sum, lift_id, lift_id, hs, Cardinal.add_eq_right
      aleph0_lt_boundingNumber.le (mk_le_aleph0.trans aleph0_lt_boundingNumber.le)]
    exact hi
  obtain ⟨u⟩ := hc
  let e := invFun u
  have he : Surjective e := invFun_surjective u.injective
  have h : a ≠ b := by rintro rfl; exact ha (mem_of_mem_nhds hb)
  intro hd
  obtain ⟨l, k, hl, ht⟩ := diagonal hd (distinct h he) (tends a b e)
  exact hf (eventual_bound hb ha he hl ht)

/-- All five α-properties fail at and above the bounding number. -/
theorem not_four [T0Space X] [Nontrivial X] (h : boundingNumber ≤ #I) :
    ¬Alpha.Space .four (I → X) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨V, ho, ⟨ha, hb⟩ | ⟨hb, ha⟩⟩ := exists_isOpen_xor_mem hab
  · exact obstruction_four (ho.mem_nhds ha) hb h
  exact obstruction_four (ho.mem_nhds hb) ha h

/-- The upper and lower bounds agree for nontrivial first countable T₀ factors. -/
theorem alpha_iff [T0Space X] [Nontrivial X] [FirstCountableTopology X] (k : Alpha.Kind) :
    Alpha.Space k (I → X) ↔ #I < boundingNumber := by
  constructor
  · intro hk
    refine lt_of_not_ge fun h ↦ not_four (X := X) h ?_
    cases k with
    | one => exact Alpha.three_four (Alpha.two_three (Alpha.one_two hk))
    | half => exact Alpha.three_four (Alpha.two_three (Alpha.half_two hk))
    | two => exact Alpha.three_four (Alpha.two_three hk)
    | three => exact Alpha.three_four hk
    | four => exact hk
  intro h
  have ho : Alpha.Space .one (I → X) := alpha_one h
  cases k with
  | one => exact ho
  | half => exact Alpha.one_half ho
  | two => exact Alpha.one_two ho
  | three => exact Alpha.two_three (Alpha.one_two ho)
  | four => exact Alpha.three_four (Alpha.two_three (Alpha.one_two ho))

end TopologyByExample.WideDiscrete
