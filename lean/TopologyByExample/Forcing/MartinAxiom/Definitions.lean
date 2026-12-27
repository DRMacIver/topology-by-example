/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Support
public import TopologyByExample.Forcing.Combinatorics.TowerOfCH
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Towers
public import TopologyByExample.Forcing.MartinAxiom.Unions

/-!
# Splitting, pseudointersections and centred posets

Definitions inside a model of `𝔰 = ℵ₁`, `𝔭 = 𝔠`, of `σ`-centred posets and of Martin's axiom for
them. A `σ`-centred poset has the countable chain condition, and every infinite subset of `ω`
splits into two.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `𝔰 = ℵ₁` inside `M`: there exists a family `𝒮 ∈ M` of infinite subsets of `ω` of size
`≤ ℵ₁^M` such that every infinite `A ∈ 𝒫^M(ω)` is split by some `S ∈ 𝒮` (both `A ∩ S` and
`A \ S` are infinite). -/
def SplittingNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ 𝒮 ∈ M, (∀ S ∈ 𝒮, IsInfiniteSubOmega S) ∧ HasInjectionIn M 𝒮 (aleph1In M) ∧
    ∀ A ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
      ∃ S ∈ 𝒮, IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S)

/-- `ℱ ⊆ 𝒫^M(ω)` has the strong finite intersection property (SFIP) inside `M`: `ℱ` is nonempty
and every nonempty finite subset `F ⊆ ℱ` in `M` has infinite intersection. -/
def HasSFIPIn (M : Set ZFSet.{u}) [TransitiveModel M] (ℱ : ZFSet.{u}) : Prop :=
  ℱ ⊆ TransitiveModel.powersetIn M ZFSet.omega ∧ ℱ ≠ ∅ ∧
  ∀ F ∈ M, F ⊆ ℱ → F ≠ ∅ → IsFiniteIn M F →
    ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ∈ n ∧ ∀ X ∈ F, n ∈ X

/-- `𝔭 = 𝔠` inside `M`: every nonempty family `ℱ ∈ M` of subsets of `ω` of size `< 𝔠` with the
strong finite intersection property has an infinite pseudo-intersection in `M`. -/
def PseudoIntersectionNumberEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, ZFSet.IsOrdinal κ →
    ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ →
    ∀ ℱ ∈ M, HasInjectionIn M ℱ κ → HasSFIPIn M ℱ →
      ∃ P ∈ TransitiveModel.powersetIn M ZFSet.omega,
        IsInfiniteSubOmega P ∧ ∀ X ∈ ℱ, AlmostSubset P X

/-- A subset `C ⊆ poset.P` is centred in `M` if every finite subset `F ⊆ C` in `M` has a common
lower bound in `poset.P`. -/
def IsCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (C : ZFSet.{u}) : Prop :=
  C ⊆ poset.P ∧ ∀ F ∈ M, F ⊆ C → IsFiniteIn M F →
    ∃ q ∈ poset.P, ∀ p ∈ F, poset.Le q p

/-- A forcing poset `poset` is `σ`-centred in `M` if `poset.P` is covered by a countable family
`𝒞 ∈ M` of centred subsets of `poset.P`. -/
def IsSigmaCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∃ 𝒞 ∈ M, IsCountableIn M 𝒞 ∧ (∀ C ∈ 𝒞, IsCentredIn M poset C) ∧
    ∀ p ∈ poset.P, ∃ C ∈ 𝒞, p ∈ C

/-- Martin's Axiom for `σ`-centred forcing posets (`MA(σ-centred)`) inside `M`: for every
`σ`-centred forcing poset `poset` in `M` and every family `𝒟 ∈ M` of `< 𝔠`-many dense sets,
there exists a filter `H ∈ M` on `poset` meeting every `D ∈ 𝒟`. -/
def MartinAxiomSigmaCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), IsSigmaCentredIn M poset →
    ∀ 𝒟 ∈ M, ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) 𝒟 →
      (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-! ### Finite sets, `ω` and `σ`-centred posets -/

theorem isFiniteIn_sUnion_of_isFiniteIn {E : ZFSet.{u}} (hEM : E ∈ M)
    (hEFin : IsFiniteIn M E) (hMemFin : ∀ F ∈ E, IsFiniteIn M F) :
    IsFiniteIn M (ZFSet.sUnion E) := by
  obtain ⟨n, f, hfM, hfBij⟩ := hEFin
  induction n generalizing E f with
  | zero =>
    have hE0 : E = ∅ := ZFSet.ext fun x => ⟨fun hx => by
      obtain ⟨i, hi, _⟩ := hfBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim,
      fun hx => (ZFSet.notMem_empty _ hx).elim⟩
    rw [hE0, ZFSet.sUnion_empty]; exact isFiniteIn_empty
  | succ k ih =>
    obtain ⟨F₀, hF₀E, hE'M, hf'M, hf'Bij⟩ := isBijection_sdiff_singleton hEM hfM hfBij
    have hU' : IsFiniteIn M (ZFSet.sUnion (E \ {F₀})) :=
      ih hE'M (fun F hF => hMemFin F (ZFSet.mem_sdiff.mp hF).1) _ hf'M hf'Bij
    have hEq : ZFSet.sUnion E = F₀ ∪ ZFSet.sUnion (E \ {F₀}) := by
      ext z; simp only [ZFSet.mem_sUnion, ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_singleton]
      constructor
      · rintro ⟨F, hFE, hzF⟩
        by_cases hEq' : F = F₀
        · exact Or.inl (hEq' ▸ hzF)
        · exact Or.inr ⟨F, ⟨hFE, hEq'⟩, hzF⟩
      · rintro (hz | ⟨F, ⟨hFE, _⟩, hzF⟩)
        · exact ⟨F₀, hF₀E, hz⟩
        · exact ⟨F, hFE, hzF⟩
    rw [hEq]
    exact isFiniteIn_union (TransitiveModel.trans hEM hF₀E) (TransitiveModel.sUnion_mem hE'M)
      (hMemFin F₀ hF₀E) hU'

/-- Every `σ`-centred forcing poset has the countable chain condition in `M`. -/
theorem isSigmaCentredIn_implies_hasCCC (poset : ForcingPoset M)
    (hSC : IsSigmaCentredIn M poset) : HasCCC M poset := by
  obtain ⟨𝒞, h𝒞M, ⟨e, heM, heInj⟩, hCentred, hCov⟩ := hSC
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  intro A hAM ⟨hASub, hAAnti⟩
  -- Map each `p ∈ A` to the least `n ∈ ω` such that `∃ C ∈ 𝒞, (C, n) ∈ e ∧ p ∈ C`.
  let g := ZFSet.sep (fun pr => ∃ p ∈ A, ∃ n ∈ ZFSet.omega.{u}, pr = ZFSet.pair p n ∧
      (∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ p ∈ C) ∧
      ∀ m ∈ n, ∀ C ∈ 𝒞, ZFSet.pair C m ∈ e → p ∉ C) (ZFSet.prod A ZFSet.omega.{u})
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair p n ∧
          (∃ C ∈ ρ 3, ZFSet.pair C n ∈ ρ 4 ∧ p ∈ C) ∧
          ∀ m ∈ n, ∀ C ∈ ρ 3, ZFSet.pair C m ∈ ρ 4 → p ∉ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.mem 2 0))).and
         (PureDelta0.ball 0 (PureDelta0.ball 6
           ((PureDelta0.pair_mem 0 1 8).imp (PureDelta0.mem 3 0).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, ZFSet.omega, 𝒞, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hAM hW)
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ n hn h1 h2 => ?_⟩
  · obtain ⟨C₀, hC₀𝒞, hpC₀⟩ := hCov p (hASub hp)
    obtain ⟨n₀, hC₀n₀, _⟩ := heInj.1.2 C₀ hC₀𝒞
    have hn₀W := (ZFSet.pair_mem_prod.mp (heInj.1.1 hC₀n₀)).2
    let S : Set Ordinal.{u} :=
      { rk | ∃ n ∈ ZFSet.omega.{u}, rk = n.rank ∧ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ p ∈ C }
    obtain ⟨n, hnW, hnrk, C, hC𝒞, hCn, hpC⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨n₀.rank, n₀, hn₀W, rfl, C₀, hC₀𝒞, hC₀n₀, hpC₀⟩
    have hMin : ∀ m ∈ n, ∀ C' ∈ 𝒞, ZFSet.pair C' m ∈ e → p ∉ C' := fun m hm C' hC' hC'm hpC' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨m, isOrdinal_omega.isTransitive _ hnW hm, rfl, C', hC', hC'm, hpC'⟩
        (hnrk ▸ ZFSet.rank_lt_of_mem hm)
    refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hnW⟩, p, hp, n, hnW, rfl,
      ⟨C, hC𝒞, hCn, hpC⟩, hMin⟩, fun n' hn' => ?_⟩
    obtain ⟨_, _, _, _, hn'W, hpq, ⟨C', hC', hC'n', hpC'⟩, hMin'⟩ := ZFSet.mem_sep.mp hn'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn'W)
        (isOrdinal_omega.mem hnW) with hlt | heq | hgt
    · exact (hMin n' hlt C' hC' hC'n' hpC').elim
    · exact heq
    · exact (hMin' n hgt C hC𝒞 hCn hpC).elim
  · obtain ⟨_, _, _, _, _, hpq1, ⟨C₁, hC₁, hC₁n, hp₁C₁⟩, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hpq2, ⟨C₂, hC₂, hC₂n, hp₂C₂⟩, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
    have hCEq : C₁ = C₂ := heInj.2 C₁ hC₁ C₂ hC₂ n hn hC₁n hC₂n
    subst hCEq
    by_contra hne
    have hPairM : ({p₁, p₂} : ZFSet.{u}) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.trans hAM hp₁) (TransitiveModel.trans hAM hp₂)
    have hPairFin : IsFiniteIn M ({p₁, p₂} : ZFSet.{u}) := by
      have h1 : ({p₁, p₂} : ZFSet.{u}) = insert p₁ (insert p₂ ∅) := by
        ext z; simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton, insert_empty_eq]
      rw [h1]
      exact isFiniteIn_insert (TransitiveModel.trans hAM hp₁)
        (TransitiveModel.insert_mem (TransitiveModel.trans hAM hp₂) (TransitiveModel.empty_mem M))
        (isFiniteIn_insert (TransitiveModel.trans hAM hp₂) (TransitiveModel.empty_mem M)
          isFiniteIn_empty)
    obtain ⟨q, hqP, hqLe⟩ := (hCentred C₁ hC₁).2 {p₁, p₂} hPairM
      (fun z hz => (ZFSet.mem_pair.mp hz).elim (· ▸ hp₁C₁) (· ▸ hp₂C₂)) hPairFin
    exact hAAnti p₁ hp₁ p₂ hp₂ hne ⟨q, hqP, hqLe p₁ (ZFSet.mem_pair.mpr (Or.inl rfl)),
      hqLe p₂ (ZFSet.mem_pair.mpr (Or.inr rfl))⟩

/-- Parity function `par : ω → {0, 1}` in `M` with `par(n) = 0` for even `n` and `1` for odd `n`. -/
theorem exists_omega_parity :
    ∃ par ∈ M, IsFunction par ∧ dom par = ZFSet.omega ∧
      ∀ n : ℕ, apply par (zfNat.{u} n) = if n % 2 = 0 then ∅ else zfNat.{u} 1 := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let parStep : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if ∃ k ∈ n, n = insert k k ∧ ZFSet.pair k ∅ ∈ r then zfNat.{u} 1 else ∅
  have hParDef : Definable3 M (fun n r y => y = parStep n r) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ZFSet.pair k (ρ 3) ∈ ρ 1) ∧ ρ 2 = ρ 4) ∨
        ((∀ k ∈ ρ 0, ¬ (ρ 0 = insert k k ∧ ZFSet.pair k (ρ 3) ∈ ρ 1)) ∧
          ρ 2 = ρ 3)) :=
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
          simp only [hm, ↓reduceIte]
        exact mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, hVal ▸ rfl⟩
    have hModSucc : (n + 1) % 2 = 0 ↔ n % 2 ≠ 0 := by omega
    split_ifs with h1 h2 h2
    · exact (hModSucc.mp h2 (hIff.mp h1)).elim
    · rfl
    · rfl
    · exact (h1 (hIff.mpr (Classical.not_not.mp (mt hModSucc.mpr h2)))).elim

/-- Every infinite subset `A ⊆ ω` in `M` can be split into two disjoint infinite subsets in `M`
(its even- and odd-indexed elements in increasing order). -/
theorem exists_split_of_isInfiniteSubOmega {A : ZFSet.{u}}
    (hAM : A ∈ M) (hAInf : IsInfiniteSubOmega A) :
    ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
      S ⊆ A ∧ IsInfiniteSubOmega S ∧ IsInfiniteSubOmega (A \ S) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  -- Enumerate `A` in strictly increasing order `g : ω → A` via `wfRec`.
  let stepA : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun _ r =>
    open Classical in
    let P (x : ZFSet.{u}) : Prop := x ∈ A ∧ ∀ y ∈ ran r, y ∈ x
    if h : ∃ x, P x then
      let S : Set Ordinal.{u} := { γ | ∃ x, P x ∧ γ = x.rank }
      (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S
        (let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩)).toZFSet
    else ∅
  have hStepDef : Definable3 M (fun _ r y => y = stepA ∅ r) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ((ρ 2 ∈ ρ 3 ∧ (∀ z ∈ ran (ρ 1), z ∈ ρ 2)) ∧
          ∀ x ∈ ρ 2, ¬ (x ∈ ρ 3 ∧ ∀ z ∈ ran (ρ 1), z ∈ x)) ∨
        ((∀ x ∈ ρ 3, ¬ ∀ z ∈ ran (ρ 1), z ∈ x) ∧ ρ 2 = ∅)) :=
      ((((PureDelta0.mem 2 3).and (PureDelta0.ball_ran 1 (PureDelta0.mem 0 3))).and
        (PureDelta0.ball 2 (((PureDelta0.mem 0 4).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not))).or
       ((PureDelta0.ball 3 ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).not)).and
        (PureDelta0.isEmpty 2)))
    have hD := hRaw.toDefinable3 (M := M) [A] (by simp [hAM])
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    dsimp only [stepA]
    split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ A ∧ ∀ z ∈ ran (ρ 1), z ∈ x) ∧ γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem (hAInf.1 hx₀P.1)).toZFSet_rank_eq]
      rw [hMinEq]
      constructor
      · rintro (⟨hP2, hlt2⟩ | ⟨hno, _⟩)
        · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (hAInf.1 hP2.1))
            (isOrdinal_omega.mem (hAInf.1 hx₀P.1)) with hlt | heq | hgt
          · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨ρ 2, hP2, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
          · exact heq
          · exact (hlt2 x₀ hgt hx₀P).elim
        · exact (hno x₀ hx₀P.1 hx₀P.2).elim
      · rintro rfl
        exact Or.inl ⟨hx₀P, fun x hx hPx =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u}))
            S ⟨x, hPx, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hx)⟩
    · constructor
      · rintro (⟨hP2, _⟩ | ⟨_, h0⟩)
        · exact (h ⟨ρ 2, hP2⟩).elim
        · exact h0
      · intro h0; exact Or.inr ⟨fun x hx hall => h ⟨x, hx, hall⟩, h0⟩
  have hStepMem : ∀ n ∈ M, ∀ r ∈ M, stepA n r ∈ M := fun _ _ r _ => by
    dsimp only [stepA]
    split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ A ∧ ∀ z ∈ ran r, z ∈ x) ∧ γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem (hAInf.1 hx₀P.1)).toZFSet_rank_eq]
      exact hMinEq ▸ TransitiveModel.trans hAM hx₀P.1
    · exact TransitiveModel.empty_mem M
  have hStepDef' : Definable3 M (fun n r y => y = stepA n r) := hStepDef
  let g := wfRecGraph stepA ZFSet.omega
  have hgM : g ∈ M := wfRecGraph_mem hStepMem hStepDef' hW
  have hgFn : IsFunction g := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl
  have hgApp : ∀ n : ℕ, apply g (zfNat.{u} n) = wfRec stepA (zfNat.{u} n) := fun n =>
    apply_eq_of_mem hgFn (mem_wfRecGraph.mpr ⟨zfNat.{u} n, zfNat_mem_omega n, rfl⟩)
  have hgProps : ∀ n : ℕ, apply g (zfNat.{u} n) ∈ A ∧
      ∀ k < n, apply g (zfNat.{u} k) ∈ apply g (zfNat.{u} n) := by
    intro n; induction n using Nat.strongRecOn with
    | ind n ih =>
      have hB : ∃ B ∈ ZFSet.omega, ∀ y ∈ ran (wfRecGraph stepA (zfNat.{u} n)), y ∈ B := by
        cases n with
        | zero =>
          refine ⟨∅, ZFSet.omega_zero, fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy; obtain ⟨_, hk, _⟩ := mem_wfRecGraph.mp hky
          exact (ZFSet.notMem_empty _ hk).elim
        | succ m =>
          have hm := ih m (Nat.lt_succ_self m)
          refine ⟨insert (apply g (zfNat.{u} m)) (apply g (zfNat.{u} m)),
            ZFSet.omega_succ (hAInf.1 hm.1), fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy; obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hky
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hk')
          rw [← hgApp j]
          rcases Nat.lt_succ_iff_lt_or_eq.mp (zfNat_mem_iff.mp hk') with hlt | rfl
          · exact ZFSet.mem_insert_of_mem _ (hm.2 j hlt)
          · exact ZFSet.mem_insert _ _
      obtain ⟨B, hBW, hBgt⟩ := hB
      obtain ⟨x₁, hx₁A, hx₁B⟩ := hAInf.2 B hBW
      have hex : ∃ x, x ∈ A ∧ ∀ y ∈ ran (wfRecGraph stepA (zfNat.{u} n)), y ∈ x :=
        ⟨x₁, hx₁A, fun y hy =>
          (isOrdinal_omega.mem (hAInf.1 hx₁A)).isTransitive _ hx₁B (hBgt y hy)⟩
      rw [hgApp n, wfRec_eq]; dsimp only [stepA]; split_ifs with hcond
      swap; · exact (hcond hex).elim
      let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ A ∧
            ∀ y ∈ ran (wfRecGraph stepA (zfNat.{u} n)), y ∈ x) ∧ γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := hcond; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMinEq :
          (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem (hAInf.1 hx₀P.1)).toZFSet_rank_eq]
      rw [hMinEq]
      exact ⟨hx₀P.1, fun k hkn => hgApp k ▸ hx₀P.2 _ (mem_ran.mpr ⟨zfNat k,
        mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_iff.mpr hkn, rfl⟩⟩)⟩
  obtain ⟨par, hParM, hParFn, hParDom, hParVal⟩ := exists_omega_parity (M := M)
  -- Let `S = { x ∈ A | ∃ n ∈ ω, (n, x) ∈ g ∧ (n, 1) ∈ par }`.
  let S := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ g ∧
      ZFSet.pair n (zfNat.{u} 1) ∈ par) A
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ZFSet.pair n (ρ 0) ∈ ρ 2 ∧ ZFSet.pair n (ρ 3) ∈ ρ 4) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 5))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, g, zfNat.{u} 1, par] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact hgM
      · exact TransitiveModel.trans hW (zfNat_mem_omega 1)
      · exact hParM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hAM
  have hGge : ∀ n : ℕ, zfNat.{u} n ⊆ apply g (zfNat.{u} n) := by
    intro n; induction n with
    | zero => exact ZFSet.empty_subset _
    | succ n ih =>
      intro z hz
      have hlt := (hgProps (n + 1)).2 n (Nat.lt_succ_self n)
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
      · have hord := isOrdinal_omega.mem (hAInf.1 (hgProps (n + 1)).1)
        have hordn := isOrdinal_omega.mem (hAInf.1 (hgProps n).1)
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega n)) hordn
          with h1 | heq | h2
        · exact hord.isTransitive _ hlt h1
        · rwa [heq]
        · exact (ZFSet.mem_irrefl _ (ih h2)).elim
      · exact (isOrdinal_omega.mem (hAInf.1 (hgProps (n + 1)).1)).isTransitive _ hlt (ih hzn)
  have h1ne0 : zfNat.{u} 1 ≠ ∅ := fun h =>
    ZFSet.notMem_empty (zfNat.{u} 0) (h ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))
  refine ⟨S,
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, fun x hx => hAInf.1 (ZFSet.sep_subset hx)⟩,
    ZFSet.sep_subset, ⟨fun x hx => hAInf.1 (ZFSet.sep_subset hx), fun N hNW => ?_⟩,
    ⟨fun x hx => hAInf.1 (ZFSet.mem_sdiff.mp hx).1, fun N hNW => ?_⟩⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
    let m := 2 * k + 1
    have hMemG : ZFSet.pair (zfNat m) (apply g (zfNat m)) ∈ g :=
      hgApp m ▸ mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩
    have hMemPar : ZFSet.pair (zfNat m) (zfNat 1) ∈ par := by
      have h := pair_apply_mem hParFn (hParDom.symm ▸ zfNat_mem_omega m)
      rw [hParVal m] at h; simpa [m] using h
    refine ⟨apply g (zfNat m), ZFSet.mem_sep.mpr ⟨(hgProps m).1, zfNat m, zfNat_mem_omega m,
      hMemG, hMemPar⟩, hGge m (zfNat_mem_iff.mpr (by omega))⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hNW
    let m := 2 * k + 2
    refine ⟨apply g (zfNat m), ZFSet.mem_sdiff.mpr ⟨(hgProps m).1, fun hInS => ?_⟩,
      hGge m (zfNat_mem_iff.mpr (by omega))⟩
    obtain ⟨_, nW, hnW, hng, hnPar⟩ := ZFSet.mem_sep.mp hInS
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hnW
    have hgj : apply g (zfNat j) = apply g (zfNat m) := apply_eq_of_mem hgFn hng
    have hjm : j = m := by
      rcases Nat.lt_trichotomy j m with hlt | heq | hgt
      · exact (ZFSet.mem_irrefl _ (hgj ▸ (hgProps m).2 j hlt)).elim
      · exact heq
      · exact (ZFSet.mem_irrefl _ (hgj.symm ▸ (hgProps j).2 m hgt)).elim
    subst hjm
    have hPar0 := (apply_eq_of_mem hParFn hnPar).symm.trans (hParVal m)
    have hMod : m % 2 = 0 := by omega
    simp only [hMod, ↓reduceIte] at hPar0
    exact h1ne0 hPar0

end

end TopologyByExample.Forcing
