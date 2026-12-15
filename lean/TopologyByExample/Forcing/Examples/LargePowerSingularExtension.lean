/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularRich
public import TopologyByExample.Forcing.Examples.LargePowerSingularLevels
public import TopologyByExample.Forcing.Examples.LargePowerSingularColors
import TopologyByExample.Crosswalk.AssertDecl

/-!
# High-splitting families in the two forcing extensions

Start with CH and add branches indexed by any set containing the first
singular cardinal. Next add a prescribed number of Cohen reals. In the
last extension restrict to the first ℵ_ω branches. The small prefix
lists from the intermediate model still suffice there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}}

private theorem rich_subset {A B H R C : ZFSet.{u}} (h : Rich M A H R C) (hs : B ⊆ A) :
    Rich M B H R C := by
  intro n hn N hN S hS hf
  refine h n hn N hN S hS (fun x hx ↦ ⟨?_, (hf x hx).2⟩)
  intro z hz
  obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp ((hf x hx).1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hs ha⟩

private theorem levels_subset {N : Set ZFSet.{u}} (hmn : M ⊆ N)
    {A B H R : ZFSet.{u}} (hs : B ⊆ A) (h : SmallLevels M A H R) :
    SmallLevels N B H R := by
  intro β hβ
  obtain ⟨P, hp, hi, ht⟩ := h β hβ
  exact ⟨P, hmn hp, hi.in_larger_model hmn, fun x hx ↦ ht x (hs hx)⟩

/-- The family sentence holds after adding the specified number of reals. -/
def AfterCohen (n : ℕ) (M : CTM.{u}) : Prop :=
  ∀ G : Set ZFSet.{u}, ∀ hG : IsGeneric
    (cohenPoset M.carrier (alephNatIn M.carrier n) (alephNatIn_mem n)) G,
    Satisfies (M.extend _ hG).carrier familySentence

theorem afterCohen_of_generic (n : ℕ) (M : CTM.{u}) (hch : CHIn M.carrier)
    (A : ZFSet.{u}) (ha : A ∈ M.carrier) (hs : alephOmegaIn M.carrier ⊆ A)
    (G : Set ZFSet.{u}) (hg : IsGeneric (addOmega1Poset M.carrier A ha) G) :
    AfterCohen n (M.extend _ hg) := by
  let D := addOmega1Poset M.carrier A ha
  let N := M.extend D hg
  let H := aleph1In M.carrier
  let K := alephNatIn M.carrier n
  have hk : K ∈ M.carrier := alephNatIn_mem n
  have hm : M.carrier ⊆ N.carrier := subset_genericExtension D hg.one_mem
  have hcc : HasAleph2CC M.carrier D := addOmega1Poset_aleph2_cc_of_ch hch ha
  have hcl : IsCountablyClosedIn M.carrier D := addOmega1Poset_isCountablyClosed ha
  have hk' : alephNatIn N.carrier n = K :=
    aleph2CC_and_countablyClosed_preserves_alephNat M D hcl hcc hg n
  have hh : aleph1In N.carrier = H := countablyClosed_aleph1In_eq M D hcl hg
  have hA : alephOmegaIn N.carrier = alephOmegaIn M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephOmega M D hcl hcc hg
  let R := val G (bitsName D (ZFSet.prod A H))
  have hr : R ∈ N.carrier := ⟨_, bitsName_mem D (TransitiveModel.prod_mem ha aleph1In_mem),
    isName_bitsName D _, rfl⟩
  obtain ⟨C, hc, hbc, hcof⟩ := exists_colors M.carrier
  have hsep : Separated A H R := separated_of_generic ha hg (fun _ h ↦ mem_bitsName hg h)
  have hl : SmallLevels N.carrier A H R := hh ▸
    smallLevels_of_ch (countablyClosed_preserves_chIn M D hcl hg hch) (hm ha) hr
  let Q := cohenPoset N.carrier (alephNatIn N.carrier n) (alephNatIn_mem n)
  have hw : RichWith N.carrier A H R C Q.P Q.le := by
    have hraw := richWith_generic M hch ha hk hc hcof hg
    obtain ⟨he, he'⟩ := cohen_absolute hm hk
    have hq : Q = cohenPoset N.carrier K (hm hk) := by
      unfold Q
      congr 1
    rw [hq, he, he']
    exact hraw
  intro J hj
  let L := N.extend Q hj
  have hnl : N.carrier ⊆ L.carrier := subset_genericExtension Q hj.one_mem
  have hccc : HasCCC N.carrier Q := cohenPoset_hasCCC (alephNatIn_mem n)
  have hrich := rich_of_richWith N Q hj (hm ha) (hm aleph1In_mem) hr (hm hc) hw
  rw [satisfies_familySentence_iff]
  unfold ExistsFamilyIn
  rw [ccc_alephOmegaIn_eq N Q hccc hj, ccc_aleph1In_eq N Q hccc hj, hA, hh]
  exact ⟨R, hnl hr, C, hnl (hm hc), hbc, fun a h b h' ↦ hsep a (hs h) b (hs h'),
    levels_subset hnl hs hl, rich_subset hrich hs⟩

assert_standard_axioms afterCohen_of_generic

end TopologyByExample.Forcing.Singular
