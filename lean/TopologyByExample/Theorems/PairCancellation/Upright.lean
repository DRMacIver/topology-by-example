/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Prepared
import TopologyByExample.Theorems.FixedPointCompactExtension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving the lower side along verticals without coincidences

A possible coincidence with a vertical motion satisfies three
closed coordinate conditions. If the disk contains no such pair,
compactness lets the whole motion take place inside a neighbourhood
with the same exclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {a b : ℝ} {l : ℝ → ℝ}

/-- No point of the spanning disk is taken to a point weakly above
it on the same vertical segment. -/
def NoRise (f : X ≃ₜ X) (e : Space → X) (a b : ℝ) (l : ℝ → ℝ) : Prop :=
  ∀ s ∈ Icc a b, ∀ z ∈ Icc (0 : ℝ) (l s), ∀ v ∈ Icc z (l s),
    f (e (s, 0, z)) ≠ e (s, 0, v)

private def bad (f : X ≃ₜ X) (e : Space → X) : Set (Space × Space) :=
  {p | f (e p.1) = e p.2 ∧ p.1.1 = p.2.1 ∧ p.1.2.1 = p.2.2.1 ∧ p.1.2.2 ≤ p.2.2.2}

private theorem closed_bad (he : IsOpenEmbedding e) : IsClosed (bad f e) :=
  (isClosed_eq (f.continuous.comp (he.continuous.comp continuous_fst))
    (he.continuous.comp continuous_snd)).inter
    ((isClosed_eq continuous_fst.fst continuous_snd.fst).inter
      ((isClosed_eq continuous_fst.snd.fst continuous_snd.snd.fst).inter
        (isClosed_le continuous_fst.snd.snd continuous_snd.snd.snd)))

private theorem clear_near (h : Tent f e O a b l) (he : IsOpenEmbedding e)
    (ho : IsOpen O) (hr : NoRise f e a b l) :
    ∃ W : Set Space, IsOpen W ∧ disk id a b l ⊆ W ∧ IsCompact (closure W) ∧
      closure W ⊆ e ⁻¹' offEnds e O ∧ W ×ˢ W ⊆ (bad f e)ᶜ := by
  have hs : disk id a b l ×ˢ disk id a b l ⊆ (bad f e)ᶜ := by
    rintro ⟨_, _⟩ ⟨⟨s, hs, z, hz, rfl⟩, ⟨t, _, u, hu, rfl⟩⟩ ⟨h₁, h₂, _, h₃⟩
    change s = t at h₂
    subst t
    exact hr s hs z hz u ⟨h₃, hu.2⟩ h₁
  have hd : IsCompact (disk id a b l) := h.heights.compact
  obtain ⟨U, V, hu, hv, hU, hV, hs'⟩ :=
    generalized_tube_lemma hd hd (closed_bad he).isOpen_compl hs
  have hi : disk id a b l ⊆ e ⁻¹' offEnds e O := by
    rintro _ ⟨s, hs, z, hz, rfl⟩
    exact h.disk_offEnds he ⟨s, hs, z, hz, rfl⟩
  obtain ⟨W, hw, hW, hw', hk⟩ := exists_open_between_and_isCompact_closure hd
    (((open_offEnds e ho).preimage he.continuous).inter (hu.inter hv))
    (subset_inter hi (subset_inter hU hV))
  have hsub := subset_closure.trans hw'
  exact ⟨W, hw, hW, hk, hw'.trans inter_subset_left, fun _ hx ↦
    hs' ⟨(hsub hx.1).2.1, (hsub hx.2).2.2⟩⟩

private theorem lift_vertical (h : Tent f e O a b l) {W : Set Space}
    (hw : IsOpen W) (hW : disk id a b l ⊆ W) :
    ∃ F ∈ Isotopy.supportedIn W, (∀ s, F.map 1 (s, 0, 0) = (s, 0, l s)) ∧
      ∀ s w z, ∃ u ≥ z, F.map 1 (s, w, z) = (s, w, u) := by
  obtain ⟨c, hc, hmax⟩ := isCompact_Icc.exists_isMaxOn
    (nonempty_Icc.mpr h.lt.le) h.cont.continuousOn
  have hn : ∀ s, (0 : ℝ → ℝ) s ≤ l s := by
    intro s
    by_cases hs : s ∈ Icc a b
    · exact h.heights.order s hs
    exact (h.zero s (fun h' ↦ hs (Ioo_subset_Icc_self h'))).symm.le
  have hb (s) : l s - (0 : ℝ → ℝ) s ≤ l c := by
    change l s - 0 ≤ l c
    rw [sub_zero]
    by_cases hs : s ∈ Icc a b
    · exact hmax hs
    rw [h.zero s (fun h' ↦ hs (Ioo_subset_Icc_self h'))]
    exact hn c
  refine vertical_ordered continuous_const h.cont hn hb hw (fun s hs z hz ↦ ?_)
  have hmem : s ∈ Ioo a b := by
    by_contra h'
    exact hs.ne (h.zero _ h').symm
  exact hW ⟨s, Ioo_subset_Icc_self hmem, z, hz, rfl⟩

/-- Under the one-sided return condition a single inverse vertical
motion puts the image arc on the axis, with the same parametrisation. -/
theorem align (h : Tent f e O a b l) (he : IsOpenEmbedding e)
    (ho : IsOpen O) (hf : ∀ x ∈ offEnds e O, f x ≠ x) (hr : NoRise f e a b l) :
    ∃ J, Preserves f J O ∧ Advances (J.map 1 ∘ f) e := by
  obtain ⟨W, hw, hW, hk, hsub, hclear⟩ := h.clear_near he ho hr
  obtain ⟨F, hF, haxis, hraise⟩ := h.lift_vertical hw hW
  have hF' : F ∈ Isotopy.supportedIn (closure W) :=
    fun t x hx ↦ hF t x fun h ↦ hx (subset_closure h)
  obtain ⟨J, hj, heq⟩ := extend_compact_isotopy he hk hF'
  have hj' : Supported J (offEnds e O) :=
    ⟨_, hk.image he.continuous, image_subset_iff.mpr hsub, hj⟩
  refine ⟨J.inverse, Preserves.of_post hj'.inverse sdiff_subset hf (fun x ↦ ?_), ?_⟩
  · change (J.map 1).symm (f x) = x ↔ _
    rw [(J.map 1).symm_apply_eq]
    by_cases hx : x ∈ e '' W
    · obtain ⟨⟨s, w, z⟩, hx, rfl⟩ := hx
      refine iff_of_false (fun hy ↦ ?_) (hf _ (hsub (subset_closure hx)))
      have hu := Isotopy.mapsTo_supportedIn hF 1 hx
      obtain ⟨u, hu', hxy⟩ := hraise s w z
      rw [heq, hxy] at hy
      rw [hxy] at hu
      exact hclear (show ((s, w, z), (s, w, u)) ∈ W ×ˢ W from ⟨hx, hu⟩)
        ⟨hy, rfl, rfl, hu'⟩
    have hx' : J.map 1 x = x := by
      by_cases hm : x ∈ e '' closure W
      · obtain ⟨p, _, rfl⟩ := hm
        rw [heq, hF 1 _ (fun h ↦ hx (mem_image_of_mem e h))]
      exact hj 1 x hm
    rw [hx']
  intro s hs
  obtain ⟨t, ht, ht', hlt⟩ := h.image s hs
  refine ⟨t, ht, ?_, hlt⟩
  change (J.map 1).symm (f (e (s, 0))) = e (t, 0, 0)
  rw [(J.map 1).symm_apply_eq, heq, haxis, ht']

/-- Removal of a pair when no vertical segment of the disk has an
upward return. -/
theorem remove (h : Tent f e O a b l) (hp : Patch f e O) (hr : NoRise f e a b l) :
    Removable f O (e 0) (e (1, 0)) := by
  obtain ⟨J, hj, ha⟩ := h.align hp.chart hp.region hp.free hr
  have hr' := hp.radial.post hp.chart hj
  exact (remove_axis (f := f.trans (J.map 1)) hp.chart hp.region hp.axis ha
    hr'.left hr'.right).post hj.support hj.fixed hj.last

/-- A time function increasing on the one-step returns and
nonincreasing on vertical segments suffices to remove the pair. -/
theorem remove_of_order (h : Tent f e O a b l) (hp : Patch f e O)
    {r : X → ℝ} (hret : ∀ x ∈ disk e a b l, f x ∈ disk e a b l → r x < r (f x))
    (hver : ∀ s ∈ Icc a b, AntitoneOn (fun z ↦ r (e (s, 0, z))) (Icc 0 (l s))) :
    Removable f O (e 0) (e (1, 0)) := by
  apply h.remove hp
  intro s hs z hz v hv heq
  have hv' : v ∈ Icc 0 (l s) := ⟨hz.1.trans hv.1, hv.2⟩
  have hlt := hret _ ⟨s, hs, z, hz, rfl⟩ ⟨s, hs, v, hv', heq.symm⟩
  rw [heq] at hlt
  exact hlt.not_ge (hver s hs hz hv' hv.1)

assert_standard_axioms remove
assert_standard_axioms remove_of_order

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
