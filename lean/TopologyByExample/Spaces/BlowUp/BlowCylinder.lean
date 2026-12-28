/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowTopCell
public import TopologyByExample.Spaces.CWConnectedSumAxisCells
public import TopologyByExample.Spaces.CWConnectedSumDecompositionCells
import all TopologyByExample.Spaces.CWConnectedSumAxisCells
import all TopologyByExample.Spaces.CWConnectedSumDecompositionCells

/-!
# A new marked ball in a connected sum

The joining cylinder contributes a cell of full dimension, with both
ends disjoint from its interior. A corner of its parameter disk goes
to a marked vertex on one end. This gives another marked ball, allowing
the connected sum to be followed by a blow-up.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.CWConnectedSum

open CWComplexes

variable {d : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {A : Set X} {B : Set Y}
  (a : CellAttach X A (d + 1)) (b : CellAttach Y B (d + 1))
  {ι κ : Type} (f : Decomposition A ι) (g : Decomposition B κ) (p : Boundary (d + 1))

private theorem corner [NeZero d] :
    cylinderMap p (diskCorner d 1).val = (p, 0) ∨
      cylinderMap p (diskCorner d 1).val = (p, 1) := by
  have hc : splitDisk d 1 (diskCorner d 1).val = (fun _ ↦ 1, fun _ ↦ 1) :=
    (splitDisk d 1).apply_symm_apply _
  rw [cylinderMap, hc, (directions p).bdry (by simp)]
  exact (time_boundary (v := fun _ ↦ 1) (by simp)).imp
    (fun h ↦ Prod.ext rfl h) (fun h ↦ Prod.ext rfl h)

variable [T2Space X] [T2Space Y] [Finite ι] [Finite κ]
  (hd : 0 < d) (hf : ∀ u, f.dim (f.label (endpoint a u)) < d + 1)
  (hg : ∀ u, g.dim (g.label (endpoint b u)) < d + 1)
  (hp : f.dim (f.label (endpoint a p)) = 0) (hq : g.dim (g.label (endpoint b p)) = 0)
  (tf : ∀ i, f.dim i ≤ d + 1) (tg : ∀ j, g.dim j ≤ d + 1)

include hd hf hg hp hq tf tg in
/-- The finite connected sum with a marked cylinder cell. The open
ball avoids both embedded ends, including all the original vertices. -/
theorem cylinder_ball {m : ℕ} (hm : d + 1 = 2 * (m + 1)) :
    CWComplexSpace (Space a b) ∧
      ∃ c : BlowUp.Ball (Space a b) (m + 1), Nonempty (BlowUp.Outside c) ∧
        (∀ x, leftEnd a b x ∉ BlowUp.inside c) ∧
        ∀ y, rightEnd a b y ∉ BlowUp.inside c := by
  let c : Decomposition (Space a b) (ι ⊕ κ ⊕ Bool) :=
    ⟨dimensions f g d, label a b f g p, param a b f g p, param_cont a b f g p,
      param_inj a b f g p, param_onto a b f g p, label_param a b f g p,
      lower a b f g p hd hf hg hp hq⟩
  let i : ι ⊕ κ ⊕ Bool := .inr (.inr true)
  have ht : ∀ j, c.dim j ≤ c.dim i := by
    rintro (j | j | _ | _)
    · exact tf j
    · exact tg j
    · exact d.succ_pos
    · exact le_rfl
  have : NeZero d := ⟨hd.ne'⟩
  let v := diskCorner d 1
  have hv : c.dim (c.label (c.param i v.val)) = 0 := by
    change dimensions f g d (label a b f g p (cylinder a b (cylinderMap p v.val))) = 0
    rcases corner p with h | h
    · rw [show cylinderMap p v.val = _ from h, cylinder_zero, label_right]
      exact hq
    · rw [show cylinderMap p v.val = _ from h, cylinder_one, label_left]
      exact hp
  obtain ⟨s, hs, he⟩ := c.exists_ball i ht ⟨v.val, v.property, hv⟩ (m := m) hm
  refine ⟨c.cw, s, hs, fun x ↦ ?_, fun y ↦ ?_⟩
  · rw [he]
    change label a b f g p (leftEnd a b x) ≠ i
    rw [label_left]
    exact Sum.inl_ne_inr
  · rw [he]
    change label a b f g p (rightEnd a b y) ≠ i
    rw [label_right]
    exact fun h ↦ Sum.inl_ne_inr (Sum.inr.inj h)

end TopologyByExample.CWConnectedSum
