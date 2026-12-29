/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.SelfTree.Projection
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Branches through a countable tree

A branch is chosen to meet countably many dense sets while staying in a prescribed
suborder. This will apply both to the whole tree and to the suborder lifting a
given branch through the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}
variable {𝒟 : ZFSet.{u}}

/-- A tree up to a countable limit, with projection and prefix replacement. -/
structure Lower (M : Set ZFSet.{u}) [TransitiveModel M] (δ P : ZFSet.{u}) : Prop where
  /-- The height is countable. -/
  ht : δ ∈ aleph1In M
  /-- The height is a limit. -/
  lim : IsLimitOrdinal δ
  /-- The tree belongs to the model. -/
  mem : P ∈ M
  /-- The tree is countable. -/
  small : IsCountableIn M P
  /-- The tree is normal. -/
  normal : NormalTree δ P
  /-- Prefixes can be replaced. -/
  replace : Patching P
  /-- Odd positions give a projection. -/
  pi : Projects M P

/-- A branch of length `δ` meeting the sets in `𝒟`. -/
@[expose] def Good (δ P 𝒟 b : ZFSet.{u}) : Prop :=
  Bin δ b ∧ (∀ α ∈ δ, ∃ t ∈ P, Bin α t ∧ t ⊆ b) ∧ ∀ D ∈ 𝒟, ∃ t ∈ D, t ⊆ b

/-- Membership in a chosen level is definable from the tree and the tests. -/
theorem definable_good (hδ : δ ∈ M) (hP : P ∈ M) (hD : 𝒟 ∈ M) :
    Definable1 M (Good δ P 𝒟) := by
  have h := definable_bin (M := M)
  unfold Good
  zfdef [h]

/-- A proper initial segment of a branch is in the tree. -/
theorem Good.cut (h : Good δ P 𝒟 b) (hα : α ∈ δ) : restrictBin b α ∈ P := by
  obtain ⟨t, ht, hb, hs⟩ := h.2.1 α hα
  rwa [restrictBin_of_subset hb h.1 hs]

namespace Lower

variable (H : Lower M δ P)
include H

/-- The empty ordinal is below the height. -/
theorem zero : (∅ : ZFSet.{u}) ∈ δ := empty_mem_of_isOrdinal H.lim.1 H.lim.2.1

/-- Every node has length less than the height. -/
theorem height (hp : p ∈ P) : dom p ∈ δ := by
  obtain ⟨α, hα, hb⟩ := H.normal.1 _ hp
  rwa [hb.dom_eq]

/-- Every node is binary. -/
theorem bin (hp : p ∈ P) : Bin (dom p) p := by
  obtain ⟨α, -, hb⟩ := H.normal.1 _ hp
  exact hb.dom_eq.symm ▸ hb

/-- A node can be extended to any prescribed longer level. -/
theorem longer (hp : p ∈ P) (hα : α ∈ δ) (hs : dom p ⊆ α) :
    ∃ q ∈ P, Bin α q ∧ p ⊆ q := by
  obtain ⟨q, hq, he, h⟩ := H.normal.2.2.2.2 _ hp α hα hs
  exact ⟨q, hq, he ▸ H.bin hq, h⟩

/-- Every node can be extended to the length of a given node or more. -/
theorem reach (hp : p ∈ P) (hα : α ∈ δ) : ∃ q ∈ P, dom p ⊆ dom q ∧ α ⊆ dom q ∧ p ⊆ q := by
  rcases (H.lim.1.mem (H.height hp)).mem_trichotomous (H.lim.1.mem hα) with h | h | h
  · have hs := (H.lim.1.mem hα).isTransitive _ h
    obtain ⟨q, hq, hb, h⟩ := H.longer hp hα hs
    exact ⟨q, hq, hb.dom_eq.symm ▸ hs, hb.dom_eq.symm ▸ subset_rfl, h⟩
  · exact ⟨p, hp, subset_rfl, h ▸ subset_rfl, subset_rfl⟩
  exact ⟨p, hp, subset_rfl, (H.lim.1.mem (H.height hp)).isTransitive _ h, subset_rfl⟩

/-- Every node has an extension which projects to a node of the same tree. -/
theorem even (hp : p ∈ P) : ∃ q ∈ P, p ⊆ q ∧ ∃ x ∈ P, Reads M x q := by
  have h := isOrdinal_aleph1In.isTransitive.mem_trans (H.height hp) H.ht
  obtain ⟨q, hq, hb, h'⟩ := H.longer hp (double_below H.ht H.lim (H.height hp))
    (subset_double h)
  exact ⟨q, hq, h', H.pi.project _ hq _ h hb⟩

/-- **A branch through a suborder.** Above each condition in `Q` take an arbitrarily
longer condition in `Q` extending a node in a specified dense set. -/
theorem exists_branch (hQ : Q ∈ M) (hQP : Q ⊆ P) (hq : q ∈ Q)
    (hD : 𝒟 ∈ M) (hc : IsCountableIn M 𝒟) (hne : ∃ D, D ∈ 𝒟)
    (h : ∀ p ∈ Q, ∀ D ∈ 𝒟, ∀ α ∈ δ, ∃ t ∈ Q, p ⊆ t ∧ α ∈ dom t ∧ ∃ y ∈ D, y ⊆ t) :
    ∃ b ∈ M, q ⊆ b ∧ Good δ P 𝒟 b ∧ ∀ α ∈ δ, ∃ p ∈ Q, α ∈ dom p ∧ p ⊆ b := by
  obtain ⟨D, hD'⟩ := hne
  have hδ := trans aleph1In_mem H.ht
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hD hδ) omega_mem
    (ZFSet.pair_mem_prod.mpr ⟨hD', H.zero⟩)
    (isCountableIn_prod hD hδ hc (isCountableIn_of_mem_aleph1In H.ht))
  let R (k x y : ZFSet.{u}) := x ⊆ y ∧ ∃ E ∈ 𝒟, ∃ α ∈ δ,
    ZFSet.pair k (ZFSet.pair E α) ∈ e ∧ α ∈ dom y ∧ ∃ z ∈ E, z ⊆ y
  have hR : Definable3 M R := by zfdef
  obtain ⟨g, hg, hgf, h0, hgs⟩ := exists_sequence_of_definable hQ hq hR fun k hk x hx ↦ by
    obtain ⟨s, hs, -⟩ := hef.2 k hk
    obtain ⟨E, hE, α, hα, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hs)).2
    obtain ⟨t, ht, hxt, hat, hz⟩ := h x hx E hE α hα
    exact ⟨t, ht, hxt, E, hE, α, hα, hs, hat, hz⟩
  let G (n : ℕ) := apply g (zfNat.{u} n)
  have hGQ (n : ℕ) : G n ∈ Q := apply_mem_codomain hgf (zfNat_mem_omega n)
  have hGs (n : ℕ) : R (zfNat.{u} n) (G n) (G (n + 1)) := hgs _ (zfNat_mem_omega n)
  have hGm : ∀ m n, m ≤ n → G m ⊆ G n := fun m n h ↦ by
    induction n, h using Nat.le_induction with
    | base => exact subset_rfl
    | succ n _ ih => exact ih.trans (hGs n).1
  let b := ZFSet.sUnion (ran g)
  have hb (z) : z ∈ b ↔ ∃ n, z ∈ G n := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hy, hz⟩
      obtain ⟨k, hk⟩ := mem_ran.mp hy
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hk)).1
      exact ⟨n, by rwa [show G n = y from apply_eq_of_mem (isFunction_of_isFunc hgf) hk]⟩
    rintro ⟨n, hz⟩
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega n)⟩, hz⟩
  have hGb (n) : G n ⊆ b := fun z hz ↦ (hb z).mpr ⟨n, hz⟩
  have hall (E) (hE : E ∈ 𝒟) (α) (hα : α ∈ δ) :
      ∃ t ∈ Q, α ∈ dom t ∧ t ⊆ b ∧ ∃ z ∈ E, z ⊆ t := by
    obtain ⟨k, hk, hp⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hE, hα⟩)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨-, E', -, β, -, hp', ht, hz⟩ := hGs n
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ hp hp')
    exact ⟨_, hGQ _, ht, hGb _, hz⟩
  have hbb : Bin δ b := by
    refine .mk (fun z hz ↦ ?_) (fun ξ hξ ↦ ?_) (fun ξ v w hv hw ↦ ?_)
    · obtain ⟨n, hn⟩ := (hb _).mp hz
      obtain ⟨ξ, hξ, v, hv, rfl⟩ := (H.bin (hQP (hGQ n))).cases hn
      exact ⟨ξ, H.lim.1.isTransitive.mem_trans hξ (H.height (hQP (hGQ n))), v, hv, rfl⟩
    · obtain ⟨t, ht, hξt, htb, -⟩ := hall D hD' ξ hξ
      obtain ⟨v, hv⟩ := (H.bin (hQP ht)).total hξt
      exact ⟨v, htb hv⟩
    obtain ⟨n, hn⟩ := (hb _).mp hv
    obtain ⟨m, hm⟩ := (hb _).mp hw
    exact (H.bin (hQP (hGQ (max m n)))).uniq (hGm _ _ (le_max_right _ _) hn)
      (hGm _ _ (le_max_left _ _) hm)
  refine ⟨b, sUnion_mem (ran_mem hg), (show G 0 = q from h0) ▸ hGb 0,
    ⟨hbb, ?_, ?_⟩, ?_⟩
  · intro α hα
    obtain ⟨t, ht, ha, hs, -⟩ := hall D hD' α hα
    exact ⟨_, H.normal.2.2.1 _ (hQP ht) _ ha,
      restrictBin_isFunc ((H.lim.1.mem (H.height (hQP ht))).isTransitive _ ha) (H.bin (hQP ht)),
      (restrictBin_subset _ _).trans hs⟩
  · intro E hE
    obtain ⟨_, -, -, hs, t, ht, h⟩ := hall E hE _ H.zero
    exact ⟨t, ht, h.trans hs⟩
  intro α hα
  obtain ⟨t, ht, ha, hs, -⟩ := hall D hD' α hα
  exact ⟨t, ht, ha, hs⟩

end Lower

end TopologyByExample.Forcing.SelfTree
