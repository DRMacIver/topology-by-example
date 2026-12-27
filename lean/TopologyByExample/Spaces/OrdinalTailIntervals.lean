/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailRecursion

/-!
# A countable test misses some truncation interval

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I]

theorem miss_interval {a b : OmegaOne → I} (h : ∀ i j, i < j → b i < a j)
    {K : Set (WithTop I)} (hk : K.Countable) :
    ∃ i, ∀ t ∈ K, t ∉ Ico (a i : WithTop I) (b i) := by
  by_contra! hn
  choose t ht hu using hn
  let u (i : OmegaOne) : K := ⟨t i, ht i⟩
  have strict : StrictMono u := by
    intro i j hij
    exact (hu i).2.trans_le ((WithTop.coe_lt_coe.mpr (h i j hij)).le.trans (hu j).1)
  exact aleph0_lt_aleph_one.not_ge
    (omega_card.symm.trans_le ((mk_le_of_injective strict.injective).trans hk.le_aleph0))

theorem clip_agree {x : Space I} {a b : I} (hs : Settled x.val b)
    {K : Set (WithTop I)} (hk : ∀ t ∈ K, t ∉ Ico (a : WithTop I) b) :
    Agree (clip a x).val x.val K := by
  intro i hi
  change above a i ∈ x.val ↔ i ∈ x.val
  rw [above]
  split
  · exact Iff.rfl
  rename_i hn
  have hb : (b : WithTop I) ≤ i := le_of_not_gt fun h ↦ hk i hi ⟨le_of_not_gt hn, h⟩
  cases i with
  | top => exact Iff.rfl
  | coe i => exact (hs i (WithTop.coe_le_coe.mp hb)).symm

variable [Nonempty I] [WellFoundedLT I]

/-- Every such map is insensitive to all variations beyond some cut. -/
theorem truncates (h : Long I) {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y]
    [T1Space Y] {f : Space I → Y} (hf : Continuous f) :
    ∃ b : I, ∀ x, f (clip b x) = f x := by
  by_contra! hn
  choose x hx using hn
  choose c hc using fun i ↦ settled (x i)
  obtain ⟨e, _, he⟩ := sequence h.not_short c (fun _ ↦ Classical.arbitrary I)
  obtain ⟨d, hd⟩ := h.bound (c ∘ e)
  obtain ⟨K, hk, ht⟩ := controls_on hf (level_lindelof d)
  obtain ⟨i, hi⟩ := miss_interval (a := e) (b := c ∘ e) he hk
  have hv : x (e i) ∈ level d := ((hc _).mono (hd i).le).bounded
  exact hx _ (ht _ hv _ (clip_agree (hc _) hi))

end TopologyByExample.OrdinalTail
