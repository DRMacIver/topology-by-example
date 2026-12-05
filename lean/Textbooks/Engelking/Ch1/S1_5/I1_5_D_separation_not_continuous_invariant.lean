import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- A two-point type carrying the discrete topology. A fresh name is used so that instance search
does not pick up the topology that `ULift Bool` already has. -/
private def D2 : Type u := ULift.{u} Bool

/-- A two-point type carrying the indiscrete topology (the one with only `∅` and the whole space
open). -/
private def I2 : Type u := ULift.{u} Bool

private instance : TopologicalSpace D2 := ⊥

private instance : TopologicalSpace I2 := ⊤

private instance : DiscreteTopology D2 := ⟨rfl⟩

/-- The two distinct points of `I2`. -/
private def p₁ : I2 := ULift.up true

/-- The two distinct points of `I2`. -/
private def p₀ : I2 := ULift.up false

private theorem p₁_ne_p₀ : p₁ ≠ p₀ := fun h => Bool.noConfusion (congrArg ULift.down h)

/-- A discrete space is regular in the book's sense. -/
private theorem discrete_isRegular (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsRegularSpace X := by
  unfold IsRegularSpace
  refine ⟨inferInstance, fun x F _ hx => ⟨{x}, F, isOpen_discrete _, isOpen_discrete _,
    rfl, subset_rfl, ?_⟩⟩
  exact Set.singleton_inter_eq_empty.2 hx

/-- A discrete space is Tychonoff in the book's sense. -/
private theorem discrete_isTychonoff (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsTychonoff X := by
  unfold IsTychonoff
  refine ⟨inferInstance, fun x F _ hx => ?_⟩
  classical
  refine ⟨fun z => if z ∈ F then (1 : unitInterval) else 0, continuous_of_discreteTopology,
    by simp [hx], fun y hy => by simp [hy]⟩

/-- A discrete space is normal in the book's sense. -/
private theorem discrete_isNormal (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsNormalSpace X := by
  unfold IsNormalSpace
  exact ⟨inferInstance, fun A B _ _ hAB =>
    ⟨A, B, isOpen_discrete _, isOpen_discrete _, subset_rfl, subset_rfl, hAB⟩⟩

/-- A discrete space is perfectly normal in the book's sense. -/
private theorem discrete_isPerfectlyNormal (X : Type u) [TopologicalSpace X]
    [DiscreteTopology X] : IsPerfectlyNormal X := by
  unfold IsPerfectlyNormal
  exact ⟨discrete_isNormal X, fun F _ => (isOpen_discrete F).isGδ⟩

/-- The book's regular, Tychonoff, normal and perfectly normal axioms each include `T₁`. -/
private theorem t1_of_isRegular {X : Type u} [TopologicalSpace X] (h : IsRegularSpace X) :
    T1Space X := (isRegularSpace_iff.1 h).1

private theorem t1_of_isTychonoff {X : Type u} [TopologicalSpace X] (h : IsTychonoff X) :
    T1Space X := (isTychonoff_iff.1 h).1

private theorem t1_of_isNormal {X : Type u} [TopologicalSpace X] (h : IsNormalSpace X) :
    T1Space X := (isNormalSpace_iff.1 h).1

private theorem t1_of_isPerfectlyNormal {X : Type u} [TopologicalSpace X]
    (h : IsPerfectlyNormal X) : T1Space X := t1_of_isNormal h.1

/-- The indiscrete two-point space is not `T₀`: the two points lie in the same open sets. -/
private theorem not_t0_I2 : ¬ T0Space I2 := by
  intro h
  obtain ⟨U, hU, hxy⟩ := t0Space_iff_exists_open_exactly_one.1 h p₁ p₀ p₁_ne_p₀
  rcases (isOpen_top_iff U).1 hU with h1 | h1 <;> subst h1 <;> simp_all

/-- The indiscrete two-point space is not `T₁` (its singletons are not closed). -/
private theorem not_t1_I2 : ¬ T1Space I2 := by
  intro h
  have hc : IsClosed ({p₁} : Set I2) := isClosed_singleton
  have ho : IsOpen ({p₁} : Set I2)ᶜ := hc.isOpen_compl
  rcases (isOpen_top_iff _).1 ho with h1 | h1
  · have hmem : p₀ ∈ ({p₁} : Set I2)ᶜ := fun hh => p₁_ne_p₀ hh.symm
    rw [h1] at hmem
    exact hmem
  · have hmem : p₁ ∈ ({p₁} : Set I2)ᶜ := by rw [h1]; trivial
    exact hmem rfl

/-- Engelking 1.5.D.separation-not-continuous-invariant.
Every topological space is the image of a discrete space under a continuous surjection.
The witness is the underlying type with the discrete topology, mapped by the identity. -/
theorem exists_discrete_continuous_surjection (Y : Type u) [TopologicalSpace Y] :
    ∃ (X : Type u) (_ : TopologicalSpace X), DiscreteTopology X ∧
      ∃ f : X → Y, Continuous f ∧ Function.Surjective f := by
  refine ⟨Y, ⊥, ?_, id, @Continuous.mk Y Y ⊥ _ id (fun _ _ => trivial), Function.surjective_id⟩
  exact @DiscreteTopology.mk Y ⊥ rfl

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₀` is not invariant under continuous surjections: some `T₀` space has a continuous
surjective image which is not `T₀`. -/
theorem t0Space_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T0Space X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧ ¬ T0Space Y := by
  exact ⟨D2, I2, inferInstance, inferInstance, inferInstance, id, continuous_of_discreteTopology,
    Function.surjective_id, not_t0_I2⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₁` is not invariant under continuous surjections: some `T₁` space has a continuous
surjective image which is not `T₁`. -/
theorem t1Space_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T1Space X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧ ¬ T1Space Y := by
  exact ⟨D2, I2, inferInstance, inferInstance, inferInstance, id, continuous_of_discreteTopology,
    Function.surjective_id, not_t1_I2⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₂` is not invariant under continuous surjections: some Hausdorff space has a
continuous surjective image which is not `T₂`. -/
theorem t2Space_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T2Space X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧ ¬ T2Space Y := by
  exact ⟨D2, I2, inferInstance, inferInstance, inferInstance, id, continuous_of_discreteTopology,
    Function.surjective_id, fun h => not_t1_I2 (by have := h; exact inferInstance)⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₃` (book-regular) is not invariant under continuous surjections: some regular space
has a continuous surjective image which is not regular. -/
theorem isRegularSpace_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsRegularSpace X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧
        ¬ IsRegularSpace Y := by
  exact ⟨D2, I2, inferInstance, inferInstance, discrete_isRegular D2, id,
    continuous_of_discreteTopology, Function.surjective_id, fun h => not_t1_I2 (t1_of_isRegular h)⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₃½` (book-Tychonoff) is not invariant under continuous surjections: some Tychonoff
space has a continuous surjective image which is not Tychonoff. -/
theorem isTychonoff_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsTychonoff X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧
        ¬ IsTychonoff Y := by
  exact ⟨D2, I2, inferInstance, inferInstance, discrete_isTychonoff D2, id,
    continuous_of_discreteTopology, Function.surjective_id,
    fun h => not_t1_I2 (t1_of_isTychonoff h)⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₄` (book-normal) is not invariant under continuous surjections: some normal space
has a continuous surjective image which is not normal. -/
theorem isNormalSpace_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsNormalSpace X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧
        ¬ IsNormalSpace Y := by
  exact ⟨D2, I2, inferInstance, inferInstance, discrete_isNormal D2, id,
    continuous_of_discreteTopology, Function.surjective_id, fun h => not_t1_I2 (t1_of_isNormal h)⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₆` (book-perfectly-normal) is not invariant under continuous surjections: some
perfectly normal space has a continuous surjective image which is not perfectly normal. -/
theorem isPerfectlyNormal_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsPerfectlyNormal X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧
        ¬ IsPerfectlyNormal Y := by
  exact ⟨D2, I2, inferInstance, inferInstance, discrete_isPerfectlyNormal D2, id,
    continuous_of_discreteTopology, Function.surjective_id,
    fun h => not_t1_I2 (t1_of_isPerfectlyNormal h)⟩

end Engelking
