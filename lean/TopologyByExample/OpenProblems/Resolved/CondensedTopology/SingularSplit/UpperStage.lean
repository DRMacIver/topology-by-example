/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Upper
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Decoding the generic at one stage

A surjective order presentation carries the coordinate filter to a
generic filter. Testing membership of singleton conditions recovers its
open lists on the distinguished labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper

open Forcing Forcing.TransitiveModel Forcing.OpenSplit TraceFamily

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W R H : ZFSet.{u}}

/-- The image of the coordinate filter under the decoding map. -/
def image (π H : ZFSet.{u}) : Set ZFSet.{u} := {p | ∃ ξ ∈ H, apply π ξ = p}

/-- A saturated generic filter of codes determines a generic filter of values. -/
theorem decode (P : Book.Presentation V W R) (hw : W ∈ V) (hs : H ⊆ W) (h0 : ∅ ∈ H)
    (hu : ∀ ξ ∈ H, ∀ η ∈ W, ZFSet.pair ξ η ∈ R → η ∈ H)
    (hd : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hm : ∀ D ∈ V, (∀ ξ ∈ W, ∃ η ∈ D, η ∈ W ∧ ZFSet.pair η ξ ∈ R) →
      ∃ ξ ∈ H, ξ ∈ D) :
    IsGeneric P.Q (image P.π H) ∧ ∀ ξ ∈ W, apply P.π ξ ∈ image P.π H ↔ ξ ∈ H := by
  have hl (ξ) (hξ : ξ ∈ W) : apply P.π ξ ∈ image P.π H ↔ ξ ∈ H := by
    refine ⟨?_, fun h ↦ ⟨ξ, h, rfl⟩⟩
    rintro ⟨η, hη, he⟩
    apply hu _ hη _ hξ
    exact (P.order _ (hs hη) _ hξ).2 (by
      rw [he]
      exact P.Q.le_refl _ (apply_mem_codomain P.func hξ))
  refine ⟨⟨⟨?_, ⟨∅, h0, P.top⟩, ?_, ?_⟩, ?_⟩, hl⟩
  · rintro _ ⟨ξ, hξ, rfl⟩
    exact apply_mem_codomain P.func (hs hξ)
  · rintro _ q ⟨ξ, hξ, rfl⟩ hq hle
    obtain ⟨η, hη, rfl⟩ := P.onto _ hq
    exact (hl _ hη).2 (hu _ hξ _ hη ((P.order _ (hs hξ) _ hη).2 hle))
  · rintro _ _ ⟨ξ, hξ, rfl⟩ ⟨η, hη, rfl⟩
    obtain ⟨ζ, hζ, h1, h2⟩ := hd _ hξ _ hη
    exact ⟨_, ⟨ζ, hζ, rfl⟩, (P.order _ (hs hζ) _ (hs hξ)).1 h1,
      (P.order _ (hs hζ) _ (hs hη)).1 h2⟩
  intro D hD hden
  have hp := P.mem
  have ha : Definable1 V fun ξ ↦ apply P.π ξ ∈ D := by zfdef
  obtain ⟨ξ, hξ, hf⟩ := hm _ (sep_mem_of_definable ha hw) fun η hη ↦ by
    obtain ⟨p, hp, hle⟩ := hden _ (apply_mem_codomain P.func hη)
    obtain ⟨ζ, hζ, rfl⟩ := P.onto _ hle.mem_left
    exact ⟨ζ, ZFSet.mem_sep.2 ⟨hζ, hp⟩, hζ, (P.order _ hζ _ hη).2 hle⟩
  exact ⟨_, ⟨ξ, hξ, rfl⟩, (ZFSet.mem_sep.1 hf).2⟩

variable {I T i z : ZFSet.{u}} {hI : I ∈ V} {hT : T ∈ V} {hf : ZFSet.IsFunc I (ran T) T}
  {G : Set ZFSet.{u}}

/-- A singleton test recovers membership of z in the list at i. -/
theorem read (hG : IsGeneric (Factor.array hI hT hf).product G)
    (hi : i ∈ I) (hz : z ∈ ZFSet.prod ZFSet.omega rndBinSeqs)
    (he : entry i z ∈ (Factor.array hI hT hf).product.P) :
    z ∈ Factor.openList (Factor.entry_mem hT i) ((Factor.array hI hT hf).project i G) ↔
      entry i z ∈ G := by
  let A := Factor.array hI hT hf
  have hm : ZFSet.pair i (ZFSet.pair {z} ∅) ∈ entry i z := ZFSet.mem_singleton.2 rfl
  have hd := mem_dom.2 ⟨_, hm⟩
  have hv := apply_eq_of_mem (A.isFunction he) hm
  have hc : ZFSet.pair {z} ∅ ∈ Factor.conditions V (apply T i) :=
    hv ▸ (A.at_label he hd).2
  rw [Factor.mem_list hG hi]
  constructor
  · rintro ⟨_, p, hp, hpi, a, _, E, _, hap, hza⟩
    have hpg := (mem_genericSet hG.subset).1 hp
    apply hG.upward hpg he
    refine (A.le_iff).2 ⟨hG.subset hpg, he, ?_⟩
    intro j hj
    obtain ⟨u, hu⟩ := mem_dom.1 hj
    obtain ⟨hj, _⟩ := ZFSet.pair_inj.1 (ZFSet.mem_singleton.1 hu)
    subst j
    refine ⟨hpi, hi, ?_⟩
    rw [hap, hv]
    have hp' : ZFSet.pair a E ∈ Factor.conditions V (apply T i) :=
      hap ▸ (A.at_label (hG.subset hpg) hpi).2
    exact Factor.le_of_subset (hX := Factor.entry_mem hT i) hp' hc
      (fun _ h ↦ (ZFSet.mem_singleton.1 h).symm ▸ hza)
      (ZFSet.empty_subset _)
  intro hg
  obtain ⟨ha, hE, _⟩ := Factor.mem_conditions.1 hc
  exact ⟨hz, _, (mem_genericSet hG.subset).2 hg, hd, _, ha, _,
    Factor.bound_B hT hf hi hE, hv, ZFSet.mem_singleton.2 rfl⟩

variable {M : CTM.{u}} {C U : ZFSet.{u}}

/-- Only the distinguished labels are needed in the block. -/
theorem block (D : Memory M.carrier) (hs : M.carrier ⊆ V)
    (hc : C ∈ V) (ht : T ∈ V) (hf : ZFSet.IsFunc D.L (ran T) T)
    (hcol : ∀ x ∈ cantorRealsIn V, apply C x = ∅ ∨ ∃ k ∈ D.I, apply C x = D.active k)
    (htab : ∀ a ∈ D.L, apply T a = family V (cantorRealsIn V) (allowed V (cantorRealsIn V) C a))
    (hG : IsGeneric (Factor.array (hs D.memL) ht hf).product G)
    (hu : ∀ i ∈ alephOmegaIn M.carrier,
      apply U i = Factor.openList (Factor.entry_mem ht i)
        ((Factor.array (hs D.memL) ht hf).project i G)) :
    Nonempty (Block V (alephOmegaIn M.carrier) U) := by
  have ho : ∀ x ∈ cantorRealsIn V, ∃ i ∈ alephOmegaIn M.carrier, i ∉ apply C x := by
    intro x hx
    rcases hcol x hx with he | ⟨k, hk, he⟩
    · rw [he]
      exact ⟨_, alephNatIn_mem_alephOmegaIn 0, ZFSet.notMem_empty _⟩
    rw [he]
    exact escape D hk
  let E := coloredArray (hs alephOmegaIn_mem) hc (fun i hi ↦ htab i (D.labels hi)) ho
  exact ⟨⟨fun i ↦ apply T i.val, fun i ↦ Factor.entry_mem ht i.val,
    fun i ↦ E.promises _ i.property, E.color, E.omission, E.few, E.good, fun i ↦
      ⟨_, i.property, _, (Factor.array (hs D.memL) ht hf).generic (D.labels i.property) hG,
        hu _ i.property⟩⟩⟩

variable {J : Vertical M} {D : Memory M.carrier} {β : ZFSet.{u}} {hβ : β ∈ J.frame.L}

/-- Test singleton codes in the actual coordinate filter. -/
theorem stage (hr : Round J D β hβ) (hG : IsGeneric J.final G)
    (hK : IsGeneric (J.cut hβ) (J.frame.res G β))
    (hu : ∀ i ∈ alephOmegaIn M.carrier, ∀ z, z ∈ apply U i ↔
      z ∈ ZFSet.prod ZFSet.omega rndBinSeqs ∧
        code (aleph1In M.carrier) i z ∈ J.frame.coord (genericSet J.final G) β) :
    Nonempty (Block (M.extend _ hK).carrier (alephOmegaIn M.carrier) U) := by
  obtain ⟨_, hs, h0, hup, hdir, hmet⟩ := J.frame.stage_filter (hb := J.mem) (hbf := J.func)
    hβ (ZFSet.mem_insert _ _) hβ hr.1 hG hK
  obtain ⟨C, hc, T, ht, hf, hcol, htab, P, he, hcode⟩ := hr.2 _ hK
  have hV : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨hg, heq⟩ := decode P (hV J.frame.W_mem) hs h0 hup hdir hmet
  rw [he] at hg
  refine block D hV hc ht hf hcol htab hg ?_
  intro i hi
  ext z
  rw [hu i hi z]
  by_cases hz : z ∈ ZFSet.prod ZFSet.omega rndBinSeqs
  · obtain ⟨hw, hf'⟩ := hcode _ (D.labels hi) _ hz
    have hp := apply_mem_codomain P.func hw
    rw [hf', he] at hp
    rw [and_iff_right hz, read hg (D.labels hi) hz hp, ← hf', heq _ hw]
  exact iff_of_false (fun h ↦ hz h.1) (fun h ↦ hz (ZFSet.mem_sep.1 h).1)

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper
