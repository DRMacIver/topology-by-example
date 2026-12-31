/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Covered
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# The opposite-bit argument rules out uncountable Q-sets

A sequence of `ω₁` reals appears early in the iteration. Code a subset of the sequence by
later bits. If it is relatively Fσ, keep the earlier stage and a countable model containing
the code fixed while changing a bit. Membership in the union of closed sets is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel ForcingPoset

variable {M : CTM.{u}} {B : Book M} {A K γ e : ZFSet.{u}} {G : Set ZFSet.{u}}

private theorem fresh {S : ZFSet.{u}} (he : e ∈ M.carrier)
    (hi : IsInjection (aleph1In M.carrier) S e)
    (hk : K ∈ M.carrier) (hc : IsCountableIn M.carrier K)
    {D : Set ZFSet.{u}} (hd : D.Finite) :
    ∃ i ∈ aleph1In M.carrier, apply e i ∉ K ∧ apply e i ∉ D := by
  obtain ⟨E, hE, hEf, hE'⟩ := exists_isFiniteIn_of_finite (hd.inter_of_left M.carrier)
    fun _ hx ↦ hx.2
  by_contra! h
  have hu := union_mem hk hE
  refine not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem hu
    ⟨e, he, ⟨?_, hi.1.2⟩, ?_⟩ (isCountableIn_union hk hE hc (isCountableIn_of_isFiniteIn hE hEf)))
  · intro z hz
    obtain ⟨i, hi', j, -, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hi.1) hz]
    refine ZFSet.pair_mem_prod.mpr ⟨hi', ZFSet.mem_union.mpr (or_iff_not_imp_left.mpr ?_)⟩
    exact fun hn ↦ (hE' _).mpr ⟨h _ hi' hn, apply_mem he (trans aleph1In_mem hi')⟩
  · exact fun _ hx _ hy _ _ h1 h2 ↦ hi.2 _ hx _ hy _ (ZFSet.pair_mem_prod.mp
      (hi.1.1 h1)).2 h1 h2

/-- Every tail of the iteration contains a copy of `ω₁`. -/
theorem aleph1_into_tail (hγ : γ ∈ aleph2In M.carrier) :
    HasInjectionIn M.carrier (aleph1In M.carrier) (ZFSet.sep (γ ⊆ ·) (aleph2In M.carrier)) := by
  have hg := trans aleph2In_mem hγ
  have hs : ZFSet.sep (γ ⊆ ·) (aleph2In M.carrier) ∈ M.carrier :=
    sep_mem_of_definable (by zfdef) aleph2In_mem
  refine hasInjectionIn_aleph1_of_not_isCountableIn hs fun hc ↦ ?_
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hs ZFSet.sep_subset
    (hasInjectionIn_trans hs omega_mem aleph1In_mem hc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  have hl := hb (ZFSet.mem_sep.mpr ⟨hγ, fun _ h ↦ h⟩)
  exact ZFSet.mem_irrefl β (hb (ZFSet.mem_sep.mpr
    ⟨hβ, (isOrdinal_aleph2In.mem hβ).isTransitive _ hl⟩))

/-- A late bit sequence cannot be read by a relative Fσ code on an early sequence. -/
theorem HasPresentations.noQ (h : B.HasPresentations A) (good : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hg : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsQSetIn (M.extend _ hg).carrier := by
  let P := B.poset B.index_top
  let O := aleph1In M.carrier
  have ho : O ∈ M.carrier := aleph1In_mem
  have hd : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_ext B.index_top hg
  rintro ⟨X, hX, hu, hQ⟩
  obtain ⟨x, hx, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hu
  rw [B.aleph1_stage _ hg] at hi
  obtain ⟨γ, hγ, hh⟩ := exists_stage_forall hg [segments O x] fun Y hy ↦ by
    obtain rfl := List.mem_singleton.mp hy
    exact ⟨segments_mem (hsub ho) hx, _, prod_mem ho hd,
      hasInjectionIn_prod_of_bounds ho isCardinalIn_aleph1In omega_subset_aleph1In ho hd
        (hasInjectionIn_refl ho) (hasInjectionIn_trans hd omega_mem ho isCountableIn_rndBinSeqs
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)), segments_subset⟩
  have hj := B.index_lt hγ
  have hs := B.index_subset hj
  have hK := res_generic B.index_top hj hs hg
  obtain ⟨s, hsm, hsn, hev⟩ := hh hK _ (List.mem_singleton.mpr rfl)
  let σ : P.Name := ⟨s, hsm, isName_of_subset (domain_mono B.index_top hj hs) hsn⟩
  have eq (L) : val L s = val (B.res L γ) s := val_eq_of_inter_eq rfl hsn
  have heq : σ.eval hg = segments O x := (eq G).trans hev
  obtain ⟨e, he, hei⟩ := aleph1_into_tail hγ
  obtain ⟨τ, p, hp, hf⟩ := exists_forced_cover hg hX hQ hx hi heq he
  obtain ⟨θ, K, k, hk⟩ := B.exists_submodel h.mem [τ.code, rndBinSeqs] (by simp [τ.mem, hd])
  simp only [List.forall_mem_cons] at hk
  obtain ⟨L, R, hl, hr, hpl, hpr, heq', hm, D, hD, hflip⟩ := h.flip k good hj (hg.subset hp)
  obtain ⟨i, hi', hik, hiD⟩ := fresh he hei k.internal k.countable hD
  obtain ⟨hβ, hγβ⟩ := ZFSet.mem_sep.mp (apply_mem_codomain hei.1 hi')
  obtain ⟨hlc, hcl⟩ := hf L hl hpl
  obtain ⟨hrc, hcr⟩ := hf R hr hpr
  have hσ : σ.eval hl = σ.eval hr := by
    change val L s = val R s
    rw [eq L, eq R, heq']
  refine hflip _ hβ hγβ hik hiD ?_
  rw [← B.mem_bitName hl hβ, ← B.mem_bitName hr hβ, hcl _ hi', hcr _ hi', hσ]
  exact k.covered_iff hk.2.1 hl hr hm hk.1 hlc hrc (fun _ _ ↦ Iff.rfl)

end TopologyByExample.Forcing.Book
