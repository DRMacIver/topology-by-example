/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.CoSober
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# The infinite-chain extension of a marked space

Xu, Xu, Ji and Qiu, *Kernel retracts of co-sober spaces*, §§4–8,
attach a chain above a point in van Douwen's space. We use the
extension on compact hyperconnected T₁ spaces, including cofinite
spaces. The original space is a dense retract and determines both
the cardinality class and the compactness of the extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} (o : Z)

/-- The extension by an increasing chain of points above the marked point. -/
abbrev Space := ChainExt Z o

/-- The chain makes the extension infinite. -/
theorem infinite : Infinite (Space o) :=
  Infinite.of_injective (pt o) (fun _ _ h ↦ Sum.inr.inj h)

/-- Adding a countable chain preserves and reflects countability. -/
theorem countable_iff : Countable (Space o) ↔ Countable Z := by
  constructor
  · intro h
    exact (show Function.Injective (mu o) from fun _ _ e ↦ Sum.inl.inj e).countable
  intro h
  exact inferInstanceAs (Countable (Z ⊕ ℕ))

variable [TopologicalSpace Z]

/-- The residual compacta arising from neighbourhoods of chain points are
closed. Equivalently, adjoining the mark to an admissible open trace is open. -/
def ClosedResiduals : Prop :=
  ∀ U : Set Z, IsOpen U → U.Nonempty → IsCompact (U ∪ {o})ᶜ → IsClosed (U ∪ {o})ᶜ

/-- The compact-closed property suffices for closed residuals. -/
theorem closedResiduals_of_kc [h : KCSpace Z] : ClosedResiduals o :=
  fun _ _ _ hc ↦ h.isClosed_of_isCompact _ hc

variable [PreirreducibleSpace Z]

/-- Every nonempty open subset has nonempty old trace. -/
theorem trace_nonempty {V : Set (Space o)} (ho : IsOpen V) (hv : V.Nonempty) :
    (mu o ⁻¹' V).Nonempty := by
  obtain ⟨z | n, h⟩ := hv
  · exact ⟨z, h⟩
  exact ((isOpen_iff o).mp ho |>.residual n h).1

/-- The old copy is dense in the extension. -/
theorem dense_mu : DenseRange (mu o) := by
  intro y
  apply mem_closure_iff.mpr
  intro V ho hy
  obtain ⟨z, hz⟩ := trace_nonempty o ho ⟨y, hy⟩
  exact ⟨mu o z, hz, z, rfl⟩

/-- The extension is hyperconnected. -/
theorem preirreducibleSpace : PreirreducibleSpace (Space o) := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hU hV
  obtain ⟨z, hz, hw⟩ := nonempty_preirreducible_inter
    (hu.preimage (continuous_mu o)) (hv.preimage (continuous_mu o))
    (trace_nonempty o hu hU) (trace_nonempty o hv hV)
  exact ⟨mu o z, hz, hw⟩

variable [CompactSpace Z]

/-- The old points and the saturation of the mark form two compact pieces. -/
theorem compactSpace : CompactSpace (Space o) := by
  refine ⟨?_⟩
  have he : (univ : Set (Space o)) =
      range (mu o) ∪ {y | SpecLe (mu o o) y} := by
    symm
    apply eq_univ_of_forall
    rintro (z | n)
    · exact Or.inl ⟨z, rfl⟩
    exact Or.inr (specLe_mu_z₀_pt o n)
  rw [he]
  exact (isCompact_range (continuous_mu o)).union (isCompact_specLe _)

/-- Collapsing the chain to the mark is a continuous idempotent below the identity.
Its image is homeomorphic to the original space. -/
theorem kernel_properties : Continuous (kernel o) ∧ (∀ y, kernel o (kernel o y) = kernel o y) ∧
    (∀ y, SpecLe (kernel o y) y) ∧ Nonempty (Z ≃ₜ range (kernel o)) :=
  ⟨continuous_kernel o, kernel_kernel o, specLe_kernel o, ⟨rangeKernelHomeomorph o⟩⟩

/-- The old copy is a dense proper retract. -/
theorem not_closedRetracts : ¬ ClosedRetracts (Space o) := by
  intro h
  have hc : IsClosed (range (mu o)) := by
    refine h.out _ (kernel o) (continuous_kernel o) (fun y ↦ ⟨proj o y, rfl⟩) ?_
    rintro _ ⟨z, rfl⟩
    rfl
  obtain ⟨z, hz⟩ := closure_minimal Subset.rfl hc (dense_mu o (pt o 0))
  cases hz

end TopologyByExample.InfiniteChain
