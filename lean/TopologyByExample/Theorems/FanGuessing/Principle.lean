/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Space
public import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Compacta which capture sequences

Let `K` be a closed set of binary sequences of length `ω₁`. A countable ordinal `d` *captures* a set
`Y ⊆ K` if every point of `K` whose restriction to `d` is a limit point of the restrictions of the
members of `Y` is itself a limit point of `Y`. The *capturing principle* says that there is a
nonempty closed set `K`, none of whose points is determined in `K` by a restriction to a countable
ordinal, such that for every sequence `y` of length `ω₁` in `K` there are stationarily many `d`
which capture the initial segment of length `d` of `y`. A countable set which is captured by some
large `d` is captured by all larger ordinals.

Such a set `K` is a hereditarily separable, completely normal compact Hausdorff space without
nontrivial convergent sequences.

* A left separated sequence `y` of length `ω₁` contradicts the principle: at a suitable `d` the
  restriction of the point `y d` is a limit point of the restrictions of the earlier points.
* Let `d` capture countable dense subsets of two separated sets. If `d` is large then the
  restrictions of the two sets to `d` are separated in a metrizable space.
* If a sequence converges to `x`, then an ordinal `d` which captures the sequence gives a second
  limit point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (AgreeBelow countable_Iio exists_forall_lt exists_gt'
  exists_forall_not_agreeBelow)
open CompactHausdorff

/-- The points are the binary sequences of length `ω₁`. -/
abbrev Point : Type := OmegaOne → Bool

/-- The restriction of `p` to `d` is a limit point of the restrictions of the members of `Y`. -/
@[expose] def LimitBelow (Y : Set Point) (p : Point) (d : OmegaOne) : Prop :=
  ∀ t : Finset OmegaOne, (∀ b ∈ t, b < d) → ∃ q ∈ Y, (∀ b ∈ t, q b = p b) ∧ ¬ AgreeBelow q p d

/-- The point `p` is a limit point of `Y`. -/
@[expose] def IsLimit (Y : Set Point) (p : Point) : Prop :=
  ∀ t : Finset OmegaOne, ∃ q ∈ Y, (∀ b ∈ t, q b = p b) ∧ q ≠ p

/-- The ordinal `d` captures the set `Y`. -/
@[expose] def Captures (K : Set Point) (d : OmegaOne) (Y : Set Point) : Prop :=
  ∀ p ∈ K, LimitBelow Y p d → IsLimit Y p

/-- The closed set `K` captures all sequences of its points. -/
structure IsCapturing (K : Set Point) : Prop where
  /-- The set is closed. -/
  isClosed : IsClosed K
  /-- The set is not empty. -/
  nonempty : K.Nonempty
  /-- The initial segments of a sequence are captured at stationarily many ordinals. -/
  capture : ∀ y : OmegaOne → Point, (∀ ξ, y ξ ∈ K) → ∀ f : OmegaOne → OmegaOne,
    ∃ d, (Iio d).Nonempty ∧ (∀ ξ < d, f ξ < d) ∧ Captures K d (y '' Iio d)
  /-- No point is determined by a restriction to a countable ordinal. -/
  split : ∀ x ∈ K, ∀ d, ∃ p ∈ K, AgreeBelow p x d ∧ p ≠ x

/-- **The capturing principle.** -/
@[expose] def CapturingPrinciple : Prop := ∃ K : Set Point, IsCapturing K

private theorem mem_closure_iff_finset {I : Type} {Y : Set (I → Bool)} {p : I → Bool} :
    p ∈ closure Y ↔ ∀ t : Finset I, ∃ q ∈ Y, ∀ b ∈ t, q b = p b := by
  constructor
  · intro h t
    obtain ⟨q, hq, hY⟩ := mem_closure_iff.mp h (⋂ b ∈ t, {q | q b = p b})
      (isOpen_biInter_finset fun b _ ↦
        (isOpen_discrete {p b}).preimage (f := fun q : I → Bool ↦ q b) (continuous_apply b))
      (mem_iInter₂.mpr fun _ _ ↦ rfl)
    exact ⟨q, hY, fun b hb ↦ mem_iInter₂.mp hq b hb⟩
  · intro h
    refine mem_closure_iff.mpr fun U hU hp ↦ ?_
    obtain ⟨t, u, hu, hs⟩ := isOpen_pi_iff.mp hU p hp
    obtain ⟨q, hq, hqt⟩ := h t
    exact ⟨q, hs fun b hb ↦ hqt b hb ▸ (hu b hb).2, hq⟩

private theorem IsLimit.mem_closure {Y : Set Point} {p : Point} (h : IsLimit Y p) :
    p ∈ closure Y :=
  mem_closure_iff_finset.mpr fun t ↦ let ⟨q, hq, ht, _⟩ := h t; ⟨q, hq, ht⟩

/-- A point which is adherent below `d` is a limit point below `d` or agrees with a member. -/
private theorem limitBelow_or {Y : Set Point} {p : Point} {d : OmegaOne}
    (h : ∀ t : Finset OmegaOne, (∀ b ∈ t, b < d) → ∃ q ∈ Y, ∀ b ∈ t, q b = p b) :
    LimitBelow Y p d ∨ ∃ q ∈ Y, AgreeBelow q p d := by
  refine or_iff_not_imp_right.mpr fun hn t ht ↦ ?_
  obtain ⟨q, hq, hqt⟩ := h t ht
  exact ⟨q, hq, hqt, fun ha ↦ hn ⟨q, hq, ha⟩⟩

namespace IsCapturing

variable {K : Set Point} (hK : IsCapturing K)
include hK

/-- Every countable set is the range of a sequence which lists it in countably many steps. -/
private theorem exists_listing {C : Set Point} (hC : C.Countable) (hCK : C ⊆ K) :
    ∃ y : OmegaOne → Point, (∀ ξ, y ξ ∈ K) ∧ ∃ c, ∀ d, c < d →
      Captures K d (y '' Iio d) → Captures K d C := by
  classical
  obtain ⟨p₀, hp₀⟩ := hK.nonempty
  obtain ⟨c₀, -⟩ := exists_forall_lt countable_empty
  rcases C.eq_empty_or_nonempty with rfl | hne
  · refine ⟨fun _ ↦ p₀, fun _ ↦ hp₀, c₀, fun d _ _ p _ h ↦ ?_⟩
    obtain ⟨q, hq, -⟩ := h ∅ (by simp)
    exact hq.elim
  obtain ⟨u, rfl⟩ := hC.exists_eq_range hne
  have hinf : Infinite OmegaOne := not_finite_iff_infinite.mp fun h ↦ by
    obtain ⟨b, hb⟩ := exists_forall_lt (finite_univ (α := OmegaOne)).countable
    exact (hb b (mem_univ _)).false
  let e : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  obtain ⟨c, hc⟩ := exists_forall_lt (countable_range e)
  let y : OmegaOne → Point := Function.extend e u fun _ ↦ u 0
  have hy (n : ℕ) : y (e n) = u n := e.injective.extend_apply u _ n
  have hr (ξ : OmegaOne) : y ξ ∈ range u := by
    by_cases h : ∃ n, e n = ξ
    · obtain ⟨n, rfl⟩ := h
      exact ⟨n, (hy n).symm⟩
    · exact ⟨0, (Function.extend_apply' u (fun _ ↦ u 0) ξ h).symm⟩
  refine ⟨y, fun ξ ↦ hCK (hr ξ), c, fun d hd h ↦ ?_⟩
  have he : y '' Iio d = range u := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨ξ, -, rfl⟩
      exact hr ξ
    rintro _ ⟨n, rfl⟩
    exact ⟨e n, (hc _ ⟨n, rfl⟩).trans hd, hy n⟩
  rwa [he] at h

/-- A countable set is captured by all large ordinals. -/
private theorem exists_captures {C : Set Point} (hC : C.Countable) (hCK : C ⊆ K) :
    ∃ g, ∀ d, g < d → Captures K d C := by
  classical
  obtain ⟨y, hy, a, ha⟩ := hK.exists_listing hC hCK
  choose e he using fun p : Point × Point ↦ exists_forall_not_agreeBelow p.1 p.2
  obtain ⟨g, hg⟩ := exists_forall_lt ((hC.prod hC).image e)
  obtain ⟨d, ⟨ξ, hξ⟩, hd, h⟩ := hK.capture y hy fun _ ↦ max a g
  have hm := max_lt_iff.mp (hd ξ hξ)
  refine ⟨d, fun b hb p hp hl ↦ ha d hm.1 h p hp fun t ht ↦ ?_⟩
  by_cases hq : ∃ q ∈ C, AgreeBelow q p d ∧ ¬ AgreeBelow q p b
  · obtain ⟨q, hq, hqd, hqb⟩ := hq
    simp only [AgreeBelow, not_forall] at hqb
    obtain ⟨c, hc, hqc⟩ := hqb
    obtain ⟨z, hz, hzt, -⟩ := hl (insert c t) fun x hx ↦
      (Finset.mem_insert.mp hx).elim (· ▸ hc) fun hx ↦ (ht x hx).trans hb
    refine ⟨z, hz, fun x hx ↦ hzt x (Finset.mem_insert_of_mem hx), fun hzd ↦ ?_⟩
    have hne : z ≠ q := fun h ↦ hqc (h ▸ hzt c (Finset.mem_insert_self _ _))
    exact he (z, q) hne ((hzd.trans hqd.symm).mono
      ((hg _ ⟨(z, q), ⟨hz, hq⟩, rfl⟩).trans hm.2).le)
  · obtain ⟨z, hz, hzt, hzb⟩ := hl t fun x hx ↦ (ht x hx).trans hb
    exact ⟨z, hz, hzt, fun hzd ↦ hq ⟨z, hz, hzd, hzb⟩⟩

/-- **The set is hereditarily separable.** -/
theorem exists_countable_dense {Y : Set Point} (hY : Y ⊆ K) :
    ∃ D ⊆ Y, D.Countable ∧ Y ⊆ closure D := by
  classical
  by_contra! hcon
  have hG (D : Set Point) : ∃ y ∈ Y, D ⊆ Y → D.Countable → y ∉ closure D := by
    by_cases h : D ⊆ Y ∧ D.Countable
    · obtain ⟨y, hy, hn⟩ := not_subset.mp (hcon D h.1 h.2)
      exact ⟨y, hy, fun _ _ ↦ hn⟩
    · obtain ⟨y, hy, -⟩ := not_subset.mp (hcon ∅ (empty_subset _) countable_empty)
      exact ⟨y, hy, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  choose G hGY hG using hG
  -- a left separated sequence
  obtain ⟨y, hyd⟩ : ∃ y : OmegaOne → Point, ∀ ξ, y ξ = G (y '' Iio ξ) := by
    refine ⟨wellFounded_lt.fix fun ξ r ↦ G {z | ∃ η, ∃ h : η < ξ, r η h = z}, fun ξ ↦ ?_⟩
    rw [wellFounded_lt.fix_eq]
    congr 1
    ext z
    simp only [mem_ofPred_eq, exists_prop, mem_image, mem_Iio]
  have hyY (ξ) : y ξ ∈ Y := hyd ξ ▸ hGY _
  have hsep (ξ) : y ξ ∉ closure (y '' Iio ξ) := by
    rw [hyd ξ]
    exact hG _ (image_subset_iff.mpr fun η _ ↦ hyY η) ((countable_Iio ξ).image _)
  have hinj {ξ η : OmegaOne} (h : η ≠ ξ) : y η ≠ y ξ := by
    rcases lt_or_gt_of_ne h with h | h
    · exact fun he ↦ hsep ξ (subset_closure ⟨η, h, he⟩)
    · exact fun he ↦ hsep η (subset_closure ⟨ξ, h, he.symm⟩)
  -- witnesses for the basic open sets
  let U (t s : Finset OmegaOne) : Set OmegaOne := {ξ | ∀ b ∈ t, (y ξ b = true ↔ b ∈ s)}
  have hw (t s : Finset OmegaOne) : ∃ g, ((U t s).Nonempty → ∃ η ∈ U t s, η < g) ∧
      ((U t s).Nontrivial → ∃ η ∈ U t s, ∃ ζ ∈ U t s, η < g ∧ ζ < g ∧
        ¬ AgreeBelow (y η) (y ζ) g) := by
    by_cases h : (U t s).Nontrivial
    · obtain ⟨η, hη, ζ, hζ, hne⟩ := h
      obtain ⟨e, he⟩ := exists_forall_not_agreeBelow (y η) (y ζ)
      obtain ⟨g, hg⟩ := exists_forall_lt (((countable_singleton e).insert ζ).insert η)
      have h₁ := hg η (by simp)
      have h₂ := hg ζ (by simp)
      have h₃ := hg e (by simp)
      exact ⟨g, fun _ ↦ ⟨η, hη, h₁⟩, fun _ ↦ ⟨η, hη, ζ, hζ, h₁, h₂,
        fun ha ↦ he (hinj hne) (ha.mono h₃.le)⟩⟩
    · rcases (U t s).eq_empty_or_nonempty with h0 | ⟨η, hη⟩
      · obtain ⟨g, -⟩ := exists_forall_lt countable_empty
        exact ⟨g, fun h' ↦ (h'.ne_empty h0).elim, fun h' ↦ (h h').elim⟩
      · obtain ⟨g, hg⟩ := exists_gt' η
        exact ⟨g, fun _ ↦ ⟨η, hη, hg⟩, fun h' ↦ (h h').elim⟩
  choose g hg₁ hg₂ using hw
  have hf (ξ : OmegaOne) : ∃ β, ∀ t s : Finset OmegaOne, (∀ b ∈ t, b ≤ ξ) → s ⊆ t → g t s < β := by
    have hc : Countable (Iic ξ) := by
      obtain ⟨b, hb⟩ := exists_gt' ξ
      exact ((countable_Iio b).mono (Iic_subset_Iio.mpr hb)).to_subtype
    obtain ⟨β, hβ⟩ := exists_forall_lt (countable_range fun q : Finset (Iic ξ) × Finset (Iic ξ) ↦
      g (q.1.map (Function.Embedding.subtype _)) (q.2.map (Function.Embedding.subtype _)))
    have hr (t : Finset OmegaOne) (ht : ∀ b ∈ t, b ≤ ξ) :
        ∃ r : Finset (Iic ξ), r.map (Function.Embedding.subtype _) = t :=
      ⟨t.subtype _, Finset.subtype_map_of_mem ht⟩
    refine ⟨β, fun t s ht hs ↦ ?_⟩
    obtain ⟨r, rfl⟩ := hr t ht
    obtain ⟨r', rfl⟩ := hr s fun b hb ↦ ht b (hs hb)
    exact hβ _ ⟨(r, r'), rfl⟩
  choose f hf using hf
  obtain ⟨d, ⟨ξ₀, hξ₀⟩, hd, hcap⟩ := hK.capture y (fun ξ ↦ hY (hyY ξ)) f
  refine hsep d (hcap _ (hY (hyY d)) fun t ht ↦ ?_).mem_closure
  -- the greatest element of `t`
  let m := (insert ξ₀ t).max' (Finset.insert_nonempty _ _)
  have hm : m < d := (Finset.max'_lt_iff _ _).mpr fun b hb ↦
    (Finset.mem_insert.mp hb).elim (· ▸ hξ₀) (ht b)
  let s := t.filter fun b ↦ y d b = true
  have hgd : g t s < d := (hf m t s (fun b hb ↦ Finset.le_max' _ _
    (Finset.mem_insert_of_mem hb)) (Finset.filter_subset _ _)).trans (hd m hm)
  have hdU : d ∈ U t s := fun b hb ↦ by simp [s, hb]
  obtain ⟨η, hη, hηg⟩ := hg₁ t s ⟨d, hdU⟩
  obtain ⟨η, hη, ζ, hζ, hη', hζ', hne⟩ := hg₂ t s ⟨η, hη, d, hdU, (hηg.trans hgd).ne⟩
  have heq {η} (h : η ∈ U t s) (b) (hb : b ∈ t) : y η b = y d b :=
    Bool.eq_iff_iff.mpr ((h b hb).trans (hdU b hb).symm)
  by_cases h : AgreeBelow (y η) (y d) d
  · refine ⟨_, ⟨ζ, hζ'.trans hgd, rfl⟩, heq hζ, fun h' ↦ hne ?_⟩
    exact (h.trans h'.symm).mono hgd.le
  · exact ⟨_, ⟨η, hη'.trans hgd, rfl⟩, heq hη, h⟩

omit hK in
/-- A member of a countable dense set is recognised below a countable ordinal. -/
private theorem exists_bound_separated {D H : Set Point} (hD : D.Countable)
    (h : Disjoint D (closure H)) : ∃ g, ∀ d, g < d → ∀ q ∈ D, ∀ p ∈ H, ¬ AgreeBelow q p d := by
  have h₁ (q : Point) : ∃ t : Finset OmegaOne, q ∈ D → ∀ p ∈ H, ¬ ∀ b ∈ t, p b = q b := by
    by_cases hq : q ∈ D
    · have := mt mem_closure_iff_finset.mpr (h.notMem_of_mem_left hq)
      push Not at this
      obtain ⟨t, ht⟩ := this
      exact ⟨t, fun _ p hp h ↦ let ⟨b, hb, hne⟩ := ht p hp; hne (h b hb)⟩
    · exact ⟨∅, fun h ↦ (hq h).elim⟩
  choose t ht using h₁
  obtain ⟨g, hg⟩ := exists_forall_lt (hD.biUnion fun q _ ↦ (t q).countable_toSet)
  exact ⟨g, fun d hd q hq p hp ha ↦ ht q hq p hp fun b hb ↦
    (ha b ((hg b (mem_biUnion hq hb)).trans hd)).symm⟩

omit hK in
/-- A point of `H` is not adherent, below a large captured ordinal, to a separated set. -/
private theorem notMem_closure_image {H L D : Set Point} (hH : H ⊆ K) (hD : D ⊆ L)
    (hLD : L ⊆ closure D) (hs : Disjoint H (closure L)) {d : OmegaOne} (hc : Captures K d D)
    (hd : ∀ q ∈ D, ∀ p ∈ H, ¬ AgreeBelow q p d) {p : Point} (hp : p ∈ H) :
    (Iio d).domRestrict p ∉ closure ((Iio d).domRestrict '' L) := by
  classical
  intro h
  refine hs.notMem_of_mem_left hp (closure_mono hD ?_)
  refine (hc p (hH hp) ((limitBelow_or fun t ht ↦ ?_).resolve_right
    fun ⟨q, hq, ha⟩ ↦ hd q hq p hp ha)).mem_closure
  obtain ⟨_, ⟨q, hq, rfl⟩, h₁⟩ := mem_closure_iff_finset.mp h (t.subtype (· ∈ Iio d))
  obtain ⟨r, hr, h₂⟩ := mem_closure_iff_finset.mp (hLD hq) t
  exact ⟨r, hr, fun b hb ↦ (h₂ b hb).trans (h₁ ⟨b, ht b hb⟩ (Finset.mem_subtype.mpr hb))⟩

/-- **The set is completely normal.** -/
theorem completelyNormalSpace : CompletelyNormalSpace K := by
  refine ⟨fun H L hHL hLH ↦ ?_⟩
  have hv (H : Set K) : Subtype.val '' H ⊆ K := Subtype.coe_image_subset _ _
  have hdisj {H L : Set K} (h : Disjoint (closure H) L) :
      Disjoint (closure (Subtype.val '' H)) (Subtype.val '' L) := by
    refine disjoint_right.mpr ?_
    rintro _ ⟨q, hq, rfl⟩ h'
    exact h.notMem_of_mem_right hq (closure_subtype.mpr h')
  obtain ⟨D, hDH, hDc, hD⟩ := hK.exists_countable_dense (hv H)
  obtain ⟨E, hEL, hEc, hE⟩ := hK.exists_countable_dense (hv L)
  obtain ⟨g, hg⟩ := exists_bound_separated hDc ((hdisj hLH.symm).symm.mono_left hDH)
  obtain ⟨g', hg'⟩ := exists_bound_separated hEc ((hdisj hHL).symm.mono_left hEL)
  obtain ⟨a, ha⟩ := hK.exists_captures hDc (hDH.trans (hv H))
  obtain ⟨a', ha'⟩ := hK.exists_captures hEc (hEL.trans (hv L))
  obtain ⟨d, hd⟩ := exists_gt' (max (max a a') (max g g'))
  have h₁ := ha d (((le_max_left _ _).trans (le_max_left _ _)).trans_lt hd)
  have h₂ := ha' d (((le_max_right _ _).trans (le_max_left _ _)).trans_lt hd)
  replace hd := (le_max_right _ _).trans_lt hd
  let r : K → (Iio d → Bool) := fun p ↦ (Iio d).domRestrict p.val
  have hr : Continuous r :=
    continuous_pi fun b ↦ (continuous_apply b.val).comp continuous_subtypeVal
  have hi (H : Set K) : r '' H = (Iio d).domRestrict '' (Subtype.val '' H) := by
    rw [image_image]
  have : Countable (Iio d) := (countable_Iio d).to_subtype
  have hsep : SeparatedNhds (r '' H) (r '' L) := by
    let := TopologicalSpace.metrizableSpaceMetric (Iio d → Bool)
    refine separatedNhds_iff_disjoint.mpr (completely_normal ?_ ?_)
    · refine disjoint_right.mpr ?_
      rintro _ ⟨q, hq, rfl⟩
      rw [hi]
      exact notMem_closure_image (hv L) hDH hD (hdisj hHL).symm h₁
        (hg d ((le_max_left _ _).trans_lt hd)) ⟨q, hq, rfl⟩
    · refine disjoint_left.mpr ?_
      rintro _ ⟨q, hq, rfl⟩
      rw [hi]
      exact notMem_closure_image (hv H) hEL hE (hdisj hLH.symm).symm h₂
        (hg' d ((le_max_right _ _).trans_lt hd)) ⟨q, hq, rfl⟩
  exact separatedNhds_iff_disjoint.mp ((hsep.preimage hr).mono (subset_preimage_image _ _)
    (subset_preimage_image _ _))

theorem infinite : Infinite K := by
  refine not_finite_iff_infinite.mp fun hf ↦ ?_
  obtain ⟨x, hx⟩ := hK.nonempty
  choose e he using fun p : K ↦ exists_forall_not_agreeBelow p.val x
  obtain ⟨g, hg⟩ := exists_forall_lt (countable_range e)
  obtain ⟨p, hp, ha, hne⟩ := hK.split x hx g
  exact he ⟨p, hp⟩ hne (ha.mono (hg _ ⟨_, rfl⟩).le)

/-- **The set has no nontrivial convergent sequence.** -/
theorem not_hasNontrivialConvergentSequence : ¬ HasNontrivialConvergentSequence K := by
  classical
  rintro ⟨u, x, hu, hux⟩
  choose e he using fun n ↦ exists_forall_not_agreeBelow (u n).val x.val
  obtain ⟨g, hg⟩ := exists_forall_lt (countable_range e)
  let C : Set Point := range fun n ↦ (u n).val
  have hCK : C ⊆ K := by rintro _ ⟨n, rfl⟩; exact (u n).property
  have hlim (b : OmegaOne) : ∀ᶠ n in Filter.atTop, (u n).val b = x.val b := by
    have h := ((continuous_apply b).comp continuous_subtypeVal).continuousAt.tendsto.comp hux
    exact h.eventually (IsOpen.mem_nhds (isOpen_discrete {x.val b}) rfl)
  obtain ⟨a, hc⟩ := hK.exists_captures (countable_range _) hCK
  obtain ⟨d, hd⟩ := exists_gt' (max a g)
  replace hc := hc d ((le_max_left _ _).trans_lt hd)
  replace hd := (le_max_right _ _).trans_lt hd
  obtain ⟨p, hp, ha, hne⟩ := hK.split x.val x.property d
  have hinf : ∃ᶠ n in Filter.atTop, (u n).val ≠ x.val := by
    refine Filter.frequently_atTop.mpr fun N ↦ ?_
    by_cases h : (u N).val = x.val
    · exact ⟨N + 1, N.le_succ, fun h' ↦ by
        have := hu (Subtype.ext (h'.trans h.symm)); omega⟩
    · exact ⟨N, le_rfl, h⟩
  have hl : IsLimit C p := hc p hp fun t ht ↦ by
    obtain ⟨n, hn, hnt⟩ := (hinf.and_eventually
      ((Filter.eventually_all_finset t).mpr fun b _ ↦ hlim b)).exists
    exact ⟨_, ⟨n, rfl⟩, fun b hb ↦ (hnt b hb).trans (ha b (ht b hb)).symm, fun h ↦
      he n hn ((h.trans ha).mono ((hg _ ⟨n, rfl⟩).trans hd).le)⟩
  obtain ⟨b, hb⟩ := Function.ne_iff.mp hne
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hlim b)
  have h₁ (n : ℕ) : ∃ c, (u n).val ≠ p → (u n).val c ≠ p c := by
    by_cases h : (u n).val = p
    · exact ⟨b, fun h' ↦ (h' h).elim⟩
    · obtain ⟨c, hc⟩ := Function.ne_iff.mp h
      exact ⟨c, fun _ ↦ hc⟩
  choose c hc using h₁
  obtain ⟨_, ⟨n, rfl⟩, h, hnp⟩ := hl (insert b ((Finset.range N).image c))
  by_cases hn : n < N
  · exact hc n hnp (h _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _
      (Finset.mem_range.mpr hn))))
  · exact hb ((h b (Finset.mem_insert_self _ _)).symm.trans (hN n (not_lt.mp hn)))

end IsCapturing

/-- **The capturing principle gives a hereditarily separable, completely normal compact Hausdorff
space without nontrivial convergent sequences.** -/
theorem CapturingPrinciple.exists_compactum (h : CapturingPrinciple) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧
      HereditarilySeparableSpace X ∧ Infinite X ∧ ¬ HasNontrivialConvergentSequence X := by
  obtain ⟨K, hK⟩ := h
  refine ⟨K, inferInstance, isCompact_iff_compactSpace.mp hK.isClosed.isCompact, inferInstance,
    hK.completelyNormalSpace, ⟨fun Y ↦ ?_⟩, hK.infinite,
    hK.not_hasNontrivialConvergentSequence⟩
  obtain ⟨D, hDY, hDc, hD⟩ :=
    hK.exists_countable_dense (Y := Subtype.val '' Y) (Subtype.coe_image_subset _ _)
  have hi : Function.Injective fun q : Y ↦ q.val.val :=
    Subtype.val_injective.comp Subtype.val_injective
  refine ⟨⟨(fun q : Y ↦ q.val.val) ⁻¹' D, hDc.preimage hi, fun y ↦ ?_⟩⟩
  have hind : IsInducing fun q : Y ↦ q.val.val :=
    IsInducing.subtypeVal.comp IsInducing.subtypeVal
  rw [hind.closure_eq_preimage_closure_image, mem_preimage, image_preimage_eq_inter_range,
    inter_eq_left.mpr]
  · exact hD ⟨_, y.property, rfl⟩
  · intro q hq
    obtain ⟨z, hz, rfl⟩ := hDY hq
    exact ⟨⟨z, hz⟩, rfl⟩

end TopologyByExample.Capturing
