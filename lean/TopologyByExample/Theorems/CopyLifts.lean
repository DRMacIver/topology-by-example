/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyOrbits
import Mathlib.GroupTheory.NoncommCoprod

/-!
# Lifting subgroup homomorphisms to a free resolution

Extend the chain map one degree at a time, retaining the fact that the
most recently constructed map preserves boundaries. In particular the
projection away from a commuting factor lifts to an augmented chain map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

universe u

variable {G : Type u} [Group G]
  (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
  (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
  (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
  (hp : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))

include dd de h0 hp

/-- Lift a homomorphism on a subgroup to an augmented chain map equivariant
with respect to that homomorphism. -/
theorem lift (H : Subgroup G) (t : H →* G) :
    ∃ f : ChainMap A d, ∀ n (h : H) z, f.app n (translate (h : G) z) =
      translate (t h) (f.app n z) := by
  classical
  let E (n : ℕ) := {f : (A n →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ) //
    (∀ (h : H) z, f (translate (h : G) z) = translate (t h) (f z)) ∧
      ∀ z, f (d n z) ∈ LinearMap.range (d n)}
  obtain ⟨f₀, he, hf₀⟩ := extend_orbits H t (fun b : A 0 ↦ Finsupp.single b 1)
  have ha (z) : augmentation (A 0) (f₀ z) = augmentation (A 0) z := by
    induction z using Finsupp.induction_linear with
    | zero => simp only [map_zero]
    | add _ _ hx hy => rw [map_add, map_add, map_add, hx, hy]
    | single a k =>
      obtain ⟨g, b, -, hb⟩ := hf₀ a k
      rw [hb, map_smul, augmentation_translate]
      simp only [augmentation, Finsupp.lsum_single, LinearMap.id_apply, smul_eq_mul, mul_one]
  let start : E 0 := ⟨f₀, he, fun z ↦ (h0 _).mpr ((ha _).trans ((h0 _).mp ⟨z, rfl⟩))⟩
  have step (n : ℕ) (f : E n) :
      ∃ g : E (n + 1), ∀ z, d n (g.val z) = f.val (d n z) := by
    choose v hv using fun b : A (n + 1) ↦ f.property.2 (Finsupp.single b 1)
    obtain ⟨g, heg, hg⟩ := extend_orbits H t v
    have hcomm (z) : d n (g z) = f.val (d n z) := by
      induction z using Finsupp.induction_linear with
      | zero => simp only [map_zero]
      | add _ _ hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
      | single a k =>
        obtain ⟨h, b, rfl, hb⟩ := hg a k
        rw [hb, map_smul, de, hv, ← f.property.1, ← de, ← map_smul, ← map_smul]
        simp only [translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
          Finsupp.smul_single, smul_eq_mul, mul_one]
    refine ⟨⟨g, heg, fun z ↦ hp n _ ?_⟩, hcomm⟩
    rw [hcomm, dd, map_zero]
  choose next hnext using step
  let F : ∀ n, E n := Nat.rec start next
  exact ⟨⟨fun n ↦ (F n).val, ha, fun n ↦ hnext n (F n)⟩, fun n ↦ (F n).property.1⟩

/-- Lift projection onto the second of two commuting subgroups with
trivial intersection. The resulting map is invariant under the first
subgroup and equivariant under the second. -/
theorem retract (H K : Subgroup G) (hc : ∀ h ∈ H, ∀ k ∈ K, Commute h k)
    (hd : Disjoint H K) :
    ∃ r : ChainMap A d,
      (∀ n h, h ∈ H → ∀ z, r.app n (translate h z) = r.app n z) ∧
      (∀ n k, k ∈ K → ∀ z, r.app n (translate k z) = translate k (r.app n z)) := by
  let j : H × K →* G := H.subtype.noncommCoprod K.subtype fun h k ↦
    hc h h.property k k.property
  let e : H × K ≃* j.range :=
    MonoidHom.ofInjective (f := j) (Subgroup.mul_injective_of_disjoint hd)
  let t : j.range →* G := K.subtype.comp ((MonoidHom.snd H K).comp e.symm.toMonoidHom)
  obtain ⟨r, hr⟩ := lift A d dd de h0 hp j.range t
  have he (n : ℕ) (h : H) (k : K) (z) :
      r.app n (translate ((h : G) * (k : G)) z) = translate (k : G) (r.app n z) := by
    have hh := hr n (e (h, k)) z
    change r.app n (translate ((h : G) * (k : G)) z) =
      translate ((e.symm (e (h, k))).2 : G) (r.app n z) at hh
    rwa [e.symm_apply_apply] at hh
  refine ⟨r, fun n h hh z ↦ ?_, fun n k hk z ↦ ?_⟩
  · simpa only [Subgroup.coe_one, mul_one, translate_one] using he n ⟨h, hh⟩ 1 z
  · simpa only [Subgroup.coe_one, one_mul] using he n 1 ⟨k, hk⟩ z

end TopologyByExample.Copies
