/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Forcing.Sentences.BlocksReals
import Mathlib.Tactic.TypeStar
import TopologyByExample.Forcing.Cohen.Gaps

/-!
# Dominating families inside a model

The statement `𝔡 = ℵ₁` in a model. It follows from CH, it implies `𝔟 = ℵ₁`, and it contradicts
Martin's axiom for `ℵ₁` dense sets. By iterating functions we get `𝔰 = ℵ₁` from `𝔡 = ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section DominatingNumber

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `𝒟` is a dominating family in `(ω^ω, ≤*)` inside `M`. -/
def IsDominatingIn (M : Set ZFSet.{u}) [TransitiveModel M] (𝒟 : ZFSet.{u}) : Prop :=
  𝒟 ⊆ omegaFunsIn M ∧ ∀ g ∈ omegaFunsIn M, ∃ f ∈ 𝒟, EventuallyLe g f

/-- `𝔡 = ℵ₁` inside `M`: there is a dominating family in `ω^ω` of size `≤ ℵ₁` (since `ℵ₁ ≤ 𝔡`
always holds in ZFC). -/
def DominatingNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ IsDominatingIn M 𝒟

/-- `omegaFunsIn M` injects into `𝒫^M(ω)` inside any `[TransitiveModel M]`. -/
theorem rnd_hasInjectionIn_omegaFunsIn_powerset :
    HasInjectionIn M (omegaFunsIn M) (TransitiveModel.powersetIn M ZFSet.omega) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hSub : omegaFunsIn M ⊆
      TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega) := fun f hf =>
    let ⟨hfM, hfF⟩ := mem_omegaFunsIn.mp hf
    (TransitiveModel.mem_powersetIn hWW).mpr ⟨hfM, hfF.1⟩
  exact hasInjectionIn_trans omegaFunsIn_mem (TransitiveModel.powersetIn_mem hWW)
    (TransitiveModel.powersetIn_mem hW) (hasInjectionIn_of_subset omegaFunsIn_mem hSub)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega)

/-- `CH` implies `𝔡 = ℵ₁` (`ω^ω` itself is dominating and has size `ℵ₁`). -/
theorem chIn_implies_dominatingNumberEqAleph1In (hCH : CHIn M) :
    DominatingNumberEqAleph1In M :=
  ⟨omegaFunsIn M, omegaFunsIn_mem,
    hasInjectionIn_trans omegaFunsIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph1In_mem rnd_hasInjectionIn_omegaFunsIn_powerset hCH,
    fun _ h => h,
    fun g hg => ⟨g, hg, ∅, ZFSet.omega_zero, fun _ _ _ _ hz => hz⟩⟩

/-- For any `g ∈ omegaFunsIn M`, its pointwise successor `n ↦ g(n) + 1` lies in `omegaFunsIn M`.
-/
theorem rnd_exists_succ_fun {g : ZFSet.{u}} (hg : g ∈ omegaFunsIn M) :
    ∃ g' ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega.{u},
      apply g' n = insert (apply g n) (apply g n) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨hgM, hgFunc⟩ := mem_omegaFunsIn.mp hg
  let g' := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
      ZFSet.pair n m ∈ g ∧ ∃ s ∈ ZFSet.omega.{u}, s = insert m m ∧ pr = ZFSet.pair n s)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hg'M : g' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ m ∈ ρ 1, ZFSet.pair n m ∈ ρ 2 ∧
          ∃ s ∈ ρ 1, s = insert m m ∧ ρ 0 = ZFSet.pair n s) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 3 ((PureDelta0.isSucc 1 0).and (PureDelta0.isPair 2 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hW)
  have hg'Func : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g' := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨m, hnm, huniq⟩ := hgFunc.2 n hn
    have hm := (ZFSet.pair_mem_prod.mp (hgFunc.1 hnm)).2
    refine ⟨insert m m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_succ hm⟩,
      n, hn, m, hm, hnm, insert m m, ZFSet.omega_succ hm, rfl, rfl⟩, fun s hs => ?_⟩
    obtain ⟨_, _, _, m', _, hnm', _, _, rfl, hp⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [huniq m' hnm']
  refine ⟨g', mem_omegaFunsIn.mpr ⟨hg'M, hg'Func⟩, fun n hn => ?_⟩
  have hnm := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hn)
  have hm := (ZFSet.pair_mem_prod.mp (hgFunc.1 hnm)).2
  exact apply_eq_of_mem (isFunction_of_isFunc hg'Func) (ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_succ hm⟩, n, hn, apply g n, hm, hnm,
      insert (apply g n) (apply g n), ZFSet.omega_succ hm, rfl, rfl⟩)

/-- `𝔡 = ℵ₁` implies `𝔟 = ℵ₁`: every dominating family is unbounded. -/
theorem dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In
    (hD : DominatingNumberEqAleph1In M) : BoundingNumberEqAleph1In M := by
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩ := hD
  refine ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, fun g hg => ?_⟩
  obtain ⟨g', hg', hg'App⟩ := rnd_exists_succ_fun hg
  obtain ⟨f, hf𝒟, N₁, hN₁W, hLe1⟩ := h𝒟Dom g' hg'
  refine ⟨f, hf𝒟, fun ⟨N₂, hN₂W, hLe2⟩ => ?_⟩
  obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hN₁W
  obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hN₂W
  let N := zfNat.{u} (max k₁ k₂)
  have hNW : N ∈ ZFSet.omega := zfNat_mem_omega _
  have hSub1 : zfNat.{u} k₁ ⊆ N := fun z hz => by
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₁) hz)
    exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
  have hSub2 : zfNat.{u} k₂ ⊆ N := fun z hz => by
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₂) hz)
    exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
  have h1 := hLe1 N hNW hSub1
  have h2 := hLe2 N hNW hSub2
  rw [hg'App N hNW] at h1
  exact ZFSet.mem_irrefl (apply g N) (h2 (h1 (ZFSet.mem_insert _ _)))

/-- Finite-prefix specification of the strictly increasing iterate `iter(0) = 0`, `iter(i + 1) =
max(iter(i), f(iter(i))) + 1` for `f ∈ omegaFunsIn M`. -/
private def rndIterPrefix (f k s : ZFSet.{u}) : Prop :=
  s ∈ finSeqs ZFSet.omega.{u} ∧
  (∀ i ∈ insert (insert k k) (insert k k), i ∈ dom s) ∧
  (∀ i ∈ dom s, i ∈ insert (insert k k) (insert k k)) ∧
  ZFSet.pair ∅ ∅ ∈ s ∧
  ∀ i ∈ insert k k, ∀ i' ∈ insert (insert k k) (insert k k), i' = insert i i →
    ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair i a ∈ s →
    ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair a b ∈ f →
    ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair i' c ∈ s →
      a ∈ c ∧ b ∈ c ∧ ∀ d ∈ c, d ⊆ a ∨ d ⊆ b

/-- The iterates of `f : ω → ω` as natural numbers: `0` at `0`, and `max a b + 1` at `n + 1`, where
`a` is the value at `n` and `b = f(a)`. -/
def rndIterNat (f : ZFSet.{u}) : ℕ → ℕ
  | 0 => 0
  | n + 1 =>
    open Classical in
    let a := rndIterNat f n
    let b := if h : ∃ m : ℕ, apply f (zfNat.{u} a) = zfNat.{u} m then Classical.choose h else 0
    max a b + 1

theorem rndIterNat_step {f : ZFSet.{u}} (hfF : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (n : ℕ) :
    ∃ b : ℕ, apply f (zfNat.{u} (rndIterNat f n)) = zfNat.{u} b ∧
      rndIterNat f (n + 1) = max (rndIterNat f n) b + 1 := by
  have hMem : apply f (zfNat.{u} (rndIterNat f n)) ∈ ZFSet.omega :=
    apply_mem_codomain hfF (zfNat_mem_omega _)
  obtain ⟨b, hb⟩ := mem_omega_iff.mp hMem
  have hex : ∃ m : ℕ, apply f (zfNat.{u} (rndIterNat f n)) = zfNat.{u} m := ⟨b, hb⟩
  have hch : Classical.choose hex = b := zfNat_injective ((Classical.choose_spec hex).symm.trans hb)
  refine ⟨b, hb, ?_⟩
  open Classical in
  change max (rndIterNat f n)
      (if h : ∃ m : ℕ, apply f (zfNat.{u} (rndIterNat f n)) = zfNat.{u} m
       then Classical.choose h else 0) + 1 = max (rndIterNat f n) b + 1
  simp only [hex, ↓reduceDIte, hch]

theorem rndIterNat_strictMono {f : ZFSet.{u}}
    (hfF : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
    ∀ {m n : ℕ}, m < n → rndIterNat f m < rndIterNat f n := by
  intro m n hmn
  induction n with
  | zero => omega
  | succ k ih =>
    obtain ⟨b, _, hstep⟩ := rndIterNat_step hfF k
    have hlt : rndIterNat f k < rndIterNat f (k + 1) := by omega
    rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with h | rfl
    · exact lt_trans (ih h) hlt
    · exact hlt

theorem rndIterNat_ge_self {f : ZFSet.{u}}
    (hfF : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) (n : ℕ) :
    n ≤ rndIterNat f n := by
  induction n with
  | zero => omega
  | succ k ih =>
    have hlt := rndIterNat_strictMono hfF (Nat.lt_succ_self k)
    rw [Nat.succ_eq_add_one] at hlt
    omega

/-- Existence and uniqueness of the finite sequence satisfying `rndIterPrefix f (zfNat k) s`. -/
private theorem rndIterPrefix_exists_unique {f : ZFSet.{u}}
    (hfF : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) (k : ℕ) :
    (∃ s ∈ finSeqs ZFSet.omega.{u}, rndIterPrefix f (zfNat.{u} k) s ∧
      ∀ i : ℕ, i < k + 2 → ZFSet.pair (zfNat.{u} i) (zfNat.{u} (rndIterNat f i)) ∈ s) ∧
    (∀ s, rndIterPrefix f (zfNat.{u} k) s →
      ∀ i : ℕ, i < k + 2 → ∀ v, ZFSet.pair (zfNat.{u} i) v ∈ s →
        v = zfNat.{u} (rndIterNat f i)) := by
  have hUniq : ∀ s, rndIterPrefix f (zfNat.{u} k) s →
      ∀ i : ℕ, i < k + 2 → ∀ v, ZFSet.pair (zfNat.{u} i) v ∈ s →
        v = zfNat.{u} (rndIterNat f i) := by
    intro s hs i hi v hiv
    obtain ⟨hsFin, hd1, _, h0, hRec⟩ := hs
    obtain ⟨m, _, hsF⟩ := mem_finSeqs.mp hsFin
    induction i generalizing v with
    | zero =>
      exact (isFunction_of_isFunc hsF).2 ∅ v ∅ hiv h0
    | succ j ih =>
      have hj1 : zfNat.{u} j ∈ insert (zfNat.{u} k) (zfNat.{u} k) := by
        change zfNat.{u} j ∈ zfNat.{u} (k + 1)
        exact zfNat_mem_iff.mpr (by omega)
      have hj2 : zfNat.{u} (j + 1) ∈ insert (insert (zfNat.{u} k) (zfNat.{u} k))
          (insert (zfNat.{u} k) (zfNat.{u} k)) := by
        change zfNat.{u} (j + 1) ∈ zfNat.{u} (k + 2)
        exact zfNat_mem_iff.mpr (by omega)
      have hjDom : zfNat.{u} j ∈ dom s := hd1 (zfNat j) (ZFSet.mem_insert_of_mem _ hj1)
      obtain ⟨a, hja⟩ := mem_dom.mp hjDom
      have haEq : a = zfNat.{u} (rndIterNat f j) := ih (by omega) a hja
      subst haEq
      obtain ⟨b, hbApp, hstep⟩ := rndIterNat_step hfF j
      have hfb : ZFSet.pair (zfNat.{u} (rndIterNat f j)) (zfNat.{u} b) ∈ f :=
        hbApp ▸ pair_apply_mem (isFunction_of_isFunc hfF)
          ((dom_eq_of_isFunc hfF).symm ▸ zfNat_mem_omega _)
      have hvW : v ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hsF.1 hiv)).2
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hvW
      obtain ⟨hac, hbc, hmax⟩ := hRec (zfNat j) hj1 (zfNat (j + 1)) hj2 rfl
        (zfNat (rndIterNat f j)) (zfNat_mem_omega _) hja
        (zfNat b) (zfNat_mem_omega b) hfb
        (zfNat c) (zfNat_mem_omega c) hiv
      have hlt1 : rndIterNat f j < c := zfNat_mem_iff.mp hac
      have hlt2 : b < c := zfNat_mem_iff.mp hbc
      have hle : c ≤ max (rndIterNat f j) b + 1 := by
        by_contra hgt
        have hmem : zfNat.{u} (max (rndIterNat f j) b + 1) ∈ zfNat.{u} c :=
          zfNat_mem_iff.mpr (by omega)
        rcases hmax _ hmem with h1 | h2
        · exact ZFSet.mem_irrefl _
            (h1 (zfNat_mem_iff.mpr (by omega : rndIterNat f j < max (rndIterNat f j) b + 1)))
        · exact ZFSet.mem_irrefl _
            (h2 (zfNat_mem_iff.mpr (by omega : b < max (rndIterNat f j) b + 1)))
      have hcEq : c = rndIterNat f (j + 1) := by omega
      rw [hcEq]
  -- Build the finite sequence `s_n` of length `n` by recursion on `n : ℕ`.
  have hBuild : ∀ n : ℕ, ∃ s : ZFSet.{u},
      ZFSet.IsFunc (zfNat.{u} n) ZFSet.omega.{u} s ∧
      ∀ i : ℕ, i < n → ZFSet.pair (zfNat.{u} i) (zfNat.{u} (rndIterNat f i)) ∈ s := by
    intro n; induction n with
    | zero =>
      exact ⟨∅, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩, fun _ hi => by omega⟩
    | succ m ih =>
      obtain ⟨s, hsF, hsMem⟩ := ih
      let s' := insert (ZFSet.pair (zfNat.{u} m) (zfNat.{u} (rndIterNat f m))) s
      refine ⟨s', ⟨fun pr hpr => ?_, fun x hx => ?_⟩, fun i hi => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hpr with rfl | h
        · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, zfNat_mem_omega _⟩
        · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 h)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hy⟩
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxm
        · refine ⟨zfNat (rndIterNat f m), ZFSet.mem_insert _ _, fun y hy => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hp | h
          · exact (ZFSet.pair_inj.mp hp).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 h)).1).elim
        · obtain ⟨y, hxy, hu⟩ := hsF.2 x hxm
          refine ⟨y, ZFSet.mem_insert_of_mem _ hxy, fun y' hy' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hp | h
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hxm)).elim
          · exact hu y' h
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
        · exact ZFSet.mem_insert_of_mem _ (hsMem i hlt)
        · exact ZFSet.mem_insert _ _
  obtain ⟨s, hsF, hsMem⟩ := hBuild (k + 2)
  have hsFin : s ∈ finSeqs ZFSet.omega.{u} :=
    mem_finSeqs.mpr ⟨zfNat (k + 2), zfNat_mem_omega (k + 2), hsF⟩
  have hDom : dom s = insert (insert (zfNat.{u} k) (zfNat.{u} k))
      (insert (zfNat.{u} k) (zfNat.{u} k)) := dom_eq_of_isFunc hsF
  refine ⟨⟨s, hsFin, ⟨hsFin, fun i hi => hDom.symm ▸ hi, fun i hi => hDom ▸ hi,
    hsMem 0 (by omega), fun i hi i' hi' hEq a ha hia b hb hab c hc hi'c => ?_⟩, hsMem⟩, hUniq⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hi)
  have hjLt : j < k + 1 := zfNat_mem_iff.mp hi
  have hi'Eq : i' = zfNat.{u} (j + 1) := hEq
  subst hi'Eq
  have haEq : a = zfNat.{u} (rndIterNat f j) :=
    (isFunction_of_isFunc hsF).2 _ a _ hia (hsMem j (by omega))
  have hcEq : c = zfNat.{u} (rndIterNat f (j + 1)) :=
    (isFunction_of_isFunc hsF).2 _ c _ hi'c (hsMem (j + 1) (by omega))
  obtain ⟨bv, hbvApp, hstep⟩ := rndIterNat_step hfF j
  have hbEq : b = zfNat.{u} bv := by
    rw [haEq] at hab
    exact (apply_eq_of_mem (isFunction_of_isFunc hfF) hab).symm.trans hbvApp
  rw [haEq, hbEq, hcEq, hstep]
  refine ⟨zfNat_mem_iff.mpr (by omega), zfNat_mem_iff.mpr (by omega), fun d hd => ?_⟩
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hd)
  have hrLt : r < max (rndIterNat f j) bv + 1 := zfNat_mem_iff.mp hd
  by_cases h1 : r ≤ rndIterNat f j
  · left; intro z hz
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega r) hz)
    exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
  · right; intro z hz
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega r) hz)
    exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)

/-- Given a family `𝒟 ⊆ omegaFunsIn M` of size `≤ ℵ₁^M`, build the corresponding family `𝒮 ∈ M` of
interval-parity subsets of `ω` of size `≤ ℵ₁^M`. -/
theorem rnd_build_split_family {𝒟 : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M)
    (h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M)) (h𝒟Sub : 𝒟 ⊆ omegaFunsIn M) :
    ∃ 𝒮 ∈ M, HasInjectionIn M 𝒮 (aleph1In M) ∧
      (∀ S ∈ 𝒮, IsInfiniteSubOmega S) ∧
      ∀ f ∈ 𝒟, ∃ S ∈ 𝒮, ∀ m : ℕ,
        zfNat.{u} m ∈ S ↔
          ∃ k : ℕ, k % 2 = 0 ∧ rndIterNat f k ≤ m ∧ m < rndIterNat f (k + 1) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hFinW := finSeqs_mem_of_mem (M := M) hW
  obtain ⟨par, hParM, hParFn, hParDom, hParVal⟩ := exists_omega_parity (M := M)
  let InSplit (f x : ZFSet.{u}) : Prop :=
    ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair k ∅ ∈ par ∧
    ∃ k1 ∈ ZFSet.omega.{u}, k1 = insert k k ∧
    ∃ k2 ∈ ZFSet.omega.{u}, k2 = insert k1 k1 ∧
    ∃ s ∈ finSeqs ZFSet.omega.{u},
      (∀ i ∈ k2, i ∈ dom s) ∧ (∀ i ∈ dom s, i ∈ k2) ∧ ZFSet.pair ∅ ∅ ∈ s ∧
      (∀ i ∈ k1, ∀ i' ∈ k2, i' = insert i i →
        ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair i a ∈ s →
        ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair a b ∈ f →
        ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair i' c ∈ s →
          a ∈ c ∧ b ∈ c ∧ ∀ d ∈ c, d ⊆ a ∨ d ⊆ b) ∧
      ∃ u ∈ ZFSet.omega.{u}, ZFSet.pair k u ∈ s ∧ u ⊆ x ∧
      ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair k1 v ∈ s ∧ x ∈ v
  have hInSplitRaw (fIdx xIdx wIdx parIdx zeroIdx finIdx : ℕ) :
      PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ wIdx, ZFSet.pair k (ρ zeroIdx) ∈ ρ parIdx ∧
        ∃ k1 ∈ ρ wIdx, k1 = insert k k ∧
        ∃ k2 ∈ ρ wIdx, k2 = insert k1 k1 ∧
        ∃ s ∈ ρ finIdx,
          (∀ i ∈ k2, i ∈ dom s) ∧ (∀ i ∈ dom s, i ∈ k2) ∧ ZFSet.pair (ρ zeroIdx) (ρ zeroIdx) ∈ s ∧
          (∀ i ∈ k1, ∀ i' ∈ k2, i' = insert i i →
            ∀ a ∈ ρ wIdx, ZFSet.pair i a ∈ s →
            ∀ b ∈ ρ wIdx, ZFSet.pair a b ∈ ρ fIdx →
            ∀ c ∈ ρ wIdx, ZFSet.pair i' c ∈ s →
              a ∈ c ∧ b ∈ c ∧ ∀ d ∈ c, d ⊆ a ∨ d ⊆ b) ∧
          ∃ u ∈ ρ wIdx, ZFSet.pair k u ∈ s ∧ u ⊆ ρ xIdx ∧
          ∃ v ∈ ρ wIdx, ZFSet.pair k1 v ∈ s ∧ ρ xIdx ∈ v) :=
    PureDelta0.bex wIdx ((PureDelta0.pair_mem 0 (zeroIdx + 1) (parIdx + 1)).and
      (PureDelta0.bex (wIdx + 1) ((PureDelta0.isSucc 1 0).and
        (PureDelta0.bex (wIdx + 2) ((PureDelta0.isSucc 1 0).and
          (PureDelta0.bex (finIdx + 3)
            ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
             ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
              ((PureDelta0.pair_mem (zeroIdx + 4) (zeroIdx + 4) 0).and
               ((PureDelta0.ball 2 (PureDelta0.ball 2 ((PureDelta0.isSucc 1 0).imp
                  (PureDelta0.ball (wIdx + 6) ((PureDelta0.pair_mem 2 0 3).imp
                    (PureDelta0.ball (wIdx + 7) ((PureDelta0.pair_mem 1 0 (fIdx + 8)).imp
                      (PureDelta0.ball (wIdx + 8) ((PureDelta0.pair_mem 3 0 5).imp
                        ((PureDelta0.mem 2 0).and ((PureDelta0.mem 1 0).and
                          (PureDelta0.ball 0 ((PureDelta0.subset 0 3).or
                            (PureDelta0.subset 0 2)))))))))))))).and
                (PureDelta0.bex (wIdx + 4) ((PureDelta0.pair_mem 4 0 1).and
                  ((PureDelta0.subset 0 (xIdx + 5)).and
                   (PureDelta0.bex (wIdx + 5) ((PureDelta0.pair_mem 4 0 2).and
                     (PureDelta0.mem (xIdx + 6) 0))))))))))))))))
  have hInSplitIff : ∀ f ∈ 𝒟, ∀ m : ℕ,
      InSplit f (zfNat.{u} m) ↔
        ∃ k : ℕ, k % 2 = 0 ∧ rndIterNat f k ≤ m ∧ m < rndIterNat f (k + 1) := by
    intro f hf𝒟 m
    have hfF := (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2
    constructor
    · rintro ⟨kW, hkW, hPar0, k1, _, rfl, k2, _, rfl, s, hsFin, hd1, hd2, h0, hRec,
        u, huW, hku, hux, v, hvW, hk1v, hxv⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
      have hParEq := (apply_eq_of_mem hParFn hPar0).symm.trans (hParVal k)
      have hEven : k % 2 = 0 := by
        split_ifs at hParEq with he
        · exact he
        · exact (ZFSet.notMem_empty (zfNat.{u} 0)
            (hParEq.symm ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
      have hPref : rndIterPrefix f (zfNat k) s := ⟨hsFin, hd1, hd2, h0, hRec⟩
      have huEq := (rndIterPrefix_exists_unique hfF k).2 s hPref k (by omega) u hku
      have hvEq := (rndIterPrefix_exists_unique hfF k).2 s hPref (k + 1) (by omega) v hk1v
      rw [huEq] at hux; rw [hvEq] at hxv
      refine ⟨k, hEven, ?_, zfNat_mem_iff.mp hxv⟩
      by_contra hlt
      exact ZFSet.mem_irrefl _ (hux (zfNat_mem_iff.mpr (by omega : m < rndIterNat f k)))
    · rintro ⟨k, hEven, hle, hlt⟩
      obtain ⟨⟨s, hsFin, hPref, hsMem⟩, _⟩ := rndIterPrefix_exists_unique hfF k
      have hPar0 : ZFSet.pair (zfNat.{u} k) ∅ ∈ par := by
        have hVal : apply par (zfNat.{u} k) = ∅ := by
          rw [hParVal k]; simp only [hEven, ↓reduceIte]
        exact hVal ▸ pair_apply_mem hParFn (hParDom.symm ▸ zfNat_mem_omega k)
      refine ⟨zfNat k, zfNat_mem_omega k, hPar0, zfNat (k + 1), zfNat_mem_omega (k + 1), rfl,
        zfNat (k + 2), zfNat_mem_omega (k + 2), rfl, s, hsFin, hPref.2.1, hPref.2.2.1,
        hPref.2.2.2.1, hPref.2.2.2.2, zfNat (rndIterNat f k), zfNat_mem_omega _,
        hsMem k (by omega), fun z hz => ?_, zfNat (rndIterNat f (k + 1)), zfNat_mem_omega _,
        hsMem (k + 1) (by omega), zfNat_mem_iff.mpr hlt⟩
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hz)
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
  let splitOf (f : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x => InSplit f x) ZFSet.omega.{u}
  have hSplitMem : ∀ f ∈ 𝒟, splitOf f ∈ M := fun f hf𝒟 => by
    have hfM := TransitiveModel.trans h𝒟M hf𝒟
    have hD1 := (hInSplitRaw 1 0 2 3 4 5).toDefinable1 (M := M)
      [f, ZFSet.omega, par, ∅, finSeqs ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hfM
        · exact hW
        · exact hParM
        · exact TransitiveModel.empty_mem M
        · exact hFinW)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [InSplit, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hW
  let Φ := ZFSet.sep (fun pr => ∃ f ∈ 𝒟, ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
      pr = ZFSet.pair f S ∧ (∀ x ∈ S, InSplit f x) ∧ ∀ x ∈ ZFSet.omega.{u}, InSplit f x → x ∈ S)
    (ZFSet.prod 𝒟 (TransitiveModel.powersetIn M ZFSet.omega))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair f S ∧
          (∀ x ∈ S, ∃ k ∈ ρ 3, ZFSet.pair k (ρ 5) ∈ ρ 4 ∧
            ∃ k1 ∈ ρ 3, k1 = insert k k ∧ ∃ k2 ∈ ρ 3, k2 = insert k1 k1 ∧
            ∃ s ∈ ρ 6, (∀ i ∈ k2, i ∈ dom s) ∧ (∀ i ∈ dom s, i ∈ k2) ∧
              ZFSet.pair (ρ 5) (ρ 5) ∈ s ∧
              (∀ i ∈ k1, ∀ i' ∈ k2, i' = insert i i →
                ∀ a ∈ ρ 3, ZFSet.pair i a ∈ s → ∀ b ∈ ρ 3, ZFSet.pair a b ∈ f →
                ∀ c ∈ ρ 3, ZFSet.pair i' c ∈ s → a ∈ c ∧ b ∈ c ∧ ∀ d ∈ c, d ⊆ a ∨ d ⊆ b) ∧
              ∃ u ∈ ρ 3, ZFSet.pair k u ∈ s ∧ u ⊆ x ∧
              ∃ v ∈ ρ 3, ZFSet.pair k1 v ∈ s ∧ x ∈ v) ∧
          ∀ x ∈ ρ 3,
            (∃ k ∈ ρ 3, ZFSet.pair k (ρ 5) ∈ ρ 4 ∧
              ∃ k1 ∈ ρ 3, k1 = insert k k ∧ ∃ k2 ∈ ρ 3, k2 = insert k1 k1 ∧
              ∃ s ∈ ρ 6, (∀ i ∈ k2, i ∈ dom s) ∧ (∀ i ∈ dom s, i ∈ k2) ∧
                ZFSet.pair (ρ 5) (ρ 5) ∈ s ∧
                (∀ i ∈ k1, ∀ i' ∈ k2, i' = insert i i →
                  ∀ a ∈ ρ 3, ZFSet.pair i a ∈ s → ∀ b ∈ ρ 3, ZFSet.pair a b ∈ f →
                  ∀ c ∈ ρ 3, ZFSet.pair i' c ∈ s → a ∈ c ∧ b ∈ c ∧ ∀ d ∈ c, d ⊆ a ∨ d ⊆ b) ∧
                ∃ u ∈ ρ 3, ZFSet.pair k u ∈ s ∧ u ⊆ x ∧
                ∃ v ∈ ρ 3, ZFSet.pair k1 v ∈ s ∧ x ∈ v) → x ∈ S) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (hInSplitRaw 2 0 6 7 8 9)).and
         (PureDelta0.ball 5 ((hInSplitRaw 2 0 6 7 8 9).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [𝒟, TransitiveModel.powersetIn M ZFSet.omega, ZFSet.omega, par, ∅, finSeqs ZFSet.omega]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact h𝒟M
        · exact hPW
        · exact hW
        · exact hParM
        · exact TransitiveModel.empty_mem M
        · exact hFinW)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [InSplit, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h𝒟M hPW)
  let 𝒮 := ran Φ
  have h𝒮M : 𝒮 ∈ M := ran_mem hΦM
  have hΦFunc : ZFSet.IsFunc 𝒟 𝒮 Φ := by
    refine ⟨fun pr hpr => by
        obtain ⟨f, hf, S, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hf, mem_ran.mpr ⟨f, hpr⟩⟩,
      fun f hf𝒟 => ?_⟩
    have hSP : splitOf f ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hSplitMem f hf𝒟, ZFSet.sep_subset⟩
    refine ⟨splitOf f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf𝒟, hSP⟩,
      f, hf𝒟, splitOf f, hSP, rfl, fun x hx => (ZFSet.mem_sep.mp hx).2,
      fun x hxW hxI => ZFSet.mem_sep.mpr ⟨hxW, hxI⟩⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, hS'P, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    ext x; rw [ZFSet.mem_sep]
    exact ⟨fun hx => ⟨((TransitiveModel.mem_powersetIn hW).mp hS'P).2 hx, h1 x hx⟩,
      fun ⟨hxW, hxI⟩ => h2 x hxW hxI⟩
  have h𝒮Inj : HasInjectionIn M 𝒮 (aleph1In M) :=
    hasInjectionIn_trans h𝒮M h𝒟M aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn h𝒮M h𝒟M ⟨Φ, hΦM, hΦFunc, fun S hS =>
        let ⟨f, hfS⟩ := mem_ran.mp hS
        ⟨f, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hfS)).1, hfS⟩⟩) h𝒟Inj
  have hMem𝒮 : ∀ S, S ∈ 𝒮 ↔ ∃ f ∈ 𝒟, S = splitOf f := by
    intro S; constructor
    · intro hS
      obtain ⟨f, hfS⟩ := mem_ran.mp hS
      obtain ⟨_, _, hf𝒟, _, hSP, hp, h1, h2⟩ := ZFSet.mem_sep.mp hfS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      refine ⟨f, hf𝒟, ZFSet.ext fun x => ?_⟩
      rw [ZFSet.mem_sep]
      exact ⟨fun hx => ⟨((TransitiveModel.mem_powersetIn hW).mp hSP).2 hx, h1 x hx⟩,
        fun ⟨hxW, hxI⟩ => h2 x hxW hxI⟩
    · rintro ⟨f, hf𝒟, rfl⟩
      have hSP : splitOf f ∈ TransitiveModel.powersetIn M ZFSet.omega :=
        (TransitiveModel.mem_powersetIn hW).mpr ⟨hSplitMem f hf𝒟, ZFSet.sep_subset⟩
      exact mem_ran.mpr ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf𝒟, hSP⟩,
        f, hf𝒟, splitOf f, hSP, rfl, fun x hx => (ZFSet.mem_sep.mp hx).2,
        fun x hxW hxI => ZFSet.mem_sep.mpr ⟨hxW, hxI⟩⟩⟩
  refine ⟨𝒮, h𝒮M, h𝒮Inj, fun S hS𝒮 => ?_, fun f hf𝒟 =>
    ⟨splitOf f, (hMem𝒮 _).mpr ⟨f, hf𝒟, rfl⟩, fun m => by
      simp only [splitOf, ZFSet.mem_sep, zfNat_mem_omega, true_and]
      exact hInSplitIff f hf𝒟 m⟩⟩
  obtain ⟨f, hf𝒟, rfl⟩ := (hMem𝒮 S).mp hS𝒮
  have hfF := (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2
  refine ⟨ZFSet.sep_subset, fun N hNW => ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hNW
  let k := 2 * (n + 1)
  have hMem : zfNat.{u} (rndIterNat f k) ∈ splitOf f :=
    ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _, (hInSplitIff f hf𝒟 _).mpr
      ⟨k, by omega, le_rfl, rndIterNat_strictMono hfF (Nat.lt_succ_self k)⟩⟩
  exact ⟨zfNat (rndIterNat f k), hMem,
    zfNat_mem_iff.mpr (by have := rndIterNat_ge_self hfF k; omega)⟩

/-- `𝔡 = ℵ₁` implies `𝔰 = ℵ₁`. -/
theorem dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In
    (hD : DominatingNumberEqAleph1In M) : SplittingNumberEqAleph1In M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩ := hD
  obtain ⟨𝒮, h𝒮M, h𝒮Inj, h𝒮Inf, h𝒮Mem⟩ := rnd_build_split_family h𝒟M h𝒟Inj h𝒟Sub
  refine ⟨𝒮, h𝒮M, h𝒮Inf, h𝒮Inj, fun Y hYP hYInf => ?_⟩
  obtain ⟨hYM, _⟩ := (TransitiveModel.mem_powersetIn hW).mp hYP
  let gY := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ Y, pr = ZFSet.pair n y ∧
      n ∈ y ∧ ∀ y' ∈ Y, n ∈ y' → y ⊆ y') (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hgYM : gY ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair n y ∧ n ∈ y ∧
          ∀ y' ∈ ρ 2, n ∈ y' → y ⊆ y') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.mem 1 0).and
          (PureDelta0.ball 4 ((PureDelta0.mem 2 0).imp (PureDelta0.subset 1 0))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, Y] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hW)
  have hgYFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} gY := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    obtain ⟨y₀, hy₀Y, hny₀⟩ := hYInf.2 n hnW
    let Q : Set Ordinal.{u} := { rk | ∃ y ∈ Y, rk = y.rank ∧ n ∈ y }
    obtain ⟨y, hyY, hyrk, hny⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q ⟨y₀.rank, y₀, hy₀Y, rfl, hny₀⟩
    have hMin : ∀ y' ∈ Y, n ∈ y' → y ⊆ y' := fun y' hy' hny' => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (hYInf.1 hyY))
          (isOrdinal_omega.mem (hYInf.1 hy')) with hlt | rfl | hgt
      · exact (isOrdinal_omega.mem (hYInf.1 hy')).isTransitive _ hlt
      · exact fun _ h => h
      · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
          ⟨y', hy', rfl, hny'⟩ (hyrk ▸ ZFSet.rank_lt_of_mem hgt)).elim
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hYInf.1 hyY⟩,
      n, hnW, y, hyY, rfl, hny, hMin⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, _, hy'Y, hp, hny', hMin'⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.ext fun z => ⟨fun hz => hMin' y hyY hny hz, fun hz => hMin y' hy'Y hny' hz⟩
  obtain ⟨f, hf𝒟, N, hNW, hDom⟩ := h𝒟Dom gY (mem_omegaFunsIn.mpr ⟨hgYM, hgYFunc⟩)
  have hfF := (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2
  obtain ⟨k₀, rfl⟩ := mem_omega_iff.mp hNW
  obtain ⟨S, hS𝒮, hSMem⟩ := h𝒮Mem f hf𝒟
  have hHit : ∀ k : ℕ, k₀ ≤ k →
      ∃ y : ℕ, zfNat.{u} y ∈ Y ∧ rndIterNat f k < y ∧ y < rndIterNat f (k + 1) := by
    intro k hk
    let a := rndIterNat f k
    have haGe : k₀ ≤ a := le_trans hk (rndIterNat_ge_self hfF k)
    have haSub : zfNat.{u} k₀ ⊆ zfNat.{u} a := fun z hz => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₀) hz)
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
    have hPair := pair_apply_mem (isFunction_of_isFunc hgYFunc)
      ((dom_eq_of_isFunc hgYFunc).symm ▸ zfNat_mem_omega a)
    obtain ⟨_, _, _, yZ, hyZY, hp, hay, _⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨haEq, hyEq⟩ := ZFSet.pair_inj.mp hp
    have hyW : yZ ∈ ZFSet.omega := hYInf.1 hyZY
    obtain ⟨y, rfl⟩ := mem_omega_iff.mp hyW
    have hgApp : apply gY (zfNat.{u} a) = zfNat.{u} y := hyEq
    have hLe := hDom (zfNat a) (zfNat_mem_omega a) haSub
    rw [hgApp] at hLe
    obtain ⟨b, hbApp, hstep⟩ := rndIterNat_step hfF k
    rw [hbApp] at hLe
    have hyLeB : y ≤ b := by
      by_contra hgt
      exact ZFSet.mem_irrefl _ (hLe (zfNat_mem_iff.mpr (by omega : b < y)))
    exact ⟨y, hyZY, zfNat_mem_iff.mp (haEq ▸ hay), by omega⟩
  refine ⟨S, hS𝒮,
    ⟨fun z hz => hYInf.1 (ZFSet.mem_inter.mp hz).1, fun M₀ hM₀W => ?_⟩,
    ⟨fun z hz => hYInf.1 (ZFSet.mem_sdiff.mp hz).1, fun M₀ hM₀W => ?_⟩⟩
  · obtain ⟨m₀, rfl⟩ := mem_omega_iff.mp hM₀W
    let k := 2 * (max k₀ m₀ + 1)
    obtain ⟨y, hyY, hgt, hlt⟩ := hHit k (by omega)
    refine ⟨zfNat y, ZFSet.mem_inter.mpr ⟨hyY, (hSMem y).mpr ⟨k, by omega, le_of_lt hgt, hlt⟩⟩,
      zfNat_mem_iff.mpr (by have := rndIterNat_ge_self hfF k; omega)⟩
  · obtain ⟨m₀, rfl⟩ := mem_omega_iff.mp hM₀W
    let k := 2 * (max k₀ m₀ + 1) + 1
    obtain ⟨y, hyY, hgt, hlt⟩ := hHit k (by omega)
    refine ⟨zfNat y, ZFSet.mem_sdiff.mpr ⟨hyY, fun hyS => ?_⟩,
      zfNat_mem_iff.mpr (by have := rndIterNat_ge_self hfF k; omega)⟩
    obtain ⟨j, hjEven, hjle, hjlt⟩ := (hSMem y).mp hyS
    have hjk : j ≠ k := by omega
    rcases Nat.lt_or_gt_of_ne hjk with h1 | h2
    · have hle' : rndIterNat f (j + 1) ≤ rndIterNat f k := by
        rcases Nat.eq_or_lt_of_le (Nat.succ_le_of_lt h1) with hEq | hLt
        · rw [← Nat.succ_eq_add_one, hEq]
        · exact le_of_lt (rndIterNat_strictMono hfF hLt)
      omega
    · have hle' : rndIterNat f (k + 1) ≤ rndIterNat f j := by
        rcases Nat.eq_or_lt_of_le (Nat.succ_le_of_lt h2) with hEq | hLt
        · rw [← Nat.succ_eq_add_one, hEq]
        · exact le_of_lt (rndIterNat_strictMono hfF hLt)
      omega

/-- `MA(ℵ₁)` implies `¬ (𝔡 = ℵ₁)` (since `𝔡 = ℵ₁ → 𝔟 = ℵ₁` and `MA(ℵ₁) → ¬ (𝔟 = ℵ₁)`). -/
theorem martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In
    (hMA : MartinAxiomAleph1In M) : ¬ DominatingNumberEqAleph1In M :=
  fun hD => martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
    (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hD)

end DominatingNumber

end TopologyByExample.Forcing
