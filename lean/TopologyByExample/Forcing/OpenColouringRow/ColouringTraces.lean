/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerSouslin.Colour

/-!
# Countable traces for colouring posets

Let `D` be a relation on `X`. The conditions of the colouring poset of `D` are finite partial
functions from `X` to `ω` without `D`-related elements of one colour. Suppose that for each
countable subset `C` of `X` countably many elements of `X` represent all the ways in which an
element of `X` is related to the members of `C`. Then the colouring poset has countable traces.

For relations on `ω₁` the hypothesis follows from a bounded property, `CountableRows`, which does
not change if the model is enlarged without changing `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree HechlerSouslin

variable {K : Set ZFSet.{u}} [TransitiveModel K] {X D : ZFSet.{u}}

/-- One of the pairs `(x, y)` and `(y, x)` belongs to `D`. -/
@[expose] def Joined (D x y : ZFSet.{u}) : Prop := ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D

/-- If countably many elements represent all the ways of being related to a countable set, then the
colouring poset has countable traces. -/
theorem hasCountableTraces_of_types {hX : X ∈ K} {hD : D ∈ K}
    (htypes : ∀ C ∈ K, C ⊆ X → IsCountableIn K C → ∃ Y ∈ K, Y ⊆ X ∧ IsCountableIn K Y ∧
      ∀ x ∈ X, ∃ y ∈ Y, ∀ c ∈ C, Joined D x c ↔ Joined D y c) :
    HasCountableTraces K (colourPoset K X D hX hD) := by
  intro 𝒦 h𝒦 h𝒦P h𝒦c
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  let P := colourConditions K X D
  let O := colourOrder X D
  have hP : P ∈ K := colourConditions_mem hX hD
  have hO : O ∈ K := colourOrder_mem hX hD
  have hm {p : ZFSet.{u}} (hp : p ∈ P) := (mem_colourConditions hX).mp hp
  -- the elements coloured by members of the family
  let U := ZFSet.sUnion 𝒦
  have hU : U ∈ K := sUnion_mem h𝒦
  have hUc : IsCountableIn K U := isCountableIn_sUnion_of_isCountableIn h𝒦 h𝒦c fun k hk ↦
    isCountableIn_of_isFiniteIn (trans h𝒦 hk) (hm (h𝒦P hk)).2.2.1
  let C := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ U) X
  have hC : C ∈ K := sep_mem_of_definable ((Delta0Pred.bex_const trans hw
    (Delta0Pred.pair_mem_const trans nonempty hU 1 0)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hX
  have hCc : IsCountableIn K C := by
    refine SouslinPair.countable_of_relation hC hU hUc
      (R := fun x a ↦ ∃ n ∈ ZFSet.omega, a = ZFSet.pair x n) ((Delta0Pred.bex_const trans hw
        (Delta0Pred.isPair trans nonempty 1 0 2)).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
          (fun x hx ↦ ?_) ?_
    · obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp hx
      exact ⟨_, h, n, hn, rfl⟩
    rintro x - y - _ - ⟨n, -, rfl⟩ ⟨m, -, h⟩
    exact (ZFSet.pair_inj.mp h).1
  obtain ⟨Y, hY, hYX, hYc, hYt⟩ := htypes C hC ZFSet.sep_subset hCc
  have hZ := prod_mem hY hw
  let F := b3FinSubsetsIn K (ZFSet.prod Y ZFSet.omega)
  have hF : F ∈ K := b3FinSubsetsIn_mem hZ
  have hFc : IsCountableIn K F := b3_hasInjectionIn_finSubsetsIn hZ hw (isCardinalIn_alephNatIn 0)
    (fun _ h ↦ h) (isCountableIn_prod hY hw hYc isCountableIn_omega)
  let R (t p : ZFSet.{u}) := ∀ k ∈ 𝒦, (∀ b ∈ p, Free O k b) ↔ ∀ b ∈ t, Free O k b
  have hfree (k b o : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Free (ρ o) (ρ k) (ρ b)) :=
    PureDelta0.ball k ((PureDelta0.pair_mem 0 (b + 1) (o + 1)).not.and
      (PureDelta0.pair_mem (b + 1) 0 (o + 1)).not)
  have hR : Definable2 K R := ((PureDelta0.ball 2 ((PureDelta0.ball 2 (hfree 1 0 5)).iff
    (PureDelta0.ball 1 (hfree 1 0 5)))).toDefinable2 (M := K) [𝒦, O] (by simp [h𝒦, hO])).of_iff
      fun _ _ ↦ Iff.rfl
  -- replace each coloured element by the representative of its type
  have hrep (n : ℕ) : ∀ p ∈ K, p ⊆ ZFSet.prod X ZFSet.omega → ∀ f ∈ K,
      IsBijection (zfNat n) p f → ∃ t ∈ F, R t p := by
    induction n with
    | zero =>
      intro p _ _ f _ hf
      have he : p = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
        obtain ⟨i, hi, _⟩ := hf.2.2 z hz
        exact ZFSet.notMem_empty _ hi
      exact ⟨∅, (mem_b3FinSubsetsIn hZ).mpr ⟨empty_mem K, ZFSet.empty_subset _, isFiniteIn_empty⟩,
        fun k _ ↦ he ▸ Iff.rfl⟩
    | succ n ih =>
      intro p hp hpX f hf hfb
      obtain ⟨a, ha, h1, h2, h3⟩ := b3_isBijection_sdiff_singleton hp hf hfb
      obtain ⟨t, ht, hRt⟩ := ih _ h1 (fun z hz ↦ hpX (ZFSet.mem_sdiff.mp hz).1) _ h2 h3
      obtain ⟨x, hx, m, hmω, rfl⟩ := ZFSet.mem_prod.mp (hpX ha)
      obtain ⟨y, hy, hxy⟩ := hYt x hx
      obtain ⟨htK, htZ, htf⟩ := (mem_b3FinSubsetsIn hZ).mp ht
      have hz := ZFSet.pair_mem_prod.mpr ⟨hy, hmω⟩
      refine ⟨insert (ZFSet.pair y m) t, (mem_b3FinSubsetsIn hZ).mpr
        ⟨insert_mem (trans hZ hz) htK, fun z h ↦ ?_, isFiniteIn_insert (trans hZ hz) htK htf⟩,
          fun k hk ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp h with rfl | h
        exacts [hz, htZ h]
      have hone : Free O k (ZFSet.pair x m) ↔ Free O k (ZFSet.pair y m) := by
        refine forall₂_congr fun a ha ↦ ?_
        obtain ⟨c, hc, n, hn, rfl⟩ := ZFSet.mem_prod.mp ((hm (h𝒦P hk)).2.1 ha)
        have hcC : c ∈ C := ZFSet.mem_sep.mpr ⟨hc, n, hn, ZFSet.mem_sUnion.mpr ⟨k, hk, ha⟩⟩
        have h := hxy c hcC
        rw [mem_colourOrder_pair hc hx hn, mem_colourOrder_pair hx hc hmω,
          mem_colourOrder_pair hc (hYX hy) hn, mem_colourOrder_pair (hYX hy) hc hmω]
        unfold Joined at h
        by_cases hnm : n = m
        · subst hnm
          tauto
        · have := Ne.symm hnm
          tauto
      constructor
      · intro h b hb
        rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
        · exact hone.mp (h _ ha)
        · exact (hRt k hk).mp (fun b hb ↦ h b (ZFSet.mem_sdiff.mp hb).1) b hb
      · intro h b hb
        by_cases hbe : b = ZFSet.pair x m
        · exact hbe ▸ hone.mpr (h _ (ZFSet.mem_insert _ _))
        · exact (hRt k hk).mpr (fun b hb ↦ h b (ZFSet.mem_insert_of_mem _ hb)) b
            (ZFSet.mem_sdiff.mpr ⟨hb, fun h ↦ hbe (ZFSet.mem_singleton.mp h)⟩)
  let F' := ZFSet.sep (fun t ↦ ∃ p ∈ P, R t p) F
  have hF' : F' ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans hP
    (hR.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) hF
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hF' hP hR fun t ht ↦
    (ZFSet.mem_sep.mp ht).2
  have hgi := isFunction_of_isFunc hgf
  refine ⟨ran g, ran_mem hg, fun p hp ↦ ?_, isCountableIn_of_hasSurjectionIn (ran_mem hg) hF'
    ⟨g, hg, ⟨fun z hz ↦ ?_, hgf.2⟩, fun q hq ↦ ?_⟩
      (isCountableIn_of_subset hF' hF ZFSet.sep_subset hFc), fun p hp ↦ ?_⟩
  · obtain ⟨t, ht⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hgf.1 ht)).2
  · obtain ⟨t, ht, q, -, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ht, mem_ran.mpr ⟨t, hz⟩⟩
  · obtain ⟨t, ht⟩ := mem_ran.mp hq
    exact ⟨t, (ZFSet.pair_mem_prod.mp (hgf.1 ht)).1, ht⟩
  · obtain ⟨hpK, hpX, ⟨n, f, hf, hfb⟩, -⟩ := hm hp
    obtain ⟨t, ht, hRt⟩ := hrep n p hpK hpX f hf hfb
    have ht' : t ∈ F' := ZFSet.mem_sep.mpr ⟨ht, p, hp, hRt⟩
    have hq := apply_mem_codomain hgf ht'
    refine ⟨apply g t, mem_ran.mpr ⟨t, pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ ht')⟩,
      fun k hk ↦ ?_⟩
    rw [compat_iff (h𝒦P hk) hp, compat_iff (h𝒦P hk) hq]
    exact (hRt k hk).trans (hgs t ht' k hk).symm

/-- For each `δ` in `W` the elements below some `δ'` in `W` represent all the ways of being related
to the members of `δ`. -/
@[expose] def CountableRows (W D : ZFSet.{u}) : Prop :=
  ∀ δ ∈ W, ∃ δ' ∈ W, ∀ x ∈ W, ∃ y ∈ δ', ∀ c ∈ δ, Joined D x c ↔ Joined D y c

/-- A relation on `ω₁` with countable rows gives a colouring poset with countable traces. -/
theorem CountableRows.hasCountableTraces (h : CountableRows (aleph1In K) D)
    {hX : aleph1In K ∈ K} {hD : D ∈ K} :
    HasCountableTraces K (colourPoset K (aleph1In K) D hX hD) := by
  refine hasCountableTraces_of_types fun C hC hCX hCc ↦ ?_
  obtain ⟨δ, hδ, hCδ⟩ := exists_bound_of_isCountableIn_aleph1 hC hCX hCc
  obtain ⟨δ', hδ', hr⟩ := h δ hδ
  exact ⟨δ', trans hX hδ', isOrdinal_aleph1In.isTransitive _ hδ', isCountableIn_of_mem_aleph1In hδ',
    fun x hx ↦ let ⟨y, hy, h⟩ := hr x hx; ⟨y, hy, fun c hc ↦ h c (hCδ c hc)⟩⟩

end TopologyByExample.Forcing.KeptPair
