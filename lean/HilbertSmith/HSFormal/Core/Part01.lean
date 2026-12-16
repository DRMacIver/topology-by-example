/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.BalmerSchlichting.All
public import Mathlib.Algebra.Field.Rat
public import Mathlib.Algebra.Homology.Homotopy
public import Mathlib.Algebra.Homology.HomotopyCategory
public import Mathlib.Algebra.Module.Rat
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.TransferInstance
public import Mathlib.Algebra.Ring.NegOnePow
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.Spectrum
public import Mathlib.CategoryTheory.Idempotents.Basic
public import Mathlib.CategoryTheory.Idempotents.Biproducts
public import Mathlib.CategoryTheory.Idempotents.HomologicalComplex
public import Mathlib.CategoryTheory.Linear.LinearFunctor
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
public import Mathlib.CategoryTheory.Preadditive.Biproducts
public import Mathlib.CategoryTheory.Preadditive.Opposite
public import Mathlib.CategoryTheory.Quotient.Linear
public import Mathlib.CategoryTheory.Quotient.Preadditive
public import Mathlib.CategoryTheory.Retract
public import Mathlib.Combinatorics.Quiver.Symmetric
public import Mathlib.Data.Matrix.Mul
public import Mathlib.FieldTheory.IsAlgClosed.Spectrum
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Topology.Algebra.MulAction
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Instances.ENNReal.Lemmas
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.TietzeExtension

/-!
# `HSFormal.Core.Part01`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.AlgebraicReduction
section _Consolidated_001

@[expose] public section

/-!
# Integer arithmetic in the proposed Hilbert–Smith proof

This module isolates the arithmetic used in manuscript Lemma 3.1, Theorem 6.3,
and the final tail contradiction in Section 12.  It does not construct the
controlled L-theory class required to apply that arithmetic to a group action.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Polynomial

/-- Manuscript Lemma 3.1 in polynomial form. A polynomial with integer
coefficients that vanishes at a primitive root of prime-power order has
`p`-divisible value at one. The exponent `k + 1` includes exactly the nontrivial
prime-power cyclic groups used by the manuscript's index-`p` subgroups. -/
theorem prime_dvd_eval_one_of_primitive_root
    (p k : ℕ) (hp : p.Prime) (ζ : ℂ)
    (hζ : IsPrimitiveRoot ζ (p ^ (k + 1))) (F : ℤ[X])
    (hzero : aeval ζ F = 0) : (p : ℤ) ∣ F.eval 1 := by
  let : Fact p.Prime := ⟨hp⟩
  have hpos : 0 < p ^ (k + 1) := pow_pos hp.pos _
  have hdiv : cyclotomic (p ^ (k + 1)) ℤ ∣ F := by
    rw [cyclotomic_eq_minpoly hζ hpos]
    exact minpoly.isIntegrallyClosed_dvd (hζ.isIntegral hpos) hzero
  obtain ⟨Q, hQ⟩ := hdiv
  rw [hQ, eval_mul, eval_one_cyclotomic_prime_pow]
  exact dvd_mul_right _ _

/-- The integer multiplicities of a virtual cyclic character, packaged as a
polynomial. Negative coefficients are allowed, as for signature characters. -/
def cyclicSignaturePolynomial {n : ℕ} (multiplicity : Fin n → ℤ) : ℤ[X] :=
  ∑ j, C (multiplicity j) * X ^ (j : ℕ)

/-- The dimension of a virtual character is the sum of its integer
multiplicities. -/
theorem cyclicSignaturePolynomial_eval_one {n : ℕ}
    (multiplicity : Fin n → ℤ) :
    (cyclicSignaturePolynomial multiplicity).eval 1 = ∑ j, multiplicity j := by
  simp [cyclicSignaturePolynomial, eval_finsetSum]

/-- Evaluating the multiplicity polynomial at the generator's root of unity
computes the corresponding virtual cyclic character value. -/
theorem cyclicSignaturePolynomial_aeval {n : ℕ}
    (multiplicity : Fin n → ℤ) (ζ : ℂ) :
    aeval ζ (cyclicSignaturePolynomial multiplicity) =
      ∑ j, (multiplicity j : ℂ) * ζ ^ (j : ℕ) := by
  simp [cyclicSignaturePolynomial]

/-- Manuscript Lemma 3.1 for the integral multiplicities of a virtual cyclic
signature character. -/
theorem prime_dvd_sum_of_character_vanishes
    (p k : ℕ) (hp : p.Prime) (ζ : ℂ)
    (hζ : IsPrimitiveRoot ζ (p ^ (k + 1)))
    (multiplicity : Fin (p ^ (k + 1)) → ℤ)
    (hzero : (∑ j, (multiplicity j : ℂ) * ζ ^ (j : ℕ)) = 0) :
    (p : ℤ) ∣ ∑ j, multiplicity j := by
  have hpoly : aeval ζ (cyclicSignaturePolynomial multiplicity) = 0 := by
    simpa only [cyclicSignaturePolynomial_aeval] using hzero
  simpa only [cyclicSignaturePolynomial_eval_one] using
    prime_dvd_eval_one_of_primitive_root p k hp ζ hζ _ hpoly

/-- The scalar factor left by the proposed nilpotence argument cannot annihilate
a nonzero complex character value. -/
theorem character_vanishes_of_prime_power_annihilation
    (p s : ℕ) (hp : p.Prime) (z : ℂ)
    (h : (p : ℂ) ^ s * z = 0) : z = 0 := by
  apply (mul_eq_zero.mp h).resolve_left
  exact pow_ne_zero s (Nat.cast_ne_zero.mpr hp.ne_zero)

/-- The arithmetic implication of the character relation appearing in
manuscript Theorem 6.3. -/
theorem prime_dvd_sum_of_character_annihilation
    (p k s : ℕ) (hp : p.Prime) (ζ : ℂ)
    (hζ : IsPrimitiveRoot ζ (p ^ (k + 1)))
    (multiplicity : Fin (p ^ (k + 1)) → ℤ)
    (hzero : (p : ℂ) ^ s *
      (∑ j, (multiplicity j : ℂ) * ζ ^ (j : ℕ)) = 0) :
    (p : ℤ) ∣ ∑ j, multiplicity j := by
  exact prime_dvd_sum_of_character_vanishes p k hp ζ hζ multiplicity
    (character_vanishes_of_prime_power_annihilation p s hp _ hzero)

/-- A signature-one polynomial cannot satisfy the primitive-root vanishing
condition needed by manuscript Lemma 3.1. -/
theorem primitive_root_vanishing_excludes_signature_one
    (p k : ℕ) (hp : p.Prime) (ζ : ℂ)
    (hζ : IsPrimitiveRoot ζ (p ^ (k + 1))) (F : ℤ[X])
    (hzero : aeval ζ F = 0) (hone : F.eval 1 = 1) : False := by
  have h : (p : ℤ) ∣ 1 := by
    simpa only [hone] using prime_dvd_eval_one_of_primitive_root p k hp ζ hζ F hzero
  have hnat : p ∣ 1 := Int.natCast_dvd_natCast.mp h
  exact hp.ne_one (Nat.dvd_one.mp hnat)

/-- The final arithmetic contradiction of Section 12, stated for actual integer
sequences: an eventually `p`-divisible sequence cannot be eventually one. -/
theorem tail_divisibility_excludes_eventual_one
    (p : ℕ) (hp : p.Prime) (signature : ℕ → ℤ)
    (hdiv : ∀ᶠ i in atTop, (p : ℤ) ∣ signature i)
    (hone : ∀ᶠ i in atTop, signature i = 1) : False := by
  obtain ⟨i, hi⟩ := (hdiv.and hone).exists
  have h : (p : ℤ) ∣ 1 := by simpa only [hi.2] using hi.1
  have hnat : p ∣ 1 := Int.natCast_dvd_natCast.mp h
  exact hp.ne_one (Nat.dvd_one.mp hnat)

/-- The combined arithmetic steps of manuscript Theorem 6.3 and Section 12,
with all integer character data and both eventual hypotheses explicit. -/
theorem tail_character_annihilation_excludes_eventual_signature_one
    (p s : ℕ) (hp : p.Prime) (exponent : ℕ → ℕ) (ζ : ℕ → ℂ)
    (multiplicity : ∀ i, Fin (p ^ (exponent i + 1)) → ℤ)
    (hζ : ∀ i, IsPrimitiveRoot (ζ i) (p ^ (exponent i + 1)))
    (hzero : ∀ᶠ i in atTop, (p : ℂ) ^ s *
      (∑ j, (multiplicity i j : ℂ) * ζ i ^ (j : ℕ)) = 0)
    (hone : ∀ᶠ i in atTop, (∑ j, multiplicity i j) = 1) : False := by
  apply tail_divisibility_excludes_eventual_one p hp (fun i ↦ ∑ j, multiplicity i j) _ hone
  filter_upwards [hzero] with i hi
  exact prime_dvd_sum_of_character_annihilation p (exponent i) s hp
    (ζ i) (hζ i) (multiplicity i) hi

end HSFormal

end
end

end _Consolidated_001

-- Source: HSFormal.BoundedKaroubi
section _Consolidated_002

@[expose] public section

/-!
# Homotopy idempotent completeness of `K^b(P)` (manuscript §1, input 2)

`BalmerSchlichting` states [BS01, Thm 2.8] for the split exact structure in the form used by
the manuscript (l. 27–28, Lemma 5.1): if an additive category `P` is idempotent complete, so is
the bounded homotopy category `K^b(P)`. It is recorded as a `Prop`, not proved.

What is proved here is the strict case: an idempotent of `K^b(P)` represented by a chain map
`e` with `e ≫ e = e` on the nose splits in `K^b(P)` (degreewise splitting). The content of
[BS01] is the passage from `e ≫ e ≃ e` to a strict idempotent; the graph idempotent of §5 is
idempotent only up to homotopy, so the strict case does not cover Lemma 5.1.

The proof of [BS01, 2.8] uses: the triangulated structure on the idempotent completion
[BS01, Thm 1.5] and the Thomason–Landsburg `K₀` criterion (Lemma 2.2), an Eilenberg swindle
`⨁_k T^{2k}` on bounded-below complexes (Lemma 2.4), and kernel truncations of acyclic tails
(Lemma 2.6). None of these is in Mathlib, which also lacks `K⁺(P)` and `K₀` of triangulated
categories.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal

open CategoryTheory Category Limits Idempotents

universe v u

variable (P : Type u) [Category.{v} P] [Preadditive P]

/-- A chain complex is bounded if it vanishes outside a finite range of degrees. -/
def IsBoundedComplex {P : Type u} [Category.{v} P] [Preadditive P] (K : ChainComplex P ℤ) : Prop :=
  ∃ n : ℕ, ∀ i : ℤ, (n : ℤ) < |i| → IsZero (K.X i)

/-- The objects of `K(P)` represented by bounded complexes. -/
def boundedProperty : ObjectProperty (HomotopyCategory P (ComplexShape.down ℤ)) :=
  fun K ↦ IsBoundedComplex K.as

/-- The bounded homotopy category `K^b(P)`. -/
abbrev BoundedHomotopyCategory := (boundedProperty P).FullSubcategory

/-- [BS01, Theorem 2.8] for the split exact structure: if an additive category is idempotent
complete, then so is its bounded homotopy category. -/
def BalmerSchlichting : Prop :=
  ∀ (P : Type u) [Category.{v} P] [Preadditive P] [HasFiniteBiproducts P]
    [IsIdempotentComplete P], IsIdempotentComplete (BoundedHomotopyCategory P)

variable {P}

/-- Strict idempotents of bounded complexes split in `K^b(P)` when `P` is idempotent complete. -/
theorem BoundedHomotopyCategory.strictIdempotent_splits [IsIdempotentComplete P]
    (X : BoundedHomotopyCategory P) (e : X.obj.as ⟶ X.obj.as) (he : e ≫ e = e) :
    ∃ (Y : BoundedHomotopyCategory P) (i : Y ⟶ X) (p : X ⟶ Y),
      i ≫ p = 𝟙 Y ∧ p ≫ i = ObjectProperty.homMk ((HomotopyCategory.quotient _ _).map e) := by
  obtain ⟨Y, i, p, hip, hpi⟩ := IsIdempotentComplete.idempotents_split _ e he
  obtain ⟨n, hn⟩ := X.property
  have hY : IsBoundedComplex Y := ⟨n, fun k hk ↦ by
    rw [IsZero.iff_id_eq_zero, ← HomologicalComplex.id_f, ← hip, HomologicalComplex.comp_f,
      (hn k hk).eq_of_src (p.f k) 0, comp_zero]⟩
  refine ⟨⟨(HomotopyCategory.quotient _ _).obj Y, hY⟩,
    ObjectProperty.homMk ((HomotopyCategory.quotient _ _).map i),
    ObjectProperty.homMk ((HomotopyCategory.quotient _ _).map p), ?_, ?_⟩
  · ext
    change (HomotopyCategory.quotient _ _).map i ≫ (HomotopyCategory.quotient _ _).map p = 𝟙 _
    rw [← Functor.map_comp, hip, CategoryTheory.Functor.map_id]
  · ext
    change (HomotopyCategory.quotient _ _).map p ≫ (HomotopyCategory.quotient _ _).map i =
      (HomotopyCategory.quotient _ _).map e
    rw [← Functor.map_comp, hpi]

end HSFormal

end

end _Consolidated_002

-- Source: HSFormal.BalmerSchlichting
section _Consolidated_003

@[expose] public section

/-!
# `K^b(P)` is idempotent complete ([BS01, Thm 2.8], split exact case)

Let `e` be an idempotent of `K^b(P)`, represented by a chain map with `h : e ≫ e ≃ e` whose
components `h_i : X_i ⟶ X_{i+1}` vanish outside `[a, a + m)`. We kill the top component of `h`:
first replace `(e, h)` by `(2e² - e, e²h + 2ehe + he² - h)` (`Improve.lean`), so that the commutator
of `e` and `h` in the top degree factors through the differential, then dilate `e` to an
endomorphism `ε` of `X ⊞ splitCone X` (`Dilation.lean`). Then `ε` corresponds to `e` under the
homotopy equivalence `X ⊞ splitCone X ≃ X`, and its homotopy vanishes outside `[a, a + m - 1)`.
After `m` steps the idempotent is strict, and it splits degreewise
(`BoundedHomotopyCategory.strictIdempotent_splits`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal

open CategoryTheory Category Limits Idempotents

universe v u

namespace HomotopyIdempotent

variable {P : Type u} [Category.{v} P] [Preadditive P] [HasBinaryBiproducts P]

/-- `e` is conjugate in `K(P)` to a strict idempotent of a complex which is bounded if the source
of `e` is. -/
def Strictifiable {X : ChainComplex P ℤ} (e : X ⟶ X) : Prop :=
  ∃ (X' : ChainComplex P ℤ) (ε : X' ⟶ X'), ε ≫ ε = ε ∧
    (IsBoundedComplex X → IsBoundedComplex X') ∧
    ∃ φ : (HomotopyCategory.quotient P _).obj X' ≅ (HomotopyCategory.quotient P _).obj X,
      (HomotopyCategory.quotient P _).map ε ≫ φ.hom = φ.hom ≫ (HomotopyCategory.quotient P _).map e

lemma isBoundedComplex_biprod_splitCone {X : ChainComplex P ℤ} (hX : IsBoundedComplex X) :
    IsBoundedComplex (X ⊞ splitCone X) := by
  obtain ⟨n, hn⟩ := hX
  refine ⟨n + 1, fun i hi ↦ ?_⟩
  rw [lt_abs] at hi
  refine IsZero.of_iso ?_ (HomologicalComplex.biprodXIso _ _ i)
  rw [biprod_isZero_iff]
  exact ⟨hn i (by rw [lt_abs]; omega), (biprod_isZero_iff _ _).2
    ⟨hn i (by rw [lt_abs]; omega), hn (i + 1) (by rw [lt_abs]; omega)⟩⟩

theorem strictifiable_of_support (m : ℕ) : ∀ (X : ChainComplex P ℤ) (e : X ⟶ X)
    (h : Homotopy (e ≫ e) e) (a : ℤ), (∀ i j, (i < a ∨ a + m ≤ i) → h.hom i j = 0) →
      Strictifiable e := by
  induction m with
  | zero =>
    intro X e h a ha
    refine ⟨X, e, ?_, id, Iso.refl _, by simp⟩
    ext n
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    rw [HomologicalComplex.comp_f, ← HomologicalComplex.comp_f, comm_succ h k,
      ha _ _ (by omega), ha _ _ (by omega)]
    simp
  | succ m ih =>
    intro X e h a ha
    set l := a + m - 1 with hl
    have hh : h.hom (l + 1 + 1) (l + 1 + 1 + 1) = 0 := ha _ _ (by omega)
    have hh' : ∀ i j, l + 1 < i → (improveHomotopy h).hom i j = 0 :=
      fun i j hi ↦ improveHomotopy_hom_eq_zero h i j (ha i j (by omega))
    let H := dilHomotopy (improveY h l) (improveY_eq_zero h l) (improve_comm h l hh) hh'
    have hH : ∀ i j, (i < a ∨ a + m ≤ i) → H.hom i j = 0 := by
      intro i j hij
      apply dilHomotopy_hom_eq_zero
      · simp only [dilH₁]
        split_ifs with hi
        · rfl
        · exact improveHomotopy_hom_eq_zero h i j (ha i j (by omega))
      · rcases hij with hi | hi
        · exact improveY_eq_zero_of_hom h l i j (ha _ _ (Or.inl hi))
        · exact improveY_eq_zero h l i j (Or.inl (by omega))
    obtain ⟨X', ε, hε, hb, φ, hφ⟩ := ih _ _ H a hH
    refine ⟨X', ε, hε, fun hX ↦ hb (isBoundedComplex_biprod_splitCone hX),
      φ ≪≫ HomotopyCategory.isoOfHomotopyEquiv (splitConeEquiv X), ?_⟩
    simp only [Iso.trans_hom, HomotopyCategory.isoOfHomotopyEquiv_hom, splitConeEquiv]
    rw [reassoc_of% hφ, ← Functor.map_comp,
      HomotopyCategory.eq_of_homotopy _ _ (dilεFstHomotopy (improveHomotopy h) l),
      Functor.map_comp, quotient_map_improve h, assoc]

end HomotopyIdempotent

open HomotopyIdempotent in
/-- [BS01, Theorem 2.8] for the split exact structure: the bounded homotopy category of an
idempotent complete additive category is idempotent complete. -/
theorem balmerSchlichting : BalmerSchlichting.{v, u} := by
  intro P _ _ _ _
  have : HasBinaryBiproducts P := hasBinaryBiproducts_of_finite_biproducts P
  refine ⟨fun X p hp ↦ ?_⟩
  obtain ⟨n, hn⟩ := X.property
  let e : X.obj.as ⟶ X.obj.as := Quot.out p.hom
  have he : (HomotopyCategory.quotient P _).map e = p.hom := HomotopyCategory.quotient_map_out _
  let h := HomotopyCategory.homotopyOfEq (e ≫ e) e (by
    rw [Functor.map_comp, he]
    exact congrArg InducedCategory.Hom.hom hp)
  have supp : ∀ i j, (i < -(n : ℤ) ∨ -(n : ℤ) + ((2 * n : ℕ) : ℤ) ≤ i) → h.hom i j = 0 := by
    intro i j hij
    rcases hij with hi | hi
    · exact (hn i (by rw [lt_abs]; omega)).eq_of_src _ _
    · by_cases hj : j = i + 1
      · subst hj
        exact (hn (i + 1) (by rw [lt_abs]; omega)).eq_of_tgt _ _
      · exact h.zero i j (by simp; omega)
  obtain ⟨X', ε, hε, hb, φ, hφ⟩ := strictifiable_of_support (2 * n) _ e h (-n) supp
  have hbX : boundedProperty P ((HomotopyCategory.quotient P _).obj X') := hb ⟨n, hn⟩
  obtain ⟨Y, i, q, hiq, hqi⟩ := BoundedHomotopyCategory.strictIdempotent_splits
    ⟨(HomotopyCategory.quotient P _).obj X', hbX⟩ ε hε
  let ψ : (⟨(HomotopyCategory.quotient P _).obj X', hbX⟩ : BoundedHomotopyCategory P) ≅ X :=
    ObjectProperty.isoMk _ φ
  refine ⟨Y, i ≫ ψ.hom, ψ.inv ≫ q, by simp [hiq], ?_⟩
  rw [assoc, reassoc_of% hqi]
  ext
  change φ.inv ≫ (HomotopyCategory.quotient P _).map ε ≫ φ.hom = p.hom
  rw [hφ, Iso.inv_hom_id_assoc, he]

end HSFormal

end

end _Consolidated_003

-- Source: HSFormal.CharacterDetector
section _Consolidated_004

@[expose] public section

/-!
# Character averages and continuous orbit detectors

The measure below is the actual normalized Haar measure on a compact group. Averaging
with a circle character gives a continuous equivariant complex-valued function. A
character trivial on a point stabilizer descends to the compact orbit; Tietze extension
then supplies an averaging input whose average equals one at that point.

These are topological prerequisites for the detector in Section 7 of `fullHS_final.md`.
They do not assume the proposed controlled realization or assert a Hilbert–Smith theorem.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Set Filter MeasureTheory MeasureTheory.Measure TopologicalSpace
open scoped Topology

namespace HSFormal

section NormalizedHaar

variable (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [MeasurableSpace G] [BorelSpace G]

/-- Haar measure normalized on the whole compact group, rather than on an unspecified
positive compact neighborhood. -/
def normalizedCompactHaar : Measure G :=
  Measure.haarMeasure (⊤ : PositiveCompacts G)

instance normalizedCompactHaar_isHaar : IsHaarMeasure (normalizedCompactHaar G) := by
  unfold normalizedCompactHaar
  infer_instance

instance normalizedCompactHaar_isProbability : IsProbabilityMeasure (normalizedCompactHaar G) := by
  constructor
  simpa only [normalizedCompactHaar, PositiveCompacts.coe_top] using
    (Measure.haarMeasure_self (K₀ := (⊤ : PositiveCompacts G)))

end NormalizedHaar

section Average

variable {G X : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [MeasurableSpace G] [BorelSpace G]
  [MetricSpace X] [LocallyCompactSpace X] [MulAction G X] [ContinuousSMul G X]

/-- The character-weighted normalized Haar average. The circle codomain supplies both
the continuous inverse and the unit norm required by the eventual sphere detector. -/
def characterAverage (χ : G →* Circle) (f : X → ℂ) (x : X) : ℂ :=
  ∫ g, (↑((χ g)⁻¹) : ℂ) * f (g • x) ∂normalizedCompactHaar G

omit [LocallyCompactSpace X] in
/-- Continuous inputs are genuinely Bochner integrable against normalized Haar. -/
theorem characterAverage_integrable (χ : G →* Circle) (hχ : Continuous χ)
    (f : C(X, ℂ)) (x : X) :
    Integrable (fun g : G => (↑((χ g)⁻¹) : ℂ) * f (g • x)) (normalizedCompactHaar G) := by
  have hcont : Continuous (fun g : G => (↑((χ g)⁻¹) : ℂ) * f (g • x)) :=
    (continuous_subtypeVal.comp hχ.inv).mul
      (f.continuous.comp (continuous_id.smul continuous_const))
  have hi := ContinuousOn.integrableOn_compact
    (μ := normalizedCompactHaar G) (isCompact_univ : IsCompact (univ : Set G))
    hcont.continuousOn
  simpa only [IntegrableOn, Measure.restrict_univ] using hi

omit [T2Space G] in
theorem characterAverage_continuous (χ : G →* Circle) (hχ : Continuous χ)
    (f : C(X, ℂ)) : Continuous (characterAverage χ f) := by
  have hcont : Continuous (fun z : X × G =>
      (↑((χ z.2)⁻¹) : ℂ) * f (z.2 • z.1)) :=
    (continuous_subtypeVal.comp (hχ.comp continuous_snd).inv).mul
      (f.continuous.comp (continuous_snd.smul continuous_fst))
  have hint := continuous_parametric_integral_of_continuous
    (f := fun x : X => fun g : G => (↑((χ g)⁻¹) : ℂ) * f (g • x))
    (μ := normalizedCompactHaar G) hcont (isCompact_univ : IsCompact (univ : Set G))
  unfold characterAverage
  simpa only [Measure.restrict_univ] using hint

omit [T2Space G] [MetricSpace X] [LocallyCompactSpace X] [ContinuousSMul G X] in
theorem characterAverage_equivariant (χ : G →* Circle) (f : X → ℂ)
    (h : G) (x : X) :
    characterAverage χ f (h • x) = (χ h : ℂ) * characterAverage χ f x := by
  have hchar (g : G) :
      (χ h : ℂ) * (↑((χ (g * h))⁻¹) : ℂ) = (↑((χ g)⁻¹) : ℂ) := by
    rw [← Circle.coe_mul]
    congr 1
    simp only [map_mul, mul_inv_rev]
    rw [← mul_assoc, mul_inv_cancel, one_mul]
  calc
    characterAverage χ f (h • x) =
        ∫ g, (χ h : ℂ) *
          ((↑((χ (g * h))⁻¹) : ℂ) * f ((g * h) • x)) ∂normalizedCompactHaar G := by
      apply integral_congr_ae
      filter_upwards with g
      simp only [mul_smul]
      rw [← mul_assoc, hchar]
    _ = (χ h : ℂ) *
        (∫ g, (↑((χ (g * h))⁻¹) : ℂ) * f ((g * h) • x) ∂normalizedCompactHaar G) :=
      integral_const_mul _ _
    _ = (χ h : ℂ) * characterAverage χ f x := by
      exact congrArg (fun z : ℂ => (χ h : ℂ) * z)
        (integral_mul_right_eq_self (μ := normalizedCompactHaar G)
          (fun g : G => (↑((χ g)⁻¹) : ℂ) * f (g • x)) h)

omit [T2Space G] [MetricSpace X] [LocallyCompactSpace X] [ContinuousSMul G X] in
/-- Prescribed character values on an orbit force the normalized average to equal one
at its base point. This establishes nonvanishing without a cancellation assumption. -/
theorem characterAverage_eq_one_of_orbit_values (χ : G →* Circle) (f : X → ℂ) (x : X)
    (hf : ∀ g : G, f (g • x) = (χ g : ℂ)) :
    characterAverage χ f x = 1 := by
  have heq : (fun g : G => (↑((χ g)⁻¹) : ℂ) * f (g • x)) = fun _ => (1 : ℂ) := by
    funext g
    rw [hf g, ← Circle.coe_mul, inv_mul_cancel, Circle.coe_one]
  unfold characterAverage
  rw [heq]
  simp

def characterAverageMap (χ : G →* Circle) (hχ : Continuous χ) (f : C(X, ℂ)) : C(X, ℂ) :=
  ⟨characterAverage χ f, characterAverage_continuous χ hχ f⟩

end Average

section OrbitExtension

variable {G X : Type*} [Group G] [MulAction G X]

/-- Killing the stabilizer is exactly what is needed for character values to be
well-defined on an orbit. -/
theorem character_eq_of_smul_eq (χ : G →* Circle) (x : X)
    (hstab : ∀ g : G, g • x = x → χ g = 1)
    {a b : G} (hab : a • x = b • x) : χ a = χ b := by
  have hfixed : (a⁻¹ * b) • x = x := by
    rw [mul_smul, ← hab, inv_smul_smul]
  have hchar := hstab (a⁻¹ * b) hfixed
  simp only [map_mul, map_inv] at hchar
  exact eq_of_inv_mul_eq_one hchar

variable [TopologicalSpace G] [CompactSpace G] [MetricSpace X] [ContinuousSMul G X]

/-- A continuous character that kills the stabilizer extends from the compact orbit
to a continuous complex-valued function on the metric ambient space. Tietze is applied
through the real product model of the complex numbers. -/
theorem exists_continuous_orbit_character_extension (χ : G →* Circle) (hχ : Continuous χ)
    (x : X) (hstab : ∀ g : G, g • x = x → χ g = 1) :
    ∃ f : C(X, ℂ), ∀ g : G, f (g • x) = (χ g : ℂ) := by
  let O : Set X := range (fun g : G => g • x)
  let q : G → O := fun g => ⟨g • x, ⟨g, rfl⟩⟩
  let phase : O → Circle := fun z => χ (Classical.choose z.2)
  have hphase (g : G) : phase (q g) = χ g := by
    exact character_eq_of_smul_eq χ x hstab (Classical.choose_spec (q g).2)
  have hq : Continuous q :=
    (continuous_id.smul continuous_const).subtype_mk _
  have hsurj : Function.Surjective q := by
    intro z
    obtain ⟨g, hg⟩ := z.2
    exact ⟨g, Subtype.ext hg⟩
  have hquot : Topology.IsQuotientMap q :=
    Topology.IsQuotientMap.of_surjective_continuous hsurj hq
  have hphaseCont : Continuous phase := by
    apply hquot.continuous_iff.mpr
    have heq : phase ∘ q = χ := funext hphase
    rw [heq]
    exact hχ
  have hO : IsClosed O := by
    have hxc : Continuous (fun g : G => g • x) := continuous_id.smul continuous_const
    have hc := (isCompact_univ : IsCompact (univ : Set G)).image hxc
    simpa only [O, image_univ] using hc.isClosed
  let p : C(O, ℂ) := ⟨fun z => (phase z : ℂ), continuous_subtypeVal.comp hphaseCont⟩
  let : TietzeExtension ℂ :=
    TietzeExtension.of_homeo Complex.equivRealProdCLM.toHomeomorph
  obtain ⟨f, hf⟩ := p.exists_restrict_eq hO
  refine ⟨f, fun g => ?_⟩
  have hh := congrArg (fun F : C(O, ℂ) => F (q g)) hf
  exact hh.trans (congrArg (fun z : Circle => (z : ℂ)) (hphase g))

end OrbitExtension

section PointDetector

variable {G X : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [MeasurableSpace G] [BorelSpace G]
  [MetricSpace X] [LocallyCompactSpace X] [MulAction G X] [ContinuousSMul G X]

omit [T2Space G] in
/-- A character killing a point's stabilizer has a continuous equivariant detector
equal to one at that point. The orbit-value input is constructed, not assumed. -/
theorem exists_equivariant_character_function_at (χ : G →* Circle) (hχ : Continuous χ)
    (x : X) (hstab : ∀ g : G, g • x = x → χ g = 1) :
    ∃ F : C(X, ℂ), F x = 1 ∧
      ∀ g : G, ∀ y : X, F (g • y) = (χ g : ℂ) * F y := by
  obtain ⟨f, hf⟩ := exists_continuous_orbit_character_extension χ hχ x hstab
  exact ⟨characterAverageMap χ hχ f,
    characterAverage_eq_one_of_orbit_values χ f x hf,
    characterAverage_equivariant χ f⟩

omit [T2Space G] in
/-- A compact carrier whose stabilizers lie in the character kernel has a finite
family of continuous equivariant complex coordinates with no common zero on the
carrier. This is the finite-cover step in the construction of the sphere detector. -/
theorem exists_finite_character_detector (χ : G →* Circle) (hχ : Continuous χ)
    {K : Set X} (hK : IsCompact K)
    (hstab : ∀ x ∈ K, ∀ g : G, g • x = x → χ g = 1) :
    ∃ Fs : Finset C(X, ℂ),
      (∀ F ∈ Fs, ∀ g : G, ∀ y : X, F (g • y) = (χ g : ℂ) * F y) ∧
      ∀ x ∈ K, ∃ F ∈ Fs, F x ≠ 0 := by
  classical
  let E := {F : C(X, ℂ) // ∀ g : G, ∀ y : X, F (g • y) = (χ g : ℂ) * F y}
  let U : E → Set X := fun F => {y | F.1 y ≠ 0}
  have hopen : ∀ F : E, IsOpen (U F) := fun F =>
    isOpen_ne_fun F.1.continuous continuous_const
  have hcover : K ⊆ ⋃ F : E, U F := by
    intro x hx
    obtain ⟨F, hFx, hFeq⟩ := exists_equivariant_character_function_at χ hχ x (hstab x hx)
    refine Set.mem_iUnion.mpr ⟨⟨F, hFeq⟩, ?_⟩
    change F x ≠ 0
    rw [hFx]
    exact one_ne_zero
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U hopen hcover
  refine ⟨s.image Subtype.val, ?_, ?_⟩
  · intro F hF
    obtain ⟨F', _, rfl⟩ := Finset.mem_image.mp hF
    exact F'.2
  · intro x hx
    obtain ⟨F, hFs, hFx⟩ := Set.mem_iUnion₂.mp (hs hx)
    exact ⟨F.1, Finset.mem_image.mpr ⟨F, hFs, rfl⟩, hFx⟩

end PointDetector

end HSFormal

end
end

end _Consolidated_004

-- Source: HSFormal.EquivariantSignature
section _Consolidated_005

@[expose] public section

/-!
# Equivariant signatures (manuscript §3, Lemma 3.1)

For a group `G` acting linearly on a finite-dimensional real vector space `V` and preserving a
symmetric bilinear form `b`, a `SignatureDecomposition` is a `G`-invariant splitting
`V = V⁺ ⊕ V⁻` with `b` positive definite on `V⁺`, negative definite on `V⁻`, and `V⁺ ⊥_b V⁻`.
Its character `χ_{V⁺} - χ_{V⁻}` (real traces, which equal the traces on `V^±_ℂ`) is the
manuscript's `Sign_G(V, b)` (3.1), packaged as `equivariantSignature`.

* `SignatureDecomposition.character_eq`: equivariant Sylvester inertia, the character does not
  depend on the decomposition.
* `SignatureDecomposition.character_one`: the value at `1` is the ordinary signature, defined
  G-free via maximal positive definite subspaces (`posIndex`).
* `exists_signatureDecomposition`: for finite `G` and nondegenerate `b`, a decomposition exists
  (average an inner product, take the spectral subspaces of the `b`-operator).
* `SignatureDecomposition.prime_dvd_signature` and
  `prime_dvd_signature_of_equivariantSignature_eq_zero`: manuscript Lemma 3.1, via
  `prime_dvd_sum_of_character_vanishes`.
* `ratEquivariantSignature`, `prime_dvd_ratSignature`: the rational forms of the manuscript,
  through `V_ℝ = ℝ ⊗[ℚ] V`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Module
open LinearMap (BilinForm)

namespace HSFormal

section Sylvester

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- The bilinear form `b` is positive definite on the subspace `W`. -/
def PosDefOn (b : BilinForm ℝ V) (W : Submodule ℝ V) : Prop :=
  ∀ v ∈ W, v ≠ 0 → 0 < b v v

/-- The positive index of inertia: the largest dimension of a subspace on which `b` is
positive definite. -/
def posIndex (b : BilinForm ℝ V) : ℕ :=
  sSup {k | ∃ W : Submodule ℝ V, PosDefOn b W ∧ finrank ℝ W = k}

/-- The ordinary signature `σ(b)` of a real symmetric bilinear form. -/
def signature (b : BilinForm ℝ V) : ℤ :=
  posIndex b - posIndex (-b)

theorem disjoint_of_posDefOn {b : BilinForm ℝ V} {W N : Submodule ℝ V} (hW : PosDefOn b W)
    (hN : PosDefOn (-b) N) : Disjoint W N := by
  rw [Submodule.disjoint_def]
  intro v hvW hvN
  by_contra hv
  have h₁ := hW v hvW hv
  have h₂ := hN v hvN hv
  simp only [LinearMap.neg_apply] at h₂
  linarith

variable [FiniteDimensional ℝ V]

theorem finrank_le_of_posDefOn {b : BilinForm ℝ V} {P N W : Submodule ℝ V} (h : IsCompl P N)
    (hN : PosDefOn (-b) N) (hW : PosDefOn b W) : finrank ℝ W ≤ finrank ℝ P := by
  have hWN := Submodule.finrank_sup_add_finrank_inf_eq W N
  rw [(disjoint_of_posDefOn hW hN).eq_bot, finrank_bot] at hWN
  have := Submodule.finrank_le (W ⊔ N)
  have := Submodule.finrank_add_eq_of_isCompl h
  omega

/-- Sylvester's law of inertia: a complementary pair of a positive definite and a negative
definite subspace computes the positive index. -/
theorem posIndex_eq_finrank {b : BilinForm ℝ V} {P N : Submodule ℝ V} (h : IsCompl P N)
    (hP : PosDefOn b P) (hN : PosDefOn (-b) N) : posIndex b = finrank ℝ P := by
  apply le_antisymm
  · refine csSup_le ⟨_, P, hP, rfl⟩ ?_
    rintro _ ⟨W, hW, rfl⟩
    exact finrank_le_of_posDefOn h hN hW
  · refine le_csSup ⟨finrank ℝ V, ?_⟩ ⟨P, hP, rfl⟩
    rintro _ ⟨W, -, rfl⟩
    exact Submodule.finrank_le W

end Sylvester

section Decomposition

variable {G V : Type*} [Group G] [AddCommGroup V] [Module ℝ V]

/-- A `G`-invariant signature decomposition `V = V⁺ ⊕ V⁻` of an invariant form `b`. -/
structure SignatureDecomposition (ρ : Representation ℝ G V) (b : BilinForm ℝ V) where
  /-- The positive part `V⁺`. -/
  pos : Submodule ℝ V
  /-- The negative part `V⁻`. -/
  neg : Submodule ℝ V
  isCompl : IsCompl pos neg
  pos_le_comap : ∀ g, pos ≤ pos.comap (ρ g)
  neg_le_comap : ∀ g, neg ≤ neg.comap (ρ g)
  posDefOn : PosDefOn b pos
  negDefOn : PosDefOn (-b) neg
  orthogonal : ∀ v ∈ pos, ∀ w ∈ neg, b v w = 0

namespace SignatureDecomposition

variable {ρ : Representation ℝ G V} {b : BilinForm ℝ V} (d : SignatureDecomposition ρ b)

/-- The character of `V⁺`. -/
def posChar (g : G) : ℝ :=
  LinearMap.trace ℝ d.pos (ρ.subrepresentation d.pos d.pos_le_comap g)

/-- The character of `V⁻`. -/
def negChar (g : G) : ℝ :=
  LinearMap.trace ℝ d.neg (ρ.subrepresentation d.neg d.neg_le_comap g)

/-- The signature character `χ_{V⁺} - χ_{V⁻}`, manuscript (3.1). -/
def character (g : G) : ℂ :=
  ((d.posChar g - d.negChar g : ℝ) : ℂ)

variable [FiniteDimensional ℝ V]

theorem finrank_pos : finrank ℝ d.pos = posIndex b :=
  (posIndex_eq_finrank d.isCompl d.posDefOn d.negDefOn).symm

theorem finrank_neg : finrank ℝ d.neg = posIndex (-b) :=
  (posIndex_eq_finrank d.isCompl.symm d.negDefOn fun v hv hne => by
    simpa using d.posDefOn v hv hne).symm

/-- The value of the signature character at `1` is the ordinary signature. -/
theorem character_one : d.character 1 = signature b := by
  simp only [character, posChar, negChar, map_one, LinearMap.trace_one, finrank_pos, finrank_neg,
    signature]
  push_cast
  rfl

end SignatureDecomposition

open Submodule in
theorem projection_map_of_le_comap {P N : Submodule ℝ V} (h : IsCompl P N) (f : V →ₗ[ℝ] V)
    (hP : P ≤ P.comap f) (hN : N ≤ N.comap f) (v : V) :
    P.projection N h (f v) = f (P.projection N h v) := by
  conv_lhs => rw [← projection_add_projection_eq_self h v, map_add, map_add]
  rw [(projection_eq_self_iff h _).mpr (hP (projection_apply_mem h v)),
    (projection_apply_eq_zero_iff h).mpr (hN (projection_apply_mem h.symm v)), add_zero]

variable [FiniteDimensional ℝ V] {ρ : Representation ℝ G V}

/-- Equivariant Sylvester inertia, abstract form: if `P` meets the invariant complement `N'`
of `P'` trivially and has the same dimension, projection along `N'` is a `G`-isomorphism
`P ≃ P'`, so the characters agree. -/
theorem trace_subrepresentation_eq {P P' N' : Submodule ℝ V} (hP : ∀ g, P ≤ P.comap (ρ g))
    (hP' : ∀ g, P' ≤ P'.comap (ρ g)) (hN' : ∀ g, N' ≤ N'.comap (ρ g)) (h' : IsCompl P' N')
    (hdisj : Disjoint P N') (hdim : finrank ℝ P = finrank ℝ P') (g : G) :
    LinearMap.trace ℝ P (ρ.subrepresentation P hP g) =
      LinearMap.trace ℝ P' (ρ.subrepresentation P' hP' g) := by
  set f : P →ₗ[ℝ] P' := P'.projectionOnto N' h' ∘ₗ P.subtype
  have hf : Function.Injective f := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    have hxN : (x : V) ∈ N' := (Submodule.projectionOnto_apply_eq_zero_iff h').mp hx
    exact Subtype.ext ((Submodule.disjoint_def.mp hdisj) _ x.2 hxN)
  set e := f.linearEquivOfInjective hf hdim
  have hcomm : ∀ x : P, e (ρ.subrepresentation P hP g x) =
      ρ.subrepresentation P' hP' g (e x) := by
    intro x
    apply Subtype.ext
    simpa [e, f] using projection_map_of_le_comap h' (ρ g) (hP' g) (hN' g) x
  rw [← LinearMap.trace_conj' _ e]
  congr 1
  refine LinearMap.ext fun x => ?_
  simp only [LinearEquiv.conj_apply, LinearMap.coe_comp, Function.comp_apply,
    LinearEquiv.coe_toLinearMap, hcomm, LinearEquiv.apply_symm_apply]

namespace SignatureDecomposition

variable {b : BilinForm ℝ V}

/-- Equivariant Sylvester inertia: the signature character does not depend on the choice of
invariant decomposition. -/
theorem character_eq (d d' : SignatureDecomposition ρ b) : d.character = d'.character := by
  funext g
  have hpos : d.posChar g = d'.posChar g :=
    trace_subrepresentation_eq d.pos_le_comap d'.pos_le_comap d'.neg_le_comap d'.isCompl
      (disjoint_of_posDefOn d.posDefOn d'.negDefOn) (by rw [d.finrank_pos, d'.finrank_pos]) g
  have hneg : d.negChar g = d'.negChar g :=
    trace_subrepresentation_eq d.neg_le_comap d'.neg_le_comap d'.pos_le_comap d'.isCompl.symm
      (disjoint_of_posDefOn d'.posDefOn d.negDefOn).symm
      (by rw [d.finrank_neg, d'.finrank_neg]) g
  simp only [character, hpos, hneg]

end SignatureDecomposition

end Decomposition

section Cyclic

/-- Sums of `n`-th roots of unity are integral combinations of powers of a primitive root,
with multiplicities adding up to the number of summands. -/
theorem multiset_sum_eq_sum_count_pow {n : ℕ} [NeZero n] {ζ : ℂ} (hζ : IsPrimitiveRoot ζ n)
    (s : Multiset ℂ) (hs : ∀ r ∈ s, r ^ n = 1) :
    s.sum = ∑ j : Fin n, (s.count (ζ ^ (j : ℕ)) : ℂ) * ζ ^ (j : ℕ) ∧
      ∑ j : Fin n, s.count (ζ ^ (j : ℕ)) = Multiset.card s := by
  classical
  have hinj : Set.InjOn (fun j : Fin n => ζ ^ (j : ℕ)) (Finset.univ : Finset (Fin n)) :=
    fun i _ j _ hij => Fin.ext (hζ.pow_inj i.2 j.2 hij)
  have hmem : ∀ r ∈ s, r ∈ Finset.univ.image (fun j : Fin n => ζ ^ (j : ℕ)) := by
    intro r hr
    obtain ⟨i, hi, rfl⟩ := hζ.eq_pow_of_pow_eq_one (hs r hr)
    exact Finset.mem_image.mpr ⟨⟨i, hi⟩, Finset.mem_univ _, rfl⟩
  refine ⟨?_, ?_⟩
  · rw [Finset.sum_multiset_count_of_subset s _ fun r hr => hmem r (Multiset.mem_toFinset.mp hr),
      Finset.sum_image hinj]
    simp [nsmul_eq_mul]
  · rw [← Multiset.sum_count_eq_card hmem, Finset.sum_image hinj]

/-- The trace of a real operator `A` with `A ^ n = 1` is `∑ j, m j * ζ ^ j` for natural
multiplicities `m` (of the eigenvalues `ζ ^ j` of `A ⊗ ℂ`) summing to the dimension. -/
theorem exists_trace_eq_sum_pow {W : Type*} [AddCommGroup W] [Module ℝ W]
    [FiniteDimensional ℝ W] {n : ℕ} [NeZero n] {ζ : ℂ} (hζ : IsPrimitiveRoot ζ n)
    {A : W →ₗ[ℝ] W} (hA : A ^ n = 1) :
    ∃ m : Fin n → ℕ, ((LinearMap.trace ℝ W A : ℝ) : ℂ) = ∑ j, (m j : ℂ) * ζ ^ (j : ℕ) ∧
      ∑ j, m j = finrank ℝ W := by
  classical
  set B := Module.finBasis ℝ W
  set M := Complex.ofRealHom.mapMatrix (LinearMap.toMatrixAlgEquiv B A)
  have hM : M ^ n = 1 := by
    simp only [M, ← map_pow, hA, map_one]
  have hroots : ∀ r ∈ M.charpoly.roots, r ^ n = 1 := by
    intro r hr
    have hr' : r ∈ spectrum ℂ M := Matrix.mem_spectrum_iff_isRoot_charpoly.mpr
      ((Polynomial.mem_roots M.charpoly_monic.ne_zero).mp hr)
    have hpow := spectrum.pow_mem_pow M n hr'
    rw [hM, spectrum.mem_iff, ← map_one (algebraMap ℂ _), ← map_sub] at hpow
    by_contra hne
    exact hpow ((sub_ne_zero.mpr hne).isUnit.map _)
  obtain ⟨hsum, hcard⟩ := multiset_sum_eq_sum_count_pow hζ _ hroots
  refine ⟨fun j => M.charpoly.roots.count (ζ ^ (j : ℕ)), ?_, ?_⟩
  · rw [← hsum, ← Matrix.trace_eq_sum_roots_charpoly, LinearMap.trace_eq_matrix_trace ℝ B]
    simp [M, Matrix.trace, LinearMap.toMatrixAlgEquiv_apply, LinearMap.toMatrix_apply]
  · rw [hcard, IsAlgClosed.card_roots_eq_natDegree, Matrix.charpoly_natDegree_eq_dim,
      Fintype.card_fin]

end Cyclic

namespace SignatureDecomposition

variable {G V : Type*} [Group G] [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
  {ρ : Representation ℝ G V} {b : BilinForm ℝ V}

/-- Manuscript Lemma 3.1: if `g ^ p ^ (k + 1) = 1` (for instance `g` generates `C_{p^a}`,
`a ≥ 1`) and the signature character vanishes at `g`, then `p ∣ σ(b)`. -/
theorem prime_dvd_signature (d : SignatureDecomposition ρ b) {p k : ℕ} (hp : p.Prime) {g : G}
    (hg : g ^ p ^ (k + 1) = 1) (h : d.character g = 0) : (p : ℤ) ∣ signature b := by
  have : NeZero (p ^ (k + 1)) := ⟨pow_ne_zero _ hp.ne_zero⟩
  have hζ := Complex.isPrimitiveRoot_exp (p ^ (k + 1)) (NeZero.ne _)
  obtain ⟨m₁, hm₁, hs₁⟩ := exists_trace_eq_sum_pow hζ
    (A := ρ.subrepresentation d.pos d.pos_le_comap g) (by rw [← map_pow, hg, map_one])
  obtain ⟨m₂, hm₂, hs₂⟩ := exists_trace_eq_sum_pow hζ
    (A := ρ.subrepresentation d.neg d.neg_le_comap g) (by rw [← map_pow, hg, map_one])
  have key := prime_dvd_sum_of_character_vanishes p k hp _ hζ (fun j => (m₁ j : ℤ) - m₂ j) ?_
  · rw [signature, ← d.finrank_pos, ← d.finrank_neg, ← hs₁, ← hs₂]
    push_cast
    simpa [Finset.sum_sub_distrib] using key
  · simp only [character, posChar, negChar, Complex.ofReal_sub, hm₁, hm₂] at h
    rw [← h, ← Finset.sum_sub_distrib]
    push_cast
    simp [sub_mul]

end SignatureDecomposition

section Existence

variable {G : Type*} [Group G]

/-- Given a `G`-invariant inner product, the positive and negative spectral subspaces of the
self-adjoint operator representing `b` form an invariant signature decomposition. -/
theorem exists_signatureDecomposition_of_inner {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] (ρ : Representation ℝ G E)
    (hρ : ∀ g v w, inner ℝ (ρ g v) (ρ g w) = inner ℝ v w) {b : BilinForm ℝ E} (hb : b.IsSymm)
    (hnd : b.Nondegenerate) (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) :
    Nonempty (SignatureDecomposition ρ b) := by
  classical
  have hI : BilinForm.Nondegenerate (innerₗ E) :=
    ⟨fun v hv => inner_self_eq_zero.mp (hv v), fun v hv => inner_self_eq_zero.mp (hv v)⟩
  set T := b.symmCompOfNondegenerate (innerₗ E) hI
  have hT : ∀ v w, inner ℝ (T v) w = b v w := fun v w =>
    LinearMap.congr_fun (b.comp_symmCompOfNondegenerate_apply hI v) w
  have hTs : T.IsSymmetric := fun v w => by
    rw [hT, real_inner_comm, hT, hb.eq]
  have hcomm : ∀ g v, T (ρ g v) = ρ g (T v) := by
    intro g v
    refine ext_inner_right ℝ fun w => ?_
    rw [hT, ← ρ.self_inv_apply g w, hinv, hρ, hT]
  set e := hTs.eigenvectorBasis (rfl : finrank ℝ E = finrank ℝ E)
  set μ := hTs.eigenvalues (rfl : finrank ℝ E = finrank ℝ E)
  have hTe : ∀ v i, e.repr (T v) i = μ i * e.repr v i :=
    hTs.eigenvectorBasis_apply_self_apply rfl
  have hb_eq : ∀ v w, b v w = ∑ i, μ i * (e.repr v i * e.repr w i) := by
    intro v w
    rw [← hT, ← e.sum_inner_mul_inner]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [real_inner_comm, ← e.repr_apply_apply, ← e.repr_apply_apply, hTe, mul_assoc]
  have hcoord : ∀ w (c : ℝ), T w = c • w → ∀ j, μ j ≠ c → e.repr w j = 0 := by
    intro w c hw j hj
    have h := hTe w j
    rw [hw, map_smul, PiLp.smul_apply, smul_eq_mul] at h
    exact (mul_eq_zero.mp (by linarith : (c - μ j) * e.repr w j = 0)).resolve_left
      (sub_ne_zero.mpr hj.symm)
  have hzero : ∀ v, (∀ i, e.repr v i = 0) → v = 0 := fun v hv => by
    rw [← e.sum_repr v]
    simp [hv]
  have hμ : ∀ i, μ i ≠ 0 := by
    intro i hi
    refine e.orthonormal.ne_zero i (hnd.1 _ fun w => ?_)
    rw [hb_eq]
    exact Finset.sum_eq_zero fun j _ => by
      by_cases hij : j = i
      · simp [hij, hi]
      · simp [e.repr_self, hij]
  -- the subspace where the coordinates with eigenvalue in `S` vanish
  let Q : (ℝ → Prop) → Submodule ℝ E := fun S =>
    ⨅ (i) (_ : S (μ i)), LinearMap.ker (e.toBasis.coord i)
  have hQ : ∀ S v, v ∈ Q S ↔ ∀ i, S (μ i) → e.repr v i = 0 := by
    intro S v
    simp [Q, Submodule.mem_iInf, Basis.coord_apply, OrthonormalBasis.coe_toBasis_repr_apply]
  have hQe : ∀ S i, ¬ S (μ i) → e i ∈ Q S := by
    intro S i hi
    rw [hQ]
    intro j hj
    have hji : j ≠ i := fun h => hi (h ▸ hj)
    simp [e.repr_self, hji]
  have hQinv : ∀ S g, Q S ≤ (Q S).comap (ρ g) := by
    intro S g v hv
    rw [Submodule.mem_comap, hQ]
    intro i hi
    have hw : T (ρ g⁻¹ (e i)) = μ i • ρ g⁻¹ (e i) := by
      rw [hcomm, hTs.apply_eigenvectorBasis]
      simp
      rfl
    rw [e.repr_apply_apply, ← hρ g⁻¹, ρ.inv_self_apply, ← e.sum_inner_mul_inner]
    refine Finset.sum_eq_zero fun j _ => ?_
    by_cases hj : μ j = μ i
    · rw [← e.repr_apply_apply, (hQ S v).mp hv j (hj ▸ hi), mul_zero]
    · rw [real_inner_comm, ← e.repr_apply_apply, hcoord _ _ hw j hj, zero_mul]
  refine ⟨{
    pos := Q (· ≤ 0)
    neg := Q (0 ≤ ·)
    isCompl := ⟨?_, ?_⟩
    pos_le_comap := hQinv (· ≤ 0)
    neg_le_comap := hQinv (0 ≤ ·)
    posDefOn := ?_
    negDefOn := ?_
    orthogonal := ?_ }⟩
  · rw [Submodule.disjoint_def]
    intro v hP hN
    exact hzero v fun i => (le_total (μ i) 0).elim ((hQ (· ≤ 0) v).mp hP i) ((hQ (0 ≤ ·) v).mp hN i)
  · refine codisjoint_iff_le_sup.mpr fun v _ => ?_
    rw [← e.sum_repr v]
    refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ?_
    rcases (hμ i).lt_or_gt with h | h
    · exact Submodule.mem_sup_right (hQe (0 ≤ ·) i h.not_ge)
    · exact Submodule.mem_sup_left (hQe (· ≤ 0) i h.not_ge)
  · intro v hv hv0
    rw [hQ (· ≤ 0)] at hv
    obtain ⟨i, hi⟩ : ∃ i, e.repr v i ≠ 0 := by
      by_contra! h
      exact hv0 (hzero v h)
    rw [hb_eq]
    refine Finset.sum_pos' (fun j _ => ?_) ⟨i, Finset.mem_univ _, ?_⟩
    · rcases le_or_gt (μ j) 0 with h | h
      · simp [hv j h]
      · exact mul_nonneg h.le (mul_self_nonneg _)
    · have h : 0 < μ i := lt_of_not_ge fun h => hi (hv i h)
      exact mul_pos h (mul_self_pos.mpr hi)
  · intro v hv hv0
    rw [hQ (0 ≤ ·)] at hv
    obtain ⟨i, hi⟩ : ∃ i, e.repr v i ≠ 0 := by
      by_contra! h
      exact hv0 (hzero v h)
    rw [LinearMap.neg_apply, LinearMap.neg_apply, hb_eq, ← Finset.sum_neg_distrib]
    refine Finset.sum_pos' (fun j _ => ?_) ⟨i, Finset.mem_univ _, ?_⟩
    · rcases le_or_gt 0 (μ j) with h | h
      · simp [hv j h]
      · nlinarith [mul_self_nonneg (e.repr v j)]
    · have h : μ i < 0 := lt_of_not_ge fun h => hi (hv i h)
      nlinarith [mul_self_pos.mpr hi]
  · intro v hv w hw
    rw [hQ (· ≤ 0)] at hv
    rw [hQ (0 ≤ ·)] at hw
    rw [hb_eq]
    refine Finset.sum_eq_zero fun j _ => ?_
    rcases le_total (μ j) 0 with h | h
    · simp [hv j h]
    · simp [hw j h]

/-- Existence of an invariant signature decomposition for a finite group: average an inner
product over `G`, then take spectral subspaces of the `b`-operator. -/
theorem exists_signatureDecomposition [Finite G] {V : Type*} [AddCommGroup V] [Module ℝ V]
    [FiniteDimensional ℝ V] (ρ : Representation ℝ G V) {b : BilinForm ℝ V} (hb : b.IsSymm)
    (hnd : b.Nondegenerate) (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) :
    Nonempty (SignatureDecomposition ρ b) := by
  classical
  have := Fintype.ofFinite G
  set B := Module.finBasis ℝ V
  set q : V → V → ℝ := fun v w => ∑ g : G, ∑ i, B.repr (ρ g v) i * B.repr (ρ g w) i
  have hq_inv : ∀ h v w, q (ρ h v) (ρ h w) = q v w := by
    intro h v w
    simp only [q, ← mul_apply_eq_comp, ← map_mul]
    exact Fintype.sum_equiv (Equiv.mulRight h) _ _ fun g => rfl
  have hq_nonneg : ∀ v, 0 ≤ q v v := fun v =>
    Finset.sum_nonneg fun g _ => Finset.sum_nonneg fun i _ => mul_self_nonneg _
  have hq_def : ∀ v, q v v = 0 → v = 0 := by
    intro v hv
    have h1 := (Finset.sum_eq_zero_iff_of_nonneg fun g _ =>
      Finset.sum_nonneg fun i _ => mul_self_nonneg _).mp hv 1 (Finset.mem_univ _)
    have h2 : ∀ i, B.repr v i = 0 := fun i => by
      have := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_self_nonneg _).mp h1 i
        (Finset.mem_univ _)
      simpa using this
    exact B.repr.injective (by ext i; simp [h2])
  let core : InnerProductSpace.Core ℝ V :=
    { inner := q
      conj_inner_symm := fun v w => by simp [q, mul_comm]
      re_inner_nonneg := fun v => by simpa using hq_nonneg v
      add_left := fun u v w => by simp [q, add_mul, Finset.sum_add_distrib]
      smul_left := fun u v r => by simp [q, Finset.mul_sum, mul_assoc]
      definite := hq_def }
  let : NormedAddCommGroup V := @InnerProductSpace.Core.toNormedAddCommGroup ℝ V _ _ _ core
  let : InnerProductSpace ℝ V := InnerProductSpace.ofCore core.toCore
  exact exists_signatureDecomposition_of_inner ρ hq_inv hb hnd hinv

end Existence

section Sign

variable {G V : Type*} [Group G] [AddCommGroup V] [Module ℝ V]

open Classical in
/-- The equivariant signature `Sign_G(V, b) : G → ℂ` of manuscript (3.1): the character of any
invariant signature decomposition (`0` if there is none, which cannot happen for finite `G`
and nondegenerate `b`). -/
def equivariantSignature (ρ : Representation ℝ G V) (b : BilinForm ℝ V) : G → ℂ :=
  if h : Nonempty (SignatureDecomposition ρ b) then h.some.character else 0

variable [FiniteDimensional ℝ V] {ρ : Representation ℝ G V} {b : BilinForm ℝ V}

theorem equivariantSignature_eq (d : SignatureDecomposition ρ b) :
    equivariantSignature ρ b = d.character := by
  rw [equivariantSignature, dite_eq_left ⟨d⟩]
  exact SignatureDecomposition.character_eq _ _

theorem equivariantSignature_one [Finite G] (hb : b.IsSymm) (hnd : b.Nondegenerate)
    (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) : equivariantSignature ρ b 1 = signature b := by
  obtain ⟨d⟩ := exists_signatureDecomposition ρ hb hnd hinv
  rw [equivariantSignature_eq d, d.character_one]

/-- Manuscript Lemma 3.1: for `G` of order `p ^ a` with `a ≥ 1` (e.g. `G = C_{p^a} = ⟨g⟩`),
`Sign_G(V, b)(g) = 0` implies `p ∣ σ(V, b)`. -/
theorem prime_dvd_signature_of_equivariantSignature_eq_zero [Fintype G] (hb : b.IsSymm)
    (hnd : b.Nondegenerate) (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) {p k : ℕ}
    (hp : p.Prime) (hG : Fintype.card G = p ^ (k + 1)) {g : G}
    (h : equivariantSignature ρ b g = 0) : (p : ℤ) ∣ signature b := by
  obtain ⟨d⟩ := exists_signatureDecomposition ρ hb hnd hinv
  rw [equivariantSignature_eq d] at h
  exact d.prime_dvd_signature hp (hG ▸ pow_card_eq_one) h

end Sign

section Rational

open TensorProduct

variable {G V : Type*} [Group G] [AddCommGroup V] [Module ℚ V]

/-- The real representation `V_ℝ = ℝ ⊗[ℚ] V` of a rational representation. -/
@[simps]
def realRep (ρ : Representation ℚ G V) : Representation ℝ G (ℝ ⊗[ℚ] V) where
  toFun g := (ρ g).baseChange ℝ
  map_one' := by rw [map_one, LinearMap.baseChange_one]
  map_mul' g h := by rw [map_mul, LinearMap.baseChange_mul]

theorem baseChange_invariant {ρ : Representation ℚ G V} {b : BilinForm ℚ V}
    (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) (g : G) (x y : ℝ ⊗[ℚ] V) :
    BilinForm.baseChange ℝ b (realRep ρ g x) (realRep ρ g y) = BilinForm.baseChange ℝ b x y := by
  induction x using TensorProduct.inductionOn with
  | tmul a v =>
    induction y using TensorProduct.inductionOn with
    | tmul a' w => simp [hinv]
    | add y y' hy hy' => simp only [map_add, hy, hy']
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx']

theorem isSymm_baseChange_real {b : BilinForm ℚ V} (hb : b.IsSymm) :
    LinearMap.BilinForm.IsSymm (BilinForm.baseChange ℝ b) :=
  LinearMap.BilinForm.isSymm_iff.mpr
    (LinearMap.BilinForm.IsSymm.baseChange ℝ (LinearMap.BilinForm.isSymm_iff.mp hb))

theorem nondegenerate_baseChange_real [FiniteDimensional ℚ V] {b : BilinForm ℚ V}
    (hnd : b.Nondegenerate) : (BilinForm.baseChange ℝ b).Nondegenerate := by
  classical
  set B := Module.finBasis ℚ V
  rw [LinearMap.BilinForm.nondegenerate_iff_det_ne_zero B] at hnd
  rw [LinearMap.BilinForm.nondegenerate_iff_det_ne_zero (B.baseChange ℝ)]
  have hM : LinearMap.BilinForm.toMatrix (B.baseChange ℝ) (BilinForm.baseChange ℝ b) =
      (algebraMap ℚ ℝ).mapMatrix (LinearMap.BilinForm.toMatrix B b) := by
    ext i j
    simp [LinearMap.BilinForm.toMatrix_apply, Algebra.smul_def]
  rw [hM, ← RingHom.map_det]
  exact (map_ne_zero _).mpr hnd

/-- `Sign_G(V, b)` of a rational invariant form, manuscript (3.1), computed on `V_ℝ`. -/
def ratEquivariantSignature (ρ : Representation ℚ G V) (b : BilinForm ℚ V) : G → ℂ :=
  equivariantSignature (realRep ρ) (BilinForm.baseChange ℝ b)

/-- The signature `σ(V, b)` of a rational symmetric form. -/
def ratSignature (b : BilinForm ℚ V) : ℤ :=
  signature (BilinForm.baseChange ℝ b)

variable [FiniteDimensional ℚ V] {ρ : Representation ℚ G V} {b : BilinForm ℚ V}

theorem ratEquivariantSignature_one [Finite G] (hb : b.IsSymm) (hnd : b.Nondegenerate)
    (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) :
    ratEquivariantSignature ρ b 1 = ratSignature b :=
  equivariantSignature_one (isSymm_baseChange_real hb) (nondegenerate_baseChange_real hnd)
    (baseChange_invariant hinv)

/-- Manuscript Lemma 3.1 with rational coefficients: for `|G| = p ^ a`, `a ≥ 1`
(e.g. `G = C_{p^a} = ⟨g⟩`), `Sign_G(V, b)(g) = 0` implies `p ∣ σ(V, b)`. -/
theorem prime_dvd_ratSignature [Fintype G] (hb : b.IsSymm) (hnd : b.Nondegenerate)
    (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) {p k : ℕ} (hp : p.Prime)
    (hG : Fintype.card G = p ^ (k + 1)) {g : G} (h : ratEquivariantSignature ρ b g = 0) :
    (p : ℤ) ∣ ratSignature b :=
  prime_dvd_signature_of_equivariantSignature_eq_zero (isSymm_baseChange_real hb)
    (nondegenerate_baseChange_real hnd) (baseChange_invariant hinv) hp hG h

end Rational

end HSFormal

end
end

end _Consolidated_005

-- Source: HSFormal.FiniteMatrixSupport
section _Consolidated_006

@[expose] public section

/-!
# Exact finite-matrix support algebra

This is the finite algebra underlying support estimates and based cuts in
manuscript Sections 2 and 9. Matrix entries may lie in any semiring of the
stated type; in particular the results apply to the rational matrices in the
manuscript. No controlled-category or L-theory structure is assumed here.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Matrix
open scoped Classical

universe u v w r u' v'

variable {A : Type u} {B : Type v} {C : Type w} {R : Type r}

/-- A relation contains every pair connected by a nonzero matrix entry. The
first index is a target row and the second is a source column. -/
def MatrixSupportedBy [Zero R] (u : Matrix B A R) (support : B → A → Prop) : Prop :=
  ∀ b a, u b a ≠ 0 → support b a

theorem matrixSupportedBy_submatrix [Zero R] {A' : Type u'} {B' : Type v'}
    (u : Matrix B A R) (support : B → A → Prop)
    (f : A' → A) (g : B' → B) (hu : MatrixSupportedBy u support) :
    MatrixSupportedBy (u.submatrix g f) (fun b a ↦ support (g b) (f a)) := by
  intro b a hba
  exact hu (g b) (f a) hba

section Semiring

variable [NonUnitalNonAssocSemiring R]

/-- A nonzero entry of a rectangular product has an actual intermediate index
where both constituent entries are nonzero. -/
theorem matrix_mul_entry_nonzero_witness [Fintype B]
    (u : Matrix B A R) (v : Matrix C B R) (c : C) (a : A)
    (hca : (v * u) c a ≠ 0) :
    ∃ b, v c b ≠ 0 ∧ u b a ≠ 0 := by
  have hsum : (∑ b, v c b * u b a) ≠ 0 := by
    simpa only [Matrix.mul_apply] using hca
  obtain ⟨b, _, hb⟩ := Finset.exists_ne_zero_of_sum_ne_zero hsum
  exact ⟨b, left_ne_zero_of_mul hb, right_ne_zero_of_mul hb⟩

/-- Product support is contained in the relational composite of the two
supports, in the same order as the matrix composition. -/
theorem matrixSupportedBy_mul [Fintype B]
    (u : Matrix B A R) (v : Matrix C B R)
    (supportU : B → A → Prop) (supportV : C → B → Prop)
    (hu : MatrixSupportedBy u supportU) (hv : MatrixSupportedBy v supportV) :
    MatrixSupportedBy (v * u)
      (fun c a ↦ ∃ b, supportV c b ∧ supportU b a) := by
  intro c a hca
  obtain ⟨b, hvb, huba⟩ := matrix_mul_entry_nonzero_witness u v c a hca
  exact ⟨b, hv c b hvb, hu b a huba⟩

theorem matrixSupportedBy_add
    (u v : Matrix B A R) (supportU supportV : B → A → Prop)
    (hu : MatrixSupportedBy u supportU) (hv : MatrixSupportedBy v supportV) :
    MatrixSupportedBy (u + v) (fun b a ↦ supportU b a ∨ supportV b a) := by
  intro b a hba
  change u b a + v b a ≠ 0 at hba
  by_cases hu0 : u b a = 0
  · right
    apply hv b a
    intro hv0
    exact hba (by simp [hu0, hv0])
  · exact Or.inl (hu b a hu0)

/-- Cutting away rows where the prefix is zero gives an exact factorization
through a based subset, without changing any retained coefficients. -/
theorem matrix_mul_factors_through_rows [Fintype B]
    (u : Matrix B A R) (v : Matrix C B R) (rows : Set B)
    (hzero : ∀ b, b ∉ rows → ∀ a, u b a = 0) :
    v * u =
      v.submatrix id (Subtype.val : rows → B) *
      u.submatrix (Subtype.val : rows → B) id := by
  ext c a
  change (∑ b, v c b * u b a) = ∑ b : rows, v c b * u b a
  apply Finset.sum_congr_set rows
  · intro b hb
    rfl
  · intro b hb
    simp [hzero b hb a]

/-- The same exact factorization with its premise stated as containment of all
nonzero prefix rows, as in the manuscript's reachable-row cut. -/
theorem matrix_mul_factors_through_supported_rows [Fintype B]
    (u : Matrix B A R) (v : Matrix C B R) (rows : Set B)
    (hu : MatrixSupportedBy u (fun b _ ↦ b ∈ rows)) :
    v * u =
      v.submatrix id (Subtype.val : rows → B) *
      u.submatrix (Subtype.val : rows → B) id := by
  apply matrix_mul_factors_through_rows u v rows
  intro b hb a
  by_contra hba
  exact hb (hu b a hba)

end Semiring

end HSFormal

end
end

end _Consolidated_006

-- Source: HSFormal.ControlledMatrices
section _Consolidated_007

@[expose] public section

/-!
# Propagation and reachable-band factorizations for labelled rational matrices

These are finite-matrix foundations for manuscript Sections 2 and 9.  They prove
support bounds and an exact matrix factorization. They do not define the
asymptotic categories, Poincaré structures, or L-groups used by the manuscript.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix
open scoped Classical

universe u v w x u' v'

variable {A : Type u} {B : Type v} {C : Type w} {X : Type x}
variable [PseudoMetricSpace X]

/-- Every nonzero entry connects labels at distance at most `r`. The row label
is the target and the column label is the source. -/
def HasPropagationLE (u : Matrix B A ℚ)
    (source : A → X) (target : B → X) (r : ℝ) : Prop :=
  MatrixSupportedBy u (fun b a ↦ dist (target b) (source a) ≤ r)

theorem hasPropagationLE_mono (u : Matrix B A ℚ)
    (source : A → X) (target : B → X) {r s : ℝ}
    (hu : HasPropagationLE u source target r) (hrs : r ≤ s) :
    HasPropagationLE u source target s := by
  intro b a hba
  exact (hu b a hba).trans hrs

/-- Rectangular matrix multiplication adds propagation bounds; a nonzero
product entry has an actual nonzero intermediate summand. -/
theorem hasPropagationLE_mul [Fintype B]
    (u : Matrix B A ℚ) (v : Matrix C B ℚ)
    (source : A → X) (middle : B → X) (target : C → X)
    (r s : ℝ) (hu : HasPropagationLE u source middle r)
    (hv : HasPropagationLE v middle target s) :
    HasPropagationLE (v * u) source target (r + s) := by
  intro c a hca
  obtain ⟨b, hvb, huba⟩ := matrix_mul_entry_nonzero_witness u v c a hca
  calc
    dist (target c) (source a) ≤
        dist (target c) (middle b) + dist (middle b) (source a) :=
      dist_triangle _ _ _
    _ ≤ s + r := add_le_add (hv c b hvb) (hu b a huba)
    _ = r + s := add_comm _ _

theorem hasPropagationLE_add (u v : Matrix B A ℚ)
    (source : A → X) (target : B → X)
    (r s : ℝ) (hu : HasPropagationLE u source target r)
    (hv : HasPropagationLE v source target s) :
    HasPropagationLE (u + v) source target (max r s) := by
  have hsupport := matrixSupportedBy_add u v
    (fun b a ↦ dist (target b) (source a) ≤ r)
    (fun b a ↦ dist (target b) (source a) ≤ s) hu hv
  intro b a hba
  rcases hsupport b a hba with hr | hs
  · exact hr.trans (le_max_left r s)
  · exact hs.trans (le_max_right r s)

/-- Transpose, the manuscript's duality operation, preserves the bound. -/
theorem hasPropagationLE_transpose (u : Matrix B A ℚ)
    (source : A → X) (target : B → X) (r : ℝ)
    (hu : HasPropagationLE u source target r) :
    HasPropagationLE u.transpose target source r := by
  intro a b hab
  change u b a ≠ 0 at hab
  rw [dist_comm]
  exact hu b a hab

/-- Restricting rows and columns preserves the original labels and bound. -/
theorem hasPropagationLE_submatrix {A' : Type u'} {B' : Type v'}
    (u : Matrix B A ℚ) (source : A → X) (target : B → X)
    (f : A' → A) (g : B' → B) (r : ℝ)
    (hu : HasPropagationLE u source target r) :
    HasPropagationLE (u.submatrix g f) (source ∘ f) (target ∘ g) r := by
  exact matrixSupportedBy_submatrix u (fun b a ↦ dist (target b) (source a) ≤ r) f g hu

theorem hasPropagationLE_one [Fintype A] (label : A → X) :
    HasPropagationLE (1 : Matrix A A ℚ) label label 0 := by
  intro b a hba
  by_cases h : b = a
  · subst a
    simp
  · exact (hba (by simp [h])).elim

/-- Based diagonal projections have propagation zero. -/
theorem hasPropagationLE_diagonal_zero (d : A → ℚ) (label : A → X) :
    HasPropagationLE (Matrix.diagonal d) label label 0 := by
  intro b a hba
  by_cases h : b = a
  · subst a
    simp
  · exact (hba (Matrix.diagonal_apply_ne d h)).elim

/-- Any finite word of matrices of propagation at most `ε` has propagation
at most its length times `ε`. -/
theorem hasPropagationLE_word [Fintype A]
    (label : A → X) (word : List (Matrix A A ℚ)) (ε : ℝ)
    (hword : ∀ u ∈ word, HasPropagationLE u label label ε) :
    HasPropagationLE word.prod label label ((word.length : ℝ) * ε) := by
  revert hword
  induction word with
  | nil =>
      intro _
      simpa using hasPropagationLE_one label
  | cons u word ih =>
      intro hword
      have hu := hword u (by simp)
      have hw : ∀ v ∈ word, HasPropagationLE v label label ε := by
        intro v hv
        exact hword v (by simp [hv])
      have hmul := hasPropagationLE_mul word.prod u label label label
        ((word.length : ℝ) * ε) ε (ih hw) hu
      simpa only [List.prod_cons, List.length_cons, Nat.cast_add, Nat.cast_one,
        add_mul, one_mul] using hmul

/-- The fixed word-length bound needed for uniform control in Section 9. -/
theorem hasPropagationLE_bounded_word [Fintype A]
    (label : A → X) (word : List (Matrix A A ℚ)) (L : ℕ) (ε : ℝ)
    (hε : 0 ≤ ε) (hlength : word.length ≤ L)
    (hword : ∀ u ∈ word, HasPropagationLE u label label ε) :
    HasPropagationLE word.prod label label ((L : ℝ) * ε) := by
  exact hasPropagationLE_mono _ _ _ (hasPropagationLE_word label word ε hword)
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hlength) hε)

/-- Bounded-length matrix words preserve null propagation bounds even when the
basis type and its cardinality vary with the index. -/
theorem bounded_words_have_null_propagation
    (basis : ℕ → Type u) [∀ i, Fintype (basis i)]
    (label : ∀ i, basis i → X)
    (word : ∀ i, List (Matrix (basis i) (basis i) ℚ))
    (L : ℕ) (ε : ℕ → ℝ) (hε : Tendsto ε atTop (nhds 0))
    (hεnonneg : ∀ i, 0 ≤ ε i) (hlength : ∀ i, (word i).length ≤ L)
    (hword : ∀ i, ∀ u ∈ word i, HasPropagationLE u (label i) (label i) (ε i)) :
    ∃ δ : ℕ → ℝ, Tendsto δ atTop (nhds 0) ∧
      ∀ i, HasPropagationLE (word i).prod (label i) (label i) (δ i) := by
  refine ⟨fun i ↦ (L : ℝ) * ε i, ?_, ?_⟩
  · simpa only [mul_zero] using hε.const_mul (L : ℝ)
  · intro i
    exact hasPropagationLE_bounded_word (label i) (word i) L (ε i)
      (hεnonneg i) (hlength i) (hword i)

/-- The annular set of far rows that can be reached from a source in the
`t + κ` ball by a matrix of propagation at most `r`. -/
def reachableFarBand (middle : B → X) (y : X) (t κ r : ℝ) : Set B :=
  {b | t < dist (middle b) y ∧ dist (middle b) y ≤ t + κ + r}

theorem nonzero_row_mem_reachable_far_band
    (u : Matrix B A ℚ) (source : A → X) (middle : B → X)
    (y : X) (t κ r : ℝ) (hu : HasPropagationLE u source middle r)
    (hsource : ∀ a, dist (source a) y ≤ t + κ)
    (b : B) (a : A) (hba : u b a ≠ 0) (hfar : t < dist (middle b) y) :
    b ∈ reachableFarBand middle y t κ r := by
  refine ⟨hfar, ?_⟩
  calc
    dist (middle b) y ≤ dist (middle b) (source a) + dist (source a) y :=
      dist_triangle _ _ _
    _ ≤ r + (t + κ) := add_le_add (hu b a hba) (hsource a)
    _ = t + κ + r := add_comm _ _

/-- The based projection onto rows outside the radius-`t` ball. -/
def farProjection [Fintype B] (middle : B → X) (y : X) (t : ℝ) : Matrix B B ℚ :=
  Matrix.diagonal fun b ↦ if t < dist (middle b) y then 1 else 0

/-- The far projection is fixed by rational transpose duality. -/
theorem farProjection_transpose [Fintype B]
    (middle : B → X) (y : X) (t : ℝ) :
    (farProjection middle y t).transpose = farProjection middle y t := by
  exact Matrix.diagonal_transpose _

theorem farProjection_idempotent [Fintype B]
    (middle : B → X) (y : X) (t : ℝ) :
    farProjection middle y t * farProjection middle y t = farProjection middle y t := by
  simp only [farProjection, Matrix.diagonal_mul_diagonal]
  apply congrArg Matrix.diagonal
  funext b
  by_cases h : t < dist (middle b) y
  · simp [h]
  · simp [h]

theorem hasPropagationLE_farProjection [Fintype B]
    (middle : B → X) (y : X) (t : ℝ) :
    HasPropagationLE (farProjection middle y t) middle middle 0 := by
  exact hasPropagationLE_diagonal_zero _ middle

/-- An exact reachable-band factorization, rather than a propagation estimate
alone. Both factors are based row/column restrictions of the original maps;
their original propagation bounds are preserved by `hasPropagationLE_submatrix`.
The propagation of the prefix is the only bound needed at the cut. -/
theorem far_projection_factors_through_reachable_band [Fintype B]
    (u : Matrix B A ℚ) (v : Matrix C B ℚ)
    (source : A → X) (middle : B → X)
    (y : X) (t κ r : ℝ) (hu : HasPropagationLE u source middle r)
    (hsource : ∀ a, dist (source a) y ≤ t + κ) :
    v * (farProjection middle y t * u) =
      v.submatrix id (Subtype.val : reachableFarBand middle y t κ r → B) *
      u.submatrix (Subtype.val : reachableFarBand middle y t κ r → B) id := by
  have hsupport : MatrixSupportedBy (farProjection middle y t * u)
      (fun b _ ↦ b ∈ reachableFarBand middle y t κ r) := by
    intro b a hba
    have hfar : t < dist (middle b) y := by
      by_contra hn
      exact hba (by simp [farProjection, Matrix.diagonal_mul, hn])
    have huba : u b a ≠ 0 := by
      intro hu0
      exact hba (by simp [farProjection, Matrix.diagonal_mul, hu0])
    exact nonzero_row_mem_reachable_far_band u source middle y t κ r
      hu hsource b a huba hfar
  have hrestrict :
      (farProjection middle y t * u).submatrix
        (Subtype.val : reachableFarBand middle y t κ r → B) id =
      u.submatrix (Subtype.val : reachableFarBand middle y t κ r → B) id := by
    ext b a
    have hfar : t < dist (middle b) y := b.property.1
    simp only [Matrix.submatrix_apply, farProjection, Matrix.diagonal_mul, id_eq,
      ite_eq_left hfar, one_mul]
  simpa only [hrestrict] using matrix_mul_factors_through_supported_rows
    (farProjection middle y t * u) v (reachableFarBand middle y t κ r) hsupport

end HSFormal

end
end

end _Consolidated_007

-- Source: HSFormal.AsymptoticCategory
section _Consolidated_008

@[expose] public section

/-!
# The asymptotic category `𝒜_G(X)` of manuscript §2

Fix groups `G i` (finite), a group `H` acting on `X`, and homomorphisms `π i : G i →* H`
(the manuscript takes `G i = C_{p^{a_i}}`, `H = C_p`).  An object is a sequence of finite
free `G i`-sets `Fin (rank i) × G i` (left multiplication on the second factor) with labels
`(k, g) ↦ π i g • label i k`, equivariant through `π i`.  Every finite free `G i`-set with an
equivariant labelling is based-isomorphic to one of this form, which keeps the category small.

Morphisms are sequences of `G`-equivariant rational matrices whose propagation (2.1) tends to
zero, modulo eventual exact equality.  We build the prequotient category `AsymptoticObject π X`,
the quotient `AsymptoticCategory π X`, its `ℚ`-linear preadditive structure, zero object,
finite biproducts, transpose duality and Karoubi completion.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits
open scoped Classical ENNReal Topology

universe u

/-! ### Propagation, (2.1) and (2.2) -/

section Propagation

variable {A B C X : Type*} [PseudoEMetricSpace X]

/-- Manuscript (2.1): `prop u = sup_{u b a ≠ 0} d(target b, source a)`; empty sups are `0`. -/
def prop (u : Matrix B A ℚ) (source : A → X) (target : B → X) : ℝ≥0∞ :=
  ⨆ (b) (a) (_ : u b a ≠ 0), edist (target b) (source a)

variable {u v : Matrix B A ℚ} {source : A → X} {target : B → X}

theorem prop_le_iff {r : ℝ≥0∞} :
    prop u source target ≤ r ↔ ∀ b a, u b a ≠ 0 → edist (target b) (source a) ≤ r := by
  simp only [prop, iSup_le_iff]

theorem edist_le_prop {b : B} {a : A} (h : u b a ≠ 0) :
    edist (target b) (source a) ≤ prop u source target :=
  prop_le_iff.mp le_rfl b a h

/-- Manuscript (2.2), first inequality. -/
theorem prop_mul_le [Fintype B] (w : Matrix C B ℚ) (middle : B → X) (target' : C → X)
    (u : Matrix B A ℚ) :
    prop (w * u) source target' ≤ prop u source middle + prop w middle target' := by
  rw [prop_le_iff]
  intro c a h
  obtain ⟨b, hw, hu⟩ := matrix_mul_entry_nonzero_witness u w c a h
  calc edist (target' c) (source a)
      ≤ edist (target' c) (middle b) + edist (middle b) (source a) := edist_triangle _ _ _
    _ ≤ prop w middle target' + prop u source middle :=
        add_le_add (edist_le_prop hw) (edist_le_prop hu)
    _ = _ := add_comm _ _

/-- Manuscript (2.2), second inequality. -/
theorem prop_add_le :
    prop (u + v) source target ≤ max (prop u source target) (prop v source target) := by
  rw [prop_le_iff]
  intro b a h
  by_cases hu : u b a = 0
  · have hv : v b a ≠ 0 := by simpa [hu] using h
    exact (edist_le_prop hv).trans (le_max_right _ _)
  · exact (edist_le_prop hu).trans (le_max_left _ _)

@[simp]
theorem prop_zero : prop (0 : Matrix B A ℚ) source target = 0 :=
  le_antisymm (prop_le_iff.mpr fun _ _ h ↦ (h rfl).elim) bot_le

theorem prop_smul_le (c : ℚ) : prop (c • u) source target ≤ prop u source target :=
  prop_le_iff.mpr fun _ _ h ↦ edist_le_prop (right_ne_zero_of_mul h)

@[simp]
theorem prop_neg : prop (-u) source target = prop u source target := by
  simp only [prop, Matrix.neg_apply, ne_eq, neg_eq_zero]

/-- Duality: the transpose has the same propagation. -/
@[simp]
theorem prop_transpose : prop uᵀ target source = prop u source target := by
  simp only [prop, Matrix.transpose_apply]
  rw [iSup_comm]
  simp only [edist_comm]

theorem prop_submatrix_le {A' B' : Type*} (f : A' → A) (g : B' → B) :
    prop (u.submatrix g f) (source ∘ f) (target ∘ g) ≤ prop u source target :=
  prop_le_iff.mpr fun _ _ h ↦ edist_le_prop (u := u) h

theorem prop_diagonal [DecidableEq A] (d : A → ℚ) (label : A → X) : prop (diagonal d) label label = 0 := by
  refine le_antisymm (prop_le_iff.mpr fun b a h ↦ ?_) bot_le
  by_cases hba : b = a
  · simp [hba]
  · exact (h (diagonal_apply_ne d hba)).elim

theorem prop_one [DecidableEq A] (label : A → X) : prop (1 : Matrix A A ℚ) label label = 0 :=
  prop_diagonal _ label

/-- Bridge to the real-valued calculus of `HSFormal.ControlledMatrices`. -/
theorem prop_le_ofReal_iff {Y : Type*} [PseudoMetricSpace Y] {u : Matrix B A ℚ}
    {source : A → Y} {target : B → Y} {r : ℝ} (hr : 0 ≤ r) :
    prop u source target ≤ ENNReal.ofReal r ↔ HasPropagationLE u source target r := by
  rw [prop_le_iff]
  refine forall₂_congr fun b a ↦ imp_congr_right fun _ ↦ ?_
  rw [edist_dist, ENNReal.ofReal_le_ofReal_iff hr]

end Propagation

/-! ### Equivariant matrices between free bases `Fin n × Γ` -/

section Equivariant

variable {Γ : Type*} [Group Γ] {l m n : ℕ}

/-- `u (g • b') (g • b) = u b' b` for the free left action on `Fin n × Γ`. -/
def IsEquivariant (u : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) : Prop :=
  ∀ (g : Γ) (b' : Fin n × Γ) (b : Fin m × Γ), u (b'.1, g * b'.2) (b.1, g * b.2) = u b' b

namespace IsEquivariant

variable {u v : Matrix (Fin n × Γ) (Fin m × Γ) ℚ}

theorem zero : IsEquivariant (0 : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) := fun _ _ _ ↦ rfl

theorem add (hu : IsEquivariant u) (hv : IsEquivariant v) : IsEquivariant (u + v) :=
  fun g b' b ↦ by simp [hu g b' b, hv g b' b]

theorem neg (hu : IsEquivariant u) : IsEquivariant (-u) :=
  fun g b' b ↦ by simp [hu g b' b]

theorem smul (c : ℚ) (hu : IsEquivariant u) : IsEquivariant (c • u) :=
  fun g b' b ↦ by simp [hu g b' b]

theorem one : IsEquivariant (1 : Matrix (Fin n × Γ) (Fin n × Γ) ℚ) := by
  intro g b' b
  simp only [Matrix.one_apply, mul_right_inj, Prod.ext_iff]

theorem transpose (hu : IsEquivariant u) : IsEquivariant uᵀ :=
  fun g b' b ↦ hu g b b'

theorem diagonal (d : Fin n → ℚ) :
    IsEquivariant (Matrix.diagonal fun b : Fin n × Γ ↦ d b.1) := by
  intro g b' b
  by_cases h : b' = b
  · subst h; simp
  · have h' : ((b'.1, g * b'.2) : Fin n × Γ) ≠ (b.1, g * b.2) := by
      simpa [Prod.ext_iff] using fun h1 h2 ↦ h (Prod.ext h1 h2)
    rw [diagonal_apply_ne _ h, diagonal_apply_ne _ h']

theorem mul [Fintype Γ] {w : Matrix (Fin l × Γ) (Fin n × Γ) ℚ} (hw : IsEquivariant w)
    (hu : IsEquivariant u) : IsEquivariant (w * u) := by
  intro g c a
  simp only [Matrix.mul_apply]
  rw [← (Equiv.prodCongr (Equiv.refl (Fin n)) (Equiv.mulLeft g)).sum_comp]
  refine Finset.sum_congr rfl fun b _ ↦ ?_
  change w (c.1, g * c.2) (b.1, g * b.2) * u (b.1, g * b.2) (a.1, g * a.2) = _
  rw [hw g c b, hu g b a]

end IsEquivariant

end Equivariant

theorem tendsto_zero_of_le {a b : ℕ → ℝ≥0∞} (hb : Tendsto b atTop (𝓝 0)) (h : ∀ i, a i ≤ b i) :
    Tendsto a atTop (𝓝 0) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hb (fun _ ↦ zero_le) h

theorem tendsto_zero_of_forall_eq_zero {a : ℕ → ℝ≥0∞} (h : ∀ i, a i = 0) :
    Tendsto a atTop (𝓝 0) := by
  rw [show a = fun _ ↦ 0 from funext h]
  exact tendsto_const_nhds

theorem tendsto_zero_of_eventually_le {a b : ℕ → ℝ≥0∞} (hb : Tendsto b atTop (𝓝 0))
    (h : ∀ᶠ i in atTop, a i ≤ b i) : Tendsto a atTop (𝓝 0) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hb
    (Eventually.of_forall fun _ ↦ zero_le) h

/-! ### Objects and controlled families -/

/-- Every finite free `Γ`-set with a labelling equivariant through `ρ` is, by an equivariant
label-preserving bijection, a basis `Fin n × Γ` with labels `(k, g) ↦ ρ g • ℓ₀ k`. -/
theorem exists_equiv_fin_prod_of_free {H Γ B Z : Type*} [Group H] [Group Γ] [MulAction Γ B]
    [Finite B] [MulAction H Z] (hfree : ∀ (g : Γ) (b : B), g • b = b → g = 1) (ρ : Γ →* H)
    (ℓ : B → Z) (hℓ : ∀ (g : Γ) b, ℓ (g • b) = ρ g • ℓ b) :
    ∃ (n : ℕ) (e : Fin n × Γ ≃ B) (ℓ₀ : Fin n → Z),
      (∀ (g : Γ) (p : Fin n × Γ), e (p.1, g * p.2) = g • e p) ∧
        ∀ p, ℓ (e p) = ρ p.2 • ℓ₀ p.1 := by
  let Q := MulAction.orbitRel.Quotient Γ B
  let e₀ : Fin (Nat.card Q) ≃ Q := (Finite.equivFin Q).symm
  let f : Fin (Nat.card Q) × Γ → B := fun p ↦ p.2 • (e₀ p.1).out
  have hmk : ∀ p, (⟦f p⟧ : Q) = e₀ p.1 := fun p ↦
    (Quotient.sound (MulAction.mem_orbit _ p.2)).trans (Quotient.out_eq _)
  have hinj : Function.Injective f := by
    rintro ⟨k, g⟩ ⟨k', g'⟩ h
    have hk : k = k' := e₀.injective ((hmk (k, g)).symm.trans ((congrArg _ h).trans (hmk _)))
    subst hk
    have : (g'⁻¹ * g) • (e₀ k).out = (e₀ k).out := by
      rw [← smul_smul, show g • (e₀ k).out = g' • (e₀ k).out from h, inv_smul_smul]
    rw [inv_mul_eq_one.mp (hfree _ _ this)]
  have hsurj : Function.Surjective f := by
    intro b
    obtain ⟨g, hg⟩ := Quotient.mk_out (s := MulAction.orbitRel Γ B) b
    refine ⟨(e₀.symm ⟦b⟧, g⁻¹), ?_⟩
    simp only [f, Equiv.apply_symm_apply]
    rw [← hg, inv_smul_smul]
  refine ⟨_, Equiv.ofBijective f ⟨hinj, hsurj⟩, fun k ↦ ℓ (e₀ k).out, fun g p ↦ ?_, fun p ↦ ?_⟩
  · show f (p.1, g * p.2) = g • f p
    simp [f, smul_smul]
  · show ℓ (f p) = _
    simp [f, hℓ]

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)]

/-- An object of `𝒜_G(X)`: at index `i` the free `G i`-basis `Fin (rank i) × G i`, whose orbit
representatives `(k, 1)` carry the labels `label i k`. -/
structure AsymptoticObject (π : ∀ i, G i →* H) (X : Type u) where
  rank : ℕ → ℕ
  label : ∀ i, Fin (rank i) → X

namespace AsymptoticObject

variable {π : ∀ i, G i →* H} {X : Type u}

/-- Rational matrix families, target rows and source columns. -/
abbrev Family (M N : AsymptoticObject π X) : Type :=
  ∀ i, Matrix (Fin (N.rank i) × G i) (Fin (M.rank i) × G i) ℚ

section Label

variable [MulAction H X]

/-- The labelling of the whole free basis, equivariant through `π i`. -/
def fullLabel (M : AsymptoticObject π X) (i : ℕ) (b : Fin (M.rank i) × G i) : X :=
  π i b.2 • M.label i b.1

theorem fullLabel_smul (M : AsymptoticObject π X) (i : ℕ) (g : G i)
    (b : Fin (M.rank i) × G i) : M.fullLabel i (b.1, g * b.2) = π i g • M.fullLabel i b := by
  simp [fullLabel, smul_smul]

@[simp]
theorem fullLabel_one (M : AsymptoticObject π X) (i : ℕ) (k : Fin (M.rank i)) :
    M.fullLabel i (k, 1) = M.label i k := by
  simp [fullLabel]

/-- The manuscript's objects (sequences of finite free `G i`-sets `B i` with labels equivariant
through `π i`) are based-isomorphic to objects of `AsymptoticObject π X`. -/
theorem exists_of_free (B : ℕ → Type*) [∀ i, MulAction (G i) (B i)] [∀ i, Finite (B i)]
    (hfree : ∀ i (g : G i) (b : B i), g • b = b → g = 1) (ℓ : ∀ i, B i → X)
    (hℓ : ∀ i (g : G i) b, ℓ i (g • b) = π i g • ℓ i b) :
    ∃ (M : AsymptoticObject π X) (e : ∀ i, Fin (M.rank i) × G i ≃ B i),
      ∀ i, (∀ (g : G i) p, e i (p.1, g * p.2) = g • e i p) ∧
        ∀ p, ℓ i (e i p) = M.fullLabel i p := by
  choose n e ℓ₀ he hℓ₀ using fun i ↦ exists_equiv_fin_prod_of_free (hfree i) (π i) (ℓ i) (hℓ i)
  exact ⟨⟨n, ℓ₀⟩, e, fun i ↦ ⟨he i, hℓ₀ i⟩⟩

end Label

variable [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)]

/-- The propagation sequence `i ↦ prop (f i)`. -/
def propSeq (M N : AsymptoticObject π X) (f : Family M N) (i : ℕ) : ℝ≥0∞ :=
  prop (f i) (M.fullLabel i) (N.fullLabel i)

/-- Morphisms of `𝒜_G(X)` before passing to eventual equality: equivariant matrix sequences
satisfying (2.1). -/
structure IsControlled (M N : AsymptoticObject π X) (f : Family M N) : Prop where
  equivariant : ∀ i, IsEquivariant (f i)
  tendsto_prop : Tendsto (propSeq M N f) atTop (𝓝 0)

section Control

variable {M N P : AsymptoticObject π X}

omit [∀ i, Fintype (G i)] in
theorem isControlled_zero : IsControlled M N 0 :=
  ⟨fun _ ↦ IsEquivariant.zero, tendsto_zero_of_forall_eq_zero fun _ ↦ by simp [propSeq]⟩

omit [∀ i, Fintype (G i)] in
theorem isControlled_add {f g : Family M N} (hf : IsControlled M N f)
    (hg : IsControlled M N g) : IsControlled M N (f + g) :=
  ⟨fun i ↦ (hf.equivariant i).add (hg.equivariant i),
    tendsto_zero_of_le (by simpa [propSeq] using hf.tendsto_prop.max hg.tendsto_prop)
      fun _ ↦ prop_add_le⟩

omit [∀ i, Fintype (G i)] in
theorem isControlled_smul (c : ℚ) {f : Family M N} (hf : IsControlled M N f) :
    IsControlled M N (c • f) :=
  ⟨fun i ↦ (hf.equivariant i).smul c, tendsto_zero_of_le hf.tendsto_prop
    fun _ ↦ prop_smul_le c⟩

omit [∀ i, Fintype (G i)] in
theorem isControlled_id (M : AsymptoticObject π X) : IsControlled M M fun _ ↦ 1 :=
  ⟨fun _ ↦ IsEquivariant.one, tendsto_zero_of_forall_eq_zero fun i ↦ prop_one (M.fullLabel i)⟩

theorem isControlled_comp {f : Family M N} {g : Family N P} (hf : IsControlled M N f)
    (hg : IsControlled N P g) : IsControlled M P fun i ↦ g i * f i :=
  ⟨fun i ↦ (hg.equivariant i).mul (hf.equivariant i),
    tendsto_zero_of_le (by simpa [propSeq] using hf.tendsto_prop.add hg.tendsto_prop)
      fun i ↦ prop_mul_le _ _ _ _⟩

end Control

/-- The controlled families form a rational subspace. -/
def homSubmodule (M N : AsymptoticObject π X) : Submodule ℚ (Family M N) where
  carrier := {f | IsControlled M N f}
  zero_mem' := isControlled_zero
  add_mem' hf hg := isControlled_add hf hg
  smul_mem' c _ hf := isControlled_smul c hf

/-- The prequotient category: honest controlled families, no identifications. -/
instance category : Category.{0} (AsymptoticObject π X) where
  Hom M N := homSubmodule M N
  id M := ⟨fun _ ↦ 1, isControlled_id M⟩
  comp f g := ⟨fun i ↦ g.1 i * f.1 i, isControlled_comp f.2 g.2⟩
  id_comp f := Subtype.ext <| funext fun i ↦ Matrix.mul_one (f.1 i)
  comp_id f := Subtype.ext <| funext fun i ↦ Matrix.one_mul (f.1 i)
  assoc f g h := Subtype.ext <| funext fun i ↦ (Matrix.mul_assoc (h.1 i) (g.1 i) (f.1 i)).symm

instance preadditive : Preadditive (AsymptoticObject π X) where
  homGroup M N := inferInstanceAs (AddCommGroup (homSubmodule M N))
  add_comp _ _ _ f f' g := Subtype.ext <| funext fun i ↦ Matrix.mul_add (g.1 i) (f.1 i) (f'.1 i)
  comp_add _ _ _ f g g' := Subtype.ext <| funext fun i ↦ Matrix.add_mul (g.1 i) (g'.1 i) (f.1 i)

instance linear : Linear ℚ (AsymptoticObject π X) where
  homModule M N := inferInstanceAs (Module ℚ (homSubmodule M N))
  smul_comp _ _ _ c f g := Subtype.ext <| funext fun i ↦ Matrix.mul_smul (g.1 i) c (f.1 i)
  comp_smul _ _ _ f c g := Subtype.ext <| funext fun i ↦ Matrix.smul_mul c (g.1 i) (f.1 i)

section Simp

variable {M N P : AsymptoticObject π X}

theorem hom_ext {f g : M ⟶ N} (h : ∀ i, f.1 i = g.1 i) : f = g :=
  Subtype.ext (funext h)

@[simp] theorem id_val (i : ℕ) : (𝟙 M : M ⟶ M).1 i = 1 := rfl
@[simp] theorem comp_val (f : M ⟶ N) (g : N ⟶ P) (i : ℕ) : (f ≫ g).1 i = g.1 i * f.1 i := rfl
@[simp] theorem zero_val (i : ℕ) : (0 : M ⟶ N).1 i = 0 := rfl
@[simp] theorem add_val (f g : M ⟶ N) (i : ℕ) : (f + g).1 i = f.1 i + g.1 i := rfl
@[simp] theorem neg_val (f : M ⟶ N) (i : ℕ) : (-f).1 i = -f.1 i := rfl
@[simp] theorem sub_val (f g : M ⟶ N) (i : ℕ) : (f - g).1 i = f.1 i - g.1 i := rfl
@[simp] theorem smul_val (c : ℚ) (f : M ⟶ N) (i : ℕ) : (c • f).1 i = c • f.1 i := rfl

theorem equivariant (f : M ⟶ N) (i : ℕ) : IsEquivariant (f.1 i) := f.2.equivariant i

theorem tendsto_propSeq (f : M ⟶ N) : Tendsto (propSeq M N f.1) atTop (𝓝 0) :=
  f.2.tendsto_prop

end Simp

/-! ### Based free summands -/

section Summands

/-- An injective, label-preserving map of orbit representatives: a based free summand. -/
structure OrbitEmbedding (M N : AsymptoticObject π X) where
  toFun : ∀ i, Fin (M.rank i) → Fin (N.rank i)
  injective : ∀ i, Function.Injective (toFun i)
  label_toFun : ∀ i k, N.label i (toFun i k) = M.label i k

/-- The based projection onto the orbits satisfying `P`; it has propagation zero. -/
def diagProj (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) : M ⟶ M :=
  ⟨fun i ↦ diagonal fun b ↦ if P i b.1 then 1 else 0,
    ⟨fun i ↦ IsEquivariant.diagonal fun k ↦ if P i k then 1 else 0,
      tendsto_zero_of_forall_eq_zero fun i ↦ prop_diagonal _ (M.fullLabel i)⟩⟩

@[simp]
theorem diagProj_val (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) (i : ℕ) :
    (M.diagProj P).1 i = diagonal fun b ↦ if P i b.1 then 1 else 0 := rfl

theorem diagProj_comp_diagProj (M : AsymptoticObject π X) (P Q : ∀ i, Fin (M.rank i) → Prop)
    (h : ∀ i k, P i k → Q i k) :
    M.diagProj P ≫ M.diagProj Q = M.diagProj P ∧ M.diagProj Q ≫ M.diagProj P = M.diagProj P := by
  constructor <;> refine hom_ext fun i ↦ ?_ <;>
    simp only [comp_val, diagProj_val, diagonal_mul_diagonal] <;>
    congr 1 <;> funext b <;> by_cases hP : P i b.1 <;> simp [hP, h i b.1]

theorem diagProj_true (M : AsymptoticObject π X) : M.diagProj (fun _ _ ↦ True) = 𝟙 M :=
  hom_ext fun i ↦ by simp [Matrix.diagonal_one]

theorem diagProj_add_compl (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    M.diagProj P + M.diagProj (fun i k ↦ ¬ P i k) = 𝟙 M := by
  refine hom_ext fun i ↦ ?_
  simp only [add_val, diagProj_val, diagonal_add, id_val]
  rw [← diagonal_one]
  congr 1; funext b; by_cases hP : P i b.1 <;> simp [hP]

namespace OrbitEmbedding

variable {M N P : AsymptoticObject π X} (e : OrbitEmbedding M N)

/-- The induced injection of free bases. -/
def basisMap (i : ℕ) (b : Fin (M.rank i) × G i) : Fin (N.rank i) × G i :=
  (e.toFun i b.1, b.2)

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem basisMap_injective (i : ℕ) : Function.Injective (e.basisMap i) := by
  rintro ⟨k, g⟩ ⟨k', g'⟩ h
  simp only [basisMap, Prod.mk.injEq] at h
  rw [e.injective i h.1, h.2]

omit [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem fullLabel_basisMap (i : ℕ) (b : Fin (M.rank i) × G i) :
    N.fullLabel i (e.basisMap i b) = M.fullLabel i b := by
  simp [fullLabel, basisMap, e.label_toFun]

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem mem_range_basisMap (i : ℕ) (c : Fin (N.rank i) × G i) :
    c ∈ Set.range (e.basisMap i) ↔ c.1 ∈ Set.range (e.toFun i) := by
  constructor
  · rintro ⟨b, rfl⟩; exact ⟨b.1, rfl⟩
  · rintro ⟨k, hk⟩; exact ⟨(k, c.2), by simp [basisMap, hk]⟩

/-- The matrix of the summand inclusion. -/
def inclMatrix (i : ℕ) : Matrix (Fin (N.rank i) × G i) (Fin (M.rank i) × G i) ℚ :=
  (1 : Matrix (Fin (N.rank i) × G i) (Fin (N.rank i) × G i) ℚ).submatrix id (e.basisMap i)

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem inclMatrix_apply (i : ℕ) (c : Fin (N.rank i) × G i) (b : Fin (M.rank i) × G i) :
    e.inclMatrix i c b = if c = e.basisMap i b then 1 else 0 := by
  simp [inclMatrix, Matrix.one_apply]

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem inclMatrix_equivariant (i : ℕ) : IsEquivariant (e.inclMatrix i) := by
  intro g c b
  simp only [inclMatrix_apply, basisMap, Prod.ext_iff, mul_right_inj]

omit [∀ i, Fintype (G i)] in
theorem prop_inclMatrix (i : ℕ) : prop (e.inclMatrix i) (M.fullLabel i) (N.fullLabel i) = 0 := by
  refine le_antisymm (prop_le_iff.mpr fun c b h ↦ ?_) bot_le
  have hc : c = e.basisMap i b := by
    by_contra hne
    exact h (by simp [inclMatrix_apply, hne])
  simp [hc, fullLabel_basisMap]

omit [MulAction H X] [PseudoEMetricSpace X] in
theorem mul_inclMatrix {A : Type*} (i : ℕ) (f : Matrix A (Fin (N.rank i) × G i) ℚ) :
    f * e.inclMatrix i = f.submatrix id (e.basisMap i) := by
  ext a b
  simp [Matrix.mul_apply, inclMatrix_apply]

omit [MulAction H X] [PseudoEMetricSpace X] in
theorem inclMatrix_transpose_mul {A : Type*} (i : ℕ) (f : Matrix (Fin (N.rank i) × G i) A ℚ) :
    (e.inclMatrix i)ᵀ * f = f.submatrix (e.basisMap i) id := by
  ext b a
  simp [Matrix.mul_apply, inclMatrix_apply]

/-- The inclusion of the based summand. -/
def incl : M ⟶ N :=
  ⟨e.inclMatrix, ⟨e.inclMatrix_equivariant,
    tendsto_zero_of_forall_eq_zero fun i ↦ e.prop_inclMatrix i⟩⟩

/-- The based projection onto the summand, the transpose of `incl`. -/
def proj : N ⟶ M :=
  ⟨fun i ↦ (e.inclMatrix i)ᵀ, ⟨fun i ↦ (e.inclMatrix_equivariant i).transpose,
    tendsto_zero_of_forall_eq_zero fun i ↦ by simp [propSeq, e.prop_inclMatrix i]⟩⟩

@[simp] theorem incl_val (i : ℕ) : e.incl.1 i = e.inclMatrix i := rfl
@[simp] theorem proj_val (i : ℕ) : e.proj.1 i = (e.inclMatrix i)ᵀ := rfl

@[simp]
theorem incl_proj : e.incl ≫ e.proj = 𝟙 M := by
  refine hom_ext fun i ↦ ?_
  simp only [comp_val, incl_val, proj_val, id_val, inclMatrix_transpose_mul]
  ext b b'
  simp [inclMatrix_apply, Matrix.one_apply, (e.basisMap_injective i).eq_iff]

theorem proj_incl : e.proj ≫ e.incl = N.diagProj fun i k ↦ k ∈ Set.range (e.toFun i) := by
  refine hom_ext fun i ↦ ?_
  simp only [comp_val, incl_val, proj_val, diagProj_val]
  ext c c'
  simp only [Matrix.mul_apply, transpose_apply, inclMatrix_apply, diagonal_apply,
    ← e.mem_range_basisMap]
  by_cases hc : c ∈ Set.range (e.basisMap i)
  · obtain ⟨b, rfl⟩ := hc
    rw [Finset.sum_eq_single b]
    · by_cases h : c' = e.basisMap i b
      · simp [h]
      · simp [h, Ne.symm h]
    · intro b' _ hb'
      simp [(e.basisMap_injective i).eq_iff, Ne.symm hb']
    · simp
  · rw [Finset.sum_eq_zero fun b _ ↦ by rw [ite_eq_right fun h ↦ hc ⟨b, h.symm⟩, zero_mul]]
    simp [hc]

theorem incl_comp (f : N ⟶ P) (i : ℕ) : (e.incl ≫ f).1 i = (f.1 i).submatrix id (e.basisMap i) :=
  e.mul_inclMatrix i (f.1 i)

theorem comp_proj (f : P ⟶ N) (i : ℕ) : (f ≫ e.proj).1 i = (f.1 i).submatrix (e.basisMap i) id :=
  e.inclMatrix_transpose_mul i (f.1 i)

/-- Inclusions of summands with disjoint orbit images are orthogonal. -/
theorem incl_proj_eq_zero {M' : AsymptoticObject π X} (e' : OrbitEmbedding M' N)
    (h : ∀ i k k', e.toFun i k ≠ e'.toFun i k') : e.incl ≫ e'.proj = 0 := by
  refine hom_ext fun i ↦ ?_
  ext b b'
  simp only [comp_val, incl_val, proj_val, inclMatrix_transpose_mul, submatrix_apply,
    inclMatrix_apply, zero_val, Matrix.zero_apply, id]
  rw [ite_eq_right]
  simp only [basisMap, Prod.ext_iff, not_and]
  exact fun h' ↦ absurd h'.symm (h i b'.1 b.1)

end OrbitEmbedding

/-- The based summand on the orbits satisfying `P`. -/
def restrict (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    AsymptoticObject π X where
  rank i := Fintype.card {k // P i k}
  label i k := M.label i ((Fintype.equivFin {k // P i k}).symm k)

/-- The orbit embedding of a restriction. -/
def restrictEmb (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    OrbitEmbedding (M.restrict P) M where
  toFun i k := ((Fintype.equivFin {k // P i k}).symm k).1
  injective _ := Subtype.val_injective.comp (Equiv.injective _)
  label_toFun _ _ := rfl

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem mem_range_restrictEmb (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop)
    (i : ℕ) (k : Fin (M.rank i)) : k ∈ Set.range ((M.restrictEmb P).toFun i) ↔ P i k := by
  constructor
  · rintro ⟨k', rfl⟩
    exact ((Fintype.equivFin {k // P i k}).symm k').2
  · intro hk
    exact ⟨Fintype.equivFin {k // P i k} ⟨k, hk⟩, by simp [restrictEmb]⟩

theorem restrict_proj_incl (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    (M.restrictEmb P).proj ≫ (M.restrictEmb P).incl = M.diagProj P := by
  rw [OrbitEmbedding.proj_incl]
  simp only [mem_range_restrictEmb]

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem restrictEmb_disjoint (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop)
    (i : ℕ) (k : Fin ((M.restrict P).rank i)) (k' : Fin ((M.restrict fun i k ↦ ¬ P i k).rank i)) :
    (M.restrictEmb P).toFun i k ≠ (M.restrictEmb fun i k ↦ ¬ P i k).toFun i k' := by
  intro h
  have h1 := (M.mem_range_restrictEmb P i _).mp ⟨k, rfl⟩
  have h2 := (M.mem_range_restrictEmb (fun i k ↦ ¬ P i k) i _).mp ⟨k', rfl⟩
  exact h2 (h ▸ h1)

/-- The splitting `M = restrict P ⊕ restrict ¬P` as a bilimit bicone in the prequotient. -/
def restrictBicone (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    BinaryBicone (M.restrict P) (M.restrict fun i k ↦ ¬ P i k) where
  pt := M
  fst := (M.restrictEmb P).proj
  snd := (M.restrictEmb _).proj
  inl := (M.restrictEmb P).incl
  inr := (M.restrictEmb _).incl
  inl_fst := OrbitEmbedding.incl_proj _
  inl_snd := OrbitEmbedding.incl_proj_eq_zero _ _ (M.restrictEmb_disjoint P)
  inr_fst := OrbitEmbedding.incl_proj_eq_zero _ _ fun i k k' h ↦
    M.restrictEmb_disjoint P i k' k h.symm
  inr_snd := OrbitEmbedding.incl_proj _

theorem restrictBicone_total (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    (M.restrictBicone P).fst ≫ (M.restrictBicone P).inl +
      (M.restrictBicone P).snd ≫ (M.restrictBicone P).inr = 𝟙 M := by
  simp only [restrictBicone, restrict_proj_incl]
  exact diagProj_add_compl M P

/-! ### Zero object and biproducts -/

/-- The object with empty bases. -/
def zeroObj : AsymptoticObject π X := ⟨fun _ ↦ 0, fun _ k ↦ k.elim0⟩

theorem isZero_zeroObj : IsZero (zeroObj : AsymptoticObject π X) :=
  (IsZero.iff_id_eq_zero _).mpr <| hom_ext fun i ↦ by ext b; exact b.1.elim0

instance hasZeroObject : HasZeroObject (AsymptoticObject π X) := ⟨⟨_, isZero_zeroObj⟩⟩

/-- Direct sum: disjoint union of the bases. -/
def biprodObj (M N : AsymptoticObject π X) : AsymptoticObject π X where
  rank i := M.rank i + N.rank i
  label i := Fin.append (M.label i) (N.label i)

def inlEmb (M N : AsymptoticObject π X) : OrbitEmbedding M (biprodObj M N) where
  toFun i := Fin.castAdd (N.rank i)
  injective _ := Fin.castAdd_injective _ _
  label_toFun _ k := Fin.append_left _ _ k

def inrEmb (M N : AsymptoticObject π X) : OrbitEmbedding N (biprodObj M N) where
  toFun i := Fin.natAdd (M.rank i)
  injective _ := Fin.natAdd_injective _ _
  label_toFun _ k := Fin.append_right _ _ k

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem inlEmb_ne_inrEmb (M N : AsymptoticObject π X) (i : ℕ) (k : Fin (M.rank i))
    (k' : Fin (N.rank i)) : (inlEmb M N).toFun i k ≠ (inrEmb M N).toFun i k' := by
  intro h
  have := congrArg Fin.val h
  simp only [inlEmb, inrEmb, Fin.val_castAdd, Fin.val_natAdd] at this
  omega

def biprodBicone (M N : AsymptoticObject π X) : BinaryBicone M N where
  pt := biprodObj M N
  fst := (inlEmb M N).proj
  snd := (inrEmb M N).proj
  inl := (inlEmb M N).incl
  inr := (inrEmb M N).incl
  inl_fst := OrbitEmbedding.incl_proj _
  inl_snd := OrbitEmbedding.incl_proj_eq_zero _ _ (inlEmb_ne_inrEmb M N)
  inr_fst := OrbitEmbedding.incl_proj_eq_zero _ _ fun i k k' h ↦
    inlEmb_ne_inrEmb M N i k' k h.symm
  inr_snd := OrbitEmbedding.incl_proj _

theorem biprodBicone_total (M N : AsymptoticObject π X) :
    (biprodBicone M N).fst ≫ (biprodBicone M N).inl +
      (biprodBicone M N).snd ≫ (biprodBicone M N).inr = 𝟙 (biprodObj M N) := by
  simp only [biprodBicone, OrbitEmbedding.proj_incl]
  refine hom_ext fun i ↦ ?_
  erw [add_val]
  simp only [diagProj_val, diagonal_add, id_val]
  rw [← diagonal_one]
  congr 1
  funext b
  have h1 : ∀ k, k ∈ Set.range ((inlEmb M N).toFun i) → k ∉ Set.range ((inrEmb M N).toFun i) := by
    rintro _ ⟨k, rfl⟩ ⟨k', hk'⟩
    exact inlEmb_ne_inrEmb M N i k k' hk'.symm
  have h2 : b.1 ∈ Set.range ((inlEmb M N).toFun i) ∨ b.1 ∈ Set.range ((inrEmb M N).toFun i) := by
    refine Fin.addCases (fun k ↦ ?_) (fun k ↦ ?_) b.1
    · exact Or.inl ⟨k, rfl⟩
    · exact Or.inr ⟨k, rfl⟩
  rcases h2 with h | h
  · simp [h, h1 _ h]
  · have : b.1 ∉ Set.range ((inlEmb M N).toFun i) := fun h' ↦ h1 _ h' h
    simp [h, this]

instance hasBinaryBiproducts : HasBinaryBiproducts (AsymptoticObject π X) :=
  ⟨fun M N ↦ HasBinaryBiproduct.mk
    ⟨biprodBicone M N, isBinaryBilimitOfTotal _ (biprodBicone_total M N)⟩⟩

instance hasFiniteBiproducts : HasFiniteBiproducts (AsymptoticObject π X) := by
  have : HasFiniteProducts (AsymptoticObject π X) := hasFiniteProducts_of_has_binary_and_terminal
  exact HasFiniteBiproducts.of_hasFiniteProducts

end Summands

/-! ### Duality: same labelled basis, transpose matrix -/

section Duality

variable {M N P : AsymptoticObject π X}

def transpose (f : M ⟶ N) : N ⟶ M :=
  ⟨fun i ↦ (f.1 i)ᵀ, ⟨fun i ↦ (equivariant f i).transpose,
    (tendsto_propSeq f).congr fun i ↦ (prop_transpose (u := f.1 i)).symm⟩⟩

@[simp] theorem transpose_val (f : M ⟶ N) (i : ℕ) : (transpose f).1 i = (f.1 i)ᵀ := rfl

@[simp] theorem transpose_transpose (f : M ⟶ N) : transpose (transpose f) = f :=
  hom_ext fun _ ↦ Matrix.transpose_transpose _

@[simp] theorem transpose_id : transpose (𝟙 M) = 𝟙 M := hom_ext fun _ ↦ Matrix.transpose_one

@[simp] theorem transpose_comp (f : M ⟶ N) (g : N ⟶ P) :
    transpose (f ≫ g) = transpose g ≫ transpose f :=
  hom_ext fun _ ↦ Matrix.transpose_mul _ _

@[simp] theorem transpose_add (f g : M ⟶ N) : transpose (f + g) = transpose f + transpose g :=
  hom_ext fun _ ↦ Matrix.transpose_add _ _

@[simp] theorem transpose_smul (c : ℚ) (f : M ⟶ N) : transpose (c • f) = c • transpose f :=
  hom_ext fun _ ↦ by simp

/-- Based summand inclusions and projections are exchanged by duality. -/
@[simp] theorem OrbitEmbedding.transpose_incl (e : OrbitEmbedding M N) :
    transpose e.incl = e.proj := rfl

@[simp] theorem OrbitEmbedding.transpose_proj (e : OrbitEmbedding M N) :
    transpose e.proj = e.incl :=
  hom_ext fun _ ↦ Matrix.transpose_transpose _

@[simp] theorem transpose_diagProj (Q : ∀ i, Fin (M.rank i) → Prop) :
    transpose (M.diagProj Q) = M.diagProj Q :=
  hom_ext fun _ ↦ Matrix.diagonal_transpose _

end Duality

/-! ### Eventual equality -/

/-- Manuscript §2: morphisms are taken modulo eventual exact equality. -/
def eventualEquality : HomRel (AsymptoticObject π X) :=
  fun _ _ f g ↦ ∀ᶠ i in atTop, f.1 i = g.1 i

instance eventualEquality_congruence : Congruence (eventualEquality (π := π) (X := X)) where
  equivalence := ⟨fun _ ↦ Eventually.of_forall fun _ ↦ rfl,
    fun h ↦ h.mono fun _ h ↦ h.symm, fun h h' ↦ (h.and h').mono fun _ h ↦ h.1.trans h.2⟩
  comp_left _ _ _ h := h.mono fun _ h ↦ by simp [h]
  comp_right _ h := h.mono fun _ h ↦ by simp [h]

theorem eventualEquality_add {M N : AsymptoticObject π X} (f₁ f₂ g₁ g₂ : M ⟶ N)
    (hf : eventualEquality f₁ f₂) (hg : eventualEquality g₁ g₂) :
    eventualEquality (f₁ + g₁) (f₂ + g₂) :=
  (hf.and hg).mono fun _ h ↦ by simp [h.1, h.2]

theorem eventualEquality_smul (c : ℚ) {M N : AsymptoticObject π X} (f g : M ⟶ N)
    (h : eventualEquality f g) : eventualEquality (c • f) (c • g) :=
  h.mono fun _ h ↦ by simp [h]

theorem eventualEquality_transpose {M N : AsymptoticObject π X} {f g : M ⟶ N}
    (h : eventualEquality f g) : eventualEquality (transpose f) (transpose g) :=
  h.mono fun _ h ↦ by simp [h]

end AsymptoticObject

open AsymptoticObject

variable {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]
  [∀ i, Fintype (G i)]

variable (π X) in
/-- The asymptotic category `𝒜_G(X)` of manuscript §2. -/
abbrev AsymptoticCategory :=
  CategoryTheory.Quotient (eventualEquality (π := π) (X := X))

namespace AsymptoticCategory

instance preadditive : Preadditive (AsymptoticCategory π X) :=
  Quotient.preadditive _ fun _ _ ↦ eventualEquality_add

/-- The quotient functor from honest controlled families. -/
abbrev functor : AsymptoticObject π X ⥤ AsymptoticCategory π X :=
  Quotient.functor _

instance functor_additive : (functor (π := π) (X := X)).Additive :=
  Quotient.functor_additive _ fun _ _ ↦ eventualEquality_add

instance linear : Linear ℚ (AsymptoticCategory π X) :=
  Quotient.linear ℚ _ fun c _ _ ↦ eventualEquality_smul c

instance functor_linear : (functor (π := π) (X := X)).Linear ℚ :=
  Quotient.linear_functor ℚ _ fun c _ _ ↦ eventualEquality_smul c

/-- Equality in `𝒜_G(X)` is eventual exact equality of matrices. -/
theorem functor_map_eq_iff {M N : AsymptoticObject π X} (f g : M ⟶ N) :
    functor.map f = functor.map g ↔ ∀ᶠ i in atTop, f.1 i = g.1 i :=
  Quotient.functor_map_eq_iff _ f g

theorem functor_map_eq_zero_iff {M N : AsymptoticObject π X} (f : M ⟶ N) :
    functor.map f = 0 ↔ ∀ᶠ i in atTop, f.1 i = 0 := by
  rw [← functor.map_zero M N, functor_map_eq_iff]
  rfl

theorem exists_rep {A B : AsymptoticCategory π X} (φ : A ⟶ B) :
    ∃ f : A.as ⟶ B.as, functor.map f = φ :=
  functor.map_surjective φ

instance hasZeroObject : HasZeroObject (AsymptoticCategory π X) :=
  ⟨⟨_, functor.map_isZero isZero_zeroObj⟩⟩

/-- The direct sum of `𝒜_G(X)`: disjoint union of bases. -/
def biprodBicone (A B : AsymptoticCategory π X) : BinaryBicone A B :=
  functor.mapBinaryBicone (AsymptoticObject.biprodBicone A.as B.as)

theorem biprodBicone_total (A B : AsymptoticCategory π X) :
    (biprodBicone A B).fst ≫ (biprodBicone A B).inl +
      (biprodBicone A B).snd ≫ (biprodBicone A B).inr = 𝟙 _ := by
  have := congrArg functor.map (AsymptoticObject.biprodBicone_total A.as B.as)
  simp only [Functor.map_add, Functor.map_comp] at this
  exact this

instance hasBinaryBiproducts : HasBinaryBiproducts (AsymptoticCategory π X) :=
  ⟨fun A B ↦ HasBinaryBiproduct.mk ⟨biprodBicone A B, isBinaryBilimitOfTotal _
    (biprodBicone_total A B)⟩⟩

instance hasFiniteBiproducts : HasFiniteBiproducts (AsymptoticCategory π X) := by
  have : HasFiniteProducts (AsymptoticCategory π X) :=
    hasFiniteProducts_of_has_binary_and_terminal
  exact HasFiniteBiproducts.of_hasFiniteProducts

/-- Duality on `𝒜_G(X)`: transpose of any representative. -/
def transpose {A B : AsymptoticCategory π X} (φ : A ⟶ B) : B ⟶ A :=
  Quot.liftOn φ (fun f ↦ functor.map (AsymptoticObject.transpose f)) fun f g h ↦ by
    rw [HomRel.compClosure_eq_self] at h
    exact (functor_map_eq_iff _ _).mpr (eventualEquality_transpose h)

@[simp]
theorem transpose_map {M N : AsymptoticObject π X} (f : M ⟶ N) :
    transpose (functor.map f) = functor.map (AsymptoticObject.transpose f) := rfl

@[simp]
theorem transpose_transpose {A B : AsymptoticCategory π X} (φ : A ⟶ B) :
    transpose (transpose φ) = φ := by
  obtain ⟨f, rfl⟩ := exists_rep φ
  simp

@[simp]
theorem transpose_id (A : AsymptoticCategory π X) : transpose (𝟙 A) = 𝟙 A := by
  change transpose (functor.map (𝟙 A.as)) = functor.map (𝟙 A.as)
  rw [transpose_map, AsymptoticObject.transpose_id]

@[simp]
theorem transpose_comp {A B C : AsymptoticCategory π X} (φ : A ⟶ B) (ψ : B ⟶ C) :
    transpose (φ ≫ ψ) = transpose ψ ≫ transpose φ := by
  obtain ⟨f, rfl⟩ := exists_rep φ
  obtain ⟨g, rfl⟩ := exists_rep ψ
  rw [← Functor.map_comp, transpose_map, transpose_map, transpose_map,
    AsymptoticObject.transpose_comp, Functor.map_comp]

@[simp]
theorem transpose_add {A B : AsymptoticCategory π X} (φ ψ : A ⟶ B) :
    transpose (φ + ψ) = transpose φ + transpose ψ := by
  obtain ⟨f, rfl⟩ := exists_rep φ
  obtain ⟨g, rfl⟩ := exists_rep ψ
  rw [← Functor.map_add, transpose_map, transpose_map, transpose_map,
    AsymptoticObject.transpose_add, Functor.map_add]

/-- The strict duality functor, the identity on objects. -/
def duality : (AsymptoticCategory π X)ᵒᵖ ⥤ AsymptoticCategory π X where
  obj A := A.unop
  map φ := transpose φ.unop

instance duality_additive : (duality (π := π) (X := X)).Additive where
  map_add := transpose_add _ _

/-- The additive idempotent completion `Kar(𝒜_G(X))`. -/
abbrev Kar (π : ∀ i, G i →* H) (X : Type u) [MulAction H X] [PseudoEMetricSpace X] :=
  Idempotents.Karoubi (AsymptoticCategory π X)

example : HasFiniteBiproducts (Kar π X) := inferInstance
example : IsIdempotentComplete (Kar π X) := inferInstance

end AsymptoticCategory

end HSFormal

end
end

end _Consolidated_008

-- Source: HSFormal.AsymptoticSupport
section _Consolidated_009

@[expose] public section

/-!
# Supports in `𝒜_G(X)`: `𝒜_S(X)`, `I_S`, `ℬ_Z(X)` and Lemmas 2.2, 2.3

For `S ⊆ X`, `𝒜_S(X)` is the full subcategory of objects whose labels approach `S`
uniformly, measured with `Metric.infEDist` (so `S = ∅` gives the eventually empty objects).
`I_S` is the ideal of maps factoring through `𝒜_S(X)`; `ℬ_Z(X) = 𝒜(X)/𝒜_Z(X)` is the quotient
by `I_Z`.  We prove the characterization of `I_S` by endpoints of nonzero entries
(manuscript §2, unnumbered), the separation Lemma 2.3, and the excision Lemma 2.2.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric
open scoped Classical ENNReal Topology Pointwise

universe u

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]

namespace AsymptoticObject

variable (S : Set X) (M : AsymptoticObject π X)

/-- `sup_b d(ℓ_i b, S)` at index `i`. -/
def supportDist (i : ℕ) : ℝ≥0∞ :=
  ⨆ b, infEDist (M.fullLabel i b) S

/-- The distance of the free orbit of `k` from `S`. -/
def orbitDist (i : ℕ) (k : Fin (M.rank i)) : ℝ≥0∞ :=
  ⨆ g, infEDist (M.fullLabel i (k, g)) S

/-- Membership in `𝒜_S(X)`: labels approach `S` uniformly. -/
def IsSupported : Prop :=
  Tendsto (M.supportDist S) atTop (𝓝 0)

/-- The largest endpoint distance from `S` over the nonzero entries at index `i`. -/
def endpointDist (S : Set X) {M N : AsymptoticObject π X} (f : Family M N) (i : ℕ) : ℝ≥0∞ :=
  ⨆ (c) (a) (_ : f i c a ≠ 0), max (infEDist (N.fullLabel i c) S) (infEDist (M.fullLabel i a) S)

variable {S M}

theorem infEDist_le_supportDist (i : ℕ) (b : Fin (M.rank i) × G i) :
    infEDist (M.fullLabel i b) S ≤ M.supportDist S i :=
  le_iSup (fun b ↦ infEDist (M.fullLabel i b) S) b

theorem infEDist_le_orbitDist (i : ℕ) (k : Fin (M.rank i)) (g : G i) :
    infEDist (M.fullLabel i (k, g)) S ≤ M.orbitDist S i k :=
  le_iSup (fun g ↦ infEDist (M.fullLabel i (k, g)) S) g

theorem orbitDist_le_supportDist (i : ℕ) (k : Fin (M.rank i)) :
    M.orbitDist S i k ≤ M.supportDist S i :=
  iSup_le fun g ↦ infEDist_le_supportDist i (k, g)

theorem IsSupported.mono {T : Set X} (hST : S ⊆ T) (hM : M.IsSupported S) : M.IsSupported T :=
  tendsto_zero_of_le hM fun _ ↦ iSup_mono fun _ ↦ infEDist_anti hST

theorem isSupported_zeroObj : (zeroObj : AsymptoticObject π X).IsSupported S :=
  tendsto_zero_of_forall_eq_zero fun i ↦ by
    simp only [supportDist]
    exact le_antisymm (iSup_le fun b ↦ b.1.elim0) bot_le

theorem supportDist_biprodObj_le (N : AsymptoticObject π X) (i : ℕ) :
    (biprodObj M N).supportDist S i ≤ max (M.supportDist S i) (N.supportDist S i) := by
  refine iSup_le fun b ↦ ?_
  obtain ⟨k, g⟩ := b
  refine Fin.addCases (fun k ↦ ?_) (fun k ↦ ?_) k
  · refine le_trans (le_of_eq ?_) ((infEDist_le_supportDist (M := M) i (k, g)).trans
      (le_max_left _ _))
    simp [fullLabel, biprodObj]
  · refine le_trans (le_of_eq ?_) ((infEDist_le_supportDist (M := N) i (k, g)).trans
      (le_max_right _ _))
    simp [fullLabel, biprodObj]

theorem IsSupported.biprodObj {N : AsymptoticObject π X} (hM : M.IsSupported S)
    (hN : N.IsSupported S) : (biprodObj M N).IsSupported S :=
  tendsto_zero_of_le (by simpa using hM.max hN) (supportDist_biprodObj_le N)

theorem endpointDist_le_iff {N : AsymptoticObject π X} {f : Family M N} {i : ℕ} {r : ℝ≥0∞} :
    endpointDist S f i ≤ r ↔ ∀ c a, f i c a ≠ 0 →
      infEDist (N.fullLabel i c) S ≤ r ∧ infEDist (M.fullLabel i a) S ≤ r := by
  simp only [endpointDist, iSup_le_iff, max_le_iff]

theorem endpointDist_le_of_supported {N : AsymptoticObject π X} (f : Family M N) (i : ℕ) :
    endpointDist S f i ≤ max (N.supportDist S i) (M.supportDist S i) :=
  endpointDist_le_iff.mpr fun c a _ ↦
    ⟨(infEDist_le_supportDist i c).trans (le_max_left _ _),
      (infEDist_le_supportDist i a).trans (le_max_right _ _)⟩

variable [∀ i, Fintype (G i)]

/-- A nonzero entry of an equivariant map transports orbit distances by its propagation. -/
theorem orbitDist_target_le {N : AsymptoticObject π X} (f : M ⟶ N) (i : ℕ)
    (c : Fin (N.rank i) × G i) (a : Fin (M.rank i) × G i) (h : f.1 i c a ≠ 0) :
    N.orbitDist S i c.1 ≤ M.orbitDist S i a.1 + propSeq M N f.1 i := by
  refine iSup_le fun g ↦ ?_
  set x := g * c.2⁻¹
  have hc : ((c.1, x * c.2) : Fin (N.rank i) × G i) = (c.1, g) := by simp [x]
  have h' : f.1 i (c.1, x * c.2) (a.1, x * a.2) ≠ 0 := by rwa [equivariant f i x c a]
  rw [← hc]
  calc infEDist (N.fullLabel i (c.1, x * c.2)) S
      ≤ infEDist (M.fullLabel i (a.1, x * a.2)) S +
          edist (N.fullLabel i (c.1, x * c.2)) (M.fullLabel i (a.1, x * a.2)) :=
        infEDist_le_infEDist_add_edist
    _ ≤ M.orbitDist S i a.1 + propSeq M N f.1 i :=
        add_le_add (infEDist_le_orbitDist i a.1 _) (edist_le_prop h')

theorem orbitDist_source_le {N : AsymptoticObject π X} (f : M ⟶ N) (i : ℕ)
    (c : Fin (N.rank i) × G i) (a : Fin (M.rank i) × G i) (h : f.1 i c a ≠ 0) :
    M.orbitDist S i a.1 ≤ N.orbitDist S i c.1 + propSeq M N f.1 i := by
  have h' : (transpose f).1 i a c ≠ 0 := h
  have := orbitDist_target_le (S := S) (transpose f) i a c h'
  simpa [propSeq, prop_transpose] using this

end AsymptoticObject

open AsymptoticObject

variable [∀ i, Fintype (G i)]

namespace AsymptoticCategory

variable (S : Set X)

/-- The object property defining `𝒜_S(X)`. -/
def supportProperty : ObjectProperty (AsymptoticCategory π X) :=
  fun A ↦ A.as.IsSupported S

variable (π) in
/-- The support category `𝒜_S(X)`. -/
abbrev SupportCategory :=
  (supportProperty (π := π) S).FullSubcategory

/-- The ideal `I_S` of maps factoring through an object of `𝒜_S(X)`. -/
def InIdeal {A B : AsymptoticCategory π X} (φ : A ⟶ B) : Prop :=
  ∃ (W : AsymptoticCategory π X) (_ : supportProperty S W) (u : A ⟶ W) (v : W ⟶ B), φ = u ≫ v

variable {S}

theorem supportProperty_functor_obj {M : AsymptoticObject π X} :
    supportProperty S (functor.obj M) ↔ M.IsSupported S := Iff.rfl

/-- For `S = ∅` the support category is the zero category. -/
theorem isZero_of_isSupported_empty {M : AsymptoticObject π X} (hM : M.IsSupported ∅) :
    IsZero (functor.obj M) := by
  refine (IsZero.iff_id_eq_zero _).mpr ?_
  rw [← CategoryTheory.Functor.map_id, ← functor.map_zero M M, functor_map_eq_iff]
  filter_upwards [(tendsto_order.1 hM).2 1 one_pos] with i hi
  ext b
  exfalso
  have := (infEDist_le_supportDist (S := ∅) i (b.1, 1)).trans_lt hi
  simp at this

theorem InIdeal.zero (A B : AsymptoticCategory π X) : InIdeal S (0 : A ⟶ B) :=
  ⟨functor.obj zeroObj, isSupported_zeroObj, 0, 0, by simp⟩

theorem InIdeal.comp_left {A B C : AsymptoticCategory π X} (ψ : A ⟶ B) {φ : B ⟶ C}
    (h : InIdeal S φ) : InIdeal S (ψ ≫ φ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨W, hW, ψ ≫ u, v, by simp⟩

theorem InIdeal.comp_right {A B C : AsymptoticCategory π X} {φ : A ⟶ B} (ψ : B ⟶ C)
    (h : InIdeal S φ) : InIdeal S (φ ≫ ψ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨W, hW, u, v ≫ ψ, by simp⟩

theorem InIdeal.neg {A B : AsymptoticCategory π X} {φ : A ⟶ B} (h : InIdeal S φ) :
    InIdeal S (-φ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨W, hW, u, -v, by simp⟩

theorem InIdeal.smul (c : ℚ) {A B : AsymptoticCategory π X} {φ : A ⟶ B} (h : InIdeal S φ) :
    InIdeal S (c • φ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨W, hW, u, c • v, by simp⟩

theorem InIdeal.add {A B : AsymptoticCategory π X} {φ ψ : A ⟶ B} (hφ : InIdeal S φ)
    (hψ : InIdeal S ψ) : InIdeal S (φ + ψ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := hφ
  obtain ⟨W', hW', u', v', rfl⟩ := hψ
  let b := biprodBicone W W'
  refine ⟨b.pt, IsSupported.biprodObj hW hW', u ≫ b.inl + u' ≫ b.inr,
    b.fst ≫ v + b.snd ≫ v', ?_⟩
  simp [b]

theorem InIdeal.sub {A B : AsymptoticCategory π X} {φ ψ : A ⟶ B} (hφ : InIdeal S φ)
    (hψ : InIdeal S ψ) : InIdeal S (φ - ψ) := by
  simpa [sub_eq_add_neg] using hφ.add hψ.neg

theorem InIdeal.mono {T : Set X} (hST : S ⊆ T) {A B : AsymptoticCategory π X} {φ : A ⟶ B}
    (h : InIdeal S φ) : InIdeal T φ := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨W, IsSupported.mono hST hW, u, v, rfl⟩

/-- Manuscript §2: a map lies in `I_S` exactly when the endpoints of all its nonzero entries
approach `S` uniformly. -/
theorem inIdeal_map_iff {M N : AsymptoticObject π X} (f : M ⟶ N) :
    InIdeal S (functor.map f) ↔ Tendsto (endpointDist S f.1) atTop (𝓝 0) := by
  constructor
  · rintro ⟨W, hW, u, v, huv⟩
    obtain ⟨u, rfl⟩ := exists_rep u
    obtain ⟨v, rfl⟩ := exists_rep v
    rw [← Functor.map_comp, functor_map_eq_iff] at huv
    refine tendsto_zero_of_eventually_le
      (by simpa using (hW.add (tendsto_propSeq u)).add (tendsto_propSeq v)) ?_
    filter_upwards [huv] with i hi
    refine endpointDist_le_iff.mpr fun c a hca ↦ ?_
    rw [hi, comp_val] at hca
    obtain ⟨w, hvw, huw⟩ := matrix_mul_entry_nonzero_witness _ _ c a hca
    constructor
    · calc infEDist (N.fullLabel i c) S
          ≤ infEDist (W.as.fullLabel i w) S + edist (N.fullLabel i c) (W.as.fullLabel i w) :=
            infEDist_le_infEDist_add_edist
        _ ≤ W.as.supportDist S i + propSeq W.as N v.1 i :=
            add_le_add (infEDist_le_supportDist i w) (edist_le_prop hvw)
        _ ≤ _ := by
            rw [add_assoc]
            exact add_le_add le_rfl le_add_self
    · calc infEDist (M.fullLabel i a) S
          ≤ infEDist (W.as.fullLabel i w) S + edist (M.fullLabel i a) (W.as.fullLabel i w) :=
            infEDist_le_infEDist_add_edist
        _ ≤ W.as.supportDist S i + propSeq M W.as u.1 i := by
            rw [edist_comm]
            exact add_le_add (infEDist_le_supportDist i w) (edist_le_prop huw)
        _ ≤ _ := le_self_add
  · intro hf
    let P : ∀ i, Fin (M.rank i) → Prop := fun i k ↦ ∃ c g, f.1 i c (k, g) ≠ 0
    refine ⟨functor.obj (M.restrict P), ?_, functor.map (M.restrictEmb P).proj,
      functor.map ((M.restrictEmb P).incl ≫ f), ?_⟩
    · refine tendsto_zero_of_le hf fun i ↦ iSup_le fun b ↦ ?_
      obtain ⟨c, g, hcg⟩ := ((M.mem_range_restrictEmb P i _).mp ⟨b.1, rfl⟩)
      set k := (M.restrictEmb P).toFun i b.1
      set x := b.2 * g⁻¹
      have h' : f.1 i (c.1, x * c.2) (k, x * g) ≠ 0 := by rwa [equivariant f i x c (k, g)]
      have hb : (M.restrict P).fullLabel i b = M.fullLabel i (k, x * g) := by
        simp [x, k, fullLabel, (M.restrictEmb P).label_toFun]
      change infEDist ((M.restrict P).fullLabel i b) S ≤ _
      rw [hb]
      exact ((endpointDist_le_iff.mp le_rfl) _ _ h').2
    · rw [← Functor.map_comp, ← Category.assoc, restrict_proj_incl]
      congr 1
      refine hom_ext fun i ↦ ?_
      ext c a
      simp only [comp_val, diagProj_val, mul_diagonal]
      by_cases ha : P i a.1
      · simp [ha]
      · have : f.1 i c a = 0 := by
          by_contra h
          exact ha ⟨c, a.2, h⟩
        simp [ha, this]

variable (S) in
/-- `φ ~ ψ` iff `φ - ψ ∈ I_S`. -/
def idealRel : HomRel (AsymptoticCategory π X) :=
  fun _ _ φ ψ ↦ InIdeal S (φ - ψ)

instance idealRel_congruence : Congruence (idealRel (π := π) S) where
  equivalence := ⟨fun _ ↦ by simpa [idealRel] using InIdeal.zero _ _,
    fun h ↦ by simpa [idealRel] using h.neg, fun h h' ↦ by simpa [idealRel] using h.add h'⟩
  comp_left φ _ _ h := by simpa [idealRel, Preadditive.comp_sub] using h.comp_left φ
  comp_right ψ h := by simpa [idealRel, Preadditive.sub_comp] using h.comp_right ψ

end AsymptoticCategory

open AsymptoticCategory

variable (π) in
/-- The exterior quotient `ℬ_Z(X) = 𝒜(X)/𝒜_Z(X)`, (2.3). -/
abbrev ExteriorCategory (Z : Set X) :=
  CategoryTheory.Quotient (idealRel (π := π) Z)

namespace ExteriorCategory

variable {Z : Set X}

instance preadditive : Preadditive (ExteriorCategory π Z) :=
  Quotient.preadditive _ fun _ _ _ _ _ _ h h' ↦ by
    simpa [idealRel, add_sub_add_comm] using h.add h'

/-- The quotient functor `𝒜(X) → ℬ_Z(X)`. -/
abbrev functor : AsymptoticCategory π X ⥤ ExteriorCategory π Z :=
  Quotient.functor _

instance functor_additive : (functor (π := π) (Z := Z)).Additive :=
  Quotient.functor_additive _ _

instance linear : Linear ℚ (ExteriorCategory π Z) :=
  Quotient.linear ℚ _ fun c _ _ _ _ h ↦ by simpa [idealRel, ← smul_sub] using h.smul c

/-- Manuscript (2.3): every equation in `ℬ_Z(X)` is a factorization of its defect through
`𝒜_Z(X)`. -/
theorem functor_map_eq_iff {A B : AsymptoticCategory π X} (φ ψ : A ⟶ B) :
    (functor (Z := Z)).map φ = functor.map ψ ↔ InIdeal Z (φ - ψ) :=
  Quotient.functor_map_eq_iff _ φ ψ

end ExteriorCategory

namespace AsymptoticCategory

/-! ### Lemma 2.3 (separation) -/

variable {S Z : Set X}

theorem eventually_eq_zero_of_separated (hSZ : 0 < ⨅ (s ∈ S) (z ∈ Z), edist s z)
    {M N : AsymptoticObject π X} (f : M ⟶ N) (hM : M.IsSupported S)
    (hf : Tendsto (endpointDist Z f.1) atTop (𝓝 0)) : ∀ᶠ i in atTop, f.1 i = 0 := by
  set δ := ⨅ (s ∈ S) (z ∈ Z), edist s z
  have hε : 0 < δ / 2 := ENNReal.half_pos hSZ.ne'
  filter_upwards [(tendsto_order.1 hM).2 _ hε, (tendsto_order.1 hf).2 _ hε] with i hMi hfi
  ext c a
  by_contra hca
  obtain ⟨s, hs, hxs⟩ := infEDist_lt_iff.mp ((infEDist_le_supportDist i a).trans_lt hMi)
  obtain ⟨z, hz, hxz⟩ := infEDist_lt_iff.mp
    ((((endpointDist_le_iff.mp le_rfl) c a hca).2).trans_lt hfi)
  have hδ : δ ≤ edist s z := (iInf₂_le s hs).trans (iInf₂_le z hz)
  have : edist s z < δ := by
    calc edist s z ≤ edist s (M.fullLabel i a) + edist (M.fullLabel i a) z := edist_triangle _ _ _
      _ < δ / 2 + δ / 2 := by
          rw [edist_comm] at hxs
          exact ENNReal.add_lt_add hxs hxz
      _ = δ := ENNReal.add_halves δ
  exact (this.trans_le hδ).false

variable (S Z) in
/-- The composite `𝒜_S(X) ⊂ 𝒜(X) → ℬ_Z(X)`. -/
def separationFunctor : SupportCategory π S ⥤ ExteriorCategory π Z :=
  (supportProperty S).ι ⋙ ExteriorCategory.functor

instance separationFunctor_full : (separationFunctor (π := π) S Z).Full where
  map_surjective {_ _} φ := by
    obtain ⟨ψ, rfl⟩ := (ExteriorCategory.functor (Z := Z)).map_surjective φ
    exact ⟨ObjectProperty.homMk ψ, rfl⟩

/-- **Lemma 2.3 (separation).** If `d(S, Z) > 0`, then `𝒜_S(X) → ℬ_Z(X)` is fully faithful. -/
theorem separationFunctor_faithful (hSZ : 0 < ⨅ (s ∈ S) (z ∈ Z), edist s z) :
    (separationFunctor (π := π) S Z).Faithful where
  map_injective {A B} φ ψ h := by
    ext1
    change ExteriorCategory.functor.map φ.hom = ExteriorCategory.functor.map ψ.hom at h
    rw [ExteriorCategory.functor_map_eq_iff] at h
    obtain ⟨f, hf⟩ := exists_rep (φ.hom - ψ.hom)
    rw [← hf, inIdeal_map_iff] at h
    rw [← sub_eq_zero, ← hf, functor_map_eq_zero_iff]
    exact eventually_eq_zero_of_separated hSZ f A.property h

theorem separationFunctor_fullyFaithful (hSZ : 0 < ⨅ (s ∈ S) (z ∈ Z), edist s z) :
    Nonempty (separationFunctor (π := π) S Z).FullyFaithful := by
  have := separationFunctor_faithful (π := π) hSZ
  exact ⟨Functor.FullyFaithful.ofFullyFaithful _⟩

end AsymptoticCategory

/-! ### Lemma 2.2 (excision) -/

section Excision

variable [CompactSpace X] {A B : Set X}

/-- The compactness estimate `N_t(A) ∩ N_t(B) ⊆ N_{η(t)}(A ∩ B)` in the proof of Lemma 2.2. -/
theorem exists_pos_infEDist_inter (hA : IsClosed A) (hB : IsClosed B) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x, infEDist x A < δ → infEDist x B < δ → infEDist x (A ∩ B) < ε := by
  set K := {x | ε ≤ infEDist x (A ∩ B)}
  have hK : IsCompact K := (isClosed_le continuous_const continuous_infEDist).isCompact
  rcases K.eq_empty_or_nonempty with hK0 | hKne
  · refine ⟨1, one_pos, fun x _ _ ↦ not_le.mp fun hx ↦ ?_⟩
    have : x ∈ K := hx
    simp [hK0] at this
  obtain ⟨x₀, hx₀, hmin⟩ := hK.exists_isMinOn hKne
    ((continuous_infEDist.max continuous_infEDist).continuousOn)
  refine ⟨max (infEDist x₀ A) (infEDist x₀ B), ?_, fun x hxA hxB ↦ not_le.mp fun hx ↦ ?_⟩
  · refine pos_iff_ne_zero.mpr fun h0 ↦ ?_
    have hx : x₀ ∈ A ∩ B := ⟨(mem_iff_infEDist_zero_of_closed hA).mpr (le_antisymm
      ((le_max_left _ _).trans h0.le) bot_le), (mem_iff_infEDist_zero_of_closed hB).mpr
      (le_antisymm ((le_max_right _ _).trans h0.le) bot_le)⟩
    have hx₀' : ε ≤ infEDist x₀ (A ∩ B) := hx₀
    rw [infEDist_zero_of_mem hx] at hx₀'
    exact hε.ne' (le_antisymm hx₀' bot_le)
  · exact (isMinOn_iff.mp hmin x hx).not_gt (max_lt hxA hxB)

theorem eventually_infEDist_inter_lt (hA : IsClosed A) (hB : IsClosed B) {ε : ℝ≥0∞}
    (hε : 0 < ε) {a b : ℕ → ℝ≥0∞} (ha : Tendsto a atTop (𝓝 0)) (hb : Tendsto b atTop (𝓝 0)) :
    ∀ᶠ i in atTop, ∀ x, infEDist x A ≤ a i → infEDist x B ≤ b i → infEDist x (A ∩ B) < ε := by
  obtain ⟨δ, hδ, h⟩ := exists_pos_infEDist_inter hA hB hε
  filter_upwards [(tendsto_order.1 ha).2 δ hδ, (tendsto_order.1 hb).2 δ hδ] with i hai hbi x hxa hxb
  exact h x (hxa.trans_lt hai) (hxb.trans_lt hbi)

namespace AsymptoticObject

omit [∀ i, Fintype (G i)] in
/-- **Lemma 2.2, first part:** `𝒜_A ∩ 𝒜_B = 𝒜_{A ∩ B}` (objectwise). -/
theorem isSupported_inter_iff (hA : IsClosed A) (hB : IsClosed B) (M : AsymptoticObject π X) :
    M.IsSupported A ∧ M.IsSupported B ↔ M.IsSupported (A ∩ B) := by
  refine ⟨fun ⟨hMA, hMB⟩ ↦ ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_,
    fun h ↦ ⟨h.mono Set.inter_subset_left, h.mono Set.inter_subset_right⟩⟩
  filter_upwards [eventually_infEDist_inter_lt hA hB hε hMA hMB] with i hi
  exact iSup_le fun b ↦ (hi _ (infEDist_le_supportDist i b) (infEDist_le_supportDist i b)).le

omit [∀ i, Fintype (G i)] in
theorem tendsto_endpointDist_inter (hA : IsClosed A) (hB : IsClosed B)
    {M N : AsymptoticObject π X} (f : Family M N) (hfA : Tendsto (endpointDist A f) atTop (𝓝 0))
    (hfB : Tendsto (endpointDist B f) atTop (𝓝 0)) :
    Tendsto (endpointDist (A ∩ B) f) atTop (𝓝 0) := by
  refine ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_
  filter_upwards [eventually_infEDist_inter_lt hA hB hε hfA hfB] with i hi
  refine endpointDist_le_iff.mpr fun c a hca ↦ ?_
  have hAi := (endpointDist_le_iff (S := A) (f := f)).mp le_rfl c a hca
  have hBi := (endpointDist_le_iff (S := B) (f := f)).mp le_rfl c a hca
  exact ⟨(hi _ hAi.1 hBi.1).le, (hi _ hAi.2 hBi.2).le⟩

end AsymptoticObject

namespace AsymptoticCategory

/-- **Lemma 2.2, first part** in (2.4): `𝒜_A ∩ 𝒜_B = 𝒜_{A ∩ B}`. -/
theorem supportProperty_inter (hA : IsClosed A) (hB : IsClosed B) :
    supportProperty (π := π) A ⊓ supportProperty B = supportProperty (A ∩ B) := by
  funext T
  exact propext (isSupported_inter_iff hA hB T.as)

variable (π) in
/-- On `𝒜_A(X)`, `φ ~ ψ` iff `φ - ψ ∈ I_Y`. -/
def subIdealRel (A Y : Set X) : HomRel (SupportCategory π A) :=
  fun _ _ φ ψ ↦ idealRel Y φ.hom ψ.hom

instance subIdealRel_congruence (A Y : Set X) : Congruence (subIdealRel π A Y) where
  equivalence := ⟨fun φ ↦ (Congruence.equivalence (r := idealRel (π := π) Y)).refl φ.hom,
    fun h ↦ (Congruence.equivalence (r := idealRel (π := π) Y)).symm h,
    fun h h' ↦ (Congruence.equivalence (r := idealRel (π := π) Y)).trans h h'⟩
  comp_left φ _ _ h := HomRel.comp_left (r := idealRel (π := π) Y) φ.hom h
  comp_right ψ h := HomRel.comp_right (r := idealRel (π := π) Y) ψ.hom h

variable (π) in
/-- The quotient `𝒜_A(X)/𝒜_Y(X)`. -/
abbrev SupportQuotient (A Y : Set X) :=
  CategoryTheory.Quotient (subIdealRel π A Y)

variable (A B) in
/-- The functor `𝒜_A/𝒜_{A ∩ B} → 𝒜(X)/𝒜_B` induced by inclusion. -/
def excisionFunctor : SupportQuotient π A (A ∩ B) ⥤ ExteriorCategory π B :=
  CategoryTheory.Quotient.lift _ ((supportProperty A).ι ⋙ ExteriorCategory.functor) fun _ _ _ _ h ↦
    (ExteriorCategory.functor_map_eq_iff _ _).mpr (InIdeal.mono Set.inter_subset_right h)

omit [PseudoEMetricSpace X] [CompactSpace X] in
theorem smul_mem_iff_of_invariant (hAinv : ∀ h : H, h • A = A) (h : H) (x : X) :
    h • x ∈ A ↔ x ∈ A := by
  conv_lhs => rw [← hAinv h]
  exact Set.smul_mem_smul_set_iff

/-- **Lemma 2.2, second part** of (2.4): for a closed cover `X = A ∪ B` with `A` invariant,
`𝒜_A/𝒜_{A ∩ B} → 𝒜(X)/𝒜_B` is an equivalence. -/
theorem excisionFunctor_isEquivalence (hA : IsClosed A) (hB : IsClosed B)
    (hAinv : ∀ h : H, h • A = A) (hcover : A ∪ B = Set.univ) :
    (excisionFunctor (π := π) A B).IsEquivalence where
  faithful := ⟨fun {P Q} φ ψ h ↦ by
    obtain ⟨φ, rfl⟩ := (CategoryTheory.Quotient.functor _).map_surjective φ
    obtain ⟨ψ, rfl⟩ := (CategoryTheory.Quotient.functor _).map_surjective ψ
    change ExteriorCategory.functor.map φ.hom = ExteriorCategory.functor.map ψ.hom at h
    rw [ExteriorCategory.functor_map_eq_iff] at h
    apply CategoryTheory.Quotient.sound
    change InIdeal (A ∩ B) (φ.hom - ψ.hom)
    obtain ⟨f, hf⟩ := exists_rep (φ.hom - ψ.hom)
    rw [← hf, inIdeal_map_iff] at h ⊢
    refine tendsto_endpointDist_inter hA hB f.1 ?_ h
    exact tendsto_zero_of_le (by simpa using Q.as.property.max P.as.property)
      (endpointDist_le_of_supported f.1)⟩
  full := ⟨fun {_ _} φ ↦ by
    obtain ⟨ψ, rfl⟩ := (ExteriorCategory.functor (Z := B)).map_surjective φ
    exact ⟨(CategoryTheory.Quotient.functor _).map (ObjectProperty.homMk ψ), rfl⟩⟩
  essSurj := ⟨fun T ↦ by
    set N := T.as.as
    let P : ∀ i, Fin (N.rank i) → Prop := fun i k ↦ N.label i k ∈ A
    have hsupp : supportProperty A (functor.obj (N.restrict P)) :=
      tendsto_zero_of_forall_eq_zero fun i ↦
      le_antisymm (iSup_le fun b ↦ (infEDist_zero_of_mem ((smul_mem_iff_of_invariant hAinv _ _).mpr
        ((N.mem_range_restrictEmb P i _).mp ⟨b.1, rfl⟩))).le) bot_le
    let E := ExteriorCategory.functor (π := π) (Z := B)
    refine ⟨⟨⟨functor.obj (N.restrict P), hsupp⟩⟩, ⟨
      { hom := E.map (functor.map (N.restrictEmb P).incl)
        inv := E.map (functor.map (N.restrictEmb P).proj)
        hom_inv_id := by
          change E.map _ ≫ E.map _ = 𝟙 (E.obj (functor.obj (N.restrict P)))
          rw [← Functor.map_comp, ← Functor.map_comp, OrbitEmbedding.incl_proj]
          rfl
        inv_hom_id := ?_ }⟩⟩
    change E.map (functor.map (N.restrictEmb P).proj) ≫ E.map (functor.map (N.restrictEmb P).incl)
      = 𝟙 T
    rw [← Functor.map_comp, ← Functor.map_comp, restrict_proj_incl]
    change E.map _ = E.map (functor.map (𝟙 N))
    rw [ExteriorCategory.functor_map_eq_iff, ← Functor.map_sub, inIdeal_map_iff]
    refine tendsto_zero_of_forall_eq_zero fun i ↦
      le_antisymm (endpointDist_le_iff.mpr fun c a hca ↦ ?_) bot_le
    have hc : c = a ∧ ¬ P i a.1 := by
      by_cases hca' : c = a
      · subst hca'
        by_cases hP : P i c.1
        · simp [hP] at hca
        · exact ⟨rfl, hP⟩
      · simp [diagonal_apply_ne _ hca', one_apply_ne hca'] at hca
    obtain ⟨rfl, hP⟩ := hc
    have hB' : N.fullLabel i c ∈ B := by
      have hx : N.fullLabel i c ∈ A ∪ B := hcover ▸ Set.mem_univ _
      refine hx.resolve_left fun hxA ↦ hP ?_
      exact (smul_mem_iff_of_invariant hAinv _ _).mp hxA
    exact ⟨(infEDist_zero_of_mem hB').le, (infEDist_zero_of_mem hB').le⟩⟩

end AsymptoticCategory

end Excision

end HSFormal

end
end

end _Consolidated_009

-- Source: HSFormal.AsymptoticKaroubi
section _Consolidated_010

@[expose] public section

/-!
# Karoubi filtrations and Lemma 2.1

We state [CP95, Definition 1.27] for a full subcategory `𝒰` of a preadditive category: every
object carries a filtered family of splittings `A = E_α ⊕ A_α` with `E_α ∈ 𝒰`, such that maps
from (to) objects of `𝒰` factor through the inclusion of (projection to) some `E_α`, and the
families of a direct sum `A ⊕ A'` and of the sum splittings are mutually cofinal.  The order
`E_α ⊕ A_α ≤ E_β ⊕ A_β` (`E_α ⊆ E_β`, `A_β ⊆ A_α`) is `e_α e_β = e_β e_α = e_α` on idempotents.

Lemma 2.1: `𝒜_S(X) ⊂ 𝒜(X)` is a Karoubi filtration, by the splittings `E_r M ⊕ U_r M` at null
radii `r`, and these splittings are fixed by transpose duality.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric
open scoped Classical ENNReal Topology

universe u

section Abstract

variable {C : Type*} [Category C] [Preadditive C]

/-- A decomposition `A = E ⊕ U`. -/
structure Splitting (A : C) where
  E : C
  U : C
  ιE : E ⟶ A
  πE : A ⟶ E
  ιU : U ⟶ A
  πU : A ⟶ U
  ιE_πE : ιE ≫ πE = 𝟙 E
  ιU_πU : ιU ≫ πU = 𝟙 U
  ιE_πU : ιE ≫ πU = 0
  ιU_πE : ιU ≫ πE = 0
  total : πE ≫ ιE + πU ≫ ιU = 𝟙 A

/-- The idempotent of `A` with image `E`. -/
def Splitting.idem {A : C} (σ : Splitting A) : A ⟶ A :=
  σ.πE ≫ σ.ιE

/-- The order on splittings: `E ⊆ E'` and `U' ⊆ U`. -/
def IdemLE {A : C} (e e' : A ⟶ A) : Prop :=
  e ≫ e' = e ∧ e' ≫ e = e

/-- [CP95, Definition 1.27]: `C` is `𝒰`-filtered, i.e. `𝒰 ⊂ C` is a Karoubi filtration. -/
structure KaroubiFiltration (𝒰 : ObjectProperty C) where
  splittings : ∀ A : C, Set (Splitting A)
  mem : ∀ A, ∀ σ ∈ splittings A, 𝒰 σ.E
  nonempty : ∀ A, (splittings A).Nonempty
  directed : ∀ A, ∀ σ ∈ splittings A, ∀ τ ∈ splittings A,
    ∃ ρ ∈ splittings A, IdemLE σ.idem ρ.idem ∧ IdemLE τ.idem ρ.idem
  factor_to : ∀ {V A : C}, 𝒰 V → ∀ f : V ⟶ A,
    ∃ σ ∈ splittings A, ∃ g : V ⟶ σ.E, f = g ≫ σ.ιE
  factor_from : ∀ {A V : C}, 𝒰 V → ∀ f : A ⟶ V,
    ∃ σ ∈ splittings A, ∃ g : σ.E ⟶ V, f = σ.πE ≫ g
  sum : ∀ {A A' : C} (b : BinaryBicone A A'), b.IsBilimit →
    (∀ σ ∈ splittings b.pt, ∃ α ∈ splittings A, ∃ β ∈ splittings A',
      IdemLE σ.idem (b.fst ≫ α.idem ≫ b.inl + b.snd ≫ β.idem ≫ b.inr)) ∧
    (∀ α ∈ splittings A, ∀ β ∈ splittings A', ∃ σ ∈ splittings b.pt,
      IdemLE (b.fst ≫ α.idem ≫ b.inl + b.snd ≫ β.idem ≫ b.inr) σ.idem)

end Abstract

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]

namespace AsymptoticObject

variable (S : Set X)

/-- The orbits at distance at most `r i` from `S`. -/
def nearPred (M : AsymptoticObject π X) (r : ℕ → ℝ≥0∞) : ∀ i, Fin (M.rank i) → Prop :=
  fun i k ↦ M.orbitDist S i k ≤ r i

variable {S}

theorem diagProj_nearPred_mono (M : AsymptoticObject π X) {r s : ℕ → ℝ≥0∞} (h : ∀ i, r i ≤ s i) :
    IdemLE (M.diagProj (M.nearPred S r)) (M.diagProj (M.nearPred S s)) :=
  M.diagProj_comp_diagProj _ _ fun i _ hk ↦ hk.trans (h i)

theorem diagProj_nearPred_supportDist (M : AsymptoticObject π X) :
    M.diagProj (M.nearPred S (M.supportDist S)) = 𝟙 M := by
  rw [← diagProj_true]
  congr
  funext i k
  simpa [nearPred] using orbitDist_le_supportDist i k

/-- Absorption: rows reached from `E_t` by `f` lie in `E_r` when `t + prop f ≤ r`. -/
theorem diagProj_comp_diagProj_of_le {M N : AsymptoticObject π X} (f : M ⟶ N)
    {t r : ℕ → ℝ≥0∞} (h : ∀ i, t i + propSeq M N f.1 i ≤ r i) :
    M.diagProj (M.nearPred S t) ≫ f ≫ N.diagProj (N.nearPred S r) =
      M.diagProj (M.nearPred S t) ≫ f := by
  refine hom_ext fun i ↦ ?_
  simp only [comp_val, diagProj_val]
  ext c a
  simp only [diagonal_mul, mul_diagonal]
  by_cases ha : M.nearPred S t i a.1
  · by_cases hca : f.1 i c a = 0
    · simp [hca]
    · have hc : N.nearPred S r i c.1 :=
        (orbitDist_target_le f i c a hca).trans ((add_le_add ha le_rfl).trans (h i))
      simp [ha, hc]
  · simp [ha]

/-- Absorption: columns reaching `E_t` through `f` lie in `E_r` when `t + prop f ≤ r`. -/
theorem diagProj_comp_diagProj_of_le' {M N : AsymptoticObject π X} (f : M ⟶ N)
    {t r : ℕ → ℝ≥0∞} (h : ∀ i, t i + propSeq M N f.1 i ≤ r i) :
    M.diagProj (M.nearPred S r) ≫ f ≫ N.diagProj (N.nearPred S t) =
      f ≫ N.diagProj (N.nearPred S t) := by
  refine hom_ext fun i ↦ ?_
  simp only [comp_val, diagProj_val]
  ext c a
  simp only [diagonal_mul, mul_diagonal]
  by_cases hc : N.nearPred S t i c.1
  · by_cases hca : f.1 i c a = 0
    · simp [hca]
    · have ha : M.nearPred S r i a.1 :=
        (orbitDist_source_le f i c a hca).trans ((add_le_add hc le_rfl).trans (h i))
      simp [ha, hc]
  · simp [hc]

omit [∀ i, Fintype (G i)] in
theorem isSupported_restrict_nearPred (M : AsymptoticObject π X) {r : ℕ → ℝ≥0∞}
    (hr : Tendsto r atTop (𝓝 0)) : (M.restrict (M.nearPred S r)).IsSupported S := by
  refine tendsto_zero_of_le hr fun i ↦ iSup_le fun b ↦ ?_
  have hb : (M.restrict (M.nearPred S r)).fullLabel i b =
      M.fullLabel i ((M.restrictEmb (M.nearPred S r)).toFun i b.1, b.2) := by
    simp [fullLabel, (M.restrictEmb _).label_toFun]
  rw [hb]
  exact (infEDist_le_orbitDist i _ b.2).trans
    ((M.mem_range_restrictEmb (M.nearPred S r) i _).mp ⟨b.1, rfl⟩)

end AsymptoticObject

open AsymptoticObject

namespace AsymptoticCategory

/-- The splitting of `functor.obj M` by a based summand and its complement. -/
def restrictSplitting (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    Splitting (functor.obj M) where
  E := functor.obj (M.restrict P)
  U := functor.obj (M.restrict fun i k ↦ ¬ P i k)
  ιE := functor.map (M.restrictEmb P).incl
  πE := functor.map (M.restrictEmb P).proj
  ιU := functor.map (M.restrictEmb _).incl
  πU := functor.map (M.restrictEmb _).proj
  ιE_πE := by rw [← Functor.map_comp, OrbitEmbedding.incl_proj, CategoryTheory.Functor.map_id]
  ιU_πU := by rw [← Functor.map_comp, OrbitEmbedding.incl_proj, CategoryTheory.Functor.map_id]
  ιE_πU := by rw [← Functor.map_comp, ← Functor.map_zero functor]; congr 1;
                exact (M.restrictBicone P).inl_snd
  ιU_πE := by rw [← Functor.map_comp, ← Functor.map_zero functor]; congr 1;
                exact (M.restrictBicone P).inr_fst
  total := by
    rw [← Functor.map_comp, ← Functor.map_comp, ← Functor.map_add, ← CategoryTheory.Functor.map_id]
    exact congrArg _ (M.restrictBicone_total P)

theorem restrictSplitting_idem (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    (restrictSplitting M P).idem = functor.map (M.diagProj P) := by
  rw [Splitting.idem, restrictSplitting, ← Functor.map_comp, restrict_proj_incl]

/-- The splitting `A = E_r A ⊕ U_r A` at radius `r` from `S`. -/
def supportSplitting (S : Set X) (A : AsymptoticCategory π X) (r : ℕ → ℝ≥0∞) : Splitting A :=
  restrictSplitting A.as (A.as.nearPred S r)

variable {S : Set X}

theorem supportSplitting_idem (A : AsymptoticCategory π X) (r : ℕ → ℝ≥0∞) :
    (supportSplitting S A r).idem = functor.map (A.as.diagProj (A.as.nearPred S r)) :=
  restrictSplitting_idem _ _

/-- The splittings are fixed by transpose duality. -/
theorem supportSplitting_transpose (A : AsymptoticCategory π X) (r : ℕ → ℝ≥0∞) :
    transpose (supportSplitting S A r).ιE = (supportSplitting S A r).πE ∧
      transpose (supportSplitting S A r).ιU = (supportSplitting S A r).πU :=
  ⟨rfl, rfl⟩

theorem idem_absorb {A B : AsymptoticCategory π X} (f : A.as ⟶ B.as) {t r : ℕ → ℝ≥0∞}
    (h : ∀ i, t i + propSeq A.as B.as f.1 i ≤ r i) :
    (supportSplitting S A t).idem ≫ functor.map f ≫ (supportSplitting S B r).idem =
      (supportSplitting S A t).idem ≫ functor.map f := by
  simp only [supportSplitting_idem, ← Functor.map_comp]
  exact congrArg _ (diagProj_comp_diagProj_of_le f h)

theorem idem_absorb' {A B : AsymptoticCategory π X} (f : A.as ⟶ B.as) {t r : ℕ → ℝ≥0∞}
    (h : ∀ i, t i + propSeq A.as B.as f.1 i ≤ r i) :
    (supportSplitting S A r).idem ≫ functor.map f ≫ (supportSplitting S B t).idem =
      functor.map f ≫ (supportSplitting S B t).idem := by
  simp only [supportSplitting_idem, ← Functor.map_comp]
  exact congrArg _ (diagProj_comp_diagProj_of_le' f h)

variable (S) in
/-- **Lemma 2.1 (support filtration).** `𝒜_S(X) ⊂ 𝒜(X)` is a Karoubi filtration, with the
splittings `E_r M ⊕ U_r M` over null radii `r`. -/
def supportFiltration : KaroubiFiltration (supportProperty (π := π) S) where
  splittings A := {σ | ∃ r, Tendsto r atTop (𝓝 0) ∧ σ = supportSplitting S A r}
  mem := by
    rintro A _ ⟨r, hr, rfl⟩
    exact A.as.isSupported_restrict_nearPred hr
  nonempty A := ⟨_, 0, tendsto_const_nhds, rfl⟩
  directed := by
    rintro A _ ⟨r, hr, rfl⟩ _ ⟨s, hs, rfl⟩
    refine ⟨_, ⟨r ⊔ s, by simpa [Pi.sup_def] using hr.max hs, rfl⟩, ?_, ?_⟩ <;>
      simp only [supportSplitting_idem, IdemLE, ← Functor.map_comp]
    · exact ⟨congrArg _ (A.as.diagProj_nearPred_mono fun i ↦ le_sup_left).1,
        congrArg _ (A.as.diagProj_nearPred_mono fun i ↦ le_sup_left).2⟩
    · exact ⟨congrArg _ (A.as.diagProj_nearPred_mono fun i ↦ le_sup_right).1,
        congrArg _ (A.as.diagProj_nearPred_mono fun i ↦ le_sup_right).2⟩
  factor_to := by
    intro V A hV φ
    obtain ⟨f, rfl⟩ := exists_rep φ
    set r := fun i ↦ V.as.supportDist S i + propSeq V.as A.as f.1 i
    refine ⟨_, ⟨r, by simpa using hV.add (tendsto_propSeq f), rfl⟩,
      functor.map (f ≫ (A.as.restrictEmb _).proj), ?_⟩
    have h : f ≫ A.as.diagProj (A.as.nearPred S r) = f := by
      have := diagProj_comp_diagProj_of_le (S := S) f (t := V.as.supportDist S) (r := r)
        fun i ↦ le_rfl
      simpa only [diagProj_nearPred_supportDist, Category.id_comp] using this
    change functor.map f = functor.map _ ≫ functor.map (A.as.restrictEmb _).incl
    rw [← Functor.map_comp, Category.assoc, restrict_proj_incl, h]
  factor_from := by
    intro A V hV φ
    obtain ⟨f, rfl⟩ := exists_rep φ
    set r := fun i ↦ V.as.supportDist S i + propSeq A.as V.as f.1 i
    refine ⟨_, ⟨r, by simpa using hV.add (tendsto_propSeq f), rfl⟩,
      functor.map ((A.as.restrictEmb _).incl ≫ f), ?_⟩
    have h : A.as.diagProj (A.as.nearPred S r) ≫ f = f := by
      have := diagProj_comp_diagProj_of_le' (S := S) f (t := V.as.supportDist S) (r := r)
        fun i ↦ le_rfl
      simpa only [diagProj_nearPred_supportDist, Category.comp_id] using this
    change functor.map f = functor.map (A.as.restrictEmb _).proj ≫ functor.map _
    rw [← Functor.map_comp, ← Category.assoc, restrict_proj_incl, h]
  sum := by
    intro A A' b hb
    have htot := IsBilimit.binary_total hb
    obtain ⟨fst, hfst⟩ := exists_rep b.fst
    obtain ⟨snd, hsnd⟩ := exists_rep b.snd
    obtain ⟨inl, hinl⟩ := exists_rep b.inl
    obtain ⟨inr, hinr⟩ := exists_rep b.inr
    set ε : ℕ → ℝ≥0∞ := fun i ↦ max (max (propSeq _ _ fst.1 i) (propSeq _ _ snd.1 i))
      (max (propSeq _ _ inl.1 i) (propSeq _ _ inr.1 i))
    have hε : Tendsto ε atTop (𝓝 0) := by
      simpa using ((tendsto_propSeq fst).max (tendsto_propSeq snd)).max
        ((tendsto_propSeq inl).max (tendsto_propSeq inr))
    have h1 : ∀ i, propSeq _ _ fst.1 i ≤ ε i := fun i ↦ le_max_left _ _ |>.trans (le_max_left _ _)
    have h2 : ∀ i, propSeq _ _ snd.1 i ≤ ε i := fun i ↦ le_max_right _ _ |>.trans (le_max_left _ _)
    have h3 : ∀ i, propSeq _ _ inl.1 i ≤ ε i := fun i ↦ le_max_left _ _ |>.trans (le_max_right _ _)
    have h4 : ∀ i, propSeq _ _ inr.1 i ≤ ε i := fun i ↦ le_max_right _ _ |>.trans (le_max_right _ _)
    constructor
    · rintro _ ⟨t, ht, rfl⟩
      have hr : Tendsto (t + ε) atTop (𝓝 0) := by simpa [Pi.add_def] using ht.add hε
      refine ⟨_, ⟨t + ε, hr, rfl⟩, _, ⟨t + ε, hr, rfl⟩, ?_, ?_⟩
      · have ha := idem_absorb (S := S) (A := b.pt) (B := A) fst (t := t) (r := t + ε)
          fun i ↦ add_le_add le_rfl (h1 i)
        have hb' := idem_absorb (S := S) (A := b.pt) (B := A') snd (t := t) (r := t + ε)
          fun i ↦ add_le_add le_rfl (h2 i)
        rw [hfst] at ha
        rw [hsnd] at hb'
        rw [Preadditive.comp_add, ← Category.assoc, ← Category.assoc, ← Category.assoc,
          ← Category.assoc, Category.assoc _ b.fst, Category.assoc _ b.snd, ha, hb',
          Category.assoc, Category.assoc, ← Preadditive.comp_add, htot, Category.comp_id]
      · have ha := idem_absorb' (S := S) (A := A) (B := b.pt) inl (t := t) (r := t + ε)
          fun i ↦ add_le_add le_rfl (h3 i)
        have hb' := idem_absorb' (S := S) (A := A') (B := b.pt) inr (t := t) (r := t + ε)
          fun i ↦ add_le_add le_rfl (h4 i)
        rw [hinl] at ha
        rw [hinr] at hb'
        rw [Preadditive.add_comp, Category.assoc, Category.assoc, Category.assoc,
          Category.assoc, ha, hb', ← Category.assoc, ← Category.assoc, ← Preadditive.add_comp,
          htot, Category.id_comp]
    · rintro _ ⟨r, hr, rfl⟩ _ ⟨r', hr', rfl⟩
      have hs : Tendsto ((r ⊔ r') + ε) atTop (𝓝 0) := by
        simpa [Pi.add_def, Pi.sup_def] using (hr.max hr').add hε
      refine ⟨_, ⟨(r ⊔ r') + ε, hs, rfl⟩, ?_, ?_⟩
      · have ha := idem_absorb (S := S) (A := A) (B := b.pt) inl (t := r) (r := (r ⊔ r') + ε)
          fun i ↦ add_le_add le_sup_left (h3 i)
        have hb' := idem_absorb (S := S) (A := A') (B := b.pt) inr (t := r') (r := (r ⊔ r') + ε)
          fun i ↦ add_le_add le_sup_right (h4 i)
        rw [hinl] at ha
        rw [hinr] at hb'
        rw [Preadditive.add_comp, Category.assoc, Category.assoc, Category.assoc,
          Category.assoc, ha, hb']
      · have ha := idem_absorb' (S := S) (A := b.pt) (B := A) fst (t := r) (r := (r ⊔ r') + ε)
          fun i ↦ add_le_add le_sup_left (h1 i)
        have hb' := idem_absorb' (S := S) (A := b.pt) (B := A') snd (t := r') (r := (r ⊔ r') + ε)
          fun i ↦ add_le_add le_sup_right (h2 i)
        rw [hfst] at ha
        rw [hsnd] at hb'
        rw [Preadditive.comp_add, ← Category.assoc, ← Category.assoc, ← Category.assoc,
          ← Category.assoc, ← Category.assoc, ← Category.assoc, Category.assoc _ b.fst,
          Category.assoc _ b.snd, ha, hb']

/-- **Lemma 2.1, duality:** the filtration is fixed by transpose duality. -/
theorem supportFiltration_transpose (A : AsymptoticCategory π X) :
    ∀ σ ∈ (supportFiltration (π := π) S).splittings A,
      transpose σ.ιE = σ.πE ∧ transpose σ.ιU = σ.πU := by
  rintro _ ⟨r, -, rfl⟩
  exact supportSplitting_transpose A r

end AsymptoticCategory

end HSFormal

end
end

end _Consolidated_010

-- Source: HSFormal.AsymptoticRelabel
section _Consolidated_011

@[expose] public section

/-!
# Lemma 2.4: relabeling onto a support

For an isometric equivariant embedding `j : Y → X` of a compact nonempty `H`-space, pushing
labels forward along `j` is an equivalence `𝒜_G(Y) ≌ 𝒜_{j(Y)}(X)`.  For a closed invariant
`S ⊆ X` (a `SubMulAction`) and `j` the inclusion, this is manuscript Lemma 2.4.  Essential
surjectivity moves each orbit representative to a nearest point of `j(Y)`; the identity matrix
from old to new labels has propagation at most the support distance.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric
open scoped Classical ENNReal Topology

universe u v

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]
  {Y : Type v} [MulAction H Y] [PseudoEMetricSpace Y]

theorem prop_one_le {A Z : Type*} [DecidableEq A] [PseudoEMetricSpace Z] (ℓ ℓ' : A → Z)
    {r : ℝ≥0∞} (h : ∀ a, edist (ℓ' a) (ℓ a) ≤ r) : prop (1 : Matrix A A ℚ) ℓ ℓ' ≤ r :=
  prop_le_iff.mpr fun b a hba ↦ by
    obtain rfl : b = a := by
      by_contra hne
      exact hba (one_apply_ne hne)
    exact h b

namespace AsymptoticObject

variable (j : Y → X)

/-- Push-forward of the labels along `j`. -/
def push (M : AsymptoticObject π Y) : AsymptoticObject π X :=
  ⟨M.rank, fun i k ↦ j (M.label i k)⟩

variable {j} (hj : Isometry j) (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)
include hjeq

omit [∀ i, Fintype (G i)] [PseudoEMetricSpace X] [PseudoEMetricSpace Y] in
theorem fullLabel_push (M : AsymptoticObject π Y) (i : ℕ) (b : Fin ((M.push j).rank i) × G i) :
    (M.push j).fullLabel i b = j (M.fullLabel i b) := by
  simp [fullLabel, push, hjeq]

include hj in
omit [∀ i, Fintype (G i)] in
theorem propSeq_push {M N : AsymptoticObject π Y} (f : Family M N) :
    propSeq (M.push j) (N.push j) f = propSeq M N f := by
  funext i
  simp only [propSeq, prop, fullLabel_push hjeq, hj.edist_eq]
  rfl

/-- Uniformly continuous equivariant push-forward preserves (2.1). -/
theorem tendsto_propSeq_push (hj : UniformContinuous j) {M N : AsymptoticObject π Y}
    (f : M ⟶ N) : Tendsto (propSeq (M.push j) (N.push j) f.1) atTop (𝓝 0) := by
  refine ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_
  obtain ⟨δ, hδ, hjδ⟩ := EMetric.uniformContinuous_iff.mp hj ε hε
  filter_upwards [(tendsto_order.1 (tendsto_propSeq f)).2 δ hδ] with i hi
  refine prop_le_iff.mpr fun c a hca ↦ ?_
  rw [fullLabel_push hjeq, fullLabel_push hjeq]
  exact (hjδ ((edist_le_prop hca).trans_lt hi)).le

/-- Push-forward of controlled families along a uniformly continuous equivariant map; the
matrices are unchanged. -/
def pushFunctor (hj : UniformContinuous j) : AsymptoticObject π Y ⥤ AsymptoticObject π X where
  obj M := M.push j
  map {M N} f := show M.push j ⟶ N.push j from
    ⟨f.1, (⟨equivariant f, tendsto_propSeq_push hjeq hj f⟩ :
      IsControlled (M.push j) (N.push j) f.1)⟩

omit [∀ i, Fintype (G i)] [PseudoEMetricSpace Y] in
theorem isSupported_push (M : AsymptoticObject π Y) : (M.push j).IsSupported (Set.range j) :=
  tendsto_zero_of_forall_eq_zero fun i ↦ le_antisymm (iSup_le fun b ↦ by
    rw [fullLabel_push hjeq]
    exact (infEDist_zero_of_mem (Set.mem_range_self _)).le) bot_le

end AsymptoticObject

open AsymptoticObject

namespace AsymptoticCategory

variable {j : Y → X} (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)

/-- Push-forward `𝒜_G(Y) → 𝒜_G(X)` along a uniformly continuous equivariant map. -/
def pushTail (hj : UniformContinuous j) : AsymptoticCategory π Y ⥤ AsymptoticCategory π X :=
  CategoryTheory.Quotient.lift _ (pushFunctor hjeq hj ⋙ functor) fun _ _ _ _ h ↦
    (functor_map_eq_iff _ _).mpr h

/-- Push-forward preserves duality. -/
theorem pushTail_transpose (hj : UniformContinuous j) {A B : AsymptoticCategory π Y}
    (φ : A ⟶ B) : (pushTail hjeq hj).map (transpose φ) = transpose ((pushTail hjeq hj).map φ) := by
  obtain ⟨f, rfl⟩ := exists_rep φ
  rfl

variable (hj : Isometry j) {T : Set X} (hT : Set.range j = T)

/-- Push-forward into the support category `𝒜_T(X)`, `T = j(Y)`. -/
def relabelFunctor : AsymptoticCategory π Y ⥤ SupportCategory π T :=
  ObjectProperty.lift _ (pushTail hjeq hj.uniformContinuous) fun A ↦ hT ▸ isSupported_push hjeq A.as

/-- **Lemma 2.4 (relabeling onto a support).** For an isometric equivariant embedding of a
compact nonempty `H`-space, `𝒜_G(Y) → 𝒜_{j(Y)}(X)` is an equivalence. -/
theorem relabelFunctor_isEquivalence [IsIsometricSMul H X] [CompactSpace Y] [Nonempty Y] :
    (relabelFunctor (π := π) hjeq hj hT).IsEquivalence := by
  subst hT
  exact { faithful := ⟨fun {A B} φ ψ h ↦ by
    obtain ⟨f, rfl⟩ := exists_rep φ
    obtain ⟨g, rfl⟩ := exists_rep ψ
    have h' := congrArg InducedCategory.Hom.hom h
    change functor.map ((pushFunctor hjeq hj.uniformContinuous).map f) =
      functor.map ((pushFunctor hjeq hj.uniformContinuous).map g) at h'
    rw [functor_map_eq_iff] at h' ⊢
    exact h'⟩
          full := ⟨fun {A B} φ ↦ by
    obtain ⟨f, hf⟩ := exists_rep φ.hom
    refine ⟨functor.map ⟨f.1, ⟨equivariant f, ?_⟩⟩, ?_⟩
    · exact (congrArg (fun s => Tendsto s atTop (𝓝 0))
        (propSeq_push hj hjeq (M := A.as) (N := B.as) f.1)).mp (tendsto_propSeq f)
    · ext1
      exact hf⟩
          essSurj := ⟨fun O ↦ by
    set N := O.obj.as
    have hK : IsCompact (Set.range j) := isCompact_range hj.continuous
    choose z hz hzeq using fun x : X ↦ hK.exists_infEDist_eq_edist (Set.range_nonempty j) x
    choose y hy using hz
    let M : AsymptoticObject π Y := ⟨N.rank, fun i k ↦ y (N.label i k)⟩
    have hbound : ∀ i (b : Fin (N.rank i) × G i),
        edist (N.fullLabel i b) ((M.push j).fullLabel i b) ≤ N.supportDist (Set.range j) i := by
      intro i b
      have : (M.push j).fullLabel i b = π i b.2 • j (y (N.label i b.1)) := rfl
      rw [this, fullLabel, edist_smul_left, hy, ← hzeq, ← fullLabel_one N i b.1]
      exact infEDist_le_supportDist i _
    let u : M.push j ⟶ N := ⟨fun i ↦ (1 : Matrix (Fin (N.rank i) × G i) (Fin (N.rank i) × G i) ℚ),
      ⟨fun _ ↦ IsEquivariant.one, tendsto_zero_of_le O.property fun i ↦
        prop_one_le _ _ fun b ↦ hbound i b⟩⟩
    let w : N ⟶ M.push j := ⟨fun i ↦ (1 : Matrix (Fin (N.rank i) × G i) (Fin (N.rank i) × G i) ℚ),
      ⟨fun _ ↦ IsEquivariant.one, tendsto_zero_of_le O.property fun i ↦
        prop_one_le _ _ fun b ↦ (edist_comm _ _).trans_le (hbound i b)⟩⟩
    refine ⟨functor.obj M, ⟨ObjectProperty.isoMk _ (functor.mapIso
      { hom := u, inv := w, hom_inv_id := ?_, inv_hom_id := ?_ })⟩⟩ <;>
      exact hom_ext fun i ↦ Matrix.one_mul 1⟩ }

/-- **Lemma 2.4** for a closed invariant nonempty `S ⊆ X` (compact `X`): the inclusion
induces an equivalence `𝒜_G(S) ≌ 𝒜_S(X)`. -/
theorem relabelFunctor_subtype_isEquivalence [IsIsometricSMul H X] [CompactSpace X]
    (S : SubMulAction H X) (hS : IsClosed (S : Set X)) [Nonempty S] :
    (relabelFunctor (π := π) (j := ((↑) : S → X)) (fun h y ↦ SubMulAction.val_smul h y)
      (fun _ _ ↦ rfl) Subtype.range_coe).IsEquivalence := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  exact relabelFunctor_isEquivalence _ _ _

end AsymptoticCategory

end HSFormal

end
end

end _Consolidated_011

-- Source: HSFormal.ControlledCategory
section _Consolidated_012

@[expose] public section

/-!
# A scalar category of asymptotically controlled rational matrices

Objects have a finite labelled basis at every index, with no uniform rank
bound. Morphisms admit nonnegative propagation bounds tending to zero.
The category is preadditive, and its tail quotient identifies exactly matrix
families that agree at every sufficiently large index.

This is the scalar metric-label model of manuscript Section 2. Equivariant free
bases, support ideals, duality, Karoubi filtrations, finite biproducts, and
Poincaré/L-theory constructions are not asserted here.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory
open scoped Classical

universe u

/-- A small based model allowing the rank to vary without bound. -/
structure ControlledObject (X : Type u) where
  rank : ℕ → ℕ
  label : ∀ i, Fin (rank i) → X

namespace ControlledObject

variable {X : Type u} [PseudoMetricSpace X]

/-- Rectangular matrix families, with target rows and source columns. -/
abbrev Family (A B : ControlledObject X) : Type :=
  ∀ i, Matrix (Fin (B.rank i)) (Fin (A.rank i)) ℚ

/-- Honest null control, with a nonnegative bound at every index. -/
def NullControlled (A B : ControlledObject X) (f : Family A B) : Prop :=
  ∃ ε : ℕ → ℝ, (∀ i, 0 ≤ ε i) ∧ Tendsto ε atTop (nhds 0) ∧
    ∀ i, HasPropagationLE (f i) (A.label i) (B.label i) (ε i)

theorem nullControlled_zero (A B : ControlledObject X) :
    NullControlled A B 0 := by
  refine ⟨fun _ ↦ 0, fun _ ↦ le_rfl, tendsto_const_nhds, ?_⟩
  intro i b a hba
  exact (hba rfl).elim

theorem nullControlled_id (A : ControlledObject X) :
    NullControlled A A (fun i ↦ (1 : Matrix (Fin (A.rank i)) (Fin (A.rank i)) ℚ)) := by
  refine ⟨fun _ ↦ 0, fun _ ↦ le_rfl, tendsto_const_nhds, ?_⟩
  intro i
  simp [HasPropagationLE, MatrixSupportedBy, Matrix.one_apply]

theorem nullControlled_add (A B : ControlledObject X) (f g : Family A B)
    (hf : NullControlled A B f) (hg : NullControlled A B g) :
    NullControlled A B (f + g) := by
  obtain ⟨ε, hεnonneg, hε, hfbound⟩ := hf
  obtain ⟨δ, hδnonneg, hδ, hgbound⟩ := hg
  refine ⟨fun i ↦ max (ε i) (δ i), ?_, ?_, ?_⟩
  · intro i
    exact (hεnonneg i).trans (le_max_left _ _)
  · simpa using hε.max hδ
  · intro i
    exact hasPropagationLE_add (f i) (g i) (A.label i) (B.label i)
      (ε i) (δ i) (hfbound i) (hgbound i)

theorem nullControlled_neg (A B : ControlledObject X) (f : Family A B)
    (hf : NullControlled A B f) : NullControlled A B (-f) := by
  obtain ⟨ε, hεnonneg, hε, hfbound⟩ := hf
  refine ⟨ε, hεnonneg, hε, ?_⟩
  intro i b a hba
  change -(f i b a) ≠ 0 at hba
  exact hfbound i b a (neg_ne_zero.mp hba)

/-- Arbitrary rational coefficient sequences preserve the same null bound. This
includes the varying normalization factors of manuscript Lemma 5.2. -/
theorem nullControlled_scale (A B : ControlledObject X) (c : ℕ → ℚ) (f : Family A B)
    (hf : NullControlled A B f) :
    NullControlled A B (fun i ↦ c i • f i) := by
  obtain ⟨ε, hεnonneg, hε, hfbound⟩ := hf
  refine ⟨ε, hεnonneg, hε, ?_⟩
  intro i b a hba
  change c i * f i b a ≠ 0 at hba
  exact hfbound i b a (right_ne_zero_of_mul hba)

/-- Rational coefficients do not enlarge matrix support. -/
theorem nullControlled_smul (A B : ControlledObject X) (c : ℚ) (f : Family A B)
    (hf : NullControlled A B f) : NullControlled A B (c • f) := by
  exact nullControlled_scale A B (fun _ ↦ c) f hf

theorem nullControlled_comp (A B C : ControlledObject X)
    (f : Family A B) (g : Family B C)
    (hf : NullControlled A B f) (hg : NullControlled B C g) :
    NullControlled A C (fun i ↦ g i * f i) := by
  obtain ⟨ε, hεnonneg, hε, hfbound⟩ := hf
  obtain ⟨δ, hδnonneg, hδ, hgbound⟩ := hg
  refine ⟨fun i ↦ ε i + δ i, ?_, ?_, ?_⟩
  · intro i
    exact add_nonneg (hεnonneg i) (hδnonneg i)
  · simpa using hε.add hδ
  · intro i
    exact hasPropagationLE_mul (f i) (g i) (A.label i) (B.label i) (C.label i)
      (ε i) (δ i) (hfbound i) (hgbound i)

/-- The controlled families form an actual rational submodule. -/
def homSubmodule (A B : ControlledObject X) : Submodule ℚ (Family A B) where
  carrier := {f | NullControlled A B f}
  zero_mem' := nullControlled_zero A B
  add_mem' := by
    intro f g hf hg
    exact nullControlled_add A B f g hf hg
  smul_mem' := by
    intro c f hf
    exact nullControlled_smul A B c f hf

abbrev Hom (A B : ControlledObject X) : Type := homSubmodule A B

/-- Scaling with unrestricted coefficients that may vary with the index. -/
def controlledScale {A B : ControlledObject X} (c : ℕ → ℚ) (f : Hom A B) : Hom A B :=
  ⟨fun i ↦ c i • f.val i, nullControlled_scale A B c f.val f.property⟩

def controlledId (A : ControlledObject X) : Hom A A :=
  ⟨fun _ ↦ 1, nullControlled_id A⟩

def controlledComp {A B C : ControlledObject X} (f : Hom A B) (g : Hom B C) : Hom A C :=
  ⟨fun i ↦ g.val i * f.val i, nullControlled_comp A B C f.val g.val f.property g.property⟩

instance controlledObjectCategory : Category.{0} (ControlledObject X) where
  Hom := Hom
  id := controlledId
  comp := controlledComp
  id_comp f := by
    apply Subtype.ext
    funext i
    exact Matrix.mul_one (f.val i)
  comp_id f := by
    apply Subtype.ext
    funext i
    exact Matrix.one_mul (f.val i)
  assoc f g h := by
    apply Subtype.ext
    funext i
    exact (Matrix.mul_assoc (h.val i) (g.val i) (f.val i)).symm

instance controlledObjectPreadditive : Preadditive (ControlledObject X) where
  homGroup A B := inferInstanceAs (AddCommGroup (Hom A B))
  add_comp A B C f f' g := by
    apply Subtype.ext
    funext i
    exact Matrix.mul_add (g.val i) (f.val i) (f'.val i)
  comp_add A B C f g g' := by
    apply Subtype.ext
    funext i
    exact Matrix.add_mul (g.val i) (g'.val i) (f.val i)

/-- The prequotient hom groups retain their rational module structure. -/
instance controlledObjectHomModule (A B : ControlledObject X) : Module ℚ (A ⟶ B) :=
  inferInstanceAs (Module ℚ (Hom A B))

@[simp]
theorem id_family (A : ControlledObject X) (i : ℕ) :
    (𝟙 A : A ⟶ A).val i = (1 : Matrix (Fin (A.rank i)) (Fin (A.rank i)) ℚ) := rfl

@[simp]
theorem comp_family {A B C : ControlledObject X} (f : A ⟶ B) (g : B ⟶ C) (i : ℕ) :
    (f ≫ g).val i = g.val i * f.val i := rfl

@[simp]
theorem add_family {A B : ControlledObject X} (f g : A ⟶ B) (i : ℕ) :
    (f + g).val i = f.val i + g.val i := rfl

@[simp]
theorem neg_family {A B : ControlledObject X} (f : A ⟶ B) (i : ℕ) :
    (-f).val i = -(f.val i) := rfl

@[simp]
theorem scale_family {A B : ControlledObject X} (c : ℕ → ℚ) (f : A ⟶ B) (i : ℕ) :
    (controlledScale c f).val i = c i • f.val i := rfl

/-- The manuscript's eventual exact equality relation on controlled families. -/
def eventualEquality : HomRel (ControlledObject X) :=
  fun _ _ f g ↦ ∀ᶠ i in atTop, f.val i = g.val i

theorem eventualEquality_refl {A B : ControlledObject X} (f : A ⟶ B) :
    eventualEquality f f := Eventually.of_forall fun _ ↦ rfl

theorem eventualEquality_symm {A B : ControlledObject X} {f g : A ⟶ B}
    (h : eventualEquality f g) : eventualEquality g f := by
  exact h.mono (fun _ hi ↦ hi.symm)

theorem eventualEquality_trans {A B : ControlledObject X} {f g h : A ⟶ B}
    (hfg : eventualEquality f g) (hgh : eventualEquality g h) :
    eventualEquality f h := by
  filter_upwards [hfg, hgh] with i hi hj
  exact hi.trans hj

theorem eventualEquality_comp_left {A B C : ControlledObject X}
    (f : A ⟶ B) {g g' : B ⟶ C} (h : eventualEquality g g') :
    eventualEquality (f ≫ g) (f ≫ g') := by
  filter_upwards [h] with i hi
  exact congrArg (fun M ↦ M * f.val i) hi

theorem eventualEquality_comp_right {A B C : ControlledObject X}
    {f f' : A ⟶ B} (g : B ⟶ C) (h : eventualEquality f f') :
    eventualEquality (f ≫ g) (f' ≫ g) := by
  filter_upwards [h] with i hi
  exact congrArg (fun M ↦ g.val i * M) hi

theorem eventualEquality_add {A B : ControlledObject X}
    (f₁ f₂ g₁ g₂ : A ⟶ B) (hf : eventualEquality f₁ f₂) (hg : eventualEquality g₁ g₂) :
    eventualEquality (f₁ + g₁) (f₂ + g₂) := by
  filter_upwards [hf, hg] with i hi hj
  exact congrArg₂ (fun M N ↦ M + N) hi hj

theorem eventualEquality_scale {A B : ControlledObject X}
    (c : ℕ → ℚ) {f g : A ⟶ B} (h : eventualEquality f g) :
    eventualEquality (controlledScale c f) (controlledScale c g) := by
  filter_upwards [h] with i hi
  exact congrArg (fun M ↦ c i • M) hi

instance eventualEqualityCongruence : Congruence (eventualEquality (X := X)) where
  equivalence :=
    ⟨eventualEquality_refl, eventualEquality_symm, eventualEquality_trans⟩
  comp_left := eventualEquality_comp_left
  comp_right := eventualEquality_comp_right

/-- A genuine quotient category, with no extra generated identifications. -/
abbrev TailCategory (X : Type u) [PseudoMetricSpace X] :=
  CategoryTheory.Quotient (eventualEquality (X := X))

instance tailCategoryPreadditive : Preadditive (TailCategory X) :=
  CategoryTheory.Quotient.preadditive (eventualEquality (X := X))
    (fun {_ _} f₁ f₂ g₁ g₂ hf hg ↦ eventualEquality_add f₁ f₂ g₁ g₂ hf hg)

def tailFunctor : ControlledObject X ⥤ TailCategory X :=
  CategoryTheory.Quotient.functor (eventualEquality (X := X))

instance tailFunctor_additive : (tailFunctor (X := X)).Additive :=
  CategoryTheory.Quotient.functor_additive (eventualEquality (X := X))
    (fun {_ _} f₁ f₂ g₁ g₂ hf hg ↦ eventualEquality_add f₁ f₂ g₁ g₂ hf hg)

/-- The crucial exactness check: equality in the quotient is precisely eventual
entrywise equality of the whole finite matrices. -/
theorem tailFunctor_map_eq_iff {A B : ControlledObject X} (f g : A ⟶ B) :
    (tailFunctor (X := X)).map f = (tailFunctor (X := X)).map g ↔
      ∀ᶠ i in atTop, f.val i = g.val i := by
  exact CategoryTheory.Quotient.functor_map_eq_iff (eventualEquality (X := X)) f g

end ControlledObject

end HSFormal

end
end

end _Consolidated_012

-- Source: HSFormal.ControlledLinear
section _Consolidated_013

@[expose] public section

/-!
# Rational linearity of the scalar controlled category

Rational matrix scaling is compatible with composition and eventual equality.
The existing quotient construction therefore gives rational modules on tail
morphism groups and a rational-linear quotient functor. Coefficients have no
size bounds. Equivariant labels, support ideals, duality, and L-theory are still
separate constructions.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.ControlledObject

open Filter Matrix CategoryTheory

universe u

variable {X : Type u} [PseudoMetricSpace X]

instance controlledObjectLinear : CategoryTheory.Linear ℚ (ControlledObject X) where
  homModule A B := inferInstanceAs (Module ℚ (Hom A B))
  smul_comp A B C c f g := by
    apply Subtype.ext
    funext i
    exact Matrix.mul_smul (g.val i) c (f.val i)
  comp_smul A B C f c g := by
    apply Subtype.ext
    funext i
    exact Matrix.smul_mul c (g.val i) (f.val i)

theorem eventualEquality_smul {A B : ControlledObject X}
    (c : ℚ) {f g : A ⟶ B} (h : eventualEquality f g) :
    eventualEquality (c • f) (c • g) := by
  filter_upwards [h] with i hi
  exact congrArg (fun M ↦ c • M) hi

instance tailCategoryLinear : CategoryTheory.Linear ℚ (TailCategory X) := by
  letI : (CategoryTheory.Quotient.functor (eventualEquality (X := X))).Additive :=
    tailFunctor_additive (X := X)
  exact CategoryTheory.Quotient.linear ℚ (eventualEquality (X := X))
    (fun c {_ _} f g h ↦ eventualEquality_smul c h)

instance tailFunctor_linear : (tailFunctor (X := X)).Linear ℚ :=
  inferInstance

@[simp]
theorem tailFunctor_map_smul {A B : ControlledObject X} (c : ℚ) (f : A ⟶ B) :
    (tailFunctor (X := X)).map (c • f) = c • (tailFunctor (X := X)).map f := by
  exact (tailFunctor (X := X)).map_smul c f

end HSFormal.ControlledObject

end
end

end _Consolidated_013

-- Source: HSFormal.ControlledDuality
section _Consolidated_014

@[expose] public section

/-!
# Transpose duality for the scalar controlled category

Matrix transpose preserves null propagation, reverses composition, and is an
involution. It gives an additive rational-linear equivalence from the opposite
category, including after quotienting by exact eventual equality.

This constructs the duality of based scalar matrix families. Duality of chain
complexes, Poincaré structures, support quotients, and L-theory are separate.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.ControlledObject

open Filter Matrix CategoryTheory Opposite

universe u

variable {X : Type u} [PseudoMetricSpace X]

theorem nullControlled_transpose (A B : ControlledObject X) (f : Family A B)
    (hf : NullControlled A B f) :
    NullControlled B A (fun i ↦ (f i).transpose) := by
  obtain ⟨ε, hεnonneg, hε, hfbound⟩ := hf
  refine ⟨ε, hεnonneg, hε, ?_⟩
  intro i
  exact hasPropagationLE_transpose (f i) (A.label i) (B.label i) (ε i) (hfbound i)

/-- Transpose with its actual null-control proof. -/
def controlledTranspose {A B : ControlledObject X} (f : A ⟶ B) : B ⟶ A :=
  ⟨fun i ↦ (f.val i).transpose, nullControlled_transpose A B f.val f.property⟩

@[simp]
theorem transpose_family {A B : ControlledObject X} (f : A ⟶ B) (i : ℕ) :
    (controlledTranspose f).val i = (f.val i).transpose := rfl

@[simp]
theorem controlledTranspose_transpose {A B : ControlledObject X} (f : A ⟶ B) :
    controlledTranspose (controlledTranspose f) = f := by
  apply Subtype.ext
  funext i
  exact Matrix.transpose_transpose (f.val i)

@[simp]
theorem controlledTranspose_id (A : ControlledObject X) :
    controlledTranspose (𝟙 A) = 𝟙 A := by
  apply Subtype.ext
  funext i
  exact Matrix.transpose_one

@[simp]
theorem controlledTranspose_comp {A B C : ControlledObject X}
    (f : A ⟶ B) (g : B ⟶ C) :
    controlledTranspose (f ≫ g) = controlledTranspose g ≫ controlledTranspose f := by
  apply Subtype.ext
  funext i
  exact Matrix.transpose_mul (g.val i) (f.val i)

@[simp]
theorem controlledTranspose_add {A B : ControlledObject X} (f g : A ⟶ B) :
    controlledTranspose (f + g) = controlledTranspose f + controlledTranspose g := by
  apply Subtype.ext
  funext i
  exact Matrix.transpose_add (f.val i) (g.val i)

@[simp]
theorem controlledTranspose_smul {A B : ControlledObject X} (c : ℚ) (f : A ⟶ B) :
    controlledTranspose (c • f) = c • controlledTranspose f := by
  apply Subtype.ext
  funext i
  exact Matrix.transpose_smul c (f.val i)

@[simp]
theorem controlledTranspose_scale {A B : ControlledObject X}
    (c : ℕ → ℚ) (f : A ⟶ B) :
    controlledTranspose (controlledScale c f) = controlledScale c (controlledTranspose f) := by
  apply Subtype.ext
  funext i
  exact Matrix.transpose_smul (c i) (f.val i)

instance controlledObjectInvolutiveReverse : Quiver.HasInvolutiveReverse (ControlledObject X) where
  reverse' := controlledTranspose
  inv' := controlledTranspose_transpose

/-- The opposite-category functor has the original metric-labelled object as its dual. -/
def transposeFunctor : (ControlledObject X)ᵒᵖ ⥤ ControlledObject X where
  obj := Opposite.unop
  map f := controlledTranspose f.unop
  map_id A := by simp
  map_comp f g := by simp

instance transposeFunctor_additive : (transposeFunctor (X := X)).Additive where
  map_add := by
    intro A B f g
    exact controlledTranspose_add f.unop g.unop

instance controlledObjectOppositeHomModule (A B : (ControlledObject X)ᵒᵖ) :
    Module ℚ (A ⟶ B) := AddEquiv.module ℚ { opEquiv A B with map_add' := fun _ _ => rfl }

@[simp]
theorem controlledObject_unop_smul {A B : (ControlledObject X)ᵒᵖ} (c : ℚ) (f : A ⟶ B) :
    (c • f).unop = c • f.unop := rfl

instance controlledObjectOppositeLinear : CategoryTheory.Linear ℚ (ControlledObject X)ᵒᵖ where
  smul_comp A B C c f g := by
    apply Quiver.Hom.unop_inj
    exact CategoryTheory.Linear.comp_smul _ _ _ g.unop c f.unop
  comp_smul A B C f c g := by
    apply Quiver.Hom.unop_inj
    exact CategoryTheory.Linear.smul_comp _ _ _ c g.unop f.unop

instance transposeFunctor_linear : (transposeFunctor (X := X)).Linear ℚ := inferInstance

/-- Transpose is an equivalence, with the same transpose supplying its inverse. -/
def transposeEquivalence : (ControlledObject X)ᵒᵖ ≌ ControlledObject X where
  functor := transposeFunctor
  inverse := (transposeFunctor (X := X)).rightOp
  unitIso := NatIso.ofComponents (fun A ↦ Iso.refl A) (by
    intro A B f
    apply Quiver.Hom.unop_inj
    simp [transposeFunctor])
  counitIso := NatIso.ofComponents (fun A ↦ Iso.refl A) (by
    intro A B f
    simp [transposeFunctor])
  functor_unitIso_comp A := by simp [transposeFunctor, NatIso.ofComponents]

instance transposeEquivalence_inverse_additive :
    (transposeEquivalence (X := X)).inverse.Additive :=
  inferInstanceAs ((transposeFunctor (X := X)).rightOp.Additive)

instance transposeEquivalence_inverse_linear :
    (transposeEquivalence (X := X)).inverse.Linear ℚ := inferInstance

theorem eventualEquality_transpose {A B : ControlledObject X} {f g : A ⟶ B}
    (h : eventualEquality f g) :
    eventualEquality (controlledTranspose f) (controlledTranspose g) := by
  filter_upwards [h] with i hi
  exact congrArg Matrix.transpose hi

/-- Exact eventual equality, including its congruence closure, respects transpose. -/
def tailTranspose {A B : TailCategory X} (f : A ⟶ B) : B ⟶ A :=
  Quot.liftOn f (fun g ↦ Quot.mk _ (controlledTranspose g)) (by
    intro g h hgh
    apply Quot.sound
    rw [HomRel.compClosure_eq_self] at hgh ⊢
    exact eventualEquality_transpose hgh)

@[simp]
theorem tailTranspose_map {A B : ControlledObject X} (f : A ⟶ B) :
    tailTranspose ((tailFunctor (X := X)).map f) =
      (tailFunctor (X := X)).map (controlledTranspose f) := rfl

@[simp]
theorem tailTranspose_transpose {A B : TailCategory X} (f : A ⟶ B) :
    tailTranspose (tailTranspose f) = f := by
  obtain ⟨f, rfl⟩ := (CategoryTheory.Quotient.functor (eventualEquality (X := X))).map_surjective f
  change tailTranspose (tailTranspose ((tailFunctor (X := X)).map f)) =
    (tailFunctor (X := X)).map f
  rw [tailTranspose_map, tailTranspose_map, controlledTranspose_transpose]

@[simp]
theorem tailTranspose_id (A : TailCategory X) :
    tailTranspose (𝟙 A) = 𝟙 A := by
  change tailTranspose ((tailFunctor (X := X)).map (𝟙 A.as)) =
    (tailFunctor (X := X)).map (𝟙 A.as)
  rw [tailTranspose_map, controlledTranspose_id]

@[simp]
theorem tailTranspose_comp {A B C : TailCategory X} (f : A ⟶ B) (g : B ⟶ C) :
    tailTranspose (f ≫ g) = tailTranspose g ≫ tailTranspose f := by
  obtain ⟨f, rfl⟩ := (CategoryTheory.Quotient.functor (eventualEquality (X := X))).map_surjective f
  obtain ⟨g, rfl⟩ := (CategoryTheory.Quotient.functor (eventualEquality (X := X))).map_surjective g
  change tailTranspose ((tailFunctor (X := X)).map f ≫ (tailFunctor (X := X)).map g) =
    tailTranspose ((tailFunctor (X := X)).map g) ≫ tailTranspose ((tailFunctor (X := X)).map f)
  rw [← Functor.map_comp, tailTranspose_map, controlledTranspose_comp, Functor.map_comp,
    tailTranspose_map, tailTranspose_map]

@[simp]
theorem tailTranspose_add {A B : TailCategory X} (f g : A ⟶ B) :
    tailTranspose (f + g) = tailTranspose f + tailTranspose g := by
  obtain ⟨f, rfl⟩ := (CategoryTheory.Quotient.functor (eventualEquality (X := X))).map_surjective f
  obtain ⟨g, rfl⟩ := (CategoryTheory.Quotient.functor (eventualEquality (X := X))).map_surjective g
  change tailTranspose ((tailFunctor (X := X)).map f + (tailFunctor (X := X)).map g) =
    tailTranspose ((tailFunctor (X := X)).map f) + tailTranspose ((tailFunctor (X := X)).map g)
  rw [← Functor.map_add, tailTranspose_map, controlledTranspose_add, Functor.map_add,
    tailTranspose_map, tailTranspose_map]

@[simp]
theorem tailTranspose_smul {A B : TailCategory X} (c : ℚ) (f : A ⟶ B) :
    tailTranspose (c • f) = c • tailTranspose f := by
  obtain ⟨f, rfl⟩ := (CategoryTheory.Quotient.functor (eventualEquality (X := X))).map_surjective f
  change tailTranspose (c • (tailFunctor (X := X)).map f) =
    c • tailTranspose ((tailFunctor (X := X)).map f)
  rw [← Functor.map_smul, tailTranspose_map, controlledTranspose_smul, Functor.map_smul,
    tailTranspose_map]

instance tailCategoryInvolutiveReverse : Quiver.HasInvolutiveReverse (TailCategory X) where
  reverse' := tailTranspose
  inv' := tailTranspose_transpose

def tailTransposeFunctor : (TailCategory X)ᵒᵖ ⥤ TailCategory X where
  obj := Opposite.unop
  map f := tailTranspose f.unop
  map_id A := by simp
  map_comp f g := by simp

instance tailTransposeFunctor_additive : (tailTransposeFunctor (X := X)).Additive where
  map_add := by
    intro A B f g
    exact tailTranspose_add f.unop g.unop

instance tailCategoryOppositeHomModule (A B : (TailCategory X)ᵒᵖ) :
    Module ℚ (A ⟶ B) := AddEquiv.module ℚ { opEquiv A B with map_add' := fun _ _ => rfl }

@[simp]
theorem tailCategory_unop_smul {A B : (TailCategory X)ᵒᵖ} (c : ℚ) (f : A ⟶ B) :
    (c • f).unop = c • f.unop := rfl

instance tailCategoryOppositeLinear : CategoryTheory.Linear ℚ (TailCategory X)ᵒᵖ where
  smul_comp A B C c f g := by
    apply Quiver.Hom.unop_inj
    exact CategoryTheory.Linear.comp_smul _ _ _ g.unop c f.unop
  comp_smul A B C f c g := by
    apply Quiver.Hom.unop_inj
    exact CategoryTheory.Linear.smul_comp _ _ _ c g.unop f.unop

instance tailTransposeFunctor_linear : (tailTransposeFunctor (X := X)).Linear ℚ := inferInstance

def tailTransposeEquivalence : (TailCategory X)ᵒᵖ ≌ TailCategory X where
  functor := tailTransposeFunctor
  inverse := (tailTransposeFunctor (X := X)).rightOp
  unitIso := NatIso.ofComponents (fun A ↦ Iso.refl A) (by
    intro A B f
    apply Quiver.Hom.unop_inj
    simp [tailTransposeFunctor])
  counitIso := NatIso.ofComponents (fun A ↦ Iso.refl A) (by
    intro A B f
    simp [tailTransposeFunctor])
  functor_unitIso_comp A := by simp [tailTransposeFunctor, NatIso.ofComponents]

instance tailTransposeEquivalence_inverse_additive :
    (tailTransposeEquivalence (X := X)).inverse.Additive :=
  inferInstanceAs ((tailTransposeFunctor (X := X)).rightOp.Additive)

instance tailTransposeEquivalence_inverse_linear :
    (tailTransposeEquivalence (X := X)).inverse.Linear ℚ := inferInstance

/-- The checked eventual quotient commutes with the actual duality functors. -/
def tailFunctorTransposeIso :
    transposeFunctor ⋙ (tailFunctor (X := X)) ≅
      (tailFunctor (X := X)).op ⋙ tailTransposeFunctor :=
  NatIso.ofComponents (fun A ↦ Iso.refl _) (by
    intro A B f
    simp [transposeFunctor, tailTransposeFunctor])

end HSFormal.ControlledObject

end
end

end _Consolidated_014

-- Source: HSFormal.Compression
section _Consolidated_015

@[expose] public section

/-!
# Compression through the near part (manuscript §9)

The exact algebra of manuscript §9 (equations (9.1), (9.3)–(9.8), the inverse-defect,
chain-defect and adjoint formulas of Proposition 9.2), in an arbitrary preadditive category.

A near part of an object `Y` is a mathlib `Retract X Y`, i.e. `σ = R.i : X ⟶ Y` and
`π = R.r : Y ⟶ X` with `πσ = 1`; the far projection is `P = 1 - σπ`.  For a complex `D`,
degreewise near parts are `FarClosed` when `πdP = 0` (the far part is a subcomplex, as for the
carrier-defined `F_i` of l. 710) and `NearClosed` when `Pdσ = 0` (the dual condition, satisfied
by the dual near part `(π^*, σ^*)` of the shifted dual complex).

Composition is written diagrammatically: the manuscript's word `π a P d σ` is
`σ ≫ d ≫ P ≫ a ≫ π` here.  The shifted dual complex uses Ranicki's sign
`δ_r = (-1)^r d^*_{N-r+1}`, which is the convention under which the manuscript's formulas
`e^∨_r = (-1)^{r+1} e^*_{N-r+1}` and `K_r = (-1)^{r+1} T^*_{N-r-1}` hold.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Compression

noncomputable section

open CategoryTheory Category Limits Preadditive HomologicalComplex

variable {V : Type*} [Category V] [Preadditive V]

section Retract

/-- The far projection `P = 1 - σπ` of a near part (9.1). -/
def far {X Y : V} (R : Retract X Y) : Y ⟶ Y := 𝟙 Y - R.r ≫ R.i

/-- Compression `π f σ` through near parts (9.3). -/
def compress {X₁ Y₁ X₂ Y₂ : V} (R₁ : Retract X₁ Y₁) (R₂ : Retract X₂ Y₂) (f : Y₁ ⟶ Y₂) :
    X₁ ⟶ X₂ :=
  R₁.i ≫ f ≫ R₂.r

variable {X Y : V} (R : Retract X Y)

@[reassoc]
lemma r_i : R.r ≫ R.i = 𝟙 Y - far R := by simp [far]

@[reassoc (attr := simp)]
lemma far_r : far R ≫ R.r = 0 := by simp [far]

@[reassoc (attr := simp)]
lemma i_far : R.i ≫ far R = 0 := by simp [far]

@[reassoc (attr := simp)]
lemma far_far : far R ≫ far R = far R := by simp [far]

/-- The defect of compression on composites. -/
lemma compress_comp {X₁ Y₁ X₂ Y₂ X₃ Y₃ : V} (R₁ : Retract X₁ Y₁) (R₂ : Retract X₂ Y₂)
    (R₃ : Retract X₃ Y₃) (f : Y₁ ⟶ Y₂) (g : Y₂ ⟶ Y₃) :
    compress R₁ R₂ f ≫ compress R₂ R₃ g =
      compress R₁ R₃ (f ≫ g) - R₁.i ≫ f ≫ far R₂ ≫ g ≫ R₃.r := by
  simp [compress, far]

lemma compress_comp_eq_add {X₁ Y₁ X₂ Y₂ X₃ Y₃ : V} (R₁ : Retract X₁ Y₁) (R₂ : Retract X₂ Y₂)
    (R₃ : Retract X₃ Y₃) (f : Y₁ ⟶ Y₂) (g : Y₂ ⟶ Y₃) :
    compress R₁ R₃ (f ≫ g) =
      compress R₁ R₂ f ≫ compress R₂ R₃ g + R₁.i ≫ f ≫ far R₂ ≫ g ≫ R₃.r := by
  rw [compress_comp]; abel

/-- Equation (9.4): `α̂β̂ - (αβ)^ = -π α P β σ`. -/
theorem eq_9_4 {X₁ Y₁ X₂ Y₂ X₃ Y₃ : V} (R₁ : Retract X₁ Y₁) (R₂ : Retract X₂ Y₂)
    (R₃ : Retract X₃ Y₃) (β : Y₁ ⟶ Y₂) (α : Y₂ ⟶ Y₃) :
    compress R₁ R₂ β ≫ compress R₂ R₃ α - compress R₁ R₃ (β ≫ α) =
      -(R₁.i ≫ β ≫ far R₂ ≫ α ≫ R₃.r) := by
  rw [compress_comp]; abel

/-- Equation (9.7), first half: `φ̂b̂ = πφbσ - πφP^*bσ`, where `b̂ = σ^* b σ`, `φ̂ = π φ π^*`
and `R' = (π^*, σ^*)` is the near part on the dual side. -/
theorem eq_9_7_left {X' Y' : V} (R' : Retract X' Y') (b : Y ⟶ Y') (φ : Y' ⟶ Y) :
    compress R R' b ≫ compress R' R φ = compress R R (b ≫ φ) - R.i ≫ b ≫ far R' ≫ φ ≫ R.r :=
  compress_comp R R' R b φ

/-- Equation (9.7), second half: `b̂φ̂ = σ^*bφπ^* - σ^*bPφπ^*`. -/
theorem eq_9_7_right {X' Y' : V} (R' : Retract X' Y') (b : Y ⟶ Y') (φ : Y' ⟶ Y) :
    compress R' R φ ≫ compress R R' b = compress R' R' (φ ≫ b) - R'.i ≫ φ ≫ far R ≫ b ≫ R'.r :=
  compress_comp R' R R' φ b

omit [Preadditive V] in
/-- `A_1 = πσ = 1`. -/
@[simp]
theorem compress_id : compress R R (𝟙 Y) = 𝟙 X := by simp [compress]

omit [Preadditive V] in
/-- `A_1 = 1`, for any family `a` with `a 1 = 1`. -/
theorem compress_one {G : Type*} [One G] (a : G → (Y ⟶ Y)) (ha : a 1 = 𝟙 Y) :
    compress R R (a 1) = 𝟙 X := by
  rw [ha, compress_id]

/-- Equation (9.8): if `a z = z` then `A ẑ - ẑ = -π a P z`, where `ẑ = π z`. -/
theorem eq_9_8 {U : V} (a : Y ⟶ Y) (z : U ⟶ Y) (hz : z ≫ a = z) :
    (z ≫ R.r) ≫ compress R R a - z ≫ R.r = -(z ≫ far R ≫ a ≫ R.r) := by
  simp only [compress, far, assoc, sub_comp, comp_sub, id_comp, reassoc_of% hz]
  abel

end Retract

section Complex

variable {ι : Type*} {c : ComplexShape ι}

/-- Degreewise near parts `X k` of a complex `D`, with based sections `σ = (R k).i`. -/
abbrev NearPart (X : ι → V) (D : HomologicalComplex V c) := ∀ k, Retract (X k) (D.X k)

variable {X : ι → V} {D : HomologicalComplex V c} (R : NearPart X D)

/-- The compressed differential `d̂ = π d σ` (l. 719). -/
def hatD (i j : ι) : X i ⟶ X j := compress (R i) (R j) (D.d i j)

/-- Degreewise compression of a family of morphisms, e.g. a homotopy. -/
def compressFamily {X' : ι → V} {D' : HomologicalComplex V c} (R' : NearPart X' D')
    (H : ∀ i j, D.X i ⟶ D'.X j) (i j : ι) : X i ⟶ X' j :=
  compress (R i) (R' j) (H i j)

/-- `π d P = 0`: the far part is a subcomplex (l. 719). -/
def FarClosed : Prop := ∀ i j, far (R i) ≫ D.d i j ≫ (R j).r = 0

/-- `P d σ = 0`: the near part is a subcomplex. This is the dual of `FarClosed`. -/
def NearClosed : Prop := ∀ i j, (R i).i ≫ D.d i j ≫ far (R j) = 0

/-- The chain defect `e = dσ - σd̂` of the section. -/
def sectionDefect (i j : ι) : X i ⟶ D.X j := (R i).i ≫ D.d i j - hatD R i j ≫ (R j).i

/-- The chain defect `d̂π - πd` of the retraction; on the dual side this is
`e^∨ = δ̂σ^* - σ^*δ`. -/
def retractionDefect (i j : ι) : D.X i ⟶ X j := (R i).r ≫ hatD R i j - D.d i j ≫ (R j).r

/-- `e = P d σ`. -/
theorem sectionDefect_eq (i j : ι) :
    sectionDefect R i j = (R i).i ≫ D.d i j ≫ far (R j) := by
  simp [sectionDefect, hatD, compress, far]

/-- `e^∨` factors through the far projection: `e^∨ = -σ^* δ P^*`. -/
theorem retractionDefect_eq (i j : ι) :
    retractionDefect R i j = -(far (R i) ≫ D.d i j ≫ (R j).r) := by
  simp [retractionDefect, hatD, compress, far]

theorem farClosed_iff : FarClosed R ↔ ∀ i j, retractionDefect R i j = 0 := by
  simp [FarClosed, retractionDefect_eq]

theorem nearClosed_iff : NearClosed R ↔ ∀ i j, sectionDefect R i j = 0 := by
  simp [NearClosed, sectionDefect_eq]

/-- `πdP = 0` holds when `P` factors through a subcomplex killed by `π`, as for the carrier-defined
far subcomplex `F_i` of l. 710. -/
theorem farClosed_of_subcomplex {F : HomologicalComplex V c} (j : F ⟶ D)
    (q : ∀ k, D.X k ⟶ F.X k) (hq : ∀ k, far (R k) = q k ≫ j.f k)
    (hj : ∀ k, j.f k ≫ (R k).r = 0) : FarClosed R := by
  intro k l
  rw [hq, assoc, j.comm_assoc, hj, comp_zero, comp_zero]

/-- If `π` is a chain map to some complex, then `πdP = 0`. -/
theorem farClosed_of_hom {C : HomologicalComplex V c} (R : NearPart C.X D) (p : D ⟶ C)
    (hp : ∀ k, (R k).r = p.f k) : FarClosed R := by
  intro k l
  have hk : (R k).i ≫ p.f k = 𝟙 _ := by rw [← hp]; exact (R k).retract
  rw [far, hp, hp, sub_comp, id_comp, assoc, ← p.comm, reassoc_of% hk, sub_self]

/-- If `π` is a chain map to some complex `C`, its differential is the compressed one. -/
theorem hatD_eq_of_hom {C : HomologicalComplex V c} (R : NearPart C.X D) (p : D ⟶ C)
    (hp : ∀ k, (R k).r = p.f k) (i j : ι) : hatD R i j = C.d i j := by
  have hi : (R i).i ≫ p.f i = 𝟙 _ := by rw [← hp]; exact (R i).retract
  rw [hatD, compress, hp, ← p.comm, reassoc_of% hi]

/-- If `σ` is a chain map from some complex, then `Pdσ = 0`. -/
theorem nearClosed_of_hom {C : HomologicalComplex V c} (R : NearPart C.X D) (s : C ⟶ D)
    (hs : ∀ k, (R k).i = s.f k) : NearClosed R := by
  intro k l
  have hl : s.f l ≫ (R l).r = 𝟙 _ := by rw [← hs]; exact (R l).retract
  simp only [far, hs, comp_sub, comp_id, Hom.comm_assoc, reassoc_of% hl, Hom.comm, sub_self]

theorem hatD_comp_hatD (h : FarClosed R ∨ NearClosed R) (i j k : ι) :
    hatD R i j ≫ hatD R j k = 0 := by
  rw [hatD, hatD, compress_comp, D.d_comp_d]
  rcases h with h | h
  · simp [h j k, compress]
  · simp [reassoc_of% (h i j), compress]

/-- The compressed complex `(C, d̂)`; `d̂² = 0` under either closure condition. -/
@[simps]
def compressed (h : FarClosed R ∨ NearClosed R) : HomologicalComplex V c where
  X := X
  d := hatD R
  shape i j hij := by rw [hatD, compress, D.shape i j hij, zero_comp, comp_zero]
  d_comp_d' i j k _ _ := hatD_comp_hatD R h i j k

/-- The quotient map `π` is an exact chain map. -/
@[simps]
def quotientMap (h : FarClosed R) : D ⟶ compressed R (.inl h) where
  f k := (R k).r
  comm' i j _ := by
    have := (farClosed_iff R).1 h i j
    rw [retractionDefect, sub_eq_zero] at this
    exact this

/-- For a near-closed near part, the section `σ` is an exact chain map. -/
@[simps]
def sectionMap (h : NearClosed R) : compressed R (.inr h) ⟶ D where
  f k := (R k).i
  comm' i j _ := by
    have := (nearClosed_iff R).1 h i j
    rw [sectionDefect, sub_eq_zero] at this
    exact this

variable {X' : ι → V} {D' : HomologicalComplex V c} (R' : NearPart X' D')

/-- A chain map from a near-closed to a far-closed complex compresses to an exact chain map
(l. 769: `φ̂ = πφπ^*` is a chain map because `π` and `π^*` are). -/
def compressHom (h' : NearClosed R') (h : FarClosed R) (φ : D' ⟶ D) :
    compressed R' (.inr h') ⟶ compressed R (.inl h) :=
  sectionMap R' h' ≫ φ ≫ quotientMap R h

@[simp]
theorem compressHom_f (h' : NearClosed R') (h : FarClosed R) (φ : D' ⟶ D) (k : ι) :
    (compressHom R R' h' h φ).f k = compress (R' k) (R k) (φ.f k) :=
  rfl

/-- The chain defect of a compressed chain map: `d̂'f̂ - f̂d̂ = e'^∨ f σ + π' f e`.
For `f = b` this is `δ̂b̂ - b̂d̂ = e^∨bσ + σ^*be`. -/
theorem compress_comm (f : D ⟶ D') (i j : ι) :
    compress (R i) (R' i) (f.f i) ≫ hatD R' i j - hatD R i j ≫ compress (R j) (R' j) (f.f j) =
      (R i).i ≫ f.f i ≫ retractionDefect R' i j + sectionDefect R i j ≫ f.f j ≫ (R' j).r := by
  simp only [compress, retractionDefect, sectionDefect, hatD, comp_sub, sub_comp, assoc]
  rw [← f.comm_assoc]
  abel

/-- Equation (9.5): `d̂â - âd̂ = π a P d σ` for a chain map `a`. -/
theorem eq_9_5 (h : FarClosed R) (a : D ⟶ D) (i j : ι) :
    compress (R i) (R i) (a.f i) ≫ hatD R i j - hatD R i j ≫ compress (R j) (R j) (a.f j) =
      (R i).i ≫ D.d i j ≫ far (R j) ≫ a.f j ≫ (R j).r := by
  rw [compress_comm, (farClosed_iff R).1 h, sectionDefect_eq]
  simp

/-- The chain defect of `b̂ = σ^* b σ`: `δ̂b̂ - b̂d̂ = e^∨ b σ + σ^* b e`. -/
theorem bHat_chainDefect (b : D ⟶ D') (i j : ι) :
    compress (R i) (R' i) (b.f i) ≫ hatD R' i j - hatD R i j ≫ compress (R j) (R' j) (b.f j) =
      (R i).i ≫ b.f i ≫ retractionDefect R' i j + sectionDefect R i j ≫ b.f j ≫ (R' j).r :=
  compress_comm R R' b i j

/-- Compression of a homotopy relation `f - g = dH + Hd'` at the indices `n = next i`,
`p = prev i`: `f̂ - ĝ - (d̂Ĥ + Ĥd̂') = π' H e - e'^∨ H σ`. -/
theorem compress_homotopy_at (f g : D ⟶ D') (H : ∀ i j, D.X i ⟶ D'.X j) (i n p : ι)
    (hH : f.f i = D.d i n ≫ H n i + H i p ≫ D'.d p i + g.f i) :
    compress (R i) (R' i) (f.f i) - compress (R i) (R' i) (g.f i) -
        (hatD R i n ≫ compressFamily R R' H n i + compressFamily R R' H i p ≫ hatD R' p i) =
      sectionDefect R i n ≫ H n i ≫ (R' i).r - (R i).i ≫ H i p ≫ retractionDefect R' p i := by
  simp only [compress, compressFamily, retractionDefect, sectionDefect, hatD, hH, comp_sub,
    sub_comp, comp_add, add_comp, assoc]
  abel

/-- `d̂Ĥ + Ĥd̂'` at degree `i`, the null-homotopic term of the compressed family `Ĥ = πHσ`;
in the compressed complexes it is `dNext i Ĥ + prevD i Ĥ` (`hatDH_eq`). -/
def hatDH (H : ∀ i j, D.X i ⟶ D'.X j) (i : ι) : X i ⟶ X' i :=
  hatD R i (c.next i) ≫ compressFamily R R' H (c.next i) i +
    compressFamily R R' H i (c.prev i) ≫ hatD R' (c.prev i) i

theorem hatDH_eq (h : FarClosed R ∨ NearClosed R) (h' : FarClosed R' ∨ NearClosed R')
    (H : ∀ i j, D.X i ⟶ D'.X j) (i : ι) :
    (hatDH R R' H i : (compressed R h).X i ⟶ (compressed R' h').X i) =
      dNext (C := compressed R h) (D := compressed R' h') i (compressFamily R R' H) +
        prevD (C := compressed R h) (D := compressed R' h') i (compressFamily R R' H) :=
  rfl

/-- Compression of a chain homotopy `f - g = dH + Hd'`:
`f̂ - ĝ - (d̂Ĥ + Ĥd̂') = π' H e - e'^∨ H σ`. -/
theorem compress_homotopy {f g : D ⟶ D'} (H : Homotopy f g) (i : ι) :
    compress (R i) (R' i) (f.f i) - compress (R i) (R' i) (g.f i) - hatDH R R' H.hom i =
      sectionDefect R i (c.next i) ≫ H.hom (c.next i) i ≫ (R' i).r -
        (R i).i ≫ H.hom i (c.prev i) ≫ retractionDefect R' (c.prev i) i :=
  compress_homotopy_at R R' f g H.hom i (c.next i) (c.prev i) (H.comm i)

/-- Equation (9.6): from `a₁a₂ - a₃ = dB + Bd` (8.5) (diagrammatic `a₁ ≫ a₂`; in the paper
`a₁ = a_h`, `a₂ = a_g`, `a₃ = a_{gh}`),
`A_gA_h - A_{gh} - d̂B̂ - B̂d̂ = -π a_g P a_h σ + π B P d σ`. -/
theorem eq_9_6 (h : FarClosed R) {a₁ a₂ a₃ : D ⟶ D} (B : Homotopy (a₁ ≫ a₂) a₃) (i : ι) :
    compress (R i) (R i) (a₁.f i) ≫ compress (R i) (R i) (a₂.f i) - compress (R i) (R i) (a₃.f i) -
      hatDH R R B.hom i =
      -((R i).i ≫ a₁.f i ≫ far (R i) ≫ a₂.f i ≫ (R i).r) +
        (R i).i ≫ D.d i (c.next i) ≫ far (R (c.next i)) ≫ B.hom (c.next i) i ≫ (R i).r := by
  have key := compress_homotopy R R B i
  rw [comp_f, compress_comp_eq_add (R i) (R i) (R i), (farClosed_iff R).1 h, sectionDefect_eq,
    comp_zero, comp_zero, sub_zero] at key
  rw [← sub_eq_zero, ← sub_eq_zero.mpr key]
  simp only [assoc]
  abel

/-- The first inverse-defect formula of Proposition 9.2: from `φb - 1 = dH + Hd`,
`φ̂b̂ - 1 = d̂(πHσ) + (πHσ)d̂ + πHe - πφP^*bσ`. -/
theorem inverse_defect_left (h : FarClosed R) {b : D ⟶ D'} {φ : D' ⟶ D}
    (H : Homotopy (b ≫ φ) (𝟙 D)) (i : ι) :
    compress (R i) (R' i) (b.f i) ≫ compress (R' i) (R i) (φ.f i) - 𝟙 (X i) =
      hatDH R R H.hom i +
        sectionDefect R i (c.next i) ≫ H.hom (c.next i) i ≫ (R i).r -
        (R i).i ≫ b.f i ≫ far (R' i) ≫ φ.f i ≫ (R i).r := by
  have key := compress_homotopy R R H i
  rw [comp_f, id_f, compress_comp_eq_add (R i) (R' i) (R i), compress_id,
    (farClosed_iff R).1 h, comp_zero, comp_zero, sub_zero] at key
  rw [← sub_eq_zero, ← sub_eq_zero.mpr key]
  abel

/-- The second inverse-defect formula of Proposition 9.2: from `bφ - 1 = δH' + H'δ`,
`b̂φ̂ - 1 = δ̂(σ^*H'π^*) + (σ^*H'π^*)δ̂ - e^∨H'π^* - σ^*bPφπ^*`. -/
theorem inverse_defect_right (h' : NearClosed R') {b : D ⟶ D'} {φ : D' ⟶ D}
    (H' : Homotopy (φ ≫ b) (𝟙 D')) (i : ι) :
    compress (R' i) (R i) (φ.f i) ≫ compress (R i) (R' i) (b.f i) - 𝟙 (X' i) =
      hatDH R' R' H'.hom i -
        (R' i).i ≫ H'.hom i (c.prev i) ≫ retractionDefect R' (c.prev i) i -
        (R' i).i ≫ φ.f i ≫ far (R i) ≫ b.f i ≫ (R' i).r := by
  have key := compress_homotopy R' R' H' i
  rw [comp_f, id_f, compress_comp_eq_add (R' i) (R i) (R' i), compress_id,
    (nearClosed_iff R').1 h', zero_comp, zero_sub] at key
  rw [← sub_eq_zero, ← sub_eq_zero.mpr key]
  abel

/-- The adjoint formula of Proposition 9.2: from `aφ - φa' = dV + Vδ`,
`A φ̂ - φ̂ A' - d̂V̂ - V̂δ̂ = -π a P φ π^* + π φ P^* a' π^*` with `V̂ = πVπ^*`; in the paper
`a = a_g` and `a' = a_{g⁻¹}^*`, so that `A' = A_{g⁻¹}^*` (see `adjoint_formula`). -/
theorem adjoint_defect (h : FarClosed R) (h' : NearClosed R') {a : D ⟶ D} {a' : D' ⟶ D'}
    {φ : D' ⟶ D} (W : Homotopy (φ ≫ a) (a' ≫ φ)) (i : ι) :
    compress (R' i) (R i) (φ.f i) ≫ compress (R i) (R i) (a.f i) -
        compress (R' i) (R' i) (a'.f i) ≫ compress (R' i) (R i) (φ.f i) - hatDH R' R W.hom i =
      -((R' i).i ≫ φ.f i ≫ far (R i) ≫ a.f i ≫ (R i).r) +
        (R' i).i ≫ a'.f i ≫ far (R' i) ≫ φ.f i ≫ (R i).r := by
  have key := compress_homotopy R' R W i
  rw [comp_f, comp_f, compress_comp_eq_add (R' i) (R i) (R i),
    compress_comp_eq_add (R' i) (R' i) (R i), (nearClosed_iff R').1 h', (farClosed_iff R).1 h,
    zero_comp, comp_zero, comp_zero, sub_zero] at key
  rw [← sub_eq_zero, ← sub_eq_zero.mpr key]
  abel

end Complex

/-- A strict additive involution fixing objects, as the transpose of based matrices
(manuscript §2: "the dual uses the same labelled basis and the transpose matrix"). -/
structure StrictInvolution (V : Type*) [Category V] [Preadditive V] where
  /-- The dual `f^*` of a morphism. -/
  star : ∀ {X Y : V}, (X ⟶ Y) → (Y ⟶ X)
  star_comp : ∀ {X Y Z : V} (f : X ⟶ Y) (g : Y ⟶ Z), star (f ≫ g) = star g ≫ star f
  star_id : ∀ X : V, star (𝟙 X) = 𝟙 X
  star_add : ∀ {X Y : V} (f g : X ⟶ Y), star (f + g) = star f + star g
  star_star : ∀ {X Y : V} (f : X ⟶ Y), star (star f) = f

namespace StrictInvolution

variable (J : StrictInvolution V)

/-- `star` as an additive map. -/
def starHom (X Y : V) : (X ⟶ Y) →+ (Y ⟶ X) := AddMonoidHom.mk' J.star J.star_add

@[simp]
lemma star_zero {X Y : V} : J.star (0 : X ⟶ Y) = 0 := map_zero (J.starHom X Y)

@[simp]
lemma star_neg {X Y : V} (f : X ⟶ Y) : J.star (-f) = -J.star f := map_neg (J.starHom X Y) f

@[simp]
lemma star_sub {X Y : V} (f g : X ⟶ Y) : J.star (f - g) = J.star f - J.star g :=
  map_sub (J.starHom X Y) f g

@[simp]
lemma star_units_smul {X Y : V} (u : ℤˣ) (f : X ⟶ Y) : J.star (u • f) = u • J.star f := by
  rw [Units.smul_def, Units.smul_def]
  exact map_zsmul (J.starHom X Y) (u : ℤ) f

attribute [simp] star_id star_star

end StrictInvolution

section Duality

variable (J : StrictInvolution V)

/-- The dual near part `(π^*, σ^*)` of a near part `(σ, π)`. -/
@[simps]
def starRetract {X Y : V} (R : Retract X Y) : Retract X Y where
  i := J.star R.r
  r := J.star R.i
  retract := by rw [← J.star_comp, R.retract, J.star_id]

/-- The dual far projection is `P^*`. -/
@[simp]
lemma far_starRetract {X Y : V} (R : Retract X Y) : far (starRetract J R) = J.star (far R) := by
  simp [far, J.star_comp]

/-- Compression commutes with duality: `(π f σ)^* = σ^* f^* π^*`. -/
lemma compress_star {X₁ Y₁ X₂ Y₂ : V} (R₁ : Retract X₁ Y₁) (R₂ : Retract X₂ Y₂) (f : Y₁ ⟶ Y₂) :
    compress (starRetract J R₂) (starRetract J R₁) (J.star f) = J.star (compress R₁ R₂ f) := by
  simp [compress, J.star_comp]

variable (N : ℤ)

/-- The shifted dual complex `D^{N-*}`: `(D^{N-*})_r = D_{N-r}`, with Ranicki's differential
`δ_r = (-1)^r d^*_{N-r+1}`. -/
@[simps, reducible]
def dualComplex (D : ChainComplex V ℤ) : ChainComplex V ℤ where
  X r := D.X (N - r)
  d r r' := r.negOnePow • J.star (D.d (N - r') (N - r))
  shape r r' hr := by
    rw [D.shape, J.star_zero, smul_zero]
    simp only [ComplexShape.down_Rel] at hr ⊢
    omega
  d_comp_d' r r' r'' _ _ := by
    rw [Linear.units_smul_comp, Linear.comp_units_smul, ← J.star_comp, D.d_comp_d, J.star_zero,
      smul_zero, smul_zero]

/-- The dual chain map `f^{N-*}`, `(f^{N-*})_r = f^*_{N-r}` (no sign). -/
@[simps]
def dualHom {D D' : ChainComplex V ℤ} (f : D ⟶ D') : dualComplex J N D' ⟶ dualComplex J N D where
  f r := J.star (f.f (N - r))
  comm' r r' _ := by
    simp only [Linear.comp_units_smul, Linear.units_smul_comp, ← J.star_comp,
      Hom.comm]

@[simp]
lemma dualHom_comp {D D' D'' : ChainComplex V ℤ} (f : D ⟶ D') (g : D' ⟶ D'') :
    dualHom J N (f ≫ g) = dualHom J N g ≫ dualHom J N f := by
  ext r; simp [J.star_comp]

@[simp]
lemma dualHom_id (D : ChainComplex V ℤ) : dualHom J N (𝟙 D) = 𝟙 _ := by
  ext r; simp

/-- The dual homotopy `K_r = (-1)^{r+1} T^*_{N-r-1}` (l. 699): if `f - g = dT + Td` then
`f^{N-*} - g^{N-*} = δK + Kδ`. -/
@[simps]
def dualHomotopy {D D' : ChainComplex V ℤ} {f g : D ⟶ D'} (T : Homotopy f g) :
    Homotopy (dualHom J N f) (dualHom J N g) where
  hom r r' := (r + 1).negOnePow • J.star (T.hom (N - r') (N - r))
  zero r r' hr := by
    rw [T.zero, J.star_zero, smul_zero]
    simp only [ComplexShape.down_Rel] at hr ⊢
    omega
  comm r := by
    have hT := T.comm (N - r)
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel (N - r) (N - (r + 1)) by simp; omega),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (N - (r - 1)) (N - r) by simp; omega)] at hT
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp)]
    simp only [dualHom_f, hT, J.star_add, Linear.units_smul_comp,
      Linear.comp_units_smul, ← J.star_comp, smul_smul, sub_add_cancel, Int.units_mul_self,
      one_smul]
    abel

/-- §8, l. 700–702: with `K` the dual of `T : ba ≃ 1` and `U : aφa^* ≃ φ` (8.6), the map
`V = -aφK + Ub^*` satisfies `dV + Vδ = aφ - φb^*`. -/
def adjointHomotopy {D : ChainComplex V ℤ} {a b : D ⟶ D} {φ : dualComplex J N D ⟶ D}
    (T : Homotopy (a ≫ b) (𝟙 D)) (U : Homotopy (dualHom J N a ≫ φ ≫ a) φ) :
    Homotopy (φ ≫ a) (dualHom J N b ≫ φ) :=
  (Homotopy.ofEq (by simp)).trans <| ((dualHomotopy J N T).compRight (φ ≫ a)).symm.trans <|
    (Homotopy.ofEq (by simp)).trans (U.compLeft (dualHom J N b))

lemma adjointHomotopy_hom {D : ChainComplex V ℤ} {a b : D ⟶ D} {φ : dualComplex J N D ⟶ D}
    (T : Homotopy (a ≫ b) (𝟙 D)) (U : Homotopy (dualHom J N a ≫ φ ≫ a) φ) (r r' : ℤ) :
    (adjointHomotopy J N T U).hom r r' =
      -((dualHomotopy J N T).hom r r' ≫ φ.f r' ≫ a.f r') + (dualHom J N b).f r ≫ U.hom r r' := by
  simp [adjointHomotopy, Homotopy.ofEq, Homotopy.trans, Homotopy.symm, Homotopy.compRight,
    Homotopy.compLeft]

variable {X : ℤ → V} {D : ChainComplex V ℤ} (R : NearPart X D)

/-- The near part `(π^*, σ^*)` of the shifted dual complex. -/
def dualNearPart : NearPart (fun r ↦ X (N - r)) (dualComplex J N D) :=
  fun r ↦ starRetract J (R (N - r))

@[simp]
lemma dualNearPart_i (r : ℤ) : (dualNearPart J N R r).i = J.star (R (N - r)).r := rfl

@[simp]
lemma dualNearPart_r (r : ℤ) : (dualNearPart J N R r).r = J.star (R (N - r)).i := rfl

/-- The dual near part of a far-closed near part is near-closed: `π^*` is a chain map. -/
theorem nearClosed_dual (h : FarClosed R) : NearClosed (dualNearPart J N R) := by
  intro r r'
  simp only [dualNearPart, far_starRetract, starRetract_i, Linear.units_smul_comp,
    Linear.comp_units_smul, ← J.star_comp, assoc]
  rw [h (N - r') (N - r), J.star_zero, smul_zero]

theorem farClosed_dual (h : NearClosed R) : FarClosed (dualNearPart J N R) := by
  intro r r'
  simp only [dualNearPart, far_starRetract, starRetract_r, Linear.units_smul_comp,
    Linear.comp_units_smul, ← J.star_comp, assoc]
  rw [h (N - r') (N - r), J.star_zero, smul_zero]

/-- `δ̂ = (d̂)^{N-*}`: the compressed dual differential is the dual of the compressed one. -/
theorem hatD_dual (r r' : ℤ) :
    hatD (dualNearPart J N R) r r' = r.negOnePow • J.star (hatD R (N - r') (N - r)) := by
  simp only [hatD, dualNearPart, ← compress_star]
  simp [compress, Linear.units_smul_comp, Linear.comp_units_smul]

/-- Compressing the dual complex gives the dual of the compressed complex. -/
theorem compressed_dual (h : FarClosed R) :
    compressed (dualNearPart J N R) (.inr (nearClosed_dual J N R h)) =
      dualComplex J N (compressed R (.inl h)) :=
  HomologicalComplex.ext rfl fun r r' _ ↦
    (Category.comp_id _).trans ((hatD_dual J N R r r').trans (Category.id_comp _).symm)

/-- `e^∨_r = (-1)^{r+1} e^*_{N-r+1}`: the chain defect `e^∨ = δ̂σ^* - σ^*δ` of `σ^*` is the
signed dual of the chain defect `e = dσ - σd̂` of `σ`. -/
theorem retractionDefect_dual (r r' : ℤ) :
    retractionDefect (dualNearPart J N R) r r' =
      (r + 1).negOnePow • J.star (sectionDefect R (N - r') (N - r)) := by
  rw [retractionDefect, hatD_dual, sectionDefect, J.star_sub, Int.negOnePow_succ, Units.neg_smul,
    smul_sub]
  simp only [dualNearPart_r, Linear.comp_units_smul, Linear.units_smul_comp,
    ← J.star_comp]
  abel

theorem sectionDefect_dual (r r' : ℤ) :
    sectionDefect (dualNearPart J N R) r r' =
      (r + 1).negOnePow • J.star (retractionDefect R (N - r') (N - r)) := by
  rw [sectionDefect, hatD_dual, retractionDefect, J.star_sub, Int.negOnePow_succ, Units.neg_smul,
    smul_sub]
  simp only [dualNearPart_i, Linear.comp_units_smul, Linear.units_smul_comp,
    ← J.star_comp]
  abel

/-- `A^*`: compressing the dual of a chain map is dualizing its compression. -/
theorem compress_dualHom {X' : ℤ → V} {D' : ChainComplex V ℤ} (R' : NearPart X' D') (f : D ⟶ D')
    (r : ℤ) :
    compress (dualNearPart J N R' r) (dualNearPart J N R r) ((dualHom J N f).f r) =
      J.star (compress (R (N - r)) (R' (N - r)) (f.f (N - r))) :=
  compress_star J _ _ _

/-- The adjoint formula of Proposition 9.2 with the paper's duality: if `aφ - φb^* = dV + Vδ`
(`a = a_g`, `b = a_{g⁻¹}`), then
`A_gφ̂ - φ̂A_{g⁻¹}^* - d̂V̂ - V̂δ̂ = -π a P φ π^* + π φ P^* b^* π^*`,
with `φ̂ = πφπ^*` and `V̂ = πVπ^*`. -/
theorem adjoint_formula (h : FarClosed R) {a b : D ⟶ D} {φ : dualComplex J N D ⟶ D}
    (W : Homotopy (φ ≫ a) (dualHom J N b ≫ φ)) (r : ℤ) :
    compress (dualNearPart J N R r) (R r) (φ.f r) ≫ compress (R r) (R r) (a.f r) -
        J.star (compress (R (N - r)) (R (N - r)) (b.f (N - r))) ≫
          compress (dualNearPart J N R r) (R r) (φ.f r) -
        hatDH (dualNearPart J N R) R W.hom r =
      -(J.star (R (N - r)).r ≫ φ.f r ≫ far (R r) ≫ a.f r ≫ (R r).r) +
        J.star (R (N - r)).r ≫ J.star (b.f (N - r)) ≫ J.star (far (R (N - r))) ≫ φ.f r ≫
          (R r).r := by
  rw [← compress_dualHom J N R R b r, adjoint_defect R (dualNearPart J N R) h
    (nearClosed_dual J N R h) W r]
  simp [dualNearPart]

/-- `φ̂ = πφπ^* : C^{N-*} ⟶ C` is an exact chain map (l. 769). -/
@[simps]
def hatPhi (h : FarClosed R) (φ : dualComplex J N D ⟶ D) :
    dualComplex J N (compressed R (.inl h)) ⟶ compressed R (.inl h) where
  f r := compress (dualNearPart J N R r) (R r) (φ.f r)
  comm' r r' _ := by
    have := (compressHom R (dualNearPart J N R) (nearClosed_dual J N R h) h φ).comm r r'
    rw [compressHom_f, compressHom_f] at this
    exact this.trans (by rw [compressed_d, hatD_dual]; rfl)

/-- Ranicki's transposition `(Tφ)_r = (-1)^{r(N-r)} φ_{N-r}^*` of a family
`φ_r : Y_{N-r} ⟶ Y_r`; `φ` is strictly symmetric when `Tφ = φ`. -/
def transposeFamily (Y : ℤ → V) (φ : ∀ r, Y (N - r) ⟶ Y r) (r : ℤ) : Y (N - r) ⟶ Y r :=
  (r * (N - r)).negOnePow • (J.star (φ (N - r)) ≫ eqToHom (congrArg Y (sub_sub_cancel N r)))

lemma retract_r_eqToHom {ι : Type*} {c : ComplexShape ι} {X : ι → V}
    {D : HomologicalComplex V c} (R : NearPart X D) {k k' : ι} (h : k = k') :
    (R k).r ≫ eqToHom (congrArg X h) = eqToHom (congrArg D.X h) ≫ (R k').r := by
  subst h; simp

/-- l. 769: `φ̂ = πφπ^*` is strictly symmetric when `φ` is. -/
theorem compress_symmetric (φ : ∀ r, D.X (N - r) ⟶ D.X r)
    (hφ : ∀ r, φ r = transposeFamily J N D.X φ r) (r : ℤ) :
    compress (dualNearPart J N R r) (R r) (φ r) =
      transposeFamily J N X (fun s ↦ compress (dualNearPart J N R s) (R s) (φ s)) r := by
  rw [transposeFamily, hφ r, transposeFamily]
  simp only [compress, dualNearPart_i, J.star_comp, J.star_star, assoc, Linear.comp_units_smul,
    Linear.units_smul_comp]
  rw [retract_r_eqToHom R (sub_sub_cancel N r)]

end Duality

section Controlled

open ControlledObject

variable (X : Type*) [PseudoMetricSpace X]

/-- Transpose on the scalar controlled category. -/
def controlledInvolution : StrictInvolution (ControlledObject X) where
  star := controlledTranspose
  star_comp := controlledTranspose_comp
  star_id := controlledTranspose_id
  star_add := controlledTranspose_add
  star_star := controlledTranspose_transpose

/-- Transpose on the tail (eventual-equality) quotient. -/
def tailInvolution : StrictInvolution (TailCategory X) where
  star := tailTranspose
  star_comp := tailTranspose_comp
  star_id := tailTranspose_id
  star_add := tailTranspose_add
  star_star := tailTranspose_transpose

end Controlled

end

end HSFormal.Compression

end

end _Consolidated_015

-- Source: HSFormal.GraphCorner
section _Consolidated_016

@[expose] public section

/-!
# The support-correct graph corner (manuscript §5)

The homotopy-coherent algebra of manuscript §5, in a `ℚ`-linear category `𝒦` in which the
relations hold on the nose; in the application `𝒦` is a homotopy category of bounded complexes,
so equalities below are chain homotopies. The duality is an additive functor `𝔻 : 𝒦ᵒᵖ ⥤ 𝒦`,
`X ↦ X^∨`, `f ↦ f^* = dualMap 𝔻 f`, with Ranicki's transposition `Tφ = ε ∘ φ^*` for a bidual
map `ε : X^∨∨ ⟶ X`. Composition is diagrammatic: the paper's `A_g φ` is `φ ≫ (A g).asHom`.

A homotopy action of a finite group `G` (order `q`) on `X` by isometries of `φ : X^∨ ⟶ X`
(manuscript (5.1)) is `A : G →* End X` with `IsIsometryAction 𝔻 A φ`. On the graph object
`𝒞 = ⨁_{g ∈ G} X` we define `E = q⁻¹ Σ_g A_g ⊗ R_{g⁻¹}` (5.2), the graph form `Φ = φ ⊗ 1`, the
row `u` (`u_b = A_b`) and column `v` (`v_a = q⁻¹A_{a⁻¹}`), and prove

* (5.3) `E_ab = q⁻¹A_{a⁻¹b}`, `E² = E`, `EΦ = ΦE^*`; `E` commutes with the strict left action;
* (5.6) `uv = 1`, `vu = E`, `uE = u`, `Ev = v`, `v = Ej`, `u = qπ_1E`; (5.7) `uΦu^* = qφ`;
* Lemma 5.1 (algebraic content): in an idempotent-complete `𝒦` an idempotent `E` with
  `EΦ = ΦE^*` splits, and the corner form `φ_D = q⁻¹ rΦr^*` is Poincaré with inverse
  `b_D = q ι^*Φ⁻¹ι`, symmetric if `Φ` is, and independent of the splitting up to isometry;
* Lemma 5.2 / (5.8): for every splitting `D` of the graph idempotent, `w = uι` and `z = rv` are
  inverse and `w φ_D w^* = φ`.

`graphIdem` is defined for any family `A : G → End X`, and additive `ℚ`-linear functors carry it
to the graph idempotent of the image family (`map_graphIdem`); this transports the identities
from a homotopy category back to chain homotopies (`HSFormal.GraphCornerChain`).

In `𝒦` itself `E` is split by `(v, u)` (`graphRetract`); the content of Lemma 5.1 is the
splitting in the equivariant category, where `u, v` are unavailable, and Lemma 5.2 applies to
its image under any duality-preserving forgetful functor.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.GraphCorner

open CategoryTheory Category Limits Preadditive Opposite

noncomputable section

variable {𝒦 : Type*} [Category 𝒦]

section Duality

variable (𝔻 : 𝒦ᵒᵖ ⥤ 𝒦)

/-- The dual `f^* : Y^∨ ⟶ X^∨` of `f : X ⟶ Y`. -/
def dualMap {X Y : 𝒦} (f : X ⟶ Y) : 𝔻.obj (op Y) ⟶ 𝔻.obj (op X) := 𝔻.map f.op

@[reassoc (attr := simp)]
lemma dualMap_comp {X Y Z : 𝒦} (f : X ⟶ Y) (g : Y ⟶ Z) :
    dualMap 𝔻 (f ≫ g) = dualMap 𝔻 g ≫ dualMap 𝔻 f := by
  simp [dualMap]

@[simp]
lemma dualMap_id (X : 𝒦) : dualMap 𝔻 (𝟙 X) = 𝟙 _ := by simp [dualMap]

variable (ε : 𝔻.rightOp ⋙ 𝔻 ⟶ 𝟭 𝒦)

/-- Ranicki's transposition `Tφ = ε ∘ φ^*` of a form `φ : X^∨ ⟶ X`, for a bidual
identification `ε : X^∨∨ ⟶ X`; `φ` is symmetric when `Tφ = φ`. -/
def transpose {X : 𝒦} (φ : 𝔻.obj (op X) ⟶ X) : 𝔻.obj (op X) ⟶ X := dualMap 𝔻 φ ≫ ε.app X

variable {𝔻}

/-- `T(f Φ f^*) = f (TΦ) f^*`. -/
lemma transpose_conj {X Y : 𝒦} (φ : 𝔻.obj (op X) ⟶ X) (f : X ⟶ Y) :
    transpose 𝔻 ε (dualMap 𝔻 f ≫ φ ≫ f) = dualMap 𝔻 f ≫ transpose 𝔻 ε φ ≫ f := by
  have h : dualMap 𝔻 (dualMap 𝔻 f) ≫ ε.app Y = ε.app X ≫ f := ε.naturality f
  simp only [transpose, dualMap_comp, assoc, h]

variable (𝔻) [Preadditive 𝒦] [𝔻.Additive]

/-- `f ↦ f^*` as an additive map. -/
def dualMapHom (X Y : 𝒦) : (X ⟶ Y) →+ (𝔻.obj (op Y) ⟶ 𝔻.obj (op X)) :=
  AddMonoidHom.mk' (dualMap 𝔻) fun f g ↦ by simp [dualMap]

@[simp]
lemma dualMap_add {X Y : 𝒦} (f g : X ⟶ Y) : dualMap 𝔻 (f + g) = dualMap 𝔻 f + dualMap 𝔻 g :=
  map_add (dualMapHom 𝔻 X Y) f g

@[simp]
lemma dualMap_zero {X Y : 𝒦} : dualMap 𝔻 (0 : X ⟶ Y) = 0 := map_zero (dualMapHom 𝔻 X Y)

@[simp]
lemma dualMap_sum {X Y : 𝒦} {ι : Type*} (s : Finset ι) (f : ι → (X ⟶ Y)) :
    dualMap 𝔻 (∑ i ∈ s, f i) = ∑ i ∈ s, dualMap 𝔻 (f i) :=
  map_sum (dualMapHom 𝔻 X Y) f s

variable {𝔻}

lemma transpose_sum {X : 𝒦} {ι : Type*} (s : Finset ι) (φ : ι → (𝔻.obj (op X) ⟶ X)) :
    transpose 𝔻 ε (∑ i ∈ s, φ i) = ∑ i ∈ s, transpose 𝔻 ε (φ i) := by
  simp [transpose, sum_comp]

variable [Linear ℚ 𝒦]

@[simp]
lemma dualMap_smul {X Y : 𝒦} (c : ℚ) (f : X ⟶ Y) : dualMap 𝔻 (c • f) = c • dualMap 𝔻 f :=
  map_rat_smul (dualMapHom 𝔻 X Y) c f

@[simp]
lemma transpose_smul {X : 𝒦} (c : ℚ) (φ : 𝔻.obj (op X) ⟶ X) :
    transpose 𝔻 ε (c • φ) = c • transpose 𝔻 ε φ := by
  simp [transpose]

end Duality

section Action

variable {G : Type} [Group G] {X : 𝒦} (A : G →* End X)

/-- A homotopy action in diagrammatic order: `A_g A_h = A_{gh}` reads `(A h).asHom ≫ (A g).asHom = A (g * h)`. -/
lemma act_comp (g h : G) : (A g).asHom ≫ (A h).asHom = (A (h * g)).asHom := by
  rw [map_mul, End.mul_asHom]

lemma act_one : (A 1).asHom = 𝟙 X := by rw [map_one, End.one_asHom]

@[reassoc (attr := simp)]
lemma act_inv_comp (g : G) : (A g⁻¹).asHom ≫ (A g).asHom = 𝟙 X := by
  rw [act_comp, mul_inv_cancel, act_one]

@[reassoc (attr := simp)]
lemma act_comp_inv (g : G) : (A g).asHom ≫ (A g⁻¹).asHom = 𝟙 X := by
  rw [act_comp, inv_mul_cancel, act_one]

/-- Manuscript (5.1), isometry part: `A_g φ = φ A_{g⁻¹}^*`. -/
def IsIsometryAction (𝔻 : 𝒦ᵒᵖ ⥤ 𝒦) (A : G →* End X) (φ : 𝔻.obj (op X) ⟶ X) : Prop :=
  ∀ g, φ ≫ (A g).asHom = dualMap 𝔻 ((A g⁻¹).asHom) ≫ φ

end Action

/-- The group order `q = |G|` as a rational scalar. -/
abbrev order (G : Type) [Fintype G] : ℚ := Fintype.card G

lemma order_ne_zero {G : Type} [Fintype G] [Nonempty G] : order G ≠ 0 :=
  Nat.cast_ne_zero.mpr Fintype.card_ne_zero

section Graph

variable [Preadditive 𝒦] {G : Type} {X : 𝒦} [HasBiproduct fun _ : G ↦ X]

variable (G X) in
/-- The graph object `𝒞 = X ⊗ ℚ[G] = ⨁_{g ∈ G} X`, one sheet for each group element. -/
abbrev graph : 𝒦 := ⨁ fun _ : G ↦ X

@[reassoc]
lemma ι_π_graph [DecidableEq G] (a b : G) :
    biproduct.ι (fun _ : G ↦ X) b ≫ biproduct.π _ a = if b = a then 𝟙 X else 0 := by
  rw [biproduct.ι_π]
  split_ifs <;> simp

/-- The sheetwise endomorphism `f ⊗ 1`. -/
def sheetwise (f : X ⟶ X) : graph G X ⟶ graph G X := biproduct.map fun _ ↦ f

section GraphForm

variable (𝔻 : 𝒦ᵒᵖ ⥤ 𝒦) (φ : 𝔻.obj (op X) ⟶ X) [Fintype G]

/-- Manuscript (5.2): the graph form `Φ = φ ⊗ 1 : 𝒞^∨ ⟶ 𝒞`. -/
def graphForm : 𝔻.obj (op (graph G X)) ⟶ graph G X :=
  ∑ g, dualMap 𝔻 (biproduct.ι (fun _ : G ↦ X) g) ≫ φ ≫ biproduct.ι (fun _ : G ↦ X) g

@[reassoc (attr := simp)]
lemma graphForm_π (a : G) :
    graphForm 𝔻 φ ≫ biproduct.π (fun _ : G ↦ X) a =
      dualMap 𝔻 (biproduct.ι (fun _ : G ↦ X) a) ≫ φ := by
  classical
  simp only [graphForm, sum_comp, assoc, ι_π_graph, comp_ite, comp_id, comp_zero,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true]

variable [𝔻.Additive]

/-- The duals of the sheet projections and inclusions exhibit `𝒞^∨` as `⨁_g X^∨`. -/
lemma dual_graph_hom_ext {Z : 𝒦} {f f' : 𝔻.obj (op (graph G X)) ⟶ Z}
    (h : ∀ b, dualMap 𝔻 (biproduct.π (fun _ : G ↦ X) b) ≫ f =
      dualMap 𝔻 (biproduct.π (fun _ : G ↦ X) b) ≫ f') : f = f' := by
  have hid : ∑ b, dualMap 𝔻 (biproduct.ι (fun _ : G ↦ X) b) ≫
      dualMap 𝔻 (biproduct.π (fun _ : G ↦ X) b) = 𝟙 _ := by
    simp_rw [← dualMap_comp]
    rw [← dualMap_sum, biproduct.total, dualMap_id]
  rw [← id_comp f, ← id_comp f', ← hid]
  simp only [sum_comp, assoc, h]

omit [Fintype G] in
@[reassoc]
lemma dualMap_π_comp_dualMap_ι [DecidableEq G] (a b : G) :
    dualMap 𝔻 (biproduct.π (fun _ : G ↦ X) b) ≫ dualMap 𝔻 (biproduct.ι (fun _ : G ↦ X) a) =
      if a = b then 𝟙 _ else 0 := by
  rw [← dualMap_comp, ι_π_graph]
  split_ifs <;> simp

@[reassoc (attr := simp)]
lemma dualMap_π_graphForm (b : G) :
    dualMap 𝔻 (biproduct.π (fun _ : G ↦ X) b) ≫ graphForm 𝔻 φ =
      φ ≫ biproduct.ι (fun _ : G ↦ X) b := by
  classical
  simp only [graphForm, comp_sum, dualMap_π_comp_dualMap_ι_assoc, ite_comp, id_comp, zero_comp,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true]

/-- `Φ` is an isomorphism (Poincaré) when `φ` is. -/
instance [IsIso φ] : IsIso (graphForm (G := G) 𝔻 φ) := by
  classical
  refine ⟨∑ g, biproduct.π (fun _ : G ↦ X) g ≫ inv φ ≫ dualMap 𝔻 (biproduct.π _ g), ?_, ?_⟩
  · apply dual_graph_hom_ext 𝔻
    intro b
    simp only [dualMap_π_graphForm_assoc, comp_sum, ι_π_graph_assoc, ite_comp, id_comp, zero_comp,
      comp_ite, comp_zero, IsIso.hom_inv_id_assoc, Finset.sum_ite_eq, Finset.mem_univ, ite_true,
      comp_id]
  · ext a b
    simp only [sum_comp, assoc, graphForm_π, comp_sum, dualMap_π_comp_dualMap_ι_assoc, ite_comp,
      id_comp, zero_comp, comp_ite, comp_zero, IsIso.inv_hom_id, comp_id, ι_π_graph]
    simp [Finset.sum_ite_eq, eq_comm]

/-- `Φ = φ ⊗ 1` is symmetric when `φ` is. -/
theorem transpose_graphForm (ε : 𝔻.rightOp ⋙ 𝔻 ⟶ 𝟭 𝒦) :
    transpose 𝔻 ε (graphForm (G := G) 𝔻 φ) = graphForm 𝔻 (transpose 𝔻 ε φ) := by
  simp only [graphForm, transpose_sum, transpose_conj]

end GraphForm

variable [Group G]

/-- The right translation `R_g`, sending sheet `b` to sheet `b g`. -/
def rightTranslation (g : G) : graph G X ⟶ graph G X :=
  biproduct.desc fun b ↦ biproduct.ι (fun _ : G ↦ X) (b * g)

/-- The strict left action `L_g`, sending sheet `b` to sheet `g b`. -/
def leftTranslation (g : G) : graph G X ⟶ graph G X :=
  biproduct.desc fun b ↦ biproduct.ι (fun _ : G ↦ X) (g * b)

section Families

variable (A : G → End X)

/-- The graph row `u = q π_1 E`, with components `u_b = A_b`. -/
def graphRow : graph G X ⟶ X := biproduct.desc fun b ↦ (A b).asHom

omit [Group G] in
@[reassoc (attr := simp)]
lemma ι_graphRow (b : G) : biproduct.ι _ b ≫ graphRow A = (A b).asHom := by
  simp [graphRow]

variable [Fintype G] [Linear ℚ 𝒦]

/-- Manuscript (5.2): the graph idempotent `E = q⁻¹ Σ_g A_g ⊗ R_{g⁻¹}`. -/
def graphIdem : graph G X ⟶ graph G X :=
  (order G)⁻¹ • ∑ g, sheetwise ((A g).asHom) ≫ rightTranslation g⁻¹

/-- The graph column `v = E j`, with components `v_a = q⁻¹ A_{a⁻¹}`. -/
def graphCol : X ⟶ graph G X := (order G)⁻¹ • biproduct.lift fun a ↦ (A a⁻¹).asHom

@[reassoc (attr := simp)]
lemma graphCol_π (a : G) : graphCol A ≫ biproduct.π _ a = (order G)⁻¹ • (A a⁻¹).asHom := by
  simp [graphCol]

/-- Manuscript (5.3): the entry of `E` from sheet `b` to sheet `a` is `q⁻¹ A_{a⁻¹b}`. -/
theorem ι_graphIdem_π (a b : G) :
    biproduct.ι _ b ≫ graphIdem A ≫ biproduct.π _ a = (order G)⁻¹ • (A (a⁻¹ * b)).asHom := by
  classical
  simp only [graphIdem, sheetwise, rightTranslation, Linear.comp_smul, Linear.smul_comp,
    sum_comp, comp_sum, assoc, biproduct.ι_map_assoc, biproduct.ι_desc_assoc, ι_π_graph]
  rw [Finset.sum_eq_single (a⁻¹ * b)]
  · simp
  · intro g _ hg
    rw [ite_eq_right, comp_zero]
    rintro rfl
    exact hg (by simp [mul_assoc])
  · simp

section Map

variable {𝒦' : Type*} [Category 𝒦'] [Preadditive 𝒦'] [Linear ℚ 𝒦'] (F : 𝒦 ⥤ 𝒦') [F.Additive]
  [HasBiproduct fun _ : G ↦ F.obj X]

/-- The comparison `F(⨁_g X) ≅ ⨁_g F X` for an additive functor. -/
@[simps]
def graphMapIso : F.obj (graph G X) ≅ graph G (F.obj X) where
  hom := biproduct.lift fun g ↦ F.map (biproduct.π (fun _ : G ↦ X) g)
  inv := biproduct.desc fun g ↦ F.map (biproduct.ι (fun _ : G ↦ X) g)
  hom_inv_id := by
    rw [biproduct.lift_desc]
    simp_rw [← F.map_comp]
    rw [← F.map_sum, biproduct.total, F.map_id]
  inv_hom_id := by
    classical
    ext a b
    simp only [biproduct.ι_desc_assoc, assoc, biproduct.lift_π, ← F.map_comp, ι_π_graph, id_comp]
    split_ifs <;> simp

/-- An additive `ℚ`-linear functor carries the graph idempotent of `A` to that of `F ∘ A`. -/
theorem map_graphIdem [F.Linear ℚ] :
    F.map (graphIdem A) =
      (graphMapIso F).hom ≫ graphIdem (fun g ↦ End.of (F.map (A g).asHom)) ≫ (graphMapIso F).inv := by
  rw [← cancel_epi (graphMapIso F).inv, ← cancel_mono (graphMapIso F).hom]
  simp only [Iso.inv_hom_id_assoc, assoc, Iso.inv_hom_id, comp_id]
  ext b a
  simp only [graphMapIso_inv, graphMapIso_hom, biproduct.ι_desc_assoc, assoc, biproduct.lift_π,
    ← F.map_comp, ι_graphIdem_π, F.map_smul]

end Map

end Families

variable (A : G →* End X) [Fintype G] [Linear ℚ 𝒦]

/-- Manuscript (5.6): `vu = E`. -/
@[reassoc]
theorem graphRow_comp_graphCol : graphRow A ≫ graphCol A = graphIdem A := by
  ext b a
  rw [ι_graphIdem_π, assoc, ι_graphRow_assoc, graphCol_π, Linear.comp_smul, act_comp]

/-- Manuscript (5.6): `uv = 1`. -/
@[reassoc (attr := simp)]
theorem graphCol_comp_graphRow : graphCol A ≫ graphRow A = 𝟙 X := by
  rw [graphCol, graphRow, Linear.smul_comp, biproduct.lift_desc]
  simp only [act_inv_comp, Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℚ,
    smul_smul]
  rw [inv_mul_cancel₀ order_ne_zero, one_smul]

/-- Manuscript (5.3): `E² = E`. -/
@[reassoc (attr := simp)]
theorem graphIdem_comp_graphIdem : graphIdem A ≫ graphIdem A = graphIdem A := by
  rw [← graphRow_comp_graphCol, assoc, graphCol_comp_graphRow_assoc]

/-- Manuscript (5.6): `uE = u`. -/
@[reassoc (attr := simp)]
theorem graphIdem_comp_graphRow : graphIdem A ≫ graphRow A = graphRow A := by
  rw [← graphRow_comp_graphCol, assoc, graphCol_comp_graphRow, comp_id]

/-- Manuscript (5.6): `Ev = v`. -/
@[reassoc (attr := simp)]
theorem graphCol_comp_graphIdem : graphCol A ≫ graphIdem A = graphCol A := by
  rw [← graphRow_comp_graphCol, graphCol_comp_graphRow_assoc]

/-- `v = E j` with `j` the inclusion of the identity sheet. -/
theorem ι_one_comp_graphIdem : biproduct.ι _ 1 ≫ graphIdem A = graphCol A := by
  rw [← graphRow_comp_graphCol, ι_graphRow_assoc, act_one, id_comp]

/-- `u = q π_1 E` with `π_1` the projection to the identity sheet. -/
theorem order_smul_graphIdem_comp_π_one :
    order G • (graphIdem A ≫ biproduct.π _ 1) = graphRow A := by
  rw [← graphRow_comp_graphCol, assoc, graphCol_π, inv_one, act_one, Linear.comp_smul, comp_id,
    smul_smul, mul_inv_cancel₀ order_ne_zero, one_smul]

/-- The tautological splitting `X → 𝒞 → X` of `E` by the graph column and row. -/
@[simps]
def graphRetract : Retract X (graph G X) where
  i := graphCol A
  r := graphRow A

omit [Fintype G] [Linear ℚ 𝒦] in
/-- The left action is strict and the graph row intertwines it with `A`. -/
@[reassoc]
theorem leftTranslation_comp_graphRow (g : G) :
    leftTranslation g ≫ graphRow A = graphRow A ≫ (A g).asHom := by
  ext b
  simp only [leftTranslation, biproduct.ι_desc_assoc, ι_graphRow, ι_graphRow_assoc, act_comp]

@[reassoc]
theorem graphCol_comp_leftTranslation (g : G) :
    graphCol A ≫ leftTranslation g = (A g).asHom ≫ graphCol A := by
  classical
  ext a
  simp only [graphCol, leftTranslation, Linear.smul_comp, assoc, Linear.comp_smul,
    biproduct.lift_desc_assoc, sum_comp, biproduct.lift_π, ι_π_graph]
  rw [Finset.sum_eq_single (g⁻¹ * a), ite_eq_left (by simp), comp_id, act_comp]
  · simp
  · intro b _ hb
    rw [ite_eq_right, comp_zero]
    rintro rfl
    exact hb (by simp)
  · simp

/-- `E` commutes with the strict left action, so it is an equivariant idempotent. -/
theorem leftTranslation_comp_graphIdem (g : G) :
    leftTranslation g ≫ graphIdem A = graphIdem A ≫ leftTranslation g := by
  rw [← graphRow_comp_graphCol, leftTranslation_comp_graphRow_assoc, assoc,
    graphCol_comp_leftTranslation]

section Isometry

variable {𝔻 : 𝒦ᵒᵖ ⥤ 𝒦} {φ : 𝔻.obj (op X) ⟶ X} (hφ : IsIsometryAction 𝔻 A φ)
include hφ

/-- `uΦ = q φ v^*`. -/
theorem graphForm_comp_graphRow [𝔻.Additive] :
    graphForm 𝔻 φ ≫ graphRow A = order G • (dualMap 𝔻 (graphCol A) ≫ φ) := by
  apply dual_graph_hom_ext 𝔻
  intro b
  rw [dualMap_π_graphForm_assoc, ι_graphRow, Linear.comp_smul, ← dualMap_comp_assoc, graphCol_π,
    dualMap_smul, Linear.smul_comp, smul_smul, mul_inv_cancel₀ order_ne_zero, one_smul, hφ]

/-- `Φ u^* = q v φ`. -/
theorem dualMap_graphRow_comp_graphForm :
    dualMap 𝔻 (graphRow A) ≫ graphForm 𝔻 φ = order G • (φ ≫ graphCol A) := by
  ext a
  rw [assoc, graphForm_π, ← dualMap_comp_assoc, ι_graphRow, Linear.smul_comp, assoc, graphCol_π,
    Linear.comp_smul, smul_smul, mul_inv_cancel₀ order_ne_zero, one_smul, hφ, inv_inv]

/-- Manuscript (5.3): `EΦ = ΦE^*`. -/
theorem graphForm_comp_graphIdem [𝔻.Additive] :
    graphForm 𝔻 φ ≫ graphIdem A = dualMap 𝔻 (graphIdem A) ≫ graphForm 𝔻 φ := by
  rw [← graphRow_comp_graphCol, dualMap_comp, assoc, dualMap_graphRow_comp_graphForm A hφ,
    ← assoc, graphForm_comp_graphRow A hφ, Linear.smul_comp, Linear.comp_smul, assoc]

/-- Manuscript (5.7): `uΦu^* = Σ_b A_b φ A_b^* = q φ`. -/
theorem graphRow_isometry :
    dualMap 𝔻 (graphRow A) ≫ graphForm 𝔻 φ ≫ graphRow A = order G • φ := by
  rw [← assoc, dualMap_graphRow_comp_graphForm A hφ, Linear.smul_comp, assoc,
    graphCol_comp_graphRow, comp_id]

end Isometry

end Graph

/-- Two splittings of the same idempotent have isomorphic objects, via `r₂ ι₁`. -/
@[reassoc]
theorem retract_comp_retract {C D D' : 𝒦} (R : Retract D C) (R' : Retract D' C)
    (h : R.r ≫ R.i = R'.r ≫ R'.i) : (R.i ≫ R'.r) ≫ (R'.i ≫ R.r) = 𝟙 D := by
  rw [assoc, ← assoc R'.r, ← h, assoc, R.retract_assoc, R.retract]

section Corner

variable [Preadditive 𝒦] [Linear ℚ 𝒦] (𝔻 : 𝒦ᵒᵖ ⥤ 𝒦) (q : ℚ) {C D : 𝒦}
  (Φ : 𝔻.obj (op C) ⟶ C) (R : Retract D C)

/-- Manuscript (5.5): the normalized corner form `φ_D = q⁻¹ rΦr^*`. -/
def cornerForm : 𝔻.obj (op D) ⟶ D := q⁻¹ • (dualMap 𝔻 R.r ≫ Φ ≫ R.r)

/-- Manuscript (5.5): the inverse duality `b_D = q ι^*Φ⁻¹ι`. -/
def cornerInv [IsIso Φ] : D ⟶ 𝔻.obj (op D) := q • (R.i ≫ inv Φ ≫ dualMap 𝔻 R.i)

variable {𝔻 q Φ R}

section Poincare

variable [IsIso Φ] (hq : q ≠ 0) (hΦ : Φ ≫ (R.r ≫ R.i) = dualMap 𝔻 (R.r ≫ R.i) ≫ Φ)
include hq hΦ

/-- Lemma 5.1: `φ_D b_D = 1`. -/
@[reassoc]
theorem cornerInv_comp_cornerForm : cornerInv 𝔻 q Φ R ≫ cornerForm 𝔻 q Φ R = 𝟙 D := by
  have h : dualMap 𝔻 R.i ≫ dualMap 𝔻 R.r ≫ Φ ≫ R.r = Φ ≫ R.r := by
    rw [← dualMap_comp_assoc, ← reassoc_of% hΦ, R.retract, comp_id]
  simp only [cornerInv, cornerForm, Linear.smul_comp, Linear.comp_smul, smul_smul,
    inv_mul_cancel₀ hq, one_smul, assoc, h, IsIso.inv_hom_id_assoc, R.retract]

/-- Lemma 5.1: `b_D φ_D = 1`. -/
@[reassoc]
theorem cornerForm_comp_cornerInv : cornerForm 𝔻 q Φ R ≫ cornerInv 𝔻 q Φ R = 𝟙 _ := by
  have h : Φ ≫ R.r ≫ R.i ≫ inv Φ = dualMap 𝔻 (R.r ≫ R.i) := by
    rw [reassoc_of% hΦ, IsIso.hom_inv_id, comp_id]
  simp only [cornerInv, cornerForm, Linear.smul_comp, Linear.comp_smul, smul_smul,
    mul_inv_cancel₀ hq, one_smul, assoc, reassoc_of% h, ← dualMap_comp, R.retract_assoc,
    R.retract, dualMap_id]

/-- Lemma 5.1: the normalized corner is Poincaré. -/
theorem isIso_cornerForm : IsIso (cornerForm 𝔻 q Φ R) :=
  ⟨cornerInv 𝔻 q Φ R, cornerForm_comp_cornerInv hq hΦ, cornerInv_comp_cornerForm hq hΦ⟩

end Poincare

/-- Lemma 5.1, independence of the splitting: `r₂ι₁` is an isometry of normalized corners. -/
theorem cornerForm_isometry {D' : 𝒦} (R' : Retract D' C) (h : R.r ≫ R.i = R'.r ≫ R'.i)
    (hΦ : Φ ≫ (R'.r ≫ R'.i) = dualMap 𝔻 (R'.r ≫ R'.i) ≫ Φ) :
    dualMap 𝔻 (R.i ≫ R'.r) ≫ cornerForm 𝔻 q Φ R ≫ (R.i ≫ R'.r) = cornerForm 𝔻 q Φ R' := by
  have hr : R.r ≫ R.i ≫ R'.r = R'.r := by
    rw [← assoc, h, assoc, R'.retract, comp_id]
  have hd : dualMap 𝔻 R'.r ≫ dualMap 𝔻 R.i ≫ dualMap 𝔻 R.r ≫ Φ =
      dualMap 𝔻 R'.r ≫ Φ ≫ R.r ≫ R.i := by
    rw [← dualMap_comp_assoc 𝔻 R.r R.i, h, ← hΦ]
  simp only [cornerForm, Linear.smul_comp, Linear.comp_smul, assoc, dualMap_comp]
  rw [reassoc_of% hd, hr, hr]

variable [𝔻.Additive] (ε : 𝔻.rightOp ⋙ 𝔻 ⟶ 𝟭 𝒦)

/-- Conjugation by `r` commutes with transposition, so `φ_D` is symmetric when `Φ` is. -/
theorem transpose_cornerForm :
    transpose 𝔻 ε (cornerForm 𝔻 q Φ R) = cornerForm 𝔻 q (transpose 𝔻 ε Φ) R := by
  rw [cornerForm, transpose_smul, transpose_conj, cornerForm]

/-- Manuscript Lemma 5.1 (algebraic content). In an idempotent-complete `ℚ`-linear category with
duality (in the application `K^b(Kar 𝒬)`, idempotent complete by [BS01, Thm 2.8]), an idempotent
`E` with `EΦ = ΦE^*` on a Poincaré object `(C, Φ)` splits as `D → C → D`; the normalized corner
`(D, q⁻¹ rΦr^*)` is Poincaré with inverse `q ι^*Φ⁻¹ι`, and symmetric when `Φ` is. -/
theorem lemma_5_1 [IsIdempotentComplete 𝒦] {E : C ⟶ C} (hE : E ≫ E = E)
    (Φ : 𝔻.obj (op C) ⟶ C) [IsIso Φ] (hΦ : Φ ≫ E = dualMap 𝔻 E ≫ Φ) (hq : q ≠ 0) :
    ∃ (D : 𝒦) (R : Retract D C), R.r ≫ R.i = E ∧
      cornerInv 𝔻 q Φ R ≫ cornerForm 𝔻 q Φ R = 𝟙 D ∧
      cornerForm 𝔻 q Φ R ≫ cornerInv 𝔻 q Φ R = 𝟙 _ ∧
      (transpose 𝔻 ε Φ = Φ → transpose 𝔻 ε (cornerForm 𝔻 q Φ R) = cornerForm 𝔻 q Φ R) := by
  obtain ⟨D, i, r, hir, hri⟩ := IsIdempotentComplete.idempotents_split C E hE
  let R : Retract D C := ⟨i, r, hir⟩
  have hΦ' : Φ ≫ (R.r ≫ R.i) = dualMap 𝔻 (R.r ≫ R.i) ≫ Φ := hri ▸ hΦ
  exact ⟨D, R, hri, cornerInv_comp_cornerForm hq hΦ', cornerForm_comp_cornerInv hq hΦ',
    fun hsym ↦ by rw [transpose_cornerForm, hsym]⟩

end Corner

section Normalization

variable [Preadditive 𝒦] [Linear ℚ 𝒦] {G : Type} [Group G] [Fintype G] {X : 𝒦}
  [HasBiproduct fun _ : G ↦ X] (A : G →* End X) {D : 𝒦} (R : Retract D (graph G X))

/-- Manuscript Lemma 5.2: `w = uι : D ⟶ X`. -/
def cornerToSheet : D ⟶ X := R.i ≫ graphRow A

/-- Manuscript Lemma 5.2: `z = rv : X ⟶ D`. -/
def sheetToCorner : X ⟶ D := graphCol A ≫ R.r

variable {A R} (hR : R.r ≫ R.i = graphIdem A)
include hR

/-- `wz = uEv = 1`. -/
@[reassoc]
theorem sheetToCorner_comp_cornerToSheet : sheetToCorner A R ≫ cornerToSheet A R = 𝟙 X := by
  rw [sheetToCorner, cornerToSheet, assoc, reassoc_of% hR, graphCol_comp_graphIdem_assoc,
    graphCol_comp_graphRow]

/-- `zw = rEι = 1`. -/
@[reassoc]
theorem cornerToSheet_comp_sheetToCorner : cornerToSheet A R ≫ sheetToCorner A R = 𝟙 D := by
  rw [sheetToCorner, cornerToSheet, assoc, graphRow_comp_graphCol_assoc, ← hR, assoc,
    R.retract_assoc, R.retract]

/-- Any splitting of the graph idempotent is isomorphic to the sheet `X`. -/
@[simps]
def cornerIso : D ≅ X where
  hom := cornerToSheet A R
  inv := sheetToCorner A R
  hom_inv_id := cornerToSheet_comp_sheetToCorner hR
  inv_hom_id := sheetToCorner_comp_cornerToSheet hR

/-- Crux review C1: `w` intertwines the strict action `r L_g ι` on the corner with `A_g`. -/
theorem cornerToSheet_equivariant (g : G) :
    (R.i ≫ leftTranslation g ≫ R.r) ≫ cornerToSheet A R = cornerToSheet A R ≫ (A g).asHom := by
  rw [cornerToSheet, assoc, assoc, reassoc_of% hR, graphIdem_comp_graphRow,
    leftTranslation_comp_graphRow, assoc]

/-- Manuscript Lemma 5.2 and (5.8): for any splitting `D` of the graph idempotent, the
normalized corner `(D, q⁻¹ rΦr^*)` with `q = |G|` is isometric to `(X, φ)` via `w = uι`:
`w φ_D w^* = q⁻¹ uEΦE^*u^* = q⁻¹ uΦu^* = φ`. -/
theorem lemma_5_2 {𝔻 : 𝒦ᵒᵖ ⥤ 𝒦} {φ : 𝔻.obj (op X) ⟶ X}
    (hφ : IsIsometryAction 𝔻 A φ) :
    dualMap 𝔻 (cornerToSheet A R) ≫ cornerForm 𝔻 (order G) (graphForm 𝔻 φ) R ≫
      cornerToSheet A R = φ := by
  have hu : R.r ≫ R.i ≫ graphRow A = graphRow A := by
    rw [reassoc_of% hR, graphIdem_comp_graphRow]
  have hu' : dualMap 𝔻 (graphRow A) ≫ dualMap 𝔻 R.i ≫ dualMap 𝔻 R.r =
      dualMap 𝔻 (graphRow A) := by
    rw [← dualMap_comp, ← dualMap_comp, assoc, hu]
  simp only [cornerToSheet, cornerForm, dualMap_comp, Linear.smul_comp, Linear.comp_smul, assoc,
    hu, reassoc_of% hu', graphRow_isometry A hφ, smul_smul, inv_mul_cancel₀ order_ne_zero,
    one_smul]

omit hR in
/-- The tautological splitting realizes the normalized corner exactly: `q⁻¹ uΦu^* = φ`. -/
theorem cornerForm_graphRetract {𝔻 : 𝒦ᵒᵖ ⥤ 𝒦} {φ : 𝔻.obj (op X) ⟶ X}
    (hφ : IsIsometryAction 𝔻 A φ) :
    cornerForm 𝔻 (order G) (graphForm 𝔻 φ) (graphRetract A) = φ := by
  rw [cornerForm, graphRetract_r, graphRow_isometry A hφ, smul_smul,
    inv_mul_cancel₀ order_ne_zero, one_smul]

end Normalization

end

end HSFormal.GraphCorner

end

end _Consolidated_016

-- Source: HSFormal.GraphCornerChain
section _Consolidated_017

@[expose] public section

/-!
# The graph corner for chain complexes up to homotopy

Instantiates the abstract interface of `HSFormal.GraphCorner` with the paper's data: `𝒦` is the
homotopy category of `ℤ`-graded chain complexes over a preadditive category with a strict
involution, the duality is Ranicki's `C ↦ C^{N-*}` of `HSFormal.Compression`, and the bidual
map is `ε_r = (-1)^{r(N-r)}` (manuscript §5). The abstract transposition then coincides with
`transposeFamily`. A homotopy action by homotopy isometries with *specified* homotopies (the
hypotheses (5.1)) yields the data `A : G →* End C` and `IsIsometryAction` used by
`GraphCorner.lemma_5_2`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.GraphCorner

open CategoryTheory Category Limits Preadditive Opposite HomologicalComplex HSFormal.Compression

noncomputable section

variable {V : Type*} [Category V] [Preadditive V] (J : StrictInvolution V) (N : ℤ)

/-- The homotopy category `K(V)` of `ℤ`-graded chain complexes. -/
abbrev ChainHomotopyCategory (V : Type*) [Category V] [Preadditive V] :=
  HomotopyCategory V (ComplexShape.down ℤ)

/-- Ranicki's duality `C ↦ C^{N-*}` as a functor on chain complexes. -/
@[simps, reducible]
def chainDual : (ChainComplex V ℤ)ᵒᵖ ⥤ ChainComplex V ℤ where
  obj D := dualComplex J N D.unop
  map f := dualHom J N f.unop

instance : (chainDual J N).Additive where
  map_add := by
    intros
    ext
    simp [J.star_add]

/-- The duality on `K(V)`: homotopic maps have homotopic duals. -/
def homotopyDualAux : ChainHomotopyCategory V ⥤ (ChainHomotopyCategory V)ᵒᵖ :=
  CategoryTheory.Quotient.lift _
    ((chainDual J N).rightOp ⋙ (HomotopyCategory.quotient V (ComplexShape.down ℤ)).op)
    fun _ _ _ _ ⟨h⟩ ↦ Quiver.Hom.unop_inj
      (HomotopyCategory.eq_of_homotopy _ _ (dualHomotopy J N h))

instance : (homotopyDualAux J N).Additive := by
  have : (HomotopyCategory.quotient V (ComplexShape.down ℤ) ⋙ homotopyDualAux J N).Additive :=
    inferInstanceAs ((chainDual J N).rightOp ⋙
      (HomotopyCategory.quotient V (ComplexShape.down ℤ)).op).Additive
  exact Functor.additive_of_full_essSurj_comp (HomotopyCategory.quotient V _) _

/-- Ranicki's duality on the homotopy category. -/
def homotopyDual : (ChainHomotopyCategory V)ᵒᵖ ⥤ ChainHomotopyCategory V :=
  (homotopyDualAux J N).leftOp

instance : (homotopyDual J N).Additive := by
  dsimp [homotopyDual]
  infer_instance

@[simp]
lemma dualMap_homotopyDual_quotient_map {C D : ChainComplex V ℤ} (f : C ⟶ D) :
    dualMap (homotopyDual J N) ((HomotopyCategory.quotient V _).map f) =
      (HomotopyCategory.quotient V _).map (dualHom J N f) := rfl

lemma eqToHom_comp_d (D : ChainComplex V ℤ) {a b a' b' : ℤ} (ha : a = a') (hb : b = b') :
    eqToHom (congrArg D.X ha) ≫ D.d a' b' = D.d a b ≫ eqToHom (congrArg D.X hb) := by
  subst ha hb
  simp

lemma f_comp_eqToHom {D D' : ChainComplex V ℤ} (f : D ⟶ D') {a a' : ℤ} (h : a = a') :
    f.f a ≫ eqToHom (congrArg D'.X h) = eqToHom (congrArg D.X h) ≫ f.f a' := by
  subst h
  simp

/-- The canonical bidual chain isomorphism, multiplication by `ε_r = (-1)^{r(N-r)}`. -/
@[simps]
def bidual (D : ChainComplex V ℤ) : dualComplex J N (dualComplex J N D) ⟶ D where
  f r := (r * (N - r)).negOnePow • eqToHom (congrArg D.X (sub_sub_cancel N r))
  comm' r r' h := by
    simp only [ComplexShape.down_Rel] at h
    subst h
    simp only [J.star_units_smul, J.star_star, Linear.units_smul_comp,
      Linear.comp_units_smul, smul_smul]
    rw [eqToHom_comp_d D (sub_sub_cancel N (r' + 1)) (sub_sub_cancel N r')]
    congr 1
    rw [← Int.negOnePow_add, ← Int.negOnePow_add, Int.negOnePow_eq_iff]
    exact ⟨-r' - 1, by ring⟩

@[reassoc]
lemma bidual_naturality {D D' : ChainComplex V ℤ} (f : D ⟶ D') :
    dualHom J N (dualHom J N f) ≫ bidual J N D' = bidual J N D ≫ f := by
  ext r
  simp only [comp_f, dualHom_f, J.star_star, bidual_f, Linear.comp_units_smul,
    Linear.units_smul_comp]
  rw [f_comp_eqToHom f (sub_sub_cancel N r)]

/-- The bidual map `ε : C^{N-*N-*} ⟶ C` on the homotopy category. -/
def homotopyBidual : (homotopyDual J N).rightOp ⋙ homotopyDual J N ⟶ 𝟭 _ where
  app X := (HomotopyCategory.quotient V _).map (bidual J N X.as)
  naturality X Y f := by
    obtain ⟨f, rfl⟩ := (HomotopyCategory.quotient V _).map_surjective f
    change (HomotopyCategory.quotient V _).map (dualHom J N (dualHom J N f)) ≫ _ = _
    exact ((HomotopyCategory.quotient V _).map_comp _ _).symm.trans
      ((congrArg (HomotopyCategory.quotient V _).map (bidual_naturality J N f)).trans
        ((HomotopyCategory.quotient V _).map_comp _ _))

/-- With `ε_r = (-1)^{r(N-r)}`, the abstract transposition is Ranicki's
`(Tφ)_r = (-1)^{r(N-r)} φ_{N-r}^*` of `HSFormal.Compression.transposeFamily`. -/
theorem transpose_quotient_map {D : ChainComplex V ℤ} (φ : dualComplex J N D ⟶ D) :
    transpose (homotopyDual J N) (homotopyBidual J N) ((HomotopyCategory.quotient V _).map φ) =
      (HomotopyCategory.quotient V _).map (dualHom J N φ ≫ bidual J N D) := by
  rfl

theorem dualHom_comp_bidual_f {D : ChainComplex V ℤ} (φ : dualComplex J N D ⟶ D) (r : ℤ) :
    (dualHom J N φ ≫ bidual J N D).f r = transposeFamily J N D.X (fun s ↦ φ.f s) r := by
  simp [transposeFamily, Linear.comp_units_smul]

/-- A homotopy action of `G` on `(C, φ)` by homotopy isometries with specified homotopies
(manuscript (5.1)): `A_1 = 1`, `A_gA_h ≃ A_{gh}`, `A_gφ ≃ φA_{g⁻¹}^*`. -/
structure HomotopyIsometryAction (G : Type) [Group G] (C : ChainComplex V ℤ)
    (φ : dualComplex J N C ⟶ C) where
  /-- The chain maps `A_g`. -/
  act : G → (C ⟶ C)
  act_one : act 1 = 𝟙 C
  /-- `A_g A_h ≃ A_{gh}`. -/
  mul : ∀ g h, Homotopy (act h ≫ act g) (act (g * h))
  /-- `A_g φ ≃ φ A_{g⁻¹}^*`. -/
  isometry : ∀ g, Homotopy (φ ≫ act g) (dualHom J N (act g⁻¹) ≫ φ)

namespace HomotopyIsometryAction

variable {J N} {G : Type} [Group G] {C : ChainComplex V ℤ} {φ : dualComplex J N C ⟶ C}
  (a : HomotopyIsometryAction J N G C φ)

/-- The action in the homotopy category. -/
def toEnd : G →* End ((HomotopyCategory.quotient V (ComplexShape.down ℤ)).obj C) where
  toFun g := End.of ((HomotopyCategory.quotient V _).map (a.act g))
  map_one' := by
    rw [a.act_one, CategoryTheory.Functor.map_id]
    rfl
  map_mul' g h := by
    apply End.ext
    rw [End.mul_asHom]
    change (HomotopyCategory.quotient V _).map (a.act (g*h)) = (HomotopyCategory.quotient V _).map (a.act h) ≫ (HomotopyCategory.quotient V _).map (a.act g)
    rw [← CategoryTheory.Functor.map_comp]
    exact (HomotopyCategory.eq_of_homotopy _ _ (a.mul g h)).symm

theorem isIsometryAction :
    IsIsometryAction (homotopyDual J N) a.toEnd ((HomotopyCategory.quotient V _).map φ) := by
  intro g
  change (HomotopyCategory.quotient V _).map φ ≫ (HomotopyCategory.quotient V _).map (a.act g) =
    (HomotopyCategory.quotient V _).map (dualHom J N (a.act g⁻¹)) ≫
      (HomotopyCategory.quotient V _).map φ
  rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp]
  exact HomotopyCategory.eq_of_homotopy _ _ (a.isometry g)

end HomotopyIsometryAction

section Graph

variable {J N} [Linear ℚ V] {G : Type} [Group G] [Fintype G] {C : ChainComplex V ℤ}
  {φ : dualComplex J N C ⟶ C} (a : HomotopyIsometryAction J N G C φ) [HasBiproduct fun _ : G ↦ C]

/-- The quotient functor carries the chain-level graph idempotent `q⁻¹ Σ_g A_g ⊗ R_{g⁻¹}` to the
graph idempotent of the induced action on `K(V)`. -/
theorem quotient_map_graphIdem :
    (HomotopyCategory.quotient V _).map (graphIdem (fun g ↦ End.of (a.act g))) =
      (graphMapIso (HomotopyCategory.quotient V _)).hom ≫ graphIdem a.toEnd ≫
        (graphMapIso (HomotopyCategory.quotient V _)).inv :=
  map_graphIdem _ _

omit [Linear ℚ V] [Group G] in
theorem quotient_map_graphForm :
    (HomotopyCategory.quotient V _).map (graphForm (G := G) (chainDual J N) φ) =
      dualMap (homotopyDual J N) (graphMapIso (HomotopyCategory.quotient V _)).inv ≫
        graphForm (homotopyDual J N) ((HomotopyCategory.quotient V _).map φ) ≫
        (graphMapIso (HomotopyCategory.quotient V _)).inv := by
  simp only [graphForm, Functor.map_sum, sum_comp, comp_sum, CategoryTheory.Functor.map_comp,
    assoc]
  refine Finset.sum_congr rfl fun g _ ↦ ?_
  have hι : (HomotopyCategory.quotient V _).map (biproduct.ι (fun _ : G ↦ C) g) =
      biproduct.ι _ g ≫ (graphMapIso (HomotopyCategory.quotient V _)).inv := by
    simp
  rw [← dualMap_comp_assoc, ← hι]
  erw [Category.assoc, ← hι]
  rfl

/-- Lemma 5.1's hypothesis `E² ≃ E`, with a specified homotopy, for the chain-level graph
idempotent of a homotopy action. -/
def graphIdemHomotopy : Homotopy (graphIdem (fun g ↦ End.of (a.act g)) ≫ graphIdem (fun g ↦ End.of (a.act g))) (graphIdem (fun g ↦ End.of (a.act g))) :=
  HomotopyCategory.homotopyOfEq _ _ (by
    rw [CategoryTheory.Functor.map_comp, quotient_map_graphIdem]
    simp only [assoc, Iso.inv_hom_id_assoc, graphIdem_comp_graphIdem_assoc])

/-- Lemma 5.1's hypothesis `EΦ ≃ ΦE^*`, with a specified homotopy, for the chain-level graph
idempotent and graph form `Φ = φ ⊗ 1`. -/
def graphFormHomotopy :
    Homotopy (graphForm (chainDual J N) φ ≫ graphIdem (fun g ↦ End.of (a.act g)))
      (dualHom J N (graphIdem (fun g ↦ End.of (a.act g))) ≫ graphForm (chainDual J N) φ) :=
  HomotopyCategory.homotopyOfEq _ _ (by
    have h := graphForm_comp_graphIdem a.toEnd a.isIsometryAction
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp,
      ← dualMap_homotopyDual_quotient_map, quotient_map_graphIdem, quotient_map_graphForm]
    simp only [dualMap_comp, assoc]
    repeat erw [Category.assoc]
    erw [Iso.inv_hom_id_assoc]
    erw [← dualMap_comp_assoc (homotopyDual J N) (graphMapIso _).inv (graphMapIso _).hom]
    rw [Iso.inv_hom_id, dualMap_id, id_comp]
    erw [reassoc_of% h])

/-- Manuscript Lemma 5.2 for a homotopy action on a chain complex: every splitting, in the
homotopy category, of the graph idempotent of the homotopy action is homotopy equivalent to `C`
by `w = uι`, and `w φ_D w^* ≃ φ`. -/
theorem lemma_5_2_chain {D : ChainHomotopyCategory V} (R : Retract D (graph G _))
    (hR : R.r ≫ R.i = graphIdem a.toEnd) :
    dualMap (homotopyDual J N) (cornerToSheet a.toEnd R) ≫
        cornerForm (homotopyDual J N) (order G)
          (graphForm (homotopyDual J N) ((HomotopyCategory.quotient V _).map φ)) R ≫
        cornerToSheet a.toEnd R = (HomotopyCategory.quotient V _).map φ ∧
      IsIso (cornerToSheet a.toEnd R) :=
  ⟨lemma_5_2 hR a.isIsometryAction, (cornerIso hR).isIso_hom⟩

end Graph

end

end HSFormal.GraphCorner

end

end _Consolidated_017
