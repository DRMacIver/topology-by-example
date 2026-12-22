/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# A locally arc connected space with a countable dispersion set that is not well-filtered

The witness `Bouquet` consists of countably many origins `origin m` and countably many disjoint
open intervals `arc n s`, `0 < s < 1`, carrying their usual topology. A neighbourhood of an origin
contains all but finitely many origins, all of the intervals from some index on, and a collar
`s < δ` or `1 - δ < s` at both ends of every interval. Thus both ends of every interval converge
to every origin.

* The space is $T_1$, and the tails `{origin k | k ≥ j}` are compact, decreasing and have empty
  intersection, so it is not well-filtered.
* Removing the origins and the rational points of the intervals leaves a set mapped injectively
  and continuously into the irrational numbers by `arc n s ↦ n + s`, so it is totally disconnected.
* Two origins are joined by an arc running through an interval from one end to the other, and a
  point of an interval is joined to an origin through the nearer end of its interval. This makes
  small intervals and the basic neighbourhoods of the origins arc connected.

The declarations are in the namespace `TopologyByExample.ShrinkingBouquet`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.ShrinkingBouquet

/-- Origins and points of open intervals. -/
inductive Bouquet : Type
  | origin (m : ℕ)
  | arc (n : ℕ) (s : Ioo (0 : ℝ) 1)

namespace Bouquet

/-- The collar condition: all points of the interval `n` within `δ` of either end. -/
def Collar (U : Set Bouquet) (n : ℕ) (δ : ℝ) : Prop :=
  ∀ s : Ioo (0 : ℝ) 1, ((s : ℝ) < δ ∨ 1 - δ < s) → arc n s ∈ U

/-- The open sets. -/
instance : TopologicalSpace Bouquet where
  IsOpen U := (∀ n, IsOpen {s : Ioo (0 : ℝ) 1 | arc n s ∈ U}) ∧
    ∀ m, origin m ∈ U → {k | origin k ∉ U}.Finite ∧ (∃ N, ∀ n ≥ N, ∀ s, arc n s ∈ U) ∧
      ∀ n, ∃ δ > 0, Collar U n δ
  isOpen_univ := ⟨fun _ ↦ by simp, fun _ _ ↦ ⟨by simp, ⟨0, fun _ _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨1, one_pos, fun _ _ ↦ mem_univ _⟩⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), fun m hm ↦ ?_⟩
    obtain ⟨hU1, ⟨N₁, hN₁⟩, hU3⟩ := hU.2 m hm.1
    obtain ⟨hV1, ⟨N₂, hN₂⟩, hV3⟩ := hV.2 m hm.2
    refine ⟨(hU1.union hV1).subset fun k hk ↦ ?_, ⟨max N₁ N₂, fun n hn s ↦
      ⟨hN₁ n ((le_max_left _ _).trans hn) s, hN₂ n ((le_max_right _ _).trans hn) s⟩⟩,
      fun n ↦ ?_⟩
    · by_contra h
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
      exact hk ⟨h.1, h.2⟩
    · obtain ⟨δ₁, hδ₁, h₁⟩ := hU3 n
      obtain ⟨δ₂, hδ₂, h₂⟩ := hV3 n
      refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun s hs ↦ ⟨h₁ s ?_, h₂ s ?_⟩⟩
      · rcases hs with hs | hs
        · exact Or.inl (hs.trans_le (min_le_left _ _))
        · exact Or.inr (lt_of_le_of_lt (by linarith [min_le_left δ₁ δ₂]) hs)
      · rcases hs with hs | hs
        · exact Or.inl (hs.trans_le (min_le_right _ _))
        · exact Or.inr (lt_of_le_of_lt (by linarith [min_le_right δ₁ δ₂]) hs)
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, fun m hm ↦ ?_⟩
    · have : {s : Ioo (0 : ℝ) 1 | arc n s ∈ ⋃₀ S} = ⋃ U ∈ S, {s | arc n s ∈ U} := by
        ext s; simp only [mem_sUnion, mem_ofPred_eq, mem_iUnion, exists_prop]
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 n
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 hm
      obtain ⟨h1, ⟨N, hN⟩, h3⟩ := (hS U hUS).2 m hU
      refine ⟨h1.subset fun k hk hkU ↦ hk (mem_sUnion_of_mem hkU hUS),
        ⟨N, fun n hn s ↦ mem_sUnion_of_mem (hN n hn s) hUS⟩, fun n ↦ ?_⟩
      obtain ⟨δ, hδ, hc⟩ := h3 n
      exact ⟨δ, hδ, fun s hs ↦ mem_sUnion_of_mem (hc s hs) hUS⟩

/-- The defining description of the open sets. -/
theorem isOpenIff {U : Set Bouquet} : IsOpen U ↔ (∀ n, IsOpen {s : Ioo (0 : ℝ) 1 | arc n s ∈ U}) ∧
    ∀ m, origin m ∈ U → {k | origin k ∉ U}.Finite ∧ (∃ N, ∀ n ≥ N, ∀ s, arc n s ∈ U) ∧
      ∀ n, ∃ δ > 0, Collar U n δ :=
  Iff.rfl

/-- The path map through the interval `n`, from origin `a` to origin `b`. -/
noncomputable def phi (n a b : ℕ) (t : I) : Bouquet :=
  if h0 : (t : ℝ) = 0 then origin a else if h1 : (t : ℝ) = 1 then origin b else
    arc n ⟨t, lt_of_le_of_ne t.property.1 (Ne.symm h0), lt_of_le_of_ne t.property.2 h1⟩

/-- The path map starts at origin `a`. -/
theorem phiZero (n a b : ℕ) : phi n a b 0 = origin a := by simp only [phi, Icc.coe_zero,
    ↓reduceDIte]

/-- The path map ends at origin `b`. -/
theorem phiOne (n a b : ℕ) : phi n a b 1 = origin b := by simp only [phi, Icc.coe_one, one_ne_zero,
    ↓reduceDIte]

/-- In the interior, the path map runs along the interval `n`. -/
theorem phiMid (n a b : ℕ) (t : I) (h : (t : ℝ) ∈ Ioo (0 : ℝ) 1) :
    phi n a b t = arc n ⟨t, h⟩ := by
  simp only [phi, h.1.ne', ↓reduceDIte, h.2.ne]

/-- The path map is continuous: the collars of the interval `n` lie in every
neighbourhood of an origin. -/
theorem continuousPhi (n a b : ℕ) : Continuous (phi n a b) := by
  refine continuous_def.2 fun U hU ↦ Metric.isOpen_iff.2 fun t ht ↦ ?_
  by_cases h0 : (t : ℝ) = 0
  · have hmem : origin a ∈ U := by simpa only [mem_preimage, phi, h0, ↓reduceDIte] using ht
    obtain ⟨δ, hδ, hc⟩ := (hU.2 a hmem).2.2 n
    refine ⟨min δ (1 / 2), lt_min hδ (by norm_num), fun t' ht' ↦ ?_⟩
    have hd : |(t' : ℝ) - t| < min δ (1 / 2) := ht'
    rw [h0, sub_zero, abs_of_nonneg t'.property.1] at hd
    by_cases h0' : (t' : ℝ) = 0
    · simpa only [mem_preimage, phi, h0', ↓reduceDIte] using hmem
    · have hmid : (t' : ℝ) ∈ Ioo (0 : ℝ) 1 :=
        ⟨lt_of_le_of_ne t'.property.1 (Ne.symm h0'), by linarith [min_le_right δ (1 / 2)]⟩
      change phi n a b t' ∈ U
      rw [phiMid n a b t' hmid]
      exact hc _ (Or.inl (hd.trans_le (min_le_left _ _)))
  by_cases h1 : (t : ℝ) = 1
  · have hmem : origin b ∈ U := by simpa only [mem_preimage, phi, h1, one_ne_zero,
      ↓reduceDIte] using ht
    obtain ⟨δ, hδ, hc⟩ := (hU.2 b hmem).2.2 n
    refine ⟨min δ (1 / 2), lt_min hδ (by norm_num), fun t' ht' ↦ ?_⟩
    have hd : |(t' : ℝ) - t| < min δ (1 / 2) := ht'
    rw [h1, abs_sub_comm, abs_of_nonneg (by linarith [t'.property.2])] at hd
    by_cases h1' : (t' : ℝ) = 1
    · simpa only [mem_preimage, phi, h1', one_ne_zero, ↓reduceDIte] using hmem
    · have hmid : (t' : ℝ) ∈ Ioo (0 : ℝ) 1 :=
        ⟨by linarith [min_le_right δ (1 / 2)], lt_of_le_of_ne t'.property.2 h1'⟩
      change phi n a b t' ∈ U
      rw [phiMid n a b t' hmid]
      exact hc _ (Or.inr (by linarith [min_le_left δ (1 / 2)]))
  · have hmid : (t : ℝ) ∈ Ioo (0 : ℝ) 1 :=
      ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0), lt_of_le_of_ne t.property.2 h1⟩
    have hmem : arc n ⟨t, hmid⟩ ∈ U := by rw [← phiMid n a b t hmid]; exact ht
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 n) ⟨t, hmid⟩ hmem
    refine ⟨min ε (min t (1 - t)), lt_min hε (lt_min hmid.1 (by linarith [hmid.2])),
      fun t' ht' ↦ ?_⟩
    have hd : |(t' : ℝ) - t| < min ε (min t (1 - t)) := ht'
    have hd' := abs_lt.1 hd
    have hmid' : (t' : ℝ) ∈ Ioo (0 : ℝ) 1 :=
      ⟨by linarith [min_le_right ε (min t (1 - t)), min_le_left (t : ℝ) (1 - t)],
        by linarith [min_le_right ε (min t (1 - t)), min_le_right (t : ℝ) (1 - t)]⟩
    change phi n a b t' ∈ U
    rw [phiMid n a b t' hmid']
    exact hball (show |(t' : ℝ) - t| < ε from hd.trans_le (min_le_left _ _))

/-- Points are closed. -/
instance : T1Space Bouquet := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  cases x with
  | origin m₀ =>
    refine ⟨fun n ↦ ?_, fun m _ ↦ ⟨(finite_singleton m₀).subset fun k hk ↦ ?_,
      ⟨0, fun n _ s h ↦ by cases h⟩, fun n ↦ ⟨1, one_pos, fun s _ h ↦ by cases h⟩⟩⟩
    · convert isOpen_univ
      simp only [mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true, mem_eq_mem,
          mem_univ]
    · simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hk
      cases hk
      rfl
  | arc n₀ s₀ =>
    refine ⟨fun n ↦ ?_, fun m _ ↦ ⟨finite_empty.subset fun k hk ↦ hk (fun h ↦ by cases h),
      ⟨n₀ + 1, fun n hn s h ↦ by cases h; omega⟩, fun n ↦ ⟨min (s₀ : ℝ) (1 - s₀),
        lt_min s₀.property.1 (by linarith [s₀.property.2]), fun s hs h ↦ ?_⟩⟩⟩
    · by_cases hn : n = n₀
      · subst hn
        convert (isClosed_singleton (x := s₀)).isOpen_compl
        simp only [mem_compl_iff, mem_singleton_iff, arc.injEq, true_and, mem_eq_mem]
      · convert isOpen_univ
        simp only [mem_compl_iff, mem_singleton_iff, arc.injEq, hn, false_and, not_false_eq_true,
            mem_eq_mem, mem_univ]
    · cases h
      rcases hs with hs | hs
      · linarith [min_le_left (s₀ : ℝ) (1 - s₀)]
      · linarith [min_le_right (s₀ : ℝ) (1 - s₀)]

/-- The origins with index at least `j`. -/
def tailSet (j : ℕ) : Set Bouquet := {x | ∃ k ≥ j, x = origin k}

/-- Every neighbourhood of an origin contains all but finitely many origins, so the tails of
the origins are compact. -/
theorem isCompactTailSet (j : ℕ) : IsCompact (tailSet j) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov ⟨j, le_rfl, rfl⟩)
  have hfin := ((hU i₀).2 j hi₀).1
  have : ∀ k, ∃ i, j ≤ k → origin k ∈ U i := fun k ↦
    if hk : j ≤ k then (mem_iUnion.1 (hcov ⟨k, hk, rfl⟩)).imp fun _ h _ ↦ h
    else ⟨i₀, fun h ↦ (hk h).elim⟩
  choose g hg using this
  refine ⟨insert i₀ (hfin.toFinset.image g), ?_⟩
  rintro _ ⟨k, hk, rfl⟩
  by_cases hkU : origin k ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hkU⟩
  · exact mem_iUnion₂.2 ⟨g k, Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem g (hfin.mem_toFinset.2 hkU)), hg k hk⟩

/-- Every subset of the $T_1$ space `Bouquet` is saturated. -/
theorem isSaturatedOfT1 (S : Set Bouquet) : IsSaturated S :=
  isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
    have hEq : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
        IsClosed.closure_eq, mem_singleton_iff] using hab
    exact hEq ▸ ha

/-- The tails of the origins are a decreasing family of nonempty compact saturated sets with empty
intersection, so the space is not well-filtered. -/
theorem notWellFilteredSpace : ¬ WellFilteredSpace Bouquet := by
  intro h
  have hdir : DirectedOn (· ⊇ ·) (range tailSet) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨tailSet (max i j), ⟨max i j, rfl⟩,
      fun _ ⟨k, hk, hx⟩ ↦ ⟨k, (le_max_left _ _).trans hk, hx⟩,
      fun _ ⟨k, hk, hx⟩ ↦ ⟨k, (le_max_right _ _).trans hk, hx⟩⟩
  have hsub : ⋂₀ range tailSet ⊆ ∅ := by
    intro x hx
    cases x with
    | origin k =>
      obtain ⟨k', hk', hkk⟩ := hx _ ⟨k + 1, rfl⟩
      cases hkk
      omega
    | arc n s =>
      obtain ⟨k', -, hkk⟩ := hx _ ⟨0, rfl⟩
      cases hkk
  obtain ⟨_, ⟨j, rfl⟩, hK⟩ := h.exists_subset_of_sInter_subset (range tailSet)
    (range_nonempty _) hdir (fun _ ⟨j, hj⟩ ↦ hj ▸ ⟨isCompactTailSet j, isSaturatedOfT1 _⟩)
    ∅ isOpen_empty hsub
  exact hK ⟨j, le_rfl, rfl⟩

/-- The real coordinate `n + s` of the point `s` of the interval `n` (origins go to `0`). -/
noncomputable def coord : Bouquet → ℝ
  | origin _ => 0
  | arc n s => n + s

/-- The inclusion of an interval is an open map. -/
theorem isOpenMapArc (n : ℕ) : IsOpenMap (arc n) := by
  intro W hW
  refine ⟨fun m ↦ ?_, fun m hm ↦ ?_⟩
  · by_cases hmn : m = n
    · subst hmn
      convert hW
      simp only [mem_image]
      exact ⟨fun ⟨s', hs', h⟩ ↦ by cases h; exact hs', fun h ↦ ⟨_, h, rfl⟩⟩
    · convert isOpen_empty
      refine iff_of_false ?_ (notMem_empty _)
      rintro ⟨s', -, h⟩
      cases h
      exact hmn rfl
  · obtain ⟨s', -, h⟩ := hm
    cases h

/-- The inclusion of an interval is continuous. -/
theorem continuousArc (n : ℕ) : Continuous (arc n) :=
  continuous_def.2 fun _ hU ↦ hU.1 n

/-- The real coordinate is continuous at the points of the intervals. -/
theorem continuousAtCoord (n : ℕ) (s : Ioo (0 : ℝ) 1) : ContinuousAt coord (arc n s) := by
  have he : IsOpenEmbedding (arc n) :=
    .of_continuous_injective_isOpenMap (continuousArc n) (fun a b h ↦ by cases h; rfl)
      (isOpenMapArc n)
  rw [← he.continuousAt_iff]
  exact (continuous_const.add continuous_subtypeVal).continuousAt

/-- The countable dispersion set: origins and rational points of the intervals. -/
def dispersionSet : Set Bouquet :=
  range origin ∪ ⋃ n, arc n '' {s | (s : ℝ) ∈ range ((↑) : ℚ → ℝ)}

/-- The dispersion set is countable. -/
theorem countableDispersionSet : dispersionSet.Countable :=
  (countable_range _).union (countable_iUnion fun _ ↦
    ((countable_range _).preimage Subtype.val_injective).image _)

/-- Removing the origins and the rational points of the intervals leaves a totally disconnected
set. -/
instance : HasCountableDispersionSet Bouquet := by
  refine ⟨⟨dispersionSet, countableDispersionSet, fun S hSD hS ↦ ?_⟩⟩
  have harc : ∀ x ∈ S, ∃ n s, x = arc n s ∧ (s : ℝ) ∉ range ((↑) : ℚ → ℝ) := by
    intro x hx
    cases x with
    | origin m => exact (hSD hx (Or.inl ⟨m, rfl⟩)).elim
    | arc n s => exact ⟨n, s, rfl, fun h ↦ hSD hx (Or.inr (mem_iUnion.2 ⟨n, s, h, rfl⟩))⟩
  have hcont : ContinuousOn coord S := fun x hx ↦ by
    obtain ⟨n, s, rfl, -⟩ := harc x hx
    exact (continuousAtCoord n s).continuousWithinAt
  have himg := hS.image coord hcont
  have hirr : ∀ y ∈ coord '' S, y ∉ range ((↑) : ℚ → ℝ) := by
    rintro _ ⟨x, hx, rfl⟩ ⟨q, hq⟩
    obtain ⟨n, s, rfl, hs⟩ := harc x hx
    exact hs ⟨q - n, by push_cast; simp only [coord] at hq; linarith⟩
  have hsub : (coord '' S).Subsingleton := by
    intro a ha b hb
    by_contra hab
    rcases lt_or_gt_of_ne hab with h | h
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
      exact hirr q (himg.Icc_subset ha hb ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
      exact hirr q (himg.Icc_subset hb ha ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩
  intro x hx y hy
  obtain ⟨n, s, rfl, -⟩ := harc x hx
  obtain ⟨n', s', rfl, -⟩ := harc y hy
  have he : (n : ℝ) + s = n' + s' := hsub ⟨_, hx, rfl⟩ ⟨_, hy, rfl⟩
  have hnn : n = n' := by
    have h1 := s.property.1
    have h2 := s.property.2
    have h3 := s'.property.1
    have h4 := s'.property.2
    rcases lt_trichotomy n n' with h | h | h
    · have : (n : ℝ) + 1 ≤ n' := by exact_mod_cast h
      linarith
    · exact h
    · have : (n' : ℝ) + 1 ≤ n := by exact_mod_cast h
      linarith
  subst hnn
  have : s = s' := Subtype.ext (by linarith)
  rw [this]

/-- The three kinds of values of the path map. -/
theorem phiCases (n a b : ℕ) (t : I) : (phi n a b t = origin a ∧ (t : ℝ) = 0) ∨
    (phi n a b t = origin b ∧ (t : ℝ) = 1) ∨
    ∃ h : (t : ℝ) ∈ Ioo (0 : ℝ) 1, phi n a b t = arc n ⟨t, h⟩ := by
  by_cases h0 : (t : ℝ) = 0
  · exact Or.inl ⟨by simp [phi, h0], h0⟩
  by_cases h1 : (t : ℝ) = 1
  · exact Or.inr (Or.inl ⟨by simp [phi, h1], h1⟩)
  have hmid : (t : ℝ) ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0), lt_of_le_of_ne t.property.2 h1⟩
  exact Or.inr (Or.inr ⟨hmid, phiMid n a b t hmid⟩)

/-- The path map between distinct origins is injective. -/
theorem phiInjective {n a b : ℕ} (hab : a ≠ b) : Function.Injective (phi n a b) := by
  intro t t' h
  apply Subtype.ext
  rcases phiCases n a b t with ⟨h1, e1⟩ | ⟨h1, e1⟩ | ⟨m1, h1⟩ <;>
    rcases phiCases n a b t' with ⟨h2, e2⟩ | ⟨h2, e2⟩ | ⟨m2, h2⟩ <;>
    rw [h1, h2] at h <;> first
      | exact e1.trans e2.symm
      | (cases h; exact (hab rfl).elim)
      | cases h
      | exact congrArg (fun z : Ioo (0 : ℝ) 1 ↦ (z : ℝ)) (Bouquet.arc.inj h).2

/-- Affine reparametrisation of the unit interval. -/
noncomputable def affI (c d : ℝ) (t : I) : I := projIcc 0 1 zero_le_one (c + t * (d - c))

/-- The affine reparametrisation is continuous. -/
theorem continuousAffI (c d : ℝ) : Continuous (affI c d) :=
  continuous_projIcc.comp (continuous_const.add (continuous_subtypeVal.mul continuous_const))

/-- The value of the affine reparametrisation between parameters in `[0, 1]`. -/
theorem affIVal {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hd : d ∈ Icc (0 : ℝ) 1) (t : I) :
    ((affI c d t : I) : ℝ) = c + t * (d - c) := by
  have ht0 := t.property.1
  have ht1 := t.property.2
  rw [affI, projIcc_of_mem]
  constructor <;> nlinarith [hc.1, hc.2, hd.1, hd.2]

/-- The path through the interval `n` between the parameters `c` and `d`. -/
noncomputable def segPath (n a b : ℕ) (c d : ℝ) : C(I, Bouquet) :=
  ⟨fun t ↦ phi n a b (affI c d t), (continuousPhi n a b).comp (continuousAffI c d)⟩

/-- The path `segPath` between distinct parameters and distinct origins is injective. -/
theorem segPathInjective {n a b : ℕ} (hab : a ≠ b) {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1)
    (hd : d ∈ Icc (0 : ℝ) 1) (hcd : c ≠ d) : Function.Injective (segPath n a b c d) := by
  intro t t' h
  have h' := congrArg Subtype.val (phiInjective hab h)
  rw [affIVal hc hd, affIVal hc hd] at h'
  exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 (Ne.symm hcd)) (by linarith))

/-- The values of `segPath`. -/
theorem segPathCases {n a b : ℕ} {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hd : d ∈ Icc (0 : ℝ) 1)
    (t : I) : (segPath n a b c d t = origin a ∧ c + t * (d - c) = 0) ∨
      (segPath n a b c d t = origin b ∧ c + t * (d - c) = 1) ∨
      ∃ v : Ioo (0 : ℝ) 1, segPath n a b c d t = arc n v ∧ (v : ℝ) = c + t * (d - c) := by
  rcases phiCases n a b (affI c d t) with ⟨h1, e1⟩ | ⟨h1, e1⟩ | ⟨m1, h1⟩
  · exact Or.inl ⟨h1, (affIVal hc hd t).symm.trans e1⟩
  · exact Or.inr (Or.inl ⟨h1, (affIVal hc hd t).symm.trans e1⟩)
  · exact Or.inr (Or.inr ⟨_, h1, affIVal hc hd t⟩)

/-- The starting point of `segPath`. -/
theorem segPathZero {n a b : ℕ} {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hd : d ∈ Icc (0 : ℝ) 1) :
    segPath n a b c d 0 = phi n a b ⟨c, hc⟩ := by
  change phi n a b (affI c d 0) = _
  congr 1
  exact Subtype.ext (by rw [affIVal hc hd]; simp)

/-- The end point of `segPath`. -/
theorem segPathOne {n a b : ℕ} {c d : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hd : d ∈ Icc (0 : ℝ) 1) :
    segPath n a b c d 1 = phi n a b ⟨d, hd⟩ := by
  change phi n a b (affI c d 1) = _
  congr 1
  exact Subtype.ext (by rw [affIVal hc hd]; simp)

/-- The path map at the parameter `0`. -/
theorem phiZero' (n a b : ℕ) : phi n a b ⟨0, by simp⟩ = origin a := by simp [phi]

/-- The path map at the parameter `1`. -/
theorem phiOne' (n a b : ℕ) : phi n a b ⟨1, by simp⟩ = origin b := by simp [phi]

/-- The path map at an interior parameter. -/
theorem phiMid' (n a b : ℕ) (s : Ioo (0 : ℝ) 1) :
    phi n a b ⟨s, s.property.1.le, s.property.2.le⟩ = arc n s :=
  phiMid n a b _ s.property

/-- A spoke: an injective path from an origin to a point of an interval, through the nearer
end. -/
theorem spoke (k n : ℕ) (s : Ioo (0 : ℝ) 1) : ∃ p : Path (origin k) (arc n s),
    Function.Injective p ∧ ∀ t, p t = origin k ∨ ∃ v : Ioo (0 : ℝ) 1, p t = arc n v ∧
      ((s : ℝ) ≤ 1 / 2 → (v : ℝ) ≤ s) ∧ (1 / 2 < (s : ℝ) → (s : ℝ) ≤ v) := by
  have hs : (s : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨s.property.1.le, s.property.2.le⟩
  by_cases hhalf : (s : ℝ) ≤ 1 / 2
  · have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp only [mem_Icc, Std.le_refl, zero_le_one, and_self]
    refine ⟨⟨segPath n k (k + 1) 0 s, (segPathZero h0 hs).trans (phiZero' _ _ _),
      (segPathOne h0 hs).trans (phiMid' _ _ _ _)⟩,
      segPathInjective (by omega) h0 hs s.property.1.ne,
      fun t ↦ ?_⟩
    rcases segPathCases (n := n) (a := k) (b := k + 1) h0 hs t with ⟨h, -⟩ | ⟨-, e⟩ | ⟨v, h, e⟩
    · exact Or.inl h
    · nlinarith [t.property.2, s.property.2, t.property.1]
    · refine Or.inr ⟨v, h, fun _ ↦ ?_, fun h' ↦ (not_lt.2 hhalf h').elim⟩
      rw [e]; nlinarith [t.property.2, s.property.1, t.property.1]
  · have h1 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp only [mem_Icc, zero_le_one, Std.le_refl, and_self]
    refine ⟨⟨segPath n (k + 1) k 1 s, (segPathZero h1 hs).trans (phiOne' _ _ _),
      (segPathOne h1 hs).trans (phiMid' _ _ _ _)⟩,
      segPathInjective (by omega) h1 hs s.property.2.ne',
      fun t ↦ ?_⟩
    rcases segPathCases (n := n) (a := k + 1) (b := k) h1 hs t with ⟨-, e⟩ | ⟨h, -⟩ | ⟨v, h, e⟩
    · nlinarith [t.property.2, s.property.2, t.property.1]
    · exact Or.inl h
    · refine Or.inr ⟨v, h, fun h' ↦ (hhalf h').elim, fun _ ↦ ?_⟩
      rw [e]; nlinarith [t.property.2, s.property.2, t.property.1]

/-- An injective path between two origins through the interval `n`. -/
theorem originPath (n : ℕ) {k k' : ℕ} (hkk : k ≠ k') : ∃ p : Path (origin k) (origin k'),
    Function.Injective p ∧ ∀ t, p t = origin k ∨ p t = origin k' ∨
      ∃ v : Ioo (0 : ℝ) 1, p t = arc n v := by
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp only [mem_Icc, Std.le_refl, zero_le_one, and_self]
  have h1 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp only [mem_Icc, zero_le_one, Std.le_refl, and_self]
  refine ⟨⟨segPath n k k' 0 1, (segPathZero h0 h1).trans (phiZero' _ _ _),
    (segPathOne h0 h1).trans (phiOne' _ _ _)⟩, segPathInjective hkk h0 h1 zero_ne_one, fun t ↦ ?_⟩
  rcases segPathCases (n := n) (a := k) (b := k') h0 h1 t with ⟨h, -⟩ | ⟨h, -⟩ | ⟨v, h, -⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr ⟨v, h⟩)

/-- An injective path inside the interval `n`. -/
theorem intervalPath (n : ℕ) {s₁ s₂ : Ioo (0 : ℝ) 1} (hne : s₁ ≠ s₂) :
    ∃ p : Path (arc n s₁) (arc n s₂), Function.Injective p ∧ ∀ t, ∃ v : Ioo (0 : ℝ) 1,
      p t = arc n v ∧ min (s₁ : ℝ) s₂ ≤ v ∧ (v : ℝ) ≤ max (s₁ : ℝ) s₂ := by
  have hs₁ : (s₁ : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨s₁.property.1.le, s₁.property.2.le⟩
  have hs₂ : (s₂ : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨s₂.property.1.le, s₂.property.2.le⟩
  have hne' : (s₁ : ℝ) ≠ s₂ := fun h ↦ hne (Subtype.ext h)
  refine ⟨⟨segPath n 0 1 s₁ s₂, (segPathZero hs₁ hs₂).trans (phiMid' _ _ _ _),
    (segPathOne hs₁ hs₂).trans (phiMid' _ _ _ _)⟩, segPathInjective zero_ne_one hs₁ hs₂ hne',
    fun t ↦ ?_⟩
  have ht0 := t.property.1
  have ht1 := t.property.2
  have hmin : min (s₁ : ℝ) s₂ ≤ s₁ + t * (s₂ - s₁) := by
    rcases le_total (s₁ : ℝ) s₂ with h | h
    · rw [min_eq_left h]; nlinarith
    · rw [min_eq_right h]; nlinarith
  have hmax : (s₁ : ℝ) + t * (s₂ - s₁) ≤ max (s₁ : ℝ) s₂ := by
    rcases le_total (s₁ : ℝ) s₂ with h | h
    · rw [max_eq_right h]; nlinarith
    · rw [max_eq_left h]; nlinarith
  have hpos : 0 < min (s₁ : ℝ) s₂ := lt_min s₁.property.1 s₂.property.1
  have hlt : max (s₁ : ℝ) s₂ < 1 := max_lt s₁.property.2 s₂.property.2
  rcases segPathCases (n := n) (a := 0) (b := 1) hs₁ hs₂ t with ⟨-, e⟩ | ⟨-, e⟩ | ⟨v, h, e⟩
  · linarith
  · linarith
  · exact ⟨v, h, e ▸ hmin, e ▸ hmax⟩

/-- A set is injectively path connected if any two distinct points are joined by an injective path
in it. -/
theorem injectivelyPathConnectedSpaceOfPaths {X : Type*} [TopologicalSpace X] (V : Set X)
    (h : ∀ x ∈ V, ∀ y ∈ V, x ≠ y → ∃ p : Path x y, Function.Injective p ∧ ∀ t, p t ∈ V) :
    InjectivelyPathConnectedSpace V := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpV⟩ := h x x.property y y.property fun e ↦ hxy (Subtype.ext e)
  exact ⟨⟨⟨fun t ↦ ⟨p t, hpV t⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source,
    Subtype.ext p.target⟩, fun s t e ↦ hp (congrArg Subtype.val e)⟩

/-- The reverse of an injective path is injective. -/
theorem symmInjective {X : Type*} [TopologicalSpace X] {x y : X} {p : Path x y}
    (hp : Function.Injective p) : Function.Injective p.symm := fun s t h ↦ by
  simp only [Path.symm_apply] at h
  exact unitInterval.symm_involutive.injective (hp h)

/-- The point `origin k` is reached by an injective spoke only at time `0`. -/
theorem spokeOrigin {k : ℕ} {y : Bouquet} {p : Path (origin k) y} (hp : Function.Injective p)
    {t : I} (h : p t = origin k) : t = 0 :=
  hp (h.trans p.source.symm)

/-- Small intervals and the basic neighbourhoods of the origins are arc connected. -/
instance : LocallyInjectivelyPathConnectedSpace Bouquet := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  cases x with
  | arc n s =>
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 n) s hxU
    refine ⟨arc n '' Metric.ball s ε, isOpenMapArc n _ Metric.isOpen_ball,
      ⟨s, Metric.mem_ball_self hε, rfl⟩, fun _ ⟨s', hs', h⟩ ↦ h ▸ hball hs',
      injectivelyPathConnectedSpaceOfPaths _ ?_⟩
    rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
    have hne' : s₁ ≠ s₂ := fun h ↦ hne (h ▸ rfl)
    obtain ⟨p, hp, hpv⟩ := intervalPath n hne'
    refine ⟨p, hp, fun t ↦ ?_⟩
    obtain ⟨v, hv, h1, h2⟩ := hpv t
    refine ⟨v, ?_, hv.symm⟩
    have d1 : |(s₁ : ℝ) - s| < ε := hs₁
    have d2 : |(s₂ : ℝ) - s| < ε := hs₂
    have a1 := abs_lt.1 d1
    have a2 := abs_lt.1 d2
    change |(v : ℝ) - s| < ε
    rw [abs_lt]
    constructor
    · rcases le_total (s₁ : ℝ) s₂ with h | h
      · rw [min_eq_left h] at h1; linarith
      · rw [min_eq_right h] at h1; linarith
    · rcases le_total (s₁ : ℝ) s₂ with h | h
      · rw [max_eq_right h] at h2; linarith
      · rw [max_eq_left h] at h2; linarith
  | origin m =>
    obtain ⟨hfin, ⟨N, hN⟩, hcol⟩ := hU.2 m hxU
    choose δ hδ hc using hcol
    set δ' : ℕ → ℝ := fun n ↦ min (δ n) (1 / 2) with hδ'
    have hδ'pos : ∀ n, 0 < δ' n := fun n ↦ lt_min (hδ n) (by norm_num)
    have hδ'half : ∀ n, δ' n ≤ 1 / 2 := fun n ↦ min_le_right _ _
    have hδ'le : ∀ n, δ' n ≤ δ n := fun n ↦ min_le_left _ _
    let good : ℕ → Ioo (0 : ℝ) 1 → Prop := fun n s ↦ N ≤ n ∨ (s : ℝ) < δ' n ∨ 1 - δ' n < s
    let V : Set Bouquet := {y | match y with
      | origin k => origin k ∈ U
      | arc n s => good n s}
    have hVo : ∀ k, origin k ∈ V ↔ origin k ∈ U := fun _ ↦ Iff.rfl
    have hVa : ∀ n s, arc n s ∈ V ↔ good n s := fun _ _ ↦ Iff.rfl
    have hVU : V ⊆ U := by
      intro y hy
      cases y with
      | origin k => exact hy
      | arc n s =>
        rcases hy with h | h | h
        · exact hN n h s
        · exact hc n s (Or.inl (h.trans_le (hδ'le n)))
        · exact hc n s (Or.inr (lt_of_le_of_lt (by linarith [hδ'le n]) h))
    have hVopen : IsOpen V := by
      refine ⟨fun n ↦ ?_, fun k _ ↦ ⟨hfin, ⟨N, fun n hn s ↦ Or.inl hn⟩,
        fun n ↦ ⟨δ' n, hδ'pos n, fun s hs ↦ Or.inr hs⟩⟩⟩
      by_cases hn : N ≤ n
      · convert isOpen_univ
        exact iff_of_true (Or.inl hn) trivial
      · have : {s : Ioo (0 : ℝ) 1 | arc n s ∈ V} =
            {s : Ioo (0 : ℝ) 1 | (s : ℝ) < δ' n} ∪ {s : Ioo (0 : ℝ) 1 | 1 - δ' n < s} := by
          ext s
          change good n s ↔ _
          simp only [hn, false_or, mem_union, mem_ofPred_eq, good]
        rw [this]
        exact (isOpen_lt continuous_subtypeVal continuous_const).union
          (isOpen_lt continuous_const continuous_subtypeVal)
    -- spokes from an origin of `V` to a point `arc n s` of `V` stay in `V`
    have hspokeV : ∀ {k n} {s : Ioo (0 : ℝ) 1}, origin k ∈ V → arc n s ∈ V →
        ∀ (v : Ioo (0 : ℝ) 1), ((s : ℝ) ≤ 1 / 2 → (v : ℝ) ≤ s) →
          (1 / 2 < (s : ℝ) → (s : ℝ) ≤ v) → arc n v ∈ V := by
      intro k n s _ hs v h1 h2
      rcases hs with h | h | h
      · exact Or.inl h
      · have : (s : ℝ) ≤ 1 / 2 := by linarith [hδ'half n]
        exact Or.inr (Or.inl ((h1 this).trans_lt h))
      · have : 1 / 2 < (s : ℝ) := by linarith [hδ'half n]
        exact Or.inr (Or.inr (h.trans_le (h2 this)))
    have hspoke : ∀ {k n} {s : Ioo (0 : ℝ) 1}, origin k ∈ V → arc n s ∈ V →
        ∃ p : Path (origin k) (arc n s), Function.Injective p ∧ (∀ t, p t ∈ V) ∧
          ∀ t, p t = origin k ∨ ∃ v : Ioo (0 : ℝ) 1, p t = arc n v ∧
            ((s : ℝ) ≤ 1 / 2 → (v : ℝ) ≤ s) ∧ (1 / 2 < (s : ℝ) → (s : ℝ) ≤ v) := by
      intro k n s hk hs
      obtain ⟨p, hp, hpv⟩ := spoke k n s
      refine ⟨p, hp, fun t ↦ ?_, hpv⟩
      rcases hpv t with h | ⟨v, h, h1, h2⟩
      · rw [h]; exact hk
      · rw [h]; exact hspokeV hk hs v h1 h2
    refine ⟨V, hVopen, hxU, hVU, injectivelyPathConnectedSpaceOfPaths V ?_⟩
    intro x hx y hy hxy
    cases x with
    | origin k =>
      cases y with
      | origin k' =>
        have hkk : k ≠ k' := fun h ↦ hxy (h ▸ rfl)
        obtain ⟨p, hp, hpv⟩ := originPath N hkk
        refine ⟨p, hp, fun t ↦ ?_⟩
        rcases hpv t with h | h | ⟨v, h⟩ <;> rw [h]
        · exact hx
        · exact hy
        · exact Or.inl le_rfl
      | arc n s =>
        obtain ⟨p, hp, hpV, -⟩ := hspoke hx hy
        exact ⟨p, hp, hpV⟩
    | arc n s =>
      cases y with
      | origin k =>
        obtain ⟨p, hp, hpV, -⟩ := hspoke hy hx
        exact ⟨p.symm, symmInjective hp, fun t ↦ hpV _⟩
      | arc n' s' =>
        by_cases hsame : n = n' ∧ ((s : ℝ) ≤ 1 / 2 ↔ (s' : ℝ) ≤ 1 / 2)
        · obtain ⟨rfl, hside⟩ := hsame
          have hne : s ≠ s' := fun h ↦ hxy (h ▸ rfl)
          obtain ⟨p, hp, hpv⟩ := intervalPath n hne
          refine ⟨p, hp, fun t ↦ ?_⟩
          obtain ⟨v, hv, h1, h2⟩ := hpv t
          rw [hv]
          rcases hx with hx | hx | hx
          · exact Or.inl hx
          · have hsl : (s : ℝ) ≤ 1 / 2 := by linarith [hδ'half n]
            have hs'l := hside.1 hsl
            rcases hy with hy | hy | hy
            · exact Or.inl hy
            · exact Or.inr (Or.inl (h2.trans_lt (max_lt hx hy)))
            · linarith [hδ'half n]
          · have hsr : ¬ (s : ℝ) ≤ 1 / 2 := by linarith [hδ'half n]
            have hs'r : ¬ (s' : ℝ) ≤ 1 / 2 := fun h ↦ hsr (hside.2 h)
            rcases hy with hy | hy | hy
            · exact Or.inl hy
            · exact (hs'r (by linarith [hδ'half n])).elim
            · exact Or.inr (Or.inr ((lt_min hx hy).trans_le h1))
        · have hm : origin m ∈ V := hxU
          obtain ⟨p, hp, hpV, hpv⟩ := hspoke hm hx
          obtain ⟨q, hq, hqV, hqv⟩ := hspoke hm hy
          refine ⟨p.symm.trans q, injective_path_trans _ _ (symmInjective hp) hq ?_,
            fun t ↦ ?_⟩
          · intro a b hab
            change p (σ a) = q b at hab
            rcases hpv (σ a) with ha | ⟨v, ha, ha1, ha2⟩
            · refine ⟨?_, spokeOrigin hq (hab.symm.trans ha)⟩
              have := spokeOrigin hp ha
              rw [← unitInterval.symm_symm a, this, unitInterval.symm_zero]
            · rcases hqv b with hb | ⟨w, hb, hb1, hb2⟩
              · rw [ha, hb] at hab; cases hab
              · rw [ha, hb] at hab
                obtain ⟨rfl, rfl⟩ := Bouquet.arc.inj hab
                refine (hsame ⟨rfl, ?_⟩).elim
                constructor
                · intro h1
                  by_contra h2
                  have := hb2 (not_le.1 h2)
                  linarith [ha1 h1, (not_le.1 h2)]
                · intro h1
                  by_contra h2
                  have := ha2 (not_le.1 h2)
                  linarith [hb1 h1, (not_le.1 h2)]
          · rw [Path.trans_apply]
            split_ifs
            · exact hpV _
            · exact hqV _

end Bouquet

end TopologyByExample.ShrinkingBouquet
