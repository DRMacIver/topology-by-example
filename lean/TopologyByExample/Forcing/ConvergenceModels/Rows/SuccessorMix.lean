/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Rows.Iterand

/-!
# Mixing names for master conditions that preserve hitting

Express the master condition and its table requirements by a single
bounded formula over the prefix extension. Mix the witnesses on an
antichain below the prescribed prefix.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IndexedRows.Successor

open TransitiveModel
open LaverHitting (choices generic_meets)

/-- The requirements on the final coordinate. Comparison is required
whenever the given name evaluates to a condition. -/
def Good (J : ZFSet.{u}) {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (N S T H e : ZFSet.{u}) :=
  IsNGenericIn V Q N S ∧ (T ∈ Q.P → Q.Le S T) ∧
    ∀ D ∈ N, SetTable J Q e D → IsPredenseBelow Q (choices Q D H) S

private def Raw (A L N S T H O e J : ZFSet.{u}) : Prop :=
  (S ∈ A ∧ ∀ D ∈ N, (D ⊆ A ∧ ∀ u ∈ A, ∃ d ∈ D, ZFSet.pair d u ∈ L) →
    ∀ v ∈ A, ZFSet.pair v S ∈ L →
      ∃ a ∈ D, a ∈ N ∧ ∃ w ∈ A, ZFSet.pair w v ∈ L ∧ ZFSet.pair w a ∈ L) ∧
  (T ∈ A → ZFSet.pair S T ∈ L) ∧
  ∀ D ∈ N, (∀ R ∈ A, ∀ m ∈ J, ∃ i ∈ O, ZFSet.pair m i ∈ e ∧ ∃ a ∈ A,
    ZFSet.pair a R ∈ L ∧ ZFSet.pair a i ∈ D) →
    ∀ v ∈ A, ZFSet.pair v S ∈ L →
      ∃ a ∈ A, (∃ i ∈ H, ZFSet.pair a i ∈ D) ∧
        ∃ w ∈ A, ZFSet.pair w v ∈ L ∧ ZFSet.pair w a ∈ L

private theorem raw_iff {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (J N S T H e : ZFSet.{u}) :
    Raw Q.P Q.le N S T H ZFSet.omega e J ↔ Good J Q N S T H e := by
  constructor
  · rintro ⟨⟨hs, hg⟩, hst, hp⟩
    refine ⟨⟨hs, fun D hd hsub hden v hv ↦ ?_⟩, hst, fun D hd hu v hv ↦ ?_⟩
    · obtain ⟨a, ha, hn, hw⟩ := hg D hd ⟨hsub, hden⟩ v hv.mem_left hv
      exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, hn⟩, hw⟩
    obtain ⟨a, ha, hh, hw⟩ := hp D hd hu v hv.mem_left hv
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, hh⟩, hw⟩
  rintro ⟨⟨hs, hg⟩, hst, hp⟩
  refine ⟨⟨hs, fun D hd h v _ hv ↦ ?_⟩, hst, fun D hd hu v _ hv ↦ ?_⟩
  · obtain ⟨a, ha, hw⟩ := hg D hd h.1 h.2 v hv
    exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hw⟩
  obtain ⟨a, ha, hw⟩ := hp D hd hu v hv
  exact ⟨a, (ZFSet.mem_sep.mp ha).1, (ZFSet.mem_sep.mp ha).2, hw⟩

private theorem raw_formula : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Raw (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8)) := by
  open PureDelta0 in
    exact pureDelta0_isNGeneric.and (((mem 4 0).imp (pair_mem 3 4 1)).and
      (ball 2 ((ball 1 (ball 10 (bex 9 ((pair_mem 1 0 11).and
        (bex 4 ((pair_mem 0 3 6).and (pair_mem 0 1 4))))))).imp
        (ball 1 ((pair_mem 0 5 3).imp
          (bex 2 ((bex 8 (pair_mem 1 0 3)).and
            (bex 3 ((pair_mem 0 2 5).and (pair_mem 0 1 5))))))))))

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)
  {J q N T H ε : ZFSet.{u}}

private def args (J N S T H ε : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => Q.qP
  | 1 => Q.qLe
  | 2 => genericSubmodelName P N
  | 3 => S
  | 4 => T
  | 5 => H
  | 6 => check P.one ZFSet.omega
  | 7 => ε
  | _ => check P.one J

private theorem args_def (φ : ZFFormula) (hj : J ∈ M.carrier) (hn : N ∈ M.carrier)
    (ht : T ∈ M.carrier)
    (hh : H ∈ M.carrier) (he : ε ∈ M.carrier) :
    Definable2 M.carrier (fun r S ↦ Forces P φ r (args M P Q J N S T H ε)) := by
  let f : ℕ → ℕ := fun
    | 0 => 8 | 1 => 0 | 2 => 1 | 3 => 2 | 4 => 9 | 5 => 3 | 6 => 4 | 7 => 5 | 8 => 6 | _ => 7
  have h := (((((((((definable_forces P φ).reindex f).spec Q.Q_P_mem).spec Q.Q_le_mem).spec
    (genericSubmodelName_mem P hn)).spec ht).spec hh).spec
      (check_mem P.one_mem omega_mem)).spec he).spec (check_mem P.one_mem hj)
  refine h.of_iff fun ρ _ ↦ ?_
  apply iff_of_eq
  congr 1
  funext i
  rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl

private theorem args_mem (hj : J ∈ M.carrier) (hn : N ∈ M.carrier) (ht : T ∈ M.carrier)
    (hh : H ∈ M.carrier)
    (he : ε ∈ M.carrier) {S : ZFSet.{u}} (hs : S ∈ Q.B) (i : ℕ) :
    args M P Q J N S T H ε i ∈ M.carrier := by
  rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _
  · exact Q.Q_P_mem
  · exact Q.Q_le_mem
  · exact genericSubmodelName_mem P hn
  · exact trans Q.B_mem hs
  · exact ht
  · exact hh
  · exact check_mem P.one_mem omega_mem
  · exact he
  exact check_mem P.one_mem hj

private theorem args_name (N : ZFSet.{u}) (ht : IsName P.P T) (hh : IsName P.P H)
    (he : IsName P.P ε) {S : ZFSet.{u}} (hs : S ∈ Q.B) (i : ℕ) :
    IsName P.P (args M P Q J N S T H ε i) := by
  rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _
  · exact Q.Q_P_name
  · exact Q.Q_le_name
  · exact isName_genericSubmodelName P N
  · exact Q.B_names _ hs
  · exact ht
  · exact hh
  · exact isName_check P.one_mem_P _
  · exact he
  exact isName_check P.one_mem_P _

/-- A coordinate satisfying the master requirements in each extension can be
chosen by a single name in the prescribed set of names for the iterand. -/
theorem mix (hj : J ∈ M.carrier) (hn : N ∈ M.carrier) (ht : T ∈ M.carrier) (htn : IsName P.P T)
    (hh : H ∈ M.carrier) (hhn : IsName P.P H)
    (hem : ε ∈ M.carrier) (hen : IsName P.P ε) (hq : q ∈ P.P)
    (h : ∀ G (hg : IsGeneric P G), q ∈ G → ∃ y,
      Good J (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G H) (val G ε)) :
    ∃ S ∈ Q.B, ForcesMem P q S Q.qP ∧ ∀ G (hg : IsGeneric P G), q ∈ G →
      Good J (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H) (val G ε) := by
  obtain ⟨φ, -, hφ⟩ := raw_formula.{u}
  let Φ r S := Forces P φ r (args M P Q J N S T H ε)
  have hm {S} (hs : S ∈ Q.B) := args_mem M P Q hj hn ht hh hem hs
  have he {S} (hs : S ∈ Q.B) := args_name M P Q (J := J) N htn hhn hen hs
  have hi {S G} (hs : S ∈ Q.B) (hg : IsGeneric P G) :
      Good J (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H) (val G ε) ↔
      ∃ r ∈ G, Φ r S := by
    rw [← truth_lemma hg φ (hm hs) (he hs),
      hφ (genericExtension M.carrier P.P G) (M.extend P hg).model.trans
        (val G ∘ args M P Q J N S T H ε)
        (fun i ↦ ⟨_, hm hs i, he hs i, rfl⟩), ← raw_iff]
    simp only [Function.comp_apply, args, val_check hg.one_mem, genericSubmodel, Q.eval_P,
      Q.eval_le]
  have hd (r) (hr : r ∈ P.P) (hrq : P.Le r q) :
      ∃ v ∈ P.P, P.Le v r ∧ ∃ S ∈ Q.B, Φ v S := by
    obtain ⟨G, hg, hrg⟩ := exists_generic M P hr
    obtain ⟨y, hy⟩ := h G hg (hg.upward hrg hq hrq)
    have hym : y ∈ (M.extend P hg).carrier := trans (Q.eval hg).P_mem hy.1.1
    obtain ⟨σ, hσ, hσn, hv⟩ := hym
    obtain ⟨a, ha, haf⟩ := (truth_mem hg hσ Q.Q_P_mem hσn Q.Q_P_name).mp
      (by rw [hv, ← Q.eval_P hg]; exact hy.1.1)
    obtain ⟨S, hs, hse⟩ := Q.B_full a (hg.subset ha) σ hσ hσn haf
    have heq : val G S = y := ((truth_eq hg (trans Q.B_mem hs) hσ (Q.B_names _ hs) hσn).mpr
      ⟨a, ha, hse⟩).trans hv
    obtain ⟨b, hb, hf⟩ := (hi hs hg).mp (heq.symm ▸ hy)
    obtain ⟨v, hv, hvr, hvb⟩ := hg.directed hrg hb
    exact ⟨v, hg.subset hv, hvr, S, hs, Forces.mono hf hvb⟩
  obtain ⟨A, μ, ha, haa, hspec, hpred, hμ, hμn⟩ :=
    mixName_exists M P hq Q.B_mem Q.B_names (args_def M P Q φ hj hn ht hh hem) hd
  have hall {G} (hg : IsGeneric P G) (hqg : q ∈ G) :
      Good J (Q.eval hg) (genericSubmodel P N G) (val G μ) (val G T) (val G H) (val G ε) := by
    obtain ⟨a, hag, ham⟩ := generic_meets hg hqg ha haa.1 hpred
    obtain ⟨-, S, hs, hf, heq⟩ := hspec a ham
    rw [(truth_eq hg hμ (trans Q.B_mem hs) hμn (Q.B_names _ hs)).mpr ⟨a, hag, heq⟩]
    exact (hi hs hg).mpr ⟨a, hag, hf⟩
  have hmem : ForcesMem P q μ Q.qP :=
    (forcesMem_iff_forall_generic M P hq hμ Q.Q_P_mem hμn Q.Q_P_name).mpr fun G hg hqg ↦ by
      rw [← Q.eval_P hg]
      exact (hall hg hqg).1.1
  obtain ⟨S, hs, heq⟩ := Q.B_full q hq μ hμ hμn hmem
  have hfinal (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      Good J (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H) (val G ε) := by
    rw [(truth_eq hg (trans Q.B_mem hs) hμ (Q.B_names _ hs) hμn).mpr ⟨q, hqg, heq⟩]
    exact hall hg hqg
  refine ⟨S, hs, ?_, hfinal⟩
  refine (forcesMem_iff_forall_generic M P hq (trans Q.B_mem hs) Q.Q_P_mem
    (Q.B_names _ hs) Q.Q_P_name).mpr fun G hg hqg ↦ ?_
  rw [← Q.eval_P hg]
  exact (hfinal G hg hqg).1.1

end TopologyByExample.Forcing.IndexedRows.Successor
