/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.CompleteNormal
public import TopologyByExample.Theorems.ColourGraph.Fibres
public import TopologyByExample.Theorems.ColourGraph.Extension
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements

/-!
# A dense open Fσ subset of each open set in a graph

Extend the colours over the exceptional points to a locally constant
map on the horizontal factor. Deleting its coincidence set clears the
exceptional points while preserving density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

/-- In a normal space an open Fσ set is a cozero set. -/
theorem cozero_of_open [NormalSpace X] {U : Set X} (ho : IsOpen U) (hg : IsGδ Uᶜ) :
    IsCozero U := by
  obtain ⟨W,hw,he⟩ := hg.eq_iInter_nat
  have hs (n : ℕ) : Uᶜ ⊆ W n := he.subset.trans (iInter_subset W n)
  choose f hf hg' _ using fun n ↦ exists_continuous_zero_one_of_isClosed ho.isClosed_compl
    (hw n).isClosed_compl (disjoint_compl_right.mono_left (hs n))
  have hu : Uᶜ = {x | ∀ n, f n x = 0} := by
    ext x
    refine ⟨fun hx n ↦ hf n hx, fun hx ↦ ?_⟩
    rw [he]
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra hn
    exact zero_ne_one ((hx n).symm.trans (hg' n hn))
  unfold IsCozero
  rw [hu]
  exact zero_fibre_pi f

/-- A second-countable T₀ space embeds as a set in the binary sequences. -/
private theorem binary_colours [SecondCountableTopology Y] [T0Space Y] :
    Nonempty (Y ↪ (ℕ → Bool)) := by
  have he : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by
    rw [Cardinal.mk_arrow,Cardinal.mk_bool,Cardinal.mk_nat,Cardinal.lift_id,
      Cardinal.lift_id,Cardinal.two_power_aleph0]
  refine Cardinal.lift_mk_le'.mp ?_
  rw [he,Cardinal.lift_continuum,Cardinal.lift_uzero]
  exact cardinal_mk_le_continuum_of_secondCountable_t0

namespace GraphMap

variable {g : GraphMap X D Y} [T1Space D] [PSpace D] [MetrizableSpace Y] [Nonempty Y]

/-- A nowhere dense horizontal set can be avoided on an open dense
Fσ subset of the graph. -/
theorem Full.erase (h : g.Full) (hd : ClopenOnNowhereDense D)
    (c : Y ↪ (ℕ → Bool)) (hi : ¬ HasIsolatedPoint Y) {E : Set D} (he : IsNowhereDense E) :
    ∃ B : Set X, IsOpen B ∧ Dense B ∧ IsGδ Bᶜ ∧ ∀ x ∈ B, g.base x ∉ E := by
  let S := g.base ⁻¹' E
  let e : S ↪ D := ⟨fun x ↦ g.base x,g.injective.comp Subtype.val_injective⟩
  have hr : IsNowhereDense (range e) :=
    he.mono (by rintro _ ⟨x,rfl⟩; exact x.property)
  obtain ⟨f,hf,hh⟩ := hd.extend e hr c (fun x ↦ g.value x)
  let T := {x : X | g.value x = f (g.base x)}
  have hc : IsClosed T := isClosed_eq g.continuous_value (hf.continuous.comp g.continuous_base)
  refine ⟨Tᶜ,hc.isOpen_compl,dense_iff_inter_open.mpr ?_,?_,fun x hx hm ↦ hx (hh ⟨x,hm⟩).symm⟩
  · rintro U ho ⟨x,hx⟩
    obtain ⟨H,hH,hm,he'⟩ := (IsLocallyConstant.iff_exists_open _).mp hf (g.base x)
    by_contra hn
    let W := U ∩ g.base ⁻¹' H
    have hw : IsOpen W := ho.inter (hH.preimage g.continuous_base)
    have ht (z : X) (hz : z ∈ W) : g.value z = f (g.base x) :=
      (show z ∈ T from Classical.byContradiction fun h' ↦ hn ⟨z,hz.1,h'⟩).trans
        (he' _ hz.2)
    have heq : g.value '' W = {f (g.base x)} :=
      subset_antisymm (by rintro _ ⟨z,hz,rfl⟩; exact ht z hz)
        (singleton_subset_iff.mpr ⟨x,⟨hx,hm⟩,ht x ⟨hx,hm⟩⟩)
    exact hi ⟨_,heq ▸ h.open_value W hw⟩
  rw [compl_compl]
  exact isClosed_diagonal.isGδ.preimage
    (g.continuous_value.prodMk (hf.continuous.comp g.continuous_base))

variable [SecondCountableTopology Y]

/-- Every open subset of the graph contains a cozero set dense in it. -/
theorem Full.dense_cozero (h : g.Full) (hd : ClopenOnNowhereDense D)
    (hi : ¬ HasIsolatedPoint Y) {U : Set X} (ho : IsOpen U) :
    ∃ V ⊆ U, IsCozero V ∧ U ⊆ closure V := by
  have : BaireSpace D :=
    NodecSpace.baire_of_almostP (fun _ he ↦ hd.closed he) AlmostPSpace.of_pSpace
  have := g.completely_normal hd
  obtain ⟨c⟩ := binary_colours (Y := Y)
  obtain ⟨s⟩ := g.side_exists (A := U) (B := Uᶜ)
    (by rw [ho.isClosed_compl.closure_eq]; exact disjoint_compl_right)
  have hn := (isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨stable.isOpen s.horizontal,stable.dense s.horizontal⟩).2
  obtain ⟨B,hb,hden,hg,hx⟩ := h.erase hd c hi hn
  refine ⟨U ∩ B,inter_subset_left,cozero_of_open (ho.inter hb) ?_,fun x hxu ↦ ?_⟩
  · have he : U ∩ B = (⋃ n, g.rect (closure (s.H n)) (s.K n)) ∩ B := by
      ext x
      constructor
      · rintro ⟨hu,hm⟩
        obtain ⟨n,hh⟩ := s.cover x hu
        exact ⟨mem_iUnion.mpr ⟨n,subset_closure hh.1,hh.2⟩,hm⟩
      rintro ⟨hm,hb'⟩
      obtain ⟨n,hh⟩ := mem_iUnion.mp hm
      have hst : g.base x ∈ stable s.H := not_not.mp (hx x hb')
      exact ⟨Classical.byContradiction fun hu ↦ s.avoid x hu n (stable.mem hst n hh.1)
        (subset_closure hh.2),hb'⟩
    rw [he,compl_inter,compl_iUnion]
    refine (IsGδ.iInter fun n ↦ ?_).union hg
    rw [rect,compl_inter,← preimage_compl,← preimage_compl]
    exact (isClosed_closure.isOpen_compl.isGδ.preimage g.continuous_base).union
      ((s.vertical n).isClosed_compl.isGδ.preimage g.continuous_value)
  refine mem_closure_iff.mpr fun W hw hxw ↦ ?_
  obtain ⟨z,hz,hz'⟩ := hden.exists_mem_open (hw.inter ho) ⟨x,hxw,hxu⟩
  exact ⟨z,hz'.1,hz'.2,hz⟩

end GraphMap

end TopologyByExample.ColourGraph
