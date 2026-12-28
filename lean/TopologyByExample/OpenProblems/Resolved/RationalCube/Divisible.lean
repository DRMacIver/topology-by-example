/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.RationalCube.Traces
import Mathlib.Data.Finsupp.Ext
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Countably compact topologies on three torsion-free groups under CH

Apply the same family of characters to the integral direct sum and to
the groups obtained by permitting rational coefficients at one coordinate
or at all but one. These groups respectively give the required free
group, a group with countably infinite maximal divisible subgroup, and a
group with countably infinite reduced quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


noncomputable section

open Set Function Topology Cardinal Multiplicative

namespace TopologyByExample.OpenProblems.Resolved.RationalCube

open ArhangelskiiTkachenkoGroups2 Opit2Ch38To55

private abbrev Integral := OmegaOne →₀ ℤ

private def rationalize : Integral →+ Word :=
  Finsupp.mapRange.addMonoidHom (Int.castAddHom ℚ)

private theorem free :
    IsAbstractFreeAbelianGroup OmegaOne (Multiplicative Integral)
      (fun i ↦ ofAdd (Finsupp.single i 1)) := by
  intro H _ f
  let h (i : OmegaOne) := (smulAddHom ℤ (Additive H)).flip (Additive.ofMul (f i))
  let m := AddMonoidHom.toMultiplicativeLeft (Finsupp.liftAddHom h)
  have hm (i : OmegaOne) : m (ofAdd (Finsupp.single i 1)) = f i := by
    change (Finsupp.liftAddHom h (Finsupp.single i 1)).toMul = _
    rw [Finsupp.liftAddHom_apply_single]
    exact congrArg Additive.toMul (one_smul ℤ (Additive.ofMul (f i)))
  refine ⟨m, hm, fun g hg ↦ ?_⟩
  apply MonoidHom.toAdditiveRight.injective
  apply Finsupp.addHom_ext'
  intro i
  apply AddMonoidHom.ext_int
  exact congrArg Additive.ofMul ((hg i).trans (hm i).symm)

/-- TBE-OP-0866 holds under CH. The integral basis yields the free group. -/
public theorem op0866_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    FreeAbelianContinuumCountablyCompactCountablyTightZFC := by
  have hi : Injective rationalize :=
    Finsupp.mapRange_injective _ (Int.cast_zero : ((0 : ℤ) : ℚ) = 0) Int.cast_injective
  have hr (i) : Finsupp.single i 1 ∈ range rationalize := by
    refine ⟨Finsupp.single i 1, ?_⟩
    change Finsupp.mapRange (Int.castAddHom ℚ) (map_zero _) _ = _
    rw [Finsupp.mapRange_single]
    simp
  obtain ⟨t, hg, ht, hc, hd⟩ := topology_of_embedding h rationalize hi hr
  exact ⟨OmegaOne, Multiplicative Integral, inferInstance, t, _,
    FinallyDense.mk_omegaOne.trans h.symm, free, inferInstance, ht, hc, hd⟩

private theorem no_topology (K : Type) [Group K] [Countable K] [Infinite K] :
    ¬ ∃ t : TopologicalSpace K, @IsTopologicalGroup K t _ ∧ @T2Space K t ∧
      @CountablyCompactSpace K t := by
  rintro ⟨t, hg, ht, hc⟩
  have : CompactSpace K := LindelofSpace.compactSpace
  obtain ⟨x, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun x : K ↦ {x}) (fun _ ↦ isClosed_singleton)
    (Set.eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, rfl⟩)
  have hxy : y = x := interior_subset hy
  have ho : IsOpen ({x} : Set K) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro z (rfl : z = x)
    exact mem_interior_iff_mem_nhds.mp (hxy ▸ hy)
  have : DiscreteTopology K := (MulAction.IsPretransitive.discreteTopology_iff K x).mpr ho
  exact not_finite_iff_infinite.mpr (inferInstance : Infinite K) finite_of_compact_of_discrete

/-- The group whose integral-coordinate requirements are indexed by `S`. -/
private def mixed (S : Set OmegaOne) : AddSubgroup Word where
  carrier := {w | ∀ i ∈ S, ∃ k : ℤ, w i = k}
  zero_mem' := fun _ _ ↦ ⟨0, by simp⟩
  add_mem' := by
    intro x y hx hy i hi
    obtain ⟨k, hk⟩ := hx i hi
    obtain ⟨l, hl⟩ := hy i hi
    exact ⟨k+l, by rw [Finsupp.add_apply, hk, hl, Int.cast_add]⟩
  neg_mem' := by
    intro x hx i hi
    obtain ⟨k, hk⟩ := hx i hi
    exact ⟨-k, by rw [Finsupp.neg_apply, hk, Int.cast_neg]⟩

private abbrev GroupOf (S : Set OmegaOne) := Multiplicative ↥(mixed S)

private theorem mixed_topology (h : (𝔠 : Cardinal.{0}) = ℵ₁) (S : Set OmegaOne) :
    ∃ t : TopologicalSpace (GroupOf S), @IsTopologicalGroup (GroupOf S) t _ ∧
      @T2Space (GroupOf S) t ∧ @CountablyCompactSpace (GroupOf S) t := by
  have hr (i) : Finsupp.single i 1 ∈ range (mixed S).subtype := by
    refine ⟨⟨Finsupp.single i 1, fun j _ ↦ ?_⟩, rfl⟩
    by_cases hij : i = j
    · exact ⟨1, by simp [hij]⟩
    · exact ⟨0, by simp [Finsupp.single_eq_of_ne (Ne.symm hij)]⟩
  obtain ⟨t, hg, ht, hc, -⟩ := topology_of_embedding h _ (mixed S).subtype_injective hr
  exact ⟨t, inferInstance, ht, hc⟩

private def divisible (S : Set OmegaOne) : Subgroup (GroupOf S) where
  carrier := {g | ∀ i ∈ S, g.toAdd.val i = 0}
  one_mem' := fun _ _ ↦ rfl
  mul_mem' := by
    intro x y hx hy i hi
    change (x.toAdd.val + y.toAdd.val) i = 0
    rw [Finsupp.add_apply, hx i hi, hy i hi, add_zero]
  inv_mem' := by
    intro x hx i hi
    change (-x.toAdd.val) i = 0
    rw [Finsupp.neg_apply, hx i hi, neg_zero]

private theorem power_apply {S : Set OmegaOne} (x : GroupOf S) (n : ℕ) (i : OmegaOne) :
    (x ^ n).toAdd.val i = n * x.toAdd.val i := by
  rw [toAdd_pow, AddSubgroup.coe_nsmul, Finsupp.smul_apply, nsmul_eq_mul]

private theorem maximal (S : Set OmegaOne) : IsMaxDivisibleSubgroup (divisible S) := by
  constructor
  · intro x hx n hn
    let v := (n : ℚ)⁻¹ • x.toAdd.val
    have hv (i) (hi : i ∈ S) : v i = 0 := by
      simp [v, hx i hi]
    let y : GroupOf S := ofAdd ⟨v, fun i hi ↦ ⟨0, by rw [hv i hi, Int.cast_zero]⟩⟩
    refine ⟨y, hv, ?_⟩
    apply toAdd.injective
    apply Subtype.ext
    ext i
    rw [power_apply]
    change (n : ℚ) * v i = _
    rw [show v = _ from rfl, Finsupp.smul_apply, smul_eq_mul, mul_inv_cancel_left₀ (by positivity)]
  intro H h x hx i hi
  obtain ⟨k, hk⟩ := x.toAdd.property i hi
  let n := k.natAbs + 1
  obtain ⟨y, -, hy⟩ := h x hx n (Nat.succ_pos _)
  obtain ⟨l, hl⟩ := y.toAdd.property i hi
  have he : (k : ℚ) = n * (l : ℚ) := by
    rw [← hk, ← hy, power_apply, hl]
  have hd : (n : ℤ) ∣ k := ⟨l, by exact_mod_cast he⟩
  have hk0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd
    (by rw [Int.natAbs_natCast]; exact Nat.lt_succ_self _)
  rw [hk, hk0, Int.cast_zero]

private theorem coord (i : OmegaOne) :
    ∃ φ : GroupOf {i} →* Multiplicative ℤ, ∀ x, x.toAdd.val i = (φ x).toAdd := by
  choose v hv using fun x : GroupOf {i} ↦ x.toAdd.property i (mem_singleton i)
  refine ⟨MonoidHom.mk' (fun x ↦ ofAdd (v x)) (fun x y ↦ ?_), hv⟩
  apply toAdd.injective
  change v (x * y) = v x + v y
  apply Int.cast_injective (α := ℚ)
  rw [Int.cast_add, ← hv, ← hv, ← hv]
  exact Finsupp.add_apply _ _ _

/-- TBE-OP-2394 holds under CH. The maximal divisible subgroup consists
of the vectors supported at the single unrestricted coordinate. -/
public theorem op2394_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    DikranjanShakhmatovDivisiblePartNotInClassCZFC := by
  let S := ({⊥} : Set OmegaOne)ᶜ
  let u (x : divisible S) := x.val.toAdd.val ⊥
  have hu : Injective u := by
    intro x y he
    apply Subtype.ext
    apply toAdd.injective
    apply Subtype.ext
    ext i
    by_cases hi : i = ⊥
    · subst i; exact he
    exact (x.property i hi).trans (y.property i hi).symm
  have hs : Surjective u := by
    intro q
    have hz (i) (hi : i ∈ S) : (Finsupp.single ⊥ q : Word) i = 0 :=
      Finsupp.single_eq_of_ne hi
    let x : GroupOf S := ofAdd ⟨Finsupp.single ⊥ q, fun i hi ↦ ⟨0, by rw [hz i hi, Int.cast_zero]⟩⟩
    exact ⟨⟨x, hz⟩, Finsupp.single_eq_same⟩
  have : Countable (divisible S) := Function.Injective.countable hu
  have : Infinite (divisible S) := Infinite.of_surjective u hs
  exact ⟨GroupOf S, inferInstance, mixed_topology h S, divisible S, maximal S, no_topology _⟩

/-- TBE-OP-2398 holds under CH. The integral coordinate realizes the
infinite cyclic quotient by the maximal divisible subgroup. -/
public theorem op2398_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    DikranjanShakhmatovReducedPartNotInClassCZFC := by
  let i : OmegaOne := ⊥
  obtain ⟨φ, hφ⟩ := coord i
  have : Countable (Multiplicative ℤ) := toAdd.injective.countable
  have : Infinite (Multiplicative ℤ) := Infinite.of_injective ofAdd ofAdd.injective
  refine ⟨GroupOf {i}, inferInstance, mixed_topology h {i}, divisible {i}, Multiplicative ℤ,
    inferInstance, φ, maximal {i}, ?_, ?_, no_topology _⟩
  · intro k
    have hv : Finsupp.single i (k.toAdd : ℚ) ∈ mixed {i} := by
      rintro j (rfl : j = i)
      exact ⟨k.toAdd, Finsupp.single_eq_same⟩
    let x : GroupOf {i} := ofAdd ⟨_, hv⟩
    refine ⟨x, toAdd.injective (Int.cast_injective (α := ℚ) ?_)⟩
    rw [← hφ]
    exact Finsupp.single_eq_same
  · intro x
    constructor
    · intro hx
      rintro j (rfl : j = i)
      rw [hφ, hx, toAdd_one, Int.cast_zero]
    · intro hx
      apply toAdd.injective
      apply Int.cast_injective (α := ℚ)
      rw [← hφ, toAdd_one, Int.cast_zero]
      exact hx i (mem_singleton i)

end TopologyByExample.OpenProblems.Resolved.RationalCube
