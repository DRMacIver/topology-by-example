/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, David R. MacIver
-/
module

import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Subgroup.ZPowers.Lemmas
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Normed.Group.Uniform
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Data.Set.Card
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.Consolidated.GeneralLayer028
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer030
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Consolidated.GeneralLayer035
public import TopologyByExample.Theorems.Consolidated.GeneralLayer037
public import TopologyByExample.Theorems.SparseTwin013

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer021`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: MarkovWitness/Closed.lean
section _Consolidated_001

/-!
# Closure in every Hausdorff group topology

At a point outside the set of basis elements, continuity of multiplication gives a
neighborhood containing at most one basis element per row. A group element encoding
those choices distinguishes them all from the given point by a single continuous
test.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness

open Set Topology Filter

noncomputable section

theorem isClosed_A (t₀ : TopologicalSpace G) (ht : @IsTopologicalGroup G t₀ _)
    (h₂ : @T2Space G t₀) : @IsClosed G t₀ A := by
  let _ := t₀
  classical
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  let good : Set (G × G) := {p | p.1 * p.2 ≠ marker * (p.2 * p.1)}
  have hgood : IsOpen good := isOpen_ne_fun (continuous_fst.mul continuous_snd)
    (continuous_const.mul (continuous_snd.mul continuous_fst))
  have hxx : (x, x) ∈ good := by
    intro h
    apply marker_ne
    exact mul_right_cancel (h.symm.trans (one_mul _).symm)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp (hgood.mem_nhds hxx)
  let S : Set G := a '' (↑x.p.1.support : Set I)
  have hS : Sᶜ ∈ 𝓝 x := by
    apply (x.p.1.support.finite_toSet.image a).isClosed.isOpen_compl.mem_nhds
    rintro ⟨i, _, e⟩
    exact hx ⟨i, e⟩
  let U : Set G := (u ∩ v) ∩ Sᶜ
  have hU : U ∈ 𝓝 x := inter_mem (inter_mem hu hv) hS
  have unique_lt {n i j : ℕ} (hi : a (n, i) ∈ U) (hj : a (n, j) ∈ U) : ¬ i < j := by
    intro h
    have hp : (a (n,i),a (n,j)) ∈ good := huv (show (a (n,i),a (n,j)) ∈ u ×ˢ v from ⟨hi.1.1,hj.1.2⟩)
    exact hp (row_pair (n := n) h)
  have unique {n i j : ℕ} (hi : a (n, i) ∈ U) (hj : a (n, j) ∈ U) : i = j :=
    le_antisymm (Nat.le_of_not_gt (unique_lt hj hi)) (Nat.le_of_not_gt (unique_lt hi hj))
  let t : T := fun n =>
    if h : ∃ j, a (n, j) ∈ U then Finsupp.single h.choose 1 else 0
  have hit {n j : ℕ} (h : a (n, j) ∈ U) : t n j = 1 := by
    have he : ∃ k, a (n, k) ∈ U := ⟨j, h⟩
    simp [t, he, unique he.choose_spec h]
  have miss (i : I) (hi : i ∈ x.p.1.support) : t i.1 i.2 = 0 := by
    rcases i with ⟨n, j⟩
    dsimp [t]
    split_ifs with h
    · have hne : j ≠ h.choose := by
        rintro rfl
        exact h.choose_spec.2 ⟨_, hi, rfl⟩
      simp [Finsupp.single_eq_of_ne hne]
    · rfl
  let E : Set G := {y | tester t * y ≠ marker * (y * tester t)}
  have hE : IsOpen E := isOpen_ne_fun (continuous_const.mul continuous_id)
    (continuous_const.mul (continuous_id.mul continuous_const))
  have hEx : x ∈ E := by
    intro h
    have he := (tester_pair t x).mp h
    rw [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_eq_zero
      (fun i hi => by rw [miss i hi, smul_zero])] at he
    exact zero_ne_one he
  refine mem_of_superset (inter_mem hU (hE.mem_nhds hEx)) ?_
  rintro _ ⟨hu', he'⟩ ⟨⟨n, j⟩, rfl⟩
  apply he'
  apply (tester_pair _ _).mpr
  simp [a, hit hu']

end
end TopologyByExample.OpenProblems.Solutions.MarkovWitness

end

end _Consolidated_001

-- Source: Prodanov/Family.lean
section _Consolidated_002

/-!
# Finding subgroups to control all integer multiples

Here we adapt the strategy of Banakh, *A quantitative generalization of
Prodanov-Stoyanov Theorem on minimal Abelian topological groups*,
arXiv:1706.05411. We need only the qualitative theorem, and can use a
single construction with factorial multiples in the hypocompact case.

Suppose that for each identity neighborhood U some nonzero multiple of X
can be covered by finitely many translates of U. Set N = j! X. The integers
k such that kX is precompact modulo N form a subgroup dℤ containing j!.
Put H equal to the closure of dX. The same integers k still characterize
precompactness modulo H. There are just finitely many nonzero residues
modulo d, so one neighborhood suffices to witness failure of precompactness
for all these residues simultaneously.

The H decrease as j increases. For each U, all sufficiently late H are
covered by finitely many translates of U. By completeness, their intersection
is compact and the H eventually lie in every uniform neighborhood of it.

In the other case there is already one neighborhood witnessing failure for
all nonzero integers. Here we simply take the trivial subgroups.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
noncomputable section

variable {X : Type} [AddCommGroup X]

private def cover (S U : Set X) := ∃ F : Set X, F.Finite ∧ S ⊆ F + U

private lemma cover.mono {S S' U U' : Set X} (h : cover S U)
    (hs : S' ⊆ S) (hu : U ⊆ U') : cover S' U' := by
  obtain ⟨F, hf, hh⟩ := h
  exact ⟨F, hf, hs.trans (hh.trans (add_subset_add_left hu))⟩

private lemma cover.compose {S T U V : Set X}
    (h : cover S (U + T)) (ht : cover T V) : cover S (U + V) := by
  obtain ⟨F, hf, hh⟩ := h
  obtain ⟨G, hg, hg'⟩ := ht
  refine ⟨_, hf.add hg, hh.trans ?_⟩
  calc
    _ ⊆ F + (U + (G + V)) := add_subset_add_left (add_subset_add_left hg')
    _ = F + G + (U + V) := by rw [← add_assoc U, add_comm U, add_assoc, add_assoc]

private def mult (k : ℤ) : AddSubgroup X := (zsmulAddGroupHom k).range

private lemma mult_mem (k : ℤ) (x : X) : k • x ∈ (mult k : AddSubgroup X) := ⟨x, rfl⟩

private lemma mult_le {k l : ℤ} (h : k ∣ l) : (mult l : AddSubgroup X) ≤ mult k := by
  obtain ⟨a, rfl⟩ := h
  rintro _ ⟨x, rfl⟩
  exact ⟨a • x, (mul_smul k a x).symm⟩

private lemma cover.shift {k l : ℤ} {U : Set X} {H : AddSubgroup X}
    (h : cover (mult (X := X) k) (U + (H : Set X))) (hl : mult l ≤ H) :
    cover (mult (X := X) (k-l)) (U + (H : Set X)) := by
  obtain ⟨F, hf, hh⟩ := h
  refine ⟨F, hf, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨a, ha, _, ⟨u, hu, y, hy, rfl⟩, he⟩ := hh (mult_mem k x)
  change a + (u + y) = k • x at he
  refine ⟨a, ha, _, ⟨u, hu, _, H.sub_mem hy (hl (mult_mem l x)), rfl⟩, ?_⟩
  change a + (u + (y - l • x)) = (k - l) • x
  rw [sub_smul, ← he]
  abel

section

variable [TopologicalSpace X] [IsTopologicalAddGroup X]

private lemma small {U : Set X} (hU : U ∈ 𝓝 0) :
    ∃ V ∈ 𝓝 (0 : X), V - V ⊆ U := by
  have ht := (continuous_fst.sub continuous_snd).tendsto ((0 : X), (0 : X))
  change Tendsto (fun p : X × X => p.1 - p.2) (𝓝 (0,0)) (𝓝 (0 - 0)) at ht
  rw [sub_self, nhds_prod_eq] at ht
  obtain ⟨A, hA, B, hB, h⟩ := mem_prod_iff.mp (ht hU)
  refine ⟨A ∩ B, inter_mem hA hB, ?_⟩
  rintro _ ⟨x, hx, y, hy, rfl⟩
  exact h (a := (x,y)) ⟨hx.1, hy.2⟩

private lemma half {U : Set X} (hU : U ∈ 𝓝 0) :
    ∃ V ∈ 𝓝 (0 : X), V + V ⊆ U := by
  obtain ⟨V, hV, h⟩ := exists_nhds_zero_half hU
  refine ⟨V, hV, ?_⟩
  rintro _ ⟨x, hx, y, hy, rfl⟩
  exact h _ hx _ hy

private def good (N : AddSubgroup X) : AddSubgroup ℤ :=
  AddSubgroup.ofSub
    {k | ∀ U ∈ 𝓝 (0 : X), cover (mult (X := X) k) (U + (N : Set X))}
    ⟨0, by
      intro U hU
      refine ⟨{0}, finite_singleton _, ?_⟩
      rintro _ ⟨x, rfl⟩
      refine ⟨0, rfl, _, ⟨0, mem_of_mem_nhds hU, 0, N.zero_mem, rfl⟩, ?_⟩
      change 0 + (0 + 0) = (0 : ℤ) • x
      simp⟩
    (by
      intro k hk l hl U hU
      obtain ⟨V, hV, hv⟩ := small hU
      obtain ⟨F, hf, hh⟩ := hk V hV
      obtain ⟨G, hg, hg'⟩ := hl V hV
      refine ⟨_, hf.sub hg, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨a, ha, _, ⟨u, hu, y, hy, rfl⟩, he⟩ := hh (mult_mem k x)
      obtain ⟨b, hb, _, ⟨v, hv', z, hz, rfl⟩, he'⟩ := hg' (mult_mem l x)
      change a + (u + y) = k • x at he
      change b + (v + z) = l • x at he'
      refine ⟨_, sub_mem_sub ha hb, _,
        ⟨_, hv (sub_mem_sub hu hv'), _, N.sub_mem hy hz, rfl⟩, ?_⟩
      change a - b + (u - v + (y - z)) = (k - l) • x
      rw [sub_smul, ← he, ← he']
      abel)

private lemma divisor (N : AddSubgroup X) : ∃ d : ℤ, ∀ k : ℤ, k ∈ good N ↔ d ∣ k := by
  obtain ⟨d, hd⟩ := (good N).isAddCyclic_iff_exists_zmultiples_eq.mp inferInstance
  exact ⟨d, fun k => by rw [← hd, Int.mem_zmultiples_iff]⟩

private lemma good_mono {M N : AddSubgroup X} (h : M ≤ N) : good M ≤ good N := by
  intro k hk U hU
  exact (hk U hU).mono Subset.rfl (add_subset_add_left h)

private lemma good_self (n : ℤ) : n ∈ good (mult n : AddSubgroup X) := by
  intro U hU
  refine ⟨{0}, finite_singleton _, fun x hx => ?_⟩
  exact ⟨0, rfl, x, ⟨0, mem_of_mem_nhds hU, x, hx, zero_add _⟩, zero_add _⟩

private lemma cover.thicken {M : AddSubgroup X} {T U : Set X}
    (h : cover M (U + T)) {V : Set X} (hV : V ∈ 𝓝 0) :
    cover M.topologicalClosure ((U + V) + T) := by
  obtain ⟨F, hf, hh⟩ := h
  refine ⟨F, hf, fun x hx => ?_⟩
  have ht : Tendsto (fun y : X => x - y) (𝓝 x) (𝓝 0) := by
    simpa using (continuous_const (y := x) |>.tendsto x).sub (tendsto_id (x := 𝓝 x))
  obtain ⟨y, hy, hym⟩ := (mem_closure_iff_nhds.mp hx) _ (ht hV)
  obtain ⟨f, hF, _, ⟨u, hu, t, ht', rfl⟩, he⟩ := hh hym
  change f + (u + t) = y at he
  refine ⟨f, hF, _, ⟨_, add_mem_add hu (show x - y ∈ V from hy), t, ht', rfl⟩, ?_⟩
  change f + (u + (x - y) + t) = x
  rw [← he]
  abel

private lemma good_closure {N : AddSubgroup X} {d : ℤ} (hd : d ∈ good N) :
    ∀ U ∈ 𝓝 (0 : X), cover (mult (X := X) d).topologicalClosure (U + (N : Set X)) := by
  intro U hU
  obtain ⟨V, hV, hv⟩ := half hU
  exact ((hd V hV).thicken hV).mono Subset.rfl (add_subset_add hv Subset.rfl)

private lemma good_enlarge {N : AddSubgroup X} {d : ℤ} (hd : d ∈ good N) :
    good (mult (X := X) d).topologicalClosure ≤ good N := by
  intro k hk U hU
  obtain ⟨V, hV, hv⟩ := half hU
  have h := (hk V hV).compose (good_closure hd V hV)
  rw [← add_assoc] at h
  exact h.mono Subset.rfl (add_subset_add hv Subset.rfl)

private def separates (H : AddSubgroup X) (U : Set X) : Prop :=
  ∀ k : ℤ, cover (mult (X := X) k) (U + (H : Set X)) → mult k ≤ H

private lemma residue {N : AddSubgroup X} {d : ℤ} (hd : d ≠ 0)
    (hg : ∀ k : ℤ, k ∈ good N ↔ d ∣ k) :
    ∃ U ∈ 𝓝 (0 : X), separates (mult d).topologicalClosure U := by
  let H := (mult (X := X) d).topologicalClosure
  let S := {k ∈ Ico (0 : ℤ) (d.natAbs : ℤ) | ¬ d ∣ k}
  have hs : S.Finite := (finite_Ico _ _).sep _
  have chooseU (k : ℤ) : ∃ U ∈ 𝓝 (0 : X), k ∈ S → ¬ cover (mult (X := X) k) (U + (H : Set X)) := by
    by_cases hk : k ∈ S
    · have hn : k ∉ good H := fun he => hk.2 ((hg k).mp
        (good_enlarge ((hg d).mpr dvd_rfl) he))
      change ¬ ∀ U ∈ 𝓝 (0 : X), cover (mult (X := X) k) (U + (H : Set X)) at hn
      push Not at hn
      obtain ⟨U, hU, hu⟩ := hn
      exact ⟨U, hU, fun _ => hu⟩
    · exact ⟨univ, univ_mem, fun h => (hk h).elim⟩
  choose U hU hu using chooseU
  refine ⟨⋂ k ∈ S, U k, (biInter_mem hs).mpr (fun k _ => hU k), ?_⟩
  intro k hk
  by_cases hdvd : d ∣ k
  · exact (mult_le hdvd).trans (AddSubgroup.le_topologicalClosure _)
  have hi : k % d ∈ S := by
    refine ⟨⟨Int.emod_nonneg _ hd, Int.emod_lt _ hd⟩, ?_⟩
    intro h
    apply hdvd
    nth_rw 1 [← Int.emod_add_mul_ediv k d]
    exact dvd_add h (dvd_mul_right _ _)
  have hc := hk.shift (l := d * (k / d))
    ((mult_le (dvd_mul_right d _)).trans (AddSubgroup.le_topologicalClosure _))
  rw [show k - d * (k / d) = k % d from
    sub_eq_iff_eq_add.mpr (Int.emod_add_mul_ediv k d).symm] at hc
  exact (hu _ hi (hc.mono Subset.rfl (add_subset_add
    (iInter₂_subset _ hi) Subset.rfl))).elim

private lemma saturated {H : AddSubgroup X} (hs : ∃ U ∈ 𝓝 (0 : X), separates H U) :
    ∃ W ∈ 𝓝 (0 : X), (∀ k : ℤ, (∀ x : X, k • x ∈ H) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W - W)) ∧
      ∀ y ∈ W, ∀ z ∈ H, y - z ∈ W := by
  obtain ⟨U, hU, hu⟩ := hs
  obtain ⟨V, hV, hv⟩ := small hU
  let W := V + (H : Set X)
  have hw : W ∈ 𝓝 (0 : X) :=
    mem_of_superset hV fun y hy => ⟨y, hy, 0, H.zero_mem, add_zero _⟩
  refine ⟨W, hw, ?_, ?_⟩
  · intro k
    by_cases hle : mult k ≤ H
    · exact Or.inl fun x => hle (mult_mem k x)
    right
    intro F hF
    by_contra! h
    apply hle
    apply hu k
    refine ⟨F, hF, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨f, hf, _, ⟨_, ⟨v, hv', a, ha, rfl⟩, _, ⟨w, hw', b, hb, rfl⟩, rfl⟩, he⟩ := h x
    refine ⟨f, hf, _, ⟨_, hv (sub_mem_sub hv' hw'), _, H.sub_mem ha hb, rfl⟩, ?_⟩
    change f + (v + a - (w + b)) = k • x at he
    change f + (v - w + (a - b)) = k • x
    rw [← he]
    abel
  · rintro _ ⟨u, hu', a, ha, rfl⟩ z hz
    exact ⟨u, hu', _, H.sub_mem ha hz, by dsimp; abel⟩

private lemma family [T2Space X] :
    ∃ H : ℕ → AddSubgroup X, Antitone H ∧ (∀ j, IsClosed (H j : Set X)) ∧
      (∀ j, ∃ U ∈ 𝓝 (0 : X), separates (H j) U) ∧
      ∀ U ∈ 𝓝 (0 : X), ∃ j, cover (H j) U := by
  by_cases h : ∀ U ∈ 𝓝 (0 : X), ∃ k : ℤ, k ≠ 0 ∧ cover (mult (X := X) k) U
  · let N (j : ℕ) : AddSubgroup X := mult j.factorial
    choose d hd using fun j => divisor (N j)
    let H (j : ℕ) := (mult (X := X) (d j)).topologicalClosure
    have hgood (j) := (hd j (d j)).mpr dvd_rfl
    refine ⟨H, ?_, fun j => AddSubgroup.isClosed_topologicalClosure _, ?_, ?_⟩
    · intro i j hij
      apply AddSubgroup.topologicalClosure_mono
      apply mult_le
      apply (hd i _).mp
      exact good_mono (mult_le (Int.natCast_dvd_natCast.mpr (Nat.factorial_dvd_factorial hij)))
        (hgood j)
    · intro j
      have hdvd : d j ∣ (j.factorial : ℤ) := (hd j _).mp (good_self _)
      exact residue (ne_zero_of_dvd_ne_zero (by positivity) hdvd) (hd j)
    · intro U hU
      obtain ⟨V, hV, hv⟩ := half hU
      obtain ⟨k, hk, hc⟩ := h V hV
      have hdvd : k ∣ (k.natAbs.factorial : ℤ) :=
        Int.natAbs_dvd.mp (Int.natCast_dvd_natCast.mpr
          (Nat.dvd_factorial (Nat.pos_of_ne_zero (Int.natAbs_ne_zero.mpr hk)) le_rfl))
      exact ⟨k.natAbs, ((good_closure (hgood k.natAbs) V hV).compose
        (hc.mono (mult_le hdvd) Subset.rfl)).mono Subset.rfl hv⟩
  · push Not at h
    obtain ⟨V, hV, hv⟩ := h
    refine ⟨fun _ => ⊥, antitone_const, fun _ => ?_, fun _ => ⟨V, hV, ?_⟩, ?_⟩
    · simp
    · intro k hk
      by_cases hk' : k = 0
      · subst k
        rintro _ ⟨x, rfl⟩
        change (0 : ℤ) • x ∈ (⊥ : AddSubgroup X)
        simp
      · apply (hv k hk' (hk.mono Subset.rfl ?_)).elim
        rintro _ ⟨v, hv', z, hz, rfl⟩
        have he : z = 0 := hz
        simpa [he] using hv'
    · intro U hU
      refine ⟨0, {0}, finite_singleton _, fun x hx => ?_⟩
      exact ⟨x, hx, 0, mem_of_mem_nhds hU, add_zero _⟩

end

variable [UniformSpace X] [IsUniformAddGroup X] [CompleteSpace X] [T2Space X]

omit [T2Space X] in
private lemma converges (H : ℕ → AddSubgroup X) (hc : ∀ j, IsClosed (H j : Set X))
    (hb : ∀ U ∈ 𝓝 (0 : X), ∃ j, cover (H j) U) (p : Ultrafilter X)
    (hp : ∀ j, (H j : Set X) ∈ p) :
    ∃ x ∈ (⨅ i, H i), (p : Filter X) ≤ 𝓝 x := by
  have hca : Cauchy (p : Filter X) := by
    refine (IsUniformAddGroup.cauchy_iff_tendsto _).mpr ⟨inferInstance, ?_⟩
    intro U hU
    obtain ⟨V, hV, hv⟩ := small hU
    obtain ⟨j, F, hf, hh⟩ := hb V hV
    let : Finite F := hf
    have he : ∀ᶠ x in (p : Filter X), ∃ a : F, x - a.val ∈ V := by
      filter_upwards [show (H j : Set X) ∈ (p : Filter X) from hp j] with x hx
      obtain ⟨a, ha, v, hvm, rfl⟩ := hh hx
      exact ⟨⟨a, ha⟩, by simpa using hvm⟩
    obtain ⟨a, ha⟩ := Ultrafilter.eventually_exists_iff.mp he
    apply mem_of_superset (ha.prod_mk ha)
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    change x - y ∈ U
    simpa using hv (sub_mem_sub hx hy)
  obtain ⟨x, hx⟩ := cauchy_iff_exists_le_nhds.mp hca
  exact ⟨x, AddSubgroup.mem_iInf.mpr fun i => (hc i).mem_of_tendsto
    (tendsto_id.mono_right hx) (hp i), hx⟩

omit [T2Space X] in
private lemma approach (H : ℕ → AddSubgroup X) (hH : Antitone H)
    (hc : ∀ j, IsClosed (H j : Set X)) (hb : ∀ U ∈ 𝓝 (0 : X), ∃ j, cover (H j) U) :
    ∀ U ∈ 𝓝 (0 : X), ∃ j, (H j : Set X) ⊆ U + ((⨅ i, H i : AddSubgroup X) : Set X) := by
  intro U hU
  by_contra! h
  have hx (i) := not_subset.mp (h i)
  choose x hx hn using hx
  let p := Ultrafilter.map x (Ultrafilter.of atTop)
  have hp (j) : (H j : Set X) ∈ p := by
    apply Ultrafilter.of_le
    filter_upwards [eventually_ge_atTop j] with i hi
    exact hH hi (hx i)
  obtain ⟨y, hy, hl⟩ := converges H hc hb p hp
  have ht : Tendsto (fun z : X => z - y) (𝓝 y) (𝓝 0) := by
    simpa using (tendsto_id (x := 𝓝 y)).sub (tendsto_const_nhds (x := y))
  have he : ∀ᶠ i in (Ultrafilter.of (atTop : Filter ℕ) : Filter ℕ), x i - y ∈ U := hl (ht hU)
  obtain ⟨i, hi⟩ := he.exists
  exact hn i ⟨_, hi, y, hy, sub_add_cancel _ _⟩

/-- Complete noncompact abelian groups admit a strictly coarser Hausdorff group
topology, given the local character lemma for compact intersections. -/
public theorem coarser_of_noncompact (hn : ¬ CompactSpace X)
    (character : ∀ (K : AddSubgroup X), IsCompact (K : Set X) →
      ∀ H : ℕ → AddSubgroup X, Antitone H → (∀ n, K ≤ H n) →
      (∀ U ∈ 𝓝 (0 : X), ∃ n, (H n : Set X) ⊆ U + (K : Set X)) →
      ∀ x ∈ K, x ≠ 0 →
        ∃ (j : ℕ) (U : Set X) (χ : X →+ AddCircle (1 : ℝ)) (V : Set (AddCircle (1 : ℝ))),
          U ∈ 𝓝 x ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V) :
    ∃ t' : TopologicalSpace X, ‹UniformSpace X›.toTopologicalSpace ≤ t' ∧
      @IsTopologicalAddGroup X t' _ ∧ @T2Space X t' ∧ t' ≠ ‹UniformSpace X›.toTopologicalSpace := by
  obtain ⟨H, hH, hc, hs, hb⟩ := family (X := X)
  let K := ⨅ i, H i
  have hin (i) : K ≤ H i := iInf_le _ i
  have hK : IsCompact (K : Set X) := by
    apply isCompact_iff_ultrafilter_le_nhds'.mpr
    intro p hp
    exact converges H hc hb p fun i => mem_of_superset hp (hin i)
  have hex : ∃ i, H i ≠ ⊤ := by
    by_contra! h
    apply hn
    apply isCompact_univ_iff.mp
    simpa [K, h] using hK
  obtain ⟨i, hi⟩ := hex
  choose W hw hh hm using fun j => saturated (hs j)
  apply coarser H hc W hw hh hm i hi
  exact fun x hx => character K hK H hH hin (approach H hH hc hb) x (AddSubgroup.mem_iInf.mpr hx)

end
end TopologyByExample.OpenProblems.Solutions.Prodanov

end _Consolidated_002

-- Source: Shani/Chain.lean
section _Consolidated_003

/-!
# Oscillation along a chain of tuples

The columnwise count is the single-column argument in Lucas Wiman's
`MooreLSpace.Oscillation`. The simultaneous extension lemmas allow one sequence
of tuple witnesses to work for every column.

The original single-column formalization was written by Claude (Anthropic) under
the direction of Lucas Wiman. Codex (OpenAI) adapted that proof for tuples and
wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace
namespace TopologyByExample.OpenProblems.Solutions.Shani

variable {k l : ℕ} (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))

/-- At the top of each current trace the right function is strictly smaller. -/
def Good (δ : Ω) (a : Tup k) (b : Tup l) : Prop :=
  a ∈ A ∧ Above δ a ∧ b ∈ B ∧ Above δ b ∧ ∀ j i, ∃ x ∈ L δ (b j),
    (∀ y ∈ L δ (b j), y ≤ x) ∧ e (b j) x < e (a i) x

/-- Oscillation in the portion of the trace below the reflection ordinal. -/
noncomputable def count (δ : Ω) (a : Tup k) (b : Tup l) (i : Fin k) (j : Fin l) : ℕ :=
  oscList (e (a i)) (e (b j)) ((L δ (b j)).sort (· ≤ ·))

/-- An initial stage with suitable terminal inequalities. -/
theorem base {δ : Ω} (hGt : Step e L A B (· > ·) δ)
    {a₀ : Tup k} (ha : a₀ ∈ A) (haa : Above δ a₀) {b₀ : Tup l} (hb : b₀ ∈ B)
    (hbb : Above δ b₀) : ∃ a b, Good e L A B δ a b := by
  obtain ⟨a',ha',haa',b',hb',hbb',P,hP,h⟩ := hGt a₀ ha haa b₀ hb hbb
  refine ⟨a',b',ha',haa',hb',hbb',fun j ↦ ?_⟩
  obtain ⟨_,_,hsep,ht,hgt⟩ := h j
  exact exists_max_of_gt e L hP hsep ht hgt

/-- Two synchronized extensions raise every one of the counts by one. -/
theorem advance {δ : Ω} (hEq : Step e L A B Eq δ) (hGt : Step e L A B (· > ·) δ)
    {a : Tup k} {b : Tup l} (h : Good e L A B δ a b) :
    ∃ a' b', Good e L A B δ a' b' ∧
      (∀ j, ChainRel e L δ a (b j) a' (b' j)) ∧
      ∀ i j, count e L δ a' b' i j = count e L δ a b i j + 1 := by
  obtain ⟨ha,haa,hb,hbb,hmax⟩ := h
  obtain ⟨a₁,ha₁,haa₁,b₁,hb₁,hbb₁,L₁,hL₁ne,E⟩ := hEq a ha haa b hb hbb
  obtain ⟨a₂,ha₂,haa₂,b₂,hb₂,hbb₂,L₂,hL₂ne,G⟩ := hGt a₁ ha₁ haa₁ b₁ hb₁ hbb₁
  have col (j : Fin l) : ChainRel e L δ a (b j) a₂ (b₂ j) ∧
      ∀ i, count e L δ a₂ b₂ i j = count e L δ a b i j + 1 := by
    obtain ⟨hag₁,hbg₁,hsep₁,hcat₁,heq₁⟩ := E j
    obtain ⟨hag₂,hbg₂,hsep₂,hcat₂,hgt₂⟩ := G j
    unfold count
    have hsub₁ : L δ (b j) ⊆ L δ (b₁ j) := hcat₁ ▸ Finset.subset_union_left
    have hsub₂ : L δ (b₁ j) ⊆ L δ (b₂ j) := hcat₂ ▸ Finset.subset_union_left
    have hagA : ∀ i, AgreeUpTo e L δ (b j) (a i) (a₂ i) :=
      fun i ↦ (hag₁ i).trans ((hag₂ i).mono hsub₁)
    have hagB : AgreeUpTo e L δ (b j) (b j) (b₂ j) := hbg₁.trans (hbg₂.mono hsub₁)
    have hL₁sub : L₁ ⊆ L δ (b₁ j) := hcat₁ ▸ Finset.subset_union_right
    have hL₁eq : ∀ i, ∀ x ∈ L₁, e (a₂ i) x = e (b₂ j) x := fun i x hx ↦ by
      rw [(hag₂ i).of_mem (hL₁sub hx), hbg₂.of_mem (hL₁sub hx), heq₁ x hx i]
    refine ⟨⟨hsub₁.trans hsub₂, fun x hx y hy ↦ ?_, hagA, hagB⟩, fun i ↦ ?_⟩
    · obtain ⟨hy, hyn⟩ := Finset.mem_sdiff.1 hy
      rw [hcat₂, hcat₁] at hy
      rcases Finset.mem_union.1 hy with hy | hy
      · rcases Finset.mem_union.1 hy with hy | hy
        · exact absurd hy hyn
        · exact hsep₁ x hx y hy
      · exact hsep₂ x (hsub₁ hx) y hy
    have hs₂ : ∀ x ∈ L δ (b j) ∪ L₁, ∀ y ∈ L₂, x < y := hcat₁ ▸ hsep₂
    rw [hcat₂, hcat₁, sort_union_of_lt _ _ hs₂, sort_union_of_lt _ _ hsep₁]
    obtain ⟨y₂, r₂, hr₂⟩ := List.exists_cons_of_ne_nil (sort_ne_nil hL₂ne)
    cases hx₁ : (L₁.sort (· ≤ ·)).getLast? with
    | none => exact absurd (List.getLast?_eq_none_iff.1 hx₁) (sort_ne_nil hL₁ne)
    | some x₁ =>
    have hx₁L : x₁ ∈ L₁ := by simpa using List.mem_of_getLast? hx₁
    have hy₂L : y₂ ∈ L₂ := by
      rw [← Finset.mem_sort (· ≤ ·), hr₂]
      exact List.mem_cons_self
    rw [hr₂, oscList_append_of_last_le r₂ (x := x₁) (by simp [hx₁]) (hL₁eq i x₁ hx₁L).le
        (hgt₂ y₂ hy₂L i),
      oscList_eq_zero_of_lt (l := y₂ :: r₂) (fun x hx ↦ hgt₂ x
        (by rw [← hr₂] at hx; simpa using hx) i),
      oscList_append_of_last_gt _ (fun x hx ↦ ?_),
      oscList_eq_zero_of_le (l := L₁.sort (· ≤ ·)) (fun x hx ↦ (hL₁eq i x (by simpa using hx)).le),
      oscList_congr (s := e (a i)) (t := e (b j)) (fun x hx ↦ (hagA i).of_mem (by simpa using hx))
        (fun x hx ↦ hagB.of_mem (by simpa using hx))]
    obtain ⟨hxL, hxmax⟩ := getLast?_sort hx
    obtain ⟨x', hx'L, hx'max, hx'gt⟩ := hmax j i
    have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
    subst hxx'
    rw [(hagA i).of_mem hxL, hagB.of_mem hxL]
    exact hx'gt
  refine ⟨a₂,b₂,⟨ha₂,haa₂,hb₂,hbb₂,fun j ↦ ?_⟩,fun j ↦ (col j).1,fun i j ↦ (col j).2 i⟩
  obtain ⟨_,_,hsep,ht,hgt⟩ := G j
  exact exists_max_of_gt e L hL₂ne hsep ht hgt

/-- Iterate from the prescribed good pair, preserving its initial count matrix. -/
theorem chain {δ : Ω} (hEq : Step e L A B Eq δ) (hGt : Step e L A B (· > ·) δ)
    {a₀ : Tup k} {b₀ : Tup l} (hg : Good e L A B δ a₀ b₀) :
    ∃ (a : ℕ → Tup k) (b : ℕ → Tup l),
      (∀ m, Good e L A B δ (a m) (b m)) ∧
      (∀ m n, m ≤ n → ∀ j, ChainRel e L δ (a m) (b m j) (a n) (b n j)) ∧
      ∀ m i j, count e L δ (a m) (b m) i j = count e L δ a₀ b₀ i j + m := by
  classical
  let W := {p : Tup k × Tup l // Good e L A B δ p.1 p.2}
  have hs (p : W) : ∃ q : W, (∀ j, ChainRel e L δ p.val.1 (p.val.2 j) q.val.1 (q.val.2 j)) ∧
      ∀ i j, count e L δ q.val.1 q.val.2 i j = count e L δ p.val.1 p.val.2 i j + 1 := by
    obtain ⟨a,b,h,h',h''⟩ := advance e L A B hEq hGt p.property
    exact ⟨⟨(a,b),h⟩,h',h''⟩
  choose f hf using hs
  let seq (m : ℕ) : W := f^[m] ⟨(a₀,b₀),hg⟩
  have hsucc (m : ℕ) : seq (m + 1) = f (seq m) := Function.iterate_succ_apply' f m _
  refine ⟨fun m ↦ (seq m).val.1,fun m ↦ (seq m).val.2,fun m ↦ (seq m).property,?_,?_⟩
  · intro m n h j
    change ChainRel e L δ (seq m).val.1 ((seq m).val.2 j) (seq n).val.1 ((seq n).val.2 j)
    induction n,h using Nat.le_induction with
    | base => exact chainRel_refl e L δ _ _
    | succ n _ ih => rw [hsucc]; exact ih.trans e L ((hf (seq n)).1 j)
  · intro m i j
    change count e L δ (seq m).val.1 (seq m).val.2 i j = _
    induction m with
    | zero => rfl
    | succ n ih => rw [hsucc,(hf (seq n)).2 i j,ih]; omega

end TopologyByExample.OpenProblems.Solutions.Shani

end

end _Consolidated_003

-- Source: TbeOp1298/Witness.lean
section _Consolidated_004

/-!
# A countable crowded Hausdorff submaximal space

Extend the usual open subsets of the rationals to a maximal family closed under finite
intersections whose nonempty members are infinite. Adjoining a dense set to the resulting
basis preserves this property. Hence every dense set is open. Each discrete set has dense
complement because the space has no isolated points, so each discrete set is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ComplementWitness

private def Good (B : Set (Set ℚ)) : Prop :=
  {U : Set ℚ | IsOpen U} ⊆ B ∧ (∀ U ∈ B, ∀ V ∈ B, U ∩ V ∈ B) ∧
    ∀ U ∈ B, U.Nonempty → U.Infinite

private theorem exists_maximal_good : ∃ B, Maximal Good B := by
  let O := {U : Set ℚ | IsOpen U}
  have hO : Good O := ⟨subset_rfl, fun U hU V hV ↦
    (show IsOpen (U ∩ V) from IsOpen.inter (show IsOpen U from hU) (show IsOpen V from hV)),
    fun _ hU ↦ TbeOp2238.rat_infinite_of_isOpen hU⟩
  have upper (c : Set (Set (Set ℚ))) (hc : c ⊆ {B | Good B}) (hchain : IsChain (· ⊆ ·) c)
      (hne : c.Nonempty) : ∃ C ∈ {B | Good B}, ∀ B ∈ c, B ⊆ C := by
    obtain ⟨A, hA⟩ := hne
    refine ⟨⋃₀ c, ⟨fun U hU ↦ ⟨A, hA, (hc hA).1 hU⟩, ?_, ?_⟩,
      fun _ ht ↦ subset_sUnion_of_mem ht⟩
    · rintro U ⟨V, hV, hU⟩ W ⟨Z, hZ, hW⟩
      rcases hchain.total hV hZ with h | h
      · exact ⟨Z, hZ, (hc hZ).2.1 U (h hU) W hW⟩
      · exact ⟨V, hV, (hc hV).2.1 U hU W (h hW)⟩
    · rintro U ⟨V, hV, hU⟩
      exact (hc hV).2.2 U hU
  obtain ⟨B, -, hB⟩ := zorn_subset_nonempty {B | Good B} upper O hO
  exact ⟨B, hB⟩

private theorem dense_compl_of_isDiscrete {X : Type*} [TopologicalSpace X]
    (hc : ∀ x : X, ¬ IsOpen ({x} : Set X)) {D : Set X} (hd : IsDiscrete D) : Dense Dᶜ := by
  rw [dense_iff_inter_open]
  intro U hU hn
  by_contra! h
  have hUD : U ⊆ D := by
    intro x hx
    by_contra hxD
    exact (show (U ∩ Dᶜ).Nonempty from ⟨x, hx, hxD⟩).ne_empty h
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hV, hVD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x (hUD hx)
  have hxV : x ∈ V := (show x ∈ V ∩ D by rw [hVD]; rfl).1
  have hUV : U ∩ V = {x} :=
    Subset.antisymm (fun y hy ↦ hVD ▸ (show y ∈ V ∩ D from ⟨hy.2, hUD hy.1⟩))
      (singleton_subset_iff.mpr ⟨hx, hxV⟩)
  exact hc x (hUV ▸ hU.inter hV)

/-- The rationals admit a crowded Hausdorff topology in which every dense set is open and every
discrete subset is closed. -/
theorem exists_topology : ∃ t : TopologicalSpace ℚ, letI := t
    T2Space ℚ ∧ (∀ x : ℚ, ¬ IsOpen ({x} : Set ℚ)) ∧
      (∀ D : Set ℚ, Dense D → IsOpen D) ∧ (∀ D : Set ℚ, IsDiscrete D → IsClosed D) := by
  obtain ⟨B, hB⟩ := exists_maximal_good
  have hu : univ ∈ B := hB.1.1 (show IsOpen (univ : Set ℚ) from isOpen_univ)
  let standard := (inferInstance : TopologicalSpace ℚ)
  have hTstandard : @T2Space ℚ standard := inferInstance
  let t := generateFrom B
  have ht : t ≤ standard := fun _ hU ↦
    isOpen_generateFrom_of_mem (hB.1.1 hU)
  have hT : @T2Space ℚ t := t2Space_antitone ht hTstandard
  refine ⟨t, hT, ?_⟩
  have hb : IsTopologicalBasis B := by
    simpa [insert_eq_of_mem hu] using
      (isTopologicalBasis_of_subbasis_of_inter (t := t) rfl
        (fun {_} hU {_} hV ↦ hB.1.2.1 _ hU _ hV))
  have hcrowd (x : ℚ) : ¬ IsOpen ({x} : Set ℚ) := by
    intro h
    obtain ⟨U, hU, hx, hsub⟩ := hb.exists_subset_of_mem_open (mem_singleton x) h
    exact (hB.1.2.2 U hU ⟨x, hx⟩) ((finite_singleton x).subset hsub)
  have hopen (D : Set ℚ) (hD : Dense D) : IsOpen D := by
    let C := {W : Set ℚ | ∃ U ∈ B, W = U ∨ W = U ∩ D}
    have hBC : B ⊆ C := fun W hW ↦ ⟨W, hW, Or.inl rfl⟩
    have hg : Good C := by
      refine ⟨hB.1.1.trans hBC, ?_, ?_⟩
      · rintro W ⟨U, hU, hWU⟩ Z ⟨V, hV, hZV⟩
        refine ⟨U ∩ V, hB.1.2.1 _ hU _ hV, ?_⟩
        rcases hWU with h | h <;> rcases hZV with h' | h' <;>
          simp [h, h', inter_left_comm, inter_comm]
      · rintro W ⟨U, hU, hWU⟩ hn
        rcases hWU with he | he <;> rw [he] at hn ⊢
        · exact hB.1.2.2 U hU hn
        · intro hfin
          obtain ⟨y, hy, hyD⟩ := hD.inter_open_nonempty (U \ (U ∩ D))
            ((hb.isOpen hU).sdiff hfin.isClosed)
            ((hB.1.2.2 U hU (hn.mono inter_subset_left)).sdiff hfin).nonempty
          exact hy.2 ⟨hy.1, hyD⟩
    apply hb.isOpen
    apply hB.2 hg hBC
    exact ⟨univ, hu, Or.inr (univ_inter D).symm⟩
  exact ⟨hcrowd, hopen, fun D hD ↦ isOpen_compl_iff.mp
    (hopen Dᶜ (dense_compl_of_isDiscrete hcrowd hD))⟩

end TopologyByExample.OpenProblems.Solutions.ComplementWitness

end

end _Consolidated_004

-- Source: TbeOp1756/Transfer.lean
section _Consolidated_005

/-!
# Transfer of meagre-additivity from `[0, 1]` to the Cantor space

The main steps of the proof of TBE-OP-1756 (after T. Weiss, 2009):

* a rotation `t` moving a meagre `F_σ` hull of `X` off the dyadic rationals;
* a gap lemma: if two expansions differ on a block `[a, b)` and the first value stays away
  from the grid `2^{-b} ℤ`, then the difference of the values stays away from `2^{-a} ℤ`;
* the expansions of the rotated set have meagre xor-sum with `B e 0`;
* a combinatorial consequence (one direction of the Bartoszyński–Judah characterization of
  meagre-additive sets): such sets eventually agree with a fixed sequence on some whole block in
  every group of blocks;
* undoing the rotation costs one carry, so every expansion of a point of `X` agrees on such a
  block with one of two words; coarsening blocks two at a time then gives the result.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-- The xor-sum of two sets of binary sequences, written as in the problem statement. -/
def xorSet (Y M : Set (ℕ → Bool)) : Set (ℕ → Bool) :=
  {z | ∃ x ∈ Y, ∃ m ∈ M, ∀ n, z n = Bool.xor (x n) (m n)}

/-- The constant sequence `false`. -/
def zeroSeq : ℕ → Bool := fun _ => false

/-! ### General facts about meagre sets -/

lemma exists_seq_of_isMeagre {α : Type*} [TopologicalSpace α] {M : Set α} (hM : IsMeagre M) :
    ∃ F : ℕ → Set α, (∀ n, IsClosed (F n)) ∧ (∀ n, IsNowhereDense (F n)) ∧ M ⊆ ⋃ n, F n := by
  obtain ⟨S, hSn, hSc, hMS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hM
  rcases S.eq_empty_or_nonempty with h | h
  · refine ⟨fun _ => ∅, fun _ => isClosed_empty, fun _ => isNowhereDense_empty, ?_⟩
    simpa [h] using hMS
  · obtain ⟨F, hF⟩ := hSc.exists_eq_range h
    refine ⟨fun n => closure (F n), fun n => isClosed_closure, fun n => ?_, ?_⟩
    · exact (hSn _ (hF ▸ mem_range_self n)).closure
    · intro x hx
      obtain ⟨t, htS, hxt⟩ := mem_sUnion.1 (hMS hx)
      rw [hF] at htS
      obtain ⟨n, rfl⟩ := htS
      exact mem_iUnion.2 ⟨n, subset_closure hxt⟩

lemma isMeagre_preimage_homeomorph {S : Set ℝ} (h : IsMeagre S) (φ : ℝ ≃ₜ ℝ) :
    IsMeagre (φ ⁻¹' S) :=
  h.preimage_of_isOpenMap φ.continuous φ.isOpenMap

lemma not_isMeagre_univ_real : ¬ IsMeagre (univ : Set ℝ) := by
  intro h
  have : Dense (univ : Set ℝ)ᶜ := dense_of_mem_residual h
  rw [compl_univ] at this
  obtain ⟨x, hx⟩ := this.nonempty
  exact hx

/-! ### The rotation -/

/-- A meagre set `X ⊆ [0, 1]` can be translated into a countable union of compact sets avoiding all
dyadic rationals. -/
theorem exists_rotation {X : Set ℝ} (hX : IsMeagre X) (hX01 : X ⊆ Icc 0 1) :
    ∃ t : ℝ, ∃ K : ℕ → Set ℝ, (∀ n, IsCompact (K n)) ∧ (∀ y ∈ X, ∃ n, y + t ∈ K n) ∧
      ∀ n, ∀ r ∈ K n, ∀ (b : ℕ) (k : ℤ), r ≠ k / 2 ^ b := by
  obtain ⟨F, hFc, hFn, hXF⟩ := exists_seq_of_isMeagre hX
  let Bad : Set ℝ := ⋃ (n : ℕ) (b : ℕ) (k : ℤ),
    (Homeomorph.subLeft ((k : ℝ) / 2 ^ b)) ⁻¹' (F n)
  have hBad : IsMeagre Bad :=
    isMeagre_iUnion fun n => isMeagre_iUnion fun b => isMeagre_iUnion fun k =>
      isMeagre_preimage_homeomorph (hFn n).isMeagre _
  have hne : Badᶜ.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    exact not_isMeagre_univ_real (h ▸ hBad)
  obtain ⟨t, ht⟩ := hne
  refine ⟨t, fun n => (fun r => r + t) '' (F n ∩ Icc 0 1), fun n => ?_, ?_, ?_⟩
  · exact (isCompact_Icc.inter_left (hFc n)).image (continuous_id.add continuous_const)
  · intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hXF hy)
    exact ⟨n, y, ⟨hn, hX01 hy⟩, rfl⟩
  · rintro n _ ⟨r, ⟨hr, -⟩, rfl⟩ b k heq
    apply ht
    refine mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨b, mem_iUnion.2 ⟨k, ?_⟩⟩⟩
    change (k : ℝ) / 2 ^ b - t ∈ F n
    rw [← heq]
    simpa using hr

/-- The grid `2^{-b} ℤ` is closed. -/
lemma isClosed_grid (b : ℕ) : IsClosed (range fun k : ℤ => (k : ℝ) / 2 ^ b) := by
  have h2 : (2 : ℝ) ^ b ≠ 0 := by positivity
  have : (range fun k : ℤ => (k : ℝ) / 2 ^ b) =
      (fun r : ℝ => 2 ^ b * r) ⁻¹' range ((↑) : ℤ → ℝ) := by
    ext r
    simp only [mem_range, mem_preimage]
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, by field_simp⟩
    · rintro ⟨k, hk⟩; exact ⟨k, by rw [hk]; field_simp⟩
  rw [this]
  exact Real.isClosed_range_intCast.preimage (continuous_const.mul continuous_id)

/-- A compact set avoiding the grid `2^{-b} ℤ` stays a fixed power of two away from it. -/
theorem exists_level {K : Set ℝ} (hK : IsCompact K) (b : ℕ)
    (hd : ∀ r ∈ K, ∀ k : ℤ, r ≠ k / 2 ^ b) :
    ∃ c : ℕ, ∀ r ∈ K, ∀ k : ℤ, ((1 : ℝ) / 2) ^ c ≤ |r - k / 2 ^ b| := by
  have hdisj : Disjoint K (range fun k : ℤ => (k : ℝ) / 2 ^ b) := by
    rw [disjoint_left]
    rintro r hr ⟨k, rfl⟩
    exact hd _ hr k rfl
  obtain ⟨δ, hδ, hδK⟩ := Metric.exists_pos_forall_lt_edist hK (isClosed_grid b) hdisj
  obtain ⟨c, hc⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < δ from hδ)
    (show (1 : ℝ) / 2 < 1 by norm_num)
  refine ⟨c, fun r hr k => ?_⟩
  have h := hδK r hr _ (mem_range_self k)
  rw [edist_dist, ← ENNReal.ofReal_coe_nnreal,
    ENNReal.ofReal_lt_ofReal_iff_of_nonneg (NNReal.coe_nonneg δ), Real.dist_eq] at h
  linarith

/-! ### The gap lemma -/

/-- If `x` and `w` are expansions of `r` and `u`, they differ somewhere on `[a, a + len)`, and `r`
is at distance at least `2^{-c}` from the grid `2^{-(a + len)} ℤ`, then `u - r` is at distance at
least `2^{-c}` from the grid `2^{-a} ℤ`. -/
theorem gap {x w : ℕ → Bool} {r u : ℝ} {a len c : ℕ} (hx : IsExp x r) (hw : IsExp w u)
    (hdiff : ∃ i < len, w (a + i) ≠ x (a + i))
    (hr : ∀ k : ℤ, ((1 : ℝ) / 2) ^ c ≤ |r - k / 2 ^ (a + len)|) :
    ∀ m : ℤ, ((1 : ℝ) / 2) ^ c ≤ |(u - r) - m / 2 ^ a| := by
  intro m
  by_contra hlt
  push Not at hlt
  obtain ⟨i, hi, hne⟩ := hdiff
  apply hne
  set b := a + len with hb
  set P : ℝ := 2 ^ b with hP
  have hPpos : (0 : ℝ) < P := by positivity
  have hPa : P = 2 ^ a * 2 ^ len := by rw [hP, hb, pow_add]
  set A : ℤ := (blk x 0 b : ℤ) with hA
  set W : ℤ := (blk w 0 b : ℤ) with hW
  obtain ⟨hx1, hx2⟩ := hx b
  obtain ⟨hw1, hw2⟩ := hw b
  have hAr : ((blk x 0 b : ℕ) : ℝ) = (A : ℝ) := by simp [hA]
  have hWr : ((blk w 0 b : ℕ) : ℝ) = (W : ℝ) := by simp [hW]
  rw [hAr] at hx1 hx2
  rw [hWr] at hw1 hw2
  -- distance of `P r` from the integers `A` and `A + 1`
  have hεpos : (0 : ℝ) < P * ((1 : ℝ) / 2) ^ c := by positivity
  have key : ∀ k : ℤ, P * ((1 : ℝ) / 2) ^ c ≤ |P * r - k| := by
    intro k
    have h := hr k
    have : |P * r - k| = P * |r - k / P| := by
      rw [← abs_of_pos hPpos, ← abs_mul, abs_of_pos hPpos, mul_sub, mul_div_cancel₀ _ hPpos.ne']
    rw [this]
    exact mul_le_mul_of_nonneg_left h hPpos.le
  have k1 := key A
  have k2 := key (A + 1)
  rw [abs_of_nonneg (by linarith)] at k1
  push_cast at k2
  rw [abs_of_nonpos (by linarith)] at k2
  -- the scaled difference
  have hm : |P * (u - r) - m * 2 ^ len| < P * ((1 : ℝ) / 2) ^ c := by
    have : P * (u - r) - m * 2 ^ len = P * ((u - r) - m / 2 ^ a) := by
      rw [hPa]; field_simp
    rw [this, abs_mul, abs_of_pos hPpos]
    exact mul_lt_mul_of_pos_left hlt hPpos
  rw [abs_lt] at hm
  obtain ⟨hm1, hm2⟩ := hm
  have hlen : ((2 : ℤ) ^ len : ℤ) = ((2 : ℝ) ^ len : ℝ) := by push_cast; rfl
  have e1 : ((W - m * 2 ^ len : ℤ) : ℝ) < A + 1 := by
    push_cast; nlinarith
  have e2 : (A : ℝ) - 1 < ((W - m * 2 ^ len : ℤ) : ℝ) := by
    push_cast; nlinarith
  have i1 : W - m * 2 ^ len < A + 1 := by exact_mod_cast e1
  have i2 : A - 1 < W - m * 2 ^ len := by exact_mod_cast e2
  have hWA : W = A + m * 2 ^ len := by omega
  have hmod : (blk w 0 (a + len) : ℤ) % 2 ^ len = (blk x 0 (a + len) : ℤ) % 2 ^ len := by
    change W % 2 ^ len = A % 2 ^ len
    rw [hWA, Int.add_mul_emod_self_right]
  exact block_eq_iff_emod.2 hmod i hi

/-! ### The gap sets -/

/-- Reals that, for all large `j`, stay `2^{-c j}` away from the grid `2^{-a j} ℤ`. -/
def Mgap (a c : ℕ → ℕ) : Set ℝ :=
  {d | ∀ᶠ j in atTop, ∀ m : ℤ, ((1 : ℝ) / 2) ^ c j ≤ |d - m / 2 ^ a j|}

lemma isMeagre_Mgap {a : ℕ → ℕ} (ha : StrictMono a) (c : ℕ → ℕ) : IsMeagre (Mgap a c) := by
  let E : ℕ → Set ℝ := fun j => {d | ∀ m : ℤ, ((1 : ℝ) / 2) ^ c j ≤ |d - m / 2 ^ a j|}
  have hE : ∀ j, IsClosed (E j) := fun j => by
    have : E j = ⋂ m : ℤ, {d : ℝ | ((1 : ℝ) / 2) ^ c j ≤ |d - m / 2 ^ a j|} := by
      ext d; simp [E]
    rw [this]
    exact isClosed_iInter fun m => isClosed_le continuous_const
      ((continuous_id.sub continuous_const).abs)
  have hcov : Mgap a c ⊆ ⋃ J : ℕ, ⋂ j ∈ Ici J, E j := by
    intro d hd
    obtain ⟨J, hJ⟩ := eventually_atTop.1 hd
    exact mem_iUnion.2 ⟨J, mem_iInter₂.2 fun j hj => hJ j hj⟩
  refine IsMeagre.mono hcov (isMeagre_iUnion fun J => IsNowhereDense.isMeagre ?_)
  have hcl : IsClosed (⋂ j ∈ Ici J, E j) := isClosed_biInter fun j _ => hE j
  rw [hcl.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hz)
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 : ℝ) / 2 < 1 by norm_num)
  set j := max J n
  have hj : n ≤ a j := le_trans (le_max_right J n) (ha.id_le j)
  set m : ℤ := ⌊z * 2 ^ a j⌋
  have h2 : (0 : ℝ) < 2 ^ a j := by positivity
  have hm1 := Int.floor_le (z * 2 ^ a j)
  have hm2 := Int.lt_floor_add_one (z * 2 ^ a j)
  have hdist : dist ((m : ℝ) / 2 ^ a j) z < ε := by
    rw [Real.dist_eq]
    have : (m : ℝ) / 2 ^ a j - z = ((m : ℝ) - z * 2 ^ a j) / 2 ^ a j := by
      field_simp
    rw [this, abs_div, abs_of_pos h2, div_lt_iff₀ h2]
    have hpow : ((1 : ℝ) / 2) ^ n * 2 ^ a j ≥ 1 := by
      rw [div_pow, one_pow, div_mul_eq_mul_div, one_mul, ge_iff_le, le_div_iff₀ (by positivity),
        one_mul]
      exact pow_le_pow_right₀ (by norm_num) hj
    rw [abs_lt]
    constructor <;> nlinarith
  have hmem := mem_iInter₂.1 (hball (Metric.mem_ball.2 hdist)) j (mem_Ici.2 (le_max_left _ _))
  have := hmem m
  simp only [sub_self, abs_zero] at this
  have : (0 : ℝ) < ((1 : ℝ) / 2) ^ c j := by positivity
  linarith

/-! ### Theorem 4 of Weiss: the rotated expansions -/

/-- Expansions of the translates `y + t - N` (`y ∈ X`, `N` an integer). -/
def Yrot (X : Set ℝ) (t : ℝ) : Set (ℕ → Bool) :=
  {x | ∃ y ∈ X, ∃ N : ℤ, IsExp x (y + t - N)}

/-- The set of all `y + m` with `y ∈ X` and `m ∈ M`. -/
def addSet (X M : Set ℝ) : Set ℝ := {z | ∃ x ∈ X, ∃ m ∈ M, z = x + m}

theorem isMeagre_xorSet_Yrot {X : Set ℝ}
    (hadd : ∀ M : Set ℝ, IsMeagre M → IsMeagre (addSet X M))
    {t : ℝ} {K : ℕ → Set ℝ} (hK : ∀ n, IsCompact (K n)) (hXK : ∀ y ∈ X, ∃ n, y + t ∈ K n)
    (hKd : ∀ n, ∀ r ∈ K n, ∀ (b : ℕ) (k : ℤ), r ≠ k / 2 ^ b)
    {e : ℕ → ℕ} (he : StrictMono e) :
    IsMeagre (xorSet (Yrot X t) (B e zeroSeq)) := by
  -- levels
  have hlev : ∀ j, ∃ c : ℕ, ∀ n ≤ j, ∀ r ∈ K n, ∀ k : ℤ,
      ((1 : ℝ) / 2) ^ c ≤ |r - k / 2 ^ e (j + 1)| := by
    intro j
    obtain ⟨c, hc⟩ := exists_level
      ((Finset.range (j + 1)).isCompact_biUnion fun n _ => hK n) (e (j + 1)) (by
        intro r hr k
        obtain ⟨n, -, hn⟩ := mem_iUnion₂.1 hr
        exact hKd n r hn _ k)
    exact ⟨c, fun n hn r hr k =>
      hc r (mem_iUnion₂.2 ⟨n, Finset.mem_range.2 (by omega), hr⟩) k⟩
  choose c hc using hlev
  let M'' : Set ℝ := ⋃ N : ℤ, (Homeomorph.addRight ((N : ℝ) - t)) ⁻¹' Mgap e c
  have hM'' : IsMeagre M'' :=
    isMeagre_iUnion fun N => isMeagre_preimage_homeomorph (isMeagre_Mgap he c) _
  refine IsMeagre.mono ?_ (isMeagre_preimage_val (hadd M'' hM''))
  rintro z ⟨x, ⟨y, hy, N, hx⟩, m, hm, hz⟩
  obtain ⟨n₀, hn₀⟩ := hXK y hy
  obtain ⟨J₀, hJ₀⟩ := eventually_atTop.1 hm
  refine ⟨y, hy, val z - (y + t - N) + t - N, ?_, by ring⟩
  refine mem_iUnion.2 ⟨N, ?_⟩
  change val z - (y + t - N) + t - N + (N - t) ∈ Mgap e c
  have hsimp : val z - (y + t - N) + t - N + (N - t) = val z - (y + t - N) := by ring
  rw [hsimp]
  refine eventually_atTop.2 ⟨max n₀ J₀, fun j hj => ?_⟩
  obtain ⟨i, hi₁, hi₂, hi₃⟩ := hJ₀ j (le_trans (le_max_right _ _) hj)
  have hlen : e j + (e (j + 1) - e j) = e (j + 1) := by
    have := he (Nat.lt_succ_self j); omega
  refine gap (len := e (j + 1) - e j) hx (isExp_val z) ⟨i - e j, by omega, ?_⟩ ?_
  · have hmi : m i = true := by simpa [zeroSeq] using hi₃
    rw [show e j + (i - e j) = i by omega, hz i, hmi]
    cases x i <;> simp
  · intro k
    rw [hlen]
    have h := hc j n₀ (le_trans (le_max_left _ _) hj) (y + t) hn₀ (k + N * 2 ^ e (j + 1))
    have h2 : (2 : ℝ) ^ e (j + 1) ≠ 0 := by positivity
    have : y + t - ((k + N * 2 ^ e (j + 1) : ℤ) : ℝ) / 2 ^ e (j + 1) =
        y + t - N - k / 2 ^ e (j + 1) := by
      push_cast; field_simp; ring
    rw [this] at h
    exact h

/-! ### One direction of the Bartoszyński–Judah characterization -/

/-- If the xor-sum of `Y` with `B e 0` is meagre, then there are groups `[G n, G (n + 1))` of
blocks and a sequence `h` such that every element of `Y` eventually agrees with `h` on a whole
block of each group. -/
theorem exists_template {Y : Set (ℕ → Bool)} {e : ℕ → ℕ} (he : StrictMono e)
    (hY : IsMeagre (xorSet Y (B e zeroSeq))) :
    ∃ G : ℕ → ℕ, StrictMono G ∧ ∃ h : ℕ → Bool, ∀ x ∈ Y, ∀ᶠ n in atTop,
      ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ ∀ i, e k ≤ i → i < e (k + 1) → x i = h i := by
  classical
  obtain ⟨e', he', -, q, hsub⟩ := exists_B_of_isMeagre hY
  let G : ℕ → ℕ := fun n =>
    Nat.rec (motive := fun _ => ℕ) 0 (fun _ g => max (g + 1) (e' (e g + 1))) n
  have hGs : ∀ n, G (n + 1) = max (G n + 1) (e' (e (G n) + 1)) := fun n => rfl
  have hG : StrictMono G := strictMono_nat_of_lt_succ fun n => by
    rw [hGs]; exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  refine ⟨G, hG, q, fun x hx => ?_⟩
  by_contra hcon
  rw [not_eventually] at hcon
  -- the bad groups
  let bad : ℕ → Prop := fun n =>
    ¬ ∃ k, G n ≤ k ∧ k < G (n + 1) ∧ ∀ i, e k ≤ i → i < e (k + 1) → x i = q i
  let inBad : ℕ → Prop := fun i => ∃ n, bad n ∧ e (G n) ≤ i ∧ i < e (G (n + 1))
  let _ : DecidablePred inBad := Classical.decPred _
  let w : ℕ → Bool := fun i => if inBad i then q i else !x i
  have hw : w ∈ xorSet Y (B e zeroSeq) := by
    refine ⟨x, hx, fun i => Bool.xor (w i) (x i), ?_, fun i => by
      change w i = Bool.xor (x i) (Bool.xor (w i) (x i))
      cases w i <;> cases x i <;> rfl⟩
    refine Eventually.of_forall fun k => ?_
    rcases em (∃ n, bad n ∧ G n ≤ k ∧ k < G (n + 1)) with hk | hk
    · obtain ⟨n, hbad, hk₁, hk₂⟩ := hk
      have hb := hbad
      simp only [bad, not_exists, not_and, not_forall] at hb
      obtain ⟨i, hi₁, hi₂, hi₃⟩ := hb k hk₁ hk₂
      refine ⟨i, hi₁, hi₂, ?_⟩
      have hin : inBad i := ⟨n, hbad, le_trans (he.monotone hk₁) hi₁,
        lt_of_lt_of_le hi₂ (he.monotone (by omega))⟩
      simp only [w, hin, ↓reduceIte, zeroSeq]
      cases hq : q i <;> cases hxi : x i <;> simp_all
    · refine ⟨e k, le_rfl, he (Nat.lt_succ_self k), ?_⟩
      have hnin : ¬ inBad (e k) := by
        rintro ⟨n, hbad, h₁, h₂⟩
        exact hk ⟨n, hbad, he.le_iff_le.1 h₁, he.lt_iff_lt.1 h₂⟩
      simp only [w, hnin, ↓reduceIte, zeroSeq]
      cases x (e k) <;> simp
  obtain ⟨P₀, hP₀⟩ := eventually_atTop.1 (hsub hw)
  obtain ⟨n, hn, hbad⟩ := (frequently_atTop.1 hcon) P₀
  set p := e (G n)
  have hp : P₀ ≤ p := le_trans hn (le_trans (hG.id_le n) (he.id_le (G n)))
  obtain ⟨i, hi₁, hi₂, hi₃⟩ := hP₀ p hp
  apply hi₃
  have hin : inBad i := by
    refine ⟨n, hbad, le_trans (he'.id_le p) hi₁, lt_of_lt_of_le hi₂ ?_⟩
    calc e' (p + 1) ≤ G (n + 1) := by rw [hGs]; exact le_max_right _ _
      _ ≤ e (G (n + 1)) := he.id_le _
  simp only [w, hin, ↓reduceIte]

end TopologyByExample.OpenProblems.Solutions.TbeOp1756

end

end _Consolidated_005

-- Source: TbeOp2238/Maximal.lean
section _Consolidated_006

/-!
# A countable regular space with a point unreachable by discrete sets

`MaxSpace` is `ℚ` with the topology generated by a maximal algebra of infinite sets (see the
module `TopologyByExample.OpenProblems.Solutions.TbeOp2238.Algebra`). It is countable, Hausdorff
and regular, its clopen sets form a basis, and it has no isolated points. Because it is
extremally disconnected, every metrizable subspace is discrete
(`MaxSpace.isDiscrete_of_metrizable`); because it is irresolvable, some point `p` is
not in the closure of any discrete subset of `MaxSpace \ {p}` (`MaxSpace.exists_untouchable`),
although `p` is in the closure of `MaxSpace \ {p}`.

## Main results

* `MaxSpace.isTopologicalBasis_isClopen`: the clopen sets form a basis.
* `MaxSpace.mem_closure_compl_singleton`: no point is isolated.
* `MaxSpace.isDiscrete_of_metrizable`: every metrizable subspace is discrete.
* `MaxSpace.exists_untouchable`: a point outside the closure of every discrete set avoiding it.

## References and sources

* A. Dow, M. G. Tkachenko, V. V. Tkachuk, R. G. Wilson, "Topologies generated by discrete
  subspaces", Glasnik Mat. 37(57) (2002) 187–210, Example 3.4 (countable regular spaces, built
  from van Douwen's countable maximal space, in which a point is not in the closure of any
  discrete subset of its complement); read.
* J. L. Verner, "Lonely points revisited", Comment. Math. Univ. Carolin. 54 (2013) 105–110,
  proof of Theorem 3.5 (first claim), whose recursion the proof of `exists_untouchable` follows;
  read.

`MaxSpace` plays the role of van Douwen's space in that example but is not shown to be maximal.
Van Douwen's original paper was not read. The maximal-algebra construction and the deduction that
metrizable subspaces are discrete were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238.MaxSpace

/-- No point of `MaxSpace` is isolated. -/
theorem mem_closure_compl_singleton (p : MaxSpace) : p ∈ closure ({p}ᶜ : Set MaxSpace) := by
  rw [mem_closure_iff]
  intro o ho hpo
  obtain ⟨z, hz⟩ := ((infinite_of_isOpen ho ⟨p, hpo⟩).sdiff (finite_singleton p)).nonempty
  exact ⟨z, hz.1, hz.2⟩

/-- Every metrizable subspace of `MaxSpace` is discrete. -/
theorem isDiscrete_of_metrizable (C : Set MaxSpace) (hC : MetrizableSpace C) : IsDiscrete C :=
  isDiscrete_of_metrizableSpace isTopologicalBasis_isClopen C hC

/-- Some point of `MaxSpace` is not in the closure of any discrete subset of its complement. -/
theorem exists_untouchable :
    ∃ p : MaxSpace, ∀ D ⊆ ({p}ᶜ : Set MaxSpace), IsDiscrete D → p ∉ closure D :=
  exists_forall_isDiscrete_not_mem_closure isTopologicalBasis_isClopen
    fun _ hA => not_dense_compl_of_dense hA

end TopologyByExample.OpenProblems.Solutions.TbeOp2238.MaxSpace

end

end _Consolidated_006

-- Source: TbeOp2241/NotLots.lean
section _Consolidated_007

/-!
# The counting and Baire category part of the Nikiel–Purisch–Treybig argument

Let `D : NptData X` and let `f : X → X` send each isolated point `x ∉ Y` to a point of `Y`
different from `γ x`, in such a way that for every infinite set `A` of isolated points the
closures of `A` and of `f '' A` meet. We show that no such `f` exists. Together with the
existence of such a "gap function" in every compact linearly ordered space (proved separately),
this shows that a space carrying these data is not orderable.

The argument follows Theorem 4.2 of J. Nikiel, S. Purisch, L. B. Treybig, *Separable
zero-dimensional spaces which are continuous images of ordered compacta*, Houston J. Math. 24
(1998), no. 1, 45–56, restructured as follows.

* For irrational `p ∈ (0, 1)`, the set `sepSet f p` of isolated points `x` for which the cut
  `K p` separates `γ x` from `f x` is finite (`NptData.finite_sepSet`): an isolated point lies
  in `K p` exactly when `γ x` does, so an infinite subset would give a point in the closure of a
  subset of the clopen set `K p` and in the closure of a subset of its complement.
* Let `Dset` be the countable set of first coordinates of the values of `f` on isolated points.
  The set `level f n` of irrational `p ∈ (0, 1)` outside `Dset` with `sepSet f p` of size `n` is
  nowhere dense (`NptData.isNowhereDense_level`): near a point `p0` of it, every irrational `p1`
  close to `p0` has `sepSet f p0 ⊆ sepSet f p1`, and choosing a rational `q1` near `p0` and `p1`
  strictly between `q1` and the first coordinate of `f` at the isolated point over `q1` adds a
  new point to `sepSet f p1`.
* The interval `(0, 1)` is covered by the rationals, `Dset` and the sets `level f n`, which is
  impossible by the Baire category theorem (`NptData.not_isLots_of_gap`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

open Set

/-- A countable set of reals is meagre. -/
theorem isMeagre_of_countable_real {s : Set ℝ} (hs : s.Countable) : IsMeagre s := by
  have : IsMeagre (⋃ x ∈ s, ({x} : Set ℝ)) :=
    isMeagre_biUnion hs fun x _ => IsNowhereDense.isMeagre (by simp [IsNowhereDense])
  simpa using this

namespace NptData

variable {X : Type*} [TopologicalSpace X] (D : NptData X)

/-- `γ` is injective on the isolated points. -/
theorem injOn_γ : Set.InjOn D.γ D.Yᶜ := by
  intro x hx y hy h
  apply D.injOn_proj hx hy
  rw [← D.proj_γ x hx, ← D.proj_γ y hy, h]

/-- The first coordinate of an isolated point is not irrational. -/
theorem proj_ne_of_irrational {x : X} (hx : x ∉ D.Y) {p : ℝ} (hp : Irrational p) :
    D.proj x ≠ p := by
  obtain ⟨q, hq⟩ := D.proj_compl_rat x hx
  rw [hq]
  exact (hp.ne_rat q).symm

/-- A point of `Y` not lying over `p` is in the cut at `p` exactly when it lies below `p`. -/
theorem mem_K_iff_of_mem {p : ℝ} (hp : Irrational p) (h0 : 0 < p) (h1 : p < 1) {y : X}
    (hy : y ∈ D.Y) (hne : D.proj y ≠ p) : y ∈ D.K p ↔ D.proj y < p := by
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨fun _ => h, fun _ => D.mem_K_of_lt p hp h0 h1 y hy h⟩
  · exact ⟨fun hk => absurd hk (D.not_mem_K_of_gt p hp h0 h1 y hy h),
      fun h' => absurd h' (not_lt.2 h.le)⟩

/-- An isolated point is in the cut at an irrational `p` exactly when `γ` of it is. -/
theorem γ_mem_K_iff {p : ℝ} (hp : Irrational p) (h0 : 0 < p) (h1 : p < 1) {x : X}
    (hx : x ∉ D.Y) : D.γ x ∈ D.K p ↔ x ∈ D.K p := by
  rw [D.mem_K_iff_of_mem hp h0 h1 (D.γ_mem x hx)
      (by rw [D.proj_γ x hx]; exact D.proj_ne_of_irrational hx hp),
    D.proj_γ x hx, D.mem_K_iff p hp h0 h1 x hx]

/-- The isolated points `x` such that the cut at `p` separates `γ x` from `f x`. -/
def sepSet (f : X → X) (p : ℝ) : Set X :=
  {x | x ∉ D.Y ∧ ¬ (D.γ x ∈ D.K p ↔ f x ∈ D.K p)}

/-- For irrational `p ∈ (0, 1)`, only finitely many isolated points are separated from their
`f`-value by the cut at `p`, provided `f` satisfies the closure condition of a gap function. -/
theorem finite_sepSet {f : X → X}
    (hA : ∀ A ⊆ D.Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty)
    {p : ℝ} (hp : Irrational p) (h0 : 0 < p) (h1 : p < 1) : (D.sepSet f p).Finite := by
  have hK := D.isClopen_K p hp h0 h1
  have key : ∀ C : Set X, IsClosed C → IsClosed Cᶜ →
      {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C}.Finite := by
    intro C hC hC'
    by_contra hinf
    obtain ⟨z, hz1, hz2⟩ :=
      hA {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C} (fun x hx => hx.1) hinf
    have hcl1 : closure {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C} ⊆ C :=
      closure_minimal (fun x hx => hx.2.1) hC
    have hcl2 : closure (f '' {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C}) ⊆ Cᶜ :=
      closure_minimal (by rintro _ ⟨x, hx, rfl⟩; exact hx.2.2) hC'
    exact hcl2 hz2 (hcl1 hz1)
  refine ((key _ hK.isClosed hK.isOpen.isClosed_compl).union
    (key _ hK.isOpen.isClosed_compl (by rw [compl_compl]; exact hK.isClosed))).subset ?_
  rintro x ⟨hx, hne⟩
  rw [D.γ_mem_K_iff hp h0 h1 hx] at hne
  by_cases hxK : x ∈ D.K p
  · exact Or.inl ⟨hx, hxK, fun h => hne ⟨fun _ => h, fun _ => hxK⟩⟩
  · exact Or.inr ⟨hx, hxK, fun h => hne ⟨fun h' => absurd h' hxK, fun h' => absurd h' h⟩⟩

/-- The irrational `p ∈ (0, 1)`, not a first coordinate of a value of `f` at an isolated point,
for which exactly `n` isolated points are separated from their `f`-value by the cut at `p`. -/
def level (f : X → X) (n : ℕ) : Set ℝ :=
  {p | Irrational p ∧ 0 < p ∧ p < 1 ∧ p ∉ D.proj '' (f '' D.Yᶜ) ∧ (D.sepSet f p).ncard = n}

/-- Each `level f n` is nowhere dense in `ℝ`. -/
theorem isNowhereDense_level {f : X → X} (hf : ∀ x ∉ D.Y, f x ∈ D.Y ∧ f x ≠ D.γ x)
    (hA : ∀ A ⊆ D.Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty) (n : ℕ) :
    IsNowhereDense (D.level f n) := by
  set P := D.level f n with hPdef
  rw [IsNowhereDense, Set.eq_empty_iff_forall_notMem]
  intro a ha
  -- a point `p0` of `P` in the interior of its closure
  obtain ⟨p0, hp0P, hp0U⟩ : (P ∩ interior (closure P)).Nonempty :=
    (closure_inter_open_nonempty_iff isOpen_interior).1 ⟨a, interior_subset ha, ha⟩
  obtain ⟨hp0irr, hp00, hp01, hp0D, hp0n⟩ := hp0P
  have hfin0 := D.finite_sepSet hA hp0irr hp00 hp01
  set S : Set ℝ := D.proj '' (D.γ '' D.sepSet f p0 ∪ f '' D.sepSet f p0) with hSdef
  have hSfin : S.Finite := ((hfin0.image _).union (hfin0.image _)).image _
  have hp0S : p0 ∉ S := by
    rintro ⟨y, ⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩, hyp⟩
    · rw [D.proj_γ x hx.1] at hyp
      exact D.proj_ne_of_irrational hx.1 hp0irr hyp
    · exact hp0D ⟨f x, ⟨x, hx.1, rfl⟩, hyp⟩
  have hWopen : IsOpen (interior (closure P) ∩ Ioo 0 1 ∩ Sᶜ) :=
    (isOpen_interior.inter isOpen_Ioo).inter hSfin.isClosed.isOpen_compl
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hWopen p0 ⟨⟨hp0U, hp00, hp01⟩, hp0S⟩
  rw [Real.ball_eq_Ioo] at hball
  -- the cut at `p0` and at a nearby irrational agree on points of `Y` over `S`
  have hcut : ∀ p1, Irrational p1 → p1 ∈ Ioo (p0 - δ) (p0 + δ) → ∀ y ∈ D.Y, D.proj y ∈ S →
      (y ∈ D.K p0 ↔ y ∈ D.K p1) := by
    intro p1 hp1 hp1b y hy hyS
    have hn : D.proj y ∉ Ioo (p0 - δ) (p0 + δ) := fun h => (hball h).2 hyS
    have h1' := (hball hp1b).1.2
    rw [D.mem_K_iff_of_mem hp0irr hp00 hp01 hy (fun h => hp0S (h ▸ hyS)),
      D.mem_K_iff_of_mem hp1 h1'.1 h1'.2 hy (fun h => hn (h ▸ hp1b))]
    obtain ⟨hb1, hb2⟩ := hp1b
    constructor
    · intro h
      by_contra h'
      exact hn ⟨by linarith [not_lt.1 h'], by linarith⟩
    · intro h
      by_contra h'
      exact hn ⟨by linarith [not_lt.1 h'], by linarith⟩
  have hmono : ∀ p1, Irrational p1 → p1 ∈ Ioo (p0 - δ) (p0 + δ) →
      D.sepSet f p0 ⊆ D.sepSet f p1 := by
    intro p1 hp1 hp1b x hx
    refine ⟨hx.1, ?_⟩
    rw [← hcut p1 hp1 hp1b _ (D.γ_mem x hx.1) ⟨D.γ x, Or.inl ⟨x, hx, rfl⟩, rfl⟩,
      ← hcut p1 hp1 hp1b _ (hf x hx.1).1 ⟨f x, Or.inr ⟨x, hx, rfl⟩, rfl⟩]
    exact hx.2
  -- a rational `q1` near `p0` and the isolated point `x1` over it
  obtain ⟨q1, hq1l, hq1r⟩ := exists_rat_btwn (show p0 - δ < p0 + δ by linarith)
  have hq1b : (q1 : ℝ) ∈ Ioo (p0 - δ) (p0 + δ) := ⟨hq1l, hq1r⟩
  obtain ⟨x1, hx1, hpx1⟩ := D.exists_compl q1 (hball hq1b).1.2.1 (hball hq1b).1.2.2
  obtain ⟨hfx1Y, hfx1γ⟩ := hf x1 hx1
  have ht : D.proj (f x1) ≠ q1 := fun h =>
    hfx1γ (D.eq_γ x1 hx1 (f x1) hfx1Y (h.trans hpx1.symm))
  have htD : D.proj (f x1) ∈ D.proj '' (f '' D.Yᶜ) := ⟨f x1, ⟨x1, hx1, rfl⟩, rfl⟩
  -- a point of `P` strictly between `q1` and `proj (f x1)`, near `p0`
  set V := Ioo (p0 - δ) (p0 + δ) ∩
    Ioo (min (q1 : ℝ) (D.proj (f x1))) (max (q1 : ℝ) (D.proj (f x1))) with hVdef
  have hVne : V.Nonempty := by
    rcases lt_or_gt_of_ne ht with h | h
    · obtain ⟨r, hr1, hr2⟩ := exists_between (max_lt h hq1l)
      rw [max_lt_iff] at hr1
      exact ⟨r, ⟨by linarith [hr1.2], by linarith⟩,
        min_lt_iff.2 (Or.inr hr1.1), lt_max_iff.2 (Or.inl hr2)⟩
    · obtain ⟨r, hr1, hr2⟩ := exists_between (lt_min h hq1r)
      rw [lt_min_iff] at hr2
      exact ⟨r, ⟨by linarith, hr2.2⟩,
        min_lt_iff.2 (Or.inl hr1), lt_max_iff.2 (Or.inr hr2.1)⟩
  have hVU : V ⊆ closure P := fun r hr => interior_subset (hball hr.1).1.1
  obtain ⟨p1, hp1P, hp1V⟩ : (P ∩ V).Nonempty :=
    (closure_inter_open_nonempty_iff (isOpen_Ioo.inter isOpen_Ioo)).1
      (hVne.mono fun r hr => ⟨hVU hr, hr⟩)
  obtain ⟨hp1irr, hp10, hp11, hp1D, hp1n⟩ := hp1P
  obtain ⟨hp1b, hmin, hmax⟩ := hp1V
  -- `x1` is a new point of `sepSet f p1`
  have hx1new : x1 ∈ D.sepSet f p1 := by
    refine ⟨hx1, ?_⟩
    rw [D.mem_K_iff_of_mem hp1irr hp10 hp11 (D.γ_mem x1 hx1)
        (by rw [D.proj_γ x1 hx1]; exact D.proj_ne_of_irrational hx1 hp1irr),
      D.mem_K_iff_of_mem hp1irr hp10 hp11 hfx1Y (fun h => hp1D (h ▸ htD)),
      D.proj_γ x1 hx1, hpx1]
    intro hiff
    rcases min_lt_iff.1 hmin with h | h <;> rcases lt_max_iff.1 hmax with h' | h'
    · linarith
    · linarith [hiff.1 h]
    · linarith [hiff.2 h]
    · linarith
  have hx1old : x1 ∉ D.sepSet f p0 := fun hx =>
    (hball hq1b).2 ⟨D.γ x1, Or.inl ⟨x1, hx, rfl⟩, by rw [D.proj_γ x1 hx1, hpx1]⟩
  have hsub : insert x1 (D.sepSet f p0) ⊆ D.sepSet f p1 :=
    insert_subset hx1new (hmono p1 hp1irr hp1b)
  have hle := Set.ncard_le_ncard hsub (D.finite_sepSet hA hp1irr hp10 hp11)
  rw [Set.ncard_insert_of_notMem hx1old hfin0, hp0n, hp1n] at hle
  omega

/-- There is no gap function for the data `D`: no `f` sending each isolated point `x` to a point
of `Y` other than `γ x` such that, for every infinite set `A` of isolated points, the closures of
`A` and of `f '' A` meet. -/
theorem not_isLots_of_gap (f : X → X) (hf : ∀ x ∉ D.Y, f x ∈ D.Y ∧ f x ≠ D.γ x)
    (hA : ∀ A ⊆ D.Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty) : False := by
  have hD : (D.proj '' (f '' D.Yᶜ)).Countable := (D.countable_compl.image f).image D.proj
  have hcover : Ioo (0 : ℝ) 1 ⊆
      range ((↑) : ℚ → ℝ) ∪ D.proj '' (f '' D.Yᶜ) ∪ ⋃ n : ℕ, D.level f n := by
    intro p hp
    by_cases hq : p ∈ range ((↑) : ℚ → ℝ)
    · exact Or.inl (Or.inl hq)
    by_cases hpD : p ∈ D.proj '' (f '' D.Yᶜ)
    · exact Or.inl (Or.inr hpD)
    exact Or.inr (mem_iUnion.2 ⟨_, hq, hp.1, hp.2, hpD, rfl⟩)
  have hmeagre : IsMeagre
      (range ((↑) : ℚ → ℝ) ∪ D.proj '' (f '' D.Yᶜ) ∪ ⋃ n : ℕ, D.level f n) :=
    ((isMeagre_of_countable_real (countable_range _)).union
      (isMeagre_of_countable_real hD)).union
      (isMeagre_iUnion fun n => (D.isNowhereDense_level hf hA n).isMeagre)
  exact not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.2 one_pos) (hmeagre.mono hcover)

end NptData

end TopologyByExample.NikielPurischTreybig

end

end _Consolidated_007

-- Source: TbeOp2446/Subgroup.lean
section _Consolidated_008

/-!
# The characterized subgroup as a complete normed group

For `u : ℕ → ℤ` let `H = {x | u n • x → 0}` in `UnitAddCircle`. Put `c 0 = 1` and
`c (n + 1) = u n`. The map `x ↦ (c k • x)_k` identifies `H` with the subgroup `S` of the
bounded sequences `ℕ →ᵇ UnitAddCircle` consisting of the sequences `f` with `f k = c k • f 0`
for all `k` and `f k → 0`; on `S` the sup norm is `N(x) = max(‖x‖, sup_n ‖u n • x‖)`. The
subgroup `S` is closed, hence complete, hence a Baire space. We prove:

* if `S` is uncountable then it has nonzero elements of arbitrarily small norm (the sets of
  elements whose coordinates are below `ρ / 3` from the index `m` on are countable, since
  their first `m` coordinates are separated in a compact space);
* if `H` is a countable union of closed subsets `F m` of the circle, then for some `m`, some
  `p ∈ S` and some `r > 0`, every `g ∈ S` with `‖g‖ < r` has `p 0 + g 0 ∈ F m` (Baire).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology BoundedContinuousFunction

namespace TopologyByExample.CharacterizedFSigma

/-- If `‖f‖` exceeds `c ≥ 0` for a bounded continuous function `f`, then some value of `f` has
norm above `c`. -/
theorem exists_lt_norm_apply {α β : Type*} [TopologicalSpace α] [SeminormedAddCommGroup β]
    {f : α →ᵇ β} {c : ℝ} (hc : 0 ≤ c) (h : c < ‖f‖) : ∃ a, c < ‖f a‖ := by
  by_contra! h'
  exact lt_irrefl _ (h.trans_le ((norm_le hc).2 h'))

/-- The coefficients `1, u 0, u 1, …`. -/
def coef (u : ℕ → ℤ) : ℕ → ℤ
  | 0 => 1
  | n + 1 => u n

/-- The characterized subgroup `{x | u n • x → 0}` of the additive unit circle, as a set. -/
def charSet (u : ℕ → ℤ) : Set UnitAddCircle :=
  {x | Tendsto (fun n => u n • x) atTop (𝓝 0)}

/-- The bounded sequences in the circle tending to `0` form a closed set. -/
theorem isClosed_setOf_tendsto_zero :
    IsClosed {f : ℕ →ᵇ UnitAddCircle | Tendsto (⇑f) atTop (𝓝 0)} := by
  refine isClosed_of_closure_subset fun f hf => ?_
  refine Metric.tendsto_atTop.2 fun ε hε => ?_
  obtain ⟨g, hg, hfg⟩ := Metric.mem_closure_iff.1 hf (ε / 2) (half_pos hε)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 (show Tendsto (⇑g) atTop (𝓝 0) from hg) (ε / 2)
    (half_pos hε)
  refine ⟨N, fun n hn => ?_⟩
  calc dist (f n) 0 ≤ dist (f n) (g n) + dist (g n) 0 := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add_of_le_of_lt ((dist_coe_le_dist n).trans hfg.le) (hN n hn)
    _ = ε := add_halves ε

/-- The subgroup `S` of bounded sequences `f` with `f k = coef u k • f 0` and `f k → 0`. -/
def seqSubgroup (u : ℕ → ℤ) : AddSubgroup (ℕ →ᵇ UnitAddCircle) where
  carrier := {f | (∀ k, f k = coef u k • f 0) ∧ Tendsto (⇑f) atTop (𝓝 0)}
  zero_mem' := ⟨fun k => by simp, tendsto_const_nhds⟩
  add_mem' := fun {f g} hf hg => by
    refine ⟨fun k => ?_, ?_⟩
    · rw [FunLike.coe_add, Pi.add_apply, Pi.add_apply, hf.1 k, hg.1 k, smul_add]
    · change Tendsto (fun n => (f + g) n) atTop (𝓝 0)
      simpa using hf.2.add hg.2
  neg_mem' := fun {f} hf => by
    refine ⟨fun k => ?_, ?_⟩
    · rw [FunLike.coe_neg, Pi.neg_apply, Pi.neg_apply, hf.1 k, smul_neg]
    · change Tendsto (fun n => (-f) n) atTop (𝓝 0)
      simpa using hf.2.neg

/-- Membership in `S`. -/
theorem mem_seqSubgroup {u : ℕ → ℤ} {f : ℕ →ᵇ UnitAddCircle} :
    f ∈ seqSubgroup u ↔ (∀ k, f k = coef u k • f 0) ∧ Tendsto (⇑f) atTop (𝓝 0) :=
  Iff.rfl

/-- The subgroup `S` is closed. -/
theorem isClosed_seqSubgroup (u : ℕ → ℤ) :
    IsClosed (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)) := by
  have h : (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)) =
      (⋂ k, {f : ℕ →ᵇ UnitAddCircle | f k = coef u k • f 0}) ∩ {f | Tendsto (⇑f) atTop (𝓝 0)} := by
    ext f; simp [mem_seqSubgroup]
  rw [h]
  exact (isClosed_iInter fun k => isClosed_eq (continuous_eval_const k)
    ((continuous_zsmul (coef u k)).comp (continuous_eval_const 0))).inter
    isClosed_setOf_tendsto_zero

/-- The sequence of multiples `(coef u k • x)_k` as a bounded sequence. -/
noncomputable def emb (u : ℕ → ℤ) (x : UnitAddCircle) : ℕ →ᵇ UnitAddCircle :=
  mkOfDiscrete (fun k => coef u k • x) 1 fun a b => by
    have ha := AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := coef u a • x) one_ne_zero
    have hb := AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := coef u b • x) one_ne_zero
    rw [dist_eq_norm]
    refine (norm_sub_le _ _).trans ?_
    norm_num at ha hb
    linarith

/-- The coordinates of `emb u x`. -/
@[simp]
theorem emb_apply (u : ℕ → ℤ) (x : UnitAddCircle) (k : ℕ) : emb u x k = coef u k • x :=
  rfl

/-- A point of the characterized subgroup gives an element of `S`. -/
theorem emb_mem {u : ℕ → ℤ} {x : UnitAddCircle} (hx : x ∈ charSet u) :
    emb u x ∈ seqSubgroup u :=
  ⟨fun k => by simp [coef], (tendsto_add_atTop_iff_nat 1).1 hx⟩

/-- The base coordinate of an element of `S` lies in the characterized subgroup. -/
theorem apply_zero_mem {u : ℕ → ℤ} {f : ℕ →ᵇ UnitAddCircle} (hf : f ∈ seqSubgroup u) :
    f 0 ∈ charSet u := by
  have h := (tendsto_add_atTop_iff_nat 1).2 hf.2
  refine h.congr fun n => ?_
  exact hf.1 (n + 1)

/-- The characterized subgroup is the image of `S` under the base coordinate. -/
theorem charSet_subset_image (u : ℕ → ℤ) :
    charSet u ⊆ (fun f : ℕ →ᵇ UnitAddCircle => f 0) '' (seqSubgroup u : Set _) :=
  fun x hx => ⟨emb u x, emb_mem hx, by simp [coef]⟩

/-- If `S` is uncountable, it has nonzero elements of arbitrarily small norm. -/
theorem exists_small_ne_zero {u : ℕ → ℤ}
    (hS : ¬ (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)).Countable) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ z ∈ seqSubgroup u, z ≠ 0 ∧ ‖z‖ < ρ := by
  by_contra! h
  apply hS
  have hcov : (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)) ⊆
      ⋃ m : ℕ, {f | f ∈ seqSubgroup u ∧ ∀ k, m ≤ k → ‖f k‖ < ρ / 3} := by
    intro f hf
    obtain ⟨m, hm⟩ := Metric.tendsto_atTop.1 (mem_seqSubgroup.1 hf).2 (ρ / 3) (by positivity)
    exact mem_iUnion.2 ⟨m, hf, fun k hk => by simpa using hm k hk⟩
  refine (countable_iUnion fun m => ?_).mono hcov
  let φ : (ℕ →ᵇ UnitAddCircle) → (Fin m → UnitAddCircle) := fun f i => f i
  refine Set.PairwiseDisjoint.countable_of_isOpen (s := fun f => Metric.ball (φ f) (ρ / 3)) ?_
    (fun _ _ => Metric.isOpen_ball) (fun f _ => ⟨φ f, Metric.mem_ball_self (by positivity)⟩)
  intro f hf g hg hfg
  apply Metric.ball_disjoint_ball
  have hρfg := h (f - g) (sub_mem hf.1 hg.1) (sub_ne_zero.2 hfg)
  obtain ⟨k, hk⟩ := exists_lt_norm_apply (f := f - g) (c := 2 * ρ / 3) (by positivity)
    (by linarith)
  rw [FunLike.coe_sub, Pi.sub_apply] at hk
  have hkm : k < m := by
    by_contra! hkm
    have := norm_sub_le (f k) (g k)
    have := hf.2 k hkm
    have := hg.2 k hkm
    linarith
  calc ρ / 3 + ρ / 3 ≤ ‖f k - g k‖ := by linarith
    _ = dist (φ f ⟨k, hkm⟩) (φ g ⟨k, hkm⟩) := by simp [φ, dist_eq_norm]
    _ ≤ dist (φ f) (φ g) := dist_le_pi_dist _ _ _

/-- Baire step: if the characterized subgroup is a countable union of closed sets `F m`, then
for some `m`, `p ∈ S` and `r > 0`, every `g ∈ S` of norm `< r` has `p 0 + g 0 ∈ F m`. -/
theorem exists_ball_subset {u : ℕ → ℤ} {F : ℕ → Set UnitAddCircle} (hF : ∀ m, IsClosed (F m))
    (hH : charSet u = ⋃ m, F m) :
    ∃ m, ∃ p ∈ seqSubgroup u, ∃ r > 0, ∀ g ∈ seqSubgroup u, ‖g‖ < r → p 0 + g 0 ∈ F m := by
  have : CompleteSpace (seqSubgroup u) := (isClosed_seqSubgroup u).completeSpace_coe
  let G : ℕ → Set (seqSubgroup u) := fun m => {f | (f : ℕ →ᵇ UnitAddCircle) 0 ∈ F m}
  have hG : ∀ m, IsClosed (G m) := fun m =>
    (hF m).preimage ((continuous_eval_const 0).comp continuous_subtypeVal)
  have hU : ⋃ m, G m = univ := by
    refine eq_univ_of_forall fun f => ?_
    have : (f : ℕ →ᵇ UnitAddCircle) 0 ∈ ⋃ m, F m := hH ▸ apply_zero_mem f.property
    simpa [G] using this
  obtain ⟨m, p, hp⟩ := nonempty_interior_of_iUnion_of_closed hG hU
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 isOpen_interior p hp
  refine ⟨m, p, p.property, r, hr, fun g hg hgr => ?_⟩
  have hmem : (⟨p + g, add_mem p.property hg⟩ : seqSubgroup u) ∈ G m := by
    refine interior_subset (hball ?_)
    rw [Metric.mem_ball, Subtype.dist_eq]
    simpa [dist_eq_norm] using hgr
  simpa [G] using hmem

end TopologyByExample.CharacterizedFSigma

end

end _Consolidated_008

-- Source: TbeOp3308/Coding.lean
section _Consolidated_009

/-!
# Coding matrices with finite rows into a characterized subgroup of the circle

Put `t k = k (k + 3)` and `u k = 2 ^ t k`, so that `u 0 = 1`, `u` is strictly increasing and
`u k ∣ u (k + 1)`. A `0`–`1` matrix `x : ℕ → Bool` (entry `x k` in row `(Nat.unpair k).1`) is
sent to the real number `code x = ∑ k, [x k] 2 ^ (-(t k + i k + 2))`, where `i k` is the row of
`k`, and then to the point `toCircle x = exp (2 π i · code x)` of the circle. The map is
continuous.

For each `k`, the number `u k · code x` is an integer plus `frac x k`, where
`frac x k = [x k] 2 ^ (-(i k + 2)) + ε` with `0 ≤ ε ≤ 2 ^ (-(k + 3))`. Hence
`toCircle x ^ u k = exp (2 π i · frac x k)` with `frac x k ∈ [0, 3/8]`, and this tends to `1`
exactly when every row of `x` is finite: `toCircle` pulls the characterized subgroup
`{z | z ^ u k → 1}` back to the set of matrices with finite rows.

The argument (coding the set of `0`–`1` matrices with finite rows into the circle, plus a
Baire-category proof that this set is not `G_{δσ}`) was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.FiniteRowsCoding

/-- The exponent `t k = k (k + 3)`. -/
def texp (k : ℕ) : ℕ := k * (k + 3)

/-- The arithmetic sequence `u k = 2 ^ (k (k + 3))`. -/
def useq (k : ℕ) : ℕ := 2 ^ texp k

/-- The exponent `t k = k (k + 3)` is strictly increasing. -/
theorem texp_strictMono : StrictMono texp := fun a b h => by
  unfold texp
  exact Nat.mul_lt_mul'' h (by omega)

/-- The sequence `u` is strictly increasing. -/
theorem useq_strictMono : StrictMono useq := fun _ _ h =>
  Nat.pow_lt_pow_right (by norm_num) (texp_strictMono h)

/-- Every term of `u` is positive. -/
theorem useq_pos (k : ℕ) : 0 < useq k := by
  unfold useq
  positivity

/-- Each term of `u` divides the next. -/
theorem useq_dvd_succ (k : ℕ) : useq k ∣ useq (k + 1) :=
  pow_dvd_pow 2 (texp_strictMono (Nat.lt_succ_self k)).le

/-- The `k`-th term of `code x`. -/
noncomputable def coef (x : ℕ → Bool) (m : ℕ) : ℝ :=
  if x m then (2⁻¹ : ℝ) ^ (texp m + (Nat.unpair m).1 + 2) else 0

/-- The real number coding the matrix `x`. -/
noncomputable def code (x : ℕ → Bool) : ℝ := ∑' m, coef x m

/-- The point of the circle coding the matrix `x`. -/
noncomputable def toCircle (x : ℕ → Bool) : Circle := Circle.exp (2 * π * code x)

/-- The error term: the part of `u k · code x` coming from the entries after `k`. -/
noncomputable def tailErr (x : ℕ → Bool) (k : ℕ) : ℝ :=
  ∑' j, (2 : ℝ) ^ texp k * coef x (j + (k + 1))

/-- The fractional part of `u k · code x`. -/
noncomputable def frac (x : ℕ → Bool) (k : ℕ) : ℝ :=
  (if x k then (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) else 0) + tailErr x k

/-- `2 ^ a · 2⁻¹ ^ (a + b) = 2⁻¹ ^ b`. -/
lemma two_pow_mul_inv_pow (a b : ℕ) : (2 : ℝ) ^ a * 2⁻¹ ^ (a + b) = 2⁻¹ ^ b := by
  rw [pow_add, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ two_ne_zero, one_pow, one_mul]

/-- The terms of `code x` are nonnegative. -/
lemma coef_nonneg (x : ℕ → Bool) (m : ℕ) : 0 ≤ coef x m := by
  unfold coef
  split_ifs <;> positivity

/-- The `m`-th term of `code x` is at most `2⁻¹ ^ m`. -/
lemma coef_le (x : ℕ → Bool) (m : ℕ) : coef x m ≤ 2⁻¹ ^ m := by
  have : m ≤ texp m := by
    unfold texp
    nlinarith
  unfold coef
  split_ifs
  · exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  · positivity

/-- The series defining `code x` is summable. -/
lemma summable_coef (x : ℕ → Bool) : Summable (coef x) :=
  Summable.of_nonneg_of_le (coef_nonneg x) (coef_le x)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num))

/-- The coding map into `ℝ` is continuous. -/
theorem continuous_code : Continuous code := by
  refine continuous_tsum (u := fun m => (2⁻¹ : ℝ) ^ m) (fun m => ?_)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)) (fun m x => ?_)
  · exact (continuous_of_discreteTopology (f := fun b : Bool =>
      if b then (2⁻¹ : ℝ) ^ (texp m + (Nat.unpair m).1 + 2) else 0)).comp (continuous_apply m)
  · rw [Real.norm_of_nonneg (coef_nonneg x m)]
    exact coef_le x m

/-- The coding map into the circle is continuous. -/
theorem continuous_toCircle : Continuous toCircle :=
  (map_continuous Circle.exp).comp (continuous_const.mul continuous_code)

/-- Bound on the terms of the error `tailErr x k`. -/
lemma tail_term_le (x : ℕ → Bool) (k j : ℕ) :
    (2 : ℝ) ^ texp k * coef x (j + (k + 1)) ≤ 2⁻¹ ^ (k + 4) * 2⁻¹ ^ j := by
  unfold coef
  split_ifs
  · have hle : texp k + (k + 4 + j) ≤ texp (j + (k + 1)) + (Nat.unpair (j + (k + 1))).1 + 2 := by
      unfold texp
      nlinarith
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hle
    rw [hd, add_assoc, two_pow_mul_inv_pow, ← pow_add]
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  · rw [mul_zero]
    positivity

/-- The error term is nonnegative. -/
lemma tailErr_nonneg (x : ℕ → Bool) (k : ℕ) : 0 ≤ tailErr x k :=
  tsum_nonneg fun j => mul_nonneg (by positivity) (coef_nonneg x _)

/-- The error term is at most `2⁻¹ ^ (k + 3)`. -/
lemma tailErr_le (x : ℕ → Bool) (k : ℕ) : tailErr x k ≤ 2⁻¹ ^ (k + 3) := by
  have hs : Summable fun j : ℕ => (2⁻¹ : ℝ) ^ (k + 4) * 2⁻¹ ^ j :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  calc tailErr x k ≤ ∑' j : ℕ, (2⁻¹ : ℝ) ^ (k + 4) * 2⁻¹ ^ j :=
        Summable.tsum_le_tsum (tail_term_le x k)
          (hs.of_nonneg_of_le (fun j => mul_nonneg (by positivity) (coef_nonneg x _))
            (tail_term_le x k)) hs
    _ = 2⁻¹ ^ (k + 3) := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num), pow_succ]
        norm_num
        ring

/-- The fractional part `frac x k` is nonnegative. -/
lemma frac_nonneg (x : ℕ → Bool) (k : ℕ) : 0 ≤ frac x k := by
  unfold frac
  have := tailErr_nonneg x k
  split_ifs <;> positivity

/-- Upper bound on `frac x k` by its main term plus `2⁻¹ ^ (k + 3)`. -/
lemma frac_le (x : ℕ → Bool) (k : ℕ) :
    frac x k ≤ (if x k then (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) else 0) + 2⁻¹ ^ (k + 3) :=
  add_le_add_right (tailErr_le x k) _

/-- The fractional part `frac x k` is at most `3 / 8`. -/
lemma frac_le_three_eighths (x : ℕ → Bool) (k : ℕ) : frac x k ≤ 3 / 8 := by
  refine (frac_le x k).trans ?_
  have h1 : (2⁻¹ : ℝ) ^ (k + 3) ≤ 2⁻¹ ^ 3 :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have h2 : (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) ≤ 2⁻¹ ^ 2 :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  split_ifs <;> norm_num at h1 h2 ⊢ <;> linarith

/-- If `x k = true`, then `frac x k ≥ 2⁻¹ ^ (i + 2)` where `i` is the row of `k`. -/
lemma le_frac (x : ℕ → Bool) (k : ℕ) (hk : x k = true) :
    (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) ≤ frac x k := by
  unfold frac
  simp only [hk, ↓reduceIte, le_add_iff_nonneg_right]
  exact tailErr_nonneg x k

/-- `u k · code x` is a natural number plus `frac x k`. -/
theorem exists_useq_mul_code (x : ℕ → Bool) (k : ℕ) :
    ∃ N : ℕ, (useq k : ℝ) * code x = N + frac x k := by
  have hhead : ∀ m ∈ Finset.range k, ∃ N : ℕ, (2 : ℝ) ^ texp k * coef x m = N := by
    intro m hm
    rw [Finset.mem_range] at hm
    unfold coef
    split_ifs
    · have hle : texp m + (Nat.unpair m).1 + 2 ≤ texp k := by
        have h1 : texp (m + 1) ≤ texp k := texp_strictMono.monotone hm
        have h2 := Nat.unpair_left_le m
        unfold texp at h1 ⊢
        nlinarith
      obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hle
      refine ⟨2 ^ d, ?_⟩
      rw [hd, pow_add, mul_assoc, mul_comm, mul_assoc, ← mul_pow, inv_mul_cancel₀ two_ne_zero,
        one_pow, mul_one]
      push_cast
      ring
    · exact ⟨0, by simp⟩
  choose! Nf hNf using hhead
  refine ⟨∑ m ∈ Finset.range k, Nf m, ?_⟩
  have hsplit := (summable_coef x).sum_add_tsum_nat_add (k + 1)
  rw [Finset.sum_range_succ] at hsplit
  rw [useq, code, ← hsplit, Nat.cast_pow, Nat.cast_ofNat, mul_add, mul_add, Finset.mul_sum,
    Finset.sum_congr rfl hNf, frac, tailErr, tsum_mul_left]
  push_cast
  have hk : (2 : ℝ) ^ texp k * coef x k =
      if x k then (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) else 0 := by
    unfold coef
    split_ifs
    · rw [add_assoc, two_pow_mul_inv_pow]
    · rw [mul_zero]
  rw [hk]
  ring

/-- `toCircle x ^ u k = exp (2 π i · frac x k)`. -/
theorem toCircle_pow_useq (x : ℕ → Bool) (k : ℕ) :
    toCircle x ^ useq k = Circle.exp (2 * π * frac x k) := by
  obtain ⟨N, hN⟩ := exists_useq_mul_code x k
  rw [toCircle, ← Circle.exp_natCast_mul]
  have : (useq k : ℝ) * (2 * π * code x) = ((N : ℤ) : ℝ) * (2 * π) + 2 * π * frac x k := by
    push_cast
    linear_combination (2 * π) * hN
  rw [this, Circle.exp_add, Circle.exp_int_mul_two_pi, one_mul]

/-- If every row of `x` is finite, then `frac x k → 0`. -/
lemma tendsto_frac (x : ℕ → Bool) (hx : x ∈ finiteRows) :
    Tendsto (frac x) atTop (𝓝 0) := by
  have hg : Tendsto (fun k => if x k then (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) else 0) atTop
      (𝓝 0) := by
    refine tendsto_order.2 ⟨fun a ha => Eventually.of_forall fun k => ?_, fun ε hε => ?_⟩
    · exact lt_of_lt_of_le ha (by split_ifs <;> positivity)
    obtain ⟨I, hI⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (2⁻¹ : ℝ) < 1)
    have hF : {k | x k = true ∧ (Nat.unpair k).1 < I}.Finite := by
      refine ((finite_lt_nat I).biUnion fun i _ => hx i).subset ?_
      rintro k ⟨hk, hkI⟩
      exact mem_biUnion hkI ⟨rfl, hk⟩
    filter_upwards [Nat.cofinite_eq_atTop ▸ hF.eventually_cofinite_notMem] with k hk
    split_ifs with hxk
    · have hle : I ≤ (Nat.unpair k).1 + 2 := by
        by_contra h
        exact hk ⟨hxk, by omega⟩
      exact lt_of_le_of_lt (pow_le_pow_of_le_one (by norm_num) (by norm_num) hle) hI
    · exact hε
  have hh : Tendsto (fun k : ℕ => (2⁻¹ : ℝ) ^ (k + 3)) atTop (𝓝 0) :=
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
      (tendsto_add_atTop_nat 3)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds (by simpa using hg.add hh)
    (frac_nonneg x) (frac_le x)

/-- **Lemma B.** The point `toCircle x` lies in the characterized subgroup of `u` exactly when
every row of `x` is finite. -/
theorem tendsto_toCircle_pow_iff (x : ℕ → Bool) :
    Tendsto (fun k => toCircle x ^ useq k) atTop (𝓝 1) ↔ x ∈ finiteRows := by
  simp_rw [toCircle_pow_useq]
  constructor
  · intro h i
    by_contra hi
    have hre : Tendsto (fun k => Real.cos (2 * π * frac x k)) atTop (𝓝 1) := by
      have hcont : Continuous fun z : Circle => (z : ℂ).re :=
        Complex.continuous_re.comp continuous_subtypeVal
      have := (hcont.tendsto 1).comp h
      simp only [Function.comp_def, Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Circle.coe_one,
        Complex.one_re] at this
      exact this
    set c : ℝ := (2⁻¹ : ℝ) ^ (i + 2)
    have hc0 : 0 < c := by positivity
    have hc : c ≤ 1 / 4 := by
      have : c ≤ 2⁻¹ ^ 2 := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      norm_num at this
      exact this
    have hcos : Real.cos (2 * π * c) < 1 := by
      have := Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl (by nlinarith [Real.pi_pos])
        (by positivity : (0 : ℝ) < 2 * π * c)
      rwa [Real.cos_zero] at this
    have hfreq : ∃ᶠ k in atTop, (Nat.unpair k).1 = i ∧ x k = true :=
      Nat.frequently_atTop_iff_infinite.2 hi
    obtain ⟨k, ⟨hki, hxk⟩, hk⟩ :=
      (hfreq.and_eventually (hre.eventually (lt_mem_nhds hcos))).exists
    have hle : c ≤ frac x k := by
      have := le_frac x k hxk
      rwa [hki] at this
    have hf := frac_le_three_eighths x k
    have := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos])
      (by nlinarith [Real.pi_pos] : 2 * π * c ≤ 2 * π * frac x k)
    linarith
  · intro hx
    have h0 := (tendsto_frac x hx).const_mul (2 * π)
    rw [mul_zero] at h0
    have := ((map_continuous Circle.exp).tendsto 0).comp h0
    rwa [Circle.exp_zero] at this

end TopologyByExample.FiniteRowsCoding

end

end _Consolidated_009

-- Source: TbeOp3709/Corkscrew.lean
section _Consolidated_010

/-!
# The corkscrew step of the Bardyla–Osipov construction

Let `Y` be a space with two disjoint closed sets `H` and `K`, and let `X₀` be the double Jones
space `DoubleJones.Space d` built from them: integer-indexed copies of `Y`, glued alternately
along `H` and along `K`, with two ideal ends `neg` and `pos`. This file proves two facts about
it, used in the construction of S. Bardyla and A. Osipov, *On regular κ-bounded spaces admitting
only constant continuous mappings into T₁ spaces of pseudo-character ≤ κ* (arXiv:1912.10423,
preprint), in the case `κ = ω`, where their space `R/∼` plays the role of `X₀`:

* `omegaBounded_space`: if `Y` is `ω`-bounded, so is `X₀`;
* `apply_neg_eq_apply_pos`: suppose there are filters `FT ≤ 𝓟 H`, `FK ≤ 𝓟 K` such that every
  continuous map from `Y` to a `T₁` space `R` is eventually equal, along both filters, to one
  and the same value. Then every continuous map `X₀ → R` takes the same value at the two ends.

The second statement is the abstract form of the argument of the paper (where `Y` is a
Tychonoff-type plank and the filters are the tails of its two edges); phrasing it through
filters and through the library's double Jones construction is the agents' own arrangement of
the proof, which is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.DoubleJones

namespace TopologyByExample.BardylaOsipov

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-- On the gluing set `H`, the levels `2k` and `2k+1` are identified. -/
theorem chart_two_mul_eq_of_mem_H (k : ℤ) {p : Y} (hp : p ∈ d.H) :
    d.chart (2 * k) p = d.chart (2 * k + 1) p := by
  simp only [Data.chart, Data.slot, hp, ↓reduceIte]
  congr 1
  omega

/-- On the gluing set `K`, the levels `2k-1` and `2k` are identified. -/
theorem chart_two_mul_sub_one_eq_of_mem_K (k : ℤ) {p : Y} (hp : p ∈ d.K) :
    d.chart (2 * k - 1) p = d.chart (2 * k) p := by
  have hH : p ∉ d.H := fun h ↦ disjoint_left.mp d.disjoint h hp
  simp only [Data.chart, Data.slot, hH, hp, ↓reduceIte]
  congr 1
  omega

/-- A point of a level is never one of the two ends. -/
theorem chart_ne_neg (n : ℤ) (p : Y) : d.chart n p ≠ Space.neg := by
  simp [Data.chart]

/-- A point of a level is never one of the two ends. -/
theorem chart_ne_pos (n : ℤ) (p : Y) : d.chart n p ≠ Space.pos := by
  simp [Data.chart]

/-- The set made of the two ends and, on each level `n`, of a compact set `C n`, is compact
in the two-ended sum. -/
theorem isCompact_ends_union (C : ℤ → Set Y) (hC : ∀ n, IsCompact (C n)) :
    IsCompact {p : Raw Y | match p with
      | .neg => True
      | .pos => True
      | .layer n y => y ∈ C n} := by
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (show (Raw.neg : Raw Y) ∈ _ from trivial))
  obtain ⟨i₁, hi₁⟩ := mem_iUnion.mp (hcov (show (Raw.pos : Raw Y) ∈ _ from trivial))
  obtain ⟨N, hN⟩ := (Raw.isOpen_iff.mp (hU i₀)).2.1 hi₀
  obtain ⟨M, hM⟩ := (Raw.isOpen_iff.mp (hU i₁)).2.2 hi₁
  have hsub (n : ℤ) : Raw.layer n '' C n ⊆ ⋃ i, U i := by
    rintro _ ⟨y, hy, rfl⟩
    exact hcov (show Raw.layer n y ∈ _ from hy)
  choose t ht using fun n ↦ ((hC n).image (Raw.continuous_layer n)).elim_finite_subcover U hU
    (hsub n)
  classical
  refine ⟨{i₀, i₁} ∪ (Finset.Ioo N M).biUnion t, ?_⟩
  rintro (_ | _ | ⟨n, y⟩) hp
  · exact mem_iUnion₂.mpr ⟨i₀, by simp, hi₀⟩
  · exact mem_iUnion₂.mpr ⟨i₁, by simp, hi₁⟩
  · by_cases h1 : n ≤ N
    · exact mem_iUnion₂.mpr ⟨i₀, by simp, hN n h1 y⟩
    by_cases h2 : M ≤ n
    · exact mem_iUnion₂.mpr ⟨i₁, by simp, hM n h2 y⟩
    obtain ⟨i, hi, hiU⟩ := mem_iUnion₂.mp (ht n ⟨y, hp, rfl⟩)
    refine mem_iUnion₂.mpr ⟨i, ?_, hiU⟩
    exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨n, Finset.mem_Ioo.mpr ⟨by omega, by omega⟩, hi⟩)

/-- The double Jones space over an `ω`-bounded space is `ω`-bounded. -/
theorem omegaBounded_space (hY : OmegaBounded Y) : OmegaBounded (Space d) := by
  intro S hS
  set S' : Set (Raw Y) := d.quotient ⁻¹' S with hS'
  have hS'c : S'.Countable := by
    rw [hS', ← biUnion_preimage_singleton]
    exact hS.biUnion fun x _ ↦ (d.finite_fibre x).countable
  have hinj (n : ℤ) : Function.Injective (Raw.layer (Y := Y) n) :=
    fun _ _ h ↦ (Raw.layer.inj h).2
  set C : ℤ → Set Y := fun n ↦ closure (Raw.layer n ⁻¹' S') with hC
  set Q : Set (Raw Y) := {p | match p with
    | .neg => True
    | .pos => True
    | .layer n y => y ∈ C n} with hQ
  have hQc : IsCompact Q :=
    isCompact_ends_union C fun n ↦ hY _ (hS'c.preimage (hinj n))
  have hQcl : IsClosed Q := by
    refine Raw.isClosed_iff.mpr ⟨fun n ↦ isClosed_closure, fun h ↦ (h trivial).elim,
      fun h ↦ (h trivial).elim⟩
  have hSQ : S ⊆ d.quotient '' Q := by
    intro x hx
    obtain ⟨z, rfl⟩ := d.surjective_quotient x
    refine ⟨z, ?_, rfl⟩
    rcases z with _ | _ | ⟨n, y⟩
    · trivial
    · trivial
    · exact subset_closure (show Raw.layer n y ∈ S' from hx)
  have hcl : closure S ⊆ d.quotient '' Q :=
    closure_minimal hSQ (d.isClosedMap Q hQcl)
  exact (hQc.image d.isQuotientMap.continuous).of_isClosed_subset isClosed_closure hcl

/-- **Both ends are identified by continuous maps.** If every continuous map from `Y` to a `T₁`
space `R` is eventually constant, with one common value, along a filter on `H` and along a
filter on `K`, then every continuous map from the double Jones space to `R` agrees at the two
ends. -/
theorem apply_neg_eq_apply_pos {R : Type*} [TopologicalSpace R] [T1Space R]
    (FT FK : Filter Y) [FT.NeBot] [FK.NeBot] (hT : FT ≤ 𝓟 d.H) (hK : FK ≤ 𝓟 d.K)
    (hedge : ∀ g : Y → R, Continuous g →
      ∃ y, (∀ᶠ p in FT, g p = y) ∧ (∀ᶠ p in FK, g p = y))
    (g : Space d → R) (hg : Continuous g) :
    g .neg = g .pos := by
  choose y hyT hyK using fun n ↦ hedge (g ∘ d.chart n) (hg.comp (d.continuous_chart n))
  have hTH : ∀ᶠ p in FT, p ∈ d.H := le_principal_iff.mp hT
  have hKK : ∀ᶠ p in FK, p ∈ d.K := le_principal_iff.mp hK
  have step (n : ℤ) : y n = y (n + 1) := by
    obtain ⟨k, rfl | rfl⟩ : ∃ k, n = 2 * k ∨ n = 2 * k + 1 := ⟨n / 2, by omega⟩
    · obtain ⟨p, hp, h1, h2⟩ := (hTH.and ((hyT (2 * k)).and (hyT (2 * k + 1)))).exists
      have h := congrArg g (chart_two_mul_eq_of_mem_H d k hp)
      exact h1.symm.trans (h.trans h2)
    · obtain ⟨p, hp, h1, h2⟩ := (hKK.and ((hyK (2 * k + 1)).and (hyK (2 * (k + 1))))).exists
      have h := congrArg g (chart_two_mul_sub_one_eq_of_mem_K d (k + 1) hp)
      rw [show 2 * (k + 1) - 1 = 2 * k + 1 by omega] at h
      rw [show 2 * k + 1 + 1 = 2 * (k + 1) by omega]
      exact h1.symm.trans (h.trans h2)
  have hall (n : ℤ) : y n = y 0 := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ i ih => exact (step i).symm.trans ih
    | pred i ih => exact (step (-(i : ℤ) - 1)).trans (by simpa using ih)
  choose q hq using fun n ↦ (hyT n).exists
  have hval (n : ℤ) : g (d.chart n (q n)) = y 0 := (hq n).trans (hall n)
  have hclosed : IsClosed (g ⁻¹' {y 0}) := isClosed_singleton.preimage hg
  have hneg : g .neg = y 0 :=
    hclosed.mem_of_tendsto (d.tendsto_neg q) (Eventually.of_forall hval)
  have hpos : g .pos = y 0 :=
    hclosed.mem_of_tendsto (d.tendsto_pos q) (Eventually.of_forall hval)
  exact hneg.trans hpos.symm

end TopologyByExample.BardylaOsipov

end

end _Consolidated_010
