/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
import Mathlib.Tactic.TypeStar

/-!
# The Sentence `axL`, Condensation Lemma, and Constructible CTM

This file establishes the first-order theory of Gödel's constructible universe `L` and proves
the Condensation Lemma:

1. **`PureDelta0` and `PureFormula` encodings** of `IsFormationSeq`, `IsCodedFormulas`,
   `IsFormDepth`, `IsFormOrder`, `IsFinSeqs`, `IsConsFinSeq`, `IsSatRel`, `IsDefPowerset`,
   `IsDefPowersetOrder`, and `IsLOrderSeq`, assembling the closed sentence `axL : ZFFormula`.
2. **Stage membership bounds**: every limit stage `lStage lam` (`Ordinal.omega0 < lam`) and
   the full constructible class `constructibleClass` satisfy `axL`.
3. **Condensation Lemma**: every transitive class `T` satisfying `axL` is a union of stages
   `lStage γ`, and every bounded transitive class (in particular the Mostowski collapse of any
   elementary substructure of `lStage lam`) equals `lStage β` for a limit ordinal `β > ω`.
4. **Constructible models of ZFC**: `TransitiveModel constructibleClass` (via reflection) and
   `exists_ctm_axL : ∃ M : CTM.{u}, Satisfies M.carrier axL` (via Downward Löwenheim–Skolem
   and Mostowski collapse).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Additional `PureDelta0` combinators for pairs and ranges -/

namespace PureDelta0

/-- Bounded unpacking of Kuratowski pair components:
`∃ x y, ρ p = ZFSet.pair x y ∧ P x y ρ` is `PureDelta0` whenever `P` is.
Inside `P`, index `0` is `y`, index `1` is `x`, and outer variable `j` sits at `j + 2`. -/
theorem bex_pair (p : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∃ x y, ρ p = ZFSet.pair x y ∧ P (envCons y (envCons x ρ))) := by
  have h1 := bex p (bex 0 (bex (p + 2) (bex 0
    ((isPair 2 0 (p + 4)).and (hP.reindex fun | 0 => 0 | 1 => 2 | n + 2 => n + 4)))))
  have hcomp : ∀ (u x v y : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}),
      (envCons y (envCons v (envCons x (envCons u ρ))) ∘
        fun | 0 => 0 | 1 => 2 | n + 2 => n + 4) = envCons y (envCons x ρ) := by
    intro u x v y ρ; funext i; rcases i with _ | _ | i <;> rfl
  refine h1.of_iff fun ρ => ⟨fun ⟨u, _, x, _, v, _, y, _, heq, h⟩ =>
      ⟨x, y, heq, hcomp u x v y ρ ▸ h⟩, ?_⟩
  rintro ⟨x, y, heq, h⟩
  have hu : ({x} : ZFSet.{u}) ∈ ρ p := by
    rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl)
  have hv : ({x, y} : ZFSet.{u}) ∈ ρ p := by
    rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inr rfl)
  exact ⟨{x}, hu, x, ZFSet.mem_singleton.mpr rfl, {x, y}, hv, y,
    ZFSet.mem_pair.mpr (Or.inr rfl), heq, (hcomp {x} x {x, y} y ρ).symm ▸ h⟩

/-- Bounded universal unpacking of Kuratowski pair components:
`∀ x y, ρ p = ZFSet.pair x y → P x y ρ` is `PureDelta0`. -/
theorem ball_pair (p : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∀ x y, ρ p = ZFSet.pair x y → P (envCons y (envCons x ρ))) :=
  (bex_pair p hP.not).not.of_iff fun _ => by simp only [not_exists, not_and, not_not]

/-- `∃ x y, ZFSet.pair x y ∈ ρ r ∧ P y x ρ` (where `0 ↦ y`, `1 ↦ x`, `n+2 ↦ ρ n`). -/
theorem bex_pair_mem (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∃ x y, ZFSet.pair x y ∈ ρ r ∧ P (envCons y (envCons x ρ))) := by
  have hcomp : ∀ (q x y : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}),
      (envCons y (envCons x (envCons q ρ)) ∘
        fun | 0 => 0 | 1 => 1 | n + 2 => n + 3) = envCons y (envCons x ρ) := by
    intro q x y ρ; funext i; rcases i with _ | _ | i <;> rfl
  exact (bex r (bex_pair 0 (hP.reindex fun | 0 => 0 | 1 => 1 | n + 2 => n + 3))).of_iff fun ρ =>
    ⟨fun ⟨q, hp, x, y, heq, h⟩ => ⟨x, y, heq ▸ hp, hcomp q x y ρ ▸ h⟩,
     fun ⟨x, y, hp, h⟩ => ⟨ZFSet.pair x y, hp, x, y, rfl, (hcomp _ x y ρ).symm ▸ h⟩⟩

/-- `∀ x y, ZFSet.pair x y ∈ ρ r → P y x ρ`. -/
theorem ball_pair_mem (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∀ x y, ZFSet.pair x y ∈ ρ r → P (envCons y (envCons x ρ))) :=
  (bex_pair_mem r hP.not).not.of_iff fun _ => by simp only [not_exists, not_and, not_not]

/-- `ρ y ∈ ran (ρ r)` is `PureDelta0`. -/
theorem mem_ran (y r : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ y ∈ ran (ρ r)) :=
  (bex_pair_mem r (eq 0 (y + 2))).of_iff fun ρ => by
    rw [TopologyByExample.Forcing.mem_ran]
    constructor
    · rintro ⟨x, y', hp, hy⟩
      simp only [envCons_zero, envCons_succ] at hy
      exact ⟨x, hy ▸ hp⟩
    · rintro ⟨x, hp⟩; exact ⟨x, ρ y, hp, rfl⟩

/-- `∃ y ∈ ran (ρ r), P y ρ` is `PureDelta0`. -/
theorem bex_ran (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∃ y ∈ ran (ρ r), P (envCons y ρ)) := by
  have hcomp : ∀ (x y : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}),
      (envCons y (envCons x ρ) ∘ fun | 0 => 0 | n + 1 => n + 2) = envCons y ρ := by
    intro x y ρ; funext i; rcases i with _ | i <;> rfl
  exact (bex_pair_mem r (hP.reindex fun | 0 => 0 | n + 1 => n + 2)).of_iff fun ρ =>
    ⟨fun ⟨x, y, hp, h⟩ => ⟨y, TopologyByExample.Forcing.mem_ran.mpr ⟨x, hp⟩, hcomp x y ρ ▸ h⟩,
     fun ⟨y, hy, h⟩ => let ⟨x, hp⟩ := TopologyByExample.Forcing.mem_ran.mp hy;
       ⟨x, y, hp, (hcomp x y ρ).symm ▸ h⟩⟩

/-- `∀ y ∈ ran (ρ r), P y ρ` is `PureDelta0`. -/
theorem ball_ran (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∀ y ∈ ran (ρ r), P (envCons y ρ)) :=
  (bex_ran r hP.not).not.of_iff fun _ => by simp only [Forcing.mem_ran, not_exists, not_and,
      not_not, forall_exists_index]

/-- `ZFSet.IsFunc (ρ a) (ran (ρ g)) (ρ g)` is `PureDelta0`. -/
theorem isFunc_ran (a g : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.IsFunc (ρ a) (ran (ρ g)) (ρ g)) := by
  have h1 : PureDelta0 (fun ρ =>
      (∀ p ∈ ρ g, ∃ x y, p = ZFSet.pair x y ∧ x ∈ ρ a) ∧
      ∀ x ∈ ρ a, ∃ y ∈ ran (ρ g), ZFSet.pair x y ∈ ρ g ∧
        ∀ y' ∈ ran (ρ g), ZFSet.pair x y' ∈ ρ g → y' = y) :=
    (ball g (bex_pair 0 (mem 1 (a + 3)))).and
      (ball a (bex_ran (g + 1)
        ((pair_mem 1 0 (g + 2)).and
          (ball_ran (g + 2) ((pair_mem 2 0 (g + 3)).imp (eq 0 1))))))
  refine h1.of_iff fun ρ => ⟨?_, ?_⟩
  · rintro ⟨hSub, hTot⟩
    refine ⟨fun p hp => ?_, fun x hx => ?_⟩
    · obtain ⟨x, y, rfl, hxa⟩ := hSub p hp
      exact ZFSet.pair_mem_prod.mpr ⟨hxa, TopologyByExample.Forcing.mem_ran.mpr ⟨x, hp⟩⟩
    · obtain ⟨y, _, hxy, huniq⟩ := hTot x hx
      exact ⟨y, hxy, fun y' hy' => huniq y' (TopologyByExample.Forcing.mem_ran.mpr ⟨x, hy'⟩) hy'⟩
  · rintro ⟨hSub, hTot⟩
    refine ⟨fun p hp => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hxa, y, _, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
      exact ⟨x, y, rfl, hxa⟩
    · obtain ⟨y, hxy, huniq⟩ := hTot x hx
      exact ⟨y, TopologyByExample.Forcing.mem_ran.mpr ⟨x, hxy⟩, hxy, fun y' _ hy' => huniq y' hy'⟩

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

end PureDelta0

/-- Membership of `(a, (b, c))` in `s` is a bounded property. -/
theorem pair_pair_mem (a b c s : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ s :=
  (PureDelta0.bex_pair_mem s ((PureDelta0.eq 1 (a + 2)).and
    (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ ↦
      ⟨fun ⟨u, v, h, hu, hv⟩ ↦ (show u = ρ a from hu) ▸ (show v = _ from hv) ▸ h,
        fun h ↦ ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩

/-- Membership of `((a, b), c)` in `d` is a bounded property. -/
theorem rnd_pureDelta0_pairPairMem (a b c d : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ d) :=
  (PureDelta0.bex_pair_mem d ((PureDelta0.isPair (a + 2) (b + 2) 1).and
    (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
      ⟨fun ⟨u, w, huw, hu, hw⟩ => by
        simp only [envCons_zero, envCons_succ] at hu hw; rw [hu, hw] at huw; exact huw,
       fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩

namespace PureFormula

theorem bex_pair (p : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    PureFormula (fun T ρ => ∃ x y, ρ p = ZFSet.pair x y ∧ P T (envCons y (envCons x ρ))) := by
  have h1 := bex p (bex 0 (bex (p + 2) (bex 0
    ((PureDelta0.isPair 2 0 (p + 4)).toPureFormula.and
      (hP.reindex fun | 0 => 0 | 1 => 2 | n + 2 => n + 4)))))
  have hcomp : ∀ (u x v y : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}),
      (envCons y (envCons v (envCons x (envCons u ρ))) ∘
        fun | 0 => 0 | 1 => 2 | n + 2 => n + 4) = envCons y (envCons x ρ) := by
    intro u x v y ρ; funext i; rcases i with _ | _ | i <;> rfl
  refine h1.of_iff fun _ _ ρ _ => ⟨fun ⟨u, _, x, _, v, _, y, _, heq, h⟩ =>
      ⟨x, y, heq, hcomp u x v y ρ ▸ h⟩, ?_⟩
  rintro ⟨x, y, heq, h⟩
  have hu : ({x} : ZFSet.{u}) ∈ ρ p := by
    rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl)
  have hv : ({x, y} : ZFSet.{u}) ∈ ρ p := by
    rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inr rfl)
  exact ⟨{x}, hu, x, ZFSet.mem_singleton.mpr rfl, {x, y}, hv, y,
    ZFSet.mem_pair.mpr (Or.inr rfl), heq, (hcomp {x} x {x, y} y ρ).symm ▸ h⟩

theorem ball_pair (p : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    PureFormula (fun T ρ => ∀ x y, ρ p = ZFSet.pair x y → P T (envCons y (envCons x ρ))) :=
  (bex_pair p hP.not).not.of_iff fun _ _ _ _ => by simp only [not_exists, not_and, not_not]

theorem bex_pair_mem (r : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    PureFormula (fun T ρ => ∃ x y, ZFSet.pair x y ∈ ρ r ∧ P T (envCons y (envCons x ρ))) := by
  have hcomp : ∀ (q x y : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}),
      (envCons y (envCons x (envCons q ρ)) ∘
        fun | 0 => 0 | 1 => 1 | n + 2 => n + 3) = envCons y (envCons x ρ) := by
    intro q x y ρ; funext i; rcases i with _ | _ | i <;> rfl
  exact (bex r (bex_pair 0 (hP.reindex fun | 0 => 0 | 1 => 1 | n + 2 => n + 3))).of_iff
    fun _ _ ρ _ =>
      ⟨fun ⟨q, hp, x, y, heq, h⟩ => ⟨x, y, heq ▸ hp, hcomp q x y ρ ▸ h⟩,
       fun ⟨x, y, hp, h⟩ => ⟨ZFSet.pair x y, hp, x, y, rfl, (hcomp _ x y ρ).symm ▸ h⟩⟩

theorem ball_pair_mem (r : ℕ) {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P) :
    PureFormula (fun T ρ => ∀ x y, ZFSet.pair x y ∈ ρ r → P T (envCons y (envCons x ρ))) :=
  (bex_pair_mem r hP.not).not.of_iff fun _ _ _ _ => by simp only [not_exists, not_and, not_not]

end PureFormula

/-! ### `PureDelta0` and `PureFormula` proofs for coding, satisfaction, and `Def` -/

theorem pureDelta0_isFormationSeq (w g x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFormationSeq (ρ w) (ρ g) (ρ x)) := by
  have hStep' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∃ i ∈ ρ (w + 3), ∃ j ∈ ρ (w + 3),
        ρ 0 = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨
        ρ 0 = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∨
      (∃ m₁ ∈ ρ 1, ∃ y₁ ∈ ran (ρ (g + 3)), ZFSet.pair m₁ y₁ ∈ ρ (g + 3) ∧
        (ρ 0 = ZFSet.pair (zfNat 2) y₁ ∨ ρ 0 = ZFSet.pair (zfNat 4) y₁)) ∨
      (∃ m₁ ∈ ρ 1, ∃ m₂ ∈ ρ 1, ∃ y₁ ∈ ran (ρ (g + 3)), ∃ y₂ ∈ ran (ρ (g + 3)),
        ZFSet.pair m₁ y₁ ∈ ρ (g + 3) ∧ ZFSet.pair m₂ y₂ ∈ ρ (g + 3) ∧
        ρ 0 = ZFSet.pair (zfNat 3) (ZFSet.pair y₁ y₂))) :=
    (PureDelta0.bex (w + 3) (PureDelta0.bex (w + 4)
      ((PureDelta0.isTaggedPair 0 1 0 2).or (PureDelta0.isTaggedPair 1 1 0 2)))).or
    ((PureDelta0.bex 1 (PureDelta0.bex_ran (g + 4)
      ((PureDelta0.pair_mem 1 0 (g + 5)).and
        ((PureDelta0.isTagged 2 0 2).or (PureDelta0.isTagged 4 0 2))))).or
     (PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex_ran (g + 5) (PureDelta0.bex_ran (g + 6)
      ((PureDelta0.pair_mem 3 1 (g + 7)).and
        ((PureDelta0.pair_mem 2 0 (g + 7)).and (PureDelta0.isTaggedPair 3 1 0 4))))))))
  have hFuncSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ p ∈ ρ (g + 1), ∃ m y, p = ZFSet.pair m y ∧ (m = ρ 0 ∨ m ∈ ρ 0)) ∧
      (∃ y ∈ ran (ρ (g + 1)), ZFSet.pair (ρ 0) y ∈ ρ (g + 1) ∧
        ∀ y' ∈ ran (ρ (g + 1)), ZFSet.pair (ρ 0) y' ∈ ρ (g + 1) → y' = y) ∧
      (∀ m ∈ ρ 0, ∃ y ∈ ran (ρ (g + 1)), ZFSet.pair m y ∈ ρ (g + 1) ∧
        ∀ y' ∈ ran (ρ (g + 1)), ZFSet.pair m y' ∈ ρ (g + 1) → y' = y)) :=
    (PureDelta0.ball (g + 1) (PureDelta0.bex_pair 0
      ((PureDelta0.eq 1 3).or (PureDelta0.mem 1 3)))).and
      ((PureDelta0.bex_ran (g + 1) ((PureDelta0.pair_mem 1 0 (g + 2)).and
        (PureDelta0.ball_ran (g + 2)
          ((PureDelta0.pair_mem 2 0 (g + 3)).imp (PureDelta0.eq 0 1))))).and
       (PureDelta0.ball 0 (PureDelta0.bex_ran (g + 2) ((PureDelta0.pair_mem 1 0 (g + 3)).and
        (PureDelta0.ball_ran (g + 3)
          ((PureDelta0.pair_mem 2 0 (g + 4)).imp (PureDelta0.eq 0 1)))))))
  have hAllStep : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ y ∈ ran (ρ (g + 1)), ZFSet.pair (ρ 0) y ∈ ρ (g + 1) →
        (∃ i ∈ ρ (w + 1), ∃ j ∈ ρ (w + 1),
          y = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨
          y = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∨
        (∃ m₁ ∈ ρ 0, ∃ y₁ ∈ ran (ρ (g + 1)), ZFSet.pair m₁ y₁ ∈ ρ (g + 1) ∧
          (y = ZFSet.pair (zfNat 2) y₁ ∨ y = ZFSet.pair (zfNat 4) y₁)) ∨
        (∃ m₁ ∈ ρ 0, ∃ m₂ ∈ ρ 0, ∃ y₁ ∈ ran (ρ (g + 1)), ∃ y₂ ∈ ran (ρ (g + 1)),
          ZFSet.pair m₁ y₁ ∈ ρ (g + 1) ∧ ZFSet.pair m₂ y₂ ∈ ρ (g + 1) ∧
          y = ZFSet.pair (zfNat 3) (ZFSet.pair y₁ y₂))) ∧
      (∀ m ∈ ρ 0, ∀ y ∈ ran (ρ (g + 1)), ZFSet.pair m y ∈ ρ (g + 1) →
        (∃ i ∈ ρ (w + 1), ∃ j ∈ ρ (w + 1),
          y = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨
          y = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∨
        (∃ m₁ ∈ m, ∃ y₁ ∈ ran (ρ (g + 1)), ZFSet.pair m₁ y₁ ∈ ρ (g + 1) ∧
          (y = ZFSet.pair (zfNat 2) y₁ ∨ y = ZFSet.pair (zfNat 4) y₁)) ∨
        (∃ m₁ ∈ m, ∃ m₂ ∈ m, ∃ y₁ ∈ ran (ρ (g + 1)), ∃ y₂ ∈ ran (ρ (g + 1)),
          ZFSet.pair m₁ y₁ ∈ ρ (g + 1) ∧ ZFSet.pair m₂ y₂ ∈ ρ (g + 1) ∧
          y = ZFSet.pair (zfNat 3) (ZFSet.pair y₁ y₂)))) :=
    (PureDelta0.ball_ran (g + 1) ((PureDelta0.pair_mem 1 0 (g + 2)).imp
      (hStep'.reindex fun | 0 => 0 | 1 => 1 | n + 2 => n + 1))).and
      (PureDelta0.ball 0 (PureDelta0.ball_ran (g + 2)
        ((PureDelta0.pair_mem 1 0 (g + 3)).imp hStep')))
  have hMain := PureDelta0.bex w
    (hFuncSucc.and ((PureDelta0.pair_mem 0 (x + 1) (g + 1)).and hAllStep))
  refine hMain.of_iff fun ρ => exists_congr fun k => and_congr_right fun _ => ?_
  constructor
  · rintro ⟨⟨hSub, hK, hLt⟩, hkx, hS0, hSLt⟩
    refine ⟨⟨fun p hp => ?_, fun m hm => ?_⟩, hkx, fun m hm y hy hmy => ?_⟩
    · obtain ⟨m, y, rfl, hm⟩ := hSub p hp
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hm, mem_ran.mpr ⟨m, hp⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hm with rfl | hmk
      · obtain ⟨y, _, hky, hu⟩ := hK
        exact ⟨y, hky, fun y' hy' => hu y' (mem_ran.mpr ⟨m, hy'⟩) hy'⟩
      · obtain ⟨y, _, hmy, hu⟩ := hLt m hmk
        exact ⟨y, hmy, fun y' hy' => hu y' (mem_ran.mpr ⟨m, hy'⟩) hy'⟩
    · rcases ZFSet.mem_insert_iff.mp hm with rfl | hmk
      · exact hS0 y hy hmy
      · exact hSLt m hmk y hy hmy
  · rintro ⟨⟨hSub, hTot⟩, hkx, hS⟩
    refine ⟨⟨fun p hp => ?_, ?_, fun m hmk => ?_⟩, hkx,
      fun y hy hky => hS k (ZFSet.mem_insert k k) y hy hky,
      fun m hmk y hy hmy => hS m (ZFSet.mem_insert_of_mem k hmk) y hy hmy⟩
    · obtain ⟨m, hm, y, _, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
      exact ⟨m, y, rfl, ZFSet.mem_insert_iff.mp hm⟩
    · obtain ⟨y, hky, hu⟩ := hTot k (ZFSet.mem_insert k k)
      exact ⟨y, mem_ran.mpr ⟨k, hky⟩, hky, fun y' _ hy' => hu y' hy'⟩
    · obtain ⟨y, hmy, hu⟩ := hTot m (ZFSet.mem_insert_of_mem k hmk)
      exact ⟨y, mem_ran.mpr ⟨m, hmy⟩, hmy, fun y' _ hy' => hu y' hy'⟩

theorem pureFormula_isCodedFormulas (w C : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) => IsCodedFormulas T (ρ w) (ρ C)) := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ i ∈ ρ w, ∀ j ∈ ρ w,
        ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∈ ρ C ∧
        ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∈ ρ C) ∧
      (∀ φ ∈ ρ C, ZFSet.pair (zfNat 2) φ ∈ ρ C ∧ ZFSet.pair (zfNat 4) φ ∈ ρ C) ∧
      (∀ φ ∈ ρ C, ∀ ψ ∈ ρ C, ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) ∈ ρ C)) :=
    (PureDelta0.ball w (PureDelta0.ball (w + 1)
      ((PureDelta0.taggedPair_mem 0 1 0 (C + 2)).and
       (PureDelta0.taggedPair_mem 1 1 0 (C + 2))))).and
    ((PureDelta0.ball C
      ((PureDelta0.tagged_mem 2 0 (C + 1)).and
       (PureDelta0.tagged_mem 4 0 (C + 1)))).and
     (PureDelta0.ball C (PureDelta0.ball (C + 1)
      (PureDelta0.taggedPair_mem 3 1 0 (C + 2)))))
  have h2 : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ x ∈ ρ C, ∃ g ∈ T, IsFormationSeq (ρ w) g x) :=
    PureFormula.ball C (PureFormula.ex (pureDelta0_isFormationSeq (w + 2) 0 1).toPureFormula)
  exact (h1.toPureFormula.and h2).of_iff fun _ _ _ _ => by
    unfold IsCodedFormulas; tauto

theorem pureDelta0_isFormDepth (w C D : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFormDepth (ρ w) (ρ C) (ρ D)) := by
  have hAt : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ i ∈ ρ w, ∀ j ∈ ρ w,
        ZFSet.pair (ZFSet.pair (zfNat 0) (ZFSet.pair i j)) (zfNat 0) ∈ ρ D ∧
        ZFSet.pair (ZFSet.pair (zfNat 1) (ZFSet.pair i j)) (zfNat 0) ∈ ρ D) :=
    PureDelta0.ball w (PureDelta0.ball (w + 1)
      ((PureDelta0.taggedPair_nat_mem 0 1 0 0 (D + 2)).and
       (PureDelta0.taggedPair_nat_mem 1 1 0 0 (D + 2))))
  have hUn : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ φ ∈ ρ C, ∀ d ∈ ρ w, ZFSet.pair φ d ∈ ρ D →
        ZFSet.pair (ZFSet.pair (zfNat 2) φ) (insert d d) ∈ ρ D ∧
        ZFSet.pair (ZFSet.pair (zfNat 4) φ) (insert d d) ∈ ρ D) :=
    PureDelta0.ball C (PureDelta0.ball (w + 1) ((PureDelta0.pair_mem 1 0 (D + 2)).imp
      ((PureDelta0.tagged_succ_mem 2 1 0 (D + 2)).and
       (PureDelta0.tagged_succ_mem 4 1 0 (D + 2)))))
  have hBin : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ φ ∈ ρ C, ∀ ψ ∈ ρ C, ∀ d₁ ∈ ρ w, ∀ d₂ ∈ ρ w,
        ZFSet.pair φ d₁ ∈ ρ D → ZFSet.pair ψ d₂ ∈ ρ D →
        ZFSet.pair (ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ)) (insert (d₁ ∪ d₂) (d₁ ∪ d₂)) ∈ ρ D) :=
    PureDelta0.ball C (PureDelta0.ball (C + 1) (PureDelta0.ball (w + 2) (PureDelta0.ball (w + 3)
      ((PureDelta0.pair_mem 3 1 (D + 4)).imp ((PureDelta0.pair_mem 2 0 (D + 4)).imp
        (PureDelta0.taggedPair_succUnion_mem 3 3 2 1 0 (D + 4)))))))
  exact ((PureDelta0.isFunc C w D).and (hAt.and (hUn.and hBin))).of_iff fun _ => Iff.rfl

theorem pureDelta0_isFormOrder (w C D O : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFormOrder (ρ w) (ρ C) (ρ D) (ρ O)) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ O, ∃ φ ∈ ρ C, ∃ ψ ∈ ρ C, p = ZFSet.pair φ ψ) :=
    PureDelta0.ball O (PureDelta0.bex (C + 1) (PureDelta0.bex (C + 2) (PureDelta0.isPair 1 0 2)))
  -- Inside `φ` (3), `ψ` (2), `d₁` (1), `d₂` (0), outer `n` at `n + 4`:
  have hTagLt : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ t₁ ∈ zfNat.{u} 5, ∃ a₁, ρ 3 = ZFSet.pair t₁ a₁ ∧
        ∃ t₂ ∈ zfNat.{u} 5, ∃ a₂, ρ 2 = ZFSet.pair t₂ a₂ ∧ t₁ ∈ t₂) := by
    have h := PureDelta0.bex_pair 3
      (((PureDelta0.isNat 0 1).or ((PureDelta0.isNat 1 1).or
        ((PureDelta0.isNat 2 1).or ((PureDelta0.isNat 3 1).or (PureDelta0.isNat 4 1))))).and
      (PureDelta0.bex_pair 4
        (((PureDelta0.isNat 0 1).or ((PureDelta0.isNat 1 1).or
          ((PureDelta0.isNat 2 1).or ((PureDelta0.isNat 3 1).or (PureDelta0.isNat 4 1))))).and
         (PureDelta0.mem 3 1))))
    have h5iff : ∀ t : ZFSet.{u}, t ∈ zfNat.{u} 5 ↔
        t = zfNat 0 ∨ t = zfNat 1 ∨ t = zfNat 2 ∨ t = zfNat 3 ∨ t = zfNat 4 := fun t => by
      simp only [zfNat, ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false]; tauto
    exact h.of_iff fun ρ => by
      constructor
      · rintro ⟨t₁, a₁, h1, ht₁, t₂, a₂, h2, ht₂, hlt⟩
        exact ⟨t₁, (h5iff t₁).mpr ht₁, a₁, h1, t₂, (h5iff t₂).mpr ht₂, a₂, h2, hlt⟩
      · rintro ⟨t₁, ht₁, a₁, h1, t₂, ht₂, a₂, h2, hlt⟩
        exact ⟨t₁, a₁, h1, (h5iff t₁).mp ht₁, t₂, a₂, h2, (h5iff t₂).mp ht₂, hlt⟩
  have hAt : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ i₁ ∈ ρ (w + 4), ∃ j₁ ∈ ρ (w + 4), ∃ i₂ ∈ ρ (w + 4), ∃ j₂ ∈ ρ (w + 4),
        ((ρ 3 = ZFSet.pair (zfNat 0) (ZFSet.pair i₁ j₁) ∧
          ρ 2 = ZFSet.pair (zfNat 0) (ZFSet.pair i₂ j₂)) ∨
         (ρ 3 = ZFSet.pair (zfNat 1) (ZFSet.pair i₁ j₁) ∧
          ρ 2 = ZFSet.pair (zfNat 1) (ZFSet.pair i₂ j₂))) ∧
        (i₁ ∈ i₂ ∨ (i₁ = i₂ ∧ j₁ ∈ j₂))) :=
    PureDelta0.bex (w + 4) (PureDelta0.bex (w + 5) (PureDelta0.bex (w + 6) (PureDelta0.bex (w + 7)
      ((((PureDelta0.isTaggedPair 0 3 2 7).and (PureDelta0.isTaggedPair 0 1 0 6)).or
        ((PureDelta0.isTaggedPair 1 3 2 7).and (PureDelta0.isTaggedPair 1 1 0 6))).and
       ((PureDelta0.mem 3 1).or ((PureDelta0.eq 3 1).and (PureDelta0.mem 2 0)))))))
  have hUn : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ φ' ∈ ρ (C + 4), ∃ ψ' ∈ ρ (C + 4),
        ((ρ 3 = ZFSet.pair (zfNat 2) φ' ∧ ρ 2 = ZFSet.pair (zfNat 2) ψ') ∨
         (ρ 3 = ZFSet.pair (zfNat 4) φ' ∧ ρ 2 = ZFSet.pair (zfNat 4) ψ')) ∧
        ZFSet.pair φ' ψ' ∈ ρ (O + 4)) :=
    PureDelta0.bex (C + 4) (PureDelta0.bex (C + 5)
      ((((PureDelta0.isTagged 2 1 5).and (PureDelta0.isTagged 2 0 4)).or
        ((PureDelta0.isTagged 4 1 5).and (PureDelta0.isTagged 4 0 4))).and
       (PureDelta0.pair_mem 1 0 (O + 6))))
  have hBin : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ φ₁ ∈ ρ (C + 4), ∃ φ₂ ∈ ρ (C + 4), ∃ ψ₁ ∈ ρ (C + 4), ∃ ψ₂ ∈ ρ (C + 4),
        ρ 3 = ZFSet.pair (zfNat 3) (ZFSet.pair φ₁ φ₂) ∧
        ρ 2 = ZFSet.pair (zfNat 3) (ZFSet.pair ψ₁ ψ₂) ∧
        (ZFSet.pair φ₁ ψ₁ ∈ ρ (O + 4) ∨ (φ₁ = ψ₁ ∧ ZFSet.pair φ₂ ψ₂ ∈ ρ (O + 4)))) :=
    PureDelta0.bex (C + 4) (PureDelta0.bex (C + 5) (PureDelta0.bex (C + 6) (PureDelta0.bex (C + 7)
      ((PureDelta0.isTaggedPair 3 3 2 7).and ((PureDelta0.isTaggedPair 3 1 0 6).and
        ((PureDelta0.pair_mem 3 1 (O + 8)).or
          ((PureDelta0.eq 3 1).and (PureDelta0.pair_mem 2 0 (O + 8)))))))))
  have hRel := PureDelta0.ball C (PureDelta0.ball (C + 1)
    (PureDelta0.ball (w + 2) (PureDelta0.ball (w + 3)
      ((PureDelta0.pair_mem 3 1 (D + 4)).imp ((PureDelta0.pair_mem 2 0 (D + 4)).imp
        ((PureDelta0.pair_mem 3 2 (O + 4)).iff
          ((PureDelta0.mem 1 0).or
            ((PureDelta0.eq 1 0).and (hTagLt.or (hAt.or (hUn.or hBin)))))))))))
  exact (hSub.and hRel).of_iff fun _ => Iff.rfl

theorem pureDelta0_isFinSeqs (w A F : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFinSeqs (ρ w) (ρ A) (ρ F)) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ F, ∃ n ∈ ρ w, ZFSet.IsFunc n (ρ A) s) :=
    PureDelta0.ball F (PureDelta0.bex (w + 1) (PureDelta0.isFunc 0 (A + 2) 1))
  have hEmpty : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => (∅ : ZFSet.{u}) ∈ ρ F) :=
    (PureDelta0.bex F (PureDelta0.isEmpty 0)).of_iff fun _ =>
      ⟨fun ⟨_, hm, h0⟩ => h0 ▸ hm, fun h => ⟨∅, h, rfl⟩⟩
  have hStep : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ F, ∀ n ∈ ρ w, ZFSet.IsFunc n (ρ A) s → ∀ a ∈ ρ A,
        insert (ZFSet.pair n a) s ∈ ρ F) := by
    have hInsMem : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        insert (ZFSet.pair (ρ 1) (ρ 0)) (ρ 2) ∈ ρ (F + 3)) :=
      (PureDelta0.bex (F + 3) (PureDelta0.bex 0
        ((PureDelta0.isPair 3 2 0).and (PureDelta0.isInsert 0 4 1)))).of_iff fun ρ =>
          ⟨fun ⟨u, hm, p, _, hp, hi⟩ => by
            simp only [envCons_zero, envCons_succ] at hp hi; rw [hi, hp] at hm; exact hm,
           fun h => ⟨insert (ZFSet.pair (ρ 1) (ρ 0)) (ρ 2), h,
             ZFSet.pair (ρ 1) (ρ 0), ZFSet.mem_insert _ _, rfl, rfl⟩⟩
    exact PureDelta0.ball F (PureDelta0.ball (w + 1) ((PureDelta0.isFunc 0 (A + 2) 1).imp
      (PureDelta0.ball (A + 2) hInsMem)))
  exact (hSub.and (hEmpty.and hStep)).of_iff fun _ => Iff.rfl

theorem pureDelta0_isConsFinSeq (w A x s s' : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsConsFinSeq (ρ w) (ρ A) (ρ x) (ρ s) (ρ s')) := by
  -- Inside `bex w`, `n` is at `0` and outer `k` is at `k + 1`.
  have hFuncSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.IsFunc (insert (ρ 0) (ρ 0)) (ρ (A + 1)) (ρ (s' + 1))) := by
    have h := (PureDelta0.ball (s' + 1) (PureDelta0.bex_pair 0
      (((PureDelta0.eq 1 3).or (PureDelta0.mem 1 3)).and (PureDelta0.mem 0 (A + 4))))).and
      ((PureDelta0.bex (A + 1) ((PureDelta0.pair_mem 1 0 (s' + 2)).and
        (PureDelta0.ball (A + 2)
          ((PureDelta0.pair_mem 2 0 (s' + 3)).imp (PureDelta0.eq 0 1))))).and
       (PureDelta0.ball 0 (PureDelta0.bex (A + 2) ((PureDelta0.pair_mem 1 0 (s' + 3)).and
        (PureDelta0.ball (A + 3)
          ((PureDelta0.pair_mem 2 0 (s' + 4)).imp (PureDelta0.eq 0 1)))))))
    refine h.of_iff fun ρ => ⟨?_, ?_⟩
    · rintro ⟨hSub, ⟨v0, hv0A, hv0, hu0⟩, hLt⟩
      refine ⟨fun p hp => ?_, fun k hk => ?_⟩
      · obtain ⟨k, v, rfl, hk, hvA⟩ := hSub p hp
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hk, hvA⟩
      · rcases ZFSet.mem_insert_iff.mp hk with rfl | hkn
        · refine ⟨v0, hv0, fun w hw => ?_⟩
          obtain ⟨_, w', hp, _, hw'A⟩ := hSub _ hw
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
          exact hu0 w hw'A hw
        · obtain ⟨v, _, hkv, hu⟩ := hLt k hkn
          refine ⟨v, hkv, fun w hw => ?_⟩
          obtain ⟨_, w', hp, _, hw'A⟩ := hSub _ hw
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
          exact hu w hw'A hw
    · rintro ⟨hSub, hTot⟩
      refine ⟨fun p hp => ?_, ?_, fun k hkn => ?_⟩
      · obtain ⟨k, hk, v, hvA, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
        exact ⟨k, v, rfl, ZFSet.mem_insert_iff.mp hk, hvA⟩
      · obtain ⟨v, hv, hu⟩ := hTot (ρ 0) (ZFSet.mem_insert _ _)
        exact ⟨v, (ZFSet.pair_mem_prod.mp (hSub hv)).2, hv, fun w _ hw => hu w hw⟩
      · obtain ⟨v, hv, hu⟩ := hTot k (ZFSet.mem_insert_of_mem _ hkn)
        exact ⟨v, (ZFSet.pair_mem_prod.mp (hSub hv)).2, hv, fun w _ hw => hu w hw⟩
  have h0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (zfNat.{u} 0) (ρ (x + 1)) ∈ ρ (s' + 1)) :=
    (PureDelta0.bex_pair_mem (s' + 1)
      ((PureDelta0.isNat 0 1).and (PureDelta0.eq 0 (x + 3)))).of_iff fun ρ =>
        ⟨fun ⟨a, b, hp, h1, h2⟩ => by
          simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
         fun hp => ⟨_, _, hp, rfl, rfl⟩⟩
  have hShift : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k ∈ ρ 0, ∀ v ∈ ρ (A + 1), ZFSet.pair k v ∈ ρ (s + 1) →
        ZFSet.pair (insert k k) v ∈ ρ (s' + 1)) := by
    have hPairS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (insert (ρ 1) (ρ 1)) (ρ 0) ∈ ρ (s' + 3)) :=
      (PureDelta0.bex_pair_mem (s' + 3)
        ((PureDelta0.isSucc 3 1).and (PureDelta0.eq 0 2))).of_iff fun ρ =>
          ⟨fun ⟨a, b, hp, h1, h2⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
           fun hp => ⟨_, _, hp, rfl, rfl⟩⟩
    exact PureDelta0.ball 0 (PureDelta0.ball (A + 2) ((PureDelta0.pair_mem 1 0 (s + 3)).imp hPairS))
  exact (PureDelta0.bex w ((PureDelta0.isFunc 0 (A + 1) (s + 1)).and
    (hFuncSucc.and (h0.and hShift)))).of_iff fun _ => Iff.rfl

theorem pureDelta0_isSatRel (w A F C S : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsSatRel (ρ w) (ρ A) (ρ F) (ρ C) (ρ S)) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ S, ∃ φ ∈ ρ C, ∃ s ∈ ρ F, p = ZFSet.pair φ s) :=
    PureDelta0.ball S (PureDelta0.bex (C + 1) (PureDelta0.bex (F + 2) (PureDelta0.isPair 1 0 2)))
  -- Inside `s` (3), `n` (2), `i` (1), `j` (0), outer `k` at `k + 4`:
  have hMemRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 ∈ ρ 2 ∧ ρ 0 ∈ ρ 2 ∧ ∃ v₁ ∈ ρ (A + 4), ∃ v₂ ∈ ρ (A + 4),
        ZFSet.pair (ρ 1) v₁ ∈ ρ 3 ∧ ZFSet.pair (ρ 0) v₂ ∈ ρ 3 ∧ v₁ ∈ v₂) ∨
      (ρ 1 ∉ ρ 2 ∧ ρ 0 ∈ ρ 2 ∧ ∃ v₂ ∈ ρ (A + 4),
        ZFSet.pair (ρ 0) v₂ ∈ ρ 3 ∧ ∃ z ∈ v₂, z = ∅)) :=
    ((PureDelta0.mem 1 2).and ((PureDelta0.mem 0 2).and
      (PureDelta0.bex (A + 4) (PureDelta0.bex (A + 5)
        ((PureDelta0.pair_mem 3 1 5).and ((PureDelta0.pair_mem 2 0 5).and
          (PureDelta0.mem 1 0))))))).or
    (((PureDelta0.mem 1 2).not).and ((PureDelta0.mem 0 2).and
      (PureDelta0.bex (A + 4) ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 0 (PureDelta0.isEmpty 0))))))
  have hEqRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 ∈ ρ 2 ∧ ρ 0 ∈ ρ 2 ∧ ∃ v₁ ∈ ρ (A + 4), ∃ v₂ ∈ ρ (A + 4),
        ZFSet.pair (ρ 1) v₁ ∈ ρ 3 ∧ ZFSet.pair (ρ 0) v₂ ∈ ρ 3 ∧ v₁ = v₂) ∨
      (ρ 1 ∈ ρ 2 ∧ ρ 0 ∉ ρ 2 ∧ ∃ v₁ ∈ ρ (A + 4), ZFSet.pair (ρ 1) v₁ ∈ ρ 3 ∧ v₁ = ∅) ∨
      (ρ 1 ∉ ρ 2 ∧ ρ 0 ∈ ρ 2 ∧ ∃ v₂ ∈ ρ (A + 4), ZFSet.pair (ρ 0) v₂ ∈ ρ 3 ∧ v₂ = ∅) ∨
      (ρ 1 ∉ ρ 2 ∧ ρ 0 ∉ ρ 2)) :=
    ((PureDelta0.mem 1 2).and ((PureDelta0.mem 0 2).and
      (PureDelta0.bex (A + 4) (PureDelta0.bex (A + 5)
        ((PureDelta0.pair_mem 3 1 5).and ((PureDelta0.pair_mem 2 0 5).and
          (PureDelta0.eq 1 0))))))).or
    (((PureDelta0.mem 1 2).and (((PureDelta0.mem 0 2).not).and
      (PureDelta0.bex (A + 4) ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.isEmpty 0))))).or
     ((((PureDelta0.mem 1 2).not).and ((PureDelta0.mem 0 2).and
      (PureDelta0.bex (A + 4) ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.isEmpty 0))))).or
      (((PureDelta0.mem 1 2).not).and ((PureDelta0.mem 0 2).not))))
  have hAtRaw := PureDelta0.ball (w + 2) (PureDelta0.ball (w + 3)
    (((PureDelta0.taggedPair_pair_mem 0 1 0 3 (S + 4)).iff hMemRaw).and
     ((PureDelta0.taggedPair_pair_mem 1 1 0 3 (S + 4)).iff hEqRaw)))
  have hUn := PureDelta0.ball (C + 2)
    (((PureDelta0.tagged_pair_mem 2 0 2 (S + 3)).iff (PureDelta0.pair_mem 0 2 (S + 3)).not).and
     ((PureDelta0.tagged_pair_mem 4 0 2 (S + 3)).iff
       (PureDelta0.bex (A + 3) (PureDelta0.bex (F + 4)
         ((pureDelta0_isConsFinSeq (w + 5) (A + 5) 1 4 0).and
           (PureDelta0.pair_mem 2 0 (S + 5)))))))
  have hBin := PureDelta0.ball (C + 2) (PureDelta0.ball (C + 3)
    ((PureDelta0.taggedPair_pair_mem 3 1 0 3 (S + 4)).iff
      ((PureDelta0.pair_mem 1 3 (S + 4)).and (PureDelta0.pair_mem 0 3 (S + 4)))))
  have hBody := PureDelta0.ball F (PureDelta0.ball (w + 1)
    ((PureDelta0.isFunc 0 (A + 2) 1).imp (hAtRaw.and (hUn.and hBin))))
  refine (hSub.and hBody).of_iff fun ρ => and_congr_right fun _ =>
    forall_congr' fun s => imp_congr_right fun _ =>
    forall_congr' fun n => imp_congr_right fun _ =>
    imp_congr_right fun hsF => and_congr_left fun _ =>
    forall_congr' fun i => imp_congr_right fun _ =>
    forall_congr' fun j => imp_congr_right fun _ => and_congr (iff_congr Iff.rfl ?_)
      (iff_congr Iff.rfl ?_)
  · constructor
    · rintro (⟨hi, hj, v₁, hv₁A, v₂, hv₂A, h1, h2, hlt⟩ | ⟨hni, hj, v₂, hv₂A, h2, z, hzv₂, hz0⟩)
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁A, v₂, ZFSet.mem_insert_of_mem _ hv₂A,
          Or.inl ⟨hi, h1⟩, Or.inl ⟨hj, h2⟩, hlt⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, v₂, ZFSet.mem_insert_of_mem _ hv₂A,
          Or.inr ⟨hni, rfl⟩, Or.inl ⟨hj, h2⟩, hz0 ▸ hzv₂⟩
    · rintro ⟨v₁, _, v₂, _, (⟨hi, h1⟩ | ⟨hni, rfl⟩), (⟨hj, h2⟩ | ⟨_, rfl⟩), hlt⟩
      · exact Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2,
          v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h1, h2, hlt⟩
      · exact (ZFSet.notMem_empty _ hlt).elim
      · exact Or.inr ⟨hni, hj, v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h2, ∅, hlt, rfl⟩
      · exact (ZFSet.notMem_empty _ hlt).elim
  · constructor
    · rintro (⟨hi, hj, v₁, hv₁A, v₂, hv₂A, h1, h2, heq⟩ | ⟨hi, hnj, v₁, hv₁A, h1, heq⟩ |
        ⟨hni, hj, v₂, hv₂A, h2, heq⟩ | ⟨hni, hnj⟩)
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁A, v₂, ZFSet.mem_insert_of_mem _ hv₂A,
          Or.inl ⟨hi, h1⟩, Or.inl ⟨hj, h2⟩, heq⟩
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁A, ∅, ZFSet.mem_insert _ _,
          Or.inl ⟨hi, h1⟩, Or.inr ⟨hnj, rfl⟩, heq⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, v₂, ZFSet.mem_insert_of_mem _ hv₂A,
          Or.inr ⟨hni, rfl⟩, Or.inl ⟨hj, h2⟩, heq.symm⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, ∅, ZFSet.mem_insert _ _,
          Or.inr ⟨hni, rfl⟩, Or.inr ⟨hnj, rfl⟩, rfl⟩
    · rintro ⟨v₁, _, v₂, _, (⟨hi, h1⟩ | ⟨hni, rfl⟩), (⟨hj, h2⟩ | ⟨hnj, rfl⟩), heq⟩
      · exact Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2,
          v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h1, h2, heq⟩
      · exact Or.inr (Or.inl ⟨hi, hnj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2, h1, heq⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨hni, hj, v₂,
          (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h2, heq.symm⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨hni, hnj⟩))

theorem pureDelta0_definesIn (w A F S y φ s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => DefinesIn (ρ w) (ρ A) (ρ F) (ρ S) (ρ y) (ρ φ) (ρ s)) :=
  ((PureDelta0.subset y A).and
    (PureDelta0.ball A ((PureDelta0.mem 0 (y + 1)).iff
      (PureDelta0.bex (F + 1) ((pureDelta0_isConsFinSeq (w + 2) (A + 2) 1 (s + 2) 0).and
        (PureDelta0.pair_mem (φ + 2) 0 (S + 2))))))).of_iff fun _ => Iff.rfl

theorem pureDelta0_isDefPowerset (w A F C S D : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsDefPowerset (ρ w) (ρ A) (ρ F) (ρ C) (ρ S) (ρ D)) :=
  ((PureDelta0.ball D (PureDelta0.bex (C + 1) (PureDelta0.bex (F + 2)
      (pureDelta0_definesIn (w + 3) (A + 3) (F + 3) (S + 3) 2 1 0)))).and
   (PureDelta0.ball C (PureDelta0.ball (F + 1) (PureDelta0.bex (D + 2)
      (pureDelta0_definesIn (w + 3) (A + 3) (F + 3) (S + 3) 0 2 1))))).of_iff fun _ => Iff.rfl

theorem pureDelta0_lexFinSeqLt (w A R s₁ s₂ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => LexFinSeqLt (ρ w) (ρ A) (ρ R) (ρ s₁) (ρ s₂)) :=
  (PureDelta0.bex w (PureDelta0.bex (w + 1)
    ((PureDelta0.isFunc 1 (A + 2) (s₁ + 2)).and
     ((PureDelta0.isFunc 0 (A + 2) (s₂ + 2)).and
      ((PureDelta0.mem 1 0).or
       ((PureDelta0.eq 1 0).and
        (PureDelta0.bex 1
          ((PureDelta0.ball 0 (PureDelta0.ball (A + 4)
            ((PureDelta0.pair_mem 1 0 (s₁ + 5)).imp (PureDelta0.pair_mem 1 0 (s₂ + 5))))).and
           (PureDelta0.bex (A + 3) (PureDelta0.bex (A + 4)
            ((PureDelta0.pair_mem 2 1 (s₁ + 5)).and
             ((PureDelta0.pair_mem 2 0 (s₂ + 5)).and
              (PureDelta0.pair_mem 1 0 (R + 5)))))))))))))).of_iff fun _ => Iff.rfl

theorem pureDelta0_codePairLt (w A O R φ₁ s₁ φ₂ s₂ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      CodePairLt (ρ w) (ρ A) (ρ O) (ρ R) (ρ φ₁) (ρ s₁) (ρ φ₂) (ρ s₂)) :=
  ((PureDelta0.pair_mem φ₁ φ₂ O).or
    ((PureDelta0.eq φ₁ φ₂).and (pureDelta0_lexFinSeqLt w A R s₁ s₂))).of_iff fun _ => Iff.rfl

theorem pureDelta0_isLeastDef (w A F C S O R y φ s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsLeastDef (ρ w) (ρ A) (ρ F) (ρ C) (ρ S) (ρ O) (ρ R) (ρ y) (ρ φ) (ρ s)) :=
    ((PureDelta0.mem φ C).and
      ((PureDelta0.mem s F).and
       ((pureDelta0_definesIn w A F S y φ s).and
        (PureDelta0.ball C (PureDelta0.ball (F + 1)
          ((pureDelta0_definesIn (w + 2) (A + 2) (F + 2) (S + 2) (y + 2) 1 0).imp
            (pureDelta0_codePairLt (w + 2) (A + 2) (O + 2) (R + 2)
              1 0 (φ + 2) (s + 2)).not)))))).of_iff
      fun _ => Iff.rfl

theorem pureDelta0_isDefPowersetOrder (w A F C S O R D R' : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsDefPowersetOrder (ρ w) (ρ A) (ρ F) (ρ C) (ρ S) (ρ O) (ρ R) (ρ D) (ρ R')) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ R', ∃ y₁ ∈ ρ D, ∃ y₂ ∈ ρ D, p = ZFSet.pair y₁ y₂) :=
    PureDelta0.ball R' (PureDelta0.bex (D + 1) (PureDelta0.bex (D + 2) (PureDelta0.isPair 1 0 2)))
  have hRel := PureDelta0.ball D (PureDelta0.ball (D + 1)
    ((PureDelta0.pair_mem 1 0 (R' + 2)).iff
      (((PureDelta0.mem 1 (A + 2)).and ((PureDelta0.mem 0 (A + 2)).and
          (PureDelta0.pair_mem 1 0 (R + 2)))).or
       (((PureDelta0.mem 1 (A + 2)).and (PureDelta0.mem 0 (A + 2)).not).or
        (((PureDelta0.mem 1 (A + 2)).not).and (((PureDelta0.mem 0 (A + 2)).not).and
          (PureDelta0.bex (C + 2) (PureDelta0.bex (F + 3)
            (PureDelta0.bex (C + 4) (PureDelta0.bex (F + 5)
              ((pureDelta0_isLeastDef (w + 6) (A + 6) (F + 6) (C + 6) (S + 6)
                  (O + 6) (R + 6) 5 3 2).and
               ((pureDelta0_isLeastDef (w + 6) (A + 6) (F + 6) (C + 6) (S + 6)
                  (O + 6) (R + 6) 4 1 0).and
                (pureDelta0_codePairLt (w + 6) (A + 6) (O + 6) (R + 6) 3 2 1 0)))))))))))))
  exact (hSub.and hRel).of_iff fun _ => Iff.rfl

/-! ### Constructible Sequence `lOrderSeq` and the First-Order Sentence `axL` -/

/-- The canonical sequence `β ↦ (lStage β, lOrder β)` for all ordinals `β ≤ α`. -/
def lOrderSeq (α : Ordinal.{u}) : ZFSet.{u} :=
  ZFSet.range fun x : (Order.succ α).toZFSet =>
    ZFSet.pair x.val (ZFSet.pair (lStage x.val.rank) (lOrder x.val.rank))

theorem mem_lOrderSeq {α : Ordinal.{u}} {p : ZFSet.{u}} :
    p ∈ lOrderSeq α ↔ ∃ β ≤ α, p = ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) := by
  rw [lOrderSeq, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨x, hx⟩, rfl⟩
    have hlt : x.rank < Order.succ α := (toZFSet_rank_self (Order.succ α)) ▸ ZFSet.rank_lt_of_mem hx
    have hOrd := (ZFSet.isOrdinal_toZFSet (Order.succ α)).mem hx
    exact ⟨x.rank, Order.lt_succ_iff.mp hlt, by rw [hOrd.toZFSet_rank_eq]⟩
  · rintro ⟨β, hβα, rfl⟩
    have hmem : β.toZFSet ∈ (Order.succ α).toZFSet :=
      Ordinal.toZFSet_mem_toZFSet_iff.mpr (Order.lt_succ_of_le hβα)
    refine ⟨⟨β.toZFSet, hmem⟩, ?_⟩
    rw [toZFSet_rank_self]

theorem pair_mem_lOrderSeq {α β : Ordinal.{u}} {P : ZFSet.{u}} (hβ : β ≤ α) :
    ZFSet.pair β.toZFSet P ∈ lOrderSeq α ↔ P = ZFSet.pair (lStage β) (lOrder β) := by
  rw [mem_lOrderSeq]
  constructor
  · rintro ⟨γ, _, hp⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    have hγβ : γ = β := by
      have := congrArg ZFSet.rank h1
      rw [toZFSet_rank_self, toZFSet_rank_self] at this
      exact this.symm
    exact hγβ ▸ h2
  · rintro rfl; exact ⟨β, hβ, rfl⟩

/-- First-order characterization of `L = lOrderSeq α` inside a transitive class `T`
(given `w = ω`, `C = codedFormulas`, `O = formOrder`). -/
def IsLOrderSeq (T : Set ZFSet.{u}) (w C O α L : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal α ∧
  ZFSet.IsFunc (insert α α) (ran L) L ∧
  (∀ p ∈ L, ∃ β X Y, p = ZFSet.pair β (ZFSet.pair X Y)) ∧
  ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ L ∧
  (∀ β ∈ α, ∀ X Y, ZFSet.pair β (ZFSet.pair X Y) ∈ L →
    ∀ X' Y', ZFSet.pair (insert β β) (ZFSet.pair X' Y') ∈ L →
      ∃ F ∈ T, ∃ S ∈ T, IsFinSeqs w X F ∧ IsSatRel w X F C S ∧
        IsDefPowerset w X F C S X' ∧ IsDefPowersetOrder w X F C S O Y X' Y') ∧
  (∀ μ ∈ insert α α, IsLimitOrdinal μ →
    ∀ X Y, ZFSet.pair μ (ZFSet.pair X Y) ∈ L →
      (∀ z ∈ X, ∃ β ∈ μ, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ L ∧ z ∈ X') ∧
      (∀ β ∈ μ, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ L → X' ⊆ X) ∧
      (∀ z ∈ Y, ∃ β ∈ μ, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ L ∧ z ∈ Y') ∧
      (∀ β ∈ μ, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ L → Y' ⊆ Y))

theorem pureFormula_isLOrderSeq (w C O α L : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) => IsLOrderSeq T (ρ w) (ρ C) (ρ O) (ρ α) (ρ L)) := by
  -- `ZFSet.IsFunc (insert α α) (ran L) L` is `PureDelta0`:
  have hFunc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.IsFunc (insert (ρ α) (ρ α)) (ran (ρ L)) (ρ L)) := by
    have h := (PureDelta0.ball L (PureDelta0.bex_pair 0
      ((PureDelta0.eq 1 (α + 3)).or (PureDelta0.mem 1 (α + 3))))).and
      ((PureDelta0.bex_ran L ((PureDelta0.pair_mem (α + 1) 0 (L + 1)).and
        (PureDelta0.ball_ran (L + 1)
          ((PureDelta0.pair_mem (α + 2) 0 (L + 2)).imp (PureDelta0.eq 0 1))))).and
       (PureDelta0.ball α (PureDelta0.bex_ran (L + 1) ((PureDelta0.pair_mem 1 0 (L + 2)).and
        (PureDelta0.ball_ran (L + 2)
          ((PureDelta0.pair_mem 2 0 (L + 3)).imp (PureDelta0.eq 0 1)))))))
    refine h.of_iff fun ρ => ⟨?_, ?_⟩
    · rintro ⟨hSub, ⟨v0, _, hv0, hu0⟩, hLt⟩
      refine ⟨fun p hp => ?_, fun β hβ => ?_⟩
      · obtain ⟨β, v, rfl, hβ⟩ := hSub p hp
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hβ, mem_ran.mpr ⟨β, hp⟩⟩
      · rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβα
        · exact ⟨v0, hv0, fun v' hv' => hu0 v' (mem_ran.mpr ⟨ρ α, hv'⟩) hv'⟩
        · obtain ⟨v, _, hv, hu⟩ := hLt β hβα
          exact ⟨v, hv, fun v' hv' => hu v' (mem_ran.mpr ⟨β, hv'⟩) hv'⟩
    · rintro ⟨hSub, hTot⟩
      refine ⟨fun p hp => ?_, ?_, fun β hβα => ?_⟩
      · obtain ⟨β, hβ, v, _, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
        exact ⟨β, v, rfl, ZFSet.mem_insert_iff.mp hβ⟩
      · obtain ⟨v, hv, hu⟩ := hTot (ρ α) (ZFSet.mem_insert _ _)
        exact ⟨v, mem_ran.mpr ⟨ρ α, hv⟩, hv, fun v' _ hv' => hu v' hv'⟩
      · obtain ⟨v, hv, hu⟩ := hTot β (ZFSet.mem_insert_of_mem _ hβα)
        exact ⟨v, mem_ran.mpr ⟨β, hv⟩, hv, fun v' _ hv' => hu v' hv'⟩
  have hBase : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ ρ L) :=
    (PureDelta0.bex_pair_mem L ((PureDelta0.isEmpty 1).and
      (PureDelta0.bex_pair 0 ((PureDelta0.isEmpty 1).and (PureDelta0.isEmpty 0))))).of_iff fun ρ =>
        ⟨fun ⟨a, b, hp, h1, c, d, heq, h2, h3⟩ => by
          simp only [envCons_zero, envCons_succ] at h1 heq h2 h3
          rw [h1, heq, h2, h3] at hp; exact hp,
         fun hp => ⟨∅, ZFSet.pair ∅ ∅, hp, rfl, ∅, ∅, rfl, rfl, rfl⟩⟩
  -- Successor clause (using `PureFormula.ball_pair_mem` and `PureFormula.ball_pair`):
  -- Outer `ball_pair_mem L` gives `β` (at 1), `P` (at 0);
  -- `ball_pair 0` gives `X` (at 1), `Y` (at 0), `P` (at 2), `β` (at 3);
  -- `ball_pair_mem (L + 4)` gives `β'` (at 1), `P'` (at 0), `Y` (2), `X` (3), `P` (4), `β` (5);
  -- `ball_pair 0` gives `X'` (1), `Y'` (0), `P'` (2), `β'` (3), `Y` (4), `X` (5), `P` (6), `β` (7).
  have hSucc : PureFormula (fun T ρ =>
      ∀ β ∈ ρ α, ∀ X Y, ZFSet.pair β (ZFSet.pair X Y) ∈ ρ L →
        ∀ X' Y', ZFSet.pair (insert β β) (ZFSet.pair X' Y') ∈ ρ L →
          ∃ F ∈ T, ∃ S ∈ T, IsFinSeqs (ρ w) X F ∧ IsSatRel (ρ w) X F (ρ C) S ∧
            IsDefPowerset (ρ w) X F (ρ C) S X' ∧
            IsDefPowersetOrder (ρ w) X F (ρ C) S (ρ O) Y X' Y') := by
    have hEx : PureFormula (fun T ρ =>
        ∃ F ∈ T, ∃ S ∈ T,
          IsFinSeqs (ρ (w + 8)) (ρ 5) F ∧ IsSatRel (ρ (w + 8)) (ρ 5) F (ρ (C + 8)) S ∧
          IsDefPowerset (ρ (w + 8)) (ρ 5) F (ρ (C + 8)) S (ρ 1) ∧
          IsDefPowersetOrder (ρ (w + 8)) (ρ 5) F (ρ (C + 8)) S (ρ (O + 8)) (ρ 4) (ρ 1) (ρ 0)) :=
      PureFormula.ex (PureFormula.ex
        ((pureDelta0_isFinSeqs (w + 10) 7 1).and
          ((pureDelta0_isSatRel (w + 10) 7 1 (C + 10) 0).and
           ((pureDelta0_isDefPowerset (w + 10) 7 1 (C + 10) 0 3).and
            (pureDelta0_isDefPowersetOrder (w + 10) 7 1 (C + 10) 0 (O + 10) 6 3 2)))).toPureFormula)
    have hRaw := PureFormula.ball_pair_mem L
      ((PureDelta0.mem 1 (α + 2)).toPureFormula.imp
        (PureFormula.ball_pair 0
          (PureFormula.ball_pair_mem (L + 4)
            ((PureDelta0.isSucc 5 1).toPureFormula.imp
              (PureFormula.ball_pair 0 hEx)))))
    refine hRaw.of_iff fun T _ ρ _ => ⟨?_, ?_⟩
    · intro h β hβα X Y hXY X' Y' hX'Y'
      exact h β (ZFSet.pair X Y) hXY hβα X Y rfl (insert β β) (ZFSet.pair X' Y') hX'Y' rfl X' Y' rfl
    · intro h β P hP hβα X Y hXY β' P' hP' hβ' X' Y' hX'Y'
      exact h β hβα X Y (hXY ▸ hP) X' Y' (hβ' ▸ hX'Y' ▸ hP')
  -- Limit clause: `Δ₀`!
  -- Outer `ball_pair_mem L` gives `μ` (at 1), `P` (at 0);
  -- `ball_pair 0` gives `X` (at 1), `Y` (at 0), `P` (at 2), `μ` (at 3), outer `k` at `k + 4`:
  have hLim : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ μ ∈ insert (ρ α) (ρ α), IsLimitOrdinal μ →
        ∀ X Y, ZFSet.pair μ (ZFSet.pair X Y) ∈ ρ L →
          (∀ z ∈ X, ∃ β ∈ μ, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ L ∧ z ∈ X') ∧
          (∀ β ∈ μ, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ L → X' ⊆ X) ∧
          (∀ z ∈ Y, ∃ β ∈ μ, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ L ∧ z ∈ Y') ∧
          (∀ β ∈ μ, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ L → Y' ⊆ Y)) := by
    have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ z ∈ ρ 1, ∃ β ∈ ρ 3, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ (L + 4) ∧ z ∈ X') :=
      (PureDelta0.ball 1 (PureDelta0.bex_pair_mem (L + 5)
        ((PureDelta0.mem 1 6).and (PureDelta0.bex_pair 0 (PureDelta0.mem 4 1))))).of_iff fun ρ =>
        forall_congr' fun z => imp_congr_right fun _ =>
          ⟨fun ⟨β, P', hP', hβ, X', Y', hXY', hz⟩ => ⟨β, hβ, X', Y', hXY' ▸ hP', hz⟩,
           fun ⟨β, hβ, X', Y', hXY', hz⟩ => ⟨β, ZFSet.pair X' Y', hXY', hβ, X', Y', rfl, hz⟩⟩
    have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ β ∈ ρ 3, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ (L + 4) → X' ⊆ ρ 1) :=
      (PureDelta0.ball_pair_mem (L + 4)
        ((PureDelta0.mem 1 5).imp (PureDelta0.ball_pair 0 (PureDelta0.subset 1 5)))).of_iff fun ρ =>
        ⟨fun h β hβ X' Y' hXY' => h β (ZFSet.pair X' Y') hXY' hβ X' Y' rfl,
         fun h β P' hP' hβ X' Y' hXY' => h β hβ X' Y' (hXY' ▸ hP')⟩
    have h3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ z ∈ ρ 0, ∃ β ∈ ρ 3, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ (L + 4) ∧ z ∈ Y') :=
      (PureDelta0.ball 0 (PureDelta0.bex_pair_mem (L + 5)
        ((PureDelta0.mem 1 6).and (PureDelta0.bex_pair 0 (PureDelta0.mem 4 0))))).of_iff fun ρ =>
        forall_congr' fun z => imp_congr_right fun _ =>
          ⟨fun ⟨β, P', hP', hβ, X', Y', hXY', hz⟩ => ⟨β, hβ, X', Y', hXY' ▸ hP', hz⟩,
           fun ⟨β, hβ, X', Y', hXY', hz⟩ => ⟨β, ZFSet.pair X' Y', hXY', hβ, X', Y', rfl, hz⟩⟩
    have h4 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ β ∈ ρ 3, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ (L + 4) → Y' ⊆ ρ 0) :=
      (PureDelta0.ball_pair_mem (L + 4)
        ((PureDelta0.mem 1 5).imp (PureDelta0.ball_pair 0 (PureDelta0.subset 0 4)))).of_iff fun ρ =>
        ⟨fun h β hβ X' Y' hXY' => h β (ZFSet.pair X' Y') hXY' hβ X' Y' rfl,
         fun h β P' hP' hβ X' Y' hXY' => h β hβ X' Y' (hXY' ▸ hP')⟩
    have hRaw := PureDelta0.ball_pair_mem L
      ((((PureDelta0.eq 1 (α + 2)).or (PureDelta0.mem 1 (α + 2))).and
        (PureDelta0.isLimitOrdinal 1)).imp
        (PureDelta0.ball_pair 0 (h1.and (h2.and (h3.and h4)))))
    refine hRaw.of_iff fun ρ => ⟨?_, ?_⟩
    · intro h μ hμ hLim X Y hXY
      exact h μ (ZFSet.pair X Y) hXY ⟨ZFSet.mem_insert_iff.mp hμ, hLim⟩ X Y rfl
    · intro h μ P hP ⟨hμ, hLim⟩ X Y hXY
      exact h μ (ZFSet.mem_insert_iff.mpr hμ) hLim X Y (hXY ▸ hP)
  have hPairVal : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ L, ∃ β X Y, p = ZFSet.pair β (ZFSet.pair X Y)) :=
    (PureDelta0.ball L (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0 (PureDelta0.eq 0 0)))).of_iff
      fun ρ => forall_congr' fun p => imp_congr_right fun _ =>
        ⟨fun ⟨β, P, h1, X, Y, h2, _⟩ => ⟨β, X, Y, h2 ▸ h1⟩,
         fun ⟨β, X, Y, h⟩ => ⟨β, ZFSet.pair X Y, h, X, Y, rfl, rfl⟩⟩
  exact ((PureDelta0.isOrdinal α).toPureFormula.and
    (hFunc.toPureFormula.and (hPairVal.toPureFormula.and
      (hBase.toPureFormula.and (hSucc.and hLim.toPureFormula))))).of_iff fun _ _ _ _ => Iff.rfl

/-- Semantic specification of the condensation axiom `axL` for a transitive class `T`. -/
def SatisfiesAxLProp (T : Set ZFSet.{u}) : Prop :=
  (∀ x ∈ T, ∀ y ∈ T, ∃ u ∈ T, u = ({x, y} : ZFSet.{u})) ∧
  (∀ x ∈ T, ∃ u ∈ T, u = ZFSet.sUnion x) ∧
  ∃ w ∈ T, w = ZFSet.omega.{u} ∧
  ∃ C ∈ T, IsCodedFormulas T w C ∧
  ∃ D ∈ T, IsFormDepth w C D ∧
  ∃ O ∈ T, IsFormOrder w C D O ∧
  (∀ A ∈ T, ∃ F ∈ T, IsFinSeqs w A F) ∧
  (∀ A ∈ T, ∀ F ∈ T, IsFinSeqs w A F → ∃ S ∈ T, IsSatRel w A F C S) ∧
  (∀ A ∈ T, ∀ F ∈ T, ∀ S ∈ T, IsFinSeqs w A F → IsSatRel w A F C S →
    ∃ D' ∈ T, IsDefPowerset w A F C S D') ∧
  (∀ A ∈ T, ∀ F ∈ T, ∀ S ∈ T, ∀ R ∈ T, ∀ D' ∈ T,
    IsFinSeqs w A F → IsSatRel w A F C S → IsDefPowerset w A F C S D' →
    ∃ R' ∈ T, IsDefPowersetOrder w A F C S O R D' R') ∧
  (∀ α ∈ T, ZFSet.IsOrdinal α → ∃ L ∈ T, IsLOrderSeq T w C O α L) ∧
  (∀ x ∈ T, ∃ α ∈ T, ∃ L ∈ T, IsLOrderSeq T w C O α L ∧
    ∃ X Y, ZFSet.pair α (ZFSet.pair X Y) ∈ L ∧ x ∈ X)

theorem pureFormula_satisfiesAxLProp :
    PureFormula (fun T (_ : ℕ → ZFSet.{u}) => SatisfiesAxLProp T) := by
  have hPair : PureFormula (fun T (_ : ℕ → ZFSet.{u}) =>
      ∀ x ∈ T, ∀ y ∈ T, ∃ u ∈ T, u = ({x, y} : ZFSet.{u})) :=
    PureFormula.all (PureFormula.all (PureFormula.ex (PureDelta0.isUPair 2 1 0).toPureFormula))
  have hUn : PureFormula (fun T (_ : ℕ → ZFSet.{u}) =>
      ∀ x ∈ T, ∃ u ∈ T, u = ZFSet.sUnion x) :=
    PureFormula.all (PureFormula.ex (PureDelta0.isSUnion 1 0).toPureFormula)
  -- Under `∃ w ∈ T, ∃ C ∈ T, ∃ D ∈ T, ∃ O ∈ T`: `O`=0, `D`=1, `C`=2, `w`=3!
  have hFin : PureFormula (fun T ρ => ∀ A ∈ T, ∃ F ∈ T, IsFinSeqs (ρ 3) A F) :=
    PureFormula.all (PureFormula.ex (pureDelta0_isFinSeqs 5 1 0).toPureFormula)
  have hSat : PureFormula (fun T ρ =>
      ∀ A ∈ T, ∀ F ∈ T, IsFinSeqs (ρ 3) A F → ∃ S ∈ T, IsSatRel (ρ 3) A F (ρ 2) S) :=
    PureFormula.all (PureFormula.all ((pureDelta0_isFinSeqs 5 1 0).toPureFormula.imp
      (PureFormula.ex (pureDelta0_isSatRel 6 2 1 5 0).toPureFormula)))
  have hDef : PureFormula (fun T ρ =>
      ∀ A ∈ T, ∀ F ∈ T, ∀ S ∈ T, IsFinSeqs (ρ 3) A F → IsSatRel (ρ 3) A F (ρ 2) S →
        ∃ D' ∈ T, IsDefPowerset (ρ 3) A F (ρ 2) S D') :=
    PureFormula.all (PureFormula.all (PureFormula.all
      ((pureDelta0_isFinSeqs 6 2 1).toPureFormula.imp
        ((pureDelta0_isSatRel 6 2 1 5 0).toPureFormula.imp
          (PureFormula.ex (pureDelta0_isDefPowerset 7 3 2 6 1 0).toPureFormula)))))
  have hDefO : PureFormula (fun T ρ =>
      ∀ A ∈ T, ∀ F ∈ T, ∀ S ∈ T, ∀ R ∈ T, ∀ D' ∈ T,
        IsFinSeqs (ρ 3) A F → IsSatRel (ρ 3) A F (ρ 2) S →
        IsDefPowerset (ρ 3) A F (ρ 2) S D' →
        ∃ R' ∈ T, IsDefPowersetOrder (ρ 3) A F (ρ 2) S (ρ 0) R D' R') :=
    PureFormula.all (PureFormula.all (PureFormula.all (PureFormula.all (PureFormula.all
      ((pureDelta0_isFinSeqs 8 4 3).toPureFormula.imp
        ((pureDelta0_isSatRel 8 4 3 7 2).toPureFormula.imp
          ((pureDelta0_isDefPowerset 8 4 3 7 2 0).toPureFormula.imp
            (PureFormula.ex
              (pureDelta0_isDefPowersetOrder 9 5 4 8 3 6 2 1 0).toPureFormula))))))))
  have hSeqEx : PureFormula (fun T ρ =>
      ∀ α ∈ T, ZFSet.IsOrdinal α → ∃ L ∈ T, IsLOrderSeq T (ρ 3) (ρ 2) (ρ 0) α L) :=
    PureFormula.all ((PureDelta0.isOrdinal 0).toPureFormula.imp
      (PureFormula.ex (pureFormula_isLOrderSeq 5 4 2 1 0)))
  have hVeqL : PureFormula (fun T ρ =>
      ∀ x ∈ T, ∃ α ∈ T, ∃ L ∈ T, IsLOrderSeq T (ρ 3) (ρ 2) (ρ 0) α L ∧
        ∃ X Y, ZFSet.pair α (ZFSet.pair X Y) ∈ L ∧ x ∈ X) := by
    have hMemX : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ X Y, ZFSet.pair (ρ 1) (ZFSet.pair X Y) ∈ ρ 0 ∧ ρ 2 ∈ X) :=
      (PureDelta0.bex_pair_mem 0
        ((PureDelta0.eq 1 3).and (PureDelta0.bex_pair 0 (PureDelta0.mem 6 1)))).of_iff fun ρ =>
          ⟨fun ⟨a, P, hP, hα, X, Y, hXY, hx⟩ => by
            simp only [envCons_zero, envCons_succ] at hα hXY hx
            rw [hα, hXY] at hP; exact ⟨X, Y, hP, hx⟩,
           fun ⟨X, Y, hXY, hx⟩ => ⟨ρ 1, ZFSet.pair X Y, hXY, rfl, X, Y, rfl, hx⟩⟩
    exact PureFormula.all (PureFormula.ex (PureFormula.ex
      ((pureFormula_isLOrderSeq 6 5 3 1 0).and hMemX.toPureFormula)))
  have hCore := PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex ((pureFormula_isCodedFormulas 1 0).and
      (PureFormula.ex ((pureDelta0_isFormDepth 2 1 0).toPureFormula.and
        (PureFormula.ex ((pureDelta0_isFormOrder 3 2 1 0).toPureFormula.and
          (hFin.and (hSat.and (hDef.and (hDefO.and (hSeqEx.and hVeqL))))))))))))
  exact (hPair.and (hUn.and hCore)).of_iff fun _ _ _ _ => Iff.rfl

/-- The closed first-order sentence `axL : ZFFormula` axiomatizing `SatisfiesAxLProp`. -/
def axL : ZFFormula :=
  let φ := pureFormula_satisfiesAxLProp.{u}.exists_formula.choose
  closeAll φ.freeBound φ

theorem isSentence_axL : axL.{u}.IsSentence :=
  isSentence_closeAll _

theorem satisfies_axL_iff {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (h0 : (∅ : ZFSet.{u}) ∈ T) :
    Satisfies T axL.{u} ↔ SatisfiesAxLProp T := by
  unfold Satisfies axL
  exact realize_closeAll ⟨∅, h0⟩ _ _ (SatisfiesAxLProp T)
    (fun ρ hρ => pureFormula_satisfiesAxLProp.{u}.exists_formula.choose_spec T hT ρ hρ)
    (fun _ => ∅) (fun _ => h0)

/-! ### Stage Membership Bounds for `lStage` -/

/-- Helper: ordinal addition `α + n` via `n`-fold `Order.succ`. -/
def ordAddNat (α : Ordinal.{u}) : ℕ → Ordinal.{u}
  | 0 => α
  | n + 1 => Order.succ (ordAddNat α n)

theorem ordAddNat_le_of_le {α : Ordinal.{u}} {m n : ℕ} (h : m ≤ n) :
    ordAddNat α m ≤ ordAddNat α n := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact le_trans ih (Order.le_succ _)

theorem ordAddNat_lt_limit {α lam : Ordinal.{u}} (hα : α < lam)
    (hns : ∀ β, lam ≠ Order.succ β) (n : ℕ) : ordAddNat α n < lam := by
  induction n with
  | zero => exact hα
  | succ n ih =>
    rcases lt_or_eq_of_le (Order.succ_le_of_lt ih) with hlt | heq
    · exact hlt
    · exact (hns _ heq.symm).elim

theorem ordAddNat_zero_lt_omega0 (n : ℕ) : ordAddNat (0 : Ordinal.{u}) n < Ordinal.omega0 := by
  induction n with
  | zero => exact Ordinal.omega0_pos
  | succ n ih =>
    have hns : ∀ β : Ordinal.{u}, Ordinal.omega0 ≠ Order.succ β := fun β h => by
      have h1 := Ordinal.isSuccLimit_omega0.succ_lt (h ▸ Order.lt_succ β)
      exact lt_irrefl _ (h ▸ h1)
    exact ordAddNat_lt_limit Ordinal.omega0_pos hns (n + 1)

/-- `Ordinal.omega0.toZFSet = ZFSet.omega`. -/
theorem omega0_toZFSet_eq_omega : (Ordinal.omega0.{u}).toZFSet = ZFSet.omega.{u} := by
  have hNatRank : ∀ n : ℕ, (zfNat.{u} n).rank = (n : Ordinal.{u}) := by
    intro n; induction n with
    | zero => simp only [zfNat, ZFSet.rank_empty, Nat.cast_zero]
    | succ n ih =>
      simp only [zfNat, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      exact max_eq_left le_self_add
  have hNatEq : ∀ n : ℕ, ((n : Ordinal.{u})).toZFSet = zfNat.{u} n := fun n => by
    rw [← hNatRank n, (isOrdinal_omega.mem (zfNat_mem_omega n)).toZFSet_rank_eq]
  ext x
  constructor
  · intro hx
    have hlt : x.rank < Ordinal.omega0 :=
      (toZFSet_rank_self Ordinal.omega0) ▸ ZFSet.rank_lt_of_mem hx
    obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hlt
    have hOrd := (ZFSet.isOrdinal_toZFSet Ordinal.omega0).mem hx
    rw [← hOrd.toZFSet_rank_eq, hn, hNatEq n]
    exact zfNat_mem_omega n
  · intro hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    rw [← hNatEq n]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (Ordinal.lt_omega0.mpr ⟨n, rfl⟩)

theorem omega_mem_lStage_omega_succ :
    ZFSet.omega.{u} ∈ lStage (Order.succ Ordinal.omega0.{u}) :=
  omega0_toZFSet_eq_omega ▸ toZFSet_mem_lStage_succ Ordinal.omega0

private theorem list_getD_eq_getElem {α : Type*} (l : List α) (d : α) {k : ℕ} (hk : k < l.length) :
    l.getD k d = l[k] := by
  simp only [List.getD, hk, getElem?_pos, Option.getD_some]

private theorem list_getD_eq_default {α : Type*} (l : List α) (d : α) {k : ℕ} (hk : l.length ≤ k) :
    l.getD k d = d := by
  simp only [List.getD, List.getElem?_eq_none hk, Option.getD_none]

/-- Any finite set of elements of `lStage α` lies in `lStage (Order.succ α)`. -/
theorem list_set_mem_lStage_succ {α : Ordinal.{u}} (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ lStage α) :
    ZFSet.sep (fun z => z ∈ l) (lStage α) ∈ lStage (Order.succ α) := by
  let mkDisj : ℕ → ZFFormula := fun n =>
    Nat.rec (.not (.eq 0 0)) (fun k acc => (ZFFormula.eq 0 (k + 1)).or acc) n
  have hDisj : ∀ (n : ℕ) (x : ZFSet.{u}) (L : List ZFSet.{u}),
      Realize { z : ZFSet.{u} | z ∈ lStage α } (mkDisj n) (envCons x (envOfList L)) ↔
        ∃ k < n, x = L.getD k ∅ := by
    intro n; induction n with
    | zero => intro x L; simp only [SetLike.setOfPred_mem_eq, Nat.rec_zero, realize_not,
        realize_eq, envCons_zero, not_true_eq_false, not_lt_zero, List.getD_eq_getElem?_getD,
        false_and, exists_const, mkDisj]
    | succ n ih =>
      intro x L
      simp only [mkDisj, realize_or, realize_eq, envCons_zero, envCons_succ, ih]
      constructor
      · rintro (h | ⟨k, hk, h⟩)
        · exact ⟨n, Nat.lt_succ_self n, h⟩
        · exact ⟨k, Nat.lt_succ_of_lt hk, h⟩
      · rintro ⟨k, hk, h⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
        · exact Or.inr ⟨k, hlt, h⟩
        · exact Or.inl h
  rw [lStage_succ]
  refine mem_defPowerset_of_list ZFSet.sep_subset (mkDisj l.length) l hl fun x hx => ?_
  rw [ZFSet.mem_sep, hDisj l.length x l, and_iff_right hx]
  constructor
  · intro hxl
    obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem hxl
    exact ⟨k, hk, (list_getD_eq_getElem l ∅ hk).symm⟩
  · rintro ⟨k, hk, rfl⟩
    rw [list_getD_eq_getElem l ∅ hk]
    exact List.getElem_mem hk

/-- Every finite set `s` whose elements lie in `lStage α` belongs to `lStage (Order.succ α)`. -/
theorem finite_mem_lStage_succ {α : Ordinal.{u}} {s : ZFSet.{u}}
    (hs : ∃ l : List ZFSet.{u}, ∀ z, z ∈ s ↔ z ∈ l) (hsub : s ⊆ lStage α) :
    s ∈ lStage (Order.succ α) := by
  obtain ⟨l, hl⟩ := hs
  have heq : s = ZFSet.sep (fun z => z ∈ l) (lStage α) := by
    ext z; rw [ZFSet.mem_sep, hl z]
    exact ⟨fun h => ⟨hsub ((hl z).mpr h), h⟩, And.right⟩
  rw [heq]
  exact list_set_mem_lStage_succ l fun x hx => hsub ((hl x).mpr hx)

/-- `lStage Ordinal.omega0` is closed under `∅`, `upair`, `pair`, `sUnion`, `insert`, and contains
every `zfNat n` and `codeFormula φ`. -/
theorem lStage_omega_mem_iff {x : ZFSet.{u}} :
    x ∈ lStage Ordinal.omega0.{u} ↔ ∃ n : ℕ, x ∈ lStage (n : Ordinal.{u}) := by
  have h0 : Ordinal.omega0.{u} ≠ 0 := ne_of_gt Ordinal.omega0_pos
  have hns : ∀ β : Ordinal.{u}, Ordinal.omega0 ≠ Order.succ β := fun β h => by
    have h1 := Ordinal.isSuccLimit_omega0.succ_lt (h ▸ Order.lt_succ β)
    exact lt_irrefl _ (h ▸ h1)
  rw [mem_lStage_limit h0 hns]
  constructor
  · rintro ⟨β, hβ, hx⟩; obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp hβ; exact ⟨n, hx⟩
  · rintro ⟨n, hx⟩; exact ⟨n, Ordinal.lt_omega0.mpr ⟨n, rfl⟩, hx⟩

theorem upair_mem_lStage_omega {x y : ZFSet.{u}}
    (hx : x ∈ lStage Ordinal.omega0.{u}) (hy : y ∈ lStage Ordinal.omega0.{u}) :
    ({x, y} : ZFSet.{u}) ∈ lStage Ordinal.omega0.{u} := by
  obtain ⟨m, hx⟩ := lStage_omega_mem_iff.mp hx
  obtain ⟨n, hy⟩ := lStage_omega_mem_iff.mp hy
  refine lStage_omega_mem_iff.mpr ⟨max m n + 1, ?_⟩
  have hEq : ((max m n + 1 : ℕ) : Ordinal.{u}) = Order.succ ((max m n : ℕ) : Ordinal.{u}) := by
    rw [Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
  rw [hEq]
  exact upair_mem_lStage_succ
    (lStage_mono (Nat.cast_le.mpr (le_max_left m n)) hx)
    (lStage_mono (Nat.cast_le.mpr (le_max_right m n)) hy)

theorem sUnion_mem_lStage_omega {x : ZFSet.{u}} (hx : x ∈ lStage Ordinal.omega0.{u}) :
    ZFSet.sUnion x ∈ lStage Ordinal.omega0.{u} := by
  obtain ⟨n, hx⟩ := lStage_omega_mem_iff.mp hx
  refine lStage_omega_mem_iff.mpr ⟨n + 1, ?_⟩
  have hEq : ((n + 1 : ℕ) : Ordinal.{u}) = Order.succ ((n : ℕ) : Ordinal.{u}) := by
    rw [Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
  rw [hEq]; exact sUnion_mem_lStage_succ hx

theorem pair_mem_lStage_omega {x y : ZFSet.{u}}
    (hx : x ∈ lStage Ordinal.omega0.{u}) (hy : y ∈ lStage Ordinal.omega0.{u}) :
    ZFSet.pair x y ∈ lStage Ordinal.omega0.{u} :=
  pair_mem_of_closed (fun _ ha _ hb => upair_mem_lStage_omega ha hb) hx hy

theorem insert_mem_lStage_omega {x y : ZFSet.{u}}
    (hx : x ∈ lStage Ordinal.omega0.{u}) (hy : y ∈ lStage Ordinal.omega0.{u}) :
    insert x y ∈ lStage Ordinal.omega0.{u} :=
  insert_mem_of_closed (fun _ ha _ hb => upair_mem_lStage_omega ha hb)
    (fun _ ha => sUnion_mem_lStage_omega ha) hx hy

theorem empty_mem_lStage_omega : (∅ : ZFSet.{u}) ∈ lStage Ordinal.omega0.{u} :=
  lStage_omega_mem_iff.mpr ⟨1, by
    simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩

theorem zfNat_mem_lStage_omega (n : ℕ) : zfNat.{u} n ∈ lStage Ordinal.omega0.{u} := by
  induction n with
  | zero => exact empty_mem_lStage_omega
  | succ n ih => exact insert_mem_lStage_omega ih ih

theorem codeFormula_mem_lStage_omega (φ : ZFFormula) :
    codeFormula.{u} φ ∈ lStage Ordinal.omega0.{u} := by
  induction φ with
  | mem i j =>
    exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 0)
      (pair_mem_lStage_omega (zfNat_mem_lStage_omega i) (zfNat_mem_lStage_omega j))
  | eq i j =>
    exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 1)
      (pair_mem_lStage_omega (zfNat_mem_lStage_omega i) (zfNat_mem_lStage_omega j))
  | not _ ih => exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 2) ih
  | and _ _ ih1 ih2 =>
    exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 3) (pair_mem_lStage_omega ih1 ih2)
  | ex _ ih => exact pair_mem_lStage_omega (zfNat_mem_lStage_omega 4) ih

/-- Helper: defining a subset of `lStage α` via a `PureDelta0` predicate with parameters in
`lStage α` yields an element of `lStage (Order.succ α)`. -/
theorem sep_mem_lStage_succ_of_pureDelta0 {α : Ordinal.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : PureDelta0 P) (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ lStage α) :
    ZFSet.sep (fun x => P (envCons x (envOfList l))) (lStage α) ∈ lStage (Order.succ α) := by
  obtain ⟨φ, _, hφ⟩ := hP
  rw [lStage_succ]
  have h0 : (∅ : ZFSet.{u}) ∈ lStage α ∨ lStage α = ∅ := by
    by_cases hα : α = 0
    · right; rw [hα, lStage_zero]
    · left
      have h1 : Order.succ (0 : Ordinal.{u}) ≤ α :=
        Order.succ_le_of_lt (lt_of_le_of_ne bot_le (Ne.symm hα))
      exact lStage_mono h1 (empty_mem_lStage_succ 0)
  rcases h0 with h0 | h0
  · refine mem_defPowerset_of_list ZFSet.sep_subset φ l hl fun x hx => ?_
    rw [ZFSet.mem_sep, and_iff_right hx]
    refine (hφ { z | z ∈ lStage α } (fun _ _ ha hb => isTransitive_lStage α _ ha hb)
      (envCons x (envOfList l)) ?_).symm
    intro i; cases i with
    | zero => exact hx
    | succ i =>
      simp only [envCons_succ, envOfList, Set.mem_ofPred_eq]
      by_cases hi : i < l.length
      · rw [list_getD_eq_getElem l ∅ hi]; exact hl _ (List.getElem_mem hi)
      · rw [list_getD_eq_default l ∅ (Nat.le_of_not_lt hi)]; exact h0
  · rw [h0]
    have heq : ZFSet.sep (fun x => P (envCons x (envOfList l))) ∅ = ∅ := by ext z; simp only [
        ZFSet.sep_empty, ZFSet.notMem_empty]
    rw [heq]; exact mem_defPowerset_of_list (ZFSet.empty_subset _) (.not (.eq 0 0)) [] (by simp)
      fun _ _ => by simp only [ZFSet.notMem_empty, Set.ofPred_false, realize_not, realize_eq,
          envCons_zero, not_true_eq_false]

/-- Helper: defining a subset of `lStage α` via a `PureFormula` predicate with parameters in
`lStage α` yields an element of `lStage (Order.succ α)`. -/
theorem sep_mem_lStage_succ_of_pureFormula {α : Ordinal.{u}}
    {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : PureFormula P) (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ lStage α) :
    ZFSet.sep (fun x => P { z | z ∈ lStage α } (envCons x (envOfList l))) (lStage α) ∈
      lStage (Order.succ α) := by
  obtain ⟨φ, hφ⟩ := hP
  rw [lStage_succ]
  have h0 : (∅ : ZFSet.{u}) ∈ lStage α ∨ lStage α = ∅ := by
    by_cases hα : α = 0
    · right; rw [hα, lStage_zero]
    · left
      have h1 : Order.succ (0 : Ordinal.{u}) ≤ α :=
        Order.succ_le_of_lt (lt_of_le_of_ne bot_le (Ne.symm hα))
      exact lStage_mono h1 (empty_mem_lStage_succ 0)
  rcases h0 with h0 | h0
  · refine mem_defPowerset_of_list ZFSet.sep_subset φ l hl fun x hx => ?_
    rw [ZFSet.mem_sep, and_iff_right hx]
    refine (hφ { z | z ∈ lStage α } (fun _ _ ha hb => isTransitive_lStage α _ ha hb)
      (envCons x (envOfList l)) ?_).symm
    intro i; cases i with
    | zero => exact hx
    | succ i =>
      simp only [envCons_succ, envOfList, Set.mem_ofPred_eq]
      by_cases hi : i < l.length
      · rw [list_getD_eq_getElem l ∅ hi]; exact hl _ (List.getElem_mem hi)
      · rw [list_getD_eq_default l ∅ (Nat.le_of_not_lt hi)]; exact h0
  · rw [h0]
    have heq :
        ZFSet.sep (fun x => P { z | z ∈ (∅ : ZFSet.{u}) } (envCons x (envOfList l))) ∅ = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, Set.ofPred_false, ZFSet.sep_empty]
    rw [heq]; exact mem_defPowerset_of_list (ZFSet.empty_subset _) (.not (.eq 0 0)) [] (by simp)
      fun _ _ => by simp only [ZFSet.notMem_empty, Set.ofPred_false, realize_not, realize_eq,
          envCons_zero, not_true_eq_false]

/-- Every formation sequence `g` over `ω` is hereditarily finite and belongs to `lStage ω`. -/
theorem formationSeq_mem_lStage_omega {g x : ZFSet.{u}} (hg : IsFormationSeq ZFSet.omega g x) :
    g ∈ lStage Ordinal.omega0.{u} := by
  obtain ⟨k, hkw, hgF, _, hStep⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  have hValMem : ∀ m ≤ n, ∀ y, ZFSet.pair (zfNat.{u} m) y ∈ g →
      y ∈ lStage Ordinal.omega0.{u} := by
    intro m
    refine Nat.strong_induction_on m fun m ih hm y hmy => ?_
    have hmDom : zfNat.{u} m ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
      (zfNat_mem_iff (m := m) (n := n + 1)).mpr (by omega)
    rcases hStep (zfNat m) hmDom y (mem_ran.mpr ⟨zfNat m, hmy⟩) hmy with
      ⟨i, hiw, j, hjw, h | h⟩ | ⟨m₁, hm₁, y₁, _, hm₁y₁, h | h⟩ |
      ⟨m₁, hm₁, m₂, hm₂, y₁, _, y₂, _, hm₁y₁, hm₂y₂, h⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_lStage_omega (.mem i' j')
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_lStage_omega (.eq i' j')
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      have hy1 := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
      exact h ▸ pair_mem_lStage_omega (zfNat_mem_lStage_omega 2) hy1
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      have hy1 := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
      exact h ▸ pair_mem_lStage_omega (zfNat_mem_lStage_omega 4) hy1
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
      obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₂ (zfNat_mem_omega m))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      have hm₂lt := zfNat_mem_iff.mp hm₂
      have hy1 := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
      have hy2 := ih m₂' hm₂lt (by omega) y₂ hm₂y₂
      exact h ▸ pair_mem_lStage_omega (zfNat_mem_lStage_omega 3) (pair_mem_lStage_omega hy1 hy2)
  have hBuild : ∀ r ≤ n + 1, restrict g (zfNat.{u} r) ∈ lStage Ordinal.omega0.{u} := by
    intro r; induction r with
    | zero =>
      intro _
      have heq : restrict g (zfNat.{u} 0) = ∅ := by
        ext p; simp only [mem_restrict, ZFSet.notMem_empty, iff_false]
        rintro ⟨_, _, hk, _, _⟩; exact ZFSet.notMem_empty _ hk
      exact heq ▸ empty_mem_lStage_omega
    | succ r ih =>
      intro hr
      have hrDom : zfNat.{u} r ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
        (zfNat_mem_iff (m := r) (n := n + 1)).mpr (by omega)
      obtain ⟨y, hry, _⟩ := hgF.2 (zfNat r) hrDom
      have heq : restrict g (zfNat.{u} (r + 1)) =
          insert (ZFSet.pair (zfNat.{u} r) y) (restrict g (zfNat.{u} r)) := by
        ext p; rw [mem_restrict, ZFSet.mem_insert_iff, mem_restrict]
        constructor
        · rintro ⟨hpg, m, hmr1, v, rfl⟩
          rcases ZFSet.mem_insert_iff.mp hmr1 with rfl | hmr
          · exact Or.inl (congrArg (ZFSet.pair _) ((isFunction_of_isFunc hgF).2 _ _ _ hpg hry))
          · exact Or.inr ⟨hpg, m, hmr, v, rfl⟩
        · rintro (rfl | ⟨hpg, m, hmr, v, rfl⟩)
          · exact ⟨hry, zfNat r, ZFSet.mem_insert _ _, y, rfl⟩
          · exact ⟨hpg, m, ZFSet.mem_insert_of_mem _ hmr, v, rfl⟩
      rw [heq]
      exact insert_mem_lStage_omega
        (pair_mem_lStage_omega (zfNat_mem_lStage_omega r) (hValMem r (by omega) y hry))
        (ih (by omega))
  have hgEq : g = restrict g (zfNat.{u} (n + 1)) := by
    ext p; rw [mem_restrict]
    exact ⟨fun hpg => let ⟨m, hm, v, _, heq⟩ := ZFSet.mem_prod.mp (hgF.1 hpg);
      ⟨hpg, m, hm, v, heq⟩, And.left⟩
  exact hgEq ▸ hBuild (n + 1) le_rfl

theorem codedFormulas_mem_lStage :
    codedFormulas.{u} ∈ lStage (ordAddNat Ordinal.omega0.{u} 2) := by
  let α := ordAddNat Ordinal.omega0.{u} 1
  have hW : ZFSet.omega.{u} ∈ lStage α := omega_mem_lStage_omega_succ
  have hL : lStage Ordinal.omega0.{u} ∈ lStage α := lStage_mem_lStage_succ Ordinal.omega0
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ g ∈ ρ 2, IsFormationSeq (ρ 1) g (ρ 0)) :=
    PureDelta0.bex 2 (pureDelta0_isFormationSeq 2 0 1)
  have hEq : codedFormulas.{u} =
      ZFSet.sep (fun x => ∃ g ∈ lStage Ordinal.omega0.{u}, IsFormationSeq ZFSet.omega g x)
        (lStage α) := by
    ext x; rw [ZFSet.mem_sep]
    constructor
    · intro hx
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hx
      have hxm : codeFormula.{u} φ ∈ lStage α :=
        lStage_mono (Order.le_succ _) (codeFormula_mem_lStage_omega φ)
      obtain ⟨g, _, hg⟩ := exists_formationSeq_in (T := Set.univ)
        (fun _ _ _ _ => trivial) trivial (fun _ _ _ _ => trivial) (fun _ _ => trivial) φ
      exact ⟨hxm, g, formationSeq_mem_lStage_omega hg, hg⟩
    · rintro ⟨_, g, _, hg⟩; exact mem_codedFormulas_of_isFormationSeq hg
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP [ZFSet.omega, lStage Ordinal.omega0]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl <;> assumption)

/-- Finite local depth witness on `ran g` for a formation sequence `g`. -/
private def IsLocalDepth (w g d : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (ran g) w d ∧
  (∀ c ∈ ran g, ∀ i ∈ w, ∀ j ∈ w,
    (c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨ c = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) →
      ZFSet.pair c (zfNat 0) ∈ d) ∧
  (∀ c ∈ ran g, ∀ c₁ ∈ ran g, ∀ m ∈ w,
    (c = ZFSet.pair (zfNat 2) c₁ ∨ c = ZFSet.pair (zfNat 4) c₁) →
      ZFSet.pair c₁ m ∈ d → ZFSet.pair c (insert m m) ∈ d) ∧
  (∀ c ∈ ran g, ∀ c₁ ∈ ran g, ∀ c₂ ∈ ran g, ∀ m₁ ∈ w, ∀ m₂ ∈ w,
    c = ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂) →
      ZFSet.pair c₁ m₁ ∈ d → ZFSet.pair c₂ m₂ ∈ d →
        ZFSet.pair c (insert (m₁ ∪ m₂) (m₁ ∪ m₂)) ∈ d)

private theorem pureDelta0_isLocalDepth (w g d : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsLocalDepth (ρ w) (ρ g) (ρ d)) := by
  have hFunc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.IsFunc (ran (ρ g)) (ρ w) (ρ d)) := by
    have h := (PureDelta0.ball d (PureDelta0.bex_pair 0
      ((PureDelta0.mem_ran 1 (g + 3)).and (PureDelta0.mem 0 (w + 3))))).and
      (PureDelta0.ball_ran g (PureDelta0.bex (w + 1) ((PureDelta0.pair_mem 1 0 (d + 2)).and
        (PureDelta0.ball (w + 2) ((PureDelta0.pair_mem 2 0 (d + 3)).imp (PureDelta0.eq 0 1))))))
    refine h.of_iff fun ρ => ⟨?_, ?_⟩
    · rintro ⟨hSub, hTot⟩
      refine ⟨fun p hp => ?_, fun c hc => ?_⟩
      · obtain ⟨c, m, rfl, hc, hm⟩ := hSub p hp
        exact ZFSet.pair_mem_prod.mpr ⟨hc, hm⟩
      · obtain ⟨m, _, hcm, hu⟩ := hTot c hc
        refine ⟨m, hcm, fun m' hm' => ?_⟩
        obtain ⟨_, m'', hp, _, hm''⟩ := hSub _ hm'
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hu m' hm'' hm'
    · rintro ⟨hSub, hTot⟩
      refine ⟨fun p hp => ?_, fun c hc => ?_⟩
      · obtain ⟨c, hc, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
        exact ⟨c, m, rfl, hc, hm⟩
      · obtain ⟨m, hcm, hu⟩ := hTot c hc
        exact ⟨m, (ZFSet.pair_mem_prod.mp (hSub hcm)).2, hcm, fun m' _ hm' => hu m' hm'⟩
  have hAt : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ c ∈ ran (ρ g), ∀ i ∈ ρ w, ∀ j ∈ ρ w,
        (c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨ c = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) →
          ZFSet.pair c (zfNat 0) ∈ ρ d) := by
    have hPair0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 2) (zfNat.{u} 0) ∈ ρ (d + 3)) :=
      (PureDelta0.bex_pair_mem (d + 3) ((PureDelta0.eq 1 4).and (PureDelta0.isNat 0 0))).of_iff
        fun ρ => ⟨fun ⟨a, b, hp, h1, h2⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
          fun hp => ⟨ρ 2, zfNat 0, hp, rfl, rfl⟩⟩
    exact PureDelta0.ball_ran g (PureDelta0.ball (w + 1) (PureDelta0.ball (w + 2)
      (((PureDelta0.isTaggedPair 0 1 0 2).or (PureDelta0.isTaggedPair 1 1 0 2)).imp hPair0)))
  have hUn : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ c ∈ ran (ρ g), ∀ c₁ ∈ ran (ρ g), ∀ m ∈ ρ w,
        (c = ZFSet.pair (zfNat 2) c₁ ∨ c = ZFSet.pair (zfNat 4) c₁) →
          ZFSet.pair c₁ m ∈ ρ d → ZFSet.pair c (insert m m) ∈ ρ d) := by
    have hPairS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 2) (insert (ρ 0) (ρ 0)) ∈ ρ (d + 3)) :=
      (PureDelta0.bex_pair_mem (d + 3) ((PureDelta0.eq 1 4).and (PureDelta0.isSucc 2 0))).of_iff
        fun ρ => ⟨fun ⟨a, b, hp, h1, h2⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
          fun hp => ⟨ρ 2, insert (ρ 0) (ρ 0), hp, rfl, rfl⟩⟩
    exact PureDelta0.ball_ran g (PureDelta0.ball_ran (g + 1) (PureDelta0.ball (w + 2)
      (((PureDelta0.isTagged 2 1 2).or (PureDelta0.isTagged 4 1 2)).imp
        ((PureDelta0.pair_mem 1 0 (d + 3)).imp hPairS))))
  have hBin : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ c ∈ ran (ρ g), ∀ c₁ ∈ ran (ρ g), ∀ c₂ ∈ ran (ρ g), ∀ m₁ ∈ ρ w, ∀ m₂ ∈ ρ w,
        c = ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂) →
          ZFSet.pair c₁ m₁ ∈ ρ d → ZFSet.pair c₂ m₂ ∈ ρ d →
            ZFSet.pair c (insert (m₁ ∪ m₂) (m₁ ∪ m₂)) ∈ ρ d) := by
    have hPairU : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 4) (insert (ρ 1 ∪ ρ 0) (ρ 1 ∪ ρ 0)) ∈ ρ (d + 5)) :=
      (PureDelta0.bex_pair_mem (d + 5) ((PureDelta0.eq 1 6).and
        (PureDelta0.bex 0 ((PureDelta0.isUnion 4 3 0).and (PureDelta0.isSucc 0 1))))).of_iff
        fun ρ => ⟨fun ⟨a, b, hp, h1, u, _, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 hu hv; rw [h1, hv, hu] at hp; exact hp,
          fun hp => ⟨ρ 4, insert (ρ 1 ∪ ρ 0) (ρ 1 ∪ ρ 0), hp, rfl, ρ 1 ∪ ρ 0,
            ZFSet.mem_insert _ _, rfl, rfl⟩⟩
    exact PureDelta0.ball_ran g (PureDelta0.ball_ran (g + 1) (PureDelta0.ball_ran (g + 2)
      (PureDelta0.ball (w + 3) (PureDelta0.ball (w + 4)
        ((PureDelta0.isTaggedPair 3 3 2 4).imp ((PureDelta0.pair_mem 3 1 (d + 5)).imp
          ((PureDelta0.pair_mem 2 0 (d + 5)).imp hPairU)))))))
  exact (hFunc.and (hAt.and (hUn.and hBin))).of_iff fun _ => Iff.rfl

/-- Every element of `ran g` for a formation sequence `g` over `ω` is a coded formula. -/
private theorem ran_formationSeq_subset_codedFormulas {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) : ran g ⊆ codedFormulas.{u} := by
  obtain ⟨k, hkw, hgF, _, hgStep⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  have hAll : ∀ j ≤ n, ∀ y, ZFSet.pair (zfNat.{u} j) y ∈ g → y ∈ codedFormulas.{u} := by
    intro j; refine Nat.strong_induction_on j fun j ih hj y hjy => ?_
    have hjd : zfNat.{u} j ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
      (zfNat_mem_iff (m := j) (n := n + 1)).mpr (by omega)
    rcases hgStep (zfNat j) hjd y (mem_ran.mpr ⟨zfNat j, hjy⟩) hjy with
      ⟨i, hiw, j', hjw, h | h⟩ | ⟨m₁, hm₁, y₁, _, hm₁y₁, h | h⟩ |
      ⟨m₁, hm₁, m₂, hm₂, y₁, _, y₂, _, hm₁y₁, hm₂y₂, h⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j'', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_codedFormulas (.mem i' j'')
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j'', rfl⟩ := mem_omega_iff.mp hjw
      exact h ▸ codeFormula_mem_codedFormulas (.eq i' j'')
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega j))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      obtain ⟨ψ₁, hψ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      exact h ▸ hψ₁ ▸ codeFormula_mem_codedFormulas (.not ψ₁)
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega j))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      obtain ⟨ψ₁, hψ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      exact h ▸ hψ₁ ▸ codeFormula_mem_codedFormulas (.ex ψ₁)
    · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega j))
      obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hm₂ (zfNat_mem_omega j))
      have hm₁lt := zfNat_mem_iff.mp hm₁
      have hm₂lt := zfNat_mem_iff.mp hm₂
      obtain ⟨ψ₁, hψ₁⟩ := mem_codedFormulas.mp (ih m₁' hm₁lt (by omega) y₁ hm₁y₁)
      obtain ⟨ψ₂, hψ₂⟩ := mem_codedFormulas.mp (ih m₂' hm₂lt (by omega) y₂ hm₂y₂)
      exact h ▸ hψ₁ ▸ hψ₂ ▸ codeFormula_mem_codedFormulas (.and ψ₁ ψ₂)
  intro c hc
  obtain ⟨m, hmc⟩ := mem_ran.mp hc
  have hmd := (ZFSet.pair_mem_prod.mp (hgF.1 hmc)).1
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive.mem_trans hmd (zfNat_mem_omega (n + 1)))
  exact hAll r (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hmd)) c hmc

/-- Helper: every finite set of elements of `lStage ω` lies in `lStage ω`. -/
private theorem finite_mem_lStage_omega {s : ZFSet.{u}}
    (hs : ∃ l : List ZFSet.{u}, ∀ z, z ∈ s ↔ z ∈ l)
    (hsub : s ⊆ lStage Ordinal.omega0.{u}) : s ∈ lStage Ordinal.omega0.{u} := by
  obtain ⟨l, hl⟩ := hs
  have hBuild : ∀ (L : List ZFSet.{u}), (∀ x ∈ L, x ∈ lStage Ordinal.omega0.{u}) →
      ZFSet.sep (fun z => z ∈ L) (lStage Ordinal.omega0.{u}) ∈ lStage Ordinal.omega0.{u} := by
    intro L; induction L with
    | nil =>
      intro _
      have h0 : ZFSet.sep (fun z => z ∈ ([] : List ZFSet.{u})) (lStage Ordinal.omega0.{u}) = ∅ := by
        ext z; simp only [List.not_mem_nil, ZFSet.mem_sep, and_false, ZFSet.notMem_empty]
      exact h0 ▸ empty_mem_lStage_omega
    | cons a t ih =>
      intro hL
      have heq : ZFSet.sep (fun z => z ∈ (a :: t)) (lStage Ordinal.omega0.{u}) =
          insert a (ZFSet.sep (fun z => z ∈ t) (lStage Ordinal.omega0.{u})) := by
        ext z; simp only [ZFSet.mem_sep, List.mem_cons, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨hz, rfl | hzt⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨hz, hzt⟩
        · rintro (rfl | ⟨hz, hzt⟩)
          · exact ⟨hL z (List.mem_cons_self ..), Or.inl rfl⟩
          · exact ⟨hz, Or.inr hzt⟩
      rw [heq]
      exact insert_mem_lStage_omega (hL a (List.mem_cons_self ..))
        (ih fun x hx => hL x (List.mem_cons_of_mem a hx))
  have hsEq : s = ZFSet.sep (fun z => z ∈ l) (lStage Ordinal.omega0.{u}) := by
    ext z; rw [ZFSet.mem_sep, hl z]
    exact ⟨fun h => ⟨hsub ((hl z).mpr h), h⟩, And.right⟩
  rw [hsEq]
  exact hBuild l fun x hx => hsub ((hl x).mpr hx)

/-- Every formation sequence `g` has finite range `ran g` (enumerable as a `List`). -/
private theorem ran_formationSeq_finite {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) :
    ∃ l : List ZFSet.{u}, ∀ z, z ∈ ran g ↔ z ∈ l := by
  obtain ⟨k, hkw, hgF, _, _⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  refine ⟨(List.range (n + 1)).map (fun m => apply g (zfNat.{u} m)), fun z => ?_⟩
  rw [List.mem_map, mem_ran]
  constructor
  · rintro ⟨m, hmz⟩
    have hmd := (ZFSet.pair_mem_prod.mp (hgF.1 hmz)).1
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hmd (zfNat_mem_omega (n + 1)))
    exact ⟨r, List.mem_range.mpr (zfNat_mem_iff.mp hmd),
      apply_eq_of_mem (isFunction_of_isFunc hgF) hmz⟩
  · rintro ⟨r, hr, rfl⟩
    have hrm : zfNat.{u} r ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
      zfNat_mem_iff.mpr (List.mem_range.mp hr)
    exact ⟨zfNat r, pair_apply_mem (isFunction_of_isFunc hgF) ((dom_eq_of_isFunc hgF).symm ▸ hrm)⟩

theorem formDepth_mem_lStage :
    formDepth.{u} ∈ lStage (ordAddNat Ordinal.omega0.{u} 2) := by
  let α := ordAddNat Ordinal.omega0.{u} 1
  have hW : ZFSet.omega.{u} ∈ lStage α := omega_mem_lStage_omega_succ
  have hL : lStage Ordinal.omega0.{u} ∈ lStage α := lStage_mem_lStage_succ Ordinal.omega0
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c d, ρ 0 = ZFSet.pair c d ∧ ∃ g ∈ ρ 2, ∃ dw ∈ ρ 2,
        IsFormationSeq (ρ 1) g c ∧ IsLocalDepth (ρ 1) g dw ∧ ρ 0 ∈ dw) :=
    PureDelta0.bex_pair 0 (PureDelta0.bex 4 (PureDelta0.bex 5
      ((pureDelta0_isFormationSeq 5 1 3).and
        ((pureDelta0_isLocalDepth 5 1 0).and (PureDelta0.mem 4 0)))))
  have hEq : formDepth.{u} =
      ZFSet.sep (fun p => ∃ c d, p = ZFSet.pair c d ∧
        ∃ g ∈ lStage Ordinal.omega0.{u}, ∃ dw ∈ lStage Ordinal.omega0.{u},
          IsFormationSeq ZFSet.omega g c ∧ IsLocalDepth ZFSet.omega g dw ∧ p ∈ dw) (lStage α) := by
    ext p; rw [ZFSet.mem_sep, mem_formDepth]
    constructor
    · rintro ⟨φ, rfl⟩
      have hpL : ZFSet.pair (codeFormula.{u} φ) (zfNat (formDepthNat φ)) ∈ lStage α :=
        lStage_mono (Order.le_succ _)
          (pair_mem_lStage_omega (codeFormula_mem_lStage_omega φ) (zfNat_mem_lStage_omega _))
      obtain ⟨g, _, hg⟩ := exists_formationSeq_in (T := Set.univ)
        (fun _ _ _ _ => trivial) trivial (fun _ _ _ _ => trivial) (fun _ _ => trivial) φ
      have hgL := formationSeq_mem_lStage_omega hg
      let dw := restrict formDepth.{u} (ran g)
      have hdwMem : ∀ q, q ∈ dw ↔ ∃ c ∈ ran g, ∃ ψ : ZFFormula,
          c = codeFormula.{u} ψ ∧ q = ZFSet.pair c (zfNat.{u} (formDepthNat ψ)) := by
        intro q; rw [mem_restrict]
        constructor
        · rintro ⟨hq, c, hc, v, rfl⟩
          obtain ⟨ψ, hp⟩ := mem_formDepth.mp hq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact ⟨codeFormula ψ, hc, ψ, rfl, rfl⟩
        · rintro ⟨c, hc, ψ, rfl, rfl⟩
          exact ⟨pair_mem_formDepth.mpr rfl, codeFormula ψ, hc, zfNat (formDepthNat ψ), rfl⟩
      have hdwL : dw ∈ lStage Ordinal.omega0.{u} := by
        obtain ⟨l, hl⟩ := ran_formationSeq_finite hg
        refine finite_mem_lStage_omega
          ⟨l.map (fun c => ZFSet.pair c (apply formDepth.{u} c)), fun q => ?_⟩
          (fun q hq => by
            obtain ⟨_, _, ψ, rfl, rfl⟩ := (hdwMem q).mp hq
            exact pair_mem_lStage_omega (codeFormula_mem_lStage_omega ψ) (zfNat_mem_lStage_omega _))
        rw [List.mem_map, hdwMem]
        constructor
        · rintro ⟨c, hc, ψ, rfl, rfl⟩
          have hF := (isFormDepth_iff (D := formDepth.{u})).mpr rfl |>.1
          exact ⟨codeFormula ψ, (hl _).mp hc, congrArg (ZFSet.pair _)
            (apply_eq_of_mem (isFunction_of_isFunc hF) (pair_mem_formDepth.mpr rfl))⟩
        · rintro ⟨c, hcl, rfl⟩
          have hcRan := (hl c).mpr hcl
          obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hcRan)
          have hF := (isFormDepth_iff (D := formDepth.{u})).mpr rfl |>.1
          exact ⟨codeFormula ψ, hcRan, ψ, rfl, congrArg (ZFSet.pair _)
            (apply_eq_of_mem (isFunction_of_isFunc hF) (pair_mem_formDepth.mpr rfl))⟩
      have hdwLocal : IsLocalDepth ZFSet.omega g dw := by
        have hF := (isFormDepth_iff (D := formDepth.{u})).mpr rfl
        refine ⟨⟨fun q hq => ?_, fun c hc => ?_⟩, fun c hc i hi j hj h => ?_,
          fun c hc c₁ hc₁ m hm h h1 => ?_, fun c hc c₁ hc₁ c₂ hc₂ m₁ hm₁ m₂ hm₂ h h1 h2 => ?_⟩
        · obtain ⟨c, hc, ψ, rfl, rfl⟩ := (hdwMem q).mp hq
          exact ZFSet.pair_mem_prod.mpr ⟨hc, zfNat_mem_omega _⟩
        · obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hc)
          exact ⟨zfNat (formDepthNat ψ), (hdwMem _).mpr ⟨_, hc, ψ, rfl, rfl⟩,
            fun v hv => pair_mem_formDepth.mp (mem_restrict.mp hv).1⟩
        · rcases h with rfl | rfl
          · exact mem_restrict.mpr ⟨(hF.2.1 i hi j hj).1, _, hc, _, rfl⟩
          · exact mem_restrict.mpr ⟨(hF.2.1 i hi j hj).2, _, hc, _, rfl⟩
        · obtain ⟨_, _, ψ₁, rfl, hp⟩ := (hdwMem _).mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases h with rfl | rfl
          · exact mem_restrict.mpr
              ⟨(hF.2.2.1 _ (codeFormula_mem_codedFormulas ψ₁) _ hm
                (pair_mem_formDepth.mpr rfl)).1, _, hc, _, rfl⟩
          · exact mem_restrict.mpr
              ⟨(hF.2.2.1 _ (codeFormula_mem_codedFormulas ψ₁) _ hm
                (pair_mem_formDepth.mpr rfl)).2, _, hc, _, rfl⟩
        · obtain ⟨_, _, ψ₁, rfl, hp1⟩ := (hdwMem _).mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
          obtain ⟨_, _, ψ₂, rfl, hp2⟩ := (hdwMem _).mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          subst h
          exact mem_restrict.mpr
            ⟨hF.2.2.2 _ (codeFormula_mem_codedFormulas ψ₁) _ (codeFormula_mem_codedFormulas ψ₂)
              _ hm₁ _ hm₂ (pair_mem_formDepth.mpr rfl) (pair_mem_formDepth.mpr rfl), _, hc, _, rfl⟩
      refine ⟨hpL, codeFormula φ, zfNat (formDepthNat φ), rfl, g, hgL, dw, hdwL, hg, hdwLocal,
        (hdwMem _).mpr ⟨codeFormula φ, mem_ran.mpr ⟨hg.choose, hg.choose_spec.2.2.1⟩, φ, rfl, rfl⟩⟩
    · rintro ⟨_, c, d, rfl, g, _, dw, _, hg, hdw, hmem⟩
      obtain ⟨k, hkw, hgF, _, hStep⟩ := hg
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
      have hAgree : ∀ m ≤ n, ∀ y, ZFSet.pair (zfNat.{u} m) y ∈ g →
          ∃ ψ : ZFFormula, y = codeFormula.{u} ψ ∧
            ZFSet.pair y (zfNat.{u} (formDepthNat ψ)) ∈ dw := by
        intro m
        refine Nat.strong_induction_on m fun m ih hm y hmy => ?_
        have hmd : zfNat.{u} m ∈ insert (zfNat.{u} n) (zfNat.{u} n) :=
          (zfNat_mem_iff (m := m) (n := n + 1)).mpr (by omega)
        have hyRan : y ∈ ran g := mem_ran.mpr ⟨zfNat m, hmy⟩
        rcases hStep (zfNat m) hmd y hyRan hmy with
          ⟨i, hiw, j, hjw, h | h⟩ | ⟨m₁, hm₁, y₁, hy₁Ran, hm₁y₁, h | h⟩ |
          ⟨m₁, hm₁, m₂, hm₂, y₁, hy₁Ran, y₂, hy₂Ran, hm₁y₁, hm₂y₂, h⟩
        · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
          exact ⟨.mem i' j', h, hdw.2.1 y hyRan _ hiw _ hjw (Or.inl h)⟩
        · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiw; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjw
          exact ⟨.eq i' j', h, hdw.2.1 y hyRan _ hiw _ hjw (Or.inr h)⟩
        · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
          have hm₁lt : m₁' < m := zfNat_mem_iff.mp hm₁
          obtain ⟨ψ₁, rfl, h1⟩ := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
          exact ⟨.not ψ₁, h, hdw.2.2.1 y hyRan _ hy₁Ran _ (zfNat_mem_omega _) (Or.inl h) h1⟩
        · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
          have hm₁lt : m₁' < m := zfNat_mem_iff.mp hm₁
          obtain ⟨ψ₁, rfl, h1⟩ := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
          exact ⟨.ex ψ₁, h, hdw.2.2.1 y hyRan _ hy₁Ran _ (zfNat_mem_omega _) (Or.inr h) h1⟩
        · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hm₁ (zfNat_mem_omega m))
          obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hm₂ (zfNat_mem_omega m))
          have hm₁lt : m₁' < m := zfNat_mem_iff.mp hm₁
          have hm₂lt : m₂' < m := zfNat_mem_iff.mp hm₂
          obtain ⟨ψ₁, rfl, h1⟩ := ih m₁' hm₁lt (by omega) y₁ hm₁y₁
          obtain ⟨ψ₂, rfl, h2⟩ := ih m₂' hm₂lt (by omega) y₂ hm₂y₂
          have hMax : zfNat.{u} (formDepthNat ψ₁) ∪ zfNat.{u} (formDepthNat ψ₂) =
              zfNat.{u} (max (formDepthNat ψ₁) (formDepthNat ψ₂)) := by
            rcases le_total (formDepthNat ψ₁) (formDepthNat ψ₂) with hle | hle
            · rw [max_eq_right hle]; ext z; rw [ZFSet.mem_union]
              exact ⟨fun hz => hz.elim (fun hz => by
                obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                  (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega _))
                exact zfNat_mem_iff.mpr
                  (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hle)) id, Or.inr⟩
            · rw [max_eq_left hle]; ext z; rw [ZFSet.mem_union]
              exact ⟨fun hz => hz.elim id (fun hz => by
                obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                  (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega _))
                exact zfNat_mem_iff.mpr
                  (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hle)), Or.inl⟩
          have hres := hdw.2.2.2 y hyRan _ hy₁Ran _ hy₂Ran _ (zfNat_mem_omega _) _
            (zfNat_mem_omega _) h h1 h2
          rw [hMax] at hres
          exact ⟨.and ψ₁ ψ₂, h, hres⟩
      have hcRan : c ∈ ran g := (ZFSet.pair_mem_prod.mp (hdw.1.1 hmem)).1
      obtain ⟨m, hmc⟩ := mem_ran.mp hcRan
      have hmd := (ZFSet.pair_mem_prod.mp (hgF.1 hmc)).1
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hmd (zfNat_mem_omega (n + 1)))
      obtain ⟨ψ, rfl, hψ⟩ :=
        hAgree r (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hmd)) c hmc
      have hdeq : d = zfNat (formDepthNat ψ) := (isFunction_of_isFunc hdw.1).2 _ _ _ hmem hψ
      exact ⟨ψ, hdeq ▸ rfl⟩
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP [ZFSet.omega, lStage Ordinal.omega0]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl <;> assumption)

/-- Every formation sequence `g` whose last entry is `codeFormula (.and φ ψ)` has `ran g` closed
under subformulas (every subformula of any element of `ran g` lies in `ran g`). -/
private theorem ran_formationSeq_subformula_closed {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) :
    (∀ φ, codeFormula.{u} (.not φ) ∈ ran g → codeFormula.{u} φ ∈ ran g) ∧
    (∀ φ, codeFormula.{u} (.ex φ) ∈ ran g → codeFormula.{u} φ ∈ ran g) ∧
    (∀ φ ψ, codeFormula.{u} (.and φ ψ) ∈ ran g →
      codeFormula.{u} φ ∈ ran g ∧ codeFormula.{u} ψ ∈ ran g) := by
  obtain ⟨k, hkw, hgF, _, hgStep⟩ := hg
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkw
  have hCheck : ∀ c ∈ ran g,
      (∀ φ, c = codeFormula.{u} (.not φ) → codeFormula.{u} φ ∈ ran g) ∧
      (∀ φ, c = codeFormula.{u} (.ex φ) → codeFormula.{u} φ ∈ ran g) ∧
      (∀ φ ψ, c = codeFormula.{u} (.and φ ψ) →
        codeFormula.{u} φ ∈ ran g ∧ codeFormula.{u} ψ ∈ ran g) := by
    intro c hc
    obtain ⟨m, hmc⟩ := mem_ran.mp hc
    have hmd := (ZFSet.pair_mem_prod.mp (hgF.1 hmc)).1
    rcases hgStep m hmd c hc hmc with
      ⟨_, _, _, _, h | h⟩ | ⟨_, _, y₁, hy₁, _, h | h⟩ | ⟨_, _, _, _, y₁, hy₁, y₂, hy₂, _, _, h⟩
    · refine ⟨fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim⟩
    · refine ⟨fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim⟩
    · refine ⟨fun φ heq => by
          have := (ZFSet.pair_inj.mp (heq.symm.trans h)).2; exact this ▸ hy₁,
        fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim⟩
    · refine ⟨fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun φ heq => by
          have := (ZFSet.pair_inj.mp (heq.symm.trans h)).2; exact this ▸ hy₁,
        fun _ _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim⟩
    · refine ⟨fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun _ heq =>
          (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp (heq.symm.trans h)).1).elim,
        fun φ ψ heq => by
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (heq.symm.trans h)).2
          exact ⟨h1 ▸ hy₁, h2 ▸ hy₂⟩⟩
  exact ⟨fun φ h => (hCheck _ h).1 φ rfl, fun φ h => (hCheck _ h).2.1 φ rfl,
    fun φ ψ h => (hCheck _ h).2.2 φ ψ rfl⟩

/-- Restricting `formOrder` to `ran g × ran g` for a formation sequence `g` satisfies
`IsFormOrder`. -/
private theorem isFormOrder_restrict_ran_formationSeq {g x : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) :
    IsFormOrder ZFSet.omega (ran g) formDepth
      (ZFSet.sep (fun q => q ∈ formOrder.{u}) (ZFSet.prod (ran g) (ran g))) := by
  let o := ZFSet.sep (fun q => q ∈ formOrder.{u}) (ZFSet.prod (ran g) (ran g))
  have hSubCl := ran_formationSeq_subformula_closed hg
  have hFull := (isFormOrder_iff (O := formOrder.{u})).mpr rfl
  refine ⟨fun q hq => ?_, fun c₁ hc₁ c₂ hc₂ d₁ hd₁ d₂ hd₂ h1 h2 => ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hq).1
    exact ⟨a, ha, b, hb, rfl⟩
  · have hFullIff := hFull.2 c₁ (ran_formationSeq_subset_codedFormulas hg hc₁)
      c₂ (ran_formationSeq_subset_codedFormulas hg hc₂) d₁ hd₁ d₂ hd₂ h1 h2
    have hmemO : ZFSet.pair c₁ c₂ ∈ o ↔ ZFSet.pair c₁ c₂ ∈ formOrder.{u} := by
      simp only [o, ZFSet.mem_sep, ZFSet.pair_mem_prod, hc₁, hc₂, and_self, true_and]
    rw [hmemO, hFullIff]
    apply or_congr_right; apply and_congr_right; intro _
    apply or_congr_right; apply or_congr_right; apply or_congr
    · constructor
      · rintro ⟨a, haC, b, hbC, (⟨h1', h2'⟩ | ⟨h1', h2'⟩), hord⟩
        · obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp haC
          obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp hbC
          have haG := hSubCl.1 χ₁ (by rw [codeFormula, ← h1']; exact hc₁)
          have hbG := hSubCl.1 χ₂ (by rw [codeFormula, ← h2']; exact hc₂)
          exact ⟨_, haG, _, hbG, Or.inl ⟨h1', h2'⟩,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haG, hbG⟩, hord⟩⟩
        · obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp haC
          obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp hbC
          have haG := hSubCl.2.1 χ₁ (by rw [codeFormula, ← h1']; exact hc₁)
          have hbG := hSubCl.2.1 χ₂ (by rw [codeFormula, ← h2']; exact hc₂)
          exact ⟨_, haG, _, hbG, Or.inr ⟨h1', h2'⟩,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haG, hbG⟩, hord⟩⟩
      · rintro ⟨a, haG, b, hbG, htag, hord⟩
        exact ⟨a, ran_formationSeq_subset_codedFormulas hg haG,
          b, ran_formationSeq_subset_codedFormulas hg hbG, htag, (ZFSet.mem_sep.mp hord).2⟩
    · constructor
      · rintro ⟨a₁, ha₁C, a₂, ha₂C, b₁, hb₁C, b₂, hb₂C, h1', h2', hord⟩
        obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp ha₁C
        obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp ha₂C
        obtain ⟨η₁, rfl⟩ := mem_codedFormulas.mp hb₁C
        obtain ⟨η₂, rfl⟩ := mem_codedFormulas.mp hb₂C
        obtain ⟨ha₁G, ha₂G⟩ := hSubCl.2.2 χ₁ χ₂ (by rw [codeFormula, ← h1']; exact hc₁)
        obtain ⟨hb₁G, hb₂G⟩ := hSubCl.2.2 η₁ η₂ (by rw [codeFormula, ← h2']; exact hc₂)
        refine ⟨_, ha₁G, _, ha₂G, _, hb₁G, _, hb₂G, h1', h2', ?_⟩
        rcases hord with hL | ⟨heq, hR⟩
        · exact Or.inl (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha₁G, hb₁G⟩, hL⟩)
        · exact Or.inr ⟨heq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha₂G, hb₂G⟩, hR⟩⟩
      · rintro ⟨a₁, ha₁G, a₂, ha₂G, b₁, hb₁G, b₂, hb₂G, h1', h2', hord⟩
        refine ⟨a₁, ran_formationSeq_subset_codedFormulas hg ha₁G,
          a₂, ran_formationSeq_subset_codedFormulas hg ha₂G,
          b₁, ran_formationSeq_subset_codedFormulas hg hb₁G,
          b₂, ran_formationSeq_subset_codedFormulas hg hb₂G, h1', h2', ?_⟩
        rcases hord with hL | ⟨heq, hR⟩
        · exact Or.inl (ZFSet.mem_sep.mp hL).2
        · exact Or.inr ⟨heq, (ZFSet.mem_sep.mp hR).2⟩

/-- Any relation `o` satisfying `IsFormOrder ZFSet.omega (ran g) formDepth o` agrees with
`formLt` on pairs of codes in `ran g`. -/
private theorem isFormOrder_agree_ran_formationSeq {g x o : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x) (ho : IsFormOrder ZFSet.omega (ran g) formDepth o) :
    ∀ φ ψ : ZFFormula, codeFormula.{u} φ ∈ ran g → codeFormula.{u} ψ ∈ ran g →
      (ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ o ↔ formLt φ ψ) := by
  have hSubCl := ran_formationSeq_subformula_closed hg
  have hSubC := ran_formationSeq_subset_codedFormulas hg
  suffices h : ∀ d, ∀ φ ψ : ZFFormula, formDepthNat φ = d →
      codeFormula.{u} φ ∈ ran g → codeFormula.{u} ψ ∈ ran g →
      (ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ o ↔ formLt φ ψ) from
    fun φ ψ => h (formDepthNat φ) φ ψ rfl
  intro d; refine Nat.strong_induction_on d fun d ih φ ψ hφd hφG hψG => ?_
  have hRel := ho.2 _ hφG _ hψG _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)
    (pair_mem_formDepth.mpr rfl) (pair_mem_formDepth.mpr rfl)
  have hFull := ((isFormOrder_iff (O := formOrder.{u})).mpr rfl).2
    _ (codeFormula_mem_codedFormulas φ) _ (codeFormula_mem_codedFormulas ψ)
    _ (zfNat_mem_omega _) _ (zfNat_mem_omega _)
    (pair_mem_formDepth.mpr rfl) (pair_mem_formDepth.mpr rfl)
  rw [hRel, ← pair_mem_formOrder, hFull]
  apply or_congr_right; apply and_congr_right; intro _
  apply or_congr_right; apply or_congr_right; apply or_congr
  · constructor
    · rintro ⟨a, haG, b, hbG, htag, hord⟩
      obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp (hSubC haG)
      obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp (hSubC hbG)
      have hdlt : formDepthNat χ₁ < d := by
        rcases htag with ⟨h1, _⟩ | ⟨h1, _⟩
        · cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
          have := codeFormula_injective (ZFSet.pair_inj.mp h1).2
          subst this; simp only [formDepthNat] at hφd; omega
        · cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
          have := codeFormula_injective (ZFSet.pair_inj.mp h1).2
          subst this; simp only [formDepthNat] at hφd; omega
      exact ⟨_, codeFormula_mem_codedFormulas χ₁, _, codeFormula_mem_codedFormulas χ₂, htag,
        pair_mem_formOrder.mpr ((ih _ hdlt χ₁ χ₂ rfl haG hbG).mp hord)⟩
    · rintro ⟨a, haC, b, hbC, htag, hord⟩
      obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp haC
      obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp hbC
      rcases htag with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · have haG := hSubCl.1 χ₁ (by rw [codeFormula, ← h1]; exact hφG)
        have hbG := hSubCl.1 χ₂ (by rw [codeFormula, ← h2]; exact hψG)
        have hdlt : formDepthNat χ₁ < d := by
          cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
          have := codeFormula_injective (ZFSet.pair_inj.mp h1).2
          subst this; simp only [formDepthNat] at hφd; omega
        exact ⟨_, haG, _, hbG, Or.inl ⟨h1, h2⟩,
          (ih _ hdlt χ₁ χ₂ rfl haG hbG).mpr (pair_mem_formOrder.mp hord)⟩
      · have haG := hSubCl.2.1 χ₁ (by rw [codeFormula, ← h1]; exact hφG)
        have hbG := hSubCl.2.1 χ₂ (by rw [codeFormula, ← h2]; exact hψG)
        have hdlt : formDepthNat χ₁ < d := by
          cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
          have := codeFormula_injective (ZFSet.pair_inj.mp h1).2
          subst this; simp only [formDepthNat] at hφd; omega
        exact ⟨_, haG, _, hbG, Or.inr ⟨h1, h2⟩,
          (ih _ hdlt χ₁ χ₂ rfl haG hbG).mpr (pair_mem_formOrder.mp hord)⟩
  · constructor
    · rintro ⟨a₁, ha₁G, a₂, ha₂G, b₁, hb₁G, b₂, hb₂G, h1, h2, hord⟩
      obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp (hSubC ha₁G)
      obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp (hSubC ha₂G)
      obtain ⟨η₁, rfl⟩ := mem_codedFormulas.mp (hSubC hb₁G)
      obtain ⟨η₂, rfl⟩ := mem_codedFormulas.mp (hSubC hb₂G)
      have hdlt1 : formDepthNat χ₁ < d ∧ formDepthNat χ₂ < d := by
        cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
        obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
        rw [codeFormula_injective e1, codeFormula_injective e2] at hφd
        simp only [formDepthNat] at hφd; omega
      refine ⟨_, codeFormula_mem_codedFormulas χ₁, _, codeFormula_mem_codedFormulas χ₂,
        _, codeFormula_mem_codedFormulas η₁, _, codeFormula_mem_codedFormulas η₂, h1, h2, ?_⟩
      rcases hord with hL | ⟨heq, hR⟩
      · exact Or.inl (pair_mem_formOrder.mpr ((ih _ hdlt1.1 χ₁ η₁ rfl ha₁G hb₁G).mp hL))
      · exact Or.inr ⟨heq, pair_mem_formOrder.mpr ((ih _ hdlt1.2 χ₂ η₂ rfl ha₂G hb₂G).mp hR)⟩
    · rintro ⟨a₁, ha₁C, a₂, ha₂C, b₁, hb₁C, b₂, hb₂C, h1, h2, hord⟩
      obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp ha₁C
      obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp ha₂C
      obtain ⟨η₁, rfl⟩ := mem_codedFormulas.mp hb₁C
      obtain ⟨η₂, rfl⟩ := mem_codedFormulas.mp hb₂C
      obtain ⟨ha₁G, ha₂G⟩ := hSubCl.2.2 χ₁ χ₂ (by rw [codeFormula, ← h1]; exact hφG)
      obtain ⟨hb₁G, hb₂G⟩ := hSubCl.2.2 η₁ η₂ (by rw [codeFormula, ← h2]; exact hψG)
      have hdlt1 : formDepthNat χ₁ < d ∧ formDepthNat χ₂ < d := by
        cases φ <;> try (exfalso; exact zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h1).1)
        obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).2
        rw [codeFormula_injective e1, codeFormula_injective e2] at hφd
        simp only [formDepthNat] at hφd; omega
      refine ⟨_, ha₁G, _, ha₂G, _, hb₁G, _, hb₂G, h1, h2, ?_⟩
      rcases hord with hL | ⟨heq, hR⟩
      · exact Or.inl ((ih _ hdlt1.1 χ₁ η₁ rfl ha₁G hb₁G).mpr (pair_mem_formOrder.mp hL))
      · exact Or.inr ⟨heq, (ih _ hdlt1.2 χ₂ η₂ rfl ha₂G hb₂G).mpr (pair_mem_formOrder.mp hR)⟩

theorem formOrder_mem_lStage :
    formOrder.{u} ∈ lStage (ordAddNat Ordinal.omega0.{u} 3) := by
  let α := ordAddNat Ordinal.omega0.{u} 2
  have hW : ZFSet.omega.{u} ∈ lStage α :=
    lStage_mono (Order.le_succ _) omega_mem_lStage_omega_succ
  have hL : lStage Ordinal.omega0.{u} ∈ lStage α :=
    lStage_mono (Order.le_succ _) (lStage_mem_lStage_succ Ordinal.omega0)
  have hD : formDepth.{u} ∈ lStage α := formDepth_mem_lStage
  have hIsRan : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = ran (ρ 1)) :=
    ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
      (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2⟩; ext z; exact ⟨h1 z, h2 z⟩
        · intro heq; rw [heq]; exact ⟨fun _ h => h, fun _ h => h⟩
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c₁ c₂, ρ 0 = ZFSet.pair c₁ c₂ ∧
        ∃ g ∈ ρ 2, ∃ U ∈ ρ 2, ∃ o ∈ ρ 2,
          IsFormationSeq (ρ 1) g (ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂)) ∧
          U = ran g ∧ IsFormOrder (ρ 1) U (ρ 3) o ∧ ρ 0 ∈ o) := by
    have hFormAnd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        IsFormationSeq (ρ 6) (ρ 2) (ZFSet.pair (zfNat 3) (ZFSet.pair (ρ 4) (ρ 3)))) :=
      (PureDelta0.bex_ran 2 ((PureDelta0.isTaggedPair 3 5 4 0).and
        (pureDelta0_isFormationSeq 7 3 0))).of_iff fun ρ =>
          ⟨fun ⟨z, _, hz, hg⟩ => by
            simp only [envCons_zero, envCons_succ] at hz hg; exact hz ▸ hg,
           fun hg => ⟨_, mem_ran.mpr ⟨hg.choose, hg.choose_spec.2.2.1⟩, rfl, hg⟩⟩
    exact PureDelta0.bex_pair 0 (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 6
      (hFormAnd.and ((hIsRan.reindex fun | 0 => 1 | 1 => 2 | n => n).and
        ((pureDelta0_isFormOrder 6 1 8 0).and (PureDelta0.mem 5 0)))))))
  have hEq : formOrder.{u} =
      ZFSet.sep (fun p => ∃ c₁ c₂, p = ZFSet.pair c₁ c₂ ∧
        ∃ g ∈ lStage Ordinal.omega0.{u}, ∃ U ∈ lStage Ordinal.omega0.{u},
        ∃ o ∈ lStage Ordinal.omega0.{u},
          IsFormationSeq ZFSet.omega g (ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂)) ∧
          U = ran g ∧ IsFormOrder ZFSet.omega U formDepth o ∧ p ∈ o) (lStage α) := by
    ext p; rw [ZFSet.mem_sep]
    constructor
    · intro hp
      obtain ⟨c₁, hc₁, c₂, hc₂, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc₁
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hc₂
      have hpL : ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ lStage α :=
        lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 2))
          (pair_mem_lStage_omega (codeFormula_mem_lStage_omega φ) (codeFormula_mem_lStage_omega ψ))
      obtain ⟨g, _, hg⟩ := exists_formationSeq_in (T := Set.univ)
        (fun _ _ _ _ => trivial) trivial (fun _ _ _ _ => trivial) (fun _ _ => trivial) (.and φ ψ)
      have hgL := formationSeq_mem_lStage_omega hg
      have hUL : ran g ∈ lStage Ordinal.omega0.{u} :=
        finite_mem_lStage_omega (ran_formationSeq_finite hg) fun c hc => by
          obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hc)
          exact codeFormula_mem_lStage_omega χ
      let o := ZFSet.sep (fun q => q ∈ formOrder.{u}) (ZFSet.prod (ran g) (ran g))
      have hoL : o ∈ lStage Ordinal.omega0.{u} := by
        classical
        obtain ⟨l, hl⟩ := ran_formationSeq_finite hg
        refine finite_mem_lStage_omega
          ⟨(l.flatMap fun a => l.map fun b => ZFSet.pair a b).filter
            (fun q => decide (q ∈ formOrder.{u})), fun q => ?_⟩
          (fun q hq => by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hq).1
            obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg ha)
            obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hb)
            exact pair_mem_lStage_omega (codeFormula_mem_lStage_omega χ₁)
              (codeFormula_mem_lStage_omega χ₂))
        simp only [o, ZFSet.mem_sep, ZFSet.mem_prod, List.mem_filter, List.mem_flatMap,
          List.mem_map, decide_eq_true_eq]
        constructor
        · rintro ⟨⟨a, ha, b, hb, rfl⟩, hqo⟩
          exact ⟨⟨a, (hl a).mp ha, b, (hl b).mp hb, rfl⟩, hqo⟩
        · rintro ⟨⟨a, ha, b, hb, rfl⟩, hqo⟩
          exact ⟨⟨a, (hl a).mpr ha, b, (hl b).mpr hb, rfl⟩, hqo⟩
      have hAndRan : codeFormula.{u} (.and φ ψ) ∈ ran g :=
        mem_ran.mpr ⟨hg.choose, hg.choose_spec.2.2.1⟩
      obtain ⟨hφG, hψG⟩ := (ran_formationSeq_subformula_closed hg).2.2 φ ψ hAndRan
      exact ⟨hpL, _, _, rfl, g, hgL, ran g, hUL, o, hoL, hg, rfl,
        isFormOrder_restrict_ran_formationSeq hg,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hφG, hψG⟩, hp⟩⟩
    · rintro ⟨_, c₁, c₂, rfl, g, _, U, _, o, _, hg, rfl, ho, hmem⟩
      obtain ⟨a, haG, b, hbG, hp⟩ := ho.1 _ hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg haG)
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hbG)
      exact pair_mem_formOrder.mpr (isFormOrder_agree_ran_formationSeq hg ho φ ψ haG hbG |>.mp hmem)
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP [ZFSet.omega, lStage Ordinal.omega0, formDepth]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl <;> assumption)

/-- If `Ordinal.omega0 ≤ γ` and `A ∈ lStage (Order.succ γ)`, then `finSeqs A ∈ lStage (γ + 4)`. -/
theorem finSeqs_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ) {A : ZFSet.{u}}
    (hA : A ∈ lStage (Order.succ γ)) :
    finSeqs A ∈ lStage (ordAddNat γ 4) := by
  have hAsub : A ⊆ lStage γ := by rw [lStage_succ] at hA; exact (mem_defPowerset.mp hA).1
  have hSub3 : finSeqs A ⊆ lStage (ordAddNat γ 3) := by
    intro s hs
    obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnw
    refine finite_mem_lStage_succ
      ⟨(List.range m).map (fun r => ZFSet.pair (zfNat.{u} r) (apply s (zfNat.{u} r))),
        fun p => ?_⟩ fun p hp => ?_
    · rw [List.mem_map]
      constructor
      · intro hp
        obtain ⟨k, hkm, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hkm (zfNat_mem_omega m))
        exact ⟨r, List.mem_range.mpr (zfNat_mem_iff.mp hkm),
          congrArg (ZFSet.pair _) (apply_eq_of_mem (isFunction_of_isFunc hsF) hp)⟩
      · rintro ⟨r, hr, rfl⟩
        have hrm : zfNat.{u} r ∈ zfNat.{u} m := zfNat_mem_iff.mpr (List.mem_range.mp hr)
        exact pair_apply_mem (isFunction_of_isFunc hsF) ((dom_eq_of_isFunc hsF).symm ▸ hrm)
    · obtain ⟨k, hkm, v, hvA, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
      have hkG : k ∈ lStage γ :=
        lStage_mono hγ (isTransitive_lStage Ordinal.omega0 _
          (zfNat_mem_lStage_omega m) hkm)
      exact pair_mem_lStage_add_two hkG (hAsub hvA)
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ n ∈ ρ 1, ZFSet.IsFunc n (ρ 2) (ρ 0)) :=
    PureDelta0.bex 1 (PureDelta0.isFunc 0 3 1)
  have hEq : finSeqs A =
      ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s) (lStage (ordAddNat γ 3)) := by
    ext s; rw [ZFSet.mem_sep, mem_finSeqs]
    exact ⟨fun h => ⟨hSub3 (mem_finSeqs.mpr h), h⟩, And.right⟩
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP [ZFSet.omega, A]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 3)))
            omega_mem_lStage_omega_succ
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 3)) hA)

/-- Helper combinator for evaluating `envOfFinSeq (ρ si) i` inside a `PureDelta0` predicate:
given `P` expecting the value `v` at index `0` and the remaining environment shifted by `+1`,
`withEnvVal i si wi P` asserts `P (envCons (envOfFinSeq (ρ si) i) ρ)` whenever `ρ si` is a
function and `ρ wi = ZFSet.omega`. -/
private theorem pureDelta0_withEnvVal (i si wi : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : PureDelta0 P) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∃ k v, ZFSet.pair k v ∈ ρ si ∧ k = zfNat.{u} i ∧ P (envCons v ρ)) ∨
      ((∀ k v, ZFSet.pair k v ∈ ρ si → k ≠ zfNat.{u} i) ∧
        ∃ e ∈ ρ wi, e = ∅ ∧ P (envCons e ρ))) := by
  have hLeft : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ k v, ZFSet.pair k v ∈ ρ si ∧ k = zfNat.{u} i ∧ P (envCons v ρ)) :=
    (PureDelta0.bex_pair_mem si ((PureDelta0.isNat i 1).and
      (hP.reindex fun | 0 => 0 | n + 1 => n + 2))).of_iff fun ρ => by
        have heq : ∀ k v, (envCons v (envCons k ρ) ∘
            fun m => match m with | 0 => 0 | n + 1 => n + 2) = envCons v ρ := fun k v => by
          funext m; cases m <;> rfl
        constructor
        · rintro ⟨k, v, hkv, hk, hp⟩
          exact ⟨k, v, hkv, hk, (heq k v) ▸ hp⟩
        · rintro ⟨k, v, hkv, hk, hp⟩
          exact ⟨k, v, hkv, hk, (heq k v).symm ▸ hp⟩
  have hNone : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k v, ZFSet.pair k v ∈ ρ si → k ≠ zfNat.{u} i) :=
    PureDelta0.ball_pair_mem si (PureDelta0.isNat i 1).not
  have hRight : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ e ∈ ρ wi, e = ∅ ∧ P (envCons e ρ)) :=
    PureDelta0.bex wi ((PureDelta0.isEmpty 0).and hP)
  exact hLeft.or (hNone.and hRight)

/-- For each fixed formula `φ : ZFFormula`, there is a `PureDelta0` predicate on `[s, A, F, ω]`
matching `Realize {x | x ∈ A} φ (envOfFinSeq s)` when `s ∈ F = finSeqs A` and `ω = ZFSet.omega`. -/
private theorem pureDelta0_realize_finSeq (φ : ZFFormula) :
    ∃ P : (ℕ → ZFSet.{u}) → Prop, PureDelta0 P ∧
      ∀ (A s : ZFSet.{u}), s ∈ finSeqs A →
        (P (envCons s (envOfList [A, finSeqs A, ZFSet.omega.{u}])) ↔
          Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s)) := by
  induction φ with
  | mem i j =>
    let Q := fun ρ : ℕ → ZFSet.{u} =>
      (∃ k v, ZFSet.pair k v ∈ ρ 1 ∧ k = zfNat.{u} j ∧ ρ 0 ∈ v) ∨
      ((∀ k v, ZFSet.pair k v ∈ ρ 1 → k ≠ zfNat.{u} j) ∧
        ∃ e ∈ ρ 4, e = ∅ ∧ ρ 0 ∈ e)
    have hQ : PureDelta0 Q :=
      (pureDelta0_withEnvVal j 1 4 (PureDelta0.mem 1 0)).of_iff fun ρ => Iff.rfl
    have hP := pureDelta0_withEnvVal i 0 3 hQ
    refine ⟨_, hP, fun A s hs => ?_⟩
    obtain ⟨n, _, hsF⟩ := mem_finSeqs.mp hs
    have hStep : ∀ (idx : ℕ) (R : ZFSet.{u} → Prop),
        ((∃ k v, ZFSet.pair k v ∈ s ∧ k = zfNat.{u} idx ∧ R v) ∨
          ((∀ k v, ZFSet.pair k v ∈ s → k ≠ zfNat.{u} idx) ∧
            ∃ e ∈ ZFSet.omega.{u}, e = ∅ ∧ R e)) ↔ R (envOfFinSeq s idx) := by
      intro idx R
      unfold envOfFinSeq
      split_ifs with hdom
      · have hpair := pair_apply_mem (isFunction_of_isFunc hsF) hdom
        constructor
        · rintro (⟨k, v, hkv, rfl, hR⟩ | ⟨hnone, _⟩)
          · rwa [apply_eq_of_mem (isFunction_of_isFunc hsF) hkv]
          · exact (hnone _ _ hpair rfl).elim
        · intro hR
          exact Or.inl ⟨zfNat idx, apply s (zfNat idx), hpair, rfl, hR⟩
      · constructor
        · rintro (⟨k, v, hkv, rfl, _⟩ | ⟨_, e, _, rfl, hR⟩)
          · exact (hdom (mem_dom.mpr ⟨v, hkv⟩)).elim
          · exact hR
        · intro hR
          exact Or.inr ⟨fun k v hkv heq => hdom (heq ▸ mem_dom.mpr ⟨v, hkv⟩),
            ∅, zfNat_mem_omega 0, rfl, hR⟩
    simp only [Q, envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
      List.getElem?_cons_succ, Option.getD_some, realize_mem]
    rw [hStep i (fun u => (∃ k v, ZFSet.pair k v ∈ s ∧ k = zfNat.{u} j ∧ u ∈ v) ∨
      ((∀ k v, ZFSet.pair k v ∈ s → k ≠ zfNat.{u} j) ∧
        ∃ e ∈ ZFSet.omega.{u}, e = ∅ ∧ u ∈ e)),
      hStep j (fun v => envOfFinSeq s i ∈ v)]
  | eq i j =>
    let Q := fun ρ : ℕ → ZFSet.{u} =>
      (∃ k v, ZFSet.pair k v ∈ ρ 1 ∧ k = zfNat.{u} j ∧ ρ 0 = v) ∨
      ((∀ k v, ZFSet.pair k v ∈ ρ 1 → k ≠ zfNat.{u} j) ∧
        ∃ e ∈ ρ 4, e = ∅ ∧ ρ 0 = e)
    have hQ : PureDelta0 Q :=
      (pureDelta0_withEnvVal j 1 4 (PureDelta0.eq 1 0)).of_iff fun ρ => Iff.rfl
    have hP := pureDelta0_withEnvVal i 0 3 hQ
    refine ⟨_, hP, fun A s hs => ?_⟩
    obtain ⟨n, _, hsF⟩ := mem_finSeqs.mp hs
    have hStep : ∀ (idx : ℕ) (R : ZFSet.{u} → Prop),
        ((∃ k v, ZFSet.pair k v ∈ s ∧ k = zfNat.{u} idx ∧ R v) ∨
          ((∀ k v, ZFSet.pair k v ∈ s → k ≠ zfNat.{u} idx) ∧
            ∃ e ∈ ZFSet.omega.{u}, e = ∅ ∧ R e)) ↔ R (envOfFinSeq s idx) := by
      intro idx R
      unfold envOfFinSeq
      split_ifs with hdom
      · have hpair := pair_apply_mem (isFunction_of_isFunc hsF) hdom
        constructor
        · rintro (⟨k, v, hkv, rfl, hR⟩ | ⟨hnone, _⟩)
          · rwa [apply_eq_of_mem (isFunction_of_isFunc hsF) hkv]
          · exact (hnone _ _ hpair rfl).elim
        · intro hR
          exact Or.inl ⟨zfNat idx, apply s (zfNat idx), hpair, rfl, hR⟩
      · constructor
        · rintro (⟨k, v, hkv, rfl, _⟩ | ⟨_, e, _, rfl, hR⟩)
          · exact (hdom (mem_dom.mpr ⟨v, hkv⟩)).elim
          · exact hR
        · intro hR
          exact Or.inr ⟨fun k v hkv heq => hdom (heq ▸ mem_dom.mpr ⟨v, hkv⟩),
            ∅, zfNat_mem_omega 0, rfl, hR⟩
    simp only [Q, envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
      List.getElem?_cons_succ, Option.getD_some, realize_eq]
    rw [hStep i (fun u => (∃ k v, ZFSet.pair k v ∈ s ∧ k = zfNat.{u} j ∧ u = v) ∨
      ((∀ k v, ZFSet.pair k v ∈ s → k ≠ zfNat.{u} j) ∧
        ∃ e ∈ ZFSet.omega.{u}, e = ∅ ∧ u = e)),
      hStep j (fun v => envOfFinSeq s i = v)]
  | not ψ ih =>
    obtain ⟨P, hP, hIff⟩ := ih
    exact ⟨_, hP.not, fun A s hs => by rw [realize_not, ← hIff A s hs]⟩
  | and ψ₁ ψ₂ ih1 ih2 =>
    obtain ⟨P₁, hP₁, hIff1⟩ := ih1
    obtain ⟨P₂, hP₂, hIff2⟩ := ih2
    exact ⟨_, hP₁.and hP₂, fun A s hs => by rw [realize_and, ← hIff1 A s hs, ← hIff2 A s hs]⟩
  | ex ψ ih =>
    obtain ⟨P, hP, hIff⟩ := ih
    have hEx : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ s' ∈ ρ 2, IsConsFinSeq (ρ 3) (ρ 1) x (ρ 0) s' ∧
          P (envCons s' (fun k => ρ (k + 1)))) :=
      (PureDelta0.bex 1 (PureDelta0.bex 3
        ((pureDelta0_isConsFinSeq 5 3 1 2 0).and
          (hP.reindex fun | 0 => 0 | n + 1 => n + 3)))).of_iff fun ρ => by
        have heq : ∀ x s', (envCons s' (envCons x ρ) ∘
            fun m => match m with | 0 => 0 | n + 1 => n + 3) =
            envCons s' (fun k => ρ (k + 1)) := fun x s' => by
          funext m; cases m <;> rfl
        constructor
        · rintro ⟨x, hx, s', hs', hc, hp⟩
          exact ⟨x, hx, s', hs', hc, (heq x s') ▸ hp⟩
        · rintro ⟨x, hx, s', hs', hc, hp⟩
          exact ⟨x, hx, s', hs', hc, (heq x s').symm ▸ hp⟩
    refine ⟨_, hEx, fun A s hs => ?_⟩
    obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
    have hShift : ∀ s', (envCons s' (fun k =>
        envCons s (envOfList [A, finSeqs A, ZFSet.omega.{u}]) (k + 1))) =
        envCons s' (envOfList [A, finSeqs A, ZFSet.omega.{u}]) := fun s' => by
      funext k; cases k <;> rfl
    rw [realize_ex]
    constructor
    · rintro ⟨x, hxA, s', hs'F, hcons, hPs'⟩
      simp only [envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
        List.getElem?_cons_succ, Option.getD_some] at hxA hs'F hcons
      rw [hShift s', hIff A s' hs'F] at hPs'
      have hs'Eq := isConsFinSeq_unique hcons
      rw [hs'Eq, envOfFinSeq_consFinSeq hxA hnw hsF] at hPs'
      exact ⟨x, hxA, hPs'⟩
    · rintro ⟨x, hxA, hReal⟩
      refine ⟨x, by simpa [envOfList] using hxA,
        consFinSeq x s, by simpa [envOfList] using consFinSeq_mem_finSeqs hxA hs,
        by simpa [envOfList] using consFinSeq_isConsFinSeq hxA hnw hsF, ?_⟩
      rw [hShift, hIff A _ (consFinSeq_mem_finSeqs hxA hs), envOfFinSeq_consFinSeq hxA hnw hsF]
      exact hReal

/-- For each fixed `φ : ZFFormula`, its satisfaction slice over `A` lies in `lStage (γ + 5)`. -/
private theorem satSlice_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ)
    {A : ZFSet.{u}} (hA : A ∈ lStage (Order.succ γ)) (φ : ZFFormula) :
    ZFSet.sep (fun s => Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s)) (finSeqs A) ∈
      lStage (ordAddNat γ 5) := by
  obtain ⟨P, hP, hIff⟩ := pureDelta0_realize_finSeq.{u} φ
  have hF : finSeqs A ∈ lStage (ordAddNat γ 4) := finSeqs_mem_lStage hγ hA
  have hQ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 ∈ ρ 2 ∧ P ρ) :=
    (PureDelta0.mem 0 2).and hP
  have hEq : ZFSet.sep (fun s => Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s)) (finSeqs A) =
      ZFSet.sep (fun s => s ∈ finSeqs A ∧
        P (envCons s (envOfList [A, finSeqs A, ZFSet.omega.{u}]))) (lStage (ordAddNat γ 4)) := by
    ext s; simp only [ZFSet.mem_sep]
    constructor
    · rintro ⟨hs, hR⟩
      exact ⟨isTransitive_lStage _ _ hF hs, hs, (hIff A s hs).mpr hR⟩
    · rintro ⟨_, hs, hPs⟩
      exact ⟨hs, (hIff A s hs).mp hPs⟩
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hQ [A, finSeqs A, ZFSet.omega]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 4)) hA
        · exact hF
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 4)))
            omega_mem_lStage_omega_succ)

/-- Local satisfaction relation over a subformula-closed finite set `U` of formula codes. -/
private def IsLocalSatRel (w A F U W : ZFSet.{u}) : Prop :=
  (∀ p ∈ W, ∃ c ∈ U, ∃ s ∈ F, p = ZFSet.pair c s) ∧
  (∀ s ∈ F, ∀ n ∈ w, ZFSet.IsFunc n A s →
    (∀ c ∈ U, ∀ i ∈ w, ∀ j ∈ w,
      (c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) →
        (ZFSet.pair c s ∈ W ↔
          ∃ v₁ ∈ insert ∅ A, ∃ v₂ ∈ insert ∅ A,
            IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ ∈ v₂)) ∧
      (c = ZFSet.pair (zfNat 1) (ZFSet.pair i j) →
        (ZFSet.pair c s ∈ W ↔
          ∃ v₁ ∈ insert ∅ A, ∃ v₂ ∈ insert ∅ A,
            IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ = v₂))) ∧
    (∀ c ∈ U, ∀ φ ∈ U,
      (c = ZFSet.pair (zfNat 2) φ → (ZFSet.pair c s ∈ W ↔ ZFSet.pair φ s ∉ W)) ∧
      (c = ZFSet.pair (zfNat 4) φ →
        (ZFSet.pair c s ∈ W ↔
          ∃ x ∈ A, ∃ s' ∈ F, IsConsFinSeq w A x s s' ∧ ZFSet.pair φ s' ∈ W))) ∧
    (∀ c ∈ U, ∀ φ ∈ U, ∀ ψ ∈ U,
      c = ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) →
        (ZFSet.pair c s ∈ W ↔ ZFSet.pair φ s ∈ W ∧ ZFSet.pair ψ s ∈ W)))

private theorem pureDelta0_isLocalSatRel (w A F U W : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsLocalSatRel (ρ w) (ρ A) (ρ F) (ρ U) (ρ W)) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ W, ∃ c ∈ ρ U, ∃ s ∈ ρ F, p = ZFSet.pair c s) :=
    PureDelta0.ball W (PureDelta0.bex (U + 1) (PureDelta0.bex (F + 2) (PureDelta0.isPair 1 0 2)))
  -- Under `s ∈ F` (+1), `n ∈ w` (+2), `c ∈ U` (+3), `i ∈ w` (+4), `j ∈ w` (+5):
  -- `j=0, i=1, c=2, n=3, s=4`, outer `k` at `k + 5`.
  have hMemRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 ∈ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ∃ v₁ ∈ ρ (A + 5), ∃ v₂ ∈ ρ (A + 5),
        ZFSet.pair (ρ 1) v₁ ∈ ρ 4 ∧ ZFSet.pair (ρ 0) v₂ ∈ ρ 4 ∧ v₁ ∈ v₂) ∨
      (ρ 1 ∉ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ∃ v₂ ∈ ρ (A + 5),
        ZFSet.pair (ρ 0) v₂ ∈ ρ 4 ∧ ∃ z ∈ v₂, z = ∅)) :=
    ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 3).and
      (PureDelta0.bex (A + 5) (PureDelta0.bex (A + 6)
        ((PureDelta0.pair_mem 3 1 6).and ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.mem 1 0))))))).or
    (((PureDelta0.mem 1 3).not).and ((PureDelta0.mem 0 3).and
      (PureDelta0.bex (A + 5) ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.bex 0 (PureDelta0.isEmpty 0))))))
  have hEqRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 ∈ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ∃ v₁ ∈ ρ (A + 5), ∃ v₂ ∈ ρ (A + 5),
        ZFSet.pair (ρ 1) v₁ ∈ ρ 4 ∧ ZFSet.pair (ρ 0) v₂ ∈ ρ 4 ∧ v₁ = v₂) ∨
      (ρ 1 ∈ ρ 3 ∧ ρ 0 ∉ ρ 3 ∧ ∃ v₁ ∈ ρ (A + 5), ZFSet.pair (ρ 1) v₁ ∈ ρ 4 ∧ v₁ = ∅) ∨
      (ρ 1 ∉ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ∃ v₂ ∈ ρ (A + 5), ZFSet.pair (ρ 0) v₂ ∈ ρ 4 ∧ v₂ = ∅) ∨
      (ρ 1 ∉ ρ 3 ∧ ρ 0 ∉ ρ 3)) :=
    ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 3).and
      (PureDelta0.bex (A + 5) (PureDelta0.bex (A + 6)
        ((PureDelta0.pair_mem 3 1 6).and ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.eq 1 0))))))).or
    (((PureDelta0.mem 1 3).and (((PureDelta0.mem 0 3).not).and
      (PureDelta0.bex (A + 5) ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.isEmpty 0))))).or
     ((((PureDelta0.mem 1 3).not).and ((PureDelta0.mem 0 3).and
      (PureDelta0.bex (A + 5) ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.isEmpty 0))))).or
      (((PureDelta0.mem 1 3).not).and ((PureDelta0.mem 0 3).not))))
  have hAtoms := PureDelta0.ball (U + 2) (PureDelta0.ball (w + 3) (PureDelta0.ball (w + 4)
    (((PureDelta0.isTaggedPair 0 1 0 2).imp
        ((PureDelta0.pair_mem 2 4 (W + 5)).iff hMemRaw)).and
     ((PureDelta0.isTaggedPair 1 1 0 2).imp
        ((PureDelta0.pair_mem 2 4 (W + 5)).iff hEqRaw)))))
  -- Under `s ∈ F` (+1), `n ∈ w` (+2), `c ∈ U` (+3), `φ ∈ U` (+4): `φ=0, c=1, n=2, s=3`
  have hUnary := PureDelta0.ball (U + 2) (PureDelta0.ball (U + 3)
    (((PureDelta0.isTagged 2 0 1).imp
        ((PureDelta0.pair_mem 1 3 (W + 4)).iff (PureDelta0.pair_mem 0 3 (W + 4)).not)).and
     ((PureDelta0.isTagged 4 0 1).imp
        ((PureDelta0.pair_mem 1 3 (W + 4)).iff
          (PureDelta0.bex (A + 4) (PureDelta0.bex (F + 5)
            ((pureDelta0_isConsFinSeq (w + 6) (A + 6) 1 5 0).and
              (PureDelta0.pair_mem 2 0 (W + 6)))))))))
  -- Under `s ∈ F` (+1), `n ∈ w` (+2), `c ∈ U` (+3), `φ ∈ U` (+4), `ψ ∈ U` (+5):
  -- `ψ=0, φ=1, c=2, n=3, s=4`
  have hAnd := PureDelta0.ball (U + 2) (PureDelta0.ball (U + 3) (PureDelta0.ball (U + 4)
    ((PureDelta0.isTaggedPair 3 1 0 2).imp
      ((PureDelta0.pair_mem 2 4 (W + 5)).iff
        ((PureDelta0.pair_mem 1 4 (W + 5)).and (PureDelta0.pair_mem 0 4 (W + 5)))))))
  have hBody := PureDelta0.ball F (PureDelta0.ball (w + 1)
    ((PureDelta0.isFunc 0 (A + 2) 1).imp (hAtoms.and (hUnary.and hAnd))))
  refine (hSub.and hBody).of_iff fun ρ => and_congr_right fun _ =>
    forall_congr' fun s => imp_congr_right fun _ =>
    forall_congr' fun n => imp_congr_right fun _ =>
    imp_congr_right fun hsF => and_congr_left fun _ =>
    forall_congr' fun c => imp_congr_right fun _ =>
    forall_congr' fun i => imp_congr_right fun _ =>
    forall_congr' fun j => imp_congr_right fun _ => ?_
  have hMemIff :
      ((i ∈ n ∧ j ∈ n ∧ ∃ v₁ ∈ ρ A, ∃ v₂ ∈ ρ A,
          ZFSet.pair i v₁ ∈ s ∧ ZFSet.pair j v₂ ∈ s ∧ v₁ ∈ v₂) ∨
        (i ∉ n ∧ j ∈ n ∧ ∃ v₂ ∈ ρ A, ZFSet.pair j v₂ ∈ s ∧ ∃ z ∈ v₂, z = ∅)) ↔
      (∃ v₁ ∈ insert (∅ : ZFSet.{u}) (ρ A), ∃ v₂ ∈ insert (∅ : ZFSet.{u}) (ρ A),
        IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ ∈ v₂) := by
    constructor
    · rintro (⟨hi, hj, v₁, hv₁, v₂, hv₂, h1, h2, h12⟩ | ⟨hi, hj, v₂, hv₂, h2, z, hzv₂, rfl⟩)
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁, v₂, ZFSet.mem_insert_of_mem _ hv₂,
          Or.inl ⟨hi, h1⟩, Or.inl ⟨hj, h2⟩, h12⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, v₂, ZFSet.mem_insert_of_mem _ hv₂,
          Or.inr ⟨hi, rfl⟩, Or.inl ⟨hj, h2⟩, hzv₂⟩
    · rintro ⟨v₁, hv₁, v₂, hv₂, (⟨hi, h1⟩ | ⟨hi, rfl⟩), (⟨hj, h2⟩ | ⟨hj, rfl⟩), h12⟩
      · exact Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2,
          v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h1, h2, h12⟩
      · exact (ZFSet.notMem_empty _ h12).elim
      · exact Or.inr ⟨hi, hj, v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h2, ∅, h12, rfl⟩
      · exact (ZFSet.notMem_empty _ h12).elim
  have hEqIff :
      ((i ∈ n ∧ j ∈ n ∧ ∃ v₁ ∈ ρ A, ∃ v₂ ∈ ρ A,
          ZFSet.pair i v₁ ∈ s ∧ ZFSet.pair j v₂ ∈ s ∧ v₁ = v₂) ∨
        (i ∈ n ∧ j ∉ n ∧ ∃ v₁ ∈ ρ A, ZFSet.pair i v₁ ∈ s ∧ v₁ = ∅) ∨
        (i ∉ n ∧ j ∈ n ∧ ∃ v₂ ∈ ρ A, ZFSet.pair j v₂ ∈ s ∧ v₂ = ∅) ∨
        (i ∉ n ∧ j ∉ n)) ↔
      (∃ v₁ ∈ insert (∅ : ZFSet.{u}) (ρ A), ∃ v₂ ∈ insert (∅ : ZFSet.{u}) (ρ A),
        IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ = v₂) := by
    constructor
    · rintro (⟨hi, hj, v₁, hv₁, v₂, hv₂, h1, h2, h12⟩ |
        ⟨hi, hj, v₁, hv₁, h1, h10⟩ | ⟨hi, hj, v₂, hv₂, h2, h20⟩ | ⟨hi, hj⟩)
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁, v₂, ZFSet.mem_insert_of_mem _ hv₂,
          Or.inl ⟨hi, h1⟩, Or.inl ⟨hj, h2⟩, h12⟩
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁, ∅, ZFSet.mem_insert _ _,
          Or.inl ⟨hi, h1⟩, Or.inr ⟨hj, rfl⟩, h10⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, v₂, ZFSet.mem_insert_of_mem _ hv₂,
          Or.inr ⟨hi, rfl⟩, Or.inl ⟨hj, h2⟩, h20.symm⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, ∅, ZFSet.mem_insert _ _,
          Or.inr ⟨hi, rfl⟩, Or.inr ⟨hj, rfl⟩, rfl⟩
    · rintro ⟨v₁, hv₁, v₂, hv₂, (⟨hi, h1⟩ | ⟨hi, rfl⟩), (⟨hj, h2⟩ | ⟨hj, rfl⟩), h12⟩
      · exact Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2,
          v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h1, h2, h12⟩
      · exact Or.inr (Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2, h1, h12⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨hi, hj, v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2,
          h2, h12.symm⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨hi, hj⟩))
  exact and_congr (imp_congr_right fun _ => iff_congr Iff.rfl hMemIff)
    (imp_congr_right fun _ => iff_congr Iff.rfl hEqIff)

/-- A finite list of pairs `(c_r, S_r)` in `lStage β` produces `⋃_r ({c_r} × S_r)` in
`lStage (Order.succ β)` provided every pair `⟨c_r, s⟩` with `s ∈ S_r` lies in `lStage β`. -/
private theorem finite_tagged_union_mem_lStage_succ {β : Ordinal.{u}}
    (L : List (ZFSet.{u} × ZFSet.{u}))
    (hL : ∀ p ∈ L, p.1 ∈ lStage β ∧ p.2 ∈ lStage β) :
    ZFSet.sep (fun q => ∃ c s, q = ZFSet.pair c s ∧ ∃ p ∈ L, c = p.1 ∧ s ∈ p.2) (lStage β) ∈
      lStage (Order.succ β) := by
  have hPred : ∀ k : ℕ, PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c s, ρ 0 = ZFSet.pair c s ∧ ∃ j < k, c = ρ (2 * j + 1) ∧ s ∈ ρ (2 * j + 2)) := by
    intro k
    have hInner : ∀ m : ℕ, PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j < m, ρ 1 = ρ (2 * j + 3) ∧ ρ 0 ∈ ρ (2 * j + 4)) := by
      intro m; induction m with
      | zero =>
        exact (PureDelta0.eq 0 0).not.of_iff fun _ => by simp only [not_true_eq_false, not_lt_zero,
            false_and, exists_const]
      | succ m ih =>
        exact (((PureDelta0.eq 1 (2 * m + 3)).and (PureDelta0.mem 0 (2 * m + 4))).or ih).of_iff
          fun ρ => by
            constructor
            · rintro (⟨h1, h2⟩ | ⟨j, hj, h1, h2⟩)
              · exact ⟨m, Nat.lt_succ_self m, h1, h2⟩
              · exact ⟨j, Nat.lt_succ_of_lt hj, h1, h2⟩
            · rintro ⟨j, hj, h1, h2⟩
              rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
              · exact Or.inr ⟨j, hlt, h1, h2⟩
              · exact Or.inl ⟨h1, h2⟩
    exact PureDelta0.bex_pair 0 (hInner k)
  let flat : List ZFSet.{u} := L.flatMap fun p => [p.1, p.2]
  have hFlatLen : flat.length = 2 * L.length := by
    induction L with
    | nil => simp only [List.flatMap_nil, List.length_nil, mul_zero, flat]
    | cons p t ih => simp [flat] at ih ⊢; omega
  have hFlatGet : ∀ (M : List (ZFSet.{u} × ZFSet.{u})) (j : ℕ) (hj : j < M.length),
      (M.flatMap fun p => [p.1, p.2]).getD (2 * j) ∅ = M[j].1 ∧
      (M.flatMap fun p => [p.1, p.2]).getD (2 * j + 1) ∅ = M[j].2 := by
    intro M; induction M with
    | nil => intro j hj; simp only [List.length_nil, not_lt_zero] at hj
    | cons p t ih =>
      intro j hj
      cases j with
      | zero => simp only [List.getD, List.flatMap_cons, List.cons_append, List.nil_append,
          mul_zero, List.length_cons, List.length_flatMap, List.length_nil, zero_add,
          Nat.reduceAdd, List.map_const', List.sum_replicate, Nat.nsmul_eq_mul,
          Order.lt_add_one_iff, zero_le, getElem?_pos, List.getElem_cons_zero, Option.getD_some,
          lt_add_iff_pos_left, List.getElem_cons_succ, and_self]
      | succ j =>
        have hj' : j < t.length := Nat.lt_of_succ_lt_succ hj
        have h1 : 2 * (j + 1) = (2 * j) + 2 := by omega
        have h2 : 2 * (j + 1) + 1 = (2 * j + 1) + 2 := by omega
        simpa only [List.getD, List.flatMap_cons, List.cons_append, List.nil_append, h1,
            List.getElem?_cons_succ, List.getElem_cons_succ] using ih j hj'
  have hFlatMem : ∀ x ∈ flat, x ∈ lStage β := by
    intro x hx
    obtain ⟨p, hp, hxp⟩ := List.mem_flatMap.mp hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hxp
    rcases hxp with rfl | rfl
    · exact (hL p hp).1
    · exact (hL p hp).2
  have hEq : ZFSet.sep
        (fun q => ∃ c s, q = ZFSet.pair c s ∧ ∃ p ∈ L, c = p.1 ∧ s ∈ p.2) (lStage β) =
      ZFSet.sep (fun q => ∃ c s, q = ZFSet.pair c s ∧ ∃ j < L.length,
        c = envCons q (envOfList flat) (2 * j + 1) ∧
        s ∈ envCons q (envOfList flat) (2 * j + 2)) (lStage β) := by
    ext q; simp only [ZFSet.mem_sep]
    apply and_congr_right; intro _
    apply exists_congr; intro c; apply exists_congr; intro s; apply and_congr_right; intro _
    constructor
    · rintro ⟨p, hp, rfl, hs⟩
      obtain ⟨j, hj, rfl⟩ := List.getElem_of_mem hp
      obtain ⟨hg1, hg2⟩ := hFlatGet L j hj
      refine ⟨j, hj, ?_, ?_⟩
      · simp only [envCons_succ, envOfList]; exact hg1.symm
      · simp only [envCons_succ, envOfList]; rw [hg2]; exact hs
    · rintro ⟨j, hj, hc, hs⟩
      obtain ⟨hg1, hg2⟩ := hFlatGet L j hj
      refine ⟨L[j], List.getElem_mem hj, ?_, ?_⟩
      · simp only [envCons_succ, envOfList] at hc; rwa [hg1] at hc
      · simp only [envCons_succ, envOfList] at hs; rwa [hg2] at hs
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 (hPred L.length) flat hFlatMem

/-- Any `W` satisfying `IsLocalSatRel` on `ran g` agrees with `Realize` on `ran g × finSeqs A`. -/
private theorem isLocalSatRel_agree {A g x W : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x)
    (hW : IsLocalSatRel ZFSet.omega A (finSeqs A) (ran g) W) :
    ∀ ψ : ZFFormula, codeFormula.{u} ψ ∈ ran g →
      ∀ t ∈ finSeqs A,
        (ZFSet.pair (codeFormula.{u} ψ) t ∈ W ↔
          Realize { x : ZFSet.{u} | x ∈ A } ψ (envOfFinSeq t)) := by
  have hSubCl := ran_formationSeq_subformula_closed hg
  intro ψ; induction ψ with
  | mem i j =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    rw [((hW.2 t htF n hnw htFunc).1 _ hψG _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).1 rfl]
    have hFull := (isSatRel_iff (A := A) (S := satRel A)).mpr rfl
    rw [← ((hFull.2 t htF n hnw htFunc).1 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).1]
    exact pair_mem_satRel (φ := .mem i j) htF
  | eq i j =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    rw [((hW.2 t htF n hnw htFunc).1 _ hψG _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).2 rfl]
    have hFull := (isSatRel_iff (A := A) (S := satRel A)).mpr rfl
    rw [← ((hFull.2 t htF n hnw htFunc).1 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).2]
    exact pair_mem_satRel (φ := .eq i j) htF
  | not ψ ih =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    have hSub := hSubCl.1 ψ hψG
    rw [((hW.2 t htF n hnw htFunc).2.1 _ hψG _ hSub).1 rfl, ih hSub t htF, realize_not]
  | and ψ₁ ψ₂ ih1 ih2 =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    obtain ⟨h1, h2⟩ := hSubCl.2.2 ψ₁ ψ₂ hψG
    rw [(hW.2 t htF n hnw htFunc).2.2 _ hψG _ h1 _ h2 rfl, ih1 h1 t htF, ih2 h2 t htF,
      realize_and]
  | ex ψ ih =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    have hSub := hSubCl.2.1 ψ hψG
    rw [((hW.2 t htF n hnw htFunc).2.1 _ hψG _ hSub).2 rfl, realize_ex]
    constructor
    · rintro ⟨x, hxA, t', ht'F, hcons, hW'⟩
      have ht'Eq := isConsFinSeq_unique hcons
      rw [ih hSub t' ht'F, ht'Eq, envOfFinSeq_consFinSeq hxA hnw htFunc] at hW'
      exact ⟨x, hxA, hW'⟩
    · rintro ⟨x, hxA, hReal⟩
      refine ⟨x, hxA, consFinSeq x t, consFinSeq_mem_finSeqs hxA htF,
        consFinSeq_isConsFinSeq hxA hnw htFunc, ?_⟩
      rw [ih hSub _ (consFinSeq_mem_finSeqs hxA htF), envOfFinSeq_consFinSeq hxA hnw htFunc]
      exact hReal

/-- If `Ordinal.omega0 ≤ γ` and `A ∈ lStage (Order.succ γ)`, then `satRel A ∈ lStage (γ + 7)`. -/
theorem satRel_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ) {A : ZFSet.{u}}
    (hA : A ∈ lStage (Order.succ γ)) :
    satRel A ∈ lStage (ordAddNat γ 7) := by
  have hF : finSeqs A ∈ lStage (ordAddNat γ 4) := finSeqs_mem_lStage hγ hA
  have hIsRan : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = ran (ρ 1)) :=
    ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
      (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2⟩; ext z; exact ⟨h1 z, h2 z⟩
        · intro heq; rw [heq]; exact ⟨fun _ h => h, fun _ h => h⟩
  have hP : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∃ c s, ρ 0 = ZFSet.pair c s ∧
        ∃ g ∈ ρ 4, ∃ U ∈ ρ 4, ∃ W ∈ T,
          IsFormationSeq (ρ 1) g c ∧ U = ran g ∧
          IsLocalSatRel (ρ 1) (ρ 2) (ρ 3) U W ∧ ρ 0 ∈ W) :=
    PureFormula.bex_pair 0 (PureFormula.bex 6 (PureFormula.bex 7 (PureFormula.ex
      ((pureDelta0_isFormationSeq 6 2 4).and
        ((hIsRan.reindex fun | 0 => 1 | 1 => 2 | n => n).and
          ((pureDelta0_isLocalSatRel 6 7 8 1 0).and (PureDelta0.mem 5 0)))).toPureFormula)))
  have hEq : satRel A =
      ZFSet.sep (fun q => ∃ c s, q = ZFSet.pair c s ∧
        ∃ g ∈ lStage Ordinal.omega0.{u}, ∃ U ∈ lStage Ordinal.omega0.{u},
        ∃ W ∈ lStage (ordAddNat γ 6),
          IsFormationSeq ZFSet.omega g c ∧ U = ran g ∧
          IsLocalSatRel ZFSet.omega A (finSeqs A) U W ∧ q ∈ W) (lStage (ordAddNat γ 6)) := by
    ext q; rw [ZFSet.mem_sep]
    constructor
    · intro hq
      obtain ⟨c, hcC, s, hsF, rfl, φ, rfl, hReal⟩ := ZFSet.mem_pairSep.mp hq
      have hqL : ZFSet.pair (codeFormula.{u} φ) s ∈ lStage (ordAddNat γ 6) := by
        have hc3 : codeFormula.{u} φ ∈ lStage (ordAddNat γ 3) :=
          lStage_mono (le_trans hγ (ordAddNat_le_of_le (by omega : 0 ≤ 3)))
            (codeFormula_mem_lStage_omega φ)
        have hs4 : s ∈ lStage (ordAddNat γ 4) := isTransitive_lStage _ _ hF hsF
        exact pair_mem_lStage_add_two (lStage_mono (Order.le_succ _) hc3) hs4
      obtain ⟨g, _, hg⟩ := exists_formationSeq_in (T := Set.univ)
        (fun _ _ _ _ => trivial) trivial (fun _ _ _ _ => trivial) (fun _ _ => trivial) φ
      have hgL := formationSeq_mem_lStage_omega hg
      have hUL : ran g ∈ lStage Ordinal.omega0.{u} :=
        finite_mem_lStage_omega (ran_formationSeq_finite hg) fun d hd => by
          obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hd)
          exact codeFormula_mem_lStage_omega χ
      obtain ⟨l, hl⟩ := ran_formationSeq_finite hg
      let mkPair : ZFSet.{u} → ZFSet.{u} × ZFSet.{u} := fun d =>
        (d, ZFSet.sep (fun t => ZFSet.pair d t ∈ satRel A) (finSeqs A))
      let L := l.map mkPair
      let W := ZFSet.sep (fun p => ∃ d t, p = ZFSet.pair d t ∧ ∃ r ∈ L, d = r.1 ∧ t ∈ r.2)
        (lStage (ordAddNat γ 5))
      have hWL : W ∈ lStage (ordAddNat γ 6) := by
        refine finite_tagged_union_mem_lStage_succ L fun r hr => ?_
        obtain ⟨d, hdl, rfl⟩ := List.mem_map.mp hr
        obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp
          (ran_formationSeq_subset_codedFormulas hg ((hl d).mpr hdl))
        refine ⟨lStage_mono (le_trans hγ (ordAddNat_le_of_le (by omega : 0 ≤ 5)))
          (codeFormula_mem_lStage_omega χ), ?_⟩
        have hSliceEq : ZFSet.sep (fun t => ZFSet.pair (codeFormula.{u} χ) t ∈ satRel A)
            (finSeqs A) =
            ZFSet.sep (fun t => Realize { x : ZFSet.{u} | x ∈ A } χ (envOfFinSeq t))
              (finSeqs A) := by
          ext t; simp only [ZFSet.mem_sep]
          exact and_congr_right fun ht => pair_mem_satRel ht
        dsimp only [mkPair]
        rw [hSliceEq]
        exact satSlice_mem_lStage hγ hA χ
      have hWMem : ∀ p, p ∈ W ↔ ∃ d ∈ ran g, ∃ t ∈ finSeqs A,
          p = ZFSet.pair d t ∧ ZFSet.pair d t ∈ satRel A := by
        intro p; simp only [W, ZFSet.mem_sep]
        constructor
        · rintro ⟨_, d, t, rfl, r, hr, rfl, ht⟩
          obtain ⟨d', hd'l, rfl⟩ := List.mem_map.mp hr
          dsimp only [mkPair] at ht
          obtain ⟨htF, htSat⟩ := ZFSet.mem_sep.mp ht
          exact ⟨d', (hl d').mpr hd'l, t, htF, rfl, htSat⟩
        · rintro ⟨d, hdG, t, htF, rfl, hSat⟩
          obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hdG)
          have ht3 : t ∈ lStage (ordAddNat γ 3) :=
            (mem_defPowerset.mp (lStage_succ (ordAddNat γ 3) ▸ hF)).1 htF
          have hpair5 : ZFSet.pair (codeFormula.{u} χ) t ∈ lStage (ordAddNat γ 5) :=
            pair_mem_lStage_add_two
              (lStage_mono (le_trans hγ (ordAddNat_le_of_le (by omega : 0 ≤ 3)))
                (codeFormula_mem_lStage_omega χ)) ht3
          exact ⟨hpair5, _, _, rfl, mkPair (codeFormula χ),
            List.mem_map.mpr ⟨codeFormula χ, (hl _).mp hdG, rfl⟩, rfl,
            by dsimp only [mkPair]; exact ZFSet.mem_sep.mpr ⟨htF, hSat⟩⟩
      have hWLocal : IsLocalSatRel ZFSet.omega A (finSeqs A) (ran g) W := by
        have hFull := (isSatRel_iff (A := A) (S := satRel A)).mpr rfl
        have hPairW : ∀ d ∈ ran g, ∀ t ∈ finSeqs A,
            ZFSet.pair d t ∈ W ↔ ZFSet.pair d t ∈ satRel A := fun d hd t ht => by
          rw [hWMem]
          exact ⟨fun ⟨_, _, _, _, hp, hS⟩ => hp ▸ hS, fun hS => ⟨d, hd, t, ht, rfl, hS⟩⟩
        refine ⟨fun p hp => ?_, fun t htF n hnw htFunc => ⟨?_, ?_, ?_⟩⟩
        · obtain ⟨d, hd, t, ht, rfl, _⟩ := (hWMem p).mp hp
          exact ⟨d, hd, t, ht, rfl⟩
        · intro d hd i hi j hj
          constructor
          · rintro rfl
            exact (hPairW _ hd t htF).trans ((hFull.2 t htF n hnw htFunc).1 i hi j hj).1
          · rintro rfl
            exact (hPairW _ hd t htF).trans ((hFull.2 t htF n hnw htFunc).1 i hi j hj).2
        · intro d hd e he
          have heC := ran_formationSeq_subset_codedFormulas hg he
          constructor
          · rintro rfl
            rw [hPairW _ hd t htF, hPairW _ he t htF]
            exact ((hFull.2 t htF n hnw htFunc).2.1 e heC).1
          · rintro rfl
            rw [hPairW _ hd t htF, ((hFull.2 t htF n hnw htFunc).2.1 e heC).2]
            exact exists_congr fun x => and_congr_right fun _ =>
              exists_congr fun t' => and_congr_right fun ht'F =>
                and_congr_right fun _ => (hPairW _ he t' ht'F).symm
        · intro d hd e₁ he₁ e₂ he₂ rfl
          rw [hPairW _ hd t htF, hPairW _ he₁ t htF, hPairW _ he₂ t htF]
          exact (hFull.2 t htF n hnw htFunc).2.2 e₁
            (ran_formationSeq_subset_codedFormulas hg he₁) e₂
            (ran_formationSeq_subset_codedFormulas hg he₂)
      have hφRan : codeFormula.{u} φ ∈ ran g :=
        mem_ran.mpr ⟨hg.choose, hg.choose_spec.2.2.1⟩
      exact ⟨hqL, codeFormula φ, s, rfl, g, hgL, ran g, hUL, W, hWL, hg, rfl, hWLocal,
        (hWMem _).mpr ⟨_, hφRan, s, hsF, rfl, hq⟩⟩
    · rintro ⟨_, c, s, rfl, g, _, U, _, W, _, hg, rfl, hW, hmem⟩
      obtain ⟨c', hc'G, s', hs'F, hp⟩ := hW.1 _ hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hc'G)
      exact (pair_mem_satRel hs'F).mpr ((isLocalSatRel_agree hg hW φ hc'G s hs'F).mp hmem)
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureFormula hP [ZFSet.omega, A, finSeqs A, lStage Ordinal.omega0]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 6)))
            omega_mem_lStage_omega_succ
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 6)) hA
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 6)) hF
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 6)))
            (lStage_mem_lStage_succ Ordinal.omega0))

/-- If `Ordinal.omega0 ≤ γ` and `A ∈ lStage (Order.succ γ)`, then
`defPowerset A ∈ lStage (γ + 9)`. -/
theorem defPowerset_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ) {A : ZFSet.{u}}
    (hA : A ∈ lStage (Order.succ γ)) :
    defPowerset A ∈ lStage (ordAddNat γ 9) := by
  have hF : finSeqs A ∈ lStage (ordAddNat γ 4) := finSeqs_mem_lStage hγ hA
  have hS : satRel A ∈ lStage (ordAddNat γ 7) := satRel_mem_lStage hγ hA
  have hSub8 : defPowerset A ⊆ lStage (ordAddNat γ 8) := by
    intro X hX
    obtain ⟨hXA, φ, s, hsF, hspec⟩ := mem_defPowerset.mp hX
    have hXsub7 : X ⊆ lStage (ordAddNat γ 7) := fun z hz =>
      isTransitive_lStage _ _ (lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 7)) hA) (hXA hz)
    have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ∈ ρ 1 ∧ ∃ s' ∈ ρ 2, IsConsFinSeq (ρ 4) (ρ 1) (ρ 0) (ρ 6) s' ∧
          ZFSet.pair (ρ 5) s' ∈ ρ 3) :=
      (PureDelta0.mem 0 1).and (PureDelta0.bex 2
        ((pureDelta0_isConsFinSeq 5 2 1 7 0).and (PureDelta0.pair_mem 6 0 4)))
    have hXeq : X = ZFSet.sep (fun z => z ∈ A ∧
        ∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A z s s' ∧
          ZFSet.pair (codeFormula.{u} φ) s' ∈ satRel A) (lStage (ordAddNat γ 7)) := by
      ext z; rw [ZFSet.mem_sep]
      obtain ⟨n, hnw, hsFunc⟩ := mem_finSeqs.mp hsF
      constructor
      · intro hzX
        have hzA := hXA hzX
        refine ⟨hXsub7 hzX, hzA, consFinSeq z s, consFinSeq_mem_finSeqs hzA hsF,
          consFinSeq_isConsFinSeq hzA hnw hsFunc,
          (pair_mem_satRel (consFinSeq_mem_finSeqs hzA hsF)).mpr ?_⟩
        rw [envOfFinSeq_consFinSeq hzA hnw hsFunc]
        exact (hspec z hzA).mp hzX
      · rintro ⟨_, hzA, s', hs'F, hcons, hsat⟩
        have hs'Eq := isConsFinSeq_unique hcons
        have hReal := (pair_mem_satRel hs'F).mp hsat
        rw [hs'Eq, envOfFinSeq_consFinSeq hzA hnw hsFunc] at hReal
        exact (hspec z hzA).mpr hReal
    rw [hXeq]
    exact sep_mem_lStage_succ_of_pureDelta0 hP
      [A, finSeqs A, satRel A, ZFSet.omega, codeFormula φ, s]
      (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
          rcases hp with rfl | rfl | rfl | rfl | rfl | rfl
          · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 7)) hA
          · exact lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 7)) hF
          · exact hS
          · exact lStage_mono
              (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 7)))
              omega_mem_lStage_omega_succ
          · exact lStage_mono (le_trans hγ (ordAddNat_le_of_le (by omega : 0 ≤ 7)))
              (codeFormula_mem_lStage_omega φ)
          · exact isTransitive_lStage _ _
              (lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 7)) hF) hsF)
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 4, ∃ s ∈ ρ 2, DefinesIn (ρ 5) (ρ 1) (ρ 2) (ρ 3) (ρ 0) c s) :=
    PureDelta0.bex 4 (PureDelta0.bex 3 (pureDelta0_definesIn 7 3 4 5 2 1 0))
  have hEq : defPowerset A =
      ZFSet.sep (fun X => ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
        DefinesIn ZFSet.omega A (finSeqs A) (satRel A) X c s) (lStage (ordAddNat γ 8)) := by
    have hFull := (isDefPowerset_iff (A := A) (D := defPowerset A)).mpr rfl
    ext X; rw [ZFSet.mem_sep]
    constructor
    · intro hX
      exact ⟨hSub8 hX, hFull.1 X hX⟩
    · rintro ⟨_, c, hc, s, hs, hdef⟩
      obtain ⟨Y, hYD, hYdef⟩ := hFull.2 c hc s hs
      have hXY : X = Y := by
        ext z
        by_cases hzA : z ∈ A
        · rw [hdef.2 z hzA, hYdef.2 z hzA]
        · exact ⟨fun h => (hzA (hdef.1 h)).elim, fun h => (hzA (hYdef.1 h)).elim⟩
      exact hXY ▸ hYD
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP
    [A, finSeqs A, satRel A, codedFormulas, ZFSet.omega]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl | rfl
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 8)) hA
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 8)) hF
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 7 ≤ 8)) hS
        · exact lStage_mono
            (le_trans (Order.succ_le_succ (Order.succ_le_succ hγ))
              (ordAddNat_le_of_le (by omega : 2 ≤ 8)))
            codedFormulas_mem_lStage
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 8)))
            omega_mem_lStage_omega_succ)

/-- General stage bound for `defPowersetOrder A R`: if `Ordinal.omega0 ≤ γ`,
`A ∈ lStage (Order.succ γ)`, `defPowerset A ∈ lStage δ`, `R ∈ lStage δ`, and `ordAddNat γ 7 ≤ δ`
with `∀ X ∈ defPowerset A, ∀ Y ∈ defPowerset A, ZFSet.pair X Y ∈ lStage δ`, then
`defPowersetOrder A R ∈ lStage (Order.succ δ)`. -/
theorem defPowersetOrder_mem_lStage_succ {γ δ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ)
    (hγδ : ordAddNat γ 7 ≤ δ) {A R : ZFSet.{u}}
    (hA : A ∈ lStage (Order.succ γ)) (hD : defPowerset A ∈ lStage δ) (hR : R ∈ lStage δ)
    (hPairs : ∀ X ∈ defPowerset A, ∀ Y ∈ defPowerset A, ZFSet.pair X Y ∈ lStage δ) :
    defPowersetOrder A R ∈ lStage (Order.succ δ) := by
  have hF : finSeqs A ∈ lStage (ordAddNat γ 4) := finSeqs_mem_lStage hγ hA
  have hS : satRel A ∈ lStage (ordAddNat γ 7) := satRel_mem_lStage hγ hA
  -- Outer params: `0=p, 1=A, 2=F, 3=S, 4=C, 5=w, 6=O, 7=D, 8=R`.
  -- Inside `bex_pair 0`: `0=Y, 1=X, 2=p, 3=A, 4=F, 5=S, 6=C, 7=w, 8=O, 9=D, 10=R`.
  have hOld : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ∈ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 10) :=
    (PureDelta0.mem 1 3).and ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 10))
  have hCross : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 1 ∈ ρ 3 ∧ ρ 0 ∉ ρ 3) :=
    (PureDelta0.mem 1 3).and (PureDelta0.mem 0 3).not
  have hNew : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ∉ ρ 3 ∧ ρ 0 ∉ ρ 3 ∧
        ∃ c₁ ∈ ρ 6, ∃ s₁ ∈ ρ 4, ∃ c₂ ∈ ρ 6, ∃ s₂ ∈ ρ 4,
          IsLeastDef (ρ 7) (ρ 3) (ρ 4) (ρ 6) (ρ 5) (ρ 8) (ρ 10) (ρ 1) c₁ s₁ ∧
          IsLeastDef (ρ 7) (ρ 3) (ρ 4) (ρ 6) (ρ 5) (ρ 8) (ρ 10) (ρ 0) c₂ s₂ ∧
          CodePairLt (ρ 7) (ρ 3) (ρ 8) (ρ 10) c₁ s₁ c₂ s₂) :=
    (PureDelta0.mem 1 3).not.and ((PureDelta0.mem 0 3).not.and
      (PureDelta0.bex 6 (PureDelta0.bex 5 (PureDelta0.bex 8 (PureDelta0.bex 7
        ((pureDelta0_isLeastDef 11 7 8 10 9 12 14 5 3 2).and
          ((pureDelta0_isLeastDef 11 7 8 10 9 12 14 4 1 0).and
            (pureDelta0_codePairLt 11 7 12 14 3 2 1 0))))))))
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ X Y, ρ 0 = ZFSet.pair X Y ∧ X ∈ ρ 7 ∧ Y ∈ ρ 7 ∧
        ((X ∈ ρ 1 ∧ Y ∈ ρ 1 ∧ ZFSet.pair X Y ∈ ρ 8) ∨
         (X ∈ ρ 1 ∧ Y ∉ ρ 1) ∨
         (X ∉ ρ 1 ∧ Y ∉ ρ 1 ∧
          ∃ c₁ ∈ ρ 4, ∃ s₁ ∈ ρ 2, ∃ c₂ ∈ ρ 4, ∃ s₂ ∈ ρ 2,
            IsLeastDef (ρ 5) (ρ 1) (ρ 2) (ρ 4) (ρ 3) (ρ 6) (ρ 8) X c₁ s₁ ∧
            IsLeastDef (ρ 5) (ρ 1) (ρ 2) (ρ 4) (ρ 3) (ρ 6) (ρ 8) Y c₂ s₂ ∧
            CodePairLt (ρ 5) (ρ 1) (ρ 6) (ρ 8) c₁ s₁ c₂ s₂))) :=
    PureDelta0.bex_pair 0
      ((PureDelta0.mem 1 9).and ((PureDelta0.mem 0 9).and (hOld.or (hCross.or hNew))))
  have hEq : defPowersetOrder A R =
      ZFSet.sep (fun p => ∃ X Y, p = ZFSet.pair X Y ∧ X ∈ defPowerset A ∧ Y ∈ defPowerset A ∧
        ((X ∈ A ∧ Y ∈ A ∧ ZFSet.pair X Y ∈ R) ∨
         (X ∈ A ∧ Y ∉ A) ∨
         (X ∉ A ∧ Y ∉ A ∧
          ∃ c₁ ∈ codedFormulas.{u}, ∃ s₁ ∈ finSeqs A,
          ∃ c₂ ∈ codedFormulas.{u}, ∃ s₂ ∈ finSeqs A,
            IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R X c₁ s₁ ∧
            IsLeastDef ZFSet.omega A (finSeqs A) codedFormulas (satRel A) formOrder R Y c₂ s₂ ∧
            CodePairLt ZFSet.omega A formOrder R c₁ s₁ c₂ s₂))) (lStage δ) := by
    have hFull := (isDefPowersetOrder_iff (A := A) (R := R) (R' := defPowersetOrder A R)).mpr rfl
    ext p; rw [ZFSet.mem_sep]
    constructor
    · intro hp
      obtain ⟨X, hX, Y, hY, rfl⟩ := hFull.1 p hp
      exact ⟨hPairs X hX Y hY, X, Y, rfl, hX, hY, (hFull.2 X hX Y hY).mp hp⟩
    · rintro ⟨_, X, Y, rfl, hX, hY, h⟩
      exact (hFull.2 X hX Y hY).mpr h
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP
    [A, finSeqs A, satRel A, codedFormulas, ZFSet.omega, formOrder, defPowerset A, R]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact lStage_mono (le_trans (ordAddNat_le_of_le (by omega : 1 ≤ 7)) hγδ) hA
        · exact lStage_mono (le_trans (ordAddNat_le_of_le (by omega : 4 ≤ 7)) hγδ) hF
        · exact lStage_mono hγδ hS
        · exact lStage_mono
            (le_trans (le_trans (Order.succ_le_succ (Order.succ_le_succ hγ))
              (ordAddNat_le_of_le (by omega : 2 ≤ 7))) hγδ)
            codedFormulas_mem_lStage
        · exact lStage_mono
            (le_trans (le_trans (Order.succ_le_succ hγ)
              (ordAddNat_le_of_le (by omega : 1 ≤ 7))) hγδ)
            omega_mem_lStage_omega_succ
        · exact lStage_mono
            (le_trans (le_trans (Order.succ_le_succ (Order.succ_le_succ (Order.succ_le_succ hγ)))
              (ordAddNat_le_of_le (by omega : 3 ≤ 7))) hγδ)
            formOrder_mem_lStage
        · exact hD
        · exact hR)

/-- Corollary for arbitrary `A, R ∈ lStage (Order.succ γ)`:
`defPowersetOrder A R ∈ lStage (γ + 11)`. -/
theorem defPowersetOrder_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ)
    {A R : ZFSet.{u}} (hA : A ∈ lStage (Order.succ γ)) (hR : R ∈ lStage (Order.succ γ)) :
    defPowersetOrder A R ∈ lStage (ordAddNat γ 11) :=
  defPowersetOrder_mem_lStage_succ hγ (ordAddNat_le_of_le (by omega : 7 ≤ 10)) hA
    (lStage_mono (Order.le_succ _) (defPowerset_mem_lStage hγ hA))
    (lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 10)) hR)
    fun X hX Y hY => pair_mem_lStage_add_two
      ((mem_defPowerset.mp (lStage_succ (ordAddNat γ 8) ▸ defPowerset_mem_lStage hγ hA)).1 hX)
      ((mem_defPowerset.mp (lStage_succ (ordAddNat γ 8) ▸ defPowerset_mem_lStage hγ hA)).1 hY)

/-! ### Uniqueness and Stage Membership of `lOrderSeq` -/

/-- Any set `L` satisfying `IsLOrderSeq T ZFSet.omega codedFormulas formOrder α.toZFSet L`
(for ANY class `T`) must equal `lOrderSeq α`. -/
theorem isLOrderSeq_eq {T : Set ZFSet.{u}} {α : Ordinal.{u}} {L : ZFSet.{u}}
    (hL : IsLOrderSeq T ZFSet.omega codedFormulas formOrder α.toZFSet L) :
    L = lOrderSeq α := by
  obtain ⟨_, hFunc, hPairVal, hBase, hSucc, hLim⟩ := hL
  have hAt : ∀ β ≤ α, ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) ∈ L := by
    intro β
    refine WellFounded.induction
      (C := fun β : Ordinal.{u} => β ≤ α →
        ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) ∈ L)
      (wellFounded_lt (α := Ordinal.{u})) β fun β ih hβα => ?_
    have hβMem : β.toZFSet ∈ insert α.toZFSet α.toZFSet := by
      rcases lt_or_eq_of_le hβα with hlt | rfl
      · exact ZFSet.mem_insert_of_mem _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
      · exact ZFSet.mem_insert _ _
    obtain ⟨P, hP, _⟩ := hFunc.2 β.toZFSet hβMem
    obtain ⟨β', X, Y, hp⟩ := hPairVal _ hP
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    by_cases h0 : β = 0
    · subst h0
      have h0eq : (0 : Ordinal.{u}).toZFSet = ∅ := by simp only [Ordinal.toZFSet_zero]
      rw [h0eq, lStage_zero, lOrder_zero]
      exact hBase
    · by_cases hS : ∃ γ, β = Order.succ γ
      · obtain ⟨γ, rfl⟩ := hS
        have hγlt : γ < Order.succ γ := Order.lt_succ γ
        have hγle : γ ≤ α := le_trans (Order.le_succ γ) hβα
        have hγMemα : γ.toZFSet ∈ α.toZFSet :=
          Ordinal.toZFSet_mem_toZFSet_iff.mpr (lt_of_lt_of_le hγlt hβα)
        have hPrev := ih γ hγlt hγle
        obtain ⟨F, _, S, _, hFin, hSat, hDef, hDefO⟩ :=
          hSucc _ hγMemα _ _ hPrev X Y (toZFSet_succ γ ▸ hP)
        have hFeq : F = finSeqs (lStage γ) := isFinSeqs_iff.mp hFin
        subst hFeq
        have hSeq : S = satRel (lStage γ) := isSatRel_iff.mp hSat
        subst hSeq
        have hXeq : X = defPowerset (lStage γ) := isDefPowerset_iff.mp hDef
        subst hXeq
        have hYeq : Y = defPowersetOrder (lStage γ) (lOrder γ) := isDefPowersetOrder_iff.mp hDefO
        subst hYeq
        rwa [lStage_succ, lOrder_succ]
      · have hns : ∀ γ, β ≠ Order.succ γ := fun γ h => hS ⟨γ, h⟩
        have hLimOrd : IsLimitOrdinal β.toZFSet := by
          refine ⟨ZFSet.isOrdinal_toZFSet β, fun h => h0 (by
              have := congrArg ZFSet.rank h; rwa [toZFSet_rank_self, ZFSet.rank_empty] at this),
            fun δ hδ => ?_⟩
          have hOrd := (ZFSet.isOrdinal_toZFSet β).mem hδ
          have hlt : δ.rank < β := (toZFSet_rank_self β) ▸ ZFSet.rank_lt_of_mem hδ
          have hSuccLt : Order.succ δ.rank < β := by
            rcases lt_or_eq_of_le (Order.succ_le_of_lt hlt) with hlt' | heq
            · exact hlt'
            · exact (hns _ heq.symm).elim
          rw [← hOrd.toZFSet_rank_eq, ← toZFSet_succ]
          exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hSuccLt
        obtain ⟨hX1, hX2, hY1, hY2⟩ := hLim _ hβMem hLimOrd X Y hP
        have hXeq : X = lStage β := by
          ext z; rw [mem_lStage_limit h0 hns]
          constructor
          · intro hz
            obtain ⟨δ, hδ, X', Y', hXY', hzX'⟩ := hX1 z hz
            have hOrd := (ZFSet.isOrdinal_toZFSet β).mem hδ
            have hlt : δ.rank < β := (toZFSet_rank_self β) ▸ ZFSet.rank_lt_of_mem hδ
            have hIH := ih δ.rank hlt (le_trans (le_of_lt hlt) hβα)
            rw [hOrd.toZFSet_rank_eq] at hIH
            have hEqP := (isFunction_of_isFunc hFunc).2 _ _ _ hXY' hIH
            obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEqP
            exact ⟨δ.rank, hlt, hzX'⟩
          · rintro ⟨γ, hγβ, hz⟩
            exact hX2 γ.toZFSet (Ordinal.toZFSet_mem_toZFSet_iff.mpr hγβ) _ _
              (ih γ hγβ (le_trans (le_of_lt hγβ) hβα)) hz
        have hYeq : Y = lOrder β := by
          ext z; rw [mem_lOrder_limit h0 hns]
          constructor
          · intro hz
            obtain ⟨δ, hδ, X', Y', hXY', hzY'⟩ := hY1 z hz
            have hOrd := (ZFSet.isOrdinal_toZFSet β).mem hδ
            have hlt : δ.rank < β := (toZFSet_rank_self β) ▸ ZFSet.rank_lt_of_mem hδ
            have hIH := ih δ.rank hlt (le_trans (le_of_lt hlt) hβα)
            rw [hOrd.toZFSet_rank_eq] at hIH
            have hEqP := (isFunction_of_isFunc hFunc).2 _ _ _ hXY' hIH
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEqP
            exact ⟨δ.rank, hlt, hzY'⟩
          · rintro ⟨γ, hγβ, hz⟩
            exact hY2 γ.toZFSet (Ordinal.toZFSet_mem_toZFSet_iff.mpr hγβ) _ _
              (ih γ hγβ (le_trans (le_of_lt hγβ) hβα)) hz
        rwa [← hXeq, ← hYeq]
  ext p
  rw [mem_lOrderSeq]
  constructor
  · intro hp
    obtain ⟨δ, hδ, P, _, rfl⟩ := ZFSet.mem_prod.mp (hFunc.1 hp)
    have hδle : δ.rank ≤ α := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδα
      · rw [toZFSet_rank_self]
      · exact le_of_lt ((toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hδα)
    have hOrd : ZFSet.IsOrdinal δ := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδα
      · exact ZFSet.isOrdinal_toZFSet α
      · exact (ZFSet.isOrdinal_toZFSet α).mem hδα
    have hIH := hAt δ.rank hδle
    rw [hOrd.toZFSet_rank_eq] at hIH
    have hPeq := (isFunction_of_isFunc hFunc).2 _ _ _ hp hIH
    exact ⟨δ.rank, hδle, by rw [hPeq, hOrd.toZFSet_rank_eq]⟩
  · rintro ⟨β, hβα, rfl⟩
    exact hAt β hβα

/-- `lOrderSeq α` satisfies `IsLOrderSeq T ZFSet.omega codedFormulas formOrder α.toZFSet`
whenever `T` contains `finSeqs (lStage β)` and `satRel (lStage β)` for all `β < α`. -/
theorem isLOrderSeq_lOrderSeq {T : Set ZFSet.{u}} {α : Ordinal.{u}}
    (hClosed : ∀ β < α, finSeqs (lStage β) ∈ T ∧ satRel (lStage β) ∈ T) :
    IsLOrderSeq T ZFSet.omega codedFormulas formOrder α.toZFSet (lOrderSeq α) := by
  have hIns : ∀ z, z ∈ insert α.toZFSet α.toZFSet ↔ ∃ β ≤ α, z = β.toZFSet := fun z => by
    rw [ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | hz)
      · exact ⟨α, le_rfl, rfl⟩
      · have hOrd := (ZFSet.isOrdinal_toZFSet α).mem hz
        exact ⟨z.rank, le_of_lt ((toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hz),
          hOrd.toZFSet_rank_eq.symm⟩
    · rintro ⟨β, hβα, rfl⟩
      rcases lt_or_eq_of_le hβα with hlt | rfl
      · exact Or.inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
      · exact Or.inl rfl
  refine ⟨ZFSet.isOrdinal_toZFSet α, ⟨fun p hp => ?_, fun z hz => ?_⟩, fun p hp => ?_,
    ?_, fun β hβα X Y hXY X' Y' hX'Y' => ?_, fun μ hμ hLim X Y hXY => ?_⟩
  · obtain ⟨β, hβα, rfl⟩ := mem_lOrderSeq.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨(hIns _).mpr ⟨β, hβα, rfl⟩, mem_ran.mpr ⟨β.toZFSet, hp⟩⟩
  · obtain ⟨β, hβα, rfl⟩ := (hIns z).mp hz
    refine ⟨ZFSet.pair (lStage β) (lOrder β), (pair_mem_lOrderSeq hβα).mpr rfl,
      fun P hP => (pair_mem_lOrderSeq hβα).mp hP⟩
  · obtain ⟨β, _, rfl⟩ := mem_lOrderSeq.mp hp
    exact ⟨β.toZFSet, lStage β, lOrder β, rfl⟩
  · simpa [lStage_zero, lOrder_zero] using
      (pair_mem_lOrderSeq (α := α) (β := 0) (P := ZFSet.pair (lStage 0) (lOrder 0)) bot_le).mpr rfl
  · have hOrd := (ZFSet.isOrdinal_toZFSet α).mem hβα
    have hlt : β.rank < α := (toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hβα
    rw [← hOrd.toZFSet_rank_eq] at hXY hX'Y'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq (le_of_lt hlt)).mp hXY)
    rw [← toZFSet_succ] at hX'Y'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq (Order.succ_le_of_lt hlt)).mp hX'Y')
    refine ⟨finSeqs (lStage β.rank), (hClosed β.rank hlt).1, satRel (lStage β.rank),
      (hClosed β.rank hlt).2, isFinSeqs_iff.mpr rfl, isSatRel_iff.mpr rfl,
      isDefPowerset_iff.mpr (lStage_succ β.rank), ?_⟩
    rw [lStage_succ]
    exact isDefPowersetOrder_iff.mpr (lOrder_succ β.rank)
  · obtain ⟨γ, hγα, rfl⟩ := (hIns μ).mp hμ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγα).mp hXY)
    have h0 : γ ≠ 0 := fun h => hLim.2.1 (by simp only [h, Ordinal.toZFSet_zero])
    have hns : ∀ δ, γ ≠ Order.succ δ := fun δ h => by
      have hδmem : δ.toZFSet ∈ γ.toZFSet :=
        Ordinal.toZFSet_mem_toZFSet_iff.mpr (h ▸ Order.lt_succ δ)
      have hInsMem := hLim.2.2 δ.toZFSet hδmem
      rw [← toZFSet_succ, ← h] at hInsMem
      exact ZFSet.mem_irrefl _ hInsMem
    refine ⟨fun z hz => ?_, fun δ hδ X' Y' hXY' => ?_, fun z hz => ?_, fun δ hδ X' Y' hXY' => ?_⟩
    · obtain ⟨δ, hδγ, hzδ⟩ := (mem_lStage_limit h0 hns).mp hz
      exact ⟨δ.toZFSet, Ordinal.toZFSet_mem_toZFSet_iff.mpr hδγ, lStage δ, lOrder δ,
        (pair_mem_lOrderSeq (le_trans (le_of_lt hδγ) hγα)).mpr rfl, hzδ⟩
    · have hOrd := (ZFSet.isOrdinal_toZFSet γ).mem hδ
      have hlt : δ.rank < γ := (toZFSet_rank_self γ) ▸ ZFSet.rank_lt_of_mem hδ
      rw [← hOrd.toZFSet_rank_eq] at hXY'
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp
        ((pair_mem_lOrderSeq (le_trans (le_of_lt hlt) hγα)).mp hXY')
      exact lStage_mono (le_of_lt hlt)
    · obtain ⟨δ, hδγ, hzδ⟩ := (mem_lOrder_limit h0 hns).mp hz
      exact ⟨δ.toZFSet, Ordinal.toZFSet_mem_toZFSet_iff.mpr hδγ, lStage δ, lOrder δ,
        (pair_mem_lOrderSeq (le_trans (le_of_lt hδγ) hγα)).mpr rfl, hzδ⟩
    · have hOrd := (ZFSet.isOrdinal_toZFSet γ).mem hδ
      have hlt : δ.rank < γ := (toZFSet_rank_self γ) ▸ ZFSet.rank_lt_of_mem hδ
      rw [← hOrd.toZFSet_rank_eq] at hXY'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp
        ((pair_mem_lOrderSeq (le_trans (le_of_lt hlt) hγα)).mp hXY')
      exact fun z hz => (mem_lOrder_limit h0 hns).mpr ⟨δ.rank, hlt, hz⟩

/-- Every finite stage `lStage (n : Ordinal)` is finite (enumerable by a `List`). -/
private theorem lStage_nat_finite (n : ℕ) :
    ∃ l : List ZFSet.{u}, ∀ z, z ∈ lStage (n : Ordinal.{u}) ↔ z ∈ l := by
  classical
  induction n with
  | zero =>
    refine ⟨[], fun z => ?_⟩
    have h0 : ((0 : ℕ) : Ordinal.{u}) = 0 := Nat.cast_zero
    rw [h0, lStage_zero]; simp only [ZFSet.notMem_empty, List.not_mem_nil]
  | succ n ih =>
    obtain ⟨l, hl⟩ := ih
    let mkSet : List ZFSet.{u} → ZFSet.{u} := fun sub =>
      ZFSet.sep (fun z => z ∈ sub) (lStage (n : Ordinal.{u}))
    let cand : List ZFSet.{u} :=
      (l.sublists.map mkSet).filter (fun s => decide (s ∈ lStage ((n + 1 : ℕ) : Ordinal.{u})))
    refine ⟨cand, fun s => ?_⟩
    simp only [cand, List.mem_filter, List.mem_map, decide_eq_true_eq]
    constructor
    · intro hs
      refine ⟨⟨l.filter (fun z => decide (z ∈ s)), List.mem_sublists.mpr (List.filter_sublist), ?_⟩,
        hs⟩
      have hEq : ((n + 1 : ℕ) : Ordinal.{u}) = Order.succ (n : Ordinal.{u}) := by
        rw [Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      have hSub : s ⊆ lStage (n : Ordinal.{u}) := by
        rw [hEq, lStage_succ] at hs; exact (mem_defPowerset.mp hs).1
      ext z
      simp only [mkSet, ZFSet.mem_sep, List.mem_filter, decide_eq_true_eq]
      exact ⟨fun ⟨_, _, hzs⟩ => hzs, fun hzs => ⟨hSub hzs, (hl z).mp (hSub hzs), hzs⟩⟩
    · rintro ⟨_, hs⟩; exact hs

/-- Every finite `lOrder n` and `lOrderSeq n` lies in `lStage ω`. -/
private theorem lOrder_nat_mem_lStage_omega (n : ℕ) :
    lOrder (n : Ordinal.{u}) ∈ lStage Ordinal.omega0.{u} ∧
    lOrderSeq (n : Ordinal.{u}) ∈ lStage Ordinal.omega0.{u} := by
  classical
  have hOrdMem : ∀ k : ℕ, lOrder (k : Ordinal.{u}) ∈ lStage Ordinal.omega0.{u} := fun k => by
    obtain ⟨l, hl⟩ := lStage_nat_finite.{u} k
    refine finite_mem_lStage_omega
      ⟨(l.flatMap fun a => l.map fun b => ZFSet.pair a b).filter
        (fun q => decide (q ∈ lOrder (k : Ordinal.{u}))), fun q => ?_⟩ fun q hq => ?_
    · simp only [List.mem_filter, List.mem_flatMap, List.mem_map, decide_eq_true_eq]
      constructor
      · intro hq
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((lOrder_props (k : Ordinal.{u})).1.1 hq)
        exact ⟨⟨a, (hl a).mp ha, b, (hl b).mp hb, rfl⟩, hq⟩
      · rintro ⟨_, hq⟩; exact hq
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((lOrder_props (k : Ordinal.{u})).1.1 hq)
      exact pair_mem_lStage_omega (lStage_omega_mem_iff.mpr ⟨k, ha⟩)
        (lStage_omega_mem_iff.mpr ⟨k, hb⟩)
  refine ⟨hOrdMem n, finite_mem_lStage_omega
    ⟨(List.range (n + 1)).map (fun k : ℕ =>
      ZFSet.pair ((k : Ordinal.{u}).toZFSet)
        (ZFSet.pair (lStage (k : Ordinal.{u})) (lOrder (k : Ordinal.{u})))), fun q => ?_⟩
    fun q hq => ?_⟩
  · rw [mem_lOrderSeq, List.mem_map]
    constructor
    · rintro ⟨β, hβn, rfl⟩
      obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp
        (lt_of_le_of_lt hβn (Ordinal.lt_omega0.mpr ⟨n, rfl⟩))
      exact ⟨k, List.mem_range.mpr (Nat.lt_succ_of_le (Nat.cast_le.mp hβn)), rfl⟩
    · rintro ⟨k, hk, rfl⟩
      exact ⟨(k : Ordinal.{u}), Nat.cast_le.mpr (Nat.lt_succ_iff.mp (List.mem_range.mp hk)), rfl⟩
  · obtain ⟨β, hβn, rfl⟩ := mem_lOrderSeq.mp hq
    obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp
      (lt_of_le_of_lt hβn (Ordinal.lt_omega0.mpr ⟨n, rfl⟩))
    have htoZF : ((k : Ordinal.{u})).toZFSet = zfNat.{u} k := by
      have hRank : ∀ m : ℕ, (zfNat.{u} m).rank = (m : Ordinal.{u}) := fun m => by
        induction m with
        | zero => simp only [zfNat, ZFSet.rank_empty, Nat.cast_zero]
        | succ m ih =>
          rw [zfNat, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
          exact max_eq_left le_self_add
      rw [← hRank k, (isOrdinal_omega.mem (zfNat_mem_omega k)).toZFSet_rank_eq]
    rw [htoZF]
    exact pair_mem_lStage_omega (zfNat_mem_lStage_omega k)
      (pair_mem_lStage_omega (lStage_omega_mem_iff.mpr ⟨k + 1, by
        simpa [Order.succ_eq_add_one] using lStage_mem_lStage_succ (k : Ordinal.{u})⟩)
        (hOrdMem k))

/-- Limit step for `lOrder_and_lOrderSeq_mem_lStage` (uniform for all limit ordinals `α ≥ ω`). -/
private theorem lOrder_and_lOrderSeq_mem_lStage_limit {α : Ordinal.{u}}
    (hgeW : Ordinal.omega0.{u} ≤ α) (hns : ∀ β, α ≠ Order.succ β)
    (hPrevSeq : ∀ β < α, lOrderSeq β ∈ lStage α) :
    lOrder α ∈ lStage (ordAddNat α 10) ∧ lOrderSeq α ∈ lStage (ordAddNat α 15) := by
  have h0 : α ≠ 0 := ne_of_gt (lt_of_lt_of_le Ordinal.omega0_pos hgeW)
  have hClosed8 : ∀ β < α, finSeqs (lStage β) ∈ lStage (ordAddNat α 8) ∧
      satRel (lStage β) ∈ lStage (ordAddNat α 8) := fun β hβα => by
    have hA : lStage β ∈ lStage (Order.succ α) :=
      lStage_mono (Order.le_succ α) (lStage_mem_of_lt hβα)
    exact ⟨lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 8)) (finSeqs_mem_lStage hgeW hA),
      lStage_mono (ordAddNat_le_of_le (by omega : 7 ≤ 8)) (satRel_mem_lStage hgeW hA)⟩
  have hPLt : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ρ 0 ∈ ρ 5 ∧ ∃ β P, ρ 0 = ZFSet.pair β P ∧ β ∈ ρ 1 ∧
        ∃ L ∈ ρ 5, IsLOrderSeq T (ρ 2) (ρ 3) (ρ 4) β L ∧ ρ 0 ∈ L) :=
    (PureDelta0.mem 0 5).toPureFormula.and
      (PureFormula.bex_pair 0 ((PureDelta0.mem 1 3).toPureFormula.and
        (PureFormula.bex 7 ((pureFormula_isLOrderSeq 5 6 7 2 0).and
          (PureDelta0.mem 3 0).toPureFormula))))
  let seqLt := ZFSet.sep (fun q => q ∈ lStage α ∧
      ∃ β P, q = ZFSet.pair β P ∧ β ∈ α.toZFSet ∧
        ∃ L ∈ lStage α, IsLOrderSeq { z | z ∈ lStage (ordAddNat α 8) }
          ZFSet.omega codedFormulas formOrder β L ∧ q ∈ L) (lStage (ordAddNat α 8))
  have hSeqLtMem : seqLt ∈ lStage (ordAddNat α 9) :=
    sep_mem_lStage_succ_of_pureFormula hPLt
      [α.toZFSet, ZFSet.omega, codedFormulas, formOrder, lStage α]
      (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
          rcases hp with rfl | rfl | rfl | rfl | rfl
          · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 8))
              (toZFSet_mem_lStage_succ α)
          · exact lStage_mono
              (le_trans (Order.succ_le_succ hgeW) (ordAddNat_le_of_le (by omega : 1 ≤ 8)))
              omega_mem_lStage_omega_succ
          · exact lStage_mono
              (le_trans (Order.succ_le_succ (Order.succ_le_succ hgeW))
                (ordAddNat_le_of_le (by omega : 2 ≤ 8)))
              codedFormulas_mem_lStage
          · exact lStage_mono
              (le_trans (Order.succ_le_succ (Order.succ_le_succ (Order.succ_le_succ hgeW)))
                (ordAddNat_le_of_le (by omega : 3 ≤ 8)))
              formOrder_mem_lStage
          · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 8))
              (lStage_mem_lStage_succ α))
  have hSeqLtIff : ∀ q, q ∈ seqLt ↔
      ∃ β < α, q = ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) := by
    intro q; simp only [seqLt, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, _, β, P, rfl, hβα, L, _, hL, hqL⟩
      have hOrd := (ZFSet.isOrdinal_toZFSet α).mem hβα
      have hlt : β.rank < α := (toZFSet_rank_self α) ▸ ZFSet.rank_lt_of_mem hβα
      rw [← hOrd.toZFSet_rank_eq] at hL hqL
      have hLeq := isLOrderSeq_eq hL
      subst hLeq
      have hPeq := (pair_mem_lOrderSeq le_rfl).mp hqL
      exact ⟨β.rank, hlt, by rw [hPeq, hOrd.toZFSet_rank_eq]⟩
    · rintro ⟨β, hβα, rfl⟩
      have hSeqβ := hPrevSeq β hβα
      have hPairMem : ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) ∈ lOrderSeq β :=
        (pair_mem_lOrderSeq le_rfl).mpr rfl
      have hPairLα : ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) ∈ lStage α :=
        isTransitive_lStage α _ hSeqβ hPairMem
      exact ⟨lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 8)) hPairLα, hPairLα,
        β.toZFSet, ZFSet.pair (lStage β) (lOrder β), rfl,
        Ordinal.toZFSet_mem_toZFSet_iff.mpr hβα, lOrderSeq β, hSeqβ,
        isLOrderSeq_lOrderSeq fun δ hδβ => hClosed8 δ (lt_trans hδβ hβα), hPairMem⟩
  have hPOrd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ β P, ZFSet.pair β P ∈ ρ 1 ∧ ∃ X Y, P = ZFSet.pair X Y ∧ ρ 0 ∈ Y) :=
    PureDelta0.bex_pair_mem 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 4 0))
  have hOrdEq : lOrder α =
      ZFSet.sep (fun p => ∃ β P, ZFSet.pair β P ∈ seqLt ∧ ∃ X Y, P = ZFSet.pair X Y ∧ p ∈ Y)
        (lStage (ordAddNat α 9)) := by
    ext p; rw [ZFSet.mem_sep, mem_lOrder_limit h0 hns]
    constructor
    · rintro ⟨β, hβα, hp⟩
      have hpLα : p ∈ lStage α := by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((lOrder_props β).1.1 hp)
        exact lStage_mono (le_of_lt (ordAddNat_lt_limit hβα hns 2))
          (pair_mem_lStage_add_two hx hy)
      exact ⟨lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 9)) hpLα,
        β.toZFSet, ZFSet.pair (lStage β) (lOrder β),
        (hSeqLtIff _).mpr ⟨β, hβα, rfl⟩, lStage β, lOrder β, rfl, hp⟩
    · rintro ⟨_, β, P, hmem, X, Y, rfl, hp⟩
      obtain ⟨γ, hγα, heq⟩ := (hSeqLtIff _).mp hmem
      obtain ⟨_, hP⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hP
      exact ⟨γ, hγα, hp⟩
  have hOrdLim : lOrder α ∈ lStage (ordAddNat α 10) := by
    rw [hOrdEq]
    exact sep_mem_lStage_succ_of_pureDelta0 hPOrd [seqLt]
      (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
          exact hp ▸ hSeqLtMem)
  have hSeqLim : lOrderSeq α ∈ lStage (ordAddNat α 15) := by
    have hSeqEq : lOrderSeq α =
        insert (ZFSet.pair α.toZFSet (ZFSet.pair (lStage α) (lOrder α))) seqLt := by
      ext q; rw [ZFSet.mem_insert_iff, mem_lOrderSeq, hSeqLtIff]
      constructor
      · rintro ⟨β, hβα, rfl⟩
        rcases lt_or_eq_of_le hβα with hlt | rfl
        · exact Or.inr ⟨β, hlt, rfl⟩
        · exact Or.inl rfl
      · rintro (rfl | ⟨β, hβα, rfl⟩)
        · exact ⟨α, le_rfl, rfl⟩
        · exact ⟨β, le_of_lt hβα, rfl⟩
    rw [hSeqEq]
    have hPair1 : ZFSet.pair (lStage α) (lOrder α) ∈ lStage (ordAddNat α 12) :=
      pair_mem_lStage_add_two
        (lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 10)) (lStage_mem_lStage_succ α))
        hOrdLim
    have hPair2 : ZFSet.pair α.toZFSet (ZFSet.pair (lStage α) (lOrder α)) ∈
        lStage (ordAddNat α 14) :=
      pair_mem_lStage_add_two
        (lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 12)) (toZFSet_mem_lStage_succ α))
        hPair1
    exact insert_mem_lStage_succ hPair2
      (lStage_mono (ordAddNat_le_of_le (by omega : 9 ≤ 14)) hSeqLtMem)
  exact ⟨hOrdLim, hSeqLim⟩

/-- Unified stage membership bound for `lOrder α` and `lOrderSeq α`: for every ordinal `α`,
`lOrder α ∈ lStage (max α ω + 10)` and `lOrderSeq α ∈ lStage (max α ω + 15)`. -/
theorem lOrder_and_lOrderSeq_mem_lStage (α : Ordinal.{u}) :
    lOrder α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 10) ∧
    lOrderSeq α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 15) := by
  refine WellFounded.induction
    (C := fun α : Ordinal.{u} =>
      lOrder α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 10) ∧
      lOrderSeq α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 15))
    (wellFounded_lt (α := Ordinal.{u})) α fun α ih => ?_
  by_cases hltW : α < Ordinal.omega0.{u}
  · obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp hltW
    have hmax : max (n : Ordinal.{u}) Ordinal.omega0.{u} = Ordinal.omega0.{u} :=
      max_eq_right (le_of_lt hltW)
    rw [hmax]
    obtain ⟨h1, h2⟩ := lOrder_nat_mem_lStage_omega.{u} n
    exact ⟨lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 10)) h1,
      lStage_mono (ordAddNat_le_of_le (by omega : 0 ≤ 15)) h2⟩
  · have hgeW : Ordinal.omega0.{u} ≤ α := le_of_not_gt hltW
    have hmax : max α Ordinal.omega0.{u} = α := max_eq_left hgeW
    rw [hmax]
    by_cases hS : ∃ β, α = Order.succ β
    · obtain ⟨β, rfl⟩ := hS
      have hβgeW : Ordinal.omega0.{u} ≤ β := by
        rcases lt_or_ge β Ordinal.omega0.{u} with hlt | hge
        · exfalso
          exact not_lt_of_ge hgeW (Ordinal.isSuccLimit_omega0.succ_lt hlt)
        · exact hge
      obtain ⟨hOrdβ, hSeqβ⟩ := ih β (Order.lt_succ β)
      rw [max_eq_left hβgeW] at hOrdβ hSeqβ
      have hAdd : ∀ (γ : Ordinal.{u}) (k : ℕ),
          Order.succ (ordAddNat γ k) = ordAddNat (Order.succ γ) k := fun γ k => by
        induction k with
        | zero => rfl
        | succ k ihk => simp only [ordAddNat, ihk]
      have hOrdSucc : lOrder (Order.succ β) ∈ lStage (ordAddNat (Order.succ β) 10) := by
        rw [lOrder_succ, ← hAdd β 10]
        exact defPowersetOrder_mem_lStage_succ hβgeW (ordAddNat_le_of_le (by omega : 7 ≤ 10))
          (lStage_mem_lStage_succ β)
          (lStage_mono (ordAddNat_le_of_le (by omega : 2 ≤ 10))
            (lStage_succ β ▸ lStage_mem_lStage_succ (Order.succ β)))
          hOrdβ
          fun X hX Y hY => lStage_mono (ordAddNat_le_of_le (by omega : 3 ≤ 10))
            (pair_mem_lStage_add_two (lStage_succ β ▸ hX) (lStage_succ β ▸ hY))
      have hSeqSucc : lOrderSeq (Order.succ β) ∈ lStage (ordAddNat (Order.succ β) 15) := by
        have hSeqEq : lOrderSeq (Order.succ β) =
            insert (ZFSet.pair (Order.succ β).toZFSet
              (ZFSet.pair (lStage (Order.succ β)) (lOrder (Order.succ β)))) (lOrderSeq β) := by
          ext q; rw [ZFSet.mem_insert_iff, mem_lOrderSeq, mem_lOrderSeq]
          constructor
          · rintro ⟨γ, hγ, rfl⟩
            rcases lt_or_eq_of_le hγ with hlt | rfl
            · exact Or.inr ⟨γ, Order.lt_succ_iff.mp hlt, rfl⟩
            · exact Or.inl rfl
          · rintro (rfl | ⟨γ, hγ, rfl⟩)
            · exact ⟨Order.succ β, le_rfl, rfl⟩
            · exact ⟨γ, le_trans hγ (Order.le_succ β), rfl⟩
        rw [hSeqEq, ← hAdd β 15]
        have hPair1 : ZFSet.pair (lStage (Order.succ β)) (lOrder (Order.succ β)) ∈
            lStage (ordAddNat β 13) := by
          have h1 : lStage (Order.succ β) ∈ lStage (ordAddNat β 11) :=
            lStage_mono (ordAddNat_le_of_le (by omega : 2 ≤ 11))
              (lStage_mem_lStage_succ (Order.succ β))
          have h2 : lOrder (Order.succ β) ∈ lStage (ordAddNat β 11) := by
            simpa only [ordAddNat, Order.succ_eq_add_one] using hOrdSucc
          exact pair_mem_lStage_add_two h1 h2
        have hPair2 : ZFSet.pair (Order.succ β).toZFSet
            (ZFSet.pair (lStage (Order.succ β)) (lOrder (Order.succ β))) ∈
            lStage (ordAddNat β 15) :=
          pair_mem_lStage_add_two
            (lStage_mono (ordAddNat_le_of_le (by omega : 2 ≤ 13))
              (toZFSet_mem_lStage_succ (Order.succ β))) hPair1
        exact insert_mem_lStage_succ hPair2 hSeqβ
      exact ⟨hOrdSucc, hSeqSucc⟩
    · have hns : ∀ β, α ≠ Order.succ β := fun β h => hS ⟨β, h⟩
      refine lOrder_and_lOrderSeq_mem_lStage_limit hgeW hns fun β hβα => ?_
      by_cases hβW : β < Ordinal.omega0.{u}
      · obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp hβW
        exact lStage_mono hgeW (lOrder_nat_mem_lStage_omega k).2
      · have hStep := (ih β hβα).2
        rw [max_eq_left (le_of_not_gt hβW)] at hStep
        exact lStage_mono (le_of_lt (ordAddNat_lt_limit hβα hns 15)) hStep

theorem lOrder_mem_lStage (α : Ordinal.{u}) :
    lOrder α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 10) :=
  (lOrder_and_lOrderSeq_mem_lStage α).1

theorem lOrderSeq_mem_lStage (α : Ordinal.{u}) :
    lOrderSeq α ∈ lStage (ordAddNat (max α Ordinal.omega0.{u}) 15) :=
  (lOrder_and_lOrderSeq_mem_lStage α).2

/-! ### Satisfaction of `axL` and Gödel's Condensation Lemma -/

/-- Every limit stage `lStage lam` with `Ordinal.omega0 < lam` satisfies `SatisfiesAxLProp`. -/
theorem satisfiesAxLProp_lStage_limit {lam : Ordinal.{u}}
    (hW : Ordinal.omega0.{u} < lam) (hns : ∀ β, lam ≠ Order.succ β) :
    SatisfiesAxLProp { z : ZFSet.{u} | z ∈ lStage lam } := by
  have h0 : lam ≠ 0 := ne_of_gt (lt_trans Ordinal.omega0_pos hW)
  have hPair : ∀ x ∈ lStage lam, ∀ y ∈ lStage lam, ∃ u ∈ lStage lam, u = ({x, y} : ZFSet.{u}) := by
    intro x hx y hy
    obtain ⟨α, hα, hxα⟩ := (mem_lStage_limit h0 hns).mp hx
    obtain ⟨β, hβ, hyβ⟩ := (mem_lStage_limit h0 hns).mp hy
    let γ := max α β
    have hγ : γ < lam := max_lt hα hβ
    have hγs : Order.succ γ < lam := ordAddNat_lt_limit hγ hns 1
    exact ⟨{x, y}, lStage_mono (le_of_lt hγs)
      (upair_mem_lStage_succ (lStage_mono (le_max_left α β) hxα)
        (lStage_mono (le_max_right α β) hyβ)), rfl⟩
  have hUn : ∀ x ∈ lStage lam, ∃ u ∈ lStage lam, u = ZFSet.sUnion x := by
    intro x hx
    obtain ⟨α, hα, hxα⟩ := (mem_lStage_limit h0 hns).mp hx
    exact ⟨ZFSet.sUnion x, lStage_mono (le_of_lt (ordAddNat_lt_limit hα hns 1))
      (sUnion_mem_lStage_succ hxα), rfl⟩
  have hOm : ZFSet.omega.{u} ∈ lStage lam :=
    lStage_mono (le_of_lt (ordAddNat_lt_limit hW hns 1)) omega_mem_lStage_omega_succ
  have hC : codedFormulas.{u} ∈ lStage lam :=
    lStage_mono (le_of_lt (ordAddNat_lt_limit hW hns 2)) codedFormulas_mem_lStage
  have hD : formDepth.{u} ∈ lStage lam :=
    lStage_mono (le_of_lt (ordAddNat_lt_limit hW hns 2)) formDepth_mem_lStage
  have hO : formOrder.{u} ∈ lStage lam :=
    lStage_mono (le_of_lt (ordAddNat_lt_limit hW hns 3)) formOrder_mem_lStage
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ ha hb => isTransitive_lStage lam _ ha hb
  have hPair' : ∀ x ∈ lStage lam, ∀ y ∈ lStage lam, ({x, y} : ZFSet.{u}) ∈ lStage lam :=
    fun x hx y hy => by obtain ⟨u, hu, rfl⟩ := hPair x hx y hy; exact hu
  have hUn' : ∀ x ∈ lStage lam, ZFSet.sUnion x ∈ lStage lam :=
    fun x hx => by obtain ⟨u, hu, rfl⟩ := hUn x hx; exact hu
  have hIsC : IsCodedFormulas { z : ZFSet.{u} | z ∈ lStage lam } ZFSet.omega codedFormulas :=
    (isCodedFormulas_iff hT hOm hPair' hUn').mpr rfl
  have hStageOf : ∀ A ∈ lStage lam, ∃ γ < lam, Ordinal.omega0.{u} ≤ γ ∧
      A ∈ lStage (Order.succ γ) := fun A hA => by
    obtain ⟨α, hα, hAα⟩ := (mem_lStage_limit h0 hns).mp hA
    refine ⟨max α Ordinal.omega0, max_lt hα hW, le_max_right _ _,
      lStage_mono (le_trans (le_max_left _ _) (Order.le_succ _)) hAα⟩
  refine ⟨hPair, hUn, ZFSet.omega, hOm, rfl, codedFormulas, hC, hIsC,
    formDepth, hD, (isFormDepth_iff (D := formDepth.{u})).mpr rfl,
    formOrder, hO, (isFormOrder_iff (O := formOrder.{u})).mpr rfl,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- `finSeqs A ∈ lStage lam`
    intro A hA
    obtain ⟨γ, hγ, hγW, hAγ⟩ := hStageOf A hA
    exact ⟨finSeqs A, lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 4))
      (finSeqs_mem_lStage hγW hAγ), isFinSeqs_iff.mpr rfl⟩
  · -- `satRel A ∈ lStage lam`
    intro A hA F _ hFin
    obtain ⟨γ, hγ, hγW, hAγ⟩ := hStageOf A hA
    have hFeq : F = finSeqs A := isFinSeqs_iff.mp hFin
    subst hFeq
    exact ⟨satRel A, lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 7))
      (satRel_mem_lStage hγW hAγ), isSatRel_iff.mpr rfl⟩
  · -- `defPowerset A ∈ lStage lam`
    intro A hA F _ S _ hFin hSat
    obtain ⟨γ, hγ, hγW, hAγ⟩ := hStageOf A hA
    have hFeq : F = finSeqs A := isFinSeqs_iff.mp hFin; subst hFeq
    have hSeq : S = satRel A := isSatRel_iff.mp hSat; subst hSeq
    exact ⟨defPowerset A, lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 9))
      (defPowerset_mem_lStage hγW hAγ), isDefPowerset_iff.mpr rfl⟩
  · -- `defPowersetOrder A R ∈ lStage lam`
    intro A hA F _ S _ R hR D' _ hFin hSat hDef
    obtain ⟨γ₁, hγ₁, hγ₁W, hAγ⟩ := hStageOf A hA
    obtain ⟨γ₂, hγ₂, _, hRγ⟩ := hStageOf R hR
    let γ := max γ₁ γ₂
    have hγ : γ < lam := max_lt hγ₁ hγ₂
    have hγW : Ordinal.omega0.{u} ≤ γ := le_trans hγ₁W (le_max_left _ _)
    have hFeq : F = finSeqs A := isFinSeqs_iff.mp hFin; subst hFeq
    have hSeq : S = satRel A := isSatRel_iff.mp hSat; subst hSeq
    have hDeq : D' = defPowerset A := isDefPowerset_iff.mp hDef; subst hDeq
    exact ⟨defPowersetOrder A R, lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 11))
      (defPowersetOrder_mem_lStage hγW
        (lStage_mono (Order.succ_le_succ (le_max_left _ _)) hAγ)
        (lStage_mono (Order.succ_le_succ (le_max_right _ _)) hRγ)),
      isDefPowersetOrder_iff.mpr rfl⟩
  · -- `lOrderSeq α ∈ lStage lam`
    intro α hα hOrd
    have hαlt : α.rank < lam := (rank_lStage lam) ▸ ZFSet.rank_lt_of_mem hα
    rw [← hOrd.toZFSet_rank_eq]
    refine ⟨lOrderSeq α.rank, lStage_mono
      (le_of_lt (ordAddNat_lt_limit (max_lt hαlt hW) hns 15)) (lOrderSeq_mem_lStage α.rank),
      isLOrderSeq_lOrderSeq fun β hβ => ?_⟩
    have hβlt : β < lam := lt_trans hβ hαlt
    let γ := max β Ordinal.omega0
    have hγ : γ < lam := max_lt hβlt hW
    have hA : lStage β ∈ lStage (Order.succ γ) :=
      lStage_mono (Order.succ_le_succ (le_max_left _ _)) (lStage_mem_lStage_succ β)
    exact ⟨lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 4))
        (finSeqs_mem_lStage (le_max_right _ _) hA),
      lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 7))
        (satRel_mem_lStage (le_max_right _ _) hA)⟩
  · -- `V = L` inside `lStage lam`
    intro x hx
    obtain ⟨β, hβ, hxβ⟩ := (mem_lStage_limit h0 hns).mp hx
    refine ⟨β.toZFSet, toZFSet_mem_lStage_of_lt hβ, lOrderSeq β,
      lStage_mono (le_of_lt (ordAddNat_lt_limit (max_lt hβ hW) hns 15)) (lOrderSeq_mem_lStage β),
      isLOrderSeq_lOrderSeq fun δ hδ => ?_,
      lStage β, lOrder β, (pair_mem_lOrderSeq le_rfl).mpr rfl, hxβ⟩
    let γ := max δ Ordinal.omega0
    have hγ : γ < lam := max_lt (lt_trans hδ hβ) hW
    have hA : lStage δ ∈ lStage (Order.succ γ) :=
      lStage_mono (Order.succ_le_succ (le_max_left _ _)) (lStage_mem_lStage_succ δ)
    exact ⟨lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 4))
        (finSeqs_mem_lStage (le_max_right _ _) hA),
      lStage_mono (le_of_lt (ordAddNat_lt_limit hγ hns 7))
        (satRel_mem_lStage (le_max_right _ _) hA)⟩

theorem satisfies_axL_lStage_limit {lam : Ordinal.{u}}
    (hW : Ordinal.omega0.{u} < lam) (hns : ∀ β, lam ≠ Order.succ β) :
    Satisfies { z : ZFSet.{u} | z ∈ lStage lam } axL.{u} :=
  (satisfies_axL_iff (fun _ _ ha hb => isTransitive_lStage lam _ ha hb)
    (lStage_mono (le_of_lt hW) empty_mem_lStage_omega)).mpr
    (satisfiesAxLProp_lStage_limit hW hns)

/-- The full constructible class `constructibleClass` satisfies `SatisfiesAxLProp` and `axL`. -/
theorem satisfiesAxLProp_constructibleClass : SatisfiesAxLProp constructibleClass.{u} := by
  have hStageOf : ∀ A ∈ constructibleClass.{u}, ∃ γ : Ordinal.{u},
      Ordinal.omega0.{u} ≤ γ ∧ A ∈ lStage (Order.succ γ) := by
    rintro A ⟨α, hAα⟩
    exact ⟨max α Ordinal.omega0, le_max_right _ _,
      lStage_mono (le_trans (le_max_left _ _) (Order.le_succ _)) hAα⟩
  have hPair' : ∀ x ∈ constructibleClass.{u}, ∀ y ∈ constructibleClass.{u},
      ({x, y} : ZFSet.{u}) ∈ constructibleClass.{u} := fun x ⟨α, hx⟩ y ⟨β, hy⟩ =>
    ⟨Order.succ (max α β), upair_mem_lStage_succ
      (lStage_mono (le_max_left _ _) hx) (lStage_mono (le_max_right _ _) hy)⟩
  have hUn' : ∀ x ∈ constructibleClass.{u}, ZFSet.sUnion x ∈ constructibleClass.{u} :=
    fun x ⟨α, hx⟩ => ⟨Order.succ α, sUnion_mem_lStage_succ hx⟩
  have hOm : ZFSet.omega.{u} ∈ constructibleClass.{u} :=
    ⟨Order.succ Ordinal.omega0, omega_mem_lStage_omega_succ⟩
  refine ⟨fun x hx y hy => ⟨{x, y}, hPair' x hx y hy, rfl⟩,
    fun x hx => ⟨ZFSet.sUnion x, hUn' x hx, rfl⟩,
    ZFSet.omega, hOm, rfl,
    codedFormulas, ⟨ordAddNat Ordinal.omega0 2, codedFormulas_mem_lStage⟩,
    (isCodedFormulas_iff isTransitiveClass_constructibleClass hOm hPair' hUn').mpr rfl,
    formDepth, ⟨ordAddNat Ordinal.omega0 2, formDepth_mem_lStage⟩,
    (isFormDepth_iff (D := formDepth.{u})).mpr rfl,
    formOrder, ⟨ordAddNat Ordinal.omega0 3, formOrder_mem_lStage⟩,
    (isFormOrder_iff (O := formOrder.{u})).mpr rfl,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro A hA
    obtain ⟨γ, hγW, hAγ⟩ := hStageOf A hA
    exact ⟨finSeqs A, ⟨_, finSeqs_mem_lStage hγW hAγ⟩, isFinSeqs_iff.mpr rfl⟩
  · intro A hA F _ hFin
    obtain ⟨γ, hγW, hAγ⟩ := hStageOf A hA
    have hFeq := isFinSeqs_iff.mp hFin; subst hFeq
    exact ⟨satRel A, ⟨_, satRel_mem_lStage hγW hAγ⟩, isSatRel_iff.mpr rfl⟩
  · intro A hA F _ S _ hFin hSat
    obtain ⟨γ, hγW, hAγ⟩ := hStageOf A hA
    have hFeq := isFinSeqs_iff.mp hFin; subst hFeq
    have hSeq := isSatRel_iff.mp hSat; subst hSeq
    exact ⟨defPowerset A, ⟨_, defPowerset_mem_lStage hγW hAγ⟩, isDefPowerset_iff.mpr rfl⟩
  · intro A hA F _ S _ R hR D' _ hFin hSat hDef
    obtain ⟨γ₁, hγ₁W, hAγ⟩ := hStageOf A hA
    obtain ⟨γ₂, _, hRγ⟩ := hStageOf R hR
    have hFeq := isFinSeqs_iff.mp hFin; subst hFeq
    have hSeq := isSatRel_iff.mp hSat; subst hSeq
    have hDeq := isDefPowerset_iff.mp hDef; subst hDeq
    exact ⟨defPowersetOrder A R, ⟨_, defPowersetOrder_mem_lStage (le_trans hγ₁W (le_max_left _ _))
      (lStage_mono (Order.succ_le_succ (le_max_left _ _)) hAγ)
      (lStage_mono (Order.succ_le_succ (le_max_right _ _)) hRγ)⟩,
      isDefPowersetOrder_iff.mpr rfl⟩
  · intro α _ hOrd
    rw [← hOrd.toZFSet_rank_eq]
    refine ⟨lOrderSeq α.rank, ⟨_, lOrderSeq_mem_lStage α.rank⟩,
      isLOrderSeq_lOrderSeq fun β _ => ?_⟩
    have hA : lStage β ∈ lStage (Order.succ (max β Ordinal.omega0)) :=
      lStage_mono (Order.succ_le_succ (le_max_left _ _)) (lStage_mem_lStage_succ β)
    exact ⟨⟨_, finSeqs_mem_lStage (le_max_right _ _) hA⟩,
      ⟨_, satRel_mem_lStage (le_max_right _ _) hA⟩⟩
  · rintro x ⟨β, hxβ⟩
    refine ⟨β.toZFSet, ⟨Order.succ β, toZFSet_mem_lStage_succ β⟩,
      lOrderSeq β, ⟨_, lOrderSeq_mem_lStage β⟩, isLOrderSeq_lOrderSeq fun δ _ => ?_,
      lStage β, lOrder β, (pair_mem_lOrderSeq le_rfl).mpr rfl, hxβ⟩
    have hA : lStage δ ∈ lStage (Order.succ (max δ Ordinal.omega0)) :=
      lStage_mono (Order.succ_le_succ (le_max_left _ _)) (lStage_mem_lStage_succ δ)
    exact ⟨⟨_, finSeqs_mem_lStage (le_max_right _ _) hA⟩,
      ⟨_, satRel_mem_lStage (le_max_right _ _) hA⟩⟩

theorem satisfies_axL_constructibleClass : Satisfies constructibleClass.{u} axL.{u} :=
  (satisfies_axL_iff isTransitiveClass_constructibleClass
    ⟨1, by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩).mpr
    satisfiesAxLProp_constructibleClass

/-- **Class Condensation Lemma**: any transitive class `T` satisfying `SatisfiesAxLProp T`
contains `ω`, `codedFormulas`, `formDepth`, `formOrder`, contains `lStage α`, `lOrder α`, and
`lOrderSeq α` for every ordinal `α` with `α.toZFSet ∈ T`, and equals
`⋃ { lStage α | α.toZFSet ∈ T }`. -/
theorem condensation_class {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (hAx : SatisfiesAxLProp T) :
    ZFSet.omega.{u} ∈ T ∧ codedFormulas.{u} ∈ T ∧ formDepth.{u} ∈ T ∧ formOrder.{u} ∈ T ∧
    (∀ α : Ordinal.{u}, α.toZFSet ∈ T →
      lOrderSeq α ∈ T ∧ lStage α ∈ T ∧ lOrder α ∈ T) ∧
    (∀ x : ZFSet.{u}, x ∈ T ↔ ∃ α : Ordinal.{u}, α.toZFSet ∈ T ∧ x ∈ lStage α) := by
  obtain ⟨hPair, hUn, w, hwT, rfl, C, hCT, hIsC, D, hDT, hIsD, O, hOT, hIsO,
    _, _, _, _, hSeqEx, hVeqL⟩ := hAx
  have hPair' : ∀ a ∈ T, ∀ b ∈ T, ({a, b} : ZFSet.{u}) ∈ T := fun a ha b hb => by
    obtain ⟨u, hu, rfl⟩ := hPair a ha b hb; exact hu
  have hUn' : ∀ a ∈ T, ZFSet.sUnion a ∈ T := fun a ha => by
    obtain ⟨u, hu, rfl⟩ := hUn a ha; exact hu
  have hCEq : C = codedFormulas.{u} := (isCodedFormulas_iff hT hwT hPair' hUn').mp hIsC
  subst hCEq
  have hDEq : D = formDepth.{u} := isFormDepth_iff.mp hIsD
  subst hDEq
  have hOEq : O = formOrder.{u} := isFormOrder_iff.mp hIsO
  subst hOEq
  have hOrdIn : ∀ α : Ordinal.{u}, α.toZFSet ∈ T →
      lOrderSeq α ∈ T ∧ lStage α ∈ T ∧ lOrder α ∈ T := fun α hαT => by
    obtain ⟨L, hLT, hIsL⟩ := hSeqEx α.toZFSet hαT (ZFSet.isOrdinal_toZFSet α)
    have hLeq : L = lOrderSeq α := isLOrderSeq_eq hIsL
    subst hLeq
    have hEntryT : ZFSet.pair α.toZFSet (ZFSet.pair (lStage α) (lOrder α)) ∈ T :=
      hT hLT ((pair_mem_lOrderSeq le_rfl).mpr rfl)
    have hPairT : ZFSet.pair (lStage α) (lOrder α) ∈ T :=
      hT (hT hEntryT (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have hStageT : lStage α ∈ T :=
      hT (hT hPairT (ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
    have hOrderT : lOrder α ∈ T :=
      hT (hT hPairT (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    exact ⟨hLT, hStageT, hOrderT⟩
  refine ⟨hwT, hCT, hDT, hOT, hOrdIn, fun x => ⟨?_, ?_⟩⟩
  · intro hxT
    obtain ⟨α, hαT, L, _, hIsL, X, Y, hXY, hxX⟩ := hVeqL x hxT
    have hOrd := hIsL.1
    rw [← hOrd.toZFSet_rank_eq] at hαT hIsL hXY
    have hLeq := isLOrderSeq_eq hIsL
    subst hLeq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq le_rfl).mp hXY)
    exact ⟨α.rank, hαT, hxX⟩
  · rintro ⟨α, hαT, hxα⟩
    exact hT (hOrdIn α hαT).2.1 hxα

/-- **Gödel's Condensation Lemma (for sets)**: every nonempty transitive set `M` satisfying `axL`
equals `lStage lam` for some limit ordinal `lam > Ordinal.omega0`. -/
theorem condensation_set {M : ZFSet.{u}} (hTrans : ZFSet.IsTransitive M)
    (h0 : (∅ : ZFSet.{u}) ∈ M) (hAx : Satisfies { z : ZFSet.{u} | z ∈ M } axL.{u}) :
    ∃ lam : Ordinal.{u}, Order.IsSuccLimit lam ∧ Ordinal.omega0.{u} < lam ∧ M = lStage lam := by
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ M } := fun _ _ ha hb => hTrans _ ha hb
  have hProp : SatisfiesAxLProp { z : ZFSet.{u} | z ∈ M } :=
    (satisfies_axL_iff hT h0).mp hAx
  obtain ⟨hOm, _, _, _, _, hMem⟩ := condensation_class hT hProp
  let ords := ZFSet.sep ZFSet.IsOrdinal M
  let lam := ords.rank
  have hOrdIff : ∀ α : Ordinal.{u}, α < lam ↔ α.toZFSet ∈ M := by
    intro α
    constructor
    · intro hlt
      by_contra hnot
      have hle : lam ≤ α := by
        rw [ZFSet.rank_le_iff]
        intro y hy
        obtain ⟨hyM, hyOrd⟩ := ZFSet.mem_sep.mp hy
        by_contra hge
        have hαle : α ≤ y.rank := le_of_not_gt hge
        rcases lt_or_eq_of_le hαle with hαlt | rfl
        · exact hnot (hTrans y hyM (hyOrd.toZFSet_rank_eq ▸
            Ordinal.toZFSet_mem_toZFSet_iff.mpr hαlt))
        · exact hnot (hyOrd.toZFSet_rank_eq.symm ▸ hyM)
      exact not_lt_of_ge hle hlt
    · intro hαM
      have hmem : α.toZFSet ∈ ords := ZFSet.mem_sep.mpr ⟨hαM, ZFSet.isOrdinal_toZFSet α⟩
      simpa only [gt_iff_lt, Ordinal.rank_toZFSet] using ZFSet.rank_lt_of_mem hmem
  have hOmLt : Ordinal.omega0.{u} < lam :=
    (hOrdIff Ordinal.omega0).mpr (omega0_toZFSet_eq_omega.symm ▸ hOm)
  have hSuccClosed : ∀ α < lam, Order.succ α < lam := fun α hα => by
    have hαM : α.toZFSet ∈ M := (hOrdIff α).mp hα
    have hPair : ∀ a ∈ M, ∀ b ∈ M, ({a, b} : ZFSet.{u}) ∈ M := fun a ha b hb => by
      obtain ⟨u, hu, rfl⟩ := hProp.1 a ha b hb; exact hu
    have hUn : ∀ a ∈ M, ZFSet.sUnion a ∈ M := fun a ha => by
      obtain ⟨u, hu, rfl⟩ := hProp.2.1 a ha; exact hu
    have hInsM : insert α.toZFSet α.toZFSet ∈ M :=
      insert_mem_of_closed hPair hUn hαM hαM
    exact (hOrdIff (Order.succ α)).mpr (toZFSet_succ α ▸ hInsM)
  have h0lam : lam ≠ 0 := ne_of_gt (lt_trans Ordinal.omega0_pos hOmLt)
  have hns : ∀ β, lam ≠ Order.succ β := fun β h =>
    lt_irrefl lam (h ▸ hSuccClosed β (h ▸ Order.lt_succ β))
  have hLim : Order.IsSuccLimit lam :=
    ⟨not_isMin_iff.mpr ⟨0, lt_trans Ordinal.omega0_pos hOmLt⟩,
      fun β hcov => hcov.2 (Order.lt_succ β) (hSuccClosed β hcov.lt)⟩
  refine ⟨lam, hLim, hOmLt, ?_⟩
  ext x
  rw [show (x ∈ M) ↔ x ∈ { z : ZFSet.{u} | z ∈ M } from Iff.rfl, hMem x,
    mem_lStage_limit h0lam hns]
  exact exists_congr fun α => and_congr_left fun _ => (hOrdIff α).symm

/-- **Mostowski Condensation Lemma**: if `S : Set ZFSet` is a small extensional set (i.e. bounded
in a `ZFSet` `B`) with `S.Nonempty` and `Satisfies S axL`, then its Mostowski collapse image
equals `{ z | z ∈ lStage lam }` for a limit ordinal `lam > Ordinal.omega0`. -/
theorem condensation_mostowski {S : Set ZFSet.{u}} {B : ZFSet.{u}} (hSB : ∀ x ∈ S, x ∈ B)
    (hExt : IsExtensionalIn S) (hne : S.Nonempty) (hAx : Satisfies S axL.{u}) :
    ∃ lam : Ordinal.{u}, Order.IsSuccLimit lam ∧ Ordinal.omega0.{u} < lam ∧
      mostowskiCollapse S '' S = { z : ZFSet.{u} | z ∈ lStage lam } := by
  classical
  let SB : ZFSet.{u} := ZFSet.sep (fun x => x ∈ S) B
  let Mset : ZFSet.{u} := ZFSet.range (fun x : SB => mostowskiCollapse S x.val)
  have hMset : ∀ z, z ∈ Mset ↔ z ∈ mostowskiCollapse S '' S := fun z => by
    simp only [Mset, SB, ZFSet.mem_range, Subtype.exists, ZFSet.mem_sep, Set.mem_image]
    constructor
    · rintro ⟨x, ⟨_, hxS⟩, rfl⟩; exact ⟨x, hxS, rfl⟩
    · rintro ⟨x, hxS, rfl⟩; exact ⟨x, ⟨hSB x hxS, hxS⟩, rfl⟩
  have hTrans : ZFSet.IsTransitive Mset := fun x hx y hyx =>
    (hMset y).mpr (isTransitiveClass_mostowskiCollapse_image S ((hMset x).mp hx) hyx)
  have h0M : (∅ : ZFSet.{u}) ∈ Mset := by
    obtain ⟨x₀, hx₀⟩ := hne
    have hMne : { z : ZFSet.{u} | z ∈ Mset }.Nonempty :=
      ⟨mostowskiCollapse S x₀, (hMset _).mpr ⟨x₀, hx₀, rfl⟩⟩
    let m := ZFSet.mem_wf.min { z : ZFSet.{u} | z ∈ Mset } hMne
    have hmM : m ∈ Mset := ZFSet.mem_wf.min_mem { z : ZFSet.{u} | z ∈ Mset } hMne
    have hm0 : m = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hzm
      exact ZFSet.mem_wf.not_lt_min { z : ZFSet.{u} | z ∈ Mset } (hTrans m hmM hzm) hzm
    exact hm0 ▸ hmM
  have hSatM : Satisfies { z : ZFSet.{u} | z ∈ Mset } axL.{u} := by
    have hEqSet : ({ z : ZFSet.{u} | z ∈ Mset } : Set ZFSet.{u}) = mostowskiCollapse S '' S :=
      Set.ext hMset
    rw [hEqSet]
    obtain ⟨x₀, hx₀⟩ := hne
    rw [← realize_of_isSentence isSentence_axL (fun _ => mostowskiCollapse S x₀)]
    rw [← realize_of_isSentence isSentence_axL (fun _ => x₀)] at hAx
    exact (realize_mostowskiCollapse_image hExt axL (fun _ => x₀) (fun _ => hx₀)).mpr hAx
  obtain ⟨lam, hLim, hOm, hEq⟩ := condensation_set hTrans h0M hSatM
  refine ⟨lam, hLim, hOm, Set.ext fun z => ?_⟩
  rw [← hMset, hEq]; rfl

/-! ### Reflection Theorem and `TransitiveModel constructibleClass` -/

/-- Every `ZFSet` membership subtype `{ x : ZFSet.{u} // x ∈ A }` is `Small.{u}`. -/
private theorem small_zfSet_mem (A : ZFSet.{u}) : Small.{u} { x : ZFSet.{u} // x ∈ A } := by
  induction A using Quotient.inductionOn with
  | _ p =>
    refine small_of_surjective (α := p.Type)
      (f := fun i => ⟨ZFSet.mk (p.Func i), ⟨i, PSet.Equiv.rfl⟩⟩) ?_
    rintro ⟨x, hx⟩
    induction x using Quotient.inductionOn with
    | _ q =>
      obtain ⟨i, hi⟩ := hx
      exact ⟨i, Subtype.ext (ZFSet.sound hi.symm)⟩

/-- Small-indexed strict ordinal supremum via `ZFSet.range` and `ZFSet.rank`. -/
private def ordSup {ι : Type*} [Small.{u} ι] (f : ι → Ordinal.{u}) : Ordinal.{u} :=
  (ZFSet.range (fun i : Shrink.{u} ι => (f ((equivShrink ι).symm i)).toZFSet)).rank

private theorem lt_ordSup {ι : Type*} [Small.{u} ι] (f : ι → Ordinal.{u}) (i : ι) :
    f i < ordSup f := by
  have hmem : (f i).toZFSet ∈
      ZFSet.range (fun j : Shrink.{u} ι => (f ((equivShrink ι).symm j)).toZFSet) :=
    ZFSet.mem_range.mpr ⟨equivShrink ι i, by simp only [Equiv.symm_apply_apply]⟩
  simpa only [ordSup, ZFSet.rank_range, Ordinal.rank_toZFSet, Order.succ_eq_add_one,
      Ordinal.lt_iSup_iff, Order.lt_add_one_iff] using ZFSet.rank_lt_of_mem hmem

private theorem le_of_lt_ordSup {ι : Type*} [Small.{u} ι] {f : ι → Ordinal.{u}} {γ : Ordinal.{u}}
    (h : γ < ordSup f) : ∃ i : ι, γ ≤ f i := by
  by_contra hnot
  push Not at hnot
  have hle : ordSup f ≤ γ := by
    rw [ordSup, ZFSet.rank_le_iff]
    intro y hy
    obtain ⟨j, rfl⟩ := ZFSet.mem_range.mp hy
    rw [toZFSet_rank_self]
    exact hnot ((equivShrink ι).symm j)
  exact not_lt_of_ge hle h

/-- The finite list of all subformulas of a `ZFFormula`. -/
def subformulas : ZFFormula → List ZFFormula
  | .mem i j => [.mem i j]
  | .eq i j => [.eq i j]
  | .not φ => .not φ :: subformulas φ
  | .and φ ψ => .and φ ψ :: (subformulas φ ++ subformulas ψ)
  | .ex φ => .ex φ :: subformulas φ

private theorem self_mem_subformulas (φ : ZFFormula) : φ ∈ subformulas φ := by
  cases φ <;> simp [subformulas]

private theorem subformulas_closed {φ ψ : ZFFormula} (h : ψ ∈ subformulas φ) :
    (∀ χ, ψ = .not χ → χ ∈ subformulas φ) ∧
    (∀ χ₁ χ₂, ψ = .and χ₁ χ₂ → χ₁ ∈ subformulas φ ∧ χ₂ ∈ subformulas φ) ∧
    (∀ χ, ψ = .ex χ → χ ∈ subformulas φ) := by
  induction φ with
  | mem i j => simp only [subformulas, List.mem_singleton] at h; subst h; simp only [reduceCtorEq,
      IsEmpty.forall_iff, implies_true, and_self]
  | eq i j => simp only [subformulas, List.mem_singleton] at h; subst h; simp only [reduceCtorEq,
      IsEmpty.forall_iff, implies_true, and_self]
  | not φ ih =>
    simp only [subformulas, List.mem_cons] at h
    rcases h with rfl | h
    · refine ⟨fun χ heq => ?_, fun _ _ heq => (by cases heq), fun _ heq => (by cases heq)⟩
      cases heq; exact List.mem_cons_of_mem _ (self_mem_subformulas φ)
    · have := ih h
      exact ⟨fun χ h' => List.mem_cons_of_mem _ (this.1 χ h'),
        fun χ₁ χ₂ h' => ⟨List.mem_cons_of_mem _ (this.2.1 χ₁ χ₂ h').1,
          List.mem_cons_of_mem _ (this.2.1 χ₁ χ₂ h').2⟩,
        fun χ h' => List.mem_cons_of_mem _ (this.2.2 χ h')⟩
  | and φ₁ φ₂ ih1 ih2 =>
    simp only [subformulas, List.mem_cons, List.mem_append] at h
    rcases h with rfl | h | h
    · refine ⟨fun _ heq => (by cases heq), fun χ₁ χ₂ heq => ?_, fun _ heq => (by cases heq)⟩
      cases heq
      exact ⟨List.mem_cons_of_mem _ (List.mem_append_left _ (self_mem_subformulas φ₁)),
        List.mem_cons_of_mem _ (List.mem_append_right _ (self_mem_subformulas φ₂))⟩
    · have := ih1 h
      exact ⟨fun χ h' => List.mem_cons_of_mem _ (List.mem_append_left _ (this.1 χ h')),
        fun χ₁ χ₂ h' => ⟨List.mem_cons_of_mem _ (List.mem_append_left _ (this.2.1 χ₁ χ₂ h').1),
          List.mem_cons_of_mem _ (List.mem_append_left _ (this.2.1 χ₁ χ₂ h').2)⟩,
        fun χ h' => List.mem_cons_of_mem _ (List.mem_append_left _ (this.2.2 χ h'))⟩
    · have := ih2 h
      exact ⟨fun χ h' => List.mem_cons_of_mem _ (List.mem_append_right _ (this.1 χ h')),
        fun χ₁ χ₂ h' => ⟨List.mem_cons_of_mem _ (List.mem_append_right _ (this.2.1 χ₁ χ₂ h').1),
          List.mem_cons_of_mem _ (List.mem_append_right _ (this.2.1 χ₁ χ₂ h').2)⟩,
        fun χ h' => List.mem_cons_of_mem _ (List.mem_append_right _ (this.2.2 χ h'))⟩
  | ex φ ih =>
    simp only [subformulas, List.mem_cons] at h
    rcases h with rfl | h
    · refine ⟨fun _ heq => (by cases heq), fun _ _ heq => (by cases heq), fun χ heq => ?_⟩
      cases heq; exact List.mem_cons_of_mem _ (self_mem_subformulas φ)
    · have := ih h
      exact ⟨fun χ h' => List.mem_cons_of_mem _ (this.1 χ h'),
        fun χ₁ χ₂ h' => ⟨List.mem_cons_of_mem _ (this.2.1 χ₁ χ₂ h').1,
          List.mem_cons_of_mem _ (this.2.1 χ₁ χ₂ h').2⟩,
        fun χ h' => List.mem_cons_of_mem _ (this.2.2 χ h')⟩

/-- **Lévy–Montague Reflection Theorem for `constructibleClass`**: for any `φ : ZFFormula` and
initial ordinal `α₀`, there exists `β ≥ α₀` such that `lStage β` reflects `φ` (and all its
subformulas) relative to `constructibleClass`. -/
theorem reflect_constructibleClass (φ : ZFFormula) (α₀ : Ordinal.{u}) :
    ∃ β : Ordinal.{u}, α₀ ≤ β ∧ (∅ : ZFSet.{u}) ∈ lStage β ∧
      ∀ ψ ∈ subformulas φ, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ lStage β) →
        (Realize { z : ZFSet.{u} | z ∈ lStage β } ψ ρ ↔
          Realize constructibleClass.{u} ψ ρ) := by
  classical
  let witnessOrd : ZFFormula → ZFSet.{u} → Ordinal.{u} := fun ψ s =>
    if h : ∃ x ∈ constructibleClass.{u},
        Realize constructibleClass.{u} ψ (envCons x (envOfFinSeq s))
    then Order.succ h.choose_spec.1.choose
    else 0
  let step : Ordinal.{u} → Ordinal.{u} := fun δ =>
    haveI : Small.{u} { s : ZFSet.{u} // s ∈ finSeqs (lStage δ) } :=
      small_zfSet_mem (finSeqs (lStage δ))
    max (Order.succ δ)
      (ordSup (fun p : { ψ // ψ ∈ subformulas φ } × { s : ZFSet.{u} // s ∈ finSeqs (lStage δ) } =>
        match p.1.val with
        | .ex χ => witnessOrd χ p.2.val
        | _ => 0))
  let seq : ℕ → Ordinal.{u} := fun n => Nat.rec (max α₀ 1) (fun _ d => step d) n
  have hMono : ∀ n, seq n < seq (n + 1) := fun n =>
    lt_of_lt_of_le (Order.lt_succ (seq n)) (le_max_left _ _)
  have hLe : ∀ m n, m ≤ n → seq m ≤ seq n := fun m n hmn => by
    induction hmn with
    | refl => exact le_rfl
    | step _ ih => exact le_trans ih (le_of_lt (hMono _))
  let β : Ordinal.{u} := ordSup seq
  have hSeqLt : ∀ n, seq n < β := fun n => lt_ordSup seq n
  have hα₀ : α₀ ≤ β := le_trans (le_max_left α₀ 1) (le_of_lt (hSeqLt 0))
  have h0β : (∅ : ZFSet.{u}) ∈ lStage β := by
    have h1 : (1 : Ordinal.{u}) ≤ β := le_trans (le_max_right α₀ 1) (le_of_lt (hSeqLt 0))
    exact lStage_mono h1
      (by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u}))
  have hLimMem : ∀ x ∈ lStage β, ∃ n : ℕ, x ∈ lStage (seq n) := by
    intro x hx
    have h0 : β ≠ 0 := ne_of_gt (lt_of_le_of_lt bot_le (hSeqLt 0))
    have hns : ∀ γ, β ≠ Order.succ γ := fun γ h => by
      have hlt : γ < β := h ▸ Order.lt_succ γ
      obtain ⟨n, hn⟩ := le_of_lt_ordSup hlt
      have h1 : Order.succ γ ≤ seq (n + 1) := Order.succ_le_of_lt (lt_of_le_of_lt hn (hMono n))
      exact not_lt_of_ge h1 (h ▸ hSeqLt (n + 1))
    obtain ⟨γ, hγ, hxγ⟩ := (mem_lStage_limit h0 hns).mp hx
    obtain ⟨n, hn⟩ := le_of_lt_ordSup hγ
    exact ⟨n, lStage_mono hn hxγ⟩
  refine ⟨β, hα₀, h0β, ?_⟩
  intro ψ
  induction ψ with
  | mem i j => intro _ _ _; rfl
  | eq i j => intro _ _ _; rfl
  | not χ ih =>
    intro hψ ρ hρ
    exact not_congr (ih ((subformulas_closed hψ).1 χ rfl) ρ hρ)
  | and χ₁ χ₂ ih1 ih2 =>
    intro hψ ρ hρ
    obtain ⟨h1, h2⟩ := (subformulas_closed hψ).2.1 χ₁ χ₂ rfl
    exact and_congr (ih1 h1 ρ hρ) (ih2 h2 ρ hρ)
  | ex χ ih =>
    intro hψ ρ hρ
    have hχSub : χ ∈ subformulas φ := (subformulas_closed hψ).2.2 χ rfl
    rw [realize_ex, realize_ex]
    constructor
    · rintro ⟨x, hxβ, hR⟩
      have hρ' : ∀ i, envCons x ρ i ∈ lStage β := fun i => by cases i <;> [exact hxβ; exact hρ _]
      exact ⟨x, ⟨β, hxβ⟩, (ih hχSub _ hρ').mp hR⟩
    · rintro ⟨x, hxL, hR⟩
      have hFinStage : ∀ k : ℕ, ∃ n : ℕ, ∀ i < k, ρ i ∈ lStage (seq n) := by
        intro k; induction k with
        | zero => exact ⟨0, fun _ hi => (Nat.not_lt_zero _ hi).elim⟩
        | succ k ihk =>
          obtain ⟨n₁, hn₁⟩ := ihk
          obtain ⟨n₂, hn₂⟩ := hLimMem (ρ k) (hρ k)
          refine ⟨max n₁ n₂, fun i hi => ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
          · exact lStage_mono (hLe _ _ (le_max_left n₁ n₂)) (hn₁ i hlt)
          · exact lStage_mono (hLe _ _ (le_max_right n₁ n₂)) hn₂
      obtain ⟨n, hn⟩ := hFinStage (ZFFormula.ex χ).freeBound
      let l : List ZFSet.{u} := (List.range (ZFFormula.ex χ).freeBound).map ρ
      have hl : ∀ z ∈ l, z ∈ lStage (seq n) := by
        intro z hz
        obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hz
        exact hn i (List.mem_range.mp hi)
      obtain ⟨s, hsF, hsEq⟩ := exists_finSeq_of_list l hl
      have hEnvAgree : ∀ i < (ZFFormula.ex χ).freeBound, envOfFinSeq s i = ρ i := fun i hi => by
        rw [hsEq i]
        have hiLen : i < l.length := by simp only [List.length_map, List.length_range, hi, l]
        rw [list_getD_eq_getElem l ∅ hiLen]
        simp only [List.getElem_map, List.getElem_range, l]
      have hExS : ∃ y ∈ constructibleClass.{u},
          Realize constructibleClass.{u} χ (envCons y (envOfFinSeq s)) := by
        refine ⟨x, hxL, (realize_congr fun i hi => ?_).mp hR⟩
        cases i with
        | zero => rfl
        | succ i =>
          exact (hEnvAgree i (by simp only [ZFFormula.freeBound]; omega)).symm
      let y := hExS.choose
      have hySpec := hExS.choose_spec
      have hyOrd : witnessOrd χ s < seq (n + 1) := by
        have : Small.{u} { s : ZFSet.{u} // s ∈ finSeqs (lStage (seq n)) } :=
          small_zfSet_mem (finSeqs (lStage (seq n)))
        let fSup : { ψ // ψ ∈ subformulas φ } ×
            { s : ZFSet.{u} // s ∈ finSeqs (lStage (seq n)) } → Ordinal.{u} := fun p =>
          match p.1.val with | .ex χ' => witnessOrd χ' p.2.val | _ => 0
        have hSup : witnessOrd χ s < ordSup fSup :=
          lt_ordSup fSup (⟨.ex χ, hψ⟩, ⟨s, hsF⟩)
        exact lt_of_lt_of_le hSup (le_max_right _ _)
      have hyIn : y ∈ lStage β := by
        have hW : witnessOrd χ s = Order.succ hySpec.1.choose := by
          dsimp only [witnessOrd]; split_ifs; rfl
        have hlt : hySpec.1.choose < β :=
          lt_trans (Order.lt_succ _) (lt_trans (hW ▸ hyOrd) (hSeqLt (n + 1)))
        exact lStage_mono (le_of_lt hlt) hySpec.1.choose_spec
      have hRy : Realize constructibleClass.{u} χ (envCons y ρ) := by
        refine (realize_congr fun i hi => ?_).mp hySpec.2
        cases i with
        | zero => rfl
        | succ i => exact hEnvAgree i (by simp only [ZFFormula.freeBound]; omega)
      have hρ' : ∀ i, envCons y ρ i ∈ lStage β := fun i => by cases i <;> [exact hyIn; exact hρ _]
      exact ⟨y, hyIn, (ih hχSub _ hρ').mpr hRy⟩

private theorem separation_constructibleClass (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ constructibleClass.{u}) {a : ZFSet.{u}} (ha : a ∈ constructibleClass.{u}) :
    ∃ b ∈ constructibleClass.{u}, ∀ x : ZFSet.{u},
      x ∈ b ↔ x ∈ a ∧ Realize constructibleClass.{u} φ (envCons x ρ) := by
  obtain ⟨α₀, ha₀⟩ := ha
  have hFinStage : ∀ k : ℕ, ∃ γ : Ordinal.{u}, α₀ ≤ γ ∧ ∀ i < k, ρ i ∈ lStage γ := by
    intro k; induction k with
    | zero => exact ⟨α₀, le_rfl, fun _ hi => (Nat.not_lt_zero _ hi).elim⟩
    | succ k ihk =>
      obtain ⟨γ₁, hα₁, hγ₁⟩ := ihk
      obtain ⟨γ₂, hγ₂⟩ := hρ k
      refine ⟨max γ₁ γ₂, le_trans hα₁ (le_max_left _ _), fun i hi => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact lStage_mono (le_max_left _ _) (hγ₁ i hlt)
      · exact lStage_mono (le_max_right _ _) hγ₂
  obtain ⟨γ₀, hα₀γ₀, hρFin⟩ := hFinStage φ.freeBound
  obtain ⟨β, hγ₀β, h0β, hRefl⟩ := reflect_constructibleClass φ γ₀
  let l : List ZFSet.{u} := a :: (List.range φ.freeBound).map ρ
  have hl : ∀ z ∈ l, z ∈ lStage β := by
    intro z hz
    rcases List.mem_cons.mp hz with rfl | hz'
    · exact lStage_mono (le_trans hα₀γ₀ hγ₀β) ha₀
    · obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hz'
      exact lStage_mono hγ₀β (hρFin i (List.mem_range.mp hi))
  let b := ZFSet.sep (fun x => Realize constructibleClass.{u} φ (envCons x ρ)) a
  have hbSub : b ⊆ lStage β := fun x hx =>
    isTransitive_lStage β _ (lStage_mono (le_trans hα₀γ₀ hγ₀β) ha₀) (ZFSet.mem_sep.mp hx).1
  let ψ : ZFFormula := (ZFFormula.mem 0 1).and (φ.reindex (fun | 0 => 0 | i + 1 => i + 2))
  refine ⟨b, ⟨Order.succ β, ?_⟩, fun x => ZFSet.mem_sep⟩
  rw [lStage_succ]
  refine mem_defPowerset_of_list hbSub ψ l hl fun x hxβ => ?_
  rw [ZFSet.mem_sep]
  dsimp only [ψ]
  rw [realize_and, realize_mem, realize_reindex, envCons_zero, envCons_succ]
  have hl0 : envOfList l 0 = a := rfl
  rw [hl0]
  refine and_congr_right fun _ => ?_
  let σ : ℕ → ZFSet.{u} := fun i => if i < φ.freeBound then ρ i else ∅
  have hσβ : ∀ i, envCons x σ i ∈ lStage β := fun i => by
    cases i with
    | zero => exact hxβ
    | succ i =>
      simp only [envCons_succ, σ]
      split_ifs with hi
      · exact lStage_mono hγ₀β (hρFin i hi)
      · exact h0β
  have hCongrL : Realize constructibleClass.{u} φ (envCons x ρ) ↔
      Realize constructibleClass.{u} φ (envCons x σ) :=
    realize_congr fun i hi => by
      cases i with
      | zero => rfl
      | succ i => simp only [envCons_succ, σ]; split_ifs <;> [rfl; omega]
  have hCongrB : Realize { z : ZFSet.{u} | z ∈ lStage β } φ
        (envCons x (envOfList l) ∘ fun | 0 => 0 | i + 1 => i + 2) ↔
      Realize { z : ZFSet.{u} | z ∈ lStage β } φ (envCons x σ) :=
    realize_congr fun i hi => by
      cases i with
      | zero => rfl
      | succ i =>
        have hi' : i < φ.freeBound := by omega
        simp only [Function.comp, envCons_succ, envOfList, σ, l]
        split_ifs
        have hLen : i < ((List.range φ.freeBound).map ρ).length := by simpa only [List.length_map,
            List.length_range]
        rw [List.getD_cons_succ, list_getD_eq_getElem _ ∅ hLen]; simp only [List.getElem_map,
            List.getElem_range]
  rw [hCongrL, hCongrB]
  exact (hRefl φ (self_mem_subformulas φ) (envCons x σ) hσβ).symm

private theorem collection_constructibleClass (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    {a : ZFSet.{u}}
    (hEx : ∀ x ∈ a, ∃ y ∈ constructibleClass.{u},
      Realize constructibleClass.{u} φ (envCons x (envCons y ρ))) :
    ∃ b ∈ constructibleClass.{u}, ∀ x ∈ a, ∃ y ∈ b,
      Realize constructibleClass.{u} φ (envCons x (envCons y ρ)) := by
  classical
  have : Small.{u} { x : ZFSet.{u} // x ∈ a } := small_zfSet_mem a
  let γ : Ordinal.{u} :=
    ordSup (fun x : { x : ZFSet.{u} // x ∈ a } => (hEx x.val x.prop).choose_spec.1.choose)
  refine ⟨lStage γ, ⟨Order.succ γ, lStage_mem_lStage_succ γ⟩, fun x hx => ?_⟩
  let y := (hEx x hx).choose
  have hySpec := (hEx x hx).choose_spec
  exact ⟨y, lStage_mono (le_of_lt (lt_ordSup _ ⟨x, hx⟩)) hySpec.1.choose_spec, hySpec.2⟩

/-- Partial order-isomorphism from a downward-closed subset of `(a, R)` to ordinals,
used to prove `TransitiveModel.choice` inside `constructibleClass`. -/
private def PartialIso (a R p : ZFSet.{u}) : Prop :=
  IsFunction p ∧
  (∀ x ∈ dom p, x ∈ a) ∧
  (∀ x ∈ dom p, ∀ y ∈ a, ZFSet.pair y x ∈ R → y ∈ dom p) ∧
  (∀ x ∈ dom p, ∀ v ∈ ran p, ZFSet.pair x v ∈ p →
    (∀ z ∈ v, ∃ y ∈ a, ZFSet.pair y x ∈ R ∧ ZFSet.pair y z ∈ p) ∧
    (∀ y ∈ a, ZFSet.pair y x ∈ R → ∀ z ∈ ran p, ZFSet.pair y z ∈ p → z ∈ v))

private theorem pureDelta0_partialIso (a R p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => PartialIso (ρ a) (ρ R) (ρ p)) := by
  have hFunc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFunction (ρ p)) :=
    ((PureDelta0.ball p (PureDelta0.bex_pair 0 (PureDelta0.eq 0 0))).and
      (PureDelta0.ball_pair_mem p (PureDelta0.ball_pair_mem (p + 2)
        (((PureDelta0.eq 3 1).imp (PureDelta0.eq 2 0)))))).of_iff fun ρ => by
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨fun q hq => by obtain ⟨x, y, h, _⟩ := h1 q hq; exact ⟨x, y, h⟩,
          fun x y z hxy hxz => h2 x y hxy x z hxz rfl⟩
      · rintro ⟨h1, h2⟩
        exact ⟨fun q hq => by obtain ⟨x, y, h⟩ := h1 q hq; exact ⟨x, y, h, rfl⟩,
          fun x y hxy x' z hxz hxx' => by
            simp only [envCons_zero, envCons_succ] at hxx' ⊢
            exact h2 x y z hxy (hxx' ▸ hxz)⟩
  have hDomSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ x ∈ dom (ρ p), x ∈ ρ a) :=
    (PureDelta0.ball_pair_mem p (PureDelta0.mem 1 (a + 2))).of_iff fun ρ =>
      ⟨fun h x hx => by obtain ⟨y, hxy⟩ := mem_dom.mp hx; exact h x y hxy,
       fun h x y hxy => h x (mem_dom.mpr ⟨y, hxy⟩)⟩
  have hDown : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ x ∈ dom (ρ p), ∀ y ∈ ρ a, ZFSet.pair y x ∈ ρ R → y ∈ dom (ρ p)) :=
    (PureDelta0.ball_pair_mem p (PureDelta0.ball (a + 2)
      ((PureDelta0.pair_mem 0 2 (R + 3)).imp
        (PureDelta0.bex_pair_mem (p + 3) (PureDelta0.eq 1 2))))).of_iff fun ρ => by
      constructor
      · intro h x hx y hya hyx
        obtain ⟨v, hxv⟩ := mem_dom.mp hx
        obtain ⟨y', w, hyw, hy'⟩ := h x v hxv y hya hyx
        simp only [envCons_zero, envCons_succ] at hy'
        exact mem_dom.mpr ⟨w, hy' ▸ hyw⟩
      · intro h x v hxv y hya hyx
        obtain ⟨w, hyw⟩ := mem_dom.mp (h x (mem_dom.mpr ⟨v, hxv⟩) y hya hyx)
        exact ⟨y, w, hyw, rfl⟩
  have hVal : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ x ∈ dom (ρ p), ∀ v ∈ ran (ρ p), ZFSet.pair x v ∈ ρ p →
        (∀ z ∈ v, ∃ y ∈ ρ a, ZFSet.pair y x ∈ ρ R ∧ ZFSet.pair y z ∈ ρ p) ∧
        (∀ y ∈ ρ a, ZFSet.pair y x ∈ ρ R → ∀ z ∈ ran (ρ p), ZFSet.pair y z ∈ ρ p → z ∈ v)) :=
    (PureDelta0.ball_pair_mem p
      ((PureDelta0.ball 0 (PureDelta0.bex (a + 3)
        ((PureDelta0.pair_mem 0 3 (R + 4)).and (PureDelta0.pair_mem 0 1 (p + 4))))).and
       (PureDelta0.ball (a + 2) ((PureDelta0.pair_mem 0 2 (R + 3)).imp
        (PureDelta0.ball_ran (p + 3)
          ((PureDelta0.pair_mem 1 0 (p + 4)).imp (PureDelta0.mem 0 2))))))).of_iff fun ρ => by
      constructor
      · intro h x _ v _ hxv
        exact h x v hxv
      · intro h x v hxv
        exact h x (mem_dom.mpr ⟨v, hxv⟩) v (mem_ran.mpr ⟨x, hxv⟩) hxv
  exact hFunc.and (hDomSub.and (hDown.and hVal))

/-- Two `PartialIso a R` functions agree on their common domain when `R` is well-founded on `a`. -/
private theorem partialIso_agree {a R p₁ p₂ : ZFSet.{u}}
    (hWf : WellFounded (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R))
    (hp₁ : PartialIso a R p₁) (hp₂ : PartialIso a R p₂)
    {x : ZFSet.{u}} (hx₁ : x ∈ dom p₁) (hx₂ : x ∈ dom p₂)
    {v₁ v₂ : ZFSet.{u}} (hv₁ : ZFSet.pair x v₁ ∈ p₁) (hv₂ : ZFSet.pair x v₂ ∈ p₂) :
    v₁ = v₂ := by
  have hAll : ∀ (w : { z : ZFSet.{u} // z ∈ a }),
      w.val ∈ dom p₁ → w.val ∈ dom p₂ → ∀ v₁ v₂,
        ZFSet.pair w.val v₁ ∈ p₁ → ZFSet.pair w.val v₂ ∈ p₂ → v₁ = v₂ := fun w =>
    WellFounded.induction
      (C := fun w : { z : ZFSet.{u} // z ∈ a } =>
        w.val ∈ dom p₁ → w.val ∈ dom p₂ → ∀ v₁ v₂,
          ZFSet.pair w.val v₁ ∈ p₁ → ZFSet.pair w.val v₂ ∈ p₂ → v₁ = v₂)
      hWf w fun w ih hw₁ hw₂ v₁ v₂ hv₁ hv₂ => by
        have h1 := hp₁.2.2.2 w.val hw₁ v₁ (mem_ran.mpr ⟨w.val, hv₁⟩) hv₁
        have h2 := hp₂.2.2.2 w.val hw₂ v₂ (mem_ran.mpr ⟨w.val, hv₂⟩) hv₂
        ext z
        constructor
        · intro hzv₁
          obtain ⟨y, hya, hyw, hyz⟩ := h1.1 z hzv₁
          have hy1 : y ∈ dom p₁ := mem_dom.mpr ⟨z, hyz⟩
          have hy2 : y ∈ dom p₂ := hp₂.2.2.1 w.val hw₂ y hya hyw
          obtain ⟨z', hyz'⟩ := mem_dom.mp hy2
          have heq : z = z' := ih ⟨y, hya⟩ hyw hy1 hy2 z z' hyz hyz'
          exact h2.2 y hya hyw z (mem_ran.mpr ⟨y, heq ▸ hyz'⟩) (heq ▸ hyz')
        · intro hzv₂
          obtain ⟨y, hya, hyw, hyz⟩ := h2.1 z hzv₂
          have hy2 : y ∈ dom p₂ := mem_dom.mpr ⟨z, hyz⟩
          have hy1 : y ∈ dom p₁ := hp₁.2.2.1 w.val hw₁ y hya hyw
          obtain ⟨z', hyz'⟩ := mem_dom.mp hy1
          have heq : z' = z := ih ⟨y, hya⟩ hyw hy1 hy2 z' z hyz' hyz
          exact h1.2 y hya hyw z (mem_ran.mpr ⟨y, heq ▸ hyz'⟩) (heq ▸ hyz')
  exact hAll ⟨x, hp₁.2.1 x hx₁⟩ hx₁ hx₂ v₁ v₂ hv₁ hv₂

/-- Union of all `PartialIso a R` members of a set `B ∈ constructibleClass`. -/
private theorem partialIso_sUnion_in_L {a R B : ZFSet.{u}}
    (haL : a ∈ constructibleClass.{u}) (hRL : R ∈ constructibleClass.{u})
    (hBL : B ∈ constructibleClass.{u})
    (hWf : WellFounded (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R)) :
    ∃ U ∈ constructibleClass.{u}, PartialIso a R U ∧
      ∀ p ∈ B, PartialIso a R p → p ⊆ U := by
  have h0L : (∅ : ZFSet.{u}) ∈ constructibleClass.{u} :=
    ⟨1, by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩
  obtain ⟨φPI, hφPI⟩ := (pureDelta0_partialIso.{u} 1 2 0).toPureFormula
  obtain ⟨B', hB'L, hB'⟩ := separation_constructibleClass φPI (envOfList [a, R])
    (fun i => by rcases i with _ | _ | i <;> [exact haL; exact hRL; exact h0L]) hBL
  have hB'Iff : ∀ p, p ∈ B' ↔ p ∈ B ∧ PartialIso a R p := fun p => by
    rw [hB' p]
    refine and_congr_right fun hpB => ?_
    have hρL : ∀ i, envCons p (envOfList [a, R]) i ∈ constructibleClass.{u} := fun i => by
      rcases i with _ | _ | _ | i
      · exact isTransitiveClass_constructibleClass hBL hpB
      · exact haL
      · exact hRL
      · exact h0L
    simpa [envOfList] using hφPI constructibleClass.{u} isTransitiveClass_constructibleClass
      (envCons p (envOfList [a, R])) hρL
  obtain ⟨γ, hB'γ⟩ := hB'L
  refine ⟨ZFSet.sUnion B', ⟨Order.succ γ, sUnion_mem_lStage_succ hB'γ⟩,
    ⟨⟨fun q hq => ?_, fun x v₁ v₂ h1 h2 => ?_⟩,
      fun x hx => ?_, fun x hx y hya hyx => ?_, fun x hx v _ hxv => ⟨?_, ?_⟩⟩,
    fun p hpB hpI q hqp => ZFSet.mem_sUnion.mpr ⟨p, (hB'Iff p).mpr ⟨hpB, hpI⟩, hqp⟩⟩
  · obtain ⟨p, hpB', hqp⟩ := ZFSet.mem_sUnion.mp hq
    exact ((hB'Iff p).mp hpB').2.1.1 q hqp
  · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
    obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
    exact partialIso_agree hWf ((hB'Iff p₁).mp hp₁).2 ((hB'Iff p₂).mp hp₂).2
      (mem_dom.mpr ⟨v₁, h1'⟩) (mem_dom.mpr ⟨v₂, h2'⟩) h1' h2'
  · obtain ⟨v, hxv⟩ := mem_dom.mp hx
    obtain ⟨p, hpB', hxv'⟩ := ZFSet.mem_sUnion.mp hxv
    exact ((hB'Iff p).mp hpB').2.2.1 x (mem_dom.mpr ⟨v, hxv'⟩)
  · obtain ⟨v, hxv⟩ := mem_dom.mp hx
    obtain ⟨p, hpB', hxv'⟩ := ZFSet.mem_sUnion.mp hxv
    obtain ⟨w, hyw⟩ := mem_dom.mp
      (((hB'Iff p).mp hpB').2.2.2.1 x (mem_dom.mpr ⟨v, hxv'⟩) y hya hyx)
    exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨p, hpB', hyw⟩⟩
  · intro z hzv
    obtain ⟨p, hpB', hxv'⟩ := ZFSet.mem_sUnion.mp hxv
    have hpI := ((hB'Iff p).mp hpB').2
    obtain ⟨y, hya, hyx, hyz⟩ :=
      (hpI.2.2.2 x (mem_dom.mpr ⟨v, hxv'⟩) v (mem_ran.mpr ⟨x, hxv'⟩) hxv').1 z hzv
    exact ⟨y, hya, hyx, ZFSet.mem_sUnion.mpr ⟨p, hpB', hyz⟩⟩
  · intro y hya hyx z _ hyz
    obtain ⟨p₁, hp₁, hxv'⟩ := ZFSet.mem_sUnion.mp hxv
    obtain ⟨p₂, hp₂, hyz'⟩ := ZFSet.mem_sUnion.mp hyz
    have hp₁I := ((hB'Iff p₁).mp hp₁).2
    have hp₂I := ((hB'Iff p₂).mp hp₂).2
    have hy1 : y ∈ dom p₁ := hp₁I.2.2.1 x (mem_dom.mpr ⟨v, hxv'⟩) y hya hyx
    obtain ⟨z', hyz1⟩ := mem_dom.mp hy1
    have hzz' : z' = z := partialIso_agree hWf hp₁I hp₂I hy1 (mem_dom.mpr ⟨z, hyz'⟩) hyz1 hyz'
    exact (hp₁I.2.2.2 x (mem_dom.mpr ⟨v, hxv'⟩) v (mem_ran.mpr ⟨x, hxv'⟩) hxv').2 y hya hyx z
      (mem_ran.mpr ⟨y, hzz' ▸ hyz1⟩) (hzz' ▸ hyz1)

/-- Existence of a full `PartialIso a R` function in `constructibleClass` with `dom g = a`. -/
private theorem exists_global_partialIso_in_L {δ : Ordinal.{u}} {a : ZFSet.{u}}
    (haδ : a ∈ lStage δ) :
    ∃ g ∈ constructibleClass.{u}, PartialIso a (lOrder δ) g ∧ ∀ x ∈ a, x ∈ dom g := by
  let R := lOrder δ
  have haL : a ∈ constructibleClass.{u} := ⟨δ, haδ⟩
  have hRL : R ∈ constructibleClass.{u} := ⟨_, lOrder_mem_lStage δ⟩
  have h0L : (∅ : ZFSet.{u}) ∈ constructibleClass.{u} :=
    ⟨1, by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩
  have hUp : ∀ x ∈ constructibleClass.{u}, ∀ y ∈ constructibleClass.{u},
      ({x, y} : ZFSet.{u}) ∈ constructibleClass.{u} := fun _ ⟨α, hx⟩ _ ⟨β, hy⟩ =>
    ⟨Order.succ (max α β), upair_mem_lStage_succ
      (lStage_mono (le_max_left _ _) hx) (lStage_mono (le_max_right _ _) hy)⟩
  have hUn : ∀ x ∈ constructibleClass.{u}, ZFSet.sUnion x ∈ constructibleClass.{u} :=
    fun _ ⟨α, hx⟩ => ⟨Order.succ α, sUnion_mem_lStage_succ hx⟩
  have hWO : IsStrictWellOrder (lStage δ) R := (lOrder_props δ).1
  have haSub : a ⊆ lStage δ := fun z hz => isTransitive_lStage δ _ haδ hz
  have hWf : WellFounded (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R) := by
    refine ⟨fun x => ?_⟩
    have hAcc := hWO.2.2.2.2.apply ⟨x.val, haSub x.prop⟩
    suffices ∀ (w : { z : ZFSet.{u} // z ∈ lStage δ }),
        Acc (fun u v : { z : ZFSet.{u} // z ∈ lStage δ } => ZFSet.pair u.val v.val ∈ R) w →
        ∀ (hw : w.val ∈ a),
          Acc (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R) ⟨w.val, hw⟩ from
      this ⟨x.val, haSub x.prop⟩ hAcc x.prop
    intro w hacc; induction hacc with
    | intro w _ ih => intro hw; exact ⟨_, fun y hy => ih ⟨y.val, haSub y.prop⟩ hy y.prop⟩
  have hCollFormula : ∃ ψ : ZFFormula, ∀ x ∈ constructibleClass.{u}, ∀ p ∈ constructibleClass.{u},
      Realize constructibleClass.{u} ψ (envCons x (envCons p (envOfList [a, R]))) ↔
        (PartialIso a R p ∧ x ∈ dom p) := by
    have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        PartialIso (ρ 2) (ρ 3) (ρ 1) ∧ ∃ v ∈ ran (ρ 1), ZFSet.pair (ρ 0) v ∈ ρ 1) :=
      (pureDelta0_partialIso 2 3 1).and (PureDelta0.bex_ran 1 (PureDelta0.pair_mem 1 0 2))
    obtain ⟨ψ, hψ⟩ := hP.toPureFormula
    refine ⟨ψ, fun x hxL p hpL => ?_⟩
    have hρL : ∀ i, envCons x (envCons p (envOfList [a, R])) i ∈ constructibleClass.{u} :=
      fun i => by
        rcases i with _ | _ | _ | _ | i <;> [exact hxL; exact hpL; exact haL; exact hRL; exact h0L]
    rw [hψ constructibleClass.{u} isTransitiveClass_constructibleClass _ hρL]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
      List.getElem?_cons_succ, Option.getD_some, mem_dom]
    exact and_congr_right fun _ =>
      ⟨fun ⟨v, _, hxv⟩ => ⟨v, hxv⟩, fun ⟨v, hxv⟩ => ⟨v, mem_ran.mpr ⟨x, hxv⟩, hxv⟩⟩
  obtain ⟨ψPI, hψPI⟩ := hCollFormula
  have hExAt : ∀ (w : { z : ZFSet.{u} // z ∈ a }),
      ∃ p ∈ constructibleClass.{u}, PartialIso a R p ∧ w.val ∈ dom p := fun w =>
    WellFounded.induction
      (C := fun w : { z : ZFSet.{u} // z ∈ a } =>
        ∃ p ∈ constructibleClass.{u}, PartialIso a R p ∧ w.val ∈ dom p)
      hWf w fun w ih => by
        obtain ⟨φLt, hφLt⟩ := (PureDelta0.pair_mem.{u} 0 1 2).toPureFormula
        obtain ⟨predW, hpredWL, hpredW⟩ := separation_constructibleClass φLt (envOfList [w.val, R])
          (fun i => by rcases i with _ | _ | i <;>
            [exact isTransitiveClass_constructibleClass haL w.prop; exact hRL; exact h0L]) haL
        have hpredIff : ∀ y, y ∈ predW ↔ y ∈ a ∧ ZFSet.pair y w.val ∈ R := fun y => by
          rw [hpredW y]
          refine and_congr_right fun hya => ?_
          have hρL : ∀ i, envCons y (envOfList [w.val, R]) i ∈ constructibleClass.{u} :=
            fun i => by rcases i with _ | _ | _ | i <;>
              [exact isTransitiveClass_constructibleClass haL hya;
               exact isTransitiveClass_constructibleClass haL w.prop; exact hRL; exact h0L]
          simpa [envOfList] using hφLt constructibleClass.{u} isTransitiveClass_constructibleClass
            (envCons y (envOfList [w.val, R])) hρL
        obtain ⟨B, hBL, hB⟩ := collection_constructibleClass ψPI (envOfList [a, R]) fun y hy => by
          obtain ⟨hya, hyw⟩ := (hpredIff y).mp hy
          obtain ⟨p, hpL, hpI, hyp⟩ := ih ⟨y, hya⟩ hyw
          exact ⟨p, hpL, (hψPI y (isTransitiveClass_constructibleClass haL hya) p hpL).mpr
            ⟨hpI, hyp⟩⟩
        obtain ⟨U, hUL, hUI, hUsub⟩ := partialIso_sUnion_in_L haL hRL hBL hWf
        have hPredSub : ∀ y ∈ a, ZFSet.pair y w.val ∈ R → y ∈ dom U := fun y hya hyw => by
          obtain ⟨p, hpB, hRp⟩ := hB y ((hpredIff y).mpr ⟨hya, hyw⟩)
          have hpL := isTransitiveClass_constructibleClass hBL hpB
          obtain ⟨hpI, hyp⟩ := (hψPI y (isTransitiveClass_constructibleClass haL hya) p hpL).mp hRp
          obtain ⟨v, hyv⟩ := mem_dom.mp hyp
          exact mem_dom.mpr ⟨v, hUsub p hpB hpI hyv⟩
        by_cases hwU : w.val ∈ dom U
        · exact ⟨U, hUL, hUI, hwU⟩
        · have hRanL : ran U ∈ constructibleClass.{u} := by
            obtain ⟨γ, hUγ⟩ := hUL
            have hSub : ran U ⊆ lStage γ := fun z hz => by
              obtain ⟨y, hyz⟩ := mem_ran.mp hz
              have hpair := isTransitive_lStage γ _ hUγ hyz
              exact isTransitive_lStage γ _
                (isTransitive_lStage γ _ hpair
                  (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
            have hEq : ran U = ZFSet.sep (fun z => z ∈ ran U) (lStage γ) := by
              ext z; rw [ZFSet.mem_sep]; exact ⟨fun h => ⟨hSub h, h⟩, And.right⟩
            rw [hEq]
            exact ⟨Order.succ γ, sep_mem_lStage_succ_of_pureDelta0 (PureDelta0.mem_ran 0 1) [U]
              (by simpa only [List.mem_cons, List.not_mem_nil, or_false, forall_eq] using hUγ)⟩
          obtain ⟨φξ, hφξ⟩ := (PureDelta0.bex.{u} 1 (PureDelta0.pair_mem 0 1 3)).toPureFormula
          obtain ⟨ξ, hξL, hξ⟩ := separation_constructibleClass φξ (envOfList [predW, U])
            (fun i => by rcases i with _ | _ | i <;> [exact hpredWL; exact hUL; exact h0L]) hRanL
          have hξIff : ∀ z, z ∈ ξ ↔ ∃ y ∈ a, ZFSet.pair y w.val ∈ R ∧ ZFSet.pair y z ∈ U := by
            intro z; rw [hξ z]
            constructor
            · rintro ⟨hzR, hΦ⟩
              have hρL : ∀ i, envCons z (envOfList [predW, U]) i ∈ constructibleClass.{u} :=
                fun i => by rcases i with _ | _ | _ | i <;>
                  [exact isTransitiveClass_constructibleClass hRanL hzR;
                   exact hpredWL; exact hUL; exact h0L]
              rw [hφξ constructibleClass.{u} isTransitiveClass_constructibleClass _ hρL] at hΦ
              obtain ⟨y, hyp, hyz⟩ := hΦ
              simp only [envCons_zero, envCons_succ, envOfList, List.getD,
                List.getElem?_cons_zero, List.getElem?_cons_succ, Option.getD_some] at hyp hyz
              obtain ⟨hya, hyw⟩ := (hpredIff y).mp hyp
              exact ⟨y, hya, hyw, hyz⟩
            · rintro ⟨y, hya, hyw, hyz⟩
              have hzR : z ∈ ran U := mem_ran.mpr ⟨y, hyz⟩
              refine ⟨hzR, ?_⟩
              have hρL : ∀ i, envCons z (envOfList [predW, U]) i ∈ constructibleClass.{u} :=
                fun i => by rcases i with _ | _ | _ | i <;>
                  [exact isTransitiveClass_constructibleClass hRanL hzR;
                   exact hpredWL; exact hUL; exact h0L]
              rw [hφξ constructibleClass.{u} isTransitiveClass_constructibleClass _ hρL]
              exact ⟨y, by simpa [envOfList] using (hpredIff y).mpr ⟨hya, hyw⟩,
                by simpa only [envOfList_cons, envCons_succ, envCons_zero] using hyz⟩
          let pNew := insert (ZFSet.pair w.val ξ) U
          have hpNewL : pNew ∈ constructibleClass.{u} :=
            insert_mem_of_closed hUp hUn
              (pair_mem_of_closed hUp (isTransitiveClass_constructibleClass haL w.prop) hξL) hUL
          refine ⟨pNew, hpNewL, ⟨⟨fun q hq => ?_, fun x v₁ v₂ h1 h2 => ?_⟩,
            fun x hx => ?_, fun x hx y hya hyx => ?_, fun x hx v _ hxv => ⟨?_, ?_⟩⟩,
            mem_dom.mpr ⟨ξ, ZFSet.mem_insert _ _⟩⟩
          · rcases ZFSet.mem_insert_iff.mp hq with rfl | hqU
            · exact ⟨w.val, ξ, rfl⟩
            · exact hUI.1.1 q hqU
          · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1U <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2U
            · exact (ZFSet.pair_inj.mp h1').2.trans (ZFSet.pair_inj.mp h2').2.symm
            · exact (hwU ((ZFSet.pair_inj.mp h1').1 ▸ mem_dom.mpr ⟨v₂, h2U⟩)).elim
            · exact (hwU ((ZFSet.pair_inj.mp h2').1 ▸ mem_dom.mpr ⟨v₁, h1U⟩)).elim
            · exact hUI.1.2 x v₁ v₂ h1U h2U
          · obtain ⟨v, hxv⟩ := mem_dom.mp hx
            rcases ZFSet.mem_insert_iff.mp hxv with hp | hxvU
            · exact (ZFSet.pair_inj.mp hp).1 ▸ w.prop
            · exact hUI.2.1 x (mem_dom.mpr ⟨v, hxvU⟩)
          · obtain ⟨v, hxv⟩ := mem_dom.mp hx
            rcases ZFSet.mem_insert_iff.mp hxv with hp | hxvU
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨z, hyz⟩ := mem_dom.mp (hPredSub y hya hyx)
              exact mem_dom.mpr ⟨z, ZFSet.mem_insert_of_mem _ hyz⟩
            · obtain ⟨z, hyz⟩ := mem_dom.mp (hUI.2.2.1 x (mem_dom.mpr ⟨v, hxvU⟩) y hya hyx)
              exact mem_dom.mpr ⟨z, ZFSet.mem_insert_of_mem _ hyz⟩
          · intro z hzv
            rcases ZFSet.mem_insert_iff.mp hxv with hp | hxvU
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨y, hya, hyw, hyz⟩ := (hξIff z).mp hzv
              exact ⟨y, hya, hyw, ZFSet.mem_insert_of_mem _ hyz⟩
            · obtain ⟨y, hya, hyx, hyz⟩ :=
                (hUI.2.2.2 x (mem_dom.mpr ⟨v, hxvU⟩) v (mem_ran.mpr ⟨x, hxvU⟩) hxvU).1 z hzv
              exact ⟨y, hya, hyx, ZFSet.mem_insert_of_mem _ hyz⟩
          · intro y hya hyx z _ hyz
            rcases ZFSet.mem_insert_iff.mp hxv with hp | hxvU
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              rcases ZFSet.mem_insert_iff.mp hyz with hyw | hyzU
              · exact (hWO.2.1 w.val (haSub w.prop) ((ZFSet.pair_inj.mp hyw).1 ▸ hyx)).elim
              · exact (hξIff z).mpr ⟨y, hya, hyx, hyzU⟩
            · rcases ZFSet.mem_insert_iff.mp hyz with hyw | hyzU
              · exfalso
                obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hyw
                exact hwU (hUI.2.2.1 x (mem_dom.mpr ⟨v, hxvU⟩) w.val hya hyx)
              · exact (hUI.2.2.2 x (mem_dom.mpr ⟨v, hxvU⟩) v (mem_ran.mpr ⟨x, hxvU⟩) hxvU).2
                  y hya hyx z (mem_ran.mpr ⟨y, hyzU⟩) hyzU
  obtain ⟨Ball, hBallL, hBall⟩ :=
    collection_constructibleClass ψPI (envOfList [a, R]) fun x hx => by
    obtain ⟨p, hpL, hpI, hxp⟩ := hExAt ⟨x, hx⟩
    exact ⟨p, hpL, (hψPI x (isTransitiveClass_constructibleClass haL hx) p hpL).mpr ⟨hpI, hxp⟩⟩
  obtain ⟨g, hgL, hgI, hgSub⟩ := partialIso_sUnion_in_L haL hRL hBallL hWf
  refine ⟨g, hgL, hgI, fun x hx => ?_⟩
  obtain ⟨p, hpB, hRp⟩ := hBall x hx
  have hpL := isTransitiveClass_constructibleClass hBallL hpB
  obtain ⟨hpI, hxp⟩ := (hψPI x (isTransitiveClass_constructibleClass haL hx) p hpL).mp hRp
  obtain ⟨v, hxv⟩ := mem_dom.mp hxp
  exact mem_dom.mpr ⟨v, hgSub p hpB hpI hxv⟩

/-- Axiom of Choice inside `constructibleClass`. -/
private theorem choice_constructibleClass {a : ZFSet.{u}} (ha : a ∈ constructibleClass.{u}) :
    ∃ α ∈ constructibleClass.{u}, ZFSet.IsOrdinal α ∧ ∃ f ∈ constructibleClass.{u},
      ZFSet.IsFunc α a f ∧ ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f := by
  obtain ⟨δ, haδ⟩ := ha
  let R := lOrder δ
  have hWO : IsStrictWellOrder (lStage δ) R := (lOrder_props δ).1
  have haSub : a ⊆ lStage δ := fun z hz => isTransitive_lStage δ _ haδ hz
  obtain ⟨g, hgL, hgI, hdomG⟩ := exists_global_partialIso_in_L haδ
  have hMono : ∀ x ∈ a, ∀ y ∈ a, ZFSet.pair y x ∈ R →
      ∀ u v, ZFSet.pair y u ∈ g → ZFSet.pair x v ∈ g → u ∈ v := fun x hx y hya hyx u v hyu hxv =>
    (hgI.2.2.2 x (hdomG x hx) v (mem_ran.mpr ⟨x, hxv⟩) hxv).2 y hya hyx u
      (mem_ran.mpr ⟨y, hyu⟩) hyu
  have hWf : WellFounded (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R) := by
    refine ⟨fun x => ?_⟩
    have hAcc := hWO.2.2.2.2.apply ⟨x.val, haSub x.prop⟩
    suffices ∀ (w : { z : ZFSet.{u} // z ∈ lStage δ }),
        Acc (fun u v : { z : ZFSet.{u} // z ∈ lStage δ } => ZFSet.pair u.val v.val ∈ R) w →
        ∀ (hw : w.val ∈ a),
          Acc (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R) ⟨w.val, hw⟩ from
      this ⟨x.val, haSub x.prop⟩ hAcc x.prop
    intro w hacc; induction hacc with
    | intro w _ ih => intro hw; exact ⟨_, fun y hy => ih ⟨y.val, haSub y.prop⟩ hy y.prop⟩
  have hValOrd : ∀ (w : { z : ZFSet.{u} // z ∈ a }),
      ∀ v, ZFSet.pair w.val v ∈ g → ZFSet.IsOrdinal v := fun w =>
    WellFounded.induction
      (C := fun w : { z : ZFSet.{u} // z ∈ a } => ∀ v, ZFSet.pair w.val v ∈ g → ZFSet.IsOrdinal v)
      hWf w fun w ih v hwv => by
        have hI := hgI.2.2.2 w.val (hdomG w.val w.prop) v (mem_ran.mpr ⟨w.val, hwv⟩) hwv
        rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
        refine ⟨fun u hu z hzu => ?_, fun u hu => ?_⟩
        · obtain ⟨y, hya, hyw, hyu⟩ := hI.1 u hu
          have hIy := hgI.2.2.2 y (hdomG y hya) u (mem_ran.mpr ⟨y, hyu⟩) hyu
          obtain ⟨y', hy'a, hy'y, hy'z⟩ := hIy.1 z hzu
          exact hI.2 y' hy'a
            (hWO.2.2.1 y' (haSub hy'a) y (haSub hya) w.val (haSub w.prop) hy'y hyw) z
            (mem_ran.mpr ⟨y', hy'z⟩) hy'z
        · obtain ⟨y, hya, hyw, hyu⟩ := hI.1 u hu
          exact ih ⟨y, hya⟩ hyw u hyu
  let α := ran g
  have hαL : α ∈ constructibleClass.{u} := by
    obtain ⟨γ, hgγ⟩ := hgL
    have hSub : α ⊆ lStage γ := fun z hz => by
      obtain ⟨y, hyz⟩ := mem_ran.mp hz
      have hpair := isTransitive_lStage γ _ hgγ hyz
      exact isTransitive_lStage γ _
        (isTransitive_lStage γ _ hpair (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have hEq : α = ZFSet.sep (fun z => z ∈ ran g) (lStage γ) := by
      ext z; rw [ZFSet.mem_sep]; exact ⟨fun h => ⟨hSub h, h⟩, And.right⟩
    rw [hEq]
    exact ⟨Order.succ γ, sep_mem_lStage_succ_of_pureDelta0 (PureDelta0.mem_ran 0 1) [g]
      (by simpa only [List.mem_cons, List.not_mem_nil, or_false, forall_eq] using hgγ)⟩
  have hαOrd : ZFSet.IsOrdinal α := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun u hu z hzu => ?_, fun u hu => ?_⟩
    · obtain ⟨x, hxu⟩ := mem_ran.mp hu
      have hxa := hgI.2.1 x (mem_dom.mpr ⟨u, hxu⟩)
      obtain ⟨y, _, _, hyz⟩ := (hgI.2.2.2 x (hdomG x hxa) u hu hxu).1 z hzu
      exact mem_ran.mpr ⟨y, hyz⟩
    · obtain ⟨x, hxu⟩ := mem_ran.mp hu
      have hxa := hgI.2.1 x (mem_dom.mpr ⟨u, hxu⟩)
      exact hValOrd ⟨x, hxa⟩ u hxu
  obtain ⟨γ₁, hαγ₁⟩ := hαL
  obtain ⟨γ₂, hgγ₂⟩ := hgL
  let γ := max (max δ γ₁) γ₂
  let f := ZFSet.sep (fun q => ∃ ξ y, q = ZFSet.pair ξ y ∧ ZFSet.pair y ξ ∈ g)
    (lStage (ordAddNat γ 2))
  have hfL : f ∈ constructibleClass.{u} :=
    ⟨ordAddNat γ 3, sep_mem_lStage_succ_of_pureDelta0
      (PureDelta0.bex_pair 0 (PureDelta0.pair_mem 0 1 3)) [g]
      (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
          exact hp ▸ lStage_mono
            (le_trans (le_max_right _ _) (ordAddNat_le_of_le (by omega : 0 ≤ 2))) hgγ₂)⟩
  have hfIff : ∀ q, q ∈ f ↔ ∃ ξ y, q = ZFSet.pair ξ y ∧ ZFSet.pair y ξ ∈ g := fun q => by
    simp only [f, ZFSet.mem_sep]
    refine ⟨And.right, fun h => ⟨?_, h⟩⟩
    obtain ⟨ξ, y, rfl, hyξ⟩ := h
    exact pair_mem_lStage_add_two
      (isTransitive_lStage γ _
        (lStage_mono (le_trans (le_max_right δ γ₁) (le_max_left _ _)) hαγ₁)
        (mem_ran.mpr ⟨y, hyξ⟩))
      (isTransitive_lStage γ _
        (lStage_mono (le_trans (le_max_left δ γ₁) (le_max_left _ _)) haδ)
        (hgI.2.1 y (mem_dom.mpr ⟨ξ, hyξ⟩)))
  refine ⟨α, ⟨γ₁, hαγ₁⟩, hαOrd, f, hfL, ⟨fun q hq => ?_, fun ξ hξ => ?_⟩, fun y hya => ?_⟩
  · obtain ⟨ξ, y, rfl, hyξ⟩ := (hfIff q).mp hq
    exact ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨y, hyξ⟩, hgI.2.1 y (mem_dom.mpr ⟨ξ, hyξ⟩)⟩
  · obtain ⟨y, hyξ⟩ := mem_ran.mp hξ
    have hya := hgI.2.1 y (mem_dom.mpr ⟨ξ, hyξ⟩)
    refine ⟨y, (hfIff _).mpr ⟨ξ, y, rfl, hyξ⟩, fun y' hy' => ?_⟩
    obtain ⟨ξ', y'', hp, hy''ξ'⟩ := (hfIff _).mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hy'a := hgI.2.1 y' (mem_dom.mpr ⟨ξ, hy''ξ'⟩)
    rcases hWO.2.2.2.1 y' (haSub hy'a) y (haSub hya) with hlt | rfl | hgt
    · exact (ZFSet.mem_irrefl ξ (hMono y hya y' hy'a hlt ξ ξ hy''ξ' hyξ)).elim
    · rfl
    · exact (ZFSet.mem_irrefl ξ (hMono y' hy'a y hya hgt ξ ξ hyξ hy''ξ')).elim
  · obtain ⟨ξ, hyξ⟩ := mem_dom.mp (hdomG y hya)
    exact ⟨ξ, mem_ran.mpr ⟨y, hyξ⟩, (hfIff _).mpr ⟨ξ, y, rfl, hyξ⟩⟩

/-- Gödel's constructible universe `constructibleClass` is a `TransitiveModel` of ZFC. -/
instance instTransitiveModelConstructibleClass : TransitiveModel constructibleClass.{u} where
  trans := isTransitiveClass_constructibleClass
  nonempty :=
    ⟨∅, ⟨1, by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩⟩
  upair_mem := fun _ _ ⟨α, hx⟩ ⟨β, hy⟩ =>
    ⟨Order.succ (max α β), upair_mem_lStage_succ
      (lStage_mono (le_max_left _ _) hx) (lStage_mono (le_max_right _ _) hy)⟩
  sUnion_mem := fun _ ⟨α, hx⟩ => ⟨Order.succ α, sUnion_mem_lStage_succ hx⟩
  omega_mem := ⟨Order.succ Ordinal.omega0, omega_mem_lStage_omega_succ⟩
  powerset := fun x ⟨α, hxα⟩ => by
    classical
    let p := ZFSet.sep (fun y => y ∈ constructibleClass.{u}) x.powerset
    have : Small.{u} { y : ZFSet.{u} // y ∈ p } := small_zfSet_mem p
    let γ : Ordinal.{u} :=
      max α (ordSup (fun y : { y : ZFSet.{u} // y ∈ p } => (ZFSet.mem_sep.mp y.prop).2.choose))
    have hpSub : p ⊆ lStage γ := fun y hy =>
      lStage_mono (le_trans (le_of_lt (lt_ordSup _ ⟨y, hy⟩)) (le_max_right α _))
        (ZFSet.mem_sep.mp hy).2.choose_spec
    have hpEq : p = ZFSet.sep (fun y => y ⊆ x) (lStage γ) := by
      ext y; simp only [p, ZFSet.mem_sep, ZFSet.mem_powerset]
      exact ⟨fun ⟨hyx, hyL⟩ => ⟨hpSub (ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr hyx, hyL⟩), hyx⟩,
        fun ⟨hyγ, hyx⟩ => ⟨hyx, ⟨γ, hyγ⟩⟩⟩
    refine ⟨p, ⟨Order.succ γ, ?_⟩, fun y => ?_⟩
    · rw [hpEq]
      exact sep_mem_lStage_succ_of_pureDelta0 (PureDelta0.subset 0 1) [x]
        (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            exact hz ▸ lStage_mono (le_max_left α _) hxα)
    · simp only [p, ZFSet.mem_sep, ZFSet.mem_powerset, and_comm]
  separation := fun φ ρ hρ _ ha => separation_constructibleClass φ ρ hρ ha
  collection := fun φ ρ _ _ _ hEx => collection_constructibleClass φ ρ hEx
  choice := fun _ ha => choice_constructibleClass ha

/-! ### Existence of a Countable Transitive Model of `ZFC + V = L` -/

section ConstructibleCTM

open FirstOrder FirstOrder.Language
open scoped Cardinal

/-- Subtype representing Gödel's constructible class `L` as a `setLang`-structure. -/
private abbrev LObj : Type (u + 1) := { x : ZFSet.{u} // x ∈ constructibleClass.{u} }

private instance instSetLangStructureLObj : setLang.Structure LObj.{u} where
  funMap f := Empty.elim f
  RelMap {n} r xs :=
    match n, r with
    | 2, () => (xs 0).val ∈ (xs 1).val

private theorem realize_varTerm_substructure_L {S : setLang.Substructure LObj.{u}}
    {m n i : ℕ} (hi : i < m + 1 + n)
    {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}}
    (hxs : ∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val.val)
    (hv : ∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val.val) :
    ((varTerm m n i).realize (Sum.elim v xs)).val.val = ρ i := by
  unfold varTerm
  split_ifs with h₁ h₂
  · simp only [Term.realize_var, Sum.elim_inr]
    exact (hxs i h₁).symm
  · simp only [Term.realize_var, Sum.elim_inl]
    exact (hv i (by omega) hi).symm
  · omega

private theorem realize_toBoundedFormula_substructure_L {S : setLang.Substructure LObj.{u}}
    {m : ℕ} :
    ∀ {n : ℕ} (φ : ZFFormula), φ.freeBound ≤ m + 1 + n →
      ∀ {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}},
      (∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val.val) →
      (∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val.val) →
      ((toBoundedFormula m n φ).Realize v xs ↔
        Realize (Subtype.val '' (S : Set LObj.{u})) φ ρ)
  | n, .mem i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i) ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j) ((le_max_right _ _).trans hbd)
    have hti := realize_varTerm_substructure_L (S := S) hi hxs hv
    have htj := realize_varTerm_substructure_L (S := S) hj hxs hv
    simp only [toBoundedFormula, BoundedFormula.realize_rel]
    change (((varTerm m n i).realize (Sum.elim v xs)).val.val ∈
        ((varTerm m n j).realize (Sum.elim v xs)).val.val) ↔ ρ i ∈ ρ j
    rw [hti, htj]
  | n, .eq i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i) ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j) ((le_max_right _ _).trans hbd)
    have hti := realize_varTerm_substructure_L (S := S) hi hxs hv
    have htj := realize_varTerm_substructure_L (S := S) hj hxs hv
    simp only [toBoundedFormula, BoundedFormula.realize_bdEqual]
    rw [show (((varTerm m n i).realize (Sum.elim v xs)) =
          ((varTerm m n j).realize (Sum.elim v xs))) ↔
        ((varTerm m n i).realize (Sum.elim v xs)).val.val =
          ((varTerm m n j).realize (Sum.elim v xs)).val.val from
      ⟨fun h => congrArg (fun x => x.val.val) h, fun h => Subtype.ext (Subtype.ext h)⟩,
      hti, htj]
    rfl
  | n, .not φ, hbd, v, xs, ρ, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_not, realize_not]
    exact not_congr (realize_toBoundedFormula_substructure_L φ hbd hxs hv)
  | n, .and φ ψ, hbd, v, xs, ρ, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_inf, realize_and]
    exact and_congr
      (realize_toBoundedFormula_substructure_L φ ((le_max_left _ _).trans hbd) hxs hv)
      (realize_toBoundedFormula_substructure_L ψ ((le_max_right _ _).trans hbd) hxs hv)
  | n, .ex φ, hbd, v, xs, ρ, hxs, hv => by
    have hbd' : φ.freeBound ≤ m + 1 + (n + 1) := by simp only [ZFFormula.freeBound] at hbd; omega
    simp only [toBoundedFormula, BoundedFormula.realize_ex, realize_ex]
    constructor
    · rintro ⟨a, ha⟩
      refine ⟨a.val.val, ⟨a.val, a.prop, rfl⟩,
        (realize_toBoundedFormula_substructure_L φ hbd' (v := v) (xs := Fin.snoc xs a)
          (ρ := envCons a.val.val ρ) ?_ ?_).mp ha⟩
      · intro j hj
        cases j with
        | zero => simp only [envCons_zero, Fin.snoc, add_tsub_cancel_right, tsub_zero,
            lt_self_iff_false, ↓reduceDIte, Nat.add_one_sub_one, Nat.sub_zero, cast_eq]
        | succ j =>
          have hj' : j < n := Nat.lt_of_succ_lt_succ hj
          have hidx : (⟨n - 1 - j, by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := rfl
          have hsub : n + 1 - 1 - (j + 1) = n - 1 - j := by omega
          simp only [envCons_succ, hsub, hidx, Fin.snoc_castSucc]
          exact hxs j hj'
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hsub : j + 1 - (n + 1) = j - n := by omega
          simp only [envCons_succ, hsub]
          exact hv j (by omega) (by omega)
    · rintro ⟨x, ⟨a, haS, rfl⟩, hR⟩
      refine ⟨⟨a, haS⟩,
        (realize_toBoundedFormula_substructure_L φ hbd' (v := v) (xs := Fin.snoc xs ⟨a, haS⟩)
          (ρ := envCons a.val ρ) ?_ ?_).mpr hR⟩
      · intro j hj
        cases j with
        | zero => simp only [envCons_zero, Fin.snoc, add_tsub_cancel_right, tsub_zero,
            lt_self_iff_false, ↓reduceDIte, Nat.add_one_sub_one, Nat.sub_zero, cast_eq]
        | succ j =>
          have hj' : j < n := Nat.lt_of_succ_lt_succ hj
          have hidx : (⟨n - 1 - j, by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := rfl
          have hsub : n + 1 - 1 - (j + 1) = n - 1 - j := by omega
          simp only [envCons_succ, hsub, hidx, Fin.snoc_castSucc]
          exact hxs j hj'
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hsub : j + 1 - (n + 1) = j - n := by omega
          simp only [envCons_succ, hsub]
          exact hv j (by omega) (by omega)

private theorem realize_elementarySubstructure_L (S : setLang.ElementarySubstructure LObj.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ Subtype.val '' (S : Set LObj.{u})) :
    Realize (Subtype.val '' (S : Set LObj.{u})) φ ρ ↔ Realize constructibleClass.{u} φ ρ := by
  let m := φ.freeBound
  let v : Fin (m + 1) → S := fun k =>
    ⟨(hρ k.val).choose, (hρ k.val).choose_spec.1⟩
  have hvS : ∀ j (_ : 0 ≤ j) (hj₂ : j < m + 1 + 0), ρ j = (v ⟨j - 0, by omega⟩).val.val :=
    fun j _ hj₂ => ((hρ j).choose_spec.2).symm
  have h1 := realize_toBoundedFormula_substructure_L (S := S.toSubstructure) (m := m) (n := 0)
    φ (by omega) (v := v) (xs := Fin.elim0) (ρ := ρ) (fun _ h => (Nat.not_lt_zero _ h).elim) hvS
  have hTop : Subtype.val '' ((⊤ : setLang.Substructure LObj.{u}) : Set LObj.{u}) =
      constructibleClass.{u} := by
    ext z; simp only [Set.mem_image, Substructure.coe_top, Set.mem_univ, true_and]
    exact ⟨fun ⟨a, ha⟩ => ha ▸ a.prop, fun hz => ⟨⟨z, hz⟩, rfl⟩⟩
  let vTop : Fin (m + 1) → (⊤ : setLang.Substructure LObj.{u}) := fun k => ⟨(v k).val, trivial⟩
  have h2 := realize_toBoundedFormula_substructure_L (S := (⊤ : setLang.Substructure LObj.{u}))
    (m := m) (n := 0) φ (by omega) (v := vTop) (xs := Fin.elim0) (ρ := ρ)
    (fun _ h => (Nat.not_lt_zero _ h).elim) hvS
  rw [hTop] at h2
  have hTop_eq : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ v) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize vTop Fin.elim0 := by
    change Formula.Realize (toBoundedFormula m 0 φ) (Subtype.val ∘ v) ↔
      Formula.Realize (toBoundedFormula m 0 φ) vTop
    exact (Substructure.realize_formula_top (L := setLang) (M := LObj.{u})
      (φ := toBoundedFormula m 0 φ) (v := vTop)).symm
  have hElem : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ v) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize v Fin.elim0 :=
    S.isElementary (toBoundedFormula m 0 φ) v
  exact h1.symm.trans (hElem.symm.trans (hTop_eq.trans h2))

private theorem isExtensionalIn_elementarySubstructure_L
    (S : setLang.ElementarySubstructure LObj.{u}) :
    IsExtensionalIn (Subtype.val '' (S : Set LObj.{u})) := by
  let Sc := Subtype.val '' (S : Set LObj.{u})
  intro x hx y hy hxy
  have h0Sc : (∅ : ZFSet.{u}) ∈ Sc := by
    have hL : Realize constructibleClass.{u} (.ex (ZFFormula.isEmpty 0)) (fun _ => x) :=
      ⟨∅, TransitiveModel.empty_mem constructibleClass.{u},
        (realize_isEmpty isTransitiveClass_constructibleClass
          (TransitiveModel.empty_mem constructibleClass.{u})).mpr rfl⟩
    rw [← realize_elementarySubstructure_L S _ _ (fun _ => hx)] at hL
    obtain ⟨e, heSc, he0⟩ := hL
    have heL := (realize_elementarySubstructure_L S (ZFFormula.isEmpty 0) (envCons e (fun _ => x))
      (fun i => by cases i <;> assumption)).mp he0
    have heEq : e = ∅ := (realize_isEmpty isTransitiveClass_constructibleClass
      (by obtain ⟨a, _, rfl⟩ := heSc; exact a.prop)).mp heL
    exact heEq ▸ heSc
  let extF : ZFFormula :=
    (ZFFormula.all ((ZFFormula.mem 0 1).iff (ZFFormula.mem 0 2))).imp (.eq 0 1)
  have hρ : ∀ i, envOfList [x, y] i ∈ Sc := fun i => by
    rcases i with _ | _ | i <;> [exact hx; exact hy; exact h0Sc]
  have hL : Realize constructibleClass.{u} extF (envOfList [x, y]) := by
    simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
      envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    intro h
    obtain ⟨ax, _, rfl⟩ := hx; obtain ⟨ay, _, rfl⟩ := hy
    ext z
    exact ⟨fun hz => (h z (isTransitiveClass_constructibleClass ax.prop hz)).mp hz,
      fun hz => (h z (isTransitiveClass_constructibleClass ay.prop hz)).mpr hz⟩
  rw [← realize_elementarySubstructure_L S extF (envOfList [x, y]) hρ] at hL
  simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
    envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ] at hL
  exact hL hxy

private theorem mostowski_transfer_L (S : setLang.ElementarySubstructure LObj.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (Subtype.val '' (S : Set LObj.{u})) ''
      (Subtype.val '' (S : Set LObj.{u}))) :
    ∃ ρ' : ℕ → ZFSet.{u},
      (∀ i, ρ' i ∈ Subtype.val '' (S : Set LObj.{u})) ∧
      (∀ i, ρ' i ∈ constructibleClass.{u}) ∧
      (∀ i, mostowskiCollapse (Subtype.val '' (S : Set LObj.{u})) (ρ' i) = ρ i) ∧
      (Realize (mostowskiCollapse (Subtype.val '' (S : Set LObj.{u})) ''
          (Subtype.val '' (S : Set LObj.{u}))) φ ρ ↔
        Realize constructibleClass.{u} φ ρ') := by
  classical
  let Sc := Subtype.val '' (S : Set LObj.{u})
  let π := mostowskiCollapse Sc
  have hExt : IsExtensionalIn Sc := isExtensionalIn_elementarySubstructure_L S
  let ρ' : ℕ → ZFSet.{u} := fun i => (hρ i).choose
  have hρ'Sc : ∀ i, ρ' i ∈ Sc := fun i => (hρ i).choose_spec.1
  have hρ'L : ∀ i, ρ' i ∈ constructibleClass.{u} := fun i => by
    obtain ⟨a, _, ha⟩ := hρ'Sc i; exact ha ▸ a.prop
  have hρ'eq : ∀ i, π (ρ' i) = ρ i := fun i => (hρ i).choose_spec.2
  have hcomp : π ∘ ρ' = ρ := funext hρ'eq
  refine ⟨ρ', hρ'Sc, hρ'L, hρ'eq, ?_⟩
  rw [← hcomp, realize_mostowskiCollapse_image hExt φ ρ' hρ'Sc,
    realize_elementarySubstructure_L S φ ρ' hρ'Sc]

/-- Transfer `TransitiveModel` from `constructibleClass` to the Mostowski collapse of any
elementary substructure `S ⪯ LObj`. -/
private theorem transitiveModel_mostowskiCollapse_L
    (S : setLang.ElementarySubstructure LObj.{u}) :
    TransitiveModel (mostowskiCollapse (Subtype.val '' (S : Set LObj.{u})) ''
      (Subtype.val '' (S : Set LObj.{u}))) := by
  let Sc := Subtype.val '' (S : Set LObj.{u})
  let M := mostowskiCollapse Sc '' Sc
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image Sc
  have hScNe : Sc.Nonempty := by
    have : Nonempty LObj.{u} := ⟨⟨∅, TransitiveModel.empty_mem constructibleClass.{u}⟩⟩
    obtain ⟨a⟩ := (inferInstance : Nonempty S)
    exact ⟨a.val.val, a.val, a.prop, rfl⟩
  have hMNe : M.Nonempty := hScNe.image _
  have h0M : (∅ : ZFSet.{u}) ∈ M := by
    obtain ⟨m₀, hm₀⟩ := hMNe
    obtain ⟨φ, hφ⟩ := (PureFormula.ex (PureDelta0.isEmpty.{u} 0).toPureFormula)
    obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ (fun _ => m₀) (fun _ => hm₀)
    have hL : Realize constructibleClass.{u} φ ρ' :=
      (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
        ⟨∅, TransitiveModel.empty_mem constructibleClass.{u}, rfl⟩
    obtain ⟨e, heM, rfl⟩ := (hφ M hTrans (fun _ => m₀) (fun _ => hm₀)).mp (hiff.mpr hL)
    exact heM
  refine {
    trans := hTrans
    nonempty := ⟨∅, h0M⟩
    upair_mem := fun x y hx hy => by
      have hIsUp : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = ({ρ 1, ρ 2} : ZFSet.{u})) :=
        ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.eq 0 3))).and
          ((PureDelta0.mem 1 0).and (PureDelta0.mem 2 0))).of_iff fun ρ => by
          constructor
          · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_pair]
            exact ⟨fun hz => h1 z hz, fun h => h.elim (fun h => h ▸ h2) (fun h => h ▸ h3)⟩
          · intro heq; rw [heq]
            exact ⟨fun z hz => ZFSet.mem_pair.mp hz, ZFSet.mem_pair.mpr (Or.inl rfl),
              ZFSet.mem_pair.mpr (Or.inr rfl)⟩
      obtain ⟨φ, hφ⟩ := PureFormula.ex hIsUp.toPureFormula
      let ρ := envCons x (envCons y (fun _ => ∅))
      have hρ : ∀ i, ρ i ∈ M := fun i => by
        rcases i with _ | _ | i <;> [exact hx; exact hy; exact h0M]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ ρ hρ
      have hL : Realize constructibleClass.{u} φ ρ' :=
        (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
          ⟨{ρ' 0, ρ' 1}, TransitiveModel.upair_mem (hρ'L 0) (hρ'L 1), rfl⟩
      obtain ⟨u, huM, huEq⟩ := (hφ M hTrans ρ hρ).mp (hiff.mpr hL)
      exact huEq ▸ huM
    sUnion_mem := fun x hx => by
      obtain ⟨φ, hφ⟩ := PureFormula.ex (PureDelta0.isSUnion.{u} 1 0).toPureFormula
      let ρ := envCons x (fun _ => ∅)
      have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> [exact hx; exact h0M]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ ρ hρ
      have hL : Realize constructibleClass.{u} φ ρ' :=
        (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
          ⟨ZFSet.sUnion (ρ' 0), TransitiveModel.sUnion_mem (hρ'L 0), rfl⟩
      obtain ⟨u, huM, huEq⟩ := (hφ M hTrans ρ hρ).mp (hiff.mpr hL)
      exact huEq ▸ huM
    omega_mem := by
      obtain ⟨φ, hφ⟩ := PureFormula.ex (PureDelta0.isOmega.{u} 0).toPureFormula
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ (fun _ => ∅) (fun _ => h0M)
      have hL : Realize constructibleClass.{u} φ ρ' :=
        (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
          ⟨ZFSet.omega, TransitiveModel.omega_mem, rfl⟩
      obtain ⟨w, hwM, hwEq⟩ := (hφ M hTrans (fun _ => ∅) (fun _ => h0M)).mp (hiff.mpr hL)
      exact hwEq ▸ hwM
    powerset := fun x hx => by
      let powF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff (ZFFormula.subset 0 2)))
      let ρ := envCons x (fun _ => ∅)
      have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> [exact hx; exact h0M]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S powF ρ hρ
      have hL : Realize constructibleClass.{u} powF ρ' := by
        obtain ⟨p, hpL, hp⟩ := TransitiveModel.powerset (hρ'L 0)
        refine ⟨p, hpL, ?_⟩
        rw [realize_all]; intro y hyL
        rw [realize_iff, realize_mem, realize_subset isTransitiveClass_constructibleClass hyL]
        simpa only [envCons_succ, envCons_zero, hyL, true_and] using hp y
      obtain ⟨p, hpM, hp⟩ := hiff.mpr hL
      rw [realize_all] at hp
      refine ⟨p, hpM, fun y => ⟨fun hyp => ?_, fun ⟨hyM, hsub⟩ => ?_⟩⟩
      · have hyM := hTrans hpM hyp
        have hy := hp y hyM
        rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
        exact ⟨hyM, hy.mp hyp⟩
      · have hy := hp y hyM
        rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
        exact hy.mpr hsub
    separation := fun φ ρ hρ a ha => by
      let sepF : ZFFormula :=
        .ex (.all ((ZFFormula.mem 0 1).iff
          (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | n + 1 => n + 3)))))
      have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by cases i <;> [exact ha; exact hρ _]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S sepF (envCons a ρ) hρa
      have hL : Realize constructibleClass.{u} sepF ρ' := by
        obtain ⟨b, hbL, hb⟩ := TransitiveModel.separation φ (fun i => ρ' (i + 1))
          (fun i => hρ'L (i + 1)) (ρ' 0) (hρ'L 0)
        refine ⟨b, hbL, ?_⟩
        rw [realize_all]; intro x hxL
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
        have hcongr : Realize constructibleClass.{u} φ
              (envCons x (envCons b ρ') ∘ fun | 0 => 0 | n + 1 => n + 3) ↔
            Realize constructibleClass.{u} φ (envCons x (fun i => ρ' (i + 1))) :=
          realize_congr fun i _ => by cases i <;> rfl
        rw [hcongr]
        exact hb x
      obtain ⟨b, hbM, hb⟩ := hiff.mpr hL
      rw [realize_all] at hb
      refine ⟨b, hbM, fun x => ⟨fun hxb => ?_, fun ⟨hxa, hφx⟩ => ?_⟩⟩
      · have hxM := hTrans hbM hxb
        have hx := hb x hxM
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
        have hcongr : Realize M φ
              (envCons x (envCons b (envCons a ρ)) ∘ fun | 0 => 0 | n + 1 => n + 3) ↔
            Realize M φ (envCons x ρ) := realize_congr fun i _ => by cases i <;> rfl
        rw [hcongr] at hx
        exact hx.mp hxb
      · have hxM := hTrans ha hxa
        have hx := hb x hxM
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
        have hcongr : Realize M φ
              (envCons x (envCons b (envCons a ρ)) ∘ fun | 0 => 0 | n + 1 => n + 3) ↔
            Realize M φ (envCons x ρ) := realize_congr fun i _ => by cases i <;> rfl
        rw [hcongr] at hx
        exact hx.mpr ⟨hxa, hφx⟩
    collection := fun φ ρ hρ a ha hEx => by
      let collF : ZFFormula :=
        (ZFFormula.ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 3)))).imp
          (.ex (ZFFormula.ball 1 (ZFFormula.bex 1
            (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4)))))
      have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by cases i <;> [exact ha; exact hρ _]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S collF (envCons a ρ) hρa
      have hL : Realize constructibleClass.{u} collF ρ' := by
        rw [realize_imp, realize_ball_of_transitive isTransitiveClass_constructibleClass (hρ'L 0)]
        intro hPrem
        have hPrem' : ∀ x ∈ ρ' 0, ∃ y ∈ constructibleClass.{u},
            Realize constructibleClass.{u} φ (envCons x (envCons y (fun i => ρ' (i + 1)))) := by
          intro x hx
          obtain ⟨y, hyL, hR⟩ := hPrem x hx
          rw [realize_reindex] at hR
          exact ⟨y, hyL, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hR⟩
        obtain ⟨b, hbL, hb⟩ := TransitiveModel.collection φ (fun i => ρ' (i + 1))
          (fun i => hρ'L (i + 1)) (ρ' 0) (hρ'L 0) hPrem'
        refine ⟨b, hbL, ?_⟩
        rw [realize_ball_of_transitive isTransitiveClass_constructibleClass (by simpa using hρ'L 0)]
        intro x hx
        rw [realize_bex_of_transitive isTransitiveClass_constructibleClass (by simpa using hbL)]
        obtain ⟨y, hyb, hR⟩ := hb x hx
        refine ⟨y, hyb, ?_⟩
        rw [realize_reindex]
        exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hR
      have hM := hiff.mpr hL
      rw [realize_imp, realize_ball_of_transitive hTrans ha] at hM
      obtain ⟨b, hbM, hb⟩ := hM fun x hx => by
        obtain ⟨y, hyM, hR⟩ := hEx x hx
        refine ⟨y, hyM, ?_⟩
        rw [realize_reindex]
        exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hR
      rw [realize_ball_of_transitive hTrans (by exact ha)] at hb
      refine ⟨b, hbM, fun x hx => ?_⟩
      have hbx := hb x hx
      rw [realize_bex_of_transitive hTrans (by exact hbM)] at hbx
      obtain ⟨y, hyb, hR⟩ := hbx
      rw [realize_reindex] at hR
      exact ⟨y, hyb, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hR⟩
    choice := fun a ha => by
      have hChF : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
          ∃ α ∈ T, ZFSet.IsOrdinal α ∧ ∃ f ∈ T, ZFSet.IsFunc α (ρ 0) f ∧
            ∀ y ∈ ρ 0, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f) :=
        PureFormula.ex ((PureDelta0.isOrdinal 0).toPureFormula.and
          (PureFormula.ex ((PureDelta0.isFunc 1 2 0).and
            (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2)))).toPureFormula))
      obtain ⟨φ, hφ⟩ := hChF
      let ρ := envCons a (fun _ => ∅)
      have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> [exact ha; exact h0M]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ ρ hρ
      have hL : Realize constructibleClass.{u} φ ρ' :=
        (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
          (TransitiveModel.choice (hρ'L 0))
      exact (hφ M hTrans ρ hρ).mp (hiff.mpr hL)
  }

/-- **Existence of a Countable Transitive Model of `ZFC + V = L`**: there exists a countable
transitive model `M : CTM.{u}` satisfying `axL.{u}` (hence Gödel's Condensation Lemma, GCH,
`◇*`, and `◇` all hold in `M`). -/
theorem exists_ctm_axL : ∃ M : CTM.{u}, Satisfies M.carrier axL.{u} := by
  have hInf : Infinite LObj.{u} :=
    Infinite.of_injective
      (fun n : ℕ => (⟨zfNat.{u} n, ⟨Ordinal.omega0, zfNat_mem_lStage_omega n⟩⟩ : LObj.{u}))
      fun _ _ h => zfNat_injective (congrArg Subtype.val h)
  have h1 : Cardinal.aleph0 ≤ (Cardinal.aleph0 : Cardinal.{0}) := le_rfl
  have h2 : Cardinal.lift.{0} #(∅ : Set LObj.{u}) ≤
      Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) := by simp only [Cardinal.mk_eq_zero,
          Cardinal.lift_uzero, Cardinal.lift_aleph0, zero_le]
  have h3 : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by simpa only [Cardinal.lift_eq_id,
          id_eq] using setLang_card_le_aleph0
  have h4 : Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #LObj.{u} := by simp only [Cardinal.lift_aleph0, Cardinal.lift_uzero,
          Cardinal.aleph0_le_mk]
  obtain ⟨S, -, hcard⟩ :=
    FirstOrder.Language.exists_elementarySubstructure_card_eq
      (L := setLang) (M := LObj.{u}) ∅ Cardinal.aleph0 h1 h2 h3 h4
  have hS_cnt : (S : Set LObj.{u}).Countable := by
    rw [Set.countable_iff_exists_injective]
    have hmk : #S = Cardinal.aleph0 := by simpa only [Cardinal.lift_uzero,
        Cardinal.lift_aleph0] using hcard
    exact Set.countable_iff_exists_injective.mp
      (by simpa only using Cardinal.le_aleph0_iff_set_countable.mp hmk.le)
  let Sc : Set ZFSet.{u} := Subtype.val '' (S : Set LObj.{u})
  let M : Set ZFSet.{u} := mostowskiCollapse Sc '' Sc
  have hTM : TransitiveModel M := transitiveModel_mostowskiCollapse_L S
  have hCnt : M.Countable := (hS_cnt.image Subtype.val).image (mostowskiCollapse Sc)
  refine ⟨⟨M, hCnt⟩, ?_⟩
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  obtain ⟨ρ', _, _, _, hiff⟩ := mostowski_transfer_L S axL.{u} (fun _ => ∅) (fun _ => h0M)
  rw [← realize_of_isSentence isSentence_axL (fun _ => ∅), hiff,
    realize_of_isSentence isSentence_axL ρ']
  exact satisfies_axL_constructibleClass

end ConstructibleCTM

end TopologyByExample.Forcing
