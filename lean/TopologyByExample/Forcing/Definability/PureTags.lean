/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Parameter-free definitions with numerical tags

Statements about pairs whose first component is a fixed numeral, as they occur in codes of formulas,
are `PureDelta0`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PureDelta0

open ZFFormula

/-- `ρ y = ZFSet.pair (zfNat n) (ρ x)` is `PureDelta0`. -/
theorem isTagged (n x y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ y = ZFSet.pair (zfNat.{u} n) (ρ x)) :=
  (bex_pair y ((isNat n 1).and (eq 0 (x + 2)))).of_iff fun ρ =>
    ⟨fun ⟨a, b, heq, h1, h2⟩ => by
      simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at heq; exact heq,
     fun heq => ⟨zfNat n, ρ x, heq, rfl, rfl⟩⟩

/-- `ρ y = ZFSet.pair (zfNat n) (ZFSet.pair (ρ a) (ρ b))` is `PureDelta0`. -/
theorem isTaggedPair (n a b y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ y = ZFSet.pair (zfNat.{u} n) (ZFSet.pair (ρ a) (ρ b))) :=
  (bex_pair y ((isNat n 1).and (isPair (a + 2) (b + 2) 0))).of_iff fun ρ =>
    ⟨fun ⟨u, v, heq, h1, h2⟩ => by
      simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at heq; exact heq,
     fun heq => ⟨zfNat n, ZFSet.pair (ρ a) (ρ b), heq, rfl, rfl⟩⟩

/-- `ZFSet.pair (zfNat n) (ρ x) ∈ ρ r` is `PureDelta0`. -/
theorem tagged_mem (n x r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (zfNat.{u} n) (ρ x) ∈ ρ r) :=
  (bex r (isTagged n (x + 1) 0)).of_iff fun ρ =>
    ⟨fun ⟨u, hu, heq⟩ => by simp only [envCons_zero, envCons_succ] at heq; exact heq ▸ hu,
     fun h => ⟨ZFSet.pair (zfNat n) (ρ x), h, rfl⟩⟩

/-- `ZFSet.pair (zfNat n) (ZFSet.pair (ρ a) (ρ b)) ∈ ρ r` is `PureDelta0`. -/
theorem taggedPair_mem (n a b r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (zfNat.{u} n) (ZFSet.pair (ρ a) (ρ b)) ∈ ρ r) :=
  (bex r (isTaggedPair n (a + 1) (b + 1) 0)).of_iff fun ρ =>
    ⟨fun ⟨u, hu, heq⟩ => by simp only [envCons_zero, envCons_succ] at heq; exact heq ▸ hu,
     fun h => ⟨ZFSet.pair (zfNat n) (ZFSet.pair (ρ a) (ρ b)), h, rfl⟩⟩

/-- `ZFSet.pair (ZFSet.pair (zfNat n) (ρ x)) (ρ z) ∈ ρ r` is `PureDelta0`. -/
theorem tagged_pair_mem (n x z r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (zfNat.{u} n) (ρ x)) (ρ z) ∈ ρ r) :=
  (bex_pair_mem r ((isTagged n (x + 2) 1).and (eq 0 (z + 2)))).of_iff fun ρ =>
    ⟨fun ⟨a, b, hp, h1, h2⟩ => by
      simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
     fun hp => ⟨ZFSet.pair (zfNat n) (ρ x), ρ z, hp, rfl, rfl⟩⟩

/-- `ZFSet.pair (ZFSet.pair (zfNat n) (ZFSet.pair (ρ a) (ρ b))) (ρ z) ∈ ρ r` is `PureDelta0`. -/
theorem taggedPair_pair_mem (n a b z r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (zfNat.{u} n) (ZFSet.pair (ρ a) (ρ b))) (ρ z) ∈ ρ r) :=
  (bex_pair_mem r ((isTaggedPair n (a + 2) (b + 2) 1).and (eq 0 (z + 2)))).of_iff fun ρ =>
    ⟨fun ⟨u, v, hp, h1, h2⟩ => by
      simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
     fun hp => ⟨ZFSet.pair (zfNat n) (ZFSet.pair (ρ a) (ρ b)), ρ z, hp, rfl, rfl⟩⟩

/-- `ZFSet.pair (ZFSet.pair (zfNat n) (ZFSet.pair (ρ a) (ρ b))) (zfNat m) ∈ ρ r` is `PureDelta0`. -/
theorem taggedPair_nat_mem (n a b m r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (zfNat.{u} n) (ZFSet.pair (ρ a) (ρ b))) (zfNat.{u} m) ∈ ρ r) :=
  (bex_pair_mem r ((isTaggedPair n (a + 2) (b + 2) 1).and (isNat m 0))).of_iff fun ρ =>
    ⟨fun ⟨u, v, hp, h1, h2⟩ => by
      simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
     fun hp => ⟨ZFSet.pair (zfNat n) (ZFSet.pair (ρ a) (ρ b)), zfNat m, hp, rfl, rfl⟩⟩

/-- `ZFSet.pair (ZFSet.pair (zfNat n) (ρ x)) (insert (ρ d) (ρ d)) ∈ ρ r` is `PureDelta0`. -/
theorem tagged_succ_mem (n x d r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (zfNat.{u} n) (ρ x)) (insert (ρ d) (ρ d)) ∈ ρ r) :=
  (bex_pair_mem r ((isTagged n (x + 2) 1).and (isSucc (d + 2) 0))).of_iff fun ρ =>
    ⟨fun ⟨u, v, hp, h1, h2⟩ => by
      simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
     fun hp => ⟨ZFSet.pair (zfNat n) (ρ x), insert (ρ d) (ρ d), hp, rfl, rfl⟩⟩

/-- `ZFSet.pair (ZFSet.pair (zfNat n) (ZFSet.pair (ρ a) (ρ b))) (insert (ρ d₁ ∪ ρ d₂) ...)` in
`ρ r`. -/
theorem taggedPair_succUnion_mem (n a b d₁ d₂ r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (zfNat.{u} n) (ZFSet.pair (ρ a) (ρ b)))
        (insert (ρ d₁ ∪ ρ d₂) (ρ d₁ ∪ ρ d₂)) ∈ ρ r) :=
  (bex_pair_mem r ((isTaggedPair n (a + 2) (b + 2) 1).and
    (bex 0 ((isUnion (d₁ + 3) (d₂ + 3) 0).and (isSucc 0 1))))).of_iff fun ρ =>
      ⟨fun ⟨u, v, hp, h1, w, _, hw, hv⟩ => by
        simp only [envCons_zero, envCons_succ] at h1 hw hv; rw [h1, hv, hw] at hp; exact hp,
       fun hp => ⟨_, _, hp, rfl, ρ d₁ ∪ ρ d₂, ZFSet.mem_insert _ _, rfl, rfl⟩⟩

end TopologyByExample.Forcing.PureDelta0
