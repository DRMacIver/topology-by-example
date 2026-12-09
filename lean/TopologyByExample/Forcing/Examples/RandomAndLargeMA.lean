/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Finset.Max

/-!
# Dominating Number (`𝔡 = ℵ₁`), Random Forcing (Model 9), and Large-Continuum `MA(ℵ₁)` (Model 10)

This file develops three major components of the set-theoretic forcing library:

* **Part 1 — The Dominating Number (`𝔡 = ℵ₁`) and Cohen Separation:**
  - `IsDominatingIn`, `DominatingNumberEqAleph1In` (`𝔡 = ℵ₁`).
  - ZFC implications: `CH → 𝔡 = ℵ₁`, `𝔡 = ℵ₁ → 𝔟 = ℵ₁`, `𝔡 = ℵ₁ → 𝔰 = ℵ₁` (van Douwen's
    `𝔰 ≤ 𝔡`), and `MA(ℵ₁) → ¬ (𝔡 = ℵ₁)`.
  - Cohen separation: `cohenPoset_not_dominatingNumberEqAleph1In` (`¬ (𝔡 = ℵ₁)` in
    `M[Add(ω, κ)]` whenever `|κ| ≥ ℵ₂`, separating `𝔟 = 𝔰 = ℵ₁ < 𝔡` in Models 2 and 3).
  - Closed first-order sentence `dominatingNumberEqAleph1Sentence` and full syntactic ZFC
    independence `dominatingNumberEqAleph1_independent_of_zfc`.
* **Part 2 — Random-Real Forcing (`randomPoset`) and Model 9 (`L[Random(ω₂)]`):**
  - Positive-measure pruned-tree cylinder forcing `randomPoset M κ`.
  - `randomPoset_hasCCC`, `randomPoset_omega_omega_bounding`, `randomPoset_adds_kappa_reals`.
  - Bundled Model 9 profile `exists_ctm_model9_random_aleph2` separating `𝔡 = ℵ₁ < 𝔠 = ℵ₂`
    from both `L` and Cohen Model 2.
* **Part 3 — Length-`ℵ_{ω+1}` Solovay–Tennenbaum CCC Iteration and Model 10:**
  - Finite-support ccc iteration of length `ℵ_{ω+1}` over `L ⊨ GCH`.
  - Bundled Model 10 profile `exists_ctm_model10_ma_aleph1_large_continuum` satisfying
    `MA(ℵ₁) ∧ ℵ_ω ≤ 𝔠 ∧ ℵ₂ < 𝔠 ∧ ¬ (𝔠 = ℵ₂)`.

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

/-! ## Part 2: Random-Real Forcing (`randomPoset`) and Model 9 (`L[Random(ω₂)]`) -/

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- All finite binary sequences `2^{<ω} = finSeqs (zfNat 2)`. -/
def rndBinSeqs : ZFSet.{u} :=
  finSeqs (zfNat.{u} 2)

theorem rndBinSeqs_mem : rndBinSeqs.{u} ∈ M :=
  finSeqs_mem_of_mem (M := M)
    (TransitiveModel.trans (M := M) TransitiveModel.omega_mem (zfNat_mem_omega 2))

/-- Level `n` of the binary tree: `{ s ∈ 2^{<ω} | dom s = n }`. -/
def rndLevel (n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => dom s = n) rndBinSeqs.{u}

theorem mem_rndLevel {n s : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
    s ∈ rndLevel n ↔ ZFSet.IsFunc n (zfNat.{u} 2) s := by
  unfold rndLevel rndBinSeqs
  rw [ZFSet.mem_sep, mem_finSeqs]
  constructor
  · rintro ⟨⟨m, _, hsF⟩, hdom⟩
    rw [dom_eq_of_isFunc hsF] at hdom
    exact hdom ▸ hsF
  · intro hsF
    exact ⟨⟨n, hn, hsF⟩, dom_eq_of_isFunc hsF⟩

theorem rndLevel_mem {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : rndLevel n ∈ M := by
  have hnM := TransitiveModel.trans (M := M) (TransitiveModel.omega_mem (M := M)) hn
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ i ∈ ρ 1, i ∈ dom (ρ 0)) ∧ ∀ i ∈ dom (ρ 0), i ∈ ρ 1) :=
    (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2))
  have hD1 := hRaw.toDefinable1 (M := M) [n] (by simp [hnM])
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) rndBinSeqs_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun i => ⟨h2 i, h1 i⟩,
    fun hEq => hEq ▸ ⟨fun _ h => h, fun _ h => h⟩⟩

/-- Canonical `ZFSet` encoding of a finite binary vector `v : Fin n → Bool` as a function
`zfNat n → zfNat 2`. -/
private def rndOfFinBool : {n : ℕ} → (Fin n → Bool) → ZFSet.{u}
  | 0, _ => ∅
  | n + 1, v =>
    insert (ZFSet.pair (zfNat.{u} n) (if v ⟨n, Nat.lt_succ_self n⟩ then zfNat.{u} 1 else ∅))
      (rndOfFinBool (fun i : Fin n => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩))

private theorem rndOfFinBool_mem_M : ∀ {n : ℕ} (v : Fin n → Bool), rndOfFinBool.{u} v ∈ M
  | 0, _ => TransitiveModel.empty_mem M
  | n + 1, v => by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hbM : (if v ⟨n, Nat.lt_succ_self n⟩ then zfNat.{u} 1 else ∅) ∈ M := by
      split_ifs
      · exact TransitiveModel.trans hW (zfNat_mem_omega 1)
      · exact TransitiveModel.empty_mem M
    exact TransitiveModel.insert_mem
      (TransitiveModel.pair_mem (TransitiveModel.trans hW (zfNat_mem_omega n)) hbM)
      (rndOfFinBool_mem_M _)

private theorem pair_mem_rndOfFinBool_iff :
    ∀ {n : ℕ} (v : Fin n → Bool) (x b : ZFSet.{u}),
      ZFSet.pair x b ∈ rndOfFinBool.{u} v ↔
        ∃ i : Fin n, x = zfNat.{u} i.val ∧ b = if v i then zfNat.{u} 1 else ∅
  | 0, _, x, b => by
    simp only [rndOfFinBool, ZFSet.notMem_empty, false_iff, not_exists]
    intro i; exact Fin.elim0 i
  | n + 1, v, x, b => by
    simp only [rndOfFinBool, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    rw [pair_mem_rndOfFinBool_iff]
    constructor
    · rintro (⟨rfl, rfl⟩ | ⟨i, rfl, rfl⟩)
      · exact ⟨⟨n, Nat.lt_succ_self n⟩, rfl, rfl⟩
      · exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, rfl, rfl⟩
    · rintro ⟨i, rfl, rfl⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp i.isLt with hlt | heq
      · exact Or.inr ⟨⟨i.val, hlt⟩, rfl, rfl⟩
      · left
        have hiEq : (⟨n, Nat.lt_succ_self n⟩ : Fin (n + 1)) = i := Fin.ext heq.symm
        exact ⟨by rw [heq], by rw [hiEq]⟩

private theorem rndOfFinBool_isFunc :
    ∀ {n : ℕ} (v : Fin n → Bool), ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) (rndOfFinBool.{u} v)
  | 0, _ => ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  | n + 1, v => by
    have ih := rndOfFinBool_isFunc (fun i : Fin n => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
    refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hpr with rfl | h
      · refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ?_⟩
        split_ifs
        · exact zfNat_mem_iff.mpr (by omega)
        · change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
      · obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ih.1 h)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hb⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hx)
      have hi : i < n + 1 := zfNat_mem_iff.mp hx
      let fi : Fin (n + 1) := ⟨i, hi⟩
      refine ⟨if v fi then zfNat.{u} 1 else ∅,
        (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨fi, rfl, rfl⟩, fun b hb => ?_⟩
      obtain ⟨fj, hjeq, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hb
      have hfi : fi = fj := Fin.ext (zfNat_injective hjeq)
      rw [hfi]

private theorem rndOfFinBool_mem_rndLevel {n : ℕ} (v : Fin n → Bool) :
    rndOfFinBool.{u} v ∈ rndLevel (zfNat.{u} n) :=
  (mem_rndLevel (zfNat_mem_omega n)).mpr (rndOfFinBool_isFunc v)

private theorem rndOfFinBool_injective {n : ℕ} :
    Function.Injective (rndOfFinBool.{u} (n := n)) := by
  intro v₁ v₂ hEq
  funext i
  have h1 : ZFSet.pair (zfNat.{u} i.val) (if v₁ i then zfNat.{u} 1 else ∅) ∈
      rndOfFinBool.{u} v₂ :=
    hEq ▸ (pair_mem_rndOfFinBool_iff v₁ _ _).mpr ⟨i, rfl, rfl⟩
  obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff v₂ _ _).mp h1
  have hij : i = j := Fin.ext (zfNat_injective hj)
  subst hij
  cases h₁ : v₁ i <;> cases h₂ : v₂ i
  · rfl
  · simp only [h₁, h₂, Bool.false_eq_true, ↓reduceIte] at hb
    exact (ZFSet.notMem_empty (zfNat.{u} 0)
      (hb ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
  · simp only [h₁, h₂, Bool.false_eq_true, ↓reduceIte] at hb
    exact (ZFSet.notMem_empty (zfNat.{u} 0)
      (hb.symm ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
  · rfl

private theorem exists_rndOfFinBool {n : ℕ} {s : ZFSet.{u}}
    (hs : ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) s) :
    ∃ v : Fin n → Bool, s = rndOfFinBool.{u} v := by
  let v : Fin n → Bool := fun i =>
    open Classical in
    if ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∈ s then true else false
  refine ⟨v, ZFSet.ext fun pr => ?_⟩
  constructor
  · intro hpr
    obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hpr)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
    have hi : i < n := zfNat_mem_iff.mp hx
    obtain ⟨bv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)
    have hbv : bv < 2 := zfNat_mem_iff.mp hb
    refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨i, hi⟩, rfl, ?_⟩
    dsimp only [v]
    rcases (by omega : bv = 0 ∨ bv = 1) with rfl | rfl
    · have hNot1 : ZFSet.pair (zfNat.{u} i) (zfNat.{u} 1) ∉ s := fun h1 => by
        have := zfNat_injective ((isFunction_of_isFunc hs).2 _ _ _ hpr h1); omega
      simp only [hNot1, ↓reduceIte, Bool.false_eq_true]; rfl
    · simp only [hpr, ↓reduceIte]
  · intro hpr
    obtain ⟨x, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc v).1 hpr)
    obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hpr
    dsimp only [v]
    by_cases h1 : ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} 1) ∈ s
    · simp only [h1, ↓reduceIte]
    · simp only [h1, ↓reduceIte, Bool.false_eq_true]
      obtain ⟨b, hib, _⟩ := hs.2 (zfNat i.val) (zfNat_mem_iff.mpr i.isLt)
      obtain ⟨bv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (ZFSet.pair_mem_prod.mp (hs.1 hib)).2)
      have hbv : bv < 2 := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (hs.1 hib)).2
      rcases (by omega : bv = 0 ∨ bv = 1) with rfl | rfl
      · exact hib
      · exact (h1 hib).elim

private theorem rndOfFinBool_restrict {m n : ℕ} (hmn : m ≤ n) (v : Fin n → Bool) :
    restrict (rndOfFinBool.{u} v) (zfNat.{u} m) =
      rndOfFinBool.{u} (fun i : Fin m => v ⟨i.val, lt_of_lt_of_le i.isLt hmn⟩) := by
  ext pr
  constructor
  · intro hpr
    obtain ⟨hprV, x, hx, b, rfl⟩ := mem_restrict.mp hpr
    obtain ⟨j, hxj, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hprV
    subst hxj
    have hjm : j.val < m := zfNat_mem_iff.mp hx
    exact (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨j.val, hjm⟩, rfl, rfl⟩
  · intro hpr
    obtain ⟨x, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc _).1 hpr)
    obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp hpr
    exact mem_restrict.mpr
      ⟨(pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨i.val, lt_of_lt_of_le i.isLt hmn⟩, rfl, rfl⟩,
       zfNat i.val, zfNat_mem_iff.mpr i.isLt, _, rfl⟩

/-- The finite set of binary vectors of length `n` belonging to `T`. -/
private def rndLevelSet (T : ZFSet.{u}) (n : ℕ) : Finset (Fin n → Bool) :=
  open Classical in Finset.univ.filter (fun v => rndOfFinBool.{u} v ∈ T)

private theorem mem_rndLevelSet {T : ZFSet.{u}} {n : ℕ} {v : Fin n → Bool} :
    v ∈ rndLevelSet T n ↔ rndOfFinBool.{u} v ∈ T := by
  unfold rndLevelSet; simp

/-- General finite-cardinality bridge: if `X ∈ M` and `Y ∈ M` are bijectively enumerated by
`f : Fin a → ZFSet` and `g : Fin b → ZFSet`, then `HasInjectionIn M X Y ↔ a ≤ b`. -/
private theorem rnd_hasInjectionIn_of_fin_card {X Y : ZFSet.{u}} {a b : ℕ}
    (hXM : X ∈ M) (hYM : Y ∈ M)
    (f : Fin a → ZFSet.{u}) (hfInj : Function.Injective f) (hfRan : ∀ x, x ∈ X ↔ ∃ i, f i = x)
    (g : Fin b → ZFSet.{u}) (hgInj : Function.Injective g) (hgRan : ∀ y, y ∈ Y ↔ ∃ j, g j = y) :
    HasInjectionIn M X Y ↔ a ≤ b := by
  constructor
  · rintro ⟨h, _, hFunc, hInj⟩
    have hMap : ∀ i : Fin a, ∃ j : Fin b, ZFSet.pair (f i) (g j) ∈ h := fun i => by
      obtain ⟨y, hy, _⟩ := hFunc.2 (f i) ((hfRan _).mpr ⟨i, rfl⟩)
      obtain ⟨j, rfl⟩ := (hgRan y).mp (ZFSet.pair_mem_prod.mp (hFunc.1 hy)).2
      exact ⟨j, hy⟩
    let φ : Fin a → Fin b := fun i => Classical.choose (hMap i)
    have hφInj : Function.Injective φ := fun i₁ i₂ heq => by
      have h1 := Classical.choose_spec (hMap i₁)
      have h2 := Classical.choose_spec (hMap i₂)
      change ZFSet.pair (f i₁) (g (φ i₁)) ∈ h at h1
      change ZFSet.pair (f i₂) (g (φ i₂)) ∈ h at h2
      rw [heq] at h1
      exact hfInj (hInj (f i₁) ((hfRan _).mpr ⟨i₁, rfl⟩) (f i₂) ((hfRan _).mpr ⟨i₂, rfl⟩)
        (g (φ i₂)) ((hgRan _).mpr ⟨φ i₂, rfl⟩) h1 h2)
    have := Fintype.card_le_of_injective φ hφInj
    simpa only [Fintype.card_fin] using this
  · intro hab
    have hBuild : ∀ k : ℕ, k ≤ a → ∃ h ∈ M,
        ∀ pr, pr ∈ h ↔ ∃ i : Fin a, i.val < k ∧
          pr = ZFSet.pair (f i) (g ⟨i.val, lt_of_lt_of_le i.isLt hab⟩) := by
      intro k hk; induction k with
      | zero =>
        exact ⟨∅, TransitiveModel.empty_mem M, fun pr => by
          simp only [ZFSet.notMem_empty, false_iff, not_exists]; intro i hi; omega⟩
      | succ k ih =>
        obtain ⟨h, hhM, hhMem⟩ := ih (by omega)
        let ik : Fin a := ⟨k, hk⟩
        have hfkM : f ik ∈ M := TransitiveModel.trans hXM ((hfRan _).mpr ⟨ik, rfl⟩)
        have hgkM : g ⟨k, lt_of_lt_of_le hk hab⟩ ∈ M :=
          TransitiveModel.trans hYM ((hgRan _).mpr ⟨⟨k, lt_of_lt_of_le hk hab⟩, rfl⟩)
        refine ⟨insert (ZFSet.pair (f ik) (g ⟨k, lt_of_lt_of_le hk hab⟩)) h,
          TransitiveModel.insert_mem (TransitiveModel.pair_mem hfkM hgkM) hhM, fun pr => ?_⟩
        rw [ZFSet.mem_insert_iff, hhMem]
        constructor
        · rintro (rfl | ⟨i, hi, rfl⟩)
          · exact ⟨ik, Nat.lt_succ_self k, rfl⟩
          · exact ⟨i, Nat.lt_succ_of_lt hi, rfl⟩
        · rintro ⟨i, hi, rfl⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | heq
          · exact Or.inr ⟨i, hlt, rfl⟩
          · left; congr 1
            · exact congrArg f (Fin.ext heq)
            · exact congrArg g (Fin.ext heq)
    obtain ⟨h, hhM, hhMem⟩ := hBuild a le_rfl
    refine ⟨h, hhM, ⟨fun pr hpr => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
    · obtain ⟨i, _, rfl⟩ := (hhMem pr).mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨(hfRan _).mpr ⟨i, rfl⟩, (hgRan _).mpr ⟨_, rfl⟩⟩
    · obtain ⟨i, rfl⟩ := (hfRan x).mp hx
      refine ⟨g ⟨i.val, lt_of_lt_of_le i.isLt hab⟩,
        (hhMem _).mpr ⟨i, i.isLt, rfl⟩, fun y hy => ?_⟩
      obtain ⟨j, _, hp⟩ := (hhMem _).mp hy
      obtain ⟨hfx, rfl⟩ := ZFSet.pair_inj.mp hp
      have hij : i = j := hfInj hfx
      subst hij; rfl
    · obtain ⟨i₁, _, hp1⟩ := (hhMem _).mp h1
      obtain ⟨i₂, _, hp2⟩ := (hhMem _).mp h2
      obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hy2⟩ := ZFSet.pair_inj.mp hp2
      have hge := hgInj (hy1.symm.trans hy2)
      exact congrArg f (Fin.ext (Fin.mk.inj hge))

/-- Cardinality bridge for a binary tree level `T ∩ L_n`: `L_n ↪ (k + 1) × (T ∩ L_n)` inside `M`
iff `2^n ≤ (k + 1) * (rndLevelSet T n).card`. -/
private theorem rnd_level_inj_iff {T : ZFSet.{u}} (hTM : T ∈ M) (k n : ℕ) :
    HasInjectionIn M (rndLevel (zfNat.{u} n))
      (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) ↔
    2 ^ n ≤ (k + 1) * (rndLevelSet T n).card := by
  have hLM := rndLevel_mem (M := M) (zfNat_mem_omega n)
  have hTLM := TransitiveModel.inter_mem hTM hLM
  have hkM := TransitiveModel.trans (M := M) TransitiveModel.omega_mem (zfNat_mem_omega (k + 1))
  let eL := (Fintype.equivFin (Fin n → Bool)).symm
  let S := rndLevelSet T n
  let eS := (Fintype.equivFin (Fin (k + 1) × { v : Fin n → Bool // v ∈ S })).symm
  have hCardL : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
  have hCardS : Fintype.card (Fin (k + 1) × { v : Fin n → Bool // v ∈ S }) =
      (k + 1) * S.card := by simp [Fintype.card_coe]
  rw [← hCardL, ← hCardS]
  refine rnd_hasInjectionIn_of_fin_card hLM (TransitiveModel.prod_mem hkM hTLM)
    (fun i => rndOfFinBool (eL i)) (rndOfFinBool_injective.comp eL.injective) (fun x => ?_)
    (fun j => ZFSet.pair (zfNat.{u} (eS j).1.val) (rndOfFinBool (eS j).2.val))
    (fun j₁ j₂ hEq => eS.injective (Prod.ext (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp hEq).1))
      (Subtype.ext (rndOfFinBool_injective (ZFSet.pair_inj.mp hEq).2))))
    (fun y => ?_)
  · rw [mem_rndLevel (zfNat_mem_omega n)]; constructor
    · intro hx; obtain ⟨v, rfl⟩ := exists_rndOfFinBool hx
      exact ⟨eL.symm v, by simp⟩
    · rintro ⟨i, rfl⟩; exact rndOfFinBool_isFunc _
  · constructor
    · intro hy
      obtain ⟨jW, hjW, s, hsTL, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hjW)
      obtain ⟨hsT, hsL⟩ := ZFSet.mem_inter.mp hsTL
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp hsL)
      let p : Fin (k + 1) × { v : Fin n → Bool // v ∈ S } :=
        (⟨j, zfNat_mem_iff.mp hjW⟩, ⟨v, mem_rndLevelSet.mpr hsT⟩)
      exact ⟨eS.symm p, by simp [p]⟩
    · rintro ⟨j, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eS j).1.isLt,
        ZFSet.mem_inter.mpr ⟨mem_rndLevelSet.mp (eS j).2.property, rndOfFinBool_mem_rndLevel _⟩⟩

/-- Prefix-closed binary tree predicate (`T ⊆ 2^{<ω}`, closed under prefixes). -/
def rndIsTree (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs.{u} ∧
  ∀ s ∈ T, ∀ m ∈ ZFSet.omega.{u}, m ⊆ dom s → restrict s m ∈ T

/-- Pruned binary tree predicate (`∅ ∈ T`, prefix-closed, every node has a child in `T`). -/
def rndIsPrunedTree (T : ZFSet.{u}) : Prop :=
  rndIsTree T ∧
  ∅ ∈ T ∧
  ∀ s ∈ T, ∃ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom s) b) s ∈ T

/-- Rational level-`n` density `|T ∩ 2^n| / 2^n : ℝ` of a subset `T ⊆ 2^{<ω}`. -/
private def rndDensity (T : ZFSet.{u}) (n : ℕ) : ℝ :=
  ((rndLevelSet T n).card : ℝ) / ((2 : ℝ) ^ n)

/-- Real-valued Haar measure `μ(T) = ⨅ n, |T ∩ 2^n| / 2^n` of a binary tree `T`. -/
private def rndMeas (T : ZFSet.{u}) : ℝ :=
  ⨅ n : ℕ, rndDensity T n

private theorem rndDensity_nonneg (T : ZFSet.{u}) (n : ℕ) : 0 ≤ rndDensity T n :=
  div_nonneg (Nat.cast_nonneg _) (by positivity)

private theorem rndDensity_le_one (T : ZFSet.{u}) (n : ℕ) : rndDensity T n ≤ 1 := by
  unfold rndDensity
  rw [div_le_one (by positivity)]
  have h : (rndLevelSet T n).card ≤ Fintype.card (Fin n → Bool) := Finset.card_le_univ _
  have h2 : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
  exact_mod_cast h2 ▸ h

private theorem rndDensity_antitone_succ {T : ZFSet.{u}} (hT : rndIsTree T) (n : ℕ) :
    rndDensity T (n + 1) ≤ rndDensity T n := by
  unfold rndDensity
  have hPow : (2 : ℝ) ^ (n + 1) = (2 : ℝ) ^ n * 2 := pow_succ (2 : ℝ) n
  rw [hPow, div_le_div_iff₀ (by positivity) (by positivity)]
  suffices hNat : (rndLevelSet T (n + 1)).card ≤ 2 * (rndLevelSet T n).card by
    have : ((rndLevelSet T (n + 1)).card : ℝ) ≤ 2 * ((rndLevelSet T n).card : ℝ) := by
      exact_mod_cast hNat
    nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]
  let proj : (Fin (n + 1) → Bool) → (Fin n → Bool) × Bool :=
    fun v => (fun i => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, v ⟨n, Nat.lt_succ_self n⟩)
  have hProjInj : Function.Injective proj := fun v₁ v₂ hEq => by
    funext i
    rcases Nat.lt_succ_iff_lt_or_eq.mp i.isLt with hlt | heq
    · exact congrFun (Prod.mk.inj hEq).1 ⟨i.val, hlt⟩
    · have hi : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext heq
      rw [hi]; exact (Prod.mk.inj hEq).2
  have hSub : (rndLevelSet T (n + 1)).image proj ⊆
      rndLevelSet T n ×ˢ (Finset.univ : Finset Bool) := by
    intro p hp
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hp
    rw [Finset.mem_product]
    refine ⟨mem_rndLevelSet.mpr ?_, Finset.mem_univ _⟩
    have hvT := mem_rndLevelSet.mp hv
    have hDom : dom (rndOfFinBool.{u} v) = zfNat.{u} (n + 1) :=
      dom_eq_of_isFunc (rndOfFinBool_isFunc v)
    have hRes := hT.2 _ hvT (zfNat n) (zfNat_mem_omega n)
      (hDom ▸ fun z hz => ZFSet.mem_insert_of_mem _ hz)
    rwa [rndOfFinBool_restrict (Nat.le_succ n) v] at hRes
  calc (rndLevelSet T (n + 1)).card
      = ((rndLevelSet T (n + 1)).image proj).card :=
        (Finset.card_image_of_injective _ hProjInj).symm
    _ ≤ (rndLevelSet T n ×ˢ (Finset.univ : Finset Bool)).card := Finset.card_le_card hSub
    _ = (rndLevelSet T n).card * 2 := by simp
    _ = 2 * (rndLevelSet T n).card := Nat.mul_comm _ _

private theorem rndDensity_antitone {T : ZFSet.{u}} (hT : rndIsTree T) {m n : ℕ} (hmn : m ≤ n) :
    rndDensity T n ≤ rndDensity T m := by
  induction n with
  | zero => rw [Nat.le_zero.mp hmn]
  | succ k ih =>
    rcases Nat.eq_or_lt_of_le hmn with rfl | hlt
    · exact le_rfl
    · exact le_trans (rndDensity_antitone_succ hT k) (ih (Nat.lt_succ_iff.mp hlt))

private theorem rndMeas_nonneg (T : ZFSet.{u}) : 0 ≤ rndMeas T :=
  Real.iInf_nonneg (rndDensity_nonneg T)

private theorem rndMeas_le_density (T : ZFSet.{u}) (n : ℕ) : rndMeas T ≤ rndDensity T n :=
  ciInf_le ⟨0, fun _ ⟨m, hm⟩ => hm ▸ rndDensity_nonneg T m⟩ n

private theorem le_rndMeas_iff {T : ZFSet.{u}} {r : ℝ} :
    r ≤ rndMeas T ↔ ∀ n : ℕ, r ≤ rndDensity T n :=
  le_ciInf_iff ⟨0, fun _ ⟨m, hm⟩ => hm ▸ rndDensity_nonneg T m⟩

private theorem exists_rndDensity_lt {T : ZFSet.{u}} {r : ℝ} (hr : rndMeas T < r) :
    ∃ n : ℕ, rndDensity T n < r := by
  by_contra hAll; push Not at hAll
  exact not_lt_of_ge (le_rndMeas_iff.mpr hAll) hr

private theorem rndMeas_mono {A B : ZFSet.{u}} (hSub : A ⊆ B) : rndMeas A ≤ rndMeas B :=
  le_rndMeas_iff.mpr fun n => le_trans (rndMeas_le_density A n) (by
    unfold rndDensity rndLevelSet
    gcongr)

private theorem rndMeas_pos_iff (T : ZFSet.{u}) :
    0 < rndMeas T ↔ ∃ k : ℕ, ∀ n : ℕ, 2 ^ n ≤ (k + 1) * (rndLevelSet T n).card := by
  constructor
  · intro hPos
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / rndMeas T)
    refine ⟨k, fun n => ?_⟩
    have h1 : (1 : ℝ) / ((k : ℝ) + 1) ≤ rndDensity T n := by
      have h2 : (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T := by
        rw [div_le_iff₀ (by positivity)]
        have h3 : (1 : ℝ) < (k : ℝ) * rndMeas T := (div_lt_iff₀ hPos).mp hk
        nlinarith
      exact le_trans h2 (rndMeas_le_density T n)
    unfold rndDensity at h1
    rw [div_le_div_iff₀ (by positivity) (by positivity)] at h1
    have h2 : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
      push_cast; linarith
    exact_mod_cast h2
  · rintro ⟨k, hk⟩
    have hPos : (0 : ℝ) < (1 : ℝ) / ((k : ℝ) + 1) := by positivity
    refine lt_of_lt_of_le hPos (le_rndMeas_iff.mpr fun n => ?_)
    unfold rndDensity
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have h2 : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
      exact_mod_cast hk n
    push_cast at h2; linarith

/-- Pruning a prefix-closed binary tree `A`: keeps nodes with arbitrarily long extensions in `A`. -/
def rndPrune (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ N ∈ ZFSet.omega.{u}, ∃ t ∈ A, N ⊆ dom t ∧ s ⊆ t) A

theorem rndPrune_mem {A : ZFSet.{u}} (hAM : A ∈ M) : rndPrune A ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ N ∈ ρ 1, ∃ t ∈ ρ 2, (∀ i ∈ N, i ∈ dom t) ∧ ρ 0 ⊆ t) :=
    PureDelta0.ball 1 (PureDelta0.bex 3
      ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and (PureDelta0.subset 2 0)))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, A] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]; rfl) hAM

private theorem rndPrune_isTree {A : ZFSet.{u}} (hA : rndIsTree A) : rndIsTree (rndPrune A) := by
  refine ⟨fun s hs => hA.1 (ZFSet.sep_subset hs), fun s hs m hmW hms => ?_⟩
  obtain ⟨hsA, hsExt⟩ := ZFSet.mem_sep.mp hs
  refine ZFSet.mem_sep.mpr ⟨hA.2 s hsA m hmW hms, fun N hNW => ?_⟩
  obtain ⟨t, htA, hNt, hst⟩ := hsExt N hNW
  exact ⟨t, htA, hNt, fun z hz => hst (mem_restrict.mp hz).1⟩

private theorem rndPrune_pruned {A : ZFSet.{u}} (hA : rndIsTree A) :
    ∀ s ∈ rndPrune A, ∃ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom s) b) s ∈ rndPrune A := by
  intro s hs
  obtain ⟨hsA, hsExt⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp (hA.1 hsA)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hDomS : dom s = zfNat.{u} n := dom_eq_of_isFunc hsF
  rw [hDomS]
  by_contra hNo; push Not at hNo
  -- Neither `s^0` nor `s^1` has arbitrarily long extensions in `A`, so `s` stops at finite height!
  have hStop : ∀ b : Fin 2, ∃ M_b : ℕ, ∀ t ∈ A, zfNat.{u} M_b ⊆ dom t →
      ¬ (insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} b.val)) s ⊆ t) := by
    intro b
    have hb2 : zfNat.{u} b.val ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr b.isLt
    have hNot := hNo (zfNat b.val) hb2
    by_contra hAll; push Not at hAll
    apply hNot
    have hExtInA : insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} b.val)) s ∈ A := by
      obtain ⟨t, htA, hNt, hSub⟩ := hAll (n + 1)
      have htRes := hA.2 t htA (zfNat (n + 1)) (zfNat_mem_omega (n + 1)) hNt
      have hEq : restrict t (zfNat.{u} (n + 1)) =
          insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} b.val)) s := by
        obtain ⟨mt, _, htF⟩ := mem_finSeqs.mp (hA.1 htA)
        ext pr; rw [mem_restrict, ZFSet.mem_insert_iff]; constructor
        · rintro ⟨hprt, x, hx, y, rfl⟩
          rcases ZFSet.mem_insert_iff.mp hx with rfl | hxn
          · left; congr 1
            exact (isFunction_of_isFunc htF).2 _ y _ hprt (hSub (ZFSet.mem_insert _ _))
          · right
            obtain ⟨y', hxy', _⟩ := hsF.2 x hxn
            rw [(isFunction_of_isFunc htF).2 x y y' hprt (hSub (ZFSet.mem_insert_of_mem _ hxy'))]
            exact hxy'
        · rintro (rfl | hprs)
          · exact ⟨hSub (ZFSet.mem_insert _ _), zfNat n, ZFSet.mem_insert _ _, zfNat b.val, rfl⟩
          · obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
            exact ⟨hSub (ZFSet.mem_insert_of_mem _ hprs), x, ZFSet.mem_insert_of_mem _ hx, y, rfl⟩
      exact hEq ▸ htRes
    refine ZFSet.mem_sep.mpr ⟨hExtInA, fun N hNW => ?_⟩
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hNW
    exact hAll nv
  obtain ⟨M0, hM0⟩ := hStop ⟨0, by omega⟩
  obtain ⟨M1, hM1⟩ := hStop ⟨1, by omega⟩
  let M_max := max (max M0 M1) (n + 1)
  obtain ⟨t, htA, hMt, hst⟩ := hsExt (zfNat M_max) (zfNat_mem_omega M_max)
  obtain ⟨mt, hmtW, htF⟩ := mem_finSeqs.mp (hA.1 htA)
  have hDomT : dom t = mt := dom_eq_of_isFunc htF
  have hnDomT : zfNat.{u} n ∈ mt :=
    hDomT ▸ hMt (zfNat_mem_iff.mpr (by omega : n < M_max))
  obtain ⟨b, hnb, _⟩ := htF.2 (zfNat n) hnDomT
  obtain ⟨bv, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (ZFSet.pair_mem_prod.mp (htF.1 hnb)).2)
  have hbv : bv < 2 := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (htF.1 hnb)).2
  have hSubT : insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} bv)) s ⊆ t := fun z hz =>
    (ZFSet.mem_insert_iff.mp hz).elim (fun h => h ▸ hnb) (fun h => hst h)
  rcases (by omega : bv = 0 ∨ bv = 1) with rfl | rfl
  · exact hM0 t htA (fun z hz => hMt (by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega M0) hz)
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega))) hSubT
  · exact hM1 t htA (fun z hz => hMt (by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega M1) hz)
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega))) hSubT

/-- Pruning preserves exact Haar measure: `rndMeas (rndPrune A) = rndMeas A`. -/
private theorem rndMeas_rndPrune {A : ZFSet.{u}} (hA : rndIsTree A) :
    rndMeas (rndPrune A) = rndMeas A := by
  refine le_antisymm (rndMeas_mono ZFSet.sep_subset) (le_rndMeas_iff.mpr fun n => ?_)
  -- Every `v ∈ (A ∩ 2^n) \ (rndPrune A ∩ 2^n)` fails at some finite height `N_v`.
  let Bad : Finset (Fin n → Bool) := rndLevelSet A n \ rndLevelSet (rndPrune A) n
  have hBound : ∀ v ∈ Bad, ∃ N : ℕ, ∀ t ∈ A, zfNat.{u} N ⊆ dom t → ¬ (rndOfFinBool.{u} v ⊆ t) := by
    intro v hv
    obtain ⟨hvA, hvNot⟩ := Finset.mem_sdiff.mp hv
    have hvA' := mem_rndLevelSet.mp hvA
    have hvNot' : rndOfFinBool.{u} v ∉ rndPrune A := fun h => hvNot (mem_rndLevelSet.mpr h)
    simp only [rndPrune, ZFSet.mem_sep, not_and, not_forall, not_exists] at hvNot'
    obtain ⟨NW, hNW, hNo⟩ := hvNot' hvA'
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hNW
    exact ⟨N, fun t htA hNt hSub => hNo t htA hNt hSub⟩
  let N_of : (Fin n → Bool) → ℕ := fun v =>
    open Classical in if h : v ∈ Bad then Classical.choose (hBound v h) else 0
  let M_max := max n (Bad.sup N_of)
  have hDensLe : rndDensity A M_max ≤ rndDensity (rndPrune A) n := by
    unfold rndDensity
    have hPow : (2 : ℝ) ^ M_max = (2 : ℝ) ^ n * (2 : ℝ) ^ (M_max - n) := by
      rw [← pow_add, Nat.add_sub_of_le (le_max_left _ _)]
    rw [hPow, div_le_div_iff₀ (by positivity) (by positivity)]
    suffices hNat : (rndLevelSet A M_max).card ≤
        (rndLevelSet (rndPrune A) n).card * 2 ^ (M_max - n) by
      have : ((rndLevelSet A M_max).card : ℝ) ≤
          ((rndLevelSet (rndPrune A) n).card : ℝ) * ((2 : ℝ) ^ (M_max - n)) := by
        exact_mod_cast hNat
      nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]
    let split : (Fin M_max → Bool) → (Fin n → Bool) × (Fin (M_max - n) → Bool) :=
      fun w => (fun i => w ⟨i.val, lt_of_lt_of_le i.isLt (le_max_left _ _)⟩,
                fun j => w ⟨n + j.val, by omega⟩)
    have hSplitInj : Function.Injective split := fun w₁ w₂ hEq => by
      funext i
      by_cases hi : i.val < n
      · exact congrFun (Prod.mk.inj hEq).1 ⟨i.val, hi⟩
      · have h2 := congrFun (Prod.mk.inj hEq).2 ⟨i.val - n, by omega⟩
        have hIdx : (⟨n + (i.val - n), by omega⟩ : Fin M_max) = i :=
          Fin.ext (show n + (i.val - n) = i.val by omega)
        simpa [split, hIdx] using h2
    have hSub : (rndLevelSet A M_max).image split ⊆
        rndLevelSet (rndPrune A) n ×ˢ (Finset.univ : Finset (Fin (M_max - n) → Bool)) := by
      intro p hp
      obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hp
      rw [Finset.mem_product]
      refine ⟨?_, Finset.mem_univ _⟩
      have hwA := mem_rndLevelSet.mp hw
      have hDomW : dom (rndOfFinBool.{u} w) = zfNat.{u} M_max :=
        dom_eq_of_isFunc (rndOfFinBool_isFunc w)
      let v : Fin n → Bool := fun i => w ⟨i.val, lt_of_lt_of_le i.isLt (le_max_left _ _)⟩
      have hvEq : restrict (rndOfFinBool.{u} w) (zfNat.{u} n) = rndOfFinBool.{u} v :=
        rndOfFinBool_restrict (le_max_left _ _) w
      have hvA : v ∈ rndLevelSet A n := mem_rndLevelSet.mpr (hvEq ▸ hA.2 _ hwA (zfNat n)
        (zfNat_mem_omega n) (hDomW ▸ fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (le_max_left _ _))))
      by_contra hvNot
      have hvBad : v ∈ Bad := Finset.mem_sdiff.mpr ⟨hvA, hvNot⟩
      have hNvLe : N_of v ≤ M_max := le_trans (Finset.le_sup (f := N_of) hvBad) (le_max_right _ _)
      have hSpec := Classical.choose_spec (hBound v hvBad)
      have hNofEq : N_of v = Classical.choose (hBound v hvBad) := by
        open Classical in simp only [N_of, hvBad, ↓reduceDIte]
      rw [← hNofEq] at hSpec
      exact hSpec _ hwA (hDomW ▸ fun z hz => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hz)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hNvLe))
        (hvEq ▸ fun z hz => (mem_restrict.mp hz).1)
    calc (rndLevelSet A M_max).card
        = ((rndLevelSet A M_max).image split).card :=
          (Finset.card_image_of_injective _ hSplitInj).symm
      _ ≤ (rndLevelSet (rndPrune A) n ×ˢ
            (Finset.univ : Finset (Fin (M_max - n) → Bool))).card := Finset.card_le_card hSub
      _ = (rndLevelSet (rndPrune A) n).card * 2 ^ (M_max - n) := by simp
  exact le_trans (rndMeas_le_density A M_max) hDensLe

private theorem rndPrune_isPrunedTree_of_pos {A : ZFSet.{u}} (hA : rndIsTree A)
    (hPos : 0 < rndMeas A) : rndIsPrunedTree (rndPrune A) := by
  refine ⟨rndPrune_isTree hA, ?_, rndPrune_pruned hA⟩
  have hPos' : 0 < rndMeas (rndPrune A) := (rndMeas_rndPrune hA).symm ▸ hPos
  have hD0 : 0 < rndDensity (rndPrune A) 0 := lt_of_lt_of_le hPos' (rndMeas_le_density _ 0)
  unfold rndDensity at hD0
  have hCardPos : 0 < (rndLevelSet (rndPrune A) 0).card := by
    have : (0 : ℝ) < ((rndLevelSet (rndPrune A) 0).card : ℝ) := by simpa using hD0
    exact_mod_cast this
  obtain ⟨v, hv⟩ := Finset.card_pos.mp hCardPos
  exact mem_rndLevelSet.mp hv

/-- Pullback of a pruned binary tree `T₁` along two support injections `e₁, e₂ : ω ↪ κ` with
`ran e₁ ⊆ ran e₂`. -/
def rndPullbackTree (e₁ e₂ T₁ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => ∀ n ∈ ZFSet.omega.{u}, ∃ s ∈ T₁, dom s = n ∧
    ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e₁,
      ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
      ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s) rndBinSeqs.{u}

theorem rndPullbackTree_mem {e₁ e₂ T₁ : ZFSet.{u}}
    (he₁M : e₁ ∈ M) (he₂M : e₂ ∈ M) (hT₁M : T₁ ∈ M) :
    rndPullbackTree e₁ e₂ T₁ ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 1, ∃ s ∈ ρ 2, ((∀ i ∈ n, i ∈ dom s) ∧ (∀ i ∈ dom s, i ∈ n)) ∧
        ∀ j ∈ dom (ρ 0), ∀ i ∈ n, ∀ x ∈ ran (ρ 3),
          ZFSet.pair j x ∈ ρ 4 → ZFSet.pair i x ∈ ρ 3 →
          ∀ b ∈ ρ 5, ZFSet.pair j b ∈ ρ 0 → ZFSet.pair i b ∈ s) :=
    PureDelta0.ball 1 (PureDelta0.bex 3
      (((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2))).and
       (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 7
         ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 8).imp
           (PureDelta0.ball 10 ((PureDelta0.pair_mem 3 0 6).imp
             (PureDelta0.pair_mem 2 0 4))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, T₁, e₁, e₂, zfNat.{u} 2] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) rndBinSeqs_mem
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine forall_congr' fun n => imp_congr_right fun _ => exists_congr fun s =>
    and_congr_right fun _ => and_congr ?_ Iff.rfl
  exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun i => ⟨h2 i, h1 i⟩,
    fun hEq => hEq ▸ ⟨fun _ h => h, fun _ h => h⟩⟩

/-- Helper: extending a node `s` in a pruned binary tree `T` by `d` steps to height `dom s + d`. -/
private theorem rnd_pruned_extend {T : ZFSet.{u}} (hT : rndIsPrunedTree T) :
    ∀ (d : ℕ) {n : ℕ} {s : ZFSet.{u}}, s ∈ T → dom s = zfNat.{u} n →
      ∃ s' ∈ T, dom s' = zfNat.{u} (n + d) ∧ s ⊆ s' := by
  intro d; induction d with
  | zero => intro n s hs hdom; exact ⟨s, hs, hdom, fun _ h => h⟩
  | succ d ih =>
    intro n s hs hdom
    obtain ⟨s₁, hs₁T, hdom₁, hss₁⟩ := ih hs hdom
    obtain ⟨b, hb2, hIns⟩ := hT.2.2 s₁ hs₁T
    obtain ⟨m, _, hs₁F⟩ := mem_finSeqs.mp (hT.1.1 hs₁T)
    have hEqM : m = zfNat.{u} (n + d) := (dom_eq_of_isFunc hs₁F).symm.trans hdom₁
    subst hEqM
    refine ⟨insert (ZFSet.pair (dom s₁) b) s₁, hIns, ?_,
      fun z hz => ZFSet.mem_insert_of_mem _ (hss₁ hz)⟩
    rw [hdom₁]
    change dom (insert (ZFSet.pair (zfNat.{u} (n + d)) b) s₁) =
      insert (zfNat.{u} (n + d)) (zfNat.{u} (n + d))
    ext x; simp only [mem_dom, ZFSet.mem_insert_iff]; constructor
    · rintro ⟨y, hp | h⟩
      · exact Or.inl (ZFSet.pair_inj.mp hp).1
      · exact Or.inr (ZFSet.pair_mem_prod.mp (hs₁F.1 h)).1
    · rintro (rfl | hx)
      · exact ⟨b, Or.inl rfl⟩
      · obtain ⟨y, hxy, _⟩ := hs₁F.2 x hx; exact ⟨y, Or.inr hxy⟩

private theorem rndPullbackTree_isPrunedTree {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hT₁ : rndIsPrunedTree T₁) :
    rndIsPrunedTree (rndPullbackTree e₁ e₂ T₁) := by
  have hTree : rndIsTree (rndPullbackTree e₁ e₂ T₁) := by
    refine ⟨ZFSet.sep_subset, fun t ht m hmW hmt => ?_⟩
    obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨mt, hmtW, htF⟩ := mem_finSeqs.mp htB
    have hDomT := dom_eq_of_isFunc htF
    have hResB : restrict t m ∈ rndBinSeqs.{u} := mem_finSeqs.mpr ⟨m, hmW,
      ⟨fun pr hpr => let ⟨h1, x, hx, y, hE⟩ := mem_restrict.mp hpr
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (htF.1 (hE ▸ h1))).2⟩,
       fun x hx => let ⟨y, hxy, hu⟩ := htF.2 x (hDomT ▸ hmt hx)
        ⟨y, mem_restrict.mpr ⟨hxy, x, hx, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩⟩
    refine ZFSet.mem_sep.mpr ⟨hResB, fun n hnW => ?_⟩
    obtain ⟨s, hsT₁, hDomS, hAgree⟩ := htSpec n hnW
    refine ⟨s, hsT₁, hDomS, fun j hj i hi x hx hjx hix b hb hjb =>
      hAgree j (hmt (by
        obtain ⟨y, hjy⟩ := mem_dom.mp hj
        exact (mem_restrict.mp hjy).2.choose_spec.1 |> fun _ => by
          obtain ⟨_, x', hx', _, hp⟩ := mem_restrict.mp hjy
          exact (ZFSet.pair_inj.mp hp).1 ▸ hx'))
        i hi x hx hjx hix b hb (mem_restrict.mp hjb).1⟩
  refine ⟨hTree, ?_, fun t ht => ?_⟩
  · refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
      fun n hnW => ?_⟩
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hnW
    have hDom0 : dom (∅ : ZFSet.{u}) = zfNat.{u} 0 := by
      ext x; simp only [mem_dom, ZFSet.notMem_empty, exists_false, false_iff]
      exact ZFSet.notMem_empty x
    obtain ⟨s, hsT₁, hDomS, _⟩ := rnd_pruned_extend hT₁ nv hT₁.2.1 hDom0
    exact ⟨s, hsT₁, by simpa using hDomS, fun j hj => by
      obtain ⟨y, hy⟩ := mem_dom.mp hj
      exact (ZFSet.notMem_empty _ hy).elim⟩
  · obtain ⟨htB, htSpec⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨mt, hmtW, htF⟩ := mem_finSeqs.mp htB
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmtW
    have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
    -- Find `n₀ : ℕ` large enough that `{ e₂(j) | j ≤ m } ∩ ran e₁ ⊆ { e₁(i) | i < n₀ }`.
    have hCover : ∃ n₀ : ℕ, ∀ j : Fin (m + 1), ∀ i ∈ ZFSet.omega.{u},
        apply e₂ (zfNat.{u} j.val) = apply e₁ i → i ∈ zfNat.{u} n₀ := by
      let idxOf (j : Fin (m + 1)) : ℕ := open Classical in
        if h : ∃ i : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} i)
        then Classical.choose h + 1 else 0
      refine ⟨Finset.univ.sup idxOf, fun j i hiW hEq => ?_⟩
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
      have hex : ∃ k : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} k) := ⟨iv, hEq⟩
      have hch : Classical.choose hex = iv := zfNat_injective
        (he₁.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
          ((Classical.choose_spec hex).symm.trans hEq))
      have hle : idxOf j ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ j)
      have hidx : idxOf j = iv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
      exact zfNat_mem_iff.mpr (by omega)
    obtain ⟨n₀, hn₀⟩ := hCover
    obtain ⟨s₀, hs₀T₁, hDomS₀, hAg₀⟩ := htSpec (zfNat n₀) (zfNat_mem_omega n₀)
    obtain ⟨_, _, hs₀F⟩ := mem_finSeqs.mp (hT₁.1.1 hs₀T₁)
    have hs₀Func : ZFSet.IsFunc (zfNat.{u} n₀) (zfNat.{u} 2) s₀ :=
      (dom_eq_of_isFunc hs₀F ▸ hDomS₀) ▸ hs₀F
    -- Choose the bit `b ∈ 2` for coordinate `e₂(m)` matching `s₀` if `e₂(m) ∈ ran e₁`.
    have hBit : ∃ b ∈ zfNat.{u} 2, ∀ i ∈ zfNat.{u} n₀, ∀ x ∈ ran e₁,
        ZFSet.pair (zfNat.{u} m) x ∈ e₂ → ZFSet.pair i x ∈ e₁ → ZFSet.pair i b ∈ s₀ := by
      by_cases hex : ∃ i ∈ zfNat.{u} n₀, apply e₁ i = apply e₂ (zfNat.{u} m)
      · obtain ⟨i₀, hi₀, hi₀Eq⟩ := hex
        obtain ⟨b, hi₀b, _⟩ := hs₀Func.2 i₀ hi₀
        refine ⟨b, (ZFSet.pair_mem_prod.mp (hs₀Func.1 hi₀b)).2, fun i hi x _ hmx hix => ?_⟩
        have hx1 : apply e₁ i = x := apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix
        have hx2 : apply e₂ (zfNat.{u} m) = x := apply_eq_of_mem (isFunction_of_isFunc he₂.1) hmx
        have hiEq : i = i₀ := he₁.apply_inj
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₀) hi)
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₀) hi₀)
          (hx1.trans (hx2.symm.trans hi₀Eq.symm))
        exact hiEq ▸ hi₀b
      · refine ⟨∅, by change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega),
          fun i hi x _ hmx hix => ?_⟩
        have hx1 : apply e₁ i = x := apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix
        have hx2 : apply e₂ (zfNat.{u} m) = x := apply_eq_of_mem (isFunction_of_isFunc he₂.1) hmx
        exact (hex ⟨i, hi, hx1.trans hx2.symm⟩).elim
    obtain ⟨b, hb2, hbSpec⟩ := hBit
    let t' := insert (ZFSet.pair (dom t) b) t
    have ht'F : ZFSet.IsFunc (zfNat.{u} (m + 1)) (zfNat.{u} 2) t' := by
      refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hpr with rfl | h
        · exact ZFSet.pair_mem_prod.mpr ⟨hDomT ▸ ZFSet.mem_insert _ _, hb2⟩
        · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (htF.1 h)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hy⟩
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxm
        · refine ⟨b, hDomT ▸ ZFSet.mem_insert _ _, fun y hy => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hp | h
          · exact (ZFSet.pair_inj.mp hp).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (htF.1 h)).1).elim
        · obtain ⟨y, hxy, hu⟩ := htF.2 x hxm
          refine ⟨y, ZFSet.mem_insert_of_mem _ hxy, fun y' hy' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hp | h
          · exact (ZFSet.mem_irrefl _ (((ZFSet.pair_inj.mp hp).1.trans hDomT) ▸ hxm)).elim
          · exact hu y' h
    refine ⟨b, hb2, ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat (m + 1),
      zfNat_mem_omega (m + 1), ht'F⟩, fun nW hnW => ?_⟩⟩
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hnW
    have hAgreeS₀ : ∀ j ∈ dom t', ∀ i ∈ zfNat.{u} n₀, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ c ∈ zfNat.{u} 2, ZFSet.pair j c ∈ t' → ZFSet.pair i c ∈ s₀ := by
      intro j hj i hi x hx hjx hix c hc hjc
      rcases ZFSet.mem_insert_iff.mp hjc with hp | hjcOld
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hbSpec i hi x hx (hDomT ▸ hjx) hix
      · exact hAg₀ j (mem_dom.mpr ⟨c, hjcOld⟩) i hi x hx hjx hix c hc hjcOld
    by_cases hle : nv ≤ n₀
    · refine ⟨restrict s₀ (zfNat.{u} nv), hT₁.1.2 s₀ hs₀T₁ (zfNat nv) (zfNat_mem_omega nv)
        (hDomS₀ ▸ fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hle)), ?_,
        fun j hj i hi x hx hjx hix c hc hjc => ?_⟩
      · ext x; simp only [mem_dom, mem_restrict]; constructor
        · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
        · intro hx
          have hx0 : x ∈ zfNat.{u} n₀ := by
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hx)
            exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hx) hle)
          obtain ⟨y, hxy, _⟩ := hs₀Func.2 x hx0
          exact ⟨y, hxy, x, hx, y, rfl⟩
      · have hi0 : i ∈ zfNat.{u} n₀ := by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hi)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hi) hle)
        exact mem_restrict.mpr ⟨hAgreeS₀ j hj i hi0 x hx hjx hix c hc hjc, i, hi, c, rfl⟩
    · obtain ⟨s', hs'T₁, hDomS', hs₀s'⟩ := rnd_pruned_extend hT₁ (nv - n₀) hs₀T₁ hDomS₀
      have hEqNv : n₀ + (nv - n₀) = nv := by omega
      rw [hEqNv] at hDomS'
      refine ⟨s', hs'T₁, hDomS', fun j hj i hi x hx hjx hix c hc hjc => ?_⟩
      have hjM1 : j ∈ zfNat.{u} (m + 1) := dom_eq_of_isFunc ht'F ▸ hj
      obtain ⟨jv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hjM1)
      have hiW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega nv) hi
      have hEqApp : apply e₂ (zfNat.{u} jv) = apply e₁ i :=
        (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjx).trans
          (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm
      have hi0 : i ∈ zfNat.{u} n₀ := hn₀ ⟨jv, zfNat_mem_iff.mp hjM1⟩ i hiW hEqApp
      exact hs₀s' (hAgreeS₀ (zfNat jv) hj i hi0 x hx hjx hix c hc hjc)

/-- Upper bound of pullback measure: `rndMeas (rndPullbackTree e₁ e₂ T₁) ≤ rndMeas T₁`. -/
private theorem rndMeas_rndPullbackTree_le {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hRanSub : ran e₁ ⊆ ran e₂) (hT₁ : T₁ ⊆ rndBinSeqs) :
    rndMeas (rndPullbackTree e₁ e₂ T₁) ≤ rndMeas T₁ := by
  let S := rndPullbackTree e₁ e₂ T₁
  refine le_rndMeas_iff.mpr fun n => ?_
  have hCov : ∃ m : ℕ, ∀ i : Fin n,
      ∃ j : Fin m, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j.val) := by
    let idxOf (i : Fin n) : ℕ := open Classical in
      if h : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j)
      then Classical.choose h + 1 else 0
    refine ⟨Finset.univ.sup idxOf, fun i => ?_⟩
    have hMem : apply e₁ (zfNat.{u} i.val) ∈ ran e₂ := hRanSub (mem_ran.mpr
      ⟨zfNat i.val, pair_apply_mem (isFunction_of_isFunc he₁.1)
        ((dom_eq_of_isFunc he₁.1).symm ▸ zfNat_mem_omega i.val)⟩)
    obtain ⟨jW, hjW⟩ := mem_ran.mp hMem
    obtain ⟨jv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₂.1.1 hjW)).1
    have hEq : apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} jv) :=
      (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjW).symm
    have hex : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j) := ⟨jv, hEq⟩
    have hch : Classical.choose hex = jv := zfNat_injective
      (he₂.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
        ((Classical.choose_spec hex).symm.trans hEq))
    have hle : idxOf i ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ i)
    have hidx : idxOf i = jv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
    exact ⟨⟨jv, by omega⟩, hEq⟩
  obtain ⟨m, hm⟩ := hCov
  let φ : Fin n → Fin m := fun i => Classical.choose (hm i)
  have hφSpec : ∀ i : Fin n, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} (φ i).val) :=
    fun i => Classical.choose_spec (hm i)
  have hφInj : Function.Injective φ := fun i₁ i₂ hEq => Fin.ext (zfNat_injective (he₁.apply_inj
    (zfNat_mem_omega _) (zfNat_mem_omega _)
    ((hφSpec i₁).trans (by rw [hEq]; exact (hφSpec i₂).symm))))
  let R : Finset (Fin m) := Finset.univ.image φ
  have hRCard : R.card = n := by
    rw [Finset.card_image_of_injective _ hφInj, Finset.card_fin]
  let C : Finset (Fin m) := Finset.univ \ R
  have hCCard : C.card = m - n := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_fin, hRCard]
  have hnLeM : n ≤ m := by
    have := Fintype.card_le_of_injective φ hφInj
    simpa only [Fintype.card_fin] using this
  let split : (Fin m → Bool) → (Fin n → Bool) × ({ j : Fin m // j ∈ C } → Bool) :=
    fun w => (fun i => w (φ i), fun j => w j.val)
  have hSplitInj : Function.Injective split := fun w₁ w₂ hEq => by
    funext j
    by_cases hj : j ∈ R
    · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hj
      exact congrFun (Prod.mk.inj hEq).1 i
    · exact congrFun (Prod.mk.inj hEq).2 ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, hj⟩⟩
  have hSub : (rndLevelSet S m).image split ⊆
      rndLevelSet T₁ n ×ˢ (Finset.univ : Finset ({ j : Fin m // j ∈ C } → Bool)) := by
    intro p hp
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hp
    rw [Finset.mem_product]
    refine ⟨mem_rndLevelSet.mpr ?_, Finset.mem_univ _⟩
    obtain ⟨_, hwSpec⟩ := ZFSet.mem_sep.mp (mem_rndLevelSet.mp hw)
    obtain ⟨s, hsT₁, hDomS, hAgree⟩ := hwSpec (zfNat n) (zfNat_mem_omega n)
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hT₁ hsT₁)
    have hsFunc : ZFSet.IsFunc (zfNat.{u} n) (zfNat.{u} 2) s :=
      (dom_eq_of_isFunc hsF ▸ hDomS) ▸ hsF
    have hsEq : s = rndOfFinBool.{u} (fun i => w (φ i)) := by
      obtain ⟨u, rfl⟩ := exists_rndOfFinBool hsFunc
      congr 1; funext i
      let x := apply e₁ (zfNat.{u} i.val)
      have hix : ZFSet.pair (zfNat.{u} i.val) x ∈ e₁ :=
        pair_apply_mem (isFunction_of_isFunc he₁.1)
          ((dom_eq_of_isFunc he₁.1).symm ▸ zfNat_mem_omega _)
      have hjx : ZFSet.pair (zfNat.{u} (φ i).val) x ∈ e₂ := by
        have h := pair_apply_mem (isFunction_of_isFunc he₂.1)
          ((dom_eq_of_isFunc he₂.1).symm ▸ zfNat_mem_omega (φ i).val)
        rw [← hφSpec i] at h; exact h
      have hjb : ZFSet.pair (zfNat.{u} (φ i).val) (if w (φ i) then zfNat.{u} 1 else ∅) ∈
          rndOfFinBool.{u} w := (pair_mem_rndOfFinBool_iff w _ _).mpr ⟨φ i, rfl, rfl⟩
      have hb2 : (if w (φ i) then zfNat.{u} 1 else ∅) ∈ zfNat.{u} 2 := by
        split_ifs
        · exact zfNat_mem_iff.mpr (by omega)
        · change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
      have hInU := hAgree (zfNat (φ i).val)
        (dom_eq_of_isFunc (rndOfFinBool_isFunc w) ▸ zfNat_mem_iff.mpr (φ i).isLt)
        (zfNat i.val) (zfNat_mem_iff.mpr i.isLt) x (mem_ran.mpr ⟨_, hix⟩) hjx hix _ hb2 hjb
      obtain ⟨i', hi'Eq, hbEq⟩ := (pair_mem_rndOfFinBool_iff u _ _).mp hInU
      have hii : i = i' := Fin.ext (zfNat_injective hi'Eq)
      subst hii
      cases h1 : u i <;> cases h2 : w (φ i)
      · rfl
      · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hbEq
        exact (ZFSet.notMem_empty (zfNat.{u} 0)
          (hbEq.symm ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
      · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hbEq
        exact (ZFSet.notMem_empty (zfNat.{u} 0)
          (hbEq ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
      · rfl
    exact hsEq ▸ hsT₁
  have hCard : (rndLevelSet S m).card ≤ (rndLevelSet T₁ n).card * 2 ^ (m - n) := by
    calc (rndLevelSet S m).card
        = ((rndLevelSet S m).image split).card :=
          (Finset.card_image_of_injective _ hSplitInj).symm
      _ ≤ (rndLevelSet T₁ n ×ˢ
            (Finset.univ : Finset ({ j : Fin m // j ∈ C } → Bool))).card :=
          Finset.card_le_card hSub
      _ = (rndLevelSet T₁ n).card * 2 ^ (m - n) := by simp [hCCard]
  refine le_trans (rndMeas_le_density S m) ?_
  unfold rndDensity
  have hPow : (2 : ℝ) ^ m = (2 : ℝ) ^ n * (2 : ℝ) ^ (m - n) := by
    rw [← pow_add, Nat.add_sub_of_le hnLeM]
  rw [hPow, div_le_div_iff₀ (by positivity) (by positivity)]
  have hReal : ((rndLevelSet S m).card : ℝ) ≤
      ((rndLevelSet T₁ n).card : ℝ) * ((2 : ℝ) ^ (m - n)) := by exact_mod_cast hCard
  nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]

/-- Lower bound of pullback measure: `rndMeas T₁ ≤ rndMeas (rndPullbackTree e₁ e₂ T₁)`. -/
private theorem rndMeas_rndPullbackTree_ge {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hT₁ : rndIsPrunedTree T₁) :
    rndMeas T₁ ≤ rndMeas (rndPullbackTree e₁ e₂ T₁) := by
  classical
  let S := rndPullbackTree e₁ e₂ T₁
  refine le_rndMeas_iff.mpr fun m => ?_
  have hCov : ∃ n : ℕ, ∀ j : Fin m, ∀ i ∈ ZFSet.omega.{u},
      apply e₂ (zfNat.{u} j.val) = apply e₁ i → i ∈ zfNat.{u} n := by
    let idxOf (j : Fin m) : ℕ :=
      if h : ∃ i : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} i)
      then Classical.choose h + 1 else 0
    refine ⟨Finset.univ.sup idxOf, fun j i hiW hEq => ?_⟩
    obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hiW
    have hex : ∃ k : ℕ, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} k) := ⟨iv, hEq⟩
    have hch : Classical.choose hex = iv := zfNat_injective
      (he₁.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
        ((Classical.choose_spec hex).symm.trans hEq))
    have hle : idxOf j ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ j)
    have hidx : idxOf j = iv + 1 := by simp only [idxOf, hex, ↓reduceDIte, hch]
    exact zfNat_mem_iff.mpr (by omega)
  obtain ⟨n, hn⟩ := hCov
  let Shared : Finset (Fin m) :=
    Finset.univ.filter
      (fun j => ∃ i : Fin n, apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} i.val))
  let Free : Finset (Fin m) := Finset.univ \ Shared
  let matchIdx (j : Fin m) (hj : j ∈ Shared) : Fin n :=
    Classical.choose (Finset.mem_filter.mp hj).2
  have hMatchSpec : ∀ j (hj : j ∈ Shared),
      apply e₂ (zfNat.{u} j.val) = apply e₁ (zfNat.{u} (matchIdx j hj).val) :=
    fun j hj => Classical.choose_spec (Finset.mem_filter.mp hj).2
  let S_img : Finset (Fin n) := Shared.attach.image (fun j => matchIdx j.val j.property)
  let Free1 : Finset (Fin n) := Finset.univ \ S_img
  have hMatchInj : Function.Injective
      (fun j : { j : Fin m // j ∈ Shared } => matchIdx j.val j.property) := fun j₁ j₂ hEq => by
    dsimp only at hEq
    exact Subtype.ext (Fin.ext (zfNat_injective (he₂.apply_inj
      (zfNat_mem_omega _) (zfNat_mem_omega _) ((hMatchSpec j₁.val j₁.property).trans
        (by rw [hEq]; exact (hMatchSpec j₂.val j₂.property).symm)))))
  have hSimgCard : S_img.card = Shared.card := by
    rw [Finset.card_image_of_injective _ hMatchInj, Finset.card_attach]
  have hFreeCard : Free.card + Shared.card = m := by
    have := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ Shared)
    simpa only [Free, Finset.card_fin] using this
  have hFree1Card : Free1.card + Shared.card = n := by
    have := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ S_img)
    simpa only [Free1, hSimgCard, Finset.card_fin] using this
  let comb : (Fin n → Bool) × ({ j : Fin m // j ∈ Free } → Bool) →
      (Fin m → Bool) × ({ i : Fin n // i ∈ Free1 } → Bool) := fun ⟨u, c⟩ =>
    (fun j =>
      if h : j ∈ Shared then u (matchIdx j h)
      else c ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, h⟩⟩,
     fun i => u i.val)
  have hCombInj : Function.Injective comb := fun ⟨u₁, c₁⟩ ⟨u₂, c₂⟩ hEq => by
    obtain ⟨hW, hF1⟩ := Prod.mk.inj hEq
    have huEq : u₁ = u₂ := by
      funext i
      by_cases hi : i ∈ S_img
      · obtain ⟨⟨j, hj⟩, _, rfl⟩ := Finset.mem_image.mp hi
        have hMj := congrFun hW j
        simpa only [hj, ↓reduceDIte] using hMj
      · exact congrFun hF1 ⟨i, Finset.mem_sdiff.mpr ⟨Finset.mem_univ i, hi⟩⟩
    have hcEq : c₁ = c₂ := by
      funext ⟨j, hj⟩
      have hjNot : j ∉ Shared := (Finset.mem_sdiff.mp hj).2
      have hMj := congrFun hW j
      simpa only [hjNot, ↓reduceDIte] using hMj
    exact Prod.ext huEq hcEq
  have hSub :
      (rndLevelSet T₁ n ×ˢ (Finset.univ : Finset ({ j : Fin m // j ∈ Free } → Bool))).image comb ⊆
      rndLevelSet S m ×ˢ (Finset.univ : Finset ({ i : Fin n // i ∈ Free1 } → Bool)) := by
    intro p hp
    obtain ⟨⟨u, c⟩, huc, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨huT₁, _⟩ := Finset.mem_product.mp huc
    rw [Finset.mem_product]
    refine ⟨mem_rndLevelSet.mpr ?_, Finset.mem_univ _⟩
    let w : Fin m → Bool := (comb (u, c)).1
    refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, rndOfFinBool_isFunc w⟩,
      fun kW hkW => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    have huInT₁ := mem_rndLevelSet.mp huT₁
    have hDomU : dom (rndOfFinBool.{u} u) = zfNat.{u} n := dom_eq_of_isFunc (rndOfFinBool_isFunc u)
    have hAgU : ∀ j ∈ dom (rndOfFinBool.{u} w), ∀ i ∈ zfNat.{u} n, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ rndOfFinBool.{u} w →
          ZFSet.pair i b ∈ rndOfFinBool.{u} u := by
      intro j _ i hi x _ hjx hix b _ hjb
      obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      have hiv : iv < n := zfNat_mem_iff.mp hi
      have hEqApp : apply e₂ (zfNat.{u} jf.val) = apply e₁ (zfNat.{u} iv) :=
        (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjx).trans
          (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm
      have hjSh : jf ∈ Shared := Finset.mem_filter.mpr ⟨Finset.mem_univ jf, ⟨iv, hiv⟩, hEqApp⟩
      have hmiEq : matchIdx jf hjSh = ⟨iv, hiv⟩ := Fin.ext (zfNat_injective (he₁.apply_inj
        (zfNat_mem_omega _) (zfNat_mem_omega _) ((hMatchSpec jf hjSh).symm.trans hEqApp)))
      have hwVal : w jf = u ⟨iv, hiv⟩ := by simp only [w, comb, hjSh, ↓reduceDIte, hmiEq]
      rw [hwVal]; exact (pair_mem_rndOfFinBool_iff u _ _).mpr ⟨⟨iv, hiv⟩, rfl, rfl⟩
    by_cases hkn : k ≤ n
    · refine ⟨restrict (rndOfFinBool.{u} u) (zfNat.{u} k),
        hT₁.1.2 _ huInT₁ (zfNat k) (zfNat_mem_omega k) (hDomU ▸ fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hkn)),
        by rw [rndOfFinBool_restrict hkn u]; exact dom_eq_of_isFunc (rndOfFinBool_isFunc _),
        fun j hj i hi x hx hjx hix b hb hjb => ?_⟩
      have hiN : i ∈ zfNat.{u} n := by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hi) hkn)
      exact mem_restrict.mpr ⟨hAgU j hj i hiN x hx hjx hix b hb hjb, i, hi, b, rfl⟩
    · obtain ⟨s', hs'T₁, hDomS', hus'⟩ := rnd_pruned_extend hT₁ (k - n) huInT₁ hDomU
      have hEqK : n + (k - n) = k := by omega
      rw [hEqK] at hDomS'
      refine ⟨s', hs'T₁, hDomS', fun j hj i hi x hx hjx hix b hb hjb => ?_⟩
      obtain ⟨jf, rfl, _⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb
      have hEqApp : apply e₂ (zfNat.{u} jf.val) = apply e₁ i :=
        (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjx).trans
          (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm
      have hiN : i ∈ zfNat.{u} n := hn jf i
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi) hEqApp
      exact hus' (hAgU (zfNat jf.val) hj i hiN x hx hjx hix b hb hjb)
  have hCard : (rndLevelSet T₁ n).card * 2 ^ Free.card ≤
      (rndLevelSet S m).card * 2 ^ Free1.card := by
    calc (rndLevelSet T₁ n).card * 2 ^ Free.card
        = (rndLevelSet T₁ n ×ˢ
            (Finset.univ : Finset ({ j : Fin m // j ∈ Free } → Bool))).card := by simp
      _ = ((rndLevelSet T₁ n ×ˢ
            (Finset.univ : Finset ({ j : Fin m // j ∈ Free } → Bool))).image comb).card :=
          (Finset.card_image_of_injective _ hCombInj).symm
      _ ≤ (rndLevelSet S m ×ˢ
            (Finset.univ : Finset ({ i : Fin n // i ∈ Free1 } → Bool))).card :=
          Finset.card_le_card hSub
      _ = (rndLevelSet S m).card * 2 ^ Free1.card := by simp
  refine le_trans (rndMeas_le_density T₁ n) ?_
  unfold rndDensity
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hPowEq : (2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card = (2 : ℝ) ^ n * (2 : ℝ) ^ Free.card := by
    rw [← pow_add, ← pow_add]; congr 1; omega
  have hReal : ((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ Free.card ≤
      ((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ Free1.card := by exact_mod_cast hCard
  have hMul : ((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card ≤
      ((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ n * (2 : ℝ) ^ Free1.card := by
    calc ((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card
        = ((rndLevelSet T₁ n).card : ℝ) * ((2 : ℝ) ^ m * (2 : ℝ) ^ Free1.card) := by ring
      _ = ((rndLevelSet T₁ n).card : ℝ) * ((2 : ℝ) ^ n * (2 : ℝ) ^ Free.card) := by rw [hPowEq]
      _ = (((rndLevelSet T₁ n).card : ℝ) * (2 : ℝ) ^ Free.card) * (2 : ℝ) ^ n := by ring
      _ ≤ (((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ Free1.card) * (2 : ℝ) ^ n := by
          nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]
      _ = ((rndLevelSet S m).card : ℝ) * (2 : ℝ) ^ n * (2 : ℝ) ^ Free1.card := by ring
  exact le_of_mul_le_mul_right hMul (by positivity)

/-- **Pullback measure preservation**: if `ran e₁ ⊆ ran e₂` and `T₁` is a pruned binary tree,
then `rndMeas (rndPullbackTree e₁ e₂ T₁) = rndMeas T₁`. -/
private theorem rndMeas_rndPullbackTree {κ e₁ e₂ T₁ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hRanSub : ran e₁ ⊆ ran e₂) (hT₁ : rndIsPrunedTree T₁) :
    rndMeas (rndPullbackTree e₁ e₂ T₁) = rndMeas T₁ :=
  le_antisymm (rndMeas_rndPullbackTree_le he₁ he₂ hRanSub hT₁.1.1)
    (rndMeas_rndPullbackTree_ge he₁ he₂ hT₁)

/-- Pullback along the same support is the identity on pruned binary trees. -/
private theorem rndPullbackTree_self {κ e T : ZFSet.{u}}
    (he : IsInjection ZFSet.omega.{u} κ e) (hT : rndIsPrunedTree T) :
    rndPullbackTree e e T = T := by
  ext t
  simp only [rndPullbackTree, ZFSet.mem_sep]
  constructor
  · rintro ⟨htBin, hSpec⟩
    obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp htBin
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
    obtain ⟨s, hsT, hDomS, hAg⟩ := hSpec (zfNat m) (zfNat_mem_omega m)
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hT.1.1 hsT)
    have hsFunc : ZFSet.IsFunc (zfNat.{u} m) (zfNat.{u} 2) s := (dom_eq_of_isFunc hsF ▸ hDomS) ▸ hsF
    have hEq : t = s := by
      ext pr
      constructor
      · intro hpr
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hpr)
        have hiW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi
        have hix : ZFSet.pair i (apply e i) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc he.1) ((dom_eq_of_isFunc he.1).symm ▸ hiW)
        exact hAg i (hDomT ▸ hi) i hi (apply e i) (mem_ran.mpr ⟨i, hix⟩) hix hix b hb hpr
      · intro hpr
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hpr)
        obtain ⟨b', hib', _⟩ := htF.2 i hi
        have hb'2 := (ZFSet.pair_mem_prod.mp (htF.1 hib')).2
        have hiW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi
        have hix : ZFSet.pair i (apply e i) ∈ e :=
          pair_apply_mem (isFunction_of_isFunc he.1) ((dom_eq_of_isFunc he.1).symm ▸ hiW)
        have hInS := hAg i (hDomT ▸ hi) i hi (apply e i) (mem_ran.mpr ⟨i, hix⟩) hix hix b' hb'2 hib'
        have hbb : b' = b := by
          obtain ⟨y, _, hyu⟩ := hsFunc.2 i hi
          exact (hyu b' hInS).trans (hyu b hpr).symm
        exact hbb ▸ hib'
    exact hEq ▸ hsT
  · intro htT
    obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp (hT.1.1 htT)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
    refine ⟨hT.1.1 htT, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    by_cases hnm : n ≤ m
    · have hSubDom : zfNat.{u} n ⊆ dom t := by
        rw [hDomT]; intro z hz
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hz)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hnm)
      refine ⟨restrict t (zfNat.{u} n), hT.1.2 t htT (zfNat n) (zfNat_mem_omega n) hSubDom, ?_,
        fun j _ i hi x _ hjx hix b _ hjb => ?_⟩
      · ext x; simp only [mem_dom, mem_restrict]; constructor
        · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
        · intro hx
          obtain ⟨y, hxy, _⟩ := htF.2 x (hDomT ▸ hSubDom hx)
          exact ⟨y, hxy, x, hx, y, rfl⟩
      · have hjW := (ZFSet.pair_mem_prod.mp (he.1.1 hjx)).1
        have hiW := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).1
        have hxκ := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).2
        have hjeqi : j = i := he.2 j hjW i hiW x hxκ hjx hix
        exact mem_restrict.mpr ⟨hjeqi ▸ hjb, i, hi, b, rfl⟩
    · obtain ⟨s, hsT, hDomS, hts⟩ := rnd_pruned_extend hT (n - m) htT hDomT
      have hEqN : m + (n - m) = n := by omega
      rw [hEqN] at hDomS
      refine ⟨s, hsT, hDomS, fun j _ i _ x _ hjx hix b _ hjb => ?_⟩
      have hjW := (ZFSet.pair_mem_prod.mp (he.1.1 hjx)).1
      have hiW := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).1
      have hxκ := (ZFSet.pair_mem_prod.mp (he.1.1 hix)).2
      have hjeqi : j = i := he.2 j hjW i hiW x hxκ hjx hix
      exact hts (hjeqi ▸ hjb)

/-- Monotonicity of `rndPullbackTree` in the tree argument. -/
private theorem rndPullbackTree_mono {e₁ e₂ T₁ T₂ : ZFSet.{u}} (hSub : T₁ ⊆ T₂) :
    rndPullbackTree e₁ e₂ T₁ ⊆ rndPullbackTree e₁ e₂ T₂ := by
  intro t ht
  obtain ⟨htBin, hSpec⟩ := ZFSet.mem_sep.mp ht
  refine ZFSet.mem_sep.mpr ⟨htBin, fun n hn => ?_⟩
  obtain ⟨s, hsT₁, hDom, hAg⟩ := hSpec n hn
  exact ⟨s, hSub hsT₁, hDom, hAg⟩

/-- Transitivity of pullback inclusion across three supports `ran e₁ ⊆ ran e₂ ⊆ ran e₃`. -/
private theorem rndPullbackTree_trans {κ e₁ e₂ e₃ T₁ T₂ : ZFSet.{u}}
    (he₁ : IsInjection ZFSet.omega.{u} κ e₁) (he₂ : IsInjection ZFSet.omega.{u} κ e₂)
    (hRan12 : ran e₁ ⊆ ran e₂) (hSub : T₂ ⊆ rndPullbackTree e₁ e₂ T₁) :
    rndPullbackTree e₂ e₃ T₂ ⊆ rndPullbackTree e₁ e₃ T₁ := by
  intro u hu
  obtain ⟨huBin, huSpec⟩ := ZFSet.mem_sep.mp hu
  refine ZFSet.mem_sep.mpr ⟨huBin, fun nW hnW => ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hCov : ∃ m : ℕ, ∀ i : Fin n,
      ∃ j : Fin m, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j.val) := by
    let idxOf (i : Fin n) : ℕ := open Classical in
      if h : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j)
      then Classical.choose h + 1 else 0
    refine ⟨Finset.univ.sup idxOf, fun i => ?_⟩
    have hMem : apply e₁ (zfNat.{u} i.val) ∈ ran e₂ := hRan12 (mem_ran.mpr
      ⟨zfNat i.val, pair_apply_mem (isFunction_of_isFunc he₁.1)
        ((dom_eq_of_isFunc he₁.1).symm ▸ zfNat_mem_omega i.val)⟩)
    obtain ⟨jW, hjW⟩ := mem_ran.mp hMem
    obtain ⟨jv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₂.1.1 hjW)).1
    have hEq : apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} jv) :=
      (apply_eq_of_mem (isFunction_of_isFunc he₂.1) hjW).symm
    have hex : ∃ j : ℕ, apply e₁ (zfNat.{u} i.val) = apply e₂ (zfNat.{u} j) := ⟨jv, hEq⟩
    have hch : Classical.choose hex = jv := zfNat_injective
      (he₂.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
        ((Classical.choose_spec hex).symm.trans hEq))
    have hle : idxOf i ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ i)
    have hidx : idxOf i = jv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
    exact ⟨⟨jv, by omega⟩, hEq⟩
  obtain ⟨m, hm⟩ := hCov
  obtain ⟨t, htT₂, hDomT, hAgUT⟩ := huSpec (zfNat m) (zfNat_mem_omega m)
  obtain ⟨_, htSpec⟩ := ZFSet.mem_sep.mp (hSub htT₂)
  obtain ⟨s, hsT₁, hDomS, hAgTS⟩ := htSpec (zfNat n) (zfNat_mem_omega n)
  refine ⟨s, hsT₁, hDomS, fun l hl i hi x hx hlx hix b hb hlb => ?_⟩
  obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
  have hiv : iv < n := zfNat_mem_iff.mp hi
  obtain ⟨jf, hjfEq⟩ := hm ⟨iv, hiv⟩
  have hxEq : x = apply e₂ (zfNat.{u} jf.val) :=
    (apply_eq_of_mem (isFunction_of_isFunc he₁.1) hix).symm.trans hjfEq
  have hjx : ZFSet.pair (zfNat.{u} jf.val) x ∈ e₂ := by
    rw [hxEq]
    exact pair_apply_mem (isFunction_of_isFunc he₂.1)
      ((dom_eq_of_isFunc he₂.1).symm ▸ zfNat_mem_omega jf.val)
  have hjb : ZFSet.pair (zfNat.{u} jf.val) b ∈ t :=
    hAgUT l hl (zfNat jf.val) (zfNat_mem_iff.mpr jf.isLt) x (mem_ran.mpr ⟨_, hjx⟩) hlx hjx b hb hlb
  exact hAgTS (zfNat jf.val) (hDomT ▸ zfNat_mem_iff.mpr jf.isLt) (zfNat iv) hi x hx hjx hix b hb hjb

/-- Every countably infinite subset `U ∈ M` of `κ` containing `ω` has a bijective enumeration
`e : ω ↪ κ` in `M` with `ran e = U`. -/
private theorem rnd_exists_enum_of_isCountableIn {κ U : ZFSet.{u}}
    (hκM : κ ∈ M) (hUM : U ∈ M) (hωU : ZFSet.omega.{u} ⊆ U) (hUκ : U ⊆ κ)
    (hUCnt : IsCountableIn M U) :
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e = U := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨g, hgM, hgInj⟩ := hUCnt
  let S := ran g
  have hSM : S ∈ M := ran_mem hgM
  have hSSubW : S ⊆ ZFSet.omega.{u} := fun y hy => by
    obtain ⟨x, hxy⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hgInj.1.1 hxy)).2
  have hUnb : ∀ m : ℕ, ∃ k : ℕ, m < k ∧ zfNat.{u} k ∈ S := by
    intro m; by_contra hNo; push Not at hNo
    have hSubM1 : S ⊆ zfNat.{u} (m + 1) := fun y hy => by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hSSubW hy)
      have hle : k ≤ m := by by_contra hlt; exact hNo k (by omega) hy
      exact zfNat_mem_iff.mpr (by omega)
    let r := restrict g (zfNat.{u} (m + 2))
    have hM2M : zfNat.{u} (m + 2) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (m + 2))
    have hM1M : zfNat.{u} (m + 1) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (m + 1))
    have hrM : r ∈ M := restrict_mem hgM hM2M
    have hrInj : IsInjection (zfNat.{u} (m + 2)) (zfNat.{u} (m + 1)) r := by
      refine ⟨⟨fun pr hpr => ?_, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y hy h1 h2 =>
        hgInj.2 x₁ (hωU (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hx₁))
          x₂ (hωU (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hx₂))
          y (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hy)
          (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
      · obtain ⟨hprG, a, ha, b, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hSubM1 (mem_ran.mpr ⟨a, hprG⟩)⟩
      · have hxU : x ∈ U := hωU (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hx)
        obtain ⟨y, hxy, hyu⟩ := hgInj.1.2 x hxU
        exact ⟨y, mem_restrict.mpr ⟨hxy, x, hx, y, rfl⟩,
          fun y' hy' => hyu y' (mem_restrict.mp hy').1⟩
    have hLe := (rnd_hasInjectionIn_of_fin_card (M := M) hM2M hM1M
      (fun i : Fin (m + 2) => zfNat.{u} i.val)
      (fun i₁ i₂ h => Fin.ext (zfNat_injective h))
      (fun x => ⟨fun hx => by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hx)
        exact ⟨⟨k, zfNat_mem_iff.mp hx⟩, rfl⟩,
        fun ⟨i, hi⟩ => hi ▸ zfNat_mem_iff.mpr i.isLt⟩)
      (fun j : Fin (m + 1) => zfNat.{u} j.val)
      (fun j₁ j₂ h => Fin.ext (zfNat_injective h))
      (fun y => ⟨fun hy => by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hy)
        exact ⟨⟨k, zfNat_mem_iff.mp hy⟩, rfl⟩,
        fun ⟨j, hj⟩ => hj ▸ zfNat_mem_iff.mpr j.isLt⟩)).mp ⟨r, hrM, hrInj⟩
    omega
  obtain ⟨kAny, _, hkAny⟩ := hUnb 0
  let k₀ : ℕ := open Classical in Nat.find (⟨kAny, hkAny⟩ : ∃ k, zfNat.{u} k ∈ S)
  have hk₀S : zfNat.{u} k₀ ∈ S := open Classical in Nat.find_spec (⟨kAny, hkAny⟩ : ∃ k, zfNat k ∈ S)
  have hk₀Min : ∀ k : ℕ, zfNat.{u} k ∈ S → k₀ ≤ k := fun k hk =>
    open Classical in Nat.find_min' (⟨kAny, hkAny⟩ : ∃ k, zfNat k ∈ S) hk
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun _ prev y =>
    prev ∈ y ∧ ∀ z ∈ S, prev ∈ z → z = y ∨ y ∈ z
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ∈ ρ 2 ∧ ∀ z ∈ ρ 3, ρ 1 ∈ z → z = ρ 2 ∨ ρ 2 ∈ z) :=
    (PureDelta0.mem 1 2).and
      (PureDelta0.ball 3 ((PureDelta0.mem 2 0).imp ((PureDelta0.eq 0 3).or (PureDelta0.mem 3 0))))
  have hStepDef : Definable3 M Step :=
    (hStepRaw.toDefinable3 (M := M) [S] (by simp [hSM])).of_iff fun ρ _ => by
      simp only [Step, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  have hStepEx : ∀ n ∈ ZFSet.omega.{u}, ∀ prev ∈ S, ∃ y ∈ S, Step n prev y := by
    intro _ _ prev hprev
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hSSubW hprev)
    have hEx : ∃ k : ℕ, m < k ∧ zfNat.{u} k ∈ S := hUnb m
    let k1 : ℕ := open Classical in Nat.find hEx
    have hk1Spec : m < k1 ∧ zfNat.{u} k1 ∈ S := open Classical in Nat.find_spec hEx
    refine ⟨zfNat k1, hk1Spec.2, zfNat_mem_iff.mpr hk1Spec.1, fun z hz hmz => ?_⟩
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (hSSubW hz)
    have hmr : m < r := zfNat_mem_iff.mp hmz
    have hk1Le : k1 ≤ r := open Classical in Nat.find_min' hEx ⟨hmr, hz⟩
    rcases eq_or_lt_of_le hk1Le with rfl | hlt
    · exact Or.inl rfl
    · exact Or.inr (zfNat_mem_iff.mpr hlt)
  obtain ⟨c, hcFuns, hc0, hcStep⟩ := exists_omega_chain_of_step hSM hk₀S hStepDef hStepEx
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hW hSM).mp hcFuns
  have hcMono : ∀ m n : ℕ, m < n → apply c (zfNat.{u} m) ∈ apply c (zfNat.{u} n) := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with hlt | rfl
      · exact (isOrdinal_omega.mem (hSSubW (apply_mem_codomain hcFunc
          (zfNat_mem_omega (k + 1))))).isTransitive _ (hcStep k).1 (ih hlt)
      · exact (hcStep m).1
  have hcSurj : ∀ k : ℕ, zfNat.{u} k ∈ S → ∃ n : ℕ, apply c (zfNat.{u} n) = zfNat.{u} k := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro hkS
      by_cases hEq0 : k = k₀
      · exact ⟨0, by rw [hEq0]; exact hc0⟩
      · have hgt : k₀ < k := lt_of_le_of_ne (hk₀Min k hkS) (Ne.symm hEq0)
        let prevs : Finset (Fin k) :=
          open Classical in Finset.univ.filter fun j : Fin k => zfNat.{u} j.val ∈ S
        have hNe : prevs.Nonempty := ⟨⟨k₀, hgt⟩, by
          open Classical in exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hk₀S⟩⟩
        let jMax : Fin k := prevs.max' hNe
        have hjMaxS : zfNat.{u} jMax.val ∈ S := by
          have hm := Finset.max'_mem prevs hNe
          open Classical in exact (Finset.mem_filter.mp hm).2
        obtain ⟨n, hnEq⟩ := ih jMax.val jMax.isLt hjMaxS
        refine ⟨n + 1, ?_⟩
        have hSt := hcStep n
        rw [hnEq] at hSt
        have hMem := hSt.2 (zfNat k) hkS (zfNat_mem_iff.mpr jMax.isLt)
        rcases hMem with hEq | hLt
        · exact hEq.symm
        · exfalso
          obtain ⟨r, hrEq⟩ := mem_omega_iff.mp
            (hSSubW (apply_mem_codomain hcFunc (zfNat_mem_omega (n + 1))))
          rw [hrEq] at hSt hLt
          have hrLtK : r < k := zfNat_mem_iff.mp hLt
          have hrIn : (⟨r, hrLtK⟩ : Fin k) ∈ prevs := by
            open Classical in
            exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
              hrEq ▸ apply_mem_codomain hcFunc (zfNat_mem_omega (n + 1))⟩
          have hrLe : r ≤ jMax.val := Finset.le_max' prevs ⟨r, hrLtK⟩ hrIn
          have hjLtR : jMax.val < r := zfNat_mem_iff.mp hSt.1
          omega
  let e := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ u ∈ U, pr = ZFSet.pair n u ∧
    ∃ s ∈ S, ZFSet.pair n s ∈ c ∧ ZFSet.pair u s ∈ g) (ZFSet.prod ZFSet.omega.{u} U)
  have heM : e ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair n u ∧
          ∃ s ∈ ρ 3, ZFSet.pair n s ∈ ρ 4 ∧ ZFSet.pair u s ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 0 8)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, U, S, c, g]
      (by simp [hW, hUM, hSM, hcM, hgM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hUM)
  have heInj : IsInjection ZFSet.omega.{u} κ e := by
    refine ⟨⟨fun pr hpr => ?_, fun n hn => ?_⟩, fun n₁ _ n₂ _ u _ h1 h2 => ?_⟩
    · obtain ⟨hprP, _⟩ := ZFSet.mem_sep.mp hpr
      obtain ⟨n, hn, u, hu, rfl⟩ := ZFSet.mem_prod.mp hprP
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hUκ hu⟩
    · obtain ⟨s, hns, hsu⟩ := hcFunc.2 n hn
      have hsS : s ∈ S := (ZFSet.pair_mem_prod.mp (hcFunc.1 hns)).2
      obtain ⟨u, hus⟩ := mem_ran.mp hsS
      have huU : u ∈ U := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hus)).1
      refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, huU⟩,
        n, hn, u, huU, rfl, s, hsS, hns, hus⟩, fun u' hu' => ?_⟩
      obtain ⟨_, n', _, u'', hu''U, hp, s', _, hn's', hu''s'⟩ := ZFSet.mem_sep.mp hu'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hss : s' = s := hsu s' hn's'
      exact hgInj.2 u' hu''U u huU s (hSSubW hsS) (hss ▸ hu''s') hus
    · obtain ⟨_, n₁', hn₁', u₁, _, hp1, s₁, _, hns1, hus1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, n₂', hn₂', u₂, _, hp2, s₂, _, hns2, hus2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, huEq⟩ := ZFSet.pair_inj.mp hp2
      subst huEq
      have hsEq : s₁ = s₂ := by
        obtain ⟨y, _, hyu⟩ := hgInj.1.2 u (ZFSet.pair_mem_prod.mp (hgInj.1.1 hus1)).1
        exact (hyu s₁ hus1).trans (hyu s₂ hus2).symm
      subst hsEq
      obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁'
      obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂'
      have hApp1 := apply_eq_of_mem (isFunction_of_isFunc hcFunc) hns1
      have hApp2 := apply_eq_of_mem (isFunction_of_isFunc hcFunc) hns2
      have hEqApp : apply c (zfNat.{u} m₁) = apply c (zfNat.{u} m₂) := hApp1.trans hApp2.symm
      rcases lt_trichotomy m₁ m₂ with hlt | rfl | hgt
      · exact (ZFSet.mem_irrefl _ (hEqApp ▸ hcMono m₁ m₂ hlt)).elim
      · rfl
      · exact (ZFSet.mem_irrefl _ (hEqApp.symm ▸ hcMono m₂ m₁ hgt)).elim
  have hRanE : ran e = U := by
    ext u; simp only [mem_ran]; constructor
    · rintro ⟨n, hnu⟩
      exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hnu).1).2
    · intro huU
      obtain ⟨s, hus, _⟩ := hgInj.1.2 u huU
      have hsS : s ∈ S := mem_ran.mpr ⟨u, hus⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hSSubW hsS)
      obtain ⟨n, hnEq⟩ := hcSurj k hsS
      have hns : ZFSet.pair (zfNat.{u} n) (zfNat.{u} k) ∈ c :=
        hnEq ▸ pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega n)
      exact ⟨zfNat n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, huU⟩,
        zfNat n, zfNat_mem_omega n, u, huU, rfl, zfNat k, hsS, hns, hus⟩⟩
  exact ⟨e, (TransitiveModel.mem_funsIn hW hκM).mpr ⟨heM, heInj.1⟩, heInj, hRanE⟩

/-- `PureDelta0` predicate for `dom (ρ s) = ρ n`. -/
private theorem rnd_pureDelta0_domEq (s n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ s) = ρ n) :=
  ((PureDelta0.ball n (PureDelta0.mem_dom 0 (s + 1))).and
    (PureDelta0.ball_dom s (PureDelta0.mem 0 (n + 1)))).of_iff fun ρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun i => ⟨h2 i, h1 i⟩,
      fun hEq => hEq ▸ ⟨fun _ h => h, fun _ h => h⟩⟩

/-- `PureDelta0` characterization of `rndIsPrunedTree T` for `T ⊆ rndBinSeqs`. -/
private theorem rnd_pureDelta0_isPrunedTree :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∅ ∈ ρ 0 ∧
      (∀ s ∈ ρ 0, ∀ m ∈ ρ 1, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ ρ 0, dom r = m ∧ r ⊆ s) ∧
      (∀ s ∈ ρ 0, ∀ n ∈ ρ 1, dom s = n →
        ∃ t ∈ ρ 0, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
          n ∈ dom t ∧ s ⊆ t)) := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∅ ∈ ρ 0) :=
    PureDelta0.bex 0 (PureDelta0.isEmpty 0) |>.of_iff fun ρ =>
      ⟨fun ⟨e, he0, heE⟩ => heE ▸ he0, fun h => ⟨∅, h, rfl⟩⟩
  have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 0, ∀ m ∈ ρ 1, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ ρ 0, dom r = m ∧ r ⊆ s) :=
    PureDelta0.ball 0 (PureDelta0.ball 2
      ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).imp
        (PureDelta0.bex 2 ((rnd_pureDelta0_domEq 0 1).and (PureDelta0.subset 0 2)))))
  have h3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 0, ∀ n ∈ ρ 1, dom s = n →
        ∃ t ∈ ρ 0, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
          n ∈ dom t ∧ s ⊆ t) :=
    PureDelta0.ball 0 (PureDelta0.ball 2
      ((rnd_pureDelta0_domEq 1 0).imp
        (PureDelta0.bex 2
          ((PureDelta0.ball_dom 0 ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).and
            ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
              ((PureDelta0.mem_dom 1 0).and (PureDelta0.subset 2 0)))))))
  exact h1.and (h2.and h3)

/-- Equivalence between `rndIsPrunedTree T` (for `T ⊆ rndBinSeqs`) and the `PureDelta0` version. -/
private theorem rnd_isPrunedTree_iff_delta0 {T : ZFSet.{u}} (hTSub : T ⊆ rndBinSeqs) :
    rndIsPrunedTree T ↔
      (∅ ∈ T ∧
      (∀ s ∈ T, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
      (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
        ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
          n ∈ dom t ∧ s ⊆ t)) := by
  constructor
  · rintro ⟨⟨_, hPref⟩, hEmpty, hExt⟩
    refine ⟨hEmpty, fun s hs m hm hSub => ⟨restrict s m, hPref s hs m hm hSub, ?_, ?_⟩,
      fun s hs n hn hDom => ?_⟩
    · ext x; simp only [mem_dom, mem_restrict]; constructor
      · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
      · intro hx
        obtain ⟨y, hxy⟩ := mem_dom.mp (hSub x hx)
        exact ⟨y, hxy, x, hx, y, rfl⟩
    · intro pr hpr; exact (mem_restrict.mp hpr).1
    · obtain ⟨b, hb2, hInsT⟩ := hExt s hs
      rw [hDom] at hInsT
      refine ⟨insert (ZFSet.pair n b) s, hInsT, ?_, ?_, ?_,
        fun x hx => ZFSet.mem_insert_of_mem _ hx⟩
      · intro i hi
        obtain ⟨y, hiy⟩ := mem_dom.mp hi
        rcases ZFSet.mem_insert_iff.mp hiy with hp | hOld
        · exact Or.inr (ZFSet.pair_inj.mp hp).1
        · exact Or.inl (hDom ▸ mem_dom.mpr ⟨y, hOld⟩)
      · intro i hi
        obtain ⟨y, hiy⟩ := mem_dom.mp (hDom.symm ▸ hi)
        exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hiy⟩
      · exact mem_dom.mpr ⟨b, ZFSet.mem_insert _ _⟩
  · rintro ⟨hEmpty, hPref, hExt⟩
    refine ⟨⟨hTSub, fun s hs m hm hSub => ?_⟩, hEmpty, fun s hs => ?_⟩
    · obtain ⟨r, hrT, hDomR, hrSub⟩ := hPref s hs m hm hSub
      obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hTSub hs)
      obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp (hTSub hrT)
      have hEq : restrict s m = r := by
        ext pr; simp only [mem_restrict]; constructor
        · rintro ⟨hprS, x, hx, y, rfl⟩
          obtain ⟨y', hxy'⟩ := mem_dom.mp (hDomR.symm ▸ hx)
          have hxy'S := hrSub hxy'
          have hyEq : y = y' := by
            obtain ⟨z, _, hzu⟩ := hsF.2 x (dom_eq_of_isFunc hsF ▸ mem_dom.mpr ⟨y, hprS⟩)
            exact (hzu y hprS).trans (hzu y' hxy'S).symm
          exact hyEq ▸ hxy'
        · intro hprR
          obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hprR)
          exact ⟨hrSub hprR, x, hDomR ▸ dom_eq_of_isFunc hrF ▸ hx, y, rfl⟩
      exact hEq ▸ hrT
    · obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp (hTSub hs)
      have hDom : dom s = n := dom_eq_of_isFunc hsF
      obtain ⟨t, htT, hDomSub, hSubDom, hnDom, hsSub⟩ := hExt s hs n hn hDom
      obtain ⟨_, _, htF⟩ := mem_finSeqs.mp (hTSub htT)
      obtain ⟨b, hnb⟩ := mem_dom.mp hnDom
      have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (htF.1 hnb)).2
      have hEq : insert (ZFSet.pair n b) s = t := by
        ext pr; rw [ZFSet.mem_insert_iff]; constructor
        · rintro (rfl | hprS)
          · exact hnb
          · exact hsSub hprS
        · intro hprT
          obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hprT)
          have hxDom : x ∈ dom t := dom_eq_of_isFunc htF ▸ hx
          rcases hDomSub x hxDom with hxn | rfl
          · right
            obtain ⟨y', hxy'⟩ := mem_dom.mp (hDom.symm ▸ hxn)
            have hxy'T := hsSub hxy'
            have hyEq : y = y' := by
              obtain ⟨z, _, hzu⟩ := htF.2 x hx
              exact (hzu y hprT).trans (hzu y' hxy'T).symm
            exact hyEq ▸ hxy'
          · left
            have hyEq : y = b := by
              obtain ⟨z, _, hzu⟩ := htF.2 x hx
              exact (hzu y hprT).trans (hzu b hnb).symm
            rw [hyEq]
      exact ⟨b, hb2, hDom.symm ▸ hEq ▸ htT⟩

/-- `PureDelta0` predicate for the level-`k` lower-measure bound on a tree `ρ 1` (`k` at `ρ 0`,
`T` at `ρ 1`, `ω` at `ρ 2`, `rndBinSeqs` at `ρ 3`, `W` at `ρ 4`, `FSet` at `ρ 5`). -/
private theorem rnd_pureDelta0_hasK :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 2, ∃ f ∈ ρ 5,
        (∀ pr ∈ f, ∃ s ∈ ρ 3, ∃ y ∈ ρ 4, pr = ZFSet.pair s y ∧ dom s = n ∧
          ∃ a ∈ ρ 2, ∃ t ∈ ρ 1, y = ZFSet.pair a t ∧ (a ∈ ρ 0 ∨ a = ρ 0) ∧ dom t = n) ∧
        (∀ s ∈ ρ 3, dom s = n → ∃ y ∈ ρ 4, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ ρ 3, ∀ y₁ ∈ ρ 4, ∀ y₂ ∈ ρ 4,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ ρ 3, ∀ s₂ ∈ ρ 3, ∀ y ∈ ρ 4,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) := by
  -- Inside `∀ n ∈ ρ 2, ∃ f ∈ ρ 5`:
  -- indices: 0 = f, 1 = n, 2 = k, 3 = T, 4 = ω, 5 = rndBinSeqs, 6 = W, 7 = FSet
  have hC1 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ pr ∈ σ 0, ∃ s ∈ σ 5, ∃ y ∈ σ 6, pr = ZFSet.pair s y ∧ dom s = σ 1 ∧
        ∃ a ∈ σ 4, ∃ t ∈ σ 3, y = ZFSet.pair a t ∧ (a ∈ σ 2 ∨ a = σ 2) ∧ dom t = σ 1) :=
    PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
      ((PureDelta0.isPair 1 0 2).and ((rnd_pureDelta0_domEq 1 4).and
        (PureDelta0.bex 7 (PureDelta0.bex 7
          ((PureDelta0.isPair 1 0 2).and
            (((PureDelta0.mem 1 7).or (PureDelta0.eq 1 7)).and (rnd_pureDelta0_domEq 0 6)))))))))
  have hC2 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ s ∈ σ 5, dom s = σ 1 → ∃ y ∈ σ 6, ZFSet.pair s y ∈ σ 0) :=
    PureDelta0.ball 5 ((rnd_pureDelta0_domEq 0 2).imp
      (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 2)))
  have hC3 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ s ∈ σ 5, ∀ y₁ ∈ σ 6, ∀ y₂ ∈ σ 6,
        ZFSet.pair s y₁ ∈ σ 0 → ZFSet.pair s y₂ ∈ σ 0 → y₁ = y₂) :=
    PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0)))))
  have hC4 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ s₁ ∈ σ 5, ∀ s₂ ∈ σ 5, ∀ y ∈ σ 6,
        ZFSet.pair s₁ y ∈ σ 0 → ZFSet.pair s₂ y ∈ σ 0 → s₁ = s₂) :=
    PureDelta0.ball 5 (PureDelta0.ball 6 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))
  exact PureDelta0.ball 2 (PureDelta0.bex 6 (hC1.and (hC2.and (hC3.and hC4))))

/-- `PureDelta0` characterization of positive tree measure (`0 < rndMeas T`) via finite-level
injections bounded inside `FSet = 𝒫^M(rndBinSeqs × (ω × rndBinSeqs))`. -/
private theorem rnd_pureDelta0_posMeas :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ k ∈ ρ 1, ∀ n ∈ ρ 1, ∃ f ∈ ρ 4,
        (∀ pr ∈ f, ∃ s ∈ ρ 2, ∃ y ∈ ρ 3, pr = ZFSet.pair s y ∧ dom s = n ∧
          ∃ a ∈ ρ 1, ∃ t ∈ ρ 0, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
        (∀ s ∈ ρ 2, dom s = n → ∃ y ∈ ρ 3, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ ρ 2, ∀ y₁ ∈ ρ 3, ∀ y₂ ∈ ρ 3,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ ρ 2, ∀ s₂ ∈ ρ 2, ∀ y ∈ ρ 3,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
  PureDelta0.bex 1 rnd_pureDelta0_hasK

/-- Equivalence between `0 < rndMeas T` and the bounded `PureDelta0` positive-measure predicate. -/
private theorem rnd_posMeas_iff_delta0 {T : ZFSet.{u}} (hTM : T ∈ M) (hTSub : T ⊆ rndBinSeqs) :
    0 < rndMeas T ↔
      ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
        ∃ f ∈ TransitiveModel.powersetIn M
          (ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega.{u} rndBinSeqs)),
        (∀ pr ∈ f, ∃ s ∈ rndBinSeqs, ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs,
          pr = ZFSet.pair s y ∧ dom s = n ∧
          ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
        (∀ s ∈ rndBinSeqs, dom s = n →
          ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ rndBinSeqs, ∀ y₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs,
          ∀ y₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs,
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ rndBinSeqs, ∀ s₂ ∈ rndBinSeqs,
          ∀ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs,
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hProdM : ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega.{u} rndBinSeqs) ∈ M :=
    TransitiveModel.prod_mem hB (TransitiveModel.prod_mem hW hB)
  rw [rndMeas_pos_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨zfNat k, zfNat_mem_omega k, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨f, hfM, hfInj⟩ := (rnd_level_inj_iff (M := M) hTM k n).mpr (hk n)
    have hfSub : f ⊆ ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega.{u} rndBinSeqs) := by
      intro pr hpr
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1,
        ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) ha,
          (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).2).1⟩⟩
    refine ⟨f, (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hfM, hfSub⟩, ?_, ?_, ?_, ?_⟩
    · intro pr hpr
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      have haW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) ha
      refine ⟨s, (ZFSet.mem_sep.mp hs).1, ZFSet.pair a t,
        ZFSet.pair_mem_prod.mpr ⟨haW, hTSub (ZFSet.mem_inter.mp ht).1⟩, rfl,
        (ZFSet.mem_sep.mp hs).2, a, haW, t, (ZFSet.mem_inter.mp ht).1, rfl,
        (ZFSet.mem_insert_iff.mp ha).symm, (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).2).2⟩
    · intro s hs hDom
      obtain ⟨y, hsy, _⟩ := hfInj.1.2 s (ZFSet.mem_sep.mpr ⟨hs, hDom⟩)
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hfSub hsy)).2, hsy⟩
    · intro s _ y₁ _ y₂ _ h1 h2
      have hsL := (ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)).1
      obtain ⟨y, _, hyu⟩ := hfInj.1.2 s hsL
      exact (hyu y₁ h1).trans (hyu y₂ h2).symm
    · intro s₁ _ s₂ _ y _ h1 h2
      have h1P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)
      have h2P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)
      exact hfInj.2 s₁ h1P.1 s₂ h2P.1 y h1P.2 h1 h2
  · rintro ⟨kW, hkW, hAll⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    refine ⟨k, fun n => (rnd_level_inj_iff (M := M) hTM k n).mp ?_⟩
    obtain ⟨f, hfPow, hC1, hC2, hC3, hC4⟩ := hAll (zfNat n) (zfNat_mem_omega n)
    obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn hProdM).mp hfPow
    refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun s hs => ?_⟩, fun s₁ _ s₂ _ y _ h1 h2 => ?_⟩
    · obtain ⟨s, hsB, y, _, rfl, hDomS, a, _, t, htT, rfl, hak, hDomT⟩ := hC1 pr hpr
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hak.symm,
          ZFSet.mem_inter.mpr ⟨htT, ZFSet.mem_sep.mpr ⟨hTSub htT, hDomT⟩⟩⟩⟩
    · obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨y, hyW, hsy⟩ := hC2 s hsB hDomS
      refine ⟨y, hsy, fun y' hy' => ?_⟩
      obtain ⟨_, _, y'', hy''W, hp, _⟩ := hC1 _ hy'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hC3 s hsB y' hy''W y hyW hy' hsy
    · obtain ⟨s₁', hs₁'B, y', hy'W, hp1, _⟩ := hC1 _ h1
      obtain ⟨s₂', hs₂'B, _, _, hp2, _⟩ := hC1 _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
      exact hC4 s₁ hs₁'B s₂ hs₂'B y hy'W h1 h2

/-- Condition set of `randomPoset M κ`: pairs `(e, T)` with `e : ω ↪ κ`, `ω ⊆ ran e`,
`T` a pruned binary tree of strictly positive Lebesgue measure (expressed via finite-level
injections in `M`). -/
def rndPosetP (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ZFSet.sep (fun p => ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
    (∀ i₁ ∈ ZFSet.omega.{u}, ∀ i₂ ∈ ZFSet.omega.{u}, ∀ x ∈ κ,
      ZFSet.pair i₁ x ∈ e → ZFSet.pair i₂ x ∈ e → i₁ = i₂) ∧
    (∀ x ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) ∧
    rndIsPrunedTree T ∧
    ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      HasInjectionIn M (rndLevel n) (ZFSet.prod (insert k k) (T ∩ rndLevel n)))
    (ZFSet.prod ESet TSet)

/-- Membership of `rndPosetP M κ` in `M`. -/
theorem rndPosetP_mem {κ : ZFSet.{u}} (hκM : κ ∈ M) : rndPosetP M κ ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} WSet)
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hWSetM)
  have hInj : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ i₁ ∈ σ 2, ∀ i₂ ∈ σ 2, ∀ x ∈ σ 3,
        ZFSet.pair i₁ x ∈ σ 1 → ZFSet.pair i₂ x ∈ σ 1 → i₁ = i₂) :=
    PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 5
      ((PureDelta0.pair_mem 2 0 4).imp ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.eq 2 1)))))
  have hCovW : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ x ∈ σ 2, ∃ i ∈ σ 2, ZFSet.pair i x ∈ σ 1) :=
    PureDelta0.ball 2 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 3))
  let shInj : ℕ → ℕ := fun i => match i with | 0 => 0 | 1 => 1 | 2 => 5 | _ => 6
  let shPr : ℕ → ℕ := fun i => match i with | 0 => 0 | _ => 5
  let shPm : ℕ → ℕ := fun i =>
    match i with | 0 => 0 | 1 => 5 | 2 => 7 | 3 => 8 | _ => 9
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
        (∀ i₁ ∈ ρ 3, ∀ i₂ ∈ ρ 3, ∀ x ∈ ρ 4,
          ZFSet.pair i₁ x ∈ e → ZFSet.pair i₂ x ∈ e → i₁ = i₂) ∧
        (∀ x ∈ ρ 3, ∃ i ∈ ρ 3, ZFSet.pair i x ∈ e) ∧
        (∅ ∈ T ∧
          (∀ s ∈ T, ∀ m ∈ ρ 3, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
          (∀ s ∈ T, ∀ n ∈ ρ 3, dom s = n →
            ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
              n ∈ dom t ∧ s ⊆ t)) ∧
        (∃ k ∈ ρ 3, ∀ n ∈ ρ 3, ∃ f ∈ ρ 7,
          (∀ pr ∈ f, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, pr = ZFSet.pair s y ∧ dom s = n ∧
            ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
          (∀ s ∈ ρ 5, dom s = n → ∃ y ∈ ρ 6, ZFSet.pair s y ∈ f) ∧
          (∀ s ∈ ρ 5, ∀ y₁ ∈ ρ 6, ∀ y₂ ∈ ρ 6,
            ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
          (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ ρ 6,
            ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂))) :=
    PureDelta0.bex 1 (PureDelta0.bex 3
      ((PureDelta0.isPair 1 0 2).and
        ((hInj.reindex shInj).and
          ((hCovW.reindex shInj).and
            ((rnd_pureDelta0_isPrunedTree.reindex shPr).and
              (rnd_pureDelta0_posMeas.reindex shPm))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ESet, TSet, ZFSet.omega.{u}, κ, rndBinSeqs, WSet, FSet]
    (by simp [hESetM, hTSetM, hW, hκM, hB, hWSetM, hFSetM])
  unfold rndPosetP
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hESetM hTSetM)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun e => and_congr_right fun _ => exists_congr fun T =>
    and_congr_right fun hTT => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => ?_
  obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
  refine and_congr (rnd_isPrunedTree_iff_delta0 hTSub).symm ?_
  rw [← rnd_posMeas_iff_delta0 hTM hTSub, rndMeas_pos_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨zfNat k, zfNat_mem_omega k, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    exact (rnd_level_inj_iff (M := M) hTM k n).mpr (hk n)
  · rintro ⟨kW, hkW, hkAll⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    exact ⟨k, fun n =>
      (rnd_level_inj_iff (M := M) hTM k n).mp (hkAll (zfNat n) (zfNat_mem_omega n))⟩

private theorem mem_rndPosetP {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ rndPosetP M κ ↔
      ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
        ∃ T ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
          p = ZFSet.pair e T ∧ IsInjection ZFSet.omega.{u} κ e ∧
          ZFSet.omega.{u} ⊆ ran e ∧ rndIsPrunedTree T ∧ 0 < rndMeas T := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  simp only [rndPosetP, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, e, heE, T, hTT, rfl, hInj, hCov, hPr, kW, hkW, hkAll⟩
    obtain ⟨_, heFunc⟩ := (TransitiveModel.mem_funsIn hW hκM).mp heE
    obtain ⟨hTM, _⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    refine ⟨e, heE, T, hTT, rfl,
      ⟨heFunc, fun i₁ hi₁ i₂ hi₂ x hx h1 h2 => hInj i₁ hi₁ i₂ hi₂ x hx h1 h2⟩,
      fun x hx => ?_, hPr, (rndMeas_pos_iff T).mpr ⟨k, fun n =>
        (rnd_level_inj_iff (M := M) hTM k n).mp (hkAll (zfNat n) (zfNat_mem_omega n))⟩⟩
    obtain ⟨i, _, hix⟩ := hCov x hx; exact mem_ran.mpr ⟨i, hix⟩
  · rintro ⟨e, heE, T, hTT, rfl, heInj, hCov, hPr, hPos⟩
    obtain ⟨hTM, _⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
    obtain ⟨k, hk⟩ := (rndMeas_pos_iff T).mp hPos
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨heE, hTT⟩, e, heE, T, hTT, rfl,
      fun i₁ hi₁ i₂ hi₂ x hx h1 h2 => heInj.2 i₁ hi₁ i₂ hi₂ x hx h1 h2, fun x hx => ?_, hPr,
      zfNat k, zfNat_mem_omega k, fun nW hnW => ?_⟩
    · obtain ⟨i, hix⟩ := mem_ran.mp (hCov hx)
      exact ⟨i, (ZFSet.pair_mem_prod.mp (heInj.1.1 hix)).1, hix⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      exact (rnd_level_inj_iff (M := M) hTM k n).mpr (hk n)

/-- Preorder relation of `randomPoset M κ`. -/
def rndPosetLe (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  let P := rndPosetP M κ
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ZFSet.sep (fun pr => ∃ p₂ ∈ P, ∃ p₁ ∈ P, pr = ZFSet.pair p₂ p₁ ∧
    ∃ e₂ ∈ ESet, ∃ T₂ ∈ TSet, p₂ = ZFSet.pair e₂ T₂ ∧
    ∃ e₁ ∈ ESet, ∃ T₁ ∈ TSet, p₁ = ZFSet.pair e₁ T₁ ∧
    (∀ i ∈ ZFSet.omega.{u}, ∀ x ∈ κ, ZFSet.pair i x ∈ e₁ →
      ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair j x ∈ e₂) ∧
    (∀ t ∈ T₂, ∀ n ∈ ZFSet.omega.{u}, ∃ s ∈ T₁, dom s = n ∧
      ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s)) (ZFSet.prod P P)

/-- Membership of `rndPosetLe M κ` in `M`. -/
theorem rndPosetLe_mem {κ : ZFSet.{u}} (hκM : κ ∈ M) : rndPosetLe M κ ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let P := rndPosetP M κ
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPM : P ∈ M := rndPosetP_mem hκM
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hRanInc : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ i ∈ σ 10, ∀ x ∈ σ 11, ZFSet.pair i x ∈ σ 1 → ∃ j ∈ σ 10, ZFSet.pair j x ∈ σ 3) :=
    PureDelta0.ball 10 (PureDelta0.ball 12
      ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.bex 12 (PureDelta0.pair_mem 0 1 6))))
  have hPull : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ t ∈ σ 2, ∀ n ∈ σ 10, ∃ s ∈ σ 0, dom s = n ∧
        ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran (σ 1),
          ZFSet.pair j x ∈ σ 3 → ZFSet.pair i x ∈ σ 1 →
          ∀ b ∈ σ 12, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s) :=
    PureDelta0.ball 2 (PureDelta0.ball 11 (PureDelta0.bex 2
      ((rnd_pureDelta0_domEq 0 1).and
        (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 6
          ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.ball 18
              ((PureDelta0.pair_mem 3 0 6).imp (PureDelta0.pair_mem 2 0 4)))))))))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p₂ ∈ ρ 1, ∃ p₁ ∈ ρ 1, ρ 0 = ZFSet.pair p₂ p₁ ∧
        ∃ e₂ ∈ ρ 2, ∃ T₂ ∈ ρ 3, p₂ = ZFSet.pair e₂ T₂ ∧
        ∃ e₁ ∈ ρ 2, ∃ T₁ ∈ ρ 3, p₁ = ZFSet.pair e₁ T₁ ∧
        (∀ i ∈ ρ 4, ∀ x ∈ ρ 5, ZFSet.pair i x ∈ e₁ → ∃ j ∈ ρ 4, ZFSet.pair j x ∈ e₂) ∧
        (∀ t ∈ T₂, ∀ n ∈ ρ 4, ∃ s ∈ T₁, dom s = n ∧
          ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e₁,
            ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
            ∀ b ∈ ρ 6, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s)) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 6 (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 4).and
          (hRanInc.and hPull)))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [P, ESet, TSet, ZFSet.omega.{u}, κ, zfNat.{u} 2]
    (by simp [hPM, hESetM, hTSetM, hW, hκM, h2M])
  unfold rndPosetLe
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    rfl) (TransitiveModel.prod_mem hPM hPM)

private theorem mem_rndPosetLe {κ e₂ T₂ e₁ T₁ : ZFSet.{u}} (hκM : κ ∈ M) :
    ZFSet.pair (ZFSet.pair e₂ T₂) (ZFSet.pair e₁ T₁) ∈ rndPosetLe M κ ↔
      ZFSet.pair e₂ T₂ ∈ rndPosetP M κ ∧ ZFSet.pair e₁ T₁ ∈ rndPosetP M κ ∧
      ran e₁ ⊆ ran e₂ ∧ T₂ ⊆ rndPullbackTree e₁ e₂ T₁ := by
  simp only [rndPosetLe, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp₂, hp₁⟩, p₂', _, p₁', _, hpr, e₂', _, T₂', _, hp2, e₁', _, T₁', _, hp1, hRan, hSub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨e₁'', _, T₁'', _, h1Eq, he₁Inj, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1Eq
    obtain ⟨e₂'', _, T₂'', hT₂T, h2Eq, _, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2Eq
    have hT₂Bin : T₂ ⊆ rndBinSeqs := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hT₂T).2
    refine ⟨hp₂, hp₁, fun x hx => ?_, fun t ht => ZFSet.mem_sep.mpr ⟨hT₂Bin ht, hSub t ht⟩⟩
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    obtain ⟨j, _, hjx⟩ := hRan i (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hix)).1
      x (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hix)).2 hix
    exact mem_ran.mpr ⟨j, hjx⟩
  · rintro ⟨hp₂, hp₁, hRan, hSub⟩
    obtain ⟨e₂', he₂E, T₂', hT₂T, h2Eq, _, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2Eq
    obtain ⟨e₁', he₁E, T₁', hT₁T, h1Eq, _, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1Eq
    obtain ⟨e₂'', _, _, _, h2Eq', he₂Inj, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₂
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2Eq'
    refine ⟨⟨hp₂, hp₁⟩, _, hp₂, _, hp₁, rfl, e₂, he₂E, T₂, hT₂T, rfl, e₁, he₁E, T₁, hT₁T, rfl,
      fun i _ x _ hix => ?_, fun t ht n hn => (ZFSet.mem_sep.mp (hSub ht)).2 n hn⟩
    obtain ⟨j, hjx⟩ := mem_ran.mp (hRan (mem_ran.mpr ⟨i, hix⟩))
    exact ⟨j, (ZFSet.pair_mem_prod.mp (he₂Inj.1.1 hjx)).1, hjx⟩

private theorem rndBinSeqs_isPrunedTree : rndIsPrunedTree (rndBinSeqs.{u}) := by
  refine ⟨⟨fun _ h => h, fun s hs m hm hSub => ?_⟩,
    mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
    fun s hs => ?_⟩
  · obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
    refine mem_finSeqs.mpr ⟨m, hm, ⟨fun pr hpr => ?_, fun x hx => ?_⟩⟩
    · obtain ⟨hprS, x, hx, y, rfl⟩ := mem_restrict.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hsF.1 hprS)).2⟩
    · obtain ⟨y, hxy, hyu⟩ := hsF.2 x (dom_eq_of_isFunc hsF ▸ hSub hx)
      exact ⟨y, mem_restrict.mpr ⟨hxy, x, hx, y, rfl⟩, fun y' hy' => hyu y' (mem_restrict.mp hy').1⟩
  · obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp hs
    have hDom : dom s = n := dom_eq_of_isFunc hsF
    have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
      change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
    rw [hDom]
    refine ⟨∅, h02, mem_finSeqs.mpr ⟨insert n n, ZFSet.omega_succ hn,
      ⟨fun pr hpr => ?_, fun x hx => ?_⟩⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hpr with rfl | hOld
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h02⟩
      · obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hOld)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hb⟩
    · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxn
      · refine ⟨∅, ZFSet.mem_insert _ _, fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hOld
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 hOld)).1).elim
      · obtain ⟨y, hxy, hyu⟩ := hsF.2 x hxn
        refine ⟨y, ZFSet.mem_insert_of_mem _ hxy, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | hOld
        · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hxn)).elim
        · exact hyu y' hOld

private theorem rndMeas_rndBinSeqs : rndMeas (rndBinSeqs.{u}) = 1 := by
  have hAll : ∀ n : ℕ, rndDensity (rndBinSeqs.{u}) n = 1 := fun n => by
    unfold rndDensity rndLevelSet
    open Classical in
    have hEq : (Finset.univ.filter fun v : Fin n → Bool => rndOfFinBool.{u} v ∈ rndBinSeqs) =
        Finset.univ := by
      ext v; simp only [Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
      exact mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc v⟩
    rw [hEq, Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
    push_cast; exact div_self (by positivity)
  exact le_antisymm (hAll 0 ▸ rndMeas_le_density rndBinSeqs 0)
    (le_rndMeas_iff.mpr fun n => by rw [hAll n])

private theorem rnd_idFunc_isInjection {κ : ZFSet.{u}} (hωκ : ZFSet.omega.{u} ⊆ κ) :
    IsInjection ZFSet.omega.{u} κ (idFunc ZFSet.omega.{u}) := by
  have hBij := isBijection_idFunc ZFSet.omega.{u}
  refine ⟨⟨fun pr hpr => ?_, hBij.1.1.2⟩,
    fun x₁ hx₁ x₂ hx₂ y _ h1 h2 =>
      hBij.1.2 x₁ hx₁ x₂ hx₂ y ((pair_mem_idFunc.mp h1).2 ▸ hx₁) h1 h2⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hBij.1.1.1 hpr)
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hωκ hy⟩

/-- **Random-real forcing `Random(κ)`** in `M`: conditions are pairs `(e, T)` where
`e : ω ↪ κ` is a countable support enumeration with `ω ⊆ ran e` and `T ⊆ 2^{<ω}` is a pruned
binary tree of strictly positive Lebesgue measure (`0 < rndMeas T`), ordered by reverse
cylinder inclusion (`ran e₁ ⊆ ran e₂` and `T₂ ⊆ rndPullbackTree e₁ e₂ T₁`). -/
def randomPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) : ForcingPoset M where
  P := rndPosetP M κ
  le := rndPosetLe M κ
  one := ZFSet.pair (idFunc ZFSet.omega.{u}) rndBinSeqs.{u}
  P_mem := rndPosetP_mem hκM
  le_mem := rndPosetLe_mem hκM
  one_mem := TransitiveModel.pair_mem (idFunc_mem TransitiveModel.omega_mem) rndBinSeqs_mem
  one_mem_P := by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hIdInj := rnd_idFunc_isInjection hωκ
    refine (mem_rndPosetP (M := M) hκM).mpr ⟨idFunc ZFSet.omega.{u},
      (TransitiveModel.mem_funsIn hW hκM).mpr ⟨idFunc_mem hW, hIdInj.1⟩,
      rndBinSeqs,
      (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨rndBinSeqs_mem, fun _ h => h⟩,
      rfl, hIdInj, fun x hx => mem_ran.mpr ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩⟩,
      rndBinSeqs_isPrunedTree, by rw [rndMeas_rndBinSeqs]; norm_num⟩
  le_subset := by unfold rndPosetLe; exact ZFSet.sep_subset
  le_refl := fun p hp => by
    obtain ⟨e, _, T, _, rfl, heInj, _, hPr, _⟩ := (mem_rndPosetP (M := M) hκM).mp hp
    exact (mem_rndPosetLe (M := M) hκM).mpr
      ⟨hp, hp, fun _ h => h, (rndPullbackTree_self heInj hPr).symm ▸ fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    have hLeSub : rndPosetLe M κ ⊆ ZFSet.prod (rndPosetP M κ) (rndPosetP M κ) := by
      unfold rndPosetLe; exact ZFSet.sep_subset
    have hpP := (ZFSet.pair_mem_prod.mp (hLeSub hpq)).1
    have hqP := (ZFSet.pair_mem_prod.mp (hLeSub hpq)).2
    have hrP := (ZFSet.pair_mem_prod.mp (hLeSub hqr)).2
    obtain ⟨ep, _, Tp, _, rfl, _, _, _, _⟩ := (mem_rndPosetP (M := M) hκM).mp hpP
    obtain ⟨eq_, _, Tq, _, rfl, heqInj, _, _, _⟩ := (mem_rndPosetP (M := M) hκM).mp hqP
    obtain ⟨er, _, Tr, _, rfl, herInj, _, _, _⟩ := (mem_rndPosetP (M := M) hκM).mp hrP
    obtain ⟨_, _, hRanQP, hSubPQ⟩ := (mem_rndPosetLe (M := M) hκM).mp hpq
    obtain ⟨_, _, hRanRQ, hSubQR⟩ := (mem_rndPosetLe (M := M) hκM).mp hqr
    exact (mem_rndPosetLe (M := M) hκM).mpr ⟨hpP, hrP, fun x hx => hRanQP (hRanRQ hx),
      fun t ht => rndPullbackTree_trans herInj heqInj hRanRQ hSubQR (hSubPQ ht)⟩
  le_one := fun p hp => by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hIdInj := rnd_idFunc_isInjection hωκ
    have hOneP : ZFSet.pair (idFunc ZFSet.omega.{u}) rndBinSeqs.{u} ∈ rndPosetP M κ :=
      (mem_rndPosetP (M := M) hκM).mpr ⟨idFunc ZFSet.omega.{u},
        (TransitiveModel.mem_funsIn hW hκM).mpr ⟨idFunc_mem hW, hIdInj.1⟩,
        rndBinSeqs,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨rndBinSeqs_mem, fun _ h => h⟩,
        rfl, hIdInj, fun x hx => mem_ran.mpr ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩⟩,
        rndBinSeqs_isPrunedTree, by rw [rndMeas_rndBinSeqs]; norm_num⟩
    obtain ⟨e, _, T, _, rfl, heInj, hCovW, hPr, _⟩ := (mem_rndPosetP (M := M) hκM).mp hp
    refine (mem_rndPosetLe (M := M) hκM).mpr ⟨hp, hOneP, fun x hx => ?_, fun t ht => ?_⟩
    · obtain ⟨i, hix⟩ := mem_ran.mp hx
      obtain ⟨hiW, rfl⟩ := pair_mem_idFunc.mp hix
      exact hCovW hiW
    · refine ZFSet.mem_sep.mpr ⟨hPr.1.1 ht, fun nW hnW => ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp (hPr.1.1 ht)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
      obtain ⟨w, rfl⟩ := exists_rndOfFinBool htF
      let u : Fin n → Bool := fun i => open Classical in
        if h : ∃ j : Fin m, apply e (zfNat.{u} j.val) = zfNat.{u} i.val
        then w (Classical.choose h) else false
      refine ⟨rndOfFinBool.{u} u,
        mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc u⟩,
        dom_eq_of_isFunc (rndOfFinBool_isFunc u),
        fun j _ i hi x _ hjx hix b _ hjb => ?_⟩
      obtain ⟨_, rfl⟩ := pair_mem_idFunc.mp hix
      obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      have hiv : iv < n := zfNat_mem_iff.mp hi
      have hApp : apply e (zfNat.{u} jf.val) = zfNat.{u} iv :=
        apply_eq_of_mem (isFunction_of_isFunc heInj.1) hjx
      have hex : ∃ j' : Fin m, apply e (zfNat.{u} j'.val) = zfNat.{u} iv := ⟨jf, hApp⟩
      have hch : Classical.choose hex = jf := Fin.ext (zfNat_injective
        (heInj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
          ((Classical.choose_spec hex).trans hApp.symm)))
      have huVal : u ⟨iv, hiv⟩ = w jf := by open Classical in simp only [u, hex, ↓reduceDIte, hch]
      rw [← huVal]
      exact (pair_mem_rndOfFinBool_iff u _ _).mpr ⟨⟨iv, hiv⟩, rfl, rfl⟩

/-- Membership characterization for `(randomPoset M κ hκM hωκ).P`. -/
private theorem mem_randomPoset_P {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {p : ZFSet.{u}} :
    p ∈ (randomPoset M κ hκM hωκ).P ↔
      ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
        ∃ T ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
          p = ZFSet.pair e T ∧ IsInjection ZFSet.omega.{u} κ e ∧
          ZFSet.omega.{u} ⊆ ran e ∧ rndIsPrunedTree T ∧ 0 < rndMeas T :=
  mem_rndPosetP (M := M) hκM

/-- Order characterization for `(randomPoset M κ hκM hωκ).Le`. -/
private theorem randomPoset_le_iff {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {e₂ T₂ e₁ T₁ : ZFSet.{u}} :
    (randomPoset M κ hκM hωκ).Le (ZFSet.pair e₂ T₂) (ZFSet.pair e₁ T₁) ↔
      ZFSet.pair e₂ T₂ ∈ (randomPoset M κ hκM hωκ).P ∧
      ZFSet.pair e₁ T₁ ∈ (randomPoset M κ hκM hωκ).P ∧
      ran e₁ ⊆ ran e₂ ∧ T₂ ⊆ rndPullbackTree e₁ e₂ T₁ :=
  mem_rndPosetLe (M := M) hκM

/-- Compatibility characterization in `randomPoset`: two conditions pulled back to any common
support `e` are compatible iff their pullback intersection has strictly positive measure. -/
private theorem randomPoset_compat_iff {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {e₁ T₁ e₂ T₂ e : ZFSet.{u}}
    (hp₁ : ZFSet.pair e₁ T₁ ∈ (randomPoset M κ hκM hωκ).P)
    (hp₂ : ZFSet.pair e₂ T₂ ∈ (randomPoset M κ hκM hωκ).P)
    (heFuns : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e)
    (hRan1 : ran e₁ ⊆ ran e) (hRan2 : ran e₂ ⊆ ran e) :
    (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e₁ T₁) (ZFSet.pair e₂ T₂) ↔
      0 < rndMeas (rndPullbackTree e₁ e T₁ ∩ rndPullbackTree e₂ e T₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨heM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp heFuns
  obtain ⟨_, he₁F, _, hT₁P, h1Eq, he₁Inj, hCov₁, hPr₁, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1Eq
  obtain ⟨_, he₂F, _, hT₂P, h2Eq, he₂Inj, _, hPr₂, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2Eq
  have he₁M : e₁ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₁F).1
  have he₂M : e₂ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₂F).1
  have hT₁M : T₁ ∈ M := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hT₁P).1
  have hT₂M : T₂ ∈ M := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hT₂P).1
  let S₁ := rndPullbackTree e₁ e T₁
  let S₂ := rndPullbackTree e₂ e T₂
  have hS₁Pr : rndIsPrunedTree S₁ := rndPullbackTree_isPrunedTree he₁Inj heInj hPr₁
  have hS₂Pr : rndIsPrunedTree S₂ := rndPullbackTree_isPrunedTree he₂Inj heInj hPr₂
  have hS₁M : S₁ ∈ M := rndPullbackTree_mem he₁M heM hT₁M
  have hS₂M : S₂ ∈ M := rndPullbackTree_mem he₂M heM hT₂M
  have hInterTree : rndIsTree (S₁ ∩ S₂) :=
    ⟨fun s hs => hS₁Pr.1.1 (ZFSet.mem_inter.mp hs).1,
     fun s hs m hm hSub => ZFSet.mem_inter.mpr
       ⟨hS₁Pr.1.2 s (ZFSet.mem_inter.mp hs).1 m hm hSub,
        hS₂Pr.1.2 s (ZFSet.mem_inter.mp hs).2 m hm hSub⟩⟩
  constructor
  · rintro ⟨r, hrP, hr1, hr2⟩
    obtain ⟨er, herF, Tr, hTrP, rfl, herInj, hCovr, hPrr, hPosr⟩ :=
      (mem_randomPoset_P hκM hωκ).mp hrP
    obtain ⟨_, _, hRan1r, hSub1r⟩ := (randomPoset_le_iff hκM hωκ).mp hr1
    obtain ⟨_, _, hRan2r, hSub2r⟩ := (randomPoset_le_iff hκM hωκ).mp hr2
    have herM : er ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp herF).1
    have hRanECnt : IsCountableIn M (ran e) := by
      refine isCountableIn_of_hasSurjectionIn (ran_mem heM) hW ⟨e, heM,
        ⟨fun pr hpr => by
          obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (heInj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hpr⟩⟩,
         heInj.1.2⟩, fun y hy => ?_⟩ isCountableIn_omega
      obtain ⟨i, hiy⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (heInj.1.1 hiy)).1, hiy⟩
    have hRanRCnt : IsCountableIn M (ran er) := by
      refine isCountableIn_of_hasSurjectionIn (ran_mem herM) hW ⟨er, herM,
        ⟨fun pr hpr => by
          obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (herInj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hpr⟩⟩,
         herInj.1.2⟩, fun y hy => ?_⟩ isCountableIn_omega
      obtain ⟨i, hiy⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (herInj.1.1 hiy)).1, hiy⟩
    let U := ran e ∪ ran er
    have hUM : U ∈ M := TransitiveModel.union_mem (ran_mem heM) (ran_mem herM)
    have hUκ : U ⊆ κ := fun x hx => by
      rcases ZFSet.mem_union.mp hx with h | h
      · obtain ⟨i, hix⟩ := mem_ran.mp h; exact (ZFSet.pair_mem_prod.mp (heInj.1.1 hix)).2
      · obtain ⟨i, hix⟩ := mem_ran.mp h; exact (ZFSet.pair_mem_prod.mp (herInj.1.1 hix)).2
    obtain ⟨e₄, _, he₄Inj, hRan4⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
      (fun x hx => ZFSet.mem_union.mpr (Or.inr (hCovr hx))) hUκ
      (isCountableIn_union (ran_mem heM) (ran_mem herM) hRanECnt hRanRCnt)
    have hRanE4 : ran e ⊆ ran e₄ := hRan4 ▸ fun _ h => ZFSet.mem_union.mpr (Or.inl h)
    have hRanR4 : ran er ⊆ ran e₄ := hRan4 ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)
    let Sr := rndPullbackTree er e₄ Tr
    have hSrPr : rndIsPrunedTree Sr := rndPullbackTree_isPrunedTree herInj he₄Inj hPrr
    have hSrSub1 : Sr ⊆ rndPullbackTree e₁ e₄ T₁ :=
      rndPullbackTree_trans he₁Inj herInj hRan1r hSub1r
    have hSrSub2 : Sr ⊆ rndPullbackTree e₂ e₄ T₂ :=
      rndPullbackTree_trans he₂Inj herInj hRan2r hSub2r
    have hSrSubInter : Sr ⊆ rndPullbackTree e e₄ (S₁ ∩ S₂) := by
      intro t ht
      obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp (hSrPr.1.1 ht)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
      have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
      refine ZFSet.mem_sep.mpr ⟨hSrPr.1.1 ht, fun nW hnW => ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      have hCov : ∃ k : ℕ, m ≤ k ∧ ∀ i : Fin n,
          ∃ j : Fin k, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} j.val) := by
        let idxOf (i : Fin n) : ℕ := open Classical in
          if h : ∃ j : ℕ, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} j)
          then Classical.choose h + 1 else 0
        refine ⟨max m (Finset.univ.sup idxOf), le_max_left _ _, fun i => ?_⟩
        have hMem : apply e (zfNat.{u} i.val) ∈ ran e₄ := hRanE4 (mem_ran.mpr
          ⟨zfNat i.val, pair_apply_mem (isFunction_of_isFunc heInj.1)
            ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega i.val)⟩)
        obtain ⟨jW, hjW⟩ := mem_ran.mp hMem
        obtain ⟨jv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₄Inj.1.1 hjW)).1
        have hEq := (apply_eq_of_mem (isFunction_of_isFunc he₄Inj.1) hjW).symm
        have hex : ∃ j : ℕ, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} j) := ⟨jv, hEq⟩
        have hch : Classical.choose hex = jv := zfNat_injective
          (he₄Inj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
            ((Classical.choose_spec hex).symm.trans hEq))
        have hle : idxOf i ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ i)
        have hidx : idxOf i = jv + 1 := by
          open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
        exact ⟨⟨jv, by omega⟩, hEq⟩
      obtain ⟨k, hmk, hkCov⟩ := hCov
      obtain ⟨t', ht'Sr, hDomT', htt'⟩ := rnd_pruned_extend hSrPr (k - m) ht hDomT
      have hEqK : m + (k - m) = k := by omega
      rw [hEqK] at hDomT'
      obtain ⟨_, _, ht'F⟩ := mem_finSeqs.mp (hSrPr.1.1 ht'Sr)
      have ht'Func : ZFSet.IsFunc (zfNat.{u} k) (zfNat.{u} 2) t' :=
        (dom_eq_of_isFunc ht'F ▸ hDomT') ▸ ht'F
      obtain ⟨w, hwEq⟩ := exists_rndOfFinBool ht'Func
      subst hwEq
      let φ : Fin n → Fin k := fun i => Classical.choose (hkCov i)
      have hφSpec : ∀ i : Fin n, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} (φ i).val) :=
        fun i => Classical.choose_spec (hkCov i)
      let u : Fin n → Bool := fun i => w (φ i)
      have huInPull : ∀ (ea Ta : ZFSet.{u}),
          rndOfFinBool.{u} w ∈ rndPullbackTree ea e₄ Ta →
          rndOfFinBool.{u} u ∈ rndPullbackTree ea e Ta := by
        intro ea Ta hwIn
        obtain ⟨_, hwSpec⟩ := ZFSet.mem_sep.mp hwIn
        refine ZFSet.mem_sep.mpr
          ⟨mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc u⟩,
          fun lW hlW => ?_⟩
        obtain ⟨s, hsTa, hDomS, hAg⟩ := hwSpec lW hlW
        refine ⟨s, hsTa, hDomS, fun j _ i hi x hx hjx hix b hb hjb => ?_⟩
        obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff u _ _).mp hjb
        have hxEq : x = apply e₄ (zfNat.{u} (φ jf).val) :=
          (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hjx).symm.trans (hφSpec jf)
        have hφx : ZFSet.pair (zfNat.{u} (φ jf).val) x ∈ e₄ := by
          rw [hxEq]
          exact pair_apply_mem (isFunction_of_isFunc he₄Inj.1)
            ((dom_eq_of_isFunc he₄Inj.1).symm ▸ zfNat_mem_omega (φ jf).val)
        have hφb : ZFSet.pair (zfNat.{u} (φ jf).val) (if u jf then zfNat.{u} 1 else ∅) ∈
            rndOfFinBool.{u} w := (pair_mem_rndOfFinBool_iff w _ _).mpr ⟨φ jf, rfl, rfl⟩
        exact hAg (zfNat (φ jf).val)
          (dom_eq_of_isFunc (rndOfFinBool_isFunc w) ▸ zfNat_mem_iff.mpr (φ jf).isLt)
          i hi x hx hφx hix _ hb hφb
      refine ⟨rndOfFinBool.{u} u,
        ZFSet.mem_inter.mpr ⟨huInPull e₁ T₁ (hSrSub1 ht'Sr), huInPull e₂ T₂ (hSrSub2 ht'Sr)⟩,
        dom_eq_of_isFunc (rndOfFinBool_isFunc u), fun j _ i hi x _ hjx hix b _ hjb => ?_⟩
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      have hiv : iv < n := zfNat_mem_iff.mp hi
      have hjb' : ZFSet.pair j b ∈ rndOfFinBool.{u} w := htt' hjb
      obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb'
      have hEqApp : apply e₄ (zfNat.{u} jf.val) = apply e₄ (zfNat.{u} (φ ⟨iv, hiv⟩).val) :=
        (apply_eq_of_mem (isFunction_of_isFunc he₄Inj.1) hjx).trans
          ((apply_eq_of_mem (isFunction_of_isFunc heInj.1) hix).symm.trans (hφSpec ⟨iv, hiv⟩))
      have hjEq : jf = φ ⟨iv, hiv⟩ := Fin.ext (zfNat_injective
        (he₄Inj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _) hEqApp))
      rw [hjEq]
      exact (pair_mem_rndOfFinBool_iff u _ _).mpr ⟨⟨iv, hiv⟩, rfl, rfl⟩
    have hM1 : rndMeas Tr = rndMeas Sr := (rndMeas_rndPullbackTree herInj he₄Inj hRanR4 hPrr).symm
    have hM2 : rndMeas Sr ≤ rndMeas (rndPullbackTree e e₄ (S₁ ∩ S₂)) := rndMeas_mono hSrSubInter
    have hM3 : rndMeas (rndPullbackTree e e₄ (S₁ ∩ S₂)) ≤ rndMeas (S₁ ∩ S₂) :=
      rndMeas_rndPullbackTree_le heInj he₄Inj hRanE4 hInterTree.1
    linarith
  · intro hPos
    let Q := rndPrune (S₁ ∩ S₂)
    have hQM : Q ∈ M := rndPrune_mem (TransitiveModel.inter_mem hS₁M hS₂M)
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hInterTree hPos
    have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune hInterTree]; exact hPos
    have hQP : ZFSet.pair e Q ∈ (randomPoset M κ hκM hωκ).P :=
      (mem_randomPoset_P hκM hωκ).mpr ⟨e, heFuns, Q,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨hQM, hQPr.1.1⟩,
        rfl, heInj, fun x hx => hRan1 (hCov₁ hx), hQPr, hQPos⟩
    have hQSub : Q ⊆ S₁ ∩ S₂ := ZFSet.sep_subset
    exact ⟨ZFSet.pair e Q, hQP,
      (randomPoset_le_iff hκM hωκ).mpr
        ⟨hQP, hp₁, hRan1, fun t ht => (ZFSet.mem_inter.mp (hQSub ht)).1⟩,
      (randomPoset_le_iff hκM hωκ).mpr
        ⟨hQP, hp₂, hRan2, fun t ht => (ZFSet.mem_inter.mp (hQSub ht)).2⟩⟩

/-- Finite Bonferroni/inclusion-exclusion cardinality inequality for a finite family of finsets. -/
private theorem rnd_finset_bonferroni {α ι : Type*} [DecidableEq α] [DecidableEq ι]
    (I : Finset ι) (B : ι → Finset α) :
    ∑ i ∈ I, (B i).card ≤ (I.biUnion B).card +
      ∑ i ∈ I, ∑ j ∈ I.erase i, (B i ∩ B j).card := by
  induction I using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.biUnion_insert, Finset.sum_insert ha, Finset.erase_insert ha]
    have hUnion : (B a).card + (s.biUnion B).card =
        (B a ∪ s.biUnion B).card + (B a ∩ s.biUnion B).card :=
      (Finset.card_union_add_card_inter (B a) (s.biUnion B)).symm
    have hInter : (B a ∩ s.biUnion B).card ≤ ∑ j ∈ s, (B a ∩ B j).card := by
      have hEq : B a ∩ s.biUnion B = s.biUnion fun j => B a ∩ B j := Finset.inter_biUnion _ _ _
      rw [hEq]; exact Finset.card_biUnion_le
    have hTail : ∑ i ∈ s, ∑ j ∈ s.erase i, (B i ∩ B j).card ≤
        ∑ i ∈ s, ∑ j ∈ (insert a s).erase i, (B i ∩ B j).card := by
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum_of_subset ?_
      intro j hj
      exact Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hj).1,
        Finset.mem_insert_of_mem (Finset.mem_erase.mp hj).2⟩
    omega

/-- No `k + 2` pairwise incompatible conditions in `randomPoset` can all have
measure `≥ 1/(k+1)`. -/
private theorem rnd_no_k_plus_2_antichain {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (k : ℕ) (p : Fin (k + 2) → ZFSet.{u})
    (hpP : ∀ i, p i ∈ (randomPoset M κ hκM hωκ).P)
    (hpMeas : ∀ i, ∃ e T, p i = ZFSet.pair e T ∧ (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T)
    (hpIncompat : ∀ i j, i ≠ j → ¬ (randomPoset M κ hκM hωκ).Compat (p i) (p j)) : False := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let eOf (i : Fin (k + 2)) : ZFSet.{u} := Classical.choose (hpMeas i)
  let TOf (i : Fin (k + 2)) : ZFSet.{u} := Classical.choose (Classical.choose_spec (hpMeas i))
  have hpEq : ∀ i, p i = ZFSet.pair (eOf i) (TOf i) :=
    fun i => (Classical.choose_spec (Classical.choose_spec (hpMeas i))).1
  have hTMeas : ∀ i, (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas (TOf i) :=
    fun i => (Classical.choose_spec (Classical.choose_spec (hpMeas i))).2
  have hProps : ∀ i, eOf i ∈ M ∧ IsInjection ZFSet.omega.{u} κ (eOf i) ∧
      ZFSet.omega.{u} ⊆ ran (eOf i) ∧ rndIsPrunedTree (TOf i) := fun i => by
    obtain ⟨e', heF, T', _, hEq, heInj, hCov, hPr, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hpP i)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hpEq i).symm.trans hEq)
    exact ⟨((TransitiveModel.mem_funsIn hW hκM).mp heF).1, heInj, hCov, hPr⟩
  -- Merge the finitely many countable supports `ran (eOf i)` into a single `e : ω ↪ κ`.
  have hMerge : ∀ (s : Finset (Fin (k + 2))), s.Nonempty →
      ∃ U ∈ M, ZFSet.omega.{u} ⊆ U ∧ U ⊆ κ ∧ IsCountableIn M U ∧
        ∀ i ∈ s, ran (eOf i) ⊆ U := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro h; exact (Finset.not_nonempty_empty h).elim
    | insert a s ha ih =>
      intro _
      have hRanAM : ran (eOf a) ∈ M := ran_mem (hProps a).1
      have hRanACnt : IsCountableIn M (ran (eOf a)) := by
        refine isCountableIn_of_hasSurjectionIn hRanAM hW ⟨eOf a, (hProps a).1,
          ⟨fun pr hpr => by
            obtain ⟨idx, hidx, y, _, rfl⟩ := ZFSet.mem_prod.mp ((hProps a).2.1.1.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hidx, mem_ran.mpr ⟨idx, hpr⟩⟩,
           (hProps a).2.1.1.2⟩, fun y hy => ?_⟩ isCountableIn_omega
        obtain ⟨idx, hiy⟩ := mem_ran.mp hy
        exact ⟨idx, (ZFSet.pair_mem_prod.mp ((hProps a).2.1.1.1 hiy)).1, hiy⟩
      have hRanAκ : ran (eOf a) ⊆ κ := fun x hx => by
        obtain ⟨idx, hix⟩ := mem_ran.mp hx
        exact (ZFSet.pair_mem_prod.mp ((hProps a).2.1.1.1 hix)).2
      by_cases hs : s.Nonempty
      · obtain ⟨U', hU'M, hωU', hU'κ, hU'Cnt, hCov'⟩ := ih hs
        refine ⟨ran (eOf a) ∪ U', TransitiveModel.union_mem hRanAM hU'M,
          fun x hx => ZFSet.mem_union.mpr (Or.inr (hωU' hx)),
          fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => hRanAκ h) (fun h => hU'κ h),
          isCountableIn_union hRanAM hU'M hRanACnt hU'Cnt, fun i hi => ?_⟩
        rcases Finset.mem_insert.mp hi with rfl | his
        · exact fun _ h => ZFSet.mem_union.mpr (Or.inl h)
        · exact fun _ h => ZFSet.mem_union.mpr (Or.inr (hCov' i his h))
      · rw [Finset.not_nonempty_iff_eq_empty] at hs
        subst hs
        refine ⟨ran (eOf a), hRanAM, (hProps a).2.2.1, hRanAκ, hRanACnt, fun i hi => ?_⟩
        rw [Finset.mem_singleton.mp hi]
  obtain ⟨U, hUM, hωU, hUκ, hUCnt, hUCov⟩ :=
    hMerge Finset.univ ⟨⟨0, by omega⟩, Finset.mem_univ _⟩
  obtain ⟨e, heFuns, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM hωU hUκ hUCnt
  let S : Fin (k + 2) → ZFSet.{u} := fun i => rndPullbackTree (eOf i) e (TOf i)
  have hSRan : ∀ i, ran (eOf i) ⊆ ran e := fun i => hRanE ▸ hUCov i (Finset.mem_univ i)
  have hSMeas : ∀ i, (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas (S i) := fun i => by
    rw [rndMeas_rndPullbackTree (hProps i).2.1 heInj (hSRan i) (hProps i).2.2.2]
    exact hTMeas i
  have hSTree : ∀ i, rndIsTree (S i) :=
    fun i => (rndPullbackTree_isPrunedTree (hProps i).2.1 heInj (hProps i).2.2.2).1
  have hInterZero : ∀ i j, i ≠ j → rndMeas (S i ∩ S j) = 0 := fun i j hij => by
    have hNotPos : ¬ 0 < rndMeas (S i ∩ S j) := fun hPos =>
      hpIncompat i j hij ((hpEq i).symm ▸ (hpEq j).symm ▸
        (randomPoset_compat_iff hκM hωκ (hpEq i ▸ hpP i) (hpEq j ▸ hpP j)
          heFuns heInj (hSRan i) (hSRan j)).mpr hPos)
    exact le_antisymm (not_lt.mp hNotPos) (le_rndMeas_iff.mpr fun n => rndDensity_nonneg _ n)
  let ε : ℝ := 1 / (((k : ℝ) + 2) ^ 2 * ((k : ℝ) + 1))
  have hεPos : 0 < ε := by positivity
  have hSmall : ∀ p : Fin (k + 2) × Fin (k + 2), p.1 ≠ p.2 →
      ∃ N : ℕ, rndDensity (S p.1 ∩ S p.2) N < ε := fun p hp =>
    exists_rndDensity_lt (by rw [hInterZero p.1 p.2 hp]; exact hεPos)
  let nOf (p : Fin (k + 2) × Fin (k + 2)) : ℕ :=
    if h : p.1 ≠ p.2 then Classical.choose (hSmall p h) else 0
  let N : ℕ := Finset.univ.sup nOf
  have hPairLt : ∀ i j : Fin (k + 2), i ≠ j → rndDensity (S i ∩ S j) N < ε := fun i j hij => by
    have hTreeInter : rndIsTree (S i ∩ S j) :=
      ⟨fun s hs => (hSTree i).1 (ZFSet.mem_inter.mp hs).1,
       fun s hs m hm hSub => ZFSet.mem_inter.mpr
         ⟨(hSTree i).2 s (ZFSet.mem_inter.mp hs).1 m hm hSub,
          (hSTree j).2 s (ZFSet.mem_inter.mp hs).2 m hm hSub⟩⟩
    have hLe : nOf (i, j) ≤ N := Finset.le_sup (Finset.mem_univ (i, j))
    have hEq : nOf (i, j) = Classical.choose (hSmall (i, j) hij) := by
      dsimp only [nOf]
      split_ifs
      rfl
    exact lt_of_le_of_lt (rndDensity_antitone hTreeInter (hEq ▸ hLe))
      (Classical.choose_spec (hSmall (i, j) hij))
  let B : Fin (k + 2) → Finset (Fin N → Bool) := fun i => rndLevelSet (S i) N
  have hBonf := rnd_finset_bonferroni Finset.univ B
  have hBiInter : ∀ i j, B i ∩ B j = rndLevelSet (S i ∩ S j) N := fun i j => by
    ext v; simp only [B, Finset.mem_inter, mem_rndLevelSet, ZFSet.mem_inter]
  have hUnionLe : (Finset.univ.biUnion B).card ≤ 2 ^ N := by
    calc (Finset.univ.biUnion B).card
        ≤ (Finset.univ : Finset (Fin N → Bool)).card := Finset.card_le_card (Finset.subset_univ _)
      _ = 2 ^ N := by simp
  have hRealBonf : ∑ i : Fin (k + 2), rndDensity (S i) N ≤
      1 + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, rndDensity (S i ∩ S j) N := by
    have h2Pos : (0 : ℝ) < (2 : ℝ) ^ N := by positivity
    have hNat : ∑ i : Fin (k + 2), (B i).card ≤
        2 ^ N + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
          (rndLevelSet (S i ∩ S j) N).card := by
      calc ∑ i : Fin (k + 2), (B i).card
          ≤ (Finset.univ.biUnion B).card +
              ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, (B i ∩ B j).card := hBonf
        _ = (Finset.univ.biUnion B).card +
              ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
                (rndLevelSet (S i ∩ S j) N).card := by simp only [hBiInter]
        _ ≤ 2 ^ N + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
              (rndLevelSet (S i ∩ S j) N).card := by omega
    have hCast : (∑ i : Fin (k + 2), ((B i).card : ℝ)) ≤
        (2 : ℝ) ^ N + ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i,
          (((rndLevelSet (S i ∩ S j) N).card : ℝ)) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hNat
      push_cast at hC
      exact hC
    have hDiv := div_le_div_of_nonneg_right hCast h2Pos.le
    rw [Finset.sum_div, add_div, Finset.sum_div] at hDiv
    have h1 : (2 : ℝ) ^ N / (2 : ℝ) ^ N = 1 := div_self (ne_of_gt h2Pos)
    rw [h1] at hDiv
    simpa only [rndDensity, B, Finset.sum_div] using hDiv
  have hLHS : ((k : ℝ) + 2) / ((k : ℝ) + 1) ≤ ∑ i : Fin (k + 2), rndDensity (S i) N := by
    calc ((k : ℝ) + 2) / ((k : ℝ) + 1)
        = ∑ _i : Fin (k + 2), (1 : ℝ) / ((k : ℝ) + 1) := by
          rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul]; push_cast; ring
      _ ≤ ∑ i : Fin (k + 2), rndDensity (S i) N :=
          Finset.sum_le_sum fun i _ => le_trans (hSMeas i) (rndMeas_le_density (S i) N)
  have hRHS : ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, rndDensity (S i ∩ S j) N <
      1 / ((k : ℝ) + 2) := by
    have hStrict : ∑ i : Fin (k + 2), ∑ j ∈ Finset.univ.erase i, rndDensity (S i ∩ S j) N <
        ∑ i : Fin (k + 2), ∑ _j ∈ Finset.univ.erase i, ε := by
      refine Finset.sum_lt_sum_of_nonempty ⟨⟨0, by omega⟩, Finset.mem_univ _⟩ fun i _ => ?_
      have hEraseNe : (Finset.univ.erase i).Nonempty := by
        by_cases hi : i.val = 0
        · exact ⟨⟨1, by omega⟩, Finset.mem_erase.mpr
            ⟨fun h => by have hv := congrArg Fin.val h; exact absurd (hv.trans hi) (by simp),
              Finset.mem_univ _⟩⟩
        · exact ⟨⟨0, by omega⟩, Finset.mem_erase.mpr
            ⟨fun h => hi (congrArg Fin.val h).symm, Finset.mem_univ _⟩⟩
      exact Finset.sum_lt_sum_of_nonempty hEraseNe fun j hj =>
        hPairLt i j (Ne.symm (Finset.mem_erase.mp hj).1)
    have hEval : (∑ i : Fin (k + 2), ∑ _j ∈ Finset.univ.erase i, ε) = 1 / ((k : ℝ) + 2) := by
      simp only [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_fin,
        nsmul_eq_mul, ε]
      have hk1 : ((k : ℝ) + 1) ≠ 0 := by positivity
      have hk2 : ((k : ℝ) + 2) ≠ 0 := by positivity
      push_cast; field_simp
    exact hEval ▸ hStrict
  have hGap : (1 : ℝ) + 1 / ((k : ℝ) + 2) < ((k : ℝ) + 2) / ((k : ℝ) + 1) := by
    have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
    have hk2 : (0 : ℝ) < (k : ℝ) + 2 := by positivity
    have hDiff : ((k : ℝ) + 2) / ((k : ℝ) + 1) - (1 + 1 / ((k : ℝ) + 2)) =
        1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by field_simp; ring
    have hPos : (0 : ℝ) < 1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by positivity
    linarith
  linarith

/-- Level-`k` lower-measure predicate for a condition `p = (e, T)` in `randomPoset M κ`. -/
private def rndHasK (M : Set ZFSet.{u}) [TransitiveModel M] (κ p k : ZFSet.{u}) : Prop :=
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} WSet)
  ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
    ∀ n ∈ ZFSet.omega.{u}, ∃ f ∈ FSet,
      (∀ pr ∈ f, ∃ s ∈ rndBinSeqs, ∃ y ∈ WSet, pr = ZFSet.pair s y ∧ dom s = n ∧
        ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
      (∀ s ∈ rndBinSeqs, dom s = n → ∃ y ∈ WSet, ZFSet.pair s y ∈ f) ∧
      (∀ s ∈ rndBinSeqs, ∀ y₁ ∈ WSet, ∀ y₂ ∈ WSet,
        ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
      (∀ s₁ ∈ rndBinSeqs, ∀ s₂ ∈ rndBinSeqs, ∀ y ∈ WSet,
        ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)

/-- Decompose a set `A ∈ M` of conditions into the countable family of level-`k` slices
`{ p ∈ A | rndHasK M κ p k }` inside `M`. -/
private theorem rnd_ccc_slice_family {κ A : ZFSet.{u}} (hκM : κ ∈ M) (hAM : A ∈ M) :
    let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
      (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
      (TransitiveModel.powersetIn M A)
    Fam ∈ M ∧ IsCountableIn M Fam ∧
      ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun p => rndHasK M κ p k) A ∈ Fam := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} WSet)
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hWSetM)
  have hSliceM : ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun p => rndHasK M κ p k) A ∈ M := by
    intro k hkW
    have hkM := TransitiveModel.trans hW hkW
    let sh : ℕ → ℕ := fun i => match i with | 0 => 9 | 1 => 0 | 2 => 5 | 3 => 6 | 4 => 7 | _ => 8
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∀ n ∈ ρ 3, ∃ f ∈ ρ 6,
            (∀ pr ∈ f, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = n ∧
              ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ ρ 7 ∨ a = ρ 7) ∧ dom t = n) ∧
            (∀ s ∈ ρ 4, dom s = n → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ f) ∧
            (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
              ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_hasK.reindex sh)))
    have hD1 := hRaw.toDefinable1 (M := M) [ESet, TSet, ZFSet.omega.{u}, rndBinSeqs, WSet, FSet, k]
      (by simp [hESetM, hTSetM, hW, hB, hWSetM, hFSetM, hkM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [rndHasK, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) hAM
  let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
    (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
    (TransitiveModel.powersetIn M A)
  have hPowAM : TransitiveModel.powersetIn M A ∈ M := TransitiveModel.powersetIn_mem hAM
  have hFamM : Fam ∈ M := by
    let sh : ℕ → ℕ := fun i => match i with | 0 => 3 | 1 => 0 | 2 => 7 | 3 => 8 | 4 => 9 | _ => 10
    have hHasKAt : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        ∃ e ∈ τ 3, ∃ T ∈ τ 4, τ 0 = ZFSet.pair e T ∧
          ∀ n ∈ τ 5, ∃ f ∈ τ 8,
            (∀ pr ∈ f, ∃ s ∈ τ 6, ∃ y ∈ τ 7, pr = ZFSet.pair s y ∧ dom s = n ∧
              ∃ a ∈ τ 5, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ τ 1 ∨ a = τ 1) ∧ dom t = n) ∧
            (∀ s ∈ τ 6, dom s = n → ∃ y ∈ τ 7, ZFSet.pair s y ∈ f) ∧
            (∀ s ∈ τ 6, ∀ y₁ ∈ τ 7, ∀ y₂ ∈ τ 7,
              ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
            (∀ s₁ ∈ τ 6, ∀ s₂ ∈ τ 6, ∀ y ∈ τ 7,
              ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
      PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_hasK.reindex sh)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 3,
          (∀ p ∈ ρ 0, ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, p = ZFSet.pair e T ∧
            ∀ n ∈ ρ 3, ∃ f ∈ ρ 6,
              (∀ pr ∈ f, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = n ∧
                ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
              (∀ s ∈ ρ 4, dom s = n → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ f) ∧
              (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
                ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
              (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
                ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) ∧
          (∀ p ∈ ρ 7, (∃ e ∈ ρ 1, ∃ T ∈ ρ 2, p = ZFSet.pair e T ∧
            ∀ n ∈ ρ 3, ∃ f ∈ ρ 6,
              (∀ pr ∈ f, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = n ∧
                ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
              (∀ s ∈ ρ 4, dom s = n → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ f) ∧
              (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
                ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
              (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
                ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) → p ∈ ρ 0)) :=
      PureDelta0.bex 3 ((PureDelta0.ball 1 hHasKAt).and
        (PureDelta0.ball 8 (hHasKAt.imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ESet, TSet, ZFSet.omega.{u}, rndBinSeqs, WSet, FSet, A]
      (by simp [hESetM, hTSetM, hW, hB, hWSetM, hFSetM, hAM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [rndHasK, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) hPowAM
  have hSkMem : ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun p => rndHasK M κ p k) A ∈ Fam := fun k hk =>
    ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn hAM).mpr ⟨hSliceM k hk, ZFSet.sep_subset⟩,
        k, hk, fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hpA hpK => ZFSet.mem_sep.mpr ⟨hpA, hpK⟩⟩
  have hFamCnt : IsCountableIn M Fam := by
    let sur := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ S ∈ Fam, pr = ZFSet.pair k S ∧
      (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
      (ZFSet.prod ZFSet.omega.{u} Fam)
    have hSurM : sur ∈ M := by
      let sh : ℕ → ℕ := fun i =>
        match i with | 0 => 4 | 1 => 0 | 2 => 6 | 3 => 10 | 4 => 11 | _ => 12
      have hHasKAt : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
          ∃ e ∈ τ 6, ∃ T ∈ τ 7, τ 0 = ZFSet.pair e T ∧
            ∀ n ∈ τ 4, ∃ f ∈ τ 10,
              (∀ pr ∈ f, ∃ s ∈ τ 8, ∃ y ∈ τ 9, pr = ZFSet.pair s y ∧ dom s = n ∧
                ∃ a ∈ τ 4, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ τ 2 ∨ a = τ 2) ∧ dom t = n) ∧
              (∀ s ∈ τ 8, dom s = n → ∃ y ∈ τ 9, ZFSet.pair s y ∈ f) ∧
              (∀ s ∈ τ 8, ∀ y₁ ∈ τ 9, ∀ y₂ ∈ τ 9,
                ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
              (∀ s₁ ∈ τ 8, ∀ s₂ ∈ τ 8, ∀ y ∈ τ 9,
                ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :=
        PureDelta0.bex 6 (PureDelta0.bex 8
          ((PureDelta0.isPair 1 0 2).and (rnd_pureDelta0_hasK.reindex sh)))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair k S ∧
            (∀ p ∈ S, ∃ e ∈ ρ 3, ∃ T ∈ ρ 4, p = ZFSet.pair e T ∧
              ∀ n ∈ ρ 1, ∃ f ∈ ρ 7,
                (∀ pr ∈ f, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, pr = ZFSet.pair s y ∧ dom s = n ∧
                  ∃ a ∈ ρ 1, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
                (∀ s ∈ ρ 5, dom s = n → ∃ y ∈ ρ 6, ZFSet.pair s y ∈ f) ∧
                (∀ s ∈ ρ 5, ∀ y₁ ∈ ρ 6, ∀ y₂ ∈ ρ 6,
                  ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
                (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ ρ 6,
                  ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) ∧
            (∀ p ∈ ρ 8, (∃ e ∈ ρ 3, ∃ T ∈ ρ 4, p = ZFSet.pair e T ∧
              ∀ n ∈ ρ 1, ∃ f ∈ ρ 7,
                (∀ pr ∈ f, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, pr = ZFSet.pair s y ∧ dom s = n ∧
                  ∃ a ∈ ρ 1, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
                (∀ s ∈ ρ 5, dom s = n → ∃ y ∈ ρ 6, ZFSet.pair s y ∈ f) ∧
                (∀ s ∈ ρ 5, ∀ y₁ ∈ ρ 6, ∀ y₂ ∈ ρ 6,
                  ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
                (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ ρ 6,
                  ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) → p ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 hHasKAt).and
            (PureDelta0.ball 10 (hHasKAt.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.omega.{u}, Fam, ESet, TSet, rndBinSeqs, WSet, FSet, A]
        (by simp [hW, hFamM, hESetM, hTSetM, hB, hWSetM, hFSetM, hAM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [rndHasK, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]; rfl) (TransitiveModel.prod_mem hW hFamM)
    refine isCountableIn_of_hasSurjectionIn hFamM hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun k hk => ?_⟩, fun S hSF => ?_⟩ isCountableIn_omega
    · let Sk := ZFSet.sep (fun p => rndHasK M κ p k) A
      have hSkFam : Sk ∈ Fam := hSkMem k hk
      refine ⟨Sk, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hSkFam⟩, k, hk, Sk, hSkFam, rfl,
        fun p hp => (ZFSet.mem_sep.mp hp).2, fun p hpA hpK => ZFSet.mem_sep.mpr ⟨hpA, hpK⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, k', _, S'', hS''F, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hS''Sub := ((TransitiveModel.mem_powersetIn hAM).mp (ZFSet.mem_sep.mp hS''F).1).2
      exact ZFSet.ext fun p => ⟨fun hp => ZFSet.mem_sep.mpr ⟨hS''Sub hp, h1 p hp⟩,
        fun hp => h2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    · obtain ⟨_, k, hk, h1, h2⟩ := ZFSet.mem_sep.mp hSF
      exact ⟨k, hk, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hSF⟩, k, hk, S, hSF, rfl, h1, h2⟩⟩
  exact ⟨hFamM, hFamCnt, hSkMem⟩

/-- **Random-real forcing has the countable chain condition (ccc)** in `M`:
for any `κ ∈ M` with `ω ⊆ κ`, every antichain in `randomPoset M κ` is countable in `M`. -/
theorem randomPoset_hasCCC {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) :
    HasCCC M (randomPoset M κ hκM hωκ) := by
  intro A hAM hAnti
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
    (∀ p ∈ S, rndHasK M κ p k) ∧ (∀ p ∈ A, rndHasK M κ p k → p ∈ S))
    (TransitiveModel.powersetIn M A)
  obtain ⟨hFamM, hFamCnt, hSkMem⟩ := rnd_ccc_slice_family (M := M) hκM hAM
  -- Every slice `S ∈ Fam` has `< k + 2` elements, hence is countable in `M`.
  have hEachCnt : ∀ S ∈ Fam, IsCountableIn M S := by
    intro S hSF
    obtain ⟨hSPow, kW, hkW, hS1, _⟩ := ZFSet.mem_sep.mp hSF
    obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn hAM).mp hSPow
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    obtain ⟨θ, hθM, hθOrd, b, hbM, hbBij⟩ := exists_hasBijectionIn_ordinal hSM
    have hNotSub : ¬ (zfNat.{u} (k + 2) ⊆ θ) := by
      intro hSub
      let p : Fin (k + 2) → ZFSet.{u} := fun i => apply b (zfNat.{u} i.val)
      have hpS : ∀ i, p i ∈ S := fun i =>
        apply_mem_codomain hbBij.1.1 (hSub (zfNat_mem_iff.mpr i.isLt))
      have hpP : ∀ i, p i ∈ (randomPoset M κ hκM hωκ).P := fun i => hAnti.1 (hSSub (hpS i))
      have hpMeas : ∀ i, ∃ e T, p i = ZFSet.pair e T ∧ (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T := by
        intro i
        obtain ⟨e, _, T, hTT, hEq, hAll⟩ := hS1 (p i) (hpS i)
        obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
        refine ⟨e, T, hEq, le_rndMeas_iff.mpr fun n => ?_⟩
        have hInjN : HasInjectionIn M (rndLevel (zfNat.{u} n))
            (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) := by
          obtain ⟨f, hfPow, hC1, hC2, hC3, hC4⟩ := hAll (zfNat n) (zfNat_mem_omega n)
          obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn
            (TransitiveModel.prod_mem hB hWSetM)).mp hfPow
          refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun s hs => ?_⟩, fun s₁ _ s₂ _ y _ h1 h2 => ?_⟩
          · obtain ⟨s, hsB, y, _, rfl, hDomS, a, _, t, htT, rfl, hak, hDomT⟩ := hC1 pr hpr
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩,
              ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hak.symm,
                ZFSet.mem_inter.mpr ⟨htT, ZFSet.mem_sep.mpr ⟨hTSub htT, hDomT⟩⟩⟩⟩
          · obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hs
            obtain ⟨y, hyW, hsy⟩ := hC2 s hsB hDomS
            refine ⟨y, hsy, fun y' hy' => ?_⟩
            obtain ⟨_, _, y'', hy''W, hp, _⟩ := hC1 _ hy'
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
            exact hC3 s hsB y' hy''W y hyW hy' hsy
          · obtain ⟨s₁', hs₁'B, y', hy'W, hp1, _⟩ := hC1 _ h1
            obtain ⟨s₂', hs₂'B, _, _, hp2, _⟩ := hC1 _ h2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
            exact hC4 s₁ hs₁'B s₂ hs₂'B y hy'W h1 h2
        have hCard := (rnd_level_inj_iff (M := M) hTM k n).mp hInjN
        unfold rndDensity
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have hR : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
          exact_mod_cast hCard
        push_cast at hR; linarith
      have hpInc : ∀ i j, i ≠ j → ¬ (randomPoset M κ hκM hωκ).Compat (p i) (p j) := by
        intro i j hij
        refine hAnti.2 (p i) (hSSub (hpS i)) (p j) (hSSub (hpS j))
          fun hEq => hij (Fin.ext (zfNat_injective ?_))
        exact hbBij.1.apply_inj (hSub (zfNat_mem_iff.mpr i.isLt))
          (hSub (zfNat_mem_iff.mpr j.isLt)) hEq
      exact rnd_no_k_plus_2_antichain hκM hωκ k p hpP hpMeas hpInc
    have hθMem : θ ∈ zfNat.{u} (k + 2) := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hθOrd (isOrdinal_zfNat (k + 2)) with h | rfl | h
      · exact h
      · exact (hNotSub fun _ hx => hx).elim
      · exact (hNotSub fun x hx => hθOrd.isTransitive _ h hx).elim
    have hθSubW : θ ⊆ ZFSet.omega.{u} := fun x hx =>
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 2))
        ((isOrdinal_zfNat (k + 2)).isTransitive _ hθMem hx)
    obtain ⟨bInv, hbInvM, hbInvBij⟩ := hasBijectionIn_symm hθM hSM ⟨b, hbM, hbBij⟩
    exact hasInjectionIn_trans hSM hθM hW ⟨bInv, hbInvM, hbInvBij.1⟩
      (hasInjectionIn_of_subset hθM hθSubW)
  -- Finally `A ⊆ ⋃₀ Fam`, so `A` is countable in `M`.
  refine isCountableIn_of_subset hAM (TransitiveModel.sUnion_mem hFamM) (fun p hpA => ?_)
    (isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt hEachCnt)
  obtain ⟨e, heF, T, hTT, rfl, _, _, _, hPos⟩ := (mem_randomPoset_P hκM hωκ).mp (hAnti.1 hpA)
  obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
  obtain ⟨k, hkW, hkAll⟩ := (rnd_posMeas_iff_delta0 hTM hTSub).mp hPos
  exact ZFSet.mem_sUnion.mpr
    ⟨ZFSet.sep (fun q => rndHasK M κ q k) A, hSkMem k hkW,
      ZFSet.mem_sep.mpr ⟨hpA, e, heF, T, hTT, rfl, hkAll⟩⟩

/-- `rndBinSeqs` is countable in `M`. -/
private theorem isCountableIn_rndBinSeqs : IsCountableIn M (rndBinSeqs.{u}) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Fam := ZFSet.sep (fun S => ∃ n ∈ ZFSet.omega.{u},
    (∀ s ∈ S, dom s = n) ∧ (∀ s ∈ rndBinSeqs, dom s = n → s ∈ S))
    (TransitiveModel.powersetIn M rndBinSeqs)
  have hFamM : Fam ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, (∀ s ∈ ρ 0, dom s = n) ∧ (∀ s ∈ ρ 2, dom s = n → s ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (rnd_pureDelta0_domEq 0 1)).and
        (PureDelta0.ball 3 ((rnd_pureDelta0_domEq 0 1).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, rndBinSeqs] (by simp [hW, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.powersetIn_mem hB)
  have hFamCnt : IsCountableIn M Fam := by
    let sur := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ S ∈ Fam, pr = ZFSet.pair n S ∧
      (∀ s ∈ S, dom s = n) ∧ (∀ s ∈ rndBinSeqs, dom s = n → s ∈ S))
      (ZFSet.prod ZFSet.omega.{u} Fam)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair n S ∧
            (∀ s ∈ S, dom s = n) ∧ (∀ s ∈ ρ 3, dom s = n → s ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (rnd_pureDelta0_domEq 0 2)).and
            (PureDelta0.ball 5 ((rnd_pureDelta0_domEq 0 2).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, Fam, rndBinSeqs]
        (by simp [hW, hFamM, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hW hFamM)
    refine isCountableIn_of_hasSurjectionIn hFamM hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun n hn => ?_⟩, fun S hSF => ?_⟩ isCountableIn_omega
    · have hLnFam : rndLevel n ∈ Fam := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hB).mpr ⟨rndLevel_mem hn, ZFSet.sep_subset⟩, n, hn,
          fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hs hd => ZFSet.mem_sep.mpr ⟨hs, hd⟩⟩
      refine ⟨rndLevel n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hLnFam⟩, n, hn,
        rndLevel n, hLnFam, rfl, fun s hs => (ZFSet.mem_sep.mp hs).2,
        fun s hs hd => ZFSet.mem_sep.mpr ⟨hs, hd⟩⟩, fun S' hS' => ?_⟩
      obtain ⟨_, _, _, S'', hS''F, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hSub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hS''F).1).2
      exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · obtain ⟨_, n, hn, h1, h2⟩ := ZFSet.mem_sep.mp hSF
      exact ⟨n, hn, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hSF⟩, n, hn, S, hSF, rfl, h1, h2⟩⟩
  have hEachCnt : ∀ S ∈ Fam, IsCountableIn M S := by
    intro S hSF
    obtain ⟨hSPow, nW, hnW, h1, h2⟩ := ZFSet.mem_sep.mp hSF
    obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hSPow
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    have hSEq : S = rndLevel (zfNat.{u} n) := ZFSet.ext fun s =>
      ⟨fun hs => ZFSet.mem_sep.mpr ⟨hSSub hs, h1 s hs⟩,
       fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    subst hSEq
    have hPow2M : zfNat.{u} (2 ^ n) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (2 ^ n))
    let eqv := Fintype.equivFin (Fin n → Bool)
    have hCardEq : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
    have hInjFin : HasInjectionIn M (rndLevel (zfNat.{u} n)) (zfNat.{u} (2 ^ n)) :=
      (rnd_hasInjectionIn_of_fin_card (M := M) (rndLevel_mem (zfNat_mem_omega n)) hPow2M
        (fun i : Fin (2 ^ n) => rndOfFinBool.{u} (eqv.symm (Fin.cast hCardEq.symm i)))
        (fun i₁ i₂ h => Fin.cast_injective hCardEq.symm
          (eqv.symm.injective (rndOfFinBool_injective h)))
        (fun s => ⟨fun hs => by
          obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp hs)
          exact ⟨Fin.cast hCardEq (eqv v), by simp⟩,
          fun ⟨i, hi⟩ => hi ▸ rndOfFinBool_mem_rndLevel _⟩)
        (fun j : Fin (2 ^ n) => zfNat.{u} j.val)
        (fun j₁ j₂ h => Fin.ext (zfNat_injective h))
        (fun y => ⟨fun hy => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (2 ^ n)) hy)
          exact ⟨⟨r, zfNat_mem_iff.mp hy⟩, rfl⟩,
          fun ⟨j, hj⟩ => hj ▸ zfNat_mem_iff.mpr j.isLt⟩)).mpr le_rfl
    exact hasInjectionIn_trans (rndLevel_mem (zfNat_mem_omega n)) hPow2M hW hInjFin
      (hasInjectionIn_of_subset hPow2M (fun x hx =>
        isOrdinal_omega.isTransitive _ (zfNat_mem_omega (2 ^ n)) hx))
  refine isCountableIn_of_subset hB (TransitiveModel.sUnion_mem hFamM) (fun s hs => ?_)
    (isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt hEachCnt)
  obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp hs
  have hLnFam : rndLevel n ∈ Fam := ZFSet.mem_sep.mpr
    ⟨(TransitiveModel.mem_powersetIn hB).mpr ⟨rndLevel_mem hn, ZFSet.sep_subset⟩, n, hn,
      fun t ht => (ZFSet.mem_sep.mp ht).2, fun t ht hd => ZFSet.mem_sep.mpr ⟨ht, hd⟩⟩
  exact ZFSet.mem_sUnion.mpr ⟨rndLevel n, hLnFam,
    ZFSet.mem_sep.mpr ⟨hs, dom_eq_of_isFunc hsF⟩⟩

/-- Under `GCHIn M`, `randomPoset M (aleph2In M)` has size `≤ ℵ₂` in `M`. -/
theorem randomPoset_P_inj_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M
      (randomPoset M (aleph2In M) aleph2In_mem (omega_subset_alephNatIn 2)).P (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} (aleph2In M)
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hEM : ESet ∈ M := TransitiveModel.funsIn_mem hW h2M
  have hTM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hETo2 : HasInjectionIn M ESet (aleph2In M) := hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH
  have hTToW : HasInjectionIn M TSet (TransitiveModel.powersetIn M ZFSet.omega.{u}) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn hB hW isCountableIn_rndBinSeqs
  have hTTo1 : HasInjectionIn M TSet (aleph1In M) :=
    hasInjectionIn_trans hTM (TransitiveModel.powersetIn_mem hW) h1M hTToW (gchIn_implies_chIn hGCH)
  have hTTo2 : HasInjectionIn M TSet (aleph2In M) :=
    hasInjectionIn_trans hTM h1M h2M hTTo1
      (hasInjectionIn_of_subset h1M (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  have hProdTo2 : HasInjectionIn M (ZFSet.prod ESet TSet) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hEM hTM)
      (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map hEM hTM h2M h2M hETo2 hTTo2)
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hPSub : (randomPoset M (aleph2In M) h2M (omega_subset_alephNatIn 2)).P ⊆
      ZFSet.prod ESet TSet := by
    change rndPosetP M (aleph2In M) ⊆ ZFSet.prod ESet TSet
    unfold rndPosetP; exact ZFSet.sep_subset
  exact hasInjectionIn_trans (randomPoset M (aleph2In M) h2M (omega_subset_alephNatIn 2)).P_mem
    (TransitiveModel.prod_mem hEM hTM) h2M
    (hasInjectionIn_of_subset (randomPoset M (aleph2In M) h2M (omega_subset_alephNatIn 2)).P_mem
      hPSub) hProdTo2

/-! ### `ω^ω`-Bounding of Random-Real Forcing -/

/-- The finite set of length-`L'` binary strings whose length-`L` prefix belongs to `A`
but which themselves do not belong to `A`. -/
private def rndExtDiffSet (A : ZFSet.{u}) (L L' : ℕ) : Finset (Fin L' → Bool) :=
  open Classical in
  Finset.univ.filter fun v =>
    restrict (rndOfFinBool.{u} v) (zfNat.{u} L) ∈ A ∧ rndOfFinBool.{u} v ∉ A

/-- Exact identity relating `(rndExtDiffSet A L L').card` to `rndDensity A L - rndDensity A L'`. -/
private theorem rndExtDiffSet_density {A : ZFSet.{u}} (hA : rndIsTree A) {L L' : ℕ}
    (hLL' : L ≤ L') :
    ((rndExtDiffSet A L L').card : ℝ) / (2 : ℝ) ^ L' = rndDensity A L - rndDensity A L' := by
  let Ext : Finset (Fin L' → Bool) := open Classical in
    Finset.univ.filter fun v => restrict (rndOfFinBool.{u} v) (zfNat.{u} L) ∈ A
  have hSub : rndLevelSet A L' ⊆ Ext := by
    intro v hv
    open Classical in
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ v, ?_⟩
    have hvA : rndOfFinBool.{u} v ∈ A := mem_rndLevelSet.mp hv
    refine hA.2 _ hvA (zfNat L) (zfNat_mem_omega L) ?_
    rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)]
    intro z hz
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega L) hz)
    exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hLL')
  have hDiffEq : rndExtDiffSet A L L' = Ext \ rndLevelSet A L' := by
    ext v; unfold rndExtDiffSet Ext; open Classical in
    simp only [Finset.mem_filter, Finset.mem_sdiff, Finset.mem_univ, true_and, mem_rndLevelSet]
  let split : (Fin L' → Bool) → (Fin L → Bool) × (Fin (L' - L) → Bool) := fun v =>
    (fun i => v ⟨i.val, lt_of_lt_of_le i.isLt hLL'⟩,
     fun j => v ⟨L + j.val, by have := j.isLt; omega⟩)
  have hSplitInj : Function.Injective split := fun v₁ v₂ hEq => by
    funext k
    by_cases hk : k.val < L
    · exact congrFun (Prod.mk.inj hEq).1 ⟨k.val, hk⟩
    · have hEqIdx : (⟨L + (k.val - L), by have := k.isLt; omega⟩ : Fin L') = k :=
        Fin.ext (by dsimp; omega)
      have := congrFun (Prod.mk.inj hEq).2 ⟨k.val - L, by have := k.isLt; omega⟩
      simpa only [split, hEqIdx] using this
  have hImgEq : Ext.image split =
      rndLevelSet A L ×ˢ (Finset.univ : Finset (Fin (L' - L) → Bool)) := by
    ext ⟨u, tail⟩
    simp only [Finset.mem_image, Finset.mem_product, Finset.mem_univ, and_true, mem_rndLevelSet]
    constructor
    · rintro ⟨v, hvE, hEq⟩
      have hvR : restrict (rndOfFinBool.{u} v) (zfNat.{u} L) ∈ A := by
        open Classical in exact (Finset.mem_filter.mp hvE).2
      rw [rndOfFinBool_restrict hLL' v] at hvR
      have huEq : (fun i : Fin L => v ⟨i.val, lt_of_lt_of_le i.isLt hLL'⟩) = u :=
        (Prod.mk.inj hEq).1
      exact huEq ▸ hvR
    · intro huA
      let v : Fin L' → Bool := fun k =>
        if hk : k.val < L then u ⟨k.val, hk⟩ else tail ⟨k.val - L, by omega⟩
      have hvSplit : split v = (u, tail) := by
        ext i
        · simp only [split, v, i.isLt, ↓reduceDIte]
        · have hge : ¬ (L + i.val < L) := by omega
          simp only [split, v, hge, ↓reduceDIte]
          congr 1; exact Fin.ext (by dsimp; omega)
      refine ⟨v, ?_, hvSplit⟩
      open Classical in
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ v, ?_⟩
      rw [rndOfFinBool_restrict hLL' v]
      have hFunEq : (fun i : Fin L => v ⟨i.val, lt_of_lt_of_le i.isLt hLL'⟩) = u := by
        funext i; simp only [v, i.isLt, ↓reduceDIte]
      exact hFunEq ▸ huA
  have hExtCard : Ext.card = (rndLevelSet A L).card * 2 ^ (L' - L) := by
    calc Ext.card
        = (Ext.image split).card := (Finset.card_image_of_injective _ hSplitInj).symm
      _ = (rndLevelSet A L ×ˢ (Finset.univ : Finset (Fin (L' - L) → Bool))).card := by rw [hImgEq]
      _ = (rndLevelSet A L).card * 2 ^ (L' - L) := by simp
  have hSumNat : (rndExtDiffSet A L L').card + (rndLevelSet A L').card =
      (rndLevelSet A L).card * 2 ^ (L' - L) := by
    rw [hDiffEq, Finset.card_sdiff_add_card_eq_card hSub, hExtCard]
  have hSumR : ((rndExtDiffSet A L L').card : ℝ) + ((rndLevelSet A L').card : ℝ) =
      ((rndLevelSet A L).card : ℝ) * (2 : ℝ) ^ (L' - L) := by exact_mod_cast hSumNat
  have hPow : (2 : ℝ) ^ L' = (2 : ℝ) ^ L * (2 : ℝ) ^ (L' - L) := by
    rw [← pow_add]; congr 1; omega
  unfold rndDensity
  have h2L : (2 : ℝ) ^ L ≠ 0 := by positivity
  have h2L' : (2 : ℝ) ^ L' ≠ 0 := by positivity
  have h2D : (2 : ℝ) ^ (L' - L) ≠ 0 := by positivity
  rw [hPow]
  have hEq1 : ((rndExtDiffSet A L L').card : ℝ) =
      ((rndLevelSet A L).card : ℝ) * (2 : ℝ) ^ (L' - L) - ((rndLevelSet A L').card : ℝ) := by
    linarith
  rw [hEq1]
  field_simp

/-- Finite-level cardinality bridge inside `M`: for a subset `D ⊆ rndLevel (zfNat L')` in `M`
corresponding to a finset `DS : Finset (Fin L' → Bool)`,
`HasInjectionIn M (ZFSet.prod (ZFSet.prod (zfNat c) (rndLevel (zfNat j))) D) (rndLevel (zfNat L'))`
holds iff `c * 2^j * DS.card ≤ 2^L'`. -/
private theorem rnd_mul_level_inj_iff {L' : ℕ} {D : ZFSet.{u}} {DS : Finset (Fin L' → Bool)}
    (hDM : D ∈ M) (hDSub : D ⊆ rndLevel (zfNat.{u} L'))
    (hDChar : ∀ v : Fin L' → Bool, v ∈ DS ↔ rndOfFinBool.{u} v ∈ D)
    (c j : ℕ) :
    HasInjectionIn M
      (ZFSet.prod (ZFSet.prod (zfNat.{u} c) (rndLevel (zfNat.{u} j))) D)
      (rndLevel (zfNat.{u} L')) ↔
    c * 2 ^ j * DS.card ≤ 2 ^ L' := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  have hLjM : rndLevel (zfNat.{u} j) ∈ M := rndLevel_mem (zfNat_mem_omega j)
  have hLL'M : rndLevel (zfNat.{u} L') ∈ M := rndLevel_mem (zfNat_mem_omega L')
  let α := (Fin c × (Fin j → Bool)) × { v : Fin L' → Bool // v ∈ DS }
  let eα := (Fintype.equivFin α).symm
  let eL' := (Fintype.equivFin (Fin L' → Bool)).symm
  have hCardA : Fintype.card α = c * 2 ^ j * DS.card := by simp [α, Fintype.card_coe]
  have hCardB : Fintype.card (Fin L' → Bool) = 2 ^ L' := by simp
  rw [← hCardA, ← hCardB]
  refine rnd_hasInjectionIn_of_fin_card
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem hcM hLjM) hDM) hLL'M
    (fun idx => let p := eα idx
      ZFSet.pair (ZFSet.pair (zfNat.{u} p.1.1.val) (rndOfFinBool.{u} p.1.2))
        (rndOfFinBool.{u} p.2.val))
    (fun i₁ i₂ hEq => eα.injective (by
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨h11, h12⟩ := ZFSet.pair_inj.mp h1
      exact Prod.ext (Prod.ext (Fin.ext (zfNat_injective h11)) (rndOfFinBool_injective h12))
        (Subtype.ext (rndOfFinBool_injective h2))))
    (fun x => ⟨fun hx => by
      obtain ⟨p1, hp1, d, hdD, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨a, ha, s, hsLj, rfl⟩ := ZFSet.mem_prod.mp hp1
      obtain ⟨av, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega c) ha)
      have hav : av < c := zfNat_mem_iff.mp ha
      obtain ⟨u, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega j)).mp hsLj)
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega L')).mp (hDSub hdD))
      refine ⟨eα.symm ((⟨av, hav⟩, u), ⟨v, (hDChar v).mpr hdD⟩), ?_⟩
      simp only [Equiv.apply_symm_apply],
      fun ⟨idx, hEq⟩ => hEq ▸ ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eα idx).1.1.isLt,
          rndOfFinBool_mem_rndLevel (eα idx).1.2⟩,
          (hDChar (eα idx).2.val).mp (eα idx).2.property⟩⟩)
    (fun idx => rndOfFinBool.{u} (eL' idx))
    (fun i₁ i₂ hEq => eL'.injective (rndOfFinBool_injective hEq))
    (fun y => ⟨fun hy => by
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega L')).mp hy)
      exact ⟨eL'.symm v, by simp⟩,
      fun ⟨idx, hEq⟩ => hEq ▸ rndOfFinBool_mem_rndLevel _⟩)

/-- `PureDelta0` predicate for `HasInjectionIn M ((c × L_j) × D) L_{L'}` where `D ⊆ L_{L'}` is
defined by a `PureDelta0` predicate `hD`. Parameters in `σ`:
`0 = L'`, `1 = j`, `2 = c`, `3 = rndBinSeqs`, `4 = CProd (= c × rndBinSeqs)`,
`5 = ZProd (= CProd × rndBinSeqs)`, `6 = FInjSet (= 𝒫^M(ZProd × rndBinSeqs))`, plus any extra
parameters at indices `≥ 7`. -/
private theorem rnd_pureDelta0_inj_bound {D : (ℕ → ZFSet.{u}) → Prop}
    (hD : PureDelta0 D) :
    PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ f ∈ σ 6,
        (∀ pr ∈ f, ∃ z ∈ σ 5, ∃ w ∈ σ 3, pr = ZFSet.pair z w ∧ dom w = σ 0 ∧
          ∃ a ∈ σ 2, ∃ u ∈ σ 3, ∃ q ∈ σ 4, ∃ v ∈ σ 3,
            q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = σ 1 ∧ dom v = σ 0 ∧
            D (envCons v σ)) ∧
        (∀ a ∈ σ 2, ∀ u ∈ σ 3, dom u = σ 1 → ∀ q ∈ σ 4, q = ZFSet.pair a u →
          ∀ v ∈ σ 3, dom v = σ 0 → D (envCons v σ) →
          ∃ z ∈ σ 5, z = ZFSet.pair q v ∧ ∃ w ∈ σ 3, ZFSet.pair z w ∈ f) ∧
        (∀ z ∈ σ 5, ∀ w₁ ∈ σ 3, ∀ w₂ ∈ σ 3,
          ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
        (∀ z₁ ∈ σ 5, ∀ z₂ ∈ σ 5, ∀ w ∈ σ 3,
          ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) := by
  -- Inside `∃ f ∈ σ 6`: 0=f, 1=L', 2=j, 3=c, 4=B, 5=CProd, 6=ZProd, 7=FInjSet, ...
  -- C1: under ∀ pr∈f, ∃ z∈ZProd, ∃ w∈B, ∃ a∈c, ∃ u∈B, ∃ q∈CProd, ∃ v∈B (7 binders -> shift +8):
  -- 0=v, 1=q, 2=u, 3=a, 4=w, 5=z, 6=pr, 7=f, 8=L', 9=j, ...
  let sh1 : ℕ → ℕ := fun i => match i with | 0 => 0 | n + 1 => n + 8
  have hD1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => D (envCons (ρ 0) (fun n => ρ (n + 8)))) :=
    (hD.reindex sh1).of_iff fun _ => iff_of_eq (congrArg D (by funext i; cases i <;> rfl))
  have hC1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ pr ∈ τ 0, ∃ z ∈ τ 6, ∃ w ∈ τ 4, pr = ZFSet.pair z w ∧ dom w = τ 1 ∧
        ∃ a ∈ τ 3, ∃ u ∈ τ 4, ∃ q ∈ τ 5, ∃ v ∈ τ 4,
          q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = τ 2 ∧ dom v = τ 1 ∧
          D (envCons v (fun n => τ (n + 1)))) :=
    PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex 6
      ((PureDelta0.isPair 1 0 2).and ((rnd_pureDelta0_domEq 0 4).and
        (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 10
          ((PureDelta0.isPair 3 2 1).and ((PureDelta0.isPair 1 0 5).and
            ((rnd_pureDelta0_domEq 2 9).and ((rnd_pureDelta0_domEq 0 8).and hD1))))))))))))
  -- C2: under ∀ a∈c, ∀ u∈B, ∀ q∈CProd, ∀ v∈B (4 binders -> shift +5):
  -- 0=v, 1=q, 2=u, 3=a, 4=f, 5=L', 6=j, 7=c, 8=B, 9=CProd, 10=ZProd
  let sh2 : ℕ → ℕ := fun i => match i with | 0 => 0 | n + 1 => n + 5
  have hD2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => D (envCons (ρ 0) (fun n => ρ (n + 5)))) :=
    (hD.reindex sh2).of_iff fun _ => iff_of_eq (congrArg D (by funext i; cases i <;> rfl))
  have hC2 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ a ∈ τ 3, ∀ u ∈ τ 4, dom u = τ 2 → ∀ q ∈ τ 5, q = ZFSet.pair a u →
        ∀ v ∈ τ 4, dom v = τ 1 → D (envCons v (fun n => τ (n + 1))) →
        ∃ z ∈ τ 6, z = ZFSet.pair q v ∧ ∃ w ∈ τ 4, ZFSet.pair z w ∈ τ 0) :=
    PureDelta0.ball 3 (PureDelta0.ball 5 ((rnd_pureDelta0_domEq 0 4).imp
      (PureDelta0.ball 7 ((PureDelta0.isPair 2 1 0).imp
        (PureDelta0.ball 7 ((rnd_pureDelta0_domEq 0 5).imp
          (hD2.imp
            (PureDelta0.bex 10 ((PureDelta0.isPair 2 1 0).and
              (PureDelta0.bex 9 (PureDelta0.pair_mem 1 0 6)))))))))))
  have hC3 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z ∈ τ 6, ∀ w₁ ∈ τ 4, ∀ w₂ ∈ τ 4,
        ZFSet.pair z w₁ ∈ τ 0 → ZFSet.pair z w₂ ∈ τ 0 → w₁ = w₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 5 (PureDelta0.ball 6
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0)))))
  have hC4 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z₁ ∈ τ 6, ∀ z₂ ∈ τ 6, ∀ w ∈ τ 4,
        ZFSet.pair z₁ w ∈ τ 0 → ZFSet.pair z₂ w ∈ τ 0 → z₁ = z₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 6
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))
  exact PureDelta0.bex 6 (hC1.and (hC2.and (hC3.and hC4)))

/-- Equivalence between `HasInjectionIn M ((c × L_j) × D) L_{L'}` and the bounded
`PureDelta0` formula of `rnd_pureDelta0_inj_bound`. -/
private theorem rnd_inj_bound_iff {L' : ℕ} {DSet : ZFSet.{u}} {DPred : ZFSet.{u} → Prop}
    (hDSetSub : DSet ⊆ rndLevel (zfNat.{u} L'))
    (hDChar : ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' → (v ∈ DSet ↔ DPred v))
    (c j : ℕ) :
    let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
    let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
    let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
    HasInjectionIn M
      (ZFSet.prod (ZFSet.prod (zfNat.{u} c) (rndLevel (zfNat.{u} j))) DSet)
      (rndLevel (zfNat.{u} L')) ↔
    ∃ f ∈ FInjSet,
      (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧ dom w = zfNat.{u} L' ∧
        ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
          q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} j ∧ dom v = zfNat.{u} L' ∧
          DPred v) ∧
      (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} j →
        ∀ q ∈ CProd, q = ZFSet.pair a u →
        ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' → DPred v →
        ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
      (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
        ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
      (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
        ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  have hZProdM : ZProd ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem hcM hB) hB
  have hFProdM : ZFSet.prod ZProd rndBinSeqs.{u} ∈ M := TransitiveModel.prod_mem hZProdM hB
  constructor
  · rintro ⟨f, hfM, hfInj⟩
    have hfSub : f ⊆ ZFSet.prod ZProd rndBinSeqs.{u} := fun pr hpr => by
      obtain ⟨z, hz, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨q, hq, v, hvD, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, u, huL, rfl⟩ := ZFSet.mem_prod.mp hq
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp huL).1⟩,
          (ZFSet.mem_sep.mp (hDSetSub hvD)).1⟩, (ZFSet.mem_sep.mp hw).1⟩
    refine ⟨f, (TransitiveModel.mem_powersetIn hFProdM).mpr ⟨hfM, hfSub⟩, ?_, ?_, ?_, ?_⟩
    · intro pr hpr
      obtain ⟨z, hz, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨q, hq, v, hvD, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, u, huL, rfl⟩ := ZFSet.mem_prod.mp hq
      have huB := (ZFSet.mem_sep.mp huL).1
      have hvL := hDSetSub hvD
      have hvB := (ZFSet.mem_sep.mp hvL).1
      have hvDom := (ZFSet.mem_sep.mp hvL).2
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩, hvB⟩,
        w, (ZFSet.mem_sep.mp hw).1, rfl, (ZFSet.mem_sep.mp hw).2,
        a, ha, u, huB, ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩, v, hvB,
        rfl, rfl, (ZFSet.mem_sep.mp huL).2, hvDom, (hDChar v hvB hvDom).mp hvD⟩
    · intro a ha u huB huDom q _ rfl v hvB hvDom hvP
      have hvD : v ∈ DSet := (hDChar v hvB hvDom).mpr hvP
      have hzDom : ZFSet.pair (ZFSet.pair a u) v ∈
          ZFSet.prod (ZFSet.prod (zfNat.{u} c) (rndLevel (zfNat.{u} j))) DSet :=
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨huB, huDom⟩⟩, hvD⟩
      obtain ⟨w, hzw, _⟩ := hfInj.1.2 _ hzDom
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩, hvB⟩, rfl,
        w, (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hfInj.1.1 hzw)).2).1, hzw⟩
    · intro z _ w₁ _ w₂ _ h1 h2
      have hzL := (ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)).1
      obtain ⟨w, _, hwu⟩ := hfInj.1.2 z hzL
      exact (hwu w₁ h1).trans (hwu w₂ h2).symm
    · intro z₁ _ z₂ _ w _ h1 h2
      have h1P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)
      have h2P := ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)
      exact hfInj.2 z₁ h1P.1 z₂ h2P.1 w h1P.2 h1 h2
  · rintro ⟨f, hfPow, hC1, hC2, hC3, hC4⟩
    obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn hFProdM).mp hfPow
    refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h1 h2 => ?_⟩
    · obtain ⟨z, _, w, hwB, rfl, hwDom, a, ha, u, huB, q, _, v, hvB, rfl, rfl, huDom, hvDom, hvP⟩ :=
        hC1 pr hpr
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨huB, huDom⟩⟩,
          (hDChar v hvB hvDom).mpr hvP⟩, ZFSet.mem_sep.mpr ⟨hwB, hwDom⟩⟩
    · obtain ⟨q, hq, v, hvD, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨a, ha, u, huL, rfl⟩ := ZFSet.mem_prod.mp hq
      have huB := (ZFSet.mem_sep.mp huL).1
      have hvL := hDSetSub hvD
      have hvB := (ZFSet.mem_sep.mp hvL).1
      have hvDom := (ZFSet.mem_sep.mp hvL).2
      obtain ⟨z', hz'Z, hz'Eq, w, hwB, hzw⟩ := hC2 a ha u huB (ZFSet.mem_sep.mp huL).2
        (ZFSet.pair a u) (ZFSet.pair_mem_prod.mpr ⟨ha, huB⟩) rfl v hvB hvDom
        ((hDChar v hvB hvDom).mp hvD)
      subst hz'Eq
      refine ⟨w, hzw, fun w' hw' => ?_⟩
      obtain ⟨_, _, w'', hw''B, hp, _⟩ := hC1 _ hw'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hC3 _ hz'Z w' hw''B w hwB hw' hzw
    · obtain ⟨z₁', hz₁'Z, w', hw'B, hp1, _⟩ := hC1 _ h1
      obtain ⟨z₂', hz₂'Z, _, _, hp2, _⟩ := hC1 _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
      exact hC4 z₁ hz₁'Z z₂ hz₂'Z w hw'B h1 h2

/-- Elementary geometric series tail bound: `∑ j ∈ Finset.range m, 1 / (2 : ℝ) ^ j < 2`. -/
private theorem rnd_geom_sum_lt_two (m : ℕ) :
    ∑ j ∈ Finset.range m, (1 : ℝ) / (2 : ℝ) ^ j < 2 := by
  induction m with
  | zero => simp
  | succ k ih =>
    have hExact : ∑ j ∈ Finset.range k, (1 : ℝ) / (2 : ℝ) ^ j = 2 - 2 / (2 : ℝ) ^ k := by
      clear ih
      induction k with
      | zero => simp
      | succ r ihr =>
        rw [Finset.sum_range_succ, ihr, pow_succ]
        have h2r : (2 : ℝ) ^ r ≠ 0 := by positivity
        field_simp; ring
    rw [Finset.sum_range_succ, hExact]
    have hEq : 2 - 2 / (2 : ℝ) ^ k + 1 / (2 : ℝ) ^ k = 2 - 1 / (2 : ℝ) ^ k := by ring
    have hPos : (0 : ℝ) < 1 / (2 : ℝ) ^ k := by positivity
    linarith

/-- Bounded `M`-internal predicate stating that `j ≤ L` and
`rndDensity (U j) L - rndDensity (U j) L' ≤ 1 / (c * 2^j)` for all `L' ≥ L`. -/
private def rndExhaustionGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (U : ZFSet.{u}) (c : ℕ) (j L : ZFSet.{u}) : Prop :=
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  j ⊆ L ∧ ∀ L' ∈ ZFSet.omega.{u}, L ⊆ L' →
    ∃ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair j Uj ∈ U ∧
      ∃ f ∈ FInjSet,
        (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧ dom w = L' ∧
          ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
            q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = j ∧ dom v = L' ∧
            ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
        (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = j →
          ∀ q ∈ CProd, q = ZFSet.pair a u →
          ∀ v ∈ rndBinSeqs.{u}, dom v = L' →
          ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
          ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
        (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
          ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
        (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
          ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)

private theorem rnd_exhaustion_good_iff {U : ZFSet.{u}}
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    {c : ℕ} (hcPos : 0 < c) (j L : ℕ) :
    rndExhaustionGood M U c (zfNat.{u} j) (zfNat.{u} L) ↔
      j ≤ L ∧ ∀ L' : ℕ, L ≤ L' →
        rndDensity (apply U (zfNat.{u} j)) L - rndDensity (apply U (zfNat.{u} j)) L' ≤
          1 / ((c : ℝ) * (2 : ℝ) ^ j) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨_, hUFunc⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  have hUjPow : apply U (zfNat.{u} j) ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
    apply_mem_codomain hUFunc (zfNat_mem_omega j)
  have hUjM : apply U (zfNat.{u} j) ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hUjPow).1
  have hPairUj : ZFSet.pair (zfNat.{u} j) (apply U (zfNat.{u} j)) ∈ U :=
    pair_apply_mem (isFunction_of_isFunc hUFunc)
      ((dom_eq_of_isFunc hUFunc).symm ▸ zfNat_mem_omega j)
  have hSubNat : ∀ a b : ℕ, zfNat.{u} a ⊆ zfNat.{u} b ↔ a ≤ b := fun a b => by
    constructor
    · intro h; by_contra hgt
      exact ZFSet.mem_irrefl (zfNat b) (h (zfNat_mem_iff.mpr (by omega)))
    · intro h z hz
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) h)
  have hInnerIff : ∀ L' : ℕ, L ≤ L' →
      ((∃ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair (zfNat.{u} j) Uj ∈ U ∧
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} L' ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} j ∧
                dom v = zfNat.{u} L' ∧
                ((∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} j →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' →
              ((∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
        rndDensity (apply U (zfNat.{u} j)) L - rndDensity (apply U (zfNat.{u} j)) L' ≤
          1 / ((c : ℝ) * (2 : ℝ) ^ j)) := by
    intro L' hLL'
    let Uj := apply U (zfNat.{u} j)
    let DSet := ZFSet.sep (fun v => (∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ v ∉ Uj)
      (rndLevel (zfNat.{u} L'))
    have hDSetM : DSet ∈ M := by
      have hDRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ s ∈ ρ 1, dom s = ρ 2 ∧ s ⊆ ρ 0) ∧ ¬ (ρ 0 ∈ ρ 1)) :=
        (PureDelta0.bex 1 ((rnd_pureDelta0_domEq 0 3).and (PureDelta0.subset 0 1))).and
          (PureDelta0.mem 0 1).not
      have hLM : zfNat.{u} L ∈ M := TransitiveModel.trans hW (zfNat_mem_omega L)
      have hD1 := hDRaw.toDefinable1 (M := M) [Uj, zfNat.{u} L] (by simp [Uj, hUjM, hLM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (rndLevel_mem (zfNat_mem_omega L'))
    have hDChar1 : ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' →
        (v ∈ DSet ↔ (∃ s ∈ Uj, dom s = zfNat.{u} L ∧ s ⊆ v) ∧ v ∉ Uj) := fun v hvB hvDom => by
      simp only [DSet, ZFSet.mem_sep, rndLevel, hvB, hvDom, and_self, true_and]
    have hDChar2 : ∀ v : Fin L' → Bool,
        v ∈ rndExtDiffSet Uj L L' ↔ rndOfFinBool.{u} v ∈ DSet := by
      intro v
      have hvL' := rndOfFinBool_mem_rndLevel v
      have hvB := (ZFSet.mem_sep.mp hvL').1
      have hvDom := (ZFSet.mem_sep.mp hvL').2
      rw [hDChar1 _ hvB hvDom]
      unfold rndExtDiffSet
      open Classical in simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      refine and_congr_left fun _ => ⟨fun hR => ⟨restrict (rndOfFinBool.{u} v) (zfNat.{u} L), hR,
        by rw [rndOfFinBool_restrict hLL' v]; exact dom_eq_of_isFunc (rndOfFinBool_isFunc _),
        fun pr hpr => (mem_restrict.mp hpr).1⟩, ?_⟩
      rintro ⟨s, hsUj, hDomS, hsSub⟩
      have hsB : s ∈ rndBinSeqs.{u} := (hUTree j).1 hsUj
      obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hsB
      have hsFunc : ZFSet.IsFunc (zfNat.{u} L) (zfNat.{u} 2) s :=
        (dom_eq_of_isFunc hsF ▸ hDomS) ▸ hsF
      have hvFunc := rndOfFinBool_isFunc v
      have hEq : restrict (rndOfFinBool.{u} v) (zfNat.{u} L) = s := by
        ext pr; simp only [mem_restrict]; constructor
        · rintro ⟨hprV, x, hxL, y, rfl⟩
          obtain ⟨y', hxy', _⟩ := hsFunc.2 x hxL
          have hyEq : y = y' := by
            obtain ⟨z, _, hzu⟩ := hvFunc.2 x ((hSubNat L L').mpr hLL' hxL)
            exact (hzu y hprV).trans (hzu y' (hsSub hxy')).symm
          exact hyEq ▸ hxy'
        · intro hprS
          obtain ⟨x, hxL, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hprS)
          exact ⟨hsSub hprS, x, hxL, y, rfl⟩
      exact hEq ▸ hsUj
    have hB1 := (rnd_inj_bound_iff (M := M) ZFSet.sep_subset hDChar1 c j).symm
    have hB2 := rnd_mul_level_inj_iff hDSetM ZFSet.sep_subset hDChar2 c j
    have hUniqUj : ∀ Uj', ZFSet.pair (zfNat.{u} j) Uj' ∈ U ↔ Uj' = Uj := fun Uj' => by
      constructor
      · intro h; exact (apply_eq_of_mem (isFunction_of_isFunc hUFunc) h).symm
      · intro h; exact h ▸ hPairUj
    have hEqEx : (∃ Uj' ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair (zfNat.{u} j) Uj' ∈ U ∧
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} L' ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} j ∧
                dom v = zfNat.{u} L' ∧
                ((∃ s ∈ Uj', dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj'))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} j →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} L' →
              ((∃ s ∈ Uj', dom s = zfNat.{u} L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj')) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
        c * 2 ^ j * (rndExtDiffSet Uj L L').card ≤ 2 ^ L' :=
      Iff.trans ⟨fun ⟨Uj', _, hMem, hRest⟩ => (hUniqUj Uj').mp hMem ▸ hRest,
        fun hRest => ⟨Uj, hUjPow, hPairUj, hRest⟩⟩ (Iff.trans hB1 hB2)
    rw [hEqEx, ← rndExtDiffSet_density (hUTree j) hLL']
    have hcRPos : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
    rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
    have hCast : ((c * 2 ^ j * (rndExtDiffSet Uj L L').card : ℕ) : ℝ) ≤ ((2 ^ L' : ℕ) : ℝ) ↔
        c * 2 ^ j * (rndExtDiffSet Uj L L').card ≤ 2 ^ L' := Nat.cast_le
    rw [← hCast]; push_cast; constructor <;> intro h <;> linarith
  unfold rndExhaustionGood
  constructor
  · rintro ⟨hSub, hAll⟩
    refine ⟨(hSubNat j L).mp hSub, fun L' hLL' => (hInnerIff L' hLL').mp
      (hAll (zfNat L') (zfNat_mem_omega L') ((hSubNat L L').mpr hLL'))⟩
  · rintro ⟨hjL, hAll⟩
    refine ⟨(hSubNat j L).mpr hjL, fun L'W hL'W hSub => ?_⟩
    obtain ⟨L', rfl⟩ := mem_omega_iff.mp hL'W
    exact (hInnerIff L' ((hSubNat L L').mp hSub)).mpr (hAll L' ((hSubNat L L').mp hSub))

/-- Helper constructing the definable level sequence `L : ω → ω` in `M` for
`rnd_tree_exhaustion_approx`. -/
private theorem rnd_exhaustion_levels {U : ZFSet.{u}}
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    (M₀ : ℕ) (hM₀ : 0 < M₀) :
    ∃ LFun ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u},
      ∀ j : ℕ, ∃ Lj : ℕ, apply LFun (zfNat.{u} j) = zfNat.{u} Lj ∧ j ≤ Lj ∧
        ∀ L' : ℕ, Lj ≤ L' →
          rndDensity (apply U (zfNat.{u} j)) Lj - rndDensity (apply U (zfNat.{u} j)) L' ≤
            1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hUM, _⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  let c : ℕ := 4 * M₀
  have hcPos : 0 < c := by omega
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  have hCProdM : CProd ∈ M := TransitiveModel.prod_mem hcM hB
  have hZProdM : ZProd ∈ M := TransitiveModel.prod_mem hCProdM hB
  have hFInjSetM : FInjSet ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hZProdM hB)
  have hD : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      (∃ s ∈ τ 9, dom s = τ 8 ∧ s ⊆ τ 0) ∧ ¬ (τ 0 ∈ τ 9)) :=
    (PureDelta0.bex 9 ((rnd_pureDelta0_domEq 0 9).and (PureDelta0.subset 0 1))).and
      (PureDelta0.mem 0 9).not
  have hInjP := rnd_pureDelta0_inj_bound hD
  let sh : ℕ → ℕ := fun i => match i with
    | 0 => 1 | 1 => 3 | 2 => 5 | 3 => 6 | 4 => 7 | 5 => 8 | 6 => 9 | 7 => 2 | _ => 0
  have hGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ⊆ ρ 0 ∧ ∀ L' ∈ ρ 2, ρ 0 ⊆ L' →
        ∃ Uj ∈ ρ 9, ZFSet.pair (ρ 1) Uj ∈ ρ 8 ∧
          ∃ f ∈ ρ 7,
            (∀ pr ∈ f, ∃ z ∈ ρ 6, ∃ w ∈ ρ 4, pr = ZFSet.pair z w ∧ dom w = L' ∧
              ∃ a ∈ ρ 3, ∃ u ∈ ρ 4, ∃ q ∈ ρ 5, ∃ v ∈ ρ 4,
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = ρ 1 ∧ dom v = L' ∧
                ((∃ s ∈ Uj, dom s = ρ 0 ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
            (∀ a ∈ ρ 3, ∀ u ∈ ρ 4, dom u = ρ 1 → ∀ q ∈ ρ 5, q = ZFSet.pair a u →
              ∀ v ∈ ρ 4, dom v = L' → ((∃ s ∈ Uj, dom s = ρ 0 ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
              ∃ z ∈ ρ 6, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 4, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ρ 6, ∀ w₁ ∈ ρ 4, ∀ w₂ ∈ ρ 4,
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ρ 6, ∀ z₂ ∈ ρ 6, ∀ w ∈ ρ 4,
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) :=
    (PureDelta0.subset 1 0).and
      (PureDelta0.ball 2 ((PureDelta0.subset 1 0).imp
        (PureDelta0.bex 10 ((PureDelta0.pair_mem 3 0 10).and (hInjP.reindex sh)))))
  let LFun := ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u}, ∃ L ∈ ZFSet.omega.{u},
    pr = ZFSet.pair j L ∧ rndExhaustionGood M U c j L ∧
    ∀ L₀ ∈ L, ¬ rndExhaustionGood M U c j L₀) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hLFunM : LFun ∈ M := by
    let shG1 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | 7 => 8 | 8 => 9 | _ => 10
    let shG2 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9 | 8 => 10 | _ => 11
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j ∈ ρ 1, ∃ L ∈ ρ 1, ρ 0 = ZFSet.pair j L ∧
          (j ⊆ L ∧ ∀ L' ∈ ρ 1, L ⊆ L' →
            ∃ Uj ∈ ρ 8, ZFSet.pair j Uj ∈ ρ 7 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = L' ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = j ∧ dom v = L' ∧
                    ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = j → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = L' → ((∃ s ∈ Uj, dom s = L ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ∧
          ∀ L₀ ∈ L, ¬ (j ⊆ L₀ ∧ ∀ L' ∈ ρ 1, L₀ ⊆ L' →
            ∃ Uj ∈ ρ 8, ZFSet.pair j Uj ∈ ρ 7 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = L' ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = j ∧ dom v = L' ∧
                    ((∃ s ∈ Uj, dom s = L₀ ∧ s ⊆ v) ∧ ¬ (v ∈ Uj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = j → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = L' → ((∃ s ∈ Uj, dom s = L₀ ∧ s ⊆ v) ∧ ¬ (v ∈ Uj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((hGoodRaw.reindex shG1).and (PureDelta0.ball 0 (hGoodRaw.reindex shG2).not))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, zfNat.{u} c, rndBinSeqs, CProd, ZProd, FInjSet, U,
        TransitiveModel.powersetIn M rndBinSeqs.{u}]
      (by simp [hW, hcM, hB, hCProdM, hZProdM, hFInjSetM, hUM, hPowBM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [rndExhaustionGood, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) (TransitiveModel.prod_mem hW hW)
  have hExGood : ∀ j : ℕ, ∃ L : ℕ,
      rndExhaustionGood M U c (zfNat.{u} j) (zfNat.{u} L) := fun j => by
    have hcRPos : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
    obtain ⟨L₀, hL₀⟩ := exists_rndDensity_lt
      (show rndMeas (apply U (zfNat.{u} j)) <
          rndMeas (apply U (zfNat.{u} j)) + 1 / ((c : ℝ) * (2 : ℝ) ^ j) by
        have : (0 : ℝ) < 1 / ((c : ℝ) * (2 : ℝ) ^ j) := by positivity
        linarith)
    refine ⟨max j L₀, (rnd_exhaustion_good_iff hUFuns hUTree hcPos j (max j L₀)).mpr
      ⟨le_max_left _ _, fun L' _ => ?_⟩⟩
    have h1 := rndDensity_antitone (hUTree j) (le_max_right j L₀)
    have h2 := rndMeas_le_density (apply U (zfNat.{u} j)) L'
    linarith
  have hLFunFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} LFun := by
    refine ⟨ZFSet.sep_subset, fun jW hjW => ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjW
    let Lmin : ℕ := open Classical in Nat.find (hExGood j)
    have hMinSpec : rndExhaustionGood M U c (zfNat.{u} j) (zfNat.{u} Lmin) :=
      open Classical in Nat.find_spec (hExGood j)
    have hMinLe : ∀ L₀ ∈ zfNat.{u} Lmin,
        ¬ rndExhaustionGood M U c (zfNat.{u} j) L₀ := fun L₀ hL₀ => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega Lmin) hL₀)
      open Classical in exact Nat.find_min (hExGood j) (zfNat_mem_iff.mp hL₀)
    refine ⟨zfNat Lmin, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hjW, zfNat_mem_omega Lmin⟩,
      zfNat j, hjW, zfNat Lmin, zfNat_mem_omega Lmin, rfl, hMinSpec, hMinLe⟩, fun L' hL' => ?_⟩
    obtain ⟨_, j', _, L'', hL''W, hp, hG', hNo'⟩ := ZFSet.mem_sep.mp hL'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hL''W
    rcases lt_trichotomy r Lmin with hlt | rfl | hgt
    · exact (hMinLe (zfNat r) (zfNat_mem_iff.mpr hlt) hG').elim
    · rfl
    · exact (hNo' (zfNat Lmin) (zfNat_mem_iff.mpr hgt) hMinSpec).elim
  refine ⟨LFun, (TransitiveModel.mem_funsIn hW hW).mpr ⟨hLFunM, hLFunFunc⟩, fun j => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hLFunFunc)
    ((dom_eq_of_isFunc hLFunFunc).symm ▸ zfNat_mem_omega j)
  obtain ⟨_, j', _, L', hL'W, hp, hGood, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hjeq, hLeq⟩ := ZFSet.pair_inj.mp hp
  subst hjeq
  obtain ⟨Lj, rfl⟩ := mem_omega_iff.mp hL'W
  obtain ⟨hjL, hDiff⟩ := (rnd_exhaustion_good_iff hUFuns hUTree hcPos j Lj).mp hGood
  refine ⟨Lj, hLeq, hjL, fun L' hLL' => ?_⟩
  simpa only [c, Nat.cast_mul, Nat.cast_ofNat] using hDiff L' hLL'

/-- Complement tree `R₀` constructed from `S₀`, `U`, and `LFun`: retains all `s ∈ S₀` whose
prefixes at every `LFun(j) ≤ dom s` avoid `U(j)`. -/
private def rndExhaustionCompl (M : Set ZFSet.{u}) [TransitiveModel M]
    (S₀ U LFun : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ j ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u},
    ZFSet.pair j L ∈ LFun → L ⊆ dom s →
    ∀ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair j Uj ∈ U →
    ¬ ∃ r ∈ Uj, dom r = L ∧ r ⊆ s) S₀

private theorem rndExhaustionCompl_mem_and_tree {S₀ U LFun : ZFSet.{u}}
    (hS₀M : S₀ ∈ M) (hS₀Tree : rndIsTree S₀) (hUM : U ∈ M) (hLFunM : LFun ∈ M) :
    rndExhaustionCompl M S₀ U LFun ∈ M ∧ rndIsTree (rndExhaustionCompl M S₀ U LFun) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M :=
    TransitiveModel.powersetIn_mem rndBinSeqs_mem
  have hR₀M : rndExhaustionCompl M S₀ U LFun ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ j ∈ ρ 1, ∀ L ∈ ρ 1, ZFSet.pair j L ∈ ρ 2 → (∀ i ∈ L, i ∈ dom (ρ 0)) →
          ∀ Uj ∈ ρ 3, ZFSet.pair j Uj ∈ ρ 4 → ¬ ∃ r ∈ Uj, dom r = L ∧ r ⊆ ρ 0) :=
      PureDelta0.ball 1 (PureDelta0.ball 2
        ((PureDelta0.pair_mem 1 0 4).imp
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 3)).imp
            (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 7).imp
              (PureDelta0.bex 0 ((rnd_pureDelta0_domEq 0 2).and (PureDelta0.subset 0 4))).not)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, LFun, TransitiveModel.powersetIn M rndBinSeqs.{u}, U]
      (by simp [hW, hLFunM, hPowBM, hUM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      rfl) hS₀M
  refine ⟨hR₀M, fun s hs => hS₀Tree.1 (ZFSet.mem_sep.mp hs).1, fun s hs m hm hSub => ?_⟩
  obtain ⟨hsS₀, hsCond⟩ := ZFSet.mem_sep.mp hs
  refine ZFSet.mem_sep.mpr ⟨hS₀Tree.2 s hsS₀ m hm hSub,
    fun j hj L hL hjL hLSub Uj hUj hjUj hEx => ?_⟩
  have hDomRes : dom (restrict s m) = m := by
    ext x; simp only [mem_dom, mem_restrict]; constructor
    · rintro ⟨y, _, x', hx', _, hp⟩; exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
    · intro hx; obtain ⟨y, hxy⟩ := mem_dom.mp (hSub hx); exact ⟨y, hxy, x, hx, y, rfl⟩
  obtain ⟨r, hrUj, hrDom, hrSub⟩ := hEx
  exact hsCond j hj L hL hjL (fun x hx => hSub (hDomRes ▸ hLSub hx)) Uj hUj hjUj
    ⟨r, hrUj, hrDom, fun pr hpr => (mem_restrict.mp (hrSub hpr)).1⟩

/-- Density lower bound on `rndExhaustionCompl M S₀ U LFun` under the contradiction hypothesis
`∀ j, rndMeas (U j) ≤ rndMeas S₀ - ε`. -/
private theorem rnd_exhaustion_compl_density {S₀ U LFun : ZFSet.{u}} {M₀ : ℕ} {ε : ℝ}
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    (hUMono : ∀ j : ℕ, apply U (zfNat.{u} j) ⊆ apply U (zfNat.{u} (j + 1)))
    (hLFunFuns : LFun ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (LOf : ℕ → ℕ) (hLApp : ∀ j : ℕ, apply LFun (zfNat.{u} j) = zfNat.{u} (LOf j))
    (hLGe : ∀ j : ℕ, j ≤ LOf j)
    (hLDiff : ∀ j L' : ℕ, LOf j ≤ L' →
      rndDensity (apply U (zfNat.{u} j)) (LOf j) - rndDensity (apply U (zfNat.{u} j)) L' ≤
        1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j))
    (hM₀Pos : 0 < M₀) (hInvLt : (1 : ℝ) / (M₀ : ℝ) < ε / 2)
    (hNo : ∀ j : ℕ, rndMeas (apply U (zfNat.{u} j)) ≤ rndMeas S₀ - ε) (N : ℕ) :
    ε / 2 ≤ rndDensity (rndExhaustionCompl M S₀ U LFun) N := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M :=
    TransitiveModel.powersetIn_mem rndBinSeqs_mem
  obtain ⟨_, hUFunc⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  obtain ⟨_, hLFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hLFunFuns
  have hUMonoLe : ∀ {a b : ℕ}, a ≤ b → apply U (zfNat.{u} a) ⊆ apply U (zfNat.{u} b) := by
    intro a b hab
    induction b with
    | zero =>
      have ha0 : a = 0 := by omega
      subst ha0; exact fun _ h => h
    | succ k ih =>
      rcases eq_or_lt_of_le hab with rfl | hlt
      · exact fun _ h => h
      · exact fun x hx => hUMono k (ih (by omega) hx)
  let R₀ := rndExhaustionCompl M S₀ U LFun
  let Act : Finset (Fin (N + 1)) := Finset.univ.filter fun j => LOf j.val ≤ N
  by_cases hAct : Act.Nonempty
  · let jMax : Fin (N + 1) := Act.max' hAct
    have hjMaxLe : LOf jMax.val ≤ N := (Finset.mem_filter.mp (Finset.max'_mem Act hAct)).2
    have hComplSub : rndLevelSet S₀ N \ rndLevelSet R₀ N ⊆
        rndLevelSet (apply U (zfNat.{u} jMax.val)) N ∪
        Act.biUnion (fun j => rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N) := by
      intro v hv
      obtain ⟨hvS₀, hvNotR₀⟩ := Finset.mem_sdiff.mp hv
      have hvS₀' := mem_rndLevelSet.mp hvS₀
      have hvNotR₀' : rndOfFinBool.{u} v ∉ R₀ := fun h => hvNotR₀ (mem_rndLevelSet.mpr h)
      have hNotCond : ¬ (∀ j ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u},
          ZFSet.pair j L ∈ LFun → L ⊆ dom (rndOfFinBool.{u} v) →
          ∀ Uj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair j Uj ∈ U →
          ¬ ∃ r ∈ Uj, dom r = L ∧ r ⊆ rndOfFinBool.{u} v) :=
        fun h => hvNotR₀' (ZFSet.mem_sep.mpr ⟨hvS₀', h⟩)
      push Not at hNotCond
      obtain ⟨jW, hjW, LW, hLW, hjL, hLSub, Uj, _, hjUj, r, hrUj, hrDom, hrSub⟩ := hNotCond
      obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hjW
      have hLEq : LW = zfNat.{u} (LOf jv) :=
        (apply_eq_of_mem (isFunction_of_isFunc hLFunFunc) hjL).symm.trans (hLApp jv)
      subst hLEq
      have hUjEq : Uj = apply U (zfNat.{u} jv) :=
        (apply_eq_of_mem (isFunction_of_isFunc hUFunc) hjUj).symm
      subst hUjEq
      have hLOfLeN : LOf jv ≤ N := by
        rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)] at hLSub
        by_contra hgt
        exact ZFSet.mem_irrefl (zfNat N) (hLSub (zfNat_mem_iff.mpr (by omega)))
      have hjvLt : jv < N + 1 := by have := hLGe jv; omega
      let jf : Fin (N + 1) := ⟨jv, hjvLt⟩
      have hjfAct : jf ∈ Act := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hLOfLeN⟩
      have hjfLeMax : jv ≤ jMax.val := Finset.le_max' Act jf hjfAct
      have hResEq : restrict (rndOfFinBool.{u} v) (zfNat.{u} (LOf jv)) = r := by
        obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp ((hUTree jv).1 hrUj)
        have hrFunc : ZFSet.IsFunc (zfNat.{u} (LOf jv)) (zfNat.{u} 2) r :=
          (dom_eq_of_isFunc hrF ▸ hrDom) ▸ hrF
        have hvFunc := rndOfFinBool_isFunc v
        ext pr; simp only [mem_restrict]; constructor
        · rintro ⟨hprV, x, hxL, y, rfl⟩
          obtain ⟨y', hxy', _⟩ := hrFunc.2 x hxL
          have hyEq : y = y' := by
            obtain ⟨z, _, hzu⟩ := hvFunc.2 x (dom_eq_of_isFunc hvFunc ▸ hLSub hxL)
            exact (hzu y hprV).trans (hzu y' (hrSub hxy')).symm
          exact hyEq ▸ hxy'
        · intro hprR
          obtain ⟨x, hxL, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrFunc.1 hprR)
          exact ⟨hrSub hprR, x, hxL, y, rfl⟩
      by_cases hvInU : rndOfFinBool.{u} v ∈ apply U (zfNat.{u} jv)
      · exact Finset.mem_union_left _ (mem_rndLevelSet.mpr (hUMonoLe hjfLeMax hvInU))
      · refine Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨jf, hjfAct, ?_⟩)
        unfold rndExtDiffSet
        open Classical in
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ v, hResEq.symm ▸ hrUj, hvInU⟩
    have hSubR : rndLevelSet R₀ N ⊆ rndLevelSet S₀ N := fun v hv =>
      mem_rndLevelSet.mpr (ZFSet.mem_sep.mp (mem_rndLevelSet.mp hv)).1
    have hCardBound : (rndLevelSet S₀ N).card ≤ (rndLevelSet R₀ N).card +
        (rndLevelSet (apply U (zfNat.{u} jMax.val)) N).card +
        ∑ j ∈ Act, (rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card := by
      have h1 := Finset.card_sdiff_add_card_eq_card hSubR
      have h2 := Finset.card_le_card hComplSub
      have h3 := Finset.card_union_le (rndLevelSet (apply U (zfNat.{u} jMax.val)) N)
        (Act.biUnion (fun j => rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N))
      have h4 : (Act.biUnion (fun j =>
          rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N)).card ≤
          ∑ j ∈ Act, (rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card :=
        Finset.card_biUnion_le
      omega
    have h2Pos : (0 : ℝ) < (2 : ℝ) ^ N := by positivity
    have hCast : ((rndLevelSet S₀ N).card : ℝ) ≤ ((rndLevelSet R₀ N).card : ℝ) +
        ((rndLevelSet (apply U (zfNat.{u} jMax.val)) N).card : ℝ) +
        ∑ j ∈ Act, ((rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card : ℝ) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hCardBound
      push_cast at hC; exact hC
    have hDiv := div_le_div_of_nonneg_right hCast h2Pos.le
    rw [add_div, add_div, Finset.sum_div] at hDiv
    have hSumDiff : ∑ j ∈ Act,
          ((rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card : ℝ) / (2 : ℝ) ^ N ≤
        1 / (2 * (M₀ : ℝ)) := by
      calc ∑ j ∈ Act,
            ((rndExtDiffSet (apply U (zfNat.{u} j.val)) (LOf j.val) N).card : ℝ) / (2 : ℝ) ^ N
          = ∑ j ∈ Act, (rndDensity (apply U (zfNat.{u} j.val)) (LOf j.val) -
              rndDensity (apply U (zfNat.{u} j.val)) N) := by
            refine Finset.sum_congr rfl fun j hj =>
              rndExtDiffSet_density (hUTree j.val) (Finset.mem_filter.mp hj).2
        _ ≤ ∑ j ∈ Act, 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j.val) :=
            Finset.sum_le_sum fun j hj => hLDiff j.val N (Finset.mem_filter.mp hj).2
        _ ≤ ∑ j : Fin (N + 1), 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j.val) :=
            Finset.sum_le_univ_sum_of_nonneg fun j => by positivity
        _ = (1 / (4 * (M₀ : ℝ))) * ∑ j ∈ Finset.range (N + 1), (1 : ℝ) / (2 : ℝ) ^ j := by
            rw [Fin.sum_univ_eq_sum_range (fun j => 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j)),
              Finset.mul_sum]
            refine Finset.sum_congr rfl fun j _ => by ring
        _ ≤ (1 / (4 * (M₀ : ℝ))) * 2 := by
            exact mul_le_mul_of_nonneg_left (rnd_geom_sum_lt_two (N + 1)).le (by positivity)
        _ = 1 / (2 * (M₀ : ℝ)) := by ring
    have hUJM : rndDensity (apply U (zfNat.{u} jMax.val)) N ≤
        rndMeas (apply U (zfNat.{u} jMax.val)) + 1 / (4 * (M₀ : ℝ)) := by
      have hM : rndDensity (apply U (zfNat.{u} jMax.val)) (LOf jMax.val) -
          rndMeas (apply U (zfNat.{u} jMax.val)) ≤
            1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) := by
        have hInf : rndDensity (apply U (zfNat.{u} jMax.val)) (LOf jMax.val) -
            1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) ≤
              rndMeas (apply U (zfNat.{u} jMax.val)) := by
          refine le_rndMeas_iff.mpr fun L' => ?_
          by_cases hle : LOf jMax.val ≤ L'
          · linarith only [hLDiff jMax.val L' hle]
          · have hAnt := rndDensity_antitone (hUTree jMax.val) (show L' ≤ LOf jMax.val by omega)
            have hPos : (0 : ℝ) < 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) := by positivity
            linarith only [hAnt, hPos]
        linarith only [hInf]
      have hAnt := rndDensity_antitone (hUTree jMax.val) hjMaxLe
      have h2Ge1 : (1 : ℝ) ≤ (2 : ℝ) ^ jMax.val := one_le_pow₀ (by norm_num)
      have hFrac : 1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ jMax.val) ≤ 1 / (4 * (M₀ : ℝ)) := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith only [h2Ge1, show (0 : ℝ) < 4 * (M₀ : ℝ) by positivity]
      linarith only [hAnt, hM, hFrac]
    have hS₀Le := rndMeas_le_density S₀ N
    have hNoMax := hNo jMax.val
    have hDensEq : rndDensity S₀ N ≤ rndDensity R₀ N +
        rndDensity (apply U (zfNat.{u} jMax.val)) N + 1 / (2 * (M₀ : ℝ)) := by
      unfold rndDensity
      linarith only [hDiv, hSumDiff]
    have hSumFrac : 1 / (2 * (M₀ : ℝ)) + 1 / (4 * (M₀ : ℝ)) ≤ 1 / (M₀ : ℝ) := by
      have hM₀R : (0 : ℝ) < (M₀ : ℝ) := by exact_mod_cast hM₀Pos
      have hFracEq : 1 / (M₀ : ℝ) - (1 / (2 * (M₀ : ℝ)) + 1 / (4 * (M₀ : ℝ))) =
          1 / (4 * (M₀ : ℝ)) := by
        field_simp; ring
      have hFracPos : (0 : ℝ) < 1 / (4 * (M₀ : ℝ)) := by positivity
      linarith only [hFracEq, hFracPos]
    linarith only [hS₀Le, hNoMax, hDensEq, hUJM, hSumFrac, hInvLt]
  · have hEq : rndLevelSet R₀ N = rndLevelSet S₀ N := by
      ext v; simp only [mem_rndLevelSet]; constructor
      · intro h; exact (ZFSet.mem_sep.mp h).1
      · intro hvS₀
        refine ZFSet.mem_sep.mpr ⟨hvS₀, fun jW hjW LW _ hjL hLSub _ _ _ _ => ?_⟩
        obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hjW
        have hLEq : LW = zfNat.{u} (LOf jv) :=
          (apply_eq_of_mem (isFunction_of_isFunc hLFunFunc) hjL).symm.trans (hLApp jv)
        subst hLEq
        rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)] at hLSub
        have hLOfLeN : LOf jv ≤ N := by
          by_contra hgt
          exact ZFSet.mem_irrefl (zfNat N) (hLSub (zfNat_mem_iff.mpr (by omega)))
        have hjvLt : jv < N + 1 := by have := hLGe jv; omega
        exact hAct ⟨⟨jv, hjvLt⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hLOfLeN⟩⟩
    have hD : rndDensity R₀ N = rndDensity S₀ N := by unfold rndDensity; rw [hEq]
    have hU0 := rndMeas_nonneg (apply U (zfNat.{u} 0))
    have hNo0 := hNo 0
    have hεPos : 0 < ε := by
      have : (0 : ℝ) < 1 / (M₀ : ℝ) := by positivity
      linarith only [this, hInvLt]
    change ε / 2 ≤ rndDensity R₀ N
    linarith only [rndMeas_le_density S₀ N, hD, hU0, hNo0, hεPos]

/-- **Tree exhaustion measure approximation inside `M`**: if `U : ω → 𝒫^M(rndBinSeqs)` is an
increasing sequence of subtrees of a pruned tree `S₀ ∈ M` meeting every positive-measure pruned
subtree `R ⊆ S₀` in `M`, then `sup_j rndMeas (U j) = rndMeas S₀`. -/
private theorem rnd_tree_exhaustion_approx {S₀ U : ZFSet.{u}}
    (hS₀M : S₀ ∈ M) (hS₀Pr : rndIsPrunedTree S₀)
    (hUFuns : U ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ j : ℕ, rndIsTree (apply U (zfNat.{u} j)))
    (hUMono : ∀ j : ℕ, apply U (zfNat.{u} j) ⊆ apply U (zfNat.{u} (j + 1)))
    (hDense : ∀ R ∈ M, rndIsPrunedTree R → R ⊆ S₀ → 0 < rndMeas R →
      ∃ j : ℕ, 0 < rndMeas (R ∩ apply U (zfNat.{u} j)))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply U (zfNat.{u} j)) := by
  by_contra hNo; push Not at hNo
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hUM, hUFunc⟩ := (TransitiveModel.mem_funsIn hW hPowBM).mp hUFuns
  obtain ⟨M₀, hM₀Gt⟩ := exists_nat_gt (2 / ε)
  have hM₀Pos : 0 < M₀ := by
    by_contra h0
    have hM0 : M₀ = 0 := by omega
    rw [hM0] at hM₀Gt
    have : (0 : ℝ) < 2 / ε := by positivity
    linarith
  have hInvLt : (1 : ℝ) / (M₀ : ℝ) < ε / 2 := by
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    have h1 := (div_lt_iff₀ hε).mp hM₀Gt
    linarith
  obtain ⟨LFun, hLFunFuns, hLSpec⟩ := rnd_exhaustion_levels hUFuns hUTree M₀ hM₀Pos
  obtain ⟨hLFunM, hLFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hLFunFuns
  let LOf (j : ℕ) : ℕ := Classical.choose (hLSpec j)
  have hLApp : ∀ j : ℕ, apply LFun (zfNat.{u} j) = zfNat.{u} (LOf j) :=
    fun j => (Classical.choose_spec (hLSpec j)).1
  have hLGe : ∀ j : ℕ, j ≤ LOf j := fun j => (Classical.choose_spec (hLSpec j)).2.1
  have hLDiff : ∀ j L' : ℕ, LOf j ≤ L' →
      rndDensity (apply U (zfNat.{u} j)) (LOf j) - rndDensity (apply U (zfNat.{u} j)) L' ≤
        1 / ((4 * (M₀ : ℝ)) * (2 : ℝ) ^ j) :=
    fun j => (Classical.choose_spec (hLSpec j)).2.2
  let R₀ := rndExhaustionCompl M S₀ U LFun
  obtain ⟨hR₀M, hR₀Tree⟩ := rndExhaustionCompl_mem_and_tree hS₀M hS₀Pr.1 hUM hLFunM
  have hR₀Dens : ∀ N : ℕ, ε / 2 ≤ rndDensity R₀ N :=
    rnd_exhaustion_compl_density hUFuns hUTree hUMono hLFunFuns LOf hLApp hLGe hLDiff
      hM₀Pos hInvLt hNo
  -- Prune `R₀`: get a positive-measure pruned subtree `R ⊆ S₀` in `M`, contradicting `hDense`.
  let R := rndPrune R₀
  have hRM : R ∈ M := rndPrune_mem hR₀M
  have hR₀Pos : 0 < rndMeas R₀ := lt_of_lt_of_le (by linarith) (le_rndMeas_iff.mpr hR₀Dens)
  have hRPr : rndIsPrunedTree R := rndPrune_isPrunedTree_of_pos hR₀Tree hR₀Pos
  have hRSub : R ⊆ S₀ := fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).1
  have hRPos : 0 < rndMeas R := by rw [rndMeas_rndPrune hR₀Tree]; exact hR₀Pos
  obtain ⟨j, hjPos⟩ := hDense R hRM hRPr hRSub hRPos
  have hEmpty : rndLevelSet (R ∩ apply U (zfNat.{u} j)) (LOf j) = ∅ := by
    rw [Finset.eq_empty_iff_forall_notMem]
    intro v hv
    obtain ⟨hvR, hvUj⟩ := ZFSet.mem_inter.mp (mem_rndLevelSet.mp hv)
    have hvR₀ : rndOfFinBool.{u} v ∈ R₀ := ZFSet.sep_subset hvR
    have hCond := (ZFSet.mem_sep.mp hvR₀).2
    have hjL : ZFSet.pair (zfNat.{u} j) (zfNat.{u} (LOf j)) ∈ LFun :=
      hLApp j ▸ pair_apply_mem (isFunction_of_isFunc hLFunFunc)
        ((dom_eq_of_isFunc hLFunFunc).symm ▸ zfNat_mem_omega j)
    have hUjPow : apply U (zfNat.{u} j) ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      apply_mem_codomain hUFunc (zfNat_mem_omega j)
    have hjUj : ZFSet.pair (zfNat.{u} j) (apply U (zfNat.{u} j)) ∈ U :=
      pair_apply_mem (isFunction_of_isFunc hUFunc)
        ((dom_eq_of_isFunc hUFunc).symm ▸ zfNat_mem_omega j)
    have hDomV : dom (rndOfFinBool.{u} v) = zfNat.{u} (LOf j) :=
      dom_eq_of_isFunc (rndOfFinBool_isFunc v)
    exact hCond (zfNat j) (zfNat_mem_omega j) (zfNat (LOf j)) (zfNat_mem_omega (LOf j))
      hjL (hDomV ▸ fun _ h => h) (apply U (zfNat.{u} j)) hUjPow hjUj
      ⟨rndOfFinBool.{u} v, hvUj, hDomV, fun _ h => h⟩
  have hZero : rndDensity (R ∩ apply U (zfNat.{u} j)) (LOf j) = 0 := by
    unfold rndDensity; rw [hEmpty]; simp
  linarith [rndMeas_le_density (R ∩ apply U (zfNat.{u} j)) (LOf j)]

/-- **Finite-union compatibility**: if `u ≤ (e, Q)` in `randomPoset M κ` and `Q` is covered by a
finite union of pullbacks `rndPullbackTree (e_i) e (T_i)` (`i : Fin k`) of conditions
`p_i = (e_i, T_i) ∈ P` with `ran e_i ⊆ ran e`, then `u` is compatible with some `p_i`. -/
private theorem rnd_finite_union_compat {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {e Q u : ZFSet.{u}} {k : ℕ} {ei Ti : Fin k → ZFSet.{u}}
    (heQ : ZFSet.pair e Q ∈ (randomPoset M κ hκM hωκ).P)
    (huLe : (randomPoset M κ hκM hωκ).Le u (ZFSet.pair e Q))
    (hpiP : ∀ i : Fin k, ZFSet.pair (ei i) (Ti i) ∈ (randomPoset M κ hκM hωκ).P)
    (hpiRan : ∀ i : Fin k, ran (ei i) ⊆ ran e)
    (hQCov : ∀ s ∈ Q, ∃ i : Fin k, s ∈ rndPullbackTree (ei i) e (Ti i)) :
    ∃ i : Fin k, (randomPoset M κ hκM hωκ).Compat u (ZFSet.pair (ei i) (Ti i)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have huP : u ∈ (randomPoset M κ hκM hωκ).P := (ZFSet.pair_mem_prod.mp
    ((randomPoset M κ hκM hωκ).le_subset huLe)).1
  obtain ⟨eu, heuF, Tu, _, rfl, heuInj, _, hTuPr, hTuPos⟩ := (mem_randomPoset_P hκM hωκ).mp huP
  obtain ⟨_, _, _, _, hEqE, heInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp heQ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqE
  obtain ⟨_, _, hRanEU, hTuSub⟩ := (randomPoset_le_iff hκM hωκ).mp huLe
  have hpiProps : ∀ i : Fin k, IsInjection ZFSet.omega.{u} κ (ei i) ∧ rndIsPrunedTree (Ti i) := by
    intro i
    obtain ⟨_, _, _, _, hEq, hInj, _, hPr, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hpiP i)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨hInj, hPr⟩
  by_contra hNo; push Not at hNo
  let R : Fin k → ZFSet.{u} := fun i => rndPullbackTree (ei i) eu (Ti i)
  have hRZero : ∀ i : Fin k, rndMeas (Tu ∩ R i) = 0 := fun i => by
    have hNotPos : ¬ 0 < rndMeas (rndPullbackTree eu eu Tu ∩ R i) := fun hPos =>
      hNo i ((randomPoset_compat_iff hκM hωκ huP (hpiP i) heuF heuInj
        (fun _ h => h) (fun x hx => hRanEU (hpiRan i hx))).mpr hPos)
    rw [rndPullbackTree_self heuInj hTuPr] at hNotPos
    exact le_antisymm (not_lt.mp hNotPos) (rndMeas_nonneg _)
  let ε : ℝ := rndMeas Tu / ((k : ℝ) + 1)
  have hεPos : 0 < ε := by positivity
  have hSmall : ∀ i : Fin k, ∃ M : ℕ, rndDensity (Tu ∩ R i) M < ε := fun i =>
    exists_rndDensity_lt (by rw [hRZero i]; exact hεPos)
  let M : ℕ := Finset.univ.sup fun i => Classical.choose (hSmall i)
  have hInterTree : ∀ i : Fin k, rndIsTree (Tu ∩ R i) := fun i =>
    let hRPr := rndPullbackTree_isPrunedTree (hpiProps i).1 heuInj (hpiProps i).2
    ⟨fun s hs => hTuPr.1.1 (ZFSet.mem_inter.mp hs).1,
     fun s hs m hm hSub => ZFSet.mem_inter.mpr
       ⟨hTuPr.1.2 s (ZFSet.mem_inter.mp hs).1 m hm hSub,
        hRPr.1.2 s (ZFSet.mem_inter.mp hs).2 m hm hSub⟩⟩
  have hSumLt : ∑ i : Fin k, rndDensity (Tu ∩ R i) M < rndDensity Tu M := by
    have h1 : ∑ i : Fin k, rndDensity (Tu ∩ R i) M ≤ (k : ℝ) * ε := by
      calc ∑ i : Fin k, rndDensity (Tu ∩ R i) M
          ≤ ∑ _i : Fin k, ε := Finset.sum_le_sum fun i _ =>
            le_of_lt (lt_of_le_of_lt
              (rndDensity_antitone (hInterTree i) (Finset.le_sup (Finset.mem_univ i)))
              (Classical.choose_spec (hSmall i)))
        _ = (k : ℝ) * ε := by rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul]
    have h2 : (k : ℝ) * ε < rndMeas Tu := by
      have : rndMeas Tu - (k : ℝ) * ε = rndMeas Tu / ((k : ℝ) + 1) := by
        unfold ε; field_simp; ring
      linarith
    linarith [rndMeas_le_density Tu M]
  -- Pick `w ∈ rndLevelSet Tu M` outside `⋃_i rndLevelSet (R i) M`.
  have hExW : ∃ w ∈ rndLevelSet Tu M, ∀ i : Fin k, w ∉ rndLevelSet (R i) M := by
    by_contra hAll; push Not at hAll
    have hSub : rndLevelSet Tu M ⊆
        Finset.univ.biUnion fun i : Fin k => rndLevelSet (Tu ∩ R i) M := by
      intro w hw
      obtain ⟨i, hi⟩ := hAll w hw
      exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i,
        mem_rndLevelSet.mpr (ZFSet.mem_inter.mpr ⟨mem_rndLevelSet.mp hw, mem_rndLevelSet.mp hi⟩)⟩
    have hCard : (rndLevelSet Tu M).card ≤ ∑ i : Fin k, (rndLevelSet (Tu ∩ R i) M).card :=
      le_trans (Finset.card_le_card hSub) Finset.card_biUnion_le
    have hCast : ((rndLevelSet Tu M).card : ℝ) ≤
        ∑ i : Fin k, ((rndLevelSet (Tu ∩ R i) M).card : ℝ) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hCard
      push_cast at hC; exact hC
    have hDiv := div_le_div_of_nonneg_right hCast (show (0 : ℝ) ≤ (2 : ℝ) ^ M by positivity)
    rw [Finset.sum_div] at hDiv
    change rndDensity Tu M ≤ ∑ i : Fin k, rndDensity (Tu ∩ R i) M at hDiv
    linarith
  obtain ⟨w, hwTu, hwNotR⟩ := hExW
  have htTu : rndOfFinBool.{u} w ∈ Tu := mem_rndLevelSet.mp hwTu
  have hFail : ∀ i : Fin k, ∃ Li : ℕ, ∀ s ∈ Ti i, dom s = zfNat.{u} Li →
      ¬ (∀ j ∈ dom (rndOfFinBool.{u} w), ∀ a ∈ zfNat.{u} Li, ∀ x ∈ ran (ei i),
          ZFSet.pair j x ∈ eu → ZFSet.pair a x ∈ ei i →
          ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ rndOfFinBool.{u} w → ZFSet.pair a b ∈ s) := by
    intro i
    by_contra hAll; push Not at hAll
    refine hwNotR i (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr ⟨hTuPr.1.1 htTu, fun lW hlW => ?_⟩))
    obtain ⟨lv, rfl⟩ := mem_omega_iff.mp hlW
    exact hAll lv
  let LOf : Fin k → ℕ := fun i => Classical.choose (hFail i)
  -- Pick `L : ℕ` so `e[L]` covers `ei i [LOf i]` for every `i : Fin k`.
  have hCovL : ∃ L : ℕ, ∀ i : Fin k, ∀ a : Fin (LOf i),
      ∃ idx : Fin L, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} idx.val) := by
    have hEach : ∀ i : Fin k, ∃ L : ℕ, ∀ a : Fin (LOf i),
        ∃ idx : Fin L, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} idx.val) := by
      intro i
      let idxOf (a : Fin (LOf i)) : ℕ := open Classical in
        if h : ∃ l : ℕ, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} l)
        then Classical.choose h + 1 else 0
      refine ⟨Finset.univ.sup idxOf, fun a => ?_⟩
      have hMem : apply (ei i) (zfNat.{u} a.val) ∈ ran e := hpiRan i (mem_ran.mpr
        ⟨zfNat a.val, pair_apply_mem (isFunction_of_isFunc (hpiProps i).1.1)
          ((dom_eq_of_isFunc (hpiProps i).1.1).symm ▸ zfNat_mem_omega a.val)⟩)
      obtain ⟨lW, hlW⟩ := mem_ran.mp hMem
      obtain ⟨lv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heInj.1.1 hlW)).1
      have hEq := (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hlW).symm
      have hex : ∃ l : ℕ, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} l) := ⟨lv, hEq⟩
      have hch : Classical.choose hex = lv := zfNat_injective
        (heInj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
          ((Classical.choose_spec hex).symm.trans hEq))
      have hle : idxOf a ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ a)
      have hidx : idxOf a = lv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
      exact ⟨⟨lv, by omega⟩, hEq⟩
    let Lbig := Finset.univ.sup fun i : Fin k => Classical.choose (hEach i)
    refine ⟨Lbig, fun i a => ?_⟩
    obtain ⟨idx, hEq⟩ := Classical.choose_spec (hEach i) a
    have hle : Classical.choose (hEach i) ≤ Lbig :=
      Finset.le_sup (f := fun i : Fin k => Classical.choose (hEach i)) (Finset.mem_univ i)
    exact ⟨⟨idx.val, lt_of_lt_of_le idx.isLt hle⟩, hEq⟩
  obtain ⟨L, hLCov⟩ := hCovL
  -- Pull back `t = rndOfFinBool w ∈ Tu ⊆ rndPullbackTree e eu Q` to level `L` of `Q`.
  obtain ⟨r, hrQ, hDomR, hAgTR⟩ := (ZFSet.mem_sep.mp (hTuSub htTu)).2 (zfNat L) (zfNat_mem_omega L)
  obtain ⟨i, hrSi⟩ := hQCov r hrQ
  obtain ⟨s, hsTi, hDomS, hAgRS⟩ :=
    (ZFSet.mem_sep.mp hrSi).2 (zfNat (LOf i)) (zfNat_mem_omega (LOf i))
  refine Classical.choose_spec (hFail i) s hsTi hDomS fun j hj a ha x hx hjx hax b hb hjb => ?_
  obtain ⟨av, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (LOf i)) ha)
  have hav : av < LOf i := zfNat_mem_iff.mp ha
  obtain ⟨idx, hIdxEq⟩ := hLCov i ⟨av, hav⟩
  have hxEq : x = apply e (zfNat.{u} idx.val) :=
    (apply_eq_of_mem (isFunction_of_isFunc (hpiProps i).1.1) hax).symm.trans hIdxEq
  have hIdxMem : ZFSet.pair (zfNat.{u} idx.val) x ∈ e := by
    rw [hxEq]
    exact pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega idx.val)
  have hrb : ZFSet.pair (zfNat.{u} idx.val) b ∈ r :=
    hAgTR j hj (zfNat idx.val) (zfNat_mem_iff.mpr idx.isLt) x (mem_ran.mpr ⟨_, hIdxMem⟩)
      hjx hIdxMem b hb hjb
  exact hAgRS (zfNat idx.val) (hDomR ▸ zfNat_mem_iff.mpr idx.isLt) (zfNat av) ha x hx
    hIdxMem hax b hb hrb

/-- Build the pullback map `pullMap : P_all → 𝒫^M(rndBinSeqs)` sending `t = (et, Tt) ∈ P_all`
to `rndPullbackTree et e Tt` inside `M`. -/
private theorem rnd_build_pullMap {κ P_all e : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hPAllM : P_all ∈ M)
    (hPAllSub : P_all ⊆ (randomPoset M κ hκM hωκ).P) (heM : e ∈ M) :
    ∃ pullMap ∈ TransitiveModel.funsIn M P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}),
      ∀ et Tt, ZFSet.pair et Tt ∈ P_all →
        apply pullMap (ZFSet.pair et Tt) = rndPullbackTree et e Tt := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  let pullMap := ZFSet.sep (fun pr => ∃ t ∈ P_all,
    ∃ S ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
    pr = ZFSet.pair t S ∧ ∃ et ∈ ESet, ∃ Tt ∈ TSet, t = ZFSet.pair et Tt ∧
    (∀ s ∈ S, ∀ n ∈ ZFSet.omega.{u}, ∃ r ∈ Tt, dom r = n ∧
      ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ e → ZFSet.pair i x ∈ et →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) ∧
    (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, ∃ r ∈ Tt, dom r = n ∧
      ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ e → ZFSet.pair i x ∈ et →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) → s ∈ S))
    (ZFSet.prod P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hPullMapM : pullMap ∈ M := by
    have hPB : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∀ n ∈ σ 3, ∃ r ∈ σ 1, dom r = n ∧
          ∀ j ∈ dom (σ 0), ∀ i ∈ n, ∀ x ∈ ran (σ 2),
            ZFSet.pair j x ∈ σ 4 → ZFSet.pair i x ∈ σ 2 →
            ∀ b ∈ σ 5, ZFSet.pair j b ∈ σ 0 → ZFSet.pair i b ∈ r) :=
      PureDelta0.ball 3 (PureDelta0.bex 2
        ((rnd_pureDelta0_domEq 0 1).and
          (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 6
            ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 7).imp
              (PureDelta0.ball 10
                ((PureDelta0.pair_mem 3 0 6).imp (PureDelta0.pair_mem 2 0 4))))))))))
    let shPB : ℕ → ℕ := fun i =>
      match i with | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 10 | 4 => 11 | _ => 12
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair t S ∧
          ∃ et ∈ ρ 3, ∃ Tt ∈ ρ 4, t = ZFSet.pair et Tt ∧
          (∀ s ∈ S, ∀ n ∈ ρ 5, ∃ r ∈ Tt, dom r = n ∧
            ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ ρ 6 → ZFSet.pair i x ∈ et →
              ∀ b ∈ ρ 7, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) ∧
          (∀ s ∈ ρ 8, (∀ n ∈ ρ 5, ∃ r ∈ Tt, dom r = n ∧
            ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ ρ 6 → ZFSet.pair i x ∈ et →
              ∀ b ∈ ρ 7, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) → s ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.ball 2 (hPB.reindex shPB)).and
            (PureDelta0.ball 12 ((hPB.reindex shPB).imp (PureDelta0.mem 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [P_all, TransitiveModel.powersetIn M rndBinSeqs.{u}, ESet, TSet, ZFSet.omega.{u},
        e, zfNat.{u} 2, rndBinSeqs.{u}]
      (by simp [hPAllM, hPowBM, hESetM, hTSetM, hW, heM, h2M, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hPAllM hPowBM)
  have hPullMapFunc : ZFSet.IsFunc P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}) pullMap := by
    refine ⟨ZFSet.sep_subset, fun t htA => ?_⟩
    obtain ⟨et, hetF, Tt, hTtP, rfl, _, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hPAllSub htA)
    have hetM : et ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp hetF).1
    have hTtM : Tt ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hTtP).1
    let St := rndPullbackTree et e Tt
    have hStPow : St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨rndPullbackTree_mem hetM heM hTtM, ZFSet.sep_subset⟩
    refine ⟨St, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htA, hStPow⟩,
      _, htA, St, hStPow, rfl, et, hetF, Tt, hTtP, rfl,
      fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB hSpec => ZFSet.mem_sep.mpr ⟨hsB, hSpec⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, _, _, S'', hS''P, hp, et', _, Tt', _, htEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htEq
    have hS''Sub := ((TransitiveModel.mem_powersetIn hB).mp hS''P).2
    exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hS''Sub hs, h1 s hs⟩,
      fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
  refine ⟨pullMap, (TransitiveModel.mem_funsIn hPAllM hPowBM).mpr ⟨hPullMapM, hPullMapFunc⟩,
    fun et Tt htA => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hPullMapFunc)
    ((dom_eq_of_isFunc hPullMapFunc).symm ▸ htA)
  obtain ⟨_, t', _, S, hSP, hp, et', _, Tt', _, htEq, h1, h2⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans htEq)
  have hSSub := ((TransitiveModel.mem_powersetIn hB).mp hSP).2
  rw [hEq2]
  exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hSSub hs, h1 s hs⟩,
    fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩

/-- Merge the supports of a condition `p₀ = (e₀, T₀)` and all conditions appearing in the range
of an antichain map `F : (ω × ω) → antichainsIn M (randomPoset M κ)` into a single countable
enumeration `e : ω ↪ κ` in `M`, together with an injection `g : P_all ↪ ω` and the pullback map
`pullMap : P_all → 𝒫^M(rndBinSeqs)`. -/
private theorem rnd_merge_F_supports {κ F e₀ T₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ))) :
    let poset := randomPoset M κ hκM hωκ
    let P_all := ZFSet.sUnion (ran F)
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e₀ ⊆ ran e ∧
      P_all ∈ M ∧ P_all ⊆ poset.P ∧
      (∃ g ∈ M, IsInjection P_all ZFSet.omega.{u} g) ∧
      (∀ t ∈ P_all, ∃ et Tt, t = ZFSet.pair et Tt ∧ ran et ⊆ ran e) ∧
      ∃ pullMap ∈ TransitiveModel.funsIn M P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}),
        ∀ et Tt, ZFSet.pair et Tt ∈ P_all →
          apply pullMap (ZFSet.pair et Tt) = rndPullbackTree et e Tt := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let poset := randomPoset M κ hκM hωκ
  obtain ⟨_, he₀F, _, _, h0Eq, he₀Inj, hCov₀, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hW hW)
    (antichainsIn_mem poset)).mp hFFuns
  let P_all := ZFSet.sUnion (ran F)
  have hRanFM : ran F ∈ M := ran_mem hFM
  have hPAllM : P_all ∈ M := TransitiveModel.sUnion_mem hRanFM
  have hPAllSub : P_all ⊆ poset.P := fun t ht => by
    obtain ⟨A, hAF, htA⟩ := ZFSet.mem_sUnion.mp ht
    obtain ⟨x, hxA⟩ := mem_ran.mp hAF
    exact ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2).2.1 htA
  have hRanFCnt : IsCountableIn M (ran F) := by
    have hWWCnt : IsCountableIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
      hasInjectionIn_omega_prod_omega
    refine isCountableIn_of_hasSurjectionIn hRanFM (TransitiveModel.prod_mem hW hW)
      ⟨F, hFM, ⟨fun pr hpr => by
        obtain ⟨x, hx, A, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hpr⟩⟩,
       hFFunc.2⟩, fun A hAF => ?_⟩ hWWCnt
    obtain ⟨x, hxA⟩ := mem_ran.mp hAF
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).1, hxA⟩
  have hPAllCnt : IsCountableIn M P_all := by
    refine isCountableIn_sUnion_of_isCountableIn hRanFM hRanFCnt fun A hAF => ?_
    obtain ⟨x, hxA⟩ := mem_ran.mp hAF
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2
    exact randomPoset_hasCCC hκM hωκ A hAM hAnti
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  let U := ZFSet.sep (fun x => (∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e₀) ∨
    ∃ t ∈ P_all, ∃ et ∈ ESet, ∃ Tt ∈ TSet, t = ZFSet.pair et Tt ∧
      ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ et) κ
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ i ∈ ρ 1, ZFSet.pair i (ρ 0) ∈ ρ 2) ∨
        ∃ t ∈ ρ 3, ∃ et ∈ ρ 4, ∃ Tt ∈ ρ 5, t = ZFSet.pair et Tt ∧
          ∃ i ∈ ρ 1, ZFSet.pair i (ρ 0) ∈ et) :=
      (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).or
        (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 4 (PureDelta0.pair_mem 0 4 2))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, e₀, P_all, ESet, TSet]
      (by simp [hW, he₀M, hPAllM, hESetM, hTSetM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  have hUCnt : IsCountableIn M U := by
    let P_ext := insert (ZFSet.pair e₀ T₀) P_all
    have hp₀M : ZFSet.pair e₀ T₀ ∈ M := TransitiveModel.trans poset.P_mem hp₀
    have hPExtM : P_ext ∈ M := TransitiveModel.insert_mem hp₀M hPAllM
    have hPExtCnt : IsCountableIn M P_ext := isCountableIn_insert hp₀M hPAllM hPAllCnt
    let DomProd := ZFSet.prod P_ext ZFSet.omega.{u}
    have hDomProdM : DomProd ∈ M := TransitiveModel.prod_mem hPExtM hW
    have hDomProdCnt : IsCountableIn M DomProd :=
      hasInjectionIn_trans hDomProdM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hPExtM hW hW hW hPExtCnt (hasInjectionIn_refl hW))
        hasInjectionIn_omega_prod_omega
    let sur := ZFSet.sep (fun pr => ∃ t ∈ P_ext, ∃ i ∈ ZFSet.omega.{u}, ∃ x ∈ U,
      pr = ZFSet.pair (ZFSet.pair t i) x ∧
      ∃ et ∈ ESet, ∃ Tt ∈ TSet, t = ZFSet.pair et Tt ∧ ZFSet.pair i x ∈ et)
      (ZFSet.prod DomProd U)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ t ∈ ρ 1, ∃ i ∈ ρ 2, ∃ x ∈ ρ 3, ∃ q ∈ ρ 6,
            q = ZFSet.pair t i ∧ ρ 0 = ZFSet.pair q x ∧
            ∃ et ∈ ρ 4, ∃ Tt ∈ ρ 5, t = ZFSet.pair et Tt ∧ ZFSet.pair i x ∈ et) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 9
          ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 4).and
            (PureDelta0.bex 8 (PureDelta0.bex 10
              ((PureDelta0.isPair 1 0 5).and (PureDelta0.pair_mem 4 3 1)))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [P_ext, ZFSet.omega.{u}, U, ESet, TSet, DomProd]
        (by simp [hPExtM, hW, hUM, hESetM, hTSetM, hDomProdM])
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
        (TransitiveModel.prod_mem hDomProdM hUM)
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨t, ht, i, hi, x, hx, q, _, rfl, hpr, hRest⟩
        exact ⟨t, ht, i, hi, x, hx, hpr, hRest⟩
      · rintro ⟨t, ht, i, hi, x, hx, hpr, hRest⟩
        exact ⟨t, ht, i, hi, x, hx, ZFSet.pair t i, ZFSet.pair_mem_prod.mpr ⟨ht, hi⟩,
          rfl, hpr, hRest⟩
    refine isCountableIn_of_hasSurjectionIn hUM hDomProdM
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun q hq => ?_⟩, fun x hxU => ?_⟩ hDomProdCnt
    · obtain ⟨t, htE, i, hiW, rfl⟩ := ZFSet.mem_prod.mp hq
      have htP : t ∈ poset.P := by
        rcases ZFSet.mem_insert_iff.mp htE with rfl | htA
        · exact hp₀
        · exact hPAllSub htA
      obtain ⟨et, hetF, Tt, hTtP, rfl, hetInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp htP
      obtain ⟨x, hix, hxu⟩ := hetInj.1.2 i hiW
      have hxκ := (ZFSet.pair_mem_prod.mp (hetInj.1.1 hix)).2
      have hxU : x ∈ U := ZFSet.mem_sep.mpr ⟨hxκ, by
        rcases ZFSet.mem_insert_iff.mp htE with hEq | htA
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          exact Or.inl ⟨i, hiW, hix⟩
        · exact Or.inr ⟨_, htA, et, hetF, Tt, hTtP, rfl, i, hiW, hix⟩⟩
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hxU⟩,
        _, htE, i, hiW, x, hxU, rfl, et, hetF, Tt, hTtP, rfl, hix⟩, fun x' hx' => ?_⟩
      obtain ⟨_, t', _, i', _, x'', _, hp, et', _, Tt', _, htEq, hi'x'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨hqEq, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htEq
      exact hxu x' hi'x'
    · obtain ⟨_, (⟨i, hiW, hix⟩ | ⟨t, htA, et, hetF, Tt, hTtP, rfl, i, hiW, hix⟩)⟩ :=
        ZFSet.mem_sep.mp hxU
      · obtain ⟨_, he₀F', _, hT₀P, h0Eq', _, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq'
        exact ⟨ZFSet.pair (ZFSet.pair e₀ T₀) i,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hiW⟩,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hiW⟩, hxU⟩,
            _, ZFSet.mem_insert _ _, i, hiW, x, hxU, rfl, e₀, he₀F', T₀, hT₀P, rfl, hix⟩⟩
      · exact ⟨ZFSet.pair (ZFSet.pair et Tt) i,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ htA, hiW⟩,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ htA, hiW⟩, hxU⟩,
            _, ZFSet.mem_insert_of_mem _ htA, i, hiW, x, hxU, rfl, et, hetF, Tt, hTtP, rfl, hix⟩⟩
  have hRan0SubU : ran e₀ ⊆ U := fun x hx => by
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2,
      Or.inl ⟨i, (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).1, hix⟩⟩
  obtain ⟨e, heFuns, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => hRan0SubU (hCov₀ hx)) ZFSet.sep_subset hUCnt
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heFuns).1
  have hEachRan : ∀ t ∈ P_all, ∃ et Tt, t = ZFSet.pair et Tt ∧ ran et ⊆ ran e := by
    intro t htA
    obtain ⟨et, hetF, Tt, hTtP, rfl, hetInj, _, _, _⟩ :=
      (mem_randomPoset_P hκM hωκ).mp (hPAllSub htA)
    refine ⟨et, Tt, rfl, fun x hx => ?_⟩
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    rw [hRanE]
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hetInj.1.1 hix)).2,
      Or.inr ⟨_, htA, et, hetF, Tt, hTtP, rfl, i, (ZFSet.pair_mem_prod.mp (hetInj.1.1 hix)).1, hix⟩⟩
  obtain ⟨pullMap, hPullMapFuns, hPullMapEq⟩ := rnd_build_pullMap hκM hωκ hPAllM hPAllSub heM
  exact ⟨e, heFuns, heInj, hRanE ▸ hRan0SubU, hPAllM, hPAllSub, hPAllCnt, hEachRan,
    pullMap, hPullMapFuns, hPullMapEq⟩

/-- Bounded `M`-internal predicate stating that `∃ N₀ ∈ ω, ∀ N ≥ N₀, rndDensity S₀ N -
rndDensity (UMap(n, j)) N ≤ 1 / (c * 2^n)`. -/
private def rndBoundGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (S₀ UMap : ZFSet.{u}) (c : ℕ) (n j : ZFSet.{u}) : Prop :=
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  ∃ N₀ ∈ ZFSet.omega.{u}, ∀ N ∈ ZFSet.omega.{u}, N₀ ⊆ N →
    ∃ Unj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair (ZFSet.pair n j) Unj ∈ UMap ∧
      ∃ f ∈ FInjSet,
        (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧ dom w = N ∧
          ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
            q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = n ∧ dom v = N ∧
            (v ∈ S₀ ∧ ¬ (v ∈ Unj))) ∧
        (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = n →
          ∀ q ∈ CProd, q = ZFSet.pair a u →
          ∀ v ∈ rndBinSeqs.{u}, dom v = N → (v ∈ S₀ ∧ ¬ (v ∈ Unj)) →
          ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
        (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
          ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
        (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
          ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)

private theorem rnd_bound_good_iff {S₀ UMap : ZFSet.{u}}
    (hS₀M : S₀ ∈ M) (hUMapFuns : UMap ∈ TransitiveModel.funsIn M
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hSubS₀ : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀)
    {c : ℕ} (hcPos : 0 < c) (n j : ℕ) :
    rndBoundGood M S₀ UMap c (zfNat.{u} n) (zfNat.{u} j) ↔
      ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
        rndDensity S₀ N - rndDensity (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) N ≤
          1 / ((c : ℝ) * (2 : ℝ) ^ n) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨_, hUMapFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hW hW) hPowBM).mp
    hUMapFuns
  let Unj := apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))
  have hPairIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} j) ∈
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩
  have hUnjPow : Unj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
    apply_mem_codomain hUMapFunc hPairIn
  have hUnjM : Unj ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hUnjPow).1
  have hPairUnj : ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj ∈ UMap :=
    pair_apply_mem (isFunction_of_isFunc hUMapFunc) ((dom_eq_of_isFunc hUMapFunc).symm ▸ hPairIn)
  have hSubNat : ∀ a b : ℕ, zfNat.{u} a ⊆ zfNat.{u} b ↔ a ≤ b := fun a b => by
    constructor
    · intro h; by_contra hgt
      exact ZFSet.mem_irrefl (zfNat b) (h (zfNat_mem_iff.mpr (by omega)))
    · intro h z hz
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hz)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) h)
  have hInner : ∀ N : ℕ,
      (∃ Unj' ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj' ∈ UMap ∧
          let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
          let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
          let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} N ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} n ∧
                dom v = zfNat.{u} N ∧ (v ∈ S₀ ∧ ¬ (v ∈ Unj'))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} n →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} N → (v ∈ S₀ ∧ ¬ (v ∈ Unj')) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
      rndDensity S₀ N - rndDensity Unj N ≤ 1 / ((c : ℝ) * (2 : ℝ) ^ n) := by
    intro N
    let DSet := ZFSet.sep (fun v => v ∈ S₀ ∧ v ∉ Unj) (rndLevel (zfNat.{u} N))
    have hDSetM : DSet ∈ M := by
      have hDRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 ∈ ρ 1 ∧ ¬ (ρ 0 ∈ ρ 2)) :=
        (PureDelta0.mem 0 1).and (PureDelta0.mem 0 2).not
      have hD1 := hDRaw.toDefinable1 (M := M) [S₀, Unj] (by simp [hS₀M, hUnjM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (rndLevel_mem (zfNat_mem_omega N))
    let DS : Finset (Fin N → Bool) := rndLevelSet S₀ N \ rndLevelSet Unj N
    have hDChar1 : ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} N →
        (v ∈ DSet ↔ v ∈ S₀ ∧ v ∉ Unj) := fun v hvB hvDom => by
      simp only [DSet, ZFSet.mem_sep, rndLevel, hvB, hvDom, and_self, true_and]
    have hDChar2 : ∀ v : Fin N → Bool, v ∈ DS ↔ rndOfFinBool.{u} v ∈ DSet := fun v => by
      have hvL := rndOfFinBool_mem_rndLevel v
      rw [hDChar1 _ (ZFSet.mem_sep.mp hvL).1 (ZFSet.mem_sep.mp hvL).2]
      simp only [DS, Finset.mem_sdiff, mem_rndLevelSet]
    have hB1 := (rnd_inj_bound_iff (M := M) ZFSet.sep_subset hDChar1 c n).symm
    have hB2 := rnd_mul_level_inj_iff hDSetM ZFSet.sep_subset hDChar2 c n
    have hUniq : ∀ Unj', ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj' ∈ UMap ↔
        Unj' = Unj := fun Unj' =>
      ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) h).symm, fun h => h ▸ hPairUnj⟩
    have hStep : (∃ Unj' ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) Unj' ∈ UMap ∧
          let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
          let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
          let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
          ∃ f ∈ FInjSet,
            (∀ pr ∈ f, ∃ z ∈ ZProd, ∃ w ∈ rndBinSeqs.{u}, pr = ZFSet.pair z w ∧
              dom w = zfNat.{u} N ∧
              ∃ a ∈ zfNat.{u} c, ∃ u ∈ rndBinSeqs.{u}, ∃ q ∈ CProd, ∃ v ∈ rndBinSeqs.{u},
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = zfNat.{u} n ∧
                dom v = zfNat.{u} N ∧ (v ∈ S₀ ∧ ¬ (v ∈ Unj'))) ∧
            (∀ a ∈ zfNat.{u} c, ∀ u ∈ rndBinSeqs.{u}, dom u = zfNat.{u} n →
              ∀ q ∈ CProd, q = ZFSet.pair a u →
              ∀ v ∈ rndBinSeqs.{u}, dom v = zfNat.{u} N → (v ∈ S₀ ∧ ¬ (v ∈ Unj')) →
              ∃ z ∈ ZProd, z = ZFSet.pair q v ∧ ∃ w ∈ rndBinSeqs.{u}, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ZProd, ∀ w₁ ∈ rndBinSeqs.{u}, ∀ w₂ ∈ rndBinSeqs.{u},
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ZProd, ∀ z₂ ∈ ZProd, ∀ w ∈ rndBinSeqs.{u},
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ↔
        c * 2 ^ n * DS.card ≤ 2 ^ N :=
      Iff.trans ⟨fun ⟨Unj', _, hMem, hRest⟩ => (hUniq Unj').mp hMem ▸ hRest,
        fun hRest => ⟨Unj, hUnjPow, hPairUnj, hRest⟩⟩ (Iff.trans hB1 hB2)
    rw [hStep]
    have hSubLvl : rndLevelSet Unj N ⊆ rndLevelSet S₀ N := fun v hv =>
      mem_rndLevelSet.mpr (hSubS₀ n j (mem_rndLevelSet.mp hv))
    have hCardSub : DS.card + (rndLevelSet Unj N).card = (rndLevelSet S₀ N).card :=
      Finset.card_sdiff_add_card_eq_card hSubLvl
    have hCardR : (DS.card : ℝ) = ((rndLevelSet S₀ N).card : ℝ) -
        ((rndLevelSet Unj N).card : ℝ) := by
      have hC : (DS.card : ℝ) + ((rndLevelSet Unj N).card : ℝ) =
          ((rndLevelSet S₀ N).card : ℝ) := by exact_mod_cast hCardSub
      linarith
    have hcRPos : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
    unfold rndDensity
    rw [← sub_div, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
    have hCast : ((c * 2 ^ n * DS.card : ℕ) : ℝ) ≤ ((2 ^ N : ℕ) : ℝ) ↔
        c * 2 ^ n * DS.card ≤ 2 ^ N := Nat.cast_le
    rw [← hCast]; push_cast; rw [hCardR]; constructor <;> intro h <;> linarith
  unfold rndBoundGood
  constructor
  · rintro ⟨N₀W, hN₀W, hAll⟩
    obtain ⟨N₀, rfl⟩ := mem_omega_iff.mp hN₀W
    exact ⟨N₀, fun N hN =>
      (hInner N).mp (hAll (zfNat N) (zfNat_mem_omega N) ((hSubNat N₀ N).mpr hN))⟩
  · rintro ⟨N₀, hAll⟩
    refine ⟨zfNat N₀, zfNat_mem_omega N₀, fun NW hNW hSub => ?_⟩
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hNW
    exact (hInner N).mpr (hAll N ((hSubNat N₀ N).mp hSub))

/-- Build the canonical dominating function `jFun : ω → ω` in `M` picking the least `j` with
`rndBoundGood M S₀ UMap (4*(K+1)) n j`. -/
private theorem rnd_build_jFun {S₀ UMap : ZFSet.{u}} {K : ℕ}
    (hS₀M : S₀ ∈ M) (hS₀Tree : rndIsTree S₀)
    (hUMapFuns : UMap ∈ TransitiveModel.funsIn M
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUSub : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀)
    (hApprox : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)))) :
    ∃ jFun ∈ omegaFunsIn M, ∀ n : ℕ, ∃ jn : ℕ, apply jFun (zfNat.{u} n) = zfNat.{u} jn ∧
      ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
        rndDensity S₀ N - rndDensity (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} jn))) N ≤
          1 / ((4 * ((K : ℝ) + 1)) * (2 : ℝ) ^ n) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  obtain ⟨hUMapM, _⟩ :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hW hW) hPowBM).mp hUMapFuns
  let c : ℕ := 4 * (K + 1)
  have hcPos : 0 < c := by omega
  have hcM : zfNat.{u} c ∈ M := TransitiveModel.trans hW (zfNat_mem_omega c)
  let CProd := ZFSet.prod (zfNat.{u} c) rndBinSeqs.{u}
  let ZProd := ZFSet.prod CProd rndBinSeqs.{u}
  let FInjSet := TransitiveModel.powersetIn M (ZFSet.prod ZProd rndBinSeqs.{u})
  let WWProd := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
  have hCProdM : CProd ∈ M := TransitiveModel.prod_mem hcM hB
  have hZProdM : ZProd ∈ M := TransitiveModel.prod_mem hCProdM hB
  have hFInjSetM : FInjSet ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hZProdM hB)
  have hWWProdM : WWProd ∈ M := TransitiveModel.prod_mem hW hW
  have hD : PureDelta0 (fun τ : ℕ → ZFSet.{u} => τ 0 ∈ τ 8 ∧ ¬ (τ 0 ∈ τ 9)) :=
    (PureDelta0.mem 0 8).and (PureDelta0.mem 0 9).not
  have hInjP := rnd_pureDelta0_inj_bound hD
  let sh : ℕ → ℕ := fun i => match i with
    | 0 => 2 | 1 => 5 | 2 => 7 | 3 => 8 | 4 => 9 | 5 => 10 | 6 => 11 | 7 => 12 | _ => 0
  have hBGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ N₀ ∈ ρ 2, ∀ N ∈ ρ 2, N₀ ⊆ N →
        ∃ p ∈ ρ 11, p = ZFSet.pair (ρ 1) (ρ 0) ∧
        ∃ Unj ∈ ρ 10, ZFSet.pair p Unj ∈ ρ 9 ∧
          ∃ f ∈ ρ 7,
            (∀ pr ∈ f, ∃ z ∈ ρ 6, ∃ w ∈ ρ 4, pr = ZFSet.pair z w ∧ dom w = N ∧
              ∃ a ∈ ρ 3, ∃ u ∈ ρ 4, ∃ q ∈ ρ 5, ∃ v ∈ ρ 4,
                q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = ρ 1 ∧ dom v = N ∧
                (v ∈ ρ 8 ∧ ¬ (v ∈ Unj))) ∧
            (∀ a ∈ ρ 3, ∀ u ∈ ρ 4, dom u = ρ 1 → ∀ q ∈ ρ 5, q = ZFSet.pair a u →
              ∀ v ∈ ρ 4, dom v = N → (v ∈ ρ 8 ∧ ¬ (v ∈ Unj)) →
              ∃ z ∈ ρ 6, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 4, ZFSet.pair z w ∈ f) ∧
            (∀ z ∈ ρ 6, ∀ w₁ ∈ ρ 4, ∀ w₂ ∈ ρ 4,
              ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
            (∀ z₁ ∈ ρ 6, ∀ z₂ ∈ ρ 6, ∀ w ∈ ρ 4,
              ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) :=
    PureDelta0.bex 2 (PureDelta0.ball 3 ((PureDelta0.subset 1 0).imp
      (PureDelta0.bex 13 ((PureDelta0.isPair 4 3 0).and
        (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 13).and (hInjP.reindex sh)))))))
  let jFun := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
    pr = ZFSet.pair n j ∧ rndBoundGood M S₀ UMap c n j ∧
    ∀ j₀ ∈ j, ¬ rndBoundGood M S₀ UMap c n j₀) WWProd
  have hjFunM : jFun ∈ M := by
    let sh1 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 7 | 7 => 8
      | 8 => 9 | 9 => 10 | 10 => 11 | _ => 12
    let sh2 : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9
      | 8 => 10 | 9 => 11 | 10 => 12 | _ => 13
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ j ∈ ρ 1, ρ 0 = ZFSet.pair n j ∧
          (∃ N₀ ∈ ρ 1, ∀ N ∈ ρ 1, N₀ ⊆ N →
            ∃ p ∈ ρ 10, p = ZFSet.pair n j ∧ ∃ Unj ∈ ρ 9, ZFSet.pair p Unj ∈ ρ 8 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = N ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = n ∧ dom v = N ∧
                    (v ∈ ρ 7 ∧ ¬ (v ∈ Unj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = n → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = N → (v ∈ ρ 7 ∧ ¬ (v ∈ Unj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂)) ∧
          ∀ j₀ ∈ j, ¬ (∃ N₀ ∈ ρ 1, ∀ N ∈ ρ 1, N₀ ⊆ N →
            ∃ p ∈ ρ 10, p = ZFSet.pair n j₀ ∧ ∃ Unj ∈ ρ 9, ZFSet.pair p Unj ∈ ρ 8 ∧
              ∃ f ∈ ρ 6,
                (∀ pr ∈ f, ∃ z ∈ ρ 5, ∃ w ∈ ρ 3, pr = ZFSet.pair z w ∧ dom w = N ∧
                  ∃ a ∈ ρ 2, ∃ u ∈ ρ 3, ∃ q ∈ ρ 4, ∃ v ∈ ρ 3,
                    q = ZFSet.pair a u ∧ z = ZFSet.pair q v ∧ dom u = n ∧ dom v = N ∧
                    (v ∈ ρ 7 ∧ ¬ (v ∈ Unj))) ∧
                (∀ a ∈ ρ 2, ∀ u ∈ ρ 3, dom u = n → ∀ q ∈ ρ 4, q = ZFSet.pair a u →
                  ∀ v ∈ ρ 3, dom v = N → (v ∈ ρ 7 ∧ ¬ (v ∈ Unj)) →
                  ∃ z ∈ ρ 5, z = ZFSet.pair q v ∧ ∃ w ∈ ρ 3, ZFSet.pair z w ∈ f) ∧
                (∀ z ∈ ρ 5, ∀ w₁ ∈ ρ 3, ∀ w₂ ∈ ρ 3,
                  ZFSet.pair z w₁ ∈ f → ZFSet.pair z w₂ ∈ f → w₁ = w₂) ∧
                (∀ z₁ ∈ ρ 5, ∀ z₂ ∈ ρ 5, ∀ w ∈ ρ 3,
                  ZFSet.pair z₁ w ∈ f → ZFSet.pair z₂ w ∈ f → z₁ = z₂))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((hBGoodRaw.reindex sh1).and (PureDelta0.ball 0 (hBGoodRaw.reindex sh2).not))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, zfNat.{u} c, rndBinSeqs, CProd, ZProd, FInjSet, S₀, UMap,
        TransitiveModel.powersetIn M rndBinSeqs.{u}, WWProd]
      (by simp [hW, hcM, hB, hCProdM, hZProdM, hFInjSetM, hS₀M, hUMapM, hPowBM, hWWProdM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hWWProdM
    simp only [rndBoundGood, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn => exists_congr fun j =>
      and_congr_right fun hj => and_congr_right fun _ => and_congr ?_ ?_
    · refine exists_congr fun N₀ => and_congr_right fun _ => forall_congr' fun N =>
        imp_congr_right fun _ => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨p, _, hp, h⟩ => hp ▸ h,
        fun h => ⟨ZFSet.pair n j, ZFSet.pair_mem_prod.mpr ⟨hn, hj⟩, rfl, h⟩⟩
    · refine forall_congr' fun j₀ => imp_congr_right fun hj₀ => not_congr ?_
      have hj₀W := isOrdinal_omega.isTransitive _ hj hj₀
      refine exists_congr fun N₀ => and_congr_right fun _ => forall_congr' fun N =>
        imp_congr_right fun _ => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨p, _, hp, h⟩ => hp ▸ h,
        fun h => ⟨ZFSet.pair n j₀, ZFSet.pair_mem_prod.mpr ⟨hn, hj₀W⟩, rfl, h⟩⟩
  have hExGood : ∀ n : ℕ, ∃ j : ℕ, rndBoundGood M S₀ UMap c (zfNat.{u} n) (zfNat.{u} j) := by
    intro n
    have hεPos : (0 : ℝ) < 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) := by
      have : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
      positivity
    obtain ⟨j, hj⟩ := hApprox n (1 / (2 * (c : ℝ) * (2 : ℝ) ^ n)) hεPos
    obtain ⟨N₀, hN₀⟩ := exists_rndDensity_lt
      (show rndMeas S₀ < rndMeas S₀ + 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) by linarith)
    refine ⟨j, (rnd_bound_good_iff hS₀M hUMapFuns hUSub hcPos n j).mpr ⟨N₀, fun N hN => ?_⟩⟩
    have h1 := rndDensity_antitone hS₀Tree hN
    have h2 := rndMeas_le_density (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) N
    have hHalf : 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) + 1 / (2 * (c : ℝ) * (2 : ℝ) ^ n) =
        1 / ((c : ℝ) * (2 : ℝ) ^ n) := by
      have : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hcPos
      field_simp; ring
    linarith
  have hjFunFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} jFun := by
    refine ⟨ZFSet.sep_subset, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    let jMin : ℕ := open Classical in Nat.find (hExGood n)
    have hMinSpec : rndBoundGood M S₀ UMap c (zfNat.{u} n) (zfNat.{u} jMin) :=
      open Classical in Nat.find_spec (hExGood n)
    have hMinLe : ∀ j₀ ∈ zfNat.{u} jMin, ¬ rndBoundGood M S₀ UMap c (zfNat.{u} n) j₀ :=
      fun j₀ hj₀ => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jMin) hj₀)
        open Classical in exact Nat.find_min (hExGood n) (zfNat_mem_iff.mp hj₀)
    refine ⟨zfNat jMin, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega jMin⟩,
      zfNat n, hnW, zfNat jMin, zfNat_mem_omega jMin, rfl, hMinSpec, hMinLe⟩, fun j' hj' => ?_⟩
    obtain ⟨_, n', _, j'', hj''W, hp, hG', hNo'⟩ := ZFSet.mem_sep.mp hj'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hj''W
    rcases lt_trichotomy r jMin with hlt | rfl | hgt
    · exact (hMinLe (zfNat r) (zfNat_mem_iff.mpr hlt) hG').elim
    · rfl
    · exact (hNo' (zfNat jMin) (zfNat_mem_iff.mpr hgt) hMinSpec).elim
  refine ⟨jFun, (TransitiveModel.mem_funsIn hW hW).mpr ⟨hjFunM, hjFunFunc⟩, fun n => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hjFunFunc)
    ((dom_eq_of_isFunc hjFunFunc).symm ▸ zfNat_mem_omega n)
  obtain ⟨_, n', _, j', hj'W, hp, hG, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hneq, hjeq⟩ := ZFSet.pair_inj.mp hp
  subst hneq
  obtain ⟨jn, rfl⟩ := mem_omega_iff.mp hj'W
  obtain ⟨N₀, hN₀⟩ := (rnd_bound_good_iff hS₀M hUMapFuns hUSub hcPos n jn).mp hG
  refine ⟨jn, hjeq, N₀, fun N hN => ?_⟩
  simpa only [c, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one] using hN₀ N hN

/-- Build the intersection tree `Q₀ := ⋂_{n ∈ ω} UMap(n, jFun(n))` in `M` with measure
`≥ 1 / (2 * (K + 1))`. -/
private theorem rnd_build_bounding_tree {S₀ UMap : ZFSet.{u}} {K : ℕ}
    (hS₀M : S₀ ∈ M) (hS₀Tree : rndIsTree S₀)
    (hS₀Meas : (1 : ℝ) / ((K : ℝ) + 1) ≤ rndMeas S₀)
    (hUMapFuns : UMap ∈ TransitiveModel.funsIn M
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUTree : ∀ n j : ℕ, rndIsTree (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))))
    (hUSub : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀)
    (hApprox : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)))) :
    ∃ jFun ∈ omegaFunsIn M, ∃ Q₀ ∈ M,
      rndIsTree Q₀ ∧ Q₀ ⊆ S₀ ∧ (1 : ℝ) / (2 * ((K : ℝ) + 1)) ≤ rndMeas Q₀ ∧
      ∀ n : ℕ, Q₀ ⊆ apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  let WWProd := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
  have hWWProdM : WWProd ∈ M := TransitiveModel.prod_mem hW hW
  obtain ⟨hUMapM, hUMapFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM hPowBM).mp hUMapFuns
  obtain ⟨jFun, hjFunO, hGoodAt⟩ := rnd_build_jFun hS₀M hS₀Tree hUMapFuns hUSub hApprox
  obtain ⟨hjFunM, hjFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hjFunO
  let Q₀ := ZFSet.sep (fun s => ∀ n ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ZFSet.pair n j ∈ jFun → ∀ p ∈ WWProd, p = ZFSet.pair n j →
    ∀ Unj ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair p Unj ∈ UMap → s ∈ Unj) S₀
  have hQ₀M : Q₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∀ j ∈ ρ 1, ZFSet.pair n j ∈ ρ 2 →
          ∀ p ∈ ρ 3, p = ZFSet.pair n j →
          ∀ Unj ∈ ρ 4, ZFSet.pair p Unj ∈ ρ 5 → ρ 0 ∈ Unj) :=
      PureDelta0.ball 1 (PureDelta0.ball 2
        ((PureDelta0.pair_mem 1 0 4).imp
          (PureDelta0.ball 5 ((PureDelta0.isPair 2 1 0).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 4 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, jFun, WWProd, TransitiveModel.powersetIn M rndBinSeqs.{u}, UMap]
      (by simp [hW, hjFunM, hWWProdM, hPowBM, hUMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hS₀M
  have hQ₀SubU : ∀ n : ℕ,
      Q₀ ⊆ apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) := by
    intro n s hs
    have hCond := (ZFSet.mem_sep.mp hs).2
    have hjW := apply_mem_codomain hjFunFunc (zfNat_mem_omega n)
    have hnj := pair_apply_mem (isFunction_of_isFunc hjFunFunc)
      ((dom_eq_of_isFunc hjFunFunc).symm ▸ zfNat_mem_omega n)
    have hpIn : ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n)) ∈ WWProd :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hjW⟩
    exact hCond (zfNat n) (zfNat_mem_omega n) (apply jFun (zfNat.{u} n)) hjW hnj
      _ hpIn rfl _ (apply_mem_codomain hUMapFunc hpIn)
      (pair_apply_mem (isFunction_of_isFunc hUMapFunc) ((dom_eq_of_isFunc hUMapFunc).symm ▸ hpIn))
  have hQ₀Tree : rndIsTree Q₀ := by
    refine ⟨fun s hs => hS₀Tree.1 (ZFSet.mem_sep.mp hs).1, fun s hs m hm hSub => ?_⟩
    refine ZFSet.mem_sep.mpr ⟨hS₀Tree.2 s (ZFSet.mem_sep.mp hs).1 m hm hSub,
      fun nW hnW jW hjW hnj p _ hp Unj _ hpU => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjW
    subst hp
    have hUnjEq : Unj = apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) hpU).symm
    subst hUnjEq
    have hsUnj : s ∈ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) :=
      (ZFSet.mem_sep.mp hs).2 (zfNat n) hnW (zfNat j) hjW hnj
        (ZFSet.pair (zfNat n) (zfNat j)) (ZFSet.pair_mem_prod.mpr ⟨hnW, hjW⟩) rfl _
        (apply_mem_codomain hUMapFunc (ZFSet.pair_mem_prod.mpr ⟨hnW, hjW⟩)) hpU
    exact (hUTree n j).2 s hsUnj m hm hSub
  have hQ₀Meas : (1 : ℝ) / (2 * ((K : ℝ) + 1)) ≤ rndMeas Q₀ := by
    refine le_rndMeas_iff.mpr fun N => ?_
    have hBad : ∀ v : Fin N → Bool, rndOfFinBool.{u} v ∈ S₀ → rndOfFinBool.{u} v ∉ Q₀ →
        ∃ n : ℕ, rndOfFinBool.{u} v ∉
          apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) := by
      intro v hvS₀ hvNotQ₀
      by_contra hAll; push Not at hAll
      refine hvNotQ₀ (ZFSet.mem_sep.mpr ⟨hvS₀, fun nW hnW jW hjW hnj p _ hp Unj _ hpU => ?_⟩)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      have hjEq : jW = apply jFun (zfNat.{u} n) :=
        (apply_eq_of_mem (isFunction_of_isFunc hjFunFunc) hnj).symm
      subst hjEq; subst hp
      have hUnjEq : Unj = apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n))) :=
        (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) hpU).symm
      exact hUnjEq ▸ hAll n
    let witN (v : Fin N → Bool) : ℕ := open Classical in
      if h : rndOfFinBool.{u} v ∈ S₀ ∧ rndOfFinBool.{u} v ∉ Q₀
      then Classical.choose (hBad v h.1 h.2) + 1 else 0
    let B : ℕ := Finset.univ.sup witN
    let Un (n : ℕ) : ZFSet.{u} := apply UMap (ZFSet.pair (zfNat.{u} n) (apply jFun (zfNat.{u} n)))
    let QFin : ZFSet.{u} := ZFSet.sep (fun s => ∀ n : Fin B, s ∈ Un n.val) S₀
    have hQFinTree : rndIsTree QFin := by
      refine ⟨fun s hs => hS₀Tree.1 (ZFSet.mem_sep.mp hs).1, fun s hs m hm hSub =>
        ZFSet.mem_sep.mpr ⟨hS₀Tree.2 s (ZFSet.mem_sep.mp hs).1 m hm hSub, fun n => ?_⟩⟩
      obtain ⟨jn, hjnEq, _⟩ := hGoodAt n.val
      have hT := hUTree n.val jn
      rw [← hjnEq] at hT
      exact hT.2 s ((ZFSet.mem_sep.mp hs).2 n) m hm hSub
    have hLvlEq : rndLevelSet Q₀ N = rndLevelSet QFin N := by
      ext v; simp only [mem_rndLevelSet]; constructor
      · intro hvQ₀
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hvQ₀).1, fun n => hQ₀SubU n.val hvQ₀⟩
      · intro hvQF
        obtain ⟨hvS₀, hvAll⟩ := ZFSet.mem_sep.mp hvQF
        by_contra hvNotQ₀
        have hex : rndOfFinBool.{u} v ∈ S₀ ∧ rndOfFinBool.{u} v ∉ Q₀ := ⟨hvS₀, hvNotQ₀⟩
        have hle : witN v ≤ B := Finset.le_sup (Finset.mem_univ v)
        have hEqW : witN v = Classical.choose (hBad v hvS₀ hvNotQ₀) + 1 := by
          dsimp only [witN]; exact dite_eq_left hex
        have hLt : Classical.choose (hBad v hvS₀ hvNotQ₀) < B := by omega
        exact Classical.choose_spec (hBad v hvS₀ hvNotQ₀)
          (hvAll ⟨Classical.choose (hBad v hvS₀ hvNotQ₀), hLt⟩)
    let N0Of (n : Fin B) : ℕ := Classical.choose (Classical.choose_spec (hGoodAt n.val)).2
    let M : ℕ := max N (Finset.univ.sup N0Of)
    have hDensStep : rndDensity Q₀ N ≥ rndDensity QFin M := by
      have h1 : rndDensity Q₀ N = rndDensity QFin N := by unfold rndDensity; rw [hLvlEq]
      rw [h1]; exact rndDensity_antitone hQFinTree (le_max_left _ _)
    have hComplSub : rndLevelSet S₀ M \ rndLevelSet QFin M ⊆
        Finset.univ.biUnion fun n : Fin B => rndLevelSet S₀ M \ rndLevelSet (Un n.val) M := by
      intro v hv
      obtain ⟨hvS₀, hvNotQF⟩ := Finset.mem_sdiff.mp hv
      have hNotAll : ¬ ∀ n : Fin B, rndOfFinBool.{u} v ∈ Un n.val := fun h =>
        hvNotQF (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr ⟨mem_rndLevelSet.mp hvS₀, h⟩))
      push Not at hNotAll
      obtain ⟨n, hn⟩ := hNotAll
      exact Finset.mem_biUnion.mpr ⟨n, Finset.mem_univ n,
        Finset.mem_sdiff.mpr ⟨hvS₀, fun h => hn (mem_rndLevelSet.mp h)⟩⟩
    have hSubQF : rndLevelSet QFin M ⊆ rndLevelSet S₀ M := fun v hv =>
      mem_rndLevelSet.mpr (ZFSet.mem_sep.mp (mem_rndLevelSet.mp hv)).1
    have hCardB : (rndLevelSet S₀ M).card ≤ (rndLevelSet QFin M).card +
        ∑ n : Fin B, (rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card := by
      have h1 := Finset.card_sdiff_add_card_eq_card hSubQF
      have h2 := le_trans (Finset.card_le_card hComplSub) Finset.card_biUnion_le
      omega
    have h2Pos : (0 : ℝ) < (2 : ℝ) ^ M := by positivity
    have hCast : ((rndLevelSet S₀ M).card : ℝ) ≤ ((rndLevelSet QFin M).card : ℝ) +
        ∑ n : Fin B, ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hCardB
      push_cast at hC; exact hC
    have hDiv := div_le_div_of_nonneg_right hCast h2Pos.le
    rw [add_div, Finset.sum_div] at hDiv
    have hSumBound : ∑ n : Fin B,
          ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) / (2 : ℝ) ^ M ≤
        1 / (2 * ((K : ℝ) + 1)) := by
      calc ∑ n : Fin B, ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) / (2 : ℝ) ^ M
          = ∑ n : Fin B, (rndDensity S₀ M - rndDensity (Un n.val) M) := by
            refine Finset.sum_congr rfl fun n _ => ?_
            obtain ⟨jn, hjnEq, _⟩ := hGoodAt n.val
            have hSubN : rndLevelSet (Un n.val) M ⊆ rndLevelSet S₀ M := fun v hv => by
              have hvU : rndOfFinBool.{u} v ∈
                  apply UMap (ZFSet.pair (zfNat.{u} n.val) (zfNat.{u} jn)) := by
                have hv0 := mem_rndLevelSet.mp hv
                change rndOfFinBool.{u} v ∈
                  apply UMap (ZFSet.pair (zfNat.{u} n.val) (apply jFun (zfNat.{u} n.val))) at hv0
                rwa [hjnEq] at hv0
              exact mem_rndLevelSet.mpr (hUSub n.val jn hvU)
            have hAdd : ((rndLevelSet S₀ M \ rndLevelSet (Un n.val) M).card : ℝ) +
                ((rndLevelSet (Un n.val) M).card : ℝ) = ((rndLevelSet S₀ M).card : ℝ) := by
              exact_mod_cast Finset.card_sdiff_add_card_eq_card hSubN
            unfold rndDensity; rw [← sub_div]; congr 1; linarith
        _ ≤ ∑ n : Fin B, 1 / ((4 * ((K : ℝ) + 1)) * (2 : ℝ) ^ n.val) := by
            refine Finset.sum_le_sum fun n _ => ?_
            have hSpec := Classical.choose_spec (Classical.choose_spec (hGoodAt n.val)).2
            have hjnEq := (Classical.choose_spec (hGoodAt n.val)).1
            have hGe : N0Of n ≤ M := le_trans (Finset.le_sup (Finset.mem_univ n)) (le_max_right _ _)
            have h1 := hSpec M hGe
            change rndDensity S₀ M -
              rndDensity (apply UMap (ZFSet.pair (zfNat.{u} n.val)
                (apply jFun (zfNat.{u} n.val)))) M ≤ _
            rw [hjnEq]; exact h1
        _ = (1 / (4 * ((K : ℝ) + 1))) * ∑ n ∈ Finset.range B, (1 : ℝ) / (2 : ℝ) ^ n := by
            rw [Fin.sum_univ_eq_sum_range (fun n => 1 / ((4 * ((K : ℝ) + 1)) * (2 : ℝ) ^ n)),
              Finset.mul_sum]
            refine Finset.sum_congr rfl fun n _ => by
              rw [one_div, one_div, one_div, mul_inv]
        _ ≤ (1 / (4 * ((K : ℝ) + 1))) * 2 := by
            have : (0 : ℝ) < 1 / (4 * ((K : ℝ) + 1)) := by positivity
            nlinarith [rnd_geom_sum_lt_two B]
        _ = 1 / (2 * ((K : ℝ) + 1)) := by
            have : (0 : ℝ) < (K : ℝ) + 1 := by positivity
            field_simp; ring
    have hS₀M_ge := le_trans hS₀Meas (rndMeas_le_density S₀ M)
    have hDensQFin : rndDensity S₀ M ≤ rndDensity QFin M + 1 / (2 * ((K : ℝ) + 1)) := by
      unfold rndDensity; linarith
    have hHalfK : (1 : ℝ) / ((K : ℝ) + 1) - 1 / (2 * ((K : ℝ) + 1)) = 1 / (2 * ((K : ℝ) + 1)) := by
      have : (0 : ℝ) < (K : ℝ) + 1 := by positivity
      field_simp; ring
    linarith
  exact ⟨jFun, hjFunO, Q₀, hQ₀M, hQ₀Tree, ZFSet.sep_subset, hQ₀Meas, hQ₀SubU⟩

/-- Build the finite-union tree map `UMap : (ω × ω) → 𝒫^M(rndBinSeqs)` in `M` for
`rnd_omega_omega_bounding_dense`. -/
private theorem rnd_build_UMap {κ F S₀ g pullMap : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hS₀M : S₀ ∈ M) (hS₀Sub : S₀ ⊆ rndBinSeqs.{u})
    (hgM : g ∈ M) (hgInj : IsInjection (ZFSet.sUnion (ran F)) ZFSet.omega.{u} g)
    (hPullMapFuns : pullMap ∈ TransitiveModel.funsIn M (ZFSet.sUnion (ran F))
      (TransitiveModel.powersetIn M rndBinSeqs.{u})) :
    ∃ UMap ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M rndBinSeqs.{u}),
      ∀ (n j : ℕ) (s : ZFSet.{u}),
        s ∈ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ↔
          s ∈ S₀ ∧ ∃ m ∈ zfNat.{u} j, ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) m),
            apply g t ∈ zfNat.{u} j ∧ s ∈ apply pullMap t := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  have hWWProdM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  let poset := randomPoset M κ hκM hωκ
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM (antichainsIn_mem poset)).mp hFFuns
  have hRanFM : ran F ∈ M := ran_mem hFM
  have hPAllM : ZFSet.sUnion (ran F) ∈ M := TransitiveModel.sUnion_mem hRanFM
  obtain ⟨hPullMapM, hPullMapFunc⟩ := (TransitiveModel.mem_funsIn hPAllM hPowBM).mp hPullMapFuns
  let USet (n j : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun s => ∃ m ∈ j, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      q = ZFSet.pair n m ∧ ∃ A ∈ ran F, ZFSet.pair q A ∈ F ∧
      ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ g ∧
      ∃ St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair t St ∈ pullMap ∧ s ∈ St) S₀
  let UMap := ZFSet.sep (fun pr => ∃ p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ S ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, pr = ZFSet.pair p S ∧
    ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair n j ∧
    (∀ s ∈ S, s ∈ S₀ ∧ ∃ m ∈ j, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      q = ZFSet.pair n m ∧ ∃ A ∈ ran F, ZFSet.pair q A ∈ F ∧
      ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ g ∧
      ∃ St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair t St ∈ pullMap ∧ s ∈ St) ∧
    (∀ s ∈ S₀, (∃ m ∈ j, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      q = ZFSet.pair n m ∧ ∃ A ∈ ran F, ZFSet.pair q A ∈ F ∧
      ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ g ∧
      ∃ St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, ZFSet.pair t St ∈ pullMap ∧ s ∈ St) →
      s ∈ S)) (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hInU : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ m ∈ σ 1, ∃ q ∈ σ 3, q = ZFSet.pair (σ 2) m ∧ ∃ A ∈ σ 4, ZFSet.pair q A ∈ σ 5 ∧
        ∃ t ∈ A, ∃ k ∈ σ 1, ZFSet.pair t k ∈ σ 6 ∧
        ∃ St ∈ σ 7, ZFSet.pair t St ∈ σ 8 ∧ σ 0 ∈ St) :=
    PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 4 1 0).and
      (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
        (PureDelta0.bex 0 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 11).and
          (PureDelta0.bex 12 ((PureDelta0.pair_mem 2 0 14).and (PureDelta0.mem 6 0))))))))))
  have hUSetM : ∀ n ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, USet n j ∈ M := by
    intro n hn j hj
    have hnM := TransitiveModel.trans hW hn
    have hjM := TransitiveModel.trans hW hj
    have hD1 := hInU.toDefinable1 (M := M)
      [j, n, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ran F, F, g,
        TransitiveModel.powersetIn M rndBinSeqs.{u}, pullMap]
      (by simp [hjM, hnM, hWWProdM, hRanFM, hFM, hgM, hPowBM, hPullMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hS₀M
  have hUMapM : UMap ∈ M := by
    let shU : ℕ → ℕ := fun i => match i with
      | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 6 | 4 => 10 | 5 => 11 | 6 => 12 | 7 => 7 | _ => 13
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair p S ∧
          ∃ n ∈ ρ 3, ∃ j ∈ ρ 3, p = ZFSet.pair n j ∧
          (∀ s ∈ S, s ∈ ρ 4 ∧ ∃ m ∈ j, ∃ q ∈ ρ 1, q = ZFSet.pair n m ∧
            ∃ A ∈ ρ 5, ZFSet.pair q A ∈ ρ 6 ∧ ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ ρ 7 ∧
            ∃ St ∈ ρ 2, ZFSet.pair t St ∈ ρ 8 ∧ s ∈ St) ∧
          (∀ s ∈ ρ 4, (∃ m ∈ j, ∃ q ∈ ρ 1, q = ZFSet.pair n m ∧
            ∃ A ∈ ρ 5, ZFSet.pair q A ∈ ρ 6 ∧ ∃ t ∈ A, ∃ k ∈ j, ZFSet.pair t k ∈ ρ 7 ∧
            ∃ St ∈ ρ 2, ZFSet.pair t St ∈ ρ 8 ∧ s ∈ St) → s ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.ball 2 ((PureDelta0.mem 0 9).and (hInU.reindex shU))).and
            (PureDelta0.ball 8 ((hInU.reindex shU).imp (PureDelta0.mem 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.omega.{u}, S₀, ran F, F, g, pullMap]
      (by simp [hWWProdM, hPowBM, hW, hS₀M, hRanFM, hFM, hgM, hPullMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hWWProdM hPowBM)
  have hUMapFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M rndBinSeqs.{u}) UMap := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    obtain ⟨n, hn, j, hj, rfl⟩ := ZFSet.mem_prod.mp hp
    have hUPow : USet n j ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr
        ⟨hUSetM n hn j hj, fun s hs => hS₀Sub (ZFSet.mem_sep.mp hs).1⟩
    refine ⟨USet n j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hUPow⟩,
      _, hp, USet n j, hUPow, rfl, n, hn, j, hj, rfl,
      fun s hs => ZFSet.mem_sep.mp hs, fun s hsS₀ hSpec => ZFSet.mem_sep.mpr ⟨hsS₀, hSpec⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, p', _, S'', _, hpr, n', _, j', _, hpEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨hEq1, rfl⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans hpEq)
    exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr (h1 s hs),
      fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
  refine ⟨UMap, (TransitiveModel.mem_funsIn hWWProdM hPowBM).mpr ⟨hUMapM, hUMapFunc⟩,
    fun n j s => ?_⟩
  have hAppEq : apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) =
      USet (zfNat.{u} n) (zfNat.{u} j) := by
    have hp : ZFSet.pair (zfNat.{u} n) (zfNat.{u} j) ∈
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hUMapFunc)
      ((dom_eq_of_isFunc hUMapFunc).symm ▸ hp)
    obtain ⟨_, p', _, S, _, hpr, n', _, j', _, hpEq, h1, h2⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans hpEq)
    rw [hEq2]
    exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_sep.mpr (h1 x hx),
      fun hx => h2 x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩
  rw [hAppEq]
  simp only [USet, ZFSet.mem_sep]
  refine and_congr_right fun _ => ⟨?_, ?_⟩
  · rintro ⟨m, hmj, q, _, rfl, A, _, hqA, t, htA, k, hkj, htk, St, _, htSt, hsSt⟩
    have hAEq : A = apply F (ZFSet.pair (zfNat.{u} n) m) :=
      (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hqA).symm
    have hkEq : k = apply g t := (apply_eq_of_mem (isFunction_of_isFunc hgInj.1) htk).symm
    have hStEq : St = apply pullMap t :=
      (apply_eq_of_mem (isFunction_of_isFunc hPullMapFunc) htSt).symm
    exact ⟨m, hmj, t, hAEq ▸ htA, hkEq ▸ hkj, hStEq ▸ hsSt⟩
  · rintro ⟨m, hmj, t, htF, hgtj, hsP⟩
    have hmW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hmj
    have hqIn : ZFSet.pair (zfNat.{u} n) m ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hmW⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨apply F (ZFSet.pair (zfNat n) m), mem_ran.mpr ⟨_, hqF⟩, htF⟩
    have htg := pair_apply_mem (isFunction_of_isFunc hgInj.1)
      ((dom_eq_of_isFunc hgInj.1).symm ▸ htAll)
    have htPull := pair_apply_mem (isFunction_of_isFunc hPullMapFunc)
      ((dom_eq_of_isFunc hPullMapFunc).symm ▸ htAll)
    exact ⟨m, hmj, _, hqIn, rfl, _, mem_ran.mpr ⟨_, hqF⟩, hqF, t, htF,
      apply g t, hgtj, htg, _, apply_mem_codomain hPullMapFunc htAll, htPull, hsP⟩

/-- Approximation step for `rnd_omega_omega_bounding_dense`: at each coordinate `n : ℕ`, the
increasing chain `j ↦ UMap(n, j)` exhausts `S₀` in measure. -/
private theorem rnd_um_approx {κ F e₀ T₀ e g pullMap UMap : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (hCov₀ : ZFSet.omega.{u} ⊆ ran e₀)
    (heFuns : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e) (hRan0 : ran e₀ ⊆ ran e)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hPAllSub : ZFSet.sUnion (ran F) ⊆ (randomPoset M κ hκM hωκ).P)
    (hgInj : IsInjection (ZFSet.sUnion (ran F)) ZFSet.omega.{u} g)
    (hEachRan : ∀ t ∈ ZFSet.sUnion (ran F), ∃ et Tt, t = ZFSet.pair et Tt ∧ ran et ⊆ ran e)
    (hPullMapEq : ∀ et Tt, ZFSet.pair et Tt ∈ ZFSet.sUnion (ran F) →
      apply pullMap (ZFSet.pair et Tt) = rndPullbackTree et e Tt)
    (hS₀M : rndPullbackTree e₀ e T₀ ∈ M)
    (hS₀Pr : rndIsPrunedTree (rndPullbackTree e₀ e T₀))
    (hUMapFuns : UMap ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M rndBinSeqs.{u}))
    (hUMapChar : ∀ n j : ℕ, ∀ s : ZFSet.{u},
      s ∈ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ↔
        s ∈ rndPullbackTree e₀ e T₀ ∧ ∃ m ∈ zfNat.{u} j,
          ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) m),
            apply g t ∈ zfNat.{u} j ∧ s ∈ apply pullMap t)
    (hUTree : ∀ n j : ℕ, rndIsTree (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))))
    (hFail : ∀ q ∈ (randomPoset M κ hκM hωκ).P,
      (randomPoset M κ hκM hωκ).Le q (ZFSet.pair e₀ T₀) →
      ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
        ∃ t ∈ apply F (ZFSet.pair n m), (randomPoset M κ hκM hωκ).Compat q t)
    (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ j : ℕ, rndMeas (rndPullbackTree e₀ e T₀) - ε <
      rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) := by
  let poset := randomPoset M κ hκM hωκ
  let S₀ := rndPullbackTree e₀ e T₀
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  have hWWProdM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM (antichainsIn_mem poset)).mp hFFuns
  obtain ⟨hUMapM, hUMapFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM hPowBM).mp hUMapFuns
  let Un := ZFSet.sep (fun pr => ∃ j ∈ ZFSet.omega.{u},
    ∃ S ∈ TransitiveModel.powersetIn M rndBinSeqs.{u}, pr = ZFSet.pair j S ∧
    ∃ p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      p = ZFSet.pair (zfNat.{u} n) j ∧ ZFSet.pair p S ∈ UMap)
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hUnM : Un ∈ M := by
    have hnM : zfNat.{u} n ∈ M := TransitiveModel.trans hW (zfNat_mem_omega n)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair j S ∧
          ∃ p ∈ ρ 3, p = ZFSet.pair (ρ 4) j ∧ ZFSet.pair p S ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.isPair 7 2 0).and (PureDelta0.pair_mem 0 1 8)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, zfNat.{u} n, UMap]
      (by simp [hW, hPowBM, hWWProdM, hnM, hUMapM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hW hPowBM)
  have hUnFunc :
      ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}) Un := by
    refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
    have hp : ZFSet.pair (zfNat.{u} n) j ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hj⟩
    obtain ⟨S, hpS, hSu⟩ := hUMapFunc.2 _ hp
    have hSP := (ZFSet.pair_mem_prod.mp (hUMapFunc.1 hpS)).2
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hSP⟩, j, hj, S, hSP, rfl,
      _, hp, rfl, hpS⟩, fun S' hS' => ?_⟩
    obtain ⟨_, j', _, S'', _, hpr, p', _, hpEq, hpS'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
    exact hSu S' (hpEq ▸ hpS')
  have hUnApp : ∀ j : ℕ, apply Un (zfNat.{u} j) =
      apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) := fun j => by
    have hMem := pair_apply_mem (isFunction_of_isFunc hUnFunc)
      ((dom_eq_of_isFunc hUnFunc).symm ▸ zfNat_mem_omega j)
    obtain ⟨_, j', _, S, _, hpr, p, _, hpEq, hpS⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpr
    rw [hEq2]
    have hPairEq : p = ZFSet.pair (zfNat.{u} n) (zfNat.{u} j) := by rw [hpEq, ← hEq1]
    exact (apply_eq_of_mem (isFunction_of_isFunc hUMapFunc) (hPairEq ▸ hpS)).symm
  have hUnFuns : Un ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
      (TransitiveModel.powersetIn M rndBinSeqs.{u}) :=
    (TransitiveModel.mem_funsIn hW hPowBM).mpr ⟨hUnM, hUnFunc⟩
  have hUnMono : ∀ j : ℕ, apply Un (zfNat.{u} j) ⊆ apply Un (zfNat.{u} (j + 1)) := by
    intro j s hs
    rw [hUnApp j] at hs; rw [hUnApp (j + 1)]
    obtain ⟨hsS₀, m, hmj, t, htF, hgtj, hsP⟩ := (hUMapChar n j s).mp hs
    exact (hUMapChar n (j + 1) s).mpr ⟨hsS₀, m, ZFSet.mem_insert_of_mem _ hmj, t, htF,
      ZFSet.mem_insert_of_mem _ hgtj, hsP⟩
  have hUnDense : ∀ R ∈ M, rndIsPrunedTree R → R ⊆ S₀ → 0 < rndMeas R →
      ∃ j : ℕ, 0 < rndMeas (R ∩ apply Un (zfNat.{u} j)) := by
    intro R hRM hRPr hRSub hRPos
    have hRP : ZFSet.pair e R ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heFuns, R, (TransitiveModel.mem_powersetIn hB).mpr ⟨hRM, hRPr.1.1⟩,
        rfl, heInj, fun x hx => hRan0 (hCov₀ hx), hRPr, hRPos⟩
    have hRLe : poset.Le (ZFSet.pair e R) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hRP, hp₀, hRan0, hRSub⟩
    obtain ⟨mW, hmW, t, htF, hCompat⟩ :=
      hFail (ZFSet.pair e R) hRP hRLe (zfNat n) (zfNat_mem_omega n)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
    have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} m) ∈
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega m⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    obtain ⟨et, Tt, rfl, hetRan⟩ := hEachRan t htAll
    have hInterPos : 0 < rndMeas (R ∩ rndPullbackTree et e Tt) := by
      have hC := (randomPoset_compat_iff hκM hωκ hRP (hPAllSub htAll) heFuns heInj
        (fun _ h => h) hetRan).mp hCompat
      rwa [rndPullbackTree_self heInj hRPr] at hC
    obtain ⟨kv, hkv⟩ := mem_omega_iff.mp (apply_mem_codomain hgInj.1 htAll)
    let j := max m kv + 1
    refine ⟨j, lt_of_lt_of_le hInterPos (rndMeas_mono fun s hs => ?_)⟩
    obtain ⟨hsR, hsP⟩ := ZFSet.mem_inter.mp hs
    rw [hUnApp j]
    refine ZFSet.mem_inter.mpr ⟨hsR, (hUMapChar n j s).mpr ⟨hRSub hsR, zfNat m,
      zfNat_mem_iff.mpr (by omega), ZFSet.pair et Tt, htF,
      by rw [hkv]; exact zfNat_mem_iff.mpr (by omega),
      by rw [hPullMapEq et Tt htAll]; exact hsP⟩⟩
  obtain ⟨j, hj⟩ := rnd_tree_exhaustion_approx hS₀M hS₀Pr hUnFuns
    (fun j => hUnApp j ▸ hUTree n j) hUnMono hUnDense hε
  exact ⟨j, hUnApp j ▸ hj⟩

/-- Core density lemma for `ω^ω`-bounding of `randomPoset M κ`: for any antichain map
`F : (ω × ω) → antichainsIn M poset` and any condition `p₀ ∈ P`, either some `q ≤ p₀` forces
some `n` to have no value, or some `q ≤ p₀` and `f ∈ omegaFunsIn M` force `g(n) < f(n)` for all
`n ∈ ω`. -/
private theorem rnd_omega_omega_bounding_dense {κ F p₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : p₀ ∈ (randomPoset M κ hκM hωκ).P)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ))) :
    let poset := randomPoset M κ hκM hωκ
    ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ((∃ f ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ poset.P, poset.Le u q →
          ∃ v ∈ poset.P, poset.Le v u ∧ ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
            ZFSet.pair n k ∈ f ∧ m ∈ k ∧ ∃ t ∈ apply F (ZFSet.pair n m), poset.Le v t) ∨
       (∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
          ∀ t ∈ apply F (ZFSet.pair n m), ¬ poset.Compat q t)) := by
  let poset := randomPoset M κ hκM hωκ
  by_cases hFail : ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ∀ t ∈ apply F (ZFSet.pair n m), ¬ poset.Compat q t
  · obtain ⟨q, hqP, hqLe, hBranchB⟩ := hFail
    exact ⟨q, hqP, hqLe, Or.inr hBranchB⟩
  push Not at hFail
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  have hWWProdM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWProdM (antichainsIn_mem poset)).mp hFFuns
  obtain ⟨e, heFuns, heInj, hRan0, hPAllM, hPAllSub, ⟨g, hgM, hgInj⟩, hEachRan,
    pullMap, hPullMapFuns, hPullMapEq⟩ := rnd_merge_F_supports hκM hωκ hp₀ hFFuns
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heFuns).1
  let S₀ := rndPullbackTree e₀ e T₀
  have hS₀M : S₀ ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hS₀Pr : rndIsPrunedTree S₀ := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  have hS₀Pos : 0 < rndMeas S₀ := by
    rw [rndMeas_rndPullbackTree he₀Inj heInj hRan0 hPr₀]; exact hPos₀
  obtain ⟨K, hK⟩ := exists_nat_gt (1 / rndMeas S₀)
  have hS₀Meas : (1 : ℝ) / ((K : ℝ) + 1) ≤ rndMeas S₀ := by
    rw [div_le_iff₀ (by positivity)]
    have h1 := (div_lt_iff₀ hS₀Pos).mp hK
    nlinarith
  obtain ⟨UMap, hUMapFuns, hUMapChar⟩ :=
    rnd_build_UMap hκM hωκ hFFuns hS₀M hS₀Pr.1.1 hgM hgInj hPullMapFuns
  have hUTree : ∀ n j : ℕ, rndIsTree (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) := by
    intro n j
    refine ⟨fun s hs => hS₀Pr.1.1 ((hUMapChar n j s).mp hs).1, fun s hs len hlen hSub => ?_⟩
    obtain ⟨hsS₀, m, hmj, t, htF, hgtj, hsP⟩ := (hUMapChar n j s).mp hs
    have hmW := isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hmj
    have hqIn : ZFSet.pair (zfNat.{u} n) m ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hmW⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    obtain ⟨et, _, Tt, _, rfl, hetInj, _, hPrt, _⟩ :=
      (mem_randomPoset_P hκM hωκ).mp (hPAllSub htAll)
    rw [hPullMapEq et Tt htAll] at hsP
    have hPTr := (rndPullbackTree_isPrunedTree hetInj heInj hPrt).1
    exact (hUMapChar n j _).mpr ⟨hS₀Pr.1.2 s hsS₀ len hlen hSub, m, hmj, ZFSet.pair et Tt, htF,
      hgtj, by rw [hPullMapEq et Tt htAll]; exact hPTr.2 s hsP len hlen hSub⟩
  have hUSub : ∀ n j : ℕ, apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j)) ⊆ S₀ :=
    fun n j s hs => ((hUMapChar n j s).mp hs).1
  have hApprox : ∀ n : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ j : ℕ, rndMeas S₀ - ε < rndMeas (apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} j))) :=
    fun n _ hε => rnd_um_approx hκM hωκ hp₀ hCov₀ heFuns heInj hRan0 hFFuns hPAllSub hgInj
      hEachRan hPullMapEq hS₀M hS₀Pr hUMapFuns hUMapChar hUTree hFail n hε
  obtain ⟨jFun, hjFunO, Q₀, hQ₀M, hQ₀Tree, hQ₀Sub, hQ₀Meas, hQ₀SubU⟩ :=
    rnd_build_bounding_tree hS₀M hS₀Pr.1 hS₀Meas hUMapFuns hUTree hUSub hApprox
  let Q := rndPrune Q₀
  have hQM : Q ∈ M := rndPrune_mem hQ₀M
  have hQ₀Pos : 0 < rndMeas Q₀ := lt_of_lt_of_le (by positivity) hQ₀Meas
  have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hQ₀Tree hQ₀Pos
  have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune hQ₀Tree]; exact hQ₀Pos
  have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
    ⟨e, heFuns, Q, (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩,
      rfl, heInj, fun x hx => hRan0 (hCov₀ hx), hQPr, hQPos⟩
  have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
    (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0, fun s hs => hQ₀Sub (ZFSet.sep_subset hs)⟩
  refine ⟨ZFSet.pair e Q, hQP, hQLe, Or.inl ⟨jFun, hjFunO, fun nW hnW u huP huLe => ?_⟩⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨_, hjFunFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hjFunO
  obtain ⟨jn, hjnEq⟩ := mem_omega_iff.mp (apply_mem_codomain hjFunFunc (zfNat_mem_omega n))
  have hQSubUnj : Q ⊆ apply UMap (ZFSet.pair (zfNat.{u} n) (zfNat.{u} jn)) := fun s hs => by
    have h1 := hQ₀SubU n (ZFSet.sep_subset hs)
    rwa [hjnEq] at h1
  let Pairs : Finset (Fin jn × Fin jn) := open Classical in
    Finset.univ.filter fun p : Fin jn × Fin jn =>
      ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) (zfNat.{u} p.1.val)), apply g t = zfNat.{u} p.2.val
  let eqv := (Fintype.equivFin { p : Fin jn × Fin jn // p ∈ Pairs }).symm
  have hWit : ∀ idx : Fin (Fintype.card { p : Fin jn × Fin jn // p ∈ Pairs }),
      ∃ et Tt,
        ZFSet.pair et Tt ∈ apply F (ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val)) ∧
        apply g (ZFSet.pair et Tt) = zfNat.{u} (eqv idx).val.2.val ∧
        ZFSet.pair et Tt ∈ poset.P ∧ ran et ⊆ ran e := by
    intro idx
    have hEx : ∃ t ∈ apply F (ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val)),
        apply g t = zfNat.{u} (eqv idx).val.2.val := by
      open Classical in exact (Finset.mem_filter.mp (eqv idx).property).2
    obtain ⟨t, htF, hgt⟩ := hEx
    have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val) ∈
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega _⟩
    have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
    have htAll : t ∈ ZFSet.sUnion (ran F) :=
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    obtain ⟨et, Tt, rfl, hetRan⟩ := hEachRan t htAll
    exact ⟨et, Tt, htF, hgt, hPAllSub htAll, hetRan⟩
  let ei := fun idx => Classical.choose (hWit idx)
  let Ti := fun idx => Classical.choose (Classical.choose_spec (hWit idx))
  have hWitSpec := fun idx => Classical.choose_spec (Classical.choose_spec (hWit idx))
  have hQCov : ∀ s ∈ Q, ∃ idx, s ∈ rndPullbackTree (ei idx) e (Ti idx) := by
    intro s hsQ
    obtain ⟨_, mW, hmj, t, htF, hgtj, hsP⟩ := (hUMapChar n jn s).mp (hQSubUnj hsQ)
    obtain ⟨mv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jn) hmj)
    have hmv : mv < jn := zfNat_mem_iff.mp hmj
    obtain ⟨kv, hkvEq⟩ :=
      mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jn) hgtj)
    have hkv : kv < jn := zfNat_mem_iff.mp (hkvEq ▸ hgtj)
    let pr : Fin jn × Fin jn := (⟨mv, hmv⟩, ⟨kv, hkv⟩)
    have hprIn : pr ∈ Pairs := by
      open Classical in
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ pr, t, htF, hkvEq⟩
    let idx := eqv.symm ⟨pr, hprIn⟩
    have hEqIdx : (eqv idx).val = pr := by simp only [idx, Equiv.apply_symm_apply]
    have htAll : t ∈ ZFSet.sUnion (ran F) := by
      have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} mv) ∈
          ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega mv⟩
      have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
      exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, htF⟩
    have hTAll' : ZFSet.pair (ei idx) (Ti idx) ∈ ZFSet.sUnion (ran F) := by
      have hqIn : ZFSet.pair (zfNat.{u} n) (zfNat.{u} (eqv idx).val.1.val) ∈
          ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega _⟩
      have hqF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hqIn)
      exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hqF⟩, (hWitSpec idx).1⟩
    have hTEq : t = ZFSet.pair (ei idx) (Ti idx) := by
      refine hgInj.apply_inj htAll hTAll' ?_
      have h2Eq : (eqv idx).val.2.val = kv := congrArg (fun x : Fin jn × Fin jn => x.2.val) hEqIdx
      rw [hkvEq, (hWitSpec idx).2.1, h2Eq]
    refine ⟨idx, ?_⟩
    rw [hTEq, hPullMapEq (ei idx) (Ti idx) hTAll'] at hsP
    exact hsP
  obtain ⟨idx, v, hvP, hvU, hvT⟩ := rnd_finite_union_compat hκM hωκ hQP huLe
    (fun i => (hWitSpec i).2.2.1) (fun i => (hWitSpec i).2.2.2) hQCov
  refine ⟨v, hvP, hvU, zfNat (eqv idx).val.1.val, zfNat_mem_omega _, zfNat jn, zfNat_mem_omega jn,
    hjnEq ▸ pair_apply_mem (isFunction_of_isFunc hjFunFunc)
      ((dom_eq_of_isFunc hjFunFunc).symm ▸ zfNat_mem_omega n),
    zfNat_mem_iff.mpr (eqv idx).val.1.isLt, ZFSet.pair (ei idx) (Ti idx), (hWitSpec idx).1, hvT⟩

/-- **`ω^ω`-bounding of random-real forcing**: every function `g : ω → ω` in the random-real
generic extension `M[G]` is everywhere dominated by a ground-model function `f ∈ omegaFunsIn M`. -/
theorem randomPoset_omega_omega_bounding (M : CTM.{u}) {κ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let MG := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier
    ∀ g ∈ omegaFunsIn MG, ∃ f ∈ omegaFunsIn M.carrier, EventuallyLe g f := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  dsimp only
  intro g hgMG
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hWWM : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem (M := M.carrier) hWM hWM
  have hgM : g ∈ MG := ((TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
    TransitiveModel.omega_mem).mp hgMG).1
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g :=
    ((TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp hgMG).2
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hgM
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset hWWM hτM hτName
  -- Define the dense set `D ∈ M.carrier`.
  let D := ZFSet.sep (fun q =>
    (∃ f ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ poset.P,
      ZFSet.pair u q ∈ poset.le → ∃ v ∈ poset.P, ZFSet.pair v u ∈ poset.le ∧
      ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair n k ∈ f ∧ m ∈ k ∧
      ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair n m ∧
      ∃ A ∈ ran F, ZFSet.pair pr A ∈ F ∧ ∃ t ∈ A, ZFSet.pair v t ∈ poset.le) ∨
    (∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ∀ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair n m →
      ∀ A ∈ ran F, ZFSet.pair pr A ∈ F → ∀ t ∈ A,
      ¬ ∃ v ∈ poset.P, ZFSet.pair v q ∈ poset.le ∧ ZFSet.pair v t ∈ poset.le)) poset.P
  have hDM : D ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hFM : F ∈ M.carrier :=
      ((TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns).1
    have hRanFM : ran F ∈ M.carrier := ran_mem hFM
    have hOFM : omegaFunsIn M.carrier ∈ M.carrier := TransitiveModel.funsIn_mem hWM hWM
    -- Params: [omegaFunsIn M, ω, P, le, WWProd, ranF, F] -> 1..7; q is 0.
    have hBranchA : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∀ n ∈ ρ 2, ∀ u ∈ ρ 3, ZFSet.pair u (ρ 0) ∈ ρ 4 →
          ∃ v ∈ ρ 3, ZFSet.pair v u ∈ ρ 4 ∧
          ∃ m ∈ ρ 2, ∃ k ∈ ρ 2, ZFSet.pair n k ∈ f ∧ m ∈ k ∧
          ∃ pr ∈ ρ 5, pr = ZFSet.pair n m ∧
          ∃ A ∈ ρ 6, ZFSet.pair pr A ∈ ρ 7 ∧ ∃ t ∈ A, ZFSet.pair v t ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 0 3 7).imp
          (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and
            (PureDelta0.bex 6 (PureDelta0.bex 7 ((PureDelta0.pair_mem 4 0 5).and
              ((PureDelta0.mem 1 0).and
                (PureDelta0.bex 11 ((PureDelta0.isPair 5 2 0).and
                  (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 15).and
                    (PureDelta0.bex 0 (PureDelta0.pair_mem 5 0 13)))))))))))))))
    have hBranchB : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 2, ∀ m ∈ ρ 2, ∀ pr ∈ ρ 5, pr = ZFSet.pair n m →
          ∀ A ∈ ρ 6, ZFSet.pair pr A ∈ ρ 7 → ∀ t ∈ A,
          ¬ ∃ v ∈ ρ 3, ZFSet.pair v (ρ 0) ∈ ρ 4 ∧ ZFSet.pair v t ∈ ρ 4) :=
      PureDelta0.bex 2 (PureDelta0.ball 3 (PureDelta0.ball 7
        ((PureDelta0.isPair 2 1 0).imp
          (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 11).imp
            (PureDelta0.ball 0
              (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 6 10).and
                (PureDelta0.pair_mem 0 1 10))).not))))))
    have hD1 := (hBranchA.or hBranchB).toDefinable1 (M := M.carrier)
      [omegaFunsIn M.carrier, ZFSet.omega.{u}, poset.P, poset.le,
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ran F, F]
      (by simp [hOFM, hWM, poset.P_mem, poset.le_mem, hWWM, hRanFM, hFM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  have hDDense : poset.IsDense D := by
    intro p₀ hp₀
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns
    obtain ⟨q, hqP, hqLe, hDisj⟩ := rnd_omega_omega_bounding_dense hκM hωκ hp₀ hFFuns
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, ?_⟩, hqLe⟩
    rcases hDisj with ⟨f, hfO, hfSpec⟩ | ⟨n, hnW, hNoC⟩
    · refine Or.inl ⟨f, hfO, fun n hnW u huP huLe => ?_⟩
      obtain ⟨v, hvP, hvU, m, hmW, k, hkW, hnk, hmk, t, htF, hvT⟩ := hfSpec n hnW u huP huLe
      have hprIn : ZFSet.pair n m ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩
      have hprF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hprIn)
      exact ⟨v, hvP, hvU, m, hmW, k, hkW, hnk, hmk, _, hprIn, rfl, _, mem_ran.mpr ⟨_, hprF⟩,
        hprF, t, htF, hvT⟩
    · refine Or.inr ⟨n, hnW, fun m hmW pr _ hpr A _ hprA t htA hCompat => ?_⟩
      subst hpr
      have hAEq : A = apply F (ZFSet.pair n m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hprA).symm
      exact hNoC m hmW t (hAEq ▸ htA) hCompat
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨hqP, (⟨f, hfO, hfSpec⟩ | ⟨n, hnW, hNoC⟩)⟩ := ZFSet.mem_sep.mp hqD
  · -- Branch (a): `f ∈ omegaFunsIn M.carrier` dominates `g` everywhere!
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns
    obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hWM hWM).mp hfO
    refine ⟨f, hfO, ∅, ZFSet.omega_zero, fun n hnW _ => ?_⟩
    -- Build the dense set below `q` witnessing `∃ m < f(n), ∃ t ∈ F(n, m), v ≤ t`.
    let k := apply f n
    have hkW : k ∈ ZFSet.omega.{u} := apply_mem_codomain hfFunc hnW
    have hkM : k ∈ M.carrier := TransitiveModel.trans hWM hkW
    have hnM : n ∈ M.carrier := TransitiveModel.trans hWM hnW
    let En := ZFSet.sep (fun v =>
      (∃ m ∈ k, ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair n m ∧
        ∃ A ∈ ran F, ZFSet.pair pr A ∈ F ∧ ∃ t ∈ A, ZFSet.pair v t ∈ poset.le) ∨
      ¬ ∃ w ∈ poset.P, ZFSet.pair w v ∈ poset.le ∧ ZFSet.pair w q ∈ poset.le) poset.P
    have hEnM : En ∈ M.carrier := by
      have hFM : F ∈ M.carrier :=
        ((TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns).1
      have hRanFM : ran F ∈ M.carrier := ran_mem hFM
      have hqM : q ∈ M.carrier := TransitiveModel.trans poset.P_mem hqP
      -- Params: [k, WWProd, n, ranF, F, le, P, q] -> 1..8; v is 0.
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ m ∈ ρ 1, ∃ pr ∈ ρ 2, pr = ZFSet.pair (ρ 3) m ∧
            ∃ A ∈ ρ 4, ZFSet.pair pr A ∈ ρ 5 ∧ ∃ t ∈ A, ZFSet.pair (ρ 0) t ∈ ρ 6) ∨
          ¬ ∃ w ∈ ρ 7, ZFSet.pair w (ρ 0) ∈ ρ 6 ∧ ZFSet.pair w (ρ 8) ∈ ρ 6) :=
        (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
          (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
            (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 10))))))).or
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.pair_mem 0 9 7))).not
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [k, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, n, ran F, F, poset.le, poset.P, q]
        (by simp [hkM, hWWM, hnM, hRanFM, hFM, poset.le_mem, poset.P_mem, hqM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) poset.P_mem
    have hEnDense : poset.IsDense En := by
      intro u huP
      by_cases hC : poset.Compat u q
      · obtain ⟨w, hwP, hwU, hwQ⟩ := hC
        obtain ⟨v, hvP, hvW, m, _, k', _, hnk', hmk', pr, _, hpr, A, hAF, hprA, t, htA, hvT⟩ :=
          hfSpec n hnW w hwP hwQ
        have hkEq : k' = k := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hnk').symm
        subst hkEq
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, Or.inl ⟨m, hmk', pr,
          hpr.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, isOrdinal_omega.isTransitive _ hkW hmk'⟩, hpr,
          A, hAF, hprA, t, htA, hvT⟩⟩, poset.le_trans hvW hwU⟩
      · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr hC⟩, poset.le_refl u huP⟩
    obtain ⟨v, hvG, hvEn⟩ := hG.meets_dense En hEnM hEnDense
    obtain ⟨_, (⟨m, hmk, pr, _, hpr, A, _, hprA, t, htA, hvT⟩ | hIncomp)⟩ := ZFSet.mem_sep.mp hvEn
    · have htG : t ∈ G :=
        hG.upward hvG (ZFSet.pair_mem_prod.mp (poset.le_subset hvT)).2 hvT
      have hAEq : A = apply F (ZFSet.pair n m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) (hpr ▸ hprA)).symm
      have hmW := isOrdinal_omega.isTransitive _ hkW hmk
      have hnmG : ZFSet.pair n m ∈ g := by
        rw [← hτVal]
        exact (hFIff (ZFSet.pair n m) (ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩) G hG).mpr
          ⟨t, hAEq ▸ htA, htG⟩
      have hAppEq : apply g n = m := apply_eq_of_mem (isFunction_of_isFunc hgFunc) hnmG
      rw [hAppEq]
      exact fun x hx => (isOrdinal_omega.mem hkW).isTransitive _ hmk hx
    · exact (hIncomp (hG.toIsFilter.compat hvG hqG)).elim
  · -- Branch (b): contradiction since `(n, apply g n) ∈ g` has a witness `t ∈ G`.
    exfalso
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, hFFunc⟩ := (TransitiveModel.mem_funsIn hWWM (antichainsIn_mem poset)).mp hFFuns
    have hng := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hnW)
    have hmW : apply g n ∈ ZFSet.omega.{u} := apply_mem_codomain hgFunc hnW
    have hprIn : ZFSet.pair n (apply g n) ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
      ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩
    obtain ⟨t, htF, htG⟩ := (hFIff _ hprIn G hG).mp (hτVal.symm ▸ hng)
    have hprF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hprIn)
    exact hNoC (apply g n) hmW _ hprIn rfl _ (mem_ran.mpr ⟨_, hprF⟩) hprF t htF
      (hG.toIsFilter.compat hqG htG)

/-- **Random-real forcing preserves `𝔡 = ℵ₁`**: if `DominatingNumberEqAleph1In M` holds (for
instance under `CHIn M`), then `DominatingNumberEqAleph1In M[G]` holds in any generic extension
by `randomPoset M κ`. -/
theorem randomPoset_preserves_dominatingNumberEqAleph1 (M : CTM.{u}) {κ : ZFSet.{u}}
    {G : Set ZFSet.{u}} (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hD1 : DominatingNumberEqAleph1In M.carrier) :
    DominatingNumberEqAleph1In (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have hccc : HasCCC M.carrier poset := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  obtain ⟨𝒟, h𝒟M, ⟨e, heM, heInj⟩, h𝒟Sub, h𝒟Dom⟩ := hD1
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  refine ⟨𝒟, hSubMG h𝒟M, ⟨e, hSubMG heM, h1Eq ▸ heInj⟩, fun f hf => ?_, fun g hg => ?_⟩
  · have : TransitiveModel M.carrier := M.model
    have : TransitiveModel MG := (M.extend poset hG).model
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn (M := M.carrier) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mp (h𝒟Sub hf)
    exact (TransitiveModel.mem_funsIn (M := MG) TransitiveModel.omega_mem
      TransitiveModel.omega_mem).mpr ⟨hSubMG hfM, hfFunc⟩
  · obtain ⟨f₀, hf₀M, hgf₀⟩ := randomPoset_omega_omega_bounding M hκM hωκ hG g hg
    obtain ⟨f, hf𝒟, hf₀f⟩ := h𝒟Dom f₀ hf₀M
    obtain ⟨N₁, hN₁W, hLe₁⟩ := hgf₀
    obtain ⟨N₂, hN₂W, hLe₂⟩ := hf₀f
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁W
    obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂W
    have hSubNat : ∀ a b : ℕ, a ≤ b → zfNat.{u} a ⊆ zfNat.{u} b := fun a b hab x hx => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega a) hx)
      exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hx) hab)
    refine ⟨f, hf𝒟, zfNat (max n₁ n₂), zfNat_mem_omega (max n₁ n₂), fun n hnW hGe => ?_⟩
    have h1 := hLe₁ n hnW (fun x hx => hGe (hSubNat n₁ (max n₁ n₂) (le_max_left n₁ n₂) hx))
    have h2 := hLe₂ n hnW (fun x hx => hGe (hSubNat n₂ (max n₁ n₂) (le_max_right n₁ n₂) hx))
    exact fun x hx => h2 (h1 hx)

/-- Diagonal-agreement counting bound: if `i, j : Fin m → ℕ` have `j` injective and disjoint from
the range of `i`, and all values are `< N`, then at most `2^(N - m)` binary strings of length `N`
satisfy `v(i r) = v(j r)` for all `r : Fin m`. -/
private theorem rnd_diag_density_le {m N : ℕ} (i j : Fin m → ℕ)
    (hiLt : ∀ r : Fin m, i r < N) (hjLt : ∀ r : Fin m, j r < N)
    (hjInj : Function.Injective j) (hDisj : ∀ r₁ r₂ : Fin m, i r₁ ≠ j r₂) :
    ((Finset.univ.filter fun v : Fin N → Bool =>
        ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩).card : ℝ) / (2 : ℝ) ^ N ≤
      1 / (2 : ℝ) ^ m := by
  let EqFin := Finset.univ.filter fun v : Fin N → Bool =>
    ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩
  let J : Finset (Fin N) := Finset.univ.image fun r : Fin m => (⟨j r, hjLt r⟩ : Fin N)
  have hJCard : J.card = m := by
    rw [Finset.card_image_of_injective _ (fun r₁ r₂ h => hjInj (congrArg Fin.val h)),
      Finset.card_univ, Fintype.card_fin]
  let K : Finset (Fin N) := Finset.univ \ J
  have hKAdd : K.card + m = N := by
    have h1 := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ J)
    rw [Finset.card_univ, Fintype.card_fin, hJCard] at h1
    exact h1
  let φ : (Fin N → Bool) → ({ k : Fin N // k ∈ K } → Bool) := fun v k => v k.val
  have hInjOn : Set.InjOn φ (EqFin : Set (Fin N → Bool)) := by
    intro v₁ hv₁ v₂ hv₂ hEq
    have hv₁' := (Finset.mem_filter.mp hv₁).2
    have hv₂' := (Finset.mem_filter.mp hv₂).2
    funext t
    by_cases htK : t ∈ K
    · exact congrFun hEq ⟨t, htK⟩
    · have htJ : t ∈ J := by
        by_contra hNotJ
        exact htK (Finset.mem_sdiff.mpr ⟨Finset.mem_univ t, hNotJ⟩)
      obtain ⟨r, _, rfl⟩ := Finset.mem_image.mp htJ
      have hiK : (⟨i r, hiLt r⟩ : Fin N) ∈ K := by
        refine Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, fun hMem => ?_⟩
        obtain ⟨r', _, hEq'⟩ := Finset.mem_image.mp hMem
        exact hDisj r r' (congrArg Fin.val hEq').symm
      rw [← hv₁' r, ← hv₂' r]
      exact congrFun hEq ⟨⟨i r, hiLt r⟩, hiK⟩
  have hCardLe : EqFin.card ≤ 2 ^ K.card := by
    have h1 : EqFin.card ≤ (Finset.univ : Finset ({ k : Fin N // k ∈ K } → Bool)).card :=
      Finset.card_le_card_of_injOn φ (fun _ _ => Finset.mem_univ _) hInjOn
    rw [Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_coe] at h1
    exact h1
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  calc (EqFin.card : ℝ) * (2 : ℝ) ^ m
      ≤ ((2 ^ K.card : ℕ) : ℝ) * (2 : ℝ) ^ m := by
        gcongr
    _ = (2 : ℝ) ^ (K.card + m) := by push_cast; rw [pow_add]
    _ = (2 : ℝ) ^ N := by rw [hKAdd]

/-- Helper for `rnd_diff_dense`: extends the support injection `e₀` to an injection `e : ω ↪ κ`
whose range covers `ran e₀ ∪ {π(α, n) | n ∈ ω} ∪ {π(β, n) | n ∈ ω}`. -/
private theorem rnd_diff_extend_support {κ π α β e₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) (hβκ : β ∈ κ)
    (he₀M : e₀ ∈ M) (he₀Inj : IsInjection ZFSet.omega.{u} κ e₀)
    (hCov₀ : ZFSet.omega.{u} ⊆ ran e₀) :
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e₀ ⊆ ran e ∧
      ∀ γ ∈ κ, (γ = α ∨ γ = β) → ∀ n : ℕ,
        apply π (ZFSet.pair γ (zfNat.{u} n)) ∈ ran e := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hκM hW
  have hαM : α ∈ M := TransitiveModel.trans hκM hακ
  have hβM : β ∈ M := TransitiveModel.trans hκM hβκ
  let U := ZFSet.sep (fun x =>
      (∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e₀) ∨
      (∃ n ∈ ZFSet.omega.{u}, ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u},
        (pr = ZFSet.pair α n ∨ pr = ZFSet.pair β n) ∧ ZFSet.pair pr x ∈ π)) κ
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ i ∈ ρ 1, ZFSet.pair i (ρ 0) ∈ ρ 2) ∨
        (∃ n ∈ ρ 1, ∃ pr ∈ ρ 3, (pr = ZFSet.pair (ρ 4) n ∨ pr = ZFSet.pair (ρ 5) n) ∧
          ZFSet.pair pr (ρ 0) ∈ ρ 6)) :=
      (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).or
        (PureDelta0.bex 1 (PureDelta0.bex 4 (((PureDelta0.isPair 6 1 0).or
          (PureDelta0.isPair 7 1 0)).and (PureDelta0.pair_mem 0 2 8))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, e₀, ZFSet.prod κ ZFSet.omega.{u}, α, β, π]
      (by simp [hW, he₀M, hκWM, hαM, hβM, hπM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  have hUCnt : IsCountableIn M U := by
    let ranE0 := ran e₀
    have hRan0M : ranE0 ∈ M := ran_mem he₀M
    have hRan0Cnt : IsCountableIn M ranE0 := by
      let invE := ZFSet.sep (fun q => ∃ x ∈ ranE0, ∃ i ∈ ZFSet.omega.{u},
        q = ZFSet.pair x i ∧ ZFSet.pair i x ∈ e₀) (ZFSet.prod ranE0 ZFSet.omega.{u})
      have hInvM : invE ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ i ∈ ρ 2, ρ 0 = ZFSet.pair x i ∧ ZFSet.pair i x ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.pair_mem 0 1 5)))
        have hD1 := hRaw.toDefinable1 (M := M) [ranE0, ZFSet.omega.{u}, e₀]
          (by simp [hRan0M, hW, he₀M])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hRan0M hW)
      refine ⟨invE, hInvM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ i _ h1 h2 => ?_⟩
      · obtain ⟨i, hix⟩ := mem_ran.mp hx
        have hiW := (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).1
        refine ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hiW⟩, x, hx, i, hiW, rfl, hix⟩,
          fun i' hi' => ?_⟩
        obtain ⟨_, _, _, i'', hi'', hEq, hi''x⟩ := ZFSet.mem_sep.mp hi'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact he₀Inj.2 i' hi'' i hiW x (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2 hi''x hix
      · obtain ⟨_, _, _, _, _, hEq1, h1e⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hEq2, h2e⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        exact (apply_eq_of_mem (isFunction_of_isFunc he₀Inj.1) h1e).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc he₀Inj.1) h2e)
    let ASet := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
      ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u}, pr = ZFSet.pair α n ∧ ZFSet.pair pr x ∈ π) κ
    let BSet := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
      ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u}, pr = ZFSet.pair β n ∧ ZFSet.pair pr x ∈ π) κ
    have hMkSet : ∀ γ ∈ κ, ∀ S, S = ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
        ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u}, pr = ZFSet.pair γ n ∧ ZFSet.pair pr x ∈ π) κ →
        S ∈ M ∧ IsCountableIn M S := by
      intro γ hγκ S rfl
      have hγM : γ ∈ M := TransitiveModel.trans hκM hγκ
      have hSM : ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u},
          ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u},
            pr = ZFSet.pair γ n ∧ ZFSet.pair pr x ∈ π) κ ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ pr ∈ ρ 2, pr = ZFSet.pair (ρ 3) n ∧ ZFSet.pair pr (ρ 0) ∈ ρ 4) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
            (PureDelta0.pair_mem 0 2 6)))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, γ, π]
          (by simp [hW, hκWM, hγM, hπM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hκM
      let f := ZFSet.sep (fun q => ∃ x ∈ κ, ∃ n ∈ ZFSet.omega.{u},
        q = ZFSet.pair x n ∧ ∃ pr ∈ ZFSet.prod κ ZFSet.omega.{u},
          pr = ZFSet.pair γ n ∧ ZFSet.pair pr x ∈ π) (ZFSet.prod κ ZFSet.omega.{u})
      have hfM : f ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair x n ∧
              ∃ pr ∈ ρ 3, pr = ZFSet.pair (ρ 4) n ∧ ZFSet.pair pr x ∈ ρ 5) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.isPair 7 1 0).and (PureDelta0.pair_mem 0 2 8)))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [κ, ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, γ, π]
          (by simp [hκM, hW, hκWM, hγM, hπM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hκWM
      refine ⟨hSM, f, hfM, ⟨fun q hq => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ n _ h1 h2 => ?_⟩
      · obtain ⟨_, x, hxκ, n, hnW, rfl, pr, hpr, hprEq, hprx⟩ := ZFSet.mem_sep.mp hq
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hxκ, n, hnW, pr, hpr, hprEq, hprx⟩, hnW⟩
      · obtain ⟨hxκ, n, hnW, pr, hpr, rfl, hprx⟩ := ZFSet.mem_sep.mp hx
        refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxκ, hnW⟩, x, hxκ, n, hnW, rfl,
          _, hpr, rfl, hprx⟩, fun n' hn' => ?_⟩
        obtain ⟨_, _, _, n'', hn'', hEq, pr', hpr', rfl, hprx'⟩ := ZFSet.mem_sep.mp hn'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp (hπInj.2 _ hpr _ hpr' x hxκ hprx hprx')).2.symm
      · obtain ⟨_, _, _, _, _, hEq1, pr₁, hpr₁, rfl, h1π⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hEq2, pr₂, hpr₂, rfl, h2π⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        exact (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) h1π).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) h2π)
    obtain ⟨hAM, hACnt⟩ := hMkSet α hακ ASet rfl
    obtain ⟨hBM, hBCnt⟩ := hMkSet β hβκ BSet rfl
    have hABCnt := isCountableIn_union hAM hBM hACnt hBCnt
    have hAllM := TransitiveModel.union_mem hRan0M (TransitiveModel.union_mem hAM hBM)
    have hAllCnt := isCountableIn_union hRan0M (TransitiveModel.union_mem hAM hBM) hRan0Cnt hABCnt
    have hUSub : U ⊆ ranE0 ∪ (ASet ∪ BSet) := fun x hx => by
      obtain ⟨hxκ, (⟨i, _, hix⟩ | ⟨n, hnW, pr, hpr, (hEq | hEq), hprx⟩)⟩ := ZFSet.mem_sep.mp hx
      · exact ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨i, hix⟩))
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_sep.mpr ⟨hxκ, n, hnW, pr, hpr, hEq, hprx⟩))))
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
          (Or.inr (ZFSet.mem_sep.mpr ⟨hxκ, n, hnW, pr, hpr, hEq, hprx⟩))))
    exact hasInjectionIn_trans hUM hAllM hW (hasInjectionIn_of_subset hUM hUSub) hAllCnt
  have hRan0SubU : ran e₀ ⊆ U := fun x hx => by
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2,
      Or.inl ⟨i, (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).1, hix⟩⟩
  obtain ⟨e, heFuns, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => hRan0SubU (hCov₀ hx)) ZFSet.sep_subset hUCnt
  refine ⟨e, heFuns, heInj, hRanE ▸ hRan0SubU, fun γ hγκ hγ n => ?_⟩
  have hpr : ZFSet.pair γ (zfNat.{u} n) ∈ ZFSet.prod κ ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨hγκ, zfNat_mem_omega n⟩
  have hxκ : apply π (ZFSet.pair γ (zfNat.{u} n)) ∈ κ := apply_mem_codomain hπInj.1 hpr
  have hprx := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpr)
  rw [hRanE]
  exact ZFSet.mem_sep.mpr ⟨hxκ, Or.inr ⟨zfNat n, zfNat_mem_omega n, _, hpr,
    hγ.elim (fun h => Or.inl (by rw [h])) (fun h => Or.inr (by rw [h])), hprx⟩⟩

/-- Measure pigeonhole for `rnd_diff_dense`: if `S` is a tree with `1 / 2^m < rndMeas S` (`m > 0`)
and `i, j : Fin m → ℕ` have `j` injective and disjoint from the range of `i`, then for some `r`,
either the subtree forbidding `(i r, 0), (j r, 1)` or the subtree forbidding `(i r, 1), (j r, 0)`
has strictly positive measure. -/
private theorem rnd_exists_disagree_tree_pos {S : ZFSet.{u}} {m : ℕ} (hmPos : 0 < m)
    (hSPr : rndIsPrunedTree S) (hPowLt : 1 / (2 : ℝ) ^ m < rndMeas S)
    (i j : Fin m → ℕ) (hjInj : Function.Injective j) (hDisj : ∀ r₁ r₂ : Fin m, i r₁ ≠ j r₂) :
    ∃ r : Fin m,
      0 < rndMeas (ZFSet.sep (fun s =>
            ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 0) ∉ s ∧
            ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 1) ∉ s) S) ∨
      0 < rndMeas (ZFSet.sep (fun s =>
            ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 1) ∉ s ∧
            ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 0) ∉ s) S) := by
  let D10 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 0) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 1) ∉ s) S
  let D01 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 1) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 0) ∉ s) S
  have hDTree : ∀ k₁ k₂ b₁ b₂ : ℕ, rndIsTree (ZFSet.sep (fun s =>
      ZFSet.pair (zfNat.{u} k₁) (zfNat.{u} b₁) ∉ s ∧
      ZFSet.pair (zfNat.{u} k₂) (zfNat.{u} b₂) ∉ s) S) := fun k₁ k₂ b₁ b₂ =>
    ⟨fun s hs => hSPr.1.1 (ZFSet.sep_subset hs), fun s hs len hlen hSub => by
      obtain ⟨hsS, h1, h2⟩ := ZFSet.mem_sep.mp hs
      exact ZFSet.mem_sep.mpr ⟨hSPr.1.2 s hsS len hlen hSub,
        fun h => h1 (ZFSet.sep_subset h), fun h => h2 (ZFSet.sep_subset h)⟩⟩
  by_contra hAllZero
  push Not at hAllZero
  have hZero : ∀ r : Fin m, rndMeas (D10 r) = 0 ∧ rndMeas (D01 r) = 0 := fun r =>
    ⟨le_antisymm (hAllZero r).1 (rndMeas_nonneg _),
     le_antisymm (hAllZero r).2 (rndMeas_nonneg _)⟩
  let ε := (rndMeas S - 1 / (2 : ℝ) ^ m) / (2 * (m : ℝ))
  have hεPos : 0 < ε := by
    have hmRPos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hmPos
    have hNum : 0 < rndMeas S - 1 / (2 : ℝ) ^ m := by linarith
    positivity
  have hN1 : ∀ r : Fin m, ∃ N1, rndDensity (D10 r) N1 < ε := fun r =>
    exists_rndDensity_lt ((hZero r).1.symm ▸ hεPos)
  have hN2 : ∀ r : Fin m, ∃ N2, rndDensity (D01 r) N2 < ε := fun r =>
    exists_rndDensity_lt ((hZero r).2.symm ▸ hεPos)
  let N1 : Fin m → ℕ := fun r => Classical.choose (hN1 r)
  let N2 : Fin m → ℕ := fun r => Classical.choose (hN2 r)
  let N := max (Finset.univ.sup (fun r : Fin m => max (i r) (j r)) + 1)
    (max (Finset.univ.sup N1) (Finset.univ.sup N2))
  have hiLt : ∀ r : Fin m, i r < N := fun r => by
    have h1 : i r ≤ max (i r) (j r) := le_max_left _ _
    have h2 : max (i r) (j r) ≤ Finset.univ.sup (fun r : Fin m => max (i r) (j r)) :=
      Finset.le_sup (f := fun r : Fin m => max (i r) (j r)) (Finset.mem_univ r)
    have h3 : Finset.univ.sup (fun r : Fin m => max (i r) (j r)) + 1 ≤ N := le_max_left _ _
    omega
  have hjLt : ∀ r : Fin m, j r < N := fun r => by
    have h1 : j r ≤ max (i r) (j r) := le_max_right _ _
    have h2 : max (i r) (j r) ≤ Finset.univ.sup (fun r : Fin m => max (i r) (j r)) :=
      Finset.le_sup (f := fun r : Fin m => max (i r) (j r)) (Finset.mem_univ r)
    have h3 : Finset.univ.sup (fun r : Fin m => max (i r) (j r)) + 1 ≤ N := le_max_left _ _
    omega
  let EqFin := Finset.univ.filter fun v : Fin N → Bool =>
    ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩
  have hCov : rndLevelSet S N ⊆ EqFin ∪
      Finset.univ.biUnion (fun r : Fin m => rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N) := by
    intro v hv
    by_cases hEqAll : ∀ r : Fin m, v ⟨i r, hiLt r⟩ = v ⟨j r, hjLt r⟩
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨Finset.mem_univ v, hEqAll⟩)
    · push Not at hEqAll
      obtain ⟨r, hrNe⟩ := hEqAll
      refine Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨r, Finset.mem_univ r, ?_⟩)
      have hNotPair : ∀ (k : Fin N) (b : Bool), v k ≠ b →
          ZFSet.pair (zfNat.{u} k.val) (if b then zfNat.{u} 1 else zfNat.{u} 0) ∉
            rndOfFinBool.{u} v := by
        intro k b hNeB hMem
        obtain ⟨k', hkEq, hbEq⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hMem
        have hkSame : k' = k := Fin.ext (zfNat_injective hkEq).symm
        subst hkSame
        cases hvk : v k' <;> cases hb : b
        · exact hNeB (hvk.trans hb.symm)
        · rw [hvk, hb] at hbEq; exact Nat.one_ne_zero (zfNat_injective hbEq)
        · rw [hvk, hb] at hbEq; exact Nat.zero_ne_one (zfNat_injective hbEq)
        · exact hNeB (hvk.trans hb.symm)
      cases hvi : v ⟨i r, hiLt r⟩ <;> cases hvj : v ⟨j r, hjLt r⟩
      · exact (hrNe (hvi.trans hvj.symm)).elim
      · refine Finset.mem_union_right _ (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr
          ⟨mem_rndLevelSet.mp hv, ?_, ?_⟩))
        · simpa using hNotPair ⟨i r, hiLt r⟩ true (by rw [hvi]; decide)
        · simpa using hNotPair ⟨j r, hjLt r⟩ false (by rw [hvj]; decide)
      · refine Finset.mem_union_left _ (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr
          ⟨mem_rndLevelSet.mp hv, ?_, ?_⟩))
        · simpa using hNotPair ⟨i r, hiLt r⟩ false (by rw [hvi]; decide)
        · simpa using hNotPair ⟨j r, hjLt r⟩ true (by rw [hvj]; decide)
      · exact (hrNe (hvi.trans hvj.symm)).elim
  have hCard : (rndLevelSet S N).card ≤ EqFin.card +
      ∑ r : Fin m, ((rndLevelSet (D10 r) N).card + (rndLevelSet (D01 r) N).card) := by
    calc (rndLevelSet S N).card
        ≤ (EqFin ∪ Finset.univ.biUnion fun r : Fin m =>
            rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N).card := Finset.card_le_card hCov
      _ ≤ EqFin.card + (Finset.univ.biUnion fun r : Fin m =>
            rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N).card := Finset.card_union_le _ _
      _ ≤ EqFin.card + ∑ r : Fin m, (rndLevelSet (D10 r) N ∪ rndLevelSet (D01 r) N).card :=
            Nat.add_le_add_left Finset.card_biUnion_le _
      _ ≤ EqFin.card + ∑ r : Fin m, ((rndLevelSet (D10 r) N).card +
            (rndLevelSet (D01 r) N).card) :=
            Nat.add_le_add_left (Finset.sum_le_sum fun r _ => Finset.card_union_le _ _) _
  have hCast : ((rndLevelSet S N).card : ℝ) ≤ (EqFin.card : ℝ) +
      ∑ r : Fin m, (((rndLevelSet (D10 r) N).card : ℝ) + ((rndLevelSet (D01 r) N).card : ℝ)) := by
    have hC := (Nat.cast_le (α := ℝ)).mpr hCard; push_cast at hC; exact hC
  have hDens : rndDensity S N ≤ (EqFin.card : ℝ) / (2 : ℝ) ^ N +
      ∑ r : Fin m, (rndDensity (D10 r) N + rndDensity (D01 r) N) := by
    have hDiv := div_le_div_of_nonneg_right hCast (by positivity : (0 : ℝ) ≤ (2 : ℝ) ^ N)
    rw [add_div, Finset.sum_div] at hDiv
    refine le_trans hDiv (add_le_add (le_refl _) (le_of_eq (Finset.sum_congr rfl fun r _ => ?_)))
    unfold rndDensity; rw [add_div]
  have hSumLt : ∑ r : Fin m, (rndDensity (D10 r) N + rndDensity (D01 r) N) <
      rndMeas S - 1 / (2 : ℝ) ^ m := by
    have hTerm : ∀ r : Fin m, rndDensity (D10 r) N + rndDensity (D01 r) N < 2 * ε := fun r => by
      have h1 : rndDensity (D10 r) N < ε := lt_of_le_of_lt
        (rndDensity_antitone (hDTree (i r) (j r) 0 1)
          (le_trans (Finset.le_sup (Finset.mem_univ r))
            (le_trans (le_max_left _ _) (le_max_right _ _))))
        (Classical.choose_spec (hN1 r))
      have h2 : rndDensity (D01 r) N < ε := lt_of_le_of_lt
        (rndDensity_antitone (hDTree (i r) (j r) 1 0)
          (le_trans (Finset.le_sup (Finset.mem_univ r))
            (le_trans (le_max_right _ _) (le_max_right _ _))))
        (Classical.choose_spec (hN2 r))
      linarith
    have hNonempty : (Finset.univ : Finset (Fin m)).Nonempty := ⟨⟨0, hmPos⟩, Finset.mem_univ _⟩
    calc ∑ r : Fin m, (rndDensity (D10 r) N + rndDensity (D01 r) N)
        < ∑ _r : Fin m, (2 * ε) := Finset.sum_lt_sum_of_nonempty hNonempty fun r _ => hTerm r
      _ = (m : ℝ) * (2 * ε) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      _ = rndMeas S - 1 / (2 : ℝ) ^ m := by
        dsimp only [ε]; have hmRPos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hmPos
        field_simp
  have hDiag := rnd_diag_density_le i j hiLt hjLt hjInj hDisj
  have hSM_le := rndMeas_le_density S N
  linarith

/-- Density lemma for separating two generic random reals `α ≠ β`: below any condition `p₀ ∈ P`,
there is an extension `(e, Q) ≤ p₀` that forces opposite bits at `π(α, n)` and `π(β, n)` for some
`n ∈ ω`. -/
private theorem rnd_diff_dense {κ π α β p₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hακ : α ∈ κ) (hβκ : β ∈ κ) (hNe : α ≠ β)
    (hp₀ : p₀ ∈ (randomPoset M κ hκM hωκ).P) :
    let poset := randomPoset M κ hκM hωκ
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      ∃ Q ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
        ZFSet.pair e Q ∈ poset.P ∧ poset.Le (ZFSet.pair e Q) p₀ ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
          ZFSet.pair i (apply π (ZFSet.pair α n)) ∈ e ∧
          ZFSet.pair j (apply π (ZFSet.pair β n)) ∈ e ∧
          ((∀ s ∈ Q, ZFSet.pair i (zfNat.{u} 0) ∉ s ∧ ZFSet.pair j (zfNat.{u} 1) ∉ s) ∨
           (∀ s ∈ Q, ZFSet.pair i (zfNat.{u} 1) ∉ s ∧ ZFSet.pair j (zfNat.{u} 0) ∉ s)) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨e₀, he₀F, T₀, hT₀P, rfl, he₀Inj, hCov₀, hPr₀, hPos₀⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  obtain ⟨e, heFuns, heInj, hRan0Sub, hCovAB⟩ :=
    rnd_diff_extend_support hκM hπM hπInj hακ hβκ he₀M he₀Inj hCov₀
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heFuns).1
  let S := rndPullbackTree e₀ e T₀
  have hSM : S ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hSPr : rndIsPrunedTree S := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  have hSPos : 0 < rndMeas S := by
    rw [rndMeas_rndPullbackTree he₀Inj heInj hRan0Sub hPr₀]; exact hPos₀
  obtain ⟨m, hmGt⟩ := exists_nat_gt (1 / rndMeas S)
  have hmPos : 0 < m := by
    by_contra hm0; push Not at hm0
    have hmEq : m = 0 := Nat.eq_zero_of_le_zero hm0
    rw [hmEq, Nat.cast_zero] at hmGt
    have : (0 : ℝ) < 1 / rndMeas S := by positivity
    linarith
  have hPowLt : 1 / (2 : ℝ) ^ m < rndMeas S := by
    have h2m : (m : ℝ) < (2 : ℝ) ^ m := by exact_mod_cast Nat.lt_two_pow_self
    have hmRPos : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hmPos
    have h1 : 1 / (2 : ℝ) ^ m < 1 / (m : ℝ) :=
      div_lt_div_of_pos_left one_pos hmRPos h2m
    have h2 : 1 / (m : ℝ) < rndMeas S := (div_lt_iff₀ hmRPos).mpr (by
      have := (div_lt_iff₀ hSPos).mp hmGt; linarith)
    exact lt_trans h1 h2
  have hExIdx : ∀ γ ∈ κ, (γ = α ∨ γ = β) → ∀ r : Fin m,
      ∃ k : ℕ, ZFSet.pair (zfNat.{u} k) (apply π (ZFSet.pair γ (zfNat.{u} r.val))) ∈ e := by
    intro γ hγκ hγ r
    obtain ⟨kW, hkW⟩ := mem_ran.mp (hCovAB γ hγκ hγ r.val)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heInj.1.1 hkW)).1
    exact ⟨k, hkW⟩
  let i : Fin m → ℕ := fun r => Classical.choose (hExIdx α hακ (Or.inl rfl) r)
  let j : Fin m → ℕ := fun r => Classical.choose (hExIdx β hβκ (Or.inr rfl) r)
  have hiSpec : ∀ r, ZFSet.pair (zfNat.{u} (i r)) (apply π (ZFSet.pair α (zfNat.{u} r.val))) ∈ e :=
    fun r => Classical.choose_spec (hExIdx α hακ (Or.inl rfl) r)
  have hjSpec : ∀ r, ZFSet.pair (zfNat.{u} (j r)) (apply π (ZFSet.pair β (zfNat.{u} r.val))) ∈ e :=
    fun r => Classical.choose_spec (hExIdx β hβκ (Or.inr rfl) r)
  have hjInj : Function.Injective j := fun r₁ r₂ hEq => by
    have h1 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hjSpec r₁)
    have h2 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hjSpec r₂)
    have hVal : apply π (ZFSet.pair β (zfNat.{u} r₁.val)) =
        apply π (ZFSet.pair β (zfNat.{u} r₂.val)) := by rw [← h1, hEq, h2]
    have hPair := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hβκ, zfNat_mem_omega r₁.val⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hβκ, zfNat_mem_omega r₂.val⟩) hVal
    exact Fin.ext (zfNat_injective (ZFSet.pair_inj.mp hPair).2)
  have hDisj : ∀ r₁ r₂ : Fin m, i r₁ ≠ j r₂ := fun r₁ r₂ hEq => by
    have h1 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hiSpec r₁)
    have h2 := apply_eq_of_mem (isFunction_of_isFunc heInj.1) (hjSpec r₂)
    have hVal : apply π (ZFSet.pair α (zfNat.{u} r₁.val)) =
        apply π (ZFSet.pair β (zfNat.{u} r₂.val)) := by rw [← h1, hEq, h2]
    have hPair := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega r₁.val⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hβκ, zfNat_mem_omega r₂.val⟩) hVal
    exact hNe (ZFSet.pair_inj.mp hPair).1
  let D10 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 0) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 1) ∉ s) S
  let D01 (r : Fin m) := ZFSet.sep (fun s =>
    ZFSet.pair (zfNat.{u} (i r)) (zfNat.{u} 1) ∉ s ∧
    ZFSet.pair (zfNat.{u} (j r)) (zfNat.{u} 0) ∉ s) S
  have hDMem : ∀ k₁ k₂ b₁ b₂ : ℕ,
      ZFSet.sep (fun s => ZFSet.pair (zfNat.{u} k₁) (zfNat.{u} b₁) ∉ s ∧
        ZFSet.pair (zfNat.{u} k₂) (zfNat.{u} b₂) ∉ s) S ∈ M := fun k₁ k₂ b₁ b₂ => by
    have hk₁M : zfNat.{u} k₁ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k₁)
    have hk₂M : zfNat.{u} k₂ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k₂)
    have hb₁M : zfNat.{u} b₁ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega b₁)
    have hb₂M : zfNat.{u} b₂ ∈ M := TransitiveModel.trans hW (zfNat_mem_omega b₂)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ¬ (ZFSet.pair (ρ 1) (ρ 2) ∈ ρ 0) ∧ ¬ (ZFSet.pair (ρ 3) (ρ 4) ∈ ρ 0)) :=
      (PureDelta0.pair_mem 1 2 0).not.and (PureDelta0.pair_mem 3 4 0).not
    have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k₁, zfNat.{u} b₁, zfNat.{u} k₂, zfNat.{u} b₂]
      (by simp [hk₁M, hb₁M, hk₂M, hb₂M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hSM
  have hDTree : ∀ k₁ k₂ b₁ b₂ : ℕ, rndIsTree (ZFSet.sep (fun s =>
      ZFSet.pair (zfNat.{u} k₁) (zfNat.{u} b₁) ∉ s ∧
      ZFSet.pair (zfNat.{u} k₂) (zfNat.{u} b₂) ∉ s) S) := fun k₁ k₂ b₁ b₂ =>
    ⟨fun s hs => hSPr.1.1 (ZFSet.sep_subset hs), fun s hs len hlen hSub => by
      obtain ⟨hsS, h1, h2⟩ := ZFSet.mem_sep.mp hs
      exact ZFSet.mem_sep.mpr ⟨hSPr.1.2 s hsS len hlen hSub,
        fun h => h1 (ZFSet.sep_subset h), fun h => h2 (ZFSet.sep_subset h)⟩⟩
  obtain ⟨r, hPos⟩ := rnd_exists_disagree_tree_pos hmPos hSPr hPowLt i j hjInj hDisj
  rcases hPos with hPos10 | hPos01
  · let Q := rndPrune (D10 r)
    have hQM : Q ∈ M := rndPrune_mem (hDMem (i r) (j r) 0 1)
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos (hDTree (i r) (j r) 0 1) hPos10
    have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune (hDTree (i r) (j r) 0 1)]; exact hPos10
    have hQPow : Q ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩
    have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heFuns, Q, hQPow, rfl, heInj, fun x hx => hRan0Sub (hCov₀ hx), hQPr, hQPos⟩
    have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0Sub, fun s hs =>
        ZFSet.sep_subset (ZFSet.sep_subset hs)⟩
    exact ⟨e, heFuns, Q, hQPow, hQP, hQLe, zfNat r.val, zfNat_mem_omega r.val,
      zfNat (i r), zfNat_mem_omega (i r), zfNat (j r), zfNat_mem_omega (j r),
      hiSpec r, hjSpec r, Or.inl fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩
  · let Q := rndPrune (D01 r)
    have hQM : Q ∈ M := rndPrune_mem (hDMem (i r) (j r) 1 0)
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos (hDTree (i r) (j r) 1 0) hPos01
    have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune (hDTree (i r) (j r) 1 0)]; exact hPos01
    have hQPow : Q ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨hQM, hQPr.1.1⟩
    have hQP : ZFSet.pair e Q ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heFuns, Q, hQPow, rfl, heInj, fun x hx => hRan0Sub (hCov₀ hx), hQPr, hQPos⟩
    have hQLe : poset.Le (ZFSet.pair e Q) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hQP, hp₀, hRan0Sub, fun s hs =>
        ZFSet.sep_subset (ZFSet.sep_subset hs)⟩
    exact ⟨e, heFuns, Q, hQPow, hQP, hQLe, zfNat r.val, zfNat_mem_omega r.val,
      zfNat (i r), zfNat_mem_omega (i r), zfNat (j r), zfNat_mem_omega (j r),
      hiSpec r, hjSpec r, Or.inr fun s hs => (ZFSet.mem_sep.mp (ZFSet.sep_subset hs)).2⟩

/-- Two compatible conditions in `randomPoset M κ` cannot force opposite bits at the same
coordinate `x ∈ κ`. -/
private theorem rnd_forces_bit_consistent {κ e₁ T₁ e₂ T₂ i j x : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hCompat : (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e₁ T₁) (ZFSet.pair e₂ T₂))
    (hi : i ∈ ZFSet.omega.{u}) (hj : j ∈ ZFSet.omega.{u})
    (hix : ZFSet.pair i x ∈ e₁) (hjx : ZFSet.pair j x ∈ e₂)
    (hForb0 : ∀ s ∈ T₁, ZFSet.pair i (zfNat.{u} 0) ∉ s)
    (hForb1 : ∀ s ∈ T₂, ZFSet.pair j (zfNat.{u} 1) ∉ s) : False := by
  obtain ⟨u, huP, huLe1, huLe2⟩ := hCompat
  obtain ⟨eu, _, Tu, _, rfl, heuInj, _, hPru, hPosu⟩ := (mem_randomPoset_P hκM hωκ).mp huP
  obtain ⟨_, _, hRan1, hSub1⟩ := (randomPoset_le_iff hκM hωκ).mp huLe1
  obtain ⟨_, _, hRan2, hSub2⟩ := (randomPoset_le_iff hκM hωκ).mp huLe2
  have hxRan1 : x ∈ ran e₁ := mem_ran.mpr ⟨i, hix⟩
  have hxRan2 : x ∈ ran e₂ := mem_ran.mpr ⟨j, hjx⟩
  obtain ⟨lW, hlx⟩ := mem_ran.mp (hRan1 hxRan1)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heuInj.1.1 hlx)).1
  have hDensPos : 0 < rndDensity Tu (l + 1) := lt_of_lt_of_le hPosu (rndMeas_le_density Tu (l + 1))
  have hCardPos : 0 < (rndLevelSet Tu (l + 1)).card := by
    by_contra h0; push Not at h0
    have hEq0 : (rndLevelSet Tu (l + 1)).card = 0 := Nat.eq_zero_of_le_zero h0
    unfold rndDensity at hDensPos; rw [hEq0, Nat.cast_zero, zero_div] at hDensPos
    exact lt_irrefl 0 hDensPos
  obtain ⟨v, hv⟩ := Finset.card_pos.mp hCardPos
  let t := rndOfFinBool.{u} v
  have htTu : t ∈ Tu := mem_rndLevelSet.mp hv
  have hDomT : dom t = zfNat.{u} (l + 1) := (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).2
  have hlDom : zfNat.{u} l ∈ dom t := hDomT.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self l)
  obtain ⟨iv, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hj
  have hMemBit : ∀ b : Bool, v ⟨l, Nat.lt_succ_self l⟩ = b →
      ZFSet.pair (zfNat.{u} l) (if b then zfNat.{u} 1 else zfNat.{u} 0) ∈ t := fun b hb =>
    (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨l, Nat.lt_succ_self l⟩, rfl, by rw [hb]; rfl⟩
  cases hvl : v ⟨l, Nat.lt_succ_self l⟩
  · have ht0 : ZFSet.pair (zfNat.{u} l) (zfNat.{u} 0) ∈ t := by simpa using hMemBit false hvl
    obtain ⟨s₁, hs₁T, _, hs₁Rel⟩ :=
      (ZFSet.mem_sep.mp (hSub1 htTu)).2 (zfNat (iv + 1)) (zfNat_mem_omega (iv + 1))
    exact hForb0 s₁ hs₁T (hs₁Rel (zfNat l) hlDom (zfNat iv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self iv))
      x hxRan1 hlx hix (zfNat 0) (zfNat_mem_iff.mpr (by omega)) ht0)
  · have ht1 : ZFSet.pair (zfNat.{u} l) (zfNat.{u} 1) ∈ t := by simpa using hMemBit true hvl
    obtain ⟨s₂, hs₂T, _, hs₂Rel⟩ :=
      (ZFSet.mem_sep.mp (hSub2 htTu)).2 (zfNat (jv + 1)) (zfNat_mem_omega (jv + 1))
    exact hForb1 s₂ hs₂T (hs₂Rel (zfNat l) hlDom (zfNat jv)
      (zfNat_mem_iff.mpr (Nat.lt_succ_self jv))
      x hxRan2 hlx hjx (zfNat 1) (zfNat_mem_iff.mpr (by omega)) ht1)

/-- **`randomPoset M κ` adds `κ` distinct random reals**: if `κ × ω` injects into `κ` in `M`, then
`κ` injects into `𝒫^{M[G]}(ω)` in any generic extension `M[G]` by `randomPoset M κ`. -/
theorem randomPoset_adds_kappa_reals (M : CTM.{u}) {κ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hProdInj : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ)
    (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let MG := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  dsimp only
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hFunsM : TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ ∈ M.carrier :=
    TransitiveModel.funsIn_mem (M := M.carrier) hWM hκM
  have hPowBM : TransitiveModel.powersetIn M.carrier rndBinSeqs.{u} ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (M := M.carrier) hBM
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem (M := M.carrier) hκM hWM
  have h0M : zfNat.{u} 0 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  obtain ⟨π, hπM, hπInj⟩ := hProdInj
  let GSet := genericSet poset G
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hMemGSet : ∀ p, p ∈ GSet ↔ p ∈ G := fun _ => mem_genericSet hG.subset
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem (M := MG)
  have hPowWMG : TransitiveModel.powersetIn MG ZFSet.omega.{u} ∈ MG :=
    TransitiveModel.powersetIn_mem (M := MG) hWMG
  let realOf (α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n =>
    ∃ p ∈ GSet, ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
            ∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 0) ∈ s)) ZFSet.omega.{u}
  have hRealPow : ∀ α ∈ κ, realOf α ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u} := by
    intro α hακ
    have hαMG : α ∈ MG := hSubMG (TransitiveModel.trans (M := M.carrier) hκM hακ)
    have hRealMG : realOf α ∈ MG := by
      have : TransitiveModel MG := (M.extend poset hG).model
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ e ∈ ρ 2, ∃ T ∈ ρ 3, p = ZFSet.pair e T ∧
            ∃ i ∈ ρ 4, ∃ pa ∈ ρ 5, pa = ZFSet.pair (ρ 6) (ρ 0) ∧
              ∃ x ∈ ρ 7, ZFSet.pair pa x ∈ ρ 8 ∧ ZFSet.pair i x ∈ e ∧
                ∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 11 5 0).and
            (PureDelta0.bex 12 ((PureDelta0.pair_mem 1 0 14).and ((PureDelta0.pair_mem 2 0 4).and
              (PureDelta0.ball 3 (PureDelta0.pair_mem 3 16 0).not))))))))))
      have hD1 := hRaw.toDefinable1 (M := MG)
        [GSet, TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
          TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
          ZFSet.prod κ ZFSet.omega.{u}, α, κ, π, zfNat.{u} 0]
        (by simp [hGSetMG, hSubMG hFunsM, hSubMG hPowBM, hWMG, hSubMG hκWM, hαMG, hSubMG hκM,
          hSubMG hπM, hSubMG h0M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hWMG
    exact (TransitiveModel.mem_powersetIn (M := MG) hWMG).mpr ⟨hRealMG, ZFSet.sep_subset⟩
  let R := ZFSet.sep (fun pr =>
    ∃ α ∈ κ, ∃ r ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u}, pr = ZFSet.pair α r ∧
      ∀ n ∈ ZFSet.omega.{u}, (n ∈ r ↔
        ∃ p ∈ GSet, ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
          ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
            ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
              ∃ x ∈ κ, ZFSet.pair pa x ∈ π ∧ ZFSet.pair i x ∈ e ∧
                ∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 0) ∈ s)))
    (ZFSet.prod κ (TransitiveModel.powersetIn MG ZFSet.omega.{u}))
  have hRMG : R ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair α r ∧
          ∀ n ∈ ρ 3, (n ∈ r ↔
            ∃ p ∈ ρ 4, ∃ e ∈ ρ 5, ∃ T ∈ ρ 6, p = ZFSet.pair e T ∧
              ∃ i ∈ ρ 3, ∃ pa ∈ ρ 7, pa = ZFSet.pair α n ∧
                ∃ x ∈ ρ 1, ZFSet.pair pa x ∈ ρ 8 ∧ ZFSet.pair i x ∈ e ∧
                  ∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 7 (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 9 (PureDelta0.bex 14 ((PureDelta0.isPair 7 5 0).and
              (PureDelta0.bex 9 ((PureDelta0.pair_mem 1 0 17).and ((PureDelta0.pair_mem 2 0 4).and
                (PureDelta0.ball 3 (PureDelta0.pair_mem 3 19 0).not)))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [κ, TransitiveModel.powersetIn MG ZFSet.omega.{u}, ZFSet.omega.{u}, GSet,
        TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u},
        ZFSet.prod κ ZFSet.omega.{u}, π, zfNat.{u} 0]
      (by simp [hSubMG hκM, hPowWMG, hWMG, hGSetMG, hSubMG hFunsM, hSubMG hPowBM, hSubMG hκWM,
        hSubMG hπM, hSubMG h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem (hSubMG hκM) hPowWMG)
  have hRChar : ∀ α ∈ κ, ∀ r, ZFSet.pair α r ∈ R ↔ r = realOf α := by
    intro α hακ r
    constructor
    · intro hMem
      obtain ⟨_, α', _, r', hr'Pow, hEq, hIff⟩ := ZFSet.mem_sep.mp hMem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hr'Sub : r ⊆ ZFSet.omega.{u} :=
        ((TransitiveModel.mem_powersetIn (M := MG) hWMG).mp hr'Pow).2
      ext n
      rw [ZFSet.mem_sep]
      exact ⟨fun hn => ⟨hr'Sub hn, (hIff n (hr'Sub hn)).mp hn⟩, fun ⟨hnW, h⟩ => (hIff n hnW).mpr h⟩
    · rintro rfl
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hακ, hRealPow α hακ⟩,
        α, hακ, realOf α, hRealPow α hακ, rfl, fun n hnW => ?_⟩
      simp only [realOf, ZFSet.mem_sep, hnW, true_and]
  refine ⟨R, hRMG, ⟨ZFSet.sep_subset, fun α hακ => ⟨realOf α, (hRChar α hακ _).mpr rfl,
    fun r hr => (hRChar α hακ r).mp hr⟩⟩, fun α hακ β hβκ r _ hαr hβr => ?_⟩
  have hRealEq : realOf α = realOf β :=
    ((hRChar α hακ r).mp hαr).symm.trans ((hRChar β hβκ r).mp hβr)
  by_contra hNe
  -- Meet the dense separating set `D_{α,β} ∈ M.carrier`.
  let D := ZFSet.sep (fun p =>
    ∃ e ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
      ∃ T ∈ TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, p = ZFSet.pair e T ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
          ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
          ∃ pb ∈ ZFSet.prod κ ZFSet.omega.{u}, pb = ZFSet.pair β n ∧
          ∃ xa ∈ κ, ZFSet.pair pa xa ∈ π ∧ ZFSet.pair i xa ∈ e ∧
          ∃ xb ∈ κ, ZFSet.pair pb xb ∈ π ∧ ZFSet.pair j xb ∈ e ∧
          ((∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 0) ∈ s) ∧ ¬ (ZFSet.pair j (zfNat.{u} 1) ∈ s)) ∨
           (∀ s ∈ T, ¬ (ZFSet.pair i (zfNat.{u} 1) ∈ s) ∧ ¬ (ZFSet.pair j (zfNat.{u} 0) ∈ s))))
    poset.P
  have hDM : D ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hακ
    have hβM : β ∈ M.carrier := TransitiveModel.trans hκM hβκ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
          ∃ n ∈ ρ 3, ∃ i ∈ ρ 3, ∃ j ∈ ρ 3,
            ∃ pa ∈ ρ 4, pa = ZFSet.pair (ρ 5) n ∧
            ∃ pb ∈ ρ 4, pb = ZFSet.pair (ρ 6) n ∧
            ∃ xa ∈ ρ 7, ZFSet.pair pa xa ∈ ρ 8 ∧ ZFSet.pair i xa ∈ e ∧
            ∃ xb ∈ ρ 7, ZFSet.pair pb xb ∈ ρ 8 ∧ ZFSet.pair j xb ∈ e ∧
            ((∀ s ∈ T, ¬ (ZFSet.pair i (ρ 9) ∈ s) ∧ ¬ (ZFSet.pair j (ρ 10) ∈ s)) ∨
             (∀ s ∈ T, ¬ (ZFSet.pair i (ρ 10) ∈ s) ∧ ¬ (ZFSet.pair j (ρ 9) ∈ s)))) :=
      let pDisj :=
        (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 19 0).not.and
          (PureDelta0.pair_mem 5 20 0).not)).or
        (PureDelta0.ball 7 ((PureDelta0.pair_mem 6 20 0).not.and
          (PureDelta0.pair_mem 5 19 0).not))
      let pXb := PureDelta0.bex 15 ((PureDelta0.pair_mem 2 0 17).and
        ((PureDelta0.pair_mem 4 0 8).and pDisj))
      let pXa := PureDelta0.bex 14 ((PureDelta0.pair_mem 2 0 16).and
        ((PureDelta0.pair_mem 4 0 7).and pXb))
      let pPb := PureDelta0.bex 10 ((PureDelta0.isPair 13 4 0).and pXa)
      let pPa := PureDelta0.bex 9 ((PureDelta0.isPair 11 3 0).and pPb)
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 7 pPa)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ,
        TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}, ZFSet.omega.{u},
        ZFSet.prod κ ZFSet.omega.{u}, α, β, κ, π, zfNat.{u} 0, zfNat.{u} 1]
      (by simp [hFunsM, hPowBM, hWM, hκWM, hαM, hβM, hκM, hπM, h0M, h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) poset.P_mem
  have hDDense : poset.IsDense D := by
    intro p₀ hp₀
    have : TransitiveModel M.carrier := M.model
    obtain ⟨e, heF, Q, hQPow, hQP, hQLe, n, hnW, i, hiW, j, hjW, hix, hjx, hDisj⟩ :=
      rnd_diff_dense hκM hωκ hπM hπInj hακ hβκ hNe hp₀
    have hpa : ZFSet.pair α n ∈ ZFSet.prod κ ZFSet.omega.{u} := ZFSet.pair_mem_prod.mpr ⟨hακ, hnW⟩
    have hpb : ZFSet.pair β n ∈ ZFSet.prod κ ZFSet.omega.{u} := ZFSet.pair_mem_prod.mpr ⟨hβκ, hnW⟩
    refine ⟨ZFSet.pair e Q, ZFSet.mem_sep.mpr ⟨hQP, e, heF, Q, hQPow, rfl, n, hnW, i, hiW, j, hjW,
      _, hpa, rfl, _, hpb, rfl,
      _, apply_mem_codomain hπInj.1 hpa,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa), hix,
      _, apply_mem_codomain hπInj.1 hpb,
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpb), hjx,
      hDisj⟩, hQLe⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨_, e, heF, T, hTPow, rfl, n, hnW, i, hiW, j, hjW, pa, hpa, hpaEq, pb, hpb, hpbEq,
    xa, hxaκ, hpaπ, hix, xb, hxbκ, hpbπ, hjx, hCase⟩ := ZFSet.mem_sep.mp hpD
  rcases hCase with h10 | h01
  · have hnInA : n ∈ realOf α := ZFSet.mem_sep.mpr ⟨hnW, ZFSet.pair e T, (hMemGSet _).mpr hpG,
      e, heF, T, hTPow, rfl, i, hiW, pa, hpa, hpaEq, xa, hxaκ, hpaπ, hix, fun s hs => (h10 s hs).1⟩
    have hnInB : n ∈ realOf β := hRealEq ▸ hnInA
    obtain ⟨_, q, hqGSet, eq, _, Tq, _, rfl, iq, hiqW, pb', _, hpb'Eq, xb', _, hpb'π, hiqx,
        hForb0⟩ := ZFSet.mem_sep.mp hnInB
    have hxbEq : xb' = xb := by
      have hSame : pb' = pb := hpb'Eq.trans hpbEq.symm
      exact (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) (hSame ▸ hpb'π)).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hpbπ)
    exact rnd_forces_bit_consistent (M := M.carrier) hκM hωκ
      (hG.toIsFilter.compat ((hMemGSet _).mp hqGSet) hpG) hiqW hjW (hxbEq ▸ hiqx) hjx
      hForb0 (fun s hs => (h10 s hs).2)
  · have hnInB : n ∈ realOf β := ZFSet.mem_sep.mpr ⟨hnW, ZFSet.pair e T, (hMemGSet _).mpr hpG,
      e, heF, T, hTPow, rfl, j, hjW, pb, hpb, hpbEq, xb, hxbκ, hpbπ, hjx, fun s hs => (h01 s hs).2⟩
    have hnInA : n ∈ realOf α := hRealEq.symm ▸ hnInB
    obtain ⟨_, q, hqGSet, eq, _, Tq, _, rfl, iq, hiqW, pa', _, hpa'Eq, xa', _, hpa'π, hiqx,
        hForb0⟩ := ZFSet.mem_sep.mp hnInA
    have hxaEq : xa' = xa := by
      have hSame : pa' = pa := hpa'Eq.trans hpaEq.symm
      exact (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) (hSame ▸ hpa'π)).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hpaπ)
    exact rnd_forces_bit_consistent (M := M.carrier) hκM hωκ
      (hG.toIsFilter.compat ((hMemGSet _).mp hqGSet) hpG) hiqW hiW (hxaEq ▸ hiqx) hix
      hForb0 (fun s hs => (h01 s hs).1)

end RandomForcingTrees

/-! ### Model 9: Random-Real Extension `L[Random(ω₂)]` -/

/-- **Model 9 (`L[Random(ω₂)]`)**: forcing with `randomPoset` of length `ω₂` over `L ⊨ GCH` yields
a countable transitive model of ZFC separating `𝔡 = ℵ₁ < 𝔠 = ℵ₂` from both `L` (where `CH` holds)
and Cohen Model 2 `L[Add(ω, ω₂)]` (where `𝔟 = 𝔰 = ℵ₁ < 𝔡 = ℵ₂`):
- True: `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `𝔡 = ℵ₁`, `𝔟 = ℵ₁`, `𝔰 = ℵ₁`, `𝔱 = ℵ₁`.
- False: `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `𝔱 = 𝔠`, `𝔭 = 𝔠`, `MA(σ-centred)`, `MA(ℵ₁)`,
  `♢`. -/
theorem exists_ctm_model9_random_aleph2 :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      DominatingNumberEqAleph1In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ¬ DiamondIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  have hD1₀ : DominatingNumberEqAleph1In M₀.carrier := chIn_implies_dominatingNumberEqAleph1In hCH₀
  let κ := aleph2In M₀.carrier
  have hκM : κ ∈ M₀.carrier := aleph2In_mem
  have hωκ : ZFSet.omega.{u} ⊆ κ := omega_subset_alephNatIn 2
  let poset := randomPoset M₀.carrier κ hκM hωκ
  have hccc : HasCCC M₀.carrier poset := randomPoset_hasCCC (M := M₀.carrier) hκM hωκ
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    randomPoset_P_inj_aleph2_of_gch (M := M₀.carrier) hGCH
  have hProdInj : HasInjectionIn M₀.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ :=
    hasInjectionIn_infinite_ord_prod_omega hκM isOrdinal_aleph2In hωκ
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let MG := (M₀.extend poset hG).carrier
  have h2Eq : aleph2In MG = aleph2In M₀.carrier := ccc_aleph2In_eq M₀ poset hccc hG
  have hRealsGe : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    h2Eq.symm ▸ randomPoset_adds_kappa_reals M₀ hκM hωκ hProdInj hG
  obtain ⟨hRealsLe, hPow1Le, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ poset hccc hPInj hGCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨hRealsGe, hRealsLe⟩
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (M := MG) (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1Le hRealsGe
  have hNotCH : ¬ CHIn MG := continuumEqAleph2In_implies_not_chIn hC2
  have hD1 : DominatingNumberEqAleph1In MG :=
    randomPoset_preserves_dominatingNumberEqAleph1 M₀ hκM hωκ hG hD1₀
  have hB1 : BoundingNumberEqAleph1In MG :=
    dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hD1
  have hS1 : SplittingNumberEqAleph1In MG :=
    dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hD1
  have hT1 : TowerNumberEqAleph1In MG :=
    splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hS1
  have hNotTC : ¬ TowerNumberEqContinuumIn MG :=
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn MG := fun h =>
    hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn h)
  have hNotMASig : ¬ MartinAxiomSigmaCentredIn MG := fun h =>
    hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn h)
  have hNotMA1 : ¬ MartinAxiomAleph1In MG := fun h =>
    martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In h hD1
  have hNotDiam : ¬ DiamondIn MG := fun h => hNotCH (diamondIn_implies_chIn h)
  exact ⟨M₀.extend poset hG, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hD1, hB1, hS1, hT1, hNotTC, hNotPC, hNotMASig, hNotMA1, hNotDiam⟩

/-!
## Part 3: Model 10 (`MA(ℵ₁) + ℵ_ω ≤ 𝔠 + ℵ₂ < 𝔠`)

We run a Solovay–Tennenbaum finite-support ccc iteration of length `λ := ℵ_{ω+1} = (ℵ_ω)^+`
over `L ⊨ GCH`. Since `λ` is regular above `ω₁` and satisfies `λ^{ℵ₁} = λ` under `GCH`, the
length-`λ` iteration forces `MartinAxiomAleph1In` while preserving all cardinals (`ccc`). Moreover,
hitting a ground-model Cohen-real preorder at `λ`-many stages adds `λ` distinct reals, giving
`ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, and `ℵ₂ < 𝔠`.
-/

section LargeMAIteration

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The iteration length `λ := ℵ_{ω+1}^M = (ℵ_ω^M)^+` for the large-continuum `MA(ℵ₁)` model. -/
def lmaLambda (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  cardSuccIn M (alephOmegaIn M)

private theorem lmaLambda_mem : lmaLambda M ∈ M :=
  cardSuccIn_mem alephOmegaIn_mem

private theorem isOrdinal_lmaLambda : ZFSet.IsOrdinal (lmaLambda M) :=
  isOrdinal_cardSuccIn alephOmegaIn_mem

private theorem isCardinalIn_lmaLambda : IsCardinalIn M (lmaLambda M) :=
  isCardinalIn_cardSuccIn alephOmegaIn_mem

private theorem lma_not_hasInjectionIn_lmaLambda_alephOmega :
    ¬ HasInjectionIn M (lmaLambda M) (alephOmegaIn M) :=
  not_hasInjectionIn_cardSuccIn alephOmegaIn_mem

private theorem alephOmegaIn_mem_lmaLambda : alephOmegaIn M ∈ lmaLambda M :=
  mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn

private theorem aleph1In_mem_lmaLambda : aleph1In M ∈ lmaLambda M :=
  isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda (alephNatIn_mem_alephOmegaIn 1)

private theorem omega_subset_lmaLambda : ZFSet.omega.{u} ⊆ lmaLambda M :=
  fun _ hx =>
    isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda
      (alephNatIn_subset_alephOmegaIn 0 hx)

/-- The set of nice names for subsets of `ω₁^M` over `fsDomain M (lmaLambda M)`. -/
def lmaCntFuns (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M (aleph1In M) (cntSubsetsIn M (fsDomain M (lmaLambda M)))

private theorem lmaCntFuns_mem : lmaCntFuns M ∈ M :=
  TransitiveModel.funsIn_mem aleph1In_mem (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))

/-- The set of nice names for binary relations (candidate preorders) on `ω₁^M` over
`fsDomain M (lmaLambda M)`. -/
def lmaNicePreorders (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M (ZFSet.prod (aleph1In M) (aleph1In M))
    (cntSubsetsIn M (fsDomain M (lmaLambda M)))

private theorem lmaNicePreorders_mem : lmaNicePreorders M ∈ M :=
  TransitiveModel.funsIn_mem (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))

/-- Under `GCHIn M`, `funsIn M ω₁^M (lmaLambda M)` injects into `lmaLambda M`
(`ℵ_{ω+1}^{ℵ₁} = (2^{ℵ_ω})^{ℵ₁} = 2^{ℵ_ω} = ℵ_{ω+1}`). -/
private theorem lma_hasInjectionIn_funsIn_aleph1_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) (lmaLambda M)) (lmaLambda M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hAωM : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hLM : lmaLambda M ∈ M := lmaLambda_mem
  have hPowAωM : TransitiveModel.powersetIn M (alephOmegaIn M) ∈ M :=
    TransitiveModel.powersetIn_mem hAωM
  have hProd1AωM : ZFSet.prod (aleph1In M) (alephOmegaIn M) ∈ M :=
    TransitiveModel.prod_mem hω1M hAωM
  have hPow1AωM : TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (alephOmegaIn M)) ∈ M :=
    TransitiveModel.powersetIn_mem hProd1AωM
  have hF1LM := TransitiveModel.funsIn_mem hω1M hLM
  have hF1PowM := TransitiveModel.funsIn_mem hω1M hPowAωM
  have hLToPow : HasInjectionIn M (lmaLambda M) (TransitiveModel.powersetIn M (alephOmegaIn M)) :=
    hasInjectionIn_cardSuccIn_powersetIn hAωM
  have hStep1 := hasInjectionIn_funsIn_of_codomain hω1M hLM hPowAωM hLToPow
  have hStep2 := hasInjectionIn_funsIn_powersetIn hω1M hAωM
  have hProdInj : HasInjectionIn M (ZFSet.prod (aleph1In M) (alephOmegaIn M)) (alephOmegaIn M) :=
    hasInjectionIn_trans hProd1AωM (TransitiveModel.prod_mem hAωM hAωM) hAωM
      (hasInjectionIn_prod_map hω1M hAωM hAωM hAωM
        (hasInjectionIn_of_subset hω1M (alephNatIn_subset_alephOmegaIn 1))
        (hasInjectionIn_refl hAωM))
      (hasInjectionIn_card_prod_self hAωM isCardinalIn_alephOmegaIn
        (alephNatIn_subset_alephOmegaIn 0))
  have hStep3 := hasInjectionIn_powersetIn_of_hasInjectionIn hProd1AωM hAωM hProdInj
  have hStep4 : HasInjectionIn M (TransitiveModel.powersetIn M (alephOmegaIn M)) (lmaLambda M) :=
    hGCH (alephOmegaIn M) hAωM isCardinalIn_alephOmegaIn (alephNatIn_subset_alephOmegaIn 0)
  exact hasInjectionIn_trans hF1LM hF1PowM hLM hStep1
    (hasInjectionIn_trans hF1PowM hPow1AωM hLM hStep2
      (hasInjectionIn_trans hPow1AωM hPowAωM hLM hStep3 hStep4))

/-- `fsEvalRel M F GSet` belongs to any transitive extension `N ⊇ M` containing `GSet` for
`F ∈ lmaNicePreorders M`. -/
private theorem lmaEvalRel_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {F GSet : ZFSet.{u}} (hFN : F ∈ lmaNicePreorders M) (hGM : GSet ∈ N) :
    fsEvalRel M F GSet ∈ N := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1N : aleph1In M ∈ N := hSub hω1M
  have hFM : F ∈ M := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))).mp hFN).2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  have hD1 := hRaw.toDefinable1 (M := N) [F, GSet] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hSub hFM
    · exact hGM)
  have hEq : fsEvalRel M F GSet = ZFSet.sep (fun z =>
      ∃ S ∈ ran F, ZFSet.pair z S ∈ F ∧ ∃ t ∈ S, t ∈ GSet)
      (ZFSet.prod (aleph1In M) (aleph1In M)) := by
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => ?_
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    exact ⟨fun ⟨t, htF, htG⟩ => ⟨apply F z, mem_ran.mpr ⟨_, hFapp⟩, hFapp, t, htF, htG⟩,
      fun ⟨S, _, hzS, t, htS, htG⟩ =>
        ⟨t, ((isFunction_of_isFunc hFFunc).2 z S _ hzS hFapp) ▸ htS, htG⟩⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1N hω1N)

/-- `fsEvalSet M g GSet` belongs to any transitive extension `N ⊇ M` containing `GSet` for
`g ∈ lmaCntFuns M`. -/
private theorem lmaEvalSet_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {g GSet : ZFSet.{u}} (hg : g ∈ lmaCntFuns M) (hGM : GSet ∈ N) :
    fsEvalSet M g GSet ∈ N := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1N : aleph1In M ∈ N := hSub hω1M
  have hgM : g ∈ M := TransitiveModel.trans lmaCntFuns_mem hg
  have hgFunc := ((TransitiveModel.mem_funsIn hω1M
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))).mp hg).2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  have hD1 := hRaw.toDefinable1 (M := N) [g, GSet] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hSub hgM
    · exact hGM)
  have hEq : fsEvalSet M g GSet = ZFSet.sep (fun ξ =>
      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ GSet) (aleph1In M) := by
    ext ξ; simp only [fsEvalSet, ZFSet.mem_sep]
    refine and_congr_right fun hξ => ?_
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc)
      ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    exact ⟨fun ⟨t, htg, htG⟩ => ⟨apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, htg, htG⟩,
      fun ⟨S, _, hξS, t, htS, htG⟩ =>
        ⟨t, ((isFunction_of_isFunc hgFunc).2 ξ S _ hξS hgapp) ▸ htS, htG⟩⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) hω1N

/-- Under `GCHIn M`, `funsIn M ω (lmaLambda M)` injects into `lmaLambda M`. -/
private theorem lma_hasInjectionIn_funsIn_omega_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (lmaLambda M)) (lmaLambda M) :=
  hasInjectionIn_trans (TransitiveModel.funsIn_mem TransitiveModel.omega_mem lmaLambda_mem)
    (TransitiveModel.funsIn_mem aleph1In_mem lmaLambda_mem) lmaLambda_mem
    (hasInjectionIn_funsIn_omega_to_aleph1 lmaLambda_mem
      (omega_subset_lmaLambda (zfNat_mem_omega 0)))
    (lma_hasInjectionIn_funsIn_aleph1_of_gch hGCH)

private theorem lma_hasInjectionIn_union_alephOmega {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (h1 : HasInjectionIn M a (alephOmegaIn M)) (h2 : HasInjectionIn M b (alephOmegaIn M)) :
    HasInjectionIn M (a ∪ b) (alephOmegaIn M) := by
  have hω1M : alephOmegaIn M ∈ M := alephOmegaIn_mem
  obtain ⟨f₁, hf₁M, hf₁Inj⟩ := h1
  obtain ⟨f₂, hf₂M, hf₂Inj⟩ := h2
  have h01 : (∅ : ZFSet.{u}) ∈ alephOmegaIn M :=
    alephNatIn_subset_alephOmegaIn 0 (zfNat_mem_omega 0)
  have h11 : ({∅} : ZFSet.{u}) ∈ alephOmegaIn M :=
    alephNatIn_subset_alephOmegaIn 0 (zfNat_mem_omega 1)
  let g := ZFSet.sep (fun pr => ∃ x ∈ a ∪ b,
      ∃ q ∈ ZFSet.prod (alephOmegaIn M) (alephOmegaIn M), pr = ZFSet.pair x q ∧
      ((x ∈ a ∧ ∃ ξ ∈ alephOmegaIn M, ZFSet.pair x ξ ∈ f₁ ∧ q = ZFSet.pair ∅ ξ) ∨
       (x ∉ a ∧ ∃ ξ ∈ alephOmegaIn M, ZFSet.pair x ξ ∈ f₂ ∧ q = ZFSet.pair {∅} ξ)))
    (ZFSet.prod (a ∪ b) (ZFSet.prod (alephOmegaIn M) (alephOmegaIn M)))
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair x q ∧
          ((x ∈ ρ 3 ∧ ∃ ξ ∈ ρ 4, ZFSet.pair x ξ ∈ ρ 5 ∧ q = ZFSet.pair (ρ 7) ξ) ∨
           (x ∉ ρ 3 ∧ ∃ ξ ∈ ρ 4, ZFSet.pair x ξ ∈ ρ 6 ∧ q = ZFSet.pair (ρ 8) ξ))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.mem 1 5).and (PureDelta0.bex 6
          ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 10 0 1)))).or
         ((PureDelta0.mem 1 5).not.and (PureDelta0.bex 6
          ((PureDelta0.pair_mem 2 0 9).and (PureDelta0.isPair 11 0 1)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [a ∪ b, ZFSet.prod (alephOmegaIn M) (alephOmegaIn M), a, alephOmegaIn M, f₁, f₂, ∅, {∅}]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.union_mem ha hb
        · exact TransitiveModel.prod_mem hω1M hω1M
        · exact ha
        · exact hω1M
        · exact hf₁M
        · exact hf₂M
        · exact TransitiveModel.empty_mem M
        · exact TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.union_mem ha hb)
        (TransitiveModel.prod_mem hω1M hω1M))
  refine hasInjectionIn_trans (TransitiveModel.union_mem ha hb)
    (TransitiveModel.prod_mem hω1M hω1M) hω1M ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩,
      fun x₁ _ x₂ _ q _ h1 h2 => ?_⟩
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_alephOmegaIn
      (alephNatIn_subset_alephOmegaIn 0))
  · by_cases hxa : x ∈ a
    · obtain ⟨ξ, hxξ, _⟩ := hf₁Inj.1.2 x hxa
      have hξ1 := (ZFSet.pair_mem_prod.mp (hf₁Inj.1.1 hxξ)).2
      have hqP := ZFSet.pair_mem_prod.mpr ⟨h01, hξ1⟩
      refine ⟨ZFSet.pair ∅ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
        x, hx, _, hqP, rfl, Or.inl ⟨hxa, ξ, hξ1, hxξ, rfl⟩⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, ⟨_, ξ', _, hxξ', rfl⟩ | ⟨hNot, _⟩⟩ := ZFSet.mem_sep.mp hq'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        rw [(isFunction_of_isFunc hf₁Inj.1).2 x ξ' ξ hxξ' hxξ]
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNot hxa).elim
    · have hxb : x ∈ b := (ZFSet.mem_union.mp hx).elim (fun h => (hxa h).elim) id
      obtain ⟨ξ, hxξ, _⟩ := hf₂Inj.1.2 x hxb
      have hξ1 := (ZFSet.pair_mem_prod.mp (hf₂Inj.1.1 hxξ)).2
      have hqP := ZFSet.pair_mem_prod.mpr ⟨h11, hξ1⟩
      refine ⟨ZFSet.pair {∅} ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
        x, hx, _, hqP, rfl, Or.inr ⟨hxa, ξ, hξ1, hxξ, rfl⟩⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, ⟨ha', _⟩ | ⟨_, ξ', _, hxξ', rfl⟩⟩ := ZFSet.mem_sep.mp hq'
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hxa ha').elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        rw [(isFunction_of_isFunc hf₂Inj.1).2 x ξ' ξ hxξ' hxξ]
  · obtain ⟨_, _, _, _, _, hpq1, ⟨hx₁a, ξ₁, hξ₁, hx₁ξ₁, hq1⟩ | ⟨hx₁N, ξ₁, hξ₁, hx₁ξ₁, hq1⟩⟩ :=
      ZFSet.mem_sep.mp h1 <;>
      obtain ⟨_, _, _, _, _, hpq2, ⟨hx₂a, ξ₂, hξ₂, hx₂ξ₂, hq2⟩ | ⟨hx₂N, ξ₂, hξ₂, hx₂ξ₂, hq2⟩⟩ :=
      ZFSet.mem_sep.mp h2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      exact hf₁Inj.2 x₁ hx₁a x₂ hx₂a ξ₁ hξ₁ hx₁ξ₁ hx₂ξ₂
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      have h0eq := (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).1
      have hMem : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      rw [← h0eq] at hMem; exact (ZFSet.notMem_empty _ hMem).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      have h0eq := (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).1
      have hMem : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      rw [h0eq] at hMem; exact (ZFSet.notMem_empty _ hMem).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      have hx₁b : x₁ ∈ b := by
        rcases ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1 with h | h
        · exact (hx₁N h).elim
        · exact h
      have hx₂b : x₂ ∈ b := by
        rcases ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1 with h | h
        · exact (hx₂N h).elim
        · exact h
      exact hf₂Inj.2 x₁ hx₁b x₂ hx₂b ξ₁ hξ₁ hx₁ξ₁ hx₂ξ₂

/-- A union of `≤ ℵ₁^M`-many sets each of size `≤ ℵ₁^M` has size `≤ ℵ₁^M`. -/
private theorem lma_hasInjectionIn_sUnion_of_alephOmega {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSInj : HasInjectionIn M S (alephOmegaIn M))
    (hMemInj : ∀ γ ∈ S, HasInjectionIn M γ (alephOmegaIn M)) :
    HasInjectionIn M (ZFSet.sUnion S) (alephOmegaIn M) := by
  have hω1M : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hU : ZFSet.sUnion S ∈ M := TransitiveModel.sUnion_mem hSM
  by_cases hEmpty : ZFSet.sUnion S = ∅
  · exact hEmpty ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  obtain ⟨x₀, hx₀U⟩ : ∃ x₀, x₀ ∈ ZFSet.sUnion S := by
    by_contra hNo; push Not at hNo
    exact hEmpty (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨γ₀, hγ₀S, _⟩ := ZFSet.mem_sUnion.mp hx₀U
  obtain ⟨eS, heSM, heSFunc, heSSurj⟩ := hasSurjectionIn_of_hasInjectionIn hSM hω1M hγ₀S hSInj
  let Funs := TransitiveModel.funsIn M (alephOmegaIn M) (ZFSet.sUnion S)
  have hFunsM : Funs ∈ M := TransitiveModel.funsIn_mem hω1M hU
  obtain ⟨θ, hθM, hθOrd, eF, heFM, heFFunc, heFSurj⟩ := TransitiveModel.choice hFunsM
  have hExistsSurj : ∀ γ ∈ S, ∃ h ∈ Funs, ∀ x ∈ γ, ∃ η ∈ alephOmegaIn M, ZFSet.pair η x ∈ h := by
    intro γ hγS
    by_cases hγ0 : γ = ∅
    · refine ⟨ZFSet.prod (alephOmegaIn M) {x₀}, (TransitiveModel.mem_funsIn hω1M hU).mpr
        ⟨TransitiveModel.prod_mem hω1M
          (TransitiveModel.singleton_mem (TransitiveModel.trans hU hx₀U)),
         fun pr hpr => by
          obtain ⟨η, hη, y, hy, rfl⟩ := ZFSet.mem_prod.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hη, (ZFSet.mem_singleton.mp hy) ▸ hx₀U⟩,
         fun η hη => ⟨x₀, ZFSet.pair_mem_prod.mpr ⟨hη, ZFSet.mem_singleton.mpr rfl⟩,
          fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩,
        fun x hx => (ZFSet.notMem_empty x (hγ0 ▸ hx)).elim⟩
    · obtain ⟨y₀, hy₀γ⟩ : ∃ y₀, y₀ ∈ γ := by
        by_contra hNo; push Not at hNo
        exact hγ0 (ZFSet.ext fun x =>
          ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
      obtain ⟨h, hhM, hhFunc, hhSurj⟩ :=
        hasSurjectionIn_of_hasInjectionIn (TransitiveModel.trans hSM hγS) hω1M hy₀γ (hMemInj γ hγS)
      refine ⟨h, (TransitiveModel.mem_funsIn hω1M hU).mpr ⟨hhM, fun pr hpr => by
        obtain ⟨η, hη, x, hxγ, rfl⟩ := ZFSet.mem_prod.mp (hhFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hη, ZFSet.mem_sUnion.mpr ⟨γ, hγS, hxγ⟩⟩, hhFunc.2⟩, hhSurj⟩
  let sur := ZFSet.sep (fun pr => ∃ ξ ∈ alephOmegaIn M, ∃ η ∈ alephOmegaIn M, ∃ x ∈ ZFSet.sUnion S,
      pr = ZFSet.pair (ZFSet.pair ξ η) x ∧
      ∃ γ ∈ S, ZFSet.pair ξ γ ∈ eS ∧
      ∃ ζ ∈ θ, ∃ h ∈ Funs, ZFSet.pair ζ h ∈ eF ∧
        (∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h) ∧
        (∀ ζ' ∈ ζ, ∀ h' ∈ Funs, ZFSet.pair ζ' h' ∈ eF →
          ¬ ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h') ∧
        ZFSet.pair η x ∈ h)
    (ZFSet.prod (ZFSet.prod (alephOmegaIn M) (alephOmegaIn M)) (ZFSet.sUnion S))
  have hSurM : sur ∈ M := by
    have hPairPair (a b c d : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ d = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair d ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [huv, hu, hv],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hSurjPred (γIdx hIdx ω1Idx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ y ∈ ρ γIdx, ∃ η' ∈ ρ ω1Idx, ZFSet.pair η' y ∈ ρ hIdx) :=
      PureDelta0.ball γIdx (PureDelta0.bex (ω1Idx + 1) (PureDelta0.pair_mem 0 1 (hIdx + 2)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair (ZFSet.pair ξ η) x ∧
          ∃ γ ∈ ρ 3, ZFSet.pair ξ γ ∈ ρ 4 ∧
          ∃ ζ ∈ ρ 5, ∃ h ∈ ρ 6, ZFSet.pair ζ h ∈ ρ 7 ∧
            (∀ y ∈ γ, ∃ η' ∈ ρ 1, ZFSet.pair η' y ∈ h) ∧
            (∀ ζ' ∈ ζ, ∀ h' ∈ ρ 6, ZFSet.pair ζ' h' ∈ ρ 7 →
              ¬ ∀ y ∈ γ, ∃ η' ∈ ρ 1, ZFSet.pair η' y ∈ h') ∧
            ZFSet.pair η x ∈ h) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 ((hPairPair 2 1 0 3).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 8).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.pair_mem 1 0 13).and
            ((hSurjPred 2 0 7).and
             ((PureDelta0.ball 1 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 15).imp
               (hSurjPred 4 0 9).not))).and (PureDelta0.pair_mem 4 3 0)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [alephOmegaIn M, ZFSet.sUnion S, S, eS, θ, Funs, eF]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M) hU)
  have hSur : HasSurjectionIn M (ZFSet.prod (alephOmegaIn M) (alephOmegaIn M))
      (ZFSet.sUnion S) := by
    refine ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun x hx => ?_⟩
    · obtain ⟨ξ, hξ1, η, hη1, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨γ, hξγ, _⟩ := heSFunc.2 ξ hξ1
      have hγS : γ ∈ S := (ZFSet.pair_mem_prod.mp (heSFunc.1 hξγ)).2
      let Q : Set Ordinal.{u} := { o | ∃ ζ ∈ θ, o = ζ.rank ∧ ∃ h ∈ Funs, ZFSet.pair ζ h ∈ eF ∧
        ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h }
      have hQne : Q.Nonempty := by
        obtain ⟨h, hhF, hhS⟩ := hExistsSurj γ hγS
        obtain ⟨ζ, hζθ, hζh⟩ := heFSurj h hhF
        exact ⟨ζ.rank, ζ, hζθ, rfl, h, hhF, hζh, hhS⟩
      obtain ⟨ζ₀, hζ₀θ, hζ₀r, h₀, hh₀F, hζ₀h₀, hh₀Surj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q hQne
      have hMin : ∀ ζ' ∈ ζ₀, ∀ h' ∈ Funs, ZFSet.pair ζ' h' ∈ eF →
          ¬ ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h' := fun ζ' hζ' h' hh' hζ'h' hS' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
          (show ζ'.rank ∈ Q from ⟨ζ', hθOrd.isTransitive _ hζ₀θ hζ', rfl, h', hh', hζ'h', hS'⟩)
          (hζ₀r ▸ ZFSet.rank_lt_of_mem hζ')
      have hh₀Func := ((TransitiveModel.mem_funsIn hω1M hU).mp hh₀F).2
      obtain ⟨x, hηx, _⟩ := hh₀Func.2 η hη1
      have hxU : x ∈ ZFSet.sUnion S := (ZFSet.pair_mem_prod.mp (hh₀Func.1 hηx)).2
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hxU⟩,
        ξ, hξ1, η, hη1, x, hxU, rfl, γ, hγS, hξγ, ζ₀, hζ₀θ, h₀, hh₀F, hζ₀h₀,
        hh₀Surj, hMin, hηx⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, _, _, _, hpr, γ', _, hξγ', ζ', hζ'θ, h', hh'F, hζ'h', hh'S, hMin',
        hηx'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨hpr1, rfl⟩ := ZFSet.pair_inj.mp hpr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr1
      have hγEq : γ' = γ := (isFunction_of_isFunc heSFunc).2 ξ γ' γ hξγ' hξγ; subst hγEq
      have hζEq : ζ' = ζ₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hζ'θ) (hθOrd.mem hζ₀θ) with
          hlt | heq | hgt
        · exact (hMin ζ' hlt h' hh'F hζ'h' hh'S).elim
        · exact heq
        · exact (hMin' ζ₀ hgt h₀ hh₀F hζ₀h₀ hh₀Surj).elim
      subst hζEq
      have hhEq : h' = h₀ := (isFunction_of_isFunc heFFunc).2 ζ' h' h₀ hζ'h' hζ₀h₀; subst hhEq
      exact (isFunction_of_isFunc hh₀Func).2 η x' x hηx' hηx
    · obtain ⟨γ, hγS, hxγ⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨ξ, hξ1, hξγ⟩ := heSSurj γ hγS
      let Q : Set Ordinal.{u} := { o | ∃ ζ ∈ θ, o = ζ.rank ∧ ∃ h ∈ Funs, ZFSet.pair ζ h ∈ eF ∧
        ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h }
      have hQne : Q.Nonempty := by
        obtain ⟨h, hhF, hhS⟩ := hExistsSurj γ hγS
        obtain ⟨ζ, hζθ, hζh⟩ := heFSurj h hhF
        exact ⟨ζ.rank, ζ, hζθ, rfl, h, hhF, hζh, hhS⟩
      obtain ⟨ζ₀, hζ₀θ, hζ₀r, h₀, hh₀F, hζ₀h₀, hh₀Surj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q hQne
      have hMin : ∀ ζ' ∈ ζ₀, ∀ h' ∈ Funs, ZFSet.pair ζ' h' ∈ eF →
          ¬ ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h' := fun ζ' hζ' h' hh' hζ'h' hS' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
          (show ζ'.rank ∈ Q from ⟨ζ', hθOrd.isTransitive _ hζ₀θ hζ', rfl, h', hh', hζ'h', hS'⟩)
          (hζ₀r ▸ ZFSet.rank_lt_of_mem hζ')
      obtain ⟨η, hη1, hηx⟩ := hh₀Surj x hxγ
      exact ⟨ZFSet.pair ξ η, ZFSet.pair_mem_prod.mpr ⟨hξ1, hη1⟩,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hη1⟩, hx⟩,
          ξ, hξ1, η, hη1, x, hx, rfl, γ, hγS, hξγ, ζ₀, hζ₀θ, h₀, hh₀F, hζ₀h₀,
          hh₀Surj, hMin, hηx⟩⟩
  exact hasInjectionIn_trans hU (TransitiveModel.prod_mem hω1M hω1M) hω1M
    (hasInjectionIn_of_hasSurjectionIn hU (TransitiveModel.prod_mem hω1M hω1M) hSur)
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_alephOmegaIn
      (alephNatIn_subset_alephOmegaIn 0))

/-- Regularity of `ω₂^M`: every subset `S ⊆ ω₂^M` in `M` of size `≤ ℵ₁^M` is bounded below
`ω₂^M`. -/
private theorem lma_exists_bound_of_hasInjectionIn_aleph1 {S : ZFSet.{u}}
    (hSM : S ∈ M) (hSSub : S ⊆ lmaLambda M) (hSInj1 : HasInjectionIn M S (aleph1In M)) :
    ∃ β ∈ lmaLambda M, S ⊆ β := by
  have hSInj : HasInjectionIn M S (alephOmegaIn M) :=
    hasInjectionIn_trans hSM aleph1In_mem alephOmegaIn_mem hSInj1
      (hasInjectionIn_of_subset aleph1In_mem (alephNatIn_subset_alephOmegaIn 1))
  have hω1M : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hSU : ZFSet.sUnion S ∈ M := TransitiveModel.sUnion_mem hSM
  have hUInj : HasInjectionIn M (ZFSet.sUnion S) (alephOmegaIn M) :=
    lma_hasInjectionIn_sUnion_of_alephOmega hSM hSInj fun γ hγS =>
      hasInjectionIn_of_mem_cardSuccIn hω1M (hSSub hγS)
  have hUnionInj : HasInjectionIn M (S ∪ ZFSet.sUnion S) (alephOmegaIn M) :=
    lma_hasInjectionIn_union_alephOmega hSM hSU hSInj hUInj
  have hEx : ∃ β ∈ lmaLambda M, β ∉ S ∪ ZFSet.sUnion S := by
    by_contra hAll; push Not at hAll
    exact lma_not_hasInjectionIn_lmaLambda_alephOmega (M := M)
      (hasInjectionIn_trans hω2M (TransitiveModel.union_mem hSM hSU) hω1M
        (hasInjectionIn_of_subset hω2M hAll) hUnionInj)
  obtain ⟨β, hβ2, hβNot⟩ := hEx
  refine ⟨β, hβ2, fun γ hγS => ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (hω2Ord.mem (hSSub hγS)) (hω2Ord.mem hβ2) with
    hlt | rfl | hgt
  · exact hlt
  · exact (hβNot (ZFSet.mem_union.mpr (Or.inl hγS))).elim
  · exact (hβNot (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨γ, hγS, hgt⟩)))).elim

private theorem lma_hasInjectionIn_fsDomain :
    HasInjectionIn M (fsDomain M (lmaLambda M)) (lmaLambda M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let B := ZFSet.prod (lmaLambda M) (aleph1In M)
  have hBM : B ∈ M := TransitiveModel.prod_mem hω2M hω1M
  have hPM := fsDomain_mem (M := M) hω2M
  have hFB := finSeqs_mem_of_mem hBM
  have hF2 := finSeqs_mem_of_mem hω2M
  let Φ := ZFSet.sep (fun pr => ∃ s p, pr = ZFSet.pair s p ∧ s ∈ finSeqs B ∧
      p ∈ fsDomain M (lmaLambda M) ∧
      ((ran s ∈ fsDomain M (lmaLambda M) ∧ p = ran s) ∨
       (ran s ∉ fsDomain M (lmaLambda M) ∧ p = ∅)))
    (ZFSet.prod (finSeqs B) (fsDomain M (lmaLambda M)))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s p, ρ 0 = ZFSet.pair s p ∧ s ∈ ρ 1 ∧ p ∈ ρ 2 ∧
          ((∃ r ∈ ρ 2, (∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r) ∧ p = r) ∨
           ((∀ r ∈ ρ 2, ¬ ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r))) ∧ p = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs B, fsDomain M (lmaLambda M)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun s => exists_congr fun p => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ r, ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r)) ↔ r = ran s := fun r =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨r, hrP, h1, h2, hpr⟩ => by rw [hpr, ← (hEqRan r).mp ⟨h1, h2⟩]; exact ⟨hrP, rfl⟩,
         fun ⟨hrP, hpr⟩ => ⟨ran s, hrP, fun _ h => h, fun _ h => h, hpr⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hrP => hall (ran s) hrP ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot r hrP hiff => hnot ((hEqRan r).mp hiff ▸ hrP)⟩))
      (TransitiveModel.prod_mem hFB hPM)
  have hSurj : HasSurjectionIn M (finSeqs B) (fsDomain M (lmaLambda M)) := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun s hs => ?_⟩, fun p hp => ?_⟩
    · by_cases hrP : ran s ∈ fsDomain M (lmaLambda M)
      · refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hrP⟩,
          s, ran s, rfl, hs, hrP, Or.inl ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrP).elim
      · have h0P := empty_mem_fsDomain (M := M) hω2M
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0P⟩,
          s, ∅, rfl, hs, h0P, Or.inr ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrP hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hpM, hpSub, hpFn, k, f, hfM, hfI, hfS⟩ := (mem_fsDomain hω2M).mp hp
      let eval := ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧ ∃ v, y = ZFSet.pair x v ∧ y ∈ p)
        (ZFSet.prod (dom p) B)
      have hEvalFunc : ZFSet.IsFunc (dom p) B eval := by
        refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun x hx => ?_⟩
        obtain ⟨v, hxv⟩ := mem_dom.mp hx
        refine ⟨ZFSet.pair x v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hpSub hxv⟩,
          x, ZFSet.pair x v, rfl, v, rfl, hxv⟩, fun y hy => ?_⟩
        obtain ⟨_, _, _, hq, v', rfl, hxv'⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
        rw [hpFn.2 x v' v hxv' hxv]
      let s := compFunc (zfNat.{u} k) (dom p) B f eval
      have hsIn : s ∈ finSeqs B := mem_finSeqs.mpr
        ⟨zfNat k, zfNat_mem_omega k, isFunc_compFunc hfI.1 hEvalFunc⟩
      have hRanEq : ran s = p := by
        ext y; rw [mem_ran]; constructor
        · rintro ⟨i, hiy⟩
          obtain ⟨_, _, x, _, _, hxy⟩ := pair_mem_compFunc.mp hiy
          obtain ⟨_, _, _, hq, v, rfl, hxv⟩ := ZFSet.mem_sep.mp hxy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq; exact hxv
        · intro hyp
          obtain ⟨x, v, rfl⟩ := hpFn.1 y hyp
          obtain ⟨i, hik, hix⟩ := hfS.2 x (mem_dom.mpr ⟨v, hyp⟩)
          exact ⟨i, pair_mem_compFunc.mpr ⟨hik, hpSub hyp, x, mem_dom.mpr ⟨v, hyp⟩, hix,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨v, hyp⟩, hpSub hyp⟩,
              x, ZFSet.pair x v, rfl, v, rfl, hyp⟩⟩⟩
      exact ⟨s, hsIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsIn, hp⟩,
        s, p, rfl, hsIn, hp, Or.inl ⟨hRanEq.symm ▸ hp, hRanEq.symm⟩⟩⟩
  have hBInj : HasInjectionIn M B (lmaLambda M) :=
    hasInjectionIn_trans hBM (TransitiveModel.prod_mem hω2M hω2M) hω2M
      (hasInjectionIn_prod_map hω2M hω1M hω2M hω2M (hasInjectionIn_refl hω2M)
        (hasInjectionIn_of_subset hω1M (isOrdinal_lmaLambda.isTransitive _ aleph1In_mem_lmaLambda)))
      (hasInjectionIn_card_prod_self hω2M isCardinalIn_lmaLambda (omega_subset_lmaLambda))
  exact hasInjectionIn_trans hPM hFB hω2M (hasInjectionIn_of_hasSurjectionIn hPM hFB hSurj)
    (hasInjectionIn_trans hFB hF2 hω2M (hasInjectionIn_finSeqs_map hBM hω2M hBInj)
      (hasInjectionIn_finSeqs_card hω2M isCardinalIn_lmaLambda (omega_subset_lmaLambda) hF2))

/-- Under `GCHIn M`, `cntSubsetsIn M P` injects into `ω₂^M` whenever `P ∈ M` injects into `ω₂^M`
and `P` is nonempty (`p₀ ∈ P`). -/
private theorem lma_hasInjectionIn_cntSubsets_of_gch (hGCH : GCHIn M) {P p₀ : ZFSet.{u}}
    (hPM : P ∈ M) (hp₀ : p₀ ∈ P) (hPInj : HasInjectionIn M P (lmaLambda M)) :
    HasInjectionIn M (cntSubsetsIn M P) (lmaLambda M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hCntM := cntSubsetsIn_mem hPM
  have hFPM := TransitiveModel.funsIn_mem hW hPM
  have hFunsPTo2 : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} P) (lmaLambda M) :=
    hasInjectionIn_trans hFPM (TransitiveModel.funsIn_mem hW hω2M) hω2M
      (hasInjectionIn_funsIn_of_codomain hW hPM hω2M hPInj)
      (lma_hasInjectionIn_funsIn_omega_of_gch hGCH)
  let NonemptyCnt := cntSubsetsIn M P \ {∅}
  have hNCM : NonemptyCnt ∈ M := TransitiveModel.sdiff_mem hCntM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  have hp₀M := TransitiveModel.trans hPM hp₀
  let s0 : ZFSet.{u} := {p₀}
  have hs0NC : s0 ∈ NonemptyCnt := ZFSet.mem_sdiff.mpr
    ⟨(mem_cntSubsetsIn hPM).mpr ⟨TransitiveModel.singleton_mem hp₀M,
      fun q hq => (ZFSet.mem_singleton.mp hq) ▸ hp₀, isCountableIn_singleton hp₀M⟩,
     fun h => ZFSet.notMem_empty p₀ ((ZFSet.mem_singleton.mp h) ▸ ZFSet.mem_singleton.mpr rfl)⟩
  have hs0M := TransitiveModel.trans hNCM hs0NC
  let Φ := ZFSet.sep (fun pr => ∃ f A, pr = ZFSet.pair f A ∧
      f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} P ∧ A ∈ NonemptyCnt ∧
      ((ran f ∈ NonemptyCnt ∧ A = ran f) ∨ (ran f ∉ NonemptyCnt ∧ A = s0)))
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega.{u} P) NonemptyCnt)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f A, ρ 0 = ZFSet.pair f A ∧ f ∈ ρ 1 ∧ A ∈ ρ 2 ∧
          ((∃ B ∈ ρ 2, (∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B) ∧ A = B) ∨
           ((∀ B ∈ ρ 2, ¬ ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B))) ∧ A = ρ 3))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.eq 0 5)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega.{u} P, NonemptyCnt, s0] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun f => exists_congr fun A => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ B, ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B)) ↔ B = ran f := fun B =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨B, hB, h1, h2, hAB⟩ => by rw [hAB, ← (hEqRan B).mp ⟨h1, h2⟩]; exact ⟨hB, rfl⟩,
         fun ⟨hB, hAB⟩ => ⟨ran f, hB, fun _ h => h, fun _ h => h, hAB⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hr => hall (ran f) hr ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot B hB hiff => hnot ((hEqRan B).mp hiff ▸ hB)⟩))
      (TransitiveModel.prod_mem hFPM hNCM)
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} P) NonemptyCnt := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩, fun A hA => ?_⟩
    · by_cases hrNC : ran f ∈ NonemptyCnt
      · refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hrNC⟩,
          f, ran f, rfl, hf, hrNC, Or.inl ⟨hrNC, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrNC).elim
      · refine ⟨s0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hs0NC⟩,
          f, s0, rfl, hf, hs0NC, Or.inr ⟨hrNC, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrNC hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hACnt, hAne⟩ := ZFSet.mem_sdiff.mp hA
      obtain ⟨hAM, hAP, hCnt⟩ := (mem_cntSubsetsIn hPM).mp hACnt
      rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨x₀, hx₀⟩
      · exact (hAne (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨f, hfFP, hran⟩ := exists_funsIn_ran_eq_of_isCountableIn hAM hPM hAP hCnt hx₀
        exact ⟨f, hfFP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfFP, hA⟩,
          f, A, rfl, hfFP, hA, Or.inl ⟨hran.symm ▸ hA, hran.symm⟩⟩⟩
  have hNCTo2 : HasInjectionIn M NonemptyCnt (lmaLambda M) :=
    hasInjectionIn_trans hNCM hFPM hω2M
      (hasInjectionIn_of_hasSurjectionIn hNCM hFPM hSurj) hFunsPTo2
  obtain ⟨eNC, heNCM, heNCInj⟩ := hNCTo2
  let eAll := insert (ZFSet.pair ∅ (lmaLambda M)) eNC
  have hIns2M := TransitiveModel.insert_mem hω2M hω2M
  have heAllInj : HasInjectionIn M (insert ∅ NonemptyCnt) (insert (lmaLambda M) (lmaLambda M)) := by
    refine ⟨eAll, TransitiveModel.insert_mem
      (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) hω2M) heNCM,
      ⟨fun p hp => ?_, fun A hA => ?_⟩, fun A₁ _ A₂ _ y _ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | h'
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨A, hA, y, hy, rfl⟩ := ZFSet.mem_prod.mp (heNCInj.1.1 h')
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hA, ZFSet.mem_insert_of_mem _ hy⟩
    · rcases ZFSet.mem_insert_iff.mp hA with rfl | hA'
      · refine ⟨lmaLambda M, ZFSet.mem_insert _ _, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact (ZFSet.pair_inj.mp hp).2
        · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h')).1).2
            (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨y, hAy, hU⟩ := heNCInj.1.2 A hA'
        refine ⟨y, ZFSet.mem_insert_of_mem _ hAy, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact ((ZFSet.mem_sdiff.mp hA').2 (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp hp).1)).elim
        · exact hU y' h'
    · rcases ZFSet.mem_insert_iff.mp h1 with hp1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with hp2 | h2'
      · exact (ZFSet.pair_inj.mp hp1).1.trans (ZFSet.pair_inj.mp hp2).1.symm
      · exact (ZFSet.mem_irrefl (lmaLambda M)
          ((ZFSet.pair_inj.mp hp1).2 ▸ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h2')).2)).elim
      · exact (ZFSet.mem_irrefl (lmaLambda M)
          ((ZFSet.pair_inj.mp hp2).2 ▸ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).2)).elim
      · exact heNCInj.2 A₁ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).1
          A₂ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h2')).1 y
          (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).2 h1' h2'
  have hSubIns : cntSubsetsIn M P ⊆ insert ∅ NonemptyCnt := fun A hA => by
    by_cases h0 : A = ∅
    · exact h0 ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _
        (ZFSet.mem_sdiff.mpr ⟨hA, fun h => h0 (ZFSet.mem_singleton.mp h)⟩)
  exact hasInjectionIn_trans hCntM (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNCM)
    hω2M (hasInjectionIn_of_subset hCntM hSubIns)
    (hasInjectionIn_trans (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNCM)
      hIns2M hω2M heAllInj (hasInjectionIn_insert_card hω2M (omega_subset_lmaLambda) hω2M))


/-- Under `GCHIn M`, `lmaNicePreorders M` injects into `ω₂^M`. -/
private theorem lma_hasInjectionIn_nicePreorders_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (lmaNicePreorders M) (lmaLambda M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hP11M := TransitiveModel.prod_mem hω1M hω1M
  have hDomM := fsDomain_mem (M := M) hω2M
  have hCntM := cntSubsetsIn_mem hDomM
  have hCntInj : HasInjectionIn M (cntSubsetsIn M (fsDomain M (lmaLambda M))) (lmaLambda M) :=
    lma_hasInjectionIn_cntSubsets_of_gch hGCH hDomM (empty_mem_fsDomain hω2M)
      lma_hasInjectionIn_fsDomain
  have h0ω2 : (∅ : ZFSet.{u}) ∈ lmaLambda M := omega_subset_lmaLambda (zfNat_mem_omega 0)
  have h1 := hasInjectionIn_funsIn_of_codomain hP11M hCntM hω2M hCntInj
  have h2 := hasInjectionIn_funsIn_of_domain_inj hP11M hω1M hω2M h0ω2
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  exact hasInjectionIn_trans lmaNicePreorders_mem (TransitiveModel.funsIn_mem hP11M hω2M) hω2M h1
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hP11M hω2M)
      (TransitiveModel.funsIn_mem hω1M hω2M) hω2M h2
      (lma_hasInjectionIn_funsIn_aleph1_of_gch hGCH))

/-- Under `GCHIn M`, there exists a bookkeeping function `book : ω₂^M → lmaNicePreorders M` in `M`
hitting every `F ∈ lmaNicePreorders M` at arbitrarily large stages below `ω₂^M`. -/
theorem lma_exists_bookkeeping_of_gch (hGCH : GCHIn M) :
    ∃ book ∈ M, ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book ∧
      ∀ F ∈ lmaNicePreorders M, ∀ α₀ ∈ lmaLambda M,
        ∃ α ∈ lmaLambda M, α₀ ∈ α ∧ apply book α = F := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hNiceM := lmaNicePreorders_mem (M := M)
  -- `F₀` constant `∅` witnesses nonemptiness of `lmaNicePreorders M`.
  let F₀ := ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {∅}
  have hF₀In : F₀ ∈ lmaNicePreorders M := by
    have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (lmaLambda M)) :=
      (mem_cntSubsetsIn (fsDomain_mem hω2M)).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isCountableIn_empty⟩
    refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
      (cntSubsetsIn_mem (fsDomain_mem hω2M))).mpr
      ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M)
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
       fun p hp => by
        obtain ⟨u, hu, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hu, (ZFSet.mem_singleton.mp hy) ▸ h0Cnt⟩,
       fun u hu => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mpr rfl⟩,
        fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
  -- Surjection `s : ω₂^M ↠ lmaNicePreorders M` and surjection `π : ω₂^M ↠ ω₂^M × ω₂^M`.
  obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hNiceM hω2M hF₀In
    (lma_hasInjectionIn_nicePreorders_of_gch hGCH)
  have h0ω2 : (∅ : ZFSet.{u}) ∈ lmaLambda M := omega_subset_lmaLambda (zfNat_mem_omega 0)
  obtain ⟨π, hπM, hπFunc, hπSurj⟩ := hasSurjectionIn_of_hasInjectionIn
    (TransitiveModel.prod_mem hω2M hω2M) hω2M (ZFSet.pair_mem_prod.mpr ⟨h0ω2, h0ω2⟩)
    (hasInjectionIn_card_prod_self hω2M isCardinalIn_lmaLambda (omega_subset_lmaLambda))
  -- Compose `α ↦ s(fst(π(α)))`? Wait: we want `∃ α > α₀` with `book(α) = F`!
  -- Since `π : ω₂ ↠ ω₂ × ω₂` is surjective, for any `γ ∈ ω₂` with `s(γ) = F` and any `α₀ ∈ ω₂`,
  -- `{(γ, δ) | δ ∈ ω₂}` has size `ω₂` (cannot map into `insert α₀ α₀` of size `≤ ω₁`),
  -- so some `α ∈ ω₂` with `α₀ ∈ α` has `π(α) = (γ, δ)` for some `δ ∈ ω₂`!!
  let book := ZFSet.sep (fun pr => ∃ α F, pr = ZFSet.pair α F ∧ α ∈ lmaLambda M ∧
      F ∈ lmaNicePreorders M ∧ ∃ γ ∈ lmaLambda M, ∃ δ ∈ lmaLambda M,
        ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∧ ZFSet.pair γ F ∈ s)
    (ZFSet.prod (lmaLambda M) (lmaNicePreorders M))
  have hBookM : book ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ω₂, 2=Nice, 3=π, 4=s`
        ∃ α F, ρ 0 = ZFSet.pair α F ∧ α ∈ ρ 1 ∧ F ∈ ρ 2 ∧
          ∃ γ ∈ ρ 1, ∃ δ ∈ ρ 1, ZFSet.pair α (ZFSet.pair γ δ) ∈ ρ 3 ∧ ZFSet.pair γ F ∈ ρ 4) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((hPairMem 3 1 0 7).and (PureDelta0.pair_mem 1 2 8))))))
    have hD1 := hRaw.toDefinable1 (M := M) [lmaLambda M, lmaNicePreorders M, π, s] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω2M hNiceM)
  have hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book := by
    refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun α hα => ?_⟩
    obtain ⟨q, hαq, _⟩ := hπFunc.2 α hα
    obtain ⟨γ, hγ, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hπFunc.1 hαq)).2
    obtain ⟨F, hγF, _⟩ := hsFunc.2 γ hγ
    have hFN := (ZFSet.pair_mem_prod.mp (hsFunc.1 hγF)).2
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hFN⟩,
      α, F, rfl, hα, hFN, γ, hγ, δ, hδ, hαq, hγF⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, hp, _, _, γ', _, δ', _, hαq', hγ'F'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hqEq := (isFunction_of_isFunc hπFunc).2 α _ _ hαq' hαq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hqEq
    exact (isFunction_of_isFunc hsFunc).2 γ' F' F hγ'F' hγF
  refine ⟨book, hBookM, hBookFunc, fun F hFN α₀ hα₀ => ?_⟩
  obtain ⟨γ, hγ, hγF⟩ := hsSurj F hFN
  -- Cannot have every `(γ, δ)` (`δ ∈ ω₂`) hit only by `α ≤ α₀`, since `|insert α₀ α₀| ≤ ω₁ < ω₂`!
  by_contra hNo; push Not at hNo
  -- Build a surjection `insert α₀ α₀ ↠ ω₂` (contradicting `isCardinalIn_lmaLambda`) via `π`!
  have hα₀M := TransitiveModel.trans hω2M hα₀
  have hInsM := TransitiveModel.insert_mem hα₀M hα₀M
  let g := ZFSet.sep (fun pr => ∃ α δ, pr = ZFSet.pair α δ ∧ α ∈ insert α₀ α₀ ∧ δ ∈ lmaLambda M ∧
      (ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∨
       ((∀ δ' ∈ lmaLambda M, ZFSet.pair α (ZFSet.pair γ δ') ∉ π) ∧ δ = ∅)))
    (ZFSet.prod (insert α₀ α₀) (lmaLambda M))
  have hgM : g ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ins, 2=ω₂, 3=γ, 4=π`
        ∃ α δ, ρ 0 = ZFSet.pair α δ ∧ α ∈ ρ 1 ∧ δ ∈ ρ 2 ∧
          (ZFSet.pair α (ZFSet.pair (ρ 3) δ) ∈ ρ 4 ∨
           ((∀ δ' ∈ ρ 2, ZFSet.pair α (ZFSet.pair (ρ 3) δ') ∉ ρ 4) ∧ δ = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((hPairMem 1 5 0 6).or
          ((PureDelta0.ball 4 (hPairMem 2 6 0 7).not).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [insert α₀ α₀, lmaLambda M, γ, π] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hInsM
        · exact hω2M
        · exact TransitiveModel.trans hω2M hγ
        · exact hπM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hInsM hω2M)
  have hgSurj : HasSurjectionIn M (insert α₀ α₀) (lmaLambda M) := by
    refine ⟨g, hgM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun α hα => ?_⟩, fun δ hδ => ?_⟩
    · by_cases hHit : ∃ δ ∈ lmaLambda M, ZFSet.pair α (ZFSet.pair γ δ) ∈ π
      · obtain ⟨δ, hδ, hαπ⟩ := hHit
        refine ⟨δ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hδ⟩,
          α, δ, rfl, hα, hδ, Or.inl hαπ⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, hαπ' | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hπFunc).2 α _ _ hαπ' hαπ)).2
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo δ hδ hαπ).elim
      · have hNo' : ∀ δ' ∈ lmaLambda M, ZFSet.pair α (ZFSet.pair γ δ') ∉ π :=
          fun δ' hδ' h => hHit ⟨δ', hδ', h⟩
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, h0ω2⟩,
          α, ∅, rfl, hα, h0ω2, Or.inr ⟨hNo', rfl⟩⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, hδ'2, hαπ' | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo' δ' hδ'2 hαπ').elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨α, hαω2, hαπ⟩ := hπSurj (ZFSet.pair γ δ) (ZFSet.pair_mem_prod.mpr ⟨hγ, hδ⟩)
      have hAppEq : apply book α = F := apply_eq_of_mem (isFunction_of_isFunc hBookFunc)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαω2, hFN⟩,
          α, F, rfl, hαω2, hFN, γ, hγ, δ, hδ, hαπ, hγF⟩)
      have hαIns : α ∈ insert α₀ α₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hω2Ord.mem hαω2) (hω2Ord.mem hα₀) with
          hlt | heq | hgt
        · exact ZFSet.mem_insert_of_mem _ hlt
        · exact heq ▸ ZFSet.mem_insert _ _
        · exact (hNo α hαω2 hgt hAppEq).elim
      exact ⟨α, hαIns, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαIns, hδ⟩,
        α, δ, rfl, hαIns, hδ, Or.inl hαπ⟩⟩
  have hInsω2 : insert α₀ α₀ ∈ lmaLambda M := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_lmaLambda
      (omega_subset_lmaLambda)
    have hLt : α₀.rank < (lmaLambda M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (hω2Ord.mem hα₀).toZFSet_rank_eq,
        hω2Ord.toZFSet_rank_eq]; exact hα₀
    rw [← hω2Ord.toZFSet_rank_eq, ← (hω2Ord.mem hα₀).toZFSet_rank_eq, ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  exact isCardinalIn_lmaLambda.2 (insert α₀ α₀) hInsω2
    (hasInjectionIn_of_hasSurjectionIn hω2M hInsM hgSurj)


/-- `F` is forced by `∅` to name a ccc preorder on `ω₁^M` over `(fsDomain M α, leα)`:
no condition `p ∈ Pα` and nice name `g ∈ lmaCntFuns M` force an unbounded antichain in `ω₁^M`. -/
def LMAIsCCC (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  ∀ g ∈ lmaCntFuns M, ∀ p ∈ fsDomain M α,
    ¬ ((∀ γ ∈ aleph1In M, ∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
          ∃ r ∈ fsDomain M α, ZFSet.pair r q ∈ leα ∧
            ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA (fsDomain M α) leα g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
            FSInA (fsDomain M α) leα g q ξ → FSInA (fsDomain M α) leα g q η →
            ∀ r ∈ fsDomain M α, ZFSet.pair r q ∈ leα → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem (fsDomain M α) leα F r ζ ξ ∧
                 FSNameMem (fsDomain M α) leα F r ζ η)))

/-- Combined stage validity predicate: `F` is forced to be a ccc preorder on `ω₁^M` with top `∅`. -/
def LMAStageGood (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  FSIsPreorder M α leα F ∧ LMAIsCCC M α leα F


private theorem pureDelta0_lmaStageGood :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ (ρ 6)) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ p ∈ ρ 4, dom p ⊆ ρ 0 → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair η ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1))) ∧
      (∀ g ∈ ρ 5, ∀ p ∈ ρ 4, dom p ⊆ ρ 0 →
        ¬ ((∀ γ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
              ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
                ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                  ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                    ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
           (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
              ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                ∀ r ∈ ρ 4, dom r ⊆ ρ 0 → ZFSet.pair r q ∈ ρ 1 → ∀ ζ ∈ ρ 3,
                  ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
                     (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ η) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1)))))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let mRefl : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 0 | 5 => 0 | _ => 5
  let mTop : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 0 | 5 => 7 | _ => 5
  let mTr1 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 8
  let mTr2 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 1 | 5 => 0 | _ => 8
  let mTr3 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 0 | _ => 8
  have hPre :=
    (PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mRefl)).and
    ((PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mTop)).and
     (PureDelta0.ball 4 ((hDomSub 0 1).imp (PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 6
       ((pureDelta0_fsNameMem.reindex mTr1).imp
        ((pureDelta0_fsNameMem.reindex mTr2).imp (pureDelta0_fsNameMem.reindex mTr3)))))))))
  let inAUnb : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 5 | 3 => 1 | 4 => 0 | _ => 10
  have hUnb := PureDelta0.ball 5 (PureDelta0.ball 7 ((hDomSub 0 4).imp
    ((PureDelta0.pair_mem 0 2 5).imp (PureDelta0.bex 8 ((hDomSub 0 5).and
      ((PureDelta0.pair_mem 0 1 6).and (PureDelta0.bex 8 ((PureDelta0.mem 3 0).and
        (pureDelta0_fsInA.reindex inAUnb)))))))))
  let inA1 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 2 | _ => 9
  let inA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 1 | _ => 9
  let mC1 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 4 | _ => 11
  let mC2 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 11
  have hAnti := PureDelta0.ball 5 (PureDelta0.ball 6 ((PureDelta0.eq 1 0).not.imp
    (PureDelta0.ball 8 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 3 6).imp
      ((pureDelta0_fsInA.reindex inA1).imp ((pureDelta0_fsInA.reindex inA2).imp
        (PureDelta0.ball 9 ((hDomSub 0 6).imp ((PureDelta0.pair_mem 0 1 7).imp
          (PureDelta0.ball 9 (((pureDelta0_fsNameMem.reindex mC1).and
            (pureDelta0_fsNameMem.reindex mC2)).not))))))))))))
  have hCCC := PureDelta0.ball 5 (PureDelta0.ball 5 ((hDomSub 0 2).imp (hUnb.and hAnti).not))
  exact hPre.and hCCC

/-- Equivalence between the raw `PureDelta0` predicate and `LMAStageGood` for `α ⊆ ω₂^M` and
`F ∈ lmaNicePreorders M`. -/
private theorem lmaStageGood_iff_raw {α leα F : ZFSet.{u}} (hαM : α ∈ M) (hαSub : α ⊆ lmaLambda M)
    (hFN : F ∈ lmaNicePreorders M) :
    LMAStageGood M α leα F ↔
      ((∀ ξ ∈ aleph1In M, ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q ∅ ∈ leα →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) ∧
       (∀ ξ ∈ aleph1In M, ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q ∅ ∈ leα →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ∅) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) ∧
       (∀ p ∈ fsDomain M (lmaLambda M), dom p ⊆ α →
          ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ ζ ∈ aleph1In M,
          (∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
                ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) →
          (∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair η ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) →
          (∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα))) ∧
      (∀ g ∈ lmaCntFuns M, ∀ p ∈ fsDomain M (lmaLambda M), dom p ⊆ α →
        ¬ ((∀ γ ∈ aleph1In M, ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
              ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
                ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧
                  ∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' r ∈ leα →
                    ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                        ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r' t ∈ leα) ∧
           (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
              ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
                (∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' q ∈ leα →
                  ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                    ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                      ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r' t ∈ leα) →
                (∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' q ∈ leα →
                  ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                    ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                      ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r' t ∈ leα) →
                ∀ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α → ZFSet.pair r q ∈ leα → ∀ ζ ∈ aleph1In M,
                  ¬ ((∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' r ∈ leα →
                        ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ F ∧
                            ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧
                              ZFSet.pair r' t ∈ leα) ∧
                     (∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' r ∈ leα →
                        ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ η) S ∈ F ∧
                            ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧
                              ZFSet.pair r' t ∈ leα))))) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hDomIff : ∀ p, p ∈ fsDomain M α ↔ p ∈ fsDomain M (lmaLambda M) ∧ dom p ⊆ α :=
    fun p => mem_fsDomain_iff_dom_subset hαM hω2M hαSub
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem (fsDomain_mem hω2M))).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M α) leα F p ξ η ↔
        ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ g ∈ lmaCntFuns M, ∀ p ξ, ξ ∈ aleph1In M →
      (FSInA (fsDomain M α) leα g p ξ ↔
        ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) := by
    intro g hg p ξ hξ
    have hgFunc :=
      ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem (fsDomain_mem hω2M))).mp hg).2
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc).2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  unfold LMAStageGood FSIsPreorder LMAIsCCC
  refine and_congr (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMemIff ∅ ξ ξ hξ hξ)
    (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMemIff ∅ ξ ∅ hξ h01)
      (forall_congr' fun p => by
        rw [hDomIff, and_imp]
        exact imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ξ => imp_congr_right fun hξ =>
          forall_congr' fun η => imp_congr_right fun hη =>
          forall_congr' fun ζ => imp_congr_right fun hζ =>
          imp_congr (hMemIff p ξ η hξ hη)
            (imp_congr (hMemIff p η ζ hη hζ) (hMemIff p ξ ζ hξ hζ))))) ?_
  refine forall_congr' fun g => imp_congr_right fun hg => forall_congr' fun p => by
    rw [hDomIff, and_imp]
    refine imp_congr_right fun _ => imp_congr_right fun _ => not_congr (and_congr ?_ ?_)
    · refine forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          exists_congr fun r => by
          simp only [hDomIff, and_assoc]
          exact and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun ξ => and_congr_right fun hξ => and_congr_right fun _ =>
            hInAIff g hg r ξ hξ
    · refine forall_congr' fun ξ => imp_congr_right fun hξ =>
        forall_congr' fun η => imp_congr_right fun hη => imp_congr_right fun _ =>
        forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr (hInAIff g hg q ξ hξ) (imp_congr (hInAIff g hg q η hη)
            (forall_congr' fun r => by
              rw [hDomIff, and_imp]
              exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun ζ => imp_congr_right fun hζ =>
                not_congr (and_congr (hMemIff r ζ ξ hζ hξ) (hMemIff r ζ η hζ hη))))

/-- Step function for defining `lmaIterLe book α` by `wfRec` on `α ∈ insert ω₂^M ω₂^M`. -/
def lmaIterStep (M : Set ZFSet.{u}) [TransitiveModel M] (book α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧ p ∈ fsDomain M α ∧ q ∈ fsDomain M α ∧
      dom q ⊆ dom p ∧ ∀ β ∈ dom q,
        LMAStageGood M β (apply r β) (apply book β) →
        FSNameMem (fsDomain M β) (apply r β) (apply book β)
          (restrict p β) (apply p β) (apply q β))
    (ZFSet.prod (fsDomain M (lmaLambda M)) (fsDomain M (lmaLambda M)))

/-- The preorder relation `≤_α` of stage `α ≤ ω₂^M` of the finite-support iteration. -/
def lmaIterLe (M : Set ZFSet.{u}) [TransitiveModel M] (book α : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (lmaIterStep M book) α

/-- Raw `PureDelta0` predicate for `lmaIterStep` over `P₂ × P₂` with env
`0=pr, 1=α, 2=r, 3=ω₁, 4=P₂, 5=CntFuns, 6=book, 7=∅`. -/
private theorem pureDelta0_lmaIterStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p q, ρ 0 = ZFSet.pair p q ∧ dom p ⊆ ρ 1 ∧ dom q ⊆ ρ 1 ∧
        (∀ β ∈ dom q, β ∈ dom p) ∧
        ∀ β ∈ dom q, ∀ leβ ∈ ran (ρ 2), ZFSet.pair β leβ ∈ ρ 2 →
          ∀ Fβ ∈ ran (ρ 6), ZFSet.pair β Fβ ∈ ρ 6 →
            ∀ p' ∈ ρ 4,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ p')) →
              (((∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ (ρ 7)) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ p₀ ∈ ρ 4, dom p₀ ⊆ β → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ η) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair η ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ))) ∧
               (∀ g ∈ ρ 5, ∀ p₀ ∈ ρ 4, dom p₀ ⊆ β →
                 ¬ ((∀ γ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                       ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                         ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                           ∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                                 ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
                       ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         ∀ r₀ ∈ ρ 4, dom r₀ ⊆ β → ZFSet.pair r₀ q₀ ∈ leβ → ∀ ζ ∈ ρ 3,
                           ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                              (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ η) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ)))))) →
              ∀ ξp ∈ ρ 3, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ ρ 3, ZFSet.pair β ξq ∈ q →
                ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let shGood' : ℕ → ℕ | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 9 | 4 => 10 | 5 => 11 | _ => 13
  let shMem' : ℕ → ℕ | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 12
  have hRestrP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 5 ∧ ∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 9, z = ZFSet.pair γ ξ) ∧
      (∀ z ∈ ρ 5, (∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 9, z = ZFSet.pair γ ξ) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
      (PureDelta0.bex 4 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  exact PureDelta0.bex_pair 0 ((hDomSub 1 3).and ((hDomSub 0 3).and
    ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).and
     (PureDelta0.ball_dom 0 (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
       (PureDelta0.ball_ran 10 ((PureDelta0.pair_mem 2 0 11).imp
         (PureDelta0.ball 9 (hRestrP.imp ((pureDelta0_lmaStageGood.reindex shGood').imp
           (PureDelta0.ball 9 ((PureDelta0.pair_mem 4 0 6).imp
             (PureDelta0.ball 10 ((PureDelta0.pair_mem 5 0 6).imp
               (pureDelta0_fsNameMem.reindex shMem'))))))))))))))))


private theorem lma_isFunction_wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    IsFunction (wfRecGraph G x) :=
  ⟨fun _ hp => let ⟨y, _, hy⟩ := mem_wfRecGraph.mp hp; ⟨y, wfRec G y, hy⟩,
   fun _ _ _ h1 h2 => by
     obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
     obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
     exact congrArg (wfRec G) hEq⟩

/-- `wfRecGraph (lmaIterStep M book) (insert ω₂^M ω₂^M) ∈ M` for `book` in `M`. -/
private theorem lmaIterLe_graph_mem {book : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book) :
    wfRecGraph (lmaIterStep M book) (insert (lmaLambda M) (lmaLambda M)) ∈ M := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hP2M := fsDomain_mem (M := M) hω2M
  have hCntFunsM := lmaCntFuns_mem (M := M)
  let l := [aleph1In M, fsDomain M (lmaLambda M), lmaCntFuns M, book, ∅]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl <;>
      first | exact hω1M | exact hP2M | exact hCntFunsM | exact hBookM |
        exact TransitiveModel.empty_mem M
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_lmaIterStep
    (TransitiveModel.prod_mem hP2M hP2M) l hl
  let G_raw : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun x r =>
    ZFSet.sep (fun z =>
      let ρ := envCons z (envCons x (envCons r (envOfList l)))
      ∃ p q, ρ 0 = ZFSet.pair p q ∧ dom p ⊆ ρ 1 ∧ dom q ⊆ ρ 1 ∧
        (∀ β ∈ dom q, β ∈ dom p) ∧
        ∀ β ∈ dom q, ∀ leβ ∈ ran (ρ 2), ZFSet.pair β leβ ∈ ρ 2 →
          ∀ Fβ ∈ ran (ρ 6), ZFSet.pair β Fβ ∈ ρ 6 →
            ∀ p' ∈ ρ 4,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ p')) →
              (((∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ (ρ 7)) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ p₀ ∈ ρ 4, dom p₀ ⊆ β → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ η) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair η ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ))) ∧
               (∀ g ∈ ρ 5, ∀ p₀ ∈ ρ 4, dom p₀ ⊆ β →
                 ¬ ((∀ γ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                       ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                         ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                           ∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                                 ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
                       ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         ∀ r₀ ∈ ρ 4, dom r₀ ⊆ β → ZFSet.pair r₀ q₀ ∈ leβ → ∀ ζ ∈ ρ 3,
                           ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                              (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ η) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ)))))) →
              ∀ ξp ∈ ρ 3, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ ρ 3, ZFSet.pair β ξq ∈ q →
                ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ)
      (ZFSet.prod (fsDomain M (lmaLambda M)) (fsDomain M (lmaLambda M)))
  have hGraphRawM : wfRecGraph G_raw (insert (lmaLambda M) (lmaLambda M)) ∈ M :=
    wfRecGraph_mem hGM hGDef (TransitiveModel.insert_mem hω2M hω2M)
  have hRecEq : ∀ α ∈ insert (lmaLambda M) (lmaLambda M),
      wfRec (lmaIterStep M book) α = wfRec G_raw α := by
    intro α hα
    refine ZFSet.mem_wf.induction
      (C := fun γ => γ ∈ insert (lmaLambda M) (lmaLambda M) →
        wfRec (lmaIterStep M book) γ = wfRec G_raw γ)
      α (fun α ih hα => ?_) hα
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
      · exact fun _ h => h
      · exact fun β hβ => hω2Ord.isTransitive _ hα2 hβ
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
      · exact hω2M
      · exact TransitiveModel.trans hω2M hα2
    rw [wfRec_eq, wfRec_eq]; dsimp only [lmaIterStep, G_raw]
    have hGraphEq : wfRecGraph (lmaIterStep M book) α = wfRecGraph G_raw α := by
      ext pr; simp only [mem_wfRecGraph]
      exact exists_congr fun β => and_congr_right fun hβα => by
        rw [ih β hβα (ZFSet.mem_insert_of_mem _ (hαSub hβα))]
    rw [← hGraphEq]
    ext pr; simp only [ZFSet.mem_sep, envCons_zero, envCons_succ, envOfList, l,
      List.getD_cons_zero, List.getD_cons_succ]
    refine and_congr_right fun hprProd => ?_
    obtain ⟨p, hp0, q, hq0, rfl⟩ := ZFSet.mem_prod.mp hprProd
    constructor
    · rintro ⟨p', q', hpq, hpα, hqα, hdomSub, hCond⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, q, rfl, (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hpα |>.2,
        (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hqα |>.2,
        fun β hβ => hdomSub hβ, fun β hβq leβ _ hβle Fβ _ hβF p' hp'P2 hRestr hGoodRaw
          ξp hξp hβξp ξq hξq hβξq => ?_⟩
      have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hqα).2 hβq
      have hβ2 : β ∈ lmaLambda M := hαSub hβα
      have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
      have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
      have hleEq : leβ = apply (wfRecGraph (lmaIterStep M book) α) β :=
        (apply_eq_of_mem (lma_isFunction_wfRecGraph _ _) hβle).symm
      have hFEq : Fβ = apply book β := (apply_eq_of_mem (isFunction_of_isFunc hBookFunc) hβF).symm
      have hFN : Fβ ∈ lmaNicePreorders M := (ZFSet.pair_mem_prod.mp (hBookFunc.1 hβF)).2
      have hp'Eq : p' = restrict p β := by
        ext z; constructor
        · intro hz
          obtain ⟨hzp, γ, hγβ, ξ, _, rfl⟩ := hRestr.1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, rfl⟩
        · intro hz
          obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
          have hξ1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hp0).2.1 hzp)).2
          exact hRestr.2 _ hzp ⟨γ, hγβ, ξ, hξ1, rfl⟩
      have hGood : LMAStageGood M β
          (apply (wfRecGraph (lmaIterStep M book) α) β) (apply book β) := by
        rw [← hleEq, ← hFEq]; exact (lmaStageGood_iff_raw hβM hβSub hFN).mpr hGoodRaw
      have hMem := hCond β hβq hGood
      have hξpEq : apply p β = ξp := apply_eq_of_mem ((mem_fsDomain hω2M).mp hp0).2.2.1 hβξp
      have hξqEq : apply q β = ξq := apply_eq_of_mem ((mem_fsDomain hω2M).mp hq0).2.2.1 hβξq
      rw [hξpEq, hξqEq, ← hleEq, ← hFEq, ← hp'Eq] at hMem
      have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mp hFN).2
      have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξp, hξq⟩)
      intro q₀ hq₀P2 hq₀D hq₀le
      obtain ⟨r₀, hr₀β, hr₀q₀, t, htF, htβ, hr₀t⟩ :=
        hMem q₀ ((mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mpr ⟨hq₀P2, hq₀D⟩) hq₀le
      obtain ⟨hr₀P2, hr₀D⟩ := (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp hr₀β
      obtain ⟨htP2, htD⟩ := (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp htβ
      exact ⟨r₀, hr₀P2, hr₀D, hr₀q₀, apply Fβ (ZFSet.pair ξp ξq), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
        t, htF, htP2, htD, hr₀t⟩
    · rintro ⟨p', q', hpq, hdp, hdq, hdomSub, hCond⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, q, rfl, (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mpr ⟨hp0, hdp⟩,
        (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mpr ⟨hq0, hdq⟩,
        fun β hβ => hdomSub β hβ, fun β hβq hGood => ?_⟩
      have hβα : β ∈ α := hdq hβq
      have hβ2 : β ∈ lmaLambda M := hαSub hβα
      have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
      have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
      have hβGraph : ZFSet.pair β (wfRec (lmaIterStep M book) β) ∈
          wfRecGraph (lmaIterStep M book) α := mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
      have hleEq : apply (wfRecGraph (lmaIterStep M book) α) β = wfRec (lmaIterStep M book) β :=
        apply_eq_of_mem (lma_isFunction_wfRecGraph _ _) hβGraph
      have hβBook := pair_apply_mem (isFunction_of_isFunc hBookFunc)
        ((dom_eq_of_isFunc hBookFunc).symm ▸ hβ2)
      have hFN : apply book β ∈ lmaNicePreorders M :=
        (ZFSet.pair_mem_prod.mp (hBookFunc.1 hβBook)).2
      have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mp hFN).2
      have hp'P2 : restrict p β ∈ fsDomain M (lmaLambda M) :=
        fsDomain_mono hβM hω2M hβSub (restrict_mem_fsDomain hω2M hβM hβSub hp0)
      have hRestr : (∀ z ∈ restrict p β, z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
          (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ restrict p β) :=
        ⟨fun z hz => by
          obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, γ, hγβ, ξ, (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hp0).2.1 hzp)).2,
            rfl⟩,
         fun z hzp ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, hzeq⟩⟩
      have hβξp := pair_apply_mem ((mem_fsDomain hω2M).mp hp0).2.2.1 (hdomSub β hβq)
      have hβξq := pair_apply_mem ((mem_fsDomain hω2M).mp hq0).2.2.1 hβq
      have hξp1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hp0).2.1 hβξp)).2
      have hξq1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hq0).2.1 hβξq)).2
      have hGoodRaw := (lmaStageGood_iff_raw hβM hβSub hFN).mp (hleEq ▸ hGood)
      intro q₀ hq₀β hq₀le
      obtain ⟨hq₀P2, hq₀D⟩ := (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp hq₀β
      rw [hleEq] at hq₀le ⊢
      obtain ⟨r₀, hr₀P2, hr₀D, hr₀q₀, S, _, hFS, t, htS, htP2, htD, hr₀t⟩ :=
        hCond β hβq (wfRec (lmaIterStep M book) β) (mem_ran.mpr ⟨_, hβGraph⟩) hβGraph
          (apply book β) (mem_ran.mpr ⟨_, hβBook⟩) hβBook (restrict p β) hp'P2 hRestr hGoodRaw
          (apply p β) hξp1 hβξp (apply q β) hξq1 hβξq q₀ hq₀P2 hq₀D hq₀le
      have hSEq : S = apply (apply book β) (ZFSet.pair (apply p β) (apply q β)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
      exact ⟨r₀, (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mpr ⟨hr₀P2, hr₀D⟩, hr₀q₀,
        t, hSEq ▸ htS, (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mpr ⟨htP2, htD⟩, hr₀t⟩
  have hGraphEqFull : wfRecGraph (lmaIterStep M book) (insert (lmaLambda M) (lmaLambda M)) =
      wfRecGraph G_raw (insert (lmaLambda M) (lmaLambda M)) := by
    ext pr; simp only [mem_wfRecGraph]
    exact exists_congr fun α => and_congr_right fun hα => by rw [hRecEq α hα]
  rw [hGraphEqFull]; exact hGraphRawM

/-- `lmaIterLe M book α ∈ M` for every stage `α ≤ lmaLambda M`. -/
theorem lmaIterLe_mem {book α : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) :
    lmaIterLe M book α ∈ M := by
  have hG := lmaIterLe_graph_mem (M := M) hBookM hBookFunc
  have hPr : ZFSet.pair α (lmaIterLe M book α) ∈
      wfRecGraph (lmaIterStep M book) (insert (lmaLambda M) (lmaLambda M)) :=
    mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
  have hPrM : ZFSet.pair α (lmaIterLe M book α) ∈ M := TransitiveModel.trans hG hPr
  have hUpM : ({α, lmaIterLe M book α} : ZFSet.{u}) ∈ M :=
    TransitiveModel.trans hPrM (by unfold ZFSet.pair; simp)
  exact TransitiveModel.trans hUpM (by simp)

/-- Unfolding characterization of `pair p q ∈ lmaIterLe M book α`. -/
private theorem mem_lmaIterLe_iff {book α p q : ZFSet.{u}}
    (hαSub : α ⊆ lmaLambda M) (hαM : α ∈ M) :
    ZFSet.pair p q ∈ lmaIterLe M book α ↔
      p ∈ fsDomain M α ∧ q ∈ fsDomain M α ∧ dom q ⊆ dom p ∧
      ∀ β ∈ dom q,
        LMAStageGood M β (lmaIterLe M book β) (apply book β) →
        FSNameMem (fsDomain M β) (lmaIterLe M book β) (apply book β)
          (restrict p β) (apply p β) (apply q β) := by
  unfold lmaIterLe
  rw [wfRec_eq]; dsimp only [lmaIterStep]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, p', q', hpq, hpα, hqα, hdomSub, hCond⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    refine ⟨hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM lmaLambda_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (lmaIterStep M book) α) β = wfRec (lmaIterStep M book) β :=
      apply_eq_of_mem (lma_isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [← hApp]; exact hCond β hβq (hApp ▸ hGood)
  · rintro ⟨hpα, hqα, hdomSub, hCond⟩
    refine ⟨⟨fsDomain_mono hαM lmaLambda_mem hαSub hpα,
      fsDomain_mono hαM lmaLambda_mem hαSub hqα⟩,
      p, q, rfl, hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM lmaLambda_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (lmaIterStep M book) α) β = wfRec (lmaIterStep M book) β :=
      apply_eq_of_mem (lma_isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [hApp]; exact hCond β hβq (hApp ▸ hGood)

/-- Preorder and restriction properties of `lmaIterLe M book α` at every stage
`α ≤ lmaLambda M`. -/
theorem lmaIterLe_preorder_and_restrict {book : ZFSet.{u}} :
    ∀ α ∈ insert (lmaLambda M) (lmaLambda M),
      (∀ p ∈ fsDomain M α, ZFSet.pair p p ∈ lmaIterLe M book α) ∧
      (∀ p q r, ZFSet.pair p q ∈ lmaIterLe M book α → ZFSet.pair q r ∈ lmaIterLe M book α →
        ZFSet.pair p r ∈ lmaIterLe M book α) ∧
      (∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ lmaIterLe M book α →
        ZFSet.pair (restrict p β) (restrict q β) ∈ lmaIterLe M book β) := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => γ ∈ insert (lmaLambda M) (lmaLambda M) →
      (∀ p ∈ fsDomain M γ, ZFSet.pair p p ∈ lmaIterLe M book γ) ∧
      (∀ p q r, ZFSet.pair p q ∈ lmaIterLe M book γ → ZFSet.pair q r ∈ lmaIterLe M book γ →
        ZFSet.pair p r ∈ lmaIterLe M book γ) ∧
      (∀ β ∈ γ, ∀ p q, ZFSet.pair p q ∈ lmaIterLe M book γ →
        ZFSet.pair (restrict p β) (restrict q β) ∈ lmaIterLe M book β)) α (fun α ih hα => ?_) hα
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact fun _ h => h
    · exact fun β hβ => hω2Ord.isTransitive _ hα2 hβ
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact hω2M
    · exact TransitiveModel.trans hω2M hα2
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact hω2Ord
    · exact hω2Ord.mem hα2
  have hRestr : ∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ lmaIterLe M book α →
      ZFSet.pair (restrict p β) (restrict q β) ∈ lmaIterLe M book β := by
    intro β hβα p q hpq
    obtain ⟨hpα, hqα, hdomSub, hCond⟩ := (mem_lmaIterLe_iff hαSub hαM).mp hpq
    have hβ2 : β ∈ lmaLambda M := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    rw [mem_lmaIterLe_iff hβSub hβM]
    refine ⟨restrict_mem_fsDomain hαM hβM hβSubα hpα, restrict_mem_fsDomain hαM hβM hβSubα hqα,
      fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · rw [dom_restrict] at hγ ⊢
      exact ZFSet.mem_inter.mpr ⟨hdomSub (ZFSet.mem_inter.mp hγ).1, (ZFSet.mem_inter.mp hγ).2⟩
    · rw [dom_restrict] at hγ
      obtain ⟨hγq, hγβ⟩ := ZFSet.mem_inter.mp hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => (hω2Ord.mem hβ2).isTransitive _ hγβ hδ
      rw [restrict_restrict_of_subset hγSubβ,
        apply_restrict ((mem_fsDomain hαM).mp hpα).2.2.1 (hdomSub hγq) hγβ,
        apply_restrict ((mem_fsDomain hαM).mp hqα).2.2.1 hγq hγβ]
      exact hCond γ hγq hGood
  have hRefl : ∀ p ∈ fsDomain M α, ZFSet.pair p p ∈ lmaIterLe M book α := by
    intro p hpα
    rw [mem_lmaIterLe_iff hαSub hαM]
    refine ⟨hpα, hpα, fun _ h => h, fun β hβp hGood => ?_⟩
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hpα).2 hβp
    have hβ2 : β ∈ lmaLambda M := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hpα
    have hξ1 : apply p β ∈ aleph1In M := (ZFSet.pair_mem_prod.mp
      (((mem_fsDomain hαM).mp hpα).2.1
        (pair_apply_mem ((mem_fsDomain hαM).mp hpα).2.2.1 hβp))).2
    have h0le : ZFSet.pair (restrict p β) ∅ ∈ lmaIterLe M book β := by
      rw [mem_lmaIterLe_iff hβSub hβM]
      refine ⟨hpβ, empty_mem_fsDomain hβM, fun _ h => ?_, fun _ h => ?_⟩
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
    exact fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1 h0le
      (hGood.1.1 (apply p β) hξ1)
  have hTrans : ∀ p q r, ZFSet.pair p q ∈ lmaIterLe M book α →
      ZFSet.pair q r ∈ lmaIterLe M book α → ZFSet.pair p r ∈ lmaIterLe M book α := by
    intro p q r hpq hqr
    obtain ⟨hpα, hqα, hdpq, hCpq⟩ := (mem_lmaIterLe_iff hαSub hαM).mp hpq
    obtain ⟨_, hrα, hdqr, hCqr⟩ := (mem_lmaIterLe_iff hαSub hαM).mp hqr
    rw [mem_lmaIterLe_iff hαSub hαM]
    refine ⟨hpα, hrα, fun γ hγ => hdpq (hdqr hγ), fun β hβr hGood => ?_⟩
    have hβq : β ∈ dom q := hdqr hβr
    have hβp : β ∈ dom p := hdpq hβq
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hrα).2 hβr
    have hβ2 : β ∈ lmaLambda M := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hpα
    have hξp := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpα).2.1
      (pair_apply_mem ((mem_fsDomain hαM).mp hpα).2.2.1 hβp))).2
    have hξq := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hqα).2.1
      (pair_apply_mem ((mem_fsDomain hαM).mp hqα).2.2.1 hβq))).2
    have hξr := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hrα).2.1
      (pair_apply_mem ((mem_fsDomain hαM).mp hrα).2.2.1 hβr))).2
    have h1 := hCpq β hβq hGood
    have h2 := fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1
      (hRestr β hβα p q hpq) (hCqr β hβr hGood)
    exact hGood.1.2.2 (restrict p β) hpβ (apply p β) hξp (apply q β) hξq (apply r β) hξr h1 h2
  exact ⟨hRefl, hTrans, hRestr⟩

/-- Stage `α ≤ ω₂^M` of the finite-support iteration as a `ForcingPoset M`. -/
def lmaIterPoset (M : Set ZFSet.{u}) [TransitiveModel M] (book : ZFSet.{u}) (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) : ForcingPoset M where
  P := fsDomain M α
  le := lmaIterLe M book α
  one := ∅
  P_mem := fsDomain_mem (by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h)
  le_mem := lmaIterLe_mem hBookM hBookFunc hα
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := empty_mem_fsDomain (by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h)
  le_subset := fun pr hpr => by
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact lmaLambda_mem
      · exact TransitiveModel.trans lmaLambda_mem h
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun β hβ => isOrdinal_lmaLambda.isTransitive _ h hβ
    unfold lmaIterLe at hpr; rw [wfRec_eq] at hpr
    obtain ⟨_, p, q, rfl, hp, hq, _⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := (lmaIterLe_preorder_and_restrict (M := M) (book := book) α hα).1
  le_trans := fun p q r => (lmaIterLe_preorder_and_restrict (M := M) (book := book) α hα).2.1 p q r
  le_one := fun p hp => by
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact lmaLambda_mem
      · exact TransitiveModel.trans lmaLambda_mem h
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun β hβ => isOrdinal_lmaLambda.isTransitive _ h hβ
    rw [mem_lmaIterLe_iff hαSub hαM]
    refine ⟨hp, empty_mem_fsDomain hαM, fun _ h => ?_, fun _ h => ?_⟩
    · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
    · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim

private theorem lmaIter_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) (hpq : ZFSet.pair p q ∈ lmaIterLe M book α) :
    ZFSet.pair (restrict p β) (restrict q β) ∈ lmaIterLe M book β := by
  have hω2Ord := isOrdinal_lmaLambda (M := M)
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hβOrd : ZFSet.IsOrdinal β := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hαOrd with hlt | rfl | hgt
  · exact (lmaIterLe_preorder_and_restrict (M := M) (book := book) α hα).2.2 β hlt p q hpq
  · obtain ⟨hp, hq, _⟩ := (mem_lmaIterLe_iff hαSub hαM).mp hpq
    rw [restrict_eq_self_of_mem_fsDomain hαM hp, restrict_eq_self_of_mem_fsDomain hαM hq]
    exact hpq
  · exact (ZFSet.mem_irrefl α (hβSubα hgt)).elim

private theorem lmaIter_le_iff_of_mem {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) (hp : p ∈ fsDomain M β) (hq : q ∈ fsDomain M β) :
    ZFSet.pair p q ∈ lmaIterLe M book α ↔ ZFSet.pair p q ∈ lmaIterLe M book β := by
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
  have hβSub : β ⊆ lmaLambda M := fun γ hγ => hαSub (hβSubα hγ)
  rw [mem_lmaIterLe_iff hαSub hαM, mem_lmaIterLe_iff hβSub hβM]
  exact ⟨fun ⟨_, _, h1, h2⟩ => ⟨hp, hq, h1, h2⟩,
    fun ⟨_, _, h1, h2⟩ =>
      ⟨fsDomain_mono hβM hαM hβSubα hp, fsDomain_mono hβM hαM hβSubα hq, h1, h2⟩⟩

/-- Amalgamation / complete-embedding lemma: if `p ∈ P_α`, `q ∈ P_β` (`β ⊆ α`), and
`q ≤_β restrict p β`, then `r := q ∪ (p \ restrict p β) ∈ P_α` satisfies `restrict r β = q`,
`r ≤_α q`, and `r ≤_α p`. -/
private theorem lmaIter_compat_of_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) (hp : p ∈ fsDomain M α) (hq : q ∈ fsDomain M β)
    (hqle : ZFSet.pair q (restrict p β) ∈ lmaIterLe M book β) :
    let r := q ∪ (p \ restrict p β)
    r ∈ fsDomain M α ∧ restrict r β = q ∧
      ZFSet.pair r q ∈ lmaIterLe M book α ∧ ZFSet.pair r p ∈ lmaIterLe M book α := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hβSub : β ⊆ lmaLambda M := fun γ hγ => hαSub (hβSubα hγ)
  have hβOrd : ZFSet.IsOrdinal β := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_fsDomain hαM).mp hp
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_fsDomain hβM).mp hq
  let r := q ∪ (p \ restrict p β)
  have hrM : r ∈ M :=
    TransitiveModel.union_mem hqM (TransitiveModel.sdiff_mem hpM (restrict_mem hpM hβM))
  have hrSub : r ⊆ ZFSet.prod α (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_union.mp hz with hzq | hzs
    · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
    · exact hpSub (ZFSet.mem_sdiff.mp hzs).1
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1q | h1s <;> rcases ZFSet.mem_union.mp h2 with h2q | h2s
    · exact hqFn.2 γ ξ₁ ξ₂ h1q h2q
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h1q)).1
      exact ((ZFSet.mem_sdiff.mp h2s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h2s).1, γ, hγβ, ξ₂, rfl⟩)).elim
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h2q)).1
      exact ((ZFSet.mem_sdiff.mp h1s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h1s).1, γ, hγβ, ξ₁, rfl⟩)).elim
    · exact hpFn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1s).1 (ZFSet.mem_sdiff.mp h2s).1
  have hrDomSub : dom r ⊆ dom q ∪ dom p := fun γ hγ => by
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hγξ with h | h
    · exact ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, h⟩))
    · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp h).1⟩))
  have hrDom : r ∈ fsDomain M α :=
    (mem_fsDomain hαM).mpr ⟨hrM, hrSub, hrFn,
      isFiniteIn_of_subset (dom_mem hrM) (TransitiveModel.union_mem (dom_mem hqM) (dom_mem hpM))
        hrDomSub (isFiniteIn_union (dom_mem hqM) (dom_mem hpM) hqFin hpFin)⟩
  have hRestrR : restrict r β = q := by
    ext z; constructor
    · intro hz
      obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_union.mp hzr with hzq | hzs
      · exact hzq
      · exact ((ZFSet.mem_sdiff.mp hzs).2
          (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp hzs).1, γ, hγβ, ξ, rfl⟩)).elim
    · intro hzq
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (Or.inl hzq), γ, hγβ, ξ, rfl⟩
  have hrq : ZFSet.pair r q ∈ lmaIterLe M book α := by
    rw [mem_lmaIterLe_iff hαSub hαM]
    refine ⟨hrDom, fsDomain_mono hβM hαM hβSubα hq, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
      exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
    · have hγβ : γ ∈ β := ((mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp hq).2 hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
      have hrEq : restrict r γ = restrict q γ := by
        rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
      have hAppEq : apply r γ = apply q γ := by
        rw [← apply_restrict hrFn (by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
          exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
      rw [hrEq, hAppEq]
      have hqq := (lmaIterLe_preorder_and_restrict (M := M) (book := book) β hβ).1 q hq
      exact ((mem_lmaIterLe_iff hβSub hβM).mp hqq).2.2.2 γ hγ hGood
  have hrp : ZFSet.pair r p ∈ lmaIterLe M book α := by
    rw [mem_lmaIterLe_iff hαSub hαM]
    have hdomq : dom (restrict p β) ⊆ dom q := ((mem_lmaIterLe_iff hβSub hβM).mp hqle).2.2.1
    refine ⟨hrDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγq : γ ∈ dom q := hdomq (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
      · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        refine mem_dom.mpr
          ⟨ξ, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => ?_⟩))⟩
        obtain ⟨_, γ', hγ'β, ξ', hEq⟩ := mem_restrict.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β
    · by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγq : γ ∈ dom q := hdomq hγrp
        have hrEq : restrict r γ = restrict q γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
        have hAppR : apply r γ = apply q γ := by
          rw [← apply_restrict hrFn (by
            obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
            exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
        have hAppP : apply p γ = apply (restrict p β) γ :=
          (apply_restrict hpFn hγ hγβ).symm
        rw [hrEq, hAppR, hAppP]
        exact ((mem_lmaIterLe_iff hβSub hβM).mp hqle).2.2.2 γ hγrp hGood
      · have hγα : γ ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hp).2 hγ
        have hγ2 : γ ∈ lmaLambda M := hαSub hγα
        have hγOrd : ZFSet.IsOrdinal γ := hω2Ord.mem hγ2
        have hβSubγ : β ⊆ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with hlt | rfl | hgt
          · exact fun δ hδ => hγOrd.isTransitive _ hlt hδ
          · exact fun _ h => h
          · exact (hγβ hgt).elim
        have hγM : γ ∈ M := TransitiveModel.trans hω2M hγ2
        have hγSub : γ ⊆ lmaLambda M := fun δ hδ => hω2Ord.isTransitive _ hγ2 hδ
        have hγSubα : γ ⊆ α := fun δ hδ =>
          (by
            rcases ZFSet.mem_insert_iff.mp hα with rfl | h
            · exact hω2Ord
            · exact hω2Ord.mem h : ZFSet.IsOrdinal α).isTransitive _ hγα hδ
        have hAppEq : apply r γ = apply p γ := by
          have hγξ := pair_apply_mem hpFn hγ
          have hMemR : ZFSet.pair γ (apply p γ) ∈ r :=
            ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
              obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
              obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β⟩))
          exact apply_eq_of_mem hrFn hMemR
        rw [hAppEq]
        have hξ1 := (ZFSet.pair_mem_prod.mp (hpSub (pair_apply_mem hpFn hγ))).2
        have hrγ : restrict r γ ∈ fsDomain M γ := restrict_mem_fsDomain hαM hγM hγSubα hrDom
        have h0le : ZFSet.pair (restrict r γ) ∅ ∈ lmaIterLe M book γ := by
          rw [mem_lmaIterLe_iff hγSub hγM]
          refine ⟨hrγ, empty_mem_fsDomain hγM, fun _ h => ?_, fun _ h => ?_⟩
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
        exact fsNameMem_of_le
          (lmaIterLe_preorder_and_restrict (M := M) (book := book) γ
            (ZFSet.mem_insert_of_mem _ hγ2)).2.1 h0le (hGood.1.1 (apply p γ) hξ1)
  exact ⟨hrDom, hRestrR, hrq, hrp⟩

/-- Restricting an `M`-generic filter `G` on `P_α` to `P_β` (`β ⊆ α`) yields an `M`-generic filter
`G ∩ P_β` on `P_β`. -/
private theorem lmaIter_generic_restrict {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M book hBookM hBookFunc α hα) G) :
    IsGeneric (lmaIterPoset M book hBookM hBookFunc β hβ)
      { p | p ∈ G ∧ p ∈ fsDomain M β } := by
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  let Pα := lmaIterPoset M book hBookM hBookFunc α hα
  let Pβ := lmaIterPoset M book hBookM hBookFunc β hβ
  refine ⟨⟨fun p hp => hp.2, ⟨hG.toIsFilter.one_mem, Pβ.one_mem_P⟩, ?_, ?_⟩, ?_⟩
  · intro p q hp hqP hle
    refine ⟨hG.toIsFilter.upward hp.1 (fsDomain_mono hβM hαM hβSubα hqP)
      ((lmaIter_le_iff_of_mem hα hβ hβSubα hp.2 hqP).mpr hle), hqP⟩
  · intro p q hp hq
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.toIsFilter.directed hp.1 hq.1
    have hrα : r ∈ fsDomain M α := hG.toIsFilter.subset hrG
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
    have hrβ : restrict r β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hrα
    have hrrβ : Pα.Le r (restrict r β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair r (restrict r β) ∈ lmaIterLe M book α
      rw [mem_lmaIterLe_iff hαSub hαM]
      refine ⟨hrα, fsDomain_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγr, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hαM).mp hrα).2.2.1 hγr hγβ]
      exact ((mem_lmaIterLe_iff hαSub hαM).mp (Pα.le_refl r hrα)).2.2.2 γ hγr hGood
    refine ⟨restrict r β,
      ⟨hG.toIsFilter.upward hrG (fsDomain_mono hβM hαM hβSubα hrβ) hrrβ, hrβ⟩, ?_, ?_⟩
    · have h1 := lmaIter_le_restrict hα hβ hβSubα hrp
      rwa [restrict_eq_self_of_mem_fsDomain hβM hp.2] at h1
    · have h2 := lmaIter_le_restrict hα hβ hβSubα hrq
      rwa [restrict_eq_self_of_mem_fsDomain hβM hq.2] at h2
  · intro D hDM hDDense
    -- Lift `D ⊆ P_β` to `D' := { p ∈ P_α | restrict p β ∈ D } ∈ M`, dense in `P_α`.
    let D' := ZFSet.sep (fun p => restrict p β ∈ D) (fsDomain M α)
    have hD'M : D' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=p, 1=D, 2=β, 3=ω₁`
          ∃ q ∈ ρ 1,
            (∀ z ∈ q, z ∈ ρ 0 ∧ ∃ γ ∈ ρ 2, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
            (∀ z ∈ ρ 0, (∃ γ ∈ ρ 2, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ q)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 1 ((PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, β, aleph1In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hDM
        · exact hβM
        · exact aleph1In_mem)
      have hEq : D' = ZFSet.sep (fun p => ∃ q ∈ D,
          (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
          (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ q)) (fsDomain M α) := by
        ext p; simp only [D', ZFSet.mem_sep]
        refine and_congr_right fun hpα => ⟨fun h => ⟨restrict p β, h,
          fun z hz => by
            obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpα).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, hzeq⟩⟩,
          fun ⟨q, hqD, h1, h2⟩ => ?_⟩
        have hqEq : q = restrict p β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, ξ, _, rfl⟩ := h1 z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact h2 _ hzp ⟨γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpα).2.1 hzp)).2, rfl⟩
        exact hqEq ▸ hqD
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (fsDomain_mem hαM)
    have hD'Dense : Pα.IsDense D' := by
      intro p hp
      obtain ⟨q, hqD, hqle⟩ := hDDense (restrict p β) (restrict_mem_fsDomain hαM hβM hβSubα hp)
      have hqβ : q ∈ fsDomain M β := hqle.mem_left
      obtain ⟨hrα, hRestrR, _, hrp⟩ := lmaIter_compat_of_le_restrict hα hβ hβSubα hp hqβ hqle
      exact ⟨q ∪ (p \ restrict p β), ZFSet.mem_sep.mpr ⟨hrα, by rw [hRestrR]; exact hqD⟩, hrp⟩
    obtain ⟨p, hpG, hpD'⟩ := hG.meets_dense D' hD'M hD'Dense
    obtain ⟨hpα, hRestrD⟩ := ZFSet.mem_sep.mp hpD'
    have hrβ : restrict p β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hpα
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
    have hprβ : Pα.Le p (restrict p β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair p (restrict p β) ∈ lmaIterLe M book α
      rw [mem_lmaIterLe_iff hαSub hαM]
      refine ⟨hpα, fsDomain_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγp, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hαM).mp hpα).2.2.1 hγp hγβ]
      exact ((mem_lmaIterLe_iff hαSub hαM).mp (Pα.le_refl p hpα)).2.2.2 γ hγp hGood
    exact ⟨restrict p β,
      ⟨hG.toIsFilter.upward hpG (fsDomain_mono hβM hαM hβSubα hrβ) hprβ, hrβ⟩, hRestrD⟩

/-- Single density step for `lmaIter_generic_extend`: given `q ∈ P_α` with `restrict q β ∈ K`
and `D ∈ M` dense in `P_α`, find `r ∈ D` with `r ≤_α q` and `restrict r β ∈ K`. -/
private theorem lmaIter_extend_step_dense {book α β : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (lmaIterPoset M book hBookM hBookFunc β hβ) K)
    {q D : ZFSet.{u}} (hq : q ∈ fsDomain M α) (hqK : restrict q β ∈ K)
    (hDM : D ∈ M) (hDDense : (lmaIterPoset M book hBookM hBookFunc α hα).IsDense D) :
    ∃ r ∈ D, (lmaIterPoset M book hBookM hBookFunc α hα).Le r q ∧ restrict r β ∈ K := by
  let Pα := lmaIterPoset M book hBookM hBookFunc α hα
  let Pβ := lmaIterPoset M book hBookM hBookFunc β hβ
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  let E := ZFSet.sep (fun u =>
      (∃ r ∈ D, ZFSet.pair r q ∈ lmaIterLe M book α ∧
        ZFSet.pair u (restrict r β) ∈ lmaIterLe M book β) ∨
      (∀ v ∈ fsDomain M β,
        ¬ (ZFSet.pair v u ∈ lmaIterLe M book β ∧
           ZFSet.pair v (restrict q β) ∈ lmaIterLe M book β)))
    (fsDomain M β)
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ r ∈ ρ 1, ZFSet.pair r (ρ 2) ∈ ρ 3 ∧
          ∃ rb ∈ ρ 5,
            ((∀ z ∈ rb, z ∈ r ∧ ∃ γ ∈ ρ 7, ∃ ξ ∈ ρ 8, z = ZFSet.pair γ ξ) ∧
             (∀ z ∈ r, (∃ γ ∈ ρ 7, ∃ ξ ∈ ρ 8, z = ZFSet.pair γ ξ) → z ∈ rb)) ∧
            ZFSet.pair (ρ 0) rb ∈ ρ 4) ∨
        (∀ v ∈ ρ 5, ¬ (ZFSet.pair v (ρ 0) ∈ ρ 4 ∧ ZFSet.pair v (ρ 6) ∈ ρ 4))) :=
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and
        (PureDelta0.bex 6 (((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 10 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 1 ((PureDelta0.bex 10 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1)))).and (PureDelta0.pair_mem 2 0 6))))).or
      (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 7 5)).not))
    have hD1 := hRaw.toDefinable1 (M := M)
      [D, q, lmaIterLe M book α, lmaIterLe M book β,
       fsDomain M β, restrict q β, β, aleph1In M]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hDM
        · exact TransitiveModel.trans (fsDomain_mem hαM) hq
        · exact Pα.le_mem
        · exact Pβ.le_mem
        · exact Pβ.P_mem
        · exact restrict_mem (TransitiveModel.trans (fsDomain_mem hαM) hq) hβM
        · exact hβM
        · exact aleph1In_mem)
    have hEq : E = ZFSet.sep (fun u =>
        (∃ r ∈ D, ZFSet.pair r q ∈ lmaIterLe M book α ∧
          ∃ rb ∈ fsDomain M β,
            ((∀ z ∈ rb, z ∈ r ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
             (∀ z ∈ r, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ rb)) ∧
            ZFSet.pair u rb ∈ lmaIterLe M book β) ∨
        (∀ v ∈ fsDomain M β,
          ¬ (ZFSet.pair v u ∈ lmaIterLe M book β ∧
             ZFSet.pair v (restrict q β) ∈ lmaIterLe M book β)))
        (fsDomain M β) := by
      ext u; simp only [E, ZFSet.mem_sep]
      refine and_congr_right fun _ => or_congr_left (exists_congr fun r =>
        and_congr_right fun _ => and_congr_right fun hrq => ?_)
      have hrα : r ∈ fsDomain M α := (ZFSet.pair_mem_prod.mp (Pα.le_subset hrq)).1
      constructor
      · intro hule
        refine ⟨restrict r β, restrict_mem_fsDomain hαM hβM hβSubα hrα,
          ⟨fun z hz => by
            obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzr, γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hrα).2.1 hzr)).2, rfl⟩,
           fun z hzr ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzr, γ, hγβ, ξ, hzeq⟩⟩, hule⟩
      · rintro ⟨rb, _, ⟨h1, h2⟩, hule⟩
        have hrbEq : rb = restrict r β := by
          ext z; constructor
          · intro hz; obtain ⟨hzr, γ, hγβ, ξ, _, rfl⟩ := h1 z hz
            exact mem_restrict.mpr ⟨hzr, γ, hγβ, ξ, rfl⟩
          · intro hz; obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact h2 _ hzr ⟨γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hrα).2.1 hzr)).2, rfl⟩
        exact hrbEq ▸ hule
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
  have hEDense : Pβ.IsDense E := by
    intro w hw
    by_cases hComp : ∃ v ∈ fsDomain M β,
        ZFSet.pair v w ∈ lmaIterLe M book β ∧
        ZFSet.pair v (restrict q β) ∈ lmaIterLe M book β
    · obtain ⟨v, hvβ, hvw, hvq⟩ := hComp
      obtain ⟨hq'α, hRestrQ', _, hq'q⟩ := lmaIter_compat_of_le_restrict hα hβ hβSubα hq hvβ hvq
      obtain ⟨r, hrD, hrq'⟩ := hDDense (v ∪ (q \ restrict q β)) hq'α
      have hrq : Pα.Le r q := Pα.le_trans hrq' hq'q
      have hrβ : restrict r β ∈ fsDomain M β :=
        restrict_mem_fsDomain hαM hβM hβSubα hrq.mem_left
      have hrrβ : ZFSet.pair (restrict r β) v ∈ lmaIterLe M book β := by
        have h1 := lmaIter_le_restrict hα hβ hβSubα hrq'
        rwa [hRestrQ'] at h1
      exact ⟨restrict r β, ZFSet.mem_sep.mpr ⟨hrβ, Or.inl ⟨r, hrD, hrq, Pβ.le_refl _ hrβ⟩⟩,
        Pβ.le_trans hrrβ hvw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun v hv ⟨h1, h2⟩ => hComp ⟨v, hv, h1, h2⟩⟩,
        Pβ.le_refl w hw⟩
  obtain ⟨u, huK, huE⟩ := hK.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp huE).2 with ⟨r, hrD, hrq, hule⟩ | hIncomp
  · have hrβ : restrict r β ∈ fsDomain M β :=
      restrict_mem_fsDomain hαM hβM hβSubα (ZFSet.pair_mem_prod.mp (Pα.le_subset hrq)).1
    exact ⟨r, hrD, hrq, hK.toIsFilter.upward huK hrβ hule⟩
  · obtain ⟨v, hvK, hvu, hvq⟩ := hK.toIsFilter.directed huK hqK
    exact (hIncomp v (hK.toIsFilter.subset hvK) ⟨hvu, hvq⟩).elim

/-- Every `M`-generic filter `K` on `P_β` (`β ⊆ α`) extends to an `M`-generic filter `K'` on `P_α`
containing any given `p₀ ∈ P_α` with `restrict p₀ β ∈ K`, such that `K' ∩ P_β = K`. -/
private theorem lmaIter_generic_extend (M : CTM.{u}) {book α β p₀ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hβ : β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hβSubα : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc β hβ) K)
    (hp₀ : p₀ ∈ fsDomain M.carrier α) (hp₀K : restrict p₀ β ∈ K) :
    ∃ K' : Set ZFSet.{u},
      IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K' ∧
      p₀ ∈ K' ∧ { p | p ∈ K' ∧ p ∈ fsDomain M.carrier β } = K := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β hβ
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hβM : β ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  classical
  have : Nonempty M.carrier := ⟨⟨∅, TransitiveModel.empty_mem M.carrier⟩⟩
  have : Countable M.carrier := M.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat M.carrier
  let step1 : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    if h : (enum n).val ∈ K ∧ q ∈ fsDomain M.carrier α ∧ restrict q β ∈ K then
      Classical.choose (hK.toIsFilter.directed h.1 h.2.2) ∪ (q \ restrict q β)
    else q
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    let q₁ := step1 n q
    if h : Pα.IsDense (enum n).val ∧ q₁ ∈ fsDomain M.carrier α ∧ restrict q₁ β ∈ K then
      Classical.choose (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
        h.2.1 h.2.2 (enum n).prop h.1)
    else q₁
  let seq : ℕ → ZFSet.{u} := Nat.rec p₀ step
  have hStep1Inv : ∀ n q, q ∈ fsDomain M.carrier α → restrict q β ∈ K →
      step1 n q ∈ fsDomain M.carrier α ∧ restrict (step1 n q) β ∈ K ∧ Pα.Le (step1 n q) q := by
    intro n q hq hqK; dsimp only [step1]
    split_ifs with h
    · have hu := Classical.choose_spec (hK.toIsFilter.directed h.1 h.2.2)
      obtain ⟨hrα, hRestrR, _, hrq⟩ := lmaIter_compat_of_le_restrict hα hβ hβSubα
        h.2.1 (hK.toIsFilter.subset hu.1) hu.2.2
      exact ⟨hrα, by rw [hRestrR]; exact hu.1, hrq⟩
    · exact ⟨hq, hqK, Pα.le_refl q hq⟩
  have hInv : ∀ n, seq n ∈ fsDomain M.carrier α ∧ restrict (seq n) β ∈ K := by
    intro n; induction n with
    | zero => exact ⟨hp₀, hp₀K⟩
    | succ n ih =>
      change step n (seq n) ∈ fsDomain M.carrier α ∧ restrict (step n (seq n)) β ∈ K
      dsimp only [step]
      have h1 := hStep1Inv n (seq n) ih.1 ih.2
      split_ifs with hd
      · have hr := Classical.choose_spec
          (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
            hd.2.1 hd.2.2 (enum n).prop hd.1)
        exact ⟨hr.2.1.mem_left, hr.2.2⟩
      · exact ⟨h1.1, h1.2.1⟩
  have hStepLe : ∀ n, Pα.Le (seq (n + 1)) (seq n) := by
    intro n; change Pα.Le (step n (seq n)) (seq n); dsimp only [step]
    have h1 := hStep1Inv n (seq n) (hInv n).1 (hInv n).2
    split_ifs with hd
    · exact Pα.le_trans
        (Classical.choose_spec (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
          hd.2.1 hd.2.2 (enum n).prop hd.1)).2.1 h1.2.2
    · exact h1.2.2
  have hMono : ∀ {m n}, m ≤ n → Pα.Le (seq n) (seq m) := by
    intro m n hmn; induction hmn with
    | refl => exact Pα.le_refl (seq m) (hInv m).1
    | @step k _ ih => exact Pα.le_trans (hStepLe k) ih
  let K' : Set ZFSet.{u} := { t | t ∈ fsDomain M.carrier α ∧ ∃ n, Pα.Le (seq n) t }
  refine ⟨K', ⟨⟨fun t ht => ht.1, ⟨Pα.one_mem_P, 0, Pα.le_one p₀ hp₀⟩,
    fun p q hp hqP hpq => ⟨hqP, let ⟨n, hn⟩ := hp.2; ⟨n, Pα.le_trans hn hpq⟩⟩,
    fun p q hp hq => by
      obtain ⟨m, hm⟩ := hp.2; obtain ⟨n, hn⟩ := hq.2
      exact ⟨seq (max m n), ⟨(hInv (max m n)).1, max m n, Pα.le_refl _ (hInv _).1⟩,
        Pα.le_trans (hMono (le_max_left m n)) hm,
        Pα.le_trans (hMono (le_max_right m n)) hn⟩⟩,
    fun D hDM hDDense => by
      obtain ⟨n, hn⟩ := henum ⟨D, hDM⟩
      have hVal : (enum n).val = D := congrArg Subtype.val hn
      have h1 := hStep1Inv n (seq n) (hInv n).1 (hInv n).2
      refine ⟨seq (n + 1), ⟨(hInv (n + 1)).1, n + 1, Pα.le_refl _ (hInv (n + 1)).1⟩, ?_⟩
      change step n (seq n) ∈ D; dsimp only [step]
      split_ifs with hd
      · exact hVal ▸ (Classical.choose_spec
          (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
            hd.2.1 hd.2.2 (enum n).prop hd.1)).1
      · exact (hd ⟨hVal.symm ▸ hDDense, h1.1, h1.2.1⟩).elim⟩,
    ⟨hp₀, 0, Pα.le_refl p₀ hp₀⟩, ?_⟩
  ext k; simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨⟨_, n, hn⟩, hkβ⟩
    have h1 := lmaIter_le_restrict hα hβ hβSubα hn
    rw [restrict_eq_self_of_mem_fsDomain hβM hkβ] at h1
    exact hK.toIsFilter.upward (hInv n).2 hkβ h1
  · intro hkK
    have hkβ : k ∈ fsDomain M.carrier β := hK.toIsFilter.subset hkK
    have hkM : k ∈ M.carrier := TransitiveModel.trans Pβ.P_mem hkβ
    obtain ⟨n, hn⟩ := henum ⟨k, hkM⟩
    have hVal : (enum n).val = k := congrArg Subtype.val hn
    refine ⟨⟨fsDomain_mono hβM hαM hβSubα hkβ, n + 1, ?_⟩, hkβ⟩
    change Pα.Le (step n (seq n)) k; dsimp only [step]
    have hq1k : Pα.Le (step1 n (seq n)) k := by
      dsimp only [step1]
      split_ifs with h
      · have hu := Classical.choose_spec (hK.toIsFilter.directed h.1 h.2.2)
        obtain ⟨_, _, hru, _⟩ := lmaIter_compat_of_le_restrict hα hβ hβSubα
          h.2.1 (hK.toIsFilter.subset hu.1) hu.2.2
        exact Pα.le_trans hru
          ((lmaIter_le_iff_of_mem hα hβ hβSubα (hK.toIsFilter.subset hu.1) hkβ).mpr (hVal ▸ hu.2.1))
      · exact (h ⟨hVal.symm ▸ hkK, (hInv n).1, (hInv n).2⟩).elim
    split_ifs with hd
    · exact Pα.le_trans
        (Classical.choose_spec (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
          hd.2.1 hd.2.2 (enum n).prop hd.1)).2.1 hq1k
    · exact hq1k


private theorem lmaNameMem_iff_forall_generic (M : CTM.{u}) {book α F p ξ η : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier) (hp : p ∈ fsDomain M.carrier α)
    (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
    FSNameMem (fsDomain M.carrier α) (lmaIterLe M.carrier book α) F p ξ η ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K →
        p ∈ K →
        ZFSet.pair ξ η ∈ fsEvalRel M.carrier F
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have hFM : F ∈ M.carrier := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn
    (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))).mp hFN).2
  have hSM : apply F (ZFSet.pair ξ η) ∈ M.carrier :=
    TransitiveModel.trans (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))
      (ZFSet.pair_mem_prod.mp (hFFunc.1 (pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)))).2
  constructor
  · intro hMem K hK hpK
    let S := apply F (ZFSet.pair ξ η)
    let D := ZFSet.sep (fun r =>
        (∃ t ∈ S, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ t ∈ ρ 1, t ∈ ρ 2 ∧ ZFSet.pair (ρ 0) t ∈ ρ 3) ∨
          (∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 3 ∧ ZFSet.pair u (ρ 4) ∈ ρ 3))) :=
        (PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))).or
        (PureDelta0.ball 2 (((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 5 4)).not))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [S, Pα.P, Pα.le, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSM
        · exact Pα.P_mem
        · exact Pα.le_mem
        · exact TransitiveModel.trans Pα.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le
      · obtain ⟨u, huP, huw, hup⟩ := hComp
        obtain ⟨r, hrP, hru, t, htS, htP, hrt⟩ := hMem u huP hup
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨t, htS, htP, hrt⟩⟩, Pα.le_trans hru huw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨t, htS, htP, hrt⟩ | hIncomp
    · exact mem_fsEvalRel.mpr ⟨hξ, hη, t, htS,
        (mem_genericSet hK.toIsFilter.subset).mpr (hK.toIsFilter.upward hrK htP hrt)⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK : p ∈ K := hK.toIsFilter.upward hqK hp hqp
    obtain ⟨_, _, t, htS, htG⟩ := mem_fsEvalRel.mp (hAll K hK hpK)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrq, hrt⟩ := hK.toIsFilter.directed hqK htK
    exact ⟨r, hK.toIsFilter.subset hrK, hrq, t, htS, hK.toIsFilter.subset htK, hrt⟩

/-- Semantic characterization of `FSInA` over a CTM `M` at stage `α ≤ ω₂^M`. -/
private theorem lmaInA_iff_forall_generic (M : CTM.{u}) {book α g p ξ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hg : g ∈ lmaCntFuns M.carrier) (hp : p ∈ fsDomain M.carrier α)
    (hξ : ξ ∈ aleph1In M.carrier) :
    FSInA (fsDomain M.carrier α) (lmaIterLe M.carrier book α) g p ξ ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K →
        p ∈ K →
        ξ ∈ fsEvalSet M.carrier g
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have hgFunc := ((TransitiveModel.mem_funsIn aleph1In_mem
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))).mp hg).2
  have hSM : apply g ξ ∈ M.carrier :=
    TransitiveModel.trans (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))
      (ZFSet.pair_mem_prod.mp (hgFunc.1 (pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)))).2
  constructor
  · intro hMem K hK hpK
    let S := apply g ξ
    let D := ZFSet.sep (fun r =>
        (∃ t ∈ S, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ t ∈ ρ 1, t ∈ ρ 2 ∧ ZFSet.pair (ρ 0) t ∈ ρ 3) ∨
          (∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 3 ∧ ZFSet.pair u (ρ 4) ∈ ρ 3))) :=
        (PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))).or
        (PureDelta0.ball 2 (((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 5 4)).not))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [S, Pα.P, Pα.le, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSM
        · exact Pα.P_mem
        · exact Pα.le_mem
        · exact TransitiveModel.trans Pα.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le
      · obtain ⟨u, huP, huw, hup⟩ := hComp
        obtain ⟨r, hrP, hru, t, htS, htP, hrt⟩ := hMem u huP hup
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨t, htS, htP, hrt⟩⟩, Pα.le_trans hru huw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨t, htS, htP, hrt⟩ | hIncomp
    · exact mem_fsEvalSet.mpr ⟨hξ, t, htS,
        (mem_genericSet hK.toIsFilter.subset).mpr (hK.toIsFilter.upward hrK htP hrt)⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK : p ∈ K := hK.toIsFilter.upward hqK hp hqp
    obtain ⟨_, t, htS, htG⟩ := mem_fsEvalSet.mp (hAll K hK hpK)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrq, hrt⟩ := hK.toIsFilter.directed hqK htK
    exact ⟨r, hK.toIsFilter.subset hrK, hrq, t, htS, hK.toIsFilter.subset htK, hrt⟩

/-- When `FSIsPreorder` holds for `F` at stage `α`, evaluating `F` by any `M`-generic filter `K`
on `P_α` produces a `ForcingPoset (M.extend P_α hK).carrier` on `(ω₁^M, fsEvalRel, ∅)`. -/
private def lmaStagePoset (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F)
    {K : Set ZFSet.{u}} (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) :
    ForcingPoset (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier where
  P := aleph1In M.carrier
  le := fsEvalRel M.carrier F
    (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K)
  one := ∅
  P_mem := subset_genericExtension _ hK.toIsFilter.one_mem aleph1In_mem
  le_mem := lmaEvalRel_mem_ext
    (N := (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier)
    (fun _ hx => subset_genericExtension _ hK.toIsFilter.one_mem hx) hFN
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  one_mem := TransitiveModel.empty_mem _
  one_mem_P := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  le_subset := ZFSet.sep_subset
  le_refl := fun ξ hξ =>
    (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN
      (lmaIterPoset M.carrier book hBookM hBookFunc α hα).one_mem_P hξ hξ).mp
      (hPre.1 ξ hξ) K hK hK.toIsFilter.one_mem
  le_trans := fun ξ η ζ h1 h2 => by
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
    obtain ⟨hξ, hη, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp h1
    obtain ⟨_, hζ, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp h2
    have ht₁K : t₁ ∈ K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K : t₂ ∈ K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    obtain ⟨p, hpK, hpt₁, hpt₂⟩ := hK.toIsFilter.directed ht₁K ht₂K
    have hpP : p ∈ fsDomain M.carrier α := hK.toIsFilter.subset hpK
    have hMem1 : FSNameMem (fsDomain M.carrier α) (lmaIterLe M.carrier book α) F p ξ η :=
      fun q hqP hqp => ⟨q, hqP, Pα.le_refl q hqP, t₁, ht₁F, hK.toIsFilter.subset ht₁K,
        Pα.le_trans hqp hpt₁⟩
    have hMem2 : FSNameMem (fsDomain M.carrier α) (lmaIterLe M.carrier book α) F p η ζ :=
      fun q hqP hqp => ⟨q, hqP, Pα.le_refl q hqP, t₂, ht₂F, hK.toIsFilter.subset ht₂K,
        Pα.le_trans hqp hpt₂⟩
    exact (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hξ hζ).mp
      (hPre.2.2 p hpP ξ hξ η hη ζ hζ hMem1 hMem2) K hK hpK
  le_one := fun ξ hξ =>
    (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN
      (lmaIterPoset M.carrier book hBookM hBookFunc α hα).one_mem_P hξ
      (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))).mp
      (hPre.2.1 ξ hξ) K hK hK.toIsFilter.one_mem

/-- Characterization of `FSIsPreorder`: holds iff every generic evaluation `fsEvalRel F K` is a
preorder on `ω₁^M` with top element `∅`. -/
private theorem lmaIter_isPreorder_iff (M : CTM.{u}) {book α F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier) :
    FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K →
        let R := fsEvalRel M.carrier F
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  constructor
  · intro hPre K hK
    let Q := lmaStagePoset M hBookM hBookFunc hα hFN hPre hK
    exact ⟨Q.le_refl, Q.le_one, fun _ _ _ h1 h2 => Q.le_trans h1 h2⟩
  · intro hAll
    refine ⟨fun ξ hξ => (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN Pα.one_mem_P
        hξ hξ).mpr fun K hK _ => (hAll K hK).1 ξ hξ,
      fun ξ hξ => (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN Pα.one_mem_P
        hξ h01).mpr fun K hK _ => (hAll K hK).2.1 ξ hξ,
      fun p hpP ξ hξ η hη ζ hζ h1 h2 =>
        (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hξ hζ).mpr fun K hK hpK =>
          (hAll K hK).2.2 ξ η ζ
            ((lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hξ hη).mp h1 K hK hpK)
            ((lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hη hζ).mp h2 K hK hpK)⟩

private theorem lmaIter_isCCC_decide_mem {book α F g : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M))
    (hFN : F ∈ lmaNicePreorders M) (hg : g ∈ lmaCntFuns M) :
    let Pα := lmaIterPoset M book hBookM hBookFunc α hα
    ZFSet.sep (fun p =>
      ((∀ γ ∈ aleph1In M, ∀ q ∈ Pα.P, Pα.Le q p →
          ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ Pα.P, Pα.Le q p → FSInA Pα.P Pα.le g q ξ → FSInA Pα.P Pα.le g q η →
            ∀ r ∈ Pα.P, Pα.Le r q → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem Pα.P Pα.le F r ζ ξ ∧ FSNameMem Pα.P Pα.le F r ζ η))) ∨
      (∃ γ ∈ aleph1In M, ∀ r ∈ Pα.P, Pα.Le r p →
        ∀ ξ ∈ aleph1In M, γ ∈ ξ → ¬ FSInA Pα.P Pα.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ≠ η ∧
        FSInA Pα.P Pα.le g p ξ ∧ FSInA Pα.P Pα.le g p η ∧
        ∃ ζ ∈ aleph1In M, FSNameMem Pα.P Pα.le F p ζ ξ ∧ FSNameMem Pα.P Pα.le F p ζ η))
      Pα.P ∈ M := by
  let Pα := lmaIterPoset M book hBookM hBookFunc α hα
  change ZFSet.sep (fun p =>
      ((∀ γ ∈ aleph1In M, ∀ q ∈ Pα.P, Pα.Le q p →
          ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ Pα.P, Pα.Le q p → FSInA Pα.P Pα.le g q ξ → FSInA Pα.P Pα.le g q η →
            ∀ r ∈ Pα.P, Pα.Le r q → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem Pα.P Pα.le F r ζ ξ ∧ FSNameMem Pα.P Pα.le F r ζ η))) ∨
      (∃ γ ∈ aleph1In M, ∀ r ∈ Pα.P, Pα.Le r p →
        ∀ ξ ∈ aleph1In M, γ ∈ ξ → ¬ FSInA Pα.P Pα.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ≠ η ∧
        FSInA Pα.P Pα.le g p ξ ∧ FSInA Pα.P Pα.le g p η ∧
        ∃ ζ ∈ aleph1In M, FSNameMem Pα.P Pα.le F p ζ ξ ∧ FSNameMem Pα.P Pα.le F p ζ η))
      Pα.P ∈ M
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (lmaLambda M) ∈ M := fsDomain_mem lmaLambda_mem
  have hgM : g ∈ M := TransitiveModel.trans lmaCntFuns_mem hg
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let inA (pIdx ξIdx : ℕ) (d : ℕ) : ℕ → ℕ
    | 0 => 1 + d | 1 => 2 + d | 2 => 4 + d | 3 => pIdx | 4 => ξIdx | _ => 6 + d
  let memF (pIdx ξIdx ηIdx : ℕ) (d : ℕ) : ℕ → ℕ
    | 0 => 1 + d | 1 => 2 + d | 2 => 3 + d | 3 => pIdx | 4 => ξIdx | 5 => ηIdx | _ => 6 + d
  have hC1 : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 7 ((hDomSub 0 3).imp ((PureDelta0.pair_mem 0 2 4).imp
      (PureDelta0.bex 8 ((hDomSub 0 4).and ((PureDelta0.pair_mem 0 1 5).and
        (PureDelta0.bex 8 ((PureDelta0.mem 3 0).and
          (pureDelta0_fsInA.reindex (inA 1 0 4))))))))))
  have hC2 : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 6 ((PureDelta0.eq 1 0).not.imp
      (PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 3 5).imp
        ((pureDelta0_fsInA.reindex (inA 0 2 3)).imp
         ((pureDelta0_fsInA.reindex (inA 0 1 3)).imp
          (PureDelta0.ball 9 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 1 6).imp
            (PureDelta0.ball 9 (((pureDelta0_fsNameMem.reindex (memF 1 0 4 5)).and
              (pureDelta0_fsNameMem.reindex (memF 1 0 3 5))).not))))))))))))
  have hF1 : PureDelta0 _ :=
    PureDelta0.bex 5 (PureDelta0.ball 7 ((hDomSub 0 3).imp ((PureDelta0.pair_mem 0 2 4).imp
      (PureDelta0.ball 7 ((PureDelta0.mem 2 0).imp
        (pureDelta0_fsInA.reindex (inA 1 0 3)).not)))))
  have hF2 : PureDelta0 _ :=
    PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.eq 1 0).not.and
      ((pureDelta0_fsInA.reindex (inA 2 1 2)).and ((pureDelta0_fsInA.reindex (inA 2 0 2)).and
        (PureDelta0.bex 7 ((pureDelta0_fsNameMem.reindex (memF 3 0 2 3)).and
          (pureDelta0_fsNameMem.reindex (memF 3 0 1 3))))))))
  have hRaw := (hC1.and hC2).or (hF1.or hF2)
  have hD1 := hRaw.toDefinable1 (M := M)
    [α, Pα.le, F, g, aleph1In M, fsDomain M (lmaLambda M)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact TransitiveModel.trans lmaNicePreorders_mem hFN
      · exact hgM
      · exact hω1M
      · exact hP2M)
  have hFFunc := ((TransitiveModel.mem_funsIn
    (TransitiveModel.prod_mem hω1M hω1M) (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
  have hDomIff : ∀ p, p ∈ Pα.P ↔ p ∈ fsDomain M (lmaLambda M) ∧ dom p ⊆ α :=
    fun p => mem_fsDomain_iff_dom_subset hαM lmaLambda_mem hαSub
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem Pα.P Pα.le F p ξ η ↔
        ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧
                ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M →
      (FSInA Pα.P Pα.le g p ξ ↔
        ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧
                ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
      ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    refine or_congr (and_congr ?_ ?_) (or_congr ?_ ?_)
    · refine forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          exists_congr fun r => by
          simp only [hDomIff, and_assoc]
          exact and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun ξ => and_congr_right fun hξ => and_congr_right fun _ =>
            (hInAIff r ξ hξ).symm
    · refine forall_congr' fun ξ => imp_congr_right fun hξ =>
        forall_congr' fun η => imp_congr_right fun hη => imp_congr_right fun _ =>
        forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr (hInAIff q ξ hξ).symm (imp_congr (hInAIff q η hη).symm
            (forall_congr' fun r => by
              rw [hDomIff, and_imp]
              exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun ζ => imp_congr_right fun hζ =>
                not_congr (and_congr (hMemIff r ζ ξ hζ hξ).symm (hMemIff r ζ η hζ hη).symm)))
    · refine exists_congr fun γ => and_congr_right fun _ => forall_congr' fun r => by
        rw [hDomIff, and_imp]
        exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ξ => imp_congr_right fun hξ => imp_congr_right fun _ =>
          not_congr (hInAIff r ξ hξ).symm
    · refine exists_congr fun ξ => and_congr_right fun hξ =>
        exists_congr fun η => and_congr_right fun hη => and_congr_right fun _ =>
        and_congr (hInAIff (ρ 0) ξ hξ).symm (and_congr (hInAIff (ρ 0) η hη).symm
          (exists_congr fun ζ => and_congr_right fun hζ =>
            and_congr (hMemIff (ρ 0) ζ ξ hζ hξ).symm (hMemIff (ρ 0) ζ η hζ hη).symm))) Pα.P_mem

/-- Forward direction of `lmaIter_isCCC_iff`. -/
private theorem lmaIter_isCCC_mp (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F)
    (hCCC : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc α hα))
    (hFSCCC : LMAIsCCC M.carrier α (lmaIterLe M.carrier book α) F) :
    ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K),
      HasCCC (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier
        (lmaStagePoset M hBookM hBookFunc hα hFN hPre hK) := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : fsDomain M.carrier (lmaLambda M.carrier) ∈ M.carrier := fsDomain_mem lmaLambda_mem
  intro K hK A hAM hAnti
  let Q := lmaStagePoset M hBookM hBookFunc hα hFN hPre hK
  by_contra hUnc
  have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ :=
    (unbounded_aleph1_iff_not_isCountableIn_ext M Pα hCCC hK hAM hAnti.1).mpr hUnc
  obtain ⟨τ, hτM, hτName, hAeq⟩ := hAM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := Pα))).mp hgFuns
  have hgCnt : g ∈ lmaCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn hP2M).mpr
      ⟨hSM, fun t ht => fsDomain_mono hαM lmaLambda_mem hαSub (hSA.1 ht), hCCC S hSM hSA⟩⟩
  have hAeval : A = fsEvalSet M.carrier g (genericSet Pα K) := by
    ext ξ; rw [mem_fsEvalSet]
    constructor
    · intro hξA
      have hξ1 : ξ ∈ aleph1In M.carrier := hAnti.1 hξA
      obtain ⟨t, htg, htK⟩ := (hgIff ξ hξ1 K hK).mp (hAeq ▸ hξA)
      exact ⟨hξ1, t, htg, (mem_genericSet hK.toIsFilter.subset).mpr htK⟩
    · rintro ⟨hξ1, t, htg, htG⟩
      rw [← hAeq]
      exact (hgIff ξ hξ1 K hK).mpr ⟨t, htg, (mem_genericSet hK.toIsFilter.subset).mp htG⟩
  let C1 (p : ZFSet.{u}) : Prop :=
    ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ Pα.P, Pα.Le q p →
      ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ
  let C2 (p : ZFSet.{u}) : Prop :=
    ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
      ∀ q ∈ Pα.P, Pα.Le q p → FSInA Pα.P Pα.le g q ξ → FSInA Pα.P Pα.le g q η →
        ∀ r ∈ Pα.P, Pα.Le r q → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le F r ζ ξ ∧ FSNameMem Pα.P Pα.le F r ζ η)
  let D := ZFSet.sep (fun p =>
      (C1 p ∧ C2 p) ∨
      (∃ γ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r p →
        ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ¬ FSInA Pα.P Pα.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ξ ≠ η ∧
        FSInA Pα.P Pα.le g p ξ ∧ FSInA Pα.P Pα.le g p η ∧
        ∃ ζ ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F p ζ ξ ∧ FSNameMem Pα.P Pα.le F p ζ η))
    Pα.P
  have hDM : D ∈ M.carrier := lmaIter_isCCC_decide_mem hBookM hBookFunc hα hFN hgCnt
  have hDDense : Pα.IsDense D := by
    intro w hw
    by_cases h1 : C1 w
    · by_cases h2 : C2 w
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl ⟨h1, h2⟩⟩, Pα.le_refl w hw⟩
      · simp only [C2, not_forall, not_not] at h2
        obtain ⟨ξ, hξ, η, hη, hne, q, hqP, hqw, hqξ, hqη, r, hrP, hrq, ζ, hζ, hr1, hr2⟩ := h2
        have hrξ : FSInA Pα.P Pα.le g r ξ := fun u hu hur => hqξ u hu (Pα.le_trans hur hrq)
        have hrη : FSInA Pα.P Pα.le g r η := fun u hu hur => hqη u hu (Pα.le_trans hur hrq)
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr (Or.inr ⟨ξ, hξ, η, hη, hne, hrξ, hrη,
          ζ, hζ, hr1, hr2⟩)⟩, Pα.le_trans hrq hqw⟩
    · simp only [C1, not_forall, not_exists, not_and] at h1
      obtain ⟨γ, hγ, q, hqP, hqw, hNo⟩ := h1
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr (Or.inl ⟨γ, hγ, fun r hrP hrq ξ hξ hγξ =>
        hNo r hrP hrq ξ hξ hγξ⟩)⟩, hqw⟩
  obtain ⟨p, hpK, hpD⟩ := hK.meets_dense D hDM hDDense
  have hpP : p ∈ Pα.P := hK.toIsFilter.subset hpK
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨h1, h2⟩ | ⟨γ, hγ, hFail1⟩ |
      ⟨ξ, hξ, η, hη, hne, hpξ, hpη, ζ, hζ, hp1, hp2⟩
  · exact hFSCCC g hgCnt p hpP ⟨h1, h2⟩
  · obtain ⟨ξ, hξA, hγξ⟩ := hUnb γ hγ
    obtain ⟨hξ1, t, htg, htG⟩ := mem_fsEvalSet.mp (hAeval ▸ hξA)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrp, hrt⟩ := hK.toIsFilter.directed hpK htK
    exact hFail1 r (hK.toIsFilter.subset hrK) hrp ξ hξ1 hγξ
      (fun u huP hur => ⟨u, huP, Pα.le_refl u huP, t, htg, hK.toIsFilter.subset htK,
        Pα.le_trans hur hrt⟩)
  · have hξA : ξ ∈ A := hAeval.symm ▸
      (lmaInA_iff_forall_generic M hBookM hBookFunc hα hgCnt hpP hξ).mp hpξ K hK hpK
    have hηA : η ∈ A := hAeval.symm ▸
      (lmaInA_iff_forall_generic M hBookM hBookFunc hα hgCnt hpP hη).mp hpη K hK hpK
    have hζξ : Q.Le ζ ξ :=
      (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hζ hξ).mp hp1 K hK hpK
    have hζη : Q.Le ζ η :=
      (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hζ hη).mp hp2 K hK hpK
    exact hAnti.2 ξ hξA η hηA hne ⟨ζ, hζ, hζξ, hζη⟩

/-- Backward direction of `lmaIter_isCCC_iff`. -/
private theorem lmaIter_isCCC_mpr (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F)
    (hCCC : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc α hα))
    (hAllCCC : ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K),
      HasCCC (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier
        (lmaStagePoset M hBookM hBookFunc hα hFN hPre hK)) :
    LMAIsCCC M.carrier α (lmaIterLe M.carrier book α) F := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : fsDomain M.carrier (lmaLambda M.carrier) ∈ M.carrier := fsDomain_mem lmaLambda_mem
  intro g hg p hpP ⟨hC1, hC2⟩
  obtain ⟨K, hK, hpK⟩ := exists_generic M Pα hpP
  let MK := (M.extend Pα hK).carrier
  let Q := lmaStagePoset M hBookM hBookFunc hα hFN hPre hK
  let A := fsEvalSet M.carrier g (genericSet Pα K)
  have hAM : A ∈ MK := lmaEvalSet_mem_ext (N := (M.extend Pα hK).carrier)
    (fun _ hx => subset_genericExtension Pα hK.toIsFilter.one_mem hx) hg
    (genericSet_mem_genericExtension Pα hK.toIsFilter)
  have hASub : A ⊆ Q.P := fun ξ hξ => (mem_fsEvalSet.mp hξ).1
  have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ := by
    intro γ hγ1
    let D := ZFSet.sep (fun r =>
        (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
        PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
      let inA : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | _ => 6
      have hRaw : PureDelta0 _ :=
        (PureDelta0.bex 4 ((PureDelta0.mem 7 0).and (pureDelta0_fsInA.reindex inA))).or
        (PureDelta0.ball 5 ((hDomSub 0 2).imp
          (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 8 3)).not)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [α, Pα.le, g, aleph1In M.carrier, fsDomain M.carrier (lmaLambda M.carrier), γ, p]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hαM
          · exact Pα.le_mem
          · exact TransitiveModel.trans lmaCntFuns_mem hg
          · exact hω1M
          · exact hP2M
          · exact TransitiveModel.trans hω1M hγ1
          · exact TransitiveModel.trans Pα.P_mem hpP)
      have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
      have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ fsDomain M.carrier (lmaLambda M.carrier) ∧ dom x ⊆ α :=
        fun x => mem_fsDomain_iff_dom_subset hαM lmaLambda_mem hαSub
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun r _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine or_congr (exists_congr fun ξ => and_congr_right fun hξ =>
          and_congr_right fun _ => ?_) (forall_congr' fun u => by rw [hDomIff, and_imp])
        have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
          ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
        simp only [FSInA, hDomIff, and_imp]
        exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r' =>
          ⟨fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
            ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
              ⟨htP, htD⟩, hrt⟩,
           fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
            ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩⟩)
        Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ q ∈ Pα.P, ZFSet.pair q w ∈ Pα.le ∧ ZFSet.pair q p ∈ Pα.le
      · obtain ⟨q, hqP, hqw, hqp⟩ := hComp
        obtain ⟨r, hrP, hrq, ξ, hξ1, hγξ, hInA⟩ := hC1 γ hγ1 q hqP hqp
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨ξ, hξ1, hγξ, hInA⟩⟩, Pα.le_trans hrq hqw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨ξ, hξ1, hγξ, hInA⟩ | hIncomp
    · exact ⟨ξ, (lmaInA_iff_forall_generic M hBookM hBookFunc hα hg
        (hK.toIsFilter.subset hrK) hξ1).mp hInA K hK hrK, hγξ⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  have hAnti : Q.IsAntichain A := by
    refine ⟨hASub, fun ξ hξA η hηA hne ⟨ζ, hζ1, hζξ, hζη⟩ => ?_⟩
    obtain ⟨hξ1, t₁, ht₁g, ht₁G⟩ := mem_fsEvalSet.mp hξA
    obtain ⟨hη1, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp hηA
    obtain ⟨_, _, t₃, ht₃F, ht₃G⟩ := mem_fsEvalRel.mp hζξ
    obtain ⟨_, _, t₄, ht₄F, ht₄G⟩ := mem_fsEvalRel.mp hζη
    have ht₁K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    have ht₃K := (mem_genericSet hK.toIsFilter.subset).mp ht₃G
    have ht₄K := (mem_genericSet hK.toIsFilter.subset).mp ht₄G
    obtain ⟨u₁, hu₁K, hu₁p, hu₁t₁⟩ := hK.toIsFilter.directed hpK ht₁K
    obtain ⟨u₂, hu₂K, hu₂u₁, hu₂t₂⟩ := hK.toIsFilter.directed hu₁K ht₂K
    obtain ⟨u₃, hu₃K, hu₃u₂, hu₃t₃⟩ := hK.toIsFilter.directed hu₂K ht₃K
    obtain ⟨r, hrK, hru₃, hrt₄⟩ := hK.toIsFilter.directed hu₃K ht₄K
    have hrP := hK.toIsFilter.subset hrK
    have hrp : Pα.Le r p := Pα.le_trans hru₃ (Pα.le_trans hu₃u₂ (Pα.le_trans hu₂u₁ hu₁p))
    have hrt₁ : Pα.Le r t₁ := Pα.le_trans hru₃ (Pα.le_trans hu₃u₂ (Pα.le_trans hu₂u₁ hu₁t₁))
    have hrt₂ : Pα.Le r t₂ := Pα.le_trans hru₃ (Pα.le_trans hu₃u₂ hu₂t₂)
    have hrt₃ : Pα.Le r t₃ := Pα.le_trans hru₃ hu₃t₃
    exact hC2 ξ hξ1 η hη1 hne r hrP hrp
      (fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₁, ht₁g, hK.toIsFilter.subset ht₁K,
        Pα.le_trans hwr hrt₁⟩)
      (fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₂, ht₂g, hK.toIsFilter.subset ht₂K,
        Pα.le_trans hwr hrt₂⟩)
      r hrP (Pα.le_refl r hrP) ζ hζ1
      ⟨fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₃, ht₃F, hK.toIsFilter.subset ht₃K,
         Pα.le_trans hwr hrt₃⟩,
       fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₄, ht₄F, hK.toIsFilter.subset ht₄K,
         Pα.le_trans hwr hrt₄⟩⟩
  exact (unbounded_aleph1_iff_not_isCountableIn_ext M Pα hCCC hK hAM hASub).mp hUnb
    (hAllCCC K hK A hAM hAnti)

/-- Semantic characterization of `LMAIsCCC` at a ccc stage `α ≤ ω₂^M` where `FSIsPreorder` holds:
`LMAIsCCC` holds iff every generic evaluation `lmaStagePoset` has the ccc in `M[K]`. -/
private theorem lmaIter_isCCC_iff (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F)
    (hCCC : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc α hα)) :
    LMAIsCCC M.carrier α (lmaIterLe M.carrier book α) F ↔
      ∀ (K : Set ZFSet.{u})
        (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K),
        HasCCC (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier
          (lmaStagePoset M hBookM hBookFunc hα hFN hPre hK) :=
  ⟨lmaIter_isCCC_mp M hBookM hBookFunc hα hFN hPre hCCC,
   lmaIter_isCCC_mpr M hBookM hBookFunc hα hFN hPre hCCC⟩

/-- Base case `α = ∅` of CCC preservation: `P_∅ = {∅}` is countable, hence ccc. -/
private theorem lmaIter_hasCCC_zero {book : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book) :
    HasCCC M (lmaIterPoset M book hBookM hBookFunc ∅
      (ZFSet.mem_insert_of_mem _ (omega_subset_lmaLambda (zfNat_mem_omega 0)))) := by
  intro A hAM hAnti
  have hSub : A ⊆ {∅} := fun p hp => by
    have hp0 := (mem_fsDomain (TransitiveModel.empty_mem M)).mp (hAnti.1 hp)
    have hEq : p = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hz; obtain ⟨γ, hγ, _⟩ := ZFSet.mem_prod.mp (hp0.2.1 hz)
      exact ZFSet.notMem_empty γ hγ
    exact ZFSet.mem_singleton.mpr hEq
  exact isCountableIn_of_subset hAM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)) hSub
    (isCountableIn_singleton (TransitiveModel.empty_mem M))

/-- Amalgamation at a successor stage `insert β β`: given `p₁, p₂ ∈ P_{β+1}` with `β ∈ dom p₁`,
`β ∈ dom p₂`, and `u ∈ P_β` below `restrict p₁ β` and `restrict p₂ β`, `insert (pair β ζ) u`
extends both `p₁` and `p₂` whenever either `¬ LMAStageGood` at `β` (for any `ζ ∈ ω₁^M`) or
`LMAStageGood` holds and `u` forces `ζ ≤ p₁(β)` and `ζ ≤ p₂(β)`. -/
private theorem lmaIter_succ_amalgamate {book β p₁ p₂ u ζ : ZFSet.{u}}
    (hβ2 : β ∈ lmaLambda M)
    (hp₁ : p₁ ∈ fsDomain M (insert β β)) (hp₂ : p₂ ∈ fsDomain M (insert β β))
    (hβp₁ : β ∈ dom p₁) (hβp₂ : β ∈ dom p₂) (hu : u ∈ fsDomain M β) (hζ : ζ ∈ aleph1In M)
    (hu₁ : ZFSet.pair u (restrict p₁ β) ∈ lmaIterLe M book β)
    (hu₂ : ZFSet.pair u (restrict p₂ β) ∈ lmaIterLe M book β)
    (hAtβ : LMAStageGood M β (lmaIterLe M book β) (apply book β) →
      FSNameMem (fsDomain M β) (lmaIterLe M book β) (apply book β) u ζ (apply p₁ β) ∧
      FSNameMem (fsDomain M β) (lmaIterLe M book β) (apply book β) u ζ (apply p₂ β)) :
    let r := insert (ZFSet.pair β ζ) u
    r ∈ fsDomain M (insert β β) ∧
      ZFSet.pair r p₁ ∈ lmaIterLe M book (insert β β) ∧
      ZFSet.pair r p₂ ∈ lmaIterLe M book (insert β β) := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
  have hInsSub : insert β β ⊆ lmaLambda M := fun γ hγ => by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
    · exact hβ2
    · exact hβSub h
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have hβOrd : ZFSet.IsOrdinal β := hω2Ord.mem hβ2
  obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hβM).mp hu
  let r := insert (ZFSet.pair β ζ) u
  have hrM : r ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hβM (TransitiveModel.trans aleph1In_mem hζ)) huM
  have hrSub : r ⊆ ZFSet.prod (insert β β) (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hζ⟩
    · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hξ⟩
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
    · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
      exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
      exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
    · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
  have hdomR : dom r = insert β (dom u) := by
    ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨ξ, hγξ⟩
      rcases ZFSet.mem_insert_iff.mp hγξ with hEq | hzu
      · exact Or.inl (ZFSet.pair_inj.mp hEq).1
      · exact Or.inr ⟨ξ, hzu⟩
    · rintro (rfl | ⟨ξ, hzu⟩)
      · exact ⟨ζ, ZFSet.mem_insert _ _⟩
      · exact ⟨ξ, ZFSet.mem_insert_of_mem _ hzu⟩
  have hrDom : r ∈ fsDomain M (insert β β) :=
    (mem_fsDomain hInsM).mpr ⟨hrM, hrSub, hrFn, hdomR ▸ isFiniteIn_insert hβM (dom_mem huM) huFin⟩
  have hRestrR : restrict r β = u := by
    ext z; constructor
    · intro hz; obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_insert_iff.mp hzr with hEq | hzu
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl γ hγβ).elim
      · exact hzu
    · intro hzu; obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγβ, ξ, rfl⟩
  have hAppRβ : apply r β = ζ := apply_eq_of_mem hrFn (ZFSet.mem_insert _ _)
  have hLe : ∀ p, p ∈ fsDomain M (insert β β) → β ∈ dom p →
      ZFSet.pair u (restrict p β) ∈ lmaIterLe M book β →
      (LMAStageGood M β (lmaIterLe M book β) (apply book β) →
        FSNameMem (fsDomain M β) (lmaIterLe M book β) (apply book β) u ζ (apply p β)) →
      ZFSet.pair r p ∈ lmaIterLe M book (insert β β) := by
    intro p hp _ hup hβMem
    rw [mem_lmaIterLe_iff hInsSub hInsM]
    obtain ⟨_, _, hdomu, hCondu⟩ := (mem_lmaIterLe_iff hβSub hβM).mp hup
    have hpFn := ((mem_fsDomain hInsM).mp hp).2.2.1
    refine ⟨hrDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · have hγIns := ((mem_fsDomain_iff_dom_subset hInsM hω2M hInsSub).mp hp).2 hγ
      rw [hdomR, ZFSet.mem_insert_iff]
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · exact Or.inl rfl
      · exact Or.inr (hdomu (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩))
    · have hγIns := ((mem_fsDomain_iff_dom_subset hInsM hω2M hInsSub).mp hp).2 hγ
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · rw [hRestrR, hAppRβ]; exact hβMem hGood
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγu : γ ∈ dom u := hdomu hγrp
        rw [← restrict_restrict_of_subset hγSubβ, hRestrR,
          ← apply_restrict hrFn (hdomR ▸ ZFSet.mem_insert_of_mem _ hγu) hγβ, hRestrR,
          ← apply_restrict hpFn hγ hγβ]
        exact hCondu γ hγrp hGood
  exact ⟨hrDom, hLe p₁ hp₁ hβp₁ hu₁ (fun h => (hAtβ h).1),
    hLe p₂ hp₂ hβp₂ hu₂ (fun h => (hAtβ h).2)⟩

/-- Boundedness of the stage-`β` antichain index set `I_K` in any `M`-generic extension `M[K]`. -/
private theorem lmaIter_succ_good_bounded (M : CTM.{u}) {book β A₁ e f : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hβ2 : β ∈ lmaLambda M.carrier)
    (hβIns : insert β β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hCCCβ : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)))
    (hGood : LMAStageGood M.carrier β (lmaIterLe M.carrier book β) (apply book β))
    (hA₁M : A₁ ∈ M.carrier)
    (hA₁Anti : (lmaIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).IsAntichain A₁)
    (hA₁Dom : ∀ p ∈ A₁, β ∈ dom p)
    (heM : e ∈ M.carrier) (heInj : IsInjection (aleph1In M.carrier) A₁ e)
    (hfM : f ∈ M.carrier)
    (hfPair : ∀ ξ ∈ aleph1In M.carrier, ∀ q, ZFSet.pair ξ q ∈ f ↔ q = restrict (apply e ξ) β)
    (K : Set ZFSet.{u})
    (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) K) :
    ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      restrict (apply e ξ) β ∉ K := by
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans lmaLambda_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hFβN : apply book β ∈ lmaNicePreorders M.carrier :=
    (ZFSet.pair_mem_prod.mp (hBookFunc.1 (pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hβ2)))).2
  let MK := (M.extend Pβ hK).carrier
  let Q := lmaStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2) hFβN hGood.1 hK
  have hQCCC : HasCCC MK Q := (lmaIter_isCCC_iff M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
    hFβN hGood.1 hCCCβ).mp hGood.2 K hK
  let GSet := genericSet Pβ K
  have hGSetM : GSet ∈ MK := genericSet_mem_genericExtension Pβ hK.toIsFilter
  let IK := ZFSet.sep (fun ξ => ∃ q ∈ GSet, ZFSet.pair ξ q ∈ f) (aleph1In M.carrier)
  have hIKM : IK ∈ MK := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := MK) [GSet, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hGSetM
      · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension Pβ hK.toIsFilter.one_mem hω1M)
  have hMemIK : ∀ ξ, ξ ∈ IK ↔ ξ ∈ aleph1In M.carrier ∧ restrict (apply e ξ) β ∈ K := by
    intro ξ; simp only [IK, ZFSet.mem_sep]
    refine and_congr_right fun hξ => ?_
    exact ⟨fun ⟨q, hqG, hξq⟩ => ((hfPair ξ hξ q).mp hξq) ▸
        (mem_genericSet hK.toIsFilter.subset).mp hqG,
      fun hK' => ⟨restrict (apply e ξ) β, (mem_genericSet hK.toIsFilter.subset).mpr hK',
        (hfPair ξ hξ _).mpr rfl⟩⟩
  let proj := ZFSet.sep (fun pr => ∃ ξ ∈ IK, ∃ η ∈ aleph1In M.carrier, pr = ZFSet.pair ξ η ∧
      ∃ p ∈ A₁, ZFSet.pair ξ p ∈ e ∧ ZFSet.pair β η ∈ p) (ZFSet.prod IK (aleph1In M.carrier))
  have hProjM : proj ∈ MK := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 2, ρ 0 = ZFSet.pair ξ η ∧
          ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧ ZFSet.pair (ρ 5) η ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 8 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := MK)
      [IK, aleph1In M.carrier, A₁, e, β] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hIKM
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hω1M
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hA₁M
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem heM
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hIKM (subset_genericExtension Pβ hK.toIsFilter.one_mem hω1M))
  have hNoComp : ∀ ξ₁ ∈ IK, ∀ ξ₂ ∈ IK, ξ₁ ≠ ξ₂ →
      ¬ Q.Compat (apply (apply e ξ₁) β) (apply (apply e ξ₂) β) := by
    intro ξ₁ hξ₁ ξ₂ hξ₂ hne ⟨ζ, hζ1, hζ1', hζ2'⟩
    obtain ⟨hξ₁1, hr₁K⟩ := (hMemIK ξ₁).mp hξ₁
    obtain ⟨hξ₂1, hr₂K⟩ := (hMemIK ξ₂).mp hξ₂
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp hζ1'
    obtain ⟨_, _, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp hζ2'
    have ht₁K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    obtain ⟨u₁, hu₁K, hu₁r₁, hu₁r₂⟩ := hK.toIsFilter.directed hr₁K hr₂K
    obtain ⟨u₂, hu₂K, hu₂u₁, hu₂t₁⟩ := hK.toIsFilter.directed hu₁K ht₁K
    obtain ⟨u, huK, huu₂, hut₂⟩ := hK.toIsFilter.directed hu₂K ht₂K
    have huP := hK.toIsFilter.subset huK
    have hur₁ := Pβ.le_trans huu₂ (Pβ.le_trans hu₂u₁ hu₁r₁)
    have hur₂ := Pβ.le_trans huu₂ (Pβ.le_trans hu₂u₁ hu₁r₂)
    have hut₁ := Pβ.le_trans huu₂ hu₂t₁
    have hξ₁e := pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ hξ₁1)
    have hξ₂e := pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ hξ₂1)
    have hp₁A : apply e ξ₁ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξ₁e)).2
    have hp₂A : apply e ξ₂ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξ₂e)).2
    obtain ⟨hrDom, hr1, hr2⟩ := lmaIter_succ_amalgamate hβ2 (hA₁Anti.1 hp₁A) (hA₁Anti.1 hp₂A)
      (hA₁Dom _ hp₁A) (hA₁Dom _ hp₂A) huP hζ1 hur₁ hur₂ fun _ =>
      ⟨fun w hw hwu => ⟨w, hw, Pβ.le_refl w hw, t₁, ht₁F, hK.toIsFilter.subset ht₁K,
         Pβ.le_trans hwu hut₁⟩,
       fun w hw hwu => ⟨w, hw, Pβ.le_refl w hw, t₂, ht₂F, hK.toIsFilter.subset ht₂K,
         Pβ.le_trans hwu hut₂⟩⟩
    have hpNe : apply e ξ₁ ≠ apply e ξ₂ := fun hEq =>
      hne (heInj.2 ξ₁ hξ₁1 ξ₂ hξ₂1 (apply e ξ₁) hp₁A hξ₁e (hEq ▸ hξ₂e))
    exact hA₁Anti.2 _ hp₁A _ hp₂A hpNe ⟨_, hrDom, hr1, hr2⟩
  let BK := ran proj
  have hBKM : BK ∈ MK := ran_mem hProjM
  have hProjPair : ∀ ξ η, ZFSet.pair ξ η ∈ proj ↔ ξ ∈ IK ∧ η = apply (apply e ξ) β := by
    intro ξ η; simp only [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, ξ', hξ'IK, η', _, hpq, p, hpA, hξ'p, hβη⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hξ1 := ((hMemIK ξ).mp hξ'IK).1
      have hpEq : p = apply e ξ := (isFunction_of_isFunc heInj.1).2 ξ p _ hξ'p
        (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1))
      subst hpEq
      exact ⟨hξ'IK, (apply_eq_of_mem ((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA)).2.2.1 hβη).symm⟩
    · rintro ⟨hξIK, rfl⟩
      have hξ1 := ((hMemIK ξ).mp hξIK).1
      have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1)
        ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1)
      have hpA : apply e ξ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξp)).2
      have hβη := pair_apply_mem ((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA)).2.2.1 (hA₁Dom _ hpA)
      have hη1 := (ZFSet.pair_mem_prod.mp
        (((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA)).2.1 hβη)).2
      exact ⟨⟨hξIK, hη1⟩, ξ, hξIK, _, hη1, rfl, apply e ξ, hpA, hξp, hβη⟩
  have hProjInj : IsInjection IK BK proj := by
    refine ⟨⟨fun pr hpr => by
      obtain ⟨ξ, _, η, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨((hProjPair ξ η).mp hpr).1, mem_ran.mpr ⟨ξ, hpr⟩⟩,
      fun ξ hξIK => ⟨apply (apply e ξ) β, (hProjPair ξ _).mpr ⟨hξIK, rfl⟩,
        fun η' hη' => ((hProjPair ξ η').mp hη').2⟩⟩, fun ξ₁ _ ξ₂ _ η _ h1 h2 => ?_⟩
    obtain ⟨hξ₁IK, rfl⟩ := (hProjPair ξ₁ η).mp h1
    obtain ⟨hξ₂IK, hEq⟩ := (hProjPair ξ₂ _).mp h2
    by_contra hne
    have hη1 : apply (apply e ξ₁) β ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
    exact hNoComp ξ₁ hξ₁IK ξ₂ hξ₂IK hne
      ⟨apply (apply e ξ₁) β, hη1, Q.le_refl _ hη1, hEq ▸ Q.le_refl _ hη1⟩
  have hBKAnti : Q.IsAntichain BK := by
    refine ⟨fun η hη => by
      obtain ⟨ξ, hξη⟩ := mem_ran.mp hη
      exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξη)).2,
      fun η₁ hη₁ η₂ hη₂ hne => ?_⟩
    obtain ⟨ξ₁, h1⟩ := mem_ran.mp hη₁; obtain ⟨ξ₂, h2⟩ := mem_ran.mp hη₂
    obtain ⟨hξ₁IK, rfl⟩ := (hProjPair ξ₁ η₁).mp h1
    obtain ⟨hξ₂IK, rfl⟩ := (hProjPair ξ₂ η₂).mp h2
    exact hNoComp ξ₁ hξ₁IK ξ₂ hξ₂IK (fun hEq => hne (hEq ▸ rfl))
  have hIKCnt : IsCountableIn MK IK :=
    isCountableIn_of_hasInjectionIn hIKM hBKM ⟨proj, hProjM, hProjInj⟩ (hQCCC BK hBKM hBKAnti)
  have hNotUnb : ¬ ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ IK, γ ∈ ξ := fun hU =>
    (unbounded_aleph1_iff_not_isCountableIn_ext M Pβ hCCCβ hK hIKM
      (fun ξ hξ => ((hMemIK ξ).mp hξ).1)).mp hU hIKCnt
  push Not at hNotUnb
  obtain ⟨γ, hγ1, hNo⟩ := hNotUnb
  exact ⟨γ, hγ1, fun ξ hξ1 hγξ hInK => hNo ξ ((hMemIK ξ).mpr ⟨hξ1, hInK⟩) hγξ⟩

/-- Build the witness map `C ↠ B ⊆ ω₁^M` and derive a contradiction from `hEDense` in
`lmaIter_hasCCC_succ_good`. -/
private theorem lmaIter_succ_good_contradict {book β A₁ e f E : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hβ2 : β ∈ lmaLambda M)
    (hβIns : insert β β ∈ insert (lmaLambda M) (lmaLambda M))
    (hCCCβ : HasCCC M (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)))
    (hA₁Anti : (lmaIterPoset M book hBookM hBookFunc (insert β β) hβIns).IsAntichain A₁)
    (heInj : IsInjection (aleph1In M) A₁ e) (hfM : f ∈ M)
    (hfPair : ∀ ξ ∈ aleph1In M, ∀ q, ZFSet.pair ξ q ∈ f ↔ q = restrict (apply e ξ) β)
    (hEM : E ∈ M)
    (hESub : E ⊆ (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).P)
    (hEProp : ∀ q ∈ E, ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, γ ∈ ξ →
      ∀ p' ∈ (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).P,
        ZFSet.pair ξ p' ∈ f →
        ∀ u ∈ (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).P,
          ¬ (ZFSet.pair u q ∈ lmaIterLe M book β ∧ ZFSet.pair u p' ∈ lmaIterLe M book β))
    (hEDense : (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).IsDense E) :
    False := by
  let Pβ := lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hβM : β ∈ M := TransitiveModel.trans lmaLambda_mem hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  obtain ⟨C, hCAnt, hCSubE, hCMax⟩ := exists_max_antichain_in_subset Pβ hEM hESub
  obtain ⟨hCM, hCAnti⟩ := (mem_antichainsIn (M := M) (poset := Pβ)).mp hCAnt
  have hCCnt : IsCountableIn M C := hCCCβ C hCM hCAnti
  let wit := ZFSet.sep (fun pr => ∃ q ∈ C, ∃ γ ∈ aleph1In M, pr = ZFSet.pair q γ ∧
      (∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f →
        ∀ u ∈ Pβ.P, ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)) ∧
      ∀ γ' ∈ γ, ∃ ξ ∈ aleph1In M, γ' ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
        ∃ u ∈ Pβ.P, ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)
    (ZFSet.prod C (aleph1In M))
  have hWitM : wit ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair q γ ∧
          (∀ ξ ∈ ρ 2, γ ∈ ξ → ∀ p' ∈ ρ 3, ZFSet.pair ξ p' ∈ ρ 4 →
            ∀ u ∈ ρ 3, ¬ (ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u p' ∈ ρ 5)) ∧
          ∀ γ' ∈ γ, ∃ ξ ∈ ρ 2, γ' ∈ ξ ∧ ∃ p' ∈ ρ 3, ZFSet.pair ξ p' ∈ ρ 4 ∧
            ∃ u ∈ ρ 3, ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u p' ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 4 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 6
          ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.ball 7
            (((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10)).not)))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 5 ((PureDelta0.mem 1 0).and (PureDelta0.bex 7
          ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.bex 8
            ((PureDelta0.pair_mem 0 5 11).and (PureDelta0.pair_mem 0 1 11)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, aleph1In M, Pβ.P, f, Pβ.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hCM
      · exact hω1M
      · exact Pβ.P_mem
      · exact hfM
      · exact Pβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hCM hω1M)
  let B := ran wit
  have hBM : B ∈ M := ran_mem hWitM
  have hWitFunc : ZFSet.IsFunc C B wit := by
    refine ⟨fun pr hpr => by
      obtain ⟨q, hq, γ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨hq, mem_ran.mpr ⟨q, hpr⟩⟩, fun q hqC => ?_⟩
    obtain ⟨γ₀, hγ₀1, hγ₀⟩ := hEProp q (hCSubE hqC)
    let S : Set Ordinal.{u} := { o | ∃ γ ∈ aleph1In M, o = γ.rank ∧
      ∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f →
        ∀ u ∈ Pβ.P, ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le) }
    have hSne : S.Nonempty := ⟨γ₀.rank, γ₀, hγ₀1, rfl, hγ₀⟩
    obtain ⟨γ, hγ1, hγr, hγP⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ γ' ∈ γ, ∃ ξ ∈ aleph1In M, γ' ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
        ∃ u ∈ Pβ.P, ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le := by
      intro γ' hγ'
      by_contra hNo; push Not at hNo
      have hγ'1 : γ' ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hγ1 hγ'
      have hLt : γ'.rank < γ.rank := ZFSet.rank_lt_of_mem hγ'
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        (show γ'.rank ∈ S from ⟨γ', hγ'1, rfl, fun ξ hξ1 hγ'ξ p' hp' hξp' u hu ⟨h1, h2⟩ =>
          hNo ξ hξ1 hγ'ξ p' hp' hξp' u hu h1 h2⟩) (hγr ▸ hLt)
    refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqC, hγ1⟩,
      q, hqC, γ, hγ1, rfl, hγP, hMin⟩, fun γ₂ hγ₂ => ?_⟩
    obtain ⟨_, _, _, _, hγ₂1, hp, hγ₂P, hγ₂Min⟩ := ZFSet.mem_sep.mp hγ₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ₂1)
      (isOrdinal_aleph1In.mem hγ1) with hlt | heq | hgt
    · obtain ⟨ξ, hξ1, hlt', p', hp', hξp', u, hu, h1, h2⟩ := hMin γ₂ hlt
      exact (hγ₂P ξ hξ1 hlt' p' hp' hξp' u hu ⟨h1, h2⟩).elim
    · exact heq
    · obtain ⟨ξ, hξ1, hgt', p', hp', hξp', u, hu, h1, h2⟩ := hγ₂Min γ hgt
      exact (hγP ξ hξ1 hgt' p' hp' hξp' u hu ⟨h1, h2⟩).elim
  have hBCnt : IsCountableIn M B :=
    isCountableIn_of_hasSurjectionIn hBM hCM ⟨wit, hWitM, hWitFunc, fun γ hγB =>
      let ⟨q, hqγ⟩ := mem_ran.mp hγB
      ⟨q, (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hqγ)).1, hqγ⟩⟩ hCCnt
  have hBSub : B ⊆ aleph1In M := fun γ hγB => by
    obtain ⟨q, hqγ⟩ := mem_ran.mp hγB; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hqγ)).2
  have hUCM : B ∪ ZFSet.sUnion B ∈ M :=
    TransitiveModel.union_mem hBM (TransitiveModel.sUnion_mem hBM)
  have hUCnt : IsCountableIn M (B ∪ ZFSet.sUnion B) :=
    isCountableIn_union hBM (TransitiveModel.sUnion_mem hBM) hBCnt
      (isCountableIn_sUnion_of_isCountableIn hBM hBCnt fun γ hγ =>
        isCountableIn_of_mem_aleph1In (hBSub hγ))
  have hEx : ∃ ξ ∈ aleph1In M, ξ ∉ B ∪ ZFSet.sUnion B := by
    by_contra hAll; push Not at hAll
    exact not_isCountableIn_aleph1In (M := M) (isCountableIn_of_subset hω1M hUCM hAll hUCnt)
  obtain ⟨ξ, hξ1, hξNot⟩ := hEx
  have hp'P : restrict (apply e ξ) β ∈ Pβ.P := restrict_mem_fsDomain hInsM hβM hβSubIns
    (hA₁Anti.1 (ZFSet.pair_mem_prod.mp (heInj.1.1
      (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1)))).2)
  obtain ⟨w, hwE, hwp'⟩ := hEDense _ hp'P
  obtain ⟨q, hqC, u, huP, huw, huq⟩ := hCMax w hwE
  obtain ⟨γ, hqγ, _⟩ := hWitFunc.2 q hqC
  obtain ⟨_, _, _, _, hγ1, hp, hγP, _⟩ := ZFSet.mem_sep.mp hqγ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hγB : γ ∈ B := mem_ran.mpr ⟨q, hqγ⟩
  have hγξ : γ ∈ ξ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
      (isOrdinal_aleph1In.mem hξ1) with hlt | rfl | hgt
    · exact hlt
    · exact (hξNot (ZFSet.mem_union.mpr (Or.inl hγB))).elim
    · exact (hξNot (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨γ, hγB, hgt⟩)))).elim
  exact hγP ξ hξ1 hγξ _ hp'P ((hfPair ξ hξ1 _).mpr rfl) u huP ⟨huq, Pβ.le_trans huw hwp'⟩

/-- Helper for `lmaIter_hasCCC_succ`: when `LMAStageGood` holds at `β` and `P_β` is ccc, any
uncountable antichain `A₁ ⊆ { p ∈ P_{β+1} | β ∈ dom p }` yields a contradiction. -/
private theorem lmaIter_hasCCC_succ_good (M : CTM.{u}) {book β A₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hβ2 : β ∈ lmaLambda M.carrier)
    (hβIns : insert β β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hCCCβ : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)))
    (hGood : LMAStageGood M.carrier β (lmaIterLe M.carrier book β) (apply book β))
    (hA₁M : A₁ ∈ M.carrier) (hA₁Unc : ¬ IsCountableIn M.carrier A₁)
    (hA₁Anti : (lmaIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).IsAntichain A₁)
    (hA₁Dom : ∀ p ∈ A₁, β ∈ dom p) : False := by
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans lmaLambda_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA₁M hA₁Unc
  let f := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M.carrier, ∃ q ∈ Pβ.P, pr = ZFSet.pair ξ q ∧
      ∃ p ∈ A₁, ZFSet.pair ξ p ∈ e ∧
        (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q))
    (ZFSet.prod (aleph1In M.carrier) Pβ.P)
  have hfM : f ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair ξ q ∧
          ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ ρ 5, ∃ η ∈ ρ 1, z = ZFSet.pair γ η) ∧
            (∀ z ∈ p, (∃ γ ∈ ρ 5, ∃ η ∈ ρ 1, z = ZFSet.pair γ η) → z ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
            (PureDelta0.bex 9 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 0 ((PureDelta0.bex 9 (PureDelta0.bex 6
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, Pβ.P, A₁, e, β] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hω1M
        · exact Pβ.P_mem
        · exact hA₁M
        · exact heM
        · exact hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M Pβ.P_mem)
  have hfPair : ∀ ξ ∈ aleph1In M.carrier, ∀ q,
      ZFSet.pair ξ q ∈ f ↔ q = restrict (apply e ξ) β := by
    intro ξ hξ q
    have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ)
    have hpA : apply e ξ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξp)).2
    have hpP : apply e ξ ∈ fsDomain M.carrier (insert β β) := hA₁Anti.1 hpA
    simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, ξ', _, q', _, hpq, p, _, hξ'p, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hpEq : p = apply e ξ := (isFunction_of_isFunc heInj.1).2 ξ p _ hξ'p hξp
      subst hpEq
      ext z; constructor
      · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1 z hz
        exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
      · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
        exact h2 _ hzp ⟨γ, hγβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hzp)).2, rfl⟩
    · rintro rfl
      refine ⟨⟨hξ, restrict_mem_fsDomain hInsM hβM hβSubIns hpP⟩,
        ξ, hξ, restrict (apply e ξ) β, restrict_mem_fsDomain hInsM hβM hβSubIns hpP, rfl,
        apply e ξ, hpA, hξp, fun z hz => by
          obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hzp)).2, rfl⟩,
        fun z hzp ⟨γ, hγβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, η, hzeq⟩⟩
  let E := ZFSet.sep (fun q => ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f → ∀ u ∈ Pβ.P,
        ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)) Pβ.P
  have hEM : E ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∀ ξ ∈ ρ 1, γ ∈ ξ → ∀ p' ∈ ρ 2, ZFSet.pair ξ p' ∈ ρ 3 →
          ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u p' ∈ ρ 4)) :=
      PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
          (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 4 8).and
            (PureDelta0.pair_mem 0 1 8)).not))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Pβ.P, f, Pβ.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hω1M
        · exact Pβ.P_mem
        · exact hfM
        · exact Pβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
  have hEDense : Pβ.IsDense E := by
    intro w hw
    obtain ⟨K, hK, hwK⟩ := exists_generic M Pβ hw
    obtain ⟨γ, hγ1, hγOut⟩ := lmaIter_succ_good_bounded M hBookM hBookFunc hβ2 hβIns hCCCβ hGood
      hA₁M hA₁Anti hA₁Dom heM heInj hfM hfPair K hK
    let Dγ := ZFSet.sep (fun q =>
        (∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f →
          ∀ u ∈ Pβ.P, ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)) ∨
        (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
          ZFSet.pair q p' ∈ Pβ.le)) Pβ.P
    have hDγM : Dγ ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ ξ ∈ ρ 1, ρ 5 ∈ ξ → ∀ p' ∈ ρ 2, ZFSet.pair ξ p' ∈ ρ 3 →
            ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u p' ∈ ρ 4)) ∨
          (∃ ξ ∈ ρ 1, ρ 5 ∈ ξ ∧ ∃ p' ∈ ρ 2, ZFSet.pair ξ p' ∈ ρ 3 ∧
            ZFSet.pair (ρ 0) p' ∈ ρ 4)) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 6 0).imp (PureDelta0.ball 3
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.ball 4
            (((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 7)).not)))))).or
        (PureDelta0.bex 1 ((PureDelta0.mem 6 0).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 6)))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Pβ.P, f, Pβ.le, γ]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hω1M
          · exact Pβ.P_mem
          · exact hfM
          · exact Pβ.le_mem
          · exact TransitiveModel.trans hω1M hγ1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
    have hDγDense : Pβ.IsDense Dγ := by
      intro v hv
      by_cases hHit : ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
          ∃ u ∈ Pβ.P, ZFSet.pair u v ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le
      · obtain ⟨ξ, hξ1, hγξ, p', hp'P, hξp', u, huP, huv, hup'⟩ := hHit
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨ξ, hξ1, hγξ, p', hp'P, hξp', hup'⟩⟩, huv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, Or.inl fun ξ hξ1 hγξ p' hp'P hξp' u huP ⟨h1, h2⟩ =>
          hHit ⟨ξ, hξ1, hγξ, p', hp'P, hξp', u, huP, h1, h2⟩⟩, Pβ.le_refl v hv⟩
    obtain ⟨q₀, hq₀K, hq₀D⟩ := hK.meets_dense Dγ hDγM hDγDense
    rcases (ZFSet.mem_sep.mp hq₀D).2 with hIncomp | ⟨ξ, hξ1, hγξ, p', hp'P, hξp', hq₀p'⟩
    · obtain ⟨q, hqK, hqq₀, hqw⟩ := hK.toIsFilter.directed hq₀K hwK
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hK.toIsFilter.subset hqK,
        γ, hγ1, fun ξ hξ1 hγξ p' hp'P hξp' u huP ⟨huq, hup'⟩ =>
          hIncomp ξ hξ1 hγξ p' hp'P hξp' u huP ⟨Pβ.le_trans huq hqq₀, hup'⟩⟩, hqw⟩
    · have hp'Eq := (hfPair ξ hξ1 p').mp hξp'
      exact (hγOut ξ hξ1 hγξ (hp'Eq ▸ hK.toIsFilter.upward hq₀K hp'P hq₀p')).elim
  exact lmaIter_succ_good_contradict hBookM hBookFunc hβ2 hβIns hCCCβ hA₁Anti heInj hfM hfPair hEM
    ZFSet.sep_subset (fun q hq => (ZFSet.mem_sep.mp hq).2) hEDense

/-- Successor step of CCC preservation. -/
private theorem lmaIter_hasCCC_succ (M : CTM.{u}) {book β : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hβ2 : β ∈ lmaLambda M.carrier)
    (hβIns : insert β β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hCCCβ : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2))) :
    HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns) := by
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Pβ1 := lmaIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns
  have hβM : β ∈ M.carrier := TransitiveModel.trans lmaLambda_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  intro A hAM hAnti
  by_contra hUnc
  let A₀ := ZFSet.sep (fun p => β ∉ dom p) A
  let A₁ := ZFSet.sep (fun p => β ∈ dom p) A
  have hA₁M : A₁ ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [β]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hAM
  have hA₀M : A₀ ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).not.toDefinable1 (M := M.carrier) [β]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hAM
  have hA₀Cnt : IsCountableIn M.carrier A₀ := by
    refine hCCCβ A₀ hA₀M ⟨fun p hp => ?_, fun p hp q hq hne ⟨u, huP, hup, huq⟩ => ?_⟩
    · obtain ⟨hpA, hβNot⟩ := ZFSet.mem_sep.mp hp
      have hpIns := hAnti.1 hpA
      have hdomSub : dom p ⊆ β := fun γ hγ => by
        have hγIns := ((mem_fsDomain_iff_dom_subset hInsM lmaLambda_mem (fun δ hδ => by
          rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
          · exact hβ2
          · exact isOrdinal_lmaLambda.isTransitive _ hβ2 h)).mp hpIns).2 hγ
        rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      exact (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hpIns, hdomSub⟩
    · have hpβ : p ∈ Pβ.P := by
        obtain ⟨hpA, hβNot⟩ := ZFSet.mem_sep.mp hp
        refine (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hAnti.1 hpA, fun γ hγ => ?_⟩
        rcases ZFSet.mem_insert_iff.mp (((mem_fsDomain_iff_dom_subset hInsM lmaLambda_mem
          (fun δ hδ => by
            rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
            · exact hβ2
            · exact isOrdinal_lmaLambda.isTransitive _ hβ2 h)).mp (hAnti.1 hpA)).2 hγ) with
          rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      have hqβ : q ∈ Pβ.P := by
        obtain ⟨hqA, hβNot⟩ := ZFSet.mem_sep.mp hq
        refine (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hAnti.1 hqA, fun γ hγ => ?_⟩
        rcases ZFSet.mem_insert_iff.mp (((mem_fsDomain_iff_dom_subset hInsM lmaLambda_mem
          (fun δ hδ => by
            rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
            · exact hβ2
            · exact isOrdinal_lmaLambda.isTransitive _ hβ2 h)).mp (hAnti.1 hqA)).2 hγ) with
          rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      exact hAnti.2 p (ZFSet.mem_sep.mp hp).1 q (ZFSet.mem_sep.mp hq).1 hne
        ⟨u, fsDomain_mono hβM hInsM hβSubIns huP,
         (lmaIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huP hpβ).mpr hup,
         (lmaIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huP hqβ).mpr huq⟩
  have hA₁Unc : ¬ IsCountableIn M.carrier A₁ := fun hA₁Cnt => by
    have hSub : A ⊆ A₀ ∪ A₁ := fun p hp => by
      by_cases h : β ∈ dom p
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hp, h⟩))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨hp, h⟩))
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.union_mem hA₀M hA₁M) hSub
      (isCountableIn_union hA₀M hA₁M hA₀Cnt hA₁Cnt))
  have hA₁Anti : Pβ1.IsAntichain A₁ :=
    ⟨fun p hp => hAnti.1 (ZFSet.mem_sep.mp hp).1,
     fun p hp q hq hne => hAnti.2 p (ZFSet.mem_sep.mp hp).1 q (ZFSet.mem_sep.mp hq).1 hne⟩
  by_cases hGood : LMAStageGood M.carrier β (lmaIterLe M.carrier book β) (apply book β)
  · exact lmaIter_hasCCC_succ_good M hBookM hBookFunc hβ2 hβIns hCCCβ hGood hA₁M hA₁Unc hA₁Anti
      fun p hp => (ZFSet.mem_sep.mp hp).2
  · -- When `¬ LMAStageGood`, restrictions `{ restrict p β | p ∈ A₁ }` form a big antichain.
    let R := ZFSet.sep (fun q => ∃ p ∈ A₁,
        (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q)) Pβ.P
    have hRM : R ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1,
            (∀ z ∈ ρ 0, z ∈ p ∧ ∃ γ ∈ ρ 2, ∃ η ∈ ρ 3, z = ZFSet.pair γ η) ∧
            (∀ z ∈ p, (∃ γ ∈ ρ 2, ∃ η ∈ ρ 3, z = ZFSet.pair γ η) → z ∈ ρ 0)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
          (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 0 ((PureDelta0.bex 4 (PureDelta0.bex 6
            (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [A₁, β, aleph1In M.carrier] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hA₁M
        · exact hβM
        · exact aleph1In_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
    have hMemR : ∀ q, q ∈ R ↔ ∃ p ∈ A₁, q = restrict p β := by
      intro q; simp only [R, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, p, hpA₁, h1, h2⟩
        refine ⟨p, hpA₁, ?_⟩
        ext z; constructor
        · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
        · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
          exact h2 _ hzp ⟨γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA₁)).2.1 hzp)).2, rfl⟩
      · rintro ⟨p, hpA₁, rfl⟩
        exact ⟨restrict_mem_fsDomain hInsM hβM hβSubIns (hA₁Anti.1 hpA₁), p, hpA₁,
          fun z hz => by
            obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA₁)).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, η, hzeq⟩⟩
    have hNoComp : ∀ p₁ ∈ A₁, ∀ p₂ ∈ A₁, p₁ ≠ p₂ → ¬ Pβ.Compat (restrict p₁ β) (restrict p₂ β) := by
      intro p₁ hp₁ p₂ hp₂ hne ⟨u, huP, hu₁, hu₂⟩
      obtain ⟨hrDom, hr₁, hr₂⟩ := lmaIter_succ_amalgamate hβ2 (hA₁Anti.1 hp₁) (hA₁Anti.1 hp₂)
        (ZFSet.mem_sep.mp hp₁).2 (ZFSet.mem_sep.mp hp₂).2 huP
        (omega_subset_alephNatIn 1 (zfNat_mem_omega 0)) hu₁ hu₂ (fun h => (hGood h).elim)
      exact hA₁Anti.2 p₁ hp₁ p₂ hp₂ hne ⟨_, hrDom, hr₁, hr₂⟩
    have hRAnti : Pβ.IsAntichain R := by
      refine ⟨ZFSet.sep_subset, fun q₁ hq₁ q₂ hq₂ hne => ?_⟩
      obtain ⟨p₁, hp₁, rfl⟩ := (hMemR q₁).mp hq₁
      obtain ⟨p₂, hp₂, rfl⟩ := (hMemR q₂).mp hq₂
      exact hNoComp p₁ hp₁ p₂ hp₂ (fun hEq => hne (hEq ▸ rfl))
    -- Build injection `A₁ ↪ R` via `p ↦ restrict p β`.
    let g := ZFSet.sep (fun pr => ∃ p ∈ A₁, ∃ q ∈ R, pr = ZFSet.pair p q ∧
        (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q))
      (ZFSet.prod A₁ R)
    have hgM : g ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair p q ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ ρ 3, ∃ η ∈ ρ 4, z = ZFSet.pair γ η) ∧
            (∀ z ∈ p, (∃ γ ∈ ρ 3, ∃ η ∈ ρ 4, z = ZFSet.pair γ η) → z ∈ q)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
            (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 1 ((PureDelta0.bex 6 (PureDelta0.bex 8
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [A₁, R, β, aleph1In M.carrier] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hA₁M
        · exact hRM
        · exact hβM
        · exact aleph1In_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hA₁M hRM)
    have hgInj : HasInjectionIn M.carrier A₁ R := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ _ p₂ _ q _ h1 h2 => ?_⟩
      · have hqR : restrict p β ∈ R := (hMemR _).mpr ⟨p, hp, rfl⟩
        refine ⟨restrict p β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqR⟩,
          p, hp, restrict p β, hqR, rfl, fun z hz => by
            obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp)).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, η, hzeq⟩⟩,
          fun q' hq' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        ext z; constructor
        · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
        · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
          exact h2 _ hzp ⟨γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp)).2.1 hzp)).2, rfl⟩
      · obtain ⟨_, _, hp₁, _, _, hpq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
        obtain ⟨_, _, hp₂, _, _, hpq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
        have hEq1 : q = restrict p₁ β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1a z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact h1b _ hzp ⟨γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp₁)).2.1 hzp)).2, rfl⟩
        have hEq2 : q = restrict p₂ β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h2a z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact h2b _ hzp ⟨γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp₂)).2.1 hzp)).2, rfl⟩
        by_contra hne
        have hqP : q ∈ Pβ.P := hEq1 ▸ restrict_mem_fsDomain hInsM hβM hβSubIns (hA₁Anti.1 hp₁)
        exact hNoComp p₁ hp₁ p₂ hp₂ hne ⟨q, hqP, hEq1 ▸ Pβ.le_refl q hqP, hEq2 ▸ Pβ.le_refl q hqP⟩
    exact hA₁Unc (isCountableIn_of_hasInjectionIn hA₁M hRM hgInj (hCCCβ R hRM hRAnti))

omit [TransitiveModel M] in
/-- Every finite subset `d` of a limit ordinal `α` is bounded below `α`. -/
private theorem lma_exists_bound_finite_subset_limit {α d : ZFSet.{u}}
    (hαOrd : ZFSet.IsOrdinal α) (hαNe : α ≠ ∅) (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hdSub : d ⊆ α) (hdFin : IsFiniteIn M d) : ∃ β ∈ α, d ⊆ β := by
  obtain ⟨n, f, _, hfBij⟩ := hdFin
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | h | h
    · exact h
    · exact (hαNe h.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  have hAux : ∀ k ≤ n, ∃ β ∈ α, ∀ j < k, apply f (zfNat.{u} j) ∈ β := by
    intro k; induction k with
    | zero => intro _; exact ⟨∅, h0α, fun _ hj => (Nat.not_lt_zero _ hj).elim⟩
    | succ k ih =>
      intro hkn
      obtain ⟨β₁, hβ₁α, hβ₁⟩ := ih (Nat.le_of_succ_le hkn)
      have hkMem : zfNat.{u} k ∈ zfNat.{u} n := (zfNat_mem_zfNat_iff k n).mpr hkn
      have hkf := pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
        ((dom_eq_of_isFunc hfBij.1.1).symm ▸ hkMem)
      have hγα : apply f (zfNat.{u} k) ∈ α := hdSub (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hkf)).2
      have hγIns : insert (apply f (zfNat.{u} k)) (apply f (zfNat.{u} k)) ∈ α := hαLim _ hγα
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hβ₁α) (hαOrd.mem hγIns) with
        hlt | heq | hgt
      · refine ⟨insert (apply f (zfNat.{u} k)) (apply f (zfNat.{u} k)), hγIns, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact (hαOrd.mem hγIns).isTransitive _ hlt (hβ₁ j hjk)
        · exact ZFSet.mem_insert _ _
      · refine ⟨β₁, hβ₁α, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact hβ₁ j hjk
        · rw [heq]; exact ZFSet.mem_insert _ _
      · refine ⟨β₁, hβ₁α, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact hβ₁ j hjk
        · exact (hαOrd.mem hβ₁α).isTransitive _ hgt (ZFSet.mem_insert _ _)
  obtain ⟨β, hβα, hβ⟩ := hAux n le_rfl
  refine ⟨β, hβα, fun x hx => ?_⟩
  obtain ⟨k, hk, hkx⟩ := hfBij.2.2 x hx
  have hkEx : ∃ j < n, k = zfNat.{u} j := by
    clear hkx hβ hAux hfBij
    induction n with
    | zero => exact (ZFSet.notMem_empty k hk).elim
    | succ m ihm =>
      rcases ZFSet.mem_insert_iff.mp hk with rfl | hkm
      · exact ⟨m, Nat.lt_succ_self m, rfl⟩
      · obtain ⟨j, hjm, rfl⟩ := ihm hkm; exact ⟨j, Nat.lt_succ_of_lt hjm, rfl⟩
  obtain ⟨j, hjn, rfl⟩ := hkEx
  rw [← apply_eq_of_mem (isFunction_of_isFunc hfBij.1.1) hkx]
  exact hβ j hjn

/-- Amalgamation at a limit stage `α`: if `p₁, p₂ ∈ P_α` have `dom p₁ ∩ dom p₂ ⊆ β` (`β ∈ α`)
and `u ∈ P_β` satisfies `u ≤_β restrict p₁ β` and `u ≤_β restrict p₂ β`, then
`w := u ∪ (p₁ \ restrict p₁ β) ∪ (p₂ \ restrict p₂ β) ∈ P_α` extends both `p₁` and `p₂`. -/
private theorem lmaIter_limit_amalgamate {book α β p₁ p₂ u : ZFSet.{u}}
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβα : β ∈ α)
    (hp₁ : p₁ ∈ fsDomain M α) (hp₂ : p₂ ∈ fsDomain M α)
    (hDisj : ∀ γ, γ ∈ dom p₁ → γ ∈ dom p₂ → γ ∈ β) (hu : u ∈ fsDomain M β)
    (hu₁ : ZFSet.pair u (restrict p₁ β) ∈ lmaIterLe M book β)
    (hu₂ : ZFSet.pair u (restrict p₂ β) ∈ lmaIterLe M book β) :
    let w := (u ∪ (p₁ \ restrict p₁ β)) ∪ (p₂ \ restrict p₂ β)
    w ∈ fsDomain M α ∧
      ZFSet.pair w p₁ ∈ lmaIterLe M book α ∧ ZFSet.pair w p₂ ∈ lmaIterLe M book α := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hβ2 : β ∈ lmaLambda M := hαSub hβα
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
  have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
  have hβOrd : ZFSet.IsOrdinal β := hω2Ord.mem hβ2
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Fin⟩ := (mem_fsDomain hαM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Fin⟩ := (mem_fsDomain hαM).mp hp₂
  obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hβM).mp hu
  let w := (u ∪ (p₁ \ restrict p₁ β)) ∪ (p₂ \ restrict p₂ β)
  have hwM : w ∈ M := TransitiveModel.union_mem
    (TransitiveModel.union_mem huM (TransitiveModel.sdiff_mem hp₁M (restrict_mem hp₁M hβM)))
    (TransitiveModel.sdiff_mem hp₂M (restrict_mem hp₂M hβM))
  have hwSub : w ⊆ ZFSet.prod α (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_union.mp hz with h1 | h2
    · rcases ZFSet.mem_union.mp h1 with hzu | hz1
      · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
        exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
      · exact hp₁Sub (ZFSet.mem_sdiff.mp hz1).1
    · exact hp₂Sub (ZFSet.mem_sdiff.mp h2).1
  have hNotβ : ∀ {p γ ξ}, ZFSet.pair γ ξ ∈ p \ restrict p β → γ ∉ β := fun {p γ ξ} h hγβ =>
    (ZFSet.mem_sdiff.mp h).2 (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h).1, γ, hγβ, ξ, rfl⟩)
  have hwFn : IsFunction w := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hwSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1a | h1b <;>
      rcases ZFSet.mem_union.mp h2 with h2a | h2b
    · rcases ZFSet.mem_union.mp h1a with h1u | h1p <;>
        rcases ZFSet.mem_union.mp h2a with h2u | h2p
      · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
      · exact (hNotβ h2p (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
      · exact (hNotβ h1p (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
      · exact hp₁Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1p).1 (ZFSet.mem_sdiff.mp h2p).1
    · rcases ZFSet.mem_union.mp h1a with h1u | h1p
      · exact (hNotβ h2b (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
      · exact (hNotβ h1p (hDisj γ (mem_dom.mpr ⟨ξ₁, (ZFSet.mem_sdiff.mp h1p).1⟩)
          (mem_dom.mpr ⟨ξ₂, (ZFSet.mem_sdiff.mp h2b).1⟩))).elim
    · rcases ZFSet.mem_union.mp h2a with h2u | h2p
      · exact (hNotβ h1b (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
      · exact (hNotβ h2p (hDisj γ (mem_dom.mpr ⟨ξ₂, (ZFSet.mem_sdiff.mp h2p).1⟩)
          (mem_dom.mpr ⟨ξ₁, (ZFSet.mem_sdiff.mp h1b).1⟩))).elim
    · exact hp₂Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1b).1 (ZFSet.mem_sdiff.mp h2b).1
  have hwDomSub : dom w ⊆ (dom u ∪ dom p₁) ∪ dom p₂ := fun γ hγ => by
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hγξ with h1 | h2
    · rcases ZFSet.mem_union.mp h1 with hu' | hp1'
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, hu'⟩))))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
          (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp hp1').1⟩))))
    · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp h2).1⟩))
  have hwDom : w ∈ fsDomain M α := (mem_fsDomain hαM).mpr ⟨hwM, hwSub, hwFn,
    isFiniteIn_of_subset (dom_mem hwM)
      (TransitiveModel.union_mem (TransitiveModel.union_mem (dom_mem huM) (dom_mem hp₁M))
        (dom_mem hp₂M)) hwDomSub
      (isFiniteIn_union (TransitiveModel.union_mem (dom_mem huM) (dom_mem hp₁M)) (dom_mem hp₂M)
        (isFiniteIn_union (dom_mem huM) (dom_mem hp₁M) huFin hp₁Fin) hp₂Fin)⟩
  have hRestrW : restrict w β = u := by
    ext z; constructor
    · intro hz; obtain ⟨hzw, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_union.mp hzw with h1 | h2
      · rcases ZFSet.mem_union.mp h1 with hzu | hz1
        · exact hzu
        · exact (hNotβ hz1 hγβ).elim
      · exact (hNotβ h2 hγβ).elim
    · intro hzu; obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hzu))),
        γ, hγβ, ξ, rfl⟩
  have hLe : ∀ p, p ∈ fsDomain M α → ZFSet.pair u (restrict p β) ∈ lmaIterLe M book β →
      (p \ restrict p β) ⊆ w → ZFSet.pair w p ∈ lmaIterLe M book α := by
    intro p hp hup hSubW
    rw [mem_lmaIterLe_iff hαSub hαM]
    obtain ⟨_, _, hdomu, hCondu⟩ := (mem_lmaIterLe_iff hβSub hβM).mp hup
    have hpFn := ((mem_fsDomain hαM).mp hp).2.2.1
    refine ⟨hwDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγu : γ ∈ dom u := hdomu (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγu
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hγξ)))⟩
      · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        refine mem_dom.mpr ⟨ξ, hSubW (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => ?_⟩)⟩
        obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β
    · by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγu : γ ∈ dom u := hdomu hγrp
        have hγw : γ ∈ dom w := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγu
          exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hγξ)))⟩
        rw [← restrict_restrict_of_subset hγSubβ, hRestrW,
          ← apply_restrict hwFn hγw hγβ, hRestrW, ← apply_restrict hpFn hγ hγβ]
        exact hCondu γ hγrp hGood
      · have hγα : γ ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hp).2 hγ
        have hγ2 : γ ∈ lmaLambda M := hαSub hγα
        have hγM : γ ∈ M := TransitiveModel.trans hω2M hγ2
        have hγSub : γ ⊆ lmaLambda M := fun δ hδ => hω2Ord.isTransitive _ hγ2 hδ
        have hγSubα : γ ⊆ α := fun δ hδ => hαOrd.isTransitive _ hγα hδ
        have hγξ := pair_apply_mem hpFn hγ
        have hAppEq : apply w γ = apply p γ := apply_eq_of_mem hwFn
          (hSubW (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
            obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
            obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β⟩))
        rw [hAppEq]
        have hξ1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 hγξ)).2
        have hwγ : restrict w γ ∈ fsDomain M γ := restrict_mem_fsDomain hαM hγM hγSubα hwDom
        have h0le : ZFSet.pair (restrict w γ) ∅ ∈ lmaIterLe M book γ := by
          rw [mem_lmaIterLe_iff hγSub hγM]
          refine ⟨hwγ, empty_mem_fsDomain hγM, fun _ h => ?_, fun _ h => ?_⟩
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
        exact fsNameMem_of_le (lmaIterLe_preorder_and_restrict (M := M) (book := book) γ
          (ZFSet.mem_insert_of_mem _ hγ2)).2.1 h0le (hGood.1.1 (apply p γ) hξ1)
  exact ⟨hwDom,
    hLe p₁ hp₁ hu₁ (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))),
    hLe p₂ hp₂ hu₂ (fun z hz => ZFSet.mem_union.mpr (Or.inr hz))⟩

/-- Limit-stage subcase where `{ dom p | p ∈ A }` is countable: some fiber `{ p ∈ A | dom p = d }`
is uncountable and embeds in an earlier stage `P_β`. -/
private theorem lmaIter_hasCCC_limit_cntDom {book α A D : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M (lmaIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_lmaLambda.isTransitive _ h hβα))))
    (hAM : A ∈ M) (hUnc : ¬ IsCountableIn M A)
    (hAnti : (lmaIterPoset M book hBookM hBookFunc α hα).IsAntichain A)
    (hDM : D ∈ M) (hMemD : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p) (hDCnt : IsCountableIn M D) :
    False := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hExUnc : ∃ d ∈ D, ¬ IsCountableIn M (ZFSet.sep (fun p => dom p = d) A) := by
    by_contra hAllCnt; push Not at hAllCnt
    let F := ZFSet.sep (fun S => ∃ d ∈ D,
        (∀ p ∈ S, p ∈ A ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
        (∀ p ∈ A, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ S))
      (TransitiveModel.powersetIn M A)
    have hFM : F ∈ M := by
      have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ γ ∈ dom (ρ 0), γ ∈ ρ 1) ∧ ∀ γ ∈ ρ 1, γ ∈ dom (ρ 0)) :=
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
          (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ d ∈ ρ 1,
            (∀ p ∈ ρ 0, p ∈ ρ 2 ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
            (∀ p ∈ ρ 2, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ ρ 0)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and hDomEq)).and
          (PureDelta0.ball 3 (hDomEq.imp (PureDelta0.mem 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hDM
        · exact hAM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem hAM)
    have hMemF : ∀ S, S ∈ F ↔ ∃ d ∈ D, S = ZFSet.sep (fun p => dom p = d) A := by
      intro S; simp only [F, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hAM]
      constructor
      · rintro ⟨_, d, hdD, h1, h2⟩
        refine ⟨d, hdD, ZFSet.ext fun p => ?_⟩
        rw [ZFSet.mem_sep]
        exact ⟨fun hpS => ⟨(h1 p hpS).1, ZFSet.ext fun γ =>
            ⟨fun h => (h1 p hpS).2.1 γ h, fun h => (h1 p hpS).2.2 γ h⟩⟩,
          fun ⟨hpA, hEq⟩ => h2 p hpA ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩
      · rintro ⟨d, hdD, rfl⟩
        have hdM : d ∈ M := TransitiveModel.trans hDM hdD
        have hFibM : ZFSet.sep (fun p => dom p = d) A ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              (∀ γ ∈ dom (ρ 0), γ ∈ ρ 1) ∧ ∀ γ ∈ ρ 1, γ ∈ dom (ρ 0)) :=
            (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
              (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
          have hD1 := hRaw.toDefinable1 (M := M) [d]
            (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hdM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun p _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
            exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩,
              fun hEq => ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩) hAM
        exact ⟨⟨hFibM, ZFSet.sep_subset⟩, d, hdD,
          fun p hp => let ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
            ⟨hpA, fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩,
          fun p hpA ⟨h1, h2⟩ => ZFSet.mem_sep.mpr ⟨hpA, ZFSet.ext fun γ =>
            ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩⟩
    let sur := ZFSet.sep (fun pr => ∃ d ∈ D, ∃ S ∈ F, pr = ZFSet.pair d S ∧
        (∀ p ∈ S, p ∈ A ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
        (∀ p ∈ A, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ S)) (ZFSet.prod D F)
    have hSurM : sur ∈ M := by
      have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ γ ∈ dom (ρ 0), γ ∈ ρ 2) ∧ ∀ γ ∈ ρ 2, γ ∈ dom (ρ 0)) :=
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).and
          (PureDelta0.ball 2 (PureDelta0.mem_dom 0 1))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ d ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair d S ∧
            (∀ p ∈ S, p ∈ ρ 3 ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
            (∀ p ∈ ρ 3, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and hDomEq)).and
           (PureDelta0.ball 5 (hDomEq.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, F, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hDM
        · exact hFM
        · exact hAM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDM hFM)
    have hFCnt : IsCountableIn M F := by
      refine isCountableIn_of_hasSurjectionIn hFM hDM ⟨sur, hSurM,
        ⟨ZFSet.sep_subset, fun d hdD => ?_⟩, fun S hSF => ?_⟩ hDCnt
      · have hSF : ZFSet.sep (fun p => dom p = d) A ∈ F := (hMemF _).mpr ⟨d, hdD, rfl⟩
        refine ⟨ZFSet.sep (fun p => dom p = d) A,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdD, hSF⟩,
            d, hdD, _, hSF, rfl,
            fun p hp => let ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
              ⟨hpA, fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩,
            fun p hpA ⟨h1, h2⟩ => ZFSet.mem_sep.mpr ⟨hpA, ZFSet.ext fun γ =>
              ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        ext p; rw [ZFSet.mem_sep]
        exact ⟨fun hpS => ⟨(h1 p hpS).1, ZFSet.ext fun γ =>
            ⟨fun h => (h1 p hpS).2.1 γ h, fun h => (h1 p hpS).2.2 γ h⟩⟩,
          fun ⟨hpA, hEq⟩ => h2 p hpA ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩
      · obtain ⟨d, hdD, rfl⟩ := (hMemF S).mp hSF
        exact ⟨d, hdD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdD, hSF⟩,
          d, hdD, _, hSF, rfl,
          fun p hp => let ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
            ⟨hpA, fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩,
          fun p hpA ⟨h1, h2⟩ => ZFSet.mem_sep.mpr ⟨hpA, ZFSet.ext fun γ =>
            ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩⟩⟩
    have hASubUF : A ⊆ ZFSet.sUnion F := fun p hpA =>
      ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun q => dom q = dom p) A,
        (hMemF _).mpr ⟨dom p, (hMemD _).mpr ⟨p, hpA, rfl⟩, rfl⟩,
        ZFSet.mem_sep.mpr ⟨hpA, rfl⟩⟩
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.sUnion_mem hFM) hASubUF
      (isCountableIn_sUnion_of_isCountableIn hFM hFCnt fun S hSF => by
        obtain ⟨d, hdD, rfl⟩ := (hMemF S).mp hSF; exact hAllCnt d hdD))
  obtain ⟨d, hdD, hFibUnc⟩ := hExUnc
  obtain ⟨p₀, hp₀A, rfl⟩ := (hMemD d).mp hdD
  have hp₀P := hAnti.1 hp₀A
  obtain ⟨β, hβα, hdomSub⟩ := lma_exists_bound_finite_subset_limit hαOrd hαNe hαLim
    ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hp₀P).2 ((mem_fsDomain hαM).mp hp₀P).2.2.2
  have hβ2 : β ∈ lmaLambda M := hαSub hβα
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
  have hFibM : ZFSet.sep (fun p => dom p = dom p₀) A ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ γ ∈ dom (ρ 0), γ ∈ ρ 1) ∧ ∀ γ ∈ ρ 1, γ ∈ dom (ρ 0)) :=
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
    have hD1 := hRaw.toDefinable1 (M := M) [dom p₀] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ TransitiveModel.trans hDM hdD)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun p _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩,
        fun hEq => ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩) hAM
  have hFibAnti : (lmaIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)).IsAntichain (ZFSet.sep (fun p => dom p = dom p₀) A) := by
    refine ⟨fun p hp => ?_, fun p hp q hq hne ⟨u, huP, hup, huq⟩ => ?_⟩
    · obtain ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
      exact (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr ⟨hAnti.1 hpA, hEq ▸ hdomSub⟩
    · obtain ⟨hpA, hEqP⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨hqA, hEqQ⟩ := ZFSet.mem_sep.mp hq
      have hpβ := (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr ⟨hAnti.1 hpA, hEqP ▸ hdomSub⟩
      have hqβ := (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr ⟨hAnti.1 hqA, hEqQ ▸ hdomSub⟩
      exact hAnti.2 p hpA q hqA hne ⟨u, fsDomain_mono hβM hαM hβSubα huP,
        (lmaIter_le_iff_of_mem hα (ZFSet.mem_insert_of_mem _ hβ2) hβSubα huP hpβ).mpr hup,
        (lmaIter_le_iff_of_mem hα (ZFSet.mem_insert_of_mem _ hβ2) hβSubα huP hqβ).mpr huq⟩
  exact hFibUnc (hIH β hβα _ hFibM hFibAnti)

/-- Limit-stage subcase where `{ dom p | p ∈ A }` is uncountable: apply `delta_system_lemma`
and push the `Δ`-system restrictions down to stage `β < α` above the finite root `r`. -/
private theorem lmaIter_hasCCC_limit_delta {book α A D : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M (lmaIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_lmaLambda.isTransitive _ h hβα))))
    (hAM : A ∈ M) (hAnti : (lmaIterPoset M book hBookM hBookFunc α hα).IsAntichain A)
    (hDM : D ∈ M) (hMemD : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p) (hDUnc : ¬ IsCountableIn M D) :
    False := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hDFin : ∀ d ∈ D, IsFiniteIn M d := fun d hd => by
    obtain ⟨p, hpA, rfl⟩ := (hMemD d).mp hd; exact ((mem_fsDomain hαM).mp (hAnti.1 hpA)).2.2.2
  obtain ⟨B, hBM, hBSubD, hBUnc, r, hrM, hDelta⟩ := delta_system_lemma hDM hDUnc hDFin
  have hTwo : ∃ d₁ ∈ B, ∃ d₂ ∈ B, d₁ ≠ d₂ := by
    by_contra hNo; push Not at hNo
    by_cases hNe : ∃ d₁, d₁ ∈ B
    · obtain ⟨d₁, hd₁⟩ := hNe
      exact hBUnc (isCountableIn_of_subset hBM
        (TransitiveModel.singleton_mem (TransitiveModel.trans hBM hd₁))
        (fun d hd => ZFSet.mem_singleton.mpr (hNo d hd d₁ hd₁))
        (isCountableIn_singleton (TransitiveModel.trans hBM hd₁)))
    · push Not at hNe
      exact hBUnc (isCountableIn_of_subset hBM (TransitiveModel.empty_mem M)
        (fun d hd => (hNe d hd).elim) isCountableIn_empty)
  obtain ⟨d₁, hd₁B, d₂, hd₂B, hdNe⟩ := hTwo
  have hrEq : r = d₁ ∩ d₂ := (hDelta d₁ hd₁B d₂ hd₂B hdNe).symm
  have hd₁Sub : d₁ ⊆ α := by
    obtain ⟨p, hpA, rfl⟩ := (hMemD d₁).mp (hBSubD hd₁B)
    exact ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp (hAnti.1 hpA)).2
  have hrSub : r ⊆ α := fun γ hγ => hd₁Sub (ZFSet.mem_inter.mp (hrEq ▸ hγ)).1
  have hrFin : IsFiniteIn M r := isFiniteIn_of_subset hrM (TransitiveModel.trans hBM hd₁B)
    (fun γ hγ => (ZFSet.mem_inter.mp (hrEq ▸ hγ)).1) (hDFin d₁ (hBSubD hd₁B))
  obtain ⟨β, hβα, hrSubβ⟩ := lma_exists_bound_finite_subset_limit hαOrd hαNe hαLim hrSub hrFin
  have hβ2 : β ∈ lmaLambda M := hαSub hβα
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
  let Pβ := lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAM
  let ch := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ p ∈ A, pr = ZFSet.pair d p ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ p ∈ e ∧
        ((∀ δ ∈ dom p, δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p) ∧
        ∀ η ∈ ξ, ∀ p' ∈ A, ZFSet.pair η p' ∈ e →
          ¬ ((∀ δ ∈ dom p', δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p')) (ZFSet.prod B A)
  have hChM : ch ∈ M := by
    have hDomEq (pIdx dIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ δ ∈ dom (ρ pIdx), δ ∈ ρ dIdx) ∧ ∀ δ ∈ ρ dIdx, δ ∈ dom (ρ pIdx)) :=
      (PureDelta0.ball_dom pIdx (PureDelta0.mem 0 (dIdx + 1))).and
        (PureDelta0.ball dIdx (PureDelta0.mem_dom 0 (pIdx + 1)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair d p ∧
          ∃ ξ ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
            ((∀ δ ∈ dom p, δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p) ∧
            ∀ η ∈ ξ, ∀ p' ∈ ρ 2, ZFSet.pair η p' ∈ ρ 4 →
              ¬ ((∀ δ ∈ dom p', δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p')) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and ((hDomEq 1 2).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 9).imp
            (hDomEq 0 4).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, A, γ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hAM)
  have hChFunc : ZFSet.IsFunc B A ch := by
    refine ⟨ZFSet.sep_subset, fun d hdB => ?_⟩
    let S : Set Ordinal.{u} :=
      { o | ∃ ξ ∈ γ, o = ξ.rank ∧ ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ dom p = d }
    have hSne : S.Nonempty := by
      obtain ⟨p, hpA, hpDom⟩ := (hMemD d).mp (hBSubD hdB)
      obtain ⟨ξ, hξγ, hξp⟩ := heSurj p hpA
      exact ⟨ξ.rank, ξ, hξγ, rfl, p, hpA, hξp, hpDom.symm⟩
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, p₀, hp₀A, hξ₀p₀, hp₀Dom⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ η ∈ ξ₀, ∀ p' ∈ A, ZFSet.pair η p' ∈ e →
        ¬ ((∀ δ ∈ dom p', δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p') := by
      intro η hη p' hp'A hηp' ⟨h1, h2⟩
      have hEq : dom p' = d := ZFSet.ext fun δ => ⟨fun h => h1 δ h, fun h => h2 δ h⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        (show η.rank ∈ S from ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, p', hp'A, hηp', hEq⟩)
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨p₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdB, hp₀A⟩,
      d, hdB, p₀, hp₀A, rfl, ξ₀, hξ₀γ, hξ₀p₀,
      ⟨fun _ h => hp₀Dom ▸ h, fun _ h => hp₀Dom.symm ▸ h⟩, hMin⟩, fun p' hp' => ?_⟩
    obtain ⟨_, _, _, _, hp'A, hpq, ξ', hξ'γ, hξ'p', ⟨h1', h2'⟩, hMin'⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with hlt | rfl | hgt
    · exact (hMin ξ' hlt p' hp'A hξ'p' ⟨h1', h2'⟩).elim
    · exact (isFunction_of_isFunc heFunc).2 ξ' p' p₀ hξ'p' hξ₀p₀
    · exact (hMin' ξ₀ hgt p₀ hp₀A hξ₀p₀ ⟨fun _ h => hp₀Dom ▸ h, fun _ h => hp₀Dom.symm ▸ h⟩).elim
  let proj := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ q ∈ Pβ.P, pr = ZFSet.pair d q ∧
      ∃ p ∈ A, ZFSet.pair d p ∈ ch ∧
        (∀ z ∈ q, z ∈ p ∧ ∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) ∧
        (∀ z ∈ p, (∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) → z ∈ q))
    (ZFSet.prod B Pβ.P)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair d q ∧
          ∃ p ∈ ρ 3, ZFSet.pair d p ∈ ρ 4 ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ δ ∈ ρ 5, ∃ η ∈ ρ 6, z = ZFSet.pair δ η) ∧
            (∀ z ∈ p, (∃ δ ∈ ρ 5, ∃ η ∈ ρ 6, z = ZFSet.pair δ η) → z ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
            (PureDelta0.bex 9 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 0 ((PureDelta0.bex 9 (PureDelta0.bex 11
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, Pβ.P, A, ch, β, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;>
        first | assumption | exact Pβ.P_mem | exact aleph1In_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM Pβ.P_mem)
  have hChDom : ∀ d ∈ B, apply ch d ∈ A ∧ dom (apply ch d) = d := by
    intro d hdB
    have hdp := pair_apply_mem (isFunction_of_isFunc hChFunc)
      ((dom_eq_of_isFunc hChFunc).symm ▸ hdB)
    obtain ⟨_, _, _, _, hpA, hpq, _, _, _, ⟨h1, h2⟩, _⟩ := ZFSet.mem_sep.mp hdp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact ⟨hpA, ZFSet.ext fun δ => ⟨fun h => h1 δ h, fun h => h2 δ h⟩⟩
  have hNoComp : ∀ d₁ ∈ B, ∀ d₂ ∈ B, d₁ ≠ d₂ →
      ¬ Pβ.Compat (restrict (apply ch d₁) β) (restrict (apply ch d₂) β) := by
    intro d₁ hd₁ d₂ hd₂ hne ⟨u, huP, hu₁, hu₂⟩
    obtain ⟨hp₁A, hp₁Dom⟩ := hChDom d₁ hd₁
    obtain ⟨hp₂A, hp₂Dom⟩ := hChDom d₂ hd₂
    obtain ⟨hwDom, hw₁, hw₂⟩ := lmaIter_limit_amalgamate hα hβα (hAnti.1 hp₁A) (hAnti.1 hp₂A)
      (fun δ h1 h2 => hrSubβ (hDelta d₁ hd₁ d₂ hd₂ hne ▸
        ZFSet.mem_inter.mpr ⟨hp₁Dom ▸ h1, hp₂Dom ▸ h2⟩)) huP hu₁ hu₂
    have hpNe : apply ch d₁ ≠ apply ch d₂ := fun hEq => hne (by rw [← hp₁Dom, ← hp₂Dom, hEq])
    exact hAnti.2 _ hp₁A _ hp₂A hpNe ⟨_, hwDom, hw₁, hw₂⟩
  have hProjPair : ∀ d q, ZFSet.pair d q ∈ proj ↔ d ∈ B ∧ q = restrict (apply ch d) β := by
    intro d q; simp only [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, d', hd'B, q', _, hpq, p, hpA, hdp, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hpEq : p = apply ch d := (apply_eq_of_mem (isFunction_of_isFunc hChFunc) hdp).symm
      subst hpEq
      refine ⟨hd'B, ZFSet.ext fun z => ?_⟩
      constructor
      · intro hz; obtain ⟨hzp, δ, hδβ, η, _, rfl⟩ := h1 z hz
        exact mem_restrict.mpr ⟨hzp, δ, hδβ, η, rfl⟩
      · intro hz; obtain ⟨hzp, δ, hδβ, η, rfl⟩ := mem_restrict.mp hz
        exact h2 _ hzp ⟨δ, hδβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp (hAnti.1 hpA)).2.1 hzp)).2, rfl⟩
    · rintro ⟨hdB, rfl⟩
      have hdp := pair_apply_mem (isFunction_of_isFunc hChFunc)
        ((dom_eq_of_isFunc hChFunc).symm ▸ hdB)
      have hpA := (hChDom d hdB).1
      have hqP := restrict_mem_fsDomain hαM hβM hβSubα (hAnti.1 hpA)
      exact ⟨⟨hdB, hqP⟩, d, hdB, _, hqP, rfl, apply ch d, hpA, hdp,
        fun z hz => by
          obtain ⟨hzp, δ, hδβ, η, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, δ, hδβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp (hAnti.1 hpA)).2.1 hzp)).2, rfl⟩,
        fun z hzp ⟨δ, hδβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, δ, hδβ, η, hzeq⟩⟩
  let R := ran proj
  have hRM : R ∈ M := ran_mem hProjM
  have hProjInj : HasInjectionIn M B R := by
    refine ⟨proj, hProjM, ⟨⟨fun pr hpr => by
      obtain ⟨d, _, q, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨((hProjPair d q).mp hpr).1, mem_ran.mpr ⟨d, hpr⟩⟩,
      fun d hdB => ⟨restrict (apply ch d) β, (hProjPair d _).mpr ⟨hdB, rfl⟩,
        fun q' hq' => ((hProjPair d q').mp hq').2⟩⟩, fun d₁ _ d₂ _ q _ h1 h2 => ?_⟩⟩
    obtain ⟨hd₁, rfl⟩ := (hProjPair d₁ q).mp h1
    obtain ⟨hd₂, hEq⟩ := (hProjPair d₂ _).mp h2
    by_contra hne
    have hqP := restrict_mem_fsDomain hαM hβM hβSubα (hAnti.1 (hChDom d₁ hd₁).1)
    exact hNoComp d₁ hd₁ d₂ hd₂ hne ⟨_, hqP, Pβ.le_refl _ hqP, hEq ▸ Pβ.le_refl _ hqP⟩
  have hRAnti : Pβ.IsAntichain R := by
    refine ⟨fun q hq => by
      obtain ⟨d, hdq⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hdq)).2,
      fun q₁ hq₁ q₂ hq₂ hne => ?_⟩
    obtain ⟨d₁, h1⟩ := mem_ran.mp hq₁; obtain ⟨d₂, h2⟩ := mem_ran.mp hq₂
    obtain ⟨hd₁, rfl⟩ := (hProjPair d₁ q₁).mp h1
    obtain ⟨hd₂, rfl⟩ := (hProjPair d₂ q₂).mp h2
    exact hNoComp d₁ hd₁ d₂ hd₂ (fun hEq => hne (hEq ▸ rfl))
  exact hBUnc (isCountableIn_of_hasInjectionIn hBM hRM hProjInj (hIH β hβα R hRM hRAnti))

/-- Limit step of CCC preservation (via `delta_system_lemma`). -/
private theorem lmaIter_hasCCC_limit {book α : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M (lmaIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_lmaLambda.isTransitive _ h hβα)))) :
    HasCCC M (lmaIterPoset M book hBookM hBookFunc α hα) := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  intro A hAM hAnti
  by_contra hUnc
  let D := ZFSet.sep (fun d => ∃ p ∈ A, (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d)
    (TransitiveModel.powersetIn M α)
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, (∀ γ ∈ ρ 0, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [A]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hAM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.powersetIn_mem hαM)
  have hMemD : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p := by
    intro d; simp only [D, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hαM]
    constructor
    · rintro ⟨_, p, hpA, h1, h2⟩
      exact ⟨p, hpA, ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩
    · rintro ⟨p, hpA, rfl⟩
      have hpP := hAnti.1 hpA
      exact ⟨⟨dom_mem (TransitiveModel.trans hAM hpA),
        ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hpP).2⟩,
        p, hpA, fun _ h => h, fun _ h => h⟩
  by_cases hDCnt : IsCountableIn M D
  · exact lmaIter_hasCCC_limit_cntDom hBookM hBookFunc hα hαNe hαLim hIH hAM hUnc hAnti hDM hMemD
      hDCnt
  · exact lmaIter_hasCCC_limit_delta hBookM hBookFunc hα hαNe hαLim hIH hAM hAnti hDM hMemD hDCnt

/-- **Solovay–Tennenbaum CCC Preservation Theorem:** Every stage `α ≤ ω₂^M` of the finite-support
ccc iteration `lmaIterPoset` has the countable chain condition in `M`. -/
theorem lmaIter_hasCCC (M : CTM.{u}) {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book) :
    ∀ (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier)),
      HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc α hα) := by
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => ∀ hγ : γ ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier),
      HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc γ hγ))
    α (fun γ ih hγ => ?_) hα
  have hω2Ord := isOrdinal_lmaLambda (M := M.carrier)
  have hγOrd : ZFSet.IsOrdinal γ := by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  by_cases hZero : γ = ∅
  · subst hZero; exact lmaIter_hasCCC_zero hBookM hBookFunc
  · by_cases hLim : ∀ β ∈ γ, insert β β ∈ γ
    · exact lmaIter_hasCCC_limit hBookM hBookFunc hγ hZero hLim fun β hβ => ih β hβ _
    · push Not at hLim
      obtain ⟨β, hβγ, hInsNot⟩ := hLim
      have hγEq : γ = insert β β := by
        have hβOrd : ZFSet.IsOrdinal β := hγOrd.mem hβγ
        have hInsOrd : ZFSet.IsOrdinal (insert β β) :=
          ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
            ⟨fun x hx y hy => by
              rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact ZFSet.mem_insert_of_mem _ hy
              · exact ZFSet.mem_insert_of_mem _ (hβOrd.isTransitive _ h hy),
             fun x hx => by
              rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact hβOrd
              · exact hβOrd.mem h⟩
        rcases ZFSet.IsOrdinal.mem_trichotomous hInsOrd hγOrd with hlt | heq | hgt
        · exact (hInsNot hlt).elim
        · exact heq.symm
        · rcases ZFSet.mem_insert_iff.mp hgt with hEq | hLt
          · exact (ZFSet.mem_irrefl β (hEq ▸ hβγ)).elim
          · exact (ZFSet.mem_irrefl γ (hγOrd.isTransitive _ hβγ hLt)).elim
      have hβ2 : β ∈ lmaLambda M.carrier := by
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
        · exact hβγ
        · exact hω2Ord.isTransitive _ h hβγ
      subst hγEq
      exact lmaIter_hasCCC_succ M hBookM hBookFunc hβ2 hγ
        (ih β (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ2))


private theorem lmaIter_extend_subset {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) {K K' : Set ZFSet.{u}}
    (_hK : IsGeneric (lmaIterPoset M book hBookM hBookFunc β hβ) K)
    (_hK' : IsGeneric (lmaIterPoset M book hBookM hBookFunc α hα) K')
    (hInter : { p | p ∈ K' ∧ p ∈ fsDomain M β } = K) :
    genericExtension M (lmaIterPoset M book hBookM hBookFunc β hβ).P K ⊆
      genericExtension M (lmaIterPoset M book hBookM hBookFunc α hα).P K' := by
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hNameMono : ∀ (o : Ordinal.{u}) (τ : ZFSet.{u}), τ.rank = o →
      IsName (fsDomain M β) τ → IsName (fsDomain M α) τ := fun o =>
    WellFounded.induction (C := fun o => ∀ τ : ZFSet.{u}, τ.rank = o →
        IsName (fsDomain M β) τ → IsName (fsDomain M α) τ)
      (wellFounded_lt (α := Ordinal.{u})) o (fun o ih τ hr hτ => by
      rw [isName_iff] at hτ ⊢
      intro z hz
      obtain ⟨σ, p, rfl, hpβ, hσ⟩ := hτ z hz
      have hσLt : σ.rank < o := by
        rw [← hr]
        have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := by unfold ZFSet.pair; simp
        exact lt_trans (lt_trans (ZFSet.rank_lt_of_mem h1) (ZFSet.rank_lt_of_mem h2))
          (ZFSet.rank_lt_of_mem hz)
      exact ⟨σ, p, rfl, fsDomain_mono hβM hαM hβSubα hpβ, ih σ.rank hσLt σ rfl hσ⟩)
  intro x ⟨τ, hτM, hτName, hxEq⟩
  exact ⟨τ, hτM, hNameMono τ.rank τ rfl hτName, by rw [val_eq_of_inter_eq hInter hτName, hxEq]⟩

/-- Every `F ∈ lmaNicePreorders M` is supported below some stage `α₂ < ω₂^M`. -/
private theorem lmaNicePreorder_support_bound {F : ZFSet.{u}} (hFN : F ∈ lmaNicePreorders M) :
    ∃ α₂ ∈ lmaLambda M, ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      ∀ t ∈ apply F z, t ∈ fsDomain M α₂ := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hP2M : fsDomain M (lmaLambda M) ∈ M := fsDomain_mem hω2M
  have hFM : F ∈ M := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  -- Step 1: `T := ZFSet.sUnion (ran F) ⊆ P₂` has size `≤ ℵ₁^M`.
  let R := ran F
  have hRM : R ∈ M := ran_mem hFM
  have hRInj : HasInjectionIn M R (aleph1In M) := by
    have hSurj : HasSurjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) R :=
      ⟨F, hFM, ⟨fun pr hpr => by
        obtain ⟨z, hz, S, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hz, mem_ran.mpr ⟨z, hpr⟩⟩, hFFunc.2⟩,
       fun S hSR => let ⟨z, hzS⟩ := mem_ran.mp hSR
        ⟨z, (ZFSet.pair_mem_prod.mp (hFFunc.1 hzS)).1, hzS⟩⟩
    exact hasInjectionIn_trans hRM (TransitiveModel.prod_mem hω1M hω1M) hω1M
      (hasInjectionIn_of_hasSurjectionIn hRM (TransitiveModel.prod_mem hω1M hω1M) hSurj)
      (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  let T := ZFSet.sUnion R
  have hTM : T ∈ M := TransitiveModel.sUnion_mem hRM
  have hTInj : HasInjectionIn M T (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 hRM hRInj fun S hSR => by
      obtain ⟨z, hzS⟩ := mem_ran.mp hSR
      obtain ⟨hSM, _, hSCnt⟩ :=
        (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hzS)).2
      exact hasInjectionIn_trans hSM TransitiveModel.omega_mem hω1M hSCnt
        (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  have hTSub : T ⊆ fsDomain M (lmaLambda M) := fun t ht => by
    obtain ⟨S, hSR, htS⟩ := ZFSet.mem_sUnion.mp ht
    obtain ⟨z, hzS⟩ := mem_ran.mp hSR
    exact ((mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hzS)).2).2.1 htS
  -- Step 2: `D := { dom t | t ∈ T } ⊆ 𝒫^M(ω₂^M)` has size `≤ ℵ₁^M` and every `d ∈ D` is finite.
  let D := ZFSet.sep (fun d => ∃ t ∈ T, (∀ γ ∈ d, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ d)
    (TransitiveModel.powersetIn M (lmaLambda M))
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, (∀ γ ∈ ρ 0, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [T]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.powersetIn_mem hω2M)
  have hMemD : ∀ d, d ∈ D ↔ ∃ t ∈ T, d = dom t := by
    intro d; simp only [D, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hω2M]
    constructor
    · rintro ⟨_, t, htT, h1, h2⟩
      exact ⟨t, htT, ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩
    · rintro ⟨t, htT, rfl⟩
      exact ⟨⟨dom_mem (TransitiveModel.trans hTM htT),
        ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp (hTSub htT)).2⟩,
        t, htT, fun _ h => h, fun _ h => h⟩
  let domMap := ZFSet.sep (fun pr => ∃ t ∈ T, ∃ d ∈ D, pr = ZFSet.pair t d ∧
      (∀ γ ∈ d, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ d) (ZFSet.prod T D)
  have hDomMapM : domMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair t d ∧
          (∀ γ ∈ d, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ d) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
         (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [T, D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hTM hDM)
  have hDInj : HasInjectionIn M D (aleph1In M) := by
    have hSurj : HasSurjectionIn M T D := by
      refine ⟨domMap, hDomMapM, ⟨ZFSet.sep_subset, fun t htT => ?_⟩, fun d hdD => ?_⟩
      · have hdD : dom t ∈ D := (hMemD _).mpr ⟨t, htT, rfl⟩
        refine ⟨dom t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htT, hdD⟩,
          t, htT, dom t, hdD, rfl, fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩
      · obtain ⟨t, htT, rfl⟩ := (hMemD d).mp hdD
        exact ⟨t, htT, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htT, hdD⟩,
          t, htT, dom t, hdD, rfl, fun _ h => h, fun _ h => h⟩⟩
    exact hasInjectionIn_trans hDM hTM hω1M (hasInjectionIn_of_hasSurjectionIn hDM hTM hSurj) hTInj
  -- Step 3: `U := ZFSet.sUnion D ⊆ ω₂^M` has size `≤ ℵ₁^M`, hence is bounded below `α₂ ∈ ω₂^M`!
  let U := ZFSet.sUnion D
  have hUM : U ∈ M := TransitiveModel.sUnion_mem hDM
  have hUSub : U ⊆ lmaLambda M := fun γ hγ => by
    obtain ⟨d, hdD, hγd⟩ := ZFSet.mem_sUnion.mp hγ
    obtain ⟨t, htT, rfl⟩ := (hMemD d).mp hdD
    exact ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp (hTSub htT)).2 hγd
  have hUInj : HasInjectionIn M U (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 hDM hDInj fun d hdD => by
      obtain ⟨t, htT, rfl⟩ := (hMemD d).mp hdD
      have hFin := ((mem_fsDomain hω2M).mp (hTSub htT)).2.2.2
      exact hasInjectionIn_trans (dom_mem (TransitiveModel.trans hTM htT))
        TransitiveModel.omega_mem hω1M
        (isCountableIn_of_isFiniteIn (dom_mem (TransitiveModel.trans hTM htT)) hFin)
        (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  obtain ⟨α₂, hα₂2, hUSubα₂⟩ := lma_exists_bound_of_hasInjectionIn_aleph1 hUM hUSub hUInj
  have hα₂M : α₂ ∈ M := TransitiveModel.trans hω2M hα₂2
  have hα₂Sub : α₂ ⊆ lmaLambda M := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα₂2 hγ
  refine ⟨α₂, hα₂2, fun z hz t ht => ?_⟩
  have hzApp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
  have htT : t ∈ T := ZFSet.mem_sUnion.mpr ⟨apply F z, mem_ran.mpr ⟨z, hzApp⟩, ht⟩
  refine (mem_fsDomain_iff_dom_subset hα₂M hω2M hα₂Sub).mpr ⟨hTSub htT, fun γ hγ => ?_⟩
  exact hUSubα₂ (ZFSet.mem_sUnion.mpr ⟨dom t, (hMemD _).mpr ⟨t, htT, rfl⟩, hγ⟩)

/-- Given an injection `poset.P ↪ ω₁^M`, adjust it by swapping `e₀(poset.one)` and `∅` to get
an injection `e : poset.P ↪ ω₁^M` in `M` with `pair poset.one ∅ ∈ e`. -/
private theorem lmaIter_swap_inj (poset : ForcingPoset M)
    (hQInj : HasInjectionIn M poset.P (aleph1In M)) :
    ∃ e ∈ M, IsInjection poset.P (aleph1In M) e ∧ ZFSet.pair poset.one ∅ ∈ e := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨e₀, he₀M, he₀Inj⟩ := hQInj
  let a₁ := apply e₀ poset.one
  have ha₁1 : a₁ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (he₀Inj.1.1
    (pair_apply_mem (isFunction_of_isFunc he₀Inj.1)
      ((dom_eq_of_isFunc he₀Inj.1).symm ▸ poset.one_mem_P)))).2
  have ha₁M : a₁ ∈ M := TransitiveModel.trans hω1M ha₁1
  let e := ZFSet.sep (fun pr => ∃ p ∈ poset.P, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair p ξ ∧
      ((ZFSet.pair p a₁ ∈ e₀ ∧ ξ = ∅) ∨
       (ZFSet.pair p ∅ ∈ e₀ ∧ ξ = a₁) ∨
       (ZFSet.pair p ξ ∈ e₀ ∧ ξ ≠ a₁ ∧ ξ ≠ ∅))) (ZFSet.prod poset.P (aleph1In M))
  have heM : e ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair p ξ ∧
          ((ZFSet.pair p (ρ 4) ∈ ρ 3 ∧ ξ = ρ 5) ∨
           (ZFSet.pair p (ρ 5) ∈ ρ 3 ∧ ξ = ρ 4) ∨
           (ZFSet.pair p ξ ∈ ρ 3 ∧ ξ ≠ ρ 4 ∧ ξ ≠ ρ 5))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.pair_mem 1 6 5).and (PureDelta0.eq 0 7)).or
         (((PureDelta0.pair_mem 1 7 5).and (PureDelta0.eq 0 6)).or
          ((PureDelta0.pair_mem 1 0 5).and
            ((PureDelta0.eq 0 6).not.and (PureDelta0.eq 0 7).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, aleph1In M, e₀, a₁, ∅] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact poset.P_mem
      · exact hω1M
      · exact he₀M
      · exact ha₁M
      · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem poset.P_mem hω1M)
  refine ⟨e, heM, ⟨⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ ξ _ h1 h2 => ?_⟩,
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨poset.one_mem_P, h01⟩,
      poset.one, poset.one_mem_P, ∅, h01, rfl,
      Or.inl ⟨pair_apply_mem (isFunction_of_isFunc he₀Inj.1)
        ((dom_eq_of_isFunc he₀Inj.1).symm ▸ poset.one_mem_P), rfl⟩⟩⟩
  · obtain ⟨η, hpη, _⟩ := he₀Inj.1.2 p hp
    have hη1 : η ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hpη)).2
    by_cases hA : η = a₁
    · subst hA
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h01⟩,
        p, hp, ∅, h01, rfl, Or.inl ⟨hpη, rfl⟩⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, ⟨_, rfl⟩ | ⟨h0, rfl⟩ | ⟨h', hne, _⟩⟩ := ZFSet.mem_sep.mp hξ'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact (isFunction_of_isFunc he₀Inj.1).2 p a₁ ∅ hpη h0
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact (hne ((isFunction_of_isFunc he₀Inj.1).2 p ξ' a₁ h' hpη)).elim
    · by_cases h0 : η = ∅
      · subst h0
        refine ⟨a₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ha₁1⟩,
          p, hp, a₁, ha₁1, rfl, Or.inr (Or.inl ⟨hpη, rfl⟩)⟩, fun ξ' hξ' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨ha, rfl⟩ | ⟨_, rfl⟩ | ⟨h', _, hne0⟩⟩ := ZFSet.mem_sep.mp hξ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          exact ((isFunction_of_isFunc he₀Inj.1).2 p a₁ ∅ ha hpη).symm
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          exact (hne0 ((isFunction_of_isFunc he₀Inj.1).2 p ξ' ∅ h' hpη)).elim
      · refine ⟨η, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hη1⟩,
          p, hp, η, hη1, rfl, Or.inr (Or.inr ⟨hpη, hA, h0⟩)⟩, fun ξ' hξ' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨ha, _⟩ | ⟨hz, _⟩ | ⟨h', _, _⟩⟩ := ZFSet.mem_sep.mp hξ'
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
          exact (hA ((isFunction_of_isFunc he₀Inj.1).2 p η a₁ hpη ha)).elim
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
          exact (h0 ((isFunction_of_isFunc he₀Inj.1).2 p η ∅ hpη hz)).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          exact (isFunction_of_isFunc he₀Inj.1).2 p ξ' η h' hpη
  · obtain ⟨_, _, _, _, _, hpq1, ⟨h1a, h1e⟩ | ⟨h1z, h1e⟩ | ⟨h1', h1na, h1nz⟩⟩ :=
      ZFSet.mem_sep.mp h1 <;>
      obtain ⟨_, _, _, _, _, hpq2, ⟨h2a, h2e⟩ | ⟨h2z, h2e⟩ | ⟨h2', h2na, h2nz⟩⟩ :=
      ZFSet.mem_sep.mp h2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ a₁ ha₁1 h1a h2a
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hpq2
      have ha0 : a₁ = ∅ := h2e.symm.trans (hEq.symm.trans h1e)
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ∅ h01 (ha0 ▸ h1a) h2z
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h2nz h1e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hpq2
      have ha0 : a₁ = ∅ := h1e.symm.trans (hEq.trans h2e)
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ∅ h01 h1z (ha0 ▸ h2a)
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ∅ h01 h1z h2z
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h2na h1e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h1nz h2e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h1na h2e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ξ (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 h1')).2 h1' h2'

/-- Transfer any ccc forcing poset `poset` of size `≤ ℵ₁^M` and nonempty family `𝒟` of
`≤ ℵ₁^M`-many dense sets to an equivalent ccc preorder `le ⊆ ω₁^M × ω₁^M` with top `∅`, together
with a retraction `π : ω₁^M → poset.P` (`π(∅) = poset.one`) and dense relation `E ⊆ ω₁^M × ω₁^M`. -/
private theorem lmaIter_transfer_poset (poset : ForcingPoset M) (hQCCC : HasCCC M poset)
    (hQInj : HasInjectionIn M poset.P (aleph1In M)) {𝒟 D₀ : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M)
    (hD₀ : D₀ ∈ 𝒟) (h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ (le : ZFSet.{u}) (π : ZFSet.{u}) (E : ZFSet.{u}),
      le ∈ M ∧ le ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ξ ∈ le) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ∅ ∈ le) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ le → ZFSet.pair η ζ ∈ le → ZFSet.pair ξ ζ ∈ le) ∧
      (∀ A ∈ M, A ⊆ aleph1In M →
        (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M,
          ¬ (ZFSet.pair ζ ξ ∈ le ∧ ZFSet.pair ζ η ∈ le)) → IsCountableIn M A) ∧
      π ∈ M ∧ ZFSet.IsFunc (aleph1In M) poset.P π ∧
      apply π ∅ = poset.one ∧
      (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η)) ∧
      E ∈ M ∧ E ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M,
        ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ le) ∧
      (∀ D ∈ 𝒟, ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨e, heM, heInj, heOne⟩ := lmaIter_swap_inj poset hQInj
  -- Build retraction `π : ω₁^M → poset.P` sending `e(p) ↦ p` and `ξ ∉ ran e ↦ poset.one`.
  let π := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ p ∈ poset.P, pr = ZFSet.pair ξ p ∧
      (ZFSet.pair p ξ ∈ e ∨ ((∀ p' ∈ poset.P, ZFSet.pair p' ξ ∉ e) ∧ p = poset.one)))
    (ZFSet.prod (aleph1In M) poset.P)
  have hπM : π ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair ξ p ∧
          (ZFSet.pair p ξ ∈ ρ 3 ∨ ((∀ p' ∈ ρ 2, ZFSet.pair p' ξ ∉ ρ 3) ∧ p = ρ 4))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).or
          ((PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 6).not).and (PureDelta0.eq 0 6)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, e, poset.one] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω1M
      · exact poset.P_mem
      · exact heM
      · exact poset.one_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M poset.P_mem)
  have hπFunc : ZFSet.IsFunc (aleph1In M) poset.P π := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hHit : ∃ p ∈ poset.P, ZFSet.pair p ξ ∈ e
    · obtain ⟨p, hp, hpξ⟩ := hHit
      refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hp⟩,
        ξ, hξ, p, hp, rfl, Or.inl hpξ⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpq, hp'ξ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hp'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; exact heInj.2 p' hp'P p hp ξ hξ hp'ξ hpξ
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNo p hp hpξ).elim
    · have hNo : ∀ p' ∈ poset.P, ZFSet.pair p' ξ ∉ e := fun p' hp' h => hHit ⟨p', hp', h⟩
      refine ⟨poset.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, poset.one_mem_P⟩,
        ξ, hξ, poset.one, poset.one_mem_P, rfl, Or.inr ⟨hNo, rfl⟩⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpq, hp'ξ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hp'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; exact (hNo p' hp'P hp'ξ).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
  have hπe : ∀ p ∈ poset.P, apply π (apply e p) = p := fun p hp => by
    have hpe := pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hp)
    have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hpe)).2
    exact apply_eq_of_mem (isFunction_of_isFunc hπFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hp⟩, _, hξ1, p, hp, rfl, Or.inl hpe⟩)
  have hπ0 : apply π ∅ = poset.one := apply_eq_of_mem (isFunction_of_isFunc hπFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, poset.one_mem_P⟩,
      ∅, h01, poset.one, poset.one_mem_P, rfl, Or.inl heOne⟩)
  -- Pull back `poset.le` along `π` to `le ⊆ ω₁ × ω₁`.
  let le := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, pr = ZFSet.pair ξ η ∧
      ∃ p ∈ poset.P, ∃ q ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair η q ∈ π ∧
        ZFSet.pair p q ∈ poset.le) (ZFSet.prod (aleph1In M) (aleph1In M))
  have hleM : le ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ρ 0 = ZFSet.pair ξ η ∧
          ∃ p ∈ ρ 2, ∃ q ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair η q ∈ ρ 3 ∧
            ZFSet.pair p q ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
          ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 0 8)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, π, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω1M
      · exact poset.P_mem
      · exact hπM
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hω1M)
  have hleIff : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η) := by
    intro ξ hξ η hη
    have hξp := pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)
    have hηq := pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hη)
    simp only [le, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hpq, p, _, q, _, h1, h2, hle⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      rw [apply_eq_of_mem (isFunction_of_isFunc hπFunc) h1,
        apply_eq_of_mem (isFunction_of_isFunc hπFunc) h2]; exact hle
    · intro hle
      exact ⟨⟨hξ, hη⟩, ξ, hξ, η, hη, rfl, apply π ξ, (ZFSet.pair_mem_prod.mp (hπFunc.1 hξp)).2,
        apply π η, (ZFSet.pair_mem_prod.mp (hπFunc.1 hηq)).2, hξp, hηq, hle⟩
  -- Enumerate `𝒟` by `d : ω₁^M ↠ 𝒟` and build `E := { (γ, ξ) | apply π ξ ∈ apply d γ }`.
  obtain ⟨d, hdM, hdFunc, hdSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒟M hω1M hD₀ h𝒟Inj
  let E := ZFSet.sep (fun pr => ∃ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair γ ξ ∧
      ∃ D ∈ 𝒟, ZFSet.pair γ D ∈ d ∧ ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ p ∈ D)
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ ξ ∈ ρ 1, ρ 0 = ZFSet.pair γ ξ ∧
          ∃ D ∈ ρ 2, ZFSet.pair γ D ∈ ρ 3 ∧ ∃ p ∈ ρ 4, ZFSet.pair ξ p ∈ ρ 5 ∧ p ∈ D) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 9).and (PureDelta0.mem 0 1)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, 𝒟, d, poset.P, π] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact h𝒟M
      · exact hdM
      · exact poset.P_mem
      · exact hπM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hω1M)
  refine ⟨le, π, E, hleM, ZFSet.sep_subset,
    fun ξ hξ => (hleIff ξ hξ ξ hξ).mpr (poset.le_refl _ (ZFSet.pair_mem_prod.mp
      (hπFunc.1 (pair_apply_mem (isFunction_of_isFunc hπFunc)
        ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)))).2),
    fun ξ hξ => (hleIff ξ hξ ∅ h01).mpr (hπ0 ▸ poset.le_one _ (ZFSet.pair_mem_prod.mp
      (hπFunc.1 (pair_apply_mem (isFunction_of_isFunc hπFunc)
        ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)))).2),
    fun ξ η ζ h1 h2 => by
      have hξ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
      have hη := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
      have hζ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).2
      exact (hleIff ξ hξ ζ hζ).mpr
        (poset.le_trans ((hleIff ξ hξ η hη).mp h1) ((hleIff η hη ζ hζ).mp h2)),
    fun A hAM hASub hAAnti => ?_, hπM, hπFunc, hπ0, hleIff, hEM, ZFSet.sep_subset,
    fun γ hγ ξ hξ => ?_, fun D hD𝒟 => ?_⟩
  · -- CCC of `le`: `π ↾ A` injects `A` into a `poset`-antichain `ran (restrict π A)`.
    let rπ := restrict π A
    have hrπM : rπ ∈ M := restrict_mem hπM hAM
    let B := ran rπ
    have hBM : B ∈ M := ran_mem hrπM
    have hBAnti : poset.IsAntichain B := by
      refine ⟨fun p hp => by
        obtain ⟨ξ, hξp⟩ := mem_ran.mp hp
        exact (ZFSet.pair_mem_prod.mp (hπFunc.1 (mem_restrict.mp hξp).1)).2,
        fun p₁ hp₁ p₂ hp₂ hne ⟨r, hrP, hr1, hr2⟩ => ?_⟩
      obtain ⟨ξ₁, h1⟩ := mem_ran.mp hp₁; obtain ⟨ξ₂, h2⟩ := mem_ran.mp hp₂
      have hξ₁A : ξ₁ ∈ A := let ⟨_, ξ', hξ'A, _, hEq⟩ := mem_restrict.mp h1
        (ZFSet.pair_inj.mp hEq).1 ▸ hξ'A
      have hξ₂A : ξ₂ ∈ A := let ⟨_, ξ', hξ'A, _, hEq⟩ := mem_restrict.mp h2
        (ZFSet.pair_inj.mp hEq).1 ▸ hξ'A
      have hp₁Eq : p₁ = apply π ξ₁ :=
        (apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h1).1).symm
      have hp₂Eq : p₂ = apply π ξ₂ :=
        (apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h2).1).symm
      have hξNe : ξ₁ ≠ ξ₂ := fun hEq => hne (by rw [hp₁Eq, hp₂Eq, hEq])
      have hζ1 : apply e r ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (heInj.1.1
        (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hrP)))).2
      exact hAAnti ξ₁ hξ₁A ξ₂ hξ₂A hξNe (apply e r) hζ1
        ⟨(hleIff _ hζ1 ξ₁ (hASub hξ₁A)).mpr (by rw [hπe r hrP, ← hp₁Eq]; exact hr1),
         (hleIff _ hζ1 ξ₂ (hASub hξ₂A)).mpr (by rw [hπe r hrP, ← hp₂Eq]; exact hr2)⟩
    have hrπInj : HasInjectionIn M A B := ⟨rπ, hrπM, ⟨fun pr hpr => by
        obtain ⟨_, ξ, hξA, p, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hξA, mem_ran.mpr ⟨ξ, hpr⟩⟩,
        fun ξ hξA => let ⟨p, hξp, hu⟩ := hπFunc.2 ξ (hASub hξA)
          ⟨p, mem_restrict.mpr ⟨hξp, ξ, hξA, p, rfl⟩, fun p' hp' => hu p' (mem_restrict.mp hp').1⟩⟩,
      fun ξ₁ hξ₁ ξ₂ hξ₂ p _ h1 h2 => by
        by_contra hne
        have hp1 := apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h1).1
        have hp2 := apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h2).1
        have hpP : p ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1 (mem_restrict.mp h1).1)).2
        exact hAAnti ξ₁ hξ₁ ξ₂ hξ₂ hne ξ₁ (hASub hξ₁)
          ⟨(hleIff ξ₁ (hASub hξ₁) ξ₁ (hASub hξ₁)).mpr (hp1 ▸ poset.le_refl p hpP),
           (hleIff ξ₁ (hASub hξ₁) ξ₂ (hASub hξ₂)).mpr (hp1 ▸ hp2 ▸ poset.le_refl p hpP)⟩⟩
    exact isCountableIn_of_hasInjectionIn hAM hBM hrπInj (hQCCC B hBM hBAnti)
  · obtain ⟨D, hγD, _⟩ := hdFunc.2 γ hγ
    have hD𝒟 : D ∈ 𝒟 := (ZFSet.pair_mem_prod.mp (hdFunc.1 hγD)).2
    have hpP : apply π ξ ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1
      (pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)))).2
    obtain ⟨q, hqD, hqp⟩ := h𝒟Dense D hD𝒟 (apply π ξ) hpP
    have hqP : q ∈ poset.P := hqp.mem_left
    have hη1 : apply e q ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (heInj.1.1
      (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hqP)))).2
    have hPair : ZFSet.pair (apply e q) q ∈ π := by
      have hApp := pair_apply_mem (isFunction_of_isFunc hπFunc)
        ((dom_eq_of_isFunc hπFunc).symm ▸ hη1)
      rw [hπe q hqP] at hApp; exact hApp
    refine ⟨apply e q, hη1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hη1⟩,
      γ, hγ, apply e q, hη1, rfl, D, hD𝒟, hγD, q, hqP, hPair, hqD⟩,
      (hleIff _ hη1 ξ hξ).mpr (by rw [hπe q hqP]; exact hqp)⟩
  · obtain ⟨γ, hγ1, hγD⟩ := hdSurj D hD𝒟
    refine ⟨γ, hγ1, fun ξ hξ hE => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, D', _, hγD', p, _, hξp, hpD'⟩ := ZFSet.mem_sep.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rw [apply_eq_of_mem (isFunction_of_isFunc hπFunc) hξp,
      ← (isFunction_of_isFunc hdFunc).2 γ D' D hγD' hγD]
    exact hpD'

/-- Pure `Δ₀` witness for `FSNameMem` on `P₂` (env: `0=p, 1=ξ, 2=η, 3=P₂, 4=le₂, 5=F`). -/
private theorem pureDelta0_lmaNameMem_P2 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 3, ZFSet.pair q (ρ 0) ∈ ρ 4 →
        ∃ r ∈ ρ 3, ZFSet.pair r q ∈ ρ 4 ∧
          ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) S ∈ ρ 5 ∧
            ∃ t ∈ S, t ∈ ρ 3 ∧ ZFSet.pair r t ∈ ρ 4) := by
  have hPM (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [hu, hw] at huw; exact huw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  exact PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 6).and
      (PureDelta0.bex_ran 7 ((hPM 4 5 0 8).and
        (PureDelta0.bex 0 ((PureDelta0.mem 0 7).and (PureDelta0.pair_mem 2 0 8))))))))

/-- Pure `Δ₀` witness for `FSInA` on `P₂` (env: `0=p, 1=ξ, 2=g, 3=P₂, 4=le₂`). -/
private theorem pureDelta0_lmaInA_P2 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 3, ZFSet.pair q (ρ 0) ∈ ρ 4 →
        ∃ r ∈ ρ 3, ZFSet.pair r q ∈ ρ 4 ∧
          ∃ S ∈ ran (ρ 2), ZFSet.pair (ρ 1) S ∈ ρ 2 ∧
            ∃ t ∈ S, t ∈ ρ 3 ∧ ZFSet.pair r t ∈ ρ 4) :=
  PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 6).and
      (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 4 0 5).and
        (PureDelta0.bex 0 ((PureDelta0.mem 0 7).and (PureDelta0.pair_mem 2 0 8))))))))

/-- Helper: finds a condition `p_pre ∈ G` forcing `F` to be a preorder on `ω₁^M` with top `∅`. -/
private theorem lmaIter_condition_preorder (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F ∈ lmaNicePreorders M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hReflG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈
      fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTopG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈
      fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTransG : ∀ ξ η ζ,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair η ζ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair ξ ζ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G)) :
    ∃ p_pre ∈ G,
      ∀ (H : Set ZFSet.{u}),
        IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) H → p_pre ∈ H →
        let RH := fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
          (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) H)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hFM : F ∈ M.carrier := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem P₂.P P₂.le F p ξ η ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
            ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
         t, ht, htP, hrt⟩,
       fun ⟨S, _, hFS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht, htP, hrt⟩⟩
  let PreAt (p : ZFSet.{u}) : Prop :=
    (∀ ξ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F p ξ ξ) ∧
    (∀ ξ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F p ξ ∅) ∧
    (∀ q ∈ P₂.P, P₂.Le q p → ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      ∀ ζ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F q ξ η →
        FSNameMem P₂.P P₂.le F q η ζ → FSNameMem P₂.P P₂.le F q ξ ζ)
  let Dpre := ZFSet.sep (fun p => PreAt p ∨
      (∃ ξ ∈ aleph1In M.carrier, (∀ r ∈ P₂.P, P₂.Le r p → ¬ FSNameMem P₂.P P₂.le F r ξ ξ) ∨
        (∀ r ∈ P₂.P, P₂.Le r p → ¬ FSNameMem P₂.P P₂.le F r ξ ∅)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ∃ ζ ∈ aleph1In M.carrier,
        FSNameMem P₂.P P₂.le F p ξ η ∧ FSNameMem P₂.P P₂.le F p η ζ ∧
        ∀ r ∈ P₂.P, P₂.Le r p → ¬ FSNameMem P₂.P P₂.le F r ξ ζ)) P₂.P
  have hDpreM : Dpre ∈ M.carrier := by
    let m (pI ξI ηI d : ℕ) : ℕ → ℕ
      | 0 => pI | 1 => ξI | 2 => ηI | 3 => 2 + d | 4 => 3 + d | _ => 4 + d
    have hGood : PureDelta0 _ :=
      (PureDelta0.ball 1 (pureDelta0_lmaNameMem_P2.reindex (m 1 0 0 1))).and
      ((PureDelta0.ball 1 (pureDelta0_lmaNameMem_P2.reindex (m 1 0 6 1))).and
       (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp
         (PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 4
           ((pureDelta0_lmaNameMem_P2.reindex (m 3 2 1 4)).imp
            ((pureDelta0_lmaNameMem_P2.reindex (m 3 1 0 4)).imp
              (pureDelta0_lmaNameMem_P2.reindex (m 3 2 0 4))))))))))
    have hBad1 : PureDelta0 _ :=
      PureDelta0.bex 1 ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
        (pureDelta0_lmaNameMem_P2.reindex (m 0 1 1 2)).not)).or
        (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
          (pureDelta0_lmaNameMem_P2.reindex (m 0 1 7 2)).not)))
    have hBad2 : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3
        ((pureDelta0_lmaNameMem_P2.reindex (m 3 2 1 3)).and
         ((pureDelta0_lmaNameMem_P2.reindex (m 3 1 0 3)).and
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 4 7).imp
            (pureDelta0_lmaNameMem_P2.reindex (m 0 3 1 4)).not))))))
    have hD1 := (hGood.or (hBad1.or hBad2)).toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, P₂.P, P₂.le, F, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hω1M
        · exact hP2M
        · exact P₂.le_mem
        · exact hFM
        · exact TransitiveModel.empty_mem M.carrier)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, PreAt, ForcingPoset.Le]
      refine or_congr (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
        (hMemIff (ρ 0) ξ ξ hξ hξ).symm)
        (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
          (hMemIff (ρ 0) ξ ∅ hξ h01).symm)
          (forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun ξ => imp_congr_right fun hξ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            forall_congr' fun ζ => imp_congr_right fun hζ =>
            imp_congr (hMemIff q ξ η hξ hη).symm
              (imp_congr (hMemIff q η ζ hη hζ).symm (hMemIff q ξ ζ hξ hζ).symm))))
        (or_congr (exists_congr fun ξ => and_congr_right fun hξ =>
          or_congr (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
            not_congr (hMemIff r ξ ξ hξ hξ).symm)
            (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
              not_congr (hMemIff r ξ ∅ hξ h01).symm))
          (exists_congr fun ξ => and_congr_right fun hξ =>
            exists_congr fun η => and_congr_right fun hη =>
            exists_congr fun ζ => and_congr_right fun hζ =>
            and_congr (hMemIff (ρ 0) ξ η hξ hη).symm (and_congr (hMemIff (ρ 0) η ζ hη hζ).symm
              (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
                not_congr (hMemIff r ξ ζ hξ hζ).symm))))) P₂.P_mem
  have hDpreDense : P₂.IsDense Dpre := by
    intro w hw
    by_cases hP : PreAt w
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl hP⟩, P₂.le_refl w hw⟩
    · simp only [PreAt, not_and_or, not_forall] at hP
      rcases hP with ⟨ξ, hξ, hNot⟩ | ⟨ξ, hξ, hNot⟩ |
          ⟨q, hqP, hqw, ξ, hξ, η, hη, ζ, hζ, h1, h2, hNot⟩
      · simp only [FSNameMem, not_forall, not_exists, not_and] at hNot
        obtain ⟨q, hqP, hqw, hNo⟩ := hNot
        refine ⟨q, ZFSet.mem_sep.mpr
          ⟨hqP, Or.inr (Or.inl ⟨ξ, hξ, Or.inl fun r hrP hrq hMem => ?_⟩)⟩, hqw⟩
        obtain ⟨r', hr'P, hr'r, t, htF, htP, hr't⟩ := hMem r hrP (P₂.le_refl r hrP)
        exact hNo r' hr'P (P₂.le_trans hr'r hrq) t htF htP hr't
      · simp only [FSNameMem, not_forall, not_exists, not_and] at hNot
        obtain ⟨q, hqP, hqw, hNo⟩ := hNot
        refine ⟨q, ZFSet.mem_sep.mpr
          ⟨hqP, Or.inr (Or.inl ⟨ξ, hξ, Or.inr fun r hrP hrq hMem => ?_⟩)⟩, hqw⟩
        obtain ⟨r', hr'P, hr'r, t, htF, htP, hr't⟩ := hMem r hrP (P₂.le_refl r hrP)
        exact hNo r' hr'P (P₂.le_trans hr'r hrq) t htF htP hr't
      · simp only [FSNameMem, not_forall, not_exists, not_and] at hNot
        obtain ⟨q', hq'P, hq'q, hNo⟩ := hNot
        refine ⟨q', ZFSet.mem_sep.mpr ⟨hq'P, Or.inr (Or.inr ⟨ξ, hξ, η, hη, ζ, hζ,
          fsNameMem_of_le (fun _ _ _ h1' h2' => P₂.le_trans h1' h2') hq'q h1,
          fsNameMem_of_le (fun _ _ _ h1' h2' => P₂.le_trans h1' h2') hq'q h2,
          fun r hrP hrq' hMem => ?_⟩)⟩, P₂.le_trans hq'q hqw⟩
        obtain ⟨r', hr'P, hr'r, t, htF, htP, hr't⟩ := hMem r hrP (P₂.le_refl r hrP)
        exact hNo r' hr'P (P₂.le_trans hr'r hrq') t htF htP hr't
  obtain ⟨p_pre, hpPreG, hpPreD⟩ := hG.meets_dense Dpre hDpreM hDpreDense
  have hpPreP : p_pre ∈ P₂.P := hG.toIsFilter.subset hpPreG
  have hPreAt : PreAt p_pre := by
    rcases (ZFSet.mem_sep.mp hpPreD).2 with hOk | ⟨ξ, hξ, hNo | hNo⟩ |
        ⟨ξ, hξ, η, hη, ζ, hζ, h1, h2, hNo⟩
    · exact hOk
    · obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp (hReflG ξ hξ)
      have htK := (mem_genericSet hG.toIsFilter.subset).mp htG
      obtain ⟨r, hrG, hrp, hrt⟩ := hG.toIsFilter.directed hpPreG htK
      exact (hNo r (hG.toIsFilter.subset hrG) hrp (fun w hw hwr =>
        ⟨w, hw, P₂.le_refl w hw, t, htF, hG.toIsFilter.subset htK, P₂.le_trans hwr hrt⟩)).elim
    · obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp (hTopG ξ hξ)
      have htK := (mem_genericSet hG.toIsFilter.subset).mp htG
      obtain ⟨r, hrG, hrp, hrt⟩ := hG.toIsFilter.directed hpPreG htK
      exact (hNo r (hG.toIsFilter.subset hrG) hrp (fun w hw hwr =>
        ⟨w, hw, P₂.le_refl w hw, t, htF, hG.toIsFilter.subset htK, P₂.le_trans hwr hrt⟩)).elim
    · have h1G := (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hξ hη).mp
        h1 G hG hpPreG
      have h2G := (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hη hζ).mp
        h2 G hG hpPreG
      obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp (hTransG ξ η ζ h1G h2G)
      have htK := (mem_genericSet hG.toIsFilter.subset).mp htG
      obtain ⟨r, hrG, hrp, hrt⟩ := hG.toIsFilter.directed hpPreG htK
      exact (hNo r (hG.toIsFilter.subset hrG) hrp (fun w hw hwr =>
        ⟨w, hw, P₂.le_refl w hw, t, htF, hG.toIsFilter.subset htK, P₂.le_trans hwr hrt⟩)).elim
  refine ⟨p_pre, hpPreG, fun H hH hpPreH =>
    ⟨fun ξ hξ => (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hξ hξ).mp
        (hPreAt.1 ξ hξ) H hH hpPreH,
     fun ξ hξ => (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hξ h01).mp
        (hPreAt.2.1 ξ hξ) H hH hpPreH, fun ξ η ζ h1 h2 => ?_⟩⟩
  obtain ⟨hξ, hη, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp h1
  obtain ⟨_, hζ, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp h2
  have ht₁H := (mem_genericSet hH.toIsFilter.subset).mp ht₁G
  have ht₂H := (mem_genericSet hH.toIsFilter.subset).mp ht₂G
  obtain ⟨u, huH, hup, hut₁⟩ := hH.toIsFilter.directed hpPreH ht₁H
  obtain ⟨q, hqH, hqu, hqt₂⟩ := hH.toIsFilter.directed huH ht₂H
  exact (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN
    (hH.toIsFilter.subset hqH) hξ hζ).mp
    (hPreAt.2.2 q (hH.toIsFilter.subset hqH) (P₂.le_trans hqu hup) ξ hξ η hη ζ hζ
      (fun w hw hwq => ⟨w, hw, P₂.le_refl w hw, t₁, ht₁F, hH.toIsFilter.subset ht₁H,
        P₂.le_trans hwq (P₂.le_trans hqu hut₁)⟩)
      (fun w hw hwq => ⟨w, hw, P₂.le_refl w hw, t₂, ht₂F, hH.toIsFilter.subset ht₂H,
        P₂.le_trans hwq hqt₂⟩)) H hH hqH

/-- Helper: definability of the ccc-deciding dense set `Dccc` in `M`. -/
private theorem lmaIter_dccc_mem (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F ∈ lmaNicePreorders M.carrier) :
    let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
    let C1 (g p : ZFSet.{u}) : Prop :=
      ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, P₂.Le q p →
        ∃ r ∈ P₂.P, P₂.Le r q ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ
    let C2 (g p : ZFSet.{u}) : Prop :=
      ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
        ∀ q ∈ P₂.P, P₂.Le q p → FSInA P₂.P P₂.le g q ξ → FSInA P₂.P P₂.le g q η →
          ∀ r ∈ P₂.P, P₂.Le r q → ∀ ζ ∈ aleph1In M.carrier,
            ¬ (FSNameMem P₂.P P₂.le F r ζ ξ ∧ FSNameMem P₂.P P₂.le F r ζ η)
    ZFSet.sep (fun p =>
      (∀ g ∈ lmaCntFuns M.carrier, ∀ q ∈ P₂.P, P₂.Le q p → ¬ (C1 g q ∧ C2 g q)) ∨
      (∃ g ∈ lmaCntFuns M.carrier, C1 g p ∧ C2 g p)) P₂.P ∈ M.carrier := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hFM : F ∈ M.carrier := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem P₂.P P₂.le F p ξ η ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
            ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
         t, ht, htP, hrt⟩,
       fun ⟨S, _, hFS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht, htP, hrt⟩⟩
  have hInAIff : ∀ g ∈ lmaCntFuns M.carrier, ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA P₂.P P₂.le g p ξ ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro g hg p ξ hξ
    have hgFunc := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    simp only [FSInA]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, hrt⟩,
       fun ⟨S, _, hgS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hgFunc).2 _ S _ hgS hgapp) ▸ ht, htP, hrt⟩⟩
  let inA (pI ξI gI d : ℕ) : ℕ → ℕ
    | 0 => pI | 1 => ξI | 2 => gI | 3 => 2 + d | _ => 3 + d
  let memF (pI ξI ηI d : ℕ) : ℕ → ℕ
    | 0 => pI | 1 => ξI | 2 => ηI | 3 => 2 + d | 4 => 3 + d | _ => 4 + d
  have hC1 (gI pI d : ℕ) : PureDelta0 _ :=
    PureDelta0.ball (1 + d) (PureDelta0.ball (3 + d) ((PureDelta0.pair_mem 0 (pI + 2) (5 + d)).imp
      (PureDelta0.bex (4 + d) ((PureDelta0.pair_mem 0 1 (6 + d)).and
        (PureDelta0.bex (4 + d) ((PureDelta0.mem 3 0).and
          (pureDelta0_lmaInA_P2.reindex (inA 1 0 (gI + 4) (d + 4)))))))))
  have hC2 (gI pI d : ℕ) : PureDelta0 _ :=
    PureDelta0.ball (1 + d) (PureDelta0.ball (2 + d) ((PureDelta0.eq 1 0).not.imp
      (PureDelta0.ball (4 + d) ((PureDelta0.pair_mem 0 (pI + 3) (6 + d)).imp
        ((pureDelta0_lmaInA_P2.reindex (inA 0 2 (gI + 3) (d + 3))).imp
         ((pureDelta0_lmaInA_P2.reindex (inA 0 1 (gI + 3) (d + 3))).imp
          (PureDelta0.ball (5 + d) ((PureDelta0.pair_mem 0 1 (7 + d)).imp
            (PureDelta0.ball (5 + d) (((pureDelta0_lmaNameMem_P2.reindex (memF 1 0 4 (d + 5))).and
              (pureDelta0_lmaNameMem_P2.reindex (memF 1 0 3 (d + 5)))).not))))))))))
  have hBr1 : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
      ((hC1 1 0 2).and (hC2 1 0 2)).not))
  have hBr2 : PureDelta0 _ := PureDelta0.bex 5 ((hC1 0 1 1).and (hC2 0 1 1))
  have hD1 := (hBr1.or hBr2).toDefinable1 (M := M.carrier)
    [aleph1In M.carrier, P₂.P, P₂.le, F, lmaCntFuns M.carrier] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact hP2M
      · exact P₂.le_mem
      · exact hFM
      · exact lmaCntFuns_mem)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    have hC1Iff (g : ZFSet.{u}) (hg : g ∈ lmaCntFuns M.carrier) (p : ZFSet.{u}) :
        (∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le →
          ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧
            ∀ q' ∈ P₂.P, ZFSet.pair q' r ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
              ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) ↔
        ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le →
          ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧
            FSInA P₂.P P₂.le g r ξ :=
      forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q =>
      imp_congr_right fun _ => imp_congr_right fun _ => exists_congr fun r =>
      and_congr_right fun _ => and_congr_right fun _ => exists_congr fun ξ =>
      and_congr_right fun hξ => and_congr_right fun _ => (hInAIff g hg r ξ hξ).symm
    have hC2Iff (g : ZFSet.{u}) (hg : g ∈ lmaCntFuns M.carrier) (p : ZFSet.{u}) :
        (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
          ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le →
            (∀ q' ∈ P₂.P, ZFSet.pair q' q ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
              ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) →
            (∀ q' ∈ P₂.P, ZFSet.pair q' q ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
              ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) →
            ∀ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le → ∀ ζ ∈ aleph1In M.carrier,
              ¬ ((∀ q' ∈ P₂.P, ZFSet.pair q' r ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
                    ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ F ∧
                      ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) ∧
                 (∀ q' ∈ P₂.P, ZFSet.pair q' r ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
                    ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ η) S ∈ F ∧
                      ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le))) ↔
        ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
          ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → FSInA P₂.P P₂.le g q ξ → FSInA P₂.P P₂.le g q η →
            ∀ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le → ∀ ζ ∈ aleph1In M.carrier,
              ¬ (FSNameMem P₂.P P₂.le F r ζ ξ ∧ FSNameMem P₂.P P₂.le F r ζ η) :=
      forall_congr' fun ξ => imp_congr_right fun hξ => forall_congr' fun η =>
      imp_congr_right fun hη => imp_congr_right fun _ => forall_congr' fun q =>
      imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr (hInAIff g hg q ξ hξ).symm (imp_congr (hInAIff g hg q η hη).symm
        (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ζ => imp_congr_right fun hζ =>
          not_congr (and_congr (hMemIff r ζ ξ hζ hξ).symm (hMemIff r ζ η hζ hη).symm)))
    exact or_congr (forall_congr' fun g => imp_congr_right fun hg =>
      forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
        not_congr (and_congr (hC1Iff g hg q) (hC2Iff g hg q)))
      (exists_congr fun g => and_congr_right fun hg =>
        and_congr (hC1Iff g hg (ρ 0)) (hC2Iff g hg (ρ 0)))) P₂.P_mem

/-- Helper: `Dγ := { r ∈ P₂ | (∃ ξ > γ, FSInA g r ξ) ∨ r ⊥ p₁ }` lies in `M`. -/
private theorem lmaIter_dgamma_mem (M : CTM.{u}) {book g γ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hg : g ∈ lmaCntFuns M.carrier) (hγ1 : γ ∈ aleph1In M.carrier)
    (hp₁P : p₁ ∈ fsDomain M.carrier (lmaLambda M.carrier)) :
    let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)
    ZFSet.sep (fun r => (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ) ∨
      (∀ u ∈ P₂.P, ¬ (P₂.Le u r ∧ P₂.Le u p₁))) P₂.P ∈ M.carrier := by
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
    (ZFSet.mem_insert _ _)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hgFunc := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA P₂.P P₂.le g p ξ ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    simp only [FSInA]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, hrt⟩,
       fun ⟨S, _, hgS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hgFunc).2 _ S _ hgS hgapp) ▸ ht, htP, hrt⟩⟩
  let inA : ℕ → ℕ | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | _ => 5
  have hRaw : PureDelta0 _ :=
    (PureDelta0.bex 1 ((PureDelta0.mem 6 0).and (pureDelta0_lmaInA_P2.reindex inA))).or
    (PureDelta0.ball 3 (((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 7 5)).not))
  have hD1 := hRaw.toDefinable1 (M := M.carrier)
    [aleph1In M.carrier, g, P₂.P, P₂.le, γ, p₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact TransitiveModel.trans lmaCntFuns_mem hg
      · exact hP2M
      · exact P₂.le_mem
      · exact TransitiveModel.trans hω1M hγ1
      · exact TransitiveModel.trans hP2M hp₁P)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    exact or_congr (exists_congr fun ξ => and_congr_right fun hξ =>
      and_congr_right fun _ => (hInAIff (ρ 0) ξ hξ).symm) Iff.rfl) P₂.P_mem

/-- Helper: finds a condition `p₁ ∈ G` forcing `F` to satisfy ccc in every `M`-generic `H ∋ p₁`. -/
private theorem lmaIter_condition_ccc (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F ∈ lmaNicePreorders M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hCCCG : ∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier,
      A ⊆ aleph1In M.carrier →
      (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
        ¬ (ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
              hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) ∧
           ZFSet.pair ζ η ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
              hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))) →
      IsCountableIn (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier A) :
    ∃ p₁ ∈ G,
      ∀ (H : Set ZFSet.{u})
        (hH : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) H), p₁ ∈ H →
        let RH := fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
          (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) H)
        ∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier,
          A ⊆ aleph1In M.carrier →
          (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
            ¬ (ZFSet.pair ζ ξ ∈ RH ∧ ZFSet.pair ζ η ∈ RH)) →
          IsCountableIn (M.extend
            (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier A := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := lmaIter_hasCCC M hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  let C1 (g p : ZFSet.{u}) : Prop :=
    ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, P₂.Le q p →
      ∃ r ∈ P₂.P, P₂.Le r q ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ
  let C2 (g p : ZFSet.{u}) : Prop :=
    ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
      ∀ q ∈ P₂.P, P₂.Le q p → FSInA P₂.P P₂.le g q ξ → FSInA P₂.P P₂.le g q η →
        ∀ r ∈ P₂.P, P₂.Le r q → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (FSNameMem P₂.P P₂.le F r ζ ξ ∧ FSNameMem P₂.P P₂.le F r ζ η)
  let Dccc := ZFSet.sep (fun p =>
      (∀ g ∈ lmaCntFuns M.carrier, ∀ q ∈ P₂.P, P₂.Le q p → ¬ (C1 g q ∧ C2 g q)) ∨
      (∃ g ∈ lmaCntFuns M.carrier, C1 g p ∧ C2 g p)) P₂.P
  have hDcccM : Dccc ∈ M.carrier := lmaIter_dccc_mem M hBookM hBookFunc hFN
  have hDcccDense : P₂.IsDense Dccc := by
    intro w hw
    by_cases hBad : ∃ g ∈ lmaCntFuns M.carrier, ∃ q ∈ P₂.P, P₂.Le q w ∧ C1 g q ∧ C2 g q
    · obtain ⟨g, hg, q, hqP, hqw, h1, h2⟩ := hBad
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨g, hg, h1, h2⟩⟩, hqw⟩
    · push Not at hBad
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl fun g hg q hqP hqw ⟨h1, h2⟩ =>
        hBad g hg q hqP hqw h1 h2⟩, P₂.le_refl w hw⟩
  obtain ⟨p₁, hp₁G, hp₁D⟩ := hG.meets_dense Dccc hDcccM hDcccDense
  have hp₁P : p₁ ∈ P₂.P := hG.toIsFilter.subset hp₁G
  have hp₁Ok : ∀ g ∈ lmaCntFuns M.carrier, ∀ q ∈ P₂.P, P₂.Le q p₁ → ¬ (C1 g q ∧ C2 g q) := by
    rcases (ZFSet.mem_sep.mp hp₁D).2 with hOk | ⟨g, hg, hC1, hC2⟩
    · exact hOk
    · let A := fsEvalSet M.carrier g (genericSet P₂ G)
      have hAM : A ∈ (M.extend P₂ hG).carrier := lmaEvalSet_mem_ext (N := (M.extend P₂ hG).carrier)
        (fun _ hx => subset_genericExtension P₂ hG.toIsFilter.one_mem hx) hg
        (genericSet_mem_genericExtension P₂ hG.toIsFilter)
      have hASub : A ⊆ aleph1In M.carrier := fun ξ hξ => (mem_fsEvalSet.mp hξ).1
      have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ := by
        intro γ hγ1
        let Dγ := ZFSet.sep (fun r => (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ) ∨
            (∀ u ∈ P₂.P, ¬ (P₂.Le u r ∧ P₂.Le u p₁))) P₂.P
        have hDγM : Dγ ∈ M.carrier := lmaIter_dgamma_mem M hBookM hBookFunc hg hγ1 hp₁P
        have hDγDense : P₂.IsDense Dγ := by
          intro w hw
          by_cases hComp : ∃ q ∈ P₂.P, P₂.Le q w ∧ P₂.Le q p₁
          · obtain ⟨q, hqP, hqw, hqp⟩ := hComp
            obtain ⟨r, hrP, hrq, ξ, hξ1, hγξ, hIn⟩ := hC1 γ hγ1 q hqP hqp
            exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨ξ, hξ1, hγξ, hIn⟩⟩, P₂.le_trans hrq hqw⟩
          · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
              P₂.le_refl w hw⟩
        obtain ⟨r, hrG, hrD⟩ := hG.meets_dense Dγ hDγM hDγDense
        rcases (ZFSet.mem_sep.mp hrD).2 with ⟨ξ, hξ1, hγξ, hIn⟩ | hNo
        · exact ⟨ξ, (lmaInA_iff_forall_generic M hBookM hBookFunc hω2Ins hg
            (hG.toIsFilter.subset hrG) hξ1).mp hIn G hG hrG, hγξ⟩
        · obtain ⟨u, huG, hur, hup⟩ := hG.toIsFilter.directed hrG hp₁G
          exact (hNo u (hG.toIsFilter.subset huG) ⟨hur, hup⟩).elim
      have hAnti : ∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet P₂ G) ∧
             ZFSet.pair ζ η ∈ fsEvalRel M.carrier F (genericSet P₂ G)) := by
        intro ξ hξA η hηA hne ζ hζ1 ⟨h1, h2⟩
        obtain ⟨hξ1, t₁, ht₁g, ht₁G⟩ := mem_fsEvalSet.mp hξA
        obtain ⟨hη1, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp hηA
        obtain ⟨_, _, t₃, ht₃F, ht₃G⟩ := mem_fsEvalRel.mp h1
        obtain ⟨_, _, t₄, ht₄F, ht₄G⟩ := mem_fsEvalRel.mp h2
        have ht₁K := (mem_genericSet hG.toIsFilter.subset).mp ht₁G
        have ht₂K := (mem_genericSet hG.toIsFilter.subset).mp ht₂G
        have ht₃K := (mem_genericSet hG.toIsFilter.subset).mp ht₃G
        have ht₄K := (mem_genericSet hG.toIsFilter.subset).mp ht₄G
        obtain ⟨u₁, hu₁G, hu₁p, hu₁t₁⟩ := hG.toIsFilter.directed hp₁G ht₁K
        obtain ⟨u₂, hu₂G, hu₂u₁, hu₂t₂⟩ := hG.toIsFilter.directed hu₁G ht₂K
        obtain ⟨u₃, hu₃G, hu₃u₂, hu₃t₃⟩ := hG.toIsFilter.directed hu₂G ht₃K
        obtain ⟨r, hrG, hru₃, hrt₄⟩ := hG.toIsFilter.directed hu₃G ht₄K
        have hrP := hG.toIsFilter.subset hrG
        exact hC2 ξ hξ1 η hη1 hne r hrP
          (P₂.le_trans hru₃ (P₂.le_trans hu₃u₂ (P₂.le_trans hu₂u₁ hu₁p)))
          (fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₁, ht₁g, hG.toIsFilter.subset ht₁K,
            P₂.le_trans hwr (P₂.le_trans hru₃ (P₂.le_trans hu₃u₂ (P₂.le_trans hu₂u₁ hu₁t₁)))⟩)
          (fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₂, ht₂g, hG.toIsFilter.subset ht₂K,
            P₂.le_trans hwr (P₂.le_trans hru₃ (P₂.le_trans hu₃u₂ hu₂t₂))⟩)
          r hrP (P₂.le_refl r hrP) ζ hζ1
          ⟨fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₃, ht₃F, hG.toIsFilter.subset ht₃K,
             P₂.le_trans hwr (P₂.le_trans hru₃ hu₃t₃)⟩,
           fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₄, ht₄F, hG.toIsFilter.subset ht₄K,
             P₂.le_trans hwr hrt₄⟩⟩
      exact ((unbounded_aleph1_iff_not_isCountableIn_ext M P₂ hCCC₂ hG hAM hASub).mp hUnb
        (hCCCG A hAM hASub hAnti)).elim
  refine ⟨p₁, hp₁G, fun H hH hp₁H A hAM hASub hAAnti => ?_⟩
  by_contra hUnc
  have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ :=
    (unbounded_aleph1_iff_not_isCountableIn_ext M P₂ hCCC₂ hH hAM hASub).mpr hUnc
  obtain ⟨τ, hτM, hτName, hAeq⟩ := hAM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M P₂ hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := P₂))).mp hgFuns
  have hgCnt : g ∈ lmaCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₂)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn hP2M).mpr ⟨hSM, hSA.1, hCCC₂ S hSM hSA⟩⟩
  have hAeval : A = fsEvalSet M.carrier g (genericSet P₂ H) := by
    ext ξ; rw [mem_fsEvalSet]
    exact ⟨fun hξA => let ⟨t, htg, htH⟩ := (hgIff ξ (hASub hξA) H hH).mp (hAeq ▸ hξA)
        ⟨hASub hξA, t, htg, (mem_genericSet hH.toIsFilter.subset).mpr htH⟩,
      fun ⟨hξ1, t, htg, htG⟩ => hAeq ▸ (hgIff ξ hξ1 H hH).mpr
        ⟨t, htg, (mem_genericSet hH.toIsFilter.subset).mp htG⟩⟩
  let D := ZFSet.sep (fun p => (C1 g p ∧ C2 g p) ∨
      (∃ γ ∈ aleph1In M.carrier, ∀ r ∈ P₂.P, P₂.Le r p →
        ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ¬ FSInA P₂.P P₂.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ξ ≠ η ∧
        FSInA P₂.P P₂.le g p ξ ∧ FSInA P₂.P P₂.le g p η ∧
        ∃ ζ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F p ζ ξ ∧ FSNameMem P₂.P P₂.le F p ζ η))
    P₂.P
  have hDM : D ∈ M.carrier := lmaIter_isCCC_decide_mem hBookM hBookFunc hω2Ins hFN hgCnt
  have hDDense : P₂.IsDense D := by
    intro w hw
    by_cases h1 : C1 g w
    · by_cases h2 : C2 g w
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl ⟨h1, h2⟩⟩, P₂.le_refl w hw⟩
      · simp only [C2, not_forall, not_not] at h2
        obtain ⟨ξ, hξ, η, hη, hne, q, hqP, hqw, hqξ, hqη, r, hrP, hrq, ζ, hζ, hr1, hr2⟩ := h2
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr (Or.inr ⟨ξ, hξ, η, hη, hne,
          fun u hu hur => hqξ u hu (P₂.le_trans hur hrq),
          fun u hu hur => hqη u hu (P₂.le_trans hur hrq), ζ, hζ, hr1, hr2⟩)⟩,
          P₂.le_trans hrq hqw⟩
    · simp only [C1, not_forall, not_exists, not_and] at h1
      obtain ⟨γ, hγ, q, hqP, hqw, hNo⟩ := h1
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr (Or.inl ⟨γ, hγ, fun r hrP hrq ξ hξ hγξ =>
        hNo r hrP hrq ξ hξ hγξ⟩)⟩, hqw⟩
  obtain ⟨q₀, hq₀H, hq₀D⟩ := hH.meets_dense D hDM hDDense
  have hq₀P := hH.toIsFilter.subset hq₀H
  rcases (ZFSet.mem_sep.mp hq₀D).2 with ⟨h1, h2⟩ | ⟨γ, hγ, hFail1⟩ |
      ⟨ξ, hξ, η, hη, hne, hqξ, hqη, ζ, hζ, hq1, hq2⟩
  · obtain ⟨q, hqH, hqq₀, hqp₁⟩ := hH.toIsFilter.directed hq₀H hp₁H
    exact hp₁Ok g hgCnt q (hH.toIsFilter.subset hqH) hqp₁
      ⟨fun γ hγ r hrP hrq => h1 γ hγ r hrP (P₂.le_trans hrq hqq₀),
       fun ξ hξ η hη hne r hrP hrq => h2 ξ hξ η hη hne r hrP (P₂.le_trans hrq hqq₀)⟩
  · obtain ⟨ξ, hξA, hγξ⟩ := hUnb γ hγ
    obtain ⟨hξ1, t, htg, htG⟩ := mem_fsEvalSet.mp (hAeval ▸ hξA)
    have htH := (mem_genericSet hH.toIsFilter.subset).mp htG
    obtain ⟨r, hrH, hrq₀, hrt⟩ := hH.toIsFilter.directed hq₀H htH
    exact hFail1 r (hH.toIsFilter.subset hrH) hrq₀ ξ hξ1 hγξ
      (fun u huP hur => ⟨u, huP, P₂.le_refl u huP, t, htg, hH.toIsFilter.subset htH,
        P₂.le_trans hur hrt⟩)
  · exact hAAnti ξ (hAeval.symm ▸ (lmaInA_iff_forall_generic M hBookM hBookFunc hω2Ins hgCnt
        hq₀P hξ).mp hqξ H hH hq₀H)
      η (hAeval.symm ▸ (lmaInA_iff_forall_generic M hBookM hBookFunc hω2Ins hgCnt
        hq₀P hη).mp hqη H hH hq₀H) hne ζ hζ
      ⟨(lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hq₀P hζ hξ).mp hq1 H hH hq₀H,
       (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hq₀P hζ hη).mp hq2 H hH hq₀H⟩

/-- Given `F ∈ lmaNicePreorders M` whose evaluation at `G` on `P₂` is a ccc preorder on `ω₁^M` with
top `∅` in `M[G]`, there exists a condition `p₁ ∈ G` that forces `F` to be a ccc preorder on `ω₁^M`
with top `∅` in every `M`-generic extension `M[H]` containing `p₁`. -/
private theorem lmaIter_condition_ccc_preorder (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F ∈ lmaNicePreorders M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hReflG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈
      fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTopG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈
      fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTransG : ∀ ξ η ζ,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair η ζ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair ξ ζ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hCCCG : ∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier,
      A ⊆ aleph1In M.carrier →
      (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
        ¬ (ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
              hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) ∧
           ZFSet.pair ζ η ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
              hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))) →
      IsCountableIn (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier A) :
    ∃ p₁ ∈ G,
      ∀ (H : Set ZFSet.{u})
        (hH : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) H), p₁ ∈ H →
        let RH := fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
          (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) H)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
        (∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier,
          A ⊆ aleph1In M.carrier →
          (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
            ¬ (ZFSet.pair ζ ξ ∈ RH ∧ ZFSet.pair ζ η ∈ RH)) →
          IsCountableIn (M.extend
            (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier A) := by
  obtain ⟨p_pre, hpPreG, hPre⟩ :=
    lmaIter_condition_preorder M hBookM hBookFunc hFN hG hReflG hTopG hTransG
  obtain ⟨p_ccc, hpCccG, hCcc⟩ := lmaIter_condition_ccc M hBookM hBookFunc hFN hG hCCCG
  obtain ⟨p₁, hp₁G, hp₁Pre, hp₁Ccc⟩ := hG.toIsFilter.directed hpPreG hpCccG
  refine ⟨p₁, hp₁G, fun H hH hp₁H => ?_⟩
  have h1 := hPre H hH (hH.toIsFilter.upward hp₁H (hG.toIsFilter.subset hpPreG) hp₁Pre)
  exact ⟨h1.1, h1.2.1, h1.2.2,
    hCcc H hH (hH.toIsFilter.upward hp₁H (hG.toIsFilter.subset hpCccG) hp₁Ccc)⟩

/-- Helper: builds the conditioned nice preorder `F'(z) := F_le(z) ∪ Anot` with its evaluation
dichotomy (`p₁ ∈ K → F' = F_le` and `p₁ ∉ K → F' = ω₁ × ω₁`) at every stage `α ≥ α₃`. -/
private theorem lmaIter_conditioned_build (M : CTM.{u}) {book F_le α₃ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F_le ∈ lmaNicePreorders M.carrier)
    (hα₃2 : α₃ ∈ lmaLambda M.carrier) (hp₁ : p₁ ∈ fsDomain M.carrier α₃) :
    ∃ F' ∈ lmaNicePreorders M.carrier,
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ lmaLambda M.carrier), α₃ ⊆ α →
        ∀ (K : Set ZFSet.{u}),
          IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K →
          (p₁ ∈ K →
            fsEvalRel M.carrier F' (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
              (ZFSet.mem_insert_of_mem _ hα2)) K) =
            fsEvalRel M.carrier F_le (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
              (ZFSet.mem_insert_of_mem _ hα2)) K)) ∧
          (p₁ ∉ K →
            fsEvalRel M.carrier F' (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
              (ZFSet.mem_insert_of_mem _ hα2)) K) =
            ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let P₃ := lmaIterPoset M.carrier book hBookM hBookFunc α₃ (ZFSet.mem_insert_of_mem _ hα₃2)
  have hCCC₃ : HasCCC M.carrier P₃ := lmaIter_hasCCC M hBookM hBookFunc _ _
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα₃2 hγ
  have hp₁M : p₁ ∈ M.carrier := TransitiveModel.trans P₃.P_mem hp₁
  let Snot := ZFSet.sep (fun q => ∀ u ∈ P₃.P, ¬ (P₃.Le u q ∧ P₃.Le u p₁)) P₃.P
  have hSnotM : Snot ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 1, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 2 ∧ ZFSet.pair u (ρ 3) ∈ ρ 2)) :=
      PureDelta0.ball 1 (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3)).not)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [P₃.P, P₃.le, p₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact P₃.P_mem
      · exact P₃.le_mem
      · exact hp₁M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) P₃.P_mem
  obtain ⟨Anot, hAnotAnt, hAnotSub, hAnotMax⟩ :=
    exists_max_antichain_in_subset P₃ hSnotM ZFSet.sep_subset
  obtain ⟨hAnotM, hAnotA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₃)).mp hAnotAnt
  have hAnotCnt : IsCountableIn M.carrier Anot := hCCC₃ Anot hAnotM hAnotA
  have hFM : F_le ∈ M.carrier := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  let F' := ZFSet.sep (fun pr => ∃ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∃ T ∈ cntSubsetsIn M.carrier P₂.P, pr = ZFSet.pair z T ∧
      ∃ S ∈ ran F_le, ZFSet.pair z S ∈ F_le ∧
        (∀ t ∈ T, t ∈ S ∨ t ∈ Anot) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ Anot, t ∈ T))
    (ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier P₂.P))
  have hF'M : F' ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair z T ∧
          ∃ S ∈ ran (ρ 3), ZFSet.pair z S ∈ ρ 3 ∧
            (∀ t ∈ T, t ∈ S ∨ t ∈ ρ 4) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ ρ 4, t ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).or (PureDelta0.mem 0 8))).and
           ((PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
            (PureDelta0.ball 7 (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
       cntSubsetsIn M.carrier P₂.P, F_le, Anot] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.prod_mem hω1M hω1M
        · exact cntSubsetsIn_mem hP2M
        · exact hFM
        · exact hAnotM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M) (cntSubsetsIn_mem hP2M))
  have hF'Func : ZFSet.IsFunc (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier P₂.P) F' := by
    refine ⟨ZFSet.sep_subset, fun z hz => ?_⟩
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ :=
      (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M.carrier P₂.P :=
      (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht => by
        rcases ZFSet.mem_union.mp ht with h | h
        · exact hSSub h
        · exact fsDomain_mono hα₃M hω2M hα₃Sub (hAnotA.1 h),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    refine ⟨apply F_le z ∪ Anot, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩,
      z, hz, _, hTCnt, rfl, apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp,
      fun t ht => ZFSet.mem_union.mp ht,
      fun t ht => ZFSet.mem_union.mpr (Or.inl ht),
      fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩, fun T' hT' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, S', _, hzS', h1, h2, h3⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hSEq : S' = apply F_le z := (isFunction_of_isFunc hFFunc).2 z S' _ hzS' hFapp
    subst hSEq
    ext t; rw [ZFSet.mem_union]
    exact ⟨fun ht => h1 t ht, fun h => h.elim (h2 t) (h3 t)⟩
  have hF'N : F' ∈ lmaNicePreorders M.carrier :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M) (cntSubsetsIn_mem hP2M)).mpr
      ⟨hF'M, hF'Func⟩
  have hF'App : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      apply F' z = apply F_le z ∪ Anot := by
    intro z hz
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ :=
      (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M.carrier P₂.P :=
      (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht => by
        rcases ZFSet.mem_union.mp ht with h | h
        · exact hSSub h
        · exact fsDomain_mono hα₃M hω2M hα₃Sub (hAnotA.1 h),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hF'Func)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩,
        z, hz, _, hTCnt, rfl, apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp,
        fun t ht => ZFSet.mem_union.mp ht,
        fun t ht => ZFSet.mem_union.mpr (Or.inl ht),
        fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩)
  refine ⟨F', hF'N, fun α hα2 h3α K hK => ?_⟩
  let hαIns := ZFSet.mem_insert_of_mem (lmaLambda M.carrier) hα2
  let h3Ins := ZFSet.mem_insert_of_mem (lmaLambda M.carrier) hα₃2
  have hK₃ : IsGeneric P₃ { p | p ∈ K ∧ p ∈ fsDomain M.carrier α₃ } :=
    lmaIter_generic_restrict hBookM hBookFunc hαIns h3Ins h3α hK
  constructor
  · intro hp₁K
    have hNoAnot : ∀ s ∈ Anot, s ∉ K := fun s hsAnot hsK => by
      obtain ⟨u, huK₃, hus, hup₁⟩ := hK₃.toIsFilter.directed ⟨hsK, hAnotA.1 hsAnot⟩ ⟨hp₁K, hp₁⟩
      exact (ZFSet.mem_sep.mp (hAnotSub hsAnot)).2 u (hK₃.toIsFilter.subset huK₃) ⟨hus, hup₁⟩
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => ?_
    rw [hF'App z hz]
    exact ⟨fun ⟨t, ht, htG⟩ => by
        rcases ZFSet.mem_union.mp ht with h | h
        · exact ⟨t, h, htG⟩
        · exact (hNoAnot t h ((mem_genericSet hK.toIsFilter.subset).mp htG)).elim,
      fun ⟨t, ht, htG⟩ => ⟨t, ZFSet.mem_union.mpr (Or.inl ht), htG⟩⟩
  · intro hp₁Not
    let Ddec := ZFSet.sep (fun q => P₃.Le q p₁ ∨ ∃ s ∈ Anot, P₃.Le q s) P₃.P
    have hDdecM : Ddec ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨ ∃ s ∈ ρ 3, ZFSet.pair (ρ 0) s ∈ ρ 2) :=
        (PureDelta0.pair_mem 0 1 2).or (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 3))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [p₁, P₃.le, Anot] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hp₁M
        · exact P₃.le_mem
        · exact hAnotM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) P₃.P_mem
    have hDdecDense : P₃.IsDense Ddec := by
      intro w hw
      by_cases hComp : ∃ u ∈ P₃.P, P₃.Le u w ∧ P₃.Le u p₁
      · obtain ⟨u, huP, huw, hup₁⟩ := hComp
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl hup₁⟩, huw⟩
      · have hwSnot : w ∈ Snot :=
          ZFSet.mem_sep.mpr ⟨hw, fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩
        obtain ⟨s, hsAnot, u, huP, huw, hus⟩ := hAnotMax w hwSnot
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨s, hsAnot, hus⟩⟩, huw⟩
    obtain ⟨q, hqK₃, hqD⟩ := hK₃.meets_dense Ddec hDdecM hDdecDense
    have ⟨s, hsAnot, hsK⟩ : ∃ s ∈ Anot, s ∈ K := by
      rcases (ZFSet.mem_sep.mp hqD).2 with hqp₁ | ⟨s, hsAnot, hqs⟩
      · exact (hp₁Not (hK₃.toIsFilter.upward hqK₃ hp₁ hqp₁).1).elim
      · exact ⟨s, hsAnot, (hK₃.toIsFilter.upward hqK₃ (hAnotA.1 hsAnot) hqs).1⟩
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    exact ⟨And.left, fun hz => ⟨hz, s, hF'App z hz ▸ ZFSet.mem_union.mpr (Or.inr hsAnot),
      (mem_genericSet hK.toIsFilter.subset).mpr hsK⟩⟩

/-- Conditioning a nice preorder `F_le` (supported below `α₂`) on `p₁ ∈ fsDomain M α₃` (`α₂ ⊆ α₃`):
returns `F' ∈ lmaNicePreorders M` such that at every stage `α ∈ ω₂^M` with `α₃ ⊆ α`,
`LMAStageGood M α (lmaIterLe book α) F'` holds AND for any `M`-generic `K` on `P_α` with `p₁ ∈ K`,
`fsEvalRel M F' (genericSet P_α K) = fsEvalRel M F_le (genericSet P_α K)`. -/
private theorem lmaIter_conditioned_stageGood (M : CTM.{u}) {book F_le α₂ α₃ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F_le ∈ lmaNicePreorders M.carrier)
    (hα₂2 : α₂ ∈ lmaLambda M.carrier) (hα₃2 : α₃ ∈ lmaLambda M.carrier) (h23 : α₂ ⊆ α₃)
    (hSupp : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply F_le z, t ∈ fsDomain M.carrier α₂)
    (hp₁ : p₁ ∈ fsDomain M.carrier α₃)
    (hp₁Forces : ∀ (H : Set ZFSet.{u})
      (hH : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) H), p₁ ∈ H →
      let RH := fsEvalRel M.carrier F_le (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) H)
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
      (∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) hH).carrier,
        A ⊆ aleph1In M.carrier →
        (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (ZFSet.pair ζ ξ ∈ RH ∧ ZFSet.pair ζ η ∈ RH)) →
        IsCountableIn (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) hH).carrier A)) :
    ∃ F' ∈ lmaNicePreorders M.carrier,
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ lmaLambda M.carrier), α₃ ⊆ α →
        LMAStageGood M.carrier α (lmaIterLe M.carrier book α) F' ∧
        ∀ (K : Set ZFSet.{u}),
          IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K → p₁ ∈ K →
          fsEvalRel M.carrier F' (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
          fsEvalRel M.carrier F_le (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := lmaIter_hasCCC M hBookM hBookFunc _ hω2Ins
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have hα₂M : α₂ ∈ M.carrier := TransitiveModel.trans hω2M hα₂2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα₃2 hγ
  obtain ⟨F', hF'N, hDich⟩ := lmaIter_conditioned_build M hBookM hBookFunc hFN hα₃2 hp₁
  refine ⟨F', hF'N, fun α hα2 h3α => ?_⟩
  let hαIns := ZFSet.mem_insert_of_mem (lmaLambda M.carrier) hα2
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hCCCα : HasCCC M.carrier Pα := lmaIter_hasCCC M hBookM hBookFunc α hαIns
  have hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F' := by
    rw [lmaIter_isPreorder_iff M hBookM hBookFunc hαIns hF'N]
    intro K hK
    by_cases hp₁K : p₁ ∈ K
    · rw [(hDich α hα2 h3α K hK).1 hp₁K]
      have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
      obtain ⟨K', hK', hp₁K', hInter⟩ := lmaIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
        hαSub hK (fsDomain_mono hα₃M hω2M hα₃Sub hp₁)
        (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
      have hRelEq : fsEvalRel M.carrier F_le (genericSet Pα K) =
          fsEvalRel M.carrier F_le (genericSet P₂ K') := by
        ext z; simp only [fsEvalRel, ZFSet.mem_sep]
        refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
        rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
        have htPα : t ∈ fsDomain M.carrier α :=
          fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSupp z hz t ht)
        exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
      rw [hRelEq]
      exact ⟨(hp₁Forces K' hK' hp₁K').1, (hp₁Forces K' hK' hp₁K').2.1,
        (hp₁Forces K' hK' hp₁K').2.2.1⟩
    · rw [(hDich α hα2 h3α K hK).2 hp₁K]
      have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
        omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
      exact ⟨fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
        fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, h01⟩,
        fun ξ η ζ h1 h2 => ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp h1).1, (ZFSet.pair_mem_prod.mp h2).2⟩⟩
  refine ⟨⟨hPre,
    (lmaIter_isCCC_iff M hBookM hBookFunc hαIns hF'N hPre hCCCα).mpr fun K hK A hAM hAnti => ?_⟩,
    fun K hK hp₁K => (hDich α hα2 h3α K hK).1 hp₁K⟩
  by_cases hp₁K : p₁ ∈ K
  · have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
    obtain ⟨K', hK', hp₁K', hInter⟩ := lmaIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
      hαSub hK (fsDomain_mono hα₃M hω2M hα₃Sub hp₁)
      (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
    have hRelEq : fsEvalRel M.carrier F' (genericSet Pα K) =
        fsEvalRel M.carrier F_le (genericSet P₂ K') := by
      rw [(hDich α hα2 h3α K hK).1 hp₁K]
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
      rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
      have htPα : t ∈ fsDomain M.carrier α :=
        fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSupp z hz t ht)
      exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
    have hAM' : A ∈ (M.extend P₂ hK').carrier :=
      lmaIter_extend_subset hBookM hBookFunc hω2Ins hαIns hαSub hK hK' hInter hAM
    have hCntK' : IsCountableIn (M.extend P₂ hK').carrier A :=
      (hp₁Forces K' hK' hp₁K').2.2.2 A hAM' hAnti.1 fun ξ hξ η hη hne ζ hζ ⟨h1, h2⟩ =>
        hAnti.2 ξ hξ η hη hne ⟨ζ, hζ,
          (show ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hRelEq]; exact h1),
          (show ZFSet.pair ζ η ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hRelEq]; exact h2)⟩
    by_contra hUnc
    have hUnb := (unbounded_aleph1_iff_not_isCountableIn_ext M Pα hCCCα hK hAM hAnti.1).mpr hUnc
    exact (unbounded_aleph1_iff_not_isCountableIn_ext M P₂ hCCC₂ hK' hAM' hAnti.1).mp hUnb hCntK'
  · have hFull := (hDich α hα2 h3α K hK).2 hp₁K
    have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
    by_cases hNe : ∃ ξ₀, ξ₀ ∈ A
    · obtain ⟨ξ₀, hξ₀A⟩ := hNe
      have hSub : A ⊆ {ξ₀} := fun ξ hξA => ZFSet.mem_singleton.mpr (by
        by_contra hne
        exact hAnti.2 ξ hξA ξ₀ hξ₀A hne ⟨∅, h01,
          (show ZFSet.pair ∅ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hFull]; exact ZFSet.pair_mem_prod.mpr ⟨h01, hAnti.1 hξA⟩),
          (show ZFSet.pair ∅ ξ₀ ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hFull]; exact ZFSet.pair_mem_prod.mpr ⟨h01, hAnti.1 hξ₀A⟩)⟩)
      exact isCountableIn_of_subset hAM
        (TransitiveModel.singleton_mem (TransitiveModel.trans hAM hξ₀A)) hSub
        (isCountableIn_singleton (TransitiveModel.trans hAM hξ₀A))
    · push Not at hNe
      exact isCountableIn_of_subset hAM (TransitiveModel.empty_mem _)
        (fun ξ hξ => (hNe ξ hξ).elim) isCountableIn_empty

/-- Helper: for any `α ∈ ω₂^M`, every `M`-generic `G` on `P₂` contains some `p` with `α ∈ dom p`. -/
private theorem lmaIter_exists_dom_mem (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα2 : α ∈ lmaLambda M.carrier) (hαIns2 : insert α α ∈ lmaLambda M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ∃ p ∈ G, α ∈ dom p := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let hα1Ins : insert α α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ lmaLambda M.carrier :=
    fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hαIns2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  let D0 := ZFSet.sep (fun p => α ∈ dom p) P₂.P
  have hD0M : D0 ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [α]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) P₂.P_mem
  have hD0Dense : P₂.IsDense D0 := by
    intro w hw
    by_cases hαw : α ∈ dom w
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, hαw⟩, P₂.le_refl w hw⟩
    · have hwα : restrict w α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hw
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hwα
      let q := insert (ZFSet.pair α ∅) (restrict w α)
      have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.empty_mem M.carrier)) huM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h01⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (huSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, ∅, h⟩) (huFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
            · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
        have hdom : dom q = insert α (dom (restrict w α)) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨∅, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
      have hRestrEq : restrict w (insert α α) = restrict w α := by
        ext z; simp only [mem_restrict]
        refine ⟨fun ⟨hzw, γ, hγ1, ζ, hE⟩ => ?_,
          fun ⟨hzw, γ, hγα, ζ, hE⟩ => ⟨hzw, γ, ZFSet.mem_insert_of_mem _ hγα, ζ, hE⟩⟩
        rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
        · exact (hαw (mem_dom.mpr ⟨ζ, hE ▸ hzw⟩)).elim
        · exact ⟨hzw, γ, hγα, ζ, hE⟩
      have hqLe : ZFSet.pair q (restrict w (insert α α)) ∈
          lmaIterLe M.carrier book (insert α α) := by
        rw [hRestrEq, mem_lmaIterLe_iff hα1Sub hα1M]
        have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
        have hRestrQ : restrict q α = restrict w α := by
          ext z; constructor
          · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
            rcases ZFSet.mem_insert_iff.mp hzq with hE | hzu
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.mem_irrefl γ hγα).elim
            · exact hzu
          · intro hzu; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγα, ζ, rfl⟩
        refine ⟨hqPα1, fsDomain_mono hαM hα1M hαSubα1 hwα,
          fun γ hγ => let ⟨ζ, h⟩ := mem_dom.mp hγ
            mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩, fun γ hγ hG' => ?_⟩
        have hγα := (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).2
        have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_lmaLambda.mem hα2).isTransitive _ hγα hδ
        have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγ
          mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
        rw [← restrict_restrict_of_subset hγSubα, hRestrQ, ← apply_restrict hqFn hγq hγα, hRestrQ]
        exact ((mem_lmaIterLe_iff hαSub hαM).mp (Pα.le_refl _ hwα)).2.2.2 γ hγ hG'
      obtain ⟨hrP₂, _, _, hrw⟩ :=
        lmaIter_compat_of_le_restrict hω2Ins hα1Ins hα1Sub hw hqPα1 hqLe
      exact ⟨q ∪ (w \ restrict w (insert α α)), ZFSet.mem_sep.mpr ⟨hrP₂,
        mem_dom.mpr ⟨∅, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _))⟩⟩, hrw⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D0 hD0M hD0Dense
  exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩

/-- Helper: the stage-`α` filter `H := { apply p α | p ∈ G ∧ α ∈ dom p } ∈ M[G]` is a filter on
`(ω₁^M, R_α, ∅)`. -/
private theorem lmaIter_stage_filter_basic (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα2 : α ∈ lmaLambda M.carrier)
    (hGood : LMAStageGood M.carrier α (lmaIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    H ∈ (M.extend P₂ hG).carrier ∧ H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ p ∈ G, restrict p α ∈ Gα) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ lmaLambda M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_lmaLambda
      (omega_subset_lmaLambda)
    have hLt : α.rank < (lmaLambda M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_lmaLambda.mem hα2).toZFSet_rank_eq,
        isOrdinal_lmaLambda.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_lmaLambda.toZFSet_rank_eq, ← (isOrdinal_lmaLambda.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ lmaLambda M.carrier :=
    fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hαIns2 hγ
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := lmaIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hFαN : apply book α ∈ lmaNicePreorders M.carrier :=
    (ZFSet.pair_mem_prod.mp (hBookFunc.1 (pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hα2)))).2
  let MG := (M.extend P₂ hG).carrier
  let GSet := genericSet P₂ G
  let H := ZFSet.sep (fun ξ => ∃ p ∈ GSet, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  have hHM : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair (ρ 2) (ρ 0) ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)
    have hD1 := hRaw.toDefinable1 (M := MG) [GSet, α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact genericSet_mem_genericExtension P₂ hG.toIsFilter
      · exact subset_genericExtension P₂ hG.toIsFilter.one_mem hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension P₂ hG.toIsFilter.one_mem hω1M)
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  have hRestrGα : ∀ p ∈ G, restrict p α ∈ Gα := by
    intro p hpG
    have hpP₂ := hG.toIsFilter.subset hpG
    have hrα : restrict p α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hpP₂
    have hple : P₂.Le p (restrict p α) := by
      rw [ForcingPoset.Le]
      change ZFSet.pair p (restrict p α) ∈ lmaIterLe M.carrier book (lmaLambda M.carrier)
      rw [mem_lmaIterLe_iff (fun _ h => h) hω2M]
      refine ⟨hpP₂, fsDomain_mono hαM hω2M hαSub hrα,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hG' => ?_⟩
      obtain ⟨hγp, hγα⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hω2M).mp hpP₂).2.2.1 hγp hγα]
      exact ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl p hpP₂)).2.2.2 γ hγp hG'
    exact ⟨hG.toIsFilter.upward hpG (fsDomain_mono hαM hω2M hαSub hrα) hple, hrα⟩
  have hUp : ∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) → η ∈ H := by
    intro ξ hξH η hη1 hξη
    obtain ⟨hξ1, p, hpG, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨_, _, t, htF, htGα⟩ := mem_fsEvalRel.mp hξη
    have htGα' : t ∈ Gα := (mem_genericSet hGα.toIsFilter.subset).mp htGα
    obtain ⟨v, hvG, hvp, hvt⟩ := hG.toIsFilter.directed hpG htGα'.1
    have hvP₂ := hG.toIsFilter.subset hvG
    have hvα : restrict v α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hvP₂
    have hvαt : Pα.Le (restrict v α) t := by
      have h1 := lmaIter_le_restrict hω2Ins hαIns hαSub hvt
      rwa [restrict_eq_self_of_mem_fsDomain hαM htGα'.2] at h1
    let q := insert (ZFSet.pair α η) (restrict v α)
    have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hvα
      refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
        (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) huM,
        fun z hz => by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
          · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩
          · obtain ⟨γ, hγ, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩,
        ⟨fun z hz => by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
          · exact ⟨α, η, rfl⟩
          · exact huFn.1 z hzu,
         fun γ ζ₁ ζ₂ h1 h2 => by
          rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
            rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
          · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
          · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
      have hdomQ : dom q = insert α (dom (restrict v α)) := by
        ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
        exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
            (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
          fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
            (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
      rw [hdomQ]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
    have hvq : P₂.Le v q := by
      rw [ForcingPoset.Le]; change ZFSet.pair v q ∈ lmaIterLe M.carrier book (lmaLambda M.carrier)
      rw [mem_lmaIterLe_iff (fun _ h => h) hω2M]
      have hαp : α ∈ dom p := mem_dom.mpr ⟨ξ, hαξ⟩
      have hvp' := (mem_lmaIterLe_iff (fun _ h => h) hω2M).mp hvp
      have hαv : α ∈ dom v := hvp'.2.2.1 hαp
      have hvFn := ((mem_fsDomain hω2M).mp hvP₂).2.2.1
      have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
      refine ⟨hvP₂, fsDomain_mono hα1M hω2M hα1Sub hqPα1, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · exact (ZFSet.pair_inj.mp hEq).1 ▸ hαv
        · exact (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          rw [apply_eq_of_mem hqFn (ZFSet.mem_insert _ _)]
          have h1 := hvp'.2.2.2 γ hαp hGood
          rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαξ] at h1
          have hvζ1 : apply v γ ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp
            (((mem_fsDomain hω2M).mp hvP₂).2.1 (pair_apply_mem hvFn hαv))).2
          exact hGood.1.2.2 (restrict v γ) hvα (apply v γ) hvζ1 ξ hξ1 η hη1 h1
            (fun w hw hwv => ⟨w, hw, Pα.le_refl w hw, t, htF, htGα'.2, Pα.le_trans hwv hvαt⟩)
        · have hγv : γ ∈ dom v := (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
          have hAppQ : apply q γ = apply v γ := by
            rw [apply_eq_of_mem hqFn hγζ, apply_eq_of_mem hvFn (mem_restrict.mp hzu).1]
          rw [hAppQ]
          exact ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl v hvP₂)).2.2.2 γ hγv hG'
    exact (hMemH η).mpr ⟨hη1, q,
      hG.toIsFilter.upward hvG (fsDomain_mono hα1M hω2M hα1Sub hqPα1) hvq, ZFSet.mem_insert _ _⟩
  have h0H : (∅ : ZFSet.{u}) ∈ H := by
    obtain ⟨p, hpG, hαp⟩ := lmaIter_exists_dom_mem M hBookM hBookFunc hα2 hαIns2 hG
    have hξp := pair_apply_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαp
    have hξ1 : apply p α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.1 hξp)).2
    exact hUp (apply p α) ((hMemH _).mpr ⟨hξ1, p, hpG, hξp⟩) ∅ h01
      ((lmaNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN Pα.one_mem_P hξ1 h01).mp
        (hGood.1.2.1 (apply p α) hξ1) Gα hGα hGα.toIsFilter.one_mem)
  have hDir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H,
      ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) ∧
      ZFSet.pair ζ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) := by
    intro ξ hξH η hηH
    obtain ⟨hξ1, p₁, hp₁G, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨hη1, p₂, hp₂G, hαη⟩ := (hMemH η).mp hηH
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.toIsFilter.directed hp₁G hp₂G
    have hrP₂ := hG.toIsFilter.subset hrG
    have hαp₁ : α ∈ dom p₁ := mem_dom.mpr ⟨ξ, hαξ⟩
    have hαp₂ : α ∈ dom p₂ := mem_dom.mpr ⟨η, hαη⟩
    have hαr : α ∈ dom r := ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.1 hαp₁
    have hζr := pair_apply_mem ((mem_fsDomain hω2M).mp hrP₂).2.2.1 hαr
    have hζ1 : apply r α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hrP₂).2.1 hζr)).2
    have hrαG : restrict r α ∈ Gα := hRestrGα r hrG
    have h1 := ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.2 α hαp₁ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₁G)).2.2.1 hαξ] at h1
    have h2 := ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp hrp₂).2.2.2 α hαp₂ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₂G)).2.2.1 hαη] at h2
    exact ⟨apply r α, (hMemH _).mpr ⟨hζ1, r, hrG, hζr⟩,
      (lmaNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hξ1).mp
        h1 Gα hGα hrαG,
      (lmaNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hη1).mp
        h2 Gα hGα hrαG⟩
  exact ⟨hHM, ZFSet.sep_subset, h0H, hUp, hDir, hRestrGα⟩

/-- Helper: definability in `M` of the stage-`(α+1)` dense set `UD` deciding membership in `g`. -/
private theorem lmaIter_stage_ud_mem (M : CTM.{u}) {book α g : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα2 : α ∈ lmaLambda M.carrier)
    (hαIns2 : insert α α ∈ lmaLambda M.carrier)
    (hgCnt : g ∈ lmaCntFuns M.carrier) :
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Pα1 := lmaIterPoset M.carrier book hBookM hBookFunc (insert α α)
      (ZFSet.mem_insert_of_mem _ hαIns2)
    ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
  let Pα1 := lmaIterPoset M.carrier book hBookM hBookFunc (insert α α)
    (ZFSet.mem_insert_of_mem _ hαIns2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have hFαN : apply book α ∈ lmaNicePreorders M.carrier :=
    (ZFSet.pair_mem_prod.mp (hBookFunc.1 (pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hα2)))).2
  have hgM : g ∈ M.carrier := TransitiveModel.trans lmaCntFuns_mem hgCnt
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  have hRestrQ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ ∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) ∧
      (∀ z ∈ ρ 1, (∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
      (PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 1 ((PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  let inA1 : ℕ → ℕ | 0 => 3 | 1 => 4 | 2 => 6 | 3 => 1 | 4 => 0 | _ => 8
  let inA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 8 | 3 => 1 | 4 => 0 | _ => 10
  let memF2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 1 | 4 => 0 | 5 => 2 | _ => 10
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 6 ((hDomSub 0 2).and (hRestrQ.and
      ((PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 2).and (pureDelta0_fsInA.reindex inA1))).or
       (PureDelta0.bex 6 (PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 2 5).imp
         (PureDelta0.ball 8 (((pureDelta0_fsNameMem.reindex memF2).and
           (pureDelta0_fsInA.reindex inA2)).not)))))))))
  have hD1 := hRaw.toDefinable1 (M := M.carrier)
    [α, Pα.le, apply book α, g, aleph1In M.carrier, P₂.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact TransitiveModel.trans lmaNicePreorders_mem hFαN
      · exact hgM
      · exact hω1M
      · exact P₂.P_mem)
  have hFαFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem P₂.P_mem)).mp hFαN).2
  have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mp hgCnt).2
  have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ P₂.P ∧ dom x ⊆ α :=
    fun x => mem_fsDomain_iff_dom_subset hαM hω2M hαSub
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem Pα.P Pα.le (apply book α) p ξ η ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran (apply book α), ZFSet.pair (ZFSet.pair ξ η) S ∈ apply book α ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFαFunc)
      ((dom_eq_of_isFunc hFαFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply (apply book α) (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFαFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA Pα.P Pα.le g p ξ ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
      ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hEqUD : ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P =
      ZFSet.sep (fun q =>
        ∃ q' ∈ P₂.P, dom q' ⊆ α ∧
          ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
           (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ∧
          ((∃ ζ ∈ aleph1In M.carrier, ZFSet.pair α ζ ∈ q ∧ FSInA Pα.P Pα.le g q' ζ) ∨
           (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r q' → ∀ η ∈ aleph1In M.carrier,
             ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η)))) Pα1.P := by
    ext q; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hqP => ?_
    have hRestrSpec : ∀ q',
        ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
         (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ↔
        q' = restrict q α := fun q' =>
      ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z =>
        ⟨fun hz => let ⟨hzq, γ, hγα, η, _, hzeq⟩ := h1 z hz
          mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩,
         fun hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          h2 _ hzq ⟨γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩⟩,
       fun h => h ▸ ⟨fun z hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          ⟨hzq, γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩,
        fun z hzq ⟨γ, hγα, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩⟩⟩
    constructor
    · intro h
      have hrP₂ := (hDomIff _).mp (restrict_mem_fsDomain hα1M hαM hαSubα1 hqP)
      refine ⟨restrict q α, hrP₂.1, hrP₂.2, (hRestrSpec _).mpr rfl, ?_⟩
      rcases h with ⟨hαq, hInA⟩ | h2
      · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαq
        exact Or.inl ⟨apply q α,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 hαζ)).2, hαζ, hInA⟩
      · exact Or.inr h2
    · rintro ⟨q', _, _, hR, ⟨ζ, _, hαζ, hInA⟩ | h2⟩
      · rw [(hRestrSpec q').mp hR] at hInA
        have hApp := apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαζ
        exact Or.inl ⟨mem_dom.mpr ⟨ζ, hαζ⟩, hApp.symm ▸ hInA⟩
      · rw [(hRestrSpec q').mp hR] at h2; exact Or.inr h2
  change ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier
  rw [hEqUD]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    refine exists_congr fun q' => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => or_congr
        (exists_congr fun ζ => and_congr_right fun hζ => and_congr_right fun _ =>
          (hInAIff q' ζ hζ).symm)
        (exists_congr fun ξ => and_congr_right fun hξ => forall_congr' fun r => by
          rw [hDomIff, and_imp]
          exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            not_congr (and_congr (hMemIff r η ξ hη hξ).symm (hInAIff r η hη).symm))) Pα1.P_mem

/-- At any good stage `α ∈ ω₂^M`, the stage-`α` generic filter
`H_α := { apply p α | p ∈ G ∧ α ∈ dom p } ∈ M[G]` is a filter on `lmaStagePoset G_α` meeting every
dense subset `D ∈ M[G_α]`. -/
private theorem lmaIter_stage_generic_filter (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα2 : α ∈ lmaLambda M.carrier)
    (hGood : LMAStageGood M.carrier α (lmaIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    ∃ H ∈ (M.extend P₂ hG).carrier, H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p) ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ D ∈ (M.extend Pα (lmaIter_generic_restrict hBookM hBookFunc hω2Ins
          (ZFSet.mem_insert_of_mem _ hα2)
          (fun _ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ) hG)).carrier,
        (∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα) →
        ∃ ξ ∈ H, ξ ∈ D) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ lmaLambda M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_lmaLambda
      (omega_subset_lmaLambda)
    have hLt : α.rank < (lmaLambda M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_lmaLambda.mem hα2).toZFSet_rank_eq,
        isOrdinal_lmaLambda.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_lmaLambda.toZFSet_rank_eq, ← (isOrdinal_lmaLambda.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  let hα1Ins : insert α α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ lmaLambda M.carrier :=
    fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hαIns2 hγ
  let Pα1 := lmaIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
  have hGα : IsGeneric Pα Gα := lmaIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hGα1 : IsGeneric Pα1 Gα1 := lmaIter_generic_restrict hBookM hBookFunc hω2Ins hα1Ins hα1Sub hG
  have hCCCα : HasCCC M.carrier Pα := lmaIter_hasCCC M hBookM hBookFunc α hαIns
  let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  obtain ⟨hHM, hHSub, h0H, hUp, hDir, hRestrGα⟩ :=
    lmaIter_stage_filter_basic M hBookM hBookFunc hα2 hGood hG
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  refine ⟨H, hHM, hHSub, h0H, hMemH, hUp, hDir, fun D hDM hDDense => ?_⟩
  obtain ⟨τ, hτM, hτName, hDeq⟩ := hDM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := Pα))).mp hgFuns
  have hgCnt : g ∈ lmaCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn P₂.P_mem).mpr
      ⟨hSM, fun t ht => fsDomain_mono hαM hω2M hαSub (hSA.1 ht), hCCCα S hSM hSA⟩⟩
  have hDeval : ∀ ξ ∈ aleph1In M.carrier,
      ξ ∈ D ↔ ξ ∈ fsEvalSet M.carrier g (genericSet Pα Gα) := by
    intro ξ hξ; rw [mem_fsEvalSet, ← hDeq]
    exact ⟨fun h => let ⟨t, htg, htG⟩ := (hgIff ξ hξ Gα hGα).mp h
        ⟨hξ, t, htg, (mem_genericSet hGα.toIsFilter.subset).mpr htG⟩,
      fun ⟨_, t, htg, htG⟩ => (hgIff ξ hξ Gα hGα).mpr
        ⟨t, htg, (mem_genericSet hGα.toIsFilter.subset).mp htG⟩⟩
  let UD := ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
  have hUDM : UD ∈ M.carrier := lmaIter_stage_ud_mem M hBookM hBookFunc hα2 hαIns2 hgCnt
  have hUDDense : Pα1.IsDense UD := by
    classical
    intro w hw
    let ξ := if α ∈ dom w then apply w α else ∅
    have hξ1 : ξ ∈ aleph1In M.carrier := by
      dsimp only [ξ]; split_ifs with h
      · exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hw).2.1
          (pair_apply_mem ((mem_fsDomain hα1M).mp hw).2.2.1 h))).2
      · exact h01
    by_cases hHit : ∃ r ∈ Pα.P, Pα.Le r (restrict w α) ∧ ∃ η ∈ aleph1In M.carrier,
        FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η
    · obtain ⟨r, hrPα, hrw, η, hη1, hMem, hInA⟩ := hHit
      let q := insert (ZFSet.pair α η) r
      obtain ⟨hrM, hrSub, hrFn, hrFin⟩ := (mem_fsDomain hαM).mp hrPα
      have hqP : q ∈ Pα1.P := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) hrM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (hrSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, η, h⟩) (hrFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1r <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2r
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h2r)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h1r)).1).elim
            · exact hrFn.2 γ ζ₁ ζ₂ h1r h2r⟩, ?_⟩
        have hdom : dom q = insert α (dom r) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem hrM) hrFin
      have hRestrQ : restrict q α = r := by
        ext z; constructor
        · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
          rcases ZFSet.mem_insert_iff.mp hzq with hEq | hzr
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl γ hγα).elim
          · exact hzr
        · intro hzr; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hzr)
          exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzr, γ, hγα, ζ, rfl⟩
      have hAppQ : apply q α = η :=
        apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 (ZFSet.mem_insert _ _)
      have hqw : Pα1.Le q w := by
        rw [ForcingPoset.Le]; change ZFSet.pair q w ∈ lmaIterLe M.carrier book (insert α α)
        rw [mem_lmaIterLe_iff hα1Sub hα1M]
        have hrw' := (mem_lmaIterLe_iff hαSub hαM).mp hrw
        have hwFn := ((mem_fsDomain hα1M).mp hw).2.2.1
        have hqFn := ((mem_fsDomain hα1M).mp hqP).2.2.1
        refine ⟨hqP, hw, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · exact mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩
          · obtain ⟨ζ, hγζ⟩ := mem_dom.mp
              (hrw'.2.2.1 (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩))
            exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ hγζ⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · rw [hRestrQ, hAppQ]
            have hξEq : ξ = apply w γ := by dsimp only [ξ]; split_ifs; rfl
            exact hξEq ▸ hMem
          · have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_lmaLambda.mem hα2).isTransitive _ hγα hδ
            have hγrw : γ ∈ dom (restrict w α) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩
            have hγr : γ ∈ dom r := hrw'.2.2.1 hγrw
            have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγr
              mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
            rw [← restrict_restrict_of_subset hγSubα, hRestrQ,
              ← apply_restrict hqFn hγq hγα, hRestrQ, ← apply_restrict hwFn hγ hγα]
            exact hrw'.2.2.2 γ hγrw hG'
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩,
        by rw [hRestrQ, hAppQ]; exact hInA⟩⟩, hqw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr ⟨ξ, hξ1, fun r hr hrw η hη ⟨h1, h2⟩ =>
        hHit ⟨r, hr, hrw, η, hη, h1, h2⟩⟩⟩, Pα1.le_refl w hw⟩
  obtain ⟨q, hqGα1, hqUD⟩ := hGα1.meets_dense UD hUDM hUDDense
  rcases (ZFSet.mem_sep.mp hqUD).2 with ⟨hαq, hInA⟩ | ⟨ξ, hξ1, hFail⟩
  · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqGα1.2).2.2.1 hαq
    have hζ1 : apply q α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqGα1.2).2.1 hαζ)).2
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    exact ⟨apply q α, (hMemH _).mpr ⟨hζ1, q, hqGα1.1, hαζ⟩,
      (hDeval (apply q α) hζ1).mpr
        ((lmaInA_iff_forall_generic M hBookM hBookFunc hαIns hgCnt hqrGα.2 hζ1).mp
          hInA Gα hGα hqrGα)⟩
  · obtain ⟨η, hηD, hη1, hηξ⟩ := hDDense ξ hξ1
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp hηξ
    obtain ⟨_, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp ((hDeval η hη1).mp hηD)
    have ht₁Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₁G
    have ht₂Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₂G
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    obtain ⟨u, huGα, huq, hut₁⟩ := hGα.toIsFilter.directed hqrGα ht₁Gα
    obtain ⟨r, hrGα, hru, hrt₂⟩ := hGα.toIsFilter.directed huGα ht₂Gα
    have hrPα := hGα.toIsFilter.subset hrGα
    exact (hFail r hrPα (Pα.le_trans hru huq) η hη1
      ⟨fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₁, ht₁F, hGα.toIsFilter.subset ht₁Gα,
         Pα.le_trans hwr (Pα.le_trans hru hut₁)⟩,
       fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₂, ht₂g, hGα.toIsFilter.subset ht₂Gα,
         Pα.le_trans hwr hrt₂⟩⟩).elim

/-- **Large-continuum `MA(ℵ₁)`**: forcing with the length-`ℵ_{ω+1}` finite-support ccc iteration
`lmaIterPoset` yields a CTM satisfying `MartinAxiomAleph1In`. -/
theorem lmaIter_satisfies_MA_aleph1 (M : CTM.{u})
    {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hBookHit : ∀ F ∈ lmaNicePreorders M.carrier, ∀ α₀ ∈ lmaLambda M.carrier,
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    MartinAxiomAleph1In (M.extend
      (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := lmaIter_hasCCC M hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have hω1Eq : aleph1In MG = aleph1In M.carrier := by
    have h1 := ccc_alephNatIn_eq M P₂ hCCC₂ hG 1; simpa only [alephNatIn, aleph1In] using h1
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  intro poset hQCCC hQInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  -- Handle `𝒟 = ∅` trivially with `H = {poset.one}`.
  by_cases h𝒟Empty : 𝒟 = ∅
  · let H0 := ZFSet.sep (fun q => poset.Le poset.one q) poset.P
    have hH0M : H0 ∈ MG := by
      have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := MG) [poset.one, poset.le] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl); exacts [poset.one_mem, poset.le_mem])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
    exact ⟨H0, hH0M, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
      fun p hp q hq hle => ZFSet.mem_sep.mpr ⟨hq, poset.le_trans (ZFSet.mem_sep.mp hp).2 hle⟩,
      fun p hp q hq => ⟨poset.one,
        ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp).2, (ZFSet.mem_sep.mp hq).2⟩,
      fun D hD => (ZFSet.notMem_empty D (h𝒟Empty ▸ hD)).elim⟩
  obtain ⟨D₀, hD₀⟩ : ∃ D₀, D₀ ∈ 𝒟 := by
    by_contra hNo; push Not at hNo
    exact h𝒟Empty (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  -- Step 1: transfer `(poset, 𝒟)` to `(ω₁^M, le, ∅)` and `E ⊆ ω₁^M × ω₁^M`.
  obtain ⟨le, π, E, hleMG, hleSub, hRefl, hTop, hTrans, hLeCCC, hπMG, hπFunc, hπ0, hleIff,
    hEMG, hESub, hEDense, hECov⟩ := lmaIter_transfer_poset poset hQCCC hQInj h𝒟M hD₀ h𝒟Inj h𝒟Dense
  rw [hω1Eq] at hleSub hRefl hTop hLeCCC hπFunc hleIff hESub hEDense hECov
  -- Step 2: represent `le` and `E` by `F_le, F_E ∈ lmaNicePreorders M`.
  have hNiceOf : ∀ X ∈ MG, X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      ∃ F ∈ lmaNicePreorders M.carrier, fsEvalRel M.carrier F (genericSet P₂ G) = X := by
    intro X hXMG hXSub
    obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
    obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M P₂
      (TransitiveModel.prod_mem hω1M hω1M) hτM hτName
    obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
      (antichainsIn_mem (M := M.carrier) (poset := P₂))).mp hFFuns
    have hFN : F ∈ lmaNicePreorders M.carrier := by
      refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => ?_, hFFunc.2⟩
      obtain ⟨z, hz, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
      obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₂)).mp hSAnt
      exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_cntSubsetsIn hP2M).mpr ⟨hSM, hSA.1, hCCC₂ S hSM hSA⟩⟩
    refine ⟨F, hFN, ZFSet.ext fun z => ?_⟩
    simp only [fsEvalRel, ZFSet.mem_sep]
    exact ⟨fun ⟨hz, t, htF, htG⟩ => hXeq ▸ (hFIff z hz G hG).mpr
        ⟨t, htF, (mem_genericSet hG.toIsFilter.subset).mp htG⟩,
      fun hzX => let ⟨t, htF, htG⟩ := (hFIff z (hXSub hzX) G hG).mp (hXeq.symm ▸ hzX)
        ⟨hXSub hzX, t, htF, (mem_genericSet hG.toIsFilter.subset).mpr htG⟩⟩
  obtain ⟨F_le, hFleN, hFleEq⟩ := hNiceOf le hleMG hleSub
  obtain ⟨F_E, hFEN, hFEEq⟩ := hNiceOf E hEMG hESub
  -- Step 3: bound supports of `F_le` and `F_E`, and find `p₁ ∈ G` forcing `F_le` is a ccc preorder.
  obtain ⟨α_le, hαle2, hSuppLe⟩ := lmaNicePreorder_support_bound hFleN
  obtain ⟨α_E, hαE2, hSuppE⟩ := lmaNicePreorder_support_bound hFEN
  obtain ⟨p₁, hp₁G, hp₁Forces⟩ := lmaIter_condition_ccc_preorder M hBookM hBookFunc hFleN hG
    (hFleEq.symm ▸ hRefl) (hFleEq.symm ▸ hTop) (hFleEq.symm ▸ hTrans)
    (fun A hAM hASub hAAnti => hLeCCC A hAM hASub (hFleEq.symm ▸ hAAnti))
  have hp₁P₂ := hG.toIsFilter.subset hp₁G
  obtain ⟨α_p, hαp2, hdomP₁⟩ := lma_exists_bound_of_hasInjectionIn_aleph1
    (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
    ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp hp₁P₂).2
    (hasInjectionIn_trans (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
      TransitiveModel.omega_mem hω1M
      (isCountableIn_of_isFiniteIn (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
        ((mem_fsDomain hω2M).mp hp₁P₂).2.2.2)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In))
  -- Take `α₃ := max {α_le, α_E, α_p} ∈ ω₂^M`.
  have hOrdMax : ∀ a ∈ lmaLambda M.carrier, ∀ b ∈ lmaLambda M.carrier,
      ∃ c ∈ lmaLambda M.carrier, a ⊆ c ∧ b ⊆ c := fun a ha b hb => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_lmaLambda.mem ha)
      (isOrdinal_lmaLambda.mem hb) with hlt | rfl | hgt
    · exact ⟨b, hb, fun γ hγ => (isOrdinal_lmaLambda.mem hb).isTransitive _ hlt hγ, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun γ hγ => (isOrdinal_lmaLambda.mem ha).isTransitive _ hgt hγ⟩
  obtain ⟨α₂, hα₂2, hLeSub₂, hESub₂⟩ := hOrdMax α_le hαle2 α_E hαE2
  obtain ⟨α₃, hα₃2, h23, hpSub₃⟩ := hOrdMax α₂ hα₂2 α_p hαp2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα₃2 hγ
  have hp₁P₃ : p₁ ∈ fsDomain M.carrier α₃ :=
    (mem_fsDomain_iff_dom_subset hα₃M hω2M hα₃Sub).mpr ⟨hp₁P₂, fun γ hγ => hpSub₃ (hdomP₁ hγ)⟩
  -- Step 4: build conditioned `F'` and pick bookkeeping stage `α > α₃` with `book(α) = F'`.
  obtain ⟨F', hF'N, hF'Good⟩ := lmaIter_conditioned_stageGood M hBookM hBookFunc hFleN hα₂2 hα₃2 h23
    (fun z hz t ht => fsDomain_mono (TransitiveModel.trans hω2M hαle2)
      (TransitiveModel.trans hω2M hα₂2) hLeSub₂ (hSuppLe z hz t ht)) hp₁P₃ hp₁Forces
  obtain ⟨α, hα2, hα₃ltα, hBookα⟩ := hBookHit F' hF'N α₃ hα₃2
  have h3α : α₃ ⊆ α := fun γ hγ => (isOrdinal_lmaLambda.mem hα2).isTransitive _ hα₃ltα hγ
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  obtain ⟨hStageGood, hStageEq⟩ := hF'Good α hα2 h3α
  -- Step 5: extract stage-`α` generic filter `H' ∈ MG` and push forward along `π`!
  let hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := lmaIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hp₁Gα : p₁ ∈ Gα := ⟨hp₁G, fsDomain_mono hα₃M hαM h3α hp₁P₃⟩
  have hRαEq : fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) = le := by
    rw [hBookα, hStageEq Gα hGα hp₁Gα, ← hFleEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαle2) hαM
        (fun γ hγ => h3α (h23 (hLeSub₂ hγ))) (hSuppLe z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEEqGα : fsEvalRel M.carrier F_E (genericSet Pα Gα) = E := by
    rw [← hFEEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαE2) hαM
        (fun γ hγ => h3α (h23 (hESub₂ hγ))) (hSuppE z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEMGa : E ∈ (M.extend Pα hGα).carrier := by
    rw [← hEEqGα]
    exact lmaEvalRel_mem_ext (N := (M.extend Pα hGα).carrier)
      (fun _ hx => subset_genericExtension Pα hGα.toIsFilter.one_mem hx) hFEN
      (genericSet_mem_genericExtension Pα hGα.toIsFilter)
  obtain ⟨H', hH'MG, hH'Sub, h0H', _, hH'Up, hH'Dir, hH'Dense⟩ :=
    lmaIter_stage_generic_filter M hBookM hBookFunc hα2 (hBookα.symm ▸ hStageGood) hG
  rw [hRαEq] at hH'Up hH'Dir hH'Dense
  -- Push `H'` forward along `π` to `H := { q ∈ poset.P | ∃ ξ ∈ H', π ξ ≤ q }`.
  let H := ZFSet.sep
    (fun q => ∃ ξ ∈ H', ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair p q ∈ poset.le) poset.P
  have hHMG : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair p (ρ 0) ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 0 2 6)))
    have hD1 := hRaw.toDefinable1 (M := MG) [H', poset.P, π, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hH'MG
      · exact poset.P_mem
      · exact hπMG
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
  have hMemH : ∀ q, q ∈ H ↔ q ∈ poset.P ∧ ∃ ξ ∈ H', poset.Le (apply π ξ) q := by
    intro q; simp only [H, ZFSet.mem_sep]
    refine and_congr_right fun _ => ⟨fun ⟨ξ, hξH', p, _, hξp, hpq⟩ =>
      ⟨ξ, hξH', (apply_eq_of_mem (isFunction_of_isFunc hπFunc) hξp).symm ▸ hpq⟩,
      fun ⟨ξ, hξH', hle⟩ => by
        have hξp := pair_apply_mem (isFunction_of_isFunc hπFunc)
          ((dom_eq_of_isFunc hπFunc).symm ▸ hH'Sub hξH')
        exact ⟨ξ, hξH', apply π ξ, (ZFSet.pair_mem_prod.mp (hπFunc.1 hξp)).2, hξp, hle⟩⟩
  refine ⟨H, hHMG, ZFSet.sep_subset,
    (hMemH _).mpr ⟨poset.one_mem_P, ∅, h0H', hπ0.symm ▸ poset.le_refl _ poset.one_mem_P⟩,
    fun p hpH q hqP hpq => let ⟨_, ξ, hξH', hξp⟩ := (hMemH p).mp hpH
      (hMemH q).mpr ⟨hqP, ξ, hξH', poset.le_trans hξp hpq⟩,
    fun p hpH q hqH => by
      obtain ⟨_, ξ, hξH', hξp⟩ := (hMemH p).mp hpH
      obtain ⟨_, η, hηH', hηq⟩ := (hMemH q).mp hqH
      obtain ⟨ζ, hζH', hζξ, hζη⟩ := hH'Dir ξ hξH' η hηH'
      have hζP : apply π ζ ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1
        (pair_apply_mem (isFunction_of_isFunc hπFunc)
          ((dom_eq_of_isFunc hπFunc).symm ▸ hH'Sub hζH')))).2
      exact ⟨apply π ζ, (hMemH _).mpr ⟨hζP, ζ, hζH', poset.le_refl _ hζP⟩,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') ξ (hH'Sub hξH')).mp hζξ) hξp,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') η (hH'Sub hηH')).mp hζη) hηq⟩,
    fun D hD𝒟 => ?_⟩
  obtain ⟨γ, hγ1, hγCov⟩ := hECov D hD𝒟
  let Eγ := ZFSet.sep (fun ξ => ZFSet.pair γ ξ ∈ E) (aleph1In M.carrier)
  have hEγM : Eγ ∈ (M.extend Pα hGα).carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) :=
      PureDelta0.pair_mem 1 0 2
    have hD1 := hRaw.toDefinable1 (M := (M.extend Pα hGα).carrier) [γ, E] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact subset_genericExtension Pα hGα.toIsFilter.one_mem (TransitiveModel.trans hω1M hγ1)
      · exact hEMGa)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension Pα hGα.toIsFilter.one_mem hω1M)
  have hEγDense : ∀ ξ ∈ aleph1In M.carrier,
      ∃ η ∈ Eγ, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ le := by
    intro ξ hξ; obtain ⟨η, hη1, hγη, hηξ⟩ := hEDense γ hγ1 ξ hξ
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hη1, hγη⟩, hη1, hηξ⟩
  obtain ⟨ξ, hξH', hξEγ⟩ := hH'Dense Eγ hEγM hEγDense
  have hξP : apply π ξ ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1
    (pair_apply_mem (isFunction_of_isFunc hπFunc)
      ((dom_eq_of_isFunc hπFunc).symm ▸ hH'Sub hξH')))).2
  exact ⟨apply π ξ, (hMemH _).mpr ⟨hξP, ξ, hξH', poset.le_refl _ hξP⟩,
    hγCov ξ (hH'Sub hξH') (ZFSet.mem_sep.mp hξEγ).2⟩

/-- Any unbounded subset `S ⊆ lmaLambda M` in `M` has size `lmaLambda M` (`lmaLambda M ↪ S`). -/
private theorem lma_unbounded_inj_lambda {S : ZFSet.{u}}
    (hSM : S ∈ M) (hSSub : S ⊆ lmaLambda M)
    (hUnb : ∀ α₀ ∈ lmaLambda M, ∃ α ∈ S, α₀ ∈ α) :
    HasInjectionIn M (lmaLambda M) S := by
  have hNotInj : ¬ HasInjectionIn M S (alephOmegaIn M) := by
    intro hSInj
    have hUInj : HasInjectionIn M (ZFSet.sUnion S) (alephOmegaIn M) :=
      lma_hasInjectionIn_sUnion_of_alephOmega hSM hSInj fun γ hγ =>
        hasInjectionIn_of_mem_cardSuccIn alephOmegaIn_mem (hSSub hγ)
    have hUnionInj : HasInjectionIn M (S ∪ ZFSet.sUnion S) (alephOmegaIn M) :=
      lma_hasInjectionIn_union_alephOmega hSM (TransitiveModel.sUnion_mem hSM) hSInj hUInj
    have hEx : ∃ β ∈ lmaLambda M, β ∉ S ∪ ZFSet.sUnion S := by
      by_contra hAll; push Not at hAll
      exact lma_not_hasInjectionIn_lmaLambda_alephOmega (M := M)
        (hasInjectionIn_trans lmaLambda_mem
          (TransitiveModel.union_mem hSM (TransitiveModel.sUnion_mem hSM)) alephOmegaIn_mem
          (hasInjectionIn_of_subset lmaLambda_mem hAll) hUnionInj)
    obtain ⟨β, hβL, hβNot⟩ := hEx
    obtain ⟨α, hαS, hβα⟩ := hUnb β hβL
    exact hβNot (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨α, hαS, hβα⟩)))
  exact hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hSM alephOmegaIn_mem hNotInj

/-- Surjection `dec : ω₁^M ↠ rndBinSeqs` in `M` with `dec ∅ = ∅`. -/
private theorem lma_cohen_decode :
    ∃ dec ∈ M, ZFSet.IsFunc (aleph1In M) rndBinSeqs.{u} dec ∧
      apply dec ∅ = ∅ ∧
      ∀ s ∈ rndBinSeqs.{u}, ∃ ξ ∈ aleph1In M, apply dec ξ = s := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hBM : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty x hx).elim⟩⟩
  obtain ⟨surj, hSurjM, hSurjFunc, hSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hBM hW h0B isCountableIn_rndBinSeqs
  let dec := ZFSet.sep (fun pr =>
    ∃ ξ ∈ aleph1In M, ∃ s ∈ rndBinSeqs.{u}, pr = ZFSet.pair ξ s ∧
      ((∃ n ∈ ZFSet.omega.{u}, ξ = insert n n ∧ ZFSet.pair n s ∈ surj) ∨
       (¬ (∃ n ∈ ZFSet.omega.{u}, ξ = insert n n) ∧ s = ∅)))
    (ZFSet.prod (aleph1In M) rndBinSeqs.{u})
  have hDecM : dec ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair ξ s ∧
          ((∃ n ∈ ρ 3, ((∀ z ∈ ξ, z = n ∨ z ∈ n) ∧ n ∈ ξ ∧ ∀ z ∈ n, z ∈ ξ) ∧
              ZFSet.pair n s ∈ ρ 4) ∨
           (¬ (∃ n ∈ ρ 3, (∀ z ∈ ξ, z = n ∨ z ∈ n) ∧ n ∈ ξ ∧ ∀ z ∈ n, z ∈ ξ) ∧ s = ∅))) :=
      let pSucc := (PureDelta0.ball 2 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        ((PureDelta0.mem 0 2).and (PureDelta0.ball 0 (PureDelta0.mem 0 3)))
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 5 (pSucc.and (PureDelta0.pair_mem 0 1 7))).or
         ((PureDelta0.bex 5 pSucc).not.and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, rndBinSeqs.{u}, ZFSet.omega.{u}, surj]
      (by simp [hω1M, hBM, hW, hSurjM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hω1M hBM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun s =>
      and_congr_right fun _ => and_congr_right fun _ => ?_
    have hInsIff : ∀ n, ((∀ z ∈ ξ, z = n ∨ z ∈ n) ∧ n ∈ ξ ∧ ∀ z ∈ n, z ∈ ξ) ↔ ξ = insert n n :=
      fun n => ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
        rw [ZFSet.mem_insert_iff]
        exact ⟨h1 z, fun h => h.elim (fun he => he ▸ h2) (h3 z)⟩,
        fun h => h ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
          fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    exact or_congr
      (exists_congr fun n => and_congr_right fun _ => and_congr_left fun _ => hInsIff n)
      (and_congr_left fun _ => not_congr
        (exists_congr fun n => and_congr_right fun _ => hInsIff n))
  have hInsInj : ∀ n₁ ∈ ZFSet.omega.{u}, ∀ n₂ ∈ ZFSet.omega.{u},
      insert n₁ n₁ = insert n₂ n₂ → n₁ = n₂ := by
    intro n₁ hn₁ n₂ hn₂ hEq
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hn₂
    have hk : k₁ + 1 = k₂ + 1 := zfNat_injective hEq
    exact congrArg zfNat (Nat.succ.inj hk)
  have hDecFunc : ZFSet.IsFunc (aleph1In M) rndBinSeqs.{u} dec := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hSucc : ∃ n ∈ ZFSet.omega.{u}, ξ = insert n n
    · obtain ⟨n, hnW, rfl⟩ := hSucc
      obtain ⟨s, hns, hsU⟩ := hSurjFunc.2 n hnW
      have hsB := (ZFSet.pair_mem_prod.mp (hSurjFunc.1 hns)).2
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hsB⟩, insert n n, hξ, s, hsB,
        rfl, Or.inl ⟨n, hnW, rfl, hns⟩⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, _, _, hpr, (⟨n', hn'W, hInsEq, hn's'⟩ | ⟨hNo, _⟩)⟩ := ZFSet.mem_sep.mp hs'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
        have hnEq := hInsInj n' hn'W n hnW hInsEq.symm
        exact hsU s' (hnEq ▸ hn's')
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr; exact (hNo ⟨n, hnW, rfl⟩).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0B⟩, ξ, hξ, ∅, h0B, rfl,
        Or.inr ⟨hSucc, rfl⟩⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, _, _, hpr, (⟨n, hnW, hInsEq, _⟩ | ⟨_, rfl⟩)⟩ := ZFSet.mem_sep.mp hs'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr; exact (hSucc ⟨n, hnW, hInsEq⟩).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr; rfl
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hDec0 : apply dec ∅ = ∅ := by
    apply apply_eq_of_mem (isFunction_of_isFunc hDecFunc)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, h0B⟩, ∅, h01, ∅, h0B, rfl,
      Or.inr ⟨fun ⟨n, _, hEq⟩ => ZFSet.notMem_empty n (hEq.symm ▸ ZFSet.mem_insert n n), rfl⟩⟩
  refine ⟨dec, hDecM, hDecFunc, hDec0, fun s hsB => ?_⟩
  obtain ⟨n, hnW, hns⟩ := hSurj s hsB
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
  have hIns1 : insert (zfNat.{u} k) (zfNat.{u} k) ∈ aleph1In M :=
    omega_subset_alephNatIn 1 (zfNat_mem_omega (k + 1))
  refine ⟨insert (zfNat k) (zfNat k), hIns1, apply_eq_of_mem (isFunction_of_isFunc hDecFunc) ?_⟩
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hIns1, hsB⟩, _, hIns1, s, hsB, rfl,
    Or.inl ⟨zfNat k, zfNat_mem_omega k, rfl, hns⟩⟩

/-- Ground-model Cohen-real nice preorder `F_cohen ∈ lmaNicePreorders M` built from `dec`:
`ξ ≤ η ↔ apply dec η ⊆ apply dec ξ`, which is `LMAStageGood` at every stage `α ∈ lmaLambda M`. -/
private theorem lma_cohen_nice (M : CTM.{u}) {book dec : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hDecM : dec ∈ M.carrier)
    (hDecFunc : ZFSet.IsFunc (aleph1In M.carrier) rndBinSeqs.{u} dec)
    (hDec0 : apply dec ∅ = ∅) :
    ∃ F ∈ lmaNicePreorders M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
        (K : Set ZFSet.{u}),
        IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K → ∀ (ξ η : ZFSet.{u}),
        ZFSet.pair ξ η ∈ fsEvalRel M.carrier F
            (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) ↔
          ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ) ∧
      (∀ α ∈ lmaLambda M.carrier, LMAStageGood M.carrier α (lmaIterLe M.carrier book α) F) := by
  have : TransitiveModel M.carrier := M.model
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hP11M := TransitiveModel.prod_mem hω1M hω1M
  have hDomM := fsDomain_mem (M := M.carrier) lmaLambda_mem
  have hCntM := cntSubsetsIn_mem hDomM
  let E0 : ZFSet.{u} := ∅
  let E1 : ZFSet.{u} := {∅}
  have hE0Cnt : E0 ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (lmaLambda M.carrier)) :=
    (mem_cntSubsetsIn hDomM).mpr ⟨TransitiveModel.empty_mem _, ZFSet.empty_subset _,
      isCountableIn_empty⟩
  have hE1Cnt : E1 ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (lmaLambda M.carrier)) := by
    refine (mem_cntSubsetsIn hDomM).mpr
      ⟨TransitiveModel.singleton_mem (TransitiveModel.empty_mem _),
      fun x hx => (ZFSet.mem_singleton.mp hx) ▸ empty_mem_fsDomain lmaLambda_mem, ?_⟩
    exact hasInjectionIn_of_subset (TransitiveModel.singleton_mem (TransitiveModel.empty_mem _))
      fun x hx => (ZFSet.mem_singleton.mp hx) ▸ ZFSet.omega_zero
  let PairE : ZFSet.{u} := {E0, E1}
  have hPairEM : PairE ∈ M.carrier := TransitiveModel.insert_mem (TransitiveModel.empty_mem _)
    (TransitiveModel.singleton_mem (TransitiveModel.singleton_mem (TransitiveModel.empty_mem _)))
  let F := ZFSet.sep (fun pr =>
    ∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier,
      ∃ u ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), u = ZFSet.pair ξ η ∧
        ∃ S ∈ PairE, pr = ZFSet.pair u S ∧
          ∃ s₁ ∈ rndBinSeqs.{u}, ZFSet.pair ξ s₁ ∈ dec ∧
            ∃ s₂ ∈ rndBinSeqs.{u}, ZFSet.pair η s₂ ∈ dec ∧
              ((s₂ ⊆ s₁ ∧ S = E1) ∨ (¬ (s₂ ⊆ s₁) ∧ S = E0)))
    (ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) PairE)
  have hFM : F ∈ M.carrier := by
    have hE0M : E0 ∈ M.carrier := TransitiveModel.empty_mem _
    have hE1M : E1 ∈ M.carrier := TransitiveModel.singleton_mem hE0M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ∃ u ∈ ρ 2, u = ZFSet.pair ξ η ∧
          ∃ S ∈ ρ 3, ρ 0 = ZFSet.pair u S ∧
            ∃ s₁ ∈ ρ 4, ZFSet.pair ξ s₁ ∈ ρ 5 ∧
              ∃ s₂ ∈ ρ 4, ZFSet.pair η s₂ ∈ ρ 5 ∧
                (((∀ z ∈ s₂, z ∈ s₁) ∧ S = ρ 6) ∨ (¬ (∀ z ∈ s₂, z ∈ s₁) ∧ S = ρ 7))) :=
      let pSub := PureDelta0.ball 0 (PureDelta0.mem 0 2)
      let pBody := (pSub.and (PureDelta0.eq 2 12)).or (pSub.not.and (PureDelta0.eq 2 13))
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 4).and
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 4 0 10).and
            (PureDelta0.bex 9 ((PureDelta0.pair_mem 4 0 11).and pBody)))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
        PairE, rndBinSeqs.{u}, dec, E1, E0]
      (by simp [hω1M, hP11M, hPairEM, hBM, hDecM, hE1M, hE0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ, ZFSet.subset_def]) (TransitiveModel.prod_mem hP11M hPairEM)
  have hFFunc : ZFSet.IsFunc (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier (fsDomain M.carrier (lmaLambda M.carrier))) F := by
    refine ⟨fun pr hpr => ?_, fun u hu => ?_⟩
    · obtain ⟨u, hu, S, hSP, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      refine ZFSet.pair_mem_prod.mpr ⟨hu, ?_⟩
      rcases ZFSet.mem_pair.mp hSP with rfl | rfl
      · exact hE0Cnt
      · exact hE1Cnt
    · obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp hu
      have hξd := pair_apply_mem (isFunction_of_isFunc hDecFunc)
        ((dom_eq_of_isFunc hDecFunc).symm ▸ hξ)
      have hηd := pair_apply_mem (isFunction_of_isFunc hDecFunc)
        ((dom_eq_of_isFunc hDecFunc).symm ▸ hη)
      have hs₁B := apply_mem_codomain hDecFunc hξ
      have hs₂B := apply_mem_codomain hDecFunc hη
      by_cases hSub : apply dec η ⊆ apply dec ξ
      · refine ⟨E1, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_pair.mpr (Or.inr rfl)⟩,
          ξ, hξ, η, hη, _, hu, rfl, E1, ZFSet.mem_pair.mpr (Or.inr rfl), rfl,
          _, hs₁B, hξd, _, hs₂B, hηd, Or.inl ⟨hSub, rfl⟩⟩, fun S' hS' => ?_⟩
        obtain ⟨_, ξ', _, η', _, u', _, hu', S'', _, hpr, s₁', _, hξ'd, s₂', _, hη'd, hCase⟩ :=
          ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
        have hs1Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hξ'd).symm
        have hs2Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hη'd).symm
        rcases hCase with ⟨_, rfl⟩ | ⟨hNo, _⟩
        · rfl
        · exact (hNo (hs1Eq ▸ hs2Eq ▸ hSub)).elim
      · refine ⟨E0, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_pair.mpr (Or.inl rfl)⟩,
          ξ, hξ, η, hη, _, hu, rfl, E0, ZFSet.mem_pair.mpr (Or.inl rfl), rfl,
          _, hs₁B, hξd, _, hs₂B, hηd, Or.inr ⟨hSub, rfl⟩⟩, fun S' hS' => ?_⟩
        obtain ⟨_, ξ', _, η', _, u', _, hu', S'', _, hpr, s₁', _, hξ'd, s₂', _, hη'd, hCase⟩ :=
          ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
        have hs1Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hξ'd).symm
        have hs2Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hη'd).symm
        rcases hCase with ⟨hYes, _⟩ | ⟨_, rfl⟩
        · exact (hSub (hs1Eq ▸ hs2Eq ▸ hYes)).elim
        · rfl
  have hFN : F ∈ lmaNicePreorders M.carrier :=
    (TransitiveModel.mem_funsIn hP11M hCntM).mpr ⟨hFM, hFFunc⟩
  have hFApp : ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      (apply dec η ⊆ apply dec ξ → apply F (ZFSet.pair ξ η) = E1) ∧
      (¬ apply dec η ⊆ apply dec ξ → apply F (ZFSet.pair ξ η) = E0) := by
    intro ξ hξ η hη
    have hu := ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hu)
    obtain ⟨_, ξ', _, η', _, u', _, hu', S', _, hpr, s₁', _, hξ'd, s₂', _, hη'd, hCase⟩ :=
      ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, hSEq⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
    have hs1Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hξ'd).symm
    have hs2Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hη'd).symm
    rcases hCase with ⟨hYes, rfl⟩ | ⟨hNo, rfl⟩
    · exact ⟨fun _ => hSEq, fun hN => (hN (hs1Eq ▸ hs2Eq ▸ hYes)).elim⟩
    · exact ⟨fun hY => ((hs1Eq ▸ hs2Eq ▸ hNo) hY).elim, fun _ => hSEq⟩
  have hEvalIff : ∀ (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
      (K : Set ZFSet.{u})
      (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) (ξ η : ZFSet.{u}),
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier F
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) ↔
        ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ := by
    intro α hα K hK ξ η
    rw [mem_fsEvalRel]
    refine and_congr_right fun hξ => and_congr_right fun hη => ?_
    by_cases hSub : apply dec η ⊆ apply dec ξ
    · rw [(hFApp ξ hξ η hη).1 hSub]
      exact ⟨fun _ => hSub, fun _ => ⟨∅, ZFSet.mem_singleton.mpr rfl,
        (mem_genericSet hK.toIsFilter.subset).mpr hK.toIsFilter.one_mem⟩⟩
    · rw [(hFApp ξ hξ η hη).2 hSub]
      exact ⟨fun ⟨t, ht0, _⟩ => (ZFSet.notMem_empty t ht0).elim, fun h => (hSub h).elim⟩
  refine ⟨F, hFN, hEvalIff, fun α hαL => ?_⟩
  have hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαL
  have hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F :=
    (lmaIter_isPreorder_iff M hBookM hBookFunc hαIns hFN).mpr fun K hK =>
      ⟨fun ξ hξ => (hEvalIff α hαIns K hK ξ ξ).mpr ⟨hξ, hξ, fun _ h => h⟩,
       fun ξ hξ => (hEvalIff α hαIns K hK ξ ∅).mpr
         ⟨hξ, omega_subset_alephNatIn 1 (zfNat_mem_omega 0), hDec0.symm ▸ ZFSet.empty_subset _⟩,
       fun ξ η ζ h1 h2 =>
         let ⟨hξ, _, hSub1⟩ := (hEvalIff α hαIns K hK ξ η).mp h1
         let ⟨_, hζ, hSub2⟩ := (hEvalIff α hαIns K hK η ζ).mp h2
         (hEvalIff α hαIns K hK ξ ζ).mpr ⟨hξ, hζ, fun _ h => hSub1 (hSub2 h)⟩⟩
  have hCCC : LMAIsCCC M.carrier α (lmaIterLe M.carrier book α) F := by
    refine (lmaIter_isCCC_iff M hBookM hBookFunc hαIns hFN hPre
      (lmaIter_hasCCC M hBookM hBookFunc α hαIns)).mpr fun K hK A hAM hAAnti => ?_
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
    let MK := (M.extend Pα hK).carrier
    have : TransitiveModel MK := (M.extend Pα hK).model
    have hSubMK : M.carrier ⊆ MK := fun _ h => subset_genericExtension Pα hK.toIsFilter.one_mem h
    obtain ⟨gB, hgBM, hgBInj⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
    have hAInjB : HasInjectionIn MK A rndBinSeqs.{u} := by
      let decA := ZFSet.sep (fun pr => ∃ ξ ∈ A, ∃ s ∈ rndBinSeqs.{u},
        pr = ZFSet.pair ξ s ∧ ZFSet.pair ξ s ∈ dec) (ZFSet.prod A rndBinSeqs.{u})
      have hDecAM : decA ∈ MK := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ ξ ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair ξ s ∧ ZFSet.pair ξ s ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.pair_mem 1 0 5)))
        have hD1 := hRaw.toDefinable1 (M := MK) [A, rndBinSeqs.{u}, dec] (by
          simp only [List.mem_cons, List.not_mem_nil, or_false]
          rintro _ (rfl | rfl | rfl); exacts [hAM, hSubMK hBM, hSubMK hDecM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hAM (hSubMK hBM))
      refine ⟨decA, hDecAM, ⟨ZFSet.sep_subset, fun ξ hξA => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ s _ h1 h2 => ?_⟩
      · have hξ1 : ξ ∈ aleph1In M.carrier := hAAnti.1 hξA
        obtain ⟨s, hξs, hsU⟩ := hDecFunc.2 ξ hξ1
        have hsB := (ZFSet.pair_mem_prod.mp (hDecFunc.1 hξs)).2
        refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξA, hsB⟩, ξ, hξA, s, hsB, rfl,
          hξs⟩, fun s' hs' => ?_⟩
        obtain ⟨_, _, _, _, _, hpr, hξs'⟩ := ZFSet.mem_sep.mp hs'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr; exact hsU s' hξs'
      · obtain ⟨_, _, _, _, _, hpr1, h1d⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hpr2, h2d⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr2
        by_contra hNe
        have hEqDec : apply dec ξ₁ = apply dec ξ₂ :=
          (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) h1d).trans
            (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) h2d).symm
        exact hAAnti.2 ξ₁ hξ₁ ξ₂ hξ₂ hNe ⟨ξ₁, hAAnti.1 hξ₁,
          (hEvalIff α hαIns K hK ξ₁ ξ₁).mpr ⟨hAAnti.1 hξ₁, hAAnti.1 hξ₁, fun _ h => h⟩,
          (hEvalIff α hαIns K hK ξ₁ ξ₂).mpr ⟨hAAnti.1 hξ₁, hAAnti.1 hξ₂, fun _ h => hEqDec ▸ h⟩⟩
    exact hasInjectionIn_trans (M := MK) hAM (hSubMK hBM) TransitiveModel.omega_mem hAInjB
      ⟨gB, hSubMK hgBM, hgBInj⟩
  exact ⟨hPre, hCCC⟩

/-- Helper for `lmaIter_adds_lambda_reals`: if `α ∈ β` are both Cohen-real stages of `book`, then
the generic real added at stage `β` differs from the generic real added at stage `α`. -/
private theorem lma_cohen_stage_sep (M : CTM.{u})
    {book dec Fc α β : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hDecM : dec ∈ M.carrier)
    (hDecFunc : ZFSet.IsFunc (aleph1In M.carrier) rndBinSeqs.{u} dec)
    (hDecSurj : ∀ s ∈ rndBinSeqs.{u}, ∃ ξ ∈ aleph1In M.carrier, apply dec ξ = s)
    (hFcEval : ∀ (γ : ZFSet.{u}) (hγ : γ ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
      (K : Set ZFSet.{u}),
      IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc γ hγ) K → ∀ (ξ η : ZFSet.{u}),
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier Fc
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc γ hγ) K) ↔
        ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ)
    (hFcGood : ∀ γ ∈ lmaLambda M.carrier, LMAStageGood M.carrier γ (lmaIterLe M.carrier book γ) Fc)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hαL : α ∈ lmaLambda M.carrier) (hβL : β ∈ lmaLambda M.carrier)
    (hBookβ : apply book β = Fc) (hαβ : α ∈ β) :
    let PL := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)
    let GSet := genericSet PL G
    ZFSet.sep (fun n => ∃ p ∈ GSet, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
        ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s)
      ZFSet.omega.{u} ≠
    ZFSet.sep (fun n => ∃ p ∈ GSet, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ p ∧
        ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s)
      ZFSet.omega.{u} := by
  let hLIns : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let PL := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hLIns
  let GSet := genericSet PL G
  dsimp only
  intro hEqReal
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hLM : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h0M : zfNat.{u} 0 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  have hMemGSet : ∀ p, p ∈ GSet ↔ p ∈ G := fun _ => mem_genericSet hG.toIsFilter.subset
  let realOf (G' γ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n =>
    ∃ p ∈ G', ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair γ ξ ∈ p ∧
      ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s) ZFSet.omega.{u}
  change realOf GSet α = realOf GSet β at hEqReal
  let hβIns : β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hβL
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β hβIns
  let Gβ : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier β }
  have hβSub : β ⊆ lmaLambda M.carrier := fun _ h => isOrdinal_lmaLambda.isTransitive _ hβL h
  have hGβ : IsGeneric Pβ Gβ := lmaIter_generic_restrict hBookM hBookFunc hLIns hβIns hβSub hG
  let MGβ := (M.extend Pβ hGβ).carrier
  have hSubMGβ : M.carrier ⊆ MGβ := fun _ hx => subset_genericExtension Pβ hGβ.toIsFilter.one_mem hx
  let GβSet := genericSet Pβ Gβ
  have hGβSetM : GβSet ∈ MGβ := genericSet_mem_genericExtension Pβ hGβ.toIsFilter
  have hRestrGβ : ∀ p ∈ G, restrict p β ∈ Gβ :=
    (lmaIter_stage_filter_basic M hBookM hBookFunc hβL (hBookβ.symm ▸ hFcGood β hβL) hG).2.2.2.2.2
  have hRealEqGβ : realOf GSet α = realOf GβSet α := by
    ext n; simp only [realOf, ZFSet.mem_sep]
    refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨p, hpGSet, ξ, hξ1, hαξ, s, hsB, hξs, hn1⟩
      have hrGβ : restrict p β ∈ Gβ := hRestrGβ p ((hMemGSet p).mp hpGSet)
      exact ⟨restrict p β, (mem_genericSet hGβ.toIsFilter.subset).mpr hrGβ,
        ξ, hξ1, ZFSet.mem_sep.mpr ⟨hαξ, α, hαβ, ξ, mem_ran.mpr ⟨α, hαξ⟩, rfl⟩, s, hsB, hξs, hn1⟩
    · rintro ⟨p, hpGβSet, ξ, hξ1, hαξ, s, hsB, hξs, hn1⟩
      have hpGβ := (mem_genericSet hGβ.toIsFilter.subset).mp hpGβSet
      exact ⟨p, (hMemGSet p).mpr hpGβ.1, ξ, hξ1, hαξ, s, hsB, hξs, hn1⟩
  have hrαM : realOf GSet α ∈ MGβ := by
    rw [hRealEqGβ]
    have : TransitiveModel MGβ := (M.extend Pβ hGβ).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ZFSet.pair (ρ 3) ξ ∈ p ∧
          ∃ s ∈ ρ 4, ZFSet.pair ξ s ∈ ρ 5 ∧ ZFSet.pair (ρ 0) (ρ 6) ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 5 0 1).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.pair_mem 3 9 0)))))
    have hD1 := hRaw.toDefinable1 (M := MGβ)
      [GβSet, aleph1In M.carrier, α, rndBinSeqs.{u}, dec, zfNat.{u} 1]
      (by simp [hGβSetM, hSubMGβ hω1M,
        hSubMGβ (TransitiveModel.trans (M := M.carrier) hLM hαL),
        hSubMGβ hBM, hSubMGβ hDecM, hSubMGβ h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMGβ hWM)
  let D := ZFSet.sep (fun ξ =>
    ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧
      ∃ n ∈ ZFSet.omega.{u},
        (n ∈ realOf GSet α ∧ ZFSet.pair n (zfNat.{u} 0) ∈ s) ∨
        (n ∉ realOf GSet α ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s)) (aleph1In M.carrier)
  have hDM : D ∈ MGβ := by
    have : TransitiveModel MGβ := (M.extend Pβ hGβ).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ZFSet.pair (ρ 0) s ∈ ρ 2 ∧ ∃ n ∈ ρ 3,
          (n ∈ ρ 4 ∧ ZFSet.pair n (ρ 5) ∈ s) ∨ (¬ (n ∈ ρ 4) ∧ ZFSet.pair n (ρ 6) ∈ s)) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.bex 4 (((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 0 7 1)).or
          ((PureDelta0.mem 0 6).not.and (PureDelta0.pair_mem 0 8 1)))))
    have hD1 := hRaw.toDefinable1 (M := MGβ)
      [rndBinSeqs.{u}, dec, ZFSet.omega.{u}, realOf GSet α, zfNat.{u} 0, zfNat.{u} 1]
      (by simp [hSubMGβ hBM, hSubMGβ hDecM, hSubMGβ hWM, hrαM, hSubMGβ h0M, hSubMGβ h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMGβ hω1M)
  have hDDense : ∀ η ∈ aleph1In M.carrier, ∃ ξ ∈ D, ξ ∈ aleph1In M.carrier ∧
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book β) GβSet := by
    intro η hη1
    let s := apply dec η
    have hsB : s ∈ rndBinSeqs.{u} := apply_mem_codomain hDecFunc hη1
    obtain ⟨nW, hnW, hsFunc⟩ := mem_finSeqs.mp hsB
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    let b : ZFSet.{u} :=
      open Classical in if zfNat.{u} k ∈ realOf GSet α then zfNat.{u} 0 else zfNat.{u} 1
    have hb2 : b ∈ zfNat.{u} 2 := by
      dsimp only [b]; open Classical in split_ifs <;> exact zfNat_mem_iff.mpr (by omega)
    let s' := insert (ZFSet.pair (zfNat.{u} k) b) s
    have hs'B : s' ∈ rndBinSeqs.{u} := by
      refine mem_finSeqs.mpr
        ⟨zfNat (k + 1), zfNat_mem_omega (k + 1), fun pr hpr => ?_, fun i hi => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hpr with rfl | hprs
        · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self k), hb2⟩
        · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hprs)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩
      · rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
        · refine ⟨b, ZFSet.mem_insert _ _, fun y hy => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hEq | hys
          · exact (ZFSet.pair_inj.mp hEq).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsFunc.1 hys)).1).elim
        · obtain ⟨y, hiy, hyU⟩ := hsFunc.2 i hik
          refine ⟨y, ZFSet.mem_insert_of_mem _ hiy, fun y' hy' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hEq | hy's
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hEq).1 ▸ hik)).elim
          · exact hyU y' hy's
    obtain ⟨ξ, hξ1, hξDec⟩ := hDecSurj s' hs'B
    have hξd := hξDec ▸ pair_apply_mem (isFunction_of_isFunc hDecFunc)
      ((dom_eq_of_isFunc hDecFunc).symm ▸ hξ1)
    have hξD : ξ ∈ D := by
      refine ZFSet.mem_sep.mpr ⟨hξ1, s', hs'B, hξd, zfNat k, zfNat_mem_omega k, ?_⟩
      by_cases hkIn : zfNat.{u} k ∈ realOf GSet α
      · refine Or.inl ⟨hkIn, ?_⟩
        have hb0 : b = zfNat.{u} 0 := by open Classical in simp only [b, hkIn, ↓reduceIte]
        exact hb0 ▸ ZFSet.mem_insert _ _
      · refine Or.inr ⟨hkIn, ?_⟩
        have hb1 : b = zfNat.{u} 1 := by open Classical in simp only [b, hkIn, ↓reduceIte]
        exact hb1 ▸ ZFSet.mem_insert _ _
    refine ⟨ξ, hξD, hξ1, ?_⟩
    rw [hBookβ, hFcEval β hβIns Gβ hGβ ξ η]
    exact ⟨hξ1, hη1, fun z hz => hξDec.symm ▸ ZFSet.mem_insert_of_mem _ hz⟩
  obtain ⟨H, _, _, _, hMemH, _, hHDir, hHDense⟩ :=
    lmaIter_stage_generic_filter M hBookM hBookFunc hβL (hBookβ.symm ▸ hFcGood β hβL) hG
  obtain ⟨ξ, hξH, hξD⟩ := hHDense D hDM hDDense
  obtain ⟨hξ1, s, hsB, hξs, n, hnW, (⟨hnα, hn0⟩ | ⟨hnNotα, hn1⟩)⟩ := ZFSet.mem_sep.mp hξD
  · have hnβ : n ∈ realOf GSet β := hEqReal ▸ hnα
    obtain ⟨_, p₂, hp₂GSet, η, hη1, hβη, s₂, hs₂B, hηs₂, hn1⟩ := ZFSet.mem_sep.mp hnβ
    have hηH : η ∈ H := (hMemH η).mpr ⟨hη1, p₂, (hMemGSet p₂).mp hp₂GSet, hβη⟩
    obtain ⟨ζ, _, hζξ, hζη⟩ := hHDir ξ hξH η hηH
    rw [hBookβ, hFcEval β hβIns Gβ hGβ ζ ξ] at hζξ
    rw [hBookβ, hFcEval β hβIns Gβ hGβ ζ η] at hζη
    have hsEq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hξs).symm
    have hs₂Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hηs₂).symm
    have h0In : ZFSet.pair n (zfNat.{u} 0) ∈ apply dec ζ := hζξ.2.2 (hsEq ▸ hn0)
    have h1In : ZFSet.pair n (zfNat.{u} 1) ∈ apply dec ζ := hζη.2.2 (hs₂Eq ▸ hn1)
    obtain ⟨_, _, hζFunc⟩ := mem_finSeqs.mp (apply_mem_codomain hDecFunc hζξ.1)
    exact Nat.zero_ne_one (zfNat_injective ((isFunction_of_isFunc hζFunc).2 n _ _ h0In h1In))
  · obtain ⟨_, p₁, hp₁G, hβξ⟩ := (hMemH ξ).mp hξH
    have hnβ : n ∈ realOf GSet β := ZFSet.mem_sep.mpr ⟨hnW, p₁, (hMemGSet p₁).mpr hp₁G,
      ξ, hξ1, hβξ, s, hsB, hξs, hn1⟩
    exact hnNotα (hEqReal.symm ▸ hnβ)

/-- **The length-`ℵ_{ω+1}` iteration adds `ℵ_{ω+1}` distinct reals**: hitting the ground-model
Cohen-real preorder at unboundedly many stages below `λ = ℵ_{ω+1}` yields an injection
`λ ↪ 𝒫^{M[G]}(ω)` in the generic extension. -/
theorem lmaIter_adds_lambda_reals (M : CTM.{u})
    {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hBookHit : ∀ F ∈ lmaNicePreorders M.carrier, ∀ α₀ ∈ lmaLambda M.carrier,
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let MG := (M.extend
      (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier
    HasInjectionIn MG (lmaLambda M.carrier) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
  let hLIns : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let PL := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hLIns
  let MG := (M.extend PL hG).carrier
  dsimp only
  have hSubMG : M.carrier ⊆ MG := fun _ hx => subset_genericExtension PL hG.toIsFilter.one_mem hx
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hLM : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  obtain ⟨dec, hDecM, hDecFunc, hDec0, hDecSurj⟩ := lma_cohen_decode (M := M.carrier)
  obtain ⟨Fc, hFcN, hFcEval, hFcGood⟩ :=
    lma_cohen_nice M hBookM hBookFunc hDecM hDecFunc hDec0
  have hFcM : Fc ∈ M.carrier := TransitiveModel.trans (M := M.carrier) lmaNicePreorders_mem hFcN
  let S := ZFSet.sep (fun α => ZFSet.pair α Fc ∈ book) (lmaLambda M.carrier)
  have hSM : S ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M.carrier) [Fc, book]
      (by simp [hFcM, hBookM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hLM
  have hSInj : HasInjectionIn M.carrier (lmaLambda M.carrier) S :=
    lma_unbounded_inj_lambda (M := M.carrier) hSM ZFSet.sep_subset fun α₀ hα₀ => by
      obtain ⟨α, hαL, hα₀α, hApp⟩ := hBookHit Fc hFcN α₀ hα₀
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hαL, hApp ▸ pair_apply_mem (isFunction_of_isFunc hBookFunc)
        ((dom_eq_of_isFunc hBookFunc).symm ▸ hαL)⟩, hα₀α⟩
  let GSet := genericSet PL G
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension PL hG.toIsFilter
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem (M := MG)
  have hPowWMG : TransitiveModel.powersetIn MG ZFSet.omega.{u} ∈ MG :=
    TransitiveModel.powersetIn_mem (M := MG) hWMG
  let realOf (G' α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n =>
    ∃ p ∈ G', ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
      ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s) ZFSet.omega.{u}
  have hRealMem : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M.carrier ⊆ N →
      ∀ G' ∈ N, ∀ α ∈ N, realOf G' α ∈ N := by
    intro N _ hSubN G' hG'N α hαN
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ZFSet.pair (ρ 3) ξ ∈ p ∧
          ∃ s ∈ ρ 4, ZFSet.pair ξ s ∈ ρ 5 ∧ ZFSet.pair (ρ 0) (ρ 6) ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 5 0 1).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.pair_mem 3 9 0)))))
    have hD1 := hRaw.toDefinable1 (M := N)
      [G', aleph1In M.carrier, α, rndBinSeqs.{u}, dec, zfNat.{u} 1]
      (by simp [hG'N, hSubN hω1M, hαN, hSubN hBM, hSubN hDecM, hSubN h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubN hWM)
  let R := ZFSet.sep (fun pr =>
    ∃ α ∈ S, ∃ r ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u}, pr = ZFSet.pair α r ∧
      ∀ n ∈ ZFSet.omega.{u}, (n ∈ r ↔
        ∃ p ∈ GSet, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
          ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s))
    (ZFSet.prod S (TransitiveModel.powersetIn MG ZFSet.omega.{u}))
  have hRMG : R ∈ MG := by
    have : TransitiveModel MG := (M.extend PL hG).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair α r ∧
          ∀ n ∈ ρ 3, (n ∈ r ↔
            ∃ p ∈ ρ 4, ∃ ξ ∈ ρ 5, ZFSet.pair α ξ ∈ p ∧
              ∃ s ∈ ρ 6, ZFSet.pair ξ s ∈ ρ 7 ∧ ZFSet.pair n (ρ 8) ∈ s)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.pair_mem 4 0 1).and
            (PureDelta0.bex 11 ((PureDelta0.pair_mem 1 0 13).and
              (PureDelta0.pair_mem 3 14 0))))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [S, TransitiveModel.powersetIn MG ZFSet.omega.{u}, ZFSet.omega.{u}, GSet,
        aleph1In M.carrier, rndBinSeqs.{u}, dec, zfNat.{u} 1]
      (by simp [hSubMG hSM, hPowWMG, hWMG, hGSetMG, hSubMG hω1M, hSubMG hBM, hSubMG hDecM,
        hSubMG h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem (hSubMG hSM) hPowWMG)
  have hRChar : ∀ α ∈ S, ∀ r, ZFSet.pair α r ∈ R ↔ r = realOf GSet α := by
    intro α hαS r
    have hαMG : α ∈ MG := hSubMG (TransitiveModel.trans (M := M.carrier) hSM hαS)
    have hrPow : realOf GSet α ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u} :=
      (TransitiveModel.mem_powersetIn (M := MG) hWMG).mpr
        ⟨hRealMem MG hSubMG GSet hGSetMG α hαMG, ZFSet.sep_subset⟩
    constructor
    · intro hMem
      obtain ⟨_, α', _, r', hr'Pow, hpr, hIff⟩ := ZFSet.mem_sep.mp hMem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
      have hrSub := ((TransitiveModel.mem_powersetIn (M := MG) hWMG).mp hr'Pow).2
      ext n; rw [ZFSet.mem_sep]
      exact ⟨fun hn => ⟨hrSub hn, (hIff n (hrSub hn)).mp hn⟩, fun ⟨hnW, h⟩ => (hIff n hnW).mpr h⟩
    · rintro rfl
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαS, hrPow⟩, α, hαS, realOf GSet α,
        hrPow, rfl, fun n hnW => ?_⟩
      simp only [realOf, ZFSet.mem_sep, hnW, true_and]
  have hSInjPow : HasInjectionIn MG S (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
    refine ⟨R, hRMG, ⟨ZFSet.sep_subset, fun α hαS => ⟨realOf GSet α, (hRChar α hαS _).mpr rfl,
      fun r hr => (hRChar α hαS r).mp hr⟩⟩, fun α hαS β hβS r _ hαr hβr => ?_⟩
    have hEqR : realOf GSet α = realOf GSet β :=
      ((hRChar α hαS r).mp hαr).symm.trans ((hRChar β hβS r).mp hβr)
    have hαL := (ZFSet.mem_sep.mp hαS).1
    have hβL := (ZFSet.mem_sep.mp hβS).1
    have hαOrd := isOrdinal_lmaLambda.mem hαL
    have hβOrd := isOrdinal_lmaLambda.mem hβL
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hβOrd with hlt | heq | hgt
    · have hBookβ := apply_eq_of_mem (isFunction_of_isFunc hBookFunc) (ZFSet.mem_sep.mp hβS).2
      exact (lma_cohen_stage_sep M hBookM hBookFunc hDecM hDecFunc hDecSurj hFcEval hFcGood hG
        hαL hβL hBookβ hlt hEqR).elim
    · exact heq
    · have hBookα := apply_eq_of_mem (isFunction_of_isFunc hBookFunc) (ZFSet.mem_sep.mp hαS).2
      exact (lma_cohen_stage_sep M hBookM hBookFunc hDecM hDecFunc hDecSurj hFcEval hFcGood hG
        hβL hαL hBookα hgt hEqR.symm).elim
  obtain ⟨fS, hfSM, hfSInj⟩ := hSInj
  exact hasInjectionIn_trans (M := MG) (hSubMG hLM) (hSubMG hSM) hPowWMG
    ⟨fS, hSubMG hfSM, hfSInj⟩ hSInjPow

end LargeMAIteration

/-! ### Model 10: Large-Continuum `MA(ℵ₁)` Extension (`MA(ℵ₁) + ℵ_ω ≤ 𝔠 + ℵ₂ < 𝔠`) -/

/-- **Model 10 (`MA(ℵ₁) + ℵ_ω ≤ 𝔠 + ℵ₂ < 𝔠`)**: forcing with the length-`ℵ_{ω+1}` Solovay–Tennenbaum
finite-support ccc iteration `lmaIterPoset` over `L ⊨ GCH` yields a countable transitive model of
ZFC separating `MA(ℵ₁)` from `𝔠 = ℵ₂` and combining `MA(ℵ₁)` with `ℵ_ω ≤ 𝔠`:
- True: `MA(ℵ₁)`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`.
- False: `𝔠 = ℵ₂`, `CH`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `𝔰 = ℵ₁`, `𝔡 = ℵ₁`, binary Souslin tree, `♣*`,
  `♢`. -/
theorem exists_ctm_model10_ma_aleph1_large_continuum :
    ∃ M : CTM.{u},
      MartinAxiomAleph1In M.carrier ∧
      ContinuumGtAleph2In M.carrier ∧
      ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ¬ CHIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ ClubGuessingStarIn M.carrier ∧
      ¬ DiamondIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ :=
    lma_exists_bookkeeping_of_gch (M := M₀.carrier) hGCH
  let hLIns : lmaLambda M₀.carrier ∈ insert (lmaLambda M₀.carrier) (lmaLambda M₀.carrier) :=
    ZFSet.mem_insert _ _
  let PL := lmaIterPoset M₀.carrier book hBookM hBookFunc (lmaLambda M₀.carrier) hLIns
  have hCCC : HasCCC M₀.carrier PL :=
    lmaIter_hasCCC M₀ hBookM hBookFunc (lmaLambda M₀.carrier) hLIns
  obtain ⟨G, hG, _⟩ := exists_generic M₀ PL PL.one_mem_P
  let MG := (M₀.extend PL hG).carrier
  have hMA : MartinAxiomAleph1In MG :=
    lmaIter_satisfies_MA_aleph1 M₀ hBookM hBookFunc hBookHit hG
  have hLReals : HasInjectionIn MG (lmaLambda M₀.carrier)
      (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    lmaIter_adds_lambda_reals M₀ hBookM hBookFunc hBookHit hG
  have hAωEq : alephOmegaIn MG = alephOmegaIn M₀.carrier := ccc_alephOmegaIn_eq M₀ PL hCCC hG
  have hAωSubL : alephOmegaIn MG ⊆ lmaLambda M₀.carrier := fun x hx =>
    (isOrdinal_lmaLambda (M := M₀.carrier)).isTransitive _
      (alephOmegaIn_mem_lmaLambda (M := M₀.carrier)) (hAωEq ▸ hx)
  have hGeAω : ContinuumGeAlephOmegaIn MG :=
    hasInjectionIn_trans (M := MG) alephOmegaIn_mem
      (subset_genericExtension PL hG.toIsFilter.one_mem lmaLambda_mem)
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem hAωSubL) hLReals
  have hPowGeAω : PowerContinuumGeAlephOmegaIn MG :=
    continuumGeAlephOmegaIn_implies_powerContinuumGeAlephOmegaIn hGeAω
  have hGt2 : ContinuumGtAleph2In MG :=
    continuumGeAlephOmegaIn_implies_continuumGtAleph2In hGeAω
  have hNotC2 : ¬ ContinuumEqAleph2In MG :=
    continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hGeAω
  have hNotCH : ¬ CHIn MG :=
    continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hNotB1 : ¬ BoundingNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotS1 : ¬ SplittingNumberEqAleph1In MG := fun h =>
    hNotT1 (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In h)
  have hNotD1 : ¬ DominatingNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn MG :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub : ¬ ClubGuessingStarIn MG :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotDiam : ¬ DiamondIn MG := fun h => hNotCH (diamondIn_implies_chIn h)
  exact ⟨M₀.extend PL hG, hMA, hGt2, hGeAω, hPowGeAω, hNotC2, hNotCH, hNotB1, hNotT1, hNotS1,
    hNotD1, hNotST, hNotClub, hNotDiam⟩

end TopologyByExample.Forcing
