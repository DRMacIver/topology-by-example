/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyInternal
import all TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.PPoint.Chain

/-!
# Tower families from binary trees

Infinite sets of naturals are attached to the nodes of a binary tree of limit height `κ`, almost
decreasing along the branches and almost disjoint at nodes which are not comparable. The node of
height `α` below the branch `X ⊆ κ` is given by the pair of `X` and `α`. Such sets form a tower
family, in every transitive model containing it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerFamily

variable {a b c d : ZFSet.{u}}

/-- Almost disjointness is symmetric. -/
theorem AlmostDisjoint.symm (h : AlmostDisjoint a b) : AlmostDisjoint b a := by
  obtain ⟨k, hk, h⟩ := h
  exact ⟨k, hk, fun n hn hkn hna ↦ h n hna hkn hn⟩

/-- Almost disjointness passes to sets which are almost included. -/
theorem AlmostDisjoint.mono (h : AlmostDisjoint c d) (ha : AlmostSubset a c)
    (hb : AlmostSubset b d) (hω : a ⊆ ZFSet.omega) : AlmostDisjoint a b := by
  obtain ⟨k, hk, h⟩ := h
  obtain ⟨l, hl, ha⟩ := ha
  obtain ⟨m, hm, hb⟩ := hb
  obtain ⟨i, hi, hi'⟩ := omega_max hk hl
  obtain ⟨j, hj, hj'⟩ := omega_max hi hm
  refine ⟨j, hj, fun n hn hjn hnb ↦ ?_⟩
  obtain ⟨hin, hmn⟩ := hj' n (hω hn) hjn
  obtain ⟨hkn, hln⟩ := hi' n (hω hn) hin
  exact h n (ha n hn hln) hkn (hb n hnb hmn)

/-- An infinite set is not almost disjoint from itself. -/
theorem AlmostDisjoint.not_self (h : AlmostDisjoint a a) (ha : IsInfiniteSubOmega a) : False := by
  obtain ⟨k, hk, h⟩ := h
  obtain ⟨n, hn, hkn⟩ := ha.2 k hk
  exact h n hn hkn hn

/-- The sets `b X α` for `X ∈ P` and `α ∈ κ` are attached to the nodes of a binary tree, where the
node depends only on the part of `X` below `α`. -/
structure IsNodes (κ P : ZFSet.{u}) (b : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) : Prop where
  ord : ZFSet.IsOrdinal κ
  succ : ∀ γ ∈ κ, insert γ γ ∈ κ
  sub : ∀ X ∈ P, X ⊆ κ
  infinite : ∀ X ∈ P, ∀ α ∈ κ, IsInfiniteSubOmega (b X α)
  coherent : ∀ X ∈ P, ∀ Y ∈ P, ∀ α ∈ κ, (∀ ξ ∈ α, ξ ∈ X ↔ ξ ∈ Y) → b X α = b Y α
  almost : ∀ X ∈ P, ∀ α ∈ κ, ∀ β ∈ α, AlmostSubset (b X α) (b X β)
  strict : ∀ X ∈ P, ∀ α ∈ κ, ∀ β ∈ α, ¬ AlmostSubset (b X β) (b X α)
  separated : ∀ X ∈ P, ∀ Y ∈ P, ∀ γ ∈ κ, (∀ ξ ∈ γ, ξ ∈ X ↔ ξ ∈ Y) → γ ∈ X → γ ∉ Y →
    ∀ α ∈ κ, ∀ β ∈ κ, γ ∈ α → γ ∈ β → AlmostDisjoint (b X α) (b Y β)

namespace IsNodes

variable {κ P : ZFSet.{u}} {b : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {X Y α β δ : ZFSet.{u}}

/-- Two branches agree below an ordinal or have a least difference below it. -/
private theorem agree_or (X Y δ : ZFSet.{u}) (hδ : δ.IsOrdinal) : (∀ ξ ∈ δ, ξ ∈ X ↔ ξ ∈ Y) ∨
    ∃ γ ∈ δ, (∀ ξ ∈ γ, ξ ∈ X ↔ ξ ∈ Y) ∧ ¬ (γ ∈ X ↔ γ ∈ Y) := by
  by_cases h : ∀ ξ ∈ δ, ξ ∈ X ↔ ξ ∈ Y
  · exact .inl h
  push Not at h
  obtain ⟨ξ, hξ, hne⟩ := h
  obtain ⟨γ, hγ, hmin⟩ := ZFSet.mem_wf.has_min {γ | γ ∈ δ ∧ ¬ (γ ∈ X ↔ γ ∈ Y)}
    ⟨ξ, hξ, fun h ↦ by tauto⟩
  exact .inr ⟨γ, hγ.1, fun ζ hζ ↦ by_contra fun hn ↦
    hmin ζ ⟨hδ.mem_trans hζ hγ.1, hn⟩ hζ, hγ.2⟩

variable (h : IsNodes κ P b)
include h

/-- Nodes above a difference of two branches are almost disjoint. -/
theorem disjoint (hX : X ∈ P) (hY : Y ∈ P) {γ : ZFSet.{u}} (hγ : γ ∈ κ)
    (ha : ∀ ξ ∈ γ, ξ ∈ X ↔ ξ ∈ Y) (hne : ¬ (γ ∈ X ↔ γ ∈ Y)) (hα : α ∈ κ) (hβ : β ∈ κ)
    (hγα : γ ∈ α) (hγβ : γ ∈ β) : AlmostDisjoint (b X α) (b Y β) := by
  by_cases hx : γ ∈ X
  · exact h.separated X hX Y hY γ hγ ha hx (fun hy ↦ hne (iff_of_true hx hy)) α hα β hβ hγα hγβ
  · have hy : γ ∈ Y := by_contra fun hy ↦ hne (iff_of_false hx hy)
    exact (h.separated Y hY X hX γ hγ (fun ξ hξ ↦ (ha ξ hξ).symm) hy hx β hβ α hα hγβ hγα).symm

/-- Along a branch the sets are almost decreasing. -/
theorem almost_of_subset (hX : X ∈ P) (hα : α ∈ κ) (hβ : β ∈ κ) (hs : β ⊆ α) :
    AlmostSubset (b X α) (b X β) := by
  rcases ((h.ord.mem hβ).subset_iff_eq_or_mem (h.ord.mem hα)).mp hs with rfl | hm
  · exact .of_subset fun _ hx ↦ hx
  · exact h.almost X hX α hα β hm

/-- An almost inclusion between two of the sets holds only between comparable nodes. -/
theorem of_almostSubset (hX : X ∈ P) (hY : Y ∈ P) (hα : α ∈ κ) (hβ : β ∈ κ)
    (hs : AlmostSubset (b X α) (b Y β)) : β ⊆ α ∧ ∀ ξ ∈ β, ξ ∈ X ↔ ξ ∈ Y := by
  have hi := h.infinite X hX α hα
  have ha : ∀ ξ ∈ α, ξ ∈ β → (ξ ∈ X ↔ ξ ∈ Y) := by
    intro ξ hξ hξβ
    rcases agree_or X Y ξ ((h.ord.mem hα).mem hξ) with ha | ⟨γ, hγ, ha, hne⟩
    · by_contra hne
      exact ((h.disjoint hX hY (h.ord.mem_trans hξ hα) ha hne hα hβ hξ hξβ).mono
        (.of_subset fun _ hx ↦ hx) hs hi.1).not_self hi
    · have hγα := (h.ord.mem hα).mem_trans hγ hξ
      have hγβ := (h.ord.mem hβ).mem_trans hγ hξβ
      exact (((h.disjoint hX hY (h.ord.mem_trans hγα hα) ha hne hα hβ hγα hγβ).mono
        (.of_subset fun _ hx ↦ hx) hs hi.1).not_self hi).elim
  rcases (h.ord.mem hα).mem_or_subset (h.ord.mem hβ) with hm | hsub
  · have he := h.coherent X hX Y hY α hα fun ξ hξ ↦ ha ξ hξ ((h.ord.mem hβ).mem_trans hξ hm)
    exact (h.strict Y hY β hβ α hm (he ▸ hs)).elim
  · exact ⟨hsub, fun ξ hξ ↦ ha ξ (hsub hξ) hξ⟩

/-- The sets at two nodes are almost nested or almost disjoint. -/
theorem nested (hX : X ∈ P) (hY : Y ∈ P) (hα : α ∈ κ) (hβ : β ∈ κ) :
    AlmostSubset (b X α) (b Y β) ∨ AlmostSubset (b Y β) (b X α) ∨
      AlmostDisjoint (b X α) (b Y β) := by
  -- It is enough to treat the case in which the first node is not higher than the second one.
  have key {X Y α β : ZFSet.{u}} (hX : X ∈ P) (hY : Y ∈ P) (hα : α ∈ κ) (hβ : β ∈ κ)
      (hs : α ⊆ β) : AlmostSubset (b Y β) (b X α) ∨ AlmostDisjoint (b X α) (b Y β) := by
    rcases agree_or X Y α (h.ord.mem hα) with ha | ⟨γ, hγ, ha, hne⟩
    · rw [h.coherent X hX Y hY α hα ha]
      exact .inl (h.almost_of_subset hY hβ hα hs)
    · exact .inr (h.disjoint hX hY (h.ord.mem_trans hγ hα) ha hne hα hβ hγ (hs hγ))
  rcases (h.ord.mem hα).subset_total (h.ord.mem hβ) with hs | hs
  · exact .inr (key hX hY hα hβ hs)
  · exact (key hY hX hβ hα hs).imp_right fun hd ↦ .inr hd.symm

/-- The sets at the nodes, with the branches, form a tower family. -/
theorem isTowerFamilyIn {A B : ZFSet.{u}} (hA : ∀ a, a ∈ A ↔ ∃ X ∈ P, ∃ α ∈ κ, a = b X α)
    (hB : ∀ C, C ∈ B ↔ ∃ X ∈ P, ∀ a, a ∈ C ↔ ∃ α ∈ κ, a = b X α) (N : Set ZFSet.{u}) :
    IsTowerFamilyIn N A B := by
  refine ⟨fun a ha ↦ ?_, fun a ha a' ha' ↦ ?_, fun S _ hS hl ↦ ?_, fun C hC a ha ↦ ?_,
    fun C hC a ha a' ha' ↦ ?_, fun C hC D hD hne ↦ ?_⟩
  · obtain ⟨X, hX, α, hα, rfl⟩ := (hA a).mp ha
    exact h.infinite X hX α hα
  · obtain ⟨X, hX, α, hα, rfl⟩ := (hA a).mp ha
    obtain ⟨Y, hY, β, hβ, rfl⟩ := (hA a').mp ha'
    exact h.nested hX hY hα hβ
  · -- The greatest lower bound is the set at the lowest node on the branch of a lower bound.
    obtain ⟨l, hl, hlS⟩ := hl
    obtain ⟨Y, hY, β, hβ, rfl⟩ := (hA l).mp hl
    obtain ⟨δ, ⟨hδ, hδS⟩, hmin⟩ := ZFSet.mem_wf.has_min
      {δ | δ ∈ κ ∧ ∀ a ∈ S, AlmostSubset (b Y δ) a} ⟨β, hβ, hlS⟩
    refine ⟨_, (hA _).mpr ⟨Y, hY, δ, hδ, rfl⟩, hδS, fun m hm hmS ↦ ?_⟩
    obtain ⟨X, hX, μ, hμ, rfl⟩ := (hA m).mp hm
    have hlow {γ : ZFSet.{u}} (hγ : γ ∈ δ) (ha : ∀ ξ ∈ γ, ξ ∈ X ↔ ξ ∈ Y) (hμγ : μ ⊆ γ) : False := by
      refine hmin μ ⟨hμ, fun a ha' ↦ ?_⟩
        ((h.ord.mem hμ).mem_of_subset_of_mem (h.ord.mem hδ) hμγ hγ)
      rw [← h.coherent X hX Y hY μ hμ fun ξ hξ ↦ ha ξ (hμγ hξ)]
      exact hmS a ha'
    rcases agree_or X Y δ (h.ord.mem hδ) with ha | ⟨γ, hγ, ha, hne⟩
    · rcases (h.ord.mem hμ).mem_or_subset (h.ord.mem hδ) with hm | hs
      · exact (hlow hm (fun ξ hξ ↦ ha ξ ((h.ord.mem hδ).mem_trans hξ hm)) fun _ hx ↦ hx).elim
      · rw [← h.coherent X hX Y hY δ hδ ha]
        exact h.almost_of_subset hX hμ hδ hs
    · have hγκ := h.ord.mem_trans hγ hδ
      rcases (h.ord.mem hγκ).mem_or_subset (h.ord.mem hμ) with hγμ | hs
      · -- All members of `S` lie below the difference of the two branches.
        refine (hmin γ ⟨hγκ, fun a haS ↦ ?_⟩ hγ).elim
        obtain ⟨Z, hZ, ζ, hζ, rfl⟩ := (hA a).mp (hS haS)
        obtain ⟨-, h₁⟩ := h.of_almostSubset hX hZ hμ hζ (hmS _ haS)
        obtain ⟨-, h₂⟩ := h.of_almostSubset hY hZ hδ hζ (hδS _ haS)
        have hγζ : γ ∉ ζ := fun hm ↦ hne ((h₁ γ hm).trans (h₂ γ hm).symm)
        rw [← h.coherent Y hY Z hZ ζ hζ h₂]
        exact h.almost_of_subset hY hγκ hζ
          (((h.ord.mem hγκ).notMem_iff_subset (h.ord.mem hζ)).mp hγζ)
      · exact (hlow hγ ha hs).elim
  · obtain ⟨X, hX, hC⟩ := (hB C).mp hC
    obtain ⟨α, hα, rfl⟩ := (hC a).mp ha
    exact (hA _).mpr ⟨X, hX, α, hα, rfl⟩
  · obtain ⟨X, hX, hC⟩ := (hB C).mp hC
    obtain ⟨α, hα, rfl⟩ := (hC a).mp ha
    obtain ⟨β, hβ, rfl⟩ := (hC a').mp ha'
    rcases (h.ord.mem hα).subset_total (h.ord.mem hβ) with hs | hs
    · exact .inr (h.almost_of_subset hX hβ hα hs)
    · exact .inl (h.almost_of_subset hX hα hβ hs)
  · obtain ⟨X, hX, hC⟩ := (hB C).mp hC
    obtain ⟨Y, hY, hD⟩ := (hB D).mp hD
    rcases agree_or X Y κ h.ord with ha | ⟨γ, hγ, ha, hne'⟩
    · refine (hne ?_).elim
      ext a
      rw [hC, hD]
      exact exists_congr fun α ↦ and_congr_right fun hα ↦ by
        rw [h.coherent X hX Y hY α hα fun ξ hξ ↦ ha ξ (h.ord.mem_trans hξ hα)]
    · have hs := h.succ γ hγ
      exact ⟨_, (hC _).mpr ⟨_, hs, rfl⟩, _, (hD _).mpr ⟨_, hs, rfl⟩,
        h.disjoint hX hY hγ ha hne' hs hs (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _)⟩

/-- Distinct branches give distinct chains. -/
theorem branch_injective {C : ZFSet.{u}} (hX : X ∈ P) (hY : Y ∈ P)
    (hC : ∀ a, a ∈ C ↔ ∃ α ∈ κ, a = b X α) (hC' : ∀ a, a ∈ C ↔ ∃ α ∈ κ, a = b Y α) : X = Y := by
  rcases agree_or X Y κ h.ord with ha | ⟨γ, hγ, ha, hne⟩
  · ext ξ
    exact ⟨fun hξ ↦ (ha ξ (h.sub X hX hξ)).mp hξ, fun hξ ↦ (ha ξ (h.sub Y hY hξ)).mpr hξ⟩
  · have hs := h.succ γ hγ
    obtain ⟨α, hα, he⟩ := (hC' _).mp ((hC _).mpr ⟨_, hs, rfl⟩)
    have h₁ := h.of_almostSubset hX hY hs hα (he ▸ .of_subset fun _ hx ↦ hx)
    have h₂ := h.of_almostSubset hY hX hα hs (he ▸ .of_subset fun _ hx ↦ hx)
    exact (hne (h₂.2 γ (ZFSet.mem_insert _ _)).symm).elim

end IsNodes

end TopologyByExample.Forcing.TowerFamily
