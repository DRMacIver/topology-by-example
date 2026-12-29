/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Family
public import TopologyByExample.Forcing.Combinatorics.Splitting
import TopologyByExample.Forcing.Boolean.Expressions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.FreeHechler.Bridge
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.CCC

/-!
# A splitting family from pairs of generic filters

For each name for an infinite set of natural numbers, take an elementary submodel
containing the name. Suppose a single row can be flipped on a tail by passing
between two generics that agree on the submodel, through any given condition.
Then that row must attain both colours on the set unboundedly often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary ForcingPoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {T ξ g g' x y n : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The table reads zero at the given row and column. -/
@[expose] def ZeroBit (T g ξ n : ZFSet.{u}) : Prop :=
  ∃ p ∈ g, ZFSet.pair p (ZFSet.pair ξ (ZFSet.pair n ∅)) ∈ T

/-- Opposite bits in the two Cantor reals give opposite readings. -/
theorem flip_zeroBit (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y)
    (hr : Reads T g ξ x) (hr' : Reads T g' ξ y) (hn : n ∈ ZFSet.omega)
    (hd : apply x n ≠ apply y n) : ¬ (ZeroBit T g ξ n ↔ ZeroBit T g' ξ n) := by
  change ¬ ((∃ p ∈ g, _) ↔ ∃ p ∈ g', _)
  rw [← hr n hn _ zero_mem_two, ← hr' n hn _ zero_mem_two,
    pair_mem_iff_apply_eq hx hn, pair_mem_iff_apply_eq hy hn]
  intro he
  apply hd
  rcases mem_zfNat_two_iff.mp (apply_mem_codomain hx hn) with h | h
  · exact h.trans (he.mp h).symm
  rcases mem_zfNat_two_iff.mp (apply_mem_codomain hy hn) with h' | h'
  · exact (he.mpr h').trans h'.symm
  exact h.trans h'.symm

/-- Agreement on a prescribed countable elementary submodel is consistent
through any given condition with flipping a fixed row after a finite cutoff. -/
@[expose] def PairsForSplit (P : ForcingPoset M.carrier) (T : ZFSet.{u}) : Prop :=
  ∀ l : List ZFSet.{u}, (∀ z ∈ l, z ∈ M.carrier) →
    ∃ θ K, CountableElemModel M.carrier θ K ∧ (∀ z ∈ l, z ∈ K) ∧
      ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∃ G H, IsGeneric P G ∧ IsGeneric P H ∧
        p ∈ G ∧ p ∈ H ∧ (∀ q ∈ K, q ∈ G ↔ q ∈ H) ∧
          ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
            ¬ (ZeroBit T (genericSet P G) ξ n ↔ ZeroBit T (genericSet P H) ξ n)

private theorem colours (h : PairsForSplit P T) (ht : T ∈ M.carrier)
    (hc : HasCCC M.carrier P) (hg : IsGeneric P G) (τ : P.Name)
    (hx : IsInfiniteSubOmega (τ.eval hg)) :
    ∃ ξ ∈ aleph1In M.carrier, ∀ m ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega.{u},
      ∃ n ∈ τ.eval hg, m ∈ n ∧ (ZeroBit T (genericSet P G) ξ n ↔ b = ∅) := by
  obtain ⟨θ, K, hk, hl, ξ, hξ, hp⟩ := h
    [τ.code, P.P, P.le, P.one, powersetIn M.carrier P.P]
    (by simp [τ.mem, P.P_mem, P.le_mem, P.one_mem, powersetIn_mem P.P_mem])
  simp only [List.forall_mem_cons] at hl
  obtain ⟨hτ, hP, hr, ho, hpow, -⟩ := hl
  have k : ForcingModel P θ K := ⟨hk.toElemModel, hP, hr, ho, hk.member hpow⟩
  refine ⟨ξ, hξ, fun m hm b hb ↦ ?_⟩
  by_contra hno
  have bad : ∃ p ∈ G, ∀ L, ∀ hl : IsGeneric P L, p ∈ L →
      IsInfiniteSubOmega (τ.eval hl) ∧ ∀ n ∈ τ.eval hl, m ∈ n →
        ¬ (ZeroBit T (genericSet P L) ξ n ↔ b = ∅) := by
    have h1 := trans aleph1In_mem hξ
    have h2 : m ∈ M.carrier := trans omega_mem hm
    have h3 : b ∈ M.carrier := trans omega_mem hb
    have hcone := (cone% P [x := τ, i := P.checkName h1, s := P.checkName h2, g := P.genericName,
      t := P.checkName h3, a := P.checkName ht] in _V =>
        (x ⊆ ZFSet.omega ∧ ∀ k ∈ ZFSet.omega, ∃ n ∈ x, k ∈ n) ∧
          ∀ n ∈ x, s ∈ n → ¬ ((∃ p ∈ g, ZFSet.pair p (ZFSet.pair i (ZFSet.pair n ∅)) ∈ a) ↔
            t = ∅)) hg
    simp only [forcing_simps] at hcone
    exact hcone ⟨hx, fun _ hn hmn hh ↦ hno ⟨_, hn, hmn, hh⟩⟩
  obtain ⟨p, hpg, hbad⟩ := bad
  obtain ⟨L, R, hl, hr, hpl, hpr, heq, d, hd, hflip⟩ := hp p (hg.subset hpg)
  obtain ⟨u, huv, -⟩ := k.exists_bridge hc hl hr fun q hq ↦ (heq q hq).mp
  obtain ⟨hxl, hbl⟩ := hbad L hl hpl
  obtain ⟨j, hj, hj'⟩ := exists_omega_bound_finite (T := {m, d}) (by simp)
    (by simp [hm, hd])
  obtain ⟨n, hn, hjn⟩ := hxl.2 _ hj
  have hn' := hxl.1 hn
  have hmn := (isOrdinal_omega.mem hn').isTransitive.mem_trans (hj' m (by simp)) hjn
  have hdn := (isOrdinal_omega.mem hn').isTransitive.mem_trans (hj' d (by simp)) hjn
  have htl : τ.eval hl ∈ genericSubmodel P K L :=
    (mem_genericSubmodel_iff P hl.one_mem).mpr ⟨_, hτ, τ.isName, rfl⟩
  have hnr := (u.mem (u.source.omega_sub hn') htl).mp hn
  change u.map n ∈ u.map (val L τ.code) at hnr
  rw [u.fixed_omega hn', huv _ hτ τ.isName] at hnr
  have hbr := (hbad R hr hpr).2 n hnr hmn
  have hbn := hbl n hn hmn
  exact hflip n hn' hdn (by tauto)

/-- Flipping one row past a finite cutoff gives a splitting family of size
at most the ground first uncountable cardinal. -/
theorem PairsForSplit.splitting (h : PairsForSplit P T) (ht : T ∈ M.carrier)
    (hc : HasCCC M.carrier P) (hg : IsGeneric P G) :
    SplittingNumberEqAleph1In (M.extend P hg).carrier := by
  let V := (M.extend P hg).carrier
  let g := genericSet P G
  have hs : M.carrier ⊆ V := subset_genericExtension P hg.one_mem
  have ho : aleph1In M.carrier ∈ V := hs aleph1In_mem
  have hv := hs ht
  have hgv : g ∈ V := genericSet_mem_genericExtension P hg.toIsFilter
  let R (i S : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, n ∈ S ↔ ZeroBit T g i n
  obtain ⟨F, hF, hFf, hR⟩ := exists_selector_of_definable ho (powersetIn_mem omega_mem)
    (P := R) (by unfold R ZeroBit; zfdef) fun i hi ↦ by
      have hiv := trans ho hi
      have hu : ZFSet.sep (ZeroBit T g i) ZFSet.omega ∈ V :=
        sep_mem_of_definable (by unfold ZeroBit; zfdef) omega_mem
      refine ⟨_, (mem_powersetIn omega_mem).mpr ⟨hu, ZFSet.sep_subset⟩, fun n hn ↦ ?_⟩
      simp only [ZFSet.mem_sep, and_iff_right hn]
  have hr := ran_mem hF
  have hS := sep_mem_of_definable definable1_infiniteSubOmega hr
  refine ⟨_, hS, fun _ h ↦ (ZFSet.mem_sep.mp h).2, ?_, fun X hx hX ↦ ?_⟩
  · rw [ccc_aleph1In_eq M P hc hg]
    exact hasInjectionIn_trans hS hr ho (hasInjectionIn_of_subset hS ZFSet.sep_subset)
      (hasInjectionIn_ran_of_func ho hF hFf)
  obtain ⟨τ, rfl⟩ := (Name.mem_extension_iff hg).mp ((mem_powersetIn omega_mem).mp hx).1
  obtain ⟨ξ, hξ, col⟩ := colours h ht hc hg τ hX
  let S := apply F ξ
  have hm : S ∈ ran F := mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hFf hξ⟩
  have hb : S ⊆ ZFSet.omega := ((mem_powersetIn omega_mem).mp (apply_mem_codomain hFf hξ)).2
  have left : IsInfiniteSubOmega (τ.eval hg ∩ S) := by
    refine ⟨fun _ hx ↦ hX.1 (ZFSet.mem_inter.mp hx).1, fun m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, he⟩ := col m hm ∅ ZFSet.omega_zero
    exact ⟨n, ZFSet.mem_inter.mpr ⟨hn, (hR _ hξ n (hX.1 hn)).mpr (he.mpr rfl)⟩, hmn⟩
  have inf : IsInfiniteSubOmega S := left.mono_almost
    (.of_subset fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) hb
  refine ⟨S, ZFSet.mem_sep.mpr ⟨hm, inf⟩, left, fun _ hx ↦ hX.1 (ZFSet.mem_sdiff.mp hx).1,
    fun m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, he⟩ := col m hm (zfNat 1) (zfNat_mem_omega 1)
  exact ⟨n, ZFSet.mem_sdiff.mpr ⟨hn, fun hs ↦
    zfNat_one_ne_empty (he.mp ((hR _ hξ n (hX.1 hn)).mp hs))⟩, hmn⟩

/-- Version for a family of Cantor reals which can be read from the table
in each generic extension. -/
theorem splitting_of_rows (ht : T ∈ M.carrier) (hc : HasCCC M.carrier P)
    (hf : ∀ G, ∀ hg : IsGeneric P G, ∃ U,
      FamilyIn T (genericSet P G) (aleph1In M.carrier) U (M.extend P hg).carrier)
    (hp : ∀ l : List ZFSet.{u}, (∀ z ∈ l, z ∈ M.carrier) →
      ∃ θ K, CountableElemModel M.carrier θ K ∧ (∀ z ∈ l, z ∈ K) ∧
        ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∃ G H, ∃ hg : IsGeneric P G, ∃ hh : IsGeneric P H,
          p ∈ G ∧ p ∈ H ∧ (∀ q ∈ K, q ∈ G ↔ q ∈ H) ∧
          ∀ U, FamilyIn T (genericSet P G) (aleph1In M.carrier) U (M.extend P hg).carrier →
          ∀ U', FamilyIn T (genericSet P H) (aleph1In M.carrier) U' (M.extend P hh).carrier →
            ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
              apply (apply U ξ) n ≠ apply (apply U' ξ) n)
    (hg : IsGeneric P G) : SplittingNumberEqAleph1In (M.extend P hg).carrier := by
  refine PairsForSplit.splitting ?_ ht hc hg
  intro l hl
  obtain ⟨θ, K, hk, hl, ξ, hξ, h⟩ := hp l hl
  refine ⟨θ, K, hk, hl, ξ, hξ, fun p hp ↦ ?_⟩
  obtain ⟨L, R, hL, hR, hpl, hpr, heq, hflip⟩ := h _ hp
  obtain ⟨U, hu⟩ := hf L hL
  obtain ⟨U', hu'⟩ := hf R hR
  obtain ⟨m, hm, hd⟩ := hflip U hu U' hu'
  exact ⟨L, R, hL, hR, hpl, hpr, heq, m, hm, fun n hn hmn ↦
    flip_zeroBit (mem_cantorRealsIn.mp (apply_mem_codomain hu.2.1.1 hξ)).2
      (mem_cantorRealsIn.mp (apply_mem_codomain hu'.2.1.1 hξ)).2
      (hu.2.2 ξ hξ) (hu'.2.2 ξ hξ) hn (hd n hn hmn)⟩

end TopologyByExample.Forcing.FreeQSet
