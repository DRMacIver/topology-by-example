/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Spaces.UltrafilterAttachment
import TopologyByExample.Spaces.FreeUltrafilterTopology
import TopologyByExample.Theorems.CountableCoherentDirected
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.WeakConvergence
import TopologyByExample.Theorems.AntiSequential

/-!
# A hyperconnected space with discrete convergent sequences

Attach the free ultrafilter topology to the entire doubled ultrafilter space.
The base keeps its two compact sheets with noncompact intersection. Two
different constant extensions of the identity on the natural numbers control
sequences at the base.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterCoherence

open FrontierMined

open UltrafilterCap

private abbrev D := DoubleUltrafilter.Space
private abbrev X := UltrafilterCap (univ : Set D)

private theorem large {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    natPt ⁻¹' U ∈ hyperfilter ℕ :=
  (UltrafilterCap.isOpen_iff.mp ho).2 x hx (by cases x <;> trivial)

private instance : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem (inter_mem (large hu hx) (large hv hy))
    exact ⟨natPt n, trivial, hn, hn'⟩

private instance : TotallyDisconnectedSpace D where
  isTotallyDisconnected_univ := by
    intro s _ hs
    have hp := (hs.image WithOrigins.proj WithOrigins.continuous_proj.continuousOn).subsingleton
    intro a ha b hb
    have hfin : s.Finite := by
      refine (finite_range (fun i : Bool ↦ WithOrigins.mk (p := DoubleUltrafilter.point)
        (WithOrigins.proj a) i)).subset ?_
      intro z hz
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
      have he := hp (mem_image_of_mem _ ha) (mem_image_of_mem _ hz)
      exact ⟨i, by rw [he, WithOrigins.proj_mk]⟩
    exact (hs.isDiscrete_iff_subsingleton.mp hfin.isDiscrete) ha hb

private instance : BiconnectedSpace X := biconnectedSpace inferInstance
private instance : LocallyConnectedSpace X := locallyConnectedSpace_of_preirreducibleSpace

private theorem non_sober : ¬SoberSpace X := by
  intro _
  obtain ⟨x, hx⟩ := QuasiSober.sober (S := (univ : Set X))
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩ isClosed_univ
  change closure {x} = Set.univ at hx
  rw [closure_singleton] at hx
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.mp (hx.symm ▸ mem_univ y))

private theorem saturated (S : Set X) : IsSaturated S := by
  refine Subset.antisymm ?_ (subset_saturation S)
  intro x hx
  by_contra hn
  exact (hx {x}ᶜ ⟨isOpen_compl_singleton, fun y hy he ↦ hn ((mem_singleton_iff.mp he) ▸ hy)⟩)
    (mem_singleton _)

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  have he : IsEmbedding (basePt : D → X) := isClosedEmbedding_basePt.isEmbedding
  rw [he.isCompact_iff, Set.image_inter he.injective]
  exact h.isCompact_inter _ _ (hk.image he.continuous) (saturated _)
    (hl.image he.continuous) (saturated _)

private abbrev N := UltrafilterTopology (hyperfilter ℕ)

private def label (n : ℕ) : X → N :=
  Sum.elim id (fun _ ↦ n)

private theorem continuous_label (n : ℕ) : Continuous (label n) := by
  apply continuous_def.mpr
  intro U ho
  rcases UltrafilterTopology.isOpen_iff.mp ho with h | rfl
  · refine isOpen_of_large ?_ (UltrafilterTopology.mem_filter.mp h)
    exact ho.preimage (continuous_const (X := D) (y := (show N from n)))
  simp

private theorem labels {u : ℕ → X} {x : X} (hu : Tendsto u atTop (𝓝 x)) (n : ℕ) :
    ∀ᶠ k in atTop, label n (u k) = label n x := by
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  have := UltrafilterTopology.t1Space_hyperfilter
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := N)
  exact SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    (((continuous_label n).tendsto x).comp hu)

private instance : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x hu := by
    have he := (labels hu 0).and (labels hu 1)
    cases x with
    | inl n =>
      filter_upwards [he] with k hk
      cases hu' : u k with
      | inl m =>
        rw [hu'] at hk
        exact congrArg (natPt : ℕ → X) (show m = n from hk.1)
      | inr d =>
        rw [hu'] at hk
        exact (Nat.zero_ne_one ((show 0 = n from hk.1).trans (show 1 = n from hk.2).symm)).elim
    | inr d =>
      let v := Sum.elim (fun _ : ℕ ↦ d) id ∘ u
      have hev : u =ᶠ[atTop] (basePt : D → X) ∘ v := by
        filter_upwards [he] with k hk
        change u k = basePt (Sum.elim (fun _ : ℕ ↦ d) id (u k))
        cases hu' : u k with
        | inl m =>
          rw [hu'] at hk
          exact (Nat.zero_ne_one ((show m = 0 from hk.1).symm.trans (show m = 1 from hk.2))).elim
        | inr z => rfl
      have := DoubleUltrafilter.sequentiallyDiscreteSpace
      have hv : Tendsto v atTop (𝓝 d) :=
        (isClosedEmbedding_basePt (K := univ)).isEmbedding.tendsto_nhds_iff.mpr (hu.congr' hev)
      filter_upwards [hev, SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hv] with k hk hh
      exact hk.trans (congrArg (basePt : D → X) hh)

private instance : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem no_seq : ¬HasNontrivialConvergentSequence X := by
  rintro ⟨f, x, hi, ht⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht)
  exact (Nat.ne_of_lt (Nat.lt_succ_self n)) (hi ((hn n le_rfl).trans (hn _ (Nat.le_succ n)).symm))

private theorem countable_coherent (Y : Type) [TopologicalSpace Y] [Countable Y]
    [UniqueSequentialLimitsSpace Y] : CoherentSpace Y where
  isCompact_inter K L hk _ hl _ := by
    refine (Set.to_countable _).isLindelof.isCompact (IsCountablyCompact.of_seq_clusterPt ?_)
    intro s hs
    obtain ⟨φ, hf, h⟩ := CountableCoherentCore.exists_subsequence_converging_at_cluster_points s
    have he : ∀ᶠ n in atTop, (s ∘ φ) n ∈ K ∩ L := hf.eventually hs
    obtain ⟨a, ha, hat⟩ := hk.exists_mapClusterPt_of_frequently
      (he.mono fun _ h ↦ h.1).frequently
    obtain ⟨b, hb, hbt⟩ := hl.exists_mapClusterPt_of_frequently
      (he.mono fun _ h ↦ h.2).frequently
    obtain rfl := UniqueSequentialLimitsSpace.eq_of_tendsto (h _ hat) (h _ hbt)
    exact ⟨a, ⟨ha, hb⟩, hat.of_comp hf⟩

private theorem small (A : Set X) (hc : IsClosed A) (hs : natPt ⁻¹' A ∉ hyperfilter ℕ) :
    IsMeagre A := by
  suffices IsNowhereDense A from this.isMeagre
  rw [IsNowhereDense, hc.closure_eq]
  exact eq_empty_of_forall_notMem fun _ hx ↦ hs
    (mem_of_superset (large isOpen_interior hx) (preimage_mono interior_subset))

private theorem meagre : IsMeagre (Set.univ : Set X) := by
  have hb : IsMeagre (range (basePt : D → X)) := by
    apply small _ isClosedEmbedding_basePt.isClosed_range
    intro h
    obtain ⟨_, _, he⟩ := Ultrafilter.nonempty_of_mem h
    exact Sum.inr_ne_inl he
  have hn (n : ℕ) : IsMeagre ({natPt n} : Set X) := by
    apply small _ isClosed_singleton
    intro h
    have hc : {n}ᶜ ∈ hyperfilter ℕ :=
      hyperfilter_le_cofinite (finite_singleton n).compl_mem_cofinite
    obtain ⟨m, hm, he⟩ := Ultrafilter.nonempty_of_mem (inter_mem hc h)
    exact hm (Sum.inl.inj (mem_singleton_iff.mp he))
  refine (hb.union (isMeagre_iUnion hn)).mono ?_
  rintro (n | d) _
  · exact Or.inr (mem_iUnion.mpr ⟨n, rfl⟩)
  exact Or.inl (mem_range_self _)

private theorem weight : WeightAtMostContinuum X := by
  have := StoneCechNaturals.separableSpace
  obtain ⟨B, hb, hc⟩ :=
    (CompactHausdorff.separable_regular_weightAtMostContinuum (X := Ultrafilter ℕ)).out
  let A := B ∪ {∅}
  let H := {s : Set ℕ | s ∈ hyperfilter ℕ}
  let basic (p : H × Bool × A) : Set X :=
    natPt '' p.1.val ∪ basePt '' (WithOrigins.chart p.2.1 '' p.2.2.val : Set D)
  refine ⟨range basic, ?_, ?_⟩
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨⟨⟨s, hs⟩, i, ⟨b, h⟩⟩, rfl⟩
      apply isOpen_of_large
      · have hbo : IsOpen b := by
          rcases h with h | he
          · exact hb.isOpen h
          rw [show b = ∅ from he]
          exact isOpen_empty
        have hz : (basePt : D → X) ⁻¹' (natPt '' s) = ∅ := by
          apply eq_empty_of_forall_notMem
          rintro d ⟨n, _, he⟩
          exact Sum.inl_ne_inr he
        simp only [basic, preimage_union, hz, empty_union,
          preimage_image_eq _ (show Function.Injective (basePt : D → X) from Sum.inr_injective)]
        exact (WithOrigins.isOpenEmbedding_chart i).isOpenMap b hbo
      exact mem_of_superset hs fun n hn ↦ Or.inl (mem_image_of_mem _ hn)
    intro x U hx hu
    let s : H := ⟨natPt ⁻¹' U, large hu hx⟩
    have sub : (natPt : ℕ → X) '' s.val ⊆ U := image_preimage_subset _ _
    cases x with
    | inl n =>
      refine ⟨_, mem_range_self (f := basic) (s, false, ⟨∅, Or.inr rfl⟩),
        Or.inl (mem_image_of_mem _ hx), ?_⟩
      simpa [basic] using sub
    | inr d =>
      obtain ⟨v, i, rfl⟩ := WithOrigins.exists_mk d
      obtain ⟨b, h, hv, hbu⟩ := hb.exists_subset_of_mem_open
        (show v ∈ WithOrigins.chart i ⁻¹' ((basePt : D → X) ⁻¹' U) from hx)
        ((UltrafilterCap.isOpen_iff.mp hu).1.preimage (WithOrigins.continuous_chart i))
      exact ⟨_, mem_range_self (f := basic) (s, i, ⟨b, Or.inl h⟩),
        Or.inr (mem_image_of_mem _ (mem_image_of_mem _ hv)),
        union_subset sub (image_subset_iff.mpr (image_subset_iff.mpr hbu))⟩
  have hA : #A ≤ 𝔠 := by
    refine (mk_union_le _ _).trans ?_
    rw [mk_singleton]
    exact (add_le_add hc (one_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_add_self
  have hH : #H ≤ 𝔠 := by
    apply (mk_set_le H).trans
    simp [mk_set, two_power_aleph0]
  have hB : #Bool ≤ 𝔠 := (show #Bool ≤ ℵ₀ from mk_le_aleph0).trans aleph0_le_continuum
  refine (show #(range basic) ≤ #(H × Bool × A) from mk_range_le).trans ?_
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' hH ((mul_le_mul' hB hA).trans_eq continuum_mul_self)).trans_eq
    continuum_mul_self

public section

/-- TBE-OP-7193. Sequentially discrete, not coherent, not second category. -/
theorem op7193 : Curated100Frontier7193 :=
  ⟨X, inferInstance, inferInstance, incoherent, not_not_intro meagre⟩

/-- TBE-OP-7896. Not coherent, not has a nontrivial convergent sequence, not second category. -/
theorem op7896 : Curated100Frontier7896 :=
  ⟨X, inferInstance, incoherent, no_seq, not_not_intro meagre⟩

/-- TBE-OP-8262. Biconnected, sequentially discrete, not coherent. -/
theorem op8262 : Curated100Frontier8262 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8491. Connected, sequentially discrete, not coherent. -/
theorem op8491 : Curated100Frontier8491 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8633. Hyperconnected, sequentially discrete, not coherent. -/
theorem op8633 : Curated100Frontier8633 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8956. Locally connected, sequentially discrete, not coherent. -/
theorem op8956 : Curated100Frontier8956 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8957. Sequentially discrete, strongly connected, not coherent. -/
theorem op8957 : Curated100Frontier8957 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9109. Sequentially discrete, weight at most $\mathfrak{c}$, not coherent. -/
theorem op9109 : Curated100Frontier9109 :=
  ⟨X, inferInstance, inferInstance, weight, incoherent⟩

/-- TBE-OP-9441. Locally connected, unique sequential limits, not coherent. -/
theorem op9441 : Curated100Frontier9441 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9928. Biconnected, unique sequential limits, not coherent. -/
theorem op9928 : Curated100Frontier9928 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10373. Weight at most $\mathfrak{c}$, not coherent, not has a nontrivial convergent
  sequence. -/
theorem op10373 : Curated100Frontier10373 :=
  ⟨X, inferInstance, weight, incoherent, no_seq⟩

/-- TBE-OP-10409. Hyperconnected, unique sequential limits, not coherent. -/
theorem op10409 : Curated100Frontier10409 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10457. Unique sequential limits, weight at most $\mathfrak{c}$, not coherent. -/
theorem op10457 : Curated100Frontier10457 :=
  ⟨X, inferInstance, inferInstance, weight, incoherent⟩

/-- TBE-OP-11097. Biconnected, not coherent, not sober. -/
theorem op11097 : Curated100Frontier11097 :=
  ⟨X, inferInstance, inferInstance, incoherent, non_sober⟩

/-- TBE-OP-8966. Unique sequential limits imply coherence on a countable space. -/
theorem op8966 : ¬Curated100Frontier8966 := by
  rintro ⟨Y, _, hY, hL, h⟩
  exact h (countable_coherent Y)

end

end TopologyByExample.OpenProblems.Solutions.UltrafilterCoherence
