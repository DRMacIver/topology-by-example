/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.AmbientCovers
public import TopologyByExample.Forcing.Internal.Regularity
public import TopologyByExample.Forcing.Combinatorics.FiniteCharacter

/-!
# Minimal closed sets meeting a family of closures

In a compact subspace meeting each given open, remove a maximal family
of opens whose finite unions still leave each closure represented.
Minimality turns relative open sets into tests against the given family.
The well-order is needed only for the ambient topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x y U V A B : ZFSet.{u}}


variable {𝒰 : ZFSet.{u}} {K Y : S.Part}

/-- Each closure meets the subspace and the resulting intersections
refine all nonempty relative opens. -/
structure Hits (Y : S.Part) (𝒰 : ZFSet.{u}) : Prop where
  meets : ∀ U ∈ 𝒰, ∃ x ∈ Y.val, Adherent S.opens U x
  refines : ∀ V ∈ Y.traces, V ≠ ∅ → ∃ U ∈ 𝒰,
    ∀ x ∈ Y.val, Adherent S.opens U x → x ∈ V

theorem Space.Part.IsClosed.inter {A B : S.Part} (ha : A.IsClosed) (hb : B.IsClosed) :
    (A ∩ B).IsClosed := by
  have he : (A ∩ B)ᶜ = Aᶜ ∪ Bᶜ := by ext x; simp [or_iff_not_imp_left]
  exact show (A ∩ B)ᶜ.IsOpen from he.symm ▸ Space.Part.IsOpen.union ha hb

theorem Compact.hitting (hc : Compact M K.val K.traces) (hk : K.IsClosed)
    (hw : WellOrderableIn M S.opens) (hm : 𝒰 ∈ M) (hs : 𝒰 ⊆ S.opens)
    (h : ∀ U ∈ 𝒰, ∃ x ∈ K.val, x ∈ U) :
    ∃ Y : S.Part, Y ⊆ K ∧ Y.IsClosed ∧ Hits Y 𝒰 := by
  let P := fun (F : ZFSet.{u}) ↦ ∀ U ∈ 𝒰, ∃ x ∈ K.val, Adherent S.opens U x ∧ ∀ W ∈ F, x ∉ W
  have hd : Definable1 M P := by
    have := K.mem
    have := S.opens_mem
    unfold P Adherent
    zfdef
  have h0 : ∀ F ∈ finSubsetsIn M S.opens, F ⊆ ∅ → P F := by
    intro F _ hf U hu
    obtain ⟨x, hx, hxu⟩ := h U hu
    exact ⟨x, hx, fun _ _ hxv ↦ ⟨x, hxu, hxv⟩, fun _ hw ↦ (ZFSet.notMem_empty _ (hf hw)).elim⟩
  obtain ⟨J, hj, hjs, _, good, max⟩ := hw.maximal_finite S.opens_mem (empty_mem M)
    (ZFSet.empty_subset _) hd h0
  have ho := S.topology.sUnion ((mem_powersetIn S.opens_mem).mpr ⟨hj, hjs⟩)
  let Y := K ∩ (S.openPart ho)ᶜ
  have hy : ∀ x, x ∈ Y.val ↔ x ∈ K.val ∧ ∀ W ∈ J, x ∉ W := by
    intro x
    change x ∈ K.val ∩ (S.carrier \ ZFSet.sUnion J) ↔ _
    rw [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sUnion]
    exact ⟨fun ⟨hx, _, hn⟩ ↦ ⟨hx, fun W hw h' ↦ hn ⟨W, hw, h'⟩⟩,
      fun ⟨hx, hn⟩ ↦ ⟨hx, K.subset hx, fun ⟨W, hw, hxw⟩ ↦ hn W hw hxw⟩⟩
  refine ⟨Y, fun x hx ↦ ((hy x).mp hx).1, hk.inter (S.open_compl_closed ho), ?_, ?_⟩
  · intro U hu
    let C := (S.openPart (hs hu)).closure
    have ho' : Cᶜ.val ∈ S.opens := (S.openPart (hs hu)).isClosed_closure
    have hi := insert_mem (trans S.opens_mem ho') hj
    by_contra hn
    have hcov : Covers K.val (insert Cᶜ.val J) := by
      intro x hx
      by_cases hxc : x ∈ C.val
      · by_contra hn'
        exact hn ⟨x, (hy x).mpr ⟨hx, fun W hw hxw ↦
          hn' ⟨W, ZFSet.mem_insert_of_mem _ hw, hxw⟩⟩,
          ((S.openPart (hs hu)).mem_closure_val.mp hxc).2⟩
      exact ⟨_, ZFSet.mem_insert _ _, ZFSet.mem_sdiff.mpr ⟨K.subset hx, hxc⟩⟩
    obtain ⟨F, hf, hF⟩ := hc.ambient ((mem_powersetIn S.opens_mem).mpr
      ⟨hi, fun _ hh ↦
        (ZFSet.mem_insert_iff.mp hh).elim (fun he ↦ he.symm ▸ ho') (fun hw ↦ hjs hw)⟩) hcov
    obtain ⟨hfs, hff⟩ := (mem_finSubsetsIn_iff hi).mp hf
    have hg : F ∩ J ∈ finSubsetsIn M S.opens :=
      mem_finSubsetsIn_of_finite S.opens_mem (hff.subset fun _ hh ↦ (ZFSet.mem_inter.mp hh).1)
        fun _ hh ↦ hjs (ZFSet.mem_inter.mp hh).2
    obtain ⟨x, hx, ha, hn⟩ := good _ hg (fun _ hh ↦ (ZFSet.mem_inter.mp hh).2) U hu
    obtain ⟨W, hW, hxw⟩ := hF x hx
    rcases ZFSet.mem_insert_iff.mp (hfs hW) with rfl | hW'
    · exact (ZFSet.mem_sdiff.mp hxw).2
        ((S.openPart (hs hu)).mem_closure_val.mpr ⟨K.subset hx, ha⟩)
    exact hn W (ZFSet.mem_inter.mpr ⟨hW, hW'⟩) hxw
  · intro V hv hn
    obtain ⟨W, hw, rfl⟩ := Y.mem_traces.mp hv
    have hW : W ∉ J := fun hw' ↦ hn (ZFSet.ext fun x ↦
      ⟨fun h ↦ let ⟨hxw, hx⟩ := ZFSet.mem_inter.mp h
        (((hy x).mp hx).2 W hw' hxw).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩)
    obtain ⟨F, _, hf, hbad⟩ := max W hw hW
    unfold P at hbad
    push Not at hbad
    obtain ⟨U, hu, hU⟩ := hbad
    refine ⟨U, hu, fun x hx ha ↦ ZFSet.mem_inter.mpr ⟨?_, hx⟩⟩
    obtain ⟨hk, hj⟩ := (hy x).mp hx
    obtain ⟨V, hv, hxv⟩ := hU x hk ha
    exact ((hf _ hv).resolve_right fun hv' ↦ hj _ hv' hxv) ▸ hxv

end TopologyByExample.Forcing.Internal
