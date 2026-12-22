/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import all TopologyByExample.Operators.ArclessAttachmentRigid
import TopologyByExample.Operators.ArclessAttachmentTopology
import TopologyByExample.Operators.AttachmentDenseTree
import TopologyByExample.Operators.AttachmentPunctiform
import TopologyByExample.Operators.DispersionGlue
import TopologyByExample.Theorems.MarkerSpace
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# A rigid nowhere locally compact Polish space containing an arc

Attach copies of a rigid space with a dispersion point to a dense sequence on the
interval. Use different roots for each copy. The only nonsingleton path component
is the interval, and each copy with its root removed is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Function
open TopologyByExample.ArclessAttachment TopologyByExample.MarkerSpace
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.RailwayIntervalAttachment

noncomputable section

private abbrev T := H ℕ
private abbrev roots := baseH ℕ

local instance : ConnectedSpace T where
  toPreconnectedSpace := inferInstance
  toNonempty := inferInstance
local instance : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
  ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, le_rfl, zero_le_one⟩)
local instance : RigidSpace T := rigidSpace_H ℕ
local instance : FixedPointProperty T := fixedPointProperty_H ℕ
local instance : PunctiformSpace T := biconnected_t2_punctiform
local instance : TotallyPathDisconnectedSpace T := punctiform_totallyPathDisconnected
local instance : NowhereLocallyCompactSpace T := by
  by_contra h
  exact not_subsingleton T (connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton h)

private theorem puncture (n : ℕ) : IsPreconnected ({roots n}ᶜ : Set T) :=
  WedgeAt.preconnected_compl_of_ne_dispersion
    (NormInfinityExtension.isTotallyDisconnected_compl_point (isEmbedding_val ℕ))
    (NormInfinityExtension.incl_ne_point _)

variable {d : ℕ → unitInterval}

private theorem preserves_interval (e : Space d roots ≃ₜ Space d roots) :
    MapsTo e (range (core d roots)) (range (core d roots)) := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy⟩ := exists_ne x
  have hf := e.continuous.comp (continuous_core d roots)
  have hj := (Joined.map (PathConnectedSpace.joined x y) hf)
  have hcoord (n : ℕ) : (e (core d roots x)).val.2 n = (e (core d roots y)).val.2 n :=
    TotallyPathDisconnectedSpace.eq_of_joined _ _
      (hj.map ((continuous_apply n).comp continuous_subtypeVal.snd))
  refine ⟨_, (eq_core (z := e (core d roots x)) ?_).symm⟩
  intro n
  by_contra hx
  have hny : (e (core d roots y)).val.2 n ≠ roots n := (hcoord n) ▸ hx
  apply hy
  apply (isClosedEmbedding_core d roots).injective
  apply e.injective
  exact (eq_leaf hny).trans ((congrArg (leaf d roots n) (hcoord n).symm).trans
    (eq_leaf hx).symm)

private theorem between_leaves (e : Space d roots ≃ₜ Space d roots) {n m : ℕ}
    (h : range (e ∘ leaf d roots n) = range (leaf d roots m)) :
    e ∘ leaf d roots n = leaf d roots n := by
  let a := (e.isEmbedding.comp (isClosedEmbedding_leaf d roots n).isEmbedding).toHomeomorph
  let b := (isClosedEmbedding_leaf d roots m).isEmbedding.toHomeomorph
  let u := (a.trans (Homeomorph.setCongr h)).trans b.symm
  have hu (x : T) : e (leaf d roots n x) = leaf d roots m x := by
    have he : u x = x := DFunLike.congr_fun (RigidSpace.out u) x
    exact congrArg Subtype.val (b.symm_apply_eq.mp he)
  have hm : roots n = roots m := by
    by_contra hne
    apply not_core_of_active (active_leaf (d := d) (r := roots) hne)
    rw [← hu, leaf_root]
    exact preserves_interval e (mem_range_self _)
  obtain rfl := (isClosedEmbedding_baseH ℕ).injective hm
  exact funext hu

private theorem rigid (hd : DenseRange d) : RigidSpace (Space d roots) := by
  constructor
  intro e
  have fixed (n : ℕ) : e ∘ leaf d roots n = leaf d roots n := by
    obtain ⟨t, ht⟩ := exists_ne (roots n)
    let z := leaf d roots n t
    have hn : z ∈ active d roots n := active_leaf ht
    have he : e z ∉ range (core d roots) := by
      intro h
      exact not_core_of_active hn (by simpa using preserves_interval e.symm h)
    obtain ⟨m, hm⟩ := exists_active_of_not_core he
    apply between_leaves e (m := m)
    refine Subset.antisymm (maps_leaf e (preserves_interval e.symm) puncture hn hm) ?_
    have hback := maps_leaf e.symm (preserves_interval e) puncture hm
      (by rw [e.symm_apply_apply]; exact hn : e.symm (e z) ∈ active d roots n)
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy⟩ := hback (mem_range_self x)
    exact ⟨y, e.eq_symm_apply.mp hy⟩
  have fixed_core : e ∘ core d roots = core d roots := by
    refine (e.continuous.comp (continuous_core d roots)).ext_on hd
      (continuous_core d roots) ?_
    rintro _ ⟨n, rfl⟩
    simpa using congrFun (fixed n) (roots n)
  apply Homeomorph.ext
  intro z
  rcases core_or_leaf z with ⟨x, rfl⟩ | ⟨n, t, rfl⟩
  · exact congrFun fixed_core x
  · exact congrFun (fixed n) t

/-- Attaching the marked railway spaces gives the witness for TBE-OP-11593. -/
public theorem exists_attachment : FrontierMined.PolishObstructionRowMUA11593 := by
  obtain ⟨d, hd⟩ := exists_dense_seq unitInterval
  have : PolishSpace T := by
    have : SecondCountableTopology T := UniformSpace.secondCountable_of_separable _
    exact ⟨⟩
  have := polishSpace d roots
  exact ⟨Space d roots, inferInstance, inferInstance, inferInstance,
    fun h ↦ unitInterval_not_punctiform ((punctiform_iff d roots).mp h).1,
    (fixedPointProperty_iff d roots).mpr unitInterval_fixedPointProperty,
    nowhere_of_dense d roots hd, rigid hd⟩

end

end TopologyByExample.OpenProblems.Resolved.RailwayIntervalAttachment
