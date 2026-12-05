import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-! Counterexamples use a two-point discrete space `TwoD` mapped by `toI` onto a two-point
indiscrete space `TwoI`. The map is continuous but neither closed nor open, because the image of
a single point is not closed (or open) in the indiscrete topology. Constant maps into a point, and
maps out of the empty space, are both closed and open, which gives the composites. -/

/-- Two-point set with the discrete topology. -/
private inductive TwoD : Type u
  | a
  | b

/-- Two-point set with the indiscrete topology. -/
private inductive TwoI : Type u
  | a
  | b

private instance instTopTwoD : TopologicalSpace TwoD := ⊥

private instance instDiscreteTwoD : DiscreteTopology TwoD := ⟨rfl⟩

private instance instTopTwoI : TopologicalSpace TwoI := ⊤

private def toI : TwoD.{u} → TwoI.{u}
  | .a => .a
  | .b => .b

private theorem toI_continuous : Continuous toI :=
  continuous_of_discreteTopology

private theorem toI_not_isClosedMapping : ¬ IsClosedMapping toI := by
  rintro ⟨_, h⟩
  have hc := h {TwoD.a} (isClosed_discrete _)
  rcases (TopologicalSpace.isOpen_top_iff _).1 hc.isOpen_compl with h1 | h1
  · have hm : TwoI.b ∈ (toI '' {TwoD.a})ᶜ := by simp [toI]
    rw [h1] at hm
    simp at hm
  · have hm : TwoI.a ∉ (toI '' {TwoD.a})ᶜ := by simp [toI]
    rw [h1] at hm
    simp at hm

private theorem toI_not_isOpenMapping : ¬ IsOpenMapping toI := by
  rintro ⟨_, h⟩
  have ho := h {TwoD.a} (isOpen_discrete _)
  rcases (TopologicalSpace.isOpen_top_iff _).1 ho with h1 | h1
  · simp [toI] at h1
  · have hm : TwoI.b ∈ toI '' {TwoD.a} := by
      rw [h1]
      trivial
    simp [toI] at hm

/-- Engelking 2.1.D.gf-closed-not-f-or-g. If the composite `g ∘ f` of continuous maps is a closed
mapping, `f` need not be a closed mapping. Existence of a counterexample. -/
theorem exists_isClosedMapping_comp_not_isClosedMapping_left :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z),
      Continuous f ∧ Continuous g ∧ IsClosedMapping (g ∘ f) ∧ ¬ IsClosedMapping f := by
  refine ⟨TwoD.{u}, TwoI.{u}, PUnit.{u+1}, inferInstance, inferInstance, inferInstance,
    toI, fun _ => PUnit.unit, toI_continuous, continuous_const, ?_, toI_not_isClosedMapping⟩
  exact ⟨continuous_const, fun A _ => isClosed_discrete _⟩

/-- Engelking 2.1.D.gf-closed-not-f-or-g. If the composite `g ∘ f` of continuous maps is a closed
mapping, `g` need not be a closed mapping. Existence of a counterexample. -/
theorem exists_isClosedMapping_comp_not_isClosedMapping_right :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z),
      Continuous f ∧ Continuous g ∧ IsClosedMapping (g ∘ f) ∧ ¬ IsClosedMapping g := by
  refine ⟨PEmpty.{u+1}, TwoD.{u}, TwoI.{u}, ⊥, inferInstance, inferInstance,
    fun x => x.elim, toI, continuous_def.2 fun _ _ => trivial, toI_continuous, ?_,
    toI_not_isClosedMapping⟩
  refine ⟨continuous_def.2 fun _ _ => trivial, fun A _ => ?_⟩
  rw [Set.eq_empty_of_isEmpty A, Set.image_empty]
  exact isClosed_empty

/-- Engelking 2.1.D.gf-closed-not-f-or-g. If the composite `g ∘ f` of continuous maps is an open
mapping, `f` need not be an open mapping. Existence of a counterexample. -/
theorem exists_isOpenMapping_comp_not_isOpenMapping_left :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z),
      Continuous f ∧ Continuous g ∧ IsOpenMapping (g ∘ f) ∧ ¬ IsOpenMapping f := by
  refine ⟨TwoD.{u}, TwoI.{u}, PUnit.{u+1}, inferInstance, inferInstance, inferInstance,
    toI, fun _ => PUnit.unit, toI_continuous, continuous_const, ?_, toI_not_isOpenMapping⟩
  exact ⟨continuous_const, fun A _ => isOpen_discrete _⟩

/-- Engelking 2.1.D.gf-closed-not-f-or-g. If the composite `g ∘ f` of continuous maps is an open
mapping, `g` need not be an open mapping. Existence of a counterexample. -/
theorem exists_isOpenMapping_comp_not_isOpenMapping_right :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z),
      Continuous f ∧ Continuous g ∧ IsOpenMapping (g ∘ f) ∧ ¬ IsOpenMapping g := by
  refine ⟨PEmpty.{u+1}, TwoD.{u}, TwoI.{u}, ⊥, inferInstance, inferInstance,
    fun x => x.elim, toI, continuous_def.2 fun _ _ => trivial, toI_continuous, ?_,
    toI_not_isOpenMapping⟩
  refine ⟨continuous_def.2 fun _ _ => trivial, fun A _ => ?_⟩
  rw [Set.eq_empty_of_isEmpty A, Set.image_empty]
  exact isOpen_empty

end Engelking
