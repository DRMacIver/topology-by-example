/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.ProperSpace.Real
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Order.Disjointed
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular
import TopologyByExample.Theorems.ForcingBaseTwin092
import TopologyByExample.Theorems.IrreducibleBetween

/-!
# The two ends of a one-to-one image of the line

Let `e` be a continuous bijection from the line onto a compact Hausdorff space `X`, and let `A` and
`Ω` be the sets of cluster points of `e t` for `t → -∞` and `t → ∞`. By the Baire category theorem
the preimage of `Ω` contains no half-line `[a, ∞)`. Sierpiński's theorem on countable partitions of
continua into closed sets then shows that, up to a reversal of the line, one of two cases holds:
`A` and `Ω` are contained in the image of a compact interval, or `A` is contained in such an image,
`A ⊆ Ω`, and the preimage of `Ω` is bounded above.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.LineEnds

variable {X : Type*} [TopologicalSpace X] {e : ℝ → X}

/-- The cluster points of a function on the line along a filter. -/
@[expose] def ends (e : ℝ → X) (l : Filter ℝ) : Set X := {x | MapClusterPt x l e}

theorem isClosed_ends (l : Filter ℝ) : IsClosed (ends e l) := isClosed_setOfPred_clusterPt

theorem mem_ends_atTop {x : X} : x ∈ ends e atTop ↔ ∀ a, x ∈ closure (e '' Ici a) := by
  change ClusterPt x (map e atTop) ↔ _
  rw [(atTop_basis.map e).clusterPt_iff_forall_mem_closure]
  simp

theorem mem_ends_atBot {x : X} : x ∈ ends e atBot ↔ ∀ a, x ∈ closure (e '' Iic a) := by
  change ClusterPt x (map e atBot) ↔ _
  rw [(atBot_basis.map e).clusterPt_iff_forall_mem_closure]
  simp

theorem ends_neg_atBot : ends (fun t ↦ e (-t)) atBot = ends e atTop := by
  ext x
  change MapClusterPt x atBot (e ∘ Neg.neg) ↔ _
  rw [mapClusterPt_comp, map_neg_atBot]
  rfl

theorem ends_neg_atTop : ends (fun t ↦ e (-t)) atTop = ends e atBot := by
  ext x
  change MapClusterPt x atTop (e ∘ Neg.neg) ↔ _
  rw [mapClusterPt_comp, map_neg_atTop]
  rfl

private theorem isPreconnected_ends_atTop [CompactSpace X] [T2Space X] (he : Continuous e) :
    IsPreconnected (ends e atTop) := by
  have h : ends e atTop = ⋂ a : ℝ, closure (e '' Ici a) := by
    ext x
    rw [mem_ends_atTop, mem_iInter]
  rw [h]
  refine isPreconnected_iInter_of_directed (fun _ ↦ isClosed_closure)
    (fun a ↦ (isPreconnected_Ici.image _ he.continuousOn).closure) fun a b ↦ ?_
  exact ⟨max a b, closure_mono (image_mono (Ici_subset_Ici.mpr (le_max_left a b))),
    closure_mono (image_mono (Ici_subset_Ici.mpr (le_max_right a b)))⟩

private theorem isPreconnected_ends_atBot [CompactSpace X] [T2Space X] (he : Continuous e) :
    IsPreconnected (ends e atBot) := by
  rw [← ends_neg_atTop]
  exact isPreconnected_ends_atTop (he.comp continuous_neg)

/-- By the Baire category theorem no final half-line runs in the set of its cluster points. -/
private theorem not_Ici_subset [CompactSpace X] [T2Space X] (he : Continuous e)
    (hi : Function.Bijective e) (a : ℝ) : ¬ Ici a ⊆ e ⁻¹' ends e atTop := by
  intro h
  let Z := closure (e '' Ici a)
  have hZ : IsClosed Z := isClosed_closure
  have hZs : Z ⊆ ends e atTop := closure_minimal (image_subset_iff.mpr h) (isClosed_ends _)
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hZ.isCompact
  have : Nonempty Z := ⟨⟨e a, subset_closure ⟨a, self_mem_Ici, rfl⟩⟩⟩
  let F (n : ℕ) : Set Z := Subtype.val ⁻¹' (e '' Icc (-n) n)
  have hF (n : ℕ) : IsClosed (F n) :=
    ((isCompact_Icc.image he).isClosed).preimage continuous_subtypeVal
  have hU : ⋃ n, F n = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨t, ht⟩ := hi.2 z.val
    obtain ⟨n, hn⟩ := exists_nat_ge |t|
    exact mem_iUnion.mpr ⟨n, t, abs_le.mp hn, ht⟩
  obtain ⟨n, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hF hU
  obtain ⟨U, hUo, hUe⟩ := isOpen_induced_iff.mp (isOpen_interior (s := F n))
  have hzU : z.val ∈ U := by
    rw [← hUe] at hz
    exact hz
  obtain ⟨_, htU, t, hta, rfl⟩ := mem_closure_iff.mp z.property U hUo hzU
  obtain ⟨_, hsU, s, hs, rfl⟩ := mem_closure_iff.mp
    (mem_ends_atTop.mp (h hta) (max a (n + 1))) U hUo htU
  have hsZ : e s ∈ Z := subset_closure ⟨s, (le_max_left _ _).trans hs, rfl⟩
  have hsF : (⟨e s, hsZ⟩ : Z) ∈ F n := by
    refine interior_subset ?_
    rw [← hUe]
    exact hsU
  obtain ⟨r, hr, hrs⟩ := hsF
  obtain rfl := hi.1 hrs
  have := (le_max_right a ((n : ℝ) + 1)).trans hs
  linarith [hr.2]

/-- Arbitrarily large points outside a set form a sequence. -/
private theorem exists_seq {S : Set ℝ} (h : ∀ a, ∃ b ≥ a, b ∉ S) :
    ∃ u : ℕ → ℝ, Monotone u ∧ (∀ n : ℕ, (n : ℝ) ≤ u n) ∧ ∀ n, u n ∉ S := by
  choose f hf hfS using h
  let u (n : ℕ) : ℝ := Nat.rec (f 0) (fun _ a ↦ f (a + 1)) n
  have hs (n : ℕ) : u n + 1 ≤ u (n + 1) := hf (u n + 1)
  refine ⟨u, monotone_nat_of_le_succ fun n ↦ by linarith [hs n], fun n ↦ ?_, fun n ↦ ?_⟩
  · induction n with
    | zero => exact_mod_cast hf 0
    | succ n ih =>
      push_cast
      linarith [hs n]
  · rcases n with - | n
    exacts [hfS _, hfS _]

/-- A continuum which is cut into countably many closed pieces by an increasing sequence of sets of
parameters is contained in one stage. -/
private theorem exists_stage [CompactSpace X] [T2Space X] (hi : Function.Bijective e) {C : Set X}
    (hC : IsClosed C) (hp : IsPreconnected C) {W : ℕ → Set ℝ} (hW : Monotone W)
    (hU : ⋃ n, W n = univ) (h0 : IsClosed (e '' (e ⁻¹' C ∩ W 0)))
    (hs : ∀ n, IsClosed (e '' (e ⁻¹' C ∩ (W (n + 1) \ W n)))) : ∃ n, e ⁻¹' C ⊆ W n := by
  rcases C.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨0, by simp⟩
  let F (n : ℕ) := e '' (e ⁻¹' C ∩ disjointed W n)
  have hF (n : ℕ) : IsClosed (F n) := by
    rcases n with - | n
    · simpa only [F, disjointed_zero] using h0
    · have h : disjointed W (n + 1) = W (n + 1) \ W n := hW.disjointed_succ (not_isMax n)
      simpa only [F, h] using hs n
  have hd : Pairwise (Function.onFun Disjoint F) := fun m n hmn ↦
    (disjoint_image_iff hi.1).mpr
      ((disjoint_disjointed W hmn).mono inter_subset_right inter_subset_right)
  have hstage (t : ℝ) : ∃ n, t ∈ disjointed W n :=
    mem_iUnion.mp (by rw [iUnion_disjointed, hU]; trivial)
  have hcov : C ⊆ ⋃ n, F n := fun y hy ↦ by
    obtain ⟨t, rfl⟩ := hi.2 y
    obtain ⟨n, hn⟩ := hstage t
    exact mem_iUnion.mpr ⟨n, t, ⟨hy, hn⟩, rfl⟩
  have hsub := hp.subsingleton_setOf_inter_nonempty hF hd hC.isCompact hcov
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov hx)
  refine ⟨n, fun t ht ↦ ?_⟩
  obtain ⟨m, hm⟩ := hstage t
  obtain rfl : m = n := hsub ⟨e t, ht, t, ⟨ht, hm⟩, rfl⟩ ⟨x, hx, hn⟩
  exact disjointed_subset W m hm

/-- The parameters of a continuum are bounded if they contain no half-line. -/
private theorem exists_Icc [CompactSpace X] [T2Space X] (he : Continuous e)
    (hi : Function.Bijective e) {C : Set X} (hC : IsClosed C) (hp : IsPreconnected C)
    (h1 : ∀ a, ¬ Ici a ⊆ e ⁻¹' C) (h2 : ∀ a, ¬ Iic a ⊆ e ⁻¹' C) :
    ∃ N, C ⊆ e '' Icc (-N) N := by
  obtain ⟨u, hu, hun, hus⟩ := exists_seq fun a ↦ not_subset.mp (h1 a)
  obtain ⟨v, hv, hvn, hvs⟩ := exists_seq (S := Neg.neg ⁻¹' (e ⁻¹' C)) fun a ↦ by
    obtain ⟨b, hb, hbC⟩ := not_subset.mp (h2 (-a))
    exact ⟨-b, by linarith [mem_Iic.mp hb], by simpa using hbC⟩
  have hcl {T : Set ℝ} (hT : IsClosed T) {a b : ℝ} (h : T ⊆ Icc a b) : IsClosed (e '' T) :=
    ((isCompact_Icc.of_isClosed_subset hT h).image he).isClosed
  have hE : IsClosed (e ⁻¹' C) := hC.preimage he
  let W (n : ℕ) := Ioo (-v n) (u n)
  have hWI (n : ℕ) : e ⁻¹' C ∩ W n = e ⁻¹' C ∩ Icc (-v n) (u n) := by
    ext t
    refine and_congr_right fun ht ↦ ⟨fun h ↦ ⟨h.1.le, h.2.le⟩, fun h ↦ ⟨?_, ?_⟩⟩
    · exact lt_of_le_of_ne h.1 fun h ↦ hvs n (by rw [mem_preimage, h]; exact ht)
    · exact lt_of_le_of_ne h.2 fun h ↦ hus n (h ▸ ht)
  obtain ⟨n, hn⟩ := exists_stage hi hC hp (W := W)
    (fun m n h ↦ Ioo_subset_Ioo (neg_le_neg (hv h)) (hu h))
    (eq_univ_of_forall fun t ↦ by
      obtain ⟨n, hn⟩ := exists_nat_gt |t|
      obtain ⟨h1, h2⟩ := abs_lt.mp hn
      exact mem_iUnion.mpr ⟨n, by linarith [hvn n], by linarith [hun n]⟩)
    (by
      rw [hWI]
      exact hcl (hE.inter isClosed_Icc) inter_subset_right)
    (fun n ↦ by
      rw [← inter_sdiff_assoc, hWI]
      exact hcl ((hE.inter isClosed_Icc).sdiff isOpen_Ioo) (sdiff_subset.trans inter_subset_right))
  refine ⟨max (v n) (u n), fun x hx ↦ ?_⟩
  obtain ⟨t, rfl⟩ := hi.2 x
  obtain ⟨h3, h4⟩ := hn hx
  exact ⟨t, ⟨by linarith [le_max_left (v n) (u n)], h4.le.trans (le_max_right _ _)⟩, rfl⟩

/-- The left end is a bounded part of the image, it is contained in the right end, and the
parameters of the right end are bounded above. -/
@[expose] def Nested (e : ℝ → X) : Prop :=
  (∃ N, ends e atBot ⊆ e '' Icc (-N) N) ∧ ends e atBot ⊆ ends e atTop ∧
    ∃ d, ends e atTop ⊆ e '' Iic d

private theorem nested [CompactSpace X] [T2Space X] (he : Continuous e)
    (hi : Function.Bijective e) {b : ℝ} (hb : Iic b ⊆ e ⁻¹' ends e atTop) : Nested e := by
  have hAΩ : ends e atBot ⊆ ends e atTop := fun x hx ↦
    closure_minimal (image_subset_iff.mpr hb) (isClosed_ends _) (mem_ends_atBot.mp hx b)
  have hneg : Function.Bijective fun t ↦ e (-t) := hi.comp (Equiv.neg ℝ).bijective
  obtain ⟨N, hN⟩ := exists_Icc he hi (isClosed_ends atBot) (isPreconnected_ends_atBot he)
    (fun a h ↦ not_Ici_subset he hi a (h.trans (preimage_mono hAΩ))) fun a h ↦ by
      refine not_Ici_subset (e := fun t ↦ e (-t)) (he.comp continuous_neg) hneg (-a) fun t ht ↦ ?_
      rw [ends_neg_atTop]
      exact h (by linarith [mem_Ici.mp ht] : -t ≤ a)
  refine ⟨⟨N, hN⟩, hAΩ, ?_⟩
  obtain ⟨u, hu, hun, hus⟩ := exists_seq (S := e ⁻¹' ends e atTop ∪ Iic N) fun a ↦ by
    obtain ⟨c, hc, hcE⟩ := not_subset.mp (not_Ici_subset he hi (max a (N + 1)))
    refine ⟨c, (le_max_left _ _).trans hc, fun h ↦ h.elim hcE fun h ↦ ?_⟩
    have := (le_max_right _ _).trans (mem_Ici.mp hc)
    linarith [mem_Iic.mp h]
  have hE : IsClosed (e ⁻¹' ends e atTop) := (isClosed_ends _).preimage he
  have hne (n : ℕ) {t : ℝ} (ht : t ∈ e ⁻¹' ends e atTop) : t ≠ u n := fun h ↦
    hus n (.inl (h ▸ ht))
  have h0 : IsClosed (e '' (e ⁻¹' ends e atTop ∩ Iio (u 0))) := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    have hxΩ : x ∈ ends e atTop := closure_minimal (by rintro _ ⟨t, ht, rfl⟩; exact ht.1)
      (isClosed_ends _) hx
    by_cases hxA : x ∈ ends e atBot
    · obtain ⟨t, ht, rfl⟩ := hN hxA
      refine ⟨t, ⟨hxΩ, ?_⟩, rfl⟩
      by_contra hlt
      exact hus 0 (.inr ((not_lt.mp hlt).trans ht.2))
    · rw [mem_ends_atBot] at hxA
      push Not at hxA
      obtain ⟨a, ha⟩ := hxA
      have hsub : e '' (e ⁻¹' ends e atTop ∩ Iio (u 0)) ⊆
          e '' (e ⁻¹' ends e atTop ∩ Icc a (u 0)) ∪ e '' Iic a := by
        rintro _ ⟨t, ⟨ht, htu⟩, rfl⟩
        rcases le_total t a with h | h
        · exact .inr ⟨t, h, rfl⟩
        · exact .inl ⟨t, ⟨ht, h, (mem_Iio.mp htu).le⟩, rfl⟩
      have hx' := closure_mono hsub hx
      rw [closure_union, ((isCompact_Icc.inter_left hE).image he).isClosed.closure_eq] at hx'
      obtain ⟨t, ⟨ht, h1, h2⟩, rfl⟩ := hx'.resolve_right ha
      exact ⟨t, ⟨ht, lt_of_le_of_ne h2 (hne 0 ht)⟩, rfl⟩
  have hs (n : ℕ) : IsClosed (e '' (e ⁻¹' ends e atTop ∩ (Iio (u (n + 1)) \ Iio (u n)))) := by
    have h : e ⁻¹' ends e atTop ∩ (Iio (u (n + 1)) \ Iio (u n)) =
        e ⁻¹' ends e atTop ∩ Icc (u n) (u (n + 1)) := by
      ext t
      refine and_congr_right fun ht ↦ ⟨fun h ↦ ⟨not_lt.mp h.2, (mem_Iio.mp h.1).le⟩, fun h ↦
        ⟨lt_of_le_of_ne h.2 (hne _ ht), not_lt.mpr h.1⟩⟩
    rw [h]
    exact ((isCompact_Icc.inter_left hE).image he).isClosed
  obtain ⟨n, hn⟩ := exists_stage hi (isClosed_ends atTop) (isPreconnected_ends_atTop he)
    (W := fun n ↦ Iio (u n)) (fun m n h ↦ Iio_subset_Iio (hu h))
    (eq_univ_of_forall fun t ↦ by
      obtain ⟨n, hn⟩ := exists_nat_gt t
      exact mem_iUnion.mpr ⟨n, hn.trans_le (hun n)⟩) h0 hs
  refine ⟨u n, fun x hx ↦ ?_⟩
  obtain ⟨t, rfl⟩ := hi.2 x
  exact ⟨t, (mem_Iio.mp (hn hx)).le, rfl⟩

/-- The ends of a one-to-one image of the line are both bounded parts of the image, or they are
nested in one of the two directions. -/
theorem bounded_or_nested [CompactSpace X] [T2Space X] (he : Continuous e)
    (hi : Function.Bijective e) :
    (∃ N, ends e atBot ∪ ends e atTop ⊆ e '' Icc (-N) N) ∨ Nested e ∨ Nested fun t ↦ e (-t) := by
  have hneg : Function.Bijective fun t ↦ e (-t) := hi.comp (Equiv.neg ℝ).bijective
  have hce : Continuous fun t ↦ e (-t) := he.comp continuous_neg
  by_cases h1 : ∃ b, Iic b ⊆ e ⁻¹' ends e atTop
  · obtain ⟨b, hb⟩ := h1
    exact .inr (.inl (nested he hi hb))
  by_cases h2 : ∃ b, Ici b ⊆ e ⁻¹' ends e atBot
  · obtain ⟨b, hb⟩ := h2
    refine .inr (.inr (nested hce hneg (b := -b) fun t ht ↦ ?_))
    rw [ends_neg_atTop]
    exact hb (by linarith [mem_Iic.mp ht] : b ≤ -t)
  push Not at h1 h2
  obtain ⟨N, hN⟩ := exists_Icc he hi (isClosed_ends atTop) (isPreconnected_ends_atTop he)
    (not_Ici_subset he hi) h1
  obtain ⟨N', hN'⟩ := exists_Icc he hi (isClosed_ends atBot) (isPreconnected_ends_atBot he) h2
    fun a h ↦ by
      refine not_Ici_subset hce hneg (-a) fun t ht ↦ ?_
      rw [ends_neg_atTop]
      exact h (by linarith [mem_Ici.mp ht] : -t ≤ a)
  refine .inl ⟨max N N', union_subset (hN'.trans (image_mono ?_)) (hN.trans (image_mono ?_))⟩
  · exact Icc_subset_Icc (neg_le_neg (le_max_right _ _)) (le_max_right _ _)
  · exact Icc_subset_Icc (neg_le_neg (le_max_left _ _)) (le_max_left _ _)

end TopologyByExample.LineEnds
