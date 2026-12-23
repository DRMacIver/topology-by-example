/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Order
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TowerAutomorphisms.Dense
import TopologyByExample.Forcing.TowerAutomorphisms.Good

/-!
# Names of sets of natural numbers in iterations of tower forcings

Every set of natural numbers in the extension by a stage of the iteration has a countable name of
the kind used in promises. A condition in the generic filter decides finitely many values of the
sets named in finitely many promises. The permutations added by the iteration are onto.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}} {α β γ p C L : ZFSet.{u}}

/-- Every set of natural numbers in the extension has a countable name. -/
theorem exists_name (hα : B.Index α) (hK : IsGeneric (B.poset hα) K)
    (hC : C ∈ (N.extend _ hK).carrier) :
    ∃ ν ∈ cntSubsetsIn N.carrier (ZFSet.prod ZFSet.omega (fsDomain N.carrier α)),
      ∀ i, i ∈ ev K ν ↔ zfNat i ∈ C := by
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hP := fsDomain_mem (M := N.carrier) (B.index_mem hα)
  have hωP := prod_mem hω hP
  obtain ⟨E, hE, hmono, hCE⟩ := exists_decisions N _ hK hC hω
  have hQ : antichainsIn N.carrier (B.poset hα) ∈ N.carrier := antichainsIn_mem _
  have hle := (B.poset hα).le_mem
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hω hQ
    (P := fun n A ↦ (∀ t ∈ A, ZFSet.pair t n ∈ E) ∧ ∀ t ∈ fsDomain N.carrier α,
      ZFSet.pair t n ∈ E → ∃ s ∈ A, ∃ r ∈ fsDomain N.carrier α,
        ZFSet.pair r t ∈ (B.poset hα).le ∧ ZFSet.pair r s ∈ (B.poset hα).le) (by zfdef)
    fun n hn ↦ by
      have hnN := trans hω hn
      obtain ⟨A, hA, hAs, hAm⟩ := exists_max_antichain_in_subset (B.poset hα)
        (S := ZFSet.sep (fun t ↦ ZFSet.pair t n ∈ E) (fsDomain N.carrier α))
        (sep_mem_of_definable (by zfdef) hP) ZFSet.sep_subset
      refine ⟨A, hA, fun t ht ↦ (ZFSet.mem_sep.mp (hAs ht)).2, fun t ht htE ↦ ?_⟩
      obtain ⟨s, hs, r, hr, h1, h2⟩ := hAm t (ZFSet.mem_sep.mpr ⟨ht, htE⟩)
      exact ⟨s, hs, r, hr, h1, h2⟩
  have hFi := isFunction_of_isFunc hFf
  have hFA {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :=
    (mem_antichainsIn (B.poset hα)).mp (apply_mem_codomain hFf hn)
  have hFp {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply F n) ∈ F :=
    pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hn)
  let ν := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ A ∈ antichainsIn N.carrier (B.poset hα),
    ZFSet.pair n A ∈ F ∧ ∃ t ∈ A, x = ZFSet.pair n t)
      (ZFSet.prod ZFSet.omega (fsDomain N.carrier α))
  have hν : ν ∈ N.carrier := sep_mem_of_definable (by zfdef) hωP
  have hνm {n t : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n t ∈ ν ↔ t ∈ apply F n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hn, (hFA hn).2.1 h⟩, n, hn,
      _, apply_mem_codomain hFf hn, hFp hn, t, h, rfl⟩⟩
    rintro ⟨-, n', -, A, -, hA, t', ht', he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (apply_eq_of_mem hFi hA).symm ▸ ht'
  refine ⟨ν, (mem_cntSubsetsIn hωP).mpr ⟨hν, ZFSet.sep_subset, ?_⟩, fun i ↦ ?_⟩
  · refine CccPrecaliber.isCountableIn_of_cover (R := fun n x ↦ ∃ t ∈ fsDomain N.carrier α,
      x = ZFSet.pair n t) hω hν isCountableIn_omega (by zfdef) (fun n hn ↦ ?_) fun x hx ↦ ?_
    · have hnN := trans hω hn
      have hAN := (hFA hn).1
      refine CccPrecaliber.isCountableIn_of_injective (R := fun t x ↦ x = ZFSet.pair n t)
        (sep_mem_of_definable (by zfdef) hν) hAN
        (fsIter_hasCCC N B.mem B.func α hα _ hAN (hFA hn).2) (by zfdef) (fun x hx ↦ ?_) ?_
      · obtain ⟨hx, t, -, rfl⟩ := ZFSet.mem_sep.mp hx
        exact ⟨t, (hνm hn).mp hx, rfl⟩
      · rintro t - x - x' - rfl rfl
        rfl
    · obtain ⟨n, hn, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hx).1
      exact ⟨n, hn, t, ht, rfl⟩
  · have hi := zfNat_mem_omega.{u} i
    have hiN := trans hω hi
    rw [hCE _ hi]
    refine ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, ht, (hFs _ hi).1 t ((hνm hi).mp h)⟩, fun ⟨t, ht, h⟩ ↦ ?_⟩
    have hAN := (hFA hi).1
    obtain ⟨q, hq, ⟨s, hs, hqs⟩ | hno⟩ := hK.exists_or_forall_not
      (Q := fun q ↦ ∃ s ∈ apply F (zfNat i), ZFSet.pair q s ∈ (B.poset hα).le) (by zfdef)
    · exact ⟨s, hK.upward hq ((hFA hi).2.1 hs) hqs, (hνm hi).mpr hs⟩
    · obtain ⟨r, hr, hrt, hrq⟩ := hK.directed ht hq
      obtain ⟨s, hs, r', -, h1, h2⟩ := (hFs _ hi).2 r (hK.subset hr) (hmono _ _ _ hrt h)
      exact (hno r' ((B.poset hα).le_trans h1 hrq) ⟨s, hs, h2⟩).elim

/-- Finitely many statements forced by conditions in a generic filter are forced by one of its
conditions. -/
theorem exists_forces_all {P : ForcingPoset N.carrier} (hK : IsGeneric P K) {ι : Type*} {S : Set ι}
    (hS : S.Finite) {Φ : ι → Set ZFSet.{u} → Prop}
    (h : ∀ s ∈ S, ∃ u ∈ K, ∀ K', IsGeneric P K' → u ∈ K' → Φ s K') :
    ∃ u ∈ K, ∀ K', IsGeneric P K' → u ∈ K' → ∀ s ∈ S, Φ s K' := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨_, hK.one_mem, fun _ _ _ _ h ↦ h.elim⟩
  | @insert a S _ _ ih =>
    obtain ⟨u, hu, h1⟩ := ih fun s hs ↦ h s (.inr hs)
    obtain ⟨v, hv, h2⟩ := h a (.inl rfl)
    obtain ⟨w, hw, hwu, hwv⟩ := hK.directed hu hv
    refine ⟨w, hw, fun K' hK' hwK s hs ↦ ?_⟩
    rcases hs with rfl | hs
    · exact h2 K' hK' (hK'.upward hwK (hK.subset hv) hwv)
    · exact h1 K' hK' (hK'.upward hwK (hK.subset hu) hwu) s hs

/-- A condition in the generic filter decides whether a number is in the set with a given name. -/
private theorem exists_decides (hα : B.Index α) (hK : IsGeneric (B.poset hα) K) {ν : ZFSet.{u}}
    (hν : ν ∈ N.carrier) (i : ℕ) :
    ∃ u ∈ K, ∀ K', IsGeneric (B.poset hα) K' → u ∈ K' → (i ∈ ev K' ν ↔ i ∈ ev K ν) := by
  by_cases hi : i ∈ ev K ν
  · obtain ⟨t, ht, h⟩ := hi
    exact ⟨t, ht, fun K' _ htK ↦ ⟨fun _ ↦ ⟨t, ht, h⟩, fun _ ↦ ⟨t, htK, h⟩⟩⟩
  have hiN : zfNat.{u} i ∈ N.carrier := trans omega_mem (zfNat_mem_omega i)
  have hle := (B.poset hα).le_mem
  have hP := fsDomain_mem (M := N.carrier) (B.index_mem hα)
  obtain ⟨q, hq, ⟨t, htP, ht, hqt⟩ | hno⟩ := hK.exists_or_forall_not (Q := fun q ↦
    ∃ t ∈ fsDomain N.carrier α, ZFSet.pair (zfNat i) t ∈ ν ∧ ZFSet.pair q t ∈ (B.poset hα).le)
      (by zfdef)
  · exact (hi ⟨t, hK.upward hq htP hqt, ht⟩).elim
  · refine ⟨q, hq, fun K' hK' hqK ↦ ⟨fun ⟨t, htK, ht⟩ ↦ ?_, fun h ↦ (hi h).elim⟩⟩
    obtain ⟨r, -, hrq, hrt⟩ := hK'.directed hqK htK
    exact (hno r hrq ⟨t, hK'.subset htK, ht, hrt⟩).elim

/-- A condition in the generic filter decides the sets named in finitely many promises below a given
number. -/
theorem exists_agree (ok : D.Ok N.carrier) (hα : B.Index α) (hK : IsGeneric (B.poset hα) K)
    (hL : L ∈ D.X) (n : ℕ) :
    ∃ u ∈ K, ∀ K', IsGeneric (B.poset hα) K' → u ∈ K' → ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ∀ i < n,
      (i ∈ ev K' ν ↔ i ∈ ev K ν) := by
  obtain ⟨u, hu, h⟩ := exists_forces_all hK ((ok.finite L hL).prod (Set.finite_lt_nat n))
    (Φ := fun s K' ↦ ∀ ζ ν, s.1 = ZFSet.pair ζ ν → (s.2 ∈ ev K' ν ↔ s.2 ∈ ev K ν)) (by
      rintro ⟨x, i⟩ ⟨hx, -⟩
      obtain ⟨ζ, -, ν, rfl, -⟩ := ok.name L hL x hx
      obtain ⟨u, hu, h⟩ := exists_decides hα hK
        (trans (trans (trans (trans ok.X_mem hL) hx) (show {ζ, ν} ∈ ZFSet.pair ζ ν by
          simp [ZFSet.pair])) (show ν ∈ ({ζ, ν} : ZFSet.{u}) by simp)) i
      refine ⟨u, hu, fun K' hK' huK ζ' ν' he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h K' hK' huK)
  exact ⟨u, hu, fun K' hK' huK ζ ν hx i hi ↦ h K' hK' huK (_, i) ⟨hx, hi⟩ ζ ν rfl⟩

/-- Below each member of a generic filter there is a normal condition of large height in the
filter. -/
theorem exists_normal_mem (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) (hp : p ∈ K) (m : ℕ) :
    ∃ q ∈ K, (B.poset hα).Le q p ∧ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L q := by
  obtain ⟨Q, hQ, h⟩ := definable_normal ok hα m
  obtain ⟨q, hq, h', hqp⟩ := hK.meets_definable_denseBelow hp hQ fun r hr _ ↦ by
    obtain ⟨q, hq, hqr, -, hn⟩ := exists_normal_le ok ht hα
      (fun γ hγ ↦ good ok ht (B.index_subset hα hγ)) m hr
    exact ⟨q, hq, hqr, (h q hq).mpr hn⟩
  exact ⟨q, hq, hqp, (h q (hK.subset hq)).mp h'⟩

/-- The permutations of the iteration are onto. -/
theorem tow_surjective (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) (hγ : γ ∈ α) (x : ℕ) : ∃ i, tow D K γ i x := by
  obtain ⟨p, hp, hγp⟩ : ∃ p ∈ K, γ ∈ dom p := by
    have hγN := trans (B.index_mem hα) hγ
    obtain ⟨q, hq, h, -⟩ := hK.meets_definable_denseBelow hK.one_mem (Q := fun q ↦ γ ∈ dom q)
      (by zfdef) fun q hq _ ↦ by
        obtain ⟨r, hr, hrq, -, h⟩ := exists_larger ht hα hq (Set.finite_singleton γ)
          (Set.singleton_subset_iff.mpr hγ)
        exact ⟨r, hr, hrq, h γ rfl⟩
    exact ⟨q, hq, h⟩
  obtain ⟨q, hq, hqp, n, hn, L, hL⟩ := exists_normal_mem ok ht hα hK hp (x + 1)
  have hγq := dom_of_le hα hqp hγp
  obtain ⟨i, -, h⟩ := (hL.stem γ hγq).cut.exists_preimage (hL.stem γ hγq).toInj
    (show x < n by omega)
  exact ⟨i, hL.sub_tow hq hγq i x h⟩

end TopologyByExample.Forcing.Tower
