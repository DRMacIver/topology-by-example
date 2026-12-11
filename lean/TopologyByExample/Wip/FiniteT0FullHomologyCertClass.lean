/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyCertHodge
public import TopologyByExample.Wip.FiniteT0FullHomologyRBridge

/-!
# Homology from certificates

The consequences of a certificate `C` with `Cert.ok c C T` for the augmented chain complex of the
order complex of a poset code `c`, over a domain `R` of characteristic zero. Write "level `L`" for
the chains with `L` points (degree `L - 1` of reduced homology).

* `mem_range_succ`, `mem_range_zero`: a cycle at a level is a boundary when every free cell at
  that level vanishes on it and the coefficient `v` of every pair `∂ b = v a` with `a` at that
  level is a unit of `R`.
* `exact_succ`, `surjective_zero`, `orderComplexAcyclic`: with no free cell at a level and unit
  coefficients there, the complex is exact at that level; at every level, it is acyclic.
* `mem_range_of_smul_mem_range`: with unit coefficients at a level (free cells allowed), a cycle
  some nonzero multiple of which is a boundary is a boundary: the homology there is torsion-free.
* `not_exact_of_free`, `not_mem_range_of_pair`: a free cell gives a cycle that is not a boundary
  (over any nontrivial `R`); a pair with a coefficient that is not a unit of `R` gives a cycle that
  is not a boundary while `v` times it is.
* `acyclicSpace_iff`, `rationallyAcyclicSpace_iff`, `trivialFirstHomology_iff`: the properties
  of the finite T₀ space `c.Space`, read off the blocks of a certificate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR
open Lefschetz (Chain)

variable {c : Code} {R : Type} [CommRing R]

/-! ### The relations of a block -/

theorem Block.ok_free {L : ℕ} {a : Cell} (h : Block.ok c (.free L a) = true) :
    chainOK c a.z 0 [] L = true ∧ cochainOK c a.φ 0 (fun _ ↦ 0) L = true ∧
      pairing a.φ (masks a.z) = 1 := by
  simp only [Block.ok, Bool.and_eq_true, isz_iff, sub_eq_zero] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem Block.ok_pair {L : ℕ} {v : ℤ} {a b : Cell} (h : Block.ok c (.pair L v a b) = true) :
    v ≠ 0 ∧ chainOK c a.z 0 [] L = true ∧ chainOK c b.z v a.z (L + 1) = true ∧
      cochainOK c a.φ v b.φ L = true ∧ cochainOK c b.φ 0 (fun _ ↦ 0) (L + 1) = true ∧
      pairing a.φ (masks a.z) = 1 := by
  simp only [Block.ok, Bool.and_eq_true, Bool.not_eq_true', isz_iff, sub_eq_zero] at h
  refine ⟨fun hv ↦ ?_, h.1.1.1.1.2, h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩
  have := h.1.1.1.1.1
  rw [hv] at this
  exact absurd this (by decide)

theorem validSum_of_chainOK {z w : List (List ℕ × ℤ)} {v : ℤ} {L : ℕ}
    (h : chainOK c z v w L = true) :
    validSum c L z = true := by
  rw [chainOK, Bool.and_eq_true] at h
  exact h.1

theorem cochain_cycle_eq_one {φ : ℕ → ℤ} {z : List (List ℕ × ℤ)} {L : ℕ}
    (hz : validSum c L z = true) (h : pairing φ (masks z) = 1) :
    cochain R φ L (cycle (c := c) R L z) = 1 := by
  rw [cochain_cycle φ hz, h, Int.cast_one]

theorem cochain_boundary_zero {φ : ℕ → ℤ} {M : ℕ} (h : cochainOK c φ 0 (fun _ ↦ 0) M = true)
    (y : ChainSpace R c.Space (M + 1)) : cochain R φ M (boundary R c.Space M y) = 0 := by
  have := congr($(cochain_comp_boundary (R := R) h) y)
  simpa using this

/-! ### Cycles that are boundaries -/

section Domain

variable [IsDomain R] [CharZero R]

omit [IsDomain R] [CharZero R] in
theorem cellTerm_mem_range {C : Cert} (hb : C.blocks.all (Block.ok c) = true) {L : ℕ}
    {a : Cell} (ha : a ∈ cls C L) (x : ChainSpace R c.Space L)
    (hfree : ∀ a, Block.free L a ∈ C.blocks → cochain R a.φ L x = 0)
    (hunit : ∀ v a b, Block.pair L v a b ∈ C.blocks → IsUnit (v : R))
    (hlow : ∀ M v a b, Block.pair M v a b ∈ C.blocks → M + 1 = L → cochain R b.φ L x = 0) :
    cellTerm R L a x ∈ LinearMap.range (boundary R c.Space L) := by
  simp only [List.all_eq_true] at hb
  simp only [cls, lbind_eq, List.mem_flatMap] at ha
  obtain ⟨B, hB, ha⟩ := ha
  rw [cellTerm, LinearMap.smulRight_apply]
  cases B with
  | free M a' =>
    simp only [Block.cellsAt] at ha
    cases hML : Nat.beq M L
    · simp [hML] at ha
    · simp only [hML, Bool.cond_true, List.mem_singleton] at ha
      subst ha
      rw [Nat.eq_of_beq_eq_true hML] at hB
      rw [hfree _ hB, zero_smul]
      exact Submodule.zero_mem _
  | pair M v a' b' =>
    have hok := Block.ok_pair (hb _ hB)
    simp only [Block.cellsAt] at ha
    cases hML : Nat.beq M L
    · cases hML' : Nat.beq (M + 1) L
      · simp [hML, hML'] at ha
      · simp only [hML, hML', Bool.cond_false, Bool.cond_true, List.mem_singleton] at ha
        subst ha
        rw [hlow M v a' a hB (Nat.eq_of_beq_eq_true hML'), zero_smul]
        exact Submodule.zero_mem _
    · simp only [hML, Bool.cond_true, List.mem_singleton] at ha
      subst ha
      have hML := Nat.eq_of_beq_eq_true hML
      subst hML
      obtain ⟨u, hu⟩ := hunit v a b' hB
      refine Submodule.smul_mem _ _ ⟨(↑u⁻¹ : R) • cycle R (M + 1) b'.z, ?_⟩
      rw [map_smul, boundary_cycle hok.2.2.1, ← hu, smul_smul, Units.inv_mul, one_smul]

theorem cochain_eq_zero_of_low {C : Cert} (hb : C.blocks.all (Block.ok c) = true) {M : ℕ}
    {v : ℤ} {a b : Cell} (hB : Block.pair M v a b ∈ C.blocks) (x : ChainSpace R c.Space (M + 1))
    (hx : boundary R c.Space M x = 0) : cochain R b.φ (M + 1) x = 0 := by
  simp only [List.all_eq_true] at hb
  have hok := Block.ok_pair (hb _ hB)
  have := congr($(cochain_comp_boundary (R := R) hok.2.2.2.1) x)
  simp only [LinearMap.coe_comp, Function.comp_apply, hx, map_zero, LinearMap.smul_apply,
    smul_eq_mul] at this
  exact (mul_eq_zero.mp this.symm).resolve_left (by exact_mod_cast hok.1)

theorem identityOK_of_ok {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) {L : ℕ} (hL : L < T) :
    identityOK c C.H C.blocks L = true := by
  simp only [Cert.ok, lall_eq, Bool.and_eq_true, List.all_eq_true, List.mem_range] at h
  exact h.1.2 L hL

theorem blocks_ok {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) :
    C.blocks.all (Block.ok c) = true := by
  simp only [Cert.ok, lall_eq, Bool.and_eq_true] at h
  exact h.2

theorem isEmpty_chain {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) {L : ℕ} (hL : T ≤ L) :
    IsEmpty (Chain c.Space L) := by
  simp only [Cert.ok, topOK, lall_eq, Bool.and_eq_true, List.all_eq_true, llen_eq,
    Nat.blt_eq] at h
  refine ⟨fun σ ↦ ?_⟩
  obtain ⟨t, ht, htl, -⟩ := exists_levelTuple σ
  have := h.1.1 t (mem_levelTuples.mp htl).1
  rw [ht.length] at this
  omega

omit [IsDomain R] [CharZero R] in
theorem eq_zero_of_isEmpty {L : ℕ} [IsEmpty (Chain c.Space L)] (x : ChainSpace R c.Space L) :
    x = 0 :=
  Finsupp.ext fun σ ↦ isEmptyElim σ

/-- A cycle at level `k + 1` on which the free cells vanish is a boundary, when the
coefficients of the pairs at that level are units. -/
theorem mem_range_succ {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) {k : ℕ}
    (x : ChainSpace R c.Space (k + 1)) (hx : boundary R c.Space k x = 0)
    (hfree : ∀ a, Block.free (k + 1) a ∈ C.blocks → cochain R a.φ (k + 1) x = 0)
    (hunit : ∀ v a b, Block.pair (k + 1) v a b ∈ C.blocks → IsUnit (v : R)) :
    x ∈ LinearMap.range (boundary R c.Space (k + 1)) := by
  by_cases hT : k + 1 < T
  · have hid := congr($(identity_succ (R := R) C (identityOK_of_ok h hT)) x)
    simp only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply, hx, map_zero,
      add_zero, LinearMap.id_coe, id_eq, list_sum_apply] at hid
    rw [← hid]
    refine Submodule.add_mem _ ⟨_, rfl⟩ (list_sum_mem fun y hy ↦ ?_)
    obtain ⟨f, hf, rfl⟩ := List.mem_map.mp hy
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hf
    exact cellTerm_mem_range (blocks_ok h) ha x hfree hunit fun M v a b hB hM ↦ by
      obtain rfl : M = k := by omega
      exact cochain_eq_zero_of_low (blocks_ok h) hB x hx
  · have := isEmpty_chain h (L := k + 1) (by omega)
    rw [eq_zero_of_isEmpty x]
    exact Submodule.zero_mem _

omit [IsDomain R] [CharZero R] in
/-- At level `0`, every vector is a boundary when the free cells there vanish on it and the
coefficients of the pairs there are units. -/
theorem mem_range_zero {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    (x : ChainSpace R c.Space 0)
    (hfree : ∀ a, Block.free 0 a ∈ C.blocks → cochain R a.φ 0 x = 0)
    (hunit : ∀ v a b, Block.pair 0 v a b ∈ C.blocks → IsUnit (v : R)) :
    x ∈ LinearMap.range (boundary R c.Space 0) := by
  have hT : 0 < T := by
    by_contra hT
    have := isEmpty_chain h (L := 0) (by omega)
    exact isEmptyElim (⟨∅, by simp, rfl⟩ : Chain c.Space 0)
  have hid := congr($(identity_zero (R := R) C (identityOK_of_ok h hT)) x)
  simp only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply, LinearMap.id_coe,
    id_eq, list_sum_apply] at hid
  rw [← hid]
  refine Submodule.add_mem _ ⟨_, rfl⟩ (list_sum_mem fun y hy ↦ ?_)
  obtain ⟨f, hf, rfl⟩ := List.mem_map.mp hy
  obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hf
  exact cellTerm_mem_range (blocks_ok h) ha x hfree hunit fun M _ _ _ _ hM ↦ by omega

/-- **Exactness at level `k + 1`**: no free cells there, and unit coefficients. -/
theorem exact_succ {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) {k : ℕ}
    (hfree : ∀ a, Block.free (k + 1) a ∉ C.blocks)
    (hunit : ∀ v a b, Block.pair (k + 1) v a b ∈ C.blocks → IsUnit (v : R)) :
    LinearMap.ker (boundary R c.Space k) ≤ LinearMap.range (boundary R c.Space (k + 1)) :=
  fun x hx ↦ mem_range_succ h x hx (fun a ha ↦ absurd ha (hfree a)) hunit

omit [IsDomain R] [CharZero R] in
/-- **Exactness at level `0`**. -/
theorem surjective_zero {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    (hfree : ∀ a, Block.free 0 a ∉ C.blocks)
    (hunit : ∀ v a b, Block.pair 0 v a b ∈ C.blocks → IsUnit (v : R)) :
    Function.Surjective (boundary R c.Space 0) := fun x ↦
  mem_range_zero h x (fun a ha ↦ absurd ha (hfree a)) hunit

/-- Whether a block is free. -/
def Block.isFree : Block → Bool
  | .free _ _ => true
  | .pair .. => false

/-- **Acyclicity**: no free cells and unit coefficients. -/
theorem orderComplexAcyclic {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    (hfree : ∀ L a, Block.free L a ∉ C.blocks)
    (hunit : ∀ L v a b, Block.pair L v a b ∈ C.blocks → IsUnit (v : R)) :
    OrderComplexAcyclic R c.Space where
  surjective_boundary_zero := surjective_zero h (hfree 0) (hunit 0)
  ker_le_range k := exact_succ h (hfree (k + 1)) (hunit (k + 1))

/-- **Torsion-freeness at level `k + 1`**: with unit coefficients there, a cycle a nonzero
multiple of which is a boundary is a boundary. -/
theorem mem_range_of_smul_mem_range {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) {k : ℕ}
    (hunit : ∀ v a b, Block.pair (k + 1) v a b ∈ C.blocks → IsUnit (v : R))
    (x : ChainSpace R c.Space (k + 1)) (hx : boundary R c.Space k x = 0) {n : ℤ} (hn : n ≠ 0)
    (hnx : n • x ∈ LinearMap.range (boundary R c.Space (k + 1))) :
    x ∈ LinearMap.range (boundary R c.Space (k + 1)) := by
  refine mem_range_succ h x hx (fun a ha ↦ ?_) hunit
  have hb := blocks_ok h
  simp only [List.all_eq_true] at hb
  obtain ⟨y, hy⟩ := hnx
  have := cochain_boundary_zero (R := R) (Block.ok_free (hb _ ha)).2.1 y
  rw [hy, map_zsmul, zsmul_eq_mul] at this
  exact (mul_eq_zero.mp this).resolve_left (by exact_mod_cast hn)

end Domain

/-! ### Cycles that are not boundaries -/

/-- **A free cell at level `k + 1` gives a cycle that is not a boundary.** -/
theorem not_exact_of_free [Nontrivial R] {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) {k : ℕ}
    {a : Cell} (ha : Block.free (k + 1) a ∈ C.blocks) :
    boundary R c.Space k (cycle R (k + 1) a.z) = 0 ∧
      cycle R (k + 1) a.z ∉ LinearMap.range (boundary R c.Space (k + 1)) := by
  have hb := blocks_ok h
  simp only [List.all_eq_true] at hb
  obtain ⟨hz, hφ, h1⟩ := Block.ok_free (hb _ ha)
  refine ⟨by simpa using boundary_cycle (R := R) hz, fun ⟨y, hy⟩ ↦ ?_⟩
  have := cochain_boundary_zero (R := R) hφ y
  rw [hy, cochain_cycle_eq_one (validSum_of_chainOK hz) h1] at this
  exact one_ne_zero this

/-- **A free cell at level `0` shows that `∂₀` is not surjective.** -/
theorem not_surjective_of_free [Nontrivial R] {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    {a : Cell} (ha : Block.free 0 a ∈ C.blocks) :
    ¬Function.Surjective (boundary R c.Space 0) := fun hs ↦ by
  have hb := blocks_ok h
  simp only [List.all_eq_true] at hb
  obtain ⟨hz, hφ, h1⟩ := Block.ok_free (hb _ ha)
  obtain ⟨y, hy⟩ := hs (cycle R 0 a.z)
  have := cochain_boundary_zero (R := R) hφ y
  rw [hy, cochain_cycle_eq_one (validSum_of_chainOK hz) h1] at this
  exact one_ne_zero this

/-- **A pair `∂ b = v a` at level `k + 1`** gives a cycle `z_a` with `v z_a` a boundary; `z_a`
itself is a boundary only if `v` is a unit of `R`. -/
theorem not_mem_range_of_pair {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) {k : ℕ} {v : ℤ}
    {a b : Cell} (hB : Block.pair (k + 1) v a b ∈ C.blocks) :
    boundary R c.Space k (cycle R (k + 1) a.z) = 0 ∧
      boundary R c.Space (k + 1) (cycle R (k + 2) b.z) = (v : R) • cycle R (k + 1) a.z ∧
      (cycle R (k + 1) a.z ∈ LinearMap.range (boundary R c.Space (k + 1)) →
        IsUnit (v : R)) := by
  have hb := blocks_ok h
  simp only [List.all_eq_true] at hb
  obtain ⟨-, hza, hzb, hφa, -, h1⟩ := Block.ok_pair (hb _ hB)
  refine ⟨by simpa using boundary_cycle (R := R) hza, boundary_cycle hzb, fun ⟨y, hy⟩ ↦ ?_⟩
  have := congr($(cochain_comp_boundary (R := R) hφa) y)
  simp only [LinearMap.coe_comp, Function.comp_apply, hy,
    cochain_cycle_eq_one (validSum_of_chainOK hza) h1,
    LinearMap.smul_apply, smul_eq_mul] at this
  exact (Units.mkOfMulEqOne _ _ this.symm).isUnit

/-! ### The properties of the space -/

/-- **Integral acyclicity from a certificate**: no free cells, and every coefficient `±1`. -/
theorem acyclicSpace_of_cert {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    (hfree : ∀ L a, Block.free L a ∉ C.blocks)
    (hunit : ∀ L v a b, Block.pair L v a b ∈ C.blocks → v = 1 ∨ v = -1) :
    AcyclicSpace c.Space := by
  have := (acyclicOver_iff_orderComplexAcyclic ℤ (P := c.Space)).mpr
    (orderComplexAcyclic h hfree fun L v a b hB ↦ by
      rcases hunit L v a b hB with rfl | rfl <;> simp)
  exact ⟨this.1, this.2⟩

/-- **Rational acyclicity from a certificate**: no free cells. -/
theorem rationallyAcyclicSpace_of_cert {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    (hfree : ∀ L a, Block.free L a ∉ C.blocks) : RationallyAcyclicSpace c.Space := by
  have := (acyclicOver_iff_orderComplexAcyclic ℚ (P := c.Space)).mpr
    (orderComplexAcyclic h hfree fun L v a b hB ↦ by
      have hb := blocks_ok h
      simp only [List.all_eq_true] at hb
      exact isUnit_iff_ne_zero.mpr (by exact_mod_cast (Block.ok_pair (hb _ hB)).1))
  exact ⟨this.1, this.2⟩

/-- A free cell at some level shows that the space is not rationally acyclic (so not acyclic
either). -/
theorem not_rationallyAcyclicSpace_of_free {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    {L : ℕ} {a : Cell} (ha : Block.free L a ∈ C.blocks) :
    ¬RationallyAcyclicSpace c.Space := fun hra ↦ by
  have hac := (acyclicOver_iff_orderComplexAcyclic ℚ (P := c.Space)).mp
    ⟨hra.pathConnected, hra.vanish⟩
  cases L with
  | zero => exact not_surjective_of_free h ha hac.surjective_boundary_zero
  | succ k =>
    obtain ⟨hz, hnot⟩ := not_exact_of_free (R := ℚ) h ha
    exact hnot (hac.ker_le_range k hz)

/-- A pair `∂ b = v a` with `v ≠ ±1` shows that the space is not acyclic. -/
theorem not_acyclicSpace_of_pair {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) {L : ℕ} {v : ℤ}
    {a b : Cell} (hB : Block.pair L v a b ∈ C.blocks) (hv : ¬(v = 1 ∨ v = -1)) :
    ¬AcyclicSpace c.Space := fun hac ↦ by
  have hac := (acyclicOver_iff_orderComplexAcyclic ℤ (P := c.Space)).mp
    ⟨hac.pathConnected, hac.vanish⟩
  have hu : ¬IsUnit (v : ℤ) := by simpa [Int.isUnit_iff] using hv
  cases L with
  | zero =>
    have hb := blocks_ok h
    simp only [List.all_eq_true] at hb
    obtain ⟨-, -, -, hφa, -, h1⟩ := Block.ok_pair (hb _ hB)
    obtain ⟨y, hy⟩ := hac.surjective_boundary_zero (cycle ℤ 0 a.z)
    have := congr($(cochain_comp_boundary (R := ℤ) hφa) y)
    simp only [LinearMap.coe_comp, Function.comp_apply, hy,
      cochain_cycle_eq_one (validSum_of_chainOK (Block.ok_pair (hb _ hB)).2.1) h1,
      LinearMap.smul_apply,
      smul_eq_mul, Int.cast_id] at this
    exact hu ((Units.mkOfMulEqOne _ _ this.symm).isUnit)
  | succ k =>
    obtain ⟨hz, -, hunit⟩ := not_mem_range_of_pair (R := ℤ) h hB
    exact hu (hunit (hac.ker_le_range k hz))

/-- **Trivial first homology from a certificate**: no free cells at level `2`, and the
coefficients of the pairs at level `2` are `±1`. -/
theorem subsingleton_singularHomology_one_of_cert {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    (hfree : ∀ a, Block.free 2 a ∉ C.blocks)
    (hunit : ∀ v a b, Block.pair 2 v a b ∈ C.blocks → v = 1 ∨ v = -1) :
    Subsingleton (SingularHomology ℤ c.Space 1) :=
  (subsingleton_singularHomology_succ_iff ℤ (P := c.Space) 0).mpr
    (exact_succ h hfree fun v a b hB ↦ by rcases hunit v a b hB with rfl | rfl <;> simp)

/-- A free cell or a pair with coefficient other than `±1` at level `2` shows that the first
homology is not trivial. -/
theorem not_subsingleton_singularHomology_one {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    (hbad : (∃ a, Block.free 2 a ∈ C.blocks) ∨
      ∃ v a b, Block.pair 2 v a b ∈ C.blocks ∧ ¬(v = 1 ∨ v = -1)) :
    ¬Subsingleton (SingularHomology ℤ c.Space 1) := fun hs ↦ by
  have hex := (subsingleton_singularHomology_succ_iff ℤ (P := c.Space) 0).mp hs
  rcases hbad with ⟨a, ha⟩ | ⟨v, a, b, hB, hv⟩
  · obtain ⟨hz, hnot⟩ := not_exact_of_free (R := ℤ) h ha
    exact hnot (hex hz)
  · obtain ⟨hz, -, hunit⟩ := not_mem_range_of_pair (R := ℤ) h hB
    exact (by simpa [Int.isUnit_iff] using hv : ¬IsUnit (v : ℤ)) (hunit (hex hz))

assert_standard_axioms acyclicSpace_of_cert
assert_standard_axioms rationallyAcyclicSpace_of_cert
assert_standard_axioms not_acyclicSpace_of_pair
assert_standard_axioms not_rationallyAcyclicSpace_of_free
assert_standard_axioms subsingleton_singularHomology_one_of_cert
assert_standard_axioms not_subsingleton_singularHomology_one
assert_standard_axioms mem_range_of_smul_mem_range

/-! ### Checkable conditions on the blocks -/

/-- Whether the coefficient of a pair is `±1` (free blocks pass). -/
def Block.unitZ : Block → Bool
  | .free .. => true
  | .pair _ v _ _ => isz (v - 1) || isz (v + 1)

/-- Whether a block is free or a pair with coefficient other than `±1`, at level `L`. -/
def Block.badAt (L : ℕ) : Block → Bool
  | .free M _ => Nat.beq M L
  | .pair M v a b => Nat.beq M L && !Block.unitZ (.pair M v a b)

theorem no_free {C : Cert} (h : lall (fun B ↦ !Block.isFree B) C.blocks = true) :
    ∀ L a, Block.free L a ∉ C.blocks := fun L a ha ↦ by
  simp only [lall_eq, List.all_eq_true] at h
  simpa [Block.isFree] using h _ ha

theorem units {C : Cert} (h : lall Block.unitZ C.blocks = true) :
    ∀ L v a b, Block.pair L v a b ∈ C.blocks → v = 1 ∨ v = -1 := fun L v a b hB ↦ by
  simp only [lall_eq, List.all_eq_true] at h
  have := h _ hB
  simp only [Block.unitZ, Bool.or_eq_true, isz_iff, sub_eq_zero] at this
  exact this.imp id fun h ↦ by omega

theorem exists_free {C : Cert} (h : C.blocks.any Block.isFree = true) :
    ∃ L a, Block.free L a ∈ C.blocks := by
  obtain ⟨B, hB, hf⟩ := List.any_eq_true.mp h
  cases B with
  | free L a => exact ⟨L, a, hB⟩
  | pair => simp [Block.isFree] at hf

theorem exists_bad {C : Cert} {L : ℕ} (h : C.blocks.any (Block.badAt L) = true) :
    (∃ a, Block.free L a ∈ C.blocks) ∨
      ∃ v a b, Block.pair L v a b ∈ C.blocks ∧ ¬(v = 1 ∨ v = -1) := by
  obtain ⟨B, hB, hf⟩ := List.any_eq_true.mp h
  cases B with
  | free M a =>
    rw [Block.badAt] at hf
    exact Or.inl ⟨a, Nat.eq_of_beq_eq_true hf ▸ hB⟩
  | pair M v a b =>
    simp only [Block.badAt, Block.unitZ, Bool.and_eq_true, Bool.not_eq_true',
      Bool.or_eq_false_iff] at hf
    refine Or.inr ⟨v, a, b, Nat.eq_of_beq_eq_true hf.1 ▸ hB, fun hv ↦ ?_⟩
    have h1 := hf.2.1
    have h2 := hf.2.2
    rcases hv with rfl | rfl
    · exact absurd h1 (by decide)
    · exact absurd h2 (by decide)

end TopologyByExample.FinitePoset.HomologyCert
