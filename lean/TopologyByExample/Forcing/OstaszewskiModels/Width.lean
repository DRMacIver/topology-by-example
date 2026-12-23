/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.OstaszewskiModels.Ground
import Mathlib.Order.Lattice.Nat
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Sets of finite width in a tree order

Let `S` be a relation on `ω₁`. A set has width `k` if it has at most `k` pairwise incomparable
elements. Finite unions and limits of sets of finite width have finite width. If `S` is a tree order
without uncountable chains, then every set of finite width is bounded.

We also show that for an unbounded family of finite sets of bounded size there is a finite set `y`
such that an unbounded subfamily consists of supersets of `y` whose other elements tend to `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel CanjarIteration

/-- Comparable elements. -/
@[expose] def Comp (S x y : ZFSet.{u}) : Prop := x = y ∨ ZFSet.pair x y ∈ S ∨ ZFSet.pair y x ∈ S

/-- The set `y` has at most `k` elements. The set `E` consists of the finite sets of pairs. -/
@[expose] def Fits (E k y : ZFSet.{u}) : Prop :=
  ∃ f ∈ E, (∀ x ∈ y, ∃ i ∈ k, ZFSet.pair i x ∈ f) ∧
    ∀ i ∈ k, ∀ x ∈ y, ∀ x' ∈ y, ZFSet.pair i x ∈ f → ZFSet.pair i x' ∈ f → x = x'

/-- The set `U` has at most `k` pairwise incomparable elements. -/
@[expose] def Width (E Φ S k U : ZFSet.{u}) : Prop :=
  ∀ y ∈ Φ, y ⊆ U → (∀ x ∈ y, ∀ x' ∈ y, Comp S x x' → x = x') → Fits E k y

/-- In the model `N` the relation `S` is a tree order on `W` with bounded chains. -/
structure IsTree (N : Set ZFSet.{u}) (W S : ZFSet.{u}) : Prop where
  /-- The set of predecessors is bounded. -/
  bdd : ∀ η ∈ W, ∃ β ∈ W, ∀ ξ ∈ W, ZFSet.pair ξ η ∈ S → ξ ∈ β
  /-- Any two predecessors are comparable. -/
  conn : ∀ ξ ∈ W, ∀ ξ' ∈ W, ∀ η ∈ W, ZFSet.pair ξ η ∈ S → ZFSet.pair ξ' η ∈ S → Comp S ξ ξ'
  /-- Chains are bounded. -/
  chain : ∀ C ∈ N, C ⊆ W → (∀ x ∈ C, ∀ y ∈ C, Comp S x y) → ∃ β ∈ W, C ⊆ β

variable {W E Φ S U V y : ZFSet.{u}}

theorem fits_iff (hE : IsFins (ZFSet.prod ZFSet.omega W) E) {k : ℕ} (hy : y ⊆ W)
    (hyf : {x | x ∈ y}.Finite) : Fits E (zfNat.{u} k) y ↔ {x | x ∈ y}.encard ≤ k := by
  constructor
  · rintro ⟨f, -, h₁, h₂⟩
    have h₁ (x : ZFSet.{u}) (hx : x ∈ y) : ∃ i < k, ZFSet.pair (zfNat.{u} i) x ∈ f := by
      obtain ⟨i, hi, h⟩ := h₁ x hx
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi)
      exact ⟨i, zfNat_mem_iff.mp hi, h⟩
    choose! g hg hgf using h₁
    have h := Set.encard_le_encard_of_injOn (s := {x | x ∈ y}) (t := (Finset.range k : Set ℕ))
      (f := g) (fun x hx ↦ by simpa using hg x hx) fun x hx x' hx' he ↦
        h₂ _ (zfNat_mem_iff.mpr (hg x hx)) x hx x' hx' (hgf x hx) (he ▸ hgf x' hx')
    rwa [Set.encard_coe_eq_coe_finsetCard, Finset.card_range] at h
  · intro h
    obtain ⟨g, hg, hgi⟩ : ∃ g : ZFSet.{u} → ℕ, (∀ x ∈ y, g x < k) ∧
        Set.InjOn g {x | x ∈ y} := by
      obtain ⟨g, hg, hgi⟩ := hyf.exists_injOn_of_encard_le (t := (Finset.range k : Set ℕ))
        (by rwa [Set.encard_coe_eq_coe_finsetCard, Finset.card_range])
      exact ⟨g, fun x hx ↦ by simpa using hg hx, hgi⟩
    obtain ⟨f, hf, hfm⟩ := hE.exists_eq (S := (fun x ↦ ZFSet.pair (zfNat.{u} (g x)) x) ''
      {x | x ∈ y}) (hyf.image _) (by
        rintro _ ⟨x, hx, rfl⟩
        exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hy hx⟩)
    refine ⟨f, hf, fun x hx ↦ ⟨_, zfNat_mem_iff.mpr (hg x hx), (hfm _).mpr ⟨x, hx, rfl⟩⟩,
      fun i _ x hx x' hx' h₁ h₂ ↦ ?_⟩
    obtain ⟨z, hz, h₁⟩ := (hfm _).mp h₁
    obtain ⟨z', hz', h₂⟩ := (hfm _).mp h₂
    obtain ⟨h₃, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨h₄, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact hgi hz hz' (zfNat_injective (h₃.trans h₄.symm))

theorem width_iff (hE : IsFins (ZFSet.prod ZFSet.omega W) E) (hΦ : IsFins W Φ) {k : ℕ}
    (hU : U ⊆ W) : Width E Φ S (zfNat.{u} k) U ↔ ∀ Y : Set ZFSet.{u}, (∀ x ∈ Y, x ∈ U) →
      (∀ x ∈ Y, ∀ x' ∈ Y, Comp S x x' → x = x') → Y.encard ≤ k := by
  constructor
  · intro h Y hY hYf
    by_contra! hlt
    obtain ⟨Z, hZ, hZk⟩ := Set.exists_subset_encard_eq (s := Y) (k := k + 1)
      (Order.add_one_le_of_lt hlt)
    have hZf : Z.Finite := Set.finite_of_encard_eq_coe (k := k + 1) (by exact_mod_cast hZk)
    obtain ⟨y, hy, hyZ⟩ := hΦ.exists_eq hZf fun x hx ↦ hU (hY x (hZ hx))
    have he : {x | x ∈ y} = Z := Set.ext hyZ
    have := (fits_iff hE ((hΦ y).mp hy).1 ((hΦ y).mp hy).2).mp (h y hy
      (fun x hx ↦ hY x (hZ ((hyZ x).mp hx)))
      fun x hx x' hx' ↦ hYf x (hZ ((hyZ x).mp hx)) x' (hZ ((hyZ x').mp hx')))
    rw [he, hZk] at this
    exact absurd (by exact_mod_cast this : k + 1 ≤ k) (by omega)
  · intro h y hy hyU hyf
    exact (fits_iff hE ((hΦ y).mp hy).1 ((hΦ y).mp hy).2).mpr (h _ (fun x hx ↦ hyU hx) hyf)

theorem Width.mono (h : ∀ x ∈ U, x ∈ V) {k : ZFSet.{u}} (hV : Width E Φ S k V) :
    Width E Φ S k U := fun y hy hyU ↦ hV y hy fun x hx ↦ h x (hyU hx)

theorem Width.union (hE : IsFins (ZFSet.prod ZFSet.omega W) E) (hΦ : IsFins W Φ)
    (hU : U ⊆ W) (hV : V ⊆ W) {k l : ℕ} (h : Width E Φ S (zfNat.{u} k) U)
    (h' : Width E Φ S (zfNat.{u} l) V) : Width E Φ S (zfNat.{u} (k + l)) (U ∪ V) := by
  rw [width_iff hE hΦ hU] at h
  rw [width_iff hE hΦ hV] at h'
  rw [width_iff hE hΦ fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hU ·) (hV ·)]
  intro Y hY hYf
  have he : Y ⊆ {x | x ∈ Y ∧ x ∈ U} ∪ {x | x ∈ Y ∧ x ∈ V} := fun x hx ↦
    (ZFSet.mem_union.mp (hY x hx)).imp (⟨hx, ·⟩) (⟨hx, ·⟩)
  calc Y.encard ≤ _ := Set.encard_le_encard he
    _ ≤ _ := Set.encard_union_le _ _
    _ ≤ (k : ℕ∞) + l := add_le_add
      (h _ (fun _ h ↦ h.2) fun x hx x' hx' ↦ hYf x hx.1 x' hx'.1)
      (h' _ (fun _ h ↦ h.2) fun x hx x' hx' ↦ hYf x hx.1 x' hx'.1)
    _ = _ := by push_cast; rfl

/-- A limit of sets of width `k` has width `k`. -/
theorem Width.of_limit {k : ZFSet.{u}} (hU : ∀ y ∈ Φ, y ⊆ U → ∃ V, y ⊆ V ∧ Width E Φ S k V) :
    Width E Φ S k U := fun y hy hyU hyf ↦
  let ⟨_, hyV, hV⟩ := hU y hy hyU
  hV y hy hyV hyf

/-- A chain has width `1`. -/
theorem Width.of_chain (hE : IsFins (ZFSet.prod ZFSet.omega W) E) (hΦ : IsFins W Φ)
    (hU : U ⊆ W) (h : ∀ x ∈ U, ∀ x' ∈ U, Comp S x x') : Width E Φ S (zfNat.{u} 1) U := by
  rw [width_iff hE hΦ hU]
  intro Y hY hYf
  exact_mod_cast Set.encard_le_one_iff.mpr fun x x' hx hx' ↦
    hYf x hx x' hx' (h x (hY x hx) x' (hY x' hx'))

theorem Width.empty (hE : IsFins (ZFSet.prod ZFSet.omega W) E) (hΦ : IsFins W Φ) :
    Width E Φ S (zfNat.{u} 0) (∅ : ZFSet.{u}) := by
  rw [width_iff hE hΦ (ZFSet.empty_subset _)]
  intro Y hY _
  obtain rfl : Y = ∅ := Set.eq_empty_of_forall_notMem fun x hx ↦ ZFSet.notMem_empty _ (hY x hx)
  simp

/-- The numbers for which a set has this width can be increased. -/
theorem Width.le (hE : IsFins (ZFSet.prod ZFSet.omega W) E) (hΦ : IsFins W Φ) (hU : U ⊆ W)
    {k l : ℕ} (hkl : k ≤ l) (h : Width E Φ S (zfNat.{u} k) U) :
    Width E Φ S (zfNat.{u} l) U := by
  rw [width_iff hE hΦ hU] at h ⊢
  exact fun Y hY hYf ↦ (h Y hY hYf).trans (by exact_mod_cast hkl)

variable {N : Set ZFSet.{u}} [TransitiveModel N]

omit [TransitiveModel N] in
theorem mem_of_subset {a b c : ZFSet.{u}} (hW : ZFSet.IsOrdinal W) (ha : a ∈ W)
    (hc : c ∈ W) (hab : a ⊆ b) (hbc : b ∈ c) : a ∈ c := by
  rcases (hW.mem ha).mem_trichotomous (hW.mem hc) with h | rfl | h
  exacts [h, (ZFSet.mem_irrefl _ (hab hbc)).elim, (ZFSet.mem_asymm hbc (hab h)).elim]

/-- Sets of finite width are bounded. -/
theorem IsTree.exists_bound (hS : S ∈ N) (h : IsTree N (aleph1In N) S)
    (hE : IsFins (ZFSet.prod ZFSet.omega (aleph1In N)) E) (hΦ : IsFins (aleph1In N) Φ) (k : ℕ) :
    ∀ U ∈ N, U ⊆ aleph1In N → Width E Φ S (zfNat.{u} k) U → ∃ β ∈ aleph1In N, U ⊆ β := by
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hsucc {a : ZFSet.{u}} (ha : a ∈ aleph1In N) : ∃ b ∈ aleph1In N, a ⊆ b ∧ a ∈ b := by
    obtain ⟨b, hb, h⟩ := exists_bound_of_isCountableIn_aleph1 (A := ({a} : ZFSet.{u}))
      (singleton_mem (trans hW ha)) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ha)
      (isCountableIn_singleton (trans hW ha))
    have := h a (ZFSet.mem_singleton.mpr rfl)
    exact ⟨b, hb, (hWo.mem hb).isTransitive _ this, this⟩
  have hmax {a b : ZFSet.{u}} (ha : a ∈ aleph1In N) (hb : b ∈ aleph1In N) :
      ∃ c ∈ aleph1In N, a ⊆ c ∧ b ⊆ c := by
    rcases (hWo.mem ha).mem_trichotomous (hWo.mem hb) with h | rfl | h
    exacts [⟨b, hb, (hWo.mem hb).isTransitive _ h, fun _ h ↦ h⟩, ⟨a, ha, fun _ h ↦ h, fun _ h ↦ h⟩,
      ⟨a, ha, fun _ h ↦ h, (hWo.mem ha).isTransitive _ h⟩]
  induction k with
  | zero =>
    intro U _ hUW hw
    refine ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun x hx ↦ ?_⟩
    have := (width_iff hE hΦ hUW).mp hw {x} (by rintro _ rfl; exact hx) (by
      rintro _ rfl _ rfl _; rfl)
    simp at this
  | succ k ih =>
    intro U hU hUW hw
    by_cases hx : ∃ x ∈ U, ∀ β ∈ aleph1In N, ∃ y ∈ U, β ∈ y ∧ ¬ Comp S x y
    · obtain ⟨x, hx, hxu⟩ := hx
      have hxN := trans hU hx
      have hV : ZFSet.sep (fun y ↦ ¬ Comp S x y) U ∈ N := by
        refine sep_mem' hU ?_
        unfold Comp
        definable_terms
      obtain ⟨β, hβ, h'⟩ := ih _ hV (ZFSet.sep_subset.trans hUW) (by
        rw [width_iff hE hΦ hUW] at hw
        rw [width_iff hE hΦ (ZFSet.sep_subset.trans hUW)]
        intro Y hY hYf
        have hxY : x ∉ Y := fun h ↦ (ZFSet.mem_sep.mp (hY x h)).2 (.inl rfl)
        have := hw (insert x Y) (by
          rintro y (rfl | hy)
          exacts [hx, ZFSet.sep_subset (hY y hy)]) (by
          have hc {y : ZFSet.{u}} (hy : y ∈ Y) : ¬ Comp S x y := (ZFSet.mem_sep.mp (hY y hy)).2
          rintro y (rfl | hy) y' (rfl | hy') hcy
          exacts [rfl, (hc hy' hcy).elim, (hc hy (hcy.imp Eq.symm Or.symm)).elim,
            hYf y hy y' hy' hcy])
        rw [Set.encard_insert_of_notMem hxY] at this
        push_cast at this
        exact (ENat.add_le_add_iff_right (by simp)).mp this)
      obtain ⟨y, hy, hβy, hc⟩ := hxu β hβ
      have hyβ := h' (ZFSet.mem_sep.mpr ⟨hy, hc⟩)
      exact (ZFSet.mem_asymm hβy hyβ).elim
    · push Not at hx
      by_contra hu
      push Not at hu
      have hub (β : ZFSet.{u}) (hβ : β ∈ aleph1In N) : ∃ y ∈ U, β ∈ y := by
        obtain ⟨c, hc, h1, h2⟩ := hsucc hβ
        obtain ⟨y, hy, hyc⟩ := Set.not_subset.mp fun h' ↦ hu c hc fun y hy ↦ h' hy
        refine ⟨y, hy, ?_⟩
        rcases (hWo.mem (hUW hy)).mem_trichotomous (hWo.mem hc) with h | rfl | h
        exacts [(hyc h).elim, h2, (hWo.mem (hUW hy)).isTransitive.mem_trans h2 h]
      -- every element of `U` is below almost all elements
      have hev {x : ZFSet.{u}} (hxU : x ∈ U) : ∃ β ∈ aleph1In N, ∀ y ∈ U, β ∈ y →
          ZFSet.pair x y ∈ S := by
        obtain ⟨β, hβ, h₁⟩ := hx x hxU
        obtain ⟨γ, hγ, h₂⟩ := h.bdd x (hUW hxU)
        obtain ⟨c, hc, h₃, h₄⟩ := hmax hβ hγ
        obtain ⟨c', hc', h₅, h₆⟩ := hmax hc (hUW hxU)
        obtain ⟨d, hd, h₇, h₈⟩ := hsucc hc'
        refine ⟨d, hd, fun y hy hdy ↦ ?_⟩
        have hyo := (hWo.mem (hUW hy)).isTransitive
        have hcy : c' ∈ y := hyo.mem_trans h₈ hdy
        have hlt {b : ZFSet.{u}} (hb : b ∈ aleph1In N) (hbc : b ⊆ c') : b ∈ y :=
          mem_of_subset hWo hb (hUW hy) hbc hcy
        rcases h₁ y hy (hlt hβ (h₃.trans h₅)) with rfl | h' | h'
        · exact (ZFSet.mem_irrefl _ (h₆ hcy)).elim
        · exact h'
        · exact (ZFSet.mem_asymm (hlt hγ (h₄.trans h₅)) (h₂ y (hUW hy) h')).elim
      obtain ⟨β, hβ, h'⟩ := h.chain U hU hUW fun x hx x' hx' ↦ by
        obtain ⟨β, hβ, h₁⟩ := hev hx
        obtain ⟨γ, hγ, h₂⟩ := hev hx'
        obtain ⟨c, hc, h₃, h₄⟩ := hmax hβ hγ
        obtain ⟨d, hd, h₅, h₆⟩ := hsucc hc
        obtain ⟨y, hy, hdy⟩ := hub d hd
        have hlt {b : ZFSet.{u}} (hb : b ∈ aleph1In N) (hbc : b ⊆ c) : b ∈ y :=
          mem_of_subset hWo hb (hUW hy) hbc ((hWo.mem (hUW hy)).isTransitive.mem_trans h₆ hdy)
        exact h.conn x (hUW hx) x' (hUW hx') y (hUW hy) (h₁ y hy (hlt hβ h₃)) (h₂ y hy (hlt hγ h₄))
      obtain ⟨y, hy, hβy⟩ := hub β hβ
      exact ZFSet.mem_asymm hβy (h' hy)

/-- An unbounded family of finite sets of bounded size, given by the rows of `A`, has an unbounded
subfamily which consists of supersets of a finite set `y`, such that each countable set meets
`row \ y` only for a bounded set of indices. -/
theorem exists_root {A J : ZFSet.{u}} (hA : A ∈ N) (hJ : J ∈ N) (hJW : J ⊆ aleph1In N)
    (hu : ∀ β ∈ aleph1In N, ∃ ζ ∈ J, β ∈ ζ) (hΦ : IsFins (aleph1In N) Φ) (hΦN : Φ ∈ N)
    (hrow : ∀ ζ ∈ J, ∃ y ∈ Φ, ∀ x ∈ aleph1In N, ZFSet.pair ζ x ∈ A → x ∈ y) :
    ∃ J' ∈ N, J' ⊆ J ∧ (∀ β ∈ aleph1In N, ∃ ζ ∈ J', β ∈ ζ) ∧ ∃ y ∈ Φ,
      (∀ ζ ∈ J', ∀ x ∈ y, ZFSet.pair ζ x ∈ A) ∧
      ∀ β ∈ aleph1In N, ∃ γ ∈ aleph1In N, ∀ ζ ∈ J', γ ∈ ζ → ∀ x ∈ β, ZFSet.pair ζ x ∈ A →
        x ∈ y := by
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hwW := prod_mem hw hW
  let E := b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N))
  have hEN : E ∈ N := b3FinSubsetsIn_mem hwW
  have hE : IsFins (ZFSet.prod ZFSet.omega (aleph1In N)) E := isFins_b3FinSubsetsIn hwW
  -- the size of the rows can be fixed
  let R (n ζ : ZFSet.{u}) := ∃ y ∈ Φ, (∀ x ∈ aleph1In N, ZFSet.pair ζ x ∈ A → x ∈ y) ∧ Fits E n y
  have hR : Definable2 N R := by
    unfold Definable2 R Fits
    definable_terms
  obtain ⟨n, hn, hnu⟩ := exists_unbounded_piece hw isCountableIn_omega hJ hR hu hJW fun ζ hζ ↦ by
    obtain ⟨y, hy, h⟩ := hrow ζ hζ
    obtain ⟨hyW, hyf⟩ := (hΦ y).mp hy
    obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp hyf.encard_lt_top.ne
    exact ⟨_, zfNat_mem_omega n, y, hy, h, (fits_iff hE hyW hyf).mpr hn.ge⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  let Big (y : ZFSet.{u}) := ∀ β ∈ aleph1In N, ∃ ζ ∈ J, R (zfNat n) ζ ∧ β ∈ ζ ∧
    ∀ x ∈ y, ZFSet.pair ζ x ∈ A
  have h0 : Big ∅ := fun β hβ ↦
    have ⟨ζ, hζ, h, hβζ⟩ := hnu β hβ
    ⟨ζ, hζ, h, hβζ, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  have hsz {y : ZFSet.{u}} (hy : y ∈ Φ) (hb : Big y) : {x | x ∈ y}.ncard ≤ n := by
    obtain ⟨ζ, -, ⟨z, hz, hzr, hf⟩, -, h⟩ := hb ∅ (omega_subset_aleph1In ZFSet.omega_zero)
    obtain ⟨hzW, hzf⟩ := (hΦ z).mp hz
    have hyz : {x | x ∈ y} ⊆ {x | x ∈ z} := fun x hx ↦ hzr x (((hΦ y).mp hy).1 hx) (h x hx)
    have h1 := (Set.encard_le_encard hyz).trans ((fits_iff hE hzW hzf).mp hf)
    rw [← ((hΦ y).mp hy).2.cast_ncard_eq] at h1
    exact_mod_cast h1
  have h0Φ : ∅ ∈ Φ := (hΦ ∅).mpr ⟨ZFSet.empty_subset _, by simp⟩
  -- choose a largest set
  obtain ⟨y, ⟨hy, hyb⟩, hmax⟩ : ∃ y, (y ∈ Φ ∧ Big y) ∧ ∀ z, z ∈ Φ ∧ Big z →
      {x | x ∈ z}.ncard ≤ {x | x ∈ y}.ncard := by
    let P : Set ℕ := {m | ∃ y, (y ∈ Φ ∧ Big y) ∧ {x | x ∈ y}.ncard = m}
    have hP : BddAbove P := ⟨n, by rintro _ ⟨y, h, rfl⟩; exact hsz h.1 h.2⟩
    obtain ⟨y, hy, he⟩ : sSup P ∈ P := Nat.sSup_mem ⟨_, ∅, ⟨h0Φ, h0⟩, rfl⟩ hP
    exact ⟨y, hy, fun z hz ↦ he ▸ le_csSup hP ⟨z, hz, rfl⟩⟩
  have hyN := trans hΦN hy
  have hnN : zfNat.{u} n ∈ N := trans hw hn
  let J' := ZFSet.sep (fun ζ ↦ R (zfNat n) ζ ∧ ∀ x ∈ y, ZFSet.pair ζ x ∈ A) J
  have hJ' : J' ∈ N := by
    refine sep_mem' hJ ?_
    unfold R Fits
    definable_terms
  refine ⟨J', hJ', ZFSet.sep_subset, fun β hβ ↦ ?_, y, hy, fun ζ hζ ↦ (ZFSet.mem_sep.mp hζ).2.2,
    fun β hβ ↦ ?_⟩
  · obtain ⟨ζ, hζ, h, hβζ, h'⟩ := hyb β hβ
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, h, h'⟩, hβζ⟩
  by_contra! hno
  have hβN := trans hW hβ
  let J₁ := ZFSet.sep (fun ζ ↦ ∃ x ∈ β, x ∉ y ∧ ZFSet.pair ζ x ∈ A) J'
  have hJ₁ : J₁ ∈ N := by
    refine sep_mem' hJ' ?_
    definable_terms
  have hR' : Definable2 N (fun x ζ ↦ x ∉ y ∧ ZFSet.pair ζ x ∈ A) := by
    unfold Definable2
    definable_terms
  obtain ⟨x, hx, hxu⟩ := exists_unbounded_piece hβN (isCountableIn_of_mem_aleph1In hβ) hJ₁ hR'
    (fun γ hγ ↦ by
      obtain ⟨ζ, hζ, hγζ, x, hx, h1, h2⟩ := hno γ hγ
      exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, x, hx, h2, h1⟩, hγζ⟩)
    (fun _ h ↦ hJW (ZFSet.sep_subset (ZFSet.sep_subset h))) fun ζ hζ ↦ (ZFSet.mem_sep.mp hζ).2
  obtain ⟨hyW, hyf⟩ := (hΦ y).mp hy
  have hxW := hWo.isTransitive _ hβ hx
  have hxy : x ∉ y := by
    obtain ⟨ζ, -, h, -⟩ := hxu ∅ (omega_subset_aleph1In ZFSet.omega_zero)
    exact h.1
  obtain ⟨z, hz, hzm⟩ := hΦ.exists_eq (S := insert x {a | a ∈ y}) (hyf.insert x) (by
    rintro a (rfl | ha)
    exacts [hxW, hyW ha])
  have := hmax z ⟨hz, fun γ hγ ↦ by
    obtain ⟨ζ, hζ, h, hγζ⟩ := hxu γ hγ
    obtain ⟨hζJ, h₁, h₂⟩ := ZFSet.mem_sep.mp (ZFSet.sep_subset hζ)
    refine ⟨ζ, hζJ, h₁, hγζ, fun a ha ↦ ?_⟩
    rcases (hzm a).mp ha with rfl | ha
    exacts [h.2, h₂ a ha]⟩
  have hc : {a | a ∈ z}.ncard = {a | a ∈ y}.ncard + 1 :=
    (congrArg Set.ncard (Set.ext hzm)).trans (Set.ncard_insert_of_notMem hxy hyf)
  omega

end TopologyByExample.Forcing.Runs
