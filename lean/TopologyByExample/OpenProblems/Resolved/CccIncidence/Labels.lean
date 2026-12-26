/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Pic
public import TopologyByExample.Forcing.ProperIteration.ChainCondition
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Common labels after lifting an isomorphism

A parameter coding the check names on the label set suffices for every
iteration stage whose largest condition is the empty set. Genericity
returns labels from the lifted submodels to the original ones.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- The ground submodels contain the label set and the names of common labels. -/
structure LabelData (A K L : ZFSet.{u}) : Prop where
  /-- The label set belongs to the first model. -/
  left : A ∈ K
  /-- The label set belongs to the second model. -/
  right : A ∈ L
  /-- A common label has a common name. -/
  names : ∀ x ∈ A, x ∈ K → x ∈ L → check ∅ x ∈ K ∧ check ∅ x ∈ L

/-- Include the graph of the check operation and the label set among the parameters. -/
theorem exists_label_frame {M : CTM.{u}} (hCH : CHIn M.carrier)
    (spec : CSIterSpec M (aleph2In M.carrier)) {A x : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hx : x ∈ M.carrier) :
    ∃ θ K L h i j, Frame spec θ K L h i j ∧ LabelData A K L ∧ x ∈ K ∧ x ∈ L ∧
      ∀ γ ∈ K, γ ∈ aleph2In M.carrier → γ ∈ j := by
  have := M.model
  obtain ⟨C, hc, hC, hd, he⟩ := mkFuncIn_mem hA (F := check ∅)
    (fun _ ha ↦ check_mem (empty_mem _) (trans hA ha)) (definable2_check (empty_mem _))
  obtain ⟨θ, K, L, h, i, j, F, hl, hr, hs⟩ :=
    exists_frame hCH spec (pair_mem (pair_mem hA hc) hx)
  have proj {N} (hN : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
      (hp : ZFSet.pair (ZFSet.pair A C) x ∈ N) :
      A ∈ N ∧ x ∈ N ∧ ∀ a ∈ A, a ∈ N → check ∅ a ∈ N := by
    obtain ⟨hp', hx'⟩ := elemSubmodel_pair_proj_mem F.iso.mem F.iso.regular hN.2.2 hp
    obtain ⟨ha', hc'⟩ := elemSubmodel_pair_proj_mem F.iso.mem F.iso.regular hN.2.2 hp'
    refine ⟨ha', hx', fun a ha hn ↦ ?_⟩
    rw [← he a ha]
    exact elemSubmodel_apply_mem F.iso.mem F.iso.regular hN.2.2 hc' hn hC (hd.symm ▸ ha)
  obtain ⟨ha, hxk, hck⟩ := proj F.iso.left hl
  obtain ⟨ha', hxl, hcl⟩ := proj F.iso.right hr
  exact ⟨_, _, _, _, _, _, F, ⟨ha, ha', fun a h₁ h₂ h₃ ↦
    ⟨hck a h₁ h₂, hcl a h₁ h₃⟩⟩, hxk, hxl, hs⟩

/-- Lifting fixes all common labels, even when other common elements move. -/
theorem lift_labels (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {A θ K L h q g : ZFSet.{u}} (H : IsoPair M.carrier θ K L h)
    (data : LabelData A K L) (hfix : ∀ x ∈ K, x ∈ L → apply h x = x)
    (ho : P.one = ∅) (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hP : P.P ∈ K) (hL : P.le ∈ K) (hhP : apply h P.P = P.P) (hhL : apply h P.le = P.le)
    (hg : IsNGenericIn M.carrier P K q) (hm : Moves P K h q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hq : q ∈ G)
    (hev : ∀ τ ∈ K, IsName P.P τ → apply g (val G τ) = val G (apply h τ)) :
    FixesLabels A (genericSubmodel P K G) (genericSubmodel P L G) g := by
  have := M.model
  intro x hx hxk hxl
  have back {N} (hN : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
      (hp : P.P ∈ N) (hl : P.le ∈ N) (ha : A ∈ N) (hng : IsNGenericIn M.carrier P N q)
      (hxn : x ∈ genericSubmodel P N G) : x ∈ N := by
    have h1 : P.one ∈ N := ho ▸ elemSubmodel_empty_mem H.mem H.regular H.omega hN.2.2 ⟨_, hp⟩
    obtain ⟨τ, hτ, hn, he⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hxn
    rw [← he] at hx ⊢
    exact genericSubmodel_val_mem_ground M P H.mem H.regular H.omega hpow hN hp hl h1 ha
      hτ hn hng hG hq hx
  obtain ⟨hk, hl⟩ := data.names x hx (back H.left hP hL data.left hg hxk)
    (back H.right (hhP ▸ H.image hP) (hhL ▸ H.image hL) data.right
      (generic_right H hP hL hhP hhL hg hm) hxl)
  have e := hev _ hk (isName_check (show ∅ ∈ P.P from ho ▸ P.one_mem_P) _)
  rwa [hfix _ hk hl, val_check (show ∅ ∈ G from ho ▸ hG.one_mem)] at e

end TopologyByExample.Forcing.ProperIteration
