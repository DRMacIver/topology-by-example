/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.HubAsph
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Tactic.FinCases

/-!
# Two vertices joined by parallel edges

Two edges give a circle and three give a theta graph. The inclusions
of the three two-edge circles have retractions given by repeating an
edge. The order of the edges fixes an orientation of each circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

theorem discrete_homotopy {X : Type} [TopologicalSpace X] [DiscreteTopology X] (x : X)
    (n : ℕ) (hn : 0 < n) : Subsingleton (HomotopyGroup.Pi n X x) := by
  have h (p : GenLoop (Fin n) X x) (v : Fin n → I) : p v = x :=
    (p.val.continuous.isConst_of_preconnectedSpace v 0).trans
      (p.property 0 ⟨⟨0, hn⟩, Or.inl rfl⟩)
  have : Subsingleton (GenLoop (Fin n) X x) :=
    ⟨fun p q ↦ Subtype.ext (ContinuousMap.ext fun v ↦ (h p v).trans (h q v).symm)⟩
  exact Quotient.mk_surjective.subsingleton

theorem discrete_aspherical (X : Type) [TopologicalSpace X] [DiscreteTopology X] :
    AsphericalSpace X :=
  ⟨fun x n hn ↦ discrete_homotopy x n (by omega)⟩

theorem discrete_incompressible {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [DiscreteTopology X] (f : C(X, Y)) : Incompressible f := by
  intro x
  have := discrete_homotopy x 1 zero_lt_one
  have := (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).surjective.subsingleton
  exact fun _ _ _ ↦ Subsingleton.elim _ _

/-- The edge labels as a discrete union of points. -/
abbrev Labels (ι : Type) := Σ _ : ι, Unit

/-- The attaching map of one end of the graph. -/
def pole (ι : Type) : C(Labels ι, Unit) := .const _ ()

/-- Two vertices joined by the indicated family of edges. -/
abbrev Parallel (ι : Type) := Bridge (pole ι) (pole ι)

namespace Parallel

variable (ι : Type)

/-- Position along an edge. -/
def edge (i : ι) : C(I, Parallel ι) :=
  (tube _ _).comp ((ContinuousMap.id I).prodMk (.const _ ⟨i, ()⟩))

theorem edge_apply (i : ι) (t : I) : edge ι i t = line (pole ι) (pole ι) t ⟨i, ()⟩ := rfl

@[simp] theorem edge_zero (i : ι) : edge ι i 0 = left () := line_zero _ _ _
@[simp] theorem edge_one (i : ι) : edge ι i 1 = right () := line_one _ _ _
@[simp] theorem edge_mid (i : ι) (t : Ioo (0 : I) 1) :
    edge ι i t = mid t ⟨i, ()⟩ := line_mid _ _ _ _

theorem cases_edge [Nonempty ι] (x : Parallel ι) : ∃ i t, edge ι i t = x := by
  rcases x with ⟨⟩ | ⟨⟩ | ⟨t, i, ⟨⟩⟩
  · exact ⟨Classical.arbitrary _, 0, edge_zero _ _⟩
  · exact ⟨Classical.arbitrary _, 1, edge_one _ _⟩
  exact ⟨i, t, edge_mid _ _ _⟩

/-- Vertices have dimension zero and interior edges dimension one. -/
def dim : Parallel ι → ℕ := level (fun _ ↦ 0) (fun _ ↦ 0) (fun _ ↦ 0)

theorem paved [Finite ι] : Paved (dim ι) :=
  Bridge.paved (fun _ ↦ le_rfl) (fun _ ↦ le_rfl) .finite .finite .finite

theorem cw [Finite ι] : CWComplexSpace (Parallel ι) := by
  have : Nonempty (Parallel ι) := ⟨left ()⟩
  exact (paved ι).cw

theorem aspherical [Finite ι] : AsphericalSpace (Parallel ι) := by
  have := cw ι
  have := discrete_aspherical (Labels ι)
  have := discrete_aspherical Unit
  exact Bridge.aspherical (discrete_incompressible _) (discrete_incompressible _)
    (discrete_incompressible _)

variable {ι} {κ : Type}

/-- Relabel the edges, fixing the two vertices. -/
def relabel (u : ι → κ) : C(Parallel ι, Parallel κ) :=
  Bridge.map (.id _) (.id _) (collect fun i ↦ summand (fun _ : κ ↦ Unit) (u i))
    (fun _ ↦ rfl) (fun _ ↦ rfl)

@[simp]
theorem relabel_mid (u : ι → κ) (i : ι) (t : Ioo (0 : I) 1) :
    relabel u (mid t ⟨i, ()⟩) = mid t ⟨u i, ()⟩ := by
  unfold relabel
  erw [map_mid]
  rfl

@[simp]
theorem relabel_edge (u : ι → κ) (i : ι) (t : I) :
    relabel u (edge ι i t) = edge κ (u i) t := by
  rw [edge_apply, edge_apply]
  unfold relabel
  erw [map_line]
  rfl

theorem relabel_dim (u : ι → κ) (x : Parallel ι) :
    dim κ (relabel u x) = dim ι x := by
  rcases x with _ | _ | ⟨t, i, ⟨⟩⟩
  · rfl
  · rfl
  rw [relabel_mid]
  rfl

theorem incompressible [Nonempty ι] {u : ι → κ} (hu : Injective u) :
    Incompressible (relabel u) := by
  apply Incompressible.retract (relabel (invFun u))
  intro x
  obtain ⟨i, t, rfl⟩ := cases_edge ι x
  rw [relabel_edge, relabel_edge, leftInverse_invFun hu]

end Parallel

/-- The common circle. -/
abbrev Loop := Parallel Bool

/-- The theta graph. -/
abbrev Theta := Parallel (Fin 3)

/-- The two edges following the omitted one in cyclic order. -/
def next (i : Fin 3) (b : Bool) : Fin 3 := if b then i + 2 else i + 1

theorem next_injective (i : Fin 3) : Injective (next i) := by
  intro a b
  revert i a b
  decide

/-- Circle omitting edge i. -/
def cuff (i : Fin 3) : C(Loop, Theta) := Parallel.relabel (next i)

theorem cuff_incompressible (i : Fin 3) : Incompressible (cuff i) :=
  Parallel.incompressible (next_injective i)

theorem cuff_dim (i : Fin 3) (x : Loop) :
    Parallel.dim _ (cuff i x) = Parallel.dim _ x := Parallel.relabel_dim _ _

end TopologyByExample.CWOctagon
