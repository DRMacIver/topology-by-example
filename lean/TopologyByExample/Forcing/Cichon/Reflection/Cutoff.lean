/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.SameReals

/-!
# Truncating relational minima at an uncountable cardinal

Assume ground sequences of length below κ do not change. The same
covers work on both sides at each smaller ordinal. If the old minimum
now injects into κ, the new minimum is exactly the smaller of those
two ordinals. There is no assumption on the regularity of the minimum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open ZFSet

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
variable {κ K L δ : ZFSet.{u}} {r s : (ℕ → ℕ) → (ℕ → ℕ) → Prop}

namespace Reflection

/-- The lesser of K and the cutoff κ, in the order on ordinals. -/
def cutoff (κ K : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if K ∈ κ then K else κ

theorem cutoff_of_mem (h : K ∈ κ) : cutoff κ K = K := ite_eq_left h

theorem cutoff_of_notMem (h : K ∉ κ) : cutoff κ K = κ := ite_eq_right h

theorem mem_cutoff (hk : κ.IsOrdinal) (ho : K.IsOrdinal) :
    δ ∈ cutoff κ K ↔ δ ∈ κ ∧ δ ∈ K := by
  rcases ho.mem_trichotomous hk with he | he | he
  · rw [cutoff_of_mem he]
    exact ⟨fun h => ⟨hk.isTransitive.mem_trans h he, h⟩, And.right⟩
  · subst K
    rw [cutoff_of_notMem (ZFSet.mem_irrefl _), and_self]
  rw [cutoff_of_notMem (fun h => ZFSet.mem_irrefl _ (ho.isTransitive.mem_trans h he))]
  exact ⟨fun h => ⟨h, ho.isTransitive.mem_trans h he⟩, And.left⟩

/-- A cover is unchanged when passing to an extension with the same reals. -/
theorem SameReals.lift_cover (h : SameReals M N) (he : ∀ x y, r x y ↔ s x y)
    (hl : CoversIn M r K) : CoversIn N s K := by
  obtain ⟨T, ht, hT⟩ := hl
  refine ⟨T, ⟨h.subset ht.1, ht.2⟩, fun x hx => ?_⟩
  obtain ⟨i, hi, y, hy, hxy⟩ := hT x (h.inside.mpr hx)
  exact ⟨i, hi, y, hy, (he _ _).mp hxy⟩

theorem CoversIn.enlarge (h : CoversIn N s K) (hk : K ∈ N) (hl : L ∈ N)
    (hi : HasInjectionIn N K L) : CoversIn N s L := by
  obtain ⟨D, hd, hj, hs, he⟩ := (covers_iff hk).mp h
  exact (covers_iff hl).mpr ⟨D, hd, hasInjectionIn_trans hd hk hl hj hi, hs, he⟩

end Reflection

namespace ShortSequences

open Reflection

theorem covers (h : ShortSequences M N κ) (hw : omega ∈ κ) (hd : δ ∈ κ)
    (he : ∀ x y, r x y ↔ s x y) : CoversIn N s δ ↔ CoversIn M r δ := by
  have hr := h.reals hw
  refine ⟨fun hc => ?_, hr.lift_cover he⟩
  have hm := TransitiveModel.trans h.bound hd
  obtain ⟨D, hD, hi, hs, ht⟩ := (covers_iff (h.subset hm)).mp hc
  rw [← hr.space] at hs
  obtain ⟨ho, hj⟩ := h.small hd hD omegaFunsIn_mem hs hi
  refine (covers_iff hm).mpr ⟨D, ho, hj, hs, fun x hx => ?_⟩
  obtain ⟨f, hf, y, hy, hxy⟩ := ht x (hr.inside.mp hx)
  exact ⟨f, hf, y, hy, (he _ _).mpr hxy⟩

theorem minimum (h : ShortSequences M N κ) (hw : omega ∈ κ) (hk : IsCardinalIn M κ)
    (he : ∀ x y, r x y ↔ s x y) (hi : HasInjectionIn N K κ) (hm : MinimumIn M r K) :
    MinimumIn N s (cutoff κ K) := by
  have hcap : cutoff κ K ∈ M ∧ IsCardinalIn M (cutoff κ K) ∧
      HasInjectionIn N K (cutoff κ K) := by
    by_cases hl : K ∈ κ
    · rw [cutoff_of_mem hl]
      exact ⟨hm.1, hm.2.1, hasInjectionIn_refl (h.subset hm.1)⟩
    · rw [cutoff_of_notMem hl]
      exact ⟨h.bound, hk, hi⟩
  obtain ⟨hc, hd, hj⟩ := hcap
  have hx : ∀ δ ∈ cutoff κ K, δ ∈ κ ∧ δ ∈ K :=
    fun _ ha => (mem_cutoff hk.1 hm.2.1.1).mp ha
  have hy := (h.reals hw).lift_cover he hm.2.2.1
  refine ⟨h.subset hc, h.cardinal hc (fun a ha => (hx a ha).1) hd,
    hy.enlarge (h.subset hm.1) (h.subset hc) hj, fun a ha hv => ?_⟩
  exact hm.2.2.2 _ (hx a ha).2 ((h.covers hw (hx a ha).1 he).mp hv)

theorem minimum_same (h : ShortSequences M N κ) (hw : omega ∈ κ) (hk : IsCardinalIn M κ)
    (hi : HasInjectionIn N K κ) (hm : MinimumIn M r K) : MinimumIn N r (cutoff κ K) :=
  h.minimum hw hk (fun _ _ => Iff.rfl) hi hm

end ShortSequences

end TopologyByExample.Forcing
