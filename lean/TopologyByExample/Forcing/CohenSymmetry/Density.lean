/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.CohenSymmetry.Twins

/-!
# Repeating a finite pattern on fresh petals

Every finite assignment of the generic bits on the support of a row is
reproduced arbitrarily far out in a large family of twins. It suffices to
avoid the finitely many petals already touched by an extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {J D F S R i p q γ : ZFSet.{u}}

/-- The Cohen poset adding ω₂ reals over the indicated model. -/
abbrev Add (M : Set ZFSet.{u}) [TransitiveModel M] := cohenPoset M (aleph2In M) aleph2In_mem

private theorem finite_bound {s : Set ZFSet.{u}} (hf : s.Finite)
    (hs : ∀ x ∈ s, x ∈ aleph2In M) :
    ∃ β ∈ aleph2In M, ∀ x ∈ s, x ∈ β := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨b, hb, hfin, he⟩ := exists_isFiniteIn_of_finite hf (M := M)
    (fun x hx ↦ trans hk (hs _ hx))
  obtain ⟨β, hβ, h⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hb
    (fun x hx ↦ hs x ((he x).mp hx))
    (smallIn_of_isCountableIn hb (isCountableIn_of_isFiniteIn hb hfin))
  exact ⟨β, hβ, fun x hx ↦ h ((he x).mpr hx)⟩

namespace Twins

variable (h : Twins M D F J R S)
include h

/-- Pick an arbitrarily late row whose petal avoids a finite set of coordinates. -/
theorem fresh {U : Set ZFSet.{u}} (hu : U.Finite) (hγ : γ ∈ aleph2In M) :
    ∃ j ∈ J, γ ∈ j ∧ ∀ y ∈ U, y ∈ support (row F D j) → y ∈ R := by
  let T (y j : ZFSet.{u}) := j ∈ J ∧ y ∈ support (row F D j) ∧ y ∉ R
  let bad := {j | ∃ y ∈ U, T y j}
  have hfin : bad.Finite := by
    refine finite_of_relation hu T ?_ (fun _ h ↦ h)
    rintro y _ a b ⟨ha, hy, hn⟩ ⟨hb, hy', _⟩
    by_contra he
    exact hn (h.delta _ ha _ hb he ▸ ZFSet.mem_inter.mpr ⟨hy, hy'⟩)
  obtain ⟨β, hβ, hb⟩ := finite_bound (hfin.insert γ) (M := M) (by
    rintro j (rfl | ⟨y, _, hj, _⟩)
    · exact hγ
    exact h.large.sub hj)
  obtain ⟨j, hj, hbj⟩ := h.large.above hβ
  have htrans := (isOrdinal_aleph2In.mem (h.large.sub hj)).isTransitive _ hbj
  refine ⟨j, hj, htrans (hb _ (Set.mem_insert _ _)), fun y hy hs ↦ ?_⟩
  by_contra hn
  exact ZFSet.mem_irrefl j (htrans (hb _ (Or.inr ⟨y, hy, hj, hs, hn⟩)))

private theorem copy_late (hi : i ∈ J) (hγ : γ ∈ aleph2In M)
    (hqp : (Add M).Le q p) :
    ∃ r ∈ (Add M).P, (Add M).Le r q ∧ ∃ j ∈ J, γ ∈ j ∧ Copies (Link S i j) p r := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hq := hqp.mem_left
  have ht := finite_dom (finite_dom (finite_bits hk hq))
  obtain ⟨j, hj, hγj, havoid⟩ := h.fresh ht hγ
  have hr := h.transport i hi j hj
  have agree : Agree (Link S i j) p q := by
    intro x y hxy m u v hu hv
    have hy : y ∈ R := havoid y (mem_dom.mpr ⟨m, mem_dom.mpr ⟨v, hv⟩⟩)
      (h.supported i hi j hj x y hxy).2
    have he := hr.left hxy (h.fixed _ hi _ hj _ hy)
    subst x
    exact bit_unique hk hq (((cohenPoset_le_iff hk).mp hqp).2.2 hu) hv
  obtain ⟨r, hr, hl, hc⟩ := hr.copy hk hqp.mem_right hq agree
  exact ⟨r, hr, hl, j, hj, hγj, hc⟩

/-- Repetition of the finite generic pattern on an arbitrarily late row. -/
theorem repeat_bits {G : Set ZFSet.{u}} (hG : IsGeneric (Add M) G)
    (hi : i ∈ J) (hp : p ∈ G) (hγ : γ ∈ aleph2In M) :
    ∃ j ∈ J, γ ∈ j ∧ ∃ r ∈ G, Copies (Link S i j) p r := by
  let κ := aleph2In M
  have hk : κ ∈ M := aleph2In_mem
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have him := ht h.large.mem hi
  have hpm := ht (Add M).P_mem (hG.subset hp)
  let Q (r : ZFSet.{u}) := ∃ j ∈ J, γ ∈ j ∧ ∀ x ∈ κ, ∀ y ∈ κ, Link S i j x y →
    ∀ m ∈ ZFSet.omega, ∀ b ∈ zfNat 2, Bit p x m b → Bit r y m b
  have hd : Definable1 M Q :=
    DefinablePred.bex_const ht h.large.mem
      ((DefinablePred.const_mem (ht hk hγ) 0).and
        (DefinablePred.ball_const ht hk (DefinablePred.ball_const ht hk
          (((link_def h.numbers him).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).imp
            (DefinablePred.ball_const ht hw (DefinablePred.ball_const ht
              (ht hw (zfNat_mem_omega 2))
              (((bit_def 0 4 2 1).spec hpm).imp (bit_def 5 2 1 0))))))))
  obtain ⟨r, hr, ⟨j, hj, hγj, hcp⟩, _⟩ := hG.meets_definable_denseBelow hp hd (by
    intro q _ hqp
    obtain ⟨r, hr, hrq, j, hj, hγj, hc⟩ := h.copy_late hi hγ hqp
    exact ⟨r, hr, hrq, j, hj, hγj, fun x _ y _ hxy m _ b _ ↦ hc x y hxy m b⟩)
  refine ⟨j, hj, hγj, r, hr, fun x y hxy m b hb ↦ ?_⟩
  obtain ⟨hx, hy⟩ := (h.transport _ hi _ hj).valid hxy
  have hz := bit_bounds hk (hG.subset hp) hb
  exact hcp x hx y hy hxy m hz.1.2 b hz.2 hb

end Twins

end TopologyByExample.Forcing.CohenSymmetry
