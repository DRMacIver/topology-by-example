/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Wip.FiniteT0FastKlein
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Preserving higher homology under attachments along circles

Crossing the Klein bottle with a circle shifts a copy of its positive
homology into degrees at least two. Both integral torsion and nonzero
rational homology there survive gluing along a circle by exactness of
Mayer–Vietoris, even when the gluing kills first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset

open CWComplexes Pi1Cert.Examples Function Set

/-- Nonvanishing rational homology and integral torsion in degrees at
least `d`. The degrees of the two classes need not agree. -/
structure HigherHomology (X : Type) [TopologicalSpace X] (d : ℕ) : Prop where
  rational : ¬ ∀ n, d ≤ n → Subsingleton (SingularHomology ℚ X n)
  torsion : ¬ ∀ n, d ≤ n → ∀ (x : SingularHomology ℤ X n) (k : ℕ),
    k ≠ 0 → k • x = 0 → x = 0

namespace HigherHomology

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {d : ℕ}

theorem not_rationallyAcyclic (h : HigherHomology X 2) : ¬ RationallyAcyclicSpace X :=
  fun ha ↦ h.rational fun n hn ↦ ha.vanish n (by omega)

theorem not_torsionFree (h : HigherHomology X 2) : ¬ TorsionFreeHomologySpace X :=
  fun ha ↦ h.torsion fun n _ ↦ ha.out n

private theorem transport (h : HigherHomology X d) (k : ℕ)
    (f : ∀ (R : Type) [CommRing R] (n : ℕ), d ≤ n →
      ∃ g : SingularHomology R X n →ₗ[R] SingularHomology R Y (n + k), Injective g) :
    HigherHomology Y (d + k) := by
  constructor
  · intro hy
    apply h.rational
    intro n hn
    obtain ⟨g, hg⟩ := f ℚ n hn
    exact ⟨fun x y ↦ hg ((hy _ (Nat.add_le_add_right hn k)).elim (g x) (g y))⟩
  · intro hy
    apply h.torsion
    intro n hn x m hm hx
    obtain ⟨g, hg⟩ := f ℤ n hn
    apply hg
    rw [map_zero]
    exact hy _ (Nat.add_le_add_right hn k) _ m hm (by rw [← map_nsmul, hx, map_zero])

theorem circle (h : HigherHomology X d) :
    HigherHomology (circle4Code.Space × X) (d + 1) := by
  apply h.transport 1
  intro R _ n _
  let e := CircleProduct.split R X n
  refine ⟨e.symm.toLinearMap.comp (LinearMap.inr _ _ _), fun x y he ↦ ?_⟩
  exact congrArg Prod.snd (e.symm.injective he)

theorem of_equiv (h : HigherHomology X d) (e : ContinuousMap.HomotopyEquiv X Y) :
    HigherHomology Y d := by
  apply h.transport 0
  intro R _ n _
  let a := homotopyEquivSingularHomologyEquiv R e n
  exact ⟨a.toLinearMap, a.injective⟩

theorem union {U V : Set X} (h : HigherHomology U 2)
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (empty : ∀ (R : Type) [CommRing R] (n : ℕ), 2 ≤ n →
      Subsingleton (SingularHomology R (U ∩ V : Set X) n)) : HigherHomology X 2 := by
  apply h.transport 0
  intro R _ n hn
  have inj : Injective (mayerVietorisOut R U V n) := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨y, rfl⟩ := (mayerVietoris_exact_mid R hu hv hc n x).mp hx
    rw [(empty R n hn).elim y 0, map_zero]
  refine ⟨(mayerVietorisOut R U V n).comp (LinearMap.inl _ _ _), fun x y he ↦ ?_⟩
  exact congrArg Prod.fst (inj he)

theorem klein : HigherHomology (circle4Code.Space × kleinQuotientCode.Space) 2 := by
  have h := FastKlein.kleinQuotientData.agrees
  apply circle (d := 1)
  constructor
  · exact fun hv ↦ Bool.false_ne_true
      (h.rationallyAcyclic.mp ⟨kleinQuotient_pathConnectedSpace, hv⟩)
  · intro hv
    apply Bool.false_ne_true
    apply h.torsionFreeHomology.mp
    constructor
    rintro (_ | n) x k hk hx
    · have := kleinQuotient_pathConnectedSpace
      let e := pathConnectedSingularHomologyZeroEquiv ℤ (X := kleinQuotientCode.Space)
      have hz := congrArg e hx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hz
      exact e.injective (((mul_eq_zero.mp hz).resolve_left (by exact_mod_cast hk)).trans
        (map_zero e).symm)
    exact hv _ (Nat.succ_pos _) x k hk hx

assert_standard_axioms klein
assert_standard_axioms union

end HigherHomology

end TopologyByExample.FinitePoset
