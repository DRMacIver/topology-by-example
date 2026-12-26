/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.FilledTowers.CatchStep
import all TopologyByExample.Forcing.CanjarIteration.Book
import all TopologyByExample.Forcing.CanjarQSet.Iteration
import all TopologyByExample.Forcing.RandomTreeIteration.Labels
import all TopologyByExample.Forcing.RandomTreeIteration.Model

/-!
# Mixed iterations keep a family unbounded with labels

An increasing family of functions which is unbounded with labels stays so in an iteration of tower
forcings, posets with linked colourings, posets without new reals, and posets which keep the family
unbounded with labels. For the tower forcings we use the form of the property in which the rows of
a relation catch a family of sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel CanjarIteration CanjarQSet Tower

variable {D : Code.{u}} {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}}

/-- For a family of functions with full lower parts, each member of `starts` has a spine. -/
theorem spined_starts {N : Set ZFSet.{u}} [TransitiveModel N] {W : ZFSet.{u}}
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A) {k : ZFSet.{u}} :
    Spined N W (ZFSet.prod ZFSet.omega ZFSet.omega) A (starts N k) := by
  intro e he
  obtain ⟨n, hn, -, h1, h2⟩ := (ZFSet.mem_sep.mp he).2
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨σ, hσ, hσf, hσs⟩ := exists_selector_of_definable (M := N) (I := ZFSet.omega)
    (B := ZFSet.prod ZFSet.omega ZFSet.omega) (P := fun m p ↦ p = ZFSet.pair n m) hω
    (prod_mem hω hω) (((PureDelta0.isPair 2 0 1).toDefinable2 (M := N) [n]
      (by simp [trans hω hn])).of_iff fun _ _ ↦ Iff.rfl)
    fun m hm ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, rfl⟩
  refine ⟨σ, hσ, hσf, fun k hk ↦ (hσs k hk).symm ▸ h1 k hk, fun i hi ↦ ?_⟩
  obtain ⟨m, hm, rfl⟩ := h2 i hi
  refine ⟨m, hm, fun j hj hmj ξ hξ hr ↦ ?_⟩
  rw [hσs j hj] at hr
  rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hj) with h | rfl | h
  exacts [hdown _ _ _ _ h hr, hr, (ZFSet.mem_irrefl _ (hmj h)).elim]

/-- An iteration of tower forcings, posets with linked colourings, posets without new reals and
posets that keep the family unbounded with labels keeps the family unbounded with labels. -/
theorem unbounded_extend (ok : D.Ok M.carrier) (hD : D.Full M.carrier) (ht : IsTower D B)
    {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (h0 : ∅ ∈ d.F)
    (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F) (hFc : IsCountableIn M.carrier
      (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F))
    (hA : A ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) A)
    (hs : ∀ k ∈ ZFSet.omega.{u}, Spined M.carrier (aleph1In M.carrier)
      (ZFSet.prod ZFSet.omega ZFSet.omega) A (starts M.carrier k))
    (hB : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        (∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
          Linked d (B.rel hβ K) c e) ∨
        Settles (M.extend _ hK).carrier (aleph1In M.carrier)
          (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) (B.rel hβ K) ∨
        (LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F →
          Keep (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F (B.rel hβ K)))
    (h : LabelledUnbounded M.carrier (aleph1In M.carrier) A d.Z d.F) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW1 := aleph1In_mem (M := M.carrier)
  have hI := prod_mem hω hω
  have hIF := prod_mem hI hd.F
  -- the two forms of the property are equivalent
  have hto {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G)
      (h : LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F)
      {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : CatchesLabelled (aleph1In M.carrier) d.Z d.F A
        (starts M.carrier k) (M.extend _ hG).carrier := by
    have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    exact h.catches hinc (hMG hW1) (hMG hd.Z) (hMG hd.F) h0 (hMG hA) hk
  have hfrom {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G)
      (h : ∀ k ∈ ZFSet.omega.{u}, CatchesLabelled (aleph1In M.carrier) d.Z d.F A
        (starts M.carrier k) (M.extend _ hG).carrier) :
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F := by
    have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hG
    rw [← h1] at h ⊢
    exact .of_catches (hMG hd.Z) (hMG hd.F) (hMG hA) h
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hEI {k : ZFSet.{u}} : ∀ e ∈ starts M.carrier k, e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega :=
    fun e he ↦ subset_of_mem_starts he
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier,
        C ⊆ ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F → C ∈ (M.extend _ hK).carrier) :
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact hfrom hα hG fun k hk ↦ (hto _ hK (ih β hβ _ _ hK) hk).of_no_new
      (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ) (B.subset_of_mem hα hβ) hK hG
        rfl) (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI) (hMK hA) (hMK (starts_mem hk)) hEI hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact hfrom hα hG fun k hk ↦ (h.catches hinc hW1 hd.Z hd.F h0 hA hk).of_no_new hMG hW1 hd.Z hd.F
      hI hA (starts_mem hk) hEI fun C hC hCI ↦ Book.no_new_zero hG hIF hC hCI
  · have hK := Book.res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hT : β ∈ D.T
    · refine hfrom hα hG fun k hk ↦ catchesLabelled_tower_succ ok hD ht hβ hT hd.Z hd.F hFb hFs hA
        (starts_mem hk) (hs k hk) (fun γ hγ hγβ K hK ↦ hto hγ hK (ih γ ?_ hγ K hK) hk) hG
      rcases (B.index_ordinal hγ).mem_trichotomous (B.index_ordinal (B.index_lt hβ)) with h | h | h
      exacts [ZFSet.mem_insert_of_mem _ h, h ▸ hm, (ZFSet.mem_irrefl _ (hγβ h)).elim]
    by_cases hgood : B.Good β
    · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
        ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
      have hR : B.rel hβ (B.res G β) ∈ (M.extend _ hK).carrier :=
        fsEvalRel_mem_ext hMK (Book.name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
      obtain ⟨hrefl, -, htr⟩ :=
        (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (Book.name_mem hβ)).mp hgood.1 _ hK
      have hβc := ih β hm (B.index_lt hβ) _ hK
      rcases hB β hβ hT _ hK with ⟨c, hc, e, he, hL⟩ | hS | hS
      · refine hfrom hα hG fun k hk ↦ Book.catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hA)
          (hMK (starts_mem hk)) fun T hT hTd η hη ↦ ?_
        have := hL.exists_covers_or_bounds (hd.mono hMK) (hW.trans h1.symm) (hMK hj) hJ hR hT hc he
          (hW.symm ▸ hrefl) hTd (hW.symm ▸ hto (B.index_lt hβ) hK hβc hk) (hW.symm ▸ hη)
        rwa [hW] at this
      · exact hnn β hm hK fun C hC hCI ↦ Book.no_new_settles hβ hgood hG hK hIF hS hC hCI
      · exact unbounded_succ hd.Z hd.F hA hβ hgood hG hK (hS hβc)
    · exact hnn β hm hK fun C hC hCI ↦ Book.no_new_bad hβ hgood hG hK hIF hC hCI
  · refine hfrom hα hG fun k hk ↦ ?_
    by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := Book.no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hIF hFc
        (code_mem (hMG hW1) (hMG hd.Z) (hMG hd.F) (hMG hI) (hMG hA) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (hto _ hK (ih β hβ _ _ hK) hk).of_code (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI)
        (hMK hA) (hMK (starts_mem hk)) hEI hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact Book.catchesLabelled_limit hd.Z hα h0 hlim hK hKc hKα hcof hG
        fun β hβ hK ↦ hto _ hK (ih β hβ _ _ hK) hk

end TopologyByExample.Forcing.MixedTower
