/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.FiniteCover
public import TopologyByExample.Forcing.JointPoints.Small

/-!
# A maximal ideal on finite-coordinate open sets

Include all open sets separated from an omitted point and extend to a maximal
family without a finite subcover. This is an ideal by maximality. A countable
collection in the ideal also fails to cover the product. Hence every open set
on finitely many coordinates covered by that collection belongs to the ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel FarRelationRows TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I i J C T U W v : ZFSet.{u}}

theorem ctbl_empty (hI : I ∈ V) : ∅ ∈ ctbl V I :=
  (mem_ctbl hI).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩

theorem ctbl_singleton (hI : I ∈ V) (hi : i ∈ I) : {i} ∈ ctbl V I :=
  (mem_ctbl hI).mpr ⟨singleton_mem (trans hI hi), fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hi,
    isCountableIn_singleton (trans hI hi)⟩

theorem ctbl_insert (hI : I ∈ V) (hi : i ∈ I) (hc : C ∈ ctbl V I) : insert i C ∈ ctbl V I := by
  obtain ⟨hc, hs, h⟩ := (mem_ctbl hI).mp hc
  exact (mem_ctbl hI).mpr ⟨insert_mem (trans hI hi) hc,
    fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (· ▸ hi) (hs ·),
    isCountableIn_insert (trans hI hi) hc h⟩

theorem ctbl_union (hI : I ∈ V) (hu : U ∈ ctbl V I) (hw : W ∈ ctbl V I) :
    U ∪ W ∈ ctbl V I := by
  obtain ⟨hu, hs, hc⟩ := (mem_ctbl hI).mp hu
  obtain ⟨hw, hs', hc'⟩ := (mem_ctbl hI).mp hw
  exact (mem_ctbl hI).mpr ⟨union_mem hu hw, fun _ h ↦
    (ZFSet.mem_union.mp h).elim (hs ·) (hs' ·), isCountableIn_union hu hw hc hc'⟩

theorem ctbl_finite (hI : I ∈ V) (hv : v ∈ finSubsetsIn V I) : v ∈ ctbl V I := by
  obtain ⟨hv, hs, hf⟩ := (mem_finSubsetsIn hI).mp hv
  exact (mem_ctbl hI).mpr ⟨hv, hs, isCountableIn_of_isFiniteIn hv hf⟩

/-- A maximal family of open sets without a finite subcover containing
all open sets separated from an omitted point. -/
structure Ideal (V : Set ZFSet.{u}) [TransitiveModel V] (I J : ZFSet.{u}) : Prop
    extends System V I where
  /-- No finite subcover, and maximal. -/
  maximal : FiniteCover.Maximal V (tuples V I) (basis V I) J
  /-- Open sets separated from an omitted point belong to the ideal. -/
  small : ∀ {i U}, i ∈ I → U ∈ basis V I → SmallAt V i U → U ∈ J

theorem System.exists_ideal (S : System V I) : ∃ J, Ideal V I J := by
  have hI := S.mem
  have hb := basis_mem hI
  let A := ZFSet.sep (fun U ↦ ∃ i ∈ I, SmallAt V i U) (basis V I)
  have ha : A ∈ V := sep_mem_of_definable (by zfdef [definable_smallAt]) hb
  obtain ⟨J, hj, hs⟩ := FiniteCover.exists_maximal (tuples_mem hI) hb ha ZFSet.sep_subset
    fun _ hf hs ↦ S.avoid_small hf fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).2
  exact ⟨J, S, hj, fun {_ _} hi hu h ↦ hs (ZFSet.mem_sep.mpr ⟨hu, _, hi, h⟩)⟩

namespace Ideal

variable (H : Ideal V I J)
include H

theorem memJ : J ∈ V := H.maximal.mem

theorem sub : J ⊆ basis V I := H.maximal.sub

theorem avoid (hc : C ∈ ctbl V J) :
    ∃ x ∈ tuples V I, ∀ U ∈ C, x ∉ U := by
  obtain ⟨hc, hs, hcc⟩ := (mem_ctbl H.memJ).mp hc
  have hb := basis_mem H.mem
  refine H.avoid_countable ((mem_ctbl hb).mpr ⟨hc, fun _ h ↦ H.sub (hs h), hcc⟩)
    fun F hf ↦ ?_
  obtain ⟨hf, hf'⟩ := (mem_finSubsetsIn_iff hc).mp hf
  have hs' : F ⊆ J := fun _ h ↦ hs (hf h)
  exact H.maximal.avoids F (mem_finSubsetsIn_of_finite hb hf' fun _ h ↦ H.sub (hs' h)) hs'

theorem avoid_one (hu : U ∈ J) : ∃ x ∈ tuples V I, x ∉ U := by
  obtain ⟨x, hx, h⟩ := H.avoid (ctbl_singleton H.memJ hu)
  exact ⟨x, hx, h U (ZFSet.mem_singleton.mpr rfl)⟩

theorem of_covered (hu : U ∈ basis V I) (hc : C ∈ ctbl V J) (h : U ⊆ ZFSet.sUnion C) :
    U ∈ J := by
  by_contra hn
  obtain ⟨F, hf, hs, hp⟩ := H.maximal.covers U hu hn
  have hf' := mem_finSubsetsIn_of_finite H.memJ (finite_of_mem_finSubsetsIn (basis_mem H.mem) hf) hs
  obtain ⟨x, hx, he⟩ := H.avoid (ctbl_union H.memJ hc (ctbl_finite H.memJ hf'))
  have hn : x ∉ U := by
    intro h'
    obtain ⟨W, hw, h⟩ := ZFSet.mem_sUnion.mp (h h')
    exact he _ (ZFSet.mem_union.mpr (.inl hw)) h
  obtain ⟨W, hw, h⟩ := hp x hx hn
  exact he _ (ZFSet.mem_union.mpr (.inr hw)) h

theorem empty : ∅ ∈ J :=
  H.of_covered (basis_empty H.mem) (ctbl_empty H.memJ) (ZFSet.empty_subset _)

theorem down (hu : U ∈ basis V I) (hw : W ∈ J) (hs : U ⊆ W) : U ∈ J :=
  H.of_covered hu (ctbl_singleton H.memJ hw)
    fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_singleton.mpr rfl, hs h⟩

theorem union (hu : U ∈ J) (hw : W ∈ J) : U ∪ W ∈ J := by
  refine H.of_covered (basis_union H.mem (H.sub hu) (H.sub hw))
    (ctbl_insert H.memJ hu (ctbl_singleton H.memJ hw)) fun x hx ↦ ?_
  rcases ZFSet.mem_union.mp hx with h | h
  · exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_insert _ _, h⟩
  · exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_pair.mpr (.inr rfl), h⟩

theorem sUnion (hv : v ∈ finSubsetsIn V I) (hc : C ∈ ctbl V J) (hs : C ⊆ opens V I v) :
    ZFSet.sUnion C ∈ J :=
  H.of_covered ((mem_basis H.mem).mpr ⟨v, hv, opens_sUnion H.mem (trans (ctbl_mem H.memJ) hc) hs⟩)
    hc fun _ h ↦ h

theorem compl (hu : U ∈ basis V I) (hn : U ∉ J) :
    ∃ W ∈ J, ∀ x ∈ tuples V I, x ∉ W → x ∈ U := by
  obtain ⟨F, hf, hs, hp⟩ := H.maximal.covers U hu hn
  have hf' := mem_finSubsetsIn_of_finite H.memJ (finite_of_mem_finSubsetsIn (basis_mem H.mem) hf) hs
  exact ⟨_, H.of_covered (basis_sUnion H.mem hf) (ctbl_finite H.memJ hf') (fun _ h ↦ h),
    fun x hx hn ↦ Classical.byContradiction fun h ↦ hn (ZFSet.mem_sUnion.mpr (hp x hx h))⟩

end Ideal

end TopologyByExample.Forcing.CompactPoints.Joint
