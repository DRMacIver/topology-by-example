module

public import Mathlib
public import Engelking.Glossary.Ch2
public import Engelking.Glossary.S3_1

@[expose] public section

/-!
# Glossary for Engelking, Section 3.2 (Operations on compact spaces)

Conventions:
* "Compact space" in §3.2 is Engelking's compact space (Hausdorff, every open cover has a finite
  subcover), i.e. `Engelking.IsCompactSpace` from §3.1. Quasi-compact spaces are Mathlib's
  `CompactSpace`.
* `ℝ^X` is the set of all real-valued functions on `X` (`X → ℝ`). A ring of functions (3.2.D.ring-of-functions)
  consists of continuous functions, but it need not contain the constants (it is a non-unital ring).
* `ℝ^n` is `Fin n → ℝ` with the product topology (which is the Euclidean topology).
* `I = [0,1]` is Mathlib's `unitInterval`. Items refer to `items/3.2.json`.

Reused from earlier glossary sections: the Tychonoff, Cantor and Alexandroff cubes `TychonoffCube m`,
`CantorCube m`, `AlexandroffCube m` (S2_3); topological sums, which are Mathlib's `Sigma` type (S2_2);
inverse systems `InverseSystem`, their limits `InverseSystem.Limit` and limit mappings `limitMap` (S2_5);
closed equivalence relations `IsClosedEquivalence` (S2_4); embeddability `IsEmbeddableIn` (S2_1);
weight `weight` (S1_1); compact spaces `IsCompactSpace` (S3_1).
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Bounded sets and bounded functions (3.2.D.bounded) -/

/-- Engelking 3.2.D.bounded: a subset `A ⊂ ℝ` is *bounded* if `A ⊂ J` for some closed interval
`J = [a,b] ⊂ ℝ`. -/
def IsBoundedReal (A : Set ℝ) : Prop :=
  ∃ a b : ℝ, A ⊆ Icc a b

/-- Engelking 3.2.D.bounded (bridge): a subset of `ℝ` is bounded in the sense above iff it is
bounded for Mathlib's metric bornology. -/
theorem isBoundedReal_iff {A : Set ℝ} : IsBoundedReal A ↔ Bornology.IsBounded A := by
  rw [isBounded_iff_bddBelow_bddAbove]
  constructor
  · rintro ⟨a, b, h⟩
    exact ⟨⟨a, fun x hx => (h hx).1⟩, ⟨b, fun x hx => (h hx).2⟩⟩
  · rintro ⟨⟨a, ha⟩, ⟨b, hb⟩⟩
    exact ⟨a, b, fun x hx => ⟨ha hx, hb hx⟩⟩

/-- Engelking 3.2.D.bounded: a subset `A ⊂ ℝ^n` (here `ℝ^n = Fin n → ℝ`) is *bounded* if
`A ⊂ J^n` for some closed interval `J = [a,b] ⊂ ℝ`, where `J^n` is the set of all points with
every coordinate in `J`. -/
def IsBoundedRn {n : ℕ} (A : Set (Fin n → ℝ)) : Prop :=
  ∃ a b : ℝ, A ⊆ Set.pi univ (fun _ : Fin n => Icc a b)

/-- Engelking 3.2.D.bounded (bridge): a subset of `ℝ^n` is bounded in the sense above iff it is
bounded for Mathlib's bornology of the product (sup-norm) metric on `Fin n → ℝ`. -/
theorem isBoundedRn_iff {n : ℕ} {A : Set (Fin n → ℝ)} :
    IsBoundedRn A ↔ Bornology.IsBounded A := by
  rw [isBounded_iff_forall_norm_le]
  constructor
  · rintro ⟨a, b, h⟩
    refine ⟨max |a| |b|, fun x hx => ?_⟩
    rw [pi_norm_le_iff_of_nonneg ((abs_nonneg a).trans (le_max_left _ _))]
    intro i
    obtain ⟨h1, h2⟩ := h hx i (mem_univ i)
    rw [Real.norm_eq_abs, abs_le]
    constructor
    · linarith [neg_abs_le a, le_max_left |a| |b|]
    · linarith [le_abs_self b, le_max_right |a| |b|]
  · rintro ⟨C, hC⟩
    refine ⟨-C, C, fun x hx => Set.mem_pi.2 fun i _ => ?_⟩
    have h1 := (norm_le_pi_norm x i).trans (hC x hx)
    rw [Real.norm_eq_abs] at h1
    exact abs_le.1 h1

/-- Engelking 3.2.D.bounded: a real-valued function `f` on a space `X` is *bounded* if its image
`f(X)` is a bounded subset of `ℝ`. -/
def IsBoundedFunction {X : Type*} (f : X → ℝ) : Prop :=
  IsBoundedReal (range f)

/-- Engelking 3.2.D.bounded (bridge): a function is bounded iff its range is bounded above and
below. -/
theorem isBoundedFunction_iff {X : Type*} {f : X → ℝ} :
    IsBoundedFunction f ↔ BddAbove (range f) ∧ BddBelow (range f) := by
  unfold IsBoundedFunction
  rw [isBoundedReal_iff, isBounded_iff_bddBelow_bddAbove]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h2, h1⟩

/-! ## Segments and convex sets (3.2.C, 3.2.D.convex) -/

/-- Engelking 3.2.C, 3.2.D.convex (bridge): the segment with end-points `x, y` in a real vector space
is the set of points `(1 - t)x + t y`, `0 ≤ t ≤ 1`. This is Mathlib's `segment ℝ x y`. -/
theorem segment_eq_engelking {n : ℕ} (x y : Fin n → ℝ) :
    segment ℝ x y = (fun t : ℝ => (1 - t) • x + t • y) '' Icc 0 1 :=
  segment_eq_image ℝ x y

/-- Engelking 3.2.D.convex (bridge): a set `A ⊂ ℝ^n` is convex (Mathlib's `Convex ℝ A`) iff for all
`x, y ∈ A` and `0 ≤ t ≤ 1` the point `(1 - t)x + t y` lies in `A`. -/
theorem convex_iff_engelking {n : ℕ} {A : Set (Fin n → ℝ)} :
    Convex ℝ A ↔ ∀ x ∈ A, ∀ y ∈ A, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → (1 - t) • x + t • y ∈ A := by
  rw [convex_iff_segment_subset]
  constructor
  · intro h x hx y hy t ht0 ht1
    apply h hx hy
    rw [segment_eq_image]
    exact ⟨t, ⟨ht0, ht1⟩, rfl⟩
  · intro h x hx y hy z hz
    rw [segment_eq_image] at hz
    obtain ⟨t, ⟨ht0, ht1⟩, rfl⟩ := hz
    exact h x hx y hy t ht0 ht1

/-! ## Rings of functions (3.2.D.ring-of-functions) -/

/-- Engelking 3.2.D.ring-of-functions: a family `RF ⊂ ℝ^X` of continuous real-valued functions on
`X` is a *ring of functions* if `f + g`, `f - g` and `f · g` belong to `RF` whenever `f, g ∈ RF`.
(No constants are required; the ring need not contain `1`.) -/
def IsRingOfFunctions {X : Type*} [TopologicalSpace X] (RF : Set (X → ℝ)) : Prop :=
  (∀ f ∈ RF, Continuous f) ∧ ∀ f ∈ RF, ∀ g ∈ RF, f + g ∈ RF ∧ f - g ∈ RF ∧ f * g ∈ RF

/-- Engelking 3.2.D.ring-of-functions (API): the members of a ring of functions are continuous. -/
theorem IsRingOfFunctions.continuous {X : Type*} [TopologicalSpace X] {RF : Set (X → ℝ)}
    (h : IsRingOfFunctions RF) {f : X → ℝ} (hf : f ∈ RF) : Continuous f :=
  h.1 f hf

/-- Engelking 3.2.D.ring-of-functions (API): closure under sum. -/
theorem IsRingOfFunctions.add_mem {X : Type*} [TopologicalSpace X] {RF : Set (X → ℝ)}
    (h : IsRingOfFunctions RF) {f g : X → ℝ} (hf : f ∈ RF) (hg : g ∈ RF) : f + g ∈ RF :=
  (h.2 f hf g hg).1

/-- Engelking 3.2.D.ring-of-functions (API): closure under difference. -/
theorem IsRingOfFunctions.sub_mem {X : Type*} [TopologicalSpace X] {RF : Set (X → ℝ)}
    (h : IsRingOfFunctions RF) {f g : X → ℝ} (hf : f ∈ RF) (hg : g ∈ RF) : f - g ∈ RF :=
  (h.2 f hf g hg).2.1

/-- Engelking 3.2.D.ring-of-functions (API): closure under product. -/
theorem IsRingOfFunctions.mul_mem {X : Type*} [TopologicalSpace X] {RF : Set (X → ℝ)}
    (h : IsRingOfFunctions RF) {f g : X → ℝ} (hf : f ∈ RF) (hg : g ∈ RF) : f * g ∈ RF :=
  (h.2 f hf g hg).2.2

/-- Engelking 3.2.21 (separates points): a family `RF` of real functions separates points if for
distinct `x ≠ y` some `f ∈ RF` has `f x ≠ f y`. This is Mathlib's `Set.SeparatesPoints`. -/
theorem separatesPoints_iff {X : Type*} {RF : Set (X → ℝ)} :
    Set.SeparatesPoints RF ↔ ∀ x y : X, x ≠ y → ∃ f ∈ RF, f x ≠ f y :=
  Iff.rfl

/-! ## The equivalence relation E(f) (3.2.11, 3.2.G)

Engelking's `E(f)` for a mapping `f : X → Y` is the equivalence relation `x E(f) y ⟺ f(x) = f(y)`.
This is Mathlib's kernel setoid `Setoid.ker f`. -/

/-- Engelking 3.2.11 (E(f) bridge): `x` and `y` are `E(f)`-equivalent iff `f x = f y`. -/
theorem setoid_ker_rel_iff {X Y : Type*} (f : X → Y) (x y : X) :
    (Setoid.ker f).r x y ↔ f x = f y :=
  Iff.rfl

/-! ## The Helly space (3.2.D.Helly-space) -/

/-- Engelking 3.2.D.Helly-space: the *Helly space* is the subspace of the Tychonoff cube
`I^c = ∏_{t∈I} I_t` (where `I_t = I`) consisting of all nondecreasing functions `I → I`.
Here the index set is `I = unitInterval` itself; this is the same space as in the book. -/
def HellySpace : Type :=
  {f : unitInterval → unitInterval // Monotone f}

/-- Engelking 3.2.D.Helly-space: the topology of the Helly space is the subspace topology inherited
from the product (Tychonoff) topology on `unitInterval → unitInterval`. -/
instance : TopologicalSpace HellySpace :=
  inferInstanceAs (TopologicalSpace {f : unitInterval → unitInterval // Monotone f})

/-- Engelking 3.2.D.Helly-space (bridge, topology check): a set `U` of the Helly space is open iff
it is the trace of an open set of the Tychonoff cube `unitInterval → unitInterval`
(pointwise convergence topology). -/
theorem isOpen_helly_iff {U : Set HellySpace} :
    IsOpen U ↔ ∃ V : Set (unitInterval → unitInterval), IsOpen V ∧
      (fun f : HellySpace => f.1) ⁻¹' V = U :=
  isOpen_induced_iff

end Engelking
