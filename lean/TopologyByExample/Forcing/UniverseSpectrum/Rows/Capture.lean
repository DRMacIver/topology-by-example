/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Bounds
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PowerBase
public import TopologyByExample.Forcing.Boolean.Lottery.Selection
import TopologyByExample.Forcing.Capture.Mixed.Final.Models
import TopologyByExample.Forcing.Capture.Models.QSetNoTree
import TopologyByExample.Forcing.Capture.Models.SignedNoTree
import TopologyByExample.Forcing.Capture.Models.Trees
import TopologyByExample.Forcing.Capture.Signs.Small.Model
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PowerCollapse.Realised
import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Sentence

/-!
# Uniform recipes for the eight capture models

The capture iterations work over any ground with diamond, given the value of `2^ℵ₁`. For large
power use the ground of `builds_powerBase`. For an uncountable Q-set first add `ℵ₂` subsets of
`ω₁`, which gives diamond with `2^ℵ₁ = ℵ₂`. The closed profile sentences turn the finite
histories into uniform forcing steps.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Adding subsets of `ω₁` splits every condition whenever the index set is nonempty. -/
private theorem addOmega1Poset_splits {M : Set ZFSet.{u}} [TransitiveModel M] {κ α : ZFSet.{u}}
    (hκ : κ ∈ M) (hα : α ∈ κ) : (addOmega1Poset M κ hκ).Splits := by
  intro p hp
  obtain ⟨hpM, hsub, hfn, hcnt⟩ := (mem_addOmega1Poset_P hκ).mp hp
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hαM : α ∈ M := trans hκ hα
  have hdom : dom p ∈ M := dom_mem hpM
  have hne : ∃ β ∈ aleph1In M, ZFSet.pair α β ∉ dom p := by
    by_contra! hall
    obtain ⟨f, hf, hfi, hfs⟩ := hcnt
    let g := ZFSet.pairSep (fun β n => ZFSet.pair (ZFSet.pair α β) n ∈ f)
      (aleph1In M) ZFSet.omega
    have hgM : g ∈ M :=
      pairSep_mem (by zfdef) h1 omega_mem
    have hg : HasInjectionIn M (aleph1In M) ZFSet.omega := by
      refine ⟨g, hgM, ⟨fun z hz => by
          obtain ⟨β, hβ, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hβ, hn⟩,
        fun β hβ => by
          obtain ⟨n, hn, huniq⟩ := hfi.2 _ (hall β hβ)
          have hnω := (ZFSet.pair_mem_prod.mp (hfi.1 hn)).2
          exact ⟨n, ZFSet.mem_pairSep.mpr ⟨β, hβ, n, hnω, rfl, hn⟩,
            fun m hm => by
              obtain ⟨_, _, _, _, he, hpm⟩ := ZFSet.mem_pairSep.mp hm
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
              exact huniq m hpm⟩⟩,
        fun β₁ hβ₁ β₂ hβ₂ n hn h1 h2 => by
          obtain ⟨_, _, _, _, e1, hp1⟩ := ZFSet.mem_pairSep.mp h1
          obtain ⟨_, _, _, _, e2, hp2⟩ := ZFSet.mem_pairSep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
          exact (ZFSet.pair_inj.mp (hfs (ZFSet.pair α β₁) (hall β₁ hβ₁)
            (ZFSet.pair α β₂) (hall β₂ hβ₂) n hn hp1 hp2)).2⟩
    exact not_isCountableIn_aleph1In hg
  obtain ⟨β, hβ, hnot⟩ := hne
  let a := ZFSet.pair α β
  have ha : a ∈ M := pair_mem hαM (trans h1 hβ)
  let q (i : ℕ) := insert (ZFSet.pair a (zfNat.{u} i)) p
  have hq (i : ℕ) (hi : i < 2) : (addOmega1Poset M κ hκ).Le (q i) p := by
    rw [addOmega1Poset_le_iff hκ, mem_addOmega1Poset_P hκ]
    refine ⟨⟨insert_mem (pair_mem ha (trans omega_mem (zfNat_mem_omega i))) hpM, ?_,
      isFunction_insert_pair hfn hnot, ?_⟩, hp, fun _ h => ZFSet.mem_insert_of_mem _ h⟩
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hβ⟩, zfNat_mem_iff.mpr hi⟩
      · exact hsub hz
    · rw [show q i = insert (ZFSet.pair a (zfNat i)) p from rfl, dom_insert_pair]
      exact isCountableIn_insert ha hdom hcnt
  have h0 := hq 0 (by decide)
  have h1' := hq 1 (by decide)
  refine ⟨q 0, h0.mem_left, q 1, h1'.mem_left, h0, h1', ?_⟩
  rintro ⟨r, hr, hr0, hr1⟩
  have hrf := ((mem_addOmega1Poset_P hκ).mp hr).2.2.1
  exact Nat.zero_ne_one (zfNat_injective (hrf.2 a _ _
    (((addOmega1Poset_le_iff hκ).mp hr0).2.2 (ZFSet.mem_insert _ _))
    (((addOmega1Poset_le_iff hκ).mp hr1).2.2 (ZFSet.mem_insert _ _))))

/-- A CH ground with diamond and small power at `ℵ₁`. -/
@[expose] def SmallDiamondBase (N : CTM.{u}) : Prop :=
  CHIn N.carrier ∧ DiamondIn N.carrier ∧
    HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier)

/-- From any GCH ground, adding `ℵ₂` subsets of `ω₁` preserves CH and
`2^ℵ₁ ≤ ℵ₂` while forcing diamond. -/
theorem builds_smallDiamondBase : CTM.Builds CommonGround SmallDiamondBase.{u} := by
  apply CTM.Builds.single
  rintro M ⟨hg, -⟩
  have hCH := gchIn_implies_chIn hg
  have hκ := aleph2In_mem (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 ZFSet.omega_zero
  let P := addOmega1Poset M.carrier (aleph2In M.carrier) hκ
  have hcl := addOmega1Poset_isCountablyClosed hκ
  have hcc := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  refine CTM.Next.of_splits P (addOmega1Poset_splits hκ h0) fun G hG ↦ ?_
  have h1 := countablyClosed_aleph1In_eq M P hcl hG
  have h2 := aleph2CC_and_countablyClosed_preserves_alephNat M P hcl hcc hG 2
  refine ⟨countablyClosed_preserves_chIn M P hcl hG hCH,
    addOmega1Poset_forces_diamondIn M hκ h0 hG, ?_⟩
  rw [h1, show aleph2In (M.extend P hG).carrier = aleph2In M.carrier from h2]
  exact addOmega1Poset_powerset_bound M hg hκ PartitionForcing.aleph2_regular
    PartitionForcing.omega_mem_aleph2 aleph1In_mem_aleph2In hG aleph1In_mem_aleph2In

private theorem strict_of_ch_change {M N : CTM.{u}} (hM : CHIn M.carrier)
    (hN : ¬ CHIn N.carrier) (hsub : M.carrier ⊆ N.carrier) : M.carrier ⊂ N.carrier :=
  ⟨hsub, fun hr => hN (CTM.eq_of_carrier_eq (Set.Subset.antisymm hsub hr) ▸ hM)⟩

/-- A finite construction over the ground with large power supplies the recipes for both values
of `2^ℵ₁ > 𝔠`. The change in CH witnesses strictness. -/
theorem uniform_of_powerBase {x : Pattern} {sh : Bool}
    (build : ∀ {M : CTM.{u}}, PowerBase M → ∃ N : CTM.{u},
      (x.ordinary true sh).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
        Nonempty (M.History N)) (power : Bool) :
    UniformlyPresented.{u} (x.ordinary power sh) := by
  refine builds_powerBase.trans (CTM.Builds.of_history (fun M _ ↦ byRequests _ M) fun M hM ↦ ?_)
  obtain ⟨N, h, hc, ⟨t⟩⟩ := build hM
  have key {K : CTM.{u}} (hK : (x.ordinary power sh).Holds K.carrier) (t : M.History K) :
      ∃ K : CTM.{u}, M.carrier ⊂ K.carrier ∧ (x.ordinary power sh).Holds K.carrier ∧
        Nonempty (M.History K) :=
    ⟨K, strict_of_ch_change hM.ch (fun h ↦ Bool.false_ne_true (hK.ch.mpr h)) t.subset, hK, ⟨t⟩⟩
  cases power
  · obtain ⟨H, hH, -⟩ := exists_generic N (powerCollapsePoset N.carrier) (ForcingPoset.one_mem_P _)
    exact key (h.powerCollapse rfl hc hH) (t.append (.cons (.ofGeneric N _ hH) (.nil _)))
  · exact key h t

/-- A finite construction over diamond with `2^ℵ₁ = ℵ₂` gives a uniform recipe for any profile in
which CH fails. -/
theorem uniform_of_smallDiamond {v : UniverseProfile} (hc : v.ch = false)
    (build : ∀ {M : CTM.{u}}, DiamondIn M.carrier →
      HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier) →
      ∃ N : CTM.{u}, v.Holds N.carrier ∧ Nonempty (M.History N)) :
    UniformlyPresented.{u} v := by
  refine builds_smallDiamondBase.trans (CTM.Builds.of_history (fun M _ ↦ byRequests _ M) ?_)
  rintro M ⟨hCH, hD, hp⟩
  obtain ⟨N, hv, ⟨t⟩⟩ := build hD hp
  exact ⟨_, strict_of_ch_change hCH (fun h ↦ Bool.false_ne_true (hc.symm.trans (hv.ch.mpr h)))
    t.subset, hv, ⟨t⟩⟩

/-- Large bounding and splitting numbers with small covering and no uncountable Q-set. -/
theorem uniform_capture (power sh : Bool) :
    UniformlyPresented.{u} ((largeB false false false).ordinary power sh) := by
  cases sh
  · exact uniform_of_powerBase history_capture_power power
  · exact uniform_of_powerBase history_capture_power_noTree power

/-- Large bounding and splitting numbers with small covering and an uncountable Q-set. -/
theorem uniform_capture_coding (sh : Bool) :
    UniformlyPresented.{u} ((largeB false false false).coding sh) := by
  cases sh
  · exact uniform_of_smallDiamond rfl history_capture_qset
  · exact uniform_of_smallDiamond rfl history_capture_qset_noTree

/-- A large bounding number with small splitting and covering numbers and an uncountable Q-set. -/
theorem uniform_capture_random_coding (sh : Bool) :
    UniformlyPresented.{u} ((largeB true false false).coding sh) := by
  cases sh
  · exact CTM.Builds.step (uniform_capture_coding false) CaptureSmall.next_souslin
  · exact uniform_of_smallDiamond rfl history_signed_qset_noTree

end TopologyByExample.Forcing.UniverseProfile.Pattern
