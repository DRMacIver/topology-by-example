/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CocountableMotion
public import TopologyByExample.Theorems.SequentialInvariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.IsolatedLayers

/-!
# Global cocountable coarsening

On uncountable spaces the surviving nonempty open sets are dense.
On a sequential space with unique sequential limits, maps continuous
for the coarsened topology are continuous for the old topology as well
when both domain and codomain are coarsened. This recovers the original
homeomorphism group and keeps the fixed-point property. No Hausdorff
assumption is needed for the selection principle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CocountableOpens

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

instance [h : Nonempty X] : Nonempty (CocountableOpens X) := h.map of

/-- Singletons are countable, so closed singletons stay closed. -/
theorem t1 [T1Space X] : T1Space (CocountableOpens X) := by
  refine ⟨fun x ↦ ?_⟩
  have he : {x} = val ⁻¹' {x.val} := by
    ext y
    exact ⟨fun h ↦ congrArg val h, fun h ↦ congrArg of h⟩
  rw [he]
  exact isClosed_val_preimage (countable_singleton _) isClosed_singleton

/-- Compactness passes through the coarsening. -/
theorem compact [CompactSpace X] : CompactSpace (CocountableOpens X) :=
  of.surjective.compactSpace continuous_of

/-- Any two nonempty open sets meet on an uncountable carrier. -/
theorem hyperconnected (h : ¬Countable X) : PreirreducibleSpace (CocountableOpens X) := by
  refine PreirreducibleSpace.of_forall_nonempty_inter fun U V hu hv hU hV ↦ ?_
  by_contra hn
  apply h
  have hc := (hu.2 hU).union (hv.2 hV)
  exact countable_univ_iff.mp ((hc.preimage of.injective).mono fun x _ ↦
    or_iff_not_imp_left.mpr fun hx hy ↦ hn ⟨of x, not_not.mp hx, hy⟩)

/-- Continuous real-valued functions are constant on the uncountable coarsening. -/
theorem stronglyZeroDimensional (h : ¬Countable X) :
    StronglyZeroDimensionalSpace (CocountableOpens X) := by
  have := hyperconnected h
  apply strong_of_countable_nonisolated_image
  intro f hf
  apply Set.Subsingleton.countable
  rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩
  exact StronglyConnectedSpace.apply_eq_apply ⟨f, hf⟩ x y

/-- Each selected nonempty open set leaves only countably many points uncovered. -/
theorem omegaRothberger [Nonempty X] : CoverGames.Wins .omega .one .sequence
    (CocountableOpens X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact omegaRothberger_of_countable_compl (finite_singleton (of x))
    fun U hu h ↦ hu.2 ⟨_, h (mem_singleton _)⟩

/-- A nonempty countable intersection of opens has countable complement. -/
theorem countable_of_singleton_gdelta {x : CocountableOpens X} (h : IsGδ ({x} : Set _)) :
    Countable X := by
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  have hx : x ∈ ⋂ n, U n := he ▸ mem_singleton x
  have hc := countable_iUnion fun n ↦ (hu n).2 ⟨x, mem_iInter.mp hx n⟩
  rw [← compl_iInter, ← he] at hc
  have : Countable (CocountableOpens X) :=
    countable_univ_iff.mp ((hc.insert x).mono fun y _ ↦ em (y = x))
  exact of.injective.countable

section Sequential

variable [SequentialSpace X]

/-- A continuous map out of the coarsening lifts to any sequential target with
unique sequential limits before coarsening. -/
theorem continuous_lift [SequentialSpace Y] [UniqueSequentialLimitsSpace Y]
    {f : CocountableOpens X → CocountableOpens Y} (hf : Continuous f) :
    Continuous (fun x ↦ (f (of x)).val) :=
  seqEquiv.symm.continuous_comp (hf.comp continuous_of)

variable [UniqueSequentialLimitsSpace X]

/-- An old fixed-point requirement applies to every map of the new space. -/
theorem fixedPoint [h : FixedPointProperty X] : FixedPointProperty (CocountableOpens X) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out _ (continuous_lift hf)
  exact ⟨of x, congrArg of hx⟩

/-- A homeomorphism lifts to a homeomorphism of the original spaces. -/
def restore [SequentialSpace Y] [UniqueSequentialLimitsSpace Y]
    (e : CocountableOpens X ≃ₜ CocountableOpens Y) : X ≃ₜ Y where
  toEquiv := of.trans (e.toEquiv.trans of.symm)
  continuous_toFun := continuous_lift e.continuous
  continuous_invFun := continuous_lift e.symm.continuous

/-- The coarsening neither creates nor destroys homeomorphisms of sequential
spaces with unique limits. -/
def homeomorphEquiv [SequentialSpace Y] [UniqueSequentialLimitsSpace Y] :
    (X ≃ₜ Y) ≃ (CocountableOpens X ≃ₜ CocountableOpens Y) where
  toFun := congr
  invFun := restore
  left_inv _ := rfl
  right_inv _ := rfl

/-- In particular the two homeomorphism groups are isomorphic. -/
def homeomorphMulEquiv : (X ≃ₜ X) ≃* (CocountableOpens X ≃ₜ CocountableOpens X) where
  toEquiv := homeomorphEquiv
  map_mul' _ _ := rfl

/-- The homeomorphism fixed-point property is unchanged. -/
theorem homeomorphismFixedPoint_iff :
    HomeomorphismFixedPointProperty (CocountableOpens X) ↔ HomeomorphismFixedPointProperty X := by
  constructor
  · refine fun h ↦ ⟨fun e ↦ ?_⟩
    obtain ⟨y, hy⟩ := h.out (congr e)
    exact ⟨y.val, congrArg val hy⟩
  · refine fun h ↦ ⟨fun e ↦ ?_⟩
    obtain ⟨x, hx⟩ := h.out (restore e)
    exact ⟨of x, congrArg of hx⟩

end Sequential

end TopologyByExample.CocountableOpens
