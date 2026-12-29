/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Masters
import TopologyByExample.Forcing.Boolean.Preservation
import TopologyByExample.Forcing.Logic.Relativize

/-!
# Cutting down an elementary submodel of the prefix extension

Intersect a model chosen at a stationary height in the extension with a
large ground set. With no new countable sets the intersection belongs
to the ground and has the same height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

private theorem relative (N : ZFSet.{u}) (φ : ZFFormula) (i : ℕ) (ρ : ℕ → ZFSet.{u}) :
    Realize {x | x ∈ N} (relativize i φ) ρ ↔ Realize {x | x ∈ N ∩ ρ i} φ ρ := by
  induction φ generalizing i ρ with
  | eq | mem => rfl
  | and φ ψ ih ih' => exact and_congr (ih i ρ) (ih' i ρ)
  | not φ ih => exact not_congr (ih i ρ)
  | ex φ ih =>
    constructor
    · rintro ⟨z, hz, hz', hφ⟩
      exact ⟨z, ZFSet.mem_inter.mpr ⟨hz, hz'⟩, (ih (i + 1) (envCons z ρ)).mp hφ⟩
    · rintro ⟨z, hz, hφ⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hz
      exact ⟨z, h₁, h₂, (ih (i + 1) (envCons z ρ)).mpr hφ⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ H N : ZFSet.{u}}

/-- A set in the elementary submodel induces an elementary substructure. -/
theorem elementary_inter (hN : Model V θ N) (hH : H ∈ N) : IsElemSubmodel H (N ∩ H) := by
  refine ⟨fun _ hx ↦ (ZFSet.mem_inter.mp hx).2, fun φ ρ hρ ↦ ?_⟩
  have hρ' (i) : envCons H ρ i ∈ N := by
    cases i with
    | zero => exact hH
    | succ i => exact (ZFSet.mem_inter.mp (hρ i)).1
  have hs := hN.elem.2.2.2 (relativize 0 (φ.reindex Nat.succ)) (envCons H ρ) hρ'
  rw [relative, realize_relativize (V := {z | z ∈ heredCardLtIn V θ}) _ _ _ (fun _ hx ↦
    heredCardLtIn_isTransitive hN.mem hN.regular.1 _ (hN.hered hH) hx),
    realize_reindex, realize_reindex] at hs
  exact hs

/-- The two submodels have the same height and agree inside every set
of the ground submodel. -/
theorem hull (hG : IsGeneric P G) (hn : NoNew P)
    (hw : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier) {E : ZFSet.{u}}
    (hE : IsStationaryIn (M.extend _ hG).carrier E)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier)
    (l' : List ZFSet.{u}) (hl' : ∀ x ∈ l', x ∈ (M.extend _ hG).carrier) :
    ∃ θ K θ' N, Model M.carrier θ K ∧ Model (M.extend _ hG).carrier θ' N ∧
      (∀ x ∈ l, x ∈ K) ∧ (∀ x ∈ l', x ∈ N) ∧ K ⊆ N ∧
      (∀ A ∈ K, ∀ x ∈ A, x ∈ N → x ∈ K) ∧
      Model.height M.carrier K = Model.height (M.extend _ hG).carrier N ∧
      Model.height M.carrier K ∈ E := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨θ, L, hL, hLl⟩ := TreePoset.exists_model_list l hl
  let H := heredCardLtIn M.carrier θ
  have hH : H ∈ M.carrier := heredCardLtIn_mem hL.mem
  have ht := heredCardLtIn_isTransitive hL.mem hL.regular.1
  obtain ⟨θ', N, hN, he, hx⟩ := exists_model_height_list hE (H :: (l ++ l')) (by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hs hH
    rcases List.mem_append.mp hx with hx | hx
    exacts [hs (hl _ hx), hl' _ hx])
  have hi : N ∩ H ∈ (M.extend _ hG).carrier := inter_mem hN.elem.1 (hs hH)
  have hc := isCountableIn_of_subset hi hN.elem.1 (fun _ hx ↦ (ZFSet.mem_inter.mp hx).1)
    hN.elem.2.1
  have hk := hn G hG H hH _ hi (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) hc
  have hK : Model M.carrier θ (N ∩ H) := ⟨hL.mem, hL.regular, hL.large, hk,
    (isCountableIn_iff_of_aleph1In_eq hs hw hk).mp hc, elementary_inter hN (hx H (by simp))⟩
  have hh : Model.height M.carrier (N ∩ H) = Model.height (M.extend _ hG).carrier N := by
    unfold Model.height
    rw [hw]
    ext x
    simp only [ZFSet.mem_inter]
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, ht _
      (aleph1In_mem_heredCardLtIn hL.mem hL.regular.1 hL.large) h.2⟩, h.2⟩⟩
  exact ⟨_, _, _, _, hK, hN, fun x h ↦ ZFSet.mem_inter.mpr
    ⟨hx x (by simp [h]), hL.hered (hLl _ h)⟩, fun x h ↦ hx x (by simp [h]),
    fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun _ ha _ hy hz ↦ ZFSet.mem_inter.mpr
      ⟨hz, ht _ (hK.hered ha) hy⟩, hh, hh.symm ▸ he⟩

end TopologyByExample.Forcing.FlipPoints
