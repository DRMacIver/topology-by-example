/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.LevelLimit
public import TopologyByExample.Forcing.SouslinFree.Countable.Successor
import all TopologyByExample.Forcing.LaverHitting.Successor
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Successor stages for a sequence of relations

If the iterand at a successor stage keeps the interpretation of a fixed name a hitting set for all
relations of a sequence together, then the extension property of master conditions for this name
passes to the next stage.

The argument follows the files on successor stages in `SouslinFree/Countable` and
`ProperPreservation`, which adapt the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelHitting

open PPointLimit PPointLimit.Setup TransitiveModel RowHitting
open LaverHitting (choices)

/-- Generic conditions for countable elementary submodels which contain the parameter `c` can be
found which keep the set `H` a hitting set for all relations of the sequence `L` together. -/
@[expose] def RowsPreservingAt (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (L c H : ZFSet.{u}) : Prop :=
  ∀ {θ N T : ZFSet.{u}}, θ ∈ V → IsRegularCardinalIn V θ → aleph1In V ∈ θ →
    powersetIn V Q.P ∈ heredCardLtIn V θ →
    IsCountableElemSubmodel V N (heredCardLtIn V θ) → Q.P ∈ N → Q.le ∈ N → L ∈ N → c ∈ N →
    (∀ b ∈ ZFSet.omega, ∀ W ∈ N, MeetsSet (level L b) W → ∃ i ∈ W, i ∈ H) →
    T ∈ N → T ∈ Q.P →
    ∃ S, Q.Le S T ∧ IsNGenericIn V Q N S ∧ ∀ b ∈ ZFSet.omega,
      ∀ D ∈ N, SetTable Q (level L b) D → IsPredenseBelow Q (choices Q D H) S

section Mix

open LaverHitting (generic_meets)

/-- The requirements on the final coordinate, for all relations of the sequence. -/
@[expose] def GoodAll {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (N S T H L : ZFSet.{u}) : Prop :=
  IsNGenericIn V Q N S ∧ (T ∈ Q.P → Q.Le S T) ∧ ∀ b ∈ ZFSet.omega,
    ∀ D ∈ N, SetTable Q (level L b) D → IsPredenseBelow Q (choices Q D H) S

private def Raw (A L N S T H O e : ZFSet.{u}) : Prop :=
  (S ∈ A ∧ ∀ D ∈ N, (D ⊆ A ∧ ∀ u ∈ A, ∃ d ∈ D, ZFSet.pair d u ∈ L) →
    ∀ v ∈ A, ZFSet.pair v S ∈ L →
      ∃ a ∈ D, a ∈ N ∧ ∃ w ∈ A, ZFSet.pair w v ∈ L ∧ ZFSet.pair w a ∈ L) ∧
  (T ∈ A → ZFSet.pair S T ∈ L) ∧
  ∀ b ∈ O, ∀ D ∈ N, (∀ R ∈ A, ∀ m ∈ O, ∃ i ∈ O, ZFSet.pair b (ZFSet.pair m i) ∈ e ∧ ∃ a ∈ A,
    ZFSet.pair a R ∈ L ∧ ZFSet.pair a i ∈ D) →
    ∀ v ∈ A, ZFSet.pair v S ∈ L →
      ∃ a ∈ A, (∃ i ∈ H, ZFSet.pair a i ∈ D) ∧
        ∃ w ∈ A, ZFSet.pair w v ∈ L ∧ ZFSet.pair w a ∈ L

private theorem setTable_iff {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {L b D : ZFSet.{u}} :
    SetTable Q (level L b) D ↔ ∀ R ∈ Q.P, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
      ZFSet.pair b (ZFSet.pair m i) ∈ L ∧ ∃ a ∈ Q.P, ZFSet.pair a R ∈ Q.le ∧
        ZFSet.pair a i ∈ D :=
  forall₂_congr fun _ _ ↦ forall₂_congr fun _ hm ↦ exists_congr fun _ ↦
    and_congr_right fun hi ↦ and_congr (pair_level.trans (and_iff_right ⟨hm, hi⟩)) Iff.rfl

private theorem raw_iff {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (N S T H e : ZFSet.{u}) :
    Raw Q.P Q.le N S T H ZFSet.omega e ↔ GoodAll Q N S T H e := by
  constructor
  · rintro ⟨⟨hs, hg⟩, hst, hp⟩
    refine ⟨⟨hs, fun D hd hsub hden v hv ↦ ?_⟩, hst, fun b hb D hd hu v hv ↦ ?_⟩
    · obtain ⟨a, ha, hn, hw⟩ := hg D hd ⟨hsub, hden⟩ v hv.mem_left hv
      exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, hn⟩, hw⟩
    obtain ⟨a, ha, hh, hw⟩ := hp b hb D hd (setTable_iff.mp hu) v hv.mem_left hv
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, hh⟩, hw⟩
  rintro ⟨⟨hs, hg⟩, hst, hp⟩
  refine ⟨⟨hs, fun D hd h v _ hv ↦ ?_⟩, hst, fun b hb D hd hu v _ hv ↦ ?_⟩
  · obtain ⟨a, ha, hw⟩ := hg D hd h.1 h.2 v hv
    exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hw⟩
  obtain ⟨a, ha, hw⟩ := hp b hb D hd (setTable_iff.mpr hu) v hv
  exact ⟨a, (ZFSet.mem_sep.mp ha).1, (ZFSet.mem_sep.mp ha).2, hw⟩

private theorem raw_formula : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Raw (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7)) := by
  open PureDelta0 in
    exact pureDelta0_isNGeneric.and (((mem 4 0).imp (pair_mem 3 4 1)).and
      (ball 6 (ball 3 ((ball 2 (ball 9 (bex 10 ((IndexedRows.pureDelta0_triple 4 1 0 12).and
        (bex 5 ((pair_mem 0 3 7).and (pair_mem 0 1 4))))))).imp
        (ball 2 ((pair_mem 0 6 4).imp
          (bex 3 ((bex 9 (pair_mem 1 0 3)).and
            (bex 4 ((pair_mem 0 2 6).and (pair_mem 0 1 6)))))))))))

noncomputable section

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)
  {q N T H ε : ZFSet.{u}}

private def args (N S T H ε : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => Q.qP
  | 1 => Q.qLe
  | 2 => genericSubmodelName P N
  | 3 => S
  | 4 => T
  | 5 => H
  | 6 => check P.one ZFSet.omega
  | _ => ε

private theorem args_def (φ : ZFFormula) (hn : N ∈ M.carrier) (ht : T ∈ M.carrier)
    (hh : H ∈ M.carrier) (he : ε ∈ M.carrier) :
    Definable2 M.carrier (fun r S ↦ Forces P φ r (args M P Q N S T H ε)) := by
  let f : ℕ → ℕ := fun
    | 0 => 7 | 1 => 0 | 2 => 1 | 3 => 2 | 4 => 8 | 5 => 3 | 6 => 4 | 7 => 5 | _ => 6
  have h := ((((((((definable_forces P φ).reindex f).spec Q.Q_P_mem).spec Q.Q_le_mem).spec
    (genericSubmodelName_mem P hn)).spec ht).spec hh).spec (check_mem P.one_mem omega_mem)).spec he
  refine h.of_iff fun ρ _ ↦ ?_
  apply iff_of_eq
  congr 1
  funext i
  rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> rfl

private theorem args_mem (hn : N ∈ M.carrier) (ht : T ∈ M.carrier) (hh : H ∈ M.carrier)
    (he : ε ∈ M.carrier) {S : ZFSet.{u}} (hs : S ∈ Q.B) (i : ℕ) :
    args M P Q N S T H ε i ∈ M.carrier := by
  rcases i with _ | _ | _ | _ | _ | _ | _ | _
  · exact Q.Q_P_mem
  · exact Q.Q_le_mem
  · exact genericSubmodelName_mem P hn
  · exact trans Q.B_mem hs
  · exact ht
  · exact hh
  · exact check_mem P.one_mem omega_mem
  exact he

private theorem args_name (N : ZFSet.{u}) (ht : IsName P.P T) (hh : IsName P.P H)
    (he : IsName P.P ε) {S : ZFSet.{u}} (hs : S ∈ Q.B) (i : ℕ) :
    IsName P.P (args M P Q N S T H ε i) := by
  rcases i with _ | _ | _ | _ | _ | _ | _ | _
  · exact Q.Q_P_name
  · exact Q.Q_le_name
  · exact isName_genericSubmodelName P N
  · exact Q.B_names _ hs
  · exact ht
  · exact hh
  · exact isName_check P.one_mem_P _
  exact he

/-- A coordinate satisfying the master requirements in each extension can be
chosen by a single name in the prescribed set of names for the iterand. -/
theorem mix (hn : N ∈ M.carrier) (ht : T ∈ M.carrier) (htn : IsName P.P T)
    (hh : H ∈ M.carrier) (hhn : IsName P.P H)
    (hem : ε ∈ M.carrier) (hen : IsName P.P ε) (hq : q ∈ P.P)
    (h : ∀ G (hg : IsGeneric P G), q ∈ G → ∃ y,
      GoodAll (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G H) (val G ε)) :
    ∃ S ∈ Q.B, ForcesMem P q S Q.qP ∧ ∀ G (hg : IsGeneric P G), q ∈ G →
      GoodAll (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H) (val G ε) := by
  obtain ⟨φ, -, hφ⟩ := raw_formula.{u}
  let Φ r S := Forces P φ r (args M P Q N S T H ε)
  have hm {S} (hs : S ∈ Q.B) := args_mem M P Q hn ht hh hem hs
  have he {S} (hs : S ∈ Q.B) := args_name M P Q N htn hhn hen hs
  have hi {S G} (hs : S ∈ Q.B) (hg : IsGeneric P G) :
      GoodAll (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H) (val G ε) ↔
      ∃ r ∈ G, Φ r S := by
    rw [← truth_lemma hg φ (hm hs) (he hs),
      hφ (genericExtension M.carrier P.P G) (M.extend P hg).model.trans
        (val G ∘ args M P Q N S T H ε)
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
    mixName_exists M P hq Q.B_mem Q.B_names (args_def M P Q φ hn ht hh hem) hd
  have hall {G} (hg : IsGeneric P G) (hqg : q ∈ G) :
      GoodAll (Q.eval hg) (genericSubmodel P N G) (val G μ) (val G T) (val G H) (val G ε) := by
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
      GoodAll (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H) (val G ε) := by
    rw [(truth_eq hg (trans Q.B_mem hs) hμ (Q.B_names _ hs) hμn).mpr ⟨q, hqg, heq⟩]
    exact hall hg hqg
  refine ⟨S, hs, ?_, hfinal⟩
  refine (forcesMem_iff_forall_generic M P hq (trans Q.B_mem hs) Q.Q_P_mem
    (Q.B_names _ hs) Q.Q_P_name).mpr fun G hg hqg ↦ ?_
  rw [← Q.eval_P hg]
  exact (hfinal G hg hqg).1.1

end

end Mix

section Coordinate

open IndexedRows.Successor

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {θ N q T H L c : ZFSet.{u}}

/-- Above a generic prefix hitting N, choose the next coordinate to
retain genericity and hit the quotient tables. -/
theorem coordinate (h : Model M.carrier θ N)
    (hp : powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (ha : twoStepP M P Q ∈ N) (hb : twoStepLe M P Q ∈ N)
    (hpN : P.P ∈ N) (hlN : P.le ∈ N) (hoN : P.one ∈ N) (hcN : c ∈ N)
    (hq : IsNGenericIn M.carrier P N q)
    (hh : H ∈ M.carrier) (hhn : IsName P.P H) (ho : P.one = ∅)
    (hL : L ∈ N) (hit : HitA M P N L H q)
    (ht : T ∈ N) (htn : IsName P.P T) (hproper : IsProperIn M.carrier P)
    (heval : ∀ G (hg : IsGeneric P G),
      RowsPreservingAt (M.extend P hg).carrier (Q.eval hg) L c (val G H)) :
    ∃ S, ZFSet.pair q S ∈ twoStepP M P Q ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q S) ∧
      ∀ G (hg : IsGeneric P G), q ∈ G →
        GoodAll (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H) L := by
  obtain ⟨A, haM, han, hinj, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M P Q h.mem h.regular h.omega h.elem ha
  obtain ⟨K, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M P Q h.mem h.regular h.omega h.elem hb hoN P.one_mem_P
      P.le_one hmem hav
  have hpH := h.elem.2.2.1 hpN
  have hpow := twoStep_powerset_P_mem_heredCardLtIn M P Q h.mem h.regular h.omega hpH hp
  have hs (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      ∃ y, GoodAll (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G H)
        (val G (check P.one L)) := by
    let V := (M.extend P hg).carrier
    have : TransitiveModel V := (M.extend P hg).model
    have he := elemSubmodel_generic_extension M P h.mem h.regular h.omega hpow h.elem
      hpN hlN hq hg hqg
    have hθ : θ ∈ V := subset_genericExtension P hg.one_mem h.mem
    have hr := isRegularCardinalIn_of_mem_heredCardLtIn M P h.mem h.regular h.omega hpH hg
    have hc : (Q.eval hg).P ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨A, haN, han, hav G hg⟩
    have hd : (Q.eval hg).le ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨K, hl, hln, hlv G hg⟩
    have h1 : aleph1In V ∈ θ := by
      rw [proper_preserves_aleph1 M P hproper hg]
      exact h.large
    have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M P Q h.mem h.regular h.omega hp haM han
      hinj hmem hg hr (he.2.2.1 hc) (hav G hg)
    have hhm : val G H ∈ V := ⟨_, hh, hhn, rfl⟩
    rw [val_check hg.one_mem]
    have heG : L ∈ genericSubmodel P N G := (mem_genericSubmodel_iff P hg.one_mem).mpr
      ⟨_, h.check_mem hoN hL, isName_check P.one_mem_P _, val_check hg.one_mem L⟩
    have hcG : c ∈ genericSubmodel P N G := (mem_genericSubmodel_iff P hg.one_mem).mpr
      ⟨_, h.check_mem hoN hcN, isName_check P.one_mem_P _, val_check hg.one_mem c⟩
    have hhg (b) (hb : b ∈ ZFSet.omega.{u}) (W) (hW : W ∈ genericSubmodel P N G)
        (hm : MeetsSet (level L b) W) : ∃ i ∈ W, i ∈ val G H :=
      hit b hb G hg hqg W hW ((meetsRows_constTable (ho ▸ hg.one_mem)).mpr hm)
    have main {t : ZFSet.{u}} (htG : t ∈ genericSubmodel P N G) (htQ : t ∈ (Q.eval hg).P) :=
      heval G hg hθ hr h1 hpowQ he hc hd heG hcG hhg htG htQ
    by_cases hv : val G T ∈ (Q.eval hg).P
    · have htG : val G T ∈ genericSubmodel P N G :=
        (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, ht, htn, rfl⟩
      obtain ⟨y, hy, hygen, hyhit⟩ := main htG hv
      exact ⟨y, hygen, fun _ ↦ hy, hyhit⟩
    have htr := heredCardLtIn_isTransitive hθ hr.1
    obtain ⟨t, htN, htQ⟩ := elemSubmodel_witness he.2.2 (φ := .mem 0 1)
      (ρ := fun _ ↦ (Q.eval hg).P) (fun _ ↦ hc)
      ⟨(Q.eval hg).one, htr _ (he.2.2.1 hc) (Q.eval hg).one_mem_P, (Q.eval hg).one_mem_P⟩
    obtain ⟨y, -, hygen, hyhit⟩ := main htN htQ
    exact ⟨y, hygen, fun e ↦ (hv e).elim, hyhit⟩
  obtain ⟨S, hS, hf, hg⟩ := mix M P Q h.elem.1 (h.trans ht) htn hh hhn
    (check_mem P.one_mem (h.trans hL)) (isName_check P.one_mem_P _) hq.1 hs
  have hpair : ZFSet.pair q S ∈ twoStepP M P Q := mem_twoStepP.mpr ⟨hq.1, hS, hf⟩
  exact ⟨S, hpair, twoStep_isNGeneric_of_forced M P Q h.mem h.regular h.omega hp h.elem
    hpN hlN hpair hq (fun G hG hqG ↦ (hg G hG hqG).1),
    fun G hG hqG ↦ by simpa only [val_check hG.one_mem] using hg G hG hqG⟩

end Coordinate

section Successor

open IndexedRows.Successor
open LaverHitting (name_later predecessor prescribed)
open LaverHitting.Successor (stage steps)

/-- A master condition extends through a successor stage whose iterand is
row preserving, with conditional comparison for the continuation. -/
theorem extension_succ {M : CTM.{u}} {κ γ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hproper : CSIterAllProper M spec) (hγ : γ ∈ κ)
    (hγ1 : insert γ γ ∈ κ)
    {L c τ : ZFSet.{u}} (hlev : Levels L)
    (hrow : ∀ K (hK : IsGeneric (stage spec hγ) K),
      RowsPreservingAt (M.extend _ hK).carrier ((csIterStageQ M spec hγ).eval hK) L c
        (val K τ))
    (ih : Extends M spec L c τ (ZFSet.mem_insert_of_mem _ hγ)) :
    Extends M spec L c τ (ZFSet.mem_insert_of_mem _ hγ1) := by
  intro θ N β q p hθ hr hw hpow hel hA hL hcN hLN hβ hsub hbn hq hqg hh hn hhit hpn hp
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hs := ZFSet.mem_insert_of_mem κ hγ1
  have h : Model M.carrier θ N := ⟨hθ, hr, hw, hel⟩
  by_cases he : β = insert γ γ
  · subst β
    exact ⟨q, ⟨res_self hq, hqg, fun _ _ _ hle ↦ by rwa [res_self hp] at hle⟩, hhit⟩
  have hbg : β ⊆ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp (hsub hx) with rfl | hxg
    · apply False.elim
      apply he
      ext z
      refine ⟨fun hz ↦ hsub hz, fun hz ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hx
      exact (csIter_isOrdinal spec hβ).isTransitive _ hx hz'
    exact hxg
  have hgn := predecessor h (csIter_reflect_ord spec hθ hr h.omega hel hs hA)
  have hgs : γ ⊆ insert γ γ := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  obtain ⟨ha, hl, hw'⟩ := csIter_reflect_stage spec hθ hr hs hpow hel hA hL hi hgs hgn
  obtain ⟨hb, hc, hw''⟩ := csIter_reflect_twoStep spec hθ hr h.omega hs hpow hel hA hL
    (ZFSet.mem_insert γ γ) hgn
  obtain ⟨r, hm, hhit'⟩ := ih hθ hr hw hw' hel ha hl hcN hLN hβ hbg hbn hq hqg hh hn hhit
    (h.restrict_mem hpn hgn) (res_mem hi hp)
  obtain ⟨T, ht, htn, hte⟩ := prescribed spec hγ hs h hgn hpn hp
  have ho : (stage spec hγ).one ∈ N :=
    elemSubmodel_empty_mem hθ hr h.omega hel.2.2 ⟨_, ha⟩
  have hn' : IsName (stage spec hγ).P τ := name_later hbg hn
  obtain ⟨S, hpair, hgen, hgood⟩ := coordinate (csIterStageQ M spec hγ) h hw'' hb hc ha hl
    ho hcN
    hm.2.1 hh hn' rfl hLN hhit' ht htn
    (csIter_isProper_of_shelahIH spec hi (csIter_shelah_extension spec hproper hi)) hrow
  have hgood' (b) (hb : b ∈ ZFSet.omega.{u}) (K) (hK : IsGeneric (stage spec hγ) K)
      (hqK : r ∈ K) :
      IndexedRows.Successor.Good ZFSet.omega ((csIterStageQ M spec hγ).eval hK)
        (genericSubmodel (stage spec hγ) N K) (val K S) (val K T) (val K τ)
        (val K (check ∅ (level L b))) := by
    rw [val_check (show ∅ ∈ K from hK.one_mem)]
    exact ⟨(hgood K hK hqK).1, (hgood K hK hqK).2.1, (hgood K hK hqK).2.2 b hb⟩
  refine ⟨_, master spec hγ hs h hgn hb hβ hbg hp hm hte hpair hgen
    (hgood' _ (zfNat_mem_omega 0)), fun b hb' ↦ ?_⟩
  refine hit spec hγ hs h hpow hgn hA hL hb hh hn' (rows hi h hLN hlev hb')
    (fun K hK m _ i _ ↦ ?_) hpair (hgood' b hb')
  rw [val_check (show ∅ ∈ K from hK.one_mem)]
  exact ⟨fun hmi ↦ ⟨_, hK.one_mem, pair_constTable.mpr ⟨rfl, hmi⟩⟩,
    fun ⟨_, _, hc'⟩ ↦ (pair_constTable.mp hc').2⟩

/-- In an iteration of limit length whose iterands keep the named set a hitting set, master
conditions extend between any two stages. -/
theorem extends_of_rows {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ)
    (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ) {L c τ : ZFSet.{u}}
    (hlev : Levels L)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowsPreservingAt (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) L c
        (val K τ))
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Extends M S L c τ hα :=
  extension_of_succ S hlev hlim (fun γ hγ ↦ extension_succ S hproper hγ (hlim γ hγ) hlev
    (hrow γ hγ)) hα

end Successor

end TopologyByExample.Forcing.LevelHitting
