/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0562.Sentence
public import TopologyByExample.OpenProblems.Solutions.TbeOp0562.Trace

/-!
# Faithfulness and consistency for TBE-OP-0562

Decode the topological sentence in the ambient universe and combine that
equivalence with the countable transitive model satisfying the sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open Cardinal Function Set Topology TopologicalSpace Filter PearlTopologyProceedings1
open TopologyByExample.Forcing PerfectNormal

variable {X : Type} [t : TopologicalSpace X] (e : X ↪ ZFSet.{0})

private theorem hausdorff_code :
    HausdorffIn (code e univ) (opensCode e) ↔ T2Space X := by
  simp only [HausdorffIn, opensCode, forall_code, exists_code, mem_code, mem_univ,
    forall_const, mem_ofPred_eq, ne_eq, e.injective.eq_iff]
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨U, hU, V, hV, hx, hy, hd⟩ := h x y hxy
    exact ⟨U, V, hU, hV, hx, hy, disjoint_left.mpr fun z hz hz' ↦ hd z ⟨hz, hz'⟩⟩
  · intro h x y hxy
    obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hxy
    exact ⟨U, hU, V, hV, hx, hy, fun _ ⟨hz, hz'⟩ ↦ disjoint_left.mp hd hz hz'⟩

/-- An infinite set almost contained in each neighbourhood supplies an
injective convergent sequence by taking any countably infinite subset. -/
theorem converges_code :
    ConvergesIn univ (code e univ) (opensCode e) ↔ HasNontrivialConvergentSequence X := by
  simp only [ConvergesIn, opensCode, mem_univ, true_and, exists_code, forall_code,
    exists_subcode, finite_code, subset_univ, mem_code, mem_ofPred_eq]
  constructor
  · rintro ⟨p, A, ha, h⟩
    let f := Set.Infinite.natEmbedding A ha
    let u : ℕ → X := Subtype.val ∘ f
    have hi : Injective u := Subtype.val_injective.comp f.injective
    refine ⟨⟨u, p, hi, tendsto_nhds.mpr fun U hU hp ↦ ?_⟩⟩
    obtain ⟨F, -, hf, hF⟩ := h U hU hp
    rw [← Nat.cofinite_eq_atTop]
    exact (hf.preimage hi.injOn).subset fun n hn ↦
      (hF _ (f n).property).resolve_left hn
  · rintro ⟨⟨u, p, hi, ht⟩⟩
    refine ⟨p, range u, infinite_range_of_injective hi, fun U hU hp ↦ ?_⟩
    have hf : (u ⁻¹' U)ᶜ.Finite := by
      change u ⁻¹' U ∈ cofinite
      rw [Nat.cofinite_eq_atTop]
      exact tendsto_nhds.mp ht U hU hp
    refine ⟨_, image_subset_range _ _, hf.image u, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨n, hn, rfl⟩

private theorem family_code (D : Set (Set X)) :
    FamilyIn univ (code e univ) (opensCode e) (code (code e) D) ↔ CubeFamily D := by
  simp only [FamilyIn, opensCode, code_subset, exists_code, mem_ofPred_eq, forall_code,
    mem_code, mem_univ, forall_const, true_and, forall_subcode]
  constructor
  · rintro ⟨h, O, ho, hV, hpat⟩
    exact ⟨fun _ hU ↦ h hU, Oᶜ, ho.isClosed_compl, hV, hpat⟩
  · rintro ⟨h, K, hk, hV, hpat⟩
    refine ⟨fun _ hU ↦ h _ hU, Kᶜ, hk.isOpen_compl, ?_⟩
    simpa only [mem_compl_iff, not_not] using And.intro hV hpat

private theorem cube_code (b : Bool) :
    CubeIn univ (code e univ) (opensCode e) (TransitiveModel.powersetIn univ ZFSet.omega) b ↔
      ∃ D : Set (Set X), CubeFamily D ∧ (if b then 𝔠 ≤ #D else ¬ D.Countable) := by
  constructor
  · rintro ⟨D, -, hD, hc⟩
    obtain ⟨A, -, rfl⟩ := decode (code e) hD.1
    refine ⟨A, (family_code e A).mp hD, ?_⟩
    simpa only [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
      card_code, countable_code] using hc
  · rintro ⟨D, hD, hc⟩
    refine ⟨_, mem_univ _, (family_code e D).mpr hD, ?_⟩
    simpa only [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
      card_code, countable_code] using hc

/-- In the ambient universe the closed first-order sentence expresses exactly
the original trilemma. -/
theorem faithful :
    Satisfies (univ : Set ZFSet.{0}) sentence ↔
      PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  rw [satisfies_sentence, iff_cubeFamilies]
  constructor
  · intro h X tX hc ht hn hs
    let e' := points X
    have hT : IsTopologyIn univ (code e' univ) (opensCode e') :=
      (topology_code e' _).mpr ⟨tX, rfl⟩
    exact (cube_code e' true).mp (h _ (mem_univ _) _ (mem_univ _) hT
      ((compact_code e').mpr hc) ((hausdorff_code e').mpr ht)
      (mt (converges_code e').mp hn) ((cube_code e' false).mpr hs))
  · intro h X _ T _ hT hc ht hn hs
    obtain ⟨Y, _, f, rfl, rfl⟩ := decode_space hT
    exact (cube_code f true).mpr (h Y ((compact_code f).mp hc) ((hausdorff_code f).mp ht)
      (mt (converges_code f).mpr hn) ((cube_code f false).mp hs))

/-- The CH model satisfies the cube-image sentence. Its equivalence to the
trilemma is established in the ambient universe by `faithful`, using
Šapirovskiĭ's mapping theorem and its converse. -/
def consistent : ConsistentWithZFC PearlC52CompactContainsBetaNatOrPiCharOrConvSeq where
  sentence := sentence
  isSentence := sentence_closed
  faithful := faithful
  model := model

/-- The library's ZFC calculus cannot refute the cube-image sentence. -/
theorem not_provable_not : ¬ Provable zfcTheory (.not sentence) :=
  consistent.not_provable_not

end TopologyByExample.OpenProblems.Solutions.TbeOp0562
