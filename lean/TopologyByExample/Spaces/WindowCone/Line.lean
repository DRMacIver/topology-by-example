/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Block
import TopologyByExample.Spaces.WindowCone.Sequence
import TopologyByExample.Spaces.WindowCone.First
import TopologyByExample.Spaces.WindowCone.Gaps
import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# An Aronszajn continuum with countably many gaps around a separable closed set

Every long strictly monotone sequence would pass through uncountably many
distinct rational points in one block. For a countable set of cuts, choose
countably many principal cuts approaching each one from above. Their labels
are bounded as ordinals. Restricting the labels at a higher level therefore
retains every comparison with the chosen cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.WindowCone

private theorem no_long_points (a : OmegaOne → Label) (q : OmegaOne → ℚ)
    (h : StrictMono (fun i ↦ point (a i) (q i)) ∨ StrictAnti (fun i ↦ point (a i) (q i))) :
    False := by
  have hm : Monotone a ∨ Antitone a := by
    rcases h with h | h
    · left
      intro i j hij
      rcases hij.eq_or_lt with rfl | hl
      · exact le_rfl
      exact (point_lt.mp (h hl)).elim le_of_lt fun e ↦ e.1.le
    · right
      intro i j hij
      rcases hij.eq_or_lt with rfl | hl
      · exact le_rfl
      exact (point_lt.mp (h hl)).elim le_of_lt fun e ↦ e.1.le
  obtain ⟨b,hb⟩ := long_constant a hm
  have hc : {i | a i = b}.Countable := by
    refine countable_of_injective_of_countable_image (f := q) ?_
      (countable_univ.mono (subset_univ _))
    intro i hi j hj e
    have hinj := h.elim StrictMono.injective StrictAnti.injective
    exact hinj (congrArg₂ point ((show a i = b from hi).trans (Eq.symm hj)) e)
  obtain ⟨u,hu⟩ := OmegaOne.bddAbove_of_countable hc
  obtain ⟨j, hj, he⟩ := hb u
  exact hj.not_ge (hu (show j ∈ _ from he))

instance : FirstCountableTopology Line := by
  apply first_of_no_long_sequence
  · intro f hf
    choose a q h using fun i ↦ between (hf (Order.lt_succ i))
    apply no_long_points a q
    exact Or.inl fun i j hij ↦
      ((h i).2.trans_le (hf.monotone (Order.succ_le_of_lt hij))).trans (h j).1
  · intro f hf
    choose a q h using fun i ↦ between (hf (Order.lt_succ i))
    apply no_long_points a q
    exact Or.inr fun i j hij ↦
      ((h j).2.trans_le (hf.antitone (Order.succ_le_of_lt hij))).trans (h i).1

private theorem bounded_test (B : Set Line) (hb : B.Countable) :
    ∃ μ, ∀ b ∈ B, ∀ x > b, ∃ a q, index a < μ ∧ b < point a q ∧ point a q < x := by
  have : Countable B := hb.to_subtype
  choose s hs hc he using fun b : B ↦ exists_countable_coinitial_Ioi b.val
  have (b : B) : Countable (s b) := (hc b).to_subtype
  choose a q h using fun (b : B) (c : s b) ↦
    between (show b.val < c.val from hs b c.property)
  let label (i : Σ b : B, s b) := index (a i.1 i.2)
  obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable (countable_range label)
  obtain ⟨μ, hμ⟩ := exists_gt u
  refine ⟨μ, ?_⟩
  intro b hB x hx
  let y : B := ⟨b, hB⟩
  obtain ⟨c, hs', hcx⟩ := he y x hx
  let z : s y := ⟨c, hs'⟩
  exact ⟨a y z, q y z, lt_of_le_of_lt (hu (mem_range_self (f := label) ⟨y,z⟩)) hμ,
    (h y z).1, (h y z).2.trans_le hcx⟩

private theorem same_side {a b c : Label} {μ : OmegaOne} (hc : index c < μ)
    (e : initial μ a = initial μ b) {r q : ℚ} (h : point c r < point a q) :
    point c r < point b q := by
  rcases point_lt.mp h with h | ⟨rfl,hr⟩
  · by_cases hcb : c < b
    · exact point_lt.mpr (.inl hcb)
    have he := initial_convex (le_of_not_gt hcb) h.le e.symm
    exact (h.ne (initial_unique hc (he.symm.trans e.symm))).elim
  · exact point_lt.mpr (.inr ⟨initial_unique hc e, hr⟩)

/-- Every closed separable set in the completed line has a complement
covered by countably many open convex sets. -/
theorem line_gaps : CountableGaps Line := by
  let D := {x : Line | ∃ a q, point a q = x}
  apply countableGaps_of_traces D
  · intro x y h
    obtain ⟨a,q,ha,hq⟩ := between h
    exact ⟨_, ⟨a,q,rfl⟩, ha, hq⟩
  intro B hb
  obtain ⟨μ,hμ⟩ := bounded_test B hb
  have compare {x : Line} (hx : x ∈ B) {a b : Label} {q : ℚ}
      (he : initial μ a = initial μ b) (ha : x < point a q) : x < point b q := by
    obtain ⟨c,r,hc,hl,hr⟩ := hμ x hx _ ha
    exact hl.trans (same_side hc he hr)
  let P := range (initial μ)
  have : Countable P := (initial_countable μ).to_subtype
  let trace (p : P × ℚ) := B ∩ Iio (point p.1.property.choose p.2)
  apply (countable_range trace).mono
  rintro _ ⟨_, ⟨a,q,rfl⟩, rfl⟩
  let p : P := ⟨initial μ a, mem_range_self _⟩
  have he : initial μ p.property.choose = initial μ a := p.property.choose_spec
  refine ⟨(p,q), ?_⟩
  ext x
  exact and_congr_right fun hx ↦ ⟨compare hx he, compare hx he.symm⟩

end TopologyByExample.WindowCone
