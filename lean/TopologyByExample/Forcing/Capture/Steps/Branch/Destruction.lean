/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.TreeCCC
public import TopologyByExample.Forcing.Capture.Steps.Branch.Fixed
public import TopologyByExample.Forcing.Examples.MartinAxiomConsequences

/-!
# The region filter gives a branch in every later model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides
open CaptureVertices (def_app app_mem graph)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ η ξ k l a b n B D E X Y R S T p q x y z f m t L A g d u v e : ZFSet.{u}}

namespace Numbered

variable (H : Numbered V S L π)
include H

variable {G : Set ZFSet.{u}} {J : Levels W (aleph1In V) π}

/-- Two names selected by the filter extend to a common tree node. -/
theorem common (hg : IsGeneric (order J) G)
    (ha : α ∈ aleph1In V) (hb : β ∈ aleph1In V)
    (hp : cone (aleph1In V) π α k ∈ G) (hq : cone (aleph1In V) π β l ∈ G)
    (hex : nameOf L α k = ZFSet.pair x n) (hey : nameOf L β l = ZFSet.pair y m) :
    ∃ z ∈ S, x ⊆ z ∧ y ⊆ z := by
  obtain ⟨γ, hc, i, hi, hp, hq⟩ := (compatible J (hg.subset hp) (hg.subset hq)).mp
    (hg.toIsFilter.compat hp hq)
  obtain ⟨-, -, hac, rfl⟩ := mem_cone.mp hp
  obtain ⟨-, -, hbc, rfl⟩ := mem_cone.mp hq
  obtain ⟨u, -, z, hz, a, -, hu, hz', huz⟩ := (H.connects _ hc _ ha hac).2 _ hi
  obtain ⟨v, -, w, -, b, -, hv, hw', hvw⟩ := (H.connects _ hc _ hb hbc).2 _ hi
  rw [(ZFSet.pair_inj.mp (hex.symm.trans hu)).1, (ZFSet.pair_inj.mp (hey.symm.trans hv)).1]
  rw [(ZFSet.pair_inj.mp (hw'.symm.trans hz')).1] at hvw
  exact ⟨z, hz, huz, hvw⟩

/-- A generic from any earlier model over the numbered levels would
give a cofinal branch through the Souslin tree. -/
theorem destroys (hg : IsGeneric (order J) G) (hf : genericSet (order J) G ∈ V) : False := by
  have hs := H.souslin
  let F := genericSet (order J) G
  let A := ZFSet.sep (fun x ↦ ∃ α ∈ aleph1In V, ∃ k ∈ ZFSet.omega,
    ∃ p ∈ F, p = cone (aleph1In V) π α k ∧ ∃ n ∈ ZFSet.omega, nameOf L α k = ZFSet.pair x n) S
  have ha : A ∈ V := by
    have hp := H.table
    have hl := H.mem
    have ho' := aleph1In_mem (M := V)
    have hf' : F ∈ V := hf
    exact sep_mem_of_definable (by unfold nameOf; zfdef [def_cone ho' hp, def_app, app_mem])
      H.tree
  have hl (α) (ha : α ∈ aleph1In V) : ∃ x ∈ A, dom x = α := by
    obtain ⟨k, hk, h⟩ := generic_cone J hg ha
    obtain ⟨x, hx, hd, n, hn, he⟩ := (H.level _ ha).1 _ hk
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hx, _, ha, _, hk, _, (mem_genericSet hg.subset).mpr h, rfl,
      _, hn, he⟩, hd⟩
  have hfun : IsFunction (ZFSet.sUnion A) := by
    constructor
    · intro p hp
      obtain ⟨x, hx, h⟩ := ZFSet.mem_sUnion.mp hp
      exact (TreePoset.tree_isFunction hs (ZFSet.sep_subset hx)).1 p h
    intro i u v hu hv
    obtain ⟨x, hx, hu⟩ := ZFSet.mem_sUnion.mp hu
    obtain ⟨y, hy, hv⟩ := ZFSet.mem_sUnion.mp hv
    obtain ⟨-, α, ha, k, -, _, hp, rfl, n, -, hex⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, β, hb, l, -, _, hq, rfl, m, -, hey⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨z, hz, hxz, hyz⟩ := H.common hg ha hb ((mem_genericSet hg.subset).mp hp)
      ((mem_genericSet hg.subset).mp hq) hex hey
    exact (TreePoset.tree_isFunction hs hz).2 _ _ _ (hxz hu) (hyz hv)
  have hB : ZFSet.IsFunc (aleph1In V) (zfNat 2) (ZFSet.sUnion A) := by
    constructor
    · intro z hz
      obtain ⟨x, hx, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨α, ha, h⟩ := hs.1 x (ZFSet.sep_subset hx)
      obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ ha hi, hb⟩
    intro i hi
    obtain ⟨x, hx, hd⟩ := hl _ (isLimitOrdinal_aleph1In.2.2 _ hi)
    obtain ⟨a, ha⟩ := mem_dom.mp (show i ∈ dom x by rw [hd]; exact ZFSet.mem_insert _ _)
    have h : ZFSet.pair i a ∈ ZFSet.sUnion A := ZFSet.mem_sUnion.mpr ⟨_, hx, ha⟩
    exact ⟨a, h, fun _ hb ↦ hfun.2 _ _ _ hb h⟩
  refine souslinTree_no_cofinal_branch H.tree hs (sUnion_mem ha) hB ?_
  intro α ha
  obtain ⟨x, hx, hd⟩ := hl _ ha
  have he : restrict (ZFSet.sUnion A) α = x := by
    refine TreePoset.eq_of_dom hfun (fun _ hz ↦ (mem_restrict.mp hz).1)
      (fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨_, hx, hz⟩) ?_
    rw [dom_restrict, dom_eq_of_isFunc hB, hd]
    ext i
    rw [ZFSet.mem_inter, and_iff_right_of_imp (fun hz ↦ isOrdinal_aleph1In.isTransitive α ha hz)]
  rw [he]
  exact ZFSet.sep_subset hx

end Numbered


end TopologyByExample.Forcing.CaptureBranch
