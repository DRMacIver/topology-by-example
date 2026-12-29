/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Tactic

/-!
# Closed embeddings via ultrafilter limits

Inside a compact group close a subgroup under sequential limits along
one fixed free ultrafilter. This produces a countably compact subgroup.
If the intersection of these subgroups is just the original group, its
diagonal is closed in their product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactHulls

/-- Ultrafilters on the natural numbers containing all cofinite sets. -/
abbrev Free := {p : Ultrafilter ℕ // (p : Filter ℕ) ≤ cofinite}

/-- One fixed free ultrafilter to use as a projection index. -/
def regularChoice : Free := ⟨hyperfilter ℕ, hyperfilter_le_cofinite⟩

/-- Closure under limits along p of sequences, allowing arbitrary iteration. -/
inductive Hull {X : Type} [TopologicalSpace X] (p : Free) (A : Set X) : X → Prop where
  | base {x} : x ∈ A → Hull p A x
  | step (u : ℕ → X) {x} : (∀ n, Hull p A (u n)) →
    Tendsto u (p.val : Filter ℕ) (𝓝 x) → Hull p A x

/-- The intersection over all free ultrafilters introduces no new points. -/
def Exact {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ x, (∀ p, Hull p A x) → x ∈ A

theorem Hull.image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {p : Free} {A : Set X} {B : Set Y} {x : X} (hx : Hull p A x)
    {f : X → Y} (hf : Continuous f) (hs : MapsTo f A B) : Hull p B (f x) := by
  induction hx with
  | base h => exact .base (hs h)
  | step u _ h ih => exact .step (f ∘ u) ih ((hf.tendsto _).comp h)

variable {K : Type} [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K]

/-- The subgroup obtained by closing under limits along one ultrafilter. -/
def enlarged (p : Free) (A : Subgroup K) : Subgroup K where
  carrier := {x | Hull p (A : Set K) x}
  one_mem' := .base A.one_mem
  inv_mem' := fun {_} hx ↦ Hull.image hx continuous_inv (fun _ h ↦ A.inv_mem h)
  mul_mem' := by
    intro x y hx hy
    change Hull p (A : Set K) (x * y)
    change Hull p (A : Set K) x at hx
    induction hx with
    | base h => exact Hull.image hy (continuous_const.mul continuous_id) (fun _ ↦ A.mul_mem h)
    | step u _ h ih =>
      exact .step (fun n ↦ u n * y) ih (h.mul tendsto_const_nhds)

variable [T2Space K] [CompactSpace K]

omit [T2Space K] in
theorem compact_enlarged (p : Free) (A : Subgroup K) :
    CountablyCompactSpace (enlarged p A) := by
  refine isCountablyCompact_univ_iff.mp (isCountablyCompact_iff_seq_clusterPt.mpr fun u _ ↦ ?_)
  let v := fun n ↦ (u n).val
  let x := (p.val.map v).lim
  have hx : Tendsto v (p.val : Filter ℕ) (𝓝 x) := (p.val.map v).le_nhds_lim
  have h : Hull p (A : Set K) x := .step v (fun n ↦ (u n).property) hx
  refine ⟨⟨x, h⟩, trivial, IsInducing.subtypeVal.mapClusterPt_iff.mp ?_⟩
  rw [mapClusterPt_iff_frequently]
  intro U hu
  have he : ∀ᶠ n in (p.val : Filter ℕ), v n ∈ U := hx hu
  exact he.frequently.filter_mono (by rw [← Nat.cofinite_eq_atTop]; exact p.property)

theorem Exact.classS {G : Type} [CommGroup G] [TopologicalSpace G]
    {e : G →* K} (h : Exact (range e)) (he : IsEmbedding e) :
    Opit2Ch38To55.IsInClassSAbelian G := by
  let C (p : Free) := ↥(enlarged p e.range)
  let π (p : Free) : G →* (enlarged p e.range) :=
    e.codRestrict _ fun x ↦ Hull.base (show e x ∈ e.range from ⟨x, rfl⟩)
  let d : G →* (∀ p, C p) := MonoidHom.pi π
  have hd : Continuous d :=
    continuous_pi fun _ ↦ he.continuous.subtype_mk _
  let a (p : Free) (x : ∀ i, C i) := (x p).val
  have ha (p : Free) : Continuous (a p) := continuous_subtypeVal.comp (continuous_apply p)
  refine ⟨Free, C, _, _, fun p ↦ ⟨inferInstance, inferInstance, compact_enlarged _ _⟩,
    d, IsEmbedding.of_comp hd (ha regularChoice) he, ?_⟩
  apply isClosed_of_closure_subset
  intro x hx
  have eq (p : Free) : a regularChoice x = a p x :=
    closure_minimal (s := range d) (by rintro _ ⟨g, rfl⟩; rfl)
      (isClosed_eq (ha regularChoice) (ha p)) hx
  obtain ⟨g, hg⟩ := h (a regularChoice x) (fun p ↦ by rw [eq p]; exact (x p).property)
  exact ⟨g, funext fun p ↦ Subtype.ext (hg.trans (eq p))⟩

end TopologyByExample.OpenProblems.Resolved.CompactHulls
