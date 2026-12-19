/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.PrefixBasic

/-!
# Internal sets of successful extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreeIterPrefix

variable [TreeIteration.{u}]

open TreeIterLocal

omit [TreeIteration.{u}] in
/-- Parameter-free bounded formula for the graph of concatenation, in any assignment. -/
theorem concat_formula (i j k l : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ l = csIterConcat (ρ i) (ρ j) (ρ k)) := by
  have h := (PureDelta0.subset i l).and
    ((PureDelta0.ball k ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 (j + 3)).not).imp
      (PureDelta0.mem 0 (l + 1)))).and (PureDelta0.ball l ((PureDelta0.mem 0 (i + 1)).or
        ((PureDelta0.mem 0 (k + 1)).and (PureDelta0.bex_pair 0
          (PureDelta0.mem 1 (j + 3)).not)))))
  refine h.of_iff fun ρ => ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hs, ht, hall⟩
    ext z
    rw [csIterConcat, ZFSet.mem_union, ZFSet.mem_sep]
    exact ⟨hall z, fun hz => hz.elim (fun h => hs h) (fun h => ht _ h.1 h.2)⟩
  · intro he
    refine ⟨fun z hz => ?_, fun z hz h => ?_, fun z hz => ?_⟩
    · rw [he]
      exact ZFSet.mem_union.mpr (.inl hz)
    · rw [he]
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hz, h⟩))
    · rw [he, csIterConcat, ZFSet.mem_union, ZFSet.mem_sep] at hz
      exact hz

variable {M : CTM.{u}} {β δ η ξ p q r s t A f D : ZFSet.{u}}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hη : η ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {n : ℕ} {E L : Finset ZFSet.{u}}

/-- Success at a fixed prefix is definable in the ground model. -/
theorem definable_success (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hD : D ∈ M.carrier) : Definable1 M.carrier (Success hδ D) := by
  let S := TreeIteration.spec M
  let P := csIterPoset M S hδ
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hδM := csIter_mem_M S hδ
  have h := (DefinablePred.ball_const ht P.P_mem
    (DefinablePred.ex ((Delta0Pred.isRestrict ht hn 3 2 0).toDefinable.and
      ((P.delta0_le 1 0).toDefinable.imp (DefinablePred.bex_const ht P.P_mem
        ((P.delta0_le 0 2).toDefinable.and (DefinablePred.bex_const ht hD
          (concat_formula 1 4 5 0).toPureFormula.toDefinablePred))))))).spec hδM
  refine h.of_iff fun ρ hρ => ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · intro hall r hr
    obtain ⟨_, _, rfl, hle⟩ := hall r hr.mem_left
    obtain ⟨s, _, hs, _, hD', rfl⟩ := hle hr
    exact ⟨s, hs, hD'⟩
  · intro hall r _
    refine ⟨_, restrict_mem (hρ 0) hδM, rfl, fun hr => ?_⟩
    obtain ⟨s, hs, h⟩ := hall r hr
    exact ⟨s, hs.mem_left, hs, _, h, rfl⟩

/-- The semantic requirement on a single coordinate is definable among extensions
of a condition active there. -/
private theorem definable_level (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (n : ℕ) (hξ : ξ ∈ aleph2In M.carrier) (hξp : ξ ∈ dom p) :
    ∃ J, Definable1 M.carrier J ∧ ∀ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q p →
      (J q ↔ TreeIterKeep M hξ (zfNat n) q p) := by
  let S := TreeIteration.spec M
  let P := prev M hξ
  let Q := stage M hξ
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hξM := ht S.κ_mem hξ
  have hpS := (mem_csIterP S hβ).mp hp
  have hξβ := hpS.2.2.1 hξp
  have hτ : apply p ξ ∈ Q.B := (hpS.2.2.2.2 ξ hξβ hξp).1
  obtain ⟨Φ, hΦ, he⟩ := (keep_formula (hξ := hξ) (zfNat n)
    (ht TransitiveModel.omega_mem (zfNat_mem_omega n)) hτ).1
  let J (q) := ∃ r ∈ P.P, ∃ σ ∈ Q.B, r = restrict q ξ ∧ ZFSet.pair ξ σ ∈ q ∧ Φ r σ
  refine ⟨J, ?_, fun q hq => ?_⟩
  · have h := (DefinablePred.bex_const ht P.P_mem (DefinablePred.bex_const ht Q.B_mem
      ((Delta0Pred.isRestrict ht hn 3 2 1).toDefinable.and
        ((Delta0Pred.pair_mem ht hn 2 0 3).toDefinable.and
          (hΦ.reindex (fun | 0 => 1 | _ => 0)))))).spec hξM
    exact h.of_iff fun _ _ => Iff.rfl
  · have hξq := ((csIterPoset_le_iff S hβ).mp hq).2.2.1 hξp
    have hqS := (mem_csIterP S hβ).mp hq.mem_left
    constructor
    · rintro ⟨_, hr, σ, hσ, rfl, hpr, h⟩
      obtain rfl := apply_eq_of_mem hqS.2.1 hpr
      exact (he _ hr _ hσ).mp h
    · intro h
      have hr := (csIter_le_restrict S (ZFSet.mem_insert_of_mem _ hξ) hβ hq).mem_left
      have hσ := (hqS.2.2.2.2 ξ hξβ hξq).1
      exact ⟨_, hr, _, hσ, rfl, pair_apply_mem hqS.2.1 hξq, (he _ hr _ hσ).mpr h⟩

private theorem definable_protect (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (n : ℕ) (hE : ∀ ξ ∈ E, ξ ∈ dom p) :
    ∃ J, Definable1 M.carrier J ∧ ∀ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q p →
      (J q ↔ Protect M n E q p) := by
  classical
  induction E using Finset.induction_on with
  | empty =>
    exact ⟨fun _ => True, DefinablePred.top TransitiveModel.nonempty, fun q _ =>
      ⟨fun _ ξ _ h => (Finset.notMem_empty ξ h).elim, fun _ => trivial⟩⟩
  | @insert ξ E _ ih =>
    have hx := hE ξ (Finset.mem_insert_self ξ E)
    have hξ := csIter_subset_kappa (TreeIteration.spec M) hβ
      (((mem_csIterP (TreeIteration.spec M) hβ).mp hp).2.2.1 hx)
    obtain ⟨J, hJ, he⟩ := ih (fun x h => hE x (Finset.mem_insert_of_mem h))
    obtain ⟨I, hI, hi⟩ := definable_level hp n hξ hx
    refine ⟨fun q => I q ∧ J q, hI.and hJ, fun q hq => ?_⟩
    dsimp only
    rw [hi q hq, he q hq]
    constructor
    · rintro ⟨h₁, h₂⟩ x hκ h
      rcases Finset.mem_insert.mp h with rfl | h
      · exact h₁
      exact h₂ _ hκ h
    · intro h
      exact ⟨h ξ hξ (Finset.mem_insert_self _ _), fun x hκ hx' =>
        h x hκ (Finset.mem_insert_of_mem hx')⟩

/-- The set of successful extensions preserving a given finite list of levels. -/
def successful (M : CTM.{u}) {δ β : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (n : ℕ) (E : Finset ZFSet.{u}) (p D : ZFSet.{u}) :=
  let P := csIterPoset M (TreeIteration.spec M) hβ
  ZFSet.sep (fun q => P.Le q p ∧ Success hδ D q ∧ Protect M n E q p) P.P

/-- The set of successful extensions belongs to the model. -/
theorem Goal.successful_mem (H : Goal M hδ hβ n L p D) (hE : ∀ ξ ∈ E, ξ ∈ dom p) :
    successful M hδ hβ n E p D ∈ M.carrier := by
  let P := csIterPoset M (TreeIteration.spec M) hβ
  obtain ⟨J, hJ, he⟩ := definable_protect H.mem n hE
  have hP : Definable1 M.carrier (fun q => P.Le q p) :=
    ((P.delta0_le 1 0).spec (M.model.trans P.P_mem H.mem)).toDefinable
  have h := hP.and ((definable_success hδ H.internal).and hJ)
  exact TransitiveModel.sep_mem_of_definable
    (P := fun q => P.Le q p ∧ Success hδ D q ∧ Protect M n E q p) (h.of_iff fun ρ _ =>
    and_congr_right fun hq => and_congr_right fun _ => he (ρ 0) hq) P.P_mem

end TopologyByExample.Forcing.TreeIterPrefix
