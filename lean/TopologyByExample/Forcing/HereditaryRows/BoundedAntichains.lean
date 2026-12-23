/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.CoherentTree.Twist
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import all TopologyByExample.Forcing.CoherentTree.Antichains
import all TopologyByExample.Forcing.CoherentTree.Poset
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Finite free sets for a relation without uncountable bounded sets

Let `D` be a relation on `Y`. A set is free if `D` holds for no two of its members, and bounded if
all its finite subsets have a common upper bound for `D`. Suppose that each element of `Y` has only
countably many predecessors, and that every bounded set is countable. Then in every uncountable
family of finite free sets some two members have a free union.

By a `Δ`-system the members of the family can be taken to be disjoint and of one finite size. Take
a uniform ultrafilter on the family. If no two members had a free union, then each member would
contain an element which is below the `j`-th element of almost all members, for some number `j`. For
one number `j` there would be uncountably many such elements, and they would form a bounded set.

* `BoundedThin`: relations with countable sets of predecessors and countable bounded sets.
* `BoundedThin.isCountableIn_of_crossing`: the statement about finite free sets.
* `BoundedThin.thinIn`: the poset which colours `Y` with countably many colours, so that each colour
  is free, has no uncountable antichain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {K : Set ZFSet.{u}} [TransitiveModel K] {Y X D A : ZFSet.{u}}

/-- A relation `D` on `Y` for which the sets of predecessors are countable, and for which each set
is countable if all its finite subsets have an upper bound. -/
structure BoundedThin (K : Set ZFSet.{u}) [TransitiveModel K] (Y D : ZFSet.{u}) : Prop where
  /-- The predecessors of an element form a countable set. -/
  preds : ∀ y ∈ Y, IsCountableIn K (ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ D) Y)
  /-- A set is countable if its nonempty finite subsets have upper bounds. -/
  bounded : ∀ C ∈ K, C ⊆ Y → (∀ c : Set ZFSet.{u}, c.Finite → c.Nonempty →
    (∀ x ∈ c, x ∈ C) → ∃ y ∈ Y, ∀ x ∈ c, ZFSet.pair x y ∈ D) → IsCountableIn K C

section Ultrafilter

variable {U Z : ZFSet.{u}}

/-- The complement of a countable set belongs to each uniform ultrafilter. -/
private theorem compl_mem (hU : IsUniformUltrafilterIn K U) (hZ : Z ∈ K)
    (hZs : Z ⊆ aleph1In K) (hc : IsCountableIn K Z) : aleph1In K \ Z ∈ U := by
  refine (hU.ultra Z hZ hZs).resolve_left fun h ↦ ?_
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hZ hZs hc
  obtain ⟨ξ, hξ, hβξ⟩ := hU.unbounded Z h β hβ
  exact ZFSet.mem_asymm hβξ (hb ξ hξ)

/-- One of finitely many sets covering a member of an ultrafilter belongs to the ultrafilter. -/
private theorem exists_piece (hU : IsUniformUltrafilterIn K U) {ι : Type*}
    (L : List ι) {s : ι → ZFSet.{u}} (hs : ∀ a ∈ L, s a ∈ K ∧ s a ⊆ aleph1In K) (hZ : Z ∈ U)
    (h : ∀ ξ ∈ Z, ∃ a ∈ L, ξ ∈ s a) : ∃ a ∈ L, s a ∈ U := by
  induction L generalizing Z with
  | nil =>
    obtain ⟨ξ, hξ, -⟩ := hU.unbounded Z hZ ∅ (omega_subset_aleph1In ZFSet.omega_zero)
    obtain ⟨a, ha, -⟩ := h ξ hξ
    simp at ha
  | cons b L ih =>
    obtain ⟨hb, hbs⟩ := hs b (List.mem_cons_self ..)
    rcases hU.ultra _ hb hbs with h' | h'
    · exact ⟨b, List.mem_cons_self .., h'⟩
    · obtain ⟨a, ha, h'⟩ := ih (fun a ha ↦ hs a (List.mem_cons_of_mem _ ha))
        (hU.inter _ hZ _ h') fun ξ hξ ↦ by
          obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hξ
          obtain ⟨a, ha, h3⟩ := h ξ h1
          rcases List.mem_cons.mp ha with rfl | ha
          · exact ((ZFSet.mem_sdiff.mp h2).2 h3).elim
          · exact ⟨a, ha, h3⟩
      exact ⟨a, List.mem_cons_of_mem _ ha, h'⟩

end Ultrafilter

/-- **Finite free sets.** If the predecessors of each element form a countable set and all bounded
sets are countable, then a family of finite free sets is countable if no two of its members have a
free union. -/
theorem BoundedThin.isCountableIn_of_crossing (T : BoundedThin K Y D) (hY : Y ∈ K) (hD : D ∈ K)
    (hA : A ∈ K) (hfin : ∀ p ∈ A, IsFiniteIn K p) (hsub : ∀ p ∈ A, p ⊆ Y)
    (hfree : ∀ p ∈ A, ∀ x ∈ p, ∀ y ∈ p, ZFSet.pair x y ∉ D)
    (hcross : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → ∃ x ∈ p, ∃ y ∈ q,
      ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D) : IsCountableIn K A := by
  by_contra hu
  have h1 := aleph1In_mem (M := K)
  obtain ⟨B, hB, hBA, hBu, r, hr, hΔ⟩ := delta_system_lemma hA hu hfin
  obtain ⟨k, g, C, hC, hCB, hCu, hg, hgu, hgm, hgs⟩ := exists_numbering hY hB hr hBu
    (fun p hp ↦ hfin p (hBA hp)) fun p hp ↦ hsub p (hBA hp)
  -- different members have no common elements outside the root
  have hdis {p q x} (hp : p ∈ C) (hq : q ∈ C) (hxp : x ∈ p) (hxq : x ∈ q) (hxr : x ∉ r) :
      p = q := by
    by_contra hne
    exact hxr (hΔ p (hCB hp) q (hCB hq) hne ▸ ZFSet.mem_inter.mpr ⟨hxp, hxq⟩)
  have hroot {p q x} (hp : p ∈ C) (hq : q ∈ C) (hne : p ≠ q) (hx : x ∈ r) : x ∈ p ∧ x ∈ q :=
    ZFSet.mem_inter.mp ((hΔ p (hCB hp) q (hCB hq) hne).symm ▸ hx)
  have hcross' {p q} (hp : p ∈ C) (hq : q ∈ C) (hne : p ≠ q) : ∃ x ∈ p, ∃ y ∈ q, x ∉ r ∧ y ∉ r ∧
      (ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D) := by
    obtain ⟨x, hx, y, hy, h⟩ := hcross p (hBA (hCB hp)) q (hBA (hCB hq)) hne
    refine ⟨x, hx, y, hy, fun hxr ↦ ?_, fun hyr ↦ ?_, h⟩
    · have hxq := (hroot hp hq hne hxr).2
      exact h.elim (hfree q (hBA (hCB hq)) x hxq y hy) (hfree q (hBA (hCB hq)) y hy x hxq)
    · have hyp := (hroot hp hq hne hyr).1
      exact h.elim (hfree p (hBA (hCB hp)) x hx y hyp) (hfree p (hBA (hCB hp)) y hyp x hx)
  obtain ⟨e, he, hef, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hC hCu
  have hen := isFunction_of_isFunc hef
  have hep {ξ} (hξ : ξ ∈ aleph1In K) : ZFSet.pair ξ (apply e ξ) ∈ e :=
    pair_apply_mem hen ((dom_eq_of_isFunc hef).symm ▸ hξ)
  have heC {ξ} (hξ : ξ ∈ aleph1In K) : apply e ξ ∈ C := apply_mem_codomain hef hξ
  obtain ⟨U, hU, -⟩ := exists_isUniformUltrafilterIn (M := K)
    isCofinalAleph1In_aleph1In h1 fun _ h ↦ h
  have hUK := hU.mem
  -- the elements which are below the `j`-th element of almost all members
  let W (j : ℕ) (x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun ξ ↦ ∃ q ∈ C, ∃ y ∈ Y,
    ZFSet.pair ξ q ∈ e ∧ ZFSet.pair q y ∈ g j ∧ ZFSet.pair x y ∈ D) (aleph1In K)
  have hW (j x) (hx : x ∈ K) : W j x ∈ K := by
    have := hg j
    exact sep_mem_of_definable (by zfdef) h1
  let V (j : ℕ) : ZFSet.{u} := ZFSet.sep (fun x ↦ ∃ Z ∈ U, ∀ ξ ∈ Z, ∃ q ∈ C, ∃ y ∈ Y,
    ZFSet.pair ξ q ∈ e ∧ ZFSet.pair q y ∈ g j ∧ ZFSet.pair x y ∈ D) Y
  have hV (j) : V j ∈ K := by
    have := hg j
    exact sep_mem_of_definable (by zfdef) hY
  have hVc (j) : IsCountableIn K (V j) := by
    refine T.bounded _ (hV j) ZFSet.sep_subset fun c hc ⟨x₀, hx₀⟩ hcV ↦ ?_
    choose! Z hZ hZs using fun x hx ↦ (ZFSet.mem_sep.mp (hcV x hx)).2
    obtain ⟨ξ, hξ, -, h⟩ := hU.exists_common hc.toFinset Z
      (fun x hx ↦ hZ x (hc.mem_toFinset.mp hx)) (omega_subset_aleph1In ZFSet.omega_zero)
    have h' (x) (hx : x ∈ c) := hZs x hx ξ (h x (hc.mem_toFinset.mpr hx))
    obtain ⟨q, hq, y, hy, hξq, hqy, -⟩ := h' x₀ hx₀
    refine ⟨y, hy, fun x hx ↦ ?_⟩
    obtain ⟨q', -, y', -, hξq', hqy', hD⟩ := h' x hx
    obtain rfl := hen.2 _ _ _ hξq hξq'
    exact hgu j _ _ _ hqy hqy' ▸ hD
  obtain ⟨V', hV', hVc', hVV⟩ := exists_countable_cover (List.range k) (s := V)
    fun j _ ↦ ⟨hV j, hVc j⟩
  refine hCu (SouslinPair.countable_of_relation hC hV' hVc' (R := fun p x ↦ x ∈ p ∧ x ∉ r)
    (by zfdef) (fun p hp ↦ ?_) fun p hp q hq x _ h h' ↦ hdis hp hq h.1 h'.1 h.2)
  have hpK := trans hC hp
  -- the predecessors of the elements of `p`
  let P (j : ℕ) : ZFSet.{u} := ZFSet.sep (fun y ↦ ∃ x ∈ Y, ZFSet.pair p x ∈ g j ∧
    ZFSet.pair y x ∈ D) Y
  have hP (j) : P j ∈ K := by
    have := hg j
    exact sep_mem_of_definable (by zfdef) hY
  have hPc (j) : IsCountableIn K (P j) := by
    by_cases h : ∃ x ∈ Y, ZFSet.pair p x ∈ g j
    · obtain ⟨x, hx, h⟩ := h
      have hxK := trans hY hx
      refine isCountableIn_of_subset (hP j) (sep_mem_of_definable (by zfdef) hY) (fun y hy ↦ ?_)
        (T.preds x hx)
      obtain ⟨hy, x', -, h', hD⟩ := ZFSet.mem_sep.mp hy
      exact ZFSet.mem_sep.mpr ⟨hy, hgu j p _ _ h' h ▸ hD⟩
    · rw [(ZFSet.eq_empty (P j)).mpr fun y hy ↦ h
        (let ⟨_, x, hx, h, _⟩ := ZFSet.mem_sep.mp hy; ⟨x, hx, h⟩)]
      exact isCountableIn_empty
  obtain ⟨P', hP', hPc', hPP⟩ := exists_countable_cover (List.range k) (s := P)
    fun j _ ↦ ⟨hP j, hPc j⟩
  -- the members which are not above `p`
  let N : ZFSet.{u} := ZFSet.sep (fun ξ ↦ ∃ q ∈ C, ZFSet.pair ξ q ∈ e ∧ ∃ y ∈ P', y ∈ q ∧ y ∉ r)
    (aleph1In K)
  have hN : N ∈ K := sep_mem_of_definable (by zfdef) h1
  have hNc : IsCountableIn K N := by
    refine SouslinPair.countable_of_relation hN hP' hPc' (R := fun ξ y ↦ ∃ q ∈ C,
      ZFSet.pair ξ q ∈ e ∧ y ∈ q ∧ y ∉ r) (by zfdef) (fun ξ hξ ↦ ?_) fun ξ hξ η hη y _ h h' ↦ ?_
    · obtain ⟨-, q, hq, h, y, hy, h'⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨y, hy, q, hq, h, h'⟩
    · obtain ⟨q, hq, h, hy, hyr⟩ := h
      obtain ⟨q', hq', h', hy', -⟩ := h'
      obtain rfl := hdis hq hq' hy hy' hyr
      exact hei ξ (ZFSet.mem_sep.mp hξ).1 η (ZFSet.mem_sep.mp hη).1 q hq h h'
  let N' : ZFSet.{u} := ZFSet.sep (fun ξ ↦ ZFSet.pair ξ p ∈ e) (aleph1In K)
  have hN' : N' ∈ K := sep_mem_of_definable (by zfdef) h1
  have hNc' : IsCountableIn K N' := by
    refine SouslinPair.countable_of_relation hN' (singleton_mem hpK)
      (isCountableIn_singleton hpK) (R := fun ξ q ↦ ZFSet.pair ξ q ∈ e)
      (by zfdef) (fun ξ hξ ↦ ⟨p, ZFSet.mem_singleton.mpr rfl, (ZFSet.mem_sep.mp hξ).2⟩)
        fun ξ hξ η hη q hq h h' ↦ ?_
    obtain rfl := ZFSet.mem_singleton.mp hq
    exact hei ξ (ZFSet.mem_sep.mp hξ).1 η (ZFSet.mem_sep.mp hη).1 q hp h h'
  have hZ := hU.inter _ (compl_mem hU hN ZFSet.sep_subset hNc) _
    (compl_mem hU hN' ZFSet.sep_subset hNc')
  let S (a : ℕ × ℕ) : ZFSet.{u} := ZFSet.sep (fun ξ ↦ ∃ q ∈ C, ∃ y ∈ Y, ∃ x ∈ Y,
    ZFSet.pair ξ q ∈ e ∧ ZFSet.pair q y ∈ g a.2 ∧ ZFSet.pair p x ∈ g a.1 ∧ ZFSet.pair x y ∈ D)
      (aleph1In K)
  obtain ⟨⟨i, j⟩, ha, hS⟩ := exists_piece hU (List.range k ×ˢ List.range k) (s := S)
    (fun a _ ↦ ⟨by
      have := hg a.1
      have := hg a.2
      exact sep_mem_of_definable (by zfdef) h1, ZFSet.sep_subset⟩) hZ fun ξ hξ ↦ by
      obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hξ
      obtain ⟨hξ, h2⟩ := ZFSet.mem_sdiff.mp h2
      have hne : p ≠ apply e ξ := fun h ↦ (ZFSet.mem_sdiff.mp h3).2
        (ZFSet.mem_sep.mpr ⟨hξ, by rw [h]; exact hep hξ⟩)
      obtain ⟨x, hx, y, hy, hxr, hyr, h⟩ := hcross' hp (heC hξ) hne
      obtain ⟨i, hi, hix⟩ := hgs p hp x hx hxr
      obtain ⟨j, hj, hjy⟩ := hgs _ (heC hξ) y hy hyr
      have hxY := hsub p (hBA (hCB hp)) hx
      have hyY := hsub _ (hBA (hCB (heC hξ))) hy
      refine ⟨(i, j), by simp [hi, hj], ZFSet.mem_sep.mpr ⟨hξ, _, heC hξ, y, hyY, x, hxY, hep hξ,
        hjy, hix, h.resolve_right fun h ↦ h2 ?_⟩⟩
      exact ZFSet.mem_sep.mpr ⟨hξ, _, heC hξ, hep hξ, y, hPP i (List.mem_range.mpr hi)
        (ZFSet.mem_sep.mpr ⟨hyY, x, hxY, hix, h⟩), hy, hyr⟩
  obtain ⟨ξ₀, hξ₀, -⟩ := hU.unbounded _ hS ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨-, -, -, -, -, x, hx, -, -, hix, -⟩ := ZFSet.mem_sep.mp hξ₀
  obtain ⟨hxp, hxr⟩ := hgm i p x hix
  have ha := (List.pair_mem_product.mp ha).2
  refine ⟨x, hVV j ha (ZFSet.mem_sep.mpr ⟨hx, _, hS, fun ξ hξ ↦ ?_⟩), hxp,
    hxr⟩
  obtain ⟨-, q, hq, y, hy, x', -, h, h', hix', hD⟩ := ZFSet.mem_sep.mp hξ
  exact ⟨q, hq, y, hy, h, h', hgu i p _ _ hix' hix ▸ hD⟩

/-- Colouring preserves the two conditions. -/
theorem boundedThin_colourOrder (T : BoundedThin K X D) (hX : X ∈ K) (hD : D ∈ K) :
    BoundedThin K (ZFSet.prod X ZFSet.omega) (colourOrder X D) := by
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  have hY := prod_mem hX hw
  have hO := colourOrder_mem hX hD
  -- a set of pairs of one colour is countable if its projection is
  have aux {A n} (hA : A ∈ K) (hAY : A ⊆ ZFSet.prod X ZFSet.omega)
      (hn : ∀ x m, ZFSet.pair x m ∈ A → m = n)
      (h : IsCountableIn K (ZFSet.sep (fun x ↦ ∃ m ∈ ZFSet.omega, ZFSet.pair x m ∈ A) X)) :
      IsCountableIn K A := by
    refine SouslinPair.countable_of_relation hA (sep_mem_of_definable (by zfdef) hX) h
      (R := fun a x ↦ ∃ m ∈ ZFSet.omega, a = ZFSet.pair x m) (by zfdef) (fun a ha ↦ ?_) ?_
    · obtain ⟨x, hx, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hAY ha)
      exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, m, hm, ha⟩, m, hm, rfl⟩
    rintro _ ha _ hb x - ⟨m, -, rfl⟩ ⟨m', -, rfl⟩
    rw [hn _ _ ha, hn _ _ hb]
  have hcol {x m y n} (h : ZFSet.pair (ZFSet.pair x m) (ZFSet.pair y n) ∈ colourOrder X D) :
      m = n ∧ ZFSet.pair x y ∈ D := by
    obtain ⟨_, _, _, _, k, -, he, he', hxy⟩ := mem_colourOrder.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨rfl, hxy⟩
  refine ⟨fun a ha ↦ ?_, fun C hC hCY h ↦ ?_⟩
  · obtain ⟨y, hy, n, hn, rfl⟩ := ZFSet.mem_prod.mp ha
    have hyK := trans hX hy
    have hnK := trans hw hn
    have hA : ZFSet.sep (fun a ↦ ZFSet.pair a (ZFSet.pair y n) ∈ colourOrder X D)
        (ZFSet.prod X ZFSet.omega) ∈ K := by
      have := pair_mem hyK hnK
      exact sep_mem_of_definable (by zfdef) hY
    refine aux (n := n) hA ZFSet.sep_subset (fun x m h ↦ (hcol (ZFSet.mem_sep.mp h).2).1)
      (isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hX)
        (sep_mem_of_definable (by zfdef) hX) (fun x hx ↦ ?_) (T.preds y hy))
    obtain ⟨hx, m, -, hm⟩ := ZFSet.mem_sep.mp hx
    exact ZFSet.mem_sep.mpr ⟨hx, (hcol (ZFSet.mem_sep.mp hm).2).2⟩
  rcases ZFSet.eq_empty_or_nonempty C with rfl | ⟨a, haC⟩
  · exact isCountableIn_empty
  obtain ⟨y, hy, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hCY haC)
  have hone (x m) (h' : ZFSet.pair x m ∈ C) : m = n := by
    obtain ⟨z, hz, hb⟩ := h {ZFSet.pair x m, ZFSet.pair y n} (Set.toFinite _) ⟨_, .inl rfl⟩
      (by rintro _ (rfl | rfl) <;> assumption)
    obtain ⟨z, -, k, -, rfl⟩ := ZFSet.mem_prod.mp hz
    exact (hcol (hb _ (.inl rfl))).1.trans (hcol (hb _ (.inr rfl))).1.symm
  refine aux hC hCY hone (T.bounded _ (sep_mem_of_definable (by zfdef) hX) ZFSet.sep_subset
    fun c hc hne hcC ↦ ?_)
  obtain ⟨z, hz, hb⟩ := h ((fun x ↦ ZFSet.pair x n) '' c) (hc.image _) (hne.image _) (by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨-, m, -, hm⟩ := ZFSet.mem_sep.mp (hcC x hx)
    exact hone x m hm ▸ hm)
  obtain ⟨z, hzX, k, -, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ⟨z, hzX, fun x hx ↦ (hcol (hb _ ⟨x, hx, rfl⟩)).2⟩

/-- **The colouring poset.** If the two conditions hold in a larger model, then the poset which
colours `X` with countably many colours has no uncountable antichain there. -/
theorem BoundedThin.thinIn {N : Set ZFSet.{u}} [TransitiveModel N] {hX : X ∈ K} {hD : D ∈ K}
    (hKN : K ⊆ N) (T : BoundedThin N X D) : ThinIn N (colourPoset K X D hX hD) := by
  intro A hA hAP hanti
  have hXN := hKN hX
  have hDN := hKN hD
  have hm {p} (hp : p ∈ A) := (mem_colourConditions hX).mp (hAP hp)
  refine (boundedThin_colourOrder T hXN hDN).isCountableIn_of_crossing (prod_mem hXN omega_mem)
    (colourOrder_mem hXN hDN) hA (fun p hp ↦ ?_) (fun p hp ↦ (hm hp).2.1) (fun p hp ↦ (hm hp).2.2.2)
      fun p hp q hq hne ↦ ?_
  · obtain ⟨n, f, hf, hb⟩ := (hm hp).2.2.1
    exact ⟨n, f, hKN hf, hb⟩
  by_contra hno
  push Not at hno
  obtain ⟨hpK, hpY, hpf, hpD⟩ := hm hp
  obtain ⟨hqK, hqY, hqf, hqD⟩ := hm hq
  have hu : p ∪ q ∈ colourConditions K X D := by
    refine (mem_colourConditions hX).mpr ⟨union_mem hpK hqK, fun z hz ↦
      (ZFSet.mem_union.mp hz).elim (hpY ·) (hqY ·), isFiniteIn_union hpK hqK hpf hqf,
        fun a ha b hb ↦ ?_⟩
    rcases ZFSet.mem_union.mp ha with ha | ha <;> rcases ZFSet.mem_union.mp hb with hb | hb
    exacts [hpD a ha b hb, (hno a ha b hb).1, (hno b hb a ha).2, hqD a ha b hb]
  exact hanti p hp q hq hne ⟨p ∪ q, hu,
    colourPoset_le_iff.mpr ⟨hu, hAP hp, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    colourPoset_le_iff.mpr ⟨hu, hAP hq, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

end TopologyByExample.Forcing.CoherentTree
