/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.History

/-!
# Combining compatible assignments

At each old label and coordinate, use the previously assigned real if
there is one. At coordinates which were never active use the empty real
throughout. We then add back all the commitments and residual promises.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J A i α x p q r : ZFSet.{u}}

/-- Two conditions agree on the previously assigned entries. -/
def Coherent (p q : ZFSet.{u}) :=
  ∀ α ∈ len p, α ∈ len q → ∀ i ∈ active p, i ∈ active q →
    apply (apply (seq p) α) i = apply (apply (seq q) α) i

theorem Coherent.symm (hc : Coherent p q) : Coherent q p :=
  fun _ h h' _ g g' ↦ (hc _ h' h _ g' g).symm

/-- A table that agrees with all old conditions on their assigned entries. -/
structure Table (V : Set ZFSet.{u}) [TransitiveModel V] (I A r : ZFSet.{u}) : Prop where
  /-- The table is in the model. -/
  mem : r ∈ V
  /-- Its labels are precisely the old labels. -/
  length : len r = labels V A
  /-- There is one tuple at each label. -/
  func : ZFSet.IsFunc (len r) (tuples V I) (seq r)
  /-- The active entries in every old condition are retained. -/
  agree : ∀ p ∈ A, ∀ α ∈ len p, Agree (active p) (apply (seq p) α) (apply (seq r) α)
  /-- Unused coordinates take the constant empty real. -/
  unused : ∀ α ∈ len r, ∀ i ∈ I, i ∉ coords I A → apply (apply (seq r) α) i = ∅

namespace History

variable (D : History V I J A)
include D

theorem write_row (H : Ideal V I J) (he : ∀ p ∈ A, ∀ q ∈ A, Coherent p q)
    (hα : α ∈ labels V A) :
    ∃ x ∈ tuples V I, (∀ p ∈ A, α ∈ len p → Agree (active p) (apply (seq p) α) x) ∧
      ∀ i ∈ I, i ∉ coords I A → apply x i = ∅ := by
  let R (i z : ZFSet.{u}) := (∀ p ∈ A, α ∈ len p → i ∈ active p →
    apply (apply (seq p) α) i = z) ∧ (i ∉ coords I A → z = ∅)
  have ha := D.mem
  have hv := (mem_ctbl H.mem).mp (D.coords_small H.mem) |>.1
  have hαV := trans (trans aleph1In_mem D.labels_small) hα
  have hd : Definable2 V R := by
    refine .and (.ball' (.const ha) (.imp
      (.mem' (.const hαV) (.app1 def_len (fun _ ↦ len_mem) (.var 0))) (.imp
        (.mem' (.var 1) (.app1 def_active (fun _ ↦ active_mem) (.var 0)))
        (.eq' (.apply (.apply (.app1 def_seq (fun _ ↦ seq_mem) (.var 0))
          (.const hαV)) (.var 1)) (.var 2))))) ?_
    zfdef
  obtain ⟨x, hx, hxf, hh⟩ := exists_selector_of_definable H.mem realsIn_mem hd fun i hi ↦ by
    by_cases h : ∃ p ∈ A, α ∈ len p ∧ i ∈ active p
    · obtain ⟨p, hp, hα, hpi⟩ := h
      exact ⟨_, H.val hi ((D.valid p hp).point hα),
        fun q hq hqα hqi ↦ he q hq p hp α hqα hα i hqi hpi,
        fun hn ↦ (hn ((D.mem_coords H.mem).mpr ⟨p, hp, hpi⟩)).elim⟩
    exact ⟨∅, mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩,
      fun p hp hα hpi ↦ (h ⟨p, hp, hα, hpi⟩).elim, fun _ ↦ rfl⟩
  refine ⟨x, (mem_tuples H.mem).mpr ⟨hx, hxf⟩, fun p hp hα i hi ↦ ?_, fun i hi ↦ (hh i hi).2⟩
  exact (hh i (((mem_ctbl H.mem).mp (D.valid p hp).coords).2.1 hi)).1 p hp hα hi

theorem table (H : Ideal V I J) (he : ∀ p ∈ A, ∀ q ∈ A, Coherent p q) :
    ∃ r, Table V I A r := by
  have hl := trans aleph1In_mem D.labels_small
  have hv := ((mem_ctbl H.mem).mp (D.coords_small H.mem)).1
  have ha := D.mem
  have hi := H.mem
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hl (tuples_mem H.mem)
    (P := fun α x ↦ (∀ p ∈ A, α ∈ len p → Agree (active p) (apply (seq p) α) x) ∧
      ∀ i ∈ I, i ∉ coords I A → apply x i = ∅) (by
        refine .and (.ball' (.const ha) (.imp
          (.mem' (.var 1) (.app1 def_len (fun _ ↦ len_mem) (.var 0)))
          (definable_agree.app (.app1 def_active (fun _ ↦ active_mem) (.var 0))
            (.apply (.app1 def_seq (fun _ ↦ seq_mem) (.var 0)) (.var 1)) (.var 2)))) ?_
        zfdef) fun _ h ↦ D.write_row H he h
  have h0 := empty_mem V
  refine ⟨pack V I J ∅ (labels V A) f ∅ ∅, pair_mem (pair_mem
    (pair_mem h0 (pair_mem hl hf)) (pair_mem h0 h0)) (pars_mem H.mem H.memJ), ?_, ?_, ?_, ?_⟩
  · exact len_pack
  · rwa [len_pack, seq_pack]
  · rw [seq_pack]
    exact fun _ hp _ h ↦ (hh _ (D.mem_labels.mpr ⟨_, hp, h⟩)).1 _ hp h
  · rw [seq_pack, len_pack]
    exact fun _ h ↦ (hh _ h).2

theorem finish (H : Ideal V I J) (T : Table V I A r) (hs : ∀ i ∈ I, SmallAt V i (ran (seq r)))
    (hc : ∀ p ∈ A, ∀ U ∈ commits p, ∀ α ∈ len r, α ∉ len p → apply (seq r) α ∉ U)
    (hp : ∀ p ∈ A, ∀ P ∈ keep p, residual r p P ∈ promises V I J) :
    ∃ q, ∀ p ∈ A, H.poset.Le q p := by
  have hv := D.coords_small H.mem
  have hδ := T.length.symm ▸ D.labels_small
  have hΦ := D.later_small H T.mem hp
  have hsub (p) (h : p ∈ A) : active p ⊆ coords I A :=
    fun _ hi ↦ (D.mem_coords H.mem).mpr ⟨p, h, hi⟩
  have hq := cond_pack hv hδ (seq_mem T.mem) T.func hs (D.obligations_small H)
    (fun U h ↦ by
      obtain ⟨p, h, hu⟩ := (D.mem_obligations H).mp h
      exact opens_mono (hsub p h) ((D.valid p h).support hu)) hΦ (fun P h _ hu ↦ by
        rw [later, collect, ZFSet.mem_sep] at h
        obtain ⟨-, p, h, P, hP, rfl⟩ := h
        exact opens_mono (hsub p h) ((D.valid p h).sides _ hP (mem_residual.mp hu).1))
  refine ⟨_, fun p h ↦ H.le_iff.mpr ⟨hq, D.valid p h, ?_⟩⟩
  constructor <;> simp only [active_pack, len_pack, seq_pack, commits_pack, keep_pack]
  · exact hsub _ h
  · rw [T.length]
    exact fun _ h' ↦ D.mem_labels.mpr ⟨_, h, h'⟩
  · exact fun _ h' ↦ (D.mem_obligations H).mpr ⟨_, h, h'⟩
  · exact T.agree _ h
  · exact hc _ h
  · intro P hP
    let q := pack V I J (coords I A) (len r) (seq r) (obligations J A) (later V I J A r)
    have he : residual q p P = residual r p P := by
      ext U
      simp only [mem_residual, Hits, q, len_pack, seq_pack]
    rw [he, later, collect, ZFSet.mem_sep]
    exact ⟨hp _ h P hP, p, h, P, hP, rfl⟩

end History

end TopologyByExample.Forcing.CompactPoints.Joint
