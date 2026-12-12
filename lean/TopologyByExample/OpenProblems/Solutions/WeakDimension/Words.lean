/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Graphs
public import TopologyByExample.Spaces.CantorSet

/-!
# A diagram on finite binary words

The vertices at level `n` are the words of length `n`. Given a relation on binary
streams, join two words whenever they have related extensions, allowing the two
words to have different lengths.

For a continuous surjection of Cantor space onto a compact metrizable space,
use equality of images as the relation. A word determines an open set consisting
of points all of whose representatives have adjacent prefixes. The larger set
obtained by requiring just one representative gives a useful bound. The closed
and open sets can be made uniformly small together.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X]

namespace Words

/-- Binary streams. -/
abbrev Bits := ℕ → Bool

/-- Number of words of length `n`. -/
abbrev width (n : ℕ) := Fintype.card (Fin n → Bool)

/-- Words of length `n`, enumerated as a finite interval. -/
abbrev Word (n : ℕ) := Fin (width n)

/-- Code the first `n` bits as a single vertex. -/
noncomputable def initial (n : ℕ) (x : Bits) : Word n :=
  Fintype.equivFin (Fin n → Bool) (fun i ↦ x i)

theorem initial_eq_iff {n : ℕ} {x y : Bits} :
    initial n x = initial n y ↔ ∀ i < n, x i = y i := by
  unfold initial
  rw [Equiv.apply_eq_iff_eq]
  exact ⟨fun h i hi ↦ congrFun h ⟨i, hi⟩, fun h ↦ funext fun i ↦ h i i.isLt⟩

theorem initial_continuous (n : ℕ) : Continuous (initial n) := by
  have hc : Continuous (fun x : Bits ↦ fun i : Fin n ↦ x i) :=
    continuous_pi fun i ↦ continuous_apply i.val
  exact (continuous_of_discreteTopology (f := Fintype.equivFin (Fin n → Bool))).comp hc

theorem initial_surjective (n : ℕ) : Function.Surjective (initial n) := by
  intro a
  let v := (Fintype.equivFin (Fin n → Bool)).symm a
  let x : Bits := fun i ↦ if hi : i < n then v ⟨i, hi⟩ else false
  have hx : (fun i : Fin n ↦ x i) = v := by
    funext i
    simp [x, i.isLt]
  exact ⟨x, by rw [initial, hx]; exact Equiv.apply_symm_apply _ _⟩

/-- Words touch if they have related extensions. -/
def Touch (R : Bits → Bits → Prop) {k l : ℕ} (i : Word k) (j : Word l) : Prop :=
  ∃ x y, initial k x = i ∧ initial l y = j ∧ R x y

/-- Build the diagram using only touch relations of finite words.
Edges join words with a common neighbor. Containment requires the two-step
neighborhood in the target level to consist of neighbors of the target word. -/
def wordDiagram (R : Bits → Bits → Prop) : Diagram width where
  meet k i j := ∃ a : Word k, Touch R i a ∧ Touch R j a
  inside k l i j := ∀ (a : Word k) (b : Word l), Touch R i a → Touch R a b → Touch R j b

/-- All representatives of a point have prefixes touching the given word. -/
def star (q : Bits → X) (k : ℕ) (i : Word k) : Set X :=
  {z | ∀ x, q x = z → Touch (Function.onFun (· = ·) q) i (initial k x)}

/-- Some representative of a point has a prefix touching the given word. -/
def outer (q : Bits → X) (k : ℕ) (i : Word k) : Set X :=
  {z | ∃ x, q x = z ∧ Touch (Function.onFun (· = ·) q) i (initial k x)}

variable {q : Bits → X}

omit [TopologicalSpace X] in
theorem star_subset (hs : Function.Surjective q) (k : ℕ) (i : Word k) :
    star q k i ⊆ outer q k i := by
  intro z hz
  obtain ⟨x, hx⟩ := hs z
  exact ⟨x, hx, hz x hx⟩

theorem star_covers [T2Space X] (hq : Continuous q) (hs : Function.Surjective q) :
    Covers (star q) := by
  intro k
  constructor
  · intro i
    let S := {a : Word k | ¬ Touch (Function.onFun (· = ·) q) i a}
    have he : star q k i = (q '' (initial k ⁻¹' S))ᶜ := by
      ext z
      simp only [mem_compl_iff, mem_image, mem_preimage, not_exists, not_and]
      exact ⟨fun h x h₁ h₂ ↦ h₁ (h x h₂), fun h x hx ↦ Classical.byContradiction fun hn ↦ h x hn hx⟩
    rw [he]
    exact (hq.isClosedMap _ ((isClosed_discrete S).preimage
      (initial_continuous k))).isOpen_compl
  · intro z
    obtain ⟨x, rfl⟩ := hs z
    exact ⟨initial k x, fun y hy ↦ ⟨x, y, rfl, rfl, hy.symm⟩⟩

/-- Long common prefixes force the images of two streams to be uniformly close. -/
theorem small_prefix {Y : Type u} [MetricSpace Y] {f : Bits → Y}
    (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∀ x y, initial n x = initial n y → dist (f x) (f y) < ε := by
  let S (n : ℕ) : Set (Bits × Bits) :=
    {p | dist (f p.1) (f p.2) < ε} ∪ {p | initial n p.1 = initial n p.2}ᶜ
  have ho (n : ℕ) : IsOpen (S n) :=
    (isOpen_lt ((hf.comp continuous_fst).dist (hf.comp continuous_snd)) continuous_const).union
      (isClosed_eq ((initial_continuous n).comp continuous_fst)
        ((initial_continuous n).comp continuous_snd)).isOpen_compl
  have hc : univ ⊆ ⋃ n, S n := by
    rintro ⟨x, y⟩ _
    by_cases he : x = y
    · exact mem_iUnion.mpr ⟨0, Or.inl (by simpa [he] using hε)⟩
    · obtain ⟨i, hi⟩ := Function.ne_iff.mp he
      exact mem_iUnion.mpr ⟨i + 1, Or.inr fun h ↦ hi (initial_eq_iff.mp h i (by omega))⟩
  have hmono : Monotone S := by
    intro n m hnm p hp
    exact hp.imp_right fun h he ↦ h (initial_eq_iff.mpr fun i hi ↦
      initial_eq_iff.mp he i (hi.trans_le hnm))
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover S ho hc hmono.directed_le
  exact ⟨n, fun x y he ↦ (hn (mem_univ (x, y))).resolve_right fun h ↦ h he⟩

/-- The outer sets refine any open cover once the prefixes are sufficiently long. -/
theorem outer_refines [CompactSpace X] [MetrizableSpace X] (hq : Continuous q)
    {W : Set (Set X)} (ho : ∀ w ∈ W, IsOpen w) (hc : ⋃₀ W = univ) :
    ∃ k, ∀ i, ∃ w ∈ W, outer q k i ⊆ w := by
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨δ, hδ, hl⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun w : W ↦ ho _ w.property) (by simpa [sUnion_eq_iUnion] using hc.ge)
  obtain ⟨k, hk⟩ := small_prefix hq (half_pos hδ)
  refine ⟨k, fun i ↦ ?_⟩
  obtain ⟨x, hx⟩ := initial_surjective k i
  obtain ⟨w, hw⟩ := hl (q x) (mem_univ _)
  refine ⟨w, w.property, fun z hz ↦ hw ?_⟩
  obtain ⟨y, rfl, a, b, ha, hb, hab⟩ := hz
  change q a = q b at hab
  apply Metric.mem_ball.mpr
  refine (dist_triangle (q y) (q b) (q x)).trans_lt ?_
  have h₁ := hk y b hb.symm
  have h₂ := hk a x (ha.trans hx.symm)
  rw [hab] at h₂
  linarith

theorem star_cofinal [CompactSpace X] [MetrizableSpace X]
    (hq : Continuous q) (hs : Function.Surjective q) : Cofinal (star q) := by
  refine ⟨star_covers hq hs, fun W ho hc ↦ ?_⟩
  obtain ⟨k, hk⟩ := outer_refines hq ho hc
  refine ⟨k, fun i ↦ ?_⟩
  obtain ⟨w, hw, hsub⟩ := hk i
  exact ⟨w, hw, (star_subset hs k i).trans hsub⟩


omit [TopologicalSpace X] in
private theorem outer_meet {k : ℕ} {i j : Word k}
    (h : (wordDiagram (Function.onFun (· = ·) q)).meet k i j) :
    (outer q k i ∩ outer q k j).Nonempty := by
  obtain ⟨a, hi, hj⟩ := h
  obtain ⟨x, rfl⟩ := initial_surjective k a
  exact ⟨q x, ⟨x, rfl, hi⟩, x, rfl, hj⟩

omit [TopologicalSpace X] in
private theorem inside_iff {k l : ℕ} {i : Word k} {j : Word l} :
    (wordDiagram (Function.onFun (· = ·) q)).inside k l i j ↔
      outer q k i ⊆ star q l j := by
  constructor
  · rintro h _ ⟨x, rfl, hi⟩ y hy
    exact h (initial k x) (initial l y) hi ⟨x, y, rfl, rfl, hy.symm⟩
  · rintro h a b hi ⟨x, y, rfl, rfl, he⟩
    exact h (show q x ∈ outer q k i from ⟨x, rfl, hi⟩) y (Eq.symm he)

/-- The coloring rule can be read from related prefixes alone. -/
theorem word_fits_iff [CompactSpace X] [MetrizableSpace X]
    (hq : Continuous q) (hs : Function.Surjective q) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Word (d n) → L) :
    (wordDiagram (Function.onFun (· = ·) q)).Fits d label ↔
      (diagram (star q)).Fits d label := by
  constructor
  · intro h
    refine h.transfer fun k ↦ ⟨k, id, ?_, ?_⟩
    · rintro i j ⟨z, hi, hj⟩
      obtain ⟨x, rfl⟩ := hs z
      exact ⟨initial k x, hi x rfl, hj x rfl⟩
    · exact fun i _ _ h ↦ (star_subset hs k i).trans (inside_iff.mp h)
  · intro h
    apply h.transfer
    intro k
    have hc : ⋃₀ range (star q k) = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨i, hi⟩ := ((star_covers hq hs) k).2 z
      exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩
    obtain ⟨l, hl⟩ := outer_refines hq
      (by rintro _ ⟨i, rfl⟩; exact ((star_covers hq hs) k).1 i) hc
    have aux (i : Word l) : ∃ j, outer q l i ⊆ star q k j := by
      obtain ⟨_, ⟨j, rfl⟩, hsub⟩ := hl i
      exact ⟨j, hsub⟩
    choose p hp using aux
    refine ⟨l, p, ?_, fun i _ _ hsub ↦ inside_iff.mpr ((hp i).trans hsub)⟩
    intro i j hij
    obtain ⟨z, hi, hj⟩ := outer_meet hij
    exact ⟨z, hp i hi, hp j hj⟩

/-- The stream relation of a compact metrizable image detects both covering properties. -/
theorem word_tests [CompactSpace X] [MetrizableSpace X]
    (hq : Continuous q) (hs : Function.Surjective q) :
    (IsWeaklyInfiniteDimensional X ↔ (wordDiagram (Function.onFun (· = ·) q)).Binary) ∧
    (IsCSpace X ↔ (wordDiagram (Function.onFun (· = ·) q)).Full) := by
  rw [weak_iff_binary (star_cofinal hq hs), propertyC_iff_full (star_cofinal hq hs)]
  exact ⟨forall_congr' fun d ↦ forall_congr' fun l ↦ (word_fits_iff hq hs d l).symm,
    forall_congr' fun d ↦ (word_fits_iff hq hs d _).symm⟩

end Words

end TopologyByExample.OpenProblems.CoverTests
