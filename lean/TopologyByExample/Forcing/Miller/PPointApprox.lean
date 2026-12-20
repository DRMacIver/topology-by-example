/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PPointStep
public import TopologyByExample.Forcing.Miller.PPointLimit
public import TopologyByExample.Forcing.PPoint.Limit
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Approximating a colour below a Miller split

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPPoint

open PPointLimit

variable {R T n U D E B : ZFSet.{u}}

/-- At arbitrarily high successor indices, finite parts of B can be
covered in D. -/
def Approx (M : Set ZFSet.{u}) [TransitiveModel M] (D R B : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ⊆ k ∧
    ∃ V ∈ millerP M, Step R k V ∧ Covers D V B n

theorem definable_approx (hd : D ∈ M) : Definable2 M (Approx M D) :=
  DefinablePred.ball_const trans omega_mem (DefinablePred.bex_const trans omega_mem
    ((PureDelta0.subset 1 0).toDefinablePred.and (DefinablePred.bex_const trans millerP_mem
      ((definable_step.reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).and
        ((definable_covers hd).reindex (fun | 0 => 0 | 1 => 4 | _ => 2))))))

private def Both (D E n V : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, ZFSet.pair V i ∈ D ∨ ZFSet.pair V i ∈ E

private theorem both (h : Decisions (millerPoset M) D E) (hn : n ∈ ZFSet.omega)
    (ht : T ∈ millerP M) : ∃ V, (millerPoset M).Le V T ∧ Both D E n V := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction j with
  | zero => exact ⟨T, .refl ht, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  | succ j ih =>
    obtain ⟨V, hv, hb⟩ := ih
    obtain ⟨W, hw, hd⟩ := h.dense hv.mem_left (zfNat_mem_omega j)
    refine ⟨W, hw.trans hv, fun i hi ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact hd
    exact (hb _ hi).imp (h.yes.mono hw) (h.no.mono hw)

private def Pick (D E R n V : ZFSet.{u}) : Prop :=
  (∃ k ∈ ZFSet.omega, n ⊆ k ∧ Step R k V) ∧ Both D E n V

private theorem choice_sequence (h : Decisions (millerPoset M) D E) (hr : IsMillerTree M R) :
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega (millerP M) f ∧
      ∀ n ∈ ZFSet.omega, Pick D E R n (apply f n) := by
  have hd : Definable2 M (Pick D E R) :=
    (DefinablePred.bex_const trans omega_mem ((PureDelta0.subset 1 0).toDefinablePred.and
      ((definable_step (M := M)).reindex (fun | 0 => 0 | 1 => 1 | _ => 3) |>.spec hr.1))).and
      (Delta0Pred.ball trans 0 ((Delta0Pred.pair_mem_const trans nonempty h.yes.mem 2 0).or
        (Delta0Pred.pair_mem_const trans nonempty h.no.mem 2 0))).toDefinable
  apply exists_selector_of_definable omega_mem millerP_mem hd
  intro n hn
  obtain ⟨r, hr'⟩ := hr.exists_stem
  obtain ⟨k, hk, hnk, hm⟩ := hr'.2.2 n hn
  obtain ⟨V, hv, hh⟩ := both h hn (mem_millerP.mpr (hr.subtree hm))
  exact ⟨V, hv.mem_left, ⟨k, hk, (isOrdinal_omega.mem hk).isTransitive _ hnk,
    Step.of_cone hr hr' hm hv⟩, hh⟩

/-- At every condition at least one of the two colours admits a
ground-model ultrafilter member as an approximation. -/
theorem exists_approx (hu : IsPPointIn M U) (h : Decisions (millerPoset M) D E)
    (hr : IsMillerTree M R) : (∃ B ∈ U, Approx M D R B) ∨ (∃ B ∈ U, Approx M E R B) := by
  obtain ⟨f, hf, hF, hp⟩ := choice_sequence h hr
  let Q (i m) := ∃ V ∈ millerP M, ZFSet.pair m V ∈ f ∧ ZFSet.pair V i ∈ D
  have hd : Definable2 M Q := (Delta0Pred.bex_const trans millerP_mem
    ((Delta0Pred.pair_mem_const trans nonempty hf 2 0).and
      (Delta0Pred.pair_mem_const trans nonempty h.yes.mem 0 1))).toDefinable
  have hq (i m) (hm : m ∈ ZFSet.omega) : Q i m ↔ ZFSet.pair (apply f m) i ∈ D := by
    constructor
    · rintro ⟨V, -, hV, h'⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hF) hV]
    exact fun h' ↦ ⟨_, apply_mem_codomain hF hm,
      pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hm), h'⟩
  rcases hu.finite_segments hd with ⟨B, hb, h'⟩ | ⟨B, hb, h'⟩
  · refine .inl ⟨B, hb, fun n hn ↦ ?_⟩
    obtain ⟨m, hm, hnm, hc⟩ := h' n hn
    obtain ⟨k, hk, hmk, he⟩ := (hp m hm).1
    exact ⟨k, hk, fun _ hx ↦ hmk ((isOrdinal_omega.mem hm).isTransitive _ hnm hx),
      _, apply_mem_codomain hF hm, he, fun i hi hin ↦ (hq i m hm).mp (hc i hi hin)⟩
  refine .inr ⟨B, hb, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, hnm, hc⟩ := h' n hn
  obtain ⟨⟨k, hk, hmk, he⟩, hh⟩ := hp m hm
  have hs := (isOrdinal_omega.mem hm).isTransitive _ hnm
  exact ⟨k, hk, fun _ hx ↦ hmk (hs hx), _, apply_mem_codomain hF hm, he,
    fun i hi hin ↦ (hh _ (hs hin)).resolve_left fun h' ↦ hc i hi hin ((hq i m hm).mpr h')⟩

end MillerPPoint

end TopologyByExample.Forcing
