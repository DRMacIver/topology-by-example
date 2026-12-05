import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_8
import Engelking.Ch2.S2_1.I2_1_6
import Engelking.Ch2.S2_3.I2_3_4

open Set Topology

namespace Engelking

universe u

/-- A copy of the factor `X s` inside the product: put a point `a` at coordinate `s` and keep the
coordinates of a fixed point `y` elsewhere. This is a continuous injection that has the projection
`x ↦ x s` as a continuous left inverse, so it is an embedding. -/
private theorem isEmbedding_update {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    [DecidableEq S] (y : ∀ s, X s) (s : S) :
    IsEmbedding (fun a : X s => Function.update y s a) := by
  have hc : Continuous (fun a : X s => Function.update y s a) :=
    (continuous_const (y := y)).update s continuous_id
  exact Function.LeftInverse.isEmbedding (f := fun x : ∀ t, X t => x s)
    (fun a => Function.update_self s a y) (continuous_apply s) hc

/-- The same copy of `X s` is closed in the product when the other factors are `T₁`: it is the
intersection of the closed sets `{x | x t = y t}` over `t ≠ s`. -/
private theorem isClosedEmbedding_update {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] [DecidableEq S] (y : ∀ s, X s) (s : S)
    (hT1 : ∀ t, T1Space (X t)) :
    IsClosedEmbedding (fun a : X s => Function.update y s a) := by
  refine ⟨isEmbedding_update y s, ?_⟩
  have hrange : Set.range (fun a : X s => Function.update y s a) =
      ⋂ t, ⋂ (_ : t ≠ s), {x : ∀ t, X t | x t = y t} := by
    ext x
    simp only [Set.mem_range, Set.mem_iInter, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨a, rfl⟩ t ht
      exact Function.update_of_ne ht a y
    · intro hx
      refine ⟨x s, ?_⟩
      funext t
      by_cases ht : t = s
      · subst ht
        simp
      · rw [Function.update_of_ne ht]
        exact (hx t ht).symm
  rw [hrange]
  refine isClosed_iInter fun t => isClosed_iInter fun _ => ?_
  have := hT1 t
  exact (isClosed_singleton (x := y t)).preimage (continuous_apply t)

/-- Engelking 2.3.11. A Cartesian product of `T₀`-spaces is a `T₀`-space. -/
theorem t0Space_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T0Space (X s)) : T0Space (∀ s, X s) := by
  have : ∀ s, T0Space (X s) := h
  infer_instance

/-- Engelking 2.3.11. A Cartesian product of `T₁`-spaces is a `T₁`-space. -/
theorem t1Space_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T1Space (X s)) : T1Space (∀ s, X s) := by
  have : ∀ s, T1Space (X s) := h
  infer_instance

/-- Engelking 2.3.11. A Cartesian product of Hausdorff (`T₂`) spaces is a Hausdorff space. -/
theorem t2Space_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T2Space (X s)) : T2Space (∀ s, X s) := by
  have : ∀ s, T2Space (X s) := h
  infer_instance

/-- Engelking 2.3.11. A Cartesian product of regular (`T₃`) spaces is a regular space. -/
theorem isRegularSpace_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsRegularSpace (X s)) : IsRegularSpace (∀ s, X s) := by
  have : ∀ s, T3Space (X s) := fun s => isRegularSpace_iff_t3Space.1 (h s)
  exact isRegularSpace_iff_t3Space.2 inferInstance

/-- Engelking 2.3.11. A Cartesian product of Tychonoff (`T₃½`) spaces is a Tychonoff space. -/
theorem isTychonoff_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsTychonoff (X s)) : IsTychonoff (∀ s, X s) := by
  have : ∀ s, T35Space (X s) := fun s => isTychonoff_iff_t35Space.1 (h s)
  exact isTychonoff_iff_t35Space.2 inferInstance

/-- Engelking 2.3.11. If a non-empty Cartesian product is a `T₀`-space, so is each factor. -/
theorem t0Space_of_pi_t0Space {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : T0Space (∀ s, X s)) : ∀ s, T0Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  exact (isEmbedding_update y s).t0Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a `T₁`-space, so is each factor. -/
theorem t1Space_of_pi_t1Space {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : T1Space (∀ s, X s)) : ∀ s, T1Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  exact (isEmbedding_update y s).t1Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a Hausdorff (`T₂`) space, so is each
factor. -/
theorem t2Space_of_pi_t2Space {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : T2Space (∀ s, X s)) : ∀ s, T2Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  exact (isEmbedding_update y s).t2Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a regular (`T₃`) space, so is each
factor. -/
theorem isRegularSpace_of_pi_isRegularSpace {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsRegularSpace (∀ s, X s)) : ∀ s, IsRegularSpace (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h3 : T3Space (∀ s, X s) := isRegularSpace_iff_t3Space.1 h
  exact isRegularSpace_iff_t3Space.2 (isEmbedding_update y s).t3Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a Tychonoff (`T₃½`) space, so is each
factor. -/
theorem isTychonoff_of_pi_isTychonoff {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsTychonoff (∀ s, X s)) : ∀ s, IsTychonoff (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h35 : T35Space (∀ s, X s) := isTychonoff_iff_t35Space.1 h
  exact isTychonoff_iff_t35Space.2 (isEmbedding_update y s).t35Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a normal (`T₄`) space, so is each
factor. -/
theorem isNormalSpace_of_pi_isNormalSpace {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsNormalSpace (∀ s, X s)) : ∀ s, IsNormalSpace (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h4 : T4Space (∀ s, X s) := isNormalSpace_iff_t4Space.1 h
  have hT1 : ∀ t, T1Space (X t) := fun t => (isEmbedding_update y t).t1Space
  exact isNormalSpace_iff_t4Space.2 (isClosedEmbedding_update y s hT1).t4Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a `T₅`-space (hereditarily normal), so is
each factor. -/
theorem isT5Space_of_pi_isT5Space {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsT5Space (∀ s, X s)) : ∀ s, IsT5Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h5 : T5Space (∀ s, X s) := isT5Space_iff_t5Space.1 h
  exact isT5Space_iff_t5Space.2 (isEmbedding_update y s).t5Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a `T₆`-space (perfectly normal), so is
each factor. -/
theorem isT6Space_of_pi_isT6Space {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsT6Space (∀ s, X s)) : ∀ s, IsT6Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h6 : T6Space (∀ s, X s) := isPerfectlyNormal_iff_t6Space.1 h
  exact isPerfectlyNormal_iff_t6Space.2 (isEmbedding_update y s).t6Space

end Engelking
