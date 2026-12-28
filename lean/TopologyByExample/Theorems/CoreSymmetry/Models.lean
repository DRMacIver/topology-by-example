/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.CompactDispersionRemainder
public import TopologyByExample.Theorems.Compactness
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Topology.Algebra.Monoid

/-!
# Independent group properties under finite products

A group used as the base level needs continuous multiplication, but
inversion may fail to be continuous. Four properties are tested
independently, each passing to a product exactly when it holds in both
factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CoreSymmetry

/-- A nontrivial admissible group with the four specified laws. -/
def HasModel (a c t o : Bool) : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    Nontrivial G ∧ T2Space G ∧ SecondCountableTopology G ∧ SigmaCompactSpace G ∧
    CountableDimensionalSpace G ∧ ContinuousMul G ∧
    ((∀ x y : G, x * y = y * x) ↔ a = true) ∧ (Countable G ↔ c = true) ∧
    ((∀ x : G, IsOfFinOrder x) ↔ t = true) ∧ (Continuous (Inv.inv : G → G) ↔ o = true)

namespace HasModel

variable {G H : Type*} [Group G] [Group H]

private theorem prod_comm :
    (∀ x y : G × H, x * y = y * x) ↔ (∀ x y : G, x * y = y * x) ∧
      (∀ x y : H, x * y = y * x) := by
  refine ⟨fun h ↦ ⟨fun x y ↦ ?_, fun x y ↦ ?_⟩, ?_⟩
  · exact congrArg Prod.fst (h (x, 1) (y, 1))
  · exact congrArg Prod.snd (h (1, x) (1, y))
  · rintro ⟨h, k⟩ ⟨x, y⟩ ⟨z, u⟩
    exact Prod.ext (h x z) (k y u)

private theorem prod_count : Countable (G × H) ↔ Countable G ∧ Countable H := by
  constructor
  · intro h
    exact ⟨(show LeftInverse Prod.fst (fun x : G ↦ (x, (1 : H))) from
      fun _ ↦ rfl).injective.countable,
      (show LeftInverse Prod.snd (fun y : H ↦ ((1 : G), y)) from
        fun _ ↦ rfl).injective.countable⟩
  · rintro ⟨_, _⟩
    infer_instance

private theorem prod_torsion :
    (∀ x : G × H, IsOfFinOrder x) ↔ (∀ x : G, IsOfFinOrder x) ∧
      (∀ x : H, IsOfFinOrder x) := by
  constructor
  · intro h
    exact ⟨fun x ↦ (MonoidHom.fst G H).isOfFinOrder (h (x, 1)),
      fun y ↦ (MonoidHom.snd G H).isOfFinOrder (h (1, y))⟩
  · rintro ⟨h, k⟩ ⟨x, y⟩
    obtain ⟨m, hm, hx⟩ := isOfFinOrder_iff_pow_eq_one.mp (h x)
    obtain ⟨n, hn, hy⟩ := isOfFinOrder_iff_pow_eq_one.mp (k y)
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨m * n, Nat.mul_pos hm hn, ?_⟩
    apply Prod.ext
    · simp [pow_mul, hx]
    · rw [Nat.mul_comm]
      simp [pow_mul, hy]

private theorem prod_inv [TopologicalSpace G] [TopologicalSpace H] :
    Continuous (Inv.inv : G × H → G × H) ↔
      Continuous (Inv.inv : G → G) ∧ Continuous (Inv.inv : H → H) := by
  constructor
  · intro h
    exact ⟨h.fst.comp (continuous_id.prodMk (continuous_const (y := (1 : H)))),
      h.snd.comp ((continuous_const (y := (1 : G))).prodMk continuous_id)⟩
  · rintro ⟨h, k⟩
    exact (h.comp continuous_fst).prodMk (k.comp continuous_snd)

variable {a c t o a' c' t' o' : Bool}

/-- All four laws on a product are the respective conjunctions. -/
theorem prod (h : HasModel a c t o) (k : HasModel a' c' t' o') :
    HasModel (a && a') (c && c') (t && t') (o && o') := by
  obtain ⟨G, _, _, _, _, _, _, _, _, ha, hc, ht, ho⟩ := h
  obtain ⟨H, _, _, _, _, _, _, _, _, ka, kc, kt, ko⟩ := k
  refine ⟨G × H, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, PolishSpaces.prod_countableDimensional, inferInstance,
    ?_, ?_, ?_, ?_⟩
  · rw [prod_comm, ha, ka, Bool.and_eq_true]
  · rw [prod_count, hc, kc, Bool.and_eq_true]
  · rw [prod_torsion, ht, kt, Bool.and_eq_true]
  · rw [prod_inv, ho, ko, Bool.and_eq_true]

/-- Countable paratopological groups automatically satisfy the two
countable covering requirements. -/
theorem of_countable (X : Type) [Group X] [TopologicalSpace X] [Nontrivial X]
    [T2Space X] [SecondCountableTopology X] [ContinuousMul X] [Countable X]
    (ha : (∀ x y : X, x * y = y * x) ↔ a = true)
    (ht : (∀ x : X, IsOfFinOrder x) ↔ t = true)
    (ho : Continuous (Inv.inv : X → X) ↔ o = true) : HasModel a true t o := by
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    sigmaCompactSpace_of_countable, ?_, inferInstance, ha, iff_of_true inferInstance rfl, ht, ho⟩
  apply PolishSpaces.countableDimensional_of_countable_cover (fun x : X ↦ {x})
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, rfl⟩
  · exact fun _ ↦ PolishSpaces.countableDimensional_of_subsingleton

/-- A finite group with the discrete topology. -/
theorem of_finite (X : Type) [Group X] [Nontrivial X] [Finite X]
    (ha : (∀ x y : X, x * y = y * x) ↔ a = true) : HasModel a true true true := by
  let _ : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact of_countable X ha (iff_of_true isOfFinOrder_of_finite rfl)
    (iff_of_true continuous_of_discreteTopology rfl)

end HasModel

end TopologyByExample.CoreSymmetry
