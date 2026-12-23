/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairGluing
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.UnitInterval
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.Real.Sqrt

/-!
# A compact tree with a dense set of ends

A function `size` assigns to every positive rational number a positive rational number that is not
larger, and it is zero at all other points. For every `ε > 0` it has only finitely many values
that are at least `ε`. The space `Seqs` consists of all sequences `t` in `[0, 1]` such that
`t (i + 1) ≤ size (t i)` for all `i`. It is a compact metrizable tree. The first coordinate runs
through an interval. At every rational point of this interval another interval is attached, and so
on. The points with only nonzero coordinates are ends of the tree, and they are dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.BranchingSequences

/-- The length of the interval that is attached at a point. -/
noncomputable def size (u : ℝ) : ℝ :=
  open Classical in
  if h : ∃ q : ℚ, (q : ℝ) = u ∧ 0 < q then
    ((min h.choose (1 / (Encodable.encode h.choose + 1) : ℚ) : ℚ) : ℝ)
  else 0

/-- The value at a positive rational number. -/
theorem size_coe {q : ℚ} (hq : 0 < q) :
    size q = ((min q (1 / (Encodable.encode q + 1) : ℚ) : ℚ) : ℝ) := by
  have h : ∃ p : ℚ, (p : ℝ) = q ∧ 0 < p := ⟨q, rfl, hq⟩
  have h1 : h.choose = q := by exact_mod_cast h.choose_spec.1
  rw [size, dite_eq_left h, h1]

/-- The value at all other points is zero. -/
theorem size_eq_zero {u : ℝ} (h : ¬∃ q : ℚ, (q : ℝ) = u ∧ 0 < q) : size u = 0 :=
  dite_eq_right h

/-- The value at a positive rational number is a positive rational number. -/
theorem exists_size_coe {q : ℚ} (hq : 0 < q) : ∃ p : ℚ, 0 < p ∧ size q = p :=
  ⟨_, lt_min hq (by positivity), size_coe hq⟩

/-- All values are nonnegative. -/
theorem size_nonneg (u : ℝ) : 0 ≤ size u := by
  by_cases h : ∃ q : ℚ, (q : ℝ) = u ∧ 0 < q
  · obtain ⟨q, rfl, hq⟩ := h
    obtain ⟨p, hp, h⟩ := exists_size_coe hq
    rw [h]
    exact_mod_cast hp.le
  · exact (size_eq_zero h).ge

/-- The value at a nonnegative number is at most this number. -/
theorem size_le {u : ℝ} (hu : 0 ≤ u) : size u ≤ u := by
  by_cases h : ∃ q : ℚ, (q : ℝ) = u ∧ 0 < q
  · obtain ⟨q, rfl, hq⟩ := h
    rw [size_coe hq]
    exact_mod_cast min_le_left _ _
  · exact (size_eq_zero h).trans_le hu

/-- Only finitely many intervals have at least a given positive length. -/
theorem finite_le_size {ε : ℝ} (hε : 0 < ε) : {u | ε ≤ size u}.Finite := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine Finite.subset (((finite_lt_nat n).preimage
    (Encodable.encode_injective (α := ℚ)).injOn).image fun q : ℚ ↦ (q : ℝ)) ?_
  intro u hu
  by_cases h : ∃ q : ℚ, (q : ℝ) = u ∧ 0 < q
  · obtain ⟨q, rfl, hq⟩ := h
    refine ⟨q, ?_, rfl⟩
    by_contra hnq
    have h1 : size q ≤ 1 / ((Encodable.encode q : ℝ) + 1) := by
      rw [size_coe hq]
      refine (Rat.cast_le.2 (min_le_right _ _)).trans_eq ?_
      push_cast
      rfl
    have h2 : (n : ℝ) ≤ Encodable.encode q := by exact_mod_cast not_lt.1 hnq
    have h3 : 1 / ((Encodable.encode q : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact absurd (hu.trans (h1.trans h3)) (not_le.2 hn)
  · exact absurd (hu.trans_eq (size_eq_zero h)) (not_le.2 hε)

/-- The sequences `t` in `[0, 1]` with `t (i + 1) ≤ size (t i)` for all `i`. -/
def Seqs : Type := {t : ℕ → ℝ // t 0 ≤ 1 ∧ ∀ i, 0 ≤ t i ∧ t (i + 1) ≤ size (t i)}

/-- The topology of pointwise convergence. -/
instance : TopologicalSpace Seqs := inferInstanceAs (TopologicalSpace (Subtype _))

/-- The inclusion into the space of all real sequences is an embedding. -/
theorem isEmbedding_val : IsEmbedding fun t : Seqs ↦ t.val := .subtypeVal

/-- The space is metrizable. -/
instance : MetrizableSpace Seqs := isEmbedding_val.metrizableSpace
/-- The space is second countable. -/
instance : SecondCountableTopology Seqs := isEmbedding_val.secondCountableTopology

namespace Seqs

/-- All coordinates are nonnegative. -/
theorem nonneg (t : Seqs) (i : ℕ) : 0 ≤ t.val i := (t.property.2 i).1

/-- The condition on successive coordinates. -/
theorem le_size (t : Seqs) (i : ℕ) : t.val (i + 1) ≤ size (t.val i) := (t.property.2 i).2

/-- The coordinates form a decreasing sequence. -/
theorem antitone (t : Seqs) : Antitone t.val :=
  antitone_nat_of_succ_le fun i ↦ (t.le_size i).trans (size_le (t.nonneg i))

/-- All coordinates are at most one. -/
theorem le_one (t : Seqs) (i : ℕ) : t.val i ≤ 1 := (t.antitone i.zero_le).trans t.property.1

/-- The coordinates are continuous. -/
theorem continuous_coord (i : ℕ) : Continuous fun t : Seqs ↦ t.val i :=
  (continuous_apply i).comp continuous_subtypeVal

/-- A coordinate that is followed by a nonzero coordinate is locally constant. -/
theorem eventually_eq {t : Seqs} {i : ℕ} (h : 0 < t.val (i + 1)) :
    ∀ᶠ s in 𝓝 t, s.val i = t.val i := by
  have hfin : ({u | t.val (i + 1) / 2 ≤ size u} \ {t.val i}).Finite :=
    (finite_le_size (half_pos h)).subset sdiff_subset
  filter_upwards [(continuous_coord i).continuousAt.preimage_mem_nhds
      (hfin.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl),
    (continuous_coord (i + 1)).continuousAt.preimage_mem_nhds (Ioi_mem_nhds (half_lt_self h))]
    with s hs hs'
  by_contra hne
  exact hs ⟨(le_of_lt hs').trans (s.le_size i), hne⟩

/-- The space is compact, since it is closed in a product of intervals. -/
instance : CompactSpace Seqs := by
  refine isCompact_iff_compactSpace.1 (?_ : IsCompact {t : ℕ → ℝ | t 0 ≤ 1 ∧
    ∀ i, 0 ≤ t i ∧ t (i + 1) ≤ size (t i)})
  refine (isCompact_univ_pi fun _ : ℕ ↦ isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
    ?_ fun t ht i _ ↦ ⟨nonneg ⟨t, ht⟩ i, le_one ⟨t, ht⟩ i⟩
  have h1 : ∀ i, IsClosed {t : ℕ → ℝ | t (i + 1) ≤ size (t i)} := by
    intro i
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro t (ht : ¬t (i + 1) ≤ size (t i))
    obtain ⟨ε, h1, h2⟩ := exists_between (not_le.1 ht)
    have hfin : ({u | ε ≤ size u} \ {t i}).Finite :=
      (finite_le_size ((size_nonneg _).trans_lt h1)).subset sdiff_subset
    filter_upwards [(continuous_apply i).continuousAt.preimage_mem_nhds
        (hfin.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl),
      (continuous_apply (i + 1)).continuousAt.preimage_mem_nhds (Ioi_mem_nhds h2)] with s hs hs'
    refine not_le.2 (lt_of_lt_of_le' hs' ?_)
    by_contra hn
    refine hs ⟨(not_le.1 hn).le, fun h : s i = t i ↦ ?_⟩
    rw [h] at hn
    exact hn h1.le
  simp only [ofPred_and, ofPred_forall]
  exact (isClosed_le (continuous_apply 0) continuous_const).inter <| isClosed_iInter fun i ↦
    (isClosed_le continuous_const (continuous_apply i)).inter (h1 i)

/-- The sequences that vanish after the index `n`. -/
def level (n : ℕ) : Set Seqs := {t | ∀ i, n < i → t.val i = 0}

/-- The sets `level n` are closed. -/
theorem isClosed_level (n : ℕ) : IsClosed (level n) := by
  simp only [level, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_coord i) continuous_const

/-- The sets `level n` increase with `n`. -/
theorem monotone_level : Monotone level := fun _ _ h _ ht i hi ↦ ht i (h.trans_lt hi)

/-- All coordinates after a zero are zero. -/
theorem eq_zero_of_le {t : Seqs} {i j : ℕ} (hij : i ≤ j) (h : t.val i = 0) : t.val j = 0 :=
  le_antisymm ((t.antitone hij).trans_eq h) (t.nonneg j)

/-- A sequence with a zero belongs to some set `level n`. -/
theorem mem_iUnion_level {t : Seqs} {i : ℕ} (h : t.val i = 0) : t ∈ ⋃ n, level n :=
  mem_iUnion.2 ⟨i, fun _ hj ↦ eq_zero_of_le hj.le h⟩

/-- The ends: all sequences without a zero. -/
def ends : Set Seqs := {t | ∀ i, 0 < t.val i}

/-- No end belongs to a set `level n`. -/
theorem disjoint_ends_level (n : ℕ) : Disjoint ends (level n) :=
  Set.disjoint_left.2 fun _ h h' ↦ (h (n + 1)).ne' (h' _ n.lt_succ_self)

/-- All points except the ends belong to some set `level n`. -/
theorem compl_ends : endsᶜ = ⋃ n, level n := by
  refine Subset.antisymm (fun t ht ↦ ?_) (iUnion_subset fun n ↦
    (disjoint_ends_level n).symm.subset_compl_right)
  rw [mem_compl_iff, ends, mem_ofPred_eq, not_forall] at ht
  obtain ⟨i, hi⟩ := ht
  exact mem_iUnion_level (le_antisymm (not_lt.1 hi) (t.nonneg i))

section Paths

/-- The factor by which the coordinate `i` is multiplied at the time `u`. -/
noncomputable def ramp (i : ℕ) (u : ℝ) : ℝ :=
  max 0 (min 1 ((1 / ((i : ℝ) + 2) - u) * (((i : ℝ) + 2) * (i + 3))))

/-- The factors are continuous. -/
theorem continuous_ramp (i : ℕ) : Continuous (ramp i) := by
  unfold ramp
  fun_prop

/-- The factors are nonnegative. -/
theorem ramp_nonneg (i : ℕ) (u : ℝ) : 0 ≤ ramp i u := le_max_left _ _

/-- The factors are at most one. -/
theorem ramp_le_one (i : ℕ) (u : ℝ) : ramp i u ≤ 1 := max_le zero_le_one (min_le_left _ _)

/-- The factor is one for small times. -/
theorem ramp_eq_one {i : ℕ} {u : ℝ} (hu : u ≤ 1 / ((i : ℝ) + 3)) : ramp i u = 1 := by
  have h : 1 ≤ (1 / ((i : ℝ) + 2) - u) * (((i : ℝ) + 2) * (i + 3)) := by
    have h1 : (1 / ((i : ℝ) + 2) - 1 / ((i : ℝ) + 3)) * (((i : ℝ) + 2) * (i + 3)) = 1 := by
      field_simp
      ring
    calc 1 = _ := h1.symm
      _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith) (by positivity)
  rw [ramp, min_eq_left h, max_eq_right zero_le_one]

/-- The factor is zero for large times. -/
theorem ramp_eq_zero {i : ℕ} {u : ℝ} (hu : 1 / ((i : ℝ) + 2) ≤ u) : ramp i u = 0 := by
  refine max_eq_left ((min_le_right _ _).trans ?_)
  exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity)

/-- The coordinates of the path that first moves the coordinates after `n` to zero, and then moves
the coordinate `n` to `c`. -/
noncomputable def pathCoord (s : ℕ → ℝ) (n : ℕ) (c u : ℝ) (i : ℕ) : ℝ :=
  if i < n then s i else if i = n then s n + max 0 (2 * u - 1) * (c - s n) else s i * ramp i u

/-- A value `c` that is possible for the coordinate `n` of a sequence which agrees with `s` at all
indices less than `n`. -/
def Fits (s : Seqs) (n : ℕ) (c : ℝ) : Prop := 0 ≤ c ∧ c ≤ 1 ∧ ∀ m, m + 1 = n → c ≤ size (s.val m)

/-- The coordinate `n` of `s` is possible. -/
theorem fits_self (s : Seqs) (n : ℕ) : Fits s n (s.val n) :=
  ⟨s.nonneg n, s.le_one n, fun m hm ↦ hm ▸ s.le_size m⟩

/-- The path. -/
noncomputable def pathPt (s : Seqs) (n : ℕ) {c : ℝ} (hc : Fits s n c) (u : unitInterval) : Seqs :=
  ⟨pathCoord s.val n c u, by
    have hu : max 0 (2 * (u : ℝ) - 1) ∈ Icc (0 : ℝ) 1 :=
      ⟨le_max_left _ _, max_le zero_le_one (by linarith [u.property.2])⟩
    have hconv : ∀ b, s.val n ≤ b → c ≤ b →
        s.val n + max 0 (2 * (u : ℝ) - 1) * (c - s.val n) ≤ b := fun b h1 h2 ↦ by
      nlinarith [hu.1, hu.2]
    have hn : 0 ≤ s.val n + max 0 (2 * (u : ℝ) - 1) * (c - s.val n) := by
      nlinarith [hu.1, hu.2, s.nonneg n, hc.1]
    refine ⟨?_, fun i ↦ ⟨?_, ?_⟩⟩
    · rcases n.eq_zero_or_pos with rfl | h
      · simpa [pathCoord] using hconv 1 (s.le_one 0) hc.2.1
      · simpa [pathCoord, h] using s.le_one 0
    · unfold pathCoord
      split_ifs
      exacts [s.nonneg i, hn, mul_nonneg (s.nonneg i) (ramp_nonneg _ _)]
    · rcases lt_trichotomy (i + 1) n with h | h | h
      · simpa [pathCoord, h, i.lt_succ_self.trans h] using s.le_size i
      · subst h
        simpa [pathCoord] using hconv _ (s.le_size i) (hc.2.2 i rfl)
      · have h1 : pathCoord s.val n c u (i + 1) = s.val (i + 1) * ramp (i + 1) u := by
          simp [pathCoord, h.not_gt, h.ne']
        rw [h1]
        rcases le_or_gt (1 / (((i + 1 : ℕ) : ℝ) + 2)) u with h' | h'
        · rw [ramp_eq_zero h', mul_zero]
          exact size_nonneg _
        · have h2 : pathCoord s.val n c u i = s.val i := by
            unfold pathCoord
            split_ifs with h3 h4
            · rfl
            · have : 1 / (((i + 1 : ℕ) : ℝ) + 2) ≤ 1 / 2 :=
                one_div_le_one_div_of_le two_pos (by push_cast; linarith [i.cast_nonneg (α := ℝ)])
              rw [max_eq_left (by linarith), zero_mul, add_zero, h4]
            · rw [ramp_eq_one, mul_one]
              refine h'.le.trans_eq ?_
              push_cast
              ring
          rw [h2]
          exact (mul_le_of_le_one_right (s.nonneg _) (ramp_le_one _ _)).trans (s.le_size i)⟩

variable {s : Seqs} {n : ℕ} {c : ℝ} (hc : Fits s n c)

/-- The path is continuous. -/
theorem continuous_pathPt : Continuous (pathPt s n hc) := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  change Continuous fun u : unitInterval ↦ pathCoord s.val n c u i
  unfold pathCoord
  have := continuous_ramp i
  split_ifs <;> fun_prop

/-- The path starts at `s`. -/
theorem pathPt_zero : pathPt s n hc 0 = s := by
  refine Subtype.ext (funext fun i ↦ ?_)
  change pathCoord s.val n c 0 i = _
  unfold pathCoord
  split_ifs with h1 h2
  · rfl
  · rw [max_eq_left (by norm_num), zero_mul, add_zero, h2]
  · rw [ramp_eq_one (by positivity), mul_one]

/-- The coordinates before `n` do not change. -/
theorem pathPt_of_lt {u : unitInterval} {i : ℕ} (h : i < n) :
    (pathPt s n hc u).val i = s.val i := by
  change pathCoord s.val n c u i = _
  simp [pathCoord, h]

/-- The coordinates after `n` do not become larger. -/
theorem pathPt_le {u : unitInterval} {i : ℕ} (h : n < i) :
    (pathPt s n hc u).val i ≤ s.val i := by
  change pathCoord s.val n c u i ≤ _
  simpa [pathCoord, h.not_gt, h.ne'] using
    mul_le_of_le_one_right (s.nonneg i) (ramp_le_one i u)

/-- The coordinate `n` stays between its value and `c`. -/
theorem abs_pathPt_sub_le {u : unitInterval} :
    |(pathPt s n hc u).val n - c| ≤ |s.val n - c| := by
  have h1 : (pathPt s n hc u).val n = s.val n + max 0 (2 * (u : ℝ) - 1) * (c - s.val n) := by
    change pathCoord s.val n c u n = _
    simp [pathCoord]
  have hu : max 0 (2 * (u : ℝ) - 1) ∈ Icc (0 : ℝ) 1 :=
    ⟨le_max_left _ _, max_le zero_le_one (by linarith [u.property.2])⟩
  rw [h1, show s.val n + max 0 (2 * (u : ℝ) - 1) * (c - s.val n) - c =
    (1 - max 0 (2 * (u : ℝ) - 1)) * (s.val n - c) by ring, abs_mul,
    abs_of_nonneg (sub_nonneg.2 hu.2)]
  exact mul_le_of_le_one_left (abs_nonneg _) (by linarith [hu.1])

/-- All points of the path except its starting point have a zero. -/
theorem pathPt_notMem_ends {u : unitInterval} (hu : u ≠ 0) : pathPt s n hc u ∉ ends := by
  have h0 : 0 < (u : ℝ) := u.property.1.lt_of_ne fun h ↦ hu (Subtype.ext h.symm)
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt h0
  intro h
  have h1 : pathCoord s.val n c u (n + m + 1) = 0 := by
    have h2 : 1 / (((n + m + 1 : ℕ) : ℝ) + 2) ≤ u := by
      refine (one_div_le_one_div_of_le (by positivity) ?_).trans hm.le
      push_cast
      linarith [n.cast_nonneg (α := ℝ)]
    simp only [pathCoord]
    rw [ite_eq_right (by omega), ite_eq_right (by omega), ramp_eq_zero h2, mul_zero]
  exact (h (n + m + 1)).ne' h1

/-- The end point of the path. -/
theorem pathPt_one : (pathPt s n hc 1).val = fun i ↦ if i < n then s.val i else
    if i = n then c else 0 := by
  refine funext fun i ↦ ?_
  change pathCoord s.val n c 1 i = _
  unfold pathCoord
  split_ifs with h1 h2
  · rfl
  · norm_num
  · rw [ramp_eq_zero, mul_zero]
    rw [div_le_one (by positivity)]
    linarith [i.cast_nonneg (α := ℝ)]

end Paths

/-- The sequence `t` up to the index `n`, and zero afterwards. -/
noncomputable def cutOff (t : Seqs) (n : ℕ) : Seqs := pathPt t n (fits_self t n) 1

/-- The basic neighbourhoods of `t`. -/
def nbhd (t : Seqs) (n : ℕ) (ε η : ℝ) : Set Seqs :=
  {s | (∀ i < n, s.val i = t.val i) ∧ |s.val n - t.val n| < ε ∧ s.val (n + 1) < η}

/-- The basic neighbourhoods are open. -/
theorem isOpen_nbhd {t : Seqs} {n : ℕ} {ε η : ℝ} (h : n = 0 ∨ ε ≤ t.val n) :
    IsOpen (nbhd t n ε η) := by
  refine isOpen_iff_mem_nhds.2 fun s hs ↦ ?_
  have h1 : ∀ᶠ r in 𝓝 s, ∀ i ∈ Finset.range n, r.val i = s.val i := by
    refine (Finset.eventually_all _).2 fun i hi ↦ eventually_eq ?_
    rw [Finset.mem_range] at hi
    refine lt_of_lt_of_le ?_ (s.antitone (Nat.succ_le_of_lt hi))
    have := (abs_lt.1 hs.2.1).1
    rcases h with h | h
    · omega
    · linarith
  filter_upwards [h1, (isOpen_lt (((continuous_coord n).sub continuous_const).abs)
    continuous_const).mem_nhds hs.2.1, (isOpen_lt (continuous_coord (n + 1))
    continuous_const).mem_nhds hs.2.2] with r h1 h2 h3
  exact ⟨fun i hi ↦ (h1 i (Finset.mem_range.2 hi)).trans (hs.1 i hi), h2, h3⟩

/-- The basic neighbourhoods of `t` contain `t`. -/
theorem mem_nbhd {t : Seqs} {n : ℕ} {ε η : ℝ} (hε : 0 < ε) (hη : t.val (n + 1) < η) :
    t ∈ nbhd t n ε η := ⟨fun _ _ ↦ rfl, by simpa using hε, hη⟩

/-- The basic neighbourhoods form a neighbourhood base. -/
theorem exists_nbhd_subset {t : Seqs} {U : Set Seqs} (hU : U ∈ 𝓝 t) :
    ∃ n ε η, 0 < ε ∧ 0 < η ∧ t.val (n + 1) < η ∧ (n = 0 ∨ ε ≤ t.val n) ∧ nbhd t n ε η ⊆ U := by
  obtain ⟨V, hV, hVU⟩ := mem_nhds_induced _ _ _ |>.1 hU
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨F, hF, A, hA, hAV⟩ := hV
  have hδ : ∀ i, ∃ δ > 0, Metric.ball (t.val i) δ ⊆ A i := fun i ↦ Metric.mem_nhds_iff.1 (hA i)
  choose δ hδ hδA using hδ
  obtain ⟨d, hd, hdF⟩ : ∃ d > 0, ∀ i ∈ F, d ≤ δ i := by
    rcases F.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, one_pos, by simp⟩
    · obtain ⟨i, -, hi⟩ := F.exists_min_image δ hF hne
      exact ⟨δ i, hδ i, hi⟩
  obtain ⟨N, hN⟩ := hF.bddAbove
  have key : ∀ s : Seqs, (∀ i ≤ N, |s.val i - t.val i| < d) → s ∈ U := fun s hs ↦
    hVU (hAV fun i hi ↦ hδA i ((hs i (hN hi)).trans_le (hdF i hi)))
  by_cases h : 0 < t.val (N + 1)
  · refine ⟨N + 1, t.val (N + 1), 2, h, two_pos, (t.le_one _).trans_lt one_lt_two,
      .inr le_rfl, fun s hs ↦ key s fun i hi ↦ ?_⟩
    rw [hs.1 i (Nat.lt_succ_of_le hi), sub_self, abs_zero]
    exact hd
  · have hex : ∃ i, t.val (i + 1) = 0 := ⟨N, le_antisymm (not_lt.1 h) (t.nonneg _)⟩
    classical
    let n := Nat.find hex
    have hn : t.val (n + 1) = 0 := Nat.find_spec hex
    have hpos : n = 0 ∨ 0 < t.val n := by
      rcases Nat.eq_zero_or_pos n with h0 | h0
      · exact .inl h0
      · refine .inr ((t.nonneg n).lt_of_ne fun h' ↦ ?_)
        obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h0.ne'
        exact Nat.find_min hex (show m < n by omega) (by rw [← Nat.succ_eq_add_one, ← hm, ← h'])
    have hsub : ∀ ε ≤ d, nbhd t n ε d ⊆ U := by
      refine fun ε hε s hs ↦ key s fun i hi ↦ ?_
      rcases lt_trichotomy i n with h' | rfl | h'
      · rw [hs.1 i h', sub_self, abs_zero]
        exact hd
      · exact hs.2.1.trans_le hε
      · rw [eq_zero_of_le h' hn, sub_zero, abs_of_nonneg (s.nonneg i)]
        exact (s.antitone h').trans_lt hs.2.2
    rcases hpos with h0 | h0
    · exact ⟨n, d, d, hd, hd, hn.trans_lt hd, .inl h0, hsub d le_rfl⟩
    · exact ⟨n, min d (t.val n), d, lt_min hd h0, hd, hn.trans_lt hd, .inr (min_le_right _ _),
        hsub _ (min_le_left _ _)⟩

/-- A point of a basic neighbourhood is joined to the point `cutOff t n` in it. -/
theorem exists_path {t s : Seqs} {n : ℕ} {ε η : ℝ} (hs : s ∈ nbhd t n ε η) :
    ∃ γ : Path s (cutOff t n), ∀ u, γ u ∈ nbhd t n ε η ∧ (u ≠ 0 → γ u ∉ ends) ∧
      ∀ m, n ≤ m → s ∈ level m → γ u ∈ level m := by
  have hc : Fits s n (t.val n) := by
    refine ⟨t.nonneg n, t.le_one n, fun m hm ↦ ?_⟩
    rw [hs.1 m (by omega)]
    exact (fits_self t n).2.2 m hm
  refine ⟨⟨⟨pathPt s n hc, continuous_pathPt hc⟩, pathPt_zero hc, ?_⟩,
    fun u ↦ ⟨⟨fun i hi ↦ ?_, ?_, ?_⟩, pathPt_notMem_ends hc, fun m hm h i hi ↦ ?_⟩⟩
  · refine Subtype.ext ?_
    change (pathPt s n hc 1).val = (pathPt t n (fits_self t n) 1).val
    rw [pathPt_one, pathPt_one]
    refine funext fun i ↦ ?_
    split_ifs with h1
    exacts [hs.1 i h1, rfl, rfl]
  · exact (pathPt_of_lt hc hi).trans (hs.1 i hi)
  · exact (abs_pathPt_sub_le hc).trans_lt hs.2.1
  · exact (pathPt_le hc n.lt_succ_self).trans_lt hs.2.2
  · exact le_antisymm ((pathPt_le hc (hm.trans_lt hi)).trans_eq (h i hi))
      ((pathPt s n hc u).nonneg i)

/-- The sequence `cutOff t n` vanishes after `n`. -/
theorem cutOff_mem_level (t : Seqs) (n : ℕ) : cutOff t n ∈ level n := fun i hi ↦ by
  rw [cutOff, pathPt_one]
  simp [hi.not_gt, hi.ne']

/-- The sequence `cutOff t n` belongs to the basic neighbourhoods of `t` given by `n`. -/
theorem cutOff_mem_nbhd {t : Seqs} {n : ℕ} {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    cutOff t n ∈ nbhd t n ε η := by
  refine ⟨fun i hi ↦ ?_, ?_, ?_⟩ <;> rw [cutOff, pathPt_one]
  · simp [hi]
  · simpa using hε
  · simpa using hη

/-- The sequences with a zero are dense. -/
theorem dense_iUnion_level : Dense (⋃ n, level n) := by
  refine dense_iff_inter_open.2 fun U hU ⟨t, ht⟩ ↦ ?_
  obtain ⟨n, ε, η, hε, hη, -, -, h⟩ := exists_nbhd_subset (hU.mem_nhds ht)
  exact ⟨_, h (cutOff_mem_nbhd hε hη), mem_iUnion.2 ⟨n, cutOff_mem_level t n⟩⟩

/-- The constant sequence `0`. -/
noncomputable def zero : Seqs := ⟨fun _ ↦ 0, zero_le_one, fun _ ↦ ⟨le_rfl, size_nonneg _⟩⟩

/-- Every value in `[0, 1]` is possible for the first coordinate. -/
theorem fits_zero {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) : Fits zero 0 u :=
  ⟨hu.1, hu.2, fun m hm ↦ (m.succ_ne_zero hm).elim⟩

/-- The sequence with the first value `u` that is zero afterwards. -/
noncomputable def single (u : ℝ) (hu : u ∈ Icc (0 : ℝ) 1) : Seqs :=
  pathPt zero 0 (fits_zero hu) 1

/-- The first value of `single u`. -/
theorem single_val_zero {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) : (single u hu).val 0 = u := by
  rw [single, pathPt_one]
  simp

/-- The sequence `single u` vanishes after the index `0`. -/
theorem single_mem_level {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) : single u hu ∈ level 0 := fun i hi ↦ by
  rw [single, pathPt_one]
  simp [hi.ne']

/-- The whole space is a basic neighbourhood of the constant sequence `0`. -/
theorem nbhd_zero : nbhd zero 0 2 2 = univ := by
  refine eq_univ_of_forall fun s ↦ ⟨fun i hi ↦ (i.not_lt_zero hi).elim, ?_,
    (s.le_one _).trans_lt one_lt_two⟩
  rw [show zero.val 0 = 0 from rfl, sub_zero, abs_of_nonneg (s.nonneg 0)]
  exact (s.le_one 0).trans_lt one_lt_two

/-- The sets `level n` are connected. -/
theorem isPreconnected_level (n : ℕ) : IsPreconnected (level n) := by
  refine isPreconnected_of_forall (cutOff zero 0) fun s hs ↦ ?_
  obtain ⟨γ, hγ⟩ := exists_path (t := zero) (s := s) (nbhd_zero.symm.subset (mem_univ s))
  refine ⟨range γ, ?_, ⟨1, γ.target⟩, ⟨0, γ.source⟩, isPreconnected_range γ.continuous⟩
  rintro _ ⟨u, rfl⟩
  exact (hγ u).2.2 n n.zero_le hs

/-- Every nonempty open set contains infinitely many ends. -/
theorem infinite_inter_ends {U : Set Seqs} (hU : IsOpen U) (hne : U.Nonempty) :
    (U ∩ ends).Infinite := by
  obtain ⟨t, ht⟩ := hne
  obtain ⟨n, ε, η, hε, hη, -, hn, h⟩ := exists_nbhd_subset (hU.mem_nhds ht)
  -- the sequence with the value `q` at `n` and the largest possible values afterwards
  let g : ℚ → ℕ → ℝ := fun q i ↦ if i < n then t.val i else size^[i - n] q
  have hrat : ∀ q : ℚ, 0 < q → ∀ k, ∃ p : ℚ, 0 < p ∧ size^[k] q = p := by
    intro q hq k
    induction k with
    | zero => exact ⟨q, hq, rfl⟩
    | succ k ih =>
      obtain ⟨p, hp, h⟩ := ih
      rw [Function.iterate_succ_apply', h]
      exact exists_size_coe hp
  obtain ⟨a, b, hab, hI⟩ : ∃ a b : ℝ, a < b ∧ ∀ q : ℚ, (q : ℝ) ∈ Ioo a b →
      0 < q ∧ Fits t n q ∧ |(q : ℝ) - t.val n| < ε := by
    rcases (t.nonneg n).eq_or_lt with h0 | h0
    · refine ⟨0, min 1 ε, lt_min one_pos hε, fun q hq ↦ ⟨by exact_mod_cast hq.1,
        ⟨hq.1.le, hq.2.le.trans (min_le_left _ _), fun m hm ↦ ?_⟩, ?_⟩⟩
      · rcases hn with hn | hn
        · omega
        · linarith
      · rw [← h0, sub_zero, abs_of_pos hq.1]
        exact hq.2.trans_le (min_le_right _ _)
    · refine ⟨max 0 (t.val n - ε), t.val n, max_lt h0 (by linarith), fun q hq ↦ ?_⟩
      have h1 := (le_max_left _ _).trans_lt hq.1
      have h2 := (le_max_right _ _).trans_lt hq.1
      refine ⟨by exact_mod_cast h1, ⟨h1.le, hq.2.le.trans (t.le_one n), fun m hm ↦
        hq.2.le.trans ((fits_self t n).2.2 m hm)⟩, ?_⟩
      rw [abs_sub_comm, abs_of_pos (sub_pos.2 hq.2)]
      linarith
  have hS : ({q : ℚ | (q : ℝ) ∈ Ioo a b} \ {q : ℚ | η ≤ size q}).Infinite := by
    refine Infinite.sdiff ?_ ?_
    · intro hf
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hab
      obtain ⟨p, ⟨hp1, hp2⟩, hp⟩ := hf.exists_maximal ⟨q, hq1, hq2⟩
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hp2
      exact absurd (hp ⟨hp1.trans hr1, hr2⟩ (by exact_mod_cast hr1.le))
        (not_le.2 (by exact_mod_cast hr1))
    · exact (finite_le_size hη).preimage Rat.cast_injective.injOn
  have hmem : ∀ q : ℚ, (q : ℝ) ∈ Ioo a b → g q 0 ≤ 1 ∧ ∀ i, 0 ≤ g q i ∧
      g q (i + 1) ≤ size (g q i) := by
    intro q hq
    obtain ⟨hq0, hfit, -⟩ := hI q hq
    refine ⟨?_, fun i ↦ ⟨?_, ?_⟩⟩
    · rcases n.eq_zero_or_pos with h0 | h0
      · simpa [g, h0] using hfit.2.1
      · simpa [g, h0] using t.le_one 0
    · simp only [g]
      split_ifs
      · exact t.nonneg i
      · obtain ⟨p, hp, h⟩ := hrat q hq0 (i - n)
        rw [h]
        exact_mod_cast hp.le
    · rcases lt_trichotomy (i + 1) n with h' | h' | h'
      · simpa [g, h', i.lt_succ_self.trans h'] using t.le_size i
      · have : i < n := by omega
        simpa [g, h', this] using hfit.2.2 i h'
      · have h1 : ¬i + 1 < n := h'.not_gt
        have h2 : ¬i < n := by omega
        have h3 : i + 1 - n = (i - n) + 1 := by omega
        simp only [g, h1, h2, ite_false, h3, Function.iterate_succ_apply']
        exact le_rfl
  let F : ℚ → Seqs := fun q ↦
    open Classical in if hq : (q : ℝ) ∈ Ioo a b then ⟨g q, hmem q hq⟩ else zero
  have hF : ∀ q : ℚ, (q : ℝ) ∈ Ioo a b → (F q).val = g q := fun q hq ↦ by
    exact congrArg Subtype.val (dite_eq_left hq)
  refine (hS.image (f := F) ?_).mono ?_
  · intro p hp q hq hpq
    have h1 := congrArg (fun s : Seqs ↦ s.val n) hpq
    simp only [hF p hp.1, hF q hq.1, g, lt_irrefl, ite_false, Nat.sub_self,
      Function.iterate_zero, id] at h1
    exact_mod_cast h1
  · rintro _ ⟨q, ⟨hq, hqη⟩, rfl⟩
    obtain ⟨hq0, -, hqε⟩ := hI q hq
    refine ⟨h ⟨fun i hi ↦ ?_, ?_, ?_⟩, fun i ↦ ?_⟩ <;> rw [hF q hq]
    · simp [g, hi]
    · simpa [g] using hqε
    · simpa [g] using not_le.1 hqη
    · simp only [g]
      split_ifs with hi
      · refine lt_of_lt_of_le ?_ (t.antitone hi.le)
        rcases hn with hn | hn
        · omega
        · linarith
      · obtain ⟨p, hp, h⟩ := hrat q hq0 (i - n)
        rw [h]
        exact_mod_cast hp

/-- The space is of second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set Seqs) :=
  not_isMeagre_of_isOpen isOpen_univ ⟨zero, mem_univ _⟩

/-- A countable set of ends is meagre. -/
theorem isMeagre_of_countable {D : Set Seqs} (hD : D.Countable) (h : D ⊆ ends) : IsMeagre D := by
  rw [← biUnion_of_singleton D]
  refine isMeagre_biUnion hD fun a ha ↦ IsNowhereDense.isMeagre ?_
  rw [isClosed_singleton.isNowhereDense_iff]
  by_contra hne
  obtain ⟨b, hb, hb'⟩ := dense_iUnion_level.inter_open_nonempty _ isOpen_interior
    (ne_empty_iff_nonempty.1 hne)
  obtain rfl : b = a := interior_subset hb
  rw [← compl_ends] at hb'
  exact hb' (h ha)

/-- The sequences with finitely many nonzero values, all of which are rational or differ from
`√2` by a rational number, form a countable dispersion set. -/
instance : HasCountableDispersionSet Seqs := by
  let R : Set ℝ := range (fun q : ℚ ↦ (q : ℝ)) ∪ range fun q : ℚ ↦ Real.sqrt 2 + q
  have hR : R.Countable := (countable_range _).union (countable_range _)
  refine ⟨⟨{t | (∀ i, t.val i ∈ R) ∧ ∃ n, t ∈ level n}, ?_, ?_⟩⟩
  · have : {t : Seqs | (∀ i, t.val i ∈ R) ∧ ∃ n, t ∈ level n} =
        ⋃ n, {t | (∀ i, t.val i ∈ R) ∧ t ∈ level n} := by
      ext t
      simp
    rw [this]
    refine countable_iUnion fun n ↦ ?_
    have : Countable R := hR.to_subtype
    refine MapsTo.countable_of_injOn (f := fun (t : Seqs) (i : Fin (n + 1)) ↦ t.val i)
      (t := univ.pi fun _ ↦ R) (fun t ht i _ ↦ ht.1 i) ?_ (countable_univ_pi fun _ ↦ hR)
    intro s hs t ht h
    refine Subtype.ext (funext fun i ↦ ?_)
    rcases lt_or_ge i (n + 1) with hi | hi
    · exact congrFun h ⟨i, hi⟩
    · rw [hs.2 i hi, ht.2 i hi]
  · intro S hS hSc
    have key : ∀ i, ∀ p ∈ S, ∀ q ∈ S, ¬p.val i < q.val i := by
      intro i p hp q hq hlt
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (sub_lt_sub_right hlt (Real.sqrt 2))
      obtain ⟨w, hw, hwi⟩ := (hSc.image _ (continuous_coord i).continuousOn).Icc_subset
        ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
        (show Real.sqrt 2 + r ∈ Icc (p.val i) (q.val i) from ⟨by linarith, by linarith⟩)
      have hirr : ¬∃ q : ℚ, (q : ℝ) = Real.sqrt 2 + r ∧ 0 < q := by
        rintro ⟨q, hq, -⟩
        exact irrational_sqrt_two ⟨q - r, by push_cast; linarith⟩
      have hw0 : w.val (i + 1) = 0 :=
        le_antisymm ((w.le_size i).trans_eq (by
          rw [show w.val i = _ from hwi, size_eq_zero hirr])) (w.nonneg _)
      refine hS hw ⟨fun j ↦ ?_, i, fun j hj ↦ eq_zero_of_le hj hw0⟩
      rcases lt_trichotomy j i with hj | rfl | hj
      · have h1 : 0 < size (w.val j) := by
          refine lt_of_lt_of_le ?_ (w.le_size j)
          refine lt_of_lt_of_le ?_ (w.antitone hj)
          rw [show w.val i = _ from hwi]
          have := p.nonneg i
          linarith
        by_contra h2
        exact h1.ne' (size_eq_zero fun ⟨q, hq, _⟩ ↦ h2 (.inl ⟨q, hq⟩))
      · exact .inr ⟨r, hwi.symm⟩
      · exact .inl ⟨0, (Rat.cast_zero (α := ℝ)).trans (eq_zero_of_le hj hw0).symm⟩
    exact fun p hp q hq ↦ Subtype.ext (funext fun i ↦
      le_antisymm (not_lt.1 (key i q hq p hp)) (not_lt.1 (key i p hp q hq)))

end Seqs

end TopologyByExample.BranchingSequences
