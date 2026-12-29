/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Cover
public import TopologyByExample.Forcing.VariableLadders.Support

/-!
# Unions at a limit height

Every ladder strictly below the height has already been covered on
each occupied strip. A ladder above the height sees only finitely many
values. Only the ladder at the height itself needs separate treatment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {B b a c U p q e d : ZFSet.{u}}

/-- The second coordinates in the condition are all below d. -/
def Below (p d : ZFSet.{u}) : Prop := ∀ c y v, mark c y v ∈ p → y ∈ d

theorem sub_join (h : p ∈ U) : p ⊆ ZFSet.sUnion U :=
  fun _ hx ↦ ZFSet.mem_sUnion.mpr ⟨p, h, hx⟩

namespace Edges

/-- A countable directed family of legal conditions. -/
structure Family (D : Edges.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (B b U : ZFSet.{u}) :
    Prop where
  /-- The family belongs to the model. -/
  mem : U ∈ V
  /-- The family is countable there. -/
  cnt : IsCountableIn V U
  /-- All members are legal. -/
  each : ∀ p ∈ U, D.Legal V B b p
  /-- Any two have a common strengthening in the family. -/
  directed : ∀ p ∈ U, ∀ q ∈ U, ∃ r ∈ U, p ⊆ r ∧ q ⊆ r

theorem Family.function (h : D.Family V B b U) : IsFunction (ZFSet.sUnion U) := by
  refine ⟨fun z hz ↦ ?_, fun x y v hy hv ↦ ?_⟩
  · obtain ⟨p, hp, hx⟩ := ZFSet.mem_sUnion.mp hz
    exact (h.each _ hp).fn.1 z hx
  · obtain ⟨p, hp, hy'⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨q, hq, hv'⟩ := ZFSet.mem_sUnion.mp hv
    obtain ⟨r, hr, hs, ht⟩ := h.directed _ hp _ hq
    exact (h.each _ hr).fn.2 x y v (hs hy') (ht hv')

theorem Legal.filled_obeys (hp : D.Legal V B b p) (h : D.Valid V)
    (he : e ∈ D.E) (hs : p ⊆ q) (hf : IsFunction q) (hc : Filled p c e) :
    D.Obeys B q c e := by
  obtain ⟨k, hk, ho⟩ := hp.obeys_all c he
  refine ⟨_, hk, fun i hi hki v hv hx ↦ ?_⟩
  obtain ⟨w, hw, hw'⟩ := hc _ (h.tip_lt he hi)
  rw [hf.2 _ _ _ hx (hs hw')]
  exact (ho _ hi hki _ hw hw').imp_right fun hg ↦ hg.mono hs

theorem Obeys.copy (h : D.Obeys B p c e) (hs : p ⊆ q)
    (hr : ∀ y v, mark c y v ∈ q → mark c y v ∈ p) : D.Obeys B q c e := by
  obtain ⟨k, hk, ho⟩ := h
  exact ⟨_, hk, fun i hi hki v hv hx ↦
    (ho i hi hki v hv (hr _ _ hx)).imp_right fun h ↦ h.mono hs⟩

theorem Family.splice (h : D.Family V B b U) (hv : D.Valid V) (ha : a ⊆ b)
    (hp : D.Legal V B a p) (hs : ∀ r ∈ U, part V r a ⊆ p) (hd : d ∈ aleph1In V)
    (hb : ∀ r ∈ U, Below r d)
    (hf : ∀ c ∈ strips (ZFSet.sUnion U), c ∉ a → ∀ e ∈ d, ∃ r ∈ U, Filled r c e)
    (ht : d ∈ D.E → ∀ c ∈ strips (ZFSet.sUnion U), c ∉ a →
      D.Obeys B (ZFSet.sUnion U ∪ p) c d) :
    D.Legal V B b (ZFSet.sUnion U ∪ p) := by
  have hsub : part V (ZFSet.sUnion U) a ⊆ p := by
    intro z hz
    obtain ⟨hx, x, hx', v, rfl⟩ := mem_restrict.mp hz
    obtain ⟨r, hr, hz⟩ := ZFSet.mem_sUnion.mp hx
    exact hs _ hr (pair_mem_restrict.mpr ⟨hz, hx'⟩)
  have hu := hp.larger ha
  have hts : ZFSet.sUnion U ⊆ entries V b := by
    intro z hz
    obtain ⟨r, hr, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact (h.each _ hr).sub hz
  have hn := isCountableIn_sUnion_of_isCountableIn h.mem h.cnt (fun _ hr ↦ (h.each _ hr).count)
  refine ⟨union_mem (sUnion_mem h.mem) hp.mem, union_inside hts hu.sub,
    isCountableIn_union (sUnion_mem h.mem) hp.mem hn hp.count,
    compat_part h.function hp.sub
      (sub_function hp.fn (union_inside hsub (fun _ hx ↦ hx))), fun c _ e he ↦ ?_⟩
  by_cases hc : c ∈ a
  · apply (hp.obeys _ hc _ he).copy (right_union _ _)
    intro y v hx
    apply (ZFSet.mem_union.mp hx).elim _ id
    exact fun h ↦ hsub (mark_part.mpr ⟨h, hc, (mem_entries.mp (hts h)).1.2⟩)
  by_cases ht' : e = d ∧ c ∈ strips (ZFSet.sUnion U)
  · obtain ⟨rfl, hc'⟩ := ht'
    exact ht he _ hc' hc
  refine Obeys.copy (p := ZFSet.sUnion U) ?_ (left_union _ _)
    (fun y v hx ↦ (ZFSet.mem_union.mp hx).resolve_right (fun h ↦ hc (hp.mark h).1))
  by_cases hcs : c ∈ strips (ZFSet.sUnion U)
  · rcases (isOrdinal_aleph1In.mem (hv.sub he)).mem_trichotomous (isOrdinal_aleph1In.mem hd)
        with hlt | rfl | hgt
    · obtain ⟨r, hr, hf'⟩ := hf c hcs hc e hlt
      exact (h.each _ hr).filled_obeys hv he (sub_join hr) h.function hf'
    · exact (ht' ⟨rfl, hcs⟩).elim
    · apply eventually_nat.mpr
      filter_upwards [hv.cofinal he hgt] with i hi v _ hx
      obtain ⟨r, hr, hx'⟩ := ZFSet.mem_sUnion.mp hx
      exact (ZFSet.mem_asymm hi (hb _ hr _ _ _ hx')).elim
  exact ⟨_, zfNat_mem_omega 0, fun _ _ _ _ _ hm ↦
    (hcs (mem_strips.mpr ⟨_, _, hm⟩)).elim⟩

theorem Family.join (h : D.Family V B b U) (hv : D.Valid V) (hd : d ∈ aleph1In V)
    (hb : ∀ p ∈ U, Below p d)
    (hf : ∀ c ∈ strips (ZFSet.sUnion U), ∀ e ∈ d, ∃ p ∈ U, Filled p c e)
    (ht : d ∈ D.E → ∀ c ∈ strips (ZFSet.sUnion U), D.Obeys B (ZFSet.sUnion U) c d) :
    D.Legal V B b (ZFSet.sUnion U) := by
  have he : ZFSet.sUnion U ∪ ∅ = ZFSet.sUnion U := ZFSet.ext fun x ↦
    ⟨fun hx ↦ (ZFSet.mem_union.mp hx).resolve_right (ZFSet.notMem_empty x),
      fun hx ↦ left_union _ _ hx⟩
  have h0 : (∅ : ZFSet.{u}) ⊆ b := fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim
  have hs (r) (_ : r ∈ U) : part V r ∅ ⊆ ∅ := by
    intro z hz
    obtain ⟨_, x, hx, _, _⟩ := mem_restrict.mp hz
    obtain ⟨y, hy, _⟩ := ZFSet.mem_prod.mp hx
    exact (ZFSet.notMem_empty y hy).elim
  rw [← he]
  exact h.splice hv h0 Legal.empty hs hd hb (fun c hc _ ↦ hf c hc) (fun hd c hc _ ↦ by
    rw [he]
    exact ht hd c hc)

end Edges

end TopologyByExample.Forcing.VariableLadders
