/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Spaces.PairedMooreSeparation

/-!
# A Lindelöf `ω`-stable space whose square is not Lindelöf

J. T. Moore's L-space (*A solution to the L space problem*, J. Amer. Math. Soc. 19 (2006)) is a
subspace of a power of the circle. It is hereditarily Lindelöf, so an open set depends on
countably many coordinates, and its projections to countable initial segments of coordinates are
countable. Hence every continuous map into a second-countable `T₀` space has countable image, and
the space is `ω`-stable. The same holds for its sum with the copy in which the oscillation function
is increased by one. The two copies are matched by a cover of their product without a countable
subcover.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Resolved.MooreStable

open PairedMoore

/-- Membership of the points of a summand in an open subset of the power of the circle depends only
on the coordinates up to some countable ordinal. -/
public theorem dependence (b : Bool) {O : Set (Ω → UnitAddCircle)} (hO : IsOpen O) :
    ∃ δ : Ω, ∀ x : Copy b, embed z (colour b) x ∈ O → ∀ y : Ω → UnitAddCircle,
      (∀ α ≤ δ, y α = embed z (colour b) x α) → y ∈ O := by
  have hl := hereditarily_lindelof b
  have hx (x : Copy b) : ∃ (W : Set (Copy b)) (a : Ω), IsOpen W ∧
      (x ∈ embed z (colour b) ⁻¹' O → x ∈ W ∧ ∀ u ∈ W, ∀ y : Ω → UnitAddCircle,
        (∀ α ≤ a, y α = embed z (colour b) u α) → y ∈ O) := by
    by_cases hx : x ∈ embed z (colour b) ⁻¹' O
    · obtain ⟨I, B, hB, hs⟩ := isOpen_pi_iff.mp hO _ hx
      obtain ⟨a, ha⟩ := I.finite_toSet.bddAbove
      refine ⟨embed z (colour b) ⁻¹' (Set.pi (I : Set Ω) B), a,
        (isOpen_set_pi I.finite_toSet fun α hα ↦ (hB α hα).1).preimage
          (isInducing_embed _ _).continuous, fun _ ↦ ⟨fun α hα ↦ (hB α hα).2, ?_⟩⟩
      exact fun u hu y hy ↦ hs fun α hα ↦ by rw [hy α (ha hα)]; exact hu α hα
    · exact ⟨∅, ⊥, isOpen_empty, fun h ↦ (hx h).elim⟩
  choose W a hW h using hx
  obtain ⟨t, htc, htV, hcov⟩ := (HereditarilyLindelofSpace.isLindelof
    (embed z (colour b) ⁻¹' O)).elim_nhds_subcover W fun x hx ↦ (hW x).mem_nhds (h x hx).1
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (htc.image a)
  refine ⟨δ, fun x hx y hy ↦ ?_⟩
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp (hcov hx)
  exact (h p (htV p hp)).2 x hxp y fun α hα ↦ hy α (hα.trans (hδ (mem_image_of_mem a hp)))

/-- The projection of a summand to a countable initial segment of coordinates is countable. -/
public theorem countable_projection (b : Bool) (δ : Ω) :
    (range fun (x : Copy b) (α : Iic δ) ↦ embed z (colour b) x α.val).Countable := by
  let f (x : Copy b) (α : Iic δ) := embed z (colour b) x α.val
  let g (s : Ω → ℕ) (α : Iic δ) := (s α.val + b.toNat + 1) • z α.val
  have hi := countable_oscillations coherentFTO_coherentSeq lowerTraceAxioms δ
  refine (((OmegaOne.countable_Iic δ).image (fun β ↦ f ⟨β⟩)).union (hi.image g)).mono ?_
  rintro _ ⟨⟨β⟩, rfl⟩
  rcases le_or_gt β δ with h | h
  · exact Or.inl ⟨β, h, rfl⟩
  refine Or.inr ⟨_, mem_range_self β, funext fun α ↦ ?_⟩
  have ha : α.val ≤ δ := α.property
  simp only [g, embed, point, initial, ite_eq_left ha, ite_eq_left (ha.trans_lt h), colour]

/-- Continuous images in second-countable `T₀` spaces are countable. -/
private theorem countable_range {M : Type*} [TopologicalSpace M] [SecondCountableTopology M]
    [T0Space M] {f : Space → M} (hf : Continuous f) : (range f).Countable := by
  have hb (b : Bool) : (range fun x : Copy b ↦ f ⟨b, x⟩).Countable := by
    have hfb : Continuous fun x : Copy b ↦ f ⟨b, x⟩ := hf.comp continuous_sigmaMk
    have hB := countable_countableBasis M
    have hdep (B : Set M) (h : B ∈ countableBasis M) : ∃ δ : Ω, ∀ x : Copy b, f ⟨b, x⟩ ∈ B →
        ∀ y : Copy b, (∀ α ≤ δ, embed z (colour b) y α = embed z (colour b) x α) →
          f ⟨b, y⟩ ∈ B := by
      obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp ((isOpen_of_mem_countableBasis h).preimage hfb)
      obtain ⟨δ, hδ⟩ := dependence b hO
      have he' (x : Copy b) : f ⟨b, x⟩ ∈ B ↔ embed z (colour b) x ∈ O := by
        change x ∈ (fun x : Copy b ↦ f ⟨b, x⟩) ⁻¹' B ↔ _
        rw [← he]
        rfl
      exact ⟨δ, fun x hx y hy ↦ (he' y).mpr (hδ x ((he' x).mp hx) _ hy)⟩
    choose! δ hδ using hdep
    obtain ⟨ε, hε⟩ := OmegaOne.bddAbove_of_countable (hB.image δ)
    have hfac (x y : Copy b) (h : (fun α : Iic ε ↦ embed z (colour b) x α.val) =
        fun α : Iic ε ↦ embed z (colour b) y α.val) : f ⟨b, x⟩ = f ⟨b, y⟩ := by
      refine (isBasis_countableBasis M).eq_iff.mpr fun B hBm ↦ ⟨fun hx ↦ ?_, fun hy ↦ ?_⟩
      · exact hδ B hBm x hx y fun α hα ↦
          (congrFun h ⟨α, hα.trans (hε (mem_image_of_mem δ hBm))⟩).symm
      · exact hδ B hBm y hy x fun α hα ↦
          congrFun h ⟨α, hα.trans (hε (mem_image_of_mem δ hBm))⟩
    have hc := (countable_projection b ε).to_subtype
    have hs (p : range fun (x : Copy b) (α : Iic ε) ↦ embed z (colour b) x α.val) :
        ∃ x : Copy b, (fun α : Iic ε ↦ embed z (colour b) x α.val) = p.val := p.property
    choose s hs using hs
    refine (Set.countable_range fun p ↦ f ⟨b, s p⟩).mono ?_
    rintro _ ⟨x, rfl⟩
    exact ⟨⟨_, mem_range_self x⟩, hfac _ _ (hs _)⟩
  refine ((hb false).union (hb true)).mono ?_
  rintro _ ⟨⟨_ | _, x⟩, rfl⟩
  · exact Or.inl ⟨x, rfl⟩
  · exact Or.inr ⟨x, rfl⟩

private theorem t35 : T35Space Space := by
  have := completelyRegularSpace
  have := t2Space
  exact { }

private theorem lindelof : LindelofSpace Space := by
  have (b : Bool) : LindelofSpace (Copy b) := by
    have := hereditarily_lindelof b
    infer_instance
  infer_instance

private theorem stable : TkachukCpOpenProblems.IsOmegaStable Space := by
  rintro Y _ f - hf hs ⟨M, _, hM, _, h, hh, hhi⟩
  have hc : (range (h ∘ f)).Countable := countable_range (hh.comp hf)
  have hY : (univ : Set Y).Countable := by
    refine countable_of_injective_of_countable_image hhi.injective.injOn (hc.mono ?_)
    rintro _ ⟨y, -, rfl⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨x, rfl⟩
  exact ⟨singleton '' univ, hY.image _, fun U _ y hy ↦
    ⟨{y}, ⟨y, trivial, rfl⟩, rfl, singleton_subset_iff.mpr hy⟩⟩

/-- The coordinate of a point, shifted on the first summand. -/
private noncomputable def val (α : Ω) (p : Space) : UnitAddCircle :=
  bif p.1 then embed z (colour p.1) p.2 α else embed z (colour p.1) p.2 α + z α

private theorem continuous_val (α : Ω) : Continuous (val α) := by
  have hc (b : Bool) : Continuous (fun x : Copy b ↦ embed z (colour b) x α) :=
    (continuous_apply α).comp (isInducing_embed _ _).continuous
  refine continuous_sigma fun b ↦ ?_
  cases b
  · exact (hc false).add continuous_const
  · exact hc true

private theorem not_lindelof_square : ¬ LindelofSpace (Space × Space) := by
  intro hl
  have hcl (b : Bool) : IsClosed {p : Space | p.1 = b} := by
    have : Continuous fun p : Space ↦ p.1 := continuous_sigma fun b ↦ continuous_const
    exact isClosed_singleton.preimage this
  have hK : IsClosed {p : Space × Space | p.1.1 = false ∧ p.2.1 = true} :=
    ((hcl false).preimage continuous_fst).inter ((hcl true).preimage continuous_snd)
  obtain ⟨t, ht, hcov⟩ := hK.isLindelof.elim_countable_subcover
    (fun α : Ω ↦ {p : Space × Space | val α p.1 ≠ val α p.2})
    (fun α ↦ isOpen_ne_fun ((continuous_val α).comp continuous_fst)
      ((continuous_val α).comp continuous_snd)) (by
      rintro ⟨⟨_, ⟨β⟩⟩, ⟨_, ⟨γ⟩⟩⟩ ⟨rfl, rfl⟩
      refine mem_iUnion.mpr ⟨max β γ, ?_⟩
      have hz : z (max β γ) ≠ 0 := by
        simpa only [one_smul] using nsmul_ne_zero_of_linearIndependent (z := z)
          exists_linearIndependent_omegaOne.choose_spec (max β γ) (Nat.one_ne_zero)
      simpa [val, embed, point] using hz)
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable ht
  obtain ⟨β, hβ⟩ := exists_gt δ
  obtain ⟨α, hα, h⟩ := mem_iUnion₂.mp (hcov (show (atIndex false β, atIndex true β) ∈ _ from
    ⟨rfl, rfl⟩))
  refine h ?_
  have hlt : α < β := (hδ hα).trans_lt hβ
  simp only [val, atIndex, embed, point, colour, Bool.toNat_true,
    Bool.toNat_false, Nat.add_zero, Bool.cond_true, Bool.cond_false]
  rw [succ_nsmul (z α) (osc OmegaOne.coherentSeq lowerTrace α β + 1)]
  exact (congrArg (· + z α) (ite_eq_left hlt)).trans (ite_eq_left hlt).symm

/-- TBE-OP-1105: there is a Lindelöf `ω`-stable Tychonoff space whose square is not Lindelöf. -/
public theorem op1105 : ¬ TkachukCpOpenProblems.LindelofOmegaStableSquareLindelof :=
  fun h ↦ not_lindelof_square (h Space t35 lindelof stable)

/-- TBE-OP-1467: finite powers of a Lindelöf `ω`-stable Tychonoff space need not be Lindelöf. -/
public theorem op1467 : ¬ TkachukCpOpenProblems.LindelofOmegaStableFinitePowersLindelof := by
  intro h
  have h2 : LindelofSpace (Fin 2 → Space) := h Space t35 lindelof stable 2
  refine not_lindelof_square ⟨?_⟩
  rw [← (Homeomorph.finTwoArrow (X := Space)).range_coe]
  exact isLindelof_range (Homeomorph.finTwoArrow (X := Space)).continuous

end TopologyByExample.OpenProblems.Resolved.MooreStable
