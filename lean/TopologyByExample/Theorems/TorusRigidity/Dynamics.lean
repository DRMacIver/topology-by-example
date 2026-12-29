/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Rigidity
public import TopologyByExample.Theorems.TorusRigidity.Rotation
public import TopologyByExample.Theorems.TorusRigidity.OrbitClosure
public import TopologyByExample.Theorems.TorusRigidity.Ascoli
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A dynamical criterion for a compact aspherical CW complex to be a torus

For a nontrivial connected compact aspherical CW complex, a compatible group law is
equivalent to a fixed-point-free homeomorphism with dense orbits and equicontinuous
integer powers. In the reverse direction even a single dense
orbit and equicontinuity suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function Set

namespace TopologyByExample.CWComplexes

open TorusRigidity

/-- For a compact Hausdorff space, a single dense orbit and relatively compact iterates
already give a topological group law. -/
theorem group_of_compact_iterates {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : X ≃ₜ X) (o : X) (hd : DenseRange fun n : ℤ ↦ (h ^ n) o)
    (hc : IsCompact (closure (range fun n : ℤ ↦ (h ^ n).toContinuousMap))) :
    AdmitsTopologicalGroupStructure X := by
  obtain ⟨G, hG, -⟩ := translation_of_compact_iterates h o hd hc
  exact ⟨⟨G.toGroup, hG⟩⟩

/-- A nontrivial connected compact aspherical CW complex admits a topological group law
precisely when it admits a fixed-point-free homeomorphism with all orbits dense and
relatively compact iterates in the compact-open topology. -/
theorem group_iff_compact_iterates {X : Type*} [TopologicalSpace X] [CWComplexSpace X]
    [ConnectedSpace X] [CompactSpace X] [AsphericalSpace X]
    [Nontrivial X] : AdmitsTopologicalGroupStructure X ↔
      ∃ h : X ≃ₜ X, (∀ x, h x ≠ x) ∧ (∀ x, DenseRange fun n : ℤ ↦ (h ^ n) x) ∧
        IsCompact (closure (range fun n : ℤ ↦ (h ^ n).toContinuousMap)) := by
  have : T2Space X := cw_t2
  constructor
  · intro h
    obtain ⟨_, ⟨e⟩⟩ := group_iff_torus.mp h
    exact dense_rotation e
  · rintro ⟨h, -, hd, hc⟩
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    exact group_of_compact_iterates h x (hd x) hc

/-- Equivalently, the homeomorphism may be required to have equicontinuous integer powers. -/
theorem group_iff_equicontinuous_motion {X : Type*} [UniformSpace X] [CWComplexSpace X]
    [ConnectedSpace X] [CompactSpace X] [AsphericalSpace X]
    [Nontrivial X] : AdmitsTopologicalGroupStructure X ↔
      ∃ h : X ≃ₜ X, (∀ x, h x ≠ x) ∧ (∀ x, DenseRange fun n : ℤ ↦ (h ^ n) x) ∧
        Equicontinuous fun (n : ℤ) x ↦ (h ^ n) x := by
  have : T2Space X := cw_t2
  rw [group_iff_compact_iterates]
  exact exists_congr fun h ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    compact_closure_iff_equicontinuous _

assert_standard_axioms CompactAbelian.exists_dense_zpowers
assert_standard_axioms TorusRigidity.translation_of_compact_iterates
assert_standard_axioms group_iff_compact_iterates
assert_standard_axioms group_iff_equicontinuous_motion

end TopologyByExample.CWComplexes
