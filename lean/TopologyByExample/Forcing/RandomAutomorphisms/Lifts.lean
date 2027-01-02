/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.FilterMiller.Calculus
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Automorphisms of the subsets of `ω` modulo finite sets inside a model

A function in a transitive model which lifts an automorphism of the Boolean algebra of the sets of
natural numbers modulo finite sets is described as a map on sets of natural numbers.

* `mapOf F`: the map given by a function `F` in the model;
* `ModLift V Φ`: the map `Φ` respects the Boolean operations on the family `V` modulo finite sets;
* `RigidOver M N`: an automorphism in `N` is the identity if it fixes all sets in `M`;
* `RigidOver.agree`: if `N` is rigid over `M`, then two automorphisms in `N` agree if they agree
  on the sets in `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Filter Set

/-! ### Maps of sets of natural numbers -/

/-- The map `Φ` on the family `V` lifts an automorphism of `V` modulo finite sets. -/
structure ModLift (V : Set (Set ℕ)) (Φ : Set ℕ → Set ℕ) : Prop where
  /-- The family is mapped to itself. -/
  mem : ∀ A ∈ V, Φ A ∈ V
  /-- Unions are respected. -/
  union : ∀ A ∈ V, ∀ B ∈ V, Φ (A ∪ B) =ᶠ[atTop] (Φ A ∪ Φ B : Set ℕ)
  /-- Intersections are respected. -/
  inter : ∀ A ∈ V, ∀ B ∈ V, Φ (A ∩ B) =ᶠ[atTop] (Φ A ∩ Φ B : Set ℕ)
  /-- Complements are respected. -/
  compl : ∀ A ∈ V, Φ Aᶜ =ᶠ[atTop] ((Φ A)ᶜ : Set ℕ)
  /-- Exactly the finite sets are mapped to finite sets. -/
  empty_iff : ∀ A ∈ V, A =ᶠ[atTop] (∅ : Set ℕ) ↔ Φ A =ᶠ[atTop] (∅ : Set ℕ)
  /-- Each member of the family is almost equal to a value. -/
  surj : ∀ B ∈ V, ∃ A ∈ V, Φ A =ᶠ[atTop] B

variable {N : Set ZFSet.{u}} {A B : Set ℕ} {F F' : ZFSet.{u}}

section
variable [TransitiveZF N]

/-- The sets of natural numbers in a model. -/
@[expose] def realsIn (N : Set ZFSet.{u}) : Set (Set ℕ) := {A | Real N A}

omit [TransitiveZF N] in
theorem realsIn_mono {M : Set ZFSet.{u}} (h : M ⊆ N) : realsIn M ⊆ realsIn N := fun _ hA ↦ h hA

theorem union_mem_realsIn (hA : A ∈ realsIn N) (hB : B ∈ realsIn N) : A ∪ B ∈ realsIn N :=
  STerm.real (.union (.const hA) (.const hB))

theorem inter_mem_realsIn (hA : A ∈ realsIn N) (hB : B ∈ realsIn N) : A ∩ B ∈ realsIn N :=
  STerm.real (.inter (.const hA) (.const hB))

theorem compl_mem_realsIn (hA : A ∈ realsIn N) : Aᶜ ∈ realsIn N := STerm.real (.compl (.const hA))

theorem finset_mem_realsIn (s : Finset ℕ) : (s : Set ℕ) ∈ realsIn N :=
  STerm.real (.setOf (P := fun i _ ↦ i ∈ s) (by rdef))

namespace ModLift

variable {Φ : Set ℕ → Set ℕ}

/-- Almost equal sets have almost equal values, and conversely. -/
theorem congr_iff (h : ModLift (realsIn N) Φ) (hA : A ∈ realsIn N) (hB : B ∈ realsIn N) :
    A =ᶠ[atTop] B ↔ Φ A =ᶠ[atTop] Φ B := by
  have hA' := compl_mem_realsIn hA
  have hB' := compl_mem_realsIn hB
  have h1 := inter_mem_realsIn hA hB'
  have h2 := inter_mem_realsIn hB hA'
  have h3 := h.empty_iff _ (union_mem_realsIn h1 h2)
  have key {A B : Set ℕ} : A =ᶠ[atTop] B ↔ (A ∩ Bᶜ ∪ B ∩ Aᶜ : Set ℕ) =ᶠ[atTop] (∅ : Set ℕ) := by
    rw [eventuallyEqSet_iff, eventuallyEqSet_iff]
    refine eventually_congr (.of_forall fun n ↦ ?_)
    simp only [mem_union, mem_inter_iff, mem_compl_iff, mem_empty_iff_false]
    tauto
  rw [key, h3, key (A := Φ A)]
  have h4 : Φ (A ∩ Bᶜ ∪ B ∩ Aᶜ) =ᶠ[atTop] (Φ A ∩ (Φ B)ᶜ ∪ Φ B ∩ (Φ A)ᶜ : Set ℕ) :=
    (h.union _ h1 _ h2).trans (((h.inter _ hA _ hB').trans
      ((EventuallyEqSet.refl _ (Φ A)).inter (h.compl _ hB))).union
        ((h.inter _ hB _ hA').trans ((EventuallyEqSet.refl _ (Φ B)).inter (h.compl _ hA))))
  exact ⟨fun h ↦ h4.symm.trans h, fun h ↦ h4.trans h⟩

open scoped symmDiff in
/-- Symmetric differences are respected. -/
theorem symmDiff (h : ModLift (realsIn N) Φ) (hA : A ∈ realsIn N) (hB : B ∈ realsIn N) :
    Φ (A ∆ B) =ᶠ[atTop] (Φ A ∆ Φ B : Set ℕ) := by
  have hA' := compl_mem_realsIn hA
  have hB' := compl_mem_realsIn hB
  have he (A B : Set ℕ) : A ∆ B = A ∩ Bᶜ ∪ B ∩ Aᶜ := by
    ext n
    simp only [mem_symmDiff, mem_union, mem_inter_iff, mem_compl_iff]
  rw [he, he]
  exact (h.union _ (inter_mem_realsIn hA hB') _ (inter_mem_realsIn hB hA')).trans
    (((h.inter _ hA _ hB').trans ((EventuallyEqSet.refl _ (Φ A)).inter (h.compl _ hB))).union
      ((h.inter _ hB _ hA').trans ((EventuallyEqSet.refl _ (Φ B)).inter (h.compl _ hA))))

/-- The set of all natural numbers has a cofinite value. -/
theorem univ (h : ModLift (realsIn N) Φ) : Φ Set.univ =ᶠ[atTop] (Set.univ : Set ℕ) := by
  have h0 : (∅ : Set ℕ) ∈ realsIn N := by simpa using finset_mem_realsIn (N := N) ∅
  have h1 := h.compl _ h0
  have h2 := ((h.empty_iff _ h0).mp .rfl).compl
  simpa using h1.trans h2

end ModLift

/-! ### Functions in the model -/

/-- The map on sets of natural numbers given by a function in the model. -/
@[expose] noncomputable def mapOf (F : ZFSet.{u}) (A : Set ℕ) : Set ℕ := rd ℕ (apply F (st A))

private theorem st_rd {x : ZFSet.{u}} (hx : x ⊆ ZFSet.omega) : st (rd ℕ x) = x := by
  ext z
  rw [mem_st]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ha
  · intro hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hx hz)
    exact ⟨n, hz, rfl⟩

theorem st_mem_powersetIn (hA : A ∈ realsIn N) : st A ∈ powersetIn N ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨hA, st_subset A⟩

theorem exists_st {x : ZFSet.{u}} (hx : x ∈ powersetIn N ZFSet.omega) :
    ∃ A ∈ realsIn N, x = st A := by
  obtain ⟨h1, h2⟩ := (mem_powersetIn omega_mem).mp hx
  exact ⟨_, real_rd h1, (st_rd h2).symm⟩

theorem zfNat_mem_st {n : ℕ} : zfNat.{u} n ∈ st A ↔ n ∈ A := en_mem_st

private theorem st_injective {A B : Set ℕ} (h : st.{u} A = st B) : A = B := by
  rw [← rd_st.{u} A, h, rd_st]

section Maps

variable (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
include hF

theorem mapOf_mem (hA : A ∈ realsIn N) : mapOf F A ∈ realsIn N :=
  real_rd (((mem_powersetIn omega_mem).mp (apply_mem_codomain hF (st_mem_powersetIn hA))).1)

/-- The graph of the function in terms of the map. -/
theorem pair_mem_iff (hA : A ∈ realsIn N) : ZFSet.pair (st A) (st B) ∈ F ↔ B = mapOf F A := by
  have h1 := pair_apply_mem (isFunction_of_isFunc hF)
    ((dom_eq_of_isFunc hF).symm ▸ st_mem_powersetIn hA)
  have h2 : apply F (st A) = st (mapOf F A) := (st_rd ((mem_powersetIn omega_mem).mp
    (apply_mem_codomain hF (st_mem_powersetIn hA))).2).symm
  constructor
  · intro h
    exact st_injective ((apply_eq_of_mem (isFunction_of_isFunc hF) h).symm.trans h2)
  · rintro rfl
    rwa [← h2]

end Maps

/-- Quantification over almost all natural numbers in the model. -/
theorem eventually_iff_omega {P : ZFSet.{u} → Prop} :
    (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P n) ↔ ∀ᶠ n in atTop, P (zfNat n) := by
  rw [eventually_atTop]
  constructor
  · rintro ⟨k, hk, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k + 1, fun n hn ↦ h _ (zfNat_mem_omega n) (zfNat_mem_iff.mpr hn)⟩
  · rintro ⟨k, h⟩
    refine ⟨_, zfNat_mem_omega k, fun n hn hkn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact h n (zfNat_mem_iff.mp hkn).le

private theorem all_powersetIn {P : ZFSet.{u} → Prop} :
    (∀ x ∈ powersetIn N ZFSet.omega, P x) ↔ ∀ A ∈ realsIn N, P (st A) :=
  ⟨fun h A hA ↦ h _ (st_mem_powersetIn hA), fun h x hx ↦ by
    obtain ⟨A, hA, rfl⟩ := exists_st hx
    exact h A hA⟩

private theorem ex_powersetIn {P : ZFSet.{u} → Prop} :
    (∃ x ∈ powersetIn N ZFSet.omega, P x) ↔ ∃ A ∈ realsIn N, P (st A) :=
  ⟨fun ⟨x, hx, h⟩ ↦ by
    obtain ⟨A, hA, rfl⟩ := exists_st hx
    exact ⟨A, hA, h⟩, fun ⟨A, hA, h⟩ ↦ ⟨_, st_mem_powersetIn hA, h⟩⟩

private theorem all_omega {P : ZFSet.{u} → Prop} :
    (∀ n ∈ ZFSet.omega, P n) ↔ ∀ n : ℕ, P (zfNat n) :=
  ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h x hx ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact h n⟩

/-- The internal and the external notion of a lifted automorphism agree. -/
theorem liftsAut_iff (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F) :
    LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega F ↔ ModLift (realsIn N) (mapOf F) := by
  unfold LiftsAut
  simp only [all_powersetIn, ex_powersetIn, eventually_iff_omega]
  simp only [all_omega, zfNat_mem_st]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    have hm {A : Set ℕ} (hA : A ∈ realsIn N) := mapOf_mem hF hA
    have hp {A : Set ℕ} (hA : A ∈ realsIn N) := (pair_mem_iff hF hA (B := mapOf F A)).mpr rfl
    refine ⟨fun A hA ↦ hm hA, fun A hA B hB ↦ ?_, fun A hA B hB ↦ ?_, fun A hA ↦ ?_, fun A hA ↦ ?_,
      fun B hB ↦ ?_⟩
    · have hC := union_mem_realsIn hA hB
      exact eventuallyEqSet_iff.mpr ((h1 A hA B hB _ hC _ (hm hA) _ (hm hB) _ (hm hC) (hp hA)
        (hp hB) (hp hC)).1 fun _ ↦ Iff.rfl)
    · have hC := inter_mem_realsIn hA hB
      exact eventuallyEqSet_iff.mpr ((h1 A hA B hB _ hC _ (hm hA) _ (hm hB) _ (hm hC) (hp hA)
        (hp hB) (hp hC)).2 fun _ ↦ Iff.rfl)
    · have hC := compl_mem_realsIn hA
      exact eventuallyEqSet_iff.mpr (h2 A hA _ (hm hA) _ hC _ (hm hC) (hp hA) (hp hC)
        fun _ ↦ Iff.rfl)
    · have := h3 A hA _ (hm hA) (hp hA)
      rw [eventuallyEqSet_iff, eventuallyEqSet_iff]
      simpa only [mem_empty_iff_false, iff_false] using this
    · obtain ⟨A, hA, A', hA', h, h'⟩ := h4 B hB
      obtain rfl := (pair_mem_iff hF hA).mp h
      exact ⟨A, hA, eventuallyEqSet_iff.mpr h'⟩
  · intro h
    refine ⟨fun A hA B hB C hC A' _ B' _ C' _ hA' hB' hC' ↦ ?_, fun A hA A' _ C hC C' _ hA' hC' hc ↦
      ?_, fun A hA A' _ hA' ↦ ?_, fun B hB ↦ ?_⟩
    · obtain rfl := (pair_mem_iff hF hA).mp hA'
      obtain rfl := (pair_mem_iff hF hB).mp hB'
      obtain rfl := (pair_mem_iff hF hC).mp hC'
      refine ⟨fun hc ↦ ?_, fun hc ↦ ?_⟩
      · obtain rfl : C = A ∪ B := Set.ext hc
        exact eventuallyEqSet_iff.mp (h.union A hA B hB)
      · obtain rfl : C = A ∩ B := Set.ext hc
        exact eventuallyEqSet_iff.mp (h.inter A hA B hB)
    · obtain rfl := (pair_mem_iff hF hA).mp hA'
      obtain rfl := (pair_mem_iff hF hC).mp hC'
      obtain rfl : C = Aᶜ := Set.ext hc
      exact eventuallyEqSet_iff.mp (h.compl A hA)
    · obtain rfl := (pair_mem_iff hF hA).mp hA'
      have := h.empty_iff A hA
      rw [eventuallyEqSet_iff, eventuallyEqSet_iff] at this
      simpa only [mem_empty_iff_false, iff_false] using this
    · obtain ⟨A, hA, h'⟩ := h.surj B hB
      exact ⟨A, hA, _, h.mem A hA, (pair_mem_iff hF hA).mpr rfl, eventuallyEqSet_iff.mp h'⟩

end

/-! ### Rigidity -/

variable [TransitiveModel N]

/-- An automorphism of the sets of natural numbers in `N` modulo finite sets is the identity if it
fixes the classes of all sets in `M`. -/
@[expose] def RigidOver (M N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ F ∈ N, ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F →
    LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega F →
      (∀ A ∈ realsIn M, mapOf F A =ᶠ[atTop] A) → ∀ A ∈ realsIn N, mapOf F A =ᶠ[atTop] A

/-- Two automorphisms in a model which is rigid over `M` agree if they agree on the sets
in `M`. -/
theorem RigidOver.agree {M : Set ZFSet.{u}} (h : RigidOver M N) (hMN : M ⊆ N) (hFN : F ∈ N)
    (hFN' : F' ∈ N)
    (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hF' : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F')
    (hl : ModLift (realsIn N) (mapOf F)) (hl' : ModLift (realsIn N) (mapOf F'))
    (hM : ∀ A ∈ realsIn M, mapOf F A =ᶠ[atTop] mapOf F' A) (hA : A ∈ realsIn N) :
    mapOf F A =ᶠ[atTop] mapOf F' A := by
  have hp : powersetIn N ZFSet.omega ∈ N := powersetIn_mem omega_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  -- the composition of the first automorphism with the inverse of the second one
  obtain ⟨E, hE, hEf, hEs⟩ := exists_selector_of_definable (M := N) hp hp
    (P := fun x y ↦ ∃ x' ∈ powersetIn N ZFSet.omega, ∃ y' ∈ powersetIn N ZFSet.omega,
      ZFSet.pair x x' ∈ F ∧ ZFSet.pair y y' ∈ F' ∧ ∃ k ∈ (ZFSet.omega : ZFSet.{u}),
        ∀ n ∈ (ZFSet.omega : ZFSet.{u}), k ∈ n → (n ∈ y' ↔ n ∈ x')) (by zfdef) fun x hx ↦ by
      obtain ⟨A, hA, rfl⟩ := exists_st hx
      obtain ⟨B, hB, h1⟩ := hl'.surj _ (hl.mem A hA)
      refine ⟨_, st_mem_powersetIn hB, _, st_mem_powersetIn (hl.mem A hA), _,
        st_mem_powersetIn (hl'.mem B hB), (pair_mem_iff hF hA).mpr rfl,
        (pair_mem_iff hF' hB).mpr rfl, eventually_iff_omega.mpr ?_⟩
      simpa only [zfNat_mem_st] using eventuallyEqSet_iff.mp h1
  have hm {A : Set ℕ} (hA : A ∈ realsIn N) := mapOf_mem hEf hA
  have key {A : Set ℕ} (hA : A ∈ realsIn N) : mapOf F' (mapOf E A) =ᶠ[atTop] mapOf F A := by
    obtain ⟨x', hx', y', hy', h1, h2, h3⟩ := hEs _ (st_mem_powersetIn hA)
    obtain ⟨A', -, rfl⟩ := exists_st hx'
    obtain ⟨B', -, rfl⟩ := exists_st hy'
    obtain rfl := (pair_mem_iff hF hA).mp h1
    have h4 : apply E (st A) = st (mapOf E A) :=
      (st_rd ((mem_powersetIn omega_mem).mp
        (apply_mem_codomain hEf (st_mem_powersetIn hA))).2).symm
    rw [h4] at h2
    obtain rfl := (pair_mem_iff hF' (hm hA)).mp h2
    exact eventuallyEqSet_iff.mpr (by simpa only [zfNat_mem_st] using eventually_iff_omega.mp h3)
  have hc {A B : Set ℕ} (hA : A ∈ realsIn N) (hB : B ∈ realsIn N) :=
    hl'.congr_iff hA hB
  have hEl : ModLift (realsIn N) (mapOf E) := by
    refine ⟨fun A hA ↦ hm hA, fun A hA B hB ↦ ?_, fun A hA B hB ↦ ?_, fun A hA ↦ ?_, fun A hA ↦ ?_,
      fun B hB ↦ ?_⟩
    · have hC := union_mem_realsIn hA hB
      refine (hc (hm hC) (union_mem_realsIn (hm hA) (hm hB))).mpr ?_
      exact (key hC).trans ((hl.union A hA B hB).trans (((key hA).union (key hB)).symm.trans
        (hl'.union _ (hm hA) _ (hm hB)).symm))
    · have hC := inter_mem_realsIn hA hB
      refine (hc (hm hC) (inter_mem_realsIn (hm hA) (hm hB))).mpr ?_
      exact (key hC).trans ((hl.inter A hA B hB).trans (((key hA).inter (key hB)).symm.trans
        (hl'.inter _ (hm hA) _ (hm hB)).symm))
    · have hC := compl_mem_realsIn hA
      refine (hc (hm hC) (compl_mem_realsIn (hm hA))).mpr ?_
      exact (key hC).trans ((hl.compl A hA).trans ((key hA).compl.symm.trans
        (hl'.compl _ (hm hA)).symm))
    · rw [hl.empty_iff A hA, hl'.empty_iff _ (hm hA)]
      exact ⟨fun h ↦ (key hA).trans h, fun h ↦ (key hA).symm.trans h⟩
    · obtain ⟨A, hA, h1⟩ := hl.surj _ (hl'.mem B hB)
      exact ⟨A, hA, (hc (hm hA) hB).mpr ((key hA).trans h1)⟩
  have h1 := h E hE hEf ((liftsAut_iff hEf).mpr hEl) (fun A hA ↦ by
    have hAN := realsIn_mono hMN hA
    exact (hc (hm hAN) hAN).mpr ((key hAN).trans (hM A hA))) A hA
  exact (key hA).symm.trans ((hc (hm hA) hA).mp h1)

end TopologyByExample.RandomAutomorphisms
