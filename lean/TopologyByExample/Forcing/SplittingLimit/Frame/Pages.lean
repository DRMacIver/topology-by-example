/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Outcome
public import TopologyByExample.Forcing.SplittingLimit.Search.Targets

/-!
# Reading every page of a search

The schedule lists all elements of the submodel. On the page of an element we
collect every bit witnessed by any condition in the submodel above a condition
of the run. The two tests on every page are precisely goodness of the generated
trace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Search

open TransitiveModel FarRelationRows PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {K e f g a i j k H J : ZFSet.{u}} {D : Search V} {d : ZFSet.{u} → ZFSet.{u}}

/-- Conditions in the submodel above one of the moves. -/
def Generates (P : ForcingPoset V) (K : ZFSet.{u}) (d : ZFSet.{u} → ZFSet.{u})
    (f g : ZFSet.{u}) : Prop :=
  ∀ t, t ∈ g ↔ t ∈ K ∧ ∃ n ∈ ZFSet.omega, P.Le (d (apply f n)) t

/-- A positive entry on the given page. -/
def publish (P : ForcingPoset V) (K e : ZFSet.{u}) (d : ZFSet.{u} → ZFSet.{u})
    (x t : ZFSet.{u}) : Prop :=
  ∃ p ∈ K, P.Le (d x) p ∧ ZFSet.pair p (snd t) ∈ apply e (fst t)

theorem publish_definable (hK : K ∈ V) (he : e ∈ V)
    (hd : DefTerm V fun ρ ↦ d (ρ 0)) : Definable2 V (publish P K e d) := by
  unfold publish ForcingPoset.Le
  exact .bex' (.const hK) (.and (.mem' (.pair hd.shift (.var 0)) (.const P.le_mem))
    (.mem' (.pair (.var 0) (defTerm_snd (.var 2)))
      (.apply (.const he) (defTerm_fst (.var 2)))))

theorem apply_schedule_mem (he : Schedule V K e) (h₀ : ∅ ∈ K) (i : ZFSet.{u}) :
    apply e i ∈ K := by
  by_cases hi : i ∈ ZFSet.omega
  · exact apply_mem_codomain he.func hi
  rw [apply_eq_empty_of_notMem_dom (by rwa [dom_eq_of_isFunc he.func])]
  exact h₀

variable (hm : D.mark = publish P K e d) (hg : Generates P K d f g)
include hm hg

theorem page_bit (hi : i ∈ a) (hj : j ∈ a) (hk : k ∈ a) :
    ZFSet.pair i (ZFSet.pair j k) ∈ D.table a f ↔ Bit g (apply e i) j k := by
  rw [D.mem_table, hm, triples, and_iff_right (ZFSet.pair_mem_prod.mpr
    ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩)]
  unfold publish
  rw [fst_pair, snd_pair]
  constructor
  · rintro ⟨n, hn, p, hp, hle, hb⟩
    exact ⟨p, (hg p).mpr ⟨hp, n, hn, hle⟩, hb⟩
  rintro ⟨p, hp, hb⟩
  obtain ⟨hp, n, hn, hle⟩ := (hg p).mp hp
  exact ⟨n, hn, p, hp, hle, hb⟩

theorem page_points (H : ZFSet.{u}) (hi : i ∈ a) :
    points H a (D.table a f) i = readPoints H a g (apply e i) := by
  have hr (j) (hj : j ∈ a) : row a (D.table a f) i j = readRow a g (apply e i) j := by
    ext k
    rw [mem_row, mem_readRow]
    exact and_congr_right (page_bit hm hg hi hj)
  ext t
  rw [mem_points, mem_readPoints]
  exact and_congr_right fun _ ↦ exists_congr fun j ↦ and_congr_right fun hj ↦ by rw [hr j hj]

theorem page_plates (J : ZFSet.{u}) (hi : i ∈ a) (h₀ : ∅ ∈ a) :
    plates J a (D.table a f) i = readPlates J a g (apply e i) := by
  ext t
  rw [mem_plates, mem_readPlates]
  exact and_congr_right fun _ ↦ and_congr_right fun hj ↦ page_bit hm hg hi hj h₀

theorem good_of_answer (he : Schedule V K e) (hs : ZFSet.omega ⊆ Model.height V K)
    (ha : Answer V H J (Model.height V K) (D.table (Model.height V K) f)) :
    Good V H J K g := by
  intro R hR
  obtain ⟨n, _, rfl⟩ := he.late _ hR 0
  have hi := hs (zfNat_mem_omega n)
  have h := ha _ hi
  rwa [page_points hm hg H hi, page_plates hm hg J hi (hs ZFSet.omega_zero)] at h

end TopologyByExample.Forcing.SplittingLimit.Search
