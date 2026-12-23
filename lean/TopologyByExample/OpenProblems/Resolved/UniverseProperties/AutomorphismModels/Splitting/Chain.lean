/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Tower
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.Miller.ReflectBound
import TopologyByExample.Forcing.OCAZFC.Books

/-!
# The tower satisfies the countable chain condition

The conditions of the tower of a coded run in the model `W` are numbered by the pairs of a countable
ordinal and a natural number (`gcond`). Every sequence in `W` of dense sets of conditions has
countable parts, given by a common countable ordinal, which are already predense
(`CodedRun.exists_sealed`). Hence the antichains in `W` are countable in `W`
(`CodedRun.isCountableIn_of_antichain`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
  Forcing.OCAZFC Forcing.MillerReflect IndependentSplitting

/-- The code all rows of which are the code `u` of one pair. -/
@[expose] def copies (u : Set (ℕ × ℕ)) : Set (ℕ × ℕ × ℕ) := {q | q.2 ∈ u}

/-- The condition with the numbers `ξ` and `i`: a finite change of the member `ξ` of the tower, or
of the empty pair. -/
@[expose] def gcond (U : ZFSet.{u} → Set (ℕ × ℕ)) (ξ : ZFSet.{u}) (i : Idx) : Cond :=
  cond (stream (copies (U ξ))) i

/-- The conditions of the whole tower with the codes `U`. -/
@[expose] noncomputable def fullPoset (W : Set ZFSet.{u}) [TransitiveModel W]
    (U : ZFSet.{u} → Set (ℕ × ℕ)) : Set Cond :=
  towerPoset (upTo (fun δ ↦ part ℕ 0 (U δ)) (fun δ ↦ part ℕ 1 (U δ)) (aleph1In W))

section Numbers

variable {U : ZFSet.{u} → Set (ℕ × ℕ)} {ξ η : ZFSet.{u}}

theorem gcond_mem (hξ : ξ ∈ η) (i : Idx) :
    gcond U ξ i ∈ towerPoset (upTo (fun δ ↦ part ℕ 0 (U δ)) (fun δ ↦ part ℕ 1 (U δ)) η) := by
  refine towerPoset_mono ?_ (cond_mem i)
  rintro _ ⟨k | k, rfl⟩
  exacts [.inl rfl, .inr ⟨ξ, hξ, rfl⟩]

theorem exists_gcond (hη : ∅ ∈ η) {p : Cond}
    (hp : p ∈ towerPoset (upTo (fun δ ↦ part ℕ 0 (U δ)) (fun δ ↦ part ℕ 1 (U δ)) η)) :
    ∃ ξ ∈ η, ∃ i, gcond U ξ i = p := by
  obtain ⟨h1, _, rfl | ⟨ξ, hξ, rfl⟩, h2⟩ := hp
  · exact ⟨∅, hη, exists_cond (stream_sub _) ⟨h1, _, ⟨0, rfl⟩, h2⟩⟩
  · exact ⟨ξ, hξ, exists_cond (stream_sub _) ⟨h1, _, ⟨1, rfl⟩, h2⟩⟩

theorem eq_of_extends {p q : Cond} (hp : p.2 ⊆ p.1) (hq : q.2 ⊆ q.1) (h : Extends p q)
    (h' : Extends q p) : p = q := by
  have h1 : p.1 = q.1 := h'.1.antisymm h.1
  refine Prod.ext h1 (Set.ext fun n ↦ ?_)
  by_cases hn : n ∈ q.1
  · exact h.2 n hn
  · exact iff_of_false (fun h ↦ hn (h1 ▸ hp h)) fun h ↦ hn (hq h)

end Numbers

section Definable

variable {W : Set ZFSet.{u}} [TransitiveModel W]

/-- Membership of pairs with coded second components in a set is definable. -/
theorem pair_en_def {S : ZFSet.{u}} (hS : S ∈ W) {α : Type} [Coded α]
    {e : (ℕ → ZFSet.{u}) → ZFSet.{u}} (he : DefTerm W e) {t : (ℕ → ZFSet.{u}) → α}
    (ht : Term W t) : DefinablePred W (fun ρ ↦ ZFSet.pair (e ρ) (en (t ρ)) ∈ S) := by
  have hs := he.shift
  have h1 : DefinablePred W (fun ρ ↦ ZFSet.pair (e fun n ↦ ρ (n + 1)) (ρ 0) ∈ S) := by zfdef [hs]
  have h : DefinablePred W (fun ρ ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), de α n = t ρ ∧
      ZFSet.pair (e ρ) n ∈ S) :=
    .bex_const trans omega_mem (.and (Term.eq (.ofDef (.var 0)) ht.shift) h1)
  refine h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, de_en _, h⟩⟩
  rintro ⟨n, hn, h1, h2⟩
  rwa [← h1, en_de hn]

variable {U : ZFSet.{u} → Set (ℕ × ℕ)} (hU : STerm W (fun ρ ↦ U (ρ 0)))

include hU

theorem copies_sterm (k : ℕ) : STerm W (fun ρ ↦ copies (U (ρ k))) := by
  have h1 : STerm W (fun ρ ↦ U (ρ k)) :=
    (hU.reindex (fun | 0 => 0 | _ + 1 => k + 1)).of_iff fun _ _ ↦ Iff.rfl
  exact .setOf (Term.mem (.snd (.ofDef (.var 0))) h1.shift)

theorem gcond_extends (k l : ℕ) {i i' : (ℕ → ZFSet.{u}) → Idx} (hi : Term W i)
    (hi' : Term W i') :
    DefinablePred W (fun ρ ↦ Extends (gcond U (ρ k) (i ρ)) (gcond U (ρ l) (i' ρ))) :=
  cond_extends (copies_sterm hU k) hi (copies_sterm hU l) hi'

end Definable

namespace CodedRun

variable {W : Set ZFSet.{u}} [TransitiveModel W] {N : ZFSet.{u} → Set ZFSet.{u}}
  [∀ ε, TransitiveModel (N ε)] {F : ZFSet.{u}} {ε : ZFSet.{u} → ZFSet.{u}}
  {G : ZFSet.{u} → Set (ℕ × ℕ × ℕ)} {U : ZFSet.{u} → Set (ℕ × ℕ)}

/-- The part below `δ` of a family of conditions belongs to the model of the stage `δ`. -/
theorem real_part (h : CodedRun W N F ε G U) (hN : Filtration W N) {δ S : ZFSet.{u}}
    (hδ : δ ∈ aleph1In W) (hS : S ∈ N (ε δ)) (j : ℕ) :
    FilterMiller.Real (N (ε δ)) {i | cond (stream (G δ)) i ∈
      {p | ∃ ζ ∈ δ, ∃ i' : Idx, ZFSet.pair ζ (en (j, i')) ∈ S ∧ gcond U ζ i' = p}} := by
  have hδN : δ ∈ N (ε δ) := by
    obtain ⟨f, hf, hff, -⟩ := hN.aleph1 _ (h.run.idx δ hδ) δ hδ
    have h1 := dom_mem (M := N (ε δ)) hf
    rwa [dom_eq_of_isFunc hff] at h1
  obtain ⟨e, he, he1, he2⟩ := h.table δ hδ
  have hG : STerm (N (ε δ)) (fun _ ↦ G δ) := .const (h.code δ hδ)
  -- the variables are `i''`, `n`, `i'`, `ζ`, `i`
  have hd : FilterMiller.Real (N (ε δ)) {i : Idx | ∃ ζ ∈ δ, ∃ i' : Idx, ∃ n : ℕ, ∃ i'' : Idx,
      ZFSet.pair ζ (en n) ∈ e ∧ ZFSet.pair ζ (en (j, i')) ∈ S ∧ i''.2 = i'.2 ∧
        ((i'.1 = 0 ∧ i''.1 = 0) ∨ (¬ i'.1 = 0 ∧ i''.1 = n + 1)) ∧
          Extends (cond (stream (G δ)) i) (cond (stream (G δ)) i'') ∧
            Extends (cond (stream (G δ)) i'') (cond (stream (G δ)) i)} := by
    have h1 : DefinablePred (N (ε δ)) (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i' : Idx, ∃ n : ℕ, ∃ i'' : Idx,
        ZFSet.pair (ρ 0) (en n) ∈ e ∧ ZFSet.pair (ρ 0) (en (j, i')) ∈ S ∧ i''.2 = i'.2 ∧
          ((i'.1 = 0 ∧ i''.1 = 0) ∨ (¬ i'.1 = 0 ∧ i''.1 = n + 1)) ∧
            Extends (cond (stream (G δ)) (de Idx (ρ 1))) (cond (stream (G δ)) i'') ∧
              Extends (cond (stream (G δ)) i'') (cond (stream (G δ)) (de Idx (ρ 1)))) :=
      ex_coded (ex_coded (ex_coded
        (.and (pair_en_def he (.var 3) (.ofDef (.var 1)))
          (.and (pair_en_def hS (.var 3) (.prodMk (.const j) (.ofDef (.var 2))))
            (.and (Term.eq (.snd (.ofDef (.var 0))) (.snd (.ofDef (.var 2))))
              (.and (.or (.and (Term.eq (.fst (.ofDef (.var 2))) (.const 0))
                (Term.eq (.fst (.ofDef (.var 0))) (.const 0)))
                  (.and (.not (Term.eq (.fst (.ofDef (.var 2))) (.const 0)))
                    (Term.eq (.fst (.ofDef (.var 0))) (Term.succ (.ofDef (.var 1))))))
                (.and (cond_extends hG (.ofDef (.var 4)) hG (.ofDef (.var 0)))
                  (cond_extends hG (.ofDef (.var 0)) hG (.ofDef (.var 4))))))))))
    exact STerm.real (.setOf (.bex_const trans hδN h1))
  have hen (n : ℕ) : en.{u} n = zfNat n := rfl
  have key {ζ : ZFSet.{u}} (hζ : ζ ∈ δ) {i' i'' : Idx} {n : ℕ} (hn : ZFSet.pair ζ (en n) ∈ e)
      (h2 : i''.2 = i'.2) (h3 : (i'.1 = 0 ∧ i''.1 = 0) ∨ (¬ i'.1 = 0 ∧ i''.1 = n + 1)) :
      gcond U ζ i' = cond (stream (G δ)) i'' := by
    have h4 : stream (copies (U ζ)) i'.1 = stream (G δ) i''.1 := by
      rcases h3 with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · rw [h3, h4]
        rfl
      · rw [h4, he2 ζ hζ n hn]
        obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h3
        rw [hk]
        rfl
    unfold gcond cond
    rw [h4, h2]
  have hsub (i : Idx) : (cond (stream (G δ)) i).2 ⊆ (cond (stream (G δ)) i).1 := fun _ hn ↦ hn.1
  convert hd using 1
  ext i
  constructor
  · rintro ⟨ζ, hζ, i', h1, h2⟩
    obtain ⟨n, hn⟩ := he1 ζ hζ
    by_cases h3 : i'.1 = 0
    · have h4 := key hζ (i' := i') (i'' := (0, i'.2)) hn rfl (.inl ⟨h3, rfl⟩)
      refine ⟨ζ, hζ, i', n, (0, i'.2), hn, h1, rfl, .inl ⟨h3, rfl⟩, ?_, ?_⟩ <;>
        rw [← h4, h2] <;> exact .refl _
    · have h4 := key hζ (i' := i') (i'' := (n + 1, i'.2)) hn rfl (.inr ⟨h3, rfl⟩)
      refine ⟨ζ, hζ, i', n, (n + 1, i'.2), hn, h1, rfl, .inr ⟨h3, rfl⟩, ?_, ?_⟩ <;>
        rw [← h4, h2] <;> exact .refl _
  · rintro ⟨ζ, hζ, i', n, i'', hn, h1, h2, h3, h4, h5⟩
    exact ⟨ζ, hζ, i', h1, (key hζ hn h2 h3).trans (eq_of_extends (hsub _) (hsub _) h5 h4)⟩

/-- **Countable predense parts.** For each sequence in `W` of dense sets of conditions there is a
countable ordinal `δ` such that the members with first number below `δ` are predense in the posets
of all parts of the tower beyond `δ`, for all terms of the sequence. -/
theorem exists_sealed (h : CodedRun W N F ε G U) (hN : Filtration W N) {S : ZFSet.{u}}
    (hS : S ∈ W) (hSs : S ⊆ ZFSet.prod (aleph1In W) ZFSet.omega)
    (hd : ∀ j : ℕ, ∀ ξ ∈ aleph1In W, ∀ i : Idx, ∃ ζ ∈ aleph1In W, ∃ i' : Idx,
      ZFSet.pair ζ (en (j, i')) ∈ S ∧ Extends (gcond U ζ i') (gcond U ξ i)) :
    ∃ δ ∈ aleph1In W, ∀ η, ZFSet.IsOrdinal η → η ⊆ aleph1In W → δ ⊆ η → ∀ j : ℕ,
      IsPredense (towerPoset (upTo (fun δ ↦ part ℕ 0 (U δ)) (fun δ ↦ part ℕ 1 (U δ)) η))
        {p | ∃ ζ ∈ δ, ∃ i' : Idx, ZFSet.pair ζ (en (j, i')) ∈ S ∧ gcond U ζ i' = p} := by
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  have ho := isOrdinal_aleph1In (M := W)
  obtain ⟨f, hf, hff, hcap⟩ := hN.capture S hS hSs
  let R (γ β : ZFSet.{u}) : Prop := (∃ y ∈ β, ZFSet.pair γ y ∈ f) ∧ ∀ c : ℕ × Idx,
    ∃ ζ ∈ β, ∃ i' : Idx, ZFSet.pair ζ (en (c.1, i')) ∈ S ∧ Extends (gcond U ζ i') (gcond U γ c.2)
  have hR : Definable2 W R := by
    have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ f) := by
      zfdef
    exact .and h1 (all_coded (.bex' (.var 2) (ex_coded (.and
      (pair_en_def hS (.var 1) (.prodMk (.fst (.ofDef (.var 2))) (.ofDef (.var 0))))
      (gcond_extends h.fam 1 3 (.ofDef (.var 0)) (.snd (.ofDef (.var 2))))))))
  obtain ⟨C, -, hC, hcl⟩ := exists_club_closed hR fun γ hγ ↦ by
    obtain ⟨β, hβ, hb⟩ := regular_bound hO isRegularCardinalIn_aleph1In omega_mem_aleph1In
      hω (isCountableIn_omega (M := W)) (P := fun c ζ ↦ ∃ i' : Idx,
        ZFSet.pair ζ (en ((de (ℕ × Idx) c).1, i')) ∈ S ∧
          Extends (gcond U ζ i') (gcond U γ (de (ℕ × Idx) c).2))
      (by
        have hγ' : STerm W (fun _ ↦ copies (U γ)) := .const (STerm.real_of (copies_sterm h.fam 0)
          (ρ := fun _ ↦ γ) fun _ ↦ trans hO hγ)
        exact ex_coded (.and (pair_en_def hS (.var 2) (.prodMk (.fst (.ofDef (.var 1)))
          (.ofDef (.var 0)))) (cond_extends (copies_sterm h.fam 2) (.ofDef (.var 0)) hγ'.shift
            (.snd (.ofDef (.var 1)))))) fun c _ ↦ hd _ γ hγ _
    have h1 := apply_mem_codomain hff hγ
    refine ⟨_, union_mem_aleph1In (succ_mem_aleph1 h1) hβ, ⟨apply f γ,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), (pair_mem_iff_apply hff hγ).mpr rfl⟩,
      fun c ↦ ?_⟩
    obtain ⟨ζ, hζ, h2⟩ := hb (en c) (en_mem_omega c)
    rw [de_en] at h2
    exact ⟨ζ, ZFSet.mem_union.mpr (.inr hζ), h2⟩
  obtain ⟨δ, hδC, -⟩ := hC.2.1 ∅ zero_mem_aleph1
  have hδ := hC.1 hδC
  have hδs := ho.isTransitive _ hδ
  obtain ⟨h0, hcl⟩ := hcl δ hδC
  have hS' : S ∩ ZFSet.prod δ ZFSet.omega ∈ N (ε δ) := by
    refine hcap δ hδ _ (h.run.idx δ hδ) fun ξ hξ ↦ ?_
    obtain ⟨β, hβ, -, β', hβ', ⟨y, hy, hξy⟩, -⟩ := hcl ξ hξ
    rw [pair_mem_iff_apply hff (hδs hξ)] at hξy
    exact mem_trans_aleph1 (h.run.idx δ hδ) (hξy ▸ mem_trans_aleph1 hδ
      (mem_trans_aleph1 (hδs hβ) hy hβ') hβ) (h.above δ hδ)
  refine ⟨δ, hδ, fun η hη hη1 hδη j ↦ h.run.sealed hN hδ ⟨?_, fun p hp ↦ ?_⟩ ?_ η hη hη1 hδη⟩
  · rintro _ ⟨ζ, hζ, i', -, rfl⟩
    exact gcond_mem hζ i'
  · obtain ⟨ξ, hξ, i, rfl⟩ := exists_gcond h0 hp
    obtain ⟨β, hβ, -, β', hβ', -, h1⟩ := hcl ξ hξ
    obtain ⟨ζ, hζ, i', h2, h3⟩ := h1 (j, i)
    exact ⟨_, ⟨ζ, mem_trans_aleph1 hδ (mem_trans_aleph1 (hδs hβ) hζ hβ') hβ, i', h2, rfl⟩, h3⟩
  · have he : {p | ∃ ζ ∈ δ, ∃ i' : Idx, ZFSet.pair ζ (en (j, i')) ∈ S ∧ gcond U ζ i' = p} =
        {p | ∃ ζ ∈ δ, ∃ i' : Idx, ZFSet.pair ζ (en (j, i')) ∈ S ∩ ZFSet.prod δ ZFSet.omega ∧
          gcond U ζ i' = p} := ?_
    · rw [he]
      exact h.real_part hN hδ hS' j
    ext p
    refine exists_congr fun ζ ↦ and_congr_right fun hζ ↦ exists_congr fun i' ↦
      and_congr_left fun _ ↦ ?_
    rw [ZFSet.mem_inter, ZFSet.pair_mem_prod]
    exact (and_iff_left ⟨hζ, en_mem_omega _⟩).symm

/-- **The countable chain condition.** Each set in `W` of numbers of pairwise incompatible
conditions of the tower is countable in `W`. -/
theorem isCountableIn_of_antichain (h : CodedRun W N F ε G U) (hN : Filtration W N)
    {A : ZFSet.{u}} (hA : A ∈ W) (hAs : A ⊆ ZFSet.prod (aleph1In W) ZFSet.omega)
    (hAa : ∀ ξ ζ, ∀ i k : Idx, ZFSet.pair ξ (en i) ∈ A → ZFSet.pair ζ (en k) ∈ A →
      (∃ r ∈ fullPoset W U, Extends r (gcond U ξ i) ∧ Extends r (gcond U ζ k)) →
        ξ = ζ ∧ i = k) : IsCountableIn W A := by
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  have ho := isOrdinal_aleph1In (M := W)
  let S := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In W, ∃ c ∈ (ZFSet.omega : ZFSet.{u}),
    z = ZFSet.pair ξ c ∧ ((∃ ζ ∈ aleph1In W, ∃ k : Idx, ZFSet.pair ζ (en k) ∈ A ∧
      Extends (gcond U ξ (de (ℕ × Idx) c).2) (gcond U ζ k)) ∨
      ¬ ∃ ζ ∈ aleph1In W, ∃ k : Idx, ZFSet.pair ζ (en k) ∈ A ∧ ∃ η ∈ aleph1In W, ∃ l : Idx,
        Extends (gcond U η l) (gcond U ξ (de (ℕ × Idx) c).2) ∧
          Extends (gcond U η l) (gcond U ζ k))) (ZFSet.prod (aleph1In W) ZFSet.omega)
  have hS : S ∈ W := by
    refine sep_mem_of_definable ?_ (prod_mem hO hω)
    have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ρ 2 = ZFSet.pair (ρ 1) (ρ 0)) := by zfdef
    have h2 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ k : Idx, ZFSet.pair (ρ 0) (en k) ∈ A ∧
        Extends (gcond U (ρ 2) (de (ℕ × Idx) (ρ 1)).2) (gcond U (ρ 0) k)) :=
      ex_coded (.and (pair_en_def hA (.var 1) (.ofDef (.var 0)))
        (gcond_extends h.fam 3 1 (.snd (.ofDef (.var 2))) (.ofDef (.var 0))))
    have h3 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ l : Idx,
        Extends (gcond U (ρ 0) l) (gcond U (ρ 4) (de (ℕ × Idx) (ρ 3)).2) ∧
          Extends (gcond U (ρ 0) l) (gcond U (ρ 2) (de Idx (ρ 1)))) :=
      ex_coded (.and (gcond_extends h.fam 1 5 (.ofDef (.var 0)) (.snd (.ofDef (.var 4))))
        (gcond_extends h.fam 1 3 (.ofDef (.var 0)) (.ofDef (.var 2))))
    have h4 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ k : Idx, ZFSet.pair (ρ 0) (en k) ∈ A ∧
        ∃ η ∈ aleph1In W, ∃ l : Idx,
          Extends (gcond U η l) (gcond U (ρ 2) (de (ℕ × Idx) (ρ 1)).2) ∧
            Extends (gcond U η l) (gcond U (ρ 0) k)) :=
      ex_coded (.and (pair_en_def hA (.var 1) (.ofDef (.var 0))) (.bex_const trans hO h3))
    exact .bex_const trans hO (.bex_const trans hω (.and h1 (.or
      (.bex_const trans hO h2) (.not (.bex_const trans hO h4)))))
  have hSm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In W) {c : ℕ × Idx} : ZFSet.pair ξ (en c) ∈ S ↔
      ((∃ ζ ∈ aleph1In W, ∃ k : Idx, ZFSet.pair ζ (en k) ∈ A ∧
        Extends (gcond U ξ c.2) (gcond U ζ k)) ∨
      ¬ ∃ ζ ∈ aleph1In W, ∃ k : Idx, ZFSet.pair ζ (en k) ∈ A ∧ ∃ η ∈ aleph1In W, ∃ l : Idx,
        Extends (gcond U η l) (gcond U ξ c.2) ∧ Extends (gcond U η l) (gcond U ζ k)) := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, ξ', -, c', -, he, h1⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [de_en] at h1
    · exact fun h1 ↦ ⟨⟨hξ, en_mem_omega c⟩, ξ, hξ, _, en_mem_omega c, rfl, by rwa [de_en]⟩
  obtain ⟨δ, hδ, hpre⟩ := h.exists_sealed hN hS ZFSet.sep_subset fun j ξ hξ i ↦ by
    by_cases h1 : ∃ ζ ∈ aleph1In W, ∃ k : Idx, ZFSet.pair ζ (en k) ∈ A ∧ ∃ η ∈ aleph1In W,
        ∃ l : Idx, Extends (gcond U η l) (gcond U ξ i) ∧ Extends (gcond U η l) (gcond U ζ k)
    · obtain ⟨ζ, hζ, k, h1, η, hη, l, h2, h3⟩ := h1
      exact ⟨η, hη, l, (hSm hη).mpr (.inl ⟨ζ, hζ, k, h1, h3⟩), h2⟩
    · exact ⟨ξ, hξ, i, (hSm hξ).mpr (.inr h1), .refl _⟩
  have hδs := ho.isTransitive _ hδ
  replace hpre := hpre _ ho (fun _ h ↦ h) hδs
  have hδW := trans hO hδ
  have hB := prod_mem hδW hω
  -- each member of the antichain lies above one of countably many conditions
  have hex (a : ZFSet.{u}) (ha : a ∈ A) : ∃ b ∈ ZFSet.prod δ ZFSet.omega,
      ∃ ξ ∈ aleph1In W, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ ζ ∈ δ,
        ∃ c ∈ (ZFSet.omega : ZFSet.{u}), a = ZFSet.pair ξ n ∧ b = ZFSet.pair ζ c ∧
          Extends (gcond U ζ (de Idx c)) (gcond U ξ (de Idx n)) := by
    obtain ⟨ξ, hξ, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hAs ha)
    rw [← en_de (α := Idx) hn] at ha
    obtain ⟨_, ⟨ζ, hζ, i', h1, rfl⟩, r, hr, h2, h3⟩ := hpre 0 _ (gcond_mem hξ (de Idx n))
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hζ, en_mem_omega i'⟩, ξ, hξ, n, hn, ζ, hζ, _,
      en_mem_omega i', rfl, rfl, ?_⟩
    rw [de_en]
    rcases (hSm (hδs hζ)).mp h1 with ⟨ζ', -, k, h4, h5⟩ | h4
    · obtain ⟨rfl, h6⟩ := hAa _ _ _ _ ha h4 ⟨r, hr, h2, h3.trans h5⟩
      rwa [h6]
    · obtain ⟨η, hη, l, rfl⟩ := exists_gcond zero_mem_aleph1 hr
      exact (h4 ⟨ξ, hξ, _, ha, η, hη, l, h3, h2⟩).elim
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hA hB (by
    have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ρ 4 = ZFSet.pair (ρ 3) (ρ 2)) := by zfdef
    have h2 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ρ 5 = ZFSet.pair (ρ 1) (ρ 0)) := by zfdef
    exact .bex_const trans hO (.bex_const trans hω (.bex_const trans hδW (.bex_const trans hω
      (.and h1 (.and h2 (gcond_extends h.fam 1 3 (.ofDef (.var 0)) (.ofDef (.var 2))))))))) hex
  refine hasInjectionIn_trans hA hB hω ⟨f, hf, hff, fun a ha a' ha' b _ hb hb' ↦ ?_⟩
    (isCountableIn_prod hδW hω (isCountableIn_of_mem_aleph1In hδ) isCountableIn_omega)
  rw [pair_mem_iff_apply hff ha] at hb
  rw [pair_mem_iff_apply hff ha'] at hb'
  obtain ⟨ξ, hξ, n, hn, ζ, hζ, c, hc, rfl, h1, h2⟩ := hfs a ha
  obtain ⟨ξ', hξ', n', hn', ζ', hζ', c', hc', rfl, h1', h2'⟩ := hfs a' ha'
  rw [← hb] at h1
  rw [← hb', h1] at h1'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
  obtain ⟨rfl, h3⟩ := hAa ξ ξ' (de Idx n) (de Idx n') (by rwa [en_de hn]) (by rwa [en_de hn'])
    ⟨_, gcond_mem (hδs hζ) _, h2, h2'⟩
  rw [← en_de (α := Idx) hn, h3, en_de hn']

end CodedRun

end TopologyByExample.TrivialAutomorphisms
