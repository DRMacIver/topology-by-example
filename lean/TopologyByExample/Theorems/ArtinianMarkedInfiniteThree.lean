/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.ArtinianMarkedInfiniteSize
import Mathlib.Tactic.NormNum

/-!
# Prescribing three fibre sizes

Singleton and doubleton fibres have different effects on closed
points and on countability. The remaining fibres have a common
infinite size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- Realise singletons over one set and doubletons over the rest of
another set, with all remaining fibres of the same large size. -/
theorem three_sizes (S T : X → Prop) {κ : Cardinal.{u}} (hk : 2 < κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (p : Y → X) (m : X → Cardinal.{u}),
      IndiscreteFibres m p ∧ (∀ x, m x = 1 ↔ S x) ∧
      (∀ x, S x ∨ T x → m x ≤ 2) ∧ (∀ x, ¬S x → ¬T x → m x = κ) ∧ ∀ x, m x ≤ κ := by
  classical
  let m (x : X) := if S x then (1 : Cardinal.{u}) else if T x then 2 else κ
  have h₁ : (1 : Cardinal.{u}) < 2 := by norm_num
  have h₂ := zero_lt_one.trans h₁
  have hp (x) : 0 < m x := by
    dsimp [m]
    split
    · exact zero_lt_one
    split
    · exact h₂
    exact h₂.trans hk
  obtain ⟨Y, t, p, h⟩ := IndiscreteFibres.exists_with_sizes m hp
  refine ⟨Y, t, p, m, h, ?_, ?_, ?_, ?_⟩
  · intro x
    unfold m
    split
    · exact iff_of_true rfl ‹_›
    split
    · exact iff_of_false h₁.ne' ‹_›
    exact iff_of_false (h₁.trans hk).ne' ‹_›
  · intro x hx
    dsimp [m]
    split
    · exact h₁.le
    rw [ite_eq_left (hx.resolve_left ‹_›)]
  · intro x hx ht
    simp [m, hx, ht]
  intro x
  dsimp [m]
  split
  · exact (h₁.trans hk).le
  split
  · exact hk.le
  exact le_rfl

variable [T0Space X]

/-- With at most one singleton of each of the three types, the existence
of any singleton suffices for fixed points. -/
theorem fixed (h : IndiscreteFibres m p) {a b d : X} {A B H : Prop}
    (ha : IsOpen ({a} : Set X)) (hb : B → IsClosed ({b} : Set X))
    (hs : ∀ x, m x = 1 ↔ (A ∧ x = a) ∨ (B ∧ x = b) ∨ (H ∧ x = d))
    (ho : ∀ x : X, IsOpen ({x} : Set X) → (m x = 1 ↔ A ∧ x = a))
    (hc : ∀ x : X, IsClosed ({x} : Set X) → (m x = 1 ↔ B ∧ x = b)) :
    HomeomorphismFixedPointProperty Y ↔ A ∨ B ∨ H := by
  rw [h.hfpp_iff]
  constructor
  · intro hf
    obtain ⟨x, -, hx⟩ := hf (Homeomorph.refl _) (fun _ ↦ rfl)
    exact ((hs x).mp hx).imp And.left (Or.imp And.left And.left)
  intro hM e he
  by_cases hA : A
  · have h₁ := (ho a ha).mpr ⟨hA, rfl⟩
    have h₂ : IsOpen ({e a} : Set X) := by simpa using e.isOpenMap _ ha
    exact ⟨a, ((ho _ h₂).mp ((he a).symm.trans h₁)).2, h₁⟩
  by_cases hB : B
  · have h₁ := (hc b (hb hB)).mpr ⟨hB, rfl⟩
    have h₂ : IsClosed ({e b} : Set X) := by simpa using e.isClosedMap _ (hb hB)
    exact ⟨b, ((hc _ h₂).mp ((he b).symm.trans h₁)).2, h₁⟩
  have hH := (hM.resolve_left hA).resolve_left hB
  have hd := (hs d).mpr (Or.inr (Or.inr ⟨hH, rfl⟩))
  have he' := (hs (e d)).mp ((he d).symm.trans hd)
  exact ⟨d, by simpa [hA, hB, hH] using he', hd⟩

omit [T0Space X] in
/-- The D-space condition fails if a closed point is not marked, or
if there are no closed singleton fibres. -/
theorem not_dSpace [ArtinianSpace X] (h : IndiscreteFibres m p) {a b c : X} {B : Prop}
    (hc : ∀ x : X, IsClosed ({x} : Set X) → (m x = 1 ↔ B ∧ x = b))
    (hb : B → IsClosed ({c} : Set X) ∧ c ≠ b) : ¬VanDouwenDSpace Y := by
  intro hd
  obtain ⟨x, -, hx, hm⟩ := h.dSpace_iff.mp hd a
  obtain ⟨hcl, hne⟩ := hb (((hc x hx).mp hm).1)
  obtain ⟨z, hz, hz', h₁⟩ := h.dSpace_iff.mp hd c
  have he : z = c := hz.mem_closed hcl (mem_singleton c)
  exact hne (he.symm.trans ((hc z hz').mp h₁).2)

/-- Local injective path connectedness when only one non-closed isolated
point may have a small fibre and all fibres are bounded by κ. -/
theorem paths [ArtinianSpace X] (h : IndiscreteFibres m p) {a : X}
    (ha : IsOpen ({a} : Set X)) (hna : ¬IsClosed ({a} : Set X)) {R : Prop}
    (hR : R → m a ≤ 2) {κ : Cardinal.{u}} (hb : m a ≤ κ)
    (hh : ¬R → ∀ x : X, IsOpen ({x} : Set X) → m x = κ) :
    LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ ¬R := by
  rw [h.local_paths_iff]
  constructor
  · intro hl
    have hge : 𝔠 ≤ m a := le_of_not_gt fun hsmall ↦ hna (hl _ ha hsmall).1
    have htwo : (2 : Cardinal.{u}) < 𝔠 := ofNat_lt_aleph0.trans aleph0_lt_continuum
    exact ⟨hge.trans hb, fun h' ↦ htwo.not_ge (hge.trans (hR h'))⟩
  rintro ⟨hl, hm⟩ x hx hsmall
  exact False.elim (hl.not_gt ((hh hm x hx) ▸ hsmall))

end TopologyByExample.MarkedFibres.InfiniteBase
