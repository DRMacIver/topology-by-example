/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.Action
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A discrete compact-open realisation

Use the second coordinate to mark one point for each nonidentity transformation.
The points converge in the coarse topology, and each translate eventually has
second colour zero. We can therefore retain the sequence in the refinement.
Its compact closure lies in one open set, yet no nonidentity translate does.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.ContactRigid

variable {X G : Type} [Group G] [MulAction G X]

/-- If the identity is the only homeomorphism that maps a compact set into a given open set around
it, then the homeomorphism group is discrete in the compact-open topology, and hence a topological
group. -/
public theorem discrete_of_test [TopologicalSpace X] {K U : Set X} (hk : IsCompact K)
    (hu : IsOpen U) (hs : K ⊆ U)
    (detect : ∀ f : X ≃ₜ X, MapsTo f K U → ∀ x, f x = x) :
    @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X) ∧ CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have : DiscreteTopology (X ≃ₜ X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro e
    have he : ({e} : Set (X ≃ₜ X)) =
        Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K (e.symm ⁻¹' U)} := by
      ext f
      constructor
      · rintro (rfl : f = e)
        intro y hy
        exact (show f.symm (f y) ∈ U by simpa using hs hy)
      · intro hf
        apply Homeomorph.ext
        intro x
        exact e.symm.injective ((detect (f.trans e.symm) hf x).trans (e.symm_apply_apply x).symm)
    rw [he]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hk (hu.preimage e.symm.continuous)).preimage
      continuous_induced_dom
  exact ⟨this, continuous_of_discreteTopology, continuous_of_discreteTopology⟩

/-- A compact set and an open set that detect the identity make the homeomorphism group a
topological group. -/
public theorem discrete_test [TopologicalSpace X] {K U : Set X} (hk : IsCompact K)
    (hu : IsOpen U) (hs : K ⊆ U)
    (detect : ∀ f : X ≃ₜ X, MapsTo f K U → ∀ x, f x = x) :
    CompactOpenHomeoGroup X :=
  (discrete_of_test hk hu hs detect).2

private theorem tests [Countable G] {D : Set X} {c : X → Color} (r : Rich G c D) (x₀ : X) :
    ∃ S : Set X,
      (∀ U ∈ @nhds X (coarse G c) x₀, (S \ U).Finite) ∧
      (∀ g : G, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ S, (c y).2 = 0) ∧
      ∀ g : G, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2 := by
  classical
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat G
  have small (n : ℕ) : (i ⁻¹' Iic n).Finite := (finite_Iic n).preimage hi.injOn
  have pick (g : G) : ∃ y : X, (c y).2 = 0 ∧ (g ≠ 1 → (c (g • y)).2 = 2) ∧
      ∀ h : G, i h < i g → (c (h • y)).1 = (c (h • x₀)).1 ∧ (c (h • y)).2 = 0 := by
    let f (h : G) : Color :=
      ((c (h • x₀)).1, if h = g ∧ g ≠ 1 then 2 else 0)
    obtain ⟨y, _, _, hy⟩ := r (insert 1 (small (i g)).toFinset) f ∅ finite_empty
    refine ⟨y, ?_, ?_, fun h hh ↦ ?_⟩
    · have he := congrArg Prod.snd (hy 1 (Finset.mem_insert_self _ _))
      by_cases hg : g = 1
      · simpa [f, hg] using he
      simpa [f, Ne.symm hg] using he
    · intro hg
      rw [hy g (Finset.mem_insert_of_mem ((small (i g)).mem_toFinset.mpr (le_refl (i g))))]
      simp [f, hg]
    · rw [hy h (Finset.mem_insert_of_mem ((small (i g)).mem_toFinset.mpr hh.le))]
      simp [f, show h ≠ g from fun e ↦ hh.ne (congrArg i e)]
  choose y hy using pick
  refine ⟨range y, ?_, ?_, ?_, fun g hg ↦ ⟨y g, mem_range_self g, (hy g).2.1 hg⟩⟩
  · let := coarse G c
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨t, ht⟩ := coarse_open.mp ho x₀ hx
    apply ((small (t.sup i)).image y).subset
    rintro _ ⟨⟨g, rfl⟩, hg⟩
    refine ⟨g, show i g ≤ t.sup i from le_of_not_gt (fun hn ↦ ?_), rfl⟩
    exact hg (hv (ht fun h hh _ ↦ ((hy g).2.2 h ((Finset.le_sup hh).trans_lt hn)).1))
  · intro h
    apply ((small (i h)).image y).subset
    rintro _ ⟨⟨g, rfl⟩, hg⟩
    exact ⟨g, show i g ≤ i h from le_of_not_gt (fun hn ↦ hg ((hy g).2.2 h hn).2), rfl⟩
  · rintro _ ⟨g, rfl⟩
    exact (hy g).1

/-- Retain a sequence detecting all nonidentity elements in the compact-open topology. -/
public theorem marked_on [Countable G] [Countable X] [Infinite X] {D : Set X} (hd : D.Infinite)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite) :
    ∃ (_ : TopologicalSpace X), T2Space X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      CompactOpenHomeoGroup X := by
  obtain ⟨c, r, sep⟩ := rich_exists G X hd trans fin
  obtain ⟨x, hx⟩ := r.color (0, 0)
  obtain ⟨S, conv, avoid, hs, ht⟩ := tests r x
  obtain ⟨t, ht2, hp, hc, he, _, hk, hu, _⟩ := decorated r sep trans fin x S conv avoid
  refine ⟨t, ht2, hp, hc, he, discrete_test hk hu ?_ ?_⟩
  · rintro y (rfl | hy)
    · change (c y).2 ≠ 2
      rw [hx]
      decide
    change (c y).2 ≠ 2
    rw [hs y hy]
    decide
  intro e hm z
  obtain ⟨g, hg⟩ := he e
  by_cases h : g = 1
  · rw [hg, h, one_smul]
  obtain ⟨y, hy, h2⟩ := ht g h
  have hn : (c (e y)).2 ≠ 2 := hm (.inr hy)
  rw [hg] at hn
  exact (hn h2).elim

/-- A realisation whose compact-open topology on homeomorphisms is discrete. -/
public theorem marked_action (G X : Type) [Group G] [Countable G] [Countable X] [Infinite X]
    [MulAction G X]
    (trans : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v)
    (fin : ∀ g : G, g ≠ 1 → {x : X | g • x = x}.Finite) :
    ∃ (_ : TopologicalSpace X), T2Space X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      CompactOpenHomeoGroup X := by
  have h := of_two trans
  exact marked_on infinite_univ h fun g hg ↦ (fin g hg).subset fun _ hx ↦ hx.2

end TopologyByExample.ContactRigid
