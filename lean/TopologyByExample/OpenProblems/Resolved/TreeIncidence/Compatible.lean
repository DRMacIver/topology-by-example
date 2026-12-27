/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Capture
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Late

/-!
# Compatibility of two finite colour conditions

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0

open CoherentTree

variable (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)

local notation "κ" => aleph1In N.carrier
local notation "ℙ" => b3SouslinTreePoset S hS hT
local notation "w" => ZFSet.omega

variable {G : Set Z} (hg : IsGeneric (b3SouslinTreePoset S hS hT) G)
local notation "K" => CTM.carrier (N.extend (b3SouslinTreePoset S hS hT) hg)

variable {σ r f R B A u v : Z} {k : ℕ} {g : ℕ → Z}
local notation "X" => Sites S (aleph1In N.carrier) f r

private theorem root_level (d : System N hS hT σ r f R) (c : Packet K X B A u v k g)
    (hd : ∀ s ∈ S, {z | z ∈ s ∧ z ∉ B}.Finite) :
    v.toSet.Finite ∧ ∃ δ ∈ κ, dom r ⊆ δ ∧ v ⊆ ZFSet.prod δ (zfNat 2) := by
  obtain ⟨p, hp, -⟩ := (rare_single c.mem (P := fun _ ↦ False)
    (fun _ _ _ _ h ↦ h.elim)).avoid c.mem (fun _ h ↦ h) c.large
  have hf : v.toSet.Finite := (finite_deviations (c.fin p hp) (c.sub p hp) hd).subset
    (fun z hz ↦ c.share p hp z hz)
  have hs : v ⊆ ZFSet.prod κ (zfNat 2) := by
    intro z hz
    obtain ⟨-, _, h, _, _, rfl, s, a, rfl, hzs⟩ := c.share p hp z hz
    have hss := (site.mp (ZFSet.pair_mem_prod.mp (c.sub p hp h)).1).1
    obtain ⟨i, hi, b, hb, rfl⟩ := (bin_of_mem hT hss).cases hzs
    exact ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_aleph1In.isTransitive _ (hT.isOrdinal_dom hss) hi, hb⟩
  have hdom (i) (hi : i ∈ dom v) : i ∈ κ := by
    obtain ⟨b, hb⟩ := mem_dom.mp hi
    exact (ZFSet.pair_mem_prod.mp (hs hb)).1
  obtain ⟨δ, hδ, hr, hle⟩ := finite_bound (hT.isOrdinal_dom d.root)
    ((CohenSymmetry.finite_domain hf).image (fun i ↦ insert i i)) (by
      rintro _ ⟨i, hi, rfl⟩
      exact isLimitOrdinal_aleph1In.2.2 i (hdom i hi))
  refine ⟨hf, δ, hδ, hr, fun z hz ↦ ?_⟩
  obtain ⟨a, -, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  have hi := mem_dom.mpr ⟨b, hz⟩
  exact ZFSet.pair_mem_prod.mpr ⟨hle _ ⟨a, hi, rfl⟩ (ZFSet.mem_insert _ _), hb⟩

private theorem late_safe (d : System N hS hT σ r f R)
    (c : Packet K X B A u v k g)
    {z t b : Z} (htb : ZFSet.pair t b ∈ X) (hzf : ZFSet.IsFunc w A z)
    (hs : ∀ H, IsGeneric ℙ H → t ∈ H → Escapes w κ (val H σ) u z) :
    ∃ n ∈ w, ∀ m ∈ w, n ∈ m → ∀ p, ZFSet.pair m p ∈ z → ∀ i,
      ¬ Threat u R p (ZFSet.pair (ZFSet.pair t b) i) := by
  obtain ⟨ht, hb, hrt, -⟩ := site.mp htb
  obtain ⟨H, hh, hth, -⟩ := exists_generic_bit N hS hT ht True
  have hr := (isBranch_of_isGeneric hS hT hh).down t hth r d.root hrt
  obtain ⟨D, -, hd, -⟩ := (d.adm _ hh hr).2.1 b hb
  obtain ⟨n, hn, he⟩ := hs _ hh hth b D hd hb
  refine ⟨n, hn, ?_⟩
  rintro m _ hnm p hmp i ⟨y, j, hy, a, ha, hna, x, l, rfl, hxy⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
  have hp := (ZFSet.pair_mem_prod.mp (hzf.1 hmp)).2
  have hx := (ZFSet.pair_mem_prod.mp (c.sub p hp ha)).1
  obtain ⟨s, -, a, -, rfl⟩ := ZFSet.mem_prod.mp (site_subset hx)
  have had := ((d.hits H hh s a t b hx htb hth _ hd).mp hxy).2
  exact he m p hmp hnm a had ⟨_, ha, hna, _, _, rfl, _, _, rfl, rfl⟩

/-- Compatibility in a double Δ-system. The later condition respects every
earlier one. Choose one earlier condition that respects all its finitely
many tokens by taking the maximum of the eventual-avoidance cutoffs. -/
theorem compatible (hm : Merging S) (d : System N hS hT σ r f R)
    (hB : B ∈ K) (hb : ∀ z, z ∈ B ↔ ∃ t ∈ G, z ∈ t)
    (c : Packet K X B A u v k g)
    (hd : ∀ s ∈ S, {z | z ∈ s ∧ z ∉ B}.Finite) :
    ∃ p ∈ A, ∃ q ∈ A, p ≠ q ∧ Respects X R p q ∧ Respects X R q p := by
  obtain ⟨hf, δ, hδ, hr, hv⟩ := root_level N hS hT hg d c hd
  obtain ⟨z, hz, hzf, hzroot, θ, hθ, hcap⟩ :=
    capture_sequence N hS hT hg hm d hB hb c hδ hr hv hf
  obtain ⟨q, hq, he, hlate⟩ := late_condition N hS hT hg hm d hB c hz hzf hθ
  let Safe (y m : Z) := ∀ p, ZFSet.pair m p ∈ z → ¬ Threat u R p y
  have hs (y) (hy : y ∈ q) : ∃ n ∈ w, ∀ m ∈ w, n ∈ m → Safe y m := by
    by_cases hu : y ∈ u
    · exact ⟨_, ZFSet.omega_zero, fun m _ _ p h h' ↦ hzroot m p h ⟨y, hu, h'⟩⟩
    obtain ⟨x, hx, i, -, rfl⟩ := ZFSet.mem_prod.mp (c.sub q hq hy)
    obtain ⟨t, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (site_subset hx)
    obtain ⟨ht, -, hrt, -⟩ := site.mp hx
    obtain ⟨hθt, hdev⟩ := hlate t b i hy hu
    obtain ⟨n, hn, hs⟩ := late_safe N hS hT hg d c hx hzf (hcap _ ht hrt hθt hdev)
    exact ⟨n, hn, fun m hm hnm p h ↦ hs m hm hnm p h i⟩
  obtain ⟨n, hn, hs'⟩ := common_cutoff (CohenSymmetry.finite_out (c.fin _ hq)) hs
  have hm' := isLimitOrdinal_omega.2.2 n hn
  obtain ⟨p, hp, -⟩ := hzf.2 _ hm'
  obtain ⟨hne, hpq⟩ := he _ _ hp
  refine ⟨p, (ZFSet.pair_mem_prod.mp (hzf.1 hp)).2, q, hq, hne,
    respects_of_not_threat (c.root_sub hq) ?_, hpq⟩
  rintro ⟨y, hy, h⟩
  exact hs' _ hm' (ZFSet.mem_insert _ _) y hy p hp h

end TopologyByExample.Forcing.Incidence
