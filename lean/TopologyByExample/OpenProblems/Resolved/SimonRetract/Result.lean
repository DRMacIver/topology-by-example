/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SimonRetract.Projective
public import TopologyByExample.OpenProblems.Resolved.SimonRetract.Construction
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# A separable retract of ℕ* that is not a retract of βℕ

Gleason's theorem gives a continuous section of the constructed map
onto Simon's compactum. A retraction of βℕ onto its image would provide
a sequence of points converging to each point along the corresponding
ultrafilter. Terms outside the dense tree form a nowhere dense family,
so they can be changed arbitrarily without disturbing these limits.
This contradicts the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.SimonRetract

open Set Filter Topology

open TopologicalSpace SpmAndArxivSurveys

private theorem tree_sequence {s : K → BetaNatRemainder} (hs : Continuous s)
    (t : Ultrafilter ℕ → K) (ht : Continuous t) (he : ∀ x, t (s x).val = x) :
    ∃ g : ℕ → List ℕ, ∀ x, Ultrafilter.extend (point ∘ g) (s x).val = x := by
  classical
  let f (n : ℕ) := t (pure n)
  have hf (x) : Tendsto f ((s x).val : Filter ℕ) (𝓝 x) := by
    have hh := (ht.tendsto _).comp (s x).val.tendsto_pure_self
    rw [he] at hh
    exact hh
  let B := {n | f n ∉ range point}
  have hb (x : K) : B ∉ (s x).val := by
    intro hx
    let U := {y : K | B ∈ (s y).val}
    have hu : IsOpen U :=
      (ultrafilter_isOpen_basic B).preimage (continuous_subtypeVal.comp hs)
    have hsub : f '' B ⊆ (range point)ᶜ := by
      rintro _ ⟨n, hn, rfl⟩
      exact hn
    obtain ⟨A, ⟨y, hy⟩, ha, hd⟩ := avoid_countable
      ((countable_range f).mono (image_subset_range f B)) hsub hu ⟨x, hx⟩
    have h₁ : B ∈ (s y).val := ha hy
    have h₂ : f ⁻¹' patch A ∈ (s y).val := hf y ((clopen_patch A).isOpen.mem_nhds hy)
    obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem h₁ h₂)
    exact disjoint_left.mp hd hn' ⟨n, hn, rfl⟩
  have hg (n : ℕ) : ∃ φ, n ∉ B → f n = point φ := by
    by_cases h : f n ∈ range point
    · exact ⟨h.choose, fun _ ↦ h.choose_spec.symm⟩
    · exact ⟨[], fun hh ↦ (hh h).elim⟩
  choose g hg using hg
  refine ⟨g, fun x ↦ ultrafilter_extend_eq_iff.mpr ((hf x).congr' ?_)⟩
  filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr (hb x)] with n hn
  exact hg n hn

/-- Under CH a separable retract of ℕ* need not be a retract of βℕ (TBE-OP-1748). -/
theorem not_retract_of_ch (ch : (Cardinal.continuum : Cardinal.{0}) = Cardinal.aleph 1) :
    ¬ HartVanMillSeparableClosedRetractRemainderIsRetractBetaNat := by
  intro h
  obtain ⟨r, hr, hon, hkill⟩ := surjection ch
  have hpr : CompactT2.Projective K := CompactT2.ExtremallyDisconnected.projective
  obtain ⟨s, hs, he⟩ := hpr continuous_id hr hon
  have hrs (x) : r (s x) = x := congrFun he x
  let F := range s
  let v : BetaNatRemainder → F := fun p ↦ ⟨s (r p), mem_range_self _⟩
  have hv : Continuous v := (hs.comp hr).subtype_mk _
  have hfix : ∀ x : F, v x.val = x := by
    rintro ⟨_, x, rfl⟩
    exact Subtype.ext (congrArg s (hrs x))
  have hsep : SeparableSpace F :=
    (rangeFactorization_surjective (f := s)).denseRange.separableSpace (hs.subtype_mk _)
  obtain ⟨R, hR, hR'⟩ := h F (isCompact_range hs).isClosed hsep ⟨v, hv, hfix⟩
  let t : Ultrafilter ℕ → K := r ∘ Subtype.val ∘ R
  have ht : Continuous t := hr.comp (continuous_subtypeVal.comp hR)
  have ht' (x) : t (s x).val = x := by
    have h₁ : R (s x).val = ⟨s x, mem_range_self x⟩ := hR' ⟨s x, mem_range_self x⟩
    exact (congrArg (fun y ↦ r y.val) h₁).trans (hrs x)
  obtain ⟨g, hg⟩ := tree_sequence hs t ht ht'
  exact hkill g (fun x ↦ ⟨s x, hrs x, hg x⟩)

end TopologyByExample.OpenProblems.Resolved.SimonRetract
