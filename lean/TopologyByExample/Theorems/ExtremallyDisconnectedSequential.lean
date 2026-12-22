/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Sequences

/-!
# Extremally disconnected sequential spaces are locally connected

Every extremally disconnected sequential space is locally connected, with no separation
axioms needed: the quasicomponent of a point inside an open neighbourhood is open (by
alternating disjoint open sets along any violating sequence) and hence connected.

Extracted from `TopologyByExample.OpenProblems.Solutions.AgyProfilesWave10B` (written by
Antigravity / Gemini under the direction of Evgenii Pavlov) by Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- Every extremally disconnected sequential space is locally connected. -/
theorem locallyConnectedSpace_of_extremallyDisconnected_sequential {X : Type*}
    [TopologicalSpace X] [ExtremallyDisconnected X] [SequentialSpace X] :
    LocallyConnectedSpace X := by
  classical
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x S hSx ↦ ?_
  obtain ⟨U₀, hU₀S, hU₀o, hxU₀⟩ := mem_nhds_iff.mp hSx
  let 𝒞 : Set (Set X) := {W : Set X | W ⊆ U₀ ∧ IsOpen W ∧ IsClosed ((Subtype.val : U₀ → X) ⁻¹' W) ∧
    x ∈ W}
  let Q : Set X := ⋂₀ 𝒞
  have hU₀𝒞 : U₀ ∈ 𝒞 := ⟨subset_rfl, hU₀o, by simp, hxU₀⟩
  have hxQ : x ∈ Q := fun _ hW ↦ hW.2.2.2
  have hQU₀ : Q ⊆ U₀ := sInter_subset_of_mem hU₀𝒞
  have hQo : IsOpen Q := by
    by_contra hQ_not_open
    have hQc_not_closed : ¬IsClosed Qᶜ := fun hcl ↦ hQ_not_open (isClosed_compl_iff.mp hcl)
    have hnot_seqClosed : ¬IsSeqClosed Qᶜ := fun hsc ↦ hQc_not_closed hsc.isClosed
    unfold IsSeqClosed at hnot_seqClosed
    push Not at hnot_seqClosed
    obtain ⟨u, z, huQc, huz, hzQ⟩ := hnot_seqClosed
    rw [mem_compl_iff, not_not] at hzQ
    have hstep : ∀ (W : Set X) (_ : W ∈ 𝒞) (N : ℕ),
        ∃ (n : ℕ) (W' : Set X), N ≤ n ∧ u n ∈ W ∧ W' ∈ 𝒞 ∧ W' ⊆ W ∧ u n ∉ W' := by
      intro W hW𝒞 N
      have hzW : z ∈ W := sInter_subset_of_mem hW𝒞 hzQ
      obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp (huz.eventually (hW𝒞.2.1.mem_nhds hzW))
      let n : ℕ := max N M
      have hunW : u n ∈ W := hM n (le_max_right N M)
      have hunNotQ : u n ∉ Q := huQc n
      have hexC : ∃ C ∈ 𝒞, u n ∉ C := by
        by_contra hall; push Not at hall; exact hunNotQ (mem_sInter.mpr hall)
      obtain ⟨C, hC𝒞, hunNotC⟩ := hexC
      refine ⟨n, W ∩ C, le_max_left N M, hunW, ?_, inter_subset_left, fun h ↦ hunNotC h.2⟩
      exact ⟨inter_subset_left.trans hW𝒞.1, hW𝒞.2.1.inter hC𝒞.2.1,
        (by simpa [preimage_inter] using hW𝒞.2.2.1.inter hC𝒞.2.2.1), ⟨hW𝒞.2.2.2, hC𝒞.2.2.2⟩⟩
    choose stepN stepW hstep_ge hstep_mem hstep_𝒞 hstep_sub hstep_not using hstep
    let build : ℕ → {p : ℕ × Set X // p.2 ∈ 𝒞} :=
      Nat.rec ⟨(0, U₀), hU₀𝒞⟩ fun _ prev ↦
        ⟨(stepN prev.val.2 prev.property (prev.val.1 + 1),
          stepW prev.val.2 prev.property (prev.val.1 + 1)),
         hstep_𝒞 prev.val.2 prev.property (prev.val.1 + 1)⟩
    let W : ℕ → Set X := fun k ↦ (build k).val.2
    let n : ℕ → ℕ := fun k ↦ (build (k + 1)).val.1
    let V : ℕ → Set X := fun k ↦ W k \ W (k + 1)
    have hW𝒞 : ∀ k, W k ∈ 𝒞 := fun k ↦ (build k).property
    have hWsub : ∀ k, W (k + 1) ⊆ W k := fun k ↦
      hstep_sub (build k).val.2 (build k).property ((build k).val.1 + 1)
    have hWanti : Antitone W := antitone_nat_of_succ_le hWsub
    have hun_mem : ∀ k, u (n k) ∈ V k := fun k ↦
      ⟨hstep_mem (build k).val.2 (build k).property ((build k).val.1 + 1),
       hstep_not (build k).val.2 (build k).property ((build k).val.1 + 1)⟩
    have hn_strict : StrictMono n := strictMono_nat_of_lt_succ fun k ↦ by
      have hge := hstep_ge (build (k + 1)).val.2 (build (k + 1)).property
        ((build (k + 1)).val.1 + 1)
      exact Nat.lt_of_succ_le hge
    have hVo : ∀ k, IsOpen (V k) := fun k ↦ by
      have hcl : IsClosed ((Subtype.val : U₀ → X) ⁻¹' W (k + 1)) := (hW𝒞 (k + 1)).2.2.1
      obtain ⟨G, hGo, hGeq⟩ := isOpen_induced_iff.mp hcl.isOpen_compl
      have hVeq : V k = W k ∩ G := by
        ext y
        constructor
        · rintro ⟨hyWk, hyNot⟩
          have hyU₀ : y ∈ U₀ := (hW𝒞 k).1 hyWk
          have hmem : (⟨y, hyU₀⟩ : U₀) ∈ (Subtype.val ⁻¹' W (k + 1))ᶜ := hyNot
          rw [← hGeq] at hmem
          exact ⟨hyWk, hmem⟩
        · rintro ⟨hyWk, hyG⟩
          have hyU₀ : y ∈ U₀ := (hW𝒞 k).1 hyWk
          have hmem : (⟨y, hyU₀⟩ : U₀) ∈ Subtype.val ⁻¹' G := hyG
          rw [hGeq] at hmem
          exact ⟨hyWk, hmem⟩
      rw [hVeq]
      exact (hW𝒞 k).2.1.inter hGo
    have hVdisj : Pairwise (Disjoint on V) := fun i j hij ↦ by
      rw [Function.onFun, Set.disjoint_left]
      intro y hyi hyj
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact hyi.2 (hWanti (Nat.succ_le_of_lt hlt) hyj.1)
      · exact hyj.2 (hWanti (Nat.succ_le_of_lt hgt) hyi.1)
    let E : Set X := ⋃ j : ℕ, V (2 * j)
    let O : Set X := ⋃ j : ℕ, V (2 * j + 1)
    have hEo : IsOpen E := isOpen_iUnion fun j ↦ hVo (2 * j)
    have hOo : IsOpen O := isOpen_iUnion fun j ↦ hVo (2 * j + 1)
    have hEOdisj : Disjoint E O := by
      rw [Set.disjoint_left]
      intro y hyE hyO
      obtain ⟨j₁, hj₁⟩ := mem_iUnion.mp hyE
      obtain ⟨j₂, hj₂⟩ := mem_iUnion.mp hyO
      have hne : 2 * j₁ ≠ 2 * j₂ + 1 := by omega
      exact Set.disjoint_left.mp (hVdisj hne) hj₁ hj₂
    have hzE : z ∈ closure E := by
      have hsub : Tendsto (fun j ↦ u (n (2 * j))) atTop (𝓝 z) :=
        huz.comp (hn_strict.tendsto_atTop.comp
          (StrictMono.tendsto_atTop (show StrictMono (fun j : ℕ ↦ 2 * j) from
            fun _ _ h ↦ by dsimp; omega)))
      exact mem_closure_of_tendsto hsub (Eventually.of_forall fun j ↦
        mem_iUnion.mpr ⟨j, hun_mem (2 * j)⟩)
    have hzO : z ∈ closure O := by
      have hsub : Tendsto (fun j ↦ u (n (2 * j + 1))) atTop (𝓝 z) :=
        huz.comp (hn_strict.tendsto_atTop.comp
          (StrictMono.tendsto_atTop (show StrictMono (fun j : ℕ ↦ 2 * j + 1) from
            fun _ _ h ↦ by dsimp; omega)))
      exact mem_closure_of_tendsto hsub (Eventually.of_forall fun j ↦
        mem_iUnion.mpr ⟨j, hun_mem (2 * j + 1)⟩)
    have hclEo : IsOpen (closure E) := ExtremallyDisconnected.open_closure E hEo
    obtain ⟨y, hyclE, hyO⟩ := mem_closure_iff.mp hzO (closure E) hclEo hzE
    obtain ⟨w, hwO, hwE⟩ := mem_closure_iff.mp hyclE O hOo hyO
    exact Set.disjoint_left.mp hEOdisj hwE hwO
  have hQpre : IsPreconnected Q := by
    by_contra hnotPre
    rw [IsPreconnected] at hnotPre
    push Not at hnotPre
    obtain ⟨A, B, hAo, hBo, hQAB, ⟨a, haQ, haA⟩, ⟨b, hbQ, hbB⟩, hdisj⟩ := hnotPre
    have hdisj' : Disjoint (Q ∩ A) (Q ∩ B) := by
      rw [Set.disjoint_left]
      intro y ⟨hyQ, hyA⟩ ⟨_, hyB⟩
      have hmem : y ∈ Q ∩ (A ∩ B) := ⟨hyQ, hyA, hyB⟩
      rw [hdisj] at hmem
      exact hmem
    have hsep : ∃ (A' B' : Set X), IsOpen A' ∧ IsOpen B' ∧ x ∈ A' ∧ B'.Nonempty ∧
        A' ⊆ Q ∧ B' ⊆ Q ∧ Disjoint A' B' := by
      rcases hQAB hxQ with hxA | hxB
      · exact ⟨Q ∩ A, Q ∩ B, hQo.inter hAo, hQo.inter hBo, ⟨hxQ, hxA⟩, ⟨b, hbQ, hbB⟩,
          inter_subset_left, inter_subset_left, hdisj'⟩
      · exact ⟨Q ∩ B, Q ∩ A, hQo.inter hBo, hQo.inter hAo, ⟨hxQ, hxB⟩, ⟨a, haQ, haA⟩,
          inter_subset_left, inter_subset_left, hdisj'.symm⟩
    obtain ⟨A', B', hA'o, hB'o, hxA', ⟨y, hyB'⟩, _, hB'Q, hA'B'⟩ := hsep
    let W : Set X := U₀ ∩ closure A'
    have hW𝒞 : W ∈ 𝒞 := by
      refine ⟨inter_subset_left, hU₀o.inter (ExtremallyDisconnected.open_closure A' hA'o), ?_,
        ⟨hxU₀, subset_closure hxA'⟩⟩
      have heq : (Subtype.val : U₀ → X) ⁻¹' W = Subtype.val ⁻¹' closure A' := by
        ext ⟨w, _⟩; simp [W]
      rw [heq]
      exact isClosed_closure.preimage continuous_subtypeVal
    have hyW : y ∈ W := sInter_subset_of_mem hW𝒞 (hB'Q hyB')
    obtain ⟨w, hwB', hwA'⟩ := mem_closure_iff.mp hyW.2 B' hB'o hyB'
    exact Set.disjoint_left.mp hA'B' hwA' hwB'
  exact ⟨Q, hQo.mem_nhds hxQ, hQpre, hQU₀.trans hU₀S⟩

end TopologyByExample
