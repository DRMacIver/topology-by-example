/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SelfTree.Recursion
import TopologyByExample.Forcing.Cardinals.BinarySequences
import TopologyByExample.Forcing.Combinatorics.DiamondCH
import TopologyByExample.Forcing.Combinatorics.SouslinTree.Sealing

/-!
# A Souslin tree projecting onto itself

Use diamond to seal every maximal antichain at a countable level. The resulting
normal binary tree allows all initial-segment replacements and projects onto
itself by reading the odd digits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}

/-- Diamond gives a normal binary Souslin tree which is homogeneous under
prefix changes and admits the projection onto its odd digits. -/
theorem exists_tree (h : DiamondIn M) :
    ∃ S ∈ M, IsBinarySouslinTreeIn M S ∧ Patching S ∧ Projects M S := by
  have h1 := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  obtain ⟨e, he, hei⟩ := hasInjectionIn_binSeqsIn_aleph1 (diamondIn_implies_chIn h)
  obtain ⟨D, hD, -, -, hDs⟩ := h
  obtain ⟨f, H, hc⟩ := exists_levels hD he
  let S := below f (aleph1In M)
  have hb : Built M (aleph1In M) S := H.built h1 ho subset_rfl hc
  have hS := hb.mem
  have hs : S ⊆ binSeqsIn M := H.sub subset_rfl
  have hcut {α} (hα : α ∈ aleph1In M) :
      below f α = ZFSet.sep (fun t ↦ dom t ∈ α) S := by
    ext p
    exact (H.shorter subset_rfl hc (ho.isTransitive _ hα)).trans (by rw [ZFSet.mem_sep])
  have hcount (α) (hα : α ∈ aleph1In M) :
      IsCountableIn M (ZFSet.sep (fun t ↦ dom t ∈ α) S) := by
    rw [← hcut hα]
    exact H.countable (D := D) (e := e) hα fun β hβ ↦ hc β (ho.isTransitive.mem_trans hβ hα)
  refine ⟨S, hS, isBinarySouslinTreeIn_iff.mpr ⟨hb.normal isLimitOrdinal_aleph1In, ?_⟩,
    hb.patching, hb.projects isLimitOrdinal_aleph1In.2.2⟩
  intro A hA hAS hAa
  obtain ⟨B, hB, hAB, hm⟩ := exists_maxAntichain_extending hS hA hAS hAa
  obtain ⟨hC, hCc⟩ := exists_sealing_club hS hs hcount he hei hB hm
  let X := ZFSet.sep (fun ξ ↦ ∃ a ∈ B, ZFSet.pair a ξ ∈ e) (aleph1In M)
  have hX : X ∈ M := sep_mem_of_definable (by zfdef) h1
  obtain ⟨α, hαS, hαC⟩ := (hDs X ((mem_powersetIn h1).mpr ⟨hX, ZFSet.sep_subset⟩)).2 _ hC hCc
  have hDα : apply D α = X ∩ α := (ZFSet.mem_sep.mp hαS).2
  obtain ⟨hα, hl, hcl, hac⟩ := ZFSet.mem_sep.mp hαC
  have hg {a} (ha : a ∈ below f α) : Marked D e α a ↔ a ∈ B := by
    obtain ⟨haS, hd⟩ := (H.shorter subset_rfl hc (ho.isTransitive _ hα)).mp ha
    rw [Marked, hDα]
    constructor
    · rintro ⟨ξ, hξ, haξ⟩
      obtain ⟨hv, a', ha', h'⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hξ).1
      obtain rfl := hei.2 a (hs haS) a' (hs (hm.1 ha')) ξ hv haξ h'
      exact ha'
    intro haB
    have hp := pair_apply_mem (isFunction_of_isFunc hei.1)
      ((dom_eq_of_isFunc hei.1).symm ▸ hs haS)
    exact ⟨_, ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨apply_mem_codomain hei.1 (hs haS),
      a, haB, hp⟩, hcl a haS hd⟩, hp⟩
  have hseal := (hc α hα).2 hl.2.1 hl.2.2 fun x hx ↦ by
    have hx' := (H.shorter subset_rfl hc (ho.isTransitive _ hα)).mp hx
    obtain ⟨a, ha, hd, h⟩ := hac x hx'.1 hx'.2
    have ha' := (H.shorter subset_rfl hc (ho.isTransitive _ hα)).mpr ⟨hm.1 ha, hd⟩
    exact ⟨a, ha', (hg ha').mpr ha, h⟩
  have hsub : A ⊆ ZFSet.sep (fun t ↦ dom t ∈ α) S := by
    intro x hx
    have hxS := hAS hx
    refine ZFSet.mem_sep.mpr ⟨hxS, ?_⟩
    by_contra hd
    have hle : α ⊆ dom x := by
      rcases (ho.mem hα).mem_trichotomous (ho.mem (hb.height hxS)) with h | rfl | h
      · exact (ho.mem (hb.height hxS)).isTransitive _ h
      · exact subset_rfl
      exact (hd h).elim
    have hxb : Bin α (restrictBin x α) := restrictBin_isFunc hle (hb.bin hxS)
    obtain ⟨a, ha, hma, hax⟩ := hseal _ ((H.at_level subset_rfl hc hα).mpr
      ⟨hb.cut_le hxS hα hle, hxb.dom_eq⟩)
    have hda := ((H.shorter subset_rfl hc (ho.isTransitive _ hα)).mp ha).2
    exact hm.2.1 a ((hg ha).mp hma) x (hAB hx) (fun h ↦ hd (h ▸ hda))
      (hax.trans (restrictBin_subset _ _))
  exact isCountableIn_of_subset hA (hcut hα ▸ H.below_mem (trans h1 hα)) hsub (hcount α hα)

end TopologyByExample.Forcing.SelfTree
