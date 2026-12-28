/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.OpenProblems.Resolved.SelectiveLimits

/-!
# Countably compact powers and ultrafilters with disjoint sets of limits

For a free ultrafilter `d` on the natural numbers let `limits d` be the set of the points `x` of
`βℕ` that are limits along `d` of sequences of points different from `x`. Under the continuum
hypothesis there is a set `D` of `2 ^ 𝔠` free ultrafilters for which these sets are pairwise
disjoint, since limits along non-isomorphic selective ultrafilters are different.

* For `d` in `D` the space `ℕ ∪ limits d` contains the limits along `d` of its sequences, so all its
  powers are countably compact. For distinct `d` and `d'` the two spaces meet in `ℕ`, and their
  product is not countably compact because of the diagonal of `ℕ`.
* The complement of `limits e` contains the limits along `d` of its sequences for all `d ≠ e` in
  `D`, and the union of `ℕ` and all `limits d` contains the limits of its sequences along every
  `d` in `D`. The disjoint sum of these `2 ^ 𝔠` spaces with one further point, a subspace of a
  one-point compactification, is a space whose power with exponent `κ` is countably compact if and
  only if `κ < 2 ^ 𝔠`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DisjointLimits

/-- Every sequence has a limit along `d`. -/
def LimitCompact (d : Ultrafilter ℕ) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : ℕ → X, ∃ x, Tendsto s d (𝓝 x)

theorem countablyCompactSpace_of_seq {X : Type*} [TopologicalSpace X]
    (h : ∀ s : ℕ → X, ∃ d : Ultrafilter ℕ, (d : Filter ℕ) ≤ cofinite ∧ ∃ x, Tendsto s d (𝓝 x)) :
    CountablyCompactSpace X := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.2 fun s _ ↦ ?_⟩
  obtain ⟨d, hd, x, hx⟩ := h s
  exact ⟨x, trivial, mapClusterPt_iff_ultrafilter.2 ⟨d, hd.trans_eq Nat.cofinite_eq_atTop, hx⟩⟩

theorem LimitCompact.countablyCompactSpace_pi {d : Ultrafilter ℕ} (hd : (d : Filter ℕ) ≤ cofinite)
    {X : Type*} [TopologicalSpace X] (h : LimitCompact d X) (I : Type*) :
    CountablyCompactSpace (I → X) := by
  refine countablyCompactSpace_of_seq fun s ↦ ⟨d, hd, ?_⟩
  choose x hx using fun i ↦ h fun n ↦ s n i
  exact ⟨x, tendsto_pi_nhds.2 hx⟩

/-- The nontrivial limits of sequences along an ultrafilter. -/
def limits (d : Ultrafilter ℕ) : Set (Ultrafilter ℕ) :=
  {x | ∃ s : ℕ → Ultrafilter ℕ, Tendsto s d (𝓝 x) ∧ ∀ᶠ n in (d : Filter ℕ), s n ≠ x}

/-- A closure property of a set under limits. -/
theorem mem_or_mem_limits {d : Ultrafilter ℕ} {F : Set (Ultrafilter ℕ)} {s : ℕ → Ultrafilter ℕ}
    {x : Ultrafilter ℕ} (hs : ∀ᶠ n in (d : Filter ℕ), s n ∈ F) (hx : Tendsto s d (𝓝 x)) :
    x ∈ F ∨ x ∈ limits d := by
  by_cases h : ∀ᶠ n in (d : Filter ℕ), s n ≠ x
  · exact .inr ⟨s, hx, h⟩
  · obtain ⟨n, hn, hnx⟩ := (hs.and_frequently (not_eventually.1 h)).exists
    exact .inl (not_not.1 hnx ▸ hn)

theorem isOpen_singleton_pure (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
  convert ultrafilter_isOpen_basic {n} using 1
  ext u
  refine ⟨fun h ↦ mem_singleton_iff.1 h ▸ Ultrafilter.mem_pure.2 rfl, fun h ↦ ?_⟩
  exact Ultrafilter.eq_of_le (by simpa using h)

/-- An ultrafilter that contains all tails is not principal. -/
theorem notMem_range_pure {q : Ultrafilter ℕ} (hq : (q : Filter ℕ) ≤ atTop) :
    q ∉ range (pure : ℕ → Ultrafilter ℕ) := by
  rintro ⟨n, rfl⟩
  exact lt_irrefl n (Ultrafilter.mem_pure.1 (hq (Ioi_mem_atTop n)))

theorem pure_notMem_limits (d : Ultrafilter ℕ) (n : ℕ) : pure n ∉ limits d := by
  rintro ⟨s, hs, hne⟩
  have h : ∀ᶠ m in (d : Filter ℕ), s m = pure n := hs ((isOpen_singleton_pure n).mem_nhds rfl)
  obtain ⟨m, hm, hm'⟩ := (h.and hne).exists
  exact hm' hm

theorem le_cofinite_of_ne_pure {x : Ultrafilter ℕ} (h : ∀ n, x ≠ pure n) :
    (x : Filter ℕ) ≤ cofinite := by
  refine (Ultrafilter.le_cofinite_or_eq_pure x).resolve_right fun ⟨n, hn⟩ ↦ h n hn

/-- A set of free ultrafilters with pairwise disjoint sets of limits. -/
def Good (D : Set BetaNatRemainder) : Prop :=
  ∀ d ∈ D, ∀ e ∈ D, d ≠ e → Disjoint (limits d.val) (limits e.val)

theorem exists_good (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ D : Set BetaNatRemainder, #D = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ∧ Good D := by
  obtain ⟨D, hD, h⟩ := SelectiveLimits.op4274_of_ch h
  refine ⟨D, hD, fun d hd e he hde ↦ disjoint_left.2 fun x hxd hxe ↦ ?_⟩
  have hx : (x : Filter ℕ) ≤ cofinite := le_cofinite_of_ne_pure fun n hn ↦
    pure_notMem_limits d.val n (hn ▸ hxd)
  obtain ⟨s, hs, hsx⟩ := hxd
  obtain ⟨t, ht, htx⟩ := hxe
  exact h d hd e he hde s t ⟨x, hx⟩ ⟨x, hx⟩ hs hsx ht htx rfl

theorem limitCompact_union (d : Ultrafilter ℕ) :
    LimitCompact d ↥(range (pure : ℕ → Ultrafilter ℕ) ∪ limits d) := by
  intro s
  obtain ⟨x, -, hx⟩ := isCompact_univ.ultrafilter_le_nhds (d.map fun n ↦ (s n).val) (by simp)
  have hx' : Tendsto (fun n ↦ (s n).val) d (𝓝 x) := hx
  have h := mem_or_mem_limits (Eventually.of_forall fun n ↦ (s n).prop) hx'
  exact ⟨⟨x, h.elim id .inr⟩, tendsto_subtype_rng.2 hx'⟩

theorem not_countablyCompactSpace_prod {d e : Ultrafilter ℕ}
    (h : Disjoint (limits d) (limits e)) :
    ¬ CountablyCompactSpace (↥(range (pure : ℕ → Ultrafilter ℕ) ∪ limits d) ×
      ↥(range (pure : ℕ → Ultrafilter ℕ) ∪ limits e)) := by
  intro hc
  obtain ⟨⟨x, y⟩, -, hxy⟩ := isCountablyCompact_iff_seq_clusterPt.1 hc.isCountablyCompact_univ
    (fun n ↦ (⟨pure n, .inl ⟨n, rfl⟩⟩, ⟨pure n, .inl ⟨n, rfl⟩⟩)) (by simp)
  obtain ⟨q, hq, hqx⟩ := mapClusterPt_iff_ultrafilter.1 hxy
  have hx : q = x.val := tendsto_nhds_unique (Ultrafilter.tendsto_pure_self q)
    ((continuous_subtypeVal.comp continuous_fst).continuousAt.tendsto.comp hqx)
  have hy : q = y.val := tendsto_nhds_unique (Ultrafilter.tendsto_pure_self q)
    ((continuous_subtypeVal.comp continuous_snd).continuousAt.tendsto.comp hqx)
  have hp := notMem_range_pure hq
  exact disjoint_left.1 h ((hx ▸ x.prop).resolve_left hp) ((hy ▸ y.prop).resolve_left hp)

/-- If there are `2 ^ 𝔠` free ultrafilters with disjoint sets of limits, there are two spaces all of
whose powers are countably compact while their product is not. -/
theorem exists_pair {D : Set BetaNatRemainder} (hD : #D = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}))
    (h : Good D) : PearlTopologyProceedings1.PearlC25AllPowersCountablyCompactBadProduct := by
  have h1 : (1 : Cardinal) < #D := hD ▸ (one_lt_aleph0.trans aleph0_lt_continuum).trans (cantor 𝔠)
  obtain ⟨⟨d, hd⟩, ⟨e, he⟩, hde⟩ := (one_lt_iff_nontrivial.1 h1).exists_pair_ne
  exact ⟨_, _, inferInstance, inferInstance, inferInstance, inferInstance,
    fun I ↦ (limitCompact_union d.val).countablyCompactSpace_pi d.prop I,
    fun I ↦ (limitCompact_union e.val).countablyCompactSpace_pi e.prop I,
    not_countablyCompactSpace_prod (h d hd e he fun h ↦ hde (Subtype.ext h))⟩

section Sum

variable {D : Set BetaNatRemainder}

/-- The index set of the sum carries the discrete topology. -/
local instance : TopologicalSpace (Option D) := ⊥

local instance : DiscreteTopology (Option D) := ⟨rfl⟩

/-- The summands. -/
def summand : Option D → Set (Ultrafilter ℕ)
  | none => range pure ∪ ⋃ d : D, limits d.val.val
  | some e => (limits e.val.val)ᶜ

theorem pure_mem_summand (n : ℕ) (i : Option D) : pure n ∈ summand i := by
  cases i with
  | none => exact .inl ⟨n, rfl⟩
  | some e => exact pure_notMem_limits _ n

theorem mem_summand (h : Good D) {d : D} {i : Option D} (hi : i ≠ some d)
    {s : ℕ → Ultrafilter ℕ} {x : Ultrafilter ℕ}
    (hs : ∀ᶠ n in (d.val.val : Filter ℕ), s n ∈ summand i) (hx : Tendsto s d.val.val (𝓝 x)) :
    x ∈ summand i := by
  refine (mem_or_mem_limits hs hx).elim id fun hxd ↦ ?_
  cases i with
  | none => exact .inr (mem_iUnion.2 ⟨d, hxd⟩)
  | some e =>
    exact fun hxe ↦ disjoint_left.1 (h _ d.prop _ e.prop fun h ↦ hi (congr_arg some
      (Subtype.ext h.symm))) hxd hxe

variable (D) in
/-- The sum with a further point, a subspace of a one-point compactification. -/
def Total : Type :=
  {z : OnePoint (Option D × Ultrafilter ℕ) // ∀ i x, z = ((i, x) : Option D × Ultrafilter ℕ) →
    x ∈ summand i}

instance : TopologicalSpace (Total D) := inferInstanceAs (TopologicalSpace (Subtype _))

theorem t35Space_total : T35Space (Total D) := inferInstanceAs (T35Space (Subtype _))

theorem tendsto_total {l : Filter ℕ} {s : ℕ → Total D} {x : Total D} :
    Tendsto s l (𝓝 x) ↔ Tendsto (fun n ↦ (s n).val) l (𝓝 x.val) := tendsto_subtype_rng

/-- A sequence avoiding the summand of `d` has a limit along `d`. -/
theorem exists_limit (h : Good D) {d : D} (s : ℕ → Total D)
    (hs : ∀ n x, (s n).val ≠ ((some d, x) : Option D × Ultrafilter ℕ)) :
    ∃ x, Tendsto s d.val.val (𝓝 x) := by
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (d.val.val.map fun n ↦ (s n).val)
    (by simp)
  have hz' : Tendsto (fun n ↦ (s n).val) d.val.val (𝓝 z) := hz
  refine ⟨⟨z, ?_⟩, tendsto_total.2 hz'⟩
  rintro i x rfl
  have h1 : ∀ᶠ n in (d.val.val : Filter ℕ),
      ∃ y, (s n).val = ((i, y) : Option D × Ultrafilter ℕ) := by
    have ho : IsOpen (((↑) : Option D × Ultrafilter ℕ → OnePoint (Option D × Ultrafilter ℕ)) ''
        ({i} ×ˢ Set.univ)) :=
      OnePoint.isOpenEmbedding_coe.isOpenMap _ ((isOpen_discrete _).prod isOpen_univ)
    filter_upwards [hz' (ho.mem_nhds ⟨(i, x), ⟨rfl, trivial⟩, rfl⟩)] with n hn
    obtain ⟨⟨_, y⟩, ⟨rfl, -⟩, hy⟩ := hn
    exact ⟨y, hy.symm⟩
  have hi : i ≠ some d := by
    rintro rfl
    obtain ⟨n, y, hy⟩ := h1.exists
    exact hs n y hy
  obtain ⟨t, ht⟩ : ∃ t : ℕ → Ultrafilter ℕ, ∀ᶠ n in (d.val.val : Filter ℕ),
      (s n).val = ((i, t n) : Option D × Ultrafilter ℕ) := by
    choose! t ht using fun n (hn : ∃ y, (s n).val = ((i, y) : Option D × Ultrafilter ℕ)) ↦ hn
    exact ⟨t, h1.mono ht⟩
  refine mem_summand h hi (ht.mono fun n hn ↦ (s n).prop i _ hn) (s := t) ?_
  have h2 : Tendsto (fun n ↦ ((i, t n) : Option D × Ultrafilter ℕ)) d.val.val (𝓝 (i, x)) := by
    rw [OnePoint.isOpenEmbedding_coe.isInducing.tendsto_nhds_iff]
    exact hz'.congr' ht
  exact continuous_snd.continuousAt.tendsto.comp h2

theorem countablyCompactSpace_pi (hD : #D = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) (h : Good D)
    {K : Type} (hK : #K < (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) :
    CountablyCompactSpace (K → Total D) := by
  refine countablyCompactSpace_of_seq fun s ↦ ?_
  obtain ⟨d, hd⟩ : ∃ d : D, ∀ k n x, (s n k).val ≠ ((some d, x) : Option D × Ultrafilter ℕ) := by
    by_contra! hcon
    choose k n x hx using hcon
    have hinj : Function.Injective fun d ↦ (k d, n d) := fun d e hde ↦ by
      have h1 : k d = k e := congr_arg Prod.fst hde
      have h2 : n d = n e := congr_arg Prod.snd hde
      have h3 := hx d
      rw [h1, h2, hx e] at h3
      simpa using (congr_arg Prod.fst (OnePoint.coe_injective h3)).symm
    have h1 := mk_le_of_injective hinj
    rw [mk_prod, lift_id, lift_id, mk_nat, hD] at h1
    exact h1.not_gt (mul_lt_of_lt (aleph0_le_continuum.trans (cantor 𝔠).le) hK
      (aleph0_lt_continuum.trans (cantor 𝔠)))
  choose x hx using fun k ↦ exists_limit h (fun n ↦ s n k) fun n ↦ hd k n
  exact ⟨d.val.val, d.val.prop, x, tendsto_pi_nhds.2 hx⟩

theorem not_countablyCompactSpace_pi (hD : #D = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}))
    {K : Type} (hK : (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ≤ #K) :
    ¬ CountablyCompactSpace (K → Total D) := by
  intro hc
  have hinf : ℵ₀ ≤ #D := hD ▸ aleph0_le_continuum.trans (cantor 𝔠).le
  obtain ⟨g, hg⟩ : ∃ g : K → Option D, Function.Surjective g := by
    have h1 : #(Option D) ≤ #K := by rwa [mk_option, add_one_eq hinf, hD]
    obtain ⟨f⟩ := (Cardinal.le_def _ _).1 h1
    exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩
  let s (n : ℕ) (k : K) : Total D := ⟨((g k, pure n) : Option D × Ultrafilter ℕ), by
    intro i x hx
    obtain ⟨rfl, rfl⟩ := Prod.mk_inj.1 (OnePoint.coe_injective hx)
    exact pure_mem_summand n _⟩
  obtain ⟨y, -, hy⟩ := isCountablyCompact_iff_seq_clusterPt.1 hc.isCountablyCompact_univ s (by simp)
  obtain ⟨q, hq, hqy⟩ := mapClusterPt_iff_ultrafilter.1 hy
  have hyk (k : K) : (y k).val = ((g k, q) : Option D × Ultrafilter ℕ) := by
    refine tendsto_nhds_unique (tendsto_total.1 (tendsto_pi_nhds.1 hqy k)) ?_
    exact (OnePoint.continuous_coe.tendsto _).comp
      (tendsto_const_nhds.prodMk_nhds (Ultrafilter.tendsto_pure_self q))
  have hqs (i : Option D) : q ∈ summand i := by
    obtain ⟨k, rfl⟩ := hg i
    exact (y k).prop _ _ (hyk k)
  obtain ⟨e, he⟩ := mem_iUnion.1 ((hqs none).resolve_left (notMem_range_pure hq))
  exact hqs (some e) he

/-- If there are `2 ^ 𝔠` free ultrafilters with disjoint sets of limits, there is a space whose
power with exponent `κ` is countably compact if and only if `κ < 2 ^ 𝔠`. -/
theorem exists_space (hD : #D = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})) (h : Good D) :
    PearlTopologyProceedings1.PearlC07SingleSpaceCountablyCompactIffLtTwoPowC := by
  refine ⟨Total D, inferInstance, t35Space_total, fun K ↦ ⟨fun hc ↦ ?_, fun hK ↦ ?_⟩⟩
  · by_contra hK
    exact not_countablyCompactSpace_pi hD (not_lt.1 hK) hc
  · exact countablyCompactSpace_pi hD h hK

end Sum

/-- Under CH there are two spaces all of whose powers are countably compact while their product is
not. -/
public theorem op0962_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PearlTopologyProceedings1.PearlC25AllPowersCountablyCompactBadProduct := by
  obtain ⟨D, hD, hG⟩ := exists_good h
  exact exists_pair hD hG

/-- Under CH there is a space whose power with exponent `κ` is countably compact if and only if
`κ < 2 ^ 𝔠`. -/
public theorem op3696_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PearlTopologyProceedings1.PearlC07SingleSpaceCountablyCompactIffLtTwoPowC := by
  obtain ⟨D, hD, hG⟩ := exists_good h
  exact exists_space hD hG

/-- Under CH no cardinal less than `2 ^ 𝔠` tests the countable compactness of all powers. -/
public theorem op1689_not_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ EncyclopediaAndHandbook.VaughanReduceTwoPowCInProductCountableCompactness := by
  rintro ⟨κ, hκ, hall⟩
  obtain ⟨X, _, hX, hiff⟩ := op3696_of_ch h
  have h1 := hall X hX (fun I hI ↦ (hiff I).2 (hI ▸ hκ)) ((2 : Cardinal.{0}) ^ 𝔠).out
  exact ((hiff _).1 h1).ne (mk_out _)

end TopologyByExample.OpenProblems.Resolved.DisjointLimits
