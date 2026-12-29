/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Edges
public import TopologyByExample.Theorems.UniverseProperties.Punctures.Edges
import TopologyByExample.Forcing.Ambient.Ordinals

/-!
# From the ladder system to a normal first countable space

Each incidence has a weight. At the upper endpoint it is the index
on the ladder, and at the lower endpoint it is the threshold. Every
two-colouring admits cutoffs separating the colours. Separating all
vertices at once would give a simultaneous separator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Cardinal
open _root_.TopologyByExample.CoherentNormality.Punctures

private abbrev o := Ordinal.omega.{0} 1
private abbrev I := o.ToType
private abbrev idx (i : I) : ZFSet.{0} := toZFSetOrderIso o i

private theorem size : #I ≤ ℵ₁ := by
  rw [I, o, mk_toType, Ordinal.card_omega]

private theorem atIndex (i : I) : idx i ∈ aleph1In (Set.univ : Set ZFSet.{0}) := by
  rw [aleph1In_univ]
  exact (toZFSetOrderIso o i).property

private abbrev Links (D : Edges.{0}) := {i : I // idx i ∈ D.E} × ℕ

private theorem cutoffs {D : Edges.{0}} (t : Links D → I)
    (w : Links D → ℕ) (ht : ∀ x, idx (t x) = D.tip (idx x.1.val) (zfNat x.2))
    (hw : ∀ x, D.cut (idx x.1.val) (zfNat x.2) = zfNat (w x))
    (hc : ∀ A ∈ (Set.univ : Set ZFSet.{0}), A ⊆ aleph1In Set.univ →
      ∃ g ∈ (Set.univ : Set ZFSet.{0}), ZFSet.IsFunc (aleph1In Set.univ) ZFSet.omega g ∧
        D.Separates A g)
    (A : Set I) : ∃ p : I → ℕ, ∀ x : Links D, p x.1.val ≤ x.2 → p (t x) ≤ w x →
      (x.1.val ∈ A ↔ t x ∈ A) := by
  let S := (setEquivSubset o A : ZFSet.{0})
  have hs : S ⊆ aleph1In (Set.univ : Set ZFSet.{0}) := by
    rw [aleph1In_univ]
    exact (setEquivSubset o A).property
  obtain ⟨g, -, hf, hg⟩ := hc S (Set.mem_univ _) hs
  choose f hval using fun i ↦ mem_omega_iff.mp (apply_mem_codomain hf (atIndex i))
  have hb (i : I) : ∃ n : ℕ, idx i ∈ D.E → ∀ j ≥ n,
      D.cut (idx i) (zfNat j) ∈ apply g (D.tip (idx i) (zfNat j)) ∨
        (idx i ∈ S ↔ D.tip (idx i) (zfNat j) ∈ S) := by
    by_cases hi : idx i ∈ D.E
    · obtain ⟨k, hk, hk'⟩ := hg _ hi
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k + 1, fun _ j hj ↦ hk' _ (zfNat_mem_omega j) (zfNat_mem_iff.mpr hj)⟩
    exact ⟨0, fun hi' ↦ (hi hi').elim⟩
  choose b hb using hb
  refine ⟨fun i ↦ max (b i) (f i), fun x hx hx' ↦ ?_⟩
  have hh := hb _ x.1.property x.2 (le_trans (le_max_left _ _) hx)
  rw [← ht x, hw x, hval (t x)] at hh
  have he := hh.resolve_left (fun h ↦ (zfNat_mem_iff.mp h).not_ge
    (le_trans (le_max_right _ _) hx'))
  exact toZFSetOrderIso_mem_setEquivSubset_iff.symm.trans
    (he.trans toZFSetOrderIso_mem_setEquivSubset_iff)


/-- A ladder witness contradicts collectionwise Hausdorff separation of
closed discrete sets of size at most ℵ₁ in normal first countable T₁ spaces. -/
theorem WitnessIn.not_cwh (h : WitnessIn (Set.univ : Set ZFSet.{0})) : ¬ FirstCountableCwh := by
  obtain ⟨D, hd, hc, hn⟩ := h
  have ht (x : Links D) : ∃ a : I, idx a = D.tip (idx x.1.val) (zfNat x.2) := by
    have hy := isOrdinal_aleph1In.subset_of_mem (hd.sub x.1.property)
      (hd.tip_lt x.1.property (zfNat_mem_omega x.2))
    rw [aleph1In_univ] at hy
    exact exists_toZFSetOrderIso_eq hy
  choose t ht using ht
  choose w hw using fun x : Links D ↦ mem_omega_iff.mp
    (hd.cut_nat x.1.property (zfNat_mem_omega x.2))
  have hne (x : Links D) : x.1.val ≠ t x := by
    have hx := hd.tip_lt x.1.property (zfNat_mem_omega x.2)
    rw [← ht x] at hx
    exact (toZFSetOrderIso_mem_iff.mp hx).ne'
  intro hF
  obtain ⟨p, hp⟩ := hF.edges size (fun x : Links D ↦ x.1.val) t Prod.snd w hne
    (cutoffs t w ht hw hc)
  let g := funGraph o.toZFSet (fun x ↦ zfNat (p ((toZFSetOrderIso o).symm x)))
  have hv (a : I) : apply g (idx a) = zfNat (p a) := by
    rw [apply_funGraph _ (toZFSetOrderIso o a).property]
    exact congrArg (fun i ↦ zfNat (p i)) (OrderIso.symm_apply_apply _ a)
  apply hn
  rw [aleph1In_univ]
  refine ⟨g, Set.mem_univ _, isFunc_funGraph (fun _ ↦ zfNat_mem_omega _), fun e he ↦ ?_⟩
  have he' := hd.sub he
  rw [aleph1In_univ] at he'
  obtain ⟨i, rfl⟩ := exists_toZFSetOrderIso_eq he'
  refine ⟨_, zfNat_mem_omega (p i), fun j hj hpj ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
  let x : Links D := (⟨i, he⟩, n)
  change D.cut (idx x.1.val) (zfNat x.2) ∈ apply g (D.tip (idx x.1.val) (zfNat x.2))
  rw [hw x, ← ht x, hv]
  exact zfNat_mem_iff.mpr (hp x (zfNat_mem_iff.mp hpj).le)

end TopologyByExample.Forcing.VariableLadders
