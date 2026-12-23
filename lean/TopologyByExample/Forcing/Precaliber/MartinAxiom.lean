/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Precaliber.SigmaCentred
import TopologyByExample.Forcing.Layer022
import TopologyByExample.Forcing.Layer025

/-!
# Martin's axiom at `ℵ₁` in a transitive model from the absence of ccc complexes

In a transitive model `M` of ZFC the following are equivalent
(`martinAxiomAleph1In_iff_not_existsCccComplexIn`, `martinAxiomAleph1In_iff_smallPrecaliberIn`):

* Martin's axiom at `ℵ₁`;
* the small precaliber principle;
* there is no ccc complex.

This is the theorem of S. Todorčević and B. Veličković, *Martin's axiom and partitions*,
Compositio Math. 63 (1987), 391–408 (Theorem 3.4), proved inside `M`. A ccc poset of size at
most `ℵ₁` is a union of countably many centred sets `C k`. One function on finite sequences,
given by the diagonal choice, then produces a sequence `k` such that the conditions belonging to
all but finitely many of the sets `C (k m)` form the required filter. This replaces the use
of Bell's theorem (M. G. Bell, *On the combinatorial principle `P(𝔠)`*, Fund. Math. 114 (1981))
and of the inequality `𝔭 > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.CccPrecaliber

open Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The dense open set given by an index: below a member of `ξ` if `ξ ∈ 𝒟`, and deciding the
members of `ξ` if `ξ` is a pair of conditions. -/
def DenseAt (poset : ForcingPoset M) (𝒟 ξ x : ZFSet.{u}) : Prop :=
  x ∈ poset.P ∧ (ξ ∈ 𝒟 → ∃ d ∈ ξ, poset.Le x d) ∧
    ∀ p ∈ poset.P, ∀ q ∈ poset.P, ξ = ZFSet.pair p q →
      (poset.Le x p ∧ poset.Le x q) ∨ ¬ poset.Compat x p ∨ ¬ poset.Compat x q

theorem definable2_denseAt (poset : ForcingPoset M) {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ M) :
    Definable2 M (DenseAt poset 𝒟) := by
  have hPM := poset.P_mem
  have hleM := poset.le_mem
  have hc : Definable2 M poset.Compat := by
    have h : DefinablePred M (fun ρ ↦ ∃ r ∈ poset.P, ZFSet.pair r (ρ 0) ∈ poset.le ∧
        ZFSet.pair r (ρ 1) ∈ poset.le) := by tvdef
    exact h
  have h : DefinablePred M (fun ρ ↦ ρ 1 ∈ poset.P ∧
      (ρ 0 ∈ 𝒟 → ∃ d ∈ ρ 0, ZFSet.pair (ρ 1) d ∈ poset.le) ∧
      ∀ p ∈ poset.P, ∀ q ∈ poset.P, ρ 0 = ZFSet.pair p q →
        (ZFSet.pair (ρ 1) p ∈ poset.le ∧ ZFSet.pair (ρ 1) q ∈ poset.le) ∨
          ¬ poset.Compat (ρ 1) p ∨ ¬ poset.Compat (ρ 1) q) := by tvdef [hc]
  exact h

/-- The sets `DenseAt` are dense. -/
theorem exists_denseAt (poset : ForcingPoset M) {𝒟 : ZFSet.{u}}
    (hdense : ∀ D ∈ 𝒟, poset.IsDense D) (ξ : ZFSet.{u}) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    ∃ q, DenseAt poset 𝒟 ξ q ∧ poset.Le q p := by
  obtain ⟨x, hx, hxp, hxd⟩ : ∃ x ∈ poset.P, poset.Le x p ∧ (ξ ∈ 𝒟 → ∃ d ∈ ξ, poset.Le x d) := by
    by_cases h : ξ ∈ 𝒟
    · obtain ⟨d, hd, hdp⟩ := hdense ξ h p hp
      exact ⟨d, hdp.mem_left, hdp, fun _ ↦ ⟨d, hd, .refl hdp.mem_left⟩⟩
    · exact ⟨p, hp, .refl hp, fun h' ↦ (h h').elim⟩
  by_cases h : ∃ a ∈ poset.P, ∃ b ∈ poset.P, ξ = ZFSet.pair a b
  · obtain ⟨a, ha, b, hb, rfl⟩ := h
    obtain ⟨y, hy, hyx, hyd⟩ : ∃ y ∈ poset.P, poset.Le y x ∧
        ((poset.Le y a ∧ poset.Le y b) ∨ ¬ poset.Compat y a ∨ ¬ poset.Compat y b) := by
      by_cases h1 : poset.Compat x a
      · obtain ⟨y, hy, hyx, hya⟩ := h1
        by_cases h2 : poset.Compat y b
        · obtain ⟨z, hz, hzy, hzb⟩ := h2
          exact ⟨z, hz, hzy.trans hyx, .inl ⟨hzy.trans hya, hzb⟩⟩
        · exact ⟨y, hy, hyx, .inr (.inr h2)⟩
      · exact ⟨x, hx, .refl hx, .inr (.inl h1)⟩
    refine ⟨y, ⟨hy, fun h ↦ ?_, fun a' _ b' _ he ↦ ?_⟩, hyx.trans hxp⟩
    · obtain ⟨d, hd, hxd⟩ := hxd h
      exact ⟨d, hd, hyx.trans hxd⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hyd
  · exact ⟨x, ⟨hx, hxd, fun a ha b hb he ↦ (h ⟨a, ha, b, hb, he⟩).elim⟩, hxp⟩

/-- The sets `DenseAt` are closed under stronger conditions. -/
theorem DenseAt.of_le {poset : ForcingPoset M} {𝒟 ξ x y : ZFSet.{u}} (h : DenseAt poset 𝒟 ξ x)
    (hy : poset.Le y x) : DenseAt poset 𝒟 ξ y := by
  have hc {p : ZFSet.{u}} (h : ¬ poset.Compat x p) : ¬ poset.Compat y p :=
    fun ⟨r, hr, h1, h2⟩ ↦ h ⟨r, hr, h1.trans hy, h2⟩
  refine ⟨hy.mem_left, fun hξ ↦ ?_, fun p hp q hq he ↦ ?_⟩
  · obtain ⟨d, hd, h⟩ := h.2.1 hξ
    exact ⟨d, hd, hy.trans h⟩
  · exact (h.2.2 p hp q hq he).imp (fun h ↦ ⟨hy.trans h.1, hy.trans h.2⟩) (.imp hc hc)

/-- The order of the conditions given by an injection into the countable ordinals. -/
def wlt (M : Set ZFSet.{u}) [TransitiveModel M] (h p q : ZFSet.{u}) : Prop :=
  ∃ η ∈ aleph1In M, ∃ ζ ∈ η, ZFSet.pair p ζ ∈ h ∧ ZFSet.pair q η ∈ h

theorem wellFounded_wlt {P h : ZFSet.{u}} (hh : IsInjection P (aleph1In M) h) :
    WellFounded (wlt M h) := by
  refine Subrelation.wf (r := InvImage (· ∈ ·) (apply h)) ?_ (InvImage.wf _ ZFSet.mem_wf)
  rintro p q ⟨η, -, ζ, hζ, h1, h2⟩
  have hfn := isFunction_of_isFunc hh.1
  change apply h p ∈ apply h q
  rwa [apply_eq_of_mem hfn h1, apply_eq_of_mem hfn h2]

theorem wlt_trichotomy {P h : ZFSet.{u}} (hh : IsInjection P (aleph1In M) h) {p q : ZFSet.{u}}
    (hp : p ∈ P) (hq : q ∈ P) : wlt M h p q ∨ p = q ∨ wlt M h q p := by
  have hfn := isFunction_of_isFunc hh.1
  have h1 := pair_apply_mem hfn ((dom_eq_of_isFunc hh.1).symm ▸ hp)
  have h2 := pair_apply_mem hfn ((dom_eq_of_isFunc hh.1).symm ▸ hq)
  have h3 := apply_mem_codomain hh.1 hp
  have h4 := apply_mem_codomain hh.1 hq
  have hO := isOrdinal_aleph1In (M := M)
  rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem h3) (hO.mem h4) with h | h | h
  · exact .inl ⟨_, h4, _, h, h1, h2⟩
  · exact .inr (.inl (hh.2 _ hp _ hq _ h3 h1 (h ▸ h2)))
  · exact .inr (.inr ⟨_, h3, _, h, h2, h1⟩)

/-- In a transitive model without ccc complexes, `ℵ₁` dense sets of a ccc poset of size at most
`ℵ₁` are met by a filter. -/
theorem martinAxiomAleph1In_of_not_existsCccComplexIn (hM : ¬ ExistsCccComplexIn M) :
    MartinAxiomAleph1In M := by
  classical
  intro poset hccc hPi 𝒟 h𝒟 h𝒟i hdense
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hPM := poset.P_mem
  have hleM := poset.le_mem
  obtain ⟨C, hC, hCP, hcov, hCw, hCc⟩ := exists_centred_cover hM poset hccc hPi
  have hPPM := prod_mem hPM hPM
  have hΞ : 𝒟 ∪ ZFSet.prod poset.P poset.P ∈ M := union_mem h𝒟 hPPM
  have hΞi := hasInjectionIn_union_aleph1 h𝒟 hPPM h𝒟i (hasInjectionIn_prod_of_bounds h1
    isCardinalIn_aleph1In omega_subset_aleph1In hPM hPM hPi hPi)
  obtain ⟨h, hh, hhi⟩ := hPi
  let D (ξ : ZFSet.{u}) : Set ZFSet.{u} := {x | DenseAt poset 𝒟 ξ x}
  let K (k : ℕ) : Set ZFSet.{u} := {p | C p k}
  have hD := definable2_denseAt poset h𝒟
  have hw : Definable2 M (wlt M h) := by
    have h : DefinablePred M (fun ρ ↦ ∃ η ∈ aleph1In M, ∃ ζ ∈ η, ZFSet.pair (ρ 0) ζ ∈ h ∧
        ZFSet.pair (ρ 1) η ∈ h) := by tvdef
    exact h
  -- the good successors, with all quantifiers restricted to the poset
  let Kept (i m : ℕ) (s : Finset ℕ) (p : ZFSet.{u}) : Prop :=
    ∀ l k, i ≤ l → l < m → Nat.pair l k ∈ s → C p k
  let Pk (ξ : ZFSet.{u}) (m : ℕ) (s : Finset ℕ) (p : ZFSet.{u}) : Prop :=
    ∃ i, i < m ∧ (∃ l, ∃ k, l + 1 = m ∧ Nat.pair l k ∈ s) ∧ (DenseAt poset 𝒟 ξ p ∧ Kept i m s p) ∧
      (∀ i', i' < i → ∀ q ∈ poset.P, DenseAt poset 𝒟 ξ q → ¬ Kept i' m s q) ∧
      ∀ q ∈ poset.P, DenseAt poset 𝒟 ξ q → Kept i m s q → ¬ wlt M h q p
  let Nx (ξ : ZFSet.{u}) (m : ℕ) (s : Finset ℕ) (k : ℕ) : Prop :=
    (∃ p ∈ poset.P, DenseAt poset 𝒟 ξ p ∧ C p k) ∧ ∀ p ∈ poset.P, Pk ξ m s p → C p k
  have hPk {ξ p : ZFSet.{u}} {m : ℕ} {s : Finset ℕ} :
      Pk ξ m s p ↔ Pick K (D ξ) (wlt M h) m s p := by
    constructor
    · rintro ⟨i, hi, hl, hp, h2, h3⟩
      exact ⟨i, hi, hl, hp, fun i' hi' q hq ↦ h2 i' hi' q hq.1 hq, fun q hq ↦ h3 q hq.1 hq⟩
    · rintro ⟨i, hi, hl, hp, h2, h3⟩
      exact ⟨i, hi, hl, hp, fun i' hi' q _ hq ↦ h2 i' hi' q hq, fun q _ hq ↦ h3 q hq⟩
  have hNx {ξ : ZFSet.{u}} {m k : ℕ} {s : Finset ℕ} :
      Nx ξ m s k ↔ Next K (D ξ) (wlt M h) m s k := by
    constructor
    · rintro ⟨⟨p, -, hp, hpk⟩, h2⟩
      refine ⟨⟨p, hp, hpk⟩, fun q hq ↦ ?_⟩
      obtain ⟨_, _, _, h3, _⟩ := hPk.mpr hq
      exact h2 q h3.1.1 (hPk.mpr hq)
    · rintro ⟨⟨p, hp, hpk⟩, h2⟩
      exact ⟨⟨p, hp.1, hp, hpk⟩, fun q _ hq ↦ h2 q (hPk.mp hq)⟩
  let A (ξ : ZFSet.{u}) : Set ℕ := {c | ∃ m, ∃ s : Finset ℕ, ∃ k,
    c = Nat.pair (Nat.pair m (code s)) k ∧ Nx ξ m s k}
  have hA : Definable2 M (fun x n ↦ de ℕ n ∈ A x) := by
    have h : DefinablePred M (fun ρ ↦ ∃ m, ∃ s : Finset ℕ, ∃ k,
        de ℕ (ρ 1) = Nat.pair (Nat.pair m (code s)) k ∧ Nx (ρ 0) m s k) := by
      tvdef [mixed (Q := C) hC, hD, hw]
    exact h
  have hKc : ∀ k, ∀ T : Finset ZFSet.{u}, (T : Set ZFSet.{u}) ⊆ K k →
      ∃ v ∈ {p | p ∈ poset.P}, ∀ p ∈ T, poset.Le v p := fun k T hT ↦ hCc k T fun p hp ↦ hT hp
  obtain ⟨φ, hφ, hφA⟩ := exists_diagonal hM hΞ hΞi hA fun F hF i ↦ by
    obtain ⟨k, hk⟩ := exists_mem_next (C := K) (D := D) (Q := {p | p ∈ poset.P}) (le := poset.Le)
      (wlt := wlt M h) hKc (fun k p q ↦ hCw p q k) hcov
      (fun p hp q hq ↦ wlt_trichotomy hhi hp hq) ⟨_, poset.one_mem_P⟩
      (fun _ _ _ h2 h3 ↦ poset.le_trans h2 h3) (fun ξ x hx ↦ hx.1)
      (fun ξ p hp ↦ exists_denseAt poset hdense ξ hp) (fun ξ p q hp _ hqp ↦ hp.of_le hqp)
      i.unpair.1 (fs i.unpair.2) (fset F)
    refine ⟨k, fun ξ hξ ↦ ⟨i.unpair.1, fs i.unpair.2, k, ?_,
      hNx.mpr (hk ξ ((mem_fset_fin hΞ hF).mpr hξ))⟩⟩
    rw [code_fs, Nat.pair_unpair]
  -- the sequence given by the diagonal choice
  let S (n : ℕ) : Finset ℕ := Nat.rec (motive := fun _ ↦ Finset ℕ) ∅
    (fun m s ↦ insert (Nat.pair m (φ (Nat.pair m (code s)))) s) n
  let κ (m : ℕ) : ℕ := φ (Nat.pair m (code (S m)))
  have hS : ∀ m c, c ∈ S m ↔ ∃ l < m, c = Nat.pair l (κ l) := by
    intro m
    induction m with
    | zero =>
      intro c
      simp [S]
    | succ m ih =>
      intro c
      have he : S (m + 1) = insert (Nat.pair m (κ m)) (S m) := rfl
      rw [he, Finset.mem_insert, ih]
      constructor
      · rintro (h | ⟨l, hl, h⟩)
        · exact ⟨m, m.lt_succ_self, h⟩
        · exact ⟨l, by omega, h⟩
      · rintro ⟨l, hl, h⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hl with hl | rfl
        · exact .inr ⟨l, hl, h⟩
        · exact .inl h
  have hκ : Definable2 M (fun v i ↦ de ℕ v = κ (de ℕ i)) := by
    have h2 : FilterMiller.Term M (fun ρ ↦ S (de ℕ (ρ 0))) :=
      Term.natRec (.const ∅) (Term.finInsert (Term.natPair (.ofDef (.var 0)) (Term.app1 hφ
        (Term.natPair (.ofDef (.var 0)) (Term.code (.ofDef (.var 1)))))) (.ofDef (.var 1)))
        (.ofDef (.var 0))
    exact Term.app1 hφ (Term.natPair (.ofDef (.var 0)) (Term.code h2))
  have hκt {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M a) :
      FilterMiller.Term M (fun ρ ↦ κ (a ρ)) := Term.app1 hκ ha
  let H := ZFSet.sep (fun p ↦ ∃ m₀, ∀ m, m₀ ≤ m → C p (κ m)) poset.P
  have hH : H ∈ M := sep_mem_of_definable (by
    tvdef [mixed (Q := C) hC, hκt]) hPM
  have mH {p : ZFSet.{u}} : p ∈ H ↔ p ∈ poset.P ∧ ∃ m₀, ∀ m, m₀ ≤ m → C p (κ m) := ZFSet.mem_sep
  have hmeet : ∀ ξ ∈ 𝒟 ∪ ZFSet.prod poset.P poset.P, ∃ p ∈ H, DenseAt poset 𝒟 ξ p := by
    intro ξ hξ
    obtain ⟨i₀, hi₀⟩ := hφA ξ hξ
    obtain ⟨p, hp, m₀, hm⟩ := exists_eventually_mem (C := K) (A := D ξ) (wellFounded_wlt hhi)
      (k := κ) hS (j := i₀) fun m hm ↦ by
        obtain ⟨m', s, k, he, hk⟩ := hi₀ (Nat.pair m (code (S m)))
          (hm.trans (Nat.left_le_pair _ _))
        obtain ⟨he', hk'⟩ := Nat.pair_eq_pair.mp he
        obtain ⟨rfl, hc⟩ := Nat.pair_eq_pair.mp he'
        have hs : S m = s := by rw [← fs_code (S m), hc, fs_code]
        have hk' : κ m = k := hk'
        rw [hs, hk']
        exact hNx.mp hk
    exact ⟨p, mH.mpr ⟨hp.1, m₀, hm⟩, hp⟩
  have hup : ∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H := by
    intro p hp q hq hpq
    obtain ⟨-, m₀, hm⟩ := mH.mp hp
    exact mH.mpr ⟨hq, m₀, fun m h ↦ hCw p q _ (hm m h) hpq⟩
  have hcompat : ∀ p ∈ H, ∀ q ∈ H, poset.Compat p q := by
    intro p hp q hq
    obtain ⟨-, m₀, hm⟩ := mH.mp hp
    obtain ⟨-, m₁, hm'⟩ := mH.mp hq
    obtain ⟨r, hr, hb⟩ := hCc (κ (max m₀ m₁)) {p, q} (by
      intro x hx
      rcases Finset.mem_insert.mp hx with rfl | hx
      · exact hm _ (le_max_left _ _)
      · exact Finset.mem_singleton.mp hx ▸ hm' _ (le_max_right _ _))
    exact ⟨r, hr, hb p (by simp), hb q (by simp)⟩
  have hpair {p q : ZFSet.{u}} (hp : p ∈ poset.P) (hq : q ∈ poset.P) :
      ZFSet.pair p q ∈ 𝒟 ∪ ZFSet.prod poset.P poset.P :=
    ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩))
  refine ⟨H, hH, ZFSet.sep_subset, ?_, hup, fun p hp q hq ↦ ?_, fun E hE ↦ ?_⟩
  · obtain ⟨p, hp, -⟩ := hmeet _ (hpair poset.one_mem_P poset.one_mem_P)
    exact hup p hp _ poset.one_mem_P (poset.le_one p (mH.mp hp).1)
  · obtain ⟨r, hr, hrd⟩ := hmeet _ (hpair (mH.mp hp).1 (mH.mp hq).1)
    refine ⟨r, hr, ?_⟩
    rcases hrd.2.2 p (mH.mp hp).1 q (mH.mp hq).1 rfl with h | h | h
    · exact h
    · exact (h (hcompat r hr p hp)).elim
    · exact (h (hcompat r hr q hq)).elim
  · obtain ⟨p, hp, hpd⟩ := hmeet E (ZFSet.mem_union.mpr (.inl hE))
    obtain ⟨d, hd, hpd⟩ := hpd.2.1 hE
    exact ⟨d, hup p hp d hpd.mem_right hpd, hd⟩

/-- In every transitive model of ZFC, Martin's axiom at `ℵ₁` is equivalent to the small precaliber
principle. -/
theorem martinAxiomAleph1In_iff_smallPrecaliberIn : MartinAxiomAleph1In M ↔ SmallPrecaliberIn M :=
  ⟨smallPrecaliberIn_of_martinAxiomAleph1In, fun h ↦
    martinAxiomAleph1In_of_not_existsCccComplexIn (not_existsCccComplexIn_of_smallPrecaliberIn h)⟩

/-- In every transitive model of ZFC, Martin's axiom at `ℵ₁` holds if and only if there is no ccc
complex. -/
theorem martinAxiomAleph1In_iff_not_existsCccComplexIn :
    MartinAxiomAleph1In M ↔ ¬ ExistsCccComplexIn M :=
  ⟨fun h ↦ not_existsCccComplexIn_of_smallPrecaliberIn (smallPrecaliberIn_of_martinAxiomAleph1In h),
    martinAxiomAleph1In_of_not_existsCccComplexIn⟩

/-- A transitive model of ZFC in which Martin's axiom at `ℵ₁` fails contains a ccc complex. -/
theorem existsCccComplexIn_of_not_martinAxiomAleph1In (h : ¬ MartinAxiomAleph1In M) :
    ExistsCccComplexIn M :=
  not_not.mp fun hC ↦ h (martinAxiomAleph1In_of_not_existsCccComplexIn hC)

end TopologyByExample.CccPrecaliber
