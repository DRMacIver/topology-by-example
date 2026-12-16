/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Topology.Algebra.Module.FiniteDimension
import TopologyByExample.Cardinals.SpacesCore
import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Theorems.Consolidated.Sapirovskii
import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DeLaVega.ClosingOff
public import TopologyByExample.Theorems.GridProperties

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer001`

DAG-level domain-clustered bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DiscreteSelection/PerfectTree.lean
section _Consolidated_001

/-!
# A non-scattered compact Hausdorff space maps onto the square

Inside a nonempty perfect set, split each closed perfect piece into two disjoint nonempty
perfect subsets. The closed sets collecting each bit at each depth form a countable dyadic
system. The dyadic mapping theorem yields a continuous map onto the Hilbert cube.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.DiscreteSelection

/-- The classical square-image characterization, in the direction needed for the game. -/
theorem exists_square_of_not_scattered {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hX : ¬ScatteredSpace X) :
    ∃ p : X → unitInterval × unitInterval, Continuous p ∧ Surjective p := by
  classical
  rw [scatteredSpace_iff] at hX
  push Not at hX
  obtain ⟨S, hS, hne⟩ := hX
  let Cell := {s : Set X // Perfect s ∧ s.Nonempty}
  let root : Cell := ⟨closure S, hS.perfect_closure, hne.mono subset_closure⟩
  have branch (s : Cell) : ∃ l r : Cell,
      l.val ⊆ s.val ∧ r.val ⊆ s.val ∧ Disjoint l.val r.val := by
    obtain ⟨l, r, ⟨hl, hln, hls⟩, ⟨hr, hrn, hrs⟩, hd⟩ := s.property.1.splitting s.property.2
    exact ⟨⟨l, hl, hln⟩, ⟨r, hr, hrn⟩, hls, hrs, hd⟩
  choose L R hL hR hd using branch
  let child (s : Cell) (b : Bool) := if b then R s else L s
  let A : ℕ → Cell → Bool → Set X := Nat.rec (fun s b ↦ (child s b).val)
    (fun _ prev s b ↦ prev (L s) b ∪ prev (R s) b)
  have closed (n : ℕ) (s : Cell) (b : Bool) : IsClosed (A n s b) := by
    induction n generalizing s with
    | zero => exact (child s b).property.1.isClosed
    | succ n ih => exact (ih (L s)).union (ih (R s))
  have sub (n : ℕ) (s : Cell) (b : Bool) : A n s b ⊆ s.val := by
    induction n generalizing s with
    | zero => cases b <;> first | exact hL s | exact hR s
    | succ n ih => exact union_subset ((ih _).trans (hL s)) ((ih _).trans (hR s))
  have dis (n : ℕ) (s : Cell) : Disjoint (A n s false) (A n s true) := by
    induction n generalizing s with
    | zero => exact hd s
    | succ n ih =>
      refine disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨ih _, ?_⟩,
        disjoint_union_right.mpr ⟨?_, ih _⟩⟩
      · exact (hd s).mono (sub _ _ _) (sub _ _ _)
      · exact (hd s).symm.mono (sub _ _ _) (sub _ _ _)
  have realize (b : ℕ → Bool) : ∃ x, ∀ n, x ∈ A n root (b n) := by
    let p : ℕ → Cell := Nat.rec root (fun n s ↦ child s (b n))
    have dec (n : ℕ) : (p (n + 1)).val ⊆ (p n).val := by
      cases hb : b n
      · simpa [p, child, hb] using hL (p n)
      · simpa [p, child, hb] using hR (p n)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ (p n).val) dec (fun n ↦ (p n).property.2) (p 0).property.1.isClosed.isCompact
      (fun n ↦ (p n).property.1.isClosed)
    have aux (k n : ℕ) : x ∈ A k (p n) (b (n + k)) := by
      induction k generalizing n with
      | zero => exact mem_iInter.mp hx (n + 1)
      | succ k ih =>
        have hh := ih (n + 1)
        rw [show n + 1 + k = n + (k + 1) by omega] at hh
        cases hb : b n
        · exact Or.inl (by simpa [p, child, hb] using hh)
        · exact Or.inr (by simpa [p, child, hb] using hh)
    exact ⟨x, fun n ↦ by simpa [p] using aux n 0⟩
  have system : Sapirovskii.IsDyadicSystem (fun n ↦ A n root false) (fun n ↦ A n root true) := by
    refine ⟨fun n ↦ closed _ _ _, fun n ↦ closed _ _ _, fun n ↦ dis _ _, fun F G h ↦ ?_⟩
    obtain ⟨x, hx⟩ := realize (fun n ↦ decide (n ∈ G))
    refine ⟨x, mem_iInter₂.mpr (fun n hn ↦ ?_), mem_iInter₂.mpr (fun n hn ↦ ?_)⟩
    · simpa [Finset.disjoint_left.mp h hn] using hx n
    · simpa [hn] using hx n
  obtain ⟨g, hg, hs⟩ := system.exists_continuous_surjective_cube
  refine ⟨fun x ↦ (g x 0, g x 1),
    ((continuous_apply 0).comp hg).prodMk ((continuous_apply 1).comp hg), fun ⟨a, b⟩ ↦ ?_⟩
  obtain ⟨x, hx⟩ := hs (fun i ↦ if i = 0 then a else b)
  exact ⟨x, by simp [hx]⟩

end TopologyByExample.OpenProblems.Solutions.DiscreteSelection

end

end _Consolidated_001

-- Source: MichaelSelection/WeakDualCCC.lean
section _Consolidated_002

/-!
# The weak-star dual satisfies the countable chain condition

Evaluation on a Hamel basis embeds the continuous dual with its weak-star topology into
a product of real lines. Every evaluation on the space is a finite linear combination of
basis evaluations. The embedded dual is dense because every linear functional on the span
of finitely many basis vectors is continuous there and extends by Hahn–Banach.

A product of closed real intervals is a continuous image of a Cantor cube and hence
satisfies the countable chain condition. A product of real lines embeds densely in such
an interval product, so it too satisfies the countable chain condition.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section
open Topology TopologicalSpace Set Function Cardinal Module
namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection
private abbrev CCC (X : Type) [TopologicalSpace X] :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem dense_inducing_ccc {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (he : IsInducing f) (hd : DenseRange f) (hY : CCC Y) : CCC X := by
  classical
  intro S hS hp
  choose U ho hU using fun s : S => he.isOpen_iff.mp (hS _ s.property).1
  have hu (s : S) : (U s).Nonempty := by
    obtain ⟨x, hx⟩ := (hS s s.property).2
    exact ⟨f x, show x ∈ f ⁻¹' U s from hU s ▸ hx⟩
  have hdis : (range U).PairwiseDisjoint id := by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne
    apply Set.disjoint_left.mpr
    intro x hs ht
    obtain ⟨z, hz⟩ := hd.exists_mem_open ((ho s).inter (ho t)) ⟨x, hs, ht⟩
    have hst : s.val ≠ t.val := fun h => hne (congrArg U (Subtype.ext h))
    exact Set.disjoint_left.mp (hp s.property t.property hst)
      (hU s ▸ (show z ∈ f ⁻¹' U s from hz.1))
      (hU t ▸ (show z ∈ f ⁻¹' U t from hz.2))
  have hc := hY (range U) (fun _ ⟨s, h⟩ => h ▸ ⟨ho s, hu s⟩) hdis
  have hinj : Injective U := fun s t h =>
    Subtype.ext ((hU s).symm.trans ((congrArg _ h).trans (hU t)))
  let := hc.to_subtype
  have hrf : Injective (rangeFactorization U) := fun _ _ h => hinj (congrArg Subtype.val h)
  exact countable_coe_iff.mp hrf.countable

private abbrev J := Icc (-1 : ℝ) 1
private theorem real_power_ccc (ι : Type) : CCC (ι → ℝ) := by
  classical
  let J₀ := Ioo (-1 : ℝ) 1
  have hi : J₀ ⊆ J := Ioo_subset_Icc_self
  let e := (orderIsoIooNegOneOne ℝ).toHomeomorph
  let j : ℝ → J := inclusion hi ∘ e
  have hem : IsEmbedding j := (IsEmbedding.inclusion hi).comp e.isEmbedding
  have hdense : DenseRange (inclusion hi) :=
    (denseRange_inclusion_iff hi).mpr (by rw [closure_Ioo (by norm_num)])
  have hdr : DenseRange j :=
    hdense.comp e.surjective.denseRange (IsEmbedding.inclusion hi).continuous
  apply dense_inducing_ccc (IsInducing.piMap (fun _ : ι => hem.isInducing))
    (DenseRange.piMap (fun _ : ι => hdr))
  let : Nonempty J := ⟨⟨0, by norm_num [J]⟩⟩
  obtain ⟨g, hg, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace J
  let κ := #(ι × ℕ)
  let eqv : κ.out ≃ ι × ℕ := Cardinal.outMkEquiv
  let F : Cardinals.CantorCube κ → (ι → J) := fun z i => g fun n => z (eqv.symm (i, n))
  apply ccc_of_continuous_surjective (f := F)
    (continuous_pi fun i => hg.comp (continuous_pi fun n => continuous_apply (eqv.symm (i, n))))
  · intro f
    choose c hc using fun i : ι => hs (f i)
    exact ⟨fun k => c (eqv k).1 (eqv k).2, funext fun i => by simpa [F] using hc i⟩
  · exact Cardinals.cellularity_eq_aleph0_iff.mp (Cardinals.CantorCube.cellularity_eq κ)

private theorem basis_inducing {B ι : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]
    (b : Basis ι ℝ B) : IsInducing (fun u : WeakDual ℝ B => fun i => u (b i)) := by
  let g (z : ι → ℝ) (x : B) := (b.constr ℝ z) x
  have hg : Continuous g := continuous_pi fun x => by
    simp only [g, Basis.constr_apply, Finsupp.sum]
    exact continuous_finsetSum _ fun i _ =>
      (show Continuous (fun z : ι → ℝ => (b.repr x) i) from continuous_const).mul
        (continuous_apply i)
  apply IsInducing.of_comp (continuous_pi fun i => WeakDual.continuous_eval continuous_id (b i)) hg
  have hk (u : WeakDual ℝ B) : (b.constr ℝ (fun i => u (b i))) = u.toStrongDual.toLinearMap := by
    apply b.ext
    intro i
    simp
  have he : g ∘ (fun u : WeakDual ℝ B => fun i => u (b i)) = fun u x => u x :=
    funext fun u => funext fun x => DFunLike.congr_fun (hk u) x
  change IsInducing (g ∘ fun (u : WeakDual ℝ B) i => u (b i))
  rw [he]
  exact LinearMap.IsWeak.isInducing (WeakDual.pairing ℝ B)

private theorem basis_dense {B ι : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]
    (b : Basis ι ℝ B) : DenseRange (fun u : WeakDual ℝ B => fun i => u (b i)) := by
  classical
  intro z
  apply mem_closure_iff.mpr
  intro U hU hz
  obtain ⟨s, v, hv, hsub⟩ := isOpen_pi_iff.mp hU z hz
  let P := Submodule.span ℝ (b '' (s : Set ι))
  let : Module.Finite ℝ P := Module.Finite.span_of_finite ℝ (s.finite_toSet.image b)
  let l := (b.constr ℝ z).comp P.subtype
  let u : StrongDual ℝ P := ⟨l, l.continuous_of_finiteDimensional⟩
  obtain ⟨w, hw, _⟩ := exists_extension_norm_eq P u
  refine ⟨_, hsub (fun i hi => ?_), ⟨StrongDual.toWeakDual w, rfl⟩⟩
  have hip : b i ∈ P := Submodule.subset_span (mem_image_of_mem _ hi)
  have hiw := hw ⟨b i, hip⟩
  change w (b i) = (b.constr ℝ z) (b i) at hiw
  change w (b i) ∈ v i
  rw [hiw, b.constr_basis]
  exact (hv i hi).2

/-- The weak-star dual of a real normed space has the countable chain condition. -/
theorem weakDual_ccc {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B] :
    ∀ S : Set (Set (WeakDual ℝ B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  dense_inducing_ccc (basis_inducing (Basis.ofVectorSpace ℝ B))
    (basis_dense (Basis.ofVectorSpace ℝ B)) (real_power_ccc _)
end TopologyByExample.OpenProblems.Solutions.MichaelSelection

end
end

end _Consolidated_002

-- Source: TbeOp0080/ClosingOff.lean
section _Consolidated_003

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DeLaVega.ClosingOff`
-/

end _Consolidated_003
