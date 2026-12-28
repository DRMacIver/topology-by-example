/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Model

/-!
# External elementary maps between `H(θ)` universes

`ElemBridge V W θ K` is an external (not necessarily in `V` or `W`) elementary
embedding from an elementary submodel `K ≺ H(θ)^V` into `H(θ)^W`.
It supports identity and composition, preserves all `PureDelta0` formulas,
ordered pairs, application, and (when both sides are `Pane`s) small sets and
ordinals below `ω₂`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- An external elementary map defined on `K ≺ H(θ)^V` landing in `H(θ)^W`. -/
structure ElemBridge (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (θ K : ZFSet.{u}) where
  /-- Source elementary submodel `K ≺ H(θ)^V`. -/
  source : ElemModel V θ K
  /-- Target ambient cardinal assumptions for `H(θ)^W`. -/
  target : HThetaSize W θ
  /-- The map (values outside `K` are ignored). -/
  map : ZFSet.{u} → ZFSet.{u}
  /-- `map` sends `K` into `H(θ)^W`. -/
  image : ∀ {x}, x ∈ K → map x ∈ HThetaSpace W θ
  /-- Elementarity for every `ZFFormula` with parameters in `K`. -/
  transfer : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ j, ρ j ∈ K) →
    (Realize (HThetaSpace V θ) φ ρ ↔
      Realize (HThetaSpace W θ) φ (map ∘ ρ))

namespace ElemBridge

variable {V W U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] [TransitiveModel U]
  {θ K A f x y : ZFSet.{u}}

/-- The identity bridge on an `ElemModel`. -/
def refl (h : ElemModel V θ K) : ElemBridge V V θ K where
  source := h
  target := h.toHThetaSize
  map := id
  image := fun {_} ↦ h.member
  transfer := fun _ _ _ ↦ Iff.rfl

/-- Composition of bridges when the image of the first lies in the domain of the second. -/
def comp {L : ZFSet.{u}} (b₁ : ElemBridge V W θ K) (b₂ : ElemBridge W U θ L)
    (himg : ∀ {x}, x ∈ K → b₁.map x ∈ L) : ElemBridge V U θ K where
  source := b₁.source
  target := b₂.target
  map := b₂.map ∘ b₁.map
  image := fun hx ↦ b₂.image (himg hx)
  transfer := fun φ ρ hρ ↦
    (b₁.transfer φ ρ hρ).trans (b₂.transfer φ (b₁.map ∘ ρ) fun j ↦ himg (hρ j))

variable (b : ElemBridge V W θ K)
include b

/-- `b` preserves and reflects all `PureDelta0` formulas on parameters in `K`. -/
theorem bounded {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ K) : R ρ ↔ R (b.map ∘ ρ) := by
  obtain ⟨φ, -, hφ⟩ := hr
  exact (hφ _ (fun _ _ ha hb ↦ b.source.down ha hb) _ (fun i ↦ b.source.member (hρ i))).symm.trans
    ((b.transfer φ ρ hρ).trans
      (hφ _ (fun _ _ ha hb ↦ b.target.down ha hb) _ fun i ↦ b.image (hρ i)))

/-- `b` fixes the empty set. -/
theorem empty : b.map ∅ = ∅ :=
  (b.bounded (PureDelta0.isEmpty 0) (fun _ ↦ ∅) (fun _ ↦ b.source.empty)).mp rfl

/-- Transfer of a `PureDelta0` statement with a finite parameter list in `K`. -/
theorem test {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ z ∈ l, z ∈ K) :
    R (envOfList l) ↔ R (envOfList (l.map b.map)) := by
  rw [b.bounded hr _ (b.source.listed hl)]
  refine iff_of_eq (congrArg R (funext fun i ↦ ?_))
  unfold envOfList
  by_cases hj : i < l.length
  · simp [List.getD, hj]
  simp [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), b.empty]

/-- Membership is preserved in both directions. -/
theorem mem (hx : x ∈ K) (hy : y ∈ K) : x ∈ y ↔ b.map x ∈ b.map y :=
  b.test (PureDelta0.mem 0 1) [x, y] (by simp [hx, hy])

/-- Equality is preserved in both directions (injectivity on `K`). -/
theorem eq (hx : x ∈ K) (hy : y ∈ K) : x = y ↔ b.map x = b.map y :=
  b.test (PureDelta0.eq 0 1) [x, y] (by simp [hx, hy])

/-- Ordered pairs are preserved. -/
theorem pair (hx : x ∈ K) (hy : y ∈ K) :
    b.map (ZFSet.pair x y) = ZFSet.pair (b.map x) (b.map y) :=
  (b.test (PureDelta0.isPair 1 2 0) [ZFSet.pair x y, x, y]
    (by simp [hx, hy, b.source.pair hx hy])).mp rfl

/-- Function application is preserved. -/
theorem lookup (hf : f ∈ K) (hx : x ∈ K) :
    b.map (apply f x) = apply (b.map f) (b.map x) :=
  (b.test (pure_apply 1 2 0) [apply f x, f, x]
    (by simp [hf, hx, b.source.lookup hf hx])).mp rfl

/-- Every element of `ω` is fixed. -/
theorem fixed_omega {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : b.map n = n := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  induction k with
  | zero => exact b.empty
  | succ k ih =>
    have hm : zfNat.{u} k ∈ K := b.source.omega_sub (zfNat_mem_omega k)
    have hsm : zfNat.{u} (k + 1) ∈ K := b.source.omega_sub (zfNat_mem_omega (k + 1))
    have hs : zfNat.{u} (k + 1) = insert (zfNat.{u} k) (zfNat.{u} k) := rfl
    have hres := (b.test (PureDelta0.isSucc 0 1) [zfNat.{u} k, zfNat.{u} (k + 1)]
      (by simp [hm, hsm])).mp hs
    simp only [List.map_cons, List.map_nil, envOfList, List.getD_cons_zero,
      List.getD_cons_succ] at hres
    rw [ih (zfNat_mem_omega k)] at hres
    exact hres

/-- A `Pane` bridge fixing `ω₁^V` carries any small set in `K` onto the image of its elements. -/
theorem small (hp : Pane V θ K) (h1 : b.map (aleph1In V) = aleph1In V)
    (hfix : ∀ {z}, z ∈ aleph1In V → b.map z = z)
    (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V)) :
    y ∈ b.map A ↔ ∃ z ∈ A, b.map z = y := by
  constructor
  swap
  · rintro ⟨z, hz, rfl⟩
    exact (b.mem (hp.small ha hs hz) ha).mp hz
  intro hy
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨u, hu⟩
  · rw [b.empty] at hy; exact (ZFSet.notMem_empty _ hy).elim
  obtain ⟨g, hg, he⟩ := hp.list ha hs hu
  have hv : IsSurjection (b.map (aleph1In V)) (b.map A) (b.map g) :=
    (b.test (pure_surj 0 1 2) [aleph1In V, A, g] (by simp [hp.first, ha, hg])).mp he
  rw [h1] at hv
  obtain ⟨j, hj, hjp⟩ := hv.2 y hy
  refine ⟨apply g j, apply_mem_codomain he.1 hj, ?_⟩
  rw [b.lookup hg (hp.all hj), hfix hj]
  exact apply_eq_of_mem (isFunction_of_isFunc hv.1) hjp

/-- A `Pane` bridge fixing `ω₁^V` fixes every small set of fixed objects. -/
theorem fixed_set (hp : Pane V θ K) (h1 : b.map (aleph1In V) = aleph1In V)
    (hfix : ∀ {z}, z ∈ aleph1In V → b.map z = z)
    (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V))
    (he : ∀ z ∈ A, b.map z = z) : b.map A = A := by
  ext y
  rw [b.small hp h1 hfix ha hs]
  exact ⟨fun ⟨z, hz, h⟩ ↦ (he z hz ▸ h) ▸ hz, fun h ↦ ⟨y, h, he y h⟩⟩

/-- A `Pane` bridge fixing `ω₁^V` fixes every ordinal `x ∈ K ∩ ω₂^V`. -/
theorem ordinal (hp : Pane V θ K) (h1 : b.map (aleph1In V) = aleph1In V)
    (hfix : ∀ {z}, z ∈ aleph1In V → b.map z = z)
    (hx : x ∈ K) (ho : x ∈ aleph2In V) : b.map x = x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    have hs := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem ho
    exact b.fixed_set hp h1 hfix hx hs fun z hz ↦
      ih z hz (hp.small hx hs hz) (isOrdinal_aleph2In.isTransitive.mem_trans hz ho)

end ElemBridge

end TopologyByExample.Forcing.Elementary
