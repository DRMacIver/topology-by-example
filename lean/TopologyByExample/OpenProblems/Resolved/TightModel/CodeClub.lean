/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CodeLinks

/-!
# Simultaneous bounds for all positive letters in a column

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection HighDiamond

variable {α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Guessing

open TreePoset StageChoice

variable {T : ZFSet.{u}}

namespace Codec

variable (c : Codec M D T L)

/-- A bound b on both indices of one hit in the full filter. -/
def Hit (C g R a l b : ZFSet.{u}) :=
  ∃ p ∈ g, ZFSet.pair p (ZFSet.pair a l) ∈ R ∧
    ∃ β ∈ b, ∃ y ∈ b, c.link C β p (ZFSet.pair a l) y

/-- The hit test is first order in the final extension. -/
theorem hit_def (hs : M.carrier ⊆ W) (hc : C ∈ W) (hg : g ∈ W) (hr : R ∈ W) :
    Definable3 W (c.Hit C g R) := by
  have hj := hs c.J.mem
  have he := hs c.mem
  have hk := hs aleph2In_mem
  unfold Hit link
  zfdef [portion_def (V := W), LevelSelection.Deck.def_apply (V := W)]
  all_goals first
    | exact fun _ ha _ hb ↦ portion_mem ha hb
    | exact fun _ ha _ hb ↦ apply_mem ha hb

/-- There is a club of cuts below which every hit has a short code. -/
theorem club (h : c.Covers I) (hg : FinalGeneric I G)
    (he : aleph2In (M.extend _ hg).carrier = aleph2In M.carrier)
    (hr : R ∈ M.carrier) :
    ∃ C ∈ (M.extend _ hg).carrier, IsClubInAt (aleph2In M.carrier) C ∧
      ∀ δ ∈ C, ∀ a ∈ δ, ∀ l ∈ L, (∃ p ∈ G, ZFSet.pair p (ZFSet.pair a l) ∈ R) →
        ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a l) ∈ R ∧ ∃ β ∈ δ, ∃ y ∈ δ,
          c.link (full I) β p (ZFSet.pair a l) y := by
  let W := (M.extend _ hg).carrier
  let P := csIterPoset M I (ZFSet.mem_insert _ _)
  have hs : M.carrier ⊆ W := subset_genericExtension _ hg.one_mem
  have hd := c.hit_def hs (hs P.P_mem) (genericSet_mem_genericExtension P hg.toIsFilter) (hs hr)
  have h1 : aleph1In M.carrier ∈ aleph2In W := he.symm ▸ aleph1In_mem_aleph2In
  have hl : HasInjectionIn W L (aleph1In M.carrier) := c.small.inj.in_larger_model hs
  obtain ⟨C, hc, hcl, hC⟩ := club_witnesses (aleph2In_mem (M := W)) (regular_two W)
    aleph1In_mem_aleph2In (hs c.small.mem) h1 hl hd
  change aleph2In W = _ at he
  rw [he] at hcl hC
  refine ⟨C, hc, hcl, ?_⟩
  rintro δ hδ a ha l hl ⟨p, hp, hpr⟩
  have hd' := isOrdinal_aleph2In.mem (hcl.1 hδ)
  have ha' := isOrdinal_aleph2In.isTransitive.mem_trans ha (hcl.1 hδ)
  obtain ⟨b, hb, β, hβ, y, hy, ht⟩ := c.represents h (hg.subset hp)
    (ZFSet.pair_mem_prod.mpr ⟨ha', hl⟩)
  obtain ⟨d, hd, q, hq, hqr, γ, hγ, u, hu, hlink⟩ := (hC δ hδ).2 a ha l hl
    ⟨b, hb, p, (mem_genericSet hg.subset).mpr hp, hpr, _, hβ, _, hy, ht⟩
  exact ⟨q, (mem_genericSet hg.subset).mp hq, hqr, γ, hd'.isTransitive.mem_trans hγ hd,
    u, hd'.isTransitive.mem_trans hu hd, hlink⟩

end Codec

end Guessing

end TopologyByExample.Forcing.TightIteration
