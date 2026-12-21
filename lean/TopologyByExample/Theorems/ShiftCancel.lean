/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyHomotopy
public import TopologyByExample.Theorems.CopyLifts
import all TopologyByExample.Theorems.CopyAcyclic

/-!
# Cancellation modulo a larger subgroup

Two commuting copies of a subgroup are used to fill cycles after passing
to a larger subgroup. Lower-degree cycles may require successive increases
of the subgroup of relations before they bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

universe u

variable {G : Type u} [Group G] (A : ℕ → Type u) [∀ n, MulAction G (A n)]
  [∀ n, IsCancelSMul G (A n)] (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
  (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
  (hp : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))

include dd de h0 hp

/-- A cycle modulo the first copy bounds modulo a subgroup containing both
copies and the conjugations to the second copy and to the diagonal. -/
theorem shift_cancel (H L : Subgroup G) (K : ℕ → Subgroup G)
    (mono : Monotone K) (n : ℕ) (a b : G) (hHL : H ≤ L) (hKL : K n ≤ L)
    (ha : a ∈ L) (hb : b ∈ L) (hc : ∀ h ∈ H, ∀ k ∈ K n, Commute h k)
    (hd : Disjoint H (K n)) (hK : ∀ h ∈ H, a * h * a⁻¹ ∈ K 0)
    (hb' : ∀ h ∈ H, b * h * b⁻¹ = h * (a * h * a⁻¹))
    (ih : ∀ m < n, ∀ z, d m z ∈ rels (K m) (A m) →
      ∃ w, z - d (m + 1) w ∈ rels (K (m + 1)) (A (m + 1)))
    (z : A (n + 1) →₀ ℤ) (hz : d n z ∈ rels H (A n)) :
    ∃ w, z - d (n + 1) w ∈ rels L (A (n + 1)) := by
  let I := identity A d
  let B := I.shift b de
  let F := I.shift a de
  let t := (MulAut.conj a).toMonoidHom.comp H.subtype
  have ht (h : H) : t h ∈ K 0 := hK h h.property
  have ht' (h : H) : t h ∈ K n := mono (Nat.zero_le n) (ht h)
  have diag (m) (h : H) (v) :
      B.app m (translate (h : G) v) = translate (h : G) (translate (t h) (B.app m v)) := by
    have he : b * (h : G) = (h : G) * t h * b := by
      change b * (h : G) = (h : G) * (a * h * a⁻¹) * b
      rw [← hb' h h.property, inv_mul_cancel_right]
    change translate b (translate (h : G) v) = translate (h : G) (translate (t h) (translate b v))
    rw [← translate_mul, ← translate_mul, ← translate_mul, he]
  have hB (m) (h : H) (v) :
      B.app m (translate (h : G) v) - translate (h : G) (B.app m v) ∈ rels (K 0) (A m) := by
    rw [diag, ← translate_mul, (hc h h.property _ (ht' h)).eq, translate_mul]
    exact diff_mem_rels (ht h) _
  obtain ⟨P, he, hP⟩ := increasing_homotopy A d dd de h0 H K H.subtype mono n
    (fun h ↦ hc h h.property) I B (fun _ _ _ ↦ by simp [I, identity]) hB ih
  let y := z - B.app (n + 1) z - P (d n z)
  have hy : d n y ∈ rels (K n) (A n) := hP z
  obtain ⟨R, hH, hR⟩ := retract A d dd de h0 hp H (K n) hc hd
  let M := rels L (A (n + 1)) ⊔ LinearMap.range (d (n + 1))
  have h₁ : y - R.app (n + 1) y ∈ M :=
    compare_mod A d dd de h0 hp (K n) L (K n).subtype (fun k ↦ hKL k.property) I R
      (fun _ _ _ ↦ rfl) (fun m k ↦ hR m k k.property) n y hy
  have h₂ : R.app (n + 1) (B.app (n + 1) z) - F.app (n + 1) z ∈ M := by
    apply compare_mod A d dd de h0 hp H L t (fun h ↦ hKL (ht' h)) (R.comp B) F _ _ n z hz
    · intro m h v
      simp only [ChainMap.comp, LinearMap.comp_apply, diag, hH m h h.property, hR m _ (ht' h)]
    · intro m h v
      change translate a (translate (h : G) v) = translate (a * h * a⁻¹) (translate a v)
      rw [← translate_mul, ← translate_mul, inv_mul_cancel_right]
  have h₃ : R.app (n + 1) z ∈ M := by
    apply (le_sup_right : LinearMap.range (d (n + 1)) ≤ M)
    apply hp
    rw [R.comm]
    exact invariant_zero H _ (hH n) hz
  have h₄ : R.app (n + 1) (P (d n z)) = 0 := by
    apply invariant_zero H ((R.app (n + 1)).comp P) _ hz
    intro h hh v
    simp only [LinearMap.comp_apply, he ⟨h, hh⟩, Subgroup.subtype_apply, hH _ h hh]
  have le : rels L (A (n + 1)) ≤ M := le_sup_left
  have h₅ : B.app (n + 1) z - F.app (n + 1) z ∈ M := by
    rw [← sub_sub_sub_cancel_right _ _ z]
    exact sub_mem (le (diff_mem_rels hb z)) (le (diff_mem_rels ha z))
  have h₆ : P (d n z) ∈ M :=
    le (map_relations H L H.subtype (fun h ↦ hHL h.property) _ he hz)
  have hz' : z ∈ M := by
    have h := add_mem (add_mem (add_mem (sub_mem h₁ h₂) h₃) h₅) h₆
    unfold y at h
    rw [map_sub, map_sub, h₄] at h
    convert h using 1
    abel
  obtain ⟨v, hv, _, ⟨w, rfl⟩, rfl⟩ := Submodule.mem_sup.mp hz'
  exact ⟨w, by rwa [add_sub_cancel_right]⟩

end TopologyByExample.Copies
