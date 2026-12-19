/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.LocalColors
public import TopologyByExample.Forcing.Laver.LocalFibre
public import TopologyByExample.Forcing.Examples.LaverCountable

/-!
# Narrowing a predense antichain in a generic fibre

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverIterLocal

variable {M : CTM.{u}} {ξ : ZFSet.{u}} {hξ : ξ ∈ aleph2In M.carrier}
  {G : Set ZFSet.{u}} {p A : ZFSet.{u}}

/-- The union of a family of colours. -/
def colours {ι : Type} (D : ι → ZFSet.{u}) := ZFSet.sUnion (ZFSet.range D)

theorem mem_colours {ι : Type} {D : ι → ZFSet.{u}} {x : ZFSet.{u}} :
    x ∈ colours D ↔ ∃ i, x ∈ D i := by
  constructor
  · intro hx
    obtain ⟨B, hb, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hb
    exact ⟨i, hx⟩
  exact fun ⟨i, hi⟩ ↦ ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_range_self (f := D) i, hi⟩

theorem colours_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {ι : Type} [Finite ι] {D : ι → ZFSet.{u}} (hD : ∀ i, D i ∈ N) :
    colours D ∈ N := TransitiveModel.sUnion_mem (TransitiveModel.finite_range_mem hD)

private theorem poset_eq {N : Set ZFSet.{u}} [TransitiveModel N]
    {P Q : ForcingPoset N} (h : P.P = Q.P ∧ P.le = Q.le ∧ P.one = Q.one) : P = Q := by
  cases P
  cases Q
  obtain ⟨rfl, rfl, rfl⟩ := h
  rfl

/-- The statement that a fixed interval of the iteration is a Laver iterand,
as an equality of forcing posets. -/
theorem stage_eq (hG : IsGeneric (prev M hξ) G) :
    ((stage M hξ).eval hG) = laverPoset (M.extend _ hG).carrier :=
  poset_eq (laverIterStageQ_eval M hξ hG)

/-- Narrow the evaluated antichain by Axiom A and pure decision. Properness of the
initial segment gives a ground-model countable set covering the compatible indices. -/
theorem narrow_fibre (hG : IsGeneric (prev M hξ) G)
    (hp : p ∈ (succPoset M hξ).P) (hdp : ξ ∈ dom p) (hgp : restrict p ξ ∈ G)
    (hA : A ∈ M.carrier) (ha : (succPoset M hξ).IsAntichain A)
    (hd : ∀ a ∈ A, ξ ∈ dom a)
    (hpred : IsPredenseBelow (succPoset M hξ) A p)
    (n : ℕ) {ι : Type} [Finite ι] (D : ι → ZFSet.{u}) (hD : ∀ i, D i ∈ M.carrier)
    (hs : ∀ i, D i ⊆ A) (hcov : ∀ a ∈ A, ∃ i, a ∈ D i) :
    ∃ S, LaverLeAt (M.extend _ hG).carrier (zfNat n) S (val G (apply p ξ)) ∧
      ∃ C ∈ M.carrier, IsCountableIn M.carrier C ∧ C ⊆ A ∧
        ∃ f : Fin (laverWidth n) → ι, C ⊆ colours (D ∘ f) ∧
          ∀ a ∈ A, restrict a ξ ∈ G →
            ((stage M hξ).eval hG).Compat S (val G (apply a ξ)) → a ∈ C := by
  let N := (M.extend _ hG).carrier
  have : TransitiveModel N := (M.extend _ hG).model
  have hT := eval_last hG hp hdp hgp
  have hanti := fibre_antichain hG ha hd
  have hpr := fibre_predense hG hp hdp hgp hA ha.1 hd hpred
  rw [stage_eq hG] at hT hanti hpr
  have hE (i) := fibre_mem hG (hD i) (fun _ h ↦ ha.1 (hs i h)) (fun a h ↦ hd a (hs i h))
  have hmem (i) {v} : v ∈ fibre hG (D i) ↔
      ∃ a ∈ D i, restrict a ξ ∈ G ∧ v = val G (apply a ξ) :=
    mem_fibre hG (fun _ h ↦ ha.1 (hs i h)) (fun a h ↦ hd a (hs i h))
  have hsub (i) : fibre hG (D i) ⊆ fibre hG A := by
    intro v hv
    obtain ⟨a, had, h⟩ := (hmem i).mp hv
    exact (mem_fibre hG ha.1 hd).mpr ⟨a, hs i had, h⟩
  have hcover : ∀ v ∈ fibre hG A, ∃ i, v ∈ fibre hG (D i) := by
    intro v hv
    obtain ⟨a, haA, h⟩ := (mem_fibre hG ha.1 hd).mp hv
    obtain ⟨i, hi⟩ := hcov a haA
    exact ⟨i, (hmem i).mpr ⟨a, hi, h⟩⟩
  obtain ⟨S, hS, B, hB, hc, f, hf⟩ := laver_narrow_antichain
    (mem_laverP.mp hT) n (fibre_mem hG hA ha.1 hd) hanti hpr _ hE hsub hcover
  have hsubB : dom (graph G ξ A B) ⊆ A := by
    intro a ha
    obtain ⟨_, h⟩ := mem_dom.mp ha
    exact (mem_graph.mp h).1
  obtain ⟨U, hU, hu, hub⟩ := laverIter_countable_cover M hξ hG hA
    (dom_mem (graph_mem hG hA ha.1 hd hB)) hsubB (countable_dom hG hA ha hd hB hc)
  let C := U ∩ colours (D ∘ f)
  have hC : C ∈ M.carrier := TransitiveModel.inter_mem hU (colours_mem fun j ↦ hD (f j))
  refine ⟨S, hS, C, hC, isCountableIn_of_subset hC hU (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
    hu, ?_, f, fun _ h ↦ (ZFSet.mem_inter.mp h).2, ?_⟩
  · intro a h
    obtain ⟨j, hj⟩ := mem_colours.mp (ZFSet.mem_inter.mp h).2
    exact hs (f j) hj
  intro a haA hg hcomp
  rw [stage_eq hG] at hcomp
  obtain ⟨hb, j, hj⟩ := hf _ ((mem_fibre hG ha.1 hd).mpr ⟨a, haA, hg, rfl⟩) hcomp
  refine ZFSet.mem_inter.mpr ⟨hub (mem_dom.mpr ⟨_, mem_graph.mpr ⟨haA, hb, hg, rfl⟩⟩),
    mem_colours.mpr ⟨j, ?_⟩⟩
  obtain ⟨b, hbd, hg', he⟩ := (hmem _).mp hj
  have hbA := hs (f j) hbd
  have heq : a = b := by
    by_contra hne
    exact ha.2 a haA b hbA hne (lift_compat hG (ha.1 haA) (hd a haA) hg
      (ha.1 hbA) (hd b hbA) hg' (by
        rw [he]
        exact .of_le (.refl (eval_last hG (ha.1 hbA) (hd b hbA) hg'))))
  exact heq.symm ▸ hbd

end TopologyByExample.Forcing.LaverIterLocal
