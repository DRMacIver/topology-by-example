/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.EscapeTruth
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Patterns
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Threat

/-!
# Capturing the diagonal sequence below a single level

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

open SouslinPair

/-- The generic filter obtained by splicing in a fixed prefix. -/
def Splice (S B s : Z) : Set Z := {t | t ∈ S ∧ t ⊆ replacePrefix s B}

private theorem splice_generic (hm : Merging S) (hB : B ∈ K)
    (hb : ∀ z, z ∈ B ↔ ∃ t ∈ G, z ∈ t) {s : Z} (hs : s ∈ S) :
    ∃ hh : IsGeneric P (Splice S B s), (N.extend _ hh).carrier = K := by
  have hh := (isBranch_of_isGeneric hS hT hg).withPrefix hT hm hs hb
  have hnk : N.carrier ⊆ K := subset_genericExtension _ hg.one_mem
  have hs' := hnk (trans hS hs)
  have hp : replacePrefix s B ∈ K := splice_mem hs' hB (dom_mem hs')
  have hc : ZFSet.sep (fun t ↦ t ⊆ replacePrefix s B) S ∈ K :=
    sep_mem_of_definable (((PureDelta0.subset 0 1).toDefinable1 (M := K)
      [replacePrefix s B] (by simp [hp])).of_iff fun _ _ ↦ Iff.rfl) (hnk hS)
  exact ⟨hh.isGeneric hS hT, extension_eq_of_branch N hS hT (hm.coherent hS hT) hg hh hc
    (fun _ ↦ ZFSet.mem_sep)⟩

private theorem capture_level (hm : Merging S) (d : System N hS hT σ r f R)
    (hB : B ∈ K) (hb : ∀ z, z ∈ B ↔ ∃ t ∈ G, z ∈ t)
    {δ z : Z} (hd : δ ∈ κ) (hr : dom r ⊆ δ) (hv : v ⊆ ZFSet.prod δ (zfNat 2))
    (hf : (Patterns S B v r δ).Finite)
    (hu : u ∈ N.carrier) (hz : z ∈ N.carrier)
    (he : ∀ s ∈ Patterns S B v r δ, Escapes w κ (val (Splice S B s) σ) u z) :
    ∃ θ ∈ κ, ∀ t ∈ S, r ⊆ t → θ ∈ dom t →
      (∀ x ∈ t, x ∈ ZFSet.prod θ (zfNat 2) → x ∉ B → x ∈ v) →
      ∀ H, IsGeneric P H → t ∈ H → Escapes w κ (val H σ) u z := by
  classical
  have hforce (s) (hs : s ∈ Patterns S B v r δ) :
      ∃ y ∈ Splice S B s, ∀ H, IsGeneric P H → y ∈ H → Escapes w κ (val H σ) u z := by
    obtain ⟨hh, -⟩ := splice_generic N hS hT hg hm hB hb hs.1
    exact force_escapes N hS hT hh d hu hz (he s hs)
  choose! y hy hforce using hforce
  obtain ⟨θ, ht, hdθ, hθ⟩ := finite_bound hd (hf.image (fun s ↦ dom (y s))) (by
    rintro _ ⟨s, hs, rfl⟩
    exact hT.isOrdinal_dom (hy s hs).1)
  refine ⟨θ, ht, fun t hts hrt hθt hdev H hh hth ↦ ?_⟩
  have ho := isOrdinal_aleph1In.mem (hT.isOrdinal_dom hts)
  have hδt : δ ∈ dom t := by
    rcases (isOrdinal_aleph1In.mem hd).mem_or_subset ho with h | h
    · exact h
    exact (ZFSet.mem_irrefl _ (hdθ (h hθt))).elim
  have hsmall (β : Z) (hβ : β ⊆ θ) (x) (hx : x ∈ t) (hx' : x ∈ ZFSet.prod β (zfNat 2)) :
      x ∉ B → x ∈ v := by
    obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp hx'
    exact hdev _ hx (ZFSet.pair_mem_prod.mpr ⟨hβ ha, hi⟩)
  obtain ⟨s, hs, hst⟩ := pattern_of_node hT d.root hr hts hrt hδt (hsmall _ hdθ)
  have hyt := hθ _ ⟨s, hs, rfl⟩
  have hbr := isBranch_of_isGeneric hS hT hg
  exact hforce _ hs H hh ((isBranch_of_isGeneric hS hT hh).down t hth _ (hy s hs).1
    (extends_pattern hT hs hst hts (hy s hs).1 (hy s hs).2
      (fun _ h ↦ ho.subset_of_mem hθt (hyt h)) (hsmall _ hyt) hv (hbr.union_bin hT hb)))

/-- A ground sequence avoids the token root throughout and escapes on
every generic through a node without new low deviations. -/
theorem capture_sequence (hm : Merging S) (d : System N hS hT σ r f R)
    (hB : B ∈ K) (hb : ∀ z, z ∈ B ↔ ∃ t ∈ G, z ∈ t)
    (c : Packet K X B A u v k g)
    {δ : Z} (hd : δ ∈ κ) (hr : dom r ⊆ δ) (hv : v ⊆ ZFSet.prod δ (zfNat 2))
    (hfin : v.toSet.Finite) :
    ∃ z ∈ K, ZFSet.IsFunc w A z ∧
      (∀ m p, ZFSet.pair m p ∈ z → ¬ ∃ y ∈ u, Threat u R p y) ∧
      ∃ θ ∈ κ, ∀ t ∈ S, r ⊆ t → θ ∈ dom t →
        (∀ x ∈ t, x ∈ ZFSet.prod θ (zfNat 2) → x ∉ B → x ∈ v) →
        ∀ H, IsGeneric P H → t ∈ H → Escapes w κ (val H σ) u z := by
  have hnk : N.carrier ⊆ K := subset_genericExtension _ hg.one_mem
  have H := finite_patterns (r := r) (δ := δ) hT
    ((isBranch_of_isGeneric hS hT hg).union_bin hT hb) hfin
  have hl (α) (ha : α ∈ κ) : Rare K A (fun p ↦ ∃ a ∈ α, Uses u p a) := by
    obtain ⟨i, hi, hi'⟩ := isCountableIn_of_mem_aleph1In ha
    exact rare_labels N hS hT hg d c (hnk (trans aleph1In_mem ha)) ⟨i, hnk hi, hi'⟩
      (isOrdinal_aleph1In.subset_of_mem ha)
  have hroot := rare_threat N hS hT hg hm d c c.root
    (isCountableIn_of_isFiniteIn c.root c.root_fin) c.root_tokens
  obtain ⟨z, hz, hzf, hzr, he⟩ := escaping_sequence c (hnk aleph1In_mem) hl hroot
    (H.image fun s ↦ val (Splice S B s) σ) (by
      rintro _ ⟨s, hs, rfl⟩
      obtain ⟨hh, heq⟩ := splice_generic N hS hT hg hm hB hb hs.1
      have hr' : r ∈ Splice S B s := ⟨d.root, fun _ h ↦ ZFSet.mem_union.mpr (.inl (hs.2.2.1 h))⟩
      exact ⟨heq ▸ (show val (Splice S B s) σ ∈ (N.extend _ hh).carrier from
        ⟨σ, d.name_mem, d.name, rfl⟩), heq ▸ d.adm _ hh hr'⟩)
  have hx := sites_mem hS aleph1In_mem d.levels_mem (trans hS d.root)
  have hu := (mem_b3FinSubsetsIn (prod_mem hx omega_mem)).mp
    (ground_finite (prod_mem hx omega_mem) c.root_tokens c.root_fin)
  exact ⟨z, hz, hzf, hzr, capture_level N hS hT hg hm d hB hb hd hr hv H hu.1
    (Packet.sequence_mem N hS hT hg d c hz hzf) (fun s hs ↦ he _ ⟨s, hs, rfl⟩)⟩

end TopologyByExample.Forcing.Incidence
