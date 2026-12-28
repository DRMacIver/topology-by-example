/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Cutting
public import Mathlib.Topology.Compactness.Compact

/-!
# Neighbourhoods of a compact set and the lowest part of a cut

The filter of Vietoris neighbourhoods of a set is described on the powerset. For a compact set cut
at a point outside it, the elements of the upper part that lie below the whole lower part, and the
goodness of the upper part, are stable under small changes of the compact set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactSelection

variable {X : Type} [TopologicalSpace X]

/-- The Vietoris neighbourhoods of a set. -/
def near (S : Set X) : Filter (Set X) :=
  (⨅ O ∈ {O : Set X | IsOpen O ∧ S ⊆ O}, 𝓟 {P | P ⊆ O}) ⊓
    ⨅ O ∈ {O : Set X | IsOpen O ∧ (S ∩ O).Nonempty}, 𝓟 {P | (P ∩ O).Nonempty}

theorem near_subset {S O : Set X} (hO : IsOpen O) (h : S ⊆ O) : ∀ᶠ P in near S, P ⊆ O :=
  mem_inf_of_left (mem_iInf_of_mem O (mem_iInf_of_mem ⟨hO, h⟩ (mem_principal_self _)))

theorem near_meets {S O : Set X} (hO : IsOpen O) (h : (S ∩ O).Nonempty) :
    ∀ᶠ P in near S, (P ∩ O).Nonempty :=
  mem_inf_of_right (mem_iInf_of_mem O (mem_iInf_of_mem ⟨hO, h⟩ (mem_principal_self _)))

theorem tendsto_near {α : Type} {F : Filter α} {φ : α → Set X} {S : Set X}
    (h1 : ∀ O, IsOpen O → S ⊆ O → ∀ᶠ a in F, φ a ⊆ O)
    (h2 : ∀ O, IsOpen O → (S ∩ O).Nonempty → ∀ᶠ a in F, (φ a ∩ O).Nonempty) :
    Tendsto φ F (near S) := by
  refine tendsto_inf.mpr ⟨?_, ?_⟩
  · exact tendsto_iInf.mpr fun O ↦ tendsto_iInf.mpr fun hO ↦ tendsto_principal.mpr (h1 O hO.1 hO.2)
  · exact tendsto_iInf.mpr fun O ↦ tendsto_iInf.mpr fun hO ↦ tendsto_principal.mpr (h2 O hO.1 hO.2)

/-- Intersecting with one of two disjoint open sets that cover a set is continuous there. -/
theorem tendsto_inter {S G G' : Set X} (hG : IsOpen G) (hG' : IsOpen G') (hd : Disjoint G G')
    (hS : S ⊆ G ∪ G') : Tendsto (· ∩ G) (near S) (near (S ∩ G)) := by
  refine tendsto_near (fun O hO h ↦ ?_) fun O hO h ↦ ?_
  · filter_upwards [near_subset ((hO.inter hG).union hG') (fun x hx ↦ (hS hx).imp_left
      fun h' ↦ ⟨h ⟨hx, h'⟩, h'⟩ : S ⊆ O ∩ G ∪ G')] with P hP x hx
    exact ((hP hx.1).resolve_right fun h' ↦ hd.le_bot ⟨hx.2, h'⟩).1
  · filter_upwards [near_meets (hG.inter hO) (by rwa [← inter_assoc])] with P hP
    rwa [inter_assoc]

namespace Tournament

variable {T : Tournament X}

/-- Two compact sets one of which is below the other have such neighbourhoods. -/
theorem Before.exists_open {A B : Set X} (h : T.Before A B) (hA : IsCompact A)
    (hB : IsCompact B) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ T.Before U V := by
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := generalized_tube_lemma hA hB T.isOpen
    (fun p hp ↦ h p.1 hp.1 p.2 hp.2)
  exact ⟨U, V, hU, hV, hAU, hBV, fun a ha b hb ↦ hUV (mk_mem_prod ha hb)⟩

/-- If every point of a compact set is above a point of `S ∩ G`, then so are all points near the
compact set for sets near `S`. -/
theorem exists_nhds_above {S C G : Set X} (hC : IsCompact C) (hG : IsOpen G)
    (h : ∀ e ∈ C, ∃ l ∈ S ∩ G, T.lt l e) :
    ∃ W, IsOpen W ∧ C ⊆ W ∧ ∀ᶠ P in near S, ∀ e ∈ W, ∃ l ∈ P ∩ G, T.lt l e := by
  refine hC.induction_on
    (p := fun C ↦ ∃ W, IsOpen W ∧ C ⊆ W ∧ ∀ᶠ P in near S, ∀ e ∈ W, ∃ l ∈ P ∩ G, T.lt l e)
    ⟨∅, isOpen_empty, subset_rfl, by simp⟩ ?_ ?_ fun e he ↦ ?_
  · rintro A B hAB ⟨W, hW, hB, hP⟩
    exact ⟨W, hW, hAB.trans hB, hP⟩
  · rintro A B ⟨W, hW, hA, hP⟩ ⟨W', hW', hB, hP'⟩
    refine ⟨W ∪ W', hW.union hW', union_subset_union hA hB, ?_⟩
    filter_upwards [hP, hP'] with P h1 h2 e he
    exact he.elim (h1 e) (h2 e)
  · obtain ⟨l, hl, hle⟩ := h e he
    obtain ⟨U, V, hU, hV, hlU, heV, hUV⟩ := Before.exists_open (T := T) (A := {l}) (B := {e})
      (by rintro _ rfl _ rfl; exact hle) isCompact_singleton isCompact_singleton
    refine ⟨V, mem_nhdsWithin_of_mem_nhds (hV.mem_nhds (heV rfl)), V, hV, subset_rfl, ?_⟩
    filter_upwards [near_meets (hU.inter hG) ⟨l, hl.1, hlU rfl, hl.2⟩] with P ⟨x, hx, hxU, hxG⟩ y hy
    exact ⟨x, ⟨hx, hxG⟩, hUV x hxU y hy⟩

/-- The lowest part of the upper half of a compact set is compact. -/
theorem isCompact_lowest {S : Set X} {d : X} (hS : IsCompact S) (hd : d ∉ S) :
    IsCompact (T.lowest S d) := by
  have : T.lowest S d = (S ∩ T.upper d) \ ⋃ l ∈ S ∩ T.lower d, T.upper l := by
    ext x
    simp only [lowest, mem_sep_iff, Set.mem_sdiff, mem_iUnion₂, not_exists]
    refine and_congr_right fun hx ↦ forall₂_congr fun l hl ↦ ⟨fun h ↦ T.asymm h, fun h ↦ ?_⟩
    refine (T.total ?_).resolve_right h
    rintro rfl
    exact (disjoint_lower_upper d).le_bot ⟨hl.2, hx.2⟩
  rw [this]
  exact (isCompact_upper hS hd).diff (isOpen_biUnion fun l _ ↦ isOpen_upper l)

/-- The lowest part of the upper half is locally cut out by one open set. -/
theorem lowest_near {S G : Set X} {d : X} (hS : IsCompact S) (hd : d ∉ S) (hG : IsOpen G)
    (hSG : T.lowest S d ⊆ G) : ∃ W ⊆ G ∩ T.upper d, IsOpen W ∧ T.lowest S d ⊆ W ∧
      ∀ᶠ P in near S, T.lowest P d = P ∩ W := by
  have hLc : IsCompact (S ∩ T.lower d) := isCompact_lower hS hd
  have hNc : IsCompact (T.lowest S d) := isCompact_lowest hS hd
  have hNL : T.Before (T.lowest S d) (S ∩ T.lower d) := fun x hx l hl ↦ hx.2 l hl
  obtain ⟨W, V, hW, hV, hNW, hLV, hWV⟩ := hNL.exists_open hNc hLc
  let W₁ := W ∩ (G ∩ T.upper d)
  let W₀ := V ∩ T.lower d
  have hW₁ : IsOpen W₁ := hW.inter (hG.inter (isOpen_upper d))
  have hW₀ : IsOpen W₀ := hV.inter (isOpen_lower d)
  have hNW₁ : T.lowest S d ⊆ W₁ := fun x hx ↦ ⟨hNW hx, hSG hx, hx.1.2⟩
  have hLW₀ : S ∩ T.lower d ⊆ W₀ := fun x hx ↦ ⟨hLV hx, hx.2⟩
  obtain ⟨W₂, hW₂, hCW, hev⟩ := exists_nhds_above (T := T) (S := S)
    ((isCompact_upper hS hd).diff hW₁) hW₀ (by
      rintro e ⟨he, heW⟩
      have : ¬∀ l ∈ S ∩ T.lower d, T.lt e l := fun h ↦ heW (hNW₁ ⟨he, h⟩)
      push Not at this
      obtain ⟨l, hl, hel⟩ := this
      refine ⟨l, ⟨hl.1, hLW₀ hl⟩, (T.total ?_).resolve_right hel⟩
      rintro rfl
      exact (disjoint_lower_upper d).le_bot ⟨hl.2, he.2⟩)
  refine ⟨W₁, inter_subset_right, hW₁, hNW₁, ?_⟩
  filter_upwards [hev, near_subset ((hW₀.union hW₁).union (hW₂.inter (isOpen_upper d)))
    (fun x hx ↦ by
      rcases mem_lower_or_upper_of_notMem (T := T) hx hd with h | h
      · exact Or.inl (Or.inl (hLW₀ ⟨hx, h⟩))
      · by_cases hxW : x ∈ W₁
        · exact Or.inl (Or.inr hxW)
        · exact Or.inr ⟨hCW ⟨⟨hx, h⟩, hxW⟩, h⟩ : S ⊆ W₀ ∪ W₁ ∪ W₂ ∩ T.upper d)] with P hP₂ hP
  have hlow {l} (hl : l ∈ P ∩ T.lower d) : l ∈ W₀ := by
    rcases hP hl.1 with (h | h) | h
    · exact h
    · exact ((disjoint_lower_upper d).le_bot ⟨hl.2, h.2.2⟩).elim
    · exact ((disjoint_lower_upper d).le_bot ⟨hl.2, h.2⟩).elim
  ext x
  constructor
  · rintro ⟨⟨hx, hxu⟩, hxl⟩
    refine ⟨hx, ?_⟩
    rcases hP hx with (h | h) | h
    · exact ((disjoint_lower_upper d).le_bot ⟨h.2, hxu⟩).elim
    · exact h
    · obtain ⟨l, hl, hlx⟩ := hP₂ x h.1
      exact (T.asymm hlx (hxl l ⟨hl.1, hl.2.2⟩)).elim
  · rintro ⟨hx, hxW⟩
    exact ⟨⟨hx, hxW.2.2⟩, fun l hl ↦ hWV x hxW.1 l (hlow hl).1⟩

/-- Whether the upper part is good does not change under small changes of the compact set. -/
theorem good_near {S : Set X} {d : X} (hS : IsCompact S) (hd : d ∉ S) :
    ∀ᶠ P in near S, (T.Good P d ↔ T.Good S d) := by
  by_cases hg : T.Good S d
  · obtain ⟨W, hWG, hW, hNW, hP⟩ := lowest_near hS hd isOpen_univ (subset_univ (T.lowest S d))
    obtain ⟨W', hW', hCW, hev⟩ := exists_nhds_above (T := T) (S := S)
      ((isCompact_upper hS hd).diff hW) hW (by
        rintro e ⟨he, heW⟩
        obtain ⟨r, hr, hre⟩ := (hg.2 e he).resolve_left fun h ↦ heW (hNW h)
        exact ⟨r, ⟨hr.1.1, hNW hr⟩, hre⟩)
    obtain ⟨r, hr⟩ := hg.1
    filter_upwards [hP, hev, near_meets hW ⟨r, hr.1.1, hNW hr⟩,
      near_subset (((isOpen_lower d).union hW).union hW') (fun x hx ↦ by
        rcases mem_lower_or_upper_of_notMem (T := T) hx hd with h | h
        · exact Or.inl (Or.inl h)
        · by_cases hxW : x ∈ W
          · exact Or.inl (Or.inr hxW)
          · exact Or.inr (hCW ⟨⟨hx, h⟩, hxW⟩) : S ⊆ T.lower d ∪ W ∪ W')] with P hP h1 h2 h3
    refine iff_of_true ⟨hP ▸ h2, fun e he ↦ ?_⟩ hg
    rw [hP]
    rcases h3 he.1 with (h | h) | h
    · exact ((disjoint_lower_upper d).le_bot ⟨h, he.2⟩).elim
    · exact Or.inl ⟨he.1, h⟩
    · exact Or.inr (h1 e h)
  by_cases hN : (T.lowest S d).Nonempty
  · have hex : ∃ e ∈ S ∩ T.upper d, T.Before {e} (T.lowest S d) := by
      by_contra! hne
      refine hg ⟨hN, fun e he ↦ or_iff_not_imp_left.mpr fun heN ↦ ?_⟩
      by_contra! hr
      refine hne e he ?_
      intro a ha r hrN
      rw [mem_singleton_iff.mp ha]
      exact (T.total fun h : e = r ↦ heN (h ▸ hrN)).resolve_right (hr r hrN)
    obtain ⟨e, he, heN⟩ := hex
    obtain ⟨U, V, hU, hV, heU, hNV, hUV⟩ :=
      heN.exists_open isCompact_singleton (isCompact_lowest hS hd)
    obtain ⟨W, hWG, hW, hNW, hP⟩ := lowest_near hS hd hV hNV
    filter_upwards [hP, near_meets (hU.inter (isOpen_upper d)) ⟨e, he.1, heU rfl, he.2⟩]
      with P hP ⟨x, hx, hxU, hxu⟩
    refine iff_of_false (fun hgP ↦ ?_) hg
    have hxN {r} (hr : r ∈ T.lowest P d) : T.lt x r := by
      rw [hP] at hr
      exact hUV x hxU r (hWG hr.2).1
    rcases hgP.2 x ⟨hx, hxu⟩ with h | ⟨r, hr, hrx⟩
    · exact T.irrefl x (hxN h)
    · exact T.asymm hrx (hxN hr)
  · obtain ⟨W, hWG, -, -, hP⟩ := lowest_near (T := T) hS hd isOpen_empty
      (not_nonempty_iff_eq_empty.mp hN).le
    filter_upwards [hP] with P hP
    refine iff_of_false (fun hgP ↦ ?_) hg
    obtain ⟨x, hx⟩ := hgP.1
    rw [hP] at hx
    exact (hWG hx.2).1

end Tournament

end TopologyByExample.OpenProblems.Resolved.CompactSelection
