/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BranchingTower.DenseTower
public import TopologyByExample.Forcing.BranchingTower.Separated
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import Mathlib.Order.Filter.Finite

/-!
# The branching tower

We number the finite binary sequences and consider for each of them the set of the numbers of its
extensions. If the differences of a tower contain infinitely many elements of each of these sets,
then we can choose in the difference with index `i` an infinite set converging to the `i`-th member
of a given sequence of different branches. The new rows are separated by the cones of the tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel PartitionForcing BoundedQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {g X m k : ZFSet.{u}}

/-- The number `k` codes by means of `g` a finite binary sequence which agrees with the
characteristic function of `X` below `m`. -/
def Agrees (g X m k : ZFSet.{u}) : Prop :=
  ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair k t ∈ g ∧
    ∀ i ∈ m, ∃ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ t ∧ (b = zfNat 1 ↔ i ∈ X)

/-- The set `W` consists of the pairs of numbers of comparable sequences. -/
def IsCones (V : Set ZFSet.{u}) (g W : ZFSet.{u}) : Prop :=
  g ∈ V ∧ IsSurjection ZFSet.omega rndBinSeqs.{u} g ∧ ∀ c k, ZFSet.pair c k ∈ W ↔
    ∃ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair c s ∈ g ∧ ZFSet.pair k t ∈ g ∧ s ⊆ t

/-- Agreement is inherited by smaller numbers. -/
theorem Agrees.anti {m' : ZFSet.{u}} (h : Agrees g X m k) (hm : m' ⊆ m) : Agrees g X m' k := by
  obtain ⟨t, ht, hkt, h⟩ := h
  exact ⟨t, ht, hkt, fun i hi ↦ h i (hm hi)⟩

/-- A finite binary sequence has a length. -/
private theorem exists_length {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) :
    ∃ n : ℕ, ZFSet.IsFunc (zfNat n) (zfNat 2) t := by
  obtain ⟨n, hn, h⟩ := mem_finSeqs.mp ht
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨n, h⟩

/-- Each number codes a sequence of bounded length. -/
private theorem exists_not_agrees (hg : IsSurjection ZFSet.omega rndBinSeqs.{u} g) (k : ZFSet.{u}) :
    ∃ m : ℕ, ∀ X, ¬Agrees g X (zfNat m) k := by
  by_cases hex : ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair k t ∈ g
  · obtain ⟨t, ht, hkt⟩ := hex
    obtain ⟨n, hn⟩ := exists_length ht
    refine ⟨n + 1, fun X ⟨t', _, hkt', h⟩ ↦ ?_⟩
    obtain rfl := (isFunction_of_isFunc hg.1).2 _ _ _ hkt hkt'
    obtain ⟨b, -, hb, -⟩ := h _ (zfNat_mem_iff.mpr n.lt_succ_self)
    exact ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hn.1 hb)).1
  · exact ⟨0, fun X ⟨t, ht, hkt, _⟩ ↦ hex ⟨t, ht, hkt⟩⟩

/-- Different sets are distinguished by the agreeing sequences from some length on. -/
private theorem exists_split (hg : IsSurjection ZFSet.omega rndBinSeqs.{u} g) {X' : ZFSet.{u}}
    (hX : X ⊆ ZFSet.omega) (hX' : X' ⊆ ZFSet.omega) (hne : X ≠ X') :
    ∃ m : ℕ, ∀ k, Agrees g X (zfNat m) k → ¬Agrees g X' (zfNat m) k := by
  obtain ⟨i, hi, hiX⟩ : ∃ i ∈ ZFSet.omega.{u}, ¬(i ∈ X ↔ i ∈ X') := by
    by_contra! h
    exact hne (ZFSet.ext fun i ↦ ⟨fun hi ↦ (h i (hX hi)).mp hi, fun hi ↦ (h i (hX' hi)).mpr hi⟩)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  refine ⟨i + 1, fun k ⟨t, ht, hkt, h⟩ ⟨t', _, hkt', h'⟩ ↦ hiX ?_⟩
  obtain rfl := (isFunction_of_isFunc hg.1).2 _ _ _ hkt hkt'
  obtain ⟨n, hn⟩ := exists_length ht
  obtain ⟨b, -, hb, h⟩ := h _ (zfNat_mem_iff.mpr i.lt_succ_self)
  obtain ⟨b', -, hb', h'⟩ := h' _ (zfNat_mem_iff.mpr i.lt_succ_self)
  obtain rfl := (isFunction_of_isFunc hn).2 _ _ _ hb hb'
  exact h.symm.trans h'

omit [TransitiveModel V] in
/-- Agreement with a set below a number is membership in a cone. -/
private theorem exists_cone {W : ZFSet.{u}} (hW : IsCones V g W) (X : ZFSet.{u}) (m : ℕ) :
    ∃ c ∈ ZFSet.omega.{u}, ∀ k, ZFSet.pair c k ∈ W ↔ Agrees g X (zfNat m) k := by
  obtain ⟨-, hg, hW⟩ := hW
  let s := ZFSet.pairSep (fun i b ↦ b = zfNat 1 ↔ i ∈ X) (zfNat.{u} m) (zfNat.{u} 2)
  have hsi {i b} : ZFSet.pair i b ∈ s ↔ i ∈ zfNat.{u} m ∧ b ∈ zfNat.{u} 2 ∧
      (b = zfNat 1 ↔ i ∈ X) := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have h10 : zfNat.{u} 1 ≠ ∅ := fun h ↦ absurd (zfNat_injective (a₂ := 0) h) one_ne_zero
  have hs : s ∈ rndBinSeqs.{u} := by
    refine mem_finSeqs.mpr ⟨_, zfNat_mem_omega m, fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨i, hi, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩
    · by_cases hiX : i ∈ X
      · exact ⟨_, hsi.mpr ⟨hi, zfNat_one_mem_two, by simp [hiX]⟩, fun b hb ↦ (hsi.mp hb).2.2.mpr
        hiX⟩
      · refine ⟨∅, hsi.mpr ⟨hi, empty_mem_zfNat_two, by simp [hiX, h10.symm]⟩, fun b hb ↦ ?_⟩
        obtain ⟨-, hb, h⟩ := hsi.mp hb
        exact (mem_zfNat_two_iff.mp hb).resolve_right fun h' ↦ hiX (h.mp h')
  obtain ⟨c, hc, hcs⟩ := hg.2 s hs
  refine ⟨c, hc, fun k ↦ (hW c k).trans ⟨?_, ?_⟩⟩
  · rintro ⟨s', -, t, ht, hcs', hkt, hst⟩
    obtain rfl := (isFunction_of_isFunc hg.1).2 _ _ _ hcs hcs'
    refine ⟨t, ht, hkt, fun i hi ↦ ?_⟩
    by_cases hiX : i ∈ X
    · exact ⟨_, zfNat_one_mem_two, hst (hsi.mpr ⟨hi, zfNat_one_mem_two, by simp [hiX]⟩), by simp
    [hiX]⟩
    · exact ⟨∅, empty_mem_zfNat_two, hst (hsi.mpr ⟨hi, empty_mem_zfNat_two, by simp [hiX,
    h10.symm]⟩),
        by simp [hiX, h10.symm]⟩
  · rintro ⟨t, ht, hkt, h⟩
    refine ⟨s, hs, t, ht, hcs, hkt, fun z hz ↦ ?_⟩
    obtain ⟨i, hi, b, hb, rfl, hbi⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨b', hb', hib, hbi'⟩ := h i hi
    have : b = b' := by
      have := hbi.trans hbi'.symm
      rcases mem_zfNat_two_iff.mp hb with rfl | rfl <;> rcases mem_zfNat_two_iff.mp hb' with rfl |
        rfl <;>
        simp_all
    exact this ▸ hib

/-- There are infinite cones. -/
theorem exists_isCones : ∃ g, ∃ W ∈ V, IsCones V g W ∧ InfiniteRows W := by
  have hω := omega_mem (M := V)
  have hB := rndBinSeqs_mem (M := V)
  have hE : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨g, hgV, hg⟩ := ((isCountableIn_iff_empty_or_surj hB).mp
    (isCountableIn_rndBinSeqs (M := V))).resolve_left fun h ↦ ZFSet.notMem_empty _ (h ▸ hE)
  let W := ZFSet.pairSep (fun c k ↦ ∃ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u},
    ZFSet.pair c s ∈ g ∧ ZFSet.pair k t ∈ g ∧ s ⊆ t) ZFSet.omega ZFSet.omega
  have hgω {c s} (h : ZFSet.pair c s ∈ g) : c ∈ ZFSet.omega :=
    (ZFSet.pair_mem_prod.mp (hg.1.1 h)).1
  have hWi c k : ZFSet.pair c k ∈ W ↔ ∃ s ∈ rndBinSeqs.{u}, ∃ t ∈ rndBinSeqs.{u},
      ZFSet.pair c s ∈ g ∧ ZFSet.pair k t ∈ g ∧ s ⊆ t := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · intro h
      obtain ⟨s, _, t, _, h₁, h₂, -⟩ := id h
      exact ZFSet.mem_pairSep.mpr ⟨_, hgω h₁, _, hgω h₂, rfl, h⟩
  refine ⟨g, W, pairSep_mem (by zfdef) hω hω, ⟨hgV, hg, hWi⟩, fun c hc M hM ↦ ?_⟩
  obtain ⟨M, rfl⟩ := mem_omega_iff.mp hM
  have hgv {c} (hc : c ∈ ZFSet.omega) : ZFSet.pair c (apply g c) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hg.1) ((dom_eq_of_isFunc hg.1).symm ▸ hc)
  have hs := apply_mem_codomain hg.1 hc
  obtain ⟨n, hn⟩ := exists_length hs
  choose len hlen using fun k : ℕ ↦
    exists_length (apply_mem_codomain hg.1 (zfNat_mem_omega.{u} k))
  -- A long extension with values zero.
  let L := n + (Finset.range M).sup len + 1
  let t := ZFSet.pairSep (fun i b ↦ ZFSet.pair i b ∈ apply g c ∨ i ∉ zfNat.{u} n ∧ b = ∅)
    (zfNat.{u} L) (zfNat.{u} 2)
  have hti {i b} : ZFSet.pair i b ∈ t ↔ i ∈ zfNat.{u} L ∧ b ∈ zfNat.{u} 2 ∧
      (ZFSet.pair i b ∈ apply g c ∨ i ∉ zfNat.{u} n ∧ b = ∅) := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have htf : ZFSet.IsFunc (zfNat L) (zfNat 2) t := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨i, hi, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩
    · by_cases hin : i ∈ zfNat.{u} n
      · obtain ⟨b, hb, hu⟩ := hn.2 i hin
        exact ⟨b, hti.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hn.1 hb)).2, .inl hb⟩, fun b' hb' ↦
          (hti.mp hb').2.2.elim (hu b') fun h ↦ (h.1 hin).elim⟩
      · exact ⟨∅, hti.mpr ⟨hi, empty_mem_zfNat_two, .inr ⟨hin, rfl⟩⟩, fun b' hb' ↦
          (hti.mp hb').2.2.elim (fun h ↦ (hin (ZFSet.pair_mem_prod.mp (hn.1 h)).1).elim)
            fun h ↦ h.2⟩
  have ht : t ∈ rndBinSeqs.{u} := mem_finSeqs.mpr ⟨_, zfNat_mem_omega L, htf⟩
  obtain ⟨k, hk, hkt⟩ := hg.2 t ht
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨_, hk, zfNat_subset_iff.mpr ?_, (hWi _ _).mpr ⟨_, hs, t, ht, hgv hc, hkt,
    fun z hz ↦ ?_⟩⟩
  · by_contra hkM
    have h₁ : len k ≤ (Finset.range M).sup len := Finset.le_sup (Finset.mem_range.mpr (by omega))
    have h₂ := hlen k
    rw [(isFunction_of_isFunc hg.1).2 _ _ _ (hgv hk) hkt] at h₂
    have h₃ := zfNat_injective ((dom_eq_of_isFunc h₂).symm.trans (dom_eq_of_isFunc htf))
    omega
  · obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hn.1 hz)
    exact hti.mpr ⟨zfNat_subset_iff.mpr (by omega) hi, hb, .inl hz⟩

/-- **Rows converging to different branches.** If the rows of `A` contain infinitely many elements
of each cone, then they have infinite subsets which are separated by the cones. -/
theorem exists_separated {g W B A : ZFSet.{u}} (hW : IsCones V g W) (hA : A ∈ V)
    (hT : IsTower V (aleph1In V) B A)
    (hdense : ∀ i ∈ aleph1In V, ∀ c ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ZFSet.pair i k ∈ A ∧ ZFSet.pair c k ∈ W) :
    ∃ A' ∈ V, A' ⊆ A ∧ IsTower V (aleph1In V) B A' ∧ Separated (aleph1In V) A' W := by
  have hω := omega_mem (M := V)
  have hPω := powersetIn_mem hω
  have hB := rndBinSeqs_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  obtain ⟨hgV, hg, -⟩ := id hW
  have hn2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  -- Different branches.
  obtain ⟨f, hf, hff, hfi⟩ : HasInjectionIn V (aleph1In V) (powersetIn V ZFSet.omega) :=
    hasInjectionIn_aleph1_of_not_isCountableIn hPω not_isCountableIn_powersetIn_omega
  have hfp {l} (hl : l ∈ aleph1In V) : ZFSet.pair l (apply f l) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hl)
  have hfP {l} (hl : l ∈ aleph1In V) := apply_mem_codomain hff hl
  have hfω {l} (hl : l ∈ aleph1In V) := ((mem_powersetIn hω).mp (hfP hl)).2
  let First l X m k := Agrees g X m k ∧ ∀ k' ∈ k, ZFSet.pair l k' ∈ A → ¬Agrees g X m k'
  let A' := ZFSet.pairSep (fun l k ↦ ZFSet.pair l k ∈ A ∧ ∃ X ∈ powersetIn V ZFSet.omega.{u},
    ZFSet.pair l X ∈ f ∧ ∃ m ∈ ZFSet.omega.{u}, First l X m k) (aleph1In V) ZFSet.omega
  have hA' : A' ∈ V := pairSep_mem (by unfold First Agrees; zfdef) h1 hω
  have hAi {l k} : ZFSet.pair l k ∈ A' ↔ l ∈ aleph1In V ∧ k ∈ ZFSet.omega ∧
      ZFSet.pair l k ∈ A ∧ ∃ m : ℕ, First l (apply f l) (zfNat m) k := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h, X, -, hX, m, hm, h'⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain rfl := (isFunction_of_isFunc hff).2 _ _ _ hX (hfp h₁)
      exact ⟨h₁, h₂, h, m, h'⟩
    · exact fun ⟨h₁, h₂, h, m, h'⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h, _, hfP h₁,
        hfp h₁, _, zfNat_mem_omega m, h'⟩
  have hsub : A' ⊆ A := fun z hz ↦ by
    obtain ⟨_, -, _, -, rfl, h, -⟩ := ZFSet.mem_pairSep.mp hz
    exact h
  -- For large `m` no small number codes a sequence agreeing with `X` below `m`.
  have hsmall (X : ZFSet.{u}) (K : ℕ) : ∀ᶠ m : ℕ in Filter.atTop, ∀ k < K,
      ¬Agrees g X (zfNat m) (zfNat k) := by
    have : ∀ᶠ m : ℕ in Filter.atTop, ∀ k ∈ Finset.range K, ¬Agrees g X (zfNat m) (zfNat k) := by
      refine (Filter.eventually_all_finset _).mpr fun k _ ↦ ?_
      obtain ⟨m, hm⟩ := exists_not_agrees hg (zfNat k)
      filter_upwards [Filter.eventually_ge_atTop m] with m' hm' h
      exact hm X (h.anti (zfNat_subset_iff.mpr hm'))
    filter_upwards [this] with m hm k hk
    exact hm k (Finset.mem_range.mpr hk)
  -- The rows converge.
  have hconv {l} (hl : l ∈ aleph1In V) (n : ℕ) : ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair l (zfNat k) ∈ A' → Agrees g (apply f l) (zfNat n) (zfNat k) := by
    have : ∀ᶠ k : ℕ in Filter.atTop, ∀ m ∈ Finset.range n, ZFSet.pair l (zfNat k) ∈ A →
        ¬First l (apply f l) (zfNat m) (zfNat k) := by
      refine (Filter.eventually_all_finset _).mpr fun m _ ↦ ?_
      by_cases hex : ∃ k : ℕ, ZFSet.pair l (zfNat k) ∈ A ∧
          First l (apply f l) (zfNat m) (zfNat k)
      · obtain ⟨k, hkA, hk⟩ := hex
        filter_upwards [Filter.eventually_gt_atTop k] with k' hk' _ h
        exact h.2 _ (zfNat_mem_iff.mpr hk') hkA hk.1
      · exact .of_forall fun k h h' ↦ hex ⟨k, h, h'⟩
    filter_upwards [this] with k hk hkA
    obtain ⟨-, -, hkA, m, hm⟩ := hAi.mp hkA
    refine hm.1.anti (zfNat_subset_iff.mpr ?_)
    by_contra hmn
    exact hk m (Finset.mem_range.mpr (by omega)) hkA hm
  refine ⟨A', hA', hsub, ⟨hT.1, fun i hi ↦ ?_, fun i hi j hj ↦ ?_, fun l hl M hM ↦ ?_,
    hT.2.2.2.2⟩, fun l hl F hF hFl ↦ ?_⟩
  · obtain ⟨m, hm, h⟩ := hT.2.1 i hi
    exact ⟨m, hm, fun k hk hmk hkA ↦ h k hk hmk (hsub hkA)⟩
  · obtain ⟨m, hm, h⟩ := hT.2.2.1 i hi j hj
    exact ⟨m, hm, fun k hk hmk hkA ↦ h k hk hmk (hsub hkA)⟩
  · obtain ⟨M, rfl⟩ := mem_omega_iff.mp hM
    obtain ⟨m, hm⟩ := (hsmall (apply f l) M).exists
    obtain ⟨c, hc, hcW⟩ := exists_cone hW (apply f l) m
    have hex : ∃ k : ℕ, ZFSet.pair l (zfNat k) ∈ A ∧ Agrees g (apply f l) (zfNat m) (zfNat k) := by
      obtain ⟨k, hk, -, hkA, hkW⟩ := hdense l hl c hc ∅ ZFSet.omega_zero
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, hkA, (hcW _).mp hkW⟩
    classical
    obtain ⟨hkA, hkm⟩ := Nat.find_spec hex
    refine ⟨_, zfNat_mem_omega (Nat.find hex), zfNat_subset_iff.mpr ?_, hAi.mpr ⟨hl,
      zfNat_mem_omega _, hkA, m, hkm, fun k' hk' hkA' h ↦ ?_⟩⟩
    · by_contra hlt
      exact hm _ (by omega) hkm
    · obtain ⟨k', hk', rfl⟩ := mem_zfNat_nat_iff.mp hk'
      exact Nat.find_min hex (zfNat_mem_iff.mp hk') ⟨hkA', h⟩
  · have hfar : ∀ᶠ m : ℕ in Filter.atTop, ∀ i ∈ F, ∀ k : ℕ, ZFSet.pair i (zfNat k) ∈ A' →
        ¬Agrees g (apply f l) (zfNat m) (zfNat k) := by
      refine (Filter.eventually_all_finite hF).mpr fun i hi ↦ ?_
      obtain ⟨hi1, hil⟩ := hFl i hi
      have hne : apply f i ≠ apply f l := fun h ↦
        hil (hfi i hi1 l hl _ (hfP hi1) (hfp hi1) (h ▸ hfp hl))
      obtain ⟨n, hn⟩ := exists_split hg (hfω hi1) (hfω hl) hne
      obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (hconv hi1 n)
      filter_upwards [hsmall (apply f l) K, Filter.eventually_ge_atTop n] with m hm hnm k hkA h
      rcases lt_or_ge k K with hkK | hkK
      · exact hm k hkK h
      · exact hn _ (hK k hkK hkA) (h.anti (zfNat_subset_iff.mpr hnm))
    obtain ⟨m, hm⟩ := hfar.exists
    obtain ⟨c, hc, hcW⟩ := exists_cone hW (apply f l) m
    refine ⟨c, hc, ev_iff.mpr ((hconv hl m).mono fun k hk hkA ↦ (hcW _).mpr (hk hkA)),
      fun i hi k hk hkA hkW ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact hm i hi k hkA ((hcW _).mp hkW)

/-- **The branching tower.** Under CH there are data for the coding forcing such that the rows of
`A` are separated by a countable family of sets. -/
theorem exists_branchingTower (hCH : CHIn V) :
    ∃ B A e P, Setting V B A e ∅ ∧ P ∈ V ∧ Separated (aleph1In V) A P := by
  obtain ⟨g, W, hWV, hW, hWi⟩ := exists_isCones (V := V)
  obtain ⟨B, hB, A, hA, hT, hdense⟩ := exists_denseTower hCH hWV hWi
  obtain ⟨A', hA', -, hT', hsep⟩ := exists_separated hW hA hT hdense
  obtain ⟨e, he, he'⟩ := exists_isCode (V := V)
  exact ⟨B, A', e, W, ⟨hB, hA', he, empty_mem V, he', hT'⟩, hWV, hsep⟩

end TopologyByExample.Forcing.BranchingTower
