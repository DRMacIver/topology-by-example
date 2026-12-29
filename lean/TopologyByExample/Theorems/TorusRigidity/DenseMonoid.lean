/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.DenseEmbedding
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Extending a cyclic group law by density

On a compact Hausdorff space a continuous operation agreeing with addition on a dense
cyclic image makes the space a compact abelian group. The existence of inverses follows
from compactness of the projection of the graph of the inverse relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology

namespace TopologyByExample.TorusRigidity

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]

/-- A continuous binary operation extending addition along a dense integer sequence
is the multiplication of a compact abelian topological group. -/
theorem group_of_dense_addition {u : ℤ → X} (hd : DenseRange u)
    (m : X → X → X) (hc : Continuous m.uncurry) (hu : ∀ i j, m (u i) (u j) = u (i + j)) :
    ∃ _ : CommGroup X, IsTopologicalGroup X ∧ (1 : X) = u 0 ∧ ∀ x y : X, x * y = m x y := by
  have h₁ (x : X) : m (u 0) x = x := by
    refine hd.induction_on x (isClosed_eq ?_ continuous_id) ?_
    · exact hc.comp (continuous_const.prodMk continuous_id)
    · intro i
      rw [hu, zero_add]
  have hm (x y : X) : m x y = m y x := by
    refine hd.induction_on₂ (isClosed_eq hc (hc.comp continuous_swap)) ?_ x y
    intro i j
    rw [hu, hu, add_comm]
  have ha (x y z : X) : m (m x y) z = m x (m y z) := by
    have hleft : Continuous (fun p : X × X × X ↦ m (m p.1 p.2.1) p.2.2) :=
      hc.comp ((hc.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk continuous_snd.snd)
    have hright : Continuous (fun p : X × X × X ↦ m p.1 (m p.2.1 p.2.2)) :=
      hc.comp (continuous_fst.prodMk (hc.comp continuous_snd))
    refine hd.induction_on₃ (isClosed_eq hleft hright) ?_ x y z
    intro i j k
    rw [hu, hu, hu, hu, add_assoc]
  let R := {p : X × X | m p.2 p.1 = u 0}
  have hR : IsClosed R := isClosed_eq (hc.comp continuous_swap) continuous_const
  have hi (x : X) : ∃ y : X, m y x = u 0 := by
    have hx : x ∈ Prod.fst '' R := by
      refine hd.induction_on x (isClosedMap_fst_of_compactSpace _ hR) ?_
      intro i
      exact ⟨(u i, u (-i)), by simpa [R] using hu (-i) i, rfl⟩
    obtain ⟨⟨a, b⟩, h, rfl⟩ := hx
    exact ⟨b, h⟩
  choose inv hinv using hi
  let : CommGroup X := {
    mul := m
    mul_assoc := ha
    one := u 0
    one_mul := h₁
    mul_one := fun x ↦ (hm x _).trans (h₁ x)
    mul_comm := hm
    inv := inv
    inv_mul_cancel := hinv }
  have hv : Continuous (Inv.inv : X → X) := by
    apply continuous_of_isClosed_graph
    convert hR using 1
    ext p
    change p.1⁻¹ = p.2 ↔ p.2 * p.1 = 1
    rw [eq_comm, eq_inv_iff_mul_eq_one]
  exact ⟨inferInstance, { continuous_mul := hc, continuous_inv := hv }, rfl, fun _ _ ↦ rfl⟩

end TopologyByExample.TorusRigidity
