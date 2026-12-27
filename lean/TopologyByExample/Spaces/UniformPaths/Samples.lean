/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformPaths.Markers
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# Finite sampling of spoke labels

A compact family of paths has finitely many sample times which recover the
labels of all finite spokes it meets at their midpoints. If the parameter set is
also countable these labels cannot include the given dense sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped OnePoint unitInterval

/-- The middle band of the spokes. -/
def band := {x : X | radius x ∈ Ioo (1 / 3) (2 / 3)}

lemma band_open : IsOpen band := isOpen_Ioo.preimage continuous_radius

/-- On the middle band this recovers the height of the incident vertex. -/
private def baseHeight (x : X) := height x / (1 - radius x)

/-- A globally continuous function that recovers the label on the middle band. -/
private def colour (x : X) :=
  x.val.2.2.2.2.2 / max (1 / 9) (radius x * (1 - radius x))

private lemma continuous_colour : Continuous colour :=
  continuous_subtypeVal.snd.snd.snd.snd.snd.div
    (continuous_const.max (continuous_radius.mul (continuous_const.sub continuous_radius)))
    (fun _ => (lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1 / 9) (le_max_left _ _)).ne')

private lemma band_coords {x : X} (h : x ∈ band) :
    ∃ p : Slot, baseHeight x = rate p.val.1 ∧ colour x = p.val.2.val := by
  obtain ⟨h1, h2⟩ := h
  rcases cases_X x with ⟨i, k, t, rfl⟩ | ⟨p, t, rfl⟩
  · norm_num at h1
  rw [radius_spoke] at h1 h2
  have h0 : 1 - t.val ≠ 0 := by linarith
  have h3 : 1 / 9 ≤ t.val * (1 - t.val) := by
    nlinarith [mul_nonneg (show 0 ≤ t.val - 1 / 3 by linarith)
      (show 0 ≤ 1 - t.val - 1 / 3 by linarith)]
  refine ⟨p, ?_, ?_⟩
  · exact mul_div_cancel_right₀ _ h0
  change p.val.2.val * t.val * (1 - t.val) / max (1 / 9) (t.val * (1 - t.val)) = _
  rw [max_eq_right h3, mul_assoc]
  exact mul_div_cancel_right₀ _ (by linarith)

private lemma band_label {s : Set X} (hs : IsPreconnected s) (hb : s ⊆ band) {n : ℕ}
    (h : spoke (finiteSlot n) half ∈ s) {x : X} (hx : x ∈ s) :
    colour x = (label n).val := by
  have hc : ContinuousOn baseHeight s :=
    continuous_height.continuousOn.div (continuous_const.sub continuous_radius).continuousOn
      (fun y hy => by
        have h' : radius y < 2 / 3 := (hb hy).2
        linarith)
  let := countable_K
  have hr : (baseHeight '' s).Countable := by
    apply (countable_range rate).mono
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨p, e, -⟩ := band_coords (hb hy)
    exact ⟨_, e.symm⟩
  have he := const_on_connected hs hc hr hx h
  have h' : baseHeight (spoke (finiteSlot n) half) = rate n :=
    mul_div_cancel_right₀ _ (by norm_num [half])
  obtain ⟨p, hp, hc⟩ := band_coords (hb hx)
  have hi := eq_finiteSlot (rate_injective (hp.symm.trans (he.trans h')))
  exact hc.trans (congrArg (fun q : Slot => q.val.2.val) hi)

variable {P : Type*} [TopologicalSpace P] {g : P × I → X}

private lemma label_nhds (hg : Continuous g) (x : P × I) (hx : radius (g x) = 1 / 2) :
    ∀ᶠ y in 𝓝 x, ∀ n, g y = spoke (finiteSlot n) half → colour (g (y.1, x.2)) = (label n).val := by
  have h : g ⁻¹' band ∈ 𝓝 (x.1, x.2) :=
    (band_open.preimage hg).mem_nhds (show g x ∈ band by simp [band, hx]; norm_num)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp h
  obtain ⟨w, hw, how, hxt, hcw⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp interval_locallyConnected x.2 v hv
  filter_upwards [prod_mem_nhds hu (how.mem_nhds hxt)] with y hy
  intro n hn
  let f := fun t : I => g (y.1, t)
  have hf : Continuous f := hg.comp (continuous_const.prodMk continuous_id)
  apply band_label (hcw.isPreconnected.image f hf.continuousOn) _ ⟨y.2, hy.2, hn⟩ ⟨x.2, hxt, rfl⟩
  rintro _ ⟨z, hz, rfl⟩
  exact huv (show (y.1, z) ∈ u ×ˢ v from ⟨hy.1, hw hz⟩)

/-- All labels reached by the family at finite spoke midpoints lie in a countable
compact subset of the reals. -/
theorem sampled_labels [CompactSpace P] [Countable P] (hg : Continuous g) :
    ∃ s : Set ℝ, IsCompact s ∧ s.Countable ∧
      ∀ n, spoke (finiteSlot n) half ∈ range g → (label n).val ∈ s := by
  let b := {x | radius (g x) = 1 / 2}
  have h : IsCompact b := (isClosed_eq (continuous_radius.comp hg) continuous_const).isCompact
  obtain ⟨t, -, ht⟩ := h.elim_nhds_subcover
    (fun x => {y | ∀ n, g y = spoke (finiteSlot n) half →
      colour (g (y.1, x.2)) = (label n).val}) (label_nhds hg)
  let s := fun x : P × I => range fun p => colour (g (p, x.2))
  refine ⟨⋃ x ∈ t, s x, t.isCompact_biUnion ?_,
    t.finite_toSet.countable.biUnion (fun _ _ => countable_range _), ?_⟩
  · intro x _
    exact isCompact_range (continuous_colour.comp
      (hg.comp (continuous_id.prodMk continuous_const)))
  rintro n ⟨x, hx⟩
  have hx' : x ∈ b := by change radius (g x) = _; rw [hx]; rfl
  obtain ⟨y, hy, h'⟩ := mem_iUnion₂.mp (ht hx')
  exact mem_iUnion₂.mpr ⟨y, hy, x.1, h' n hx⟩

/-- A compact countably parametrized family must miss some dense-sequence label. -/
theorem misses_label [CompactSpace P] [Countable P] (hg : Continuous g) :
    ¬∀ k, ∃ n, label n = denseSeq I k ∧ spoke (finiteSlot n) half ∈ range g := by
  obtain ⟨s, hs, hc, ht⟩ := sampled_labels hg
  intro h
  have hsub : Icc (0 : ℝ) 1 ⊆ s := by
    intro x hx
    refine (denseRange_denseSeq I).induction_on (p := fun u : I => u.val ∈ s)
      ⟨x, hx⟩ (hs.isClosed.preimage continuous_subtypeVal) (fun k => ?_)
    obtain ⟨n, hn, h'⟩ := h k
    rw [← hn]
    exact ht n h'
  exact zero_lt_one.not_ge (Cardinal.Real.Icc_countable_iff.mp (hc.mono hsub))

end TopologyByExample.UniformPaths
