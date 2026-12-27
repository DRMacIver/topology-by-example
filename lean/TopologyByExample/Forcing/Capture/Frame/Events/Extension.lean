/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Hull
public import TopologyByExample.Forcing.Capture.Frame.Traces.Borel

/-!
# Ground Borel sets in extensions

The σ-algebra generated in a transitive model admits induction with
arbitrary external predicates. In particular an old Borel subset of a
finite power of a set of reals is still Borel in a larger model, and
the generators on this power are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {I X T A B C D E F H K x y z p q r t m α β : ZFSet.{u}}

/-- A generating family inside the model consists of subsets of the domain. -/
structure Basis (V : Set ZFSet.{u}) (T K : ZFSet.{u}) : Prop where
  /-- The domain is internal. -/
  domain : T ∈ V
  /-- The family is internal. -/
  mem : K ∈ V
  /-- It consists of subsets of the domain. -/
  sub : ∀ A ∈ K, A ⊆ T

variable {P : ZFSet.{u} → Prop}

namespace Basis

variable (h : Basis V T K)
include h

omit [TransitiveModel V] [TransitiveModel W] in
/-- A basis is still a basis in a larger model. -/
theorem mono (hvw : V ⊆ W) : Basis W T K := ⟨hvw h.domain, hvw h.mem, h.sub⟩

/-- Every generator belongs to the generated algebra. -/
theorem starts (ha : A ∈ K) : A ∈ generated V T K :=
  generator h.domain (trans h.mem ha) (h.sub _ ha) ha

/-- Induction over a generated σ-algebra with an arbitrary predicate. -/
theorem induction (hbase : ∀ A ∈ K, P A)
    (hneg : ∀ A ∈ generated V T K, P A → P (neg T A))
    (hjoin : ∀ C ∈ V, C ⊆ generated V T K → IsCountableIn V C →
      (∀ A ∈ C, P A) → P (ZFSet.sUnion C)) (ha : A ∈ generated V T K) : P A := by
  let R C A := A ∈ K ∨ (∃ B ∈ C, A = neg T B) ∨ A = ZFSet.sUnion C
  have ht := h.domain
  have hk := h.mem
  have hd : Definable2 V R := by unfold R; zfdef [def_neg, neg_mem, def_unions, unions_mem]
  obtain ⟨B, hb⟩ := hull (powersetIn_mem ht) hd
  have hs (x) (hx : x ∈ B) := ((mem_powersetIn ht).mp (hb.sub hx)).2
  have hc : SigmaClosed V T B := by
    refine ⟨hs, fun x hx ↦ hb.one hx ?_ (.inr (.inl ⟨_, ZFSet.mem_singleton.mpr rfl, rfl⟩)),
      fun C hc hcb hcnt ↦ hb.step _ hc hcb hcnt _ ?_ (.inr (.inr rfl))⟩
    · exact (mem_powersetIn ht).mpr ⟨neg_mem _ ht _ (trans hb.mem hx), ZFSet.sep_subset⟩
    · refine (mem_powersetIn ht).mpr ⟨sUnion_mem hc, fun x h ↦ ?_⟩
      obtain ⟨Y, hy, h⟩ := ZFSet.mem_sUnion.mp h
      exact hs _ (hcb hy) h
  have hkb : K ⊆ B := fun _ hx ↦ hb.base
    ((mem_powersetIn ht).mpr ⟨trans hk hx, h.sub _ hx⟩) (.inl hx)
  have ha' := ((mem_generated ht).mp ha).2.2 _ hb.mem hc hkb
  have halg := generated_closed ht K
  suffices hh : A ∈ generated V T K ∧ P A from hh.2
  refine hb.ind (fun x ↦ x ∈ generated V T K ∧ P x) ?_ _ ha'
  intro C hc _ hcnt ih x _ hx
  rcases hx with hx | ⟨y, hy, rfl⟩ | rfl
  · exact ⟨h.starts hx, hbase _ hx⟩
  · exact ⟨halg.compl _ (ih _ hy).1, hneg _ (ih _ hy).1 (ih _ hy).2⟩
  · have hsub : C ⊆ generated V T K := fun _ h ↦ (ih _ h).1
    exact ⟨halg.join _ hc hsub hcnt, hjoin _ hc hsub hcnt fun _ h ↦ (ih _ h).2⟩

/-- Generated sets persist in any larger transitive model. -/
theorem extend (hvw : V ⊆ W) : generated V T K ⊆ generated W T K := by
  have hw := h.mono hvw
  have ha := generated_closed hw.domain K
  intro A hA
  refine h.induction (P := fun A ↦ A ∈ generated W T K) (fun _ ↦ hw.starts)
    (fun _ _ ↦ ha.compl _) ?_ hA
  rintro C hc _ ⟨e, he, hi⟩ hh
  exact ha.join _ (hvw hc) (fun _ h ↦ hh _ h) ⟨_, hvw he, hi⟩

end Basis

/-- The cylinders are a generating family. -/
theorem cylinders_basis (hx : X ∈ V) (hm : m ∈ V) :
    Basis V (tuples V X m) (cylinders V X m) :=
  ⟨tuples_mem _ hx _ hm, cylinders_mem _ hx _ hm,
    fun _ ha ↦ ((mem_cylinders hx hm).mp ha).2.1⟩

/-- The set of tuples is unchanged. -/
theorem tuples_ext (h : V ⊆ W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    tuples W X m = tuples V X m :=
  (tuples_eq (h hx) hm).trans (tuples_eq hx hm).symm

/-- Cylinders are unchanged. -/
theorem cylinders_ext (h : V ⊆ W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    cylinders W X m = cylinders V X m := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ hx _ hv
  ext A
  rw [mem_cylinders (h hx) (h hv), mem_cylinders hx hv, tuples_ext h hx hm]
  constructor
  · rintro ⟨-, hs, i, hi, j, hj, k, hk, he⟩
    have hi' := trans hv hi
    have hj' := trans (omega_mem (M := V)) hj
    have hk' := trans (omega_mem (M := V)) hk
    have hd : Definable1 V fun t ↦ apply (apply t i) j = k := by zfdef [def_app, app_mem]
    have e : A = ZFSet.sep (fun t ↦ apply (apply t i) j = k) (tuples V X m) := by
      ext t
      rw [ZFSet.mem_sep]
      exact ⟨fun ha ↦ ⟨hs ha, (he _ (hs ha)).mp ha⟩, fun h ↦ (he _ h.1).mpr h.2⟩
    exact ⟨e.symm ▸ sep_mem_of_definable hd ht, hs, _, hi, _, hj, _, hk, he⟩
  · exact fun hh ↦ ⟨h hh.1, hh.2⟩

/-- Every ground Borel test is Borel in the extension. -/
theorem borel_ext (h : V ⊆ W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    borel V X m ⊆ borel W X m := by
  unfold borel
  rw [tuples_ext h hx hm, cylinders_ext h hx hm]
  exact (cylinders_basis hx (trans omega_mem hm)).extend h

end TopologyByExample.Forcing.CaptureEvents
