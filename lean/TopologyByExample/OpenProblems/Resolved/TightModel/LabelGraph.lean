/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.OpenProblems.Resolved.TightModel.Numbering
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.LaverHitting.Names

/-!
# Small graphs of decisions below one condition

Decide the ordinal index of a name along a maximal antichain.
Every other name realizing the same decisions has the same value
below the original condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


/-- A function graph has at most as many members as its domain. -/
theorem graph_size (hf : f ∈ V) (h : IsFunction f) : HasInjectionIn V f (dom f) := by
  obtain ⟨g, hg, hg', hv⟩ := exists_selector_of_definable hf (dom_mem hf)
    (P := fun p x ↦ ∃ y ∈ V, p = ZFSet.pair x y) (by zfdef) fun z hz ↦ by
      obtain ⟨x, y, rfl⟩ := h.1 z hz
      exact ⟨x, mem_dom.mpr ⟨y, hz⟩, y, trans (ran_mem hf) (mem_ran.mpr ⟨x, hz⟩), rfl⟩
  refine ⟨g, hg, hg', fun a ha b hb x _ hax hbx ↦ ?_⟩
  have hn := isFunction_of_isFunc hg'
  obtain ⟨i, _, hi⟩ := hv _ ha
  obtain ⟨j, _, hj⟩ := hv _ hb
  rw [apply_eq_of_mem hn hax] at hi
  rw [apply_eq_of_mem hn hbx] at hj
  subst a b
  rw [h.2 _ _ _ ha hb]

/-- All small subsets of an internal set. -/
def pieces (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) :=
  ZFSet.sep (fun f ↦ HasInjectionIn V f (aleph1In V)) (powersetIn V X)

/-- The collection belongs to the model. -/
theorem pieces_mem (hx : X ∈ V) : pieces V X ∈ V := by
  have h₁ : aleph1In V ∈ V := aleph1In_mem
  exact sep_mem_of_definable (by zfdef [PartitionForcing.definable_hasInjectionIn (V := V)])
    (powersetIn_mem hx)

/-- Counting small subsets in the ground model. -/
theorem pieces_size (hc : GCHIn V) (hx : X ∈ V) (hs : HasInjectionIn V X (aleph2In V)) :
    HasInjectionIn V (pieces V X) (aleph2In V) :=
  hasInjectionIn_aleph2_of_small_subsets_of_gch hc (pieces_mem hx) hx hs ZFSet.sep_subset
    fun _ h ↦ (ZFSet.mem_sep.mp h).2

namespace Numbering

variable (D : Numbering P A κ)

/-- A realization of all the indicated decisions. -/
def Reads (f τ : ZFSet.{u}) :=
  ∀ p ∈ P.P, ∀ i ∈ κ, ZFSet.pair p i ∈ f → D.Gives τ p i

/-- The realization relation belongs to the ground language. -/
theorem reads_def : Definable2 M.carrier D.Reads := by
  have hp := P.P_mem
  have hk := D.labels
  unfold Reads
  zfdef [D.gives_def]

/-- Predense indexing graph for an element below a condition. -/
theorem diagram (hcc : HasAleph2CC M.carrier P) (hr : r ∈ P.P)
    (hs : σ ∈ M.carrier) (hn : IsName P.P σ) (hf : ForcesMem P r σ A) :
    ∃ f ∈ pieces M.carrier (ZFSet.prod P.P κ), f ≠ ∅ ∧ D.Reads f σ ∧
      ∀ G, IsGeneric P G → r ∈ G → ∃ p ∈ G, ∃ i ∈ κ, ZFSet.pair p i ∈ f := by
  let U := ZFSet.sep (fun p ↦ ∃ i ∈ κ, D.Gives σ p i) P.P
  have hk := D.labels
  have hu : U ∈ M.carrier := sep_mem_of_definable (by zfdef [D.gives_def]) P.P_mem
  obtain ⟨E, he, heu, he'⟩ := exists_max_antichain_in_subset P hu ZFSet.sep_subset
  obtain ⟨hem, hac⟩ := (mem_antichainsIn P).mp he
  have hd : IsPredenseBelow P E r := by
    intro q hq
    obtain ⟨p, hp, hpq, hh⟩ := D.dense hs hn hf hq
    obtain ⟨w, hw, t, ht, htp, htw⟩ := he' _ (ZFSet.mem_sep.mpr ⟨hp, hh⟩)
    exact ⟨w, hw, t, ht, htp.trans hpq, htw⟩
  obtain ⟨f, hfm, hF, hv⟩ := exists_selector_of_definable hem hk
    (P := D.Gives σ) (by zfdef [D.gives_def]) fun _ h ↦ (ZFSet.mem_sep.mp (heu h)).2
  have hfn := isFunction_of_isFunc hF
  have hfd := dom_eq_of_isFunc hF
  have hm {p} (hp : p ∈ E) := pair_apply_mem hfn (hfd.symm ▸ hp)
  refine ⟨f, ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem P.P_mem hk)).mpr
    ⟨hfm, ?_⟩, hasInjectionIn_trans hfm hem aleph1In_mem
      (hfd ▸ graph_size hfm hfn) (hcc E hem hac)⟩, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨p, hp, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hac.1 hp, hi⟩
  · obtain ⟨p, hp, _⟩ := hd _ (.refl hr)
    exact fun he ↦ ZFSet.notMem_empty _ (he ▸ hm hp)
  · intro p _ i _ h
    rw [← apply_eq_of_mem hfn h]
    exact hv p (ZFSet.pair_mem_prod.mp (hF.1 h)).1
  intro G hg hrg
  obtain ⟨p, hp, hpe⟩ := LaverHitting.generic_meets hg hrg hem hac.1 hd
  exact ⟨p, hp, _, apply_mem_codomain hF hpe, hm hpe⟩

/-- Coincidence on just one active decision determines the value. -/
theorem same (hg : IsGeneric P G) (hs : σ ∈ M.carrier) (hn : IsName P.P σ)
    (ht : τ ∈ M.carrier) (htn : IsName P.P τ)
    (h : D.Reads f σ) (h' : D.Reads f τ) (hp : p ∈ G) (hi : i ∈ κ)
    (hx : ZFSet.pair p i ∈ f) : val G τ = val G σ := by
  have h₁ := (D.gives_iff hg hs hn hi).mpr ⟨p, hp, h p (hg.subset hp) i hi hx⟩
  have h₂ := (D.gives_iff hg ht htn hi).mpr ⟨p, hp, h' p (hg.subset hp) i hi hx⟩
  have hv := D.inj G hg
  exact hv.2 _ (ZFSet.pair_mem_prod.mp (hv.1.1 h₂)).1 _
    (ZFSet.pair_mem_prod.mp (hv.1.1 h₁)).1 i hi h₂ h₁

end Numbering

end TopologyByExample.Forcing.TightIteration
