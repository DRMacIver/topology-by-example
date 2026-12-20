/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedChainStudyTransfer
public import TopologyByExample.Theorems.MarkedChainStudyActions
public import TopologyByExample.Theorems.MarkedSingularChains
import all TopologyByExample.Theorems.AsphericalOddHomology
import all TopologyByExample.Theorems.HighLeverageImplications
import TopologyByExample.Theorems.PathComponentTorsion
import Mathlib.GroupTheory.Perm.Cycle.Type

/-!
# Odd-degree torsion in aspherical spaces

A prime-order subgroup of a finite quotient with a lift to the fundamental
group detects integral torsion in a progression of odd degrees. A finite
cyclic retract works in every positive odd degree. Only the path component
of the chosen point is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.AveragedCones

open CWComplexes CWComplexes.CyclicChains Disk HighLeverage

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem of_component_chain (x : X) {p n : ℕ} (hp : p ≠ 0)
    (z : ConcreteChain ℤ (pathComponent x) (n + 1))
    (y : ConcreteChain ℤ (pathComponent x) (n + 2))
    (hy : concreteBoundary ℤ (pathComponent x) (n + 1) y = p • z)
    (hn : z ∉ LinearMap.range (concreteBoundary ℤ (pathComponent x) (n + 1))) :
    ∃ w : SingularHomology ℤ X (n + 1), w ≠ 0 ∧ p • w = 0 := by
  let u := chainIncl x (n + 1) z
  have hu : concreteBoundary ℤ X (n + 1) (chainIncl x (n + 2) y) = p • u := by
    unfold u chainIncl
    rw [← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply,
      hy, map_nsmul]
  have hc : concreteBoundary ℤ X n u = 0 := by
    apply nsmul_right_injective hp
    change p • concreteBoundary ℤ X n u = p • (0 : ConcreteChain ℤ X n)
    rw [← map_nsmul, ← hu, smul_zero]
    exact LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℤ X n) _
  let a : concreteZSucc ℤ X n := ⟨u, LinearMap.mem_ker.mpr hc⟩
  let e := (singularHomologySuccEquivConcrete ℤ X n).symm
  refine ⟨e (Submodule.Quotient.mk a), ?_, ?_⟩
  · rw [Ne, map_eq_zero_iff _ e.injective, ← Submodule.Quotient.mk_zero,
      concreteHSucc_mk_eq_iff, Submodule.coe_zero, sub_zero]
    rintro ⟨b, hb⟩
    apply hn
    refine ⟨chainProj x (n + 2) b, ?_⟩
    change concreteBoundary ℤ X (n + 1) b = chainIncl x (n + 1) z at hb
    rw [← LinearMap.comp_apply, concreteBoundary_comp_chainProj, LinearMap.comp_apply, hb,
      ← LinearMap.comp_apply, chainProj_comp_chainIncl, LinearMap.id_apply]
  rw [← map_nsmul, map_eq_zero_iff _ e.injective, ← Submodule.Quotient.mk_smul,
    ← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff, Submodule.coe_zero, sub_zero]
  exact ⟨_, hu⟩

variable [AsphericalSpace X]

/-- Odd integral torsion from a lifted cyclic action on a finite product of polygons. -/
theorem torsion_of_polygon_action (x : X) {Q I H : Type u} [Group Q] [Finite Q]
    [Fintype I] [LinearOrder I] [MulAction (FundamentalGroup X x) I] [CommGroup H]
    [Finite H] [Nontrivial H] (φ : FundamentalGroup X x →* Q) (hs : Surjective φ)
    (T : FixedData (FundamentalGroup X x) I H)
    (hf : ∀ g h, φ g = φ h → T.rot.action g = T.rot.action h)
    {n : ℕ} (ht : n + 2 = T.top) :
    ∃ w : SingularHomology ℤ X (n + 1), w ≠ 0 ∧ Nat.card H • w = 0 := by
  let := Fintype.ofFinite H
  rw [Nat.card_eq_fintype_card]
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have := asphericalSpace_pathComponent x
  let a : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  apply of_marked_chains (Y := pathComponent x) a (fundamentalGroupPathComponentEquiv x).symm
  intro A _ _ d dd de h0 hp π onto orb proj
  obtain ⟨b, -⟩ := onto 0 (ContinuousMap.const _ a)
  obtain ⟨z, y, hy, hn⟩ := T.odd_torsion φ hs hf A d dd de h0 hp b ht
    (π (n + 1)) (onto _) (orb _)
  apply of_component_chain x Fintype.card_ne_zero z (project (π (n + 2)) y)
  · rw [proj, hy]
  rintro ⟨v, hv⟩
  obtain ⟨w, rfl⟩ := project_surjective _ (onto _) v
  exact hn w ((proj _ _).symm.trans hv)

/-- For a prime-order subgroup of a finite quotient that lifts to the fundamental
group, twice the number of fixed cosets gives a period of degrees detecting torsion. -/
theorem torsion_of_lifted_prime (x : X) {Q : Type u} [Group Q] [Finite Q]
    (φ : FundamentalGroup X x →* Q) (hs : Surjective φ)
    (K : Subgroup Q) (hp : (Nat.card K).Prime)
    (ι : K →* FundamentalGroup X x) (hi : ∀ t, φ (ι t) = t.val) (m : ℕ) (hm : 0 < m) :
    ∃ w : SingularHomology ℤ X (fixedCosetCount K * m * 2 - 1), w ≠ 0 ∧ Nat.card K • w = 0 := by
  obtain ⟨_, I, _, _, _, T, ht, hf⟩ := prime_action φ K hp ι hi m
  have : Nontrivial K := Finite.one_lt_card_iff_nontrivial.mp hp.one_lt
  have hpos := Nat.mul_pos (fixedCosetCount_pos K) hm
  obtain ⟨n, hn⟩ : ∃ n, fixedCosetCount K * m * 2 = n + 2 :=
    ⟨fixedCosetCount K * m * 2 - 2, by omega⟩
  rw [hn, show n + 2 - 1 = n + 1 from rfl]
  exact torsion_of_polygon_action x φ hs T hf (ht.trans hn).symm

/-- Each prime divisor of a finite fundamental group occurs as integral torsion
in an arithmetic progression of odd degrees. -/
theorem prime_torsion_of_finite (x : X) [Finite (FundamentalGroup X x)]
    {p : ℕ} (hp : p.Prime) (hd : p ∣ Nat.card (FundamentalGroup X x)) :
    ∃ k : ℕ, 0 < k ∧ ∀ m : ℕ, 0 < m →
      ∃ w : SingularHomology ℤ X (k * m * 2 - 1), w ≠ 0 ∧ p • w = 0 := by
  let := Fintype.ofFinite (FundamentalGroup X x)
  have : Fact p.Prime := ⟨hp⟩
  rw [Nat.card_eq_fintype_card] at hd
  obtain ⟨g, hg⟩ := exists_prime_orderOf_dvd_card (G := FundamentalGroup X x) p hd
  let K := Subgroup.zpowers g
  have hk : Nat.card K = p := (Nat.card_zpowers g).trans hg
  refine ⟨fixedCosetCount K, fixedCosetCount_pos K, fun m hm ↦ ?_⟩
  rw [← hk]
  exact torsion_of_lifted_prime x (MonoidHom.id _) surjective_id K
    (hk.symm ▸ hp) K.subtype (fun _ ↦ rfl) m hm

/-- A nontrivial finite cyclic retract forces torsion in every positive odd degree. -/
theorem torsion_of_cyclic_retract (x : X) {C : Type u} [CommGroup C] [Finite C] [Nontrivial C]
    (ι : C →* FundamentalGroup X x) (φ : FundamentalGroup X x →* C)
    (hi : ∀ t, φ (ι t) = t) (a : C) (ha : ∀ t : C, t ∈ Submonoid.powers a) (n : ℕ) :
    ∃ w : SingularHomology ℤ X (2 * n + 1), w ≠ 0 ∧ Nat.card C • w = 0 := by
  obtain ⟨I, _, _, _, T, ht, hf⟩ := retract_action ι φ hi a ha (n + 1)
  exact torsion_of_polygon_action x φ (fun t ↦ ⟨_, hi t⟩) T hf (by omega)

/-- A common multiplier detects nonzero torsion in every positive odd degree
at a point with finitely generated abelian fundamental group containing torsion. -/
theorem odd_torsion_of_abelian (x : X) [Group.FG (FundamentalGroup X x)]
    (hc : ∀ a b : FundamentalGroup X x, a * b = b * a) (a : FundamentalGroup X x)
    (ha : a ≠ 1) (m : ℕ) (hm : m ≠ 0) (he : a ^ m = 1) :
    ∃ k : ℕ, 1 < k ∧ ∀ n : ℕ,
      ∃ w : SingularHomology ℤ X (2 * n + 1), w ≠ 0 ∧ k • w = 0 := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hc }
  by_contra h
  apply ha
  refine of_no_cyclic_retract ?_ a m hm he
  intro C _ _ _ ι φ hi g hg
  exact h ⟨Nat.card C, Finite.one_lt_card_iff_nontrivial.mpr inferInstance,
    torsion_of_cyclic_retract x ι φ hi g hg⟩

end TopologyByExample.AveragedCones
