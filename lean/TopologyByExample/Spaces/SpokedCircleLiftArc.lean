/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpokedCircleLiftRange
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.Real.Cardinality

/-!
# No surjection of the spoked circle is null-homotopic

When a path reaches a marked tip, the final segment on that arc must
traverse both turns. A real lift of the angular coordinate consequently
has an excursion of the marked height. For a surjection, at most one arc
can contain the image of the common initial point away from the origin.
Thus the excursion heights would contain a dense set in an interval,
contradicting their closedness and countability there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.SpokedCircle

private theorem last_zero {m : I → I} (hm : Continuous m) (h₀ : m 0 = 0)
    {b : I} (hb : m b = 1) : ∃ a < b, m a = 0 ∧ ∀ t ∈ Ioc a b, m t ≠ 0 := by
  have hc : IsCompact (Iic b ∩ m ⁻¹' {0}) :=
    (isClosed_Iic.inter (isClosed_singleton.preimage hm)).isCompact
  obtain ⟨a, ⟨hle, ha⟩, hmax⟩ := hc.exists_isGreatest ⟨0, b.property.1, h₀⟩
  refine ⟨a, lt_of_le_of_ne hle ?_, ha, fun t ht h ↦ ht.1.not_ge (hmax ⟨ht.2, h⟩)⟩
  rintro rfl
  exact zero_ne_one ((show m a = 0 from ha).symm.trans hb)

/-- A real lift along a path from a zero marker to the free tip has an excursion
at the corresponding height. -/
theorem reach_tip {r : heights} {m : I → I} {f : I → ℝ}
    (hm : Continuous m) (hf : Continuous f) (h₀ : m 0 = 0) {b : I} (hb : m b = 1)
    (hp : ∀ t, m t ≠ 0 → (f t : A) = angle r (m t)) :
    ∃ a u v, Excursion f r a b u v := by
  obtain ⟨a, hab, ha, hpos⟩ := last_zero hm h₀ hb
  have he : Continuous (fun t ↦ angle r (m t)) :=
    continuous_angle.comp (continuous_const.prodMk hm)
  have hq : Continuous ((↑) : ℝ → A) := AddCircle.continuous_mk' (1 : ℝ)
  have hproj : ∀ t ∈ Icc a b, (f t : A) = angle r (m t) := by
    have hs : Ioc a b ⊆ {t | (f t : A) = angle r (m t)} := fun t h ↦ hp t (hpos t h)
    have hc := closure_minimal hs (isClosed_eq (hq.comp hf) (hq.comp he))
    rw [closure_Ioc hab.ne] at hc
    exact fun _ ht ↦ hc ht
  have hfa : (f a : A) = 0 := by rw [hproj a (left_mem_Icc.mpr hab.le), ha, angle_zero]; rfl
  have heq' : EqOn f (fun t ↦ f a + angle r (m t)) (Icc a b) := by
    apply (AddCircle.isCoveringMap_coe (1 : ℝ)).eqOn_of_comp_eqOn isPreconnected_Icc
      hf.continuousOn (continuous_const.add he).continuousOn _ (left_mem_Icc.mpr hab.le)
    · change f a = f a + angle r (m a)
      rw [ha, angle_zero, add_zero]
    · intro t ht
      change (f t : A) = ((f a + angle r (m t) : ℝ) : A)
      rw [AddCircle.coe_add, hfa, zero_add, hproj t ht]
  have heq {t : I} (ht : t ∈ Icc a b) : f t = f a + angle r (m t) := heq' ht
  have hsur (z : I) : ∃ t ∈ Icc a b, m t = z :=
    intermediate_value_Icc hab.le hm.continuousOn
      (show z ∈ Icc (m a) (m b) by rw [ha, hb]; exact z.property)
  obtain ⟨u, hu, hm₁⟩ := hsur ⟨1 / 3, by norm_num, by norm_num⟩
  obtain ⟨v, hv, hm₂⟩ := hsur ⟨2 / 3, by norm_num, by norm_num⟩
  have hup : f u = f a + r := by rw [heq hu, hm₁, angle_first]
  have hvp : f v = f a + r - 1 := by rw [heq hv, hm₂, angle_second]; ring
  refine ⟨a, u, v, hu, hv, hfa, ?_, hup, hvp, fun t ↦ ?_⟩
  · rw [heq (right_mem_Icc.mpr hab.le), hb, angle_one, add_zero]
  · refine or_iff_not_imp_left.mpr fun h₁ ↦ or_iff_not_imp_left.mpr fun h₂ ↦ ?_
    rw [hup, hvp, heq (show t ∈ Icc a b from ⟨(lt_of_not_ge h₁).le, (lt_of_not_ge h₂).le⟩)]
    obtain ⟨hl, hr⟩ := angle_bounds r (m t)
    constructor <;> linarith

variable {g : Space → Space} {L : Space → ℝ}

private theorem marked_offset (hg : Continuous g) (hs : Surjective g)
    (hl : Continuous L) (he : ∀ x, (L x : A) = projection (g x))
    (q : Label) (h₀ : marker q.val (g base) = 0) :
    (q.val : ℝ) ∈ offsets (L ∘ spoke) := by
  obtain ⟨x, hx⟩ := hs (spoke (marked q, 1))
  obtain ⟨⟨d, b⟩, rfl⟩ := surjective_spoke x
  let p (t : I) := spoke (d, t)
  have hp : Continuous p := continuous_spoke.comp (continuous_const.prodMk continuous_id)
  have hm := (continuous_marker q.val).comp (hg.comp hp)
  have hz : marker q.val (g (p 0)) = 0 := by unfold p; rwa [spoke_zero]
  have hb : marker q.val (g (p b)) = 1 := hx.symm ▸ marker_tip q
  obtain ⟨a, u, v, hw⟩ := reach_tip (r := ⟨q.val, q.property⟩)
    hm (hl.comp hp) hz hb (fun t ht ↦ (he (p t)).trans (projection_of_marker (q := q) ht))
  exact ⟨d, a, b, u, v, hw⟩

private theorem dense_offsets (hg : Continuous g) (hs : Surjective g)
    (hl : Continuous L) (he : ∀ x, (L x : A) = projection (g x)) :
    Ioo (1 / 4 : ℝ) (3 / 4) ⊆ offsets (L ∘ spoke) := by
  obtain ⟨⟨d, t⟩, hd⟩ := surjective_spoke (g base)
  have ho (q : ℚ) (hq : (q : ℝ) ∈ heights) (hne : (q : ℝ) ≠ d.val.1.val) :
      (q : ℝ) ∈ offsets (L ∘ spoke) := by
    apply marked_offset hg hs hl he ⟨q, hq⟩
    rw [← hd]
    have hh := (d.property q).resolve_right hne.symm
    change (if d.val.2 q then t else 0) = 0
    simp [hh]
  intro r hr
  rw [← (isClosed_offsets (hl.comp continuous_spoke)).closure_eq]
  apply mem_closure_iff.mpr
  intro U hu hru
  obtain ⟨a, b, hab, hub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (Filter.inter_mem (hu.mem_nhds hru) (Ioo_mem_nhds hr.1 hr.2))
  obtain ⟨q, hq, hne⟩ : ∃ q : ℚ, (q : ℝ) ∈ Ioo a b ∧ (q : ℝ) ≠ d.val.1.val := by
    rcases le_total r d.val.1.val with h | h
    · obtain ⟨q, h₁, h₂⟩ := exists_rat_btwn hab.1
      exact ⟨q, ⟨h₁, h₂.trans hab.2⟩, (h₂.trans_le h).ne⟩
    obtain ⟨q, h₁, h₂⟩ := exists_rat_btwn hab.2
    exact ⟨q, ⟨hab.1.trans h₁, h₂⟩, (h.trans_lt h₁).ne'⟩
  obtain ⟨h₁, h₂⟩ := hub hq
  exact ⟨q, h₁, ho q (Ioo_subset_Icc_self h₂) hne⟩

/-- The projection of any continuous self-surjection to the circle admits
no continuous lift to the real line. -/
theorem no_lift_of_surjective (hg : Continuous g) (hs : Surjective g) :
    ¬ ∃ L : Space → ℝ, Continuous L ∧ ∀ x, (L x : A) = projection (g x) := by
  rintro ⟨l, hl, he⟩
  have hc : (Ioo (1 / 4 : ℝ) (3 / 4)).Countable := by
    apply (countable_offsets l).mono
    exact fun x hx ↦ ⟨dense_offsets hg hs hl he hx,
      lt_trans (by norm_num) hx.1, lt_trans hx.2 (by norm_num)⟩
  exact (show ¬ (3 / 4 : ℝ) ≤ 1 / 4 by norm_num) (Cardinal.Real.Ioo_countable_iff.mp hc)

/-- No continuous surjection of the spoked circle onto itself is
null-homotopic. -/
theorem not_nullhomotopic_of_surjective (f : C(Space, Space)) (hs : Surjective f) :
    ¬ f.Nullhomotopic := by
  rintro ⟨x, ⟨H⟩⟩
  apply no_lift_of_surjective f.continuous hs
  obtain ⟨r, hr⟩ := QuotientAddGroup.mk_surjective (projection x)
  let F : C(I × Space, A) := ⟨fun p ↦ projection (H.symm p),
    continuous_projection.comp H.symm.continuous⟩
  let k := ContinuousMap.const Space r
  have h₀ (z : Space) : F (0, z) = (k z : A) :=
    (congrArg projection (H.symm.apply_zero z)).trans hr.symm
  let hp := AddCircle.isCoveringMap_coe (1 : ℝ)
  let G := hp.liftHomotopy F k h₀
  refine ⟨fun z ↦ G (1, z), G.continuous.comp (continuous_const.prodMk continuous_id), fun z ↦ ?_⟩
  exact (congrFun (hp.liftHomotopy_lifts F k h₀) (1, z)).trans
    (congrArg projection (H.symm.apply_one z))

end TopologyByExample.SpokedCircle
