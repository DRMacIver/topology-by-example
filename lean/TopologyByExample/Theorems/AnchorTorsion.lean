/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Anchor
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWCompact1D

/-!
# Fundamental group torsion in the extension indexed by countable subsets

A homotopy between two original loops projects back to a homotopy in the
original space because the square is sequential.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Anchor

variable {X : Type} [TopologicalSpace X] [T2Space X] [SequentialSpace X] (o : X)

/-- Projecting homotopies shows that inclusion induces an injection. -/
theorem injective_piOne (x : X) :
    Function.Injective (FundamentalGroup.map ⟨old o, (old_embedding o).continuous⟩ x) := by
  rintro ⟨a⟩ ⟨b⟩ hab
  replace hab := congrArg CategoryTheory.End.asHom hab
  congr 1
  induction a using Path.Homotopic.Quotient.ind with | mk p =>
  induction b using Path.Homotopic.Quotient.ind with | mk q =>
  have hh : (p.map (old_embedding o).continuous).Homotopic
      (q.map (old_embedding o).continuous) := Path.Homotopic.Quotient.exact hab
  obtain ⟨H⟩ := hh
  exact Path.Homotopic.Quotient.eq.mpr ⟨{
    toFun := down o ∘ H
    continuous_toFun := continuous_down o H.continuous
    map_zero_left := fun t ↦ congrArg (down o) (H.apply_zero t)
    map_one_left := fun t ↦ congrArg (down o) (H.apply_one t)
    prop' := fun s t ht ↦ congrArg (down o) (H.prop' s t ht)
  }⟩

/-- Torsion-freeness of the fundamental groups descends to the original space. -/
theorem torsionFree [h : TorsionFreeFundamentalGroupSpace (Space o)] :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  apply injective_piOne o x
  rw [map_one]
  exact h.out _ _ n hn (by rw [← map_pow, hg, map_one])

end TopologyByExample.Anchor
