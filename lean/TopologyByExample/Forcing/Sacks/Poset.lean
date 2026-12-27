/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sequence.Binary

/-!
# Sacks forcing

A Sacks tree is a nonempty set of finite binary sequences which is closed under initial segments and
in which every node has a splitting extension. Sacks forcing `sacksPoset M` consists of the Sacks
trees of the model `M`, ordered by inclusion.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A node `t` splits in a binary tree `T` if both binary extensions belong to `T`. -/
def SacksSplit (T t : ZFSet.{u}) : Prop :=
  snoc t ∅ ∈ T ∧ snoc t (zfNat.{u} 1) ∈ T

/-- Structural requirements for a Sacks (perfect binary) tree. -/
def SacksShape (T : ZFSet.{u}) : Prop :=
  ∅ ∈ T ∧ (∀ t ∈ T, ∀ u ∈ finSeqs ZFSet.omega.{u}, u ⊆ t → u ∈ T) ∧
    ∀ t ∈ T, ∃ u ∈ T, t ⊆ u ∧ SacksSplit T u

/-- A Sacks tree internal to `M`. -/
def IsSacksTree (M : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  T ∈ M ∧ T ⊆ rndBinSeqs.{u} ∧ SacksShape T

/-- The subtree of `T` consisting of all nodes comparable with `t`. -/
abbrev sacksSubtree (T t : ZFSet.{u}) : ZFSet.{u} := laverSubtree T t

section Structural

omit [TransitiveModel M]

theorem SacksSplit.mono {S T t : ZFSet.{u}} (h : SacksSplit S t) (hST : S ⊆ T) :
    SacksSplit T t :=
  ⟨hST h.1, hST h.2⟩

theorem IsSacksTree.subset_finSeqs {T : ZFSet.{u}} (h : IsSacksTree M T) :
    T ⊆ finSeqs ZFSet.omega.{u} :=
  fun _ hx => rndBinSeqs_subset_finSeqs (h.2.1 hx)

theorem IsSacksTree.prefix_mem {T t u : ZFSet.{u}} (h : IsSacksTree M T) (ht : t ∈ T)
    (hu : u ∈ finSeqs ZFSet.omega.{u}) (hut : u ⊆ t) : u ∈ T :=
  h.2.2.2.1 t ht u hu hut

theorem IsSacksTree.exists_split {T t : ZFSet.{u}} (h : IsSacksTree M T) (ht : t ∈ T) :
    ∃ u ∈ T, t ⊆ u ∧ SacksSplit T u :=
  h.2.2.2.2 t ht

theorem SacksSplit.subtree {T s t : ZFSet.{u}} (h : SacksSplit T t) (hst : s ⊆ t) :
    SacksSplit (sacksSubtree T s) t :=
  ⟨ZFSet.mem_sep.mpr ⟨h.1, Or.inr (fun _ hx => subset_snoc t ∅ (hst hx))⟩,
   ZFSet.mem_sep.mpr ⟨h.2, Or.inr (fun _ hx => subset_snoc t (zfNat 1) (hst hx))⟩⟩

end Structural

/-- Restricting a Sacks tree to the cone of any of its nodes yields a Sacks tree. -/
theorem IsSacksTree.subtree {T t : ZFSet.{u}} (h : IsSacksTree M T) (ht : t ∈ T) :
    IsSacksTree M (sacksSubtree T t) := by
  refine ⟨laverSubtree_mem h.1 (trans h.1 ht), fun _ hx => h.2.1 (ZFSet.mem_sep.mp hx).1,
    ZFSet.mem_sep.mpr ⟨h.2.2.1, Or.inl (ZFSet.empty_subset _)⟩, ?_, ?_⟩
  · intro v hv w hw hwv
    obtain ⟨hvT, hc⟩ := ZFSet.mem_sep.mp hv
    refine ZFSet.mem_sep.mpr ⟨h.prefix_mem hvT hw hwv, ?_⟩
    rcases hc with hvt | htv
    · exact Or.inl (fun _ hx => hvt (hwv hx))
    · exact finSeqs_prefix_linear hw (h.subset_finSeqs ht) (h.subset_finSeqs hvT) hwv htv
  · intro v hv
    obtain ⟨hvT, hvt | htv⟩ := ZFSet.mem_sep.mp hv
    · obtain ⟨w, hw, htw, hs⟩ := h.exists_split ht
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr htw⟩, fun _ hx => htw (hvt hx), hs.subtree htw⟩
    · obtain ⟨w, hw, hvw, hs⟩ := h.exists_split hvT
      have htw : t ⊆ w := fun _ hx => hvw (htv hx)
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr htw⟩, hvw, hs.subtree htw⟩

/-- Bounded-formula version of `SacksShape` with parameters `(T, ∅, 1, finSeqs ω)`. -/
def SacksShapeOn (T e o F : ZFSet.{u}) : Prop :=
  e ∈ T ∧ (∀ t ∈ T, ∀ u ∈ F, u ⊆ t → u ∈ T) ∧
    ∀ t ∈ T, ∃ u ∈ T, t ⊆ u ∧ snoc u e ∈ T ∧ snoc u o ∈ T

theorem PureDelta0.sacksShape : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    SacksShapeOn (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  (PureDelta0.mem 1 0).and
    ((PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2)))).and
      (PureDelta0.ball 0 (PureDelta0.bex 1 ((PureDelta0.subset 1 0).and
        ((PureDelta0.snoc_mem 2 0 3).and (PureDelta0.snoc_mem 2 0 4))))))

theorem definable_sacksShape : Definable1 M SacksShape := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have h1M : zfNat.{u} 1 ∈ M := trans omega_mem (zfNat_mem_omega 1)
  have hFM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem omega_mem
  exact PureDelta0.sacksShape.toDefinable1 [∅, zfNat.{u} 1, finSeqs ZFSet.omega.{u}] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl <;> assumption)

/-- The set of Sacks trees in `M`. -/
def sacksP (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep SacksShape (powersetIn M rndBinSeqs.{u})

theorem sacksP_mem : sacksP M ∈ M :=
  sep_mem_of_definable definable_sacksShape (powersetIn_mem rndBinSeqs_mem)

theorem mem_sacksP {T : ZFSet.{u}} : T ∈ sacksP M ↔ IsSacksTree M T := by
  rw [sacksP, ZFSet.mem_sep, mem_powersetIn rndBinSeqs_mem]
  exact and_assoc

/-- The Sacks forcing order: reverse inclusion (`S ⊆ T`). -/
def sacksLe (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ S T, p = ZFSet.pair S T ∧ S ⊆ T) (ZFSet.prod (sacksP M) (sacksP M))

theorem sacksLe_mem : sacksLe M ∈ M :=
  sep_mem_of_definable
    ((PureDelta0.bex_pair 0 (PureDelta0.subset 1 0)).toDefinable1 [] (by simp))
    (prod_mem sacksP_mem sacksP_mem)

theorem mem_sacksLe {S T : ZFSet.{u}} :
    ZFSet.pair S T ∈ sacksLe M ↔ IsSacksTree M S ∧ IsSacksTree M T ∧ S ⊆ T := by
  rw [sacksLe, ZFSet.mem_sep, ZFSet.pair_mem_prod, mem_sacksP, mem_sacksP]
  constructor
  · rintro ⟨⟨hS, hT⟩, U, V, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨hS, hT, h⟩
  · rintro ⟨hS, hT, h⟩
    exact ⟨⟨hS, hT⟩, _, _, rfl, h⟩

theorem rndBinSeqs_isSacksTree : IsSacksTree M rndBinSeqs.{u} :=
  ⟨rndBinSeqs_mem, fun _ h => h, empty_mem_rndBinSeqs,
   fun _ ht _ hu hut => prefix_mem_rndBinSeqs ht hu hut,
   fun t ht => ⟨t, ht, fun _ h => h, snoc_mem_rndBinSeqs ht empty_mem_zfNat_two,
     snoc_mem_rndBinSeqs ht zfNat_one_mem_two⟩⟩

/-- Sacks forcing as a `ForcingPoset M`, with top element `rndBinSeqs`. -/
def sacksPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := sacksP M
  le := sacksLe M
  one := rndBinSeqs.{u}
  P_mem := sacksP_mem
  le_mem := sacksLe_mem
  one_mem := rndBinSeqs_mem
  one_mem_P := mem_sacksP.mpr rndBinSeqs_isSacksTree
  le_subset := ZFSet.sep_subset
  le_refl := fun _ h => mem_sacksLe.mpr ⟨mem_sacksP.mp h, mem_sacksP.mp h, fun _ hx => hx⟩
  le_trans := fun _ _ _ h k => by
    obtain ⟨hp, -, hpq⟩ := mem_sacksLe.mp h
    obtain ⟨-, hr, hqr⟩ := mem_sacksLe.mp k
    exact mem_sacksLe.mpr ⟨hp, hr, fun _ hx => hqr (hpq hx)⟩
  le_one := fun _ h => mem_sacksLe.mpr
    ⟨mem_sacksP.mp h, rndBinSeqs_isSacksTree, (mem_sacksP.mp h).2.1⟩

theorem sacksPoset_le_iff {S T : ZFSet.{u}} :
    (sacksPoset M).Le S T ↔ IsSacksTree M S ∧ IsSacksTree M T ∧ S ⊆ T :=
  mem_sacksLe

theorem sacksSubtree_le {T t : ZFSet.{u}} (hT : IsSacksTree M T) (ht : t ∈ T) :
    (sacksPoset M).Le (sacksSubtree T t) T :=
  mem_sacksLe.mpr ⟨hT.subtree ht, hT, ZFSet.sep_subset⟩

end TopologyByExample.Forcing
