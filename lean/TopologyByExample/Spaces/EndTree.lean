/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SubsetRefinement
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Real.Cardinality

/-!
# Refining a dendrite along a closed set of ends

The branches of the infinite binary tree, with edges that are intervals, form a compact metrizable
space with a Cantor set of ends. We refine its topology along a closed set of ends. The new space
is path connected and locally path connected, and it has a countable set with totally disconnected
complement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology unitInterval
open scoped Cardinal

namespace TopologyByExample

namespace EndTree

/-- The Cantor set of sequences of digits. -/
abbrev Cantor : Type := ℕ → Bool

/-- The heights at which the branches split. -/
noncomputable def lev (n : ℕ) : ℝ := 1 - (1 / 2) ^ n

/-- The heights are nonnegative. -/
theorem lev_nonneg (n : ℕ) : 0 ≤ lev n :=
  sub_nonneg.2 (pow_le_one₀ (by norm_num) (by norm_num))

/-- The heights are less than one. -/
theorem lev_lt_one (n : ℕ) : lev n < 1 := sub_lt_self _ (by positivity)

/-- The heights increase. -/
theorem lev_strictMono : StrictMono lev := fun m n h ↦
  sub_lt_sub_left (pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) h) 1

/-- The heights approach one. -/
theorem exists_lt_lev {c : ℝ} (hc : c < 1) : ∃ n, c < lev n := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.2 hc) (by norm_num : (1 / 2 : ℝ) < 1)
  exact ⟨n, by unfold lev; linarith⟩

/-- The coordinates of the point with a given height on a given branch. -/
noncomputable def coord (z : Cantor × I) : ℝ × (ℕ → ℝ) :=
  (z.2, fun n ↦ if z.1 n then max 0 (z.2 - lev n) else 0)

/-- The coordinates are continuous. -/
theorem continuous_coord : Continuous coord := by
  refine (continuous_subtypeVal.comp continuous_snd).prodMk (continuous_pi fun n ↦ ?_)
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  have h0 : Continuous fun w : Cantor × I ↦ w.1 n := by fun_prop
  have h1 : ∀ᶠ w : Cantor × I in 𝓝 z, w.1 n = z.1 n :=
    h0.continuousAt.eventually ((isOpen_discrete {z.1 n}).mem_nhds rfl)
  have h2 : Continuous fun w : Cantor × I ↦ if z.1 n then max 0 ((w.2 : ℝ) - lev n) else 0 := by
    cases z.1 n <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;> fun_prop
  exact h2.continuousAt.congr (h1.mono fun w hw ↦ by simp only [hw])

/-- The dendrite of all branches of the binary tree. -/
abbrev Tree : Type := range coord

/-- The point with a given height on a given branch. -/
noncomputable def pt (x : Cantor) (t : I) : Tree := ⟨coord (x, t), mem_range_self _⟩

/-- The map to the dendrite is continuous. -/
theorem continuous_pt : Continuous fun z : Cantor × I ↦ pt z.1 z.2 :=
  continuous_coord.subtype_mk _

/-- Every point is on a branch. -/
theorem exists_pt (p : Tree) : ∃ x t, pt x t = p := by
  obtain ⟨_, ⟨x, t⟩, rfl⟩ := p
  exact ⟨x, t, rfl⟩

/-- Two branches have the same points up to the height at which they split. -/
theorem pt_eq_iff {x y : Cantor} {t s : I} :
    pt x t = pt y s ↔ t = s ∧ ∀ n, lev n < t → x n = y n := by
  constructor
  · intro h
    have h' : coord (x, t) = coord (y, s) := congrArg Subtype.val h
    have h1 : (t : ℝ) = s := congrArg Prod.fst h'
    refine ⟨Subtype.ext h1, fun n hn ↦ ?_⟩
    have h2 : (if x n then max 0 ((t : ℝ) - lev n) else 0) =
        if y n then max 0 ((s : ℝ) - lev n) else 0 := congrFun (congrArg Prod.snd h') n
    rw [← h1, max_eq_right (sub_pos.2 hn).le] at h2
    have h3 := (sub_pos.2 hn).ne'
    cases hx : x n <;> cases hy : y n <;> simp_all
  · rintro ⟨rfl, h⟩
    refine Subtype.ext (Prod.ext rfl (funext fun n ↦ ?_))
    change (if x n then max 0 ((t : ℝ) - lev n) else 0) =
      if y n then max 0 ((t : ℝ) - lev n) else 0
    rcases lt_or_ge (lev n) t with hn | hn
    · rw [h n hn]
    · rw [max_eq_left (sub_nonpos.2 hn), ite_self, ite_self]

/-- The dendrite is compact. -/
instance : CompactSpace Tree := isCompact_iff_compactSpace.1 (isCompact_range continuous_coord)

/-- The dendrite is not empty. -/
instance : Nonempty Tree := ⟨pt (fun _ ↦ false) 0⟩

/-- The dendrite has the quotient topology. -/
theorem isQuotientMap : IsQuotientMap fun z : Cantor × I ↦ pt z.1 z.2 :=
  continuous_pt.isClosedMap.isQuotientMap continuous_pt fun p ↦ by
    obtain ⟨x, t, h⟩ := exists_pt p
    exact ⟨(x, t), h⟩

/-- The height of a point. -/
def height (p : Tree) : ℝ := p.val.1

/-- The height is continuous. -/
theorem continuous_height : Continuous height := continuous_fst.comp continuous_subtypeVal

/-- The height of a point on a branch. -/
@[simp] theorem height_pt (x : Cantor) (t : I) : height (pt x t) = t := rfl

/-- The other coordinates have at most one possible value besides zero. -/
theorem coord_eq (p : Tree) (n : ℕ) : p.val.2 n = 0 ∨ p.val.2 n = max 0 (height p - lev n) := by
  obtain ⟨x, t, rfl⟩ := exists_pt p
  change (if x n then max 0 ((t : ℝ) - lev n) else 0) = 0 ∨
    (if x n then max 0 ((t : ℝ) - lev n) else 0) = max 0 ((t : ℝ) - lev n)
  cases x n <;> simp

/-- The points with heights between `a` and `b` on the branches with the same first digits as a
given branch. -/
def block (x : Cantor) (k : ℕ) (a b : ℝ) : Set Tree :=
  {p | ∃ z s, pt z s = p ∧ (∀ n < k, z n = x n) ∧ a < s ∧ (s : ℝ) < b}

/-- The set of all sequences with given first digits is open and closed. -/
theorem isClopen_digits (x : Cantor) (k : ℕ) : IsClopen {z : Cantor | ∀ n < k, z n = x n} := by
  have : {z : Cantor | ∀ n < k, z n = x n} = ⋂ n ∈ Iio k, (fun z ↦ z n) ⁻¹' {x n} := by
    ext z; simp
  rw [this]
  exact (finite_Iio k).isClopen_biInter fun n _ ↦
    (isClopen_discrete {x n}).preimage (continuous_apply n)

/-- Blocks are open if the given digits are decided above their lower end. -/
theorem isOpen_block {x : Cantor} {k : ℕ} {a b : ℝ} (ha : ∀ n < k, lev n ≤ a) :
    IsOpen (block x k a b) := by
  refine isQuotientMap.isOpen_preimage.1 ?_
  convert (isClopen_digits x k).isOpen.prod
    ((isOpen_Ioo (a := a) (b := b)).preimage continuous_subtypeVal) using 1
  ext ⟨z, s⟩
  constructor
  · rintro ⟨z', s', h, hz, h1, h2⟩
    obtain ⟨rfl, h⟩ := pt_eq_iff.1 h
    exact ⟨fun n hn ↦ (h n ((ha n hn).trans_lt h1)).symm.trans (hz n hn), h1, h2⟩
  · exact fun h ↦ ⟨z, s, rfl, h.1, h.2.1, h.2.2⟩

/-- Every neighbourhood contains a block whose branches meet. -/
theorem exists_block {x : Cantor} {t : I} {V : Set Tree} (hV : IsOpen V) (hx : pt x t ∈ V) :
    ∃ k a b, (∀ n < k, lev n ≤ a) ∧ a < lev k ∧ a < t ∧ (t : ℝ) < b ∧ block x k a b ⊆ V := by
  have hQ := hV.preimage continuous_pt
  by_cases ht : (t : ℝ) < 1
  · classical
    have hex : ∃ k, (t : ℝ) ≤ lev k := (exists_lt_lev ht).imp fun _ ↦ le_of_lt
    let k := Nat.find hex
    have hk : ∀ n < k, lev n < t := fun n hn ↦ not_le.1 (Nat.find_min hex hn)
    obtain ⟨u, v, -, hv, hu, htv, huv⟩ := generalized_tube_lemma
      (isClopen_digits x k).isClosed.isCompact (isCompact_singleton (x := t)) hQ (by
        rintro ⟨z, s⟩ ⟨hz, rfl : s = t⟩
        have : pt z s = pt x s := pt_eq_iff.2 ⟨rfl, fun n hn ↦ hz n (by
          by_contra hkn
          exact (hn.trans_le ((Nat.find_spec hex).trans
            (lev_strictMono.monotone (not_lt.1 hkn)))).false)⟩
        change pt z s ∈ V
        rwa [this])
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hv
    obtain ⟨a₀, b, hab, hO'⟩ := mem_nhds_iff_exists_Ioo_subset.1
      (hO.mem_nhds (htv (mem_singleton t)))
    have h1 : ∀ᶠ a in 𝓝[<] (t : ℝ), a₀ < a ∧ (∀ n < k, lev n < a) ∧ a < t :=
      ((eventually_gt_nhds hab.1).filter_mono nhdsWithin_le_nhds).and
        ((((finite_Iio k).eventually_all.2 fun n hn ↦ eventually_gt_nhds (hk n hn)).filter_mono
          nhdsWithin_le_nhds).and self_mem_nhdsWithin)
    obtain ⟨a, ha₀, ha, hat⟩ := h1.exists
    refine ⟨k, a, b, fun n hn ↦ (ha n hn).le, hat.trans_le (Nat.find_spec hex), hat, hab.2, ?_⟩
    rintro _ ⟨z, s, rfl, hz, h1, h2⟩
    exact huv (mk_mem_prod (hu hz) (hO' ⟨ha₀.trans h1, h2⟩))
  · have ht1 : (t : ℝ) = 1 := le_antisymm t.property.2 (not_lt.1 ht)
    obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (hQ.mem_nhds (show (x, t) ∈ _ from hx))
    obtain ⟨m, hm⟩ : ∃ m, ∀ z : Cantor, (∀ n < m, z n = x n) → z ∈ u := by
      rw [nhds_pi, Filter.mem_pi] at hu
      obtain ⟨J, hJ, w, hw, hJu⟩ := hu
      obtain ⟨m, hm⟩ := hJ.bddAbove
      refine ⟨m + 1, fun z hz ↦ hJu fun n hn ↦ ?_⟩
      rw [hz n (Nat.lt_succ_of_le (hm hn))]
      exact mem_of_mem_nhds (hw n)
    obtain ⟨O, hO, hOv⟩ := mem_nhds_induced _ _ _ |>.1 hv
    obtain ⟨a₀, b, hab, hO'⟩ := mem_nhds_iff_exists_Ioo_subset.1 hO
    obtain ⟨l, hl⟩ := exists_lt_lev (ht1 ▸ hab.1)
    let i := max m l
    refine ⟨i + 1, lev i, b, fun n hn ↦ lev_strictMono.monotone (Nat.lt_succ_iff.1 hn),
      lev_strictMono (Nat.lt_succ_self i), ht1 ▸ lev_lt_one i, hab.2, ?_⟩
    rintro _ ⟨z, s, rfl, hz, h1, h2⟩
    refine huv (mk_mem_prod (hm z fun n hn ↦ hz n ?_) (hOv (hO' ⟨?_, h2⟩)))
    · exact Nat.lt_succ_of_lt (hn.trans_le (le_max_left m l))
    · exact (hl.trans_le (lev_strictMono.monotone (le_max_right m l))).trans h1

/-- The end of a branch. -/
noncomputable def top (x : Cantor) : Tree := pt x 1

/-- The ends form a Cantor set. -/
theorem isClosedEmbedding_top : IsClosedEmbedding top := by
  refine (continuous_pt.comp (.prodMk_left 1)).isClosedEmbedding fun x y h ↦ ?_
  exact funext fun n ↦ (pt_eq_iff.1 h).2 n (lev_lt_one n)

/-- The assumptions on a set of ends along which the dendrite is refined. -/
theorem good {Y : Type*} [TopologicalSpace Y] {i : Y → Cantor} (hi : Continuous i)
    (hinj : Function.Injective i) (hc : IsClosed (range i)) : Refined.Good (top ∘ i) where
  continuous := isClosedEmbedding_top.continuous.comp hi
  injective := isClosedEmbedding_top.injective.comp hinj
  isClosed_range := by
    rw [range_comp]
    exact isClosedEmbedding_top.isClosedMap _ hc
  dense_compl p := by
    obtain ⟨x, t, rfl⟩ := exists_pt p
    have h1 : t ∈ closure {s : I | s ≠ 1} := (dense_compl_singleton (1 : I)) t
    refine closure_mono ?_ (image_closure_subset_closure_image (f := pt x)
      (continuous_pt.comp (.prodMk_right x)) ⟨t, h1, rfl⟩)
    rintro _ ⟨s, hs, rfl⟩ ⟨y, hy⟩
    exact hs (pt_eq_iff.1 hy).1.symm

section Refined

variable {Y : Type*} [TopologicalSpace Y] {i : Y → Cantor}

omit [TopologicalSpace Y] in
/-- Points below the ends do not belong to the range. -/
theorem notMem_range {x : Cantor} {t : I} (ht : t ≠ 1) : pt x t ∉ range (top ∘ i) := by
  rintro ⟨y, hy⟩
  exact ht (pt_eq_iff.1 hy).1.symm

variable (hi : Continuous i) (hinj : Function.Injective i) (hc : IsClosed (range i))
include hi hinj hc

/-- The branches are paths. -/
theorem continuous_ray (x : Cantor) :
    Continuous fun t : I ↦ Refined.mk (top ∘ i) (pt x t) := by
  refine continuous_iff_continuousAt.2 fun t ↦ ?_
  refine Refined.continuousAt_mk_comp (good hi hinj hc) (g := pt x)
    (continuous_pt.comp (.prodMk_right x)).continuousAt fun ht ↦ ?_
  have ht1 : t = 1 := by
    by_contra h
    exact notMem_range h ht
  subst ht1
  exact eventually_nhdsWithin_iff.2 (.of_forall fun s hs ↦ notMem_range hs)

/-- Points of a branch are joined by the part of the branch between them. -/
theorem joinedIn (x : Cantor) (s u : I) {S : Set (Refined (top ∘ i))}
    (hS : ∀ r : I, min s u ≤ r → r ≤ max s u → Refined.mk _ (pt x r) ∈ S) :
    JoinedIn S (Refined.mk _ (pt x s)) (Refined.mk _ (pt x u)) := by
  have h1 : IsPathConnected (uIcc (s : ℝ) u) := (convex_uIcc _ _).isPathConnected nonempty_uIcc
  have h2 := h1.image (f := fun r : ℝ ↦ Refined.mk (top ∘ i) (pt x (projIcc 0 1 zero_le_one r)))
    ((continuous_ray hi hinj hc x).comp continuous_projIcc)
  have h3 := h2.joinedIn _ ⟨s, left_mem_uIcc, rfl⟩ _ ⟨u, right_mem_uIcc, rfl⟩
  simp only [projIcc_val] at h3
  refine h3.mono ?_
  rintro _ ⟨r, hr, rfl⟩
  have hr' : r ∈ Icc (0 : ℝ) 1 := ⟨
    (le_min s.property.1 u.property.1).trans hr.1, hr.2.trans (max_le s.property.2 u.property.2)⟩
  simp only [projIcc_of_mem zero_le_one hr']
  obtain ⟨h1, h2⟩ := hr
  rcases le_total s u with h | h
  · rw [min_eq_left h, max_eq_right h] at hS
    rw [min_eq_left (show (s : ℝ) ≤ u from h)] at h1
    rw [max_eq_right (show (s : ℝ) ≤ u from h)] at h2
    exact hS ⟨r, hr'⟩ h1 h2
  · rw [min_eq_right h, max_eq_left h] at hS
    rw [min_eq_right (show (u : ℝ) ≤ s from h)] at h1
    rw [max_eq_left (show (u : ℝ) ≤ s from h)] at h2
    exact hS ⟨r, hr'⟩ h1 h2

/-- The refined space is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace (Refined (top ∘ i)) := by
  refine pathConnectedSpace_iff_univ.2 ⟨Refined.mk _ (pt (fun _ ↦ false) 0), mem_univ _, ?_⟩
  intro p _
  obtain ⟨x, t, h⟩ := exists_pt (Refined.val p)
  have h1 : pt x 0 = pt (fun _ ↦ false) 0 :=
    pt_eq_iff.2 ⟨rfl, fun n hn ↦ absurd hn (lev_nonneg n).not_gt⟩
  have h2 : p = Refined.mk _ (pt x t) := h.symm
  rw [← h1, h2]
  exact joinedIn hi hinj hc x 0 t fun _ _ _ ↦ mem_univ _

/-- The refined space is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (Refined (top ∘ i)) := by
  have hg := good hi hinj hc
  refine ⟨fun p ↦ ⟨fun N ↦ ⟨fun hN ↦ ?_, fun ⟨S, hS, hSN⟩ ↦ mem_of_superset hS.1 hSN⟩⟩⟩
  obtain ⟨U, hUN, hU, hpU⟩ := mem_nhds_iff.1 hN
  obtain ⟨V, hV, hpV, hVU⟩ := hU.1 p hpU
  obtain ⟨x, t, h⟩ := exists_pt (Refined.val p)
  obtain ⟨k, a, b, ha, hak, hat, htb, hB⟩ := exists_block hV (h ▸ hpV)
  obtain ⟨u, hau, hu⟩ := exists_between
    (lt_min (lt_min hak (hat.trans htb)) (hat.trans_le t.property.2))
  refine ⟨Refined.val ⁻¹' block x k a b ∩ U, ⟨?_, ?_⟩, fun z hz ↦ hUN hz.2⟩
  · exact ((((isOpen_block ha).preimage (Refined.continuous_val hg)).inter hU).mem_nhds
      ⟨⟨x, t, h, fun _ _ ↦ rfl, hat, htb⟩, hpU⟩)
  · have hu1 : max 0 u < 1 := max_lt one_pos (hu.trans_le (min_le_right _ _))
    let v : I := ⟨max 0 u, le_max_left 0 u, hu1.le⟩
    have hav : a < v := hau.trans_le (le_max_right 0 u)
    have hvb : (v : ℝ) < b := max_lt (t.property.1.trans_lt htb)
      (hu.trans_le ((min_le_left _ _).trans (min_le_right _ _)))
    have hvk : (v : ℝ) ≤ lev k := max_le (lev_nonneg k)
      (hu.le.trans ((min_le_left _ _).trans (min_le_left _ _)))
    have hU' {q : Tree} (hq : q ∈ block x k a b) (hq' : q ∉ range (top ∘ i)) :
        Refined.mk (top ∘ i) q ∈ U := hVU q (hB hq) hq'
    refine ⟨Refined.mk _ (pt x v), ?_, ?_⟩
    · exact ⟨⟨x, v, rfl, fun _ _ ↦ rfl, hav, hvb⟩, hU' ⟨x, v, rfl, fun _ _ ↦ rfl, hav, hvb⟩
        (notMem_range fun h' ↦ hu1.ne (congrArg Subtype.val h'))⟩
    · rintro q ⟨⟨z, s, hq, hz, h1, h2⟩, hqU⟩
      have hq' : q = Refined.mk _ (pt z s) := hq.symm
      have e : pt x v = pt z v := pt_eq_iff.2 ⟨rfl, fun n hn ↦
        (hz n (lev_strictMono.lt_iff_lt.1 (hn.trans_le hvk))).symm⟩
      rw [e, hq']
      refine (joinedIn hi hinj hc z s v fun r hr1 hr2 ↦ ?_).symm
      have hr : pt z r ∈ block x k a b := by
        refine ⟨z, r, rfl, hz, ?_, ?_⟩
        · rcases min_choice s v with h' | h' <;> rw [h'] at hr1
          · exact h1.trans_le hr1
          · exact hav.trans_le hr1
        · rcases max_choice s v with h' | h' <;> rw [h'] at hr2
          · exact lt_of_le_of_lt (show (r : ℝ) ≤ s from hr2) h2
          · exact lt_of_le_of_lt (show (r : ℝ) ≤ v from hr2) hvb
      refine ⟨hr, ?_⟩
      by_cases hr' : r = 1
      · have hs : s = 1 := by
          rcases max_choice s v with h' | h' <;> rw [h', hr'] at hr2
          · exact le_antisymm s.property.2 hr2
          · exact absurd (show (1 : ℝ) ≤ v from hr2) hu1.not_ge
        rw [hr', ← hs, ← hq']
        exact hqU
      · exact hU' hr (notMem_range hr')

/-- The points with rational heights below the ends form a countable set with totally disconnected
complement. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (Refined (top ∘ i)) := by
  have hg := good hi hinj hc
  refine ⟨⟨Refined.val ⁻¹' {p | height p < 1 ∧ ∃ q : ℚ, height p = q}, ?_, ?_⟩⟩
  · refine Countable.preimage_of_injOn (f := Refined.val) ?_ (Function.injective_id.injOn)
    refine (countable_range fun z : Finset ℕ × ℚ ↦
      pt (fun n ↦ decide (n ∈ z.1)) (projIcc 0 1 zero_le_one (z.2 : ℝ))).mono ?_
    rintro p ⟨hp, q, hq⟩
    obtain ⟨x, t, rfl⟩ := exists_pt p
    rw [height_pt] at hp hq
    obtain ⟨k, hk⟩ := exists_lt_lev hp
    refine ⟨((Finset.range k).filter fun n ↦ x n = true, q), pt_eq_iff.2 ⟨?_, fun n hn ↦ ?_⟩⟩
    · rw [← hq, projIcc_val]
    · rw [← hq, projIcc_val] at hn
      have : n < k := lev_strictMono.lt_iff_lt.1 (hn.trans hk)
      simp [this]
  · intro S hS hSc
    have hSc' := hSc.image _ (Refined.continuous_val hg).continuousOn
    have key (f : Tree → ℝ) (hf : Continuous f) {p q : Refined (top ∘ i)} (hp : p ∈ S)
        (hq : q ∈ S) : Icc (f p) (f q) ⊆ f '' (Refined.val '' S) :=
      (hSc'.image _ hf.continuousOn).Icc_subset ⟨_, ⟨p, hp, rfl⟩, rfl⟩ ⟨_, ⟨q, hq, rfl⟩, rfl⟩
    have h1 {p q : Refined (top ∘ i)} (hp : p ∈ S) (hq : q ∈ S) :
        ¬height (Refined.val p) < height (Refined.val q) := by
      intro hlt
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlt
      obtain ⟨_, ⟨w, hw, rfl⟩, hwr⟩ := key height continuous_height hp hq ⟨hr1.le, hr2.le⟩
      refine hS hw ⟨?_, r, hwr⟩
      rw [hwr]
      obtain ⟨y, s, hy⟩ := exists_pt (Refined.val q)
      rw [← hy] at hr2
      exact hr2.trans_le s.property.2
    have h2 {p q : Refined (top ∘ i)} (hp : p ∈ S) (hq : q ∈ S) (n : ℕ) :
        ¬(Refined.val p).val.2 n < (Refined.val q).val.2 n := by
      intro hlt
      have he : height (Refined.val p) = height (Refined.val q) :=
        le_antisymm (not_lt.1 (h1 hq hp)) (not_lt.1 (h1 hp hq))
      have hp0 : 0 ≤ (Refined.val p).val.2 n := by
        rcases coord_eq (Refined.val p) n with h' | h' <;> rw [h']
        exact le_max_left _ _
      have hq0 := (coord_eq (Refined.val q) n).resolve_left (hp0.trans_lt hlt).ne'
      have hp1 : (Refined.val p).val.2 n = 0 := (coord_eq (Refined.val p) n).resolve_right fun h' ↦
        hlt.ne (by rw [h', hq0, he])
      obtain ⟨m, hm1, hm2⟩ := exists_between hlt
      obtain ⟨_, ⟨w, hw, rfl⟩, hwm⟩ := key (fun p ↦ p.val.2 n)
        ((continuous_apply n).comp (continuous_snd.comp continuous_subtypeVal)) hp hq
        ⟨hm1.le, hm2.le⟩
      have hew : height (Refined.val w) = height (Refined.val q) :=
        le_antisymm (not_lt.1 (h1 hq hw)) (not_lt.1 (h1 hw hq))
      change (Refined.val w).val.2 n = m at hwm
      rcases coord_eq (Refined.val w) n with h' | h'
      · exact hm1.ne (by rw [← hwm, h', hp1])
      · exact hm2.ne (by rw [← hwm, h', hq0, hew])
    intro p hp q hq
    refine Subtype.ext (Prod.ext ?_ (funext fun n ↦ ?_))
    · exact le_antisymm (not_lt.1 (h1 hq hp)) (not_lt.1 (h1 hp hq))
    · exact le_antisymm (not_lt.1 (h2 hq hp n)) (not_lt.1 (h2 hp hq n))

omit hi hinj hc [TopologicalSpace Y] in
/-- The refined space has continuum many points. -/
theorem mk_refined : #(Refined (top ∘ i)) = 𝔠 := by
  have hC : #Cantor = 𝔠 := by simp
  have hI : #I = 𝔠 := Cardinal.mk_Icc_real one_pos
  refine le_antisymm ?_ ?_
  · refine (Cardinal.mk_le_of_surjective (f := fun z : Cantor × I ↦
      Refined.mk (top ∘ i) (pt z.1 z.2)) isQuotientMap.surjective).trans ?_
    rw [Cardinal.mk_prod, hC, hI, Cardinal.lift_continuum,
      Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  · rw [← hC]
    exact Cardinal.mk_le_of_injective (f := fun x ↦ Refined.mk (top ∘ i) (top x))
      isClosedEmbedding_top.injective

end Refined

end EndTree

end TopologyByExample
