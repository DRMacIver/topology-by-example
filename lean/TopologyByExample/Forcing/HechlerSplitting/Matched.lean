/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Pairing
public import TopologyByExample.Forcing.HechlerSplitting.Twin

/-!
# Matching the coordinates of two filters

The relation matching codes at a stage may depend on the two earlier
filters. For a pair of generic filters agreeing on all matched codes,
one extension contains the other as soon as the matching is total
in the right direction and can be read from the earlier filters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

/-- A relation on codes at a stage, depending on two earlier filters. -/
abbrev CoordinateMatch := ZFSet.{u} → Set ZFSet.{u} → Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop

variable {M : CTM.{u}} {B : Book M} {R : CoordinateMatch.{u}} {α β : ZFSet.{u}}
  {G H : Set ZFSet.{u}}

/-- The coordinate at any earlier stage is generic over the extension up to that stage. -/
theorem coord_generic (hi : B.Index α) (hg : IsGeneric (B.poset hi) G)
    (hβ : β ∈ α) (hgood : B.Good β) :
    Hechler.IsGenericSet (B.ext β (B.res G β)) (aleph1In M.carrier)
      (B.rel (B.index_subset hi hβ) (B.res G β)) (B.coord G β) := by
  have hj := B.index_of_mem hi hβ
  have hk := B.index_succ (B.index_subset hi hβ)
  have hs : insert β β ⊆ α := fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (fun e ↦ e ▸ hβ)
    (fun h ↦ B.subset_of_mem hi hβ h)
  have h := coord_isGenericSet (B.index_subset hi hβ) hgood (res_generic hi hk hs hg)
  rwa [res_res hk hj (subset_insert_self β), coord_res hi hk hs hg (ZFSet.mem_insert _ _)] at h

/-- Corresponding codes belong to the two coordinates simultaneously. -/
def Matched (B : Book M) (R : CoordinateMatch.{u}) (α : ZFSet.{u}) (G H : Set ZFSet.{u}) : Prop :=
  ∀ β ∈ α, ∀ i ∈ aleph1In M.carrier, ∀ j ∈ aleph1In M.carrier,
    R β (B.res G β) (B.res H β) i j → (i ∈ B.coord G β ↔ j ∈ B.coord H β)

theorem matched_res (hi : B.Index α) (hj : B.Index β) (hs : β ⊆ α)
    (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H) :
    B.Matched R β (B.res G β) (B.res H β) ↔ B.Matched R β G H := by
  refine forall₂_congr fun δ hδ ↦ ?_
  have hj' := B.index_of_mem hj hδ
  have h := B.subset_of_mem hj hδ
  rw [coord_res hi hj hs hg hδ, coord_res hi hj hs hh hδ, res_res hj hj' h, res_res hj hj' h]

theorem Matched.res (h : B.Matched R α G H) (hi : B.Index α) (hj : B.Index β) (hs : β ⊆ α)
    (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H) :
    B.Matched R β (B.res G β) (B.res H β) :=
  (matched_res hi hj hs hg hh).mpr fun _ hβ ↦ h _ (hs hβ)

/-- The matching is symmetric and transports the orders up to the given stage. -/
structure Transports (B : Book M) (R : CoordinateMatch.{u}) (α : ZFSet.{u}) : Prop where
  symm : ∀ {β G H i j}, R β G H i j → R β H G j i
  move : ∀ β ∈ α, ∀ hβ : β ∈ aleph2In M.carrier, ∀ {G H},
    IsGeneric (B.poset (B.index_lt hβ)) G → IsGeneric (B.poset (B.index_lt hβ)) H →
    B.Matched R β G H →
      Pairing.Transport (aleph1In M.carrier) (B.rel hβ G) (B.rel hβ H) (R β G H)

theorem Transports.mono (h : B.Transports R α) (hs : β ⊆ α) : B.Transports R β :=
  ⟨h.symm, fun _ hβ ↦ h.move _ (hs hβ)⟩

theorem Transports.swap (h : B.Transports R α) (hm : B.Matched R α G H) : B.Matched R α H G :=
  fun β hβ i hi j hj hp ↦ (hm β hβ j hj i hi (h.symm hp)).symm

/-- Every code at an earlier stage has a match. -/
theorem Transports.total (h : B.Transports R α) (hi : B.Index α)
    (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H)
    (hm : B.Matched R α G H) (hβ : β ∈ α) {i : ZFSet.{u}} (hv : i ∈ aleph1In M.carrier) :
    ∃ j ∈ aleph1In M.carrier, R β (B.res G β) (B.res H β) i j := by
  have hj := B.index_of_mem hi hβ
  have hs := B.subset_of_mem hi hβ
  exact (h.move β hβ (B.index_subset hi hβ) (res_generic hi hj hs hg) (res_generic hi hj hs hh)
    (hm.res hi hj hs hg hh)).total _ hv

theorem Transports.reverse (h : B.Transports R α) (hi : B.Index α)
    (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H)
    (hm : B.Matched R α G H) (hβ : β ∈ α) {j : ZFSet.{u}} (hv : j ∈ aleph1In M.carrier) :
    ∃ i ∈ aleph1In M.carrier, R β (B.res G β) (B.res H β) i j :=
  let ⟨i, hi, ht⟩ := h.total hi hh hg (h.swap hm) hβ hv
  ⟨i, hi, h.symm ht⟩

/-- Matching the codes recovers the earlier coordinate filters if every code has a match. -/
theorem Matched.mem_iff (h : B.Matched R α G H) (hβ : β ∈ α)
    {j : ZFSet.{u}} (hj : j ∈ aleph1In M.carrier)
    (ht : ∃ i ∈ aleph1In M.carrier, R β (B.res G β) (B.res H β) i j) :
    (∃ i ∈ aleph1In M.carrier, i ∈ B.coord G β ∧ R β (B.res G β) (B.res H β) i j) ↔
      j ∈ B.coord H β := by
  refine ⟨fun ⟨_, hi, hi', he⟩ ↦ (h β hβ _ hi j hj he).mp hi', fun hj' ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := ht
  exact ⟨i, hi, (h β hβ _ hi j hj he).mpr hj', he⟩

/-- Read membership of the second filter in the extension by the first. -/
theorem Matched.ext_sub (h : B.Matched R α G H) (hi : B.Index α)
    (hg : IsGeneric (B.poset hi) G) (hh : IsGeneric (B.poset hi) H)
    (he : ∀ β ∈ α, B.ext β (B.res G β) = B.ext β (B.res H β))
    (ht : ∀ β ∈ α, ∀ j ∈ aleph1In M.carrier, ∃ i ∈ aleph1In M.carrier,
      R β (B.res G β) (B.res H β) i j)
    {U : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 (B.ext α G) U)
    (hu : ∀ β ∈ α, ∀ j ∈ aleph1In M.carrier, ∀ S,
      (∀ p ∈ fsDomain M.carrier β, p ∈ S ↔ p ∈ H) →
      (U S β j ↔ ∃ i ∈ aleph1In M.carrier,
        i ∈ B.coord G β ∧ R β (B.res G β) (B.res H β) i j)) :
    B.ext α H ⊆ B.ext α G := by
  by_cases h0 : α = ∅
  · subst α
    have he : G = H := by
      have all {K} (hk : IsGeneric (B.poset hi) K) {p} (h : p ∈ fsDomain M.carrier ∅) : p ∈ K :=
        (mem_iff_coord hi hk h).mpr fun β _ hx ↦
          (ZFSet.notMem_empty β (pair_mem_condition hi h hx).1).elim
      exact Set.ext fun _ ↦ ⟨fun hx ↦ all hh (hg.subset hx), fun hx ↦ all hg (hh.subset hx)⟩
    exact he ▸ Set.Subset.rfl
  exact ext_subset_of_read hi (empty_mem_of_isOrdinal (B.index_ordinal hi) h0) hg hh
    (fun β hβ _ ↦ he β hβ) hd fun β hβ _ j hj S hs ↦
      (hu β hβ j hj S hs).trans (h.mem_iff hβ hj (ht β hβ j hj))

end TopologyByExample.Forcing.Book
