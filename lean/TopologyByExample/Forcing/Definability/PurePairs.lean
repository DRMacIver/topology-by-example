/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Model.Functions

/-!
# Parameter-free definitions with pairs, domains and ranges

Bounded quantifiers over the components of a pair, over the pairs in a relation, over the domain and
over the range preserve `PureDelta0`. Being a function, or a function onto its range, is
`PureDelta0`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The triple membership proofs were combined by Codex (OpenAI's AI model) working under
the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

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

end PureDelta0

/-- Membership of `(a, (b, c))` in `s` is a bounded property. -/
theorem pair_pair_mem (a b c s : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ s :=
  (PureDelta0.bex_pair_mem s ((PureDelta0.eq 1 (a + 2)).and
    (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ ↦
      ⟨fun ⟨u, v, h, hu, hv⟩ ↦ (show u = ρ a from hu) ▸ (show v = _ from hv) ▸ h,
        fun h ↦ ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩

/-- Membership of `((a, b), c)` in `d` is a bounded property. -/
theorem PureDelta0.tripleMem (a b c d : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ d) :=
  (PureDelta0.bex_pair_mem d ((PureDelta0.isPair (a + 2) (b + 2) 1).and
    (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
      ⟨fun ⟨u, w, huw, hu, hw⟩ ↦
        (show u = _ from hu) ▸ (show w = ρ c from hw) ▸ huw,
        fun h ↦ ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩

/-- The original name for `PureDelta0.tripleMem` in the random forcing proofs. -/
theorem rnd_pureDelta0_pairPairMem (a b c d : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ d) :=
  PureDelta0.tripleMem a b c d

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

/-- `ρ x ∈ dom (ρ r)` is `PureDelta0`. -/
theorem PureDelta0.mem_dom (x r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ x ∈ dom (ρ r)) :=
  (PureDelta0.bex_pair_mem r (PureDelta0.eq 1 (x + 2))).of_iff fun ρ => by
    rw [TopologyByExample.Forcing.mem_dom]
    constructor
    · rintro ⟨x', y, hp, hx⟩
      simp only [envCons_zero, envCons_succ] at hx
      exact ⟨y, hx ▸ hp⟩
    · rintro ⟨y, hp⟩; exact ⟨ρ x, y, hp, rfl⟩

/-- `∃ x ∈ dom (ρ r), P x ρ` is `PureDelta0`. -/
theorem PureDelta0.bex_dom (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∃ x ∈ dom (ρ r), P (envCons x ρ)) := by
  have hcomp : ∀ (x y : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}),
      (envCons y (envCons x ρ) ∘ fun | 0 => 1 | n + 1 => n + 2) = envCons x ρ := by
    intro x y ρ; funext i; rcases i with _ | i <;> rfl
  exact (PureDelta0.bex_pair_mem r (hP.reindex fun | 0 => 1 | n + 1 => n + 2)).of_iff fun ρ =>
    ⟨fun ⟨x, y, hp, h⟩ => ⟨x, TopologyByExample.Forcing.mem_dom.mpr ⟨y, hp⟩, hcomp x y ρ ▸ h⟩,
     fun ⟨x, hx, h⟩ => let ⟨y, hp⟩ := TopologyByExample.Forcing.mem_dom.mp hx;
       ⟨x, y, hp, (hcomp x y ρ).symm ▸ h⟩⟩

/-- `∀ x ∈ dom (ρ r), P x ρ` is `PureDelta0`. -/
theorem PureDelta0.ball_dom (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∀ x ∈ dom (ρ r), P (envCons x ρ)) :=
  (PureDelta0.bex_dom r hP.not).not.of_iff fun _ => by simp

/-- Being the domain of a relation is a bounded formula. -/
theorem pureDelta0_dom_eq (i j : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ i) = ρ j) :=
  ((PureDelta0.ball_dom i (PureDelta0.mem 0 (j + 1))).and
    (PureDelta0.ball j (PureDelta0.mem_dom 0 (i + 1)))).of_iff fun ρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun a => ⟨h1 a, h2 a⟩,
        fun h => ⟨fun a ha => h ▸ ha, fun a ha => h.symm ▸ ha⟩⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem pureDelta0_isFunction (fIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFunction (ρ fIdx)) := by
  have h1 : PureDelta0 (fun ρ => ∀ p ∈ ρ fIdx, ∃ a b, p = ZFSet.pair a b ∧ b = b) :=
    PureDelta0.ball fIdx (PureDelta0.bex_pair 0 (PureDelta0.eq 0 0))
  have h2 : PureDelta0 (fun ρ => ∀ p₁ ∈ ρ fIdx, ∀ p₂ ∈ ρ fIdx,
      ∀ a₁ b₁, p₁ = ZFSet.pair a₁ b₁ → ∀ a₂ b₂, p₂ = ZFSet.pair a₂ b₂ → a₁ = a₂ → b₁ = b₂) :=
    PureDelta0.ball fIdx (PureDelta0.ball (fIdx + 1)
      (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
        ((PureDelta0.eq 3 1).imp (PureDelta0.eq 2 0)))))
  refine (h1.and h2).of_iff fun ρ => ?_
  constructor
  · rintro ⟨hp, hu⟩
    refine ⟨fun p h => let ⟨a, b, hab, _⟩ := hp p h; ⟨a, b, hab⟩, fun a b₁ b₂ h1 h2 => ?_⟩
    exact hu _ h1 _ h2 a b₁ rfl a b₂ rfl rfl
  · rintro ⟨hp, hu⟩
    refine ⟨fun p h => let ⟨a, b, hab⟩ := hp p h; ⟨a, b, hab, rfl⟩,
      fun p₁ h1 p₂ h2 a₁ b₁ heq1 a₂ b₂ heq2 ha => ?_⟩
    subst heq1; subst heq2; subst ha; exact hu a₁ b₁ b₂ h1 h2

end TopologyByExample.Forcing
