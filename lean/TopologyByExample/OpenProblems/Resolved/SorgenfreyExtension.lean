/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.UrysohnsLemma

/-!
# Extending real functions from subsets of the Sorgenfrey plane

For a bounded transform of the function to be extended, consider the set where its
extension reaches the boundary values. If countably many clopens missing the subspace
do not cover that set, there is an ordinary closed set on which every open patch
forces arbitrarily large values of the original function in boxes above it.

An alternating choice of such values yields a bounded function whose extension would
contradict the Baire category theorem in that closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.SorgenfreyExtension

open Set Filter Topology TopologicalSpace SorgenfreyLine

private abbrev P := ℝₗ × ℝₗ
private abbrev E := ℝ × ℝ
private abbrev Q := ℚ × ℚ

/-- Forget the lower-limit topology. -/
private def coord (x : P) : E := (toReal x.1, toReal x.2)

private def liftPoint (z : E) : P := (toReal.symm z.1, toReal.symm z.2)

private theorem coord_cont : Continuous coord :=
  (continuous_toReal.comp continuous_fst).prodMk (continuous_toReal.comp continuous_snd)

private def realPair (q : Q) : E := (q.1, q.2)

private def lower (t : E) : Set E := Iio t.1 ×ˢ Iio t.2

private theorem lower_open (t : E) : IsOpen (lower t) := isOpen_Iio.prod isOpen_Iio

private theorem lower_clopen (t : E) : IsClopen (coord ⁻¹' lower t) :=
  (isClopen_Iio (toReal.symm t.1)).prod (isClopen_Iio (toReal.symm t.2))

private theorem lower_mono {t u : E} (hu : u ≤ t) : lower u ⊆ lower t :=
  fun _ hx ↦ ⟨hx.1.trans_le hu.1, hx.2.trans_le hu.2⟩

private theorem lower_step {z t : E} (h : z ∈ lower t) :
    ∃ q : Q, z ∈ lower (realPair q) ∧ realPair q ≤ t := by
  obtain ⟨r, hzr, hrt⟩ := exists_rat_btwn h.1
  obtain ⟨s, hzs, hst⟩ := exists_rat_btwn h.2
  exact ⟨(r, s), ⟨hzr, hzs⟩, hrt.le, hst.le⟩

/-- Sorgenfrey neighbourhoods contain half-open boxes. -/
private theorem box_in {z : E} {U : Set P} (hU : U ∈ 𝓝 (liftPoint z)) :
    ∃ t : E, z ∈ lower t ∧ ∀ x, z ≤ coord x → coord x ∈ lower t → x ∈ U := by
  obtain ⟨U₁, h₁, U₂, h₂, hs⟩ := mem_nhds_prod_iff.mp hU
  obtain ⟨r, hr, hrU⟩ := (nhds_basis_Ico _).mem_iff.mp h₁
  obtain ⟨s, hs', hsU⟩ := (nhds_basis_Ico _).mem_iff.mp h₂
  refine ⟨(toReal r, toReal s), ⟨hr, hs'⟩, fun x hx hxt ↦ ?_⟩
  exact hs ⟨hrU ⟨hx.1, hxt.1⟩, hsU ⟨hx.2, hxt.2⟩⟩

/-- For a closed set of the Sorgenfrey plane, the lower corners whose entire
half-open box lies in it form an ordinarily closed set. -/
private theorem closed_corners (t : E) {D : Set P} (hd : IsClosed D) :
    IsClosed {z : E | ∀ x, z ≤ coord x → coord x ∈ lower t → x ∈ D} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  change ¬ ∀ x, z ≤ coord x → coord x ∈ lower t → x ∈ D at hz
  push Not at hz
  obtain ⟨x, hx, hxt, hxd⟩ := hz
  obtain ⟨u, hxu, hu⟩ := box_in (z := coord x) (hd.isOpen_compl.mem_nhds hxd)
  obtain ⟨r, hr, hru⟩ := exists_between (lt_min hxt.1 hxu.1)
  obtain ⟨s, hs, hsu⟩ := exists_between (lt_min hxt.2 hxu.2)
  have hzy : z ∈ lower (r, s) := ⟨hx.1.trans_lt hr, hx.2.trans_lt hs⟩
  refine mem_of_superset ((lower_open _).mem_nhds hzy) fun w hw hw' ↦ ?_
  exact hu (liftPoint (r, s)) ⟨hr.le, hs.le⟩
    ⟨hru.trans_le (min_le_right _ _), hsu.trans_le (min_le_right _ _)⟩
    (hw' _ ⟨hw.1.le, hw.2.le⟩
      ⟨hru.trans_le (min_le_left _ _), hsu.trans_le (min_le_left _ _)⟩)

/-- The union of boxes above an ordinarily compact family of lower corners is clopen. -/
private theorem clopen_boxes {K : Set E} (hk : IsCompact K) (t : E) :
    IsClopen ({x : P | ∃ z ∈ K, z ≤ coord x} ∩ coord ⁻¹' lower t) := by
  refine IsClopen.inter ⟨?_, ?_⟩ (lower_clopen t)
  · have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have hc : IsClosed {p : P × K | p.2.val ≤ coord p.1} :=
      isClosed_le (continuous_subtypeVal.comp continuous_snd) (coord_cont.comp continuous_fst)
    convert isClosedMap_fst_of_compactSpace _ hc using 1
    ext x
    simp
  · apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨z, hz, hx⟩
    have hu := (SorgenfreyLine.isOpen_Ici x.1).prod (SorgenfreyLine.isOpen_Ici x.2)
    refine mem_of_superset (hu.mem_nhds ⟨le_rfl, le_rfl⟩) fun y hy ↦ ?_
    exact ⟨z, hz, hx.trans ⟨hy.1, hy.2⟩⟩

private structure Patch (C V : Set E) (t : E) : Prop where
  isOpen : IsOpen V
  meet : (V ∩ C).Nonempty
  below : V ⊆ lower t

/-- A closed two-set cover by neighbourhoods of the plane gives one colour above a
smaller patch of any ordinarily closed set. -/
private theorem refine_patch {C V : Set E} {t : E} (hC : IsClosed C) (hV : Patch C V t)
    (D : Bool → Set P) (hD : ∀ i, IsClosed (D i)) (hn : ∀ x, ∃ i, D i ∈ 𝓝 x) :
    ∃ (i : Bool) (W : Set E) (q : Q), Patch C W (realPair q) ∧ W ⊆ V ∧ realPair q ≤ t ∧
      ∀ z ∈ W ∩ C, ∀ x, z ≤ coord x → coord x ∈ lower (realPair q) → x ∈ D i := by
  let J := V ∩ C
  have hJ : IsLocallyClosed J := ⟨V, C, hV.isOpen, hC, rfl⟩
  have : LocallyCompactSpace J := hJ.locallyCompactSpace
  have : Nonempty J := hV.meet.to_subtype
  let I := {p : Bool × Q × Q // realPair p.2.2 ∈ lower (realPair p.2.1) ∧ realPair p.2.1 ≤ t}
  let F (p : I) : Set J := Subtype.val ⁻¹' (Iic (realPair p.val.2.2) ∩
    {z | ∀ x, z ≤ coord x → coord x ∈ lower (realPair p.val.2.1) → x ∈ D p.val.1})
  have hc (p : I) : IsClosed (F p) :=
    (isClosed_Iic.inter (closed_corners _ (hD _))).preimage continuous_subtypeVal
  have he : ⋃ p, F p = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨i, hi⟩ := hn (liftPoint z.val)
    obtain ⟨u, hzu, hu⟩ := box_in hi
    have hzt := hV.below z.property.1
    obtain ⟨q, hzq, hq⟩ := lower_step
      (show z.val ∈ lower (u ⊓ t) from ⟨lt_min hzu.1 hzt.1, lt_min hzu.2 hzt.2⟩)
    obtain ⟨r, hr, hrq⟩ := exists_rat_btwn hzq.1
    obtain ⟨s, hs, hsq⟩ := exists_rat_btwn hzq.2
    refine mem_iUnion.mpr ⟨⟨(i, q, (r, s)), ⟨hrq, hsq⟩, hq.trans inf_le_right⟩, ?_⟩
    exact ⟨⟨hr.le, hs.le⟩, fun x hx hxq ↦ hu x hx (lower_mono (hq.trans inf_le_left) hxq)⟩
  obtain ⟨p, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hc he
  obtain ⟨W, ho, hw⟩ := isOpen_induced_iff.mp (isOpen_interior (s := F p))
  have hm (y : J) (hy : y.val ∈ W) : y ∈ F p :=
    interior_subset (hw ▸ (show y ∈ Subtype.val ⁻¹' W from hy))
  have hzw : z.val ∈ W := show z ∈ Subtype.val ⁻¹' W from hw.symm ▸ hz
  let q := p.val.2.1
  have hzq : z.val ∈ lower (realPair q) :=
    ⟨(hm z hzw).1.1.trans_lt p.property.1.1, (hm z hzw).1.2.trans_lt p.property.1.2⟩
  refine ⟨p.val.1, V ∩ W ∩ lower (realPair q), q, ?_, fun _ hy ↦ hy.1.1, p.property.2, ?_⟩
  · exact ⟨(hV.isOpen.inter ho).inter (lower_open _),
      ⟨z.val, ⟨⟨z.property.1, hzw⟩, hzq⟩, z.property.2⟩, inter_subset_right⟩
  · rintro y ⟨⟨⟨hy, hyw⟩, _⟩, hyc⟩
    exact (hm ⟨y, hy, hyc⟩ hyw).2

private theorem oscillation {C V : Set E} {t : E} (hC : IsClosed C) (hV : Patch C V t)
    (h : C(P, ℝ)) {r s : ℝ} (hrs : r < s) :
    ∃ (W : Set E) (q : Q), Patch C W (realPair q) ∧ W ⊆ V ∧ realPair q ≤ t ∧
      ((∀ z ∈ W ∩ C, ∀ x, z ≤ coord x → coord x ∈ lower (realPair q) → h x ≤ s) ∨
       (∀ z ∈ W ∩ C, ∀ x, z ≤ coord x → coord x ∈ lower (realPair q) → r ≤ h x)) := by
  let D (i : Bool) := if i then h ⁻¹' Ici r else h ⁻¹' Iic s
  have hd : ∀ i, IsClosed (D i)
    | false => isClosed_Iic.preimage h.continuous
    | true => isClosed_Ici.preimage h.continuous
  have hn : ∀ x, ∃ i, D i ∈ 𝓝 x := by
    intro x
    rcases lt_or_ge (h x) s with hl | hg
    · exact ⟨false, h.continuous.continuousAt (Iic_mem_nhds hl)⟩
    · exact ⟨true, h.continuous.continuousAt (Ici_mem_nhds (hrs.trans_le hg))⟩
  obtain ⟨i, W, q, hW, hwv, hqt, he⟩ := refine_patch hC hV D hd hn
  refine ⟨W, q, hW, hwv, hqt, ?_⟩
  cases i
  · exact .inl he
  · exact .inr he

/-- The zero set over an ordinary neighbourhood is covered by countably many clopens avoiding the
original subspace. -/
private def good (A : Set P) (H : C(P, ℝ)) (U : Set E) : Prop :=
  ∃ W : ℕ → Set P, (∀ n, IsClopen (W n) ∧ Disjoint (W n) A) ∧
    ∀ x, H x = 0 → coord x ∈ U → ∃ n, x ∈ W n

private def bad (A : Set P) (H : C(P, ℝ)) : Set P :=
  {x | H x = 0 ∧ ∀ U : Set E, IsOpen U → coord x ∈ U → ¬ good A H U}

private def carrier (A : Set P) (H : C(P, ℝ)) : Set E := closure (coord '' bad A H)

variable {A : Set P} {H : C(P, ℝ)} {V : Set E} {t : E}

private theorem meets_bad (hV : Patch (carrier A H) V t) :
    ∃ y ∈ bad A H, coord y ∈ V := by
  obtain ⟨z, hz, hc⟩ := hV.meet
  obtain ⟨_, hv, y, hy, rfl⟩ := mem_closure_iff.mp hc V hV.isOpen hz
  exact ⟨y, hy, hv⟩

/-- The countable ordinary basis puts the locally covered part into one countable family. -/
private theorem good_part (A : Set P) (H : C(P, ℝ)) :
    ∃ W : ℕ → Set P, (∀ n, IsClopen (W n) ∧ Disjoint (W n) A) ∧
      ∀ x, H x = 0 → x ∉ bad A H → ∃ n, x ∈ W n := by
  classical
  let B := ↥(countableBasis E)
  have ex : ∀ b : B, ∃ W : ℕ → Set P, (∀ n, IsClopen (W n) ∧ Disjoint (W n) A) ∧
      (good A H b.val → ∀ x, H x = 0 → coord x ∈ b.val → ∃ n, x ∈ W n) := by
    intro b
    by_cases hb : good A H b.val
    · obtain ⟨W, hw, hc⟩ := hb
      exact ⟨W, hw, fun _ ↦ hc⟩
    · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isClopen_empty, by simp⟩, fun h ↦ (hb h).elim⟩
  choose W hw hc using ex
  obtain ⟨b₀, hb₀, _⟩ := (isBasis_countableBasis E).exists_subset_of_mem_open
    (mem_univ (0 : E)) isOpen_univ
  have : Nonempty B := ⟨⟨b₀, hb₀⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (B × ℕ)
  refine ⟨fun n ↦ W (e n).1 (e n).2, fun n ↦ hw _ _, fun x hx hnb ↦ ?_⟩
  by_contra hn
  apply hnb
  refine ⟨hx, fun U ho hu hgood ↦ ?_⟩
  obtain ⟨b, hb, hxb, hbu⟩ := (isBasis_countableBasis E).exists_subset_of_mem_open hu ho
  obtain ⟨V, hv, hV⟩ := hgood
  have hgb : good A H b := ⟨V, hv, fun y hy hyb ↦ hV y hy (hbu hyb)⟩
  obtain ⟨k, hk⟩ := hc ⟨b, hb⟩ hgb x hx hxb
  obtain ⟨n, hn'⟩ := he (⟨b, hb⟩, k)
  exact hn ⟨n, by simpa only [hn'] using hk⟩

/-- On every patch some box above the carrier meets the given subspace. -/
private theorem meets_subspace (hV : Patch (carrier A H) V t) :
    ∃ (a : A) (z : E), z ∈ V ∩ carrier A H ∧ z ≤ coord a.val ∧ coord a.val ∈ lower t := by
  obtain ⟨y, hy, hv⟩ := meets_bad hV
  obtain ⟨K, hk, hyk, hkv⟩ := exists_compact_subset hV.isOpen hv
  by_contra hn
  apply hy.2 (interior K) isOpen_interior hyk
  let L := K ∩ carrier A H
  have hl : IsCompact L := hk.inter_right isClosed_closure
  let U := {x : P | ∃ z ∈ L, z ≤ coord x} ∩ coord ⁻¹' lower t
  have hd : Disjoint U A := by
    apply disjoint_left.mpr
    rintro a ⟨⟨z, ⟨hzk, hzc⟩, hza⟩, hat⟩ ha
    exact hn ⟨⟨a, ha⟩, z, ⟨hkv hzk, hzc⟩, hza, hat⟩
  obtain ⟨W, hw, hcov⟩ := good_part A H
  refine ⟨fun n ↦ U ∪ W n, fun n ↦ ⟨(clopen_boxes hl t).union (hw n).1,
    disjoint_union_left.mpr ⟨hd, (hw n).2⟩⟩, fun x hx hxi ↦ ?_⟩
  by_cases hxb : x ∈ bad A H
  · have hxk := interior_subset hxi
    have hc : coord x ∈ carrier A H := subset_closure (mem_image_of_mem _ hxb)
    exact ⟨0, Or.inl ⟨⟨coord x, ⟨hxk, hc⟩, le_rfl⟩, hV.below (hkv hxk)⟩⟩
  · obtain ⟨n, hn⟩ := hcov x hx hxb
    exact ⟨n, Or.inr hn⟩

/-- Every patch forces values of arbitrarily large magnitude. -/
private theorem force_large {f : C(A, ℝ)}
    (hH : ∀ a : A, H a = 1 / (1 + |f a|)) (hV : Patch (carrier A H) V t)
    (N : ℝ) : ∃ a : A, (∃ z ∈ V ∩ carrier A H, z ≤ coord a.val ∧ coord a.val ∈ lower t) ∧
      N < |f a| := by
  let s := 1 / (2 + |N|)
  have hs : 0 < s := by unfold s; positivity
  obtain ⟨W, q, hW, hwv, hqt, hl | hh⟩ :=
    oscillation isClosed_closure hV H (half_lt_self hs)
  · obtain ⟨a, z, hz, hza, ha⟩ := meets_subspace hW
    have h := hl z hz a.val hza ha
    rw [hH] at h
    refine ⟨a, ⟨z, ⟨hwv hz.1, hz.2⟩, hza, lower_mono hqt ha⟩, ?_⟩
    by_contra! hN
    exact h.not_gt (one_div_lt_one_div_of_lt (by positivity) (by linarith [le_abs_self N]))
  · obtain ⟨y, hy, hyw⟩ := meets_bad hW
    have h := hh (coord y) ⟨hyw, subset_closure (mem_image_of_mem _ hy)⟩ y le_rfl (hW.below hyw)
    exact ((half_pos hs).not_ge (hy.1 ▸ h)).elim

/-- An unbounded function on each of countably many sets admits a bounded continuous
transform that takes both boundary values on each of the sets. -/
private theorem alternate {X I : Type} [TopologicalSpace X] [Countable I] [Nonempty I]
    (f : C(X, ℝ)) (D : I → Set X) (hd : ∀ i (N : ℝ), ∃ x ∈ D i, N < |f x|) :
    ∃ g : C(X, ℝ), (∀ x, g x ∈ Icc (0 : ℝ) 1) ∧
      ∀ i, (∃ x ∈ D i, g x = 0) ∧ (∃ x ∈ D i, g x = 1) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (I × Bool)
  choose pick hp hv using hd
  let a : ℕ → X := Nat.rec (pick (e 0).1 0) (fun n x ↦ pick (e (n + 1)).1 (|f x| + 1))
  let u (n : ℕ) := |f (a n)|
  have ha (n : ℕ) : a n ∈ D (e n).1 := by
    cases n with
    | zero => exact hp _ _
    | succ n => exact hp _ _
  have hs (n : ℕ) : u n + 1 < u (n + 1) := hv _ _
  have hm : StrictMono u := strictMono_nat_of_lt_succ fun n ↦ by linarith [hs n]
  have hd' (m n : ℕ) (hne : m ≠ n) : 1 ≤ dist (u m) (u n) := by
    rw [Real.dist_eq]
    rcases lt_or_gt_of_ne hne with hmn | hmn
    · have h := hm.monotone (Nat.succ_le_of_lt hmn)
      linarith [hs m, neg_le_abs (u m - u n)]
    · have h := hm.monotone (Nat.succ_le_of_lt hmn)
      linarith [hs n, le_abs_self (u m - u n)]
  let T (b : Bool) := u '' {n | (e n).2 = b}
  have hc (b : Bool) : IsClosed (T b) := by
    refine isClosed_of_spaced_out (V₀ := {p : ℝ × ℝ | dist p.1 p.2 < 1})
      (Metric.mem_uniformity_dist.mpr ⟨1, one_pos, fun _ _ h ↦ h⟩) ?_
    rintro _ ⟨i, _, rfl⟩ _ ⟨j, _, rfl⟩ hij
    exact (hd' i j (ne_of_apply_ne u hij)).not_gt
  have hdis : Disjoint (T false) (T true) := by
    apply disjoint_left.mpr
    rintro _ ⟨i, hi, rfl⟩ ⟨j, hj, hji⟩
    obtain rfl := hm.injective hji
    exact Bool.false_ne_true ((show (e j).2 = false from hi).symm.trans hj)
  obtain ⟨v, hv₀, hv₁, hvc⟩ := exists_continuous_zero_one_of_isClosed (hc false) (hc true) hdis
  refine ⟨⟨fun x ↦ v |f x|, v.continuous.comp f.continuous.abs⟩, fun x ↦ hvc _, fun i ↦ ?_⟩
  obtain ⟨m, hm⟩ := he (i, false)
  obtain ⟨n, hn⟩ := he (i, true)
  exact ⟨⟨a m, by simpa only [hm] using ha m, hv₀ (mem_image_of_mem u (congrArg Prod.snd hm))⟩,
    ⟨a n, by simpa only [hn] using ha n, hv₁ (mem_image_of_mem u (congrArg Prod.snd hn))⟩⟩

private theorem no_bad (hA : IsCStarEmbedded A) {f : C(A, ℝ)}
    (hH : ∀ a : A, H a = 1 / (1 + |f a|)) : ∀ y, y ∉ bad A H := by
  classical
  intro y hy
  let C := carrier A H
  have hyc : coord y ∈ C := subset_closure (mem_image_of_mem _ hy)
  obtain ⟨r, hr⟩ := exists_rat_gt (coord y).1
  obtain ⟨s, hs⟩ := exists_rat_gt (coord y).2
  let t := realPair (r, s)
  have hyt : coord y ∈ lower t := ⟨hr, hs⟩
  have hv : Patch C (lower t) t := ⟨lower_open _, ⟨_, hyt, hyc⟩, Subset.rfl⟩
  let I := {p : ↥(countableBasis E) × Q // Patch C p.1.val (realPair p.2)}
  have : Nonempty I := by
    obtain ⟨B, hb, hyb, hbt⟩ := (isBasis_countableBasis E).exists_subset_of_mem_open hyt
      (lower_open t)
    exact ⟨⟨(⟨B, hb⟩, (r, s)), isOpen_of_mem_countableBasis hb, ⟨_, hyb, hyc⟩, hbt⟩⟩
  let D (p : I) : Set A := {a | ∃ z ∈ p.val.1.val ∩ C,
    z ≤ coord a.val ∧ coord a.val ∈ lower (realPair p.val.2)}
  obtain ⟨g, hg, he⟩ := alternate f D fun p ↦ force_large hH p.property
  obtain ⟨G, hG⟩ := hA g ⟨1, fun x ↦ (abs_of_nonneg (hg x).1).le.trans (hg x).2⟩
  obtain ⟨W, q, hw, _, _, halt⟩ := oscillation isClosed_closure hv G
    (show (1 : ℝ) / 3 < 2 / 3 by norm_num)
  obtain ⟨z, hzw, hzc⟩ := hw.meet
  obtain ⟨B, hb, hzb, hbw⟩ := (isBasis_countableBasis E).exists_subset_of_mem_open hzw hw.isOpen
  let p : I := ⟨(⟨B, hb⟩, q), isOpen_of_mem_countableBasis hb, ⟨_, hzb, hzc⟩, hbw.trans hw.below⟩
  rcases halt with hl | hh
  · obtain ⟨a, ⟨u, ⟨hub, huc⟩, hua, haq⟩, he'⟩ := (he p).2
    have h := hl u ⟨hbw hub, huc⟩ a.val hua haq
    rw [hG, he'] at h
    norm_num at h
  · obtain ⟨a, ⟨u, ⟨hub, huc⟩, hua, haq⟩, he'⟩ := (he p).1
    have h := hh u ⟨hbw hub, huc⟩ a.val hua haq
    rw [hG, he'] at h
    norm_num at h

/-- The distance from the empty membership pattern adds a continuous positive
correction at every zero of the denominator and vanishes on the subspace. -/
private theorem correction (hA : IsCStarEmbedded A) {f : C(A, ℝ)}
    (hH : ∀ a : A, H a = 1 / (1 + |f a|)) :
    ∃ d : C(P, ℝ), (∀ a : A, d a = 0) ∧ (∀ x, 0 ≤ d x) ∧ ∀ x, H x = 0 → d x ≠ 0 := by
  classical
  obtain ⟨W, hw, hc⟩ := good_part A H
  let φ (x : P) (n : ℕ) := (W n).boolIndicator x
  have hp : Continuous φ := continuous_pi fun n ↦
    (continuous_boolIndicator_iff_isClopen _).mpr (hw n).1
  let _ := metrizableSpaceMetric (ℕ → Bool)
  refine ⟨⟨fun x ↦ dist (φ x) (fun _ ↦ false), hp.dist continuous_const⟩,
    fun a ↦ dist_eq_zero.mpr ?_, fun _ ↦ dist_nonneg, fun x hx hzero ↦ ?_⟩
  · funext n
    apply Bool.eq_false_iff.mpr
    exact fun he ↦ disjoint_left.mp (hw n).2 (((W n).mem_iff_boolIndicator _).mpr he) a.property
  · obtain ⟨n, hn⟩ := hc x hx (no_bad hA hH x)
    have he : φ x = fun _ ↦ false := dist_eq_zero.mp hzero
    exact (by decide : (true : Bool) ≠ false)
      ((((W n).mem_iff_boolIndicator x).mp hn).symm.trans (congrFun he n))

/-- Every C*-embedded subset of the Sorgenfrey plane is C-embedded (TBE-OP-1378). -/
public theorem op1378 : GeneralAndOrdered.OhtaYamazakiSorgenfreySquareCStarImpliesC := by
  intro A hA f
  let B : C(A, ℝ) := ⟨fun a ↦ f a / (1 + |f a|),
    f.continuous.div (continuous_const.add f.continuous.abs) (fun _ ↦ by positivity)⟩
  have hb (a : A) : |B a| ≤ 1 := by
    change |f a / (1 + |f a|)| ≤ 1
    rw [abs_div, abs_of_pos (show 0 < 1 + |f a| by positivity)]
    exact (div_le_one (by positivity)).mpr (by linarith)
  obtain ⟨F, hF⟩ := hA B ⟨1, hb⟩
  let H : C(P, ℝ) := ⟨fun x ↦ abs (1 - |F x|), (continuous_const.sub F.continuous.abs).abs⟩
  have hH (a : A) : H a = 1 / (1 + |f a|) := by
    change abs (1 - |F a|) = _
    rw [hF, abs_of_nonneg (sub_nonneg.mpr (hb a))]
    change 1 - |f a / (1 + |f a|)| = _
    rw [abs_div, abs_of_pos (show 0 < 1 + |f a| by positivity)]
    field_simp
    ring
  obtain ⟨d, hd, hd₀, hdz⟩ := correction hA hH
  have hn (x : P) : H x + d x ≠ 0 := by
    have hh : 0 ≤ H x := abs_nonneg _
    intro hx
    exact hdz x (by linarith [hd₀ x]) (by linarith [hd₀ x])
  refine ⟨⟨fun x ↦ F x / (H x + d x), F.continuous.div (H.continuous.add d.continuous) hn⟩,
    fun a ↦ ?_⟩
  change F a / (H a + d a) = f a
  rw [hF, hH, hd, add_zero]
  change f a / (1 + |f a|) / (1 / (1 + |f a|)) = f a
  field_simp

end TopologyByExample.OpenProblems.Resolved.SorgenfreyExtension
