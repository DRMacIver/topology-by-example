/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockSystem
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Topology.Sequences

/-!
# Large sets for a system of blocks and discrete images

The natural numbers are divided into finite blocks. A set `A` is *large* if for every `k` there is
a size `m` such that infinitely many blocks of size `m` contain at least `k` points of `A`. The sets
which are not large form an ideal. The main result: if `A 0 ⊇ A 1 ⊇ …` are large and `φ` is an
injective real function, then there is a set `B` whose intersection with every `A k` is large, such
that the image of `B` under `φ` is discrete.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.DiscreteNotT

open BlockSystem

/-- The set `A` contains `k` points of the block `i`. -/
def Rich (k : ℕ) (A : Set ℕ) (i : Block) : Prop :=
  ∃ s : Finset ℕ, s.card = k ∧ ∀ x ∈ s, x ∈ A ∧ blk x = i

/-- Infinitely many blocks of size `m` contain at least `k` points of `A`. -/
def ManyRich (k m : ℕ) (A : Set ℕ) : Prop := {i | size i = m ∧ Rich k A i}.Infinite

/-- For each `k` there are infinitely many blocks of a fixed size with at least `k` points of
`A`. -/
def Large (A : Set ℕ) : Prop := ∀ k, ∃ m, ManyRich k m A

theorem Rich.mono {k l : ℕ} {A B : Set ℕ} {i : Block} (h : Rich l A i) (hkl : k ≤ l)
    (hAB : A ⊆ B) : Rich k B i := by
  obtain ⟨s, hs, h⟩ := h
  obtain ⟨t, ht, htk⟩ := Finset.exists_subset_card_eq (hkl.trans hs.ge)
  exact ⟨t, htk, fun x hx ↦ ⟨hAB (h x (ht hx)).1, (h x (ht hx)).2⟩⟩

theorem ManyRich.mono {k l m : ℕ} {A B : Set ℕ} (h : ManyRich l m A) (hkl : k ≤ l) (hAB : A ⊆ B) :
    ManyRich k m B :=
  Set.Infinite.mono (s := {i | size i = m ∧ Rich l A i})
    (fun _ hi ↦ ⟨hi.1, hi.2.mono hkl hAB⟩) h

theorem Large.mono {A B : Set ℕ} (h : Large A) (hAB : A ⊆ B) : Large B := fun k ↦
  (h k).imp fun _ hm ↦ hm.mono le_rfl hAB

theorem Rich.or_of_union {k l : ℕ} {A B : Set ℕ} {i : Block} (h : Rich (k + l) (A ∪ B) i) :
    Rich k A i ∨ Rich l B i := by
  classical
  obtain ⟨s, hs, h⟩ := h
  have h1 := Finset.card_filter_add_card_filter_not (s := s) (p := fun x ↦ x ∈ A)
  by_cases h2 : k ≤ (s.filter fun x ↦ x ∈ A).card
  · left
    refine Rich.mono ⟨_, rfl, fun x hx ↦ ?_⟩ h2 Subset.rfl
    exact ⟨(Finset.mem_filter.1 hx).2, (h x (Finset.mem_filter.1 hx).1).2⟩
  · right
    refine Rich.mono (l := (s.filter fun x ↦ ¬ x ∈ A).card) ⟨_, rfl, fun x hx ↦ ?_⟩ (by omega)
      Subset.rfl
    have h3 := Finset.mem_filter.1 hx
    exact ⟨(h x h3.1).1.resolve_left h3.2, (h x h3.1).2⟩

theorem ManyRich.or_of_union {k l m : ℕ} {A B : Set ℕ} (h : ManyRich (k + l) m (A ∪ B)) :
    ManyRich k m A ∨ ManyRich l m B := by
  by_contra! hcon
  exact h ((((not_infinite.1 hcon.1).union (not_infinite.1 hcon.2))).subset fun i hi ↦
    hi.2.or_of_union.imp (fun h ↦ ⟨hi.1, h⟩) fun h ↦ ⟨hi.1, h⟩)

theorem Large.or_of_union {A B : Set ℕ} (h : Large (A ∪ B)) : Large A ∨ Large B := by
  by_contra! hcon
  simp only [Large, not_forall, not_exists] at hcon
  obtain ⟨⟨k, hk⟩, l, hl⟩ := hcon
  obtain ⟨m, hm⟩ := h (k + l)
  exact hm.or_of_union.elim (hk m) (hl m)

theorem not_large_of_finite {A : Set ℕ} (h : A.Finite) : ¬ Large A := fun hA ↦ by
  obtain ⟨m, hm⟩ := hA 1
  refine hm ((h.image blk).subset ?_)
  rintro i ⟨-, s, hs, hsi⟩
  obtain ⟨x, hx⟩ := Finset.card_pos.1 (hs ▸ one_pos)
  exact ⟨x, (hsi x hx).1, (hsi x hx).2⟩

theorem Large.nonempty {A : Set ℕ} (h : Large A) : A.Nonempty :=
  ne_empty_iff_nonempty.1 fun h' ↦ not_large_of_finite (h' ▸ finite_empty) h

theorem Large.of_biUnion {ι : Type} {t : Finset ι} {A : Set ℕ} {C : ι → Set ℕ} (h : Large A)
    (hA : A ⊆ ⋃ i ∈ t, C i) : ∃ i ∈ t, Large (C i) := by
  classical
  induction t using Finset.induction_on generalizing A with
  | empty => exact absurd h (not_large_of_finite (finite_empty.subset (by simpa using hA)))
  | insert i t hi ih =>
    rw [Finset.set_biUnion_insert] at hA
    rcases (h.mono hA).or_of_union with h1 | h1
    · exact ⟨i, Finset.mem_insert_self _ _, h1⟩
    · obtain ⟨j, hj, h2⟩ := ih h1 Subset.rfl
      exact ⟨j, Finset.mem_insert_of_mem hj, h2⟩

/-- The set of all points is large. -/
theorem large_univ : Large univ := by
  classical
  refine fun k ↦ ⟨k, ?_⟩
  have h1 (n : ℕ) : ∃ i : Block, i.1 = k + n ∧ size i = k ∧ Rich k univ i := by
    obtain ⟨i, hi, hik, g, hg, hgi⟩ := exists_block (Nat.le_add_right k n) fun _ _ ↦ ∅
    refine ⟨i, hi, hik, Finset.univ.map ⟨g, hg⟩, by simp, fun x hx ↦ ⟨mem_univ x, ?_⟩⟩
    obtain ⟨j, -, rfl⟩ := Finset.mem_map.1 hx
    exact (hgi j).1
  choose i hi hik hr using h1
  refine infinite_of_injective_forall_mem (f := i) (fun a b h ↦ ?_) fun n ↦ ⟨hik n, hr n⟩
  have := hi a
  rw [h, hi b] at this
  omega

/-- Each point of `B` has a neighbourhood, measured by `φ`, with only finitely many points of
`B`. -/
def LocFin (φ : ℕ → ℝ) (B : Set ℕ) : Prop :=
  ∀ x ∈ B, ∃ η > 0, {y ∈ B | |φ y - φ x| < η}.Finite

theorem LocFin.isDiscrete {φ : ℕ → ℝ} {B : Set ℕ} (h : LocFin φ B) : IsDiscrete (φ '' B) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨η, hη, hfin⟩ := h x hx
  have h1 : (φ '' {y ∈ B | |φ y - φ x| < η} \ {φ x}).Finite := (hfin.image φ).sdiff
  refine ⟨Metric.ball (φ x) η \ (φ '' {y ∈ B | |φ y - φ x| < η} \ {φ x}),
    Metric.isOpen_ball.sdiff h1.isClosed, ?_⟩
  ext z
  constructor
  · rintro ⟨⟨hz, hz'⟩, y, hy, rfl⟩
    by_contra hne
    exact hz' ⟨⟨y, ⟨hy, by rwa [Metric.mem_ball, Real.dist_eq] at hz⟩, rfl⟩, hne⟩
  · rintro rfl
    exact ⟨⟨Metric.mem_ball_self hη, fun h ↦ h.2 rfl⟩, mem_image_of_mem φ hx⟩

theorem LocFin.of_comp {φ : ℕ → ℝ} {g : ℝ → ℝ} (hg : Continuous g) {B : Set ℕ}
    (h : LocFin (g ∘ φ) B) : LocFin φ B := fun x hx ↦ by
  obtain ⟨η, hη, hfin⟩ := h x hx
  obtain ⟨δ, hδ, h1⟩ := Metric.continuous_iff.1 hg (φ x) η hη
  exact ⟨δ, hδ, hfin.subset fun y hy ↦ ⟨hy.1, h1 _ hy.2⟩⟩

theorem LocFin.mono {φ : ℕ → ℝ} {B C : Set ℕ} (h : LocFin φ B) (hC : C ⊆ B) : LocFin φ C :=
  fun x hx ↦ (h x (hC hx)).imp fun _ hη ↦ ⟨hη.1, hη.2.subset fun _ hy ↦ ⟨hC hy.1, hy.2⟩⟩

/-- A set with many rich blocks has a subset with many rich blocks whose image is locally
finite. -/
theorem ManyRich.exists_locFin {φ : ℕ → ℝ} (hφ : Function.Injective φ) {c : ℝ}
    (hc : ∀ x, |φ x| ≤ c) {k m : ℕ} {A : Set ℕ} (h : ManyRich k m A) :
    ∃ C ⊆ A, ManyRich k m C ∧ LocFin φ C := by
  classical
  let e := h.natEmbedding
  choose s hsk hs using fun n ↦ (e n).property.2
  let f (n : ℕ) : Fin k → ℕ := fun r ↦ (s n).equivFin.symm (Fin.cast (hsk n).symm r)
  have hf (n r) : f n r ∈ s n := ((s n).equivFin.symm _).property
  have hf' (n) (x) (hx : x ∈ s n) : ∃ r, f n r = x :=
    ⟨Fin.cast (hsk n) ((s n).equivFin ⟨x, hx⟩), by simp [f]⟩
  obtain ⟨b, -, ψ, hψ, hlim⟩ := (isCompact_univ_pi fun _ : Fin k ↦
    isCompact_Icc (a := -c) (b := c)).tendsto_subseq (x := fun n r ↦ φ (f n r))
    fun n r _ ↦ abs_le.1 (hc _)
  have hblk {n n' x} (hx : x ∈ s n) (hx' : x ∈ s n') : n = n' :=
    e.injective (Subtype.ext ((hs n x hx).2.symm.trans (hs n' x hx').2))
  let L : Set ℕ := {x | ∃ r, φ x = b r}
  have hL : L.Finite := by
    have : L = φ ⁻¹' range b := by
      ext x
      exact ⟨fun ⟨r, hr⟩ ↦ ⟨r, hr.symm⟩, fun ⟨r, hr⟩ ↦ ⟨r, hr.symm⟩⟩
    rw [this]
    exact (finite_range b).preimage hφ.injOn
  let N : Set ℕ := {n | Disjoint (s (ψ n) : Set ℕ) L}
  have hN : Nᶜ.Finite := by
    have h1 (x) (_ : x ∈ L) : {n | x ∈ s (ψ n)}.Finite :=
      Set.Subsingleton.finite fun n hn n' hn' ↦ hψ.injective (hblk hn hn')
    refine (hL.biUnion h1).subset fun n hn ↦ ?_
    obtain ⟨x, hx, hxL⟩ := not_disjoint_iff.1 hn
    exact mem_iUnion₂.2 ⟨x, hxL, hx⟩
  refine ⟨⋃ n ∈ N, (s (ψ n) : Set ℕ), iUnion₂_subset fun n _ x hx ↦ (hs _ x hx).1, ?_, ?_⟩
  · have h1 : N.Infinite := by
      have := hN.infinite_compl
      rwa [compl_compl] at this
    refine (h1.image (f := fun n ↦ (e (ψ n)).val)
      ((Subtype.val_injective.comp (e.injective.comp hψ.injective)).injOn)).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨(e (ψ n)).property.1, s (ψ n), hsk _, fun x hx ↦
      ⟨mem_iUnion₂.2 ⟨n, hn, hx⟩, (hs _ x hx).2⟩⟩
  · intro x hx
    obtain ⟨n₀, hn₀, hx₀⟩ := mem_iUnion₂.1 hx
    have hxb (r) : φ x ≠ b r := fun h ↦ disjoint_left.1 hn₀ hx₀ ⟨r, h⟩
    have h1 (r : Fin k) : ∃ η > 0, ∀ᶠ n in atTop, η ≤ |φ (f (ψ n) r) - φ x| := by
      have h2 : 0 < |b r - φ x| := abs_pos.2 (sub_ne_zero.2 (hxb r).symm)
      refine ⟨|b r - φ x| / 2, half_pos h2, ?_⟩
      have h3 := ((tendsto_pi_nhds.1 hlim r).sub_const (φ x)).abs
      exact (h3.eventually (lt_mem_nhds (half_lt_self h2))).mono fun n hn ↦ hn.le
    choose η hη hev using h1
    obtain ⟨η', hη', hle⟩ : ∃ η' > 0, ∀ r, η' ≤ η r := by
      rcases isEmpty_or_nonempty (Fin k) with hk | hk
      · exact ⟨1, one_pos, fun r ↦ hk.elim r⟩
      · obtain ⟨r, hr⟩ := Finite.exists_min η
        exact ⟨η r, hη r, hr⟩
    obtain ⟨n₁, hn₁⟩ := eventually_atTop.1 (eventually_all.2 hev)
    refine ⟨η', hη', ((finite_Iio n₁).biUnion fun n _ ↦ (s (ψ n)).finite_toSet).subset ?_⟩
    rintro y ⟨hy, hyx⟩
    obtain ⟨n, -, hyn⟩ := mem_iUnion₂.1 hy
    refine mem_iUnion₂.2 ⟨n, ?_, hyn⟩
    by_contra hn
    obtain ⟨r, rfl⟩ := hf' _ y hyn
    exact absurd hyx (not_lt.2 ((hle r).trans (hn₁ n (not_lt.1 hn) r)))

end TopologyByExample.OpenProblems.Resolved.DiscreteNotT

end
