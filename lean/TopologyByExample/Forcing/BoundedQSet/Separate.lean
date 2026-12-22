/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Avoid
public import TopologyByExample.Forcing.BoundedQSet.QSet
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Hereditary

/-!
# The generic function separates

The generic object of the coding forcing for `Y` gives a set of natural numbers which almost
contains the rows of `A` with index in `Y` and is almost disjoint from the other rows. A tower
remains a tower in extensions with the slalom property. If the bookkeeping takes all small values
arbitrarily late, then every set of indices in the final model of the iteration is treated at some
stage, so there is an uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

/-- A tower remains a tower in extensions with the slalom property. -/
theorem IsTower.extend {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {I B A : ZFSet.{u}} (h : IsTower V I B A) (hs : Slalom V W) : IsTower W I B A := by
  refine ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, fun f hf hff ↦ ?_⟩
  obtain ⟨g, hg, hfg⟩ := hs.dominated (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  obtain ⟨hgV, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨i, hi, m, hm, hg⟩ := h.2.2.2.2 g hgV hgf
  refine ⟨i, hi, m, hm, fun x hx hmx hxB y hy hyB hxy z _ hxz ↦ ?_⟩
  have := hg x hx hmx hxB y hy hyB hxy _ (apply_mem_codomain hgf hx)
    (pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hx))
  have hz := hfg x hx
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hxz] at hz
  exact (isOrdinal_omega.mem hy).isTransitive _ this hz

/-- The set `P` almost contains the rows with index in `Y` and is almost disjoint from the other
rows with index in `I`. -/
def Separates (I A Y P : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ A → (zfNat k ∈ P ↔ i ∈ Y)

/-- The generic object of the coding forcing gives a separating set. -/
theorem Setting.exists_separates (M : CTM.{u}) {B A e Y : ZFSet.{u}}
    (S : Setting M.carrier B A e Y) {I : ZFSet.{u}} (hI : I = aleph1In M.carrier)
    {hIM : I ∈ M.carrier} {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier}
    {hY : Y ∈ M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (codePoset M.carrier hIM hB hA he hY) H) :
    ∃ P ∈ (M.extend _ hH).carrier, Separates I A Y P := by
  subst hI
  let Q := codePoset M.carrier aleph1In_mem hB hA he hY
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
    ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → ZFSet.pair i k ∈ A → ¬Free e q k) (Cnd M.carrier B A e Y))
    (sep_mem_of_definable (by zfdef [hfr]) hC) fun p hp ↦ by
      obtain ⟨q, hq, hqp, -, h⟩ := S.exists_decide hp (empty_mem _) hi (m := 0)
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
      exact S.single (hH.subset hr) hk (h.mono (codePoset_le.mp hrq).2.2)
        (hhp.mono (codePoset_le.mp hrp).2.2)
    · exact (h₂ hkA).2 hiY h
  · intro hiY
    rcases not_free.mp (h₁ hkA) with h | h
    · exact ((h₂ hkA).1 hiY h).elim
    · exact ZFSet.mem_sep.mpr ⟨hk, q, hgH.mpr hqH, h⟩

/-- A small set remains small if the empty set is added. -/
private theorem small_insert {V : Set ZFSet.{u}} [TransitiveModel V] {E : ZFSet.{u}}
    (hE : E ∈ PartitionForcing.Small V) : insert ∅ E ∈ PartitionForcing.Small V := by
  have h2 := aleph2In_mem (M := V)
  have h0 : ({∅} : ZFSet.{u}) ∈ PartitionForcing.Small V :=
    singleton_mem_heredCardLtIn h2 aleph2_regular omega_mem_aleph2 small_empty
  have hx := upair_mem_heredCardLtIn h2 aleph2_regular omega_mem_aleph2 h0 hE
  obtain ⟨hxV, κ, hκ, hi⟩ := (mem_heredCardLtIn h2 isCardinalIn_aleph2In).mp hx
  have hiV : insert ∅ E ∈ V := insert_mem (empty_mem V) (trans small_mem hE)
  have hs : tc (insert ∅ E) ⊆ tc {{∅}, E} := by
    refine tc_subset_of_isTransitive (fun z hz ↦ ?_) (isTransitive_tc _)
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact isTransitive_tc _ _ (subset_tc _ (ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
    · exact isTransitive_tc _ _ (subset_tc _ (ZFSet.mem_pair.mpr (.inr rfl))) hz
  exact (mem_heredCardLtIn h2 isCardinalIn_aleph2In).mpr ⟨hiV, κ, hκ,
    hasInjectionIn_trans (tc_mem hiV) (tc_mem hxV) (trans h2 hκ)
      (hasInjectionIn_of_subset (tc_mem hiV) hs) hi⟩

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
  {G : Set ZFSet.{u}}

/-- If the bookkeeping takes all small values arbitrarily late, then in the final model all sets of
indices can be separated. -/
theorem iter_separates (hD : Setting M.carrier D.B D.A D.e ∅) (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) (hG : IsGeneric (iter M D hb) G)
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ P ∈ (M.extend _ hG).carrier, Separates (aleph1In M.carrier) D.A Y P := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hs0 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem h0
  have hp0 := prod_mem h1 hs0
  let W := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hsm {i} (hi : i ∈ aleph1In M.carrier) : i ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
  have hX : ZFSet.prod (ZFSet.sep (· ∈ Y) (aleph1In M.carrier)) {∅} ∈ W :=
    prod_mem (sep_mem_of_definable (by zfdef) (hsub h1)) (hsub hs0)
  have hinj : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) {∅})
      (aleph1In M.carrier) := by
    refine hasInjectionIn_trans hp0 (prod_mem h1 h1) h1 (hasInjectionIn_of_subset hp0 ?_)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    intro z hz
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mp hx ▸
      omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  obtain ⟨E, hE, -, α, hα, hEY⟩ := exists_smallName D hb hCH hG hp0 (fun z hz ↦ by
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (hsm hi) (ZFSet.mem_singleton.mp hx ▸ small_empty)) hinj hX
  have hEs : insert ∅ E ∈ PartitionForcing.Small M.carrier := small_insert hE
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs _ hEs α hα
  have hK := generic_upTo hG hβ
  let P := csIterPoset M (spec M D hb) (ZFSet.mem_insert_of_mem _ hβ)
  let K := upTo (S := spec M D hb) β G
  let N := (M.extend P hK).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = aleph1In M.carrier := iter_aleph1 (spec_proper M D hb) _ hK
  have hen : entry b β = insert ∅ E := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hgK {p} : p ∈ genericSet P K ↔ p ∈ K := mem_genericSet hK.subset
  have hpair {p i : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair i ∅) ≠ ∅ := fun h ↦ by
    have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p (ZFSet.pair i ∅) := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.notMem_empty _ (h ▸ this)
  have ht {i} (hi : i ∈ aleph1In M.carrier) :
      i ∈ target (aleph1In M.carrier) (entry b β) (genericSet P K) ↔ i ∈ Y := by
    refine (ZFSet.mem_sep.trans (and_iff_right hi)).trans ?_
    have := hEY β hβ hαβ (ZFSet.pair i ∅)
      (ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mpr rfl⟩)
    rw [ZFSet.pair_mem_prod, ZFSet.mem_sep] at this
    simp only [ZFSet.mem_singleton, and_true, hi, true_and] at this
    rw [this, hen]
    refine exists_congr fun p ↦ and_congr hgK ?_
    exact ZFSet.mem_insert_iff.trans (or_iff_right hpair)
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hev := (stage_eval M D hb hβ hK).trans
    (mixPoset_code (hen.symm ▸ ZFSet.mem_insert ∅ E))
  have hSN : ∀ Z ∈ N, Setting N D.B D.A D.e Z := fun Z hZ ↦ ⟨hMN D.memB, hMN D.memA, hMN D.meme, hZ,
    hD.code, h1N.symm ▸ hD.tower.extend (iter_slalom D hb _ hK)⟩
  revert hH
  rw [hev]
  intro hH hsubW
  obtain ⟨P', hP', hs⟩ := (hSN _ (target_mem (hMN h1) (hen.symm ▸ hMN (trans small_mem hEs))
    (genericSet_mem_genericExtension _ hK.toIsFilter))).exists_separates (M.extend P hK) h1N.symm hH
  exact ⟨P', hsubW hP', fun i hi ↦ (hs i hi).mono fun k hk hkA ↦ (hk hkA).trans (ht hi)⟩

/-- **The final model has an uncountable `Q`-set.** -/
theorem iter_existsQSetIn (hD : Setting M.carrier D.B D.A D.e ∅) (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) (hG : IsGeneric (iter M D hb) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    iter_aleph1 (spec_proper M D hb) (ZFSet.mem_insert _ _) hG
  have S : Setting (M.extend _ hG).carrier D.B D.A D.e ∅ := ⟨hsub D.memB, hsub D.memA, hsub D.meme,
    empty_mem _, hD.code, h1.symm ▸ hD.tower.extend (iter_slalom D hb _ hG)⟩
  refine S.existsQSetIn fun Z hZ _ ↦ ?_
  rw [h1]
  exact iter_separates D hb hD hCH hbf hbs hG hZ

end TopologyByExample.Forcing.BoundedQSet
