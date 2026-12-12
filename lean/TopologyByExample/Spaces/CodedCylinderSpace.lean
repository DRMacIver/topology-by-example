/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ClopenBox
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Semicontinuity.Basic
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A countable second countable core-compact space without local compactness

Each finite binary word is assigned a rational height and a closed support
inside its cylinder. A basic open set imposes a strict upper bound on height
and confines supports to a clopen set, with finitely many deletions. Lowering
the height bound gives a way-below neighbourhood.

An infinite binary sequence codes a subset of words. The support test
ensures that the closed subspace supported at the code of a neighbourhood
of the empty word meets that neighbourhood in a set without a highest word.
Upper semicontinuity of height then rules out compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CodedCylinderSpace

/-- Binary sequences, also used as codes for subsets of the space. -/
abbrev Paths := ℕ → Bool

/-- A point is a finite binary word. -/
structure Point where
  /-- The length of the word. -/
  depth : ℕ
  /-- The letter at each position. -/
  bits : Fin depth → Bool

instance : Countable Point :=
  (show Function.Injective (fun x : Point ↦ (⟨x.depth, x.bits⟩ : Σ n, Fin n → Bool)) by
    rintro ⟨n, s⟩ ⟨m, t⟩ he
    cases he
    rfl).countable

/-- The empty word. -/
def root : Point := ⟨0, fun _ ↦ false⟩

/-- Initial word of a path. -/
def word (p : Paths) (n : ℕ) : Point := ⟨n, fun i ↦ p i⟩

instance : Nontrivial Point :=
  ⟨root, word (fun _ ↦ false) 1, fun h ↦ Nat.zero_ne_one (congrArg Point.depth h)⟩

/-- An injection of words into the naturals. -/
def idx := (Countable.exists_injective_nat Point).choose

/-- Each word is recorded after its own last bit. -/
def pos (x : Point) := Nat.pair x.depth (idx x)

private theorem pos_injective : Function.Injective pos := by
  intro x y he
  have h := congrArg (fun n ↦ (Nat.unpair n).2) he
  apply (Countable.exists_injective_nat Point).choose_spec
  simpa [pos, idx] using h

/-- A surjective enumeration of labels. -/
def labels := (exists_surjective_nat (ℚ × ℚ × ℕ)).choose

/-- Heights and witness parameters assigned to a depth, with unbounded repetition. -/
def label (n : ℕ) := labels (Nat.unpair n).1

private theorem repeat_label (q r : ℚ) (N d : ℕ) :
    ∃ n > d, label n = (q, r, N) := by
  obtain ⟨k, hk⟩ := (exists_surjective_nat (ℚ × ℚ × ℕ)).choose_spec (q, r, N)
  exact ⟨Nat.pair k (d + 1), Nat.right_le_pair _ _, by simpa [label, labels] using hk⟩

/-- The height of a word depends only on its depth. -/
def height (x : Point) : ℚ := (label x.depth).1

/-- The path marks every sufficiently deep word in a specified height interval. -/
def full (p : Paths) (q r : ℚ) (N : ℕ) : Prop :=
  ∀ k ≥ N, q < (label k).1 → (label k).1 < r → p (pos (word p k)) = true

/-- The closed support of a word. A marked nonempty word can be supported only
if its label witnesses a full interval above its height. -/
def supp (x : Point) : Set Paths :=
  {p | (∀ i : Fin x.depth, p i = x.bits i) ∧
    (x.depth = 0 ∨ p (pos x) = false ∨
      (height x < (label x.depth).2.1 ∧
        full p (height x) (label x.depth).2.1 (label x.depth).2.2))}

private theorem supp_nonempty (x : Point) : (supp x).Nonempty := by
  let p : Paths := fun i ↦ if h : i < x.depth then x.bits ⟨i, h⟩ else false
  exact ⟨p, fun i ↦ by simp [p], Or.inr (Or.inl (by
    have h : x.depth ≤ pos x := Nat.left_le_pair _ _
    simp [p, not_lt.mpr h]))⟩

private theorem supp_sub {x : Point} {p : Paths} (hp : p ∈ supp x) :
    supp x ⊆ PiNat.cylinder p x.depth := by
  intro q hq
  exact PiNat.mem_cylinder_iff.mpr fun i hi ↦
    (hq.1 ⟨i, hi⟩).trans (hp.1 ⟨i, hi⟩).symm

private theorem continuous_bit (k : ℕ) :
    Continuous (fun p : Paths ↦ p (pos (word p k))) := by
  let f : (Fin k → Bool) → ℕ := fun s ↦ pos ⟨k, s⟩
  have hf : Continuous f := continuous_of_discreteTopology
  have hg : Continuous (fun p : Paths ↦ f (fun i ↦ p i)) :=
    hf.comp (continuous_pi fun i ↦ continuous_apply i.val)
  apply continuous_iff_continuousAt.mpr
  intro p
  have he := hg.continuousAt.preimage_mem_nhds (isOpen_discrete
    {f (fun i ↦ p i)} |>.mem_nhds (x := f (fun i ↦ p i)) rfl)
  apply (continuous_apply (A := fun _ : ℕ ↦ Bool) (f (fun i ↦ p i))).continuousAt.congr
  exact Filter.eventually_of_mem he fun q hq ↦ congrArg q (Eq.symm hq)

private theorem closed_supp (x : Point) : IsClosed (supp x) := by
  unfold supp
  simp only [ofPred_and, ofPred_or]
  apply IsClosed.inter
  · change IsClosed {p : Paths | ∀ i : Fin x.depth, p i = x.bits i}
    rw [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_eq (continuous_apply _) continuous_const
  apply IsClosed.union (isClosed_const)
  apply IsClosed.union (isClosed_eq (continuous_apply _) continuous_const)
  apply IsClosed.inter isClosed_const
  unfold full
  simp only [ofPred_forall]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_eq (continuous_bit k) continuous_const

private theorem word_supported (p : Paths) (n : ℕ)
    (h : p (pos (word p n)) = false ∨
      (label n).1 < (label n).2.1 ∧ full p (label n).1 (label n).2.1 (label n).2.2) :
    p ∈ supp (word p n) := ⟨fun _ ↦ rfl, Or.inr h⟩

private theorem higher_word {p : Paths} {a b : ℚ} {N : ℕ} (hab : a < b)
    (hf : full p a b N) (d : ℕ) :
    ∃ n > d, a < height (word p n) ∧ height (word p n) < b ∧
      p ∈ supp (word p n) ∧ p (pos (word p n)) = true := by
  obtain ⟨q, hq, hq'⟩ := exists_between hab
  obtain ⟨n, hn, he⟩ := repeat_label q b N (max N d)
  have hh : (label n).1 = q := by rw [he]
  have ha : a < (label n).1 := hh.symm ▸ hq
  have hb : (label n).1 < b := hh.symm ▸ hq'
  refine ⟨n, lt_of_le_of_lt (le_max_right _ _) hn, ha, hb, ?_,
    hf n ((le_max_left _ _).trans hn.le) (hh.symm ▸ hq) (hh.symm ▸ hq')⟩
  apply word_supported
  right
  rw [he]
  exact ⟨hq', fun k hk h₁ ↦ hf k hk (hq.trans h₁)⟩

private theorem deep_word (p : Paths) {a b : ℚ} (hab : a < b) (d : ℕ) :
    ∃ n > d, a < height (word p n) ∧ height (word p n) < b ∧ p ∈ supp (word p n) := by
  by_cases h : full p a b (d + 1)
  · obtain ⟨n, hn, ha, hb, hs, _⟩ := higher_word hab h d
    exact ⟨n, hn, ha, hb, hs⟩
  unfold full at h
  push Not at h
  obtain ⟨n, hn, ha, hb, he⟩ := h
  exact ⟨n, hn, ha, hb, word_supported p n (Or.inl (by simpa using he))⟩

private theorem exists_cyl {U : Set Paths} (hu : IsOpen U) {p : Paths} (hp : p ∈ U) :
    ∃ n, PiNat.cylinder p n ⊆ U := by
  obtain ⟨W, ⟨q, n, rfl⟩, h, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hp hu
  exact ⟨n, by rw [PiNat.mem_cylinder_iff_eq.mp h]; exact hs⟩

private theorem clopen_cyl (p : Paths) (n : ℕ) : IsClopen (PiNat.cylinder p n) := by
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

private theorem closed_slice (p : Paths) : IsClosed {x | p ∈ supp x} := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨n, hn⟩ := exists_cyl (closed_supp x).isOpen_compl (show p ∈ (supp x)ᶜ from hx)
  let U : Clopens Paths := ⟨(PiNat.cylinder p n)ᶜ, (clopen_cyl p n).compl⟩
  refine ⟨_, ?_, open_basic U (height x + 1) ∅,
    fun q hq hc ↦ hn hc hq, by simp, by simp⟩
  exact fun y hy hp ↦ hy.1 hp (PiNat.self_mem_cylinder _ _)
private theorem shallow_finite (N : ℕ) : {x : Point | x.depth ≤ N}.Finite := by
  let f : (Σ n : Fin (N + 1), Fin n.val → Bool) → Point := fun z ↦ ⟨z.1.val, z.2⟩
  apply (finite_range f).subset
  rintro ⟨n, w⟩ (h : n ≤ N)
  exact ⟨⟨⟨n, Nat.lt_succ_of_le h⟩, w⟩, rfl⟩

private theorem bound_depth (F : Finset Point) : ∃ n, ∀ x ∈ F, x.depth ≤ n := by
  obtain ⟨n, hn⟩ := (F.finite_toSet.image Point.depth).bddAbove
  exact ⟨n, fun _ hx ↦ hn (mem_image_of_mem _ hx)⟩

private theorem patch {U : Clopens Paths} {a b : ℚ} {F : Finset Point}
    (hab : a < b) {𝒰 : Set (Set Point)} (ho : ∀ W ∈ 𝒰, IsOpen W)
    (hc : basic U b F ⊆ ⋃₀ 𝒰) (p : Paths) (hp : p ∈ U) :
    ∃ W ∈ 𝒰, ∃ k : ℕ, ∀ x : Point, height x < a → k < x.depth →
      ∀ z ∈ supp x, z ∈ PiNat.cylinder p k → x ∈ W := by
  obtain ⟨d, hd⟩ := exists_cyl U.isOpen hp
  obtain ⟨l, hl⟩ := bound_depth F
  obtain ⟨n, hn, h₁, h₂, hs⟩ := deep_word p hab (max d l)
  have hmem : word p n ∈ basic U b F :=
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

private theorem upper_height : UpperSemicontinuous height := by
  apply upperSemicontinuous_iff_isOpen_preimage.mpr
  intro a
  have he : height ⁻¹' Iio a = basic ⊤ a ∅ := by
    ext x
    simp [basic]
  rw [he]
  exact open_basic _ _ _

private theorem coding (K : Set Point) : ∃ p : Paths, ∀ x, p (pos x) = true ↔ x ∈ K := by
  classical
  refine ⟨fun i ↦ decide (i ∈ pos '' K), fun x ↦ ?_⟩
  simp only [decide_eq_true_eq, pos_injective.mem_set_image]

private theorem root_supp (p : Paths) : p ∈ supp root :=
  ⟨fun i ↦ Fin.elim0 i, Or.inl rfl⟩

/-- No neighbourhood of the empty word is compact. -/
theorem not_compact_nhds {K : Set Point} (hk : K ∈ 𝓝 root) : ¬ IsCompact K := by
  intro hc
  obtain ⟨p, hp⟩ := coding K
  obtain ⟨x, ⟨hx, hs⟩, hmax⟩ := UpperSemicontinuousOn.exists_isMaxOn
    (f := height) (s := K ∩ {x | p ∈ supp x})
    ⟨root, mem_of_mem_nhds hk, root_supp p⟩ (hc.inter_right (closed_slice p))
      (upper_height.upperSemicontinuousOn _)
  have hf : ∃ b N, height x < b ∧ full p (height x) b N := by
    rcases hs.2 with hzero | hfalse | ⟨hl, ht⟩
    · obtain ⟨W, hwk, hw, hr⟩ := mem_nhds_iff.mp hk
      obtain ⟨_, ⟨U, b, F, rfl⟩, hb, hsub⟩ := basis.exists_subset_of_mem_open hr hw
      obtain ⟨d, hd⟩ := bound_depth F
      have he : height x = height root := by rw [height, hzero]; rfl
      refine ⟨b, d + 1, he ▸ hb.2.1, fun k h _ hl ↦ (hp _).mpr (hwk (hsub ?_))⟩
      exact ⟨fun q _ ↦ hb.1 (root_supp q), hl, fun hm ↦ (hd _ hm).not_gt h⟩
    · exact (Bool.false_ne_true (hfalse.symm.trans ((hp x).mpr hx))).elim
    · exact ⟨_, _, hl, ht⟩
  obtain ⟨b, N, hl, ht⟩ := hf
  obtain ⟨n, _, hn, _, hsp, hbit⟩ := higher_word hl ht 0
  exact hn.not_ge (hmax (show word p n ∈ K ∩ {y | p ∈ supp y} from
    ⟨(hp _).mp hbit, hsp⟩))

/-- Even weak local compactness fails. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Point := by
  intro h
  obtain ⟨K, hc, hk⟩ := h.exists_compact_mem_nhds root
  exact not_compact_nhds hk hc

/-- A countable second countable T₁ core-compact space need not be locally compact. -/
theorem exists_counterexample : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ SecondCountableTopology X ∧ T1Space X ∧ CoreCompactSpace X ∧
      ¬ LocallyCompactSpace X :=
  ⟨Point, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_weaklyLocallyCompactSpace inferInstance⟩

/-- At each path in the support, a neighbourhood contains all sufficiently long
words supported at that path whose heights do not exceed the centre's height. -/
theorem deep_in_nhds {p : Paths} {x : Point} (hs : p ∈ supp x)
    {W : Set Point} (hw : W ∈ 𝓝 x) :
    ∃ n, ∀ y : Point, n < y.depth → p ∈ supp y → height y ≤ height x → y ∈ W := by
  obtain ⟨U, huw, huo, hux⟩ := mem_nhds_iff.mp hw
  obtain ⟨_, ⟨V, a, F, rfl⟩, hv, hsub⟩ := basis.exists_subset_of_mem_open hux huo
  obtain ⟨m, hm⟩ := exists_cyl V.isOpen (hv.1 hs)
  obtain ⟨d, hd⟩ := bound_depth F
  refine ⟨max d m, fun y hy hsy hl ↦ huw (hsub ⟨?_, hl.trans_lt hv.2.1, ?_⟩)⟩
  · exact (supp_sub hsy).trans ((PiNat.cylinder_anti p
      ((le_max_right d m).trans hy.le)).trans hm)
  · exact fun h ↦ (hd y h).not_gt (lt_of_le_of_lt (le_max_left d m) hy)

/-- Every open neighbourhood contains words of greater depth than its centre. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Point := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨p, hs⟩ := supp_nonempty x
  obtain ⟨d, hd⟩ := deep_in_nhds hs (hx.mem_nhds (mem_singleton x))
  obtain ⟨n, hn, _, hl, hsp⟩ :=
    deep_word p (sub_lt_self (height x) zero_lt_one) (max d x.depth)
  have he : word p n = x := hd _ (lt_of_le_of_lt (le_max_left _ _) hn) hsp hl.le
  exact (lt_of_le_of_lt (le_max_right d x.depth) hn).ne (congrArg Point.depth he).symm

private theorem compact_insert {p : Paths} {x : Point} (hs : p ∈ supp x) {a : ℚ}
    (ha : a ≤ height x) : IsCompact (insert x {y | p ∈ supp y ∧ height y < a}) := by
  let S := {y | p ∈ supp y ∧ height y < a}
  have ht : Filter.Tendsto (Subtype.val : S → Point) Filter.cofinite (𝓝 x) := by
    intro W hw
    obtain ⟨n, hn⟩ := deep_in_nhds hs hw
    apply Filter.mem_cofinite.mpr
    apply ((shallow_finite n).preimage Subtype.val_injective.injOn).subset
    intro y hy
    exact le_of_not_gt fun h ↦ hy (hn y.val h y.property.1 (y.property.2.le.trans ha))
  simpa [S] using ht.isCompact_insert_range_of_cofinite

/-- Two compact sets intersect in a strict lower ray of a closed slice. -/
theorem noncompact_intersection (p : Paths) :
    ∃ K L : Set Point, IsCompact K ∧ IsSaturated K ∧ IsCompact L ∧ IsSaturated L ∧
      K ∩ L = {y | p ∈ supp y ∧ height y < 0} ∧ ¬ IsCompact (K ∩ L) := by
  obtain ⟨n, _, h₁, h₂, hs⟩ := deep_word p (show (0 : ℚ) < 1 by decide) 0
  obtain ⟨m, _, h₃, _, ht⟩ := deep_word p (show (1 : ℚ) < 2 by decide) 0
  have hne : word p n ≠ word p m := fun he ↦ (h₂.trans h₃).ne (congrArg height he)
  have hsat (S : Set Point) : IsSaturated S :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  let S := {y | p ∈ supp y ∧ height y < 0}
  have he : insert (word p n) S ∩ insert (word p m) S = S := by
    ext y
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  refine ⟨_, _, compact_insert hs h₁.le, hsat _, compact_insert ht (zero_lt_one.trans h₃).le,
    hsat _, he, ?_⟩
  rw [he]
  intro hc
  obtain ⟨k, _, _, hl, hsp⟩ := deep_word p (show (-1 : ℚ) < 0 by decide) 0
  obtain ⟨x, hx, hmax⟩ := UpperSemicontinuousOn.exists_isMaxOn (f := height) (s := S)
    ⟨word p k, hsp, hl⟩ hc (upper_height.upperSemicontinuousOn _)
  obtain ⟨i, _, hi, hi', hsi⟩ := deep_word p hx.2 0
  exact hi.not_ge (hmax (show word p i ∈ S from ⟨hsi, hi'⟩))

/-- The space is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace Point := by
  intro h
  obtain ⟨K, L, hk, hs, hl, ht, _, hn⟩ := noncompact_intersection (fun _ ↦ false)
  exact hn (h.isCompact_inter K L hk hs hl ht)

private theorem root_meets {U V : Set Point} (hu : IsOpen U) (hr : root ∈ U)
    (hv : IsOpen V) (hne : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨p, hs⟩ := supp_nonempty x
  obtain ⟨m, hm⟩ := deep_in_nhds (root_supp p) (hu.mem_nhds hr)
  obtain ⟨n, hn⟩ := deep_in_nhds hs (hv.mem_nhds hx)
  obtain ⟨k, hk, _, hl, hsp⟩ := deep_word p
    (sub_lt_self (min (height root) (height x)) zero_lt_one) (max m n)
  exact ⟨_, hm _ (lt_of_le_of_lt (le_max_left _ _) hk) hsp ((lt_min_iff.mp hl).1.le),
    hn _ (lt_of_le_of_lt (le_max_right _ _) hk) hsp ((lt_min_iff.mp hl).2.le)⟩

instance : PreconnectedSpace Point where
  isPreconnected_univ U V hu hv hc hn hm := by
    rcases hc (mem_univ root) with hr | hr
    · obtain ⟨x, hx⟩ := root_meets hu hr hv (hm.mono inter_subset_right)
      exact ⟨x, trivial, hx⟩
    · obtain ⟨x, hx, hy⟩ := root_meets hv hr hu (hn.mono inter_subset_right)
      exact ⟨x, trivial, hy, hx⟩

private theorem cylinder_nonempty (p : Paths) :
    ∃ x : Point, supp x ⊆ PiNat.cylinder p 1 ∧ height x < 1 := by
  obtain ⟨n, hn, _, hl, hs⟩ := deep_word p (zero_lt_one (α := ℚ)) 1
  exact ⟨_, (supp_sub hs).trans (PiNat.cylinder_anti p hn.le), hl⟩

/-- Two disjoint prefix cylinders yield disjoint nonempty open sets. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace Point := by
  intro h
  let C := fun p : Paths ↦ (⟨PiNat.cylinder p 1, clopen_cyl p 1⟩ : Clopens Paths)
  have hn (p : Paths) : (basic (C p) 1 ∅).Nonempty := by
    obtain ⟨x, hx, hl⟩ := cylinder_nonempty p
    exact ⟨x, hx, hl, by simp⟩
  obtain ⟨y, hy, hz⟩ := nonempty_preirreducible_inter (open_basic _ _ _) (open_basic _ _ _)
    (hn (fun _ ↦ false)) (hn (fun _ ↦ true))
  obtain ⟨q, hq⟩ := supp_nonempty y
  exact Bool.false_ne_true ((PiNat.mem_cylinder_iff.mp (hy.1 hq) 0 zero_lt_one).symm.trans
    (PiNat.mem_cylinder_iff.mp (hz.1 hq) 0 zero_lt_one))

/-- The closed height bound at the root gives a compact set with nonempty interior. -/
theorem not_nowhereLocallyCompactSpace : ¬ NowhereLocallyCompactSpace Point := by
  intro h
  let S := {x | height x ≤ height root}
  have ht : Filter.Tendsto (Subtype.val : S → Point) Filter.cofinite (𝓝 root) := by
    intro W hw
    obtain ⟨V, hvw, hv, hr⟩ := mem_nhds_iff.mp hw
    obtain ⟨_, ⟨U, a, F, rfl⟩, ha, hs⟩ := basis.exists_subset_of_mem_open hr hv
    apply Filter.mem_cofinite.mpr
    apply (F.finite_toSet.preimage Subtype.val_injective.injOn).subset
    intro x hx
    exact by_contra fun hn ↦ hx (hvw (hs ⟨fun p _ ↦ ha.1 (root_supp p),
      lt_of_le_of_lt x.property ha.2.1, hn⟩))
  have hc : IsCompact S := by
    have hr : root ∈ S := le_refl (height root)
    simpa [insert_eq_of_mem hr] using ht.isCompact_insert_range_of_cofinite
  obtain ⟨n, _, _, hl, _⟩ := deep_word (fun _ ↦ false) (sub_lt_self (height root) zero_lt_one) 0
  have hi : word (fun _ ↦ false) n ∈ interior S :=
    interior_maximal (show height ⁻¹' Iio (height root) ⊆ S from
      fun x hx ↦ (show height x < height root from hx).le)
      (upper_height.isOpen_preimage _) hl
  rw [h.out S hc] at hi
  exact hi
/-- Compactness and the Baire property can be independently prescribed among
countable second countable T₁ core-compact spaces failing local compactness. -/
theorem exists_variants (k b : Bool) : ∃ X : Type, ∃ _ : TopologicalSpace X,
    Countable X ∧ SecondCountableTopology X ∧ T1Space X ∧ CoreCompactSpace X ∧
    ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧
    (CompactSpace X ↔ k = true) ∧ (BaireSpace X ↔ b = true) := by
  have hn : ¬ BaireSpace Point := fun _ ↦ not_hasIsolatedPoint
    (hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace)
  have hl : ¬ LocallyCompactSpace Point := fun _ ↦ not_weaklyLocallyCompactSpace inferInstance
  have hbase : ∃ X : Type, ∃ _ : TopologicalSpace X,
      Countable X ∧ FirstCountableTopology X ∧ T1Space X ∧ CoreCompactSpace X ∧
      ¬ LocallyCompactSpace X ∧ ¬ CoherentSpace X ∧
      (CompactSpace X ↔ k = true) ∧ ¬ BaireSpace X := by
    cases k with
    | false =>
      exact ⟨Point, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, hl,
        not_coherentSpace, iff_of_false (fun _ ↦ not_weaklyLocallyCompactSpace inferInstance)
          Bool.false_ne_true, hn⟩
    | true =>
      exact ⟨CofinitePoint Point, inferInstance, inferInstance, CofinitePoint.firstCountable,
        CofinitePoint.t1Space_iff.mpr inferInstance,
        CofinitePoint.coreCompactSpace_iff.mpr inferInstance,
        fun h ↦ hl (CofinitePoint.locallyCompactSpace_iff.mp h),
        fun h ↦ not_coherentSpace (CofinitePoint.reflectCoherentSpace h),
        iff_of_true CofinitePoint.compactSpace rfl, fun h ↦ hn (CofinitePoint.baireSpace_iff.mp h)⟩
  obtain ⟨X, t, hc, hf, ht, hcc, hlc, hco, hk, hb⟩ := hbase
  cases b with
  | false =>
    exact ⟨X, t, hc, inferInstance, ht, hcc, hlc, hco, hk, iff_of_false hb Bool.false_ne_true⟩
  | true =>
    have : Countable (AlexandroffDuplicate X) := AlexandroffDuplicate.countable_iff.mpr hc
    exact ⟨AlexandroffDuplicate X, inferInstance, inferInstance, inferInstance,
      AlexandroffDuplicate.t1Space_iff.mpr ht, AlexandroffDuplicate.coreCompactSpace_iff.mpr hcc,
      fun h ↦ hlc (AlexandroffDuplicate.locallyCompactSpace_iff.mp h),
      fun h ↦ hco (AlexandroffDuplicate.reflectCoherentSpace h),
      AlexandroffDuplicate.compactSpace_iff.trans hk,
      iff_of_true AlexandroffDuplicate.baireSpace rfl⟩
end TopologyByExample.CodedCylinderSpace
