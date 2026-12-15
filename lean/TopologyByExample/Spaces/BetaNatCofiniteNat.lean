/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SierpinskiContinuum
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A locally connected, totally path disconnected space containing `βℕ`

The space is the disjoint union of `βℕ` and a copy of `ℕ`. A set `U` is open when its trace on
`βℕ` is open and, if `U` is nonempty, its trace on `ℕ` is cofinite.

* The trace topology on `βℕ` is its own topology, so `βℕ` embeds.
* Any two nonempty open sets meet (in the copy of `ℕ`), so every open set is connected and the
  space is locally connected.
* The copy of `βℕ` is closed and the points of `ℕ` are closed. Along a path these countably many
  disjoint closed sets pull back to a cover of the unit interval, so by Sierpiński's theorem the
  path lies in one of them: it is constant, or it is a path in `βℕ`, which is totally
  disconnected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BetaNatCofiniteNat

/-- `βℕ` together with a copy of `ℕ`. -/
def Space : Type := Ultrafilter ℕ ⊕ ℕ

/-- The inclusion of `βℕ`. -/
def ι (a : Ultrafilter ℕ) : Space := Sum.inl a

/-- The inclusion of `ℕ`. -/
def κ (n : ℕ) : Space := Sum.inr n

/-- Open sets: open trace on `βℕ`, and cofinite trace on `ℕ` unless empty. -/
def IsOpenSpace (U : Set Space) : Prop :=
  IsOpen (ι ⁻¹' U) ∧ ((ι ⁻¹' U).Nonempty ∨ (κ ⁻¹' U).Nonempty → (κ ⁻¹' U)ᶜ.Finite)

/-- The topology of `Space`. -/
instance : TopologicalSpace Space where
  IsOpen := IsOpenSpace
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    have hU' : (ι ⁻¹' U).Nonempty ∨ (κ ⁻¹' U).Nonempty := by
      rcases h with ⟨x, hx⟩ | ⟨x, hx⟩
      · exact Or.inl ⟨x, hx.1⟩
      · exact Or.inr ⟨x, hx.1⟩
    have hV' : (ι ⁻¹' V).Nonempty ∨ (κ ⁻¹' V).Nonempty := by
      rcases h with ⟨x, hx⟩ | ⟨x, hx⟩
      · exact Or.inl ⟨x, hx.2⟩
      · exact Or.inr ⟨x, hx.2⟩
    rw [preimage_inter, compl_inter]
    exact (hU.2 hU').union (hV.2 hV')
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1, fun h ↦ ?_⟩
    obtain ⟨U, hU, hne⟩ : ∃ U ∈ S, (ι ⁻¹' U).Nonempty ∨ (κ ⁻¹' U).Nonempty := by
      rcases h with ⟨x, hx⟩ | ⟨x, hx⟩
      · obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 hx
        exact ⟨U, hU, Or.inl ⟨x, hxU⟩⟩
      · obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 hx
        exact ⟨U, hU, Or.inr ⟨x, hxU⟩⟩
    exact ((hS U hU).2 hne).subset (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hU)))

/-- The open sets are the sets described by `IsOpenSpace`. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔ IsOpenSpace U := Iff.rfl

/-- A nonempty open set has cofinite trace on `ℕ`. -/
theorem finite_compl_of_isOpen {U : Set Space} (hU : IsOpen U) (hne : U.Nonempty) :
    (κ ⁻¹' U)ᶜ.Finite := by
  refine hU.2 ?_
  obtain ⟨x | n, hx⟩ := hne
  · exact Or.inl ⟨x, hx⟩
  · exact Or.inr ⟨n, hx⟩

/-- Every open set is preconnected. -/
theorem isPreconnected_of_isOpen {W : Set Space} (hW : IsOpen W) : IsPreconnected W := by
  intro u v hu hv _ ⟨p, hpW, hpu⟩ ⟨q, hqW, hqv⟩
  have h1 := finite_compl_of_isOpen (hW.inter hu) ⟨p, hpW, hpu⟩
  have h2 := finite_compl_of_isOpen (hW.inter hv) ⟨q, hqW, hqv⟩
  obtain ⟨n, hn⟩ := (h1.union h2).infinite_compl.nonempty
  simp only [compl_union, compl_compl, mem_inter_iff, mem_preimage] at hn
  exact ⟨κ n, hn.1.1, hn.1.2, hn.2.2⟩

/-- The space is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x U hU ↦ ?_
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
  exact ⟨V, hVU, hV, hxV, ⟨x, hxV⟩, isPreconnected_of_isOpen hV⟩

/-- `βℕ` embeds. -/
theorem isEmbedding_ι : IsEmbedding ι := by
  refine ⟨⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩, fun a b h ↦ Sum.inl_injective h⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hs
    have hpre : ι ⁻¹' (ι '' s ∪ range κ) = s := by
      ext a
      constructor
      · rintro (⟨b, hb, hba⟩ | ⟨n, hn⟩)
        · exact Sum.inl_injective hba ▸ hb
        · exact (Sum.inr_ne_inl hn).elim
      · intro ha
        exact Or.inl ⟨a, ha, rfl⟩
    have hpre' : (κ ⁻¹' (ι '' s ∪ range κ))ᶜ = ∅ := by
      ext n
      simp only [mem_compl_iff, mem_preimage, mem_empty_iff_false, iff_false, not_not]
      exact Or.inr ⟨n, rfl⟩
    refine ⟨ι '' s ∪ range κ, ⟨?_, fun _ ↦ ?_⟩, hpre⟩
    · rw [hpre]
      exact hs
    · rw [hpre']
      exact finite_empty
  · rintro ⟨t, ht, rfl⟩
    exact ht.1

/-- The space contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space := ⟨⟨ι, isEmbedding_ι⟩⟩

/-- The copy of `βℕ` is closed. -/
theorem isClosed_range_ι : IsClosed (range ι) := by
  have h1 : ι ⁻¹' (range ι)ᶜ = ∅ := by
    ext a
    simp
  have h2 : (κ ⁻¹' (range ι)ᶜ)ᶜ = ∅ := by
    ext n
    simp only [mem_compl_iff, mem_preimage, not_not, mem_empty_iff_false, iff_false]
    rintro ⟨a, ha⟩
    exact Sum.inl_ne_inr ha
  refine ⟨⟨?_, fun _ ↦ ?_⟩⟩
  · rw [h1]
    exact isOpen_empty
  · rw [h2]
    exact finite_empty

/-- The points of `ℕ` are closed. -/
theorem isClosed_singleton_κ (n : ℕ) : IsClosed {κ n} := by
  have h1 : ι ⁻¹' {κ n}ᶜ = univ := by
    ext a
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, mem_univ, iff_true]
    exact Sum.inl_ne_inr
  have h2 : (κ ⁻¹' {κ n}ᶜ)ᶜ = {n} := by
    ext m
    simp only [mem_compl_iff, mem_preimage, mem_singleton_iff, not_not]
    exact ⟨fun h ↦ Sum.inr_injective h, fun h ↦ h ▸ rfl⟩
  refine ⟨⟨?_, fun _ ↦ ?_⟩⟩
  · rw [h1]
    exact isOpen_univ
  · rw [h2]
    exact finite_singleton n

/-- The space is totally path disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  let F : Option ℕ → Set unitInterval := fun i ↦
    Option.elim i (γ ⁻¹' range ι) fun n ↦ γ ⁻¹' {κ n}
  have hF : ∀ i, IsClosed (F i) := by
    rintro (_ | n)
    · exact isClosed_range_ι.preimage γ.continuous
    · exact (isClosed_singleton_κ n).preimage γ.continuous
  have hd : Pairwise (Function.onFun Disjoint F) := by
    rintro (_ | m) (_ | n) hmn
    · exact (hmn rfl).elim
    · refine Set.disjoint_left.2 fun t ⟨a, ha⟩ hn ↦ ?_
      have : γ t = κ n := hn
      rw [← ha] at this
      cases this
    · refine Set.disjoint_left.2 fun t hm ⟨a, ha⟩ ↦ ?_
      have : γ t = κ m := hm
      rw [← ha] at this
      cases this
    · refine Set.disjoint_left.2 fun t hm hn ↦ hmn ?_
      have h : κ m = κ n := (hm : γ t = κ m).symm.trans hn
      exact congrArg some (Sum.inr_injective h)
  have hcov : (univ : Set unitInterval) ⊆ ⋃ i, F i := by
    intro t _
    rcases h : γ t with a | n
    · exact mem_iUnion.2 ⟨none, ⟨a, h.symm⟩⟩
    · exact mem_iUnion.2 ⟨some n, h⟩
  have hsub := isPreconnected_univ.subsingleton_setOf_inter_nonempty hF hd isCompact_univ hcov
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ 0))
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov (mem_univ 1))
  have hij : i = j := hsub ⟨0, mem_univ _, hi⟩ ⟨1, mem_univ _, hj⟩
  subst hij
  rcases i with _ | n
  · have hi' := hi
    obtain ⟨a, ha⟩ := hi'
    let γ' : unitInterval → Ultrafilter ℕ := fun t ↦ Sum.elim id (fun _ ↦ a) (γ t)
    have hγ' : ι ∘ γ' = γ := by
      funext t
      obtain ⟨b, hb⟩ : γ t ∈ range ι := by
        have hall : ∀ t, γ t ∈ range ι := by
          intro t
          obtain ⟨k, hk⟩ := mem_iUnion.1 (hcov (mem_univ t))
          have := hsub ⟨0, mem_univ _, hi⟩ ⟨t, mem_univ _, hk⟩
          subst this
          exact hk
        exact hall t
      simp only [Function.comp_apply, γ', ← hb]
      rfl
    have hc : Continuous γ' := isEmbedding_ι.continuous_iff.2 (hγ' ▸ γ.continuous)
    have h0 : γ' 0 = a := isEmbedding_ι.injective ((congrFun hγ' 0).trans (ha.symm ▸ rfl))
    obtain ⟨b, hb⟩ := hj
    have h1 : γ' 1 = b := isEmbedding_ι.injective ((congrFun hγ' 1).trans (hb.symm ▸ rfl))
    have hab : a = b :=
      TotallyPathDisconnectedSpace.eq_of_joined a b ⟨⟨⟨γ', hc⟩, h0, h1⟩⟩
    calc x = γ 0 := γ.source.symm
      _ = ι b := by rw [← ha, hab]
      _ = y := hb.trans γ.target
  · calc x = γ 0 := γ.source.symm
      _ = κ n := hi
      _ = y := (hj : γ 1 = κ n).symm.trans γ.target

end TopologyByExample.BetaNatCofiniteNat
