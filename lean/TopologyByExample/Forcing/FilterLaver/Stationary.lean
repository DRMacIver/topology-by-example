/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialAutomorphisms.RealNames
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.HechlerIteration.Book

/-!
# Bookkeeping on stationary sets, and closed stages for relations between reals

Over a model of GCH with the diamond principle for stationary systems there is a function which
lists the names for relations on `ω₁` such that each name is listed at a stationary set of stages
of uncountable cofinality: it is listed at some such stage which is closed under any given test.

Let a definable relation in the last model of a finite support iteration of length `ω₂` assign to
each subset of a countable set some subset of another countable set. There is a test in the ground
model such that each closed stage of uncountable cofinality is closed under this relation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

/-- **Bookkeeping on stationary sets.** One function lists each name at some stage of uncountable
cofinality which is closed under any given test. -/
theorem exists_stationary_bookkeeping {M : Set ZFSet.{u}} [TransitiveModel M] (hGCH : GCHIn M)
    (hD : DiamondStatIn M) :
    ∃ raw ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) raw ∧
      ∀ F ∈ fsNicePreorders M, ∀ P, ClosureTest M P →
        ∃ α ∈ aleph2In M, CountablyBounded M α ∧ ClosedFor P α ∧ apply raw α = F := by
  have h2 := aleph2In_mem (M := M)
  have hN := fsNicePreorders_mem (M := M)
  have h0 := empty_mem M
  have hG := powersetIn_mem (prod_mem h2 h2)
  obtain ⟨E, hE, hEf, hEs⟩ := hasSurjectionIn_of_hasInjectionIn hN h2 FSBook.empty_nice
    (hasInjectionIn_fsNicePreorders_aleph2_of_gch hGCH)
  obtain ⟨g, hg, hgf, hgs⟩ := exists_guessing_sequence hD
  obtain ⟨raw, hr, hrf, hrs⟩ := exists_selector_of_definable h2 hN
    (P := fun α F ↦ (∃ i ∈ aleph2In M, ∃ Γ ∈ powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M)),
      ZFSet.pair α Γ ∈ g ∧ ZFSet.pair ∅ i ∈ Γ ∧ ZFSet.pair i F ∈ E) ∨
      ¬ ∃ i ∈ aleph2In M, ∃ Γ ∈ powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M)),
        ZFSet.pair α Γ ∈ g ∧ ZFSet.pair ∅ i ∈ Γ) (by zfdef) fun α _ ↦ by
      by_cases h : ∃ i ∈ aleph2In M, ∃ Γ ∈ powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M)),
        ZFSet.pair α Γ ∈ g ∧ ZFSet.pair ∅ i ∈ Γ
      · obtain ⟨i, hi, Γ, hΓ, h1, h3⟩ := h
        exact ⟨_, apply_mem_codomain hEf hi, .inl ⟨i, hi, Γ, hΓ, h1, h3,
          (pair_mem_iff_apply hEf hi).mpr rfl⟩⟩
      · exact ⟨_, FSBook.empty_nice, .inr h⟩
  refine ⟨raw, hr, hrf, fun F hF P hP ↦ ?_⟩
  obtain ⟨i, hi, hiF⟩ := hEs F hF
  have hf : ZFSet.IsFunc (aleph2In M) (aleph2In M) (ZFSet.prod (aleph2In M) {i}) := by
    refine ⟨fun p hp ↦ ?_, fun x hx ↦ ⟨i, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ hi⟩
  obtain ⟨α, hα, hb, hcl, hgα⟩ := hgs _ (prod_mem h2 (singleton_mem (trans h2 hi))) hf P
    hP.definable hP.cofinal hP.mono
  refine ⟨α, hα, hb, hcl, ((pair_mem_iff_apply hrf hα).mp ?_).symm⟩
  have hαo := isOrdinal_aleph2In.mem hα
  have h0α : ∅ ∈ α := by
    obtain ⟨β, hβ⟩ := countablyBounded_nonempty hb
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
        (omega_subset_aleph1In (M := M) ZFSet.omega_zero))) hαo with h | h | h
    · exact h
    · exact (ZFSet.notMem_empty _ (h ▸ hβ)).elim
    · exact (ZFSet.notMem_empty _ h).elim
  have hp : ZFSet.pair α (apply g α) ∈ g := (pair_mem_iff_apply hgf hα).mpr rfl
  have hval : ZFSet.pair ∅ i ∈ apply g α := by
    rw [hgα]
    exact pair_mem_restrict.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_aleph2In.isTransitive _ hα h0α, ZFSet.mem_singleton.mpr rfl⟩, h0α⟩
  have hra := (pair_mem_iff_apply hrf hα).mpr rfl
  rcases hrs α hα with ⟨j, -, Γ, -, h1, h3, h4⟩ | h
  · obtain rfl := (pair_mem_iff_apply hgf hα).mp h1
    rw [hgα] at h3
    obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp (pair_mem_restrict.mp h3).1).2
    exact (isFunction_of_isFunc hEf).2 _ _ _ h4 hiF ▸ hra
  · exact (h ⟨i, hi, _, apply_mem_codomain hgf hα, hp, hval⟩).elim

section Reals

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- **Closed stages for relations between reals.** If each subset of the countable set `J` in the
last model is related to some subset of the countable set `J'`, then the same holds in the models of
all closed stages of uncountable cofinality, for some test in the ground model. -/
theorem exists_closureTest (hGCH : GCHIn M.carrier) {J J' : ZFSet.{u}} (hJ : J ∈ M.carrier)
    (hJc : IsCountableIn M.carrier J) (hJ' : J' ∈ M.carrier) (hJc' : IsCountableIn M.carrier J')
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 (St hG B.index_top) R)
    (h : ∀ x ∈ St hG B.index_top, x ⊆ J → ∃ y ∈ St hG B.index_top, y ⊆ J' ∧ R x y) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α → ∀ x ∈ St hG (B.index_lt hα), x ⊆ J →
        ∃ y ∈ St hG (B.index_lt hα), y ⊆ J' ∧ R x y := by
  obtain ⟨E, hE⟩ := exists_realNames hGCH
  obtain ⟨e, he, hef, hei⟩ := hJc
  obtain ⟨e', he', hef', hei'⟩ := hJc'
  have hN := ground_subset hG B.index_top
  have hs := gs_mem hG B.index_top
  have h1 := hE.definable hN hs
  have h2 := hN (aleph2In_mem (M := M.carrier))
  have hw := omega_mem (M := St hG B.index_top)
  have hpw := powersetIn_mem hw
  have hPJ := powersetIn_mem (hN hJ)
  have hPJ' := powersetIn_mem (hN hJ')
  have heN := hN he
  have heN' := hN he'
  have hJN := hN hJ
  let s := gs (G := G) B.index_top
  obtain ⟨u, hu, huf, hus⟩ := exists_selector_of_definable h2 hpw
    (P := fun i w ↦ ∃ x ∈ powersetIn (St hG B.index_top) J, ∃ y ∈ powersetIn (St hG B.index_top) J',
      (∀ j ∈ J, j ∈ x ↔ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair j n ∈ e ∧
        i ∈ aleph2In M.carrier ∧ n ∈ realAt E s i) ∧
      (∀ n ∈ (ZFSet.omega : ZFSet.{u}), n ∈ w ↔ ∃ j ∈ y, ZFSet.pair j n ∈ e') ∧ R x y)
    (by zfdef [h1, hR]) fun i _ ↦ by
      have hd : Definable1 (St hG B.index_top) (fun j ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
          ZFSet.pair j n ∈ e ∧ i ∈ aleph2In M.carrier ∧ n ∈ realAt E s i) := by
        have hi := trans h2 ‹i ∈ aleph2In M.carrier›
        zfdef [h1]
      have hx := sep_mem_of_definable hd hJN
      obtain ⟨y, hy, hyJ, hxy⟩ := h _ hx ZFSet.sep_subset
      have hd' : Definable1 (St hG B.index_top) (fun n ↦ ∃ j ∈ y, ZFSet.pair j n ∈ e') := by zfdef
      exact ⟨_, (mem_powersetIn hw).mpr ⟨sep_mem_of_definable hd' hw, ZFSet.sep_subset⟩, _,
        (mem_powersetIn hJN).mpr ⟨hx, ZFSet.sep_subset⟩, y, (mem_powersetIn (hN hJ')).mpr
          ⟨hy, hyJ⟩, fun j hj ↦ ZFSet.mem_sep.trans (and_iff_right hj),
            fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn), hxy⟩
  obtain ⟨f, hf, hff, hfs⟩ := hE.exists_code hG hu huf
  refine ⟨_, (hE.closureTest (gchIn_implies_chIn hGCH)).and (ClosureTest.of_bound
    (R := fun i j ↦ ZFSet.pair i j ∈ f) (by zfdef) fun i hi ↦
      ⟨_, apply_mem_codomain hff hi, (pair_mem_iff_apply hff hi).mpr rfl⟩),
    fun α hα hb hcl x hx hxJ ↦ ?_⟩
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  have hNα := ground_subset hG (B.index_lt hα)
  have hsα := gs_mem hG (B.index_lt hα)
  have hRC : ClosedFor (RealClosed M.carrier E) α := hcl.mono fun _ _ h ↦ h.1
  have hwα := omega_mem (M := St hG (B.index_lt hα))
  have heα := hNα he
  have heα' := hNα he'
  have hd : Definable1 (St hG (B.index_lt hα)) (fun n ↦ ∃ j ∈ x, ZFSet.pair j n ∈ e) := by zfdef
  obtain ⟨i, hi, hix⟩ := hE.exists_realAt_stage hG hα hb hRC (sep_mem_of_definable hd hwα)
    ZFSet.sep_subset
  rw [hE.realAt_stage hG hα hRC hi] at hix
  obtain ⟨γ, -, hiγ, -, h3⟩ := hcl i hi
  obtain ⟨j, hj, hij⟩ := h3 i hiγ
  obtain rfl := (pair_mem_iff_apply hff (hαs hi)).mp hij
  obtain ⟨x', hx', y, hy, hxx, hyw, hxy⟩ := hus i (hαs hi)
  obtain ⟨-, hxJ'⟩ := (mem_powersetIn hJN).mp hx'
  obtain ⟨-, hyJ⟩ := (mem_powersetIn (hN hJ')).mp hy
  have hex : x' = x := by
    ext k
    constructor
    · intro hk
      obtain ⟨n, hn, hkn, -, hn'⟩ := (hxx k (hxJ' hk)).mp hk
      have hn' : n ∈ realAt E s i := hn'
      rw [show realAt E s i = _ from hix, ZFSet.mem_sep] at hn'
      obtain ⟨-, l, hl, hln⟩ := hn'
      exact hei k (hxJ' hk) l (hxJ hl) n hn hkn hln ▸ hl
    · intro hk
      have hkn := (pair_mem_iff_apply hef (hxJ hk)).mpr rfl
      have hn := apply_mem_codomain hef (hxJ hk)
      refine (hxx k (hxJ hk)).mpr ⟨_, hn, hkn, hαs hi, ?_⟩
      rw [show realAt E s i = _ from hix]
      exact ZFSet.mem_sep.mpr ⟨hn, k, hk, hkn⟩
  subst hex
  have hr := hE.realAt_mem hNα hsα (hαs hj)
  rw [hE.realAt_stage hG hα hRC hj, hfs i (hαs hi)] at hr
  have hd' : Definable1 (St hG (B.index_lt hα)) (fun k ↦ ∃ n ∈ apply u i, ZFSet.pair k n ∈ e') := by
    zfdef
  have hyα := sep_mem_of_definable hd' (hNα hJ')
  refine ⟨y, ?_, hyJ, hxy⟩
  convert hyα using 1
  ext k
  rw [ZFSet.mem_sep]
  have hui := ((mem_powersetIn hw).mp (apply_mem_codomain huf (hαs hi))).2
  constructor
  · intro hk
    have hkn := (pair_mem_iff_apply hef' (hyJ hk)).mpr rfl
    exact ⟨hyJ hk, _, (hyw _ (apply_mem_codomain hef' (hyJ hk))).mpr ⟨k, hk, hkn⟩, hkn⟩
  · rintro ⟨hk, n, hn, hkn⟩
    obtain ⟨l, hl, hln⟩ := (hyw n (hui hn)).mp hn
    exact hei' k hk l (hyJ hl) n (hui hn) hkn hln ▸ hl

end Reals

end TopologyByExample.Forcing.FilterLaver
