/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Tactic.Abel

/-!
# A grid of involutions with ordered columns

In a central extension by the two-element group, distinct entries of one row have a fixed
nonidentity commutator. A neighbourhood of any point in a Hausdorff group topology can
therefore meet the grid in at most one point per row. If every countable set of columns is
bounded, a single initial segment of the columns catches all these points. Extra generators
test initial segments with finitely many exceptions. This makes the grid unconditionally
closed, although a fresh row and a sufficiently late column always supply an involution
centralising any prescribed finite set.

This adapts the grid construction for TBE-OP-0052, written by Codex (OpenAI's AI model)
under the direction of Evgenii Pavlov. The ordered columns allow the group to have the
same cardinality as the column order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.MarkovGrid

/-- The central coordinate. -/
abbrev K := ZMod 2

/-- Grid entries, with rows indexed by the natural numbers. -/
abbrev Grid (L : Type) := ℕ × L

/-- The generators are the grid entries and tests of initial segments with finite exceptions. -/
abbrev Index (L : Type) := Grid L ⊕ L × Finset (Grid L)

/-- A vector of finite support together with a central coordinate. -/
@[ext] structure GroupGrid (L : Type) where
  /-- The coefficients of the generators. -/
  v : Index L →₀ K
  /-- The central coordinate. -/
  z : K

variable {L : Type}

/-- All the added coordinates together cost no more than the columns. -/
theorem cardinal_groupGrid (L : Type) [Infinite L] : #(GroupGrid L) = #L := by
  let e : GroupGrid L ≃ (Index L →₀ K) × K :=
    ⟨fun g ↦ (g.v, g.z), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hL := aleph0_le_mk L
  have hK : #K ≤ #L := mk_le_aleph0.trans hL
  have hI : #(Grid L) = #L := by
    rw [Grid, mk_prod, lift_id, lift_id, mk_nat, mul_eq_right hL hL (mk_ne_zero _)]
  have hJ : #(Index L) = #L := by
    rw [Index, mk_sum, mk_prod L, mk_finset_of_infinite, hI]
    simp only [lift_id, mul_eq_self hL, add_eq_self hL]
  rw [mk_congr e, mk_prod, lift_id, lift_id, mk_finsupp_of_infinite, hJ, max_eq_left hK,
    mul_eq_left hL hK (mk_ne_zero _)]

variable [LinearOrder L]

/-- On a row the matrix is strictly upper triangular. A test precedes precisely
the grid entries in its initial segment outside its finite exception set. -/
def entry : Index L → Index L → K
  | .inl i, .inl j => if i.1 = j.1 ∧ i.2 < j.2 then 1 else 0
  | .inr t, .inl j => if j.2 ≤ t.1 ∧ j ∉ t.2 then 1 else 0
  | _, .inr _ => 0

/-- Bilinear extension of the matrix to arbitrary vectors. -/
def form : (Index L →₀ K) →ₗ[K] (Index L →₀ K) →ₗ[K] K :=
  (Finsupp.bilinearCombination K K).comp (Finsupp.linearCombination K entry)

/-- Multiplication in the central extension. -/
def op (x y : GroupGrid L) : GroupGrid L :=
  ⟨x.v + y.v, x.z + y.z + form x.v y.v⟩

/-- The inverse uses the quadratic term associated with the form. -/
def rev (x : GroupGrid L) : GroupGrid L := ⟨-x.v, -x.z + form x.v x.v⟩

instance : Group (GroupGrid L) where
  mul := op
  one := ⟨0, 0⟩
  inv := rev
  mul_assoc x y z := by
    change op (op x y) z = op x (op y z)
    apply GroupGrid.ext <;> dsimp only [op]
    · exact add_assoc _ _ _
    · rw [map_add, LinearMap.add_apply, map_add]
      abel
  one_mul x := by
    change op ⟨0, 0⟩ x = x
    apply GroupGrid.ext <;> simp only [op, zero_add, map_zero, LinearMap.zero_apply, add_zero]
  mul_one x := by
    change op x ⟨0, 0⟩ = x
    apply GroupGrid.ext <;> simp only [op, add_zero, map_zero]
  inv_mul_cancel x := by
    change op (rev x) x = ⟨0, 0⟩
    apply GroupGrid.ext <;> dsimp only [op, rev]
    · exact neg_add_cancel _
    · rw [map_neg, LinearMap.neg_apply]
      abel

/-- The lift of a basis vector. -/
def gen (i : Index L) : GroupGrid L := ⟨Finsupp.single i 1, 0⟩

/-- The fixed central element that distinguishes certain products. -/
def marker (L : Type) : GroupGrid L := ⟨0, 1⟩

/-- The grid generators, omitting tests. -/
def point (i : Grid L) : GroupGrid L := gen (.inl i)

/-- The entire grid as a subset of the group. -/
def points (L : Type) : Set (GroupGrid L) := range point

/-- The central element is nontrivial. -/
private theorem marker_ne : marker L ≠ 1 := fun h ↦ one_ne_zero (congrArg GroupGrid.z h)

/-- The form on the generators recovers the matrix. -/
private theorem form_gen (i j : Index L) : form (gen i).v (gen j).v = entry i j := by
  simp only [form, LinearMap.comp_apply, gen, Finsupp.linearCombination_single,
    Finsupp.bilinearCombination_apply, one_smul, smul_eq_mul, one_mul]

/-- A matrix entry of one with the transposed entry zero gives the prescribed commutator. -/
private theorem gen_pair {i j : Index L} (hij : entry i j = 1) (hji : entry j i = 0) :
    gen i * gen j = marker L * (gen j * gen i) := by
  apply GroupGrid.ext
  · change (gen i).v + (gen j).v = 0 + ((gen j).v + (gen i).v)
    rw [zero_add, add_comm]
  · change 0 + 0 + form (gen i).v (gen j).v =
      1 + (0 + 0 + form (gen j).v (gen i).v) + form 0 ((gen j).v + (gen i).v)
    rw [form_gen, form_gen, hij, hji, map_zero, LinearMap.zero_apply, zero_add, zero_add,
      add_zero, add_zero, add_zero]

/-- Vanishing of both matrix entries on a support ensures commutation. -/
private theorem commute_of_vanish {i : Index L} (x : GroupGrid L)
    (h : ∀ j ∈ x.v.support, entry i j = 0 ∧ entry j i = 0) : Commute (gen i) x := by
  have h₁ : form (gen i).v x.v = 0 := by
    rw [form, LinearMap.comp_apply]
    simp only [gen, Finsupp.linearCombination_single, one_smul, Finsupp.bilinearCombination_apply]
    rw [Finsupp.linearCombination_apply, Finsupp.sum]
    exact Finset.sum_eq_zero fun j hj ↦ by rw [(h j hj).1, smul_zero]
  have h₂ : form x.v (gen i).v = 0 := by
    simp only [form, gen, LinearMap.comp_apply, Finsupp.bilinearCombination_apply,
      Finsupp.linearCombination_single, smul_eq_mul, one_mul]
    rw [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply]
    exact Finset.sum_eq_zero fun j hj ↦ by rw [Pi.smul_apply, (h j hj).2, smul_zero]
  change gen i * x = x * gen i
  apply GroupGrid.ext
  · exact add_comm _ _
  · change (gen i).z + x.z + form (gen i).v x.v = x.z + (gen i).z + form x.v (gen i).v
    rw [h₁, h₂, add_comm (gen i).z]

/-- Each grid entry has square one. -/
theorem point_sq (i : Grid L) : point i * point i = 1 := by
  apply GroupGrid.ext
  · change Finsupp.single (.inl i : Index L) (1 : K) + Finsupp.single _ 1 = 0
    rw [← Finsupp.single_add, show (1 : K) + 1 = 0 by decide, Finsupp.single_zero]
  · change 0 + 0 + form (gen (.inl i)).v (gen (.inl i)).v = 0
    simp only [form_gen, entry, lt_self_iff_false, and_false, ↓reduceIte, add_zero]

/-- The identity is outside the grid. -/
theorem one_not_mem : (1 : GroupGrid L) ∉ points L := by
  rintro ⟨i, hi⟩
  have e : Finsupp.single (.inl i : Index L) (1 : K) (.inl i) = 0 :=
    congrArg (fun g ↦ g.v (.inl i)) hi
  exact one_ne_zero (Finsupp.single_eq_same.symm.trans e)

/-- Choose a new row and a column strictly beyond all tests appearing in the coefficients. -/
theorem fresh [Nonempty L] [NoMaxOrder L] (F : Finset (GroupGrid L)) :
    ∃ a ∈ points L, a * a = 1 ∧ a ∉ F ∧ ∀ x ∈ F, Commute a x := by
  classical
  let S := F.biUnion fun x ↦ x.v.support
  let row : Index L → ℕ := Sum.elim Prod.fst (fun _ ↦ 0)
  let col : Index L → L := Sum.elim Prod.snd Prod.fst
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (S.image row)
  obtain ⟨b, hb⟩ := (S.image col).finite_toSet.bddAbove
  obtain ⟨c, hbc⟩ := exists_gt b
  have mem {x : GroupGrid L} (hx : x ∈ F) {i : Index L} (hi : i ∈ x.v.support) : i ∈ S :=
    Finset.mem_biUnion.mpr ⟨x, hx, hi⟩
  have row_ne {i : Index L} (hi : i ∈ S) : row i ≠ n :=
    fun h ↦ hn (Finset.mem_image.mpr ⟨i, hi, h⟩)
  refine ⟨point (n, c), ⟨_, rfl⟩, point_sq _, ?_, ?_⟩
  · intro h
    exact row_ne (mem h (i := .inl (n, c)) (by
      simp only [point, gen, Finsupp.mem_support_iff, Finsupp.single_eq_same, ne_eq,
        one_ne_zero, not_false_eq_true])) rfl
  · intro x hx
    apply commute_of_vanish
    rintro (i|t) hi
    · have h : i.1 ≠ n := row_ne (mem hx hi)
      simp only [entry, h, Ne.symm h, false_and, ↓reduceIte, and_self]
    · have h : t.1 < c :=
        lt_of_le_of_lt (hb (Finset.mem_image.mpr ⟨_, mem hx hi, rfl⟩)) hbc
      simp only [entry, h.not_ge, false_and, ↓reduceIte, and_self]

/-- In a Hausdorff group topology, some neighbourhood meets each row in at most one point. -/
private theorem sparse_nhds [TopologicalSpace (GroupGrid L)] [IsTopologicalGroup (GroupGrid L)]
    [T2Space (GroupGrid L)] (x : GroupGrid L) :
    ∃ U ∈ 𝓝 x, (point ⁻¹' U).Countable := by
  let R : Set (GroupGrid L × GroupGrid L) := {p | p.1 * p.2 ≠ marker L * (p.2 * p.1)}
  have ho : IsOpen R := isOpen_ne_fun (continuous_fst.mul continuous_snd)
    (continuous_const.mul (continuous_snd.mul continuous_fst))
  have hr : (x, x) ∈ R :=
    fun e ↦ marker_ne (mul_right_cancel (e.symm.trans (one_mul _).symm))
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hr)
  have not_lt {n : ℕ} {a b : L} (ha : point (n, a) ∈ u ∩ v)
      (hb : point (n, b) ∈ u ∩ v) : ¬ a < b := by
    intro h
    have hp : (point (n, a), point (n, b)) ∈ R := huv ⟨ha.1, hb.2⟩
    apply hp
    exact gen_pair (by simp only [entry, h, and_self, ↓reduceIte])
      (by simp only [entry, h.not_gt, and_false, ↓reduceIte])
  refine ⟨u ∩ v, inter_mem hu hv, Set.countable_of_injective_of_countable_image
    (f := Prod.fst) ?_ (Set.to_countable _)⟩
  rintro ⟨n, a⟩ ha ⟨m, b⟩ hb (e : n = m)
  subst m
  exact Prod.ext rfl (le_antisymm (le_of_not_gt (not_lt hb ha)) (le_of_not_gt (not_lt ha hb)))

/-- When countable sets of columns are bounded, every Hausdorff group topology makes the
grid closed. A test bounded by the same column and avoiding the support of the given point
separates that point from the grid entries in a suitable neighbourhood. -/
theorem isClosed_points (hL : ∀ s : Set L, s.Countable → BddAbove s)
    [TopologicalSpace (GroupGrid L)] [IsTopologicalGroup (GroupGrid L)]
    [T2Space (GroupGrid L)] : IsClosed (points L) := by
  classical
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, hU, hc⟩ := sparse_nhds x
  obtain ⟨b, hb⟩ := hL _ (hc.image Prod.snd)
  let E := x.v.support.preimage (Sum.inl : Grid L → Index L) Sum.inl_injective.injOn
  let t := gen (.inr (b, E))
  have ht : Commute t x := by
    apply commute_of_vanish
    rintro (i|j) hi
    · have he : i ∈ E := Finset.mem_preimage.mpr hi
      simp only [entry, he, not_true_eq_false, and_false, ↓reduceIte, and_self]
    · exact ⟨rfl, rfl⟩
  have hE : (point '' (E : Set (Grid L)))ᶜ ∈ 𝓝 x := by
    apply (E.finite_toSet.image point).isClosed.isOpen_compl.mem_nhds
    rintro ⟨i, _, e⟩
    exact hx ⟨i, e⟩
  let V := {y | t * y ≠ marker L * (y * t)}
  have ho : IsOpen V := isOpen_ne_fun (continuous_const.mul continuous_id)
    (continuous_const.mul (continuous_id.mul continuous_const))
  have hv : x ∈ V :=
    fun e ↦ marker_ne (mul_right_cancel (e.symm.trans (ht.eq.trans (one_mul _).symm)))
  refine mem_of_superset (inter_mem (inter_mem hU hE) (ho.mem_nhds hv)) ?_
  rintro _ ⟨⟨hu, he⟩, h⟩ ⟨i, rfl⟩
  have hi : i ∉ E := fun h ↦ he ⟨i, h, rfl⟩
  have hbi : i.2 ≤ b := hb ⟨i, hu, rfl⟩
  exact h (gen_pair (by simp only [entry, hbi, hi, not_false_eq_true, and_self, ↓reduceIte]) rfl)

end TopologyByExample.MarkovGrid
