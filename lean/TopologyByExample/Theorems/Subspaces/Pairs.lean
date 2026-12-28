/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Subspaces.SupportCones
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Subspaces.FiniteCuts

/-!
# Normal subspaces with singleton and pair supports

Consider a family of nonempty sets, topologized by their characteristic
functions. Suppose it contains the singletons and pairs occurring in its
members. If the family is normal, every subspace is ultraparacompact.
Indeed, separating two sets of singletons gives an orientation of the
corresponding cut of the graph of pairs with finite outdegree. Thus the
coordinates admit an ordering with finitely many earlier neighbours per
coordinate, and finite initial segments give disjoint refinements.

In particular deleting the empty support from an adequate compactum
cannot yield a Dowker space. The argument allows noncompact coordinate
cylinders and supports of arbitrary cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {Y Γ : Type*} [TopologicalSpace Y] {e : Y → Γ → Bool}

namespace PairSupports

private def singles (e : Y → Γ → Bool) (s : Set Γ) : Set Y :=
  {y | ∀ i, e y i = true → ∀ j, e y j = true → i ∈ s ∧ i = j}

private theorem clopen (he : Continuous e) (i : Γ) :
    IsClopen {y | e y i = true} :=
  (isClopen_discrete {true}).preimage ((continuous_apply i).comp he)

private theorem closed_singles (he : Continuous e) (s : Set Γ) :
    IsClosed (singles e s) := by
  apply isClosed_of_closure_subset
  intro y hy i hi j hj
  obtain ⟨z, ⟨hzi, hzj⟩, hz⟩ := mem_closure_iff.mp hy _
    ((clopen he i).isOpen.inter (clopen he j).isOpen) ⟨hi, hj⟩
  exact hz i hzi j hzj

-- A neighbourhood of a singleton contains all its pairs apart from
-- finitely many second coordinates.
private theorem exceptions (he : IsInducing e) (s : Set Γ) (U : Set Y)
    (ho : IsOpen U) (hs : singles e s ⊆ U) (i : Γ) :
    ∃ L : Set Γ, L.Finite ∧ (i ∈ s →
      ∀ x : Y, (∀ k, e x k = true ↔ k = i) →
      ∀ j ∉ L, ∀ y, (∀ k, e y k = true ↔ k = i ∨ k = j) → y ∈ U) := by
  by_cases h : i ∈ s ∧ ∃ x, ∀ k, e x k = true ↔ k = i
  · obtain ⟨hi, x, hx⟩ := h
    have hu : x ∈ U := hs fun k hk l hl ↦ by
      rw [(hx k).mp hk, (hx l).mp hl]
      exact ⟨hi, rfl⟩
    obtain ⟨W, hw, rfl⟩ := he.isOpen_iff.mp ho
    obtain ⟨L, V, hv, hsub⟩ := isOpen_pi_iff.mp hw (e x) hu
    refine ⟨L, L.finite_toSet, fun _ _ _ j hj y hy ↦ hsub ?_⟩
    intro k hk
    have hne : k ≠ j := fun hkj ↦ hj (hkj ▸ hk)
    have eq : e y k = e x k := by
      rw [Bool.eq_iff_iff, hy k, hx k, or_iff_left hne]
    rw [eq]
    exact (hv k hk).2
  · exact ⟨∅, finite_empty, fun hi x hx ↦ (h ⟨hi, x, hx⟩).elim⟩

-- Separate the singleton families on the two sides of the cut.
private theorem cut [NormalSpace Y] (he : IsInducing e)
    (hne : ∀ y, ∃ i, e y i = true)
    (hp : ∀ y i j, e y i = true → e y j = true →
      ∃ z, ∀ k, e z k = true ↔ k = i ∨ k = j) (s : Set Γ) :
    ∃ L : Γ → Set Γ, (∀ i, (L i).Finite) ∧
      ∀ y i j, e y i = true → e y j = true → i ∈ s → j ∉ s → j ∈ L i ∨ i ∈ L j := by
  have hd : Disjoint (singles e s) (singles e sᶜ) := by
    refine disjoint_left.mpr fun y hy hy' ↦ ?_
    obtain ⟨i, hi⟩ := hne y
    exact (hy' i hi i hi).1 (hy i hi i hi).1
  obtain ⟨U, V, hu, hv, hU, hV, hd'⟩ := normal_separation
    (closed_singles he.continuous s) (closed_singles he.continuous sᶜ) hd
  choose A ha hA using exceptions he s U hu hU
  choose B hb hB using exceptions he sᶜ V hv hV
  refine ⟨fun i ↦ A i ∪ B i, fun i ↦ (ha i).union (hb i),
    fun y i j hi hj hi' hj' ↦ ?_⟩
  obtain ⟨x, hx⟩ := hp y i i hi hi
  obtain ⟨w, hw⟩ := hp y j j hj hj
  obtain ⟨z, hz⟩ := hp y i j hi hj
  by_contra! h
  exact disjoint_left.mp hd'
    (hA i hi' x (by simpa only [or_self] using hx) j (fun hj ↦ h.1 (.inl hj)) z hz)
    (hB j hj' w (by simpa only [or_self] using hw) i (fun hi ↦ h.2 (.inr hi)) z
      (fun k ↦ (hz k).trans or_comm))

end PairSupports

open PairSupports

variable [NormalSpace Y]

/-- If a normal family of nonempty supports contains all the singletons
and pairs of each of its members, every subspace is ultraparacompact.
Taking `i = j` in the pair hypothesis accounts for singleton supports. -/
theorem ultraparacompact_subspace_of_pairs (he : IsInducing e)
    (hne : ∀ y, ∃ i, e y i = true)
    (hp : ∀ y i j, e y i = true → e y j = true →
      ∃ z, ∀ k, e z k = true ↔ k = i ∨ k = j)
    {Z : Type*} [TopologicalSpace Z] {f : Z → Y} (hf : IsInducing f) :
    UltraparacompactSpace Z := by
  let G (i j) := ∃ y, e y i = true ∧ e y j = true
  have symm : ∀ ⦃i j⦄, G i j → G j i := by
    rintro i j ⟨y, hi, hj⟩
    exact ⟨y, hj, hi⟩
  have hcut (s : Set Γ) : ∃ L : Γ → Set Γ, (∀ i, (L i).Finite) ∧
      ∀ i j, G i j → i ∈ s → j ∉ s → j ∈ L i ∨ i ∈ L j := by
    obtain ⟨L, hl, h⟩ := cut he hne hp s
    refine ⟨L, hl, ?_⟩
    rintro i j ⟨y, hi, hj⟩
    exact h y i j hi hj
  obtain ⟨r, hr, hfin⟩ := wellOrder_of_finite_cuts G symm hcut
  refine ultraparacompact_of_finite_predecessors (he.comp hf) hr fun i ↦ (hfin i).subset ?_
  rintro j ⟨⟨z, hi, hj⟩, h⟩
  exact ⟨⟨f z, hi, hj⟩, h⟩

/-- A normal family of nonempty supports containing all its singletons
and pairs is hereditarily paracompact. -/
theorem hereditarilyParacompact_of_pairs (he : IsInducing e) (hne : ∀ y, ∃ i, e y i = true)
    (hp : ∀ y i j, e y i = true → e y j = true →
      ∃ z, ∀ k, e z k = true ↔ k = i ∨ k = j) :
    HereditarilyParacompactSpace Y := by
  refine ⟨fun S ↦ ?_⟩
  have : UltraparacompactSpace S :=
    ultraparacompact_subspace_of_pairs he hne hp IsInducing.subtypeVal
  have := strong_of_ultra (X := S)
  exact paracompact_of_strong

/-- A normal family of nonempty supports containing all its singletons
and pairs cannot be Dowker. -/
theorem countablyParacompact_of_pairs (he : IsInducing e) (hne : ∀ y, ∃ i, e y i = true)
    (hp : ∀ y i j, e y i = true → e y j = true →
      ∃ z, ∀ k, e z k = true ↔ k = i ∨ k = j) :
    CountablyParacompactSpace Y := by
  have := ultraparacompact_subspace_of_pairs he hne hp (IsInducing.id (X := Y))
  have := strong_of_ultra (X := Y)
  have := paracompact_of_strong (X := Y)
  infer_instance

/-- Deleting the empty support from a hereditary family cannot produce
a Dowker space. This applies in particular to adequate compacta. -/
theorem countablyParacompact_punctured_adequate (K : Set (Γ → Bool))
    (hered : ∀ x ∈ K, ∀ z : Γ → Bool, (∀ i, z i = true → x i = true) → z ∈ K)
    [NormalSpace {x : Γ → Bool // x ∈ K ∧ ∃ i, x i = true}] :
    CountablyParacompactSpace {x : Γ → Bool // x ∈ K ∧ ∃ i, x i = true} := by
  classical
  let S := {x : Γ → Bool | x ∈ K ∧ ∃ i, x i = true}
  refine countablyParacompact_of_pairs (e := fun x : S ↦ x.val)
    IsEmbedding.subtypeVal.toIsInducing (fun x ↦ x.property.2) ?_
  intro x i j hi hj
  let z := fun k ↦ decide (k = i ∨ k = j)
  have hz (k) : z k = true ↔ k = i ∨ k = j := decide_eq_true_iff
  have hK : z ∈ K := by
    apply hered x x.property.1
    intro k h
    rcases (hz k).mp h with rfl | rfl
    · exact hi
    · exact hj
  exact ⟨⟨z, hK, i, (hz i).mpr (.inl rfl)⟩, hz⟩

end TopologyByExample.Subspaces
