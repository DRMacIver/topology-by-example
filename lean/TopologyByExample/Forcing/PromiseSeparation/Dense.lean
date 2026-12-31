/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Poset
public import TopologyByExample.Forcing.PromiseSeparation.Union
import TopologyByExample.Forcing.PartitionPromise.Ray

/-!
# Capturing a tail of the promise families in a generic filter

Fix a condition `(T,F)` in the generic filter. Suppose the families `Fₑ` eventually give conditions
with the same tree, and through every old point they eventually promise only members of `F`.
Then the conditions `(T,Fₑ)` belong to the generic filter on a tail.

Given a stronger condition `(S,H)`, use one old branch in every cone of `S`. Above a common bound,
each new promise still misses a smaller cone in every cone of `S`. The union of the families
above this bound is point-countable, so we can add the whole union to `H` at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel PartitionPromise PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T F S H W J : ZFSet.{u}}

private theorem exists_branch (hp : ZFSet.pair S H ∈ (promisePoset V).P) :
    ∃ x ∈ V, IsPoint x ∧ Branch S x := by
  let Q := promisePoset V
  have he : PartitionPromise.Pool V Q.P (ZFSet.prod ZFSet.omega Q.P) :=
    ⟨Q.P_mem, prod_mem omega_mem Q.P_mem, fun _ h ↦ h, fun _ _ hr _ ht ↦ (cone_le hr ht).mem_left,
      fun _ hn r hr ↦ ⟨r, ZFSet.pair_mem_prod.mpr ⟨hn, hr⟩, .refl hr⟩,
      fun _ _ h ↦ (ZFSet.pair_mem_prod.mp h).2⟩
  obtain ⟨_, _, x, hx, hl, hr, -⟩ := PartitionPromise.exists_ray he hp (empty_mem V)
    (fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim) fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  exact ⟨x, hx, hr.point, fun t ht htx ↦ (PartitionPromise.le_iff.mp hl).2.2.1
    (hr.branch t ht htx)⟩

private theorem thin_on_tail (hW : W = aleph1In V) (hJ : J ∈ V)
    (hp : ZFSet.pair S H ∈ (promisePoset V).P) (ht : Thin V F S)
    (hr : OnTail W fun e ↦ Rows V (apply J e))
    (hb : ∀ x ∈ V, IsPoint x → OnTail W fun e ↦ ∀ a ∈ apply J e, Branch a x → a ∈ F) :
    OnTail W fun e ↦ Thin V (apply J e) S := by
  have hS := ht.1.1
  have hc := isCountableIn_of_subset hS rndBinSeqs_mem ht.1.2.1 isCountableIn_rndBinSeqs
  let R (t e : ZFSet.{u}) := ∀ a ∈ apply J e, ∃ s ∈ S, t ⊆ s ∧ s ∉ a
  have hall : OnTail W fun e ↦ ∀ t ∈ S, R t e := by
    refine OnTail.all hW hS hc (R := R) (by zfdef) fun t htS ↦ ?_
    obtain ⟨x, hx, hxp, hxs⟩ := exists_branch (cone_le hp htS).mem_left
    refine (hr.and (hb _ hx hxp) (hW ▸ isOrdinal_aleph1In)).mono fun e _ h a ha ↦ ?_
    by_cases hax : Branch a x
    · exact ht.2 a (h.2 a ha hax) t htS
    · unfold Branch at hax
      push Not at hax
      obtain ⟨s, hs, hsx, hsa⟩ := hax
      obtain ⟨hsS, hst | hts⟩ := ZFSet.mem_sep.mp (hxs s hs hsx)
      · exact ⟨t, htS, fun _ h ↦ h, fun ht' ↦ hsa (h.1.pre a ha t ht' s hs hst)⟩
      · exact ⟨s, hsS, hts, hsa⟩
  exact hall.mono fun _ _ h ↦ ⟨ht.1, fun a ha t ht ↦ h _ ht _ ha⟩

/-- A generic filter containing `(T,F)` captures all sufficiently late conditions with tree
`T` if the promises through each point eventually belong to `F`. -/
theorem mem_on_tail {K : Set ZFSet.{u}} (hK : IsGeneric (promisePoset V) K)
    (hp : ZFSet.pair T F ∈ K) (hW : W = aleph1In V) (hJ : J ∈ V)
    (hr : OnTail W fun e ↦ ZFSet.pair T (apply J e) ∈ (promisePoset V).P)
    (hb : ∀ x ∈ V, IsPoint x → OnTail W fun e ↦ ∀ a ∈ apply J e, Branch a x → a ∈ F) :
    OnTail W fun e ↦ ZFSet.pair T (apply J e) ∈ K := by
  have hWV : W ∈ V := hW ▸ aleph1In_mem
  have hT := (PartitionPromise.mem_iff.mp (hK.subset hp)).2.1.1
  have hle := definable_le (promisePoset V)
  let R (r : ZFSet.{u}) := OnTail W fun e ↦ (promisePoset V).Le r (ZFSet.pair T (apply J e))
  have hR : Definable1 V R := by unfold R OnTail; zfdef [hle]
  suffices hx : ∀ q ∈ (promisePoset V).P, (promisePoset V).Le q (ZFSet.pair T F) →
      ∃ r ∈ (promisePoset V).P, (promisePoset V).Le r q ∧ R r by
    obtain ⟨r, hr, hs, -⟩ := hK.meets_definable_denseBelow hp hR hx
    exact hs.mono fun _ _ hl ↦ hK.upward hr hl.mem_right hl
  intro q hq hl
  obtain ⟨S, H, rfl⟩ := exists_pair hq
  obtain ⟨⟨hH, hS⟩, ⟨hF, -⟩, hST, ht⟩ := PartitionPromise.le_iff.mp hl
  have ht' := thin_on_tail hW hJ hq (ht S (fun _ h ↦ h) hS)
    (hr.mono fun _ _ h ↦ (PartitionPromise.mem_iff.mp h).1) hb
  obtain ⟨d, hd, hd'⟩ := hr.and ht' (hW ▸ isOrdinal_aleph1In)
  obtain ⟨U, hU, hu⟩ := rows_of_tail hW hd hJ hF
    (fun _ he hn ↦ (PartitionPromise.mem_iff.mp (hd' _ he hn).1).1) hb
  have hUS : Thin V U S := by
    refine ⟨hS.1, fun a ha ↦ ?_⟩
    obtain ⟨e, he, hn, ha⟩ := (hu a).mp ha
    exact (hd' e he hn).2.2 a ha
  have h' := hH.union hU
  have ht'' := hS.union hUS
  refine ⟨_, PartitionPromise.mem_iff.mpr ⟨h', ht''⟩,
    le_of_subset hq h' ht'' (fun _ h ↦ h) (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
    d, hd, fun e he hn ↦ le_of_subset (hd' e he hn).1 h' ht'' hST ?_⟩
  exact fun a ha ↦ ZFSet.mem_union.mpr (.inr ((hu a).mpr ⟨_, he, hn, ha⟩))

end TopologyByExample.Forcing.PromiseSeparation
