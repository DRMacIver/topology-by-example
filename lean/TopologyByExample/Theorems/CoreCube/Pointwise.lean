/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Tubes
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Pointwise cutoffs and convergence at the base

Infinitely many active predecessors of one point form the arms of a sequential fan.
An accumulation of active sites away from such predecessors gives a different obstruction.
The leaves over those sites accumulate at the point, but a converging sequence of leaves
would use only finitely many leaves per site. One tube excludes them all.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T] {b : A.B}

/-- The leaves above an active site converge to every specialization of the site. -/
theorem tendsto_leaves {d : A.D} (hd : d ∈ A.active) (hb : d.val ⤳ b) :
    Tendsto (fun j ↦ row (d, j) none : ℕ → Space A S T) atTop (𝓝 (base b)) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  obtain ⟨n, hn⟩ := has_tail hu d hd ((hb.map continuous_base).mem_open hu hx)
  exact eventually_atTop.mpr ⟨n, fun j hj ↦ hn j hj none⟩

private theorem avoid_leaves (hp : A.uniform = false) {d : ℕ → A.D} (hi : Injective d)
    (f : ℕ → ℕ) :
    ∃ U ∈ 𝓝 (base b : Space A S T), ∀ i j, j ≤ f i → row (d i, j) none ∉ U := by
  let g := extend d (fun i ↦ f i + 1) (fun _ ↦ 0)
  have hg : Allowed A g := fun h ↦ Bool.noConfusion (hp.symm.trans h)
  refine ⟨tube univ g, (open_tube isOpen_univ hg).mem_nhds
    (base_tube.mpr (mem_univ _)), fun i j h hj ↦ ?_⟩
  have hle := (row_tube.mp hj).2.2
  rw [show g (d i) = f i + 1 from hi.extend_apply _ _ i] at hle
  exact (Nat.not_succ_le_self _) (hle.trans h)

/-- Infinitely many distinct active predecessors obstruct even the weakest α-property. -/
theorem not_alpha_four (hp : A.uniform = false) {d : ℕ → A.D} (hi : Injective d)
    (ha : ∀ i, d i ∈ A.active) (hb : ∀ i, (d i).val ⤳ b) :
    ¬Alpha.Space .four (Space A S T) := by
  refine Alpha.not_four_of_fan (base b) (fun i j ↦ row (d i, j) none) ?_
    (fun i ↦ tendsto_leaves (ha i) (hb i)) ?_
  · intro i k j l h
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj (row.inj h).1
    exact ⟨hi h₁, h₂⟩
  · intro f
    obtain ⟨U, hu, hm⟩ := avoid_leaves (S := S) (T := T) (b := b) hp hi f
    exact ⟨U, hu, fun i ↦ hm i _ le_rfl⟩

/-- A finite selection on each arm can also be avoided by one neighbourhood. -/
theorem not_fanTightness (hp : A.uniform = false) {d : ℕ → A.D} (hi : Injective d)
    (ha : ∀ i, d i ∈ A.active) (hb : ∀ i, (d i).val ⤳ b) :
    ¬FanTightness .fin (Space A S T) := by
  intro h
  let p : ℕ → ℕ → Space A S T := fun i j ↦ row (d i, j) none
  have hc (i : ℕ) : base b ∈ closure (range (p i)) :=
    mem_closure_of_tendsto (tendsto_leaves (ha i) (hb i))
      (Eventually.of_forall fun j ↦ mem_range_self j)
  obtain ⟨B, hs, hf, hx⟩ := h.out _ _ hc
  have hbd (i : ℕ) : BddAbove (p i ⁻¹' B i) := by
    have hinj : Injective (p i) := fun _ _ e ↦ (Prod.mk.inj (row.inj e).1).2
    exact ((show (B i).Finite from hf i).preimage hinj.injOn).bddAbove
  choose f hf using hbd
  obtain ⟨U, hu, hm⟩ := avoid_leaves (S := S) (T := T) (b := b) hp hi f
  obtain ⟨x, hxu, hxb⟩ := mem_closure_iff_nhds.mp hx _ hu
  obtain ⟨i, hi'⟩ := mem_iUnion.mp hxb
  obtain ⟨j, rfl⟩ := hs i hi'
  exact hm i j (hf i hi') hxu

/-- If active sites approach a point without specializing to it, the pointwise choice
of cutoffs prevents even a transfinite radial witness. -/
theorem not_radial (hp : A.uniform = false) {D : Set A.D} (ha : D ⊆ A.active)
    (hb : b ∈ closure (Subtype.val '' D)) (hs : ∀ d ∈ D, ¬d.val ⤳ b) :
    ¬RadialSpace (Space A S T) := by
  let L : Set (Space A S T) := ⋃ d ∈ D, range fun j ↦ row (d, j) none
  have hc : L.Countable := (to_countable D).biUnion fun _ _ ↦ countable_range _
  have hx : base b ∈ closure L := by
    apply mem_closure_iff.mpr
    intro U hu hm
    obtain ⟨_, h, d, hd, rfl⟩ := mem_closure_iff.mp hb _ (open_iff.mp hu).trace hm
    obtain ⟨n, hn⟩ := has_tail hu d (ha hd) h
    exact ⟨_, hn n le_rfl none, mem_iUnion₂.mpr ⟨d, hd, mem_range_self n⟩⟩
  intro hr
  obtain ⟨K, _, _, _, hk, ht⟩ := hr.out _ _ hx
  have : Countable K := (hc.mono hk).to_subtype
  obtain ⟨u, hu⟩ := exists_seq_tendsto (atTop : Filter K)
  let y : ℕ → Space A S T := fun n ↦ (u n).val
  have hy : Tendsto y atTop (𝓝 (base b)) := ht.comp hu
  have hfin (d : A.D) : {j | row (d, j) none ∈ range y}.Finite := by
    have hne : ∀ᶠ n in atTop, foot (y n) ≠ d.val := by
      by_cases hd : d ∈ D
      · have ho := mt specializes_iff_forall_open.mpr (hs d hd)
        push Not at ho
        obtain ⟨U, hU, hbu, hdu⟩ := ho
        filter_upwards [hy.eventually ((hU.preimage continuous_foot).eventually_mem hbu)]
          with n hn e
        exact hdu (e ▸ (show foot (y n) ∈ U from hn))
      · apply Eventually.of_forall
        intro n
        have hmem : y n ∈ L := hk (u n).property
        obtain ⟨e, he, j, h⟩ := mem_iUnion₂.mp hmem
        rw [← h]
        exact fun h' ↦ hd (Subtype.ext h' ▸ he)
    have hindices : {n | foot (y n) = d.val}.Finite := by
      rw [← compl_compl {n | foot (y n) = d.val}, ← mem_cofinite, Nat.cofinite_eq_atTop]
      exact hne
    have hinj : Injective (fun j ↦ row (d, j) none : ℕ → Space A S T) :=
      fun _ _ e ↦ (Prod.mk.inj (row.inj e).1).2
    apply ((hindices.image y).preimage hinj.injOn).subset
    rintro j ⟨n, hn⟩
    exact ⟨n, show foot (y n) = d.val by rw [hn]; rfl, hn⟩
  choose f hf using fun d ↦ (hfin d).bddAbove
  have hg : Allowed A (fun d ↦ f d + 1) := fun h ↦ Bool.noConfusion (hp.symm.trans h)
  obtain ⟨n, hn⟩ := (hy.eventually ((open_tube isOpen_univ hg).eventually_mem
    (base_tube.mpr (mem_univ b)))).exists
  obtain ⟨d, _, j, he⟩ := mem_iUnion₂.mp (show y n ∈ L from hk (u n).property)
  change y n ∈ tube _ _ at hn
  rw [← he] at hn
  exact (Nat.not_succ_le_self _) ((row_tube.mp hn).2.2.trans (hf d ⟨n, he.symm⟩))

end TopologyByExample.CoreCube.Space
