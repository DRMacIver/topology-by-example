/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Basic
public import TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-!
# The group structure of the Chu quasi-dual

Pointwise unitary multiplication and conjugate transpose preserve the three coherence
conditions. They are continuous for the compact-open topology by pairing continuous maps
and postcomposing with the corresponding continuous matrix operations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set Opit2Ch38To55 TbeOp0464 TbeOp0461

variable {m n : ℕ}

/-- The square matrix of a unitary operator. -/
abbrev mat (U : UnitaryMatrix n) : Matrix (Fin n) (Fin n) ℂ := Matrix.of U.val

/-- Rows of a unitary matrix are orthonormal. -/
theorem data_unitary (U : UnitaryMatrix n) : mat U * star (mat U) = 1 :=
  Matrix.mem_unitaryGroup_iff.mp (mem_unitaryGroup_of_unitaryMatrix U)

/-- Columns of a unitary matrix are orthonormal. -/
theorem data_unitary' (U : UnitaryMatrix n) : star (mat U) * mat U = 1 :=
  (mem_unitaryGroup_of_unitaryMatrix U).1

/-- Regard a square unitary matrix as a catalogue unitary. -/
def package (A : Matrix (Fin n) (Fin n) ℂ) (h : A * star A = 1) : UnitaryMatrix n :=
  ⟨A, fun i j ↦ by simpa [Matrix.mul_apply, Matrix.one_apply] using congrFun (congrFun h i) j⟩

private theorem continuous_entry (i j : Fin n) : Continuous fun a : UnitaryMatrix n ↦ a.val i j :=
  (continuous_apply j).comp ((continuous_apply i).comp continuous_subtypeVal)

/-- Continuous unitary multiplication. -/
def mulU (n : ℕ) : C(UnitaryMatrix n × UnitaryMatrix n, UnitaryMatrix n) where
  toFun p := package (mat p.1 * mat p.2) (by
    rw [star_mul, mul_assoc, ← mul_assoc (mat p.2), data_unitary, one_mul, data_unitary])
  continuous_toFun := by
    apply Continuous.subtype_mk
    change Continuous fun p : UnitaryMatrix n × UnitaryMatrix n ↦ matMul p.1.val p.2.val
    unfold matMul
    refine continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_finsetSum _ fun k _ ↦ ?_
    exact ((continuous_entry i k).comp continuous_fst).mul
      ((continuous_entry k j).comp continuous_snd)

/-- Continuous unitary inversion. -/
def invU (n : ℕ) : C(UnitaryMatrix n, UnitaryMatrix n) where
  toFun U := package (star (mat U)) (by rw [star_star, data_unitary'])
  continuous_toFun := by
    apply Continuous.subtype_mk
    change Continuous fun U : UnitaryMatrix n ↦ fun i j ↦ star (U.val j i)
    exact continuous_pi fun i ↦ continuous_pi fun j ↦
      (continuous_entry j i).star

/-- Inversion preserves unitary equivalence. -/
theorem inv_intertwine (U A B : UnitaryMatrix n)
    (h : matMul B.val U.val = matMul U.val A.val) :
    matMul (invU n B).val U.val = matMul U.val (invU n A).val := by
  have he : mat B * mat U = mat U * mat A := h
  change star (mat B) * mat U = mat U * star (mat A)
  have h' := congrArg (fun x ↦ star (mat B) * x * star (mat A)) he
  rwa [← mul_assoc, data_unitary', one_mul, mul_assoc _ (mat U * mat A),
    mul_assoc (mat U), data_unitary, mul_one, eq_comm] at h'

/-- Multiplication preserves unitary equivalence. -/
theorem mul_intertwine (U A B C D : UnitaryMatrix n)
    (h : matMul B.val U.val = matMul U.val A.val)
    (k : matMul D.val U.val = matMul U.val C.val) :
    matMul (mulU n (B, D)).val U.val = matMul U.val (mulU n (A, C)).val := by
  have he : mat B * mat U = mat U * mat A := h
  have ke : mat D * mat U = mat U * mat C := k
  change mat B * mat D * mat U = mat U * (mat A * mat C)
  rw [mul_assoc, ke, ← mul_assoc, he, mul_assoc]

/-- Multiplication respects the tensor product. -/
theorem mul_tensor (e : Fin m × Fin n ≃ Fin (m * n))
    (A C : UnitaryMatrix m) (B D : UnitaryMatrix n) (P Q : UnitaryMatrix (m * n))
    (h : ∀ a b : Fin m × Fin n, P.val (e a) (e b) = A.val a.1 b.1 * B.val a.2 b.2)
    (k : ∀ a b : Fin m × Fin n, Q.val (e a) (e b) = C.val a.1 b.1 * D.val a.2 b.2)
    (a b : Fin m × Fin n) :
    matMul P.val Q.val (e a) (e b) = matMul A.val C.val a.1 b.1 * matMul B.val D.val a.2 b.2 := by
  unfold matMul
  rw [← e.sum_comp, Fintype.sum_prod_type, Fintype.sum_mul_sum]
  exact Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j _ ↦ by
    rw [h, k]
    dsimp only
    ring

/-- The two summands occupy the diagonal blocks in the given indexing. -/
abbrev Block (e : Fin m ⊕ Fin n ≃ Fin (m + n)) (P : Fin (m + n) → Fin (m + n) → ℂ)
    (A : Fin m → Fin m → ℂ) (B : Fin n → Fin n → ℂ) : Prop :=
  (∀ i j : Fin m, P (e (.inl i)) (e (.inl j)) = A i j) ∧
  (∀ i j : Fin n, P (e (.inr i)) (e (.inr j)) = B i j) ∧
  (∀ (i : Fin m) (j : Fin n), P (e (.inl i)) (e (.inr j)) = 0) ∧
  (∀ (i : Fin n) (j : Fin m), P (e (.inr i)) (e (.inl j)) = 0)

/-- Multiplication preserves the block decomposition. -/
theorem mul_block (e : Fin m ⊕ Fin n ≃ Fin (m + n))
    (A C : UnitaryMatrix m) (B D : UnitaryMatrix n) (P Q : UnitaryMatrix (m + n))
    (h : Block e P.val A.val B.val) (k : Block e Q.val C.val D.val) :
    Block e (matMul P.val Q.val) (matMul A.val C.val) (matMul B.val D.val) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro i j <;> unfold matMul <;>
    rw [← e.sum_comp, Fintype.sum_sum_type] <;>
    simp only [h.1, h.2.1, h.2.2.1, h.2.2.2, k.1, k.2.1, k.2.2.1, k.2.2.2,
      mul_zero, zero_mul, Finset.sum_const_zero, add_zero, zero_add]

/-- Evaluation of all representations at a single group element. -/
def evaluation (g : G) : ChuQuasiDual G :=
  ⟨fun _ ↦ ⟨fun π ↦ π.val g, (continuous_eval_const g).comp continuous_subtypeVal⟩,
    fun _ _ _ _ h ↦ h g, fun _ _ _ _ _ _ h ↦ h g, fun _ _ _ _ _ _ h ↦ h g⟩

/-- The quasi-dual as a group, with its given compact-open topology. -/
def D : Type := ChuQuasiDual G

instance : TopologicalSpace D := inferInstanceAs (TopologicalSpace (ChuQuasiDual G))

/-- Identify the group with the underlying space of quasi-representations. -/
def unpack : D ≃ₜ ChuQuasiDual G := Homeomorph.refl _

instance : One D := ⟨evaluation 1⟩

instance : Mul D where
  mul p q := by
    refine ⟨fun n ↦ (mulU n).comp (((unpack p).val n).prodMk ((unpack q).val n)), ?_, ?_, ?_⟩
    · intro n U π ρ h
      exact mul_intertwine U _ _ _ _ ((unpack p).property.1 n U π ρ h)
        ((unpack q).property.1 n U π ρ h)
    · intro m n e π ρ σ h
      exact mul_block e _ _ _ _ _ _ ((unpack p).property.2.1 m n e π ρ σ h)
        ((unpack q).property.2.1 m n e π ρ σ h)
    · intro m n e π ρ σ h
      exact mul_tensor e _ _ _ _ _ _ ((unpack p).property.2.2 m n e π ρ σ h)
        ((unpack q).property.2.2 m n e π ρ σ h)

instance : Inv D where
  inv p := by
    refine ⟨fun n ↦ (invU n).comp ((unpack p).val n), ?_, ?_, ?_⟩
    · intro n U π ρ h
      exact inv_intertwine U _ _ ((unpack p).property.1 n U π ρ h)
    · intro m n e π ρ σ h
      obtain ⟨ha, hb, hc, hd⟩ := (unpack p).property.2.1 m n e π ρ σ h
      exact ⟨fun i j ↦ congrArg star (ha j i), fun i j ↦ congrArg star (hb j i),
        fun i j ↦ (congrArg star (hd j i)).trans (star_zero ℂ),
        fun i j ↦ (congrArg star (hc j i)).trans (star_zero ℂ)⟩
    · intro m n e π ρ σ h a b
      have he := (unpack p).property.2.2 m n e π ρ σ h b a
      exact (congrArg star he).trans (by rw [star_mul, mul_comm]; rfl)

/-- Pointwise matrix value of a quasi-representation. -/
abbrev value (a : D) (π : FinUnitaryRep G n) : Matrix (Fin n) (Fin n) ℂ :=
  mat ((unpack a).val n π)

/-- Equality of all matrix values suffices. -/
theorem ext {a b : D} (h : ∀ (n : ℕ) (π : FinUnitaryRep G n), value a π = value b π) :
    a = b :=
  unpack.injective (Subtype.ext (funext fun n ↦ ContinuousMap.ext fun π ↦
    Subtype.ext (Matrix.of.injective (h n π))))

/-- The unit has identity matrix at every representation. -/
theorem value_one (π : FinUnitaryRep G n) : value 1 π = 1 := by
  change Matrix.of (π.val 1).val = _
  rw [π.property.1]
  ext i j
  simp [matId, Matrix.one_apply]

/-- Multiplication is pointwise. -/
theorem value_mul (a b : D) (π : FinUnitaryRep G n) :
    value (a * b) π = value a π * value b π := rfl

/-- Inversion is pointwise. -/
theorem value_inv (a : D) (π : FinUnitaryRep G n) :
    value a⁻¹ π = star (value a π) := rfl

instance : Group D where
  mul_assoc a b c := ext fun _ π ↦ mul_assoc (value a π) (value b π) (value c π)
  one_mul a := ext fun _ π ↦ by rw [value_mul, value_one, one_mul]
  mul_one a := ext fun _ π ↦ by rw [value_mul, value_one, mul_one]
  inv_mul_cancel a := ext fun _ π ↦ by
    rw [value_mul, value_inv, value_one]
    exact data_unitary' _

private theorem continuous_component (n : ℕ) : Continuous fun a : D ↦ (unpack a).val n :=
  (continuous_apply n).comp (continuous_subtypeVal.comp unpack.continuous)

instance : IsTopologicalGroup D where
  continuous_mul := by
    apply unpack.isInducing.continuous_iff.mpr
    apply continuous_induced_rng.mpr
    refine continuous_pi fun n ↦ ?_
    exact (ContinuousMap.continuous_postcomp (mulU n)).comp <|
      ContinuousMap.continuous_prodMk.comp (((continuous_component n).comp continuous_fst).prodMk
        ((continuous_component n).comp continuous_snd))
  continuous_inv := by
    apply unpack.isInducing.continuous_iff.mpr
    apply continuous_induced_rng.mpr
    exact continuous_pi fun n ↦
      (ContinuousMap.continuous_postcomp (invU n)).comp (continuous_component n)

/-- The evaluation homomorphism to the quasi-dual. -/
def epsilon : G →* D where
  toFun := evaluation
  map_one' := rfl
  map_mul' g h := ext fun _ π ↦ congrArg Matrix.of (π.property.2 g h)

/-- Evaluation at the given element. -/
theorem epsilon_apply (g : G) (n : ℕ) (π : FinUnitaryRep G n) :
    (unpack (epsilon g)).val n π = π.val g := rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1151
