/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClopenBoxes.BoxSubstitutions

/-!
# Clopen unions over countable sets of centres

Saturation under finite changes lets us avoid boxes with only finitely
many missed coordinates by considering finitely many possible centres in
each factor. A diagonal argument handles the other boxes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClopenBoxes

variable {R : Type} (e : R ↪ ℕ)

/-- A class of points differing in only finitely many coordinates. -/
def tailClass (x : Space R) : Set (Space R) :=
  {y | ∀ᶠ k in atTop, y k = x k}

theorem tail_countable [Countable R] (x : Space R) : (tailClass x).Countable := by
  let T (m : ℕ) := {y : Space R | ∀ j ≥ m, y j = x j}
  have ht (m : ℕ) : (T m).Countable := by
    let f (y : T m) (j : Fin m) := y.val j.val
    have hf : Injective f := by
      intro y z h
      apply Subtype.ext
      funext j
      rcases lt_or_ge j m with hj | hj
      · exact congrFun h ⟨j, hj⟩
      · exact (y.property j hj).trans (z.property j hj).symm
    exact countable_coe_iff.mp (Function.Injective.countable hf)
  refine (countable_iUnion ht).mono ?_
  intro y hy
  obtain ⟨m, hm⟩ := eventually_atTop.mp hy
  exact mem_iUnion.mpr ⟨m, hm⟩

theorem saturated_classes {ι : Type} (x : ι → Space R) (I : Set ι) :
    Saturated (⋃ i ∈ I, tailClass (x i)) := by
  intro y hy z hz
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hy
  exact mem_biUnion hi (show z ∈ tailClass (x i) from
    (hz.and hi').mono fun _ h ↦ h.1.trans h.2)

variable [TopologicalSpace R] (b : Bases R) (r : Space R → ℕ → ℕ)

theorem union_clopen {S : Set (Space R)} (hc : S.Countable) (hs : Saturated S) :
    IsClopen (⋃ x ∈ S, piece e b r x) := by
  classical
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    isOpen_biUnion fun x _ ↦ (piece_clopen e b r x).isOpen⟩
  intro y hy
  let := hc.to_subtype
  let := Encodable.ofCountable S
  let k : S → ℕ := Encodable.encode
  let A (j : ℕ) := {a : R | e a ≤ bound e y (j+1)}
  let D (j : ℕ) := {x : S | k x ≤ j ∧ y j ∉ side e b r x.val j}
  have hA (j : ℕ) : (A j).Finite := (finite_Iic _).preimage e.injective.injOn
  have hD (j : ℕ) : (D j).Finite :=
    ((finite_Iic j).preimage (show Injective k from Encodable.encode_injective).injOn).subset
      fun _ h ↦ h.1
  choose U hu hm hd using fun j a ↦ b.avoid a (y j)
  let W (j : ℕ) :=
    (⋂ a ∈ A j, U j a) ∩ ⋂ x ∈ D j, (side e b r x.val j)ᶜ
  have ho (j : ℕ) : IsOpen (W j) :=
    ((hA j).isOpen_biInter fun _ _ ↦ hu _ _).inter
      ((hD j).isOpen_biInter fun _ _ ↦ (b.clopen _ _).isClosed.isOpen_compl)
  have hw : y ∈ box W := fun j ↦
    ⟨mem_iInter₂.mpr fun a _ ↦ hm j a, mem_iInter₂.mpr fun x hx ↦ hx.2⟩
  apply mem_of_superset ((open_box ho).mem_nhds hw)
  intro z hz h
  obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp h
  rcases missed e b r hs hx hy (k ⟨x, hx⟩) with ⟨j, hj, hmiss⟩ | ⟨j, hj, hmiss⟩
  · exact mem_iInter₂.mp (hz j).2 ⟨x, hx⟩ ⟨hj, hmiss⟩ (hzx j)
  · exact disjoint_left.mp (hd j (x j) _ hmiss) (mem_iInter₂.mp (hz j).1 _ hj) (hzx j)

end TopologyByExample.OpenProblems.Resolved.ClopenBoxes
