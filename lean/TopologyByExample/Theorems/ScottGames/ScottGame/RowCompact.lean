/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.RowGame

/-!
# Compact sets in the space of rows

A set is compact precisely when each row where it has infinitely
many ordinary points contributes its limit point too. Intersecting
two such sets preserves the condition. All subsets of the tips are
compact, including the ones which are not closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottGame.RowsT1

open X

/-- Each row meeting the set infinitely often has its tip in the set. -/
def Full (K : Set X) := ∀ i, tip i ∉ K → {n | pt i n ∈ K}.Finite

theorem full_of_compact {K} (hk : IsCompact K) : Full K := by
  intro i hi
  let V := fun n ↦ cut i (pt i n)
  have ho (n) : IsOpen (V n) := open_cut _ _ (by simp)
  have hc : K ⊆ ⋃ n, V n := by
    rintro (⟨j, n⟩ | j) hx
    · apply mem_iUnion.mpr
      by_cases h : j = i
      · exact ⟨n, Or.inl (by rw [h])⟩
      exact ⟨n, Or.inr h⟩
    exact mem_iUnion.mpr ⟨0, Or.inr (show j ≠ i from fun e ↦ hi (e ▸ hx))⟩
  obtain ⟨T, ht⟩ := hk.elim_finite_subcover V ho hc
  apply T.finite_toSet.subset
  intro n hn
  obtain ⟨m, hm, he⟩ := mem_iUnion₂.mp (ht hn)
  obtain rfl := (pt.inj (Or.resolve_right he (not_not.mpr rfl))).2
  exact hm

theorem compact_of_full {K} (hk : Full K) : IsCompact K := by
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  have hm : ∀ᶠ z in (f : Filter X), z ∈ K := hf
  by_cases h : ∃ x, ∀ᶠ z in (f : Filter X), z = x
  · obtain ⟨x, he⟩ := h
    obtain ⟨_, hx, rfl⟩ := (hm.and he).exists
    exact ⟨_, hx, le_nhds_iff.mpr fun _ ha _ ↦ he.mono fun _ e ↦ e.symm ▸ ha⟩
  have hne (y) : ∀ᶠ z in (f : Filter X), z ≠ y :=
    Ultrafilter.eventually_not.mpr fun he ↦ h ⟨y, he⟩
  have hp (x y : X) : ∀ᶠ z in (f : Filter X), z = y → z = x :=
    (hne y).mono fun _ hy he ↦ (hy he).elim
  by_cases hr : ∃ i, ∀ᶠ z in (f : Filter X), row z = i
  · obtain ⟨i, hi⟩ := hr
    refine ⟨tip i, ?_, converges _ _ ?_ (hp _) ?_⟩
    · by_contra ht
      have ha := (hk i ht).eventually_all.mpr fun n _ ↦ hne (pt i n)
      obtain ⟨x, ⟨⟨hx, he⟩, he'⟩, hx'⟩ := (((hm.and hi).and (hne (tip i))).and ha).exists
      cases x with
      | pt j n =>
        change j = i at he
        subst j
        exact hx' n hx rfl
      | tip j => exact he' (congrArg tip he)
    · rintro ⟨_, _, eq⟩
      cases eq
    intro j hj
    exact hi.mono fun _ h e ↦ (hj (congrArg tip (h.symm.trans e))).elim
  have avoid (i) : ∀ᶠ z in (f : Filter X), row z ≠ i :=
    Ultrafilter.eventually_not.mpr fun he ↦ hr ⟨i, he⟩
  have hu (x : X) (i) (_ : x ≠ tip i) : ∀ᶠ z in (f : Filter X), row z = i → z = x :=
    (avoid i).mono fun _ he e ↦ (he e).elim
  by_cases ht : ∃ i, tip i ∈ K
  · obtain ⟨i, hi⟩ := ht
    exact ⟨_, hi, converges _ _ (by rintro ⟨_, _, eq⟩; cases eq) (hp _) (hu _)⟩
  obtain ⟨x, hx⟩ := hm.exists
  refine ⟨x, hx, converges x _ (fun _ ↦ hm.mono ?_) (hp _) (hu _)⟩
  rintro (⟨i, n⟩ | i) hz
  · exact ⟨i, n, rfl⟩
  exact (ht ⟨i, hz⟩).elim

instance : CoherentSpace X where
  isCompact_inter K L hk _ hl _ := by
    apply compact_of_full
    intro i hi
    by_cases h : tip i ∈ K
    · exact (full_of_compact hl i (fun he ↦ hi ⟨h, he⟩)).subset fun _ hn ↦ hn.2
    exact (full_of_compact hk i h).subset fun _ hn ↦ hn.1

instance : CompactSpace X :=
  ⟨compact_of_full fun _ h ↦ (h trivial).elim⟩

theorem not_kc : ¬KCSpace X := by
  intro h
  let K := tip '' ({⊥} : Set OmegaOne)ᶜ
  have hk : IsCompact K := by
    apply compact_of_full
    intro i _
    rw [show {n | pt i n ∈ K} = ∅ by ext; simp [K]]
    exact finite_empty
  have ho := (h.isClosed_of_isCompact K hk).isOpen_compl
  obtain ⟨i, hi, he⟩ := ((ho.2.1 ⟨⊥, by simp [K]⟩).and (eventually_cofinite_ne ⊥)).exists
  exact hi (mem_image_of_mem _ he)

end TopologyByExample.ScottGame.RowsT1
