/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Elementary
public import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# A Laver master condition for a hitting set

Fuse the requirements for dense sets and for tables of unbounded names from
one countable elementary submodel. The hitting set is only required to belong
to the ambient model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ N T H : ZFSet.{u}}

private theorem collect {B Z : ZFSet.{u}} (hn : N ∈ M) (hc : IsCountableIn M N) (hb : B ∈ M)
    {P : ZFSet.{u} → Prop} (hp : Definable1 M P) (F : ZFSet.{u} → ZFSet.{u})
    (hF : ∀ D ∈ N, P D → F D ∈ B)
    (hd : Definable2 M (fun D E ↦ ∀ a ∈ Z, a ∈ E ↔ a ∈ F D))
    (hsub : ∀ E ∈ B, E ⊆ Z) :
    ∃ A ∈ M, IsCountableIn M A ∧ ∀ E, E ∈ A ↔ ∃ D ∈ N, P D ∧ E = F D := by
  let I := ZFSet.sep P N
  have hi : I ∈ M := sep_mem_of_definable hp hn
  obtain ⟨f, hf, hfunc, hfun⟩ := exists_selector_of_definable hi hb hd
    (fun D hD ↦ ⟨_, hF D (ZFSet.mem_sep.mp hD).1 (ZFSet.mem_sep.mp hD).2, fun _ _ ↦ Iff.rfl⟩)
  have hval (D) (hD : D ∈ I) : apply f D = F D := by
    ext a
    constructor
    · exact fun ha ↦ (hfun D hD a (hsub _ (apply_mem_codomain hfunc hD) ha)).mp ha
    exact fun ha ↦ (hfun D hD a (hsub _ (hF D (ZFSet.mem_sep.mp hD).1
      (ZFSet.mem_sep.mp hD).2) ha)).mpr ha
  refine ⟨ran f, ran_mem hf, countable_ran_of_isFunction hf (isFunction_of_isFunc hfunc)
    (by rw [dom_eq_of_isFunc hfunc]; exact isCountableIn_of_subset hi hn ZFSet.sep_subset hc),
    fun E ↦ ⟨?_, ?_⟩⟩
  · intro he
    obtain ⟨D, hd'⟩ := mem_ran.mp he
    have hD := (ZFSet.pair_mem_prod.mp (hfunc.1 hd')).1
    exact ⟨D, (ZFSet.mem_sep.mp hD).1, (ZFSet.mem_sep.mp hD).2,
      (apply_eq_of_mem (isFunction_of_isFunc hfunc) hd').symm.trans (hval D hD)⟩
  rintro ⟨D, hD, hd', rfl⟩
  have hdi : D ∈ I := ZFSet.mem_sep.mpr ⟨hD, hd'⟩
  rw [← hval D hdi]
  exact mem_ran.mpr ⟨D, pair_apply_mem (isFunction_of_isFunc hfunc)
    ((dom_eq_of_isFunc hfunc).symm ▸ hdi)⟩

theorem definable_unboundedTable (Q : ForcingPoset M) :
    Definable1 M (UnboundedTable Q) := by
  have ht := trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  exact (Delta0Pred.ball_const ht Q.P_mem (Delta0Pred.ball_const ht hw
    (Delta0Pred.bex_const ht hw ((Delta0Pred.mem nonempty 1 0).and
      (Delta0Pred.bex_const ht Q.P_mem ((Q.delta0_le 0 3).and
        (Delta0Pred.pair_mem ht nonempty 0 1 4))))))).toDefinable

private theorem collect_tables (Q : ForcingPoset M) (hn : N ∈ M) (hc : IsCountableIn M N)
    (hh : H ∈ M) :
    ∃ A ∈ M, IsCountableIn M A ∧
      ∀ E, E ∈ A ↔ ∃ D ∈ N, UnboundedTable Q D ∧ E = choices Q D H := by
  have ht := trans (M := M)
  refine collect hn hc (powersetIn_mem Q.P_mem) (definable_unboundedTable Q)
    (fun D ↦ choices Q D H)
    (fun D hd _ ↦ (mem_powersetIn Q.P_mem).mpr
      ⟨choices_mem Q (ht hn hd) hh, ZFSet.sep_subset⟩) ?_
    (fun _ he ↦ ((mem_powersetIn Q.P_mem).mp he).2)
  refine (Delta0Pred.ball_const ht Q.P_mem ((Delta0Pred.mem nonempty 0 2).iff
    (Delta0Pred.bex_const ht hh (Delta0Pred.pair_mem ht nonempty 1 0 2)))).toDefinable.of_iff
      fun _ _ ↦ forall_congr' fun _ ↦ imp_congr_right fun ha ↦ ?_
  exact iff_congr Iff.rfl ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨ha, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩

private theorem collect_dense (Q : ForcingPoset M) (hn : N ∈ M) (hc : IsCountableIn M N) :
    ∃ A ∈ M, IsCountableIn M A ∧
      ∀ E, E ∈ A ↔ ∃ D ∈ N, (D ⊆ Q.P ∧ Q.IsDense D) ∧ E = D ∩ N := by
  have ht := trans (M := M)
  have hd : Definable1 M (fun D ↦ D ⊆ Q.P ∧ Q.IsDense D) :=
    (Delta0Pred.ball ht 0 (Delta0Pred.mem_const Q.P_mem 0)).toDefinable.and
      (Delta0Pred.ball_const ht Q.P_mem (Delta0Pred.bex ht 1 (Q.delta0_le 0 1))).toDefinable
  refine collect hn hc (powersetIn_mem Q.P_mem) hd (fun D ↦ D ∩ N)
    (fun D hD h ↦ (mem_powersetIn Q.P_mem).mpr
      ⟨inter_mem (ht hn hD) hn, fun _ hx ↦ h.1 (ZFSet.mem_inter.mp hx).1⟩) ?_
    (fun _ he ↦ ((mem_powersetIn Q.P_mem).mp he).2)
  refine (Delta0Pred.ball_const ht Q.P_mem ((Delta0Pred.mem nonempty 0 2).iff
    ((Delta0Pred.mem nonempty 0 1).and (Delta0Pred.mem_const hn 0)))).toDefinable.of_iff
      fun _ _ ↦ forall_congr' fun _ ↦ imp_congr_right fun _ ↦ ?_
  exact iff_congr Iff.rfl ZFSet.mem_inter.symm

/-- A master condition meeting every unbounded table in the submodel at
some index belonging to the prescribed hitting set. -/
theorem Context.master (C : Context M θ N) (hh : H ∈ M) (hit : Hits N H)
    (ht : T ∈ N) (hT : IsLaverTree M T) :
    ∃ S, (laverPoset M).Le S T ∧ IsNGenericIn M (laverPoset M) N S ∧
      ∀ D ∈ N, UnboundedTable (laverPoset M) D →
        IsPredenseBelow (laverPoset M) (choices (laverPoset M) D H) S := by
  obtain ⟨A, ha, hca, hA⟩ := collect_dense (laverPoset M) C.elem.1 C.elem.2.1
  obtain ⟨B, hb, hcb, hB⟩ := collect_tables (laverPoset M) C.elem.1 C.elem.2.1 hh
  obtain ⟨S, hs, hp⟩ := fusion hT ht C.elem.1 C.cones (union_mem ha hb)
    (isCountableIn_union ha hb hca hcb) (fun E he W hw hW w hw' ↦ by
      rcases ZFSet.mem_union.mp he with he | he
      · obtain ⟨D, hd, ⟨_, hden⟩, rfl⟩ := (hA _).mp he
        exact C.dense hd hden hw hW hw'
      obtain ⟨D, hd, hunb, rfl⟩ := (hB _).mp he
      exact C.table hh hit hd hunb hw hW hw')
  exact ⟨S, hs, ⟨hs.mem_left, fun D hd hsub hden ↦ hp _
    (ZFSet.mem_union.mpr (.inl ((hA _).mpr ⟨D, hd, ⟨hsub, hden⟩, rfl⟩)))⟩,
    fun D hd hu ↦ hp _ (ZFSet.mem_union.mpr (.inr ((hB _).mpr ⟨D, hd, hu, rfl⟩)))⟩

end TopologyByExample.Forcing.LaverHitting
