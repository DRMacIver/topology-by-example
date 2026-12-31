/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# A connectedly generated free ultrafilter on a countable Hausdorff space

In layer `n` take sequences on indices starting at `n` and eventually constant with
value `n`. A neighbourhood
of a point contains points of the same or lower layers and specifies finitely many values on the
domain of the given point. Thus two points have incompatible values somewhere, but
every high enough layer lies in the closure of a given basic neighbourhood.

Extend the filter of sets containing a dense open subset of each sufficiently high
layer. From any member of the ultrafilter discard, separately on each layer, the
points outside the interior of its closure. Any two nonempty open subsets of what
remains have intersecting relative closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.ConnectedFilter

open QagtPartQ1

/-- Values before the start of the domain are filled in with zeroes. -/
@[ext]
private structure Point where
  level : ℕ
  val : ℕ → ℕ
  low : ∀ i < level, val i = 0
  tail : ∃ k : ℕ, ∀ i ≥ k, val i = level

private def fill (n k : ℕ) (f : Fin k → ℕ) : Point where
  level := n
  val i := if i < n then 0 else if h : i < k then f ⟨i, h⟩ else n
  low i hi := by simp [hi]
  tail := ⟨max n k, fun i hi ↦ by
    simp [not_lt.mpr (le_max_left n k |>.trans hi), not_lt.mpr (le_max_right n k |>.trans hi)]⟩

private instance : Countable Point := by
  let f : ℕ × (Σ k : ℕ, Fin k → ℕ) → Point := fun t ↦ fill t.1 t.2.1 t.2.2
  apply Function.Surjective.countable (f := f)
  intro x
  obtain ⟨k, hk⟩ := x.tail
  refine ⟨⟨x.level, k, fun i ↦ x.val i⟩, Point.ext rfl ?_⟩
  funext i
  by_cases hn : i < x.level
  · simp [f, fill, hn, x.low i hn]
  by_cases hi : i < k
  · simp [f, fill, hn, hi]
  · simp [f, fill, hn, hi, hk i (le_of_not_gt hi)]

private def W (x : Point) (k : ℕ) : Set Point :=
  {y | y.level ≤ x.level ∧ ∀ i ≥ x.level, i < k → y.val i = x.val i}

private def V (x : Point) (k : ℕ) : Set Point := {y ∈ W x k | y.level = x.level}

private lemma self (x : Point) (k : ℕ) : x ∈ V x k := ⟨⟨le_rfl, fun _ _ _ ↦ rfl⟩, rfl⟩

private lemma sub {x y : Point} {k l : ℕ} (hy : y ∈ W x k) (hkl : k ≤ l) :
    W y l ⊆ W x k := fun _ hz ↦ ⟨hz.1.trans hy.1, fun i hi hik ↦
  (hz.2 i (hy.1.trans hi) (hik.trans_le hkl)).trans (hy.2 i hi hik)⟩

private lemma subV {x y : Point} {k l : ℕ} (hy : y ∈ V x k) (hkl : k ≤ l) :
    V y l ⊆ V x k := fun _ hz ↦ ⟨sub hy.1 hkl hz.1, hz.2.trans hy.2⟩

private instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ k, W x k ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter _ _ hU hT x hx := by
    obtain ⟨k, hk⟩ := hU x hx.1
    obtain ⟨l, hl⟩ := hT x hx.2
    exact ⟨max k l, fun _ hy ↦
      ⟨hk (sub (self x k).1 (le_max_left k l) hy), hl (sub (self x l).1 (le_max_right k l) hy)⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := hx
    obtain ⟨k, hk⟩ := h U hu x hxu
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

private lemma openW (x : Point) (k : ℕ) : IsOpen (W x k) :=
  show ∀ y ∈ W x k, ∃ l, W y l ⊆ W x k from fun _ hy ↦ ⟨k, sub hy le_rfl⟩

private lemma basic {U : Set Point} (ho : IsOpen U) {x : Point} (hx : x ∈ U) :
    ∃ k, W x k ⊆ U :=
  (show ∀ y ∈ U, ∃ l, W y l ⊆ U from ho) x hx

private lemma separate {x y : Point} (hne : x ≠ y) :
    ∃ i, x.level ≤ i ∧ y.level ≤ i ∧ x.val i ≠ y.val i := by
  by_contra! h
  obtain ⟨k, hk⟩ := x.tail
  obtain ⟨l, hl⟩ := y.tail
  let j := k + l + x.level + y.level
  have he : x.level = y.level := (hk j (by unfold j; omega)).symm.trans
    ((h j (by unfold j; omega) (by unfold j; omega)).trans (hl j (by unfold j; omega)))
  apply hne
  refine Point.ext he ?_
  funext i
  by_cases hi : x.level ≤ i
  · exact h i hi (he ▸ hi)
  · exact (x.low i (lt_of_not_ge hi)).trans (y.low i (by omega)).symm

private instance : T2Space Point := by
  constructor
  intro x y hne
  obtain ⟨i, hx, hy, hi⟩ := separate hne
  exact ⟨W x (i + 1), W y (i + 1), openW _ _, openW _ _, (self x _).1, (self y _).1,
    Set.disjoint_left.mpr fun _ hz hw ↦
      hi ((hz.2 i hx (Nat.lt_succ_self _)).symm.trans (hw.2 i hy (Nat.lt_succ_self _)))⟩

/-- A sufficiently high layer imposes no constraint on the given finite segment. -/
private lemma overlap (x y : Point) (k l : ℕ) (hx : x.level ≤ y.level) (hk : k ≤ y.level) :
    ∃ z ∈ V x k, z ∈ W y l := by
  let f (i : Fin (k + l)) := if i.val < k then x.val i.val else y.val i.val
  let z := fill x.level (k + l) f
  refine ⟨z, ⟨⟨le_rfl, fun i hi hik ↦ ?_⟩, rfl⟩, hx, fun i hi hil ↦ ?_⟩
  · simp [z, fill, not_lt.mpr hi, show i < k + l by omega, f, hik]
  · simp [z, fill, not_lt.mpr (hx.trans hi), show i < k + l by omega, f,
      not_lt.mpr (hk.trans hi)]

/-- On every sufficiently high layer the set contains a dense open subset. -/
private def large : Filter Point where
  sets := {A | ∃ n : ℕ, ∀ x : Point, n ≤ x.level → ∀ k, ∃ y ∈ V x k, ∃ l, V y l ⊆ A}
  univ_sets := ⟨0, fun x _ k ↦ ⟨x, self x k, k, subset_univ _⟩⟩
  sets_of_superset := by
    rintro A B ⟨n, hn⟩ h
    refine ⟨n, fun x hx k ↦ ?_⟩
    obtain ⟨y, hy, l, hl⟩ := hn x hx k
    exact ⟨y, hy, l, hl.trans h⟩
  inter_sets := by
    rintro A B ⟨n, hn⟩ ⟨m, hm⟩
    refine ⟨max n m, fun x hx k ↦ ?_⟩
    obtain ⟨y, hy, l, hl⟩ := hn x ((le_max_left n m).trans hx) k
    have hymn : m ≤ y.level := hy.2.symm ▸ (le_max_right n m).trans hx
    obtain ⟨z, hz, t, ht⟩ := hm y hymn (max k l)
    refine ⟨z, subV hy (le_max_left _ _) hz, max (max k l) t, fun u hu ↦ ?_⟩
    have hu' := subV hz (le_max_left _ t) hu
    exact ⟨hl (subV (self y l) (le_max_right k l) hu'),
      ht (subV (self z t) (le_max_right _ _) hu)⟩

private instance : large.NeBot := by
  refine Filter.neBot_iff.mpr fun h ↦ ?_
  have he : (∅ : Set Point) ∈ large := by rw [h]; exact Filter.mem_bot
  obtain ⟨n, hn⟩ := he
  let x := fill n 0 (fun _ ↦ 0)
  obtain ⟨y, -, l, hl⟩ := hn x le_rfl 0
  exact hl (self y l)

private def p := Ultrafilter.of large

private lemma high (n : ℕ) : {x : Point | n ≤ x.level} ∈ p := by
  refine Ultrafilter.of_le large ⟨n, fun x hx k ↦ ⟨x, self x k, k, fun y hy ↦ ?_⟩⟩
  exact hx.trans_eq hy.2.symm

private def support (A : Set Point) :=
  {x | ∃ k, ∀ y ∈ V x k, ∀ l, ∃ z ∈ V y l, z ∈ A}

private lemma supported {A : Set Point} (hA : A ∈ p) : A ∩ support A ∈ p := by
  have hu : Aᶜ ∪ support A ∈ large := by
    refine ⟨0, fun x _ k ↦ ?_⟩
    by_cases h : ∀ y ∈ V x k, ∀ l, ∃ z ∈ V y l, z ∈ A
    · exact ⟨x, self x k, k, fun y hy ↦ .inr ⟨k, fun z hz ↦ h z (subV hy le_rfl hz)⟩⟩
    push Not at h
    obtain ⟨y, hy, l, hl⟩ := h
    exact ⟨y, hy, l, fun z hz ↦ .inl (hl z hz)⟩
  exact mem_of_superset (inter_mem hA (Ultrafilter.of_le large hu))
    fun _ h ↦ ⟨h.1, h.2.resolve_left fun hn ↦ hn h.1⟩

private lemma meets_high {A U : Set Point} (ho : IsOpen U)
    (h : ((A ∩ support A) ∩ U).Nonempty) :
    ∃ n, ∀ y : Point, n ≤ y.level → ∀ T, IsOpen T → y ∈ T →
      ((A ∩ support A) ∩ (U ∩ T)).Nonempty := by
  obtain ⟨x, ⟨-, k, hk⟩, hu⟩ := h
  obtain ⟨m, hm⟩ := basic ho hu
  let b := max k m
  refine ⟨max x.level b, fun y hy T ht hyt ↦ ?_⟩
  obtain ⟨l, hl⟩ := basic ht hyt
  obtain ⟨z, hz, ht'⟩ := overlap x y b l ((le_max_left _ _).trans hy)
    ((le_max_right _ _).trans hy)
  obtain ⟨w, hw, hwa⟩ := hk z (subV (self x k) (le_max_left _ _) hz) (max b l)
  have hwx := subV hz (le_max_left _ _) hw
  have hwk : w ∈ V x k := subV (self x k) (le_max_left _ _) hwx
  exact ⟨w, ⟨hwa, k, fun t ht ↦ hk t (subV hwk le_rfl ht)⟩,
    hm (sub (self x m).1 (le_max_right _ _) hwx.1),
    hl (sub ht' (le_max_right _ _) hw.1)⟩

private theorem generated : IsConnectedlyGeneratedFreeUltrafilter p := by
  constructor
  · intro x he
    have hh := high (x.level + 1)
    rw [he, Ultrafilter.mem_pure] at hh
    exact (Nat.not_succ_le_self _) hh
  intro A hA
  have hb := supported hA
  refine ⟨_, hb, inter_subset_left, Filter.nonempty_of_mem hb, ?_⟩
  intro U T hu ht hcov hbu hbt
  obtain ⟨n, hn⟩ := meets_high hu hbu
  obtain ⟨m, hm⟩ := meets_high ht hbt
  obtain ⟨y, hy, h⟩ := Filter.nonempty_of_mem (inter_mem hb (high (max n m)))
  rcases hcov hy with hyu | hyt
  · rw [inter_comm U T]
    exact hm y ((le_max_right n m).trans h) U hu hyu
  · exact hn y ((le_max_left n m).trans h) T ht hyt

/-- TBE-OP-1054. The example can be countable and Hausdorff. -/
public theorem op1054 : JuhaszVanMillConnectedlyGeneratedFreeUltrafilterCountableT2 :=
  ⟨Point, inferInstance, p, inferInstance, inferInstance, generated⟩

/-- TBE-OP-1833. A Hausdorff space has a connectedly generated free ultrafilter. -/
public theorem op1833 : JuhaszVanMillConnectedlyGeneratedFreeUltrafilterT2 :=
  ⟨Point, inferInstance, p, inferInstance, generated⟩

end TopologyByExample.OpenProblems.Resolved.ConnectedFilter
