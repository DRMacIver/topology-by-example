/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Plenty

/-!
# The four consequences of a generic trace

An accumulation point requires arbitrarily many separated rows in each neighbourhood.
An adherent point of a union requires the selection of a plate meeting that neighbourhood.
Conversely, a single forced hit or a single selected entry can be read at the height of
the submodel. These four conclusions use only the tables and the order, so can be retained
in a larger model without requiring genericity over its new dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel PPointLimit PartitionTight FarRelationRows

/-- The point set and the plate family describe decisions in the trace. -/
structure Outcome {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    (H J R a g D A : ZFSet.{u}) : Prop where
  many : ∀ t ∈ apply H a, Derived V a D t → ∀ B ∈ basic V a, Hits t B →
    ∀ n ∈ ZFSet.omega, ∃ p ∈ g, Large P H J R B n p
  one : ∀ t, Adh V a (combined H a A) t → ∀ B ∈ basic V a, Hits t B →
    ∃ p ∈ g, Group P H J R {B} p
  point : ∀ B ∈ basic V a, ∀ p ∈ g, Hit P H J R B p → ∃ d ∈ D, Hits d B
  list : ∀ C ∈ finSubsetsIn V (basic V a), ∀ p ∈ g, Group P H J R C p →
    ∃ j ∈ A, ∀ U ∈ C, ∃ d ∈ lift H a j, Hits d U

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {H J R θ K g p t a j B C D A : ZFSet.{u}} (h : Frame H J P R θ K) (hg : Trace P K g)

section Reading

include h hg

theorem trace_hit (hb : B ∈ basic V (Model.height V K)) (hp : p ∈ g)
    (hh : Hit P H J R B p) : ∃ d ∈ readPoints H (Model.height V K) g R, Hits d B := by
  have hbK := (basic_mem_model h.model h.plates hb).2.2
  have h₀ := BTerm.var h.nonempty 0
  have ht := BTerm.const (hg.sub _ hp).1
  obtain ⟨i, hik, hi, hv, hf⟩ := bounded_pick h.model h.ordinals
    (A := fun i ↦ Valid P H J R p i ∧ Fixes P R p i B)
    (.and (h.valid ht h₀) (h.fixes ht h₀ (.const hbK))) hh
  have ha := ZFSet.mem_inter.mpr ⟨hik, hi⟩
  exact ⟨_, mem_readPoints.mpr ⟨(h.trace_valid hg ha).mpr ⟨p, hp, hv⟩, i, ha, rfl⟩,
    (h.trace_hits hg ha hb).mpr ⟨p, hp, hf⟩⟩

theorem trace_group (hc : C ∈ finSubsetsIn V (basic V (Model.height V K)))
    (hp : p ∈ g) (hh : Group P H J R C p) :
    ∃ j ∈ readPlates J (Model.height V K) g R, ∀ U ∈ C,
      ∃ d ∈ lift H (Model.height V K) j, Hits d U := by
  have ha := h.model.height_mem
  have hb := basic_mem (trans aleph1In_mem ha)
  have hs := subset_of_mem_finSubsetsIn hb hc
  have hcK := h.model.finite_mem h.plates (finite_of_mem_finSubsetsIn hb hc)
    fun _ hu ↦ (basic_mem_model h.model h.plates (hs hu)).2.2
  have h₀ := BTerm.var h.nonempty 0
  have h₁ := BTerm.var h.nonempty 1
  have h₂ := BTerm.var h.nonempty 2
  obtain ⟨j, hjK, hj, k, _, hr, hm, hh⟩ := bounded_pick h.model h.plates
    (A := fun j ↦ ∃ k ∈ aleph1In V, Ranked j k ∧ Marked P R p k ∅ ∧
      ∀ U ∈ C, ZFSet.pair j U ∈ contacts V H J)
    (.bex (.const h.ordinals) (.and (ranked h₁ h₀)
      (.and (h.marked (.const (hg.sub _ hp).1) h₀ (.const h.zero))
        (.ball (.const hcK) (.pairMem h₂ h₀ (.const h.contact)))))) hh
  have hj' := (h.system.entry_in h.model h.plates (fun _ h ↦ h) hj).mp hjK
  have hjK' := (ZFSet.mem_inter.mp hj').1
  refine ⟨j, mem_readPlates.mpr ⟨hj, hj', h.mark_bit hg hp hjK' h.zero (hr.eq.symm ▸ hm)⟩,
    fun U hu ↦ ?_⟩
  exact (h.system.meets_iff ha ((isOrdinal_aleph1In.mem ha).isTransitive _ hj') (hs hu)).mp
    (mem_contacts.mp (hh U hu)).2.2

theorem trace_one
    (ht : Adh V (Model.height V K)
      (combined H (Model.height V K) (readPlates J (Model.height V K) g R)) t)
    (hb : B ∈ basic V (Model.height V K)) (hh : Hits t B) :
    ∃ p ∈ g, Group P H J R {B} p := by
  obtain ⟨x, hx, hh⟩ := ht B hb hh
  obtain ⟨-, j, hj, hx⟩ := mem_combined.mp hx
  obtain ⟨hj, hj', p, hp, hm⟩ := mem_readPlates.mp hj
  have ha := h.model.height_mem
  have hs := (isOrdinal_aleph1In.mem ha).isTransitive _ hj'
  have hsp := (hg.sub _ hp).2
  refine ⟨p, hp, (group_iff h.system (fun _ hu ↦ ?_)).mpr
    ⟨j, hj, ⟨p, hsp, .refl hsp, hm⟩, ?_⟩⟩
  · exact (ZFSet.mem_singleton.mp hu) ▸ basic_of_level ha hb
  intro U hu
  rw [ZFSet.mem_singleton.mp hu]
  exact (h.system.meets_iff ha hs hb).mpr ⟨x, hx, hh⟩

theorem outcome : Outcome P H J R (Model.height V K) g
    (readPoints H (Model.height V K) g R) (readPlates J (Model.height V K) g R) :=
  ⟨fun _ ht hd _ hu hh _ hn ↦ h.trace_large hg ht hd hu hh hn,
    fun _ ht _ hb hh ↦ h.trace_one hg ht hb hh,
    fun _ hb _ hp hh ↦ h.trace_hit hg hb hp hh, fun _ hc _ hp hh ↦ h.trace_group hg hc hp hh⟩

end Reading

/-- Only parameters fixed by the extension occur in these statements. -/
theorem Outcome.extend (ho : Outcome P H J R a g D A) (hS : System V H J)
    (e : Extension V W) (ha : a ∈ V) : Outcome (e.oldPoset P) H J R a g D A := by
  have he : choices W = choices V := by
    rw [choices, e.one, e.finite (prod_mem omega_mem aleph1In_mem)]
    rfl
  have hb := e.basic_eq ha
  have hu := e.basic_eq aleph1In_mem
  have hf := e.finite aleph1In_mem
  have hc := e.contacts_eq hS
  have hl (q t B : ZFSet.{u}) :
      Large (e.oldPoset P) H J R B t q ↔ Large P H J R B t q := by
    unfold Large Separated Valid Fixes Fresh Pinned Apart
    rw [he, e.one, hu, hf, hc]
    rfl
  have hg (q C : ZFSet.{u}) :
      Group (e.oldPoset P) H J R C q ↔ Group P H J R C q := by
    unfold Group
    rw [e.one, hc]
    rfl
  have hh (B q : ZFSet.{u}) : Hit (e.oldPoset P) H J R B q ↔ Hit P H J R B q := by
    unfold Hit Valid Fixes
    rw [e.one, hu, hf, hc]
    rfl
  constructor
  · unfold Derived
    rw [hb]
    intro t ht hd B hB ht' n hn
    obtain ⟨p, hp, hp'⟩ := ho.many t ht hd B hB ht' n hn
    exact ⟨p, hp, (hl p n B).mpr hp'⟩
  · unfold Adh
    rw [hb]
    intro t ht B hB ht'
    obtain ⟨p, hp, hp'⟩ := ho.one t ht B hB ht'
    exact ⟨p, hp, (hg p _).mpr hp'⟩
  · rw [hb]
    exact fun B hB q hq h ↦ ho.point B hB q hq ((hh B q).mp h)
  rw [hb, e.finite (basic_mem ha)]
  exact fun C hC q hq h ↦ ho.list C hC q hq ((hg q C).mp h)

end TopologyByExample.Forcing.SplittingLimit.Frame
