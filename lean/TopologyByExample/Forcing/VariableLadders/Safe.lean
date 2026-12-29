/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Filling
public import TopologyByExample.Forcing.VariableLadders.Refusals
public import TopologyByExample.Forcing.VariableLadders.Paint

/-!
# Protection of the new strip

Before the selected position all newly set values are high. At the
selected position the two colours agree. The bound written into
the receipt prevents any changes past this position.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {a b B p q r u t w e i j m : ZFSet.{u}}

/-- New assignments on one strip are safe, using q for colour decisions. -/
def Edges.Safe (D : Edges.{u}) (B a e q r p : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega, mark a (D.tip e i) v ∈ p →
    mark a (D.tip e i) v ∈ r ∨ D.cut e i ∈ v ∨ Same B a q e (D.tip e i)

theorem Edges.Valid.after (h : D.Valid V) (he : e ∈ D.E) (hi : i ∈ ZFSet.omega)
    (hj : j ∈ ZFSet.omega) (hij : i ∈ j) : D.tip e (insert i i) ⊆ D.tip e j := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hj
  rcases Nat.eq_or_lt_of_le (Nat.succ_le_of_lt (zfNat_mem_iff.mp hij)) with rfl | hlt
  · exact fun _ hx ↦ hx
  exact ((isOrdinal_aleph1In.mem (h.sub he)).mem (h.tip_lt he hj)).subset_of_mem
    (h.increasing _ he _ (zfNat_mem_omega (n+1)) _ hj (zfNat_mem_iff.mpr hlt))

theorem Extra.safe (hx : Extra V B a r w (D.past e i) (D.tip e i) m u)
    (h : D.Valid V) (he : e ∈ D.E) (hi : i ∈ ZFSet.omega) (hm : m ∈ D.tip e (insert i i))
    (hq : Says B a q e w) (hsub : part V u a ⊆ q)
    (hp : IsFunction p) (hu : u ⊆ p) (hn : Near a (D.tip e i) u p) :
    D.Safe B a e q r p := by
  have ho := isOrdinal_aleph1In.mem (h.sub he)
  intro j hj v hv ht
  have hj' := h.tip_lt he hj
  have hw := isOrdinal_aleph1In.subset_of_mem (h.sub he) hj'
  rcases (isOrdinal_omega.mem hj).mem_trichotomous (isOrdinal_omega.mem hi) with hji | rfl | hij
  · obtain ⟨k, _, hk, hs⟩ := hx.2.1 _ hw _ (h.cut_nat he hj) ((h.past_image he hi).1 _ hji)
    rw [hp.2 _ _ _ ht (hu hk)]
    exact hs.imp_right Or.inl
  · exact .inr (.inr ((hx.1.mono hsub).same hq))
  · have hu' := (hn.mark ht).resolve_right fun h' ↦
      ZFSet.mem_asymm (h.increasing _ he _ hi _ hj hij) h'.2
    have hlt := (ho.mem (h.tip_lt he (next_nat hi))).subset_of_mem hm (hx.2.2 _ hw _ hv hu')
    exact (ZFSet.mem_irrefl _ (h.after he hi hj hij hlt)).elim

theorem Edges.Protected.history (hh : D.Protected e {a} r p)
    (h : D.Valid V) (he : e ∈ D.E) (hi : i ∈ ZFSet.omega) (hf : Filled p a (D.tip e i)) :
    Covers V a r p (D.past e i) := by
  intro y _ k _ hk
  obtain ⟨j, hj, hz⟩ := (h.past_image he hi).2 _ hk
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
  have hj' := isOrdinal_omega.subset_of_mem hi hj
  obtain ⟨v, hv, hp⟩ := hf _ (h.increasing _ he _ hj' _ hi hj)
  exact ⟨v, hv, hp, hh _ (ZFSet.mem_singleton.mpr rfl) _ hj' _ hv hp⟩

end TopologyByExample.Forcing.VariableLadders
