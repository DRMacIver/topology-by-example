/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.RigidAttachmentGeneral

/-!
# The rigid-attachment operator

`RigidAttachment K d` depends on an attachment sequence `d : ℕ → K`. For an operator on spaces
we fix a canonical choice: when `K` admits an injective sequence with dense range,
`rigidAttachmentSeq K` is one such sequence (chosen once and for all), and otherwise it is
empty. The space `RigidAttachmentOp K` is `K × {0}` together with the `n`-th zero-shifted
rigid dendrite subtree attached at the `n`-th term of this sequence.

When `K` is a preconnected separable metrizable space with at least two points it has an
injective sequence with dense range (`exists_injective_denseRange`), and then
`RigidAttachmentOp K` *is* `RigidAttachment K d` for the chosen `d` (the underlying predicates
coincide), so every property transfers between the two (`iff_of_setting`).

The main results are the transfer statements in the form used by the catalogue: each is a
conjunction of implications whose hypotheses include that `K` is preconnected, metrizable and
separable, and whose conclusion allows `K` to be a subsingleton.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

universe u

namespace TopologyByExample

open RigidAttachmentsConstruction

/-- A preconnected `T₁` separable space with at least two points has an injective sequence
with dense range: a countable dense set is infinite, since a finite dense set is everything and
a finite `T₁` space is discrete. -/
theorem exists_injective_denseRange (K : Type*) [TopologicalSpace K] [T1Space K]
    [SeparableSpace K] [PreconnectedSpace K] [Nontrivial K] :
    ∃ d : ℕ → K, Injective d ∧ DenseRange d := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense K
  have hSi : S.Infinite := by
    intro hfin
    have hS : S = univ := by rw [← hSd.closure_eq, hfin.isClosed.closure_eq]
    obtain ⟨x, -, -⟩ := exists_pair_ne K
    apply not_isOpen_singleton_of_preconnected x
    rw [← compl_compl ({x} : Set K)]
    exact (hfin.subset (by simp [hS])).isClosed.isOpen_compl
  have : Countable S := hSc.to_subtype
  have : Infinite S := hSi.to_subtype
  let := Encodable.ofCountable S
  let := Denumerable.ofEncodableOfInfinite S
  refine ⟨fun n ↦ ((Denumerable.eqv S).symm n : K),
    Subtype.val_injective.comp (Denumerable.eqv S).symm.injective, ?_⟩
  change Dense (range (Subtype.val ∘ (Denumerable.eqv S).symm))
  rwa [(Denumerable.eqv S).symm.surjective.range_comp, Subtype.range_coe]

/-- The canonical attachment sequence: a chosen injective sequence with dense range if there is
one, and the empty sequence otherwise. -/
def rigidAttachmentSeq (K : Type u) [TopologicalSpace K] : ℕ → Option K :=
  open Classical in
  if h : ∃ d : ℕ → K, Injective d ∧ DenseRange d then fun n ↦ some (h.choose n) else fun _ ↦ none

/-- The points of `K × [0, 1]^ℕ` making up `RigidAttachmentOp K`. -/
def IsRigidAttachmentOpPoint (K : Type u) [TopologicalSpace K] (p : K × (ℕ → I)) : Prop :=
  p.2 = 0 ∨ ∃ n, rigidAttachmentSeq K n = some p.1 ∧ IsSubtreePoint n p.2

/-- The **rigid attachment** of `K`: the base `K × {0}` with the `n`-th zero-shifted rigid
dendrite subtree attached at the `n`-th term of the canonical attachment sequence. -/
abbrev RigidAttachmentOp (K : Type u) [TopologicalSpace K] : Type u :=
  {p : K × (ℕ → I) // IsRigidAttachmentOpPoint K p}

namespace RigidAttachmentOp

variable {K : Type u} [TopologicalSpace K]

/-- Once a dense injective sequence exists, the canonical sequence defines the same subset as
`RigidAttachment K` along the chosen sequence. -/
theorem isRigidAttachmentOpPoint_eq (h : ∃ d : ℕ → K, Injective d ∧ DenseRange d) :
    IsRigidAttachmentOpPoint K = IsRigidAttachmentPoint h.choose := by
  have hseq : rigidAttachmentSeq K = fun n ↦ some (h.choose n) := by
    simp only [rigidAttachmentSeq, dite_eq_left h]
  funext p
  apply propext
  simp only [IsRigidAttachmentOpPoint, IsRigidAttachmentPoint, hseq, Option.some.injEq]
  constructor
  · rintro (h0 | ⟨n, hn, hs⟩)
    · exact Or.inl h0
    · exact Or.inr ⟨n, hn.symm, hs⟩
  · rintro (h0 | ⟨n, hn, hs⟩)
    · exact Or.inl h0
    · exact Or.inr ⟨n, hn.symm, hs⟩

/-- In the setting of the operator (`K` preconnected, metrizable, separable), either `K` is a
subsingleton or `RigidAttachmentOp K` is `RigidAttachment K d` for an injective `d` with dense
range, so that every property of spaces transfers between them. -/
theorem setting_cases [PreconnectedSpace K] [MetrizableSpace K] [SeparableSpace K] :
    Subsingleton K ∨ ∃ d : ℕ → K, Injective d ∧ Dense (range d) ∧
      ∀ P : ∀ (Y : Type u), [TopologicalSpace Y] → Prop,
        P (RigidAttachmentOp K) ↔ P (RigidAttachment K d) := by
  rcases subsingleton_or_nontrivial K with hK | hK
  · exact Or.inl hK
  have h := exists_injective_denseRange K
  refine Or.inr ⟨h.choose, h.choose_spec.1, h.choose_spec.2, fun P ↦ ?_⟩
  change P (Subtype (IsRigidAttachmentOpPoint K)) ↔ P (Subtype (IsRigidAttachmentPoint h.choose))
  rw [isRigidAttachmentOpPoint_eq h]

/-- A separable metrizable space is second countable. -/
theorem secondCountableTopology_of_metrizable [MetrizableSpace K] [SeparableSpace K] :
    SecondCountableTopology K := by
  let := metrizableSpaceMetric K
  infer_instance

/-! ### Transfer statements -/

/-- Compactness transfers both ways. -/
theorem compact_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → CompactSpace K →
      Subsingleton K ∨ CompactSpace (RigidAttachmentOp K)) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      CompactSpace (RigidAttachmentOp K) → Subsingleton K ∨ CompactSpace K) := by
  constructor
  · intro _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ CompactSpace Y).2 RigidAttachment.compactSpace)
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ CompactSpace Y).1 hR
      exact Or.inr (RigidAttachment.compactSpace_of_attachment (d := d))

/-- Local compactness transfers both ways. -/
theorem locallyCompact_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → LocallyCompactSpace K →
      Subsingleton K ∨ LocallyCompactSpace (RigidAttachmentOp K)) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      LocallyCompactSpace (RigidAttachmentOp K) → Subsingleton K ∨ LocallyCompactSpace K) := by
  constructor
  · intro _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ LocallyCompactSpace Y).2
        RigidAttachment.locallyCompactSpace_of_locallyCompactSpace)
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ LocallyCompactSpace Y).1 hR
      exact Or.inr (RigidAttachment.locallyCompactSpace_of_attachment (d := d))

/-- σ-compactness transfers both ways. -/
theorem sigmaCompact_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → SigmaCompactSpace K →
      Subsingleton K ∨ SigmaCompactSpace (RigidAttachmentOp K)) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      SigmaCompactSpace (RigidAttachmentOp K) → Subsingleton K ∨ SigmaCompactSpace K) := by
  constructor
  · intro _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ SigmaCompactSpace Y).2
        RigidAttachment.sigmaCompactSpace_of_sigmaCompactSpace)
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ SigmaCompactSpace Y).1 hR
      exact Or.inr (RigidAttachment.sigmaCompactSpace_of_attachment (d := d))

/-- The rigid attachment is never nowhere locally compact. -/
theorem nowhereLocallyCompact_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      NowhereLocallyCompactSpace (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_nowhereLocallyCompactSpace (d := d)
      ((hP fun Y _ ↦ NowhereLocallyCompactSpace Y).1 hR)).elim

/-- The rigid attachment has no isolated point. -/
theorem hasIsolatedPoint_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      HasIsolatedPoint (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases subsingleton_or_nontrivial K with hK | _
  · exact hK
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_hasIsolatedPoint_attachment (d := d)
      ((hP fun Y _ ↦ HasIsolatedPoint Y).1 hR)).elim

/-- A preconnected base gives a preconnected attachment space (the converse holds too, but the
clause records only this direction). -/
theorem connected_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      Subsingleton K ∨ PreconnectedSpace (RigidAttachmentOp K)) := by
  intro _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ PreconnectedSpace Y).2
      RigidAttachment.preconnectedSpace_of_preconnectedSpace)

/-- Path-preconnectedness transfers both ways. -/
theorem pathConnected_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → PathPreconnectedSpace K →
      Subsingleton K ∨ PathPreconnectedSpace (RigidAttachmentOp K)) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      PathPreconnectedSpace (RigidAttachmentOp K) → Subsingleton K ∨ PathPreconnectedSpace K) := by
  constructor
  · intro _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ PathPreconnectedSpace Y).2
        RigidAttachment.pathPreconnectedSpace_of_pathPreconnectedSpace)
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ PathPreconnectedSpace Y).1 hR
      exact Or.inr (RigidAttachment.pathPreconnectedSpace_of_attachment (d := d))

/-- Local connectedness transfers both ways. -/
theorem locallyConnected_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → LocallyConnectedSpace K →
      Subsingleton K ∨ LocallyConnectedSpace (RigidAttachmentOp K)) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      LocallyConnectedSpace (RigidAttachmentOp K) → Subsingleton K ∨ LocallyConnectedSpace K) := by
  constructor
  · intro _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ LocallyConnectedSpace Y).2
        RigidAttachment.locallyConnectedSpace)
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ LocallyConnectedSpace Y).1 hR
      exact Or.inr (RigidAttachment.locallyConnectedSpace_of_attachment (d := d))

/-- Contractibility transfers both ways. -/
theorem contractible_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → ContractibleSpace K →
      Subsingleton K ∨ ContractibleSpace (RigidAttachmentOp K)) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      ContractibleSpace (RigidAttachmentOp K) → Subsingleton K ∨ ContractibleSpace K) := by
  constructor
  · intro _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ ContractibleSpace Y).2 RigidAttachment.contractibleSpace)
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ ContractibleSpace Y).1 hR
      exact Or.inr (RigidAttachment.contractibleSpace_of_attachment (d := d))

/-- The fixed-point property passes from the rigid attachment to `K`, and from a compact `K`
to its rigid attachment. -/
theorem fixedPointProperty_transfer :
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      FixedPointProperty (RigidAttachmentOp K) → Subsingleton K ∨ FixedPointProperty K) ∧
    (PreconnectedSpace K → MetrizableSpace K → SeparableSpace K → CompactSpace K →
      FixedPointProperty K → Subsingleton K ∨ FixedPointProperty (RigidAttachmentOp K)) := by
  constructor
  · intro _ _ _ hR
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · have := (hP fun Y _ ↦ FixedPointProperty Y).1 hR
      exact Or.inr (RigidAttachment.fixedPointProperty_of_attachment (d := d))
  · intro _ _ _ _ _
    rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
    · exact Or.inl hK
    · exact Or.inr ((hP fun Y _ ↦ FixedPointProperty Y).2 RigidAttachment.fixedPointProperty)

/-- The rigid attachment is not totally path disconnected. -/
theorem totallyPathDisconnected_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      TotallyPathDisconnectedSpace (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_totallyPathDisconnectedSpace_attachment (d := d)
      ((hP fun Y _ ↦ TotallyPathDisconnectedSpace Y).1 hR)).elim

/-- The rigid attachment is not totally disconnected. -/
theorem totallyDisconnected_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      TotallyDisconnectedSpace (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_totallyDisconnectedSpace_attachment (d := d)
      ((hP fun Y _ ↦ TotallyDisconnectedSpace Y).1 hR)).elim

/-- The rigid attachment is not totally separated. -/
theorem totallySeparated_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      TotallySeparatedSpace (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_totallySeparatedSpace_attachment (d := d)
      ((hP fun Y _ ↦ TotallySeparatedSpace Y).1 hR)).elim

/-- The rigid attachment is not zero-dimensional. -/
theorem zeroDimensional_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      ZeroDimensionalSpace (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_zeroDimensionalSpace_attachment (d := d)
      ((hP fun Y _ ↦ ZeroDimensionalSpace Y).1 hR)).elim

/-- The rigid attachment is not scattered. -/
theorem scattered_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      ScatteredSpace (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_scatteredSpace_attachment (d := d)
      ((hP fun Y _ ↦ ScatteredSpace Y).1 hR)).elim

/-- The rigid attachment is not discrete. -/
theorem discrete_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      DiscreteTopology (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_discreteTopology_attachment (d := d)
      ((hP fun Y _ ↦ DiscreteTopology Y).1 hR)).elim

/-- The rigid attachment is not punctiform. -/
theorem punctiform_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      PunctiformSpace (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_punctiformSpace_attachment (d := d)
      ((hP fun Y _ ↦ PunctiformSpace Y).1 hR)).elim

/-- The rigid attachment is not biconnected. -/
theorem biconnected_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      BiconnectedSpace (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_biconnectedSpace_attachment (d := d)
      ((hP fun Y _ ↦ BiconnectedSpace Y).1 hR)).elim

/-- The rigid attachment has no dispersion point. -/
theorem hasDispersionPoint_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      HasDispersionPoint (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_hasDispersionPoint_attachment (d := d)
      ((hP fun Y _ ↦ HasDispersionPoint Y).1 hR)).elim

/-- A countable dispersion set passes from the rigid attachment to `K`. -/
theorem hasCountableDispersionSet_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      HasCountableDispersionSet (RigidAttachmentOp K) →
        Subsingleton K ∨ HasCountableDispersionSet K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := (hP fun Y _ ↦ HasCountableDispersionSet Y).1 hR
    exact Or.inr (RigidAttachment.hasCountableDispersionSet_of_attachment (d := d))

/-- The rigid attachment is not linearly orderable. -/
theorem linearlyOrderable_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      (∃ o : LinearOrder (RigidAttachmentOp K), @OrderTopology (RigidAttachmentOp K) _
        o.toPreorder) → Subsingleton K := by
  intro _ _ _ hR
  have := secondCountableTopology_of_metrizable (K := K)
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_linearlyOrderable_attachment (d := d)
      ((hP fun Y _ ↦ ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder).1 hR)).elim

/-- The rigid attachment is not embeddable in the real line. -/
theorem embeddableInRealLine_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      EmbeddableInRealLine (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · exact (RigidAttachment.not_embeddableInRealLine_attachment (d := d)
      ((hP fun Y _ ↦ EmbeddableInRealLine Y).1 hR)).elim

/-- The rigid attachment of a space without cut points is rigid. -/
theorem rigid_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      Subsingleton K ∨ HasCutPoint K ∨ RigidSpace (RigidAttachmentOp K) := by
  intro _ _ _
  by_cases hcut : HasCutPoint K
  · exact Or.inr (Or.inl hcut)
  rcases setting_cases (K := K) with hK | ⟨d, hinj, hdense, hP⟩
  · exact Or.inl hK
  · refine Or.inr (Or.inr ((hP fun Y _ ↦ RigidSpace Y).2 ?_))
    refine RigidAttachment.rigidSpace (fun k ↦ ?_) hinj hdense
    by_contra hk
    exact hcut ⟨⟨k, hk⟩⟩

/-- The operator's space over a nontrivial preconnected separable metrizable base without a cut
point is rigid, given that it agrees with `RigidAttachment K d` for a dense injective `d`. -/
theorem rigidSpace_of_setting [PreconnectedSpace K] [MetrizableSpace K] [SeparableSpace K]
    (hK : ¬Subsingleton K) (hcut : ¬HasCutPoint K) {d : ℕ → K}
    (hP : ∀ P : ∀ (Y : Type u), [TopologicalSpace Y] → Prop,
      P (RigidAttachmentOp K) ↔ P (RigidAttachment K d)) :
    RigidSpace (RigidAttachment K d) := by
  rcases rigid_transfer (K := K) inferInstance inferInstance inferInstance with h | h | h
  · exact (hK h).elim
  · exact (hcut h).elim
  · exact (hP fun Y _ ↦ RigidSpace Y).1 h

/-- The rigid attachment of a space without cut points is not homogeneous. -/
theorem homogeneous_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      HomogeneousSpace (RigidAttachmentOp K) → Subsingleton K ∨ HasCutPoint K := by
  intro _ _ _ hR
  by_cases hK : Subsingleton K
  · exact Or.inl hK
  by_cases hcut : HasCutPoint K
  · exact Or.inr hcut
  rcases setting_cases (K := K) with hK' | ⟨d, -, -, hP⟩
  · exact (hK hK').elim
  · have := rigidSpace_of_setting hK hcut hP
    exact (RigidAttachment.not_homogeneousSpace (d := d)
      ((hP fun Y _ ↦ HomogeneousSpace Y).1 hR)).elim

/-- The rigid attachment of a space without cut points is not bihomogeneous. -/
theorem bihomogeneous_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      BihomogeneousSpace (RigidAttachmentOp K) → Subsingleton K ∨ HasCutPoint K := by
  intro _ _ _ hR
  by_cases hK : Subsingleton K
  · exact Or.inl hK
  by_cases hcut : HasCutPoint K
  · exact Or.inr hcut
  rcases setting_cases (K := K) with hK' | ⟨d, -, -, hP⟩
  · exact (hK hK').elim
  · have := rigidSpace_of_setting hK hcut hP
    exact (RigidAttachment.not_bihomogeneousSpace (d := d)
      ((hP fun Y _ ↦ BihomogeneousSpace Y).1 hR)).elim

/-- The rigid attachment of a space without cut points is not countable dense homogeneous. -/
theorem countableDenseHomogeneous_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      CountableDenseHomogeneousSpace (RigidAttachmentOp K) →
        Subsingleton K ∨ HasCutPoint K := by
  intro _ _ _ hR
  have := secondCountableTopology_of_metrizable (K := K)
  by_cases hK : Subsingleton K
  · exact Or.inl hK
  by_cases hcut : HasCutPoint K
  · exact Or.inr hcut
  rcases setting_cases (K := K) with hK' | ⟨d, -, -, hP⟩
  · exact (hK hK').elim
  · have := rigidSpace_of_setting hK hcut hP
    exact (RigidAttachment.not_countableDenseHomogeneousSpace (d := d)
      ((hP fun Y _ ↦ CountableDenseHomogeneousSpace Y).1 hR)).elim

/-- The rigid attachment of a space without cut points admits no topological group
structure. -/
theorem admitsTopologicalGroupStructure_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      AdmitsTopologicalGroupStructure (RigidAttachmentOp K) →
        Subsingleton K ∨ HasCutPoint K := by
  intro _ _ _ hR
  by_cases hK : Subsingleton K
  · exact Or.inl hK
  by_cases hcut : HasCutPoint K
  · exact Or.inr hcut
  rcases setting_cases (K := K) with hK' | ⟨d, -, -, hP⟩
  · exact (hK hK').elim
  · have := rigidSpace_of_setting hK hcut hP
    exact (RigidAttachment.not_admitsTopologicalGroupStructure (d := d)
      ((hP fun Y _ ↦ AdmitsTopologicalGroupStructure Y).1 hR)).elim

/-- Covering dimension at most one passes from the rigid attachment to `K`. -/
theorem dimAtMostOne_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      DimAtMostOneSpace (RigidAttachmentOp K) → Subsingleton K ∨ DimAtMostOneSpace K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := (hP fun Y _ ↦ DimAtMostOneSpace Y).1 hR
    exact Or.inr (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := d)))

/-- Finite-dimensionality passes from the rigid attachment to `K`. -/
theorem finiteDimensional_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      FiniteDimensionalSpace (RigidAttachmentOp K) →
        Subsingleton K ∨ FiniteDimensionalSpace K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := (hP fun Y _ ↦ FiniteDimensionalSpace Y).1 hR
    exact Or.inr (PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := d)))

/-- Countable-dimensionality passes from the rigid attachment to `K`. -/
theorem countableDimensional_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      CountableDimensionalSpace (RigidAttachmentOp K) →
        Subsingleton K ∨ CountableDimensionalSpace K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := (hP fun Y _ ↦ CountableDimensionalSpace Y).1 hR
    exact Or.inr (PolishSpaces.countableDimensionalSpace_of_isEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).isEmbedding)

/-- Weak infinite-dimensionality passes from the rigid attachment to `K`. -/
theorem weaklyInfiniteDimensional_transfer_base :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      WeaklyInfiniteDimensionalSpace (RigidAttachmentOp K) →
        Subsingleton K ∨ WeaklyInfiniteDimensionalSpace K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · have := (hP fun Y _ ↦ WeaklyInfiniteDimensionalSpace Y).1 hR
    exact Or.inr (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := d)))

/-- The rigid attachment of a completely metrizable space is completely metrizable. -/
theorem completelyMetrizable_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      IsCompletelyMetrizableSpace K →
        Subsingleton K ∨ IsCompletelyMetrizableSpace (RigidAttachmentOp K) := by
  intro _ _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ IsCompletelyMetrizableSpace Y).2
      RigidAttachment.isCompletelyMetrizableSpace)

/-- The rigid attachment of a separable metrizable space is separable. -/
theorem separable_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      Subsingleton K ∨ SeparableSpace (RigidAttachmentOp K) := by
  intro _ _ _
  have := secondCountableTopology_of_metrizable (K := K)
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ SeparableSpace Y).2 RigidAttachment.separableSpace)

/-- The rigid attachment of a metrizable space is metrizable. -/
theorem metrizable_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      Subsingleton K ∨ MetrizableSpace (RigidAttachmentOp K) := by
  intro _ _ _
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact Or.inl hK
  · exact Or.inr ((hP fun Y _ ↦ MetrizableSpace Y).2 RigidAttachment.metrizableSpace)

/-- The rigid attachment of a space with two points has two points. -/
theorem subsingleton_transfer :
    PreconnectedSpace K → MetrizableSpace K → SeparableSpace K →
      Subsingleton (RigidAttachmentOp K) → Subsingleton K := by
  intro _ _ _ hR
  rcases setting_cases (K := K) with hK | ⟨d, -, -, hP⟩
  · exact hK
  · have hsub := (hP fun Y _ ↦ Subsingleton Y).1 hR
    have hnt := RigidAttachment.nontrivial (K := K) (d := d)
    exact (not_subsingleton (RigidAttachment K d) hsub).elim

end RigidAttachmentOp

end TopologyByExample
