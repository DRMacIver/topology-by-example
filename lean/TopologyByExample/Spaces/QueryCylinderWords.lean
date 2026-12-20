/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ClopenBox
public import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.Theorems.DomainTheoryCore
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# A cylinder space coded by finite extension tests

Every binary path gives a table of answers to questions indexed by a finite prefix, a finite
set of labelled words, and a rational threshold. At each stage the negative answers select
a finite batch of words to keep permanently. A word of height `b` can also be supported by
eventual positive answers at a fixed threshold strictly above `b`. The resulting supports
are closed and meet every height interval arbitrarily deep along every path.

The basis and compactness argument are adapted from `Spaces.CodedCylinderSpace`. The use of
permanent words is motivated by Evgenii Pavlov's Adaptive construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.QueryCylinder

/-- Binary paths, also interpreted as tables of answers. -/
abbrev Paths := ℕ → Bool

/-- A word carries an index no larger than its depth. -/
structure Point where
  /-- Length of the binary word. -/
  depth : ℕ
  /-- The finite string. -/
  bits : Fin depth → Bool
  /-- The label index. -/
  idx : Fin (depth + 1)
  deriving DecidableEq

instance : Countable Point :=
  (show Function.Injective
    (fun x : Point ↦ (⟨x.depth, x.bits, x.idx⟩ : Σ n, (Fin n → Bool) × Fin (n + 1))) by
    rintro ⟨n, s, i⟩ ⟨m, t, j⟩ he
    cases he
    rfl).countable

/-- A labelled prefix. -/
def word (p : Paths) (n : ℕ) (i : Fin (n + 1)) : Point :=
  ⟨n, fun j ↦ p j, i⟩

/-- The empty word. -/
def root : Point := word (fun _ ↦ false) 0 0

instance : Infinite Point :=
  Infinite.of_injective (fun n ↦ word (fun _ ↦ false) n 0)
    (fun _ _ h ↦ congrArg Point.depth h)

/-- The first entry is a test threshold, the second a height and the third a threshold
for eventual positive answers. -/
def label : ℕ → ℚ × ℚ × ℚ := (exists_surjective_nat (ℚ × ℚ × ℚ)).choose

/-- Every triple occurs as a label. -/
theorem label_surjective : Function.Surjective label :=
  (exists_surjective_nat (ℚ × ℚ × ℚ)).choose_spec

/-- The middle component of the label. -/
def height (x : Point) : ℚ := (label x.idx).2.1

/-- A finite prefix, current finite set and test threshold. -/
abbrev Query := (Σ n, Fin n → Bool) × Finset Point × ℚ

/-- Query locations use only even coordinates. -/
def pos (q : Query) := 2 * (Countable.exists_injective_nat Query).choose q

/-- A query at a given path and depth. -/
def query (p : Paths) (n : ℕ) (F : Finset Point) (t : ℚ) : Query :=
  (⟨n, fun j ↦ p j⟩, F, t)

/-- Indices entering the permanent set at the current stage. -/
def failed (p : Paths) (n : ℕ) (F : Finset Point) : Finset (Fin (n + 1)) :=
  Finset.univ.filter fun i ↦ (label i).1 < (label i).2.1 ∧
    p (pos (query p n F (label i).1)) = false

/-- Permanent words chosen before stage `n`. -/
def state (p : Paths) : ℕ → Finset Point
  | 0 => ∅
  | n + 1 => state p n ∪ (failed p n (state p n)).image (word p n)

/-- The answer at stage `n` and threshold `t`. -/
def test (p : Paths) (n : ℕ) (t : ℚ) : Bool := p (pos (query p n (state p n) t))

/-- The threshold passes from stage `n` on. -/
def persists (p : Paths) (t : ℚ) (n : ℕ) : Prop := ∀ m ≥ n, test p m t = true

/-- A word's support is confined to its cylinder. An odd bit ensures nonempty support.
When all odd bits vanish, only the root, permanent words, and words with a persistent
higher threshold remain. -/
def supp (x : Point) : Set Paths :=
  {p | (∀ i : Fin x.depth, p i = x.bits i) ∧
    (x.depth = 0 ∨ p (2 * x.depth + 1) = true ∨
      ((label x.idx).1 < height x ∧ test p x.depth (label x.idx).1 = false) ∨
      (height x < (label x.idx).2.2 ∧ persists p (label x.idx).2.2 x.depth))}

/-- All paths support the root. -/
theorem root_supp (p : Paths) : p ∈ supp root := ⟨fun i ↦ Fin.elim0 i, Or.inl rfl⟩

/-- Each word has nonempty support. -/
theorem supp_nonempty (x : Point) : (supp x).Nonempty := by
  let p : Paths := fun i ↦ if h : i < x.depth then x.bits ⟨i, h⟩ else true
  refine ⟨p, fun i ↦ by simp [p], Or.inr (Or.inl ?_)⟩
  simp only [p, dite_eq_right (show ¬2 * x.depth + 1 < x.depth by omega)]

/-- A path in the support determines its prefix. -/
theorem supp_sub {x : Point} {p : Paths} (hp : p ∈ supp x) :
    supp x ⊆ PiNat.cylinder p x.depth := by
  intro q hq
  exact PiNat.mem_cylinder_iff.mpr fun i hi ↦
    (hq.1 ⟨i, hi⟩).trans (hp.1 ⟨i, hi⟩).symm

/-- A canonical word always has support inside the cylinder of the path defining it. -/
theorem supp_word (p : Paths) (n : ℕ) (i : Fin (n + 1)) :
    supp (word p n i) ⊆ PiNat.cylinder p n :=
  fun _ h ↦ PiNat.mem_cylinder_iff.mpr fun j hj ↦ h.1 ⟨j, hj⟩

private theorem local_bit (k : ℕ) : IsLocallyConstant (fun p : Paths ↦ p k) :=
  (IsLocallyConstant.iff_continuous _).mpr (continuous_apply k)

private theorem local_bits (n : ℕ) :
    IsLocallyConstant (fun p : Paths ↦ fun i : Fin n ↦ p i) := by
  refine (IsLocallyConstant.iff_eventually_eq _).mpr fun p ↦ ?_
  filter_upwards [eventually_all.mpr fun i : Fin n ↦ (local_bit i).eventually_eq p] with q h
  exact funext h

private theorem local_query {n : ℕ} (hs : IsLocallyConstant (fun p ↦ state p n)) (t : ℚ) :
    IsLocallyConstant (fun p ↦ test p n t) := by
  refine (IsLocallyConstant.iff_eventually_eq _).mpr fun p ↦ ?_
  filter_upwards [hs.eventually_eq p, (local_bits n).eventually_eq p,
    (local_bit (pos (query p n (state p n) t))).eventually_eq p] with q he hb h
  unfold test query
  rw [he, hb]
  exact h

private theorem local_state (n : ℕ) : IsLocallyConstant (fun p ↦ state p n) := by
  induction n with
  | zero => exact IsLocallyConstant.const ∅
  | succ n ih =>
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun p ↦ ?_
    filter_upwards [ih.eventually_eq p, (local_bits n).eventually_eq p,
      eventually_all.mpr fun i : Fin (n + 1) ↦
        (local_query ih (label i).1).eventually_eq p] with q he hb ht
    have hw : word q n = word p n := by unfold word; rw [hb]
    have hf : failed q n (state q n) = failed p n (state p n) := by
      apply Finset.filter_congr
      exact fun i _ ↦ and_congr_right fun _ ↦ iff_of_eq (congrArg (· = false) (ht i))
    rw [state, state, hf, he, hw]

/-- Each answer depends locally constantly on the path. -/
theorem local_test (n : ℕ) (t : ℚ) : IsLocallyConstant (fun p ↦ test p n t) :=
  local_query (local_state n) t

/-- Support gates are closed, even for paths with inconsistent answers. -/
theorem closed_supp (x : Point) : IsClosed (supp x) := by
  unfold supp
  simp only [ofPred_and, ofPred_or]
  apply IsClosed.inter
  · change IsClosed {p : Paths | ∀ i : Fin x.depth, p i = x.bits i}
    rw [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_eq (continuous_apply _) continuous_const
  apply IsClosed.union isClosed_const
  apply IsClosed.union ((local_bit _).isClosed_fiber _)
  apply IsClosed.union (isClosed_const.inter ((local_test _ _).isClosed_fiber _))
  apply IsClosed.inter isClosed_const
  unfold persists
  simp only [ofPred_forall]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
    (local_test _ _).isClosed_fiber _

/-- Every open height interval is represented arbitrarily deep along every path. -/
theorem deep_word (p : Paths) {a b : ℚ} (hab : a < b) (d : ℕ) :
    ∃ n > d, ∃ i : Fin (n + 1), a < height (word p n i) ∧ height (word p n i) < b ∧
      p ∈ supp (word p n i) := by
  obtain ⟨t, hat, htb⟩ := exists_between hab
  by_cases hs : ∃ N, persists p t N
  · obtain ⟨N, hN⟩ := hs
    obtain ⟨q, haq, hqt⟩ := exists_between hat
    obtain ⟨k, hk⟩ := label_surjective (a, q, t)
    let n := max (max N k) (d + 1)
    let i : Fin (n + 1) := ⟨k, by dsimp [n]; omega⟩
    have he : label i = (a, q, t) := hk
    refine ⟨n, by dsimp [n]; omega, i, ?_, ?_, fun _ ↦ rfl,
      Or.inr (Or.inr (Or.inr ?_))⟩
    · exact (show a < (label i).2.1 by rw [he]; exact haq)
    · exact (show (label i).2.1 < b by rw [he]; exact hqt.trans htb)
    · change (label i).2.1 < (label i).2.2 ∧ persists p (label i).2.2 n
      rw [he]
      exact ⟨hqt, fun m hm ↦ hN m (by dsimp [n] at hm; omega)⟩
  obtain ⟨q, htq, hqb⟩ := exists_between htb
  obtain ⟨k, hk⟩ := label_surjective (t, q, b)
  unfold persists at hs
  push Not at hs
  obtain ⟨n, hn, h⟩ := hs (max k (d + 1))
  let i : Fin (n + 1) := ⟨k, by omega⟩
  have he : label i = (t, q, b) := hk
  refine ⟨n, by omega, i, ?_, ?_, fun _ ↦ rfl, Or.inr (Or.inr (Or.inl ?_))⟩
  · exact (show a < (label i).2.1 by rw [he]; exact hat.trans htq)
  · exact (show (label i).2.1 < b by rw [he]; exact hqb)
  · change (label i).1 < (label i).2.1 ∧ test p n (label i).1 = false
    rw [he]
    exact ⟨htq, Bool.eq_false_iff.mpr h⟩

/-- Cylinders refine every neighbourhood in the path space. -/
theorem exists_cyl {U : Set Paths} (hu : IsOpen U) {p : Paths} (hp : p ∈ U) :
    ∃ n, PiNat.cylinder p n ⊆ U := by
  obtain ⟨W, ⟨q, n, rfl⟩, h, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hp hu
  exact ⟨n, by rw [PiNat.mem_cylinder_iff_eq.mp h]; exact hs⟩

/-- Cylinders are clopen. -/
theorem clopen_cyl (p : Paths) (n : ℕ) : IsClopen (PiNat.cylinder p n) := by
  refine ⟨?_, PiNat.isOpen_cylinder _ p n⟩
  rw [PiNat.cylinder_eq_pi]
  exact isClosed_set_pi fun i _ ↦ isClosed_singleton

/-- Basic sets confine supports to a clopen region, bound heights and omit finitely many words. -/
def basic (U : Clopens Paths) (a : ℚ) (F : Finset Point) : Set Point :=
  {x | supp x ⊆ U ∧ height x < a ∧ x ∉ F}

instance : TopologicalSpace Point :=
  generateFrom {W | ∃ U a F, W = basic U a F}

/-- The punctured sets with bounded heights and restricted supports form a basis. -/
theorem basis : IsTopologicalBasis {W | ∃ U a F, W = basic U a F} := by
  classical
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨U, a, F, rfl⟩ _ ⟨V, b, G, rfl⟩ x ⟨hx, hy⟩
    refine ⟨_, ⟨U ⊓ V, min a b, F ∪ G, rfl⟩, ?_, ?_⟩
    · exact ⟨subset_inter hx.1 hy.1, lt_min hx.2.1 hy.2.1, by simp [hx.2.2, hy.2.2]⟩
    · rintro z ⟨hz, h, hf⟩
      simp only [Finset.mem_union, not_or] at hf
      exact ⟨⟨fun _ hp ↦ (hz hp).1, (lt_min_iff.mp h).1, hf.1⟩,
        fun _ hp ↦ (hz hp).2, (lt_min_iff.mp h).2, hf.2⟩
  · exact eq_univ_of_forall fun x ↦
      ⟨_, ⟨⊤, height x + 1, ∅, rfl⟩, subset_univ _, by simp, by simp⟩

/-- Every basic set is open. -/
theorem open_basic (U : Clopens Paths) (a : ℚ) (F : Finset Point) :
    IsOpen (basic U a F) := basis.isOpen ⟨U, a, F, rfl⟩

instance : SecondCountableTopology Point := by
  have : Countable (Clopens Paths) := Clopens.countable_iff_secondCountable.mpr inferInstance
  apply basis.secondCountableTopology
  exact (countable_range (fun t : Clopens Paths × ℚ × Finset Point ↦
    basic t.1 t.2.1 t.2.2)).mono (by rintro _ ⟨U, a, F, rfl⟩; exact ⟨(U, a, F), rfl⟩)

instance : T1Space Point where
  t1 x := by
    classical
    apply isOpen_compl_iff.mp
    refine isOpen_iff_forall_mem_open.mpr fun y hy ↦
      ⟨_, ?_, open_basic ⊤ (height y + 1) {x}, subset_univ _, by simp, by simpa using hy⟩
    exact fun z hz ↦ by simpa using hz.2.2

private theorem shallow_finite (N : ℕ) : {x : Point | x.depth ≤ N}.Finite := by
  let f : (Σ n : Fin (N + 1), (Fin n.val → Bool) × Fin (n.val + 1)) → Point :=
    fun z ↦ ⟨z.1.val, z.2.1, z.2.2⟩
  apply (finite_range f).subset
  rintro ⟨n, w, i⟩ (h : n ≤ N)
  exact ⟨⟨⟨n, Nat.lt_succ_of_le h⟩, w, i⟩, rfl⟩

/-- A finite set of words has bounded depth. -/
theorem bound_depth (F : Finset Point) : ∃ n, ∀ x ∈ F, x.depth ≤ n := by
  obtain ⟨n, hn⟩ := (F.finite_toSet.image Point.depth).bddAbove
  exact ⟨n, fun _ hx ↦ hn (mem_image_of_mem _ hx)⟩

private theorem patch {U : Clopens Paths} {a b : ℚ} {F : Finset Point}
    (hab : a < b) {𝒰 : Set (Set Point)} (ho : ∀ W ∈ 𝒰, IsOpen W)
    (hc : basic U b F ⊆ ⋃₀ 𝒰) (p : Paths) (hp : p ∈ U) :
    ∃ W ∈ 𝒰, ∃ k : ℕ, ∀ x : Point, height x < a → k < x.depth →
      ∀ z ∈ supp x, z ∈ PiNat.cylinder p k → x ∈ W := by
  obtain ⟨d, hd⟩ := exists_cyl U.isOpen hp
  obtain ⟨l, hl⟩ := bound_depth F
  obtain ⟨n, hn, i, h₁, h₂, hs⟩ := deep_word p hab (max d l)
  have hmem : word p n i ∈ basic U b F :=
    ⟨(supp_sub hs).trans ((PiNat.cylinder_anti p ((le_max_left d l).trans hn.le)).trans hd),
      h₂, fun h ↦ (not_lt.mpr (hl _ h)) (lt_of_le_of_lt (le_max_right d l) hn)⟩
  obtain ⟨W, hw, hm⟩ := hc hmem
  obtain ⟨_, ⟨V, c, G, rfl⟩, hv, hsub⟩ := basis.exists_subset_of_mem_open hm (ho W hw)
  obtain ⟨e, he⟩ := exists_cyl V.isOpen (hv.1 hs)
  obtain ⟨j, hj⟩ := bound_depth G
  refine ⟨W, hw, max e j, fun x hx hdepth z hz hzp ↦ hsub ⟨?_, hx.trans (h₁.trans hv.2.1), ?_⟩⟩
  · apply (supp_sub hz).trans
    apply (PiNat.cylinder_anti z hdepth.le).trans
    rw [PiNat.mem_cylinder_iff_eq.mp hzp]
    exact (PiNat.cylinder_anti p (le_max_left _ _)).trans he
  · exact fun h ↦ (hj x h).not_gt (lt_of_le_of_lt (le_max_right e j) hdepth)

/-- Lowering the height bound gives a way-below pair of basic neighbourhoods. -/
theorem wayBelow_basic (U : Clopens Paths) {a b : ℚ} (hab : a < b) (F : Finset Point) :
    WayBelowOpen (basic U a F) (basic U b F) := by
  classical
  have hs : basic U a F ⊆ basic U b F := fun x hx ↦ ⟨hx.1, hx.2.1.trans hab, hx.2.2⟩
  refine ⟨hs, fun 𝒰 ho hc ↦ ?_⟩
  choose! W hw k hk using patch hab ho hc
  obtain ⟨I, hi, hfin, hcov⟩ := U.isClosed.isCompact.elim_finite_subcover_image
    (b := (U : Set Paths)) (c := fun p ↦ PiNat.cylinder p (k p))
    (fun _ _ ↦ PiNat.isOpen_cylinder _ _ _)
    (fun p hp ↦ mem_iUnion₂.mpr ⟨p, hp, PiNat.self_mem_cylinder _ _⟩)
  obtain ⟨N, hn⟩ := (hfin.image k).bddAbove
  have hrest : (basic U a F \ ⋃₀ (W '' I)).Finite := by
    apply (shallow_finite N).subset
    rintro x ⟨hx, hm⟩
    change x.depth ≤ N
    by_contra! h
    obtain ⟨z, hz⟩ := supp_nonempty x
    obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.mp (hcov (hx.1 hz))
    exact hm ⟨W p, mem_image_of_mem _ hp,
      hk p (hi hp) x hx.2.1 (lt_of_le_of_lt (hn (mem_image_of_mem _ hp)) h) z hz hzp⟩
  obtain ⟨J, hj, hjf, hjc⟩ := hrest.isCompact.elim_finite_subcover_image ho
    (by rw [← sUnion_eq_biUnion]; exact sdiff_subset.trans (hs.trans hc))
  refine ⟨W '' I ∪ J, union_subset (image_subset_iff.mpr fun p hp ↦ hw p (hi hp)) hj,
    (hfin.image W).union hjf, ?_⟩
  rw [sUnion_union]
  rw [← sUnion_eq_biUnion] at hjc
  exact fun x hx ↦ or_iff_not_imp_left.mpr fun h ↦ hjc ⟨hx, h⟩

instance : CoreCompactSpace Point where
  exists_wayBelowOpen W hw x hx := by
    obtain ⟨_, ⟨U, b, F, rfl⟩, hb, hs⟩ := basis.exists_subset_of_mem_open hx hw
    obtain ⟨a, ha, hab⟩ := exists_between hb.2.1
    exact ⟨_, open_basic U a F, ⟨hb.1, ha, hb.2.2⟩,
      WayBelowOpen.mono subset_rfl (wayBelow_basic U hab F) hs⟩

end TopologyByExample.QueryCylinder
