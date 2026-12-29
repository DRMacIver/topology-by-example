/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Metric
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Countable tightness and Fréchet–Urysohn products

In a space of countable tightness one can test the Fréchet–Urysohn property on
countable subspaces. For products we prove countable tightness by passing to
finite projections or by lifting sequences over a closed countably compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

/-- In a countably tight space the Fréchet–Urysohn property follows from the
corresponding property for countable subspaces. -/
public theorem frechet_of_countable_subspaces {X : Type*} [TopologicalSpace X]
    [CountablyTightSpace X] (h : ∀ C : Set X, C.Countable → FrechetUrysohnSpace C) :
    FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨C, hc, hcc, hxc⟩ := CountablyTightSpace.out A x hx
  let D := insert x C
  have : FrechetUrysohnSpace D := h D (hcc.insert x)
  let y : D := ⟨x, mem_insert x C⟩
  have hy : y ∈ closure ((Subtype.val : D → X) ⁻¹' C) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    change x ∈ closure (Subtype.val '' ((Subtype.val : D → X) ⁻¹' C))
    refine closure_mono ?_ hxc
    exact fun z hz ↦ ⟨⟨z, mem_insert_of_mem _ hz⟩, hz, rfl⟩
  obtain ⟨s, hs, hl⟩ := mem_closure_iff_seq_limit.mp hy
  exact ⟨Subtype.val ∘ s, fun n ↦ hc (hs n), (continuous_subtypeVal.tendsto y).comp hl⟩

/-- A regular countably compact Fréchet–Urysohn space times a Fréchet–Urysohn space
has countable tightness. -/
public theorem countablyTight_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [RegularSpace X] [CountablyCompactSpace X] [FrechetUrysohnSpace X] [FrechetUrysohnSpace Y] :
    CountablyTightSpace (X × Y) := by
  refine ⟨fun A ⟨x, y⟩ hxy ↦ ?_⟩
  let B := {z : X | ∃ C ⊆ A, C.Countable ∧ (z, y) ∈ closure C}
  have hB : x ∈ closure B := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨W, hw, hwc, hwu⟩ := exists_mem_nhds_isClosed_subset hu
    have hy : y ∈ closure {v | ∃ u ∈ W, (u, v) ∈ A} := by
      refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
      obtain ⟨p, hp, hpa⟩ := mem_closure_iff_nhds.mp hxy _ (prod_mem_nhds hw hv)
      exact ⟨p.2, hp.2, p.1, hp.1, hpa⟩
    obtain ⟨v, hv, hl⟩ := mem_closure_iff_seq_limit.mp hy
    choose u hu ha using hv
    obtain ⟨z, hz, hcl⟩ := hwc.isCountablyCompact.seq_clusterPt u (Eventually.of_forall hu)
    let f (n : ℕ) := (u n, v n)
    refine ⟨z, hwu hz, range f, range_subset_iff.mpr ha, countable_range _, ?_⟩
    refine mem_closure_iff_nhds.mpr fun V hV ↦ ?_
    obtain ⟨P, hp, Q, hq, hs⟩ := mem_nhds_prod_iff.mp hV
    obtain ⟨n, hn, hn'⟩ :=
      ((mapClusterPt_iff_frequently.mp hcl P hp).and_eventually (hl.eventually hq)).exists
    exact ⟨f n, hs ⟨hn, hn'⟩, mem_range_self n⟩
  obtain ⟨z, hz, hl⟩ := mem_closure_iff_seq_limit.mp hB
  choose C hc hcc hmem using hz
  refine ⟨⋃ n, C n, iUnion_subset hc, countable_iUnion hcc, ?_⟩
  exact isClosed_closure.mem_of_tendsto (hl.prodMk_nhds tendsto_const_nhds)
    (Eventually.of_forall fun n ↦ closure_mono (subset_iUnion C n) (hmem n))

/-- Under Malykhin's principle a countably compact Fréchet–Urysohn group has a
Fréchet–Urysohn square. -/
public theorem op678 (h : Malykhin) :
    PearlTopologyProceedings1.PearlL09CountablyCompactFrechetGroupSquare := by
  intro G _ _ _ _ _ _
  have : CountablyTightSpace (G × G) := countablyTight_prod
  apply frechet_of_countable_subspaces
  intro C hc
  let S := Prod.fst '' C
  let T := Prod.snd '' C
  have : MetrizableSpace S := h.metrizable_of_isSeparable (hc.image _).isSeparable
  have : MetrizableSpace T := h.metrizable_of_isSeparable (hc.image _).isSeparable
  let e : C → S × T := fun p ↦
    (⟨p.val.1, mem_image_of_mem _ p.property⟩, ⟨p.val.2, mem_image_of_mem _ p.property⟩)
  have he : IsEmbedding e := (IsEmbedding.of_comp_iff
    (IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal)).mp IsEmbedding.subtypeVal
  exact he.isInducing.frechetUrysohnSpace

/-- If the finite powers are Fréchet–Urysohn, the countable power has countable tightness.
For each finite initial segment take a convergent sequence of projections and lift it
to the given set. -/
public theorem countablyTight_power {X : Type*} [TopologicalSpace X]
    (h : ∀ n : ℕ, FrechetUrysohnSpace (Fin n → X)) : CountablyTightSpace (ℕ → X) := by
  refine ⟨fun A x hx ↦ ?_⟩
  let r (n : ℕ) (f : ℕ → X) : Fin n → X := fun i ↦ f i.val
  have aux (n : ℕ) : ∃ s : ℕ → (ℕ → X), (∀ k, s k ∈ A) ∧
      Tendsto (r n ∘ s) atTop (𝓝 (r n x)) := by
    have := h n
    have hc : Continuous (r n) := continuous_pi fun i ↦ continuous_apply i.val
    have hp : r n x ∈ closure (r n '' A) :=
      image_closure_subset_closure_image hc ⟨x, hx, rfl⟩
    obtain ⟨v, hv, hl⟩ := mem_closure_iff_seq_limit.mp hp
    choose s hs he using hv
    exact ⟨s, hs, (show r n ∘ s = v from funext he).symm ▸ hl⟩
  choose s hs hl using aux
  refine ⟨⋃ n, range (s n), iUnion_subset fun n ↦ range_subset_iff.mpr (hs n),
    countable_iUnion fun n ↦ countable_range _, ?_⟩
  refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
  obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp hu x hxu
  let n := F.sup id + 1
  have he : ∀ᶠ k in atTop, ∀ i ∈ F, s n k i ∈ V i := by
    refine (eventually_all_finite F.finite_toSet).mpr fun i hi ↦ ?_
    have hi' : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    exact (tendsto_pi_nhds.mp (hl n) ⟨i, hi'⟩).eventually
      ((hv i hi).1.mem_nhds (hv i hi).2)
  obtain ⟨k, hk⟩ := he.exists
  exact ⟨s n k, hsub hk, mem_iUnion.mpr ⟨n, mem_range_self k⟩⟩

/-- Under Malykhin's principle, Fréchet–Urysohn finite powers suffice for the
Fréchet–Urysohn property of the countable power of a Hausdorff group. -/
public theorem op1155 (h : Malykhin) :
    PearlTopologyProceedings1.PearlL10AllFinitePowersFrechetGroupOmegaPower := by
  intro G _ _ _ _ hp
  have := hp 1
  have : FrechetUrysohnSpace G :=
    (Homeomorph.funUnique (Fin 1) G).symm.isInducing.frechetUrysohnSpace
  have := countablyTight_power hp
  apply frechet_of_countable_subspaces
  intro C hc
  let S (i : ℕ) := (fun f : ℕ → G ↦ f i) '' C
  have : ∀ i, MetrizableSpace (S i) :=
    fun i ↦ h.metrizable_of_isSeparable (hc.image _).isSeparable
  let e : C → ∀ i, S i := fun f i ↦ ⟨f.val i, mem_image_of_mem _ f.property⟩
  have he : IsEmbedding e := (IsEmbedding.of_comp_iff
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal)).mp IsEmbedding.subtypeVal
  exact he.isInducing.frechetUrysohnSpace

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
