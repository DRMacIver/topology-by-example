/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AxiomConsistency
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import Mathlib.Tactic.TypeStar

/-!
# Dominating Number (`𝔡 = ℵ₁`) and Cohen Separation

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ## Part 1: Dominating Number (`𝔡 = ℵ₁`), ZFC Implications, and Cohen Separation -/

section DominatingNumber

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `𝒟` is a dominating family in `(ω^ω, ≤*)` inside `M`. -/
def IsDominatingIn (M : Set ZFSet.{u}) [TransitiveModel M] (𝒟 : ZFSet.{u}) : Prop :=
  𝒟 ⊆ omegaFunsIn M ∧ ∀ g ∈ omegaFunsIn M, ∃ f ∈ 𝒟, EventuallyLe g f

/-- `𝔡 = ℵ₁` inside `M`: there is a dominating family in `ω^ω` of size `≤ ℵ₁` (since `ℵ₁ ≤ 𝔡`
always holds in ZFC). -/
def DominatingNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ IsDominatingIn M 𝒟

/-- Helper: `omegaFunsIn M` injects into `𝒫^M(ω)` inside any `[TransitiveModel M]`. -/
private theorem rnd_hasInjectionIn_omegaFunsIn_powerset :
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

/-- Helper: for any `g ∈ omegaFunsIn M`, its pointwise successor `n ↦ g(n) + 1` lies in
`omegaFunsIn M`. -/
private theorem rnd_exists_succ_fun {g : ZFSet.{u}} (hg : g ∈ omegaFunsIn M) :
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

/-- Parity function `par : ω → {0, 1}` inside `M` (`par(n) = 0` for even `n`, `1` for odd `n`). -/
private theorem rnd_exists_omega_parity :
    ∃ par ∈ M, IsFunction par ∧ dom par = ZFSet.omega ∧
      ∀ n : ℕ, apply par (zfNat.{u} n) = if n % 2 = 0 then ∅ else zfNat.{u} 1 := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let parStep : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if ∃ k ∈ n, n = insert k k ∧ ZFSet.pair k ∅ ∈ r then zfNat.{u} 1 else ∅
  have hParDef : Definable3 M (fun n r y => y = parStep n r) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ZFSet.pair k (ρ 3) ∈ ρ 1) ∧ ρ 2 = ρ 4) ∨
        ((∀ k ∈ ρ 0, ¬ (ρ 0 = insert k k ∧ ZFSet.pair k (ρ 3) ∈ ρ 1)) ∧ ρ 2 = ρ 3)) :=
      (((PureDelta0.bex 0 ((PureDelta0.isSucc 0 1).and (PureDelta0.pair_mem 0 4 2))).and
        (PureDelta0.eq 2 4)).or
       ((PureDelta0.ball 0 (((PureDelta0.isSucc 0 1).and (PureDelta0.pair_mem 0 4 2)).not)).and
        (PureDelta0.eq 2 3)))
    have hD := hRaw.toDefinable3 (M := M) [∅, zfNat.{u} 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact TransitiveModel.empty_mem M
      · exact TransitiveModel.trans hW (zfNat_mem_omega 1))
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    dsimp only [parStep]; split_ifs with h
    · exact ⟨fun h' => h'.elim And.right (fun ⟨hno, _⟩ =>
        let ⟨k, hk, h1, h2⟩ := h; (hno k hk ⟨h1, h2⟩).elim),
        fun hEq => Or.inl ⟨h, hEq⟩⟩
    · exact ⟨fun h' => h'.elim (fun ⟨hex, _⟩ => (h hex).elim) And.right,
        fun hEq => Or.inr ⟨fun k hk ⟨h1, h2⟩ => h ⟨k, hk, h1, h2⟩, hEq⟩⟩
  have hParMem : ∀ n ∈ M, ∀ r ∈ M, parStep n r ∈ M := fun _ _ _ _ => by
    dsimp only [parStep]; split_ifs
    · exact TransitiveModel.trans hW (zfNat_mem_omega 1)
    · exact TransitiveModel.empty_mem M
  let par := wfRecGraph parStep ZFSet.omega
  have hParM : par ∈ M := wfRecGraph_mem hParMem hParDef hW
  have hParFn : IsFunction par := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl
  have hParDom : dom par = ZFSet.omega := by
    ext n; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      obtain ⟨n', hn', hp⟩ := mem_wfRecGraph.mp hy
      exact (ZFSet.pair_inj.mp hp).1 ▸ hn'
    · intro hn; exact ⟨wfRec parStep n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩
  refine ⟨par, hParM, hParFn, hParDom, fun n => ?_⟩
  induction n with
  | zero =>
    have hApp := apply_eq_of_mem hParFn (mem_wfRecGraph.mpr ⟨∅, ZFSet.omega_zero, rfl⟩)
    change apply par ∅ = _
    rw [hApp, wfRec_eq]; dsimp only [parStep]; simp
  | succ n ih =>
    have hApp := apply_eq_of_mem hParFn
      (mem_wfRecGraph.mpr ⟨zfNat (n + 1), zfNat_mem_omega (n + 1), rfl⟩)
    rw [hApp, wfRec_eq]; dsimp only [parStep]
    have hIff : (∃ k ∈ zfNat.{u} (n + 1), zfNat.{u} (n + 1) = insert k k ∧
        ZFSet.pair k ∅ ∈ wfRecGraph parStep (zfNat.{u} (n + 1))) ↔ n % 2 = 0 := by
      constructor
      · rintro ⟨k, hk, hEq, hMem⟩
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hk)
        have hjn : j = n := Nat.succ.inj (zfNat_injective hEq.symm)
        subst hjn
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hMem
        obtain ⟨rfl, h0⟩ := ZFSet.pair_inj.mp hp
        have hVal := (apply_eq_of_mem hParFn (mem_wfRecGraph.mpr
          ⟨zfNat j, zfNat_mem_omega j, rfl⟩)).trans h0.symm
        rw [ih] at hVal; split_ifs at hVal with hm
        · exact hm
        · exact (ZFSet.notMem_empty (zfNat.{u} 0)
            (hVal ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
      · intro hm
        refine ⟨zfNat n, ZFSet.mem_insert _ _, rfl, ?_⟩
        have hVal : wfRec parStep (zfNat n) = ∅ := by
          rw [← apply_eq_of_mem hParFn
            (mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩), ih]
          simp [hm]
        exact mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, hVal ▸ rfl⟩
    have hModSucc : (n + 1) % 2 = 0 ↔ n % 2 ≠ 0 := by omega
    split_ifs with h1 h2 h2
    · exact (hModSucc.mp h2 (hIff.mp h1)).elim
    · rfl
    · rfl
    · exact (h1 (hIff.mpr (Classical.not_not.mp (mt hModSucc.mpr h2)))).elim

/-- Helper: finite-prefix specification of the strictly increasing iterate `iter(0) = 0`,
`iter(i + 1) = max(iter(i), f(iter(i))) + 1` for `f ∈ omegaFunsIn M`. -/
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

/-- Helper: meta-level iterate `iterNat f n : ℕ` corresponding to `rndIterPrefix`. -/
private def rndIterNat (f : ZFSet.{u}) : ℕ → ℕ
  | 0 => 0
  | n + 1 =>
    open Classical in
    let a := rndIterNat f n
    let b := if h : ∃ m : ℕ, apply f (zfNat.{u} a) = zfNat.{u} m then Classical.choose h else 0
    max a b + 1

private theorem rndIterNat_step {f : ZFSet.{u}} (hfF : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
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

private theorem rndIterNat_strictMono {f : ZFSet.{u}}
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

private theorem rndIterNat_ge_self {f : ZFSet.{u}}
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

/-- Helper: given a family `𝒟 ⊆ omegaFunsIn M` of size `≤ ℵ₁^M`, build the corresponding family
`𝒮 ∈ M` of interval-parity subsets of `ω` of size `≤ ℵ₁^M`. -/
private theorem rnd_build_split_family {𝒟 : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M)
    (h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M)) (h𝒟Sub : 𝒟 ⊆ omegaFunsIn M) :
    ∃ 𝒮 ∈ M, HasInjectionIn M 𝒮 (aleph1In M) ∧
      (∀ S ∈ 𝒮, IsInfiniteSubOmega S) ∧
      ∀ f ∈ 𝒟, ∃ S ∈ 𝒮, ∀ m : ℕ,
        zfNat.{u} m ∈ S ↔
          ∃ k : ℕ, k % 2 = 0 ∧ rndIterNat f k ≤ m ∧ m < rndIterNat f (k + 1) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hFinW := finSeqs_mem_of_mem (M := M) hW
  obtain ⟨par, hParM, hParFn, hParDom, hParVal⟩ := rnd_exists_omega_parity (M := M)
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

/-- **Van Douwen's inequality `𝔰 ≤ 𝔡` inside `M`**: `𝔡 = ℵ₁` implies `𝔰 = ℵ₁`. -/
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

/-! ### Cohen Separation: `¬ (𝔡 = ℵ₁)` in `M[Add(ω, κ)]` for `|κ| ≥ ℵ₂` -/

/-- Helper: support of a nice antichain map `Φ : (ω₁ × (ω × ω)) → antichainsIn M (Add(ω, κ))`
has size `≤ ℵ₁^M` inside `M`. -/
private theorem rnd_cohen_family_support_aleph1 {κ Φ : ZFSet.{u}} (hκM : κ ∈ M)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M
      (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun ξ =>
      ∃ u ∈ ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      ∃ p ∈ apply Φ u, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
    I ∈ M ∧ HasInjectionIn M I (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hWW := TransitiveModel.prod_mem hW hW
  let Dom := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem h1M hWW
  let poset := cohenPoset M κ hκM
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  have hDomInj1 : HasInjectionIn M Dom (aleph1In M) :=
    hasInjectionIn_trans hDomM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M hWW h1M h1M (hasInjectionIn_refl h1M)
        (hasInjectionIn_trans hWW hW h1M hasInjectionIn_omega_prod_omega
          (hasInjectionIn_of_subset hW omega_subset_aleph1In)))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  let U := ZFSet.sUnion (ran Φ)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hΦM)
  have hRanInj1 : HasInjectionIn M (ran Φ) (aleph1In M) :=
    hasInjectionIn_trans (ran_mem hΦM) hDomM h1M
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hΦM) hDomM
        ⟨Φ, hΦM, ⟨fun z hz => by
          obtain ⟨u, hu, A, _, rfl⟩ := ZFSet.mem_prod.mp (hΦFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hz⟩⟩, hΦFunc.2⟩,
         fun A hA => let ⟨u, huA⟩ := mem_ran.mp hA
          ⟨u, (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1, huA⟩⟩) hDomInj1
  have hUInj1 : HasInjectionIn M U (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 (ran_mem hΦM) hRanInj1 fun A hA => by
      obtain ⟨u, huA⟩ := mem_ran.mp hA
      obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2
      exact hasInjectionIn_trans hAM hW h1M (cohenPoset_hasCCC hκM A hAM hAnti)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  let E := ZFSet.sUnion U
  have hEM : E ∈ M := TransitiveModel.sUnion_mem hUM
  have hEInj1 : HasInjectionIn M E (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 hUM hUInj1 fun p hpU => by
      obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨u, huA⟩ := mem_ran.mp hAF
      have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2).2.1 hpA
      obtain ⟨hpM, _, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
      have hDomCnt : IsCountableIn M (dom p) := isCountableIn_of_isFiniteIn (dom_mem hpM) hpFin
      let g := ZFSet.sep (fun pr => ∃ x ∈ dom p, ∃ z ∈ p, ∃ y ∈ ran p,
          pr = ZFSet.pair x z ∧ z = ZFSet.pair x y) (ZFSet.prod (dom p) p)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ z ∈ ρ 2, ∃ y ∈ ρ 3, ρ 0 = ZFSet.pair x z ∧ z = ZFSet.pair x y) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.isPair 2 1 3).and (PureDelta0.isPair 2 0 1))))
        have hD1 := hRaw.toDefinable1 (M := M) [dom p, p, ran p] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact dom_mem hpM
          · exact hpM
          · exact ran_mem hpM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem (dom_mem hpM) hpM)
      have hpCnt : IsCountableIn M p :=
        isCountableIn_of_hasSurjectionIn hpM (dom_mem hpM)
          ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => by
          obtain ⟨y, hxy⟩ := mem_dom.mp hx
          refine ⟨ZFSet.pair x y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxy⟩,
            x, hx, ZFSet.pair x y, hxy, y, mem_ran.mpr ⟨x, hxy⟩, rfl, rfl⟩, fun z hz => ?_⟩
          obtain ⟨_, _, _, _, hz', y', _, hpr, rfl⟩ := ZFSet.mem_sep.mp hz
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
          rw [hpFn.2 x y' y hz' hxy]⟩, fun z hz => by
          obtain ⟨x, y, rfl⟩ := hpFn.1 z hz
          exact ⟨x, mem_dom.mpr ⟨y, hz⟩, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨mem_dom.mpr ⟨y, hz⟩, hz⟩, x, mem_dom.mpr ⟨y, hz⟩, ZFSet.pair x y, hz, y,
            mem_ran.mpr ⟨x, hz⟩, rfl, rfl⟩⟩⟩ hDomCnt
      exact hasInjectionIn_trans hpM hW h1M hpCnt
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  let I := ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
  have hIEq : I = ZFSet.sep (fun ξ => ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ m) b ∈ E) κ := by
    ext ξ; simp only [I, ZFSet.mem_sep]
    refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨u, hu, p, hp, m, hm, b, hb, hmem⟩
      have huPair := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ hu)
      exact ⟨m, hm, b, hb, ZFSet.mem_sUnion.mpr ⟨p,
        ZFSet.mem_sUnion.mpr ⟨apply Φ u, mem_ran.mpr ⟨u, huPair⟩, hp⟩, hmem⟩⟩
    · rintro ⟨m, hm, b, hb, hmem⟩
      obtain ⟨p, hpU, hpm⟩ := ZFSet.mem_sUnion.mp hmem
      obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨u, huA⟩ := mem_ran.mp hAF
      have huDom := (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1
      have hAEq : apply Φ u = A := apply_eq_of_mem (isFunction_of_isFunc hΦFunc) huA
      exact ⟨u, huDom, p, hAEq.symm ▸ hpA, m, hm, b, hb, hpm⟩
  have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
    (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
  have hIM : I ∈ M := by
    rw [hIEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ b ∈ ρ 2, ∃ z ∈ ρ 3, z = ZFSet.pair (ZFSet.pair (ρ 0) m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 3 2 1 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, zfNat.{u} 2, E] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun m => and_congr_right fun _ => exists_congr fun b =>
        and_congr_right fun _ => ⟨fun ⟨z, hz, hEq⟩ => hEq ▸ hz, fun hz => ⟨_, hz, rfl⟩⟩) hκM
  let E₀ := ZFSet.sep (fun z => ∃ ξ ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair ξ m) b) E
  have hE₀M : E₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair ξ m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hEM
  let proj := ZFSet.sep (fun pr => ∃ z ∈ E₀, ∃ ξ ∈ I, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, pr = ZFSet.pair z ξ ∧ z = ZFSet.pair (ZFSet.pair ξ m) b) (ZFSet.prod E₀ I)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ ξ ∈ ρ 2, ∃ m ∈ ρ 3, ∃ b ∈ ρ 4,
          ρ 0 = ZFSet.pair z ξ ∧ z = ZFSet.pair (ZFSet.pair ξ m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
        ((PureDelta0.isPair 3 2 4).and (hPP 2 1 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [E₀, I, ZFSet.omega, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hE₀M hIM)
  have hSurj : HasSurjectionIn M E₀ I := by
    refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun ξ hξ => ?_⟩
    · obtain ⟨_, ξ, hξ, m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hξ⟩, _, hz, ξ, hξ, m, hm, b, hb,
        rfl, rfl⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, _, _, _, _, hpr, hEq⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hpr
      rw [← h1] at hEq
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hEq).1).1.symm
    · have hξ' := hIEq ▸ hξ
      obtain ⟨_, m, hm, b, hb, hmem⟩ := ZFSet.mem_sep.mp hξ'
      have hzE₀ : ZFSet.pair (ZFSet.pair ξ m) b ∈ E₀ :=
        ZFSet.mem_sep.mpr ⟨hmem, ξ, hξ, m, hm, b, hb, rfl⟩
      exact ⟨_, hzE₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzE₀, hξ⟩,
        _, hzE₀, ξ, hξ, m, hm, b, hb, rfl, rfl⟩⟩
  exact ⟨hIM, hasInjectionIn_trans hIM hE₀M h1M (hasInjectionIn_of_hasSurjectionIn hIM hE₀M hSurj)
    (hasInjectionIn_trans hE₀M hEM h1M (hasInjectionIn_of_subset hE₀M ZFSet.sep_subset) hEInj1)⟩

/-- Helper: extending a Cohen condition `r` on `m + 2` fresh pairs at coordinate `ξ₀` with `0`s
at `0..m` and `1` at `m + 1`. -/
private theorem rnd_cohen_extend_gap {κ ξ₀ r : ZFSet.{u}} {π : ZFSet.{u}}
    (hκM : κ ∈ M) (hξ₀ : ξ₀ ∈ κ)
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    (hrP : r ∈ (cohenPoset M κ hκM).P) {n : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u})
    (hFresh : ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair ξ₀ (apply π (ZFSet.pair n k)) ∉ dom r)
    (m : ℕ) :
    ∃ q ∈ (cohenPoset M κ hκM).P, (cohenPoset M κ hκM).Le q r ∧
      (∀ k : ℕ, k ≤ m →
        ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} k)))) (zfNat.{u} 0) ∈ q) ∧
      ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} (m + 1)))))
        (zfNat.{u} 1) ∈ q := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hξ₀M := hTrans hκM hξ₀
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have hStep : ∀ (p : ZFSet.{u}) (hpP : p ∈ (cohenPoset M κ hκM).P) (u b : ZFSet.{u}),
      u ∈ ZFSet.prod κ ZFSet.omega.{u} → b ∈ zfNat.{u} 2 → u ∉ dom p →
      insert (ZFSet.pair u b) p ∈ (cohenPoset M κ hκM).P ∧
      (cohenPoset M κ hκM).Le (insert (ZFSet.pair u b) p) p := by
    intro p hpP u b hu hb huNot
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
    have huM := hTrans (TransitiveModel.prod_mem hκM hW) hu
    have hbM := hTrans (hTrans hW (zfNat_mem_omega 2)) hb
    have hInsM := TransitiveModel.insert_mem (TransitiveModel.pair_mem huM hbM) hpM
    have hDomEq : dom (insert (ZFSet.pair u b) p) = insert u (dom p) := by
      ext x; simp only [mem_dom, ZFSet.mem_insert_iff]; constructor
      · rintro ⟨y, hxy | hxy⟩
        · exact Or.inl (ZFSet.pair_inj.mp hxy).1
        · exact Or.inr ⟨y, hxy⟩
      · rintro (rfl | ⟨y, hxy⟩)
        · exact ⟨b, Or.inl rfl⟩
        · exact ⟨y, Or.inr hxy⟩
    have hInsP : insert (ZFSet.pair u b) p ∈ (cohenPoset M κ hκM).P :=
      (mem_cohenPoset_P hκM).mpr ⟨hInsM,
        fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
          (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨hu, hb⟩) (fun h => hpSub h),
        ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨u, b, h⟩) (hpFn.1 z),
         fun x y₁ y₂ h1 h2 => by
          rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm
          · exact (huNot (mem_dom.mpr ⟨y₂, (ZFSet.pair_inj.mp h1).1 ▸ h2⟩)).elim
          · exact (huNot (mem_dom.mpr ⟨y₁, (ZFSet.pair_inj.mp h2).1 ▸ h1⟩)).elim
          · exact hpFn.2 x y₁ y₂ h1 h2⟩,
        hDomEq ▸ isFiniteIn_insert huM (dom_mem hpM) hpFin⟩
    exact ⟨hInsP, (cohenPoset_le_iff hκM).mpr ⟨hInsP, hpP, fun _ h => ZFSet.mem_insert_of_mem _ h⟩⟩
  -- Inductively add `0`s for `k = 0, ..., m`.
  have hZeros : ∀ j : ℕ, ∃ p ∈ (cohenPoset M κ hκM).P, (cohenPoset M κ hκM).Le p r ∧
      (∀ k : ℕ, k < j →
        ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} k)))) (zfNat.{u} 0) ∈ p) ∧
      ∀ k : ℕ, j ≤ k → ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} k))) ∉ dom p := by
    intro j; induction j with
    | zero =>
      exact ⟨r, hrP, (cohenPoset M κ hκM).le_refl r hrP, fun _ h => by omega,
        fun k _ => hFresh (zfNat k) (zfNat_mem_omega k)⟩
    | succ j ih =>
      obtain ⟨p, hpP, hpr, hpZ, hpF⟩ := ih
      let u := ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} j)))
      have hu : u ∈ ZFSet.prod κ ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨hξ₀, apply_mem_codomain hπInj.1
          (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega j⟩)⟩
      obtain ⟨hp'P, hp'p⟩ := hStep p hpP u (zfNat 0) hu h02 (hpF j le_rfl)
      refine ⟨insert (ZFSet.pair u (zfNat.{u} 0)) p, hp'P,
        (cohenPoset M κ hκM).le_trans hp'p hpr, fun k hk => ?_, fun k hk hDom => ?_⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
        · exact ZFSet.mem_insert_of_mem _ (hpZ k hlt)
        · exact ZFSet.mem_insert _ _
      · obtain ⟨b, hkb⟩ := mem_dom.mp hDom
        rcases ZFSet.mem_insert_iff.mp hkb with hpq | hInP
        · have hπEq := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hpq).1).2
          have hPairEq := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega k⟩)
            (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega j⟩) hπEq
          have := zfNat_injective (ZFSet.pair_inj.mp hPairEq).2; omega
        · exact hpF k (by omega) (mem_dom.mpr ⟨b, hInP⟩)
  obtain ⟨p, hpP, hpr, hpZ, hpF⟩ := hZeros (m + 1)
  let u₁ := ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} (m + 1))))
  have hu₁ : u₁ ∈ ZFSet.prod κ ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨hξ₀, apply_mem_codomain hπInj.1
      (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega (m + 1)⟩)⟩
  obtain ⟨hqP, hqp⟩ := hStep p hpP u₁ (zfNat 1) hu₁ h12 (hpF (m + 1) le_rfl)
  exact ⟨insert (ZFSet.pair u₁ (zfNat.{u} 1)) p, hqP, (cohenPoset M κ hκM).le_trans hqp hpr,
    fun k hk => ZFSet.mem_insert_of_mem _ (hpZ k (by omega)), ZFSet.mem_insert _ _⟩

/-- Helper: `PureDelta0` witness for `ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ d`. -/
private theorem rnd_pureDelta0_pairPairMem (a b c d : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ d) :=
  (PureDelta0.bex_pair_mem d ((PureDelta0.isPair (a + 2) (b + 2) 1).and
    (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
      ⟨fun ⟨u, w, huw, hu, hw⟩ => by
        simp only [envCons_zero, envCons_succ] at hu hw; rw [hu, hw] at huw; exact huw,
       fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩

/-- Helper: builds the generic gap-length function `g ∈ omegaFunsIn MG` from the `ξ₀`-th Cohen
real via a pairing injection `π : ω × ω ↪ ω`. -/
private theorem rnd_cohen_generic_gap_fun (M : CTM.{u}) {κ ξ₀ π : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hξ₀κ : ξ₀ ∈ κ) (hπM : π ∈ M.carrier)
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    let poset := cohenPoset M.carrier κ hκM
    let MG := (M.extend poset hG).carrier
    let F := ZFSet.sUnion (genericSet poset G)
    IsFunction F ∧
    ∃ g ∈ omegaFunsIn MG, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k))) (zfNat.{u} 1) ∈ F →
      (∀ k' ∈ k, ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k'))) (zfNat.{u} 1) ∉ F) →
      apply g n = k := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact ((mem_cohenPoset_P (M := M.carrier) hκM).mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := ((cohenPoset_le_iff (M := M.carrier) hκM).mp hr1).2.2
      have hrsub2 := ((cohenPoset_le_iff (M := M.carrier) hκM).mp hr2).2.2
      have hrFn := ((mem_cohenPoset_P (M := M.carrier) hκM).mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  have hHitOne : ∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k))) (zfNat.{u} 1) ∈ F := by
    intro n hnW
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
    have hξ₀M := TransitiveModel.trans hκM hξ₀κ
    have hnM := TransitiveModel.trans hW hnW
    let Dn := ZFSet.sep (fun q => ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair n k) j ∈ π ∧ ZFSet.pair (ZFSet.pair ξ₀ j) (zfNat.{u} 1) ∈ q) poset.P
    have hDnM : Dn ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ j ∈ ρ 1,
            ZFSet.pair (ZFSet.pair (ρ 2) k) j ∈ ρ 3 ∧
            ZFSet.pair (ZFSet.pair (ρ 4) j) (ρ 5) ∈ ρ 0) :=
        PureDelta0.bex 1 (PureDelta0.bex 2
          ((rnd_pureDelta0_pairPairMem 4 1 0 5).and (rnd_pureDelta0_pairPairMem 6 0 7 2)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega, n, π, ξ₀, zfNat.{u} 1]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    have hDnDense : poset.IsDense Dn := by
      intro p hpP
      have hExK : ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair ξ₀ (apply π (ZFSet.pair n k)) ∉ dom p := by
        obtain ⟨_, _, _, m, eD, _, heI, heS⟩ := (mem_cohenPoset_P (M := M.carrier) hκM).mp hpP
        by_contra hAll; push Not at hAll
        have hMap : ∀ i : Fin (m + 1), ∃ j : Fin m,
            ZFSet.pair (zfNat.{u} j.val)
              (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} i.val)))) ∈ eD := by
          intro i
          obtain ⟨jW, hjW, hje⟩ := heS.2 _ (hAll (zfNat i.val) (zfNat_mem_omega i.val))
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hjW)
          exact ⟨⟨j, zfNat_mem_iff.mp hjW⟩, hje⟩
        let φ : Fin (m + 1) → Fin m := fun i => Classical.choose (hMap i)
        have hφInj : Function.Injective φ := fun i₁ i₂ heq => by
          have h1 := Classical.choose_spec (hMap i₁)
          have h2 := Classical.choose_spec (hMap i₂)
          change ZFSet.pair (zfNat (φ i₁).val) _ ∈ eD at h1
          change ZFSet.pair (zfNat (φ i₂).val) _ ∈ eD at h2
          rw [heq] at h1
          have hPairEq := (isFunction_of_isFunc heI.1).2 _ _ _ h1 h2
          have hπEq := (ZFSet.pair_inj.mp hPairEq).2
          have hNEq := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega i₁.val⟩)
            (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega i₂.val⟩) hπEq
          exact Fin.ext (zfNat_injective (ZFSet.pair_inj.mp hNEq).2)
        have := Fintype.card_le_of_injective φ hφInj
        simp only [Fintype.card_fin] at this; omega
      obtain ⟨k, hkW, hkFresh⟩ := hExK
      let j := apply π (ZFSet.pair n k)
      have hjW : j ∈ ZFSet.omega :=
        apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
      have hPairπ := pair_apply_mem (isFunction_of_isFunc hπInj.1)
        ((dom_eq_of_isFunc hπInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
      let u := ZFSet.pair ξ₀ j
      have hu : u ∈ ZFSet.prod κ ZFSet.omega.{u} := ZFSet.pair_mem_prod.mpr ⟨hξ₀κ, hjW⟩
      obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P (M := M.carrier) hκM).mp hpP
      have huM := TransitiveModel.pair_mem hξ₀M (TransitiveModel.trans hW hjW)
      have hInsM := TransitiveModel.insert_mem (TransitiveModel.pair_mem huM h1M) hpM
      have hDomEq : dom (insert (ZFSet.pair u (zfNat.{u} 1)) p) = insert u (dom p) := by
        ext x; simp only [mem_dom, ZFSet.mem_insert_iff]; constructor
        · rintro ⟨y, hxy | hxy⟩
          · exact Or.inl (ZFSet.pair_inj.mp hxy).1
          · exact Or.inr ⟨y, hxy⟩
        · rintro (rfl | ⟨y, hxy⟩)
          · exact ⟨zfNat 1, Or.inl rfl⟩
          · exact ⟨y, Or.inr hxy⟩
      have hInsP : insert (ZFSet.pair u (zfNat.{u} 1)) p ∈ poset.P :=
        (mem_cohenPoset_P hκM).mpr ⟨hInsM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨hu, zfNat_mem_iff.mpr (by omega)⟩)
            (fun h => hpSub h),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨u, zfNat 1, h⟩) (hpFn.1 z),
           fun x y₁ y₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
            · exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm
            · have hxEq : x = u := (ZFSet.pair_inj.mp h1).1
              subst hxEq; exact (hkFresh (mem_dom.mpr ⟨y₂, h2⟩)).elim
            · have hxEq : x = u := (ZFSet.pair_inj.mp h2).1
              subst hxEq; exact (hkFresh (mem_dom.mpr ⟨y₁, h1⟩)).elim
            · exact hpFn.2 x y₁ y₂ h1 h2⟩,
          hDomEq ▸ isFiniteIn_insert huM (dom_mem hpM) hpFin⟩
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hInsP, k, hkW, j, hjW, hPairπ, ZFSet.mem_insert _ _⟩,
        (cohenPoset_le_iff hκM).mpr ⟨hInsP, hpP, fun _ h => ZFSet.mem_insert_of_mem _ h⟩⟩
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense Dn hDnM hDnDense
    obtain ⟨_, k, hkW, j, _, hπj, h1q⟩ := ZFSet.mem_sep.mp hqD
    have hjEq : apply π (ZFSet.pair n k) = j := apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπj
    exact ⟨k, hkW, hjEq ▸ ZFSet.mem_sUnion.mpr ⟨q, (mem_genericSet hG.subset).mpr hqG, h1q⟩⟩
  refine ⟨hFFn, ?_⟩
  have : TransitiveModel MG := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h1MG : zfNat.{u} 1 ∈ MG := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hξ₀MG : ξ₀ ∈ MG :=
    TransitiveModel.trans (subset_genericExtension poset hG.one_mem hκM) hξ₀κ
  have hπMG : π ∈ MG := subset_genericExtension poset hG.one_mem hπM
  let g := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      pr = ZFSet.pair n k ∧
      (∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k) j ∈ π ∧
        ZFSet.pair (ZFSet.pair ξ₀ j) (zfNat.{u} 1) ∈ F) ∧
      ∀ k' ∈ k, ∀ j' ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k') j' ∈ π →
        ZFSet.pair (ZFSet.pair ξ₀ j') (zfNat.{u} 1) ∉ F)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hgMG : g ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ k ∈ ρ 1, ρ 0 = ZFSet.pair n k ∧
          (∃ j ∈ ρ 1, ZFSet.pair (ZFSet.pair n k) j ∈ ρ 2 ∧
            ZFSet.pair (ZFSet.pair (ρ 3) j) (ρ 4) ∈ ρ 5) ∧
          ∀ k' ∈ k, ∀ j' ∈ ρ 1, ZFSet.pair (ZFSet.pair n k') j' ∈ ρ 2 →
            ZFSet.pair (ZFSet.pair (ρ 3) j') (ρ 4) ∉ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 3
          ((rnd_pureDelta0_pairPairMem 2 1 0 5).and (rnd_pureDelta0_pairPairMem 6 0 7 8))).and
         (PureDelta0.ball 0 (PureDelta0.ball 4
          ((rnd_pureDelta0_pairPairMem 3 1 0 6).imp (rnd_pureDelta0_pairPairMem 7 0 8 9).not))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega, π, ξ₀, zfNat.{u} 1, F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hW)
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    obtain ⟨k₀, hk₀W, hk₀F⟩ := hHitOne n hnW
    let Q : Set Ordinal.{u} := { rk | ∃ k ∈ ZFSet.omega.{u}, rk = k.rank ∧
      ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k))) (zfNat.{u} 1) ∈ F }
    obtain ⟨k, hkW, hkrk, hkF⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q ⟨k₀.rank, k₀, hk₀W, rfl, hk₀F⟩
    have hMin : ∀ k' ∈ k, ∀ j' ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k') j' ∈ π →
        ZFSet.pair (ZFSet.pair ξ₀ j') (zfNat.{u} 1) ∉ F := fun k' hk' j' _ hπj' hj'F => by
      have hEq : apply π (ZFSet.pair n k') = j' :=
        apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπj'
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
        ⟨k', isOrdinal_omega.isTransitive _ hkW hk', rfl, hEq.symm ▸ hj'F⟩
        (hkrk ▸ ZFSet.rank_lt_of_mem hk')
    have hjW : apply π (ZFSet.pair n k) ∈ ZFSet.omega :=
      apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
    have hπk := pair_apply_mem (isFunction_of_isFunc hπInj.1)
      ((dom_eq_of_isFunc hπInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
    refine ⟨k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩, n, hnW, k, hkW, rfl,
      ⟨apply π (ZFSet.pair n k), hjW, hπk, hkF⟩, hMin⟩, fun k' hk' => ?_⟩
    obtain ⟨_, _, _, _, hk'W, hp, ⟨j', hj'W, hπj', hj'F⟩, hMin'⟩ := ZFSet.mem_sep.mp hk'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk'W)
        (isOrdinal_omega.mem hkW) with hlt | heq | hgt
    · exact (hMin k' hlt j' hj'W hπj' hj'F).elim
    · exact heq
    · exact (hMin' k hgt (apply π (ZFSet.pair n k)) hjW hπk hkF).elim
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hgMG, hgFunc⟩, fun n hnW k hkW hkF hMin => ?_⟩
  have hjW : apply π (ZFSet.pair n k) ∈ ZFSet.omega :=
    apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
  have hπk := pair_apply_mem (isFunction_of_isFunc hπInj.1)
    ((dom_eq_of_isFunc hπInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
  exact apply_eq_of_mem (isFunction_of_isFunc hgFunc) (ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩, n, hnW, k, hkW, rfl,
      ⟨apply π (ZFSet.pair n k), hjW, hπk, hkF⟩, fun k' hk' j' _ hπj' hj'F =>
        hMin k' hk' ((apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπj').symm ▸ hj'F)⟩)

/-- Helper: dense set `D ∈ M` forcing that the fresh Cohen gap function beats `Φ(α, ·)` above `N`
(or that `Φ(α, n)` is undefined for some `n ≥ N`). -/
private theorem rnd_cohen_anti_dom_dense {κ ξ₀ π Φ α N : ZFSet.{u}}
    (hκM : κ ∈ M) (hξ₀κ : ξ₀ ∈ κ) (hπM : π ∈ M)
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M
      (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (antichainsIn M (cohenPoset M κ hκM)))
    (hξ₀NotI : ∀ u ∈ ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      ∀ p ∈ apply Φ u, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ p)
    (hα1 : α ∈ aleph1In M) (hNW : N ∈ ZFSet.omega.{u}) :
    let poset := cohenPoset M κ hκM
    let Dom := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    let D := ZFSet.sep (fun q =>
      (∃ n ∈ ZFSet.omega.{u}, N ⊆ n ∧ ∃ m ∈ ZFSet.omega.{u},
        ∃ A ∈ ran Φ, (∃ u ∈ Dom, u = ZFSet.pair α (ZFSet.pair n m) ∧ ZFSet.pair u A ∈ Φ) ∧
        (∃ t ∈ A, poset.Le q t) ∧
        (∀ k ∈ insert m m, ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k) j ∈ π ∧
          ZFSet.pair (ZFSet.pair ξ₀ j) (zfNat.{u} 0) ∈ q) ∧
        ∃ m1 ∈ ZFSet.omega.{u}, m1 = insert m m ∧
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n m1) j ∈ π ∧
          ZFSet.pair (ZFSet.pair ξ₀ j) (zfNat.{u} 1) ∈ q) ∨
      (∃ n ∈ ZFSet.omega.{u}, N ⊆ n ∧ ∀ m ∈ ZFSet.omega.{u},
        ∀ A ∈ ran Φ, (∃ u ∈ Dom, u = ZFSet.pair α (ZFSet.pair n m) ∧ ZFSet.pair u A ∈ Φ) →
        ∀ t ∈ A, ¬ poset.Compat q t)) poset.P
    D ∈ M ∧ poset.IsDense D := by
  let poset := cohenPoset M κ hκM
  let Dom := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hαM := TransitiveModel.trans h1M hα1
  have hNM := TransitiveModel.trans hW hNW
  have hξ₀M := TransitiveModel.trans hκM hξ₀κ
  have h0M : zfNat.{u} 0 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have hOneM : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  obtain ⟨hΦM, hΦFunc⟩ :=
    (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  constructor
  · have hUeq (a b c u : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ u = ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c))) :=
      (PureDelta0.bex_pair u ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨x, y, hxy, hx, hy⟩ => by
            simp only [envCons_zero, envCons_succ] at hx hy; rw [hxy, hx, hy],
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hBr1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 2 ⊆ n ∧ ∃ m ∈ ρ 1,
          ∃ A ∈ ran (ρ 3),
            (∃ u ∈ ρ 4, u = ZFSet.pair (ρ 5) (ZFSet.pair n m) ∧ ZFSet.pair u A ∈ ρ 3) ∧
          (∃ t ∈ A, ZFSet.pair (ρ 0) t ∈ ρ 6) ∧
          ∃ m1 ∈ ρ 1, m1 = insert m m ∧
            (∀ k ∈ m1, ∃ j ∈ ρ 1, ZFSet.pair (ZFSet.pair n k) j ∈ ρ 7 ∧
              ZFSet.pair (ZFSet.pair (ρ 8) j) (ρ 9) ∈ ρ 0) ∧
            ∃ j ∈ ρ 1, ZFSet.pair (ZFSet.pair n m1) j ∈ ρ 7 ∧
              ZFSet.pair (ZFSet.pair (ρ 8) j) (ρ 10) ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.subset 3 0).and (PureDelta0.bex 2
        (PureDelta0.bex_ran 5
          ((PureDelta0.bex 7 ((hUeq 9 3 2 0).and (PureDelta0.pair_mem 0 1 7))).and
           ((PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 10)).and
            (PureDelta0.bex 4 ((PureDelta0.isSucc 2 0).and
              ((PureDelta0.ball 0 (PureDelta0.bex 6
                ((rnd_pureDelta0_pairPairMem 5 1 0 13).and
                 (rnd_pureDelta0_pairPairMem 14 0 15 6)))).and
               (PureDelta0.bex 5
                ((rnd_pureDelta0_pairPairMem 4 1 0 12).and
                 (rnd_pureDelta0_pairPairMem 13 0 15 5)))))))))))
    have hBr2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 2 ⊆ n ∧ ∀ m ∈ ρ 1,
          ∀ A ∈ ran (ρ 3),
            (∃ u ∈ ρ 4, u = ZFSet.pair (ρ 5) (ZFSet.pair n m) ∧ ZFSet.pair u A ∈ ρ 3) →
          ∀ t ∈ A, ¬ ∃ w ∈ ρ 11, ZFSet.pair w (ρ 0) ∈ ρ 6 ∧ ZFSet.pair w t ∈ ρ 6) :=
      PureDelta0.bex 1 ((PureDelta0.subset 3 0).and (PureDelta0.ball 2
        (PureDelta0.ball_ran 5
          ((PureDelta0.bex 7 ((hUeq 9 3 2 0).and (PureDelta0.pair_mem 0 1 7))).imp
            (PureDelta0.ball 0 (PureDelta0.bex 15
              ((PureDelta0.pair_mem 0 5 11).and (PureDelta0.pair_mem 0 1 11))).not)))))
    have hD1 := (hBr1.or hBr2).toDefinable1 (M := M)
      [ZFSet.omega, N, Φ, Dom, α, poset.le, π, ξ₀, zfNat.{u} 0, zfNat.{u} 1, poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          first | exact hW | exact hNM | exact hΦM | exact hDomM | exact hαM | exact poset.le_mem
                | exact hπM | exact hξ₀M | exact h0M | exact hOneM | exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine or_congr (exists_congr fun n => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun m => and_congr_right fun _ => exists_congr fun A =>
        and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ => ?_) Iff.rfl
      constructor
      · rintro ⟨m1, hm1W, rfl, hAll, hLast⟩
        exact ⟨hAll, insert m m, hm1W, rfl, hLast⟩
      · rintro ⟨hAll, m1, hm1W, rfl, hLast⟩
        exact ⟨insert m m, hm1W, rfl, hAll, hLast⟩) poset.P_mem
  · intro p hpP
    have hExN : ∃ n ∈ ZFSet.omega.{u}, N ⊆ n ∧
        ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair ξ₀ (apply π (ZFSet.pair n k)) ∉ dom p := by
      obtain ⟨_, _, _, sz, eD, _, heI, heS⟩ := (mem_cohenPoset_P (M := M) hκM).mp hpP
      obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hNW
      by_contra hAll; push Not at hAll
      have hMap : ∀ i : Fin (sz + 1), ∃ j : Fin sz, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair (zfNat.{u} j.val)
            (ZFSet.pair ξ₀ (apply π (ZFSet.pair (zfNat.{u} (n₀ + i.val)) k))) ∈ eD := by
        intro i
        have hSub : zfNat.{u} n₀ ⊆ zfNat.{u} (n₀ + i.val) := fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₀) hz)
          exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
        obtain ⟨k, hkW, hkDom⟩ := hAll (zfNat (n₀ + i.val)) (zfNat_mem_omega _) hSub
        obtain ⟨jW, hjW, hje⟩ := heS.2 _ hkDom
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega sz) hjW)
        exact ⟨⟨j, zfNat_mem_iff.mp hjW⟩, k, hkW, hje⟩
      let φ : Fin (sz + 1) → Fin sz := fun i => Classical.choose (hMap i)
      have hφInj : Function.Injective φ := fun i₁ i₂ heq => by
        obtain ⟨k₁, hk₁W, h1⟩ := Classical.choose_spec (hMap i₁)
        obtain ⟨k₂, hk₂W, h2⟩ := Classical.choose_spec (hMap i₂)
        change ZFSet.pair (zfNat (φ i₁).val) _ ∈ eD at h1
        change ZFSet.pair (zfNat (φ i₂).val) _ ∈ eD at h2
        rw [heq] at h1
        have hπEq := (ZFSet.pair_inj.mp ((isFunction_of_isFunc heI.1).2 _ _ _ h1 h2)).2
        have hPEq := hπInj.apply_inj
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hk₁W⟩)
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hk₂W⟩) hπEq
        have := zfNat_injective (ZFSet.pair_inj.mp hPEq).1
        exact Fin.ext (by omega)
      have := Fintype.card_le_of_injective φ hφInj
      simp only [Fintype.card_fin] at this; omega
    obtain ⟨n, hnW, hNn, hFreshP⟩ := hExN
    by_cases hComp : ∃ m ∈ ZFSet.omega.{u},
        ∃ t ∈ apply Φ (ZFSet.pair α (ZFSet.pair n m)), poset.Compat p t
    · obtain ⟨m, hmW, t, htΦ, w, hwP, hwp, hwt⟩ := hComp
      obtain ⟨mv, rfl⟩ := mem_omega_iff.mp hmW
      have huDom : ZFSet.pair α (ZFSet.pair n (zfNat mv)) ∈ Dom :=
        ZFSet.pair_mem_prod.mpr ⟨hα1, ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩⟩
      obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
      have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 (pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ huDom)))).2
      have htP := ((mem_antichainsIn poset).mp hAP).2.1 htΦ
      obtain ⟨htM, htSub, htFn, htFin⟩ := (mem_cohenPoset_P hκM).mp htP
      have hwpSub := ((cohenPoset_le_iff hκM).mp hwp).2.2
      have hwtSub := ((cohenPoset_le_iff hκM).mp hwt).2.2
      have hwFn := ((mem_cohenPoset_P hκM).mp hwP).2.2.1
      let r := p ∪ t
      have hrM : r ∈ M := TransitiveModel.union_mem hpM htM
      have hDomR : dom r = dom p ∪ dom t := by
        ext x; simp only [r, mem_dom, ZFSet.mem_union]
        exact ⟨fun ⟨y, h⟩ => h.elim (fun h => Or.inl ⟨y, h⟩) (fun h => Or.inr ⟨y, h⟩),
          fun h => h.elim (fun ⟨y, h⟩ => ⟨y, Or.inl h⟩) (fun ⟨y, h⟩ => ⟨y, Or.inr h⟩)⟩
      have hrP : r ∈ poset.P := (mem_cohenPoset_P hκM).mpr ⟨hrM,
        fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hpSub h) (fun h => htSub h),
        ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hpFn.1 z) (htFn.1 z),
         fun x y₁ y₂ h1 h2 => hwFn.2 x y₁ y₂
          ((ZFSet.mem_union.mp h1).elim (fun h => hwpSub h) (fun h => hwtSub h))
          ((ZFSet.mem_union.mp h2).elim (fun h => hwpSub h) (fun h => hwtSub h))⟩,
        hDomR ▸ isFiniteIn_union (dom_mem hpM) (dom_mem htM) hpFin htFin⟩
      have hFreshR : ∀ k ∈ ZFSet.omega.{u},
          ZFSet.pair ξ₀ (apply π (ZFSet.pair n k)) ∉ dom r := fun k hkW hDom => by
        rcases ZFSet.mem_union.mp (hDomR ▸ hDom) with hInP | hInT
        · exact hFreshP k hkW hInP
        · obtain ⟨b, hkb⟩ := mem_dom.mp hInT
          have hb2 := (ZFSet.pair_mem_prod.mp (htSub hkb)).2
          have hjW := apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
          exact hξ₀NotI _ huDom t htΦ _ hjW b hb2 hkb
      obtain ⟨q, hqP, hqr, hq0, hq1⟩ := rnd_cohen_extend_gap hκM hξ₀κ hπInj hrP hnW hFreshR mv
      have hrp : poset.Le r p :=
        (cohenPoset_le_iff hκM).mpr ⟨hrP, hpP, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩
      have hrt : poset.Le r t :=
        (cohenPoset_le_iff hκM).mpr ⟨hrP, htP, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩
      have huPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ huDom)
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨n, hnW, hNn, zfNat mv, hmW,
        apply Φ (ZFSet.pair α (ZFSet.pair n (zfNat mv))), mem_ran.mpr ⟨_, huPairΦ⟩,
        ⟨_, huDom, rfl, huPairΦ⟩, ⟨t, htΦ, poset.le_trans hqr hrt⟩, fun k hk => ?_,
        zfNat (mv + 1), zfNat_mem_omega (mv + 1), rfl,
        apply π (ZFSet.pair n (zfNat (mv + 1))),
        apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega (mv + 1)⟩),
        pair_apply_mem (isFunction_of_isFunc hπInj.1)
          ((dom_eq_of_isFunc hπInj.1).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega (mv + 1)⟩), hq1⟩⟩,
        poset.le_trans hqr hrp⟩
      obtain ⟨kv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (mv + 1)) hk)
      exact ⟨apply π (ZFSet.pair n (zfNat kv)),
        apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega kv⟩),
        pair_apply_mem (isFunction_of_isFunc hπInj.1)
          ((dom_eq_of_isFunc hπInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega kv⟩),
        hq0 kv (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hk))⟩
    · push Not at hComp
      refine ⟨p, ZFSet.mem_sep.mpr
        ⟨hpP, Or.inr ⟨n, hnW, hNn, fun m hmW A _ ⟨u, _, huEq, huA⟩ t ht => ?_⟩⟩,
        poset.le_refl p hpP⟩
      have hAEq : A = apply Φ (ZFSet.pair α (ZFSet.pair n m)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (huEq ▸ huA)).symm
      exact hComp m hmW t (hAEq ▸ ht)

/-- **Cohen Separation of `𝔡 = ℵ₁`**: forcing with `Add(ω, κ)` over any CTM `M` with `|κ| ≥ ℵ₂`
(i.e. `¬ HasInjectionIn M κ (aleph1In M)`) refutes `DominatingNumberEqAleph1In`. -/
theorem cohenPoset_not_dominatingNumberEqAleph1In (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκBig : ¬ HasInjectionIn M.carrier κ (aleph1In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ¬ DominatingNumberEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  rintro ⟨𝒟, h𝒟MG, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩
  have h𝒟Ne : ∃ f₀, f₀ ∈ 𝒟 := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
    let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
    have hz0In : z0 ∈ omegaFunsIn MG := mem_omegaFunsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)),
       fun pr hpr => let ⟨n, hn, y, hy, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.mem_singleton.mp hy) ▸ ZFSet.omega_zero⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨f₀, hf₀, _⟩ := h𝒟Dom z0 hz0In
    exact ⟨f₀, hf₀⟩
  obtain ⟨f₀, hf₀𝒟⟩ := h𝒟Ne
  obtain ⟨e, heMG, heFunc, heSurj, X, hXMG, hXSub, hXMem⟩ :
      ∃ e ∈ MG, ZFSet.IsFunc (aleph1In M.carrier) 𝒟 e ∧
        (∀ f ∈ 𝒟, ∃ α ∈ aleph1In M.carrier, ZFSet.pair α f ∈ e) ∧
      ∃ X ∈ MG, X ⊆ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∧
        ∀ α ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
          ZFSet.pair α (ZFSet.pair n m) ∈ X ↔ ZFSet.pair n m ∈ apply e α := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
    have h1MG : aleph1In M.carrier ∈ MG := h1Eq ▸ aleph1In_mem
    obtain ⟨e, heMG, heFunc, heSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h𝒟MG h1MG hf₀𝒟 (h1Eq ▸ h𝒟Inj)
    let X := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier,
        ∃ u ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair α u ∧
        ∃ f ∈ 𝒟, ZFSet.pair α f ∈ e ∧ u ∈ f)
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
    have hXMG : X ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair α u ∧
            ∃ f ∈ ρ 3, ZFSet.pair α f ∈ ρ 4 ∧ u ∈ f) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := MG)
        [aleph1In M.carrier, ZFSet.prod ZFSet.omega ZFSet.omega, 𝒟, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact h1MG
          · exact TransitiveModel.prod_mem hW hW
          · exact h𝒟MG
          · exact heMG)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem h1MG (TransitiveModel.prod_mem hW hW))
    refine ⟨e, heMG, heFunc, heSurj, X, hXMG, ZFSet.sep_subset, fun α hα n hn m hm => ?_⟩
    simp only [X, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hp, f, _, hαf, hnm⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (apply_eq_of_mem (isFunction_of_isFunc heFunc) hαf) ▸ hnm
    · intro hnm
      have hαf := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      have hf𝒟 := (ZFSet.pair_mem_prod.mp (heFunc.1 hαf)).2
      exact ⟨⟨hα, hn, hm⟩, α, hα, ZFSet.pair n m, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, rfl,
        apply e α, hf𝒟, hαf, hnm⟩
  let Dom := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hDomM : Dom ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact TransitiveModel.prod_mem aleph1In_mem
      (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)
  obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hDomM hτM hτName
  obtain ⟨ξ₀, hξ₀κ, hξ₀NotI, π, hπM, hπInj⟩ :
      ∃ ξ₀ ∈ κ, (∀ u ∈ Dom, ∀ p ∈ apply Φ u, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
          ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ p) ∧
      ∃ π ∈ M.carrier,
        IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π := by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨hIM, hIInj1⟩ := rnd_cohen_family_support_aleph1 hκM hΦFuns
    have hEx : ∃ ξ₀ ∈ κ, ξ₀ ∉ ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ := by
      by_contra hAll; push Not at hAll
      exact hκBig (hasInjectionIn_trans hκM hIM aleph1In_mem (hasInjectionIn_of_subset hκM hAll)
        hIInj1)
    obtain ⟨ξ₀, hξ₀κ, hξ₀Not⟩ := hEx
    obtain ⟨π, hπM, hπInj⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
    exact ⟨ξ₀, hξ₀κ, fun u hu p hp m hm b hb hmem =>
      hξ₀Not (ZFSet.mem_sep.mpr ⟨hξ₀κ, u, hu, p, hp, m, hm, b, hb, hmem⟩), π, hπM, hπInj⟩
  obtain ⟨hFFn, g, hgIn, hgApp⟩ := rnd_cohen_generic_gap_fun M hκM hξ₀κ hπM hπInj hG
  let F := ZFSet.sUnion (genericSet poset G)
  obtain ⟨f, hf𝒟, N, hNW, hDomG⟩ := h𝒟Dom g hgIn
  obtain ⟨α, hα1, hαf⟩ := heSurj f hf𝒟
  have hfEq : apply e α = f := apply_eq_of_mem (isFunction_of_isFunc heFunc) hαf
  have hfF : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2
  have : TransitiveModel M.carrier := M.model
  obtain ⟨hΦM, hΦFunc⟩ :=
    (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  obtain ⟨hDM, hDDense⟩ := rnd_cohen_anti_dom_dense hκM hξ₀κ hπM hπInj hΦFuns hξ₀NotI hα1 hNW
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hDM hDDense
  rcases (ZFSet.mem_sep.mp hqD).2 with
      ⟨n, hnW, hNn, m, hmW, A, _, ⟨u, _, huEq, huA⟩, ⟨t, htA, hqt⟩, hq0,
        m1, hm1W, rfl, j₁, _, hπ₁, hq1⟩ |
      ⟨n, hnW, _, hNo⟩
  · have hAEq : A = apply Φ (ZFSet.pair α (ZFSet.pair n m)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (huEq ▸ huA)).symm
    have htΦ : t ∈ apply Φ (ZFSet.pair α (ZFSet.pair n m)) := hAEq ▸ htA
    have huDom : ZFSet.pair α (ZFSet.pair n m) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨hα1, ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩⟩
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 (pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ huDom)))).2
    have htP := ((mem_antichainsIn poset).mp hAP).2.1 htΦ
    have htG : t ∈ G := hG.upward hqG htP hqt
    have hInX : ZFSet.pair α (ZFSet.pair n m) ∈ X :=
      hXeq ▸ (hΦIff _ huDom G hG).mpr ⟨t, htΦ, htG⟩
    have hnmF : ZFSet.pair n m ∈ f := hfEq ▸ (hXMem α hα1 n hnW m hmW).mp hInX
    have hfApp : apply f n = m := apply_eq_of_mem (isFunction_of_isFunc hfF) hnmF
    have hj₁Eq : apply π (ZFSet.pair n (insert m m)) = j₁ :=
      apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπ₁
    have h1F : ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (insert m m)))) (zfNat.{u} 1) ∈ F :=
      hj₁Eq ▸ ZFSet.mem_sUnion.mpr ⟨q, (mem_genericSet hG.subset).mpr hqG, hq1⟩
    have hNoEarlier : ∀ k' ∈ insert m m,
        ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k'))) (zfNat.{u} 1) ∉ F := by
      intro k' hk' h1F'
      obtain ⟨j', _, hπj', h0q⟩ := hq0 k' hk'
      have hj'Eq : apply π (ZFSet.pair n k') = j' :=
        apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπj'
      have h0F : ZFSet.pair (ZFSet.pair ξ₀ j') (zfNat.{u} 0) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨q, (mem_genericSet hG.subset).mpr hqG, h0q⟩
      have h01 := hFFn.2 (ZFSet.pair ξ₀ j') (zfNat 0) (zfNat 1) h0F (hj'Eq ▸ h1F')
      have := zfNat_injective h01; omega
    have hgN : apply g n = insert m m := hgApp n hnW (insert m m) hm1W h1F hNoEarlier
    have hLe := hDomG n hnW hNn
    rw [hgN, hfApp] at hLe
    exact ZFSet.mem_irrefl m (hLe (ZFSet.mem_insert m m))
  · obtain ⟨m, hnm, _⟩ := hfF.2 n hnW
    have hmW := (ZFSet.pair_mem_prod.mp (hfF.1 hnm)).2
    have hInX : ZFSet.pair α (ZFSet.pair n m) ∈ X := (hXMem α hα1 n hnW m hmW).mpr (hfEq.symm ▸ hnm)
    have huDom : ZFSet.pair α (ZFSet.pair n m) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨hα1, ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩⟩
    obtain ⟨t, htΦ, htG⟩ := (hΦIff _ huDom G hG).mp (hXeq ▸ hInX)
    obtain ⟨r, hrG, hrq, hrt⟩ := hG.directed hqG htG
    have huPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ huDom)
    exact hNo m hmW (apply Φ (ZFSet.pair α (ZFSet.pair n m))) (mem_ran.mpr ⟨_, huPairΦ⟩)
      ⟨_, huDom, rfl, huPairΦ⟩ t htΦ ⟨r, hG.subset hrG, hrq, hrt⟩

/-- Specialized Cohen separation for Model 2 (`Add(ω, ω₂)`). -/
theorem cohenPoset_aleph2_not_dominatingNumberEqAleph1In (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ¬ DominatingNumberEqAleph1In
      (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier :=
  cohenPoset_not_dominatingNumberEqAleph1In M aleph2In_mem
    (not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier)) hG

/-- Specialized Cohen separation for Model 3 (`Add(ω, ℵ_ω)`). -/
theorem cohenPoset_alephOmega_not_dominatingNumberEqAleph1In (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) G) :
    ¬ DominatingNumberEqAleph1In
      (M.extend (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) hG).carrier := by
  refine cohenPoset_not_dominatingNumberEqAleph1In M alephOmegaIn_mem ?_ hG
  intro hInj
  have : TransitiveModel M.carrier := M.model
  exact not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier)
    (hasInjectionIn_trans aleph2In_mem alephOmegaIn_mem aleph1In_mem
      (hasInjectionIn_of_subset aleph2In_mem (alephNatIn_subset_alephOmegaIn 2)) hInj)

/-- **Cohen Separation of `𝔟 = 𝔰 = ℵ₁ < 𝔡 = ℵ₂`**: Model 2 (`L[Add(ω, ω₂)]`) satisfies
`𝔠 = ℵ₂`, `𝔟 = ℵ₁`, `𝔰 = ℵ₁`, and `¬ (𝔡 = ℵ₁)`. -/
theorem exists_ctm_cohen_aleph2_separates_b_s_from_d :
    ∃ M : CTM.{u},
      ContinuumEqAleph2In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hC2, _, _, _⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  exact ⟨M₀.extend poset hG, hC2,
    cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ aleph2In_mem hG,
    cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ aleph2In_mem hG,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M₀ hG⟩

/-! ### Closed First-Order Sentence and ZFC Independence for `𝔡 = ℵ₁` -/

open ZFFormula in
/-- Closed first-order sentence for `𝔡 = ℵ₁` (`DominatingNumberEqAleph1In`). -/
def dominatingNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isOmegaFunsF 2 0)
        (.ex (.and (hasInjectionF 0 2)
          (.and (subset 0 1)
            (ball 1 (bex 1 (eventuallyLeF 5 1 0)))))))))))

theorem isSentence_dominatingNumberEqAleph1Sentence :
    dominatingNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_dominatingNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M dominatingNumberEqAleph1Sentence ↔ DominatingNumberEqAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  unfold Satisfies dominatingNumberEqAleph1Sentence DominatingNumberEqAleph1In IsDominatingIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, W, hWM, hW', 𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isOmegaFunsF rfl hWM] at hW'
    simp only [envCons_zero] at hW'; subst hW'
    rw [realize_hasInjectionF hT h𝒟M (by simpa using aleph1In_mem)] at h𝒟Inj
    rw [ZFFormula.realize_subset hT h𝒟M] at h𝒟Sub
    rw [realize_ball_of_transitive hT (by simpa using omegaFunsIn_mem)] at h𝒟Dom
    refine ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, fun g hg => ?_⟩
    have h1 := h𝒟Dom g hg
    rw [realize_bex_of_transitive hT (by simpa using h𝒟M)] at h1
    obtain ⟨f, hf𝒟, h2⟩ := h1
    rw [realize_eventuallyLeF rfl (by simpa using hT omegaFunsIn_mem hg) (hT h𝒟M hf𝒟)
      (mem_omegaFunsIn.mp hg).2 (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2] at h2
    exact ⟨f, hf𝒟, h2⟩
  · rintro ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      omegaFunsIn M, omegaFunsIn_mem, (realize_isOmegaFunsF rfl omegaFunsIn_mem).mpr rfl,
      𝒟, h𝒟M, (realize_hasInjectionF hT h𝒟M (by simpa using aleph1In_mem)).mpr h𝒟Inj,
      (ZFFormula.realize_subset hT h𝒟M).mpr h𝒟Sub, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using omegaFunsIn_mem)]
    intro g hg
    rw [realize_bex_of_transitive hT (by simpa using h𝒟M)]
    obtain ⟨f, hf𝒟, hLe⟩ := h𝒟Dom g hg
    refine ⟨f, hf𝒟, ?_⟩
    rw [realize_eventuallyLeF rfl (by simpa using hT omegaFunsIn_mem hg) (hT h𝒟M hf𝒟)
      (mem_omegaFunsIn.mp hg).2 (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2]
    exact hLe

/-- `ZFC` does not prove `𝔡 = ℵ₁`. -/
theorem not_provable_zfc_dominatingNumberEqAleph1 :
    ¬ Provable zfcTheory dominatingNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, _, hNotD⟩ := exists_ctm_cohen_aleph2_separates_b_s_from_d.{0}
    ⟨M, mt satisfies_dominatingNumberEqAleph1Sentence_iff.mp hNotD⟩

/-- `ZFC` does not prove `¬ (𝔡 = ℵ₁)` (consistent via `L ⊨ CH`). -/
theorem not_provable_zfc_not_dominatingNumberEqAleph1 :
    ¬ Provable zfcTheory (.not dominatingNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, hCH, _⟩ := exists_ctm_model1_L_profile.{0}
    ⟨M, satisfies_dominatingNumberEqAleph1Sentence_iff.mpr
      (chIn_implies_dominatingNumberEqAleph1In hCH)⟩

/-- **Full syntactic ZFC independence of `𝔡 = ℵ₁`**. -/
theorem dominatingNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory dominatingNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not dominatingNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_dominatingNumberEqAleph1, not_provable_zfc_not_dominatingNumberEqAleph1⟩

end DominatingNumber


section BinaryFinSeqs

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- All finite binary sequences `2^{<ω} = finSeqs (zfNat 2)`. -/
def rndBinSeqs : ZFSet.{u} :=
  finSeqs (zfNat.{u} 2)

theorem rndBinSeqs_mem : rndBinSeqs.{u} ∈ M :=
  finSeqs_mem_of_mem (M := M)
    (TransitiveModel.trans (M := M) TransitiveModel.omega_mem (zfNat_mem_omega 2))

/-- `rndBinSeqs` is countable in `M`. -/
theorem isCountableIn_rndBinSeqs : IsCountableIn M (rndBinSeqs.{u}) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  refine isCountableIn_of_subset rndBinSeqs_mem hFW (fun s hs => ?_)
    (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFW)
  obtain ⟨n, hn, hF⟩ := mem_finSeqs.mp hs
  refine mem_finSeqs.mpr ⟨n, hn, ⟨fun p hp => ?_, hF.2⟩⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨hx, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hy⟩

end BinaryFinSeqs

end TopologyByExample.Forcing
