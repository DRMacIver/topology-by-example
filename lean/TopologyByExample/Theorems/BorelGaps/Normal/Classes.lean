/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Ideals

/-!
# Generation from FIN on the natural numbers

These two closure constructions use exactly the finite-set ideal on
the natural numbers as their starting point. The first permits both
finite and countably infinite nonempty sums, as in Guevara and Uzcátegui,
*Fréchet Borel ideals with Borel orthogonal*, §§2–3. The second permits
only sums indexed by the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Separation

/-- Generation from FIN by orthogonals, bijections and nonempty finite
or countably infinite direct sums. -/
inductive FromFin : {X : Type} → Set (Set X) → Prop where
  /-- Start with the finite subsets of the natural numbers. -/
  | fin : FromFin {A : Set ℕ | A.Finite}
  /-- Take the orthogonal for finite intersection. -/
  | dual {X : Type} {I : Set (Set X)} (h : FromFin I) : FromFin (orth I)
  /-- Sum over a nonempty countable index set. -/
  | sum {ι : Type} [Countable ι] [Nonempty ι] {X : ι → Type} {I : ∀ i, Set (Set (X i))}
      (h : ∀ i, FromFin (I i)) : FromFin (directSum I)
  /-- Relabel by a bijection. -/
  | iso {X Y : Type} {I : Set (Set X)} (e : Y ≃ X) (h : FromFin I) :
      FromFin (transport e I)

/-- Generation using only direct sums indexed by the natural numbers. -/
inductive FromFinOmega : {X : Type} → Set (Set X) → Prop where
  /-- Start with the finite subsets of the natural numbers. -/
  | fin : FromFinOmega {A : Set ℕ | A.Finite}
  /-- Take the orthogonal for finite intersection. -/
  | dual {X : Type} {I : Set (Set X)} (h : FromFinOmega I) : FromFinOmega (orth I)
  /-- Sum a sequence of families. -/
  | sum {X : ℕ → Type} {I : ∀ i, Set (Set (X i))}
      (h : ∀ i, FromFinOmega (I i)) : FromFinOmega (directSum I)
  /-- Relabel by a bijection. -/
  | iso {X Y : Type} {I : Set (Set X)} (e : Y ≃ X) (h : FromFinOmega I) :
      FromFinOmega (transport e I)

variable {X : Type} {I : Set (Set X)}

/-- The strict sum convention gives a subclass of the nonempty sum convention. -/
theorem FromFinOmega.fromFin (h : FromFinOmega I) : FromFin I := by
  induction h with
  | fin => exact .fin
  | dual _ ih => exact .dual ih
  | sum _ ih => exact .sum ih
  | iso e _ ih => exact .iso e ih

/-- Allowing arbitrary countable ground sets also allows the construction from FIN. -/
theorem FromFin.generated (h : FromFin I) : Generated I := by
  induction h with
  | fin => exact .fin ℕ
  | dual _ ih => exact .dual ih
  | sum _ ih => exact .sum ih
  | iso e _ ih => exact .iso e ih

/-- All ground sets arising from FIN are countable. -/
theorem FromFin.countable (h : FromFin I) : Countable X :=
  h.generated.countable

/-- Every ground set arising from FIN is infinite. In particular every
summand in either construction has a countably infinite ground set. -/
theorem FromFin.infinite (h : FromFin I) : Infinite X := by
  induction h with
  | fin => infer_instance
  | dual _ ih => exact ih
  | @sum ι _ _ X J _ ih =>
    obtain ⟨i⟩ := ‹Nonempty ι›
    have : Infinite (X i) := ih i
    exact Infinite.of_injective (Sigma.mk i : X i → Σ j, X j)
      fun _ _ he ↦ eq_of_heq (Sigma.mk.inj he).2
  | iso e _ ih => exact Infinite.of_injective _ e.symm.injective

end TopologyByExample.Alpha.Transversal.Separation
