/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendroidTrees.Retractions
public import TopologyByExample.Theorems.DendriteWeak
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# Maps through dendroids

Trim small tree retractions to obtain nullhomotopic approximations of the identity
missing all endpoints. Precomposition and postcomposition transfer the approximation
to every map factoring through a dendroid, even for arbitrary source and target spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Dendroids

open scoped unitInterval

/-- A fine cover with a compact connected core in each member.
The cores witness every contact between members of the cover. -/
theorem core_cover {X : Type} [MetricSpace X] (hX : Dendroid X) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (ι : Type) (_ : Finite ι) (P D : ι → Set X), DendroidTrees.CoreCover P D δ := by
  have : CompactSpace X := hX.1.1.2.1
  obtain ⟨ι, hι, F, hf, hc, hm, ht⟩ := DendroidTrees.fine_orderTwo hX hδ
  have hcov (x : X) : ∃ i, x ∈ F i := by
    obtain ⟨i, hi⟩ := hc x
    exact ⟨i, interior_subset hi⟩
  exact DendroidTrees.cores_of_components F hf hcov hm
    (DendroidTrees.tree_of_orderTwo hX hf hc ht)

/-- Arbitrarily small nullhomotopic retractions avoiding every endpoint simultaneously. -/
theorem avoid_endpoints {X : Type} [MetricSpace X] (hX : Dendroid X) {ε : ℝ} (he : 0 < ε) :
    ∃ f : C(X, X), (∀ x, f (f x) = f x) ∧ (∀ x, dist x (f x) < ε) ∧
      f.Nullhomotopic ∧ ∀ x, ¬IsEnd (f x) := by
  have : Nontrivial X := hX.1.1.1
  obtain ⟨f, hf, hd, hn, hb⟩ := twoBranches_retraction
    (DendroidTrees.small_retraction hX) he
  exact ⟨f, hf, hd, hn, fun x he ↦ (end_iff_no_branches hX _).mp he (hb x)⟩

variable {X : Type} [TopologicalSpace X] {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]

/-- A dendroid has covering dimension at most one, independently of
the choice of compatible metric. -/
theorem covering_dimension (hX : Dendroid X) : DimAtMostOneSpace X := by
  have : MetrizableSpace X := hX.1.2
  let := metrizableSpaceMetric X
  exact DendroidTrees.dimension hX

/-- The identity of a dendroid is a limit of nullhomotopic retractions. -/
theorem id_mem_closure (hX : Dendroid X) :
    ContinuousMap.id X ∈ closure {f : C(X, X) | f.Nullhomotopic ∧ ∀ x, f (f x) = f x} := by
  have : Nontrivial X := hX.1.1.1
  have : CompactSpace X := hX.1.1.2.1
  have : MetrizableSpace X := hX.1.2
  let := metrizableSpaceMetric X
  refine Metric.mem_closure_iff.mpr fun ε he ↦ ?_
  obtain ⟨f, hf, hd, hn, -⟩ := avoid_endpoints hX (half_pos he)
  exact ⟨f, ⟨hn, hf⟩, lt_of_le_of_lt (ContinuousMap.dist_le_iff_of_nonempty.mpr
    fun x ↦ (hd x).le) (half_lt_self he)⟩

/-- Maps through a dendroid belong to the compact-open closure of the nullhomotopic maps. -/
theorem comp_mem_closure (hX : Dendroid X) (g : C(Y, X)) (f : C(X, Z)) :
    f.comp g ∈ closure {k : C(Y, Z) | k.Nullhomotopic} := by
  have hc : Continuous (fun r : C(X, X) ↦ f.comp (r.comp g)) :=
    (ContinuousMap.continuous_postcomp f).comp (ContinuousMap.continuous_precomp g)
  exact (show MapsTo (fun r : C(X, X) ↦ f.comp (r.comp g))
    {r | r.Nullhomotopic ∧ ∀ x, r (r x) = r x} {k | k.Nullhomotopic} from
    fun _ h ↦ (h.1.comp_left g).comp_right f).closure hc (id_mem_closure hX)

/-- A map through a dendroid is nullhomotopic if its homotopy class is a neighbourhood. -/
theorem nullhomotopic_of_nhds (hX : Dendroid X) (g : C(Y, X)) (f : C(X, Z))
    (ho : {k : C(Y, Z) | (f.comp g).Homotopic k} ∈ 𝓝 (f.comp g)) :
    (f.comp g).Nullhomotopic := by
  obtain ⟨k, hk, z, hz⟩ := mem_closure_iff_nhds.mp (comp_mem_closure hX g f) _ ho
  exact ⟨z, ContinuousMap.Homotopic.trans hk hz⟩

/-- All dendroids are weakly contractible. -/
theorem weakContractible (hX : Dendroid X) : LocalHomotopy.WeakContractible X := by
  have : MetrizableSpace X := hX.1.2
  let := metrizableSpaceMetric X
  have : Nontrivial X := hX.1.1.1
  have : ArcConnectedSpace X := hX.2.1
  have : PathConnectedSpace X := ⟨inferInstance, PathPreconnectedSpace.joined⟩
  exact PolishSpaces.weakContractible_of_no_circle
    (DendroidTrees.hereditary hX).noSimpleClosedCurve

end TopologyByExample.Dendroids
