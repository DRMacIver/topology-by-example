/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Theorems.ClosuresMeet

/-!
# TBE-OP-1056: a connected infinite box product of Hausdorff spaces

Question 3.2 of V. A. Chatyrko and Y. Nyagahakwa (Questions Answers Gen. Topology 33 (2015))
asks whether there is an infinite family of nondegenerate connected Hausdorff spaces whose box
product is connected. V. A. Chatyrko answered yes (*The (dis)connectedness of products of
Hausdorff spaces in the box topology*, Comment. Math. Univ. Carolin. 62 (2021), 483–489, read
directly). Call a space *Brown* if the closures of any two nonempty open sets meet. His
Proposition 4.1 says that a box product of Brown spaces is Brown, by the following argument:
two nonempty open sets of the box product contain basic boxes `∏ Bᵢ` and `∏ Cᵢ`, the closure of
a box contains the product of the closures, and a point of `cl Bᵢ ∩ cl Cᵢ` chosen in each
coordinate lies in both closures. A Brown space is connected, and his Corollary 4.4 lists the
Kirch space among the Hausdorff Brown spaces, so every box power of the Kirch space is
connected.

This file formalizes that argument (`TbeOp1056.connectedSpace_box`) and applies it to
countably many copies of `TopologyByExample.KirchSpace`, which the library proves Hausdorff,
preconnected and Brown.

## Main results

* `TbeOp1056.closure_inter_closure_nonempty_box`: a box product of Brown spaces is Brown.
* `TbeOp1056.proved`: some infinite box product of nontrivial connected Hausdorff spaces is
  connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1056

open TopologyByExample.OpenProblems.QagtPartQ2

variable {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)]

/-- Every point of an open set of the box product lies in a basic open box inside the set. -/
theorem exists_box_subset {o : Set (∀ i, X i)} (ho : IsOpen[boxProductTopology X] o)
    {x : ∀ i, X i} (hx : x ∈ o) :
    ∃ W : ∀ i, Set (X i), (∀ i, IsOpen (W i)) ∧ (∀ i, x i ∈ W i) ∧
      {f : ∀ i, X i | ∀ i, f i ∈ W i} ⊆ o := by
  change TopologicalSpace.GenerateOpen _ o at ho
  revert hx
  induction ho with
  | basic s hs =>
    intro hx
    obtain ⟨W, hW, rfl⟩ := hs
    exact ⟨W, hW, hx, subset_rfl⟩
  | univ => exact fun _ ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ trivial, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    intro hx
    obtain ⟨W, hW, hxW, hWs⟩ := ihs hx.1
    obtain ⟨W', hW', hxW', hWt⟩ := iht hx.2
    exact ⟨fun i ↦ W i ∩ W' i, fun i ↦ (hW i).inter (hW' i), fun i ↦ ⟨hxW i, hxW' i⟩,
      fun f hf ↦ ⟨hWs fun i ↦ (hf i).1, hWt fun i ↦ (hf i).2⟩⟩
  | sUnion S _ ih =>
    intro hx
    obtain ⟨s, hsS, hxs⟩ := hx
    obtain ⟨W, hW, hxW, hWs⟩ := ih s hsS hxs
    exact ⟨W, hW, hxW, hWs.trans (subset_sUnion_of_mem hsS)⟩

/-- In the box topology, the closure of a box contains the product of the closures. -/
theorem mem_closure_box {U : ∀ i, Set (X i)} {x : ∀ i, X i} (hx : ∀ i, x i ∈ closure (U i)) :
    x ∈ @closure _ (boxProductTopology X) {f : ∀ i, X i | ∀ i, f i ∈ U i} := by
  refine (@mem_closure_iff _ (boxProductTopology X) _ _).2 fun o ho hxo ↦ ?_
  obtain ⟨W, hW, hxW, hWo⟩ := exists_box_subset ho hxo
  choose y hy using fun i ↦ mem_closure_iff.1 (hx i) (W i) (hW i) (hxW i)
  exact ⟨y, hWo fun i ↦ (hy i).1, fun i ↦ (hy i).2⟩

/-- **Chatyrko, Proposition 4.1.** If in every factor the closures of any two nonempty open
sets meet, then the same holds in the box product. -/
theorem closure_inter_closure_nonempty_box
    (h : ∀ i, ∀ U V : Set (X i), IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty) :
    ∀ U V : Set (∀ i, X i), IsOpen[boxProductTopology X] U → IsOpen[boxProductTopology X] V →
      U.Nonempty → V.Nonempty →
      (@closure _ (boxProductTopology X) U ∩ @closure _ (boxProductTopology X) V).Nonempty := by
  intro U V hU hV ⟨u, hu⟩ ⟨v, hv⟩
  obtain ⟨B, hB, huB, hBU⟩ := exists_box_subset hU hu
  obtain ⟨C, hC, hvC, hCV⟩ := exists_box_subset hV hv
  choose z hz using fun i ↦ h i (B i) (C i) (hB i) (hC i) ⟨u i, huB i⟩ ⟨v i, hvC i⟩
  exact ⟨z, mem_of_subset_of_mem (@closure_mono _ (boxProductTopology X) _ _ hBU)
      (mem_closure_box fun i ↦ (hz i).1),
    mem_of_subset_of_mem (@closure_mono _ (boxProductTopology X) _ _ hCV)
      (mem_closure_box fun i ↦ (hz i).2)⟩

/-- A box product of nonempty spaces in which the closures of any two nonempty open sets meet is
connected. -/
theorem connectedSpace_box [∀ i, Nonempty (X i)]
    (h : ∀ i, ∀ U V : Set (X i), IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty) :
    @ConnectedSpace (∀ i, X i) (boxProductTopology X) :=
  @ConnectedSpace.mk _ (boxProductTopology X)
    (@preconnectedSpace_of_closure_inter_closure _ (boxProductTopology X)
      (closure_inter_closure_nonempty_box h)) inferInstance

/-- The Kirch space has two distinct points. -/
instance : Nontrivial KirchSpace :=
  ⟨⟨ArithProgSpace.mk 1 one_pos, ArithProgSpace.mk 2 two_pos, fun h ↦ by
    simpa using congrArg ArithProgSpace.val h⟩⟩

/-- **TBE-OP-1056** holds: the box product of countably many copies of the Kirch space is a
connected infinite box product of nontrivial connected Hausdorff spaces. -/
theorem proved : ChatyrkoNyagahakwaConnectedHausdorffBoxProduct :=
  ⟨ℕ, inferInstance, fun _ ↦ KirchSpace, fun _ ↦ inferInstance,
    fun _ ↦ ⟨inferInstance, inferInstance, ⟨inferInstance⟩⟩,
    connectedSpace_box fun _ ↦ KirchSpace.closure_inter_closure_nonempty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1056
