/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionCollapseGraph

/-!
# Certificates for collapses to a graph

A certificate lists each free face and the vertex of its unique proper coface outside that
face. The checker tests the single-vertex extensions at every step and the absence of
three-vertex faces at the end. This avoids enumerating arbitrary sets of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Finset Topology TopologyByExample

namespace PreAbstractSimplicialComplex

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

instance (K : PreAbstractSimplicialComplex ι) [DecidablePred (· ∈ K)] (s : Finset ι) :
    DecidablePred (· ∈ K.deleteStar s) :=
  fun t ↦ decidable_of_iff (t ∈ K ∧ ¬ s ⊆ t) mem_deleteStar.symm

/-- A candidate elementary collapse leaves the vertices unchanged and passes the
unique-insert test for a free face. -/
def ValidCollapseStep (K : PreAbstractSimplicialComplex ι) (s : Finset ι) (v : ι) : Prop :=
  1 < s.card ∧ s ∈ K ∧ v ∉ s ∧ insert v s ∈ K ∧
    ∀ a, a ∉ s → insert a s ∈ K → a = v

instance (K : PreAbstractSimplicialComplex ι) [DecidablePred (· ∈ K)] (s : Finset ι) (v : ι) :
    Decidable (K.ValidCollapseStep s v) := by
  unfold ValidCollapseStep
  infer_instance

/-- Apply the indicated deletions, retaining a subcomplex at every step. -/
def collapseResult : List (Finset ι × ι) → PreAbstractSimplicialComplex ι →
    PreAbstractSimplicialComplex ι
  | [], K => K
  | (s, _) :: steps, K => collapseResult steps (K.deleteStar s)

/-- A graph complex is detected by the absence of every triple of distinct vertices. -/
def HasNoTriangleFaces (K : PreAbstractSimplicialComplex ι) : Prop :=
  ∀ a b c : ι, a ≠ b → a ≠ c → b ≠ c → {a, b, c} ∉ K

instance (K : PreAbstractSimplicialComplex ι) [DecidablePred (· ∈ K)] :
    Decidable K.HasNoTriangleFaces := by
  unfold HasNoTriangleFaces
  infer_instance

/-- Check a finite list of collapses and the dimension bound on the resulting complex. -/
def IsGraphCollapse : List (Finset ι × ι) → PreAbstractSimplicialComplex ι → Prop
  | [], K => K.HasNoTriangleFaces
  | (s, v) :: steps, K => K.ValidCollapseStep s v ∧ IsGraphCollapse steps (K.deleteStar s)

instance instDecidableIsGraphCollapse (steps : List (Finset ι × ι))
    (K : PreAbstractSimplicialComplex ι) [DecidablePred (· ∈ K)] :
    Decidable (IsGraphCollapse steps K) := by
  cases steps with
  | nil => exact inferInstanceAs (Decidable K.HasNoTriangleFaces)
  | cons step rest =>
    letI := instDecidableIsGraphCollapse rest (K.deleteStar step.1)
    exact inferInstanceAs
      (Decidable (K.ValidCollapseStep step.1 step.2 ∧ IsGraphCollapse rest (K.deleteStar step.1)))

omit [Fintype ι] in
/-- A graph collapse certificate proves a sequence of elementary collapses, retention of
singleton faces, and the dimension bound. -/
theorem IsGraphCollapse.spec {steps : List (Finset ι × ι)} {K : PreAbstractSimplicialComplex ι}
    (h : IsGraphCollapse steps K) (hs : ∀ a : ι, {a} ∈ K) :
    Relation.ReflTransGen ElementaryCollapse K (collapseResult steps K) ∧
      (∀ a : ι, {a} ∈ collapseResult steps K) ∧
      ∀ t ∈ collapseResult steps K, (t : Finset ι).card ≤ 2 := by
  induction steps generalizing K with
  | nil =>
    change Relation.ReflTransGen ElementaryCollapse K K ∧
      (∀ a : ι, {a} ∈ K) ∧ ∀ t ∈ K, (t : Finset ι).card ≤ 2
    refine ⟨.refl, hs, fun t ht ↦ le_of_not_gt fun hc ↦ ?_⟩
    obtain ⟨a, ha, b, hb, c, hc', hab, hac, hbc⟩ := Finset.two_lt_card.mp hc
    exact (show K.HasNoTriangleFaces from h) a b c hab hac hbc
      ((K.isRelLowerSet_faces ht).2 (by simp [Finset.insert_subset_iff, ha, hb, hc'])
        (Finset.insert_nonempty _ _))
  | cons step steps ih =>
    obtain ⟨s, v⟩ := step
    obtain ⟨⟨hcard, hface, hv, hcoface, hunique⟩, htail⟩ := h
    have hsingles (a : ι) : {a} ∈ K.deleteStar s := by
      rw [mem_deleteStar]
      exact ⟨hs a, fun hsub ↦ (not_le_of_gt hcard)
        (Finset.card_singleton a ▸ Finset.card_le_card hsub)⟩
    obtain ⟨ihsteps, hfinal⟩ := ih htail hsingles
    exact ⟨(Relation.ReflTransGen.single ⟨s, v,
      freeFace_of_unique_insert hface hv hcoface hunique, rfl⟩).trans ihsteps, hfinal⟩

end PreAbstractSimplicialComplex

namespace TopologyByExample.McCord

open PreAbstractSimplicialComplex

variable {α : Type*} [PartialOrder α] [Fintype α] [DecidableEq α]

instance [DecidableLE α] : DecidablePred (· ∈ orderComplex α) := fun s ↦
  decidable_of_iff (s.Nonempty ∧ ∀ a ∈ s, ∀ b ∈ s, a ≤ b ∨ b ≤ a) mem_orderComplex.symm

/-- A connected finite poset with a valid graph collapse certificate is aspherical, with a free
fundamental group of the residual graph's rank. -/
theorem asphericalSpace_and_freeGroup_of_collapseCertificate
    [PathConnectedSpace (WithUpperSet α)] {steps : List (Finset α × α)}
    (h : IsGraphCollapse steps (orderComplex α)) :
    AsphericalSpace (WithUpperSet α) ∧ ∀ x : WithUpperSet α,
      let G := (collapseResult steps (orderComplex α)).faceGraph
      Nonempty (FundamentalGroup (WithUpperSet α) x ≃*
        FreeGroup (Fin (Fintype.card G.E + 1 - Fintype.card G.V))) := by
  have hs (a : α) : {a} ∈ orderComplex α := by simp
  obtain ⟨hsteps, hvertices, hdim⟩ := h.spec hs
  exact asphericalSpace_and_freeGroup_of_collapses hsteps hvertices hdim

omit [Fintype α] [DecidableEq α] in
/-- A rooted spanning tree in the comparability graph proves path connectedness. -/
theorem pathConnectedSpace_of_comparability_tree [Finite α] (root : α) (parent : α → α)
    (level : α → ℕ) (h : ∀ a ≠ root,
      level (parent a) < level a ∧ (a ≤ parent a ∨ parent a ≤ a)) :
    PathConnectedSpace (WithUpperSet α) := by
  classical
  let : Fintype α := Fintype.ofFinite α
  have hreach (a : α) : Joined (Realization.vertex a) (Realization.vertex root) := by
    induction a using (measure level).wf.induction with
    | h a ih =>
      by_cases ha : a = root
      · subst a
        exact Joined.refl _
      · have hstep : Joined (Realization.vertex a) (Realization.vertex (parent a)) :=
          (h a ha).2.elim Realization.joined_vertex_vertex_of_le
            (fun e ↦ (Realization.joined_vertex_vertex_of_le e).symm)
        exact hstep.trans (ih (parent a) (h a ha).1)
  refine ⟨⟨WithUpperSet.toUpperSet root⟩, fun a b ↦ ?_⟩
  obtain ⟨a, rfl⟩ := WithUpperSet.toUpperSet.surjective a
  obtain ⟨b, rfl⟩ := WithUpperSet.toUpperSet.surjective b
  simpa only [Realization.comparison_vertex] using
    (((hreach a).trans (hreach b).symm).map Realization.comparison.continuous)

end TopologyByExample.McCord

assert_standard_axioms TopologyByExample.McCord.asphericalSpace_and_freeGroup_of_collapseCertificate
