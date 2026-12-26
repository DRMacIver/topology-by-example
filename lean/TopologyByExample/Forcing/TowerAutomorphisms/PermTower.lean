/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Selector
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Coherent towers of permutations and nontrivial automorphisms

Consider a definable sequence of permutations `f ζ` of the natural numbers in a transitive model
`V`, and an increasing filtration of the sets of natural numbers of `V`. Suppose that the
permutations with index above `ζ` map each set of the stage `ζ` to the same set modulo finite sets.
Then the sequence defines an automorphism of the sets of natural numbers modulo finite sets. If
moreover no function `g` of `V` satisfies `i ≤ g (f ζ i)` for almost all `i` at all late stages,
then the automorphism is not given by a self-map of `ℕ`.

* `PermTower`: the hypotheses. The filtration consists of families of sets of natural numbers which
  are closed under arithmetical definitions, and no iteration is mentioned.
* `PermTower.nontrivialAutomorphismIn`: the conclusion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel PartitionTight Encodable

section Arithmetic

variable {𝒩 : Set (Set ℕ)}

/-- Membership in a set of the family is an arithmetical property. -/
theorem ar_mem {S : Set ℕ} (hS : S ∈ 𝒩) : Ar 𝒩 fun n : ℕ ↦ n ∈ S := by
  simpa [Ar] using hS

/-- Arithmetical sets belong to the family. -/
theorem mem_of_ar {R : ℕ → Prop} (h : Ar 𝒩 R) : {n | R n} ∈ 𝒩 := by
  simpa [Ar] using h

/-- A relation coded by a set of the family is arithmetical. -/
theorem ar_pair (hA : ArithClosed 𝒩) {R : ℕ → ℕ → Prop}
    (hR : {n : ℕ | R n.unpair.1 n.unpair.2} ∈ 𝒩) : Ar 𝒩 fun p : ℕ × ℕ ↦ R p.1 p.2 :=
  ((ar_mem hR).comp hA (f := fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2)
    (Primrec₂.natPair.comp .fst .snd)).of_iff fun p ↦ by simp

/-- A relation coded by a set of the family, as a property of pairs. -/
theorem exists_ar_pair (hA : ArithClosed 𝒩) {R : ℕ → ℕ → Prop}
    (hR : {n : ℕ | R n.unpair.1 n.unpair.2} ∈ 𝒩) :
    ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i j, Q (i, j) ↔ R i j :=
  ⟨_, ar_pair hA hR, fun _ _ ↦ Iff.rfl⟩

/-- The set which contains `i` if and only if `h i < i` and it does not contain `h i`. -/
private def Diag (h : ℕ → ℕ) (i : ℕ) : Prop := ∃ _ : h i < i, ¬ Diag h (h i)
termination_by i

private theorem diag_iff (h : ℕ → ℕ) (i : ℕ) : Diag h i ↔ h i < i ∧ ¬ Diag h (h i) := by
  rw [Diag, exists_prop]

private theorem diag_mem (hA : ArithClosed 𝒩) {h : ℕ → ℕ}
    (hh : {n : ℕ | h n.unpair.1 = n.unpair.2} ∈ 𝒩) : {i | Diag h i} ∈ 𝒩 := by
  classical
  obtain ⟨H, hH, hHh⟩ := exists_ar_pair hA (R := fun i j ↦ h i = j) hh
  have h1 : Ar 𝒩 fun i : ℕ ↦ ∃ l : List ℕ, i ∈ l ∧ ∀ k : ℕ, k ≤ i →
      ((k ∈ l → ∃ z, H (k, z) ∧ z < k ∧ ¬ z ∈ l) ∧
        ((∃ z, H (k, z) ∧ z < k ∧ ¬ z ∈ l) → k ∈ l)) := by
    arith hA [hH]
  refine mem_of_ar (h1.of_iff fun i ↦ ?_)
  simp only [hHh, exists_eq_left']
  constructor
  · rintro ⟨l, hil, hl⟩
    have key (k : ℕ) : k ≤ i → (k ∈ l ↔ Diag h k) := by
      induction k using Nat.strong_induction_on with
      | _ k ih =>
        intro hk
        rw [diag_iff, iff_def.mpr (hl k hk)]
        exact and_congr_right fun hlt ↦ not_congr (ih _ hlt (hlt.le.trans hk))
    exact (key i le_rfl).mp hil
  · intro hi
    have hm (k : ℕ) : k ∈ (List.range (i + 1)).filter (fun k ↦ decide (Diag h k)) ↔
        k ≤ i ∧ Diag h k := by simp
    refine ⟨_, (hm i).mpr ⟨le_rfl, hi⟩, fun k hk ↦ iff_def.mp ?_⟩
    rw [hm, hm, and_iff_right hk, diag_iff]
    refine and_congr_right fun hlt ↦ not_congr ?_
    rw [and_iff_right (hlt.le.trans hk)]

end Arithmetic

/-- A coherent tower of permutations of the natural numbers in the model `V`, indexed by `T`. The
family `W ζ` contains the sets of natural numbers of the stage `ζ`. -/
structure PermTower (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u})
    (f : ZFSet.{u} → Equiv.Perm ℕ) (W : ZFSet.{u} → Set (Set ℕ)) : Prop where
  index_mem : T ∈ V
  linear : ∀ ζ ∈ T, ∀ ζ' ∈ T, ζ ∈ ζ' ∨ ζ = ζ' ∨ ζ' ∈ ζ
  definable : ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V P ∧
    ∀ ζ ∈ T, ∀ i j, P ζ (zfNat i) (zfNat j) ↔ f ζ i = j
  arith : ∀ ζ ∈ T, ArithClosed (W ζ)
  sub : ∀ ζ ∈ T, W ζ ⊆ reals V
  perm_mem : ∀ ζ ∈ T, {n : ℕ | f ζ n.unpair.1 = n.unpair.2} ∈ W ζ
  coherent : ∀ ζ ∈ T, ∀ ζ' ∈ T, ζ ∈ ζ' → ∀ x ∈ W ζ,
    ∃ n, ∀ i, n ≤ i → (i ∈ x ↔ (f ζ).symm (f ζ' i) ∈ x)
  covers : ∀ x ∈ reals V, ∃ ζ ∈ T, x ∈ W ζ
  escapes : ∀ g : ℕ → ℕ, {n : ℕ | g n.unpair.1 = n.unpair.2} ∈ reals V →
    ∃ ζ ∈ T, {n : ℕ | g n.unpair.1 = n.unpair.2} ∈ W ζ ∧ ∀ m, ∃ i, m ≤ i ∧ g (f ζ i) < i

namespace PermTower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}} {f : ZFSet.{u} → Equiv.Perm ℕ}
  {W : ZFSet.{u} → Set (Set ℕ)} {ζ ζ' : ZFSet.{u}} {x x' y y' : Set ℕ}

/-- The sets `x'` and `f ζ '' x` agree modulo finite sets. -/
private def Img (f : ZFSet.{u} → Equiv.Perm ℕ) (ζ : ZFSet.{u}) (x x' : Set ℕ) : Prop :=
  ∃ k, ∀ y, k < y → (y ∈ x' ↔ (f ζ).symm y ∈ x)

private def Late (T : ZFSet.{u}) (f : ZFSet.{u} → Equiv.Perm ℕ) (x x' : Set ℕ) : Prop :=
  ∃ ζ ∈ T, ∀ ζ' ∈ T, (ζ = ζ' ∨ ζ ∈ ζ') → Img f ζ' x x'

/-- The preimages of large numbers are large. -/
private theorem exists_large (σ : Equiv.Perm ℕ) (n : ℕ) : ∃ k, ∀ y, k < y → n ≤ σ.symm y := by
  obtain ⟨k, hk⟩ := ((Set.finite_lt_nat n).image σ).bddAbove
  refine ⟨k, fun y hy ↦ ?_⟩
  by_contra! h
  exact absurd (hk ⟨_, h, σ.apply_symm_apply y⟩) (not_le.mpr hy)

private theorem late (h : PermTower V T f W) (hζ : ζ ∈ T) (hx : x ∈ W ζ) :
    Late T f x (f ζ '' x) := by
  refine ⟨ζ, hζ, fun ζ' hζ' hle ↦ ?_⟩
  have him (y : ℕ) : y ∈ f ζ '' x ↔ (f ζ).symm y ∈ x := (f ζ).image_eq_preimage_symm x ▸ Iff.rfl
  rcases hle with rfl | hlt
  · exact ⟨0, fun y _ ↦ him y⟩
  · obtain ⟨n, hn⟩ := h.coherent ζ hζ ζ' hζ' hlt x hx
    obtain ⟨k, hk⟩ := exists_large (f ζ') n
    refine ⟨k, fun y hy ↦ (him y).trans ?_⟩
    rw [hn _ (hk y hy), Equiv.apply_symm_apply]

/-- Two values of the automorphism are given by one permutation. -/
private theorem exists_common (h : PermTower V T f W) (hx : Late T f x x') (hy : Late T f y y') :
    ∃ ζ ∈ T, Img f ζ x x' ∧ Img f ζ y y' := by
  obtain ⟨ζ, hζ, h1⟩ := hx
  obtain ⟨ζ', hζ', h2⟩ := hy
  rcases h.linear ζ hζ ζ' hζ' with hlt | rfl | hlt
  exacts [⟨ζ', hζ', h1 _ hζ' (.inr hlt), h2 _ hζ' (.inl rfl)⟩,
    ⟨ζ, hζ, h1 _ hζ (.inl rfl), h2 _ hζ (.inl rfl)⟩,
    ⟨ζ, hζ, h1 _ hζ (.inl rfl), h2 _ hζ (.inr hlt)⟩]

private theorem image_mem (h : PermTower V T f W) (hζ : ζ ∈ T) (hx : x ∈ W ζ) :
    f ζ '' x ∈ W ζ ∧ f ζ ⁻¹' x ∈ W ζ := by
  have hA := h.arith ζ hζ
  obtain ⟨Q, hQ, hQf⟩ := exists_ar_pair hA (R := fun i j ↦ f ζ i = j) (h.perm_mem ζ hζ)
  have hx := ar_mem hx
  have h1 : Ar (W ζ) fun y : ℕ ↦ ∃ i : ℕ, i ∈ x ∧ Q (i, y) := by arith hA [hQ, hx]
  have h2 : Ar (W ζ) fun i : ℕ ↦ ∃ y : ℕ, y ∈ x ∧ Q (i, y) := by arith hA [hQ, hx]
  simp only [hQf] at h1 h2
  exact ⟨mem_of_ar h1, mem_of_ar (h2.of_iff fun i ↦ by simp)⟩

/-- For each function `g` of the model there is a set on which the automorphism differs from the
preimage under `g`. -/
private theorem exists_differ (h : PermTower V T f W) {g : ℕ → ℕ}
    (hg : {n : ℕ | g n.unpair.1 = n.unpair.2} ∈ reals V) :
    ∃ ζ ∈ T, ∃ x ∈ W ζ, ∀ m, ∃ y, m < y ∧ ¬ (y ∈ f ζ '' x ↔ g y ∈ x) := by
  obtain ⟨ζ, hζ, hg, hi⟩ := h.escapes g hg
  have hA := h.arith ζ hζ
  obtain ⟨Q, hQ, hQf⟩ := exists_ar_pair hA (R := fun i j ↦ f ζ i = j) (h.perm_mem ζ hζ)
  obtain ⟨O, hO, hOg⟩ := exists_ar_pair hA (R := fun i j ↦ g i = j) hg
  have hh : {n : ℕ | g (f ζ n.unpair.1) = n.unpair.2} ∈ W ζ := by
    have h1 : Ar (W ζ) fun p : ℕ × ℕ ↦ ∃ y : ℕ, Q (p.1, y) ∧ O (y, p.2) := by arith hA [hQ, hO]
    simp only [hQf, hOg, exists_eq_left'] at h1
    have h2 := h1.comp hA Primrec.unpair
    exact mem_of_ar h2
  refine ⟨ζ, hζ, _, diag_mem hA (h := fun i ↦ g (f ζ i)) hh, fun m ↦ ?_⟩
  obtain ⟨n, hn⟩ := ((Set.finite_le_nat m).image (f ζ).symm).bddAbove
  obtain ⟨i, hi, hlt⟩ := hi (n + 1)
  refine ⟨f ζ i, ?_, fun he ↦ ?_⟩
  · by_contra! hle
    have := hn ⟨_, hle, (f ζ).symm_apply_apply i⟩
    omega
  · rw [(f ζ).injective.mem_set_image] at he
    have h1 := diag_iff (fun i ↦ g (f ζ i)) i
    have h2 : Diag (fun i ↦ g (f ζ i)) i ↔ Diag (fun i ↦ g (f ζ i)) (g (f ζ i)) := he
    tauto

/-- **Coherent towers give nontrivial automorphisms.** -/
theorem nontrivialAutomorphismIn (h : PermTower V T f W) : NontrivialAutomorphismIn V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hp := powersetIn_mem hω
  have hT := h.index_mem
  have hps (x : Set ℕ) : natSet.{u} x ∈ powersetIn V ZFSet.omega ↔ x ∈ reals V :=
    (mem_powersetIn hω).trans (and_iff_left (natSet_subset x))
  have hex {z : ZFSet.{u}} (hz : z ∈ powersetIn V ZFSet.omega) :
      ∃ x ∈ reals V, natSet x = z := by
    obtain ⟨hzV, hz⟩ := (mem_powersetIn hω).mp hz
    obtain ⟨x, rfl⟩ := exists_natSet hz
    exact ⟨x, hzV, rfl⟩
  obtain ⟨P, hP, hPf⟩ := h.definable
  let R (z z' : ZFSet.{u}) : Prop := ∃ ζ ∈ T, ∀ ζ' ∈ T, (ζ = ζ' ∨ ζ ∈ ζ') →
    ∃ k ∈ ZFSet.omega.{u}, ∀ y ∈ ZFSet.omega.{u}, k ∈ y →
      (y ∈ z' ↔ ∃ i ∈ ZFSet.omega.{u}, P ζ' i y ∧ i ∈ z)
  have hR : Definable2 V R := by
    simp only [R]
    zfdef [hP]
  have hRL (x x' : Set ℕ) : R (natSet x) (natSet x') ↔ Late T f x x' := by
    refine exists_congr fun ζ ↦ and_congr_right fun _ ↦ forall₂_congr fun ζ' hζ' ↦
      imp_congr_right fun _ ↦ ?_
    rw [exists_mem_omega]
    refine exists_congr fun k ↦ ⟨fun h y hy ↦ ?_, fun h y hy hky ↦ ?_⟩
    · have := h _ (zfNat_mem_omega y) (zfNat_mem_iff.mpr hy)
      simp only [zfNat_mem_natSet, exists_mem_omega, hPf ζ' hζ'] at this
      rw [this]
      exact ⟨fun ⟨i, hi, hx⟩ ↦ by rwa [← hi, Equiv.symm_apply_apply],
        fun hx ↦ ⟨_, (f ζ').apply_symm_apply y, hx⟩⟩
    · obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
      simp only [zfNat_mem_natSet, exists_mem_omega, hPf ζ' hζ']
      rw [h y (zfNat_mem_iff.mp hky)]
      exact ⟨fun hx ↦ ⟨_, (f ζ').apply_symm_apply y, hx⟩,
        fun ⟨i, hi, hx⟩ ↦ by rwa [← hi, Equiv.symm_apply_apply]⟩
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hp hp hR fun z hz ↦ by
    obtain ⟨x, hx, rfl⟩ := hex hz
    obtain ⟨ζ, hζ, hxζ⟩ := h.covers x hx
    exact ⟨_, (hps _).mpr (h.sub ζ hζ (h.image_mem hζ hxζ).1), (hRL _ _).mpr (h.late hζ hxζ)⟩
  have hFi := isFunction_of_isFunc hFf
  have hval {x x' : Set ℕ} (hx : x ∈ reals V)
      (hxx : ZFSet.pair (natSet x) (natSet x') ∈ F) : Late T f x x' := by
    have := hFR _ ((hps x).mpr hx)
    rwa [apply_eq_of_mem hFi hxx, hRL] at this
  have hval' {x : Set ℕ} (hx : x ∈ reals V) :
      ∃ x' ∈ reals V, ZFSet.pair (natSet x) (natSet x') ∈ F := by
    obtain ⟨z, hz, -⟩ := hFf.2 _ ((hps x).mpr hx)
    obtain ⟨x', hx', rfl⟩ := hex (ZFSet.pair_mem_prod.mp (hFf.1 hz)).2
    exact ⟨x', hx', hz⟩
  have hev {A : ZFSet.{u} → Prop} : (∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, k ∈ n → A n) ↔
      ∃ k : ℕ, ∀ n : ℕ, k < n → A (zfNat n) := by
    rw [exists_mem_omega]
    refine exists_congr fun k ↦ ⟨fun h n hn ↦ h _ (zfNat_mem_omega n) (zfNat_mem_iff.mpr hn),
      fun h n hn hkn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact h n (zfNat_mem_iff.mp hkn)
  refine ⟨F, hF, hFf, ⟨fun z hz w hw z' hz' w' hw' h1 h2 ↦ ?_, fun w hw ↦ ?_⟩,
    fun g hg hgf hgF ↦ ?_⟩
  · obtain ⟨x, hx, rfl⟩ := hex hz
    obtain ⟨y, hy, rfl⟩ := hex hw
    obtain ⟨x', hx', rfl⟩ := hex hz'
    obtain ⟨y', hy', rfl⟩ := hex hw'
    obtain ⟨ζ, -, ⟨k₁, h3⟩, k₂, h4⟩ := h.exists_common (hval hx h1) (hval hy h2)
    rw [hev, hev]
    simp only [zfNat_mem_natSet]
    constructor
    · rintro ⟨k, hk⟩
      obtain ⟨n, hn⟩ := exists_large (f ζ) (k + 1)
      refine ⟨max n (max k₁ k₂), fun y hy hyx ↦ ?_⟩
      rw [h4 y (by omega)]
      exact hk _ (hn y (by omega)) ((h3 y (by omega)).mp hyx)
    · rintro ⟨k, hk⟩
      obtain ⟨n, hn⟩ := exists_large (f ζ).symm (max k (max k₁ k₂) + 1)
      refine ⟨n, fun i hi hix ↦ ?_⟩
      have hl := hn i hi
      rw [Equiv.symm_symm] at hl
      have := hk (f ζ i) (by omega) ((h3 _ (by omega)).mpr (by rwa [Equiv.symm_apply_apply]))
      rwa [h4 _ (by omega), Equiv.symm_apply_apply] at this
  · obtain ⟨y, hy, rfl⟩ := hex hw
    obtain ⟨ζ, hζ, hyζ⟩ := h.covers y hy
    have hpre := (h.image_mem hζ hyζ).2
    obtain ⟨x', hx', hxF⟩ := hval' (h.sub ζ hζ hpre)
    refine ⟨_, (hps _).mpr (h.sub ζ hζ hpre), _, (hps _).mpr hx', hxF, hev.mpr ?_⟩
    have hl := h.late hζ hpre
    rw [Set.image_preimage_eq _ (f ζ).surjective] at hl
    obtain ⟨ζ', -, ⟨k₁, h3⟩, k₂, h4⟩ := h.exists_common (hval (h.sub ζ hζ hpre) hxF) hl
    refine ⟨max k₁ k₂, fun n hn ↦ ?_⟩
    rw [zfNat_mem_natSet, zfNat_mem_natSet, h3 n (by omega), h4 n (by omega)]
  · obtain ⟨g', hg'⟩ : ∃ g' : ℕ → ℕ, ∀ n m, ZFSet.pair (zfNat n) (zfNat m) ∈ g ↔ g' n = m := by
      have (n : ℕ) : ∃ m : ℕ, ZFSet.pair (zfNat n) (zfNat m) ∈ g := by
        obtain ⟨m, hm, -⟩ := hgf.2 _ (zfNat_mem_omega n)
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hm)).2
        exact ⟨m, hm⟩
      choose g' h using this
      refine ⟨g', fun n m ↦ ⟨fun hm ↦ ?_, fun hm ↦ hm ▸ h n⟩⟩
      exact zfNat_injective ((isFunction_of_isFunc hgf).2 _ _ _ (h n) hm)
    have hgr : {n : ℕ | g' n.unpair.1 = n.unpair.2} ∈ reals V := by
      obtain ⟨φ, hφ, hp⟩ := CreatureQSet.exists_graph_of_primrec (V := V) (f := Nat.pair)
        Primrec₂.natPair
      refine mem_reals (P := fun x ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair i j) x ∈ φ ∧ ZFSet.pair i j ∈ g) (by zfdef) fun n ↦ ?_
      simp only [exists_mem_omega, hp, hg', Set.mem_ofPred_eq]
      constructor
      · rintro ⟨i, j, rfl, h⟩
        simpa using h
      · exact fun h ↦ ⟨_, _, (Nat.pair_unpair n).symm, h⟩
    obtain ⟨ζ, hζ, x, hx, hdiff⟩ := h.exists_differ hgr
    have hxV := h.sub ζ hζ hx
    obtain ⟨x', hx', hxF⟩ := hval' hxV
    obtain ⟨k, hk⟩ := hev.mp (hgF _ ((hps x).mpr hxV) _ ((hps x').mpr hx') hxF)
    obtain ⟨ζ', -, ⟨k₁, h3⟩, k₂, h4⟩ := h.exists_common (hval hxV hxF) (h.late hζ hx)
    obtain ⟨y, hy, hne⟩ := hdiff (max k (max k₁ k₂))
    refine hne ?_
    rw [h4 y (by omega), ← h3 y (by omega), ← zfNat_mem_natSet (S := x'), hk y (by omega)]
    constructor
    · rintro ⟨m, hm, hym⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hm)
      rw [(hg' y m).mp hym]
      exact zfNat_mem_natSet.mp hm
    · exact fun hm ↦ ⟨_, zfNat_mem_natSet.mpr hm, (hg' _ _).mpr rfl⟩

end PermTower

end TopologyByExample.Forcing.Tower
