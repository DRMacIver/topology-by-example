/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Definability.InductiveClosure
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A common path in two transitive models

For a move relation definable in both models, the dead positions agree by induction
on their derivations. A shared well-order then selects the same infinite path in
both models from any position where play can continue indefinitely.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I J L b : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem live (hi : I ∈ V) (hi' : I ∈ W)
    (hr : Definable2 V R) (hr' : Definable2 W R) {P : ZFSet.{u} → Prop}
    (hb : b ∈ I) (h : P b) (hp : ∀ x ∈ I, P x → ∃ y ∈ I, R x y ∧ P y) :
    ∃ J ∈ V, J ∈ W ∧ J ⊆ I ∧ b ∈ J ∧ ∀ x ∈ J, ∃ y ∈ J, R x y := by
  let Rule (C x : ZFSet.{u}) := ∀ y ∈ I, R x y → y ∈ C
  obtain ⟨B, H⟩ := inductiveClosure hi (R := Rule) (by unfold Rule; zfdef [hr])
  obtain ⟨B', H'⟩ := inductiveClosure hi' (R := Rule) (by unfold Rule; zfdef [hr'])
  have eq : B = B' := by
    apply subset_antisymm
    · exact H.ind (· ∈ B') fun _ _ _ ih x hx hh ↦
        H'.step B' H'.mem (fun _ h ↦ h) x hx fun y hy he ↦ ih y (hh y hy he)
    · exact H'.ind (· ∈ B) fun _ _ _ ih x hx hh ↦
        H.step B H.mem (fun _ h ↦ h) x hx fun y hy he ↦ ih y (hh y hy he)
  subst B'
  have hn : b ∉ B := by
    intro he
    refine H.ind (fun x ↦ ¬ P x) ?_ _ he h
    intro C _ _ ih x hx hh hhx
    obtain ⟨y, hy, hxy, hpy⟩ := hp x hx hhx
    exact ih y (hh y hy hxy) hpy
  refine ⟨ZFSet.sep (fun x ↦ x ∉ B) I, ?_, ?_, ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨hb, hn⟩, fun x hx ↦ ?_⟩
  · have := H.mem
    exact sep_mem_of_definable (by zfdef) hi
  · have := H'.mem
    exact sep_mem_of_definable (by zfdef) hi'
  obtain ⟨hx, hn⟩ := ZFSet.mem_sep.mp hx
  by_contra hbad
  refine hn (H.step _ H.mem (fun _ h ↦ h) _ hx fun y hy he ↦ ?_)
  by_contra h
  exact hbad ⟨_, ZFSet.mem_sep.mpr ⟨hy, h⟩, he⟩

private def Least (R : ZFSet.{u} → ZFSet.{u} → Prop) (J L x y : ZFSet.{u}) : Prop :=
  R x y ∧ ∀ z ∈ J, R x z → ZFSet.pair z y ∉ L

private theorem sequence (hj : J ∈ V) (hs : J ⊆ I) (hb : b ∈ J)
    (hl : L ∈ V) (ho : IsStrictWellOrder I L) (hr : Definable2 V R)
    (hm : ∀ x ∈ J, ∃ y ∈ J, R x y) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega J f ∧ apply f ∅ = b ∧
      ∀ k ∈ ZFSet.omega, Least R J L (apply f k) (apply f (insert k k)) := by
  refine exists_sequence_of_definable hj hb (R := fun _ ↦ Least R J L)
    (by unfold Least; zfdef [hr]) fun _ _ x hx ↦ ?_
  obtain ⟨y, hy, hr⟩ := hm x hx
  let A : Set {z : ZFSet.{u} // z ∈ I} := {z | z.val ∈ J ∧ R x z.val}
  obtain ⟨z, hz, h⟩ := ho.2.2.2.2.has_min A ⟨⟨y, hs hy⟩, hy, hr⟩
  exact ⟨z.val, hz.1, hz.2, fun w hw hr ↦ h ⟨w, hs hw⟩ ⟨hw, hr⟩⟩

/-- A common well-order selects a shared path. The class `P` witnessing that there is
a path externally need not be definable in either model. -/
theorem common_path (hi : I ∈ V) (hi' : I ∈ W) (hl : L ∈ V) (hl' : L ∈ W)
    (ho : IsStrictWellOrder I L) (hr : Definable2 V R) (hr' : Definable2 W R)
    {P : ZFSet.{u} → Prop} (hb : b ∈ I) (h : P b)
    (hp : ∀ x ∈ I, P x → ∃ y ∈ I, R x y ∧ P y) :
    ∃ f ∈ V, f ∈ W ∧ ZFSet.IsFunc ZFSet.omega I f ∧
      ∀ k ∈ ZFSet.omega, R (apply f k) (apply f (insert k k)) := by
  obtain ⟨J, hj, hj', hs, hb, hm⟩ := live hi hi' hr hr' hb h hp
  obtain ⟨f, hf, hff, h0, h1⟩ := sequence hj hs hb hl ho hr hm
  obtain ⟨g, hg, hgf, g0, g1⟩ := sequence hj' hs hb hl' ho hr' hm
  have eq : f = g := by
    refine isFunc_ext hff hgf (forall_mem_omega.mpr ?_)
    intro n
    induction n with
    | zero => exact h0.trans g0.symm
    | succ n ih =>
      have hy := h1 _ (zfNat_mem_omega n)
      have hz := g1 _ (zfNat_mem_omega n)
      rw [← ih] at hz
      have hfy := apply_mem_codomain hff (zfNat_mem_omega (n + 1))
      have hgz := apply_mem_codomain hgf (zfNat_mem_omega (n + 1))
      exact (ho.2.2.2.1 _ (hs hfy) _ (hs hgz)).resolve_left
        (hz.2 _ hfy hy.1) |>.resolve_right (hy.2 _ hgz hz.1)
  exact ⟨f, hf, eq.symm ▸ hg, isFunc_mono hff hs, fun k hk ↦ (h1 k hk).1⟩

end TopologyByExample.Forcing.FreeQSet
