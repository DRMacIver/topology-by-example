/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Poset
public import TopologyByExample.Forcing.HitSystems.FullTests
public import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.FilterMiller.Souslin
import TopologyByExample.Forcing.FiniteNorm.Bounding
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.FiniteNorm.Proper
import TopologyByExample.Forcing.HitSystems.GoodSteps
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# Full systems and the forcing with good families

The forcing with good families keeps full systems of neighbourhoods. Let a family of finite sets
with late members be named, and let a condition with stem `o` be given. For a point outside a
countable submodel and one of its neighbourhoods, a fusion of conditions in the submodel gives an
extension with stem `o` all of whose parts above longer nodes put a subset of the neighbourhood
into the family. Hence this holds for all late points, and a second fusion treats a sequence of
neighbourhoods which contains one inside each neighbourhood of a late point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different SubOstaszewski
open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env le_cd_iff cd_le exists_bounded

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Z A B E c : ZFSet.{u}} {p C : Pre}
  {o t : Finset ℕ} {κ : Bool}

/-- Some extension of `C` with the stem `t` has all parts above longer nodes putting a member
related to `c` into the family. -/
private def Adds (V : Set ZFSet.{u}) (B A E : ZFSet.{u}) (C : Pre) (t : Finset ℕ)
    (c : ZFSet.{u}) : Prop :=
  ∃ d, RealP V d ∧ FCond d t ∧ FLe d C ∧ AllIn (Put B A E c) d t

private theorem def_adds (hB : B ∈ V) (hA : A ∈ V) (hE : E ∈ V)
    {f : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hf : DefTerm V f) {P : (ℕ → ZFSet.{u}) → Pre}
    (hP : PTerm V P) {g : (ℕ → ZFSet.{u}) → Finset ℕ} (hg : Term V g) :
    DefinablePred V (fun ρ ↦ Adds V B A E (P ρ) (g ρ) (f ρ)) := by
  unfold Adds
  exact ex_pre (.and (PTerm.fcond (.dp (.var 0)) hg.shift) (.and (PTerm.fle (.dp (.var 0)) hP.shift)
    (def_allIn_put hB hA hE hf.shift (.dp (.var 0)) hg.shift)))

/-- The limit of a fusion over the conditions which put members related to `c` into the family. -/
private theorem allIn_limit (hE : IsFamily (fkPoset V) A E) {P : ℕ → Pre} {w : ℕ → ℕ}
    (hf : IsFusion o P w) (hq : RealP V (limit P w o Set.univ))
    (hn : ∀ i, New B A E o c (w i) (w (i + 1)) (P (i + 1))) :
    AllIn (Put B A E c) (limit P w o Set.univ) o := by
  intro v hv hne
  have hqo : FCond (limit P w o Set.univ) o := hf.limit_cond fun n ↦ ⟨n, trivial, le_rfl⟩
  have h0 : low (w 0) v = o := by
    refine Finset.Subset.antisymm (fun a ha ↦ ?_) fun a ha ↦
      mem_low.mpr ⟨(hqo.ext v hv).1 ha, hf.stem_lt a ha⟩
    obtain ⟨ha, haw⟩ := mem_low.mp ha
    by_contra hao
    obtain ⟨i, -, hi, -⟩ := hv.2 a ha hao
    exact absurd haw (not_lt.mpr ((hf.strictMono.monotone (Nat.zero_le i)).trans hi))
  have hex : ∃ j, low (w j) v ≠ o := by
    obtain ⟨j, hj⟩ := exists_bound v
    refine ⟨j, ?_⟩
    rwa [low_eq fun a ha ↦ (hj a ha).trans_le hf.strictMono.le_apply]
  classical
  obtain ⟨i, hi⟩ : ∃ i, Nat.find hex = i + 1 := Nat.exists_eq_succ_of_ne_zero fun h ↦
    Nat.find_spec hex (h ▸ h0)
  have h1 : low (w (i + 1)) v ≠ o := hi ▸ Nat.find_spec hex
  have h2 : low (w i) v = o := not_not.mp (Nat.find_min hex (hi ▸ Nat.lt_succ_self i))
  have hvP := hv.1 (i + 1)
  refine isOpenIn_put hE _ _ v (hn i _ ((hf.step i).tidy v hvP) (fun _ ↦ lt_of_mem_low) ?_ h1)
    (hq.above v) (hqo.above hv) (((hf.limit_le Set.univ (i + 1)).above v).trans
      (above_anti (low_ext _ _) _))
  rw [low_low (hf.strictMono (Nat.lt_succ_self i)).le, h2]

section Family

variable (hZ : Z ∈ V) (hs : IsDenseSystemIn V Z) (hf : IsFullIn V Z) (hA : A ∈ V)
  (hAs : A ⊆ finSets V) (hAi : IsKind V κ A) (hE : IsFamily (fkPoset V) A E)
  (hl : FarFam V Z κ (fkPoset V) A E) (hB : B ∈ V)
  (hBc : ∀ y ∈ aleph1In V, ∀ m ∈ ZFSet.omega.{u}, ∀ F ∈ A,
    ZFSet.pair (ZFSet.pair y m) F ∈ B ↔ Near Z y m F)

include hZ hs hf hA hAs hAi hE hl hB hBc

/-- **One point.** For each condition and all late points there are extensions with the same stem
all of whose parts above longer nodes put subsets of a given neighbourhood into the family. -/
private theorem exists_bound_adds (hC : RealP V C) (hCo : FCond C o) :
    ∃ γ ∈ aleph1In V, ∀ y ∈ aleph1In V, y ∉ γ → ∀ n ∈ ZFSet.omega.{u},
      Adds V B A E C o (ZFSet.pair y n) := by
  classical
  have hEV := hE.mem
  have hω := omega_mem (M := V)
  have h1V := aleph1In_mem (M := V)
  have hcl' := opClosed_realP (V := V)
  let W := ZFSet.prod (aleph1In V) ZFSet.omega.{u}
  have hW : W ∈ V := prod_mem h1V hω
  -- a condition with all initial segments of nodes
  obtain ⟨w₀, hw₀⟩ := exists_bound o
  let T := (Finset.range w₀).powerset.filter (· ∈ C.S)
  have hT {t : Finset ℕ} : t ∈ T ↔ t ∈ C.S ∧ ∀ a ∈ t, a < w₀ := by
    simp only [T, Finset.mem_filter, Finset.mem_powerset, Finset.subset_iff, Finset.mem_range]
    exact and_comm
  let p₀ := restrict T w₀ C
  have hp₀ : RealP V p₀ := hcl'.restrict C T w₀ hC
  have hp₀o : FCond p₀ o := hCo.restrict hw₀ (hT.mpr ⟨hCo.stem, hw₀⟩)
  have hp₀t : Tidy w₀ p₀ := tidy_restrict fun t ht ↦ (hT.mp ht).1
  -- the submodel
  let fst' (c : Finset ℕ) : ℕ := (unpair ℕ ℕ c).1
  let snd' (c : Finset ℕ) : ℕ := (unpair ℕ ℕ c).2
  have h1' (n : ℕ) : Term V (fun ρ : ℕ → ZFSet.{u} ↦ fst' (de (Finset ℕ) (ρ n))) := by
    simp only [fst', unpair_de]
    rdef
  have h2' (n : ℕ) : Term V (fun ρ : ℕ → ZFSet.{u} ↦ snd' (de (Finset ℕ) (ρ n))) := by
    simp only [snd', unpair_de]
    rdef
  let R (p : Pre) (i w : ℕ) (c : ZFSet.{u}) : Prop := ∃ q, RealP V q ∧ Alters o w q p ∧
    ∃ d, RealP V d ∧ Leads B A E o c q i w d
  have hR : DefinablePred V (fun ρ ↦ ∀ y ∈ aleph1In V, ρ 0 ∈ y → ∀ m ∈ ZFSet.omega.{u},
      R (dp (ρ 1)) (fst' (de (Finset ℕ) (ρ 2))) (snd' (de (Finset ℕ) (ρ 2))) (ZFSet.pair y m)) := by
    have h : DefinablePred V (fun ρ ↦ R (dp (ρ 3)) (fst' (de (Finset ℕ) (ρ 4)))
        (snd' (de (Finset ℕ) (ρ 4))) (ZFSet.pair (ρ 1) (ρ 0))) :=
      ex_pre (.and (def_alters o (h2' 5) (.dp (.var 0)) (.dp (.var 4)))
        (ex_pre (def_leads hB hA hEV o (.pair (.var 3) (.var 2)) (.dp (.var 1)) (h1' 6) (h2' 6)
          (.dp (.var 0)))))
    zfdef [h]
  obtain ⟨θ, N, hm, hcl, hγ, hq, hd, hZN, hpN⟩ := ((ev_opClosed (V := V)).and
    ((ev_pick_set h1V (R := fun p c γ ↦ ∀ y ∈ aleph1In V, γ ∈ y → ∀ m ∈ ZFSet.omega.{u},
        R p (fst' c) (snd' c) (ZFSet.pair y m)) hR).and
      ((ev_pick (V := V) hW (R := fun e p c q ↦ Alters o (snd' c) q p ∧
          ∃ d, RealP V d ∧ Leads B A E o e q (fst' c) (snd' c) d)
        (.and (def_alters o (h2' 2) (.dp (.var 3)) (.dp (.var 1)))
          (ex_pre (def_leads hB hA hEV o (.var 1) (.dp (.var 4)) (h1' 3) (h2' 3)
            (.dp (.var 0)))))).and
        ((ev_pick (V := V) hW (R := fun e p c d ↦ Leads B A E o e p (fst' c) (snd' c) d)
          (def_leads hB hA hEV o (.var 0) (.dp (.var 1)) (h1' 2) (h2' 2) (.dp (.var 3)))).and
            ((Ev.mem hZ).and (Ev.mem hp₀.cd)))))).exists_model
  have hreal (C) (h : cd C ∈ N) : RealP V C := realP_iff.mpr (hm.trans h)
  refine ⟨_, hm.height_mem, fun y hy hyN n hn ↦ ?_⟩
  let e := ZFSet.pair y n
  let Lead (p : Pre) (i w : ℕ) : Prop := ∃ d, cd d ∈ N ∧ Leads B A E o e p i w d
  -- each condition in the submodel can be changed so that there is a step in the submodel
  have key (p : Pre) (i w : ℕ) (hp : cd p ∈ N) (hpo : FCond p o) (ho : ∀ a ∈ o, a < w)
      (ht : Tidy w p) : ∃ q, cd q ∈ N ∧ Alters o w q p ∧ Lead q i w := by
    obtain ⟨k, hk⟩ := exists_unpair (i, w)
    have hk1 : fst' k = i := congrArg Prod.fst hk
    have hk2 : snd' k = w := congrArg Prod.snd hk
    obtain ⟨γ, hγN, hγ1, h⟩ := hγ p k hp (by
      rw [hk1, hk2]
      exact exists_bound_leads hZ hs hf hA hAs hAi hE hl
        (fun y hy m hm F hF ↦ (hBc y hy m hm F hF).mpr) (hreal p hp) hpo ho ht i)
    obtain ⟨x, hxN, hx, hγx, m, hm', hxm⟩ := hs.exists_target hm hZN hγN hγ1 hy hyN hn
    have hmN : m ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
      hm.elem.2.2 ⟨_, hpN⟩ hm'
    have hcN := hm.pair hxN hmN
    have hcW : ZFSet.pair x m ∈ W := ZFSet.pair_mem_prod.mpr ⟨hx, hm'⟩
    have hce (F) (h : ZFSet.pair (ZFSet.pair x m) F ∈ B ∧ F ∈ A) : ZFSet.pair e F ∈ B :=
      (hBc y hy n hn F h.2).mpr fun z hz ↦ hxm z ((hBc x hx m hm' F h.2).mp h.1 z hz)
    obtain ⟨q, hqN, hqp, hqd⟩ := hq _ hcN hcW p k hp (h x hx hγx m hm')
    obtain ⟨d, hdN, hd⟩ := hd _ hcN hcW q k hqN hqd
    rw [hk1, hk2] at hd
    rw [hk2] at hqp
    exact ⟨q, hqN, hqp, d, hdN, hd.mono fun F hF h ↦ hce F ⟨h, hF⟩⟩
  obtain ⟨p₁, hp₁N, hp₁, hp₁l⟩ := key p₀ 0 w₀ hpN hp₀o hw₀ hp₀t
  have hdN : DefP V (fun C ↦ cd C ∈ N) := by
    have hNV := hm.elem.1
    have h1 : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
    unfold DefP
    zfdef [h1]
  have heV : e ∈ V := pair_mem (trans h1V hy) (trans hω hn)
  have hLd {P : (ℕ → ZFSet.{u}) → Pre} (hP : PTerm V P) {i w : (ℕ → ZFSet.{u}) → ℕ}
      (hi : Term V i) (hw : Term V w) : DefinablePred V (fun ρ ↦ Lead (P ρ) (i ρ) (w ρ)) := by
    have h : DefinablePred V (fun ρ ↦ ∃ d, RealP V d ∧ cd d ∈ N ∧
        Leads B A E o e (P ρ) (i ρ) (w ρ) d) :=
      ex_pre (.and (DefP.at hdN (.dp (.var 0))) (def_leads hB hA hEV o (.const heV) hP.shift
        hi.shift hw.shift (.dp (.var 0))))
    exact h.of_iff fun _ _ ↦ exists_congr fun d ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hreal d h.1, h⟩⟩
  obtain ⟨P, w, h0, hw0, hfu, hKP, hG, hP, hw⟩ := exists_fusion (V := V) (o := o)
    (K := fun C ↦ cd C ∈ N) (G := fun i p w p' w' ↦ (Lead p i w → New B A E o e w w' p') ∧
      Lead p' (i + 1) w') hdN hreal (by
      have hi : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 4)) := .ofDef (.var 4)
      refine .and (.imp (hLd (.dp (.var 3)) hi (.ofDef (.var 1))) (def_new hB hA hEV o
        (.const heV) (.ofDef (.var 1)) (.ofDef (.var 0)) (.dp (.var 2)))) (hLd (.dp (.var 2))
          (.succ hi) (.ofDef (.var 0)))) (fun i p w hp hpo ho ↦ by
      obtain ⟨d, w', hdN, hdo, hst, hn⟩ : ∃ d w', cd d ∈ N ∧ FCond d o ∧ Step i p w d w' ∧
          (Lead p i w → New B A E o e w w' d) := by
        by_cases h : Lead p i w
        · obtain ⟨d, hdN, hdo, w', hst, hn⟩ := h
          exact ⟨d, w', hdN, hdo, hst, fun _ ↦ hn⟩
        · obtain ⟨d, w', h1, h2, h3, -, -⟩ := exists_step (K := fun C ↦ cd C ∈ N)
            (D := fun _ _ _ ↦ True) hcl (fun _ _ _ _ _ _ _ _ _ _ ↦ trivial)
            (fun _ _ C hC hCt ↦ ⟨C, hC, hCt, .refl C, trivial⟩) hp hpo ho i i (fun _ _ ↦ True)
            fun _ _ _ N _ _ _ _ _ hn _ _ _ _ _ ↦ ⟨N, subset_rfl, hn, fun _ _ _ _ ↦ trivial⟩
          exact ⟨d, w', h1, h2, h3, fun h' ↦ (h h').elim⟩
      obtain ⟨p', hp'N, hp', hp'l⟩ := key d (i + 1) w' hdN hdo
        (fun a ha ↦ (ho a ha).trans hst.lt) hst.tidy
      refine ⟨p', w', hp'N, hp'.cond, hst.alter hp', fun h v hv hvw hvo hne ↦ ?_, hp'l⟩
      exact isOpenIn_put hE _ _ v (hn h v (hp'.sub hv) hvw hvo hne) ((hreal _ hp'N).above v)
        (hp'.cond.above hv) (hp'.le.above v)) hp₁N hp₁.cond hw₀
  have hlead (i : ℕ) : Lead (P i) i (w i) := by
    cases i with
    | zero => rwa [h0, hw0]
    | succ i => exact (hG i).2
  have hq : RealP V (limit P w o Set.univ) :=
    realP_limit hP hw (STerm.real (.setOf (P := fun _ _ ↦ True) (.prop' _)))
  exact ⟨_, hq, hfu.limit_cond fun n ↦ ⟨n, trivial, le_rfl⟩, ((h0 ▸ hfu.limit_le Set.univ 0).trans
    hp₁.le).trans (restrict_fle _ _ _), allIn_limit hE hfu hq fun i ↦ (hG i).1 (hlead i)⟩

/-- Families with late members can be settled. -/
private theorem exists_settled {x : ZFSet.{u}} (hx : x ∈ (fkPoset V).P) :
    ∃ q, (fkPoset V).Le q x ∧ ∃ β ∈ aleph1In V, SettledFam Z (fkPoset V) A E q β := by
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
  have hEV := hE.mem
  have hω := omega_mem (M := V)
  have h1V := aleph1In_mem (M := V)
  let W := ZFSet.prod (aleph1In V) ZFSet.omega.{u}
  have hW : W ∈ V := prod_mem h1V hω
  have hopen (c : ZFSet.{u}) := isOpenIn_put (B := B) (c := c) hE
  obtain ⟨θ, N, hm, hcl, hγ, hpick, hZN, hpN⟩ := ((ev_opClosed (V := V)).and
    ((ev_pick_set h1V (R := fun C t γ ↦ ∀ y ∈ aleph1In V, y ∉ γ → ∀ n ∈ ZFSet.omega.{u},
        Adds V B A E C t (ZFSet.pair y n)) (by
        have h : DefinablePred V (fun ρ ↦ Adds V B A E (dp (ρ 3)) (de (Finset ℕ) (ρ 4))
            (ZFSet.pair (ρ 1) (ρ 0))) :=
          def_adds hB hA hEV (.pair (.var 1) (.var 0)) (.dp (.var 3)) (.ofDef (.var 4))
        zfdef [h])).and
      ((ev_pick (V := V) hW (R := fun e C t d ↦ FCond d t ∧ FLe d C ∧ AllIn (Put B A E e) d t)
        (.and (PTerm.fcond (.dp (.var 3)) (.ofDef (.var 2))) (.and (PTerm.fle (.dp (.var 3))
          (.dp (.var 1))) (def_allIn_put hB hA hEV (.var 0) (.dp (.var 3)) (.ofDef (.var 2)))))).and
        ((Ev.mem hZ).and (Ev.mem hp.cd))))).exists_model
  have hreal (C) (h : cd C ∈ N) : RealP V C := realP_iff.mpr (hm.trans h)
  obtain ⟨e, he, y, m, hym, hei, β, hβ, hcle⟩ := hs.exists_list hZ hm.height_mem
  have hNm := hm.elem.1
  have key (j : ℕ) (t C) (hC : cd C ∈ N) (hCt : FCond C t) : ∃ C', cd C' ∈ N ∧ FCond C' t ∧
      FLe C' C ∧ AllIn (Put B A E (ZFSet.pair (y j) (zfNat (m j)))) C' t := by
    obtain ⟨γ, hγN, hγ1, h⟩ := hγ C t hC
      (exists_bound_adds hZ hs hf hA hAs hAi hE hl hB hBc (hreal C hC) hCt)
    obtain ⟨x, hxN, hx, hγx, k, hk, hxk⟩ := hs.exists_target hm hZN hγN hγ1 (hym j).1 (hym j).2
      (zfNat_mem_omega (m j))
    have hkN : k ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
      hm.elem.2.2 ⟨_, hpN⟩ hk
    obtain ⟨d, hdN, h1, h2, h3⟩ := hpick _ (hm.pair hxN hkN) (ZFSet.pair_mem_prod.mpr ⟨hx, hk⟩)
      C t hC (h x hx (fun h ↦ ZFSet.mem_asymm h hγx) k hk)
    exact ⟨d, hdN, h1, h2, fun u hu hut ↦ (h3 u hu hut).mono fun F hF h ↦
      (hBc _ (hym j).1 _ (zfNat_mem_omega (m j)) F hF).mpr fun z hz ↦
        hxk z ((hBc x hx k hk F hF).mp h z hz)⟩
  let D (i : ℕ) (t : Finset ℕ) (C : Pre) : Prop :=
    ∀ n < i, AllIn (Put B A E (ZFSet.pair (y n) (zfNat (m n)))) C t
  have hDd (i : ℕ) (t C) (hC : cd C ∈ N) (hCt : FCond C t) :
      ∃ C', cd C' ∈ N ∧ FCond C' t ∧ FLe C' C ∧ D i t C' := by
    induction i with
    | zero => exact ⟨C, hC, hCt, .refl C, fun n hn ↦ absurd hn (Nat.not_lt_zero n)⟩
    | succ i ih =>
      obtain ⟨C₁, h1, h2, h3, h4⟩ := ih
      obtain ⟨C₂, h1', h2', h3', h4'⟩ := key i t C₁ h1 h2
      refine ⟨C₂, h1', h2', h3'.trans h3, fun n hn ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
      exacts [(h4 n hn).mono (hopen _) (hreal _ h1') h2' h3', h4']
  obtain ⟨P, w, h0, hfu, -, hG, hP, hw⟩ := exists_decided_fusion (V := V) (p := p) (o := o)
    (K := fun C ↦ cd C ∈ N)
    (D := fun i t C ↦ ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ a ∈ W, de ℕ n < i →
      ZFSet.pair n a ∈ e → AllIn (Put B A E a) C t) (by
      have hc : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
      unfold DefP
      zfdef [hc]) hreal hcl (by
      have h : DefinablePred V (fun ρ ↦
          AllIn (Put B A E (ρ 0)) (dp (ρ 2)) (de (Finset ℕ) (ρ 3))) :=
        def_allIn_put hB hA hEV (.var 0) (.dp (.var 2)) (.ofDef (.var 3))
      have h' : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) < de ℕ (ρ 4)) := by rdef
      zfdef [h, h']) (fun i t C C' _ hC' _ hc' hle h n hn a ha hni hna ↦
        (h n hn a ha hni hna).mono (hopen _) (hreal _ hC') hc' hle) (fun i t C hC hCt ↦ by
      obtain ⟨C', h1, h2, h3, h4⟩ := hDd i t C hC hCt
      refine ⟨C', h1, h2, h3, fun n hn a ha hni hna ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at hni
      rw [(hei n a).mp hna]
      exact h4 n hni) hpN hpo
  have hr : RealP V (limit P w o Set.univ) :=
    realP_limit hP hw (STerm.real (.setOf (P := fun _ _ ↦ True) (.prop' _)))
  have hc := hfu.limit_cond (I := Set.univ) fun n ↦ ⟨n, trivial, le_rfl⟩
  refine ⟨_, cd_le hr hp hc hpo (h0 ▸ hfu.limit_le Set.univ 0), β, hβ,
    fun b hb hβb n hn s hsP hs' ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcle b hb hβb n hn
  obtain ⟨r, v, -, hrr, -, hrv, -, rfl, hrq⟩ := le_cd_iff.mp hs'
  obtain ⟨v, hv, -, a, ha, hwa⟩ := hrv.exists_longer hrv.stem (w (j + 2))
  have hrP := hrq.trans (hfu.limit_le Set.univ (j + 2))
  have ht := (hfu.step (j + 1)).tidy v (hrP.sub hv)
  have h := hG (j + 1) _ ht (fun _ ↦ lt_of_mem_low) _ (zfNat_mem_omega j)
    (ZFSet.pair (y j) (zfNat (m j))) (ZFSet.pair_mem_prod.mpr ⟨(hym j).1, zfNat_mem_omega _⟩)
    (by rw [show de ℕ (zfNat.{u} j) = j from nt_zfNat j]; exact Nat.lt_succ_self j)
    ((hei j _).mpr rfl) v ⟨hrP.sub hv, rfl⟩ fun he ↦
      absurd (lt_of_mem_low (he ▸ ha)) (not_lt.mpr hwa)
  obtain ⟨F, hF, hFB, hFE⟩ := hopen _ _ _ v h (hrr.above v) (hrv.above hv)
    ((hrP.above v).trans (above_le_part ha hwa _))
  exact ⟨_, cd_mem_P (hrr.above v) (hrv.above hv),
    cd_le (hrr.above v) hrr (hrv.above hv) hrv (above_fle v r), F, hF, fun z hz ↦
      hj z ((hBc _ (hym j).1 _ (zfNat_mem_omega (m j)) F hF).mp hFB z hz), hFE⟩

end Family

/-- **The forcing with good families keeps full systems.** -/
theorem fkPoset_isFullIn (N : CTM.{u}) (hZ : Z ∈ N.carrier) (hs : IsDenseSystemIn N.carrier Z)
    (hf : IsFullIn N.carrier Z) {H : Set ZFSet.{u}} (hH : IsGeneric (fkPoset N.carrier) H) :
    IsFullIn (N.extend _ hH).carrier Z :=
  isFullIn_extend_of_tests hH (proper_preserves_aleph1 N _ fkPoset_isProper hH) hZ
    fun _ A hA hAs hAi E hE hl _ hx ↦ by
      have hn := definable_near hZ
      have hω := omega_mem (M := N.carrier)
      have h1 := aleph1In_mem (M := N.carrier)
      refine exists_settled hZ hs hf hA hAs hAi hE hl (B := ZFSet.pairSep (fun c F ↦
        ∃ y ∈ aleph1In N.carrier, ∃ m ∈ ZFSet.omega.{u}, c = ZFSet.pair y m ∧ Near Z y m F)
        (ZFSet.prod (aleph1In N.carrier) ZFSet.omega) A)
        (pairSep_mem (by zfdef [hn]) (prod_mem h1 hω) hA) (fun y hy m hm F hF ↦ ?_) hx
      refine TreePoset.pair_mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hm⟩, hF, y, hy,
        m, hm, rfl, h⟩⟩
      rintro ⟨-, -, y', -, m', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h

end TopologyByExample.Forcing.FiniteNorm
