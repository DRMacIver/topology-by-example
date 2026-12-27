/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Coordinates
public import TopologyByExample.Spaces.GateRigid.Circle
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# The locus of agreement on small circles

A map on an open part of the thickening times the interval can be
tested on each of the coordinate circles over a section point. Keep
the parameter and time if, except at finitely many indices, the map
is defined on that circle and the first projection of its value in the
corresponding coordinate is homotopic to squaring. This condition is
locally constant on the part of the section in the domain. Only the
parameter space times the interval needs to be locally path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval NNReal

namespace TopologyByExample.GateRigid

open Gate

variable {A : Set (B × I)} (r : C(A, B))

/-- First projection of the indicated target factor, evaluated on a
test circle entirely inside the domain. -/
noncomputable def observed (j : Index) (w : Parameters × I) (h : ∀ z, probe j w z ∈ A) :
    C(Circle, Circle) :=
  ⟨fun z ↦ (coordinate j (r ⟨probe j w z, h z⟩)).1,
    ((coordinate j).continuous.comp (r.continuous.comp
      ((continuous_probe_at j w).subtype_mk h))).fst⟩

/-- The test at a single coordinate is defined and gives the same free
homotopy class as the identity on the thickening. -/
def Pass (w : Parameters × I) (j : Index) : Prop :=
  ∃ h : ∀ z, probe j w z ∈ A, square.Homotopic (observed r j w h)

/-- The part of the section in the domain which passes all but finitely
many of the coordinate tests. -/
def locus : Set (Parameters × I) :=
  {w | base w ∈ A ∧ ∀ᶠ j in cofinite, Pass r w j}

/-- The test is constant along paths on which the whole test circle
stays in the domain. -/
theorem pass_iff_of_path {j : Index} {w v : Parameters × I} (p : Path w v)
    (h : ∀ t z, probe j (p t) z ∈ A) : Pass r w j ↔ Pass r v j := by
  have hw (z) : probe j w z ∈ A := by simpa using h 0 z
  have hv (z) : probe j v z ∈ A := by simpa using h 1 z
  let a : C(I × Circle, A) :=
    ⟨fun q ↦ ⟨probe j (p q.1) q.2, h q.1 q.2⟩, ((continuous_probe j).comp
      ((p.continuous.comp continuous_fst).prodMk continuous_snd)).subtype_mk _⟩
  let f : C(A, Circle) := ⟨fun x ↦ (coordinate j (r x)).1,
    ((coordinate j).continuous.comp r.continuous).fst⟩
  have he : (observed r j w hw).Homotopic (observed r j v hv) := by
    refine ⟨{
      toContinuousMap := f.comp a
      map_zero_left := fun z ↦ ?_
      map_one_left := fun z ↦ ?_
    }⟩
    · exact congrArg f (show a (0, z) = ⟨probe j w z, hw z⟩ from
        Subtype.ext (congrArg (fun y ↦ probe j y z) p.source))
    exact congrArg f (show a (1, z) = ⟨probe j v z, hv z⟩ from
      Subtype.ext (congrArg (fun y ↦ probe j y z) p.target))
  exact ⟨fun ⟨_, hh⟩ ↦ ⟨hv, hh.trans he⟩, fun ⟨_, hh⟩ ↦ ⟨hw, hh.trans he.symm⟩⟩

private theorem locallyPathConnected : LocallyPathConnectedSpace (Parameters × I) := by
  have : LocallyPathConnectedSpace ℝ≥0 :=
    (convex_Ici (0 : ℝ)).locallyPathConnectedSpace
  have : PathConnectedSpace ℝ≥0 :=
    isPathConnected_iff_pathConnectedSpace.mp ((convex_Ici (0 : ℝ)).isPathConnected
      ⟨0, le_rfl⟩)
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  infer_instance

/-- Agreement outside finitely many indices is locally constant on the
part of the section lying in the domain. -/
theorem locally_constant (ha : IsOpen A) {w : Parameters × I} (hw : base w ∈ A) :
    ∀ᶠ v in 𝓝 w, v ∈ locus r ↔ w ∈ locus r := by
  obtain ⟨V, hv, hj⟩ := neighbourhood (ha.mem_nhds hw)
  have := locallyPathConnected
  obtain ⟨S, ⟨hs, hp⟩, hsub⟩ := (path_connected_basis _).mem_iff.mp hv
  filter_upwards [hs, (ha.preimage continuous_base).mem_nhds hw] with v hv hv'
  have he : (∀ᶠ j in cofinite, Pass r v j) ↔ ∀ᶠ j in cofinite, Pass r w j := by
    apply eventually_congr
    obtain ⟨p, h⟩ := hp.joinedIn v hv w (mem_of_mem_nhds hs)
    filter_upwards [hj] with j hj'
    exact pass_iff_of_path r p (fun t z ↦ hj' _ (hsub (h t)) _ (allowed_rim j _ z))
  exact and_congr (iff_of_true hv' hw) he

/-- The locus is open. -/
theorem isOpen_locus (ha : IsOpen A) : IsOpen (locus r) := by
  refine isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_
  exact (locally_constant r ha hw.1).mono fun _ he ↦ he.mpr hw

/-- Adding the complement of the domain makes the locus closed. -/
theorem isClosed_locus (ha : IsOpen A) : IsClosed ((base ⁻¹' A)ᶜ ∪ locus r) := by
  rw [← isOpen_compl_iff, compl_union, compl_compl]
  refine isOpen_iff_mem_nhds.mpr fun w hw ↦ ?_
  exact inter_mem ((ha.preimage continuous_base).mem_nhds hw.1)
    ((locally_constant r ha hw.1).mono fun _ he ↦ fun h ↦ hw.2 (he.mp h))

/-- Identity on the initial time slice passes every test. -/
theorem initial (h₀ : ∀ b, (b, (0 : I)) ∈ A)
    (he : ∀ b, r ⟨(b, 0), h₀ b⟩ = b) (x : Parameters) : (x, (0 : I)) ∈ locus r := by
  refine ⟨h₀ _, Eventually.of_forall fun j ↦ ?_⟩
  have h (z) : probe j (x, 0) z ∈ A := h₀ _
  have hh : observed r j (x, 0) h = square := by
    apply ContinuousMap.ext
    intro z
    let b := changeOne x j (rim z) (allowed_rim j x z)
    change (coordinate j (r ⟨(b, 0), h₀ b⟩)).1 = z ^ 2
    rw [he, coordinate_changeOne]
    rfl
  exact ⟨h, hh ▸ ContinuousMap.Homotopic.refl square⟩

end TopologyByExample.GateRigid
