/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0049`

Consolidated from 23 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0049/Diagonal.lean
section _Consolidated_001

/-!
# A mod-two higher diagonal on ordered simplices

Take the sum of the higher diagonals, forgetting the grading. Its target is the
space of chains on pairs of faces with differential given by the ordinary tensor
differential plus the identity and transposition. A recurrence adjoining the first
vertex proves the chain identity. This construction is intended for the remaining
symmetric square problem in the Schauder reduction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

/-- A nonempty ordered tuple of vertices. -/
inductive Face (α : Type)
  | vertex (x : α)
  | cone (x : α) (s : Face α)

open Face

/-- Mod-two chains in all degrees on a set of generators. -/
abbrev Chains (I : Type) := I →₀ ZMod 2

variable {I J α : Type}

/-- A generator with coefficient one. -/
def gen (s : I) : Chains I := Finsupp.single s 1

/-- Linear extension of a rule on generators. -/
def extend (v : I → Chains J) := Finsupp.linearCombination (ZMod 2) v

@[simp]
theorem extend_gen (v : I → Chains J) (s : I) : extend v (gen s) = v s := by
  simp only [extend, gen, Finsupp.linearCombination_single, one_smul]

/-- Check a statement on sums and generators over the two-element field. -/
theorem chainsInduction {P : Chains I → Prop} (c : Chains I) (h₀ : P 0)
    (hadd : ∀ a b, P a → P b → P (a + b)) (h : ∀ s, P (gen s)) : P c := by
  refine Finsupp.induction_linear c h₀ hadd fun s r ↦ ?_
  rcases (by decide : ∀ r : ZMod 2, r = 0 ∨ r = 1) r with rfl | rfl
  · rwa [Finsupp.single_zero]
  · exact h s

/-- Linear coning of chains. -/
def prefixMap (v : α) := extend fun s ↦ gen (cone v s)

/-- Projection of a vertex to `v`, killing all higher degrees. -/
def apex (v : α) := extend fun s : Face α ↦
  match s with
  | vertex _ => gen (vertex v)
  | cone _ _ => 0

/-- The ordinary unaugmented boundary, via the formula for a cone. -/
def boundaryGen : Face α → Chains (Face α)
  | vertex _ => 0
  | cone v s => gen s + prefixMap v (boundaryGen s) + apex v (gen s)

/-- The boundary operator on chains. -/
def boundary (α : Type) := extend (boundaryGen (α := α))

/-- Fix the first factor of a tensor product. -/
def left (s : Face α) := extend fun t : Face α ↦ gen (s, t)

/-- Fix the second factor of a tensor product. -/
def right (t : Face α) := extend fun s : Face α ↦ gen (s, t)

/-- The mod-two differential on pairs, including the identity and the transposition. -/
def delta (α : Type) := extend fun p : Face α × Face α ↦
  right p.2 (boundaryGen p.1) + left p.1 (boundaryGen p.2) + gen p + gen p.swap

/-- The two terms with an initial vertex in the first component. -/
def step (v : α) := extend fun p : Face α × Face α ↦
  gen (cone v p.1, p.2) + gen (cone v p.2, cone v p.1)

/-- The sum of the higher diagonals of one simplex. -/
def diagGen : Face α → Chains (Face α × Face α)
  | vertex v => gen (vertex v, vertex v)
  | cone v s => gen (vertex v, cone v s) + step v (diagGen s)

/-- Linear extension of the higher diagonal. -/
def diag (α : Type) := extend (diagGen (α := α))

/-- Augmentation on the left factor. -/
def projectRight (α : Type) := extend fun p : Face α × Face α ↦
  match p.1 with
  | vertex _ => gen p.2
  | cone _ _ => 0

/-- Augmentation on the right factor. -/
def projectLeft (α : Type) := extend fun p : Face α × Face α ↦
  match p.2 with
  | vertex _ => gen p.1
  | cone _ _ => 0

private theorem projectRight_step (v : α) (d : Chains (Face α × Face α)) :
    projectRight α (step v d) = 0 := by
  refine chainsInduction (P := fun c ↦ projectRight α (step v c) = 0) d
    (by simp only [map_zero]) (fun a b ha hb ↦ by simp only [map_add, ha, hb, add_zero]) ?_
  rintro ⟨s, t⟩
  simp only [projectRight, step, extend_gen, map_add, add_zero]

private theorem projectLeft_step (v : α) (d : Chains (Face α × Face α)) :
    projectLeft α (step v d) = prefixMap v (projectLeft α d) := by
  refine chainsInduction (P := fun c ↦ projectLeft α (step v c) = prefixMap v (projectLeft α c)) d
    (by simp only [map_zero]) (fun a b ha hb ↦ by simp only [map_add, ha, hb]) ?_
  rintro ⟨s, t⟩
  cases t <;> simp [step, projectLeft, prefixMap]

/-- Right projection of the higher diagonal. -/
theorem projectRight_diag (s : Face α) : projectRight α (diagGen s) = gen s := by
  cases s with
  | vertex => simp only [projectRight, diagGen, extend_gen]
  | cone => rw [diagGen, map_add, projectRight_step, add_zero]; simp only [projectRight, extend_gen]

/-- Left projection of the higher diagonal. -/
theorem projectLeft_diag (s : Face α) : projectLeft α (diagGen s) = gen s := by
  induction s with
  | vertex => simp only [projectLeft, diagGen, extend_gen]
  | cone v s ih =>
    rw [diagGen, map_add, projectLeft_step, ih]
    simp only [projectLeft, extend_gen, prefixMap, zero_add]

private theorem step_right (v : α) (b : Face α) (u : Chains (Face α)) :
    step v (right b u) = right b (prefixMap v u) + left (cone v b) (prefixMap v u) := by
  refine chainsInduction (P := fun x ↦ step v (right b x) =
    right b (prefixMap v x) + left (cone v b) (prefixMap v x)) u (by simp only [map_zero, add_zero])
    (fun a b ha hb ↦ by simp only [map_add, ha, hb]; ac_rfl) ?_
  intro s
  simp only [step, right, extend_gen, prefixMap, left]

private theorem step_left (v : α) (a : Face α) (u : Chains (Face α)) :
    step v (left a u) = left (cone v a) u + right (cone v a) (prefixMap v u) := by
  refine chainsInduction (P := fun x ↦ step v (left a x) =
    left (cone v a) x + right (cone v a) (prefixMap v x)) u (by simp only [map_zero, add_zero])
    (fun a b ha hb ↦ by simp only [map_add, ha, hb]; ac_rfl) ?_
  intro s
  simp only [step, left, extend_gen, right, prefixMap]

/-- The pair differential on a generator. -/
theorem delta_gen (s t : Face α) : delta α (gen (s, t)) =
    right t (boundaryGen s) + left s (boundaryGen t) + gen (s, t) + gen (t, s) := by
  simp only [delta, extend_gen, Prod.swap_prod_mk]

private theorem step_gen (v : α) (s t : Face α) : step v (gen (s, t)) =
    gen (cone v s, t) + gen (cone v t, cone v s) := by
  simp only [step, extend_gen]

private theorem delta_step (v : α) (d : Chains (Face α × Face α)) :
    delta α (step v d) + step v (delta α d) =
      d + left (vertex v) (projectRight α d) +
        left (vertex v) (prefixMap v (projectLeft α d)) +
        right (vertex v) (prefixMap v (projectRight α d)) := by
  refine chainsInduction (P := fun x ↦ delta α (step v x) + step v (delta α x) =
      x + left (vertex v) (projectRight α x) +
        left (vertex v) (prefixMap v (projectLeft α x)) +
        right (vertex v) (prefixMap v (projectRight α x))) d (by simp) ?_ ?_
  · intro s t hs ht
    simp only [map_add]
    rw [add_add_add_comm, hs, ht]
    ac_rfl
  rintro ⟨a, b⟩
  simp only [map_add, step_gen, delta_gen, boundaryGen, step_right, step_left]
  cases a <;> cases b <;>
    simp only [apex, projectRight, projectLeft, prefixMap, left, right, extend_gen,
      map_zero, add_zero] <;>
    ext i <;> simp only [Finsupp.add_apply] <;> grind

private theorem diag_prefix (v : α) (c : Chains (Face α)) :
    diag α (prefixMap v c) = left (vertex v) (prefixMap v c) + step v (diag α c) := by
  refine chainsInduction (P := fun x ↦ diag α (prefixMap v x) =
    left (vertex v) (prefixMap v x) + step v (diag α x)) c (by simp only [map_zero, add_zero])
    (fun a b ha hb ↦ by simp only [map_add, ha, hb]; ac_rfl) ?_
  intro s
  simp only [diag, prefixMap, extend_gen, diagGen, left]

private theorem diag_apex (v : α) (s : Face α) :
    diag α (apex v (gen s)) = left (vertex v) (apex v (gen s)) := by
  cases s <;> simp [diag, apex, diagGen, left]

private theorem add_eq_cancel {a b c : Chains I} (h : a + b = c) : a = c + b := by
  rw [← h]
  ext i
  simp only [Finsupp.add_apply]
  grind

/-- The higher diagonal identity on generators. -/
theorem delta_diagGen (s : Face α) : delta α (diagGen s) = diag α (boundaryGen s) := by
  induction s with
  | vertex v =>
    simp only [diagGen, delta_gen, boundaryGen, map_zero, zero_add]
    ext i
    simp only [Finsupp.add_apply, Finsupp.zero_apply]
    grind
  | cone v s ih =>
    have hc := add_eq_cancel (delta_step v (diagGen s))
    rw [ih, projectRight_diag, projectLeft_diag] at hc
    rw [diagGen, map_add, hc, boundaryGen, map_add, map_add, diag_prefix, diag_apex,
      delta_gen, boundaryGen, map_zero, zero_add]
    simp only [boundaryGen, left, right, prefixMap, map_add, extend_gen, diag]
    ext i
    simp only [Finsupp.add_apply]
    grind

/-- Dimension of a nonempty ordered simplex. -/
def dim : Face α → ℕ
  | vertex _ => 0
  | cone _ s => dim s + 1

/-- A nonempty face, with the inherited vertex order. -/
inductive Subface : Face α → Face α → Prop
  | first (v : α) : Subface (vertex v) (vertex v)
  | keep (v : α) {s t : Face α} : Subface s t → Subface (cone v s) (cone v t)
  | drop (v : α) {s t : Face α} : Subface s t → Subface s (cone v t)
  | apex (v : α) (t : Face α) : Subface (vertex v) (cone v t)

/-- Every simplex is its own face. -/
theorem Subface.refl (s : Face α) : Subface s s := by
  induction s with
  | vertex => exact .first _
  | cone v s ih => exact .keep v ih

/-- Taking faces cannot raise degree. -/
theorem Subface.dim_le {s t : Face α} (h : Subface s t) : dim s ≤ dim t := by
  induction h <;> simp_all [dim]; omega

/-- Support condition for a chain. -/
def Carried (P : I → Prop) (c : Chains I) : Prop := ∀ i, c i ≠ 0 → P i

/-- Every condition holds on the support of zero. -/
theorem carried_zero (P : I → Prop) : Carried P 0 := by simp only [Carried, Finsupp.coe_zero,
    Pi.zero_apply, ne_eq, not_true_eq_false, IsEmpty.forall_iff, implies_true]

/-- Verify the support condition on a generator. -/
theorem carried_gen {P : I → Prop} {s : I} (h : P s) : Carried P (gen s) := by
  classical
  intro i hi
  by_cases hsi : s = i
  · exact hsi ▸ h
  · simp only [gen, ne_eq, hsi, not_false_eq_true, Finsupp.single_eq_of_ne',
      not_true_eq_false] at hi

/-- A support condition is stable under addition. -/
theorem Carried.add {P : I → Prop} {a b : Chains I} (ha : Carried P a)
    (hb : Carried P b) : Carried P (a + b) := by
  intro i hi
  by_cases h : a i = 0
  · exact hb i (by simpa only [ne_eq, Finsupp.coe_add, Pi.add_apply, h, zero_add] using hi)
  exact ha i h

/-- Support condition under linear extension. -/
theorem Carried.map {P : I → Prop} {Q : J → Prop} {v : I → Chains J}
    {a : Chains I} (ha : Carried P a) (h : ∀ i, P i → Carried Q (v i)) :
    Carried Q (extend v a) := by
  intro j hj
  by_contra hn
  apply hj
  rw [extend, Finsupp.linearCombination_apply, Finsupp.sum_apply, Finsupp.sum]
  refine Finset.sum_eq_zero fun i hi ↦ ?_
  have h0 : v i j = 0 := by
    by_contra hne
    exact hn (h i (ha i (Finsupp.mem_support_iff.mp hi)) j hne)
  simp only [Finsupp.coe_smul, Pi.smul_apply, h0, smul_eq_mul, mul_zero]

/-- The two proper-face terms in each step never fall below the input dimension
and at least one factor is a proper face. -/
def Lower (s : Face α) (p : Face α × Face α) : Prop :=
  Subface p.1 s ∧ Subface p.2 s ∧ dim s ≤ dim p.1 + dim p.2 ∧
    (dim p.1 < dim s ∨ dim p.2 < dim s)

private theorem carried_step (v : α) {s : Face α} {d : Chains (Face α × Face α)}
    (hd : Carried (Lower s) d) : Carried (Lower (cone v s)) (step v d) := by
  refine Carried.map hd ?_
  rintro ⟨a, b⟩ ⟨ha, hb, h, hlt⟩
  refine Carried.add (carried_gen ?_) (carried_gen ?_)
  · refine ⟨.keep v ha, .drop v hb, ?_, Or.inr (Nat.lt_succ_of_le hb.dim_le)⟩
    simp only [dim] at *
    omega
  · refine ⟨.keep v hb, .keep v ha, ?_⟩
    simp only [dim] at *
    omega

/-- The highest-degree term occurs once. All other pairs consist of faces of the
input, at least one of them proper, of total degree at least that of the input. -/
theorem diagGen_decomposition (s : Face α) :
    ∃ d, diagGen s = gen (s, s) + d ∧ Carried (Lower s) d := by
  induction s with
  | vertex v => exact ⟨0, by simp only [diagGen, add_zero], carried_zero _⟩
  | cone v s ih =>
    obtain ⟨d, hd, h⟩ := ih
    refine ⟨gen (vertex v, cone v s) + gen (cone v s, s) + step v d, ?_,
      Carried.add (Carried.add (carried_gen ?_) (carried_gen ?_)) (carried_step v h)⟩
    · rw [diagGen, hd, map_add, step_gen]
      ac_rfl
    · refine ⟨.apex v s, .refl _, ?_⟩
      simp only [dim, zero_add, Std.le_refl, lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le,
          lt_self_iff_false, or_false, and_self]
    · refine ⟨.refl _, .drop v (.refl _), ?_⟩
      simp only [dim, le_add_iff_nonneg_right, zero_le, lt_self_iff_false, lt_add_iff_pos_right,
          Order.lt_one_iff, or_true, and_self]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_001

-- Source: TbeOp0049/Tate.lean
section _Consolidated_002

/-!
# A complex of cochains on pairs of simplices

Over the field of two elements the usual differential on the tensor product
anticommutes with the sum of the identity and the transposition. We use their sum
and keep track of upper bounds on the total degree of cochains.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate

/-- The coefficient field. -/
abbrev F := ZMod 2

/-- A mod-two chain complex given by homogeneous free generators. -/
structure Complex (I : Type) where
  /-- Dimension of each generator. -/
  deg : I → ℕ
  /-- Boundary of each generator. -/
  bd : I → (I →₀ F)
  /-- Boundaries lower degree by one. -/
  lower : ∀ i j, bd i j ≠ 0 → deg j + 1 = deg i
  /-- The second boundary vanishes. -/
  sq : ∀ i, Finsupp.linearCombination F bd (bd i) = 0

namespace Complex

variable {I : Type} (C : Complex I)

/-- A patch contains the boundaries of all its generators. -/
def Closed (s : Set I) : Prop := ∀ i ∈ s, ∀ j, C.bd i j ≠ 0 → j ∈ s

/-- Ordinary coboundary. -/
def d (f : I → F) (i : I) : F := Finsupp.linearCombination F f (C.bd i)

/-- Coboundary on pairs, with the additional transposition terms. -/
def delta (K : I → I → F) (i j : I) : F :=
  C.d (fun x ↦ K x j) i + C.d (K i) j + K i j + K j i

/-- Injectivity of the external square on bounded cohomology classes for finite
families of patches of the specified kind. -/
def Detects (Good : Set I → Prop) : Prop :=
  ∀ (Q : Finset (Set I)), (∀ s ∈ Q, Good s) →
    ∀ (f : I → F) (K : I → I → F) (q : ℕ), (∀ i, q < C.deg i → f i = 0) →
      (∀ s ∈ Q, ∀ i ∈ s, C.d f i = 0) →
      (∀ s ∈ Q, ∀ i ∈ s, ∀ j ∈ s, f i * f j = C.delta K i j) →
      ∃ t : I → F, ∀ s ∈ Q, ∀ i ∈ s, f i = C.d t i

/-- Every bounded cocycle on a family of squares is a square up to a coboundary,
with a uniform allowance for the increase in filtration. -/
def Splits (Q : Finset (Set I)) (b : ℕ) : Prop :=
  ∀ (Φ : I → I → F) (q : ℕ), (∀ i j, q < C.deg i + C.deg j → Φ i j = 0) →
    (∀ s ∈ Q, ∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0) →
    ∃ (f : I → F) (K : I → I → F),
      (∀ i, q + b < 2 * C.deg i → f i = 0) ∧
      (∀ i j, q + b < C.deg i + C.deg j → K i j = 0) ∧
      (∀ s ∈ Q, ∀ i ∈ s, C.d f i = 0) ∧
      (∀ s ∈ Q, ∀ i ∈ s, ∀ j ∈ s, Φ i j = f i * f j + C.delta K i j)

end Complex

end TopologyByExample.OpenProblems.Schauder.Tate

end
end _Consolidated_002

-- Source: TbeOp0049/Trace.lean
section _Consolidated_003

/-!
# Fixed points from controlled singular chains

We use a finite-rank trace on free modules with possibly infinite bases. For a
contractible space the contraction gives a recurrence for traces of chain maps.
The constant singular simplices contribute in cancelling pairs in positive degrees.
A sufficiently controlled chain map forces a diagonal entry for the induced action
of any self-map, hence a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set Function Convexity CategoryTheory AlgebraicTopology

variable {R : Type} [CommRing R]

section Trace

variable {I J K : Type}

/-- A common finite set of basis elements supports all outputs. -/
def FiniteOutput (A : (I →₀ R) →ₗ[R] (J →₀ R)) : Prop :=
  ∃ s : Finset J, ∀ x, (A x).support ⊆ s

/-- Matrix multiplication with an explicitly bounded summation domain. -/
private theorem coord_apply (A : (I →₀ R) →ₗ[R] (J →₀ R))
    (x : I →₀ R) {s : Finset I} (hs : x.support ⊆ s) (j : J) :
    A x j = ∑ i ∈ s, x i * A (Finsupp.single i 1) j := by
  have hx : x = ∑ i ∈ s, x i • Finsupp.single i (1 : R) := by
    simpa [Finsupp.smul_single] using (x.sum_single.symm.trans
      (x.sum_of_support_subset hs Finsupp.single (fun _ _ ↦ Finsupp.single_zero _)))
  conv_lhs => rw [hx]
  simp only [map_sum, map_smul, Finsupp.coe_finsetSum, Finset.sum_apply, Finsupp.smul_apply,
    smul_eq_mul]

/-- Postcomposition preserves finite output. -/
theorem FiniteOutput.post {A : (I →₀ R) →ₗ[R] (J →₀ R)} (ha : FiniteOutput A)
    (B : (J →₀ R) →ₗ[R] (K →₀ R)) : FiniteOutput (B.comp A) := by
  classical
  obtain ⟨s, hs⟩ := ha
  refine ⟨s.biUnion fun j ↦ (B (Finsupp.single j 1)).support, fun x k hk ↦ ?_⟩
  by_contra h
  apply Finsupp.mem_support_iff.mp hk
  rw [LinearMap.comp_apply, coord_apply B _ (hs x)]
  refine Finset.sum_eq_zero fun j hj ↦ mul_eq_zero_of_right _ ?_
  exact Finsupp.notMem_support_iff.mp (fun hk' ↦ h (Finset.mem_biUnion.mpr ⟨j, hj, hk'⟩))

/-- Precomposition preserves finite output. -/
theorem FiniteOutput.pre {A : (J →₀ R) →ₗ[R] (K →₀ R)} (ha : FiniteOutput A)
    (B : (I →₀ R) →ₗ[R] (J →₀ R)) : FiniteOutput (A.comp B) :=
  ha.imp fun _ hs x ↦ hs (B x)

/-- A sum of two maps with finite output has finite output. -/
theorem FiniteOutput.add {A B : (I →₀ R) →ₗ[R] (J →₀ R)}
    (ha : FiniteOutput A) (hb : FiniteOutput B) : FiniteOutput (A + B) := by
  classical
  obtain ⟨s, hs⟩ := ha
  obtain ⟨t, ht⟩ := hb
  exact ⟨s ∪ t, fun x ↦ Finsupp.support_add.trans (Finset.union_subset_union (hs x) (ht x))⟩

/-- The diagonal sum in the canonical basis, used for maps of finite output. -/
private def diagonalSum (A : (I →₀ R) →ₗ[R] (I →₀ R)) : R :=
  ∑ᶠ i, A (Finsupp.single i 1) i

private theorem diag_finite {A : (I →₀ R) →ₗ[R] (I →₀ R)} (ha : FiniteOutput A) :
    HasFiniteSupport (fun i ↦ A (Finsupp.single i 1) i) := by
  obtain ⟨s, hs⟩ := ha
  exact s.finite_toSet.subset fun _ hi ↦ hs _ (Finsupp.mem_support_iff.mpr hi)

private theorem diagonalSum_add {A B : (I →₀ R) →ₗ[R] (I →₀ R)} (ha : FiniteOutput A)
    (hb : FiniteOutput B) : diagonalSum (A + B) = diagonalSum A + diagonalSum B :=
  finsum_add_distrib (diag_finite ha) (diag_finite hb)

private theorem diagonalSum_comp {A : (I →₀ R) →ₗ[R] (J →₀ R)} (ha : FiniteOutput A)
    (B : (J →₀ R) →ₗ[R] (I →₀ R)) :
    diagonalSum (B.comp A) = diagonalSum (A.comp B) := by
  classical
  obtain ⟨s, hs⟩ := ha
  let t := s.biUnion fun j ↦ (B (Finsupp.single j 1)).support
  have ht (j : J) (hj : j ∈ s) : (B (Finsupp.single j 1)).support ⊆ t :=
    fun _ hk ↦ Finset.mem_biUnion.mpr ⟨j, hj, hk⟩
  have hleft : support (fun i ↦ B (A (Finsupp.single i 1)) i) ⊆ t := by
    apply support_subset_iff'.mpr
    intro i hi
    rw [coord_apply B _ (hs _)]
    refine Finset.sum_eq_zero fun j hj ↦ mul_eq_zero_of_right _ ?_
    exact Finsupp.notMem_support_iff.mp fun hk ↦ hi (ht j hj hk)
  have hright : support (fun j ↦ A (B (Finsupp.single j 1)) j) ⊆ s :=
    fun _ hj ↦ hs _ (Finsupp.mem_support_iff.mpr hj)
  unfold diagonalSum
  simp only [LinearMap.comp_apply]
  rw [finsum_eq_sum_of_support_subset _ hleft, finsum_eq_sum_of_support_subset _ hright]
  simp_rw [fun i ↦ coord_apply B _ (hs (Finsupp.single i 1)) i]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j hj ↦ ?_
  rw [coord_apply A _ (ht j hj)]
  exact Finset.sum_congr rfl fun _ _ ↦ mul_comm _ _

end Trace

section Chains

variable {X : Type} [TopologicalSpace X]

/-- The linear maps between successive degrees coming from a topological homotopy. -/
theorem concrete_homotopy (R : Type) [CommRing R] {Y : Type} [TopologicalSpace Y]
    {f g : C(X, Y)}
    (h : f.Homotopic g) :
    ∃ H : ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R Y (n + 1),
      concreteMapChain R f 0 =
        (concreteBoundary R Y 0).comp (H 0) + concreteMapChain R g 0 ∧
      ∀ n, concreteMapChain R f (n + 1) =
        (H n).comp (concreteBoundary R X n) +
          (concreteBoundary R Y (n + 1)).comp (H (n + 1)) + concreteMapChain R g (n + 1) := by
  obtain ⟨h⟩ := h
  let e := singularChainComplexIsoConcrete R X
  let e' := singularChainComplexIsoConcrete R Y
  have h' : Homotopy (concreteSingularChainMap R f) (concreteSingularChainMap R g) := by
    have K := TopCat.Homotopy.singularChainComplexFunctorObjMap
      (f := TopCat.ofHom f) (g := TopCat.ofHom g) h (ModuleCat.of R (ULift.{0} R))
    have L := (K.compRight e'.hom).compLeft e.inv
    dsimp only [e, e'] at L
    rw [singularChainComplexIsoConcrete_naturality, singularChainComplexIsoConcrete_naturality,
      Iso.inv_hom_id_assoc, Iso.inv_hom_id_assoc] at L
    exact L
  refine ⟨fun n ↦ (h'.hom n (n + 1)).hom, ?_, ?_⟩
  · have h0 := h'.comm 0
    rw [Homotopy.dNext_zero_chainComplex, zero_add, Homotopy.prevD_chainComplex,
      concreteSingularChainComplex_d_succ] at h0
    exact congrArg ModuleCat.Hom.hom h0
  · intro n
    have hn := h'.comm (n + 1)
    rw [Homotopy.dNext_succ_chainComplex, Homotopy.prevD_chainComplex,
      concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ] at hn
    exact congrArg ModuleCat.Hom.hom hn

/-- The constant simplex in degree `n`. -/
private def pt (x : X) (n : ℕ) : C(StdSimplex ℝ (Fin (n + 1)), X) :=
  ContinuousMap.const _ x

private theorem constant_range (x : X) (n : ℕ) (c : ConcreteChain R X n) :
    ∃ r, concreteMapChain R (ContinuousMap.const X x) n c = Finsupp.single (pt x n) r := by
  induction c using Finsupp.induction_linear with
  | zero => exact ⟨0, by simp only [map_zero, Finsupp.single_zero]⟩
  | add a b ha hb =>
    obtain ⟨u, hu⟩ := ha
    obtain ⟨v, hv⟩ := hb
    exact ⟨u + v, by rw [map_add, hu, hv, Finsupp.single_add]⟩
  | single s r =>
    exact ⟨r, by rw [concreteMapChain_single]; rfl⟩

private theorem boundary_constant (x : X) (n : ℕ) (r : R) :
    concreteBoundary R X (2 * n + 1) (Finsupp.single (pt x (2 * n + 2)) r) =
      Finsupp.single (pt x (2 * n + 1)) r := by
  rw [concreteBoundary_single]
  change (∑ i : Fin (2 * n + 3), (-1 : R) ^ i.val •
    Finsupp.single (pt x (2 * n + 1)) r) = _
  rw [← Finset.sum_smul, Fin.sum_neg_one_pow, ite_eq_right (by simp [Nat.even_iff]), one_smul]

/-- A degree-preserving endomorphism of the singular chains, vanishing in high degrees
and with finite output in the remaining degrees. The condition with the constant map
is preservation of the augmentation on zero-chains. -/
structure FiniteChainMap (R X : Type) [CommRing R] [TopologicalSpace X] where
  /-- Action on the chains in a given degree. -/
  map : ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R X n
  /-- The action commutes with the boundary. -/
  comm : ∀ n, (concreteBoundary R X n).comp (map (n + 1)) =
    (map n).comp (concreteBoundary R X n)
  /-- Each degree has a common finite supporting set. -/
  finite : ∀ n, FiniteOutput (map n)
  /-- Only finitely many degrees contribute. -/
  cutoff : ∃ N, ∀ n ≥ N, map n = 0
  /-- The sum of the coefficients of a zero-chain is preserved. -/
  aug : ∀ x : X, (concreteMapChain R (ContinuousMap.const X x) 0).comp (map 0) =
    concreteMapChain R (ContinuousMap.const X x) 0

namespace FiniteChainMap

variable (B : FiniteChainMap R X)

private theorem constant_trace (x : X) (n : ℕ) :
    diagonalSum ((concreteMapChain R (ContinuousMap.const X x) n).comp (B.map n)) =
      concreteMapChain R (ContinuousMap.const X x) n
        (B.map n (Finsupp.single (pt x n) 1)) (pt x n) := by
  unfold diagonalSum
  refine finsum_eq_single _ (pt x n) ?_
  intro s hs
  rw [LinearMap.comp_apply]
  obtain ⟨r, hr⟩ := constant_range x n (B.map n (Finsupp.single s 1))
  rw [hr, Finsupp.single_eq_of_ne hs]

/-- Adjacent positive odd and even dimensions of the constant chain map contribute
equal traces. -/
private theorem constant_trace_pair (x : X) (n : ℕ) :
    diagonalSum ((concreteMapChain R (ContinuousMap.const X x) (2 * n + 2)).comp
      (B.map (2 * n + 2))) =
    diagonalSum ((concreteMapChain R (ContinuousMap.const X x) (2 * n + 1)).comp
      (B.map (2 * n + 1))) := by
  let a := ContinuousMap.const X x
  let k := 2 * n + 1
  have h : (concreteBoundary R X k).comp
      ((concreteMapChain R a (k + 1)).comp (B.map (k + 1))) =
      ((concreteMapChain R a k).comp (B.map k)).comp (concreteBoundary R X k) := by
    rw [← LinearMap.comp_assoc, concreteBoundary_comp_mapChain, LinearMap.comp_assoc,
      B.comm, LinearMap.comp_assoc]
  have he := LinearMap.congr_fun h (Finsupp.single (pt x (k + 1)) 1)
  dsimp only [LinearMap.comp_apply, k, a] at he
  obtain ⟨r, hr⟩ := constant_range x (2 * n + 2)
    (B.map (2 * n + 2) (Finsupp.single (pt x (2 * n + 2)) 1))
  rw [hr, boundary_constant, boundary_constant] at he
  rw [B.constant_trace, B.constant_trace, hr, ← he,
    Finsupp.single_eq_same, Finsupp.single_eq_same]

/-- A finite-rank chain map preserving the augmentation has a nonzero diagonal entry
after pushforward by a nullhomotopic map. -/
theorem exists_nonzero_diagonal [Nontrivial R] {f : C(X, X)} (hf : f.Nullhomotopic) :
    ∃ (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), X)),
      concreteMapChain R f n (B.map n (Finsupp.single s 1)) s ≠ 0 := by
  obtain ⟨x, hx⟩ := hf
  obtain ⟨H, h0, hs⟩ := concrete_homotopy R hx
  by_contra! h
  have hzero (n : ℕ) : diagonalSum ((concreteMapChain R f n).comp (B.map n)) = 0 := by
    simp only [diagonalSum, LinearMap.coe_comp, Function.comp_apply, h, finsum_zero]
  let d := concreteBoundary R X
  let K := fun n ↦ (H n).comp (B.map n)
  let A := fun n ↦ (concreteMapChain R (ContinuousMap.const X x) n).comp (B.map n)
  let t := fun n ↦ diagonalSum ((d n).comp (K n))
  have hK (n : ℕ) : FiniteOutput (K n) := (B.finite n).post _
  have hA (n : ℕ) : FiniteOutput (A n) := (B.finite n).post _
  have ht : t 0 + 1 = 0 := by
    have he := hzero 0
    rw [h0, LinearMap.add_comp, LinearMap.comp_assoc] at he
    change diagonalSum ((d 0).comp (K 0) + A 0) = 0 at he
    rw [diagonalSum_add ((hK 0).post _) (hA 0)] at he
    have ha : diagonalSum (A 0) = 1 := by
      unfold A
      rw [B.constant_trace]
      have ha := LinearMap.congr_fun (B.aug x) (Finsupp.single (pt x 0) 1)
      rw [LinearMap.comp_apply, concreteMapChain_single] at ha
      rw [ha]
      exact Finsupp.single_eq_same
    rw [ha] at he
    exact he
  have hsucc (n : ℕ) : t n + t (n + 1) + diagonalSum (A (n + 1)) = 0 := by
    have he := hzero (n + 1)
    rw [hs, LinearMap.add_comp, LinearMap.add_comp, LinearMap.comp_assoc, B.comm] at he
    change diagonalSum ((K n).comp (d n) + (d (n + 1)).comp (K (n + 1)) + A (n + 1)) = 0 at he
    have hl := (hK n).pre (d n)
    have hr := (hK (n + 1)).post (d (n + 1))
    rw [diagonalSum_add (hl.add hr) (hA _), diagonalSum_add hl hr,
      ← diagonalSum_comp (hK n)] at he
    exact he
  have hpair (n : ℕ) : t (2 * n + 2) = t (2 * n) := by
    have he : diagonalSum (A (2 * n + 2)) = diagonalSum (A (2 * n + 1)) :=
      B.constant_trace_pair x n
    have h1 := hsucc (2 * n)
    have h2 := hsucc (2 * n + 1)
    rw [he, add_comm (t (2 * n + 1))] at h2
    exact add_right_cancel (add_right_cancel (h2.trans h1.symm))
  have heven (n : ℕ) : t (2 * n) = t 0 := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Nat.mul_succ, hpair, ih]
  obtain ⟨N, hN⟩ := B.cutoff
  have hempty : t (2 * N) = 0 := by
    simp only [diagonalSum, LinearMap.coe_comp, Function.comp_apply, hN (2 * N) (by omega),
        LinearMap.zero_apply, map_zero, Finsupp.coe_zero, Pi.zero_apply, finsum_zero, t, K]
  rw [← heven N, hempty, zero_add] at ht
  exact one_ne_zero ht

/-- A nonzero coefficient witnesses the return of an output simplex to the input
simplex under the continuous map. -/
theorem exists_return [Nontrivial R] {f : C(X, X)} (hf : f.Nullhomotopic) :
    ∃ (n : ℕ) (t : C(StdSimplex ℝ (Fin (n + 1)), X)),
      B.map n (Finsupp.single (f.comp t) 1) t ≠ 0 := by
  obtain ⟨n, s, hs⟩ := B.exists_nonzero_diagonal hf
  let c := B.map n (Finsupp.single s 1)
  rw [coord_apply (concreteMapChain R f n) c (Finset.Subset.refl _)] at hs
  obtain ⟨t, ht, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hs
  have hst : s = f.comp t := by
    by_contra h
    rw [concreteMapChain_single, Finsupp.single_eq_of_ne h, mul_zero] at hne
    exact hne rfl
  exact ⟨n, t, hst ▸ Finsupp.mem_support_iff.mp ht⟩

/-- An output simplex need only approach the input simplex at one common parameter. -/
def Controlled (W : Set (X × X)) : Prop :=
  ∀ n (s t : C(StdSimplex ℝ (Fin (n + 1)), X)),
    B.map n (Finsupp.single s 1) t ≠ 0 → ∃ u, (s u, t u) ∈ W

end FiniteChainMap

/-- The approximation property needed for the finite-rank trace argument. There is no
homotopy assumption on the approximating chain maps. -/
def ChainApproximation (R X : Type) [CommRing R] [TopologicalSpace X] : Prop :=
  ∀ W : Set (X × X), IsOpen W → diagonal X ⊆ W →
    ∃ B : FiniteChainMap R X, B.Controlled W

/-- For contractible Hausdorff spaces controlled finite chain maps force fixed points. -/
theorem fixedPoint_of_chainApproximation [T2Space X] [ContractibleSpace X] [Nontrivial R]
    (h : ChainApproximation R X) (f : X → X) (hf : Continuous f) : ∃ x, f x = x := by
  by_contra! hfree
  let W := {p : X × X | f p.2 ≠ p.1}
  have ho : IsOpen W := isOpen_ne_fun (hf.comp continuous_snd) continuous_fst
  have hw : diagonal X ⊆ W := fun p hp hfp ↦ hfree p.2 (hfp.trans (mem_diagonal_iff.mp hp))
  obtain ⟨B, hb⟩ := h W ho hw
  let F : C(X, X) := ⟨f, hf⟩
  have hn : F.Nullhomotopic := (id_nullhomotopic X).comp_left F
  obtain ⟨n, t, ht⟩ := B.exists_return hn
  obtain ⟨u, hu⟩ := hb n (F.comp t) t ht
  exact hu rfl

end Chains

end TopologyByExample.OpenProblems.Schauder

end
end _Consolidated_003

-- Source: TbeOp0049/Faces.lean
section _Consolidated_004

/-!
# Ordered tuples and naturality

We relate the higher diagonal on tuples to the ordinary indexed face operators.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face

variable {I J α β γ : Type}

/-- Pushforward of a chain under a map of generators. -/
def push (f : I → J) := extend fun i ↦ gen (f i)

@[simp]
theorem push_gen (f : I → J) (i : I) : push f (gen i) = gen (f i) := by simp only [push, extend_gen]

/-- Mapping all vertices. -/
def changeVerts (f : α → β) : Face α → Face β
  | vertex v => vertex (f v)
  | cone v s => cone (f v) (changeVerts f s)

/-- Indexed lists of vertices as faces. -/
def pack : (n : ℕ) → (Fin (n + 1) → α) → Face α
  | 0, f => vertex (f 0)
  | n + 1, f => cone (f 0) (pack n (f ∘ Fin.succ))

/-- The indexed list of vertices of a face. -/
def unpack : (s : Face α) → Fin (dim s + 1) → α
  | vertex v => fun _ ↦ v
  | cone v s => Fin.cons v (unpack s)

@[simp]
theorem pack_unpack (s : Face α) : pack (dim s) (unpack s) = s := by
  induction s with
  | vertex => rfl
  | cone v s ih =>
    change pack (dim s + 1) (Fin.cons v (unpack s)) = _
    rw [pack, Fin.cons_zero, show Fin.cons v (unpack s) ∘ Fin.succ = unpack s from by
      funext i; simp only [Function.comp_apply, Fin.cons_succ], ih]

@[simp]
theorem unpack_pack (n : ℕ) (f : Fin (n + 1) → α) :
    (⟨dim (pack n f), unpack (pack n f)⟩ : Σ m, Fin (m + 1) → α) = ⟨n, f⟩ := by
  induction n with
  | zero =>
    have : (fun _ : Fin 1 ↦ f 0) = f := funext fun i ↦ congrArg f (by omega)
    exact congrArg (Sigma.mk 0) this
  | succ n ih =>
    let L : (Σ m : ℕ, Fin (m + 1) → α) → (Σ m : ℕ, Fin (m + 1) → α) :=
      fun p ↦ ⟨p.1 + 1, Fin.cons (f 0) p.2⟩
    refine (congrArg L (ih (f ∘ Fin.succ))).trans ?_
    exact congrArg (Sigma.mk (n + 1)) (by
      funext i; refine Fin.cases ?_ ?_ i <;> simp)

@[simp]
theorem dim_pack (n : ℕ) (f : Fin (n + 1) → α) : dim (pack n f) = n :=
  congrArg Sigma.fst (unpack_pack n f)

@[simp]
theorem changeVerts_pack (f : α → β) (n : ℕ) (g : Fin (n + 1) → α) :
    changeVerts f (pack n g) = pack n (f ∘ g) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [pack, changeVerts, ih, Function.comp_apply]; rfl

/-- The ordinary boundary in indexed coordinates. -/
theorem boundaryGen_pack (n : ℕ) (f : Fin (n + 2) → α) :
    boundaryGen (pack (n + 1) f) = ∑ i, gen (pack n (f ∘ Fin.succAbove i)) := by
  induction n with
  | zero =>
    rw [Fin.sum_univ_two]
    simp only [pack, boundaryGen, map_zero, add_zero, apex, extend_gen]
    rfl
  | succ n ih =>
    rw [pack, boundaryGen, ih, map_sum]
    conv_rhs => rw [Fin.sum_univ_succ]
    have h : apex (f 0) (gen (pack (n + 1) (f ∘ Fin.succ))) = 0 := by
      rw [pack]
      simp only [apex, Function.comp_apply, Fin.succ_zero_eq_one, extend_gen]
    rw [h, add_zero, show (0 : Fin (n + 3)).succAbove = Fin.succ from by funext i; simp]
    congr 1
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    have he : (f ∘ Fin.succ) ∘ i.succAbove =
        (f ∘ i.succ.succAbove) ∘ Fin.succ := by
      funext j
      simp only [Function.comp_apply]
      congr 1
      simp only [Fin.succAbove]
      split_ifs <;> simp_all [Fin.lt_def]
      omega
    simp only [prefixMap, he, extend_gen, pack, Function.comp_apply, ne_eq, Fin.succ_ne_zero,
        not_false_eq_true, Fin.succAbove_ne_zero_zero]

/-- Agreement on the support suffices to compare images. -/
theorem agree {M : Type} [AddCommMonoid M] [Module (ZMod 2) M]
    {A B : Chains I →ₗ[ZMod 2] M} {c : Chains I}
    (h : ∀ i, c i ≠ 0 → A (gen i) = B (gen i)) : A c = B c := by
  have hc : c = ∑ i ∈ c.support, c i • gen i := by
    simpa only [gen, Finsupp.smul_single, smul_eq_mul, mul_one, Finsupp.sum] using c.sum_single.symm
  rw [hc, map_sum, map_sum]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  rw [map_smul, map_smul, h i (Finsupp.mem_support_iff.mp hi)]

/-- Evaluate a cochain on a mod-two chain. -/
abbrev form (f : I → ZMod 2) := Finsupp.linearCombination (ZMod 2) f

@[simp]
theorem form_gen (f : I → ZMod 2) (i : I) : form f (gen i) = f i := by simp only [form, gen,
    Finsupp.linearCombination_single, smul_eq_mul, one_mul]

/-- Specialization of support agreement to cochains. -/
theorem form_congr {f g : I → ZMod 2} {c : Chains I} (h : ∀ i, c i ≠ 0 → f i = g i) :
    form f c = form g c := by
  exact agree (fun i hi ↦ by simpa only [form_gen] using h i hi)

/-- Naturality of the higher diagonal. -/
theorem push_diagGen (f : α → β) (s : Face α) :
    push (Prod.map (changeVerts f) (changeVerts f)) (diagGen s) = diagGen (changeVerts f s) := by
  induction s with
  | vertex => simp only [diagGen, push_gen, Prod.map_apply, changeVerts]
  | cone v s ih =>
    let L := push (Prod.map (changeVerts f) (changeVerts f))
    have h (c : Chains (Face α × Face α)) : L (step v c) = step (f v) (L c) := by
      refine chainsInduction (P := fun x ↦ L (step v x) = step (f v) (L x)) c
        (by simp only [map_zero]) (fun a b ha hb ↦ by simp only [map_add, ha, hb]) ?_
      rintro ⟨a, b⟩
      simp only [step, extend_gen, map_add, push_gen, Prod.map_apply, changeVerts, L]
    rw [diagGen, changeVerts, diagGen, map_add, push_gen, h]
    simp only [Prod.map_apply, changeVerts, ih, L]

/-- A relabeling respects ordinary boundaries. -/
theorem push_boundaryGen (f : α → β) (s : Face α) :
    push (changeVerts f) (boundaryGen s) = boundaryGen (changeVerts f s) := by
  have h (n : ℕ) (g : Fin (n + 1) → α) :
      push (changeVerts f) (boundaryGen (pack n g)) = boundaryGen (changeVerts f (pack n g)) := by
    cases n with
    | zero => simp only [pack, Fin.isValue, boundaryGen, map_zero, changeVerts]
    | succ n => simp only [changeVerts_pack, boundaryGen_pack, map_sum, push_gen]; rfl
  simpa only [pack_unpack] using h (dim s) (unpack s)


end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_004

-- Source: TbeOp0049/TateBasic.lean
section _Consolidated_005

/-!
# The mod-two coboundary on pairs

Here are the square-zero and product identities for the sum of the usual
coboundary with the norm of the transposition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} (C : Complex I)


/-- Evaluation of a cochain on a chain. -/
abbrev ev (f : I → F) := Finsupp.linearCombination F f

theorem ev_add (f g : I → F) (x : I →₀ F) :
    ev (fun i ↦ f i + g i) x = ev f x + ev g x := by
  simp only [ev, Finsupp.linearCombination_apply, smul_add,
    Finsupp.sum_add]

theorem ev_congr {f g : I → F} {x : I →₀ F} (h : ∀ i, x i ≠ 0 → f i = g i) :
    ev f x = ev g x := by
  simp only [ev, Finsupp.linearCombination_apply]
  exact Finsupp.sum_congr fun i hi ↦ by rw [h i (Finsupp.mem_support_iff.mp hi)]

theorem ev_zero {f : I → F} {x : I →₀ F} (h : ∀ i, x i ≠ 0 → f i = 0) :
    ev f x = 0 :=
  (ev_congr (g := 0) h).trans (Finsupp.linearCombination_zero_apply F x)

theorem ev_mul (f : I → F) (a : F) (x : I →₀ F) :
    ev (fun i ↦ f i * a) x = ev f x * a := by
  simp only [ev, Finsupp.linearCombination_apply, smul_eq_mul, Finsupp.sum_mul, mul_assoc]

theorem mul_ev (a : F) (f : I → F) (x : I →₀ F) :
    ev (fun i ↦ a * f i) x = a * ev f x := by
  simp_rw [mul_comm a, ev_mul]

theorem ev_comm (K : I → I → F) (x y : I →₀ F) :
    ev (fun i ↦ ev (K i) y) x = ev (fun j ↦ ev (fun i ↦ K i j) x) y := by
  simp only [ev, Finsupp.linearCombination_apply, smul_eq_mul, Finsupp.mul_sum]
  rw [Finsupp.sum_comm]
  exact Finsupp.sum_congr fun j _ ↦ Finsupp.sum_congr fun i _ ↦ mul_left_comm _ _ _

theorem d_add (f g : I → F) (i : I) :
    C.d (fun x ↦ f x + g x) i = C.d f i + C.d g i :=
  ev_add f g _

theorem d_congr {f g : I → F} {i : I} (h : ∀ j, C.bd i j ≠ 0 → f j = g j) :
    C.d f i = C.d g i :=
  ev_congr h

theorem d_zero {f : I → F} {i : I} (h : ∀ j, C.bd i j ≠ 0 → f j = 0) :
    C.d f i = 0 :=
  ev_zero h

theorem d_d (f : I → F) (i : I) : C.d (C.d f) i = 0 := by
  unfold d
  rw [← Finsupp.linearCombination_linearCombination, C.sq, map_zero]

theorem delta_add (K L : I → I → F) (i j : I) :
    C.delta (fun x y ↦ K x y + L x y) i j = C.delta K i j + C.delta L i j := by
  simp only [delta, d_add]
  ac_rfl

theorem delta_mul (f g : I → F) (i j : I) :
    C.delta (fun x y ↦ f x * g y) i j =
      C.d f i * g j + f i * C.d g j + f i * g j + f j * g i := by
  unfold delta d
  rw [ev_mul, mul_ev]

open CharTwo in
theorem delta_primitive (t : I → F) (i j : I) :
    C.delta (fun x y ↦ t x * t y + C.d t x * t y) i j = C.d t i * C.d t j := by
  rw [C.delta_add (fun x y ↦ t x * t y) (fun x y ↦ C.d t x * t y),
    C.delta_mul, C.delta_mul, d_d, zero_mul, zero_add, mul_comm (t j) (t i),
    mul_comm (t i) (C.d t j)]
  simp only [add_comm, CharTwo.add_cancel_left, add_assoc, add_left_comm, CharTwo.add_self_eq_zero,
      zero_add]

theorem d_comm (K : I → I → F) (i j : I) :
    C.d (fun x ↦ C.d (K x) j) i = C.d (fun y ↦ C.d (fun x ↦ K x y) i) j :=
  ev_comm K _ _

open CharTwo in
theorem delta_delta (K : I → I → F) (i j : I) : C.delta (C.delta K) i j = 0 := by
  unfold delta
  simp only [d_add, d_d]
  rw [C.d_comm K i j]
  simp only [zero_add, add_comm, add_left_comm, CharTwo.add_self_eq_zero, add_assoc,
      CharTwo.add_cancel_left]

theorem delta_congr {K L : I → I → F} {s : Set I} (h : C.Closed s)
    (he : ∀ i ∈ s, ∀ j ∈ s, K i j = L i j) {i j : I} (hi : i ∈ s) (hj : j ∈ s) :
    C.delta K i j = C.delta L i j := by
  unfold delta
  rw [C.d_congr (g := fun x ↦ L x j) (fun x hx ↦ he x (h _ hi x hx) j hj),
    C.d_congr (f := K i) (g := L i) (fun x hx ↦ he i hi x (h _ hj x hx)),
    he i hi j hj, he j hj i hi]

end TopologyByExample.OpenProblems.Schauder.Tate.Complex

end
end _Consolidated_005

-- Source: TbeOp0049/Compression.lean
section _Consolidated_006

/-!
# From local to global finite chain maps

Label a singular simplex by the members of a finite cover which it meets. Each
face has a subset of the labels of its parent. At one stage of the construction,
apply a homotopy to the current image of each generator according to its labels.
The error in replacing the global correction by a single local correction is
carried by the faces with strictly fewer labels. This permits induction on the
number of labels. A final subdivision will only have to operate on a finite image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set Function Convexity

variable {R X : Type} [CommRing R] [TopologicalSpace X]

/-- Singular simplices in the basis of the concrete complex. -/
abbrev Sim (X : Type) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

/-- A family of linear maps of degree one. -/
abbrev Hom (R X : Type) [CommRing R] [TopologicalSpace X] :=
  ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1)

/-- Every simplex occurring in the chain satisfies the predicate. -/
def OnBasis {I : Type} (P : I → Prop) (c : I →₀ R) : Prop :=
  ∀ i ∈ c.support, P i

/-- All simplices of a chain are supported in the given set. -/
def Within (U : Set X) {n : ℕ} (c : ConcreteChain R X n) : Prop :=
  OnBasis (fun t : Sim X n ↦ range t ⊆ U) c

/-- The homotopy correction of the identity, with the boundary term vanishing at zero. -/
def corrected (H : Hom R X) : ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R X n
  | 0 => LinearMap.id + (concreteBoundary R X 0).comp (H 0)
  | n + 1 => LinearMap.id + (concreteBoundary R X (n + 1)).comp (H (n + 1)) +
      (H n).comp (concreteBoundary R X n)

/-- A local finite-rank approximation of the inclusion of `U` into `V`, by an explicit
homotopy on chains supported in `U`. The finite set of simplices bounds all degrees at once. -/
def Compresses (U V : Set X) (H : Hom R X) (S : Set (Σ n, Sim X n)) : Prop :=
  S.Finite ∧ ∀ n (c : ConcreteChain R X n), Within U c →
    Within V (H n c) ∧ OnBasis (fun s ↦ Sigma.mk n s ∈ S) (corrected H n c)

/-- Local chain compressions for nested open sets. -/
def LocalCompression (R X : Type) [CommRing R] [TopologicalSpace X] : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → closure U ⊆ V →
    ∃ (H : Hom R X) (S : Set (Σ n, Sim X n)), Compresses U V H S

namespace OnBasis

variable {I J : Type} {P : I → Prop} {a b : I →₀ R}

/-- Sums preserve a support condition. -/
theorem add (ha : OnBasis P a) (hb : OnBasis P b) : OnBasis P (a + b) := by
  classical
  intro i hi
  exact (Finset.mem_union.mp (Finsupp.support_add hi)).elim (ha i) (hb i)

/-- Differences preserve a support condition. -/
theorem sub (ha : OnBasis P a) (hb : OnBasis P b) : OnBasis P (a - b) := by
  classical
  intro i hi
  exact (Finset.mem_union.mp (Finsupp.support_sub hi)).elim (ha i) (hb i)

/-- Scaling preserves a support condition. -/
theorem smul (r : R) (ha : OnBasis P a) : OnBasis P (r • a) :=
  fun i hi ↦ ha i (Finsupp.support_smul hi)

/-- Finite sums preserve a support condition. -/
theorem sum {s : Finset J} {f : J → I →₀ R} (hf : ∀ j ∈ s, OnBasis P (f j)) :
    OnBasis P (∑ j ∈ s, f j) := by
  intro i hi
  have hne := Finsupp.mem_support_iff.mp hi
  rw [Finsupp.coe_finsetSum, Finset.sum_apply] at hne
  obtain ⟨j, hj, ht⟩ := Finset.exists_ne_zero_of_sum_ne_zero hne
  exact hf j hj i (Finsupp.mem_support_iff.mpr ht)

/-- Test a linear map on single basis vectors. -/
theorem apply_linear (T : (J →₀ R) →ₗ[R] (I →₀ R)) (c : J →₀ R)
    (h : ∀ j ∈ c.support, OnBasis P (T (Finsupp.single j 1))) : OnBasis P (T c) := by
  have he : c = ∑ j ∈ c.support, c j • Finsupp.single j (1 : R) := by
    simpa only [Finsupp.smul_single, smul_eq_mul, mul_one, Finsupp.sum] using c.sum_single.symm
  rw [he, map_sum]
  exact sum fun j hj ↦ by rw [map_smul]; exact (h j hj).smul _

end OnBasis

/-- A chain supported on a set has boundary supported there too. -/
theorem Within.boundary {U : Set X} {n : ℕ} {c : ConcreteChain R X (n + 1)}
    (hc : Within U c) : Within U (concreteBoundary R X n c) := by
  refine OnBasis.apply_linear _ _ fun s hs ↦ ?_
  rw [concreteBoundary_single]
  refine OnBasis.sum fun i _ ↦ OnBasis.smul _ ?_
  intro t ht
  have he : t = s.comp (stdFaceMap i) := Finset.mem_singleton.mp (Finsupp.support_single_subset ht)
  subst t
  rintro _ ⟨x, rfl⟩
  exact hc s hs ⟨stdFaceMap i x, rfl⟩

/-- The chain map identities before a finite image has been obtained. -/
private structure Endo (R X : Type) [CommRing R] [TopologicalSpace X] where
  T : ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R X n
  comm : ∀ n, (concreteBoundary R X n).comp (T (n + 1)) =
    (T n).comp (concreteBoundary R X n)
  aug : ∀ x : X, (concreteMapChain R (ContinuousMap.const X x) 0).comp (T 0) =
    concreteMapChain R (ContinuousMap.const X x) 0

private theorem aug_boundary (R : Type) [CommRing R] (x : X) :
    (concreteMapChain R (ContinuousMap.const X x) 0).comp (concreteBoundary R X 0) = 0 := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [Nat.reduceAdd, LinearMap.coe_comp, comp_apply, Finsupp.lsingle_apply,
      concreteBoundary_single, Finsupp.smul_single, smul_eq_mul, Fin.sum_univ_two, Fin.isValue,
      Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, one_mul, Nat.mod_succ, pow_one, neg_mul,
      Finsupp.single_neg, map_add, concreteMapChain_single, ContinuousMap.const_comp, map_neg,
      add_neg_cancel, LinearMap.zero_comp, LinearMap.zero_apply]

private def Endo.update (A : Endo R X) (K : Hom R X) : Endo R X where
  T n := A.T n + (corrected K n - LinearMap.id)
  comm n := by
    cases n <;>
      simp only [corrected, LinearMap.comp_add, LinearMap.comp_sub, LinearMap.add_comp,
        LinearMap.sub_comp, LinearMap.id_comp, LinearMap.comp_id, A.comm,
        ← LinearMap.comp_assoc, concreteBoundary_comp_concreteBoundary, LinearMap.zero_comp]
    · abel
    · simp only [LinearMap.comp_assoc, concreteBoundary_comp_concreteBoundary, LinearMap.comp_zero]
      abel
  aug x := by
    simp only [corrected, A.aug, LinearMap.comp_add, LinearMap.comp_sub, ← LinearMap.comp_assoc,
      aug_boundary, LinearMap.zero_comp]
    abel

section Labels

variable {ι : Type} [Fintype ι]

private def zone (U : ι → Set X) (I : Finset ι) : Set X := ⋃ i ∈ (I : Set ι), U i

omit [Fintype ι] [TopologicalSpace X] in
private theorem zone_mono {U : ι → Set X} {I J : Finset ι} (h : I ⊆ J) :
    zone U I ⊆ zone U J := by
  intro x hx
  obtain ⟨i, hi, hix⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨i, h hi, hix⟩

private def labels (U : ι → Set X) {n : ℕ} (s : Sim X n) : Finset ι := by
  classical
  exact Finset.univ.filter fun i ↦ ∃ u, s u ∈ U i

private theorem mem_labels {U : ι → Set X} {n : ℕ} {s : Sim X n} {i : ι} :
    i ∈ labels U s ↔ ∃ u, s u ∈ U i := by
  classical
  simp only [labels, Finset.mem_filter, Finset.mem_univ, true_and]

private theorem labels_face (U : ι → Set X) {n : ℕ} (s : Sim X (n + 1))
    (i : Fin (n + 2)) : labels U (s.comp (stdFaceMap i)) ⊆ labels U s := by
  intro j hj
  obtain ⟨u, hu⟩ := mem_labels.mp hj
  exact mem_labels.mpr ⟨stdFaceMap i u, hu⟩

/-- Apply the homotopy for the labels of each generator to its current image. -/
private def patch (U : ι → Set X) (A : Endo R X) (H : Finset ι → Hom R X) :
    Hom R X := fun n ↦ Finsupp.linearCombination R fun s : Sim X n ↦
      H (labels U s) n (A.T n (Finsupp.single s 1))

private theorem patch_single (U : ι → Set X) (A : Endo R X) (H : Finset ι → Hom R X)
    {n : ℕ} (s : Sim X n) :
    patch U A H n (Finsupp.single s 1) =
      H (labels U s) n (A.T n (Finsupp.single s 1)) := by
  simp only [patch, Finsupp.linearCombination_single, one_smul]

/-- The patched map differs from the local one by terms from proper faces. Terms whose
face has the full label set vanish. -/
private theorem patch_succ (U : ι → Set X) (A : Endo R X) (H : Finset ι → Hom R X)
    {n : ℕ} (s : Sim X (n + 1)) :
    (A.update (patch U A H)).T (n + 1) (Finsupp.single s 1) =
      corrected (H (labels U s)) (n + 1) (A.T (n + 1) (Finsupp.single s 1)) +
      ∑ i : Fin (n + 2), (-1 : R) ^ i.val •
        ((H (labels U (s.comp (stdFaceMap i))) n - H (labels U s) n)
          (A.T n (Finsupp.single (s.comp (stdFaceMap i)) 1))) := by
  have hc := LinearMap.congr_fun (A.comm n) (Finsupp.single s 1)
  simp only [LinearMap.comp_apply] at hc
  simp only [Endo.update, corrected, LinearMap.add_apply, LinearMap.sub_apply,
    LinearMap.id_apply, LinearMap.comp_apply, hc, concreteBoundary_single, map_sum,
    map_smul, patch_single, smul_sub, Finset.sum_sub_distrib]
  abel

private theorem patch_zero (U : ι → Set X) (A : Endo R X) (H : Finset ι → Hom R X)
    (s : Sim X 0) :
    (A.update (patch U A H)).T 0 (Finsupp.single s 1) =
      corrected (H (labels U s)) 0 (A.T 0 (Finsupp.single s 1)) := by
  simp only [Endo.update, corrected, LinearMap.add_apply, LinearMap.sub_apply,
    LinearMap.id_apply, LinearMap.comp_apply, patch_single]
  abel

private def expanded (H : Finset ι → Hom R X) (S : Set (Σ n, Sim X n)) :
    Set (Σ n, Sim X n) :=
  ⋃ I, ⋃ p ∈ S, Sigma.mk (p.1 + 1) ''
    (↑(H I p.1 (Finsupp.single p.2 1)).support : Set (Sim X (p.1 + 1)))

omit [Fintype ι] in
private theorem expanded_finite [Finite ι] (H : Finset ι → Hom R X) {S : Set (Σ n, Sim X n)}
    (hs : S.Finite) : (expanded H S).Finite :=
  finite_iUnion fun _ ↦ hs.biUnion fun _ _ ↦ Finite.image _ (Finset.finite_toSet _)

omit [Fintype ι] in
private theorem expanded_mem (H : Finset ι → Hom R X) (I : Finset ι) {n : ℕ}
    {S : Set (Σ n, Sim X n)} {c : ConcreteChain R X n}
    (hs : OnBasis (fun s ↦ Sigma.mk n s ∈ S) c) :
    OnBasis (fun t ↦ Sigma.mk (n + 1) t ∈ expanded H S) (H I n c) := by
  refine OnBasis.apply_linear _ _ fun s hsc t ht ↦ ?_
  exact mem_iUnion.mpr ⟨I, mem_iUnion₂.mpr ⟨⟨n, s⟩, hs s hsc, t, ht, rfl⟩⟩

private def Good (U V : ι → Set X) (A : Endo R X) (k : ℕ)
    (S : Set (Σ n, Sim X n)) : Prop :=
  ∀ n (s : Sim X n), OnBasis (fun t : Sim X n ↦
    range t ⊆ zone V (labels U s) ∧
      ((labels U s).card ≤ k → Sigma.mk n t ∈ S)) (A.T n (Finsupp.single s 1))

/-- One correction increases by one the number of labels for which the output is finite. -/
private theorem Good.update {U V W : ι → Set X} {A : Endo R X} {k : ℕ}
    {S : Set (Σ n, Sim X n)} (hA : Good U V A k S)
    (hsub : ∀ I : Finset ι, zone V I ⊆ zone W I)
    (H : Finset ι → Hom R X) (F : Finset ι → Set (Σ n, Sim X n))
    (hc : ∀ I, Compresses (zone V I) (zone W I) (H I) (F I)) :
    Good U W (A.update (patch U A H)) (k + 1) ((⋃ I, F I) ∪ expanded H S) := by
  have hinside (n : ℕ) (s : Sim X n) :
      Within (zone V (labels U s)) (A.T n (Finsupp.single s 1)) :=
    fun t ht ↦ (hA n s t ht).1
  have hmain (n : ℕ) (s : Sim X n) :
      OnBasis (fun t : Sim X n ↦ range t ⊆ zone W (labels U s) ∧
        ((labels U s).card ≤ k + 1 → Sigma.mk n t ∈ (⋃ I, F I) ∪ expanded H S))
          (corrected (H (labels U s)) n (A.T n (Finsupp.single s 1))) := by
    let I := labels U s
    let c := A.T n (Finsupp.single s 1)
    have hfin := ((hc I).2 n c (hinside n s)).2
    have h0 : Within (zone W I) c := fun t ht ↦ (hinside n s t ht).trans (hsub I)
    have h1 := (((hc I).2 n c (hinside n s)).1).boundary
    have hsup : Within (zone W I) (corrected (H I) n c) := by
      cases n with
      | zero => exact OnBasis.add h0 h1
      | succ n =>
        have h2 := ((hc I).2 n _ (Within.boundary (hinside (n + 1) s))).1
        exact OnBasis.add (OnBasis.add h0 h1) h2
    exact fun t ht ↦ ⟨hsup t ht, fun _ ↦ Or.inl (mem_iUnion.mpr ⟨I, hfin t ht⟩)⟩
  intro n s
  cases n with
  | zero => rw [patch_zero]; exact hmain _ _
  | succ n =>
    rw [patch_succ]
    refine OnBasis.add (hmain _ _) (OnBasis.sum fun i _ ↦ OnBasis.smul _ ?_)
    let t := s.comp (stdFaceMap i)
    let I := labels U s
    let J := labels U t
    let c := A.T n (Finsupp.single t 1)
    have hji : J ⊆ I := labels_face U s i
    by_cases he : J = I
    · change OnBasis _ ((H J n - H I n) c)
      rw [he, LinearMap.sub_apply, sub_self]
      exact fun _ h ↦ by simp only [Finsupp.support_zero, Finset.notMem_empty] at h
    have hstrict := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hji, he⟩)
    have hb (L : Finset ι) (hjl : J ⊆ L) (hli : L ⊆ I) :
        OnBasis (fun u : Sim X (n + 1) ↦ range u ⊆ zone W I ∧
          (I.card ≤ k + 1 → Sigma.mk (n + 1) u ∈ (⋃ I, F I) ∪ expanded H S))
          (H L n c) := by
      have hw : Within (zone V L) c := fun a ha ↦ (hinside n t a ha).trans (zone_mono hjl)
      intro u hu
      refine ⟨(((hc L).2 n c hw).1 u hu).trans (zone_mono hli), fun hk ↦ Or.inr ?_⟩
      exact expanded_mem H L (c := c)
        (fun a ha ↦ (hA n t a ha).2 (show J.card ≤ k by omega)) _ hu
    rw [LinearMap.sub_apply]
    exact (hb J Finset.Subset.rfl hji).sub (hb I hji Finset.Subset.rfl)

private theorem exists_good [NormalSpace X] (h : LocalCompression R X)
    (U : ι → Set X) (hu : ∀ x, ∃ i, x ∈ U i) (k : ℕ)
    (W : ι → Set X) (hw : ∀ i, IsOpen (W i)) (huw : ∀ i, closure (U i) ⊆ W i) :
    ∃ (A : Endo R X) (S : Set (Σ n, Sim X n)), S.Finite ∧ Good U W A k S := by
  induction k generalizing W with
  | zero =>
    let A : Endo R X := ⟨fun _ ↦ LinearMap.id, fun _ ↦ by simp, fun _ ↦ by simp⟩
    refine ⟨A, ∅, finite_empty, ?_⟩
    intro n s t ht
    have he : t = s := Finset.mem_singleton.mp (Finsupp.support_single_subset ht)
    subst t
    constructor
    · rintro y ⟨u, rfl⟩
      obtain ⟨i, hi⟩ := hu (s u)
      exact mem_iUnion₂.mpr ⟨i, mem_labels.mpr ⟨u, hi⟩, huw i (subset_closure hi)⟩
    · let u := StdSimplex.single (R := ℝ) (0 : Fin (n + 1))
      obtain ⟨i, hi⟩ := hu (s u)
      have hpos : 1 ≤ (labels U s).card := Finset.one_le_card.mpr ⟨i, mem_labels.mpr ⟨u, hi⟩⟩
      omega
  | succ k ih =>
    choose V hv huv hvw using fun i ↦
      normal_exists_closure_subset isClosed_closure (hw i) (huw i)
    obtain ⟨A, S, hs, ha⟩ := ih V hv huv
    have hinc (I : Finset ι) : closure (zone V I) ⊆ zone W I := by
      unfold zone
      rw [I.finite_toSet.closure_biUnion V]
      exact biUnion_mono Subset.rfl fun i _ ↦ hvw i
    choose H F hc using fun I ↦ h (zone V I) (zone W I)
      (isOpen_biUnion fun i _ ↦ hv i) (isOpen_biUnion fun i _ ↦ hw i) (hinc I)
    exact ⟨_, _, (finite_iUnion fun I ↦ (hc I).1).union (expanded_finite H hs),
      ha.update (fun I ↦ subset_closure.trans (hinc I)) H F hc⟩

/-- For a finite cover and an enlargement of each member, produce a finite chain map.
The image of an input simplex is supported on the union of the enlargements of the cover
sets it meets. -/
private theorem coarse [NormalSpace X] (h : LocalCompression R X)
    (U : ι → Set X) (hu : ∀ x, ∃ i, x ∈ U i)
    (W : ι → Set X) (hw : ∀ i, IsOpen (W i)) (huw : ∀ i, closure (U i) ⊆ W i) :
    ∃ B : FiniteChainMap R X, ∀ n (s : Sim X n),
      Within (zone W (labels U s)) (B.map n (Finsupp.single s 1)) := by
  obtain ⟨A, S, hs, ha⟩ := exists_good h U hu (Fintype.card ι) W hw huw
  have hall (n : ℕ) (c : ConcreteChain R X n) :
      OnBasis (fun t ↦ Sigma.mk n t ∈ S) (A.T n c) :=
    OnBasis.apply_linear _ _ fun s _ t ht ↦ (ha n s t ht).2 (Finset.card_le_univ _)
  have hf (n : ℕ) : FiniteOutput (A.T n) := by
    have hp : ((Sigma.mk n) ⁻¹' S).Finite := hs.preimage
      (fun _ _ _ _ he ↦ eq_of_heq (Sigma.mk.inj he).2)
    exact ⟨hp.toFinset, fun c t ht ↦ hp.mem_toFinset.mpr (hall n c t ht)⟩
  have hc : ∃ N, ∀ n ≥ N, A.T n = 0 := by
    obtain ⟨m, hm⟩ := (hs.image Sigma.fst).bddAbove
    refine ⟨m + 1, fun n hn ↦ LinearMap.ext fun c ↦ ?_⟩
    by_contra he
    obtain ⟨t, ht⟩ := Finset.ne_empty_iff_nonempty.mp
      (mt Finsupp.support_eq_empty.mp he)
    exact (not_le_of_gt hn) (hm (mem_image_of_mem _ (hall n c t ht)))
  exact ⟨⟨A.T, A.comm, hf, hc, A.aug⟩, fun n s t ht ↦ (ha n s t ht).1⟩

end Labels

section Subdivision

open Filter

/-- Postcompose the chain map with iterated barycentric subdivision. -/
private def subdivide (B : FiniteChainMap R X) (k : ℕ) : FiniteChainMap R X where
  map n := ((sdSingular R X n) ^ k).comp (B.map n)
  comm n := by
    rw [← LinearMap.comp_assoc, concreteBoundary_comp_sdSingular_pow,
      LinearMap.comp_assoc, B.comm, LinearMap.comp_assoc]
  finite n := (B.finite n).post _
  cutoff := by
    obtain ⟨N, hn⟩ := B.cutoff
    exact ⟨N, fun n h ↦ by rw [hn n h, LinearMap.comp_zero]⟩
  aug x := by simpa only [Nat.reduceAdd, sdSingular_zero, Module.End.id_pow,
      LinearMap.id_comp] using B.aug x

/-- A single subdivision order works for the whole finite image. -/
private theorem eventually_small (B : FiniteChainMap R X) {U V : Set X} (hu : IsOpen U)
    (hv : IsOpen V) (hc : U ∪ V = univ) :
    ∀ᶠ k in atTop, ∀ n (c : ConcreteChain R X n),
      OnBasis (IsSmallSimplex U V) ((subdivide B k).map n c) := by
  have hdeg (n : ℕ) : ∀ᶠ k in atTop, ∀ c : ConcreteChain R X n,
      OnBasis (IsSmallSimplex U V) ((subdivide B k).map n c) := by
    obtain ⟨s, hs⟩ := B.finite n
    have hall : ∀ᶠ k in atTop, ∀ t ∈ s,
        OnBasis (IsSmallSimplex U V)
          (((sdSingular R X n) ^ k) (Finsupp.single t 1)) := by
      refine (eventually_all_finset s).mpr fun t _ ↦ ?_
      obtain ⟨m, hm⟩ := exists_sdSingular_pow_small_single R hu hv hc t
      filter_upwards [eventually_ge_atTop m] with k hk
      obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hk
      rw [Nat.add_comm m r, pow_add, Module.End.mul_eq_comp, LinearMap.comp_apply]
      exact sdSingular_pow_preserves_small R _ hm
    filter_upwards [hall] with k hk
    exact fun c ↦ OnBasis.apply_linear _ (B.map n c) fun t ht ↦ hk t (hs c ht)
  obtain ⟨N, hn⟩ := B.cutoff
  have h := (eventually_all_finset (Finset.range N)).mpr fun n _ ↦ hdeg n
  filter_upwards [h] with k hk
  intro n c
  by_cases hlt : n < N
  · exact hk n (Finset.mem_range.mpr hlt) c
  · simp only [OnBasis, subdivide, hn n (le_of_not_gt hlt), LinearMap.comp_zero,
      LinearMap.zero_apply, Finsupp.support_zero, Finset.notMem_empty, IsEmpty.forall_iff,
      implies_true]

/-- On a compact Hausdorff space, local chain compressions give global finite-output
chain maps controlled by any open neighborhood of the diagonal. -/
theorem chainApproximation_of_localCompression [CompactSpace X] [T2Space X]
    (h : LocalCompression R X) : ChainApproximation R X := by
  intro D ho hd
  have hs (x : X) : ∃ U V W : Set X, x ∈ U ∧ IsOpen U ∧ IsOpen V ∧ IsOpen W ∧
      closure U ⊆ V ∧ closure V ⊆ W ∧ W ×ˢ W ⊆ D := by
    obtain ⟨A, B, ha, hb, hx, hy, hab⟩ := isOpen_prod_iff.mp ho x x (hd rfl)
    have hi := ha.inter hb
    obtain ⟨V, hv, hvx, hv'⟩ :=
      normal_exists_closure_subset isClosed_singleton hi (singleton_subset_iff.mpr ⟨hx, hy⟩)
    obtain ⟨U, hu, hux, hu'⟩ :=
      normal_exists_closure_subset isClosed_singleton hv hvx
    exact ⟨U, V, A ∩ B, hux rfl, hu, hv, hi, hu', hv', fun _ h ↦ hab ⟨h.1.1, h.2.2⟩⟩
  choose U V W hx hu hv hw huv hvw hD using hs
  obtain ⟨I, hi⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have hcover (x : X) : ∃ i : I, x ∈ U i := by
    obtain ⟨i, hii, hui⟩ := mem_iUnion₂.mp (hi (mem_univ x))
    exact ⟨⟨i, hii⟩, hui⟩
  obtain ⟨B, hb⟩ := coarse h (fun i : I ↦ U i) hcover
    (fun i : I ↦ V i) (fun i ↦ hv i) (fun i ↦ huv i)
  have hboth (i : I) : W i ∪ (closure (V i))ᶜ = univ := by
    rw [eq_univ_iff_forall]
    exact fun x ↦ or_iff_not_imp_right.mpr fun h' ↦ hvw i (not_not.mp h')
  obtain ⟨k, hk⟩ := (eventually_all.mpr fun i : I ↦ eventually_small B
    (hw i) isClosed_closure.isOpen_compl (hboth i)).exists
  refine ⟨subdivide B k, ?_⟩
  intro n s t ht
  let Z := zone (fun i : I ↦ V i) (labels (fun i : I ↦ U i) s)
  have ht' := Finsupp.mem_support_iff.mpr ht
  have hsub : range t ⊆ Z :=
    (sdSingular_pow_preserves_small R (U := Z) (V := Z) k
      (fun a ha ↦ Or.inl (hb n s a ha)) t ht').elim id id
  let u := StdSimplex.single (R := ℝ) (0 : Fin (n + 1))
  obtain ⟨i, hil, hiv⟩ := mem_iUnion₂.mp (hsub (mem_range_self u))
  obtain ⟨v, hsv⟩ := mem_labels.mp hil
  have htw : range t ⊆ W i := (hk i n (Finsupp.single s 1) t ht').resolve_right
    fun hc ↦ hc (mem_range_self u) (subset_closure hiv)
  exact ⟨v, hD i ⟨hvw i (subset_closure (huv i (subset_closure hsv))), htw (mem_range_self v)⟩⟩

end Subdivision

end TopologyByExample.OpenProblems.Schauder

end
end _Consolidated_006

-- Source: TbeOp0049/Gluing.lean
section _Consolidated_007

/-!
# Gluing bounded representatives on finitely many squares

First match the ordinary cocycles across an overlap, using detection to produce
a primitive. Then split the difference of the two primitives on the overlap.
Adjust the cocycle on one side by a coboundary that vanishes on the overlap,
so the primitives themselves can be glued as well.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} (C : Complex I)

/-- A representative by an ordinary cocycle and a primitive on a family of squares. -/
structure Fits (Q : Finset (Set I)) (r : ℕ) (Φ : I → I → F) (f : I → F)
    (K : I → I → F) : Prop where
  /-- Twice the degree of the cocycle is bounded. -/
  f_bound : ∀ i, r < 2 * C.deg i → f i = 0
  /-- The total degree of the primitive is bounded. -/
  k_bound : ∀ i j, r < C.deg i + C.deg j → K i j = 0
  /-- The cocycle condition holds on each patch. -/
  cycle : ∀ s ∈ Q, ∀ i ∈ s, C.d f i = 0
  /-- The difference from the external square is the prescribed coboundary. -/
  eq : ∀ s ∈ Q, ∀ i ∈ s, ∀ j ∈ s, Φ i j = f i * f j + C.delta K i j

variable {C} {Q R : Finset (Set I)} {r u : ℕ} {Φ K L : I → I → F} {f g : I → F}

/-- Increase the degree allowance for a representative. -/
theorem Fits.mono (h : C.Fits Q r Φ f K) (hr : r ≤ u) : C.Fits Q u Φ f K :=
  ⟨fun i hi ↦ h.f_bound i (hr.trans_lt hi), fun i j hij ↦ h.k_bound i j (hr.trans_lt hij),
    h.cycle, h.eq⟩

/-- A coboundary adjustment of the representative. -/
def adjust (C : Complex I) (f t : I → F) (K : I → I → F) (i j : I) :=
  K i j + (t i * t j + C.d t i * t j) + f i * C.d t j

/-- The ordinary correction and its derivative fit within the given bound. -/
theorem Fits.adjust (h : C.Fits Q r Φ f K) (t : I → F)
    (ht : ∀ i, r < 2 * (C.deg i + 1) → t i = 0) :
    C.Fits Q r Φ (fun i ↦ f i + C.d t i) (C.adjust f t K) := by
  have hd (i : I) (hi : r < 2 * C.deg i) : C.d t i = 0 :=
    C.d_zero fun j hj ↦ ht j (by rw [C.lower i j hj]; exact hi)
  constructor
  · intro i hi
    rw [h.f_bound i hi, hd i hi, zero_add]
  · intro i j hij
    rw [Complex.adjust, h.k_bound i j hij]
    by_cases hi : r < 2 * C.deg i
    · rw [h.f_bound i hi, hd i hi, ht i (by omega)]
      simp only [zero_mul, add_zero]
    rw [ht j (by omega), hd j (by omega)]
    simp only [mul_zero, add_zero]
  · intro s hs i hi
    rw [C.d_add, C.d_d, add_zero, h.cycle s hs i hi]
  · intro s hs i hi j hj
    unfold Complex.adjust
    let T := fun i j ↦ t i * t j + C.d t i * t j
    rw [C.delta_add (fun x y ↦ K x y + T x y) (fun x y ↦ f x * C.d t y),
      C.delta_add K T, C.delta_mul, C.d_d, h.cycle s hs i hi, h.eq s hs i hi j hj]
    unfold T
    rw [C.delta_primitive]
    grind

/-- Changing a primitive by a coboundary preserves its defining equation. -/
theorem Fits.perturb (h : C.Fits Q r Φ f K) (L : I → I → F)
    (hL : ∀ i j, r < C.deg i + C.deg j + 1 → L i j = 0) :
    C.Fits Q r Φ f (fun i j ↦ K i j + C.delta L i j) := by
  refine ⟨h.f_bound, ?_, h.cycle, ?_⟩
  · intro i j hij
    have h₁ : C.d (fun x ↦ L x j) i = 0 :=
      C.d_zero fun x hx ↦ hL x j (by have := C.lower i x hx; omega)
    have h₂ : C.d (L i) j = 0 :=
      C.d_zero fun y hy ↦ hL i y (by have := C.lower j y hy; omega)
    rw [h.k_bound i j hij, delta, h₁, h₂, hL i j (by omega), hL j i (by omega)]
    simp only [add_zero]
  · intro s hs i hi j hj
    rw [C.delta_add, C.delta_delta, add_zero, h.eq s hs i hi j hj]

/-- On a common family, two ordinary representatives differ by a coboundary. -/
theorem Fits.match_cocycles (h : C.Fits Q r Φ f K) (h' : C.Fits R r Φ g L)
    {Good : Set I → Prop} (hinj : C.Detects Good)
    (P : Finset (Set I)) (hP : ∀ s ∈ P, Good s)
    (hsub : ∀ s ∈ P, ∃ a ∈ Q, ∃ b ∈ R, s ⊆ a ∩ b) :
    ∃ f' K', C.Fits Q r Φ f' K' ∧ ∀ s ∈ P, ∀ i ∈ s, f' i = g i := by
  let M := fun i j ↦ (K i j + L i j) + f i * g j
  have hd (s) (hs : s ∈ P) (i) (hi : i ∈ s) : C.d (fun x ↦ f x + g x) i = 0 := by
    obtain ⟨a, ha, b, hb, hs'⟩ := hsub s hs
    rw [C.d_add, h.cycle a ha i (hs' hi).1, h'.cycle b hb i (hs' hi).2, zero_add]
  have he (s) (hs : s ∈ P) (i) (hi : i ∈ s) (j) (hj : j ∈ s) :
      (f i + g i) * (f j + g j) = C.delta M i j := by
    obtain ⟨a, ha, b, hb, hs'⟩ := hsub s hs
    have ha' := h.eq a ha i (hs' hi).1 j (hs' hj).1
    have hb' := h'.eq b hb i (hs' hi).2 j (hs' hj).2
    unfold M
    rw [C.delta_add (fun x y ↦ K x y + L x y) (fun x y ↦ f x * g y),
      C.delta_add K L, C.delta_mul, h.cycle a ha i (hs' hi).1, h'.cycle b hb j (hs' hj).2]
    grind
  have hz (i) (hi : r < 2 * C.deg i) : f i + g i = 0 := by
    rw [h.f_bound i hi, h'.f_bound i hi, zero_add]
  obtain ⟨t, ht⟩ := hinj P hP (fun i ↦ f i + g i) M r (fun i hi ↦ hz i (by omega)) hd he
  let t' := fun i ↦ if 2 * (C.deg i + 1) ≤ r then t i else 0
  have ht' (i) (hi : r < 2 * (C.deg i + 1)) : t' i = 0 := ite_eq_right hi.not_ge
  refine ⟨_, _, h.adjust t' ht', ?_⟩
  intro s hs i hi
  by_cases hri : r < 2 * C.deg i
  · have hh : C.d t' i = 0 :=
      C.d_zero fun j hj ↦ ht' j (by rw [C.lower i j hj]; exact hri)
    rw [h.f_bound i hri, h'.f_bound i hri, hh, zero_add]
  have hh : C.d t' i = C.d t i :=
    C.d_congr fun j hj ↦ ite_eq_left (by rw [C.lower i j hj]; omega)
  rw [hh, ← ht s hs i hi, ← add_assoc, CharTwo.add_self_eq_zero, zero_add]

/-- Split the difference of the primitives on the common family, then correct
the first representative to agree there with the second one. -/
theorem Fits.match_primitives (h : C.Fits Q r Φ f K) (h' : C.Fits R r Φ g L)
    {P : Finset (Set I)} (hsplit : C.Splits P u)
    (hsub : ∀ s ∈ P, ∃ a ∈ Q, ∃ b ∈ R, s ⊆ a ∩ b)
    (he : ∀ s ∈ P, ∀ i ∈ s, f i = g i) :
    ∃ f' K', C.Fits Q (r + u + 2) Φ f' K' ∧
      (∀ s ∈ P, ∀ i ∈ s, f' i = g i) ∧
      (∀ s ∈ P, ∀ i ∈ s, ∀ j ∈ s, K' i j = L i j) := by
  have hd (s) (hs : s ∈ P) (i) (hi : i ∈ s) (j) (hj : j ∈ s) :
      C.delta (fun x y ↦ K x y + L x y) i j = 0 := by
    obtain ⟨a, ha, b, hb, hs'⟩ := hsub s hs
    have ha' := h.eq a ha i (hs' hi).1 j (hs' hj).1
    have hb' := h'.eq b hb i (hs' hi).2 j (hs' hj).2
    rw [he s hs i hi, he s hs j hj] at ha'
    rw [C.delta_add]
    grind
  obtain ⟨t, M, ht, hM, hz, hK⟩ := hsplit (fun x y ↦ K x y + L x y) r
    (fun i j hij ↦ by rw [h.k_bound i j hij, h'.k_bound i j hij, zero_add]) hd
  have ha := (h.mono (show r ≤ r + u + 2 from by omega)).adjust t
    (fun i hi ↦ ht i (by omega))
  refine ⟨_, _, ha.perturb M (fun i j hij ↦ hM i j (by omega)), ?_, ?_⟩
  · intro s hs i hi
    rw [he s hs i hi, hz s hs i hi, add_zero]
  · intro s hs i hi j hj
    rw [Complex.adjust, hz s hs i hi, hz s hs j hj, zero_mul, mul_zero, add_zero, add_zero]
    have hh := hK s hs i hi j hj
    grind

end TopologyByExample.OpenProblems.Schauder.Tate.Complex

end
end _Consolidated_007

-- Source: TbeOp0049/TateRetract.lean
section _Consolidated_008

/-!
# A homogeneous partial inverse to the boundary

Split the linear boundary on a patch, then retain only the degree-one part of
the splitting. This works even when the chain groups have infinite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} (C : Complex I)


/-- A transformation taking generators to finitely supported chains. -/
abbrev Op (I : Type) := I → I →₀ F

/-- Linear extension of the transformation. -/
abbrev lin (a : Op I) := Finsupp.linearCombination F a

/-- A generator as a chain. -/
abbrev e (i : I) : I →₀ F := Finsupp.single i 1

theorem lin_coord (a : Op I) (x : I →₀ F) (j : I) :
    lin a x j = ev (fun i ↦ a i j) x := by
  simp only [lin, ev, Finsupp.linearCombination_apply, Finsupp.sum_apply, Finsupp.smul_apply]

theorem lin_support {a : Op I} {x : I →₀ F} {j : I} (h : lin a x j ≠ 0) :
    ∃ i, x i ≠ 0 ∧ a i j ≠ 0 := by
  by_contra! hn
  exact h ((lin_coord a x j).trans (ev_zero hn))

theorem lin_e (a : Op I) (i : I) : lin a (e i) = a i := by
  simp only [lin, e, Finsupp.linearCombination_single, one_smul]

private theorem split_linear (D : (I →₀ F) →ₗ[F] (I →₀ F)) :
    ∃ H : (I →₀ F) →ₗ[F] (I →₀ F), ∀ x, D (H (D x)) = D x := by
  let : Module.Free F D.range := Module.Free.of_basis (Module.Basis.ofVectorSpace F D.range)
  obtain ⟨g, hg⟩ := D.rangeRestrict.exists_rightInverse_of_surjective D.range_rangeRestrict
  obtain ⟨H, hH⟩ := g.exists_extend
  refine ⟨H, fun x ↦ ?_⟩
  have hx : H (D x) = g (D.rangeRestrict x) := LinearMap.congr_fun hH (D.rangeRestrict x)
  rw [hx]
  exact congrArg Subtype.val (LinearMap.congr_fun hg (D.rangeRestrict x))

private theorem exists_raw (s : Set I) :
    ∃ a : Op I, ∀ i ∈ s, lin (s.indicator C.bd) (lin a (C.bd i)) = C.bd i := by
  let D := lin (s.indicator C.bd)
  obtain ⟨H, hH⟩ := split_linear D
  have hlin : lin (fun i ↦ H (e i)) = H := by
    ext i
    simp only [lin, e, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        Finsupp.linearCombination_single, one_smul]
  refine ⟨fun i ↦ H (e i), fun i hi ↦ ?_⟩
  rw [hlin]
  simpa only [D, lin_e, Set.indicator_of_mem hi] using hH (e i)

/-- A partial inverse to the boundary, homogeneous of degree one. -/
structure Lift (s : Set I) where
  /-- Chain chosen for each generator. -/
  h : Op I
  /-- The choice respects the patch and raises degree. -/
  higher : ∀ i j, h i j ≠ 0 → j ∈ s ∧ C.deg j = C.deg i + 1
  /-- Boundaries lift. -/
  lift : ∀ i ∈ s, lin C.bd (lin h (C.bd i)) = C.bd i

theorem exists_lift (s : Set I) : Nonempty (C.Lift s) := by
  classical
  obtain ⟨a, ha⟩ := C.exists_raw s
  let h : Op I := fun i ↦ (a i).filter fun j ↦ j ∈ s ∧ C.deg j = C.deg i + 1
  have hh (i j : I) (hj : h i j ≠ 0) : j ∈ s ∧ C.deg j = C.deg i + 1 := by
    by_contra hn
    exact hj (Finsupp.filter_apply_neg _ _ hn)
  refine ⟨⟨h, hh, fun i hi ↦ ?_⟩⟩
  ext j
  by_cases hj : C.deg j + 1 = C.deg i
  · have he : lin C.bd (lin h (C.bd i)) j = lin (s.indicator C.bd) (lin a (C.bd i)) j := by
      rw [Finsupp.linearCombination_linearCombination, Finsupp.linearCombination_linearCombination,
        lin_coord, lin_coord]
      apply ev_congr
      intro l hl
      rw [lin_coord, lin_coord]
      simp only [ev, Finsupp.linearCombination_apply, Finsupp.sum]
      have hl' := C.lower i l hl
      let p := fun k ↦ k ∈ s ∧ C.deg k = C.deg l + 1
      change ∑ k ∈ (Finsupp.filter p (a l)).support, _ = _
      rw [Finsupp.support_filter, Finset.sum_filter]
      refine Finset.sum_congr rfl fun k _ ↦ ?_
      by_cases hk : k ∈ s
      · rw [Set.indicator_of_mem hk]
        by_cases hkj : C.bd k j = 0
        · simp only [hkj, smul_eq_mul, mul_zero, ite_self]
        have hp : p k := ⟨hk, (C.lower k j hkj).symm.trans (hj.trans hl'.symm)⟩
        rw [ite_eq_left hp]
        exact congrArg (fun c ↦ c • C.bd k j) (Finsupp.filter_apply_pos p _ hp)
      · have hn : ¬p k := fun hmem ↦ hk hmem.1
        rw [ite_eq_right hn, Set.indicator_of_notMem hk]
        simp only [Finsupp.coe_zero, Pi.zero_apply, smul_eq_mul, mul_zero]
    rw [he, ha i hi]
  · have hz : C.bd i j = 0 := by by_contra hne; exact hj (C.lower i j hne)
    rw [hz]
    by_contra hn
    obtain ⟨k, hk, hkj⟩ := lin_support hn
    obtain ⟨l, hl, hlk⟩ := lin_support hk
    exact hj ((C.lower k j hkj).trans ((hh l k hlk).2.trans (C.lower i l hl)))

end TopologyByExample.OpenProblems.Schauder.Tate.Complex

end
end _Consolidated_008

-- Source: TbeOp0049/Local.lean
section _Consolidated_009

/-!
# Compressing chains using finite rank on local homology

Over a field, choose linear lifts of boundaries, projecting all chains to cycles up
to chain homotopy. A second linear selection replaces each cycle by a homologous
one in a fixed finite span. Both choices are made separately for each degree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set

variable {R X : Type} [Field R] [TopologicalSpace X]

/-- A concrete singular cycle, using ordinary homology in degree zero. -/
def Cycle : {n : ℕ} → ConcreteChain R X n → Prop
  | 0, _ => True
  | n + 1, c => concreteBoundary R X n c = 0

/-- Finite total rank of homology images, expressed by representatives on finitely many
simplices. Every cycle in `U` is homologous in `V` to one supported on this fixed set. -/
def LocalFiniteRank (R X : Type) [Field R] [TopologicalSpace X] : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → closure U ⊆ V →
    ∃ S : Set (Σ n, Sim X n), S.Finite ∧ ∀ n (c : ConcreteChain R X n),
      Within U c → Cycle c → ∃ b : ConcreteChain R X (n + 1), Within V b ∧
        OnBasis (fun s ↦ Sigma.mk n s ∈ S) (c + concreteBoundary R X n b)

/-- A linear relation over a field admits a linear selection on its whole domain.
Extend the selection linearly to the ambient vector space. -/
private theorem select_linear {E F : Type} [AddCommGroup E] [Module R E]
    [AddCommGroup F] [Module R F] (P : E → F → Prop) (h0 : P 0 0)
    (ha : ∀ x y z w, P x y → P z w → P (x + z) (y + w))
    (hm : ∀ (r : R) x y, P x y → P (r • x) (r • y)) :
    ∃ a : E →ₗ[R] F, ∀ x, (∃ y, P x y) → P x (a x) := by
  let L : Submodule R (E × F) :=
    { carrier := {z | P z.1 z.2}
      zero_mem' := h0
      add_mem' := fun h h' ↦ ha _ _ _ _ h h'
      smul_mem' := fun r _ h ↦ hm r _ _ h }
  let p := (LinearMap.fst R E F).domRestrict L
  obtain ⟨g, hg⟩ := p.rangeRestrict.exists_rightInverse_of_surjective p.range_rangeRestrict
  obtain ⟨a, he⟩ := (((LinearMap.snd R E F).domRestrict L).comp g).exists_extend
  refine ⟨a, fun x ⟨y, hxy⟩ ↦ ?_⟩
  let u : p.range := ⟨x, LinearMap.mem_range.mpr ⟨⟨(x, y), hxy⟩, rfl⟩⟩
  have hx : (g u).val.1 = x := congrArg Subtype.val (LinearMap.congr_fun hg u)
  have hy : a x = (g u).val.2 := LinearMap.congr_fun he u
  rw [hy, ← hx]
  exact (g u).property

/-- Lift negatives of all boundaries in `U` linearly. -/
private theorem exists_lift (R : Type) [Field R] (U : Set X) :
    ∃ Q : Hom R X, (∀ n c, Within U (Q n c)) ∧
      ∀ n (c : ConcreteChain R X (n + 1)), Within U c →
        concreteBoundary R X n (Q n (concreteBoundary R X n c)) = -concreteBoundary R X n c := by
  have h (n : ℕ) :
      ∃ q : ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1),
        (∀ c, Within U (q c)) ∧ ∀ c, Within U c →
          concreteBoundary R X n (q (concreteBoundary R X n c)) = -concreteBoundary R X n c := by
    let L : Submodule R (ConcreteChain R X (n + 1)) :=
      { carrier := {c | Within U c}
        zero_mem' := fun _ h ↦ by simp only [Finsupp.support_zero, Finset.notMem_empty] at h
        add_mem' := fun h h' ↦ OnBasis.add h h'
        smul_mem' := fun r _ h ↦ OnBasis.smul r h }
    obtain ⟨a, ha⟩ := select_linear (R := R)
      (fun x (y : L) ↦ concreteBoundary R X n y.val = x)
      (by simp) (fun _ _ _ _ h h' ↦ by simp [h, h']) (fun _ _ _ h ↦ by simp [h])
    refine ⟨(-(L.subtype.comp a)), ?_, ?_⟩
    · intro c
      simpa only [Within, LinearMap.neg_apply, LinearMap.coe_comp, Submodule.coe_subtype,
          Function.comp_apply, neg_smul,
          one_smul] using (OnBasis.smul (-1 : R) (show Within U (a c).val from (a c).property))
    · intro c hc
      have h' := ha (concreteBoundary R X n c) ⟨⟨c, hc⟩, rfl⟩
      simpa only [LinearMap.neg_apply, LinearMap.coe_comp, Submodule.coe_subtype,
          Function.comp_apply, map_neg, neg_inj] using congrArg Neg.neg h'
  choose Q hQ using h
  exact ⟨Q, fun n ↦ (hQ n).1, fun n ↦ (hQ n).2⟩

/-- A chain homotopy correction of the identity is a chain map. -/
private theorem corrected_comm (Q : Hom R X) (n : ℕ) :
    (concreteBoundary R X n).comp (corrected Q (n + 1)) =
      (corrected Q n).comp (concreteBoundary R X n) := by
  cases n <;>
    simp only [corrected, LinearMap.comp_add, LinearMap.add_comp, LinearMap.id_comp,
      LinearMap.comp_id, ← LinearMap.comp_assoc, concreteBoundary_comp_concreteBoundary,
      LinearMap.zero_comp, add_zero]
  simp only [LinearMap.comp_assoc, concreteBoundary_comp_concreteBoundary,
    LinearMap.comp_zero, add_zero]

private theorem exists_projection (R : Type) [Field R] (U : Set X) :
    ∃ Q : Hom R X, (∀ n c, Within U (Q n c)) ∧
      ∀ n (c : ConcreteChain R X n), Within U c →
        Within U (corrected Q n c) ∧ Cycle (corrected Q n c) := by
  obtain ⟨Q, hQ, hq⟩ := exists_lift R U
  refine ⟨Q, hQ, ?_⟩
  intro n c hc
  cases n with
  | zero => exact ⟨OnBasis.add hc (hQ _ _).boundary, trivial⟩
  | succ n =>
    refine ⟨OnBasis.add (OnBasis.add hc (hQ _ _).boundary) (hQ _ _), ?_⟩
    simp only [Cycle, corrected, LinearMap.add_apply, LinearMap.id_apply, LinearMap.comp_apply,
      map_add, hq n c hc]
    have he := LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary R X n) (Q (n + 1) c)
    simp only [LinearMap.comp_apply, LinearMap.zero_apply] at he
    rw [he, add_zero, add_neg_cancel]

/-- Compose the two corrections. On a chain supported in `U`, the corrected boundary
is zero because the first correction takes values in cycles. -/
private theorem corrected_comp (Q H : Hom R X) (n : ℕ) (c : ConcreteChain R X n)
    (h : Cycle (corrected Q n c)) :
    corrected (fun k ↦ Q k + (H k).comp (corrected Q k)) n c =
      corrected Q n c + concreteBoundary R X n (H n (corrected Q n c)) := by
  cases n with
  | zero =>
    simp only [corrected, LinearMap.add_apply, LinearMap.id_apply, LinearMap.comp_apply, map_add]
    abel
  | succ n =>
    have he := LinearMap.congr_fun (corrected_comm Q n) c
    have he' : corrected Q n (concreteBoundary R X n c) = 0 := he.symm.trans h
    rw [corrected]
    simp only [LinearMap.add_apply, LinearMap.id_apply, LinearMap.comp_apply, map_add, he',
      map_zero]
    rw [corrected]
    simp only [LinearMap.add_apply, LinearMap.id_apply, LinearMap.comp_apply]
    abel

/-- Local finite total rank on cycles over a field gives local chain compressions. -/
theorem localCompression_of_localFiniteRank (h : LocalFiniteRank R X) :
    LocalCompression R X := by
  intro U V hu hv huv
  obtain ⟨S, hs, hrep⟩ := h U V hu hv huv
  obtain ⟨Q, hQ, hp⟩ := exists_projection R U
  have hsel (n : ℕ) : ∃ a : ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1),
      ∀ c, Within U c → Cycle c →
        Within V (a c) ∧ OnBasis (fun s ↦ Sigma.mk n s ∈ S)
          (c + concreteBoundary R X n (a c)) := by
    let P := fun (c : ConcreteChain R X n) (b : ConcreteChain R X (n + 1)) ↦
      Within V b ∧ OnBasis (fun s ↦ Sigma.mk n s ∈ S) (c + concreteBoundary R X n b)
    have h0 : P 0 0 := by simp only [Within, OnBasis, Finsupp.mem_support_iff, ne_eq,
        Finsupp.coe_add, Pi.add_apply, Finsupp.coe_zero, Pi.zero_apply, not_true_eq_false,
        IsEmpty.forall_iff, implies_true, map_zero, add_zero, and_self, P]
    have hsum (x y z w) (hx : P x y) (hz : P z w) : P (x + z) (y + w) := by
      refine ⟨OnBasis.add hx.1 hz.1, ?_⟩
      rw [map_add, add_add_add_comm]
      exact hx.2.add hz.2
    have hsmul (r : R) (x y) (hx : P x y) : P (r • x) (r • y) := by
      refine ⟨OnBasis.smul r hx.1, ?_⟩
      rw [map_smul, ← smul_add]
      exact hx.2.smul r
    obtain ⟨a, ha⟩ := select_linear P h0 hsum hsmul
    exact ⟨a, fun c hc hcy ↦ ha c (hrep n c hc hcy)⟩
  choose H hH using hsel
  refine ⟨fun k ↦ Q k + (H k).comp (corrected Q k), S, hs, ?_⟩
  intro n c hc
  obtain ⟨hd, hcy⟩ := hp n c hc
  obtain ⟨hsupp, hfin⟩ := hH n _ hd hcy
  rw [corrected_comp Q H n c hcy]
  exact ⟨OnBasis.add (fun s hs' ↦ (hQ n c s hs').trans (subset_closure.trans huv)) hsupp,
    hfin⟩

/-- Passing from local homology to controlled finite chain maps. -/
theorem chainApproximation_of_localFiniteRank [CompactSpace X] [T2Space X]
    (h : LocalFiniteRank R X) : ChainApproximation R X :=
  chainApproximation_of_localCompression (localCompression_of_localFiniteRank h)

end TopologyByExample.OpenProblems.Schauder

end
end _Consolidated_009

-- Source: TbeOp0049/TateHomotopy.lean
section _Consolidated_010

/-!
# Splitting cochains on one patch

Use a partial inverse to the ordinary coboundary to express a cocycle on pairs
as the sum of a symmetric cocycle, a coboundary and a cocycle of smaller filtration.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {s : Set I}

namespace Lift

variable (H : C.Lift s)

/-- The degree-lowering homotopy on cochains. -/
def u (f : I → F) (i : I) := ev f (H.h i)

/-- The cochain projection associated with the lift. -/
def p (f : I → F) (i : I) := f i + C.d (H.u f) i + H.u (C.d f) i

theorem u_add (f g : I → F) (i : I) :
    H.u (fun x ↦ f x + g x) i = H.u f i + H.u g i := ev_add f g _

theorem p_add (f g : I → F) (i : I) :
    H.p (fun x ↦ f x + g x) i = H.p f i + H.p g i := by
  unfold p u d
  simp only [show ∀ (v : I → F), Finsupp.linearCombination F v = ev v from fun _ ↦ rfl,
    ev_add]
  ac_rfl

theorem dud (f : I → F) {i : I} (hi : i ∈ s) : C.d (H.u (C.d f)) i = C.d f i := by
  unfold d u ev
  rw [← Finsupp.linearCombination_linearCombination, ← Finsupp.linearCombination_linearCombination,
    H.lift i hi]

theorem d_p (f : I → F) {i : I} (hi : i ∈ s) : C.d (H.p f) i = 0 := by
  unfold p
  rw [d_add, d_add, d_d, H.dud f hi, add_zero, CharTwo.add_self_eq_zero]

theorem p_d (f : I → F) {i : I} (hi : i ∈ s) : H.p (C.d f) i = 0 := by
  unfold p
  rw [H.dud f hi, CharTwo.add_self_eq_zero, zero_add]
  exact ev_zero fun j _ ↦ C.d_d f j

theorem p_ev (f : I → F) (i : I) :
    H.p f i = ev f (e i + lin H.h (C.bd i) + lin C.bd (H.h i)) := by
  unfold p u d ev lin
  rw [map_add, map_add, Finsupp.linearCombination_linearCombination,
    Finsupp.linearCombination_linearCombination]
  simp only [e, Finsupp.linearCombination_single, smul_eq_mul, one_mul]

/-- Chain representative corresponding to the cochain projection. -/
def rep (i : I) : I →₀ F := e i + lin H.h (C.bd i) + lin C.bd (H.h i)

theorem rep_support (hs : C.Closed s) {i j : I} (hi : i ∈ s) (hj : H.rep i j ≠ 0) :
    j ∈ s ∧ C.deg j = C.deg i := by
  classical
  by_cases he : i = j
  · exact he ▸ And.intro hi rfl
  by_cases hl : lin H.h (C.bd i) j = 0
  · have hn : lin C.bd (H.h i) j ≠ 0 := by
      simpa only [ne_eq, rep, e, Finsupp.coe_add, Pi.add_apply, he, not_false_eq_true,
          Finsupp.single_eq_of_ne', hl, add_zero, zero_add] using hj
    obtain ⟨k, hk, hkj⟩ := lin_support hn
    obtain ⟨hks, hkd⟩ := H.higher i k hk
    exact ⟨hs k hks j hkj, Nat.succ.inj ((C.lower k j hkj).trans hkd)⟩
  obtain ⟨k, hk, hkj⟩ := lin_support hl
  exact ⟨(H.higher k j hkj).1, (H.higher k j hkj).2.trans (C.lower i k hk)⟩

theorem p_zero (hs : C.Closed s) {f : I → F} {i : I} (hi : i ∈ s)
    (hf : ∀ j ∈ s, C.deg j = C.deg i → f j = 0) : H.p f i = 0 := by
  rw [p_ev]
  exact ev_zero fun j hj ↦ hf j (H.rep_support hs hi hj).1 (H.rep_support hs hi hj).2

theorem p_comm (K : I → I → F) (i j : I) :
    H.p (fun x ↦ H.p (K x) j) i = H.p (fun y ↦ H.p (fun x ↦ K x y) i) j := by
  simp only [p_ev]
  exact ev_comm K _ _

theorem p_d_comm (K : I → I → F) (i j : I) :
    H.p (fun x ↦ C.d (K x) j) i = C.d (fun y ↦ H.p (fun x ↦ K x y) i) j := by
  simp only [p_ev, d]
  exact ev_comm K _ _

theorem u_d_comm (K : I → I → F) (i j : I) :
    H.u (fun x ↦ C.d (K x) j) i = C.d (fun y ↦ H.u (fun x ↦ K x y) i) j :=
  ev_comm K _ _

/-- Tensor product homotopy. -/
def ht (K : I → I → F) (i j : I) :=
  H.u (fun x ↦ K x j) i + H.p (fun x ↦ H.u (K x) j) i

/-- Projection onto the pair of representatives. -/
def pp (K : I → I → F) (i j : I) := H.p (fun x ↦ H.p (K x) j) i

theorem ht_zero (hs : C.Closed s) {K : I → I → F} {i j : I} (hi : i ∈ s)
    (hk : ∀ x ∈ s, ∀ y ∈ s, C.deg x + C.deg y = C.deg i + C.deg j + 1 → K x y = 0)
    (hj : j ∈ s) : H.ht K i j = 0 := by
  unfold ht
  rw [H.p_zero hs hi, add_zero]
  · exact ev_zero fun x hx ↦ hk x (H.higher i x hx).1 j hj (by
      rw [(H.higher i x hx).2]; omega)
  · exact fun x hx hxd ↦ ev_zero fun y hy ↦ hk x hx y (H.higher j y hy).1 (by
      rw [(H.higher j y hy).2, hxd]; omega)

end Lift

end TopologyByExample.OpenProblems.Schauder.Tate.Complex

end
end _Consolidated_010

-- Source: TbeOp0049/Degrees.lean
section _Consolidated_011

/-!
# Local finite rank in each fixed degree

For a locally contractible compact Hausdorff space, singular cycles in a relatively
compact open subset of another open set have finitely many classes there in each
fixed degree over a finite field. We split a cycle over a pair of open sets after
subdivision. Their intersection then contributes an obstruction one degree lower,
which can take only finitely many values modulo boundaries in a larger intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set Function Convexity Topology

variable {R X : Type} [Field R] [TopologicalSpace X]

/-- Finitely many representatives suffice for the images of the cycles in one degree. -/
def FiniteClasses (R : Type) [Field R] (n : ℕ) (U V : Set X) : Prop :=
  ∃ S : Set (ConcreteChain R X n), S.Finite ∧ ∀ c : ConcreteChain R X n,
    Within U c → Cycle c →
      ∃ b : ConcreteChain R X (n + 1), Within V b ∧ c + concreteBoundary R X n b ∈ S

/-- Move to a larger supporting set. -/
theorem Within.mono {U V : Set X} {n : ℕ} {c : ConcreteChain R X n}
    (hc : Within U c) (h : U ⊆ V) : Within V c := fun t ht ↦ (hc t ht).trans h

/-- The zero chain is supported in every set. -/
theorem Within.zero (R : Type) [Field R] (U : Set X) (n : ℕ) :
    Within U (0 : ConcreteChain R X n) := by simp only [Within, OnBasis, Finsupp.support_zero,
        Finset.notMem_empty, IsEmpty.forall_iff, implies_true]

/-- Changing signs preserves support. -/
theorem Within.neg {U : Set X} {n : ℕ} {c : ConcreteChain R X n}
    (hc : Within U c) : Within U (-c) := by
  simpa only [Within, neg_smul, one_smul] using OnBasis.smul (-1 : R) hc

/-- A chain from a subspace is supported in that subspace. -/
theorem inc_support (V : Set X) {n : ℕ} (b : ConcreteChain R V n) :
    Within V (concreteMapChain R (mvInclUToX V) n b) := by
  intro s hs
  classical
  obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
  rintro _ ⟨y, rfl⟩
  exact (t y).property

/-- A cycle supported in an open set lifts to an actual cycle on that subspace. -/
theorem inc_lift {U : Set X} {n : ℕ} {c : ConcreteChain R X n}
    (hc : Within U c) (hz : Cycle c) :
    ∃ a : ConcreteChain R U n, concreteMapChain R (mvInclUToX U) n a = c ∧ Cycle a := by
  have h : c ∈ LinearMap.range (concreteMapChain R (mvInclUToX U) n) := by
    have he : c = ∑ s ∈ c.support, Finsupp.single s (c s) := c.sum_single.symm
    rw [he]
    refine Submodule.sum_mem _ fun s hs ↦ ?_
    let t : Sim U n := ⟨fun v ↦ ⟨s v, hc s hs (mem_range_self v)⟩,
      s.continuous.subtype_mk _⟩
    exact ⟨Finsupp.single t (c s), by rw [concreteMapChain_single]; rfl⟩
  obtain ⟨a, rfl⟩ := h
  refine ⟨a, rfl, ?_⟩
  cases n with
  | zero => trivial
  | succ n =>
    have hi : Injective (fun t : Sim U n ↦ (mvInclUToX U).comp t) := by
      intro s t h
      exact ContinuousMap.ext fun x ↦ Subtype.ext (congrArg (fun g ↦ g x) h)
    have hinj : Injective (concreteMapChain R (mvInclUToX U) n) :=
      Finsupp.mapDomain_injective hi
    apply hinj
    rw [map_zero, ← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain]
    exact hz

/-- The singular boundary commutes with the pushforward of a chain. -/
theorem push_boundary {Y : Type} [TopologicalSpace Y] (f : C(Y, X))
    {n : ℕ} (c : ConcreteChain R Y (n + 1)) :
    concreteBoundary R X n (concreteMapChain R f (n + 1) c) =
      concreteMapChain R f n (concreteBoundary R Y n c) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain R f n) c

/-- When the inclusion is nullhomotopic its image has finitely many homology classes
in any fixed degree over a finite field. -/
theorem finiteClasses_of_nullhomotopic (R : Type) [Field R] [Finite R] {U V : Set X}
    (i : C(U, V)) (hi : ∀ x, (i x : X) = x) (hn : i.Nullhomotopic) (n : ℕ) :
    FiniteClasses R n U V := by
  obtain ⟨p, hp⟩ := hn
  obtain ⟨H, h0, hs⟩ := concrete_homotopy R hp
  let z : Sim X n := ContinuousMap.const _ p.val
  refine ⟨range (Finsupp.single z), finite_range _, ?_⟩
  intro c hc hz
  obtain ⟨a, ha, hza⟩ := inc_lift hc hz
  have hcomp : concreteMapChain R (mvInclUToX V) n (concreteMapChain R i n a) = c := by
    rw [← LinearMap.comp_apply, ← concreteMapChain_comp,
      show (mvInclUToX V).comp i = mvInclUToX U from ContinuousMap.ext hi, ha]
  have hmap : concreteMapChain R i n a =
      concreteBoundary R V n (H n a) + concreteMapChain R (ContinuousMap.const U p) n a := by
    cases n with
    | zero => exact LinearMap.congr_fun h0 a
    | succ n =>
      change concreteBoundary R U n a = 0 at hza
      rw [hs]
      simp only [LinearMap.add_apply, LinearMap.comp_apply, hza, map_zero, zero_add]
  let b := concreteMapChain R (mvInclUToX V) (n + 1) (H n a)
  refine ⟨-b, (inc_support V _).neg, ?_⟩
  dsimp only [b]
  rw [← hcomp, hmap, map_add, map_neg, push_boundary,
    add_right_comm _ _ (-_), add_neg_cancel, zero_add, ← LinearMap.comp_apply,
    ← concreteMapChain_comp]
  generalize a = d
  induction d using Finsupp.induction_linear with
  | zero => exact ⟨0, by simp only [Finsupp.single_zero, ContinuousMap.comp_const, map_zero]⟩
  | add u v hu hv =>
    obtain ⟨r, hr⟩ := hu
    obtain ⟨s, hs⟩ := hv
    exact ⟨r + s, by rw [map_add, Finsupp.single_add, hr, hs]⟩
  | single t r => exact ⟨r, by rw [concreteMapChain_single]; rfl⟩

private theorem split_small {n : ℕ} {A B : Set X} (c : ConcreteChain R X n)
    (hc : OnBasis (IsSmallSimplex A B) c) :
    ∃ a b, Within A a ∧ Within B b ∧ a + b = c := by
  classical
  let S := c.support.filter fun s : Sim X n ↦ range s ⊆ A
  let T := c.support.filter fun s : Sim X n ↦ ¬ range s ⊆ A
  refine ⟨∑ s ∈ S, Finsupp.single s (c s), ∑ s ∈ T, Finsupp.single s (c s), ?_, ?_, ?_⟩
  · refine OnBasis.sum fun s hs t ht ↦ ?_
    have : t = s := Finset.mem_singleton.mp (Finsupp.support_single_subset ht)
    subst t
    exact (Finset.mem_filter.mp hs).2
  · refine OnBasis.sum fun s hs t ht ↦ ?_
    have : t = s := Finset.mem_singleton.mp (Finsupp.support_single_subset ht)
    subst t
    obtain ⟨h, h'⟩ := Finset.mem_filter.mp hs
    exact (hc s h).resolve_left h'
  · unfold S T
    rw [Finset.sum_filter_add_sum_filter_not]
    exact c.sum_single

/-- Subdivide a cycle until it is small for a two-set cover, keeping the homology
within the original supporting set. -/
private theorem split_cycle {n : ℕ} {U A B : Set X} (ha : IsOpen A) (hb : IsOpen B)
    (hab : closure U ⊆ A ∪ B) (c : ConcreteChain R X n) (hc : Within U c) (hz : Cycle c) :
    ∃ a b y, Within A a ∧ Within B b ∧ Within U y ∧
      a + b = c + concreteBoundary R X n y := by
  have ht : (A ∪ (closure U)ᶜ) ∪ (B ∪ (closure U)ᶜ) = univ := by
    rw [eq_univ_iff_forall]
    intro x
    by_cases hx : x ∈ closure U
    · exact (hab hx).elim (fun h ↦ Or.inl (Or.inl h)) (fun h ↦ Or.inr (Or.inl h))
    · exact Or.inl (Or.inr hx)
  obtain ⟨k, hk⟩ := exists_sdSingular_pow_small R (ha.union isClosed_closure.isOpen_compl)
    (hb.union isClosed_closure.isOpen_compl) ht c
  let d := (sdSingular R X n ^ k) c
  have hs : OnBasis (IsSmallSimplex A B) d := by
    intro s h
    have hs : range s ⊆ U := (sdSingular_pow_preserves_small R (U := U) (V := U) k
      (fun t ht ↦ Or.inl (hc t ht)) s h).elim id id
    have hh (C : Set X) (h' : range s ⊆ C ∪ (closure U)ᶜ) : range s ⊆ C :=
      fun _ hx ↦ (h' hx).resolve_right (fun hy ↦ hy (subset_closure (hs hx)))
    exact (hk s h).imp (hh _) (hh _)
  obtain ⟨a, b, hA, hB, he⟩ := split_small d hs
  have hy : Within U (homotopySingularIter R X n k c) :=
    fun t ht ↦ (homotopySingularIter_preserves_small R (U := U) (V := U)
      (fun s h ↦ Or.inl (hc s h)) t ht).elim id id
  refine ⟨a, b, _, hA, hB, hy.neg, ?_⟩
  rw [he, map_neg]
  unfold d
  cases n with
  | zero => simp only [sdSingular_zero, Module.End.id_pow, LinearMap.id_coe, id_eq, Nat.reduceAdd,
      homotopySingularIter, homotopySingular_zero, LinearMap.comp_id, Finset.sum_const_zero,
      LinearMap.zero_apply, map_zero, neg_zero, add_zero]
  | succ n =>
    have h := LinearMap.congr_fun (homotopySingularIter_identity R X n k) c
    change concreteBoundary R X n c = 0 at hz
    simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply,
      hz, map_zero, add_zero] at h
    rw [h]
    abel

/-- For a finite set of possible boundaries, also only finitely many representatives
are needed for the chains with those boundaries. -/
private theorem finite_with_boundary {n : ℕ} {U V : Set X}
    (h : FiniteClasses R (n + 1) U V) {S : Set (ConcreteChain R X n)} (hs : S.Finite) :
    ∃ T : Set (ConcreteChain R X (n + 1)), T.Finite ∧
      ∀ c : ConcreteChain R X (n + 1), Within U c → concreteBoundary R X n c ∈ S →
        ∃ b : ConcreteChain R X (n + 2), Within V b ∧
          c + concreteBoundary R X (n + 1) b ∈ T := by
  classical
  obtain ⟨A, ha, hA⟩ := h
  let P := fun p : ConcreteChain R X n ↦
    ∃ c, Within U c ∧ concreteBoundary R X n c = p
  let r := fun p ↦ if h : P p then h.choose else 0
  refine ⟨(fun z ↦ z.1 + r z.2) '' (A ×ˢ S), (ha.prod hs).image _, ?_⟩
  intro c hc hd
  let p := concreteBoundary R X n c
  have hp : P p := ⟨c, hc, rfl⟩
  have hr : Within U (r p) ∧ concreteBoundary R X n (r p) = p := by
    simpa only [r, dite_eq_left hp] using hp.choose_spec
  have hcy : Cycle (c - r p) := by
    change concreteBoundary R X n _ = 0
    rw [map_sub, hr.2]
    exact sub_self _
  obtain ⟨b, hb, hmem⟩ := hA _ (OnBasis.sub hc hr.1) hcy
  refine ⟨b, hb, ⟨(_, p), ⟨hmem, hd⟩, ?_⟩⟩
  dsimp only
  abel

private theorem glue_zero {U V A B P Q : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hab : closure U ⊆ A ∪ B)
    (hap : A ⊆ P) (hbq : B ⊆ Q) (huv : U ⊆ V)
    (hp : FiniteClasses R 0 P V) (hq : FiniteClasses R 0 Q V) :
    FiniteClasses R 0 U V := by
  obtain ⟨S, hs, hS⟩ := hp
  obtain ⟨T, ht, hT⟩ := hq
  refine ⟨(fun z ↦ z.1 + z.2) '' (S ×ˢ T), (hs.prod ht).image _, ?_⟩
  intro c hc hz
  obtain ⟨a, b, y, hA, hB, hy, he⟩ := split_cycle ha hb hab c hc hz
  obtain ⟨u, hu, hu'⟩ := hS a (hA.mono hap) trivial
  obtain ⟨v, hv, hv'⟩ := hT b (hB.mono hbq) trivial
  refine ⟨_, OnBasis.add (hy.mono huv) (OnBasis.add hu hv), ⟨(_, _), ⟨hu', hv'⟩, ?_⟩⟩
  dsimp only
  rw [map_add, map_add, add_add_add_comm, he]
  abel

private theorem glue_succ {n : ℕ} {U V A B P Q : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hab : closure U ⊆ A ∪ B)
    (hap : A ⊆ P) (hbq : B ⊆ Q) (huv : U ⊆ V)
    (hp : FiniteClasses R (n + 1) P V) (hq : FiniteClasses R (n + 1) Q V)
    (hi : FiniteClasses R n (A ∩ B) (P ∩ Q)) :
    FiniteClasses R (n + 1) U V := by
  obtain ⟨F, hf, hF⟩ := hi
  obtain ⟨S, hs, hS⟩ := finite_with_boundary hp hf
  obtain ⟨T, ht, hT⟩ := finite_with_boundary hq (hf.image Neg.neg)
  refine ⟨(fun z ↦ z.1 + z.2) '' (S ×ˢ T), (hs.prod ht).image _, ?_⟩
  intro c hc hz
  obtain ⟨a, b, y, hA, hB, hy, he⟩ := split_cycle ha hb hab c hc hz
  let d := concreteBoundary R X n
  have hsum : d a + d b = 0 := by
    have he' := LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary R X n) y
    change d (concreteBoundary R X (n + 1) y) = 0 at he'
    rw [← map_add, he, map_add, he', add_zero]
    exact hz
  have hda : Within (A ∩ B) (d a) := by
    have h' : Within B (d a) := (eq_neg_of_add_eq_zero_left hsum).symm ▸ hB.boundary.neg
    exact fun t ht ↦ subset_inter (hA.boundary t ht) (h' t ht)
  have hcy : Cycle (d a) := by
    unfold d
    cases n with
    | zero => trivial
    | succ k => exact LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary R X k) a
  obtain ⟨w, hw, hw'⟩ := hF (d a) hda hcy
  obtain ⟨u, hu, hu'⟩ := hS (a + w)
    (OnBasis.add (hA.mono hap) (hw.mono inter_subset_left)) (by rw [map_add]; exact hw')
  have hb' : d (b - w) ∈ Neg.neg '' F := by
    refine ⟨_, hw', ?_⟩
    change -(d a + d w) = d (b - w)
    rw [map_sub, eq_neg_of_add_eq_zero_left hsum]
    abel
  obtain ⟨v, hv, hv'⟩ := hT (b - w)
    (OnBasis.sub (hB.mono hbq) (hw.mono inter_subset_right)) hb'
  refine ⟨_, OnBasis.add (hy.mono huv) (OnBasis.add hu hv), ⟨(_, _), ⟨hu', hv'⟩, ?_⟩⟩
  dsimp only
  rw [map_add, map_add, add_add_add_comm, show a + w + (b - w) = a + b by abel, he]
  abel

private theorem finiteClasses_mono {n : ℕ} {U V W : Set X}
    (h : FiniteClasses R n W V) (hu : U ⊆ W) : FiniteClasses R n U V := by
  obtain ⟨s, hs, h⟩ := h
  exact ⟨s, hs, fun c hc ↦ h c (hc.mono hu)⟩

private theorem finiteClasses_cover [NormalSpace X] (n : ℕ)
    (ih : ∀ m < n, ∀ A B : Set X, IsOpen A → IsOpen B → closure A ⊆ B → FiniteClasses R m A B)
    {ι : Type} (W : ι → Set X) (hw : ∀ i, IsOpen (W i)) {V : Set X}
    (hwv : ∀ i, W i ⊆ V) (hc : ∀ i, FiniteClasses R n (W i) V)
    (s : Finset ι) (U : Set X) (hu : closure U ⊆ ⋃ i ∈ s, W i) :
    FiniteClasses R n U V := by
  classical
  induction s using Finset.induction_on generalizing U with
  | empty =>
    have he : closure U ⊆ ∅ := by simpa only [subset_empty_iff, closure_empty_iff,
        Finset.notMem_empty, iUnion_of_empty, iUnion_empty] using hu
    refine ⟨{0}, finite_singleton 0, fun c h _ ↦ ⟨_, Within.zero R V (n + 1), ?_⟩⟩
    have hz : c = 0 := by
      rw [← Finsupp.support_eq_empty, Finset.eq_empty_iff_forall_notMem]
      intro t ht
      exact he (subset_closure (h t ht (mem_range_self (StdSimplex.single 0))))
    simp only [hz, map_zero, add_zero, mem_singleton_iff]
  | insert i s _ hind =>
    rw [Finset.set_biUnion_insert] at hu
    let T := ⋃ j ∈ s, W j
    have htv : T ⊆ V := iUnion₂_subset fun j _ ↦ hwv j
    have huv := subset_closure.trans (hu.trans (union_subset (hwv i) htv))
    have ht : IsOpen T := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hw j
    have h₁ : closure U \ T ⊆ W i := sdiff_subset_comm.mpr (sdiff_subset_iff.mpr hu)
    obtain ⟨P, hp, hup, hpw⟩ :=
      normal_exists_closure_subset (isClosed_closure.sdiff ht) (hw i) h₁
    obtain ⟨A, ha, hua, hap⟩ :=
      normal_exists_closure_subset (isClosed_closure.sdiff ht) hp hup
    obtain ⟨Q, hq, huq, hqt⟩ :=
      normal_exists_closure_subset (isClosed_closure.sdiff ha) ht (sdiff_subset_comm.mpr hua)
    obtain ⟨B, hb, hub, hbq⟩ :=
      normal_exists_closure_subset (isClosed_closure.sdiff ha) hq huq
    have hP := finiteClasses_mono (hc i) (subset_closure.trans hpw)
    have hQ := hind Q hqt
    have hab := sdiff_subset_iff.mp hub
    cases n with
    | zero =>
      exact glue_zero ha hb hab (subset_closure.trans hap) (subset_closure.trans hbq) huv hP hQ
    | succ m =>
      exact glue_succ ha hb hab (subset_closure.trans hap) (subset_closure.trans hbq) huv hP hQ
        (ih m (by omega) _ _ (ha.inter hb) (hp.inter hq)
          ((closure_inter_subset_inter_closure A B).trans (inter_subset_inter hap hbq)))

/-- Local contractibility formulated using nullhomotopic inclusions of neighborhoods. -/
def LocalContractions (X : Type) [TopologicalSpace X] : Prop :=
  ∀ V : Set X, IsOpen V → ∀ x ∈ V, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
    ∃ i : C(U, V), (∀ y, (i y : X) = y) ∧ i.Nullhomotopic

/-- The finite-class assertion in each degree for compact Hausdorff spaces with
local contractions. The supporting set may depend on the degree. -/
theorem finiteClasses_of_localContractions (R : Type) [Field R] [Finite R]
    [CompactSpace X] [T2Space X] (h : LocalContractions X) (n : ℕ)
    (U V : Set X) (hv : IsOpen V) (huv : closure U ⊆ V) : FiniteClasses R n U V := by
  induction n using Nat.strong_induction_on generalizing U V with
  | ind n ih =>
    choose W hw hx i hi hn using fun x : V ↦ h V hv x x.property
    have hcov : closure U ⊆ ⋃ x : V, W x :=
      fun x h ↦ mem_iUnion.mpr ⟨⟨x, huv h⟩, hx _⟩
    obtain ⟨s, hs⟩ := isClosed_closure.isCompact.elim_finite_subcover W hw hcov
    refine finiteClasses_cover n (fun m hm A B _ ↦ ih m hm A B) W hw ?_
      (fun x ↦ finiteClasses_of_nullhomotopic R (i x) (hi x) (hn x) n) s U hs
    intro x y hy
    have he : (i x ⟨y, hy⟩ : X) = y := hi x _
    exact he ▸ (i x ⟨y, hy⟩).property

/-- Straight segments provide the required local contractions, without any convex
neighborhood hypothesis. -/
theorem localContractions_of_convex {E : Type} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [ContinuousAdd E] [ContinuousSMul ℝ E] {D : Set E} (hd : Convex ℝ D) :
    LocalContractions D := by
  intro V hv x hx
  let F : unitInterval × D → D := fun p ↦
    ⟨(1 - (p.1 : ℝ)) • (p.2 : E) + (p.1 : ℝ) • (x : E),
      hd p.2.property x.property (sub_nonneg.mpr p.1.property.2) p.1.property.1
        (sub_add_cancel _ _)⟩
  have hf : Continuous F := by unfold F; fun_prop
  have hzero (y : D) : F (0, y) = y := Subtype.ext (by simp [F])
  have hone (y : D) : F (1, y) = x := Subtype.ext (by simp [F])
  have hfx (t : unitInterval) : F (t, x) = x := by
    apply Subtype.ext
    simp only [← add_smul, sub_add_cancel, one_smul, F]
  have h : univ ×ˢ {x} ⊆ F ⁻¹' V := by
    rintro ⟨t, y⟩ ⟨-, hy : y ∈ ({x} : Set D)⟩
    rw [mem_singleton_iff] at hy
    subst y
    change F (t, x) ∈ V
    rwa [hfx]
  obtain ⟨W, U, -, hu, hw, hux, hsub⟩ := generalized_tube_lemma
    isCompact_univ isCompact_singleton (hv.preimage hf) h
  have hm (t : unitInterval) (y : U) : F (t, y) ∈ V := hsub ⟨hw (mem_univ t), y.property⟩
  let i : C(U, V) := ⟨fun y ↦ ⟨y.val, (hzero y) ▸ hm 0 y⟩, continuous_subtypeVal.subtype_mk _⟩
  refine ⟨U, hu, hux rfl, i, fun _ ↦ rfl, ⟨x, hx⟩, ⟨?_⟩⟩
  exact
    { toFun := fun p ↦ ⟨F (p.1, p.2.val), hm p.1 p.2⟩
      continuous_toFun := by fun_prop
      map_zero_left := fun y ↦ Subtype.ext (hzero y)
      map_one_left := fun y ↦ Subtype.ext (hone y) }

/-- In sufficiently high degrees every cycle supported in the smaller open set
is a boundary in the larger one. The threshold can depend on the open pair. -/
def LocalVanishing (R X : Type) [Field R] [TopologicalSpace X] : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → closure U ⊆ V → ∃ N, ∀ n ≥ N,
    ∀ c : ConcreteChain R X n, Within U c → Cycle c →
      ∃ b : ConcreteChain R X (n + 1), Within V b ∧ concreteBoundary R X n b = c

/-- Combine degreewise finiteness with a bound on the last nonzero degree. -/
theorem localFiniteRank_of_localVanishing [CompactSpace X] [T2Space X] [Finite R]
    (h : LocalContractions X) (hv : LocalVanishing R X) : LocalFiniteRank R X := by
  intro U V hu ho hsub
  obtain ⟨N, hn⟩ := hv U V hu ho hsub
  choose S hs hS using fun n ↦ finiteClasses_of_localContractions R h n U V ho hsub
  let F (n : ℕ) (c : ConcreteChain R X n) : Set (Σ n, Sim X n) :=
    Sigma.mk n '' (c.support : Set (Sim X n))
  let A := ⋃ n ∈ (Finset.range N : Set ℕ), ⋃ c ∈ S n, F n c
  have ha : A.Finite := (Finset.range N).finite_toSet.biUnion fun n _ ↦
    (hs n).biUnion fun c _ ↦ c.support.finite_toSet.image _
  refine ⟨A, ha, ?_⟩
  intro n c hc hz
  by_cases hlt : n < N
  · obtain ⟨b, hb, he⟩ := hS n c hc hz
    exact ⟨b, hb, fun s hs' ↦ mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hlt,
      mem_iUnion₂.mpr ⟨_, he, s, hs', rfl⟩⟩⟩
  · obtain ⟨b, hb, he⟩ := hn n (le_of_not_gt hlt) c hc hz
    exact ⟨-b, hb.neg, by simp [he, OnBasis]⟩

end TopologyByExample.OpenProblems.Schauder

end
end _Consolidated_011

-- Source: TbeOp0049/TateDescent.lean
section _Consolidated_012

/-!
# Descent on the filtration of a cochain on one square

The tensor product homotopy compares an ordinary cochain with its projection to
representatives. For the transposition differential, the two extra terms that
remain after the comparison have strictly smaller total degree. Iteration gives
a bounded splitting on the entire square.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {s : Set I}

namespace Lift

variable (H : C.Lift s)

/-- Ordinary coboundary on the tensor product. -/
def ordinary (C : Complex I) (K : I → I → F) (i j : I) :=
  C.d (fun x ↦ K x j) i + C.d (K i) j

private theorem ordinary_ht (K : I → I → F) {i j : I} (hi : i ∈ s) :
    ordinary C (H.ht K) i j =
      C.d (H.u (fun x ↦ K x j)) i +
      H.u (fun x ↦ C.d (K x) j) i +
      H.p (fun x ↦ C.d (H.u (K x)) j) i := by
  unfold ordinary ht
  rw [C.d_add, C.d_add, H.d_p _ hi, add_zero, H.u_d_comm K,
    H.p_d_comm (fun x y ↦ H.u (K x) y), add_assoc]

private theorem ht_ordinary (K : I → I → F) {i j : I} (hi : i ∈ s) :
    H.ht (ordinary C K) i j =
      H.u (C.d (fun x ↦ K x j)) i +
      H.u (fun x ↦ C.d (K x) j) i +
      H.p (fun x ↦ H.u (C.d (K x)) j) i := by
  have he (x : I) : H.u (fun y ↦ C.d (fun z ↦ K z y) x) j =
      C.d (fun z ↦ H.u (K z) j) x := H.u_d_comm (fun y z ↦ K z y) j x
  unfold ht ordinary
  simp only [u_add, p_add, he]
  rw [H.p_d _ hi, zero_add]

/-- The ordinary tensor homotopy identity. -/
theorem ordinary_homotopy (K : I → I → F) {i j : I} (hi : i ∈ s) :
    ordinary C (H.ht K) i j + H.ht (ordinary C K) i j =
      K i j + H.pp K i j := by
  have he : H.pp K i j =
      H.p (fun x ↦ K x j) i + H.p (fun x ↦ C.d (H.u (K x)) j) i +
        H.p (fun x ↦ H.u (C.d (K x)) j) i := by
    change H.p (fun x ↦ K x j + C.d (H.u (K x)) j + H.u (C.d (K x)) j) i = _
    rw [H.p_add (fun x ↦ K x j + C.d (H.u (K x)) j), H.p_add]
  rw [H.ordinary_ht K hi, H.ht_ordinary K hi, he]
  have hp : H.p (fun x ↦ K x j) i = K i j + C.d (H.u (fun x ↦ K x j)) i +
      H.u (C.d (fun x ↦ K x j)) i := rfl
  rw [hp]
  grind

/-- In the leading degree the extra transposition terms involving the homotopy
vanish. -/
theorem leading (hs : C.Closed s) (Φ : I → I → F)
    (hΦ : ∀ x ∈ s, ∀ y ∈ s, C.delta Φ x y = 0)
    {i j : I} (hi : i ∈ s) (hj : j ∈ s)
    (hb : ∀ x ∈ s, ∀ y ∈ s, C.deg i + C.deg j < C.deg x + C.deg y → Φ x y = 0) :
    C.delta (H.ht Φ) i j = Φ i j + H.pp Φ i j := by
  have h₁ : H.ht Φ i j = 0 := H.ht_zero hs hi
    (fun x hx y hy h ↦ hb x hx y hy (by omega)) hj
  have h₂ : H.ht Φ j i = 0 := H.ht_zero hs hj
    (fun x hx y hy h ↦ hb x hx y hy (by omega)) hi
  have h₃ : H.ht (ordinary C Φ) i j = 0 := by
    apply H.ht_zero hs hi _ hj
    intro x hx y hy h
    have he : ordinary C Φ x y + Φ x y + Φ y x = 0 := hΦ x hx y hy
    rwa [hb x hx y hy (by omega), hb y hy x hx (by omega), add_zero, add_zero] at he
  have he := H.ordinary_homotopy (j := j) Φ hi
  rw [h₃, add_zero] at he
  rw [delta, h₁, h₂, add_zero, add_zero]
  exact he

variable {q : ℕ} {f : I → F} {Φ K : I → I → F}

private theorem residual_closed (hs : C.Closed s) (Γ : I → I → F)
    (hΦ : ∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0)
    (hf : ∀ i ∈ s, C.d f i = 0)
    (he : ∀ i ∈ s, ∀ j ∈ s, Γ i j = Φ i j + f i * f j + C.delta K i j) :
    ∀ i ∈ s, ∀ j ∈ s, C.delta Γ i j = 0 := by
  intro i hi j hj
  rw [C.delta_congr hs he hi hj,
    C.delta_add (fun x y ↦ Φ x y + f x * f y) (C.delta K),
    C.delta_add Φ (fun x y ↦ f x * f y), C.delta_delta, C.delta_mul,
    hΦ i hi j hj, hf i hi, hf j hj, mul_comm (f j) (f i)]
  simp only [zero_mul, mul_zero, CharTwo.add_self_eq_zero, zero_add]

private theorem combine {Γ : I → I → F}
    (hb : ∀ i, q < 2 * C.deg i → f i = 0)
    (hk : ∀ i j, q < C.deg i + C.deg j → K i j = 0)
    (hf : ∀ i ∈ s, C.d f i = 0)
    (he : ∀ i ∈ s, ∀ j ∈ s, Γ i j = Φ i j + f i * f j + C.delta K i j)
    {g L} (h : C.Fits {s} q Γ g L) :
    ∃ a M, C.Fits {s} q Φ a M := by
  let M := fun i j ↦ (K i j + L i j) + f i * g j
  refine ⟨fun i ↦ f i + g i, M, ?_, ?_, ?_, ?_⟩
  · intro i hi
    rw [hb i hi, h.f_bound i hi, zero_add]
  · intro i j hij
    unfold M
    rw [hk i j hij, h.k_bound i j hij]
    by_cases hi : q < 2 * C.deg i
    · simp only [add_zero, hb i hi, zero_mul]
    simp only [add_zero, h.f_bound j (by omega), mul_zero]
  · intro t ht i hi
    obtain rfl := Finset.mem_singleton.mp ht
    rw [C.d_add, hf i hi, h.cycle _ ht i hi, zero_add]
  · intro t ht i hi j hj
    obtain rfl := Finset.mem_singleton.mp ht
    have h₁ := he i hi j hj
    have h₂ := h.eq _ ht i hi j hj
    unfold M
    rw [C.delta_add (fun x y ↦ K x y + L x y) (fun x y ↦ f x * g y),
      C.delta_add, C.delta_mul, hf i hi, h.cycle _ ht j hj]
    grind

open scoped Classical in
private theorem lower_step (hs : C.Closed s) {n : ℕ}
    (hΦ : ∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0)
    (hd : ∀ i j, n + 1 ≤ C.deg i + C.deg j → Φ i j = 0)
    (hb : ∀ i j, q < C.deg i + C.deg j → Φ i j = 0)
    (hf : ∀ i ∈ s, C.d f i = 0)
    (hk : ∀ i j, q < C.deg i + C.deg j → K i j = 0)
    (he : ∀ i ∈ s, ∀ j ∈ s, H.pp Φ i j = f i * f j + C.delta K i j) :
    ∃ Γ M, (∀ i j, n ≤ C.deg i + C.deg j → Γ i j = 0) ∧
      (∀ i j, q < C.deg i + C.deg j → Γ i j = 0) ∧
      (∀ i ∈ s, ∀ j ∈ s, C.delta Γ i j = 0) ∧
      (∀ i j, q < C.deg i + C.deg j → M i j = 0) ∧
      (∀ i ∈ s, ∀ j ∈ s, Γ i j = Φ i j + f i * f j + C.delta M i j) := by
  let T := fun i j ↦ if i ∈ s ∧ j ∈ s then H.ht Φ i j else 0
  let M := fun i j ↦ K i j + T i j
  let Γ := fun i j ↦ if i ∈ s ∧ j ∈ s then Φ i j + f i * f j + C.delta M i j else 0
  have hΓ (i) (hi : i ∈ s) (j) (hj : j ∈ s) :
      Γ i j = Φ i j + f i * f j + C.delta M i j := ite_eq_left ⟨hi, hj⟩
  have hzero (i j : I) (h : ∀ x y, C.deg i + C.deg j < C.deg x + C.deg y → Φ x y = 0) :
      Γ i j = 0 := by
    by_cases hmem : i ∈ s ∧ j ∈ s
    · obtain ⟨hi, hj⟩ := hmem
      have hh : C.delta T i j = C.delta (H.ht Φ) i j :=
        C.delta_congr hs (fun _ hx _ hy ↦ ite_eq_left ⟨hx, hy⟩) hi hj
      rw [hΓ i hi j hj, show M = (fun x y ↦ K x y + T x y) from rfl, C.delta_add K T, hh,
        H.leading hs Φ hΦ hi hj (fun x _ y _ ↦ h x y), he i hi j hj]
      grind
    exact ite_eq_right hmem
  refine ⟨Γ, M, fun i j hij ↦ hzero i j (fun x y hxy ↦ hd x y (by omega)),
    fun i j hij ↦ hzero i j (fun x y hxy ↦ hb x y (by omega)),
    residual_closed hs Γ hΦ hf hΓ, ?_, hΓ⟩
  intro i j hij
  unfold M T
  rw [hk i j hij, zero_add]
  split
  · rename_i h
    exact H.ht_zero hs h.1 (fun x _ y _ hxy ↦ hb x y (by omega)) h.2
  rfl

/-- A bounded splitting after projection gives a bounded splitting on the patch. -/
theorem splits_of_pp (hs : C.Closed s)
    (hpp : ∀ (Φ : I → I → F) (q : ℕ), (∀ i j, q < C.deg i + C.deg j → Φ i j = 0) →
      (∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0) →
      ∃ (f : I → F) (K : I → I → F),
        (∀ i, q < 2 * C.deg i → f i = 0) ∧
        (∀ i j, q < C.deg i + C.deg j → K i j = 0) ∧
        (∀ i ∈ s, C.d f i = 0) ∧
        (∀ i ∈ s, ∀ j ∈ s, H.pp Φ i j = f i * f j + C.delta K i j)) :
    C.Splits {s} 0 := by
  intro Φ q hb hΦ
  have main (n : ℕ) (Ψ : I → I → F) (hd : ∀ i j, n ≤ C.deg i + C.deg j → Ψ i j = 0)
      (hb' : ∀ i j, q < C.deg i + C.deg j → Ψ i j = 0)
      (hΨ : ∀ i ∈ s, ∀ j ∈ s, C.delta Ψ i j = 0) :
      ∃ f K, C.Fits {s} q Ψ f K := by
    induction n generalizing Ψ with
    | zero =>
      have hz : ∀ i, C.d 0 i = 0 := fun _ ↦ C.d_zero fun _ _ ↦ rfl
      refine ⟨0, 0, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ i _ ↦ hz i, ?_⟩
      intro _ _ i _ j _
      have hz' : C.d (fun _ ↦ 0) i = 0 := hz i
      simp only [hd i j (Nat.zero_le _), Pi.zero_apply, mul_zero, delta, hz', hz, add_zero]
    | succ n ih =>
      obtain ⟨f, K, hfb, hkb, hf, he⟩ := hpp Ψ q hb' hΨ
      obtain ⟨Γ, M, hΓ, hΓb, hΓz, hM, he'⟩ := H.lower_step hs hΨ hd hb' hf hkb he
      obtain ⟨g, L, hg⟩ := ih Γ hΓ hΓb hΓz
      exact combine hfb hM hf he' hg
  obtain ⟨f, K, h⟩ := main (q + 1) Φ hb hb (hΦ _ (Finset.mem_singleton_self _))
  exact ⟨f, K, h.f_bound, h.k_bound, h.cycle, h.eq⟩

end Lift

end TopologyByExample.OpenProblems.Schauder.Tate.Complex

end
end _Consolidated_012

-- Source: TbeOp0049/TateProjection.lean
section _Consolidated_013

/-!
# Projection of a cocycle to a symmetric pairing

The induced cochain on pairs of representatives is symmetric. Choose a triangular
part to write it as a square modulo the coboundary of a bilinear cochain.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {s : Set I}

namespace Lift

variable (H : C.Lift s)

/-- Projection onto ordinary cocycles on the patch. -/
def r (f : I → F) (i : I) := f i + H.u (C.d f) i

theorem d_r (f : I → F) {i : I} (hi : i ∈ s) : C.d (H.r f) i = 0 := by
  unfold r
  rw [C.d_add, H.dud f hi, CharTwo.add_self_eq_zero]

theorem r_eq {f : I → F} (hf : ∀ i ∈ s, C.d f i = 0) (i : I) : H.r f i = f i := by
  unfold r
  exact (congrArg (f i + ·) (ev_zero (f := C.d f) (x := H.h i)
    fun j hj ↦ hf j (H.higher i j hj).1)).trans (add_zero _)

theorem r_ev (f : I → F) (i : I) :
    H.r f i = ev f (e i + lin C.bd (H.h i)) := by
  unfold r u d ev lin
  rw [map_add, Finsupp.linearCombination_linearCombination]
  simp only [e, Finsupp.linearCombination_single, smul_eq_mul, one_mul]

theorem r_zero (hs : C.Closed s) {f : I → F} {i : I} (hi : i ∈ s)
    (hf : ∀ j ∈ s, C.deg j = C.deg i → f j = 0) : H.r f i = 0 := by
  unfold r
  rw [hf i hi rfl, zero_add]
  refine ev_zero fun j hj ↦ C.d_zero fun k hk ↦ ?_
  obtain ⟨hjs, hjd⟩ := H.higher i j hj
  exact hf k (hs j hjs k hk) (Nat.succ.inj ((C.lower _ _ hk).trans hjd))

theorem r_comm (K : I → I → F) (i j : I) :
    H.r (fun x ↦ H.r (K x) j) i = H.r (fun y ↦ H.r (fun x ↦ K x y) i) j := by
  simp only [r_ev]
  exact ev_comm K _ _

/-- Apply the projection onto ordinary cocycles in each argument. -/
def rr (K : I → I → F) (i j : I) := H.r (fun x ↦ H.r (K x) j) i

theorem rr_add (K L : I → I → F) (i j : I) :
    H.rr (fun x y ↦ K x y + L x y) i j = H.rr K i j + H.rr L i j := by
  unfold rr r u d
  simp only [show ∀ (v : I → F), Finsupp.linearCombination F v = ev v from fun _ ↦ rfl, ev_add]
  ac_rfl

theorem rr_mul (f g : I → F) (i j : I) :
    H.rr (fun x y ↦ f x * g y) i j = H.r f i * H.r g j := by
  unfold rr
  simp only [r_ev, mul_ev, ev_mul]

theorem delta_rr (K : I → I → F) {i j : I} (hi : i ∈ s) (hj : j ∈ s) :
    C.delta (H.rr K) i j = H.rr K i j + H.rr K j i := by
  have h₁ : C.d (fun x ↦ H.rr K x j) i = 0 := H.d_r _ hi
  have h₂ : C.d (H.rr K i) j = 0 := by
    have he : H.rr K i = fun y ↦ H.r (fun z ↦ H.r (fun x ↦ K x z) i) y :=
      funext fun y ↦ H.r_comm K i y
    rw [he]
    exact H.d_r _ hj
  rw [delta, h₁, h₂, zero_add, zero_add]

theorem rr_zero (hs : C.Closed s) {K : I → I → F} {i j : I} (hi : i ∈ s)
    (hj : j ∈ s) (hk : ∀ x ∈ s, ∀ y ∈ s, C.deg x = C.deg i → C.deg y = C.deg j →
      K x y = 0) : H.rr K i j = 0 :=
  H.r_zero hs hi fun x hx hxd ↦ H.r_zero hs hj fun y hy hyd ↦ hk x hx y hy hxd hyd

theorem rr_pp (K : I → I → F) (i j : I) :
    H.rr (H.pp K) i j = H.pp K i j := by
  have h₁ (x : I) : H.r (H.pp K x) j = H.pp K x j := by
    apply H.r_eq
    intro y hy
    have he : H.pp K x = fun y ↦ H.p (fun z ↦ H.p (fun a ↦ K a z) x) y :=
      funext fun y ↦ H.p_comm K x y
    rw [he]
    exact H.d_p _ hy
  unfold rr
  simp only [h₁]
  exact H.r_eq (fun x hx ↦ H.d_p _ hx) i

theorem pp_add (K L : I → I → F) (i j : I) :
    H.pp (fun x y ↦ K x y + L x y) i j = H.pp K i j + H.pp L i j := by
  unfold pp
  simp only [p_ev, ev_add]

theorem pp_zero (hs : C.Closed s) {K : I → I → F} {i j : I} (hi : i ∈ s)
    (hj : j ∈ s) (hk : ∀ x ∈ s, ∀ y ∈ s, K x y = 0) : H.pp K i j = 0 :=
  H.p_zero hs hi fun x hx _ ↦ H.p_zero hs hj fun y hy _ ↦ hk x hx y hy

theorem pp_swap (K : I → I → F) (i j : I) :
    H.pp (fun x y ↦ K y x) i j = H.pp K j i :=
  (H.p_comm K j i).symm

theorem pp_symm (hs : C.Closed s) {K : I → I → F}
    (hk : ∀ i ∈ s, ∀ j ∈ s, C.delta K i j = 0) {i j : I} (hi : i ∈ s)
    (hj : j ∈ s) : H.pp K i j = H.pp K j i := by
  have h₁ : H.pp (fun x y ↦ C.d (fun z ↦ K z y) x) i j = 0 := by
    unfold pp
    rw [H.p_comm (fun x y ↦ C.d (fun z ↦ K z y) x)]
    exact H.p_zero hs hj fun _ _ _ ↦ H.p_d _ hi
  have h₂ : H.pp (fun x y ↦ C.d (K x) y) i j = 0 :=
    H.p_zero hs hi fun _ _ _ ↦ H.p_d _ hj
  have h := H.pp_zero hs hi hj hk
  unfold delta at h
  rw [H.pp_add, H.pp_add, H.pp_add, h₁, h₂, zero_add, zero_add, H.pp_swap K i j] at h
  exact CharTwo.add_eq_zero.mp h

end Lift

end TopologyByExample.OpenProblems.Schauder.Tate.Complex

end
end _Consolidated_013

-- Source: TbeOp0049/Squares.lean
section _Consolidated_014

/-!
# Reduction to a symmetric map on a finite union of squares

Given a mean and nested open sets, its restriction to finitely many squares near the
diagonal takes values in the larger open set. Subdivision reduces local vanishing
to a degree bound for the diagonal of such a symmetric map on small singular cycles.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set Function Convexity Filter Topology

variable {X : Type} [TopologicalSpace X]

/-- Pairs of points having a common label. -/
def Squares {ι P : Type} (A : ι → Set P) : Set (P × P) :=
  {p | ∃ i, p.1 ∈ A i ∧ p.2 ∈ A i}

/-- For each finite cover, does the diagonal of a symmetric map on the corresponding
union of squares kill small mod-two cycles in all sufficiently high degrees?
No bound uniform in the spaces or the cover is requested. -/
def SquareVanishing : Prop :=
  ∀ (P Y : Type) [TopologicalSpace P] [TopologicalSpace Y] [CompactSpace P] [T2Space P],
    ∀ (ι : Type) [Finite ι] (A : ι → Set P), (∀ i, IsOpen (A i)) →
      (∀ x, ∃ i, x ∈ A i) →
      ∀ (m : C(Squares A, Y)) (g : C(P, Y)),
        (∀ p q : Squares A, p.val.swap = q.val → m p = m q) →
        (∀ (x : P) (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x) →
        ∃ N, ∀ n ≥ N, ∀ c : ConcreteChain (ZMod 2) P n, Cycle c →
          OnBasis (fun t : Sim P n ↦ ∃ i, range t ⊆ A i) c →
          ∃ b, concreteBoundary (ZMod 2) Y n b = concreteMapChain (ZMod 2) g n c

private theorem eventually_binary {R : Type} [Field R] {V W : Set X}
    (hv : IsOpen V) (hw : IsOpen W) (hc : V ∪ W = univ) {n : ℕ} (c : ConcreteChain R X n) :
    ∀ᶠ k in atTop, OnBasis (IsSmallSimplex V W) ((sdSingular R X n ^ k) c) := by
  obtain ⟨r, hr⟩ := exists_sdSingular_pow_small R hv hw hc c
  filter_upwards [eventually_ge_atTop r] with k hk
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [Nat.add_comm r j, pow_add, Module.End.mul_eq_comp, LinearMap.comp_apply]
  exact sdSingular_pow_preserves_small R _ hr

/-- Every cycle has a homologous representative small for a finite open cover
equipped with a closed shrinking. -/
theorem exists_small_cycle {R : Type} [Field R] {ι : Type} [Finite ι]
    (A K : ι → Set X) (ha : ∀ i, IsOpen (A i)) (hk : ∀ i, IsClosed (K i))
    (hka : ∀ i, K i ⊆ A i) (hc : ∀ x, ∃ i, x ∈ K i)
    {n : ℕ} (c : ConcreteChain R X n) (hz : Cycle c) :
    ∃ d : ConcreteChain R X n, Cycle d ∧
      OnBasis (fun t : Sim X n ↦ ∃ i, range t ⊆ A i) d ∧
      ∃ e, c = d + concreteBoundary R X n e := by
  have hu (i : ι) : A i ∪ (K i)ᶜ = univ := by
    rw [eq_univ_iff_forall]
    exact fun _ ↦ or_iff_not_imp_right.mpr fun h ↦ hka i (not_not.mp h)
  obtain ⟨k, h⟩ := (eventually_all.mpr fun i ↦
    eventually_binary (ha i) (hk i).isOpen_compl (hu i) c).exists
  refine ⟨(sdSingular R X n ^ k) c, ?_, ?_, homotopySingularIter R X n k c, ?_⟩
  · cases n with
    | zero => trivial
    | succ n =>
      change concreteBoundary R X n c = 0 at hz
      rw [Cycle, ← LinearMap.comp_apply, concreteBoundary_comp_sdSingular_pow,
        LinearMap.comp_apply, hz, map_zero]
  · intro t ht
    let u := StdSimplex.single (R := ℝ) (0 : Fin (n + 1))
    obtain ⟨i, hi⟩ := hc (t u)
    exact ⟨i, (h i t ht).resolve_right fun hn ↦ hn (mem_range_self u) hi⟩
  · cases n with
    | zero => simp only [sdSingular_zero, Module.End.id_pow, LinearMap.id_coe, id_eq,
        Nat.reduceAdd, homotopySingularIter, homotopySingular_zero, LinearMap.comp_id,
        Finset.sum_const_zero, LinearMap.zero_apply, map_zero, add_zero]
    | succ n =>
      change concreteBoundary R X n c = 0 at hz
      have he := LinearMap.congr_fun (homotopySingularIter_identity R X n k) c
      simp only [LinearMap.add_apply, LinearMap.comp_apply, hz, map_zero, add_zero,
        LinearMap.sub_apply, LinearMap.id_apply] at he
      rw [he]
      abel

private theorem squares_cover {X P : Type} [TopologicalSpace X] [TopologicalSpace P]
    [T2Space P] [CompactSpace P] (f : P × P → X) (hf : Continuous f)
    {V : Set X} (hv : IsOpen V) (hd : ∀ x, f (x, x) ∈ V) :
    ∃ (ι : Type) (_ : Finite ι) (A K : ι → Set P),
      (∀ i, IsOpen (A i)) ∧ (∀ i, IsClosed (K i)) ∧
      (∀ i, K i ⊆ A i) ∧ (∀ x, ∃ i, x ∈ K i) ∧ MapsTo f (Squares A) V := by
  have h (x : P) : ∃ A B : Set P, IsOpen A ∧ IsOpen B ∧ x ∈ B ∧
      closure B ⊆ A ∧ A ×ˢ A ⊆ f ⁻¹' V := by
    obtain ⟨U, W, hu, hw, hx, hy, h⟩ :=
      isOpen_prod_iff.mp (hv.preimage hf) x x (hd x)
    obtain ⟨B, hb, hxb, hsub⟩ := normal_exists_closure_subset isClosed_singleton
      (hu.inter hw) (singleton_subset_iff.mpr ⟨hx, hy⟩)
    exact ⟨U ∩ W, B, hu.inter hw, hb, hxb rfl, hsub, fun _ hz ↦ h ⟨hz.1.1, hz.2.2⟩⟩
  choose A B ha hb hx hba hm using h
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover B hb
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨s, inferInstance, fun i ↦ A i, fun i ↦ closure (B i),
    fun i ↦ ha i, fun _ ↦ isClosed_closure, fun i ↦ hba i, ?_, ?_⟩
  · intro x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨⟨i, hi⟩, subset_closure hxi⟩
  · rintro p ⟨i, hi⟩
    exact hm i hi

/-- The finite-square problem implies the required high-degree vanishing for every
compact Hausdorff space with a continuous mean. -/
theorem localVanishing_of_squareVanishing [T2Space X] [CompactSpace X]
    (h : SquareVanishing) (m : X × X → X) (hm : Continuous m)
    (hd : ∀ x, m (x, x) = x) (hs : ∀ x y, m (x, y) = m (y, x)) :
    LocalVanishing (ZMod 2) X := by
  intro U V _ hv huv
  let P := closure U
  have : CompactSpace P := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let f : P × P → X := fun p ↦ m (p.1.val, p.2.val)
  have hf : Continuous f := by unfold f; fun_prop
  have hv' (x : P) : f (x, x) ∈ V := by simpa [f, hd] using huv x.property
  obtain ⟨ι, hι, A, K, ha, hk, hka, hc, hf'⟩ := squares_cover f hf hv hv'
  let M : C(Squares A, V) := ⟨fun p ↦ ⟨f p, hf' p.property⟩,
    (hf.comp continuous_subtypeVal).subtype_mk _⟩
  let g : C(P, V) := ⟨fun x ↦ ⟨x, huv x.property⟩, continuous_subtypeVal.subtype_mk _⟩
  have hsym (p q : Squares A) (hp : p.val.swap = q.val) : M p = M q := by
    apply Subtype.ext
    change f p = f q
    rw [← hp]
    exact hs _ _
  obtain ⟨N, hn⟩ := h P V ι A ha
    (fun x ↦ (hc x).imp fun i hi ↦ hka i hi) M g hsym (fun x _ ↦ Subtype.ext (hd x))
  refine ⟨N, fun n hN c hcu hz ↦ ?_⟩
  obtain ⟨d, hd', hdz⟩ := inc_lift (hcu.mono (show U ⊆ P from subset_closure)) hz
  obtain ⟨a, haz, hsmall, e, he⟩ := exists_small_cycle A K ha hk hka hc d hdz
  obtain ⟨b, hb⟩ := hn n hN a haz hsmall
  refine ⟨_, inc_support V (b + concreteMapChain (ZMod 2) g (n + 1) e), ?_⟩
  rw [push_boundary, map_add, hb, push_boundary, ← map_add, ← he,
    ← LinearMap.comp_apply, ← concreteMapChain_comp]
  exact hd'

end TopologyByExample.OpenProblems.Schauder

end
end _Consolidated_014

-- Source: TbeOp0049/TateSingle.lean
section _Consolidated_015

/-!
# A square representative on one patch

Split a symmetric pairing into a square and an alternating pairing. A triangular
half of the latter can be projected onto the ordinary cocycles in both variables
without increasing filtration.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {s : Set I}

namespace Lift

variable (H : C.Lift s)

private theorem triangular (A : I → I → F)
    (hsymm : ∀ i ∈ s, ∀ j ∈ s, A i j = A j i) :
    ∃ K : I → I → F,
      (∀ i j, A i j = 0 → A i i * A j j = 0 → K i j = 0) ∧
      ∀ i ∈ s, ∀ j ∈ s, A i j = A i i * A j j + (K i j + K j i) := by
  classical
  let K (i j : I) : F := if WellOrderingRel i j then A i j + A i i * A j j else 0
  refine ⟨K, fun i j hij hd ↦ by simp only [hij, hd, add_zero, ite_self, K], fun i hi j hj ↦ ?_⟩
  rcases trichotomous_of WellOrderingRel i j with h|rfl|h
  · have hn := asymm h
    simp only [K, ite_eq_left h, ite_eq_right hn, add_zero, CharTwo.add_cancel_left,
      add_comm (A i j)]
  · have hid : ∀ x : F, x * x = x := by decide
    simp only [hid, CharTwo.add_self_eq_zero, add_zero]
  · have hn := asymm h
    simp only [K, ite_eq_left h, ite_eq_right hn, zero_add]
    rw [hsymm j hj i hi, mul_comm (A j j), add_comm (A i j), CharTwo.add_cancel_left]

theorem rr_congr (hs : C.Closed s) {K L : I → I → F} {i j : I} (hi : i ∈ s)
    (hj : j ∈ s) (hk : ∀ x ∈ s, ∀ y ∈ s, K x y = L x y) : H.rr K i j = H.rr L i j := by
  rw [← CharTwo.add_eq_zero, ← H.rr_add]
  exact H.rr_zero hs hi hj fun x hx y hy _ _ ↦ CharTwo.add_eq_zero.mpr (hk x hx y hy)

theorem rr_swap (K : I → I → F) (i j : I) :
    H.rr (fun x y ↦ K y x) i j = H.rr K j i :=
  (H.r_comm K j i).symm

/-- A cocycle on a single square becomes a square up to a coboundary after
projection onto the ordinary homology representatives. -/
theorem split_pp (hs : C.Closed s) (Φ : I → I → F) (q : ℕ)
    (hq : ∀ i j, q < C.deg i + C.deg j → Φ i j = 0)
    (hΦ : ∀ i ∈ s, ∀ j ∈ s, C.delta Φ i j = 0) :
    ∃ (f : I → F) (K : I → I → F),
      (∀ i, q < 2 * C.deg i → f i = 0) ∧
      (∀ i j, q < C.deg i + C.deg j → K i j = 0) ∧
      (∀ i ∈ s, C.d f i = 0) ∧
      (∀ i ∈ s, ∀ j ∈ s, H.pp Φ i j = f i * f j + C.delta K i j) := by
  classical
  have hp (i : I) (hi : i ∈ s) (j : I) (hj : j ∈ s)
      (h : q < C.deg i + C.deg j) : H.pp Φ i j = 0 := by
    refine H.p_zero hs hi fun x _ hx ↦ H.p_zero hs hj fun y _ hy ↦ hq x y ?_
    rwa [hx, hy]
  obtain ⟨K, hK, ht⟩ := triangular (s := s) (H.pp Φ)
    (fun _ hi _ hj ↦ H.pp_symm hs hΦ hi hj)
  let f (x : I) := H.pp Φ x x
  let g := s.indicator (H.r f)
  let L (i j : I) := if i ∈ s ∧ j ∈ s then H.rr K i j else 0
  have he (i : I) (hi : i ∈ s) : g i = H.r f i := Set.indicator_of_mem hi _
  have hl (i : I) (hi : i ∈ s) (j : I) (hj : j ∈ s) : L i j = H.rr K i j :=
    ite_eq_left ⟨hi, hj⟩
  refine ⟨g, L, ?_, ?_, ?_, ?_⟩
  · intro i h
    by_cases hi : i ∈ s
    · rw [he i hi]
      exact H.r_zero hs hi fun j hj hd ↦ hp j hj j hj (by omega)
    exact Set.indicator_of_notMem hi _
  · intro i j h
    by_cases hmem : i ∈ s ∧ j ∈ s
    · rw [hl i hmem.1 j hmem.2]
      refine H.rr_zero hs hmem.1 hmem.2 fun x hx y hy hxd hyd ↦
        hK x y (hp x hx y hy (by omega)) ?_
      by_cases hxx : q < C.deg x + C.deg x
      · rw [hp x hx x hx hxx, zero_mul]
      · rw [hp y hy y hy (by omega), mul_zero]
    exact ite_eq_right hmem
  · intro i hi
    exact (C.d_congr (f := g) (g := H.r f) fun j hj ↦ he j (hs i hi j hj)).trans (H.d_r f hi)
  · intro i hi j hj
    rw [he i hi, he j hj, C.delta_congr hs hl hi hj, H.delta_rr K hi hj,
      ← H.rr_pp Φ i j, H.rr_congr (L := fun x y ↦ f x * f y + (K x y + K y x)) hs hi hj ht,
      H.rr_add, H.rr_mul, H.rr_add, H.rr_swap K i j]

end Lift

end TopologyByExample.OpenProblems.Schauder.Tate.Complex

end
end _Consolidated_015

-- Source: TbeOp0049/Singular.lean
section _Consolidated_016

/-!
# Higher diagonals and singular chains

An ordered tuple in the vertex set of a standard simplex gives an affine map into
that simplex. Evaluating the tuple operations along singular simplices gives a chain
map for the transposition differential.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Convexity
open Tate (F)

variable {I J K X : Type} [TopologicalSpace X]

/-- Composition of pushforwards. -/
theorem push_push (g : J → K) (f : I → J) (c : Chains I) :
    push g (push f c) = push (g ∘ f) c := by
  refine chainsInduction (P := fun x ↦ push g (push f x) = push (g ∘ f) x) c
    (by simp only [map_zero]) (fun a b ha hb ↦ by simp only [map_add, ha, hb]) (by simp)

/-- Evaluate a cochain after pushing forward the chain. -/
theorem form_push (g : J → F) (f : I → J) (c : Chains I) :
    form g (push f c) = form (g ∘ f) c := by
  refine chainsInduction (P := fun x ↦ form g (push f x) = form (g ∘ f) x) c
    (by simp only [map_zero]) (fun a b ha hb ↦ by simp only [map_add, ha, hb]) (by simp)

/-- The generating simplex on an ordinal. -/
def top (n : ℕ) := pack n (id : Fin (n + 1) → _)

/-- The ungraded singular basis. -/
abbrev Sx (X : Type) [TopologicalSpace X] := Σ n, Sim X n

/-- Evaluate a tuple by the affine map given by its vertices. -/
def ev {n : ℕ} (σ : Sim X n) (s : Face (Fin (n + 1))) : Sx X :=
  ⟨dim s, σ.comp ⟨StdSimplex.map (unpack s), StdSimplex.continuous_map ℝ _⟩⟩

@[simp]
theorem ev_pack {n : ℕ} (σ : Sim X n) (m : ℕ) (u : Fin (m + 1) → Fin (n + 1)) :
    ev σ (pack m u) = ⟨m, σ.comp ⟨StdSimplex.map u, StdSimplex.continuous_map ℝ _⟩⟩ := by
  let f : (Σ k : ℕ, Fin (k + 1) → Fin (n + 1)) → Sx X :=
    fun p ↦ ⟨p.1, σ.comp ⟨StdSimplex.map p.2, StdSimplex.continuous_map ℝ _⟩⟩
  exact congrArg f (unpack_pack m u)

@[simp]
theorem ev_top {n : ℕ} (σ : Sim X n) : ev σ (top n) = ⟨n, σ⟩ := by
  rw [top, ev_pack]
  congr 1
  ext x
  simp only [ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_id]

/-- Evaluation after a change of vertices is evaluation in the induced simplex. -/
theorem ev_change {n m : ℕ} (σ : Sim X n) (u : Fin (m + 1) → Fin (n + 1))
    (s : Face (Fin (m + 1))) :
    ev σ (changeVerts u s) =
      ev (σ.comp ⟨StdSimplex.map u, StdSimplex.continuous_map ℝ _⟩) s := by
  rw [← pack_unpack s, changeVerts_pack, ev_pack, ev_pack]
  congr 1
  ext x
  simp only [ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_comp,
      ContinuousMap.comp_assoc]

/-- Forget the degree of a homogeneous chain. -/
def embed (X : Type) [TopologicalSpace X] (n : ℕ) :=
  push (Sigma.mk (β := Sim X) n)

/-- The singular boundary, with the zero map on vertices. -/
def bd (i : Sx X) := push (ev i.2) (boundaryGen (top i.1))

/-- The ungraded singular diagonal. -/
def D (i : Sx X) := push (Prod.map (ev i.2) (ev i.2)) (diagGen (top i.1))

/-- The boundary of an evaluated tuple. -/
theorem bd_ev {n : ℕ} (σ : Sim X n) (s : Face (Fin (n + 1))) :
    bd (ev σ s) = push (ev σ) (boundaryGen s) := by
  have h (m : ℕ) (u : Fin (m + 1) → Fin (n + 1)) :
      bd (ev σ (pack m u)) = push (ev σ) (boundaryGen (pack m u)) := by
    have he : changeVerts u (top m) = pack m u := by simp only [top, changeVerts_pack,
        CompTriple.comp_eq]
    rw [ev_pack]
    conv_rhs => rw [← he, ← push_boundaryGen, push_push]
    simp only [bd, Function.comp_def, ev_change]
  simpa only [pack_unpack] using h (dim s) (unpack s)

/-- The diagonal of an evaluated tuple. -/
theorem D_ev {n : ℕ} (σ : Sim X n) (s : Face (Fin (n + 1))) :
    D (ev σ s) = push (Prod.map (ev σ) (ev σ)) (diagGen s) := by
  have h (m : ℕ) (u : Fin (m + 1) → Fin (n + 1)) :
      D (ev σ (pack m u)) = push (Prod.map (ev σ) (ev σ)) (diagGen (pack m u)) := by
    have he : changeVerts u (top m) = pack m u := by simp only [top, changeVerts_pack,
        CompTriple.comp_eq]
    rw [ev_pack]
    conv_rhs => rw [← he, ← push_diagGen, push_push]
    simp only [D, Function.comp_def, Prod.map, ev_change]
    rfl
  simpa only [pack_unpack] using h (dim s) (unpack s)

/-- Modulo two the signs of the face maps disappear. -/
theorem bd_succ {n : ℕ} (σ : Sim X (n + 1)) :
    bd ⟨n + 1, σ⟩ = embed X n (concreteBoundary F X n (gen σ)) := by
  have h : (-1 : F) = 1 := by decide
  simp only [bd, top, boundaryGen_pack, embed, gen, concreteBoundary_single, h, one_pow,
    one_smul, map_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  change push _ (gen _) = push _ (gen _)
  simp only [CompTriple.comp_eq, push_gen, ev_pack, stdFaceMap]

theorem bd_zero (σ : Sim X 0) : bd ⟨0, σ⟩ = 0 := by
  simp only [bd, Nat.reduceAdd, top, pack, Fin.isValue, id_eq, boundaryGen, map_zero]

/-- The singular boundary commutes with forgetting the degree. -/
theorem bd_embed {n : ℕ} (c : ConcreteChain F X (n + 1)) :
    extend bd (embed X (n + 1) c) = embed X n (concreteBoundary F X n c) := by
  refine chainsInduction (P := fun x ↦ extend bd (embed X (n + 1) x) =
    embed X n (concreteBoundary F X n x)) c (by simp only [map_zero])
    (fun a b ha hb ↦ by simp only [map_add, ha, hb]) ?_
  intro s
  rw [embed, push_gen, extend_gen, bd_succ]

theorem bd_sq (i : Sx X) : extend bd (bd i) = 0 := by
  rcases i with ⟨_ | _ | n, σ⟩
  · rw [bd_zero, map_zero]
  · rw [bd_succ]
    generalize concreteBoundary F X 0 (gen σ) = c
    exact chainsInduction (P := fun x ↦ extend bd (embed X 0 x) = 0) c
      (by simp) (fun a b ha hb ↦ by simp [ha, hb]) (by simp [embed, bd_zero])
  · rw [bd_succ, bd_embed, ← LinearMap.comp_apply (concreteBoundary _ _ _),
       concreteBoundary_comp_concreteBoundary,
      LinearMap.zero_apply, map_zero]

/-- The singular complex of simplices supported in a subset. -/
def patch (U : Set X) : Set (Sx X) := {i | Set.range i.2 ⊆ U}

/-- Evaluating any tuple preserves membership in a patch. -/
theorem ev_patch {U : Set X} {n : ℕ} {σ : Sim X n} (h : (⟨n, σ⟩ : Sx X) ∈ patch U)
    (s : Face (Fin (n + 1))) : ev σ s ∈ patch U := by
  rintro _ ⟨x, rfl⟩
  exact h (Set.mem_range_self _)

theorem bd_support (i j : Sx X) (h : bd i j ≠ 0) :
    j.1 + 1 = i.1 ∧ ∀ U, i ∈ patch U → j ∈ patch U := by
  classical
  rcases i with ⟨_ | n, σ⟩
  · simp only [bd_zero, Finsupp.coe_zero, Pi.zero_apply, ne_eq, not_true_eq_false] at h
  rw [bd, top, boundaryGen_pack, map_sum] at h
  obtain ⟨u, -, hu⟩ := Finset.exists_ne_zero_of_sum_ne_zero
    (show ∑ u, push (ev σ) (gen (pack n (id ∘ Fin.succAbove u))) j ≠ 0 from
      by simpa only [Finsupp.coe_finsetSum, Finset.sum_apply] using h)
  rw [push_gen] at hu
  have he : j = ev σ (pack n (id ∘ Fin.succAbove u)) :=
    carried_gen (P := fun k ↦ k = _) rfl j hu
  rw [he]
  exact ⟨by simp, fun _ hi ↦ ev_patch hi _⟩

/-- The ungraded singular chain complex with its degree function. -/
def sing (X : Type) [TopologicalSpace X] : Tate.Complex (Sx X) where
  deg := Sigma.fst
  bd := bd
  lower i j h := (bd_support i j h).1
  sq := bd_sq

/-- Patches are subcomplexes. -/
theorem closed_patch (U : Set X) : (sing X).Closed (patch U) :=
  fun i hi j hj ↦ (bd_support i j hj).2 U hi


/-- A cochain evaluated on an extended map. -/
theorem form_extend (f : J → F) (v : I → Chains J) (c : Chains I) :
    form f (extend v c) = form (fun i ↦ form f (v i)) c :=
  Finsupp.linearCombination_linearCombination F f v c

/-- Evaluation of a sum. -/
theorem form_add (f g : I → F) (c : Chains I) :
    form (fun i ↦ f i + g i) c = form f c + form g c := by
  refine chainsInduction (P := fun x ↦ form (fun i ↦ f i + g i) x = form f x + form g x)
    c (by simp) (fun a b ha hb ↦ by simp [ha, hb]; ac_rfl) (by simp)

/-- A cochain vanishing on the support of a chain evaluates to zero. -/
theorem form_zero {f : I → F} {c : Chains I} (h : ∀ i, c i ≠ 0 → f i = 0) :
    form f c = 0 := by
  rw [form_congr (g := fun _ ↦ 0) h]
  simp only [form, Finsupp.linearCombination_apply, smul_eq_mul, mul_zero, Finsupp.sum_fun_zero]

/-- Pull a cochain on pairs of simplices back along the higher diagonal. -/
def pull (k : Sx X → Sx X → F) (i : Sx X) :=
  form (fun p ↦ k p.1 p.2) (D i)

/-- Pullback commutes with the respective coboundaries. -/
theorem pull_delta (k : Sx X → Sx X → F) (i : Sx X) :
    pull ((sing X).delta k) i = (sing X).d (pull k) i := by
  rcases i with ⟨n, σ⟩
  let g : Face (Fin (n + 1)) × Face (Fin (n + 1)) → F :=
    fun p ↦ k (ev σ p.1) (ev σ p.2)
  have h (s t : Face (Fin (n + 1))) :
      (sing X).delta k (ev σ s) (ev σ t) = form g (delta _ (gen (s, t))) := by
    change form _ (bd _) + form _ (bd _) + _ + _ = _
    rw [bd_ev, bd_ev, form_push, form_push, delta_gen]
    simp only [map_add, right, left, form_extend, form_gen]
    rfl
  have h' (s : Face (Fin (n + 1))) : pull k (ev σ s) = form g (diagGen s) := by
    rw [pull, D_ev, form_push]
    rfl
  change form _ (push _ (diagGen (top n))) = form _ (push _ (boundaryGen (top n)))
  rw [form_push, form_push]
  calc
    _ = form g (delta _ (diagGen (top n))) := by
      rw [delta, form_extend]
      refine form_congr fun ⟨s,t⟩ _ ↦ ?_
      change (sing X).delta k (ev σ s) (ev σ t) = _
      simpa only [delta, extend_gen] using h s t
    _ = _ := by
      rw [delta_diagGen, diag, form_extend]
      refine form_congr fun s _ ↦ ?_
      change _ = pull k (ev σ s)
      exact (h' s).symm

/-- Pullback preserves sums. -/
theorem pull_add (k l : Sx X → Sx X → F) (i : Sx X) :
    pull (fun s t ↦ k s t + l s t) i = pull k i + pull l i := by
  unfold pull
  rw [form_add (fun p : Sx X × Sx X ↦ k p.1 p.2) (fun p ↦ l p.1 p.2)]

/-- Pullback to a patch depends only on values on the corresponding square. -/
theorem pull_congr {U : Set X} {i : Sx X} (hi : i ∈ patch U)
    {k l : Sx X → Sx X → F}
    (h : ∀ s ∈ patch U, ∀ t ∈ patch U, k s t = l s t) : pull k i = pull l i := by
  rw [pull, pull, D, form_push, form_push]
  exact form_congr fun p _ ↦ h _ (ev_patch hi p.1) _ (ev_patch hi p.2)

/-- At the lowest possible degree of a cocycle the pulled-back square is the
cocycle itself, since all off-diagonal terms contain a proper face. -/
theorem pull_square_low {U : Set X} {i : Sx X} (hi : i ∈ patch U)
    (f : Sx X → F) (h : ∀ j ∈ patch U, j.1 < i.1 → f j = 0) :
    pull (fun s t ↦ f s * f t) i = f i := by
  rcases i with ⟨n, σ⟩
  obtain ⟨d, hd, hl⟩ := diagGen_decomposition (top n)
  rw [pull, D, hd, map_add, map_add, push_gen, form_gen, form_push]
  simp only [Prod.map, ev_top]
  have h' (s : Face (Fin (n + 1))) (hs : dim s < dim (top n)) :
      f (ev σ s) = 0 := h _ (ev_patch hi s) (by simpa [top, ev] using hs)
  rw [form_zero (c := d) (f := _) ?_, add_zero]
  · exact (by decide : ∀ x : F, x * x = x) _
  rintro ⟨a,b⟩ hp
  change f (ev σ a) * f (ev σ b) = 0
  rcases (hl _ hp).2.2.2 with ha | hb
  · rw [h' a ha, zero_mul]
  rw [h' b hb, mul_zero]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_016

-- Source: TbeOp0049/Splitting.lean
section _Consolidated_017

/-!
# A uniform filtration bound for a finite union of squares

Induct on the size of the cover. At each step solve the problem separately
on the last patch and on the union of the others. Then solve it once more on
the overlap, with the cover by the pairwise intersections. This gives one
bound for all degrees and all input cocycles.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} {C : Complex I} {Q R : Finset (Set I)} {r u : ℕ}
  {Φ K L : I → I → F} {f g : I → F}

private theorem Fits.local_eq (h : C.Fits Q r Φ f K) {s : Set I} (hs : s ∈ Q)
    (hc : C.Closed s) (hf : ∀ i ∈ s, g i = f i)
    (hk : ∀ i ∈ s, ∀ j ∈ s, L i j = K i j) :
    (∀ i ∈ s, C.d g i = 0) ∧
    (∀ i ∈ s, ∀ j ∈ s, Φ i j = g i * g j + C.delta L i j) := by
  constructor
  · intro i hi
    exact (C.d_congr (fun j hj ↦ hf j (hc _ hi j hj))).trans (h.cycle s hs i hi)
  · intro i hi j hj
    rw [hf i hi, hf j hj, C.delta_congr hc hk hi hj, h.eq s hs i hi j hj]

open scoped Classical in
/-- Representatives agreeing on each overlap glue without a further degree cost. -/
theorem Fits.join (h : C.Fits Q r Φ f K) {s : Set I} (h' : C.Fits {s} r Φ g L)
    (hQ : ∀ t ∈ Q, C.Closed t) (hc : C.Closed s)
    (hf : ∀ t ∈ Q, ∀ i ∈ t ∩ s, f i = g i)
    (hk : ∀ t ∈ Q, ∀ i ∈ t ∩ s, ∀ j ∈ t ∩ s, K i j = L i j) :
    ∃ F' M, C.Fits (insert s Q) r Φ F' M := by
  let F' := fun i ↦ if i ∈ s then g i else f i
  let M := fun i j ↦ if i ∈ s ∧ j ∈ s then L i j else K i j
  have he (t) (ht : t ∈ insert s Q) :
      (∀ i ∈ t, C.d F' i = 0) ∧
      (∀ i ∈ t, ∀ j ∈ t, Φ i j = F' i * F' j + C.delta M i j) := by
    rcases Finset.mem_insert.mp ht with rfl | ht'
    · exact h'.local_eq (Finset.mem_singleton_self _) hc
        (fun _ hi ↦ ite_eq_left hi) (fun _ hi _ hj ↦ ite_eq_left ⟨hi, hj⟩)
    refine h.local_eq ht' (hQ t ht') ?_ ?_
    · intro i hi
      unfold F'
      split
      · rename_i his
        exact (hf t ht' i ⟨hi, his⟩).symm
      rfl
    · intro i hi j hj
      unfold M
      split
      · rename_i his
        exact (hk t ht' i ⟨hi, his.1⟩ j ⟨hj, his.2⟩).symm
      rfl
  refine ⟨F', M, ?_, ?_, fun t ht ↦ (he t ht).1, fun t ht ↦ (he t ht).2⟩
  · intro i hi
    simp only [h'.f_bound i hi, h.f_bound i hi, ite_self, F']
  · intro i j hij
    simp only [h'.k_bound i j hij, h.k_bound i j hij, ite_self, M]

private theorem splits_fit (h : C.Splits Q r) (q : ℕ)
    (hb : ∀ i j, q < C.deg i + C.deg j → Φ i j = 0)
    (hd : ∀ t ∈ Q, ∀ i ∈ t, ∀ j ∈ t, C.delta Φ i j = 0) :
    ∃ f K, C.Fits Q (q + r) Φ f K := by
  obtain ⟨f, K, h₁, h₂, h₃, h₄⟩ := h Φ q hb hd
  exact ⟨f, K, h₁, h₂, h₃, h₄⟩

open scoped Classical in
/-- One induction step for the cover. -/
theorem splits_insert {Good : Set I → Prop} (hc : ∀ s, Good s → C.Closed s)
    (hinter : ∀ s t, Good s → Good t → Good (s ∩ t)) (hinj : C.Detects Good)
    {s : Set I} (hs : Good s) (hQ : ∀ t ∈ Q, Good t)
    (h₁ : C.Splits Q r) (h₂ : C.Splits {s} 0)
    (h₃ : C.Splits (Q.image (fun t ↦ t ∩ s)) u) :
    C.Splits (insert s Q) (r + u + 2) := by
  let P := Q.image (fun t ↦ t ∩ s)
  have hP (t) (ht : t ∈ P) : Good t := by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp ht
    exact hinter _ _ (hQ _ ha) hs
  have hsub (t) (ht : t ∈ P) : ∃ a ∈ Q, ∃ b ∈ ({s} : Finset _), t ⊆ a ∩ b := by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp ht
    exact ⟨a, ha, s, Finset.mem_singleton_self _, Set.Subset.rfl⟩
  intro Φ q hb hd
  obtain ⟨f, K, hA⟩ := splits_fit h₁ q hb
    (fun t ht ↦ hd t (Finset.mem_insert_of_mem ht))
  obtain ⟨g, L, hB⟩ := splits_fit h₂ q hb (by
    intro t ht
    obtain rfl := Finset.mem_singleton.mp ht
    exact hd _ (Finset.mem_insert_self _ _))
  have hB' := hB.mono (show q + 0 ≤ q + r from by omega)
  obtain ⟨f', K', hA', he⟩ := hA.match_cocycles hB' hinj P hP hsub
  obtain ⟨f'', K'', hA'', he', hk⟩ := hA'.match_primitives hB' h₃ hsub he
  have hm (t) (ht : t ∈ Q) : t ∩ s ∈ P := Finset.mem_image_of_mem _ ht
  obtain ⟨F', M, h⟩ := hA''.join (hB'.mono (by omega)) (fun t ht ↦ hc t (hQ t ht))
    (hc _ hs) (fun t ht ↦ he' _ (hm t ht)) (fun t ht ↦ hk _ (hm t ht))
  rw [show q + r + u + 2 = q + (r + u + 2) by omega] at h
  exact ⟨F', M, h.f_bound, h.k_bound, h.cycle, h.eq⟩

/-- Split a bounded cocycle over finitely many patches, with a degree cost
depending only on the family. -/
theorem exists_splits_of_singleton (C : Complex I)
    (hsingle : ∀ s : Set I, C.Closed s → C.Splits {s} 0)
    (Good : Set I → Prop) (hc : ∀ s, Good s → C.Closed s)
    (hinter : ∀ s t, Good s → Good t → Good (s ∩ t)) (hinj : C.Detects Good)
    (Q : Finset (Set I)) (hQ : ∀ s ∈ Q, Good s) : ∃ b : ℕ, C.Splits Q b := by
  classical
  induction Q using WellFounded.induction (measure Finset.card).wf with
  | h Q ih =>
    rcases Q.eq_empty_or_nonempty with rfl | hne
    · exact ⟨0, fun _ _ _ _ ↦ ⟨0, 0, by simp⟩⟩
    obtain ⟨s, hs⟩ := hne
    let A := Q.erase s
    have ha : A.card < Q.card := Finset.card_erase_lt_of_mem hs
    have hA (t) (ht : t ∈ A) : Good t := hQ t (Finset.mem_of_mem_erase ht)
    obtain ⟨r, hr⟩ := ih A ha hA
    let P := A.image (fun t ↦ t ∩ s)
    have hp : P.card < Q.card := Finset.card_image_le.trans_lt ha
    have hP (t) (ht : t ∈ P) : Good t := by
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp ht
      exact hinter _ _ (hA _ ha) (hQ _ hs)
    obtain ⟨u, hu⟩ := ih P hp hP
    have h := splits_insert hc hinter hinj (hQ _ hs) hA hr (hsingle _ (hc _ (hQ _ hs))) hu
    rw [show insert s A = Q from Finset.insert_erase hs] at h
    exact ⟨_, h⟩


/-- A single square requires no filtration allowance. -/
theorem splits_singleton (C : Complex I) (s : Set I) (hs : C.Closed s) :
    C.Splits {s} 0 := by
  obtain ⟨H⟩ := C.exists_lift s
  exact H.splits_of_pp hs (H.split_pp hs)

/-- The bounded external square splitting for finite families of patches. -/
theorem exists_splits (C : Complex I) (Good : Set I → Prop)
    (hc : ∀ s, Good s → C.Closed s) (hinter : ∀ s t, Good s → Good t → Good (s ∩ t))
    (hinj : C.Detects Good) (Q : Finset (Set I)) (hQ : ∀ s ∈ Q, Good s) :
    ∃ b : ℕ, C.Splits Q b :=
  C.exists_splits_of_singleton C.splits_singleton Good hc hinter hinj Q hQ

end TopologyByExample.OpenProblems.Schauder.Tate.Complex

end
end _Consolidated_017

-- Source: TbeOp0049/Detection.lean
section _Consolidated_018

/-!
# Detection of the external square

The lowest nonzero ordinary class survives pullback of its external square
along the higher diagonal. We work one degree at a time and keep the same
primitive on all the patches of a cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Tate (F)

variable {X : Type} [TopologicalSpace X]

/-- Patches from subsets are suitable for pulling back along the diagonal. -/
def Good (s : Set (Sx X)) := ∃ U, s = patch U

theorem good_closed (s : Set (Sx X)) (hs : Good s) : (sing X).Closed s := by
  obtain ⟨U, rfl⟩ := hs
  exact closed_patch U

theorem good_inter (s t : Set (Sx X)) (hs : Good s) (ht : Good t) : Good (s ∩ t) := by
  obtain ⟨U, rfl⟩ := hs
  obtain ⟨V, rfl⟩ := ht
  exact ⟨U ∩ V, Set.ext fun i ↦ Set.subset_inter_iff.symm⟩

/-- Square of a cochain on the product. -/
def sq (f : Sx X → F) (x y : Sx X) := f x * f y

/-- Correction term for a change of cocycle representative. -/
def corr (f t : Sx X → F) (x y : Sx X) :=
  t x * t y + (sing X).d t x * t y + f x * (sing X).d t y

theorem sq_add_d (f t : Sx X → F) (x y : Sx X)
    (hx : (sing X).d f x = 0) :
    sq (fun i ↦ f i + (sing X).d t i) x y =
      sq f x y + (sing X).delta (corr f t) x y := by
  unfold corr
  rw [(sing X).delta_add (fun i j ↦ t i * t j + (sing X).d t i * t j)
    (fun i j ↦ f i * (sing X).d t j), (sing X).delta_mul, (sing X).delta_primitive,
    hx, (sing X).d_d, zero_mul, mul_zero, zero_add, zero_add]
  simp only [sq, add_mul, mul_add]
  rw [mul_comm ((sing X).d t x) (f y)]
  grind

variable {Q : Finset (Set (Sx X))}

/-- In a degree range where the pulled-back square is a coboundary the original
cocycle is a coboundary in the same range. -/
theorem detects_low (hQ : ∀ s ∈ Q, Good s) (f L : Sx X → F)
    (hf : ∀ s ∈ Q, ∀ i ∈ s, (sing X).d f i = 0) (n : ℕ)
    (he : ∀ s ∈ Q, ∀ i ∈ s, i.1 < n → pull (sq f) i = (sing X).d L i) :
    ∃ t : Sx X → F, ∀ s ∈ Q, ∀ i ∈ s, i.1 < n → f i = (sing X).d t i := by
  induction n with
  | zero => exact ⟨0, fun _ _ _ _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ n ih =>
    obtain ⟨t, ht⟩ := ih fun s hs i hi h ↦ he s hs i hi (Nat.lt_succ_of_lt h)
    refine ⟨fun i ↦ t i + (L i + pull (corr f t) i), ?_⟩
    intro s hs i hi h
    obtain ⟨U, rfl⟩ := hQ s hs
    let f' := fun j ↦ f j + (sing X).d t j
    have hlow (j : Sx X) (hj : j ∈ patch U) (hji : j.1 < i.1) : f' j = 0 := by
      exact (congrArg (· + (sing X).d t j) (ht _ hs j hj (by omega))).trans
        (CharTwo.add_self_eq_zero _)
    have ha : pull (sq f') i = f' i := pull_square_low hi f' hlow
    have hb : pull (sq f') i =
        pull (fun x y ↦ sq f x y + (sing X).delta (corr f t) x y) i :=
      pull_congr hi fun x hx y _ ↦ sq_add_d f t x y (hf _ hs x hx)
    rw [ha, pull_add, pull_delta, he _ hs i hi h] at hb
    rw [(sing X).d_add t (fun j ↦ L j + pull (corr f t) j), (sing X).d_add,
      ← hb]
    dsimp only [f']
    rw [add_left_comm, CharTwo.add_self_eq_zero, add_zero]

/-- A bounded cocycle whose pulled-back square is a coboundary through its last
possible degree is exact. -/
theorem detects_through (hQ : ∀ s ∈ Q, Good s) (f L : Sx X → F)
    (hf : ∀ s ∈ Q, ∀ i ∈ s, (sing X).d f i = 0) (n : ℕ)
    (hb : ∀ i, n ≤ i.1 → f i = 0)
    (he : ∀ s ∈ Q, ∀ i ∈ s, i.1 < n → pull (sq f) i = (sing X).d L i) :
    ∃ t : Sx X → F, ∀ s ∈ Q, ∀ i ∈ s, f i = (sing X).d t i := by
  obtain ⟨t, ht⟩ := detects_low hQ f L hf n he
  refine ⟨fun i ↦ if i.1 + 1 < n then t i else 0, ?_⟩
  intro s hs i hi
  by_cases h : i.1 < n
  · rw [ht s hs i hi h]
    exact (sing X).d_congr fun j hj ↦ (ite_eq_left (show j.1 + 1 < n from
      ((bd_support i j hj).1.trans_lt h))).symm
  rw [hb i (le_of_not_gt h)]
  exact ((sing X).d_zero fun j hj ↦ ite_eq_right fun hj' ↦ h
    (((bd_support i j hj).1.symm).trans_lt hj')).symm

/-- Detection on an arbitrary finite union of patches. -/
theorem sing_detects (X : Type) [TopologicalSpace X] : (sing X).Detects Good := by
  intro Q hQ f k q hb hf he
  apply detects_through hQ f (pull k) hf (q + 1) hb
  intro s hs i hi _
  obtain ⟨U, rfl⟩ := hQ s hs
  rw [← pull_delta]
  exact pull_congr hi (he _ hs)

/-- The pullback of a square of a coboundary is a coboundary. -/
theorem exact_pull {f t : Sx X → F} (hQ : ∀ s ∈ Q, Good s)
    (h : ∀ s ∈ Q, ∀ i ∈ s, f i = (sing X).d t i) :
    ∃ L, ∀ s ∈ Q, ∀ i ∈ s, pull (sq f) i = (sing X).d L i := by
  refine ⟨pull (fun x y ↦ t x * t y + (sing X).d t x * t y), ?_⟩
  intro s hs i hi
  obtain ⟨U, rfl⟩ := hQ s hs
  rw [← pull_delta]
  apply pull_congr hi
  intro x hx y hy
  rw [sq, h _ hs x hx, h _ hs y hy, (sing X).delta_primitive]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_018

-- Source: TbeOp0049/Tuple.lean
section _Consolidated_019

/-!
# Cones and recursion on boundaries

The complex of nonempty tuples and the tensor product of two such complexes
have a natural dimension filtration. We build chains recursively on their
boundaries, using the elementary contraction to a vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Tate (F)

variable {I J K α β : Type}

/-- Commuting a linear map with extension of generators. -/
theorem map_extend (L : Chains J →ₗ[F] Chains K) (v : I → Chains J) (c : Chains I) :
    L (extend v c) = extend (fun i ↦ L (v i)) c := by
  refine chainsInduction (P := fun x ↦ L (extend v x) = extend (fun i ↦ L (v i)) x) c
    (by simp only [map_zero]) (fun a b ha hb ↦ by simp only [map_add, ha, hb]) (by simp)

/-- Extension applied after a change of generators. -/
theorem extend_push (v : J → Chains K) (f : I → J) (c : Chains I) :
    extend v (push f c) = extend (v ∘ f) c := by
  refine chainsInduction (P := fun x ↦ extend v (push f x) = extend (v ∘ f) x) c
    (by simp only [map_zero]) (fun a b ha hb ↦ by simp only [map_add, ha, hb]) (by simp)

/-- Agreement on the support suffices for linear extensions. -/
theorem extend_congr {v w : I → Chains J} {c : Chains I}
    (h : ∀ i, c i ≠ 0 → v i = w i) : extend v c = extend w c :=
  agree (fun i hi ↦ by rw [extend_gen, extend_gen, h i hi])

/-- Extend a sum pointwise. -/
theorem extend_add (v w : I → Chains J) (c : Chains I) :
    extend (fun i ↦ v i + w i) c = extend v c + extend w c := by
  refine chainsInduction (P := fun x ↦ extend (fun i ↦ v i + w i) x =
    extend v x + extend w x) c (by simp) (fun a b ha hb ↦ by simp [ha, hb]; ac_rfl) (by simp)

/-- Define a family of chains by a recursion on the boundary. -/
theorem rec_exists (C : Tate.Complex I) (step : I → Chains J → Chains J) :
    ∃ v : I → Chains J, ∀ i, v i = step i (extend v (C.bd i)) := by
  let w : ℕ → I → Chains J := Nat.rec 0 (fun _ f i ↦ step i (extend f (C.bd i)))
  have hw (n : ℕ) (i : I) : w (n + 1) i = step i (extend (w n) (C.bd i)) := rfl
  let v := fun i ↦ w (C.deg i + 1) i
  refine ⟨v, fun i ↦ ?_⟩
  rw [show v i = _ from hw (C.deg i) i]
  exact congrArg (step i) (extend_congr fun j hj ↦ by rw [← C.lower i j hj])

/-- Induction over the terms occurring in the boundary. -/
theorem bd_induction (C : Tate.Complex I) (P : I → Prop)
    (h : ∀ i, (∀ j, C.bd i j ≠ 0 → P j) → P i) (i : I) : P i := by
  induction i using WellFounded.induction (measure C.deg).wf with
  | h i ih => exact h i fun j hj ↦ ih j ((Nat.lt_succ_self _).trans_eq (C.lower i j hj))

/-- First vertex of a tuple. -/
def headV : Face α → α
  | vertex v => v
  | cone v _ => v

@[simp]
theorem headV_change (f : α → β) (s : Face α) :
    headV (changeVerts f s) = f (headV s) := by cases s <;> rfl

@[simp]
theorem dim_change (f : α → β) (s : Face α) : dim (changeVerts f s) = dim s := by
  induction s <;> simp [dim, changeVerts, *]

@[simp]
theorem changeVerts_comp {γ : Type} (g : β → γ) (f : α → β) (s : Face α) :
    changeVerts g (changeVerts f s) = changeVerts (g ∘ f) s := by
  induction s <;> simp [changeVerts, *]

/-- Naturality of coning. -/
theorem push_prefix (f : α → β) (v : α) (c : Chains (Face α)) :
    push (changeVerts f) (prefixMap v c) = prefixMap (f v) (push (changeVerts f) c) := by
  refine chainsInduction (P := fun x ↦ push (changeVerts f) (prefixMap v x) =
    prefixMap (f v) (push (changeVerts f) x)) c (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]) (by simp [prefixMap, changeVerts])

/-- Contraction by adjoining an initial vertex. -/
theorem boundary_prefix (v : α) (c : Chains (Face α)) :
    boundary α (prefixMap v c) = c + prefixMap v (boundary α c) + apex v c := by
  refine chainsInduction (P := fun x ↦ boundary α (prefixMap v x) =
    x + prefixMap v (boundary α x) + apex v x) c (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]; ac_rfl) (by simp [prefixMap, boundary, boundaryGen])

@[simp]
theorem apex_prefix (w v : α) (c : Chains (Face α)) : apex w (prefixMap v c) = 0 := by
  refine chainsInduction (P := fun x ↦ apex w (prefixMap v x) = 0) c (by simp)
    (fun a b ha hb ↦ by simp [ha, hb]) (by simp [apex, prefixMap])

@[simp]
theorem apex_boundaryGen (v : α) (s : Face α) : apex v (boundaryGen s) = 0 := by
  cases s with
  | vertex => simp only [boundaryGen, map_zero]
  | cone w s =>
    rw [boundaryGen, map_add, map_add, apex_prefix]
    cases s <;> simp only [apex, extend_gen, map_zero, add_zero]
    ext i
    simp only [Finsupp.add_apply, Finsupp.zero_apply]
    grind

@[simp]
theorem boundary_apex (v : α) (s : Face α) : boundary α (apex v (gen s)) = 0 := by
  cases s <;> simp [apex, boundary, boundaryGen]

/-- The tuple boundary squares to zero. -/
theorem boundary_sq (s : Face α) : boundary α (boundaryGen s) = 0 := by
  induction s with
  | vertex => simp only [boundaryGen, map_zero]
  | cone v s ih =>
    rw [boundaryGen, map_add, map_add, boundary_apex, boundary_prefix, ih,
      apex_boundaryGen, map_zero, add_zero, add_zero, add_zero]
    rw [boundary, extend_gen]
    ext i
    simp only [Finsupp.add_apply, Finsupp.zero_apply]
    grind

theorem boundary_lower (s : Face α) : Carried (fun t ↦ dim t + 1 = dim s) (boundaryGen s) := by
  induction s with
  | vertex => exact carried_zero _
  | cone v s ih =>
    rw [boundaryGen]
    refine Carried.add (Carried.add (carried_gen rfl) (Carried.map ih ?_)) ?_
    · exact fun t ht ↦ carried_gen (congrArg Nat.succ ht)
    · cases s with
      | vertex w => rw [apex, extend_gen]; exact carried_gen rfl
      | cone => rw [apex, extend_gen]; exact carried_zero _

/-- Tuple complex. -/
def tuples (α : Type) : Tate.Complex (Face α) where
  deg := dim
  bd := boundaryGen
  lower := boundary_lower
  sq := boundary_sq

/-- A pair of nonempty tuples. -/
abbrev Pair (α β : Type) := Face α × Face β

/-- The sum of the dimensions. -/
def sumDim (p : Pair α β) := dim p.1 + dim p.2

/-- The ordinary tensor differential on a pair of tuples. -/
def tensorBd (p : Pair α β) :=
  push (fun a ↦ (a, p.2)) (boundaryGen p.1) + push (fun b ↦ (p.1, b)) (boundaryGen p.2)

private theorem cross_comm (x : Chains (Face α)) (y : Chains (Face β)) :
    extend (fun a ↦ push (fun b ↦ (a, b)) y) x =
      extend (fun b ↦ push (fun a ↦ (a, b)) x) y := by
  refine chainsInduction (P := fun c ↦ extend (fun a ↦ push (fun b ↦ (a, b)) y) c =
    extend (fun b ↦ push (fun a ↦ (a, b)) c) y) x ?_ ?_ ?_
  · rw [map_zero]
    simp only [map_zero]
    exact (Finsupp.linearCombination_zero_apply F y).symm
  · intro a b ha hb
    simp only [map_add, ha, hb]
    rw [extend_add (fun x ↦ push (fun y ↦ (y, x)) a) (fun x ↦ push (fun y ↦ (y, x)) b)]
  · intro a
    simp only [extend_gen, push_gen]
    rfl

theorem tensor_sq (p : Pair α β) : extend tensorBd (tensorBd p) = 0 := by
  rcases p with ⟨a,b⟩
  rw [tensorBd, map_add, extend_push, extend_push]
  simp only [Function.comp_def, tensorBd]
  rw [extend_add (fun x ↦ push (fun z ↦ (z, b)) (boundaryGen x))
      (fun x ↦ push (fun z ↦ (x, z)) (boundaryGen b)),
    extend_add (fun x ↦ push (fun z ↦ (z, x)) (boundaryGen a))
      (fun x ↦ push (fun z ↦ (a, z)) (boundaryGen x)),
    ← map_extend _ boundaryGen, ← map_extend _ boundaryGen, cross_comm]
  simp only [← show boundary α = extend boundaryGen from rfl,
    ← show boundary β = extend boundaryGen from rfl, boundary_sq, map_zero, zero_add, add_zero]
  ext i
  simp only [Finsupp.add_apply, Finsupp.zero_apply]
  grind

theorem tensor_lower (p : Pair α β) :
    Carried (fun q ↦ sumDim q + 1 = sumDim p) (tensorBd p) := by
  refine Carried.add (Carried.map (boundary_lower _) ?_) (Carried.map (boundary_lower _) ?_)
  · intro i hi
    exact carried_gen (by simp only [sumDim]; omega)
  · intro i hi
    exact carried_gen (by simp only [sumDim]; omega)

/-- Complex of pairs with the ordinary tensor differential. -/
def pairs (α β : Type) : Tate.Complex (Pair α β) where
  deg := sumDim
  bd := tensorBd
  lower := tensor_lower
  sq := tensor_sq


/-- The tensor differential is natural in the vertices. -/
theorem push_tensor {γ δ : Type} (f : α → γ) (g : β → δ) (p : Pair α β) :
    push (Prod.map (changeVerts f) (changeVerts g)) (tensorBd p) =
      tensorBd (Prod.map (changeVerts f) (changeVerts g) p) := by
  simp only [tensorBd, map_add, push_push, Prod.map, ← push_boundaryGen]
  rfl

/-- Transposition preserves the tensor differential. -/
theorem swap_tensor (p : Pair α β) :
    push Prod.swap (tensorBd p) = tensorBd p.swap := by
  simp only [tensorBd, map_add, push_push, Prod.swap]
  rw [add_comm]
  rfl

private theorem vertex_sum_boundary (v : β) (s : Face α) :
    extend (fun t : Face α ↦ if dim t = 0 then gen (vertex v) else 0) (boundaryGen s) = 0 := by
  let f : α → β := fun _ ↦ v
  have h := congrArg (push (changeVerts f)) (apex_boundaryGen (headV s) s)
  rw [map_zero, apex, map_extend] at h
  refine Eq.trans (extend_congr ?_) h
  intro t _
  cases t <;> simp [dim, changeVerts, f]

theorem vertex_sum_tensor (v : K) (p : Pair α β) :
    extend (fun q : Pair α β ↦ if sumDim q = 0 then gen (vertex v) else 0) (tensorBd p) = 0 := by
  rw [tensorBd, map_add, extend_push, extend_push]
  refine (congrArg₂ (· + ·) (x' := (0 : Chains (Face K))) (y' := 0) ?_ ?_).trans (zero_add _)
  · by_cases h : dim p.2 = 0
    · simpa only [Function.comp_def, sumDim, h, add_zero] using vertex_sum_boundary v p.1
    · simp only [Function.comp_def, sumDim, Nat.add_eq_zero_iff, h, and_false, ↓reduceIte]
      exact Finsupp.linearCombination_zero_apply F _
  · by_cases h : dim p.1 = 0
    · simpa only [Function.comp_def, sumDim, h, zero_add] using vertex_sum_boundary v p.2
    · simp only [Function.comp_def, sumDim, Nat.add_eq_zero_iff, h, false_and, ↓reduceIte]
      exact Finsupp.linearCombination_zero_apply F _

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_019

-- Source: TbeOp0049/Product.lean
section _Consolidated_020

/-!
# Symmetric products of ordered tuples

Cone the boundary of each product to its initial vertex. This gives a natural
chain map compatible with swapping the factors, with no orientation signs over
the field of two elements.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Tate (F)

variable {α β γ δ : Type}

/-- Step of the recursion on tensor boundaries. -/
def prStep (p : Pair α β) (c : Chains (Face (α × β))) :=
  if sumDim p = 0 then gen (vertex (headV p.1, headV p.2))
  else prefixMap (headV p.1, headV p.2) c

/-- Fundamental product chain of a pair of ordered simplices. -/
def pr : Pair α β → Chains (Face (α × β)) :=
  (rec_exists (pairs α β) prStep).choose

theorem pr_rec (p : Pair α β) :
    pr p = if sumDim p = 0 then gen (vertex (headV p.1, headV p.2))
      else prefixMap (headV p.1, headV p.2) (extend pr (tensorBd p)) :=
  (rec_exists (pairs α β) prStep).choose_spec p

@[simp]
theorem pr_vertex (a : α) (b : β) :
    pr (vertex a, vertex b) = gen (vertex (a,b)) := by
  rw [pr_rec]
  rfl

/-- Product chains are homogeneous of the total dimension of their factors. -/
theorem pr_degree (p : Pair α β) : Carried (fun s ↦ dim s = sumDim p) (pr p) := by
  refine bd_induction (pairs α β)
    (fun q ↦ Carried (fun s ↦ dim s = sumDim q) (pr q)) ?_ p
  intro q ih
  rw [pr_rec]
  split
  · rename_i h
    exact carried_gen h.symm
  have hq : Carried (fun s ↦ dim s + 1 = sumDim q) (extend pr (tensorBd q)) := by
    refine Carried.map (show Carried (fun i ↦ tensorBd q i ≠ 0) (tensorBd q) from
      fun i hi ↦ hi) ?_
    intro i hi s hs
    rw [ih i hi s hs, tensor_lower q i hi]
  exact Carried.map hq fun _ h ↦ carried_gen h

/-- Relabeling either set of vertices commutes with the product. -/
theorem push_pr (f : α → γ) (g : β → δ) (p : Pair α β) :
    push (changeVerts (Prod.map f g)) (pr p) =
      pr (Prod.map (changeVerts f) (changeVerts g) p) := by
  refine bd_induction (pairs α β)
    (fun q ↦ push (changeVerts (Prod.map f g)) (pr q) =
      pr (Prod.map (changeVerts f) (changeVerts g) q)) ?_ p
  intro q ih
  rw [pr_rec, pr_rec (Prod.map _ _ _)]
  rw [show sumDim (Prod.map (changeVerts f) (changeVerts g) q) = sumDim q from by
    simp [sumDim]]
  simp only [Prod.map, headV_change]
  split
  · rw [push_gen]; rfl
  rw [push_prefix, map_extend]
  change prefixMap (f (headV q.1), g (headV q.2)) _ =
    prefixMap _ (extend _ (tensorBd (Prod.map (changeVerts f) (changeVerts g) q)))
  rw [← push_tensor, extend_push]
  exact congrArg (prefixMap _) (extend_congr ih)

/-- The product is symmetric under transposition. -/
theorem swap_pr (p : Pair α β) :
    push (changeVerts Prod.swap) (pr p) = pr p.swap := by
  refine bd_induction (pairs α β)
    (fun q ↦ push (changeVerts Prod.swap) (pr q) = pr q.swap) ?_ p
  intro q ih
  rw [pr_rec, pr_rec q.swap, show sumDim q.swap = sumDim q from Nat.add_comm _ _]
  split
  · rw [push_gen]; rfl
  rw [push_prefix, ← swap_tensor, map_extend, extend_push]
  exact congrArg (prefixMap _) (extend_congr ih)

@[simp]
theorem apex_pr (v : α × β) (p : Pair α β) :
    apex v (pr p) = if sumDim p = 0 then gen (vertex v) else 0 := by
  rw [pr_rec]
  split
  · simp only [apex, extend_gen]
  exact apex_prefix _ _ _

/-- Products commute with boundaries. -/
theorem boundary_pr (p : Pair α β) :
    boundary _ (pr p) = extend pr (tensorBd p) := by
  refine bd_induction (pairs α β)
    (fun q ↦ boundary _ (pr q) = extend pr (tensorBd q)) ?_ p
  intro q ih
  rw [pr_rec]
  split
  · rename_i h
    rcases q with ⟨a,b⟩
    cases a <;> cases b <;> simp [sumDim, dim, tensorBd, boundary, boundaryGen] at h ⊢
  have hz : boundary _ (extend pr (tensorBd q)) = 0 := by
    rw [map_extend, extend_congr (c := tensorBd q) (w := fun i ↦ extend pr (tensorBd i)) ih,
      ← map_extend, tensor_sq, map_zero]
  rw [boundary_prefix, hz, map_zero, add_zero, map_extend]
  simp only [apex_pr, vertex_sum_tensor, add_zero]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_020

-- Source: TbeOp0049/Homotopy.lean
section _Consolidated_021

/-!
# Homotopy in the symmetric quotient

Compare the higher diagonal followed by the product with the ordinary diagonal.
After transposition, the terms in the extra differential cancel in pairs. Working
with invariant test cochains avoids choosing generators in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Tate (F)

variable {α β : Type}

/-- A cochain invariant under simultaneous transposition at each vertex. -/
def Invariant (w : Chains (Face (α × α)) →ₗ[F] F) :=
  ∀ c, w (push (changeVerts Prod.swap) c) = w c

theorem Invariant.cone {w : Chains (Face (α × α)) →ₗ[F] F}
    (hw : Invariant w) (v : α) : Invariant (w.comp (prefixMap (v, v))) := by
  intro c
  simp only [LinearMap.comp_apply]
  have h := hw (prefixMap (v,v) c)
  rw [push_prefix] at h
  exact h

/-- Difference between the two diagonals, as a chain in the product. -/
def diff (s : Face α) : Chains (Face (α × α)) :=
  extend pr (diagGen s) + gen (changeVerts (fun v ↦ (v, v)) s)

/-- The difference is natural on tuples. -/
theorem push_diff (f : α → β) (s : Face α) :
    push (changeVerts (Prod.map f f)) (diff s) = diff (changeVerts f s) := by
  rw [diff, diff, map_add, push_gen, map_extend, ← push_diagGen, extend_push]
  simp only [push_pr, changeVerts_comp]
  rfl

theorem apex_diff (v : α × α) (s : Face α) : apex v (diff s) = 0 := by
  cases s with
  | vertex a =>
    simp only [diff, diagGen, extend_gen, pr_vertex, changeVerts, map_add]
    ext i
    simp only [Finsupp.add_apply, Finsupp.zero_apply]
    grind
  | cone a s =>
    obtain ⟨d, hd, hl⟩ := diagGen_decomposition (cone a s)
    rw [diff, map_add, map_extend]
    have h : extend (fun q : Pair α α ↦ apex v (pr q)) d = 0 := by
      refine Eq.trans (extend_congr (w := 0) ?_) (Finsupp.linearCombination_zero_apply F d)
      intro q hq
      have hlo := (hl q hq).2.2.1
      have hpos : sumDim q ≠ 0 := (Nat.lt_of_lt_of_le (Nat.succ_pos _) hlo).ne'
      simp only [apex_pr, hpos, ↓reduceIte, Pi.zero_apply]
    rw [hd, map_add, h, add_zero, extend_gen, apex_pr]
    simp only [sumDim, dim, Nat.add_eq_zero_iff, one_ne_zero, and_false, and_self, ↓reduceIte,
        apex, changeVerts, extend_gen, add_zero]

/-- The transposition terms cancel against every invariant test cochain. -/
theorem eval_boundary_pr {w : Chains (Face (α × α)) →ₗ[F] F} (hw : Invariant w)
    (c : Chains (Pair α α)) :
    w (boundary _ (extend pr c)) = w (extend pr (delta α c)) := by
  refine chainsInduction (P := fun x ↦ w (boundary _ (extend pr x)) =
    w (extend pr (delta α x))) c (by simp) (fun a b ha hb ↦ by simp [ha, hb]) ?_
  rintro ⟨s,t⟩
  have he : w (pr (t,s)) = w (pr (s,t)) := by
    have h := hw (pr (s,t))
    rw [swap_pr] at h
    exact h
  rw [extend_gen, boundary_pr, delta_gen]
  simp only [map_add, extend_gen, he, add_assoc, CharTwo.add_self_eq_zero, add_zero]
  rw [tensorBd, map_add, map_add]
  rfl

theorem eval_boundary_diff {w : Chains (Face (α × α)) →ₗ[F] F} (hw : Invariant w)
    (s : Face α) :
    w (boundary _ (diff s)) = w (extend diff (boundaryGen s)) := by
  rw [diff, map_add, map_add, eval_boundary_pr hw, delta_diagGen]
  unfold diff
  rw [extend_add (fun t ↦ extend pr (diagGen t))
    (fun t ↦ gen (changeVerts (fun v ↦ (v,v)) t)), ← map_extend, map_add]
  rw [boundary, extend_gen, ← push_boundaryGen]
  rfl

/-- Cone a discrepancy to the diagonal vertex. -/
def hStep (s : Face α) (c : Chains (Face (α × α))) :=
  prefixMap (headV s, headV s) (diff s + c)

/-- The diagonal homotopy on the universal tuples. -/
def ht : Face α → Chains (Face (α × α)) :=
  (rec_exists (tuples α) hStep).choose

theorem ht_rec (s : Face α) :
    ht s = prefixMap (headV s, headV s) (diff s + extend ht (boundaryGen s)) :=
  (rec_exists (tuples α) hStep).choose_spec s

theorem push_ht (f : α → β) (s : Face α) :
    push (changeVerts (Prod.map f f)) (ht s) = ht (changeVerts f s) := by
  refine bd_induction (tuples α)
    (fun t ↦ push (changeVerts (Prod.map f f)) (ht t) = ht (changeVerts f t)) ?_ s
  intro t ih
  rw [ht_rec, ht_rec (changeVerts f t), push_prefix, map_add, push_diff,
    map_extend, ← push_boundaryGen, extend_push, headV_change]
  exact congrArg (prefixMap _) (congrArg (_ + ·) (extend_congr ih))

theorem apex_ht (v : α × α) (s : Face α) : apex v (ht s) = 0 := by
  rw [ht_rec, apex_prefix]

/-- The coning homotopy compares the two diagonals in the coinvariants. -/
theorem eval_boundary_ht (s : Face α) (w : Chains (Face (α × α)) →ₗ[F] F)
    (hw : Invariant w) :
    w (boundary _ (ht s)) = w (diff s + extend ht (boundaryGen s)) := by
  revert w
  refine bd_induction (tuples α) (fun t ↦ ∀ w : Chains (Face (α × α)) →ₗ[F] F,
    Invariant w → w (boundary _ (ht t)) = w (diff t + extend ht (boundaryGen t))) ?_ s
  intro t ih w hw
  let w' := w.comp (prefixMap (headV t, headV t))
  have hw' : Invariant w' := hw.cone (headV t)
  have he : w' (boundary _ (extend ht (boundaryGen t))) =
      w' (extend (fun z ↦ diff z + extend ht (boundaryGen z)) (boundaryGen t)) := by
    rw [map_extend]
    apply agree (A := w'.comp (extend (fun z ↦ boundary _ (ht z))))
      (B := w'.comp (extend (fun z ↦ diff z + extend ht (boundaryGen z))))
    intro u hu
    simp only [LinearMap.comp_apply, extend_gen]
    exact ih u hu w' hw'
  rw [extend_add diff (fun z ↦ extend ht (boundaryGen z)), ← map_extend] at he
  have hs : extend boundaryGen (boundaryGen t) = 0 := boundary_sq t
  rw [hs, map_zero, add_zero] at he
  have hz : w' (boundary _ (diff t + extend ht (boundaryGen t))) = 0 := by
    rw [map_add, map_add, he, eval_boundary_diff hw', CharTwo.add_self_eq_zero]
  have ha : apex (headV t, headV t) (diff t + extend ht (boundaryGen t)) = 0 := by
    rw [map_add, apex_diff, zero_add, map_extend]
    simp only [apex_ht]
    exact Finsupp.linearCombination_zero_apply F _
  rw [ht_rec, boundary_prefix, ha, add_zero, map_add]
  exact (congrArg (_ + ·) hz).trans (add_zero _)

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_021

-- Source: TbeOp0049/Evaluate.lean
section _Consolidated_022

/-!
# Evaluating product chains

Evaluate simultaneous tuples using the two projections of the simplex on pairs
of vertices. A continuous map from a union of squares can be used whenever the
two input simplices have a common label.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Convexity
open Tate (F)

variable {α β ι X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Continuous map of simplices induced by a function on vertices. -/
def induced (f : α → β) : C(StdSimplex ℝ α, StdSimplex ℝ β) :=
  ⟨StdSimplex.map f, StdSimplex.continuous_map ℝ _⟩

/-- Evaluate a tuple in a simplex with an arbitrary vertex set. -/
def value (σ : C(StdSimplex ℝ α, Y)) (s : Face α) : Sx Y :=
  ⟨dim s, σ.comp (induced (unpack s))⟩

@[simp]
theorem value_pack (σ : C(StdSimplex ℝ α, Y)) (n : ℕ) (u : Fin (n + 1) → α) :
    value σ (pack n u) = ⟨n, σ.comp (induced u)⟩ := by
  let f : (Σ k : ℕ, Fin (k + 1) → α) → Sx Y :=
    fun p ↦ ⟨p.1, σ.comp (induced p.2)⟩
  exact congrArg f (unpack_pack n u)

theorem value_change (σ : C(StdSimplex ℝ β, Y)) (u : α → β) (s : Face α) :
    value σ (changeVerts u s) = value (σ.comp (induced u)) s := by
  rw [← pack_unpack s, changeVerts_pack, value_pack, value_pack]
  congr 1
  ext x
  simp only [induced, ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_comp,
      ContinuousMap.comp_assoc]

/-- Boundary of an evaluated tuple. -/
theorem bd_value (σ : C(StdSimplex ℝ α, Y)) (s : Face α) :
    bd (value σ s) = push (value σ) (boundaryGen s) := by
  have h (m : ℕ) (u : Fin (m + 1) → α) :
      bd (value σ (pack m u)) = push (value σ) (boundaryGen (pack m u)) := by
    have he : changeVerts u (top m) = pack m u := by simp only [top, changeVerts_pack,
        CompTriple.comp_eq]
    rw [value_pack]
    conv_rhs => rw [← he, ← push_boundaryGen, push_push]
    simp only [bd, Function.comp_def, value_change]
    rfl
  simpa only [pack_unpack] using h (dim s) (unpack s)

/-- Evaluation against a singular cochain. -/
def test (a : Sx Y → F) (σ : C(StdSimplex ℝ α, Y)) := form (a ∘ value σ)

theorem test_push (a : Sx Y → F) (σ : C(StdSimplex ℝ β, Y)) (u : α → β)
    (c : Chains (Face α)) :
    test a σ (push (changeVerts u) c) = test a (σ.comp (induced u)) c := by
  simp only [test, form_push, Function.comp_def, value_change]

theorem test_bd {a : Sx Y → F} (ha : ∀ i, (sing Y).d a i = 0)
    (σ : C(StdSimplex ℝ α, Y)) (c : Chains (Face α)) :
    test a σ (boundary α c) = 0 := by
  refine chainsInduction (P := fun x ↦ test a σ (boundary α x) = 0) c (by simp only [map_zero])
    (fun x y hx hy ↦ by simp only [map_add, hx, hy, add_zero]) ?_
  intro s
  have h : form a (bd (value σ s)) = 0 := ha _
  rw [bd_value, form_push] at h
  rw [boundary, extend_gen]
  exact h

/-- All pairs of parameters of the two simplices give points of the specified union. -/
def Legal (A : ι → Set X) (i j : Sx X) : Prop :=
  ∀ x y, (i.2 x, j.2 y) ∈ Squares A

variable {A : ι → Set X} {i j : Sx X}

theorem legal_patch {r : ι} (hi : i ∈ patch (A r)) (hj : j ∈ patch (A r)) :
    Legal A i j :=
  fun _ _ ↦ ⟨r, hi (Set.mem_range_self _), hj (Set.mem_range_self _)⟩

theorem Legal.symm (h : Legal A i j) : Legal A j i := by
  intro x y
  obtain ⟨r, ha, hb⟩ := h y x
  exact ⟨r,hb,ha⟩

theorem Legal.change (h : Legal A i j) {p q : ℕ}
    (u : Fin (p + 1) → Fin (i.1 + 1)) (v : Fin (q + 1) → Fin (j.1 + 1)) :
    Legal A ⟨p, i.2.comp (induced u)⟩ ⟨q, j.2.comp (induced v)⟩ :=
  fun x y ↦ h (induced u x) (induced v y)

/-- The continuous map on the simplex whose vertices are ordered pairs. -/
def onPair (m : C(Squares A, Y)) (h : Legal A i j) :
    C(StdSimplex ℝ (Fin (i.1 + 1) × Fin (j.1 + 1)), Y) :=
  m.comp ⟨fun x ↦ ⟨(i.2 (induced Prod.fst x), j.2 (induced Prod.snd x)), h _ _⟩,
    by fun_prop⟩

theorem onPair_change (m : C(Squares A, Y)) (h : Legal A i j) {p q : ℕ}
    (u : Fin (p + 1) → Fin (i.1 + 1)) (v : Fin (q + 1) → Fin (j.1 + 1)) :
    (onPair m h).comp (induced (Prod.map u v)) = onPair m (h.change u v) := by
  ext x
  apply congrArg m
  apply Subtype.ext
  simp only [induced, ContinuousMap.coe_mk, StdSimplex.map_map, Prod.map_fst, Prod.map_snd,
      ContinuousMap.comp_apply]

theorem onPair_swap (m : C(Squares A, Y))
    (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q) (h : Legal A i j) :
    (onPair m h).comp (induced Prod.swap) = onPair m h.symm := by
  ext x
  apply hm
  simp only [induced, ContinuousMap.coe_mk, StdSimplex.map_map, Prod.fst_swap, Prod.snd_swap,
      Prod.swap_prod_mk]

theorem onPair_diag (m : C(Squares A, Y)) (g : C(X, Y))
    (hg : ∀ x (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x) (h : Legal A i i) :
    (onPair m h).comp (induced fun v : Fin (i.1 + 1) ↦ (v, v)) = g.comp i.2 := by
  ext x
  simp [onPair, induced, StdSimplex.map_map, hg,
    show (fun y : Fin (i.1 + 1) ↦ y) = id from rfl]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_022

-- Source: TbeOp0049/Comparison.lean
section _Consolidated_023

/-!
# Comparing the two pullbacks

A symmetric map of a union of squares sends the ordinary product differential
and the transposition differential to the same boundary. The resulting cocycle
pulls back along the higher diagonal to the ordinary diagonal class.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Convexity
open Tate (F)

variable {α ι X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {A : ι → Set X} (m : C(Squares A, Y)) (a : Sx Y → F) {i j : Sx X}

open scoped Classical in
/-- The cochain on pairs, extended by zero outside the union of squares. -/
def phi (i j : Sx X) : F :=
  if h : Legal A i j then test a (onPair m h) (pr (top i.1, top j.1)) else 0

open scoped Classical in
/-- Primitive comparing the two diagonal pullbacks. -/
def comparePull (i : Sx X) : F :=
  if h : Legal A i i then test a (onPair m h) (ht (top i.1)) else 0

theorem phi_eq (h : Legal A i j) :
    phi m a i j = test a (onPair m h) (pr (top i.1, top j.1)) := by
  simp only [phi, h, ↓reduceDIte]

theorem comparePull_eq (h : Legal A i i) :
    comparePull m a i = test a (onPair m h) (ht (top i.1)) := by
  simp only [comparePull, h, ↓reduceDIte]

@[simp]
theorem change_top (s : Face α) : changeVerts (unpack s) (top (dim s)) = s := by
  simp only [top, changeVerts_pack, CompTriple.comp_eq, pack_unpack]

/-- Evaluating an arbitrary pair of faces gives the corresponding value of the
cochain on the singular simplices. -/
theorem phi_ev (h : Legal A i j) (s : Face (Fin (i.1 + 1))) (t : Face (Fin (j.1 + 1))) :
    phi m a (ev i.2 s) (ev j.2 t) = test a (onPair m h) (pr (s, t)) := by
  have h' := h.change (unpack s) (unpack t)
  change phi m a ⟨dim s, i.2.comp (induced (unpack s))⟩
    ⟨dim t, j.2.comp (induced (unpack t))⟩ = _
  rw [phi_eq m a h', ← onPair_change m h, ← test_push, push_pr]
  simp only [Prod.map, change_top]

theorem comparePull_ev (h : Legal A i i) (s : Face (Fin (i.1 + 1))) :
    comparePull m a (ev i.2 s) = test a (onPair m h) (ht s) := by
  have h' := h.change (unpack s) (unpack s)
  change comparePull m a ⟨dim s, i.2.comp (induced (unpack s))⟩ = _
  rw [comparePull_eq m a h', ← onPair_change m h, ← test_push, push_ht, change_top]

/-- The product cochain preserves the upper bound on degree. -/
theorem phi_bound (n : ℕ) (ha : ∀ x : Sx Y, n < x.1 → a x = 0)
    (i j : Sx X) (hij : n < i.1 + j.1) :
    phi m a i j = 0 := by
  unfold phi
  split
  · apply form_zero
    intro s hs
    apply ha
    change n < dim s
    rw [pr_degree _ _ hs]
    simpa only [sumDim, top, dim_pack] using hij
  rfl

/-- An invariant map yields an invariant product cochain. -/
theorem phi_swap (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q)
    (h : Legal A i j) : phi m a j i = phi m a i j := by
  rw [phi_eq m a h.symm, ← onPair_swap m hm h, ← test_push, swap_pr, phi_eq m a h]
  rfl

theorem test_extend {I : Type} (σ : C(StdSimplex ℝ α, Y)) (v : I → Chains (Face α))
    (c : Chains I) :
    test a σ (extend v c) = form (fun i ↦ test a σ (v i)) c :=
  form_extend _ _ _

/-- Evaluating the tensor boundary amounts to the two ordinary coboundaries. -/
theorem test_tensor (h : Legal A i j) :
    test a (onPair m h) (extend pr (tensorBd (top i.1, top j.1))) =
      (sing X).d (fun x ↦ phi m a x j) i + (sing X).d (phi m a i) j := by
  rw [test_extend, tensorBd, map_add, form_push, form_push]
  change _ = form _ (push (ev i.2) _) + form _ (push (ev j.2) _)
  rw [form_push, form_push]
  refine congrArg₂ (· + ·) (form_congr ?_) (form_congr ?_)
  · intro s _
    have he := phi_ev m a h s (top j.1)
    rw [ev_top] at he
    exact he.symm
  · intro t _
    have he := phi_ev m a h (top i.1) t
    rw [ev_top] at he
    exact he.symm

/-- Pullback via the product gives a cocycle for the transposition differential. -/
theorem delta_phi (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q)
    (ha : ∀ x, (sing Y).d a x = 0) (h : Legal A i j) :
    (sing X).delta (phi m a) i j = 0 := by
  rw [Tate.Complex.delta, phi_swap m a hm h, add_assoc, CharTwo.add_self_eq_zero,
    add_zero, ← test_tensor m a h, ← boundary_pr]
  exact test_bd ha _ _

theorem test_diag (h : Legal A i i) :
    test a (onPair m h) (extend pr (diagGen (top i.1))) = pull (phi m a) i := by
  rw [test_extend, pull, D, form_push]
  exact form_congr fun p _ ↦ (phi_ev m a h p.1 p.2).symm

theorem test_compare (h : Legal A i i) :
    test a (onPair m h) (extend ht (boundaryGen (top i.1))) =
      (sing X).d (comparePull m a) i := by
  change _ = form _ (push _ _)
  rw [test_extend, form_push]
  exact form_congr fun s _ ↦ (comparePull_ev m a h s).symm

theorem test_ordinary (g : C(X, Y))
    (hg : ∀ x (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x) (h : Legal A i i) :
    test a (onPair m h) (gen (changeVerts (fun v ↦ (v, v)) (top i.1))) =
      a ⟨i.1, g.comp i.2⟩ := by
  rw [test, form_gen, Function.comp_apply, value_change, onPair_diag m g hg h]
  exact congrArg a (ev_top (g.comp i.2))

/-- For a symmetric map the two pullbacks differ by an ordinary coboundary. -/
theorem pull_phi (g : C(X, Y))
    (hm : ∀ p q : Squares A, p.val.swap = q.val → m p = m q)
    (hg : ∀ x (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x)
    (ha : ∀ x, (sing Y).d a x = 0) (h : Legal A i i) :
    pull (phi m a) i = a ⟨i.1, g.comp i.2⟩ + (sing X).d (comparePull m a) i := by
  have hw : Invariant (test a (onPair m h)) := by
    intro c
    rw [test_push, onPair_swap m hm h]
  have he := eval_boundary_ht (top i.1) _ hw
  rw [test_bd ha, diff, map_add, map_add, test_diag, test_compare,
    test_ordinary m a g hg h] at he
  grind

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal

end
end _Consolidated_023
