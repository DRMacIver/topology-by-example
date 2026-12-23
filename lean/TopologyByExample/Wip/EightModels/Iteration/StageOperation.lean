/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.UltraNames
public import TopologyByExample.Wip.EightModels.Iteration.Recursion

/-!
# The stages of the iteration of tree posets

We are given an index set with a family of patterns whose values are finite sequences of natural
numbers, a poset `Z` for the stages in the base, and a relation `R`. Let `C` code the stages before
`j`. If some set names an ultrafilter over the poset of conditions below `j` and satisfies `R`, then
the stage `j` consists of the names for trees guided by such an ultrafilter. Otherwise it consists
of letters. We show that this is a definable relation between `j`, `C` and the coded stage, and that
the coded stage belongs to a set which depends definably on `j` and `C`.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

/-! ### Definable terms -/

section Terms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem DefTerm.prod (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ ZFSet.prod (t ρ) (s ρ)) := by
  refine .app2 (F := ZFSet.prod) ?_ (fun _ ha _ hb ↦ prod_mem ha hb) ht hs
  have h : Definable3 V fun y a b ↦ (∀ z ∈ y, ∃ x ∈ a, ∃ w ∈ b, z = ZFSet.pair x w) ∧
      ∀ x ∈ a, ∀ w ∈ b, ZFSet.pair x w ∈ y := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_prod.mpr (h.1 z hz),
    fun hz ↦ ?_⟩, fun h ↦ ⟨fun z hz ↦ ZFSet.mem_prod.mp (h ▸ hz),
      fun x hx w hw ↦ h ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hw⟩⟩⟩
  obtain ⟨x, hx, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  exact h.2 x hx w hw

theorem DefTerm.powersetIn (ht : DefTerm V t) : DefTerm V (fun ρ ↦ powersetIn V (t ρ)) := by
  refine .app1 (F := TransitiveModel.powersetIn V) ?_ (fun _ ha ↦ powersetIn_mem ha) ht
  have h : Definable2 V fun y a ↦ (∀ z ∈ y, z ⊆ a) ∧ ∀ z ∈ V, z ⊆ a → z ∈ y := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h ↦ ?_⟩
  · rw [mem_powersetIn (hρ 1)]
    exact ⟨fun hz ↦ ⟨trans (hρ 0) hz, h.1 z hz⟩, fun hz ↦ h.2 z hz.1 hz.2⟩
  · rw [h]
    exact ⟨fun z hz ↦ ((mem_powersetIn (hρ 1)).mp hz).2,
      fun z hz h ↦ (mem_powersetIn (hρ 1)).mpr ⟨hz, h⟩⟩

end Terms

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The data which are fixed in the recursion: the length `κ`, the cut `b` at which the guides
begin, the patterns `T`, whose values are arbitrary finite sequences, and the poset `Z` which is
used at the stages in the base. -/
structure Frame where
  κ : ZFSet.{u}
  b : ZFSet.{u}
  T : ZFSet.{u}
  Z : ForcingPoset M
  κ_mem : κ ∈ M
  κ_ord : ZFSet.IsOrdinal κ
  b_mem : b ∈ M
  b_ord : ZFSet.IsOrdinal b
  patterns : IsPatternsIn M (κ \ b) T
  value : ∀ t ∈ T, ∀ j g, ZFSet.pair j g ∈ t → g ∈ FS.{u}
  single : ∀ j ∈ κ, j ∉ b → ∀ g ∈ FS.{u}, {ZFSet.pair j g} ∈ T

namespace Frame

variable {M} (F : Frame M) {C P le K R j p q v x z : ZFSet.{u}}

/-- The part of the code `C` with the tag `n`. -/
@[expose] noncomputable def part (n : ℕ) (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun j e ↦ ZFSet.pair j (ZFSet.pair (zfNat n) e) ∈ C) F.κ (ran (ran C))

theorem mem_part {n : ℕ} {j e : ZFSet.{u}} : ZFSet.pair j e ∈ F.part n C ↔
    j ∈ F.κ ∧ ZFSet.pair j (ZFSet.pair (zfNat n) e) ∈ C :=
  pair_mem_pairSep_iff.trans ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦
    ⟨h.1, mem_ran.mpr ⟨_, mem_ran.mpr ⟨j, h.2⟩⟩, h.2⟩⟩

omit F in
theorem nat_mem (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)

theorem part_mem (n : ℕ) (hC : C ∈ M) : F.part n C ∈ M := by
  have hn := nat_mem (M := M) n
  exact pairSep_mem (by zfdef) F.κ_mem (ran_mem (ran_mem hC))

/-- The iteration with the coded entries. -/
@[expose] noncomputable def data (C : ZFSet.{u}) (hC : C ∈ M) : GuideData M where
  κ := F.κ
  b := F.b
  T := F.T
  E := F.part 0 C
  L := F.part 1 C
  κ_mem := F.κ_mem
  κ_ord := F.κ_ord
  b_mem := F.b_mem
  b_ord := F.b_ord
  E_mem := F.part_mem 0 hC
  L_mem := F.part_mem 1 hC
  patterns := F.patterns

theorem data_isCodedBy (hC : C ∈ M) : (F.data C hC).IsCodedBy C :=
  ⟨fun _ hj _ ↦ F.mem_part.trans (and_iff_right hj),
    fun _ hj _ _ _ ↦ F.mem_part.trans (and_iff_right hj)⟩

/-! ### The conditions as a definable operation -/

open Classical in
/-- The conditions below `j` for the code `C`. -/
noncomputable def cond (C j : ZFSet.{u}) : ZFSet.{u} :=
  if h : C ∈ M then (F.data C h).conds j else ∅

open Classical in
/-- The order of the conditions below `j` for the code `C`. -/
noncomputable def ord (C j : ZFSet.{u}) : ZFSet.{u} :=
  if h : C ∈ M then ZFSet.pairSep (F.data C h).Le ((F.data C h).conds j) ((F.data C h).conds j)
    else ∅

theorem cond_eq (hC : C ∈ M) : F.cond C j = (F.data C hC).conds j := dite_eq_left hC

theorem mem_ord (hC : C ∈ M) : ZFSet.pair q p ∈ F.ord C j ↔
    q ∈ F.cond C j ∧ p ∈ F.cond C j ∧ (F.data C hC).Le q p := by
  rw [ord, dite_eq_left hC, cond_eq F hC]
  exact pair_mem_pairSep_iff

theorem exists_pair_of_mem_ord (hz : z ∈ F.ord C j) : ∃ q p, z = ZFSet.pair q p := by
  unfold ord at hz
  split_ifs at hz
  · obtain ⟨q, -, p, -, h, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨q, p, h⟩
  · exact (ZFSet.notMem_empty _ hz).elim

theorem cond_mem (hC : C ∈ M) (hj : j ∈ M) : F.cond C j ∈ M := by
  rw [cond_eq F hC]
  exact GuideData.conds_mem _ hj

theorem ord_mem (hC : C ∈ M) (hj : j ∈ M) : F.ord C j ∈ M := by
  rw [ord, dite_eq_left hC]
  exact pairSep_mem (GuideData.definable_le _) (GuideData.conds_mem _ hj) (GuideData.conds_mem _ hj)

/-- The formula which defines the conditions below `j`. -/
private def IsCond (p C j : ZFSet.{u}) : Prop :=
  (∀ z ∈ p, ∃ i ∈ F.κ, ∃ e ∈ M, z = ZFSet.pair i e ∧
    ZFSet.pair i (ZFSet.pair (zfNat 0) e) ∈ C) ∧ IsFunction p ∧ IsCountableIn M (dom p) ∧
      (∃ t ∈ F.T, (F.data ∅ (empty_mem M)).Fits p t) ∧ dom p ⊆ j

private theorem mem_cond_iff (hC : C ∈ M) : p ∈ F.cond C j ↔ p ∈ M ∧ F.IsCond p C j := by
  rw [cond_eq F hC, GuideData.mem_conds]
  constructor
  · rintro ⟨h, hd⟩
    refine ⟨h.mem, fun z hz ↦ ?_, h.isFunction, h.countable, h.fits, hd⟩
    obtain ⟨i, e, rfl⟩ := h.isFunction.1 z hz
    have h' := F.mem_part.mp (h.subset hz)
    exact ⟨i, h'.1, e, (of_pair_mem (trans h.mem hz)).2, rfl, h'.2⟩
  · rintro ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩
    refine ⟨⟨h₁, fun z hz ↦ ?_, h₃, fun i hi ↦ ?_, h₄, h₅⟩, h₆⟩
    · obtain ⟨i, hi, e, -, rfl, h⟩ := h₂ z hz
      exact F.mem_part.mpr ⟨hi, h⟩
    · obtain ⟨e, he⟩ := mem_dom.mp hi
      obtain ⟨i', hi', e', -, h, -⟩ := h₂ _ he
      exact (ZFSet.pair_inj.mp h).1 ▸ hi'

theorem definable_cond : Definable3 M fun C j y ↦ y = F.cond C j := by
  have hκ := F.κ_mem
  have hT := F.patterns.mem
  have h0 := nat_mem (M := M) 0
  have hfit := (F.data ∅ (empty_mem M)).definable_fits
  have h : Definable3 M F.IsCond := by
    unfold IsCond
    zfdef [hfit, definable_isFunction, definable1_isCountableIn]
  have h' : Definable3 M fun C j y ↦ (∀ p ∈ y, F.IsCond p C j) ∧
      ∀ p ∈ M, F.IsCond p C j → p ∈ y := by
    refine .and (.ball' (.var 2) (h.app (.var 0) (.var 1) (.var 2)))
      (.all' (.imp (h.app (.var 0) (.var 1) (.var 2)) (.mem' (.var 0) (.var 3))))
  refine h'.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun p ↦ ?_, fun h ↦ ?_⟩
  · rw [mem_cond_iff F (hρ 0)]
    exact ⟨fun hp ↦ ⟨trans (hρ 2) hp, h.1 p hp⟩, fun hp ↦ h.2 p hp.1 hp.2⟩
  · refine ⟨fun p hp ↦ ?_, fun p hp h' ↦ ?_⟩
    · rw [h, mem_cond_iff F (hρ 0)] at hp
      exact hp.2
    · rw [h, mem_cond_iff F (hρ 0)]
      exact ⟨hp, h'⟩

private theorem le_iff (hC : C ∈ M) (hq : q ∈ M) (hp : p ∈ M) : (F.data C hC).Le q p ↔
    ∀ i ∈ M, ∀ e ∈ M, ZFSet.pair i e ∈ p → ∃ e' ∈ M, ZFSet.pair i e' ∈ q ∧ i ∈ F.κ ∧
      ZFSet.pair i (ZFSet.pair (zfNat 1) (ZFSet.pair (restrict q i) (ZFSet.pair e' e))) ∈ C := by
  constructor
  · intro h i _ e _ hie
    obtain ⟨e', he', hr⟩ := h i e hie
    exact ⟨e', (of_pair_mem (trans hq he')).2, he', F.mem_part.mp hr⟩
  · intro h i e hie
    have h' := of_pair_mem (trans hp hie)
    obtain ⟨e', -, he', hr⟩ := h i h'.1 e h'.2 hie
    exact ⟨e', he', F.mem_part.mpr hr⟩

theorem definable_ord : Definable3 M fun C j y ↦ y = F.ord C j := by
  have hκ := F.κ_mem
  have h1 := nat_mem (M := M) 1
  have hP := F.definable_cond
  have h : Definable3 M fun C j y ↦ ∃ P ∈ M, P = F.cond C j ∧
      (∀ z ∈ y, ∃ q ∈ P, ∃ p ∈ P, z = ZFSet.pair q p) ∧ ∀ q ∈ P, ∀ p ∈ P, ZFSet.pair q p ∈ y ↔
        ∀ i ∈ M, ∀ e ∈ M, ZFSet.pair i e ∈ p → ∃ e' ∈ M, ZFSet.pair i e' ∈ q ∧ i ∈ F.κ ∧
          ZFSet.pair i (ZFSet.pair (zfNat 1) (ZFSet.pair (restrict q i)
            (ZFSet.pair e' e))) ∈ C := by
    zfdef [hP]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hPM := F.cond_mem (hρ 0) (hρ 1)
  constructor
  · rintro ⟨P, -, rfl, h₁, h₂⟩
    refine ext_pairs (fun z hz ↦ ?_) (fun z hz ↦ ?_) fun q p ↦ ?_
    · obtain ⟨q, -, p, -, h⟩ := h₁ z hz
      exact ⟨q, p, h⟩
    · rw [ord, dite_eq_left (hρ 0)] at hz
      obtain ⟨q, -, p, -, h, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨q, p, h⟩
    · rw [mem_ord F (hρ 0)]
      constructor
      · intro hz
        obtain ⟨q', hq, p', hp, he⟩ := h₁ _ hz
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hq, hp, (le_iff F (hρ 0) (trans hPM hq) (trans hPM hp)).mpr ((h₂ q hq p hp).mp hz)⟩
      · rintro ⟨hq, hp, h⟩
        exact (h₂ q hq p hp).mpr ((le_iff F (hρ 0) (trans hPM hq) (trans hPM hp)).mp h)
  · intro h
    refine ⟨_, hPM, rfl, fun z hz ↦ ?_, fun q hq p hp ↦ ?_⟩
    · rw [h, ord, dite_eq_left (hρ 0)] at hz
      obtain ⟨q, hq, p, hp, h, -⟩ := ZFSet.mem_pairSep.mp hz
      rw [← cond_eq F (hρ 0)] at hq hp
      exact ⟨q, hq, p, hp, h⟩
    · rw [h, mem_ord F (hρ 0), ← le_iff F (hρ 0) (trans hPM hq) (trans hPM hp)]
      exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hq, hp, h⟩⟩

/-! ### Codes of stages -/

/-- The set `v` codes the names for trees guided by the ultrafilter named by `K`. -/
@[expose] def CodesTrees (M : Set ZFSet.{u}) (P le K v : ZFSet.{u}) : Prop :=
  ∀ x ∈ M, x ∈ v ↔ (∃ e ∈ M, x = ZFSet.pair (zfNat 0) e ∧ Entry M P le K e) ∨
    (∃ p ∈ M, ∃ e' ∈ M, ∃ e ∈ M, x = ZFSet.pair (zfNat 1) (ZFSet.pair p (ZFSet.pair e' e)) ∧
      EntryLe M P le K p e' e) ∨ x = ZFSet.pair (zfNat 2) K

/-- The set `v` codes the stage which consists of letters. -/
@[expose] def CodesLetters (M : Set ZFSet.{u}) (P v : ZFSet.{u}) : Prop :=
  ∀ x ∈ M, x ∈ v ↔ (∃ g ∈ FS.{u}, x = ZFSet.pair (zfNat 0) (ZFSet.pair g ∅)) ∨
    ∃ p ∈ P, ∃ g ∈ FS.{u}, x = ZFSet.pair (zfNat 1)
      (ZFSet.pair p (ZFSet.pair (ZFSet.pair g ∅) (ZFSet.pair g ∅)))

/-- The set `v` codes the poset with the set `Q` of conditions and the order `l`. -/
@[expose] def CodesPoset (M : Set ZFSet.{u}) (Q l P v : ZFSet.{u}) : Prop :=
  ∀ x ∈ M, x ∈ v ↔ (∃ z ∈ Q, x = ZFSet.pair (zfNat 0) z) ∨
    ∃ p ∈ P, ∃ z' ∈ Q, ∃ z ∈ Q, x = ZFSet.pair (zfNat 1) (ZFSet.pair p (ZFSet.pair z' z)) ∧
      ZFSet.pair z' z ∈ l

/-- The set `K` consists of pairs of a name for a set of natural numbers and a condition. -/
@[expose] def IsNice (M : Set ZFSet.{u}) (P K : ZFSet.{u}) : Prop :=
  ∀ z ∈ K, ∃ a ∈ M, ∃ p ∈ P, z = ZFSet.pair a p ∧ ∀ w ∈ a, ∃ n ∈ ZFSet.omega.{u}, ∃ r ∈ P,
    w = ZFSet.pair n r

/-- The set `K` names an ultrafilter over the poset `P`, and it is suitable for the stage `j`. -/
@[expose] def IsChoice (M : Set ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (j P le K : ZFSet.{u}) : Prop :=
  IsNice M P K ∧ UltraName M P le K ∧ R j (ZFSet.pair P le) K

/-- The set `v` codes the stage `j` over the poset `P`. -/
@[expose] def CodesStage (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (j P le v : ZFSet.{u}) :
    Prop :=
  (j ∈ F.b ∧ CodesPoset M F.Z.P F.Z.le P v) ∨ (j ∉ F.b ∧
    ((∃ K ∈ M, IsChoice M R j P le K ∧ CodesTrees M P le K v) ∨
      (¬ ∃ K ∈ M, IsChoice M R j P le K) ∧ CodesLetters M P v))

/-- The set `v` codes the stage `j` after the stages coded by `C`. -/
@[expose] def Step (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (j C v : ZFSet.{u}) : Prop :=
  F.CodesStage R j (F.cond C j) (F.ord C j) v

theorem definable_step {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 M R) :
    Definable3 M (F.Step R) := by
  have hb := F.b_mem
  have hZ := F.Z.P_mem
  have hl := F.Z.le_mem
  have h0 := nat_mem (M := M) 0
  have h1 := nat_mem (M := M) 1
  have h2 := nat_mem (M := M) 2
  have hF : FS.{u} ∈ M := FS_mem
  have he := empty_mem M
  have ha : DefinablePred M fun ρ ↦ CodesPoset M F.Z.P F.Z.le (ρ 1) (ρ 3) := by
    unfold CodesPoset
    zfdef
  have hc : DefinablePred M fun ρ ↦ CodesLetters M (ρ 1) (ρ 3) := by
    unfold CodesLetters
    zfdef
  have hi : DefinablePred M fun ρ ↦ IsChoice M R (ρ 1) (ρ 2) (ρ 3) (ρ 0) := by
    unfold IsChoice IsNice
    zfdef [hR, definable_ultraName]
  have ht : DefinablePred M fun ρ ↦ CodesTrees M (ρ 2) (ρ 3) (ρ 0) (ρ 4) := by
    unfold CodesTrees
    refine .all' (.iff (.mem' (.var 0) (.var 5)) (.or (.ex' (.and (.eq' (.var 1) (.pair (.const h0)
      (.var 0))) (definable_entry 4 5 2 0))) (.or (.ex' (.ex' (.ex' (.and (.eq' (.var 3)
        (.pair (.const h1) (.pair (.var 2) (.pair (.var 1) (.var 0)))))
          (definable_entryLe 6 7 4 2 1 0))))) (.eq' (.var 0) (.pair (.const h2) (.var 1))))))
  have hs : DefinablePred M fun ρ ↦ F.CodesStage R (ρ 0) (ρ 1) (ρ 2) (ρ 3) :=
    .or (.and (.mem' (.var 0) (.const hb)) ha) (.and (.not (.mem' (.var 0) (.const hb)))
      (.or (.ex' (.and hi ht)) (.and (.not (.ex' hi)) hc)))
  have h : Definable3 M fun j C v ↦ ∃ P ∈ M, ∃ le ∈ M, P = F.cond C j ∧ le = F.ord C j ∧
      F.CodesStage R j P le v := by
    refine .ex' (.ex' (.and (F.definable_cond.app (.var 3) (.var 2) (.var 1))
      (.and (F.definable_ord.app (.var 3) (.var 2) (.var 0)) ?_)))
    exact hs.reindex fun | 0 => 2 | 1 => 1 | 2 => 0 | n + 3 => n + 4
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨P, _, le, _, hP, hl, h⟩ ↦ by subst hP hl; exact h,
    fun h ↦ ⟨_, F.cond_mem (hρ 1) (hρ 0), _, F.ord_mem (hρ 1) (hρ 0), rfl, rfl, h⟩⟩

/-! ### Bounds for the codes -/

/-- A set which contains all entries over the set `P` of conditions. -/
noncomputable def entries (P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod FS (powersetIn M (ZFSet.prod (ZFSet.prod FS ZFSet.omega) P)) ∪ F.Z.P

/-- A set which contains all elements of codes of stages over the set `P` of conditions. -/
noncomputable def bound (P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega ((F.entries P ∪ ZFSet.prod P (ZFSet.prod (F.entries P) (F.entries P))) ∪
    powersetIn M (ZFSet.prod (powersetIn M (ZFSet.prod ZFSet.omega P)) P))

theorem entries_mem (hP : P ∈ M) : F.entries P ∈ M :=
  union_mem (prod_mem FS_mem (powersetIn_mem (prod_mem (prod_mem FS_mem omega_mem) hP))) F.Z.P_mem

theorem bound_mem (hP : P ∈ M) : F.bound P ∈ M :=
  have h := F.entries_mem hP
  prod_mem omega_mem (union_mem (union_mem h (prod_mem hP (prod_mem h h)))
    (powersetIn_mem (prod_mem (powersetIn_mem (prod_mem omega_mem hP)) hP)))

/-- A set, depending on `j` and `C`, which contains all codes of the stage `j`. -/
noncomputable def codes (j C : ZFSet.{u}) : ZFSet.{u} := powersetIn M (F.bound (F.cond C j))

theorem codes_mem (hj : j ∈ M) (hC : C ∈ M) : F.codes j C ∈ M :=
  powersetIn_mem (F.bound_mem (F.cond_mem hC hj))

theorem definable_codes : Definable3 M fun j C y ↦ y = F.codes j C := by
  have hF : FS.{u} ∈ M := FS_mem
  have hω := omega_mem (M := M)
  have he {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) :
      DefTerm M fun ρ ↦ F.entries (t ρ) := EightModels.DefTerm.union (EightModels.DefTerm.prod
    (.const hF) (EightModels.DefTerm.powersetIn (EightModels.DefTerm.prod
      (.const (prod_mem hF hω)) ht))) (.const F.Z.P_mem)
  have hP : DefTerm M fun ρ ↦ F.cond (ρ 1) (ρ 0) := .app2 (F := F.cond)
    (F.definable_cond.reindex fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 3)
    (fun _ hC _ hj ↦ F.cond_mem hC hj) (.var 1) (.var 0)
  have h : DefTerm M fun ρ ↦ F.codes (ρ 0) (ρ 1) := by
    unfold codes bound
    repeat' first
      | exact .const hω
      | exact hP
      | exact he hP
      | refine EightModels.DefTerm.powersetIn ?_
      | refine EightModels.DefTerm.prod ?_ ?_
      | refine EightModels.DefTerm.union ?_ ?_
  exact .eq' (.var 2) h

private theorem exists_code {Φ : ZFSet.{u} → Prop} (hP : P ∈ M) (hΦ : Definable1 M Φ)
    (h : ∀ x ∈ M, Φ x → x ∈ F.bound P) :
    ∃ v ∈ powersetIn M (F.bound P), ∀ x ∈ M, x ∈ v ↔ Φ x :=
  ⟨ZFSet.sep Φ (F.bound P), (mem_powersetIn (F.bound_mem hP)).mpr
    ⟨sep_mem_of_definable hΦ (F.bound_mem hP), ZFSet.sep_subset⟩,
    fun x hx ↦ ZFSet.mem_sep.trans ⟨fun h ↦ h.2, fun h' ↦ ⟨h x hx h', h'⟩⟩⟩

/-- Every stage has a code. -/
theorem exists_codesStage (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (hP : P ∈ M)
    (hl : le ∈ M) : ∃ v ∈ powersetIn M (F.bound P), F.CodesStage R j P le v := by
  have hZ := F.Z.P_mem
  have hZl := F.Z.le_mem
  have h0 := nat_mem (M := M) 0
  have h1 := nat_mem (M := M) 1
  have h2 := nat_mem (M := M) 2
  have hF : FS.{u} ∈ M := FS_mem
  have he := empty_mem M
  have hω := omega_mem (M := M)
  have hin {n : ℕ} {y : ZFSet.{u}} (h : y ∈ F.entries P ∨
      y ∈ ZFSet.prod P (ZFSet.prod (F.entries P) (F.entries P)) ∨
        y ∈ powersetIn M (ZFSet.prod (powersetIn M (ZFSet.prod ZFSet.omega P)) P)) :
      ZFSet.pair (zfNat n) y ∈ F.bound P := by
    refine ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, ?_⟩
    rw [ZFSet.mem_union, ZFSet.mem_union]
    tauto
  by_cases hj : j ∈ F.b
  · obtain ⟨v, hv, h⟩ := F.exists_code (P := P) hP (Φ := fun x ↦
      (∃ z ∈ F.Z.P, x = ZFSet.pair (zfNat 0) z) ∨ ∃ p ∈ P, ∃ z' ∈ F.Z.P, ∃ z ∈ F.Z.P,
        x = ZFSet.pair (zfNat 1) (ZFSet.pair p (ZFSet.pair z' z)) ∧ ZFSet.pair z' z ∈ F.Z.le)
      (by zfdef) (by
        rintro x - (⟨z, hz, rfl⟩ | ⟨p, hp, z', hz', z, hz, rfl, -⟩)
        · exact hin (.inl (ZFSet.mem_union.mpr (.inr hz)))
        · exact hin (.inr (.inl (ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_union.mpr (.inr hz'), ZFSet.mem_union.mpr (.inr hz)⟩⟩))))
    exact ⟨v, hv, .inl ⟨hj, h⟩⟩
  · by_cases hK : ∃ K ∈ M, IsChoice M R j P le K
    · obtain ⟨K, hK, hc⟩ := hK
      have hent := definable1_entry hP hl hK
      have hrel := definable3_entryLe hP hl hK
      have hE {e : ZFSet.{u}} (h : Entry M P le K e) : e ∈ F.entries P := by
        obtain ⟨s, hs, x, hx, rfl, h, -⟩ := h
        exact ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hs, (mem_powersetIn (prod_mem
          (prod_mem hF hω) hP)).mpr ⟨hx, fun z hz ↦ ZFSet.mem_prod.mpr (h z hz)⟩⟩))
      obtain ⟨v, hv, h⟩ := F.exists_code (P := P) hP (Φ := fun x ↦
        (∃ e ∈ M, x = ZFSet.pair (zfNat 0) e ∧ Entry M P le K e) ∨ (∃ p ∈ M, ∃ e' ∈ M, ∃ e ∈ M,
          x = ZFSet.pair (zfNat 1) (ZFSet.pair p (ZFSet.pair e' e)) ∧ EntryLe M P le K p e' e) ∨
            x = ZFSet.pair (zfNat 2) K) (by zfdef [hent, hrel]) (by
          rintro x - (⟨e, -, rfl, h⟩ | ⟨p, -, e', -, e, -, rfl, h⟩ | rfl)
          · exact hin (.inl (hE h))
          · exact hin (.inr (.inl (ZFSet.pair_mem_prod.mpr ⟨h.1, ZFSet.pair_mem_prod.mpr
              ⟨hE h.2.1, hE h.2.2.1⟩⟩)))
          · have hq := prod_mem hω hP
            refine hin (.inr (.inr ((mem_powersetIn (prod_mem (powersetIn_mem hq) hP)).mpr
              ⟨hK, fun z hz ↦ ?_⟩)))
            obtain ⟨a, ha, p, hp, rfl, h⟩ := hc.1 z hz
            exact ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hq).mpr
              ⟨ha, fun w hw ↦ ZFSet.mem_prod.mpr (h w hw)⟩, hp⟩)
      exact ⟨v, hv, .inr ⟨hj, .inl ⟨K, hK, hc, h⟩⟩⟩
    · have hE {g : ZFSet.{u}} (h : g ∈ FS.{u}) : ZFSet.pair g ∅ ∈ F.entries P :=
        ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨h, (mem_powersetIn (prod_mem
          (prod_mem hF hω) hP)).mpr ⟨he, ZFSet.empty_subset _⟩⟩))
      obtain ⟨v, hv, h⟩ := F.exists_code (P := P) hP (Φ := fun x ↦
        (∃ g ∈ FS.{u}, x = ZFSet.pair (zfNat 0) (ZFSet.pair g ∅)) ∨ ∃ p ∈ P, ∃ g ∈ FS.{u},
          x = ZFSet.pair (zfNat 1) (ZFSet.pair p (ZFSet.pair (ZFSet.pair g ∅) (ZFSet.pair g ∅))))
        (by zfdef) (by
          rintro x - (⟨g, hg, rfl⟩ | ⟨p, hp, g, hg, rfl⟩)
          · exact hin (.inl (hE hg))
          · exact hin (.inr (.inl (ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr
              ⟨hE hg, hE hg⟩⟩))))
      exact ⟨v, hv, .inr ⟨hj, .inr ⟨hK, h⟩⟩⟩

/-- Every stage has a code in the set given by the operation `codes`. -/
theorem exists_step (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (hj : j ∈ M) (hC : C ∈ M) :
    ∃ v ∈ F.codes j C, F.Step R j C v :=
  F.exists_codesStage R (F.cond_mem hC hj) (F.ord_mem hC hj)

end Frame

end TopologyByExample.Forcing.EightModels

end
