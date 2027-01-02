/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTall
public import TopologyByExample.Theorems.AlphaBlocks
import all TopologyByExample.Theorems.AlphaBlocks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Two block arguments for the α-hierarchy

Joining the rows of a block upgrades tallness to nonmeagreness for
cofinite capture. For nonempty intersections one can split rows first
and arrange the new pieces in triangular blocks. Nonmeagreness on all
such matrices upgrades to infinite intersections with every original row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha

variable {J K : Set (Set ℕ)}

/-- The block condition passes to larger families. -/
theorem CoversBlocks.mono (h : CoversBlocks J) (hs : J ⊆ K) : CoversBlocks K := by
  intro F hf hd
  obtain ⟨I, hi, hh⟩ := h F hf hd
  exact ⟨I, hs hi, hh⟩

/-- The full family trivially meets the block condition. -/
theorem CoversBlocks.full (h : J = univ) : CoversBlocks J := by
  intro F _ _
  refine ⟨univ, h.symm ▸ mem_univ _, infinite_univ.mono ?_⟩
  exact fun i _ ↦ subset_univ _

/-- Use singletons to recover tallness from the block condition. -/
theorem CoversBlocks.tall (h : CoversBlocks J)
    (hl : ∀ ⦃I K⦄, I ⊆ K → K ∈ J → I ∈ J) : Tall J := by
  intro S hs
  let e := hs.natEmbedding _
  let f (i) := (e i).val
  have hf : Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨I, hi, ht⟩ := h (fun n ↦ {f n}) (fun _ ↦ ⟨finite_singleton _, singleton_nonempty _⟩)
    fun _ _ h ↦ disjoint_singleton.mpr (hf.ne h)
  refine ⟨I ∩ S, inter_subset_right, (ht.image hf.injOn).mono ?_, hl inter_subset_left hi⟩
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨hn (mem_singleton _), (e n).property⟩

variable {X : Type*} [TopologicalSpace X] {x : X} {q : Portion}
  {s : ℕ → Set X} {F : ℕ → Set ℕ}

/-- Joining a sequence of finite blocks of pairwise disjoint rows gives
another disjoint matrix. -/
theorem Rows.blocks (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (hf : ∀ i, (F i).Finite ∧ (F i).Nonempty) (hp : Pairwise (Disjoint on F)) :
    Rows x (fun n ↦ ⋃ i ∈ F n, s i) ∧ Pairwise (Disjoint on fun n ↦ ⋃ i ∈ F n, s i) := by
  constructor
  · intro n
    obtain ⟨i, hi⟩ := (hf n).2
    exact ⟨(hf n).1.countable.biUnion fun i _ ↦ (hs i).1,
      (hs i).2.1.mono fun _ h ↦ mem_iUnion₂.mpr ⟨i, hi, h⟩, hs.finite_union (hf n).1⟩
  intro n m hnm
  refine disjoint_left.mpr fun z hz hw ↦ ?_
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hz
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp hw
  have hij : i ≠ j := fun he ↦ disjoint_left.mp (hp hnm) hi (he.symm ▸ hj)
  exact disjoint_left.mp (hd hij) hzi hzj

/-- α₁.₅ amounts to capturing infinitely many whole blocks cofinitely. -/
theorem half_iff_blocks :
    Selects .half x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      CoversBlocks (rowIdeal .cofinite x s) := by
  refine ⟨fun h s hs hd F hf hp ↦ ?_, fun h ↦ half_iff_tall.mpr
    fun s hs hd ↦ (h s hs hd).tall (fun {_ _} ↦ rowIdeal.lower)⟩
  obtain ⟨ht, hdis⟩ := hs.blocks hd hf hp
  obtain ⟨A, ha, hc⟩ := selects_iff_disjoint.mp h _ ht hdis
  refine ⟨{i | (s i \ A).Finite}, ⟨A, ha, fun _ hi ↦ hi⟩, ?_⟩
  change {n | ((⋃ i ∈ F n, s i) \ A).Finite}.Infinite at hc
  refine hc.mono fun n hn i hi ↦ Set.Finite.subset hn ?_
  exact fun _ hz ↦ ⟨mem_iUnion₂.mpr ⟨i, hi, hz.1⟩, hz.2⟩

/-- The disjoint blocks with one subrow for each of the first n + 1 rows. -/
private def triangle (n : ℕ) := (fun i ↦ Nat.pair i n) '' Iic n

private theorem triangle_size (n) : (triangle n).Finite ∧ (triangle n).Nonempty :=
  ⟨(finite_Iic n).image _, ⟨_, n, mem_Iic.mpr le_rfl, rfl⟩⟩

private theorem triangle_disjoint : Pairwise (Disjoint on triangle) := by
  intro i j hij
  refine disjoint_left.mpr ?_
  rintro _ ⟨k, _, rfl⟩ ⟨l, _, he⟩
  exact hij (Prod.mk.inj (Nat.pairEquiv.injective he.symm)).2

/-- α₂ follows if on every disjoint matrix a converging set meets
each row of infinitely many whole blocks, even just once. -/
theorem two_of_hit_blocks
    (h : ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      CoversBlocks (rowIdeal .hit x s)) : Selects .two x := by
  apply selects_iff_disjoint.mpr
  intro s hs _
  obtain ⟨t, ht, hd, hsub⟩ := (hs.reindex (fun n ↦ (Nat.unpair n).1)).split
  obtain ⟨I, ⟨A, ha, hA⟩, hi⟩ := h t ht hd triangle triangle_size triangle_disjoint
  refine ⟨A, ha, fun i ↦ ?_⟩
  let D := {n | triangle n ⊆ I} \ Iio i
  have hD : D.Infinite := hi.sdiff (finite_Iio i)
  have hex (n : ℕ) (hn : n ∈ D) : (t (Nat.pair i n) ∩ A).Nonempty :=
    hA _ (hn.1 ⟨i, mem_Iic.mpr (not_lt.mp hn.2), rfl⟩)
  have : Nonempty X := ⟨x⟩
  choose! f hm using hex
  have hf : InjOn f D := by
    intro n hn m hm' he
    by_contra hne
    have hne' : Nat.pair i n ≠ Nat.pair i m :=
      fun h ↦ hne (Prod.mk.inj (Nat.pairEquiv.injective h)).2
    exact disjoint_left.mp (hd hne') (hm _ hn).1 (he.symm ▸ (hm _ hm').1)
  refine (hD.image hf).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨by simpa only [comp_apply, Nat.unpair_pair] using hsub _ (hm _ hn).1, (hm _ hn).2⟩

/-- Requiring only one hit on every row of every disjoint matrix still
characterizes α₂. -/
theorem two_iff_hit_full :
    Selects .two x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      rowIdeal .hit x s = univ := by
  refine ⟨fun h s hs hd ↦ ?_, fun h ↦ two_of_hit_blocks fun s hs hd ↦
    CoversBlocks.full (h s hs hd)⟩
  exact rowIdeal.full_iff.mpr (rowIdeal.infinite_subset
    (rowIdeal.full_iff.mp (two_iff_full.mp h _ hs hd)))

end TopologyByExample.Alpha
