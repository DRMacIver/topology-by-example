/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branches
public import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.PFAImpliesOCA

/-!
# Reading a subset of a ground model set from a branch

Let `S` be a Souslin tree in `N`, and let `A` be a subset of a set `Z` of `N` in the extension by a
branch `b` of `S`. There are in `N` a set `E` of pairs of a node and a member of `Z`, and a node
`s₀` of `b`, such that `A` is the set of all `z` for which some node of `b` is paired with `z`. If
`A` has a property which is given by a formula with parameters from `N`, then `s₀` can be chosen so
that the set read from any other branch through `s₀` has the property as well.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel CoherentTree

/-- A relation `E` in the ground model which gives a subset `R b` of `Z` for each branch `b`. -/
structure Reading (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (Z E : ZFSet.{u}) (R : Set ZFSet.{u} → ZFSet.{u}) :
    Prop where
  mem : E ∈ N.carrier
  dom_mem : Z ∈ N.carrier
  mono : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → ∀ z, ZFSet.pair s z ∈ E → ZFSet.pair t z ∈ E
  val_mem : ∀ b (hb : IsGeneric (b3SouslinTreePoset S hS hT) b), R b ∈ (N.extend _ hb).carrier
  read : ∀ b, IsGeneric (b3SouslinTreePoset S hS hT) b → ∀ z ∈ Z,
    (z ∈ R b ↔ ∃ s ∈ b, ZFSet.pair s z ∈ E)

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}

/-- A member of the extension by a branch is read from the branch, and a property given by a
formula which it has is forced by a node of the branch. -/
theorem exists_reading {Φ : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hΦ : PureFormula fun T ρ ↦ Φ T (ρ 0) (ρ 1) (ρ 2))
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) {κ w Z A : ZFSet.{u}}
    (hκ : κ ∈ N.carrier) (hw : w ∈ N.carrier) (hZ : Z ∈ N.carrier)
    (hA : A ∈ (N.extend _ hb).carrier) (h : Φ (N.extend _ hb).carrier κ w A) :
    ∃ E R, Reading N hS hT Z E R ∧ R b = A ∧ ∃ s₀ ∈ b,
      ∀ b' (hb' : IsGeneric (b3SouslinTreePoset S hS hT) b'), s₀ ∈ b' →
        Φ (N.extend _ hb').carrier κ w (R b') := by
  let P := b3SouslinTreePoset S hS hT
  obtain ⟨σ, hσ, hσn, rfl⟩ := hA
  let ρ : ℕ → ZFSet.{u} := fun | 0 => check P.one κ | 1 => check P.one w | _ => σ
  obtain ⟨s₀, hs₀, hf⟩ := hΦ.exists_forcing N P hb (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [check_mem P.one_mem hκ, check_mem P.one_mem hw, hσ])
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [isName_check P.one_mem_P _, isName_check P.one_mem_P _, hσn])
    (by
      change Φ _ (val b (check P.one κ)) (val b (check P.one w)) (val b σ)
      rwa [val_check hb.one_mem, val_check hb.one_mem])
  let R (p z : ZFSet.{u}) := z ∈ Z ∧ ForcesMem P p (check P.one z) σ
  have hR : Definable2 N.carrier R := (((definable3_forcesMem_check N P hZ).reindex
    (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have hE (p z) : ZFSet.pair p z ∈ ZFSet.pairSep R S Z ↔
      p ∈ S ∧ z ∈ Z ∧ ForcesMem P p (check P.one z) σ := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h.2⟩, fun ⟨ha, hb, h⟩ ↦ ⟨p, ha, z, hb, rfl, hb, h⟩⟩
  refine ⟨_, fun b ↦ val b σ, ⟨pairSep_mem hR hS hZ, hZ, fun s hs t ht h z hz ↦ ?_,
    fun b hb ↦ ⟨σ, hσ, hσn, rfl⟩, fun b hb z hz ↦ ?_⟩, rfl, s₀, hs₀, fun b' hb' h ↦ ?_⟩
  · obtain ⟨-, hz, h'⟩ := (hE s z).mp hz
    exact (hE t z).mpr ⟨ht, hz, h'.mono ((souslinTreePoset_le_iff N hS hT).mpr ⟨ht, hs, h⟩)⟩
  · have h := truth_mem hb (check_mem P.one_mem (N.model.trans hZ hz)) hσ
      (isName_check P.one_mem_P _) hσn
    rw [val_check hb.one_mem] at h
    exact h.trans ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (hE p _).mpr ⟨hb.subset hp, hz, h⟩⟩,
      fun ⟨p, hp, h⟩ ↦ ⟨p, hp, ((hE p _).mp h).2.2⟩⟩
  have : Φ _ (val b' (check P.one κ)) (val b' (check P.one w)) (val b' σ) := hf b' hb' h
  rwa [val_check hb'.one_mem, val_check hb'.one_mem] at this

/-- There is a generic branch through each node, and it contains all restrictions of the node. -/
theorem exists_branch (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S) {s : ZFSet.{u}}
    (hs : s ∈ S) : ∃ b, IsGeneric (b3SouslinTreePoset S hS hT) b ∧ ∀ t ∈ S, t ⊆ s → t ∈ b := by
  obtain ⟨b, hb, hsb⟩ := exists_generic N (b3SouslinTreePoset S hS hT) hs
  exact ⟨b, hb, fun t ht h ↦ (isBranch_of_isGeneric hS hT hb).down s hsb t ht h⟩

/-- A branch meets a set of nodes of the ground model, or one of its nodes has no extension in the
set. -/
theorem meets_or_avoids (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) {s₀ : ZFSet.{u}}
    (hs₀ : s₀ ∈ b) {Q : ZFSet.{u} → Prop} (hQ : Definable1 N.carrier Q) :
    (∃ s ∈ b, Q s) ∨ ∃ s ∈ b, s₀ ⊆ s ∧ ∀ t ∈ S, s ⊆ t → ¬ Q t := by
  have hle := @souslinTreePoset_le_iff N S hS hT
  obtain ⟨s, hs, h, hsp⟩ := hb.meets_definable_denseBelow hs₀
    (Q := fun s ↦ Q s ∨ ∀ t ∈ S, s ⊆ t → ¬ Q t)
    ((hQ.or (DefinablePred.ball_const trans hS ((PureDelta0.subset 1 0).toDefinablePred.imp
      (hQ.reindex fun | 0 => 0 | n + 1 => n + 2).not))).of_iff fun _ _ ↦ Iff.rfl) fun q hq _ ↦ by
      by_cases h : ∃ t ∈ S, q ⊆ t ∧ Q t
      · obtain ⟨t, ht, hqt, h⟩ := h
        exact ⟨t, ht, hle.mpr ⟨ht, hq, hqt⟩, .inl h⟩
      push Not at h
      exact ⟨q, hq, hle.mpr ⟨hq, hq, fun _ h ↦ h⟩, .inr h⟩
  exact h.imp (fun h ↦ ⟨s, hs, h⟩) fun h ↦ ⟨s, hs, (hle.mp hsp).2.2, h⟩

namespace Reading

variable {Z E : ZFSet.{u}} {R : Set ZFSet.{u} → ZFSet.{u}} (r : Reading N hS hT Z E R)
include r

/-- A node of a branch which is paired with a member of `Z` puts it into the set read. -/
theorem of_mem (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) {s z : ZFSet.{u}} (hs : s ∈ b)
    (hz : z ∈ Z) (h : ZFSet.pair s z ∈ E) : z ∈ R b := (r.read b hb z hz).mpr ⟨s, hs, h⟩

/-- A node decides a member of `Z` if it is paired with it or no extension is. -/
@[expose] def Decides (_ : Reading N hS hT Z E R) (s z : ZFSet.{u}) : Prop :=
  ZFSet.pair s z ∈ E ∨ ∀ t ∈ S, s ⊆ t → ZFSet.pair t z ∉ E

/-- A node of a branch which decides a member of `Z` decides it correctly. -/
theorem mem_iff (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) {s z : ZFSet.{u}} (hs : s ∈ b)
    (hz : z ∈ Z) (h : r.Decides s z) : z ∈ R b ↔ ZFSet.pair s z ∈ E := by
  refine ⟨fun hzR ↦ h.resolve_right fun hn ↦ ?_, r.of_mem hb hs hz⟩
  obtain ⟨t, ht, h⟩ := (r.read b hb z hz).mp hzR
  rcases (isBranch_of_isGeneric hS hT hb).chain s hs t ht with h' | h'
  · exact hn t (hb.subset ht) h' h
  exact hn s (hb.subset hs) (fun _ h ↦ h) (r.mono t (hb.subset ht) s (hb.subset hs) h' _ h)

/-- Extensions of a node which decides a member of `Z` decide it. -/
theorem decides_mono {s t z : ZFSet.{u}} (hs : s ∈ S) (ht : t ∈ S) (hst : s ⊆ t)
    (h : r.Decides s z) : r.Decides t z :=
  h.imp (r.mono s hs t ht hst z) fun h w hw hsw ↦ h w hw fun _ hx ↦ hsw (hst hx)

end Reading

end TopologyByExample.Forcing.CoherentNormality
