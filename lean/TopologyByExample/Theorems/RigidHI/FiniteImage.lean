/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.DirectedDimension
public import TopologyByExample.Theorems.RigidHI.Fibre

/-!
# Finite coordinate projections of the condensation

The projection to the base and finitely many oscillating
coordinates only has exceptional fibres over the corresponding
finite set of marked points. Such projections separate all points.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

namespace Condensation

variable {ι B C : Type*} [MetricSpace B] [TopologicalSpace C] (D : Condensation ι B C)

variable (J : Finset ι)

/-- Keep the base and the oscillations indexed by J. -/
def keep : C(D.Space, B × (J → ℕ → I)) :=
  ⟨fun x ↦ (D.p x, fun j ↦ D.q j.val x),
    D.p.continuous.prodMk (continuous_pi fun _ ↦ (D.q _).continuous)⟩

/-- The image after forgetting all other oscillating coordinates. -/
abbrev Stage := ↥(range (D.keep J))

instance [CompactSpace B] [CompactSpace C] : CompactSpace (D.Stage J) :=
  isCompact_iff_compactSpace.mp (isCompact_range (D.keep J).continuous)

/-- Projection onto the finite image. -/
def proj : C(D.Space, D.Stage J) :=
  ⟨fun x ↦ ⟨D.keep J x, mem_range_self _⟩, (D.keep J).continuous.subtype_mk _⟩

/-- Remaining projection to the base. -/
def base : C(D.Stage J, B) := ⟨fun y ↦ y.val.1, continuous_subtypeVal.fst⟩

@[simp] theorem base_proj (x : D.Space) : D.base J (D.proj J x) = D.p x := rfl

theorem stage_regular (x y : D.Stage J) (e : D.base J x = D.base J y)
    (h : D.base J x ∉ range fun j : J ↦ D.a j.val) : x = y := by
  obtain ⟨_, x, rfl⟩ := x
  obtain ⟨_, y, rfl⟩ := y
  refine Subtype.ext (Prod.ext e (funext fun j ↦ ?_))
  have hi : D.p x ≠ D.a j.val := fun he ↦ h ⟨j, he.symm⟩
  change D.p x = D.p y at e
  change D.q j.val x = D.q j.val y
  rw [D.fixed hi, D.fixed (e.symm.trans_ne hi), e]

theorem stage_mark (i : J) :
    D.base J ⁻¹' {D.a i.val} = range (D.proj J ∘ D.mark i.val) := by
  ext z
  constructor
  · obtain ⟨_, x, rfl⟩ := z
    intro hz
    obtain ⟨c, rfl⟩ := D.fibre_mark i.val ▸ (show x ∈ D.p ⁻¹' {D.a i.val} from hz)
    exact ⟨c, rfl⟩
  · rintro ⟨x, rfl⟩
    exact rfl

theorem stage_injective (i : J) : Injective (D.proj J ∘ D.mark i.val) := by
  intro x y h
  have eq : D.q i.val (D.mark i.val x) = D.q i.val (D.mark i.val y) :=
    congrArg (fun z : D.Stage J ↦ z.val.2 i) h
  rw [D.q_mark, D.q_mark] at eq
  exact D.embedding.injective eq

open Classical in
theorem refines : Refines D.proj := by
  intro J L h x y he
  exact Subtype.ext (Prod.ext (congrArg (D.base L) he) (funext fun j ↦
    congrArg (fun z : D.Stage L ↦ z.val.2 ⟨j.val, h j.property⟩) he))

theorem separates : Separates D.proj := by
  classical
  intro x y h
  exact D.ext (congrArg (D.base ∅) (h ∅)) fun i ↦
    congrArg (fun z : D.Stage {i} ↦ z.val.2 ⟨i, Finset.mem_singleton_self i⟩) (h {i})

end Condensation

end TopologyByExample.RigidHI
