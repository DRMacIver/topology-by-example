/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureHull.Model
public import TopologyByExample.Forcing.CapturePairing.Maps

/-!
# Comparing interpretations in different universes

An elementary map need only be defined on the supplied submodel.
It may be external to both universes. We transfer arbitrary formulas,
including formulas describing the forcing relation at the next cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureHull

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J J' I₀ I₁ : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CaptureSymmetry ZFFormula

variable {M' : CTM.{u}} {Λ : Layout M} {κ : ZFSet.{u}}

/-- Application of a model parameter is a model parameter, with the
empty default for an absent index. -/
theorem Pane.lookup (h₀ : Pane V θ K) (hf : f ∈ K) (hx : x ∈ K) : apply f x ∈ K := by
  have hs {a} (h : a ∈ space V θ) := sUnion_mem_heredCardLtIn h₀.mem h₀.regular h₀.omega h
  have hh := h₀.subset (apply_mem (h₀.inside hf) (h₀.inside hx))
    (hs (hs (hs (h₀.member hf)))) (by
      intro z hz
      obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
      exact ZFSet.mem_sUnion.mpr ⟨_, snd_mem_sUnion_sUnion (ZFSet.mem_sep.mp hy).2, hzy⟩)
  have hd := CapturePairing.apply_test.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
  obtain ⟨y, hy, he⟩ := h₀.find hd [f, x] (by simp [hf, hx]) (P := fun y ↦ y = apply f x)
    (fun _ _ ↦ Iff.rfl) ⟨_, hh, rfl⟩
  exact he ▸ hy

/-- An external elementary map on the submodel. -/
structure Bridge (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (θ K : ZFSet.{u}) where
  source : Pane V θ K
  target : Size W θ
  /-- The action, with arbitrary values off the submodel. -/
  map : ZFSet.{u} → ZFSet.{u}
  image : ∀ {x}, x ∈ K → map x ∈ space W θ
  transfer : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ j, ρ j ∈ K) →
    (Realize (space V θ) φ ρ ↔ Realize (space W θ) φ (map ∘ ρ))
  first : aleph1In V = aleph1In W
  first_fix : map (aleph1In V) = aleph1In V
  fixed : ∀ {x}, x ∈ aleph1In V → map x = x

namespace Bridge

/-- The identity map on a submodel. -/
def refl (h : Pane V θ K) : Bridge V V θ K :=
  ⟨h, h.toSize, id, fun {_} ↦ h.member, fun _ _ _ ↦ Iff.rfl, rfl, rfl, fun _ ↦ rfl⟩

variable (b₀ : Bridge V W θ K)
include b₀

/-- The map respects all bounded statements. -/
theorem bounded {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ K) : R ρ ↔ R (b₀.map ∘ ρ) := by
  obtain ⟨φ, -, hφ⟩ := hr
  exact (hφ _ (fun _ _ ha hb ↦ b₀.source.down ha hb) _ (fun i ↦ b₀.source.member (hρ i))).symm.trans
    ((b₀.transfer φ _ hρ).trans
      (hφ _ (fun _ _ ha hb ↦ b₀.target.down ha hb) _ fun i ↦ b₀.image (hρ i)))

/-- The empty set is fixed. -/
theorem empty : b₀.map ∅ = ∅ :=
  b₀.fixed (isOrdinal_aleph1In.mem_trans (by simp) omega_mem_aleph1In)

/-- Transfer of a bounded statement with a finite parameter list. -/
theorem test {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ K) :
    R (envOfList l) ↔ R (envOfList (l.map b₀.map)) := by
  rw [b₀.bounded hr _ (b₀.source.listed hl)]
  refine iff_of_eq (congrArg R (funext fun i ↦ ?_))
  unfold envOfList
  by_cases hj : i < l.length
  · simp [List.getD, hj]
  simp [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), b₀.empty]

/-- Membership is preserved in both directions. -/
theorem mem (hx : x ∈ K) (hy : y ∈ K) : x ∈ y ↔ b₀.map x ∈ b₀.map y :=
  b₀.test (PureDelta0.mem 0 1) [x, y] (by simp [hx, hy])

/-- The map is injective on the model. -/
theorem eq (hx : x ∈ K) (hy : y ∈ K) : x = y ↔ b₀.map x = b₀.map y :=
  b₀.test (PureDelta0.eq 0 1) [x, y] (by simp [hx, hy])

/-- The map respects ordered pairs. -/
theorem pair (hx : x ∈ K) (hy : y ∈ K) :
    b₀.map (ZFSet.pair x y) = ZFSet.pair (b₀.map x) (b₀.map y) :=
  (b₀.test (PureDelta0.isPair 1 2 0) [ZFSet.pair x y, x, y]
    (by simp [hx, hy, b₀.source.pair hx hy])).mp rfl

/-- The map respects application. -/
theorem lookup (hf : f ∈ K) (hx : x ∈ K) :
    b₀.map (apply f x) = apply (b₀.map f) (b₀.map x) :=
  (b₀.test CapturePairing.apply_test [f, x, apply f x]
    (by simp [hf, hx, b₀.source.lookup hf hx])).mp rfl

/-- A small set in the model is carried onto the set of images. -/
theorem small (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V)) :
    y ∈ b₀.map A ↔ ∃ x ∈ A, b₀.map x = y := by
  constructor
  swap
  · rintro ⟨x, hx, rfl⟩
    exact (b₀.mem (b₀.source.small ha hs hx) ha).mp hx
  intro hy
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨u, hu⟩
  · rw [b₀.empty] at hy
    exact (ZFSet.notMem_empty _ hy).elim
  obtain ⟨f, hf, he⟩ := b₀.source.list ha hs hu
  have hv : IsSurjection (b₀.map (aleph1In V)) (b₀.map A) (b₀.map f) :=
    (b₀.test (pure_surj 0 1 2) [aleph1In V, A, f] (by simp [b₀.source.first, ha, hf])).mp he
  rw [b₀.first_fix] at hv
  obtain ⟨i, hi, h⟩ := hv.2 y hy
  refine ⟨_, apply_mem_codomain he.1 hi, ?_⟩
  rw [b₀.lookup hf (b₀.source.all hi), b₀.fixed hi]
  exact apply_eq_of_mem (isFunction_of_isFunc hv.1) h

/-- Small sets of fixed objects are fixed. -/
theorem fixed_set (ha : A ∈ K) (hs : HasInjectionIn V A (aleph1In V))
    (he : ∀ x ∈ A, b₀.map x = x) : b₀.map A = A := by
  ext y
  rw [b₀.small ha hs]
  exact ⟨fun ⟨x, hx, h⟩ ↦ ((he _ hx).symm.trans h) ▸ hx, fun h ↦ ⟨_, h, he _ h⟩⟩

/-- Every small ordinal in the model is fixed. -/
theorem ordinal (hx : x ∈ K) (ho : x ∈ aleph2In V) : b₀.map x = x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    have hs := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem ho
    exact b₀.fixed_set hx hs fun y hy ↦
      ih _ hy (b₀.source.small hx hs hy) (isOrdinal_aleph2In.mem_trans hy ho)

/-- The map fixes all simple codes in the model. -/
theorem simple (hx : x ∈ K) (hs : Simple V x) : b₀.map x = x := by
  induction hs with
  | ordinal h => exact b₀.ordinal hx h
  | small _ h _ ih => exact b₀.fixed_set hx h fun _ hy ↦ ih _ hy (b₀.source.small hx h hy)

end Bridge

end TopologyByExample.Forcing.CaptureHull
