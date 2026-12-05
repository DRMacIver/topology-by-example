import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.separation-axioms-not-inverse. Cited from Exercise 3.7.D and Problem 3.12.20(e),
Example 5.1.40 and the notes to this section, none proved here): complete regularity (`IsTychonoff`)
is not an inverse invariant of perfect mappings. That is, there is a perfect mapping `f : X → Y` onto
`Y` such that `Y` is Tychonoff but `X` is not. -/
def Cited.tychonoff_not_inverse_invariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsTychonoff X) perfectMappingClass

/-- Engelking 3.7.D.separation-axioms-not-inverse. Cited from Problem 3.12.20(e) or Example 5.1.40,
not proved here): normality (`IsNormalSpace`) is not an inverse invariant of perfect mappings. That
is, there is a perfect mapping `f : X → Y` onto `Y` such that `Y` is normal but `X` is not. -/
def Cited.normal_not_inverse_invariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsNormalSpace X) perfectMappingClass

/-- Engelking 3.7.D.separation-axioms-not-inverse, the claim for hereditary normality, as asserted
by the remark. Cited, not proved here: hereditary normality is not an inverse invariant of perfect
mappings. -/
def Cited.hereditarily_normal_not_inverse_invariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsHereditarilyNormal X)
    perfectMappingClass

/-- Engelking 3.7.D.separation-axioms-not-inverse, the claim for perfect normality, as asserted by
the remark. Cited, not proved here: perfect normality is not an inverse invariant of perfect
mappings. -/
def Cited.perfectly_normal_not_inverse_invariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsPerfectlyNormal X)
    perfectMappingClass

/-- Engelking 3.7.D.separation-axioms-not-inverse, the input the remark's reduction needs. The
remark says that the hereditary and perfect normality claims follow by mapping `I^c` onto a point,
and it points to Exercise 3.10.C(c). That exercise, as printed, concerns the square of the two-arrows
space, so this fact is an implicit premise of the remark and is not proved there. Cited, not proved
here: the Tychonoff cube of weight the continuum is not hereditarily normal. -/
def Cited.tychonoffCube_continuum_not_hereditarilyNormal : Prop :=
  ¬ IsHereditarilyNormal (TychonoffCube.{u} Cardinal.continuum.{u})

/-- Engelking 3.7.D.separation-axioms-not-inverse, the input the remark's reduction needs. As for
the hereditary case, the remark implicitly relies on this fact. Its pointer, Exercise 3.10.C(c),
concerns a different space. Cited, not proved here: the Tychonoff cube of weight the continuum is
not perfectly normal. -/
def Cited.tychonoffCube_continuum_not_perfectlyNormal : Prop :=
  ¬ IsPerfectlyNormal (TychonoffCube.{u} Cardinal.continuum.{u})

/-- A one-point space has the discrete topology, since Mathlib's topology on `PUnit` is `⊥`. -/
private instance discrete_punit : DiscreteTopology (PUnit.{u + 1}) := ⟨rfl⟩

/-- A discrete space is normal in the book's sense: every set is open, so the disjoint closed sets
themselves serve as disjoint open neighbourhoods, and `T₁` holds because the space is discrete. -/
private theorem isNormalSpace_of_discrete (Z : Type u) [TopologicalSpace Z] [DiscreteTopology Z] :
    IsNormalSpace Z :=
  ⟨inferInstance, fun _ _ _ _ hAB =>
    ⟨_, _, isOpen_discrete _, isOpen_discrete _, subset_rfl, subset_rfl, hAB⟩⟩

/-- The constant map of the Tychonoff cube `I^c` onto a one-point space is a perfect mapping. -/
theorem isPerfectMapping_tychonoffCube_continuum_toPoint :
    IsPerfectMapping (fun _ : TychonoffCube.{u} Cardinal.continuum.{u} => (PUnit.unit : PUnit.{u + 1})) := by
  refine ⟨inferInstance, ⟨continuous_const, fun F _ => isClosed_discrete _⟩, fun y => ?_⟩
  have : (fun _ : TychonoffCube.{u} Cardinal.continuum.{u} => (PUnit.unit : PUnit.{u + 1})) ⁻¹' {y} =
      Set.univ := by
    ext x
    simp [Subsingleton.elim y PUnit.unit]
  rw [this]
  exact isCompact_univ

/-- Engelking 3.7.D.separation-axioms-not-inverse. the constant map of the Tychonoff cube `I^c`
onto a one-point space is onto. -/
theorem surjective_tychonoffCube_continuum_toPoint :
    Function.Surjective
      (fun _ : TychonoffCube.{u} Cardinal.continuum.{u} => (PUnit.unit : PUnit.{u + 1})) := by
  intro y
  exact ⟨fun _ => 0, Subsingleton.elim _ _⟩

/-- Engelking 3.7.D.separation-axioms-not-inverse. a one-point space is hereditarily normal. -/
theorem isHereditarilyNormal_punit : IsHereditarilyNormal (PUnit.{u + 1}) := by
  intro M
  exact isNormalSpace_of_discrete M

/-- Engelking 3.7.D.separation-axioms-not-inverse. a one-point space is perfectly normal. -/
theorem isPerfectlyNormal_punit : IsPerfectlyNormal (PUnit.{u + 1}) :=
  ⟨isNormalSpace_of_discrete _, fun F _ => (isOpen_discrete F).isGδ⟩

/-- Engelking 3.7.D.separation-axioms-not-inverse. Hereditary normality is not an inverse invariant
of perfect mappings. The remark's argument maps `I^c` onto a one-point space, so the cited fact that
`I^c` is not hereditarily normal gives the claim. -/
theorem not_isInverseInvariantOf_isHereditarilyNormal
    (h : Cited.tychonoffCube_continuum_not_hereditarilyNormal.{u}) :
    Cited.hereditarily_normal_not_inverse_invariant_of_perfect.{u} := by
  intro hinv
  exact h (hinv _ _ _ isPerfectMapping_tychonoffCube_continuum_toPoint
    isPerfectMapping_tychonoffCube_continuum_toPoint.continuous
    surjective_tychonoffCube_continuum_toPoint isHereditarilyNormal_punit)

/-- Engelking 3.7.D.separation-axioms-not-inverse. Perfect normality is not an inverse invariant of
perfect mappings. The remark's argument maps `I^c` onto a one-point space, so the cited fact that
`I^c` is not perfectly normal gives the claim. -/
theorem not_isInverseInvariantOf_isPerfectlyNormal
    (h : Cited.tychonoffCube_continuum_not_perfectlyNormal.{u}) :
    Cited.perfectly_normal_not_inverse_invariant_of_perfect.{u} := by
  intro hinv
  exact h (hinv _ _ _ isPerfectMapping_tychonoffCube_continuum_toPoint
    isPerfectMapping_tychonoffCube_continuum_toPoint.continuous
    surjective_tychonoffCube_continuum_toPoint isPerfectlyNormal_punit)

end Engelking
