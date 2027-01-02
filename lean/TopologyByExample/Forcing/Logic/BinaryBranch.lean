/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OperationGraphs
public import TopologyByExample.Forcing.Logic.Recursion
public import TopologyByExample.Forcing.Logic.Cube

/-!
# A branch through an internally pruned binary tree

A node of length n is a subset of n. When the zero child is
available take it, and otherwise take the one child. This is a
definable recursion on the model's own ω. The branch itself is
formed by Separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w : M.Domain}

/-- Every node has an extension to the next level. -/
def Pruned (M : MembershipModel.{u}) [M.Has .pairing] [M.Has .union] (w : M.Domain)
    (P : M.Domain → M.Domain → Prop) : Prop :=
  (∀ o, M.IsZero o → P o o) ∧ ∀ i ∈ w, ∀ j, M.Next i j →
    ∀ x, x ⊆ i → P i x → P j x ∨ P j (M.insert i x)

theorem branch (hw : M.Naturals w) {P : M.Domain → M.Domain → Prop}
    (h : Pruned M w P) (hd : M.RelDef P := by set_definable) :
    ∃ r, r ⊆ w ∧ ∀ i ∈ w, ∃ x, x ⊆ i ∧ P i x ∧ Agrees M i r x := by
  obtain ⟨R, hR⟩ := hd.code w (M.power w)
  have edge {i x} (hi : i ∈ w) (hx : x ⊆ w) : M.Edge R i x ↔ P i x := by
    refine hR.at_pair.trans ?_
    exact ⟨fun h => h.2.2, fun h => ⟨hi, mem_power.mpr hx, h⟩⟩
  let step := fun i x y =>
    (M.Edge R (M.insert i i) x ∧ y = x) ∨ (¬M.Edge R (M.insert i i) x ∧ y = M.insert i x)
  have total : ∀ i ∈ w, ∀ x ∈ M.power w, ∃ y ∈ M.power w, step i x y := by
    intro i hi x hx
    by_cases e : M.Edge R (M.insert i i) x
    · exact ⟨_, hx, .inl ⟨e, rfl⟩⟩
    refine ⟨M.insert i x, mem_power.mpr ?_, .inr ⟨e, rfl⟩⟩
    intro y hy
    rcases mem_insert.mp hy with rfl | ht
    · exact hi
    exact mem_power.mp hx _ ht
  have uniq : ∀ i ∈ w, ∀ x ∈ M.power w, ∀ y ∈ M.power w, ∀ z ∈ M.power w,
      step i x y → step i x z → y = z := by
    rintro _ _ _ _ _ _ _ _ (⟨h, rfl⟩ | ⟨h, rfl⟩) (⟨k, rfl⟩ | ⟨k, rfl⟩)
    · rfl
    · exact (k h).elim
    · exact (h k).elim
    · rfl
  obtain ⟨o, ho, hz⟩ := hw.zero
  obtain ⟨f, hf, h0, hs⟩ := hw.recursion (mem_power.mpr (hz.subset w)) step total uniq
    (by unfold TernaryDef step; set_definable)
  let r := M.cut w fun i => ∃ j y, M.Next i j ∧ M.Edge f j y ∧ i ∈ y
  have er (i) : i ∈ r ↔ i ∈ w ∧ ∃ j y, M.Next i j ∧ M.Edge f j y ∧ i ∈ y := mem_cut
  have good : ∀ i ∈ w, ∀ x, M.Edge f i x → x ⊆ i ∧ M.Edge R i x ∧ Agrees M i r x := by
    apply hw.induction (P := fun i =>
      ∀ x, M.Edge f i x → x ⊆ i ∧ M.Edge R i x ∧ Agrees M i r x) (by set_definable)
    · intro i hi x hx
      obtain rfl := hz.unique hi
      obtain rfl := hf.unique (h0 _ hz) hx
      exact ⟨subset_refl _, (edge ho (hz.subset w)).mpr (h.1 _ hz), fun k hk => (hz k hk).elim⟩
    intro i hi ih j hij y hy
    have hj := hw.toInductive.mem_next hi hij
    obtain ⟨x, hx', hx⟩ := hf.total hi
    obtain ⟨hxi, he, hag⟩ := ih x hx
    have hxw := mem_power.mp hx'
    have hxy := hs i hi j hij _ _ hx hy
    unfold step at hxy
    rw [(next_insert i).unique hij] at hxy
    have ja : Agrees M j r y := by
      intro k hk
      rcases hij.cases hk with rfl | hki
      · refine ⟨fun ha => ?_, fun h => (er _).mpr ⟨hi, _, _, hij, hy, h⟩⟩
        obtain ⟨_, l, z, hl, he, hz'⟩ := (er _).mp ha
        obtain rfl := hij.unique hl
        exact hf.unique he hy ▸ hz'
      rcases hxy with ⟨_, rfl⟩ | ⟨_, rfl⟩
      · exact hag k hki
      have hk' : k ≠ i := fun e => hw.irrefl hi (e ▸ hki)
      exact (hag k hki).trans (mem_insert.trans
        ⟨fun e => e.resolve_left hk', Or.inr⟩).symm
    refine ⟨?_, ?_, ja⟩
    · rcases hxy with ⟨_, rfl⟩ | ⟨_, rfl⟩
      · exact subset_trans hxi hij.subset
      intro k hk
      exact (hij k).mpr ((mem_insert.mp hk).imp_right (hxi k))
    · rcases hxy with ⟨e, rfl⟩ | ⟨e, rfl⟩
      · exact e
      exact (edge hj (mem_power.mp (hf.target hy))).mpr
        ((h.2 i hi j hij x hxi ((edge hi hxw).mp he)).resolve_left
          (fun t => e ((edge hj hxw).mpr t)))
  refine ⟨r, fun _ hr => (mem_cut.mp hr).1, fun i hi => ?_⟩
  obtain ⟨x, hx, he⟩ := hf.total hi
  obtain ⟨hxi, hx', hag⟩ := good i hi x he
  exact ⟨x, hxi, (edge hi (mem_power.mp hx)).mp hx', hag⟩

end Topology.Cube

end TopologyByExample.Forcing.MembershipModel
