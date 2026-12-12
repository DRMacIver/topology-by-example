/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import Mathlib.Topology.NoetherianSpace

/-!
# Sobriety and finiteness conditions on right order spaces and real intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace RightOrderSourceRepresentatives

open Topology.WithUpper

private theorem upper_sober {J : Type} [LinearOrder J]
    (hsup : ∀ S : Set J, S.Nonempty → ∃ x, IsLUB S x) : SoberSpace (WithUpper J) where
  sober := by
    intro S hi hc
    obtain ⟨x,hx⟩ : ∃ x, IsLUB S x := hsup S hi.1
    have hm : x ∈ S := by
      by_contra hn
      rcases IsUpper.exists_Ioi_subset_of_mem_nhds (hc.isOpen_compl.mem_nhds hn)
        with ⟨a,ha,h⟩ | h
      · exact ha.not_ge (hx.2 (show a ∈ upperBounds S from
          fun y hy ↦ le_of_not_gt fun he ↦ h he hy))
      · obtain ⟨y,hy⟩ := hi.1
        exact (show y ∈ Sᶜ by rw [h]; trivial) hy
    refine ⟨x, ?_⟩
    rw [IsGenericPoint, IsUpper.closure_singleton]
    exact Subset.antisymm (fun _ h ↦ IsUpper.isLowerSet_of_isClosed hc h hm) hx.1

/-- Every nonempty closed set has a greatest element in the upper unit interval. -/
theorem interval_sober : SoberSpace (WithUpper (Icc (0 : ℝ) 1)) :=
  upper_sober fun S _ ↦ ⟨sSup S,isLUB_sSup S⟩

/-- The upper topology on ω+1 is sober. -/
theorem bounded_sober : SoberSpace (WithUpper (WithTop ℕ)) :=
  upper_sober fun S _ ↦ ⟨sSup S,isLUB_sSup S⟩

private def left (n : WithTop ℕ) : JoinedOrder := toLex (Sum.inl n)
private def right (n : ℕ) : JoinedOrder := toLex (Sum.inr (OrderDual.toDual n))

private theorem side (x : JoinedOrder) :
    (∃ n, left n = x) ∨ ∃ n, right n = x := by
  rcases h : ofLex x with n | n
  · exact .inl ⟨n, congrArg toLex h.symm⟩
  · exact .inr ⟨n, congrArg toLex h.symm⟩

/-- The joined order is complete and its upper topology is sober. -/
theorem joined_sober : SoberSpace (WithUpper JoinedOrder) := by
  apply upper_sober
  intro S _
  by_cases h : (right ⁻¹' S).Nonempty
  · let n := sInf (right ⁻¹' S)
    have hn := Nat.sInf_mem h
    refine ⟨right n, ⟨?_, fun _ hb ↦ hb hn⟩⟩
    intro x hx
    rcases side x with ⟨a,rfl⟩ | ⟨a,rfl⟩
    · exact Sum.Lex.inl_le_inr _ _
    exact Sum.Lex.inr_le_inr_iff.mpr (Nat.sInf_le (show a ∈ right ⁻¹' S from hx))
  let T := left ⁻¹' S
  refine ⟨left (sSup T), ⟨?_, ?_⟩⟩
  · intro x hx
    rcases side x with ⟨a,rfl⟩ | ⟨a,rfl⟩
    · exact Sum.Lex.inl_le_inl_iff.mpr (le_sSup (s := T) hx)
    exact (h ⟨a,hx⟩).elim
  · intro x hx
    rcases side x with ⟨a,rfl⟩ | ⟨a,rfl⟩
    · exact Sum.Lex.inl_le_inl_iff.mpr (sSup_le fun i hi ↦
        Sum.Lex.inl_le_inl_iff.mp (hx (show left i ∈ S from hi)))
    exact Sum.Lex.inl_le_inr _ _

private theorem upper_noetherian {J : Type} [LinearOrder J] [WellFoundedLT J] :
    NoetherianSpace (WithUpper J) := by
  apply noetherianSpace_iff_isCompact.mpr
  intro S
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact isCompact_empty
  have hw : WellFoundedLT (WithUpper J) := ‹WellFoundedLT J›
  obtain ⟨x,hx,hl⟩ := WellFounded.has_min hw S hn
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hc hx)
  refine ⟨{i},fun y hy ↦ mem_iUnion₂.mpr ⟨i,by simp,?_⟩⟩
  exact IsUpper.isUpperSet_of_isOpen (ho i) (le_of_not_gt (hl y hy)) hi

/-- Every subspace of the upper topology on ω+1 is compact. -/
theorem bounded_noetherian : NoetherianSpace (WithUpper (WithTop ℕ)) :=
  upper_noetherian

/-- Every subspace of the upper topology on the naturals is compact. -/
theorem naturals_noetherian : NoetherianSpace (WithUpper ℕ) :=
  upper_noetherian

/-- Every subspace of the upper topology on the countable ordinals is compact. -/
theorem omega_noetherian : NoetherianSpace (WithUpper OmegaOne) :=
  upper_noetherian

/-- The reversed tail has no least point, and admits a cover by open final
segments with no finite subcover. -/
theorem joined_not_noetherian : ¬ NoetherianSpace (WithUpper JoinedOrder) := by
  intro h
  let f : ℕ → WithUpper JoinedOrder := fun n ↦ toUpper (right n)
  have hf : StrictAnti f := fun _ _ h ↦ Sum.Lex.inr_lt_inr_iff.mpr h
  have hc := NoetherianSpace.isCompact (range f)
  obtain ⟨s,hs⟩ := hc.elim_finite_subcover (fun n ↦ Ioi (f n)) (fun _ ↦ isOpen_Ioi) (by
    rintro _ ⟨n,rfl⟩
    exact mem_iUnion.mpr ⟨n+1,hf (Nat.lt_succ_self _)⟩)
  obtain ⟨b,hb⟩ := s.bddAbove
  obtain ⟨n,hn,hlt⟩ := mem_iUnion₂.mp (hs (mem_range_self b))
  exact (hf.antitone (hb hn)).not_gt hlt

/-- Every upper set of the naturals is open. -/
theorem naturals_alexandrov : AlexandrovDiscrete (WithUpper ℕ) := by
  constructor
  intro S hs
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hsub : Ici x ⊆ ⋂₀ S := fun y hy ↦ mem_sInter.mpr fun U hu ↦
    IsUpper.isUpperSet_of_isOpen (hs _ hu) hy (mem_sInter.mp hx _ hu)
  apply mem_of_superset _ hsub
  induction x with
  | toUpper n =>
    cases n with
    | zero =>
      exact mem_of_superset univ_mem fun y _ ↦ Nat.zero_le (ofUpper y)
    | succ n =>
      exact mem_of_superset (isOpen_Ioi.mem_nhds (show toUpper n < toUpper (n+1) from
        Nat.lt_succ_self _)) fun _ h ↦ Nat.succ_le_of_lt h

private theorem upper_not_alexandrov {J : Type} [LinearOrder J] {u : ℕ → J} {x : J}
    (hu : StrictMono u) (hx : IsLUB (range u) x) : ¬ AlexandrovDiscrete (WithUpper J) := by
  intro h
  let f n := toUpper (u n)
  have ho : IsOpen (⋂ n, Ioi (f n)) := isOpen_iInter fun _ ↦ isOpen_Ioi
  have hm : toUpper x ∈ ⋂ n, Ioi (f n) := mem_iInter.mpr fun n ↦
    (hu (Nat.lt_succ_self n)).trans_le (hx.1 (mem_range_self _))
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds hm) with ⟨a,ha,hs⟩|he
  · apply ha.not_ge
    apply hx.2
    rintro _ ⟨n,rfl⟩
    exact le_of_not_gt fun hh ↦ (lt_irrefl (f n)) (mem_iInter.mp (hs (show f n ∈ Ioi a from hh)) n)
  · have h0 : f 0 ∈ ⋂ n, Ioi (f n) := by rw [he]; trivial
    exact lt_irrefl _ (mem_iInter.mp h0 0)

/-- The first limit point prevents Alexandrov discreteness in the joined order. -/
theorem joined_not_alexandrov : ¬ AlexandrovDiscrete (WithUpper JoinedOrder) := by
  let u (n : ℕ) := left n
  refine upper_not_alexandrov (u := u) (x := left ⊤)
    (fun _ _ h ↦ Sum.Lex.inl_lt_inl_iff.mpr (WithTop.coe_lt_coe.mpr h)) ⟨?_,?_⟩
  · rintro _ ⟨n,rfl⟩
    exact Sum.Lex.inl_le_inl_iff.mpr le_top
  · intro x hx
    rcases side x with ⟨a,rfl⟩ | ⟨a,rfl⟩
    · cases a with
      | top => exact le_rfl
      | coe n =>
        exact absurd (hx (mem_range_self (f := u) (n+1)))
          ((show left n < left (n+1 : ℕ) from
            Sum.Lex.inl_lt_inl_iff.mpr (WithTop.coe_lt_coe.mpr (Nat.lt_succ_self n))).not_ge)
    exact Sum.Lex.inl_le_inr _ _

/-- Countable increasing sequences have suprema in ω₁. -/
theorem omega_not_alexandrov : ¬ AlexandrovDiscrete (WithUpper OmegaOne) := by
  let f : ℕ → OmegaOne := CofiniteLeftRayOmegaOne.nat
  have h : StrictMono f := fun _ _ h ↦ CofiniteLeftRayOmegaOne.nat_strictMono h
  exact upper_not_alexandrov h (isLUB_csSup (range_nonempty _)
    (OmegaOne.bddAbove_of_countable (countable_range _)))

end RightOrderSourceRepresentatives

/-- Even with finite exceptions allowed, all subsets of the ordinal interval
are compact in the cofinite right ray topology. -/
theorem CofiniteRightRayOmegaOnePlusOne.noetherian :
    NoetherianSpace CofiniteRightRayOmegaOnePlusOne :=
  noetherianSpace_iff_isCompact.mpr isCompact_any

/-- An irreducible set meeting the open real subspace cannot meet it
twice, and that trace is dense in the set. -/
theorem RealsCocountablePoint.sober : SoberSpace RealsCocountablePoint where
  sober := by
    intro S hi hc
    by_cases h : (S ∩ range ofReal).Nonempty
    · have hd := subset_closure_inter_of_isPreirreducible_of_isOpen hi.2 isOpen_range_ofReal h
      obtain ⟨_,hx, x,rfl⟩ := h
      have hs : S ∩ range ofReal ⊆ {ofReal x} := by
        rintro _ ⟨hy,y,rfl⟩
        by_cases he : x = y
        · exact congrArg ofReal he.symm
        obtain ⟨U,V,hu,hv,hx',hy',hd'⟩ := t2_separation he
        obtain ⟨_,_,⟨u,hu',rfl⟩,v,hv',heq⟩ := hi.2 _ _
          (isOpenEmbedding_ofReal.isOpenMap U hu) (isOpenEmbedding_ofReal.isOpenMap V hv)
          ⟨_,hx,x,hx',rfl⟩ ⟨_,hy,y,hy',rfl⟩
        exact (disjoint_left.mp hd' hu' (ofReal_injective heq ▸ hv')).elim
      exact ⟨ofReal x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc)
        (hd.trans (closure_mono hs))⟩
    have hs : S ⊆ {infty} := by
      intro z hz
      exact (eq_infty_or_exists z).resolve_right fun ⟨x,hx⟩ ↦ h ⟨z,hz,x,hx.symm⟩
    obtain ⟨z,hz⟩ := hi.1
    obtain rfl : z = infty := hs hz
    exact ⟨infty, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hz) hc)
      (hs.trans subset_closure)⟩

namespace OverlappingInterval

private theorem closest {S : Set OverlappingInterval} (hn : S.Nonempty) (hc : IsClosed S) :
    ∃ p ∈ S, ∀ q ∈ S, |toReal p| ≤ |toReal q| := by
  have hk := (hc.preimage continuous_ofIcc).isCompact
  have hne : (toIcc.symm ⁻¹' S).Nonempty := by
    obtain ⟨z,hz⟩ := hn
    exact ⟨toIcc z,by simpa⟩
  obtain ⟨x,hx,hh⟩ := hk.exists_isMinOn hne
    (show ContinuousOn (fun x ↦ |(x : Icc (-1 : ℝ) 1).val|) _ from
      continuous_subtypeVal.abs.continuousOn)
  refine ⟨toIcc.symm x,hx,fun q hq ↦ ?_⟩
  simpa [toReal] using hh (show toIcc q ∈ toIcc.symm ⁻¹' S by simpa)

/-- The member of an irreducible closed set nearest zero is generic. -/
theorem sober : SoberSpace OverlappingInterval where
  sober := by
    intro S hi hc
    obtain ⟨p,hp,hmin⟩ := closest hi.1 hc
    refine ⟨p,Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hp) hc) ?_⟩
    intro q hq
    refine mem_closure_iff.mpr fun U ho hu ↦ ⟨p,?_,rfl⟩
    by_cases hz : toReal p = 0
    · have he : p = zero := toReal_injective hz
      exact he.symm ▸ zero_mem_of_isOpen ho ⟨q,hu⟩
    have ha := abs_pos.mpr hz
    have hn : ¬ (∃ x ∈ S, toReal x < |toReal p|) ∨
        ¬ (∃ x ∈ S, -|toReal p| < toReal x) := by
      by_contra! h
      obtain ⟨x,hx,h₁,h₂⟩ := hi.2 _ _ (isOpen_lt ha) (isOpen_gt (neg_neg_of_pos ha)) h.1 h.2
      exact (hmin x hx).not_gt (abs_lt.mpr ⟨h₂,h₁⟩)
    have hne : toReal q ≠ 0 := abs_pos.mp (ha.trans_le (hmin q hq))
    have ht : toReal p / toReal q ∈ Icc (0 : ℝ) 1 := by
      rcases hn with h | h
      · have hl (x) (hx : x ∈ S) : |toReal p| ≤ toReal x :=
          le_of_not_gt fun he ↦ h ⟨x,hx,he⟩
        exact ⟨div_nonneg (ha.trans_le (hl _ hp)).le (ha.trans_le (hl _ hq)).le,
          (div_le_one (ha.trans_le (hl _ hq))).mpr ((le_abs_self _).trans (hl _ hq))⟩
      · have hl (x) (hx : x ∈ S) : toReal x ≤ -|toReal p| :=
          le_of_not_gt fun he ↦ h ⟨x,hx,he⟩
        have hq' := (hl _ hq).trans_lt (neg_neg_of_pos ha)
        have hp' := (hl _ hp).trans_lt (neg_neg_of_pos ha)
        exact ⟨div_nonneg_of_nonpos hp'.le hq'.le,
          (div_le_one_of_neg hq').mpr ((hl _ hq).trans (neg_abs_le _))⟩
    have he : scale ⟨_,ht⟩ q = p := by
      apply toReal_injective
      rw [toReal_scale]
      exact div_mul_cancel₀ _ hne
    exact he ▸ scale_mem ho hu ⟨_,ht⟩

end OverlappingInterval

end TopologyByExample
