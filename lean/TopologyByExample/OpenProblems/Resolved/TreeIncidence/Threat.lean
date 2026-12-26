/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Low

/-!
# Avoiding the columns of a countable family of previous tokens

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0

open CoherentTree

variable (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)

local notation "κ" => aleph1In N.carrier
local notation "P" => b3SouslinTreePoset S hS hT
local notation "w" => ZFSet.omega

variable {G : Set Z} (hg : IsGeneric (b3SouslinTreePoset S hS hT) G)
local notation "K" => CTM.carrier (N.extend (b3SouslinTreePoset S hS hT) hg)

variable {σ r f R B A u v : Z} {k : ℕ} {g : ℕ → Z}
local notation "X" => Sites S (aleph1In N.carrier) f r

/-- Some token outside the root hits the indicated column. -/
def Threat (u R p z : Z) : Prop :=
  ∃ y m, z = ZFSet.pair y m ∧ ∃ t ∈ p, t ∉ u ∧ ∃ x n,
    t = ZFSet.pair x n ∧ ZFSet.pair x y ∈ R

private theorem threat_def {L : Set Z} [TransitiveModel L] (hu : u ∈ L) (hr : R ∈ L) :
    Definable2 L (Threat u R) := by
  have hd : PureDelta0 (fun ρ : ℕ → Z ↦ Threat (ρ 2) (ρ 3) (ρ 0) (ρ 1)) :=
    bex_pair 1 (bex 2 ((mem 0 5).not.and (bex_pair 0 (pair_mem 1 4 8))))
  exact (hd.toDefinable2 [u, R] (by simp [hu, hr])).of_iff fun _ _ ↦ Iff.rfl

/-- The rows hitting any column live in a countable set in the same extension. -/
theorem countable_column (hm : Merging S) (d : System N hS hT σ r f R)
    {y : Z} (hy : y ∈ X) : ∃ D ∈ K, D ⊆ κ ∧ HasInjectionIn K D w ∧
      ∀ s a, ZFSet.pair s a ∈ X → ZFSet.pair (ZFSet.pair s a) y ∈ R → a ∈ D := by
  obtain ⟨t, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (site_subset hy)
  obtain ⟨H, hh, hth, he⟩ := exists_generic_same_extension N hS hT hm hg ht
  have hr := (isBranch_of_isGeneric hS hT hh).down t hth r d.root (site.mp hy).2.2.1
  obtain ⟨D, hD, hbd, hs, hc⟩ := (d.adm H hh hr).2.1 b hb
  exact ⟨D, he ▸ hD, hs, he ▸ hc, fun s a hsa h ↦
    ((d.hits H hh s a t b hsa hy hth D hbd).mp h).2⟩

/-- Countably many old columns give only countably many exceptions. -/
theorem rare_threat (hm : Merging S) (d : System N hS hT σ r f R) (c : Packet K X B A u v k g)
    {Y : Z} (hy : Y ∈ K) (hc : IsCountableIn K Y) (hs : Y ⊆ Tokens X) :
    Rare K A (fun p ↦ ∃ z ∈ Y, Threat u R p z) := by
  have hnk : N.carrier ⊆ K := subset_genericExtension _ hg.one_mem
  refine rare_bex c.mem hy hc (threat_def c.root (hnk d.rel_mem)) fun z hz ↦ ?_
  obtain ⟨y, hyx, m, -, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  obtain ⟨D, hd, hsub, hcnt, he⟩ := countable_column N hS hT hg hm d hyx
  apply (rare_labels N hS hT hg d c hd hcnt hsub).mono
  rintro p hp ⟨y', m', heq, t, ht, hn, x, n, rfl, hxy⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  have hx := (ZFSet.pair_mem_prod.mp (c.sub _ hp ht)).1
  obtain ⟨s, -, a, -, rfl⟩ := ZFSet.mem_prod.mp (site_subset hx)
  exact ⟨a, he _ _ hx hxy, _, ht, hn, _, _, rfl, _, _, rfl, rfl⟩

/-- No threat against a condition implies respect. -/
theorem respects_of_not_threat {Y p q : Z} (hu : u ⊆ q)
    (h : ¬ ∃ z ∈ q, Threat u R p z) : Respects Y R p q := by
  rintro t ht hn z hz ⟨x, -, y, -, a, -, b, -, he, he', -, hxy⟩
  exact h ⟨z, hz, _, _, he', t, ht, fun h ↦ hn (hu h), _, _, he, hxy⟩

end TopologyByExample.Forcing.Incidence
