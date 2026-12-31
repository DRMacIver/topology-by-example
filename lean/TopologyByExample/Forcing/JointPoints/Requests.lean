/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Iteration

/-!
# A countable directed set of requests

A request specifies a finite set of coordinates which must be included and a
function for enlarging small open sets on any finite support. Both must belong
to the elementary submodel. Requests increase by including more coordinates
and taking pointwise larger open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K θ v f g r s t U W F G : ZFSet.{u}}

theorem enlarges_iff : Enlarges V I J f ↔ f ∈ maps V I J ∧
    ∀ v ∈ finSubsetsIn V I, ∀ F ∈ J, F ∈ opens V I v →
      value f v F ∈ opens V I v ∧ F ⊆ value f v F :=
  ⟨fun h ↦ ⟨h.mem, fun _ hv _ hj ho ↦ h.grows hv hj ho⟩, fun h ↦
    ⟨h.1, fun {_ _} hv hj ho ↦ h.2 _ hv _ hj ho⟩⟩

theorem def_enlarges (hI : I ∈ V) (hj : J ∈ V) : Definable1 V (Enlarges V I J) := by
  have hm := maps_mem hI hj
  have hf := finSubsetsIn_mem hI
  have ho := definable_opens hI
  change Definable1 V fun f ↦ Enlarges V I J f
  simp only [enlarges_iff, value]
  zfdef [ho]

theorem def_dominates (hI : I ∈ V) (hj : J ∈ V) : Definable2 V (Dominates V I J) := by
  have hf := finSubsetsIn_mem hI
  have ho := definable_opens hI
  unfold Dominates value
  zfdef [ho]

/-- The requests in the given submodel. -/
def requests (V : Set ZFSet.{u}) [TransitiveModel V] (I J K : ZFSet.{u}) :=
  ZFSet.sep (fun r ↦ r = ZFSet.pair (fst r) (snd r) ∧ fst r ∈ finSubsetsIn V I ∧
    Enlarges V I J (snd r)) K

/-- Each part of a request belongs to the submodel. -/
structure Request (V : Set ZFSet.{u}) [TransitiveModel V] (I J K r : ZFSet.{u}) : Prop where
  /-- The request is a pair. -/
  eq : r = ZFSet.pair (fst r) (snd r)
  /-- The support is finite. -/
  finite : fst r ∈ finSubsetsIn V I
  /-- The support belongs to the submodel. -/
  support : fst r ∈ K
  /-- The function enlarges opens within the ideal. -/
  func : Enlarges V I J (snd r)
  /-- The function belongs to the submodel. -/
  graph : snd r ∈ K

/-- The two requirements for increasing a request. -/
def Above (V : Set ZFSet.{u}) [TransitiveModel V] (I J s r : ZFSet.{u}) :=
  fst r ⊆ fst s ∧ Dominates V I J (snd s) (snd r)

theorem Above.refl : Above V I J r r := ⟨fun _ h ↦ h, .refl⟩

theorem Above.trans (h : Above V I J t s) (h' : Above V I J s r) : Above V I J t r :=
  ⟨fun _ ha ↦ h.1 (h'.1 ha), h.2.trans h'.2⟩

theorem def_above (hI : I ∈ V) (hj : J ∈ V) : Definable2 V (Above V I J) :=
  .and (.subset' (defTerm_fst (.var 1)) (defTerm_fst (.var 0)))
    ((def_dominates hI hj).app (defTerm_snd (.var 0)) (defTerm_snd (.var 1)))

theorem request_pair (hv : v ∈ finSubsetsIn V I) (hk : v ∈ K)
    (hf : Enlarges V I J f) (hfk : f ∈ K) : Request V I J K (ZFSet.pair v f) := by
  constructor <;> simp only [fst_pair, snd_pair] <;> assumption

namespace Context

variable (M : Context V I J θ K)
include M

theorem requests_mem : requests V I J K ∈ V := by
  have hI := M.trans M.indices
  have hj := M.trans M.ideal
  refine sep_mem_of_definable ?_ M.elem.1
  exact .and (.eq' (.var 0) (.pair (defTerm_fst (.var 0)) (defTerm_snd (.var 0)))) (.and
    (.mem' (defTerm_fst (.var 0)) (.const (finSubsetsIn_mem hI)))
    ((def_enlarges hI hj).app (defTerm_snd (.var 0))))

theorem mem_requests : r ∈ requests V I J K ↔ Request V I J K r := by
  rw [requests, ZFSet.mem_sep]
  constructor
  · rintro ⟨hr, he, hv, hf⟩
    have h := M.unpair (show ZFSet.pair (fst r) (snd r) ∈ K from he ▸ hr)
    exact ⟨he, hv, h.1, hf, h.2⟩
  · intro hr
    exact ⟨hr.eq ▸ M.pair hr.support hr.graph, hr.eq, hr.finite, hr.func⟩

theorem countable_requests : IsCountableIn V (requests V I J K) :=
  isCountableIn_of_subset M.requests_mem M.elem.1 ZFSet.sep_subset M.elem.2.1

theorem empty : (∅ : ZFSet.{u}) ∈ K :=
  M.finite_mem M.indices (by simp) fun _ h ↦ (ZFSet.notMem_empty _ h).elim

theorem initial_request (H : Ideal V I J) : ∃ r, Request V I J K r := by
  obtain ⟨f, hk, hf, -⟩ := M.add_map H H.empty M.empty
  exact ⟨_, request_pair (empty_mem_finSubsetsIn H.mem) M.empty hf hk⟩

theorem upper_request (H : Ideal V I J) (hr : Request V I J K r) (hs : Request V I J K s) :
    ∃ t, Request V I J K t ∧ Above V I J t r ∧ Above V I J t s := by
  obtain ⟨g, hg, he, h, h'⟩ := M.upper_map H hr.func hr.graph hs.func hs.graph
  refine ⟨_, request_pair (union_mem_finSubsetsIn H.mem hr.finite hs.finite)
    (union_model M.toModel hr.support hs.support) he hg, ?_⟩
  simp only [Above, fst_pair, snd_pair]
  exact ⟨⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h), h⟩,
    ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inr h), h'⟩⟩

theorem common_request (H : Ideal V I J) (hF : F ∈ finSubsetsIn V (requests V I J K)) :
    ∃ r, Request V I J K r ∧ ∀ s ∈ F, Above V I J r s := by
  refine fin_induction M.requests_mem hF
    (P := fun F ↦ ∃ r, Request V I J K r ∧ ∀ s ∈ F, Above V I J r s) ?_ ?_
  · obtain ⟨r, hr⟩ := M.initial_request H
    exact ⟨r, hr, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  intro s hs F _ ih
  obtain ⟨r, hr, h⟩ := ih
  obtain ⟨t, ht, htr, hts⟩ := M.upper_request H hr (M.mem_requests.mp hs)
  refine ⟨t, ht, fun u hu ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hu with rfl | hu
  exacts [hts, htr.trans (h _ hu)]

theorem add_support (H : Ideal V I J) (hr : Request V I J K r)
    (hv : v ∈ finSubsetsIn V I) (hk : v ∈ K) :
    ∃ t, Request V I J K t ∧ Above V I J t r ∧ v ⊆ fst t := by
  exact ⟨_, request_pair (union_mem_finSubsetsIn H.mem hr.finite hv)
    (union_model M.toModel hr.support hk) hr.func hr.graph, by
      simp only [Above, fst_pair, snd_pair]
      exact ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h), .refl⟩, by
        rw [fst_pair]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

end Context

end TopologyByExample.Forcing.CompactPoints.Joint
