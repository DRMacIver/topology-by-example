/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ComposeViews

/-!
# Projecting simultaneous limits to an earlier level

Each coordinate sequence of the projected sequence appears as
one of the coordinate sequences of the original sequence.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

/-- The projected sequence of rows. -/
theorem view_sequence (hm : Merging D.T) (ha : α ∈ aleph1In V)
    (hab : α ⊆ β) (hw : w ∈ level D.T β)
    (hf : f ∈ D.strings (level D.T β)) :
    ∃ g ∈ D.strings (level D.T α),
      ∀ n ∈ ZFSet.omega, apply g n = D.view (level D.T α) w (apply f n) := by
  have hb := D.ht_level hw
  have hv := trans (level_mem D.tree hb) hw
  have hl := level_mem D.tree ha
  obtain ⟨hf', hF⟩ := (mem_funsIn omega_mem (D.rows_mem hb)).mp hf
  have hd : Definable2 V (fun n y ↦ y = D.view (level D.T α) w (apply f n)) := by
    zfdef [D.def_view hl, Deck.def_apply (V := V)]
    exact fun _ ha _ hb ↦ apply_mem ha hb
  obtain ⟨g, hg, hG, he⟩ := Singular.select_rel omega_mem (D.rows_mem ha) hd
    (fun _ hn ↦ ⟨_, D.view_row hm ha hab hw (apply_mem_codomain hF hn), rfl⟩)
  exact ⟨_, (mem_funsIn omega_mem (D.rows_mem ha)).mpr ⟨hg, hG⟩,
    fun _ hn ↦ he _ _ (CohenSymmetry.graph hG hn)⟩

/-- A simultaneous limit projects to a simultaneous limit. -/
theorem joint_view (hm : Merging D.T) (hab : α ⊆ β) (hw : w ∈ level D.T β)
    (hf : f ∈ D.strings (level D.T β)) (hz : z ∈ D.rows β)
    (he : ∀ n ∈ ZFSet.omega, apply g n = D.view (level D.T α) w (apply f n))
    (h : D.Joint (level D.T β) f B z) :
    D.Joint (level D.T α) g B (D.view (level D.T α) w z) := by
  have hF := ((mem_funsIn omega_mem (D.rows_mem (D.ht_level hw))).mp hf).2
  intro i hi
  obtain ⟨r, hr, hp, hh⟩ := h _ (D.change_level hm hi hw hab)
  rw [D.view_spec hm hab hw hz hi]
  refine ⟨r, hr, fun n hn ↦ ?_, hh⟩
  rw [he n hn, D.view_spec hm hab hw (apply_mem_codomain hF hn) hi, hp n hn]

/-- A predicate on an earlier row pulls back to a closed predicate. -/
theorem closed_view (hm : Merging D.T) (ha : α ∈ aleph1In V)
    (hab : α ⊆ β) (hw : w ∈ level D.T β)
    (hc : D.Closed (level D.T α) (D.rows α) C)
    (he : ∀ z ∈ D.rows β, D.view (level D.T α) w z ∈ C ↔ z ∈ X) :
    D.Closed (level D.T β) (D.rows β) X := by
  rintro f hf B hb z hz h ⟨n, hn, hu⟩
  have hF := ((mem_funsIn omega_mem (D.rows_mem (D.ht_level hw))).mp hf).2
  obtain ⟨g, hg, hg'⟩ := D.view_sequence hm ha hab hw hf
  refine (he z hz).mp (hc g hg B hb _ (D.view_row hm ha hab hw hz)
    (D.joint_view hm hab hw hf hz hg' h) ⟨n, hn, ?_⟩)
  intro k hk hnk
  have hk' := (Indices.mem_pool.mp hb).2.1 hk
  rw [hg' k hk']
  exact (he _ (apply_mem_codomain hF hk')).mpr (hu k hk hnk)

end Chart

end TopologyByExample.Forcing.LevelSelection
