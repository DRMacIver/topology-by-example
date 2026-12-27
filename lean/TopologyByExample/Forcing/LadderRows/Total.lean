/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.LadderRows.Step
public import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Total properness of the poset uniformising a ladder system

Below each condition of a countable elementary submodel `N` there is a condition which is below a
member in `N` of every dense set of `N`. In particular the poset adds no reals. If the height `δ`
of `N` is not in `E`, then the union of any sequence of conditions meeting the dense sets of `N` is
a condition. If `δ ∈ E`, then we have to guess the colourings at the ladder of `δ`; along the
sequence we collect finite sets of colourings, for which all later values at the ladder are right.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E L p q F D θ N : ZFSet.{u}}

/-- All new values of the functions for `f ∈ F` at the ladder of `δ` are those of `f`. -/
private def Keeps (δ L F p q : ZFSet.{u}) : Prop :=
  ∀ f ∈ F, ∀ n ∈ ZFSet.omega.{u}, ∀ y ∈ δ, ∀ k ∈ ZFSet.omega.{u}, tri δ n y ∈ L → tri δ n k ∈ f →
    ¬ Def p f y → Def q f y → cell f y k ∈ q

/-- One step of the construction for the element `w` of the submodel. -/
private def Next (V : Set ZFSet.{u}) [TransitiveModel V] (P δ E L w x y : ZFSet.{u}) : Prop :=
  ∃ p ∈ V, ∃ F ∈ V, x = ZFSet.pair p F ∧ ∃ q ∈ V, ∃ G ∈ V, y = ZFSet.pair q G ∧ p ⊆ q ∧ F ⊆ G ∧
    (Colour (aleph1In V) w → w ∈ G) ∧
    ((∀ b ∈ w, b ∈ P) → (∀ a ∈ P, ∃ b ∈ w, a ⊆ b) → q ∈ w) ∧ (δ ∈ E → Keeps δ L F p q)

private theorem definable_colour : Definable1 V (Colour (aleph1In V)) :=
  ((pureDelta0_colour 2 1 0).toDefinable1 (M := V) [aleph1In V, ZFSet.omega] (by
    simp [aleph1In_mem, omega_mem])).of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.sub, h.uniq⟩⟩

private theorem definable_next {P δ : ZFSet.{u}} (hP : P ∈ V) (hδ : δ ∈ V)
    (hL : L ∈ V) : Definable3 V (Next V P δ E L) := by
  have hc := definable_colour (V := V)
  unfold Next Keeps Def cell tri
  zfdef [hc]

/-- The conditions defined below `β` for the colouring `f` form a dense set of the submodel. -/
theorem dense_def (S : System V E L) (hN : Model V θ N)
    (hP : conds V (param (aleph1In V) E L) ∈ N) {f β : ZFSet.{u}} (hf : f ∈ N)
    (hfc : Colour (aleph1In V) f) (hβ : β ∈ Model.height V N) :
    ∃ D ∈ N, D ⊆ conds V (param (aleph1In V) E L) ∧
      (ladderPoset V (param (aleph1In V) E L)).IsDense D ∧ ∀ r ∈ D, ∀ y ∈ β, Def r f y := by
  obtain ⟨hβN, hβ1⟩ := ZFSet.mem_inter.mp hβ
  refine ⟨ZFSet.sep (fun r ↦ ∀ y ∈ β, Def r f y) (conds V (param (aleph1In V) E L)), ?_,
    ZFSet.sep_subset, fun r hr ↦ ?_, fun r hr ↦ (ZFSet.mem_sep.mp hr).2⟩
  · exact hN.sep hP (.ball 1 (pureDelta0_def 4 1 3 0)) [β, f, ZFSet.omega]
      (by simp [hβN, hf, hN.omega_mem hf]) fun _ _ ↦ Iff.rfl
  · obtain ⟨q, hq, hd⟩ := S.exists_le (Φ := {f}) hr (singleton_mem (hN.trans hf))
      (isCountableIn_of_finite (singleton_mem (hN.trans hf)) (by simp))
      (fun g hg ↦ ZFSet.mem_singleton.mp hg ▸ hfc) hβ1
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, hd f (ZFSet.mem_singleton.mpr rfl)⟩, hq⟩

private theorem exists_next (S : System V E L) (hN : Model V θ N) (hpN : p ∈ N)
    (hp : p ∈ conds V (param (aleph1In V) E L)) (hFN : F ∈ N) (hF : Set.Finite {f | f ∈ F})
    (hFc : ∀ f ∈ F, Colour (aleph1In V) f) (hDN : D ∈ N)
    (hDs : D ⊆ conds V (param (aleph1In V) E L))
    (hDd : (ladderPoset V (param (aleph1In V) E L)).IsDense D) :
    ∃ q ∈ D, q ∈ N ∧ p ⊆ q ∧ (Model.height V N ∈ E → Keeps (Model.height V N) L F p q) := by
  by_cases hE : Model.height V N ∈ E
  · obtain ⟨q, hq, hqN, hpq, h⟩ := S.exists_step hN hE hp hpN hDN hDs hDd hFN hF hFc
    refine ⟨q, hq, hqN, hpq, fun _ f hf n hn y _ k _ ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact h f hf n y k
  · obtain ⟨q, hqN, hq, hpq⟩ := hN.witness hDN (P := fun q ↦ p ⊆ q) (PureDelta0.subset 1 0) [p]
      (by simpa using hpN) (fun _ _ ↦ Iff.rfl) (by
        obtain ⟨q, hq, h⟩ := hDd p hp
        exact ⟨q, hq, (le_iff.mp h).2.2⟩)
    exact ⟨q, hq, hqN, hpq, fun h ↦ (hE h).elim⟩

/-- **Total properness.** -/
theorem System.exists_lower (S : System V E L) (hN : Model V θ N)
    (hP : conds V (param (aleph1In V) E L) ∈ N) (hp : p ∈ conds V (param (aleph1In V) E L))
    (hpN : p ∈ N) : ∃ q, (ladderPoset V (param (aleph1In V) E L)).Le q p ∧
      ∀ D ∈ N, D ⊆ conds V (param (aleph1In V) E L) →
        (ladderPoset V (param (aleph1In V) E L)).IsDense D →
          ∃ d ∈ D, d ∈ N ∧ (ladderPoset V (param (aleph1In V) E L)).Le q d := by
  set P := conds V (param (aleph1In V) E L) with hPdef
  set δ := Model.height V N with hδ
  have hNV : N ∈ V := hN.elem.1
  have hPV : P ∈ V := conds_mem
  have hδ1 : δ ∈ aleph1In V := hN.height_mem
  have hδV := trans aleph1In_mem hδ1
  let Φ := ZFSet.sep (fun F ↦ ∀ f ∈ F, Colour (aleph1In V) f) (finSubsetsIn V N)
  have hΦV : Φ ∈ V := by
    have hc := definable_colour (V := V)
    exact sep_mem_of_definable (by zfdef [hc]) (finSubsetsIn_mem hNV)
  have hΦ {F : ZFSet.{u}} : F ∈ Φ ↔ (F ⊆ N ∧ Set.Finite {f | f ∈ F}) ∧
      ∀ f ∈ F, Colour (aleph1In V) f := by
    rw [ZFSet.mem_sep, mem_finSubsetsIn_iff hNV]
  let A := ZFSet.prod (P ∩ N) Φ
  have hAV : A ∈ V := prod_mem (inter_mem hPV hNV) hΦV
  have h0 : ZFSet.pair p ∅ ∈ A := ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨hp, hpN⟩,
    hΦ.mpr ⟨⟨ZFSet.empty_subset _, by simp⟩, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  obtain ⟨g, hg, -, s, v, hran, hsA, hs0, hsR, hv⟩ := TreePoset.exists_run hAV h0 hNV
    hN.elem.2.1 hpN (definable_next hPV hδV S.ladder_mem) fun w hw x hx ↦ by
      obtain ⟨p, hp, F, hF, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨hpP, hpN⟩ := ZFSet.mem_inter.mp hp
      obtain ⟨⟨hFN, hFf⟩, hFc⟩ := hΦ.mp hF
      have hFN' : F ∈ N := hN.finite_mem hpN hFf fun _ h ↦ hFN h
      obtain ⟨q, hq, hqP, hqN, hpq, hk⟩ : ∃ q, ((∀ b ∈ w, b ∈ P) → (∀ a ∈ P, ∃ b ∈ w, a ⊆ b) →
          q ∈ w) ∧ q ∈ P ∧ q ∈ N ∧ p ⊆ q ∧ (δ ∈ E → Keeps δ L F p q) := by
        by_cases hD : (∀ b ∈ w, b ∈ P) ∧ ∀ a ∈ P, ∃ b ∈ w, a ⊆ b
        · obtain ⟨q, hq, hqN, hpq, hk⟩ := exists_next S hN hpN hpP hFN' hFf hFc hw
            (fun b hb ↦ hD.1 b hb) fun a ha ↦ by
              obtain ⟨b, hb, hab⟩ := hD.2 a ha
              exact ⟨b, hb, le_iff.mpr ⟨hD.1 b hb, ha, hab⟩⟩
          exact ⟨q, fun _ _ ↦ hq, hD.1 q hq, hqN, hpq, hk⟩
        · exact ⟨p, fun h₁ h₂ ↦ (hD ⟨h₁, h₂⟩).elim, hpP, hpN, fun _ h ↦ h,
            fun _ f _ n _ y _ k _ _ _ hn hy ↦ (hn hy).elim⟩
      have hpV := trans hPV hpP
      have hqV := trans hPV hqP
      by_cases hwc : Colour (aleph1In V) w
      · have hG : insert w F ∈ Φ := by
          refine hΦ.mpr ⟨⟨fun f hf ↦ ?_, ?_⟩, fun f hf ↦ ?_⟩
          · rcases ZFSet.mem_insert_iff.mp hf with rfl | hf
            exacts [hw, hFN hf]
          · exact (hFf.insert w).subset fun f hf ↦ ZFSet.mem_insert_iff.mp hf
          · rcases ZFSet.mem_insert_iff.mp hf with rfl | hf
            exacts [hwc, hFc f hf]
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨hqP, hqN⟩, hG⟩, p, hpV, F,
          trans hΦV hF, rfl, q, hqV, _, trans hΦV hG, rfl, hpq,
          fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ ↦ ZFSet.mem_insert _ _, hq, hk⟩
      · exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_inter.mpr ⟨hqP, hqN⟩, hF⟩, p, hpV, F,
          trans hΦV hF, rfl, q, hqV, F, trans hΦV hF, rfl, hpq, fun _ h ↦ h,
          fun h ↦ (hwc h).elim, hq, hk⟩
  choose r hr F hF hs using fun n ↦ ZFSet.mem_prod.mp (hsA n)
  have hstep (n) : r n ⊆ r (n + 1) ∧ F n ⊆ F (n + 1) ∧
      (Colour (aleph1In V) (v n) → v n ∈ F (n + 1)) ∧
      ((∀ b ∈ v n, b ∈ P) → (∀ a ∈ P, ∃ b ∈ v n, a ⊆ b) → r (n + 1) ∈ v n) ∧
      (δ ∈ E → Keeps δ L (F n) (r n) (r (n + 1))) := by
    obtain ⟨p, -, G, -, he, q, -, H, -, he', h⟩ := hsR n
    rw [hs] at he he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h
  have hrm {m n : ℕ} (hmn : m ≤ n) : r m ⊆ r n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (hstep n).1 (ih h)
  have hFm {m n : ℕ} (hmn : m ≤ n) : F m ⊆ F n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (hstep n).2.1 (ih h)
  have hrP (n) : r n ∈ P := (ZFSet.mem_inter.mp (hr n)).1
  have hrN (n) : r n ∈ N := (ZFSet.mem_inter.mp (hr n)).2
  have hrV (n) : r n ∈ V := trans hPV (hrP n)
  have hrg (n) := (S.mem_conds.mp (hrP n)).2
  have hrs (n) : r n ⊆ N := hN.countable_subset (hrN n) (hrg n).2
  -- the sequence meets the dense sets of the submodel
  have hdense {D : ZFSet.{u}} (hDN : D ∈ N) (hDs : D ⊆ P)
      (hDd : (ladderPoset V (param (aleph1In V) E L)).IsDense D) : ∃ n, r n ∈ D := by
    obtain ⟨n, -, hn⟩ := hv D hDN 0
    refine ⟨n + 1, hn ▸ (hstep n).2.2.2.1 (fun b hb ↦ hDs (hn ▸ hb)) fun a ha ↦ ?_⟩
    obtain ⟨b, hb, h⟩ := hDd a ha
    exact ⟨b, hn.symm ▸ hb, (le_iff.mp h).2.2⟩
  let q := ZFSet.sep (fun t ↦ ∃ x ∈ ran g, ∃ p ∈ V, ∃ F ∈ V, x = ZFSet.pair p F ∧ t ∈ p) N
  have hgr : ran g ∈ V := ran_mem hg
  have hqV : q ∈ V := sep_mem_of_definable (by zfdef) hNV
  have hq {t : ZFSet.{u}} : t ∈ q ↔ ∃ n, t ∈ r n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, p, -, F, -, rfl, ht⟩
      obtain ⟨n, hn⟩ := (hran _).mp hx
      rw [hs] at hn
      exact ⟨n, (ZFSet.pair_inj.mp hn).1 ▸ ht⟩
    · rintro ⟨n, hn⟩
      exact ⟨hrs n hn, _, (hran _).mpr ⟨n, rfl⟩, _, hrV n, _, trans hΦV (hF n), hs n, hn⟩
  have hrq (n) : r n ⊆ q := fun _ h ↦ hq.mpr ⟨n, h⟩
  have hqN {f y k : ZFSet.{u}} (h : cell f y k ∈ q) : f ∈ N ∧ y ∈ δ ∧ Colour (aleph1In V) f := by
    obtain ⟨n, hn⟩ := hq.mp h
    obtain ⟨hf, h'⟩ := hN.unpair (hrs n hn)
    obtain ⟨f', y', k', he, -, hc, hy, -⟩ := S.exists_cell (hrP n) hn
    obtain ⟨rfl, rfl, rfl⟩ := cell_inj.mp he
    exact ⟨hf, ZFSet.mem_inter.mpr ⟨(hN.unpair h').1, hy⟩, hc⟩
  have hqg : Good (aleph1In V) E L q := by
    refine ⟨fun t ht ↦ ?_, fun f y hy k hk k' hk' h h' ↦ ?_, fun f y k h z hz ↦ ?_,
      fun f d hd ⟨y₀, _, k₀, _, h₀⟩ ha ↦ ?_⟩
    · obtain ⟨n, hn⟩ := hq.mp ht
      exact (hrg n).1.sub t hn
    · obtain ⟨n, hn⟩ := hq.mp h
      obtain ⟨m, hm⟩ := hq.mp h'
      exact (hrg (max n m)).1.uniq f y hy k hk k' hk' (hrm (le_max_left _ _) hn)
        (hrm (le_max_right _ _) hm)
    · obtain ⟨n, hn⟩ := hq.mp h
      obtain ⟨k', hk', h'⟩ := (hrg n).1.down f y k hn z hz
      exact ⟨k', hk', hrq n h'⟩
    · obtain ⟨hfN, -, hfc⟩ := hqN h₀
      have hdδ : d ⊆ δ := fun y hy ↦ by
        obtain ⟨_, _, h⟩ := ha y hy
        exact (hqN h).2.1
      rcases lt_trichotomy_aleph1 (S.sub hd) hδ1 with h | rfl | h
      · obtain ⟨D, hDN, hDs, hDd, hD⟩ := dense_def S hN hP hfN hfc h
        obtain ⟨n, hn⟩ := hdense hDN hDs hDd
        obtain ⟨y, hy, -⟩ := S.total d hd 0
        obtain ⟨M, hM, hg⟩ := (hrg n).1.guess f d hd ⟨y, hy, hD _ hn y hy⟩ (hD _ hn)
        exact ⟨M, hM, fun m hm hMm y hy hL k hk hfk ↦ hrq n (hg m hm hMm y hy hL k hk hfk)⟩
      · obtain ⟨n, -, hn⟩ := hv f hfN 0
        have hfF : f ∈ F (n + 1) := hn ▸ (hstep n).2.2.1 (hn.symm ▸ hfc)
        obtain ⟨β, hβN, hβ, hlow⟩ := hN.witness (hN.aleph1 hfN) (P := fun β ↦ Low β (r (n + 1)))
          (.ball_pair_mem 1 (.ball_pair 0 (PureDelta0.mem 1 4))) [r (n + 1)]
          (by simpa using hrN (n + 1)) (fun _ _ ↦ Iff.rfl) (by
            obtain ⟨β, hβ, h⟩ := S.exists_height (hrP (n + 1))
            exact ⟨β, hβ, fun f c hc y k he ↦ h f y k (by subst he; exact hc)⟩)
        have hβδ : β ∈ δ := ZFSet.mem_inter.mpr ⟨hβN, hβ⟩
        obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp (S.tendsto δ hd β hβδ)
        refine ⟨zfNat M, zfNat_mem_omega M, fun m hm hMm y hy hL k hk hfk ↦ ?_⟩
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        have hyβ := hM m (zfNat_subset_iff.mp hMm) y hL
        have hnd : ¬ Def (r (n + 1)) f y := fun ⟨_, _, h⟩ ↦
          ZFSet.mem_asymm (hlow _ _ h _ _ rfl) hyβ
        have key (i : ℕ) (hi : n + 1 ≤ i) : Def (r i) f y → cell f y k ∈ r i := by
          induction i, hi using Nat.le_induction with
          | base => exact fun h ↦ (hnd h).elim
          | succ i hi ih =>
            intro h
            by_cases h' : Def (r i) f y
            · exact (hstep i).1 (ih h')
            · exact (hstep i).2.2.2.2 hd f (hFm hi hfF) _ hm y hy k hk hL hfk h' h
        obtain ⟨k', hk', h⟩ := ha y hy
        obtain ⟨i, hi⟩ := hq.mp h
        exact hrq _ (key (max i (n + 1)) (le_max_right _ _) ⟨k', hk', hrm (le_max_left _ _) hi⟩)
      · exact (ZFSet.mem_irrefl _ (hdδ h)).elim
  have hqP : q ∈ P := S.mem_conds.mpr ⟨hqV, hqg,
    isCountableIn_of_subset hqV hNV ZFSet.sep_subset hN.elem.2.1⟩
  have hr0 : r 0 = p := (ZFSet.pair_inj.mp ((hs 0).symm.trans hs0)).1
  refine ⟨q, le_iff.mpr ⟨hqP, hp, hr0 ▸ hrq 0⟩, fun D hDN hDs hDd ↦ ?_⟩
  obtain ⟨n, hn⟩ := hdense hDN hDs hDd
  exact ⟨r n, hn, hrN n, le_iff.mpr ⟨hqP, hrP n, hrq n⟩⟩

end TopologyByExample.Forcing.LadderPoset
