/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerLayer

/-!
# A first-countable Hausdorff topology on layers of labels

An ordinary label carries a finite list of earlier conditions. A special
label carries none. The layer records the intensities already used for
these conditions. At a point the last intensity is still variable, and
increasing it gives a decreasing countable base of open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers

variable {κ μ : Cardinal.{0}}

/-- The layer stores the frozen intensities, one for each earlier position. -/
@[ext]
structure Point (s : Scheme κ μ) where
  /-- Earlier intensities. -/
  tag : List ℕ
  /-- An ordinary or a special label. -/
  label : s.A ⊕ s.S

namespace Point

variable {s : Scheme κ μ}

theorem can_record (s : Scheme κ μ) : ∃ f : s.A → List s.P, Surjective f := by
  have h : #(List s.P) ≤ #s.A := by
    rw [s.mk_A]
    exact (mk_list_le_max _).trans
      (max_le (s.countable_le.trans s.le) s.mk_P)
  obtain ⟨e⟩ := h
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

/-- The ordinary labels can encode arbitrary finite lists of earlier conditions. -/
def record (s : Scheme κ μ) : s.A → List s.P := (can_record s).choose

theorem record_surjective (s : Scheme κ μ) : Surjective (record s) := (can_record s).choose_spec

/-- The current position of a point. -/
def level (x : Point s) := x.tag.length

/-- Earlier intensities are fixed. At the current position the intensity is n. -/
def intensity (x : Point s) (n i : ℕ) := x.tag[i]?.getD n

/-- Earlier tests are stored in the label. The current test depends on n. -/
def condition (x : Point s) (n i : ℕ) : s.P :=
  if i < x.level then
    match x.label with
    | .inl a => (record s a)[i]?.getD s.bot
    | .inr _ => s.bot
  else s.test x.label n

@[simp] theorem intensity_self (x : Point s) (n : ℕ) : x.intensity n x.level = n := by
  simp [intensity, level]

@[simp] theorem condition_self (x : Point s) (n : ℕ) :
    x.condition n x.level = s.test x.label n := by simp [condition]

theorem intensity_lt {x : Point s} {i : ℕ} (hi : i < x.level) (n : ℕ) :
    x.intensity n i = x.tag[i]'hi := by
  simp [intensity, List.getElem?_eq_getElem hi]

/-- At a later point the earlier intensities are preserved, the current
intensity may increase and every condition must be extended. -/
structure Extends (x : Point s) (n : ℕ) (y : Point s) (m : ℕ) : Prop where
  /-- Positions advance weakly. -/
  depth : x.level ≤ y.level
  /-- Earlier intensities are retained exactly. -/
  fixed : ∀ i < x.level, x.intensity n i = y.intensity m i
  /-- The current intensity cannot decrease. -/
  last : n ≤ y.intensity m x.level
  /-- All tests become stronger. -/
  tests : ∀ i ≤ x.level, x.condition n i ≤ y.condition m i

theorem extends_self (x : Point s) {m n : ℕ} (h : n ≤ m) : Extends x n x m := by
  refine ⟨le_rfl, fun i hi ↦ (intensity_lt hi n).trans (intensity_lt hi m).symm,
    by simpa using h, ?_⟩
  intro i hi
  rcases hi.eq_or_lt with rfl | hl
  · simpa only [condition_self] using s.mono x.label h
  simp [condition, hl]

theorem Extends.trans {x y z : Point s} {n m k : ℕ}
    (h : Extends x n y m) (g : Extends y m z k) : Extends x n z k := by
  refine ⟨h.depth.trans g.depth, fun i hi ↦
    (h.fixed i hi).trans (g.fixed i (hi.trans_le h.depth)), h.last.trans ?_,
    fun i hi ↦ (h.tests i hi).trans (g.tests i (hi.trans h.depth))⟩
  rcases h.depth.eq_or_lt with he | hl
  · rw [he, intensity_self]
    exact g.last
  exact (g.fixed _ hl).le

/-- All points which extend the given conditions at some intensity. -/
def basic (x : Point s) (n : ℕ) : Set (Point s) :=
  {y | ∃ m, Extends x n y m}

theorem self_mem (x : Point s) (n : ℕ) : x ∈ x.basic n := ⟨n, extends_self _ le_rfl⟩

theorem basic_mono (x : Point s) {n m : ℕ} (h : n ≤ m) : x.basic m ⊆ x.basic n := by
  rintro y ⟨k, g⟩
  exact ⟨k, (extends_self x h).trans g⟩

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ p ∈ U, ∃ n, p.basic n ⊆ U
  isOpen_univ p _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hU hV p hp := by
    obtain ⟨n, hn⟩ := hU p hp.1
    obtain ⟨m, hm⟩ := hV p hp.2
    exact ⟨max n m, subset_inter ((basic_mono _ (le_max_left _ _)).trans hn)
      ((basic_mono _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨n, hn⟩ := hS U hu p hp
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point s)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ n, p.basic n ⊆ U := Iff.rfl

theorem open_basic (x : Point s) (n : ℕ) : IsOpen (x.basic n) := by
  apply open_iff.mpr
  rintro y ⟨m, g⟩
  refine ⟨m, ?_⟩
  rintro z ⟨k, h⟩
  exact ⟨k, g.trans h⟩

private theorem deeper {x y : Point s} (h : x.level < y.level) :
    ∃ n, Disjoint (x.basic n) (y.basic n) := by
  let n := y.tag[x.level]'h + 1
  refine ⟨n, Set.disjoint_left.mpr ?_⟩
  rintro z ⟨k, hx⟩ ⟨l, hy⟩
  have he := (intensity_lt h n).symm.trans (hy.fixed _ h)
  have he' := (intensity_lt (h.trans_le hy.depth) l).trans
    (intensity_lt (h.trans_le hy.depth) k).symm
  exact (Nat.lt_succ_self _).not_ge (hx.last.trans_eq (he.trans he').symm)

private theorem unique {x y : Point s} (he : x.level = y.level)
    (h : ∀ n, ¬Disjoint (x.basic n) (y.basic n)) : x = y := by
  obtain ⟨z, ⟨k, hx⟩, ⟨l, hy⟩⟩ := Set.not_disjoint_iff.mp (h 0)
  refine Point.ext (List.ext_getElem he ?_) ?_
  · intro i hi hj
    exact ((intensity_lt hi 0).symm.trans (hx.fixed i hi)).trans
      (((intensity_lt (hi.trans_le hx.depth) k).trans
        (intensity_lt (hi.trans_le hx.depth) l).symm).trans
        ((hy.fixed i hj).symm.trans (intensity_lt hj 0)))
  · by_contra hne
    obtain ⟨n, hn⟩ := s.separate x.label y.label hne
    obtain ⟨w, ⟨a, ha⟩, ⟨b, hb⟩⟩ := Set.not_disjoint_iff.mp (h n)
    have hg := (extends_self w (le_max_left a b))
    have hi := (extends_self w (le_max_right a b))
    apply hn (w.condition (max a b) x.level)
    · rw [← condition_self]
      exact (ha.trans hg).tests _ le_rfl
    · rw [he, ← condition_self]
      exact (hb.trans hi).tests _ le_rfl

instance : T2Space (Point s) where
  t2 x y hne := by
    have hd : ∃ n, Disjoint (x.basic n) (y.basic n) := by
      rcases lt_trichotomy x.level y.level with h | h | h
      · exact deeper h
      · exact Classical.byContradiction fun h' ↦ hne (unique h (not_exists.mp h'))
      obtain ⟨n, hn⟩ := deeper h
      exact ⟨n, hn.symm⟩
    obtain ⟨n, hn⟩ := hd
    exact ⟨_, _, open_basic x n, open_basic y n, self_mem x n, self_mem y n, hn⟩

theorem character_eq (s : Scheme κ μ) : character (Point s) = ℵ₀ := by
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  intro p
  refine ⟨range (basic p), ?_, ?_, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_basic _ _, self_mem _ _⟩
  intro U ho hp
  obtain ⟨n, hn⟩ := open_iff.mp ho p hp
  exact ⟨_, mem_range_self n, hn⟩

end Point

end TopologyByExample.Cardinals.Layers
