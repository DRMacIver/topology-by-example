/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Interpret
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Room
public import TopologyByExample.Forcing.CoherentTree.FiniteLevels
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Avoiding a proposed mark

Consider the nodes of a particular tree that occur in every free tuple
at their height. They form a subtree above the bound on the existing
marks, with finite levels. If this tree acquires no branch in the pattern
extension, all sufficiently high nodes can therefore be avoided individually.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel TreePoset CaptureEvents CoherentTree

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A T Z a α : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- At this level each proposed mark on T can be avoided. -/
def Loose (P : ForcingPoset V) (T Z a α : ZFSet.{u}) :=
  ∀ x ∈ T, ∀ p ∈ P.P, ∃ q ∈ P.P, P.Le q p ∧ ∃ s ∈ fins V,
    Gives Z q α s ∧ Free s a ∧ ZFSet.pair T x ∉ s

/-- The avoidance requirement is first-order. -/
theorem def_loose (P : ForcingPoset V) (ht : T ∈ V) : Definable3 V (Loose P T) := by
  have hf := fins_mem (V := V)
  have hp := P.P_mem
  unfold Loose Gives
  zfdef [definable_le P, def_at, def_free]

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- The pattern order adds no cofinal branch through this particular tree. -/
def StaysBranchless (P : ForcingPoset M.carrier) (T : ZFSet.{u}) :=
  ∀ G (hg : IsGeneric P G), Branchless (M.extend _ hg).carrier T

/-- Once one free tuple exists above all marks, every sufficiently high
node of a tree which stays branchless can be avoided by a free tuple. -/
theorem Room.avoid (h : Room P Z a α) (hp : HasCCC M.carrier P) (hz : Promise P A Z)
    (ha : a ∈ M.carrier) (hα : α ∈ aleph1In M.carrier) (hb : Bound a α)
    (ht : T ∈ trees M.carrier) (hg : IsGeneric P G) (hn : Branchless (M.extend _ hg).carrier T) :
    ∃ γ ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, γ ⊆ β →
      ∀ x ∈ T, ∃ t ∈ fins M.carrier, ZFSet.pair β t ∈ eval (space M.carrier) Z G ∧
        Free t a ∧ ZFSet.pair T x ∉ t := by
  let W := (M.extend _ hg).carrier
  let Y := eval (space M.carrier) Z G
  have hw : M.carrier ⊆ W := subset_genericExtension _ hg.one_mem
  obtain ⟨ht, hs⟩ := mem_trees.mp ht
  let H := ZFSet.sep (fun x ↦ α ⊆ dom x ∧ ∀ t ∈ fins M.carrier,
    ZFSet.pair (dom x) t ∈ Y → Free t a → ZFSet.pair T x ∈ t) T
  have hH : H ∈ W := by
    have hY : Y ∈ W := eval_mem hg space_mem hz.mem
    have ht' := hw ht
    have ha' := hw ha
    have hf := hw fins_mem
    have hα' := hw (trans aleph1In_mem hα)
    exact sep_mem_of_definable (by zfdef [def_free]) ht'
  have hf (β) (hβ : β ∈ aleph1In M.carrier) : {x | x ∈ H ∧ dom x = β}.Finite := by
    by_cases hab : α ⊆ β
    · obtain ⟨s, hs, hs', hsa⟩ := (h.raise hz hb hβ hab).read hz ha hβ hg
      refine (((mem_fins.mp hs).2).preimage (f := fun y ↦ ZFSet.pair T y)
        fun _ _ _ _ e ↦ (ZFSet.pair_inj.mp e).2).subset ?_
      rintro x ⟨hx, he⟩
      exact (ZFSet.mem_sep.mp hx).2.2 _ hs (he.symm ▸ hs') hsa
    exact Set.finite_empty.subset fun x hx ↦
      (hab (hx.2 ▸ (ZFSet.mem_sep.mp hx.1).2.1)).elim
  have hc (x) (hx : x ∈ H) (β) (hβ : β ∈ aleph1In M.carrier) (hab : α ⊆ β) (hbx : β ⊆ dom x) :
      ∃ y ∈ H, dom y = β ∧ y ⊆ x := by
    obtain ⟨hx, -, hu⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨y, hy, hyd, hyx⟩ := exists_restrict hs hx hβ hbx
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hy, hyd.symm ▸ hab, fun t ht ht' hta ↦ ?_⟩, hyd, hyx⟩
    rw [hyd] at ht'
    obtain ⟨s, hs', hsy, hst⟩ := hz.refine hg ht' (hs.isOrdinal_dom hx) hbx
    obtain ⟨p, -, hpt⟩ := hz.toCode.eval_iff.mp ht'
    have hsa := hta.above (hb.raise hab) (hz.height hpt) (mem_fins.mp hs').1 hst
    obtain ⟨c, hc, hcx⟩ := hst _ (hu _ hs' hsy hsa)
    obtain ⟨U, -, z, -, rfl⟩ := mem_nodes.mp ((mem_fins.mp ht).1 hc)
    obtain ⟨rfl, hzx⟩ := nodeLe_pair.mp hcx
    have he := eq_of_dom (tree_isFunction hs hx) hzx hyx
      ((lev_pair.mp (hz.height hpt _ hc)).trans hyd.symm)
    exact he ▸ hc
  obtain ⟨γ, hγ, hu⟩ := hn.bounded_of_finite hw (ccc_aleph1In_eq _ _ hp hg)
    ht hs hH ZFSet.sep_subset hα (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2.1) hf hc
  obtain ⟨δ, hδ, hαδ, hγδ⟩ := exists_aleph1In_upper hα hγ
  refine ⟨_, hδ, fun β hβ hδβ x hx ↦ ?_⟩
  have hαβ : α ⊆ β := fun _ h ↦ hδβ (hαδ h)
  obtain ⟨s, hs, hs', hsa⟩ := (h.raise hz hb hβ hαβ).read hz ha hβ hg
  by_contra! hbad
  obtain ⟨p, -, hps⟩ := hz.toCode.eval_iff.mp hs'
  have he := lev_pair.mp (hz.height hps _ (hbad _ hs hs' hsa))
  apply hu x _ (fun _ h ↦ he.symm ▸ hδβ (hγδ h))
  exact ZFSet.mem_sep.mpr ⟨hx, he.symm ▸ hαβ, fun _ ht hh ↦ hbad _ ht (he ▸ hh)⟩

end TopologyByExample.Forcing.CaptureMarks
