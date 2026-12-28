/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CodeClub

/-!
# Diamond decoding together with countable sequence reflection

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

/-- The observed argument at the cut. -/
def observed (I : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u}) (δ : ZFSet.{u}) :=
  val (upTo (S := I) δ G) (c.target.pick δ (csIterP M I δ))

/-- A single high cut both reflects the requested relation and guesses
the appropriate initial segment of the entire final table. -/
theorem exact_cut (h : c.Covers I) (hg : FinalGeneric I G)
    (hp : AllPic I) (hc : CHIn M.carrier) {U : ZFSet.{u} → ZFSet.{u} → Prop}
    (hu : Eventual hg U) (hb : B ∈ (M.extend _ hg).carrier)
    (hs : B ⊆ ZFSet.prod (aleph2In M.carrier) L) :
    ∃ δ, Reflects hg δ U ∧ Marked (c.observed I G δ) T ∧
      ∀ a l, letter (c.observed I G δ) a l ↔ a ∈ δ ∧ ZFSet.pair a l ∈ B := by
  have hk : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨R, hr, hr'⟩ := ground_relation hg (prod_mem hk c.small.mem) hb hs
  obtain ⟨C, hm, hcl, hshort⟩ := c.club h hg (hp.alephNatIn_eq hc hg 2) hr
  obtain ⟨δ, hδ, hd, ho⟩ := c.O.reflect hg hp hc hu
    (c.encoded_mem (csIterP_mem I hk) hr) ZFSet.sep_subset hm hcl
  have hdκ := hd.index
  have hd' := isOrdinal_aleph2In.isTransitive _ hdκ
  have h0 : ∅ ∈ upTo (S := I) δ G := (generic_upTo hg hdκ).one_mem
  refine ⟨δ, hd, c.marked h0.1 h0, fun a l ↦ ?_⟩
  rw [observed, c.read hd' h0 (fun _ h ↦ h.1), hr']
  constructor
  · rintro ⟨ha, hl, p, hpg, y, hy, hgy, β, hβ, hlink⟩
    have hz := ZFSet.pair_mem_prod.mpr ⟨hd' ha, hl⟩
    obtain ⟨_, γ, hγ, q, _, z, hz', hlink', hqr⟩ := ZFSet.mem_sep.mp ((ho y hy).mp hgy)
    obtain ⟨rfl, rfl⟩ := c.unique h (hd' hβ) hγ hz hz' (hd' hy)
      ((c.cut_link I hdκ hβ).mp hlink) hlink'
    exact ⟨ha, hz, p, hpg.2, hqr⟩
  rintro ⟨ha, hz, h⟩
  have hl := (ZFSet.pair_mem_prod.mp hz).2
  obtain ⟨p, hpg, hpr, β, hβ, y, hy, hlink⟩ := hshort δ hδ a ha l hl h
  have ht := (c.cut_link I hdκ hβ).mpr hlink
  have hpc := (ZFSet.mem_sep.mp ht.1).1
  refine ⟨ha, hl, p, ⟨hpc, hpg⟩, y, hy, (ho y hy).mpr ?_, β, hβ, ht⟩
  exact ZFSet.mem_sep.mpr ⟨hd' hy, β, hd' hβ, p, hg.subset hpg, _, hz, hlink, hpr⟩

end Codec

end Guessing

end TopologyByExample.Forcing.TightIteration
