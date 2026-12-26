/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Extend
import TopologyByExample.Forcing.IndependentSplitting.Stationary

/-!
# Compactness for sets of countable ordinals in a transitive model

A box is given by two finite sets `S` and `R` of countable ordinals. It consists of the sets which
contain `S` and are disjoint from `R`. Let `G` be a definable property of boxes which passes to
larger boxes and which holds for one of the two halves whenever it holds for a box. We show that in
the model there is a set all of whose boxes have the property. The set is the leftmost branch of a
tree of height `ω₁`, and is obtained by recursion.

* `exists_branch`: the compactness theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {R R₀ R₁ S S₀ S₁ X w w' x z α β γ : ZFSet.{u}} {G : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A finite nonempty set of countable ordinals has a largest element. -/
theorem exists_largest {S : Set ZFSet.{u}} (hS : S.Finite) (hn : S.Nonempty)
    (h : ∀ x ∈ S, x ∈ aleph1In V) : ∃ γ ∈ S, ∀ x ∈ S, x ∈ γ ∨ x = γ := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact hn.elim fun _ h ↦ h.elim
  | @insert a S _ _ ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · exact ⟨a, .inl rfl, fun x hx ↦ .inr (hx.elim id fun h ↦ h.elim)⟩
    obtain ⟨γ, hγ, hm⟩ := ih hS fun x hx ↦ h x (.inr hx)
    have ho := isOrdinal_aleph1In (M := V)
    have ha := h a (.inl rfl)
    have hg := h γ (.inr hγ)
    rcases (ho.mem ha).mem_trichotomous (ho.mem hg) with h1 | h1 | h1
    · refine ⟨γ, .inr hγ, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      exacts [.inl h1, hm x hx]
    · refine ⟨γ, .inr hγ, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      exacts [.inr h1, hm x hx]
    · refine ⟨a, .inl rfl, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      · exact .inr rfl
      · rcases hm x hx with h2 | rfl
        exacts [.inl (mem_of_mem ha h2 h1), .inl h1]

/-- A finite set of countable ordinals of the model has a strict upper bound. -/
theorem exists_strict_bound {S : Set ZFSet.{u}} (hS : S.Finite)
    (h : ∀ x ∈ S, x ∈ aleph1In V) : ∃ β ∈ aleph1In V, ∀ x ∈ S, x ∈ β := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact ⟨_, omega_mem_aleph1In, fun _ h ↦ h.elim⟩
  obtain ⟨γ, hγ, hm⟩ := exists_largest hS hn h
  obtain ⟨β, hβ, hγβ, -⟩ := exists_above (h γ hγ) (h γ hγ)
  refine ⟨β, hβ, fun x hx ↦ ?_⟩
  rcases hm x hx with h | rfl
  exacts [mem_of_mem hβ h hγβ, hγβ]

/-- All boxes below `β` around the set `w ∩ β ∪ {β}` have the property. -/
private def Next (V : Set ZFSet.{u}) [TransitiveModel V] (G : ZFSet.{u} → ZFSet.{u} → Prop)
    (S₀ R₀ w β : ZFSet.{u}) : Prop :=
  ∀ S ∈ fins V (aleph1In V), ∀ R ∈ fins V (aleph1In V), (∀ x ∈ S, x ∈ w ∧ x ∈ β ∨ x = β) →
    (∀ x ∈ R, x ∈ β ∧ x ∉ w) → G (S₀ ∪ S) (R₀ ∪ R)

/-- The set `w` is the leftmost branch below `α`. -/
private def Approx (V : Set ZFSet.{u}) [TransitiveModel V] (G : ZFSet.{u} → ZFSet.{u} → Prop)
    (S₀ R₀ w α : ZFSet.{u}) : Prop :=
  ∀ β ∈ α, β ∈ w ↔ Next V G S₀ R₀ w β

private theorem next_congr (h : ∀ x ∈ β, x ∈ w ↔ x ∈ w') :
    Next V G S₀ R₀ w β ↔ Next V G S₀ R₀ w' β := by
  refine forall₂_congr fun S _ ↦ forall₂_congr fun R _ ↦ imp_congr ?_ (imp_congr ?_ .rfl)
  · exact forall₂_congr fun x _ ↦ or_congr_left (and_congr_left fun hx ↦ h x hx)
  · exact forall₂_congr fun x _ ↦ and_congr_right fun hx ↦ not_congr (h x hx)

private theorem definable_next (hG : Definable2 V G) (hS : S₀ ∈ V) (hR : R₀ ∈ V) :
    Definable2 V (Next V G S₀ R₀) := by
  have hF := fin_mem (aleph1In_mem (M := V))
  unfold Next
  tvdef [hG]

private theorem definable_approx (hG : Definable2 V G) (hS : S₀ ∈ V) (hR : R₀ ∈ V) :
    Definable2 V (Approx V G S₀ R₀) := by
  have hN := definable_next hG hS hR
  unfold Approx
  tvdef [hN]

/-- The leftmost branch exists in the model. -/
private theorem exists_approx (hG : Definable2 V G) (hS : S₀ ∈ V) (hR : R₀ ∈ V) :
    ∃ z ∈ V, z ⊆ aleph1In V ∧ Approx V G S₀ R₀ z (aleph1In V) := by
  have hA := definable_approx hG hS hR
  have htr {γ β : ZFSet.{u}} (hβ : β ∈ aleph1In V) (h : γ ∈ β) : ∀ x ∈ γ, x ∈ β :=
    fun x hx ↦ mem_of_mem hβ hx h
  -- uniqueness
  have huniq {w w' α : ZFSet.{u}} (hα : α ∈ aleph1In V) (h : Approx V G S₀ R₀ w α)
      (h' : Approx V G S₀ R₀ w' α) : ∀ β, β ∈ α → (β ∈ w ↔ β ∈ w') := fun β ↦ by
    induction β using ZFSet.inductionOn with
    | _ β ih =>
      intro hβ
      rw [h β hβ, h' β hβ]
      exact next_congr fun x hx ↦ ih x hx (htr hα hβ x hx)
  let P (β : ZFSet.{u}) := ∃ α ∈ aleph1In V, ∃ w ∈ V, β ∈ α ∧ Approx V G S₀ R₀ w α ∧ β ∈ w
  have hz : ZFSet.sep P (aleph1In V) ∈ V := sep_mem_of_definable (by tvdef [hA]) aleph1In_mem
  refine ⟨_, hz, ZFSet.sep_subset, fun β ↦ ?_⟩
  induction β using ZFSet.inductionOn with
  | _ β ih =>
    intro hβ
    have ih' (γ) (hγ : γ ∈ β) := ih γ hγ (mem_aleph1 hβ hγ)
    constructor
    · intro h
      obtain ⟨-, α, hα, w, hw, hβα, hwα, hβw⟩ := ZFSet.mem_sep.mp h
      refine (next_congr fun x hx ↦ ?_).mp ((hwα β hβα).mp hβw)
      exact huniq hβ (fun γ hγ ↦ hwα γ (htr hα hβα γ hγ)) ih' x hx
    · intro h
      have hs := IndependentSplitting.succ_mem_aleph1 hβ
      have hwV := insert_mem (TransitiveModel.trans aleph1In_mem hβ)
        (inter_mem hz (TransitiveModel.trans aleph1In_mem hβ))
      have hw {x : ZFSet.{u}} (hx : x ∈ β) :
          x ∈ insert β (ZFSet.sep P (aleph1In V) ∩ β) ↔ x ∈ ZFSet.sep P (aleph1In V) := by
        rw [ZFSet.mem_insert_iff, ZFSet.mem_inter, and_iff_left hx]
        exact or_iff_right (by rintro rfl; exact ZFSet.mem_irrefl _ hx)
      refine ZFSet.mem_sep.mpr ⟨hβ, _, hs, _, hwV, ZFSet.mem_insert _ _, fun γ hγ ↦ ?_,
        ZFSet.mem_insert _ _⟩
      rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
      · exact iff_of_true (ZFSet.mem_insert _ _) ((next_congr fun x hx ↦ hw hx).mpr h)
      · exact (hw hγ).trans ((ih' γ hγ).trans (next_congr fun x hx ↦ hw (htr hβ hγ x hx)).symm)

/-- **Compactness.** If a definable property of boxes passes to larger boxes and to one half of each
box, then some set in the model has only boxes with this property. -/
theorem exists_branch (hG : Definable2 V G)
    (hmono : ∀ S R S' R', G S R → S' ⊆ S → R' ⊆ R → G S' R')
    (hdisj : ∀ S R, G S R → ∀ x ∈ S, x ∉ R)
    (hsplit : ∀ S ∈ fins V (aleph1In V), ∀ R ∈ fins V (aleph1In V), ∀ α ∈ aleph1In V, G S R →
      G (insert α S) R ∨ G S (insert α R))
    (hS₀ : S₀ ∈ fins V (aleph1In V)) (hR₀ : R₀ ∈ fins V (aleph1In V)) (h₀ : G S₀ R₀) :
    ∃ z ∈ V, z ⊆ aleph1In V ∧ S₀ ⊆ z ∧ (∀ x ∈ R₀, x ∉ z) ∧ ∀ S ∈ fins V (aleph1In V),
      ∀ R ∈ fins V (aleph1In V), S ⊆ z → (∀ x ∈ R, x ∉ z) → G S R := by
  have hΩ := aleph1In_mem (M := V)
  have hF := fin_mem hΩ
  obtain ⟨z, hz, hzs, hA⟩ := exists_approx hG (TransitiveModel.trans hF hS₀)
    (TransitiveModel.trans hF hR₀)
  have hfin {S S' : ZFSet.{u}} (hS : S ∈ fins V (aleph1In V)) (h : S' ⊆ S) :
      S' ∈ fins V (aleph1In V) := by
    obtain ⟨h1, h2⟩ := (mem_fin hΩ).mp hS
    exact (mem_fin hΩ).mpr ⟨fun _ hx ↦ h1 (h hx), h2.subset fun _ hx ↦ h hx⟩
  -- boxes below countable ordinals
  have key : ∀ β, β ∈ aleph1In V → ∀ S ∈ fins V (aleph1In V), ∀ R ∈ fins V (aleph1In V),
      (∀ x ∈ S, x ∈ z ∧ x ∈ β) → (∀ x ∈ R, x ∈ β ∧ x ∉ z) → G (S₀ ∪ S) (R₀ ∪ R) := fun β ↦ by
    induction β using ZFSet.inductionOn with
    | _ β ih =>
      intro hβ S hS R hR hSz hRz
      have hU := union_mem_fins hΩ hS hR
      obtain ⟨hUs, hUf⟩ := (mem_fin hΩ).mp hU
      rcases Set.eq_empty_or_nonempty {x | x ∈ S ∪ R} with he | hn
      · refine hmono _ _ _ _ h₀ (fun x hx ↦ (ZFSet.mem_union.mp hx).resolve_right fun h ↦ ?_)
          fun x hx ↦ (ZFSet.mem_union.mp hx).resolve_right fun h ↦ ?_
        · exact (he ▸ (ZFSet.mem_union.mpr (.inl h) : x ∈ S ∪ R) : x ∈ (∅ : Set ZFSet.{u}))
        · exact (he ▸ (ZFSet.mem_union.mpr (.inr h) : x ∈ S ∪ R) : x ∈ (∅ : Set ZFSet.{u}))
      obtain ⟨γ, hγ, hmax⟩ := exists_largest hUf hn fun x hx ↦ hUs hx
      have hγβ : γ ∈ β := (ZFSet.mem_union.mp hγ).elim (fun h ↦ (hSz γ h).2) fun h ↦ (hRz γ h).1
      have hγΩ := mem_aleph1 hβ hγβ
      have hSm (x) (hx : x ∈ S) := hmax x (ZFSet.mem_union.mpr (.inl hx))
      have hRm (x) (hx : x ∈ R) := hmax x (ZFSet.mem_union.mpr (.inr hx))
      by_cases hγz : γ ∈ z
      · refine (hA γ hγΩ).mp hγz S hS R hR (fun x hx ↦ (hSm x hx).imp_left fun h ↦
          ⟨(hSz x hx).1, h⟩) fun x hx ↦ ⟨(hRm x hx).resolve_right ?_, (hRz x hx).2⟩
        rintro rfl
        exact (hRz x hx).2 hγz
      · have hnot := (not_congr (hA γ hγΩ)).mp hγz
        unfold Next at hnot
        push Not at hnot
        obtain ⟨S₁, hS₁, R₁, hR₁, h1, h2, h3⟩ := hnot
        have hS' : ZFSet.sep (· ≠ γ) (S ∪ S₁) ∈ fins V (aleph1In V) :=
          hfin (union_mem_fins hΩ hS hS₁) ZFSet.sep_subset
        have hR' : ZFSet.sep (· ≠ γ) (R ∪ R₁) ∈ fins V (aleph1In V) :=
          hfin (union_mem_fins hΩ hR hR₁) ZFSet.sep_subset
        have hold := ih γ hγβ hγΩ _ hS' _ hR' (fun x hx ↦ by
          obtain ⟨hx, hne⟩ := ZFSet.mem_sep.mp hx
          rcases ZFSet.mem_union.mp hx with hx | hx
          · exact ⟨(hSz x hx).1, (hSm x hx).resolve_right hne⟩
          · exact (h1 x hx).resolve_right hne) fun x hx ↦ by
          obtain ⟨hx, hne⟩ := ZFSet.mem_sep.mp hx
          rcases ZFSet.mem_union.mp hx with hx | hx
          · exact ⟨(hRm x hx).resolve_right hne, (hRz x hx).2⟩
          · exact h2 x hx
        rcases hsplit _ (union_mem_fins hΩ hS₀ hS') _ (union_mem_fins hΩ hR₀ hR') γ hγΩ hold
          with h | h
        · refine (h3 (hmono _ _ _ _ h (fun x hx ↦ ?_) fun x hx ↦ ?_)).elim
          · by_cases hne : x = γ
            · exact hne ▸ ZFSet.mem_insert _ _
            refine ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp_right
              fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.mem_union.mpr (.inr h), hne⟩))
          · refine ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp_right fun h' ↦
              ZFSet.mem_sep.mpr ⟨ZFSet.mem_union.mpr (.inr h'), ?_⟩)
            rintro rfl
            exact ZFSet.mem_irrefl _ (h2 _ h').1
        · refine hmono _ _ _ _ h (fun x hx ↦ ?_) fun x hx ↦ ?_
          · refine ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp_right fun h' ↦
              ZFSet.mem_sep.mpr ⟨ZFSet.mem_union.mpr (.inl h'), ?_⟩)
            rintro rfl
            exact hγz (hSz _ h').1
          · by_cases hne : x = γ
            · exact hne ▸ ZFSet.mem_insert _ _
            exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp_right
              fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.mem_union.mpr (.inl h), hne⟩))
  have hall (S) (hS : S ∈ fins V (aleph1In V)) (R) (hR : R ∈ fins V (aleph1In V)) (h1 : S ⊆ z)
      (h2 : ∀ x ∈ R, x ∉ z) : G (S₀ ∪ S) (R₀ ∪ R) := by
    obtain ⟨hUs, hUf⟩ := (mem_fin hΩ).mp (union_mem_fins hΩ hS hR)
    obtain ⟨β, hβ, hb⟩ := exists_strict_bound hUf fun x hx ↦ hUs hx
    exact key β hβ S hS R hR (fun x hx ↦ ⟨h1 hx, hb x (ZFSet.mem_union.mpr (.inl hx))⟩)
      fun x hx ↦ ⟨hb x (ZFSet.mem_union.mpr (.inr hx)), h2 x hx⟩
  have hsing {x : ZFSet.{u}} (hx : x ∈ aleph1In V) : ({x} : ZFSet.{u}) ∈ fins V (aleph1In V) :=
    (mem_fin hΩ).mpr ⟨fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hx, (Set.finite_singleton x).subset
      fun y hy ↦ ZFSet.mem_singleton.mp hy⟩
  have h0 := empty_mem_fins hΩ
  have hno {P : ZFSet.{u} → Prop} : ∀ x ∈ (∅ : ZFSet.{u}), P x :=
    fun x hx ↦ (ZFSet.notMem_empty x hx).elim
  refine ⟨z, hz, hzs, fun x hx ↦ ?_, fun x hx hxz ↦ ?_, fun S hS R hR h1 h2 ↦
    hmono _ _ _ _ (hall S hS R hR h1 h2) (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  · by_contra hxz
    exact hdisj _ _ (hall ∅ h0 {x} (hsing (((mem_fin hΩ).mp hS₀).1 hx)) hno fun y hy ↦
      ZFSet.mem_singleton.mp hy ▸ hxz) x (ZFSet.mem_union.mpr (.inl hx))
        (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))
  · exact hdisj _ _ (hall {x} (hsing (hzs hxz)) ∅ h0 (fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hxz)
      hno) x (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_union.mpr (.inl hx))

end TopologyByExample.Forcing.SealingTree
