/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FaceCenter

/-!
# The last-vertex approximation to subdivision

Each face has a largest vertex. Realizing this monotone
choice sends a point into the face supporting its actual
barycentric image.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- Package a nonempty chain as a vertex of the subdivision. -/
def pack (s : Finset P) (hs : Flags.Face s) (he : s.Nonempty) : Faces P :=
  ⟨s, he, fun _ _ hi hj ↦ hs _ hi _ hj⟩

theorem vset_pack (s : Finset P) (hs : Flags.Face s) (he : s.Nonempty) :
    vset (pack s hs he) = s :=
  Finset.ext fun _ ↦ mem_vset

/-- A vertex as a singleton face. -/
def singletonFace (p : P) : Faces P :=
  ⟨{p}, Set.singleton_nonempty _, by
    intro i j hi hj
    exact Or.inl ((Set.mem_singleton_iff.mp hi).trans (Set.mem_singleton_iff.mp hj).symm).le⟩

theorem apex_mem (A : Faces P) : (center A).greatestVertex ∈ vset A :=
  center_pos.mp (center A).weight_greatestVertex_pos

theorem le_apex {A : Faces P} {p : P} (h : p ∈ vset A) : p ≤ (center A).greatestVertex :=
  (center A).le_greatestVertex (center_pos.mpr h)

/-- Monotone choice of the last vertex in each nonempty chain. -/
def lastVertex (P : Type) [PartialOrder P] [Fintype P] : Faces P →o P :=
  ⟨fun A ↦ (center A).greatestVertex, fun A _ h ↦ le_apex (vset_le.mpr h (apex_mem A))⟩

theorem last_mem (A : Faces P) : lastVertex P A ∈ vset A := apex_mem A

theorem le_last {A : Faces P} {p : P} (h : p ∈ vset A) : p ≤ lastVertex P A := le_apex h

theorem last_support (x : Poly (Faces P)) :
    support (Realization.map (lastVertex P) x) ⊆ support (Realization.subdivision P x) := by
  intro i hi
  obtain ⟨A, ha, rfl⟩ := mem_order.mp hi
  exact mem_subdiv.mpr ⟨A, ha, last_mem A⟩

end Poly

end TopologyByExample.CellLike
