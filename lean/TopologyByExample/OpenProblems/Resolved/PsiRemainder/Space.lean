/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Requirements
public import TopologyByExample.Spaces.TinyBundle007
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# The fibres of the compactification map

The compactification map from βℕ onto βΨ sends each free ultrafilter
containing an almost disjoint member to the corresponding added point.
The other free ultrafilters map onto the remainder. A function on the
integers with values in the unit interval extends over Ψ precisely when
it has a unique limit on each of the specified members.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.PsiRemainder

open Set Filter Topology

open PsiSpace

variable {K : Type} {c : K → OmegaOne → unitInterval}
  {d e : Frame} {p q : Ultrafilter ℕ} {A B : Set ℕ} {x : K}

/-- The Ψ-space of the family in the frame. -/
abbrev Space (d : Frame) := PsiSpace d.sets

/-- The Čech–Stone remainder of this Ψ-space. -/
abbrev Remainder (d : Frame) :=
  {p : StoneCech (Space d) // p ∉ range (stoneCechUnit : Space d → StoneCech (Space d))}

/-- Extend the inclusion of the natural numbers to the Čech–Stone compactifications. -/
noncomputable def projection (d : Frame) : Ultrafilter ℕ → StoneCech (Space d) :=
  Ultrafilter.extend (stoneCechUnit ∘ nat)

theorem continuous_projection (d : Frame) : Continuous (projection d) :=
  continuous_ultrafilter_extend _

theorem surjective_projection (hd : Valid c d) : Function.Surjective (projection d) := by
  have hr : DenseRange (stoneCechUnit ∘ (nat : ℕ → Space d)) :=
    denseRange_stoneCechUnit.comp (denseRange_nat hd.inf) continuous_stoneCechUnit
  intro y
  exact closure_minimal (show range (stoneCechUnit ∘ (nat : ℕ → Space d)) ⊆
      range (projection d) from range_subset_iff.mpr fun n ↦
        ⟨pure n, ultrafilter_extend_pure _ _⟩)
    (isCompact_range (continuous_projection d)).isClosed (hr y)

private theorem point_limit (hp : Free p) (ha : A ∈ d.sets) (hA : A ∈ p) :
    Tendsto (nat : ℕ → Space d) (p : Filter ℕ) (𝓝 (point ⟨A, ha⟩)) := by
  apply tendsto_nhds.mpr
  intro U hU hx
  have hf : (A \ nat ⁻¹' U).Finite := hU ⟨A, ha⟩ hx
  filter_upwards [hA, hp hf.compl_mem_cofinite] with n hn hn'
  exact Classical.byContradiction fun h ↦ hn' ⟨hn, h⟩

theorem projection_point (hp : Free p) (ha : A ∈ d.sets) (hA : A ∈ p) :
    projection d p = stoneCechUnit (point ⟨A, ha⟩) :=
  ultrafilter_extend_eq_iff.mpr
    (continuous_stoneCechUnit.continuousAt.tendsto.comp (point_limit hp ha hA))

theorem projection_iff [T35Space (Space d)] :
    projection d p ∉ range stoneCechUnit ↔ Free p ∧ Avoids d p := by
  constructor
  · intro h
    have hp : Free p := by
      rcases p.le_cofinite_or_eq_pure with hp | ⟨n, rfl⟩
      · exact hp
      · exact (h ⟨nat n, (ultrafilter_extend_pure
          (stoneCechUnit ∘ (nat : ℕ → Space d)) n).symm⟩).elim
    exact ⟨hp, fun A ha hA ↦ h ⟨_, (projection_point hp ha hA).symm⟩⟩
  · rintro ⟨hp, ha⟩ ⟨y, hy⟩
    have ht : Tendsto (nat : ℕ → Space d) (p : Filter ℕ) (𝓝 y) :=
      isEmbedding_stoneCechUnit.tendsto_nhds_iff.mpr
        (ultrafilter_extend_eq_iff.mp hy.symm)
    cases y with
    | nat n =>
      have hs := ht ((isOpen_singleton_nat n).mem_nhds rfl)
      have hn : {n} ∈ p := mem_of_superset hs (by
        intro i hi
        exact PsiSpace.nat.inj hi)
      exact hp.not_finite hn (finite_singleton _)
    | point a =>
      have hs := ht ((isOpen_basic a ∅).mem_nhds (mem_basic a ∅))
      exact ha _ a.prop (mem_of_superset hs fun _ hn ↦ (inl_mem_basic_iff.mp hn).1)

theorem remainder_compact [T35Space (Space d)] (hd : Valid c d) : CompactSpace (Remainder d) := by
  let F := {p | Free p ∧ Avoids d p}
  have hf : IsClosed F := closed_gap d
  have he : {p : StoneCech (Space d) | p ∉ range stoneCechUnit} = projection d '' F := by
    ext y
    refine ⟨fun hy ↦ ?_, ?_⟩
    · obtain ⟨p, rfl⟩ := surjective_projection hd y
      exact ⟨p, projection_iff.mp hy, rfl⟩
    · rintro ⟨p, hp, rfl⟩
      exact projection_iff.mpr hp
  have hc : IsCompact {p : StoneCech (Space d) | p ∉ range stoneCechUnit} := by
    rw [he]
    exact hf.isCompact.image (continuous_projection d)
  exact isCompact_iff_compactSpace.mp hc

theorem pullback (d : Frame) {H : StoneCech (Space d) → unitInterval} (hH : Continuous H) :
    Permitted d (H ∘ stoneCechUnit ∘ nat) := by
  intro A ha p q hp hq hAp hAq
  have he (u) (hu : Free u) (hAu : A ∈ u) :
      Ultrafilter.extend (H ∘ stoneCechUnit ∘ nat) u = H (stoneCechUnit (point ⟨A, ha⟩)) :=
    ultrafilter_extend_eq_iff.mpr
      ((hH.comp continuous_stoneCechUnit).continuousAt.tendsto.comp (point_limit hu ha hAu))
  exact (he p hp hAp).trans (he q hq hAq).symm

theorem pullback_value (d : Frame) {H : StoneCech (Space d) → unitInterval}
    (hH : Continuous H) (p : Ultrafilter ℕ) :
    Ultrafilter.extend (H ∘ stoneCechUnit ∘ nat) p = H (projection d p) :=
  ultrafilter_extend_eq_iff.mpr (hH.continuousAt.tendsto.comp (ext_lim _ p))

theorem descend (hd : Valid c d) {f : ℕ → unitInterval} (hf : Permitted d f) :
    ∃ H : StoneCech (Space d) → unitInterval, Continuous H ∧
      ∀ p, H (projection d p) = Ultrafilter.extend f p := by
  choose u hu hu' using fun A : d.sets ↦ free_mem (hd.inf _ A.prop)
  let g : Space d → unitInterval
    | nat n => f n
    | point A => Ultrafilter.extend f (u A)
  have hg : Continuous g := by
    rw [continuous_def]
    intro V hv A ha
    by_contra h
    obtain ⟨p, hp, hs⟩ := free_mem h
    have he := hf _ A.prop p (u A) hp (hu A) (mem_of_superset hs sdiff_subset) (hu' A)
    have ht := ext_lim f p
    rw [he] at ht
    have hh : f ⁻¹' V ∈ p := ht (hv.mem_nhds ha)
    obtain ⟨_, ⟨_, hn⟩, hn'⟩ := Filter.nonempty_of_mem (inter_mem hs hh)
    exact hn hn'
  refine ⟨stoneCechExtend hg, continuous_stoneCechExtend _, fun p ↦ ?_⟩
  rw [← pullback_value d (continuous_stoneCechExtend hg)]
  exact congrArg (fun h ↦ Ultrafilter.extend h p)
    (show stoneCechExtend hg ∘ stoneCechUnit ∘ nat = f by
      rw [← Function.comp_assoc, stoneCechExtend_extends]
      rfl)

end TopologyByExample.OpenProblems.Resolved.PsiRemainder
