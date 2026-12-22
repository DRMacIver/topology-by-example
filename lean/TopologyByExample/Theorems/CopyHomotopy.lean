/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyResolution
import TopologyByExample.Theorems.CopyOrbits
import TopologyByExample.Theorems.ShiftTransport

/-!
# Comparing augmented chain maps modulo normalised subgroups

The twisted action preserves the subgroup relations by conjugation.
This lets us choose fillings on free orbit representatives and extend
them equivariantly while increasing the subgroup at each step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

universe u

variable {G : Type u} [Group G]

private theorem lift_mod_of_normalizes {S T : Type u} [MulAction G S] [MulAction G T]
    [IsCancelSMul G S] {H K : Subgroup G} {t : H →* G}
    (hc : ∀ h : H, ∀ k ∈ K, t h * k * (t h)⁻¹ ∈ K)
    (d : (T →₀ ℤ) →ₗ[ℤ] (S →₀ ℤ)) (r : (S →₀ ℤ) →ₗ[ℤ] (S →₀ ℤ))
    (de : ∀ (g : G) z, d (translate g z) = translate g (d z))
    (he : ∀ (h : H) z, r (translate (h : G) z) - translate (t h) (r z) ∈ rels K S)
    (hr : ∀ z, ∃ w, r z - d w ∈ rels K S) :
    ∃ P : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ),
      (∀ (h : H) z, P (translate (h : G) z) = translate (t h) (P z)) ∧
      ∀ z, r z - d (P z) ∈ rels K S := by
  choose v hv using fun b : S ↦ hr (Finsupp.single b 1)
  obtain ⟨P, hP, hsingle⟩ := extend_orbits H t v
  refine ⟨P, hP, fun z ↦ ?_⟩
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb =>
    rw [map_add, map_add, map_add, add_sub_add_comm]
    exact add_mem ha hb
  | single a n =>
    obtain ⟨h, b, hab, hval⟩ := hsingle a n
    have hs : Finsupp.single a n = n • translate (h : G) (Finsupp.single b 1) := by
      simp only [translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, hab,
        Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [hval, hs, map_smul, map_smul, de, ← smul_sub]
    apply (rels K S).smul_mem
    have hm := add_mem (he h (Finsupp.single b 1)) (transport (hc h) (hv b))
    rwa [map_sub (translate (t h)), sub_add_sub_cancel] at hm

variable (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
    (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
    (dd : ∀ n z, d n (d (n + 1) z) = 0)
    (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
    (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)

include dd de h0 in
/-- Compare augmented chain maps by strictly equivariant corrections,
allowing a larger normalised subgroup of relations in each degree. -/
theorem increasing_homotopy_of_normalizes (H : Subgroup G) (K : ℕ → Subgroup G) (t : H →* G)
    (mono : Monotone K) (n : ℕ)
    (hc : ∀ m ≤ n, ∀ h : H, ∀ k ∈ K m, t h * k * (t h)⁻¹ ∈ K m) (f g : ChainMap A d)
    (hf : ∀ m (h : H) z,
      f.app m (translate (h : G) z) - translate (t h) (f.app m z) ∈ rels (K 0) (A m))
    (hg : ∀ m (h : H) z,
      g.app m (translate (h : G) z) - translate (t h) (g.app m z) ∈ rels (K 0) (A m))
    (ih : ∀ m < n, ∀ z, d m z ∈ rels (K m) (A m) →
      ∃ w, z - d (m + 1) w ∈ rels (K (m + 1)) (A (m + 1))) :
    ∃ P : (A n →₀ ℤ) →ₗ[ℤ] (A (n + 1) →₀ ℤ),
      (∀ (h : H) z, P (translate (h : G) z) = translate (t h) (P z)) ∧
      ∀ z, d n (f.app (n + 1) z - g.app (n + 1) z - P (d n z)) ∈ rels (K n) (A n) := by
  have he (i : ℕ) (h : H) (z : A i →₀ ℤ) :
      (f.app i - g.app i) (translate (h : G) z) -
        translate (t h) ((f.app i - g.app i) z) ∈ rels (K i) (A i) := by
    rw [LinearMap.sub_apply, LinearMap.sub_apply, map_sub, sub_sub_sub_comm]
    exact rels_mono (mono (Nat.zero_le _)) (sub_mem (hf i h z) (hg i h z))
  induction n with
  | zero =>
    have hr (z) : ∃ w, (f.app 0 - g.app 0) z - d 0 w ∈ rels (K 0) (A 0) := by
      have hm : (f.app 0 - g.app 0) z ∈ LinearMap.range (d 0) := by
        rw [h0, LinearMap.sub_apply, map_sub, f.aug, g.aug, sub_self]
      obtain ⟨w, hw⟩ := hm
      exact ⟨w, by rw [hw, sub_self]; exact zero_mem _⟩
    obtain ⟨P, hp, hP⟩ := lift_mod_of_normalizes (hc 0 le_rfl) _ _ (de 0) (he 0) hr
    refine ⟨P, hp, fun z ↦ ?_⟩
    simpa only [map_sub, f.comm, g.comm, LinearMap.sub_apply] using hP (d 0 z)
  | succ n step =>
    obtain ⟨P, hp, hP⟩ := step (fun m hm ↦ hc m (hm.trans (Nat.le_succ n)))
      (fun m hm ↦ ih m (Nat.lt_succ_of_lt hm))
    let r := f.app (n + 1) - g.app (n + 1) - P.comp (d n)
    have hr (z) : ∃ w, r z - d (n + 1) w ∈ rels (K (n + 1)) (A (n + 1)) :=
      ih n (Nat.lt_succ_self n) (r z) (hP z)
    have he' (h : H) (z) :
        r (translate (h : G) z) - translate (t h) (r z) ∈ rels (K (n + 1)) (A (n + 1)) := by
      simpa only [r, LinearMap.sub_apply, LinearMap.comp_apply, map_sub, de, hp,
        sub_sub_sub_cancel_right] using he (n + 1) h z
    obtain ⟨Q, hq, hQ⟩ := lift_mod_of_normalizes (hc _ le_rfl) _ _ (de (n + 1)) he' hr
    refine ⟨Q, hq, fun z ↦ ?_⟩
    simpa only [r, LinearMap.sub_apply, LinearMap.comp_apply, dd, map_zero, sub_zero,
      map_sub, f.comm, g.comm] using hQ (d (n + 1) z)

include dd de h0

/-- A filling in degree `m+1` can use the larger subgroup `K (m+1)`.
The correction remains strictly twisted-equivariant at every step. -/
theorem increasing_homotopy (H : Subgroup G) (K : ℕ → Subgroup G) (t : H →* G)
    (mono : Monotone K) (n : ℕ)
    (hc : ∀ h : H, ∀ k ∈ K n, Commute (t h) k) (f g : ChainMap A d)
    (hf : ∀ m (h : H) z,
      f.app m (translate (h : G) z) - translate (t h) (f.app m z) ∈ rels (K 0) (A m))
    (hg : ∀ m (h : H) z,
      g.app m (translate (h : G) z) - translate (t h) (g.app m z) ∈ rels (K 0) (A m))
    (ih : ∀ m < n, ∀ z, d m z ∈ rels (K m) (A m) →
      ∃ w, z - d (m + 1) w ∈ rels (K (m + 1)) (A (m + 1))) :
    ∃ P : (A n →₀ ℤ) →ₗ[ℤ] (A (n + 1) →₀ ℤ),
      (∀ (h : H) z, P (translate (h : G) z) = translate (t h) (P z)) ∧
      ∀ z, d n (f.app (n + 1) z - g.app (n + 1) z - P (d n z)) ∈ rels (K n) (A n) := by
  refine increasing_homotopy_of_normalizes A d dd de h0 H K t mono n ?_ f g hf hg ih
  intro m hm h k hk
  rw [(hc h k (mono hm hk)).eq, mul_inv_cancel_right]
  exact hk

/-- The constant sequence recovers the comparison modulo a fixed subgroup. -/
theorem homotopy (H K : Subgroup G) (t : H →* G) (hc : ∀ h : H, ∀ k ∈ K, Commute (t h) k)
    (f g : ChainMap A d)
    (hf : ∀ n (h : H) z, f.app n (translate (h : G) z) - translate (t h) (f.app n z) ∈ rels K (A n))
    (hg : ∀ n (h : H) z, g.app n (translate (h : G) z) - translate (t h) (g.app n z) ∈ rels K (A n))
    (n : ℕ) (ih : ∀ m < n, Fills A d K m) :
    ∃ P : (A n →₀ ℤ) →ₗ[ℤ] (A (n + 1) →₀ ℤ),
      (∀ (h : H) z, P (translate (h : G) z) = translate (t h) (P z)) ∧
      ∀ z, d n (f.app (n + 1) z - g.app (n + 1) z - P (d n z)) ∈ rels K (A n) :=
  increasing_homotopy A d dd de h0 H (fun _ ↦ K) t monotone_const n hc f g hf hg ih

end TopologyByExample.Copies
