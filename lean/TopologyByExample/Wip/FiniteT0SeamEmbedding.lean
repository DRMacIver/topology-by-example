/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0PerfectSeam
public import TopologyByExample.Wip.FiniteT0FastEmbed
public import TopologyByExample.Wip.FiniteT0FastUpperMask
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Retaining vertex labels on both sides of a checked gluing

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function CategoryTheory

namespace TopologyByExample.FinitePoset.Code

variable {c k : Code} {g : List ℕ} {t : ℕ}

/-- A chart with prescribed labels, including on its intersection with other charts. -/
theorem chart (h : c.packedEmbedding k g t = true) :
    ∃ e : k.Space ≃ₜ (↑(c.maskSet t) : Set c.Space),
      ∀ x, (e x).val.val = g.getD x.val 0 := by
  have he := embedCheck_of_packed h
  obtain ⟨u, _⟩ := exists_equiv_of_embedCheck he
  simp only [embedCheck, Bool.and_eq_true, Nat.beq_eq] at he
  obtain ⟨⟨⟨⟨hlen, hlt⟩, hor⟩, _⟩, hord⟩ := he
  have hi (a : k.Space) : a.val < g.length := hlen ▸ a.lt
  let f : k.Space → c.maskSet t := fun a ↦
    ⟨⟨g.getD a.val 0, by
      rw [List.getD_eq_getElem _ _ (hi a)]
      simpa using allIdx_eq_true.mp hlt a.val (hi a)⟩, mem_maskSet.mpr (by
        rw [← hor, testBit_orIdx]
        refine ⟨a.val, hi a, ?_⟩
        rw [Nat.testBit_two_pow, decide_eq_true_eq]
        exact (List.getD_eq_getElem g 0 (hi a)).symm)⟩
  have hf (a b : k.Space) : f a ≤ f b ↔ a ≤ b := by
    change (c.row (g.getD b.val 0)).testBit (g.getD a.val 0) = true ↔
      (k.row b.val).testBit a.val = true
    have hb := allIdx_eq_true.mp hord b.val b.lt
    rw [Nat.zero_add, ← k.row_eq_getElem b.lt] at hb
    have eq := allIdx_eq_true.mp hb a.val (hi a)
    rw [Nat.zero_add, beq_iff_eq, bit_eq_testBit, bit_eq_testBit,
      ← List.getD_eq_getElem _ 0 (hi a)] at eq
    rw [eq]
  let e := Equiv.ofBijective f ((Nat.bijective_iff_injective_and_card f).mpr
    ⟨fun a b eq ↦ le_antisymm ((hf a b).mp eq.le) ((hf b a).mp eq.ge), Nat.card_congr u⟩)
  exact ⟨(homeomorphOfOrderEquiv e hf).trans (finsetCoeHomeomorph _).symm, fun _ ↦ rfl⟩

end TopologyByExample.FinitePoset.Code

namespace TopologyByExample.FinitePoset.PerfectWedge

/-- Injectivity at one base point suffices for a connected source. -/
theorem move_injection {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] (f : C(X, Y)) (x y : X)
    (h : Injective (FundamentalGroup.map f x)) : Injective (FundamentalGroup.map f y) := by
  let p : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath x y))
  intro a b he
  apply (asIso p).symm.conj.injective
  apply h
  apply End.ext
  change (FundamentalGroupoid.map f).map (p ≫ a.asHom ≫ inv p) =
    (FundamentalGroupoid.map f).map (p ≫ b.asHom ≫ inv p)
  have eq := congrArg End.asHom he
  change (FundamentalGroupoid.map f).map a.asHom = (FundamentalGroupoid.map f).map b.asHom at eq
  simp only [Functor.map_comp, eq]

assert_standard_axioms move_injection
assert_standard_axioms TopologyByExample.FinitePoset.Code.chart

end TopologyByExample.FinitePoset.PerfectWedge
