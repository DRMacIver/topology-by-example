/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupSums

/-!
# Catalogue forms of the invariant-summand transfers for sums

Each theorem here states, clause by clause, one transfer record for the disjoint sum: for each of
the six properties T₁, Hausdorff, compact, metrizable, finite and separable, and each choice of the
preconnected summand, the certificate of `HomeomorphismGroupSums` gives invariant summands, and the
corresponding entry of the invariant-summand table follows. The statements have exactly the
shape in which the catalogue verifier states a multi-clause transfer record.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.HomeoGroups

open TopologicalSpace

universe u v

/-- Catalogue form of the transfer `sum-clopen-hereditary-rigid`: one clause for each certificate of
invariant summands (a preconnected summand lacking a property inherited by clopen subspaces, beside
a summand having it). -/
theorem sum_clopenHereditary_rigid {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (PreconnectedSpace Y → T1Space X → RigidSpace X → RigidSpace Y →
      (T1Space Y ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace X → T1Space Y → RigidSpace X → RigidSpace Y →
      (T1Space X ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace Y → T2Space X → RigidSpace X → RigidSpace Y →
      (T2Space Y ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace X → T2Space Y → RigidSpace X → RigidSpace Y →
      (T2Space X ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace Y → CompactSpace X → RigidSpace X → RigidSpace Y →
      (CompactSpace Y ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace X → CompactSpace Y → RigidSpace X → RigidSpace Y →
      (CompactSpace X ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace Y → MetrizableSpace X → RigidSpace X → RigidSpace Y →
      (MetrizableSpace Y ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace X → MetrizableSpace Y → RigidSpace X → RigidSpace Y →
      (MetrizableSpace X ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace Y → Finite X → RigidSpace X → RigidSpace Y →
      (Finite Y ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace X → Finite Y → RigidSpace X → RigidSpace Y →
      (Finite X ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace Y → SeparableSpace X → RigidSpace X → RigidSpace Y →
      (SeparableSpace Y ∨ RigidSpace (X ⊕ Y))) ∧
    (PreconnectedSpace X → SeparableSpace Y → RigidSpace X → RigidSpace Y →
      (SeparableSpace X ∨ RigidSpace (X ⊕ Y))) := ⟨
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_rigid_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-finite-homeomorphism-group`: one clause
for each certificate of invariant summands (a preconnected summand lacking a property inherited by
clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_finite_homeomorphism_group {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (PreconnectedSpace Y → T1Space X → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (T1Space Y ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T1Space Y → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (T1Space X ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → T2Space X → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (T2Space Y ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T2Space Y → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (T2Space X ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → CompactSpace X → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (CompactSpace Y ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → CompactSpace Y → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (CompactSpace X ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → MetrizableSpace X → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (MetrizableSpace Y ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → MetrizableSpace Y → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (MetrizableSpace X ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → Finite X → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (Finite Y ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → Finite Y → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (Finite X ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → SeparableSpace X → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (SeparableSpace Y ∨ FiniteHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → SeparableSpace Y → FiniteHomeomorphismGroup X →
      FiniteHomeomorphismGroup Y → (SeparableSpace X ∨ FiniteHomeomorphismGroup (X ⊕ Y))) := ⟨
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_finiteHomeo_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-countable-homeomorphism-group`: one clause
for each certificate of invariant summands (a preconnected summand lacking a property inherited by
clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_countable_homeomorphism_group {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (PreconnectedSpace Y → T1Space X → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (T1Space Y ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T1Space Y → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (T1Space X ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → T2Space X → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (T2Space Y ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T2Space Y → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (T2Space X ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → CompactSpace X → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (CompactSpace Y ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → CompactSpace Y → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (CompactSpace X ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → MetrizableSpace X → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y →
      (MetrizableSpace Y ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → MetrizableSpace Y → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y →
      (MetrizableSpace X ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → Finite X → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (Finite Y ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → Finite Y → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (Finite X ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → SeparableSpace X → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (SeparableSpace Y ∨ CountableHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → SeparableSpace Y → CountableHomeomorphismGroup X →
      CountableHomeomorphismGroup Y → (SeparableSpace X ∨ CountableHomeomorphismGroup (X ⊕ Y))) := ⟨
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_countableHomeo_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-abelian-homeomorphism-group`: one clause
for each certificate of invariant summands (a preconnected summand lacking a property inherited by
clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_abelian_homeomorphism_group {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (PreconnectedSpace Y → T1Space X → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (T1Space Y ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T1Space Y → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (T1Space X ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → T2Space X → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (T2Space Y ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T2Space Y → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (T2Space X ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → CompactSpace X → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (CompactSpace Y ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → CompactSpace Y → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (CompactSpace X ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → MetrizableSpace X → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (MetrizableSpace Y ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → MetrizableSpace Y → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (MetrizableSpace X ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → Finite X → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (Finite Y ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → Finite Y → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (Finite X ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → SeparableSpace X → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (SeparableSpace Y ∨ AbelianHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → SeparableSpace Y → AbelianHomeomorphismGroup X →
      AbelianHomeomorphismGroup Y → (SeparableSpace X ∨ AbelianHomeomorphismGroup (X ⊕ Y))) := ⟨
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_abelian_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-torsion-homeomorphism-group`: one clause
for each certificate of invariant summands (a preconnected summand lacking a property inherited by
clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_torsion_homeomorphism_group {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (PreconnectedSpace Y → T1Space X → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (T1Space Y ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T1Space Y → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (T1Space X ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → T2Space X → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (T2Space Y ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T2Space Y → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (T2Space X ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → CompactSpace X → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (CompactSpace Y ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → CompactSpace Y → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (CompactSpace X ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → MetrizableSpace X → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (MetrizableSpace Y ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → MetrizableSpace Y → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (MetrizableSpace X ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → Finite X → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (Finite Y ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → Finite Y → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (Finite X ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → SeparableSpace X → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (SeparableSpace Y ∨ TorsionHomeomorphismGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → SeparableSpace Y → TorsionHomeomorphismGroup X →
      TorsionHomeomorphismGroup Y → (SeparableSpace X ∨ TorsionHomeomorphismGroup (X ⊕ Y))) := ⟨
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_torsion_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-compact-open-homeo-group`: one clause for
each certificate of invariant summands (a preconnected summand lacking a property inherited by
clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_compact_open_homeo_group {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (PreconnectedSpace Y → T1Space X → CompactOpenHomeoGroup X → CompactOpenHomeoGroup Y →
      (T1Space Y ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T1Space Y → CompactOpenHomeoGroup X → CompactOpenHomeoGroup Y →
      (T1Space X ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → T2Space X → CompactOpenHomeoGroup X → CompactOpenHomeoGroup Y →
      (T2Space Y ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → T2Space Y → CompactOpenHomeoGroup X → CompactOpenHomeoGroup Y →
      (T2Space X ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → CompactSpace X → CompactOpenHomeoGroup X →
      CompactOpenHomeoGroup Y → (CompactSpace Y ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → CompactSpace Y → CompactOpenHomeoGroup X →
      CompactOpenHomeoGroup Y → (CompactSpace X ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → MetrizableSpace X → CompactOpenHomeoGroup X →
      CompactOpenHomeoGroup Y → (MetrizableSpace Y ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → MetrizableSpace Y → CompactOpenHomeoGroup X →
      CompactOpenHomeoGroup Y → (MetrizableSpace X ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → Finite X → CompactOpenHomeoGroup X → CompactOpenHomeoGroup Y →
      (Finite Y ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → Finite Y → CompactOpenHomeoGroup X → CompactOpenHomeoGroup Y →
      (Finite X ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace Y → SeparableSpace X → CompactOpenHomeoGroup X →
      CompactOpenHomeoGroup Y → (SeparableSpace Y ∨ CompactOpenHomeoGroup (X ⊕ Y))) ∧
    (PreconnectedSpace X → SeparableSpace Y → CompactOpenHomeoGroup X →
      CompactOpenHomeoGroup Y → (SeparableSpace X ∨ CompactOpenHomeoGroup (X ⊕ Y))) := ⟨
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP),
  fun _ _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_compactOpenHomeoGroup_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-finitely-many-orbits`: one clause for each
certificate of invariant summands (a preconnected summand lacking a property inherited by clopen
subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_finitely_many_orbits {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (PreconnectedSpace Y → T1Space X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (T1Space Y ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace Y → T1Space X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (T1Space Y ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace X → T1Space Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (T1Space X ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace X → T1Space Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (T1Space X ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace Y → T2Space X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (T2Space Y ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace Y → T2Space X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (T2Space Y ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace X → T2Space Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (T2Space X ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace X → T2Space Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (T2Space X ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace Y → CompactSpace X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (CompactSpace Y ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace Y → CompactSpace X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (CompactSpace Y ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace X → CompactSpace Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (CompactSpace X ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace X → CompactSpace Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (CompactSpace X ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace Y → MetrizableSpace X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (MetrizableSpace Y ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace Y → MetrizableSpace X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (MetrizableSpace Y ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace X → MetrizableSpace Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (MetrizableSpace X ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace X → MetrizableSpace Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (MetrizableSpace X ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace Y → Finite X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (Finite Y ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace Y → Finite X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (Finite Y ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace X → Finite Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (Finite X ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace X → Finite Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (Finite X ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace Y → SeparableSpace X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (SeparableSpace Y ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace Y → SeparableSpace X → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (SeparableSpace Y ∨ FinitelyManyOrbitsSpace Y)) ∧
    (PreconnectedSpace X → SeparableSpace Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (SeparableSpace X ∨ FinitelyManyOrbitsSpace X)) ∧
    (PreconnectedSpace X → SeparableSpace Y → FinitelyManyOrbitsSpace (X ⊕ Y) →
      (SeparableSpace X ∨ FinitelyManyOrbitsSpace Y)) := ⟨
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP)).2,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)).1,
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    (sum_finitelyManyOrbits_reflects_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)).2⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-homeomorphism-fixed-point-property`: one
clause for each certificate of invariant summands (a preconnected summand lacking a property
inherited by clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_homeomorphism_fixed_point_property {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (PreconnectedSpace Y → T1Space X → HomeomorphismFixedPointProperty X →
      (T1Space Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → T1Space X → HomeomorphismFixedPointProperty Y →
      (T1Space Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → T1Space Y → HomeomorphismFixedPointProperty X →
      (T1Space X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → T1Space Y → HomeomorphismFixedPointProperty Y →
      (T1Space X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → T2Space X → HomeomorphismFixedPointProperty X →
      (T2Space Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → T2Space X → HomeomorphismFixedPointProperty Y →
      (T2Space Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → T2Space Y → HomeomorphismFixedPointProperty X →
      (T2Space X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → T2Space Y → HomeomorphismFixedPointProperty Y →
      (T2Space X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → CompactSpace X → HomeomorphismFixedPointProperty X →
      (CompactSpace Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → CompactSpace X → HomeomorphismFixedPointProperty Y →
      (CompactSpace Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → CompactSpace Y → HomeomorphismFixedPointProperty X →
      (CompactSpace X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → CompactSpace Y → HomeomorphismFixedPointProperty Y →
      (CompactSpace X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → MetrizableSpace X → HomeomorphismFixedPointProperty X →
      (MetrizableSpace Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → MetrizableSpace X → HomeomorphismFixedPointProperty Y →
      (MetrizableSpace Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → MetrizableSpace Y → HomeomorphismFixedPointProperty X →
      (MetrizableSpace X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → MetrizableSpace Y → HomeomorphismFixedPointProperty Y →
      (MetrizableSpace X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → Finite X → HomeomorphismFixedPointProperty X →
      (Finite Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → Finite X → HomeomorphismFixedPointProperty Y →
      (Finite Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → Finite Y → HomeomorphismFixedPointProperty X →
      (Finite X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → Finite Y → HomeomorphismFixedPointProperty Y →
      (Finite X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → SeparableSpace X → HomeomorphismFixedPointProperty X →
      (SeparableSpace Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace Y → SeparableSpace X → HomeomorphismFixedPointProperty Y →
      (SeparableSpace Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → SeparableSpace Y → HomeomorphismFixedPointProperty X →
      (SeparableSpace X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) ∧
    (PreconnectedSpace X → SeparableSpace Y → HomeomorphismFixedPointProperty Y →
      (SeparableSpace X ∨ HomeomorphismFixedPointProperty (X ⊕ Y))) := ⟨
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_left_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP),
  fun _ _ _ ↦ (em _).imp_right fun hP ↦
    sum_hfpp_of_right_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-countable-dense-homogeneous`: one clause
for each certificate of invariant summands (a preconnected summand lacking a property inherited by
clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_countable_dense_homogeneous {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] :
    (PreconnectedSpace Y → T1Space X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (T1Space Y ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace Y → T1Space X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (T1Space Y ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace X → T1Space Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (T1Space X ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace X → T1Space Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (T1Space X ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace Y → T2Space X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (T2Space Y ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace Y → T2Space X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (T2Space Y ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace X → T2Space Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (T2Space X ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace X → T2Space Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (T2Space X ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace Y → CompactSpace X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (CompactSpace Y ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace Y → CompactSpace X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (CompactSpace Y ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace X → CompactSpace Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (CompactSpace X ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace X → CompactSpace Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (CompactSpace X ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace Y → MetrizableSpace X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (MetrizableSpace Y ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace Y → MetrizableSpace X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (MetrizableSpace Y ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace X → MetrizableSpace Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (MetrizableSpace X ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace X → MetrizableSpace Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (MetrizableSpace X ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace Y → Finite X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (Finite Y ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace Y → Finite X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (Finite Y ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace X → Finite Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (Finite X ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace X → Finite Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) → (Finite X ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace Y → SeparableSpace X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (SeparableSpace Y ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace Y → SeparableSpace X → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (SeparableSpace Y ∨ CountableDenseHomogeneousSpace Y)) ∧
    (PreconnectedSpace X → SeparableSpace Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (SeparableSpace X ∨ CountableDenseHomogeneousSpace X)) ∧
    (PreconnectedSpace X → SeparableSpace Y → SeparableSpace X → SeparableSpace Y →
      CountableDenseHomogeneousSpace (X ⊕ Y) →
      (SeparableSpace X ∨ CountableDenseHomogeneousSpace Y)) := ⟨
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP)).1 h).2,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)).1 h).1,
  fun _ _ _ _ h ↦ (em _).imp_right fun hP ↦
    ((sum_cdh_iff_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP)).1 h).2⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-not-homogeneous`: one clause for each
certificate of invariant summands (a preconnected summand lacking a property inherited by clopen
subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_not_homogeneous {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace Y → T1Space X → HomogeneousSpace (X ⊕ Y) → T1Space Y) ∧
    (PreconnectedSpace X → T1Space Y → HomogeneousSpace (X ⊕ Y) → T1Space X) ∧
    (PreconnectedSpace Y → T2Space X → HomogeneousSpace (X ⊕ Y) → T2Space Y) ∧
    (PreconnectedSpace X → T2Space Y → HomogeneousSpace (X ⊕ Y) → T2Space X) ∧
    (PreconnectedSpace Y → CompactSpace X → HomogeneousSpace (X ⊕ Y) → CompactSpace Y) ∧
    (PreconnectedSpace X → CompactSpace Y → HomogeneousSpace (X ⊕ Y) → CompactSpace X) ∧
    (PreconnectedSpace Y → MetrizableSpace X → HomogeneousSpace (X ⊕ Y) → MetrizableSpace Y) ∧
    (PreconnectedSpace X → MetrizableSpace Y → HomogeneousSpace (X ⊕ Y) → MetrizableSpace X) ∧
    (PreconnectedSpace Y → Finite X → HomogeneousSpace (X ⊕ Y) → Finite Y) ∧
    (PreconnectedSpace X → Finite Y → HomogeneousSpace (X ⊕ Y) → Finite X) ∧
    (PreconnectedSpace Y → SeparableSpace X → HomogeneousSpace (X ⊕ Y) → SeparableSpace Y) ∧
    (PreconnectedSpace X → SeparableSpace Y → HomogeneousSpace (X ⊕ Y) → SeparableSpace X) := ⟨
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_homogeneous_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP) h⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-not-bihomogeneous`: one clause for each
certificate of invariant summands (a preconnected summand lacking a property inherited by clopen
subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_not_bihomogeneous {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace Y → T1Space X → BihomogeneousSpace (X ⊕ Y) → T1Space Y) ∧
    (PreconnectedSpace X → T1Space Y → BihomogeneousSpace (X ⊕ Y) → T1Space X) ∧
    (PreconnectedSpace Y → T2Space X → BihomogeneousSpace (X ⊕ Y) → T2Space Y) ∧
    (PreconnectedSpace X → T2Space Y → BihomogeneousSpace (X ⊕ Y) → T2Space X) ∧
    (PreconnectedSpace Y → CompactSpace X → BihomogeneousSpace (X ⊕ Y) → CompactSpace Y) ∧
    (PreconnectedSpace X → CompactSpace Y → BihomogeneousSpace (X ⊕ Y) → CompactSpace X) ∧
    (PreconnectedSpace Y → MetrizableSpace X → BihomogeneousSpace (X ⊕ Y) → MetrizableSpace Y) ∧
    (PreconnectedSpace X → MetrizableSpace Y → BihomogeneousSpace (X ⊕ Y) → MetrizableSpace X) ∧
    (PreconnectedSpace Y → Finite X → BihomogeneousSpace (X ⊕ Y) → Finite Y) ∧
    (PreconnectedSpace X → Finite Y → BihomogeneousSpace (X ⊕ Y) → Finite X) ∧
    (PreconnectedSpace Y → SeparableSpace X → BihomogeneousSpace (X ⊕ Y) → SeparableSpace Y) ∧
    (PreconnectedSpace X → SeparableSpace Y → BihomogeneousSpace (X ⊕ Y) → SeparableSpace X) := ⟨
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_bihomogeneous_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP) h⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-not-strongly-2-homogeneous`: one clause
for each certificate of invariant summands (a preconnected summand lacking a property inherited by
clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_not_strongly_2_homogeneous {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace Y → T1Space X → StronglyTwoHomogeneousSpace (X ⊕ Y) → T1Space Y) ∧
    (PreconnectedSpace X → T1Space Y → StronglyTwoHomogeneousSpace (X ⊕ Y) → T1Space X) ∧
    (PreconnectedSpace Y → T2Space X → StronglyTwoHomogeneousSpace (X ⊕ Y) → T2Space Y) ∧
    (PreconnectedSpace X → T2Space Y → StronglyTwoHomogeneousSpace (X ⊕ Y) → T2Space X) ∧
    (PreconnectedSpace Y → CompactSpace X → StronglyTwoHomogeneousSpace (X ⊕ Y) →
      CompactSpace Y) ∧
    (PreconnectedSpace X → CompactSpace Y → StronglyTwoHomogeneousSpace (X ⊕ Y) →
      CompactSpace X) ∧
    (PreconnectedSpace Y → MetrizableSpace X → StronglyTwoHomogeneousSpace (X ⊕ Y) →
      MetrizableSpace Y) ∧
    (PreconnectedSpace X → MetrizableSpace Y → StronglyTwoHomogeneousSpace (X ⊕ Y) →
      MetrizableSpace X) ∧
    (PreconnectedSpace Y → Finite X → StronglyTwoHomogeneousSpace (X ⊕ Y) → Finite Y) ∧
    (PreconnectedSpace X → Finite Y → StronglyTwoHomogeneousSpace (X ⊕ Y) → Finite X) ∧
    (PreconnectedSpace Y → SeparableSpace X → StronglyTwoHomogeneousSpace (X ⊕ Y) →
      SeparableSpace Y) ∧
    (PreconnectedSpace X → SeparableSpace Y → StronglyTwoHomogeneousSpace (X ⊕ Y) →
      SeparableSpace X) := ⟨
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_stronglyTwoHomogeneous_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP) h⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-not-uniquely-homogeneous`: one clause for
each certificate of invariant summands (a preconnected summand lacking a property inherited by
clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_not_uniquely_homogeneous {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace Y → T1Space X → UniquelyHomogeneousSpace (X ⊕ Y) → T1Space Y) ∧
    (PreconnectedSpace X → T1Space Y → UniquelyHomogeneousSpace (X ⊕ Y) → T1Space X) ∧
    (PreconnectedSpace Y → T2Space X → UniquelyHomogeneousSpace (X ⊕ Y) → T2Space Y) ∧
    (PreconnectedSpace X → T2Space Y → UniquelyHomogeneousSpace (X ⊕ Y) → T2Space X) ∧
    (PreconnectedSpace Y → CompactSpace X → UniquelyHomogeneousSpace (X ⊕ Y) → CompactSpace Y) ∧
    (PreconnectedSpace X → CompactSpace Y → UniquelyHomogeneousSpace (X ⊕ Y) → CompactSpace X) ∧
    (PreconnectedSpace Y → MetrizableSpace X → UniquelyHomogeneousSpace (X ⊕ Y) →
      MetrizableSpace Y) ∧
    (PreconnectedSpace X → MetrizableSpace Y → UniquelyHomogeneousSpace (X ⊕ Y) →
      MetrizableSpace X) ∧
    (PreconnectedSpace Y → Finite X → UniquelyHomogeneousSpace (X ⊕ Y) → Finite Y) ∧
    (PreconnectedSpace X → Finite Y → UniquelyHomogeneousSpace (X ⊕ Y) → Finite X) ∧
    (PreconnectedSpace Y → SeparableSpace X → UniquelyHomogeneousSpace (X ⊕ Y) →
      SeparableSpace Y) ∧
    (PreconnectedSpace X → SeparableSpace Y → UniquelyHomogeneousSpace (X ⊕ Y) →
      SeparableSpace X) := ⟨
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_uniquelyHomogeneous_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP) h⟩

/-- Catalogue form of the transfer `sum-clopen-hereditary-not-topological-group`: one clause for
each certificate of invariant summands (a preconnected summand lacking a property inherited by
clopen subspaces, beside a summand having it). -/
theorem sum_clopenHereditary_not_topological_group {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace Y → T1Space X → AdmitsTopologicalGroupStructure (X ⊕ Y) → T1Space Y) ∧
    (PreconnectedSpace X → T1Space Y → AdmitsTopologicalGroupStructure (X ⊕ Y) → T1Space X) ∧
    (PreconnectedSpace Y → T2Space X → AdmitsTopologicalGroupStructure (X ⊕ Y) → T2Space Y) ∧
    (PreconnectedSpace X → T2Space Y → AdmitsTopologicalGroupStructure (X ⊕ Y) → T2Space X) ∧
    (PreconnectedSpace Y → CompactSpace X → AdmitsTopologicalGroupStructure (X ⊕ Y) →
      CompactSpace Y) ∧
    (PreconnectedSpace X → CompactSpace Y → AdmitsTopologicalGroupStructure (X ⊕ Y) →
      CompactSpace X) ∧
    (PreconnectedSpace Y → MetrizableSpace X → AdmitsTopologicalGroupStructure (X ⊕ Y) →
      MetrizableSpace Y) ∧
    (PreconnectedSpace X → MetrizableSpace Y → AdmitsTopologicalGroupStructure (X ⊕ Y) →
      MetrizableSpace X) ∧
    (PreconnectedSpace Y → Finite X → AdmitsTopologicalGroupStructure (X ⊕ Y) → Finite Y) ∧
    (PreconnectedSpace X → Finite Y → AdmitsTopologicalGroupStructure (X ⊕ Y) → Finite X) ∧
    (PreconnectedSpace Y → SeparableSpace X → AdmitsTopologicalGroupStructure (X ⊕ Y) →
      SeparableSpace Y) ∧
    (PreconnectedSpace X → SeparableSpace Y → AdmitsTopologicalGroupStructure (X ⊕ Y) →
      SeparableSpace X) := ⟨
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_t1_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_t1_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_t2_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_t2_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_compact_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_compact_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_metrizable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_metrizable_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_finite_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_finite_left (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_separable_right (X := X) (Y := Y) hP) h,
  fun _ _ h ↦ by_contra fun hP ↦
    sum_not_admitsTopologicalGroupStructure_of_inv
      (sum_preserves_inl_of_separable_left (X := X) (Y := Y) hP) h⟩

end TopologyByExample.HomeoGroups
