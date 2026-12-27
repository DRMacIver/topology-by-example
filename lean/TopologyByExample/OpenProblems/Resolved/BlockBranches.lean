/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockFrames
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Frames at the points of infinitely many blocks

Let `y₀` be a point of the tree of blocks `Y` which lies in infinitely many iterated blocks. We
construct a frame whose core contains `y₀`, and which changes `ang` by a small amount only. So there
is a homeomorphism of `Y` which changes `ang` by a small amount only and takes a point of the slice
of the base over `0` to `y₀`.

We write `y₀ = ν 0 (ν 1 (⋯ (ν (m - 1) (y m))))`, where `ν m` is a homeomorphism of `Y` onto the
block which contains `y m`, and `ν m` changes `ang` by a number `d (m + 1) / 2` which is chosen
after `ν 0, …, ν (m - 1)`. The core of the frame is the intersection of the images of the
compositions `ν 0 ∘ ⋯ ∘ ν (m - 1)`. This is an inverse limit of copies of `P` whose bonding maps are
uniform limits of homeomorphisms, and the choice of the numbers `d m` makes it a copy of `P`, as in
the theorem of M. Brown on such inverse limits.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BlockTree

namespace Dat

variable {P G : Type} [MetricSpace P] [Group G] {D : Dat P G}

/-- The composition of `n` maps of a sequence, starting with the map with index `k`. -/
@[expose] def com (ν : ℕ → D.Tree → D.Tree) (k : ℕ) : ℕ → D.Tree → D.Tree
  | 0 => id
  | n + 1 => com ν k n ∘ ν (k + n)

private theorem com_add (ν : ℕ → D.Tree → D.Tree) (k m n : ℕ) :
    com ν k (m + n) = com ν k m ∘ com ν (k + m) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [← Nat.add_assoc, com, ih, com, Nat.add_assoc]
    rfl

/-- The data for the frame at a point of infinitely many blocks. -/
structure Chain (ε : ℝ) (y₀ : D.Tree) (a : ℕ → Adr G) (d : ℕ → ℝ)
    (ν : ℕ → D.Tree → D.Tree) (y : ℕ → D.Tree) : Prop where
  d_zero : d 0 = ε
  y_zero : y 0 = y₀
  d_pos : ∀ m, 0 < d m
  d_succ : ∀ m, d (m + 1) ≤ d m / 2
  nu : ∀ m, IsNu (a m) (d (m + 1) / 2) (ν m)
  y_succ : ∀ m, y m = ν m (y (m + 1))
  modulus : ∀ k n, ∀ z ∈ range (blk (a (k + n))), ∀ z' ∈ range (blk (a (k + n))),
    dist (ang z) (ang z') < 5 * d (k + n + 1) →
      dist (ang (com ν k n z)) (ang (com ν k n z')) < d (k + n)

/-- One step of the construction. -/
private theorem exists_step [CompactSpace P] {y : D.Tree} (hy : ¬ Shallow y) {d : ℝ} (hd : 0 < d)
    (L : List (D.Tree → D.Tree))
    (hL : ∀ f ∈ L, ∃ R : Seq × P → Seq × P, Continuous R ∧ ∀ z, root (f z) = R (root z)) :
    ∃ (a : Adr G) (d' : ℝ) (ν : D.Tree → D.Tree) (y' : D.Tree), 0 < d' ∧ d' ≤ d / 2 ∧
      IsNu a (d' / 2) ν ∧ y = ν y' ∧ ¬ Shallow y' ∧
      ∀ f ∈ L, ∀ z ∈ range (blk a), ∀ z' ∈ range (blk a),
        dist (ang z) (ang z') < 5 * d' → dist (ang (f z)) (ang (f z')) < d := by
  rcases base_or_blk y with ⟨x, rfl⟩ | ⟨a, w, rfl⟩
  · exact absurd ⟨0, .base x⟩ hy
  have h1 : ∃ δ > 0, ∀ f ∈ L, ∀ p p' : P, dist p p' < δ → ∀ z z',
      root z = (a.1, p) → root z' = (a.1, p') → dist (ang (f z)) (ang (f z')) < d := by
    clear hy
    induction L with
    | nil => exact ⟨1, one_pos, fun f hf ↦ absurd hf (by simp)⟩
    | cons f L ih =>
      obtain ⟨δ, hδ, h⟩ := ih fun f hf ↦ hL f (List.mem_cons_of_mem _ hf)
      obtain ⟨R, hR, hR'⟩ := hL f List.mem_cons_self
      have hR₂ : Continuous fun p ↦ (R (a.1, p)).2 :=
        continuous_snd.comp (hR.comp (continuous_const.prodMk continuous_id))
      obtain ⟨δ', hδ', h'⟩ := Metric.uniformContinuous_iff.1
        (CompactSpace.uniformContinuous_of_continuous hR₂) d hd
      refine ⟨min δ δ', lt_min hδ hδ', fun f' hf' p p' h2 z z' hz hz' ↦ ?_⟩
      rcases List.mem_cons.1 hf' with rfl | hf'
      · change dist (root (f' z)).2 (root (f' z')).2 < d
        rw [hR', hR', hz, hz']
        exact h' (h2.trans_le (min_le_right _ _))
      · exact h f' hf' p p' (h2.trans_le (min_le_left _ _)) z z' hz hz'
  obtain ⟨δ, hδ, h1⟩ := h1
  have hd' : 0 < min (δ / 5) (d / 2) := lt_min (by positivity) (by positivity)
  obtain ⟨ν, hν⟩ := exists_isNu (D := D) a (half_pos hd')
  obtain ⟨y', hy'⟩ : blk a w ∈ range ν := by
    rw [hν.range_eq]
    exact ⟨w, rfl⟩
  refine ⟨a, min (δ / 5) (d / 2), ν, y', hd', min_le_right _ _, hν, hy'.symm,
    fun h ↦ hy (hy' ▸ hν.shallow h), ?_⟩
  rintro f hf _ ⟨z, rfl⟩ _ ⟨z', rfl⟩ h
  refine h1 f hf _ _ (lt_of_lt_of_le h ?_) _ _ (by rw [root_eq, lev_blk]) (by rw [root_eq, lev_blk])
  have := min_le_left (δ / 5) (d / 2)
  linarith

/-- The state of the recursion. -/
private structure St (D : Dat P G) where
  /-- The current point. -/
  y : D.Tree
  /-- The current bound. -/
  d : ℝ
  /-- The compositions constructed so far. -/
  L : List (D.Tree → D.Tree)
  hy : ¬ Shallow y
  hd : 0 < d
  hL : ∀ f ∈ L, ∃ R : Seq × P → Seq × P, Continuous R ∧ ∀ z, root (f z) = R (root z)

private theorem exists_chain [CompactSpace P] {y₀ : D.Tree} (hy₀ : ¬ Shallow y₀) {ε : ℝ}
    (hε : 0 < ε) : ∃ a d ν y, Chain ε y₀ a d ν y := by
  choose a d' ν y' h1 h2 h3 h4 h5 h6 using fun s : St D ↦ exists_step s.hy s.hd s.L s.hL
  let next (s : St D) : St D :=
    { y := y' s
      d := d' s
      L := id :: s.L.map fun f ↦ f ∘ ν s
      hy := h5 s
      hd := h1 s
      hL := by
        intro f hf
        rcases List.mem_cons.1 hf with rfl | hf
        · exact ⟨id, continuous_id, fun z ↦ rfl⟩
        · obtain ⟨g, hg, rfl⟩ := List.mem_map.1 hf
          obtain ⟨R, hR, hR'⟩ := s.hL g hg
          obtain ⟨R', hR₁, hR₁'⟩ := (h3 s).cover
          exact ⟨R ∘ R', hR.comp hR₁, fun z ↦ by
            rw [Function.comp_apply, hR', hR₁', Function.comp_apply]⟩ }
  let s₀ : St D := ⟨y₀, ε, [id], hy₀, hε, fun f hf ↦
    ⟨id, continuous_id, fun z ↦ by rw [List.mem_singleton.1 hf]; rfl⟩⟩
  let s (n : ℕ) : St D := next^[n] s₀
  have hs (n : ℕ) : s (n + 1) = next (s n) := Function.iterate_succ_apply' _ _ _
  have hid (n : ℕ) : id ∈ (s n).L := by
    cases n with
    | zero => exact List.mem_singleton.2 rfl
    | succ n =>
      rw [hs]
      exact List.mem_cons_self
  have hcom (k n : ℕ) : com (fun m ↦ ν (s m)) k n ∈ (s (k + n)).L := by
    induction n with
    | zero => exact hid _
    | succ n ih =>
      rw [← Nat.add_assoc, hs]
      exact List.mem_cons_of_mem _ (List.mem_map.2 ⟨_, ih, rfl⟩)
  have hd (n : ℕ) : (s (n + 1)).d = d' (s n) := by rw [hs]
  have hy (n : ℕ) : (s (n + 1)).y = y' (s n) := by rw [hs]
  exact ⟨fun n ↦ a (s n), fun n ↦ (s n).d, fun n ↦ ν (s n), fun n ↦ (s n).y,
    { d_zero := rfl
      y_zero := rfl
      d_pos := fun m ↦ (s m).hd
      d_succ := fun m ↦ by rw [hd]; exact h2 _
      nu := fun m ↦ by rw [hd]; exact h3 _
      y_succ := fun m ↦ by rw [hy]; exact h4 _
      modulus := fun k n z hz z' hz' h ↦ by
        rw [hd] at h
        exact h6 (s (k + n)) _ (hcom k n) z hz z' hz' h }⟩

namespace Chain

variable {ε : ℝ} {y₀ : D.Tree} {a : ℕ → Adr G} {d : ℕ → ℝ} {ν : ℕ → D.Tree → D.Tree}
  {y : ℕ → D.Tree} (h : Chain ε y₀ a d ν y)

include h

private theorem tendsto_d : Tendsto d atTop (𝓝 0) := by
  have h1 (m : ℕ) : d m ≤ ε * (1 / 2) ^ m := by
    induction m with
    | zero => simp [h.d_zero]
    | succ m ih =>
      have := h.d_succ m
      rw [pow_succ]
      linarith
  have h2 : Tendsto (fun m : ℕ ↦ ε * (1 / 2 : ℝ) ^ m) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
      (by norm_num)).const_mul ε
  exact squeeze_zero (fun m ↦ (h.d_pos m).le) h1 h2

private theorem dist_com_le' (k n : ℕ) (z : D.Tree) :
    dist (ang (com ν k n z)) (ang z) ≤ (d k - d (k + n)) / 2 := by
  induction n generalizing z with
  | zero => simp [com]
  | succ n ih =>
    have h1 := ih (ν (k + n) z)
    have h2 := (h.nu (k + n)).near z
    have h3 := h.d_succ (k + n)
    have h4 := dist_triangle (ang (com ν k n (ν (k + n) z))) (ang (ν (k + n) z)) (ang z)
    rw [← Nat.add_assoc]
    change dist (ang (com ν k n (ν (k + n) z))) _ ≤ _
    linarith

private theorem dist_com_le (k n : ℕ) (z : D.Tree) :
    dist (ang (com ν k n z)) (ang z) ≤ d (k + 1) := by
  cases n with
  | zero => simpa [com] using (h.d_pos _).le
  | succ n =>
    rw [Nat.add_comm, com_add]
    change dist (ang (ν k (com ν (k + 1) n z))) _ ≤ _
    have h1 := (h.nu k).near (com ν (k + 1) n z)
    have h2 := h.dist_com_le' (k + 1) n z
    have h3 := h.d_pos (k + 1 + n)
    have h4 := dist_triangle (ang (ν k (com ν (k + 1) n z))) (ang (com ν (k + 1) n z)) (ang z)
    linarith

private theorem continuous_com (k n : ℕ) : Continuous (com ν k n) := by
  induction n with
  | zero => exact continuous_id
  | succ n ih => exact ih.comp (h.nu _).continuous

private theorem com_injective (k n : ℕ) : Function.Injective (com ν k n) := by
  induction n with
  | zero => exact Function.injective_id
  | succ n ih => exact ih.comp (h.nu _).injective

private theorem agree_com (k n i : ℕ) {z z' : D.Tree} (hz : Agree i z z') :
    Agree (i + n) (com ν k n z) (com ν k n z') := by
  induction n generalizing i z z' with
  | zero => exact hz
  | succ n ih =>
    have := ih (i + 1) ((h.nu (k + n)).agree i z z' hz)
    rwa [Nat.add_assoc, Nat.add_comm 1 n] at this

private theorem range_nu (m : ℕ) : range (ν m) = range (blk (a m)) := (h.nu m).range_eq

private theorem y_eq (m : ℕ) : y₀ = com ν 0 m (y m) := by
  induction m with
  | zero => rw [← h.y_zero]; rfl
  | succ m ih =>
    rw [ih, h.y_succ m, com, Nat.zero_add]
    rfl

/-- The sets whose intersection is a point of the core. -/
@[expose] def nest (a : ℕ → Adr G) (d : ℕ → ℝ) (ν : ℕ → D.Tree → D.Tree) (p : P) (m : ℕ) :
    Set D.Tree :=
  com ν 0 m '' {z | z ∈ range (blk (a m)) ∧ dist (ang z) p ≤ 2 * d (m + 1)}

private theorem nest_succ {p p' : P} {m : ℕ} (hp : dist p p' ≤ d (m + 1) / 2) :
    nest a d ν p (m + 1) ⊆ nest a d ν p' m := by
  rintro _ ⟨z, ⟨-, h2⟩, rfl⟩
  refine ⟨ν m z, ⟨by rw [← h.range_nu]; exact ⟨z, rfl⟩, ?_⟩, by rw [com, Nat.zero_add]; rfl⟩
  have h3 := (h.nu m).near z
  have h4 := h.d_succ (m + 1)
  have h5 := dist_triangle4 (ang (ν m z)) (ang z) p p'
  linarith

private theorem isCompact_nest [CompactSpace P] (p : P) (m : ℕ) : IsCompact (nest a d ν p m) :=
  ((isClopen_range_blk (a m)).isClosed.inter (isClosed_le (continuous_ang.dist continuous_const)
    continuous_const)).isCompact.image (h.continuous_com 0 m)

private theorem nest_nonempty (p : P) (m : ℕ) : (nest a d ν p m).Nonempty := by
  refine ⟨_, ν m (D.base (zero, p)), ⟨by rw [← h.range_nu]; exact ⟨_, rfl⟩, ?_⟩, rfl⟩
  have h1 := (h.nu m).near (D.base (zero, p))
  have h2 := h.d_pos (m + 1)
  rw [ang_base] at h1
  linarith

private theorem nest_unique {p : P} {x x' : D.Tree} (hx : ∀ m, x ∈ nest a d ν p m)
    (hx' : ∀ m, x' ∈ nest a d ν p m) : x = x' := by
  choose z hz hzx using hx
  choose z' hz' hzx' using hx'
  have h1 (k n : ℕ) : z k = com ν k n (z (k + n)) := by
    refine h.com_injective 0 k ?_
    rw [hzx, ← hzx (k + n), com_add, Nat.zero_add]
    rfl
  have h2 (k n : ℕ) : z' k = com ν k n (z' (k + n)) := by
    refine h.com_injective 0 k ?_
    rw [hzx', ← hzx' (k + n), com_add, Nat.zero_add]
    rfl
  refine eq_of_agree fun k ↦ ?_
  rw [← hzx k, ← hzx' k]
  have h3 := h.agree_com 0 k 0 (z := z k) (z' := z' k) (agree_zero ?_)
  · rwa [Nat.zero_add] at h3
  · have h0 : lev (z k) = lev (z' k) := by
      obtain ⟨w, hw⟩ := (hz k).1
      obtain ⟨w', hw'⟩ := (hz' k).1
      rw [← hw, ← hw', lev_blk, lev_blk]
    have h4 (n : ℕ) : dist (ang (z k)) (ang (z' k)) ≤ d (k + n) := by
      rw [h1 k n, h2 k n]
      refine (h.modulus k n _ (hz _).1 _ (hz' _).1 ?_).le
      have h5 := (hz (k + n)).2
      have h6 := (hz' (k + n)).2
      have h7 := dist_triangle_right (ang (z (k + n))) (ang (z' (k + n))) p
      have h8 := h.d_pos (k + n + 1)
      linarith
    have h5 : Tendsto (fun n ↦ d (k + n)) atTop (𝓝 0) :=
      h.tendsto_d.comp (tendsto_atTop_mono (fun n ↦ Nat.le_add_left n k) tendsto_id)
    rw [root_eq, root_eq, h0, dist_le_zero.1 (ge_of_tendsto' h5 h4)]

private theorem exists_core_point [CompactSpace P] (p : P) : ∃ x, ∀ m, x ∈ nest a d ν p m := by
  have h1 := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed (nest a d ν p)
    (fun m ↦ h.nest_succ (by rw [dist_self]; exact (half_pos (h.d_pos _)).le))
    (h.nest_nonempty p) (h.isCompact_nest p 0) fun m ↦ (h.isCompact_nest p m).isClosed
  obtain ⟨x, hx⟩ := h1
  exact ⟨x, mem_iInter.1 hx⟩

omit h in
private theorem range_com_succ (m : ℕ) : range (com ν 0 (m + 1)) ⊆ range (com ν 0 m) := by
  rintro _ ⟨z, rfl⟩
  exact ⟨ν (0 + m) z, rfl⟩

private theorem mem_core [CompactSpace P] {x : D.Tree} (hx : ∀ m, x ∈ range (com ν 0 m)) :
    ∃ p, ∀ m, x ∈ nest a d ν p m := by
  choose z hz using hx
  have h1 (k n : ℕ) : z k = com ν k n (z (k + n)) := by
    refine h.com_injective 0 k ?_
    rw [hz, ← hz (k + n), com_add, Nat.zero_add]
    rfl
  have h2 (k n : ℕ) : dist (ang (z k)) (ang (z (k + n))) ≤ d (k + 1) := by
    nth_rewrite 1 [h1 k n]
    exact h.dist_com_le k n _
  have hc : CauchySeq fun k ↦ ang (z k) := by
    refine cauchySeq_of_le_tendsto_0 (fun k ↦ 2 * d (k + 1)) (fun n m N hn hm ↦ ?_) ?_
    · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hn
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hm
      have := dist_triangle_left (ang (z (N + i))) (ang (z (N + j))) (ang (z N))
      linarith [h2 N i, h2 N j]
    · simpa using (h.tendsto_d.comp (tendsto_add_atTop_nat 1)).const_mul 2
  obtain ⟨p, hp⟩ := cauchySeq_tendsto_of_complete hc
  refine ⟨p, fun m ↦ ⟨z m, ⟨?_, ?_⟩, hz m⟩⟩
  · rw [h1 m 1, ← h.range_nu]
    exact ⟨_, rfl⟩
  · have h3 : Tendsto (fun n ↦ dist (ang (z m)) (ang (z (m + n)))) atTop (𝓝 (dist (ang (z m)) p)) :=
      tendsto_const_nhds.dist
        (hp.comp (tendsto_atTop_mono (fun n ↦ Nat.le_add_left n m) tendsto_id))
    linarith [le_of_tendsto' h3 (h2 m), h.d_pos (m + 1)]

/-- The frame at a point of infinitely many blocks. -/
private theorem exists_frame [CompactSpace P] : ∃ (π : P → D.Tree) (e : ℕ → D.Tree → D.Tree),
    IsFrame π e ∧ (∃ p, π p = y₀) ∧ (∀ p, dist (ang (π p)) p ≤ ε) ∧
      ∀ n z, dist (ang (e n z)) (ang z) ≤ ε := by
  choose π hπ using h.exists_core_point
  choose η hη1 hη2 hη3 hη4 using fun m ↦ exists_skip (D := D) (a m)
  have hd1 : 2 * d 1 ≤ ε := by
    have := h.d_succ 0
    rw [h.d_zero] at this
    linarith
  have hang (m : ℕ) (z : D.Tree) : ang (η m z) = ang z := by rw [ang, hη4]; rfl
  let e (n : ℕ) : D.Tree → D.Tree := com ν 0 n ∘ η n
  have hmem (n : ℕ) (z : D.Tree) : e n z ∈ range (com ν 0 n) := ⟨_, rfl⟩
  have hnot (n : ℕ) (z : D.Tree) : e n z ∉ range (com ν 0 (n + 1)) := by
    rintro ⟨w, hw⟩
    have h1 : ν (0 + n) w = η n z := h.com_injective 0 n hw
    have h2 : η n z ∈ (range (blk (a n)))ᶜ := by
      rw [← hη3]
      exact ⟨z, rfl⟩
    refine h2 ?_
    rw [← h1, Nat.zero_add, ← h.range_nu]
    exact ⟨w, rfl⟩
  have hanti : Antitone fun n ↦ range (com ν 0 n) := antitone_nat_of_succ_le range_com_succ
  have hcore (p : P) (n : ℕ) : π p ∈ range (com ν 0 n) := by
    obtain ⟨z, -, hz⟩ := hπ p n
    exact ⟨z, hz⟩
  have hcov (x : D.Tree) : (∃ p, x = π p) ∨ ∃ n z, x = e n z := by
    by_cases hx : ∀ m, x ∈ range (com ν 0 m)
    · obtain ⟨p, hp⟩ := h.mem_core hx
      exact .inl ⟨p, h.nest_unique hp (hπ p)⟩
    · classical
      push Not at hx
      have h1 := Nat.find_spec hx
      obtain ⟨n, hn⟩ : ∃ n, Nat.find hx = n + 1 := by
        refine Nat.exists_eq_succ_of_ne_zero fun h0 ↦ ?_
        rw [h0] at h1
        exact h1 ⟨x, rfl⟩
      have h2 : x ∈ range (com ν 0 n) := by
        by_contra h2
        have := Nat.find_min' hx h2
        omega
      rw [hn] at h1
      obtain ⟨z, rfl⟩ := h2
      have h3 : z ∈ range (η n) := by
        rw [hη3, ← h.range_nu]
        rintro ⟨w, rfl⟩
        exact h1 ⟨w, by rw [com, Nat.zero_add]; rfl⟩
      obtain ⟨w, rfl⟩ := h3
      exact .inr ⟨n, w, rfl⟩
  have hopen (n : ℕ) : IsOpen (range (e n)) := by
    have h1 : ∀ {f : D.Tree → D.Tree}, Continuous f → Function.Injective f → IsOpen (range f) →
        IsOpenEmbedding f := fun hf hi ho ↦ ⟨(hf.isClosedEmbedding hi).isEmbedding, ho⟩
    have h2 (n : ℕ) : IsOpenEmbedding (com ν 0 n) := by
      induction n with
      | zero => exact .id
      | succ n ih =>
        refine ih.comp (h1 (h.nu _).continuous (h.nu _).injective ?_)
        rw [h.range_nu]
        exact (isClopen_range_blk _).isOpen
    refine ((h2 n).comp (h1 (hη1 n) (hη2 n) ?_)).isOpen_range
    rw [hη3]
    exact (isClopen_range_blk _).isClosed.isOpen_compl
  have hdisj (n m : ℕ) (hnm : n < m) (z w : D.Tree) : e n z ≠ e m w := fun h1 ↦
    hnot n z (h1 ▸ hanti (Nat.succ_le_of_lt hnm) (hmem m w))
  refine ⟨π, e, ⟨fun n ↦ (h.continuous_com 0 n).comp (hη1 n),
    fun n ↦ (h.com_injective 0 n).comp (hη2 n), hopen, ?_, hcov, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · intro n m z w h1
    rcases lt_trichotomy n m with h2 | h2 | h2
    · exact absurd h1 (hdisj n m h2 z w)
    · exact h2
    · exact absurd h1.symm (hdisj m n h2 w z)
  · intro p p' hp
    have h1 (m : ℕ) : dist p p' ≤ 4 * d (m + 1) := by
      obtain ⟨z, hz, hz1⟩ := hπ p m
      obtain ⟨z', hz', hz1'⟩ := hπ p' m
      have : z = z' := h.com_injective 0 m (by rw [hz1, hz1', hp])
      subst this
      have := dist_triangle_left p p' (ang z)
      linarith [hz.2, hz'.2]
    have h2 : Tendsto (fun m ↦ 4 * d (m + 1)) atTop (𝓝 0) := by
      simpa using (h.tendsto_d.comp (tendsto_add_atTop_nat 1)).const_mul 4
    exact dist_le_zero.1 (ge_of_tendsto' h2 h1)
  · intro p n z h1
    exact hnot n z (h1 ▸ hcore p (n + 1))
  · intro p O hO
    obtain ⟨m, hm⟩ : ∃ m, nest a d ν p m ⊆ O := by
      refine exists_subset_nhds_of_isCompact (V := nest a d ν p) ?_ (h.isCompact_nest p) ?_
      · exact (antitone_nat_of_succ_le fun m ↦ h.nest_succ
          (by rw [dist_self]; exact (half_pos (h.d_pos _)).le)).directed_ge
      · obtain ⟨O', hO', h1, h2⟩ := mem_nhds_iff.1 hO
        refine mem_nhdsSet_iff_exists.2 ⟨O', h1, fun x hx ↦ ?_, hO'⟩
        rw [h.nest_unique (mem_iInter.1 hx) (hπ p)]
        exact h2
    have hd := h.d_pos (m + 1)
    refine ⟨Iic m, finite_Iic m, Metric.ball p (d (m + 1) / 2),
      Metric.ball_mem_nhds _ (half_pos hd), fun n hn z hz ↦ hm ?_, fun p' hp' ↦ hm ?_⟩
    · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_lt (not_le.1 fun h1 ↦ hn (mem_Iic.2 h1))
      refine ⟨com ν m (i + 1) (η (m + i + 1) z), ⟨?_, ?_⟩, ?_⟩
      · rw [Nat.add_comm i 1, com_add, ← h.range_nu]
        exact ⟨_, rfl⟩
      · have h1 := h.dist_com_le m (i + 1) (η (m + i + 1) z)
        have h2 := Metric.mem_ball.1 hz
        rw [hang] at h1
        have h3 := dist_triangle (ang (com ν m (i + 1) (η (m + i + 1) z))) (ang z) p
        linarith
      · have h1 := congrFun (com_add ν 0 m (i + 1)) (η (m + i + 1) z)
        rw [Nat.zero_add] at h1
        exact h1.symm
    · exact h.nest_succ (Metric.mem_ball.1 hp').le (hπ p' (m + 1))
  · rcases hcov y₀ with ⟨p, hp⟩ | ⟨n, z, hz⟩
    · exact ⟨p, hp.symm⟩
    · refine absurd ?_ (hnot n z)
      rw [← hz, h.y_eq (n + 1)]
      exact ⟨_, rfl⟩
  · intro p
    obtain ⟨z, hz, hz1⟩ := hπ p 0
    have h1 : z = π p := hz1
    rw [← h1]
    exact hz.2.trans hd1
  · intro n z
    have h1 := h.dist_com_le 0 n (η n z)
    rw [hang] at h1
    have h2 := h.d_pos 1
    exact h1.trans (by linarith)

end Chain

/-- For each point `y₀` of infinitely many blocks there is a homeomorphism which changes `ang` by
a small amount and takes a point of the slice of the base over `0` to `y₀`. -/
theorem exists_homeo_deep [CompactSpace P] [Countable G] {y₀ : D.Tree} (hy₀ : ¬ Shallow y₀)
    {ε : ℝ} (hε : 0 < ε) : ∃ H : D.Tree ≃ₜ D.Tree, (∃ p, H (D.base (zero, p)) = y₀) ∧
      ∀ y, dist (ang (H y)) (ang y) ≤ 2 * ε := by
  obtain ⟨a, d, ν, y, hC⟩ := exists_chain hy₀ hε
  obtain ⟨π, f, hf, ⟨p₀, hp₀⟩, h1, h2⟩ := hC.exists_frame
  obtain ⟨e, he⟩ := exists_isStd (D := D) hε
  obtain ⟨σ⟩ := nonempty_equiv_of_countable (α := ℕ ⊕ (G × ℕ)) (β := ℕ)
  have hf' : IsFrame π fun i ↦ f (σ i) :=
    { continuous := fun i ↦ hf.continuous _
      injective := fun i ↦ hf.injective _
      isOpen_range := fun i ↦ hf.isOpen_range _
      disjoint := fun i i' z z' hz ↦ σ.injective (hf.disjoint _ _ _ _ hz)
      cover := fun y ↦ (hf.cover y).imp_right fun ⟨n, z, hz⟩ ↦
        ⟨σ.symm n, z, by rw [σ.apply_symm_apply, hz]⟩
      injective_core := hf.injective_core
      ne := fun p i z ↦ hf.ne _ _ _
      lim := fun p O hO ↦ by
        obtain ⟨J, hJ, V, hV, h3, h4⟩ := hf.lim p O hO
        exact ⟨σ ⁻¹' J, hJ.preimage σ.injective.injOn, V, hV, fun i hi ↦ h3 _ hi, h4⟩ }
  obtain ⟨H, h3, h4⟩ := he.exists_homeo hf'
  refine ⟨H, ⟨p₀, by rw [h3, hp₀]⟩, fun y ↦ ?_⟩
  obtain ⟨r, -, hr, hr'⟩ := he.err
  rcases he.cover y with ⟨p, rfl⟩ | ⟨i, z, rfl⟩
  · rw [h3, ang_base]
    have := h1 p
    dsimp only
    linarith
  · rw [h4]
    have h5 := (hr' i z).trans (hr i)
    have h6 := h2 (σ i) z
    have h7 := dist_triangle_right (ang (f (σ i) z)) (ang (e i z)) (ang z)
    linarith

end Dat

end TopologyByExample.OpenProblems.Resolved.BlockTree
