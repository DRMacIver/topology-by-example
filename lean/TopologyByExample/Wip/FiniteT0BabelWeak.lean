/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart04

/-!
# Weak equivalences and products of finite spaces

Based cubes and homotopies relative to their boundaries assemble coordinatewise.
This yields the product formula for homotopy groups, including a bijection in degree
zero, and shows that ordinary products preserve weak homotopy equivalences. In
particular a product of order complexes maps by a weak equivalence to the product
of the corresponding finite spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.Babel

open Topology Topology.Homotopy Function

section Map

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y))

/-- Postcompose a based cube with a continuous map. -/
def postLoop {n : ℕ} {x : X} (p : GenLoop (Fin n) X x) : GenLoop (Fin n) Y (f x) :=
  ⟨f.comp p.val, fun t ht ↦ congrArg f (p.property t ht)⟩

theorem postLoop_homotopic {n : ℕ} {x : X} {p q : GenLoop (Fin n) X x}
    (h : GenLoop.Homotopic p q) : GenLoop.Homotopic (postLoop f p) (postLoop f q) := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toContinuousMap := f.comp H.toContinuousMap
    map_zero_left := fun t ↦ congrArg f (H.apply_zero t)
    map_one_left := fun t ↦ congrArg f (H.apply_one t)
    prop' := fun s t ht ↦ congrArg f (H.eq_fst s ht) }⟩

/-- The map on based homotopy classes in any degree. -/
def induced (n : ℕ) (x : X) : π_ n X x → π_ n Y (f x) :=
  Quotient.map' (postLoop f) (fun _ _ h ↦ postLoop_homotopic f h)

private theorem postLoop_trans {n : ℕ} {x : X} (i : Fin n) (p q : GenLoop (Fin n) X x) :
    postLoop f (GenLoop.transAt i p q) =
      GenLoop.transAt i (postLoop f p) (postLoop f q) := by
  ext t
  simp only [postLoop, GenLoop.transAt, GenLoop.coe_copy, GenLoop.coe_coe, GenLoop.mk_apply,
    ContinuousMap.comp_apply]
  split_ifs <;> rfl

theorem induced_mul (n : ℕ) (x : X) (a b : π_ (n + 1) X x) :
    induced f (n + 1) x (a * b) = induced f (n + 1) x a * induced f (n + 1) x b := by
  refine Quotient.inductionOn₂ a b fun p q ↦ ?_
  let P := π_ (n + 1) X x
  let Q := π_ (n + 1) Y (f x)
  change induced f (n + 1) x (((· * ·) : P → P → P) (Quotient.mk' p) (Quotient.mk' q)) = _
  erw [HomotopyGroup.mul_spec (i := (0 : Fin (n + 1)))]
  change (Quotient.mk' (postLoop f (GenLoop.transAt 0 q p)) : Q) =
    ((· * ·) : Q → Q → Q) (Quotient.mk' (postLoop f p)) (Quotient.mk' (postLoop f q))
  erw [HomotopyGroup.mul_spec (i := (0 : Fin (n + 1))), postLoop_trans]
  rfl

/-- Bijections on all based homotopy classes, including path components in degree
zero. The first condition also tests surjectivity on components for empty domains. -/
def IsWeakEquivalence : Prop :=
  (∀ y, ∃ x, Joined (f x) y) ∧ ∀ n x, Bijective (induced f n x)

/-- The isomorphism on each positive homotopy group. -/
def weakMulEquiv (h : IsWeakEquivalence f) (n : ℕ) (x : X) :
    π_ (n + 1) X x ≃* π_ (n + 1) Y (f x) where
  toEquiv := Equiv.ofBijective _ (h.2 (n + 1) x)
  map_mul' := induced_mul f n x

end Map

variable {ι : Type*} {X Y : ι → Type*} [∀ i, TopologicalSpace (X i)]
  [∀ i, TopologicalSpace (Y i)]

/-- Coordinate projection as a continuous map. -/
def coord (i : ι) : C((∀ j, X j), X i) := ⟨fun x ↦ x i, continuous_apply i⟩

/-- Projection to each coordinate identifies based homotopy classes of cubes
in the product with tuples of classes. -/
private def productEquiv (n : ℕ) (x : ∀ i, X i) :
    π_ n (∀ i, X i) x ≃ (∀ i, π_ n (X i) (x i)) := by
  refine Equiv.ofBijective (fun a i ↦ induced (coord i) n x a) ⟨?_, ?_⟩
  · intro a b hab
    refine Quotient.inductionOn₂ a b (fun p q hpq ↦ ?_) hab
    have h (i : ι) : GenLoop.Homotopic (postLoop (coord i) p) (postLoop (coord i) q) :=
      Quotient.exact (congrFun hpq i)
    let H := fun i ↦ Classical.choice (h i)
    apply Quotient.sound
    exact ⟨{
      toContinuousMap := ContinuousMap.pi fun i ↦ (H i).toContinuousMap
      map_zero_left := fun t ↦ funext fun i ↦ (H i).apply_zero t
      map_one_left := fun t ↦ funext fun i ↦ (H i).apply_one t
      prop' := fun s t ht ↦ funext fun i ↦ (H i).eq_fst s ht }⟩
  · intro a
    choose p hp using fun i ↦ Quotient.exists_rep (a i)
    let q : GenLoop (Fin n) (∀ i, X i) x :=
      ⟨ContinuousMap.pi fun i ↦ (p i).val, fun t ht ↦ funext fun i ↦ (p i).property t ht⟩
    exact ⟨Quotient.mk' q, funext fun i ↦ hp i⟩

/-- Weak equivalences are preserved by products, without finiteness, countability,
or connectedness assumptions. -/
theorem weak_product (f : ∀ i, C(X i, Y i)) (h : ∀ i, IsWeakEquivalence (f i)) :
    IsWeakEquivalence (ContinuousMap.piMap f) := by
  constructor
  · intro y
    choose x hx using fun i ↦ (h i).1 (y i)
    exact ⟨x, Joined.pi hx⟩
  intro n x
  let e := Equiv.piCongrRight fun i ↦ Equiv.ofBijective _ ((h i).2 n (x i))
  let d := productEquiv n (ContinuousMap.piMap f x)
  have he : d ∘ induced (ContinuousMap.piMap f) n x = e ∘ productEquiv n x := by
    funext a
    exact Quotient.inductionOn a fun p ↦ rfl
  have hb := e.bijective.comp (productEquiv n x).bijective
  rw [← he] at hb
  simpa [Function.comp_def] using d.symm.bijective.comp hb

/-- A weak equivalence to a single coordinate exhibits each positive homotopy
group of its domain as a direct factor at the corresponding basepoint. -/
def splitWeak {Z : Type*} [TopologicalSpace Z] (i : ι) (f : C(Z, X i))
    (h : IsWeakEquivalence f) (n : ℕ) (x : ∀ j, X j) (z : Z) (hx : f z = x i) :
    π_ (n + 1) (∀ j, X j) x ≃*
      π_ (n + 1) Z z × (∀ j : {j // j ≠ i}, π_ (n + 1) (X j) (x j)) := by
  classical
  let G := fun j ↦ π_ (n + 1) (X j) (x j)
  let e : π_ (n + 1) (∀ j, X j) x ≃* (∀ j, G j) :=
    { toEquiv := productEquiv (n + 1) x
      map_mul' := fun a b ↦ funext fun j ↦ induced_mul (coord j) n x a b }
  let d : (∀ j, G j) ≃* G i × (∀ j : {j // j ≠ i}, G j) :=
    { toEquiv := Equiv.piSplitAt i G
      map_mul' := fun _ _ ↦ rfl }
  have a : G i ≃* π_ (n + 1) Z z := by
    change π_ (n + 1) (X i) (x i) ≃* _
    rw [← hx]
    exact (weakMulEquiv f h n z).symm
  exact (e.trans d).trans (MulEquiv.prodCongr a (.refl _))

open McCord McCord.Realization

/-- The McCord comparison is a weak equivalence, also for empty posets. -/
theorem weak_comparison {A : Type*} [PartialOrder A] [Fintype A] :
    IsWeakEquivalence (comparison (α := A)) := by
  constructor
  · intro y
    obtain ⟨x, rfl⟩ := comparison_surjective y
    exact ⟨x, Joined.refl _⟩
  intro n x
  have he : induced comparison n x = ⇑(homotopyGroupEquiv n x) := by
    funext a
    exact Quotient.inductionOn a fun p ↦ (homotopyGroupEquiv_mk p).symm
  rw [he]
  exact (homotopyGroupEquiv n x).bijective

/-- The ordinary product of finite posets has the weak homotopy type of the
ordinary product of their order complexes via the product of the McCord maps. -/
theorem weak_comparison_product (A : ι → Type*) [∀ i, PartialOrder (A i)]
    [∀ i, Fintype (A i)] :
    IsWeakEquivalence (ContinuousMap.piMap fun i ↦ comparison (α := A i)) :=
  weak_product _ (fun _ ↦ weak_comparison)

end TopologyByExample.FinitePoset.Babel
