/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CircleTowerHomology
import TopologyByExample.Theorems.CWCompact1D

/-!
# Embedding the fundamental group of the circle tower

Any two loops lie in one initial segment and hence commute up to based
homotopy. Hurewicz therefore identifies the fundamental group with first
homology. Given a sequence of successive square roots in a group, send a
class represented at level n by k to the kth power of the nth root.
Changing levels doubles k, leaving the power unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter

namespace TopologyByExample.CircleTower

open CWComplexes CWManifolds

/-- Two loops commute in an initial segment containing both their images. -/
public theorem abelian : AbelianFundamentalGroupSpace Space := by
  refine ⟨fun x a b ↦ ?_⟩
  obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
  obtain ⟨q, hq⟩ := Path.Homotopic.Quotient.mk_surjective b.toPath
  obtain ⟨n, hn⟩ := bounded _ ((isCompact_range p.continuous).union
    (isCompact_range q.continuous))
  let z : stage n := ⟨x, hn (Or.inl ⟨0, p.source⟩)⟩
  let restrict (s : Path x x) (h : range s ⊆ stage n) : Path z z :=
    { toFun := fun t ↦ ⟨s t, h (mem_range_self t)⟩
      continuous_toFun := s.continuous.subtype_mk _
      source' := Subtype.ext s.source
      target' := Subtype.ext s.target }
  let u := FundamentalGroup.fromPath (.mk (restrict p (subset_union_left.trans hn)))
  let v := FundamentalGroup.fromPath (.mk (restrict q (subset_union_right.trans hn)))
  let f : FundamentalGroup (stage n) z →* FundamentalGroup Space x :=
    FundamentalGroup.map (ContinuousMap.subtypeVal (stage n)) z
  have hu : f u = a := CategoryTheory.End.ext hp
  have hv : f v = b := CategoryTheory.End.ext hq
  have := circle_abelianFundamentalGroup
  have h := (abelianFundamentalGroupSpace_of_homotopyEquiv (equiv n)).out z u v
  rw [← hu, ← hv, ← map_mul, ← map_mul, h]

variable {G : Type} [Group G] (r : ℕ → G)

private abbrev coord := (singularHomologyCircleEquiv ℤ).2.1

/-- At every sufficiently late level the lifted class evaluates to the same power. -/
private def Represents (x : SingularHomology ℤ Space 1) (g : G) : Prop :=
  ∀ᶠ n : ℕ in atTop, ∃ y, singularHomologyMap ℤ (level n) 1 y = x ∧ r n ^ coord y = g

private theorem rep_of_level (hr : ∀ n, r (n + 1) ^ 2 = r n) (n : ℕ)
    (y : SingularHomology ℤ Circle 1) :
    Represents r (singularHomologyMap ℤ (level n) 1 y) (r n ^ coord y) := by
  refine eventually_atTop.mpr ⟨n, fun m hm ↦ ?_⟩
  induction m, hm using Nat.le_induction with
  | base => exact ⟨y, rfl, rfl⟩
  | succ m _ ih =>
    obtain ⟨z, hz, hg⟩ := ih
    refine ⟨(2 : ℤ) • z, ?_, ?_⟩
    · rw [Int.natCast_succ, ← doubles, hz]
    · rw [map_zsmul, Int.zsmul_eq_mul, zpow_mul, zpow_ofNat, hr, hg]

private theorem exists_rep (hr : ∀ n, r (n + 1) ^ 2 = r n) (x : SingularHomology ℤ Space 1) :
    ∃ g, Represents r x g := by
  obtain ⟨n, hn⟩ := lift ℤ 1 x
  obtain ⟨y, rfl⟩ := hn n le_rfl
  exact ⟨_, rep_of_level r hr n y⟩

private theorem unique_rep {x : SingularHomology ℤ Space 1} {g h : G}
    (hg : Represents r x g) (hh : Represents r x h) : g = h := by
  obtain ⟨n, ⟨u, hu, he⟩, v, hv, hf⟩ := (hg.and hh).exists
  have huv := survives n (u - v) (by rw [map_sub, hu, hv, sub_self])
  rw [← he, ← hf, sub_eq_zero.mp huv]

private theorem homology_injection (hr : ∀ n, r (n + 1) ^ 2 = r n)
    (hinf : ∀ n (k : ℤ), r n ^ k = 1 → k = 0) :
    ∃ f : Multiplicative (SingularHomology ℤ Space 1) →* G,
      Function.Injective f ∧ ∀ n (k : ℤ), r n ^ k ∈ range f := by
  choose f hf using exists_rep r hr
  have hzero : f 0 = 1 := by
    refine unique_rep r (hf 0) (Eventually.of_forall fun n ↦ ?_)
    exact ⟨0, map_zero _, by rw [map_zero, zpow_zero]⟩
  have hadd (x y) : f (x + y) = f x * f y := by
    apply unique_rep r (hf (x + y))
    refine ((hf x).and (hf y)).mono ?_
    rintro n ⟨⟨u, hu, he⟩, v, hv, hg⟩
    exact ⟨u + v, by rw [map_add, hu, hv], by rw [map_add, zpow_add, he, hg]⟩
  let F : Multiplicative (SingularHomology ℤ Space 1) →* G :=
    { toFun := fun x ↦ f x.toAdd
      map_one' := hzero
      map_mul' := fun x y ↦ hadd x.toAdd y.toAdd }
  refine ⟨F, (injective_iff_map_eq_one F).mpr fun x hx ↦ ?_, fun n k ↦
    ⟨.ofAdd (singularHomologyMap ℤ (level n) 1 (coord.symm k)), ?_⟩⟩
  swap
  · refine (unique_rep r (hf _) (rep_of_level r hr n _)).trans ?_
    rw [LinearEquiv.apply_symm_apply]
  obtain ⟨n, y, hy, hg⟩ := (hf x.toAdd).exists
  have hz := coord.map_eq_zero_iff.mp (hinf n _ (hg.trans hx))
  change x.toAdd = 0
  rw [← hy, hz, map_zero]

/-- Successive square roots of infinite order give an embedding of the fundamental group
whose image contains each of their powers. -/
public theorem exists_embedding (hr : ∀ n, r (n + 1) ^ 2 = r n)
    (hinf : ∀ n (k : ℤ), r n ^ k = 1 → k = 0) :
    ∃ f : FundamentalGroup Space (level 0 1) →* G,
      Function.Injective f ∧ ∀ n (k : ℤ), r n ^ k ∈ range f := by
  have := pathConnected
  have := abelian
  let e := abelianFundamentalGroupMulEquivH1 (level 0 1)
  obtain ⟨f, hf, hs⟩ := homology_injection r hr hinf
  refine ⟨f.comp e.toMonoidHom, hf.comp e.injective, fun n k ↦ ?_⟩
  obtain ⟨x, hx⟩ := hs n k
  exact ⟨e.symm x, by simpa using hx⟩

/-- Successive square roots of infinite order give an embedding of the fundamental group. -/
public theorem exists_injective (hr : ∀ n, r (n + 1) ^ 2 = r n)
    (hinf : ∀ n (k : ℤ), r n ^ k = 1 → k = 0) :
    ∃ f : FundamentalGroup Space (level 0 1) →* G, Function.Injective f :=
  (exists_embedding r hr hinf).imp fun _ h ↦ h.1

end TopologyByExample.CircleTower
