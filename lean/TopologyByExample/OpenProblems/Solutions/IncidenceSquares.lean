/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Theorems.IncidenceNeighbours
import TopologyByExample.Theorems.IncidenceExtensionOrbits
import TopologyByExample.Theorems.UltrafilterIncidenceActions
import TopologyByExample.Theorems.UltrafilterIncidenceConvergence
import TopologyByExample.Theorems.SquareCompactOpen

/-!
# Six homogeneous squares of incidence spaces

The two factors have the same labelled blocks. Minimal infinite closed
irreducible subsets recover the rows and columns, so a homeomorphism can
only translate each coordinate and possibly swap them. This adds a
nontrivial stabilizer while keeping the group countable.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Topology TopologyByExample.HomeoGroups

namespace TopologyByExample.OpenProblems.Solutions.IncidenceSquares

open Spaces.Incidence HomeomorphismProfiles

private def action (M : Model) : M.TranslationAction (Fin 0) M.Y where
  core := id
  extra := Fin.elim0
  core_inj := Function.injective_id
  extra_inj := fun i ↦ Fin.elim0 i
  cases y := .inl ⟨y, rfl⟩
  lift f _ := f
  lift_core _ _ _ := rfl
  lift_extra _ _ i := Fin.elim0 i
  exists_lift e := ⟨e, 1, rfl⟩

private theorem two (g : boolean.G) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 :=
  ⟨2, by decide, by rw [sq]; simpa only [boolean_inv g] using inv_mul_cancel g⟩

private theorem cyc : ∃ a : cyclic.G, a⁻¹ ≠ a := by
  obtain ⟨g, hg⟩ := cyclic_order
  exact ⟨g, fun he ↦ hg 2 (by decide) (by rw [sq]; simpa only [he] using inv_mul_cancel g)⟩

private theorem notT2 {X : Type} [TopologicalSpace X] [Nonempty X] (h : ¬ T2Space X) :
    ¬ T2Space (X × X) := by
  intro ht
  obtain ⟨x⟩ := ‹Nonempty X›
  exact h (isEmbedding_prodMkLeft x).t2Space

private theorem notCompact {X : Type} [TopologicalSpace X] (h : ¬ CompactSpace X) :
    ¬ CompactSpace (X × X) := by
  intro hc
  apply h
  have he : Prod.fst '' (Set.univ : Set (X × X)) = Set.univ :=
    Set.eq_univ_of_forall fun x ↦ ⟨(x, x), trivial, rfl⟩
  exact ⟨he ▸ isCompact_univ.image continuous_fst⟩

private instance infiniteY (M : Model) : Infinite M.Y := inferInstanceAs (Infinite M.X)

private instance countableW (M : Model) : Countable (M.W (Fin 0)) := by
  have h : Function.Surjective (M.coreW (Fin 0)) := by
    intro z
    rcases M.casesW (Fin 0) z with ⟨y, rfl⟩ | ⟨i, _⟩
    · exact ⟨y, rfl⟩
    exact Fin.elim0 i
  exact h.countable

/-- TBE-OP-6375. Square the cyclic model with the ultrafilter block topology. -/
public theorem op6375 : HomeomorphismProfile00100010001100001001000 := by
  let A := cyclic.actionW (Fin 0)
  have := A.sharp
  have := cyclic.preconnectedW (Fin 0)
  have ht := cyclic.notT2W (Fin 0)
  have h : RigidSquare (cyclic.W (Fin 0)) := square_rigid cyclic.neighboursW
  exact ⟨cyclic.W (Fin 0) × cyclic.W (Fin 0), inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    (fun htors ↦ A.aperiodic cyclic_order (h.torsion_iff.mp htors)),
    square_not_cog (fun _ h ↦ cyclic.compactW (Fin 0) h) (cyclic.notCogW (Fin 0)),
    h.notHfpp, notT2 ht, inferInstance, inferInstance, notCompact (cyclic.noncompactW (Fin 0)),
    h.homogeneous, (fun hb ↦ A.nonbool cyc (h.bihomogeneous_iff.mp hb)),
    h.notSlh ht, h.notUnique⟩

/-- TBE-OP-6393. Square the cyclic model with the cofinite block topology. -/
public theorem op6393 : HomeomorphismProfile00100110001100001001000 := by
  let A := action cyclic
  have := A.sharp
  have := cyclic.preconnectedY
  have ht := cyclic.notT2Y
  have h : RigidSquare (cyclic.Y) := square_rigid cyclic.neighboursY
  exact ⟨cyclic.Y × cyclic.Y, inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    (fun htors ↦ A.aperiodic cyclic_order (h.torsion_iff.mp htors)),
    square_discrete cyclic.discreteY h,
    h.notHfpp, notT2 ht, inferInstance, inferInstance, notCompact (cyclic.noncompactY),
    h.homogeneous, (fun hb ↦ A.nonbool cyc (h.bihomogeneous_iff.mp hb)),
    h.notSlh ht, h.notUnique⟩

/-- TBE-OP-6411. Square the ternary model with the ultrafilter block topology. -/
public theorem op6411 : HomeomorphismProfile00101010001100001001000 := by
  let A := ternary.actionW (Fin 0)
  have := A.sharp
  have := ternary.preconnectedW (Fin 0)
  have ht := ternary.notT2W (Fin 0)
  have h : RigidSquare (ternary.W (Fin 0)) := square_rigid ternary.neighboursW
  exact ⟨ternary.W (Fin 0) × ternary.W (Fin 0), inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    h.torsion_iff.mpr (A.periodic ternary_torsion),
    square_not_cog (fun _ h ↦ ternary.compactW (Fin 0) h) (ternary.notCogW (Fin 0)),
    h.notHfpp, notT2 ht, inferInstance, inferInstance, notCompact (ternary.noncompactW (Fin 0)),
    h.homogeneous, (fun hb ↦ A.nonbool ternary_nonbool (h.bihomogeneous_iff.mp hb)),
    h.notSlh ht, h.notUnique⟩

/-- TBE-OP-6415. Square the boolean model with the ultrafilter block topology. -/
public theorem op6415 : HomeomorphismProfile00101011001100001001000 := by
  let A := boolean.actionW (Fin 0)
  have := A.sharp
  have := boolean.preconnectedW (Fin 0)
  have ht := boolean.notT2W (Fin 0)
  have h : RigidSquare (boolean.W (Fin 0)) := square_rigid boolean.neighboursW
  exact ⟨boolean.W (Fin 0) × boolean.W (Fin 0), inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    h.torsion_iff.mpr (A.periodic two),
    square_not_cog (fun _ h ↦ boolean.compactW (Fin 0) h) (boolean.notCogW (Fin 0)),
    h.notHfpp, notT2 ht, inferInstance, inferInstance, notCompact (boolean.noncompactW (Fin 0)),
    h.bihomogeneous_iff.mpr (A.bihomogeneous boolean_inv), h.notStronglyTwo,
    h.notSlh ht⟩

/-- TBE-OP-6427. Square the ternary model with the cofinite block topology. -/
public theorem op6427 : HomeomorphismProfile00101110001100001001000 := by
  let A := action ternary
  have := A.sharp
  have := ternary.preconnectedY
  have ht := ternary.notT2Y
  have h : RigidSquare (ternary.Y) := square_rigid ternary.neighboursY
  exact ⟨ternary.Y × ternary.Y, inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    h.torsion_iff.mpr (A.periodic ternary_torsion),
    square_discrete ternary.discreteY h,
    h.notHfpp, notT2 ht, inferInstance, inferInstance, notCompact (ternary.noncompactY),
    h.homogeneous, (fun hb ↦ A.nonbool ternary_nonbool (h.bihomogeneous_iff.mp hb)),
    h.notSlh ht, h.notUnique⟩

/-- TBE-OP-6431. Square the boolean model with the cofinite block topology. -/
public theorem op6431 : HomeomorphismProfile00101111001100001001000 := by
  let A := action boolean
  have := A.sharp
  have := boolean.preconnectedY
  have ht := boolean.notT2Y
  have h : RigidSquare (boolean.Y) := square_rigid boolean.neighboursY
  exact ⟨boolean.Y × boolean.Y, inferInstance,
    h.countHomeo, h.finiteOrbits, h.notAbelian,
    h.torsion_iff.mpr (A.periodic two),
    square_discrete boolean.discreteY h,
    h.notHfpp, notT2 ht, inferInstance, inferInstance, notCompact (boolean.noncompactY),
    h.bihomogeneous_iff.mpr (A.bihomogeneous boolean_inv), h.notStronglyTwo,
    h.notSlh ht⟩

end TopologyByExample.OpenProblems.Solutions.IncidenceSquares
