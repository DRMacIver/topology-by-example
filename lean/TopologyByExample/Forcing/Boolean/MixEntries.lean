/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Evaluation
public import TopologyByExample.Forcing.Boolean.Expressions
public import TopologyByExample.Forcing.Boolean.Factorization.Relation

/-!
# Mixing a table of names by a partial choice of index

A name for a set with at most one member is a partial choice of an
index. It can select a name from a ground table, with a default value
when no index is chosen. One source of such choices is a relation on
conditions and labels which agrees on compatible conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel


variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {E T e : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {G : Set ZFSet.{u}}

/-- The labels selected by some condition in the generic. -/
def labels (P : ForcingPoset M.carrier) (he : E ∈ M.carrier) (hr : Definable2 M.carrier R) :
    P.Name :=
  ⟨_, P.relationName_mem he (pairSep_mem hr P.P_mem he), P.isName_relationName _ _⟩

@[forcing_simps]
theorem mem_labels (he : E ∈ M.carrier) (hr : Definable2 M.carrier R) (hg : IsGeneric P G) :
    e ∈ (P.labels he hr).eval hg ↔ e ∈ E ∧ ∃ p ∈ G, R p e := by
  change e ∈ val G (P.relationName E (ZFSet.pairSep R P.P E)) ↔ _
  rw [val_relationName hg, mem_readRelation hg.subset]
  refine and_congr_right fun h ↦ exists_congr fun _ ↦ and_congr_right fun hp ↦
    ⟨fun he ↦ ?_, fun hr ↦ ZFSet.mem_pairSep.mpr ⟨_, hg.subset hp, _, h, rfl, hr⟩⟩
  obtain ⟨_, _, _, _, e, hr⟩ := ZFSet.mem_pairSep.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact hr

/-- Look up a partial choice of index in a table of names. -/
theorem Name.select (δ ι : P.Name) (ht : T ∈ M.carrier)
    (hs : ∀ G, ∀ hg : IsGeneric P G, ∀ e ∈ ι.eval hg, e ∈ M.carrier ∧ IsName P.P (apply T e))
    (hu : ∀ G, ∀ hg : IsGeneric P G, ∀ e ∈ ι.eval hg, ∀ f ∈ ι.eval hg, e = f) :
    ∃ τ : P.Name, ∀ G, ∀ hg : IsGeneric P G,
      (∀ e ∈ ι.eval hg, τ.eval hg = val G (apply T e)) ∧
      ((¬∃ e, e ∈ ι.eval hg) → τ.eval hg = δ.eval hg) := by
  have pick := witness% P [d := δ, a := ι, u := P.tableReader ht, t := P.checkName ht]
    in _V for y => (∀ e ∈ a, y = apply u (apply t e)) ∧ ((¬∃ e ∈ a, e = e) → y = d)
  simp only [forcing_simps, and_true] at pick
  have key {G} (hg : IsGeneric P G) {i} (hi : i ∈ ι.eval hg) :=
    P.read_table ht hg (hs G hg i hi).1 (hs G hg i hi).2
  obtain ⟨τ, hτ⟩ := pick fun G hg ↦ by
    by_cases h : ∃ i, i ∈ ι.eval hg
    · obtain ⟨i, hi⟩ := h
      exact ⟨_, apply_mem ((P.tableReader ht).mem_extend hg)
        (apply_mem (show T ∈ (M.extend P hg).carrier from subset_genericExtension _ hg.one_mem ht)
          (trans (ι.mem_extend hg) hi)),
        fun j hj ↦ by rw [hu G hg i hi j hj], fun hn ↦ (hn ⟨i, hi⟩).elim⟩
    exact ⟨_, δ.mem_extend hg, fun i hi ↦ (h ⟨i, hi⟩).elim, fun _ ↦ rfl⟩
  exact ⟨τ, fun G hg ↦ ⟨fun _ hi ↦ ((hτ G hg).1 _ hi).trans (key hg hi), (hτ G hg).2⟩⟩

/-- Select a table entry by a definable relation on conditions and indices.
Compatible conditions must choose the same index. -/
theorem Name.mix_entries (δ : P.Name) (he : E ∈ M.carrier) (ht : T ∈ M.carrier)
    (hn : ∀ e ∈ E, IsName P.P (apply T e)) (hr : Definable2 M.carrier R)
    (hu : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q → ∀ e ∈ E, ∀ f ∈ E, R p e → R q f → e = f) :
    ∃ τ : P.Name, ∀ G, ∀ hg : IsGeneric P G,
      (∀ p ∈ G, ∀ e ∈ E, R p e → τ.eval hg = val G (apply T e)) ∧
      (τ.eval hg = δ.eval hg ∨ ∃ p ∈ G, ∃ e ∈ E, R p e) := by
  obtain ⟨τ, hτ⟩ := δ.select (P.labels he hr) ht
    (fun _ hg i hi ↦ by
      have h := ((mem_labels he hr hg).mp hi).1
      exact ⟨trans he h, hn i h⟩)
    (fun _ hg i hi j hj ↦ by
      obtain ⟨hi, p, hp, h⟩ := (mem_labels he hr hg).mp hi
      obtain ⟨hj, q, hq, k⟩ := (mem_labels he hr hg).mp hj
      exact hu p (hg.subset hp) q (hg.subset hq) (hg.compat hp hq) i hi j hj h k)
  refine ⟨τ, fun G hg ↦ ⟨fun p hp i hi h ↦ (hτ G hg).1 i
    ((mem_labels he hr hg).mpr ⟨hi, p, hp, h⟩), or_iff_not_imp_right.mpr fun h ↦ ?_⟩⟩
  apply (hτ G hg).2
  rintro ⟨i, hi⟩
  obtain ⟨hm, p, hp, hr⟩ := (mem_labels he hr hg).mp hi
  exact h ⟨p, hp, i, hm, hr⟩

end TopologyByExample.Forcing.ForcingPoset
