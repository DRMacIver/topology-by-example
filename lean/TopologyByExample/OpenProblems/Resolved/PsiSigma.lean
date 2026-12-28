/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Tactic.Choose

/-!
# A Lindelöf Σ-presentation for σ-compact Tychonoff spaces

Place each compact set of a countable cover on a separate layer of the
product of the Stone–Čech compactification and the discrete natural numbers.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

/-- Every σ-compact Tychonoff space is a Lindelöf Σ-space. -/
public theorem sigma {Y : Type} [TopologicalSpace Y] [T35Space Y] [SigmaCompactSpace Y] :
    IsLindelofSigmaSpace Y := by
  let e : Y → StoneCech Y := stoneCechUnit
  have he : IsEmbedding e := isEmbedding_stoneCechUnit
  let C (n : ℕ) := e '' compactCovering Y n
  let F := {p : StoneCech Y × ℕ | p.1 ∈ C p.2}
  have hF : IsClosed F := by
    apply isOpen_compl_iff.mp
    refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ⟨(C p.2)ᶜ ×ˢ {p.2}, ?_, ?_, hp, rfl⟩
    · intro q hq
      have h : q.2 = p.2 := hq.2
      exact fun h' ↦ hq.1 (h ▸ (show q.1 ∈ C q.2 from h'))
    exact ((isCompact_compactCovering Y _).image he.continuous).isClosed.isOpen_compl.prod
      (isOpen_discrete _)
  choose φ hφ' using fun p : F ↦
    (show ∃ y ∈ compactCovering Y p.val.2, e y = p.val.1 from p.property)
  have hφ (p : F) : e (φ p) = p.val.1 := (hφ' p).2
  refine ⟨inferInstance, StoneCech Y, ℕ, inferInstance, inferInstance, F, φ,
    inferInstance, inferInstance, inferInstance, inferInstance, hF, ?_, ?_⟩
  · apply he.isInducing.continuous_iff.mpr
    exact continuous_subtypeVal.fst.congr fun p ↦ (hφ p).symm
  intro y
  obtain ⟨n, hn⟩ := exists_mem_compactCovering y
  let p : F := ⟨(e y, n), mem_image_of_mem e hn⟩
  exact ⟨p, he.injective (hφ p)⟩

end TopologyByExample.OpenProblems.Resolved.PsiLift
