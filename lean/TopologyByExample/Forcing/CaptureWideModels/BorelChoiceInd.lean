/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceRun

/-!
# Countable hitting sets, pattern cells, and `ω`-iterated Borel choices

Second step of `notes/forcing/eight-models/guides.md` lines 71–116
("Borel choices"):

1. `exists_hits_countable_set`: from `CaptureTraces.Sections V X`, given any
   internal countable set `𝒯` of pairs `(zfNat n, T)` with
   `T ∈ borel V X (zfNat (n + 1))`, produces a **single** countable set
   `D ∈ V`, `D ⊆ X`, `IsCountableIn V D` hitting every `T` in `𝒯`.
2. `exists_fresh_hit_of_ne`: when a test `T` excludes the diagonal
   `apply t n = apply t i` (`i < n`), `Hits` forces a genuine witness
   `d ∈ D` outside `ran x`.
3. `borel_eq_const`: `{ t ∈ tuples V X (zfNat m) | apply t i = d }` is
   Borel for any `d ∈ X` (complement of `borel_ne_const`).
4. `borel_eq_coords`: `{ t ∈ tuples V X (zfNat m) | apply t i = apply t j }`
   is Borel (complement of `borel_ne_coords`).
5. `borel_notMem_set`: `{ t ∈ tuples V X (zfNat m) | apply t i ∉ D }` is
   Borel for any countable `D ⊆ X`.
6. `borel_mem_set`: `{ t ∈ tuples V X (zfNat m) | apply t i ∈ D }` is Borel
   for any countable `D ⊆ X`.
7. `borel_choice_zero_iter`: iterates `borel_choice_zero` along `n : ℕ`
   to choose Borel decision sets `Φ n ∈ borel V X (zfNat r)` for a countable
   sequence of requests simultaneously while maintaining positive FIP.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CaptureBorelStep

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V4 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Simultaneous countable hitting set from `Sections` -/

/-- From `Sections V X`, any internal countable family `𝒯` of pairs
`(n, T)` (`n ∈ ω`, `T ∈ borel V X (more n)`) admits a single countable set
`D ∈ V`, `D ⊆ X`, `IsCountableIn V D` hitting every `(n, T) ∈ 𝒯`. -/
theorem exists_hits_countable_set (hx : X ∈ V) (hsec : Sections V X)
    {𝒯 : ZFSet.{u}} (h𝒯m : 𝒯 ∈ V) (h𝒯cnt : IsCountableIn V 𝒯)
    (h𝒯sub : ∀ p ∈ 𝒯, ∃ n ∈ ZFSet.omega.{u}, ∃ T ∈ borel V X (more n),
      p = ZFSet.pair n T) :
    ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧
      ∀ p ∈ 𝒯, ∀ n T, p = ZFSet.pair n T → Hits n T D := by
  have hGood_def : Definable2 V fun p D ↦
      D ⊆ X ∧ IsCountableIn V D ∧
        ∃ n ∈ ZFSet.omega.{u}, ∃ T ∈ V, p = ZFSet.pair n T ∧ Hits n T D := by
    have _ := hx; have _ : ZFSet.omega.{u} ∈ V := omega_mem
    have hcnt := definable1_isCountableIn (M := V)
    zfdef [hcnt, def_hits]
  obtain ⟨f, hfm, hff, hfspec⟩ :=
    exists_selector_of_definable h𝒯m (powersetIn_mem hx) hGood_def fun p hp ↦ by
      obtain ⟨n, hn, T, hT, rfl⟩ := h𝒯sub p hp
      obtain ⟨D, hDm, hDX, hDc, hHits⟩ := hsec n hn T hT
      have hTm := TransitiveModel.trans
        (borel_mem _ hx _ (insert_mem (TransitiveModel.trans omega_mem hn)
          (TransitiveModel.trans omega_mem hn))) hT
      exact ⟨D, (mem_powersetIn hx).mpr ⟨hDm, hDX⟩, hDX, hDc, n, hn, T, hTm, rfl, hHits⟩
  let D := ZFSet.sUnion (ran f)
  have hDm : D ∈ V := sUnion_mem (ran_mem hfm)
  have hDX : D ⊆ X := fun x hxD ↦ by
    obtain ⟨E, hE, hxE⟩ := ZFSet.mem_sUnion.mp hxD
    obtain ⟨p, hpE⟩ := mem_ran.mp hE
    have hp𝒯 := (ZFSet.pair_mem_prod.mp (hff.1 hpE)).1
    exact (hfspec p hp𝒯).1 (by rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hpE])
  have hDc : IsCountableIn V D := by
    have hrc : IsCountableIn V (ran f) := countable_range h𝒯m h𝒯cnt hfm hff
    by_cases hne : ∃ E, E ∈ ran f
    · obtain ⟨E₀, hE₀⟩ := hne
      obtain ⟨g, hgm, hgr⟩ :=
        exists_funsIn_ran_eq_of_isCountableIn (ran_mem hfm) (ran_mem hfm) (fun _ h ↦ h) hrc hE₀
      obtain ⟨hgV, hgf⟩ := (mem_funsIn omega_mem (ran_mem hfm)).mp hgm
      have hEq : D = ZFSet.sUnion (ran g) := by change ZFSet.sUnion (ran f) = _; rw [hgr]
      rw [hEq]
      exact hasInjectionIn_sUnion_of_indexed_countable
        omega_mem hasInjectionIn_omega_prod_omega hgV (isFunction_of_isFunc hgf)
        (dom_eq_of_isFunc hgf) fun k hk ↦ by
          have hEg : apply g k ∈ ran f := hgr ▸ mem_ran.mpr ⟨k, CaptureVertices.graph hgf hk⟩
          obtain ⟨p, hpE⟩ := mem_ran.mp hEg
          have hp𝒯 := (ZFSet.pair_mem_prod.mp (hff.1 hpE)).1
          have h := (hfspec p hp𝒯).2.1
          rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hpE] at h
    · push Not at hne
      have : D = ∅ := ZFSet.ext fun z ↦
        ⟨fun h ↦ by obtain ⟨E, hE, _⟩ := ZFSet.mem_sUnion.mp h; exact (hne E hE).elim,
         fun h ↦ (ZFSet.notMem_empty z h).elim⟩
      rw [this]; exact isCountableIn_empty
  refine ⟨D, hDm, hDX, hDc, fun p hp n T hpEq t ht ↦ ?_⟩
  obtain ⟨-, -, n', -, T', -, hpEq', hHits⟩ := hfspec p hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hpEq')
  exact (hHits t ht).mono fun x hx' ↦
    ZFSet.mem_sUnion.mpr ⟨apply f p, mem_ran.mpr ⟨p, CaptureVertices.graph hff hp⟩, hx'⟩

/-- When `T` forces its last entry to differ from all earlier entries,
`Hits (zfNat n) T D` returns a genuine witness `d ∈ D`. -/
theorem exists_fresh_hit_of_ne (hx : X ∈ V) {n : ℕ} {T D x y : ZFSet.{u}}
    (hTsub : T ⊆ tuples V X (zfNat (n + 1)))
    (hHits : Hits (zfNat n) T D)
    (hxt : x ∈ tuples V X (zfNat n)) (hyX : y ∈ X)
    (hmem : snocTuple n x y ∈ T)
    (hne : ∀ u ∈ T, ∀ i ∈ zfNat n, apply u (zfNat n) ≠ apply u i) :
    ∃ d ∈ D, snocTuple n x d ∈ T := by
  obtain ⟨u, huT, hsame, hd_or⟩ := hHits (snocTuple n x y) hmem
  have huf := (mem_tuples hx (zfNat_mem_omega (n + 1))).mp (hTsub huT)
  have hdX : apply u (zfNat n) ∈ X :=
    apply_mem_codomain huf (zfNat_mem_iff.mpr (Nat.lt_succ_self n))
  have hueq : u = snocTuple n x (apply u (zfNat n)) := by
    have hsf := (mem_tuples hx (zfNat_mem_omega (n + 1))).mp (snocTuple_mem_tuples hx hxt hdX)
    refine func_ext huf hsf fun j hj ↦ ?_
    by_cases hjn : j ∈ zfNat n
    · rw [apply_snocTuple_lt hx hxt hdX hjn, ← hsame j hjn, apply_snocTuple_lt hx hxt hyX hjn]
    · obtain ⟨s, rfl⟩ := index_cases hj
      have hsn : s.val = n := by
        by_contra hne'; exact hjn (index_mem ⟨s.val, by omega⟩)
      rw [hsn, apply_snocTuple_last hx hxt hdX]
  rcases hd_or with hdD | ⟨i, hi, he⟩
  · exact ⟨apply u (zfNat n), hdD, hueq ▸ huT⟩
  · exfalso
    have := hne u huT i hi
    rw [he, hsame i hi] at this
    exact this rfl

/-! ### 2. Borel membership / equality helpers for pattern cells -/

/-- `{ t ∈ tuples V X (zfNat m) | apply t i = d }` is Borel for `d ∈ X`. -/
theorem borel_eq_const (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {m : ℕ} {i d : ZFSet.{u}} (hi : i ∈ zfNat m) (hd : d ∈ X) :
    ZFSet.sep (fun t ↦ apply t i = d) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hEq : ZFSet.sep (fun t ↦ apply t i = d) (tuples V X (zfNat m)) =
      neg (tuples V X (zfNat m))
        (ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m))) := by
    ext t; simp only [ZFSet.mem_sep, mem_neg]; tauto
  rw [hEq]
  exact (borel_closed hx (zfNat_mem_V4 m)).compl _ (borel_ne_const hx hreals hi hd)

/-- `{ t ∈ tuples V X (zfNat m) | apply t i = apply t j }` is Borel. -/
theorem borel_eq_coords (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {m : ℕ} {i j : ZFSet.{u}} (hi : i ∈ zfNat m) (hj : j ∈ zfNat m) :
    ZFSet.sep (fun t ↦ apply t i = apply t j) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hEq : ZFSet.sep (fun t ↦ apply t i = apply t j) (tuples V X (zfNat m)) =
      neg (tuples V X (zfNat m))
        (ZFSet.sep (fun t ↦ apply t i ≠ apply t j) (tuples V X (zfNat m))) := by
    ext t; simp only [ZFSet.mem_sep, mem_neg]; tauto
  rw [hEq]
  exact (borel_closed hx (zfNat_mem_V4 m)).compl _ (borel_ne_coords hx hreals hi hj)

/-- `{ t ∈ tuples V X (zfNat m) | apply t i ∉ D }` is Borel for countable `D ⊆ X`. -/
theorem borel_notMem_set (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {m : ℕ} {i D : ZFSet.{u}} (hi : i ∈ zfNat m)
    (hDm : D ∈ V) (hDX : D ⊆ X) (hDc : IsCountableIn V D) :
    ZFSet.sep (fun t ↦ apply t i ∉ D) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hBm := borel_mem _ hx _ (zfNat_mem_V4 m)
  have hTm := tuples_mem _ hx _ (zfNat_mem_V4 m)
  have him : i ∈ V := TransitiveModel.trans (zfNat_mem_V4 m) hi
  have hPm : ∀ d ∈ V,
      ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)) ∈ V :=
    fun _ _ ↦ sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm
  have hdef_d : Definable2 V fun S d ↦
      S = ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m)) := by
    have _ := hTm; have _ := him
    have h : Definable2 V fun S d ↦ ∀ t ∈ V, t ∈ S ↔
        t ∈ tuples V X (zfNat m) ∧ apply t i ≠ d := by zfdef [def_app, app_mem]
    exact h.of_iff fun ρ hρ ↦ by
      have hsm := hPm _ (hρ 1)
      constructor
      · intro hall; refine ZFSet.ext fun t ↦ ?_
        by_cases ht : t ∈ V
        · rw [hall t ht, ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
      · intro he t _; rw [he, ZFSet.mem_sep]
  let 𝒞 := ZFSet.sep (fun S ↦ ∃ d ∈ D,
    S = ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m))) (borel V X (zfNat m))
  have h𝒞m : 𝒞 ∈ V := sep_mem_of_definable (by zfdef [hdef_d]) hBm
  have h𝒞cnt : IsCountableIn V 𝒞 := by
    let g := ZFSet.pairSep (fun d S ↦
      S = ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m))) D 𝒞
    have hgm : g ∈ V := pairSep_mem (by zfdef [hdef_d]) hDm h𝒞m
    have hgf : ZFSet.IsFunc D 𝒞 g := by
      refine ⟨Filling.pairSep_subset, fun d hd ↦ ?_⟩
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hd,
        ZFSet.mem_sep.mpr ⟨borel_ne_const hx hreals hi (hDX hd), d, hd, rfl⟩, rfl⟩,
        fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
    have hran : ran g = 𝒞 := ZFSet.ext fun S ↦ by
      rw [mem_ran]
      constructor
      · rintro ⟨d, hdS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hdS)).2
      · intro hS
        obtain ⟨-, d, hd, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ⟨d, Filling.pair_mem_pairSep.mpr ⟨hd, hS, rfl⟩⟩
    rw [← hran]; exact countable_range hDm hDc hgm hgf
  have hEq : ZFSet.sep (fun t ↦ apply t i ∉ D) (tuples V X (zfNat m)) =
      ZFSet.sep (fun t ↦ ∀ S ∈ 𝒞, t ∈ S) (tuples V X (zfNat m)) := by
    ext t; simp only [ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ⟨fun hnt S hS ↦ ?_, fun hall hd ↦ ?_⟩
    · obtain ⟨-, d, hd, rfl⟩ := ZFSet.mem_sep.mp hS
      exact ZFSet.mem_sep.mpr ⟨ht, fun he ↦ hnt (he ▸ hd)⟩
    · exact (ZFSet.mem_sep.mp (hall _ (ZFSet.mem_sep.mpr
        ⟨borel_ne_const hx hreals hi (hDX hd), _, hd, rfl⟩))).2 rfl
  rw [hEq]; exact borel_sInter' hx (zfNat_mem_V4 m) h𝒞m ZFSet.sep_subset h𝒞cnt

/-- `{ t ∈ tuples V X (zfNat m) | apply t i ∈ D }` is Borel for countable `D ⊆ X`. -/
theorem borel_mem_set (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {m : ℕ} {i D : ZFSet.{u}} (hi : i ∈ zfNat m)
    (hDm : D ∈ V) (hDX : D ⊆ X) (hDc : IsCountableIn V D) :
    ZFSet.sep (fun t ↦ apply t i ∈ D) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hEq : ZFSet.sep (fun t ↦ apply t i ∈ D) (tuples V X (zfNat m)) =
      neg (tuples V X (zfNat m))
        (ZFSet.sep (fun t ↦ apply t i ∉ D) (tuples V X (zfNat m))) := by
    ext t; simp only [ZFSet.mem_sep, mem_neg]; tauto
  rw [hEq]
  exact (borel_closed hx (zfNat_mem_V4 m)).compl _
    (borel_notMem_set hx hreals hi hDm hDX hDc)

/-! ### 3. `ω`-iterated `m = 0` Borel choices -/

set_option linter.longDeclaration false in
/-- Recursive `m = 0` Borel choice along `ℕ`: given a base family `𝒞` of Borel
meet sets (all positive in `alg` at every `(a, u)`) that is closed under
combining two finite patterns into their meet, and a sequence `A : ℕ → ZFSet`
of parameter-`r` Borel requests, builds `Φ : ℕ → ZFSet` in `borel V X (zfNat r)`
such that every finite conjunction of `signedFiber (A i) (Φ i)` is
simultaneously positive with every member of `𝒞` at every `(a, u)`. -/
theorem borel_choice_zero_seq (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r : ℕ)
    (A : ℕ → ZFSet.{u}) (hA : ∀ k, A k ∈ borel V X (zfNat (r + ext)))
    {𝒞 : ZFSet.{u}}
    (h𝒞fip : ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
      M ∈ borel V X (zfNat (r + N + ext)) ∧
      ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
        alg.pos (r + N) M (concatTuple r N a u))
    (h𝒞_pair : ∀ p₁ ∈ 𝒞, ∀ p₂ ∈ 𝒞,
      ∀ N₁ M₁ N₂ M₂, p₁ = ZFSet.pair (zfNat N₁) M₁ → p₂ = ZFSet.pair (zfNat N₂) M₂ →
      ∀ a ∈ tuples V X (zfNat r), ∀ u₁ ∈ tuples V X (zfNat N₁), ∀ u₂ ∈ tuples V X (zfNat N₂),
      ∃ p ∈ 𝒞, ∃ N M, p = ZFSet.pair (zfNat N) M ∧
        ∃ u ∈ tuples V X (zfNat N),
          (∀ S ∈ borel V X (zfNat (r + ext)),
            alg.pos (r + N) (liftOuter V X r N ext S ∩ M) (concatTuple r N a u) →
            alg.pos (r + N₁) (liftOuter V X r N₁ ext S ∩ M₁) (concatTuple r N₁ a u₁) ∧
            alg.pos (r + N₂) (liftOuter V X r N₂ ext S ∩ M₂) (concatTuple r N₂ a u₂)))
    (h𝒟_ex : ∀ (k : ℕ) (S : ZFSet.{u}), S ∈ borel V X (zfNat (r + ext)) →
      ∃ 𝒟 ∈ V, IsCountableIn V 𝒟 ∧ 𝒟 ⊆ borel V X (zfNat r) ∧
        (∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
          badForMeet alg r N (liftOuter V X r N ext (A k) ∩
            (liftOuter V X r N ext S ∩ M)) ∈ 𝒟) ∧
        (∀ T ∈ 𝒟, ∃ p ∈ 𝒞, ∃ N : ℕ, ∃ M, p = ZFSet.pair (zfNat N) M ∧
          T = badForMeet alg r N (liftOuter V X r N ext (A k) ∩
            (liftOuter V X r N ext S ∩ M)))) :
    ∃ Φ : ℕ → ZFSet.{u}, (∀ k, Φ k ∈ borel V X (zfNat r)) ∧
      ∃ S : ℕ → ZFSet.{u},
        S 0 = tuples V X (zfNat (r + ext)) ∧
        (∀ k, S (k + 1) = signedFiber V X r ext (A k) (Φ k) ∩ S k) ∧
        ∀ k, S k ∈ borel V X (zfNat (r + ext)) ∧
        ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
          ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
            alg.pos (r + N) (liftOuter V X r N ext (S k) ∩ M) (concatTuple r N a u) := by
  -- Helper: `liftOuter` commutes with `∩`, `∪`, `neg`, and preserves `tuples`.
  have hlo_inter : ∀ N (S₁ S₂ : ZFSet.{u}),
      liftOuter V X r N ext (S₁ ∩ S₂) =
        liftOuter V X r N ext S₁ ∩ liftOuter V X r N ext S₂ := fun N S₁ S₂ ↦ by
    ext t; simp only [liftOuter, liftReq, ZFSet.mem_sep, ZFSet.mem_inter]; tauto
  have hlo_cov : ∀ N (S : ZFSet.{u}),
      liftOuter V X r N ext S ∪
        liftOuter V X r N ext (neg (tuples V X (zfNat (r + ext))) S) =
      tuples V X (zfNat (r + N + ext)) := fun N S ↦ by
    ext t; simp only [ZFSet.mem_union, liftOuter, liftReq, ZFSet.mem_sep, mem_neg]
    constructor
    · rintro (⟨ht, _⟩ | ⟨ht, _⟩) <;> exact ht
    · intro ht
      have hr : reindexTuple (r + N + ext) (r + 0 + ext)
          (slotMap r 0 0 N ext (Nat.zero_le N)) t ∈ tuples V X (zfNat (r + ext)) := by
        simpa using reindexTuple_mem_tuples hx (slotMap r 0 0 N ext (Nat.zero_le N)) ht
      by_cases hs : reindexTuple (r + N + ext) (r + 0 + ext)
          (slotMap r 0 0 N ext (Nat.zero_le N)) t ∈ S
      · exact .inl ⟨ht, hs⟩
      · exact .inr ⟨ht, hr, hs⟩
  -- Build a single step function `(k, S) ↦ (Ψ, signedFiber (A k) Ψ ∩ S)`.
  have hstep : ∀ (k : ℕ) (Sk : ZFSet.{u}),
      Sk ∈ borel V X (zfNat (r + ext)) →
      (∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
        ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
          alg.pos (r + N) (liftOuter V X r N ext Sk ∩ M) (concatTuple r N a u)) →
      ∃ Ψ ∈ borel V X (zfNat r),
        ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
          ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
            alg.pos (r + N)
              (liftOuter V X r N ext (signedFiber V X r ext (A k) Ψ ∩ Sk) ∩ M)
              (concatTuple r N a u) := by
    intro k Sk hSk hfip
    obtain ⟨𝒟, h𝒟m, h𝒟cnt, h𝒟sub, h𝒟_iff, h𝒟_back⟩ := h𝒟_ex k Sk hSk
    have hcr := borel_closed hx (zfNat_mem_V4 r)
    let Fail := ZFSet.sUnion 𝒟
    have hFail_b : Fail ∈ borel V X (zfNat r) := hcr.join 𝒟 h𝒟m h𝒟sub h𝒟cnt
    let Ψ := neg (tuples V X (zfNat r)) Fail
    refine ⟨Ψ, hcr.compl Fail hFail_b, fun p hp N M hpEq a ha u hu ↦ ?_⟩
    have hMb := (h𝒞fip p hp N M hpEq).1
    have hsf_congr : ∀ (hmem : a ∈ Ψ),
        alg.pos (r + N) (liftOuter V X r N ext (signedFiber V X r ext (A k) Ψ ∩ Sk) ∩ M)
          (concatTuple r N a u) ↔
        alg.pos (r + N) (liftOuter V X r N ext (A k) ∩ (liftOuter V X r N ext Sk ∩ M))
          (concatTuple r N a u) := fun hmem ↦ by
      refine alg.pos_congr (r + N) _ _ _ (concatTuple_mem_tuples hx ha hu) fun z hz ↦ ?_
      have hct := concatTuple_mem_tuples hx (concatTuple_mem_tuples hx ha hu) hz
      have hre : reindexTuple (r + N + ext) (r + 0 + ext)
          (slotMap r 0 0 N ext (Nat.zero_le N)) (concatTuple (r + N) ext (concatTuple r N a u) z) =
          concatTuple r ext a z := by
        have hf1 := (mem_tuples hx (zfNat_mem_omega (r + 0 + ext))).mp
          (reindexTuple_mem_tuples hx (slotMap r 0 0 N ext (Nat.zero_le N)) hct)
        have hf2 := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp
          (concatTuple_mem_tuples hx ha hz)
        refine func_ext hf1 hf2 fun i hi ↦ ?_
        obtain ⟨s, rfl⟩ := index_cases hi
        rw [apply_reindexTuple (slotMap r 0 0 N ext (Nat.zero_le N)) _ s]
        dsimp only [slotMap]
        by_cases h1 : s.val < r
        · rw [dite_eq_left h1]
          change apply (zfFinSeq (r + N + ext) fun t : Fin (r + N + ext) ↦
            if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
            else apply z (zfNat (t.val - (r + N)))) (zfNat s.val) = _
          rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left (by dsimp; omega)]
          change apply (zfFinSeq (r + N) fun t : Fin (r + N) ↦
            if t.val < r then apply a (zfNat t.val) else apply u (zfNat (t.val - r)))
            (zfNat s.val) = _
          rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left h1]
          change _ = apply (zfFinSeq (r + ext) fun t : Fin (r + ext) ↦
            if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
            (zfNat s.val)
          rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left h1]
        · rw [dite_eq_right h1, dite_eq_right (by omega : ¬ s.val < r + 0)]
          change apply (zfFinSeq (r + N + ext) fun t : Fin (r + N + ext) ↦
            if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
            else apply z (zfNat (t.val - (r + N)))) (zfNat (r + N + (s.val - (r + 0)))) = _
          rw [tuple_apply (i := ⟨r + N + (s.val - (r + 0)), by omega⟩),
            ite_eq_right (by omega : ¬ (r + N + (s.val - (r + 0)) < r + N))]
          change apply z (zfNat (r + N + (s.val - (r + 0)) - (r + N))) =
            apply (zfFinSeq (r + ext) fun t : Fin (r + ext) ↦
              if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
              (zfNat s.val)
          rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_right h1]
          congr 1; congr 1; dsimp; omega
      simp only [ZFSet.mem_inter, liftOuter, liftReq, ZFSet.mem_sep, hct, true_and, hre,
        signedFiber_pos_iff hx ha hz hmem]
      tauto
    have hsf_congr_neg : ∀ (hmem : a ∉ Ψ),
        alg.pos (r + N) (liftOuter V X r N ext (signedFiber V X r ext (A k) Ψ ∩ Sk) ∩ M)
          (concatTuple r N a u) ↔
        alg.pos (r + N) (liftOuter V X r N ext (neg (tuples V X (zfNat (r + ext))) (A k)) ∩
          (liftOuter V X r N ext Sk ∩ M))
          (concatTuple r N a u) := fun hmem ↦ by
      refine alg.pos_congr (r + N) _ _ _ (concatTuple_mem_tuples hx ha hu) fun z hz ↦ ?_
      have hct := concatTuple_mem_tuples hx (concatTuple_mem_tuples hx ha hu) hz
      have hre : reindexTuple (r + N + ext) (r + 0 + ext)
          (slotMap r 0 0 N ext (Nat.zero_le N)) (concatTuple (r + N) ext (concatTuple r N a u) z) =
          concatTuple r ext a z := by
        have hf1 := (mem_tuples hx (zfNat_mem_omega (r + 0 + ext))).mp
          (reindexTuple_mem_tuples hx (slotMap r 0 0 N ext (Nat.zero_le N)) hct)
        have hf2 := (mem_tuples hx (zfNat_mem_omega (r + ext))).mp
          (concatTuple_mem_tuples hx ha hz)
        refine func_ext hf1 hf2 fun i hi ↦ ?_
        obtain ⟨s, rfl⟩ := index_cases hi
        rw [apply_reindexTuple (slotMap r 0 0 N ext (Nat.zero_le N)) _ s]
        dsimp only [slotMap]
        by_cases h1 : s.val < r
        · rw [dite_eq_left h1]
          change apply (zfFinSeq (r + N + ext) fun t : Fin (r + N + ext) ↦
            if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
            else apply z (zfNat (t.val - (r + N)))) (zfNat s.val) = _
          rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left (by dsimp; omega)]
          change apply (zfFinSeq (r + N) fun t : Fin (r + N) ↦
            if t.val < r then apply a (zfNat t.val) else apply u (zfNat (t.val - r)))
            (zfNat s.val) = _
          rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left h1]
          change _ = apply (zfFinSeq (r + ext) fun t : Fin (r + ext) ↦
            if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
            (zfNat s.val)
          rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left h1]
        · rw [dite_eq_right h1, dite_eq_right (by omega : ¬ s.val < r + 0)]
          change apply (zfFinSeq (r + N + ext) fun t : Fin (r + N + ext) ↦
            if t.val < r + N then apply (concatTuple r N a u) (zfNat t.val)
            else apply z (zfNat (t.val - (r + N)))) (zfNat (r + N + (s.val - (r + 0)))) = _
          rw [tuple_apply (i := ⟨r + N + (s.val - (r + 0)), by omega⟩),
            ite_eq_right (by omega : ¬ (r + N + (s.val - (r + 0)) < r + N))]
          change apply z (zfNat (r + N + (s.val - (r + 0)) - (r + N))) =
            apply (zfFinSeq (r + ext) fun t : Fin (r + ext) ↦
              if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
              (zfNat s.val)
          rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_right h1]
          congr 1; congr 1; dsimp; omega
      simp only [ZFSet.mem_inter, liftOuter, liftReq, ZFSet.mem_sep, hct, true_and, hre,
        signedFiber_neg_iff hx ha hz hmem]
      tauto
    by_cases haΨ : a ∈ Ψ
    · have hno : ¬ (a ∈ badForMeet alg r N
          (liftOuter V X r N ext (A k) ∩ (liftOuter V X r N ext Sk ∩ M))) :=
        fun hb ↦ (mem_neg.mp haΨ).2 (ZFSet.mem_sUnion.mpr ⟨_, h𝒟_iff p hp N M hpEq, hb⟩)
      have hp_pos : alg.pos (r + N)
          (liftOuter V X r N ext (A k) ∩ (liftOuter V X r N ext Sk ∩ M))
          (concatTuple r N a u) := by
        by_contra h1; exact hno ((mem_badForMeet hx alg).mpr ⟨ha, u, hu, h1⟩)
      exact (hsf_congr haΨ).mpr hp_pos
    · have hfail : a ∈ Fail := by by_contra hnf; exact haΨ (mem_neg.mpr ⟨ha, hnf⟩)
      obtain ⟨T, hT, haT⟩ := ZFSet.mem_sUnion.mp hfail
      obtain ⟨p₁, hp₁, N₁, M₁, hp₁Eq, rfl⟩ := h𝒟_back T hT
      obtain ⟨-, u₁, hu₁, h1⟩ := (mem_badForMeet hx alg).mp haT
      have h2 : alg.pos (r + N)
          (liftOuter V X r N ext (neg (tuples V X (zfNat (r + ext))) (A k)) ∩
            (liftOuter V X r N ext Sk ∩ M)) (concatTuple r N a u) := by
        by_contra hno
        obtain ⟨p₂, hp₂, N₂, M₂, hp₂Eq, u₂, hu₂, hproj⟩ :=
          h𝒞_pair p₁ hp₁ p hp N₁ M₁ N M hp₁Eq hpEq a ha u₁ hu₁ u hu
        have hpos := hfip p₂ hp₂ N₂ M₂ hp₂Eq a ha u₂ hu₂
        have hM₂b := (h𝒞fip p₂ hp₂ N₂ M₂ hp₂Eq).1
        have hU : liftOuter V X r N₂ ext Sk ∩ M₂ =
            (liftOuter V X r N₂ ext (A k ∩ Sk) ∩ M₂) ∪
            (liftOuter V X r N₂ ext (neg (tuples V X (zfNat (r + ext))) (A k) ∩ Sk) ∩ M₂) := by
          rw [hlo_inter, hlo_inter]
          have h1' : (liftOuter V X r N₂ ext (A k) ∩ liftOuter V X r N₂ ext Sk) ∩ M₂ ∪
              (liftOuter V X r N₂ ext (neg (tuples V X (zfNat (r + ext))) (A k)) ∩
                liftOuter V X r N₂ ext Sk) ∩ M₂ =
              (liftOuter V X r N₂ ext (A k) ∪
                liftOuter V X r N₂ ext (neg (tuples V X (zfNat (r + ext))) (A k))) ∩
              (liftOuter V X r N₂ ext Sk ∩ M₂) := by
            ext t; simp only [ZFSet.mem_union, ZFSet.mem_inter]; tauto
          rw [h1', hlo_cov]
          ext t; simp only [ZFSet.mem_inter]
          exact ⟨fun h ↦ ⟨borel_sub hx (zfNat_mem_V4 (r + N₂ + ext)) hM₂b h.2, h⟩, And.right⟩
        rw [hU] at hpos
        have hBm := borel_mem _ hx _ (zfNat_mem_V4 (r + N₂ + ext))
        have h1b := borel_inter hx (zfNat_mem_V4 (r + N₂ + ext))
          (liftOuter_borel hx r N₂ ext (borel_inter hx (zfNat_mem_V4 (r + ext)) (hA k) hSk)) hM₂b
        have h2b := borel_inter hx (zfNat_mem_V4 (r + N₂ + ext))
          (liftOuter_borel hx r N₂ ext (borel_inter hx (zfNat_mem_V4 (r + ext))
            ((borel_closed hx (zfNat_mem_V4 (r + ext))).compl _ (hA k)) hSk)) hM₂b
        have hctm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V4 (r + N₂)))
          (concatTuple_mem_tuples hx ha hu₂)
        rcases alg.pos_union (r + N₂) _ _ (concatTuple r N₂ a u₂)
          (TransitiveModel.trans hBm h1b) (TransitiveModel.trans hBm h2b) hctm hpos with hl | hr
        · have hl' := (hproj (A k ∩ Sk)
            (borel_inter hx (zfNat_mem_V4 (r + ext)) (hA k) hSk) hl).1
          rw [hlo_inter] at hl'
          exact h1 (by
            have : (liftOuter V X r N₁ ext (A k) ∩ liftOuter V X r N₁ ext Sk) ∩ M₁ =
                liftOuter V X r N₁ ext (A k) ∩ (liftOuter V X r N₁ ext Sk ∩ M₁) := by
              ext t; simp only [ZFSet.mem_inter]; tauto
            rwa [← this])
        · have hr' := (hproj (neg (tuples V X (zfNat (r + ext))) (A k) ∩ Sk)
            (borel_inter hx (zfNat_mem_V4 (r + ext))
              ((borel_closed hx (zfNat_mem_V4 (r + ext))).compl _ (hA k)) hSk) hr).2
          rw [hlo_inter] at hr'
          exact hno (by
            have : (liftOuter V X r N ext (neg (tuples V X (zfNat (r + ext))) (A k)) ∩
                  liftOuter V X r N ext Sk) ∩ M =
                liftOuter V X r N ext (neg (tuples V X (zfNat (r + ext))) (A k)) ∩
                  (liftOuter V X r N ext Sk ∩ M) := by
              ext t; simp only [ZFSet.mem_inter]; tauto
            rwa [← this])
      exact (hsf_congr_neg haΨ).mpr h2
  -- Recurse on `k : ℕ` using `Classical.choose`.
  let recPair : ℕ → { P : ZFSet.{u} × ZFSet.{u} //
      P.1 ∈ borel V X (zfNat r) ∧ P.2 ∈ borel V X (zfNat (r + ext)) ∧
      ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
        ∀ a ∈ tuples V X (zfNat r), ∀ u ∈ tuples V X (zfNat N),
          alg.pos (r + N) (liftOuter V X r N ext P.2 ∩ M) (concatTuple r N a u) } :=
    Nat.rec
      ⟨(∅, tuples V X (zfNat (r + ext))), empty_mem_borel' hx r, tuples_mem_borel' hx (r + ext),
        fun p hp N M hpEq a ha u hu ↦ by
          obtain ⟨hMb, hpos⟩ := h𝒞fip p hp N M hpEq
          have hEq : liftOuter V X r N ext (tuples V X (zfNat (r + ext))) ∩ M = M := by
            ext t; simp only [ZFSet.mem_inter, liftOuter, liftReq, ZFSet.mem_sep]
            refine ⟨And.right, fun ht ↦ ⟨⟨borel_sub hx (zfNat_mem_V4 (r + N + ext)) hMb ht,
              ?_⟩, ht⟩⟩
            simpa using reindexTuple_mem_tuples hx (slotMap r 0 0 N ext (Nat.zero_le N))
              (borel_sub hx (zfNat_mem_V4 (r + N + ext)) hMb ht)
          rw [hEq]; exact hpos a ha u hu⟩
      fun k prev ↦
        let hch := hstep k prev.val.2 prev.property.2.1 prev.property.2.2
        ⟨(hch.choose, signedFiber V X r ext (A k) hch.choose ∩ prev.val.2),
          hch.choose_spec.1,
          borel_inter hx (zfNat_mem_V4 (r + ext))
            (signedFiber_borel hx r ext (hA k) hch.choose_spec.1) prev.property.2.1,
          hch.choose_spec.2⟩
  refine ⟨fun k ↦ (recPair (k + 1)).val.1, fun k ↦ (recPair (k + 1)).property.1,
    fun k ↦ (recPair k).val.2, rfl, fun _ ↦ rfl,
    fun k ↦ ⟨(recPair k).property.2.1, (recPair k).property.2.2⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
