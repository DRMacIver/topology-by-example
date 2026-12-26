/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TupleClosure

/-!
# Countable witnesses for relative sequential closure

Every membership in the closure already holds with a countable
ambient set. This argument uses closure under simultaneous limits
in the ground model and avoids coding proofs by labelled trees.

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

/-- Union of the closures computed on countable subsets of X. -/
def localHull (W X U : ZFSet.{u}) := ZFSet.sep (fun z ↦
  ∃ Y ∈ cntSubsetsIn V X, z ∈ D.hull W Y U) X

/-- The union is internal. -/
theorem localHull_mem (hw : W ∈ V) (hx : X ∈ V) (hu : U ∈ V) :
    D.localHull W X U ∈ V := by
  have hs := cntSubsetsIn_mem hx
  have hh : Definable2 V (fun z Y ↦ z ∈ D.hull W Y U) := by
    simp only [D.mem_hull]
    zfdef [D.spans_def hw]
  exact sep_mem_of_definable (by zfdef [hh]) hx

/-- Merge witnesses for countably many tuples and include a further point. -/
theorem collect (hw : W ∈ V) (hx : X ∈ V) (hu : U ∈ V)
    (ha : A ∈ V) (hc : IsCountableIn V A) (hs : A ⊆ D.localHull W X U) (hz : z ∈ X) :
    ∃ Y ∈ cntSubsetsIn V X, z ∈ Y ∧ A ⊆ D.hull W Y U := by
  have hh : Definable2 V (fun x Y ↦ x ∈ D.hull W Y U) := by
    simp only [D.mem_hull]
    zfdef [D.spans_def hw]
  obtain ⟨g, hg, hF, h⟩ := Singular.select_rel ha (cntSubsetsIn_mem hx) hh
    (fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).2)
  have hr := countable_ran_of_isFunction hg (isFunction_of_isFunc hF)
    (by rwa [dom_eq_of_isFunc hF])
  have hmem (y) (hy : y ∈ ran g) : y ⊆ X ∧ IsCountableIn V y := by
    obtain ⟨a, he⟩ := mem_ran.mp hy
    exact ((mem_cntSubsetsIn hx).mp (ZFSet.pair_mem_prod.mp (hF.1 he)).2).2
  have hv := trans hx hz
  have hsu := sUnion_mem (ran_mem hg)
  refine ⟨insert z (ran g).sUnion, (mem_cntSubsetsIn hx).mpr ⟨insert_mem hv hsu, ?_,
    isCountableIn_insert hv hsu (isCountableIn_sUnion_of_isCountableIn (ran_mem hg) hr
      (fun y hy ↦ (hmem _ hy).2))⟩, ZFSet.mem_insert_iff.mpr (.inl rfl), ?_⟩
  · intro y hy
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    · exact hz
    obtain ⟨u, hu, hy⟩ := ZFSet.mem_sUnion.mp hy
    exact (hmem _ hu).1 hy
  intro y hy
  have he := CohenSymmetry.graph hF hy
  exact D.hull_mono (fun _ h ↦ ZFSet.mem_insert_of_mem _
    (ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨y, he⟩, h⟩)) (fun _ h ↦ h) (h _ _ he)

/-- The union over countable witnesses is closed. -/
theorem localHull_closed (hw : W ∈ V) (hx : X ∈ V) (hu : U ∈ V) :
    D.Closed W X (D.localHull W X U) := by
  rintro f hf B hb z hz hl ⟨n, hn, he⟩
  obtain ⟨hv, hF⟩ := (mem_funsIn omega_mem (funsIn_mem hw D.names)).mp hf
  have hr := countable_ran_of_isFunction hv (isFunction_of_isFunc hF)
    (by rw [dom_eq_of_isFunc hF]; exact isCountableIn_omega)
  have ha := inter_mem (ran_mem hv) (D.localHull_mem hw hx hu)
  obtain ⟨Y, hy, hz', h⟩ := D.collect hw hx hu ha
    (isCountableIn_of_subset ha (ran_mem hv) (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hr)
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hz
  refine ZFSet.mem_sep.mpr ⟨hz, Y, hy, D.hull_closed f hf B hb z hz' hl ⟨n, hn, ?_⟩⟩
  intro k hk hnk
  exact h (ZFSet.mem_inter.mpr ⟨mem_ran.mpr ⟨k, CohenSymmetry.graph hF
    ((Indices.mem_pool.mp hb).2.1 hk)⟩, he k hk hnk⟩)

/-- Any membership in a relative closure already holds over some
countable subset of the ambient set. -/
theorem countable_witness (hw : W ∈ V) (hx : X ∈ V) (hu : U ∈ V) (hs : X ⊆ D.tuples W)
    (hz : z ∈ D.hull W X U) : ∃ Y ∈ cntSubsetsIn V X, z ∈ D.hull W Y U := by
  suffices h : z ∈ D.localHull W X U from (ZFSet.mem_sep.mp h).2
  refine D.hull_le hw (D.localHull_mem hw hx hu) (fun _ h ↦ hs (ZFSet.mem_sep.mp h).1)
    (D.localHull_closed hw hx hu) ?_ hz
  intro y hy hyu
  have hv := trans hx hy
  refine ZFSet.mem_sep.mpr ⟨hy, {y}, (mem_cntSubsetsIn hx).mpr ⟨singleton_mem hv, ?_,
    isCountableIn_singleton hv⟩, D.hull_start (ZFSet.mem_singleton.mpr rfl) hyu⟩
  exact fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hy

end Chart

end TopologyByExample.Forcing.LevelSelection
