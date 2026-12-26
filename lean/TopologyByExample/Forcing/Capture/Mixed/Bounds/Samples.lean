/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Truth

/-!
# All intersections with a bounded set of model elements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

open NoNewReals (names mem_names)

variable {P Q : ForcingPoset M.carrier}

/-- On any set of values of earlier model names, all the traces
of later model sets form a countable family in the earlier universe. -/
theorem Supports.samples (s : Supports P Q θ K) (hg : IsGeneric Q G)
    (hu : I ∈ (M.extend P (s.cut.generic hg)).carrier)
    (hs : I ⊆ genericSubmodel P K (part P G)) :
    let V := (M.extend P (s.cut.generic hg)).carrier
    ∃ Z ∈ V, IsCountableIn V Z ∧
      ∀ z, z ∈ Z ↔ ∃ D ∈ genericSubmodel Q K G, z = D ∩ I := by
  let U := M.extend P (s.cut.generic hg)
  have hw : M.carrier ⊆ U.carrier := subset_genericExtension _ (s.cut.generic hg).one_mem
  have hJ := s.cut.generic hg
  have h := s.knows
  have ha := hw (name_set P h.elem.1)
  have hb := hw (name_set Q h.elem.1)
  have hc : IsCountableIn U.carrier (names Q K) :=
    isCountableIn_of_subset hb (hw h.elem.1) ZFSet.sep_subset (count_later hw h.elem.2.1)
  have hG : genericSet P (part P G) ∈ U.carrier := genericSet_mem_genericExtension _ hJ.toIsFilter
  obtain ⟨E, he, he'⟩ := CSIter.valuation_graph hG (fun _ ↦ mem_genericSet hJ.subset) ha
  obtain ⟨R, hr, hv⟩ := s.table hg
  let S b x := ∃ a ∈ names P K, ZFSet.pair a x ∈ E ∧ ZFSet.pair a b ∈ R
  have hd : Definable2 U.carrier S := by unfold S; zfdef
  have hf (b) (hbn : b ∈ names Q K) : ZFSet.sep (S b) I = val G b ∩ I := by
    ext x
    rw [ZFSet.mem_sep, ZFSet.mem_inter, and_comm (a := x ∈ val G b)]
    refine and_congr_right fun hx ↦ ?_
    have hl (a) (hn : a ∈ names P K) :
        a ∈ names Q K ∧ val (part P G) a = val G a := by
      obtain ⟨hk, hn⟩ := mem_names.mp hn
      obtain ⟨hn', he⟩ := CaptureStages.lift (G := G) s.cut hn
      exact ⟨mem_names.mpr ⟨hk, hn'⟩, he⟩
    constructor
    · rintro ⟨a, hn, hax, hab⟩
      rw [(he' _ hn _).mp hax, (hl _ hn).2]
      exact (hv _ (hl _ hn).1 _ hbn).mp hab
    intro hxb
    obtain ⟨a, hak, hn, rfl⟩ := (mem_genericSubmodel_iff _ hJ.one_mem).mp (hs hx)
    have hm : a ∈ names P K := mem_names.mpr ⟨hak, hn⟩
    rw [(hl _ hm).2] at hxb
    exact ⟨_, hm, (he' _ hm _).mpr rfl, (hv _ (hl _ hm).1 _ hbn).mpr hxb⟩
  obtain ⟨Z, hz, hzc, hh⟩ := sections hb hc hu hd
  refine ⟨_, hz, hzc, fun z ↦ ?_⟩
  rw [hh]
  constructor
  · rintro ⟨b, hbn, rfl⟩
    obtain ⟨hk, hn⟩ := mem_names.mp hbn
    exact ⟨_, (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, hk, hn, rfl⟩, hf _ hbn⟩
  rintro ⟨D, hd', rfl⟩
  obtain ⟨b, hk, hn, rfl⟩ := (mem_genericSubmodel_iff _ hg.one_mem).mp hd'
  have hbn : b ∈ names Q K := mem_names.mpr ⟨hk, hn⟩
  exact ⟨_, hbn, (hf _ hbn).symm⟩

end TopologyByExample.Forcing.CaptureMixed
