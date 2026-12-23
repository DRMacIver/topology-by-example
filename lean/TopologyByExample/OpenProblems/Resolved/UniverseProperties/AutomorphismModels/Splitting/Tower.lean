/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Seal
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Step
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Recursion
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.OCAZFC.Books

/-!
# A tower which defeats all names

Let `W` be a transitive model of ZFC in which the continuum hypothesis holds, filtered by models
`N ε`, `ε < ω₁`, and let `F` in `W` lift an automorphism which reflects to these models. If `F` is
not induced on `ω`, and the sets on which it is not induced split, then the recursion on the
countable ordinals gives a tower of length `ω₁` built by generic sets, and each code of a name is
treated at arbitrarily late stages (`exists_codedRun`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
  Forcing.OCAZFC IndependentSplitting

/-- A run given by codes in the models of the filtration, at whose stages all codes of names are
treated. -/
structure CodedRun (W : Set ZFSet.{u}) [TransitiveModel W] (N : ZFSet.{u} → Set ZFSet.{u})
    [∀ ε, TransitiveModel (N ε)] (F : ZFSet.{u}) (ε : ZFSet.{u} → ZFSet.{u})
    (G : ZFSet.{u} → Set (ℕ × ℕ × ℕ)) (U : ZFSet.{u} → Set (ℕ × ℕ)) : Prop where
  /-- The codes give a run. -/
  run : TowerRun W N ε (fun δ ↦ stream (G δ)) (fun δ ↦ part ℕ 0 (U δ)) (fun δ ↦ part ℕ 1 (U δ))
  /-- The countable parts are coded in the models. -/
  code : ∀ δ ∈ aleph1In W, FilterMiller.Real (N (ε δ)) (G δ)
  /-- The number of the model is larger than the number of the stage. -/
  above : ∀ δ ∈ aleph1In W, δ ∈ ε δ
  /-- The sequence of the numbers of the models is in `W`. -/
  seq : ∃ f ∈ W, ZFSet.IsFunc (aleph1In W) (aleph1In W) f ∧ ∀ δ ∈ aleph1In W, apply f δ = ε δ
  /-- The sequence is definable in `W`. -/
  fam : STerm W (fun ρ ↦ U (ρ 0))
  /-- The numbers of the rows are given by a relation in the model. -/
  table : ∀ δ ∈ aleph1In W, ∃ e ∈ N (ε δ), (∀ γ ∈ δ, ∃ n : ℕ, ZFSet.pair γ (zfNat n) ∈ e) ∧
    ∀ γ ∈ δ, ∀ n : ℕ, ZFSet.pair γ (zfNat n) ∈ e →
      stream (G δ) (n + 1) = res (part ℕ 1 (U γ)) (part ℕ 0 (U γ))
  /-- The automorphism is not induced on the complements of the domains. -/
  large : ∀ δ ∈ aleph1In W, ¬ Ind W (ofFun F) (part ℕ 0 (U δ))ᶜ
  /-- Each code of a name is treated at arbitrarily late stages. -/
  kills : ∀ y : Set (ℕ × ℕ), FilterMiller.Real W y → ∀ β ∈ aleph1In W, ∃ δ ∈ aleph1In W, β ∈ δ ∧
    FilterMiller.Real (N (ε δ)) y ∧ (Valid (G δ) y → ∀ ρ : Finset ℕ,
      ¬ ofFun F (part ℕ 1 (U δ) ∩ part ℕ 0 (U δ)) =*
        (nameOf y).val (towerPoset (range (stream (G δ)))) (symmDiff (part ℕ 1 (U δ)) ρ) ∩
          ofFun F (part ℕ 0 (U δ)))

variable {W : Set ZFSet.{u}} [TransitiveModel W] {N : ZFSet.{u} → Set ZFSet.{u}}
  [∀ ε, TransitiveModel (N ε)] {F : ZFSet.{u}}

/-- **Bookkeeping.** If the continuum hypothesis holds in `W`, then some partial function in `W` on
the countable ordinals takes each real as a value arbitrarily late. -/
theorem exists_book (hCH : CHIn W) : ∃ K ∈ W,
    (∀ δ z z', ZFSet.pair δ z ∈ K → ZFSet.pair δ z' ∈ K → z = z') ∧
      ∀ x ∈ powersetIn W ZFSet.omega, ∀ β ∈ aleph1In W, ∃ δ ∈ aleph1In W, β ∈ δ ∧
        ZFSet.pair δ x ∈ K := by
  have hO := aleph1In_mem (M := W)
  have hP := powersetIn_mem (omega_mem (M := W))
  obtain ⟨j, hj, hjf, hji⟩ := hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In
    omega_subset_aleph1In hP hO hCH (hasInjectionIn_of_subset hO fun _ h ↦ h)
  let K := ZFSet.sep (fun p ↦ ∃ x ∈ powersetIn W ZFSet.omega, ∃ ξ ∈ aleph1In W,
    ∃ δ ∈ aleph1In W, p = ZFSet.pair δ x ∧ ZFSet.pair (ZFSet.pair x ξ) δ ∈ j)
      (ZFSet.prod (aleph1In W) (powersetIn W ZFSet.omega))
  have hKW : K ∈ W := sep_mem_of_definable (by zfdef) (prod_mem hO hP)
  have hK {δ x : ZFSet.{u}} : ZFSet.pair δ x ∈ K ↔ ∃ ξ ∈ aleph1In W,
      x ∈ powersetIn W ZFSet.omega ∧ ZFSet.pair (ZFSet.pair x ξ) δ ∈ j := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, x', hx, ξ, hξ, δ', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ξ, hξ, hx, h⟩
    · rintro ⟨ξ, hξ, hx, h⟩
      have hδ := (ZFSet.pair_mem_prod.mp (hjf.1 h)).2
      exact ⟨⟨hδ, hx⟩, x, hx, ξ, hξ, δ, hδ, rfl, h⟩
  refine ⟨K, hKW, fun δ z z' h h' ↦ ?_, fun x hx β hβ ↦ ?_⟩
  · obtain ⟨ξ, hξ, hz, h⟩ := hK.mp h
    obtain ⟨ξ', hξ', hz', h'⟩ := hK.mp h'
    exact (ZFSet.pair_inj.mp (hji _ (ZFSet.pair_mem_prod.mpr ⟨hz, hξ⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hz', hξ'⟩) _ (ZFSet.pair_mem_prod.mp (hjf.1 h)).2 h h')).1
  · by_contra! hno
    have hβ' := succ_mem_aleph1 hβ
    have hxW := trans hP hx
    refine isCardinalIn_aleph1In.2 _ hβ' ⟨ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In W, ∃ δ ∈ aleph1In W,
      p = ZFSet.pair ξ δ ∧ ZFSet.pair (ZFSet.pair x ξ) δ ∈ j)
        (ZFSet.prod (aleph1In W) (aleph1In W)),
      sep_mem_of_definable (by zfdef) (prod_mem hO hO), ⟨fun p hp ↦ ?_, fun ξ hξ ↦ ?_⟩, ?_⟩
    · obtain ⟨-, ξ, hξ, δ, hδ, rfl, h⟩ := ZFSet.mem_sep.mp hp
      refine ZFSet.pair_mem_prod.mpr ⟨hξ, ?_⟩
      rcases lt_trichotomy_aleph1 hδ hβ with h1 | rfl | h1
      · exact ZFSet.mem_insert_of_mem _ h1
      · exact ZFSet.mem_insert _ _
      · exact (hno δ hδ h1 (hK.mpr ⟨ξ, hξ, hx, h⟩)).elim
    · obtain ⟨δ, h, hu⟩ := hjf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hx, hξ⟩)
      have hδ := (ZFSet.pair_mem_prod.mp (hjf.1 h)).2
      refine ⟨δ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hδ⟩, ξ, hξ, δ, hδ, rfl, h⟩,
        fun δ' h' ↦ ?_⟩
      obtain ⟨-, ξ', -, δ'', -, he, h'⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hu _ h'
    · intro ξ hξ ξ' hξ' δ hδ h h'
      obtain ⟨-, _, -, _, -, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨-, _, -, _, -, he, h'⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (ZFSet.pair_inj.mp (hji _ (ZFSet.pair_mem_prod.mpr ⟨hx, hξ⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hx, hξ'⟩) _ (ZFSet.pair_mem_prod.mp (hjf.1 h)).2 h h')).2

/-- The relation used in the recursion. -/
private def Rec (W : Set ZFSet.{u}) [TransitiveModel W] (N : ZFSet.{u} → Set ZFSet.{u})
    (F K R : ZFSet.{u}) (δ ε g e v : ZFSet.{u}) : Prop :=
  (ε ∈ aleph1In W ∧ FilterMiller.Real (N ε) (rd (ℕ × ℕ × ℕ) g)) ∧ δ ∈ ε ∧
    (∃ e' ∈ W, ZFSet.pair ε e' ∈ R ∧ ∀ γ ∈ δ, ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
      ZFSet.pair γ n ∈ e' ↔ ZFSet.pair γ n ∈ e) ∧
    ∃ z ∈ W, (∀ z' ∈ W, ZFSet.pair δ z' ∈ K → z' = z) ∧
      (ε ∈ aleph1In W ∧ FilterMiller.Real (N ε) (rd (ℕ × ℕ) z)) ∧
      (Regular W (ofFun F) (rd (ℕ × ℕ × ℕ) g) → ε ∈ aleph1In W ∧
        StepOK W (N ε) (ofFun F) (rd (ℕ × ℕ × ℕ) g) (rd (ℕ × ℕ) z) (rd (ℕ × ℕ) v))

private theorem rec_def (hN : Filtration W N) (hF : Reflecting W N F) {K R : ZFSet.{u}}
    (hK : K ∈ W) (hR : R ∈ W) :
    DefinablePred W (fun ρ ↦ Rec W N F K R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ ρ 1) := by zfdef
  have h2 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ e' ∈ W, ZFSet.pair (ρ 1) e' ∈ R ∧
      ∀ γ ∈ ρ 0, ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
        ZFSet.pair γ n ∈ e' ↔ ZFSet.pair γ n ∈ ρ 3) := by zfdef
  have h3 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z' ∈ W, ZFSet.pair (ρ 1) z' ∈ K →
      z' = ρ 0) := by zfdef
  exact .and (hN.real_def (.var 1) (.ofDef (.var 2))) (.and h1 (.and h2 (.ex' (.and h3
    (.and (hN.real_def (.var 2) (.ofDef (.var 0)))
      (.imp (regular_def hF.mem hF.func (.ofDef (.var 3)))
        (stepOK_def hN hF.mem hF.func (.var 2) (.ofDef (.var 3)) (.ofDef (.var 0))
          (.ofDef (.var 5)))))))))

theorem stream_succ (g : Set (ℕ × ℕ × ℕ)) (n : ℕ) :
    stream g (n + 1) = res (part ℕ 1 {p | (n, p) ∈ g}) (part ℕ 0 {p | (n, p) ∈ g}) := rfl

/-- **Existence of the tower.** -/
theorem exists_codedRun (hCH : CHIn W) (hN : Filtration W N) (hF : Reflecting W N F)
    (hS : Splits W (ofFun F)) (hn : ¬ Ind W (ofFun F) univ) :
    ∃ ε G U, CodedRun W N F ε G U := by
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  have hP := powersetIn_mem hω
  have ho := isOrdinal_aleph1In (M := W)
  obtain ⟨K, hK, hKu, hKs⟩ := exists_book hCH
  obtain ⟨R, hR, hRs⟩ := hN.tableProd
  obtain ⟨T, hT, hTf, ε, E, U, G, h⟩ := exists_indexed_recursion (rec_def hN hF hK hR)
    fun δ hδ ε₀ hε₀ g hg e he hes ↦ by
      -- the code treated at this stage
      obtain ⟨z, hzW, hz⟩ : ∃ z ∈ W, ∀ z' ∈ W, ZFSet.pair δ z' ∈ K → z' = z := by
        by_cases h : ∃ z ∈ W, ZFSet.pair δ z ∈ K
        · obtain ⟨z, hz, h⟩ := h
          exact ⟨z, hz, fun z' _ h' ↦ hKu _ _ _ h' h⟩
        · exact ⟨∅, empty_mem W, fun z' hz' h' ↦ (h ⟨z', hz', h'⟩).elim⟩
      have hy : FilterMiller.Real W (rd (ℕ × ℕ) z) := real_rd hzW
      obtain ⟨η₁, h1, hb1⟩ := hN.exists_bound_real hg
      obtain ⟨η₂, h2, hb2⟩ := hN.exists_bound_real hy
      obtain ⟨η₃, h3, hb3⟩ := hN.exists_bound he hes hδ
      obtain ⟨η₄, h4, hb4⟩ : ∃ η ∈ aleph1In W, Regular W (ofFun F) g → ∀ ε ∈ aleph1In W, η ⊆ ε →
          ∃ u, FilterMiller.Real W u ∧ StepOK W (N ε) (ofFun F) g (rd (ℕ × ℕ) z) u := by
        by_cases hr : Regular W (ofFun F) g
        · obtain ⟨η, hη, h⟩ := exists_step hN hF hS hg hy hr
          exact ⟨η, hη, fun _ ↦ h⟩
        · exact ⟨∅, zero_mem_aleph1, fun h ↦ (hr h).elim⟩
      let μ := ε₀ ∪ (δ ∪ (η₁ ∪ (η₂ ∪ (η₃ ∪ η₄))))
      have hμ : μ ∈ aleph1In W := union_mem_aleph1In hε₀ (union_mem_aleph1In hδ
        (union_mem_aleph1In h1 (union_mem_aleph1In h2 (union_mem_aleph1In h3 h4))))
      have hν := succ_mem_aleph1 hμ
      have hsub : μ ⊆ insert μ μ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
      have hin {α : ZFSet.{u}} (hα : α ∈ aleph1In W) (hs : α ⊆ μ) : α ∈ insert μ μ := by
        rcases lt_trichotomy_aleph1 hα hμ with h | rfl | h
        · exact hsub h
        · exact ZFSet.mem_insert _ _
        · exact (ZFSet.mem_irrefl _ (hs h)).elim
      have hgN := hb1 _ hν fun x hx ↦ hsub (by simp only [μ, ZFSet.mem_union, hx, true_or, or_true])
      have hyN := hb2 _ hν fun x hx ↦ hsub (by simp only [μ, ZFSet.mem_union, hx, true_or, or_true])
      have heN := hb3 _ hν fun x hx ↦ hsub (by simp only [μ, ZFSet.mem_union, hx, true_or, or_true])
      obtain ⟨u, hu, hstep⟩ : ∃ u, FilterMiller.Real W u ∧ (Regular W (ofFun F) g →
          StepOK W (N (insert μ μ)) (ofFun F) g (rd (ℕ × ℕ) z) u) := by
        by_cases hr : Regular W (ofFun F) g
        · obtain ⟨u, hu, h⟩ := hb4 hr _ hν fun x hx ↦
            hsub (by simp only [μ, ZFSet.mem_union, hx, or_true])
          exact ⟨u, hu, fun _ ↦ h⟩
        · exact ⟨_, hy, fun h ↦ (hr h).elim⟩
      refine ⟨_, hν, hin hε₀ fun x hx ↦ by simp only [μ, ZFSet.mem_union, hx, true_or], u, hu, ?_⟩
      unfold Rec
      simp only [rd_st]
      refine ⟨⟨hν, hgN⟩, hin hδ fun x hx ↦ by simp only [μ, ZFSet.mem_union, hx, true_or, or_true],
        ⟨_, hN.sub _ hν heN, (hRs _ hν _).mpr ⟨heN, fun x hx ↦ hes (ZFSet.mem_inter.mp hx).1⟩,
          fun γ hγ n hn ↦ ?_⟩, z, hzW, hz, ⟨hν, hyN⟩, fun hr ↦ ⟨hν, hstep hr⟩⟩
      rw [ZFSet.mem_inter, ZFSet.pair_mem_prod]
      exact and_iff_left ⟨hγ, hn⟩
  -- the sequence of the values as a definable family
  let U' (ξ : ZFSet.{u}) : Set (ℕ × ℕ) := {a | ∃ ε' ∈ aleph1In W, ∃ v ∈ powersetIn W ZFSet.omega,
    ZFSet.pair ξ (ZFSet.pair ε' v) ∈ T ∧ a ∈ rd (ℕ × ℕ) v}
  have hfam : STerm W (fun ρ ↦ U' (ρ 0)) := by
    have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦
        ZFSet.pair (ρ 3) (ZFSet.pair (ρ 1) (ρ 0)) ∈ T) := by zfdef
    exact .setOf (.bex_const trans hO (.bex_const trans hP (.and h1
      (Term.mem (.ofDef (.var 2)) (.ofDef (.var 0))))))
  have hU (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In W) : U' ξ = U ξ := by
    obtain ⟨h1, h2, h3, -⟩ := h ξ hξ
    ext a
    constructor
    · rintro ⟨ε', -, v, -, h4, h5⟩
      rw [pair_mem_iff_apply hTf hξ, h1] at h4
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h4
      rwa [rd_st] at h5
    · exact fun ha ↦ ⟨ε ξ, h2, _, (mem_powersetIn hω).mpr ⟨h3, st_subset _⟩,
        (pair_mem_iff_apply hTf hξ).mpr h1.symm, by rwa [rd_st]⟩
  let B (δ : ZFSet.{u}) := part ℕ 0 (U' δ)
  let X (δ : ZFSet.{u}) := part ℕ 1 (U' δ)
  have hrow {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In W) {γ : ZFSet.{u}} (hγ : γ ∈ δ) {n : ℕ}
      (hn : ZFSet.pair γ (zfNat n) ∈ E δ) : stream (G δ) (n + 1) = res (X γ) (B γ) := by
    obtain ⟨-, -, -, -, -, -, h1, -⟩ := h δ hδ
    have := h1 γ hγ n hn
    rw [← hU γ (ho.isTransitive _ hδ hγ)] at this
    rw [stream_succ]
    exact congrArg (fun V : Set (ℕ × ℕ) ↦ res (part ℕ 1 V) (part ℕ 0 V)) this
  have hrange (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In W) : range (stream (G δ)) = upTo B X δ := by
    obtain ⟨-, -, -, -, -, h1, -, h3, -⟩ := h δ hδ
    ext p
    constructor
    · rintro ⟨n | n, rfl⟩
      · exact .inl rfl
      · rcases h3 n with h3 | ⟨γ, hγ, hn⟩
        · refine .inl ?_
          rw [stream_succ]
          change res (part ℕ 1 (row (G δ) n)) (part ℕ 0 (row (G δ) n)) = _
          rw [h3]
          exact Prod.ext rfl (inter_empty _)
        · exact .inr ⟨γ, hγ, (hrow hδ hγ hn).symm⟩
    · rintro (rfl | ⟨γ, hγ, rfl⟩)
      · exact ⟨0, rfl⟩
      · obtain ⟨n, hn⟩ := h1 γ hγ
        exact ⟨n + 1, hrow hδ hγ hn⟩
  -- all stages are regular
  have hstep (δ : ZFSet.{u}) : δ ∈ aleph1In W → IsTower (range (stream (G δ))) ∧
      ∃ z ∈ W, (∀ z' ∈ W, ZFSet.pair δ z' ∈ K → z' = z) ∧
        FilterMiller.Real (N (ε δ)) (rd (ℕ × ℕ) z) ∧
        StepOK W (N (ε δ)) (ofFun F) (G δ) (rd (ℕ × ℕ) z) (U' δ) := by
    induction δ using ZFSet.inductionOn with
    | _ δ ih =>
    intro hδ
    have hs := ho.isTransitive _ hδ
    have hsub (ξ : ZFSet.{u}) (hξ : ξ ∈ δ) (γ : ZFSet.{u}) (hγ : γ ∈ ξ) :
        ∀ᶠ n in atTop, n ∈ B γ → n ∈ B ξ := by
      obtain ⟨-, z, -, -, -, h1⟩ := ih ξ hξ (hs hξ)
      have : res (X γ) (B γ) ∈ range (stream (G ξ)) := by
        rw [hrange ξ (hs hξ)]
        exact .inr ⟨γ, hγ, rfl⟩
      obtain ⟨k, hk⟩ := this
      have h2 := h1.sub k
      rwa [hk] at h2
    have hT : IsTower (range (stream (G δ))) := by
      rw [hrange δ hδ]
      refine isTower_upTo hs (fun ξ hξ ↦ ?_) hsub
      obtain ⟨-, z, -, -, -, h1⟩ := ih ξ hξ (hs hξ)
      have := h1.codes
      rwa [hrange ξ (hs hξ)] at this
    have hr : Regular W (ofFun F) (G δ) := by
      refine ⟨hT, fun k ↦ ?_⟩
      have : stream (G δ) k ∈ upTo B X δ := hrange δ hδ ▸ mem_range_self k
      rcases this with h1 | ⟨ξ, hξ, h1⟩
      · rw [h1]
        change ¬ Ind W (ofFun F) (∅ : Set ℕ)ᶜ
        rwa [compl_empty]
      · obtain ⟨-, z, -, -, -, h2⟩ := ih ξ hξ (hs hξ)
        rw [← h1]
        exact h2.large
    obtain ⟨-, -, -, -, -, -, -, -, h1⟩ := h δ hδ
    unfold Rec at h1
    simp only [rd_st] at h1
    obtain ⟨-, -, -, z, h2, h3, h4, h5⟩ := h1
    exact ⟨hT, z, h2, h3, h4.2, hU δ hδ ▸ (h5 hr).2⟩
  have hrec (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In W) : FilterMiller.Real (N (ε δ)) (G δ) ∧
      δ ∈ ε δ ∧ ∃ e' ∈ W, ZFSet.pair (ε δ) e' ∈ R ∧ ∀ γ ∈ δ, ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
        ZFSet.pair γ n ∈ e' ↔ ZFSet.pair γ n ∈ E δ := by
    obtain ⟨-, -, -, -, -, -, -, -, h1⟩ := h δ hδ
    unfold Rec at h1
    simp only [rd_st] at h1
    exact ⟨h1.1.2, h1.2.1, h1.2.2.1⟩
  have hrun : TowerRun W N ε (fun δ ↦ stream (G δ)) B X := by
    refine ⟨fun δ hδ ↦ (h δ hδ).2.1, fun δ hδ ↦ (h δ hδ).2.2.2.2.1,
      fun δ hδ ↦ towerIn_stream (hrec δ hδ).1 (hstep δ hδ).1, hrange, fun δ hδ ↦ ?_,
      fun δ hδ γ hγ ↦ ?_, fun δ hδ ↦ ?_⟩
    · obtain ⟨-, z, -, -, -, h1⟩ := hstep δ hδ
      have := h1.codes
      rwa [hrange δ hδ] at this
    · obtain ⟨-, z, -, -, -, h1⟩ := hstep δ hδ
      have : res (X γ) (B γ) ∈ range (stream (G δ)) := by
        rw [hrange δ hδ]
        exact .inr ⟨γ, hγ, rfl⟩
      obtain ⟨k, hk⟩ := this
      have h2 := h1.sub k
      rwa [hk] at h2
    · obtain ⟨-, z, -, -, -, h1⟩ := hstep δ hδ
      exact h1.generic
  have hseq : ∃ f ∈ W, ZFSet.IsFunc (aleph1In W) (aleph1In W) f ∧
      ∀ δ ∈ aleph1In W, apply f δ = ε δ := by
    let f := ZFSet.sep (fun p ↦ ∃ δ ∈ aleph1In W, ∃ ξ ∈ aleph1In W, p = ZFSet.pair δ ξ ∧
      ∃ v ∈ W, ZFSet.pair δ (ZFSet.pair ξ v) ∈ T) (ZFSet.prod (aleph1In W) (aleph1In W))
    have hf {δ ξ : ZFSet.{u}} (hδ : δ ∈ aleph1In W) : ZFSet.pair δ ξ ∈ f ↔ ξ = ε δ := by
      rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨-, δ', -, ξ', -, he, v, -, h1⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [pair_mem_iff_apply hTf hδ, (h δ hδ).1] at h1
        exact (ZFSet.pair_inj.mp h1).1
      · rintro rfl
        have h2 := (h δ hδ).2.1
        exact ⟨⟨hδ, h2⟩, δ, hδ, _, h2, rfl, st (U δ), (h δ hδ).2.2.1,
          (pair_mem_iff_apply hTf hδ).mpr (h δ hδ).1.symm⟩
    have hff : ZFSet.IsFunc (aleph1In W) (aleph1In W) f :=
      ⟨ZFSet.sep_subset, fun δ hδ ↦ ⟨ε δ, (hf hδ).mpr rfl, fun _ h ↦ (hf hδ).mp h⟩⟩
    exact ⟨f, sep_mem_of_definable (by zfdef) (prod_mem hO hO), hff,
      fun δ hδ ↦ (pair_mem_iff_apply hff hδ).mp ((hf hδ).mpr rfl) |>.symm⟩
  refine ⟨ε, G, U', hrun, fun δ hδ ↦ (hrec δ hδ).1, fun δ hδ ↦ (hrec δ hδ).2.1, hseq, hfam,
    fun δ hδ ↦ ?_, fun δ hδ ↦ ?_, fun y hy β hβ ↦ ?_⟩
  · obtain ⟨-, -, e', -, h1, h2⟩ := hrec δ hδ
    refine ⟨e', ((hRs _ (hrun.idx δ hδ) _).mp h1).1, fun γ hγ ↦ ?_, fun γ hγ n hn ↦ ?_⟩
    · obtain ⟨-, -, -, -, -, h3, -⟩ := h δ hδ
      obtain ⟨n, hn⟩ := h3 γ hγ
      exact ⟨n, (h2 γ hγ _ (zfNat_mem_omega n)).mpr hn⟩
    · exact hrow hδ hγ ((h2 γ hγ _ (zfNat_mem_omega n)).mp hn)
  · obtain ⟨-, z, -, -, -, h1⟩ := hstep δ hδ
    exact h1.large
  · obtain ⟨δ, hδ, hβδ, h1⟩ := hKs (st y) ((mem_powersetIn hω).mpr ⟨hy, st_subset y⟩) β hβ
    obtain ⟨-, z, -, h2, h3, h4⟩ := hstep δ hδ
    obtain rfl := h2 _ hy h1
    rw [rd_st] at h3 h4
    exact ⟨δ, hδ, hβδ, h3, h4.kills⟩

end TopologyByExample.TrivialAutomorphisms
