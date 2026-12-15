/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileExistence
import Mathlib.Topology.Order.UpperLowerSetTopology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Realizing finite profiles with indistinguishable points

Repeat selected labels in the partial order, using the topology of upper
sets of the resulting preorder. The minimal labels without repetitions
are exactly the closed points. Each other minimal label must be repeated
at least once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

namespace ChainWitness.Presentation

variable {n r w a b e k : ℕ} (P : Presentation r w a b)

theorem lower_injective : Function.Injective P.lower :=
  fun i j h ↦ P.lower_anti i j (h ▸ P.refl _)

/-- Every minimal label outside the first e occurs at least once among the
extra points. The first e never occur there. -/
theorem repetitions (he : e ≤ b) (hsize : r + (b - e) ≤ n)
    (hextra : r < n → e < r) :
    ∃ f : Fin (n - r) → Fin r, ∀ i : Fin b, (∃ j, f j = P.lower i) ↔ e ≤ i.val := by
  have hex (j : Fin (n - r)) : ∃ x : Fin r, ∀ i : Fin b, i.val < e → x ≠ P.lower i := by
    by_contra! h
    have hs : Function.Surjective (fun t : Fin e ↦ P.lower (Fin.castLE he t)) := by
      intro x
      obtain ⟨i, hi, hx⟩ := h x
      exact ⟨⟨i.val, hi⟩, hx.symm⟩
    have hle := Fintype.card_le_of_surjective _ hs
    rw [Fintype.card_fin, Fintype.card_fin] at hle
    have hj := j.isLt
    exact (hextra (by omega)).not_ge hle
  choose y hy using hex
  let f (j : Fin (n - r)) : Fin r :=
    if h : e + j.val < b then P.lower ⟨e + j.val, h⟩ else y j
  refine ⟨f, fun i ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨j, hj⟩
    unfold f at hj
    split at hj
    · have heq := congrArg Fin.val (P.lower_injective hj)
      dsimp at heq
      omega
    · exact le_of_not_gt fun h ↦ hy j i h hj
  · intro hi
    let j : Fin (n - r) := ⟨i.val - e, by omega⟩
    have hj : e + j.val = i.val := by dsimp [j]; omega
    refine ⟨j, ?_⟩
    unfold f
    rw [dite_eq_left (show e + j.val < b by omega)]
    exact congrArg P.lower (Fin.ext hj)

/-- Repeating labels preserves the width and both extremal counts. The
extent is the number of minimal labels which occur exactly once. -/
theorem profile_of_repetitions (he : e ≤ b) (hn : r + k = n) (f : Fin k → Fin r)
    (hf : ∀ i : Fin b, (∃ j, f j = P.lower i) ↔ e ≤ i.val) :
    ∃ _ : TopologicalSpace (Fin r ⊕ Fin k), Profile (Fin r ⊕ Fin k) n r a b w e := by
  let q : Fin r ⊕ Fin k → Fin r := Sum.elim id f
  let : Preorder (Fin r ⊕ Fin k) :=
    { le := fun x y ↦ P.r (q x) (q y)
      lt := fun x y ↦ P.r (q x) (q y) ∧ ¬P.r (q y) (q x)
      le_refl := fun x ↦ P.refl (q x)
      le_trans := fun _ _ _ ↦ P.trans _ _ _ }
  let : TopologicalSpace (Fin r ⊕ Fin k) := Topology.upperSet _
  have spec (x y : Fin r ⊕ Fin k) : x ⤳ y ↔ P.r (q y) (q x) :=
    Topology.IsUpperSet.specializes_iff_le
  refine ⟨_, profile ?_ ?_ ?_ ?_ ?_ ?_⟩
  · rw [mk_sum, lift_id, lift_id, mk_fin, mk_fin, ← Nat.cast_add, hn]
  · refine weight_of_representatives Sum.inl
      (fun _ _ h h' ↦ P.antisymm _ _ ((spec _ _).mp h') ((spec _ _).mp h)) ?_
    exact fun x ↦ ⟨q x, (spec _ _).mpr (P.refl _), (spec _ _).mpr (P.refl _)⟩
  · refine density_of_generators (fun i ↦ Sum.inl (P.upper i))
      (fun i j h ↦ (P.upper_anti j i ((spec _ _).mp h)).symm) ?_
    exact fun x ↦ (P.cofinal (q x)).imp fun _ h ↦ (spec _ _).mpr h
  · refine lindelofDegree_of_generators (fun i ↦ Sum.inl (P.lower i))
      (fun i j h ↦ (P.lower_anti j i ((spec _ _).mp h)).symm) ?_
    exact fun x ↦ (P.coinitial (q x)).imp fun _ h ↦ (spec _ _).mpr h
  · exact spread_of_chains (fun i ↦ Sum.inl (P.middle i)) (P.chain ∘ q)
      (fun i j h ↦ (P.middle_anti j i ((spec _ _).mp h)).symm)
      (fun x y h ↦ (P.comparable _ _ h.symm).imp (spec _ _).mpr (spec _ _).mpr)
  · refine extent_of_closed (fun i ↦ Sum.inl (P.lower (Fin.castLE he i)))
      (fun _ _ h ↦ Fin.ext (congrArg (@Fin.val b) (P.lower_injective (Sum.inl.inj h)))) ?_
    intro x
    constructor
    · intro hx
      obtain ⟨i, hi⟩ := P.coinitial (q x)
      have hl : Sum.inl (P.lower i) = x := hx _ ((spec _ _).mpr hi)
      have hie : i.val < e := by
        by_contra! hle
        obtain ⟨j, hj⟩ := (hf i).mpr hle
        have hr : Sum.inr j = x :=
          hx _ ((spec _ _).mpr (show P.r (f j) (q x) from hj.symm ▸ hi))
        exact Sum.inl_ne_inr (hl.trans hr.symm)
      exact ⟨⟨i.val, hie⟩, hl⟩
    · rintro ⟨i, rfl⟩ y hy
      have hle : P.r (q y) (P.lower (Fin.castLE he i)) := (spec _ _).mp hy
      obtain ⟨j, hj⟩ := P.coinitial (q y)
      have heq := P.lower_anti j _ (P.trans _ _ _ hj hle)
      subst j
      have hq := P.antisymm _ _ hle hj
      rcases y with y | y
      · exact congrArg Sum.inl hq
      · exact (i.isLt.not_ge ((hf _).mp ⟨y, hq⟩)).elim

end ChainWitness.Presentation

/-- Feasible class counts, width and extremal counts, together with any
feasible number of closed points, are realized by a finite space. -/
theorem exists_finite_profile (n r w a b e : ℕ) (ha : 0 < a) (hb : 0 < b) (haw : a ≤ w)
    (hbw : b ≤ w) (hn : w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r)
    (he : e ≤ b) (hsize : r + (b - e) ≤ n) (hextra : r < n → b < r ∨ e < b) :
    ∃ (X : Type) (_ : TopologicalSpace X), Profile X n r a b w e := by
  obtain ⟨P⟩ := ChainWitness.exists_presentation r w a b ha hb haw hbw hn
  obtain ⟨f, hf⟩ := P.repetitions he hsize (by omega)
  exact ⟨_, P.profile_of_repetitions he (by omega) f hf⟩

assert_standard_axioms exists_finite_profile

end TopologyByExample.Cardinals.Unfloored
