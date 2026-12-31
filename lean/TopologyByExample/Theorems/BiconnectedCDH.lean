/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThinCDH
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.BiconnectedObstructions
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Compact open bases and the hyperconnected alternative

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThinCDH

noncomputable section

variable {X : Type*} [TopologicalSpace X]
  [BiconnectedSpace X] [CountableDenseHomogeneousSpace X]

/-- Both dense sets in a resolution would have to be nondegenerate
and preconnected. -/
theorem not_resolvable [PreirreducibleSpace X] [Nontrivial X] :
    ¬ ResolvableSpace X := by
  rintro ⟨A, B, ha, hb, hd⟩
  exact (BiconnectedSpace.subsingleton_or_subsingleton
    (isPreconnected_of_dense_of_preirreducible ha)
    (isPreconnected_of_dense_of_preirreducible hb) hd).elim (many ha) (many hb)

variable [LocallyConnectedSpace X]

/-- Points outside a nondegenerate closed connected set are isolated.
An isolated point then forces a basis of compact open sets. -/
theorem hyper (hp : ¬ PrespectralSpace X) : PreirreducibleSpace X := by
  classical
  have hnt : Nontrivial X := by
    by_contra! h
    apply hp
    exact PrespectralSpace.of_isTopologicalBasis isTopologicalBasis_opens fun U _ ↦
      (Set.toFinite U).isCompact
  have outer {F : Set X} (hF : IsClosed F) (hq : IsPreconnected F)
      (hn : ¬ F.Subsingleton) {x : X} (hx : x ∉ F) : IsOpen ({x} : Set X) := by
    let C := connectedComponentIn Fᶜ x
    have hcp : IsPreconnected Cᶜ := isPreconnected_compl_connectedComponentIn_compl hq hx
    have hs : F ⊆ Cᶜ := fun y hy h ↦ connectedComponentIn_subset Fᶜ x h hy
    have hsub : C.Subsingleton := (BiconnectedSpace.partition_subsingleton C Cᶜ
      isPreconnected_connectedComponentIn hcp disjoint_compl_right
        (union_compl_self _)).resolve_right
        (fun h ↦ hn (h.anti hs))
    rw [← hsub.eq_singleton_of_mem (show x ∈ C from mem_connectedComponentIn hx)]
    exact hF.isOpen_compl.connectedComponentIn
  have hits {p z : X} (hpo : ¬ IsOpen ({p} : Set X)) (hzo : IsOpen ({z} : Set X)) :
      p ∈ closure ({z} : Set X) := by
    by_contra h
    refine hpo (outer isClosed_closure isPreconnected_singleton.closure ?_ h)
    intro hz
    have he := hz.eq_singleton_of_mem (subset_closure (mem_singleton z))
    have hc : IsClosed ({z} : Set X) := closure_eq_iff_isClosed.mp he
    have hu := (isClopen_iff.mp ⟨hc, hzo⟩).resolve_left (singleton_nonempty z).ne_empty
    exact h (subset_closure (hu.symm ▸ mem_univ p))
  have hi (z : X) : ¬ IsOpen ({z} : Set X) := by
    intro hz
    have hnd : ¬Dense ({z} : Set X) := fun h ↦ many h subsingleton_singleton
    obtain ⟨w, hw⟩ := not_forall.mp (show ¬ ∀ w, w ∈ closure ({z} : Set X) from hnd)
    have hwo : IsOpen ({w} : Set X) := by_contra fun h ↦ hw (hits h hz)
    have uniq (p q : X) (hpo : ¬ IsOpen ({p} : Set X)) (hqo : ¬ IsOpen ({q} : Set X)) :
        p = q := by
      by_contra h
      have hpz : p ≠ z := fun e ↦ hpo (e.symm ▸ hz)
      have hqw : q ≠ w := fun e ↦ hqo (e.symm ▸ hwo)
      have hzw : z ≠ w := fun e ↦ hw (subset_closure e.symm)
      have pair {a b : X} (ha : ¬ IsOpen ({a} : Set X)) (hb : IsOpen ({b} : Set X)) :
          IsPreconnected ({a, b} : Set X) :=
        isPreconnected_singleton.subset_closure (subset_insert _ _)
          (insert_subset (hits ha hb) subset_closure)
      have hs : Disjoint ({p, z} : Set X) {q, w} := by
        have h₁ : p ≠ w := fun e ↦ hpo (e.symm ▸ hwo)
        have h₂ : z ≠ q := fun e ↦ hqo (e ▸ hz)
        exact disjoint_left.mpr fun _ h₃ h₄ ↦ h₃.elim
          (fun h₅ ↦ h₄.elim (fun h₆ ↦ h (h₅.symm.trans h₆)) (fun h₆ ↦ h₁ (h₅.symm.trans h₆)))
          (fun h₅ ↦ h₄.elim (fun h₆ ↦ h₂ (h₅.symm.trans h₆)) (fun h₆ ↦ hzw (h₅.symm.trans h₆)))
      exact (BiconnectedSpace.subsingleton_or_subsingleton (pair hpo hz) (pair hqo hwo) hs).elim
        (fun h ↦ hpz (h (mem_insert _ _) (mem_insert_of_mem _ rfl)))
        (fun h ↦ hqw (h (mem_insert _ _) (mem_insert_of_mem _ rfl)))
    apply hp
    constructor
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    intro p U hu ho
    by_cases hpo : IsOpen ({p} : Set X)
    · exact ⟨{p}, ⟨hpo, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hu⟩
    have full (V : Set X) (hv : IsOpen V) (hv' : p ∈ V) : Set.univ ⊆ V := by
      intro q _
      by_cases hqo : IsOpen ({q} : Set X)
      · obtain ⟨_, h, rfl⟩ := mem_closure_iff.mp (hits hpo hqo) V hv hv'
        exact h
      exact uniq p q hpo hqo ▸ hv'
    refine ⟨Set.univ, ⟨isOpen_univ, isCompact_of_finite_subcover ?_⟩, trivial, full U ho hu⟩
    intro ι A hA ha
    obtain ⟨i, hi⟩ := mem_iUnion.mp (ha (mem_univ p))
    exact ⟨{i}, fun _ hx ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, full _ (hA i) hi hx⟩⟩
  have irr : PreirreducibleSpace X := by
    refine ⟨fun U V ho hv ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
    let C := connectedComponentIn U x
    have hx' : x ∈ C := mem_connectedComponentIn hx
    have hno : ¬(closure C).Subsingleton := by
      intro h
      exact hi x ((h.anti subset_closure).eq_singleton_of_mem hx' ▸
        (show IsOpen C from ho.connectedComponentIn))
    have hy' : y ∈ closure C := by_contra fun h ↦ hi y
      (outer isClosed_closure isPreconnected_connectedComponentIn.closure hno h)
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy' V hv hy
    exact ⟨z, trivial, connectedComponentIn_subset U x hz', hz⟩
  exact irr

/-- Limit point compactness suffices, without any separation axiom. -/
theorem compact_open [CountablyTightSpace X]
    (hc : ∀ S : Set X, S.Infinite → ∃ x, AccPt x (𝓟 S)) : PrespectralSpace X := by
  by_contra hp
  have : Nontrivial X := by
    by_contra! h
    exact hp (PrespectralSpace.of_isTopologicalBasis isTopologicalBasis_opens
      fun U _ ↦ (Set.toFinite U).isCompact)
  have := hyper hp
  exact not_resolvable (resolvable hc).resolvable

end

end TopologyByExample.ThinCDH
