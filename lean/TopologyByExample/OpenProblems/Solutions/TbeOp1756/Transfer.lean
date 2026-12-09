/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1756.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Analysis.Normed.Group.Uniform

/-!
# Transfer of meagre-additivity from `[0, 1]` to the Cantor space

The main steps of the proof of TBE-OP-1756 (after T. Weiss, 2009):

* a rotation `t` moving a meagre `F_σ` hull of `X` off the dyadic rationals;
* a gap lemma: if two expansions differ on a block `[a, b)` and the first value stays away
  from the grid `2^{-b} ℤ`, then the difference of the values stays away from `2^{-a} ℤ`;
* the expansions of the rotated set have meagre xor-sum with `B e 0`;
* a combinatorial consequence (one direction of the Bartoszyński–Judah characterization of
  meagre-additive sets): such sets eventually agree with a fixed sequence on some whole block in
  every group of blocks;
* undoing the rotation costs one carry, so every expansion of a point of `X` agrees on such a
  block with one of two words; coarsening blocks two at a time then gives the result.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-- The xor-sum of two sets of binary sequences, written as in the problem statement. -/
def xorSet (Y M : Set (ℕ → Bool)) : Set (ℕ → Bool) :=
  {z | ∃ x ∈ Y, ∃ m ∈ M, ∀ n, z n = Bool.xor (x n) (m n)}

/-- The constant sequence `false`. -/
def zeroSeq : ℕ → Bool := fun _ => false

/-! ### General facts about meagre sets -/

lemma exists_seq_of_isMeagre {α : Type*} [TopologicalSpace α] {M : Set α} (hM : IsMeagre M) :
    ∃ F : ℕ → Set α, (∀ n, IsClosed (F n)) ∧ (∀ n, IsNowhereDense (F n)) ∧ M ⊆ ⋃ n, F n := by
  obtain ⟨S, hSn, hSc, hMS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hM
  rcases S.eq_empty_or_nonempty with h | h
  · refine ⟨fun _ => ∅, fun _ => isClosed_empty, fun _ => isNowhereDense_empty, ?_⟩
    simpa [h] using hMS
  · obtain ⟨F, hF⟩ := hSc.exists_eq_range h
    refine ⟨fun n => closure (F n), fun n => isClosed_closure, fun n => ?_, ?_⟩
    · exact (hSn _ (hF ▸ mem_range_self n)).closure
    · intro x hx
      obtain ⟨t, htS, hxt⟩ := mem_sUnion.1 (hMS hx)
      rw [hF] at htS
      obtain ⟨n, rfl⟩ := htS
      exact mem_iUnion.2 ⟨n, subset_closure hxt⟩

lemma isMeagre_preimage_homeomorph {S : Set ℝ} (h : IsMeagre S) (φ : ℝ ≃ₜ ℝ) :
    IsMeagre (φ ⁻¹' S) :=
  h.preimage_of_isOpenMap φ.continuous φ.isOpenMap

lemma not_isMeagre_univ_real : ¬ IsMeagre (univ : Set ℝ) := by
  intro h
  have : Dense (univ : Set ℝ)ᶜ := dense_of_mem_residual h
  rw [compl_univ] at this
  obtain ⟨x, hx⟩ := this.nonempty
  exact hx

/-! ### The rotation -/

/-- A meagre set `X ⊆ [0, 1]` can be translated into a countable union of compact sets avoiding all
dyadic rationals. -/
theorem exists_rotation {X : Set ℝ} (hX : IsMeagre X) (hX01 : X ⊆ Icc 0 1) :
    ∃ t : ℝ, ∃ K : ℕ → Set ℝ, (∀ n, IsCompact (K n)) ∧ (∀ y ∈ X, ∃ n, y + t ∈ K n) ∧
      ∀ n, ∀ r ∈ K n, ∀ (b : ℕ) (k : ℤ), r ≠ k / 2 ^ b := by
  obtain ⟨F, hFc, hFn, hXF⟩ := exists_seq_of_isMeagre hX
  let Bad : Set ℝ := ⋃ (n : ℕ) (b : ℕ) (k : ℤ),
    (Homeomorph.subLeft ((k : ℝ) / 2 ^ b)) ⁻¹' (F n)
  have hBad : IsMeagre Bad :=
    isMeagre_iUnion fun n => isMeagre_iUnion fun b => isMeagre_iUnion fun k =>
      isMeagre_preimage_homeomorph (hFn n).isMeagre _
  have hne : Badᶜ.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    exact not_isMeagre_univ_real (h ▸ hBad)
  obtain ⟨t, ht⟩ := hne
  refine ⟨t, fun n => (fun r => r + t) '' (F n ∩ Icc 0 1), fun n => ?_, ?_, ?_⟩
  · exact (isCompact_Icc.inter_left (hFc n)).image (continuous_id.add continuous_const)
  · intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hXF hy)
    exact ⟨n, y, ⟨hn, hX01 hy⟩, rfl⟩
  · rintro n _ ⟨r, ⟨hr, -⟩, rfl⟩ b k heq
    apply ht
    refine mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨b, mem_iUnion.2 ⟨k, ?_⟩⟩⟩
    change (k : ℝ) / 2 ^ b - t ∈ F n
    rw [← heq]
    simpa using hr

/-- The grid `2^{-b} ℤ` is closed. -/
lemma isClosed_grid (b : ℕ) : IsClosed (range fun k : ℤ => (k : ℝ) / 2 ^ b) := by
  have h2 : (2 : ℝ) ^ b ≠ 0 := by positivity
  have : (range fun k : ℤ => (k : ℝ) / 2 ^ b) =
      (fun r : ℝ => 2 ^ b * r) ⁻¹' range ((↑) : ℤ → ℝ) := by
    ext r
    simp only [mem_range, mem_preimage]
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, by field_simp⟩
    · rintro ⟨k, hk⟩; exact ⟨k, by rw [hk]; field_simp⟩
  rw [this]
  exact Real.isClosed_range_intCast.preimage (continuous_const.mul continuous_id)

/-- A compact set avoiding the grid `2^{-b} ℤ` stays a fixed power of two away from it. -/
theorem exists_level {K : Set ℝ} (hK : IsCompact K) (b : ℕ)
    (hd : ∀ r ∈ K, ∀ k : ℤ, r ≠ k / 2 ^ b) :
    ∃ c : ℕ, ∀ r ∈ K, ∀ k : ℤ, ((1 : ℝ) / 2) ^ c ≤ |r - k / 2 ^ b| := by
  have hdisj : Disjoint K (range fun k : ℤ => (k : ℝ) / 2 ^ b) := by
    rw [disjoint_left]
    rintro r hr ⟨k, rfl⟩
    exact hd _ hr k rfl
  obtain ⟨δ, hδ, hδK⟩ := Metric.exists_pos_forall_lt_edist hK (isClosed_grid b) hdisj
  obtain ⟨c, hc⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < δ from hδ)
    (show (1 : ℝ) / 2 < 1 by norm_num)
  refine ⟨c, fun r hr k => ?_⟩
  have h := hδK r hr _ (mem_range_self k)
  rw [edist_dist, ← ENNReal.ofReal_coe_nnreal,
    ENNReal.ofReal_lt_ofReal_iff_of_nonneg (NNReal.coe_nonneg δ), Real.dist_eq] at h
  linarith

/-! ### The gap lemma -/

/-- If `x` and `w` are expansions of `r` and `u`, they differ somewhere on `[a, a + len)`, and `r`
is at distance at least `2^{-c}` from the grid `2^{-(a + len)} ℤ`, then `u - r` is at distance at
least `2^{-c}` from the grid `2^{-a} ℤ`. -/
theorem gap {x w : ℕ → Bool} {r u : ℝ} {a len c : ℕ} (hx : IsExp x r) (hw : IsExp w u)
    (hdiff : ∃ i < len, w (a + i) ≠ x (a + i))
    (hr : ∀ k : ℤ, ((1 : ℝ) / 2) ^ c ≤ |r - k / 2 ^ (a + len)|) :
    ∀ m : ℤ, ((1 : ℝ) / 2) ^ c ≤ |(u - r) - m / 2 ^ a| := by
  intro m
  by_contra hlt
  push Not at hlt
  obtain ⟨i, hi, hne⟩ := hdiff
  apply hne
  set b := a + len with hb
  set P : ℝ := 2 ^ b with hP
  have hPpos : (0 : ℝ) < P := by positivity
  have hPa : P = 2 ^ a * 2 ^ len := by rw [hP, hb, pow_add]
  set A : ℤ := (blk x 0 b : ℤ) with hA
  set W : ℤ := (blk w 0 b : ℤ) with hW
  obtain ⟨hx1, hx2⟩ := hx b
  obtain ⟨hw1, hw2⟩ := hw b
  have hAr : ((blk x 0 b : ℕ) : ℝ) = (A : ℝ) := by simp [hA]
  have hWr : ((blk w 0 b : ℕ) : ℝ) = (W : ℝ) := by simp [hW]
  rw [hAr] at hx1 hx2
  rw [hWr] at hw1 hw2
  -- distance of `P r` from the integers `A` and `A + 1`
  have hεpos : (0 : ℝ) < P * ((1 : ℝ) / 2) ^ c := by positivity
  have key : ∀ k : ℤ, P * ((1 : ℝ) / 2) ^ c ≤ |P * r - k| := by
    intro k
    have h := hr k
    have : |P * r - k| = P * |r - k / P| := by
      rw [← abs_of_pos hPpos, ← abs_mul, abs_of_pos hPpos, mul_sub, mul_div_cancel₀ _ hPpos.ne']
    rw [this]
    exact mul_le_mul_of_nonneg_left h hPpos.le
  have k1 := key A
  have k2 := key (A + 1)
  rw [abs_of_nonneg (by linarith)] at k1
  push_cast at k2
  rw [abs_of_nonpos (by linarith)] at k2
  -- the scaled difference
  have hm : |P * (u - r) - m * 2 ^ len| < P * ((1 : ℝ) / 2) ^ c := by
    have : P * (u - r) - m * 2 ^ len = P * ((u - r) - m / 2 ^ a) := by
      rw [hPa]; field_simp
    rw [this, abs_mul, abs_of_pos hPpos]
    exact mul_lt_mul_of_pos_left hlt hPpos
  rw [abs_lt] at hm
  obtain ⟨hm1, hm2⟩ := hm
  have hlen : ((2 : ℤ) ^ len : ℤ) = ((2 : ℝ) ^ len : ℝ) := by push_cast; rfl
  have e1 : ((W - m * 2 ^ len : ℤ) : ℝ) < A + 1 := by
    push_cast; nlinarith
  have e2 : (A : ℝ) - 1 < ((W - m * 2 ^ len : ℤ) : ℝ) := by
    push_cast; nlinarith
  have i1 : W - m * 2 ^ len < A + 1 := by exact_mod_cast e1
  have i2 : A - 1 < W - m * 2 ^ len := by exact_mod_cast e2
  have hWA : W = A + m * 2 ^ len := by omega
  have hmod : (blk w 0 (a + len) : ℤ) % 2 ^ len = (blk x 0 (a + len) : ℤ) % 2 ^ len := by
    change W % 2 ^ len = A % 2 ^ len
    rw [hWA, Int.add_mul_emod_self_right]
  exact block_eq_iff_emod.2 hmod i hi

/-! ### The gap sets -/

/-- Reals that, for all large `j`, stay `2^{-c j}` away from the grid `2^{-a j} ℤ`. -/
def Mgap (a c : ℕ → ℕ) : Set ℝ :=
  {d | ∀ᶠ j in atTop, ∀ m : ℤ, ((1 : ℝ) / 2) ^ c j ≤ |d - m / 2 ^ a j|}

lemma isMeagre_Mgap {a : ℕ → ℕ} (ha : StrictMono a) (c : ℕ → ℕ) : IsMeagre (Mgap a c) := by
  let E : ℕ → Set ℝ := fun j => {d | ∀ m : ℤ, ((1 : ℝ) / 2) ^ c j ≤ |d - m / 2 ^ a j|}
  have hE : ∀ j, IsClosed (E j) := fun j => by
    have : E j = ⋂ m : ℤ, {d : ℝ | ((1 : ℝ) / 2) ^ c j ≤ |d - m / 2 ^ a j|} := by
      ext d; simp [E]
    rw [this]
    exact isClosed_iInter fun m => isClosed_le continuous_const
      ((continuous_id.sub continuous_const).abs)
  have hcov : Mgap a c ⊆ ⋃ J : ℕ, ⋂ j ∈ Ici J, E j := by
    intro d hd
    obtain ⟨J, hJ⟩ := eventually_atTop.1 hd
    exact mem_iUnion.2 ⟨J, mem_iInter₂.2 fun j hj => hJ j hj⟩
  refine IsMeagre.mono hcov (isMeagre_iUnion fun J => IsNowhereDense.isMeagre ?_)
  have hcl : IsClosed (⋂ j ∈ Ici J, E j) := isClosed_biInter fun j _ => hE j
  rw [hcl.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hz)
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 : ℝ) / 2 < 1 by norm_num)
  set j := max J n
  have hj : n ≤ a j := le_trans (le_max_right J n) (ha.id_le j)
  set m : ℤ := ⌊z * 2 ^ a j⌋
  have h2 : (0 : ℝ) < 2 ^ a j := by positivity
  have hm1 := Int.floor_le (z * 2 ^ a j)
  have hm2 := Int.lt_floor_add_one (z * 2 ^ a j)
  have hdist : dist ((m : ℝ) / 2 ^ a j) z < ε := by
    rw [Real.dist_eq]
    have : (m : ℝ) / 2 ^ a j - z = ((m : ℝ) - z * 2 ^ a j) / 2 ^ a j := by
      field_simp
    rw [this, abs_div, abs_of_pos h2, div_lt_iff₀ h2]
    have hpow : ((1 : ℝ) / 2) ^ n * 2 ^ a j ≥ 1 := by
      rw [div_pow, one_pow, div_mul_eq_mul_div, one_mul, ge_iff_le, le_div_iff₀ (by positivity),
        one_mul]
      exact pow_le_pow_right₀ (by norm_num) hj
    rw [abs_lt]
    constructor <;> nlinarith
  have hmem := mem_iInter₂.1 (hball (Metric.mem_ball.2 hdist)) j (mem_Ici.2 (le_max_left _ _))
  have := hmem m
  simp only [sub_self, abs_zero] at this
  have : (0 : ℝ) < ((1 : ℝ) / 2) ^ c j := by positivity
  linarith

/-! ### Theorem 4 of Weiss: the rotated expansions -/

/-- Expansions of the translates `y + t - N` (`y ∈ X`, `N` an integer). -/
def Yrot (X : Set ℝ) (t : ℝ) : Set (ℕ → Bool) :=
  {x | ∃ y ∈ X, ∃ N : ℤ, IsExp x (y + t - N)}

/-- The set of all `y + m` with `y ∈ X` and `m ∈ M`. -/
def addSet (X M : Set ℝ) : Set ℝ := {z | ∃ x ∈ X, ∃ m ∈ M, z = x + m}

theorem isMeagre_xorSet_Yrot {X : Set ℝ}
    (hadd : ∀ M : Set ℝ, IsMeagre M → IsMeagre (addSet X M))
    {t : ℝ} {K : ℕ → Set ℝ} (hK : ∀ n, IsCompact (K n)) (hXK : ∀ y ∈ X, ∃ n, y + t ∈ K n)
    (hKd : ∀ n, ∀ r ∈ K n, ∀ (b : ℕ) (k : ℤ), r ≠ k / 2 ^ b)
    {e : ℕ → ℕ} (he : StrictMono e) :
    IsMeagre (xorSet (Yrot X t) (B e zeroSeq)) := by
  -- levels
  have hlev : ∀ j, ∃ c : ℕ, ∀ n ≤ j, ∀ r ∈ K n, ∀ k : ℤ,
      ((1 : ℝ) / 2) ^ c ≤ |r - k / 2 ^ e (j + 1)| := by
    intro j
    obtain ⟨c, hc⟩ := exists_level
      ((Finset.range (j + 1)).isCompact_biUnion fun n _ => hK n) (e (j + 1)) (by
        intro r hr k
        obtain ⟨n, -, hn⟩ := mem_iUnion₂.1 hr
        exact hKd n r hn _ k)
    exact ⟨c, fun n hn r hr k =>
      hc r (mem_iUnion₂.2 ⟨n, Finset.mem_range.2 (by omega), hr⟩) k⟩
  choose c hc using hlev
  let M'' : Set ℝ := ⋃ N : ℤ, (Homeomorph.addRight ((N : ℝ) - t)) ⁻¹' Mgap e c
  have hM'' : IsMeagre M'' :=
    isMeagre_iUnion fun N => isMeagre_preimage_homeomorph (isMeagre_Mgap he c) _
  refine IsMeagre.mono ?_ (isMeagre_preimage_val (hadd M'' hM''))
  rintro z ⟨x, ⟨y, hy, N, hx⟩, m, hm, hz⟩
  obtain ⟨n₀, hn₀⟩ := hXK y hy
  obtain ⟨J₀, hJ₀⟩ := eventually_atTop.1 hm
  refine ⟨y, hy, val z - (y + t - N) + t - N, ?_, by ring⟩
  refine mem_iUnion.2 ⟨N, ?_⟩
  change val z - (y + t - N) + t - N + (N - t) ∈ Mgap e c
  have hsimp : val z - (y + t - N) + t - N + (N - t) = val z - (y + t - N) := by ring
  rw [hsimp]
  refine eventually_atTop.2 ⟨max n₀ J₀, fun j hj => ?_⟩
  obtain ⟨i, hi₁, hi₂, hi₃⟩ := hJ₀ j (le_trans (le_max_right _ _) hj)
  have hlen : e j + (e (j + 1) - e j) = e (j + 1) := by
    have := he (Nat.lt_succ_self j); omega
  refine gap (len := e (j + 1) - e j) hx (isExp_val z) ⟨i - e j, by omega, ?_⟩ ?_
  · have hmi : m i = true := by simpa [zeroSeq] using hi₃
    rw [show e j + (i - e j) = i by omega, hz i, hmi]
    cases x i <;> simp
  · intro k
    rw [hlen]
    have h := hc j n₀ (le_trans (le_max_left _ _) hj) (y + t) hn₀ (k + N * 2 ^ e (j + 1))
    have h2 : (2 : ℝ) ^ e (j + 1) ≠ 0 := by positivity
    have : y + t - ((k + N * 2 ^ e (j + 1) : ℤ) : ℝ) / 2 ^ e (j + 1) =
        y + t - N - k / 2 ^ e (j + 1) := by
      push_cast; field_simp; ring
    rw [this] at h
    exact h

/-! ### One direction of the Bartoszyński–Judah characterization -/

/-- If the xor-sum of `Y` with `B e 0` is meagre, then there are groups `[G n, G (n + 1))` of
blocks and a sequence `h` such that every element of `Y` eventually agrees with `h` on a whole
block of each group. -/
theorem exists_template {Y : Set (ℕ → Bool)} {e : ℕ → ℕ} (he : StrictMono e)
    (hY : IsMeagre (xorSet Y (B e zeroSeq))) :
    ∃ G : ℕ → ℕ, StrictMono G ∧ ∃ h : ℕ → Bool, ∀ x ∈ Y, ∀ᶠ n in atTop,
      ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ ∀ i, e k ≤ i → i < e (k + 1) → x i = h i := by
  classical
  obtain ⟨e', he', -, q, hsub⟩ := exists_B_of_isMeagre hY
  let G : ℕ → ℕ := fun n =>
    Nat.rec (motive := fun _ => ℕ) 0 (fun _ g => max (g + 1) (e' (e g + 1))) n
  have hGs : ∀ n, G (n + 1) = max (G n + 1) (e' (e (G n) + 1)) := fun n => rfl
  have hG : StrictMono G := strictMono_nat_of_lt_succ fun n => by
    rw [hGs]; exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  refine ⟨G, hG, q, fun x hx => ?_⟩
  by_contra hcon
  rw [not_eventually] at hcon
  -- the bad groups
  let bad : ℕ → Prop := fun n =>
    ¬ ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ ∀ i, e k ≤ i → i < e (k + 1) → x i = q i
  let inBad : ℕ → Prop := fun i => ∃ n, bad n ∧ e (G n) ≤ i ∧ i < e (G (n + 1))
  let _ : DecidablePred inBad := Classical.decPred _
  let w : ℕ → Bool := fun i => if inBad i then q i else !x i
  have hw : w ∈ xorSet Y (B e zeroSeq) := by
    refine ⟨x, hx, fun i => Bool.xor (w i) (x i), ?_, fun i => by
      change w i = Bool.xor (x i) (Bool.xor (w i) (x i))
      cases w i <;> cases x i <;> rfl⟩
    refine Eventually.of_forall fun k => ?_
    rcases em (∃ n, bad n ∧ G n ≤ k ∧ k < G (n + 1)) with hk | hk
    · obtain ⟨n, hbad, hk₁, hk₂⟩ := hk
      have hb := hbad
      simp only [bad, not_exists, not_and, not_forall] at hb
      obtain ⟨i, hi₁, hi₂, hi₃⟩ := hb k hk₁ hk₂
      refine ⟨i, hi₁, hi₂, ?_⟩
      have hin : inBad i := ⟨n, hbad, le_trans (he.monotone hk₁) hi₁,
        lt_of_lt_of_le hi₂ (he.monotone (by omega))⟩
      simp only [w, hin, ↓reduceIte, zeroSeq]
      cases hq : q i <;> cases hxi : x i <;> simp_all
    · refine ⟨e k, le_rfl, he (Nat.lt_succ_self k), ?_⟩
      have hnin : ¬ inBad (e k) := by
        rintro ⟨n, hbad, h₁, h₂⟩
        exact hk ⟨n, hbad, he.le_iff_le.1 h₁, he.lt_iff_lt.1 h₂⟩
      simp only [w, hnin, ↓reduceIte, zeroSeq]
      cases x (e k) <;> simp
  obtain ⟨P₀, hP₀⟩ := eventually_atTop.1 (hsub hw)
  obtain ⟨n, hn, hbad⟩ := (frequently_atTop.1 hcon) P₀
  set p := e (G n)
  have hp : P₀ ≤ p := le_trans hn (le_trans (hG.id_le n) (he.id_le (G n)))
  obtain ⟨i, hi₁, hi₂, hi₃⟩ := hP₀ p hp
  apply hi₃
  have hin : inBad i := by
    refine ⟨n, hbad, le_trans (he'.id_le p) hi₁, lt_of_lt_of_le hi₂ ?_⟩
    calc e' (p + 1) ≤ G (n + 1) := by rw [hGs]; exact le_max_right _ _
      _ ≤ e (G (n + 1)) := he.id_le _
  simp only [w, hin, ↓reduceIte]

end TopologyByExample.OpenProblems.Solutions.TbeOp1756
