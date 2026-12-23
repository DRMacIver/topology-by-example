/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner

/-!
# Separation in normal spaces of character `ℵ₁`

Diamond for stationary systems implies that each normal `T₁` space in which every point has a
neighbourhood base of size at most `ℵ₁` is `ℵ₁`-collectionwise Hausdorff. This is Fleissner's
theorem. The first countable case is
`CompactHausdorff.diamondStat_aleph_one_normal_firstCountable_separated`, with the same proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Order Set Topology

universe u

namespace TopologyByExample.CompactHausdorff

open OrdinalCombinatorics

/-- **Fleissner's theorem at `ℵ₁`.** Assume diamond for stationary systems at `ℵ₁`. In a normal `T₁`
space in which every point has a neighbourhood base of size at most `ℵ₁`, the points of each closed
discrete set of size at most `ℵ₁` have pairwise disjoint open neighbourhoods. -/
theorem diamondStat_aleph_one_normal_separated
    (hdiam : DiamondForStationarySystemsAt (ℵ₁ : Cardinal.{u}))
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T1Space X]
    (hX : ∀ x : X, ∃ B : Set (Set X), (𝓝 x).HasBasis (· ∈ B) id ∧ #B ≤ ℵ₁)
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ ℵ₁) :
    ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x) ∧
      Pairwise fun x y ↦ Disjoint (U x) (U y) := by
  classical
  have hκinf : (ℵ₀ : Cardinal.{u}) < ℵ₁ := Cardinal.aleph0_lt_aleph_one
  let I := (ℵ₁ : Cardinal.{u}).ord.ToType
  have hIcard : #I = ℵ₁ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hD : #D ≤ #I)
  -- List a base at each point along `ω₁`.
  have hb (y : X) : ∃ b : I → Set X, (𝓝 y).HasBasis (fun _ ↦ True) b := by
    obtain ⟨B, hB, hBc⟩ := hX y
    obtain ⟨V, hV, -⟩ := hB.mem_iff.mp Filter.univ_mem
    have : Nonempty B := ⟨⟨V, hV⟩⟩
    obtain ⟨g⟩ := hBc.trans_eq hIcard.symm
    let b (ξ : I) : B := Function.invFun g ξ
    refine ⟨fun ξ ↦ (b ξ).val, ⟨fun s ↦ hB.mem_iff.trans ⟨fun ⟨W, hW, hs⟩ ↦ ?_,
      fun ⟨ξ, _, hs⟩ ↦ ⟨_, (b ξ).property, hs⟩⟩⟩⟩
    obtain ⟨ξ, hξ⟩ : ∃ ξ, b ξ = ⟨W, hW⟩ := Function.invFun_surjective g.injective ⟨W, hW⟩
    exact ⟨ξ, trivial, by rw [hξ]; exact hs⟩
  choose B hB using hb
  have : Nonempty I := mk_ne_zero_iff.mp (by rw [hIcard]; exact (aleph_pos 1).ne')
  let pt (β : I) (h : ∃ d : D, inj d = β) : X := (h.choose : X)
  let C (β : I) : Set X := if h : ∃ d : D, inj d = β then {pt β h} else ∅
  let N (β : I) (ξ : I) : Set X :=
    if h : ∃ d : D, inj d = β then interior (B (pt β h) ξ) else ∅
  have hC_inj (d : D) : C (inj d) = {(d : X)} := by
    have h : ∃ d' : D, inj d' = inj d := ⟨d, rfl⟩
    simp only [C, h, ↓reduceDIte, pt]
    rw [inj.injective h.choose_spec]
  have hCc (β : I) : IsCompact (C β) := by
    dsimp only [C]; split_ifs
    · exact isCompact_singleton
    · exact isCompact_empty
  have hCdisj : Pairwise fun β₁ β₂ ↦ Disjoint (C β₁) (C β₂) := by
    intro β₁ β₂ hne
    dsimp only [C]
    split_ifs with h₁ h₂
    · refine disjoint_singleton.2 fun heq ↦ hne ?_
      rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
    all_goals simp
  have hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : I | (C β ∩ W).Nonempty}.Subsingleton := by
    intro x
    have hsub : ∀ W : Set X, W ∩ D ⊆ {x} → {β : I | (C β ∩ W).Nonempty}.Subsingleton := by
      intro W hW β₁ h₁ β₂ h₂
      have key : ∀ β, (C β ∩ W).Nonempty → ∃ d : D, inj d = β ∧ (d : X) = x := by
        intro β hβ
        by_cases h : ∃ d : D, inj d = β
        · obtain ⟨y, hyC, hyW⟩ := hβ
          simp only [C, h, ↓reduceDIte, mem_singleton_iff] at hyC
          refine ⟨h.choose, h.choose_spec, ?_⟩
          exact hyC.symm.trans (hW ⟨hyW, hyC ▸ h.choose.property⟩)
        · obtain ⟨y, hyC, -⟩ := hβ
          have hCe : C β = ∅ := dite_eq_right h
          rw [hCe] at hyC
          exact hyC.elim
      obtain ⟨d₁, rfl, hd₁⟩ := key β₁ h₁
      obtain ⟨d₂, rfl, hd₂⟩ := key β₂ h₂
      rw [Subtype.ext (hd₁.trans hd₂.symm)]
    by_cases hx : x ∈ D
    · obtain ⟨u, hu, hux⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hDd x hx
      have hxu : x ∈ u ∩ D := hux.symm ▸ mem_singleton x
      exact ⟨u, hu, hxu.1, hsub u hux.subset⟩
    · exact ⟨Dᶜ, hDc.isOpen_compl, hx, hsub _ fun y ⟨hy, hy'⟩ ↦ (hy hy').elim⟩
  have hNo (β ξ : I) : IsOpen (N β ξ) := by
    dsimp only [N]; split_ifs
    · exact isOpen_interior
    · exact isOpen_empty
  have hCN (β ξ : I) : C β ⊆ N β ξ := by
    dsimp only [C, N]; split_ifs with h
    · exact singleton_subset_iff.2 (mem_interior_iff_mem_nhds.2 ((hB _).mem_of_mem trivial))
    · exact empty_subset _
  have hNbase : ∀ (β : I) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O := by
    intro β O hO hCO
    by_cases h : ∃ d : D, inj d = β
    · have hCe : C β = {pt β h} := dite_eq_left h
      have hy : pt β h ∈ O := hCO (hCe ▸ mem_singleton _)
      obtain ⟨ξ, -, hn⟩ := (hB (pt β h)).mem_iff.1 (hO.mem_nhds hy)
      have hNe : N β ξ = interior (B (pt β h) ξ) := dite_eq_left h
      exact ⟨ξ, hNe ▸ interior_subset.trans hn⟩
    · have hNe : N β (Classical.arbitrary I) = ∅ := dite_eq_right h
      exact ⟨Classical.arbitrary I, hNe ▸ empty_subset O⟩
  have h_lt : ∀ (μ : Type u), #μ < ℵ₁ →
      ∀ (K : μ → Set X), (∀ a, IsCompact (K a)) →
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : μ | (K a ∩ W).Nonempty}.Subsingleton) →
        ∃ O : μ → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
          Pairwise fun a b ↦ Disjoint (O a) (O b) := fun μ hμ K hKc hKd ↦
    normal_cwnClosed_countable (Cardinal.lt_aleph_one_iff.1 hμ) (fun a ↦ (hKc a).isClosed) hKd
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (cwnCompact_regular_stationary_contradiction hκinf Cardinal.isRegular_aleph_one hdiam
      hCc hCdisj hCdisc hNbase hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨O, hOo, hCO, hOdisj⟩ :=
      cwnCompact_regular_nonstationary_sep hκinf
        (fun s hs ↦ h_lt s hs (fun β ↦ C β.val) (fun β ↦ hCc β.val) fun x ↦ by
          obtain ⟨W, hWo, hxW, hsub⟩ := hCdisc x
          exact ⟨W, hWo, hxW, fun b₁ hb₁ b₂ hb₂ ↦ Subtype.ext (hsub hb₁ hb₂)⟩)
        hNo hCN hpnot
    refine ⟨fun d ↦ O (inj d), fun d ↦ ⟨hOo _, ?_⟩, fun a b hab ↦ hOdisj (inj.injective.ne hab)⟩
    exact hCO (inj d) (by rw [hC_inj]; rfl)

end TopologyByExample.CompactHausdorff
