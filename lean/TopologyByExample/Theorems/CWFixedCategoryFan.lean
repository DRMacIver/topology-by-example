/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFanAlpha
public import TopologyByExample.Theorems.StrongFanProducts
import TopologyByExample.Theorems.AlexandrovSequences
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness from a Fréchet–Urysohn product

If a product is Fréchet–Urysohn and one factor is not Alexandrov, the
other has countable strong fan tightness. A sequence in the first factor
that converges outside the union of a family of closed sets containing
its terms forces finite selections in the second. This characterizes
Fréchet–Urysohn products with a nonempty first-countable factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanTightness

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Each term of a sequence converging outside a union of closed sets
can be separated from the limit by a neighbourhood of that limit. -/
private theorem exists_heights [FrechetUrysohnSpace Y] (h : ¬ AlexandrovDiscrete Y) :
    ∃ (y : Y) (v : ℕ → Y), Tendsto v atTop (𝓝 y) ∧ ∀ i, y ∉ closure ({v i} : Set Y) := by
  rw [alexandrovDiscrete_iff_isClosed] at h
  obtain ⟨S, hS⟩ := not_forall.mp h
  obtain ⟨hc, hn⟩ := not_imp.mp hS
  obtain ⟨y, hy, hy'⟩ := not_subset.mp (mt closure_subset_iff_isClosed.mp hn)
  obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hy
  refine ⟨y, v, ht, fun i hiy ↦ ?_⟩
  obtain ⟨s, hs, his⟩ := mem_sUnion.mp (hv i)
  exact hy' (mem_sUnion.mpr ⟨s, hs, closure_minimal (singleton_subset_iff.mpr his) (hc s hs) hiy⟩)

/-- A Fréchet–Urysohn product with a non-Alexandrov right factor
forces countable fan tightness on its left factor. -/
theorem of_frechet_prod [FrechetUrysohnSpace (X × Y)] (h : ¬ AlexandrovDiscrete Y) :
    FanTightness .fin X := by
  constructor
  intro x S hS
  have : FrechetUrysohnSpace Y := (isEmbedding_prodMkRight x).isInducing.frechetUrysohnSpace
  obtain ⟨y, v, hv, he⟩ := exists_heights h
  let A := {p : X × Y | ∃ i, p.1 ∈ S i ∧ p.2 = v i}
  have ha : (x, y) ∈ closure A := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨U, hu, V, hy, hsub⟩ := mem_nhds_prod_iff.mp hw
    obtain ⟨i, hi⟩ := (hv.eventually hy).exists
    obtain ⟨a, hau, hai⟩ := mem_closure_iff_nhds.mp (hS i) U hu
    exact ⟨(a, v i), hsub ⟨hau, hi⟩, i, hai, rfl⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ha
  choose k hk heq using (show ∀ n, ∃ i, (u n).1 ∈ S i ∧ (u n).2 = v i from hu)
  let B (i : ℕ) := (Prod.fst ∘ u) '' {n | k n = i}
  refine ⟨B, fun i ↦ image_subset_iff.mpr (fun n hn ↦ ?_), fun i ↦ ?_, ?_⟩
  · exact (show k n = i from hn) ▸ hk n
  · have hf : {n | k n = i}.Finite := by
      rw [← compl_compl {n | k n = i}, ← mem_cofinite, Nat.cofinite_eq_atTop]
      filter_upwards [ht.snd_nhds.eventually (isClosed_closure.isOpen_compl.mem_nhds (he i))]
        with n hn hni
      exact hn (subset_closure ((heq n).trans (congrArg v hni)))
    exact hf.image _
  · refine mem_closure_of_tendsto ht.fst_nhds (Eventually.of_forall fun n ↦ ?_)
    exact mem_iUnion.mpr ⟨k n, n, rfl, rfl⟩

/-- When the other factor is non-Alexandrov, the selections can
in fact be made one point at a time. -/
theorem strong_of_frechet_prod [FrechetUrysohnSpace (X × Y)] (h : ¬ AlexandrovDiscrete Y) :
    FanTightness .one X := by
  have : Nonempty Y := not_isEmpty_iff.mp fun _ ↦ h inferInstance
  have : FrechetUrysohnSpace X :=
    (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.frechetUrysohnSpace
  exact of_frechet_alphaFour (alphaFour (of_frechet_prod h))

/-- A non-Alexandrov left factor forces strong fan tightness on the right. -/
theorem strong_of_frechet_prod_left [FrechetUrysohnSpace (X × Y)] (h : ¬ AlexandrovDiscrete X) :
    FanTightness .one Y := by
  have := (Homeomorph.prodComm Y X).isInducing.frechetUrysohnSpace
  exact strong_of_frechet_prod h

/-- For decreasing sets, strong fan tightness in a Fréchet–Urysohn space
gives the strong Fréchet diagonal selection property. -/
theorem diagonal_of_antitone [FrechetUrysohnSpace X] (h : FanTightness .one X)
    {x : X} {S : ℕ → Set X} (hs : Antitone S) (hx : ∀ n, x ∈ closure (S n)) :
    ∃ u : ℕ → X, Tendsto u atTop (𝓝 x) ∧ ∀ n, u n ∈ S n := by
  obtain ⟨k, u, hk, hu, hmem⟩ := h.exists_tendsto hx
  choose j hj hj' using fun n ↦
    ((eventually_ge_atTop n).and (hk.eventually_ge_atTop n)).exists
  exact ⟨u ∘ j, hu.comp (tendsto_atTop_mono hj tendsto_id),
    fun n ↦ hs (hj' n) (hmem (j n))⟩

/-- A Fréchet–Urysohn product with a non-Alexandrov factor forces strong
Fréchet diagonal selection in the other factor. -/
theorem diagonal_of_frechet_prod [FrechetUrysohnSpace (X × Y)] (h : ¬ AlexandrovDiscrete Y)
    {x : X} {S : ℕ → Set X} (hs : Antitone S) (hx : ∀ n, x ∈ closure (S n)) :
    ∃ u : ℕ → X, Tendsto u atTop (𝓝 x) ∧ ∀ n, u n ∈ S n := by
  have : Nonempty Y := not_isEmpty_iff.mp fun _ ↦ h inferInstance
  have : FrechetUrysohnSpace X :=
    (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.frechetUrysohnSpace
  exact (strong_of_frechet_prod h).diagonal_of_antitone hs hx

/-- A first-countable right factor tests strong fan tightness exactly
when it is not Alexandrov. -/
theorem frechet_prod_iff_of_firstCountable [FirstCountableTopology Y] [Nonempty Y] :
    FrechetUrysohnSpace (X × Y) ↔
      FrechetUrysohnSpace X ∧ (AlexandrovDiscrete Y ∨ FanTightness .one X) := by
  constructor
  · intro h
    exact ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing.frechetUrysohnSpace,
      or_iff_not_imp_left.mpr strong_of_frechet_prod⟩
  · rintro ⟨h, hY | hX⟩
    · exact frechet_prod_alexandrov_right
    · exact frechetUrysohnSpace_prod_left hX

end TopologyByExample.FanTightness
