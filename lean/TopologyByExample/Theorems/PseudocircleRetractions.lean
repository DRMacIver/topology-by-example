/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.FiniteCovers

/-!
# Infinitely many retractions onto a four-point circle

Suppose that a space has infinitely many retractions onto a four-point circle, each sending a
single point to one of the two open points, and that these points form a locally finite family.
A path meets only finitely many of them, and a path in the circle missing an open point is
null-homotopic. If finitely many loops generated the fundamental group, a sufficiently late
retraction would therefore induce the trivial map while fixing a nontrivial loop.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open CategoryTheory Function Set Topology TopologicalSpace Filter

namespace TopologyByExample.PseudocircleRetractions

open Pseudocircle

/-- A path avoiding one of the open points of the four-point circle is null-homotopic. -/
private theorem null_of_avoid {x : Pseudocircle} (p : Path x x) (h : ∀ t, p t ≠ b₀) :
    p.Homotopic (Path.refl x) := by
  let Y := {y : Pseudocircle // y ≠ b₀}
  let c : Y := ⟨b₁, by decide⟩
  have hle (y : Y) : y.val ≤ b₁ := by
    obtain ⟨y, hy⟩ := y
    revert hy
    cases y <;> decide
  have hY : ContractibleSpace Y := by
    rw [contractible_iff_id_nullhomotopic]
    refine ⟨c, ⟨⟨⟨fun q ↦ if q.1 = 0 then q.2 else c, ?_⟩,
      fun y ↦ by simp, fun y ↦ by simp⟩⟩⟩
    refine ⟨fun U hU ↦ ?_⟩
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
    rcases W.eq_empty_or_nonempty with rfl | hne
    · simp
    by_cases hc : (b₁ : Pseudocircle) ∈ W
    · have : (fun q : unitInterval × Y ↦ if q.1 = 0 then q.2 else c) ⁻¹' (Subtype.val ⁻¹' W) =
          {q | q.1 ≠ 0} ∪ {q | q.2.val ∈ W} := by
        ext q
        by_cases hq : q.1 = 0 <;> simp [hq, c, hc]
      rw [this]
      exact (isOpen_ne.preimage continuous_fst).union
        (hW.preimage (continuous_subtypeVal.comp continuous_snd))
    · have : (fun q : unitInterval × Y ↦ if q.1 = 0 then q.2 else c) ⁻¹' (Subtype.val ⁻¹' W) =
          ∅ := by
        ext q
        have hq2 : q.2.val ∉ W := fun h ↦ hc (Pseudocircle.isOpen_iff.mp hW (hle q.2) h)
        by_cases hq : q.1 = 0 <;> simp [hq, c, hc, hq2]
      rw [this]
      exact isOpen_empty
  let q : Path (⟨x, by simpa using h 0⟩ : Y) ⟨x, by simpa using h 0⟩ :=
    { toFun := fun t ↦ ⟨p t, h t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  have hq : q.Homotopic (Path.refl _) := SimplyConnectedSpace.paths_homotopic _ _
  exact hq.map ⟨Subtype.val, continuous_subtypeVal⟩

private theorem homotopic_cast {X : Type} [TopologicalSpace X] {a b : X} (h : a = b)
    {p : Path b b} (hp : p.Homotopic (Path.refl b)) :
    (p.cast h h).Homotopic (Path.refl a) := by
  subst h
  exact hp

/-- If a retraction kills all loops at one point, it also kills those at the endpoint of a path. -/
private theorem null_of_conjugates {X K : Type} [TopologicalSpace X] [TopologicalSpace K]
    (i : C(K, X)) (r : C(X, K)) (hi : LeftInverse r i) {x : X} {k : K} (γ : Path x (i k))
    (h : ∀ p : Path x x, (p.map r.continuous).Homotopic (Path.refl _)) (q : Path k k) :
    q.Homotopic (Path.refl k) := by
  let u := Path.Homotopic.Quotient.mk (γ.map r.continuous)
  let v := Path.Homotopic.Quotient.mk ((q.map i.continuous).map r.continuous)
  have hp := h ((γ.trans (q.map i.continuous)).trans γ.symm)
  rw [Path.map_trans, Path.map_trans] at hp
  have he : (u.trans v).trans u.symm = Path.Homotopic.Quotient.refl _ := Quotient.sound hp
  have hv : v = Path.Homotopic.Quotient.refl _ := by
    have h1 : (u.trans v) = u := by
      calc
        u.trans v = ((u.trans v).trans u.symm).trans u := by
          rw [Path.Homotopic.Quotient.trans_assoc (u.trans v), Path.Homotopic.Quotient.symm_trans,
            Path.Homotopic.Quotient.trans_refl]
        _ = u := by rw [he, Path.Homotopic.Quotient.refl_trans]
    calc
      v = (u.symm.trans u).trans v := by
        rw [Path.Homotopic.Quotient.symm_trans, Path.Homotopic.Quotient.refl_trans]
      _ = u.symm.trans u := by rw [Path.Homotopic.Quotient.trans_assoc, h1]
      _ = _ := Path.Homotopic.Quotient.symm_trans u
  have hv' : ((q.map i.continuous).map r.continuous).Homotopic (Path.refl _) := Quotient.exact hv
  convert homotopic_cast (hi k).symm hv' using 1
  ext t
  exact (hi (q t)).symm

/-- Such a family of retractions obstructs finite generation of the fundamental group. -/
theorem not_finitelyGenerated {X : Type} [TopologicalSpace X] (x : X)
    (r : ℕ → C(X, Pseudocircle)) (c : ℕ → C(Pseudocircle, X))
    (hrc : ∀ n, LeftInverse (r n) (c n)) (hj : ∀ n, Joined x (c n a₁)) (top : ℕ → X)
    (htop : ∀ n z, r n z = b₀ → z = top n)
    (hnear : ∀ z, ∃ U, IsOpen U ∧ z ∈ U ∧ {n | top n ∈ U}.Finite) :
    ¬FinitelyGeneratedFundamentalGroupSpace X := by
  intro hfg
  have havoid (p : Path x x) : ∀ᶠ n in atTop, ∀ t, p t ≠ top n := by
    choose U hU hzU hfin using hnear
    obtain ⟨s, -, hs⟩ := (isCompact_range p.continuous).elim_nhds_subcover U
      fun z _ ↦ (hU z).mem_nhds (hzU z)
    have hf : (⋃ z ∈ s, {n | top n ∈ U z}).Finite :=
      s.finite_toSet.biUnion fun z _ ↦ hfin z
    rw [← Nat.cofinite_eq_atTop]
    refine hf.subset fun n hn ↦ ?_
    simp only [mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at hn
    obtain ⟨t, ht⟩ := hn
    obtain ⟨z, hz, hz'⟩ := mem_iUnion₂.mp (hs ⟨t, rfl⟩)
    exact mem_iUnion₂.mpr ⟨z, hz, by change top _ ∈ U z; rwa [← ht]⟩
  have hnull (p : Path x x) : ∀ᶠ n in atTop, (p.map (r n).continuous).Homotopic (Path.refl _) := by
    filter_upwards [havoid p] with n hn
    exact null_of_avoid _ fun t h ↦ hn t (htop n _ h)
  obtain ⟨s, hs, hsf⟩ := Group.fg_iff.mp (hfg.out x)
  have hall : ∀ᶠ n in atTop, ∀ g ∈ s, FundamentalGroup.map (r n) x g = 1 := by
    refine (eventually_all_finite hsf).mpr fun g _ ↦ ?_
    rcases g with ⟨q⟩
    refine Quotient.inductionOn q fun p ↦ ?_
    filter_upwards [hnull p] with n hn
    exact congrArg End.of (Quotient.sound hn)
  obtain ⟨n, hn⟩ := hall.exists
  have hker : Subgroup.closure s ≤ (FundamentalGroup.map (r n) x).ker :=
    (Subgroup.closure_le _).mpr fun {g} hg ↦ hn g hg
  rw [hs] at hker
  have htriv (p : Path x x) : (p.map (r n).continuous).Homotopic (Path.refl _) := by
    have := hker (Subgroup.mem_top (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p)))
    exact Path.Homotopic.Quotient.eq.mp (congrArg End.asHom this)
  have hloop (q : Path a₁ a₁) : q.Homotopic (Path.refl a₁) :=
    null_of_conjugates (c n) (r n) (hrc n) (hj n).somePath htriv q
  have hsub : Subsingleton (FundamentalGroup Pseudocircle a₁) := by
    refine ⟨fun a b ↦ ?_⟩
    have hone (a : FundamentalGroup Pseudocircle a₁) : a = 1 := by
      rcases a with ⟨q⟩
      exact Quotient.inductionOn q fun p ↦ congrArg End.of (Quotient.sound (hloop p))
    rw [hone a, hone b]
  obtain ⟨f⟩ := fundamentalGroup a₁
  have := f.symm.injective.subsingleton
  exact not_subsingleton (Multiplicative ℤ) this

end TopologyByExample.PseudocircleRetractions
