/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.Theorems.EllentuckVanDouwen
import TopologyByExample.Theorems.CountablyMetacompactDecreasing
import TopologyByExample.OpenProblems.Solutions.EllentuckBlocks
import TopologyByExample.OpenProblems.Solutions.EllentuckClosed
import TopologyByExample.OpenProblems.Solutions.EllentuckColours

/-!
# TBE-OP-2211: The Ellentuck space is not countably metacompact

Identify the natural numbers with pairs. Label graphs by natural numbers so
that every colour is nonmeagre in Baire space and changing finitely many
values cannot change the label. Partial graphs containing a tail of a graph
of label at least n form a closed set F n. Their intersection is empty.

Given open supersets U n of F n, we grow a finite stem inside a shrinking
reservoir. For each stage, stem and cutoff we fix a finite block witnessing
openness for a nonmeagre set of graphs. We keep infinitely many blocks
available for every stage and stem. This is possible because a generic graph
matches infinitely many of any one of these sequences of available blocks.
The union of the stems then belongs to every U n.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2211

private def tail (i : ℕ) (f : ℕ → ℕ) : Set ℕ :=
  {k | ∃ j ≥ i, Nat.pair j (f j) = k}

private def functional (s : Set ℕ) : Prop :=
  ∀ i j k, Nat.pair i j ∈ s → Nat.pair i k ∈ s → j = k

private def legal (p : Finset ℕ) (i : ℕ) : Prop :=
  functional ↑p ∧ ∀ k ∈ p, k < i

/-- The old stem and the new graph use disjoint sets of arguments. -/
private theorem extend {p : Finset ℕ} {i : ℕ} (hp : legal p i) (f : ℕ → ℕ) :
    functional (↑p ∪ tail i f) := by
  have ht (a b : ℕ) (h : Nat.pair a b ∈ tail i f) : i ≤ a ∧ f a = b := by
    obtain ⟨j, hj, he⟩ := h
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
    exact ⟨hj, rfl⟩
  have hs (a b : ℕ) (h : Nat.pair a b ∈ p) : a < i :=
    lt_of_le_of_lt (Nat.left_le_pair a b) (hp.2 _ h)
  rintro a b c (hb | hb) (hc | hc)
  · exact hp.1 _ _ _ hb hc
  · exact ((hs _ _ hb).not_ge (ht _ _ hc).1).elim
  · exact ((hs _ _ hc).not_ge (ht _ _ hb).1).elim
  · exact (ht _ _ hb).2.symm.trans (ht _ _ hc).2

private def good (U : Set Ellentuck) (p : Finset ℕ) (i : ℕ) (b : Finset ℕ)
    (f : ℕ → ℕ) : Prop :=
  b.Nonempty ∧ ↑b ⊆ tail i f ∧
    (legal p i → Ellentuck.basic (p ∪ b) (↑p ∪ tail i f) ⊆ U)

/-- Countably many choices of the witnessing block suffice to cover a colour. -/
private theorem findBlock (U : Set Ellentuck) (ho : IsOpen U)
    (C : Set (ℕ → ℕ)) (hc : ¬ IsMeagre C)
    (hu : ∀ f ∈ C, ∀ A : Ellentuck,
      (∀ᶠ j in atTop, Nat.pair j (f j) ∈ Ellentuck.val A) → functional (Ellentuck.val A) →
      A ∈ U) (p : Finset ℕ) (i : ℕ) :
    ∃ b, ¬ IsMeagre {f | good U p i b f} := by
  by_contra! h
  apply hc
  refine (isMeagre_iUnion h).mono fun f hf ↦ mem_iUnion.mpr ?_
  let a := Nat.pair i (f i)
  have ha : a ∈ tail i f := ⟨i, le_rfl, rfl⟩
  by_cases hp : legal p i
  · have hinf : (↑p ∪ tail i f : Set ℕ).Infinite := by
      rw [Set.infinite_iff_exists_gt]
      intro n
      let j := max i (n + 1)
      exact ⟨Nat.pair j (f j), .inr ⟨j, le_max_left _ _, rfl⟩,
        (le_max_right i (n + 1)).trans (Nat.left_le_pair j _)⟩
    let A : Ellentuck := ⟨_, hinf⟩
    have hA : A ∈ U := hu f hf A (by
      filter_upwards [eventually_ge_atTop i] with j hj
      exact .inr ⟨j, hj, rfl⟩) (extend hp f)
    obtain ⟨s, hs, hsu⟩ := ho A hA
    refine ⟨insert a (s \ p), Finset.insert_nonempty _ _, ?_, ?_⟩
    · intro k hk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact ha
      obtain ⟨hks, hkp⟩ := Finset.mem_sdiff.mp hk
      exact (show k ∈ (↑p ∪ tail i f : Set ℕ) from hs hks).resolve_left hkp
    · intro _ y hy
      refine hsu ⟨fun k hk ↦ hy.1 ?_, hy.2⟩
      by_cases hkp : k ∈ p
      · exact Finset.mem_union_left _ hkp
      exact Finset.mem_union_right _ (Finset.mem_insert_of_mem
        (Finset.mem_sdiff.mpr ⟨hk, hkp⟩))
  · exact ⟨{a}, Finset.singleton_nonempty _, by simpa using ha, fun he ↦ (hp he).elim⟩

private abbrev Blocks := ℕ → Finset ℕ → ℕ → Finset ℕ

private def rich (B : Blocks) (S : Set ℕ) : Prop :=
  ∀ n p, {i | (B n p i : Set ℕ) ⊆ S}.Infinite

/-- A nonmeagre set meets each residual set. -/
private theorem pick {P Q : (ℕ → ℕ) → Prop} (h : ¬ IsMeagre {f | P f})
    (hq : ∀ᶠ f in residual (ℕ → ℕ), Q f) : ∃ f, P f ∧ Q f := by
  by_contra! h'
  apply h
  filter_upwards [hq] with f hf
  exact fun hp ↦ h' f hp hf


variable {B : Blocks} {U : ℕ → Set Ellentuck}

/-- Intersecting the reservoir with a generic graph preserves all the supplies of blocks. -/
private theorem preserve (hB : ∀ n p i, ¬ IsMeagre {f | good (U n) p i (B n p i) f})
    {S : Set ℕ} (hs : rich B S) (k : ℕ) :
    ∀ᶠ f in residual (ℕ → ℕ), rich B (S ∩ tail k f) := by
  unfold rich
  apply eventually_countable_forall.mpr
  intro n
  apply eventually_countable_forall.mpr
  intro p
  have hex (i : ℕ) : ∃ f, (B n p i : Set ℕ) ⊆ tail i f := by
    obtain ⟨f, hf, _⟩ := pick (hB n p i) (eventually_true _)
    exact ⟨f, hf.2.1⟩
  choose b hb using hex
  let T (i : ℕ) := (B n p i).image (fun a ↦ (Nat.unpair a).1)
  have low (i j : ℕ) (hj : j ∈ T i) : i ≤ j := by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hj
    obtain ⟨l, hl, rfl⟩ := hb i ha
    simpa using hl
  filter_upwards [EllentuckBlocks.matches T low b _ (hs n p)] with f hf
  rw [Set.infinite_iff_exists_gt]
  intro m
  obtain ⟨i, ⟨hi, he⟩, him⟩ := hf.exists_gt (max k m)
  refine ⟨i, ?_, lt_of_le_of_lt (le_max_right _ _) him⟩
  intro a ha
  refine ⟨hi ha, ?_⟩
  obtain ⟨j, hj, rfl⟩ := hb i ha
  have hjT : j ∈ T i := Finset.mem_image.mpr ⟨_, ha, by simp⟩
  exact ⟨j, (le_max_left _ _).trans (him.le.trans hj), by rw [he j hjT]⟩

private structure State (B : Blocks) where
  p : Finset ℕ
  S : Set ℕ
  graph : functional ↑p
  sub : ↑p ⊆ S
  supply : rich B S

/-- Extend the stem past n, keeping its whole basic neighbourhood inside U n. -/
private theorem step (hB : ∀ n p i, ¬ IsMeagre {f | good (U n) p i (B n p i) f})
    (n : ℕ) (a : State B) :
    ∃ b : State B, a.p ⊆ b.p ∧ b.S ⊆ a.S ∧ (∃ m ∈ b.p, n < m) ∧
      Ellentuck.basic b.p b.S ⊆ U n := by
  obtain ⟨k, hk⟩ := a.p.finite_toSet.bddAbove
  obtain ⟨i, hi, hin⟩ := (a.supply n a.p).exists_gt (max k n)
  have hp : legal a.p i :=
    ⟨a.graph, fun m hm ↦ lt_of_le_of_lt ((hk hm).trans (le_max_left _ _)) hin⟩
  obtain ⟨f, ⟨hne, htail, hu⟩, hf⟩ := pick (hB n a.p i) (preserve hB a.supply i)
  let q := a.p ∪ B n a.p i
  let D : Set ℕ := ↑a.p ∪ tail i f
  have hq : ↑q ⊆ D := by
    simp only [q, Finset.coe_union]
    exact union_subset_union_right _ htail
  have hs : ↑q ⊆ a.S ∩ D := by
    apply subset_inter _ hq
    simp only [q, Finset.coe_union]
    exact union_subset a.sub hi
  have hr : rich B (a.S ∩ D) := fun l p ↦
    Set.Infinite.mono (fun _ ht m hm ↦ ⟨(ht hm).1, .inr (ht hm).2⟩) (hf l p)
  have hg : functional ↑q := fun l j m hj hm ↦ extend hp f l j m (hq hj) (hq hm)
  refine ⟨⟨q, a.S ∩ D, hg, hs, hr⟩, Finset.subset_union_left, inter_subset_left, ?_, ?_⟩
  · obtain ⟨m, hm⟩ := hne
    refine ⟨m, Finset.mem_union_right _ hm, ?_⟩
    obtain ⟨j, hj, rfl⟩ := htail hm
    exact lt_of_lt_of_le (lt_of_le_of_lt (le_max_right _ _) hin)
      (hj.trans (Nat.left_le_pair _ _))
  · intro y hy
    exact hu hp ⟨hy.1, hy.2.trans inter_subset_right⟩


/-- The increasing union is infinite and lies inside every chosen neighbourhood. -/
private theorem meet (hB : ∀ n p i, ¬ IsMeagre {f | good (U n) p i (B n p i) f}) :
    (⋂ n, U n).Nonempty := by
  choose next hnext using step hB
  let start : State B :=
    ⟨∅, univ, by simp [functional], subset_univ _, by simp [rich, Set.infinite_univ]⟩
  let u : ℕ → State B := Nat.rec start next
  have hm : Monotone (fun n ↦ (u n).p) :=
    monotone_nat_of_le_succ fun n ↦ (hnext n (u n)).1
  have ha : Antitone (fun n ↦ (u n).S) :=
    antitone_nat_of_succ_le fun n ↦ (hnext n (u n)).2.1
  let Y : Set ℕ := ⋃ n, ((u n).p : Set ℕ)
  have hi : Y.Infinite := by
    rw [Set.infinite_iff_exists_gt]
    intro n
    obtain ⟨m, hm', hmn⟩ := (hnext n (u n)).2.2.1
    exact ⟨m, mem_iUnion.mpr ⟨n + 1, hm'⟩, hmn⟩
  have hs (i : ℕ) : Y ⊆ (u i).S := by
    apply iUnion_subset
    intro j
    rcases le_total i j with h | h
    · exact (u j).sub.trans (ha h)
    · exact (Finset.coe_subset.mpr (hm h)).trans (u i).sub
  refine ⟨⟨Y, hi⟩, mem_iInter.mpr fun n ↦ (hnext n (u n)).2.2.2 ?_⟩
  exact ⟨subset_iUnion (fun j ↦ ((u j).p : Set ℕ)) (n + 1), hs (n + 1)⟩

/-- The Ellentuck space fails countable metacompactness. -/
public theorem disproved : ¬ FrontierMined.EllentuckCountableMetacompactness := by
  intro h
  let _ : CountablyMetacompactSpace Ellentuck := h
  obtain ⟨C, hc, he⟩ := EllentuckColours.exists_colours
  obtain ⟨F, hf, hm, hz, hg⟩ := EllentuckClosed.exists_closed C he
  obtain ⟨U, ho, hu, hem⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hf hm hz
  choose B hb using fun n ↦ findBlock (U n) (ho n) (C n) (hc n)
    (fun f hcf A ht ha ↦ hu n (hg n f hcf A ht ha))
  exact (meet hb).ne_empty hem

/-- The equivalent powerset formulation asked by van Douwen and Scott. -/
public theorem omega_disproved : ¬ CountablyMetacompactSpace VanDouwenOmega :=
  fun h ↦ disproved (VanDouwenOmega.countablyMetacompactSpace_iff.mpr h)

end TopologyByExample.OpenProblems.Solutions.TbeOp2211
