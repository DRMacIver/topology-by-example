/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.FiniteClosure
public import TopologyByExample.Forcing.Internal.Closure
public import TopologyByExample.Forcing.Internal.BasicFormula

/-!
# Normality and point closures in ZF

The normality hypotheses in the catalogue do not include a separation
axiom. Perfect normality alone guarantees that any two points in a
singleton closure have the same open neighbourhoods. A closed singleton
is used only where T₁ is explicitly assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x y U V A B : ZFSet.{u}}

namespace Space

@[simp] theorem Part.compl_compl (A : S.Part) : Aᶜᶜ = A := by
  ext x
  simp

/-- A singleton without imposing any separation condition on the topology. -/
def one (S : Space M) (hx : x ∈ S.carrier) : S.Part :=
  ⟨{x}, singleton_mem (trans S.carrier_mem hx), fun _ hy ↦ (ZFSet.mem_singleton.mp hy).symm ▸ hx⟩

theorem mem_one (hx : x ∈ S.carrier) : x ∈ (S.one hx).val := ZFSet.mem_singleton.mpr rfl

theorem open_compl_closed (hu : U ∈ S.opens) : (S.openPart hu)ᶜ.IsClosed := by
  rw [Part.IsClosed, Part.compl_compl]
  exact hu

end Space

theorem T1.closed (h : T1 S.carrier S.opens) (hx : x ∈ S.carrier) : (S.one hx).IsClosed := by
  refine S.open_of_nhds (S.one hx)ᶜ.mem fun y hy ↦ ?_
  obtain ⟨hy, hn⟩ := ZFSet.mem_sdiff.mp hy
  obtain ⟨U, hu, hyu, hxu⟩ := h y hy x hx (mt ZFSet.mem_singleton.mpr hn)
  exact ⟨U, hu, hyu, fun _ hz ↦ ZFSet.mem_sdiff.mpr ⟨S.topology.subset hu hz,
    fun he ↦ hxu (ZFSet.mem_singleton.mp he ▸ hz)⟩⟩

theorem Normal.hausdorff (h : Normal M S.carrier S.opens) (ht : T1 S.carrier S.opens) :
    Hausdorff S.carrier S.opens := by
  intro x hx y hy hn
  obtain ⟨U, hu, V, hv, hs, ht', hd⟩ := h _ (S.one hx).mem_power _ (S.one hy).mem_power
    (ht.closed hx) (ht.closed hy) (fun _ h k ↦
      hn ((ZFSet.mem_singleton.mp h).symm.trans (ZFSet.mem_singleton.mp k)))
  exact ⟨U, hu, hs (Space.mem_one hx), V, hv, ht' (Space.mem_one hy), hd⟩

theorem Normal.shrink_closed (h : Normal M S.carrier S.opens) {D : S.Part}
    (hd : D.IsClosed) (hu : U ∈ S.opens) (hs : D.val ⊆ U) :
    ∃ V ∈ S.opens, D.val ⊆ V ∧ ∀ y ∈ S.carrier, Adherent S.opens V y → y ∈ U := by
  let E := (S.openPart hu)ᶜ
  obtain ⟨V, hv, W, hw, hdv, hew, he⟩ := h D.val D.mem_power E.val E.mem_power hd
    (Space.open_compl_closed hu) (fun _ hy hy' ↦ (ZFSet.mem_sdiff.mp hy').2 (hs hy))
  refine ⟨V, hv, hdv, fun y hy hay ↦ ?_⟩
  by_contra hn
  obtain ⟨z, hz, hzw⟩ := hay W hw (hew (ZFSet.mem_sdiff.mpr ⟨hy, hn⟩))
  exact he _ hz hzw

/-- A point and every point adherent to it have identical neighbourhoods. -/
theorem PerfectlyNormal.closure_singleton (h : PerfectlyNormal M S.carrier S.opens)
    (hx : x ∈ S.carrier) (hu : U ∈ S.opens) (hxU : x ∈ U) :
    (S.one hx).closure.val ⊆ U := by
  intro y hy
  obtain ⟨hy, had⟩ := (S.one hx).mem_closure_val.mp hy
  by_contra hn
  let E := (S.openPart hu)ᶜ
  obtain ⟨B, hb, _, he⟩ := h.2 E.val E.mem_power (Space.open_compl_closed hu)
  have hs := ((mem_powersetIn S.opens_mem).mp hb).2
  have hye : y ∈ E.val := ZFSet.mem_sdiff.mpr ⟨hy, hn⟩
  have hxe : x ∈ E.val := by
    refine (he x hx).mpr fun V hv ↦ ?_
    obtain ⟨z, hz, hzV⟩ := had V (hs hv) ((he y hy).mp hye _ hv)
    exact ZFSet.mem_singleton.mp hz ▸ hzV
  exact (ZFSet.mem_sdiff.mp hxe).2 hxU

end TopologyByExample.Forcing.Internal
