import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_8
open Set Topology
namespace Engelking

universe u

variable {X Y : Type u}

/-- Auxiliary: a continuous map between cofinite-at-point topologies, as a bijection sending
base point to base point, is continuous. Open sets of the target either avoid the base point
(then so does the preimage) or have finite complement (whose preimage is finite by injectivity). -/
private theorem cof_continuous_of_bijective (x₀ : X) (y₀ : Y) (f : X → Y)
    (hf : Function.Bijective f) (hx : f x₀ = y₀) :
    @Continuous X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) f := by
  refine @continuous_def X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) f |>.2 ?_
  intro V hV
  rcases (isOpen_cofiniteAtPoint_iff y₀ V).1 hV with h | h
  · refine (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl ?_)
    intro hx0
    exact h (by rw [← hx]; exact hx0)
  · refine (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr ?_)
    rw [← Set.preimage_compl]
    exact h.preimage hf.injective.injOn

/-- Engelking 1.4.20. Any bijection between two sets carrying the discrete topology is a
homeomorphism. -/
theorem discrete_isHomeomorphism_of_bijective (f : X → Y) (hf : Function.Bijective f) :
    @IsHomeomorphism X Y ⊥ ⊥ f := by
  refine ⟨continuous_bot, hf, (Equiv.ofBijective f hf).symm, ?_, continuous_bot⟩
  intro x
  exact (Equiv.ofBijective f hf).symm_apply_apply x

/-- Engelking 1.4.20. Two discrete spaces are homeomorphic exactly when their underlying sets
have the same cardinality. -/
theorem discrete_homeomorphic_iff_mk_eq :
    @Homeomorphic X Y ⊥ ⊥ ↔ Cardinal.mk X = Cardinal.mk Y := by
  constructor
  · rintro ⟨f, hf⟩
    exact Cardinal.mk_congr (Equiv.ofBijective f hf.2.1)
  · intro h
    obtain ⟨e⟩ := Cardinal.eq.1 h
    exact ⟨e, discrete_isHomeomorphism_of_bijective e e.bijective⟩

/-- Engelking 1.4.20. Two discrete spaces whose underlying sets have distinct cardinalities are
not homeomorphic. -/
theorem discrete_not_homeomorphic_of_mk_ne (h : Cardinal.mk X ≠ Cardinal.mk Y) :
    ¬ @Homeomorphic X Y ⊥ ⊥ := by
  rw [discrete_homeomorphic_iff_mk_eq]
  exact h

/-- Engelking 1.4.20. For infinite sets `X` and `Y` with the topologies of 1.1.8 (based at points
`x₀` and `y₀`), every one-to-one map of `X` onto `Y` sending `x₀` to `y₀` is a homeomorphism. -/
theorem cofiniteAtPoint_isHomeomorphism_of_bijective [Infinite X] [Infinite Y]
    (x₀ : X) (y₀ : Y) (f : X → Y) (hf : Function.Bijective f) (hx : f x₀ = y₀) :
    @IsHomeomorphism X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) f := by
  let e := Equiv.ofBijective f hf
  have hinv : Function.LeftInverse e.symm f := fun x => e.symm_apply_apply x
  have hinvR : Function.Bijective e.symm := e.symm.bijective
  have hy : e.symm y₀ = x₀ := by
    apply e.injective
    rw [e.apply_symm_apply]
    exact hx.symm
  refine ⟨cof_continuous_of_bijective x₀ y₀ f hf hx, hf,
    e.symm, hinv, ?_⟩
  exact cof_continuous_of_bijective y₀ x₀ e.symm hinvR hy

/-- Engelking 1.4.20. For infinite sets `X` and `Y` of the same cardinality, with the topologies
of 1.1.8 based at points `x₀` and `y₀`, the two spaces are homeomorphic. -/
theorem cofiniteAtPoint_homeomorphic_of_mk_eq [Infinite X] [Infinite Y]
    (x₀ : X) (y₀ : Y) (h : Cardinal.mk X = Cardinal.mk Y) :
    @Homeomorphic X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.1 h
  -- Compose `e` with a transposition moving `e x₀` to `y₀`.
  let f : X → Y := fun x => Equiv.swap (e x₀) y₀ (e x)
  have hf : Function.Bijective f := (Equiv.swap (e x₀) y₀).bijective.comp e.bijective
  have hx : f x₀ = y₀ := Equiv.swap_apply_left _ _
  exact ⟨f, cofiniteAtPoint_isHomeomorphism_of_bijective x₀ y₀ f hf hx⟩

/-- Engelking 1.4.20. For infinite sets `X` and `Y` with the topologies of 1.1.8 based at points
`x₀` and `y₀`, if their cardinalities differ then the spaces are not homeomorphic. -/
theorem cofiniteAtPoint_not_homeomorphic_of_mk_ne [Infinite X] [Infinite Y]
    (x₀ : X) (y₀ : Y) (h : Cardinal.mk X ≠ Cardinal.mk Y) :
    ¬ @Homeomorphic X Y (cofiniteAtPoint x₀) (cofiniteAtPoint y₀) := by
  rintro ⟨f, hf⟩
  exact h (Cardinal.mk_congr (Equiv.ofBijective f hf.2.1))

end Engelking
