/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.OpenProblems.Resolved.TightModel.Decoded
public import TopologyByExample.OpenProblems.Resolved.TightModel.ReadBits

/-!
# Uniqueness and bounded existence of codes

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

/-- Final carrier. -/
abbrev full (I : CSIterSpec M (aleph2In M.carrier)) := csIterP M I (aleph2In M.carrier)

/-- Numberings are injective on every prefix carrier. -/
def Covers (I : CSIterSpec M (aleph2In M.carrier)) :=
  ∀ β ∈ aleph2In M.carrier, IsInjection (csIterP M I β) (aleph2In M.carrier)
    (apply c.J.f (csIterP M I β))

/-- The actual scheduled iteration is covered. -/
theorem covers {φ : ZFFormula} {hΩ : space M T L ∈ M.carrier} (d₀ : Portfolio φ hΩ)
    (w : D = tc d₀.graph) (hc : GCHIn M.carrier) : c.Covers (d₀.run c.target) := by
  intro β hb
  exact c.J.inj _ (w.symm ▸ carrier_mem d₀ c.target hb)
    (d₀.size c.target hc (ZFSet.mem_insert_of_mem _ hb))

/-- Agreement of the two ways of recovering a prefix. -/
theorem link_iff (I : CSIterSpec M (aleph2In M.carrier)) (ha : α ∈ M.carrier)
    (hb : β ∈ M.carrier) (hs : β ⊆ α) :
    c.link (csIterP M I α) β p z y ↔
      p ∈ csIterP M I β ∧ ∃ i ∈ aleph2In M.carrier, ZFSet.pair p i ∈
        apply c.J.f (csIterP M I β) ∧ ZFSet.pair (ZFSet.pair (ZFSet.pair β i) z) y ∈ c.e := by
  unfold link
  rw [portion_eq I ha hb hs]

/-- The same number can only code one condition and one letter in one column. -/
theorem unique (h : c.Covers I) (hb : β ∈ aleph2In M.carrier) (hγ : γ ∈ aleph2In M.carrier)
    (hz : z ∈ ZFSet.prod (aleph2In M.carrier) L) (hx : x ∈ ZFSet.prod (aleph2In M.carrier) L)
    (hy : y ∈ aleph2In M.carrier) (hl : c.link (full I) β p z y)
    (hl' : c.link (full I) γ q x y) : p = q ∧ z = x := by
  obtain ⟨hp, i, hi, hpi, he⟩ := (c.link_iff I aleph2In_mem (trans aleph2In_mem hb)
    (isOrdinal_aleph2In.isTransitive _ hb)).mp hl
  obtain ⟨hq, j, hj, hqj, hf⟩ := (c.link_iff I aleph2In_mem (trans aleph2In_mem hγ)
    (isOrdinal_aleph2In.isTransitive _ hγ)).mp hl'
  have heq := c.inj.2 _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hi⟩, hz⟩)
    _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hj⟩, hx⟩) _ hy he hf
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
  exact ⟨(h β hb).2 _ hp _ hq _ hi hpi hqj, h₂⟩

/-- Every piece of information has at least one bounded code. -/
theorem represents (h : c.Covers I) (hp : p ∈ full I)
    (hz : z ∈ ZFSet.prod (aleph2In M.carrier) L) :
    ∃ b ∈ aleph2In M.carrier, ∃ β ∈ b, ∃ y ∈ b, c.link (full I) β p z y := by
  obtain ⟨β, hb, hp⟩ := bounded I hp
  have hi := apply_mem_codomain (h _ hb).1 hp
  have hpi := CohenSymmetry.graph (h _ hb).1 hp
  have hdom := ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hi⟩, hz⟩
  have hy := apply_mem_codomain c.inj.1 hdom
  have he := CohenSymmetry.graph c.inj.1 hdom
  have hl := isLimitOrdinal_aleph2In (M := M.carrier)
  refine ⟨_, union_mem_of_isOrdinal isOrdinal_aleph2In (hl.2.2 _ hb) (hl.2.2 _ hy), _,
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), _,
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)), ?_⟩
  exact (c.link_iff I aleph2In_mem (trans aleph2In_mem hb)
    (isOrdinal_aleph2In.isTransitive _ hb)).mpr ⟨hp, _, hi, hpi, he⟩

/-- Replacing the final carrier by the cut carrier leaves earlier links unchanged. -/
theorem cut_link (I : CSIterSpec M (aleph2In M.carrier))
    (ha : α ∈ aleph2In M.carrier) (hb : β ∈ α) :
    c.link (csIterP M I α) β p z y ↔ c.link (full I) β p z y := by
  have hb' := isOrdinal_aleph2In.isTransitive.mem_trans hb ha
  rw [c.link_iff I (trans aleph2In_mem ha) (trans (trans aleph2In_mem ha) hb)
    ((isOrdinal_aleph2In.mem ha).isTransitive _ hb), full, c.link_iff I aleph2In_mem
    (trans aleph2In_mem hb') (isOrdinal_aleph2In.isTransitive _ hb')]

end Codec

end Guessing

end TopologyByExample.Forcing.TightIteration
