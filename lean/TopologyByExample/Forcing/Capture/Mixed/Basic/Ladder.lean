/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Rules
public import TopologyByExample.Forcing.Model.Run
public import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Cofinal sequences inside the model

The sequence is chosen in the original universe even when the final
thread will be formed in a later horizontal extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {F K X a b i j k m n u v w x y z : ZFSet.{u}}

open PPointLimit

variable {θ σ : ZFSet.{u}} {η : ℕ → ZFSet.{u}}

/-- An externally indexed sequence with an internal graph. -/
def Series (V : Set ZFSet.{u}) (η : ℕ → ZFSet.{u}) :=
  ∃ F ∈ V, ∀ z, z ∈ F ↔ ∃ n, z = ZFSet.pair (zfNat n) (η n)

omit [TransitiveModel V] [TransitiveModel W] in
/-- A sequence remains internal in a larger model. -/
theorem Series.transfer (h : Series V η) (hw : V ⊆ W) : Series W η := by
  obtain ⟨_, hf, h⟩ := h
  exact ⟨_, hw hf, h⟩

omit [TransitiveModel V] in
/-- A graph with the indicated entries is single valued and defined on the naturals. -/
theorem Series.graph (h : Series V η) :
    ∃ F ∈ V, IsFunction F ∧ dom F = ZFSet.omega ∧ ∀ n, apply F (zfNat n) = η n := by
  obtain ⟨F, hf, h⟩ := h
  have hv {j x} : ZFSet.pair j x ∈ F ↔ ∃ n, j = zfNat n ∧ x = η n := by
    simp only [h, ZFSet.pair_inj]
  have hn : IsFunction F := by
    constructor
    · intro z hz
      obtain ⟨n, rfl⟩ := (h z).mp hz
      exact ⟨_, _, rfl⟩
    intro j a b ha hb
    obtain ⟨n, rfl, rfl⟩ := hv.mp ha
    obtain ⟨m, he, rfl⟩ := hv.mp hb
    rw [zfNat_injective he]
  refine ⟨_, hf, hn, ?_, fun n ↦ apply_eq_of_mem hn (hv.mpr ⟨n, rfl, rfl⟩)⟩
  ext j
  rw [mem_dom, mem_omega_iff]
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨n, rfl, -⟩ := hv.mp hx
    exact ⟨_, rfl⟩
  rintro ⟨n, rfl⟩
  exact ⟨_, hv.mpr ⟨n, rfl, rfl⟩⟩

/-- A strictly increasing internal sequence cofinal in the indicated limit. -/
structure Ladder (V : Set ZFSet.{u}) (σ : ZFSet.{u}) (η : ℕ → ZFSet.{u}) : Prop where
  /-- The sequence has an internal graph. -/
  series : Series V η
  /-- Strict bound. -/
  mem : ∀ n, η n ∈ σ
  /-- Consecutive cuts increase. -/
  step : ∀ n, η n ∈ η (n + 1)
  /-- Every cut below the bound is eventually passed. -/
  cofinal : ∀ j ∈ σ, ∃ n, j ∈ η n

/-- Cofinal enumeration of a nonempty countable set with no last point. -/
theorem ladder (hx : X ∈ V) (hc : IsCountableIn V X) (ha : a ∈ X)
    (ho : ∀ x ∈ X, ZFSet.IsOrdinal x) (hn : ∀ x ∈ X, ∃ y ∈ X, x ∈ y) :
    ∃ η, Ladder V (ZFSet.sUnion X) η ∧ η 0 = a ∧ ∀ n, η n ∈ X := by
  have hd : Definable3 V fun w x y ↦ x ∈ y ∧ w ∈ y := by zfdef
  obtain ⟨F, hf, η, v, he, hv, h0, hs, hco⟩ := TransitiveModel.exists_graph_run hx ha hx hc ha hd
    fun w hw x hx ↦ by
      rcases (ho x hx).subset_total (ho w hw) with h | h
      · obtain ⟨_, hy, hh⟩ := hn w hw
        exact ⟨_, hy, (ho x hx).mem_of_subset_of_mem (ho _ hy) h hh, hh⟩
      obtain ⟨_, hy, hh⟩ := hn x hx
      exact ⟨_, hy, hh, (ho w hw).mem_of_subset_of_mem (ho _ hy) h hh⟩
  refine ⟨η, ⟨⟨_, hf, he⟩, fun n ↦ ZFSet.mem_sUnion.mpr ⟨_, hv (n + 1), (hs n).1⟩,
    fun n ↦ (hs n).1, ?_⟩, h0, hv⟩
  intro j hj
  obtain ⟨k, hk, hjk⟩ := ZFSet.mem_sUnion.mp hj
  obtain ⟨n, _, rfl⟩ := hco k hk 0
  exact ⟨n + 1, (ho _ (hv _)).mem_trans hjk (hs n).2⟩

/-- The model cuts have the required cofinal sequence, starting at any model cut. -/
theorem model_ladder (hk : Model V θ K) (hi : i ∈ K) (ho : i.IsOrdinal) (hl : Limit i)
    (ha : a ∈ K) (hai : a ∈ i) :
    ∃ η, Ladder V (ZFSet.sUnion (K ∩ i)) η ∧ η 0 = a ∧ ∀ n, η n ∈ K ∩ i := by
  have hm := inter_mem hk.elem.1 (hk.trans hi)
  have hc := isCountableIn_of_subset hm hk.elem.1 (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hk.elem.2.1
  refine ladder hm hc (ZFSet.mem_inter.mpr ⟨ha, hai⟩)
    (fun _ h ↦ ho.mem (ZFSet.mem_inter.mp h).2) ?_
  intro x hx
  obtain ⟨hxk, hxi⟩ := ZFSet.mem_inter.mp hx
  exact ⟨_, ZFSet.mem_inter.mpr ⟨elemSubmodel_insert_mem hk.mem hk.regular hk.omega
    hk.elem.2.2 hxk hxk, hl.succ ho hxi⟩, ZFSet.mem_insert _ _⟩

/-- An increasing cofinal sequence determines a short limit. -/
theorem Ladder.short (h : Ladder V σ η) (ho : σ.IsOrdinal) : Short V σ := by
  obtain ⟨F, hf, hn, hd, hv⟩ := h.series.graph
  have hh {x} : x ∈ ran F ↔ ∃ n, x = η n := by
    constructor
    · intro hx
      obtain ⟨a, ha⟩ := mem_ran.mp hx
      have he := mem_dom.mpr ⟨_, ha⟩
      rw [hd] at he
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp he
      exact ⟨n, (apply_eq_of_mem hn ha).symm.trans (hv n)⟩
    rintro ⟨n, rfl⟩
    rw [← hv n]
    exact mem_ran.mpr ⟨_, pair_apply_mem hn (by rw [hd]; exact zfNat_mem_omega _)⟩
  have hs : ran F ⊆ σ := by
    intro x hx
    obtain ⟨n, rfl⟩ := hh.mp hx
    exact h.mem n
  refine ⟨_, ran_mem hf, hs, countable_ran_of_isFunction hf hn (hd.symm ▸ isCountableIn_omega), ?_⟩
  ext j
  rw [ZFSet.mem_sUnion]
  constructor
  · intro hj
    obtain ⟨n, hn⟩ := h.cofinal _ hj
    exact ⟨_, hh.mpr ⟨n, rfl⟩, hn⟩
  rintro ⟨_, h, hj⟩
  exact ho.mem_trans hj (hs h)

omit [TransitiveModel V] in
/-- An ordinal with such a sequence is a nonzero limit. -/
theorem Ladder.limit (h : Ladder V σ η) (ho : σ.IsOrdinal) : Limit σ := by
  have hz : ∅ ∈ σ := ZFSet.isOrdinal_empty.mem_of_subset_of_mem ho
    (ZFSet.empty_subset _) (h.mem 0)
  refine ⟨hz, fun he ↦ ?_⟩
  obtain ⟨n, hn⟩ := h.cofinal _ he
  have hu := ZFSet.mem_sUnion.mpr ⟨_, h.mem (n + 1), h.step n⟩
  exact (ZFSet.rank_lt_of_mem ((ho.mem (h.mem n)).mem_trans hu hn)).false

/-- A nonempty countable family is enumerated by a series. -/
theorem exists_series {A x : ZFSet.{u}} (ha : A ∈ V) (hc : IsCountableIn V A) (hx : x ∈ A) :
    ∃ η, Series V η ∧ (∀ n, η n ∈ A) ∧ ∀ x ∈ A, ∃ n, η n = x := by
  have hd : Definable3 V fun w _ y ↦ y = w := by zfdef
  obtain ⟨F, hf, η, v, he, hv, -, hs, hh⟩ :=
    TransitiveModel.exists_graph_run ha hx ha hc hx hd fun _ hw _ _ ↦ ⟨_, hw, rfl⟩
  refine ⟨_, ⟨_, hf, he⟩, hv, fun x hx ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hh x hx 0
  exact ⟨_, (hs n).trans hn⟩

end TopologyByExample.Forcing.CaptureMixed
