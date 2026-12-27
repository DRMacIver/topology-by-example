/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.FiniteClopenTests
import TopologyByExample.Theorems.FiniteComponentRange

/-!
# Four combinations of properties that no space has

* An extremally disconnected space with finitely generated homology has finitely many clopen sets,
  and the closures of disjoint open sets are disjoint clopen sets.
* Paths in a locally countable space have countable image, so real functions are constant along
  them. If there are finitely many path components, then cozero sets are clopen.
* A locally compact space with a `σ`-locally finite `k`-network is first countable: only countably
  many members of the network meet a given compact neighbourhood. No separation axiom is used.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SmallRefutations

variable {X : Type} [TopologicalSpace X]

private theorem disjoint_open_countable [ExtremallyDisconnected X]
    [FinitelyGeneratedHomologySpace X] (S : Set (Set X))
    (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  have := IndependentProjection.finiteClopens_of_fg X
  let f : S → Clopens X := fun s ↦ ⟨closure s.val, isClosed_closure,
    ExtremallyDisconnected.open_closure _ (hS _ s.property).1⟩
  have hf : Function.Injective f := by
    intro s t h
    by_contra hne
    have hst : Disjoint s.val t.val := hd s.property t.property fun h ↦ hne (Subtype.ext h)
    have hc : closure s.val = closure t.val := congrArg (fun c : Clopens X ↦ (c : Set X)) h
    obtain ⟨x, hx⟩ := (hS _ s.property).2
    have hx' : x ∈ closure t.val := hc ▸ subset_closure hx
    exact disjoint_left.mp (hst.closure_right (hS _ s.property).1) hx hx'
  have : Finite S := Finite.of_injective f hf
  exact (toFinite S).countable

private theorem countable_path_range [LocallyCountableSpace X] {x y : X} (p : Path x y) :
    (range p).Countable := by
  refine (isCompact_range p.continuous).induction_on (p := fun s ↦ s.Countable) countable_empty
    (fun _ _ h hc ↦ hc.mono h) (fun _ _ h h' ↦ h.union h') fun z _ ↦ ?_
  obtain ⟨s, hs, hc⟩ := LocallyCountableSpace.out z
  exact ⟨s, mem_nhdsWithin_of_mem_nhds hs, hc⟩

private theorem eq_of_path [LocallyCountableSpace X] {f : X → ℝ} (hf : Continuous f) {x y : X}
    (p : Path x y) : f x = f y := by
  have hc : (range (f ∘ p)).Countable := by
    rw [range_comp]
    exact (countable_path_range p).image f
  have hp : IsPreconnected (range (f ∘ p)) := isPreconnected_range (hf.comp p.continuous)
  have hx : f x ∈ range (f ∘ p) := ⟨0, by simp⟩
  have hy : f y ∈ range (f ∘ p) := ⟨1, by simp⟩
  have key : ∀ a b : ℝ, a ∈ range (f ∘ p) → b ∈ range (f ∘ p) → ¬ a < b := by
    intro a b ha hb hab
    have hs := (hp.Icc_subset ha hb)
    exact (Cardinal.mk_Icc_real hab ▸ Cardinal.aleph0_lt_continuum).not_ge
      (Cardinal.mk_le_aleph0_iff.mpr (hc.mono hs))
  exact le_antisymm (le_of_not_gt (key _ _ hy hx)) (le_of_not_gt (key _ _ hx hy))

private theorem basicallyDisconnected [LocallyCountableSpace X]
    [h : FinitelyGeneratedHomologySpace X] : BasicallyDisconnectedSpace X := by
  constructor
  rintro U ⟨f, hf, hU⟩
  have hfin := FiniteComponentRange.finiteRange
    (FiniteComponentRange.finite_of_finiteH0 ℤ (h.fg 0)) f fun _ _ p ↦ eq_of_path hf p
  have hc : IsClosed U := by
    have : U = f ⁻¹' (range f \ {0}) := by
      ext x
      have : x ∈ Uᶜ ↔ f x = 0 := by rw [← hU]; rfl
      simp only [mem_preimage, Set.mem_sdiff, mem_range_self, true_and, mem_singleton_iff, ← this,
        mem_compl_iff, not_not]
    rw [this]
    exact hfin.sdiff.isClosed.preimage hf
  have ho : IsOpen U := by
    rw [← isClosed_compl_iff, ← hU]
    exact isClosed_singleton.preimage hf
  rwa [hc.closure_eq]

private theorem firstCountable [LocallyCompactSpace X] [h : SigmaLocallyFiniteKNetwork X] :
    FirstCountableTopology X := by
  obtain ⟨B, hB, hl⟩ := h.out
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
  let C : Set (Set X) := {N | N ∈ ⋃ n, B n ∧ (N ∩ K).Nonempty}
  have hC : C.Countable := by
    have : C ⊆ ⋃ n, Subtype.val '' {b : B n | (b.val ∩ K).Nonempty} := by
      rintro N ⟨hN, hNK⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hN
      exact mem_iUnion.mpr ⟨n, ⟨N, hn⟩, hNK, rfl⟩
    exact (countable_iUnion fun n ↦
      (((hl n).finite_nonempty_inter_compact hK).image _).countable).mono this
  have hb : (𝓝 x).HasCountableBasis (fun F : Set (Set X) ↦ (F.Finite ∧ F ⊆ C) ∧ ⋃₀ F ∈ 𝓝 x)
      (fun F ↦ ⋃₀ F) := by
    refine ⟨⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨F, hF, h⟩ ↦ mem_of_superset hF.2 h⟩⟩,
      (countable_ofPred_finite_subset hC).mono fun F hF ↦ hF.1⟩
    obtain ⟨V, hV, hVs, hVc⟩ := local_compact_nhds (inter_mem hKx (interior_mem_nhds.mpr hU))
    obtain ⟨F, hF, hFf, hVF, hFU⟩ := hB V hVc _ isOpen_interior (hVs.trans inter_subset_right)
    refine ⟨{N ∈ F | (N ∩ V).Nonempty}, ⟨⟨hFf.subset fun _ h ↦ h.1, fun N hN ↦ ⟨hF hN.1,
      hN.2.mono (inter_subset_inter_right _ (hVs.trans inter_subset_left))⟩⟩,
      mem_of_superset hV fun v hv ↦ ?_⟩, fun v hv ↦ ?_⟩
    · obtain ⟨N, hN, hvN⟩ := hVF hv
      exact ⟨N, ⟨hN, v, hvN, hv⟩, hvN⟩
    · obtain ⟨N, hN, hvN⟩ := hv
      exact interior_subset (hFU ⟨N, hN.1, hvN⟩)
  exact hb.isCountablyGenerated

/-- An extremally disconnected space with finitely generated total homology satisfies the
countable chain condition. -/
theorem op11328 : ¬ FrontierMined.RankedTriple0321 := by
  rintro ⟨X, _, hc, _, _⟩
  exact hc fun S hS hd ↦ disjoint_open_countable S hS hd

/-- A locally countable space with finitely generated total homology is basically disconnected. -/
theorem op11421 : ¬ FrontierMined.RankedTriple0680 := by
  rintro ⟨X, _, hb, _, _⟩
  exact hb basicallyDisconnected

/-- A locally compact space with a `σ`-locally finite `k`-network is weakly first countable. -/
theorem op11384 : ¬ FrontierMined.RankedTriple0569 := by
  rintro ⟨X, _, _, _, hw⟩
  have := firstCountable (X := X)
  exact hw RadialMore.weak_first

/-- A space with a base of compact open sets and a `σ`-locally finite `k`-network is a
`W`-space. -/
theorem op11438 : ¬ FrontierMined.RankedTriple0734 := by
  rintro ⟨X, _, _, _, hw⟩
  have := firstCountable (X := X)
  exact hw WSpace.of_first

end TopologyByExample.OpenProblems.Resolved.SmallRefutations
