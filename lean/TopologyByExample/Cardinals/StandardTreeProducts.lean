/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Cardinals.StandardLoopCube
public import TopologyByExample.Cardinals.StandardNatPower
public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Cardinals.StandardStoneCompact
public import TopologyByExample.Cardinals.Density
public import TopologyByExample.Spaces.RigidTreeExamples
public import TopologyByExample.Theorems.EventualBounds
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Rigid attachments of the natural power and βℕ

At each level of the tree, requiring child labels above a prescribed
threshold gives an open set. A π-base supplies enough choices of
children to dominate every threshold function. An open dense tree
in either attachment then determines its π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter TopologicalSpace RigidTreeAttachment CardinalCharacteristics

namespace TreeLayer

open Kannan

private def high (g : ℕ → ℕ) : Node → Prop
  | [] => True
  | a :: x => g x.length < a.1 ∧ high g x

private theorem high_open (g : ℕ → ℕ) :
    IsOpen {x : RigidTreeLayer.X | high g x} := by
  apply RigidTreeLayer.isOpen_iff_treeOpen.mpr
  intro x hx
  exact (Kannan.late 0 x (g x.length)).mono (fun _ h ↦ ⟨h, hx⟩)

private theorem at_depth {U : Set RigidTreeLayer.X} (ho : IsOpen U) {x : Node}
    (hx : x ∈ U) {n : ℕ} (hn : x.length ≤ n) : ∃ y : Node, y ∈ U ∧ y.length = n := by
  induction n, hn using Nat.le_induction with
  | base => exact ⟨x, hx, rfl⟩
  | succ n _ ih =>
    obtain ⟨y, hy, he⟩ := ih
    obtain ⟨d, hd⟩ := (RigidTreeLayer.isOpen_iff_treeOpen.mp ho y hy).exists
    exact ⟨d :: y, hd, by simp [he]⟩

private theorem exists_bound {U : Set RigidTreeLayer.X} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ f : ℕ → ℕ, ∀ g, U ⊆ {x | high g x} → g ≤ᶠ[atTop] f := by
  obtain ⟨x, hx⟩ := hne
  have h (n : ℕ) : ∃ m : ℕ, ∀ g, U ⊆ {x | high g x} → List.length x ≤ n → g n ≤ m := by
    by_cases hn : List.length x ≤ n
    · obtain ⟨y, hy, he⟩ := at_depth ho hx hn
      obtain ⟨d, hd⟩ := (RigidTreeLayer.isOpen_iff_treeOpen.mp ho y hy).exists
      refine ⟨d.1, fun g hs _ ↦ ?_⟩
      have hh : high g (d :: y) := hs hd
      rw [← he]
      exact hh.1.le
    exact ⟨0, fun _ _ he ↦ (hn he).elim⟩
  choose f hf using h
  exact ⟨f, fun g hs ↦ (eventually_ge_atTop (List.length x)).mono fun n hn ↦ hf n g hs hn⟩

theorem piWeight_lower : dominatingNumber ≤ piWeight RigidTreeLayer.X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight RigidTreeLayer.X
  choose f hf using fun b : B ↦ exists_bound (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hm, hs⟩ := hr _ (high_open g) ⟨[], trivial⟩
  exact ⟨_, mem_range_self ⟨b, hm⟩, hf ⟨b, hm⟩ g hs⟩

theorem piWeight_eq_piCharacter (X : Type) [TopologicalSpace X] [SeparableSpace X] :
    piWeight X = piCharacter X := by
  rw [piWeight_eq_max_density_piCharacter, density_eq_aleph0_iff.mpr inferInstance,
    max_eq_right (aleph0_le_piCharacter X)]

theorem piCharacter_lower : dominatingNumber ≤ piCharacter RigidTreeLayer.X :=
  piWeight_lower.trans_eq (piWeight_eq_piCharacter _)

theorem piWeight_layer : piWeight RigidTreeLayer.X = piCharacter RigidTreeLayer.X :=
  piWeight_eq_piCharacter _

/-- The open, dense layer retains exactly its π-weight under attachment. -/
theorem piWeight_attachment (Z : Type) [TopologicalSpace Z] [SeparableSpace Z] [Nonempty Z] :
    piWeight (Space Z) = piWeight RigidTreeLayer.X := by
  apply le_antisymm
  · rw [piWeight_le_iff (aleph0_le_piWeight _)]
    obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight RigidTreeLayer.X
    refine ⟨image Space.tree '' B, ⟨?_, ?_⟩, mk_image_le.trans hb⟩
    · rintro _ ⟨U, hu, rfl⟩
      exact ⟨tree_openEmbedding.isOpenMap _ (ho _ hu).1, (ho _ hu).2.image _⟩
    intro U hu hne
    obtain ⟨x, hx⟩ := (tree_dense (Z := Z)).exists_mem_open hu hne
    obtain ⟨V, hv, hs⟩ := hr _ (hu.preimage tree_openEmbedding.continuous) ⟨x, hx⟩
    exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩
  rw [piWeight_eq_piCharacter, piWeight_eq_piCharacter]
  exact piCharacter_le_openEmbedding tree_openEmbedding

private theorem size_attachment (Z : Type) [Infinite Z] : #(Space Z) = #Z := by
  let f : Z ⊕ Tree → Space Z := Sum.elim Space.base Space.tree
  have hf : Function.Surjective f := by
    rintro (z | t)
    · exact ⟨.inl z, rfl⟩
    exact ⟨.inr t, rfl⟩
  apply le_antisymm ((mk_le_of_surjective hf).trans ?_)
    (mk_le_of_injective (f := Space.base) (fun _ _ h ↦ Space.base.inj h))
  rw [mk_sum, lift_id, lift_id, mk_eq_aleph0 Tree, add_eq_left (aleph0_le_mk _) (aleph0_le_mk _)]

theorem size_power : #Power = 2 ^ 𝔠 :=
  (size_attachment _).trans NaturalsContinuumPower.cardinality

theorem extent_power : 𝔠 ≤ extent Power :=
  (continuum_le_extent_of_exists_closed_discrete
    NaturalsContinuumPower.closedDiscreteContinuum).trans
      (extent_le_of_isClosedEmbedding base_closedEmbedding)

theorem pseudocharacter_power : 𝔠 ≤ pseudocharacter Power :=
  NatPower.pseudocharacter_nat.trans (pseudocharacter_le_injection
    base_closedEmbedding.continuous base_closedEmbedding.injective)

theorem tightness_power : 𝔠 ≤ tightness Power :=
  NatPower.tightness_nat.trans (tightness_le_of_isEmbedding base_closedEmbedding.isEmbedding)

theorem piWeight_power : piWeight Power = piCharacter Power := piWeight_eq_piCharacter _

theorem piWeight_power_lower : dominatingNumber ≤ piWeight Power :=
  piWeight_lower.trans_eq (piWeight_attachment _).symm

theorem size_stone : #Stone = 2 ^ 𝔠 := by
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  rw [size_attachment, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

theorem spread_stone : 𝔠 ≤ spread Stone :=
  beta_nat_spread.trans (spread_le_of_isEmbedding base_closedEmbedding.isEmbedding)

theorem pseudocharacter_stone : 𝔠 ≤ pseudocharacter Stone :=
  beta_nat_tightness.trans ((tightness_le_character _).trans
    ((character_le_pseudocharacter_of_compact _).trans (pseudocharacter_le_injection
      base_closedEmbedding.continuous base_closedEmbedding.injective)))

theorem tightness_stone : 𝔠 ≤ tightness Stone :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding base_closedEmbedding.isEmbedding)

theorem piWeight_stone : piWeight Stone = piCharacter Stone := piWeight_eq_piCharacter _

theorem piWeight_stone_lower : dominatingNumber ≤ piWeight Stone :=
  piWeight_lower.trans_eq (piWeight_attachment _).symm

assert_standard_axioms piWeight_lower
assert_standard_axioms piWeight_attachment
assert_standard_axioms size_stone

end TreeLayer

end TopologyByExample.Cardinals.Standard
