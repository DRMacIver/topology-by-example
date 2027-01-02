/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferTrue
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferReal
public import TopologyByExample.Forcing.HechlerSplitting.Twin
public import TopologyByExample.Forcing.Definability.Uniform
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferForce
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Layered orders and iterations of Hechler forcing

Let `W` be an intermediate model of a finite-support iteration of Hechler forcing and consider a
layered order in `W`. The stages of the layered order are matched with later stages of the
iteration, so every generic filter of the iteration above `W` provides stems for all stages and
hence a set of true conditions. The true conditions of a stage belong to the matching model.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book

/-- The stems at the stage `j` read from a set `g` of conditions of an iteration of coded copies of
Hechler forcing. The function `e` gives the matching stage of the iteration. -/
@[expose] def bookStems (C e O g j s : ZFSet.{u}) : Prop :=
  s ∈ natSeqs ∧ ∃ ν ∈ O, (∃ p ∈ g, ZFSet.pair (apply e j) ν ∈ p) ∧
    ZFSet.pair (ZFSet.pair (ZFSet.pair s ∅) ∅) ν ∈ C

/-- Some set of true conditions is disjoint from `D`, as a statement about a transitive model. -/
@[expose] def Misses (V : Set ZFSet.{u}) (g n k₀ C e O i D : ZFSet.{u}) : Prop :=
  ∃ k ∈ V, (∀ x ∈ V, x ∈ k ↔ x ∈ k₀ ∨ x ∈ n ∧ ∃ j ∈ i, ∃ c ∈ k, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ V,
    x = top c j s τ ∧ ObeysStems k (bookStems C e O g j) s τ) ∧ ∀ x ∈ k, x ∉ D

/-- In a transitive model containing the data, the statement speaks about the true conditions. -/
theorem misses_iff {V : Set ZFSet.{u}} [TransitiveModel V] {g n k₀ C e O i D : ZFSet.{u}}
    (hn : n ∈ V) (hk₀ : k₀ ∈ V) : Misses V g n k₀ C e O i D ↔
      ∃ k ∈ V, TrueSet n k₀ (bookStems C e O g) i k ∧ ∀ x ∈ k, x ∉ D := by
  refine exists_congr fun k ↦ and_congr_right fun hk ↦ and_congr_left fun _ ↦ ?_
  have key (x : ZFSet.{u}) (hx : x ∈ V) : (∃ j ∈ i, ∃ c ∈ k, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ V,
      x = top c j s τ ∧ ObeysStems k (bookStems C e O g j) s τ) ↔
        ∃ j ∈ i, ∃ c ∈ k, ∃ s ∈ natSeqs.{u},
        ∃ τ, x = top c j s τ ∧ ObeysStems k (bookStems C e O g j) s τ := by
    refine exists_congr fun j ↦ and_congr_right fun _ ↦ exists_congr fun c ↦ and_congr_right
      fun _ ↦ exists_congr fun s ↦ and_congr_right fun _ ↦ exists_congr fun τ ↦
        ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
    rw [h.1] at hx
    exact (of_pair_mem (of_pair_mem (of_pair_mem hx).2).2).2
  refine ⟨fun h x ↦ ?_, fun h x hx ↦ (h x).trans (or_congr Iff.rfl (and_congr_right fun _ ↦
    (key x hx).symm))⟩
  by_cases hx : x ∈ V
  · exact (h x hx).trans (or_congr Iff.rfl (and_congr_right fun _ ↦ key x hx))
  exact iff_of_false (fun h ↦ hx (trans hk h)) fun h ↦ hx <| h.elim (trans hk₀)
    fun h ↦ trans hn h.1

/-- The set of finite sequences of natural numbers is a term. -/
private theorem term_words : CaptureFormula.Term.{u} fun _ _ _ ↦ natSeqs.{u} := by
  refine CaptureFormula.Term.of_mem (fun _ _ _ _ ↦ natSeqs_mem) ?_
  simp only [mem_finSeqs]
  uform_auto

/-- The statement is given by one formula. -/
theorem uniform_misses : Uniform.{u} fun V _ ρ ↦
    Misses V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  unfold Misses ObeysStems bookStems top snoc
  uform_auto [term_words]

/-- The stems form a definable class in every model containing the data. -/
theorem definable_bookStems {U : Set ZFSet.{u}} [TransitiveModel U] {C e O g : ZFSet.{u}}
    (hC : C ∈ U) (he : e ∈ U) (hO : O ∈ U) (hg : g ∈ U) : Definable2 U (bookStems C e O g) := by
  have hF : natSeqs.{u} ∈ U := natSeqs_mem
  unfold bookStems
  zfdef

/-- The true conditions depend only on the stems at the stages in question. -/
theorem TrueSet.congr {n k₀ i k : ZFSet.{u}} {St St' : ZFSet.{u} → ZFSet.{u} → Prop}
    (hk : TrueSet n k₀ St i k) (h : ∀ j ∈ i, ∀ s ∈ natSeqs.{u}, St j s ↔ St' j s) :
    TrueSet n k₀ St' i k := by
  intro x
  refine (hk x).trans (or_congr Iff.rfl (and_congr_right fun _ ↦ exists_congr fun j ↦
    and_congr_right fun hj ↦ exists_congr fun c ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
      and_congr_right fun hs ↦ exists_congr fun τ ↦ and_congr_right fun _ ↦
        and_congr (h j hj s hs) (forall₂_congr fun v hv ↦ forall₂_congr fun a ha ↦
          imp_congr_right fun _ ↦ imp_congr (h j hj _ (snoc_mem_finSeqs hv ha)) Iff.rfl)))

variable {M : CTM.{u}} {B : Book M} {C α γ e δ i j l n k₀ : ZFSet.{u}} {W F G N : Set ZFSet.{u}}
  [TransitiveModel W] {Q : ForcingPoset W} {L : ZFSet.{u} → ForcingPoset W}

/-- A layered order in the intermediate model `W` of an iteration of coded copies of Hechler
forcing, an adequate set `N`, a filter `k₀` on the first order that is generic over `N`, and a
matching `e` of the stages of the layered order with stages of the iteration after `W`. -/
structure Setting (B : Book M) (C α γ e : ZFSet.{u}) (W F : Set ZFSet.{u}) [TransitiveModel W]
    (Q : ForcingPoset W) (δ : ZFSet.{u}) (L : ZFSet.{u} → ForcingPoset W) (N : Set ZFSet.{u})
    (n k₀ : ZFSet.{u}) : Prop where
  coded : B.IsCoded C
  last : B.Index α
  start : B.Index γ
  sub : γ ⊆ α
  generic : IsGeneric (B.poset start) F
  model : B.ext γ F = W
  e_mem : e ∈ M.carrier
  maps : ∀ j ∈ δ, apply e j ∈ α ∧ γ ⊆ apply e j
  mono : ∀ j ∈ δ, ∀ l ∈ j, apply e l ∈ apply e j
  layers : Layers Q δ L
  length : δ ∈ W
  ordinal : ZFSet.IsOrdinal δ
  adequate : Adequate L δ N
  begin : Start L δ N n k₀
  n_mem : n ∈ W
  k_mem : k₀ ∈ W

/-- The stems read from the generic filter `G` for the iteration of length `β`. -/
abbrev stemsOf (B : Book M) (C e β : ZFSet.{u}) (G : Set ZFSet.{u}) (j s : ZFSet.{u}) : Prop :=
  bookStems C e (aleph1In M.carrier) (B.gset β G) j s

/-- The stems are those of the coordinate at the matching stage. -/
theorem stemsOf_iff (hα : B.Index α) (hG : IsGeneric (B.poset hα) G) {s : ZFSet.{u}} :
    stemsOf B C e α G j s ↔ s ∈ codedStems C (B.coord G (apply e j)) := by
  rw [stemsOf, bookStems, codedStems, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ exists_congr fun ν ↦ ?_
  rw [mem_coord, and_assoc]
  refine and_congr_right fun _ ↦ and_congr_left fun _ ↦ exists_congr fun p ↦ and_congr_left fun _ ↦
    mem_gset hα hG

namespace Setting

variable (h : Setting B C α γ e W F Q δ L N n k₀)
include h

/-- Matching stages are stages of the iteration. -/
theorem index (hj : j ∈ δ) : B.Index (apply e j) := B.index_of_mem h.last (h.maps j hj).1

theorem index_lt (hj : j ∈ δ) : apply e j ∈ aleph2In M.carrier :=
  B.index_subset h.last (h.maps j hj).1

theorem subset (hj : j ∈ δ) : apply e j ⊆ α := B.subset_of_mem h.last (h.maps j hj).1

/-- The model at a stage after `γ` contains `W`. -/
theorem model_subset {β : ZFSet.{u}} (hβ : B.Index β) (hγ : γ ⊆ β)
    (hG : IsGeneric (B.poset hβ) G) (hF : B.res G γ = F) : W ⊆ B.ext β G := by
  rw [← h.model, ← hF]
  exact ext_res_subset hβ h.start hγ hG

/-- The stems at an earlier stage are determined by the generic filter up to the matching stage. -/
theorem stems_res (hG : IsGeneric (B.poset h.last) G) (hj : j ∈ δ) (hl : l ∈ j) {s : ZFSet.{u}} :
    stemsOf B C e (apply e j) (B.res G (apply e j)) l s ↔ stemsOf B C e α G l s := by
  rw [stemsOf_iff h.last hG, stemsOf_iff (h.index hj) (res_generic h.last (h.index hj)
    (h.subset hj) hG), coord_res h.last (h.index hj) (h.subset hj) hG (h.mono j hj l hl)]

/-- The true conditions of a stage form a set of the model at the matching stage. -/
theorem exists_true (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) (hj : j ∈ δ) :
    ∃ k ∈ B.ext (apply e j) (B.res G (apply e j)), TrueSet n k₀ (stemsOf B C e α G) j k := by
  have hi := h.index hj
  have hr := res_generic h.last hi (h.subset hj) hG
  have := ext_model hi hr
  have hγ := (h.maps j hj).2
  have hF' : B.res (B.res G (apply e j)) γ = F := by
    rw [← hF]
    exact Set.ext fun p ↦ ⟨fun hp ↦ ⟨hp.1.1, hp.2⟩, fun hp ↦
      ⟨⟨hp.1, domain_mono hi h.start hγ hp.2⟩, hp.2⟩⟩
  have hW := h.model_subset hi hγ hr hF'
  have hM := subset_ext hi hr
  have hC := hM h.coded.mem
  have he := hM h.e_mem
  have hO := hM (aleph1In_mem (M := M.carrier))
  have hg := gset_mem_ext hi hr
  obtain ⟨k, hk, hk'⟩ := exists_trueSet (i := j)
    (St := stemsOf B C e (apply e j) (B.res G (apply e j))) (hW h.n_mem) (hW h.k_mem)
    (hW (trans h.length hj)) (definable_bookStems hC he hO hg)
  exact ⟨k, hk, hk'.congr fun l hl s _ ↦ h.stems_res hG hj hl⟩

/-- The true conditions of every stage form a set of the last model. -/
theorem exists_true_top (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F)
    (hi : i ∈ insert δ δ) : ∃ k ∈ B.ext α G, TrueSet n k₀ (stemsOf B C e α G) i k := by
  have := ext_model h.last hG
  have hW := h.model_subset h.last h.sub hG hF
  have hM := subset_ext h.last hG
  have hC := hM h.coded.mem
  have he := hM h.e_mem
  have hO := hM (aleph1In_mem (M := M.carrier))
  have hg := gset_mem_ext h.last hG
  exact exists_trueSet (hW h.n_mem) (hW h.k_mem) (hW (trans (insert_mem h.length h.length) hi))
    (definable_bookStems hC he hO hg)

end Setting

end TopologyByExample.Forcing.Hechler
