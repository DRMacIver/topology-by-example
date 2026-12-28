/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Formulas

/-!
# A bounded formula for `ω`

The finite von Neumann ordinals `zfNat n`, which are the elements of `ω`, and a `Δ₀` formula which
defines the set `ω` in every transitive class.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- `Δ₀` formula characterizing the von Neumann ordinal `ω`: an ordinal containing `∅`, closed
under successor, every element of which is either `∅` or a successor. -/
def ZFFormula.isOmega (w : ℕ) : ZFFormula :=
  .and (isOrdinal w)
    (.and (bex w (isEmpty 0))
      (.and (ball w (bex (w + 1) (isSucc 1 0)))
        (ball w ((isEmpty 0).or (bex (w + 1) (isSucc 0 1))))))

theorem ZFFormula.isDelta0_isOmega (w : ℕ) : IsDelta0Formula (isOmega w) :=
  .and (isDelta0_isOrdinal w)
    (.and (.bex w (isDelta0_isEmpty 0))
      (.and (.ball w (.bex _ (isDelta0_isSucc 1 0)))
        (.ball w (.or (isDelta0_isEmpty 0) (.bex _ (isDelta0_isSucc 0 1))))))

/-- The finite von Neumann ordinal `n` inside `ZFSet.{u}`. -/
def zfNat : ℕ → ZFSet.{u}
  | 0 => ∅
  | n + 1 => insert (zfNat n) (zfNat n)

private theorem zfNat_eq_ofNat (n : ℕ) : zfNat.{u} n = ZFSet.mk (PSet.ofNat n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [zfNat, ih, PSet.ofNat]
    rfl

/-- The elements of `ω` are the finite von Neumann ordinals. -/
theorem mem_omega_iff {x : ZFSet.{u}} :
    x ∈ ZFSet.omega ↔ ∃ n : ℕ, x = zfNat n := by
  induction x using Quotient.inductionOn with
  | _ x =>
    constructor
    · rintro ⟨⟨n⟩, h⟩
      exact ⟨n, (ZFSet.sound h).trans (zfNat_eq_ofNat n).symm⟩
    · rintro ⟨n, h⟩
      rw [h, zfNat_eq_ofNat]
      exact ⟨⟨n⟩, PSet.Equiv.rfl⟩

theorem isOrdinal_zfNat (n : ℕ) : (zfNat.{u} n).IsOrdinal := by
  induction n with
  | zero => exact ZFSet.isOrdinal_empty
  | succ n ih => exact ZFSet.isOrdinal_succ ih

theorem isOrdinal_omega : ZFSet.IsOrdinal (ZFSet.omega.{u}) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun y hy => ?_, fun y hy => ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    clear hy
    induction n with
    | zero => exact ZFSet.empty_subset _
    | succ n ih =>
      intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
      · exact mem_omega_iff.mpr ⟨n, rfl⟩
      · exact ih hzn
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    exact isOrdinal_zfNat n

theorem realize_isOmega_iff {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {w : ℕ} {ρ : ℕ → ZFSet.{u}} (hw : ρ w ∈ M) :
    Realize M (isOmega w) ρ ↔ ρ w = ZFSet.omega := by
  rw [isOmega, realize_and, realize_and, realize_and,
    realize_isOrdinal hM hw,
    realize_bex_of_transitive hM hw,
    realize_ball_of_transitive hM hw,
    realize_ball_of_transitive hM hw]
  constructor
  · rintro ⟨_, ⟨z, hzw, hz0⟩, hsucc, hcases⟩
    rw [realize_isEmpty hM (hM hw hzw)] at hz0
    simp only [envCons_zero] at hz0
    have h0 : (∅ : ZFSet.{u}) ∈ ρ w := hz0 ▸ hzw
    have hsub : ZFSet.omega ⊆ ρ w := by
      intro x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      clear hx
      induction n with
      | zero => exact h0
      | succ n ih =>
        have hstep := hsucc (zfNat n) ih
        rw [realize_bex_of_transitive hM (by simpa using hw)] at hstep
        obtain ⟨s, hsw, hs⟩ := hstep
        rw [realize_isSucc hM (x := 1) (y := 0) (by simpa using hM hw ih) (hM hw hsw)] at hs
        simp only [envCons_zero, envCons_succ] at hs
        change insert (zfNat n) (zfNat n) ∈ ρ w
        exact hs ▸ hsw
    have hsup : ρ w ⊆ ZFSet.omega := by
      intro x hx
      induction x using ZFSet.inductionOn with
      | h x ih =>
        have hc := hcases x hx
        rw [realize_or, realize_isEmpty hM (hM hw hx),
          realize_bex_of_transitive hM (by simpa using hw)] at hc
        simp only [envCons_zero] at hc
        rcases hc with rfl | ⟨k, hkw, hk⟩
        · exact ZFSet.omega_zero
        · rw [realize_isSucc hM (x := 0) (y := 1) (hM hw hkw) (by simpa using hM hw hx)] at hk
          simp only [envCons_zero, envCons_succ] at hk
          have hkx : k ∈ x := by rw [hk]; exact ZFSet.mem_insert k k
          rw [hk]
          exact ZFSet.omega_succ (ih k hkx hkw)
    exact le_antisymm hsup hsub
  · intro heq
    refine ⟨heq ▸ isOrdinal_omega, ⟨∅, heq ▸ ZFSet.omega_zero, ?_⟩, ?_, ?_⟩
    · rw [realize_isEmpty hM (hM hw (heq ▸ ZFSet.omega_zero))]
      rfl
    · intro n hn
      rw [realize_bex_of_transitive hM (by simpa using hw)]
      have hns : insert n n ∈ ρ w := heq ▸ ZFSet.omega_succ (heq ▸ hn)
      refine ⟨insert n n, hns, ?_⟩
      rw [realize_isSucc hM (x := 1) (y := 0) (by simpa using hM hw hn) (hM hw hns)]
      rfl
    · intro n hn
      rw [realize_or, realize_isEmpty hM (hM hw hn),
        realize_bex_of_transitive hM (by simpa using hw)]
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (heq ▸ hn)
      cases k with
      | zero => exact Or.inl rfl
      | succ k =>
        right
        have hkw : zfNat k ∈ ρ w := heq ▸ mem_omega_iff.mpr ⟨k, rfl⟩
        refine ⟨zfNat k, hkw, ?_⟩
        rw [realize_isSucc hM (x := 0) (y := 1) (hM hw hkw) (by simpa using hM hw hn)]
        rfl

end TopologyByExample.Forcing
