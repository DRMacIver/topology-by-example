/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Decide
public import TopologyByExample.Forcing.BoundedQSet.QSet
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.Combinatorics.Often
import TopologyByExample.Forcing.Definability.Choice

/-!
# The generic function separates

The generic object of the coding forcing for `Y` gives a set of natural numbers which almost
contains the rows of `A` with index in `Y` and is almost disjoint from the other rows. A tower
remains rapid when old functions dominate the new functions. It still has unbounded gaps
when the old functions remain unbounded.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

/-- A tower remains a tower if new functions are dominated by old ones. -/
theorem IsTower.extend_of_dominated {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {I B A : ZFSet.{u}} (h : IsTower V I B A)
    (hs : ∀ f ∈ omegaFunsIn W, ∃ g ∈ omegaFunsIn V, ∀ n ∈ ZFSet.omega,
      apply f n ∈ apply g n) :
    IsTower W I B A := by
  refine ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, fun f hf hff ↦ ?_⟩
  obtain ⟨g, hg, hfg⟩ := hs f (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  obtain ⟨hgV, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨i, hi, m, hm, hg⟩ := h.2.2.2.2 g hgV hgf
  refine ⟨i, hi, m, hm, fun x hx hmx hxB y hy hyB hxy z _ hxz ↦ ?_⟩
  have := hg x hx hmx hxB y hy hyB hxy _ (apply_mem_codomain hgf hx)
    (pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hx))
  have hz := hfg x hx
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hxz] at hz
  exact (isOrdinal_omega.mem hy).isTransitive _ this hz

open Hechler in
/-- Bound the values of `g` through the cut `f(n)`. -/
private theorem exists_envelope {V : Set ZFSet.{u}} [TransitiveModel V] {f g : ZFSet.{u}}
    (hf : f ∈ omegaFunsIn V) (hg : g ∈ omegaFunsIn V) :
    ∃ H ∈ omegaFunsIn V, ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, k ⊆ apply f n →
      apply g k ⊆ apply H n := by
  obtain ⟨hf, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨hg, hgf⟩ := mem_omegaFunsIn.mp hg
  have hω := omega_mem (M := V)
  obtain ⟨H, hH, hHf, hs⟩ := exists_selector_of_definable
    (P := fun n z ↦ ∃ t ∈ ZFSet.omega.{u}, ZFSet.pair n t ∈ f ∧
      ∀ k ∈ insert t t, ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair k j ∈ g → j ⊆ z)
    hω hω (by zfdef) fun n hn ↦ by
      obtain ⟨t, ht, -⟩ := hff.2 n hn
      have htω := (ZFSet.pair_mem_prod.mp (hff.1 ht)).2
      obtain ⟨z, hz, hs⟩ := uniform (P := fun k z ↦ apply g k ⊆ z)
        (fun _ _ _ h h' _ hx ↦ h (h' hx)) (ZFSet.omega_succ htω) fun k hk ↦
          ⟨_, apply_mem_codomain hgf (isOrdinal_omega.isTransitive _
            (ZFSet.omega_succ htω) hk), fun _ h ↦ h⟩
      exact ⟨z, hz, t, htω, ht, fun k hk j _ hj ↦
        apply_eq_of_mem (isFunction_of_isFunc hgf) hj ▸ hs k hk⟩
  refine ⟨H, mem_omegaFunsIn.mpr ⟨hH, hHf⟩, fun n hn k hk hle ↦ ?_⟩
  obtain ⟨t, htω, ht, hb⟩ := hs n hn
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) ht] at hle
  exact hb k (mem_of_subset_of_mem hk (ZFSet.omega_succ htω) hle (ZFSet.mem_insert _ _))
    _ (apply_mem_codomain hgf hk)
    (pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hk))

open Hechler in
/-- **Preserving unbounded gaps.** Let the old functions remain unbounded. If the next
point of the row after `n` lies before `g(n)`, use that point as the cut instead. -/
theorem IsTower.extend_of_unbounded {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {I B A : ZFSet.{u}} (h : IsTower V I B A)
    (hu : IsUnboundedIn W (omegaFunsIn V)) : IsTower W I B A .unbounded := by
  refine ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, fun g hg hgf ↦ ?_⟩
  have hgW := mem_omegaFunsIn.mpr ⟨hg, hgf⟩
  obtain ⟨G, hG, hgs⟩ := exists_envelope hgW hgW
  obtain ⟨f, hf, hfg⟩ := hu.2 G hG
  obtain ⟨F, hF, hfs⟩ := exists_envelope
    (mem_omegaFunsIn.mpr ⟨idFunc_mem omega_mem, (isBijection_idFunc _).1.1⟩) hf
  obtain ⟨hF, hFf⟩ := mem_omegaFunsIn.mp hF
  obtain ⟨i, hi, a, ha, hgap⟩ := h.2.2.2.2 F hF hFf
  refine ⟨i, hi, fun m hm ↦ ?_⟩
  obtain ⟨n, hn, han, hfg⟩ : ∃ n ∈ ZFSet.omega.{u}, a ∪ m ⊆ n ∧ ¬ apply f n ⊆ apply G n := by
    by_contra! hb
    exact hfg ⟨_, union_mem_omega ha hm, hb⟩
  have hmn : m ⊆ n := fun _ h ↦ han (ZFSet.mem_union.mpr (.inr h))
  by_cases he : ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair i y ∈ B → n ∈ y → apply g n ∈ y
  · exact ⟨n, hn, hmn, fun y hy hyB hny z _ hz ↦
      apply_eq_of_mem (isFunction_of_isFunc hgf) hz ▸ he y hy hyB hny⟩
  push Not at he
  obtain ⟨y, hy, hyB, hny, hgy⟩ := he
  have hsub := (isOrdinal_omega.mem hy).isTransitive _ hny
  have hay : a ⊆ y := fun _ h ↦ hsub (han (ZFSet.mem_union.mpr (.inl h)))
  have hGf := ((isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn)).subset_total
    (isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hG).2 hn))).resolve_left hfg
  have hgG := hgs n hn y hy (omega_subset_of_not_mem (apply_mem_codomain hgf hn) hy hgy)
  have hfF := hfs y hy n hn (by rw [apply_idFunc hy]; exact hsub)
  refine ⟨y, hy, fun _ h ↦ hsub (hmn h), fun k hk hkB hyk z hz hgz ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hgz] at hz ⊢
  exact mem_of_subset_of_mem hz hk (fun _ h ↦ hfF (hGf (hgG h)))
    (hgap y hy hay hyB k hk hkB hyk _ (apply_mem_codomain hFf hy)
      (pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hy)))

/-- The hypothesis on an extension needed to use an originally rapid tower. -/
def GapDemand.extension (d : GapDemand) (V W : Set ZFSet.{u})
    [TransitiveModel V] [TransitiveModel W] : Prop :=
  match d with
  | .rapid => ∀ f ∈ omegaFunsIn W, ∃ g ∈ omegaFunsIn V, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n
  | .unbounded => IsUnboundedIn W (omegaFunsIn V)

/-- The corresponding gap condition survives the extension. -/
theorem IsTower.extend {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {I B A : ZFSet.{u}} {mode : GapDemand} (h : IsTower V I B A)
    (he : mode.extension V W) : IsTower W I B A mode := by
  cases mode
  · exact h.extend_of_dominated he
  · exact h.extend_of_unbounded he

/-- The generic object of the coding forcing gives a separating set. -/
theorem Setting.exists_separates (M : CTM.{u}) {B A e Y : ZFSet.{u}}
    {mode : GapDemand} (S : Setting M.carrier B A e Y mode)
    {I : ZFSet.{u}} (hI : I = aleph1In M.carrier)
    {hIM : I ∈ M.carrier} {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier}
    {hY : Y ∈ M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (codePoset M.carrier hIM hB hA he hY mode) H) :
    ∃ P ∈ (M.extend _ hH).carrier, Separates I A Y P := by
  subst hI
  let Q := codePoset M.carrier aleph1In_mem hB hA he hY mode
  let W := (M.extend _ hH).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension _ hH.one_mem
  have hgW : genericSet Q H ∈ W := genericSet_mem_genericExtension _ hH.toIsFilter
  have hgH {p} : p ∈ genericSet Q H ↔ p ∈ H := mem_genericSet hH.subset
  have h1 : zfNat.{u} 1 ∈ W := trans omega_mem (zfNat_mem_omega 1)
  have hhas := definable_has (V := W) (hsub he)
  have hhasM := definable_has (V := M.carrier) he
  have hfr := definable_free (V := M.carrier) he
  refine ⟨ZFSet.sep (fun k ↦ ∃ p ∈ genericSet Q H, Has e p k (zfNat 1)) ZFSet.omega,
    sep_mem_of_definable (by zfdef [hhas]) omega_mem, fun i hi ↦ ?_⟩
  have hiM := trans aleph1In_mem hi
  have hC := S.memC
  obtain ⟨q, hqH, hq⟩ := hH.meets_dense (ZFSet.sep (fun q ↦ ∃ m ∈ ZFSet.omega.{u},
    ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → ZFSet.pair i k ∈ A → ¬Free e q k)
      (Cnd M.carrier B A e Y mode))
    (sep_mem_of_definable (by zfdef [hfr]) hC) fun p hp ↦ by
      obtain ⟨q, hq, hqp, -, h⟩ := S.coding.exists_decide hp (empty_mem _) hi (m := 0)
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, ev_iff.mpr h⟩, codePoset_le.mpr ⟨hq, hp, hqp⟩⟩
  obtain ⟨hqC, hq⟩ := ZFSet.mem_sep.mp hq
  have hc := (S.mem_iff.mp hqC).2.2.2.2.2 i hi
  filter_upwards [ev_iff.mp hq, ev_iff.mp hc] with k h₁ h₂ hkA
  have hk := zfNat_mem_omega.{u} k
  constructor
  · intro hkP
    obtain ⟨-, p, hp, hhp⟩ := ZFSet.mem_sep.mp hkP
    by_contra hiY
    rcases not_free.mp (h₁ hkA) with h | h
    · obtain ⟨r, hr, hrp, hrq⟩ := hH.directed (hgH.mp hp) hqH
      exact S.coding.single (hH.subset hr) hk (h.mono (codePoset_le.mp hrq).2.2)
        (hhp.mono (codePoset_le.mp hrp).2.2)
    · exact (h₂ hkA).2 hiY h
  · intro hiY
    rcases not_free.mp (h₁ hkA) with h | h
    · exact ((h₂ hkA).1 hiY h).elim
    · exact ZFSet.mem_sep.mpr ⟨hk, q, hgH.mpr hqH, h⟩

/-- A small set remains small if a small set is added as an element. -/
theorem small_insert {V : Set ZFSet.{u}} [TransitiveModel V] {x E : ZFSet.{u}}
    (hx : x ∈ PartitionForcing.Small V) (hE : E ∈ PartitionForcing.Small V) :
    insert x E ∈ PartitionForcing.Small V := by
  have h2 := aleph2In_mem (M := V)
  have h0 : ({x} : ZFSet.{u}) ∈ PartitionForcing.Small V :=
    singleton_mem_heredCardLtIn h2 aleph2_regular omega_mem_aleph2 hx
  have hu := upair_mem_heredCardLtIn h2 aleph2_regular omega_mem_aleph2 h0 hE
  obtain ⟨hxV, κ, hκ, hi⟩ := (mem_heredCardLtIn h2 isCardinalIn_aleph2In).mp hu
  have hiV : insert x E ∈ V := insert_mem (trans small_mem hx) (trans small_mem hE)
  have hs : tc (insert x E) ⊆ tc {{x}, E} := by
    refine tc_subset_of_isTransitive (fun z hz ↦ ?_) (isTransitive_tc _)
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact isTransitive_tc _ _ (subset_tc _ (ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
    · exact isTransitive_tc _ _ (subset_tc _ (ZFSet.mem_pair.mpr (.inr rfl))) hz
  exact (mem_heredCardLtIn h2 isCardinalIn_aleph2In).mpr ⟨hiV, κ, hκ,
    hasInjectionIn_trans (tc_mem hiV) (tc_mem hxV) (trans h2 hκ)
      (hasInjectionIn_of_subset (tc_mem hiV) hs) hi⟩

end TopologyByExample.Forcing.BoundedQSet
