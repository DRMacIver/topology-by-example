/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.InfiniteThinning
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Many copies of an ultrafilter limit over `ℕ`

Fix a free ultrafilter `p` on `ℕ`. The space is `ℕ ⊕ Y` with `Y` a set of cardinality `2 ^ 𝔠`;
the points of `ℕ` are isolated, and the neighbourhoods of a point `y ∈ Y` are the sets
containing `y` together with a member of `p`. A set is open when its trace on `ℕ` lies in `p`
as soon as it contains a point of `Y`.

* The space is `T₁`, and every point has, for each infinite set, an open neighbourhood missing
  infinitely many of its points (split the trace on `ℕ` and keep a half outside `p`), so it is
  sequentially discrete.
* Each `y ∈ Y` has the smallest-looking neighbourhood `{y} ∪ ℕ`; a basis must contain, for each
  `y`, a set meeting `Y` exactly in `{y}`, so the weight is at least `2 ^ 𝔠 > 𝔠`.
* `ℕ` and `ℕ ∪ {y}` are countable dense sets; a homeomorphism maps isolated points to isolated
  points, and `y` is not isolated, so no homeomorphism carries the first onto the second.

The declarations are in the namespace `TopologyByExample.UltrafilterLimitFan`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.UltrafilterLimitFan

/-- The fixed free ultrafilter. -/
noncomputable abbrev p : Ultrafilter ℕ := hyperfilter ℕ

/-- `ℕ` together with `2 ^ 𝔠` copies of a limit point of `p`. -/
def PFan : Type := ℕ ⊕ Set ℝ

/-- The points of `ℕ`. -/
def nat (n : ℕ) : PFan := Sum.inl n

/-- The limit points. -/
def lim (y : Set ℝ) : PFan := Sum.inr y

/-- The trace of a set on `ℕ`. -/
def trace (U : Set PFan) : Set ℕ := {n | nat n ∈ U}

instance : TopologicalSpace PFan where
  IsOpen U := ∀ y, lim y ∈ U → trace U ∈ p
  isOpen_univ _ _ := univ_mem
  isOpen_inter U V hU hV y hy := inter_mem (hU y hy.1) (hV y hy.2)
  isOpen_sUnion S hS y hy := by
    obtain ⟨U, hU, hyU⟩ := mem_sUnion.1 hy
    exact mem_of_superset (hS U hU y hyU) fun n hn ↦ mem_sUnion.2 ⟨U, hU, hn⟩

theorem isOpen_iff {U : Set PFan} : IsOpen U ↔ ∀ y, lim y ∈ U → trace U ∈ p := Iff.rfl

theorem nat_injective : Function.Injective nat := Sum.inl_injective

theorem lim_injective : Function.Injective lim := Sum.inr_injective

theorem nat_ne_lim (n : ℕ) (y : Set ℝ) : nat n ≠ lim y := Sum.inl_ne_inr

theorem forall_cases {P : PFan → Prop} (hn : ∀ n, P (nat n)) (hy : ∀ y, P (lim y)) (x : PFan) :
    P x := by
  rcases x with n | y
  exacts [hn n, hy y]

theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set PFan) := by
  intro y hy
  exact absurd hy (Ne.symm (nat_ne_lim n y))

theorem not_isOpen_singleton_lim (y : Set ℝ) : ¬IsOpen ({lim y} : Set PFan) := by
  intro h
  have h' := h y rfl
  have : trace {lim y} = ∅ := eq_empty_of_forall_notMem fun n hn ↦ nat_ne_lim n y hn
  rw [this] at h'
  exact p.empty_notMem h'

instance : T1Space PFan := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  intro y _
  have hfin : {n | nat n = x}.Finite :=
    Set.Subsingleton.finite fun a ha b hb ↦ nat_injective (ha.trans hb.symm)
  exact mem_of_superset (compl_mem_hyperfilter_of_finite hfin) fun n hn ↦ hn

instance : SequentiallyDiscreteSpace PFan := by
  refine InfiniteThinning.sequentiallyDiscreteSpace_of_thinning fun A hA x ↦ ?_
  by_cases hR : (nat ⁻¹' A).Infinite
  · obtain ⟨H, hHA, hH, hHp⟩ := InfiniteThinning.exists_infinite_subset_notMem hR p
    refine ⟨insert x (nat '' Hᶜ), fun y _ ↦ ?_, mem_insert x _, ?_⟩
    · exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 hHp) fun n hn ↦
        Or.inr ⟨n, hn, rfl⟩
    · have : ((nat '' H) \ {x}).Infinite :=
        (hH.image nat_injective.injOn).sdiff (finite_singleton x)
      refine this.mono ?_
      rintro _ ⟨⟨n, hn, rfl⟩, hnx⟩
      refine ⟨hHA hn, ?_⟩
      rintro (h | ⟨m, hm, hmn⟩)
      · exact hnx h
      · exact hm (nat_injective hmn ▸ hn)
  · have hA' : (A \ range nat).Infinite := by
      intro hfin
      refine hA ((hfin.union ((not_infinite.1 hR).image nat)).subset fun z hz ↦ ?_)
      by_cases h : z ∈ range nat
      · obtain ⟨n, rfl⟩ := h
        exact Or.inr ⟨n, hz, rfl⟩
      · exact Or.inl ⟨hz, h⟩
    refine ⟨insert x (range nat), fun y _ ↦ mem_of_superset univ_mem fun n _ ↦
      Or.inr ⟨n, rfl⟩, mem_insert x _, ?_⟩
    refine (hA'.sdiff (finite_singleton x)).mono ?_
    rintro z ⟨⟨hzA, hzr⟩, hzx⟩
    exact ⟨hzA, fun h ↦ h.elim hzx hzr⟩

theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum PFan := by
  rintro ⟨B, hB, hBc⟩
  have hopen : ∀ y, IsOpen (insert (lim y) (range nat)) := fun y _ _ ↦
    mem_of_superset univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩
  have hb : ∀ y, ∃ b ∈ B, lim y ∈ b ∧ b ⊆ insert (lim y) (range nat) := fun y ↦
    hB.exists_subset_of_mem_open (mem_insert _ _) (hopen y)
  choose b hbB hyb hbsub using hb
  have hinj : Function.Injective fun y ↦ (⟨b y, hbB y⟩ : B) := by
    intro y z h
    have h' : b y = b z := congrArg Subtype.val h
    have hz : lim y ∈ b z := h' ▸ hyb y
    rcases hbsub z hz with h'' | ⟨n, hn⟩
    · exact lim_injective h''
    · exact absurd hn (nat_ne_lim n y)
  have hle := (mk_le_of_injective hinj).trans hBc
  rw [mk_set, mk_real] at hle
  exact absurd hle (not_le.2 (cantor 𝔠))

theorem dense_range_nat : Dense (range nat) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  induction x using forall_cases with
  | hn n => exact ⟨nat n, hx, n, rfl⟩
  | hy y =>
    obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (hU y hx)
    exact ⟨nat n, hn, n, rfl⟩

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace PFan := by
  rintro ⟨h⟩
  let y₀ : Set ℝ := ∅
  obtain ⟨e, he⟩ := h (range nat) (insert (lim y₀) (range nat)) (countable_range nat)
    dense_range_nat ((countable_range nat).insert _)
    (dense_range_nat.mono (subset_insert _ _))
  have hy : lim y₀ ∈ e '' range nat := he ▸ mem_insert _ _
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hy
  have := e.isOpenMap _ (isOpen_singleton_nat n)
  rw [image_singleton, hn] at this
  exact not_isOpen_singleton_lim y₀ this

end TopologyByExample.UltrafilterLimitFan
