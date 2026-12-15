/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Disjoint sum of indiscrete spaces of all finite sizes

The disjoint union `Σ n : ℕ, Fin (n + 1)` where the `n`-th summand carries the indiscrete
topology of size `n + 1`. Every homeomorphism preserves closures of singletons and hence their
cardinalities, so the homeomorphism orbits are precisely the individual summands. Thus the space
has open orbits, infinitely many orbits, and is not `T₁`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SatW2SumFiniteIndiscrete

/-- A point in the disjoint sum of indiscrete spaces of sizes `1, 2, 3, ...`. -/
@[ext]
structure Space where
  /-- Index `n` of the `(n + 1)`-point indiscrete summand. -/
  size : ℕ
  /-- Coordinate within the `(size + 1)`-point summand. -/
  pt : Fin (size + 1)
deriving DecidableEq

instance : Nonempty Space := ⟨⟨0, 0⟩⟩

instance : Nontrivial Space :=
  ⟨⟨⟨0, 0⟩, ⟨1, 0⟩, fun h ↦ by cases h⟩⟩

instance : TopologicalSpace Space :=
  TopologicalSpace.induced Space.size (⊥ : TopologicalSpace ℕ)

/-- A set is open iff it is a union of summands. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ x y : Space, x.size = y.size → x ∈ U → y ∈ U := by
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨S, -, rfl⟩ x y hxy hx
    simpa [hxy] using hx
  · intro h
    refine ⟨Space.size '' U, isOpen_discrete _, ?_⟩
    ext y
    simp only [mem_preimage, mem_image]
    exact ⟨fun ⟨x, hx, hxy⟩ ↦ h x y hxy hx, fun hy ↦ ⟨y, hy, rfl⟩⟩

/-- Every summand `{y | y.size = n}` is open. -/
theorem isOpen_fibre (n : ℕ) : IsOpen {y : Space | y.size = n} := by
  rw [isOpen_iff]
  intro x y hxy hx
  exact hxy.symm.trans hx

/-- Every summand `{y | y.size = n}` is closed. -/
theorem isClosed_fibre (n : ℕ) : IsClosed {y : Space | y.size = n} := by
  rw [← isOpen_compl_iff, isOpen_iff]
  intro x y hxy hx hy
  exact hx (hxy.trans hy)

/-- The closure of a singleton `{x}` is its entire summand. -/
theorem closure_singleton (x : Space) :
    closure ({x} : Set Space) = {y : Space | y.size = x.size} := by
  apply subset_antisymm
  · exact closure_minimal (by simp) (isClosed_fibre x.size)
  · intro y hy
    rw [mem_closure_iff]
    intro U hU hyU
    exact ⟨x, isOpen_iff.mp hU y x hy hyU, rfl⟩

/-- The `n`-th summand is in bijection with `Fin (n + 1)`. -/
def fibreEquiv (n : ℕ) : ({y : Space | y.size = n} : Set Space) ≃ Fin (n + 1) where
  toFun y := y.property ▸ y.val.pt
  invFun i := ⟨⟨n, i⟩, rfl⟩
  left_inv y := by
    rcases y with ⟨⟨m, j⟩, rfl⟩
    rfl
  right_inv i := rfl

/-- Every autohomeomorphism preserves the summand index. -/
theorem homeomorph_size_eq (h : Space ≃ₜ Space) (x : Space) : (h x).size = x.size := by
  have himg : h '' closure ({x} : Set Space) = closure ({h x} : Set Space) := by
    rw [h.image_closure, image_singleton]
  rw [closure_singleton, closure_singleton] at himg
  let heq : ({y : Space | y.size = x.size} : Set Space) ≃
      ({y : Space | y.size = (h x).size} : Set Space) :=
    { toFun := fun y ↦ ⟨h y.val, himg ▸ mem_image_of_mem h y.property⟩
      invFun := fun y ↦ ⟨h.symm y.val, by
        have hy : y.val ∈ h '' {z : Space | z.size = x.size} := himg.symm ▸ y.property
        rcases hy with ⟨z, hz, hzy⟩
        rw [← hzy, h.symm_apply_apply]
        exact hz⟩
      left_inv := fun y ↦ Subtype.ext (h.symm_apply_apply y.val)
      right_inv := fun y ↦ Subtype.ext (h.apply_symm_apply y.val) }
  have hfin : Fin (x.size + 1) ≃ Fin ((h x).size + 1) :=
    (fibreEquiv x.size).symm.trans (heq.trans (fibreEquiv (h x).size))
  have hcard := Fintype.card_congr hfin
  simp only [Fintype.card_fin] at hcard
  omega

/-- Any two points in the same summand are related by an autohomeomorphism. -/
theorem exists_homeomorph_of_size_eq {x y : Space} (hxy : x.size = y.size) :
    ∃ h : Space ≃ₜ Space, h x = y := by
  let σ : Equiv.Perm (Fin (x.size + 1)) := Equiv.swap x.pt (hxy ▸ y.pt)
  let f : Space → Space := fun z ↦
    if hz : z.size = x.size then ⟨x.size, σ (hz ▸ z.pt)⟩ else z
  have hf_size : ∀ z, (f z).size = z.size := by
    intro z
    dsimp [f]
    split_ifs with hz
    · exact hz.symm
    · rfl
  have hf_invol : Function.Involutive f := by
    intro z
    by_cases hz : z.size = x.size
    · rcases z with ⟨m, j⟩
      dsimp only at hz
      subst hz
      simp [f, σ]
    · simp [f, hz]
  let e : Space ≃ Space := ⟨f, f, hf_invol, hf_invol⟩
  have hcont : Continuous f := by
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff] at hU ⊢
    intro a b hab ha
    exact hU (f a) (f b) ((hf_size a).trans (hab.trans (hf_size b).symm)) ha
  refine ⟨⟨e, hcont, hcont⟩, ?_⟩
  change f x = y
  dsimp [f]
  simp only [σ, Equiv.swap_apply_left]
  cases y
  cases hxy
  rfl

/-- Every homeomorphism orbit is a single summand and hence open. -/
instance openOrbitsSpace : OpenOrbitsSpace Space := by
  constructor
  intro x
  have horb : {y : Space | ∃ h : Space ≃ₜ Space, h x = y} = {y : Space | y.size = x.size} := by
    ext y
    constructor
    · rintro ⟨h, rfl⟩
      exact homeomorph_size_eq h x
    · intro hy
      exact exists_homeomorph_of_size_eq hy.symm
  rw [horb]
  exact isOpen_fibre x.size

/-- The space has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬ FinitelyManyOrbitsSpace Space := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  rintro ⟨S, hS, hcov⟩
  have huniv : Space.size '' S = Set.univ := by
    ext n
    simp only [mem_image, mem_univ, iff_true]
    obtain ⟨s, hs, h, hh⟩ := hcov ⟨n, 0⟩
    refine ⟨s, hs, ?_⟩
    have := homeomorph_size_eq h s
    rw [hh] at this
    exact this.symm
  exact Set.infinite_univ (huniv ▸ hS.image Space.size)

/-- The space is not `T₁`, since the two-point summand is indiscrete. -/
theorem not_t1Space : ¬ T1Space Space := by
  intro h
  let a : Space := ⟨1, ⟨0, by omega⟩⟩
  let b : Space := ⟨1, ⟨1, by omega⟩⟩
  have hmem : b ∈ closure ({a} : Set Space) := by
    rw [closure_singleton]
    rfl
  rw [IsClosed.closure_eq isClosed_singleton] at hmem
  have : (1 : ℕ) = 0 := congrArg (fun z : Space ↦ z.pt.val) hmem
  omega

end TopologyByExample.SatW2SumFiniteIndiscrete
