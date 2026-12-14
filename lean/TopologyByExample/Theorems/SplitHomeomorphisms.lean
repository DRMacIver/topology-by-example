/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.UnequalFactors
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Product actions with independent factors

When all homeomorphisms split into coordinate maps, sharp transitivity passes
to the product. If the first factor has an abelian or torsion homeomorphism group,
the second factor determines whether the product has that property. The same
principle applies to bihomogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.HomeoGroups.SplitsProduct

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The two coordinates uniquely determine the homeomorphism sending one point
to another. -/
theorem sharp (h : SplitsProduct X Y) [UniquelyHomogeneousSpace X]
    [UniquelyHomogeneousSpace Y] : UniquelyHomogeneousSpace (X × Y) where
  out p q := by
    obtain ⟨f, hf, uf⟩ := UniquelyHomogeneousSpace.out p.1 q.1
    obtain ⟨g, hg, ug⟩ := UniquelyHomogeneousSpace.out p.2 q.2
    refine ⟨f.prodCongr g, Prod.ext hf hg, fun e he ↦ ?_⟩
    obtain ⟨a, b, rfl⟩ := h e
    rw [uf a (congrArg Prod.fst he), ug b (congrArg Prod.snd he)]

/-- Commutativity can be checked separately in the two coordinates. -/
theorem abelian_iff (h : SplitsProduct X Y) [Nonempty X] [Nonempty Y]
    [AbelianHomeomorphismGroup X] :
    AbelianHomeomorphismGroup (X × Y) ↔ AbelianHomeomorphismGroup Y := by
  constructor
  · intro ha
    exact (prod_abelian_reflects (X := X) (Y := Y)).2
  intro ha
  constructor
  intro e e'
  obtain ⟨f, g, rfl⟩ := h e
  obtain ⟨f', g', rfl⟩ := h e'
  exact Homeomorph.ext fun p ↦ Prod.ext
    (DFunLike.congr_fun (AbelianHomeomorphismGroup.out f f') p.1)
    (DFunLike.congr_fun (ha.out g g') p.2)

/-- The product of the two periods is a period of the product action. -/
theorem torsion_iff (h : SplitsProduct X Y) [Nonempty X] [Nonempty Y]
    [TorsionHomeomorphismGroup X] :
    TorsionHomeomorphismGroup (X × Y) ↔ TorsionHomeomorphismGroup Y := by
  constructor
  · intro ht
    exact (prod_torsion_reflects (X := X) (Y := Y)).2
  intro ht
  constructor
  intro e
  obtain ⟨f, g, rfl⟩ := h e
  obtain ⟨m, hm, hf⟩ := TorsionHomeomorphismGroup.out f
  obtain ⟨n, hn, hg⟩ := ht.out g
  refine ⟨m * n, Nat.mul_pos hm hn, ?_⟩
  have h₁ : Function.Semiconj Prod.fst (f.prodCongr g) f := fun _ ↦ rfl
  have h₂ : Function.Semiconj Prod.snd (f.prodCongr g) g := fun _ ↦ rfl
  funext p
  apply Prod.ext
  · rw [h₁.iterate_right, Function.iterate_mul, hf, Function.iterate_id]
    rfl
  · rw [h₂.iterate_right, Nat.mul_comm, Function.iterate_mul, hg, Function.iterate_id]
    rfl

/-- Interchanging two points over the same first coordinate requires an
interchange of their second coordinates. -/
theorem bihomogeneous_iff (h : SplitsProduct X Y) [Nonempty X] [BihomogeneousSpace X] :
    BihomogeneousSpace (X × Y) ↔ BihomogeneousSpace Y := by
  constructor
  · intro hb
    constructor
    intro y z
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨e, hy, hz⟩ := hb.out (x, y) (x, z)
    obtain ⟨f, g, rfl⟩ := h e
    exact ⟨g, congrArg Prod.snd hy, congrArg Prod.snd hz⟩
  intro hb
  exact PolishSpaces.prod_bihomogeneous

end TopologyByExample.HomeoGroups.SplitsProduct
