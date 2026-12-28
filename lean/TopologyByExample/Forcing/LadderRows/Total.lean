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
The same argument works for a countable chain of models, allowing finitely many prescribed cells
to take priority over the new commitments.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E L p q F D θ N : ZFSet.{u}}

/-- All new values of the functions for `f ∈ F` at the ladder of `δ` are those of `f`. -/
@[expose] def Keeps (δ L F p q : ZFSet.{u}) : Prop :=
  ∀ f ∈ F, ∀ n ∈ ZFSet.omega.{u}, ∀ y ∈ δ, ∀ k ∈ ZFSet.omega.{u}, tri δ n y ∈ L → tri δ n k ∈ f →
    ¬ Def p f y → Def q f y → cell f y k ∈ q

/-- One step of the construction for the element `w` of the submodel. -/
private def Next (V : Set ZFSet.{u}) [TransitiveModel V] (H : ZFSet.{u} → ZFSet.{u} → Prop)
    (t δ E L w x y : ZFSet.{u}) : Prop :=
  ∃ p ∈ V, ∃ F ∈ V, x = ZFSet.pair p F ∧ ∃ q ∈ V, ∃ G ∈ V, y = ZFSet.pair q G ∧ p ⊆ q ∧ F ⊆ G ∧
    (Colour (aleph1In V) w → w ∈ G) ∧ H w q ∧ (δ ∈ E → Keeps δ L F (p ∪ t) q)

private theorem definable_colour : Definable1 V (Colour (aleph1In V)) :=
  ((pureDelta0_colour 2 1 0).toDefinable1 (M := V) [aleph1In V, ZFSet.omega] (by
    simp [aleph1In_mem, omega_mem])).of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.sub, h.uniq⟩⟩

private theorem definable_next {t δ : ZFSet.{u}} {H : ZFSet.{u} → ZFSet.{u} → Prop}
    (hH : Definable2 V H) (ht : t ∈ V) (hδ : δ ∈ V)
    (hL : L ∈ V) : Definable3 V (Next V H t δ E L) := by
  have hc := definable_colour (V := V)
  unfold Next Keeps Def cell tri
  simp only [ZFSet.mem_union]
  zfdef [hc, hH]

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

/-- Every condition of a submodel uses only triples of the submodel and
is bounded strictly below its height. -/
theorem System.inside (S : System V E L) (hN : Model V θ N)
    (hp : p ∈ conds V (param (aleph1In V) E L)) (hpN : p ∈ N) :
    p ⊆ N ∧ (∀ f y k, cell f y k ∈ p → f ∈ N) ∧ ∃ β ∈ Model.height V N, Low β p := by
  have hs := hN.countable_subset hpN (S.mem_conds.mp hp).2.2
  obtain ⟨β, hβN, hβ, hlow⟩ := hN.witness (hN.aleph1 hpN) (P := fun β ↦ Low β p)
    (.ball_pair_mem 1 (.ball_pair 0 (PureDelta0.mem 1 4))) [p]
    (by simpa using hpN) (fun _ _ ↦ Iff.rfl) (by
      obtain ⟨β, hβ, h⟩ := S.exists_height hp
      exact ⟨β, hβ, fun f c hc y k he ↦ h f y k (by subst he; exact hc)⟩)
  exact ⟨hs, fun _ _ _ h ↦ (hN.unpair (hs h)).1, β, ZFSet.mem_inter.mpr ⟨hβN, hβ⟩, hlow⟩

/-- Fusion over a countable set `N` at height `δ`. The requirements `H` must ensure
totality below `δ`. Each can be met while keeping the values of finitely many colourings
at new points of the ladder of `δ`, except for the fixed finite prescriptions `t`. -/
theorem System.exists_limit (S : System V E L) {t δ B : ZFSet.{u}}
    {H : ZFSet.{u} → ZFSet.{u} → Prop} (hNV : N ∈ V) (hNc : IsCountableIn V N)
    (hδ1 : δ ∈ aleph1In V) (ht : Assignment V t) (hB : B ∈ V) (hp : p ∈ B) (hpN : p ∈ N)
    (hBP : B ⊆ conds V (param (aleph1In V) E L))
    (hin : ∀ r ∈ B, r ⊆ N ∧ (∀ f y k, cell f y k ∈ r → f ∈ N) ∧ ∃ β ∈ δ, Low β r)
    (hH : Definable2 V H)
    (hdef : ∀ f ∈ N, Colour (aleph1In V) f → ∀ d ∈ δ, ∃ w ∈ N, ∀ r ∈ B,
      H w r → ∀ y ∈ d, Def r f y)
    (hnext : ∀ w ∈ N, ∀ r ∈ B, ∀ F, F ⊆ N → Set.Finite {f | f ∈ F} →
      (∀ f ∈ F, Colour (aleph1In V) f) →
        ∃ q ∈ B, r ⊆ q ∧ H w q ∧ (δ ∈ E → Keeps δ L F (r ∪ t) q)) :
    ∃ q ∈ conds V (param (aleph1In V) E L), q ⊆ N ∧ p ⊆ q ∧
      (∀ x ∈ q, ∃ r ∈ B, r ⊆ q ∧ x ∈ r) ∧ ∀ w ∈ N, ∃ r ∈ B, r ⊆ q ∧ H w r := by
  set P := conds V (param (aleph1In V) E L) with hPdef
  have hPV : P ∈ V := conds_mem
  have hδV := trans aleph1In_mem hδ1
  let Φ := ZFSet.sep (fun F ↦ ∀ f ∈ F, Colour (aleph1In V) f) (finSubsetsIn V N)
  have hΦV : Φ ∈ V := by
    have hc := definable_colour (V := V)
    exact sep_mem_of_definable (by zfdef [hc]) (finSubsetsIn_mem hNV)
  have hΦ {F : ZFSet.{u}} : F ∈ Φ ↔ (F ⊆ N ∧ Set.Finite {f | f ∈ F}) ∧
      ∀ f ∈ F, Colour (aleph1In V) f := by
    rw [ZFSet.mem_sep, mem_finSubsetsIn_iff hNV]
  let A := ZFSet.prod B Φ
  have hAV : A ∈ V := prod_mem hB hΦV
  have h0 : ZFSet.pair p ∅ ∈ A := ZFSet.pair_mem_prod.mpr ⟨hp,
    hΦ.mpr ⟨⟨ZFSet.empty_subset _, by simp⟩, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  obtain ⟨g, hg, -, s, v, hran, hsA, hs0, hsR, hv⟩ := TreePoset.exists_run hAV h0 hNV
    hNc hpN (definable_next hH ht.mem hδV S.ladder_mem) fun w hw x hx ↦ by
      obtain ⟨p, hp, F, hF, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨⟨hFN, hFf⟩, hFc⟩ := hΦ.mp hF
      obtain ⟨q, hqB, hpq, hq, hk⟩ := hnext w hw p hp F hFN hFf hFc
      have hpV := trans hB hp
      have hqV := trans hB hqB
      by_cases hwc : Colour (aleph1In V) w
      · have hG : insert w F ∈ Φ := by
          refine hΦ.mpr ⟨⟨fun f hf ↦ ?_, ?_⟩, fun f hf ↦ ?_⟩
          · rcases ZFSet.mem_insert_iff.mp hf with rfl | hf
            exacts [hw, hFN hf]
          · exact (hFf.insert w).subset fun f hf ↦ ZFSet.mem_insert_iff.mp hf
          · rcases ZFSet.mem_insert_iff.mp hf with rfl | hf
            exacts [hwc, hFc f hf]
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hqB, hG⟩, p, hpV, F,
          trans hΦV hF, rfl, q, hqV, _, trans hΦV hG, rfl, hpq,
          fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ ↦ ZFSet.mem_insert _ _, hq, hk⟩
      · exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hqB, hF⟩, p, hpV, F,
          trans hΦV hF, rfl, q, hqV, F, trans hΦV hF, rfl, hpq, fun _ h ↦ h,
          fun h ↦ (hwc h).elim, hq, hk⟩
  choose r hr F hF hs using fun n ↦ ZFSet.mem_prod.mp (hsA n)
  have hstep (n) : r n ⊆ r (n + 1) ∧ F n ⊆ F (n + 1) ∧
      (Colour (aleph1In V) (v n) → v n ∈ F (n + 1)) ∧
      H (v n) (r (n + 1)) ∧ (δ ∈ E → Keeps δ L (F n) (r n ∪ t) (r (n + 1))) := by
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
  have hrP (n) : r n ∈ P := hBP (hr n)
  have hrV (n) : r n ∈ V := trans hPV (hrP n)
  have hrg (n) := (S.mem_conds.mp (hrP n)).2
  have hrs (n) : r n ⊆ N := (hin _ (hr n)).1
  have hmeet {w : ZFSet.{u}} (hw : w ∈ N) : ∃ n, H w (r n) := by
    obtain ⟨n, -, hn⟩ := hv w hw 0
    exact ⟨n + 1, hn ▸ (hstep n).2.2.2.1⟩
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
    obtain ⟨-, hf, β, hβ, hlow⟩ := hin _ (hr n)
    obtain ⟨f', y', k', he, -, hc, -⟩ := S.exists_cell (hrP n) hn
    obtain ⟨rfl, rfl, rfl⟩ := cell_inj.mp he
    exact ⟨hf _ _ _ hn, (isOrdinal_aleph1In.mem hδ1).isTransitive _ hβ (hlow _ _ hn _ _ rfl), hc⟩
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
      · obtain ⟨w, hw, hwD⟩ := hdef f hfN hfc d h
        obtain ⟨n, hn⟩ := hmeet hw
        have hD := hwD _ (hr n) hn
        obtain ⟨y, hy, -⟩ := S.total d hd 0
        obtain ⟨M, hM, hg⟩ := (hrg n).1.guess f d hd ⟨y, hy, hD y hy⟩ hD
        exact ⟨M, hM, fun m hm hMm y hy hL k hk hfk ↦ hrq n (hg m hm hMm y hy hL k hk hfk)⟩
      · obtain ⟨n, -, hn⟩ := hv f hfN 0
        have hfF : f ∈ F (n + 1) := hn ▸ (hstep n).2.2.1 (hn.symm ▸ hfc)
        obtain ⟨β, hβδ, hlow⟩ := (hin _ (hr (n + 1))).2.2
        have hfin : Set.Finite {y | Def t f y} := by
          have hu (z : ZFSet.{u}) : Set.Subsingleton {y | ∃ k, z = cell f y k} := by
            rintro y ⟨k, rfl⟩ y' ⟨k', he⟩
            exact (cell_inj.mp he).2.1
          refine (ht.finite.biUnion fun z _ ↦ (hu z).finite).subset ?_
          rintro y ⟨k, -, hk⟩
          exact Set.mem_biUnion (x := cell f y k) hk ⟨k, rfl⟩
        obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp
          ((S.tendsto _ hd β hβδ).and (S.eventually_notMem hd hfin))
        refine ⟨zfNat M, zfNat_mem_omega M, fun m hm hMm y hy hL k hk hfk ↦ ?_⟩
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        obtain ⟨hβ, ht⟩ := hM m (zfNat_subset_iff.mp hMm)
        have hyβ := hβ y hL
        have hnd : ¬ Def (r (n + 1)) f y := fun ⟨_, _, h⟩ ↦
          ZFSet.mem_asymm (hlow _ _ h _ _ rfl) hyβ
        have key (i : ℕ) (hi : n + 1 ≤ i) : Def (r i) f y → cell f y k ∈ r i := by
          induction i, hi using Nat.le_induction with
          | base => exact fun h ↦ (hnd h).elim
          | succ i hi ih =>
            intro h
            by_cases h' : Def (r i) f y
            · exact (hstep i).1 (ih h')
            · exact (hstep i).2.2.2.2 hd f (hFm hi hfF) _ hm y hy k hk hL hfk
                (fun ⟨k', hk', hc⟩ ↦ (ZFSet.mem_union.mp hc).elim
                  (fun hr ↦ h' ⟨k', hk', hr⟩) fun hc ↦ ht y hL ⟨k', hk', hc⟩) h
        obtain ⟨k', hk', h⟩ := ha y hy
        obtain ⟨i, hi⟩ := hq.mp h
        exact hrq _ (key (max i (n + 1)) (le_max_right _ _) ⟨k', hk', hrm (le_max_left _ _) hi⟩)
      · exact (ZFSet.mem_irrefl _ (hdδ h)).elim
  have hqP : q ∈ P := S.mem_conds.mpr ⟨hqV, hqg,
    isCountableIn_of_subset hqV hNV ZFSet.sep_subset hNc⟩
  have hr0 : r 0 = p := (ZFSet.pair_inj.mp ((hs 0).symm.trans hs0)).1
  refine ⟨q, hqP, ZFSet.sep_subset, hr0 ▸ hrq 0, fun x hx ↦ ?_, fun w hw ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hq.mp hx
    exact ⟨r n, hr n, hrq n, hn⟩
  · obtain ⟨n, hn⟩ := hmeet hw
    exact ⟨r n, hr n, hrq n, hn⟩

/-- A condition extends a member in `N` of every dense set in `N`. -/
@[expose] def TotalOver (P N p : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, (∀ x ∈ D, x ∈ P) → (∀ x ∈ P, ∃ r ∈ D, x ⊆ r) → ∃ r ∈ D, r ∈ N ∧ r ⊆ p

/-- Total genericity gives an explicit witness for a dense set. -/
theorem TotalOver.meets {x : ZFSet.{u}} (h : TotalOver (conds V x) N p) (hD : D ∈ N)
    (hs : D ⊆ conds V x) (hd : (ladderPoset V x).IsDense D) :
    ∃ r ∈ D, r ∈ N ∧ r ⊆ p :=
  h D hD (fun _ h ↦ hs h) fun a ha ↦ by
    obtain ⟨b, hb, h⟩ := hd a ha
    exact ⟨b, hb, (le_iff.mp h).2.2⟩

/-- A single model admits a total generic consisting only of cells of the model. -/
theorem System.exists_lower_inside (S : System V E L) (hN : Model V θ N)
    (hP : conds V (param (aleph1In V) E L) ∈ N) (hp : p ∈ conds V (param (aleph1In V) E L))
    (hpN : p ∈ N) : ∃ q ∈ conds V (param (aleph1In V) E L), q ⊆ N ∧ p ⊆ q ∧
      TotalOver (conds V (param (aleph1In V) E L)) N q := by
  set P := conds V (param (aleph1In V) E L)
  have hPV : P ∈ V := conds_mem
  let H (w r : ZFSet.{u}) := (∀ b ∈ w, b ∈ P) → (∀ a ∈ P, ∃ b ∈ w, a ⊆ b) → r ∈ w
  have hH : Definable2 V H := by unfold H; zfdef
  obtain ⟨q, hq, hqN, hpq, -, hmeet⟩ := S.exists_limit hN.elem.1 hN.elem.2.1 hN.height_mem
    Assignment.empty (inter_mem hPV hN.elem.1) (ZFSet.mem_inter.mpr ⟨hp, hpN⟩) hpN
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) (fun r hr ↦
      S.inside hN (ZFSet.mem_inter.mp hr).1 (ZFSet.mem_inter.mp hr).2) hH
    (fun f hf hc d hd ↦ by
      obtain ⟨D, hDN, hDs, hDd, hD⟩ := dense_def S hN hP hf hc hd
      refine ⟨D, hDN, fun r _ h ↦ hD r (h (fun _ h ↦ hDs h) fun a ha ↦ ?_)⟩
      obtain ⟨b, hb, h⟩ := hDd a ha
      exact ⟨b, hb, (le_iff.mp h).2.2⟩)
    (fun w hw p hp F hFN hFf hFc ↦ by
      obtain ⟨hpP, hpN⟩ := ZFSet.mem_inter.mp hp
      have hFN' : F ∈ N := hN.finite_mem hpN hFf fun _ h ↦ hFN h
      rw [show p ∪ ∅ = p by ext; simp]
      by_cases hD : (∀ b ∈ w, b ∈ P) ∧ ∀ a ∈ P, ∃ b ∈ w, a ⊆ b
      · obtain ⟨q, hq, hqN, hpq, hk⟩ := exists_next S hN hpN hpP hFN' hFf hFc hw
          (fun b hb ↦ hD.1 b hb) fun a ha ↦ by
            obtain ⟨b, hb, hab⟩ := hD.2 a ha
            exact ⟨b, hb, le_iff.mpr ⟨hD.1 b hb, ha, hab⟩⟩
        exact ⟨q, ZFSet.mem_inter.mpr ⟨hD.1 q hq, hqN⟩, hpq, fun _ _ ↦ hq, hk⟩
      · exact ⟨p, hp, fun _ h ↦ h, fun h₁ h₂ ↦ (hD ⟨h₁, h₂⟩).elim,
          fun _ f _ n _ y _ k _ _ _ hn hy ↦ (hn hy).elim⟩)
  refine ⟨q, hq, hqN, hpq, fun D hD hs hd ↦ ?_⟩
  obtain ⟨r, hr, hrq, h⟩ := hmeet D hD
  exact ⟨r, h hs hd, (ZFSet.mem_inter.mp hr).2, hrq⟩

/-- **Total properness.** -/
theorem System.exists_lower (S : System V E L) (hN : Model V θ N)
    (hP : conds V (param (aleph1In V) E L) ∈ N) (hp : p ∈ conds V (param (aleph1In V) E L))
    (hpN : p ∈ N) : ∃ q, (ladderPoset V (param (aleph1In V) E L)).Le q p ∧
      ∀ D ∈ N, D ⊆ conds V (param (aleph1In V) E L) →
        (ladderPoset V (param (aleph1In V) E L)).IsDense D →
          ∃ d ∈ D, d ∈ N ∧ (ladderPoset V (param (aleph1In V) E L)).Le q d := by
  obtain ⟨q, hq, -, hpq, h⟩ := S.exists_lower_inside hN hP hp hpN
  refine ⟨q, le_iff.mpr ⟨hq, hp, hpq⟩, fun D hD hs hd ↦ ?_⟩
  obtain ⟨r, hr, hrN, hrq⟩ := h.meets hD hs hd
  exact ⟨r, hr, hrN, le_iff.mpr ⟨hq, hs hr, hrq⟩⟩

end TopologyByExample.Forcing.LadderPoset
