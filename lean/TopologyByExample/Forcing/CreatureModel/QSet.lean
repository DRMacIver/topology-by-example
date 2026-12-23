/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.QSet
public import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Order.Interval.Set.Infinite

/-!
# A `Q`-set from a family of functions

Let `A` be a family of `ω₁` infinite sets of natural numbers which are almost disjoint. If every set
of indices can be separated by a set of natural numbers from its complement, up to finitely many
elements of each member, then the characteristic functions form an uncountable `Q`-set. This applies
to the graphs of functions which are eventually different from each other. The first part is the
argument used for towers in `BoundedQSet`, with only the hypotheses which are needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PartitionForcing BoundedQSet CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A x : ZFSet.{u}} {P : ℕ → ℕ}

/-- The sections of `A` with index in `ω₁` are infinite and almost disjoint. -/
structure IsAlmostDisjoint (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  inf : ∀ i ∈ aleph1In V, ∀ n : ℕ, ∃ k, n ≤ k ∧ ZFSet.pair i (zfNat k) ∈ A
  disjoint : ∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V, i ≠ j → ∀ᶠ k : ℕ in Filter.atTop,
    ZFSet.pair i (zfNat k) ∈ A → ZFSet.pair j (zfNat k) ∉ A

namespace IsAlmostDisjoint

variable (S : IsAlmostDisjoint V A)

include S

/-- The characteristic functions of the rows of `A`. -/
private theorem exists_row_point {i : ZFSet.{u}} (hi : i ∈ aleph1In V) :
    ∃ x ∈ cantorRealsIn V, IsRow A x i := by
  have hA := S.mem
  have hiV := trans aleph1In_mem hi
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h0 : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  let P (k b : ZFSet.{u}) := (ZFSet.pair i k ∈ A ∧ b = zfNat 1) ∨ (ZFSet.pair i k ∉ A ∧ b = ∅)
  have hP {k b} : ZFSet.pair k b ∈ ZFSet.pairSep P ZFSet.omega (zfNat 2) ↔
      k ∈ ZFSet.omega ∧ b ∈ zfNat.{u} 2 ∧ P k b := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hi, _, ht, rfl, h⟩
  refine ⟨ZFSet.pairSep P ZFSet.omega (zfNat 2), mem_cantorRealsIn.mpr
    ⟨pairSep_mem (by unfold P; zfdef) omega_mem h2, fun z hz ↦ ?_, fun k hk ↦ ?_⟩, fun k hk ↦ ?_⟩
  · obtain ⟨k, hk, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hk, hb⟩
  · by_cases h : ZFSet.pair i k ∈ A
    · exact ⟨_, hP.mpr ⟨hk, one_mem_two, .inl ⟨h, rfl⟩⟩, fun b hb ↦
        ((hP.mp hb).2.2.resolve_right fun h' ↦ h'.1 h).2⟩
    · exact ⟨_, hP.mpr ⟨hk, empty_mem_two, .inr ⟨h, rfl⟩⟩, fun b hb ↦
        ((hP.mp hb).2.2.resolve_left fun h' ↦ h h'.1).2⟩
  · refine ⟨fun h ↦ ?_, fun h ↦ hP.mpr ⟨hk, one_mem_two, .inl ⟨h, rfl⟩⟩⟩
    rcases (hP.mp h).2.2 with h | h
    · exact h.1
    · exact (one_ne_empty h.2).elim

/-- Different rows of `A` have different characteristic functions. -/
private theorem index_unique {x i j : ZFSet.{u}} (hi : i ∈ aleph1In V) (hj : j ∈ aleph1In V)
    (h : IsRow A x i) (h' : IsRow A x j) : i = j := by
  by_contra hne
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp (S.disjoint i hi j hj hne)
  obtain ⟨k, hak, hkA⟩ := S.inf i hi a
  have hk := zfNat_mem_omega.{u} k
  exact ha k hak hkA ((h' _ hk).mp ((h _ hk).mpr hkA))

/-- If all sets of indices can be separated, then there is an uncountable `Q`-set. -/
theorem existsQSetIn (hsep : ∀ Z ∈ V, Z ⊆ aleph1In V → ∃ P ∈ V, ∀ i ∈ aleph1In V,
      ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ A → (zfNat k ∈ P ↔ i ∈ Z)) :
    ExistsQSetIn V := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hA := S.mem
  have hR := cantorRealsIn_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have hrow : Definable2 V (IsRow A) := by unfold IsRow; zfdef
  let X := ZFSet.sep (fun x ↦ ∃ i ∈ aleph1In V, IsRow A x i) (cantorRealsIn V)
  have hX : X ∈ V := sep_mem_of_definable (by zfdef [hrow]) hR
  have hXp {x} (hx : x ∈ X) : IsPoint x := (mem_cantorRealsIn.mp (ZFSet.mem_sep.mp hx).1).2
  refine ⟨X, hX, fun hc ↦ ?_, ZFSet.sep_subset, fun Z hZ hZX ↦ ?_⟩
  · obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := fun i x ↦ IsRow A x i) h1 hX
      (by zfdef [hrow]) fun i hi ↦ by
        obtain ⟨x, hx, h⟩ := S.exists_row_point hi
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, i, hi, h⟩, h⟩
    refine not_isCountableIn_aleph1In (hasInjectionIn_trans h1 hX hω
      ⟨g, hg, hgf, fun i hi j hj x _ hix hjx ↦ ?_⟩ hc)
    have h₁ := hgs i hi
    have h₂ := hgs j hj
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hix] at h₁
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hjx] at h₂
    exact S.index_unique hi hj h₁ h₂
  let I := ZFSet.sep (fun i ↦ ∃ x ∈ Z, IsRow A x i) (aleph1In V)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef [hrow]) h1
  obtain ⟨P, hP, hPs⟩ := hsep I hI ZFSet.sep_subset
  have hB := rndBinSeqs_mem (M := V)
  have hPB := powersetIn_mem hB
  let In (m s : ZFSet.{u}) := ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → ZFSet.pair k (zfNat 1) ∈ s → k ∈ P
  have hIn : Definable2 V In := by unfold In; zfdef
  let Eq (m T : ZFSet.{u}) := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ In m s
  have hEq : Definable2 V Eq := by unfold Eq; zfdef [hIn]
  have hex : ∀ m ∈ ZFSet.omega.{u}, ∃ T ∈ powersetIn V rndBinSeqs.{u}, Eq m T := fun m hm ↦ by
    have hmV := trans hω hm
    exact ⟨ZFSet.sep (In m) rndBinSeqs, (mem_powersetIn hB).mpr
      ⟨sep_mem_of_definable (by zfdef [hIn]) hB, ZFSet.sep_subset⟩,
      fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hω hPB hEq hex
  have hgm {m} (hm : m ∈ ZFSet.omega) : ZFSet.pair m (apply g m) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hm)
  refine ⟨ran g, ran_mem hg, isCountableIn_of_hasSurjectionIn (ran_mem hg) hω
    ⟨g, hg, ⟨fun z hz ↦ ?_, hgf.2⟩, fun T hT ↦ ?_⟩ isCountableIn_omega, fun x hx ↦ ?_⟩
  · obtain ⟨m, hm, T, hT, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hm, mem_ran.mpr ⟨m, hz⟩⟩
  · obtain ⟨m, hm⟩ := mem_ran.mp hT
    exact ⟨m, (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1, hm⟩
  obtain ⟨i, hi, hxi⟩ := (ZFSet.mem_sep.mp hx).2
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp (hPs i hi)
  constructor
  · intro hxZ
    have hiI : i ∈ I := ZFSet.mem_sep.mpr ⟨hi, x, hxZ, hxi⟩
    refine ⟨_, mem_ran.mpr ⟨_, hgm (zfNat_mem_omega a)⟩, fun s hs hsx ↦ ?_⟩
    refine (hgs _ (zfNat_mem_omega a) s hs).mpr fun k hk hak hks ↦ ?_
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact (ha k (zfNat_subset_iff.mp hak) ((hxi _ hk).mp (hsx hks))).mpr hiI
  · rintro ⟨T, hT, hxT⟩
    obtain ⟨m, hm⟩ := mem_ran.mp hT
    have hmω := (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1
    have hT' := hgs m hmω
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hm] at hT'
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmω
    obtain ⟨k, hak, hkA⟩ := S.inf i hi (max a m)
    have hk := zfNat_mem_omega.{u} k
    have hkx := (hxi _ hk).mpr hkA
    obtain ⟨s, hs, hsx, hks, -⟩ := exists_node_above (hXp hx) empty_mem_rndBinSeqs (k+1)
    obtain ⟨c, hc⟩ := mem_dom.mp (hks (zfNat_mem_iff.mpr (Nat.lt_succ_self k)))
    obtain rfl := (isFunction_of_isFunc (hXp hx)).2 _ _ _ (hsx hc) hkx
    have hkP := (hT' s hs).mp (hxT s hs hsx) _ hk (zfNat_subset_iff.mpr (by omega)) hc
    obtain ⟨-, y, hy, hyi⟩ := ZFSet.mem_sep.mp ((ha k (by omega) hkA).mp hkP)
    exact hxi.unique (hXp hx) (hXp (hZX hy)) hyi ▸ hy

end IsAlmostDisjoint

/-- The set `D` contains almost all pairs in the graph of the function with index `l` if `l ∈ Y`,
and almost none if `l ∉ Y`, for each `l ∈ w`. -/
def Splits (w x D Y : ZFSet.{u}) : Prop :=
  ∀ l ∈ w, ∀ᶠ j : ℕ in Filter.atTop, ∀ a, ZFSet.pair l (ZFSet.pair (zfNat j) a) ∈ x →
    (ZFSet.pair (zfNat j) a ∈ D ↔ l ∈ Y)

/-- A family of functions remains one in larger models with the same `ω₁`. -/
theorem _root_.TopologyByExample.Forcing.CreatureQSet.IsFamily.extend {W : Set ZFSet.{u}}
    [TransitiveModel W] (hx : IsFamily V P x) (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) :
    IsFamily W P x :=
  ⟨hVW hx.mem, h1.symm ▸ hx.sub, h1.symm ▸ hx.val, h1.symm ▸ hx.diff⟩

/-- **A `Q`-set from separation.** If every set of indices is separated from its complement on the
graphs of the functions, then there is an uncountable `Q`-set. -/
theorem _root_.TopologyByExample.Forcing.CreatureQSet.IsFamily.existsQSetIn (hx : IsFamily V P x)
    (hsep : ∀ Z ∈ V, Z ⊆ aleph1In V → ∃ D ∈ V, Splits (aleph1In V) x D Z) : ExistsQSetIn V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 := aleph1In_mem (M := V)
  have hxV := hx.mem
  obtain ⟨c, hcV, hc⟩ := hasInjectionIn_omega_prod_omega (M := V)
  let A := ZFSet.pairSep (fun l k ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ZFSet.pair l (ZFSet.pair j a) ∈ x ∧ ZFSet.pair (ZFSet.pair j a) k ∈ c) (aleph1In V) ZFSet.omega
  have hA : A ∈ V := pairSep_mem (by zfdef) h1 hω
  have hAi {l k : ZFSet.{u}} : ZFSet.pair l k ∈ A ↔ l ∈ aleph1In V ∧ k ∈ ZFSet.omega ∧
      ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair l (ZFSet.pair j a) ∈ x ∧
        ZFSet.pair (ZFSet.pair j a) k ∈ c := Filling.pair_mem_pairSep
  -- The number of the pair which the function with index `l` has at `j`.
  have hv (l : ZFSet.{u}) (hl : l ∈ aleph1In V) (j : ℕ) : ∃ a k : ℕ,
      (∀ b, ZFSet.pair l (ZFSet.pair (zfNat j) b) ∈ x ↔ b = zfNat a) ∧
        ZFSet.pair (ZFSet.pair (zfNat j) (zfNat a)) (zfNat k) ∈ c := by
    obtain ⟨a, -, ha⟩ := hx.val l hl j
    obtain ⟨k, hk, -⟩ := hc.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega a⟩)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hc.1.1 hk)).2
    exact ⟨a, k, ha, hk⟩
  choose! a k ha hk using hv
  have hcf := isFunction_of_isFunc hc.1
  -- A property of almost all pairs holds for almost all numbers of pairs.
  have hev {l : ZFSet.{u}} (hl : l ∈ aleph1In V) {Φ : ZFSet.{u} → ZFSet.{u} → Prop}
      (h : ∀ᶠ j : ℕ in Filter.atTop, ∀ b, ZFSet.pair l (ZFSet.pair (zfNat j) b) ∈ x →
        ∀ i, ZFSet.pair (ZFSet.pair (zfNat j) b) i ∈ c → Φ (ZFSet.pair (zfNat j) b) i) :
      ∀ᶠ i : ℕ in Filter.atTop, ZFSet.pair l (zfNat i) ∈ A →
        ∃ z, ZFSet.pair l z ∈ x ∧ ZFSet.pair z (zfNat i) ∈ c ∧ Φ z (zfNat i) := by
    obtain ⟨n, hn⟩ := Filter.eventually_atTop.mp h
    obtain ⟨m, hm⟩ := ((Set.finite_Iio n).image (k l)).bddAbove
    filter_upwards [Filter.eventually_gt_atTop m] with i hi hiA
    obtain ⟨-, -, j, hj, b, -, hb, hi'⟩ := hAi.mp hiA
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    refine ⟨_, hb, hi', hn j ?_ b hb _ hi'⟩
    by_contra hlt
    obtain rfl := (ha l hl j b).mp hb
    obtain rfl := zfNat_injective (hcf.2 _ _ _ hi' (hk l hl j))
    have := hm ⟨j, not_le.mp hlt, rfl⟩
    omega
  have hAD : IsAlmostDisjoint V A := by
    refine ⟨hA, fun l hl n ↦ ?_, ?_⟩
    · have hinj : Function.Injective (k l) := fun j j' h ↦ by
        have := hc.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega (a l j)⟩) _
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j', zfNat_mem_omega (a l j')⟩) _
          (zfNat_mem_omega _) (hk l hl j) (h ▸ hk l hl j')
        exact zfNat_injective (ZFSet.pair_inj.mp this).1
      obtain ⟨_, ⟨j, rfl⟩, hj⟩ := (Set.infinite_range_of_injective hinj).exists_gt n
      exact ⟨k l j, hj.le, hAi.mpr ⟨hl, zfNat_mem_omega _, _, zfNat_mem_omega j, _,
        zfNat_mem_omega _, (ha l hl j _).mpr rfl, hk l hl j⟩⟩
    · have key {l l' : ZFSet.{u}} (hl : l ∈ aleph1In V) (hl' : l' ∈ l) :
          ∀ᶠ i : ℕ in Filter.atTop, ZFSet.pair l (zfNat i) ∈ A → ZFSet.pair l' (zfNat i) ∉ A := by
        filter_upwards [hev hl (Φ := fun z _ ↦ ZFSet.pair l' z ∉ x)
          ((hx.diff l hl l' hl').mono fun j hj b hb _ _ ↦ hj b hb)] with i hi h h'
        obtain ⟨z, hz, hzi, hz'⟩ := hi h
        obtain ⟨-, hi, j, hj, b, hb, hjb, hi'⟩ := hAi.mp h'
        exact hz' (hc.2 _ (ZFSet.pair_mem_prod.mp (hc.1.1 hi')).1 _
          (ZFSet.pair_mem_prod.mp (hc.1.1 hzi)).1 _ hi hi' hzi ▸ hjb)
      intro l hl l' hl' hne
      have ho := isOrdinal_aleph1In (M := V)
      rcases (ho.mem hl).mem_trichotomous (ho.mem hl') with h | h | h
      · exact (key hl' h).mono fun _ h h₁ h₂ ↦ h h₂ h₁
      · exact (hne h).elim
      · exact key hl h
  refine hAD.existsQSetIn fun Z hZ hZs ↦ ?_
  obtain ⟨D, hD, h⟩ := hsep Z hZ hZs
  let D' := ZFSet.sep (fun i ↦ ∃ z ∈ D, ZFSet.pair z i ∈ c) ZFSet.omega
  refine ⟨D', sep_mem_of_definable (by zfdef) hω, fun l hl ↦ ?_⟩
  filter_upwards [hev hl (Φ := fun z _ ↦ z ∈ D ↔ l ∈ Z)
    ((h l hl).mono fun j hj b hb _ _ ↦ hj b hb)] with i hi hiA
  obtain ⟨z, -, hzi, hz⟩ := hi hiA
  refine Iff.trans ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨zfNat_mem_omega i, z, h, hzi⟩⟩ hz
  obtain ⟨-, z', hz', hi'⟩ := ZFSet.mem_sep.mp h
  exact hc.2 _ (ZFSet.pair_mem_prod.mp (hc.1.1 hi')).1 _ (ZFSet.pair_mem_prod.mp (hc.1.1 hzi)).1 _
    (zfNat_mem_omega i) hi' hzi ▸ hz'

end TopologyByExample.Forcing.CreatureModel
