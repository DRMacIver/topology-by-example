/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DuplicateGames
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The Alexandroff duplicate of the Hofmann–Lawson space

The Alexandroff duplicate of a space is semiregular if every open neighbourhood of a point
contains infinitely many points whose neighbourhoods all contain it. The space of Hofmann and
Lawson has this property, since it has points arbitrarily close above any given point in the
same vertical line. The duplicate is coherent, because two limits of an ultrafilter in this space
lie on the same vertical line.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace AlexandroffDuplicate

variable {Y : Type*} [TopologicalSpace Y]

/-- The duplicate is semiregular when each neighbourhood of a point contains infinitely many
points that the point specializes to. -/
theorem semiregularSpace_of_infinite
    (h : ∀ W : Set Y, IsOpen W → ∀ z ∈ W, {w ∈ W | z ⤳ w}.Infinite) :
    SemiregularSpace (AlexandroffDuplicate Y) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun p s hp hs ↦ ?_⟩
  · rw [← show interior (closure s) = s from hs]
    exact isOpen_interior
  induction p using AlexandroffDuplicate.induction with
  | outer y =>
    refine ⟨{outer y}, ?_, rfl, singleton_subset_iff.mpr hp⟩
    change interior (closure _) = _
    rw [(isClopen_singleton_outer y).1.closure_eq, (isClopen_singleton_outer y).2.interior_eq]
  | inner y =>
    obtain ⟨U, hU, hyU, F, hF, hsub⟩ := exists_cylinder_subset hs hp
    have hopen : IsOpen (fst ⁻¹' U \ outer '' F) := by
      refine (isOpen_fst_preimage hU).sdiff ?_
      rw [← biUnion_of_singleton (outer '' F)]
      refine (hF.image _).isClosed_biUnion ?_
      rintro _ ⟨z, -, rfl⟩
      exact (isClopen_singleton_outer z).1
    refine ⟨_, Subset.antisymm (fun q hq ↦ ?_) (interior_maximal subset_closure hopen),
      ⟨hyU, fun ⟨z, _, hz⟩ ↦ Bool.false_ne_true (congrArg Prod.snd hz).symm⟩, hsub⟩
    have hiso (z : Y) (hz : outer z ∈ interior (closure (fst ⁻¹' U \ outer '' F))) :
        outer z ∈ fst ⁻¹' U \ outer '' F := by
      obtain ⟨w, rfl, hw⟩ := mem_closure_iff.mp (interior_subset hz) _
        (isOpen_singleton_outer z) rfl
      exact hw
    induction q using AlexandroffDuplicate.induction with
    | outer z => exact hiso z hq
    | inner z =>
      obtain ⟨W, hW, hzW, G, hG, hsubW⟩ := exists_cylinder_subset isOpen_interior hq
      obtain ⟨w, ⟨hwW, hzw⟩, hwG⟩ := (h W hW z hzW).exists_notMem_finite hG
      have hw := hiso w (hsubW ⟨hwW, fun ⟨v, hv, he⟩ ↦
        hwG ((show v = w from congrArg fst he) ▸ hv)⟩)
      exact ⟨hzw.mem_open hU hw.1,
        fun ⟨v, _, hv⟩ ↦ Bool.false_ne_true (congrArg Prod.snd hv).symm⟩

end AlexandroffDuplicate

namespace HofmannLawsonSpace

/-- Every open neighbourhood of a point contains infinitely many points above it in the same
vertical line. -/
theorem infinite_specializes (W : Set HofmannLawsonSpace) (hW : IsOpen W)
    (z : HofmannLawsonSpace) (hz : z ∈ W) : {w ∈ W | z ⤳ w}.Infinite := by
  obtain ⟨O, hO, rfl⟩ := isEmbedding_val.isInducing.isOpen_iff.mp hW
  obtain ⟨V, T, -, hT, hzV, hzT, hVT⟩ := isOpen_prod_iff.mp hO z.val.1 z.val.2 hz
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hT
  have hs : (fun w : HofmannLawsonSpace ↦ w.val.2.val.val) ''
      {w | w ∈ val ⁻¹' O ∧ z ⤳ w} ⊇
      {y | y ∈ Ioo z.val.2.val.val a ∧
        (z.val.1.val ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = y)} := by
    rintro y ⟨⟨hy, hya⟩, hq⟩
    let w : HofmannLawsonSpace :=
      ⟨(z.val.1, ⟨⟨y, z.val.2.val.property.1.trans hy, hya.trans_le ha.2⟩⟩), hq⟩
    refine ⟨w, ⟨hVT ⟨hzV, hya⟩, ?_⟩, rfl⟩
    rw [← specLE_iff_specializes, specLE_iff]
    exact ⟨rfl, hy.le⟩
  refine Infinite.of_image _ (Infinite.mono hs fun hf ↦ ?_)
  have hd : ∀ c, z.val.2.val.val < c → ∃ y ∈ {y | y ∈ Ioo z.val.2.val.val a ∧
      (z.val.1.val ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = y)}, y < c := by
    intro c hc
    by_cases hx : z.val.1.val ∈ hofmannLawsonDiagSet
    · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (lt_min hc hzT)
      exact ⟨q, ⟨⟨h1, h2.trans_le (min_le_right _ _)⟩, by simp [hx]⟩, h2.trans_le (min_le_left _ _)⟩
    · obtain ⟨r, hr, h1, h2⟩ := exists_irrational_btwn (lt_min hc hzT)
      exact ⟨r, ⟨⟨h1, h2.trans_le (min_le_right _ _)⟩, by
        simpa only [hx, false_iff] using fun ⟨q, hq⟩ ↦ hr ⟨q, hq⟩⟩, h2.trans_le (min_le_left _ _)⟩
  obtain ⟨m, hm, hmin⟩ := hf.exists_minimal (hd a hzT |>.imp fun _ h ↦ h.1)
  obtain ⟨y, hy, hlt⟩ := hd m hm.1.1
  exact hlt.not_ge (hmin hy hlt.le)

/-- The Alexandroff duplicate is semiregular. -/
theorem semiregular_duplicate : SemiregularSpace (AlexandroffDuplicate HofmannLawsonSpace) :=
  AlexandroffDuplicate.semiregularSpace_of_infinite infinite_specializes

/-- Any two limits of an ultrafilter lie on the same vertical line. -/
theorem specializes_or_of_limits (𝒱 : Ultrafilter HofmannLawsonSpace) (x y : HofmannLawsonSpace)
    (hx : ↑𝒱 ≤ 𝓝 x) (hy : ↑𝒱 ≤ 𝓝 y) : x ⤳ y ∨ y ⤳ x := by
  have hc : Continuous fun p : HofmannLawsonSpace ↦ p.val.1 :=
    continuous_fst.comp isEmbedding_val.continuous
  have he : x.val.1 = y.val.1 :=
    tendsto_nhds_unique ((hc.tendsto x).mono_left hx) ((hc.tendsto y).mono_left hy)
  rcases le_total x.val.2.val.val y.val.2.val.val with h | h
  · exact Or.inl (specLE_iff_specializes.mp (specLE_iff.mpr ⟨he.symm, h⟩))
  · exact Or.inr (specLE_iff_specializes.mp (specLE_iff.mpr ⟨he, h⟩))

/-- The Alexandroff duplicate of the Hofmann–Lawson space is coherent. -/
theorem coherent_duplicate : CoherentSpace (AlexandroffDuplicate HofmannLawsonSpace) :=
  AlexandroffDuplicate.coherentSpace_of_limits specializes_or_of_limits

/-- Compact subsets of the Hofmann–Lawson space have empty interior. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace HofmannLawsonSpace :=
  ⟨fun _ hK ↦ not_nonempty_iff_eq_empty.mp fun ⟨_, hx⟩ ↦
    not_isCompact_of_mem_nhds (mem_interior_iff_mem_nhds.mp hx) hK⟩

end HofmannLawsonSpace

end TopologyByExample
