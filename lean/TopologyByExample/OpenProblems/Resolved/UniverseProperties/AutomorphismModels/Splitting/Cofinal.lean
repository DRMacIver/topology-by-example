/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Step
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Tail
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Tower

/-!
# Towers of functions which induce an automorphism

Let `N` be a transitive model of the continuum hypothesis and let `Φ` act in `N` as an automorphism
of the sets of natural numbers modulo finite sets. Let `J` be a definable family of sets on which
`Φ` is induced, closed under subsets, such that each sequence of members of `J` in `N` has an upper
bound in `J` modulo finite sets. Then there is in `N` a sequence of length `ω₁` of one-to-one
partial functions with domains in `J`, increasing modulo finite sets, which induce `Φ` on their
domains, and such that each member of `J` is contained in one of the domains modulo a finite set
(`exists_cofinal_tower`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.OCAZFC
  Forcing.FilterMiller

/-- The term `S ξ` of a sequence of codes for relations. -/
@[expose] noncomputable def term (S ξ : ZFSet.{u}) : Set (ℕ × ℕ) := rd (ℕ × ℕ) (apply S ξ)

/-- A sequence of length `ω₁` in `N` of one-to-one partial functions, increasing modulo finite
sets. -/
structure FunTower (N : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) : Prop where
  /-- The sequence is in the model. -/
  mem : S ∈ N
  /-- It has length `ω₁`. -/
  func : ZFSet.IsFunc (aleph1In N) (powersetIn N ZFSet.omega) S
  /-- The terms are one-to-one partial functions. -/
  inj : ∀ ξ ∈ aleph1In N, PartialInj (term S ξ)
  /-- The terms increase modulo finite sets. -/
  mono : ∀ ξ ∈ aleph1In N, ∀ η ∈ ξ, (term S η \ term S ξ).Finite

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Φ : Set ℕ → Set ℕ}

theorem FunTower.real {S ξ : ZFSet.{u}} (h : FunTower N S) (hξ : ξ ∈ aleph1In N) :
    FilterMiller.Real N (term S ξ) :=
  real_rd (trans (powersetIn_mem omega_mem) (apply_mem_codomain h.func hξ))

section Definability

variable {α : Type} [Coded α]

/-- "Almost contained" is definable. -/
theorem finite_diff_def {S T : (ℕ → ZFSet.{u}) → Set α} (hS : STerm N S) (hT : STerm N T) :
    DefinablePred N (fun ρ ↦ (S ρ \ T ρ).Finite) := by
  have h1 : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de α (ρ 0)) := .ofDef (.var 0)
  have h2 : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 1)) := .ofDef (.var 1)
  have h : DefinablePred N (fun ρ ↦ ∃ m : ℕ, ∀ a : α, a ∈ S ρ → a ∉ T ρ → Coded.enc a ≤ m) :=
    ex_coded (all_coded (.imp (Term.mem h1 hS.shift.shift)
      (.imp (.not (Term.mem h1 hT.shift.shift)) (Term.le h1.enc h2))))
  have hinj : Function.Injective (Coded.enc (α := α)) := fun a b h ↦ by
    rw [← Coded.dec_enc a, h, Coded.dec_enc]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨m, hm⟩ ↦ ?_, fun h ↦ ?_⟩
  · exact Set.Finite.of_finite_image ((Set.finite_Iic m).subset (by
      rintro _ ⟨a, ha, rfl⟩
      exact hm a ha.1 ha.2)) hinj.injOn
  · obtain ⟨m, hm⟩ := (h.image Coded.enc).bddAbove
    exact ⟨m, fun a h1 h2 ↦ hm (mem_image_of_mem _ ⟨h1, h2⟩)⟩

theorem partialInj_def {S : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hS : STerm N S) :
    DefinablePred N (fun ρ ↦ PartialInj (S ρ)) := by
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
  exact all_coded (.imp (Term.mem (w 0) hS.shift) (all_coded (.imp (Term.mem (w 0) hS.shift.shift)
    (.iff (Term.eq (w 1).fst (w 0).fst) (Term.eq (w 1).snd (w 0).snd)))))

theorem domain_sterm {S : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hS : STerm N S) :
    STerm N (fun ρ ↦ domain (S ρ)) :=
  .setOf (ex_coded (Term.mem (.prodMk (.ofDef (.var 1)) (.ofDef (.var 0))) hS.shift.shift))

theorem AutIn.inducedOn_def (hΦ : AutIn N Φ) {a : (ℕ → ZFSet.{u}) → Set ℕ}
    {g : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (ha : STerm N a) (hg : STerm N g) :
    DefinablePred N (fun ρ ↦ InducedOn N Φ (a ρ) (g ρ)) := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have hT : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ rd ℕ (ρ 0)) := .ofDef (.var 0)
  exact .and (rows_def hg) (all_real (.imp (all_coded (.imp (Term.mem (v 0) (.ofDef (.var 1)))
    (Term.mem (v 0) ha.shift.shift))) (almostEq_def (img_sterm hg.shift hT) (hΦ.sterm _ hT))))

end Definability

/-- One-to-one partial functions with almost the same or a smaller domain are contained in each
other modulo a finite set, if they induce the same automorphism. -/
theorem finite_diff_of_induced {N' : Set ZFSet.{u}} [TransitiveModel N'] (hN : N ⊆ N') {x : Set ℕ}
    (hx : CohenOver N x) (hxN : FilterMiller.Real N' x) {g g' : Set (ℕ × ℕ)}
    (hg : FilterMiller.Real N g) (hg' : FilterMiller.Real N g') (hi : PartialInj g)
    (hi' : PartialInj g') (h : InducedOn N' Φ (domain g) g) (h' : InducedOn N' Φ (domain g') g')
    (hd : (domain g \ domain g').Finite) : (g \ g').Finite := by
  have h1 := finite_ne hN hx hxN hg hg' hi hi' h.2 h'.2
  have h2 : {p ∈ g | p.1 ∉ domain g'}.Finite := Set.Finite.of_finite_image
    (hd.subset (by rintro _ ⟨p, hp, rfl⟩; exact ⟨⟨p.2, hp.1⟩, hp.2⟩)) fun p hp q hq h ↦
      Prod.ext h ((hi p hp.1 q hq.1).mp h)
  refine (h1.union h2).subset fun p hp ↦ ?_
  by_cases h : p.1 ∈ domain g'
  exacts [.inl ⟨hp.1, h, hp.2⟩, .inr ⟨hp.1, h⟩]

/-- **Cofinal towers.** -/
theorem exists_cofinal_tower {N' : Set ZFSet.{u}} [TransitiveModel N'] (hN : N ⊆ N') {x : Set ℕ}
    (hx : CohenOver N x) (hxN : FilterMiller.Real N' x) (hCH : CHIn N) (hΦ : AutIn N Φ)
    (hΦ' : PartialAut Φ {A | FilterMiller.Real N' A}) (hl : LocalTo N N' Φ) {J : Set ℕ → Prop}
    (hJ : ∀ T : (ℕ → ZFSet.{u}) → Set ℕ, STerm N T → DefinablePred N (fun ρ ↦ J (T ρ)))
    (h0 : J ∅) (hsub : ∀ b b', J b → b' ⊆ b → J b')
    (hdir : ∀ c : Set (ℕ × ℕ), FilterMiller.Real N c → (∀ n, J {i | (n, i) ∈ c}) →
      ∃ d, FilterMiller.Real N d ∧ J d ∧ ∀ n, ({i | (n, i) ∈ c} \ d).Finite)
    (hind : ∀ b, FilterMiller.Real N b → J b → Ind N Φ b) :
    ∃ S, FunTower N S ∧ (∀ ξ ∈ aleph1In N, J (domain (term S ξ)) ∧
      InducedOn N Φ (domain (term S ξ)) (term S ξ)) ∧
        ∀ b, FilterMiller.Real N b → J b → ∃ ξ ∈ aleph1In N, (b \ domain (term S ξ)).Finite := by
  have hω := omega_mem (M := N)
  have hP := powersetIn_mem hω
  have hO := aleph1In_mem (M := N)
  obtain ⟨K, hKN, hKu, hKs⟩ := exists_book hCH
  let Good (g : Set (ℕ × ℕ)) : Prop := PartialInj g ∧ J (domain g) ∧ InducedOn N Φ (domain g) g
  let Step (ξ r y : ZFSet.{u}) : Prop := Good (rd (ℕ × ℕ) y) ∧
    (∀ η ∈ ξ, ∀ v ∈ powersetIn N ZFSet.omega, ZFSet.pair η v ∈ r →
      (rd (ℕ × ℕ) v \ rd (ℕ × ℕ) y).Finite) ∧
    ∀ z ∈ powersetIn N ZFSet.omega, ZFSet.pair ξ z ∈ K → J (rd ℕ z) →
      (rd ℕ z \ domain (rd (ℕ × ℕ) y)).Finite
  have hs (k : ℕ) : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ rd (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
  have hStep : Definable3 N Step := by
    have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ Good (rd (ℕ × ℕ) (ρ 2))) :=
      .and (partialInj_def (hs 2)) (.and (hJ _ (domain_sterm (hs 2)))
        (hΦ.inducedOn_def (domain_sterm (hs 2)) (hs 2)))
    have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
        (rd (ℕ × ℕ) (ρ 0) \ rd (ℕ × ℕ) (ρ 4)).Finite) := finite_diff_def (hs 0) (hs 4)
    have h3 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ J (rd ℕ (ρ 0))) := hJ _ (.ofDef (.var 0))
    have h4 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
        (rd ℕ (ρ 0) \ domain (rd (ℕ × ℕ) (ρ 3))).Finite) :=
      finite_diff_def (.ofDef (.var 0)) (domain_sterm (hs 3))
    refine .and h1 (.and ?_ ?_)
    · zfdef [h2]
    · zfdef [h3, h4]
  obtain ⟨S, hS, hSs⟩ := exists_ord_seq_of_step hO isOrdinal_aleph1In hP
    ((mem_powersetIn hω).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩) hStep
    fun α hα r hr hrf hrs ↦ by
      have hαO := isOrdinal_aleph1In.isTransitive _ hα
      have hval {η v : ZFSet.{u}} (hη : η ∈ α) (hv : ZFSet.pair η v ∈ r) :
          Good (rd (ℕ × ℕ) v) := by
        have h := (hrs η hη).1
        rwa [← (pair_mem_iff_apply hrf hη).mp hv] at h
      obtain ⟨b, hb, hbJ, hbK⟩ : ∃ b, FilterMiller.Real N b ∧ J b ∧
          ∀ z ∈ powersetIn N ZFSet.omega, ZFSet.pair α z ∈ K → J (rd ℕ z) → rd ℕ z = b := by
        by_cases h : ∃ z ∈ powersetIn N ZFSet.omega, ZFSet.pair α z ∈ K ∧ J (rd ℕ z)
        · obtain ⟨z, hz, hzK, h⟩ := h
          exact ⟨_, real_rd (trans hP hz), h, fun z' _ h' _ ↦ hKu _ _ _ h' hzK ▸ rfl⟩
        · exact ⟨∅, STerm.real (.setOf (.prop' False)), h0,
            fun z hz h1 h2 ↦ (h ⟨z, hz, h1, h2⟩).elim⟩
      obtain ⟨j, hj, hjf, hji⟩ := isCountableIn_of_mem_aleph1In hα
      let c : Set (ℕ × ℕ) := {q | (q.1 = 0 ∧ q.2 ∈ b) ∨ ∃ η ∈ α, ∃ v ∈ powersetIn N ZFSet.omega,
        ∃ k ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair η k ∈ j ∧ ZFSet.pair η v ∈ r ∧
          q.1 = de ℕ k + 1 ∧ q.2 ∈ domain (rd (ℕ × ℕ) v)}
      have hαN := trans hO hα
      have hc : FilterMiller.Real N c := by
        have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
        have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
            (de (ℕ × ℕ) (ρ 0)).1 = 0 ∧ (de (ℕ × ℕ) (ρ 0)).2 ∈ b) :=
          .and (Term.eq (w 0).fst (.const 0)) (Term.mem (w 0).snd (.const hb))
        have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
            (de (ℕ × ℕ) (ρ 3)).1 = de ℕ (ρ 0) + 1 ∧
              (de (ℕ × ℕ) (ρ 3)).2 ∈ domain (rd (ℕ × ℕ) (ρ 1))) :=
          .and (Term.eq (w 3).fst (Term.succ (.ofDef (.var 0))))
            (Term.mem (w 3).snd (domain_sterm (hs 1)))
        exact STerm.real (.setOf (by zfdef [h1, h2]))
      have hcn (n : ℕ) : J {i | (n, i) ∈ c} := by
        cases n with
        | zero =>
          refine hsub b _ hbJ fun i hi ↦ ?_
          rcases hi with ⟨-, h⟩ | ⟨_, _, _, _, _, _, _, _, h, _⟩
          · exact h
          · exact (Nat.succ_ne_zero _ h.symm).elim
        | succ n =>
          by_cases h : ∃ η ∈ α, ZFSet.pair η (zfNat n) ∈ j
          · obtain ⟨η, hη, hn⟩ := h
            have hv := (pair_mem_iff_apply hrf hη).mpr rfl
            refine hsub _ _ (hval hη hv).2.1 fun i hi ↦ ?_
            rcases hi with ⟨h, -⟩ | ⟨η', hη', v', -, k, hk, h1, h2, h3, h4⟩
            · exact (Nat.succ_ne_zero _ h).elim
            · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
              have h5 : zfNat.{u} m = zfNat n := by
                have h6 : n = de ℕ (zfNat.{u} m) := Nat.succ_injective h3
                rw [h6]
                exact (en_de (α := ℕ) hk).symm
              rw [h5] at h1
              obtain rfl := hji _ hη' _ hη _ (zfNat_mem_omega n) h1 hn
              rwa [← (pair_mem_iff_apply hrf hη').mp h2]
          · refine hsub _ _ h0 fun i hi ↦ ?_
            rcases hi with ⟨h, -⟩ | ⟨η', hη', v', -, k, hk, h1, h2, h3, h4⟩
            · exact (Nat.succ_ne_zero _ h).elim
            · refine (h ⟨η', hη', ?_⟩).elim
              have h6 : n = de ℕ k := Nat.succ_injective h3
              rwa [h6, show zfNat (de ℕ k) = k from en_de (α := ℕ) hk]
      obtain ⟨d, hd, hdJ, hdc⟩ := hdir c hc hcn
      obtain ⟨g₀, hg₀, hg₀i⟩ := hind d hd hdJ
      have hg₀' := hl.extend d g₀ hd hg₀ hg₀i
      obtain ⟨g, hg, hgi, hgd, hgf, hgΦ⟩ := exists_partialInj (g := fun l ↦ {j | (l, j) ∈ g₀}) hN hx
        hxN hΦ' hΦ.surj hd hg₀ hg₀'.1 hg₀'.2
      have hgood : Good g := ⟨hgi, hsub _ _ hdJ hgd, hgi.finite_rows,
        fun Δ hΔ h ↦ hgΦ Δ (hN hΔ) (h.trans hgd)⟩
      refine ⟨st g, (mem_powersetIn hω).mpr ⟨hg, st_subset g⟩, ?_⟩
      simp only [Step, rd_st]
      refine ⟨hgood, fun η hη v hv hvr ↦ ?_, fun z hz hzK hzJ ↦ ?_⟩
      · obtain ⟨h1, h2, h3⟩ := hval hη hvr
        have hvN : FilterMiller.Real N (rd (ℕ × ℕ) v) := real_rd (trans hP hv)
        refine finite_diff_of_induced hN hx hxN hvN hg h1 hgi
          (hl.extend _ _ (real_domain hvN) hvN h3)
          (hl.extend _ _ (real_domain hg) hg hgood.2.2) ?_
        have hk := apply_mem_codomain hjf hη
        refine ((hdc (de ℕ (apply j η) + 1)).union hgf).subset fun i ⟨h4, h5⟩ ↦ ?_
        by_cases h6 : i ∈ d
        · exact .inr ⟨h6, h5⟩
        · exact .inl ⟨.inr ⟨η, hη, v, hv, _, hk, (pair_mem_iff_apply hjf hη).mpr rfl, hvr, rfl, h4⟩,
            h6⟩
      · obtain rfl := hbK z hz hzK hzJ
        refine ((hdc 0).union hgf).subset fun i ⟨h4, h5⟩ ↦ ?_
        by_cases h6 : i ∈ d
        · exact .inr ⟨h6, h5⟩
        · exact .inl ⟨.inl ⟨rfl, h4⟩, h6⟩
  obtain ⟨hSN, hSf⟩ := (TransitiveModel.mem_funsIn hO hP).mp hS
  refine ⟨S, ⟨hSN, hSf, fun ξ hξ ↦ (hSs ξ hξ).1.1, fun ξ hξ η hη ↦ ?_⟩,
    fun ξ hξ ↦ (hSs ξ hξ).1.2, fun b hb hbJ ↦ ?_⟩
  · have hη1 := isOrdinal_aleph1In.isTransitive _ hξ hη
    exact (hSs ξ hξ).2.1 η hη _ (apply_mem_codomain hSf hη1)
      (pair_mem_restrict.mpr ⟨(pair_mem_iff_apply hSf hη1).mpr rfl, hη⟩)
  · have hb' : st b ∈ powersetIn N ZFSet.omega := (mem_powersetIn hω).mpr ⟨hb, st_subset b⟩
    obtain ⟨ξ, hξ, -, h⟩ := hKs _ hb' ∅ IndependentSplitting.zero_mem_aleph1
    have h1 := (hSs ξ hξ).2.2 _ hb' h (by rwa [rd_st])
    rw [rd_st] at h1
    exact ⟨ξ, hξ, h1⟩

end TopologyByExample.TrivialAutomorphisms
