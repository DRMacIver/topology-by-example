/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Prune
public import TopologyByExample.Forcing.Tracked.BoundaryStep
public import TopologyByExample.Forcing.ProperModels.HechlerPoset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Preservation by the stem orders

At each stem below a given condition, the accessible clopens include
every basic clopen meeting a sufficiently high fibre. A common bound for
all the stems gives the desired density. This applies to Hechler forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel SubOstaszewski Hechler ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}} {Q : ForcingPoset V}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  {F e D p q : ZFSet.{u}}

theorem settles_of_stems (hC : IsStemCopy V L F Q.le Q.P e)
    (hr : A.Ready V) (h : A.Holds V) (hp : p ∈ A.T.R) (hD : IsFamily Q A.T.B D)
    (hq : q ∈ Q.P) (ho : A.Offers Q p D q) : A.Settles Q p D q := by
  have hX := hr.mem.x_mem
  have hB := hr.mem.b_mem
  have ht := hr.mem.tails_mem
  have hpV := trans hr.mem.r_mem hp
  have hP := Q.P_mem
  have hF := hC.F_mem
  have he := hC.e_mem
  have hFS : natSeqs.{u} ∈ V := natSeqs_mem
  have hqV := trans hP hq
  let R t a := ∀ r ∈ Q.P, Q.Le r q → ∀ φ ∈ F, ZFSet.pair r (ZFSet.pair t φ) ∈ e →
    ∀ x ∈ A.T.X, A.T.At p a x → ∀ b ∈ A.T.B, x ∈ b → Possible Q F e D q t b
  obtain ⟨a, ha, hbound⟩ := exists_countable_bound hFS isCountableIn_finSeqs_omega
    (R := R) (by unfold R Space.At; zfdef [definable_le Q, def_possible hC hD.mem hqV])
    fun t ht ↦ by
      by_cases hact : ∃ r ∈ Q.P, Q.Le r q ∧ ∃ φ ∈ F, ZFSet.pair r (ZFSet.pair t φ) ∈ e
      · obtain ⟨r, hrP, hrq, φ, hφ, he⟩ := hact
        have hh := reaches_kernel hC hr.mem (hr.cluster h) hD hq ho hr.exceptions ht hφ hrP hrq he
        obtain ⟨a, ha, hs⟩ := h _ (kernel_mem hC hr.mem hD.mem hqV (trans hFS ht))
          (hit_kernel hC hB ht ho) p hp hh
        exact ⟨a, ha, fun _ _ _ _ _ _ x hx hax b hb hxb ↦
          (mem_kernel.mp (hs x hx hax b hb hxb)).2⟩
      exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun r hr hrq φ hφ he ↦
        (hact ⟨r, hr, hrq, φ, hφ, he⟩).elim⟩
  refine ⟨a, ha, fun x hx hax b hb hxb r hrP hrq ↦ ?_⟩
  obtain ⟨t, ht, φ, hφ, he⟩ := hC.total r hrP
  obtain ⟨c, hca, h⟩ := hbound t ht
  obtain ⟨s, hs, hsr, -, hsb⟩ :=
    h r hrP hrq φ hφ he x hx (hr.at_mono hca hax) b hb hxb φ hφ r hrP he
  exact ⟨s, hs, hsr, b, hb, fun _ h ↦ h, hsb⟩

/-- A proper order with the stem pruning property preserves the condition on closed sets. -/
theorem step_of_stems {N : CTM.{u}} {P : ForcingPoset N.carrier}
    (hC : IsStemCopy N.carrier L F P.le P.P e) (hp : IsProperIn N.carrier P) :
    A.Step N P := by
  intro hr h G hG
  refine holds_extend hr.mem hr.exceptions hG (proper_preserves_aleph1 N P hp hG)
    fun _ hpt _ hD q hq ho ↦ ?_
  exact ⟨q, .refl hq, settles_of_stems hC hr h hpt hD hq ho⟩

/-- The Hechler iterands preserve the condition on the clopens of the ground space. -/
theorem supplies_hechler_step (A : Boundary.{u}) (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (hechlerSpec M hκ ho) A.Step :=
  (hechlerBounded M _ _).supplies hκ ho fun N hN ↦ by
    obtain ⟨e, he, h⟩ := exists_isCopy_hechler (pairCode_mem M) (isInjection_pairCode M) hN
    exact step_of_stems (h.isStemCopy he) (isProperIn_of_hasCCC _ (hasCCC_hechler _ _ hN))

end TopologyByExample.Forcing.Tracked.Boundary
