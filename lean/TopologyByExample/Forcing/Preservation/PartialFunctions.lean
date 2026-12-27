/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Preservation.KappaCC
import TopologyByExample.Forcing.Combinatorics.ClubRegular
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Posets of small partial functions

Let `μ` be an infinite cardinal, and let the conditions of a poset be the partial functions from `X`
to `Y` whose domain has size at most `μ`, ordered by reverse inclusion. Two conditions which agree
on their common domain are compatible (`compat_of_partial_functions`). If `2 ^ μ = μ⁺` and `Y` has
size at most `μ⁺`, then every antichain has size at most `μ⁺` (`hasKappaCC_of_partial_functions`).
This applies to the posets which add subsets of `ω₁` or `ω₂`. The last theorem,
`hasInjectionIn_of_generic_function`, says that a poset of partial functions from `κ` to `A` in
which every element of `A` can be made a value collapses the size of `A` to at most `κ`.

The chain condition holds because a set of functions with domains of size at most `μ`, any two of
which have different values at some common argument, has size at most `μ⁺`
(`hasInjectionIn_of_disagree`).

The proof does not use a `Δ`-system. Otherwise there are `μ⁺⁺` such functions, and the union of
their domains is mapped to different subsets of `μ⁺`. On the domain of one function the subsets
differ below some ordinal `δ < μ⁺`, and the function is determined, among the functions in the set,
by `δ` and by its values as a function of the parts of the subsets below `δ`. There are only `μ⁺`
such codes.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Let `2 ^ μ = μ⁺`, and let `B` be a set of functions with domains of size at most `μ` and with
values in a set of size at most `μ⁺`. If any two members of `B` have different values at some common
argument, then `B` has size at most `μ⁺`. -/
theorem hasInjectionIn_of_disagree {μ B Y : ZFSet.{u}} (hμ : μ ∈ M) (hc : IsCardinalIn M μ)
    (hω : ZFSet.omega ⊆ μ) (hp : HasInjectionIn M (powersetIn M μ) (cardSuccIn M μ)) (hB : B ∈ M)
    (hY : Y ∈ M) (hYν : HasInjectionIn M Y (cardSuccIn M μ)) (hBf : ∀ p ∈ B, IsFunction p)
    (hBd : ∀ p ∈ B, HasInjectionIn M (dom p) μ) (hBY : ∀ p ∈ B, ran p ⊆ Y)
    (h : ∀ p ∈ B, ∀ q ∈ B, p ≠ q → ∃ x b b', ZFSet.pair x b ∈ p ∧ ZFSet.pair x b' ∈ q ∧ b ≠ b') :
    HasInjectionIn M B (cardSuccIn M μ) := by
  let ν := cardSuccIn M μ
  have hν : ν ∈ M := cardSuccIn_mem hμ
  have hνc : IsCardinalIn M ν := isCardinalIn_cardSuccIn hμ
  have hμν : μ ∈ ν := mem_cardSuccIn_of_isOrdinal hμ hc.1
  have hων : ZFSet.omega ⊆ ν := hω.trans (hνc.1.isTransitive _ hμν)
  have hνr : IsRegularUncountableIn M ν := by
    obtain ⟨h1, h2⟩ := isRegularCardinalIn_cardSuccIn hμ hc hω
    exact ⟨h1, h2⟩
  have hν' := cardSuccIn_mem hν
  have hν'c := isCardinalIn_cardSuccIn hν
  have hνν' : ν ⊆ cardSuccIn M ν := hν'c.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hν hνc.1)
  by_contra hno
  -- it is enough to consider `ν⁺` members of `B`, whose domains lie in a set of size `ν⁺`
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hB hν hno
  have hBf' := ran_mem hf
  have hfB : ran f ⊆ B := fun p hp ↦
    let ⟨_, hx⟩ := mem_ran.mp hp; (ZFSet.pair_mem_prod.mp (hfi.1.1 hx)).2
  have hD := dom_mem (sUnion_mem hBf')
  obtain ⟨e, he, hei⟩ := hasInjectionIn_trans hD hν' (powersetIn_mem hν)
    (hasInjectionIn_dom_sUnion hν' hν'c (hων.trans hνν') hBf'
      (hasInjectionIn_ran_of_func hν' hf hfi.1) fun p hp ↦
        hasInjectionIn_trans (dom_mem (trans hBf' hp)) hμ hν' (hBd p (hfB hp))
          (hasInjectionIn_of_subset hμ ((hνc.1.isTransitive _ hμν).trans hνν')))
    (hasInjectionIn_cardSuccIn_powersetIn hν)
  have hpD {p x : ZFSet.{u}} (hp : p ∈ ran f) (hx : x ∈ dom p) : x ∈ dom (ZFSet.sUnion (ran f)) :=
    let ⟨b, hb⟩ := mem_dom.mp hx; mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨p, hp, hb⟩⟩
  have heν {p x : ZFSet.{u}} (hp : p ∈ ran f) (hx : x ∈ dom p) : apply e x ⊆ ν :=
    ((mem_powersetIn hν).mp (apply_mem_codomain hei.1 (hpD hp hx))).2
  -- the bounded subsets of `ν`
  have hPν := powersetIn_mem hν
  let S := ZFSet.sep (fun s ↦ ∃ δ ∈ ν, s ⊆ δ) (powersetIn M ν)
  have hS : S ∈ M := sep_mem_of_definable (by zfdef) hPν
  have hSν : HasInjectionIn M S ν := by
    refine hasInjectionIn_of_cover hν hνc hων hS hν (hasInjectionIn_refl hν)
      (R := fun δ s ↦ s ⊆ δ) (by zfdef) (fun s hs ↦ (ZFSet.mem_sep.mp hs).2) fun δ hδ ↦ ?_
    have hδM := trans hν hδ
    have hs : ZFSet.sep (fun s ↦ s ⊆ δ) S ∈ M := sep_mem_of_definable (by zfdef) hS
    refine hasInjectionIn_trans hs (powersetIn_mem hδM) hν (hasInjectionIn_of_subset hs fun s hs ↦
      (mem_powersetIn hδM).mpr ⟨trans hS (ZFSet.mem_sep.mp hs).1, (ZFSet.mem_sep.mp hs).2⟩) ?_
    exact hasInjectionIn_trans (powersetIn_mem hδM) (powersetIn_mem hμ) hν
      (hasInjectionIn_powersetIn_of_hasInjectionIn hδM hμ (hasInjectionIn_of_mem_cardSuccIn hμ hδ))
      hp
  -- the codes
  have hSY := prod_mem hS hY
  have hPS := powersetIn_mem hSY
  let E := ZFSet.sep (fun s ↦ HasInjectionIn M s μ) (powersetIn M (ZFSet.prod S Y))
  have hi := definable_hasInjectionIn (V := M)
  have hE : E ∈ M := sep_mem_of_definable (by zfdef [hi]) hPS
  have hEν : HasInjectionIn M E ν := hasInjectionIn_small_subsets_of_power hμ hc hω hp hE hSY
    (hasInjectionIn_prod_of_bounds hν hνc hων hS hY hSν hYν)
    (fun s hs ↦ ((mem_powersetIn hSY).mp (ZFSet.mem_sep.mp hs).1).2) fun s hs ↦
      (ZFSet.mem_sep.mp hs).2
  have hCν := hasInjectionIn_prod_of_bounds hν hνc hων hν hE (hasInjectionIn_refl hν) hEν
  refine not_hasInjectionIn_cardSuccIn hν (hasInjectionIn_trans hν' hBf' hν
    ⟨f, hf, dom_eq_of_isFunc hfi.1 ▸ (isFunction_of_isFunc hfi.1).isFunc_dom_ran,
      fun x hx y hy z hz ↦ hfi.2 x hx y hy z (hfB hz)⟩
    (hasInjectionIn_trans hBf' (prod_mem hν hE) hν ?_ hCν))
  refine hasInjectionIn_of_selector hBf' (prod_mem hν hE) (P := fun p c ↦ ∃ δ ∈ ν, ∃ s ∈ E,
      c = ZFSet.pair δ s ∧ (∀ z ∈ S, ∀ b ∈ Y, ∀ b' ∈ Y, ZFSet.pair z b ∈ s → ZFSet.pair z b' ∈ s →
        b = b') ∧ ∀ x ∈ dom p, ZFSet.pair (apply e x ∩ δ) (apply p x) ∈ s) (by zfdef)
    (fun p hp ↦ ?_) ?_
  · have hpM := trans hBf' hp
    have hd := dom_mem hpM
    have hpf := hBf p (hfB hp)
    have hdμ := hBd p (hfB hp)
    obtain ⟨δ, hδ, hδp⟩ := exists_bound_of_regular hν hνr (prod_mem hd hd)
      ⟨μ, hμν, hasInjectionIn_prod_of_bounds hμ hc hω hd hd hdμ hdμ⟩
      (R := fun i γ ↦ ∀ x ∈ dom p, ∀ y ∈ dom p, i = ZFSet.pair x y → x ≠ y →
        ¬ (γ ∈ apply e x ↔ γ ∈ apply e y)) (by zfdef) fun i hi ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hi
        by_cases hxy : x = y
        · refine ⟨∅, hων ZFSet.omega_zero, fun x' _ y' _ hi hn ↦ (hn ?_).elim⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
          exact hxy
        · obtain ⟨γ, hγ⟩ : ∃ γ, ¬ (γ ∈ apply e x ↔ γ ∈ apply e y) := by
            by_contra! hno
            exact hxy (hei.apply_inj (hpD hp hx) (hpD hp hy) (ZFSet.ext hno))
          refine ⟨γ, ?_, fun x' _ y' _ hi _ ↦ ?_⟩
          · by_contra hn
            exact hγ (iff_of_false (fun h ↦ hn (heν hp hx h)) fun h ↦ hn (heν hp hy h))
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
            exact hγ
    have hδM := trans hν hδ
    have hxS {x : ZFSet.{u}} (hx : x ∈ dom p) :
        ZFSet.pair (apply e x ∩ δ) (apply p x) ∈ ZFSet.prod S Y := by
      refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨(mem_powersetIn hν).mpr
        ⟨inter_mem (trans hPν (apply_mem_codomain hei.1 (hpD hp hx))) hδM, fun z hz ↦
          heν hp hx (ZFSet.mem_inter.mp hz).1⟩, δ, hδ, fun z hz ↦ (ZFSet.mem_inter.mp hz).2⟩,
        hBY p (hfB hp) (mem_ran.mpr ⟨x, pair_apply_mem hpf hx⟩)⟩
    let s := ZFSet.sep (fun z ↦ ∃ x ∈ dom p, z = ZFSet.pair (apply e x ∩ δ) (apply p x))
      (ZFSet.prod S Y)
    have hs : s ∈ M := sep_mem_of_definable (by zfdef) hSY
    have hsμ : HasInjectionIn M s μ := hasInjectionIn_trans hs hd hμ
      (hasInjectionIn_of_selector hs hd
        (P := fun z x ↦ z = ZFSet.pair (apply e x ∩ δ) (apply p x)) (by zfdef)
        (fun z hz ↦ (ZFSet.mem_sep.mp hz).2) fun z _ z' _ x _ h h' ↦ h.trans h'.symm) hdμ
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hSY).mpr ⟨hs, ZFSet.sep_subset⟩, hsμ⟩⟩, δ, hδ, s, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hSY).mpr ⟨hs, ZFSet.sep_subset⟩, hsμ⟩, rfl, fun z _ b _ b' _ hb hb' ↦ ?_,
      fun x hx ↦ ZFSet.mem_sep.mpr ⟨hxS hx, x, hx, rfl⟩⟩
    obtain ⟨-, x, hx, h1⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨-, y, hy, h2⟩ := ZFSet.mem_sep.mp hb'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h2
    by_cases hxy : x = y
    · rw [hxy]
    · obtain ⟨γ, hγ, h⟩ := hδp _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)
      refine (h x hx y hy rfl hxy ⟨fun h ↦ ?_, fun h ↦ ?_⟩).elim
      · exact (ZFSet.mem_inter.mp (h3 ▸ ZFSet.mem_inter.mpr ⟨h, hγ⟩)).1
      · exact (ZFSet.mem_inter.mp (h3 ▸ ZFSet.mem_inter.mpr ⟨h, hγ⟩)).1
  · rintro p hp q hq _ - ⟨δ, -, s, hs, rfl, hsf, hps⟩ ⟨δ', -, s', -, hc, -, hqs⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hc
    by_contra hpq
    obtain ⟨x, b, b', hb, hb', hne⟩ := h p (hfB hp) q (hfB hq) hpq
    have h1 := hps x (mem_dom.mpr ⟨b, hb⟩)
    have h2 := hqs x (mem_dom.mpr ⟨b', hb'⟩)
    rw [apply_eq_of_mem (hBf p (hfB hp)) hb] at h1
    rw [apply_eq_of_mem (hBf q (hfB hq)) hb'] at h2
    have hsS := ((mem_powersetIn hSY).mp (ZFSet.mem_sep.mp hs).1).2
    exact hne (hsf _ (ZFSet.pair_mem_prod.mp (hsS h1)).1 _ (ZFSet.pair_mem_prod.mp (hsS h1)).2 _
      (ZFSet.pair_mem_prod.mp (hsS h2)).2 h1 h2)

variable {P : ForcingPoset M} {D μ : ZFSet.{u}}

/-- Let the conditions be the partial functions contained in `D` whose domain has size at most the
infinite cardinal `μ`, ordered by reverse inclusion. Then two conditions which agree on their common
domain are compatible. -/
theorem compat_of_partial_functions (hμ : μ ∈ M) (hc : IsCardinalIn M μ) (hω : ZFSet.omega ⊆ μ)
    (hP : ∀ {p}, p ∈ P.P ↔ p ∈ M ∧ p ⊆ D ∧ IsFunction p ∧ HasInjectionIn M (dom p) μ)
    (hle : ∀ {p q}, P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p) {p q : ZFSet.{u}} (hp : p ∈ P.P)
    (hq : q ∈ P.P) (h : ∀ x b b', ZFSet.pair x b ∈ p → ZFSet.pair x b' ∈ q → b = b') :
    P.Compat p q := by
  obtain ⟨hpM, hpD, hpf, hpc⟩ := hP.mp hp
  obtain ⟨hqM, hqD, hqf, hqc⟩ := hP.mp hq
  have hd : dom (p ∪ q) = dom p ∪ dom q := by
    ext x
    simp only [mem_dom, ZFSet.mem_union, exists_or]
  have hr : p ∪ q ∈ P.P := by
    refine hP.mpr ⟨union_mem hpM hqM, fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hpD ·) (hqD ·),
      ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hpf.1 z) (hqf.1 z), fun x b b' hb hb' ↦ ?_⟩, ?_⟩
    · rcases ZFSet.mem_union.mp hb with hb | hb <;> rcases ZFSet.mem_union.mp hb' with hb' | hb'
      exacts [hpf.2 x b b' hb hb', h x b b' hb hb', (h x b' b hb' hb).symm, hqf.2 x b b' hb hb']
    · exact hd ▸ hasInjectionIn_union_of_card hμ hc hω (dom_mem hpM) (dom_mem hqM) hpc hqc
  exact ⟨_, hr, hle.mpr ⟨hr, hp, fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩,
    hle.mpr ⟨hr, hq, fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩⟩

/-- Let `2 ^ μ = μ⁺`, and let the conditions be the partial functions from `X` to `Y` whose domain
has size at most `μ`, ordered by reverse inclusion, where `Y` has size at most `μ⁺`. Then the poset
has the `μ⁺⁺`-chain condition. -/
theorem hasKappaCC_of_partial_functions {X Y : ZFSet.{u}} (hμ : μ ∈ M) (hc : IsCardinalIn M μ)
    (hω : ZFSet.omega ⊆ μ) (hp : HasInjectionIn M (powersetIn M μ) (cardSuccIn M μ)) (hY : Y ∈ M)
    (hYν : HasInjectionIn M Y (cardSuccIn M μ))
    (hP : ∀ {p}, p ∈ P.P ↔ p ∈ M ∧ p ⊆ ZFSet.prod X Y ∧ IsFunction p ∧ HasInjectionIn M (dom p) μ)
    (hle : ∀ {p q}, P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p) :
    HasKappaCC M P (cardSuccIn M (cardSuccIn M μ)) := by
  refine fun A hA hAa ↦ ⟨_, mem_cardSuccIn_of_isOrdinal (cardSuccIn_mem hμ)
    (isOrdinal_cardSuccIn hμ), hasInjectionIn_of_disagree hμ hc hω hp hA hY hYν
      (fun p hp ↦ (hP.mp (hAa.1 hp)).2.2.1) (fun p hp ↦ (hP.mp (hAa.1 hp)).2.2.2)
      (fun p hp b hb ↦ ?_) fun p hp q hq hpq ↦ ?_⟩
  · obtain ⟨x, hx⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp ((hP.mp (hAa.1 hp)).2.1 hx)).2
  · by_contra! h
    exact hAa.2 p hp q hq hpq (compat_of_partial_functions hμ hc hω hP hle (hAa.1 hp) (hAa.1 hq) h)

/-- Let the conditions of a poset in `N` be partial functions from `κ` to `A`, where a stronger
condition contains the weaker one, and let every condition be extended by one with the value `a`,
for each `a ∈ A`. Then `A` has size at most `κ` in the generic extension, since the union of the
generic filter is a function from a subset of `κ` onto `A`. -/
theorem hasInjectionIn_of_generic_function (N : CTM.{u}) {P : ForcingPoset N.carrier}
    {κ A : ZFSet.{u}} (hκ : κ ∈ N.carrier) (hA : A ∈ N.carrier) (hf : ∀ p ∈ P.P, IsFunction p)
    (hle : ∀ {p q}, P.Le p q → q ⊆ p)
    (h : ∀ p ∈ P.P, ∀ a ∈ A, ∃ q, P.Le q p ∧ ∃ i ∈ κ, ZFSet.pair i a ∈ q) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : HasInjectionIn (N.extend P hG).carrier A κ := by
  have hs : N.carrier ⊆ (N.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hF := sUnion_mem (M := (N.extend P hG).carrier)
    (genericSet_mem_genericExtension P hG.toIsFilter)
  have he {z : ZFSet.{u}} : z ∈ ZFSet.sUnion (genericSet P G) ↔ ∃ p ∈ G, z ∈ p := by
    rw [ZFSet.mem_sUnion]
    exact exists_congr fun _ ↦ and_congr_left fun _ ↦ mem_genericSet hG.subset
  refine hasInjectionIn_of_selector (hs hA) (hs hκ)
    (P := fun a i ↦ ZFSet.pair i a ∈ ZFSet.sUnion (genericSet P G)) (by zfdef) (fun a ha ↦ ?_)
    fun a _ b _ i _ hia hib ↦ ?_
  · have haM := trans hA ha
    obtain ⟨p, hp, ⟨i, hi, hia⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun p ↦ ∃ i ∈ κ, ZFSet.pair i a ∈ p) (by zfdef) fun p hp _ ↦
        let ⟨q, hq, hi⟩ := h p hp a ha; ⟨q, hq.mem_left, hq, hi⟩
    exact ⟨i, hi, he.mpr ⟨p, hp, hia⟩⟩
  · obtain ⟨p, hp, hp'⟩ := he.mp hia
    obtain ⟨q, hq, hq'⟩ := he.mp hib
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact (hf r (hG.subset hr)).2 i a b (hle hrp hp') (hle hrq hq')

end TopologyByExample.Forcing
