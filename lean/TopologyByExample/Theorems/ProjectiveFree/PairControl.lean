/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Reflection
public import TopologyByExample.Theorems.ProjectiveTree.Space

/-!
# Open families on pairs of nodes

For pairs already separated at a fixed coordinate, reflection
reduces any open family on the square to countably many members
above a common level. Its coverage is unchanged if we replace a
high pair by high predecessors of the same colours.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open ProjectiveTree

variable {Y : Type} {D : Data Y} [TopologicalSpace Y] [SecondCountableTopology Y]

/-- A family of open sets on the square admits a countable selection
on pairs separated at a fixed bit, above one level. The witnesses
also cover same-coloured predecessors still above that level. -/
theorem pair_control (ht : ReflectsPairs D.tree) (i : OmegaOne)
    {ι : Type*} (U : ι → Set (D.Space × D.Space)) (ho : ∀ j, IsOpen (U j)) :
    ∃ b, ∃ J : Set ι, J.Countable ∧ ∀ x y : D.Space,
      b ≤ D.tree.height x → b ≤ D.tree.height y → D.code x i ≠ D.code y i →
      (x,y) ∈ ⋃ j, U j → ∃ j ∈ J, ∀ z w : D.Space,
        D.tree.Prefix z x → D.tree.Prefix w y → b ≤ D.tree.height z →
        b ≤ D.tree.height w → D.colour z = D.colour x → D.colour w = D.colour y →
        (z,w) ∈ U j := by
  obtain ⟨B,hB⟩ := exists_seq_basis Y
  let R (n : ℕ × ℕ) (s t : D.tree.Node) :=
    ∃ j, ∀ x y : D.Space, D.tree.Prefix s x → D.tree.Prefix t y →
      D.colour x ∈ B n.1 → D.colour y ∈ B n.2 → (x,y) ∈ U j
  choose a ha hr using fun n ↦ ht (R n) i
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  let L := {s : D.tree.Node | D.tree.height s ≤ b}
  have : Countable L := (SouslinDowker.ofBinary D.tree).countable_below b
  let I := {p : (ℕ × ℕ) × L × L // R p.1 p.2.1.val p.2.2.val}
  choose f hf using fun p : I ↦ p.property
  refine ⟨b,range f,countable_range f,fun x y hx hy he hm ↦ ?_⟩
  obtain ⟨j,hj⟩ := mem_iUnion.mp hm
  obtain ⟨V,W,hv,hw,hx',hy',hs⟩ := isOpen_prod_iff.mp (ho j) x y hj
  obtain ⟨s,A,hxs,hA,hxA,h₁⟩ := D.presentation.refine_open V hv x hx'
  obtain ⟨t,C,hyt,hC,hyC,h₂⟩ := D.presentation.refine_open W hw y hy'
  obtain ⟨_,⟨m,rfl⟩,hm,hA'⟩ := hB.exists_subset_of_mem_open hxA hA
  obtain ⟨_,⟨n,rfl⟩,hn,hC'⟩ := hB.exists_subset_of_mem_open hyC hC
  have hst : R (m,n) s t :=
    ⟨j,fun _ _ h k hu hv ↦ hs ⟨h₁ _ h (hA' hu),h₂ _ k (hC' hv)⟩⟩
  have hb' := hb (mem_range_self (f := a) (m,n))
  have hsi : D.tree.Prefix x s := hxs
  have hti : D.tree.Prefix y t := hyt
  have hne : s.val i ≠ t.val i := by
    have hix := (ha (m,n)).trans_le (hb'.trans hx)
    have hiy := (ha (m,n)).trans_le (hb'.trans hy)
    intro eq
    apply he
    change D.bit x i = D.bit y i
    simp only [Data.bit,hix,hiy,ite_true,hsi.2 _ hix,hti.2 _ hiy,eq]
  obtain ⟨u,v,hu,hv,hup,hvp,hR⟩ := hr (m,n) s t
    (hb'.trans (hx.trans hsi.1)) (hb'.trans (hy.trans hti.1)) hne hst
  have hub := hu.le.trans hb'
  have hvb := hv.le.trans hb'
  let k : I := ⟨((m,n),⟨u,hub⟩,⟨v,hvb⟩),hR⟩
  refine ⟨f k,mem_range_self _,fun z w hz hw hz' hw' ez ew ↦ hf k z w ?_ ?_ ?_ ?_⟩
  · exact D.presentation.tree.compare hup (D.tree.prefix_trans hz hsi) (hub.trans hz')
  · exact D.presentation.tree.compare hvp (D.tree.prefix_trans hw hti) (hvb.trans hw')
  · exact ez.symm ▸ (show D.colour x ∈ B m from hm)
  exact ew.symm ▸ (show D.colour y ∈ B n from hn)

end TopologyByExample.ProjectiveFree
