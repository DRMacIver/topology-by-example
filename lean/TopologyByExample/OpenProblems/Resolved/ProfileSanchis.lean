/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileRowFilters
public import TopologyByExample.OpenProblems.Resolved.ProfileMarkerBounds
public import TopologyByExample.OpenProblems.Resolved.ProfileMarkerLinks
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# C-compactness and strong boundedness under CH

The first board has auxiliary columns, so every bounded subset is
strongly bounded. Only ordinary endpoints are included in the
C-compact sets. Their product fails to be C-compact as witnessed by
the diagonal function on the linked boards.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MarkerRows

open FilterSpace QagtPartQ1

namespace Family

variable (F : Family)

private abbrev X := F.Tag false ⊕ F.Aux
private abbrev Y := F.Tag true

private def p : F.X → Ultrafilter ℕ := Sum.elim (fun i ↦ i.val.p) Aux.p
private def d : F.X → ℕ → ℕ := Sum.elim (fun i ↦ i.val.h) Aux.h
private def H : F.X → Set F.Y := Sum.elim (fun _ ↦ ∅) Aux.H
private def C : F.X → Set ℕ := Sum.elim (fun _ ↦ ∅) Aux.C
private def R : F.X → Set (F.Y × ℕ) :=
  Sum.elim (fun _ ↦ ∅) (fun a ↦ {z | z.2 ∈ a.D z.1})

private theorem free (i) : (F.p i : Filter ℕ) ≤ cofinite := by
  cases i with
  | inl i => exact i.val.free
  | inr a => exact a.free

private def M : System F.X :=
  F.board F.d F.H false F.p Sum.inl F.free Sum.inl_injective
    (fun _ ↦ rfl) (fun _ ↦ rfl) (fun _ ↦ rfl)

private def N : System F.Y :=
  F.board (fun j ↦ j.val.h) (fun _ ↦ (∅ : Set Unit)) true F.q id
    (fun j ↦ j.val.free) injective_id (fun _ ↦ rfl) (fun _ ↦ rfl) (fun _ ↦ rfl)

private theorem rich : F.M.Rich := by
  intro A ha S hs
  obtain ⟨E, he, Z, hz, h, hm⟩ := requirements F.d F.H S hs
  obtain ⟨B, hb, hi, hd⟩ := thin_out ha h
  obtain ⟨T, ht, hi', ho⟩ := omit_many hi ((he.image F.p).union (hz.image F.q)) (by
    rintro _ (⟨i, -, rfl⟩ | ⟨j, -, rfl⟩)
    · exact F.free i
    exact j.val.free)
  refine ⟨T, ht.trans hb, hi', fun p hp hv ↦ ?_⟩
  obtain ⟨a, ha', ha'', hh⟩ := F.auxiliary (h := h)
    (fun n hn m hn' ↦ hd _ (ht hn) _ (ht hn')) hp hv
  have hne : Sum.inr a ∉ E :=
    fun he' ↦ ho _ (.inl ⟨_, he', rfl⟩) (show T ∈ a.p by rwa [ha'])
  have hh' : ∀ j ∈ a.H, j ∉ Z :=
    fun j hj hz' ↦ ho _ (.inr ⟨_, hz', rfl⟩) (hh j hj)
  exact ⟨Sum.inr a, hm _ hne hh' (fun n ↦ (congrFun ha''.symm n).le), ha'⟩

private theorem distinct (u : F.M.Endpt) (hu : F.M.Ordinary u.val) (v : F.N.Endpt) :
    F.M.avg u.val ≠ F.N.avg v.val := by
  intro he
  obtain ⟨A, ha, hc, hs⟩ := hu
  obtain ⟨B, hb, hd⟩ := F.N.support v
  obtain ⟨k, -, -, -, -, -⟩ := F.many false 0 id univ infinite_univ
  let f : F.X → Column := Sum.elim Subtype.val (fun _ ↦ k)
  have hv := F.transfer f Subtype.val ha hb hc hd (p := F.p) (by
    intro i hi
    obtain ⟨j, rfl⟩ := hs hi
    exact ⟨j.property.1, rfl⟩) (fun j _ ↦ j.property.1) he
  obtain ⟨j, i, hi, he'⟩ := Ultrafilter.nonempty_of_mem hv
  obtain ⟨l, rfl⟩ := hs hi
  exact Bool.false_ne_true ((l.property.2.symm.trans (congrArg Column.side he')).trans j.property.2)

private theorem link (i : F.X) (v : F.N.Endpt) (he : F.M.p i = F.N.avg v.val) :
    F.C i ∈ F.M.p i ∧ F.R i ∈ F.N.lift v.val := by
  cases i with
  | inl i =>
    let u : F.M.Endpt := ⟨pure (Sum.inl i), .inr ⟨_, rfl⟩⟩
    have hu : F.M.Ordinary u.val :=
      ⟨{Sum.inl i}, by simp [u], countable_singleton _,
        singleton_subset_iff.mpr (mem_range_self i)⟩
    exact (F.distinct u hu v he).elim
  | inr a => exact a.link v.val (F.N.support v) he

private def links : Links F.M F.N where
  C := F.C
  R := F.R
  ord := by
    rintro _ ⟨i, rfl⟩
    rfl
  apart := F.distinct
  link := F.link
  small := by
    rintro (i | a) m
    · exact univ_mem' fun _ h ↦ h
    exact mem_of_superset (F.N.avoid m _ a.count) fun j hj h ↦ hj (a.small j m h)
  sparse := by
    intro T ht n
    refine ⟨∅, countable_empty, T, ht, 0, ?_⟩
    rintro (i | a) _ h _ j hj m he
    · exact he
    exact h j (a.small j m he) hj
  avoid := by
    intro n m h
    refine ⟨{i | m ≤ F.d i n}, ⟨∅, countable_empty, ∅, countable_empty, m,
      fun _ _ _ h' ↦ h'⟩, {j | n ≤ j.val.h m}, ⟨∅, countable_empty, ∅, countable_empty,
      n, fun _ _ _ h' ↦ h'⟩, ?_⟩
    rintro (i | a) hi j hj hn hm
    · exact hm
    exact (a.gap n hn j m hm h).elim (not_lt_of_ge hi) (not_lt_of_ge hj)

private theorem failure : ¬ IsStronglyCCompactSubset F.M.B :=
  fun h ↦ F.links.not_ccompact
    (h.2 F.N.Space F.N.adm.t35Space _ F.N.ccompact)

end Family

/-- Under CH, a C-compact strongly bounded set need not be strongly C-compact. -/
public theorem op4122 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ SanchisCCompactAndStronglyBoundedIsStronglyCCompact := by
  obtain ⟨F⟩ := family ch
  exact fun h ↦ F.failure
    (h F.M.Space F.M.B F.M.adm.t35Space F.M.ccompact (F.M.strong F.rich))

/-- Under CH, some Tychonoff space has property (b) and fails property (c). -/
public theorem op4351 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SanchisPropertyBWithoutPropertyC := by
  obtain ⟨F⟩ := family ch
  exact ⟨F.M.Space, inferInstance, F.M.property_b F.rich,
    fun h ↦ F.failure (h.2 _ F.M.ccompact)⟩

assert_standard_axioms op4122
assert_standard_axioms op4351

end TopologyByExample.OpenProblems.Resolved.MarkerRows
