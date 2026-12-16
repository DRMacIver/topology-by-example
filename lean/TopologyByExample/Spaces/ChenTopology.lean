/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Tactic.Linarith
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.SparseTwin036

/-!
# `TopologyByExample.Spaces.ChenTopology`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ChenLocalization
section _Consolidated_001

/-!
# Finite localization for a non-sober Scott dcpo

We adapt Appendix A of Yuxu Chen's *A non-sober core-compact meet-continuous
dcpo*. Rapid growth of the finite alphabets lets us use blocks of fixed length.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

/-- The next alphabet encodes the whole powerset of the preceding alphabet. -/
def size : ℕ → ℕ
  | 0 => 2
  | n+1 => 2 ^ size n + 2 ^ ((n + 2) ^ 2)

/-- The finite alphabet at position j. -/
abbrev Letter (j : ℕ) := Fin (size j)

/-- Sets of omitted letters. -/
abbrev Mask := ∀ j : ℕ, Finset (Letter j)

private theorem large (j : ℕ) : 2 ^ ((j + 1)^2) ≤ size j := by
  cases j with
  | zero => decide
  | succ j => exact Nat.le_add_left _ _

private theorem tall (j : ℕ) : j * 2 ^ j < size j := by
  have hl := Nat.lt_two_pow_self (n := j)
  calc
    _ < 2 ^ j * 2 ^ j := Nat.mul_lt_mul_of_pos_right hl (by positivity)
    _ = 2 ^ (j + j) := (pow_add _ _ _).symm
    _ ≤ 2 ^ ((j + 1)^2) := Nat.pow_le_pow_right (by decide) (by nlinarith)
    _ ≤ _ := large _

/-- The uncompressed width bound. -/
def Narrow (A : Mask) : Prop := ∀ j, (A j).card ≤ 2 ^ j

/-- Localization of every point by a family of narrow masks. -/
def Covers (S : Set Mask) : Prop :=
  (∀ A ∈ S, Narrow A) ∧ ∀ x : ∀ j, Letter j, ∃ A ∈ S, ∀ᶠ j in atTop, x j ∈ A j

/-- The localization cardinal for these alphabets. -/
def κ : Cardinal.{0} := sInf {k | ∃ S : Set Mask, Covers S ∧ #S = k}

private theorem chosen : ∃ S : Set Mask, Covers S ∧ #S = κ := by
  change κ ∈ {k | ∃ S : Set Mask, Covers S ∧ #S = k}
  refine csInf_mem ⟨_, range (fun x : ∀ j, Letter j ↦ fun j ↦ ({x j} : Finset _)),
    ⟨?_, ?_⟩, rfl⟩
  · rintro _ ⟨x, rfl⟩ j
    simp only [Finset.card_singleton]
    exact Nat.one_le_two_pow
  · exact fun x ↦ ⟨_, mem_range_self x, Eventually.of_forall fun _ ↦ Finset.mem_singleton_self _⟩


private def zeroLetter (j : ℕ) : Letter j := ⟨0, (Nat.zero_le _).trans_lt (tall j)⟩

/-- The cardinal of the recursion is uncountable. -/
theorem large_κ : ℵ₀ < κ := by
  obtain ⟨S, hs, hc⟩ := chosen
  rw [← hc]
  by_contra! h
  obtain ⟨A, ha, _⟩ := hs.2 zeroLetter
  obtain ⟨s, rfl⟩ := (le_aleph0_iff_set_countable.mp h).exists_eq_range ⟨A, ha⟩
  have avoid (j : ℕ) : ∃ l : Letter j, l ∉ (Finset.range j).biUnion fun i ↦ s i j := by
    have hle := Finset.card_biUnion_le_card_mul (Finset.range j) (fun i ↦ s i j)
      (2 ^ j) fun i _ ↦ hs.1 _ (mem_range_self i) j
    rw [Finset.card_range] at hle
    obtain ⟨l, _, hl⟩ := Finset.exists_mem_notMem_of_card_lt_card
      (t := (Finset.univ : Finset (Letter j)))
      (by simpa [Letter] using hle.trans_lt (tall j))
    exact ⟨l, hl⟩
  choose x hx using avoid
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hs.2 x
  obtain ⟨j, hj, hij⟩ := (hi.and (eventually_gt_atTop i)).exists
  exact hx j (Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr hij, hj⟩)

/-- The stages of the construction. -/
abbrev Stage := κ.ord.ToType

/-- The initial ordinal has the required cardinality. -/
theorem card_stage : #Stage = κ := mk_ord_toType _

/-- A smaller family misses a tail choice. -/
theorem escape {H : Set Mask} (hc : #H < κ) (hw : ∀ A ∈ H, ∀ j, (A j).card ≤ 2 ^ j) :
    ∃ f : ∀ j, Letter j, ∀ A ∈ H, ∃ᶠ j in atTop, f j ∉ A j := by
  by_contra! h
  exact hc.not_ge (csInf_le' (s := {k | ∃ S : Set Mask, Covers S ∧ #S = k})
    ⟨H, ⟨hw, h⟩, rfl⟩)

private theorem enum : ∃ S : Stage → Mask, (∀ i, Narrow (S i)) ∧
    ∀ x : ∀ j, Letter j, ∃ i, ∀ᶠ j in atTop, x j ∈ S i j := by
  obtain ⟨F, hf, hc⟩ := chosen
  let e := Classical.choice (Cardinal.eq.mp (card_stage.trans hc.symm))
  refine ⟨fun i ↦ (e i).val, fun i ↦ hf.1 _ (e i).property, fun x ↦ ?_⟩
  obtain ⟨A, ha, he⟩ := hf.2 x
  obtain ⟨i, hi⟩ := e.surjective ⟨A, ha⟩
  exact ⟨i, by simpa only [hi]⟩

private def code (j : ℕ) : Finset (Letter j) ↪ Letter (j + 1) :=
  Classical.choice (Function.Embedding.nonempty_of_card_le (by
    rw [Fintype.card_finset, Fintype.card_fin, Fintype.card_fin]
    exact Nat.le_add_right _ _))

private def pre {α β : Type} (e : α ↪ β) (F : Finset β) :=
  F.preimage e e.injective.injOn

private theorem pre_card {α β : Type} (e : α ↪ β) (F : Finset β) :
    (pre e F).card ≤ F.card :=
  Finset.card_le_card_of_injOn e (fun _ h ↦ Finset.mem_preimage.mp h) e.injective.injOn


private def first (a : Stage) : ∀ j, Finset (Finset (Letter j)) :=
  fun j ↦ pre (code j) (enum.choose a (j + 1))

private theorem first_width (a : Stage) (j : ℕ) : (first a j).card ≤ 2 ^ (j+1) :=
  (pre_card _ _).trans (enum.choose_spec.1 a _)

private theorem first_hits (x : Mask) :
    ∃ a, ∀ᶠ j in atTop, x j ∈ first a j := by
  let f : ∀ j, Letter j
    | 0 => zeroLetter 0
    | j+1 => code j (x j)
  obtain ⟨a, ha⟩ := enum.choose_spec.2 f
  obtain ⟨n, hn⟩ := eventually_atTop.mp ha
  exact ⟨a, eventually_atTop.mpr ⟨n, fun j hj ↦
    (Finset.mem_preimage (hf := (code j).injective.injOn)).mpr (hn (j+1) (by omega))⟩⟩

private abbrev Block (m i : ℕ) (a : Stage) :=
  ∀ r : Fin m, ↥(first a (m * i+r.val))

private def blockCode (m i : ℕ) (a : Stage) (hi : m * m ≤ i) :
    Block m i a ↪ Letter i := by
  apply Classical.choice
  apply Function.Embedding.nonempty_of_card_le
  rw [Fintype.card_pi, Fintype.card_fin]
  calc
    _ ≤ ∏ _r : Fin m, 2 ^ (m * (i+1)) := by
      apply Finset.prod_le_prod
      intro r _
      rw [Fintype.card_coe]
      exact (first_width _ _).trans (Nat.pow_le_pow_right (by decide)
        (by rw [Nat.mul_add, Nat.mul_one]; omega))
    _ = 2 ^ (m * (i+1) * m) := by
      rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← pow_mul]
    _ ≤ 2 ^ ((i+1)^2) := by
      apply Nat.pow_le_pow_right (by decide)
      nlinarith [Nat.mul_le_mul_right (i + 1) hi]
    _ ≤ _ := large _


private def project {m i : ℕ} {a : Stage} (j : ℕ) (hm : 0 < m) (he : i = j / m)
    (v : Block m i a) : Finset (Letter j) :=
  let r : Fin m := ⟨j % m, Nat.mod_lt j hm⟩
  let eq : m * i+r.val = j := he.symm ▸ Nat.div_add_mod j m
  eq ▸ (v r).val

private def compress (m : ℕ) (hm : 0 < m) (a b : Stage) (j : ℕ) :
    Finset (Finset (Letter j)) :=
  if h : m * m ≤ j / m then
    (pre (blockCode m (j / m) a h) (enum.choose b (j / m))).image
      (project j hm rfl)
  else ∅

private theorem compress_width (m : ℕ) (hm : 0 < m) (a b : Stage) (j : ℕ) :
    (compress m hm a b j).card ≤ 2 ^ (j / m) := by
  unfold compress
  split
  · exact Finset.card_image_le.trans ((pre_card _ _).trans (enum.choose_spec.1 b _))
  · simp

private theorem compress_hits (m : ℕ) (hm : 0 < m) (x : Mask) :
    ∃ a b, ∀ᶠ j in atTop, x j ∈ compress m hm a b j := by
  obtain ⟨a, ha⟩ := first_hits x
  obtain ⟨n, hn⟩ := eventually_atTop.mp ha
  let v (i : ℕ) (hi : n ≤ i) : Block m i a :=
    fun r ↦ ⟨x _, hn _ (hi.trans ((Nat.le_mul_of_pos_left i hm).trans (Nat.le_add_right _ _)))⟩
  let f (i : ℕ) : Letter i :=
    if h : m * m ≤ i ∧ n ≤ i then blockCode m i a h.1 (v i h.2) else zeroLetter i
  obtain ⟨b, hb⟩ := enum.choose_spec.2 f
  obtain ⟨l, hl⟩ := eventually_atTop.mp hb
  refine ⟨a, b, eventually_atTop.mpr ⟨(m * m + n + l) * m, fun j hj ↦ ?_⟩⟩
  have hdiv := (Nat.le_div_iff_mul_le hm).mpr hj
  have hi : m * m ≤ j / m ∧ n ≤ j / m := by omega
  have hcode := hl (j / m) (by omega)
  change f _ ∈ _ at hcode
  rw [show f (j / m) = _ from dite_eq_left hi] at hcode
  rw [compress, dite_eq_left hi.1]
  refine Finset.mem_image.mpr ⟨v _ hi.2, ?_, ?_⟩
  · rw [pre, Finset.mem_preimage]
    exact hcode
  · have cast_x {l k : ℕ} (h : l = k) : (h ▸ x l : Finset (Letter k)) = x k := by
      subst l; rfl
    exact cast_x (Nat.div_add_mod j m)

/-- We can localize arbitrary sequences of subsets with a reduced width exponent. -/
theorem localization (m : ℕ) (hm : 0 < m) :
    ∃ F : Stage → ∀ j, Finset (Finset (Letter j)),
      (∀ a j, (F a j).card ≤ 2 ^ (j / m)) ∧ ∀ x : Mask, ∃ a, ∀ᶠ j in atTop, x j ∈ F a j := by
  let e : Stage ≃ Stage × Stage := Classical.choice (Cardinal.eq.mp (by
    simp only [mk_prod, lift_id, card_stage, Cardinal.mul_eq_self large_κ.le]))
  refine ⟨fun a ↦ compress m hm (e a).1 (e a).2, fun _ ↦ compress_width _ _ _ _, fun x ↦ ?_⟩
  obtain ⟨a, b, hab⟩ := compress_hits m hm x
  obtain ⟨i, hi⟩ := e.surjective (a,b)
  exact ⟨i, by simpa only [hi]⟩

end TopologyByExample.Chen

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ChenCapacity
section _Consolidated_002

/-!
# Height bounds and a cofinal family of masks

The number of letters that may be omitted decreases as height increases.
A small drop in height allows a union of several masks on the tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

/-- One plus the allowed number of omitted letters. -/
def cap (t : ℝ) (j : ℕ) : ℕ := 2 ^ ⌊(1 - t) * j⌋₊

/-- Compatibility of omissions with a positive height. -/
def Fits (t : ℝ) (A : Mask) : Prop := ∀ j, (A j).card < cap t j


/-- Lower heights permit more omissions. -/
theorem cap_anti {s t : ℝ} (hst : s ≤ t) (j : ℕ) : cap t j ≤ cap s j :=
  Nat.pow_le_pow_right (by decide)
    (Nat.floor_mono (mul_le_mul_of_nonneg_right (sub_le_sub_left hst _) (by positivity)))

/-- Even the highest level permits the empty mask. -/
theorem cap_pos (t : ℝ) (j : ℕ) : 0 < cap t j := by unfold cap; positivity

/-- The bound at any nonnegative height fits the localization width. -/
theorem cap_le {t : ℝ} (ht : 0 ≤ t) (j : ℕ) : cap t j ≤ 2 ^ j := by
  simpa [cap] using cap_anti ht j

/-- A positive height gap absorbs an exponential factor with a smaller exponent. -/
theorem gap {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∃ m : ℕ, 0 < m ∧ ∀ j, 2 ^ (j / m) * cap t j ≤ cap s j := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr hst)
  refine ⟨n + 1, Nat.succ_pos _, fun j ↦ ?_⟩
  unfold cap
  rw [← pow_add]
  apply Nat.pow_le_pow_right (by decide)
  apply Nat.le_floor
  have hdiv : (↑(j / (n + 1)) : ℝ) ≤ ↑j * (1 / (↑n + 1)) := by
    simpa [div_eq_mul_inv] using (Nat.cast_div_le (α := ℝ) (m := j) (n := n+1))
  rw [Nat.cast_add]
  refine (add_le_add (hdiv.trans (mul_le_mul_of_nonneg_left hn.le (Nat.cast_nonneg _)))
    (Nat.floor_le (mul_nonneg (sub_nonneg.mpr ht) (Nat.cast_nonneg j)))).trans ?_
  exact le_of_eq (by ring)

/-- On a tail, a drop in height at least doubles the capacity. -/
theorem double {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∀ᶠ j in atTop, 2 * cap t j ≤ cap s j := by
  obtain ⟨m, hm, h⟩ := gap hst ht
  filter_upwards [eventually_ge_atTop m] with j hj
  apply le_trans _ (h j)
  apply Nat.mul_le_mul_right
  have h1 : 1 ≤ j / m := (Nat.le_div_iff_mul_le hm).mpr (by simpa)
  simpa using Nat.pow_le_pow_right (n := 2) (by decide) h1

/-- Bound the size of a union of a bounded family of masks. -/
theorem union_lt {α : Type} {S : Finset α} {j c n : ℕ}
    (A : α → Finset (Letter j)) (hc : 0 < c) (hn : 0 < n)
    (hs : S.card ≤ n) (ha : ∀ i ∈ S, (A i).card < c) :
    (S.biUnion A).card < n * c := by
  have h := Finset.card_biUnion_le_card_mul S A (c - 1) (fun i hi ↦ by
    have := ha i hi
    omega)
  exact lt_of_le_of_lt (h.trans (Nat.mul_le_mul_right _ hs))
    (Nat.mul_lt_mul_of_pos_left (by omega) hn)

/-- A small collection of masks suffices after a fixed drop in height. -/
theorem cofinal {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∃ R : Stage → Mask, (∀ a, Fits s (R a)) ∧
      ∀ A, Fits t A → ∃ a, ∀ᶠ j in atTop, A j ⊆ R a j := by
  obtain ⟨m, hm, hg⟩ := gap hst ht
  obtain ⟨F, hw, hf⟩ := localization m hm
  let B := fun a j ↦ (F a j).filter fun E ↦ E.card < cap t j
  refine ⟨fun a j ↦ (B a j).biUnion id, fun a j ↦ ?_, fun A hA ↦ ?_⟩
  · apply lt_of_lt_of_le _ (hg j)
    apply union_lt id (cap_pos _ _) (by positivity)
    · exact (Finset.card_filter_le _ _).trans (hw a j)
    · exact fun E he ↦ (Finset.mem_filter.mp he).2
  · obtain ⟨a, ha⟩ := hf A
    refine ⟨a, ?_⟩
    filter_upwards [ha] with j hj
    exact fun l hl ↦ Finset.mem_biUnion.mpr ⟨A j, Finset.mem_filter.mpr ⟨hj, hA j⟩, hl⟩

/-- The data indexing a reference mask. -/
abbrev Key := ℚ × ℚ × Stage

/-- The mask covering a family of configurations from below in the order. -/
def refMask (b : Key) : Mask :=
  if h : (b.1 : ℝ) < b.2.1 ∧ (b.2.1 : ℝ) ≤ 1 then (cofinal h.1 h.2).choose b.2.2
  else fun _ ↦ ∅

/-- For any prescribed loss of height one reference covers the original tail. -/
theorem reference {s t : ℝ} (hst : s < t) (ht : t ≤ 1) {A : Mask} (hA : Fits t A) :
    ∃ b, Fits s (refMask b) ∧ ∀ᶠ j in atTop, A j ⊆ refMask b j := by
  obtain ⟨u, hsu, hut⟩ := exists_rat_btwn hst
  obtain ⟨v, huv, hvt⟩ := exists_rat_btwn hut
  have hv := hvt.le.trans ht
  obtain ⟨a, ha⟩ := (cofinal huv hv).choose_spec.2 A fun j ↦
    (hA j).trans_le (cap_anti hvt.le j)
  have he : refMask (u,v,a) = (cofinal huv hv).choose a := by
    simp [refMask, huv, hv]
  refine ⟨(u,v,a), ?_⟩
  rw [he]
  exact ⟨fun j ↦ ((cofinal huv hv).choose_spec.1 a j).trans_le (cap_anti hsu.le j), ha⟩


/-- One reference can absorb successive masks on increasingly late tails. -/
theorem diagonal {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∃ m : ℕ, 0 < m ∧ ∀ A : ℕ → Mask, (∀ i, Fits t (A i)) →
      ∃ b, Fits s (refMask b) ∧
        ∀ᶠ j in atTop, ∀ i, m * i ≤ j → A i j ⊆ refMask b j := by
  obtain ⟨u, hsu, hut⟩ := exists_between hst
  obtain ⟨m, hm, hg⟩ := gap hut ht
  refine ⟨m, hm, fun A hA ↦ ?_⟩
  let B : Mask := fun j ↦ (Finset.range (j / m + 1)).biUnion fun i ↦ A i j
  have hb : Fits u B := by
    intro j
    apply lt_of_lt_of_le _ (hg j)
    apply union_lt (fun i ↦ A i j) (cap_pos _ _) (by positivity)
    · rw [Finset.card_range]
      exact Nat.lt_two_pow_self
    · exact fun i _ ↦ hA i j
  obtain ⟨b, hfit, he⟩ := reference hsu (hut.le.trans ht) hb
  refine ⟨b, hfit, ?_⟩
  filter_upwards [he] with j hj
  intro i hi l hl
  have hij := (Nat.le_div_iff_mul_le hm).mpr (Nat.mul_comm m i ▸ hi)
  exact hj (Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hij), hl⟩)

end TopologyByExample.Chen

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.ChenInsertion
section _Consolidated_003

/-!
# Adding individual points and chains

We adapt the two insertions of Lemma 6.1 in Yuxu Chen's
*A non-sober core-compact meet-continuous dcpo*. At a new stage,
a single choice of letters will exclude all earlier positive points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

/-- Height zero allows all masks. Other heights have bounded omissions. -/
@[ext] structure Point where
  /-- Height. -/
  h : ℝ
  /-- The letters omitted at each coordinate. -/
  A : Mask
  /-- Height is nonnegative. -/
  low : 0 ≤ h
  /-- No point has height one. -/
  high : h < 1
  /-- Capacity is respected at positive heights. -/
  fits : 0 < h → Fits h A

instance : PartialOrder Point where
  le p q := p.h ≤ q.h ∧ ∀ j, q.A j ⊆ p.A j
  le_refl _ := ⟨le_rfl, fun _ ↦ Finset.Subset.refl _⟩
  le_trans _ _ _ hp hq := ⟨hp.1.trans hq.1, fun j ↦ (hq.2 j).trans (hp.2 j)⟩
  le_antisymm p q hp hq :=
    Point.ext (hp.1.antisymm hq.1) (funext fun j ↦ (hp.2 j).antisymm (hq.2 j) |>.symm)

/-- A point of the full zero layer. -/
def floorPt (A : Mask) : Point := ⟨0, A, le_rfl, zero_lt_one, fun h ↦ (lt_irrefl _ h).elim⟩

/-- A finite initial sequence of masks. -/
abbrev Word := Σ n : ℕ, ∀ j : Fin n, Finset (Letter j.val)

/-- Initial word of a mask. -/
def initWord (A : Mask) (n : ℕ) : Word := ⟨n, fun j ↦ A j.val⟩

/-- A chain converging coordinatewise, eventually matching each finite prefix. -/
structure Approaches (s : ℕ → Point) (p : Point) : Prop where
  /-- Increasing order. -/
  mono : Monotone s
  /-- Upper bound. -/
  le : ∀ n, s n ≤ p
  /-- The heights converge from below. -/
  height : ∀ t < p.h, ∀ᶠ n in atTop, t < (s n).h
  /-- Each coordinate stabilizes. -/
  coord : ∀ j, ∀ᶠ n in atTop, (s n).A j = p.A j

/-- The cut determines where the prefix gives way to the enlarged tail. -/
def Tracks (s : ℕ → Point) (p : Point) (b : Key) : Prop :=
  Approaches s p ∧ ∀ n, (s n).h < p.h ∧ ∃ k ≥ n,
    (∀ j < k, (s n).A j = p.A j) ∧ ∀ j ≥ k, refMask b j ⊆ (s n).A j

/-- Data used to request points and chains. -/
abbrev Request := (ℚ × Word × Key) ⊕ (Stage × ℕ × Key)


/-- A legal request for a single point with the given prefix. -/
def Legal (t : ℝ) (w : Word) (b : Key) : Prop :=
  0 < t ∧ t < 1 ∧ (∀ i : Fin w.1, (w.2 i).card < cap t i.val) ∧
    ∀ j ≥ w.1, (refMask b j).card + 1 < cap t j

/-- A point fulfilling a prefix request. -/
def Matches (p : Point) (t : ℝ) (w : Word) (b : Key) : Prop :=
  p.h = t ∧ (∀ i : Fin w.1, p.A i.val = w.2 i) ∧ ∀ j ≥ w.1, refMask b j ⊆ p.A j

/-- The letters of the escape function are omitted throughout a tail. -/
def Omits (f : ∀ j, Letter j) (p : Point) : Prop := ∀ᶠ j in atTop, f j ∈ p.A j

/-- An admissible singleton request can always be served. -/
theorem seed_for (f : ∀ j, Letter j) {t : ℝ} {w : Word} {b : Key} (h : Legal t w b) :
    ∃ p : Point, Matches p t w b ∧ Omits f p := by
  let A : Mask := fun j ↦ if hj : j < w.1 then w.2 ⟨j, hj⟩ else insert (f j) (refMask b j)
  have ha : Fits t A := by
    intro j
    dsimp [A]
    split
    · exact h.2.2.1 _
    · rename_i hj
      exact (Finset.card_insert_le _ _).trans_lt (h.2.2.2 _ (le_of_not_gt hj))
  refine ⟨⟨t, A, h.1.le, h.2.1, fun _ ↦ ha⟩, ⟨rfl, ?_, ?_⟩, ?_⟩
  · intro i
    simp [A, i.isLt]
  · intro j hj
    change refMask b j ⊆ A j
    simp only [A, hj.not_gt, ↓reduceDIte]
    exact Finset.subset_insert _ _
  · filter_upwards [eventually_ge_atTop w.1] with j hj
    simp [A, hj.not_gt]

/-- Every reference fitting the target height can be added to the tails of a
chain approximating the target point. -/
theorem chain_for (f : ∀ j, Letter j) {p : Point} (hp : 0 < p.h)
    {b : Key} (hb : Fits p.h (refMask b)) :
    ∃ s, Tracks s p b ∧ ∀ n, Omits f (s n) := by
  obtain ⟨u, hu, hr, ht⟩ := exists_seq_strictMono_tendsto' hp
  have hgap (n : ℕ) := eventually_atTop.mp (double (hr n).2 p.high.le)
  choose l hl using hgap
  let k := fun n ↦ max n ((Finset.range (n + 1)).sup l)
  have hk : Monotone k := by
    intro n m h
    exact max_le_max h (Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h)))
  have hnk (n) : n ≤ k n := le_max_left _ _
  let tail : Mask := fun j ↦ insert (f j) (p.A j ∪ refMask b j)
  let A := fun n j ↦ if j < k n then p.A j else tail j
  have ha (n : ℕ) : Fits (u n) (A n) := by
    intro j
    dsimp [A]
    split
    · exact (p.fits hp j).trans_le (cap_anti (hr n).2.le j)
    · rename_i hj
      have hlk : l n ≤ k n := le_trans (Finset.le_sup (f := l) (Finset.mem_range.mpr
        (Nat.lt_succ_self n))) (le_max_right _ _)
      have hcap := hl n j (hlk.trans (le_of_not_gt hj))
      have h1 := p.fits hp j
      have h2 := hb j
      have h3 := Finset.card_union_le (p.A j) (refMask b j)
      exact lt_of_le_of_lt (Finset.card_insert_le _ _) (by omega)
  let s : ℕ → Point := fun n ↦ ⟨u n, A n, (hr n).1.le,
    (hr n).2.trans p.high, fun _ ↦ ha n⟩
  have hs (j) : p.A j ⊆ tail j :=
    Finset.Subset.trans Finset.subset_union_left (Finset.subset_insert _ _)
  refine ⟨s, ⟨⟨?_, ?_, (tendsto_order.mp ht).1, ?_⟩, ?_⟩, ?_⟩
  · intro n m h
    refine ⟨hu.monotone h, fun j ↦ ?_⟩
    change A m j ⊆ A n j
    have := hk h
    dsimp [A]
    split_ifs <;> first | exact Finset.Subset.refl _ | exact hs j | omega
  · intro n
    refine ⟨(hr n).2.le, fun j ↦ ?_⟩
    change p.A j ⊆ A n j
    dsimp [A]
    split <;> first | exact Finset.Subset.refl _ | exact hs j
  · intro j
    filter_upwards [eventually_gt_atTop j] with n hn
    simp [s, A, hn.trans_le (hnk n)]
  · intro n
    refine ⟨(hr n).2, k n, hnk n, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp [s, A, hj]
    · change refMask b j ⊆ A n j
      simp only [A, hj.not_gt, ↓reduceIte]
      exact Finset.Subset.trans Finset.subset_union_right (Finset.subset_insert _ _)
  · intro n
    filter_upwards [eventually_ge_atTop (k n)] with j hj
    simp [s, A, hj.not_gt, tail]

end TopologyByExample.Chen

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.ChenSelection
section _Consolidated_004

/-!
# Selection of a sub-dcpo

The recursion follows Section 6 of Yuxu Chen's *A non-sober core-compact
meet-continuous dcpo*. Each request occurs cofinally often. All new points
omit the letters of an escape function on a tail, unless the stage is empty
and represented by a point at height zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

private theorem initial (a : Stage) : #(Iio a) < κ := by
  have he : Cardinal.ord #Stage = typeLT Stage := by
    rw [card_stage, Ordinal.type_toType]
  simpa only [card_stage] using Cardinal.mk_Iio_lt a he

private theorem closed_initial (a : Stage) : #(Iic a) < κ := by
  have he : Iic a = insert a (Iio a) := by
    ext b
    change b ≤ a ↔ b = a ∨ b < a
    exact le_iff_eq_or_lt
  rw [he, mk_insert (by simp : a ∉ Iio a)]
  exact Cardinal.add_lt_of_lt large_κ.le (initial a) (one_lt_aleph0.trans large_κ)

private def schedule : Stage ≃ Request × Stage := by
  have hk := large_κ.le
  have hr : #ℚ ≤ κ := mk_le_aleph0.trans hk
  have hw : #Word ≤ κ := mk_le_aleph0.trans hk
  refine Classical.choice (Cardinal.eq.mp ?_)
  simp only [Request, Key, mk_prod, mk_sum, lift_id, card_stage, mk_nat,
    Cardinal.mul_eq_self hk, Cardinal.add_eq_self hk,
    Cardinal.mul_eq_right hk hr (mk_ne_zero _), Cardinal.mul_eq_right hk hw (mk_ne_zero _),
    Cardinal.mul_eq_right hk hk aleph0_ne_zero]

private theorem later (t : Request) (b : Stage) :
    ∃ a, b < a ∧ (schedule a).1 = t := by
  by_contra! h
  have he (i : Stage) : schedule.symm (t, i) ≤ b := by
    by_contra! hlt
    exact h _ hlt (by simp)
  let f : Stage → Iic b := fun i ↦ ⟨_, he i⟩
  have hi : Function.Injective f := by
    intro i j hij
    exact (Prod.mk.inj (schedule.symm.injective (congrArg Subtype.val hij))).2
  exact (closed_initial b).not_ge (card_stage.ge.trans (mk_le_of_injective hi))

private abbrev History (a : Stage) := ∀ b : Stage, b < a → ℕ → Point

private def Earlier {a : Stage} (old : History a) (q : Point) :=
  ∀ b (h : b < a) m, 0 < (old b h m).h → ¬old b h m ≤ q

private theorem escape_old {a : Stage} (old : History a) :
    ∃ f, ∀ p, Omits f p → Earlier old p := by
  let M := fun i : Iio a × ℕ ↦ old i.1 i.1.property i.2
  let H := {i | 0 < (M i).h}
  have hc : #(H) < κ := by
    apply (mk_set_le H).trans_lt
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact Cardinal.mul_lt_of_lt large_κ.le (initial a) large_κ
  let F := fun i : H ↦ (M i.val).A
  have hfit : ∀ A ∈ range F, ∀ j, (A j).card ≤ 2 ^ j := by
    rintro _ ⟨i, rfl⟩ j
    exact ((M i.val).fits i.property j).le.trans (cap_le (M i.val).low j)
  obtain ⟨f, hf⟩ := escape (mk_range_le.trans_lt hc) hfit
  refine ⟨f, fun p hp b h m hb hle ↦ ?_⟩
  let i : H := ⟨(⟨b,h⟩,m), hb⟩
  obtain ⟨j, hj, hmem⟩ := ((hf _ (mem_range_self i)).and_eventually hp).exists
  exact hj (hle.2 j hmem)

private structure Good (a : Stage) (old : History a) (s : ℕ → Point) : Prop where
  reverse : ∀ n, Earlier old (s n)
  shape : (∀ n, s n = s 0) ∨ ∃ b, ∃ h : b < a, ∃ m, Approaches s (old b h m)
  seed : ∀ (t : ℚ) w b, (schedule a).1 = .inl (t,w,b) → Legal t w b → Matches (s 0) t w b
  chain : ∀ c (h : c < a) m b, (schedule a).1 = .inr (c,m,b) →
    0 < (old c h m).h → Fits (old c h m).h (refMask b) → Tracks s (old c h m) b

private theorem good_exists (a : Stage) (old : History a) : ∃ s, Good a old s := by
  obtain ⟨f, hf⟩ := escape_old old
  have fallback : ∃ s : ℕ → Point, (∀ n, Earlier old (s n)) ∧ ∀ n, s n = s 0 := by
    refine ⟨fun _ ↦ floorPt (fun _ ↦ ∅), fun _ b h m hb hle ↦ ?_, fun _ ↦ rfl⟩
    exact hb.not_ge hle.1
  rcases he : (schedule a).1 with ⟨t,w,b⟩|⟨c,m,b⟩
  · by_cases h : Legal t w b
    · obtain ⟨p, hp, ho⟩ := seed_for f h
      refine ⟨fun _ ↦ p, fun _ ↦ hf p ho, Or.inl fun _ ↦ rfl, ?_, ?_⟩
      · simpa [he] using (fun _ : Legal t w b ↦ hp)
      · simp [he]
    · obtain ⟨s, hs, hs'⟩ := fallback
      exact ⟨s, hs, Or.inl hs', by simp [he, h], by simp [he]⟩
  · by_cases h : ∃ h : c < a, 0 < (old c h m).h ∧ Fits (old c h m).h (refMask b)
    · obtain ⟨h, hp, hb⟩ := h
      obtain ⟨s, ht, ho⟩ := chain_for f hp hb
      refine ⟨s, fun n ↦ hf _ (ho n), Or.inr ⟨c,h,m,ht.1⟩, by simp [he], ?_⟩
      rintro i hi j d hd _ _
      rw [he] at hd
      simp only [Sum.inr.injEq, Prod.mk.injEq] at hd
      obtain ⟨rfl, rfl, rfl⟩ := hd
      exact ht
    · obtain ⟨s, hs, hs'⟩ := fallback
      refine ⟨s, hs, Or.inl hs', by simp [he], ?_⟩
      rintro i hi j d hd hp hb
      rw [he] at hd
      simp only [Sum.inr.injEq, Prod.mk.injEq] at hd
      obtain ⟨rfl, rfl, rfl⟩ := hd
      exact (h ⟨hi,hp,hb⟩).elim


private def rows : Stage → ℕ → Point := wellFounded_lt.fix
  (fun a old ↦ (good_exists a old).choose)

private theorem good (a : Stage) : Good a (fun b _ ↦ rows b) (rows a) := by
  conv_rhs => rw [rows, WellFounded.fix_eq]
  exact (good_exists _ _).choose_spec

/-- The stage constraints used in the order and topology arguments. -/
structure Selected (P : Stage → ℕ → Point) : Prop where
  /-- An earlier positive point is never below a later point. -/
  rank : ∀ a b n m, 0 < (P a n).h → P a n ≤ P b m → b ≤ a
  /-- Each stage is constant or converges to an earlier point. -/
  shape : ∀ a, (∀ n, P a n = P a 0) ∨ ∃ b m, Approaches (P a) (P b m)
  /-- Every legal prefix request occurs. -/
  seed : ∀ (t : ℚ) w b, Legal t w b → ∃ a, Matches (P a 0) t w b
  /-- Every positive point can be reached along chains accommodating any fitting reference. -/
  chain : ∀ c m b, 0 < (P c m).h → Fits (P c m).h (refMask b) →
    ∃ a, Tracks (P a) (P c m) b

/-- The stage recursion realizes the selection requirements. -/
theorem selection : ∃ P, Selected P := by
  refine ⟨rows, ?_, ?_, ?_, ?_⟩
  · exact fun a b n m ha hle ↦ le_of_not_gt fun h ↦ (good b).reverse m a h n ha hle
  · intro a
    rcases (good a).shape with h|⟨b, _, m, he⟩
    · exact Or.inl h
    · exact Or.inr ⟨b,m,he⟩
  · intro t w b h
    have hne : Nonempty Stage := Cardinal.mk_ne_zero_iff.mp
      (card_stage.symm ▸ (aleph0_pos.trans large_κ).ne')
    obtain ⟨a, _, ha⟩ := later (.inl (t,w,b)) (Classical.choice hne)
    exact ⟨a, (good a).seed t w b ha h⟩
  · intro c m b hp hb
    obtain ⟨a, h, ha⟩ := later (.inr (c,m,b)) c
    exact ⟨a, (good a).chain c h m b ha hp hb⟩

end TopologyByExample.Chen

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.ChenTopology
section _Consolidated_005

/-!
# The topology of the selected points

An open neighbourhood imposes a strict lower bound on height and restricts
a finite number of sets of omitted letters. A directed set with a positive
point has a cofinal part in a single stage, as in Proposition 6.2 of Yuxu
Chen's *A non-sober core-compact meet-continuous dcpo*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample

open Chen

/-- The zero layer together with the selected positive points. -/
@[ext] structure ChenDcpo where
  /-- The point in the ambient height and mask order. -/
  val : Point
  /-- A positive point must have been selected by the recursion. -/
  mem : val.h = 0 ∨ ∃ a n, val = selection.choose a n

namespace ChenDcpo

/-- The natural order inherited from the height and mask order. -/
instance : PartialOrder ChenDcpo := PartialOrder.lift val (fun _ _ h ↦ ChenDcpo.ext h)

/-- The point at a selected position. -/
def pt (a : Stage) (n : ℕ) : ChenDcpo := ⟨selection.choose a n, Or.inr ⟨a,n,rfl⟩⟩

/-- Every mask occurs at height zero. -/
def ground (A : Mask) : ChenDcpo := ⟨floorPt A, Or.inl rfl⟩

instance : Nonempty ChenDcpo := ⟨ground fun _ ↦ ∅⟩

/-- The basic neighbourhoods used to define the topology. -/
def cyl (t : ℝ) (A : Mask) (n : ℕ) :=
  {x : ChenDcpo | t < x.val.h ∧ ∀ j < n, x.val.A j ⊆ A j}

instance : TopologicalSpace ChenDcpo where
  IsOpen U := ∀ x ∈ U, ∃ t < x.val.h, ∃ n, cyl t x.val.A n ⊆ U
  isOpen_univ x _ := ⟨-1, by linarith [x.val.low], 0, subset_univ _⟩
  isOpen_inter _ _ h1 h2 x hx := by
    obtain ⟨u, hu, n, hn⟩ := h1 x hx.1
    obtain ⟨v, hv, m, hm⟩ := h2 x hx.2
    refine ⟨max u v, max_lt hu hv, max n m, fun y hy ↦ ⟨hn ?_, hm ?_⟩⟩
    · exact ⟨lt_of_le_of_lt (le_max_left _ _) hy.1,
        fun j hj ↦ hy.2 j (hj.trans_le (le_max_left _ _))⟩
    · exact ⟨lt_of_le_of_lt (le_max_right _ _) hy.1,
        fun j hj ↦ hy.2 j (hj.trans_le (le_max_right _ _))⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨s, hs, hx⟩ := hx
    obtain ⟨t, ht, n, hn⟩ := h s hs x hx
    exact ⟨t, ht, n, hn.trans (subset_sUnion_of_mem hs)⟩

/-- Cylinders are open. -/
theorem open_cyl (t : ℝ) (A : Mask) (n : ℕ) : IsOpen (cyl t A n) :=
  fun _ hx ↦ ⟨t, hx.1, n, fun _ hy ↦
    ⟨hy.1, fun j hj ↦ (hy.2 j hj).trans (hx.2 j hj)⟩⟩

/-- Specialisation gives exactly the order used in the construction. -/
theorem spec_iff {x y : ChenDcpo} : SpecLE x y ↔ x ≤ y := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    have hc (t) (ht : t < x.val.h) (n) :=
      h _ (open_cyl t x.val.A n) ⟨ht, fun _ _ ↦ Finset.Subset.refl _⟩
    refine ⟨le_of_not_gt fun ht ↦ (lt_irrefl _ (hc _ ht 0).1), fun j ↦ ?_⟩
    exact (hc (-1) (by linarith [x.val.low]) (j+1)).2 j (Nat.lt_succ_self _)
  · intro h U ho hx
    obtain ⟨t, ht, n, hn⟩ := ho x hx
    exact hn ⟨ht.trans_le h.1, fun j _ ↦ h.2 j⟩

instance : T0Space ChenDcpo := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (le_antisymm (spec_iff.mp (not_not.mp h)) (spec_iff.mp hy))

instance : SecondCountableTopology ChenDcpo := by
  let B := fun d : ℚ × Word ↦ {x : ChenDcpo | (d.1 : ℝ) < x.val.h ∧
    ∀ i : Fin d.2.1, x.val.A i.val ⊆ d.2.2 i}
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range B)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨d, rfl⟩ x hx
    exact ⟨_, hx.1, d.2.1, fun _ hy ↦
      ⟨hy.1, fun i ↦ (hy.2 i.val i.isLt).trans (hx.2 i)⟩⟩
  · intro x U hx ho
    obtain ⟨t, ht, n, hn⟩ := ho x hx
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn ht
    exact ⟨_, mem_range_self (f := B) (r, initWord x.val.A n),
      ⟨hr', fun _ ↦ Finset.Subset.refl _⟩,
      fun _ hy ↦ hn ⟨hr.trans hy.1, fun j hj ↦ hy.2 ⟨j,hj⟩⟩⟩

/-- A point in the closure dominating a set is already its specialisation supremum. -/
theorem lub_of_closure {D : Set ChenDcpo} {x : ChenDcpo} (hx : x ∈ closure D)
    (h : ∀ y ∈ D, y ≤ x) : IsSpecLUB D x := by
  refine ⟨fun y hy ↦ spec_iff.mpr (h y hy), fun z hz ↦ ?_⟩
  exact closure_minimal (show D ⊆ closure {z} from fun y hy ↦ hz y hy) isClosed_closure hx


/-- The order approximation at a stage implies topological convergence. -/
theorem tendsto_pt {a : Stage} {x : ChenDcpo}
    (ha : Approaches (selection.choose a) x.val) : Tendsto (pt a) atTop (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U ho hx
  obtain ⟨t, ht, n, hn⟩ := ho x hx
  have he : ∀ᶠ m in atTop, ∀ j ∈ Finset.range n, (selection.choose a m).A j = x.val.A j :=
    (eventually_all_finset _).mpr fun j _ ↦ ha.coord j
  filter_upwards [he, ha.height t ht] with m hm htm
  exact hn ⟨htm, fun j hj ↦ (hm j (Finset.mem_range.mpr hj)).subset⟩

private theorem stage_limit (a : Stage) (S : Set ℕ) (hs : S.Nonempty) :
    ∃ x ∈ closure (pt a '' S), ∀ n ∈ S, pt a n ≤ x := by
  obtain ⟨i, hi⟩ := hs
  rcases selection.choose_spec.shape a with h|⟨b, m, h⟩
  · refine ⟨pt a i, subset_closure (mem_image_of_mem _ hi), fun n _ ↦ ?_⟩
    change selection.choose a n ≤ selection.choose a i
    rw [h n, h i]
  by_cases hb : BddAbove S
  · exact ⟨pt a (sSup S), subset_closure (mem_image_of_mem _ (Nat.sSup_mem ⟨i, hi⟩ hb)),
      fun n hn ↦ h.mono (le_csSup hb hn)⟩
  refine ⟨pt b m, mem_closure_iff.mpr ?_, fun n _ ↦ h.le n⟩
  intro U ho hu
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    ((tendsto_pt (a := a) (x := pt b m) h).eventually (ho.eventually_mem hu))
  obtain ⟨n, hn, hkn⟩ := not_bddAbove_iff.mp hb k
  exact ⟨pt a n, hk n hkn.le, mem_image_of_mem _ hn⟩

private theorem positive_limit (D : Set ChenDcpo) (hd : DirectedOn SpecLE D)
    (hp : ∃ x ∈ D, 0 < x.val.h) : ∃ x ∈ closure D, ∀ y ∈ D, y ≤ x := by
  let A := {a | ∃ n, pt a n ∈ D ∧ 0 < (pt a n).val.h}
  have ha : A.Nonempty := by
    obtain ⟨x, hx, hpos⟩ := hp
    obtain ⟨a,n,he⟩ := x.mem.resolve_left hpos.ne'
    obtain rfl := ChenDcpo.ext (x := x) (y := pt a n) he
    exact ⟨a, n, hx, hpos⟩
  obtain ⟨a, ⟨i, hi, hip⟩, hmin⟩ := wellFounded_lt.has_min A ha
  let S := {n | pt a n ∈ D}
  obtain ⟨x, hx, hle⟩ := stage_limit a S ⟨i, hi⟩
  refine ⟨x, closure_mono (image_subset_iff.mpr subset_rfl) hx, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, haz, hyz⟩ := hd _ hi _ hy
  have hpos := hip.trans_le (spec_iff.mp haz).1
  obtain ⟨b,m,he⟩ := z.mem.resolve_left hpos.ne'
  obtain rfl := ChenDcpo.ext (x := z) (y := pt b m) he
  have hba : b ≤ a := selection.choose_spec.rank a b i m hip (spec_iff.mp haz)
  have hbe := hba.antisymm (le_of_not_gt (hmin b ⟨m, hz, hpos⟩))
  subst b
  exact (spec_iff.mp hyz).trans (hle m hz)

private theorem ground_limit (D : Set ChenDcpo) (hn : D.Nonempty)
    (hd : DirectedOn SpecLE D) (hz : ∀ x ∈ D, x.val.h = 0) :
    ∃ x ∈ closure D, ∀ y ∈ D, y ≤ x := by
  classical
  obtain ⟨d, hd'⟩ := hn
  have minimize (j : ℕ) : ∃ z ∈ D, ∀ y ∈ D, z.val.A j ⊆ y.val.A j := by
    have he : ∃ n : ℕ, ∃ z ∈ D, (z.val.A j).card = n := ⟨_,d,hd',rfl⟩
    obtain ⟨z, hz, hcard⟩ := Nat.find_spec he
    refine ⟨z, hz, fun y hy ↦ ?_⟩
    obtain ⟨w, hw, hzw, hyw⟩ := hd z hz y hy
    have hle : (z.val.A j).card ≤ (w.val.A j).card :=
      hcard.le.trans (Nat.find_min' he ⟨w, hw, rfl⟩)
    rw [← Finset.eq_of_subset_of_card_le ((spec_iff.mp hzw).2 j) hle]
    exact (spec_iff.mp hyw).2 j
  choose z hm hsub using minimize
  let A : Mask := fun j ↦ (z j).val.A j
  refine ⟨ground A, mem_closure_iff.mpr ?_, fun y hy ↦
    ⟨(hz y hy).le, fun j ↦ hsub j y hy⟩⟩
  intro U ho hu
  obtain ⟨t, ht, n, hn⟩ := ho _ hu
  suffices ∃ y ∈ D, ∀ j < n, y.val.A j ⊆ A j by
    obtain ⟨y, hy, h⟩ := this
    exact ⟨y, hn ⟨lt_of_lt_of_le ht y.val.low, h⟩, hy⟩
  clear hn
  induction n with
  | zero => exact ⟨d, hd', fun _ hj ↦ (Nat.not_lt_zero _ hj).elim⟩
  | succ n ih =>
    obtain ⟨y, hy, h⟩ := ih
    obtain ⟨w, hw, hyw, hzw⟩ := hd y hy _ (hm n)
    refine ⟨w, hw, fun j hj ↦ ?_⟩
    rcases (Nat.lt_succ_iff.mp hj).eq_or_lt with rfl|hl
    · exact (spec_iff.mp hzw).2 _
    · exact ((spec_iff.mp hyw).2 j).trans (h j hl)

instance : DSpace ChenDcpo where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    have h : ∃ x ∈ closure D, ∀ y ∈ D, y ≤ x := by
      by_cases hp : ∃ x ∈ D, 0 < x.val.h
      · exact positive_limit D hd hp
      · push Not at hp
        exact ground_limit D hn hd fun x hx ↦ (hp x hx).antisymm x.val.low
    obtain ⟨x, hx, hle⟩ := h
    exact ⟨x, lub_of_closure hx hle, hx⟩

end ChenDcpo

end TopologyByExample

end
end _Consolidated_005
