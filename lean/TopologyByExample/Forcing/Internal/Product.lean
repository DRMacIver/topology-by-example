/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.IndexedBasis
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Binary products inside a model

Use open rectangles to specify the topology. Any two coded bases give
the same opens via the product of their code sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

theorem forall_mem_prod {X Y : ZFSet.{u}} {P : ZFSet.{u} → Prop} :
    (∀ z ∈ ZFSet.prod X Y, P z) ↔ ∀ x ∈ X, ∀ y ∈ Y, P (ZFSet.pair x y) := by
  refine ⟨fun h _ hx _ hy ↦ h _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩), fun h z hz ↦ ?_⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact h _ hx _ hy

theorem exists_mem_prod {X Y : ZFSet.{u}} {P : ZFSet.{u} → Prop} :
    (∃ z ∈ ZFSet.prod X Y, P z) ↔ ∃ x ∈ X, ∃ y ∈ Y, P (ZFSet.pair x y) := by
  constructor
  · rintro ⟨z, hz, h⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ⟨x, hx, y, hy, h⟩
  · rintro ⟨x, hx, y, hy, h⟩
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, h⟩

/-- Every point of the set has a rectangular open neighbourhood in it. -/
def Rectangular (τ σ U : ZFSet.{u}) : Prop :=
  ∀ z ∈ U, ∃ V ∈ τ, ∃ W ∈ σ, z ∈ ZFSet.prod V W ∧ ZFSet.prod V W ⊆ U

derive_zf Rectangular

/-- The open subsets of a binary product *in the model*. -/
def productOpens (M : Set ZFSet.{u}) [TransitiveZF M] (X τ Y σ : ZFSet.{u}) :=
  ZFSet.sep (Rectangular τ σ) (powersetIn M (ZFSet.prod X Y))

derive_zf productOpens

variable {M : Set ZFSet.{u}} [TransitiveZF M]

namespace IndexedBasis

variable (B C : IndexedBasis M)

/-- Product codes are pairs of codes. -/
def prod : IndexedBasis M where
  carrier := ZFSet.prod B.carrier C.carrier
  index := ZFSet.prod B.index C.index
  carrier_mem := prod_mem B.carrier_mem C.carrier_mem
  index_mem := prod_mem B.index_mem C.index_mem
  holds i x := B.holds (pairLeft i) (pairLeft x) ∧ C.holds (pairRight i) (pairRight x)
  definable := by zfdef [B.definable, C.definable]
  cover x hx := by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨i, hi, hi'⟩ := B.cover _ ha
    obtain ⟨j, hj, hj'⟩ := C.cover _ hb
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, by simpa using And.intro hi' hj'⟩
  refine _ hx _ hi hix _ hj hjx := by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hi
    obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hj
    simp only [pairLeft_pair, pairRight_pair] at hix hjx ⊢
    obtain ⟨m, hm, hma, hu⟩ := B.refine _ ha _ hp hix.1 _ hs hjx.1
    obtain ⟨n, hn, hnb, hv⟩ := C.refine _ hb _ hq hix.2 _ ht hjx.2
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hm, hn⟩, ?_⟩
    simp only [pairLeft_pair, pairRight_pair]
    refine ⟨⟨hma, hnb⟩, fun y hy ↦ ?_⟩
    obtain ⟨c, hc, d, hd, rfl⟩ := ZFSet.mem_prod.mp hy
    simp only [pairLeft_pair, pairRight_pair]
    exact fun ⟨u, v⟩ ↦ ⟨⟨(hu _ hc u).1, (hv _ hd v).1⟩, ⟨(hu _ hc u).2, (hv _ hd v).2⟩⟩

theorem basic_prod (i j : ZFSet.{u}) :
    (B.prod C).basic (ZFSet.pair i j) = ZFSet.prod (B.basic i) (C.basic j) := by
  ext z
  rw [mem_basic]
  constructor
  · rintro ⟨hz, h⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    simp only [prod, pairLeft_pair, pairRight_pair] at h
    exact ZFSet.pair_mem_prod.mpr ⟨B.mem_basic.mpr ⟨hx, h.1⟩, C.mem_basic.mpr ⟨hy, h.2⟩⟩
  · intro h
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
    rw [mem_basic] at hx hy
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hx.1, hy.1⟩, by
      simpa only [prod, pairLeft_pair, pairRight_pair] using And.intro hx.2 hy.2⟩

theorem prod_opens :
    (B.prod C).space.opens = productOpens M B.carrier B.space.opens C.carrier C.space.opens := by
  ext U
  rw [productOpens, ZFSet.mem_sep, mem_powersetIn (prod_mem B.carrier_mem C.carrier_mem)]
  constructor
  · intro hu
    refine ⟨⟨trans (B.prod C).space.opens_mem hu, (B.prod C).space.topology.subset hu⟩,
      fun z hz ↦ ?_⟩
    obtain ⟨k, hk, hzk, hs⟩ := (B.prod C).neighbourhood hu hz
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hk
    rw [basic_prod] at hzk hs
    exact ⟨_, B.basic_open hi, _, C.basic_open hj, hzk, hs⟩
  · rintro ⟨⟨hm, hs⟩, h⟩
    refine (B.prod C).basis.isOpen_iff.mpr ⟨hm, hs, fun z hz ↦ ?_⟩
    obtain ⟨V, hv, W, hw, hzw, hsub⟩ := h z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hzw
    obtain ⟨i, hi, hxi, hi'⟩ := B.neighbourhood hv hx
    obtain ⟨j, hj, hyj, hj'⟩ := C.neighbourhood hw hy
    refine ⟨_, mem_imageOf.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, rfl⟩, ?_⟩
    rw [basic_prod]
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hxi, hyj⟩, fun z _ h ↦ ?_⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
    exact hsub (ZFSet.pair_mem_prod.mpr ⟨hi' ha, hj' hb⟩)

end IndexedBasis

namespace Space

variable (S T : Space M)

/-- Equality of the two underlying sets determines the space. -/
theorem ext {S T : Space M} (hc : S.carrier = T.carrier) (ho : S.opens = T.opens) :
    S = T := by
  cases S
  cases T
  cases hc
  cases ho
  rfl

/-- Any topology is itself an indexed basis. -/
def openBasis : IndexedBasis M where
  carrier := S.carrier
  index := S.opens
  carrier_mem := S.carrier_mem
  index_mem := S.opens_mem
  holds U x := x ∈ U
  definable := by zfdef
  cover _ hx := ⟨_, S.topology.univ_open, hx⟩
  refine _ _ _ hu hx _ hv hy :=
    ⟨_, S.topology.inter hu hv, ZFSet.mem_inter.mpr ⟨hx, hy⟩,
      fun _ _ h ↦ ZFSet.mem_inter.mp h⟩

theorem openBasis_basic {U : ZFSet.{u}} (hu : U ∈ S.opens) : S.openBasis.basic U = U :=
  ZFSet.ext fun _ ↦ S.openBasis.mem_basic.trans
    (and_iff_right_of_imp (fun h ↦ S.topology.subset hu h))

theorem openBasis_opens : S.openBasis.space.opens = S.opens := by
  ext U
  constructor
  · intro hu
    obtain ⟨hm, h⟩ := S.openBasis.isOpen_iff.mp hu
    refine S.open_of_nhds hm fun x hx ↦ ?_
    obtain ⟨V, hv, h, hs⟩ := h x hx
    rw [openBasis_basic S hv] at h hs
    exact ⟨V, hv, h, hs⟩
  · intro hu
    exact S.openBasis_basic hu ▸ S.openBasis.basic_open hu

/-- Binary product with the internal product topology. -/
def prod : Space M where
  carrier := ZFSet.prod S.carrier T.carrier
  opens := productOpens M S.carrier S.opens T.carrier T.opens
  carrier_mem := prod_mem S.carrier_mem T.carrier_mem
  opens_mem := by in_model
  topology := by
    have h := (S.openBasis.prod T.openBasis).space.topology
    rw [IndexedBasis.prod_opens, openBasis_opens, openBasis_opens] at h
    exact h

end Space

theorem IndexedBasis.prod_space (B C : IndexedBasis M) :
    (B.prod C).space = B.space.prod C.space := by
  exact Space.ext rfl (B.prod_opens C)

end TopologyByExample.Forcing.Internal
