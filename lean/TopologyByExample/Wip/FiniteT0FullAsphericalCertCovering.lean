/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.CoveringAspherical
public import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Coverings of finite posets

A monotone map `p : α → β` of posets with the upper-set topology is a covering map when it maps
each principal upper set `Ici a` (the minimal open neighbourhood of `a`) bijectively and
order-isomorphically onto `Ici (p a)`, and each principal lower set `Iic a` (the closure of `a`)
bijectively onto `Iic (p a)`. Then the fibre over `b` is an antichain, and the open set
`Ici b` is evenly covered by the disjoint open sets `Ici a` for `a` in the fibre. The condition
is a finite check, so it is decidable for finite posets.

A covering map induces bijections on the homotopy groups `π_n` for `n ≥ 2`, so a surjective
covering transfers asphericity in both directions.

## Main results

* `TopologyByExample.FinitePoset.IsOrderCovering`: the order-theoretic covering condition.
* `TopologyByExample.FinitePoset.IsOrderCovering.isCoveringMap`: such a map is a covering map.
* `TopologyByExample.FinitePoset.IsOrderCovering.asphericalSpace_iff`: along a surjective covering
  the total space is aspherical exactly when the base is.

## References

* A. Hatcher, *Algebraic Topology*, Proposition 4.1 (a covering projection induces
  isomorphisms on `π_n` for `n ≥ 2`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset

universe u v

section Order

variable {α : Type u} {β : Type v} [PartialOrder α] [PartialOrder β]

/-- The order-theoretic covering condition: `p` is monotone, maps each principal upper set
`Ici a` bijectively onto `Ici (p a)` reflecting the order, and maps each principal lower set
`Iic a` bijectively onto `Iic (p a)`. -/
def IsOrderCovering (p : α → β) : Prop :=
  (∀ a b, a ≤ b → p a ≤ p b) ∧
    (∀ a x y, a ≤ x → a ≤ y → p x ≤ p y → x ≤ y) ∧
    (∀ a c, p a ≤ c → ∃ x, a ≤ x ∧ p x = c) ∧
    (∀ a x y, x ≤ a → y ≤ a → p x = p y → x = y) ∧
    (∀ a c, c ≤ p a → ∃ x, x ≤ a ∧ p x = c)

instance [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β] [DecidableLE α]
    [DecidableLE β] (p : α → β) : Decidable (IsOrderCovering p) := by
  unfold IsOrderCovering
  infer_instance

namespace IsOrderCovering

variable {p : α → β} (hp : IsOrderCovering p)
include hp

theorem monotone : Monotone p := fun a b ↦ hp.1 a b

theorem injOn_Ici (a : α) : InjOn p (Ici a) := fun x hx y hy hxy ↦
  le_antisymm (hp.2.1 a x y hx hy hxy.le) (hp.2.1 a y x hy hx hxy.ge)

theorem surjOn_Ici (a : α) : SurjOn p (Ici a) (Ici (p a)) := fun c hc ↦ hp.2.2.1 a c hc

theorem eq_of_le_of_le (z : α) {x y : α} (hx : x ≤ z) (hy : y ≤ z) (hxy : p x = p y) : x = y :=
  hp.2.2.2.1 z x y hx hy hxy

theorem exists_le_of_le (a : α) {c : β} (hc : c ≤ p a) : ∃ x, x ≤ a ∧ p x = c :=
  hp.2.2.2.2 a c hc

theorem eq_of_le_of_fiber {x y : α} (hxy : x ≤ y) (h : p x = p y) : x = y :=
  hp.eq_of_le_of_le y hxy le_rfl h

end IsOrderCovering

end Order

section Topology

private theorem isOpen_Ici {γ : Type*} [PartialOrder γ] [TopologicalSpace γ]
    [Topology.IsUpperSet γ] (a : γ) : IsOpen (Ici a) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)

variable {α : Type u} {β : Type v} [PartialOrder α] [PartialOrder β] [TopologicalSpace α]
  [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β]

namespace IsOrderCovering

variable {p : α → β} (hp : IsOrderCovering p)
include hp

omit [TopologicalSpace β] [Topology.IsUpperSet β] in
theorem discreteTopology_fiber (b : β) : DiscreteTopology (p ⁻¹' {b}) := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  have : ({x} : Set (p ⁻¹' {b})) = Subtype.val ⁻¹' Ici x.val := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_Ici]
    refine ⟨fun h ↦ h ▸ le_rfl, fun h ↦ Subtype.ext ?_⟩
    exact (hp.eq_of_le_of_fiber h (x.property.trans y.property.symm)).symm
  rw [this]
  exact (isOpen_Ici _).preimage continuous_subtypeVal

/-- A map of posets satisfying the order covering condition is a covering map for the
upper-set topologies. -/
theorem isCoveringMap : IsCoveringMap p := by
  intro b
  have := hp.discreteTopology_fiber b
  cases isEmpty_or_nonempty (p ⁻¹' {b}) with
  | inl hempty =>
    refine IsEvenlyCovered.of_preimage_eq_empty _ ((isOpen_Ici b).mem_nhds le_rfl) ?_
    refine eq_empty_of_forall_notMem fun c hc ↦ ?_
    obtain ⟨x, -, hx⟩ := hp.exists_le_of_le c hc
    exact hempty.false ⟨x, hx⟩
  | inr hne =>
    obtain ⟨i₀⟩ := id hne
    have : Nonempty (β → α) := ⟨fun _ ↦ i₀.val⟩
    refine IsEvenlyCovered.of_trivialization (t := (isOpen_Ici b).trivializationDiscrete
      (fun i : p ⁻¹' {b} ↦ Ici i.val) (Ici b) ?_ ?_ ?_ ?_ ?_) (show b ∈ Ici b from le_rfl)
    · intro i W hW
      have hi : p i.val = b := i.property
      rw [Topology.IsUpperSet.isOpen_iff_isUpperSet, Topology.IsUpperSet.isOpen_iff_isUpperSet]
      constructor
      · rintro hWu x y hxy ⟨hx, hix⟩
        exact ⟨hWu (hp.monotone hxy) hx, hix.trans hxy⟩
      · intro h c c' hcc' hc
        have hbc : p i.val ≤ c := by rw [hi]; exact hW hc
        obtain ⟨x, hix, rfl⟩ := hp.surjOn_Ici i.val hbc
        obtain ⟨y, hiy, rfl⟩ := hp.surjOn_Ici i.val (hbc.trans hcc')
        exact (h (hp.2.1 i.val x y hix hiy hcc') ⟨hc, hix⟩).1
    · exact fun i ↦ hp.injOn_Ici i.val
    · intro i
      have hi : p i.val = b := i.property
      simpa only [hi] using hp.surjOn_Ici i.val
    · intro i j hij
      refine Set.disjoint_left.mpr fun z hi hj ↦ hij (Subtype.ext ?_)
      exact hp.eq_of_le_of_le z hi hj (i.property.trans j.property.symm)
    · intro c hc
      obtain ⟨x, hxc, hx⟩ := hp.exists_le_of_le c hc
      exact mem_iUnion.mpr ⟨⟨x, hx⟩, hxc⟩

/-- Asphericity of the base passes to the total space. -/
theorem asphericalSpace [AsphericalSpace β] : AsphericalSpace α :=
  asphericalSpace_of_isCoveringMap hp.isCoveringMap

end IsOrderCovering

end Topology

section SameUniverse

variable {α β : Type u} [PartialOrder α] [PartialOrder β] [TopologicalSpace α]
  [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β]

namespace IsOrderCovering

variable {p : α → β} (hp : IsOrderCovering p)
include hp

/-- An order covering induces bijections of `π_n` for `n ≥ 2`. -/
noncomputable def homotopyGroupEquiv (a : α) {n : ℕ} (hn : 2 ≤ n) :
    HomotopyGroup.Pi n α a ≃ HomotopyGroup.Pi n β (p a) :=
  CWComplexes.coveringHomotopyGroupEquiv hp.isCoveringMap a hn

/-- Asphericity of the total space of a surjective covering passes to the base. -/
theorem asphericalSpace_of_surjective (hs : Function.Surjective p) [h : AsphericalSpace α] :
    AsphericalSpace β where
  out b n hn := by
    obtain ⟨a, rfl⟩ := hs b
    have := h.out a n hn
    exact (hp.homotopyGroupEquiv a hn).symm.injective.subsingleton

/-- Along a surjective order covering, the total space is aspherical exactly when the base
is. -/
theorem asphericalSpace_iff (hs : Function.Surjective p) :
    AsphericalSpace α ↔ AsphericalSpace β :=
  ⟨fun _ ↦ hp.asphericalSpace_of_surjective hs, fun _ ↦ hp.asphericalSpace⟩

end IsOrderCovering

end SameUniverse

end TopologyByExample.FinitePoset
