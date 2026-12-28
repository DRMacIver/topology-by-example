/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.SelfTree.Halves
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Closing a countable family under choices

For a countable index set, three definable families of relations have a nonempty
countable set closed under witnesses. We apply this twice, to the dense sets of
a countable tree and then to its branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


open TreePoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}
variable {R F G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

private theorem exists_table (hX : X ∈ M) (hP : P ∈ M) (hR : Definable3 M R) :
    ∃ T ∈ M, ∀ x ∈ X, ∀ p ∈ P, ∀ y ∈ X, ZFSet.pair (ZFSet.pair x p) y ∈ T ↔ R x p y := by
  let H (w y : ZFSet.{u}) := ∃ x ∈ X, ∃ p ∈ P, w = ZFSet.pair x p ∧ R x p y
  have hH : Definable2 M H := by zfdef [hR]
  refine ⟨_, pairSep_mem hH (prod_mem hX hP) hX, fun x hx p hp y hy ↦ ?_⟩
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨w, -, y', -, he, x', -, p', -, rfl, h⟩
    obtain ⟨hee, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hee
    exact h
  exact fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, hp⟩, y, hy, rfl, x, hx, p, hp, rfl, h⟩

/-- A family `A` closed under the choice of witnesses to `R`. -/
@[expose] def ClosedFor (X P A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :
    Prop := ∀ x ∈ A, ∀ p ∈ P, (∃ y ∈ X, R x p y) → ∃ y ∈ A, R x p y

/-- Each element of `X` belongs to a countable family closed under witnesses. -/
theorem exists_small (hX : X ∈ M) (hP : P ∈ M) (hc : IsCountableIn M P)
    (hR : Definable3 M R) (hF : Definable3 M F) (hG : Definable3 M G) (hx : x ∈ X) :
    ∃ A ∈ M, A ⊆ X ∧ IsCountableIn M A ∧ x ∈ A ∧ ClosedFor X P A R ∧
      ClosedFor X P A F ∧ ClosedFor X P A G := by
  obtain ⟨T, hT, hr⟩ := exists_table hX hP hR
  obtain ⟨U, hU, hf⟩ := exists_table hX hP hF
  obtain ⟨W, hW, hg⟩ := exists_table hX hP hG
  obtain ⟨θ, K, hK, hl⟩ := exists_model_list (V := M) [T, U, W, X, P, x] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [hT, hU, hW, hX, hP, trans hX hx])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨htK, huK, hwK, hXK, hPK, hxK⟩ := hl
  have hk : K ∩ X ∈ M := inter_mem hK.elem.1 hX
  have aux {D : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
      (hD : D ∈ K) (he : ∀ x ∈ X, ∀ p ∈ P, ∀ y ∈ X,
       ZFSet.pair (ZFSet.pair x p) y ∈ D ↔ L x p y) : ClosedFor X P (K ∩ X) L := by
    rintro q hq p hp ⟨y, hy, h⟩
    obtain ⟨hqK, hqX⟩ := ZFSet.mem_inter.mp hq
    have hpK := hK.countable_subset hPK hc hp
    obtain ⟨z, hz, hz'⟩ := hK.pick (hK.section_mem hXK hD (hK.pair hqK hpK))
      ⟨_, ZFSet.mem_sep.mpr ⟨hy, (he q hqX p hp y hy).mpr h⟩⟩
    obtain ⟨hzX, hzD⟩ := ZFSet.mem_sep.mp hz'
    exact ⟨z, ZFSet.mem_inter.mpr ⟨hz, hzX⟩, (he q hqX p hp z hzX).mp hzD⟩
  exact ⟨K ∩ X, hk, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    isCountableIn_of_subset hk hK.elem.1 (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hK.elem.2.1,
    ZFSet.mem_inter.mpr ⟨hxK, hx⟩, aux htK hr, aux huK hf, aux hwK hg⟩

end TopologyByExample.Forcing.SelfTree
