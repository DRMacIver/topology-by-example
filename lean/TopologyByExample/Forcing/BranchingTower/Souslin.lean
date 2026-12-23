/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
public import TopologyByExample.Forcing.OneSidedCoding.Rows
import TopologyByExample.Forcing.BoundedQSet.Souslin
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The one-sided coding preserves Souslin trees

Let a named dense upward closed subset of a Souslin tree be given. Below each condition and for each
number `K`, all nodes above some countable level can be put into the set by extensions without new
values up to `K`, for all values up to `K`. One level serves for all numbers `K`. If the condition
belongs to a countable elementary submodel, then the level is below the height of the submodel. So
by fusion a single condition decides all nodes at this height.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PPointLimit
open BoundedQSet (Has Free IsCode IsTower definable_free)

variable {B A e Y p r E T : ZFSet.{u}}

namespace Setting

variable {M : CTM.{u}} (S : Setting M.carrier B A e Y)

/-- The conditions which put the node `y` into the set named by `E`. -/
private noncomputable abbrev sec (C E y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ZFSet.pair s y ∈ E) C

/-- An extension of `r` without new values up to `K` puts `y` into the set named by `E`, for all
values up to `K`. -/
private def PutsNode (C e E r y K : ZFSet.{u}) : Prop :=
  ∃ t ∈ C, t ⊆ r ∧ Keeps e r t K ∧ ∀ s ∈ C, s ⊆ t → Total e s K → ZFSet.pair s y ∈ E

include S

/-- Beyond some countable level all nodes can be put into the set, for a given number. -/
private theorem exists_level_one {Q : ForcingPoset M.carrier}
    (hle : ∀ s t, Q.Le s t ↔ s ∈ Cnd M.carrier B A e Y ∧ t ∈ Cnd M.carrier B A e Y ∧ s ⊆ t)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks Q p T E)
    (hp : p ∈ Cnd M.carrier B A e Y) (hr : r ∈ Cnd M.carrier B A e Y) (hrp : r ⊆ p) (K : ℕ) :
    ∃ γ ∈ aleph1In M.carrier, ∀ y ∈ T, γ ⊆ dom y →
      PutsNode (Cnd M.carrier B A e Y) e E r y (zfNat K) := by
  have hC := S.memC
  have hKV : zfNat.{u} K ∈ M.carrier := trans omega_mem (zfNat_mem_omega K)
  have hEm := hE.mem
  have hrV := trans hC hr
  have hfr := definable_free S.meme
  refine hTS.exists_level hT (by unfold PutsNode Keeps Total; zfdef [hfr])
    (fun y _ z hz hyz ⟨t, ht, h₁, h₂, h₃⟩ ↦ ⟨t, ht, h₁, h₂,
      fun s hs hst hsK ↦ hE.up _ _ _ hz (h₃ s hs hst hsK) hyz⟩) fun x hx ↦ ?_
  let σ := {y : ZFSet.{u} // y ∈ T ∧ x ⊆ y}
  let _ : Preorder σ :=
    { le := fun a b ↦ a.val ⊆ b.val
      le_refl := fun _ _ h ↦ h
      le_trans := fun _ _ _ h k _ hz ↦ k (h hz) }
  obtain ⟨y, -, t, ht, htr, htF, hdec⟩ := S.exists_decided (σ := σ) (p := r)
    (Γ := fun y s ↦ ZFSet.pair s y.val ∈ E) (fun y s hs hsr ↦ by
      obtain ⟨t, ht, z, hz, hyz, h⟩ := hE.dense s ((hle _ _).mpr ⟨hs, hp, fun _ h ↦ hrp (hsr h)⟩)
        y.val y.property.1
      obtain ⟨ht, -, hts⟩ := (hle _ _).mp ht
      exact ⟨⟨z, hz, fun _ h ↦ hyz (y.property.2 h)⟩, hyz, t, ht, hts, h⟩)
    (fun y z s t h hyz ht hts ↦ hE.up _ _ _ z.property.1
      (hE.down _ _ _ h ((hle _ _).mpr ⟨ht, ((hle _ _).mp (Q.le_refl _ (hE.sub _ _ h).1)).1, hts⟩))
        hyz) hr (fun _ h ↦ h) (front_mem S.meme hrV K) front_subset
    (fun k hk ↦ (ZFSet.mem_sep.mp hk).2) ⟨x, hx, fun _ h ↦ h⟩
  refine ⟨y.val, y.property.1, y.property.2, t, ht, htr, fun k hk hkK hf ↦ ?_,
    fun s hs hst hsK ↦ hdec s hs hst hsK.front⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact htF _ (mem_front.mpr ⟨zfNat_subset_iff.mp hkK, hf⟩)

/-- Beyond some countable level all nodes can be put into the set, for all numbers. -/
private theorem exists_level_all {Q : ForcingPoset M.carrier}
    (hle : ∀ s t, Q.Le s t ↔ s ∈ Cnd M.carrier B A e Y ∧ t ∈ Cnd M.carrier B A e Y ∧ s ⊆ t)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks Q p T E)
    (hp : p ∈ Cnd M.carrier B A e Y) (hr : r ∈ Cnd M.carrier B A e Y) (hrp : r ⊆ p) :
    ∃ γ ∈ aleph1In M.carrier, ∀ y ∈ T, γ ⊆ dom y → ∀ K ∈ ZFSet.omega.{u},
      PutsNode (Cnd M.carrier B A e Y) e E r y K := by
  have hC := S.memC
  have hω := omega_mem (M := M.carrier)
  have hEm := hE.mem
  have hrV := trans hC hr
  have hfr := definable_free S.meme
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound (N := M.carrier) hω isCountableIn_omega
    (R := fun K γ ↦ ∀ y ∈ T, γ ⊆ dom y → PutsNode (Cnd M.carrier B A e Y) e E r y K)
    (by unfold PutsNode Keeps Total; zfdef [hfr]) fun K hK ↦ by
      obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
      exact S.exists_level_one hle hT hTS hE hp hr hrp K
  refine ⟨γ, hγ, fun y hy hd K hK ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := hb K hK
  exact h y hy fun _ hx ↦ hd ((isOrdinal_aleph1In.mem hγ).isTransitive _ hi hx)

/-- A named dense upward closed set can be decided on a whole level. -/
private theorem exists_bounded {Q : ForcingPoset M.carrier}
    (hle : ∀ s t, Q.Le s t ↔ s ∈ Cnd M.carrier B A e Y ∧ t ∈ Cnd M.carrier B A e Y ∧ s ⊆ t)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks Q p T E)
    (hp : p ∈ Cnd M.carrier B A e Y) :
    ∃ q, Q.Le q p ∧ ∃ γ ∈ aleph1In M.carrier, Bounded Q T E q γ := by
  have hC := S.memC
  have hω := omega_mem (M := M.carrier)
  have hEm := hE.mem
  have hpV := trans hC hp
  have h1M := aleph1In_mem (M := M.carrier)
  have hfr := definable_free S.meme
  obtain ⟨c₀, hc₀, hstep⟩ := exists_stepCode hC S.memA S.memB S.meme
  obtain ⟨c₁, hc₁, hnodes⟩ := exists_nodeList M hT hTS
  obtain ⟨c₂, hc₂, hlev⟩ := code_sections (V := M.carrier) (domains := [Cnd M.carrier B A e Y]) h1M
    (by simp [hC]) (R := fun ν ↦ ∀ y ∈ T, ν 0 ⊆ dom y → ∀ K ∈ ZFSet.omega.{u},
      PutsNode (Cnd M.carrier B A e Y) e E (ν 1) y K)
    (by unfold PutsNode Keeps Total; zfdef [hfr])
  obtain ⟨c₃, hc₃, hsec⟩ := code_sections (V := M.carrier) (domains := [T]) hC (by simp [hT])
    (R := fun ν ↦ ZFSet.pair (ν 0) (ν 1) ∈ E) (by zfdef)
  obtain ⟨c₄, hc₄, hdec⟩ := exists_decideCode hC S.meme
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [p, c₀, c₁, c₂, c₃, c₄]) (by
    simp [hpV, hc₀, hc₁, hc₂, hc₃, hc₄])
  have hpN := hN p (by simp)
  obtain ⟨δ, f, hL⟩ := hnodes θ N hm (hN c₁ (by simp))
  replace hlev := hlev θ N hm (hN c₂ (by simp))
  replace hsec := hsec θ N hm (hN c₃ (by simp))
  replace hdec := hdec θ N hm (hN c₄ (by simp))
  have hfm := hL.mem
  let R := ZFSet.pairSep (fun i s ↦ ∃ x ∈ T, ZFSet.pair i x ∈ f ∧ ZFSet.pair s x ∈ E) ZFSet.omega
    (Cnd M.carrier B A e Y)
  have hR : R ∈ M.carrier := pairSep_mem (by zfdef) hω hC
  have hRi {i s} : ZFSet.pair i s ∈ R ↔ i ∈ ZFSet.omega ∧ s ∈ Cnd M.carrier B A e Y ∧
      ∃ x ∈ T, ZFSet.pair i x ∈ f ∧ ZFSet.pair s x ∈ E := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have hent (i : ℕ) : ZFSet.pair (zfNat i) (apply f (zfNat i)) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hL.func)
      ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i)
  obtain ⟨q, hq, hqp, -, hfus⟩ := S.fusion hm (hstep θ N hm (hN c₀ (by simp))) hR hp hpN
    (fun i r hrN hr hrp ↦ by
      obtain ⟨γ, hγN, hγ⟩ := hm.pick (hlev [r] (.cons ⟨hrN, hr⟩ .nil)) (by
        obtain ⟨γ, hγ, h⟩ := S.exists_level_all hle hT hTS hE hp hr hrp
        exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨y, hyN, hyT, hye, hγy⟩ := hL.low γ hγN hγ1 i
      have heT := apply_mem_codomain hL.func (zfNat_mem_omega i)
      have hyE : sec (Cnd M.carrier B A e Y) E y ∈ N := hsec [y] (.cons ⟨hyN, hyT⟩ .nil)
      have hDN : ZFSet.sep (fun z ↦ ∃ K ∈ ZFSet.omega.{u}, ∃ r ∈ Cnd M.carrier B A e Y,
          z = ZFSet.pair K r ∧ Decides (Cnd M.carrier B A e Y) e
            (sec (Cnd M.carrier B A e Y) E y) K r)
          (ZFSet.prod ZFSet.omega (Cnd M.carrier B A e Y)) ∈ N :=
        hdec [sec (Cnd M.carrier B A e Y) E y] (.cons ⟨hyE, (mem_powersetIn hC).mpr
          ⟨hm.trans hyE, ZFSet.sep_subset⟩⟩ .nil)
      refine ⟨_, hDN, ZFSet.sep_subset, fun K ↦ ?_,
        fun K r' _ hr' _ ↦ ⟨0, fun s hs hsr hsK _ ↦ ?_⟩⟩
      · obtain ⟨t, ht, h₁, h₂, h₃⟩ := hγ y hyT hγy _ (zfNat_mem_omega K)
        exact ⟨t, ht, h₁, h₂, pair_mem_sec.mpr ⟨zfNat_mem_omega K, ht,
          fun s hs hst hsK ↦ ZFSet.mem_sep.mpr ⟨hs, h₃ s hs hst hsK⟩⟩⟩
      · exact hRi.mpr ⟨zfNat_mem_omega i, hs, _, heT, hent i, hE.up _ _ _ heT
          (ZFSet.mem_sep.mp ((pair_mem_sec.mp hr').2.2 s hs hsr hsK)).2 hye⟩) 0
  refine ⟨q, (hle _ _).mpr ⟨hq, hp, hqp⟩, δ, hL.level, hL.bounded hE fun i s hs ↦ ?_⟩
  obtain ⟨m, r, -, -, hqr, -, hdec⟩ := hfus i
  obtain ⟨hs, -, hsq⟩ := (hle _ _).mp hs
  obtain ⟨t, ht, hts, htm⟩ := S.exists_total_le hs m
  obtain ⟨-, -, x, -, hx, h⟩ := hRi.mp (hdec t ht (fun _ h ↦ hqr (hsq (hts h))) htm)
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hL.func) hx
  exact ⟨t, (hle _ _).mpr ⟨ht, hs, hts⟩, h⟩

end Setting

/-- **The one-sided coding preserves Souslin trees.** -/
theorem codePoset_souslin (M : CTM.{u}) {hB : B ∈ M.carrier} {hA : A ∈ M.carrier}
    {he : e ∈ M.carrier} {hY : Y ∈ M.carrier} (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (codePoset M.carrier aleph1In_mem hB hA he hY) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  by_cases h : IsCode e ∧ IsTower M.carrier (aleph1In M.carrier) B A
  · have S : Setting M.carrier B A e Y := ⟨⟨hB, hA, he, hY, h.1, h.2⟩⟩
    exact souslin_of_bounded M hG hT hTS (proper_preserves_aleph1 M _ codePoset_isProper hG)
      fun _ _ hE hp ↦ S.exists_bounded (fun _ _ ↦ codePoset_le) hT hTS hE hp
  · exact (codePoset_single h).souslin M hT hTS hG

end TopologyByExample.Forcing.OneSidedCoding
