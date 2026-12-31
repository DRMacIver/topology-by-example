/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileWide
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Tactic

/-!
# Thin diagonal sets

We require a new row to meet only finitely many columns infinitely often
even after applying earlier maps and their inverses. Each positive set
has an ultrafilter that concentrates on it but avoids the rows. If these
ultrafilters take only finitely many types at each coordinate, then a
single thin diagonal set meets each of the positive sets infinitely.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.ProfileKatetov

open RecentProgress3Part2 Solutions.TbeOp0201

noncomputable section

variable {A : Set (Set ℕ)} {M N : Set (ℕ → ℕ)} {f h : ℕ → ℕ} {X Y : Set ℕ}

/-- Group infinitely many seed rows into each column. -/
def col (x : ℕ) := x.unpair.1.unpair.1

/-- Only finitely many fibres meet the set infinitely. -/
def Thin (h : ℕ → ℕ) (Y : Set ℕ) : Prop := {i | (Y ∩ {x | h x = i}).Infinite}.Finite

/-- Thinness is hereditary. -/
theorem Thin.mono (hy : Thin h Y) (hs : X ⊆ Y) : Thin h X :=
  Finite.subset hy fun _ hi ↦ fun hf ↦ hi (hf.subset (inter_subset_inter_left _ hs))

/-- Thinness is preserved by finite unions. -/
theorem Thin.union (hx : Thin h X) (hy : Thin h Y) : Thin h (X ∪ Y) := by
  apply (Finite.union hx hy).subset
  intro i hi
  by_cases he : (X ∩ {x | h x = i}).Finite
  · right
    intro hf
    apply hi
    rw [union_inter_distrib_right]
    exact he.union hf
  exact Or.inl he

/-- Finite sets are thin. -/
theorem Thin.of_finite (h : ℕ → ℕ) (hy : Y.Finite) : Thin h Y :=
  finite_empty.subset fun _ hi ↦ (hi (hy.subset inter_subset_left)).elim

/-- Thinness on generators suffices. -/
theorem thin_ideal (ht : ∀ a ∈ A, Thin h a) (hy : InIdeal A Y) : Thin h Y :=
  ideal_induction hy (fun _ ↦ Thin.of_finite h) ht (fun _ _ hs h ↦ h.mono hs)
    (fun _ _ a b ↦ a.union b)

/-- Coordinates used to control all images and preimages of a new row. -/
def coords (M : Set (ℕ → ℕ)) : Set (ℕ → ℕ) :=
  {g | ∀ H : Set (ℕ → ℕ), col ∈ H →
    (∀ h ∈ H, ∀ f ∈ M, h ∘ f ∈ H ∧ h ∘ Function.invFun f ∈ H) → g ∈ H}

/-- The original column coordinate is always present. -/
theorem col_mem : col ∈ coords M := fun _ h _ ↦ h

/-- Composition with a map or its inverse gives another coordinate. -/
theorem comp_mem (hh : h ∈ coords M) (hf : f ∈ M) :
    h ∘ f ∈ coords M ∧ h ∘ Function.invFun f ∈ coords M :=
  ⟨fun H hc hs ↦ (hs _ (hh H hc hs) f hf).1, fun H hc hs ↦ (hs _ (hh H hc hs) f hf).2⟩

/-- Monotonicity in the family of maps. -/
theorem coords_mono (hs : M ⊆ N) : coords M ⊆ coords N :=
  fun _ hh H hc h ↦ hh H hc (fun _ hg _ hf ↦ h _ hg _ (hs hf))

/-- Each coordinate can be coded by a finite word. -/
theorem countable_coords (hm : M.Countable) : (coords M).Countable := by
  let T (p : M × Bool) (h : ℕ → ℕ) := if p.2 then h ∘ p.1.val else h ∘ Function.invFun p.1.val
  let R (w : List (M × Bool)) := w.foldr T col
  have : Countable M := hm
  refine (countable_range R).mono fun g hg ↦ hg (range R) ⟨[], rfl⟩ ?_
  rintro _ ⟨w, rfl⟩ f hf
  exact ⟨⟨(⟨f, hf⟩, true) :: w, rfl⟩, ⟨(⟨f, hf⟩, false) :: w, rfl⟩⟩

/-- Each coordinate already occurs at a previous stage. -/
theorem coords_prior {F : OmegaOne → Set (ℕ → ℕ)} (hm : Monotone F)
    {δ : OmegaOne} (hd : ⊥ < δ) :
    coords (⋃ i < δ, F i) ⊆ ⋃ i < δ, coords (F i) := by
  refine fun g hg ↦ hg _ (mem_iUnion₂.mpr ⟨⊥, hd, col_mem⟩) ?_
  intro h hh f hf
  obtain ⟨i, hi, ht⟩ := mem_iUnion₂.mp hh
  obtain ⟨j, hj, hu⟩ := mem_iUnion₂.mp hf
  have hv := comp_mem (coords_mono (hm (le_max_left i j)) ht) (hm (le_max_right i j) hu)
  exact ⟨mem_iUnion₂.mpr ⟨_, max_lt hi hj, hv.1⟩, mem_iUnion₂.mpr ⟨_, max_lt hi hj, hv.2⟩⟩

/-- Thinness after every coordinate change. -/
def Saturated (M : Set (ℕ → ℕ)) (Y : Set ℕ) : Prop := ∀ h ∈ coords M, Thin h Y

/-- Every subset still satisfies all the requirements. -/
theorem Saturated.mono (hy : Saturated M Y) (hs : X ⊆ Y) : Saturated M X :=
  fun _ hh ↦ (hy _ hh).mono hs

private theorem thin_image (hy : Thin (h ∘ f) Y) : Thin h (f '' Y) := by
  apply Finite.subset hy
  intro i hi hf
  apply hi
  apply (hf.image f).subset
  rintro _ ⟨⟨x, hx, rfl⟩, he⟩
  exact ⟨x, ⟨hx, he⟩, rfl⟩

/-- Closure under the earlier maps in both directions. -/
theorem Saturated.stable (hy : Saturated M Y) (hf : f ∈ M) (hi : Function.Injective f) :
    Saturated M (f '' Y) ∧ Saturated M (f ⁻¹' Y) := by
  refine ⟨fun _ hh ↦ thin_image (hy _ (comp_mem hh hf).1), fun h hh ↦ ?_⟩
  apply (thin_image (hy _ (comp_mem hh hf).2)).mono
  exact fun x hx ↦ ⟨f x, hx, Function.leftInverse_invFun hi x⟩

/-- An ultrafilter concentrating on the required set and avoiding the ideal. -/
def Carries (A : Set (Set ℕ)) (X : Set ℕ) (p : Ultrafilter ℕ) : Prop :=
  X ∈ (p : Filter ℕ) ∧ (p : Filter ℕ) ≤ cofinite ∧ ∀ a ∈ A, aᶜ ∈ (p : Filter ℕ)

/-- The property passes down to any earlier subfamily. -/
theorem Carries.restrict {B : Set (Set ℕ)} {p : Ultrafilter ℕ} (hp : Carries A X p)
    (hs : B ⊆ A) : Carries B X p := ⟨hp.1, hp.2.1, fun _ h ↦ hp.2.2 _ (hs h)⟩

/-- Extend the filter of relatively co-small subsets of each positive set. -/
theorem assignment (A : Set (Set ℕ)) :
    ∃ q : Set ℕ → Ultrafilter ℕ, ∀ X, ¬ InIdeal A X → Carries A X (q X) := by
  apply Classical.axiomOfChoice (r := fun X p ↦ ¬ InIdeal A X → Carries A X p)
  intro X
  by_cases hx : InIdeal A X
  · exact ⟨pure 0, fun h ↦ (h hx).elim⟩
  let l : Filter ℕ :=
    { sets := {Y | InIdeal A (X \ Y)}
      univ_sets := by simp only [mem_ofPred_eq, sdiff_univ]; exact inIdeal_of_finite finite_empty
      sets_of_superset := fun hs hl ↦ InIdeal.mono hs (sdiff_subset_sdiff_right hl)
      inter_sets := by
        intro Y Z hy hz
        change InIdeal A (X \ (Y ∩ Z))
        rw [sdiff_inter]
        exact InIdeal.union hy hz }
  have : l.NeBot := by
    rw [neBot_iff, ne_eq, ← empty_mem_iff_bot]
    change ¬ InIdeal A (X \ ∅)
    rwa [sdiff_empty]
  have hle := Ultrafilter.of_le l
  refine ⟨Ultrafilter.of l, fun _ ↦ ⟨hle ?_, hle.trans ?_, fun a ha ↦ hle ?_⟩⟩
  · change InIdeal A (X \ X)
    rw [sdiff_self]
    exact inIdeal_of_finite finite_empty
  · intro Y hy
    exact inIdeal_of_finite ((mem_cofinite.mp hy).subset fun _ h ↦ h.2)
  exact (inIdeal_of_mem ha).mono fun _ h ↦ not_not.mp h.2

/-- Each coordinate value is eventually prescribed or arbitrarily large. -/
theorem exists_kind (p : Ultrafilter ℕ) (h : ℕ → ℕ) :
    ∃ k : Option ℕ, ∀ n : ℕ, ∀ᶠ x in (p : Filter ℕ), k = some (h x) ∨ n ≤ h x := by
  rcases (p.map h).le_cofinite_or_eq_pure with hi | ⟨i, hi⟩
  · refine ⟨none, fun n ↦ ?_⟩
    have he : ∀ᶠ x in (↑(p.map h) : Filter ℕ), n ≤ x :=
      (eventually_ge_atTop n).filter_mono (hi.trans_eq Nat.cofinite_eq_atTop)
    exact (show ∀ᶠ x in (p : Filter ℕ), n ≤ h x from he).mono fun _ h ↦ Or.inr h
  refine ⟨some i, fun n ↦ ?_⟩
  have he : ∀ᶠ x in (↑(p.map h) : Filter ℕ), i = x := by rw [hi]; simp
  exact (show ∀ᶠ x in (p : Filter ℕ), i = h x from he).mono fun _ h ↦ Or.inl (congrArg some h)

/-- The value selected by the ultrafilter, or none for a free image. -/
def kind (p : Ultrafilter ℕ) (h : ℕ → ℕ) : Option ℕ := (exists_kind p h).choose

/-- A simultaneous thin diagonal set for a coordinatewise bounded sequence of types. -/
theorem select_thin (ha : A.Countable) (hm : M.Countable) (u : ℕ → Set ℕ)
    (q : ℕ → Ultrafilter ℕ) (hq : ∀ i, Carries A (u i) (q i))
    (hk : ∀ h ∈ coords M, (range fun i ↦ kind (q i) h).Finite) :
    ∃ Y, (∀ a ∈ A, (Y ∩ a).Finite) ∧ Saturated M Y ∧ ∀ i, (Y ∩ u i).Infinite := by
  let E := ha.finiteExhaustion
  let H := (countable_coords hm).finiteExhaustion
  have pick (n : ℕ) : ∃ x ≥ n, x ∈ u n.unpair.1 ∧ (∀ a ∈ E n, x ∉ a) ∧
      ∀ h ∈ H n, kind (q n.unpair.1) h = some (h x) ∨ n ≤ h x := by
    let p := q n.unpair.1
    have hp := hq n.unpair.1
    have he : E n ⊆ A := (subset_iUnion (fun i ↦ E i) n).trans E.iUnion_eq.subset
    have hr : (⋂ a ∈ E n, aᶜ) ∈ (p : Filter ℕ) :=
      (biInter_mem (E.finite n)).mpr fun _ ha ↦ hp.2.2 _ (he ha)
    have ht : (⋂ h ∈ H n, {x | kind p h = some (h x) ∨ n ≤ h x}) ∈ (p : Filter ℕ) :=
      (biInter_mem (H.finite n)).mpr fun h _ ↦ (exists_kind p h).choose_spec n
    have hl : ∀ᶠ x in (p : Filter ℕ), n ≤ x :=
      (eventually_ge_atTop n).filter_mono (hp.2.1.trans_eq Nat.cofinite_eq_atTop)
    obtain ⟨x, hx, hu, he, ht⟩ := (hl.and (Eventually.and hp.1 (Eventually.and hr ht))).exists
    exact ⟨x, hx, hu, mem_iInter₂.mp he, mem_iInter₂.mp ht⟩
  choose x hl hu he hh using pick
  refine ⟨range x, ?_, ?_, ?_⟩
  · intro a ha
    have hv : a ∈ ⋃ n, E n := by rwa [E.iUnion_eq]
    obtain ⟨m, hm⟩ := mem_iUnion.mp hv
    apply ((finite_Iio m).image x).subset
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun h ↦ he n a (E.mono h hm) hn, rfl⟩
  · intro h ht
    have hv : h ∈ ⋃ n, H n := by rwa [H.iUnion_eq]
    obtain ⟨m, hm⟩ := mem_iUnion.mp hv
    apply ((hk _ ht).preimage (Option.some_injective _).injOn).subset
    intro j hj
    by_contra hn
    apply hj
    apply ((finite_Iic (max m j)).image x).subset
    rintro _ ⟨⟨n, rfl⟩, (heq : h (x n) = j)⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hle
    have hgt := lt_of_not_ge (show ¬ n ≤ max m j from hle)
    rcases hh n h (H.mono ((le_max_left _ _).trans hgt.le) hm) with ht | ht
    · exact hn ⟨n.unpair.1, ht.trans (congrArg some heq)⟩
    exact (not_le_of_gt ((le_max_right _ _).trans_lt hgt)) (ht.trans_eq heq)
  intro i
  apply infinite_of_forall_exists_gt
  intro t
  refine ⟨x (Nat.pair i (t + 1)), ⟨mem_range_self _, ?_⟩,
    lt_of_lt_of_le (Nat.lt_succ_self t) ((Nat.right_le_pair _ _).trans (hl _))⟩
  simpa only [Nat.unpair_pair] using hu (Nat.pair i (t + 1))

end

end TopologyByExample.OpenProblems.Resolved.ProfileKatetov
