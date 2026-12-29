/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Projection
public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Critical

/-!
# Lifting connectedness from countable projections

Suppose two open sets separate a dense subset. Changing a single
noncritical coordinate preserves the closure of the first side,
since a change into the complement of that closure could be
approximated by one into the second side. Thus two points from
opposite sides cannot have the same first coordinate and agree on
all critical coordinates. A projection retaining those coordinates
still separates the set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace


variable {I X : Type} [TopologicalSpace X] {U V : Set (X × (I → ℝ))}

private theorem alter_closure [DecidableEq I] (hu : IsOpen U) (ha : Dense (U ∪ V))
    {i : I} (hi : i ∉ critical U V) (r : ℝ) :
    closure U ⊆ alter i r ⁻¹' closure U := by
  refine closure_minimal ?_ (isClosed_closure.preimage (alter_cont i r))
  intro p hp
  refine mem_closure_iff.mpr fun W hw hwp ↦ ?_
  have he (q : X × (I → ℝ)) (s : ℝ) : alter i (q.2 i) (alter i s q) = q := by
    simp only [alter,update_idem,update_eq_self]
  obtain ⟨q,hq,hqw,hqu⟩ := ha.exists_mem_open
    (hw.inter (hu.preimage (alter_cont i (p.2 i))))
    ⟨alter i r p,hwp,show alter i (p.2 i) (alter i r p) ∈ U by rwa [he]⟩
  rcases hq with h | h
  · exact ⟨q,hqw,h⟩
  exact (hi ⟨alter i (p.2 i) q,hqu,q.2 i,by rwa [he]⟩).elim

private theorem match_finite [DecidableEq I] (hu : IsOpen U) (ha : Dense (U ∪ V))
    {p q : X × (I → ℝ)} (hp : p ∈ U) (he : p.1 = q.1)
    (hi : EqOn p.2 q.2 (critical U V)) (F : Finset I) :
    ∃ z ∈ closure U, z.1 = q.1 ∧ EqOn z.2 q.2 (critical U V ∪ ↑F) := by
  induction F using Finset.induction_on with
  | empty => exact ⟨p,subset_closure hp,he,by simpa⟩
  | @insert i F _ ih =>
    obtain ⟨z,hz,hx,he'⟩ := ih
    have h : alter i (q.2 i) z ∈ closure U := by
      by_cases hi' : i ∈ critical U V
      · rw [← he' (Or.inl hi')]
        simpa only [alter,update_eq_self]
      exact alter_closure hu ha hi' _ hz
    refine ⟨_,h,hx,?_⟩
    intro j hj
    by_cases hij : j = i
    · subst j
      exact update_self ..
    simp only [alter,update_of_ne hij]
    exact he' (hj.imp id fun h ↦ (Finset.mem_insert.mp h).resolve_left hij)

private theorem disjoint_images [DecidableEq I] (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (ha : Dense (U ∪ V))
    {σ : ℕ → I} (hs : critical U V ⊆ range σ) :
    Disjoint (restrictTo σ '' U) (restrictTo σ '' V) := by
  rw [disjoint_left]
  rintro _ ⟨p,hp,rfl⟩ ⟨q,hq,he⟩
  have hfirst := congrArg Prod.fst he.symm
  have hi : EqOn p.2 q.2 (critical U V) := by
    intro i hi
    obtain ⟨n,rfl⟩ := hs hi
    exact congrFun (congrArg Prod.snd he.symm) n
  have ho : IsOpen ((fun y ↦ (q.1,y)) ⁻¹' V) :=
    hv.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨F,W,hw,hf⟩ := isOpen_pi_iff.mp ho q.2 hq
  obtain ⟨z,hz,hx,he'⟩ := match_finite hu ha hp
    hfirst hi F
  have hz' : (q.1,z.2) ∈ V := hf fun i h ↦ by rw [he' (Or.inr h)]; exact (hw i h).2
  rw [← hx] at hz'
  exact disjoint_left.mp (hd.closure_left hv) hz hz'

theorem connected_of_restrictTo [SeparableSpace X] [Infinite I] {A : Set (X × (I → ℝ))}
    (ha : Dense A) (hc : ∀ σ, Injective σ → IsPreconnected (restrictTo σ '' A)) :
    IsPreconnected A := by
  classical
  rintro U V hu hv hcov ⟨x,hx,hxu⟩ ⟨y,hy,hyv⟩
  by_contra hn
  have hd : Disjoint U V := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨p,hp,hu,hv⟩ := ha.exists_mem_open (hu.inter hv) ⟨z,hz,hz'⟩
    exact hn ⟨p,hp,hu,hv⟩
  obtain ⟨σ,hσ,hs⟩ := cover_countable (countable_critical hu hv hd)
  obtain ⟨_,_,h₁,h₂⟩ := hc σ hσ _ _ (restrictTo_open hσ _ hu) (restrictTo_open hσ _ hv)
    (by rw [← image_union]; exact image_mono hcov)
    ⟨_,mem_image_of_mem _ hx,mem_image_of_mem _ hxu⟩
    ⟨_,mem_image_of_mem _ hy,mem_image_of_mem _ hyv⟩
  exact disjoint_left.mp (disjoint_images hu hv hd (ha.mono hcov) hs) h₁ h₂

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
