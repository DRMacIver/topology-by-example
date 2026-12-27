/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchDisruptions
public import TopologyByExample.Spaces.FibrePatchEnumeration
public import TopologyByExample.Spaces.FibrePatchDiagonal
public import Mathlib.Topology.GDelta.Basic

/-!
# Closed carriers containing full fibres

The closed subspace retains all labels at continuum many codes.
Both the full system and a separable example can be treated this way.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology TopologicalSpace Cardinal
open TwinPatches (code_size)

/-- A closed subset containing the entire fibre at continuum many codes. -/
structure Carrier (Y : Type) [TopologicalSpace Y] where
  /-- The ambient system. -/
  system : System Y
  /-- The retained set of points. -/
  region : Set system.Space
  closed : IsClosed region
  size_full : #(system.fullCodes region) = 𝔠

namespace Carrier

variable {Y : Type} [TopologicalSpace Y]

/-- The closed subspace with its relative topology. -/
abbrev Space (D : Carrier Y) := ↥D.region

/-- The entire system as a closed subspace of itself. -/
def full (M : System Y) : Carrier Y :=
  ⟨M, Set.univ, isClosed_univ, by
    rw [show M.fullCodes Set.univ = Set.univ from
      eq_univ_of_forall fun _ _ ↦ mem_univ _, mk_univ, code_size]⟩

variable (D : Carrier Y)

theorem embedding : IsClosedEmbedding (Subtype.val : D.Space → D.system.Space) :=
  D.closed.isClosedEmbedding_subtypeVal

theorem many : ¬(D.system.fullCodes D.region).Countable :=
  fun h ↦ aleph0_lt_continuum.not_ge (D.size_full.symm.trans_le h.le_aleph0)

theorem size [Nonempty Y] [Countable Y] : #D.Space = 𝔠 := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  let f : D.system.fullCodes D.region → D.Space :=
    fun a ↦ ⟨D.system.point (a, y), a.property y⟩
  have hi : Function.Injective f := fun _ _ e ↦
    Subtype.ext (congrArg Prod.fst (D.system.point.injective (congrArg Subtype.val e)))
  refine le_antisymm ((mk_subtype_le _).trans ?_) (D.size_full.symm.trans_le
    (mk_le_of_injective hi))
  rw [mk_congr D.system.point.symm]
  exact prod_size code_size.le (mk_le_aleph0.trans aleph0_lt_continuum.le)

theorem uncountable [Nonempty Y] [Countable Y] : ¬D.region.Countable :=
  fun h ↦ aleph0_lt_continuum.not_ge (D.size.symm.trans_le h.le_aleph0)

end Carrier

namespace Carrier

variable {Y : Type} [TopologicalSpace Y] (D : Carrier Y)

theorem regular [FirstCountableTopology Y] [Countable Y] [T25Space Y] :
    ∃ U : ℕ → Set (D.Space × D.Space), (∀ n, IsOpen (U n) ∧ diagonal D.Space ⊆ U n) ∧
      (⋂ n, closure (U n)) = diagonal D.Space :=
  regular_diagonal (D.system.continuous_code.comp continuous_subtypeVal)
    (D.system.continuous_label.comp continuous_subtypeVal) fun _ _ h k ↦
      Subtype.ext (System.Space.ext (Prod.ext h k))

theorem diagonal [FirstCountableTopology Y] [Countable Y] [T25Space Y] :
    IsGδ (Set.diagonal D.Space) := by
  obtain ⟨U, hu, he⟩ := D.regular
  have h : (⋂ n, U n) = Set.diagonal D.Space :=
    Subset.antisymm ((iInter_mono fun n ↦ subset_closure).trans he.subset)
      (subset_iInter fun n ↦ (hu n).2)
  exact isGδ_iff_eq_iInter_nat.mpr ⟨U, fun n ↦ (hu n).1, h.symm⟩

end Carrier

end TopologyByExample.FibrePatches
