/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.TreeMass

/-!
# Concentration of a subsequence on a compact test

Choose a compact test capturing as much weight as possible to within one fixed unit.
If more than a few units remain, the normalised remainders on each tail leave every
compact test at a fixed small cost. A common late point for all those families then
captures enough weight to improve the original choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows PartitionForcing Filter


variable {V : Set ZFSet.{u}} [TransitiveModel V] {T d c F : ZFSet.{u}} {m r : ℕ}

private theorem definable_level (hT : T ∈ V) (hd : d ∈ codes V) (r : ℕ) (hm : 0 < m) :
    Definable1 V fun F ↦ F ∈ masses V ∧ (r : ℝ) / m ≤ prob F (Cov V T d) := by
  have hn (n : ℕ) : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  have hdV := trans codes_mem hd
  have hterm : DefTerm V fun ρ ↦ portion (ρ 0) (Cov V T d) :=
    .sep (.var 0) ((definable_cov hT).app (.const hdV) (defTerm_fst (.var 0)))
  have ht := DefTerm.prod (.const (hn m)) hterm
  refine ((DefinablePred.mem' (.var 0) (.const masses_mem)).and
    (definable_hasInjectionIn.app (.prod (.const (hn r)) (.var 0)) ht)).of_iff
      fun ρ hρ ↦ and_congr_right fun hF ↦ ?_
  have hfin := (mem_masses.mp hF).2.1
  have h' := finite_portion hfin (Cov V T d)
  have hs : size (ZFSet.prod (zfNat m) (portion (ρ 0) (Cov V T d))) ≠ ⊤ := by
    rw [size_prod, size_zfNat, size_eq_count h', ← Nat.cast_mul]
    exact ENat.natCast_ne_top _
  have hp : (0 : ℝ) < count (ρ 0) := by exact_mod_cast count_pos hF
  rw [hasInjectionIn_iff_size (prod_mem (hn _) (hρ 0)) (ht.mem ρ hρ) hs, size_prod, size_prod,
    size_zfNat, size_zfNat, size_eq_count hfin, size_eq_count h', prob,
    div_le_div_iff₀ (by exact_mod_cast hm) hp, mul_comm _ (m : ℝ)]
  exact_mod_cast Iff.rfl

private theorem residual (hF : F ∈ masses V) (hlo : (r : ℝ) / m ≤ prob F (Cov V T d))
    (hhi : prob F (Cov V T (d ∪ c)) < ((r : ℝ) + 1) / m) (hr : r + 4 ≤ m) :
    portion F (fun x ↦ ¬ Cov V T d x) ∈ masses V ∧
      Light V 4 T c (portion F (fun x ↦ ¬ Cov V T d x)) := by
  let G := portion F (fun x ↦ ¬ Cov V T d x)
  have hm : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hb : ((r : ℝ) + 4) / m ≤ 1 := (div_le_one hm).mpr (by exact_mod_cast hr)
  have hD : prob F (Cov V T d) ≤ prob F (Cov V T (d ∪ c)) :=
    prob_mono hF fun _ _ hx ↦ hx.mono fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)
  have hG : G ∈ masses V := by
    refine portion_mem hF ?_
    by_contra! hno
    have he : prob F (Cov V T d) = 1 := prob_all hF fun x hx ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp hx
      exact Classical.byContradiction fun hn ↦ hno _ (mem_portion.mpr ⟨hb, by simpa using hn⟩)
    rw [add_div] at hb hhi
    rw [show 4 / (m : ℝ) = 4 * (1 / m) by ring] at hb
    linarith [show 0 < 1 / (m : ℝ) by positivity]
  refine ⟨hG, ⟨(mem_masses.mp hG).2.1, ?_⟩⟩
  have hcard : 4 * prob F (fun x ↦ Cov V T c x ∧ ¬ Cov V T d x) ≤
      prob F (fun x ↦ ¬ Cov V T d x) := by
    have hu := prob_union hF T d c
    rw [prob_congr hF (Q := fun x ↦ Cov V T c x ∧ Cov V T d x)
      (P := fun x ↦ Cov V T d x ∧ Cov V T c x) (fun _ _ ↦ and_comm)] at hu
    rw [prob_compl hF]
    rw [add_div] at hb hhi
    rw [show 4 / (m : ℝ) = 4 * (1 / m) by ring] at hb
    linarith [prob_split hF (Cov V T c) (Cov V T d)]
  have hc : portion G (Cov V T c) = portion F (fun x ↦ Cov V T c x ∧ ¬ Cov V T d x) := by
    ext z
    simp [mem_portion, G, and_assoc, and_comm]
  have hp : (0 : ℝ) < count F := by exact_mod_cast count_pos hF
  rw [prob, prob, ← mul_div_assoc, div_le_div_iff_of_pos_right hp] at hcard
  rw [hc]
  exact_mod_cast hcard

/-- The residual masses on the tails cannot simultaneously escape with positive weight
and put only a small proportion of their entries inside every fixed test. -/
private theorem improve (hf : IsWeightedIn V T) (hT : T ∈ V) (hd : d ∈ codes V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hr : r + 4 ≤ m)
    (hlo : ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧ ∃ F ∈ masses V,
      R j F ∧ (r : ℝ) / m ≤ prob F (Cov V T d)) :
    ∃ d' ∈ codes V, ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧ ∃ F ∈ masses V,
      R j F ∧ ((r : ℝ) + 1) / m ≤ prob F (Cov V T d') := by
  by_contra! hno
  have hm : 0 < m := by omega
  have hw := omega_mem (M := V)
  have hW := aleph1In_mem (M := V)
  have hF := masses_mem (V := V)
  have hdV := trans codes_mem hd
  have hp := definable_level hT hd r hm
  have ht : Definable2 V fun G F ↦ G = portion F (fun x ↦ ¬ Cov V T d x) :=
    .eq' (.var 0) (.sep (.var 1) (.not ((definable_cov hT).app (.const hdV)
      (defTerm_fst (.var 0)))))
  let A (i G : ZFSet.{u}) := ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧ ∃ F ∈ masses V,
    R j F ∧ (F ∈ masses V ∧ (r : ℝ) / m ≤ prob F (Cov V T d)) ∧
      G = portion F (fun x ↦ ¬ Cov V T d x)
  have ha : Definable2 V A := by unfold A; zfdef [hR, hp, ht]
  have hn := definable_wNear hT 1
  let S (i β : ZFSet.{u}) := ∀ x ∈ aleph1In V, β ∈ x → ∀ n ∈ ZFSet.omega.{u},
    ∃ G ∈ masses V, A i G ∧ WNear V 1 T x n G
  obtain ⟨x, hx, hlim⟩ := exists_countable_bound hw isCountableIn_omega
    (R := S) (by unfold S; zfdef [ha, hn]) fun i hi ↦ by
      let Y := ZFSet.sep (A i) (masses V)
      have hY : Y ∈ V :=
        sep_mem_of_definable (show Definable1 V (A i) from ha.spec (trans hw hi)) hF
      obtain ⟨β, hβ, hl⟩ := hf.hasLimits 1 hY ZFSet.sep_subset fun c hc ↦ by
        obtain ⟨j, hj, hj'⟩ := hno _ (union_code hd hc)
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        obtain ⟨a, ha, hla, F, hFa, hRa, hDa⟩ := hlo _ (zfNat_mem_omega (max i j))
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        have hia := zfNat_mem_iff.{u}.mpr ((le_max_left i j).trans_lt (zfNat_mem_iff.mp hla))
        have hja := zfNat_mem_iff.{u}.mpr ((le_max_right i j).trans_lt (zfNat_mem_iff.mp hla))
        obtain ⟨hG, hg⟩ := residual hFa hDa (hj' _ ha hja F hFa hRa) hr
        exact ⟨_, ZFSet.mem_sep.mpr ⟨hG, _, ha, hia, _, hFa, hRa, ⟨hFa, hDa⟩, rfl⟩, hg⟩
      refine ⟨β, hβ, fun x hx hβx n hn ↦ ?_⟩
      obtain ⟨G, hG, h⟩ := hl x hx hβx n hn
      exact ⟨G, (ZFSet.mem_sep.mp hG).1, (ZFSet.mem_sep.mp hG).2, h⟩
  let c := ({ZFSet.pair x (zfNat 0)} : ZFSet.{u})
  have hc : c ∈ codes V := mem_codes.mpr ⟨fun _ hz ↦ ZFSet.mem_singleton.mp hz ▸
    ZFSet.pair_mem_prod.mpr ⟨hx, zfNat_mem_omega _⟩, by simp [c]⟩
  obtain ⟨i, hi, hbad⟩ := hno _ (union_code hd hc)
  obtain ⟨β, hβx, hb⟩ := hlim i hi
  obtain ⟨G, hG, ⟨j, hj, hij, F, hF, hRj, ⟨-, hD⟩, rfl⟩, E, -, he, hne⟩ :=
    hb x hx hβx _ (zfNat_mem_omega 0)
  have hl := (residual hF hD (hbad j hj hij F hF hRj) hr).2
  have hlow := (heavy_iff_prob hG).mp he
  have hu := (light_iff_prob hG (j := 4) (by decide)).mp hl
  have hc' := prob_mono (P := (· ∈ E)) (Q := Cov V T c) hG fun y _ hy ↦
    ⟨x, hx, _, zfNat_mem_omega 0, ZFSet.mem_singleton.mpr rfl, hne y hy⟩
  norm_num at hlow hu
  linarith

/-- For each positive error, a single compact test captures all but that error in members
with arbitrarily large indices. -/
theorem exists_tight (hf : IsWeightedIn V T) (hT : T ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧ ∃ F ∈ masses V, R j F)
    {ε : ℝ} (he : 0 < ε) :
    ∃ d ∈ codes V, ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧ ∃ F ∈ masses V,
      R j F ∧ 1 - ε ≤ prob F (Cov V T d) := by
  obtain ⟨N, hN⟩ := exists_nat_gt (3 / ε)
  let m := N + 3
  have h (r : ℕ) (hr : r ≤ N) : ∃ d ∈ codes V,
      ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧
        ∃ F ∈ masses V, R j F ∧ (r : ℝ) / m ≤ prob F (Cov V T d) := by
    induction r with
    | zero =>
      refine ⟨_, empty_code, fun i hi' ↦ ?_⟩
      obtain ⟨j, hj, hij, F, hF, h⟩ := hi i hi'
      exact ⟨j, hj, hij, F, hF, h, by simpa using prob_nonneg F (Cov V T ∅)⟩
    | succ r ih =>
      obtain ⟨d, hd, h⟩ := ih (by omega)
      simpa only [Nat.cast_succ] using improve hf hT hd hR (m := m) (r := r)
        (by unfold m; omega) h
  obtain ⟨d, hd, h⟩ := h N le_rfl
  refine ⟨d, hd, fun i hi' ↦ ?_⟩
  obtain ⟨j, hj, hij, F, hF, h, hp⟩ := h i hi'
  refine ⟨j, hj, hij, F, hF, h, le_trans ?_ hp⟩
  have hm : (0 : ℝ) < m := by unfold m; positivity
  rw [le_div_iff₀ hm]
  unfold m
  push_cast
  nlinarith [(div_lt_iff₀ he).mp hN]

end TopologyByExample.Forcing.SubOstaszewski.Weighted
