/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Int.Defs
public import Mathlib.Algebra.Group.TypeTags.Finite
import Mathlib.Basic.Countable.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Int.Order.Basic
public import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Data
import TopologyByExample.OpenProblems.Resolved.Helpers.IntegerPath

/-!
# The contact graph of the integers

The neighbours of each integer are its predecessor and successor. Fixing the
origin leaves just one possible nonidentity symmetry, reflection.

The graph and the proof that reflection can be excluded are adapted from Evgenii Pavlov's
`HomeomorphismProfilesPart03` and `HomeomorphismProfilesPart04`, written by
Antigravity (Google's Gemini 4 Neon) working under their direction. The arguments for translation,
connectedness and rigidity were rewritten when the two copies were merged.

This file was factored out and revised by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.Cayley

/-- The integers in multiplicative notation. -/
public abbrev IntG : Type := Multiplicative ℤ

/-- The two generators of the integer path. -/
@[expose] public def intIsGen (g : IntG) : Prop :=
  Multiplicative.toAdd g = 1 ∨ Multiplicative.toAdd g = -1

/-- Translating by more than the diameter plus one avoids all old neighbours. -/
public theorem int_central : HasCentralTranslates intIsGen ∅ := by
  intro D
  let B : ℤ := 2 * (D.sup (fun d ↦ (Multiplicative.toAdd d).natAbs) : ℕ) + 5
  refine ⟨Multiplicative.ofAdd B, fun t ↦ mul_comm _ _, fun t ht ↦ ?_⟩
  have bound := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) ht
  refine ⟨?_, Set.notMem_empty _, ?_⟩
  · intro hm
    have h := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hm
    simp only [toAdd_mul, toAdd_ofAdd] at h
    omega
  · intro d hd hg
    have h := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hd
    rcases hg with h | h <;> simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega

/-- An edge-invariant predicate on the integer path is constant. -/
public theorem int_connected (P : IntG → Prop)
    (h : ∀ x y : IntG, intIsGen (x⁻¹ * y) → (P x ↔ P y)) (x y : IntG) : P x ↔ P y := by
  have step (n : ℤ) : P (Multiplicative.ofAdd (n + 1)) = P (Multiplicative.ofAdd n) := by
    apply propext
    exact (h _ _ (Or.inl (by simp only [ofAdd_add, inv_mul_cancel_left, toAdd_ofAdd]))).symm
  have const := IntegerPath.eq_apply_zero (g := fun n ↦ P (Multiplicative.ofAdd n)) step
  exact Iff.of_eq ((const x.toAdd).trans (const y.toAdd).symm)

/-- The two-way infinite path on the integers. -/
private def intGraphData : RegularGraphData where
  G := IntG
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := inferInstanceAs (Countable ℤ)
  instInf := inferInstance
  IsGen := intIsGen
  one_not_gen := by simp only [intIsGen, toAdd_one, zero_ne_one, Int.reduceNeg, zero_eq_neg,
      one_ne_zero, or_self, not_false_eq_true]
  gen_inv := fun g hg ↦ by
    rcases hg with h | h <;> [right; left] <;> simp [toAdd_inv, h]
  gen_conj := fun g p ↦ by simp only [intIsGen, inv_mul_cancel_comm, Int.reduceNeg]
  connected := int_connected
  Reserved := ∅
  one_not_reserved := Set.notMem_empty _
  avoid_pair := int_central.avoid_pair
  avoid_pt := int_central.avoid_pt
  KillIdx := Unit
  instCountKill := inferInstance
  Kills := fun _ f ↦ ∀ x : IntG, Multiplicative.toAdd (f x) = -(Multiplicative.toAdd x)
  catch_all := fun f hE h1 hne ↦ by
    let g (n : ℤ) := Multiplicative.toAdd (f (Multiplicative.ofAdd n))
    have hg : Injective g :=
      Multiplicative.toAdd.injective.comp (f.injective.comp Multiplicative.ofAdd.injective)
    have hstep (n : ℤ) : |g (n + 1) - g n| = 1 := by
      have h := (hE (Multiplicative.ofAdd n) (Multiplicative.ofAdd (n + 1))).mpr
        (Or.inl (by simp))
      rw [abs_eq (by decide : (0 : ℤ) ≤ 1)]
      simp only [intIsGen, toAdd_mul, toAdd_inv] at h
      unfold g
      omega
    rcases IntegerPath.eq_self_or_neg hg (by simp [g, h1]) hstep with hid | hneg
    · exact (hne (Equiv.ext fun x ↦ Multiplicative.toAdd.injective
        (hid (Multiplicative.toAdd x)))).elim
    · exact ⟨(), fun x ↦ hneg (Multiplicative.toAdd x)⟩
  kill_step := fun _ D T ↦ by
    let B : ℤ := (D.sup (fun d ↦ (Multiplicative.toAdd d).natAbs) : ℕ) +
      (T.sup (fun t ↦ (Multiplicative.toAdd t).natAbs) : ℕ) + 5
    refine ⟨Multiplicative.ofAdd B, {Multiplicative.ofAdd (-B)}, ?_,
      fun _ _ ↦ Set.notMem_empty _, ?_, ?_, ?_, ?_⟩
    · intro t ht hm
      have hleD := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hm
      have hleT := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) ht
      have h1 : Multiplicative.toAdd (t * Multiplicative.ofAdd B) = Multiplicative.toAdd t + B := by
        simp only [toAdd_mul, toAdd_ofAdd]
      omega
    · intro t ht d hd hg
      have hleD := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hd
      have hleT := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) ht
      rcases hg with h | h <;> simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd] at h <;> omega
    · intro v hv hm
      obtain rfl := Finset.mem_singleton.mp hv
      have hleD := Finset.le_sup (f := fun d : IntG ↦ (Multiplicative.toAdd d).natAbs) hm
      have h1 : (Multiplicative.toAdd (Multiplicative.ofAdd (-B))).natAbs = B.natAbs := by simp
      omega
    · intro v hv t ht hvt
      obtain rfl := Finset.mem_singleton.mp hv
      have hleT := Finset.le_sup (f := fun u : IntG ↦ (Multiplicative.toAdd u).natAbs) ht
      have h1 := congrArg Multiplicative.toAdd hvt
      simp only [toAdd_mul, toAdd_ofAdd] at h1
      omega
    · intro f hf
      rw [Finset.mem_singleton]
      apply Multiplicative.toAdd.injective
      simpa only [ofAdd_neg, toAdd_inv, toAdd_ofAdd] using hf (Multiplicative.ofAdd B)

/-- The infinite path gives an abelian, non-torsion example for both topologies. -/
public theorem exists_integer_graph :
    ∃ H : RegularGraphData, HasEscapingProducts H.IsGen H.Reserved ∧
      (∀ a b : H.G, a * b = b * a) ∧ ¬∀ g : H.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  refine ⟨intGraphData, int_central.escapingProducts, fun a b ↦ mul_comm (G := IntG) a b, ?_⟩
  intro h
  obtain ⟨n, hn, heq⟩ := h (Multiplicative.ofAdd (1 : ℤ))
  have h0 := congrArg Multiplicative.toAdd (show (Multiplicative.ofAdd (1 : ℤ)) ^ n = 1 from heq)
  simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, Int.nsmul_eq_mul, Int.mul_one] at h0
  omega

end TopologyByExample.OpenProblems.Solutions.Cayley
