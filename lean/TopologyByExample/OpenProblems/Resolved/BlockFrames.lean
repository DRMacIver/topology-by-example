/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockMoves
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Frames in a tree of blocks

A frame in the tree of blocks `Y` is an injective map `π : P → Y` together with countably many
disjoint clopen copies `e i '' Y` of `Y` which cover the complement of `π '' P`, such that `e i z`
is close to `π p` if `ang z` is close to `p` and `i` is outside a large finite set. So all frames
describe `Y` as the same compactification of a countable sum of copies of `Y`, and any two frames
are carried to each other by a homeomorphism of `Y`.

The slice of the base over the point `0` of the Cantor set has a frame such that each map `e i`
changes `ang` by a small number which tends to zero. As a first application, homeomorphisms of `P`
which are uniform limits of elements of `G` extend from this slice to homeomorphisms of `Y`, with
control of `ang`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BlockTree

/-! ### Self-embeddings of the Cantor set -/

/-- The point `0` of the Cantor set. -/
@[expose] def zero : Seq := fun _ ↦ false

/-- Write `n` zeros in front of a sequence. -/
@[expose] def pre (n : ℕ) (t : Seq) : Seq := fun i ↦ if i < n then false else t (i - n)

/-- Write `n` zeros and then the digit `b` in front of a sequence. -/
@[expose] def hit (n : ℕ) (b : Bool) (t : Seq) : Seq :=
  fun i ↦ if i < n then false else if i = n then b else t (i - (n + 1))

theorem continuous_pre (n : ℕ) : Continuous (pre n) := continuous_pi fun i ↦ by
  by_cases h : i < n
  · simp only [pre, h, ite_true]
    exact continuous_const
  · simp only [pre, h, ite_false]
    exact continuous_apply _

theorem continuous_hit (n : ℕ) (b : Bool) : Continuous (hit n b) := continuous_pi fun i ↦ by
  by_cases h : i < n
  · simp only [hit, h, ite_true]
    exact continuous_const
  · by_cases h' : i = n
    · simp only [hit, h', lt_irrefl, ite_true, ite_false]
      exact continuous_const
    · simp only [hit, h, h', ite_false]
      exact continuous_apply _

theorem pre_injective (n : ℕ) : Function.Injective (pre n) := fun t t' h ↦ funext fun i ↦ by
  simpa [pre] using congrFun h (i + n)

theorem hit_injective (n : ℕ) (b : Bool) : Function.Injective (hit n b) :=
  fun t t' h ↦ funext fun i ↦ by
    have h1 := congrFun h (i + (n + 1))
    simpa [hit, show ¬ i + (n + 1) < n by omega, show i + (n + 1) ≠ n by omega] using h1

theorem pre_zero (n : ℕ) : pre n zero = zero := funext fun i ↦ by simp [pre, zero]

theorem hit_zero (n : ℕ) : hit n false zero = zero := funext fun i ↦ by simp [hit, zero]

theorem mem_range_pre {n : ℕ} {s : Seq} : s ∈ range (pre n) ↔ ∀ i < n, s i = false := by
  constructor
  · rintro ⟨t, rfl⟩ i hi
    simp [pre, hi]
  · intro h
    refine ⟨fun i ↦ s (i + n), funext fun i ↦ ?_⟩
    by_cases hi : i < n
    · simp [pre, hi, h i hi]
    · simp [pre, hi, Nat.sub_add_cancel (not_lt.1 hi)]

theorem mem_range_hit {n : ℕ} {b : Bool} {s : Seq} :
    s ∈ range (hit n b) ↔ (∀ i < n, s i = false) ∧ s n = b := by
  constructor
  · rintro ⟨t, rfl⟩
    exact ⟨fun i hi ↦ by simp [hit, hi], by simp [hit]⟩
  · rintro ⟨h, h'⟩
    refine ⟨fun i ↦ s (i + (n + 1)), funext fun i ↦ ?_⟩
    rcases lt_trichotomy i n with hi | rfl | hi
    · simp [hit, hi, h i hi]
    · simp [hit, h']
    · simp only [hit, hi.not_gt, hi.ne', ite_false]
      rw [Nat.sub_add_cancel hi]

theorem isOpen_range_pre (n : ℕ) : IsOpen (range (pre n)) := by
  have : range (pre n) = ⋂ i ∈ Iio n, {s : Seq | s i = false} := by
    ext s
    rw [mem_range_pre]
    simp
  rw [this]
  exact (finite_Iio n).isOpen_biInter fun i _ ↦
    (isOpen_discrete ({false} : Set Bool)).preimage
      (continuous_apply i : Continuous fun s : Seq ↦ s i)

theorem isOpen_range_hit (n : ℕ) (b : Bool) : IsOpen (range (hit n b)) := by
  have : range (hit n b) = range (pre n) ∩ {s : Seq | s n = b} := by
    ext s
    rw [mem_range_hit, mem_inter_iff, mem_range_pre, mem_ofPred_eq]
  rw [this]
  exact (isOpen_range_pre n).inter ((isOpen_discrete ({b} : Set Bool)).preimage
    (continuous_apply n : Continuous fun s : Seq ↦ s n))

theorem exists_mem_range_hit {s : Seq} (h : s ≠ zero) : ∃ n, s ∈ range (hit n true) := by
  classical
  have h1 : ∃ n, s n = true := by
    by_contra! h1
    exact h (funext fun n ↦ by simpa [zero] using h1 n)
  refine ⟨Nat.find h1, mem_range_hit.2 ⟨fun i hi ↦ ?_, Nat.find_spec h1⟩⟩
  simpa using Nat.find_min h1 hi

theorem hit_range_inj {s : Seq} {n m : ℕ} (hn : s ∈ range (hit n true))
    (hm : s ∈ range (hit m true)) : n = m := by
  rw [mem_range_hit] at hn hm
  rcases lt_trichotomy n m with h | h | h
  · exact absurd (hm.1 n h) (by simp [hn.2])
  · exact h
  · exact absurd (hn.1 m h) (by simp [hm.2])

theorem zero_notMem_range_hit (n : ℕ) : zero ∉ range (hit n true) := fun h ↦ by
  have := (mem_range_hit.1 h).2
  simp [zero] at this

/-- Every countable index set carries positive numbers which are small and tend to zero. -/
theorem exists_err (I : Type) [Countable I] {ε : ℝ} (hε : 0 < ε) :
    ∃ r : I → ℝ, (∀ i, 0 < r i) ∧ (∀ i, r i ≤ ε) ∧ ∀ δ > 0, {i | δ ≤ r i}.Finite := by
  obtain ⟨f, hf⟩ := exists_injective_nat I
  refine ⟨fun i ↦ ε / (f i + 1), fun i ↦ by positivity, fun i ↦ ?_, fun δ hδ ↦ ?_⟩
  · exact div_le_self hε.le (by linarith [(f i).cast_nonneg (α := ℝ)])
  · obtain ⟨n, hn⟩ := exists_nat_gt (ε / δ)
    refine ((finite_Iio n).preimage hf.injOn).subset fun i hi ↦ ?_
    have h1 : δ ≤ ε / (f i + 1) := hi
    rw [le_div_iff₀ (by positivity)] at h1
    rw [div_lt_iff₀ hδ] at hn
    have h2 : (f i : ℝ) < n := by
      by_contra! h2
      nlinarith
    exact_mod_cast h2

namespace Dat

variable {P G : Type} [MetricSpace P] [Group G] {D : Dat P G} {I : Type}

/-- A frame. -/
structure IsFrame (π : P → D.Tree) (e : I → D.Tree → D.Tree) : Prop where
  continuous : ∀ i, Continuous (e i)
  injective : ∀ i, Function.Injective (e i)
  isOpen_range : ∀ i, IsOpen (range (e i))
  disjoint : ∀ i i' z z', e i z = e i' z' → i = i'
  cover : ∀ y, (∃ p, y = π p) ∨ ∃ i z, y = e i z
  injective_core : Function.Injective π
  ne : ∀ p i z, π p ≠ e i z
  lim : ∀ p, ∀ O ∈ 𝓝 (π p), ∃ J : Set I, J.Finite ∧ ∃ V ∈ 𝓝 p,
    (∀ i ∉ J, ∀ z, ang z ∈ V → e i z ∈ O) ∧ ∀ p' ∈ V, π p' ∈ O

/-- A frame at the slice over `0` with small errors. -/
structure IsStd (ε : ℝ) (e : I → D.Tree → D.Tree) : Prop extends
    IsFrame (fun p ↦ D.base (zero, p)) e where
  err : ∃ r : I → ℝ, (∀ δ > 0, {i | δ ≤ r i}.Finite) ∧ (∀ i, r i ≤ ε) ∧
    ∀ i z, dist (ang (e i z)) (ang z) ≤ r i

private theorem isClosed_range_of [CompactSpace P] {f : D.Tree → D.Tree} (h : Continuous f) :
    IsClosed (range f) := (isCompact_range h).isClosed

/-- Points near a point of the slice over `0` lie in late pieces of the frame. -/
theorem IsStd.exists_nhds [CompactSpace P] {ε : ℝ} {e : I → D.Tree → D.Tree} (h : IsStd ε e)
    (p : P) {J : Set I} (hJ : J.Finite) {V : Set P} (hV : V ∈ 𝓝 p) :
    ∃ O ∈ 𝓝 (D.base (zero, p)), (∀ i z, e i z ∈ O → i ∉ J ∧ ang z ∈ V) ∧
      ∀ p', D.base (zero, p') ∈ O → p' ∈ V := by
  obtain ⟨r, hr, -, hr'⟩ := h.err
  obtain ⟨δ, hδ, hδV⟩ := Metric.mem_nhds_iff.1 hV
  have hJ' := hJ.union (hr (δ / 2) (half_pos hδ))
  refine ⟨ang ⁻¹' Metric.ball p (δ / 2) ∩ ⋂ i ∈ J ∪ {i | δ / 2 ≤ r i}, (range (e i))ᶜ,
    inter_mem ?_ ?_, ?_, ?_⟩
  · refine continuous_ang.continuousAt.preimage_mem_nhds ?_
    rw [ang_base]
    exact Metric.ball_mem_nhds _ (half_pos hδ)
  · refine (hJ'.isOpen_biInter fun i _ ↦
      (isClosed_range_of (h.continuous i)).isOpen_compl).mem_nhds ?_
    simp only [mem_iInter]
    rintro i _ ⟨z, hz⟩
    exact h.ne p i z hz.symm
  · rintro i z ⟨h1, h2⟩
    simp only [mem_iInter] at h2
    have h3 : i ∉ J ∪ {i | δ / 2 ≤ r i} := fun h3 ↦ h2 i h3 ⟨z, rfl⟩
    refine ⟨fun h4 ↦ h3 (.inl h4), hδV ?_⟩
    have h4 : r i < δ / 2 := not_le.1 fun h4 ↦ h3 (.inr h4)
    have h5 : dist (ang (e i z)) p < δ / 2 := h1
    have h6 := hr' i z
    have h7 := dist_triangle_left (ang z) p (ang (e i z))
    exact Metric.mem_ball.2 (by linarith)
  · rintro p' ⟨h1, -⟩
    rw [mem_preimage, ang_base] at h1
    exact hδV (Metric.ball_subset_ball (by linarith) h1)

/-- Two frames are carried to each other by a homeomorphism. -/
theorem IsStd.exists_homeo [CompactSpace P] {ε : ℝ} {e : I → D.Tree → D.Tree} (h : IsStd ε e)
    {π : P → D.Tree} {f : I → D.Tree → D.Tree} (h' : IsFrame π f) :
    ∃ H : D.Tree ≃ₜ D.Tree, (∀ p, H (D.base (zero, p)) = π p) ∧ ∀ i z, H (e i z) = f i z := by
  have h1 (y : D.Tree) : ∃ y', (∀ p, y = D.base (zero, p) → y' = π p) ∧
      ∀ i z, y = e i z → y' = f i z := by
    rcases h.cover y with ⟨p, rfl⟩ | ⟨i, z, rfl⟩
    · exact ⟨π p, fun p' hp ↦ by rw [h.injective_core hp], fun i z hz ↦ absurd hz (h.ne p i z)⟩
    · refine ⟨f i z, fun p hp ↦ absurd hp.symm (h.ne p i z), fun i' z' hz ↦ ?_⟩
      obtain rfl := h.disjoint _ _ _ _ hz
      rw [h.injective i hz]
  choose H hb hp using h1
  replace hb (p : P) : H (D.base (zero, p)) = π p := hb _ p rfl
  replace hp (i : I) (z : D.Tree) : H (e i z) = f i z := hp _ i z rfl
  have hinj : Function.Injective H := by
    intro y y' hy
    rcases h.cover y with ⟨p, rfl⟩ | ⟨i, z, rfl⟩ <;>
      rcases h.cover y' with ⟨p', rfl⟩ | ⟨i', z', rfl⟩ <;> simp only [hb, hp] at hy
    · rw [h'.injective_core hy]
    · exact absurd hy (h'.ne _ _ _)
    · exact absurd hy.symm (h'.ne _ _ _)
    · obtain rfl := h'.disjoint _ _ _ _ hy
      rw [h'.injective i hy]
  have hsurj : Function.Surjective H := by
    intro y
    rcases h'.cover y with ⟨p, rfl⟩ | ⟨i, z, rfl⟩
    · exact ⟨_, hb p⟩
    · exact ⟨_, hp i z⟩
  have hcont : Continuous H := by
    rw [continuous_iff_continuousAt]
    intro y
    rcases h.cover y with ⟨p, rfl⟩ | ⟨i, z, rfl⟩
    · rw [ContinuousAt, hb]
      intro O hO
      obtain ⟨J, hJ, V, hV, h1, h2⟩ := h'.lim p O hO
      obtain ⟨O', hO', h3, h4⟩ := h.exists_nhds p hJ hV
      rw [mem_map]
      refine mem_of_superset hO' fun y hy ↦ ?_
      rcases h.cover y with ⟨p', rfl⟩ | ⟨i, z, rfl⟩
      · change H _ ∈ O
        rw [hb]
        exact h2 p' (h4 p' hy)
      · change H _ ∈ O
        rw [hp]
        exact h1 i (h3 i z hy).1 z (h3 i z hy).2
    · have h1 : IsOpenEmbedding (e i) :=
        ⟨((h.continuous i).isClosedEmbedding (h.injective i)).isEmbedding, h.isOpen_range i⟩
      rw [← h1.continuousAt_iff]
      exact ((h'.continuous i).congr fun z ↦ (hp i z).symm).continuousAt
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective H ⟨hinj, hsurj⟩) hcont, hb, hp⟩

/-- The slice over `0` has frames with arbitrarily small errors. -/
theorem exists_isStd [CompactSpace P] [Countable G] {ε : ℝ} (hε : 0 < ε) :
    ∃ e : ℕ ⊕ (G × ℕ) → D.Tree → D.Tree, IsStd ε e := by
  obtain ⟨r, hr0, hrε, hr⟩ := exists_err (ℕ ⊕ (G × ℕ)) hε
  choose ν hν using fun a : G × ℕ ↦ exists_isNu (D := D) (zero, a) (hr0 (.inr a))
  let s (n : ℕ) : D.Tree → D.Tree := shift D _ (continuous_hit n true) (hit_injective n true)
  let e : ℕ ⊕ (G × ℕ) → D.Tree → D.Tree := Sum.elim s ν
  have hs (n : ℕ) : range (s n) = lev ⁻¹' range (hit n true) := range_shift _ _
  have hs' (n : ℕ) (z : D.Tree) : lev (s n z) ∈ range (hit n true) := by
    have : s n z ∈ range (s n) := ⟨z, rfl⟩
    rwa [hs] at this
  have hν' (a : G × ℕ) (z : D.Tree) : ∃ z', ν a z = blk (zero, a) z' := by
    have : ν a z ∈ range (ν a) := ⟨z, rfl⟩
    rw [(hν a).range_eq] at this
    exact ⟨_, this.choose_spec.symm⟩
  have hc (i) : Continuous (e i) := by
    rcases i with n | a
    · exact continuous_shift _ _
    · exact (hν a).continuous
  have ho (i) : IsOpen (range (e i)) := by
    rcases i with n | a
    · change IsOpen (range (s n))
      rw [hs]
      exact (isOpen_range_hit n true).preimage continuous_lev
    · change IsOpen (range (ν a))
      rw [(hν a).range_eq]
      exact (isClopen_range_blk _).isOpen
  have hcov (y : D.Tree) : (∃ p, y = D.base (zero, p)) ∨ ∃ i z, y = e i z := by
    by_cases h : lev y = zero
    · rcases base_or_blk y with ⟨x, rfl⟩ | ⟨a, z, rfl⟩
      · rw [lev_base] at h
        exact .inl ⟨x.2, by rw [← h]⟩
      · rw [lev_blk] at h
        have : blk a z ∈ range (ν a.2) := by
          rw [(hν a.2).range_eq, ← h]
          exact ⟨z, rfl⟩
        exact .inr ⟨.inr a.2, _, this.choose_spec.symm⟩
    · obtain ⟨n, hn⟩ := exists_mem_range_hit h
      have : y ∈ range (s n) := by
        rw [hs]
        exact hn
      exact .inr ⟨.inl n, _, this.choose_spec.symm⟩
  have hne (p : P) (i) (z : D.Tree) : D.base (zero, p) ≠ e i z := by
    intro h
    rcases i with n | a
    · have h1 := hs' n z
      rw [show s n z = D.base (zero, p) from h.symm, lev_base] at h1
      exact zero_notMem_range_hit n h1
    · obtain ⟨z', hz'⟩ := hν' a z
      exact base_ne_blk _ _ _ (h.trans hz')
  have herr (i) (z : D.Tree) : dist (ang (e i z)) (ang z) ≤ r i := by
    rcases i with n | a
    · change dist (ang (s n z)) _ ≤ _
      rw [ang_shift, dist_self]
      exact (hr0 _).le
    · exact ((hν a).near z).le
  refine ⟨e, ⟨hc, ?_, ho, ?_, hcov, ?_, hne, ?_⟩, r, hr, hrε, herr⟩
  · rintro (n | a)
    · exact shift_injective _ _
    · exact (hν a).injective
  · rintro (n | a) (m | b) z z' h
    · have h1 := hs' n z
      rw [show s n z = s m z' from h] at h1
      rw [hit_range_inj h1 (hs' m z')]
    · obtain ⟨z₁, hz₁⟩ := hν' b z'
      have h1 := hs' n z
      rw [show s n z = ν b z' from h, hz₁, lev_blk] at h1
      exact absurd h1 (zero_notMem_range_hit n)
    · obtain ⟨z₁, hz₁⟩ := hν' a z
      have h1 := hs' m z'
      rw [← show ν a z = s m z' from h, hz₁, lev_blk] at h1
      exact absurd h1 (zero_notMem_range_hit m)
    · obtain ⟨z₁, hz₁⟩ := hν' a z
      obtain ⟨z₂, hz₂⟩ := hν' b z'
      have h1 : blk (zero, a) z₁ = blk (zero, b) z₂ := by
        rw [← hz₁, ← hz₂]
        exact h
      rw [(Prod.mk.inj (blk_inj h1).1).2]
  · intro p p' h
    exact (Prod.mk.inj (base_injective h)).2
  · intro p O hO
    let K (q : Finset (ℕ ⊕ (G × ℕ)) × ℕ) : Set D.Tree :=
      {y | dist (ang y) p ≤ 1 / (q.2 + 1)} ∩ ⋂ i ∈ q.1, (range (e i))ᶜ
    have hK (q) : IsClosed (K q) :=
      (isClosed_le (continuous_ang.dist continuous_const) continuous_const).inter
        (isClosed_biInter fun i _ ↦ (ho i).isClosed_compl)
    obtain ⟨O', hO'O, hO', hpO'⟩ := mem_nhds_iff.1 hO
    obtain ⟨q, hq⟩ : ∃ q, K q ⊆ O' := by
      refine exists_subset_nhds_of_isCompact' (V := K) ?_ (fun q ↦ (hK q).isCompact) hK
        (hO'.mem_nhdsSet.2 fun y hy ↦ ?_)
      · classical
        intro q q'
        refine ⟨(q.1 ∪ q'.1, max q.2 q'.2), ?_, ?_⟩
        · rintro y ⟨h1, h2⟩
          refine ⟨le_trans (mem_ofPred_eq ▸ h1) (one_div_le_one_div_of_le (by positivity) ?_),
            mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 h2 i (Finset.mem_union_left _ hi)⟩
          simp
        · rintro y ⟨h1, h2⟩
          refine ⟨le_trans (mem_ofPred_eq ▸ h1) (one_div_le_one_div_of_le (by positivity) ?_),
            mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 h2 i (Finset.mem_union_right _ hi)⟩
          simp
      · rw [mem_iInter] at hy
        rcases hcov y with ⟨p', rfl⟩ | ⟨i, z, rfl⟩
        · have h1 : p' = p := by
            by_contra hne
            obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 hne)
            have h2 : dist (ang (D.base (zero, p'))) p ≤ 1 / (n + 1) := (hy (∅, n)).1
            rw [ang_base] at h2
            linarith
          rw [h1]
          exact hpO'
        · exact absurd ⟨z, rfl⟩ (mem_iInter₂.1 (hy ({i}, 0)).2 i (Finset.mem_singleton_self i))
    have hd : (0 : ℝ) < 1 / (q.2 + 1) := by positivity
    refine ⟨q.1 ∪ {i | 1 / (q.2 + 1) / 2 ≤ r i}, q.1.finite_toSet.union (hr _ (half_pos hd)),
      Metric.ball p (1 / (q.2 + 1) / 2), Metric.ball_mem_nhds _ (half_pos hd), ?_, ?_⟩
    · intro i hi z hz
      refine hO'O (hq ⟨?_, mem_iInter₂.2 ?_⟩)
      · have h1 : r i < 1 / (q.2 + 1) / 2 := not_le.1 fun h1 ↦ hi (.inr h1)
        have h2 := herr i z
        have h3 := Metric.mem_ball.1 hz
        have h4 := dist_triangle (ang (e i z)) (ang z) p
        rw [mem_ofPred_eq]
        linarith
      · rintro i' hi' ⟨z', hz'⟩
        refine hi (.inl ?_)
        rcases i with n | a <;> rcases i' with m | b
        · have h1 := hs' n z
          rw [show s n z = s m z' from hz'.symm] at h1
          rwa [hit_range_inj h1 (hs' m z')]
        · obtain ⟨z₁, hz₁⟩ := hν' b z'
          have h1 := hs' n z
          rw [show s n z = ν b z' from hz'.symm, hz₁, lev_blk] at h1
          exact absurd h1 (zero_notMem_range_hit n)
        · obtain ⟨z₁, hz₁⟩ := hν' a z
          have h1 := hs' m z'
          rw [show s m z' = ν a z from hz', hz₁, lev_blk] at h1
          exact absurd h1 (zero_notMem_range_hit m)
        · obtain ⟨z₁, hz₁⟩ := hν' a z
          obtain ⟨z₂, hz₂⟩ := hν' b z'
          have h1 : blk (zero, a) z₁ = blk (zero, b) z₂ := by
            rw [← hz₁, ← hz₂]
            exact hz'.symm
          rwa [(Prod.mk.inj (blk_inj h1).1).2]
    · intro p' hp'
      refine hO'O (hq ⟨?_, mem_iInter₂.2 fun i _ ↦ ?_⟩)
      · rw [mem_ofPred_eq, ang_base]
        have := Metric.mem_ball.1 hp'
        linarith
      · rintro ⟨z, hz⟩
        exact hne _ _ _ hz.symm

/-- A homeomorphism of `P` which is a uniform limit of elements of `G` extends from the slice over
`0` to a homeomorphism of the tree of blocks. -/
theorem exists_homeo_slice [CompactSpace P] [Countable G] (ρ : P ≃ₜ P)
    (hρ : ∀ ε > 0, ∃ g : G, ∀ p, dist (D.act g p) (ρ p) < ε) {ε : ℝ} (hε : 0 < ε)
    (hρε : ∀ p, dist (ρ p) p ≤ ε) :
    ∃ H : D.Tree ≃ₜ D.Tree, (∀ p, H (D.base (zero, p)) = D.base (zero, ρ p)) ∧
      ∀ y, dist (ang (H y)) (ang y) ≤ 4 * ε := by
  obtain ⟨e, he⟩ := exists_isStd (D := D) hε
  obtain ⟨r, -, hr, hr'⟩ := he.err
  obtain ⟨u, hu0, hu, hu'⟩ := exists_err (ℕ ⊕ (G × ℕ)) hε
  choose g hg using fun i ↦ hρ (u i) (hu0 i)
  let t (i : ℕ ⊕ (G × ℕ)) : D.Tree ≃ₜ D.Tree := turn D (fun _ ↦ g i) (IsLocallyConstant.const _)
  have ht (i) (z : D.Tree) : ang (t i z) = D.act (g i) (ang z) := ang_turn _ _ z
  obtain ⟨H, h1, h2⟩ := he.exists_homeo (π := fun p ↦ D.base (zero, ρ p))
      (f := fun i ↦ e i ∘ t i) {
    continuous := fun i ↦ (he.continuous i).comp (t i).continuous
    injective := fun i ↦ (he.injective i).comp (t i).injective
    isOpen_range := fun i ↦ by
      rw [(t i).surjective.range_comp]
      exact he.isOpen_range i
    disjoint := fun i i' z z' h ↦ he.disjoint _ _ _ _ h
    cover := fun y ↦ by
      rcases he.cover y with ⟨p, hp⟩ | ⟨i, z, hz⟩
      · exact .inl ⟨ρ.symm p, by rw [hp, ρ.apply_symm_apply]⟩
      · exact .inr ⟨i, (t i).symm z, by rw [hz, Function.comp_apply, (t i).apply_symm_apply]⟩
    injective_core := he.injective_core.comp ρ.injective
    ne := fun p i z ↦ he.ne _ _ _
    lim := fun p O hO ↦ by
      obtain ⟨J, hJ, V, hV, h1, h2⟩ := he.lim (ρ p) O hO
      obtain ⟨δ, hδ, hδV⟩ := Metric.mem_nhds_iff.1 hV
      refine ⟨J ∪ {i | δ / 2 ≤ u i}, hJ.union (hu' _ (half_pos hδ)),
        ρ ⁻¹' Metric.ball (ρ p) (δ / 2),
        ρ.continuous.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (half_pos hδ)),
        fun i hi z hz ↦ h1 i (fun h ↦ hi (.inl h)) _ (hδV ?_), fun p' hp' ↦ h2 _ (hδV ?_)⟩
      · have h3 : u i < δ / 2 := not_le.1 fun h ↦ hi (.inr h)
        have h4 := hg i (ang z)
        have h5 : dist (ρ (ang z)) (ρ p) < δ / 2 := hz
        have h6 := dist_triangle (D.act (g i) (ang z)) (ρ (ang z)) (ρ p)
        rw [ht, Metric.mem_ball]
        linarith
      · exact Metric.ball_subset_ball (by linarith) hp' }
  refine ⟨H, h1, fun y ↦ ?_⟩
  rcases he.cover y with ⟨p, rfl⟩ | ⟨i, z, rfl⟩
  · rw [h1, ang_base, ang_base]
    have := hρε p
    dsimp only
    linarith
  · rw [h2]
    have h3 := (hr' i (t i z)).trans (hr i)
    have h4 := (hr' i z).trans (hr i)
    have h5 := (hg i (ang z)).le.trans (hu i)
    have h6 := hρε (ang z)
    rw [ht] at h3
    rw [dist_comm] at h4
    have h7 := dist_triangle4 (ang (e i (t i z))) (D.act (g i) (ang z)) (ρ (ang z)) (ang z)
    have h8 := dist_triangle (ang (e i (t i z))) (ang z) (ang (e i z))
    change dist (ang (e i (t i z))) _ ≤ _
    linarith

/-- Two embeddings with complementary open ranges give a homeomorphism. -/
theorem exists_homeo_split [CompactSpace P] {f : Bool → D.Tree → D.Tree}
    (hf : ∀ b, Continuous (f b)) (hi : ∀ b, Function.Injective (f b))
    (hr : range (f true) = (range (f false))ᶜ) :
    ∃ H : D.Tree ≃ₜ D.Tree, ∀ b z,
      H (shift D _ (continuous_hit 0 b) (hit_injective 0 b) z) = f b z := by
  let s (b : Bool) : D.Tree → D.Tree := shift D _ (continuous_hit 0 b) (hit_injective 0 b)
  have hs (b : Bool) : range (s b) = {y | lev y 0 = b} := by
    refine (range_shift _ _).trans (Set.ext fun y ↦ ?_)
    rw [mem_preimage, mem_range_hit, mem_ofPred_eq]
    simp
  have hlev (b : Bool) (z : D.Tree) : lev (s b z) 0 = b := by
    have : s b z ∈ range (s b) := ⟨z, rfl⟩
    rwa [hs] at this
  have hcov (y : D.Tree) : ∃ z, y = s (lev y 0) z := by
    have : y ∈ range (s (lev y 0)) := by rw [hs, mem_ofPred_eq]
    exact ⟨_, this.choose_spec.symm⟩
  choose q hq using hcov
  let H (y : D.Tree) : D.Tree := f (lev y 0) (q y)
  have hH (b : Bool) (z : D.Tree) : H (s b z) = f b z := by
    have h1 := hq (s b z)
    have h2 : q (s b z) = z := by
      refine (shift_injective (continuous_hit 0 b) (hit_injective 0 b) ?_).symm
      rw [hlev] at h1
      exact h1
    simp only [H]
    rw [hlev, h2]
  have hinj : Function.Injective H := by
    intro y y' h
    by_cases h1 : lev y 0 = lev y' 0
    · simp only [H] at h
      rw [h1] at h
      rw [hq y, hq y', h1, hi _ h]
    · exfalso
      have h2 : ∀ y y' : D.Tree, lev y 0 = true → lev y' 0 = false → H y ≠ H y' := by
        intro y y' h1 h2 h3
        have h4 : H y ∈ range (f true) := by
          simp only [H, h1]
          exact ⟨_, rfl⟩
        rw [hr] at h4
        refine h4 ?_
        rw [h3]
        simp only [H, h2]
        exact ⟨_, rfl⟩
      cases h3 : lev y 0 <;> cases h4 : lev y' 0
      · exact h1 (h3.trans h4.symm)
      · exact h2 _ _ h4 h3 h.symm
      · exact h2 _ _ h3 h4 h
      · exact h1 (h3.trans h4.symm)
  have hsurj : Function.Surjective H := by
    intro y
    by_cases h : y ∈ range (f false)
    · obtain ⟨z, rfl⟩ := h
      exact ⟨_, hH false z⟩
    · rw [← mem_compl_iff, ← hr] at h
      obtain ⟨z, rfl⟩ := h
      exact ⟨_, hH true z⟩
  have hcont : Continuous H := by
    rw [continuous_iff_continuousAt]
    intro y
    obtain ⟨b, z, rfl⟩ : ∃ b z, y = s b z := ⟨_, _, hq y⟩
    have h1 : IsOpenEmbedding (s b) := by
      refine ⟨((continuous_shift _ _).isClosedEmbedding (shift_injective _ _)).isEmbedding, ?_⟩
      rw [hs]
      exact (isOpen_discrete {b}).preimage ((continuous_apply 0).comp continuous_lev)
    rw [← h1.continuousAt_iff]
    exact ((hf b).congr fun z ↦ (hH b z).symm).continuousAt
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective H ⟨hinj, hsurj⟩) hcont, hH⟩

end Dat

end TopologyByExample.OpenProblems.Resolved.BlockTree
