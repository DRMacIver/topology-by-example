/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitRestrictions
import TopologyByExample.Theorems.TinyBundle063
import Mathlib.Tactic.TypeStar

/-!
# Countably many points meeting all translates

For a nonempty open set in a space with commuting homeomorphisms,
a countable cover of its orbit saturation by translates gives a countable
set meeting every translate. Apply this to local π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrbitRestrictions

variable {X : Type*} [TopologicalSpace X] [AbelianHomeomorphismGroup X]

private theorem meet_translates
    (hl : ∀ S : Set X, IsOpen S → (∀ (g : X ≃ₜ X) x, x ∈ S ↔ g x ∈ S) → IsLindelof S)
    (B : Set X) (ho : IsOpen B) (hn : B.Nonempty) :
    ∃ D : Set X, D.Countable ∧ ∀ g : X ≃ₜ X, (D ∩ g '' B).Nonempty := by
  let V (t : X ≃ₜ X) := t ⁻¹' B
  have hv (t : X ≃ₜ X) : IsOpen (V t) := ho.preimage t.continuous
  have hi (g : X ≃ₜ X) (x : X) : x ∈ ⋃ t, V t ↔ g x ∈ ⋃ t, V t := by
    simp only [mem_iUnion, V, mem_preimage]
    constructor
    · rintro ⟨t, ht⟩
      exact ⟨g.symm.trans t, by simpa⟩
    · rintro ⟨t, ht⟩
      exact ⟨g.trans t, ht⟩
  obtain ⟨t, ht⟩ := (hl _ (isOpen_iUnion hv) hi).indexed_countable_subcover V hv subset_rfl
  obtain ⟨p, hp⟩ := hn
  refine ⟨range fun n ↦ t n p, countable_range _, fun g ↦ ?_⟩
  have hm : g.symm p ∈ ⋃ s, V s := mem_iUnion.mpr ⟨g, by simpa [V]⟩
  obtain ⟨n, h⟩ := mem_iUnion.mp (ht hm)
  refine ⟨t n p, mem_range_self n, t n (g.symm p), h, ?_⟩
  have hc := congrArg (fun u : X ≃ₜ X ↦ u (g.symm p))
    (AbelianHomeomorphismGroup.out (t n) g)
  change g (t n (g.symm p)) = t n (g (g.symm p)) at hc
  simpa using hc

variable [CountablePiCharacter X]

/-- Countably many orbits and Lindelöfness of all open invariant sets
suffice for separability. -/
theorem separable_of_invariant
    (hl : ∀ S : Set X, IsOpen S → (∀ (g : X ≃ₜ X) x, x ∈ S ↔ g x ∈ S) → IsLindelof S)
    (A : Set X) (ha : A.Countable) (hrep : ∀ x, ∃ a ∈ A, ∃ g : X ≃ₜ X, g a = x) :
    SeparableSpace X := by
  have := ha.to_subtype
  choose B hb using fun a : A ↦ PiBounds.local_family a.val
  choose D hd hm using fun (a : A) (n : ℕ) ↦ meet_translates hl (B a n)
    ((hb a).1 _ (mem_range_self n)).1 ((hb a).1 _ (mem_range_self n)).2
  refine ⟨⋃ a, ⋃ n, D a n, countable_iUnion fun a ↦ countable_iUnion (hd a),
    dense_iff_inter_open.mpr fun U hu hne ↦ ?_⟩
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, ha, g, rfl⟩ := hrep x
  let b : A := ⟨a, ha⟩
  obtain ⟨_, ⟨n, rfl⟩, hs⟩ := (hb b).2 (g ⁻¹' U) (hu.preimage g.continuous) hx
  obtain ⟨y, hy, hz⟩ := hm b n g
  exact ⟨y, image_subset_iff.mpr hs hz, mem_iUnion₂.mpr ⟨b, n, hy⟩⟩

/-- Hereditary Lindelöfness applies to the open unions of finitely many orbits. -/
theorem separable_finite [FinitelyManyOrbitsSpace X] [HereditarilyLindelofSpace X] :
    SeparableSpace X := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  refine separable_of_invariant (fun S _ _ ↦ HereditarilyLindelofSpace.isLindelof S)
    (range fun q : Quotient (homeoOrbitSetoid X) ↦ q.out) (countable_range _) fun x ↦ ?_
  let q := Quotient.mk (homeoOrbitSetoid X) x
  exact ⟨q.out, mem_range_self q, Quotient.exact (Quotient.out_eq q)⟩

/-- Open orbits in a Lindelöf space form a countable clopen partition. -/
theorem separable_open [OpenOrbitsSpace X] [LindelofSpace X] : SeparableSpace X := by
  obtain ⟨A, ha, hc⟩ := isLindelof_univ.elim_countable_subcover _ (OpenOrbitsSpace.out (X := X))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, Homeomorph.refl X, rfl⟩)
  refine separable_of_invariant
    (fun _ _ hi ↦ (CdhOrbits.isClopen_of_invariant hi).isClosed.isLindelof)
    A ha fun x ↦ ?_
  obtain ⟨a, h, g, hg⟩ := mem_iUnion₂.mp (hc (mem_univ x))
  exact ⟨a, h, g, hg⟩

end TopologyByExample.OrbitRestrictions
