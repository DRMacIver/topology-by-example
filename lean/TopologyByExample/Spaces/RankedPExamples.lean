/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPProfiles
public import TopologyByExample.Spaces.RankedPUltra
public import TopologyByExample.Spaces.RankedPLayers
public import TopologyByExample.Spaces.RankedPGroup
public import TopologyByExample.Spaces.RankedPChoquet
public import TopologyByExample.Spaces.RankedPDisjoint
public import TopologyByExample.Spaces.RankedPCross
public import TopologyByExample.Spaces.RankedPCountable

/-!
# Comparisons for P-spaces of ranked supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open OpenProblems

variable {A : Type} [Nonempty A] {q : Mode}

theorem d_value (h : q = .countable) : VanDouwenDSpace (Space A q) :=
  (d_iff A q).mpr h

theorem sparse_not_d (h : q = .sparse) : ¬VanDouwenDSpace (Space A q) :=
  h.symm ▸ not_d_sparse A

theorem full_not_d (h : q = .full) : ¬VanDouwenDSpace (Space A q) :=
  h.symm ▸ not_d_full A

omit [Nonempty A] in
theorem ultra_value (h : q = .countable) : UltraparacompactSpace (Space A q) :=
  h.symm ▸ ultra_countable A

omit [Nonempty A] in
theorem group_small (h : q = .countable) : AdmitsTopologicalGroupStructure (Space A q) :=
  h.symm ▸ group_countable A

omit [Nonempty A] in
theorem group_large (h : q = .full) : AdmitsTopologicalGroupStructure (Space A q) :=
  h.symm ▸ group_full A

theorem no_meta (h : q = .full) : ¬MetaLindelofSpace (Space A q) :=
  h.symm ▸ not_meta_full A

theorem no_submeta (h : q = .full) : ¬SubmetacompactSpace (Space A q) :=
  h.symm ▸ not_submeta_full A

theorem admission (A : Type) [Nonempty A] :
    family A .countable ⊆ family A .sparse ∧ family A .sparse ⊆ family A .full ∧
      ∀ a : Label A, Valid a → ∀ M, ∃ b, rank b = rank a ∧ supp b = supp a ∩ M ∧ Valid b :=
  ⟨countable_subset _, subset_full _, fun _ h ↦ truncate h⟩

theorem profile (A : Type) [Nonempty A] (q : Mode) :
    #(Space A q) = size A ∧ Cardinals.density (Space A q) = size A ∧
      Cardinals.weight (Space A q) = size A ∧
      ∀ x : Space A q, Cardinals.localPiCharacter _ x = size A :=
  ⟨space_card A q, density_eq A q, weight_eq A q, local_pi⟩

theorem degrees (A : Type) [Nonempty A] :
    topLindelofDegree (Space A .countable) = 𝔠 ∧ topLindelofDegree (Space A .sparse) = 𝔠 ∧
      topLindelofDegree (Space A .full) = Order.succ 𝔠 :=
  ⟨countable_degree A, sparse_degree A, full_degree A⟩

/-- The same example addresses both formulations of the Martínez problem under CH. -/
theorem martinez (hc : (𝔠 : Cardinal.{0}) = ℵ₁) (A : Type) [Nonempty A] :
    T35Space (Space A .sparse) ∧ PSpace (Space A .sparse) ∧
    UltraparacompactSpace (Space A .sparse) ∧
    topLindelofDegree (Space A .sparse) = ℵ₁ ∧ ¬VanDouwenDSpace (Space A .sparse) :=
  ⟨tychonoff, inferInstance, ultra_sparse A hc, (sparse_degree A).trans hc, not_d_sparse A⟩

end TopologyByExample.RankedP
