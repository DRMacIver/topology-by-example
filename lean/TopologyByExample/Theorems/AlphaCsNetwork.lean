/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable cs*-networks in α₄ spaces

For each neighbourhood it suffices to have some member of a countable
family inside it meeting a given converging set infinitely often.
The α₄ condition turns finite unions of these sets into sets absorbing
every converging set at the given point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.Alpha

variable {Y : Type*} [TopologicalSpace Y]

/-- Countable cs*-character, tested on infinite converging sets.
A member of the family can always be enlarged by its centre. -/
def CountableCsStar (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ y : Y, ∃ L : Set (Set Y), L.Countable ∧ ∀ U : Set Y, IsOpen U → y ∈ U →
    ∀ S : Set Y, S.Infinite → Converges y S → ∃ W ∈ L, W ⊆ U ∧ (W ∩ S).Infinite

namespace CountableCsStar

variable [Alpha.Space .four Y]

private theorem diagonal {y : Y} {V : ℕ → Set Y} (hm : Monotone V)
    {s : ℕ → Set Y} (hs : Alpha.Rows y s) (hd : ∀ n, Disjoint (s n) (V n)) :
    ∃ S, S.Infinite ∧ Alpha.Converges y S ∧ ∀ n, (V n ∩ S).Finite := by
  obtain ⟨t, ht, hdis, hsub⟩ := Alpha.splitRows hs
  obtain ⟨A, -, -, -, hA, hhit⟩ := Alpha.Space.out (k := .four) y t ht (by simp)
  let H := {n | (t n ∩ A).Nonempty}
  have : Infinite H := Set.Infinite.to_subtype hhit
  choose f hf hfA using fun i : H ↦ show ∃ z ∈ t i.val, z ∈ A from i.property
  have hi : Injective f := by
    intro i j e
    apply Subtype.ext
    by_contra h
    exact disjoint_left.mp (hdis h) (hf i) (e.symm ▸ hf j)
  refine ⟨range f, infinite_range_of_injective hi, fun U hu ↦
    (hA U hu).subset (sdiff_subset_sdiff_left (range_subset_iff.mpr hfA)), fun n ↦ ?_⟩
  have hiH : Injective (Subtype.val : H → ℕ) := Subtype.val_injective
  apply (((finite_Iio n).preimage hiH.injOn).image f).subset
  rintro _ ⟨hz, i, rfl⟩
  exact ⟨i, lt_of_not_ge fun he ↦ disjoint_left.mp (hd i.val)
    (hsub i.val (hf i)) (hm he hz), rfl⟩

private theorem finite_stage {y : Y} {V : ℕ → Set Y} (hm : Monotone V)
    (hv : ∀ S : Set Y, S.Infinite → Converges y S → ∃ n, (V n ∩ S).Infinite) :
    ∃ n, ∀ S, Converges y S → (S \ V n).Finite := by
  by_contra! hn
  have row (n : ℕ) :
      ∃ S, (S.Countable ∧ S.Infinite ∧ Converges y S) ∧ Disjoint S (V n) := by
    obtain ⟨S, hs, hi⟩ := hn n
    obtain ⟨T, ht, hc, hin⟩ := Set.Infinite.exists_subset_countable_infinite hi
    exact ⟨T, ⟨hc, hin, fun U hu ↦ (hs U hu).subset
      (sdiff_subset_sdiff_left (ht.trans sdiff_subset))⟩, disjoint_left.mpr fun _ h ↦ (ht h).2⟩
  choose s hs hd using row
  obtain ⟨S, hS, hc, hf⟩ := diagonal hm hs hd
  obtain ⟨n, hn⟩ := hv S hS hc
  exact hn (hf n)

/-- Decreasing families of sets absorbing convergence, cofinal in the
open neighbourhoods of each point. -/
theorem base (h : CountableCsStar Y) (y : Y) :
    ∃ B : ℕ → Set Y, (∀ n, y ∈ B n) ∧ Antitone B ∧
      (∀ S, Converges y S → ∀ n, (S \ B n).Finite) ∧
      ∀ U : Set Y, IsOpen U → y ∈ U → ∃ n, B n ⊆ U := by
  obtain ⟨L, hL, hl⟩ := h y
  let F := {s : Set (Set Y) | (s.Finite ∧ s ⊆ L) ∧
    ∀ S, Converges y S → (S \ ⋃₀ s).Finite}
  have hF : F.Countable := (countable_ofPred_finite_subset hL).mono fun _ h ↦ h.1
  have refine_open (U : Set Y) (hu : IsOpen U) (hy : y ∈ U) : ∃ s ∈ F, ⋃₀ s ⊆ U := by
    obtain ⟨e, he⟩ := (hL.insert ∅).exists_eq_range (insert_nonempty _ _)
    let G (n : ℕ) := (e '' Iic n) ∩ {W | W ∈ L ∧ W ⊆ U}
    have hm : Monotone fun n ↦ ⋃₀ G n :=
      fun _ _ h ↦ sUnion_mono (inter_subset_inter
        (image_mono (Iic_subset_Iic.mpr h)) Subset.rfl)
    have hit (S : Set Y) (hi : S.Infinite) (hc : Converges y S) : ∃ n, (⋃₀ G n ∩ S).Infinite := by
      obtain ⟨W, hw, hwU, hws⟩ := hl U hu hy S hi hc
      obtain ⟨n, rfl⟩ := show W ∈ range e by rw [← he]; exact .inr hw
      have hmem : e n ∈ G n := ⟨mem_image_of_mem e (mem_Iic.mpr le_rfl), hw, hwU⟩
      exact ⟨n, hws.mono (inter_subset_inter (subset_sUnion_of_mem hmem) Subset.rfl)⟩
    obtain ⟨n, hn⟩ := finite_stage hm hit
    exact ⟨G n, ⟨⟨((finite_Iic n).image e).inter_of_left _, fun _ h ↦ h.2.1⟩, hn⟩,
      sUnion_subset fun _ h ↦ h.2.2⟩
  obtain ⟨s, hs, -⟩ := refine_open _ isOpen_univ (mem_univ _)
  obtain ⟨f, hf⟩ := hF.exists_eq_range ⟨s, hs⟩
  have mem (j) : f j ∈ F := by rw [hf]; exact mem_range_self _
  refine ⟨fun n ↦ insert y (⋂ j ∈ Iic n, ⋃₀ f j), fun _ ↦ mem_insert _ _,
    fun _ _ h ↦ insert_subset_insert (biInter_subset_biInter_left (Iic_subset_Iic.mpr h)),
    fun S hc n ↦ ?_, fun U hu hy ↦ ?_⟩
  · refine Set.Finite.subset ?_ (sdiff_subset_sdiff_right (subset_insert _ _))
    simp only [sdiff_iInter]
    exact (finite_Iic n).biUnion fun j _ ↦ (mem j).2 S hc
  obtain ⟨t, ht, hsub⟩ := refine_open U hu hy
  obtain ⟨i, rfl⟩ := show t ∈ range f by rwa [← hf]
  exact ⟨i, insert_subset hy ((iInter₂_subset i (mem_Iic.mpr le_rfl)).trans hsub)⟩

/-- Countable cs*-character upgrades α₄ to α₁. -/
theorem alphaOne (h : CountableCsStar Y) : Alpha.Space .one Y := by
  choose B _ ha hs href using h.base
  exact WeakLimits.alpha_of_absorbs ha href fun {x S} hc ↦ hs x S hc

/-- In a Fréchet–Urysohn T₁ space with α₄, countable cs*-character gives
first countability. -/
theorem first [T1Space Y] [FrechetUrysohnSpace Y] (h : CountableCsStar Y) :
    FirstCountableTopology Y := by
  choose B hr _ hs href using h.base
  exact WeakLimits.first_of_absorbs hr href fun {x S} hc ↦ hs x S hc

/-- Sequentiality makes the families of absorbing sets weak bases. -/
theorem weak [T1Space Y] [SequentialSpace Y] (h : CountableCsStar Y) : RadialMore.Weak Y := by
  choose B hr ha hs href using h.base
  refine ⟨B, hr, ha, fun U ↦ ⟨fun hu x hx ↦ href x U hu hx,
    fun hu ↦ isClosed_compl_iff.mp ?_⟩⟩
  refine IsSeqClosed.isClosed fun f x hf ht hx ↦ ?_
  obtain ⟨n, hn⟩ := hu x hx
  have hfin : (range f).Finite := (hs x _ (WeakLimits.range_converges ht) n).subset (by
    rintro _ ⟨i, rfl⟩
    exact ⟨mem_range_self _, fun h ↦ hf i (hn h)⟩)
  exact WeakLimits.infinite_range ht (fun ⟨i, h⟩ ↦ hf i (h.symm ▸ hx)) hfin

/-- The three consequences of the absorbing families, with the
separation hypothesis confined to the countability conclusions. -/
theorem consequences (h : CountableCsStar Y) :
    Space .one Y ∧ (T1Space Y → SequentialSpace Y → RadialMore.Weak Y) ∧
      (T1Space Y → FrechetUrysohnSpace Y → FirstCountableTopology Y) :=
  ⟨h.alphaOne, fun _ _ ↦ h.weak, fun _ _ ↦ h.first⟩

end CountableCsStar

end TopologyByExample.Alpha
