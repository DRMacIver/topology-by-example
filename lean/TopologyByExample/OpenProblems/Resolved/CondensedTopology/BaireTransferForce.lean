/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Combine
public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Statements about an intermediate model of an iteration

A first-order statement about the generic filter of an iteration and finitely many sets of an
intermediate extension is decided by the conditions of the filter: if it holds, then some condition
of the filter ensures it for every generic filter with the same intermediate stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel TreePoset

variable {M : CTM.{u}} {B : Book M} {α γ : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A statement about the generic filter and finitely many sets of an intermediate extension is
ensured by a condition of the filter. -/
theorem exists_condition (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α)
    (hG : IsGeneric (B.poset hα) G)
    {T : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop} (hT : Uniform T)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ B.ext γ (B.res G γ))
    (h : @T (B.ext α G) (ext_model hα hG) (envCons (B.gset α G) (envOfList l))) :
    ∃ q ∈ G, ∀ G' (hG' : IsGeneric (B.poset hα) G'), q ∈ G' → B.res G' γ = B.res G γ →
      @T (B.ext α G') (ext_model hα hG') (envCons (B.gset α G') (envOfList l)) := by
  classical
  obtain ⟨φ, hφ⟩ := hT
  have hex (x : ZFSet.{u}) (hx : x ∈ l) : ∃ τ ∈ M.carrier, IsName (fsDomain M.carrier γ) τ ∧
      val (B.res G γ) τ = x := hl x hx
  choose! f hfM hfN hfv using hex
  have hname (x) (hx : x ∈ l) : IsName (B.poset hα).P (f x) :=
    isName_of_subset (domain_mono hα hγ hs) (hfN x hx)
  let ν : ℕ → ZFSet.{u} := envCons (gDot (B.poset hα).P (B.poset hα).one) (envOfList (l.map f))
  have hall {Q : ZFSet.{u} → Prop} (h0 : Q ∅) (l : List ZFSet.{u}) (h : ∀ x ∈ l, Q x) :
      ∀ i, Q (envOfList l i) := by
    induction l with
    | nil => exact fun _ ↦ h0
    | cons x l ih =>
      rw [envOfList_cons]
      rintro (_ | i)
      · exact h x (.head _)
      exact ih (fun y hy ↦ h y (.tail _ hy)) i
  have hν (i : ℕ) : ν i ∈ M.carrier ∧ IsName (B.poset hα).P (ν i) := by
    rcases i with _ | i
    · exact ⟨gDot_mem _, isName_gDot (B.poset hα).one_mem_P⟩
    refine hall (Q := fun τ ↦ τ ∈ M.carrier ∧ IsName (B.poset hα).P τ)
      ⟨empty_mem _, isName_empty _⟩ _ (fun y hy ↦ ?_) i
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    exact ⟨hfM x hx, hname x hx⟩
  have hval (G') (hG' : IsGeneric (B.poset hα) G') (hr : B.res G' γ = B.res G γ) :
      val G' ∘ ν = envCons (B.gset α G') (envOfList l) := by
    have h1 : val G' ∘ envOfList (l.map f) = envOfList l := by
      rw [val_comp_envOfList, List.map_map]
      congr 1
      conv_rhs => rw [← List.map_id l]
      refine List.map_congr_left fun x hx ↦ ?_
      exact (val_eq_of_inter_eq (Pβ := fsDomain M.carrier γ) hr (hfN x hx)).trans (hfv x hx)
    funext i
    rcases i with _ | i
    · exact val_gDot hG'.toIsFilter
    exact congrFun h1 i
  have key (G') (hG' : IsGeneric (B.poset hα) G') (hr : B.res G' γ = B.res G γ) :
      Realize (B.ext α G') φ (val G' ∘ ν) ↔
        @T (B.ext α G') (ext_model hα hG') (envCons (B.gset α G') (envOfList l)) := by
    have := ext_model hα hG'
    rw [← hval G' hG' hr]
    exact hφ _ _ fun i ↦ ⟨_, (hν i).1, (hν i).2, rfl⟩
  obtain ⟨p, hp, hpf⟩ := (truth_lemma hG φ (fun i ↦ (hν i).1) fun i ↦ (hν i).2).mp
    ((key G hG rfl).mpr h)
  exact ⟨p, hp, fun G' hG' hpG hr ↦ (key G' hG' hr).mp
    ((truth_lemma hG' φ (fun i ↦ (hν i).1) fun i ↦ (hν i).2).mpr ⟨p, hpG, hpf⟩)⟩

assert_standard_axioms exists_condition

end TopologyByExample.Forcing.Book
