/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Master
public import TopologyByExample.Forcing.LaverHitting.Iteration

/-!
# Tables for names of infinite subsets of ω

The positive table records which conditions force a given index to be in
the name. Complete this table by allowing arbitrary indices below a condition
bounding all possible indices. These extra entries cannot be used by a generic
in which the name is unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M}
  {θ N A B D σ p i : ZFSet.{u}}

/-- A binary relation defined in the ambient model and by the same formula
over H(θ) belongs to the elementary submodel containing its parameters. -/
theorem reflect_relation (hθ : θ ∈ M) (hr : IsRegularCardinalIn M θ) (hw : ZFSet.omega ∈ θ)
    (hel : IsElemSubmodel (heredCardLtIn M θ) N) (ha : A ∈ N) (hb : B ∈ N)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M P)
    {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hf : PureFormula R)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ j, ρ j ∈ N)
    (he : ∀ a ∈ A, ∀ b ∈ B, R {z | z ∈ heredCardLtIn M θ} (envCons b (envCons a ρ)) ↔ P a b) :
    ZFSet.pairSep P A B ∈ N := by
  have hh := heredCardLtIn_isTransitive hθ hr.1
  have hm (x) (hx : x ∈ N) := ((mem_heredCardLtIn hθ hr.1).mp (hel.1 hx)).1
  have hsub : ZFSet.pairSep P A B ⊆ ZFSet.prod A B := by
    intro z hz
    obtain ⟨x, hx, y, hy, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  have hrel := subset_mem_heredCardLtIn_of_mem hθ hr.1 (pairSep_mem hd (hm _ ha) (hm _ hb))
    (prod_mem_heredCardLtIn hθ hr hw (hel.1 ha) (hel.1 hb)) hsub
  let f : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | j+2 => j+6
  obtain ⟨φ, hφ⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureFormula.bex 2 (PureFormula.bex 4
      ((PureDelta0.isPair 1 0 2).toPureFormula.and (hf.reindex f)))))
  have hpar (j) : envCons A (envCons B ρ) j ∈ N := by
    rcases j with _ | _ | _ <;> first | exact ha | exact hb | exact hρ _
  refine elemSubmodel_mem_of_unique_def hel (φ := φ) hpar hrel fun X hx ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn M θ} (fun _ _ hu hv ↦ hh _ hu hv) _ (fun j ↦ by
    cases j with
    | zero => exact hx
    | succ j => exact hel.1 (hpar j))]
  have haux (z a b) : envCons b (envCons a (envCons z (envCons X (envCons A (envCons B ρ)))))
      ∘ f = envCons b (envCons a ρ) := by
    funext j
    rcases j with _ | _ | _ <;> rfl
  constructor
  · intro h
    ext z
    constructor
    · intro hz
      obtain ⟨a, ha', b, hb', heq, hp⟩ := (h z (hh _ hx hz)).mp hz
      exact ZFSet.mem_pairSep.mpr ⟨a, ha', b, hb', heq,
        (he a ha' b hb').mp ((congrArg (R _) (haux z a b)).mp hp)⟩
    intro hz
    obtain ⟨a, ha', b, hb', heq, hp⟩ := ZFSet.mem_pairSep.mp hz
    exact (h z (hh _ hrel hz)).mpr ⟨a, ha', b, hb', heq,
      (congrArg (R _) (haux z a b)).mpr ((he a ha' b hb').mpr hp)⟩
  rintro rfl z _
  constructor
  · intro hz
    obtain ⟨a, ha', b, hb', heq, hp⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨a, ha', b, hb', heq, (congrArg (R _) (haux z a b)).mpr ((he a ha' b hb').mpr hp)⟩
  rintro ⟨a, ha', b, hb', heq, hp⟩
  exact ZFSet.mem_pairSep.mpr ⟨a, ha', b, hb', heq,
    (he a ha' b hb').mp ((congrArg (R _) (haux z a b)).mp hp)⟩

/-- Positive membership decisions for a name. -/
def positive (Q : ForcingPoset M) (σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p i ↦ ForcesMem Q p (check Q.one i) σ) Q.P ZFSet.omega

theorem pair_positive :
    ZFSet.pair p i ∈ positive Q σ ↔
      p ∈ Q.P ∧ i ∈ ZFSet.omega ∧ ForcesMem Q p (check Q.one i) σ := by
  constructor
  · intro h
    obtain ⟨_, hp, _, hi, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hi, h⟩
  exact fun ⟨hp, hi, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hp, _, hi, rfl, h⟩

theorem definable2_positive (Q : ForcingPoset M) (hσ : σ ∈ M) :
    Definable2 M (fun p i ↦ ForcesMem Q p (check Q.one i) σ) := by
  have hf := ((definable3_forcesMem Q).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hσ
  refine (DefinablePred.ex (((definable2_check Q.one_mem).reindex
    (fun | 0 => 2 | _ => 0)).and (hf.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ ↦ ?_
  change (∃ c ∈ M, c = check Q.one (ρ 1) ∧ ForcesMem Q (ρ 0) c σ) ↔ _
  exact ⟨fun ⟨_, _, rfl, hf⟩ ↦ hf, fun h ↦ ⟨_, check_mem Q.one_mem (hρ 1), rfl, h⟩⟩

theorem positive_mem (Q : ForcingPoset M) (hσ : σ ∈ M) : positive Q σ ∈ M :=
  pairSep_mem (definable2_positive Q hσ) Q.P_mem omega_mem

theorem positive_submodel (hθ : θ ∈ M) (hr : IsRegularCardinalIn M θ)
    (hw : ZFSet.omega ∈ θ) (hel : IsElemSubmodel (heredCardLtIn M θ) N)
    (hpow : powersetIn M Q.P ∈ heredCardLtIn M θ)
    (hP : Q.P ∈ N) (hl : Q.le ∈ N) (ho : Q.one ∈ N) (hσ : σ ∈ N) :
    positive Q σ ∈ N := by
  have hω := elemSubmodel_omega_mem hθ hr hw hel ⟨_, hP⟩
  have hh := heredCardLtIn_isTransitive hθ hr.1
  have hσ' := ((mem_heredCardLtIn hθ hr.1).mp (hel.1 hσ)).1
  obtain ⟨φ, hφ⟩ := exists_formula_forcesMem (M := M)
  have hf : PureFormula (fun T ρ ↦ Realize T φ ρ) := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Q.P | 1 => Q.le | 2 => Q.one | _ => σ
  have hρ (j) : ρ j ∈ N := by rcases j with _ | _ | _ | _ <;> assumption
  let ck : ℕ → ℕ := fun | 0 => 5 | 1 => 1 | _ => 0
  let fm : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 0 | _ => 6
  refine reflect_relation hθ hr hw hel hP hω (definable2_positive Q hσ')
    (PureFormula.ex ((pureFormula_isCheck.reindex ck).and (hf.reindex fm))) hρ ?_
  intro p hp i hi
  have hp' := hh _ (hel.1 hP) hp
  have hi' := hh _ (hel.1 hω) hi
  have he (c) (hc : c ∈ heredCardLtIn M θ) := hφ hθ hr hw Q hpow (hel.1 hl)
    hp' hc (hel.1 hσ) (envCons c (envCons i (envCons p ρ)) ∘ fm) rfl rfl rfl rfl rfl
    (fun j ↦ by
      rcases j with _ | _ | _ | _ | _
      all_goals first | exact hel.1 hP | exact hel.1 hl | exact hp' | exact hc | exact hel.1 hσ)
  constructor
  · rintro ⟨c, hc, ⟨f, _, hf', hi'', hic⟩, hmem⟩
    have heq : c = check Q.one i :=
      (apply_eq_of_mem hf'.1 hic).symm.trans (hf'.apply_eq hi'')
    exact heq ▸ (he c hc).mp hmem
  intro hmem
  have hc := check_mem_heredCardLtIn hθ hr hw (hel.1 ho) hi'
  obtain ⟨f, hf', hp', hd, hfi⟩ := exists_checkApprox_mem_heredCardLtIn hθ hr hw
    (hel.1 ho) hi'
  exact ⟨_, hc, ⟨f, hf', hp', hd, hfi⟩, (he _ hc).mpr hmem⟩

/-- A condition bounding the indices possible in D. -/
def BoundedAt (Q : ForcingPoset M) (D p : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, m ∈ i →
    ∀ r ∈ Q.P, Q.Le r p → ZFSet.pair r i ∉ D

/-- Complete a table by admitting all indices on the bounded side. -/
def complete (Q : ForcingPoset M) (D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p i ↦ ZFSet.pair p i ∈ D ∨ BoundedAt Q D p) Q.P ZFSet.omega

theorem pair_complete :
    ZFSet.pair p i ∈ complete Q D ↔
      p ∈ Q.P ∧ i ∈ ZFSet.omega ∧ (ZFSet.pair p i ∈ D ∨ BoundedAt Q D p) := by
  constructor
  · intro h
    obtain ⟨_, hp, _, hi, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hi, h⟩
  exact fun ⟨hp, hi, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hp, _, hi, rfl, h⟩

theorem unbounded_complete (Q : ForcingPoset M) (D : ZFSet.{u}) :
    UnboundedTable Q (complete Q D) := by
  intro R hr m hm
  by_cases h : BoundedAt Q D R
  · exact ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _, R, hr, .refl hr,
      pair_complete.mpr ⟨hr, ZFSet.omega_succ hm, .inr h⟩⟩
  unfold BoundedAt at h
  push Not at h
  obtain ⟨i, hi, hmi, r, hr', hle, hd⟩ := h m hm
  exact ⟨i, hi, hmi, r, hr', hle, pair_complete.mpr ⟨hr', hi, .inl hd⟩⟩

theorem complete_submodel (hθ : θ ∈ M) (hr : IsRegularCardinalIn M θ)
    (hw : ZFSet.omega ∈ θ) (hel : IsElemSubmodel (heredCardLtIn M θ) N)
    (hP : Q.P ∈ N) (hl : Q.le ∈ N) (hd : D ∈ N) : complete Q D ∈ N := by
  have hω := elemSubmodel_omega_mem hθ hr hw hel ⟨_, hP⟩
  have hd' := ((mem_heredCardLtIn hθ hr.1).mp (hel.1 hd)).1
  have ht := trans (M := M)
  have he := nonempty (M := M)
  have hw' : ZFSet.omega.{u} ∈ M := omega_mem
  have hdef : Definable2 M (fun p i ↦ ZFSet.pair p i ∈ D ∨ BoundedAt Q D p) :=
    ((Delta0Pred.pair_mem_const ht he hd' 0 1).or (Delta0Pred.bex_const ht hw'
      (Delta0Pred.ball_const ht hw' ((Delta0Pred.mem he 1 0).imp
        (Delta0Pred.ball_const ht Q.P_mem ((Q.delta0_le 0 3).imp
          (Delta0Pred.pair_mem_const ht he hd' 0 1).not)))))).toDefinable
  let ρ : ℕ → ZFSet.{u} := fun | 0 => Q.P | 1 => Q.le | 2 => ZFSet.omega | _ => D
  have hρ (j) : ρ j ∈ N := by rcases j with _ | _ | _ | _ <;> assumption
  exact reflect_relation hθ hr hw hel hP hω hdef
    ((PureDelta0.pair_mem 1 0 5).or (PureDelta0.bex 4
      (PureDelta0.ball 5 ((PureDelta0.mem 1 0).imp
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 0 4 6).imp
          (PureDelta0.pair_mem 0 1 8).not)))))).toPureFormula hρ (fun _ _ _ _ ↦ Iff.rfl)

theorem generic_meets {G : Set ZFSet.{u}} (hg : IsGeneric Q G) (hp : p ∈ G)
    (hd : D ∈ M) (hsub : D ⊆ Q.P) (h : IsPredenseBelow Q D p) : ∃ r ∈ G, r ∈ D := by
  let E := ZFSet.sep (fun w ↦ ∃ a ∈ D, Q.Le w a) Q.P
  have he : E ∈ M := sep_mem_of_definable
    ((Delta0Pred.bex_const trans hd (Q.delta0_le 1 0)).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
    Q.P_mem
  have hed : Q.IsDenseBelow p E := by
    intro u _ hu
    obtain ⟨a, ha, w, hw, hwu, hwa⟩ := h u hu
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, ha, hwa⟩, hwu⟩
  obtain ⟨w, hw, hw', _⟩ := hg.meets_denseBelow hp he hed
  obtain ⟨_, a, ha, hwa⟩ := ZFSet.mem_sep.mp hw'
  exact ⟨a, hg.upward hw (hsub ha) hwa, ha⟩

theorem Context.one (C : Context M θ N) : (laverPoset M).one ∈ N := by
  have hh := heredCardLtIn_isTransitive C.mem C.regular.1
  let Q := laverPoset M
  obtain ⟨φ, _, hφ⟩ := (PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.subset 0 1))
  refine elemSubmodel_mem_of_unique_def C.elem.2.2 (φ := φ) (ρ := fun _ ↦ Q.P)
    (fun _ ↦ C.carrier) (hh _ (C.elem.2.2.1 C.carrier) Q.one_mem_P) fun x hx ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn M θ} (fun _ _ hu hv ↦ hh _ hu hv) _ (fun j ↦ by
    cases j with
    | zero => exact hx
    | succ _ => exact C.elem.2.2.1 C.carrier)]
  constructor
  · rintro ⟨hp, h⟩
    exact ZFSet.ext fun _ ↦ ⟨fun ha ↦ (mem_laverP.mp hp).2.1 ha, fun ha ↦ h _ Q.one_mem_P ha⟩
  rintro rfl
  exact ⟨Q.one_mem_P, fun _ hy ↦ (mem_laverP.mp hy).2.1⟩

theorem truth_positive {G : Set ZFSet.{u}} (hg : IsGeneric Q G) (hσ : σ ∈ M)
    (hn : IsName Q.P σ) (hi : i ∈ ZFSet.omega) :
    i ∈ val G σ ↔ ∃ p ∈ G, ZFSet.pair p i ∈ positive Q σ := by
  have h := truth_mem hg (check_mem Q.one_mem (trans omega_mem hi)) hσ
    (isName_check Q.one_mem_P _) hn
  rw [val_check hg.one_mem] at h
  refine h.trans (exists_congr fun p ↦ and_congr_right fun hp ↦ ?_)
  exact ⟨fun hf ↦ pair_positive.mpr ⟨hg.subset hp, hi, hf⟩, fun hh ↦ (pair_positive.mp hh).2.2⟩

theorem complete_sound {G : Set ZFSet.{u}} (hg : IsGeneric Q G)
    (hσ : σ ∈ M) (hn : IsName Q.P σ) (hu : IsInfiniteSubOmega (val G σ)) (hp : p ∈ G)
    (hh : ZFSet.pair p i ∈ complete Q (positive Q σ)) : i ∈ val G σ := by
  obtain ⟨_, hi, h | ⟨m, hm, hc⟩⟩ := pair_complete.mp hh
  · exact (truth_positive hg hσ hn hi).mpr ⟨p, hp, h⟩
  obtain ⟨j, hj, hmj⟩ := hu.2 m hm
  obtain ⟨r, hr, hmem⟩ := (truth_positive hg hσ hn (hu.1 hj)).mp hj
  obtain ⟨v, _, hvp, hvr⟩ := hg.directed hp hr
  exact (hc j (hu.1 hj) hmj v hvp.mem_left hvp (pair_positive.mpr
    ⟨hvp.mem_left, hu.1 hj, ForcesMem.mono (pair_positive.mp hmem).2.2 hvr⟩)).elim

theorem hits_of_tables {G : Set ZFSet.{u}} {H : ZFSet.{u}} (hg : IsGeneric Q G)
    (hθ : θ ∈ M) (hr : IsRegularCardinalIn M θ) (hw : ZFSet.omega ∈ θ)
    (hel : IsElemSubmodel (heredCardLtIn M θ) N)
    (hpow : powersetIn M Q.P ∈ heredCardLtIn M θ) (hP : Q.P ∈ N) (hl : Q.le ∈ N)
    (ho : Q.one ∈ N)
    (ht : ∀ D ∈ N, UnboundedTable Q D → ∃ p ∈ G, ∃ i ∈ H, ZFSet.pair p i ∈ D) :
    Hits (genericSubmodel Q N G) H := by
  intro X hx hu
  obtain ⟨σ, hσ, hn, rfl⟩ := (mem_genericSubmodel_iff Q hg.one_mem).mp hx
  have hd := positive_submodel hθ hr hw hel hpow hP hl ho hσ
  have hc := complete_submodel hθ hr hw hel hP hl hd
  obtain ⟨p, hp, i, hi, hmem⟩ := ht _ hc (unbounded_complete Q _)
  have hm := ((mem_heredCardLtIn hθ hr.1).mp (hel.1 hσ)).1
  exact ⟨i, complete_sound hg hm hn hu hp hmem, hi⟩

/-- Laver forcing has a master condition retaining a prescribed hitting set
for every infinite subset of ω in the generic submodel. -/
theorem Context.preserve {T H : ZFSet.{u}} (C : Context M θ N)
    (hpow : powersetIn M (laverPoset M).P ∈ heredCardLtIn M θ)
    (hh : H ∈ M) (hit : Hits N H) (ht : T ∈ N) (hT : IsLaverTree M T) :
    ∃ S, (laverPoset M).Le S T ∧ IsNGenericIn M (laverPoset M) N S ∧
      ∀ G : Set ZFSet.{u}, IsGeneric (laverPoset M) G → S ∈ G →
        Hits (genericSubmodel (laverPoset M) N G) H := by
  obtain ⟨S, hs, hgen, htab⟩ := C.master hh hit ht hT
  refine ⟨S, hs, hgen, fun G hg hs' ↦ hits_of_tables hg C.mem C.regular C.large C.elem.2.2
    hpow C.carrier C.order C.one (fun D hd hu ↦ ?_)⟩
  obtain ⟨p, hp, hchoice⟩ := generic_meets hg hs'
    (choices_mem (laverPoset M) (C.trans hd) hh) ZFSet.sep_subset (htab D hd hu)
  exact ⟨p, hp, (ZFSet.mem_sep.mp hchoice).2⟩

end TopologyByExample.Forcing.LaverHitting
