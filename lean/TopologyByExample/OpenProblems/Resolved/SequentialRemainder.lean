/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.DeLaVega.GdeltaDensity
import TopologyByExample.Theorems.LayeredPairingExistence
import TopologyByExample.Theorems.LeafBundle016
import TopologyByExample.Axioms.ProperForcingAxiom

/-!
# Compactifications of `ℕ` with a sequential remainder under CH

Under the continuum hypothesis a Hausdorff compactification of `ℕ` is sequential if its remainder is
compact and sequential. By a lemma of I. Juhász and the theorem of Čech and Pospíšil a nonempty
compact Hausdorff sequential space has a `G_δ`-point if CH holds. For an infinite set `A` of
natural numbers this is applied to the part of the closure of `A` in the remainder. A `G_δ`-point
of this part is a `G_δ`-point of the closure of `A`, and so it is the limit of a sequence in `A`.

The question is due to A. V. Arhangel'skii. This is one direction only; A. Dow (2017)
showed that the statement can consistently fail, which is not formalised here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SequentialRemainder

variable {X : Type} [TopologicalSpace X]

private theorem countablyTight [SequentialSpace X] : CountablyTightSpace X where
  out A x hx := by
    let B : Set X := ⋃ (C : Set X) (_ : C ⊆ A ∧ C.Countable), closure C
    have hB : IsSeqClosed B := by
      intro u y hu hy
      have h (n : ℕ) : ∃ C : Set X, C ⊆ A ∧ C.Countable ∧ u n ∈ closure C := by
        obtain ⟨C, ⟨hCA, hC⟩, huC⟩ := mem_iUnion₂.mp (hu n)
        exact ⟨C, hCA, hC, huC⟩
      choose C hCA hC huC using h
      refine mem_iUnion₂.mpr ⟨⋃ n, C n, ⟨iUnion_subset hCA, countable_iUnion hC⟩, ?_⟩
      exact isClosed_closure.mem_of_tendsto hy
        (Eventually.of_forall fun n ↦ closure_mono (subset_iUnion C n) (huC n))
    have hAB : A ⊆ B := fun a ha ↦ mem_iUnion₂.mpr
      ⟨{a}, ⟨singleton_subset_iff.mpr ha, countable_singleton a⟩, subset_closure rfl⟩
    obtain ⟨C, ⟨hCA, hC⟩, hxC⟩ := mem_iUnion₂.mp (closure_minimal hAB hB.isClosed hx)
    exact ⟨C, hCA, hC, hxC⟩

private theorem mk_closure_le [T2Space X] [SequentialSpace X] {S : Set X} (hS : S.Countable) :
    #(closure S) ≤ 𝔠 := by
  classical
  let T (_ : Unit) (u : ℕ → X) : X := if h : ∃ x, Tendsto u atTop (𝓝 x) then h.choose else u 0
  obtain ⟨B, hSB, hB, hT⟩ := exists_closed_under_operations T
    (by rw [mk_unit]; exact one_le_aleph0.trans aleph0_le_continuum)
    ((mk_le_aleph0_iff.mpr hS.to_subtype).trans aleph0_le_continuum)
  have hc : IsSeqClosed B := by
    intro u x hu hx
    have h1 : ∃ x, Tendsto u atTop (𝓝 x) := ⟨x, hx⟩
    have h2 : T () u = h1.choose := dite_eq_left h1
    have h3 := hT () u hu
    rwa [h2, tendsto_nhds_unique h1.choose_spec hx] at h3
  exact (mk_le_mk_of_subset (closure_minimal hSB hc.isClosed)).trans hB

/-- Under CH a nonempty compact Hausdorff sequential space has a `G_δ`-point. -/
private theorem exists_point (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) [CompactSpace X] [T2Space X]
    [SequentialSpace X] [Nonempty X] : ∃ x : X, IsGδ {x} := by
  have := countablyTight (X := X)
  obtain ⟨H, hHc, hHδ, hHn, S, hS, hHS⟩ :=
    Solutions.TbeOp0080.exists_isClosed_isGδ_subset_closure_countable (X := X)
  have := hHn.to_subtype
  have := isCompact_iff_compactSpace.mp hHc.isCompact
  have hz : ∃ z : H, (𝓝 z).IsCountablyGenerated := by
    by_contra! h
    refine (cantor (ℵ₁ : Cardinal.{0})).not_ge ?_
    refine (CardinalFunctions.two_power_le_cardinal_of_le_localCharacter (X := H)
      aleph0_lt_aleph_one.le fun z ↦ ?_).trans
        (((mk_le_mk_of_subset hHS).trans (mk_closure_le hS)).trans hCH.le)
    refine aleph_one_le_iff.mpr (lt_of_not_ge fun hy ↦ h z ?_)
    exact (CompactHausdorff.localCharacter_le_aleph0_iff_isCountablyGenerated z).mp hy
  obtain ⟨z, hz⟩ := hz
  obtain ⟨U, hU, hUb⟩ := (nhds_basis_opens z).exists_antitone_subbasis
  choose O hO hOU using fun n ↦ isOpen_induced_iff.mp (hU n).2
  refine ⟨z.val, ?_⟩
  have h1 : {z.val} = H ∩ ⋂ n, O n := by
    refine Subset.antisymm ?_ fun x hx ↦ ?_
    · rintro _ rfl
      refine ⟨z.property, mem_iInter.mpr fun n ↦ ?_⟩
      have := (hU n).1
      rwa [← hOU n] at this
    · by_contra hxz
      have h2 : ({⟨x, hx.1⟩}ᶜ : Set H) ∈ 𝓝 z :=
        isOpen_compl_singleton.mem_nhds fun h ↦ hxz (congrArg Subtype.val h).symm
      obtain ⟨n, -, hn⟩ := hUb.toHasBasis.mem_iff.mp h2
      have h3 : (⟨x, hx.1⟩ : H) ∈ U n := by
        rw [← hOU n]
        exact mem_iInter.mp hx.2 n
      exact hn h3 rfl
  rw [h1]
  exact hHδ.inter (IsGδ.iInter fun n ↦ (hO n).isGδ)

private theorem exists_open_closure_subset [RegularSpace X] {O : Set X} (hO : IsOpen O) {x : X}
    (hx : x ∈ O) : ∃ V, IsOpen V ∧ x ∈ V ∧ closure V ⊆ O := by
  obtain ⟨V, hV, hxV, h⟩ := isTopologicalBasis_opens.exists_closure_subset (hO.mem_nhds hx)
  exact ⟨V, hV, hxV, h⟩

private theorem sequentialSpace_closed [SequentialSpace X] {L : Set X} (hL : IsClosed L) :
    SequentialSpace L := by
  refine ⟨fun S hS ↦ ?_⟩
  have h : IsSeqClosed (Subtype.val '' S) := by
    intro u x hu hx
    have hxL : x ∈ L := hL.mem_of_tendsto hx (Eventually.of_forall fun n ↦ by
      obtain ⟨y, -, h⟩ := hu n
      exact h ▸ y.property)
    choose v hv hvu using hu
    refine ⟨⟨x, hxL⟩, hS hv (tendsto_subtype_rng.2 ?_), rfl⟩
    simpa only [hvu] using hx
  have h1 := h.isClosed.preimage (continuous_subtypeVal (p := (· ∈ L)))
  rwa [preimage_image_eq _ Subtype.val_injective] at h1

/-- A point of the closure of `D` which is a `G_δ`-point of this closure is a limit of a
sequence in `D`. -/
private theorem exists_seq [CompactSpace X] [T2Space X] {D : Set X} {x : X} (hx : x ∈ closure D)
    {O : ℕ → Set X} (hO : ∀ n, IsOpen (O n)) (hxO : ∀ n, x ∈ O n)
    (h : closure D ∩ ⋂ n, O n ⊆ {x}) : ∃ u : ℕ → X, (∀ n, u n ∈ D) ∧ Tendsto u atTop (𝓝 x) := by
  choose V hVo hxV hV using fun n ↦ exists_open_closure_subset (hO n) (hxO n)
  have h1 (n : ℕ) : (D ∩ ⋂ i ∈ Finset.range (n + 1), V i).Nonempty := by
    rw [inter_comm]
    exact mem_closure_iff.1 hx _ (isOpen_biInter_finset fun i _ ↦ hVo i)
      (mem_iInter₂.2 fun i _ ↦ hxV i)
  choose u hu huV using h1
  refine ⟨u, hu, le_nhds_of_unique_clusterPt fun z hz ↦ h ⟨?_, mem_iInter.2 fun n ↦ hV n ?_⟩⟩
  · exact mem_closure_iff_clusterPt.2 (hz.mono (le_principal_iff.2 
      (mem_map.2 (univ_mem' hu))))
  · refine mem_closure_iff_clusterPt.2 (hz.mono (le_principal_iff.2 ?_))
    refine mem_map.2 (mem_of_superset (Ici_mem_atTop n) fun k hk ↦ ?_)
    exact mem_iInter₂.1 (huV k) n (Finset.mem_range.2 (Nat.lt_succ_of_le hk))

/-- TBE-OP-1020 holds under the continuum hypothesis. -/
public theorem op1020 (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    PearlTopologyProceedings2.ArhangelskiiP4CompactificationNatSequentialRemainderIsSequential := by
  intro Z _ e _ _ he hd hK hKs
  have hKc := hK.isClosed
  have hopen (n : ℕ) : IsOpen {e n} := by
    obtain ⟨U, hU, h1⟩ := isOpen_induced_iff.1 (he.eq_induced ▸ isOpen_discrete ({n} : Set ℕ))
    have h2 : {e n} = U ∩ range e := by
      rw [← image_preimage_eq_inter_range, h1, image_singleton]
    rw [h2]
    exact hU.inter (by simpa using hKc.isOpen_compl)
  -- every infinite set of natural numbers contains a convergent sequence
  have key {A : Set ℕ} (hA : A.Infinite) :
      ∃ u : ℕ → Z, (∀ n, u n ∈ e '' A) ∧ ∃ x ∉ range e, Tendsto u atTop (𝓝 x) := by
    let L : Set ↥(range e)ᶜ := Subtype.val ⁻¹' closure (e '' A)
    have hLc : IsClosed L := isClosed_closure.preimage continuous_subtypeVal
    have : CompactSpace ↥(range e)ᶜ := isCompact_iff_compactSpace.1 hK
    have : CompactSpace L := isCompact_iff_compactSpace.1 hLc.isCompact
    have : SequentialSpace L := sequentialSpace_closed hLc
    have : Nonempty L := by
      by_contra hL
      have h1 : closure (e '' A) ⊆ e '' A := by
        intro z hz
        by_cases hz' : z ∈ range e
        · obtain ⟨n, rfl⟩ := hz'
          obtain ⟨_, rfl, h⟩ := mem_closure_iff.1 hz _ (hopen n) rfl
          exact h
        · exact (hL ⟨⟨z, hz'⟩, hz⟩).elim
      have h2 : IsCompact (e '' A) := (closure_subset_iff_isClosed.1 h1).isCompact
      exact hA (isCompact_iff_finite.1 (he.isCompact_iff.2 h2))
    obtain ⟨⟨⟨x, hxK⟩, hxL⟩, hxδ⟩ := exists_point (X := L) hCH
    obtain ⟨W, hWo, hW⟩ := isGδ_iff_eq_iInter_nat.1 hxδ
    choose W' hW'o hW' using fun n ↦ isOpen_induced_iff.1 (hWo n)
    choose O hO hOW using fun n ↦ isOpen_induced_iff.1 (hW'o n)
    have h3 (z : Z) (hzK : z ∈ (range e)ᶜ) (hzL : z ∈ closure (e '' A)) :
        (∀ n, z ∈ O n) ↔ z = x := by
      have h4 : (⟨⟨z, hzK⟩, hzL⟩ : L) ∈ ⋂ n, W n ↔ z = x := by
        rw [← hW]; simp
      rw [← h4, mem_iInter]
      refine forall_congr' fun n ↦ ?_
      rw [← hW' n, ← hOW n]; rfl
    obtain ⟨u, hu, hux⟩ := exists_seq (D := e '' A) (x := x) hxL
      (O := fun n ↦ O n ∩ {e n}ᶜ) (fun n ↦ (hO n).inter isClosed_singleton.isOpen_compl)
      (fun n ↦ ⟨(h3 x hxK hxL).2 rfl n, fun h ↦ hxK ⟨n, h.symm⟩⟩) fun z ⟨hz, hzO⟩ ↦ by
        rw [mem_iInter] at hzO
        refine (h3 z ?_ hz).1 fun n ↦ (hzO n).1
        rintro ⟨n, rfl⟩
        exact (hzO n).2 rfl
    exact ⟨u, hu, x, hxK, hux⟩
  refine ⟨fun S hS ↦ ?_⟩
  have hSK : IsClosed (S ∩ (range e)ᶜ) := by
    have h : IsSeqClosed (Subtype.val ⁻¹' S : Set ↥(range e)ᶜ) := fun u x hu hx ↦
      hS hu (continuous_subtypeVal.continuousAt.tendsto.comp hx)
    simpa [Subtype.image_preimage_coe, inter_comm] using
      hKc.isClosedEmbedding_subtypeVal.isClosedMap _ h.isClosed
  refine closure_subset_iff_isClosed.1 fun x hx ↦ ?_
  by_contra hxS
  have hxK : x ∉ range e := by
    rintro ⟨n, rfl⟩
    obtain ⟨_, rfl, h⟩ := mem_closure_iff.1 hx _ (hopen n) rfl
    exact hxS h
  obtain ⟨V, hVo, hxV, hV⟩ := exists_open_closure_subset hSK.isOpen_compl
    fun h ↦ hxS h.1
  let A : Set ℕ := {n | e n ∈ S ∩ V}
  have hA : A.Infinite := by
    intro hf
    have h1 := (hf.image e).isClosed
    obtain ⟨y, ⟨hyV, hyA⟩, hyS⟩ := mem_closure_iff.1 hx _ (hVo.inter h1.isOpen_compl)
      ⟨hxV, fun ⟨n, _, h⟩ ↦ hxK ⟨n, h⟩⟩
    by_cases h : y ∈ range e
    · obtain ⟨n, rfl⟩ := h
      exact hyA ⟨n, ⟨hyS, hyV⟩, rfl⟩
    · exact hV (subset_closure hyV) ⟨hyS, h⟩
  obtain ⟨u, hu, y, hy, huy⟩ := key hA
  have h2 (n) : u n ∈ S ∩ V := by
    obtain ⟨m, hm, h⟩ := hu n
    exact h ▸ hm
  exact hV (mem_closure_of_tendsto huy (Eventually.of_forall fun n ↦ (h2 n).2))
    ⟨hS (fun n ↦ (h2 n).1) huy, hy⟩

end TopologyByExample.OpenProblems.Resolved.SequentialRemainder
