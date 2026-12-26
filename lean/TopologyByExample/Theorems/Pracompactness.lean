/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.DenseSets
import Mathlib.Tactic.TypeStar

/-!
# Countable pracompactness and selections from sequences of open sets

One may require a dense set of points on which sequences cluster,
or make point selections one sequence of open sets at a time.
A separate condition tests convergence of the open sets themselves
by intersections with neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Some dense set has the property that each sequence in it clusters in the space. -/
def CountablyPracompactSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ D : Set X, Dense D ∧ ∀ u : ℕ → X, (∀ n, u n ∈ D) → ∃ x, MapClusterPt x atTop u

/-- For each sequence of nonempty open sets there are point selections with a cluster point. -/
def SelectivelyPseudocompactSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    ∃ u : ℕ → X, (∀ n, u n ∈ U n) ∧ ∃ x, MapClusterPt x atTop u

/-- Some subsequence of each sequence of nonempty open sets meets every
neighbourhood of one point in all but finitely many terms. -/
def SequentiallyPseudocompactSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    ∃ (x : X) (φ : ℕ → ℕ), StrictMono φ ∧
      ∀ V ∈ 𝓝 x, ∀ᶠ n in atTop, (V ∩ U (φ n)).Nonempty

/-- Point selections can be made with a convergent subsequence. -/
def SelectivelySequentiallyPseudocompactSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    ∃ u : ℕ → X, (∀ n, u n ∈ U n) ∧
      ∃ (x : X) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CountablyPracompactSpace

/-- A countably compact space can take itself as its dense subset. -/
theorem of_countablyCompact [CountablyCompactSpace X] : CountablyPracompactSpace X := by
  refine ⟨univ, dense_univ, fun u hu ↦ ?_⟩
  have hc := isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace X)
  obtain ⟨x, -, hx⟩ := hc.seq_clusterPt u (Eventually.of_forall hu)
  exact ⟨x, hx⟩

/-- Choose a point of the dense set in each given open set. -/
theorem selectivelyPseudocompact (h : CountablyPracompactSpace X) :
    SelectivelyPseudocompactSpace X := by
  obtain ⟨D, hd, hc⟩ := h
  intro U ho hn
  choose u hu hm using fun n ↦ hd.inter_open_nonempty _ (ho n) (hn n)
  exact ⟨u, hu, hc u hm⟩

/-- Continuous maps with dense range preserve countable pracompactness. -/
theorem dense_image (h : CountablyPracompactSpace X) {f : X → Y}
    (hf : Continuous f) (hd : DenseRange f) : CountablyPracompactSpace Y := by
  obtain ⟨D, hh, hc⟩ := h
  refine ⟨f '' D, hd.dense_of_mapsTo hf hh (mapsTo_image _ _), fun u hu ↦ ?_⟩
  choose v hv he using hu
  obtain ⟨x, hx⟩ := hc v hv
  refine ⟨f x, ?_⟩
  rw [show u = f ∘ v from (funext he).symm]
  exact hx.continuousAt_comp hf.continuousAt

/-- Homeomorphism invariance. -/
theorem invariant (e : X ≃ₜ Y) : CountablyPracompactSpace X ↔ CountablyPracompactSpace Y :=
  ⟨fun h ↦ h.dense_image e.continuous e.surjective.denseRange,
    fun h ↦ h.dense_image e.symm.continuous e.symm.surjective.denseRange⟩

end CountablyPracompactSpace

namespace SelectivelyPseudocompactSpace

/-- A cluster point of selected points works for the open sets too. -/
theorem feeblyCompact (h : SelectivelyPseudocompactSpace X) : FeeblyCompactSpace X := by
  intro U ho hn
  obtain ⟨u, hu, x, hx⟩ := h U ho hn
  exact ⟨x, fun V hv ↦ (mapClusterPt_iff_frequently.mp hx V hv).mono
    fun n hm ↦ ⟨_, hm, hu n⟩⟩

/-- Isolated points form a dense set on which all sequences cluster. -/
theorem countablyPracompact (h : SelectivelyPseudocompactSpace X)
    (hd : DenseIsolatedPoints X) : CountablyPracompactSpace X := by
  refine ⟨_, hd, fun u hu ↦ ?_⟩
  obtain ⟨v, hv, x, hx⟩ := h (fun n ↦ {u n}) hu (fun _ ↦ singleton_nonempty _)
  have he : v = u := funext fun n ↦ hv n
  exact ⟨x, he ▸ hx⟩

/-- Select in the preimages, then map the chosen points. -/
theorem dense_image (h : SelectivelyPseudocompactSpace X) {f : X → Y}
    (hf : Continuous f) (hd : DenseRange f) : SelectivelyPseudocompactSpace Y := by
  intro U ho hn
  obtain ⟨u, hu, x, hx⟩ := h (fun n ↦ f ⁻¹' U n) (fun n ↦ (ho n).preimage hf)
    (fun n ↦ hd.exists_mem_open (ho n) (hn n))
  exact ⟨f ∘ u, hu, f x, hx.continuousAt_comp hf.continuousAt⟩

/-- Homeomorphism invariance. -/
theorem invariant (e : X ≃ₜ Y) : SelectivelyPseudocompactSpace X ↔
    SelectivelyPseudocompactSpace Y :=
  ⟨fun h ↦ h.dense_image e.continuous e.surjective.denseRange,
    fun h ↦ h.dense_image e.symm.continuous e.symm.surjective.denseRange⟩

end SelectivelyPseudocompactSpace

namespace SequentiallyPseudocompactSpace

/-- Eventual hits along a subsequence give infinitely many hits. -/
theorem feeblyCompact (h : SequentiallyPseudocompactSpace X) : FeeblyCompactSpace X := by
  intro U ho hn
  obtain ⟨x, φ, hφ, hx⟩ := h U ho hn
  exact ⟨x, fun V hv ↦ hφ.tendsto_atTop.frequently (hx V hv).frequently⟩

/-- Continuous maps with dense range preserve sequential pseudocompactness. -/
theorem dense_image (h : SequentiallyPseudocompactSpace X) {f : X → Y}
    (hf : Continuous f) (hd : DenseRange f) : SequentiallyPseudocompactSpace Y := by
  intro U ho hn
  obtain ⟨x, φ, hφ, hx⟩ := h (fun n ↦ f ⁻¹' U n) (fun n ↦ (ho n).preimage hf)
    (fun n ↦ hd.exists_mem_open (ho n) (hn n))
  refine ⟨f x, φ, hφ, fun V hv ↦ ?_⟩
  exact (hx _ (hf.continuousAt.preimage_mem_nhds hv)).mono fun _ ⟨y, hy, hm⟩ ↦ ⟨f y, hy, hm⟩

/-- Homeomorphism invariance. -/
theorem invariant (e : X ≃ₜ Y) : SequentiallyPseudocompactSpace X ↔
    SequentiallyPseudocompactSpace Y :=
  ⟨fun h ↦ h.dense_image e.continuous e.surjective.denseRange,
    fun h ↦ h.dense_image e.symm.continuous e.symm.surjective.denseRange⟩

end SequentiallyPseudocompactSpace

namespace SelectivelySequentiallyPseudocompactSpace

/-- A convergent subsequence gives a cluster point of the selected sequence. -/
theorem selectivelyPseudocompact (h : SelectivelySequentiallyPseudocompactSpace X) :
    SelectivelyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨u, hu, x, φ, hφ, ht⟩ := h U ho hn
  exact ⟨u, hu, x, .of_comp hφ.tendsto_atTop ht.mapClusterPt⟩

/-- The subsequence of open sets indexed by a convergent selection eventually meets
each neighbourhood of its limit. -/
theorem sequentiallyPseudocompact (h : SelectivelySequentiallyPseudocompactSpace X) :
    SequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨u, hu, x, φ, hφ, ht⟩ := h U ho hn
  refine ⟨x, φ, hφ, fun V hv ↦ ?_⟩
  exact (ht.eventually hv).mono fun n hm ↦ ⟨_, hm, hu _⟩

/-- In a sequentially compact space every choice works. -/
theorem of_seqCompact [SeqCompactSpace X] : SelectivelySequentiallyPseudocompactSpace X := by
  intro U _ hn
  choose u hu using hn
  exact ⟨u, hu, SeqCompactSpace.tendsto_subseq u⟩

omit [TopologicalSpace X] in
/-- Completing a choice on an infinite subsequence. -/
theorem extend_choice {U : ℕ → Set X} (hn : ∀ n, (U n).Nonempty)
    {φ : ℕ → ℕ} (hφ : StrictMono φ) {v : ℕ → X} (hv : ∀ n, v n ∈ U (φ n)) :
    ∃ u : ℕ → X, (∀ n, u n ∈ U n) ∧ u ∘ φ = v := by
  choose w hw using hn
  refine ⟨Function.extend φ v w, fun n ↦ ?_, funext (hφ.injective.extend_apply _ _)⟩
  by_cases he : ∃ m, φ m = n
  · obtain ⟨m, rfl⟩ := he
    rw [hφ.injective.extend_apply]
    exact hv m
  rw [Function.extend_apply' _ _ _ he]
  exact hw n

/-- First countability turns feeble clustering into convergent point selections. -/
theorem of_feeblyCompact [FirstCountableTopology X] (h : FeeblyCompactSpace X) :
    SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨x, hx⟩ := h U ho hn
  obtain ⟨B, hb, hbase⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  choose g hgt hg using fun i ↦ frequently_atTop'.mp
    (hx (B i) ((hb i).2.mem_nhds (hb i).1))
  let φ (n : ℕ) : ℕ := Nat.rec (g 0 0) (fun i k ↦ g (i + 1) k) n
  have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun i ↦ hgt (i + 1) (φ i)
  have he (n : ℕ) : (B n ∩ U (φ n)).Nonempty := by
    cases n with
    | zero => exact hg 0 0
    | succ n => exact hg _ (φ n)
  choose v hv hm using he
  obtain ⟨u, hu, hcomp⟩ := extend_choice hn hφ hm
  refine ⟨u, hu, x, φ, hφ, ?_⟩
  rw [hcomp]
  exact hbase.toHasBasis.tendsto_right_iff.mpr fun n _ ↦
    (eventually_ge_atTop n).mono fun m hmn ↦ hbase.antitone hmn (hv m)

/-- Continuous maps with dense range preserve selective sequential pseudocompactness. -/
theorem dense_image (h : SelectivelySequentiallyPseudocompactSpace X) {f : X → Y}
    (hf : Continuous f) (hd : DenseRange f) : SelectivelySequentiallyPseudocompactSpace Y := by
  intro U ho hn
  obtain ⟨u, hu, x, φ, hφ, ht⟩ := h (fun n ↦ f ⁻¹' U n) (fun n ↦ (ho n).preimage hf)
    (fun n ↦ hd.exists_mem_open (ho n) (hn n))
  exact ⟨f ∘ u, hu, f x, φ, hφ, (hf.tendsto x).comp ht⟩

/-- Homeomorphism invariance. -/
theorem invariant (e : X ≃ₜ Y) : SelectivelySequentiallyPseudocompactSpace X ↔
    SelectivelySequentiallyPseudocompactSpace Y :=
  ⟨fun h ↦ h.dense_image e.continuous e.surjective.denseRange,
    fun h ↦ h.dense_image e.symm.continuous e.symm.surjective.denseRange⟩

end SelectivelySequentiallyPseudocompactSpace

end TopologyByExample
