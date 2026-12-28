/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Names.Check
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Submodels.HTheta
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Sets hereditarily of size at most `ℵ₁`

Under the generalised continuum hypothesis there are only `ℵ₂` sets hereditarily of size at most
`ℵ₁`, and a function on `ω₂` takes each of them as value arbitrarily late.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

/-- The sets hereditarily of size at most `ℵ₁`. -/
noncomputable abbrev Small (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  heredCardLtIn V (aleph2In V)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The small sets form a set of the model. -/
theorem small_mem : Small V ∈ V := heredCardLtIn_mem aleph2In_mem

/-- The cardinal `ω₂` is regular in the model. -/
theorem aleph2_regular : IsRegularCardinalIn V (aleph2In V) :=
  (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)).1

/-- The set of natural numbers is a member of `ω₂`. -/
theorem omega_mem_aleph2 : ZFSet.omega.{u} ∈ aleph2In V :=
  isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In

/-- A set of at most `ℵ₁` small sets is small. -/
theorem small_of_subset {a : ZFSet.{u}} (ha : a ∈ V) (hs : a ⊆ Small V)
    (hc : HasInjectionIn V a (aleph1In V)) : a ∈ Small V :=
  mem_heredCardLtIn_of_subset aleph2In_mem aleph2_regular omega_mem_aleph2 ha hs
    ⟨_, aleph1In_mem_aleph2In, hc⟩

/-- Ordered pairs of small sets are small. -/
theorem small_pair {a b : ZFSet.{u}} (ha : a ∈ Small V) (hb : b ∈ Small V) :
    ZFSet.pair a b ∈ Small V :=
  pair_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 ha hb

/-- The empty set is small. -/
theorem small_empty : (∅ : ZFSet.{u}) ∈ Small V :=
  empty_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In omega_mem_aleph2

/-- Members of small sets are small. -/
theorem small_trans {a b : ZFSet.{u}} (hb : b ∈ Small V) (ha : a ∈ b) : a ∈ Small V :=
  heredCardLtIn_isTransitive aleph2In_mem isCardinalIn_aleph2In _ hb ha

/-- Small sets have at most `ℵ₁` elements. -/
theorem small_size {x : ZFSet.{u}} (hx : x ∈ Small V) :
    ∃ e ∈ V, IsInjection (tc x) (aleph1In V) e := by
  obtain ⟨hxV, κ, hκ, hi⟩ := (mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In).mp hx
  obtain ⟨g, hg, hgi⟩ := hi
  have h2 := aleph2In_mem (M := V)
  have hκ1 : HasInjectionIn V κ (aleph1In V) := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hκ
  exact hasInjectionIn_trans (tc_mem hxV) (trans h2 hκ) aleph1In_mem ⟨g, hg, hgi⟩ hκ1

/-- The pair `a` codes the set `x` by means of a map `e` on its transitive closure. -/
def Code (V : Set ZFSet.{u}) [TransitiveModel V] (x a : ZFSet.{u}) : Prop :=
  ∃ e ∈ V, IsInjection (tc x) (aleph1In V) e ∧ ∃ r ∈ V, ∃ m ∈ V, a = ZFSet.pair r m ∧
    (∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ZFSet.pair ξ η ∈ r ↔
      ∃ y ∈ tc x, ∃ z ∈ y, ZFSet.pair z ξ ∈ e ∧ ZFSet.pair y η ∈ e) ∧
    ∀ ξ ∈ aleph1In V, ξ ∈ m ↔ ∃ y ∈ x, ZFSet.pair y ξ ∈ e

theorem Code.subset {x x' a : ZFSet.{u}} (h : Code V x a) (h' : Code V x' a) :
    x ⊆ x' := by
  obtain ⟨e, he, hei, r, hr, m, hm, rfl, hr₁, hm₁⟩ := h
  obtain ⟨e', he', hei', r', hr', m', hm', heq, hr₂, hm₂⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  have key : ∀ y : ZFSet.{u}, ∀ y' ξ, ZFSet.pair y ξ ∈ e → ZFSet.pair y' ξ ∈ e' → y = y' := by
    intro y
    induction y using ZFSet.inductionOn with
    | h y ih =>
      intro y' ξ hy hy'
      obtain ⟨hyt, hξ⟩ := ZFSet.pair_mem_prod.mp (hei.1.1 hy)
      obtain ⟨hyt', -⟩ := ZFSet.pair_mem_prod.mp (hei'.1.1 hy')
      ext z
      constructor
      · intro hz
        obtain ⟨ζ, hζ, -⟩ := hei.1.2 z (isTransitive_tc x _ hyt hz)
        have hζ1 := (ZFSet.pair_mem_prod.mp (hei.1.1 hζ)).2
        obtain ⟨w, -, z', hz', hze, hwe⟩ := (hr₂ ζ hζ1 ξ hξ).mp
          ((hr₁ ζ hζ1 ξ hξ).mpr ⟨y, hyt, z, hz, hζ, hy⟩)
        obtain rfl := hei'.2 _ (ZFSet.pair_mem_prod.mp (hei'.1.1 hwe)).1 _ hyt' _ hξ hwe hy'
        exact ih z hz z' ζ hζ hze ▸ hz'
      · intro hz
        obtain ⟨ζ, hζ, -⟩ := hei'.1.2 z (isTransitive_tc x' _ hyt' hz)
        have hζ1 := (ZFSet.pair_mem_prod.mp (hei'.1.1 hζ)).2
        obtain ⟨w, -, z', hz', hze, hwe⟩ := (hr₁ ζ hζ1 ξ hξ).mp
          ((hr₂ ζ hζ1 ξ hξ).mpr ⟨y', hyt', z, hz, hζ, hy'⟩)
        obtain rfl := hei.2 _ (ZFSet.pair_mem_prod.mp (hei.1.1 hwe)).1 _ hyt _ hξ hwe hy
        exact ih z' hz' z ζ hze hζ ▸ hz'
  intro y hy
  obtain ⟨ξ, hξ, -⟩ := hei.1.2 y (subset_tc x hy)
  have hξ1 := (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2
  obtain ⟨y', hy', h⟩ := (hm₂ ξ hξ1).mp ((hm₁ ξ hξ1).mpr ⟨y, hy, hξ⟩)
  exact key y y' ξ hξ h ▸ hy'

theorem definable_tc : Definable2 V fun y x ↦ y = tc x :=
  (definable2_tc.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

theorem definable_isInjection : Definable3 V IsInjection :=
  (Delta0Pred.isInjection trans nonempty 0 1 2).toDefinable

/-- Under the generalised continuum hypothesis there are at most `ℵ₂` small sets. -/
theorem small_card (hGCH : GCHIn V) : HasInjectionIn V (Small V) (aleph2In V) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := aleph2In_mem (M := V)
  have h11 := prod_mem h1 h1
  have htc := definable_tc (V := V)
  have htm : ∀ x ∈ V, tc x ∈ V := fun _ ↦ tc_mem
  have hinj := definable_isInjection (V := V)
  have hpow {X : ZFSet.{u}} (hX : X ∈ V) (h : HasInjectionIn V X (aleph1In V)) :
      HasInjectionIn V (powersetIn V X) (aleph2In V) :=
    hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH (powersetIn_mem hX) hX
      (hasInjectionIn_trans hX h1 h2 h (hasInjectionIn_of_subset h1
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))) (fun _ h ↦ h)
      fun A hA ↦ by
        obtain ⟨hAV, hAX⟩ := (mem_powersetIn hX).mp hA
        exact hasInjectionIn_trans hAV hX h1 (hasInjectionIn_of_subset hAV hAX) h
  have hA := powersetIn_mem h11
  have hB := powersetIn_mem h1
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (P := Code V) small_mem
    (prod_mem hA hB) (by unfold Code; zfdef [htc, htm, hinj]) (fun x hx ↦ by
      obtain ⟨e, he, hei⟩ := small_size hx
      have hxV := trans small_mem hx
      have htx := tc_mem hxV
      have hr : ZFSet.pairSep (fun ξ η ↦ ∃ y ∈ tc x, ∃ z ∈ y, ZFSet.pair z ξ ∈ e ∧
          ZFSet.pair y η ∈ e) (aleph1In V) (aleph1In V) ∈ V := pairSep_mem (by zfdef) h1 h1
      have hm : ZFSet.sep (fun ξ ↦ ∃ y ∈ x, ZFSet.pair y ξ ∈ e) (aleph1In V) ∈ V :=
        sep_mem_of_definable (by zfdef) h1
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn h11).mpr ⟨hr, ?_⟩,
        (mem_powersetIn h1).mpr ⟨hm, ZFSet.sep_subset⟩⟩, e, he, hei, _, hr, _, hm, rfl, ?_, ?_⟩
      · intro z hz
        obtain ⟨ξ, hξ, η, hη, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
      · intro ξ hξ η hη
        rw [ZFSet.mem_pairSep]
        constructor
        · rintro ⟨_, -, _, -, h, h'⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
          exact h'
        · exact fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩
      · exact fun ξ hξ ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩)
  have hi : HasInjectionIn V (Small V) (ZFSet.prod (powersetIn V
      (ZFSet.prod (aleph1In V) (aleph1In V))) (powersetIn V (aleph1In V))) := by
    refine ⟨F, hF, hFf, fun x hx x' hx' c hc h h' ↦ ?_⟩
    have hn := isFunction_of_isFunc hFf
    have hs := hFs x hx
    have hs' := hFs x' hx'
    rw [apply_eq_of_mem hn h] at hs
    rw [apply_eq_of_mem hn h'] at hs'
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ hs.subset hs' h, fun h ↦ hs'.subset hs h⟩
  refine hasInjectionIn_trans small_mem (prod_mem hA hB) h2 hi
    (hasInjectionIn_trans (prod_mem hA hB) (prod_mem h2 h2) h2
      (hasInjectionIn_prod_map hA hB h2 h2 (hpow h11 ?_) (hpow h1 ?_)) ?_)
  · exact hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  · exact hasInjectionIn_of_subset h1 fun _ h ↦ h
  · exact hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2)

/-- Bookkeeping: a function on `ω₂` which takes every small set as a value arbitrarily late. -/
theorem exists_book (hGCH : GCHIn V) : ∃ b ∈ V, ZFSet.IsFunc (aleph2In V) (Small V) b ∧
    ∀ x ∈ Small V, ∀ α ∈ aleph2In V, ∃ β ∈ aleph2In V, α ⊆ β ∧ ZFSet.pair β x ∈ b := by
  obtain ⟨b, hb, hbf, h⟩ := exists_cofinal_listing small_mem small_empty (small_card hGCH)
  refine ⟨b, hb, hbf, fun x hx α hα ↦ ?_⟩
  obtain ⟨β, hβ, hαβ, rfl⟩ := h x hx α hα
  exact ⟨β, hβ, (isOrdinal_aleph2In.mem hβ).isTransitive _ hαβ,
    pair_apply_mem (isFunction_of_isFunc hbf) (dom_eq_of_isFunc hbf ▸ hβ)⟩

/-- Canonical names for small sets are small. -/
theorem small_check {x : ZFSet.{u}} (hx : x ∈ Small V) : check ∅ x ∈ Small V := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    have hS := small_mem (V := V)
    have hxV := trans hS hx
    have hcV := check_mem (empty_mem V) hxV
    have htx := tc_mem hxV
    obtain ⟨e, he, hei⟩ := small_size hx
    have hck : Definable2 V fun y x ↦ y = check ∅ x :=
      ((definable2_check (M := V) (empty_mem V)).reindex (fun | 0 => 1 | _ => 0)).of_iff
        fun _ _ ↦ Iff.rfl
    have hcm : ∀ x ∈ V, check ∅ x ∈ V := fun _ ↦ check_mem (empty_mem V)
    refine small_of_subset hcV (fun z hz ↦ ?_) (hasInjectionIn_trans hcV hxV aleph1In_mem ?_
      (hasInjectionIn_trans hxV htx aleph1In_mem (hasInjectionIn_of_subset hxV (subset_tc x))
        ⟨e, he, hei⟩))
    · obtain ⟨y, hy, rfl⟩ := mem_check.mp hz
      exact small_pair (ih y hy (small_trans hx hy)) small_empty
    · obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
        (P := fun z y ↦ z = ZFSet.pair (check ∅ y) ∅) hcV hxV (by zfdef [hck, hcm])
        (fun z hz ↦ mem_check.mp hz)
      refine ⟨F, hF, hFf, fun z hz z' hz' c hc h h' ↦ ?_⟩
      have hn := isFunction_of_isFunc hFf
      rw [hFs z hz, hFs z' hz', apply_eq_of_mem hn h, apply_eq_of_mem hn h']

/-- The set of natural numbers is small. -/
theorem omega_small : ZFSet.omega.{u} ∈ Small V :=
  omega_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In omega_mem_aleph2

end TopologyByExample.Forcing.PartitionForcing
