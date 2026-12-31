/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Name
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Extension.ReadName
import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A ground test for keeping bounded sets countable

An uncountable bounded set for a relation on `ω₁` in a ccc extension gives
an unbounded family of indices with conditions forcing membership. Each
finite subset with compatible conditions has a strict upper bound for
the relation. Conversely, some generic meets the family unboundedly often.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset

/-- Read a named subset of `X` below `p` as a ground table of pairs
`(label, condition)`. Outside the cone the table reads as the empty set. -/
theorem ForcingPoset.exists_table_below {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X p : ZFSet.{u}} (σ : P.Name) (hx : X ∈ M.carrier) (hp : p ∈ P.P) :
    ∃ W ∈ M.carrier, ∀ H, ∀ hh : IsGeneric P H, ∀ i ∈ X,
      (∃ q ∈ H, ZFSet.pair i q ∈ W) ↔ p ∈ H ∧ i ∈ σ.eval hh := by
  obtain ⟨A, ha, hm, he⟩ := P.exists_decisions_of_name σ.mem σ.isName hx
  let W := ZFSet.pairSep (fun i q ↦ ZFSet.pair q p ∈ P.le ∧ ZFSet.pair q i ∈ A) X P.P
  have hw : W ∈ M.carrier := by
    have := P.P_mem
    have := P.le_mem
    have := trans P.P_mem hp
    exact pairSep_mem (by zfdef) hx P.P_mem
  refine ⟨W, hw, fun H hh i hi ↦ ?_⟩
  constructor
  · rintro ⟨q, hq, hqi⟩
    obtain ⟨-, -, hqp, hqi⟩ := pair_mem_pairSep.mp hqi
    exact ⟨hh.upward hq hp hqp, (he H hh i hi).mpr ⟨_, hq, hqi⟩⟩
  rintro ⟨hp, hi'⟩
  obtain ⟨r, hr, hri⟩ := (he H hh i hi).mp hi'
  obtain ⟨q, hq, hqp, hqr⟩ := hh.directed hp hr
  exact ⟨q, hq, pair_mem_pairSep.mpr ⟨hi, hh.subset hq, hqp, hm r q i hqr hri⟩⟩

/-- Every unbounded table of indices and conditions admits a finite set
of indices which can occur together but have no common strict upper bound. -/
@[expose] def KeepsBoundsCountable (V : Set ZFSet.{u}) (O X L D : ZFSet.{u}) : Prop :=
  ∀ W ∈ V, (∀ γ ∈ O, ∃ i ∈ O, ∃ p ∈ X, γ ∈ i ∧ ZFSet.pair i p ∈ W) →
    ∃ c ∈ V, c ⊆ O ∧ IsFiniteIn V c ∧
      (∃ t ∈ X, ∀ i ∈ c, ∃ p ∈ X, ZFSet.pair i p ∈ W ∧ ZFSet.pair t p ∈ L) ∧
      ¬ ∃ j ∈ O, ∀ i ∈ c, i ∈ j ∧ ZFSet.pair i j ∈ D

theorem uniform_keepsBoundsCountable : Uniform.{u} fun V _ ρ ↦
    KeepsBoundsCountable V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold KeepsBoundsCountable
  uform_auto

namespace KeepsBoundsCountable

variable {V V' : Set ZFSet.{u}} {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {O X L D : ZFSet.{u}}

theorem anti [TransitiveModel V'] (h : KeepsBoundsCountable V O X L D)
    (hsub : V' ⊆ V) (ho : O ∈ V') : KeepsBoundsCountable V' O X L D := by
  intro W hw hu
  obtain ⟨c, hc, hs, hf, h⟩ := h W (hsub hw) hu
  have hm := (mem_finSubsetsIn ho).mp (finSubset_mem_ground ho hc hs hf)
  exact ⟨c, hm.1, hs, hm.2.2, h⟩

/-- A single condition suffices to recover the ground bound. -/
theorem ground [TransitiveModel V]
    (h : KeepsBoundsCountable V (aleph1In V) X L D) {p} (hp : p ∈ X)
    (hpm : p ∈ V)
    (A) (ha : A ∈ V) (hs : A ⊆ aleph1In V) (hb : BoundedSetIn V (aleph1In V) D A) :
    IsCountableIn V A := by
  by_contra hu
  obtain ⟨c, hc, _, hf, ⟨_, _, ht⟩, hn⟩ := h _ (prod_mem ha (singleton_mem hpm))
    fun γ hγ ↦ by
      obtain ⟨i, hi, hγi⟩ := unbounded_of_uncountable_aleph1 ha hs hu γ hγ
      exact ⟨i, hs hi, p, hp, hγi, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mpr rfl⟩⟩
  exact hn (hb c hc ((finitePartIn_iff hc).mpr ⟨fun i hi ↦
    let ⟨_, _, h, _⟩ := ht i hi
    (ZFSet.pair_mem_prod.mp h).1, hf.finite⟩))

/-- Some generic filter meets the rows of an unbounded table at
uncountably many indices in the extension. -/
theorem _root_.TopologyByExample.Forcing.Filling.exists_generic_uncountable
    (hp : HasCCC M.carrier P) {W} (hW : W ∈ M.carrier)
    (hu : ∀ γ ∈ aleph1In M.carrier, ∃ i ∈ aleph1In M.carrier, ∃ p ∈ P.P,
      γ ∈ i ∧ ZFSet.pair i p ∈ W) :
    ∃ G, ∃ hG : IsGeneric P G, ∃ A ∈ (M.extend _ hG).carrier, A ⊆ aleph1In M.carrier ∧
      ¬ IsCountableIn (M.extend _ hG).carrier A ∧ ∀ i ∈ A, ∃ p ∈ G, ZFSet.pair i p ∈ W := by
  obtain ⟨G, hG, hg⟩ := Filling.exists_generic_unbounded M P hp hW hu
  have hm : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let A := ZFSet.sep (fun i ↦ ∃ p ∈ genericSet P G, ZFSet.pair i p ∈ W) (aleph1In M.carrier)
  have ha : A ∈ (M.extend _ hG).carrier := by
    have := hm hW
    have : genericSet P G ∈ (M.extend _ hG).carrier :=
      genericSet_mem_genericExtension _ hG.toIsFilter
    exact sep_mem_of_definable (by zfdef) (hm aleph1In_mem)
  have hn := (unbounded_aleph1_iff_not_isCountableIn_ext M P hp hG ha ZFSet.sep_subset).mp
    fun γ hγ ↦ by
      obtain ⟨i, hi, p, hpg, hγi, hw⟩ := hg _ hγ
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, p, (mem_genericSet hG.subset).mpr hpg, hw⟩, hγi⟩
  refine ⟨G, hG, A, ha, ZFSet.sep_subset, hn, fun i hi ↦ ?_⟩
  obtain ⟨_, p, hp, h⟩ := ZFSet.mem_sep.mp hi
  exact ⟨p, (mem_genericSet hG.subset).mp hp, h⟩

theorem of_generic (hp : HasCCC M.carrier P)
    (h : ∀ G, ∀ hG : IsGeneric P G, ∀ C ∈ (M.extend _ hG).carrier, C ⊆ aleph1In M.carrier →
      BoundedSetIn (M.extend _ hG).carrier (aleph1In M.carrier) D C →
        IsCountableIn (M.extend _ hG).carrier C) :
    KeepsBoundsCountable M.carrier (aleph1In M.carrier) P.P P.le D := by
  intro W hW hu
  obtain ⟨G, hG, A, ha, hao, hn, hm⟩ := Filling.exists_generic_uncountable hp hW hu
  by_contra he
  refine hn (h G hG A ha hao fun c hc hf ↦ ?_)
  obtain ⟨hs, hf'⟩ := (finitePartIn_iff hc).mp hf
  have hco : c ⊆ aleph1In M.carrier := fun _ hi ↦ hao (hs hi)
  have hcf := finSubset_mem_ground (M := M.carrier) aleph1In_mem hc hco
    (isFiniteIn_of_finite hc hf')
  obtain ⟨t, ht, _, htc⟩ := filter_finite_lower_bound P hG.toIsFilter aleph1In_mem hcf hG.one_mem
    (P := fun i p ↦ ZFSet.pair i p ∈ W) fun i hi ↦ hm i (hs hi)
  obtain ⟨hc', _, hf'⟩ := (mem_finSubsetsIn aleph1In_mem).mp hcf
  refine by_contra fun hn ↦ he ⟨c, hc', hco, hf', ⟨t, hG.subset ht, fun i hi ↦ ?_⟩, hn⟩
  obtain ⟨p, hp, h, ht⟩ := htc i hi
  exact ⟨p, hG.subset hp, h, ht⟩

theorem bounded (h : KeepsBoundsCountable M.carrier (aleph1In M.carrier) P.P P.le D)
    (hp : HasCCC M.carrier P) (hd : D ∈ M.carrier) {G} (hG : IsGeneric P G)
    (A) (ha : A ∈ (M.extend _ hG).carrier) (hs : A ⊆ aleph1In M.carrier)
    (hb : BoundedSetIn (M.extend _ hG).carrier (aleph1In M.carrier) D A) :
    IsCountableIn (M.extend _ hG).carrier A := by
  have ho := aleph1In_mem (M := M.carrier)
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  by_contra hn
  have hu := (unbounded_aleph1_iff_not_isCountableIn_ext M P hp hG ha hs).mpr hn
  obtain ⟨τ, hτ, hτn, rfl⟩ := ha
  let σ : P.Name := ⟨τ, hτ, hτn⟩
  have hh := (cone% P [a := σ, d := P.checkName hd, k := P.checkName ho,
      f := P.checkName (finSubsetsIn_mem ho)] in _V =>
    ∀ c ∈ f, c ⊆ a → ∃ j ∈ k, ∀ i ∈ c, i ∈ j ∧ ZFSet.pair i j ∈ d) hG
  simp only [forcing_simps] at hh
  obtain ⟨p, hpG, hf⟩ := hh fun c hc hs ↦ by
    obtain ⟨hc, _, hfin⟩ := (mem_finSubsetsIn ho).mp hc
    exact hb c (hv hc) ((finitePartIn_iff (hv hc)).mpr ⟨hs, hfin.finite⟩)
  obtain ⟨W, hw, read⟩ := ForcingPoset.exists_table_below σ ho (hG.subset hpG)
  obtain ⟨c, hc, hco, hcf, ⟨t, ht, hm⟩, hn⟩ :=
    h W hw fun γ hγ ↦ by
      obtain ⟨i, hi, hγi⟩ := hu _ hγ
      obtain ⟨q, hq, hqi⟩ := (read G hG i (hs hi)).mpr ⟨hpG, hi⟩
      exact ⟨_, hs hi, _, hG.subset hq, hγi, hqi⟩
  obtain ⟨H, hH, htH⟩ := exists_generic M P ht
  have he (i) (hi : i ∈ c) : p ∈ H ∧ i ∈ σ.eval hH := by
    obtain ⟨q, hq, hqi, htq⟩ := hm i hi
    exact (read H hH i (hco hi)).mp ⟨q, hH.upward htH hq htq, hqi⟩
  rcases ZFSet.eq_empty_or_nonempty c with rfl | ⟨i, hi⟩
  · exact hn ⟨_, omega_mem_aleph1In, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  exact hn (hf H hH (he _ hi).1 c ((mem_finSubsetsIn ho).mpr ⟨hc, hco, hcf⟩)
    fun i hi ↦ (he _ hi).2)

assert_standard_axioms of_generic
assert_standard_axioms bounded

end KeepsBoundsCountable

/-- An uncountable chain of countable ordinals has a common strict upper
bound for each of its finite subsets. -/
theorem countable_chain_of_countable_bounded {V : Set ZFSet.{u}} [TransitiveModel V]
    {D : ZFSet.{u}} (h : ∀ A ∈ V, A ⊆ aleph1In V →
      BoundedSetIn V (aleph1In V) D A → IsCountableIn V A)
    (A) (ha : A ∈ V) (hs : ∀ i ∈ A, i ∈ aleph1In V)
    (ht : ∀ i ∈ A, ∀ j ∈ A, i ∈ j → ZFSet.pair i j ∈ D) : IsCountableIn V A := by
  by_contra hn
  refine hn (h A ha (fun _ ↦ hs _) fun c hc hf ↦ ?_)
  obtain ⟨hca, hcf⟩ := (finitePartIn_iff hc).mp hf
  obtain ⟨γ, hγ, hbound⟩ := exists_bound_of_isCountableIn_aleph1 hc
    (fun i hi ↦ hs i (hca hi)) (isCountableIn_of_isFiniteIn hc (isFiniteIn_of_finite hc hcf))
  obtain ⟨j, hj, hγj⟩ := unbounded_of_uncountable_aleph1 ha (fun _ ↦ hs _) hn γ hγ
  refine ⟨j, hs j hj, fun i hi ↦ ?_⟩
  have hij := (isOrdinal_aleph1In.mem (hs j hj)).isTransitive _ hγj (hbound i hi)
  exact ⟨hij, ht i (hca hi) j hj hij⟩

end TopologyByExample.Forcing
