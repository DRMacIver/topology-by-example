import Engelking.Glossary.Ch1

/-!
# Engelking 1.5.D.T1-neighbourhoods

Characterisation of `T₁`-spaces by neighbourhoods, and a consequence for one-point sets.
Neighbourhoods are Engelking's (open sets containing the point, `Engelking.IsNbhd`).
-/

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.5.D.T1-neighbourhoods: a space is `T₁` iff every point is the intersection of
all its neighbourhoods. -/
theorem t1Space_iff_sInter_isNbhd_eq_singleton (X : Type u) [TopologicalSpace X] :
    T1Space X ↔ ∀ x : X, ⋂₀ {U : Set X | IsNbhd x U} = {x} := by
  constructor
  · -- forward: a point `y ≠ x` is excluded by the open set `{y}ᶜ`, which is a neighbourhood of `x`
    intro h x
    ext y
    simp only [mem_sInter, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · intro hy
      by_contra hne
      have hU : IsNbhd x ({y}ᶜ : Set X) := ⟨isOpen_compl_singleton, fun e => hne e.symm⟩
      exact (hy _ hU) rfl
    · intro hy
      subst hy
      intro U hU
      exact hU.2
  · -- backward: for `x ≠ y`, `y` is not in the intersection of the neighbourhoods of `x`
    intro h
    rw [t1Space_iff_exists_open_mem_not_mem]
    intro x y hxy
    have hy : y ∉ ⋂₀ {U : Set X | IsNbhd x U} := by
      rw [h x]
      exact fun e => hxy (mem_singleton_iff.1 e).symm
    simp only [mem_sInter, mem_ofPred_eq, not_forall] at hy
    obtain ⟨U, hU, hyU⟩ := hy
    exact ⟨U, hU.1, hU.2, hyU⟩

/-- Engelking 1.5.D.T1-neighbourhoods: in a first-countable `T₁`-space, every one-point set is a
`G_δ`-set. -/
theorem isGδ_singleton_of_firstCountable_t1 (X : Type u) [TopologicalSpace X]
    (hfc : FirstCountable X) (ht1 : T1Space X) (x : X) :
    IsGδ ({x} : Set X) := by
  -- Engelking's first countability is Mathlib's `FirstCountableTopology`; then the singleton is a
  -- countable intersection of neighbourhoods of `x` (Mathlib's `IsGδ.singleton`).
  have : FirstCountableTopology X := firstCountable_iff.1 hfc
  have : T1Space X := ht1
  exact IsGδ.singleton x

end Engelking
