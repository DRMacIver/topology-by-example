/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Rigidity on a tail of the countable ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalHomotopies

noncomputable section

variable {X : Type*} [TopologicalSpace X] [UniqueSequentialLimitsSpace X]
  {P : Type*} [TopologicalSpace P] [FirstCountableTopology P]

private theorem equalizer {f g : P → X} (hf : Continuous f) (hg : Continuous g) :
    IsClosed {t | f t = g t} := by
  apply isClosed_of_closure_subset
  intro t ht
  obtain ⟨s, hs, hl⟩ := mem_closure_iff_seq_limit.mp ht
  exact UniqueSequentialLimitsSpace.eq_of_tendsto ((hf.tendsto _).comp hl)
    (((hg.tendsto _).comp hl).congr (fun n ↦ (show f (s n) = g (s n) from hs n).symm))

variable [LocallyConnectedSpace P] [PreconnectedSpace P]

/-- Two maps from a connected, locally connected space that only
differ inside a totally disconnected set must be constant if they differ at a single point. -/
theorem fixed_pair {F : Set X} (hF : IsTotallyDisconnected F)
    {f g : P → X} (hf : Continuous f) (hg : Continuous g)
    (hp : ∀ t, f t = g t ∨ (f t ∈ F ∧ g t ∈ F))
    {s : P} (hs : f s ≠ g s) : ∀ t, f t = f s ∧ g t = g s := by
  let S := {t | f t = f s ∧ g t = g s}
  have hsc : IsClosed S := (equalizer hf (continuous_const (y := f s))).inter
    (equalizer hg (continuous_const (y := g s)))
  have hso : IsOpen S := by
    apply isOpen_iff_mem_nhds.mpr
    rintro t ⟨ht, hu⟩
    have hne : f t ≠ g t := by rwa [ht, hu]
    obtain ⟨U, hU, ho, htU, hc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance t _
        ((equalizer hf hg).isOpen_compl.mem_nhds hne)
    have H (u) (hu : u ∈ U) := (hp u).resolve_left (hU hu)
    refine mem_of_superset (ho.mem_nhds htU) fun u hu' ↦ ⟨?_, ?_⟩
    · exact (hF (f '' U) (image_subset_iff.mpr fun v hv ↦ (H v hv).1)
        (hc.isPreconnected.image f hf.continuousOn) (mem_image_of_mem f hu')
        (mem_image_of_mem f htU)).trans ht
    · exact (hF (g '' U) (image_subset_iff.mpr fun v hv ↦ (H v hv).2)
        (hc.isPreconnected.image g hg.continuousOn) (mem_image_of_mem g hu')
        (mem_image_of_mem g htU)).trans hu
  have h : S = univ := IsClopen.eq_univ ⟨hsc, hso⟩ ⟨s, rfl, rfl⟩
  exact fun t ↦ show t ∈ S from h.symm ▸ mem_univ t

/-- If each map out of ω₁ is eventually constant or eventually lands in a closed,
totally disconnected part, an injection from ω₁ is fixed on a tail throughout
every homotopy. The parameter may be any separable, connected, locally
connected, first-countable space. -/
theorem fixed_tail [SeparableSpace P] {F : Set X} (hF : IsClosed F)
    (hd : IsTotallyDisconnected F)
    (hdich : ∀ f : OmegaOne → X, Continuous f →
      ∃ a, ∀ b ≥ a, f b = f a ∨ (f b ∈ F ∧ f a ∈ F))
    {H : P × OmegaOne → X} (h : Continuous H) {s : P}
    (hi : Function.Injective fun a ↦ H (s, a)) :
    ∃ a, ∀ b ≥ a, ∀ t, H (t, b) = H (s, b) := by
  obtain ⟨D, hc, hD⟩ := exists_countable_dense P
  choose u hu using fun t : D ↦ hdich (fun b ↦ H (t, b))
    (h.comp (continuous_const.prodMk continuous_id))
  have : Countable D := hc.to_subtype
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range u)
  refine ⟨a, fun b hb ↦ ?_⟩
  obtain ⟨c, hc⟩ := exists_gt b
  have cts (d : OmegaOne) : Continuous fun t ↦ H (t, d) :=
    h.comp (continuous_id.prodMk continuous_const)
  intro t
  refine (fixed_pair hd (cts b) (cts c) ?_ (hi.ne hc.ne) t).1
  have hcl := (equalizer (cts b) (cts c)).union
    ((hF.preimage (cts b)).inter (hF.preimage (cts c)))
  intro y
  refine closure_minimal ?_ hcl (hD y)
  · intro z hz
    have hh : u ⟨z, hz⟩ ≤ b := (ha (mem_range_self _)).trans hb
    rcases hu ⟨z,hz⟩ b hh with h₁|h₁ <;>
      rcases hu ⟨z,hz⟩ c (hh.trans hc.le) with h₂|h₂
    · exact .inl (h₁.trans h₂.symm)
    · exact .inr ⟨show H (z, b) ∈ F from mem_of_eq_of_mem h₁ h₂.2, h₂.1⟩
    · exact .inr ⟨h₁.1, show H (z, c) ∈ F from mem_of_eq_of_mem h₂ h₁.2⟩
    · exact .inr ⟨h₁.1, h₂.1⟩

end

end TopologyByExample.OrdinalHomotopies
