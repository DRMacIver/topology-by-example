/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Statement
public import TopologyByExample.Forcing.CountableTests.Principle
public import TopologyByExample.Forcing.CohenSymmetry.Maps
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Gaps and intersections under a coding of the row indices

Restricting a set code to its prescribed coordinates ignores all
irrelevant pairs. Thus arbitrary codes for the tested array suffice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open CohenSymmetry PsiCohen

variable {I : Type} {a X Z : ZFSet.{0}} {A : I → Set ℕ} (e : Coding I a)

/-- A bounded interval of missing entries is independent of the coding. -/
theorem gaps_iff (h : ∀ i n, ZFSet.pair (e.enc i) (zfNat n) ∈ X ↔ n ∈ A i)
    (B : Set I) : GapsAt ZFSet.omega X (e.image B) ↔ Gaps A B := by
  constructor
  · rintro ⟨k, hk, hn⟩
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hk
    refine ⟨l, fun n ↦ ?_⟩
    obtain ⟨i, hi, hgap⟩ := hn _ (zfNat_mem_omega n)
    obtain ⟨j, rfl⟩ := e.onto i (e.image_sub B hi)
    refine ⟨j, e.mem_image.mp hi, fun m hmn hlm h' ↦ ?_⟩
    exact hgap _ (zfNat_mem_iff.mpr hmn) (fun hml ↦ hlm.not_gt (zfNat_mem_iff.mp hml))
      ((h j m).mpr h')
  rintro ⟨l, hn⟩
  refine ⟨_, zfNat_mem_omega l, fun n hno ↦ ?_⟩
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp hno
  obtain ⟨i, hi, hgap⟩ := hn r
  refine ⟨_, e.mem_image.mpr hi, fun m hm hml h' ↦ ?_⟩
  obtain ⟨s, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hm hno)
  exact hgap _ (zfNat_mem_iff.mp hm) (le_of_not_gt fun hsl ↦ hml (zfNat_mem_iff.mpr hsl))
    ((h i s).mp h')

/-- Meeting a union of rows unboundedly is meeting it infinitely. -/
theorem meets_iff (h : ∀ i n, ZFSet.pair (e.enc i) (zfNat n) ∈ X ↔ n ∈ A i)
    {U : Set ℕ} (hz : ∀ n, zfNat n ∈ Z ↔ n ∈ U) (B : Set I) :
    Meets ZFSet.omega X Z (e.image B) ↔ ((⋃ i ∈ B, A i) ∩ U).Infinite := by
  rw [Set.infinite_iff_exists_gt]
  constructor
  · intro hi k
    obtain ⟨n, hn, hkn, hnz, i, hb, hnx⟩ := hi _ (zfNat_mem_omega k)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, rfl⟩ := e.onto i (e.image_sub B hb)
    exact ⟨m, ⟨Set.mem_iUnion₂.mpr ⟨j, e.mem_image.mp hb, (h j m).mp hnx⟩,
      (hz m).mp hnz⟩, zfNat_mem_iff.mp hkn⟩
  intro hi k hk
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, ⟨hnx, hnz⟩, hln⟩ := hi l
  obtain ⟨i, hb, hni⟩ := Set.mem_iUnion₂.mp hnx
  exact ⟨_, zfNat_mem_omega n, zfNat_mem_iff.mpr hln, (hz n).mpr hnz, _,
    e.mem_image.mpr hb, (h i n).mpr hni⟩

end TopologyByExample.Forcing.PropertyDCohen
