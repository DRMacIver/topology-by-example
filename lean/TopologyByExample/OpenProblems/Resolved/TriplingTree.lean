/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Instances.ZMod
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# The infinite ternary tree with its ends

A point of the tree is given by an infinite word `ω` in three letters and a height `t ∈ [0, 1]`.
The letter `ω k` decides which branch is taken at height `1 - 2⁻ᵏ`, so two words give the same
point at height `t` if they agree in all letters `k` with `1 - 2⁻ᵏ < t`. The tree is realised as a
compact subset of a product of lines. Every point has a base of open connected neighbourhoods
which are described in terms of words and heights.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TriplingTree

/-- Infinite words in three letters. -/
public abbrev Word : Type := ℕ → ZMod 3

/-- The height at which the letter `k` is used. -/
@[expose] public noncomputable def lev (k : ℕ) : ℝ := 1 - (1 / 2) ^ k

public theorem lev_zero : lev 0 = 0 := by simp [lev]

public theorem lev_nonneg (k : ℕ) : 0 ≤ lev k :=
  sub_nonneg.2 (pow_le_one₀ (by norm_num) (by norm_num))

public theorem lev_lt_one (k : ℕ) : lev k < 1 := sub_lt_self _ (by positivity)

private theorem lev_mono : Monotone lev := fun _ _ h ↦
  sub_le_sub_left (pow_le_pow_of_le_one (by norm_num) (by norm_num) h) _

private theorem exists_lt_lev {s : ℝ} (hs : s < 1) : ∃ k, s < lev k := by
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (sub_pos.2 hs) (show (1 / 2 : ℝ) < 1 by norm_num)
  exact ⟨k, by unfold lev; linarith⟩

private theorem finite_lev {s : ℝ} (hs : s < 1) : {k | lev k ≤ s}.Finite := by
  obtain ⟨n, hn⟩ := exists_lt_lev hs
  exact (finite_Iio n).subset fun k hk ↦ lt_of_not_ge fun h ↦
    (hn.trans_le (lev_mono h)).not_ge hk

/-- The coordinates of a point of the tree. -/
@[expose] public noncomputable def coords (p : Word × I) : ℝ × (ℕ → ZMod 3 → ℝ) :=
  (p.2, fun k i ↦ if p.1 k = i then max 0 ((p.2 : ℝ) - lev k) else 0)

private theorem continuous_coords : Continuous coords := by
  refine (by fun_prop : Continuous fun p : Word × I ↦ (p.2 : ℝ)).prodMk
    (continuous_pi fun k ↦ continuous_pi fun i ↦ ?_)
  have h1 : IsClopen {p : Word × I | p.1 k = i} :=
    (isClopen_discrete {i}).preimage ((continuous_apply k).comp continuous_fst)
  exact Continuous.if (fun p hp ↦ by simp [h1.frontier_eq] at hp) (by fun_prop) continuous_const

private theorem coords_eq {p q : Word × I} : coords p = coords q ↔
    p.2 = q.2 ∧ ∀ k, lev k < p.2 → p.1 k = q.1 k := by
  constructor
  · intro h
    have h1 : p.2 = q.2 := Subtype.ext (congrArg Prod.fst h)
    refine ⟨h1, fun k hk ↦ ?_⟩
    have h2 := congrFun (congrFun (congrArg Prod.snd h) k) (p.1 k)
    simp only [coords, ite_true, h1] at h2
    by_contra h3
    rw [ite_eq_right (Ne.symm h3), max_eq_right (sub_nonneg.2 (h1 ▸ hk.le))] at h2
    exact (sub_pos.2 (h1 ▸ hk)).ne' h2
  · rintro ⟨h1, h2⟩
    refine Prod.ext (congrArg Subtype.val h1) (funext fun k ↦ funext fun i ↦ ?_)
    simp only [coords, ← h1]
    by_cases hk : lev k < p.2
    · rw [h2 k hk]
    · rw [max_eq_left (sub_nonpos.2 (not_lt.1 hk)), ite_self, ite_self]

/-- The infinite ternary tree with its ends. -/
@[expose] public def Tree : Type := range coords

public instance : TopologicalSpace Tree := inferInstanceAs (TopologicalSpace (range coords))

public instance : TopologicalSpace.MetrizableSpace Tree :=
  inferInstanceAs (TopologicalSpace.MetrizableSpace (range coords))

public instance : CompactSpace Tree :=
  isCompact_iff_compactSpace.1 (isCompact_range continuous_coords)

/-- The point of the tree which is given by a word and a height. -/
public noncomputable def pt (p : Word × I) : Tree := ⟨coords p, p, rfl⟩

public theorem continuous_pt : Continuous pt := continuous_coords.subtype_mk _

public theorem surjective_pt : Function.Surjective pt := by
  rintro ⟨_, p, rfl⟩
  exact ⟨p, rfl⟩

public theorem pt_eq {p q : Word × I} : pt p = pt q ↔
    p.2 = q.2 ∧ ∀ k, lev k < p.2 → p.1 k = q.1 k := Subtype.ext_iff.trans coords_eq

public theorem isQuotientMap_pt : IsQuotientMap pt :=
  continuous_pt.isClosedMap.isQuotientMap continuous_pt surjective_pt

/-- The part of the tree which is between the heights `a` and `b` and above the point of height `a`
that belongs to the word `ω`. -/
@[expose] public noncomputable def Part (ω : Word) (a b : ℝ) : Set Tree :=
  pt '' {p | (p.2 : ℝ) ∈ Ioo a b ∧ ∀ k, lev k ≤ a → p.1 k = ω k}

/-- Membership does not depend on the word which is chosen for the point. -/
public theorem pt_mem_part {ω : Word} {a b : ℝ} {p : Word × I} :
    pt p ∈ Part ω a b ↔ (p.2 : ℝ) ∈ Ioo a b ∧ ∀ k, lev k ≤ a → p.1 k = ω k := by
  refine ⟨?_, fun h ↦ ⟨p, h, rfl⟩⟩
  rintro ⟨q, ⟨h1, h2⟩, h3⟩
  obtain ⟨h4, h5⟩ := pt_eq.1 h3
  rw [← h4]
  exact ⟨h1, fun k hk ↦ (h5 k (hk.trans_lt h1.1)).symm.trans (h2 k hk)⟩

public theorem isOpen_part (ω : Word) (a b : ℝ) : IsOpen (Part ω a b) := by
  rw [← isQuotientMap_pt.isOpen_preimage]
  have h1 : pt ⁻¹' Part ω a b = (fun p : Word × I ↦ (p.2 : ℝ)) ⁻¹' Ioo a b ∩
      {p | ∀ k, lev k ≤ a → p.1 k = ω k} := ext fun _ ↦ pt_mem_part
  rw [h1]
  rcases lt_or_ge a 1 with ha | ha
  · refine (isOpen_Ioo.preimage (by fun_prop : Continuous fun p : Word × I ↦ (p.2 : ℝ))).inter ?_
    have h2 : {p : Word × I | ∀ k, lev k ≤ a → p.1 k = ω k} =
        ⋂ k ∈ {k | lev k ≤ a}, {p | p.1 k = ω k} := by
      ext p
      simp
    change IsOpen {p : Word × I | ∀ k, lev k ≤ a → p.1 k = ω k}
    rw [h2]
    exact (finite_lev ha).isOpen_biInter fun k _ ↦
      (isOpen_discrete {ω k}).preimage
        (f := fun p : Word × I ↦ p.1 k) ((continuous_apply k).comp continuous_fst)
  · convert! isOpen_empty using 1
    refine eq_empty_of_forall_notMem fun p hp ↦ ?_
    exact (ha.trans_lt hp.1.1).not_ge p.2.property.2

/-- Small parts are contained in given neighbourhoods. -/
public theorem exists_part_subset {ω : Word} {t : I} {O : Set Tree} (hO : O ∈ 𝓝 (pt (ω, t))) :
    ∃ a b : ℝ, a < t ∧ t < b ∧ Part ω a b ⊆ O := by
  let V (δ : {δ : ℝ // 0 < δ}) : Set (Word × I) :=
    (fun p : Word × I ↦ (p.2 : ℝ)) ⁻¹' Icc (t - δ.val) (t + δ.val) ∩
      {p | ∀ k, lev k ≤ t - δ.val → p.1 k = ω k}
  have hV (δ) : IsClosed (V δ) := by
    refine (isClosed_Icc.preimage (by fun_prop : Continuous fun p : Word × I ↦ (p.2 : ℝ))).inter ?_
    simp only [ofPred_forall]
    exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply k).comp continuous_fst) continuous_const
  have hdir : Directed (· ⊇ ·) V := by
    intro δ ε
    refine ⟨⟨min δ.val ε.val, lt_min δ.property ε.property⟩, fun p hp ↦ ?_, fun p hp ↦ ?_⟩
    · have h1 := min_le_left δ.val ε.val
      exact ⟨⟨by linarith [hp.1.1], by linarith [hp.1.2]⟩, fun k hk ↦ hp.2 k (by linarith)⟩
    · have h1 := min_le_right δ.val ε.val
      exact ⟨⟨by linarith [hp.1.1], by linarith [hp.1.2]⟩, fun k hk ↦ hp.2 k (by linarith)⟩
  have : Nonempty {δ : ℝ // 0 < δ} := ⟨⟨1, one_pos⟩⟩
  obtain ⟨δ, hδ⟩ := exists_subset_nhds_of_compactSpace hdir hV (U := pt ⁻¹' O)
    (mem_nhdsSet_iff_forall.2 fun p hp ↦ by
    have h1 : pt p = pt (ω, t) := by
      refine pt_eq.2 ⟨Subtype.ext (eq_of_forall_dist_le fun ε hε ↦ ?_), fun k hk ↦ ?_⟩
      · have h2 := (mem_iInter.1 hp ⟨ε, hε⟩).1
        exact abs_le.2 ⟨by linarith [h2.1], by linarith [h2.2]⟩
      · have h3 : (p.2 : ℝ) ≤ t := le_of_forall_pos_le_add fun ε hε ↦
          (mem_iInter.1 hp ⟨ε, hε⟩).1.2
        exact (mem_iInter.1 hp ⟨t - lev k, sub_pos.2 (hk.trans_le h3)⟩).2 k (by simp)
    exact continuous_pt.continuousAt (h1 ▸ hO))
  refine ⟨t - δ.val, t + δ.val, by linarith [δ.property], by linarith [δ.property], ?_⟩
  rintro _ ⟨p, hp, rfl⟩
  exact hδ ⟨⟨hp.1.1.le, hp.1.2.le⟩, hp.2⟩

/-- Heights at which words with common first letters give the same point. -/
private theorem exists_common {ω ω' : Word} {a : ℝ} {t t' : I} (ht : a < t) (ht' : a < t')
    (h : ∀ k, lev k ≤ a → ω k = ω' k) :
    ∃ c : I, a < c ∧ c ≤ t ∧ c ≤ t' ∧ pt (ω, c) = pt (ω', c) := by
  classical
  have h1 := exists_lt_lev (ht.trans_le t.property.2)
  let n := Nat.find h1
  let c : I := min ⟨lev n, lev_nonneg n, (lev_lt_one n).le⟩ (min t t')
  refine ⟨c, ?_, (min_le_right _ _).trans (min_le_left _ _),
    (min_le_right _ _).trans (min_le_right _ _), pt_eq.2 ⟨rfl, fun k hk ↦ h k ?_⟩⟩
  · rcases min_choice (⟨lev n, lev_nonneg n, (lev_lt_one n).le⟩ : I) (min t t') with h2 | h2
    · rw [show c = _ from h2]
      exact Nat.find_spec h1
    · rw [show c = _ from h2]
      rcases min_choice t t' with h3 | h3 <;> rw [h3] <;> assumption
  · have h2 : lev k < lev n := hk.trans_le (min_le_left (⟨lev n, _⟩ : I) (min t t'))
    exact not_lt.1 (Nat.find_min h1 (lt_of_not_ge fun h3 ↦ h2.not_ge (lev_mono h3)))

public theorem isPreconnected_part (ω : Word) (a b : ℝ) : IsPreconnected (Part ω a b) := by
  refine isPreconnected_of_forall_pair ?_
  rintro _ ⟨⟨ω₁, t₁⟩, ⟨h1, h1'⟩, rfl⟩ _ ⟨⟨ω₂, t₂⟩, ⟨h2, h2'⟩, rfl⟩
  obtain ⟨c, hac, hc1, hc2, hc⟩ := exists_common (ω := ω₁) (ω' := ω₂) h1.1 h2.1
    fun k hk ↦ (h1' k hk).trans (h2' k hk).symm
  have hseg (ω' : Word) (t : I) : IsPreconnected ((fun s ↦ pt (ω', s)) '' Icc c t) :=
    isPreconnected_Icc.image _ (continuous_pt.comp (by fun_prop)).continuousOn
  refine ⟨(fun s ↦ pt (ω₁, s)) '' Icc c t₁ ∪ (fun s ↦ pt (ω₂, s)) '' Icc c t₂, union_subset ?_ ?_,
    Or.inl ⟨t₁, ⟨hc1, le_rfl⟩, rfl⟩, Or.inr ⟨t₂, ⟨hc2, le_rfl⟩, rfl⟩,
    IsPreconnected.union (pt (ω₁, c)) ⟨c, ⟨le_rfl, hc1⟩, rfl⟩ ⟨c, ⟨le_rfl, hc2⟩, hc.symm⟩
      (hseg _ _) (hseg _ _)⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨(ω₁, s), ⟨⟨hac.trans_le hs.1, lt_of_le_of_lt hs.2 h1.2⟩, h1'⟩, rfl⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨(ω₂, s), ⟨⟨hac.trans_le hs.1, lt_of_le_of_lt hs.2 h2.2⟩, h2'⟩, rfl⟩

public instance : ConnectedSpace Tree := by
  have h1 : Part 0 (-1) 2 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨p, rfl⟩ := surjective_pt x
    exact ⟨p, ⟨⟨by linarith [p.2.property.1], by linarith [p.2.property.2]⟩,
      fun k hk ↦ absurd (lev_nonneg k) (by linarith)⟩, rfl⟩
  exact { toNonempty := ⟨pt (0, 0)⟩, isPreconnected_univ := h1 ▸ isPreconnected_part 0 (-1) 2 }

public instance : LocallyConnectedSpace Tree := by
  refine locallyConnectedSpace_iff_connected_subsets.2 fun x U hU ↦ ?_
  obtain ⟨⟨ω, t⟩, rfl⟩ := surjective_pt x
  obtain ⟨a, b, ha, hb, h⟩ := exists_part_subset hU
  exact ⟨Part ω a b, (isOpen_part ω a b).mem_nhds ⟨(ω, t), ⟨⟨ha, hb⟩, fun _ _ ↦ rfl⟩, rfl⟩,
    isPreconnected_part ω a b, h⟩

/-- The part above a point is separated from the rest of the tree by this point. -/
public theorem closure_part_subset (ω : Word) (s : I) (b : ℝ) :
    closure (Part ω s b) ⊆ insert (pt (ω, s)) (Part ω s 2) := by
  let C : Set (Word × I) := {p | (s : ℝ) ≤ p.2} ∩ {p | ∀ k, lev k ≤ s → p.1 k = ω k}
  have hC : IsClosed C := by
    refine (isClosed_le (f := fun _ : Word × I ↦ (s : ℝ)) (g := fun p ↦ (p.2 : ℝ))
      continuous_const (by fun_prop)).inter ?_
    simp only [ofPred_forall]
    exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply k).comp continuous_fst) continuous_const
  have h1 : Part ω s b ⊆ pt '' C := image_mono fun p hp ↦ ⟨hp.1.1.le, hp.2⟩
  refine (closure_minimal h1 (hC.isCompact.image continuous_pt).isClosed).trans ?_
  rintro _ ⟨p, hp, rfl⟩
  rcases (show (s : ℝ) ≤ p.2 from hp.1).eq_or_lt with h2 | h2
  · refine Or.inl (pt_eq.2 ⟨Subtype.ext h2.symm, fun k hk ↦ hp.2 k ?_⟩)
    exact hk.le.trans h2.symm.le
  · exact Or.inr ⟨p, ⟨⟨h2, by linarith [p.2.property.2]⟩, hp.2⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.TriplingTree
