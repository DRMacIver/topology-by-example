/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Iterand.Names
public import TopologyByExample.Wip.EightModels.Mixed.Iterand.Order
public import TopologyByExample.Forcing.TreePoset.Iterand
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# The poset of targets as an iterand

Let `T` be a set of functions in `M` which contains the empty function. We define an iteration
whose iterand at the stage `ξ` is the poset of targets for the functions in `T` which are undefined
below `ξ`. The iterand is computed in the extension by the earlier part, and `ω₁` has to be
preserved.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset

/-! ### Names for the iterand -/

section Names

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The names occurring in the statement `σ ≤ τ`. -/
def testEnv (S σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => check ∅ S
  | 1 => check ∅ (inclLe S)
  | 2 => check ∅ ∅
  | 3 => σ
  | 4 => τ
  | _ => check ∅ (aleph1In M)

/-- The condition `p` forces `σ ≤ τ` in the iterand given by `S`. -/
def ForcesLe (S P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le (Classical.choose uniform_orderAt.{u}) p (testEnv M S σ τ)

variable {M} in
/-- Forcing `σ ≤ τ` is definable, with the forcing and `S` as variables. -/
theorem definable_forcesLe {tS tP tl tp ts tt : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hS : DefTerm M tS) (hP : DefTerm M tP) (hl : DefTerm M tl) (hp : DefTerm M tp)
    (hs : DefTerm M ts) (ht : DefTerm M tt) :
    DefinablePred M fun ρ ↦ ForcesLe M (tS ρ) (tP ρ) (tl ρ) (tp ρ) (ts ρ) (tt ρ) := by
  have h := DefinablePred.uniformForces (M := M) (Classical.choose uniform_orderAt.{u}) 0 1 2
    fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 7 | _ => 8
  have h' : DefinablePred M fun ρ ↦ ∃ x₈ ∈ M, ∃ x₇ ∈ M, ∃ x₆ ∈ M, ∃ x₅ ∈ M, ∃ x₄ ∈ M, ∃ x₃ ∈ M,
      ∃ x₂ ∈ M, ∃ x₁ ∈ M, ∃ x₀ ∈ M, (x₀ = tP ρ ∧ x₁ = tl ρ ∧ x₂ = tp ρ ∧ x₃ = check ∅ (tS ρ) ∧
        x₄ = check ∅ (inclLe (tS ρ)) ∧ x₅ = check ∅ ∅ ∧ x₆ = ts ρ ∧ x₇ = tt ρ ∧
          x₈ = check ∅ (aleph1In M)) ∧ UniformForces M x₀ x₁ (Classical.choose uniform_orderAt.{u})
            x₂ (fun | 0 => x₃ | 1 => x₄ | 2 => x₅ | 3 => x₆ | 4 => x₇ | _ => x₈) := by
    have up {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (h : DefTerm M t) :
        DefTerm M fun ρ ↦ t fun n ↦ ρ (n + 9) :=
      h.shift.shift.shift.shift.shift.shift.shift.shift.shift
    refine .ex' (.ex' (.ex' (.ex' (.ex' (.ex' (.ex' (.ex' (.ex' (.and ?_ (h.of_iff
      fun ρ _ ↦ ?_))))))))))
    · exact .and (.eq' (.var 0) (up hP)) (.and (.eq' (.var 1) (up hl)) (.and
        (.eq' (.var 2) (up hp)) (.and (.eq' (.var 3) (up (defTerm_check hS))) (.and
          (.eq' (.var 4) (up (defTerm_check (defTerm_inclLe hS)))) (.and
            (.eq' (.var 5) (.const (check_mem (empty_mem M) (empty_mem M)))) (.and
              (.eq' (.var 6) (up hs)) (.and (.eq' (.var 7) (up ht))
                (.eq' (.var 8) (.const (check_mem (empty_mem M) aleph1In_mem))))))))))
    · refine iff_of_eq (congrArg (UniformForces M _ _ _ _) ?_)
      funext i
      rcases i with _ | _ | _ | _ | _ | _ <;> rfl
  refine h'.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, _, -, _, -, _, -,
      ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, h⟩
    refine (iff_of_eq (congrArg (UniformForces M _ _ _ _) ?_)).mp h
    funext i
    rcases i with _ | _ | _ | _ | _ | _ <;> rfl
  · refine ⟨_, check_mem (empty_mem M) aleph1In_mem, _, ht.mem ρ hρ, _, hs.mem ρ hρ,
      _, check_mem (empty_mem M) (empty_mem M), _, (defTerm_check (defTerm_inclLe hS)).mem ρ hρ,
      _, (defTerm_check hS).mem ρ hρ, _, hp.mem ρ hρ, _, hl.mem ρ hρ, _, hP.mem ρ hρ,
      ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ?_⟩
    refine (iff_of_eq (congrArg (UniformForces M _ _ _ _) ?_)).mp h
    funext i
    rcases i with _ | _ | _ | _ | _ | _ <;> rfl

/-- A name for the conditions of the iterand. -/
def stageQP (S P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ ForcesLe M S P le p τ τ) (tpool M P S) P

/-- A name for the order of the iterand. -/
def stageQle (S P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ tpool M P S, ∃ τ ∈ tpool M P S,
    z = opairName ∅ σ τ ∧ ForcesLe M S P le p σ τ) (pairN (tpool M P S) (tpool M P S)) P

variable {M} {S P le : ZFSet.{u}}

/-- The name of the conditions is in the model. -/
theorem stageQP_mem (hS : S ∈ M) (hP : P ∈ M) (hl : le ∈ M) : stageQP M S P le ∈ M := by
  refine pairSep_mem ?_ (tpool_mem hP hS) hP
  exact definable_forcesLe (.const hS) (.const hP) (.const hl) (.var 1) (.var 0) (.var 0)

/-- The name of the order is in the model. -/
theorem stageQle_mem (hS : S ∈ M) (hP : P ∈ M) (hl : le ∈ M) : stageQle M S P le ∈ M := by
  have hb := tpool_mem hP hS
  refine pairSep_mem ?_ (pairN_mem hb hb) hP
  exact .bex' (.const hb) (.bex' (.const hb) (.and (.eq' (.var 2) (defTerm_opairName (.var 1)
    (.var 0))) (definable_forcesLe (.const hS) (.const hP) (.const hl) (.var 3) (.var 1)
      (.var 0))))

/-- The elements of the name of the order. -/
theorem mem_stageQle {z : ZFSet.{u}} :
    z ∈ stageQle M S P le ↔ ∃ σ ∈ tpool M P S, ∃ τ ∈ tpool M P S,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ ForcesLe M S P le p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, mem_pairN.mpr ⟨σ, hσ, τ, hτ, rfl⟩, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩

variable {tS tP tl : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- The name of the conditions is a definable operation. -/
theorem defTerm_stageQP (hS : DefTerm M tS) (hP : DefTerm M tP) (hl : DefTerm M tl) :
    DefTerm M fun ρ ↦ stageQP M (tS ρ) (tP ρ) (tl ρ) := by
  refine defTerm_of_mem (fun ρ hρ ↦ stageQP_mem (hS.mem ρ hρ) (hP.mem ρ hρ) (hl.mem ρ hρ)) ?_
  have h : DefinablePred M fun ρ ↦ ∃ τ ∈ tpool M (tP fun n ↦ ρ (n + 1)) (tS fun n ↦ ρ (n + 1)),
      ∃ p ∈ tP fun n ↦ ρ (n + 1), ρ 0 = ZFSet.pair τ p ∧ ForcesLe M (tS fun n ↦ ρ (n + 1))
        (tP fun n ↦ ρ (n + 1)) (tl fun n ↦ ρ (n + 1)) p τ τ :=
    .bex' (defTerm_tpool hP hS).shift (.bex' hP.shift.shift (.and
      (.eq' (.var 2) (.pair (.var 1) (.var 0))) (definable_forcesLe hS.shift.shift.shift
        hP.shift.shift.shift hl.shift.shift.shift (.var 0) (.var 1) (.var 1))))
  exact h.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- The name of the order is a definable operation. -/
theorem defTerm_stageQle (hS : DefTerm M tS) (hP : DefTerm M tP) (hl : DefTerm M tl) :
    DefTerm M fun ρ ↦ stageQle M (tS ρ) (tP ρ) (tl ρ) := by
  refine defTerm_of_mem (fun ρ hρ ↦ stageQle_mem (hS.mem ρ hρ) (hP.mem ρ hρ) (hl.mem ρ hρ)) ?_
  have hb := defTerm_tpool hP hS
  have h : DefinablePred M fun ρ ↦ ∃ σ ∈ tpool M (tP fun n ↦ ρ (n + 1)) (tS fun n ↦ ρ (n + 1)),
      ∃ τ ∈ tpool M (tP fun n ↦ ρ (n + 1)) (tS fun n ↦ ρ (n + 1)),
        ∃ p ∈ tP fun n ↦ ρ (n + 1), ρ 0 = ZFSet.pair (opairName ∅ σ τ) p ∧
          ForcesLe M (tS fun n ↦ ρ (n + 1)) (tP fun n ↦ ρ (n + 1)) (tl fun n ↦ ρ (n + 1)) p σ τ :=
    .bex' hb.shift (.bex' hb.shift.shift (.bex' hP.shift.shift.shift (.and
      (.eq' (.var 3) (.pair (defTerm_opairName (.var 2) (.var 1)) (.var 0)))
        (definable_forcesLe hS.shift.shift.shift.shift hP.shift.shift.shift.shift
          hl.shift.shift.shift.shift (.var 0) (.var 2) (.var 1)))))
  exact h.of_iff fun _ _ ↦ mem_stageQle.symm

end Names

/-! ### Evaluation -/

section Eval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅) {S : ZFSet.{u}}
  (hS : S ∈ M.carrier) (h0 : ∅ ∈ S)

include ho hS

/-- `stageQP` is a name. -/
theorem isName_stageQP : IsName P.P (stageQP M.carrier S P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, isName_tpool P.P_mem hS (ho ▸ P.one_mem_P) hτ⟩

/-- `stageQle` is a name. -/
theorem isName_stageQle : IsName P.P (stageQle M.carrier S P.P P.le) := by
  have h0 := ho ▸ P.one_mem_P
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := mem_stageQle.mp hz
  exact ⟨_, p, rfl, hp, isName_opairName h0 (isName_tpool P.P_mem hS h0 hs)
    (isName_tpool P.P_mem hS h0 ht)⟩

omit ho in
/-- The poset `S` in an extension. -/
theorem mem_extension {G : Set ZFSet.{u}} (hG : IsGeneric P G) : S ∈ (M.extend P hG).carrier :=
  subset_genericExtension P hG.one_mem hS

/-- The iterand in the extension by `G`. -/
abbrev valPoset {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ForcingPoset (M.extend P hG).carrier :=
  orderPoset _ (inclPoset (mem_extension M P hS hG) h0) (aleph1In M.carrier)

/-- Every name for a condition of the iterand is equivalent to one in the pool. -/
theorem exists_tpool {σ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) :
    ∃ τ ∈ tpool M.carrier P.P S, ∀ G (hG : IsGeneric P G),
      val G σ ∈ (valPoset M P hS h0 hG).P → val G τ = val G σ := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hfst : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a F, ρ 1 = ZFSet.pair a F ∧ ρ 0 ∈ a) :=
    .bex_pair 1 (PureDelta0.mem 2 1)
  have hsnd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a F, ρ 1 = ZFSet.pair a F ∧ ρ 0 ∈ F) :=
    .bex_pair 1 (PureDelta0.mem 2 0)
  have ht := tripleN_mem (M := M.carrier) P.P_mem hS
  obtain ⟨τ₁, hτ₁, hv₁⟩ := exists_powN M P hfst (nodeN_mem P.P_mem)
    (fun _ ↦ isName_nodeN P.P_mem h0P) hσ hσn
  obtain ⟨τ₂, hτ₂, hv₂⟩ := exists_powN M P hsnd (powN_mem P.P_mem ht)
    (fun _ ↦ isName_powN P.P_mem ht fun _ ↦ isName_tripleN P.P_mem h0P) hσ hσn
  refine ⟨_, mem_pairN.mpr ⟨τ₁, hτ₁, τ₂, hτ₂, rfl⟩, fun G hG hm ↦ ?_⟩
  rw [orderPoset_P, ZFSet.mem_sep] at hm
  obtain ⟨hc, hor⟩ := hm
  obtain ⟨a, F, he⟩ := exists_of_mem_conds hc
  have hsub : (∀ x ∈ a, ∃ ρ ∈ nodeN M.carrier P.P, val G ρ = x) ∧
      ∀ x ∈ F, ∃ ρ ∈ powN M.carrier P.P (tripleN M.carrier P.P S), val G ρ = x := by
    rcases hor with ⟨h1, -⟩ | ⟨-, h, -⟩
    · obtain ⟨⟨-, ha, -⟩, ⟨-, hF, -⟩, -⟩ := pair_mem_conds.mp (he ▸ hc)
      exact ⟨fun x hx ↦ covers_nodeN M ho hG h1.symm x (tnodes_subset (ha hx)),
        fun x hx ↦ covers_tproms M ho hG h1.symm (Q := inclPoset (mem_extension M P hS hG) h0)
          hS x (hF hx)⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans h)
      exact ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  rw [val_opairName (ho ▸ hG.one_mem), he]
  congr 1
  · ext x
    rw [hv₁ G hG]
    constructor
    · rintro ⟨_, _, _, _, _, h, hx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans h)
      exact hx
    · intro hx
      obtain ⟨ρ, hρ, h⟩ := hsub.1 x hx
      exact ⟨ρ, hρ, h, a, F, he, hx⟩
  · ext x
    rw [hv₂ G hG]
    constructor
    · rintro ⟨_, _, _, _, _, h, hx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans h)
      exact hx
    · intro hx
      obtain ⟨ρ, hρ, h⟩ := hsub.2 x hx
      exact ⟨ρ, hρ, h, a, F, he, hx⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- The truth lemma for the order between names in the pool. -/
theorem forcesLe_iff {σ τ : ZFSet.{u}} (hσ : σ ∈ tpool M.carrier P.P S)
    (hτ : τ ∈ tpool M.carrier P.P S) : (∃ p ∈ G, ForcesLe M.carrier S P.P P.le p σ τ) ↔
      (valPoset M P hS h0 hG).Le (val G σ) (val G τ) := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hB := tpool_mem (M := M.carrier) P.P_mem hS
  have he := empty_mem M.carrier
  have hρ (i) : testEnv M.carrier S σ τ i ∈ M.carrier := by
    rcases i with _ | _ | _ | _ | _ | _
    exacts [check_mem he hS, check_mem he (inclLe_mem hS), check_mem he he, trans hB hσ,
      trans hB hτ, check_mem he aleph1In_mem]
  have hn (i) : IsName P.P (testEnv M.carrier S σ τ i) := by
    rcases i with _ | _ | _ | _ | _ | _
    exacts [isName_check h0P _, isName_check h0P _, isName_check h0P _,
      isName_tpool P.P_mem hS h0P hσ, isName_tpool P.P_mem hS h0P hτ, isName_check h0P _]
  have ht := truth_lemma hG (Classical.choose uniform_orderAt.{u}) hρ hn
  let ν : ℕ → ZFSet.{u} | 0 => val G σ | 1 => val G τ | _ => aleph1In M.carrier
  have hc (x : ZFSet.{u}) : val G (check ∅ x) = x := val_check (ho ▸ hG.one_mem) x
  have hν : val G ∘ testEnv M.carrier S σ τ =
      joinQ (inclPoset (mem_extension M P hS hG) h0) ν := by
    funext i
    rcases i with _ | _ | _ | _ | _ | _
    exacts [hc _, hc _, hc _, rfl, rfl, hc _]
  have hr := (Classical.choose_spec uniform_orderAt.{u}) (M.extend P hG).carrier
    (inclPoset (mem_extension M P hS hG) h0) ν fun i ↦ by
      rcases i with _ | _ | _
      exacts [⟨_, hρ 3, hn 3, rfl⟩, ⟨_, hρ 4, hn 4, rfl⟩,
        subset_genericExtension P hG.one_mem aleph1In_mem]
  rw [← hν] at hr
  refine Iff.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) hρ) (ht.symm.trans (hr.trans ?_))
  exact orderPoset_le_iff.symm

/-- Every condition of the evaluated iterand has a name in the pool. -/
theorem exists_name {x : ZFSet.{u}} (hx : x ∈ (valPoset M P hS h0 hG).P) :
    ∃ τ ∈ tpool M.carrier P.P S, val G τ = x := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := trans (valPoset M P hS h0 hG).P_mem hx
  obtain ⟨τ, hτ, h⟩ := exists_tpool M P ho hS h0 hσ hσn
  exact ⟨τ, hτ, h G hG hx⟩

/-- The value of the name of the conditions. -/
theorem val_stageQP :
    val G (stageQP M.carrier S P.P P.le) = (valPoset M P hS h0 hG).P := by
  ext x
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨hτ, -, hf⟩ := pair_mem_sep.mp hp
    exact ((forcesLe_iff M P ho hS h0 hG hτ hτ).mp ⟨p, hg, hf⟩).mem_left
  · intro h
    obtain ⟨τ, hτ, rfl⟩ := exists_name M P ho hS h0 hG h
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M P ho hS h0 hG hτ hτ).mpr (.refl h)
    exact ⟨τ, p, pair_mem_sep.mpr ⟨hτ, hG.subset hg, hf⟩, hg, rfl⟩

/-- The value of the name of the order. -/
theorem val_stageQle :
    val G (stageQle M.carrier S P.P P.le) = (valPoset M P hS h0 hG).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := mem_stageQle.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (forcesLe_iff M P ho hS h0 hG hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((valPoset M P hS h0 hG).le_subset hz)
    obtain ⟨σ, hs, rfl⟩ := exists_name M P ho hS h0 hG hx
    obtain ⟨τ, ht, rfl⟩ := exists_name M P ho hS h0 hG hy
    obtain ⟨p, hg, hf⟩ := (forcesLe_iff M P ho hS h0 hG hs ht).mpr hz
    exact ⟨_, p, mem_stageQle.mpr ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg,
      val_opairName he⟩

end Eval

/-- The name of the largest condition is in the pool. -/
theorem stageOne_mem_tpool {M : Set ZFSet.{u}} [TransitiveModel M] {P S : ZFSet.{u}}
    (hP : P ∈ M) (hS : S ∈ M) : stageOne.{u} ∈ tpool M P S :=
  mem_pairN.mpr ⟨∅, (mem_powN hP (nodeN_mem hP)).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩, ∅,
    (mem_powN hP (powN_mem hP (tripleN_mem hP hS))).mpr
      ⟨empty_mem M, ZFSet.empty_subset _⟩, rfl⟩

/-- **The iterand.** The poset of targets for `S` in the extension by `P`, in the form needed in
an iteration. -/
def targetForced (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅) {S : ZFSet.{u}}
    (hS : S ∈ M.carrier) (h0 : ∅ ∈ S) : ForcedPosetData M P where
  B := tpool M.carrier P.P S
  qP := stageQP M.carrier S P.P P.le
  qLe := stageQle M.carrier S P.P P.le
  qOne := stageOne
  B_mem := tpool_mem P.P_mem hS
  Q_P_mem := stageQP_mem hS P.P_mem P.le_mem
  Q_le_mem := stageQle_mem hS P.P_mem P.le_mem
  Q_one_mem := stageOne_mem
  B_names := fun _ ↦ isName_tpool P.P_mem hS (ho ▸ P.one_mem_P)
  Q_P_name := isName_stageQP M P ho hS
  Q_le_name := isName_stageQle M P ho hS
  Q_one_name := isName_tpool P.P_mem hS (ho ▸ P.one_mem_P) (stageOne_mem_tpool P.P_mem hS)
  Q_one_mem_B := stageOne_mem_tpool P.P_mem hS
  evalPoset := fun {_} hG ↦ ⟨valPoset M P hS h0 hG,
    (val_stageQP M P ho hS h0 hG).symm, (val_stageQle M P ho hS h0 hG).symm,
    (val_stageOne (ho ▸ hG.one_mem)).symm⟩
  B_full := by
    intro r hr σ hs hsn hf
    obtain ⟨τ, ht, hval⟩ := exists_tpool M P ho hS h0 hs hsn
    refine ⟨τ, ht, (forcesEq_iff_forall_generic M P hr (trans (tpool_mem P.P_mem hS) ht) hs
      (isName_tpool P.P_mem hS (ho ▸ P.one_mem_P) ht) hsn).mpr fun G hG hg ↦ hval G hG ?_⟩
    have hm := (truth_mem hG hs (stageQP_mem hS P.P_mem P.le_mem) hsn
      (isName_stageQP M P ho hS)).mpr ⟨r, hg, hf⟩
    rwa [val_stageQP M P ho hS h0 hG] at hm

/-- The iterand is the poset of targets of the extension, if the extension has the same `ω₁`. -/
theorem eval_eq_targetPoset {M : CTM.{u}} {P : ForcingPoset M.carrier} (ho : P.one = ∅)
    {S : ZFSet.{u}} (hS : S ∈ M.carrier) (h0 : ∅ ∈ S) (Q : ForcedPosetData M P)
    (hQP : Q.qP = stageQP M.carrier S P.P P.le) (hQle : Q.qLe = stageQle M.carrier S P.P P.le)
    (hQo : Q.qOne = stageOne) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    Q.eval hG = targetPoset (M.extend P hG).carrier (inclPoset (mem_extension M P hS hG) h0) := by
  rw [← orderPoset_aleph1, h1]
  refine poset_ext ?_ ?_ ?_
  · rw [Q.eval_P hG, hQP, val_stageQP M P ho hS h0 hG]
  · rw [Q.eval_le hG, hQle, val_stageQle M P ho hS h0 hG]
  · rw [Q.eval_one hG, hQo, val_stageOne (ho ▸ hG.one_mem)]
    rfl

/-- The iteration of the posets of targets for the tails of `T`. -/
def targetSpec (M : CTM.{u}) {κ T : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)
    (hT : T ∈ M.carrier) (h0 : ∅ ∈ T) : CSIterSpec M κ where
  κ_mem := hκ
  κ_ord := ho
  stageB := fun β P _ ↦ tpool M.carrier P (tailSet T β)
  stageQP := fun β ↦ stageQP M.carrier (tailSet T β)
  stageQle := fun β ↦ stageQle M.carrier (tailSet T β)
  stageQone := fun _ _ _ ↦ stageOne
  stageB_mem := fun _ _ _ hβ hP _ ↦ tpool_mem hP (tailSet_mem hT hβ)
  stageQP_mem := fun _ _ _ hβ ↦ stageQP_mem (tailSet_mem hT hβ)
  stageQle_mem := fun _ _ _ hβ ↦ stageQle_mem (tailSet_mem hT hβ)
  stageQone_mem := fun _ _ _ _ _ _ ↦ stageOne_mem
  stageB_def := .eq' (.var 3) (defTerm_tpool (.var 1) (defTerm_tailSet (.const hT) (.var 0)))
  stageQP_def := .eq' (.var 3) (defTerm_stageQP (defTerm_tailSet (.const hT) (.var 0)) (.var 1)
    (.var 2))
  stageQle_def := .eq' (.var 3) (defTerm_stageQle (defTerm_tailSet (.const hT) (.var 0)) (.var 1)
    (.var 2))
  stage_forced := fun _ hβ P hP ↦ ⟨targetForced M P hP (tailSet_mem hT (trans hκ hβ))
    (empty_mem_tailSet h0), rfl, rfl, rfl, rfl⟩

/-- The name of the top element is a definable operation, as needed for `Frame`. -/
theorem targetSpec_one_def (M : CTM.{u}) {κ T : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) (hT : T ∈ M.carrier) (h0 : ∅ ∈ T) :
    DefinablePred M.carrier fun ρ ↦
      ρ 3 = (targetSpec M hκ ho hT h0).stageQone (ρ 0) (ρ 1) (ρ 2) :=
  .eq' (.var 3) (.const stageOne_mem)

end TopologyByExample.Forcing.EightModels.Mixed
