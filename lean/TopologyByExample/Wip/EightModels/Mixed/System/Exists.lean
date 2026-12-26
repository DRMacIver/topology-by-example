/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Definable
import TopologyByExample.Wip.EightModels.Iteration.Recursion

/-!
# Existence of mixed iterations

We prove that every chain of posets with definable iterands has a mixed iteration, by recursion on
the stages inside the model.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

namespace Frame

variable {M : CTM.{u}} (F : Frame M) {C D i a a' h h' q ξ θ y ρ z : ZFSet.{u}}

/-! ### One stage -/

/-- A set which contains the contents of all new tails. -/
private def contents (C ξ : ZFSet.{u}) : ZFSet.{u} :=
  powersetIn M.carrier (ZFSet.prod ξ (ZFSet.prod (insert ∅ (ran (ran C))) F.P.P)) ∪
    ZFSet.prod (tails C ξ) (F.qB C ξ)

/-- A set which contains all new tails. -/
private def bigTails (C ξ : ZFSet.{u}) : ZFSet.{u} :=
  powersetIn M.carrier (ZFSet.prod {F.κ} (ZFSet.prod {ξ} (F.contents C ξ)))

/-- The set of tails born at the stage `ξ` or before. -/
private def Upto (C ξ h : ZFSet.{u}) : Prop := InH C ξ h ∨ F.Born C ξ h

/-- The elements of the section of the code at the stage `ξ`. -/
private def Sect (C ξ z : ZFSet.{u}) : Prop :=
  (∃ h ∈ M.carrier, z = ZFSet.pair ∅ h ∧ F.Born C ξ h) ∨
  ∃ q ∈ M.carrier, ∃ h' ∈ M.carrier, ∃ h ∈ M.carrier,
    z = ZFSet.pair {∅} (ZFSet.pair q (ZFSet.pair h' h)) ∧ F.Pre ξ q ∧ F.Upto C ξ h' ∧
      F.Upto C ξ h ∧ ¬(InH C ξ h' ∧ InH C ξ h) ∧ F.Rel C ξ q h' h

/-- A set which contains the section of the code. -/
private def bound (C ξ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod {∅} (F.bigTails C ξ) ∪ ZFSet.prod {{∅}} (ZFSet.prod F.P.P
    (ZFSet.prod (tails C ξ ∪ F.bigTails C ξ) (tails C ξ ∪ F.bigTails C ξ)))

/-- The section of the code at the stage `ξ`. -/
private def sect (C ξ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (F.Sect C ξ) (F.bound C ξ)

variable {F}

private theorem qB_mem (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier) : F.qB C ξ ∈ M.carrier :=
  F.S.stageB_mem _ _ _ hξ (conds_mem hC hξ hξ) (leSet_mem hC hξ hξ)

private theorem contents_mem (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier) :
    ZFSet.prod ξ (ZFSet.prod (insert ∅ (ran (ran C))) F.P.P) ∈ M.carrier ∧
      F.contents C ξ ∈ M.carrier := by
  have ht := tails_mem hC hξ
  have h := prod_mem hξ (prod_mem (insert_mem (empty_mem _) (ran_mem (ran_mem hC))) F.P.P_mem)
  exact ⟨h, union_mem (powersetIn_mem h) (prod_mem ht (qB_mem hC hξ))⟩

private theorem bigTails_mem (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier) :
    ZFSet.prod {F.κ} (ZFSet.prod {ξ} (F.contents C ξ)) ∈ M.carrier ∧
      F.bigTails C ξ ∈ M.carrier := by
  have h := prod_mem (singleton_mem F.κ_mem)
    (prod_mem (singleton_mem hξ) (contents_mem (F := F) hC hξ).2)
  exact ⟨h, powersetIn_mem h⟩

private theorem Born.mem_bigTails (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier)
    (h : F.Born C ξ a) : a ∈ F.bigTails C ξ := by
  obtain ⟨y, rfl, h⟩ := h
  have hy : y ∈ F.contents C ξ := by
    rcases h with ⟨-, h⟩ | ⟨-, -, h₀, ρ, rfl, hh₀, hρ, -⟩
    · refine ZFSet.mem_union.mpr (.inl ((mem_powersetIn (contents_mem hC hξ).1).mpr
        ⟨h.mem, fun z hz ↦ ?_⟩))
      obtain ⟨θ, h₁, q, rfl, hθ, hh₁, hq⟩ := h.sub z hz
      refine ZFSet.pair_mem_prod.mpr ⟨hθ.1, ZFSet.pair_mem_prod.mpr ⟨?_, hq.1⟩⟩
      exact ZFSet.mem_insert_iff.mpr (hh₁.imp id fun ⟨η, _, h⟩ ↦
        mem_ran.mpr ⟨_, mem_ran.mpr ⟨_, h⟩⟩)
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨mem_tails.mpr hh₀, hρ⟩))
  have hyM := trans (contents_mem hC hξ).2 hy
  refine (mem_powersetIn (bigTails_mem hC hξ).1).mpr ⟨elt_mem hξ hyM, fun z hz ↦ ?_⟩
  rw [ZFSet.mem_singleton.mp hz]
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hy⟩⟩

private theorem Sect.mem_bound (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier) (h : F.Sect C ξ z) :
    z ∈ F.bound C ξ := by
  have hu {h : ZFSet.{u}} (hh : F.Upto C ξ h) : h ∈ tails C ξ ∪ F.bigTails C ξ :=
    ZFSet.mem_union.mpr (hh.imp mem_tails.mpr (Born.mem_bigTails hC hξ))
  rcases h with ⟨h, -, rfl, hb⟩ | ⟨q, -, h', -, h, -, rfl, hq, hh', hh, -⟩
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_singleton.mpr rfl, hb.mem_bigTails hC hξ⟩))
  · exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
      ZFSet.pair_mem_prod.mpr ⟨hq.1, ZFSet.pair_mem_prod.mpr ⟨hu hh', hu hh⟩⟩⟩))

private theorem mem_sect (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier) :
    z ∈ F.sect C ξ ↔ F.Sect C ξ z := by
  rw [sect, ZFSet.mem_sep]
  exact and_iff_right_of_imp fun h ↦ h.mem_bound hC hξ

private theorem definable_upto {t s a : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (ha : DefTerm M.carrier a) :
    DefinablePred M.carrier fun ρ ↦ F.Upto (t ρ) (s ρ) (a ρ) :=
  .or (definable_inH.app ht hs ha) (definable_born ht hs ha)

private theorem definable_sect {t s a : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (ha : DefTerm M.carrier a) :
    DefinablePred M.carrier fun ρ ↦ F.Sect (t ρ) (s ρ) (a ρ) := by
  have he := DefTerm.const (empty_mem M.carrier)
  have he' := DefTerm.const (singleton_mem (empty_mem M.carrier))
  have ht' := ht.shift.shift.shift
  have hs' := hs.shift.shift.shift
  refine .or (.ex' (.and (.eq' ha.shift (.pair he (.var 0)))
    (definable_born ht.shift hs.shift (.var 0)))) (.ex' (.ex' (.ex' (.and ?_ (.and ?_
      (.and ?_ (.and ?_ (.and (.not (.and ?_ ?_)) ?_))))))))
  · exact .eq' ha.shift.shift.shift (.pair he' (.pair (.var 2) (.pair (.var 1) (.var 0))))
  · exact definable_pre hs' (.var 2)
  · exact definable_upto ht' hs' (.var 1)
  · exact definable_upto ht' hs' (.var 0)
  · exact definable_inH.app ht' hs' (.var 1)
  · exact definable_inH.app ht' hs' (.var 0)
  · exact definable_rel ht' hs' (.var 2) (.var 1) (.var 0)

private theorem sect_mem (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier) : F.sect C ξ ∈ M.carrier := by
  have he := singleton_mem (empty_mem M.carrier)
  have hb := (bigTails_mem (F := F) hC hξ).2
  have hu := union_mem (tails_mem hC hξ) hb
  have h : Definable1 M.carrier fun z ↦ F.Sect C ξ z :=
    definable_sect (.const hC) (.const hξ) (.var 0)
  exact sep_mem_of_definable h (union_mem (prod_mem he hb)
    (prod_mem (singleton_mem he) (prod_mem F.P.P_mem (prod_mem hu hu))))

/-! ### Dependence on earlier stages -/

private theorem inH_congr (h : ∀ η ∈ i, ∀ v, ZFSet.pair η v ∈ C ↔ ZFSet.pair η v ∈ D) :
    InH C i a ↔ InH D i a :=
  or_congr_right (exists_congr fun η ↦ and_congr_right fun hη ↦ h η hη _)

/-- The codes `C` and `D` have the same part below `ξ`, and comparisons at later stages do not
concern the tails born before `ξ`. -/
structure SameBelow (F : Frame M) (C D ξ : ZFSet.{u}) : Prop where
  ord : ZFSet.IsOrdinal ξ
  same : ∀ η ∈ ξ, ∀ v, ZFSet.pair η v ∈ C ↔ ZFSet.pair η v ∈ D
  hLe : ∀ q h' h, InH C ξ h' → InH C ξ h → (F.HLe C q h' h ↔ F.HLe D q h' h)

/-- All tails before `ξ` have the form of a tail with a stage before `ξ`. -/
private def Tails (F : Frame M) (C ξ : ZFSet.{u}) : Prop :=
  ∀ h, InH C ξ h → h = ∅ ∨ ∃ η ∈ ξ, ∃ y, h = F.elt η y

private theorem Tails.isTail (ht : F.Tails C ξ) (hh : InH C ξ h) : F.IsTail h :=
  (ht h hh).imp id fun ⟨η, _, y, h⟩ ↦ ⟨η, y, h⟩

namespace SameBelow

variable (hA : F.SameBelow C D ξ)

include hA

private theorem inH (hi : i ⊆ ξ) : InH C i a ↔ InH D i a := inH_congr fun η hη ↦ hA.same η (hi hη)

private theorem tails_eq : tails C ξ = tails D ξ := by
  ext z
  rw [mem_tails, mem_tails, hA.inH fun _ ↦ id]

private theorem conds_eq : F.conds C ξ ξ = F.conds D ξ ξ := by rw [conds, conds, hA.tails_eq]

private theorem leSet_eq (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier)
    (ht : F.Tails C ξ) : F.leSet C ξ ξ = F.leSet D ξ ξ := by
  have h {c' c : ZFSet.{u}} (hc' : c' ∈ F.conds C ξ ξ) (hc : c ∈ F.conds C ξ ξ) :
      F.CLe C c' c ↔ F.CLe D c' c := by
    obtain ⟨q', h', hq', hh', rfl⟩ := (mem_conds hC hξ).mp hc'
    obtain ⟨q, h, hq, hh, rfl⟩ := (mem_conds hC hξ).mp hc
    rw [cle_union hq'.1 (ht.isTail hh') hq.1 (ht.isTail hh),
      cle_union hq'.1 (ht.isTail hh') hq.1 (ht.isTail hh), hA.hLe _ _ _ hh' hh]
  ext z
  rw [leSet, leSet, ZFSet.mem_sep, ZFSet.mem_sep, hA.conds_eq.symm]
  refine and_congr_right fun _ ↦ exists_congr fun c' ↦ and_congr_right fun hc' ↦
    exists_congr fun c ↦ and_congr_right fun hc ↦ and_congr_right fun _ ↦ h hc' hc

private theorem isThread (h : F.IsThread C ξ y) : F.IsThread D ξ y := by
  have hs {θ : ZFSet.{u}} (hθ : F.Cut ξ θ) : θ ⊆ ξ := hA.ord.isTransitive _ hθ.1
  have hin {θ h₁ q : ZFSet.{u}} (hz : ZFSet.pair θ (ZFSet.pair h₁ q) ∈ y) :
      F.Cut ξ θ ∧ InH C θ h₁ := by
    obtain ⟨θ', k, s, he, h₁, h₂, -⟩ := h.sub _ hz
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨h₁, h₂⟩
  refine ⟨h.mem, fun z hz ↦ ?_, fun θ h₁ q h' q' hz hh' hq' hq hle ↦ ?_,
    fun θ h₁ q θ' hz hθ hθ' ↦ ?_, h.full, ?_⟩
  · obtain ⟨θ, h₁, q, rfl, hθ, hh, hq⟩ := h.sub z hz
    exact ⟨θ, h₁, q, rfl, hθ, (hA.inH (hs hθ)).mp hh, hq⟩
  · obtain ⟨hθ, hh⟩ := hin hz
    have hh'' := (hA.inH (hs hθ)).mpr hh'
    exact h.down θ h₁ q h' q' hz hh'' hq' hq
      ((hA.hLe _ _ _ (hh''.mono (hs hθ)) (hh.mono (hs hθ))).mpr hle)
  · obtain ⟨hθ₁, hh⟩ := hin hz
    obtain ⟨h', q', hz', hq, hle⟩ := h.up θ h₁ q θ' hz hθ hθ'
    exact ⟨h', q', hz', hq, (hA.hLe _ _ _ ((hin hz').2.mono (hs hθ')) (hh.mono (hs hθ₁))).mp hle⟩
  · obtain ⟨ν, hν, hb⟩ := h.back
    refine ⟨ν, hν, fun θ θ' hθ hνθ hθθ' h₁ q h' q' hh hq hz h₆ h₇ ↦ ?_⟩
    have hh₁ := (hA.inH (hs hθ)).mpr hh
    obtain ⟨hθ₁, hh'⟩ := hin hz
    obtain ⟨k, p, hz', h₈, h₉⟩ := hb θ θ' hθ hνθ hθθ' h₁ q h' q' hh₁ hq hz h₆
      ((hA.hLe _ _ _ (hh'.mono (hs hθ₁)) (hh₁.mono (hs hθ))).mpr h₇)
    exact ⟨k, p, hz', h₈, (hA.hLe _ _ _ ((hin hz').2.mono (hs hθ)) (hh₁.mono (hs hθ))).mp h₉⟩

private theorem symm : F.SameBelow D C ξ :=
  ⟨hA.ord, fun η hη v ↦ (hA.same η hη v).symm, fun q h' h hh' hh ↦
    (hA.hLe q h' h ((hA.inH fun _ ↦ id).mpr hh') ((hA.inH fun _ ↦ id).mpr hh)).symm⟩

private theorem born_iff (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier)
    (ht : F.Tails C ξ) : F.Born C ξ a ↔ F.Born D ξ a := by
  refine exists_congr fun y ↦ and_congr_right fun _ ↦ or_congr
    (and_congr_right fun _ ↦ ⟨hA.isThread, hA.symm.isThread⟩) (and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ?_)
  simp only [StepTail, Frc, qB, qP, hA.conds_eq, hA.leSet_eq hC hξ ht, hA.inH fun _ ↦ id]

private theorem rel (hξ : ξ ∈ M.carrier) (hC : C ∈ M.carrier) (ht : F.Tails C ξ)
    (hh' : F.Upto C ξ h') (hh : F.Upto C ξ h) (hr : F.Rel C ξ q h' h) : F.Rel D ξ q h' h := by
  have hcase {h : ZFSet.{u}} (hh : F.Upto C ξ h) : InH C ξ h ∨ ∃ y, h = F.elt ξ y :=
    hh.imp id fun ⟨y, hy, _⟩ ↦ ⟨y, hy⟩
  refine hr.imp (fun ⟨hZ, η, hη, h₁⟩ ↦ ⟨hZ, η, hη, fun θ hθ hηθ a s ha hs hsq h₂ ↦ ?_⟩)
    fun ⟨hZ, a', σ', a, σ, hv', hv, hle, hf⟩ ↦ ⟨hZ, a', σ', a, σ, ?_⟩
  · have hθs := hA.ord.isTransitive _ hθ.1
    have ha' := (hA.inH hθs).mpr ha
    have key {h : ZFSet.{u}} (hh : F.Upto C ξ h) : F.InV C ξ h θ a s ↔ F.InV D ξ h θ a s := by
      refine or_congr_right (and_congr_right fun hn ↦ hA.hLe _ _ _ (ha'.mono hθs) ?_)
      exact (hcase hh).resolve_right fun ⟨y, hy⟩ ↦ hn y hy
    exact (key hh).mp (h₁ θ hθ hηθ a s ha' hs hsq ((key hh').mpr h₂))
  · have hin {h a σ : ZFSet.{u}} (hh : F.Upto C ξ h) (hv : F.View C ξ h a σ) : InH C ξ a := by
      rcases hv with rfl | ⟨hn, rfl, -⟩
      · rcases hh with hh | ⟨y, he, ⟨hZ', -⟩ | ⟨-, -, a₂, σ₂, rfl, ha₂, -⟩⟩
        · rcases ht _ hh with h | ⟨η, hη, y, h⟩
          · exact (elt_ne_empty h).elim
          · exact (ZFSet.mem_irrefl _ ((elt_inj.mp h).1 ▸ hη)).elim
        · exact (hZ hZ').elim
        · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (elt_inj.mp he).2
          exact ha₂
      · exact (hcase hh).resolve_right fun ⟨y, hy⟩ ↦ hn y hy
    have h1 : F.qOne D ξ = F.qOne C ξ := by
      rw [qOne, qOne, hA.conds_eq, hA.leSet_eq hC hξ ht]
    have h2 : F.qLe D ξ = F.qLe C ξ := by rw [qLe, qLe, hA.conds_eq, hA.leSet_eq hC hξ ht]
    refine ⟨?_, ?_, (hA.hLe _ _ _ (hin hh' hv') (hin hh hv)).mp hle, ?_⟩
    · rwa [View, h1]
    · rwa [View, h1]
    · rwa [Frc, h2, ← hA.conds_eq, ← hA.leSet_eq hC hξ ht]

end SameBelow

/-! ### Recursion -/

private theorem pair_empty_ne {x y : ZFSet.{u}} :
    ZFSet.pair ∅ x ≠ ZFSet.pair ({∅} : ZFSet.{u}) y := fun h ↦ by
  have h' : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  rw [← (ZFSet.pair_inj.mp h).1] at h'
  exact ZFSet.notMem_empty _ h'

private theorem sect_born (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier) :
    F.Sect C ξ (ZFSet.pair ∅ h) ↔ F.Born C ξ h := by
  constructor
  · rintro (⟨h', -, he, hb⟩ | ⟨q, -, h', -, h, -, he, -⟩)
    · exact (ZFSet.pair_inj.mp he).2 ▸ hb
    · exact (pair_empty_ne he).elim
  · exact fun hb ↦ .inl ⟨h, trans (bigTails_mem hC hξ).2 (hb.mem_bigTails hC hξ), rfl, hb⟩

private theorem sect_rel (hC : C ∈ M.carrier) (hξ : ξ ∈ M.carrier) :
    F.Sect C ξ (ZFSet.pair {∅} (ZFSet.pair q (ZFSet.pair h' h))) ↔ F.Pre ξ q ∧ F.Upto C ξ h' ∧
      F.Upto C ξ h ∧ ¬(InH C ξ h' ∧ InH C ξ h) ∧ F.Rel C ξ q h' h := by
  constructor
  · rintro (⟨h', -, he, hb⟩ | ⟨q', -, a', -, a, -, he, h⟩)
    · exact (pair_empty_ne he.symm).elim
    · obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact h
  · intro h
    have hm {h : ZFSet.{u}} (hh : F.Upto C ξ h) : h ∈ M.carrier := hh.elim (·.mem hC)
      fun hb ↦ trans (bigTails_mem hC hξ).2 (hb.mem_bigTails hC hξ)
    exact .inr ⟨q, trans F.P.P_mem h.1.1, h', hm h.2.1, _, hm h.2.2.1, rfl, h⟩

/-- **Every frame has a mixed iteration.** -/
theorem exists_isSystem (F : Frame M) : ∃ C, F.IsSystem C := by
  have hd : Definable3 M.carrier fun j C y ↦ y = F.sect C j := by
    have ht : DefTerm M.carrier fun ρ ↦ F.sect (ρ 1) (ρ 0) := by
      refine defTerm_of_mem (fun ρ hρ ↦ sect_mem (hρ 1) (hρ 0)) ?_
      exact (definable_sect (F := F) (.var 2) (.var 1) (.var 0)).of_iff fun ρ hρ ↦
        (mem_sect (hρ 2) (hρ 1)).symm
    exact (ht.graph.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hR⟩ := exists_isRecursive (S := fun j C ↦ F.sect C j) F.κ_mem F.κ_ord
    (fun j hj C hC ↦ sect_mem hC hj) hd
  have hstep {j v : ZFSet.{u}} (hj : j ∈ F.κ) :
      ZFSet.pair j v ∈ C ↔ F.Sect (restrict C j) j v := by
    have hjM := trans F.κ_mem hj
    exact (hR.step j hj v).trans (mem_sect (restrict_mem hC hjM) hjM)
  have hsame {i j η v : ZFSet.{u}} (hij : i ⊆ j) (hη : η ∈ i) :
      ZFSet.pair η v ∈ restrict C j ↔ ZFSet.pair η v ∈ C := by
    rw [pair_mem_restrict]
    exact and_iff_left (hij hη)
  have hin {i j h : ZFSet.{u}} (hij : i ⊆ j) : InH (restrict C j) i h ↔ InH C i h :=
    inH_congr fun η hη v ↦ hsame hij hη
  have hA {ξ : ZFSet.{u}} (hξ : ξ ∈ F.κ) : F.SameBelow (restrict C ξ) C ξ := by
    refine ⟨F.κ_ord.mem hξ, fun η hη v ↦ hsame (fun _ ↦ id) hη, fun q h' h hh' hh ↦
      or_congr_right (exists_congr fun η ↦ and_congr_right fun hη ↦ ?_)⟩
    by_cases hηξ : η ∈ ξ
    · exact hsame (fun _ ↦ id) hηξ
    refine iff_of_false (fun h ↦ hηξ (pair_mem_restrict.mp h).2) fun hz ↦ ?_
    have hηM := trans F.κ_mem hη
    have hs : ξ ⊆ η := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (F.κ_ord.mem hη) (F.κ_ord.mem hξ) with h | h | h
      · exact (hηξ h).elim
      · exact h ▸ fun _ ↦ id
      · exact (F.κ_ord.mem hη).isTransitive _ h
    have hk {h : ZFSet.{u}} (hh : InH (restrict C ξ) ξ h) : InH (restrict C η) η h :=
      (hin fun _ ↦ id).mpr (((hin fun _ ↦ id).mp hh).mono hs)
    exact ((sect_rel (restrict_mem hC hηM) hηM).mp ((hstep hη).mp hz)).2.2.2.1 ⟨hk hh', hk hh⟩
  have hbornD {ξ h : ZFSet.{u}} (hξ : ξ ∈ F.κ) :
      ZFSet.pair ξ (ZFSet.pair ∅ h) ∈ C ↔ F.Born (restrict C ξ) ξ h := by
    have hξM := trans F.κ_mem hξ
    rw [hstep hξ, sect_born (restrict_mem hC hξM) hξM]
  have hT {ξ : ZFSet.{u}} (hξ : ξ ∈ F.κ) : F.Tails C ξ := fun h hh ↦ hh.imp id fun ⟨η, hη, h⟩ ↦ by
    obtain ⟨y, hy, -⟩ := (hbornD (F.κ_ord.isTransitive _ hξ hη)).mp h
    exact ⟨η, hη, y, hy⟩
  have hTD {ξ : ZFSet.{u}} (hξ : ξ ∈ F.κ) : F.Tails (restrict C ξ) ξ := fun h hh ↦
    hT hξ h ((hin fun _ ↦ id).mp hh)
  have hborn {ξ h : ZFSet.{u}} (hξ : ξ ∈ F.κ) :
      F.Born (restrict C ξ) ξ h ↔ F.Born C ξ h := by
    have hξM := trans F.κ_mem hξ
    exact (hA hξ).born_iff (restrict_mem hC hξM) hξM (hTD hξ)
  refine ⟨C, hC, fun ξ hξ h ↦ (hbornD hξ).trans (hborn hξ), fun ξ hξ q h' h ↦ ?_⟩
  have hξM := trans F.κ_mem hξ
  have hCM := restrict_mem hC hξM
  have hup {h : ZFSet.{u}} : F.Upto (restrict C ξ) ξ h ↔ InH C (insert ξ ξ) h := by
    rw [inH_succ, hbornD hξ, Upto, hin fun _ ↦ id]
  have hup' {h : ZFSet.{u}} (hh : F.Upto (restrict C ξ) ξ h) : F.Upto C ξ h :=
    hh.imp (hin fun _ ↦ id).mp (hborn hξ).mp
  rw [hstep hξ, sect_rel hCM hξM]
  constructor
  · rintro ⟨h₁, h₂, h₃, h₄, h₅⟩
    refine ⟨h₁, hup.mp h₂, hup.mp h₃, fun h ↦ h₄ (h.imp (hin fun _ ↦ id).mpr (hin fun _ ↦ id).mpr),
      (hA hξ).rel hξM hCM (hTD hξ) h₂ h₃ h₅⟩
  · rintro ⟨h₁, h₂, h₃, h₄, h₅⟩
    have h₂' := hup.mpr h₂
    have h₃' := hup.mpr h₃
    exact ⟨h₁, h₂', h₃', fun h ↦ h₄ (h.imp (hin fun _ ↦ id).mp (hin fun _ ↦ id).mp),
      (hA hξ).symm.rel hξM hC (hT hξ) (hup' h₂') (hup' h₃') h₅⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
