/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideLindelof
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Paracompactness
import all TopologyByExample.Spaces.WideLindelof

/-!
# Local obstructions on all row powers

Every nonempty cylinder can impose constraints on only finitely many
columns. This gives both density in the ambient cube and the failure of
countable π-character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal Topology TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof

/-- The columns outnumber the rows. -/
theorem many_columns : #I < #Column := by
  rw [Column, mk_set]
  exact cantor _

/-- A countable set of columns always misses another one. -/
theorem outside {D : Set Column} (h : D.Countable) : ∃ x, x ∉ D := by
  by_contra! hh
  have hc : Countable Column := countable_univ_iff.mp (h.mono fun x _ ↦ hh x)
  have hi := many_columns.trans_le (mk_le_aleph0 (α := Column))
  rw [mk_index] at hi
  exact hi.not_ge aleph0_lt_aleph_one.le

variable (m : Matrix)

/-- Every finite bit pattern occurs among the rows. -/
theorem dense : DenseRange m.row := by
  intro y
  refine mem_closure_iff.mpr fun U ho hy ↦ ?_
  obtain ⟨E, u, hu, hU⟩ := isOpen_pi_iff.mp ho y hy
  obtain ⟨i, hi⟩ := m.realize E y
  refine ⟨m.row i, hU ?_, mem_range_self i⟩
  intro x hx
  rw [hi x hx]
  exact (hu x hx).2

/-- The row space is a proper dense subspace of the cube. -/
theorem not_compact : ¬CompactSpace m.space := by
  classical
  intro hc
  have hk : IsCompact (range m.row) := isCompact_iff_compactSpace.mpr hc
  have hs : Surjective m.row := fun y ↦ hk.isClosed.closure_subset ((dense m) y)
  let f : Column → Row := fun x z ↦ decide (z = x)
  have hf : Injective f := by
    intro x y he
    simpa only [f, decide_eq_true_eq, decide_true] using (congrFun he x).symm
  exact many_columns.not_ge ((mk_le_of_injective hf).trans (mk_le_of_surjective hs))

/-- Regular hereditary Lindelöfness rules out countable compactness here. -/
theorem not_countablyCompact : ¬CountablyCompactSpace m.space := by
  intro hc
  have := m.hereditary
  have : ParacompactSpace m.space := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact not_compact m compactSpace_of_paracompactSpace_of_countablyCompactSpace

private theorem change_bit {U : Set m.space} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ E : Finset Column, ∀ x ∉ E, ∀ b : Bool, ∃ z ∈ U, z.val x = b := by
  classical
  obtain ⟨y, hy⟩ := hu
  obtain ⟨E, he⟩ := cylinder ho hy
  refine ⟨E, fun x hx b ↦ ?_⟩
  obtain ⟨i, hi⟩ := m.realize (insert x E) (update y.val x b)
  let v : m.space := ⟨m.row i, mem_range_self i⟩
  refine ⟨v, he v (fun t ht ↦ ?_), (hi x (Finset.mem_insert_self _ _)).trans (update_self ..)⟩
  have hne : t ≠ x := fun eq ↦ hx (eq ▸ ht)
  exact (hi t (Finset.mem_insert_of_mem ht)).trans (update_of_ne hne _ _)

/-- Each nonempty power fails countable π-character. -/
theorem not_piCharacter (A : Type) [Nonempty A] :
    ¬ CountablePiCharacter (A → m.space) := by
  classical
  intro hp
  let i := Classical.arbitrary A
  let y : A → m.space := fun _ ↦ Classical.arbitrary m.space
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hp.out y
  choose E he using fun V : B ↦ change_bit m
    (isOpenMap_eval i _ (ho _ V.property).1) ((ho _ V.property).2.image _)
  have : Countable B := hc.to_subtype
  obtain ⟨x, hx⟩ := outside (countable_iUnion fun V ↦ (E V).countable_toSet)
  let f := fun z : A → m.space ↦ (z i).val x
  have hf : Continuous f :=
    (continuous_apply x).comp (continuous_subtypeVal.comp (continuous_apply i))
  obtain ⟨U, hu, hs⟩ := hr _ ((isOpen_discrete {f y}).preimage hf) (mem_singleton _)
  let V : B := ⟨U, hu⟩
  obtain ⟨_, ⟨z, hz, rfl⟩, heq⟩ := he V x (fun h ↦ hx (mem_iUnion.mpr ⟨V, h⟩)) (!(f y))
  have hzy : f z = f y := hs hz
  exact (Bool.not_eq_self _).mp (heq.symm.trans hzy)

end TopologyByExample.PowerRows
