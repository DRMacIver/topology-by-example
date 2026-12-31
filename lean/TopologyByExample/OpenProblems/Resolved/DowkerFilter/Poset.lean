/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Statement
public import TopologyByExample.Forcing.RestrictedMartin.Covers

/-!
# Countable bit conditions

Use the reverse inclusion order on the countable partial functions to
two. It is countably closed and, under CH, satisfies the ℵ₂-chain
condition. Its generic union is a function.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowkerFilter.Internal

open TransitiveModel

variable {M N G : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {K p q : ZFSet.{u}}

/-- Conditions are countable partial bit assignments. -/
def poset (hk : K ∈ M) : ForcingPoset M :=
  supersetPoset (cntPartialFunsIn_mem hk (zfNat_mem 2))
    (empty_mem_cntPartialFunsIn hk (zfNat_mem 2)) fun _ _ ↦ ZFSet.empty_subset _

theorem mem_poset (hk : K ∈ M) :
    p ∈ (poset hk).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod K (zfNat 2) ∧ IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn hk (zfNat_mem 2)

theorem le_iff (hk : K ∈ M) :
    (poset hk).Le p q ↔ p ∈ (poset hk).P ∧ q ∈ (poset hk).P ∧ q ⊆ p :=
  supersetPoset_le

theorem cc (hk : K ∈ M) (hc : CHIn M) : HasAleph2CC M (poset hk) :=
  (hasKappaCC_aleph2In_iff _).mp (hasKappaCC_of_partial_functions omega_mem
    isCardinalIn_omega subset_rfl hc (zfNat_mem 2) (hasInjectionIn_of_subset (zfNat_mem 2)
      ((isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)).trans omega_subset_aleph1In))
    (mem_poset hk) (le_iff hk))

theorem closed (hk : K ∈ M) : IsCountablyClosedIn M (poset hk) :=
  (isCountablyClosedIn_iff_isSigmaClosed _).mpr ((ClosedBelow.of_partial_functions omega_mem
    isCardinalIn_omega subset_rfl (mem_poset hk) (le_iff hk)).sigma omega_mem_aleph1In)

theorem dom_subset (hp : p ⊆ ZFSet.prod K (zfNat 2)) : dom p ⊆ K := by
  intro x hx
  obtain ⟨y, hy⟩ := mem_dom.mp hx
  exact (ZFSet.pair_mem_prod.mp (hp hy)).1

theorem countable_graph (hp : p ∈ M) (hpK : p ⊆ ZFSet.prod K (zfNat 2))
    (hc : IsCountableIn M (dom p)) : IsCountableIn M p := by
  have h2 : zfNat.{u} 2 ∈ M := zfNat_mem 2
  refine isCountableIn_of_subset hp (prod_mem (dom_mem hp) h2) ?_
    (isCountableIn_prod (dom_mem hp) h2 hc
      (hasInjectionIn_of_subset h2 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))))
  intro z hz
  obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hpK hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, hy⟩

theorem mem_of_extension (ho : OmegaCovers M N) (hk : K ∈ M)
    (hp : p ∈ cntPartialFunsIn N K (zfNat 2)) : p ∈ (poset hk).P := by
  obtain ⟨hp, hpk, hf, hc⟩ := (mem_cntPartialFunsIn (ho.subset hk) (zfNat_mem 2)).mp hp
  exact (mem_poset hk).mpr
    ⟨(ho.countable_mem (prod_mem hk (zfNat_mem 2)) hp hpk (countable_graph hp hpk hc)).1,
      hpk, hf, (ho.countable_mem hk (dom_mem hp) (dom_subset hpk) hc).2⟩

theorem cnt_eq (ho : OmegaCovers M N) (hk : K ∈ M) :
    cntSubsetsIn N K = cntSubsetsIn M K := by
  ext x
  rw [mem_cntSubsetsIn (ho.subset hk), mem_cntSubsetsIn hk]
  refine ⟨fun ⟨hx, hs, hc⟩ ↦ ?_, fun ⟨hx, hs, f, hf, hi⟩ ↦
    ⟨ho.subset hx, hs, f, ho.subset hf, hi⟩⟩
  obtain ⟨hm, hc⟩ := ho.countable_mem hk hx hs hc
  exact ⟨hm, hs, hc⟩

variable {hk : K ∈ M}

theorem union_mem_poset (hg : IsGeneric (poset hk) G) (hp : p ∈ G) (hq : q ∈ G) :
    p ∪ q ∈ (poset hk).P := by
  obtain ⟨r, hr, hp', hq'⟩ := hg.directed hp hq
  obtain ⟨hpM, -, -, hc⟩ := (mem_poset hk).mp (hg.subset hp)
  obtain ⟨hqM, -, -, hd⟩ := (mem_poset hk).mp (hg.subset hq)
  obtain ⟨-, hrs, hf, -⟩ := (mem_poset hk).mp (hg.subset hr)
  have hs : p ∪ q ⊆ r := fun _ h ↦ (ZFSet.mem_union.mp h).elim
    (fun hz ↦ ((le_iff hk).mp hp').2.2 hz) (fun hz ↦ ((le_iff hk).mp hq').2.2 hz)
  refine (mem_poset hk).mpr ⟨union_mem hpM hqM, hs.trans hrs,
    ⟨fun z hz ↦ hf.1 z (hs hz), fun x y y' hy hy' ↦ hf.2 x y y' (hs hy) (hs hy')⟩, ?_⟩
  have he : dom (p ∪ q) = dom p ∪ dom q := by
    ext x
    simp only [mem_dom, ZFSet.mem_union, exists_or]
  rw [he]
  exact isCountableIn_union (dom_mem hpM) (dom_mem hqM) hc hd

theorem generic_function (hg : IsGeneric (poset hk) G) :
    IsFunction (ZFSet.sUnion (genericSet (poset hk) G)) := by
  constructor
  · intro z hz
    obtain ⟨r, hr, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_poset hk).mp ((mem_genericSet hg.subset).mp hr |> hg.subset)).2.2.1.1 z hz
  · intro x y z hy hz
    obtain ⟨p, hp, hy⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨q, hq, hz⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed
      ((mem_genericSet hg.subset).mp hp) ((mem_genericSet hg.subset).mp hq)
    exact ((mem_poset hk).mp (hg.subset hr)).2.2.1.2 x y z
      (((le_iff hk).mp hrp).2.2 hy) (((le_iff hk).mp hrq).2.2 hz)

end TopologyByExample.Forcing.DowkerFilter.Internal
