/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin033`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWTupleChains
section _Consolidated_001

/-!
# Augmented rational chains on finite tuples

We index by tuple length, so length zero is the augmentation. Prepending a vertex
contracts the chain complex, which forces a diagonal coefficient in any augmented
chain endomorphism vanishing in high degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

/-- Rational chains on tuples of length `n`. -/
abbrev K (A : Type*) (n : ℕ) := (Fin n → A) →₀ ℚ

variable {A : Type*}

/-- The alternating deletion map on tuples. -/
def del (n : ℕ) : K A (n + 1) →ₗ[ℚ] K A n :=
  ∑ i : Fin (n + 1), (-1 : ℚ) ^ i.val • Finsupp.lmapDomain ℚ ℚ (fun w ↦ w ∘ i.succAbove)

theorem del_single {n : ℕ} (w : Fin (n + 1) → A) (r : ℚ) :
    del n (Finsupp.single w r) =
      ∑ i : Fin (n + 1), (-1 : ℚ) ^ i.val • Finsupp.single (w ∘ i.succAbove) r := by
  simp only [del, LinearMap.sum_apply, LinearMap.smul_apply, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single]

/-- Cone with vertex `a`. -/
def prepend (a : A) (n : ℕ) : K A n →ₗ[ℚ] K A (n + 1) :=
  Finsupp.lmapDomain ℚ ℚ (fun w ↦ Fin.cons a w)

theorem prepend_single (a : A) {n : ℕ} (w : Fin n → A) (r : ℚ) :
    prepend a n (Finsupp.single w r) = Finsupp.single (Fin.cons a w) r :=
  Finsupp.mapDomain_single

theorem del_prepend_zero (a : A) (c : K A 0) : del 0 (prepend a 0 c) = c := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | single w r =>
    rw [prepend_single, del_single, Fin.sum_univ_one]
    simp only [Fin.val_zero, pow_zero, one_smul]
    rw [Subsingleton.elim (Fin.cons a w ∘ (0 : Fin 1).succAbove) w]

theorem del_prepend (a : A) (n : ℕ) (c : K A (n + 1)) :
    del (n + 1) (prepend a (n + 1) c) = c - prepend a n (del n c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    simp only [map_add, hx, hy]
    abel
  | single w r =>
    rw [prepend_single, del_single, Fin.sum_univ_succ, del_single, map_sum]
    simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_succ, pow_succ, mul_neg_one, neg_smul,
      Finset.sum_neg_distrib, map_smul, prepend_single, ← sub_eq_add_neg]
    have h0 : Fin.cons a w ∘ (0 : Fin (n + 2)).succAbove = w := by funext i; simp
    rw [h0]
    congr 1
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    have he : Fin.cons a w ∘ i.succ.succAbove = Fin.cons a (w ∘ i.succAbove) := by
      funext j
      cases j using Fin.cases <;> simp
    rw [he]

theorem del_del (n : ℕ) (c : K A (n + 2)) : del n (del (n + 1) c) = 0 := by
  induction n with
  | zero =>
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single w r =>
      rw [← Fin.cons_self_tail w, ← prepend_single, del_prepend, map_sub, del_prepend_zero,
        sub_self]
  | succ n ih =>
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single w r =>
      rw [← Fin.cons_self_tail w, ← prepend_single, del_prepend, map_sub, del_prepend, ih,
        map_zero, sub_zero, sub_self]


section Trace

section
variable [Fintype A]

private def tr {n : ℕ} (f : K A n →ₗ[ℚ] K A n) : ℚ :=
  ∑ w, f (Finsupp.single w 1) w

private theorem expand {m n : ℕ} (f : K A m →ₗ[ℚ] K A n) (c : K A m) (w : Fin n → A) :
    f c w = ∑ v, c v * f (Finsupp.single v 1) w := by
  conv_lhs => rw [← Finsupp.univ_sum_single c, map_sum, Finset.sum_apply']
  refine Finset.sum_congr rfl fun v _ ↦ ?_
  have he : Finsupp.single v (c v) = c v • Finsupp.single v (1 : ℚ) := by
    rw [Finsupp.smul_single, smul_eq_mul, mul_one]
  rw [he, map_smul, Finsupp.smul_apply, smul_eq_mul]

private theorem tr_comm {m n : ℕ} (f : K A m →ₗ[ℚ] K A n) (g : K A n →ₗ[ℚ] K A m) :
    tr (f.comp g) = tr (g.comp f) := by
  unfold tr
  simp only [LinearMap.comp_apply]
  simp_rw [expand f (g _), expand g (f _)]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ ↦ Finset.sum_congr rfl fun _ _ ↦ mul_comm _ _

end

/-- An augmentation-preserving chain endomorphism vanishing on tuples of length
`d + 2` has a nonzero diagonal coefficient in some positive length at most `d + 1`. -/
theorem diagonal [Finite A] (a : A) (d : ℕ) (F : ∀ n, K A n →ₗ[ℚ] K A n)
    (h0 : ∀ c, F 0 c = c)
    (hd : ∀ n, n ≤ d + 1 → ∀ c, del n (F (n + 1) c) = F n (del n c))
    (ht : ∀ c, F (d + 2) c = 0) :
    ∃ n ≤ d, ∃ w, F (n + 1) (Finsupp.single w 1) w ≠ 0 := by
  classical
  by_contra! h
  let := Fintype.ofFinite A
  let D (n : ℕ) := tr ((del n).comp ((F (n + 1)).comp (prepend a n)))
  have hD (n : ℕ) (hn : n ≤ d + 1) : D n ≠ 0 := by
    induction n with
    | zero =>
      simp [D, tr, hd 0 hn, del_prepend_zero, h0]
    | succ n ih =>
      apply ne_of_eq_of_ne _ (neg_ne_zero.mpr (ih (by omega)))
      dsimp only [D]
      rw [tr_comm (del n)]
      unfold tr
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun w _ ↦ ?_
      simp only [LinearMap.comp_apply, hd (n + 1) hn, del_prepend, map_sub, Finsupp.sub_apply,
        h n (by omega) w, zero_sub]
  apply hD (d + 1) le_rfl
  simp [D, tr, ht]

end Trace

end TopologyByExample.CWComplexes.Lefschetz

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWOrderedChains
section _Consolidated_002

/-!
# Ordered labels on singular simplices

Coning the boundary at the least vertex label, discarding repetitions, gives a
chain map supported on strictly increasing tuples. A simplex labelled with fewer
labels than vertices therefore maps to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWComplexes.Lefschetz

variable {A : Type*} [LinearOrder A]

/-- Extend a function on basis elements by linearity. -/
def extend {I V : Type*} [AddCommGroup V] [Module ℚ V] (f : I → V) :
    (I →₀ ℚ) →ₗ[ℚ] V :=
  Finsupp.lsum ℚ fun i ↦ (LinearMap.id : ℚ →ₗ[ℚ] ℚ).smulRight (f i)

@[simp]
theorem extend_single {I V : Type*} [AddCommGroup V] [Module ℚ V] (f : I → V)
    (i : I) (c : ℚ) : extend f (Finsupp.single i c) = c • f i := by
  simp only [extend, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]

theorem lift_support {I J : Type*} {s : Set J} (f : (I →₀ ℚ) →ₗ[ℚ] (J →₀ ℚ))
    (c : I →₀ ℚ) (h : ∀ i ∈ c.support, f (Finsupp.single i 1) ∈ Finsupp.supported ℚ ℚ s) :
    f c ∈ Finsupp.supported ℚ ℚ s := by
  have he : f c = ∑ i ∈ c.support, c i • f (Finsupp.single i 1) := by
    simp_rw [← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one, ← map_sum]
    rw [← Finsupp.sum, Finsupp.sum_single]
  rw [he]
  exact Submodule.sum_mem _ fun i hi ↦ Submodule.smul_mem _ _ (h i hi)

/-- Cone with a repeated or out-of-order initial vertex suppressed. -/
def cone (a : A) (n : ℕ) : K A n →ₗ[ℚ] K A (n + 1) :=
  extend fun w ↦ if ∀ i, a < w i then Finsupp.single (Fin.cons a w) 1 else 0

private theorem cone_eq (a : A) {n : ℕ} (w : Fin n → A) (r : ℚ) (h : ∀ i, a < w i) :
    cone a n (Finsupp.single w r) = prepend a n (Finsupp.single w r) := by
  simp [cone, h, prepend_single, Finsupp.smul_single]

private theorem cone_prepend (a : A) (n : ℕ) (c : K A n) :
    cone a (n + 1) (prepend a n c) = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single w r =>
    have h : ¬∀ i, a < (Fin.cons a w : Fin (n + 1) → A) i := fun he ↦ by simpa using he 0
    simp [prepend_single, cone, h]

private theorem cone_boundary (a : A) {n : ℕ} (w : Fin (n + 1) → A) (r : ℚ)
    (h : StrictMono w) (ha : ∀ i, a ≤ w i) :
    del (n + 1) (cone a (n + 1) (Finsupp.single w r)) =
      Finsupp.single w r - cone a n (del n (Finsupp.single w r)) := by
  by_cases he : a = w 0
  · have ht : ∀ i, a < Fin.tail w i := fun i ↦ he ▸ h (Fin.succ_pos i)
    have hw : w = Fin.cons a (Fin.tail w) := by rw [he, Fin.cons_self_tail]
    conv => lhs; rw [hw, ← prepend_single, cone_prepend, map_zero]
    symm
    apply sub_eq_zero.mpr
    conv_rhs => rw [hw, ← prepend_single]
    cases n with
    | zero =>
      rw [del_prepend_zero, cone_eq _ _ _ ht, prepend_single, ← hw]
    | succ m =>
      rw [del_prepend, map_sub, cone_prepend, sub_zero, cone_eq _ _ _ ht, prepend_single, ← hw]
  have ht : ∀ i, a < w i := fun i ↦ (lt_of_le_of_ne (ha 0) he).trans_le
    (h.monotone (Fin.zero_le i))
  rw [cone_eq a w r ht, del_prepend, del_single, map_sum, map_sum]
  simp only [map_smul]
  congr 1
  exact Finset.sum_congr rfl fun i _ ↦ congrArg (_ • ·)
    (cone_eq a (w ∘ i.succAbove) r (fun j ↦ ht _)).symm

private def Sorted (A : Type*) [LinearOrder A] (n : ℕ) (S : Set A) :=
  Finsupp.supported ℚ ℚ {w : Fin n → A | StrictMono w ∧ ∀ i, w i ∈ S}

private theorem cone_sorted {a : A} {n : ℕ} {S : Set A} (ha : a ∈ S)
    (c : K A n) (hc : c ∈ Sorted A n S) :
    cone a n c ∈ Sorted A (n + 1) S := by
  apply lift_support
  intro w hw
  obtain ⟨h, hs⟩ := (Finsupp.mem_supported ℚ c).mp hc (show w ∈ c.support from hw)
  rw [cone, extend_single, one_smul]
  split_ifs with hlt
  · apply Finsupp.single_mem_supported
    exact ⟨Fin.strictMono_cons.mpr ⟨hlt, h⟩, fun i ↦ by cases i using Fin.cases <;> simp [ha, hs]⟩
  · exact Submodule.zero_mem _

private theorem cone_fill {a : A} {n : ℕ} {S : Set A} (ha : ∀ b ∈ S, a ≤ b)
    (c : K A (n + 1)) (hc : c ∈ Sorted A (n + 1) S) (hz : del n c = 0) :
    del (n + 1) (cone a (n + 1) c) = c := by
  suffices he : del (n + 1) (cone a (n + 1) c) = c - cone a n (del n c) by
    simpa [hz] using he
  have hsum : ∑ w ∈ c.support, Finsupp.single w (c w) = c := Finsupp.sum_single c
  conv_lhs => rw [← hsum, map_sum, map_sum]
  have hf : ∀ w ∈ c.support, del (n + 1) (cone a (n + 1) (Finsupp.single w (c w))) =
      Finsupp.single w (c w) - cone a n (del n (Finsupp.single w (c w))) := by
    intro w hw
    obtain ⟨h, hs⟩ := (Finsupp.mem_supported ℚ c).mp hc (show w ∈ c.support from hw)
    exact cone_boundary a w _ h fun i ↦ ha _ (hs i)
  rw [Finset.sum_congr rfl hf]
  rw [Finset.sum_sub_distrib, ← map_sum, ← map_sum, hsum]

variable {X : Type*} [TopologicalSpace X] (v : X → A)

/-- Singular simplex of degree `n`. -/
abbrev Simplex (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

/-- Labels on the image of a singular simplex. -/
def labels {n : ℕ} (s : Simplex X n) : Set A := Set.range (v ∘ s)

/-- The least label occurring on the simplex exists. -/
theorem least [Finite A] {n : ℕ} (s : Simplex X n) :
    ∃ a ∈ labels v s, ∀ b ∈ labels v s, a ≤ b  := by
    classical
    let t := (Set.toFinite (labels v s)).toFinset
    have hm (a : A) : a ∈ t ↔ a ∈ labels v s := by simp [t]
    have ht : t.Nonempty := ⟨v (s (.single 0)), (hm _).mpr ⟨_, rfl⟩⟩
    exact ⟨t.min' ht, (hm _).mp (t.min'_mem ht),
      fun b hb ↦ t.min'_le b ((hm _).mpr hb)⟩

variable [Finite A]

/-- Label a singular simplex by coning the labelled boundary at the least label. -/
def label : ∀ n, ConcreteChain ℚ X n →ₗ[ℚ] K A (n + 1)
  | 0 => extend fun s ↦ Finsupp.single (fun _ ↦ v (s (.single 0))) 1
  | n + 1 => extend fun s ↦ cone (least v s).choose (n + 1)
      (label n (concreteBoundary ℚ X n (Finsupp.single s 1)))

/-- Labelling respects augmentation. -/
theorem label_zero (s : Simplex X 0) (r : ℚ) :
    del 0 (label v 0 (Finsupp.single s r)) = Finsupp.single Fin.elim0 r := by
  rw [label, extend_single, map_smul, del_single, Fin.sum_univ_one]
  simp only [Fin.val_zero, pow_zero, one_smul, Finsupp.smul_single, smul_eq_mul, mul_one]
  congr 1
  exact Subsingleton.elim _ _

private theorem faces_sorted {n : ℕ} (s : Simplex X (n + 1))
    (ih : ∀ t : Simplex X n,
      label v n (Finsupp.single t 1) ∈ Sorted A (n + 1) (labels v t)) :
    label v n (concreteBoundary ℚ X n (Finsupp.single s 1)) ∈ Sorted A (n + 1) (labels v s) := by
    rw [concreteBoundary_single, map_sum]
    refine Submodule.sum_mem _ fun i _ ↦ ?_
    rw [map_smul]
    refine Submodule.smul_mem _ _ ?_
    have hi := ih (s.comp (stdFaceMap i))
    refine Finsupp.supported_mono (M := ℚ) (R := ℚ) ?_ hi
    rintro w ⟨h, hw⟩
    refine ⟨h, fun j ↦ ?_⟩
    obtain ⟨x, hx⟩ := hw j
    exact ⟨stdFaceMap i x, hx⟩

private theorem label_sorted (n : ℕ) (s : Simplex X n) :
    label v n (Finsupp.single s 1) ∈ Sorted A (n + 1) (labels v s) := by
  induction n with
  | zero =>
    rw [label, extend_single, one_smul]
    exact Finsupp.single_mem_supported _ _ ⟨fun i j hij ↦ by omega, fun _ ↦ ⟨.single 0, rfl⟩⟩
  | succ n ih =>
    rw [label, extend_single, one_smul]
    exact cone_sorted (least v s).choose_spec.1 _ (faces_sorted v s ih)

/-- The labelling map takes faces to the alternating boundary. -/
theorem del_label (n : ℕ) (c : ConcreteChain ℚ X (n + 1)) :
    del (n + 1) (label v (n + 1) c) = label v n (concreteBoundary ℚ X n c) := by
  induction n with
  | _ =>
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
    | single s r =>
      have he : Finsupp.single s r = r • Finsupp.single s (1 : ℚ) := by
        rw [Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [he, map_smul, map_smul, map_smul, map_smul]
      conv_lhs => rw [label, extend_single, one_smul]
      congr 1
      apply cone_fill (least v s).choose_spec.2 _ (faces_sorted v s (label_sorted v _))
      first
      | rw [concreteBoundary_single, Fin.sum_univ_two, map_add, map_add, map_smul, map_smul,
          map_smul, map_smul, label_zero, label_zero]; simp
      | rename_i m ih
        rw [ih, ← LinearMap.comp_apply (concreteBoundary ℚ X m),
          concreteBoundary_comp_concreteBoundary, LinearMap.zero_apply, map_zero]


/-- Each output tuple is strictly increasing and draws its labels from the simplex. -/
theorem label_support {n : ℕ} (s : Simplex X n) {w : Fin (n + 1) → A}
    (h : w ∈ (label v n (Finsupp.single s 1)).support) :
    StrictMono w ∧ ∀ i, w i ∈ labels v s :=
  (Finsupp.mem_supported ℚ _).mp (label_sorted v n s) h

end TopologyByExample.CWComplexes.Lefschetz

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWSphereProduct
section _Consolidated_003

/-!
# Künneth splitting for products with spheres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set CategoryTheory

namespace TopologyByExample.CWComplexes.SphereProd

variable (R : Type) [CommRing R] (Y : Type) [TopologicalSpace Y]

/-- Homology of the second factor shifted up by the dimension of the sphere. -/
def Extra : ℕ → ℕ → ModuleCat.{0} R
  | 0, n => SingularHomology R Y n
  | _ + 1, 0 => ModuleCat.of R PUnit.{1}
  | k + 1, n + 1 => Extra k n

/-- A splitting for a model of a sphere, with projection given by the second coordinate. -/
def ModelSplitting (A : Type) [TopologicalSpace A] (k n : ℕ) :=
  ∃ e : (SingularHomology R Y n × Extra R Y k n) ≃ₗ[R]
      SingularHomology R (A × Y) n,
    ∀ a b, singularHomologyMap R ContinuousMap.snd n (e (a, b)) = a

/-- The splitting for the Euclidean sphere. -/
abbrev Splitting (k n : ℕ) := ModelSplitting R Y (EuclSphere k) k n

private theorem step {A D : Type} [TopologicalSpace A] [TopologicalSpace D]
    {L H : Set A} (hl : IsOpen L) (hh : IsOpen H) (cover : L ∪ H = Set.univ)
    [ContractibleSpace L] [ContractibleSpace H]
    (inter : ContinuousMap.HomotopyEquiv (L ∩ H : Set A) D)
    (k n : ℕ) (ih : ∀ m, ModelSplitting R Y D k m) :
    ModelSplitting R Y A (k + 1) (n + 1) := by
  classical
  choose E hE using ih
  let X := A × Y
  let U : Set X := L ×ˢ Set.univ
  let V : Set X := H ×ˢ Set.univ
  have hU : IsOpen U := hl.prod isOpen_univ
  have hV : IsOpen V := hh.prod isOpen_univ
  have hUV : U ∪ V = Set.univ := by
    ext ⟨x, y⟩
    have hx : x ∈ L ∪ H := by rw [cover]; trivial
    rcases hx with h1 | h2
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inl ⟨h1, trivial⟩⟩
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨h2, trivial⟩⟩
  let hEqU : ContinuousMap.HomotopyEquiv (U : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) L).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv L Y)
  let hEqV : ContinuousMap.HomotopyEquiv (V : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) H).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv H Y)
  let eU : ∀ m : ℕ, SingularHomology R (U : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqU m
  let eV : ∀ m : ℕ, SingularHomology R (V : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqV m
  let homeoUV : (U ∩ V : Set X) ≃ₜ ((L ∩ H : Set A) × Y) :=
    { toFun := fun x ↦ (⟨x.val.1, x.property.1.1, x.property.2.1⟩, x.val.2)
      invFun := fun p ↦
        ⟨(p.1.val, p.2), ⟨p.1.property.1, trivial⟩, ⟨p.1.property.2, trivial⟩⟩
      left_inv := fun ⟨⟨_, _⟩, ⟨_, _⟩, ⟨_, _⟩⟩ ↦ rfl
      right_inv := fun ⟨⟨_, _, _⟩, _⟩ ↦ rfl
      continuous_toFun :=
        (Continuous.subtype_mk (continuous_fst.comp continuous_subtypeVal) _).prodMk
          (continuous_snd.comp continuous_subtypeVal)
      continuous_invFun := Continuous.subtype_mk
        ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd) _ }
  let hUVEq : ContinuousMap.HomotopyEquiv (U ∩ V : Set X) (D × Y) :=
    homeoUV.toHomotopyEquiv.trans (homotopyEquivProdRight inter)
  let eUV : ∀ m : ℕ,
      (SingularHomology R Y m × Extra R Y k m) ≃ₗ[R]
        SingularHomology R (U ∩ V : Set X) m :=
    fun m ↦ (E m).trans (homotopyEquivSingularHomologyEquiv R hUVEq.symm m)
  have hpU_eq : hEqU.toFun = ContinuousMap.snd.comp (mvInclUToX U) := rfl
  have hpV_eq : hEqV.toFun = ContinuousMap.snd.comp (mvInclVToX V) := rfl
  have hmvIn_fst : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : Extra R Y k m),
      eU m (mayerVietorisIn R U V m (eUV m (a, b))).1 = a := by
    intro m a b
    have hcomp : (hEqU.toFun.comp (mvInclUVToU U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToU U V) m ≫ singularHomologyMap R hEqU.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (E m (a, b))) hm
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToU U V) m ≫
      singularHomologyMap R hEqU.toFun m) (E m (a, b)) = a
    rw [hval]
    exact hE m a b
  have hmvIn_snd : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : Extra R Y k m),
      eV m (mayerVietorisIn R U V m (eUV m (a, b))).2 = -a := by
    intro m a b
    have hcomp : (hEqV.toFun.comp (mvInclUVToV U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToV U V) m ≫ singularHomologyMap R hEqV.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (E m (a, b))) hm
    change eV m (-singularHomologyMap R (mvInclUVToV U V) m
      (singularHomologyMap R hUVEq.invFun m (E m (a, b)))) =
      -a
    rw [map_neg]
    congr 1
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToV U V) m ≫
      singularHomologyMap R hEqV.toFun m) (E m (a, b)) = a
    rw [hval]
    exact hE m a b
  have hsnd_out : ∀ (u : SingularHomology R (U : Set X) (n + 1))
      (v : SingularHomology R (V : Set X) (n + 1)),
      singularHomologyMap R ContinuousMap.snd (n + 1) (mayerVietorisOut R U V (n + 1) (u, v)) =
        eU (n + 1) u + eV (n + 1) v := by
    intro u v
    rw [mayerVietorisOut_apply, map_add]
    have h1 : singularHomologyMap R (mvInclUToX U) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqU.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpU_eq]
    have h2 : singularHomologyMap R (mvInclVToX V) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqV.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpV_eq]
    have hu := congrArg (fun f ↦ f u) h1
    have hv := congrArg (fun f ↦ f v) h2
    exact congrArg₂ (· + ·) hu hv
  let pMap : SingularHomology R X (n + 1) →ₗ[R] SingularHomology R Y (n + 1) :=
    (singularHomologyMap R ContinuousMap.snd (n + 1)).hom
  let qMap : SingularHomology R X (n + 1) →ₗ[R] Extra R Y k n :=
    ((LinearMap.snd R (SingularHomology R Y n) (Extra R Y k n)).comp
      (eUV n).symm.toLinearMap).comp (mayerVietorisBoundary R hU hV hUV n)
  let Φ : SingularHomology R X (n + 1) →ₗ[R]
      SingularHomology R Y (n + 1) × Extra R Y k n :=
    pMap.prod qMap
  suffices hφ : Function.Bijective Φ by
    let f := LinearEquiv.ofBijective Φ hφ
    refine ⟨f.symm, fun a b ↦ ?_⟩
    exact congrArg Prod.fst (f.apply_symm_apply (a, b))
  constructor
  · -- Injectivity of `Φ`.
    intro z₁ z₂ hz
    have h0 : Φ (z₁ - z₂) = 0 := by rw [map_sub, hz, sub_self]
    suffices hsub : z₁ - z₂ = 0 from sub_eq_zero.mp hsub
    set z := z₁ - z₂
    have hp0 : pMap z = 0 := congrArg Prod.fst h0
    have hq0 : qMap z = 0 := congrArg Prod.snd h0
    have hδ0 : mayerVietorisBoundary R hU hV hUV n z = 0 := by
      rcases hab : (eUV n).symm (mayerVietorisBoundary R hU hV hUV n z) with ⟨a, b⟩
      have hδeq : mayerVietorisBoundary R hU hV hUV n z = eUV n (a, b) := by
        rw [← hab, LinearEquiv.apply_symm_apply]
      have hb0 : b = 0 := by
        have hq : qMap z = b := by simp [qMap, hab]
        rw [← hq, hq0]
      have hin0 : mayerVietorisIn R U V n (eUV n (a, b)) = 0 := by
        rw [← hδeq]
        exact (mayerVietoris_exact_left R hU hV hUV n _).mpr ⟨z, rfl⟩
      have ha0 : a = 0 := by
        have hf := congrArg (fun p ↦ eU n p.1) hin0
        rw [hmvIn_fst n a b] at hf
        simpa using hf
      rw [hδeq, ha0, hb0]
      exact map_zero (eUV n)
    obtain ⟨⟨u, v⟩, huv⟩ := (mayerVietoris_exact_right R hU hV hUV n z).mp hδ0
    have hsum : eU (n + 1) u + eV (n + 1) v = 0 := by
      have hp := hsnd_out u v
      rw [huv] at hp
      exact hp.symm.trans hp0
    have heq : mayerVietorisIn R U V (n + 1) (eUV (n + 1) (eU (n + 1) u, 0)) = (u, v) := by
      apply Prod.ext
      · apply (eU (n + 1)).injective
        rw [hmvIn_fst (n + 1) (eU (n + 1) u) 0]
      · apply (eV (n + 1)).injective
        rw [hmvIn_snd (n + 1) (eU (n + 1) u) 0]
        exact (eq_neg_of_add_eq_zero_right hsum).symm
    rw [← huv]
    exact (mayerVietoris_exact_mid R hU hV hUV (n + 1) (u, v)).mpr
      ⟨eUV (n + 1) (eU (n + 1) u, 0), heq⟩
  · -- Surjectivity of `Φ`.
    rintro ⟨y₁, y₀⟩
    have hin0 : mayerVietorisIn R U V n (eUV n (0, y₀)) = 0 := by
      apply Prod.ext
      · apply (eU n).injective
        rw [hmvIn_fst n 0 y₀, Prod.fst_zero, map_zero]
      · apply (eV n).injective
        rw [hmvIn_snd n 0 y₀, neg_zero, Prod.snd_zero, map_zero]
    obtain ⟨z₀, hz₀⟩ :=
      (mayerVietoris_exact_left R hU hV hUV n (eUV n (0, y₀))).mp hin0
    let z := z₀ + mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)
    refine ⟨z, Prod.ext ?_ ?_⟩
    · change pMap z = y₁
      dsimp only [z, pMap]
      rw [map_add]
      change pMap z₀ + singularHomologyMap R ContinuousMap.snd (n + 1)
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = y₁
      rw [hsnd_out, LinearEquiv.apply_symm_apply, map_zero, add_zero, add_sub_cancel]
    · change qMap z = y₀
      have hδout : mayerVietorisBoundary R hU hV hUV n
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = 0 :=
        (mayerVietoris_exact_right R hU hV hUV n _).mpr ⟨_, rfl⟩
      simp only [z, qMap, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, map_add, hδout,
        map_zero, add_zero, hz₀, LinearEquiv.symm_apply_apply, LinearMap.snd_apply]

private theorem base (n : ℕ) : Splitting R Y 0 n := by
  let H : Type := SingularHomology R Y n
  let idH := LinearEquiv.refl R H
  let e : (H × H) ≃ₗ[R] H × H :=
    (LinearEquiv.prodComm R H H).trans (idH.skewProd idH (-LinearMap.id))
  let f := (euclSphereZeroHomeomorphBool.symm.prodCongr (Homeomorph.refl Y)).toHomotopyEquiv
  let ind := homotopyEquivSingularHomologyEquiv R f n
  refine ⟨(e.trans (boolProdSingularHomologyEquiv R Y n)).trans ind, fun a b ↦ ?_⟩
  change SingularHomology R Y n at b
  let z := boolProdSingularHomologyEquiv R Y n (b, a + -b)
  have hf : singularHomologyMap R f.toFun n ≫ singularHomologyMap R ContinuousMap.snd n =
      singularHomologyMap R ContinuousMap.snd n := by
    rw [← singularHomologyMap_comp]
    rfl
  change (singularHomologyMap R f.toFun n ≫ singularHomologyMap R ContinuousMap.snd n) z = a
  rw [hf]
  dsimp only [z]
  rw [singularHomologyMap_snd_boolProd_equiv]
  abel

/-- Two open contractible sets give the next splitting if their intersection
has the homotopy type of a space with the preceding splitting. -/
theorem of_cover [PathConnectedSpace Y] {A D : Type} [TopologicalSpace A] [TopologicalSpace D]
    [PathConnectedSpace A] {L H : Set A} (hl : IsOpen L) (hh : IsOpen H)
    (cover : L ∪ H = Set.univ) [ContractibleSpace L] [ContractibleSpace H]
    (inter : ContinuousMap.HomotopyEquiv (L ∩ H : Set A) D)
    (k : ℕ) (ih : ∀ m, ModelSplitting R Y D k m) (n : ℕ) :
    ModelSplitting R Y A (k + 1) n := by
  cases n with
  | succ n => exact step R Y hl hh cover inter k n ih
  | zero =>
    let e := (pathConnectedSingularHomologyZeroEquiv R (X := Y)).trans
      (pathConnectedSingularHomologyZeroEquiv R (X := A × Y)).symm
    let : Unique (Extra R Y (k + 1) 0) := inferInstanceAs (Unique PUnit.{1})
    refine ⟨LinearEquiv.prodUnique.trans e, fun a b ↦ ?_⟩
    apply (pathConnectedSingularHomologyZeroEquiv R).injective
    rw [pathConnectedSingularHomologyZeroEquiv_apply, singularHomologyZeroAug_naturality]
    exact LinearEquiv.apply_symm_apply (pathConnectedSingularHomologyZeroEquiv R) _

/-- Mayer–Vietoris over the two punctured spheres gives the splitting, with the
first coordinate induced by projection onto the second factor. -/
theorem splitting [PathConnectedSpace Y] (k n : ℕ) : Splitting R Y k n := by
  induction k generalizing n with
  | zero => exact base R Y n
  | succ k ih =>
    have := euclSphere_pathConnected k
    have := euclSphereLower_contractible k
    have := euclSphereUpper_contractible k
    exact of_cover R Y (isOpen_euclSphereLower k) (isOpen_euclSphereUpper k)
      (euclSphereLower_union_upper k) (euclSphereInterHomotopyEquiv k) k ih n

theorem torsionFree [PathConnectedSpace Y] [h : TorsionFreeHomologySpace Y] (k : ℕ) :
    TorsionFreeHomologySpace (EuclSphere k × Y) := by
  have he (n : ℕ) (x : Extra ℤ Y k n) (r : ℕ) (hr : r ≠ 0) (hz : r • x = 0) : x = 0 := by
    induction k generalizing n with
    | zero => exact h.out n x r hr hz
    | succ k ih =>
      cases n with
      | zero => exact @Subsingleton.elim PUnit.{1} _ _ _
      | succ n => exact ih n x hz
  refine ⟨fun n x r hr hz ↦ ?_⟩
  obtain ⟨f, _⟩ := splitting ℤ Y k n
  have hp : r • f.symm x = 0 := by rw [← map_nsmul, hz, map_zero]
  apply f.symm.injective
  rw [map_zero]
  exact Prod.ext (h.out n _ r hr (congrArg Prod.fst hp)) (he n _ r hr (congrArg Prod.snd hp))

end TopologyByExample.CWComplexes.SphereProd

end
end _Consolidated_003
