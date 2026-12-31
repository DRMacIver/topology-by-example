/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsNoethDiagonal
public import Mathlib.Topology.NoetherianSpace
import Mathlib.Order.Zorn
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Maximal sets of simultaneous limits in a Noetherian space

Inside a fixed countable set S, consider the sets of limits of one
infinite subset of S. Each maximal such set is distinguished from
all others by finitely many of its points. There are therefore at most
countably many of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Joint

variable {X : Type*} [TopologicalSpace X] {S A : Set X}

/-- In a Noetherian space every infinite set contains an infinite
subset converging to every point of its own closure. -/
theorem thin [NoetherianSpace X] (hi : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ ∀ x ∈ closure T, Converges x T := by
  let B := {F : Closeds X | (S ∩ F).Infinite}
  have htop : (⊤ : Closeds X) ∈ B := by
    change (S ∩ univ).Infinite
    rwa [inter_univ]
  obtain ⟨F, hf, hm⟩ := wellFounded_lt.has_min B ⟨⊤, htop⟩
  refine ⟨S ∩ F, inter_subset_left, hf, fun x hx U hu ↦ ?_⟩
  have hxf : x ∈ F := closure_minimal inter_subset_right F.isClosed hx
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  let G : Closeds X := ⟨Vᶜ, ho.isClosed_compl⟩
  have hlt : F ⊓ G < F := inf_lt_left.mpr fun he ↦ he hxf hxv
  by_contra hn
  exact hm _ (show (S ∩ (F ⊓ G : Closeds X)).Infinite from
    (show ((S ∩ F) \ U).Infinite from hn).mono fun z (h : z ∈ (S ∩ F) \ U) ↦
      ⟨h.1.1, h.1.2, fun hz ↦ h.2 (hv hz)⟩) hlt

/-- All simultaneous limits in S of an infinite subset of S, maximal under inclusion. -/
def Full (S A : Set X) : Prop := Maximal (fun B ↦ B ⊆ S ∧ Possible S B) A

/-- Extend any set of simultaneous limits to a maximal one. -/
theorem extend (h : Space .four (ℕ → X)) (hs : S.Countable) (ha : A ⊆ S)
    (hp : Possible S A) : ∃ M, A ⊆ M ∧ Full S M := by
  classical
  refine zorn_subset_nonempty {B | B ⊆ S ∧ Possible S B} (fun c hc hch hne ↦ ?_) A ⟨ha, hp⟩
  have := hne.to_subtype
  have hu : ⋃₀ c ⊆ S := sUnion_subset fun _ ht ↦ (hc ht).1
  refine ⟨⋃₀ c, ⟨hu, of_finite h (hs.mono hu) ?_⟩, fun _ ht ↦ subset_sUnion_of_mem ht⟩
  intro K hk hku
  rw [sUnion_eq_iUnion] at hku
  obtain ⟨I, hi, hI⟩ := finite_subset_iUnion hk hku
  obtain ⟨m, hle⟩ := hch.directedOn.directed_val.finset_le hi.toFinset
  have hkm : K ⊆ m.val := hI.trans (iUnion₂_subset fun i hi' ↦ hle i (hi.mem_toFinset.mpr hi'))
  obtain ⟨T, ht, hti, hv⟩ := (hc m.property).2
  exact ⟨T, ht, hti, fun x hx ↦ hv x (hkm hx)⟩

variable [NoetherianSpace X]

/-- Thin a witness to a maximal set until its closure has exactly
the prescribed trace on S. -/
theorem Full.trace (hm : Full S A) {W : Set X} (hw : W ⊆ S) (hp : Possible W A) :
    ∃ T ⊆ W, T.Infinite ∧ S ∩ closure T = A ∧ ∀ x ∈ closure T, Converges x T := by
  obtain ⟨B, hb, hi, hv⟩ := hp
  obtain ⟨T, ht, hti, ht'⟩ := thin hi
  have hs : T ⊆ S := ht.trans (hb.trans hw)
  have ha : A ⊆ S ∩ closure T := by
    intro x hx
    refine ⟨hm.prop.1 hx, mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
    obtain ⟨z, hz, hzu⟩ := hti.exists_notMem_finite (hv x hx U hu)
    exact ⟨z, by_contra fun hn ↦ hzu ⟨ht hz, hn⟩, hz⟩
  exact ⟨T, ht.trans hb, hti, subset_antisymm
    (hm.2 ⟨inter_subset_left, T, hs, hti, fun x hx ↦ ht' x hx.2⟩ ha) ha, ht'⟩

/-- Finitely many of the limits distinguish each maximal set. -/
theorem Full.isolated (h : Space .four (ℕ → X)) (hs : S.Countable) (hm : Full S A) :
    ∃ K : Set X, K.Finite ∧ K ⊆ A ∧ ∀ B, Full S B → K ⊆ B → B = A := by
  classical
  by_contra! hn
  have hp : Possible (S \ A) A := by
    apply of_finite h (hs.mono hm.prop.1)
    intro K hk hka
    obtain ⟨B, hb, hkb, hne⟩ := hn K hk hka
    have hba : ¬ B ⊆ A := fun he ↦ hne (subset_antisymm he (hb.2 hm.prop he))
    obtain ⟨x, hx, hxa⟩ := not_subset.mp hba
    obtain ⟨T, -, -, heq, -⟩ := hm.trace Subset.rfl hm.prop.2
    have hn' : x ∉ closure T := fun ht ↦ hxa (heq ▸ (show x ∈ S ∩ closure T from
      ⟨hb.prop.1 hx, ht⟩))
    obtain ⟨R, hr, hri, hv⟩ := hb.prop.2
    have hf := hv x hx _ (isClosed_closure.isOpen_compl.mem_nhds hn')
    rw [sdiff_compl] at hf
    refine ⟨R \ closure T, ?_, ?_, fun y hy U hu ↦
      (hv y (hkb hy) U hu).subset (sdiff_subset_sdiff sdiff_subset Subset.rfl)⟩
    · intro z hz
      exact ⟨hr hz.1, fun hza ↦ hz.2 (show z ∈ S ∩ closure T from heq.symm ▸ hza).2⟩
    have hi : (R \ (R ∩ closure T)).Infinite := hri.sdiff hf
    exact hi.mono fun z (hz : z ∈ R \ (R ∩ closure T)) ↦ ⟨hz.1, fun h ↦ hz.2 ⟨hz.1, h⟩⟩
  obtain ⟨T, ht, hi, heq, -⟩ := hm.trace sdiff_subset hp
  obtain ⟨x, hx⟩ := hi.nonempty
  exact (ht hx).2 (heq ▸ (show x ∈ S ∩ closure T from ⟨(ht hx).1, subset_closure hx⟩))

/-- There are at most countably many maximal sets of simultaneous limits in S. -/
theorem countable_full (h : Space .four (ℕ → X)) (hs : S.Countable) :
    {M | Full S M}.Countable := by
  classical
  let Z := {M | Full S M}
  choose K hk ha hu using fun M : Z ↦ Full.isolated h hs M.property
  let f : Z → {K : Set X | K.Finite ∧ K ⊆ S} := fun M ↦
    ⟨K M, hk M, (ha M).trans (show Full S M.val from M.property).prop.1⟩
  have hin : Injective f := by
    intro M N he
    have he' : K M = K N := congrArg Subtype.val he
    exact Subtype.ext (hu N M.val M.property (he' ▸ ha M))
  have := (countable_ofPred_finite_subset hs).to_subtype
  exact hin.countable

end TopologyByExample.Alpha.Joint
