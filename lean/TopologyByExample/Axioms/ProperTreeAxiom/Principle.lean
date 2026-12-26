/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.ProperForcingAxiom

/-!
# The proper forcing axiom for a Souslin tree

Let `T` be a Souslin tree. Forcing with a poset `P` keeps `T` Souslin if no name for an antichain
of `T` names an uncountable set. A name for an antichain is given by a set `A` of pairs of a
condition and a node, such that nodes with compatible conditions are equal or incomparable. This
gives a definition of posets which keep `T` in terms of the order of `P` only, and with it the
axiom: for some Souslin tree `T`, every proper poset which keeps `T` has filters meeting any `ℵ₁`
open dense sets.

Every `σ`-centred poset keeps all Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.SetTheory

open SuslinLine

/-- The poset `P` keeps the tree `T`: if a set `A` of pairs of a condition and a node is a name for
an antichain of `T`, then every condition has an extension `q` for which the nodes given by
conditions compatible with `q` lie in a countable set. -/
def KeepsTree (T : BinarySouslinTree) (P : Type*) [Preorder P] : Prop :=
  ∀ A : Set (P × T.Node),
    (∀ a ∈ A, ∀ b ∈ A, Compatible a.1 b.1 → a.2 ≠ b.2 → ¬ T.Prefix a.2 b.2) →
    ∀ p : P, ∃ q, p ≤ q ∧ ∃ C : Set T.Node, C.Countable ∧ ∀ a ∈ A, Compatible a.1 q → a.2 ∈ C

/-- **The proper forcing axiom for a Souslin tree**: for some Souslin tree `T`, every proper poset
which keeps `T` has generic filters for any `ℵ₁` open dense sets. -/
def ProperTreeAxiom : Prop :=
  ∃ T : BinarySouslinTree, ∀ (P : Type) [Preorder P] [Nonempty P], IsProper P → KeepsTree T P →
    ∀ D : Set (Set P), (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) → #D ≤ ℵ₁ →
      ∃ G : Set P, IsGenericFilter D G

variable {T : BinarySouslinTree}

/-- A poset keeps a tree if a dense part of it does. -/
theorem KeepsTree.of_dense {P Q : Type*} [Preorder P] [Preorder Q] (h : KeepsTree T P) (i : P ↪o Q)
    (hi : ∀ q, ∃ p, q ≤ i p) : KeepsTree T Q := by
  intro A hA q₀
  obtain ⟨p₀, hp₀⟩ := hi q₀
  obtain ⟨p, hp, C, hC, hAC⟩ := h {a | ∃ x, (x, a.2) ∈ A ∧ x ≤ i a.1}
    (fun a ⟨x, hx, hxa⟩ b ⟨y, hy, hyb⟩ ⟨r, har, hbr⟩ ↦ hA _ hx _ hy
      ⟨i r, hxa.trans (i.monotone har), hyb.trans (i.monotone hbr)⟩) p₀
  refine ⟨i p, hp₀.trans (i.monotone hp), C, hC, fun a ha ⟨r, har, hpr⟩ ↦ ?_⟩
  obtain ⟨s, hs⟩ := hi r
  exact hAC (s, a.2) ⟨a.1, ha, har.trans hs⟩ ⟨s, le_rfl, i.le_iff_le.mp (hpr.trans hs)⟩

/-- `σ`-centred posets keep all Souslin trees: the nodes given by the conditions of one centred set
form an antichain. -/
theorem IsSigmaCentred.keepsTree {P : Type*} [Preorder P] (h : IsSigmaCentred P) :
    KeepsTree T P := by
  classical
  obtain ⟨F, hF, hc, hU⟩ := h
  intro A hA p
  refine ⟨p, le_rfl, ⋃ c ∈ F, {s | ∃ q ∈ c, (q, s) ∈ A},
    hF.biUnion fun c hcF ↦ T.antichains _ fun s ⟨q, hq, hs⟩ t ⟨r, hr, ht⟩ hne ↦ ?_,
    fun a ha _ ↦ ?_⟩
  · obtain ⟨u, hu⟩ := hc c hcF {q, r} (by simp [Set.insert_subset_iff, hq, hr])
    exact hA _ hs _ ht ⟨u, hu q (by simp), hu r (by simp)⟩ hne
  · obtain ⟨c, hcF, hac⟩ := Set.mem_sUnion.mp (hU ▸ Set.mem_univ a.1)
    exact Set.mem_biUnion hcF ⟨a.1, hac, ha⟩

/-- The axiom for dense sets which need not be open. -/
theorem properTreeAxiom_iff_cofinal :
    ProperTreeAxiom ↔ ∃ T : BinarySouslinTree, ∀ (P : Type) [Preorder P] [Nonempty P],
      IsProper P → KeepsTree T P → ∀ D : Set (Set P), (∀ d ∈ D, IsCofinal d) → #D ≤ ℵ₁ →
        ∃ G : Set P, IsGenericFilter D G := by
  refine exists_congr fun T ↦ ⟨fun h P _ _ hP hT D hD hle ↦ ?_, fun h P _ _ hP hT D hD hle ↦
    h P hP hT D (fun d hd ↦ (hD d hd).2) hle⟩
  let up (d : Set P) : Set P := {p | ∃ q ∈ d, q ≤ p}
  obtain ⟨G, hG, hmeet⟩ := h P hP hT (up '' D) (by
    rintro _ ⟨d, hd, rfl⟩
    refine ⟨fun _ _ hpq ⟨r, hrd, hrp⟩ ↦ ⟨r, hrd, hrp.trans hpq⟩, fun p ↦ ?_⟩
    obtain ⟨q, hqd, hpq⟩ := hD d hd p
    exact ⟨q, ⟨q, hqd, le_rfl⟩, hpq⟩) (Cardinal.mk_image_le.trans hle)
  refine ⟨G, hG, fun d hd ↦ ?_⟩
  obtain ⟨p, hpG, q, hqd, hqp⟩ := hmeet (up d) (Set.mem_image_of_mem up hd)
  exact ⟨q, hG.2.2 hqp hpG, hqd⟩

/-- The axiom gives a Souslin tree. -/
theorem ProperTreeAxiom.existsBinarySouslinTree (h : ProperTreeAxiom) : ExistsBinarySouslinTree :=
  let ⟨T, _⟩ := h
  ⟨T⟩

/-- The axiom implies Martin's axiom at `ℵ₁` for `σ`-centred posets. -/
theorem ProperTreeAxiom.martinsAxiomSigmaCentred (h : ProperTreeAxiom) :
    MartinsAxiomSigmaCentred ℵ₁ :=
  let ⟨_, h⟩ := h
  fun P _ _ hP ↦ h P (isProper_of_ccc (isSigmaCentred_ccc hP)) hP.keepsTree

end TopologyByExample.SetTheory
