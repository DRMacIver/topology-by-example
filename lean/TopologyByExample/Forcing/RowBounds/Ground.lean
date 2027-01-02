/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Preservation.Continuum
public import TopologyByExample.Forcing.RowBounds.Lists
import TopologyByExample.Forcing.Cardinals.CofinalRepetitions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Lists of earlier ordinals in the ground model and its ccc extensions

Under CH, enumerate the countable sequences from `ω₂` with cofinal repetitions.
Replacing entries that are too large by zero leaves arbitrarily late copies of
every sequence. In a ccc extension these lists still cover each new sequence
cofinally often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- Read a table of sequences, replacing entries outside their row ordinal by zero. -/
private theorem truncate {V : Set ZFSet.{u}} [TransitiveModel V] {C : ZFSet.{u}} (hC : C ∈ V) :
    let κ := aleph2In V
    ∃ e ∈ funsIn V (ZFSet.prod κ ZFSet.omega) κ, ∀ s ∈ κ, ∀ n ∈ ZFSet.omega,
      (s ∉ ZFSet.omega → apply e (ZFSet.pair s n) ∈ s) ∧
      (apply (apply C s) n ∈ s → apply e (ZFSet.pair s n) = apply (apply C s) n) := by
  intro κ
  have hκ : κ ∈ V := aleph2In_mem
  let R (z y : ZFSet.{u}) := ∀ s ∈ κ, ∀ n ∈ ZFSet.omega, z = ZFSet.pair s n →
    (s ∉ ZFSet.omega → y ∈ s) ∧ (apply (apply C s) n ∈ s → y = apply (apply C s) n)
  have hR : Definable2 V R := by unfold R; zfdef
  have ht : ∀ z ∈ ZFSet.prod κ ZFSet.omega, ∃ y ∈ κ, R z y := by
    intro z hz
    obtain ⟨s, hs, n, _, rfl⟩ := ZFSet.mem_prod.mp hz
    by_cases h : apply (apply C s) n ∈ s
    · refine ⟨_, isOrdinal_aleph2In.isTransitive _ hs h, ?_⟩
      intro t _ m _ he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨fun _ ↦ h, fun _ ↦ rfl⟩
    refine ⟨∅, omega_subset_alephNatIn 2 ZFSet.omega_zero, ?_⟩
    intro t _ m _ he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨fun hs' ↦ ((isOrdinal_aleph2In.mem hs).mem_or_subset isOrdinal_omega).resolve_left
      hs' ZFSet.omega_zero, fun hv ↦ (h hv).elim⟩
  obtain ⟨e, he, hf, heq⟩ := exists_selector_of_definable (prod_mem hκ omega_mem) hκ hR ht
  exact ⟨e, (mem_funsIn (prod_mem hκ omega_mem) hκ).mpr ⟨he, hf⟩, fun s hs n hn ↦
    heq _ (ZFSet.pair_mem_prod.mpr ⟨hs, hn⟩) s hs n hn rfl⟩

/-- Under CH the natural numbers label the base, and every sequence from `ω₂`
occurs exactly at arbitrarily late indices of a table of earlier labels. -/
theorem exists_lists (M : CTM.{u}) (hch : CHIn M.carrier) :
    let V := M.carrier
    let κ := aleph2In V
    ∃ b ∈ funsIn V ZFSet.omega κ, (∀ n ∈ ZFSet.omega, apply b n = n) ∧
      ∃ e ∈ funsIn V (ZFSet.prod κ ZFSet.omega) κ, Earlier κ b e ∧ ExactIn V κ e := by
  intro V κ
  have hκ : κ ∈ V := aleph2In_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨C, hC, hrep⟩ := exists_cofinal_repetitions (funsIn_mem hω hκ)
    (hasInjectionIn_funsIn_omega_aleph2_of_ch hch)
  obtain ⟨e, he, ht⟩ := truncate hC
  refine ⟨idFunc ZFSet.omega, (mem_funsIn hω hκ).mpr ⟨idFunc_mem hω,
    isFunc_mono (isBijection_idFunc _).1.1 (omega_subset_alephNatIn 2)⟩,
    fun _ hn ↦ apply_idFunc hn, e, he, ?_, ?_⟩
  · intro s hs hbase n hn
    exact (ht s hs n hn).1 fun h ↦ hbase s h (apply_idFunc h)
  intro f hf a ha
  obtain ⟨hfV, hfn⟩ := (mem_funsIn hω hκ).mp hf
  obtain ⟨hreg, hωκ⟩ := isRegularCardinalIn_alephNatIn (M := V) 1
  obtain ⟨β, hβ, hb⟩ := hreg.2.2 _ hωκ f hfV hfn
  have hi := union_mem_of_isOrdinal isOrdinal_aleph2In (isLimitOrdinal_aleph2In.2.2 a ha) hβ
  obtain ⟨s, hs, his, hsf⟩ := hrep f hf _ hi
  refine ⟨s, hs, his (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))), fun n hn ↦ ?_⟩
  have hval := (ht s hs n hn).2
  rw [hsf] at hval
  exact hval (his (ZFSet.mem_union.mpr (.inr (hb n hn))))

/-- Ground lists which cover every sequence arbitrarily late retain this property
after ccc forcing, since the range of each new sequence has a countable ground cover. -/
theorem covers_extension (M : CTM.{u}) (P : ForcingPoset M.carrier) (hc : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {e : ZFSet.{u}}
    (h : CoversIn M.carrier (aleph2In M.carrier) e) :
    CoversIn (M.extend P hG).carrier (aleph2In M.carrier) e := by
  intro u hu a ha
  have hκ := aleph2In_mem (M := M.carrier)
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  obtain ⟨hu', huf⟩ := (mem_funsIn omega_mem (hsub hκ)).mp hu
  obtain ⟨F, hF, hf, hd, hs, hm⟩ := ccc_countable_approx M P hc hG omega_mem hκ hu' huf
  let S := ZFSet.sUnion (ran F)
  have hS : S ∈ M.carrier := sUnion_mem (ran_mem hF)
  have hcnt : IsCountableIn M.carrier S :=
    hasInjectionIn_sUnion_of_indexed_countable omega_mem hasInjectionIn_omega_prod_omega
      hF hf hd fun n hn ↦ (hs n hn).2
  have hSk : S ⊆ aleph2In M.carrier := by
    intro y hy
    obtain ⟨r, hr, hy⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨n, hn, rfl⟩ := (mem_ran_iff hf).mp hr
    exact (hs n (hd ▸ hn)).1 hy
  have hmem (n) (hn : n ∈ ZFSet.omega) : apply u n ∈ S :=
    ZFSet.mem_sUnion.mpr ⟨_, (mem_ran_iff hf).mpr ⟨n, hd.symm ▸ hn, rfl⟩, hm n hn⟩
  obtain ⟨v, hv, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn hS hκ hSk hcnt
    (hmem _ ZFSet.omega_zero)
  obtain ⟨s, hs, has, hcov⟩ := h v hv a ha
  refine ⟨s, hs, has, fun n hn ↦ ?_⟩
  have hvf := ((mem_funsIn omega_mem hκ).mp hv).2
  obtain ⟨m, hm, heq⟩ := (mem_ran_iff (isFunction_of_isFunc hvf)).mp (hr.symm ▸ hmem n hn)
  rw [heq]
  exact hcov m (dom_eq_of_isFunc hvf ▸ hm)

end TopologyByExample.Forcing.RowBounds
