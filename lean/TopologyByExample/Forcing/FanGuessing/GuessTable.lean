/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.AbsoluteValue.Basic
public import Mathlib.Data.Rat.Floor
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.FanGuessing.Internal
public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.HighSplitting.Select
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperPreservation.Localize

/-!
# A list of guesses

In a transitive model of CH there is a list, indexed by the countable ordinals, of all pairs which
consist of a function from the natural numbers into the pairs of natural numbers and of a set of
pairs `(n, z)` with `z ⊆ n`. We describe it by two sets of triples. If `t` is a function with values
in the index set, then composition gives the guesses in the form used in the internal principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel PartitionForcing Runs

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

/-- The finite subsets of the set of natural numbers. -/
@[expose] noncomputable def fins (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  b3FinSubsetsIn V ZFSet.omega

theorem fins_mem : fins V ∈ V := b3FinSubsetsIn_mem omega_mem

theorem hasInjectionIn_fins : HasInjectionIn V (fins V) ZFSet.omega :=
  b3_hasInjectionIn_finSubsetsIn omega_mem omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
    (hasInjectionIn_refl omega_mem)

/-- The members of a natural number form a finite set. -/
theorem finite_of_mem_omega {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : {x | x ∈ n}.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine ((Set.finite_lt_nat n).image zfNat).subset fun x hx ↦ ?_
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
  exact ⟨k, zfNat_mem_iff.mp hx, rfl⟩

/-- Each subset of a natural number is on the list of the finite sets. -/
theorem mem_fins {n z : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hz : z ⊆ n) : z ∈ fins V := by
  have hf : {x | x ∈ z}.Finite := (finite_of_mem_omega hn).subset fun _ h ↦ hz h
  obtain ⟨F, hF, h⟩ := CccPrecaliber.exists_finite_mem (M := V) omega_mem hf.toFinset fun x hx ↦
    isOrdinal_omega.isTransitive _ hn (hz (hf.mem_toFinset.mp hx))
  rwa [show z = F from ZFSet.ext fun x ↦ ((h x).trans hf.mem_toFinset).symm]

/-- The pairs `(n, z)` with `z ⊆ n`. -/
@[expose] noncomputable def cells (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep (fun n z ↦ z ⊆ n) ZFSet.omega (fins V)

theorem cells_mem : cells V ∈ V := pairSep_mem (by zfdef) omega_mem fins_mem

theorem pair_mem_cells {n z : ZFSet.{u}} : ZFSet.pair n z ∈ cells V ↔
    n ∈ ZFSet.omega ∧ z ⊆ n := by
  rw [cells, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, hn, _, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hn, h⟩
  · exact fun ⟨hn, h⟩ ↦ ⟨n, hn, z, mem_fins hn h, rfl, h⟩

theorem mem_cells {u : ZFSet.{u}} : u ∈ cells V ↔ ∃ n ∈ ZFSet.omega, ∃ z, z ⊆ n ∧
    u = ZFSet.pair n z := by
  constructor
  · intro hu
    obtain ⟨n, hn, z, -, rfl, h⟩ := ZFSet.mem_pairSep.mp hu
    exact ⟨n, hn, z, h, rfl⟩
  · rintro ⟨n, hn, z, h, rfl⟩
    exact pair_mem_cells.mpr ⟨hn, h⟩

/-- The sets `A` and `B` give the list of guesses. -/
structure IsGuessTable (V : Set ZFSet.{u}) [TransitiveModel V] (A B : ZFSet.{u}) : Prop where
  /-- The first set belongs to the model. -/
  left_mem : A ∈ V
  /-- The second set belongs to the model. -/
  right_mem : B ∈ V
  /-- Each index gives a function. -/
  value : ∀ ζ ∈ aleph1In V, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, ∃ r ∈ ZFSet.omega,
    Tr A ζ k (ZFSet.pair n r) ∧ ∀ p, Tr A ζ k p → p = ZFSet.pair n r
  /-- The members of the first set. -/
  left : ∀ u ∈ A, ∃ ζ ∈ aleph1In V, ∃ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, ∃ r ∈ ZFSet.omega,
    u = ZFSet.pair ζ (ZFSet.pair k (ZFSet.pair n r))
  /-- The members of the second set. -/
  right : ∀ u ∈ B, ∃ ζ ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ∃ z, z ⊆ n ∧
    u = ZFSet.pair ζ (ZFSet.pair n z)
  /-- Each guess of the model is on the list. -/
  all : ∀ s ∈ V, ZFSet.IsFunc ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega) s → ∀ v ∈ V,
    v ⊆ cells V → ∃ ζ ∈ aleph1In V, (∀ k p, Tr A ζ k p ↔ ZFSet.pair k p ∈ s) ∧
      ∀ n z, Tr B ζ n z ↔ ZFSet.pair n z ∈ v

/-- **The list exists under CH.** -/
theorem exists_guessTable (hCH : CHIn V) : ∃ A B, IsGuessTable V A B := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hww := prod_mem hw hw
  have hwww := prod_mem hw hww
  have hc := cells_mem (V := V)
  have hF := funsIn_mem hw hww
  have hC := powersetIn_mem hc
  have hwwi := hasInjectionIn_omega_prod_omega (M := V)
  have hwo : ZFSet.omega.{u} ⊆ aleph1In V := omega_subset_aleph1In
  have key {X : ZFSet.{u}} (hX : X ∈ V) (hi : HasInjectionIn V X ZFSet.omega) :
      HasInjectionIn V (powersetIn V X) (aleph1In V) :=
    hasInjectionIn_trans (powersetIn_mem hX) (powersetIn_mem hw) h1
      (hasInjectionIn_powersetIn_of_hasInjectionIn hX hw hi) hCH
  have hF1 : HasInjectionIn V (funsIn V ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph1In V) :=
    hasInjectionIn_trans hF (powersetIn_mem hwww) h1 (hasInjectionIn_of_subset hF fun f hf ↦ by
      obtain ⟨hf, hff⟩ := (mem_funsIn hw hww).mp hf
      exact (mem_powersetIn hwww).mpr ⟨hf, hff.1⟩) (key hwww (hasInjectionIn_trans hwww hww hw
        (hasInjectionIn_prod_map hw hww hw hw (hasInjectionIn_refl hw) hwwi) hwwi))
  have hC1 : HasInjectionIn V (powersetIn V (cells V)) (aleph1In V) := key hc
    (hasInjectionIn_trans hc (prod_mem hw fins_mem) hw (hasInjectionIn_of_subset hc fun u hu ↦ by
      obtain ⟨n, hn, z, hz, rfl⟩ := mem_cells.mp hu
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_fins hn hz⟩)
      (hasInjectionIn_trans (prod_mem hw fins_mem) hww hw (hasInjectionIn_prod_map hw fins_mem hw hw
        (hasInjectionIn_refl hw) hasInjectionIn_fins) hwwi))
  -- A constant function shows that the set of the guesses is not empty.
  obtain ⟨s₀, hs₀, hs₀f, -⟩ := Singular.select_rel hw hww (R := fun _ _ ↦ True) (by zfdef)
    fun _ _ ↦ ⟨ZFSet.pair ∅ ∅, ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩,
      trivial⟩
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hF hC) h1
    (ZFSet.pair_mem_prod.mpr ⟨(mem_funsIn hw hww).mpr ⟨hs₀, hs₀f⟩, (mem_powersetIn hc).mpr
      ⟨empty_mem V, fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩⟩)
    (hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In hwo hF hC hF1 hC1)
  let A := ZFSet.sep (fun u ↦ ∃ s ∈ funsIn V ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega),
    ∃ v ∈ powersetIn V (cells V), ∃ ζ ∈ aleph1In V, ∃ y ∈ s, u = ZFSet.pair ζ y ∧
      ZFSet.pair ζ (ZFSet.pair s v) ∈ g)
    (ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)))
  let B := ZFSet.sep (fun u ↦ ∃ s ∈ funsIn V ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega),
    ∃ v ∈ powersetIn V (cells V), ∃ ζ ∈ aleph1In V, ∃ y ∈ v, u = ZFSet.pair ζ y ∧
      ZFSet.pair ζ (ZFSet.pair s v) ∈ g) (ZFSet.prod (aleph1In V) (cells V))
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) (prod_mem h1 hwww)
  have hB : B ∈ V := sep_mem_of_definable (by zfdef) (prod_mem h1 hc)
  have hr {ζ s v : ZFSet.{u}} (h : ZFSet.pair ζ (ZFSet.pair s v) ∈ g) : ζ ∈ aleph1In V ∧
      (s ∈ V ∧ ZFSet.IsFunc ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega) s) ∧
        v ∈ V ∧ v ⊆ cells V := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hgf.1 h)
    obtain ⟨h2, h3⟩ := ZFSet.pair_mem_prod.mp h2
    exact ⟨h1, (mem_funsIn hw hww).mp h2, (mem_powersetIn hc).mp h3⟩
  have hAi {ζ s v : ZFSet.{u}} (h : ZFSet.pair ζ (ZFSet.pair s v) ∈ g) (k p : ZFSet.{u}) :
      Tr A ζ k p ↔ ZFSet.pair k p ∈ s := by
    obtain ⟨h1, h2, h3⟩ := hr h
    constructor
    · intro h'
      obtain ⟨-, s', -, v', -, ζ', -, y, hy, he, h'⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [(ZFSet.pair_inj.mp ((hgf.2 ζ h1).unique h h')).1]
    · exact fun h' ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2.2.1 h'⟩, s,
        (mem_funsIn hw hww).mpr h2, v, (mem_powersetIn hc).mpr h3, ζ, h1, _, h', rfl, h⟩
  have hBi {ζ s v : ZFSet.{u}} (h : ZFSet.pair ζ (ZFSet.pair s v) ∈ g) (k p : ZFSet.{u}) :
      Tr B ζ k p ↔ ZFSet.pair k p ∈ v := by
    obtain ⟨h1, h2, h3⟩ := hr h
    constructor
    · intro h'
      obtain ⟨-, s', -, v', -, ζ', -, y, hy, he, h'⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [(ZFSet.pair_inj.mp ((hgf.2 ζ h1).unique h h')).2]
    · exact fun h' ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h3.2 h'⟩, s,
        (mem_funsIn hw hww).mpr h2, v, (mem_powersetIn hc).mpr h3, ζ, h1, _, h', rfl, h⟩
  refine ⟨A, B, hA, hB, fun ζ hζ k hk ↦ ?_, fun u hu ↦ ?_, fun u hu ↦ ?_,
    fun s hs hsf v hv hvc ↦ ?_⟩
  · obtain ⟨y, hy, -⟩ := hgf.2 ζ hζ
    obtain ⟨s, -, v, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hgf.1 hy)).2
    obtain ⟨-, ⟨-, hsf⟩, -⟩ := hr hy
    obtain ⟨p, hp, hu⟩ := hsf.2 k hk
    obtain ⟨n, hn, r, hr', rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hsf.1 hp)).2
    exact ⟨n, hn, r, hr', (hAi hy _ _).mpr hp, fun p' h ↦ hu p' ((hAi hy _ _).mp h)⟩
  · obtain ⟨ζ, hζ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hu).1
    obtain ⟨k, hk, p, hp, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨n, hn, r, hr, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨ζ, hζ, k, hk, n, hn, r, hr, rfl⟩
  · obtain ⟨ζ, hζ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hu).1
    obtain ⟨n, hn, z, hz, rfl⟩ := mem_cells.mp hy
    exact ⟨ζ, hζ, n, hn, z, hz, rfl⟩
  · obtain ⟨ζ, hζ, h⟩ := hgs (ZFSet.pair s v) (ZFSet.pair_mem_prod.mpr
      ⟨(mem_funsIn hw hww).mpr ⟨hs, hsf⟩, (mem_powersetIn hc).mpr ⟨hv, hvc⟩⟩)
    exact ⟨ζ, hζ, hAi h, hBi h⟩

/-! ### Composition -/

/-- The set of the pairs `(d, z)` for which some `(d, ζ)` belongs to `t` and `(ζ, z)` to `A`. -/
@[expose] noncomputable def comp (A t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ d ζ z, u = ZFSet.pair d z ∧ ZFSet.pair d ζ ∈ t ∧ ZFSet.pair ζ z ∈ A)
    (ZFSet.prod (dom t) (ran A))

variable {A t d z u : ZFSet.{u}}

theorem mem_comp : u ∈ comp A t ↔
    ∃ d ζ z, u = ZFSet.pair d z ∧ ZFSet.pair d ζ ∈ t ∧ ZFSet.pair ζ z ∈ A := by
  rw [comp, ZFSet.mem_sep, and_iff_right_iff_imp]
  rintro ⟨d, ζ, z, rfl, h1, h2⟩
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, h1⟩, mem_ran.mpr ⟨_, h2⟩⟩

theorem pair_mem_comp : ZFSet.pair d z ∈ comp A t ↔
    ∃ ζ, ZFSet.pair d ζ ∈ t ∧ ZFSet.pair ζ z ∈ A := by
  rw [mem_comp]
  constructor
  · rintro ⟨d', ζ, z', he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ζ, h⟩
  · exact fun ⟨ζ, h⟩ ↦ ⟨d, ζ, z, rfl, h⟩

/-- The composition is described inside a transitive model. -/
theorem eq_comp_iff {s : ZFSet.{u}} (hA : A ∈ N) (ht : t ∈ N) : s = comp A t ↔
    (∀ u ∈ s, ∃ d ∈ N, ∃ ζ ∈ N, ∃ z ∈ N, u = ZFSet.pair d z ∧ ZFSet.pair d ζ ∈ t ∧
      ZFSet.pair ζ z ∈ A) ∧ ∀ d ∈ N, ∀ ζ ∈ N, ∀ z ∈ N, ZFSet.pair d ζ ∈ t → ZFSet.pair ζ z ∈ A →
        ZFSet.pair d z ∈ s := by
  have hp {a b c : ZFSet.{u}} (hc : c ∈ N) (h : ZFSet.pair a b ∈ c) : a ∈ N ∧ b ∈ N :=
    ⟨trans (dom_mem hc) (mem_dom.mpr ⟨_, h⟩), trans (ran_mem hc) (mem_ran.mpr ⟨_, h⟩)⟩
  constructor
  · rintro rfl
    refine ⟨fun u hu ↦ ?_, fun d _ ζ _ z _ h1 h2 ↦ pair_mem_comp.mpr ⟨ζ, h1, h2⟩⟩
    obtain ⟨d, ζ, z, rfl, h1, h2⟩ := mem_comp.mp hu
    exact ⟨d, (hp ht h1).1, ζ, (hp ht h1).2, z, (hp hA h2).2, rfl, h1, h2⟩
  · rintro ⟨h1, h2⟩
    ext u
    rw [mem_comp]
    constructor
    · intro hu
      obtain ⟨d, -, ζ, -, z, -, h⟩ := h1 u hu
      exact ⟨d, ζ, z, h⟩
    · rintro ⟨d, ζ, z, rfl, h3, h4⟩
      exact h2 d (hp ht h3).1 ζ (hp ht h3).2 z (hp hA h4).2 h3 h4

theorem definable_comp (hA : A ∈ N) : Definable2 N fun s t ↦ s = comp A t := by
  have h : Definable2 N fun s t ↦ (∀ u ∈ s, ∃ d ∈ N, ∃ ζ ∈ N, ∃ z ∈ N, u = ZFSet.pair d z ∧
      ZFSet.pair d ζ ∈ t ∧ ZFSet.pair ζ z ∈ A) ∧ ∀ d ∈ N, ∀ ζ ∈ N, ∀ z ∈ N,
        ZFSet.pair d ζ ∈ t → ZFSet.pair ζ z ∈ A → ZFSet.pair d z ∈ s := by zfdef
  exact h.of_iff fun ρ hρ ↦ (eq_comp_iff hA (hρ 1)).symm

theorem comp_mem (hA : A ∈ N) (ht : t ∈ N) : comp A t ∈ N := by
  refine sep_mem_of_definable ?_ (prod_mem (dom_mem ht) (ran_mem hA))
  have h : Definable1 N fun u ↦ ∃ d ∈ N, ∃ ζ ∈ N, ∃ z ∈ N, u = ZFSet.pair d z ∧
      ZFSet.pair d ζ ∈ t ∧ ZFSet.pair ζ z ∈ A := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨d, _, ζ, _, z, _, h⟩ ↦ ⟨d, ζ, z, h⟩, fun ⟨d, ζ, z, h⟩ ↦ ?_⟩
  exact ⟨d, trans (dom_mem ht) (mem_dom.mpr ⟨_, h.2.1⟩), ζ, trans (ran_mem ht)
    (mem_ran.mpr ⟨_, h.2.1⟩), z, trans (ran_mem hA) (mem_ran.mpr ⟨_, h.2.2⟩), h⟩

end TopologyByExample.Forcing.Capturing
