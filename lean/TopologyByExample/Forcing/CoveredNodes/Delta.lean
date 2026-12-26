/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.CoherentTree.Antichains
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Families of finite partial functions on `ω₁`

A family of finite partial functions from `ω₁` to the natural numbers, indexed by an unbounded set
of countable ordinals, has an unbounded subfamily whose domains form a `Δ`-system and whose members
agree on the root. The family is given by a set of triples `(k, x, n)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K g : ZFSet.{u}}

/-- An uncountable set of countable ordinals is unbounded. -/
theorem isCofinal_of_uncountable (hK : K ∈ N) (hKs : K ⊆ aleph1In N)
    (h : ¬ IsCountableIn N K) : IsCofinalAleph1In N K := by
  intro γ hγ
  by_contra! hno
  have hW := aleph1In_mem (M := N)
  have hγN := trans hW hγ
  refine h (isCountableIn_of_subset hK (insert_mem hγN hγN) (fun x hx ↦ ?_)
    (isCountableIn_insert hγN hγN (isCountableIn_of_mem_aleph1In hγ)))
  have ho := isOrdinal_aleph1In (M := N)
  rcases (ho.mem (hKs hx)).mem_trichotomous (ho.mem hγ) with h' | h' | h'
  · exact ZFSet.mem_insert_iff.mpr (.inr h')
  · exact ZFSet.mem_insert_iff.mpr (.inl h')
  · exact (hno x hx h').elim

/-- An unbounded set of countable ordinals is uncountable. -/
theorem not_isCountableIn_of_cofinal (hK : K ∈ N) (hKs : K ⊆ aleph1In N)
    (h : IsCofinalAleph1In N K) : ¬ IsCountableIn N K := fun hc ↦
  let ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hK hKs hc
  let ⟨ξ, hξ, h'⟩ := h β hβ
  ZFSet.mem_asymm h' (hb ξ hξ)

/-- **Finite partial functions.** An unbounded family of finite partial functions has an unbounded
subfamily such that the common points of the domains of two different members lie in a fixed set and
all members have the same values on this set. -/
theorem exists_deltaSystem (hK : K ∈ N) (hKs : K ⊆ aleph1In N) (hKu : IsCofinalAleph1In N K)
    (hg : g ∈ N) (hgs : g ⊆ ZFSet.prod (aleph1In N) (ZFSet.prod (aleph1In N) ZFSet.omega))
    (hf : ∀ k ∈ K, {z | ZFSet.pair k z ∈ g}.Finite) :
    ∃ L ∈ N, L ⊆ K ∧ IsCofinalAleph1In N L ∧ ∃ r ∈ N, r ⊆ aleph1In N ∧
      (∀ k ∈ L, ∀ l ∈ L, k ≠ l → ∀ x n m, Tr g k x n → Tr g l x m → x ∈ r) ∧
        ∀ k ∈ L, ∀ l ∈ L, ∀ x ∈ r, ∀ n, Tr g k x n → Tr g l x n := by
  have hW := aleph1In_mem (M := N)
  have hω := omega_mem (M := N)
  have h1 : zfNat.{u} 1 ∈ N := trans hω (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ N := trans hω (zfNat_mem_omega 2)
  have h0 := empty_mem N
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr zero_lt_two
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr one_lt_two
  have h01 : zfNat.{u} 1 ≠ ∅ := fun h ↦ one_ne_zero (zfNat_injective (h : zfNat 1 = zfNat 0))
  have hgd : Definable3 N (Tr g) := by unfold Tr; zfdef
  have hgm {k x n} (h : Tr g k x n) : k ∈ aleph1In N ∧ x ∈ aleph1In N ∧ n ∈ ZFSet.omega :=
    (ZFSet.pair_mem_prod.mp (hgs h)).imp_right ZFSet.pair_mem_prod.mp
  let X := ZFSet.prod (zfNat.{u} 2) (aleph1In N)
  have hX : X ∈ N := prod_mem h2 hW
  -- the domain of the function with index `k`, together with a mark for `k`
  let φ (k z : ZFSet.{u}) : Prop := z = ZFSet.pair (zfNat 1) k ∨
    ∃ x ∈ aleph1In N, ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair ∅ x ∧ Tr g k x n
  let S (k d : ZFSet.{u}) : Prop := ∀ z ∈ X, z ∈ d ↔ φ k z
  have hφ : Definable2 N φ := by zfdef [hgd]
  have hS : Definable2 N S := by zfdef [hφ]
  have hmark {k z} (hk : k ∈ aleph1In N) (h : z = ZFSet.pair (zfNat.{u} 1) k) : z ∈ X :=
    h ▸ ZFSet.pair_mem_prod.mpr ⟨h12, hk⟩
  have hSi {k k' d} (hk : k ∈ aleph1In N) (h : S k d) (h' : S k' d) : k = k' := by
    rcases (h' _ (hmark hk rfl)).mp ((h _ (hmark hk rfl)).mpr (.inl rfl)) with h | h
    · exact (ZFSet.pair_inj.mp h).2
    · obtain ⟨x, -, n, -, h, -⟩ := h
      exact (h01 (ZFSet.pair_inj.mp h).1).elim
  have hF := b3FinSubsetsIn_mem hX
  let 𝒜 := ZFSet.sep (fun d ↦ ∃ k ∈ K, S k d) (b3FinSubsetsIn N X)
  have h𝒜 : 𝒜 ∈ N := sep_mem_of_definable (by zfdef [hS]) hF
  have hsub {d} (hd : d ∈ 𝒜) : d ⊆ X ∧ IsFiniteIn N d :=
    ((mem_b3FinSubsetsIn hX).mp (ZFSet.mem_sep.mp hd).1).2
  have hex (k) (hk : k ∈ K) : ∃ d ∈ 𝒜, S k d := by
    have hkN := trans hK hk
    have hd : ZFSet.sep (φ k) X ∈ N := sep_mem_of_definable (by zfdef [hφ]) hX
    have hdS : S k (ZFSet.sep (φ k) X) := fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)
    refine ⟨_, ZFSet.mem_sep.mpr ⟨(mem_b3FinSubsetsIn hX).mpr ⟨hd, ZFSet.sep_subset,
      PartitionPromise.isFiniteIn_of_finite hd (((Set.finite_singleton
        (ZFSet.pair (zfNat.{u} 1) k)).union ((hf k hk).image fun z ↦
          ZFSet.pair ∅ (Classical.epsilon fun x ↦ ∃ n, z = ZFSet.pair x n))).subset ?_)⟩,
            k, hk, hdS⟩, hdS⟩
    rintro z hz
    rcases (ZFSet.mem_sep.mp hz).2 with h | ⟨x, -, n, -, rfl, h⟩
    · exact .inl h
    · refine .inr ⟨ZFSet.pair x n, h, ?_⟩
      have he := Classical.epsilon_spec (p := fun y ↦ ∃ m, ZFSet.pair x n = ZFSet.pair y m)
        ⟨x, n, rfl⟩
      obtain ⟨m, hm⟩ := he
      exact congrArg _ (ZFSet.pair_inj.mp hm).1.symm
  have h𝒜u : ¬ IsCountableIn N 𝒜 := fun hc ↦ not_isCountableIn_of_cofinal hK hKs hKu
    (SouslinPair.countable_of_relation hK h𝒜 hc hS hex fun k hk _ _ _ _ ↦ hSi (hKs hk))
  obtain ⟨ℬ, hℬ, hℬ𝒜, hℬu, r, hr, hroot⟩ := delta_system_lemma h𝒜 h𝒜u fun d hd ↦ (hsub hd).2
  let K₁ := ZFSet.sep (fun k ↦ ∃ d ∈ ℬ, S k d) K
  have hK₁ : K₁ ∈ N := sep_mem_of_definable (by zfdef [hS]) hK
  have hK₁K : K₁ ⊆ K := ZFSet.sep_subset
  have hK₁u : ¬ IsCountableIn N K₁ := fun hc ↦ hℬu
    (SouslinPair.countable_of_relation (R := fun d k ↦ S k d) hℬ hK₁ hc (by zfdef [hS])
      (fun d hd ↦ let ⟨k, hk, h⟩ := (ZFSet.mem_sep.mp (hℬ𝒜 hd)).2
        ⟨k, ZFSet.mem_sep.mpr ⟨hk, d, hd, h⟩, h⟩) fun d hd d' hd' k _ h h' ↦ ZFSet.ext fun z ↦
          ⟨fun hz ↦ have hzX := (hsub (hℬ𝒜 hd)).1 hz; (h' z hzX).mpr ((h z hzX).mp hz),
            fun hz ↦ have hzX := (hsub (hℬ𝒜 hd')).1 hz; (h z hzX).mpr ((h' z hzX).mp hz)⟩)
  -- the values on the root
  let r₀ := ZFSet.sep (fun x ↦ ZFSet.pair ∅ x ∈ r) (aleph1In N)
  have hr₀ : r₀ ∈ N := sep_mem_of_definable (by zfdef) hW
  have hr₀f : {x | x ∈ r₀}.Finite := by
    obtain ⟨d, hd⟩ : ∃ d, d ∈ ℬ := by
      by_contra! h
      exact hℬu ((ZFSet.eq_empty ℬ).mpr h ▸ isCountableIn_empty)
    obtain ⟨d', hd', hne⟩ : ∃ d' ∈ ℬ, d ≠ d' := by
      by_contra! h
      exact hℬu (CccPrecaliber.isCountableIn_of_finite hℬ ((Set.finite_singleton d).subset
        fun x hx ↦ (h x hx).symm))
    have hdf := CohenSymmetry.finite_out (hsub (hℬ𝒜 hd)).2
    refine Set.Finite.of_finite_image (f := ZFSet.pair ∅) (hdf.subset ?_) fun x _ y _ h ↦
      (ZFSet.pair_inj.mp h).2
    rintro _ ⟨x, hx, rfl⟩
    exact (ZFSet.mem_inter.mp ((hroot d hd d' hd' hne).symm ▸ (ZFSet.mem_sep.mp hx).2)).1
  have hr₀c := CccPrecaliber.isCountableIn_of_finite hr₀ hr₀f
  have hV := prod_mem hr₀ hω
  have hVF := b3FinSubsetsIn_mem hV
  have hVc : IsCountableIn N (b3FinSubsetsIn N (ZFSet.prod r₀ ZFSet.omega)) :=
    b3_hasInjectionIn_finSubsetsIn hV hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (isCountableIn_prod hr₀ hω hr₀c isCountableIn_omega)
  obtain ⟨a, haV, hau⟩ := CoherentTree.exists_uncountable_class hK₁ hVF hVc hK₁u
    (R := fun k a ↦ ∀ x ∈ r₀, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair x n ∈ a ↔ Tr g k x n)
    (by zfdef [hgd]) fun k hk ↦ by
      have hkN := trans hK₁ hk
      have hs : ZFSet.sep (fun z ↦ ZFSet.pair k z ∈ g) (ZFSet.prod r₀ ZFSet.omega) ∈ N :=
        sep_mem_of_definable (by zfdef) hV
      refine ⟨_, (mem_b3FinSubsetsIn hV).mpr ⟨hs, ZFSet.sep_subset,
        PartitionPromise.isFiniteIn_of_finite hs ((hf k (hK₁K hk)).subset fun z hz ↦
          (ZFSet.mem_sep.mp hz).2)⟩, fun x hx n hn ↦ ?_⟩
      exact ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩))
  let L := ZFSet.sep (fun k ↦ ∀ x ∈ r₀, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair x n ∈ a ↔ Tr g k x n) K₁
  have haN := trans hVF haV
  have hL : L ∈ N := sep_mem_of_definable (by zfdef [hgd]) hK₁
  have hLK : L ⊆ K := fun k hk ↦ hK₁K (ZFSet.mem_sep.mp hk).1
  refine ⟨L, hL, hLK, isCofinal_of_uncountable hL (fun k hk ↦ hKs (hLK hk)) hau, r₀, hr₀,
    ZFSet.sep_subset, fun k hk l hl hkl x n m hn hm ↦ ?_, fun k hk l hl x hx n hn ↦ ?_⟩
  · obtain ⟨-, d, hd, hkd⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hk).1
    obtain ⟨-, d', hd', hld⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hl).1
    have hne : d ≠ d' := fun h ↦ hkl (hSi (hKs (hLK hk)) hkd (h ▸ hld))
    obtain ⟨-, hx, hnω⟩ := hgm hn
    have hzX : ZFSet.pair ∅ x ∈ X := ZFSet.pair_mem_prod.mpr ⟨h02, hx⟩
    refine ZFSet.mem_sep.mpr ⟨hx, hroot d hd d' hd' hne ▸ ZFSet.mem_inter.mpr
      ⟨(hkd _ hzX).mpr (.inr ⟨x, hx, n, hnω, rfl, hn⟩),
        (hld _ hzX).mpr (.inr ⟨x, hx, m, (hgm hm).2.2, rfl, hm⟩)⟩⟩
  · have hnω := (hgm hn).2.2
    exact ((ZFSet.mem_sep.mp hl).2 x hx n hnω).mp (((ZFSet.mem_sep.mp hk).2 x hx n hnω).mpr hn)

end TopologyByExample.Forcing.PnRows
