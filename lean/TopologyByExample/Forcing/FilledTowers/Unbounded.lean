/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.CanjarQSet.Iteration
import TopologyByExample.Forcing.FilledTowers.CatchStep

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
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F :=
  labelledUnbounded_of_succ hd.Z hd.F h0 hFc hA hinc (fun β hβ hgood hu G hG ↦ by
    by_cases hT : β ∈ D.T
    · exact .of_catches_extend hd.Z hd.F hA _ hG fun k hk ↦ catchesLabelled_tower_succ ok hD ht hβ
        hT hd.Z hd.F hFb hFs hA (starts_mem hk) (hs k hk)
          (fun γ hγ hγβ K hK ↦ (hu γ hγ hγβ K hK).catches_extend hd.Z hd.F h0 hA hinc hk) hG
    · have hK := Book.res_generic (B.index_succ hβ) (B.index_lt hβ)
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
      exact unbounded_succ_of_cases hd hW hj hJ h0 hA hinc hβ hgood hG hK
        (hu β _ (fun _ h ↦ h) _ hK) (hB β hβ hT _ hK)) h α

end TopologyByExample.Forcing.MixedTower
