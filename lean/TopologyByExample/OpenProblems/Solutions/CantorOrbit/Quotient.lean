/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Base

/-!
# The antipodal quotient of a countable product of spheres

The outer product of a unit vector with itself identifies exactly its two possible
signs. In a countable product the fibers of the resulting open map are therefore
Cantor spaces. An orbit on which a continuous function is constant is obtained by
intersecting the closed sets that require invariance in finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

/-- The full product of the spheres from the finite blocks. -/
abbrev SphereProduct := (i : ℕ) → Sphere (2 ^ i)

private theorem exists_nonzero_coord {d : ℕ} (x : Sphere d) : ∃ i, x.val i ≠ 0 := by
  by_contra! h
  have hs := x.property
  simp [h] at hs

private theorem antipode_ne {d : ℕ} (x : Sphere d) : antipode x ≠ x := by
  intro he
  obtain ⟨i, hi⟩ := exists_nonzero_coord x
  have h : -(x.val i) = x.val i := congrFun (congrArg Subtype.val he) i
  exact hi (by linarith)

private theorem continuous_antipode {d : ℕ} : Continuous (antipode : Sphere d → Sphere d) :=
  continuous_subtypeVal.neg.subtype_mk _

private def outer {d : ℕ} (x : Sphere d) : Fin (d + 1) → Fin (d + 1) → ℝ :=
  fun i j ↦ x.val i * x.val j

private theorem continuous_outer {d : ℕ} : Continuous (outer : Sphere d → _) :=
  continuous_pi fun i ↦ continuous_pi fun j ↦
    ((continuous_apply i).comp continuous_subtypeVal).mul
      ((continuous_apply j).comp continuous_subtypeVal)

private theorem outer_antipode {d : ℕ} (x : Sphere d) : outer (antipode x) = outer x := by
  funext i j
  exact neg_mul_neg _ _

private theorem eq_or_antipode_of_outer_eq {d : ℕ} {x y : Sphere d} (he : outer x = outer y) :
    y = x ∨ y = antipode x := by
  obtain ⟨i, hi⟩ := exists_nonzero_coord x
  have hab (j : Fin (d + 1)) : x.val i * x.val j = y.val i * y.val j :=
    congrFun (congrFun he i) j
  have hsq := hab i
  have hzero : (y.val i - x.val i) * (y.val i + x.val i) = 0 := by nlinarith
  rcases mul_eq_zero.mp hzero with h | h
  · have hy : y.val i = x.val i := sub_eq_zero.mp h
    left
    apply Subtype.ext
    funext j
    apply mul_left_cancel₀ hi
    simpa only [hy] using (hab j).symm
  · have hy : y.val i = -x.val i := eq_neg_of_add_eq_zero_left h
    right
    apply Subtype.ext
    funext j
    change y.val j = -x.val j
    apply mul_left_cancel₀ hi
    have hj := hab j
    rw [hy] at hj
    linarith only [hj, neg_mul (x.val i) (y.val j), mul_neg (x.val i) (x.val j)]

/-- Turn any chosen set of coordinates of the sphere product to their antipodes. -/
def spin (e : ℕ → Bool) (x : SphereProduct) : SphereProduct :=
  fun i ↦ if e i then antipode (x i) else x i

private theorem continuous_spin (e : ℕ → Bool) : Continuous (spin e) := by
  apply continuous_pi
  intro i
  change Continuous (fun x : SphereProduct ↦ if e i then antipode (x i) else x i)
  split
  · exact continuous_antipode.comp (continuous_apply i)
  · exact continuous_apply i

private theorem continuous_spin_bits (x : SphereProduct) :
    Continuous (fun e : ℕ → Bool ↦ spin e x) :=
  continuous_pi fun i ↦
    (continuous_of_discreteTopology : Continuous (fun b : Bool ↦ if b then antipode (x i) else x i))
      |>.comp (continuous_apply i)

/-- Encode the orbit by the outer product of each coordinate with itself. -/
def orbitCode (x : SphereProduct) :
    (i : ℕ) → Fin (2 ^ i + 1) → Fin (2 ^ i + 1) → ℝ :=
  fun i j k ↦ (x i).val j * (x i).val k

private theorem continuous_orbitCode : Continuous orbitCode :=
  continuous_pi fun i ↦ continuous_outer.comp (continuous_apply i)

/-- A concrete metrizable model of the product of the antipodal quotients. -/
abbrev OrbitSpace := ↥(range orbitCode)

instance : CompactSpace OrbitSpace :=
  isCompact_iff_compactSpace.mp (isCompact_range continuous_orbitCode)


/-- The orbit projection represented by the sequence of outer products. -/
def orbitProjection (x : SphereProduct) : OrbitSpace := ⟨orbitCode x, mem_range_self x⟩

/-- The orbit projection is continuous. -/
theorem continuous_orbitProjection : Continuous orbitProjection :=
  continuous_orbitCode.subtype_mk _

/-- The orbit projection is onto. -/
theorem orbitProjection_surjective : Function.Surjective orbitProjection := by
  rintro ⟨_, ⟨x, rfl⟩⟩
  exact ⟨x, rfl⟩

/-- Two points have the same projection exactly when a sign change takes one to the other. -/
theorem orbitProjection_eq_iff {x y : SphereProduct} :
    orbitProjection x = orbitProjection y ↔ ∃ e : ℕ → Bool, spin e x = y := by
  constructor
  · intro he
    have hx (i : ℕ) : ∃ b : Bool, (if b then antipode (x i) else x i) = y i := by
      have hv : orbitCode x = orbitCode y := congrArg Subtype.val he
      have hi : outer (x i) = outer (y i) := congrFun hv i
      rcases eq_or_antipode_of_outer_eq hi with h | h
      · exact ⟨false, h.symm⟩
      · exact ⟨true, h.symm⟩
    choose e he' using hx
    exact ⟨e, funext he'⟩
  · rintro ⟨e, rfl⟩
    apply Subtype.ext
    funext i
    change outer (x i) = outer (if e i then antipode (x i) else x i)
    split
    · exact (outer_antipode (x i)).symm
    · rfl

/-- The orbit projection is open, since saturation is a union of sign translates. -/
theorem isOpenMap_orbitProjection : IsOpenMap orbitProjection := by
  have hq := continuous_orbitProjection.isClosedMap.isQuotientMap continuous_orbitProjection
    orbitProjection_surjective
  intro U hU
  apply hq.isCoinducing.isOpen_preimage.mp
  have he : orbitProjection ⁻¹' (orbitProjection '' U) = ⋃ e : ℕ → Bool, spin e ⁻¹' U := by
    ext x
    constructor
    · rintro ⟨y, hy, hxy⟩
      obtain ⟨e, rfl⟩ := orbitProjection_eq_iff.mp hxy.symm
      exact mem_iUnion.mpr ⟨e, hy⟩
    · intro hx
      obtain ⟨e, he⟩ := mem_iUnion.mp hx
      exact ⟨spin e x, he, (orbitProjection_eq_iff.mpr ⟨e, rfl⟩).symm⟩
  rw [he]
  exact isOpen_iUnion fun e ↦ hU.preimage (continuous_spin e)

/-- Enumerating the sign choices gives a homeomorphism from Cantor space to each fiber. -/
theorem orbitProjection_fiber_cantor (y : OrbitSpace) :
    Nonempty (↥(orbitProjection ⁻¹' {y}) ≃ₜ (ℕ → Bool)) := by
  obtain ⟨x, rfl⟩ := orbitProjection_surjective y
  let g (e : ℕ → Bool) : ↥(orbitProjection ⁻¹' {orbitProjection x}) :=
    ⟨spin e x, (orbitProjection_eq_iff.mpr ⟨e, rfl⟩).symm⟩
  have hg : Continuous g := (continuous_spin_bits x).subtype_mk _
  have hi : Function.Injective g := by
    intro e e' he
    funext i
    have hval : spin e x i = spin e' x i := congrFun (congrArg Subtype.val he) i
    cases h₁ : e i <;> cases h₂ : e' i
    · rfl
    · exact (antipode_ne (x i) (by simpa [spin, h₁, h₂] using hval.symm)).elim
    · exact (antipode_ne (x i) (by simpa [spin, h₁, h₂] using hval)).elim
    · rfl
  have hs : Function.Surjective g := by
    rintro ⟨z, hz⟩
    obtain ⟨e, he⟩ := orbitProjection_eq_iff.mp (mem_singleton_iff.mp hz).symm
    exact ⟨e, Subtype.ext he⟩
  let e := Equiv.ofBijective g ⟨hi, hs⟩
  exact ⟨(Continuous.homeoOfEquivCompactToT2 (f := e) hg).symm⟩

private def extendBlock {n : ℕ} (x : Block n) : SphereProduct :=
  fun i ↦ if h : i < n then x ⟨i, h⟩ else default

private theorem continuous_extendBlock (n : ℕ) :
    Continuous (extendBlock : Block n → SphereProduct) := by
  apply continuous_pi
  intro i
  by_cases h : i < n
  · simpa [extendBlock, h] using (continuous_apply (⟨i, h⟩ : Fin n))
  · simpa [extendBlock, h] using
      (continuous_const : Continuous fun _ : Block n ↦ (default : Sphere (2 ^ i)))

private theorem spin_extendBlock {n : ℕ} (x : Block n) (e : ℕ → Bool)
    (he : ∀ i, n ≤ i → e i = false) :
    spin e (extendBlock x) = extendBlock (turn (fun i ↦ e i.val) x) := by
  funext i
  by_cases hi : i < n
  · simp [spin, turn, extendBlock, hi]
  · simp [spin, extendBlock, hi, he i (Nat.le_of_not_gt hi)]

/-- If every finite block has a constant orbit, every continuous real-valued map on the
infinite product has one as well. -/
theorem exists_constant_sign_orbit (h : FiniteOrbitProperty) {u : SphereProduct → ℝ}
    (hu : Continuous u) : ∃ x, ∀ e, u (spin e x) = u x := by
  let T (n : ℕ) : Set SphereProduct :=
    {x | ∀ e : ℕ → Bool, (∀ i, n ≤ i → e i = false) → u (spin e x) = u x}
  have hclosed (n : ℕ) : IsClosed (T n) := by
    have he : T n = ⋂ e : {e : ℕ → Bool // ∀ i, n ≤ i → e i = false},
        {x | u (spin e.val x) = u x} := by
      ext x
      exact ⟨fun hx ↦ mem_iInter.mpr fun e ↦ hx e.val e.property,
        fun hx e he ↦ mem_iInter.mp hx ⟨e, he⟩⟩
    rw [he]
    exact isClosed_iInter fun e ↦ isClosed_eq (hu.comp (continuous_spin e.val)) hu
  have hne (n : ℕ) : (T n).Nonempty := by
    obtain ⟨b, hb⟩ := h n (u ∘ extendBlock) (hu.comp (continuous_extendBlock n))
    refine ⟨extendBlock b, fun e he ↦ ?_⟩
    rw [spin_extendBlock b e he]
    exact hb (fun i ↦ e i.val)
  have hsucc (n : ℕ) : T (n + 1) ⊆ T n :=
    fun x hx e he ↦ hx e (fun i hi ↦ he i ((Nat.le_succ n).trans hi))
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    T hsucc hne (hclosed 0).isCompact hclosed
  refine ⟨x, fun e ↦ ?_⟩
  let S : Set SphereProduct := {z | u z = u x}
  have hS : IsClosed S := isClosed_eq hu continuous_const
  change spin e x ∈ S
  rw [← hS.closure_eq]
  apply mem_closure_iff.mpr
  intro O hO hxO
  obtain ⟨I, W, hW, hWO⟩ := isOpen_pi_iff.mp hO _ hxO
  obtain ⟨n, hn⟩ := I.finite_toSet.bddAbove
  let e' (i : ℕ) := if i ≤ n then e i else false
  have ht (i : ℕ) (hi : n + 1 ≤ i) : e' i = false :=
    ite_eq_right (not_le_of_gt (Nat.lt_of_succ_le hi))
  refine ⟨spin e' x, hWO (fun i hi ↦ ?_), mem_iInter.mp hx (n + 1) e' ht⟩
  simpa [spin, e', hn hi] using (hW i hi).2

/-- The finite orbit property gives a counterexample to Buła's interval-surjection question. -/
theorem not_bula (h : FiniteOrbitProperty) :
    ¬ Opit1GeneralContinuaAlgCp.BulaOpenCantorFiberMapSurjectiveIntervalFunction := by
  intro hBula
  obtain ⟨u, hu, hc⟩ := hBula SphereProduct OrbitSpace inferInstance inferInstance
    inferInstance inferInstance orbitProjection continuous_orbitProjection isOpenMap_orbitProjection
    orbitProjection_surjective orbitProjection_fiber_cantor
  obtain ⟨x, hx⟩ := exists_constant_sign_orbit h (continuous_subtypeVal.comp hu)
  have hconst (z : SphereProduct) (hz : z ∈ orbitProjection ⁻¹' {orbitProjection x}) :
      u z = u x := by
    obtain ⟨e, rfl⟩ := orbitProjection_eq_iff.mp (mem_singleton_iff.mp hz).symm
    exact Subtype.ext (hx e)
  have hzero : (0 : unitInterval) ∈ u '' (orbitProjection ⁻¹' {orbitProjection x}) :=
    (hc (orbitProjection x)).symm ▸ mem_univ _
  have hone : (1 : unitInterval) ∈ u '' (orbitProjection ⁻¹' {orbitProjection x}) :=
    (hc (orbitProjection x)).symm ▸ mem_univ _
  obtain ⟨z₀, hz₀, he₀⟩ := hzero
  obtain ⟨z₁, hz₁, he₁⟩ := hone
  exact zero_ne_one (he₀.symm.trans ((hconst z₀ hz₀).trans ((hconst z₁ hz₁).symm.trans he₁)))

end TopologyByExample.OpenProblems.Solutions.CantorOrbit
