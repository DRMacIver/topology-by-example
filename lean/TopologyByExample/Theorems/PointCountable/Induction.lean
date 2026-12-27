/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Club

/-!
# The cardinal induction for almost disjoint families

CH supplies the base step up to the continuum. The only possible first
failure then lies just above a singular cardinal of countable cofinality
when GCH holds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open Cardinal CantorColouring
open Order
open scoped Ordinal

variable {X : Type} {R : X → Set X} {μ : Cardinal.{0}}

/-- The exceptional step of the induction. -/
theorem successor_step (hr : AlmostDisjointRows R) (hm : 𝔠 < μ)
    (hc : μ.ord.cof = ℵ₀) (hp : ∀ ν < μ, ν ^ ℵ₀ ≤ μ) (ha : WeakApproach μ)
    (hx : #X = succ μ) (ih : ∀ S : Set X, #S < #X → Trimmable R S) :
    Trimmable R Set.univ := by
  have h := aleph0_le_continuum.trans hm.le
  obtain ⟨e⟩ : Nonempty (X ≃ Idx (succ μ)) := Cardinal.eq.mp (hx.trans (mk_idx _).symm)
  obtain ⟨E, he, hb⟩ := matrix h hc e.injective
  obtain ⟨F, hf⟩ := exists_control_for (hits_mono R) (mk_hits hr) e h hp E hb
  obtain ⟨C, hC, hg⟩ := ha F
  obtain ⟨f, hpair⟩ := pair_control hr h e
  have hl := ((aleph0_le_continuum.trans_lt hm).trans (lt_succ _)).trans_eq (cof_next h).symm
  let D := C ∩ {a | ∀ b < a, F {b} < a} ∩ {a | ∀ b < a, f b < a}
  have hd : IsClub D :=
    (hC.inter hl.ne' (club_closed h (fun i ↦ F {i}))).inter hl.ne' (club_closed h f)
  have hcut : ∀ a ∈ D, Cut R (e ⁻¹' Iio a) := by
    intro a hD
    refine cut_of_good (goodCutFor_of_approached h (hg a hD.1.1) hD.1.2 he hf) ?_
    intro x y hax hay b hb
    exact (hpair (max (e x) (e y)) _ _ (le_max_left _ _) (le_max_right _ _) b hb).trans
      (hD.2 _ (max_lt hax hay))
  let P (i : D) := e ⁻¹' Iio i.val
  refine PointCountable.of_chain P ?_ (club_before hd e hcut) (fun i ↦ ih _ ?_)
  · intro x
    obtain ⟨i, hi⟩ := above ((mk_unit.trans_lt one_lt_aleph0).trans hl)
      (fun _ : Unit ↦ e x)
    obtain ⟨j, hj, hij⟩ := hd.isCofinal i
    exact ⟨⟨j, hj⟩, (hi ()).trans_le hij⟩
  rw [hx, ← mk_image_eq e.injective]
  exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans_lt (mk_before _)

/-- Recover a trimming on a square from one on the induced relation. -/
theorem restrict (S : Set X)
    (h : Trimmable (fun x : S ↦ Subtype.val ⁻¹' R x) Set.univ) :
    Trimmable R S := by
  classical
  obtain ⟨T, ht, hf⟩ := h
  let F x := if hx : x ∈ S then Subtype.val '' T ⟨x, hx⟩ else ∅
  refine ⟨F, fun x hx ↦ ?_, fun b hb ↦ ?_⟩
  · simpa only [F, dite_eq_left hx] using (ht ⟨x, hx⟩ (mem_univ _)).image Subtype.val
  refine ((hf ⟨b, hb⟩ (mem_univ _)).image Subtype.val).subset ?_
  rintro x ⟨hx, hxb, hne⟩
  refine ⟨⟨x, hx⟩, ⟨mem_univ _, hxb, ?_⟩, rfl⟩
  intro ht
  apply hne
  simp only [F, dite_eq_left hx]
  exact ⟨⟨b, hb⟩, ht, rfl⟩

/-- A minimum failure must be at a jump of the countable power. -/
theorem failure (hr : AlmostDisjointRows R) (hch : continuum.{0} = ℵ₁)
    (hn : ¬Trimmable R Set.univ) (ih : ∀ S : Set X, #S < #X → Trimmable R S) :
    ∃ μ < #X, #X ≤ μ ^ ℵ₀ ∧ 𝔠 < μ ∧ μ.ord.cof = ℵ₀ ∧ μ.IsSingular := by
  have hc : 𝔠 < #X := lt_of_not_ge fun h ↦ hn (small hr (h.trans_eq hch))
  apply jump hc
  by_contra! h
  refine hn (regular_step hr (aleph0_le_continuum.trans hc.le) ?_ ih)
  intro κ hκ
  let ν := max 𝔠 κ
  have hν : 𝔠 ≤ ν := le_max_left _ _
  have hμ := self_le_power ν one_le_aleph0
  exact ⟨ν ^ ℵ₀, h ν (max_lt hc hκ), (aleph0_le_continuum.trans hν).trans hμ,
    by rw [← power_mul, mul_eq_self le_rfl], (le_max_right _ _).trans hμ⟩

/-- It suffices to supply the exceptional steps below the size of the relation. -/
theorem induction {κ : Cardinal.{0}} (hch : continuum.{0} = ℵ₁)
    (hc : ∀ (Y : Type) (A : Y → Set Y), AlmostDisjointRows A → #Y ≤ κ →
      (∀ S : Set Y, #S < #Y → Trimmable A S) →
      ∀ μ < #Y, #Y ≤ μ ^ ℵ₀ → 𝔠 < μ → μ.ord.cof = ℵ₀ → μ.IsSingular →
        Trimmable A Set.univ)
    (hr : AlmostDisjointRows R) (hx : #X ≤ κ) : Trimmable R Set.univ := by
  let T := {ν : Cardinal.{0} | ∃ (Y : Type) (A : Y → Set Y),
    AlmostDisjointRows A ∧ #Y = ν ∧ ¬Trimmable A Set.univ}
  by_contra hn
  have hm : #X ∈ T := ⟨X, R, hr, rfl, hn⟩
  have ht : T.Nonempty := ⟨_, hm⟩
  let ν := wellFounded_lt.min T ht
  have hv : ν ≤ #X := le_of_not_gt (wellFounded_lt.not_lt_min T hm)
  obtain ⟨Y, A, ha, he, hf⟩ := (wellFounded_lt.min_mem T ht : ν ∈ T)
  have ih (S : Set Y) (hs : #S < #Y) : Trimmable A S := by
    apply restrict
    by_contra hu
    have hd : AlmostDisjointRows (fun x : S ↦ Subtype.val ⁻¹' A x) :=
      fun _ _ h ↦ (ha (Subtype.val_injective.ne h)).preimage Subtype.val_injective.injOn
    exact wellFounded_lt.not_lt_min T
      (show #S ∈ T from ⟨S, _, hd, rfl, hu⟩) (hs.trans_eq he)
  obtain ⟨μ, hμ, hp, hm, hω, hs⟩ := failure ha hch hf ih
  exact hf (hc Y A ha (he.le.trans (hv.trans hx)) ih μ hμ hp hm hω hs)

/-- Under CH alone, this handles all relations of size at most ℵω. -/
theorem up_to_aleph_omega (hr : AlmostDisjointRows R) (hch : continuum.{0} = ℵ₁)
    (hx : #X ≤ ℵ_ ω) : Trimmable R Set.univ := by
  refine PointCountable.induction hch ?_ hr hx
  intro Y A _ hy _ μ hm _ _ _ hs
  exact ((hm.trans_le hy).not_ge hs.aleph_omega0_le).elim

theorem of_gch (hg : Cardinals.GCH.{0})
    (ha : ∀ μ : Cardinal.{0}, 𝔠 < μ → μ.ord.cof = ℵ₀ → μ.IsSingular → WeakApproach μ)
    (hr : AlmostDisjointRows R) : Trimmable R Set.univ := by
  have hch : continuum.{0} = ℵ₁ := (hg ℵ₀ le_rfl).trans succ_aleph0
  refine PointCountable.induction (κ := #X) hch ?_ hr le_rfl
  intro Y A hh _ ih μ hμ hp hc hω hs
  have hm := aleph0_lt_continuum.trans hc
  have hy := (hp.trans (countable_power hg hm.le)).antisymm (succ_le_of_lt hμ)
  refine successor_step hh hc hω ?_ (ha _ hc hω hs) hy ih
  intro ν hv
  have hb : ℵ₀ ≤ max ℵ₀ ν := le_max_left _ _
  exact ((power_le_power_right (le_max_right _ _)).trans (countable_power hg hb)).trans
    (hs.isSuccLimit.succ_lt (max_lt hm hv)).le

end TopologyByExample.PointCountable
