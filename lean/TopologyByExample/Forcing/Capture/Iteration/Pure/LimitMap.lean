/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Suffix
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Matches

/-!
# Gluing maps of guided iterations at a limit

An internal table of complete embeddings on proper prefixes determines
the image of every condition by taking the union of its prefix images.
Exact preservation of guide letters above the starting cut guarantees
admissibility at the limit. The initial part of a guide can change,
as it does when one embeds the ground forcing into a larger one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
  {i j k δ f g p n : ZFSet.{u}} {K : C.Iter f δ} {L : C.Iter g δ}

/-- Data on proper prefixes of two iterations with the same system of guides. -/
structure LimitMap (K : C.Iter f δ) (L : C.Iter g δ) (i : ZFSet.{u}) where
  first : i ∈ δ
  limit : ∀ j ∈ δ, insert j j ∈ δ
  /-- A common internal table of the graphs of the prefix maps. -/
  book : ZFSet.{u}
  mem : book ∈ V
  /-- Complete embeddings at all proper cuts extending the first cut. -/
  stage : ∀ j, ∀ hj : j ∈ δ, i ⊆ j →
    CompleteEmbedding (K.stage j hj).poset (L.stage j hj).poset
  graph : ∀ j, ∀ hj : j ∈ δ, ∀ hij : i ⊆ j, (stage j hj hij).fn = apply book j
  /-- The embeddings commute with cutting a condition down. -/
  cut : ∀ j ∈ δ, ∀ k ∈ δ, i ⊆ j → j ⊆ k → ∀ p ∈ C.pool k,
    restrict (apply (apply book k) p) j = apply (apply book j) (restrict p j)
  /-- The support and every guide letter are preserved after the initial cut. -/
  letter : ∀ j ∈ δ, i ⊆ j → ∀ p ∈ C.pool j, ∀ k ∉ i, ∀ n,
    ZFSet.pair k n ∈ guide (apply (apply book j) p) C.indices ↔
      ZFSet.pair k n ∈ guide p C.indices

namespace LimitMap

variable (D : LimitMap K L i)

include D in
/-- A proper cut containing a prescribed coordinate and extending the initial cut. -/
theorem after (hk : k ∈ δ) : ∃ j ∈ δ, i ⊆ j ∧ k ∈ j := by
  have hj := D.limit k hk
  rcases (K.ord.mem D.first).mem_or_subset (K.ord.mem hj) with h | h
  · exact ⟨_, hj, (K.ord.mem hj).isTransitive _ h, ZFSet.mem_insert _ _⟩
  exact ⟨i, D.first, fun _ hx ↦ hx, h (ZFSet.mem_insert _ _)⟩

/-- Image of the restriction to a proper cut. -/
def part (j p : ZFSet.{u}) := apply (apply D.book j) (restrict p j)

theorem part_valid (hj : j ∈ δ) (hij : i ⊆ j) (hp : C.Valid δ p) :
    C.Valid j (D.part j p) := by
  rw [part, ← D.graph j hj hij]
  exact mem_pool.mp ((D.stage j hj hij).apply_mem_P (mem_pool.mpr (hp.cut (trans K.mem hj))))

theorem cut_part (hj : j ∈ δ) (hk : k ∈ δ) (hij : i ⊆ j) (hjk : j ⊆ k)
    (hp : C.Valid δ p) : restrict (D.part k p) j = D.part j p := by
  rw [part, D.cut j hj k hk hij hjk _ (mem_pool.mpr (hp.cut (trans K.mem hk))),
    restrict_twice hjk, part]

/-- The union of the coherent prefix images. -/
def map (p : ZFSet.{u}) :=
  ZFSet.sep (fun z ↦ ∃ j ∈ δ, i ⊆ j ∧ z ∈ D.part j p) (ZFSet.prod C.κ (entries V wide))

theorem map_mem (hp : p ∈ V) : D.map p ∈ V := by
  have hi := trans K.mem D.first
  have hδ := K.mem
  have hf := D.mem
  unfold map part
  exact sep_mem_of_definable (by zfdef [apply_def (V := V), apply_internal (V := V)])
    (prod_mem C.sys.coords (entries_mem wide))

/-- The union operation has a definable graph. -/
theorem map_def : Definable2 V (fun p q ↦ q = D.map p) := by
  have hi := trans K.mem D.first
  have hδ := K.mem
  have hf := D.mem
  have he := prod_mem C.sys.coords (entries_mem wide)
  have hd : Definable2 V (fun p q ↦ ∀ z ∈ V, z ∈ q ↔ z ∈ ZFSet.prod C.κ (entries V wide) ∧
      ∃ j ∈ δ, i ⊆ j ∧ z ∈ D.part j p) := by
    unfold part
    zfdef [apply_def (V := V), apply_internal (V := V)]
  refine hd.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = D.map (ρ 0)
  rw [internal_ext (hρ 1) (D.map_mem (hρ 0))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl (by rw [map, ZFSet.mem_sep])

/-- Restriction of the union recovers every prefix image. -/
theorem cut_map (hj : j ∈ δ) (hij : i ⊆ j) (hp : C.Valid δ p) :
    restrict (D.map p) j = D.part j p := by
  ext z
  constructor
  · intro h
    obtain ⟨hz, he⟩ := mem_restrict.mp h
    obtain ⟨k, hk, hik, hzk⟩ := (ZFSet.mem_sep.mp hz).2
    rcases (K.ord.mem hj).mem_or_subset (K.ord.mem hk) with h | h
    · rw [← D.cut_part hj hk hij ((K.ord.mem hk).isTransitive _ h) hp]
      exact mem_restrict.mpr ⟨hzk, he⟩
    rw [← D.cut_part hk hj hik h hp] at hzk
    exact (mem_restrict.mp hzk).1
  intro hz
  have hv := D.part_valid hj hij hp
  refine mem_restrict.mpr ⟨ZFSet.mem_sep.mpr ⟨hv.sub hz, j, hj, hij, hz⟩, ?_⟩
  obtain ⟨a, e, rfl⟩ := hv.fn.1 _ hz
  exact ⟨_, hv.bound (mem_dom.mpr ⟨_, hz⟩), _, rfl⟩

/-- The union preserves the suffix guide letter by letter. -/
theorem map_letter (hp : C.Valid δ p) (hk : k ∈ δ) (hki : k ∉ i) :
    ZFSet.pair k n ∈ guide (D.map p) C.indices ↔ ZFSet.pair k n ∈ guide p C.indices := by
  obtain ⟨j, hj, hij, hkj⟩ := D.after hk
  have he (q : ZFSet.{u}) : ZFSet.pair k n ∈ guide (restrict q j) C.indices ↔
      ZFSet.pair k n ∈ guide q C.indices := by
    rw [guide_restrict, pair_mem_restrict, and_iff_left hkj]
  rw [← he (D.map p), D.cut_map hj hij hp, part, D.letter j hj hij _
    (mem_pool.mpr (hp.cut (trans K.mem hj))) k hki n, he]

private theorem bound (hp : C.Valid δ p) : dom (D.map p) ⊆ δ := by
  intro k hk
  obtain ⟨a, ha⟩ := mem_dom.mp hk
  obtain ⟨j, hj, hij, h⟩ := (ZFSet.mem_sep.mp ha).2
  exact K.ord.isTransitive _ hj ((D.part_valid hj hij hp).bound (mem_dom.mpr ⟨_, h⟩))

/-- The image guide is the old guide with its initial part replaced. -/
theorem guide_map (hp : C.Valid δ p) :
    guide (D.map p) C.indices = guide (splice δ i p (D.part i p)) C.indices := by
  rw [splice, guide_union, guide_restrict, ← D.cut_map D.first (fun _ h ↦ h) hp, guide_restrict]
  ext z
  rw [ZFSet.mem_union]
  constructor
  · intro hz
    obtain ⟨k, hk, n, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    by_cases h : k ∈ i
    · exact .inl (pair_mem_restrict.mpr ⟨hz, h⟩)
    have hδ := D.bound hp hk
    exact .inr (pair_mem_restrict.mpr
      ⟨(D.map_letter hp hδ h).mp hz, ZFSet.mem_sdiff.mpr ⟨hδ, h⟩⟩)
  rintro (h | h)
  · exact (mem_restrict.mp h).1
  obtain ⟨hz, k, hk, n, rfl⟩ := mem_restrict.mp h
  exact (D.map_letter hp (ZFSet.mem_sdiff.mp hk).1 (ZFSet.mem_sdiff.mp hk).2).mpr hz

/-- The glued condition belongs to the target pool. -/
theorem valid (hp : C.Valid δ p) : C.Valid δ (D.map p) := by
  refine ⟨D.map_mem hp.mem, ZFSet.sep_subset, ⟨?_, ?_⟩, D.bound hp, ?_⟩
  · intro z hz
    obtain ⟨k, -, e, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
    exact ⟨k, e, rfl⟩
  · intro k a b ha hb
    obtain ⟨j, hj, hij, hkj⟩ := D.after (D.bound hp (mem_dom.mpr ⟨_, ha⟩))
    have h := D.part_valid hj hij hp
    rw [← D.cut_map hj hij hp] at h
    exact h.fn.2 k a b (pair_mem_restrict.mpr ⟨ha, hkj⟩) (pair_mem_restrict.mpr ⟨hb, hkj⟩)
  rw [D.guide_map hp]
  exact (hp.splice (D.part_valid D.first (fun _ h ↦ h) hp) K.mem (trans K.mem D.first)
    (K.ord.isTransitive _ D.first)).pattern

end LimitMap

end TopologyByExample.Forcing.CaptureIteration.Plan
