/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A countably compact Urysohn space that is not Baire

The points are the eventually constant functions `f : ω₁ → ℕ∞`. Start from the topology of
pointwise convergence and refine it by declaring open, for each `n`, the set `Gₙ` of functions
whose eventual value is a natural number at least `n`.

* The space is Urysohn, since the identity onto the coarser pointwise topology, a subspace of a
  product of copies of the regular Hausdorff space `ℕ∞`, is a continuous injection.
* It is not a Baire space: each `Gₙ` is open and dense (a basic open set fixes finitely many
  coordinates, and the tail can be changed to any large natural number), and `⋂ Gₙ = ∅`.
* It is sequentially compact, hence countably compact. Given a sequence, its members are constant
  beyond a common countable ordinal `δ`; the restrictions to `[0, δ]` live in a compact metrizable
  countable product, so a subsequence converges there; extending the limit by its value at `δ`
  gives a pointwise limit `g`. If `g ∈ Gₙ`, its eventual value is a natural number `k`, an
  isolated point of `ℕ∞`, so the values at `δ` (the eventual values) are eventually `k` and the
  subsequence is eventually in `Gₙ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EventuallyConstantOmegaOneENat

/-- Eventually constant functions `ω₁ → ℕ∞`. -/
@[ext]
structure Pt : Type where
  /-- The underlying function. -/
  val : OmegaOne → ℕ∞
  /-- The function is constant beyond some point. -/
  ev : ∃ δ, ∀ α ≥ δ, val α = val δ

/-- The functions whose eventual value is a natural number at least `n`. -/
def G (n : ℕ) : Set Pt := {f | ∃ δ : OmegaOne, ∃ k : ℕ, n ≤ k ∧ ∀ α ≥ δ, f.val α = k}

/-- The pointwise topology refined by declaring each `G n` open. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.induced Pt.val inferInstance ⊓ TopologicalSpace.generateFrom (range G)

/-- Neighbourhoods in the refined topology. -/
theorem nhds_eq (f : Pt) :
    𝓝 f = comap Pt.val (𝓝 f.val) ⊓ ⨅ s ∈ {s | f ∈ s ∧ s ∈ range G}, 𝓟 s := by
  rw [← nhds_induced, ← TopologicalSpace.nhds_generateFrom]
  exact nhds_inf (t₁ := TopologicalSpace.induced Pt.val inferInstance)
    (t₂ := TopologicalSpace.generateFrom (range G))

/-- The underlying function depends continuously on the point. -/
theorem continuous_val : Continuous Pt.val :=
  continuous_iff_le_induced.2 inf_le_left

/-- Each `G n` is open. -/
theorem isOpen_G (n : ℕ) : IsOpen (G n) :=
  (TopologicalSpace.isOpen_generateFrom_of_mem (mem_range_self n)).mono inf_le_right

/-- The sets `G n` have empty intersection. -/
theorem iInter_G : ⋂ n, G n = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun f hf => ?_
  obtain ⟨δ, k, -, hk⟩ := mem_iInter.1 hf 0
  obtain ⟨δ', k', hkk', hk'⟩ := mem_iInter.1 hf (k + 1)
  have h := (hk (max δ δ') (le_max_left _ _)).symm.trans (hk' (max δ δ') (le_max_right _ _))
  have : k = k' := by exact_mod_cast h
  omega

/-- Each `G n` is dense. -/
theorem dense_G (n : ℕ) : Dense (G n) := by
  refine dense_iff_inter_open.2 fun U hU ⟨f, hfU⟩ => ?_
  have hUn : U ∈ 𝓝 f := hU.mem_nhds hfU
  rw [nhds_eq] at hUn
  obtain ⟨V, hV, W, hW, rfl⟩ := mem_inf_iff.1 hUn
  obtain ⟨V', hV', hV'V⟩ := mem_comap.1 hV
  rw [nhds_pi, Filter.mem_pi] at hV'
  obtain ⟨I, hI, t, ht, hIt⟩ := hV'
  obtain ⟨δ, hδ⟩ := f.ev
  obtain ⟨b, hb⟩ := hI.bddAbove
  let β := max b δ
  let N : ℕ := n + (f.val δ).toNat
  let h : Pt := ⟨fun α => if α ≤ β then f.val α else N, Order.succ β, fun α hα => by
    have h1 : ¬ α ≤ β := fun h => (Order.lt_succ β).not_ge (hα.trans h)
    have h2 : ¬ Order.succ β ≤ β := fun h => (Order.lt_succ β).not_ge h
    simp [h1, h2]⟩
  have hhG : ∀ m, m ≤ N → h ∈ G m := fun m hm => ⟨Order.succ β, N, hm, fun α hα => by
    have h1 : ¬ α ≤ β := fun h => (Order.lt_succ β).not_ge (hα.trans h)
    simp [h, h1]⟩
  refine ⟨h, ⟨hV'V (hIt fun i hi => ?_), ?_⟩, hhG n (Nat.le_add_right _ _)⟩
  · have hiβ : i ≤ β := (hb hi).trans (le_max_left _ _)
    simpa [h, hiβ] using mem_of_mem_nhds (ht i)
  · have hpure : pure h ≤ ⨅ s ∈ {s | f ∈ s ∧ s ∈ range G}, 𝓟 s := by
      refine le_iInf₂ fun s hs => (pure_le_principal _).2 ?_
      obtain ⟨hfs, m, rfl⟩ := hs
      obtain ⟨δ', k, hmk, hk⟩ := hfs
      apply hhG
      have e1 := hk (max δ δ') (le_max_right _ _)
      have e2 := hδ (max δ δ') (le_max_left _ _)
      have : f.val δ = k := e2.symm.trans e1
      simp only [N, this, ENat.toNat_natCast]
      omega
    exact hpure hW

/-- The space is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace Pt := by
  intro _
  have hd := dense_iInter_of_isOpen_nat isOpen_G dense_G
  rw [iInter_G] at hd
  have : Nonempty Pt := ⟨⟨fun _ => 0, ⊥, fun _ _ => rfl⟩⟩
  exact hd.nonempty.ne_empty rfl

/-- The space is Urysohn. -/
theorem t25Space : T25Space Pt :=
  T25Space.of_injective_continuous (fun _ _ h => Pt.ext h) continuous_val

/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Pt := by
  refine ⟨fun u _ => ?_⟩
  have hev : ∀ k, ∃ δ, ∀ α ≥ δ, (u k).val α = (u k).val δ := fun k => (u k).ev
  choose d hd using hev
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range d)
  have hconst : ∀ k, ∀ α ≥ δ, (u k).val α = (u k).val δ := fun k α hα => by
    have hdk : d k ≤ δ := hδ ⟨k, rfl⟩
    rw [hd k α (hdk.trans hα), hd k δ hdk]
  have : Countable (Iic δ) := (OmegaOne.countable_Iic δ).to_subtype
  let r : Pt → (Iic δ → ℕ∞) := fun f i => f.val i
  let top : Iic δ := ⟨δ, mem_Iic.2 le_rfl⟩
  obtain ⟨a, -, φ, hφ, ha⟩ :=
    (SeqCompactSpace.isSeqCompact_univ (X := Iic δ → ℕ∞)) (x := r ∘ u) fun _ => mem_univ _
  let gv : OmegaOne → ℕ∞ := fun α => if h : α ≤ δ then a ⟨α, h⟩ else a top
  have hgv : ∀ α ≥ δ, gv α = a top := fun α hα => by
    by_cases h : α ≤ δ
    · have : α = δ := le_antisymm h hα
      subst this
      simp [gv, top]
    · simp [gv, h]
  let g : Pt := ⟨gv, δ, fun α hα => (hgv α hα).trans (hgv δ le_rfl).symm⟩
  have hcoord : ∀ i : Iic δ, Tendsto (fun k => (u (φ k)).val i) atTop (𝓝 (a i)) :=
    fun i => tendsto_pi_nhds.1 ha i
  refine ⟨g, mem_univ _, φ, hφ, ?_⟩
  rw [nhds_eq]
  refine tendsto_inf.2 ⟨tendsto_comap_iff.2 (tendsto_pi_nhds.2 fun α => ?_), ?_⟩
  · by_cases h : α ≤ δ
    · simpa [g, gv, h] using hcoord ⟨α, h⟩
    · have hα : δ ≤ α := le_of_not_ge h
      simp only [Function.comp_apply]
      rw [show g.val α = a top from hgv α hα]
      exact (hcoord top).congr fun k => (hconst (φ k) α hα).symm
  · refine tendsto_iInf.2 fun s => tendsto_iInf.2 fun hs => tendsto_principal.2 ?_
    obtain ⟨hgs, m, rfl⟩ := hs
    obtain ⟨δ', k, hmk, hk⟩ := hgs
    have hak : a top = k :=
      (hgv (max δ δ') (le_max_left _ _)).symm.trans (hk (max δ δ') (le_max_right _ _))
    have hev := (hcoord top).eventually
      ((ENat.isOpen_singleton (by rw [hak]; exact ENat.natCast_ne_top k)).mem_nhds rfl)
    refine hev.mono fun j hj => ⟨δ, k, hmk, fun α hα => ?_⟩
    have hj' : (u (φ j)).val δ = k := by
      rw [← hak]
      exact hj
    exact (hconst (φ j) α hα).trans hj'

end TopologyByExample.EventuallyConstantOmegaOneENat
