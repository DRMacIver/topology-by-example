/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CyclicDiskPeriodic
import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
import Mathlib.GroupTheory.Perm.Cycle.Type

/-!
# Rotations indexed by cosets of a subgroup of prime order

Choose a representative for each left coset. Left multiplication defines
the rotation labels by comparing the resulting representatives. A subgroup
of prime order acts freely on its nonfixed cosets, where an equivariant
choice of vertices is therefore possible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes.CyclicChains.Disk

universe u

variable {G I H : Type u} [Group G] [MulAction G I] [CommGroup H]

private theorem choose_base (r : Rotation G I H) (ρ : H →* G)
    (hp : (Nat.card H).Prime) (J : Finset I) (hj : ∀ i, i ∈ J ↔ ∀ h, ρ h • i = i) :
    ∃ a : I → H, ∀ i ∉ J, ∀ h, r.val (ρ h) i * a i = a (ρ h • i) := by
  classical
  have : Fact (Nat.card H).Prime := ⟨hp⟩
  have hfree (i : I) (hi : i ∉ J) (h : H) (hh : ρ h • i = i) : h = 1 := by
    by_contra hn
    apply hi
    refine (hj i).mpr fun k ↦ ?_
    obtain ⟨n, rfl⟩ := mem_powers_of_prime_card (g' := k) rfl hn
    change ρ (h ^ n) • i = i
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, map_mul, mul_smul, hh, ih]
  let : MulAction H I := MulAction.compHom _ ρ
  let q : I → MulAction.orbitRel.Quotient H I := Quotient.mk _
  let b (i : I) := (q i).out
  have hb (i : I) : ∃ h, ρ h • b i = i := Quotient.eq.mp (Quotient.out_eq (q i)).symm
  choose c hc using hb
  refine ⟨fun i ↦ r.val (ρ (c i)) (b i), fun i hi h ↦ ?_⟩
  have hbi : b (ρ h • i) = b i :=
    congrArg Quotient.out (show q (ρ h • i) = q i from Quotient.eq.mpr ⟨h, rfl⟩)
  have hci : c (ρ h • i) = h * c i := by
    have he : ρ (c (ρ h • i) * (c i)⁻¹) • i = ρ h • i := by
      rw [map_mul, map_inv, mul_smul, inv_smul_eq_iff.mpr (hc i).symm, ← hbi, hc]
    have hf : h⁻¹ * (c (ρ h • i) * (c i)⁻¹) = 1 :=
      hfree i hi _ (by rw [map_mul, map_inv, mul_smul, he, inv_smul_smul])
    exact eq_mul_of_mul_inv_eq (inv_mul_eq_one.mp hf).symm
  dsimp only
  rw [hbi, hci, map_mul, r.mul, hc]

private theorem for_prime [Finite I] [Nontrivial H] (hp : (Nat.card H).Prime)
    (ρ : H →* G) (r : Rotation G I H)
    (hf : ∀ i h, ρ h • i = i → r.val (ρ h) i = 1 → h = 1)
    (m : ℕ) (f : Fin m → I) (hi : Function.Injective f)
    (hf' : ∀ j h, ρ h • f j = f j) :
    ∃ T : FixedData G I H, m ≤ T.J.card := by
  classical
  let := Fintype.ofFinite I
  let J := Finset.univ.filter fun i : I ↦ ∀ h, ρ h • i = i
  have hj (i : I) : i ∈ J ↔ ∀ h, ρ h • i = i := by simp [J]
  obtain ⟨a, ha⟩ := choose_base r ρ hp J hj
  have : Fact (Nat.card H).Prime := ⟨hp⟩
  obtain ⟨g, hg⟩ := exists_ne (1 : H)
  refine ⟨⟨ρ, g, fun _ ↦ mem_powers_of_prime_card rfl hg, r, J, a,
    fun i hi ↦ (hj i).mp hi, fun i hi h ↦ hf i h ((hj i).mp hi h), ha⟩, ?_⟩
  let e (j : Fin m) : J := ⟨f j, (hj _).mpr (hf' j)⟩
  have he : Function.Injective e := fun _ _ h ↦ hi (congrArg Subtype.val h)
  simpa using Fintype.card_le_of_injective e he

/-- A nontrivial finite group admits tensor actions with an arbitrarily
large fixed subproduct for a subgroup of prime order. -/
theorem with_cosets [Finite G] [Nontrivial G] (m : ℕ) {P : Prop}
    (h : ∀ (I H : Type u) [Fintype I] [LinearOrder I] [MulAction G I]
      [CommGroup H] [Fintype H] [Nontrivial H] (T : FixedData G I H), m ≤ T.J.card → P) :
    P := by
  classical
  let := Fintype.ofFinite G
  obtain ⟨p, hp, hd⟩ := Nat.exists_prime_and_dvd (Fintype.one_lt_card (α := G)).ne'
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card (G := G) p hd
  let H := Subgroup.zpowers x
  have hc : Nat.card H = p := (Nat.card_zpowers x).trans hx
  let := Fintype.ofFinite H
  have : Nontrivial H := Fintype.one_lt_card_iff_nontrivial.mp
    (by rw [← Nat.card_eq_fintype_card, hc]; exact hp.one_lt)
  let : CommGroup H := IsCyclic.commGroup
  let I := (G ⧸ H) × Fin m
  let := Fintype.ofFinite I
  let : LinearOrder I := LinearOrder.lift' (Fintype.equivFin I) (Fintype.equivFin I).injective
  let : MulAction G I := {
    smul g i := (g • i.1, i.2)
    one_smul i := Prod.ext (one_smul _ _) rfl
    mul_smul g k i := Prod.ext (mul_smul _ _ _) rfl }
  choose s hs using (QuotientGroup.mk_surjective (s := H))
  let b (i : I) := s i.1
  have hb (g : G) (i : I) : (b (g • i))⁻¹ * (g * b i) ∈ H := by
    apply QuotientGroup.eq.mp
    change (s (g • i.1) : G ⧸ H) = g • (s i.1 : G ⧸ H)
    rw [hs, hs]
  let r : Rotation G I H := {
    val g i := ⟨_, hb g i⟩
    one i := Subtype.ext (by change (b (1 • i))⁻¹ * (1 * b i) = (1 : G); simp)
    mul g k i := Subtype.ext (by
      change (b ((g * k) • i))⁻¹ * (g * k * b i) =
        (b (g • k • i))⁻¹ * (g * b (k • i)) * ((b (k • i))⁻¹ * (k * b i))
      rw [mul_smul]
      group) }
  have hf (i : I) (t : H) (he : t.val • i = i) (ht : r.val t.val i = 1) : t = 1 := by
    have heq : (b (t.val • i))⁻¹ * (t.val * b i) = 1 := congrArg Subtype.val ht
    rw [he, inv_mul_eq_one] at heq
    exact Subtype.ext (mul_right_cancel (heq.symm.trans (one_mul _).symm))
  let f (j : Fin m) : I := ((1 : G), j)
  have hfi : Function.Injective f := fun _ _ he ↦ congrArg Prod.snd he
  have hfm (j : Fin m) (t : H) : t.val • f j = f j := by
    refine Prod.ext ?_ rfl
    change (↑(t.val * (1 : G)) : G ⧸ H) = ↑(1 : G)
    symm
    exact QuotientGroup.eq.mpr (by simp)
  obtain ⟨T, hT⟩ := for_prime (hc.symm ▸ hp) H.subtype r hf m f hfi hfm
  exact h I H T hT

end TopologyByExample.CWComplexes.CyclicChains.Disk
