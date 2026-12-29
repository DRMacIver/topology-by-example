/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Count

/-!
# Matching the complementary spaces

The cardinality of each infinite vector space over a prime field
is its dimension. Thus the two complements can be matched by an
additive isomorphism when infinite. In the finite case zero maps
suffice for a matching up to finite images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

open Cardinal hiding univ
open Module.Free

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N p i : ℕ}

theorem basis_size (D : Type) [AddCommGroup D] [Infinite D] [Fact p.Prime]
    [Module (ZMod p) D] : #(ChooseBasisIndex (ZMod p) D) = #D := by
  let I := ChooseBasisIndex (ZMod p) D
  let a := chooseBasis (ZMod p) D
  have : Infinite I := ⟨fun _ ↦ not_injective_infinite_finite a.equivFun a.equivFun.injective⟩
  exact (max_eq_left (mk_le_aleph0.trans (aleph0_le_mk I)) :
    max #I #(ZMod p) = #I).symm.trans ((mk_finsupp_of_infinite I (ZMod p)).symm.trans
      a.repr.toEquiv.cardinal_eq.symm)

theorem vector_iso_aux (p : ℕ) [Fact p.Prime] [Module (ZMod p) D] [Module (ZMod p) E]
    [Infinite D] [Infinite E] (he : #D = #E) : Nonempty (D ≃+ E) := by
  obtain ⟨a⟩ := Cardinal.eq.mp ((basis_size (p := p) D).trans (he.trans
    (basis_size (p := p) E).symm))
  let c := chooseBasis (ZMod p) D
  let b := chooseBasis (ZMod p) E
  exact ⟨(c.equiv b a).toAddEquiv⟩

theorem vector_iso (hp : p.Prime) (hD : ∀ x : D, p • x = 0)
    (hE : ∀ x : E, p • x = 0) [Infinite D] [Infinite E] (he : #D = #E) :
    Nonempty (D ≃+ E) := by
  have : Fact p.Prime := ⟨hp⟩
  let := AddCommGroup.zmodModule hD
  let := AddCommGroup.zmodModule hE
  exact vector_iso_aux p he

theorem Almost.zero [Finite D] : Almost (0 : D →+ E) 0 := Set.toFinite _

theorem Almost.iso (u : D ≃+ E) : Almost u.toAddMonoidHom u.symm.toAddMonoidHom := by
  unfold Almost
  simp

variable {C : AddSubgroup D} {B : AddSubgroup E} {e : D ≃ E}

theorem pair_step [NeZero N] (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : BohrEmbedding.Matches e) (hg : BohrEmbedding.Matches e.symm) (hp : p.Prime)
    (hc : Split (layer D p i) (layer D p (i + 1)) C)
    (hb : Split (layer E p i) (layer E p (i + 1)) B) :
    ∃ (u : C →+ B) (v : B →+ C), Almost u v ∧ Almost v u := by
  cases finite_or_infinite C with
  | inl h =>
    have := finite_complement hE hD hg hf hb hc
    exact ⟨0, 0, Almost.zero, Almost.zero⟩
  | inr h =>
    have hl := complement_le hD hE hf hg hc hb
    have : Infinite B := aleph0_le_mk_iff.mp ((aleph0_le_mk C).trans hl)
    obtain ⟨a⟩ := vector_iso hp (fun x : C ↦ Subtype.ext (hc.le x.property).1)
      (fun x : B ↦ Subtype.ext (hb.le x.property).1) (hl.antisymm
        (complement_le hE hD hg hf hb hc))
    exact ⟨_, _, Almost.iso a, Almost.iso a.symm⟩

end TopologyByExample.OpenProblems.Resolved.BohrLayers
