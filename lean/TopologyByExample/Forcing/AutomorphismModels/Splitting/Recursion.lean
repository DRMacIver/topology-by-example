/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Calculus
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Miller.ReflectBound
import TopologyByExample.Forcing.OCAZFC.Books

/-!
# A recursion on the countable ordinals with increasing indices

In a transitive model `W` of ZFC we construct sequences of countable ordinals `ε δ` and of reals
`U δ`, `δ < ω₁`, by a definable relation. At stage `δ` the ordinal `ε δ` is larger than the earlier
ones, and the relation may refer to one real `G δ` whose rows are the earlier reals, together with a
relation `E δ` between the ordinals below `δ` and the numbers of the rows.

This is a variant of the recursion in `Forcing/RandomGuess/Recursion.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.MillerReflect Forcing.OCAZFC

/-- The row with number `n` of a set of codes. -/
@[expose] def row (g : Set (ℕ × ℕ × ℕ)) (n : ℕ) : Set (ℕ × ℕ) := {p | (n, p) ∈ g}

/-- The relation `u` is the row `n` of `g`. -/
private def IsRow (g n u : ZFSet.{u}) : Prop :=
  ∀ p : ℕ × ℕ, (de ℕ n, p) ∈ rd (ℕ × ℕ × ℕ) g ↔ p ∈ rd (ℕ × ℕ) u

private def NoRow (g n : ZFSet.{u}) : Prop := ∀ p : ℕ × ℕ, (de ℕ n, p) ∉ rd (ℕ × ℕ × ℕ) g

/-- The step of the recursion. -/
private def SeqStep (Ω P Q : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (δ r y : ZFSet.{u}) : Prop :=
  ∃ ε ∈ Ω, ∃ v ∈ P, y = ZFSet.pair ε v ∧
    (∀ γ ∈ δ, ∀ ε' ∈ Ω, ∀ v' ∈ P, ZFSet.pair γ (ZFSet.pair ε' v') ∈ r → ε' ∈ ε) ∧
    ∃ g ∈ P, ∃ e ∈ Q, (∀ γ ∈ δ, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair γ n ∈ e) ∧
      (∀ γ ∈ δ, ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair γ n ∈ e → ∀ ε' ∈ Ω, ∀ v' ∈ P,
        ZFSet.pair γ (ZFSet.pair ε' v') ∈ r → IsRow g n v') ∧
      (∀ n ∈ (ZFSet.omega : ZFSet.{u}), NoRow g n ∨ ∃ γ ∈ δ, ZFSet.pair γ n ∈ e) ∧ R δ ε g e v

variable {W : Set ZFSet.{u}} [TransitiveModel W]

private theorem isRow_def : Definable3 W IsRow.{u} := by
  change DefinablePred W (fun ρ ↦ ∀ p : ℕ × ℕ,
    (de ℕ (ρ 1), p) ∈ rd (ℕ × ℕ × ℕ) (ρ 0) ↔ p ∈ rd (ℕ × ℕ) (ρ 2))
  exact all_coded (.iff (Term.mem (.prodMk (.ofDef (.var 2)) (.ofDef (.var 0))) (.ofDef (.var 1)))
    (Term.mem (.ofDef (.var 0)) (.ofDef (.var 3))))

private theorem noRow_def : Definable2 W NoRow.{u} := by
  change DefinablePred W (fun ρ ↦ ∀ p : ℕ × ℕ, (de ℕ (ρ 1), p) ∉ rd (ℕ × ℕ × ℕ) (ρ 0))
  exact all_coded (.not (Term.mem (.prodMk (.ofDef (.var 2)) (.ofDef (.var 0))) (.ofDef (.var 1))))

private theorem st_rd_of {α : Type} [Coded α] {x : ZFSet.{u}} (h : x ⊆ ZFSet.omega) :
    st (rd α x) = x := by
  ext y
  rw [mem_st]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ha
  · exact fun hy ↦ ⟨de α y, by simpa [rd, en_de (h hy)] using hy, (en_de (h hy)).symm⟩

/-- **Recursion on the countable ordinals with increasing indices.** -/
theorem exists_indexed_recursion
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : DefinablePred W (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)))
    (hex : ∀ δ ∈ aleph1In W, ∀ ε₀ ∈ aleph1In W, ∀ g : Set (ℕ × ℕ × ℕ), FilterMiller.Real W g →
      ∀ e ∈ W, e ⊆ ZFSet.prod (aleph1In W) ZFSet.omega → ∃ ε ∈ aleph1In W, ε₀ ∈ ε ∧
        ∃ v : Set (ℕ × ℕ), FilterMiller.Real W v ∧ R δ ε (st g) e (st v)) :
    ∃ T ∈ W, ZFSet.IsFunc (aleph1In W)
        (ZFSet.prod (aleph1In W) (powersetIn W ZFSet.omega)) T ∧
      ∃ (ε E : ZFSet.{u} → ZFSet.{u}) (U : ZFSet.{u} → Set (ℕ × ℕ))
        (G : ZFSet.{u} → Set (ℕ × ℕ × ℕ)), ∀ δ ∈ aleph1In W,
          apply T δ = ZFSet.pair (ε δ) (st (U δ)) ∧ ε δ ∈ aleph1In W ∧
          FilterMiller.Real W (U δ) ∧ FilterMiller.Real W (G δ) ∧ (∀ γ ∈ δ, ε γ ∈ ε δ) ∧
          (∀ γ ∈ δ, ∃ n, ZFSet.pair γ (zfNat n) ∈ E δ) ∧
          (∀ γ ∈ δ, ∀ n, ZFSet.pair γ (zfNat n) ∈ E δ → row (G δ) n = U γ) ∧
          (∀ n, row (G δ) n = ∅ ∨ ∃ γ ∈ δ, ZFSet.pair γ (zfNat n) ∈ E δ) ∧
          R δ (ε δ) (st (G δ)) (E δ) (st (U δ)) := by
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  have hP := powersetIn_mem hω
  have hOω := prod_mem hO hω
  have hQ := powersetIn_mem hOω
  have ho := isOrdinal_aleph1In (M := W)
  have h0 : ∅ ∈ aleph1In W := ho.isTransitive.mem_trans ZFSet.omega_zero omega_mem_aleph1In
  have hmP {α : Type} [Coded α] {A : Set α} (hA : FilterMiller.Real W A) :
      st A ∈ powersetIn W ZFSet.omega := (mem_powersetIn hω).mpr ⟨hA, st_subset A⟩
  have h1 := isRow_def (W := W)
  have h2 := noRow_def (W := W)
  have hR' : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ R (ρ 4) (ρ 3) (ρ 1) (ρ 0) (ρ 2)) :=
    hR.reindex (fun | 0 => 4 | 1 => 3 | 2 => 1 | 3 => 0 | _ => 2)
  obtain ⟨T, hT, hstep⟩ := exists_ord_seq_of_step hO ho (prod_mem hO hP)
    (ZFSet.pair_mem_prod.mpr ⟨h0, (mem_powersetIn hω).mpr
      ⟨empty_mem W, ZFSet.empty_subset _⟩⟩)
    (Step := SeqStep (aleph1In W) (powersetIn W ZFSet.omega)
      (powersetIn W (ZFSet.prod (aleph1In W) ZFSet.omega)) R)
    (by
      unfold SeqStep
      have ha : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ρ 4 = ZFSet.pair (ρ 1) (ρ 0)) := by zfdef
      have hb : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∀ γ ∈ ρ 2, ∀ ε' ∈ aleph1In W,
          ∀ v' ∈ powersetIn W ZFSet.omega, ZFSet.pair γ (ZFSet.pair ε' v') ∈ ρ 3 → ε' ∈ ρ 1) := by
        zfdef
      have hc : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∀ γ ∈ ρ 4,
          ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair γ n ∈ ρ 0) := by zfdef
      have hd : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∀ γ ∈ ρ 4,
          ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair γ n ∈ ρ 0 → ∀ ε' ∈ aleph1In W,
            ∀ v' ∈ powersetIn W ZFSet.omega, ZFSet.pair γ (ZFSet.pair ε' v') ∈ ρ 5 →
              IsRow (ρ 1) n v') := by zfdef [h1]
      have he : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
          NoRow (ρ 1) n ∨ ∃ γ ∈ ρ 4, ZFSet.pair γ n ∈ ρ 0) := by zfdef [h2]
      exact .bex_const trans hO (.bex_const trans hP (.and ha (.and hb
        (.bex_const trans hP (.bex_const trans hQ (.and hc (.and hd (.and he hR')))))))))
    fun δ hδ r hr hrf _ ↦ by
      have hδs := ho.isTransitive _ hδ
      have hval {γ : ZFSet.{u}} (hγ : γ ∈ δ) : ∃ ε' ∈ aleph1In W, ∃ v' ∈ powersetIn W ZFSet.omega,
          ZFSet.pair γ (ZFSet.pair ε' v') ∈ r := by
        obtain ⟨x, hx, -⟩ := hrf.2 γ hγ
        obtain ⟨ε', h3, v', h4, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hrf.1 hx)).2
        exact ⟨ε', h3, v', h4, hx⟩
      have hrfun := isFunction_of_isFunc hrf
      obtain ⟨β, hβ, hb⟩ := regular_bound hO isRegularCardinalIn_aleph1In omega_mem_aleph1In
        (trans hO hδ) (isCountableIn_of_mem_aleph1In hδ)
        (P := fun γ ε' ↦ ∃ v' ∈ powersetIn W ZFSet.omega, ZFSet.pair γ (ZFSet.pair ε' v') ∈ r)
        (by zfdef) fun γ hγ ↦ hval hγ
      obtain ⟨f, hf, hff, hfi⟩ := isCountableIn_of_mem_aleph1In hδ
      let g : Set (ℕ × ℕ × ℕ) := {q | ∃ γ ∈ δ, ZFSet.pair γ (zfNat q.1) ∈ f ∧
        ∃ ε' ∈ aleph1In W, ∃ v' ∈ powersetIn W ZFSet.omega,
          ZFSet.pair γ (ZFSet.pair ε' v') ∈ r ∧ q.2 ∈ rd (ℕ × ℕ) v'}
      have hδW := trans hO hδ
      have hg : FilterMiller.Real W g := by
        have h6 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ f) := by zfdef
        have h7 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦
          ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) ∈ r) := by zfdef
        have h3 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
            de ℕ n = (de (ℕ × ℕ × ℕ) (ρ 0)).1 ∧ ∃ γ ∈ δ, ZFSet.pair γ n ∈ f ∧
              ∃ ε' ∈ aleph1In W, ∃ v' ∈ powersetIn W ZFSet.omega,
                ZFSet.pair γ (ZFSet.pair ε' v') ∈ r ∧
                  (de (ℕ × ℕ × ℕ) (ρ 0)).2 ∈ rd (ℕ × ℕ) v') :=
          .bex_const trans hω (.and (Term.eq (.ofDef (.var 0)) (.fst (.ofDef (.var 1))))
            (.bex_const trans hδW (.and h6 (.bex_const trans hO (.bex_const trans hP
              (.and h7 (Term.mem (.snd (.ofDef (.var 4))) (.ofDef (.var 0)))))))))
        refine STerm.real (.setOf (h3.of_iff fun ρ _ ↦ ⟨?_, ?_⟩))
        · rintro ⟨n, hn, h4, h5⟩
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
          have h4 : n = (de (ℕ × ℕ × ℕ) (ρ 0)).1 := (nt_zfNat n).symm.trans h4
          exact h4 ▸ h5
        · exact fun h5 ↦ ⟨_, zfNat_mem_omega _, nt_zfNat _, h5⟩
      obtain ⟨ε, hε, hβε, v, hv, hRv⟩ := hex δ hδ β hβ g hg f hf fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hδs ha, hb⟩
      refine ⟨ZFSet.pair ε (st v), ZFSet.pair_mem_prod.mpr ⟨hε, hmP hv⟩, ε, hε, _, hmP hv, rfl,
        fun γ hγ ε' _ v' _ h3 ↦ ?_, _, hmP hg, f, (mem_powersetIn hOω).mpr ⟨hf, fun z hz ↦ ?_⟩,
        fun γ hγ ↦ ?_, fun γ hγ n hn h3 ε' hε' v' hv' h4 p ↦ ?_, fun n hn ↦ ?_, hRv⟩
      · obtain ⟨ε'', h4, v'', -, h5⟩ := hb γ hγ
        obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hrfun.2 _ _ _ h3 h5)
        exact (ho.mem hε).isTransitive.mem_trans h4 hβε
      · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hδs ha, hb⟩
      · obtain ⟨n, hn, -⟩ := hff.2 γ hγ
        exact ⟨n, (ZFSet.pair_mem_prod.mp (hff.1 hn)).2, hn⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        rw [rd_st, show de ℕ (zfNat.{u} n) = n from nt_zfNat n]
        constructor
        · rintro ⟨γ', hγ', h5, ε'', -, v'', -, h6, h7⟩
          obtain rfl := hfi _ hγ _ hγ' _ hn h3 h5
          obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (hrfun.2 _ _ _ h4 h6)
          exact h7
        · exact fun h5 ↦ ⟨γ, hγ, h3, ε', hε', v', hv', h4, h5⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        by_cases h3 : ∃ γ ∈ δ, ZFSet.pair γ (zfNat n) ∈ f
        · exact .inr h3
        · refine .inl fun p ↦ ?_
          rw [rd_st, show de ℕ (zfNat.{u} n) = n from nt_zfNat n]
          exact fun ⟨γ, hγ, h4, _⟩ ↦ h3 ⟨γ, hγ, h4⟩
  obtain ⟨hTW, hTf⟩ := (TransitiveModel.mem_funsIn hO (prod_mem hO hP)).mp hT
  have hTfun := isFunction_of_isFunc hTf
  have hv (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In W) : ∃ ε ∈ aleph1In W, ∃ U : Set (ℕ × ℕ),
      FilterMiller.Real W U ∧ apply T δ = ZFSet.pair ε (st U) := by
    obtain ⟨ε, hε, v, hv, h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hTf hδ)
    obtain ⟨hvW, hvs⟩ := (mem_powersetIn hω).mp hv
    exact ⟨ε, hε, _, real_rd hvW, by rw [h, st_rd_of hvs]⟩
  choose! ε hε U hU hTU using hv
  have hs (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In W) : ∃ (G : Set (ℕ × ℕ × ℕ)) (e : ZFSet.{u}),
      FilterMiller.Real W G ∧ (∀ γ ∈ δ, ε γ ∈ ε δ) ∧ (∀ γ ∈ δ, ∃ n, ZFSet.pair γ (zfNat n) ∈ e) ∧
      (∀ γ ∈ δ, ∀ n, ZFSet.pair γ (zfNat n) ∈ e → row G n = U γ) ∧
      (∀ n, row G n = ∅ ∨ ∃ γ ∈ δ, ZFSet.pair γ (zfNat n) ∈ e) ∧
      R δ (ε δ) (st G) e (st (U δ)) := by
    obtain ⟨ε', -, v', -, h3, h4, g, hg, e, -, h5, h6, h7, h8⟩ := hstep δ hδ
    rw [hTU δ hδ] at h3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨hgW, hgs⟩ := (mem_powersetIn hω).mp hg
    have hr (γ : ZFSet.{u}) (hγ : γ ∈ δ) :
        ZFSet.pair γ (ZFSet.pair (ε γ) (st (U γ))) ∈ restrict T δ := by
      have hγ1 := ho.isTransitive _ hδ hγ
      exact pair_mem_restrict.mpr ⟨(pair_mem_iff_apply hTf hγ1).mpr (hTU γ hγ1).symm, hγ⟩
    have hγ1 {γ : ZFSet.{u}} (hγ : γ ∈ δ) := ho.isTransitive _ hδ hγ
    have hgr := st_rd_of (α := ℕ × ℕ × ℕ) hgs
    refine ⟨rd (ℕ × ℕ × ℕ) g, e, real_rd hgW,
      fun γ hγ ↦ h4 γ hγ _ (hε γ (hγ1 hγ)) _ (hmP (hU γ (hγ1 hγ))) (hr γ hγ),
      fun γ hγ ↦ ?_, fun γ hγ n hn ↦ ?_, fun n ↦ ?_, hgr.symm ▸ h8⟩
    · obtain ⟨n, hn, h⟩ := h5 γ hγ
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, h⟩
    · have := h6 γ hγ _ (zfNat_mem_omega n) hn _ (hε γ (hγ1 hγ)) _ (hmP (hU γ (hγ1 hγ))) (hr γ hγ)
      ext p
      have := this p
      rwa [rd_st, show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at this
    · refine (h7 _ (zfNat_mem_omega n)).imp (fun h ↦ Set.eq_empty_of_forall_notMem fun p ↦ ?_) id
      have := h p
      rwa [show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at this
  choose! G E hG using hs
  exact ⟨T, hTW, hTf, ε, E, U, G, fun δ hδ ↦
    let ⟨h1, h2, h3, h4, h5, h6⟩ := hG δ hδ
    ⟨hTU δ hδ, hε δ hδ, hU δ hδ, h1, h2, h3, h4, h5, h6⟩⟩

end TopologyByExample.TrivialAutomorphisms
