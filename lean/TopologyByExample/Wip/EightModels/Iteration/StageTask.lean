/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Absolute
public import TopologyByExample.Wip.EightModels.Iteration.CorePoset
public import TopologyByExample.Wip.EightModels.Iteration.NameChoice
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Tasks given by formulas

The task of a stage is that a formula about the ultrafilter is forced. The formula has quantifiers
over ground sets and over the names of the sets of natural numbers in the extension, and it has a
parameter which depends on the stage. Its forcing relation does not mention a model, so the task has
the same meaning in all models which are considered.

If for every generic filter there is an ultrafilter in the extension which satisfies the formula,
then one name does the task. So no names are needed for the construction of the ultrafilters.

* `ultraFm`: the formula which says that the distinguished name gives an ultrafilter.
* `fmTask`: the task given by a formula.
* `exists_fmTask`: from ultrafilters in all extensions to one name which does the task.
* `holds_of_fmTask`: a name which does the task gives an ultrafilter with the required property.

The application follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler IndependentSplitting

namespace Fm

/-! ### Abbreviations -/

/-- All elements of the `i`-th set satisfy the formula. -/
@[expose] def all (i : ℕ) (φ : Fm) : Fm := .not (.ex i (.not φ))

/-- Implication. -/
@[expose] def imp (φ ψ : Fm) : Fm := .not (.and φ (.not ψ))

/-- Disjunction. -/
@[expose] def or (φ ψ : Fm) : Fm := .not (.and (.not φ) (.not ψ))

section

variable {G : Set ZFSet.{u}} {K : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} {φ ψ : Fm} {i j : ℕ}

theorem holds_mem : Holds G K (.mem i j) ρ ↔ ρ i ∈ ρ j := Iff.rfl

theorem holds_val : Holds G K (.val i j) ρ ↔ ∃ r ∈ G, ZFSet.pair (ρ i) r ∈ ρ j := Iff.rfl

theorem holds_dist : Holds G K (.dist i) ρ ↔ ∃ r ∈ G, ZFSet.pair (ρ i) r ∈ K := Iff.rfl

theorem holds_not : Holds G K (.not φ) ρ ↔ ¬ Holds G K φ ρ := Iff.rfl

theorem holds_and : Holds G K (.and φ ψ) ρ ↔ Holds G K φ ρ ∧ Holds G K ψ ρ := Iff.rfl

theorem holds_ex : Holds G K (.ex i φ) ρ ↔ ∃ x ∈ ρ i, Holds G K φ (envCons x ρ) := Iff.rfl

theorem holds_all : Holds G K (all i φ) ρ ↔ ∀ x ∈ ρ i, Holds G K φ (envCons x ρ) := by
  simp only [all, holds_not, holds_ex]
  push Not
  rfl

theorem holds_imp : Holds G K (imp φ ψ) ρ ↔ (Holds G K φ ρ → Holds G K ψ ρ) := by
  simp only [imp, holds_not, holds_and]
  tauto

theorem holds_or : Holds G K (or φ ψ) ρ ↔ Holds G K φ ρ ∨ Holds G K ψ ρ := by
  simp only [or, holds_not, holds_and]
  tauto

end

/-- The distinguished name gives a nonprincipal ultrafilter. The first set in the environment
consists of the names for sets of natural numbers, and the third set is `ω`. -/
@[expose] def ultraFm : Fm :=
  (all 0 (imp (.dist 0) (all 3 (.ex 4 (.and (.mem 1 0) (.val 0 2)))))).and
    ((all 0 (all 1 (imp (.dist 1) (imp (.dist 0) (all 2 (imp
      (all 5 (imp (.val 0 3) (imp (.val 0 2) (.val 0 1)))) (.dist 0))))))).and
        (all 0 (all 1 (imp (all 4 (or (.val 0 2) (.val 0 1))) (or (.dist 1) (.dist 0))))))

end Fm

/-- The names for sets of natural numbers which belong to `B` and use conditions in `P`. -/
@[expose] noncomputable def stageNames (B P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ a ⊆ ZFSet.prod ZFSet.omega P) B

theorem mem_stageNames {B P a : ZFSet.{u}} :
    a ∈ stageNames B P ↔ a ∈ B ∧ a ⊆ ZFSet.prod ZFSet.omega P := ZFSet.mem_sep

/-- The parameters of the formula: the names for sets of natural numbers, the parameter of the
stage, the set `ω`, and the fixed parameters. -/
@[expose] noncomputable def stageEnv (B P f : ZFSet.{u}) (π : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons (stageNames B P) (envCons f (envCons ZFSet.omega π))

/-- The relation on the part of the poset in `B` from which the task is obtained. -/
@[expose] def fmRel (B S f : ZFSet.{u}) (φ : Fm) (π : ℕ → ZFSet.{u}) (i Y K : ZFSet.{u}) : Prop :=
  i ∈ S ∧ ∃ P le, Y = ZFSet.pair P le ∧ K ⊆ ZFSet.prod (stageNames B P) P ∧
    ∃ c, ZFSet.pair i c ∈ f ∧ ∀ p ∈ P, Fm.Forces P le K (.and .ultraFm φ) p (stageEnv B P c π)

/-- **The task given by a formula**: the stage `i` belongs to `S`, and it is forced that `K` gives
an ultrafilter which satisfies the formula, where `f` gives the parameter of the stage. -/
@[expose] def fmTask (B S f : ZFSet.{u}) (φ : Fm) (π : ℕ → ZFSet.{u}) :
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := groundTask B (fmRel B S f φ π)

section

variable {N : CTM.{u}} {B S f P c : ZFSet.{u}} {φ : Fm} {π : ℕ → ZFSet.{u}}

theorem stageNames_mem (hB : B ∈ N.carrier) (hP : P ∈ N.carrier) : stageNames B P ∈ N.carrier := by
  have hω := prod_mem (omega_mem (M := N.carrier)) hP
  exact sep_mem_of_definable (by zfdef) hB

theorem stageEnv_mem (hB : B ∈ N.carrier) (hP : P ∈ N.carrier) (hc : c ∈ N.carrier)
    (hπ : ∀ i, π i ∈ N.carrier) (i : ℕ) : stageEnv B P c π i ∈ N.carrier := by
  rcases i with - | - | - | i
  exacts [stageNames_mem hB hP, hc, omega_mem, hπ i]

/-- The task is definable. -/
theorem definable_fmTask (hB : B ∈ N.carrier) (hS : S ∈ N.carrier) (hf : f ∈ N.carrier)
    (hπ : ∀ i, π i ∈ N.carrier) : Definable3 N.carrier (fmTask B S f φ π) := by
  refine definable_groundTask hB ?_
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  let R (P le K X c p : ZFSet.{u}) := Fm.Forces P le K (.and .ultraFm φ) p
    (envCons X (envCons c (envCons ZFSet.omega π)))
  have hR : DefinablePred N.carrier fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
    refine (definablePred_params (Fm.definable_forces (.and .ultraFm φ) 0 1 2 5
      fun | 0 => 3 | 1 => 4 | i + 2 => i + 6) 6 (c := envCons ZFSet.omega π) fun i ↦ ?_).of_iff
        fun ρ _ ↦ ?_
    · rcases i with - | i
      exacts [hω, hπ i]
    · apply iff_of_eq
      apply congrArg
      funext i
      rcases i with - | - | i <;> rfl
  have h : Definable3 N.carrier fun i Y K ↦ i ∈ S ∧ ∃ P ∈ N.carrier, ∃ le ∈ N.carrier,
      Y = ZFSet.pair P le ∧ ∃ X ∈ N.carrier, (∀ a ∈ N.carrier, a ∈ X ↔ a ∈ B ∧
        ∀ z ∈ a, ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ P, z = ZFSet.pair n p) ∧
          (∀ z ∈ K, ∃ a ∈ X, ∃ p ∈ P, z = ZFSet.pair a p) ∧
            ∃ c ∈ N.carrier, ZFSet.pair i c ∈ f ∧ ∀ p ∈ P, R P le K X c p := by
    zfdef
    exact hR.reindex fun | 0 => 4 | 1 => 3 | 2 => 7 | 3 => 2 | 4 => 1 | _ => 0
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ ?_
  have hX {P X : ZFSet.{u}} (hX : X ∈ N.carrier) : (∀ a ∈ N.carrier, a ∈ X ↔ a ∈ B ∧
      ∀ z ∈ a, ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ P, z = ZFSet.pair n p) ↔ X = stageNames B P := by
    have h1 {a : ZFSet.{u}} : (∀ z ∈ a, ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ P, z = ZFSet.pair n p) ↔
        a ⊆ ZFSet.prod ZFSet.omega P := forall₂_congr fun _ _ ↦ ZFSet.mem_prod.symm
    constructor
    · intro h
      ext a
      rw [mem_stageNames, ← h1]
      exact ⟨fun ha ↦ (h a (trans hX ha)).mp ha, fun ha ↦ (h a (trans hB ha.1)).mpr ha⟩
    · rintro rfl a -
      rw [mem_stageNames, h1]
  have hsub {K X P : ZFSet.{u}} : (∀ z ∈ K, ∃ a ∈ X, ∃ p ∈ P, z = ZFSet.pair a p) ↔
      K ⊆ ZFSet.prod X P := forall₂_congr fun _ _ ↦ ZFSet.mem_prod.symm
  constructor
  · rintro ⟨P, hP, le, hle, hY, X, hXN, h1, h2, c, hc, h3, h4⟩
    obtain rfl := (hX hXN).mp h1
    exact ⟨P, le, hY, hsub.mp h2, c, h3, h4⟩
  · rintro ⟨P, le, hY, h2, c, h3, h4⟩
    obtain ⟨hP, hle⟩ := of_pair_mem (hY ▸ hρ 1)
    exact ⟨P, hP, le, hle, hY, _, stageNames_mem hB hP, (hX (stageNames_mem hB hP)).mpr rfl,
      hsub.mpr h2, c, (of_pair_mem (trans hf h3)).2, h3, h4⟩

/-! ### The formula for ultrafilters -/

variable {Q : ForcingPoset N.carrier} {G : Set ZFSet.{u}} {K a j : ZFSet.{u}}

/-- Every set of natural numbers in the extension has a name in `B` which uses conditions in
`B`. -/
@[expose] def NamedIn (Q : ForcingPoset N.carrier) (B : ZFSet.{u}) : Prop :=
  ∀ G (hG : IsGeneric Q G), ∀ A ∈ (N.extend Q hG).carrier, A ⊆ ZFSet.omega →
    ∃ a ∈ stageNames B (Q.P ∩ B), ev G ZFSet.omega a = A

/-- The family of sets of natural numbers given by `K` for the part of the filter. -/
theorem ev_stageNames (ha : a ∈ stageNames B (Q.P ∩ B)) :
    ev (coreFilter G B) ZFSet.omega a = ev G ZFSet.omega a :=
  ev_coreFilter fun _ _ h ↦ (ZFSet.mem_inter.mp
    (ZFSet.pair_mem_prod.mp ((mem_stageNames.mp ha).2 h)).2).2

private theorem val_iff {w : ZFSet.{u}} (ha : a ∈ stageNames B (Q.P ∩ B))
    (hw : w ∈ ZFSet.omega.{u}) :
    (∃ r ∈ coreFilter G B, ZFSet.pair w r ∈ a) ↔ w ∈ ev G ZFSet.omega a := by
  rw [← ev_stageNames ha, mem_ev, and_iff_right hw]

/-- **The formula for ultrafilters is correct.** -/
theorem holds_ultraFm (hB : B ∈ N.carrier) (hQ : NamedIn Q B) (hG : IsGeneric Q G)
    (hK : K ∈ N.carrier) (hKs : K ⊆ ZFSet.prod (stageNames B (Q.P ∩ B)) (Q.P ∩ B)) :
    Fm.Holds (coreFilter G B) K .ultraFm (stageEnv B (Q.P ∩ B) c π) ↔
      IsUltrafilterIn (N.extend Q hG).carrier (family N Q hG K) ∧
        ∀ a ∈ stageNames B (Q.P ∩ B), (∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K) ↔
          ev G ZFSet.omega a ∈ family N Q hG K := by
  have hsub : N.carrier ⊆ (N.extend Q hG).carrier := subset_genericExtension Q hG.one_mem
  have hω : ZFSet.omega.{u} ∈ (N.extend Q hG).carrier := omega_mem
  have hXN := stageNames_mem hB (inter_mem Q.P_mem hB)
  have hev {a : ZFSet.{u}} (ha : a ∈ stageNames B (Q.P ∩ B)) :
      ev G ZFSet.omega a ∈ (N.extend Q hG).carrier := ev_mem hG omega_mem (trans hXN ha)
  have hfam {D : ZFSet.{u}} : D ∈ family N Q hG K ↔ ∃ a ∈ stageNames B (Q.P ∩ B),
      (∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K) ∧ D = ev G ZFSet.omega a := by
    rw [mem_family hG hK]
    constructor
    · rintro ⟨a, r, hr, h, h'⟩
      obtain ⟨ha, hrB⟩ := ZFSet.pair_mem_prod.mp (hKs h)
      exact ⟨a, ha, ⟨r, ⟨hr, (ZFSet.mem_inter.mp hrB).2⟩, h⟩, h'⟩
    · rintro ⟨a, -, ⟨r, hr, h⟩, h'⟩
      exact ⟨a, r, hr.1, h, h'⟩
  have hform : Fm.Holds (coreFilter G B) K .ultraFm (stageEnv B (Q.P ∩ B) c π) ↔
      (∀ a ∈ stageNames B (Q.P ∩ B), (∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K) →
        ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ n ∈ ev G ZFSet.omega a) ∧
      (∀ a ∈ stageNames B (Q.P ∩ B), ∀ b ∈ stageNames B (Q.P ∩ B),
        (∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K) → (∃ r ∈ coreFilter G B, ZFSet.pair b r ∈ K) →
          ∀ d ∈ stageNames B (Q.P ∩ B), (∀ n ∈ ZFSet.omega.{u}, n ∈ ev G ZFSet.omega a →
            n ∈ ev G ZFSet.omega b → n ∈ ev G ZFSet.omega d) →
              ∃ r ∈ coreFilter G B, ZFSet.pair d r ∈ K) ∧
      ∀ a ∈ stageNames B (Q.P ∩ B), ∀ b ∈ stageNames B (Q.P ∩ B),
        (∀ n ∈ ZFSet.omega.{u}, n ∈ ev G ZFSet.omega a ∨ n ∈ ev G ZFSet.omega b) →
          (∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K) ∨
            ∃ r ∈ coreFilter G B, ZFSet.pair b r ∈ K := by
    simp only [Fm.ultraFm, Fm.holds_and, Fm.holds_all, Fm.holds_imp, Fm.holds_ex, Fm.holds_or,
      Fm.holds_mem, Fm.holds_val, Fm.holds_dist, stageEnv, envCons_zero, envCons_succ]
    refine and_congr (forall₂_congr fun a ha ↦ imp_congr_right fun _ ↦ forall₂_congr fun m hm ↦
      exists_congr fun n ↦ and_congr_right fun hn ↦ and_congr_right fun _ ↦ val_iff ha hn)
        (and_congr (forall₂_congr fun a ha ↦ forall₂_congr fun b hb ↦ imp_congr_right fun _ ↦
          imp_congr_right fun _ ↦ forall₂_congr fun d hd ↦ imp_congr_left (forall₂_congr
            fun n hn ↦ imp_congr (val_iff ha hn) (imp_congr (val_iff hb hn) (val_iff hd hn))))
              (forall₂_congr fun a ha ↦ forall₂_congr fun b hb ↦ imp_congr_left (forall₂_congr
                fun n hn ↦ or_congr (val_iff ha hn) (val_iff hb hn))))
  rw [hform]
  constructor
  · rintro ⟨h1, h2, h3⟩
    have hup {a d : ZFSet.{u}} (ha : a ∈ stageNames B (Q.P ∩ B)) (hd : d ∈ stageNames B (Q.P ∩ B))
        (h : ∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K)
        (hs : ev G ZFSet.omega a ⊆ ev G ZFSet.omega d) :
        ∃ r ∈ coreFilter G B, ZFSet.pair d r ∈ K := h2 a ha a ha h h d hd fun n _ hn _ ↦ hs hn
    refine ⟨⟨family_mem hG hK, fun A hA m hm ↦ ?_, fun A hA A' hA' ↦ ?_, fun A hA A' hA' hs h ↦ ?_,
      fun A hA hs ↦ ?_⟩, fun a ha ↦ ⟨fun h ↦ hfam.mpr ⟨a, ha, h, rfl⟩, fun h ↦ ?_⟩⟩
    · obtain ⟨a, ha, h, rfl⟩ := hfam.mp hA
      exact h1 a ha h m hm
    · obtain ⟨a, ha, h, rfl⟩ := hfam.mp hA
      obtain ⟨b, hb, h', rfl⟩ := hfam.mp hA'
      obtain ⟨d, hd, h4⟩ := hQ G hG _ (inter_mem (hev ha) (hev hb))
        fun z hz ↦ ev_subset (ZFSet.mem_inter.mp hz).1
      exact hfam.mpr ⟨d, hd, h2 a ha b hb h h' d hd fun n _ hn hn' ↦
        h4.symm ▸ ZFSet.mem_inter.mpr ⟨hn, hn'⟩, h4.symm⟩
    · obtain ⟨a, ha, h', rfl⟩ := hfam.mp hA
      obtain ⟨d, hd, rfl⟩ := hQ G hG _ hA' hs
      exact hfam.mpr ⟨d, hd, hup ha hd h' h, rfl⟩
    · obtain ⟨a, ha, rfl⟩ := hQ G hG _ hA hs
      obtain ⟨b, hb, h4⟩ := hQ G hG _ (sdiff_mem hω hA) fun z hz ↦ (ZFSet.mem_sdiff.mp hz).1
      refine (h3 a ha b hb fun n hn ↦ ?_).imp (fun h ↦ hfam.mpr ⟨a, ha, h, rfl⟩)
        fun h ↦ hfam.mpr ⟨b, hb, h, h4.symm⟩
      by_cases h : n ∈ ev G ZFSet.omega a
      · exact .inl h
      · exact .inr (h4.symm ▸ ZFSet.mem_sdiff.mpr ⟨hn, h⟩)
    · obtain ⟨b, hb, h', h4⟩ := hfam.mp h
      exact hup hb ha h' h4.symm.subset
  · rintro ⟨h, h'⟩
    refine ⟨fun a ha h1 m hm ↦ h.often _ ((h' a ha).mp h1) m hm, fun a ha b hb h1 h2 d hd h3 ↦ ?_,
      fun a ha b hb h1 ↦ ?_⟩
    · refine (h' d hd).mpr (h.upward _ (h.inter _ ((h' a ha).mp h1) _ ((h' b hb).mp h2)) _ (hev hd)
        ev_subset fun n hn ↦ ?_)
      obtain ⟨h4, h5⟩ := ZFSet.mem_inter.mp hn
      exact h3 n (ev_subset h4) h4 h5
    · refine (h.ultra _ (hev ha) ev_subset).imp (h' a ha).mpr fun h2 ↦ (h' b hb).mpr
        (h.upward _ h2 _ (hev hb) ev_subset fun n hn ↦ ?_)
      obtain ⟨h3, h4⟩ := ZFSet.mem_sdiff.mp hn
      exact (h1 n h3).resolve_left h4

/-! ### From ultrafilters to names -/

/-- **A name which does the task.** Suppose that for every generic filter the extension contains an
ultrafilter such that the formula holds for all names `K` which give exactly this ultrafilter. Then
some name does the task. -/
theorem exists_fmTask (hB : IsHull N.carrier B) (hQ : NamedIn Q B) (hQB : CoreDense Q B)
    (hπ : ∀ i, π i ∈ N.carrier) (hj : j ∈ S) (hf : f ∈ N.carrier) (hc : ZFSet.pair j c ∈ f)
    (h : ∀ G (hG : IsGeneric Q G), ∃ D, IsUltrafilterIn (N.extend Q hG).carrier D ∧
      (∀ A ∈ D, A ⊆ ZFSet.omega) ∧ ∀ K ∈ N.carrier, (∀ a ∈ stageNames B (Q.P ∩ B),
        (∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K) ↔ ev G ZFSet.omega a ∈ D) →
          Fm.Holds (coreFilter G B) K φ (stageEnv B (Q.P ∩ B) c π)) :
    ∃ K ∈ N.carrier, K ⊆ B ∧ Frame.IsNice N.carrier Q.P K ∧ NamesUltrafilter Q K ∧
      fmTask B S f φ π j (ZFSet.pair Q.P Q.le) K := by
  have hBN := hB.mem
  have hPB := inter_mem Q.P_mem hBN
  have hX := stageNames_mem hBN hPB
  have hcN := (of_pair_mem (trans hf hc)).2
  have henv := stageEnv_mem hBN hPB hcN hπ
  let Q₀ := corePoset Q B hBN hQB
  have hQ₀ : Q₀.P = Q.P ∩ B := rfl
  obtain ⟨K, hK, hKs, hKh⟩ := exists_name (Q := Q₀) (φ := .and .ultraFm φ) hX henv fun g hg ↦ by
    obtain ⟨G, hG, rfl⟩ := exists_eq_coreFilter hg
    obtain ⟨D, hD, hDω, h1⟩ := h G hG
    have hsub : N.carrier ⊆ (N.extend Q hG).carrier := subset_genericExtension Q hG.one_mem
    -- the names of the members of the ultrafilter
    have hY : ZFSet.sep (fun a ↦ ev G ZFSet.omega a ∈ D) (stageNames B (Q.P ∩ B)) ∈
        (N.extend Q₀ hg).carrier := by
      have hsub₀ : N.carrier ⊆ (N.extend Q₀ hg).carrier := subset_genericExtension Q₀ hg.one_mem
      have hg₀ : genericSet Q₀ (coreFilter G B) ∈ (N.extend Q₀ hg).carrier :=
        genericSet_mem_genericExtension _ hg.toIsFilter
      have hP₀ := hsub₀ Q.P_mem
      have hle₀ := hsub₀ Q.le_mem
      have hX₀ := hsub₀ hX
      have hω₀ : ZFSet.omega.{u} ∈ (N.extend Q₀ hg).carrier := omega_mem
      have hG₀ : genericSet Q G ∈ (N.extend Q₀ hg).carrier := by
        have h2 : ZFSet.sep (fun q ↦ ∃ r ∈ genericSet Q₀ (coreFilter G B),
            ZFSet.pair r q ∈ Q.le) Q.P ∈ (N.extend Q₀ hg).carrier :=
          sep_mem_of_definable (by zfdef) hP₀
        convert h2 using 1
        ext q
        rw [mem_genericSet hG.subset, ZFSet.mem_sep]
        constructor
        · intro hq
          obtain ⟨r, hr, hrB, h3, h4⟩ := hQB q (hG.subset hq)
          exact ⟨hG.subset hq, r, (mem_genericSet hg.subset).mpr ⟨hG.upward hq hr h4, hrB⟩, h3⟩
        · rintro ⟨hq, r, hr, h3⟩
          exact hG.upward ((mem_genericSet hg.subset).mp hr).1 hq h3
      have hD₀ : D ∈ (N.extend Q₀ hg).carrier :=
        genericExtension_subset_of_mem _ hG.subset hsub₀ hG₀ hD.mem
      have h2 : ZFSet.sep (fun a ↦ ∃ E ∈ D, (∀ w ∈ E, ∃ r ∈ genericSet Q G, ZFSet.pair w r ∈ a) ∧
          ∀ w ∈ ZFSet.omega.{u}, ∀ r ∈ genericSet Q G, ZFSet.pair w r ∈ a → w ∈ E)
            (stageNames B (Q.P ∩ B)) ∈ (N.extend Q₀ hg).carrier :=
        sep_mem_of_definable (by zfdef) hX₀
      convert h2 using 1
      ext a
      rw [ZFSet.mem_sep, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ ⟨fun h3 ↦ ⟨_, h3, fun w hw ↦ ?_, fun w hw r hr h4 ↦ ?_⟩, ?_⟩
      · obtain ⟨-, r, hr, h4⟩ := mem_ev.mp hw
        exact ⟨r, (mem_genericSet hG.subset).mpr hr, h4⟩
      · exact mem_ev.mpr ⟨hw, r, (mem_genericSet hG.subset).mp hr, h4⟩
      · rintro ⟨E, hE, h3, h4⟩
        have : ev G ZFSet.omega a = E := by
          ext w
          rw [mem_ev]
          constructor
          · rintro ⟨hw, r, hr, h5⟩
            exact h4 w hw r ((mem_genericSet hG.subset).mpr hr) h5
          · intro hw
            obtain ⟨r, hr, h5⟩ := h3 w hw
            exact ⟨hDω E hE hw, r, (mem_genericSet hG.subset).mp hr, h5⟩
        exact this ▸ hE
    obtain ⟨K, hK, hKs, hKe⟩ := exists_ev_eq hg hX hY ZFSet.sep_subset
    have hKd (a : ZFSet.{u}) (ha : a ∈ stageNames B (Q.P ∩ B)) :
        (∃ r ∈ coreFilter G B, ZFSet.pair a r ∈ K) ↔ ev G ZFSet.omega a ∈ D := by
      have := congrArg (a ∈ ·) hKe
      simp only [mem_ev, ZFSet.mem_sep, and_iff_right ha, eq_iff_iff] at this
      exact this
    have hfam : family N Q hG K = D := by
      ext A
      rw [mem_family hG hK]
      constructor
      · rintro ⟨a, r, hr, h2, rfl⟩
        obtain ⟨ha, hrB⟩ := ZFSet.pair_mem_prod.mp (hKs h2)
        exact (hKd a ha).mp ⟨r, ⟨hr, (ZFSet.mem_inter.mp hrB).2⟩, h2⟩
      · intro hA
        obtain ⟨a, ha, rfl⟩ := hQ G hG A (trans hD.mem hA) (hDω A hA)
        obtain ⟨r, hr, h2⟩ := (hKd a ha).mpr hA
        exact ⟨a, r, hr.1, h2, rfl⟩
    refine ⟨K, hK, hKs, (holds_ultraFm hBN hQ hG hK hKs).mpr ⟨hfam.symm ▸ hD, fun a ha ↦ ?_⟩,
      h1 K hK hKd⟩
    rw [hfam]
    exact hKd a ha
  have hu : NamesUltrafilter Q K := ⟨hK, fun G hG ↦ ((holds_ultraFm hBN hQ hG hK hKs).mp
    (hKh _ (isGeneric_coreFilter hG)).1).1⟩
  refine ⟨K, hK, fun z hz ↦ ?_, fun z hz ↦ ?_, hu, groundTask_pair.mpr ⟨hj, _, _, rfl, hKs, c, hc,
    fun p hp ↦ (Fm.forces_iff (Q := Q₀) hK henv hp).mpr fun g hg _ ↦ hKh g hg⟩⟩
  · obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hKs hz)
    exact hB.pair _ (mem_stageNames.mp ha).1 _ (ZFSet.mem_inter.mp hp).2
  · obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hKs hz)
    refine ⟨a, trans hX ha, p, (ZFSet.mem_inter.mp hp).1, rfl, fun w hw ↦ ?_⟩
    obtain ⟨n, hn, r, hr, rfl⟩ := ZFSet.mem_prod.mp ((mem_stageNames.mp ha).2 hw)
    exact ⟨n, hn, r, (ZFSet.mem_inter.mp hr).1, rfl⟩

/-- **A name which does the task gives an ultrafilter with the required property.** -/
theorem holds_of_fmTask (hB : B ∈ N.carrier) (hQB : CoreDense Q B) (hπ : ∀ i, π i ∈ N.carrier)
    (hf : f ∈ N.carrier) (hK : K ∈ N.carrier)
    (h : fmTask B S f φ π j (ZFSet.pair Q.P Q.le) K) (hG : IsGeneric Q G) :
    K ⊆ ZFSet.prod (stageNames B (Q.P ∩ B)) (Q.P ∩ B) ∧ ∃ c, ZFSet.pair j c ∈ f ∧
      Fm.Holds (coreFilter G B) K (.and .ultraFm φ) (stageEnv B (Q.P ∩ B) c π) := by
  obtain ⟨-, P, le, h1, h2, c, hc, h3⟩ := groundTask_pair.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  have hg := isGeneric_coreFilter (hB := hB) (h := hQB) hG
  have h4 := hg.subset hg.one_mem
  exact ⟨h2, c, hc, (Fm.forces_iff (Q := corePoset Q B hB hQB) hK
    (stageEnv_mem hB (inter_mem Q.P_mem hB) (of_pair_mem (trans hf hc)).2 hπ) h4).mp (h3 _ h4) _ hg
      hg.one_mem⟩

end

end TopologyByExample.Forcing.EightModels

end
