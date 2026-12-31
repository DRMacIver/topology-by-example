/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Mixed
public import TopologyByExample.Forcing.Definability.PureNotions
public import TopologyByExample.Forcing.PartitionQSet.Preserve
import TopologyByExample.Forcing.Boolean.Elementary.Height
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Preservation of lines by the coding forcing of another tower

The rows of a tower `B` give the marks of lines, and the coding forcing for `B` preserves lines. We
show this for the coding forcing of a second tower whose rows are those of `B` at all indices in a
closed unbounded set. If a countable elementary submodel contains the forcing, then it contains such
a tower and such a set. The height of the submodel belongs to the closed unbounded set, so the
two towers have the same row at the height, and the given line is a line for the second tower.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel PartitionTight BoundedQSet PartitionQSet PPointLimit PartitionForcing

/-- The relations `B` and `B'` have the same rows at all indices in a closed unbounded set which
belongs to `W`. -/
def Agrees (W : Set ZFSet.{u}) (I B B' : ZFSet.{u}) : Prop :=
  ∃ E ∈ W, PureDelta0.ClubAt I E ∧
    ∀ d ∈ E, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair d k ∈ B' ↔ ZFSet.pair d k ∈ B

/-- The assignment for the formula of the order. -/
private def env (I B A e c g x S U : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => S
  | 1 => U
  | 2 => rndBinSeqs
  | 3 => ∅
  | 4 => zfNat 1
  | 5 => x
  | 6 => I
  | 7 => ZFSet.omega
  | 9 => c
  | 10 => g
  | 11 => B
  | 12 => A
  | 13 => e
  | _ => zfNat 2

section Formula

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N I B A e c g x x' S U : ZFSet.{u}}

/-- For a task to code a set, the formula depends on the class only through the functions on the
natural numbers. -/
private theorem mixOn_congr {W W' : Set ZFSet.{u}} (hc : ∅ ∈ c)
    (h : ∀ f, ZFSet.IsFunc ZFSet.omega ZFSet.omega f → (f ∈ W ↔ f ∈ W')) :
    MixOn W (env I B A e c g x S U) ↔ MixOn W' (env I B A e c g x' S U) := by
  have hT : TowerOn W (env I B A e c g x S U) ↔ TowerOn W' (env I B A e c g x' S U) := by
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ?_
    exact ⟨fun H f hf hff ↦ H f ((h f hff).mpr hf) hff, fun H f hf hff ↦ H f ((h f hff).mp hf) hff⟩
  have hn : ¬(∅ ∉ c) := not_not_intro hc
  refine and_congr (imp_congr_right fun _ ↦ and_congr ?_ (and_congr ?_ Iff.rfl))
    ⟨fun _ h ↦ (hn h).elim, fun _ h ↦ (hn h).elim⟩ <;>
  exact or_congr Iff.rfl (and_congr (and_congr Iff.rfl hT) Iff.rfl)

/-- Elementary submodels contain witnesses for formulas. -/
private theorem reflect_witness (h : Model V θ N) {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N)
    (hx : ∃ x ∈ heredCardLtIn V θ, Φ {z | z ∈ heredCardLtIn V θ} (envCons x ρ)) :
    ∃ x ∈ N, Φ {z | z ∈ heredCardLtIn V θ} (envCons x ρ) := by
  have hh := heredCardLtIn_isTransitive h.mem h.regular.1
  obtain ⟨φ, hφ⟩ := hΦ
  have key {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn V θ) :
      Realize {z | z ∈ heredCardLtIn V θ} φ (envCons x ρ) ↔ _ :=
    hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ hh _ hu hv) _ fun i ↦ by
      cases i with
      | zero => exact hx
      | succ i => exact h.elem.2.2.1 (hρ i)
  obtain ⟨x, hx, hΦx⟩ := hx
  obtain ⟨x, hx, h'⟩ := elemSubmodel_witness h.elem.2.2 hρ ⟨x, hx, (key hx).mpr hΦx⟩
  exact ⟨x, hx, (key (h.elem.2.2.1 hx)).mp h'⟩

/-- The positions of the entries of the assignment for the order. -/
private def place : ℕ → ℕ
  | 0 => 1
  | 1 => 0
  | 2 => 7
  | 3 => 8
  | 4 => 9
  | 5 => 8
  | 6 => 11
  | 7 => 12
  | 9 => 4
  | 10 => 3
  | 11 => 6
  | 12 => 5
  | 13 => 13
  | _ => 10

/-- The formula which describes a poset and a second tower. The variables are the closed unbounded
set, the filter, the code, the family and the tower, and then the constants. -/
private def Desc (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ρ 6 ∈ ρ 2 ∧
  (∀ S ∈ T, ∀ U ∈ T, ZFSet.pair S U ∈ ρ 12 ↔ MixOn T (envCons U (envCons S ρ) ∘ place)) ∧
  (ρ 0 ⊆ ρ 9 ∧ (∀ α ∈ ρ 9, ∃ β ∈ ρ 0, α ∈ β) ∧
    ∀ α ∈ ρ 9, α ≠ ρ 6 → (∀ β ∈ α, ∃ γ ∈ ρ 0, β ∈ γ ∧ γ ∈ α) → α ∈ ρ 0) ∧
  ∀ d ∈ ρ 0, ∀ k ∈ ρ 10, ZFSet.pair d k ∈ ρ 4 ↔ ZFSet.pair d k ∈ ρ 13

private theorem pure_desc : PureFormula (Desc.{u}) := by
  open PureDelta0 in
  refine (mem 6 2).toPureFormula.and (.and (.all (.all ((pair_mem 1 0 14).toPureFormula.iff
    (pure_mixOn.reindex place)))) (.and (.and (subset 0 9).toPureFormula (.and ?_ ?_)) ?_))
  · open PureDelta0 in exact (ball 9 (bex 1 (mem 1 0))).toPureFormula
  · open PureDelta0 in
    exact (ball 9 ((eq 0 7).not.imp ((ball 0 (bex 2 ((mem 1 0).and (mem 0 2)))).imp
      (mem 0 1)))).toPureFormula
  · open PureDelta0 in
    exact (ball 0 (ball 11 ((pair_mem 1 0 6).iff (pair_mem 1 0 15)))).toPureFormula

/-- The constants of the formula. -/
private def consts (I e l B₀ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => rndBinSeqs
  | 1 => ∅
  | 2 => zfNat 1
  | 3 => zfNat 2
  | 4 => I
  | 5 => ZFSet.omega
  | 6 => e
  | 7 => l
  | _ => B₀

variable {E l B₀ : ZFSet.{u}}

private theorem comp_place : envCons U (envCons S (envCons E (envCons g (envCons c (envCons A
    (envCons B (consts I e l B₀))))))) ∘ place = env I B A e c g ∅ S U := by
  funext i
  rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | i <;> rfl

end Formula

variable {M : CTM.{u}} {I B A e c g B₀ C Ω X : ZFSet.{u}} {hI : I ∈ M.carrier}
  {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier} {hc : c ∈ M.carrier}
  {hg : g ∈ M.carrier}

/-- A poset is determined by its order and its largest element. -/
private theorem eq_of_le {V : Set ZFSet.{u}} [TransitiveModel V] {Q Q' : ForcingPoset V}
    (hl : Q.le = Q'.le) (h1 : Q.one = Q'.one) : Q = Q' := by
  have hP : Q.P = Q'.P := by
    ext p
    constructor
    · intro hp
      exact (ZFSet.pair_mem_prod.mp (Q'.le_subset (hl ▸ Q.le_refl p hp))).1
    · intro hp
      exact (ZFSet.pair_mem_prod.mp (Q.le_subset (hl ▸ Q'.le_refl p hp))).1
  exact ForcingPoset.ext_fields hP hl h1

/-- A submodel containing the order and the first tower can recover a presentation of
the coding poset. The recovered tower agrees with the first one on a club, in particular
at the height of the submodel. The original coding parameters need not belong to it. -/
theorem reflect_code_of_agrees {θ N : ZFSet.{u}} (hi : IsIndex M.carrier I) (h0 : ∅ ∈ c)
    (hBK : B ⊆ ZFSet.prod I ZFSet.omega) (hAK : A ⊆ ZFSet.prod I ZFSet.omega)
    (ht : BoundedQSet.IsTower M.carrier I B A) (hag : Agrees M.carrier I B₀ B)
    (hm : Model M.carrier θ N) (hl : (mixPoset M.carrier hI hB hA he hc hg).le ∈ N)
    (hBN : B₀ ∈ N) (heN : e ∈ N) (hr : rndBinSeqs.{u} ∈ N) :
    ∃ B₁ ∈ N, ∃ A₁ ∈ N, ∃ Y, ∃ (hB₁ : B₁ ∈ M.carrier) (hA₁ : A₁ ∈ M.carrier)
      (hY : Y ∈ M.carrier),
      mixPoset M.carrier hI hB hA he hc hg = codePoset M.carrier aleph1In_mem hB₁ hA₁ he hY ∧
      Agrees M.carrier (aleph1In M.carrier) B₀ B₁ ∧
      ∀ k ∈ ZFSet.omega, ZFSet.pair (Model.height M.carrier N) k ∈ B₁ ↔
        ZFSet.pair (Model.height M.carrier N) k ∈ B₀ := by
  obtain rfl := ht.eq_aleph1 hI hB hi
  obtain ⟨E, hE, hEc, hEB⟩ := hag
  -- A small code for the decoded set.
  have h1 := aleph1In_mem (M := M.carrier)
  have hone : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have h01 : (∅ : ZFSet.{u}) ∈ zfNat 1 := show zfNat 0 ∈ zfNat 1 from zfNat_mem_iff.mpr (by omega)
  have hY := target_mem hI hc hg
  let Y := target (aleph1In M.carrier) c g
  let c' := insert ∅ (ZFSet.pairSep (fun _ z ↦ ∃ i ∈ Y, z = ZFSet.pair i ∅) (zfNat 1)
    (ZFSet.prod (aleph1In M.carrier) (zfNat 1)))
  have h0V := empty_mem M.carrier
  have hYV : Y ∈ M.carrier := hY
  have hc' : c' ∈ M.carrier := insert_mem h0V (pairSep_mem (by zfdef) hone (prod_mem h1 hone))
  have hcc : ∅ ∈ c' := ZFSet.mem_insert _ _
  have hYc : target (aleph1In M.carrier) c' (zfNat 1) = Y := ZFSet.ext fun i ↦ by
    refine ZFSet.mem_sep.trans ⟨fun ⟨hi, p, hp, h⟩ ↦ ?_, fun hi ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp h with h | h
      · have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p (ZFSet.pair i ∅) := ZFSet.mem_pair.mpr (.inl rfl)
        exact (ZFSet.notMem_empty _ (h ▸ this)).elim
      · obtain ⟨_, -, _, -, h, j, hj, rfl⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨-, h⟩ := ZFSet.pair_inj.mp h
        obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h
        exact hj
    · have hi1 := (ZFSet.mem_sep.mp hi).1
      exact ⟨hi1, ∅, h01, ZFSet.mem_insert_of_mem _ (ZFSet.mem_pairSep.mpr
        ⟨_, h01, _, ZFSet.pair_mem_prod.mpr ⟨hi1, h01⟩, rfl, i, hi, rfl⟩)⟩
  have hQ : mixPoset M.carrier hI hB hA he hc hg =
      mixPoset M.carrier hI hB hA he hc' hone := by
    rw [mixPoset_code h0, mixPoset_code hcc]
    congr 1
    exact hYc.symm
  rw [hQ] at hl ⊢
  have hne : ∃ x, x ∈ N := ⟨_, hBN⟩
  have hω := hm.omega_mem hBN
  have hn (n : ℕ) := hm.countable_subset hω isCountableIn_omega (zfNat_mem_omega n)
  have hreg := hm.regular
  have hHω := omega_mem_heredCardLtIn hm.mem hreg.1 hm.omega
  have hH1 := hm.elem.2.2.1 (elemSubmodel_aleph1In_mem hm.mem hreg hm.large hm.elem.2.2 hne)
  have h1N := elemSubmodel_aleph1In_mem hm.mem hreg hm.large hm.elem.2.2 hne
  have hsubH {x y : ZFSet.{u}} (hx : x ∈ M.carrier) (hy : y ∈ heredCardLtIn M.carrier θ)
      (hxy : x ⊆ y) : x ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hm.mem hreg.1 hx hy hxy
  have hHM {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn M.carrier θ) : x ∈ M.carrier :=
    ((mem_heredCardLtIn hm.mem hreg.1).mp hx).1
  have hKN := Model.prod_mem hm h1N hω
  have hcN : c' ∈ heredCardLtIn M.carrier θ := by
    refine hsubH hc' (hm.elem.2.2.1 (elemSubmodel_insert_mem hm.mem hreg hm.omega hm.elem.2.2
      (hn 0) (Model.prod_mem hm (hn 1)
        (Model.prod_mem hm h1N (hn 1))))) fun z hz ↦ ?_
    rcases ZFSet.mem_insert_iff.mp hz with hz | hz
    · exact ZFSet.mem_insert_iff.mpr (.inl hz)
    · obtain ⟨p, hp, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.mem_insert_iff.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hp, hx⟩))
  have hfun (f) (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
      f ∈ {z | z ∈ heredCardLtIn M.carrier θ} ↔ f ∈ M.carrier :=
    ⟨hHM, fun h' ↦ hsubH h' (hm.elem.2.2.1 (Model.prod_mem hm hω hω))
      hf.1⟩
  have hrH := hm.elem.2.2.1 hr
  -- The order of the forcing is given by the formula in the large set.
  have hdesc {B A c g S U : ZFSet.{u}} (hB : B ∈ M.carrier) (hA : A ∈ M.carrier)
      (hc : c ∈ M.carrier) (hg : g ∈ M.carrier) (h0 : ∅ ∈ c)
      (hS : S ∈ M.carrier) (hU : U ∈ M.carrier) :
      MixOn {z | z ∈ heredCardLtIn M.carrier θ} (env (aleph1In M.carrier) B A e c g ∅ S U) ↔
        (mixPoset M.carrier hI hB hA he hc hg).Le S U := by
    refine (mixOn_congr (x' := finSeqs ZFSet.omega) h0 hfun).trans (mixOn_iff
      (ρ := env (aleph1In M.carrier) B A e c g (finSeqs ZFSet.omega) S U) (fun i ↦ ?_)
      (hB := hB) (hA := hA) (he := he) (hc := hc) (hg := hg) fun i h2 h8 ↦ ?_)
    · rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | i
      exacts [hS, hU, rndBinSeqs_mem, h0V, hone, constants_mem h1 5, h1, omega_mem,
        trans omega_mem (zfNat_mem_omega 2), hc, hg, hB, hA, he,
        trans omega_mem (zfNat_mem_omega 2)]
    · rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i <;> first | omega | rfl
  set Q := mixPoset M.carrier hI hB hA he hc' hone with hQdef
  have hconst (i) : consts (aleph1In M.carrier) e Q.le B₀ i ∈ N := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
    exacts [hr, hn 0, hn 1, hn 2, h1N, hω, heN, hl, hBN]
  have hcons {x : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} (hx : x ∈ N) (hρ : ∀ i, ρ i ∈ N) (i) :
      envCons x ρ i ∈ N := by
    cases i
    exacts [hx, hρ _]
  have hQle {S U : ZFSet.{u}} (hSU : ZFSet.pair S U ∈ Q.le) :
      S ∈ heredCardLtIn M.carrier θ ∧ U ∈ heredCardLtIn M.carrier θ := by
    obtain ⟨hS, hU⟩ := ZFSet.pair_mem_prod.mp (Q.le_subset hSU)
    exact ⟨hsubH (trans Q.P_mem hS) hrH (mixPoset_subset hS),
      hsubH (trans Q.P_mem hU) hrH (mixPoset_subset hU)⟩
  -- Witnesses in the submodel.
  obtain ⟨B₁, hB₁, h₁⟩ := reflect_witness hm pure_desc.ex.ex.ex.ex hconst
    ⟨B, hsubH hB (hm.elem.2.2.1 hKN) hBK, A, hsubH hA (hm.elem.2.2.1 hKN) hAK, c', hcN, zfNat 1,
      hm.elem.2.2.1 (hn 1), E, hsubH hE hH1 hEc.1, hcc, fun S hS U hU ↦ by
        rw [comp_place]
        exact (hdesc hB hA hc' hone hcc (hHM hS) (hHM hU)).symm, hEc, hEB⟩
  obtain ⟨A₁, hA₁, h₁⟩ := reflect_witness hm pure_desc.ex.ex.ex (hcons hB₁ hconst) h₁
  obtain ⟨c₁, hc₁, h₁⟩ := reflect_witness hm pure_desc.ex.ex (hcons hA₁ (hcons hB₁ hconst)) h₁
  obtain ⟨g₁, hg₁, h₁⟩ := reflect_witness hm pure_desc.ex
    (hcons hc₁ (hcons hA₁ (hcons hB₁ hconst))) h₁
  obtain ⟨E₁, hE₁, h₀, h₂, hE₁c, hE₁B⟩ := reflect_witness hm pure_desc
    (hcons hg₁ (hcons hc₁ (hcons hA₁ (hcons hB₁ hconst)))) h₁
  have h₀ : ∅ ∈ c₁ := h₀
  have hE₁c : PureDelta0.ClubAt (aleph1In M.carrier) E₁ := hE₁c
  have hE₁B : ∀ d ∈ E₁, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair d k ∈ B₁ ↔ ZFSet.pair d k ∈ B₀ := hE₁B
  have hle {S U : ZFSet.{u}} (hS : S ∈ heredCardLtIn M.carrier θ)
      (hU : U ∈ heredCardLtIn M.carrier θ) : ZFSet.pair S U ∈ Q.le ↔
        (mixPoset M.carrier hI (hm.trans hB₁) (hm.trans hA₁) he (hm.trans hc₁) (hm.trans hg₁)).Le
          S U := by
    refine Iff.trans (h₂ S hS U hU) ?_
    rw [comp_place]
    exact hdesc _ _ _ _ h₀ (hHM hS) (hHM hU)
  have hsub₁ {S : ZFSet.{u}} (hS : S ∈ (mixPoset M.carrier hI (hm.trans hB₁) (hm.trans hA₁) he
      (hm.trans hc₁) (hm.trans hg₁)).P) : S ∈ heredCardLtIn M.carrier θ :=
    hsubH (trans (ForcingPoset.P_mem _) hS) hrH (mixPoset_subset hS)
  have hQ₁ : Q = mixPoset M.carrier hI (hm.trans hB₁) (hm.trans hA₁) he (hm.trans hc₁)
      (hm.trans hg₁) := by
    refine eq_of_le (ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩)
      (mixPoset_one.trans mixPoset_one.symm)
    · obtain ⟨S, -, U, -, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hz)
      exact (hle (hQle hz).1 (hQle hz).2).mp hz
    · obtain ⟨S, hS, U, hU, rfl⟩ := ZFSet.mem_prod.mp (ForcingPoset.le_subset _ hz)
      exact (hle (hsub₁ hS) (hsub₁ hU)).mpr hz
  have hδ := (Elementary.CountableElemModel.ofIsCountableElemSubmodel
    ⟨hm.mem, hm.regular, hm.large⟩ hm.elem hne).height_mem_club hE₁ hE₁c
  exact ⟨B₁, hB₁, A₁, hA₁, _, hm.trans hB₁, hm.trans hA₁,
    target_mem hI (hm.trans hc₁) (hm.trans hg₁), hQ₁.trans (mixPoset_code h₀),
    ⟨E₁, hm.trans hE₁, hE₁c, hE₁B⟩, hE₁B _ hδ⟩

/-- **Preservation of lines for a second tower.** The coding forcing for a tower whose rows are
those of `B₀` at all indices in a closed unbounded set preserves the lines whose marks are given by
`B₀`. The submodels need not contain the tower. -/
theorem preservesLines_mixPoset_of_agrees (hi : IsIndex M.carrier I) (h0 : ∅ ∈ c)
    (hBK : B ⊆ ZFSet.prod I ZFSet.omega) (hAK : A ⊆ ZFSet.prod I ZFSet.omega)
    (hag : BoundedQSet.IsTower M.carrier I B A → Agrees M.carrier I B₀ B)
    (hX : ∀ θ N, ArithModel M.carrier θ N → X ∈ N → e ∈ N ∧ rndBinSeqs.{u} ∈ N) :
    PreservesLines M.carrier (mixPoset M.carrier hI hB hA he hc hg) C Ω B₀ X := by
  by_cases hset : IsCode e ∧ BoundedQSet.IsTower M.carrier I B A
  swap
  · rw [mixPoset_code h0]
    exact preservesLines_of_single (fun p hp ↦ (mem_codeP.mp hp).2.resolve_right fun h ↦ hset h.1)
      C Ω B₀ X
  intro θ N ℓ h hpow hPN hl hC hΩ hBN hXN hℓ hF
  obtain ⟨heN, hr⟩ := hX θ N h hXN
  have hm := h.model
  have hreg := hm.regular
  obtain ⟨B₁, hB₁, A₁, hA₁, Y, hB₁M, hA₁M, hY, hQ₁, -, hδ⟩ :=
    reflect_code_of_agrees hi h0 hBK hAK hset.2 (hag hset.2) hm hl hBN heN hr
  have hℓ₁ : IsLine M.carrier C Ω B₁ N ℓ := ⟨hℓ.idx, hℓ.steep, hℓ.arith, hℓ.mono, hℓ.bound,
    fun k ↦ (hδ _ (zfNat_mem_omega k)).trans (hℓ.marks k)⟩
  have key : PreservesLines M.carrier (mixPoset M.carrier hI hB hA he hc hg) C Ω B₁
      (ZFSet.pair A₁ (ZFSet.pair e rndBinSeqs)) := by
    rw [hQ₁]
    refine preservesLines_codePoset fun θ N h hN ↦ ?_
    have hp {x y : ZFSet.{u}} (h' : ZFSet.pair x y ∈ N) :=
      elemSubmodel_pair_proj_mem h.model.mem h.model.regular h.model.elem.2.2 h'
    exact ⟨(hp hN).1, hp (hp hN).2⟩
  have hpair {x y : ZFSet.{u}} (hx : x ∈ N) (hy : y ∈ N) :=
    elemSubmodel_pair_mem hm.mem hreg hm.omega hm.elem.2.2 hx hy
  exact key θ N ℓ h hpow hPN hl hC hΩ hB₁ (hpair hA₁ (hpair heN hr)) hℓ₁ hF

end TopologyByExample.Forcing.TowerCoding
