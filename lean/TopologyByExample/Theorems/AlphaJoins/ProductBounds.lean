/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.Products
public import TopologyByExample.Theorems.AlphaJoins.HalfProduct
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Separate cardinal bounds for the different kinds of factors

Below 𝔟 one can use α₁ factors freely, below 𝔥 one can also use
α₁.₅ factors and below 𝔱 one can use arbitrary α₂ or α₃ factors.
The bounds count only the factors requiring the respective step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]
    {k : Kind}

private theorem card_restrict {P Q : I → Prop} :
    #{i : {i // P i} | Q i} ≤ #{i | Q i} := by
  let e (i : {i : {i // P i} | Q i}) : {i | Q i} := ⟨i.val.val, i.property⟩
  refine mk_le_of_injective (f := e) fun _ _ h ↦ Subtype.ext (Subtype.ext ?_)
  exact congrArg (Subtype.val : {i | Q i} → I) h

private theorem bound_failures (hk : k = .one ∨ k = .half) :
    #{i | ¬Space k (Y i)} ≤ #{i : I | NontrivialTopology (Y i)} := by
  apply mk_le_mk_of_subset
  intro i hi
  rcases TopologicalSpace.indiscrete_or_nontrivial (Y i) with h | h
  · exfalso
    have ho : Space .one (Y i) := by
      constructor
      intro x s hs _
      exact ⟨⋃ n, s n, Subset.rfl, countable_iUnion (fun n ↦ (hs n).1),
        (hs 0).2.1.mono (subset_iUnion s 0), fun U hu ↦ by
          rw [IndiscreteTopology.nhds_eq, mem_top] at hu
          simp [hu], fun n ↦ finite_empty.subset fun _ hz ↦
            (hz.2 (mem_iUnion.mpr ⟨n, hz.1⟩)).elim⟩
    rcases hk with rfl | rfl
    · exact hi ho
    exact hi (one_half ho)
  exact h

/-- Products of α₁.₅ spaces preserve α₂ under separate bounds on
the non-indiscrete factors and those failing α₁. -/
theorem two_pi_of_half_of_bounds
    (hb : #{i : I | NontrivialTopology (Y i)} < boundingNumber)
    (hh : #{i | ¬Space .one (Y i)} < distributivityNumber)
    (h : ∀ i, Space .half (Y i)) : Space .two (∀ i, Y i) := by
  classical
  refine (space_iff (Homeomorph.piEquivPiSubtypeProd (fun i ↦ Space .one (Y i)) Y)).mpr ?_
  have ho := one_pi_of_small (Y := fun i : {i // Space .one (Y i)} ↦ Y i)
    (card_restrict.trans_lt hb) (fun i ↦ i.property)
  exact two_prod (half_two (one_half ho))
    (two_pi_of_half_of_lt_distributivity hh fun i ↦ h i)

/-- A product theorem for α₂ and α₃. The three bounds count
non-indiscrete factors, failures of α₁ and failures of α₁.₅,
respectively. -/
theorem two_three_pi_of_bounds (hk : k = .two ∨ k = .three)
    (hb : #{i : I | NontrivialTopology (Y i)} < boundingNumber)
    (hh : #{i | ¬Space .one (Y i)} < distributivityNumber)
    (ht : #{i | ¬Space .half (Y i)} < towerNumber)
    (h : ∀ i, Space k (Y i)) : Space k (∀ i, Y i) := by
  classical
  refine (space_iff (Homeomorph.piEquivPiSubtypeProd (fun i ↦ Space .half (Y i)) Y)).mpr ?_
  have h2 := two_pi_of_half_of_bounds (Y := fun i : {i // Space .half (Y i)} ↦ Y i)
    (card_restrict.trans_lt hb) (card_restrict.trans_lt hh) (fun i ↦ i.property)
  have h' := two_three_pi_of_lt_tower (Y := fun i : {i // ¬Space .half (Y i)} ↦ Y i)
    ht hk fun i ↦ h i
  rcases hk with rfl | rfl
  · exact two_prod h2 h'
  exact three_prod (two_three h2) h'

variable [Nonempty (∀ i, Y i)]

/-- If 𝔱 = 𝔟, a nonempty product has α₂ or α₃ precisely when
every factor does and fewer than 𝔟 factors are non-indiscrete. -/
theorem two_three_pi_iff_of_tower_eq (hk : k = .two ∨ k = .three)
    (he : towerNumber = boundingNumber) :
    Space k (∀ i, Y i) ↔ (∀ i, Space k (Y i)) ∧
      #{i : I | NontrivialTopology (Y i)} < boundingNumber := by
  constructor
  · intro h
    refine ⟨of_pi h, small_of_four_pi ?_⟩
    rcases hk with rfl | rfl
    · exact three_four (two_three h)
    exact three_four h
  rintro ⟨h, hb⟩
  have ht := hb.trans_eq he.symm
  exact two_three_pi_of_bounds hk hb
    ((bound_failures (.inl rfl)).trans_lt (ht.trans_le towerNumber_le_distributivityNumber))
    ((bound_failures (.inr rfl)).trans_lt ht) h

/-- When 𝔥 = 𝔟, a nonempty product of α₁.₅ spaces has α₂
precisely when fewer than 𝔟 factors are non-indiscrete. -/
theorem two_pi_of_half_iff_of_distributivity_eq (he : distributivityNumber = boundingNumber)
    (h : ∀ i, Space .half (Y i)) :
    Space .two (∀ i, Y i) ↔ #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
  ⟨fun h ↦ small_of_four_pi (three_four (two_three h)), fun hb ↦
    two_pi_of_half_of_bounds hb ((bound_failures (.inl rfl)).trans_lt (hb.trans_eq he.symm)) h⟩

end TopologyByExample.Alpha
