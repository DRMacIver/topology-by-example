/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Theorems.Separation

/-!
# TBE-OP-5241: comp normal, conn, LC, not LPC, not 2nd cnt, sep, not compact, WLC

We prove the row using `ReverseNatTail (Butterfly ⊕ BernsteinPlane.carrier)`, obtained by adjoining
a tail `ℕ` whose open sets are open subsets of the base `X` together with `X ∪ {k | k ≤ n}` and
`univ`. The base `X` is a completely normal, locally connected, separable open subspace that is
neither locally path connected (via `BernsteinPlane.carrier`) nor second countable (via
`Butterfly`). Every point lies in an open compact connected neighbourhood `X ∪ {k | k ≤ n}`, and
the tail renders the space connected, completely normal, noncompact, and weakly locally compact.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5241

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private inductive ReverseNatTail (X : Type*) : Type _
  | inl : X → ReverseNatTail X
  | inr : ℕ → ReverseNatTail X

namespace ReverseNatTail

variable {X : Type*}

private def upTo (n : ℕ) : Set (ReverseNatTail X) :=
  {p | match p with | .inl _ => True | .inr k => k ≤ n}

private theorem mem_upTo_inl (n : ℕ) (x : X) : inl x ∈ upTo n := trivial

private theorem mem_upTo_inr {n k : ℕ} : inr k ∈ upTo (X := X) n ↔ k ≤ n := Iff.rfl

private theorem inl_injective : Function.Injective (inl : X → ReverseNatTail X) := fun _ _ h ↦ by
  cases h; rfl

private instance [TopologicalSpace X] : TopologicalSpace (ReverseNatTail X) where
  IsOpen U :=
    IsOpen (inl ⁻¹' U) ∧
    (∀ n : ℕ, inr n ∈ U → upTo n ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Set.subset_univ _⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1, fun n hn ↦ Set.subset_inter (hU.2 n hn.1) (hV.2 n hn.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun n hn ↦ ?_⟩
    · rw [Set.preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hUS, hnU⟩ := Set.mem_sUnion.1 hn
      exact (hS U hUS).2 n hnU |>.trans (Set.subset_sUnion_of_mem hUS)

private theorem isOpen_upTo [TopologicalSpace X] (n : ℕ) : IsOpen (upTo (X := X) n) := by
  refine ⟨?_, fun m hm p hp ↦ ?_⟩
  · have : inl ⁻¹' upTo (X := X) n = Set.univ := by ext x; simp [upTo]
    rw [this]
    exact isOpen_univ
  · rcases p with x | k
    · exact mem_upTo_inl n x
    · exact mem_upTo_inr.2 (le_trans (mem_upTo_inr.1 hp) (mem_upTo_inr.1 hm))

private theorem isCompact_upTo [TopologicalSpace X] (n : ℕ) : IsCompact (upTo (X := X) n) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hcov (mem_upTo_inr.2 le_rfl))
  exact ⟨{i}, fun p hp ↦ Set.mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, (hUo i).2 n hi hp⟩⟩

private theorem isPreconnected_upTo [TopologicalSpace X] (n : ℕ) :
    IsPreconnected (upTo (X := X) n) := by
  refine isPreconnected_iff_subset_of_disjoint.2 fun U V hUo hVo hcov _ ↦ ?_
  rcases hcov (mem_upTo_inr.2 le_rfl) with hU | hV
  · exact Or.inl (hUo.2 n hU)
  · exact Or.inr (hVo.2 n hV)

private theorem isOpenEmbedding_inl [TopologicalSpace X] :
    Topology.IsOpenEmbedding (inl : X → ReverseNatTail X) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.2 fun _ hU ↦ hU.1)
    inl_injective fun U hUo ↦ ?_
  refine ⟨by simpa [inl_injective.preimage_image] using hUo, fun n hn ↦ ?_⟩
  rcases hn with ⟨_, _, h⟩
  cases h

private theorem weaklyLocallyCompactSpace [TopologicalSpace X] :
    WeaklyLocallyCompactSpace (ReverseNatTail X) := by
  refine ⟨fun p ↦ ?_⟩
  rcases p with x | n
  · exact ⟨upTo 0, isCompact_upTo 0, (isOpen_upTo 0).mem_nhds (mem_upTo_inl 0 x)⟩
  · exact ⟨upTo n, isCompact_upTo n, (isOpen_upTo n).mem_nhds (mem_upTo_inr.2 le_rfl)⟩

private theorem not_compactSpace [TopologicalSpace X] : ¬CompactSpace (ReverseNatTail X) := by
  intro h
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (upTo (X := X)) isOpen_upTo
    (fun p _ ↦ by
      rcases p with x | n
      · exact Set.mem_iUnion.2 ⟨0, mem_upTo_inl 0 x⟩
      · exact Set.mem_iUnion.2 ⟨n, mem_upTo_inr.2 le_rfl⟩)
  let N : ℕ := F.sup id + 1
  obtain ⟨m, hmF, hNm⟩ := Set.mem_iUnion₂.1 (hF (Set.mem_univ (inr N)))
  have hle : m ≤ F.sup id := Finset.le_sup (f := id) hmF
  have hNm' : N ≤ m := mem_upTo_inr.1 hNm
  omega

private theorem preconnectedSpace [TopologicalSpace X] : PreconnectedSpace (ReverseNatTail X) := by
  refine ⟨isPreconnected_iff_subset_of_disjoint.2 fun U V hUo hVo hcov hdisj ↦ ?_⟩
  have hdec : ∀ n : ℕ, upTo (X := X) n ⊆ U ∨ upTo (X := X) n ⊆ V := fun n ↦ by
    rcases hcov (Set.mem_univ (inr n)) with hU | hV
    · exact Or.inl (hUo.2 n hU)
    · exact Or.inr (hVo.2 n hV)
  rcases hdec 0 with hU0 | hV0
  · left
    intro p _
    rcases p with x | n
    · exact hU0 (mem_upTo_inl 0 x)
    · rcases hdec n with hUn | hVn
      · exact hUn (mem_upTo_inr.2 le_rfl)
      · exfalso
        have hmem : (inr 0 : ReverseNatTail X) ∈ Set.univ ∩ (U ∩ V) :=
          ⟨trivial, hU0 (mem_upTo_inr.2 le_rfl), hVn (mem_upTo_inr.2 (Nat.zero_le n))⟩
        rw [hdisj] at hmem
        exact hmem
  · right
    intro p _
    rcases p with x | n
    · exact hV0 (mem_upTo_inl 0 x)
    · rcases hdec n with hUn | hVn
      · exfalso
        have hmem : (inr 0 : ReverseNatTail X) ∈ Set.univ ∩ (U ∩ V) :=
          ⟨trivial, hUn (mem_upTo_inr.2 (Nat.zero_le n)), hV0 (mem_upTo_inr.2 le_rfl)⟩
        rw [hdisj] at hmem
        exact hmem
      · exact hVn (mem_upTo_inr.2 le_rfl)

private theorem locallyConnectedSpace [TopologicalSpace X] [LocallyConnectedSpace X] :
    LocallyConnectedSpace (ReverseNatTail X) := by
  refine ⟨fun p ↦ ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨U, ⟨hUo, hpU, _⟩, hUW⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hpU) hUW⟩⟩⟩
  rcases p with x | n
  · obtain ⟨U, hUW, hUo, hxU⟩ := mem_nhds_iff.1 hW
    obtain ⟨V, ⟨hVo, hxV, hVconn⟩, hVU⟩ :=
      (LocallyConnectedSpace.open_connected_basis x).mem_iff.1 (hUo.1.mem_nhds hxU)
    exact ⟨inl '' V, ⟨isOpenEmbedding_inl.isOpenMap V hVo, ⟨x, hxV, rfl⟩,
      hVconn.image _ isOpenEmbedding_inl.continuous.continuousOn⟩,
      (Set.image_mono hVU).trans ((Set.image_preimage_subset _ _).trans hUW)⟩
  · obtain ⟨U, hUW, hUo, hnU⟩ := mem_nhds_iff.1 hW
    exact ⟨upTo n, ⟨isOpen_upTo n, mem_upTo_inr.2 le_rfl,
      ⟨⟨inr n, mem_upTo_inr.2 le_rfl⟩, isPreconnected_upTo n⟩⟩,
      (hUo.2 n hnU).trans hUW⟩

private theorem separableSpace [TopologicalSpace X] [Nonempty X]
    [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.SeparableSpace (ReverseNatTail X) := by
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense X
  refine ⟨⟨inl '' D, hDcnt.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have hpreNe : (inl ⁻¹' U).Nonempty := by
    obtain ⟨p, hpU⟩ := hUne
    rcases p with x | n
    · exact ⟨x, hpU⟩
    · obtain ⟨x⟩ := (inferInstance : Nonempty X)
      exact ⟨x, hUo.2 n hpU trivial⟩
  obtain ⟨x, hxU, hxD⟩ := hDdense.inter_open_nonempty _ hUo.1 hpreNe
  exact ⟨inl x, hxU, ⟨x, hxD, rfl⟩⟩

private theorem inr_mem_closure_of_inl [TopologicalSpace X] {A : Set (ReverseNatTail X)}
    {x : X} (hx : inl x ∈ A) (n : ℕ) : inr n ∈ closure A := by
  rw [mem_closure_iff]
  intro U hUo hnU
  exact ⟨inl x, hUo.2 n hnU trivial, hx⟩

private theorem inr_mem_closure_of_inr [TopologicalSpace X] {A : Set (ReverseNatTail X)}
    {k n : ℕ} (hk : inr k ∈ A) (hkn : k ≤ n) : inr n ∈ closure A := by
  rw [mem_closure_iff]
  intro U hUo hnU
  exact ⟨inr k, hUo.2 n hnU hkn, hk⟩

private theorem completelyNormalSpace [TopologicalSpace X] [CompletelyNormalSpace X] :
    CompletelyNormalSpace (ReverseNatTail X) := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  by_cases hA : ∃ n : ℕ, inr n ∈ A
  · obtain ⟨n, hnA⟩ := hA
    have hBemp : B = ∅ := by
      ext p
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hpB
      rcases p with y | m
      · exact Set.disjoint_left.1 hBA hnA (inr_mem_closure_of_inl hpB n)
      · rcases le_total n m with hnm | hmn
        · exact Set.disjoint_left.1 hAB (inr_mem_closure_of_inr hnA hnm) hpB
        · exact Set.disjoint_left.1 hBA hnA (inr_mem_closure_of_inr hpB hmn)
    subst hBemp
    exact separatedNhds_iff_disjoint.1 ⟨Set.univ, ∅, isOpen_univ, isOpen_empty,
      Set.subset_univ _, Set.empty_subset _, disjoint_bot_right⟩
  · by_cases hB : ∃ m : ℕ, inr m ∈ B
    · obtain ⟨m, hmB⟩ := hB
      have hAemp : A = ∅ := by
        ext p
        simp only [Set.mem_empty_iff_false, iff_false]
        intro hpA
        rcases p with x | n
        · exact Set.disjoint_left.1 hAB (inr_mem_closure_of_inl hpA m) hmB
        · exact hA ⟨n, hpA⟩
      subst hAemp
      exact separatedNhds_iff_disjoint.1 ⟨∅, Set.univ, isOpen_empty, isOpen_univ,
        Set.empty_subset _, Set.subset_univ _, disjoint_bot_left⟩
    · push Not at hA hB
      have hAsub : A = inl '' (inl ⁻¹' A) := by
        ext p
        rcases p with x | n
        · simp [inl_injective.eq_iff]
        · simp [hA n]
      have hBsub : B = inl '' (inl ⁻¹' B) := by
        ext p
        rcases p with x | n
        · simp [inl_injective.eq_iff]
        · simp [hB n]
      have h1 : Disjoint (closure (inl ⁻¹' A)) (inl ⁻¹' B) :=
        Set.disjoint_left.2 fun x hx1 hx2 ↦
          Set.disjoint_left.1 hAB (isOpenEmbedding_inl.continuous.closure_preimage_subset A hx1)
            hx2
      have h2 : Disjoint (inl ⁻¹' A) (closure (inl ⁻¹' B)) :=
        Set.disjoint_left.2 fun x hx1 hx2 ↦
          Set.disjoint_left.1 hBA hx1
            (isOpenEmbedding_inl.continuous.closure_preimage_subset B hx2)
      obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
        separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal h1 h2)
      refine separatedNhds_iff_disjoint.1 ⟨inl '' U, inl '' V,
        isOpenEmbedding_inl.isOpenMap U hUo, isOpenEmbedding_inl.isOpenMap V hVo,
        hAsub ▸ Set.image_mono hAU, hBsub ▸ Set.image_mono hBV,
        Set.disjoint_image_of_injective inl_injective hUV⟩

private theorem locallyPathConnectedSpace_base [TopologicalSpace X]
    [LocallyPathConnectedSpace (ReverseNatTail X)] : LocallyPathConnectedSpace X := by
  refine ⟨fun x ↦ ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨V, ⟨hVnhd, _⟩, hVW⟩ ↦
    Filter.mem_of_superset hVnhd hVW⟩⟩⟩
  obtain ⟨U, hUW, hUo, hxU⟩ := mem_nhds_iff.1 hW
  obtain ⟨S, ⟨hSo, hSpc⟩, hSU⟩ :=
    (LocallyPathConnectedSpace.path_connected_basis (inl x)).mem_iff.1
      ((isOpenEmbedding_inl.isOpenMap U hUo).mem_nhds ⟨x, hxU, rfl⟩)
  have hxinS : inl x ∈ S := mem_of_mem_nhds hSo
  refine ⟨inl ⁻¹' S, ⟨isOpenEmbedding_inl.continuous.continuousAt hSo, ?_⟩,
    fun y hy ↦ ?_⟩
  · refine ⟨x, hxinS, fun y hy ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := hSpc.joinedIn _ hxinS _ hy
    have hγin : ∀ t : unitInterval, ∃ z : X, γ t = inl z := fun t ↦ by
      obtain ⟨z, _, hz⟩ := hSU (hγ t)
      exact ⟨z, hz.symm⟩
    choose f hf using hγin
    have hfcont : Continuous f := by
      rw [isOpenEmbedding_inl.isInducing.continuous_iff]
      have : inl ∘ f = γ := funext fun t ↦ (hf t).symm
      rw [this]
      exact γ.continuous
    refine ⟨{
      toFun := f
      continuous_toFun := hfcont
      source' := inl_injective ((hf 0).symm.trans γ.source)
      target' := inl_injective ((hf 1).symm.trans γ.target) }, fun t ↦ ?_⟩
    have : inl (f t) ∈ S := (hf t) ▸ hγ t
    exact this
  · obtain ⟨z, hzU, hzy⟩ := hSU hy
    exact hUW ((inl_injective hzy) ▸ hzU)

end ReverseNatTail

/-- TBE-OP-5241 holds: `ReverseNatTail (Butterfly ⊕ BernsteinPlane.carrier)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x113CompletelyNormalAndConnectedAndLocallyConnectedH004B13 := by
  have : Nonempty BernsteinPlane.carrier :=
    let ⟨p, hp⟩ := BernsteinPlane.isConnected_carrier.nonempty
    ⟨⟨p, hp⟩⟩
  have : LocallyConnectedSpace BernsteinPlane.carrier := BernsteinPlane.locallyConnectedSpace
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : CompletelyNormalSpace (Butterfly ⊕ BernsteinPlane.carrier) :=
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  have : LocallyConnectedSpace (Butterfly ⊕ BernsteinPlane.carrier) :=
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  have : TopologicalSpace.SeparableSpace (Butterfly ⊕ BernsteinPlane.carrier) :=
    TopologicalSpace.separableSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  have hnotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have : PreconnectedSpace BernsteinPlane.carrier :=
      isPreconnected_iff_preconnectedSpace.1 BernsteinPlane.isPreconnected_carrier
    have hpc : PathPreconnectedSpace BernsteinPlane.carrier :=
      pathPreconnectedSpace_of_locallyPathConnectedSpace
    have htot : TotallyPathDisconnectedSpace BernsteinPlane.carrier :=
      BernsteinPlane.totally_path_disconnected
    obtain ⟨p, hp, hp1⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      {q : ℝ × ℝ | q.1 < 0} (isOpen_lt continuous_fst continuous_const) ⟨(-1, 0), by norm_num⟩
    obtain ⟨q, hq, hq1⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      {q : ℝ × ℝ | 0 < q.1} (isOpen_lt continuous_const continuous_fst) ⟨(1, 0), by norm_num⟩
    have heq : (⟨p, hp1⟩ : BernsteinPlane.carrier) = ⟨q, hq1⟩ :=
      htot.eq_of_joined _ _ (hpc.joined _ _)
    have hpq : p.1 = q.1 := congrArg (fun x : BernsteinPlane.carrier ↦ x.val.1) heq
    have hp' : p.1 < 0 := hp
    have hq' : 0 < q.1 := hq
    linarith
  refine ⟨ReverseNatTail (Butterfly ⊕ BernsteinPlane.carrier), inferInstance,
    ReverseNatTail.not_compactSpace,
    ReverseNatTail.completelyNormalSpace,
    ReverseNatTail.preconnectedSpace,
    ReverseNatTail.locallyConnectedSpace,
    fun _ ↦ by
      have : LocallyPathConnectedSpace (Butterfly ⊕ BernsteinPlane.carrier) :=
        ReverseNatTail.locallyPathConnectedSpace_base
      exact hnotLPC (locallyPathConnectedSpace_sum_iff.1 this).2,
    fun _ ↦ by
      have : SecondCountableTopology (Butterfly ⊕ BernsteinPlane.carrier) :=
        ReverseNatTail.isOpenEmbedding_inl.isInducing.secondCountableTopology
      exact Butterfly.not_secondCountableTopology (secondCountableTopology_sum_iff.1 this).1,
    ReverseNatTail.separableSpace,
    ReverseNatTail.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5241
