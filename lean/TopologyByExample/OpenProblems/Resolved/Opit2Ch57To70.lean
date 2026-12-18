/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, Evgenii Pavlov
-/
module

import Mathlib.Analysis.Complex.Tietze
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.LocalAtTarget
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
public import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Theorems.Consolidated.Bula
public import TopologyByExample.Theorems.Consolidated.GeneralLayer021
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch57To70`

Consolidated from 27 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DimWeakStep.lean
section _Consolidated_001

/-!
# Stability of weak m-C

Three members of a finite disjoint closed system allow one to reduce its cardinality by one.
Merge two closed sets and add the boundary of a neighborhood separating them to a third set.
Every disjoint open expansion of the resulting system lifts to a disjoint expansion with the
same union, by splitting the neighborhood of the merged set along this boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.CoverTests

open Opit2Ch57To70

variable {X : Type} [TopologicalSpace X]

/-- A disjoint open expansion of a family of sets. -/
def Expands (Φ : Set (Set X)) (O : Set X → Set X) : Prop :=
  (∀ F ∈ Φ, IsOpen (O F) ∧ F ⊆ O F) ∧ Φ.PairwiseDisjoint O

private theorem shorten_closed_row [NormalSpace X] {m : ℕ} (hm : 2 ≤ m)
    (Φ : Set (Set X)) (hc : ∀ F ∈ Φ, IsClosed F) (hd : Φ.PairwiseDisjoint id)
    (hf : Φ.Finite) (hn : Φ.ncard ≤ m + 1) :
    ∃ Ψ : Set (Set X), (∀ F ∈ Ψ, IsClosed F) ∧ Ψ.PairwiseDisjoint id ∧ Ψ.Finite ∧
      Ψ.ncard ≤ m ∧ (Φ.Nonempty ↔ Ψ.Nonempty) ∧
      ∀ O, Expands Ψ O → ∃ V, Expands Φ V ∧ (⋃ F ∈ Φ, V F) = ⋃ F ∈ Ψ, O F := by
  classical
  by_cases hsmall : Φ.ncard ≤ m
  · exact ⟨Φ, hc, hd, hf, hsmall, Iff.rfl, fun O hO ↦ ⟨O, hO, rfl⟩⟩
  have hbig : 2 < Φ.ncard := hm.trans_lt (lt_of_not_ge hsmall)
  obtain ⟨A, hA, B, hB, C, hC, hAB, hAC, hBC⟩ := (two_lt_ncard hf).mp hbig
  let D := ⋃₀ (Φ \ {A})
  have hDc : IsClosed D := (show (Φ \ {A}).Finite from hf.sdiff).isClosed_sUnion
    fun F hF ↦ hc F hF.1
  have hAD : A ⊆ Dᶜ := by
    intro x hx hxD
    obtain ⟨F, hF, hxF⟩ := mem_sUnion.mp hxD
    exact Set.disjoint_left.mp (hd hA hF.1 (fun e ↦ hF.2 (mem_singleton_iff.mpr e.symm))) hx hxF
  obtain ⟨U, hu, haU, hcl⟩ := normal_exists_closure_subset (hc A hA) hDc.isOpen_compl hAD
  have haway (F : Set X) (hF : F ∈ Φ) (hFA : F ≠ A) : F ⊆ (closure U)ᶜ := by
    intro x hx hxU
    exact hcl hxU (mem_sUnion.mpr ⟨F, ⟨hF, fun h ↦ hFA (mem_singleton_iff.mp h)⟩, hx⟩)
  have hfront (F : Set X) (hF : F ∈ Φ) : Disjoint (frontier U) F := by
    have hcut : frontier U = closure U \ U := by rw [frontier, hu.interior_eq]
    rw [hcut]
    refine Set.disjoint_left.mpr fun x hx hxF ↦ ?_
    by_cases he : F = A
    · exact hx.2 (haU (he ▸ hxF))
    · exact haway F hF he hxF hx.1
  let P := Φ \ {B}
  have hP : P.Finite := hf.sdiff
  have hAP : A ∈ P := ⟨hA, fun h ↦ hAB (mem_singleton_iff.mp h)⟩
  have hCP : C ∈ P := ⟨hC, fun h ↦ hBC (mem_singleton_iff.mp h).symm⟩
  let base (F : Set X) := if F = A then A ∪ B else F
  let r (F : Set X) := if F = C then C ∪ frontier U else base F
  have hrA : r A = A ∪ B := by simp only [hAC, ↓reduceIte, r, base]
  have hrC : r C = C ∪ frontier U := by simp only [↓reduceIte, r]
  have hsub (F : Set X) : F ⊆ r F := by
    by_cases hFC : F = C
    · subst F
      rw [hrC]
      exact subset_union_left
    by_cases hFA : F = A
    · subst F
      rw [hrA]
      exact subset_union_left
    simp only [hFC, ↓reduceIte, hFA, Std.le_refl, r, base]
  have hbase (F K : Set X) (hF : F ∈ P) (hK : K ∈ P) (hne : F ≠ K) :
      Disjoint (base F) (base K) := by
    by_cases hFA : F = A
    · subst F
      have hBK : B ≠ K := fun e ↦ hK.2 (mem_singleton_iff.mpr e.symm)
      simpa [base, hne.symm] using (hd hA hK.1 hne).union_left (hd hB hK.1 hBK)
    by_cases hKA : K = A
    · subst K
      have hFB : F ≠ B := fun e ↦ hF.2 (mem_singleton_iff.mpr e)
      simpa [base, hFA] using (hd hF.1 hA hFA).union_right (hd hF.1 hB hFB)
    have h : Disjoint F K := hd hF.1 hK.1 hne
    simpa [base, hFA, hKA] using h
  have hfrontBase (F : Set X) (hF : F ∈ P) : Disjoint (frontier U) (base F) := by
    by_cases hFA : F = A
    · subst F
      simpa [base] using (hfront A hA).union_right (hfront B hB)
    simpa [base, hFA] using hfront F hF.1
  have hrdisj : P.PairwiseDisjoint r := by
    intro F hF K hK hne
    change Disjoint (r F) (r K)
    by_cases hFC : F = C
    · subst F
      have hCA : C ≠ A := hAC.symm
      have h := hbase C K hF hK hne
      rw [show base C = C by simp [base, hCA]] at h
      simpa [r, hne.symm] using h.union_left (hfrontBase K hK)
    by_cases hKC : K = C
    · subst K
      have h := hbase F C hF hK hne
      rw [show base C = C by simp [base, hAC.symm]] at h
      simpa [r, hFC] using h.union_right (hfrontBase F hF).symm
    simpa [r, hFC, hKC] using hbase F K hF hK hne
  have hri : InjOn r P := by
    intro F hF K hK he
    by_contra hne
    have h : Disjoint (r F) (r K) := hrdisj hF hK hne
    rw [he, disjoint_self] at h
    change r K = ∅ at h
    have hF' : F = ∅ := eq_empty_of_subset_empty (by rw [← h, ← he]; exact hsub F)
    have hK' : K = ∅ := eq_empty_of_subset_empty (by rw [← h]; exact hsub K)
    exact hne (hF'.trans hK'.symm)
  let Ψ := r '' P
  have hrc (F : Set X) (hF : F ∈ P) : IsClosed (r F) := by
    by_cases hFC : F = C
    · subst F
      rw [hrC]
      exact (hc C hC).union isClosed_frontier
    by_cases hFA : F = A
    · subst F
      rw [hrA]
      exact (hc A hA).union (hc B hB)
    simpa [r, base, hFC, hFA] using hc F hF.1
  have hnΨ : Ψ.ncard ≤ m := by
    apply (ncard_image_le hP).trans
    rw [show P = Φ \ {B} by rfl, ncard_sdiff_singleton_of_mem hB]
    omega
  refine ⟨Ψ, ?_, ?_, hP.image r, hnΨ,
    ⟨fun _ ↦ ⟨r A, mem_image_of_mem r hAP⟩, fun _ ↦ ⟨A, hA⟩⟩, ?_⟩
  · rintro _ ⟨F, hF, rfl⟩
    exact hrc F hF
  · rintro _ ⟨F, hF, rfl⟩ _ ⟨K, hK, rfl⟩ hne
    exact hrdisj hF hK (fun he ↦ hne (congrArg r he))
  · intro O hO
    let q (F : Set X) := if F = B then A else F
    let V (F : Set X) :=
      if F = A then O (r A) ∩ U else
      if F = B then O (r A) ∩ (closure U)ᶜ else O (r F)
    have hVA : V A = O (r A) ∩ U := by simp only [↓reduceIte, V]
    have hVB : V B = O (r A) ∩ (closure U)ᶜ := by simp [V, hAB.symm]
    have hq (F : Set X) (hF : F ∈ Φ) : q F ∈ P := by
      by_cases he : F = B
      · simpa [q, he] using hAP
      · simpa [q, he] using (show F ∈ P from ⟨hF, fun h ↦ he (mem_singleton_iff.mp h)⟩)
    have hVo (F : Set X) (hF : F ∈ Φ) : IsOpen (O (r (q F))) :=
      (hO.1 _ (mem_image_of_mem r (hq F hF))).1
    have hOsub (F : Set X) (hF : F ∈ Φ) : r (q F) ⊆ O (r (q F)) :=
      (hO.1 _ (mem_image_of_mem r (hq F hF))).2
    have hVsub (F : Set X) : V F ⊆ O (r (q F)) := by
      by_cases hFA : F = A
      · subst F
        rw [hVA]
        simp only [ite_self, inf_le_left, q]
      by_cases hFB : F = B
      · subst F
        rw [hVB]
        simp only [↓reduceIte, inf_le_left, q]
      · simp only [hFA, ↓reduceIte, hFB, Std.le_refl, V, q]
    have hsplit : Disjoint (V A) (V B) := by
      rw [hVA, hVB]
      exact (disjoint_compl_right_iff_subset.mpr (subset_closure : U ⊆ closure U)).mono
        inter_subset_right inter_subset_right
    have hVd : Φ.PairwiseDisjoint V := by
      intro F hF K hK hne
      by_cases he : q F = q K
      · by_cases hFB : F = B
        · subst F
          have hKB : K ≠ B := hne.symm
          have : A = K := by simpa [q, hKB] using he
          subst K
          exact hsplit.symm
        · have hKB : K = B := by
            by_contra hnKB
            exact hne (by simpa [q, hFB, hnKB] using he)
          subst K
          have : F = A := by simpa [q, hFB] using he
          subst F
          exact hsplit
      · have hne' : r (q F) ≠ r (q K) := fun h ↦ he (hri (hq F hF) (hq K hK) h)
        exact (hO.2 (mem_image_of_mem r (hq F hF)) (mem_image_of_mem r (hq K hK)) hne').mono
          (hVsub F) (hVsub K)
    refine ⟨V, ⟨?_, hVd⟩, le_antisymm ?_ ?_⟩
    · intro F hF
      by_cases hFA : F = A
      · subst F
        rw [hVA]
        refine ⟨((hO.1 _ (mem_image_of_mem r hAP)).1).inter hu, ?_⟩
        exact subset_inter ((hsub A).trans (hO.1 _ (mem_image_of_mem r hAP)).2) haU
      by_cases hFB : F = B
      · subst F
        rw [hVB]
        refine ⟨((hO.1 _ (mem_image_of_mem r hAP)).1).inter isClosed_closure.isOpen_compl, ?_⟩
        refine subset_inter (?_ : B ⊆ O (r A)) (haway B hB hAB.symm)
        calc
          B ⊆ A ∪ B := subset_union_right
          _ = r A := hrA.symm
          _ ⊆ O (r A) := (hO.1 _ (mem_image_of_mem r hAP)).2
      simpa [V, q, hFA, hFB] using
        (show IsOpen (O (r (q F))) ∧ F ⊆ O (r (q F)) from
          ⟨hVo F hF, (show F ⊆ r (q F) by simpa [q, hFB] using hsub F).trans (hOsub F hF)⟩)
    · intro x hx
      obtain ⟨F, hF, hxF⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨r (q F), mem_image_of_mem r (hq F hF), hVsub F hxF⟩
    · intro x hx
      obtain ⟨_, ⟨F, hF, rfl⟩, hxF⟩ := mem_iUnion₂.mp hx
      by_cases hFA : F = A
      · subst F
        by_cases hxU : x ∈ U
        · exact mem_iUnion₂.mpr ⟨A, hA, hVA.symm ▸ And.intro hxF hxU⟩
        · have hxC : x ∉ closure U := by
            intro hxcl
            have hxFr : x ∈ frontier U := by rw [frontier, hu.interior_eq]; exact ⟨hxcl, hxU⟩
            have hxRC : x ∈ r C := hrC.symm ▸ Or.inr hxFr
            exact Set.disjoint_left.mp
              (hO.2 (mem_image_of_mem r hAP) (mem_image_of_mem r hCP)
                (fun he ↦ hAC (hri hAP hCP he))) hxF ((hO.1 _ (mem_image_of_mem r hCP)).2 hxRC)
          exact mem_iUnion₂.mpr ⟨B, hB, hVB.symm ▸ And.intro hxF hxC⟩
      · have hFB : F ≠ B := fun he ↦ hF.2 (mem_singleton_iff.mpr he)
        exact mem_iUnion₂.mpr ⟨F, hF.1, by simpa only [hFA, ↓reduceIte, hFB, V] using hxF⟩

/-- Expansion of sequences of closed systems of bounded size. The predicate on the
set of active rows allows both requiring every row to be nonempty and requiring
at least one nonempty row. -/
def ExpandsSystems (P : Set ℕ → Prop) (m : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ Φ : ℕ → Set (Set X),
    (∀ n, (∀ F ∈ Φ n, IsClosed F) ∧ (Φ n).PairwiseDisjoint id ∧
      (Φ n).Finite ∧ (Φ n).ncard ≤ m) → P {n | (Φ n).Nonempty} →
    ∃ O : ℕ → Set X → Set X,
      (∀ n, Expands (Φ n) (O n)) ∧ (⋃ n, ⋃ F ∈ Φ n, O n F) = univ

/-- Shortening the systems leaves the set of active rows unchanged and lifting
the expansions preserves the union in each row. -/
theorem expandsSystems_succ [NormalSpace X] {m : ℕ} (hm : 2 ≤ m) {P : Set ℕ → Prop}
    (hw : ExpandsSystems P m X) : ExpandsSystems P (m + 1) X := by
  intro Φ hΦ hne
  choose Ψ hc hd hf hn hactive hlift using fun n ↦
    shorten_closed_row hm (Φ n) (hΦ n).1 (hΦ n).2.1 (hΦ n).2.2.1 (hΦ n).2.2.2
  have he : {n | (Φ n).Nonempty} = {n | (Ψ n).Nonempty} := Set.ext hactive
  obtain ⟨O, hO, hcov⟩ := hw Ψ (fun n ↦ ⟨hc n, hd n, hf n, hn n⟩) (he ▸ hne)
  choose V hV hrow using fun n ↦ hlift n (O n) (hO n)
  exact ⟨V, hV, by simpa only [hrow] using hcov⟩

/-- TBE-OP-4023. The weak m-C property implies the weak (m+1)-C property. -/
theorem tbe_op_4023 : FedorchukCompactMetricWeakMCStability := by
  intro m hm X _ _ _ hw
  have h : ExpandsSystems Set.Nonempty m X := by
    intro Φ hΦ hne
    by_contra hn
    exact hw.2.2 Φ hΦ ⟨hne, hn⟩
  exact ⟨hw.1, hw.2.1, fun Φ hΦ hess ↦ hess.2 (expandsSystems_succ hm h Φ hΦ hess.1)⟩

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_001

-- Source: TbeOp0587/Base.lean
section _Consolidated_002

/-!
# Compact sets with a shared sequence of marked points

For a label set D each object consists of one nonempty compact set per label and a sequence
of points belonging to all the sets. The incidence condition cuts out a closed subspace
when the underlying space is Hausdorff. Continuous maps act by direct image and by
composition on the marks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function

/-- Nonempty compact sets with a common sequence of marked points. -/
abbrev Obj (D X : Type) [TopologicalSpace X] :=
  {z : (D → NonemptyCompacts X) × (ℕ → X) // ∀ (i : D) (n : ℕ), z.2 n ∈ z.1 i}

/-- Direct image on compact sets and pointwise image on marks. The catalogue asks for
a total operation even on discontinuous functions, where we use the first mark. -/
noncomputable def act (D : Type) {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (z : Obj D X) : Obj D Y := by
  classical
  exact if hf : Continuous f then
    ⟨(fun i ↦ NonemptyCompacts.map f hf (z.val.1 i), f ∘ z.val.2),
      fun i n ↦ ⟨z.val.2 n, z.property i n, rfl⟩⟩
  else
    ⟨(fun _ ↦ {f (z.val.2 0)}, fun _ ↦ f (z.val.2 0)), fun _ _ ↦ by simp⟩

variable {D X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- The compact coordinate of a direct image. -/
theorem act_sets (hf : Continuous f) (z : Obj D X) (i : D) :
    (act D f z).val.1 i = NonemptyCompacts.map f hf (z.val.1 i) := by
  simp only [act, hf, ↓reduceDIte]

/-- The marked points of a direct image. -/
theorem act_marks (hf : Continuous f) (z : Obj D X) (n : ℕ) :
    (act D f z).val.2 n = f (z.val.2 n) := by
  simp only [act, hf, ↓reduceDIte, comp_apply]

/-- Direct image is continuous in the Vietoris and product topologies. -/
theorem continuous_act (D : Type) (hf : Continuous f) : Continuous (act D f) := by
  apply IsEmbedding.subtypeVal.continuous_iff.mpr
  apply Continuous.prodMk
  · refine continuous_pi fun i ↦ ?_
    simp only [act_sets hf]
    exact hf.nonemptyCompacts_map.comp ((continuous_apply i).comp continuous_subtypeVal.fst)
  · refine continuous_pi fun n ↦ ?_
    simp only [act_marks hf]
    exact hf.comp ((continuous_apply n).comp continuous_subtypeVal.snd)

/-- In a compact Hausdorff space, all the incidence constraints are closed. -/
theorem compactSpace_obj (D X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    CompactSpace (Obj D X) := by
  suffices hc : IsClosed {z : (D → NonemptyCompacts X) × (ℕ → X) |
      ∀ (i : D) (n : ℕ), z.2 n ∈ z.1 i} from hc.isClosedEmbedding_subtypeVal.compactSpace
  simp only [Set.ofPred_forall]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun n ↦ ?_
  let g : (D → NonemptyCompacts X) × (ℕ → X) → X × NonemptyCompacts X :=
    fun z ↦ (z.2 n, z.1 i)
  have hg : Continuous g := by unfold g; fun_prop
  exact NonemptyCompacts.isClosed_setOfPred_mem.preimage hg

end TopologyByExample.OpenProblems.Solutions.TbeOp0587

end
end _Consolidated_002

-- Source: TbeOp1349.lean
section _Consolidated_003

/-!
# TBE-OP-1349: a scattered compactum with no separately continuous mean

We disprove `Opit2Ch57To70.LvivScatteredCompactSeparatelyContinuousMean`: not every scattered
compact Hausdorff space `X` carries a commutative idempotent operation `m : X × X → X` that is
continuous in each variable. This is a result of Banakh, Bonnet and Kubiś (*Means on scattered
compacta*, Topol. Algebra Appl. 2 (2014), Lemma 1 and Corollary 1), answering a question of
Banakh, Gutik and Rajagopalan.

## The space

The counterexample is the one-point compactification `X` of the Franklin–Rajagopalan space
`FR` (`TopologyByExample.FranklinRajagopalan`). It is compact, Hausdorff and scattered; the
natural numbers are dense in it; and the indices form a copy of a well order in which every
countable set is bounded, every strictly increasing sequence converges to an index, and each
successor index has a neighbourhood containing no other index.

## Proof

Call a set of indices *unbounded* if it has elements above every index, and *closed* if it
contains the limit of each strictly increasing sequence of its elements. Countably many closed
unbounded sets have an unbounded intersection (`unbounded_iInter`).

Let `m` be a separately continuous commutative idempotent operation on `X`. For a natural
number `a` and a point `b`, the sets `F a b = {α | m (a, α) = b}` and `E a = {α | m (a, α) = α}`
of indices are closed. Let `B` be the set of `a` with `E a` unbounded, and `K` the set of indices
in the closure of `B`.

* `K` is unbounded. Otherwise choose `α₀` above `K` and above every bounded `F a b` (with `b`
  a natural number or `∞`) and every bounded `E a`, and let `C` be the intersection of the
  unbounded ones. Two points of `C` above `α₀` give `c ∈ C` and an index `δ > α₀` with
  `m (c, δ) ≠ δ`, and by continuity a successor index `α > α₀` with `m (c, α) ≠ α`. Separating
  `m (c, α)` from `α` and using `m (α, α) = α`, one finds a neighbourhood `V` of `α` with
  `m (α, a) = α` for every natural number `a ∈ V` (a value outside the indices would lie in an
  unbounded `F a b`, hence equal `m (c, a)`). Choosing such an `a` outside the closure of `B`
  puts `α > α₀` in `E a`, so `E a` is unbounded and `a ∈ B`: a contradiction.
* So `K` and the `E a` with `a ∈ B` have unbounded intersection; for two distinct indices `c, d`
  in it, `m (c, ·)` is `c` on `B`, hence on its closure, so `m (c, d) = c` and likewise
  `m (d, c) = d`, contradicting commutativity.

The argument follows the proof of Lemma 1 of Banakh–Bonnet–Kubiś, specialised to this space and
rearranged so that only one successor index is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1349

open TopologyByExample TopologyByExample.FranklinRajagopalan

/-- An index of the Franklin–Rajagopalan space, as a point of its one-point compactification. -/
def pt (i : Index) : OnePoint FranklinRajagopalan := (index i : FranklinRajagopalan)

/-- A natural number, as a point of the one-point compactification. -/
def nd (n : ℕ) : OnePoint FranklinRajagopalan := (nat n : FranklinRajagopalan)

/-- The points of the one-point compactification that are not indices. -/
def outer : Option ℕ → OnePoint FranklinRajagopalan
  | none => OnePoint.infty
  | some n => nd n

/-- Distinct indices give distinct points. -/
theorem pt_injective : Function.Injective pt := fun _ _ h ↦
  index_injective (OnePoint.coe_injective h)

/-- A point that is not an index is a natural number or the point at infinity. -/
theorem exists_outer {x : OnePoint FranklinRajagopalan} (hx : x ∉ range pt) :
    ∃ o, x = outer o := by
  induction x using OnePoint.rec with
  | infty => exact ⟨none, rfl⟩
  | coe y =>
    cases y with
    | nat n => exact ⟨some n, rfl⟩
    | index i => exact absurd ⟨i, rfl⟩ hx

/-- The natural numbers are dense in the one-point compactification. -/
theorem denseRange_nd : DenseRange nd := by
  have : NoncompactSpace FranklinRajagopalan := not_compactSpace_iff.1 not_compactSpace
  exact OnePoint.denseRange_coe.comp dense_range_nat OnePoint.continuous_coe

/-- A set of indices is unbounded if it has elements above every index. -/
def Unbounded (S : Set Index) : Prop := ∀ γ, ∃ α ∈ S, γ < α

/-- A set of indices is closed under limits of strictly increasing sequences. -/
def SeqClosed (S : Set Index) : Prop :=
  ∀ c : ℕ → Index, StrictMono c → (∀ n, c n ∈ S) → ∀ s,
    Tendsto (fun n ↦ index (c n)) atTop (𝓝 (index s)) → s ∈ S

/-- The limit of a strictly increasing sequence of indices lies above its terms. -/
theorem le_of_tendsto {c : ℕ → Index} (hc : StrictMono c) {s : Index}
    (h : Tendsto (fun n ↦ index (c n)) atTop (𝓝 (index s))) (n : ℕ) : c n ≤ s := by
  by_contra hlt
  rw [not_le] at hlt
  obtain ⟨j, hjs, hj⟩ :=
    ((h.eventually_mem (downSet_mem_nhds s)).and (eventually_ge_atTop n)).exists
  exact (hlt.trans_le (hc.monotone hj)).not_ge (index_mem_downSet.1 hjs)

/-- The indices lying in a closed set form a closed set of indices. -/
theorem seqClosed_preimage {A : Set (OnePoint FranklinRajagopalan)} (hA : IsClosed A) :
    SeqClosed {α | pt α ∈ A} := fun _ _ hcS _ h ↦
  hA.mem_of_tendsto ((OnePoint.continuous_coe.tendsto _).comp h) (Eventually.of_forall hcS)

/-- The set of all indices is closed. -/
theorem seqClosed_univ : SeqClosed univ := fun _ _ _ _ _ ↦ trivial

/-- **Countably many closed unbounded sets of indices have unbounded intersection.** -/
theorem unbounded_iInter {I : Type*} [Countable I] (S : I → Set Index)
    (hc : ∀ i, SeqClosed (S i)) (hu : ∀ i, Unbounded (S i)) : Unbounded (⋂ i, S i) := by
  intro γ
  cases isEmpty_or_nonempty I with
  | inl _ =>
    obtain ⟨α, hα⟩ := exists_gt γ
    exact ⟨α, by simp only [iInter_of_empty, mem_univ], hα⟩
  | inr _ =>
    obtain ⟨f, hf⟩ := exists_surjective_nat I
    have hT : ∀ (k : ℕ) (α : Index), ∃ j ∈ S (f k.unpair.1) ∩ Ioi γ, α < j := by
      intro k α
      obtain ⟨j, hj, hlt⟩ := hu (f k.unpair.1) (max α γ)
      exact ⟨j, ⟨hj, (le_max_right _ _).trans_lt hlt⟩, (le_max_left _ _).trans_lt hlt⟩
    obtain ⟨c, hc', hcS⟩ := exists_strictMono_forall_mem hT
    obtain ⟨s, -, hs⟩ := exists_tendsto_of_strictMono hc'
    refine ⟨s, mem_iInter.2 fun i ↦ ?_, (hcS 0).2.trans_le (le_of_tendsto hc' hs 0)⟩
    obtain ⟨n, rfl⟩ := hf i
    have hmono : StrictMono fun j ↦ Nat.pair n j := fun _ _ h ↦ Nat.pair_lt_pair_right n h
    refine hc (f n) (fun j ↦ c (Nat.pair n j)) (hc'.comp hmono) (fun j ↦ ?_) s
      (hs.comp hmono.tendsto_atTop)
    have := (hcS (Nat.pair n j)).1
    rwa [Nat.unpair_pair] at this

variable (m : OnePoint FranklinRajagopalan × OnePoint FranklinRajagopalan →
  OnePoint FranklinRajagopalan)

/-- The indices `α` with `m (a, α) = b`. -/
def fib (a : ℕ) (b : OnePoint FranklinRajagopalan) : Set Index := {α | m (nd a, pt α) = b}

/-- The indices `α` with `m (a, α) = α`. -/
def fix (a : ℕ) : Set Index := {α | m (nd a, pt α) = pt α}

/-- The natural numbers `a` for which `fix m a` is unbounded. -/
def goodSet : Set ℕ := {a | Unbounded (fix m a)}

/-- The indices in the closure of `goodSet m`. -/
def limSet : Set Index := {α | pt α ∈ closure (nd '' goodSet m)}

variable {m}
variable (hm : ∀ x, Continuous fun y ↦ m (x, y)) (hcomm : ∀ x y, m (x, y) = m (y, x))
include hm

/-- The fibres `fib m a b` are closed. -/
theorem seqClosed_fib (a : ℕ) (b : OnePoint FranklinRajagopalan) : SeqClosed (fib m a b) :=
  seqClosed_preimage (A := {x | m (nd a, x) = b}) (isClosed_eq (hm _) continuous_const)

/-- The sets `fix m a` are closed. -/
theorem seqClosed_fix (a : ℕ) : SeqClosed (fix m a) :=
  seqClosed_preimage (A := {x | m (nd a, x) = x}) (isClosed_eq (hm _) continuous_id)

omit hm in
/-- The set `limSet m` is closed. -/
theorem seqClosed_limSet : SeqClosed (limSet m) :=
  seqClosed_preimage isClosed_closure

include hcomm

/-- At a successor index `α = succ k` with `m (c, α) ≠ α`, where `c` lies in every
`fib m a b` (`b` outside the indices) that has an element above `k`, `m (α, a) = α` for all
natural numbers `a` near `α`. -/
theorem exists_nhds_fix (hid : ∀ x, m (x, x) = x) {c k : Index}
    (hc : ∀ a o, ∀ α ∈ fib m a (outer o), k < α → c ∈ fib m a (outer o))
    (hne : m (pt c, pt (succ k)) ≠ pt (succ k)) :
    ∃ V : Set (OnePoint FranklinRajagopalan), IsOpen V ∧ pt (succ k) ∈ V ∧
      ∀ a, nd a ∈ V → m (pt (succ k), nd a) = pt (succ k) := by
  set α := succ k
  obtain ⟨O, U₀, hO, hU₀, hcO, hαU, hdisj⟩ := t2_separation hne
  set U' := U₀ ∩ ((↑) '' basic k α ∅ : Set (OnePoint FranklinRajagopalan)) ∩
    (fun x ↦ m (pt c, x)) ⁻¹' O
  have hU'o : IsOpen U' :=
    (hU₀.inter (OnePoint.isOpenMap_coe _ (isOpen_basic _ _ _))).inter (hO.preimage (hm _))
  have hαU' : pt α ∈ U' :=
    ⟨⟨hαU, index α, index_mem_basic_self (WithBot.coe_lt_coe.2 (lt_succ k)) _, rfl⟩, hcO⟩
  have hU'Y : ∀ j, pt j ∈ U' → j = α := by
    rintro j ⟨⟨-, y, hy, hyj⟩, -⟩
    have hyj' : y = index j := OnePoint.coe_injective hyj
    rw [hyj'] at hy
    exact eq_succ_of_index_mem_basic hy
  refine ⟨U' ∩ (fun x ↦ m (pt α, x)) ⁻¹' U', hU'o.inter (hU'o.preimage (hm _)),
    ⟨hαU', by simpa only [mem_preimage, hid] using hαU'⟩, fun a ha ↦ ?_⟩
  have hb : m (pt α, nd a) ∈ U' := ha.2
  by_cases hY : m (pt α, nd a) ∈ range pt
  · obtain ⟨j, hj⟩ := hY
    rw [← hj, hU'Y j (hj ▸ hb)]
  obtain ⟨o, ho⟩ := exists_outer hY
  have hαF : α ∈ fib m a (outer o) := by
    change m (nd a, pt α) = outer o
    rw [hcomm, ho]
  have hcF : m (pt c, nd a) = m (pt α, nd a) := by
    have := hc a o α hαF (lt_succ k)
    change m (nd a, pt c) = outer o at this
    rw [hcomm, this, ho]
  exact absurd (hcF ▸ ha.1.2 : m (pt α, nd a) ∈ O)
    (Set.disjoint_left.1 hdisj |>.mt (not_not.2 hb.1.1))

/-- **The set `limSet m` is unbounded.** -/
theorem unbounded_limSet (hid : ∀ x, m (x, x) = x) : Unbounded (limSet m) := by
  by_contra hK
  simp only [Unbounded, not_forall, not_exists, not_and, not_lt] at hK
  obtain ⟨β, hβ⟩ := hK
  let T : (ℕ × Option ℕ) ⊕ ℕ → Set Index
    | .inl p => fib m p.1 (outer p.2)
    | .inr b => fix m b
  have hTc : ∀ i, SeqClosed (T i) := by
    rintro (p | b)
    · exact seqClosed_fib hm _ _
    · exact seqClosed_fix hm _
  have hbd : ∀ i, ∃ β' : Index, ¬Unbounded (T i) → ∀ α ∈ T i, α ≤ β' := by
    intro i
    by_cases h : Unbounded (T i)
    · exact ⟨β, fun h' ↦ absurd h h'⟩
    · simp only [Unbounded, not_forall, not_exists, not_and, not_lt] at h
      obtain ⟨β', hβ'⟩ := h
      exact ⟨β', fun _ ↦ hβ'⟩
  choose bnd hbnd using hbd
  obtain ⟨α₀, hα₀⟩ := exists_forall_lt_of_countable_towerLength
    ((countable_range bnd).insert β)
  have hβα₀ : β < α₀ := hα₀ β (mem_insert _ _)
  have hbig : ∀ i, ∀ α ∈ T i, α₀ < α → Unbounded (T i) := by
    intro i α hα hlt
    by_contra h
    exact hlt.not_ge ((hbnd i h α hα).trans (hα₀ _ (mem_insert_of_mem _ ⟨i, rfl⟩)).le)
  classical
  let S : (ℕ × Option ℕ) ⊕ ℕ → Set Index := fun i ↦ if Unbounded (T i) then T i else univ
  have hSc : ∀ i, SeqClosed (S i) := fun i ↦ by
    simp only [S]; split_ifs
    · exact hTc i
    · exact seqClosed_univ
  have hSu : ∀ i, Unbounded (S i) := fun i ↦ by
    simp only [S]; split_ifs with h
    · exact h
    · exact fun γ ↦ (exists_gt γ).imp fun α h ↦ ⟨trivial, h⟩
  have hCu := unbounded_iInter S hSc hSu
  have hmemT : ∀ x ∈ ⋂ i, S i, ∀ i, Unbounded (T i) → x ∈ T i := fun x hx i h ↦ by
    have := mem_iInter.1 hx i
    simpa only [h, ↓reduceIte, S] using this
  obtain ⟨c₁, hc₁, hc₁0⟩ := hCu α₀
  obtain ⟨c₂, hc₂, hc₁₂⟩ := hCu c₁
  -- An element `c` of the intersection and an index `δ > α₀` with `m (c, δ) ≠ δ`.
  obtain ⟨c, hc, δ, hδ0, hcδ⟩ : ∃ c ∈ ⋂ i, S i, ∃ δ, α₀ < δ ∧ m (pt c, pt δ) ≠ pt δ := by
    by_cases h : m (pt c₁, pt c₂) = pt c₂
    · refine ⟨c₂, hc₂, c₁, hc₁0, fun h' ↦ hc₁₂.ne (pt_injective ?_)⟩
      rw [← h', hcomm, h]
    · exact ⟨c₁, hc₁, c₂, hc₁0.trans hc₁₂, h⟩
  -- A successor index `α = succ k > α₀` with `m (c, α) ≠ α`.
  have hU : {x | m (pt c, x) ≠ x} ∈ 𝓝 (pt δ) := (isOpen_ne_fun (hm _) continuous_id).mem_nhds hcδ
  obtain ⟨⟨g, F⟩, hg, hgsub⟩ := (hasBasis_nhds_index δ).mem_iff.1
    (OnePoint.continuous_coe.continuousAt.preimage_mem_nhds hU)
  obtain ⟨k, hgk, hk0, hkδ⟩ : ∃ k : Index, g ≤ k ∧ α₀ ≤ k ∧ k < δ := by
    induction g using WithBot.recBotCoe with
    | bot => exact ⟨α₀, bot_le, le_rfl, hδ0⟩
    | coe γ =>
      exact ⟨max γ α₀, WithBot.coe_le_coe.2 (le_max_left _ _), le_max_right _ _,
        max_lt (WithBot.coe_lt_coe.1 hg) hδ0⟩
  have hne : m (pt c, pt (succ k)) ≠ pt (succ k) :=
    hgsub (index_mem_basic.2 ⟨hgk.trans_lt (WithBot.coe_lt_coe.2 (lt_succ k)),
      succ_le_of_lt hkδ⟩)
  have hk : ∀ a o, ∀ α ∈ fib m a (outer o), k < α → c ∈ fib m a (outer o) :=
    fun a o α hα hkα ↦ hmemT c hc (.inl (a, o))
      (hbig (.inl (a, o)) α hα (hk0.trans_lt hkα))
  obtain ⟨V, hVo, hαV, hV⟩ := exists_nhds_fix hm hcomm hid hk hne
  have hα0 : α₀ < succ k := hk0.trans_lt (lt_succ k)
  have hαK : pt (succ k) ∉ closure (nd '' goodSet m) := fun h ↦
    (hβα₀.trans hα0).not_ge (hβ _ h)
  obtain ⟨a, haV, haK⟩ := denseRange_nd.exists_mem_open (hVo.inter isClosed_closure.isOpen_compl)
    ⟨_, hαV, hαK⟩
  have haE : succ k ∈ fix m a := by
    change m (nd a, pt (succ k)) = pt (succ k)
    rw [hcomm, hV a haV]
  exact haK (subset_closure ⟨a, hbig (.inr a) _ haE hα0, rfl⟩)

/-- **No separately continuous mean** on the one-point compactification of the
Franklin–Rajagopalan space. -/
theorem no_mean (hid : ∀ x, m (x, x) = x) : False := by
  classical
  let S : Option ℕ → Set Index
    | none => limSet m
    | some b => if b ∈ goodSet m then fix m b else univ
  have hSc : ∀ i, SeqClosed (S i) := by
    rintro (_ | b)
    · exact seqClosed_limSet
    · simp only [S]; split_ifs
      · exact seqClosed_fix hm b
      · exact seqClosed_univ
  have hSu : ∀ i, Unbounded (S i) := by
    rintro (_ | b)
    · exact unbounded_limSet hm hcomm hid
    · simp only [S]; split_ifs with h
      · exact h
      · exact fun γ ↦ (exists_gt γ).imp fun α h ↦ ⟨trivial, h⟩
  have hCu := unbounded_iInter S hSc hSu
  have hkey : ∀ x ∈ ⋂ i, S i, ∀ y ∈ closure (nd '' goodSet m), m (pt x, y) = pt x := by
    intro x hx
    refine fun y hy ↦ closure_minimal ?_ (isClosed_eq (hm _) continuous_const) hy
    rintro _ ⟨b, hb, rfl⟩
    have : x ∈ S (some b) := mem_iInter.1 hx (some b)
    simp only [S, hb, ↓reduceIte] at this
    change m (nd b, pt x) = pt x at this
    rwa [hcomm] at this
  have hK : ∀ x ∈ ⋂ i, S i, pt x ∈ closure (nd '' goodSet m) := fun x hx ↦
    mem_iInter.1 hx none
  obtain ⟨c, hc, -⟩ := hCu (Classical.arbitrary Index)
  obtain ⟨d, hd, hcd⟩ := hCu c
  refine hcd.ne (pt_injective ?_)
  rw [← hkey c hc _ (hK d hd), hcomm, hkey d hd _ (hK c hc)]

omit hm hcomm in
/-- **Not every scattered compact Hausdorff space has a separately continuous mean**: the
one-point compactification of the Franklin–Rajagopalan space has none. -/
theorem disproved : ¬Opit2Ch57To70.LvivScatteredCompactSeparatelyContinuousMean := by
  intro h
  have : T2Space (OnePoint FranklinRajagopalan) := t2Space_onePoint
  have : ScatteredSpace (OnePoint FranklinRajagopalan) :=
    scatteredSpace_onePoint_iff.2 inferInstance
  obtain ⟨m, hm, hid, hcomm⟩ := h (OnePoint FranklinRajagopalan) inferInstance inferInstance
    inferInstance
  exact no_mean hm hcomm hid

end TopologyByExample.OpenProblems.Solutions.TbeOp1349

end
end _Consolidated_003

-- Source: TbeOp2062.lean
section _Consolidated_004

/-!
# Distance sets and Kulesza's space

O. V. Sipacheva, *Nonequality of dimensions for metric groups*, Topology Appl. 155
(2008), 2063–2083, §3, gives an obstruction to embedding Kulesza's space in a metrizable
group of small inductive dimension zero. We prove a clopen diagonal obstruction directly
by shifting the second coordinate. This uses the regular-prefix theorem of the project's
Kulesza development and answers both parts of Moscow Question 1.17.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace Order
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Kulesza

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2062

open Classical in
/-- Increase the second coordinate precisely when it is isolated in the ordinal space. -/
def raiseAtOne (x : KuleszaSpace) (i : ℕ) : OmegaOne :=
  if i = 1 ∧ ¬ IsSuccLimit (x.val i) then succ (x.val i) else x.val i

theorem limit_raise {x : KuleszaSpace} {i : ℕ} (hi : IsSuccLimit (raiseAtOne x i)) :
    IsSuccLimit (x.val i) ∧ raiseAtOne x i = x.val i := by
  unfold raiseAtOne at *
  split at hi
  · exact False.elim (not_isSuccLimit_succ _ hi)
  · exact ⟨hi, ite_eq_right (by assumption)⟩

/-- The shift respects the prescribed tails beyond each limit coordinate. -/
def shift (x : KuleszaSpace) : KuleszaSpace := by
  refine ⟨raiseAtOne x, fun h => x.property.1 (limit_raise h).1, ?_⟩
  intro k hk
  obtain ⟨h, he⟩ := limit_raise hk
  obtain ⟨huniq, hcode, htail⟩ := x.property.2 k h
  have hpos := pos_of_isSuccLimit x h
  refine ⟨fun j hj => huniq j (limit_raise hj).1, ?_, ?_⟩
  · rw [he, raiseAtOne, ite_eq_right (by omega)]
    exact hcode
  · intro j
    rw [raiseAtOne, ite_eq_right (by omega)]
    exact htail j

theorem shift_fixed {x : KuleszaSpace} (h : IsSuccLimit (x.val 1)) : shift x = x := by
  apply Subtype.ext
  funext i
  change raiseAtOne x i = _
  exact ite_eq_right (fun ⟨hi, hn⟩ => hn (hi.symm ▸ h))

theorem shift_moves {x : KuleszaSpace} (h : ¬ IsSuccLimit (x.val 1)) : x ≠ shift x := by
  intro he
  have hh : x.val 1 = raiseAtOne x 1 := congrArg (fun z : KuleszaSpace => z.val 1) he
  rw [raiseAtOne, ite_eq_left ⟨rfl, h⟩] at hh
  exact (lt_succ _).ne hh

theorem continuous_shift : Continuous shift := by
  rw [continuous_iff_continuousAt]
  intro x
  refine ((nhds_hasBasis_nbhd x).tendsto_iff (nhds_hasBasis_nbhd (shift x))).mpr ?_
  intro m _
  refine ⟨m, trivial, ?_⟩
  intro y hy i hi
  change (IsSuccLimit (raiseAtOne x i) →
    ladder (raiseAtOne x i) m < raiseAtOne y i ∧ raiseAtOne y i ≤ raiseAtOne x i) ∧
      (¬ IsSuccLimit (raiseAtOne x i) → raiseAtOne y i = raiseAtOne x i)
  by_cases hx : IsSuccLimit (x.val i)
  · have he : raiseAtOne x i = x.val i := ite_eq_right (fun h => h.2 hx)
    rw [he]
    refine ⟨fun _ => ?_, fun h => (h hx).elim⟩
    obtain ⟨hlo, hhi⟩ := (hy i hi).1 hx
    unfold raiseAtOne
    split
    · next h =>
        have hlt := lt_of_le_of_ne hhi fun hh => h.2 (hh.symm ▸ hx)
        exact ⟨hlo.trans (lt_succ _), (hx.succ_lt hlt).le⟩
    · exact ⟨hlo, hhi⟩
  · refine ⟨fun h => (hx (limit_raise h).1).elim, fun _ => ?_⟩
    unfold raiseAtOne
    rw [(hy i hi).2 hx]

theorem small_ind_zero : SmallInductiveDimLe 0 KuleszaSpace := by
  rw [SmallInductiveDimLe]
  intro x U ho hx
  obtain ⟨m, -, hm⟩ := (nhds_hasBasis_nbhd x).mem_iff.mp (ho.mem_nhds hx)
  exact ⟨nbhd m x, (isClopen_nbhd m x).2, mem_nbhd_self m x, hm,
    (isClopen_nbhd m x).frontier_eq⟩

/-- Every clopen superset of the fixed points is regular at the one-letter zero prefix. -/
theorem regular_at_zero {U : Set KuleszaSpace} (hu : IsClopen U)
    (hf : ∀ x, shift x = x → x ∈ U) : Reg U [⊥] := by
  have h0 : ∀ y ∈ [(⊥ : OmegaOne)], ¬ IsSuccLimit y := by simp only [List.mem_cons,
      List.not_mem_nil, or_false, forall_eq, not_isSuccLimit_bot, not_false_eq_true]
  refine (reg_or_reg_compl hu (List.cons_ne_nil _ _) h0).resolve_right ?_
  intro h
  obtain ⟨α, t, ha, ht, hp⟩ :=
    exists_limitPt_mem hu.2.isClosed_compl (List.cons_ne_nil _ _) h0 h
  exact hp (hf _ (shift_fixed ha))

/-- No countable intersection of clopens can give exactly the fixed points of the shift. -/
theorem common_moved_point (U : ℕ → Set KuleszaSpace) (hu : ∀ n, IsClopen (U n))
    (hf : ∀ n x, shift x = x → x ∈ U n) :
    ∃ x : KuleszaSpace, x ≠ shift x ∧ ∀ n, x ∈ U n := by
  have hex (n : ℕ) : ∃ f, RegBy (U n) [⊥] f := regular_at_zero (hu n) (hf n)
  choose f hreg using hex
  have hb (l : List OmegaOne) : ∃ b : OmegaOne, ∀ n, f n l ≤ b := by
    obtain ⟨b, h⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n => f n l)
    exact ⟨b, fun n => h (mem_range_self n)⟩
  choose g hg using hb
  obtain ⟨c, hc⟩ := exists_seq_eq_next (fun l => succ (g l))
  have hn (i : ℕ) : ¬ IsSuccLimit (c i) := by rw [hc]; exact not_isSuccLimit_succ _
  have ho (n : ℕ) : Obeys (f n) c := by
    intro i
    refine ⟨hn i, ?_⟩
    exact (hg _ _).trans_lt ((lt_succ _).trans_eq (hc i).symm)
  have h0 : ∀ y ∈ [(⊥ : OmegaOne)], ¬ IsSuccLimit y := by simp only [List.mem_cons,
      List.not_mem_nil, or_false, forall_eq, not_isSuccLimit_bot, not_false_eq_true]
  let x : KuleszaSpace := ⟨pt [⊥] c, pt_mem_kSet h0 hn⟩
  exact ⟨x, shift_moves (hn 0), fun n => hreg n c (ho n) x rfl⟩

/-- A continuous nonnegative function vanishing exactly on the fixed points has no
arbitrarily small clopen neighborhoods of its zero set within its strict sublevels. -/
theorem sublevel_obstruction (g : KuleszaSpace → ℝ) (hn : ∀ x, 0 ≤ g x)
    (hz : ∀ x, g x = 0 ↔ x = shift x)
    (hc : ∀ ε : ℝ, 0 < ε → ∃ V, IsClopen V ∧ (∀ x, g x = 0 → x ∈ V) ∧
      ∀ x ∈ V, g x < ε) : False := by
  choose V hv hf he using fun n : ℕ => hc (1 / (n + 1)) (by positivity)
  obtain ⟨x, hne, hx⟩ := common_moved_point V hv fun n y hy => hf n y ((hz y).mpr hy.symm)
  have hp : 0 < g x := lt_of_le_of_ne (hn _) (fun h => hne ((hz x).mp h.symm))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hp
  exact (he n x (hx n)).not_ge hn.le

theorem continuous_displacement (d : KuleszaSpace → KuleszaSpace → ℝ)
    (hz : ∀ x y, d x y = 0 ↔ x = y) (hs : ∀ x y, d x y = d y x)
    (ht : ∀ x y z, d x z ≤ d x y + d y z)
    (ho : ∀ U : Set KuleszaSpace, IsOpen U ↔
      ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y | d x y < ε} ⊆ U) :
    Continuous fun x => d x (shift x) := by
  let := MetricSpace.ofDistTopology d (fun x => (hz x x).mpr rfl) hs ht
    (fun U => by simpa only [Set.subset_def, mem_ofPred_eq] using ho U)
    (fun x y => (hz x y).mp)
  exact continuous_id.dist continuous_shift

/-- TBE-OP-2062. A rational distance set would supply clopens at irrational radii. -/
theorem no_rational_distances :
    ¬ Opit2Ch57To70.MoscowZeroDimMetricSpaceRationalDistanceSet := by
  intro h
  obtain ⟨d, hn, hz, hs, ht, ho, hr⟩ := h KuleszaSpace metrizableSpace small_ind_zero
  let g (x : KuleszaSpace) := d x (shift x)
  have hg : Continuous g := continuous_displacement d hz hs ht ho
  apply sublevel_obstruction g (fun x => hn x _) (fun x => hz x _)
  intro ε hε
  obtain ⟨r, hirr, hr0, hrε⟩ := exists_irrational_btwn hε
  have he : {x | g x < r} = {x | g x ≤ r} := by
    ext x
    obtain ⟨q, hq⟩ := hr x (shift x)
    change g x < r ↔ g x ≤ r
    exact ⟨le_of_lt, fun h => lt_of_le_of_ne h (fun he => hirr.ne_rat q (he.symm.trans hq))⟩
  refine ⟨{x | g x < r}, ⟨?_, isOpen_lt hg continuous_const⟩, ?_, ?_⟩
  · rw [he]
    exact isClosed_le hg continuous_const
  · intro x hx
    change g x < r
    exact hx.symm ▸ hr0
  · exact fun x hx => lt_trans hx hrε

/-- TBE-OP-2063. A zero-dimensional distance set has arbitrarily small clopen
neighborhoods of zero, which pull back along the displacement map. -/
theorem no_zero_dimensional_distances :
    ¬ Opit2Ch57To70.MoscowZeroDimMetricSpaceZeroDimDistanceSet := by
  intro h
  obtain ⟨d, hn, hz, hs, ht, ho, hi⟩ := h KuleszaSpace metrizableSpace small_ind_zero
  let D := range (fun z : KuleszaSpace × KuleszaSpace => d z.1 z.2)
  let g (x : KuleszaSpace) := d x (shift x)
  let G (x : KuleszaSpace) : D := ⟨g x, (x, shift x), rfl⟩
  have hG : Continuous G := (continuous_displacement d hz hs ht ho).subtype_mk _
  apply sublevel_obstruction g (fun x => hn x _) (fun x => hz x _)
  intro ε hε
  let x : KuleszaSpace := ⟨fun _ => ⊥, not_isSuccLimit_bot,
    fun _ h => (not_isSuccLimit_bot h).elim⟩
  let z : D := ⟨0, (x, x), (hz x x).mpr rfl⟩
  rw [SmallInductiveDimLe] at hi
  obtain ⟨V, -, hv, hsub, hfront⟩ :=
    hi z {u : D | u.val < ε} (isOpen_lt continuous_subtypeVal continuous_const) hε
  refine ⟨G ⁻¹' V, (isClopen_iff_frontier_eq_empty.mpr hfront).preimage hG, ?_,
    fun y hy => hsub hy⟩
  intro y hy
  have he : G y = z := Subtype.ext hy
  change G y ∈ V
  exact he.symm ▸ hv

end TopologyByExample.OpenProblems.Solutions.TbeOp2062

end
end _Consolidated_004

-- Source: TbeOp2238/BooleanGroup.lean
section _Consolidated_005

/-!
# Countable spaces with a clopen basis inside countable Boolean groups

Let `X` be a countable Hausdorff space whose clopen sets form a basis. Index a product of
two-point groups by the clopen subsets of `X`, and send a point `x` to the element whose
coordinate at `U` is the nontrivial element exactly when `x ∈ U`. This map is continuous (each
coordinate is the indicator of a clopen set), induces the topology of `X` (each clopen `U` is the
preimage of an open coordinate set, and the clopens form a basis), and is injective (clopens
separate points). The subgroup `BoolGroup X` generated by its image, with the subspace topology,
is a Hausdorff topological group, and it is countable, being generated by a countable set. So
`boolEmbed : X → BoolGroup X` embeds `X` in a countable, hence countably tight, Hausdorff
topological group.

The second half transfers approximation failures along an embedding. Suppose `p : X` lies in the
closure of `X \ {p}`, is not in the closure of any discrete subset of `X \ {p}`, and every
metrizable subspace of `X` is discrete. Then in `BoolGroup X` the point `boolEmbed p` lies in the
closure of the image of `X \ {p}` but is not in the closure of any discrete, or metrizable, subset
of that image. Hence `BoolGroup X` is neither an `AD`-space nor an `AM`-space, and both questions
`LvivCountablyTightGroupIsAdSpace` and `LvivCountablyTightGroupIsAmSpace` have negative answers
as soon as such a space `X` exists (`not_lvivCountablyTightGroupIsAdSpace_of`,
`not_lvivCountablyTightGroupIsAmSpace_of`). The space itself is supplied separately.

The idea of embedding a countable space into a countable Boolean topological group, to pass from
a space to a group, was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and was checked by the agents and by Lean; it has not been checked by a human.
Dow, Tkachenko, Tkachuk and Wilson (Glasnik Mat. 37(57) (2002), Example 4.3(1), read) embed van
Douwen's countable maximal space in a power of the two-point group; the group used here is the
countable subgroup generated by the image. The construction is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238

open TopologyByExample.OpenProblems.Opit2Ch57To70

variable (X : Type) [TopologicalSpace X]

/-- The coordinate map of `X` into the product of two-point groups indexed by the clopen subsets
of `X`: the coordinate at `U` is the nontrivial element exactly at the points of `U`. -/
noncomputable def boolCoord : X → ({U : Set X // IsClopen U} → Multiplicative (ZMod 2)) :=
  fun x U => by classical exact if x ∈ U.val then Multiplicative.ofAdd 1 else 1

/-- The subgroup of the product of two-point groups generated by the image of `boolCoord`. -/
noncomputable def boolSubgroup : Subgroup ({U : Set X // IsClopen U} → Multiplicative (ZMod 2)) :=
  Subgroup.closure (range (boolCoord X))

/-- The Boolean topological group generated by the image of `X`, with the subspace topology. -/
abbrev BoolGroup : Type := ↥(boolSubgroup X)

/-- The map of `X` into `BoolGroup X`. -/
noncomputable def boolEmbed (x : X) : BoolGroup X :=
  ⟨boolCoord X x, Subgroup.subset_closure ⟨x, rfl⟩⟩

/-- `BoolGroup X` is a topological group. -/
instance : IsTopologicalGroup (BoolGroup X) := inferInstance

/-- `BoolGroup X` is Hausdorff. -/
instance : T2Space (BoolGroup X) := inferInstance

/-- `BoolGroup X` is countable when `X` is. -/
instance [Countable X] : Countable (BoolGroup X) := by
  have h : (FreeGroup.lift (boolCoord X)).range = boolSubgroup X :=
    FreeGroup.range_lift_eq_closure
  have hc : (Set.range (FreeGroup.lift (boolCoord X))).Countable := Set.countable_range _
  rw [← MonoidHom.coe_range, h] at hc
  exact hc.to_subtype

variable {X}

/-- The coordinate map `boolCoord` is continuous. -/
lemma continuous_boolCoord : Continuous (boolCoord X) := by
  refine continuous_pi fun U => continuous_discrete_rng.2 fun s => ?_
  classical
  by_cases ha : Multiplicative.ofAdd (1 : ZMod 2) = s <;>
    by_cases hb : (1 : Multiplicative (ZMod 2)) = s
  · convert isOpen_univ using 1
    ext x; by_cases hx : x ∈ U.val <;> simp_all [boolCoord]
  · convert U.property.isOpen using 1
    ext x; by_cases hx : x ∈ U.val <;> simp_all [boolCoord]
  · convert U.property.compl.isOpen using 1
    ext x; by_cases hx : x ∈ U.val <;> simp_all [boolCoord]
  · convert isOpen_empty using 1
    ext x; by_cases hx : x ∈ U.val <;> simp_all [boolCoord]

/-- Each clopen set `U` is the preimage under `boolCoord` of the set where the coordinate at `U`
is nontrivial. -/
lemma preimage_boolCoord (U : {U : Set X // IsClopen U}) :
    boolCoord X ⁻¹' {g | g U = Multiplicative.ofAdd 1} = U.val := by
  classical
  ext x
  change boolCoord X x U = _ ↔ x ∈ U.val
  by_cases hx : x ∈ U.val
  · simp only [boolCoord, hx, ↓reduceIte]
  · have h1 : ¬ (1 : Multiplicative (ZMod 2)) = Multiplicative.ofAdd 1 := by decide
    simp only [boolCoord, hx, ↓reduceIte, h1]

/-- If the clopen sets of a Hausdorff space `X` form a basis, then `boolCoord` is an embedding. -/
lemma isEmbedding_boolCoord [T2Space X] (hB : IsTopologicalBasis {U : Set X | IsClopen U}) :
    IsEmbedding (boolCoord X) := by
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.1 continuous_boolCoord) ?_⟩, ?_⟩
  · refine (le_generateFrom fun U hU => ?_).trans_eq hB.eq_generateFrom.symm
    rw [show U = boolCoord X ⁻¹' {g | g ⟨U, hU⟩ = Multiplicative.ofAdd 1} from
      (preimage_boolCoord ⟨U, hU⟩).symm]
    have hc : Continuous fun g : {U : Set X // IsClopen U} → Multiplicative (ZMod 2) =>
        g ⟨U, hU⟩ := continuous_apply _
    have ho : IsOpen {g : {U : Set X // IsClopen U} → Multiplicative (ZMod 2) |
        g ⟨U, hU⟩ = Multiplicative.ofAdd 1} :=
      (isOpen_discrete {Multiplicative.ofAdd (1 : ZMod 2)}).preimage hc
    exact isOpen_induced ho
  · intro x y hxy
    by_contra hne
    obtain ⟨U, hU, hxU, hUy⟩ := hB.isOpen_iff.1 (isOpen_compl_singleton (x := y)) x hne
    have h := congrFun hxy ⟨U, hU⟩
    have hyU : y ∈ U := by
      have hx : boolCoord X x ⟨U, hU⟩ = Multiplicative.ofAdd 1 := by
        simpa using (Set.ext_iff.1 (preimage_boolCoord ⟨U, hU⟩) x).2 hxU
      exact (Set.ext_iff.1 (preimage_boolCoord ⟨U, hU⟩) y).1 (h.symm.trans hx)
    exact hUy hyU rfl

/-- If the clopen sets of a Hausdorff space `X` form a basis, then `boolEmbed` is an embedding of
`X` into the topological group `BoolGroup X`. -/
theorem isEmbedding_boolEmbed [T2Space X] (hB : IsTopologicalBasis {U : Set X | IsClopen U}) :
    IsEmbedding (boolEmbed X) :=
  (isEmbedding_boolCoord hB).codRestrict _ _

/-- A countable space is countably tight. -/
lemma countablyTightSpace_of_countable (Y : Type) [TopologicalSpace Y] [Countable Y] :
    CountablyTightSpace Y :=
  ⟨fun A _ hx => ⟨A, subset_rfl, A.to_countable, hx⟩⟩

/-- Approximation failures transfer along an embedding. Let `j : X → Y` be an embedding and `p`
a point in the closure of `X \ {p}` that is not in the closure of any subset of `X \ {p}` with
the property `Q`. If `Q` holds for the preimage under `j` of every set with the property `P`,
then `Y` is not an `AP`-space for `P`. -/
theorem not_isAPFor_of_isEmbedding {Y : Type} [TopologicalSpace Y] {j : X → Y}
    (hj : IsEmbedding j) (P : Set Y → Prop) (Q : Set X → Prop)
    (hPQ : ∀ C : Set Y, P C → Q (j ⁻¹' C)) {p : X} (h1 : p ∈ closure ({p}ᶜ : Set X))
    (h2 : ∀ D ⊆ ({p}ᶜ : Set X), Q D → p ∉ closure D) : ¬ IsAPFor P := by
  intro hAP
  have hcl : j p ∈ closure (j '' ({p}ᶜ : Set X)) := by
    rw [hj.closure_eq_preimage_closure_image] at h1
    exact h1
  have hnot : j p ∉ j '' ({p}ᶜ : Set X) := by
    rintro ⟨y, hy, hjy⟩
    exact hy (hj.injective hjy)
  obtain ⟨C, hCB, hPC, hpC⟩ := hAP _ _ ⟨hcl, hnot⟩
  refine h2 (j ⁻¹' C) ?_ (hPQ C hPC) ?_
  · intro y hy
    obtain ⟨z, hz, hjz⟩ := hCB hy
    rwa [← hj.injective hjz]
  · rw [hj.closure_eq_preimage_closure_image, image_preimage_eq_of_subset
      (hCB.trans (image_subset_range _ _))]
    exact hpC

/-- Discreteness pulls back along an embedding. -/
lemma isDiscrete_preimage {Y : Type} [TopologicalSpace Y] {j : X → Y} (hj : IsEmbedding j)
    {C : Set Y} (hC : IsDiscrete C) : IsDiscrete (j ⁻¹' C) := by
  have := hC.to_subtype
  exact ⟨(hj.restrictPreimage C).discreteTopology⟩

/-- Metrizability pulls back along an embedding. -/
lemma metrizableSpace_preimage {Y : Type} [TopologicalSpace Y] {j : X → Y} (hj : IsEmbedding j)
    {C : Set Y} (hC : MetrizableSpace C) : MetrizableSpace (j ⁻¹' C) :=
  (hj.restrictPreimage C).metrizableSpace

variable [T2Space X]

/-- Under the hypotheses on `p`, the countable Hausdorff topological group `BoolGroup X` is not an
`AD`-space. -/
theorem not_isAPFor_isDiscrete_boolGroup (hB : IsTopologicalBasis {U : Set X | IsClopen U})
    {p : X} (h1 : p ∈ closure ({p}ᶜ : Set X))
    (h2 : ∀ D ⊆ ({p}ᶜ : Set X), IsDiscrete D → p ∉ closure D) :
    ¬ IsAPFor (fun C : Set (BoolGroup X) => IsDiscrete C) :=
  not_isAPFor_of_isEmbedding (isEmbedding_boolEmbed hB) _ _
    (fun _ hC => isDiscrete_preimage (isEmbedding_boolEmbed hB) hC) h1 h2

/-- Under the hypotheses on `p`, and if every metrizable subspace of `X` is discrete, the
countable Hausdorff topological group `BoolGroup X` is not an `AM`-space. -/
theorem not_isAPFor_metrizableSpace_boolGroup (hB : IsTopologicalBasis {U : Set X | IsClopen U})
    {p : X} (h1 : p ∈ closure ({p}ᶜ : Set X))
    (h2 : ∀ D ⊆ ({p}ᶜ : Set X), IsDiscrete D → p ∉ closure D)
    (h3 : ∀ C : Set X, MetrizableSpace C → IsDiscrete C) :
    ¬ IsAPFor (fun C : Set (BoolGroup X) => MetrizableSpace ↥C) :=
  not_isAPFor_of_isEmbedding (isEmbedding_boolEmbed hB) _ _
    (fun _ hC => h3 _ (metrizableSpace_preimage (isEmbedding_boolEmbed hB) hC)) h1 h2

variable [Countable X]

/-- A countable Hausdorff space with a clopen basis and a point `p` as above gives a negative
answer to `LvivCountablyTightGroupIsAdSpace`. -/
theorem not_lvivCountablyTightGroupIsAdSpace_of
    (hB : IsTopologicalBasis {U : Set X | IsClopen U})
    {p : X} (h1 : p ∈ closure ({p}ᶜ : Set X))
    (h2 : ∀ D ⊆ ({p}ᶜ : Set X), IsDiscrete D → p ∉ closure D) :
    ¬ LvivCountablyTightGroupIsAdSpace := fun h =>
  not_isAPFor_isDiscrete_boolGroup hB h1 h2
    (h (BoolGroup X) inferInstance inferInstance (countablyTightSpace_of_countable _))

/-- A countable Hausdorff space with a clopen basis, in which every metrizable subspace is
discrete, with a point `p` as above gives a negative answer to
`LvivCountablyTightGroupIsAmSpace`. -/
theorem not_lvivCountablyTightGroupIsAmSpace_of
    (hB : IsTopologicalBasis {U : Set X | IsClopen U})
    {p : X} (h1 : p ∈ closure ({p}ᶜ : Set X))
    (h2 : ∀ D ⊆ ({p}ᶜ : Set X), IsDiscrete D → p ∉ closure D)
    (h3 : ∀ C : Set X, MetrizableSpace C → IsDiscrete C) :
    ¬ LvivCountablyTightGroupIsAmSpace := fun h =>
  not_isAPFor_metrizableSpace_boolGroup hB h1 h2 h3
    (h (BoolGroup X) inferInstance inferInstance (countablyTightSpace_of_countable _))

end TopologyByExample.OpenProblems.Solutions.TbeOp2238

end
end _Consolidated_005

-- Source: TbeOp2688.lean
section _Consolidated_006

/-!
# TBE-OP-2688: an open compact image of an `ℵ₀`-space that is not an `ℵ₀`-space

We disprove `Opit2Ch57To70.LinOpenCompactImageAlephZeroSpaceIsAlephZero`. The target `Y` is a
countable space with one non-isolated point, to which the nodes along each branch of the binary
tree converge; the neighbourhoods of that point separate each branch from the siblings of its
nodes, so no countable family is a k-network. The domain `X` replaces each node of level `n` by
`n + 1` isolated points, with apex neighbourhoods that may omit finitely many selector graphs;
every compact subset of `X` is finite, so the singletons form a countable k-network. The
projection `X → Y` is continuous, open and finite-to-one, and both spaces are regular `T₁`.

The construction was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2688

private abbrev Branch := ℕ → Bool

private abbrev Node := ℕ × Finset ℕ × Bool

private def bitPrefix (r : Branch) (n : ℕ) := (Finset.range n).filter fun k => r k = true

private lemma bitPrefix_eq_iff (r s : Branch) (n : ℕ) :
    bitPrefix r n = bitPrefix s n ↔ ∀ k < n, r k = s k := by
  constructor
  · intro he k hk
    have hmem : k ∈ bitPrefix r n ↔ k ∈ bitPrefix s n := he ▸ Iff.rfl
    simpa only [bitPrefix, Finset.mem_filter, Finset.mem_range, hk, true_and,
        Bool.coe_iff_coe] using hmem
  · intro h
    ext k
    by_cases hk : k < n
    · simp only [bitPrefix, Finset.mem_filter, Finset.mem_range, hk, h k hk, true_and]
    · simp only [bitPrefix, Finset.mem_filter, Finset.mem_range, hk, false_and]

private def node (r : Branch) (n : ℕ) : Node := (n, bitPrefix r n, r n)

private def sibling (r : Branch) (n : ℕ) : Node := (n, bitPrefix r n, !(r n))

private abbrev Y := Option Node

private def branchFilter : Filter Y := ⨆ r : Branch, map (fun n => some (node r n)) atTop

private instance : TopologicalSpace Y := nhdsAdjoint none branchFilter

private lemma openY {U : Set Y} :
    IsOpen U ↔ (none ∈ U → ∀ r : Branch, ∀ᶠ n in atTop, some (node r n) ∈ U) := by
  change (none ∈ U → U ∈ branchFilter) ↔ _
  simp only [branchFilter, Filter.mem_iSup]
  rfl

private lemma apex_t1 {D : Type*} (f : Filter (Option D))
    (h : ∀ d : D, {some d}ᶜ ∈ f) : @T1Space _ (nhdsAdjoint none f) := by
  let := nhdsAdjoint (none : Option D) f
  constructor
  intro x
  apply isOpen_compl_iff.mp
  cases x with
  | none => exact fun hn => False.elim (hn rfl)
  | some d => exact fun _ => h d

private lemma apex_regular {D : Type*} (f : Filter (Option D))
    (h : @T1Space _ (nhdsAdjoint none f)) : @RegularSpace _ (nhdsAdjoint none f) := by
  let := nhdsAdjoint (none : Option D) f
  let := h
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hU
  cases x with
  | none =>
    obtain ⟨V, hVU, ho, hv⟩ := mem_nhds_iff.mp hU
    exact ⟨V, ho.mem_nhds hv, isOpen_compl_iff.mp (fun hn => False.elim (hn hv)), hVU⟩
  | some d =>
    exact ⟨{some d}, (isOpen_singleton_nhdsAdjoint f (by simp)).mem_nhds rfl,
      isClosed_singleton, singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩

private instance : T1Space Y := apex_t1 branchFilter fun d => by
  change {some d}ᶜ ∈ ⨆ r : Branch, map (fun n => some (node r n)) atTop
  rw [Filter.mem_iSup]
  intro r
  apply eventually_atTop.mpr
  refine ⟨d.1 + 1, fun n hn he => ?_⟩
  have heq : n = d.1 := congrArg Prod.fst (Option.some.inj he)
  omega

private instance : RegularSpace Y := apex_regular branchFilter inferInstance

private def K (r : Branch) : Set Y := insert none (range fun n => some (node r n))

private def U (r : Branch) : Set Y := (range fun n => some (sibling r n))ᶜ

private lemma compact_K (r : Branch) : IsCompact (K r) := by
  apply Tendsto.isCompact_insert_range
  change map _ atTop ≤ @nhds _ (nhdsAdjoint none branchFilter) none
  rw [nhds_nhdsAdjoint_same]
  exact le_sup_of_le_right (le_iSup (fun s : Branch => map (fun n => some (node s n)) atTop) r)

private lemma node_not_own_sibling (r : Branch) (m n : ℕ) : node r n ≠ sibling r m := by
  intro h
  obtain rfl : n = m := congrArg Prod.fst h
  have he := congrArg (fun x : Node => x.2.2) h
  simp only [node, sibling, Bool.eq_not_self] at he

private lemma K_subset_U (r : Branch) : K r ⊆ U r := by
  rintro y (rfl | ⟨n, rfl⟩) ⟨m, he⟩
  · cases he
  · exact node_not_own_sibling r m n (Option.some.inj he.symm)

private lemma open_U (r : Branch) : IsOpen (U r) := by
  apply openY.mpr
  intro _ s
  by_cases hrs : r = s
  · subst s
    exact Eventually.of_forall fun n ⟨m, he⟩ => node_not_own_sibling r m n (Option.some.inj he.symm)
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hrs
  filter_upwards [eventually_ge_atTop (k + 1)] with n hn
  rintro ⟨m, he⟩
  have e := Option.some.inj he
  obtain rfl : m = n := congrArg Prod.fst e
  have ep := congrArg (fun x : Node => x.2.1) e
  exact hk ((bitPrefix_eq_iff r s m).mp ep k (by omega))

private lemma cross {r s : Branch} (hrs : r ≠ s) : ∃ n, node r n = sibling s n := by
  classical
  have h := Function.ne_iff.mp hrs
  let k := Nat.find h
  have hk : r k ≠ s k := Nat.find_spec h
  have hp : bitPrefix r k = bitPrefix s k := (bitPrefix_eq_iff ..).mpr fun i hi =>
    not_ne_iff.mp (Nat.find_min h hi)
  refine ⟨k, ?_⟩
  simp only [node, sibling, hp, Prod.mk.injEq, true_and]
  cases hr : r k <;> cases hs : s k <;> simp_all

private lemma not_aleph_Y : ¬ IsAlephZeroSpace Y := by
  classical
  rintro ⟨_, _, P, hP, hnet⟩
  choose F hFP hK hU using fun r => hnet (K r) (U r) (compact_K r) (open_U r) (K_subset_U r)
  let A := {S : Set (Set Y) | S.Finite ∧ S ⊆ P}
  have : Countable A := (countable_ofPred_finite_subset hP).to_subtype
  let f (r : Branch) : A := ⟨F r, (F r).finite_toSet, fun _ => hFP r _⟩
  have : Uncountable Branch := uncountable_iff_forall_not_surjective.mpr fun g hg => by
    obtain ⟨n, hn⟩ := hg (fun i => !(g i i))
    have hc := congrFun hn n
    cases hb : g n n <;> simp_all
  apply not_injective_uncountable_countable f
  intro r s he
  by_contra hrs
  obtain ⟨n, hn⟩ := cross hrs
  have hsame : F r = F s := Finset.coe_injective (congrArg Subtype.val he)
  have hy := hK r (show some (node r n) ∈ K r from Or.inr ⟨n, rfl⟩)
  rw [hsame] at hy
  exact hU s hy ⟨n, congrArg some hn.symm⟩

private abbrev Sheet (t : Node) := Fin (t.1 + 1)

private abbrev Selector := ∀ t : Node, Sheet t

private abbrev X := Option (Σ t : Node, Sheet t)

private def proj : X → Y := Option.map Sigma.fst

private noncomputable def sheetFilter : Filter X := by
  classical
  exact {
    sets := {W | ∃ U ∈ branchFilter, ∃ S : Finset Selector, ∀ t i, some t ∈ U →
      (∀ s ∈ S, i ≠ s t) → some ⟨t, i⟩ ∈ W}
    univ_sets := ⟨univ, univ_mem, ∅, fun _ _ _ _ => trivial⟩
    sets_of_superset := by
      rintro V W ⟨U, hU, S, hS⟩ hVW
      exact ⟨U, hU, S, fun t i ht hi => hVW (hS t i ht hi)⟩
    inter_sets := by
      rintro V W ⟨U₁, hU₁, S₁, hS₁⟩ ⟨U₂, hU₂, S₂, hS₂⟩
      refine ⟨U₁ ∩ U₂, inter_mem hU₁ hU₂, S₁ ∪ S₂, ?_⟩
      intro t i ht hi
      exact ⟨hS₁ t i ht.1 (fun s hs => hi s (Finset.mem_union_left _ hs)),
        hS₂ t i ht.2 (fun s hs => hi s (Finset.mem_union_right _ hs))⟩ }

private noncomputable instance : TopologicalSpace X := nhdsAdjoint none sheetFilter

private lemma proj_surj : Surjective proj := by
  rintro (_ | t)
  · exact ⟨none, rfl⟩
  · exact ⟨some ⟨t, 0⟩, rfl⟩

private lemma proj_cont : Continuous proj := by
  apply continuous_def.mpr
  intro U hU hn
  exact ⟨U, hU hn, ∅, fun _ _ ht _ => ht⟩

private lemma proj_open : IsOpenMap proj := by
  classical
  intro W hW
  apply openY.mpr
  rintro ⟨x, hx, he⟩ r
  obtain rfl : x = none := by cases x <;> simp_all [proj]
  obtain ⟨U, hU, S, hS⟩ := hW hx
  have hevent : ∀ᶠ n in atTop, some (node r n) ∈ U :=
    (Filter.mem_iSup.mp hU) r
  filter_upwards [hevent, eventually_ge_atTop S.card] with n hn hsize
  let t := node r n
  let A := S.image (fun s => s t)
  have hcard : A.card < Fintype.card (Sheet t) := by
    calc
      A.card ≤ S.card := Finset.card_image_le
      _ < Fintype.card (Sheet t) := by simpa only [Sheet, node, Fintype.card_fin,
          Order.lt_add_one_iff, Nat.succ_eq_add_one, t] using Nat.lt_succ_of_le hsize
  obtain ⟨i, hi⟩ : ∃ i, i ∉ A := by
    by_contra! hfull
    rw [Finset.eq_univ_of_forall hfull, Finset.card_univ] at hcard
    exact hcard.false
  exact ⟨some ⟨t, i⟩, hS t i hn (fun s hs heq => hi (Finset.mem_image.mpr ⟨s, hs, heq.symm⟩)),
    rfl⟩

private lemma proj_finite (y : Y) : (proj ⁻¹' {y}).Finite := by
  cases y with
  | none =>
    apply (finite_singleton none).subset
    rintro (_ | ⟨t, i⟩) hx
    · rfl
    · cases hx
  | some t =>
    apply (finite_range (fun i : Sheet t => some (Sigma.mk t i))).subset
    rintro (_ | ⟨w, i⟩) hx
    · cases hx
    · obtain rfl : w = t := Option.some.inj hx
      exact ⟨i, rfl⟩

private instance : T1Space X := apex_t1 sheetFilter fun ⟨t, i⟩ => by
  classical
  have hU : IsOpen ({some t}ᶜ : Set Y) := isOpen_compl_iff.mpr isClosed_singleton
  refine ⟨{some t}ᶜ, hU (by simp), ∅, ?_⟩
  intro w j hw _ he
  cases he
  exact hw rfl

private instance : RegularSpace X := apex_regular sheetFilter inferInstance

private def graph (s : Selector) : Set X := range fun t => some (Sigma.mk t (s t))

private lemma graph_closed (s : Selector) : IsClosed (graph s) := by
  classical
  apply isOpen_compl_iff.mp
  intro _
  refine ⟨univ, univ_mem, {s}, ?_⟩
  rintro t i _ hi ⟨u, he⟩
  cases he
  exact hi s (by simp only [Finset.mem_singleton]) rfl

private lemma compact_finite {K : Set X} (hK : IsCompact K) : K.Finite := by
  classical
  let s (t : Node) : Sheet t :=
    if h : ∃ i, some (Sigma.mk t i) ∈ K then h.choose else 0
  have hs {t : Node} {i : Sheet t} (hi : some (Sigma.mk t i) ∈ K) :
      some (Sigma.mk t (s t)) ∈ K := by
    have hex : ∃ j, some (Sigma.mk t j) ∈ K := ⟨i, hi⟩
    simpa only [s, dite_eq_left hex] using hex.choose_spec
  have hc := hK.inter_right (graph_closed s)
  have hdisc : IsDiscrete (K ∩ graph s) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro x ⟨hx, ⟨t, rfl⟩⟩
    refine ⟨{some (Sigma.mk t (s t))}, isOpen_singleton_nhdsAdjoint sheetFilter (by simp), ?_⟩
    exact inter_eq_left.mpr (singleton_subset_iff.mpr ⟨hx, ⟨t, rfl⟩⟩)
  have hfin := (hc.finite hdisc).image proj
  apply Set.Finite.of_finite_fibers proj
  · apply (hfin.insert none).subset
    rintro _ ⟨x, hx, rfl⟩
    cases x with
    | none => exact Or.inl rfl
    | some p =>
      rcases p with ⟨t, i⟩
      exact Or.inr ⟨some ⟨t, s t⟩, ⟨hs hx, ⟨t, rfl⟩⟩, rfl⟩
  · exact fun y _ => (proj_finite y).subset inter_subset_right

private lemma aleph_X : IsAlephZeroSpace X := by
  classical
  refine ⟨inferInstance, inferInstance, range (fun x : X => {x}), countable_range _, ?_⟩
  intro K U hK _ hKU
  let F := (compact_finite hK).toFinset.image fun x => ({x} : Set X)
  have hF : (⋃ A ∈ F, A) = K := by ext x; simp only [Finset.mem_image, Finite.mem_toFinset,
      iUnion_exists, biUnion_and', iUnion_iUnion_eq_right, biUnion_of_singleton, F]
  refine ⟨F, ?_, hF.ge, hF ▸ hKU⟩
  intro A hA
  obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hA
  exact ⟨x, rfl⟩

/-- The finite-to-one open projection onto the binary tree fan refutes Lin's assertion. -/
theorem disproved : ¬ Opit2Ch57To70.LinOpenCompactImageAlephZeroSpaceIsAlephZero := by
  intro h
  exact not_aleph_Y (h X Y aleph_X inferInstance inferInstance proj proj_cont proj_open proj_surj
    (fun y => (proj_finite y).isCompact))

end TopologyByExample.OpenProblems.Solutions.TbeOp2688

end
end _Consolidated_006

-- Source: TbeOp2915.lean
section _Consolidated_007

/-!
# TBE-OP-2915: a zero-dimensional metacompact normal space without property `C`

We disprove `Opit2Ch57To70.FedorchukMetacompactFiniteDimIsC`, Fedorchuk's question (*Open
Problems in Topology II*, Chapter 58, Question 10) whether every weakly paracompact
(metacompact) finite-dimensional space is a `C`-space.

The witness is Michael's subspace of Bing's Example G (`BingExampleG.Michael`), which is normal,
`T₁` and metacompact. Its finite open covers have finite disjoint open refinements, obtained by
recording the index assigned to each principal point (`michael_dim_zero`). Repeating the open
cover by sets containing at most one principal point in every inning obstructs property `C`
(`michael_not_c`): a bounded-size compatibility argument for the finite patterns of basic
neighbourhoods produces two principal points in one member of a disjoint refinement.

Every `C`-space is screenable; by classical theorems of Bing (normal screenable spaces are
collectionwise normal) and of Michael and Nagami (metacompact collectionwise normal spaces are
paracompact), which are not formalized here, any normal metacompact non-paracompact
finite-dimensional space answers the question. The answer is elementary for the question as
printed. No published source recording this answer was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2915

open BingExampleG

private theorem isolated_open {S : Set Michael} (hS : ∀ r, mPoint r ∉ S) : IsOpen S := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  have hp : x.val ∉ range point := by
    rintro ⟨r, hr⟩
    exact hS r ((show x = mPoint r from Subtype.ext hr.symm) ▸ hx)
  exact ⟨Subtype.val ⁻¹' {x.val}, fun y hy ↦ (Subtype.ext hy : y = x) ▸ hx,
    (isOpen_singleton_of_not_principal hp).preimage continuous_subtypeVal, rfl⟩

/-- Every finite open cover of Michael's space has a finite disjoint open refinement. -/
theorem michael_dim_zero : OpenProblems.CoveringDimLe 0 Michael := by
  classical
  intro k U ho hc
  have hchoice (x : Michael) : ∃ i, x ∈ U i := mem_iUnion.mp (hc ▸ mem_univ x)
  choose idx hidx using hchoice
  let A (i : Fin k) : Coord := {r | idx (mPoint r) = i}
  let P (i : Fin k) := (Subtype.val ⁻¹' yes (A i) : Set Michael)
  have hP (i) : IsClopen (P i) := (isClopen_yes _).preimage continuous_subtypeVal
  let W (i : Fin k) := U i ∩ P i ∩ ⋂ j ∈ Finset.univ.erase i, (P j)ᶜ
  have hWo (i) : IsOpen (W i) := ((ho i).inter (hP i).isOpen).inter
    (isOpen_biInter_finset fun j _ ↦ (hP j).isClosed.isOpen_compl)
  have hw (r : ℝ) : mPoint r ∈ W (idx (mPoint r)) := by
    refine ⟨⟨hidx _, rfl⟩, mem_iInter₂.mpr fun j hj he ↦ ?_⟩
    exact Finset.ne_of_mem_erase hj (show idx (mPoint r) = j from he).symm
  have hpair {x : Michael} {i j} (hi : x ∈ W i) (hj : x ∈ W j) : i = j := by
    by_contra h
    exact mem_iInter₂.mp hi.2 j (Finset.mem_erase.mpr ⟨Ne.symm h, Finset.mem_univ _⟩) hj.1.2
  let E (i : Fin k) := {x | x ∉ ⋃ j, W j} ∩ {x | idx x = i}
  have hE (i) : IsOpen (E i) := isolated_open fun r hr ↦ hr.1 (mem_iUnion.mpr ⟨_, hw r⟩)
  refine ⟨k, fun i ↦ W i ∪ E i, fun i ↦ ⟨(hWo i).union (hE i), i, ?_⟩, ?_, ?_⟩
  · rintro x (hx | hx)
    · exact hx.1.1
    · exact (hx.2 : idx x = i) ▸ hidx x
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ ⋃ i, W i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, Or.inl hi⟩
    · exact mem_iUnion.mpr ⟨idx x, Or.inr ⟨hx, rfl⟩⟩
  · intro x
    apply ncard_le_one_iff_subsingleton.mpr
    rintro i (hi | hi) j (hj | hj)
    · exact hpair hi hj
    · exact (hj.1 (mem_iUnion.mpr ⟨_, hi⟩)).elim
    · exact (hi.1 (mem_iUnion.mpr ⟨_, hj⟩)).elim
    · exact hi.2.symm.trans hj.2

/-- Repeating one open cover of Michael's space already obstructs property C. -/
theorem michael_not_c : ¬ Opit2Ch57To70.IsCSpace Michael := by
  classical
  let U := {V : Set Michael | IsOpen V ∧ (mPoint ⁻¹' V).Subsingleton}
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases h : x.val ∈ range point
    · obtain ⟨r, hr⟩ := h
      let V : Set Michael := Subtype.val ⁻¹' yes {r}
      have hV (s : ℝ) : mPoint s ∈ V ↔ s = r := Iff.rfl
      exact mem_sUnion.mpr ⟨V, ⟨(isClopen_yes _).isOpen.preimage continuous_subtypeVal,
        fun a ha b hb ↦ (hV a).mp ha |>.trans ((hV b).mp hb).symm⟩,
        (show mPoint r = x from Subtype.ext hr) ▸ (hV r).mpr rfl⟩
    · refine mem_sUnion.mpr ⟨Subtype.val ⁻¹' {x.val},
        ⟨(isOpen_singleton_of_not_principal h).preimage continuous_subtypeVal, ?_⟩, rfl⟩
      exact fun a ha _ _ ↦ (h ⟨a, ha⟩).elim
  intro hC
  obtain ⟨V, hV, hcov⟩ := Classical.not_not.mp
    (hC (fun _ ↦ U) (fun _ ↦ ⟨fun _ h ↦ h.1, hc⟩))
  have hchoose (r : ℝ) : ∃ n, ∃ W ∈ V n, mPoint r ∈ W := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov ▸ mem_univ (mPoint r))
    exact ⟨n, mem_sUnion.mp hn⟩
  choose n W hW hr using hchoose
  choose f _ hsub using fun r ↦ (nhds_mPoint r).mem_iff.mp
    (((hV (n r)).1 (W r) (hW r)).1.mem_nhds (hr r))
  let tag (r : ℝ) := (n r, (f r).card)
  obtain ⟨k, hk⟩ : ∃ k, {r | tag r = k}.Infinite := by
    by_contra! h
    apply not_countable_univ (α := ℝ)
    exact (countable_iUnion fun k ↦ (h k).countable).mono fun r _ ↦
      mem_iUnion.mpr ⟨tag r, rfl⟩
  obtain ⟨x, hx⟩ := compatible_of_bounded (fun r ↦ (point r).support) k.2 hk f
    (fun r h ↦ le_of_eq (congrArg Prod.snd h))
  obtain ⟨r, hrx, s, hsx, hrs⟩ := hx.nontrivial
  have hnr : n r = k.1 := congrArg Prod.fst hrx.1
  have hns : n s = k.1 := congrArg Prod.fst hsx.1
  let y := truncate ⟨x⟩ (f r ∪ f s)
  have hy₁ : y ∈ W r := hsub r <| cyl_trans hrx.2
    (truncate_mem_cyl (Space.mk x) Finset.subset_union_left)
  have hy₂ : y ∈ W s := hsub s <| cyl_trans hsx.2
    (truncate_mem_cyl (Space.mk x) Finset.subset_union_right)
  have he : W r = W s := by
    by_contra hn
    exact disjoint_left.mp ((hV k.1).2 (hnr ▸ hW r) (hns ▸ hW s) hn) hy₁ hy₂
  obtain ⟨Z, hZ, hWZ⟩ := ((hV (n r)).1 (W r) (hW r)).2
  exact hrs (hZ.2 (hWZ (hr r)) (hWZ (he.symm ▸ hr s)))

/-- Michael's metacompact normal T₁ space has covering dimension zero and fails property C. -/
theorem disproved : ¬ Opit2Ch57To70.FedorchukMetacompactFiniteDimIsC :=
  fun h ↦ michael_not_c (h Michael inferInstance inferInstance inferInstance ⟨0, michael_dim_zero⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp2915

end
end _Consolidated_007

-- Source: TbeOp4110/Spectrum.lean
section _Consolidated_008

/-!
# The spectrum of the lattice of ICO sets

For a topological space `X`, the ICO sets of `X` (open sets meeting every compact open set in a
compact set) form a bounded lattice of sets under `∩` and `∪`. We build its spectrum `Sp X`: the
lattice homomorphisms to `Bool`, encoded as functions `Set X → Bool` that vanish off the ICO
sets, topologised by the basic sets `D U = {h | h U = true}`. We prove that `Sp X` is a spectral
space, that `e : X → Sp X`, `e x U = [x ∈ U]`, is a spectral map, and that every spectral map
from `X` to a spectral space factors uniquely through `e` by a spectral map. No hypothesis on
`X` is needed.

Compactness of `Sp X` comes from the compactness of the closed subspace of lattice
homomorphisms in the product `Bool ^ Set X`, whose topology is finer than that of `Sp X`. The
compact open sets of `Sp X` are exactly the sets `D U`. Given a spectral map `f : X → Z` to a
spectral space, the image of `h` is the generic point of the closed irreducible set obtained by
removing from `Z` every compact open `W` with `h (f ⁻¹' W) = false`.

The construction and argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4110

/-! ### ICO sets form a bounded lattice -/

section Ico

variable {X : Type} [TopologicalSpace X]

/-- The whole space is an ICO set. -/
theorem isIcoSet_univ : IsIcoSet (univ : Set X) :=
  ⟨isOpen_univ, fun Q hQ _ ↦ by simpa only [subset_univ, inf_of_le_right] using hQ⟩

/-- The empty set is an ICO set. -/
theorem isIcoSet_empty : IsIcoSet (∅ : Set X) :=
  ⟨isOpen_empty, fun _ _ _ ↦ by simp⟩

/-- The intersection of two ICO sets is an ICO set. -/
theorem isIcoSet_inter {U V : Set X} (hU : IsIcoSet U) (hV : IsIcoSet V) : IsIcoSet (U ∩ V) :=
  ⟨hU.1.inter hV.1, fun Q hQ hQo ↦ by
    rw [inter_assoc]; exact hU.2 _ (hV.2 Q hQ hQo) (hV.1.inter hQo)⟩

/-- The union of two ICO sets is an ICO set. -/
theorem isIcoSet_union {U V : Set X} (hU : IsIcoSet U) (hV : IsIcoSet V) : IsIcoSet (U ∪ V) :=
  ⟨hU.1.union hV.1, fun Q hQ hQo ↦ by
    rw [union_inter_distrib_right]; exact (hU.2 Q hQ hQo).union (hV.2 Q hQ hQo)⟩

/-- A property of sets containing `∅` and closed under binary unions holds for every finite
union of sets having it. -/
theorem finset_union {α ι : Type*} (P : Set α → Prop) (h0 : P ∅)
    (hu : ∀ A B, P A → P B → P (A ∪ B)) (s : ι → Set α) (hs : ∀ i, P (s i))
    (t : Finset ι) : P (⋃ i ∈ t, s i) := by
  classical
  refine Finset.induction_on t (by simpa using h0) ?_
  intro i t _ ih
  rw [Finset.set_biUnion_insert]
  exact hu _ _ (hs i) ih

end Ico

/-! ### Spectral spaces -/

section Spectral

variable {Z : Type} [TopologicalSpace Z]

/-- In a spectral space the ICO sets are exactly the compact open sets. -/
theorem isIcoSet_iff_of_spectral (hZ : IsSpectralSpace Z) {W : Set Z} :
    IsIcoSet W ↔ IsCompact W ∧ IsOpen W := by
  obtain ⟨-, hcpt, -, hint⟩ := hZ
  exact ⟨fun h ↦ ⟨by simpa using h.2 univ isCompact_univ isOpen_univ, h.1⟩,
    fun h ↦ ⟨h.2, fun Q hQ hQo ↦ hint _ _ h.1 h.2 hQ hQo⟩⟩

/-- In a spectral space, two points lying in the same compact open sets are equal. -/
theorem eq_of_forall_compactOpen (hZ : IsSpectralSpace Z) {a b : Z}
    (h : ∀ W : Set Z, IsCompact W → IsOpen W → (a ∈ W ↔ b ∈ W)) : a = b := by
  obtain ⟨hsob, -, ⟨B, hB, hBc⟩, -⟩ := hZ
  have hab : closure ({a} : Set Z) = closure {b} :=
    inseparable_iff_closure_eq.1
      (hB.inseparable_iff.2 fun s hs ↦ h s (hBc s hs).1 (hBc s hs).2)
  obtain ⟨z, -, hz⟩ := hsob (closure {b}) isClosed_closure isIrreducible_singleton.closure
  exact (hz a hab).trans (hz b rfl).symm

end Spectral

/-! ### The spectrum -/

variable {X : Type} [TopologicalSpace X]

/-- A function `Set X → Bool` is a *point* if it vanishes off the ICO sets and restricts to a
bounded lattice homomorphism on the ICO sets. -/
structure IsPt (h : Set X → Bool) : Prop where
  /-- Only ICO sets take the value `true`. -/
  supp : ∀ U, h U = true → IsIcoSet U
  /-- The empty set goes to `false`. -/
  empty : h ∅ = false
  /-- The whole space goes to `true`. -/
  univ : h univ = true
  /-- Meets are preserved. -/
  inter : ∀ U V, IsIcoSet U → IsIcoSet V → h (U ∩ V) = (h U && h V)
  /-- Joins are preserved. -/
  union : ∀ U V, IsIcoSet U → IsIcoSet V → h (U ∪ V) = (h U || h V)

/-- The spectrum of the lattice of ICO sets of `X`. -/
@[ext]
structure Sp (X : Type) [TopologicalSpace X] : Type where
  /-- The underlying function. -/
  val : Set X → Bool
  /-- It is a point. -/
  prop : IsPt val

/-- The basic open set of points sending `U` to `true`. -/
def D (U : Set X) : Set (Sp X) := {y | y.val U = true}

/-- The spectral topology, generated by the basic sets `D U`. -/
instance : TopologicalSpace (Sp X) := generateFrom (range D)

/-- Membership in a basic set. -/
theorem mem_D {U : Set X} {y : Sp X} : y ∈ D U ↔ y.val U = true := Iff.rfl

/-- `D` sends `∅` to `∅`. -/
theorem D_empty : D (∅ : Set X) = ∅ := by
  ext y; simp only [mem_D, y.prop.empty, Bool.false_eq_true, mem_empty_iff_false]

/-- `D` sends the whole space to the whole space. -/
theorem D_univ : D (univ : Set X) = univ := by
  ext y; simp only [mem_D, y.prop.univ, mem_univ]

/-- `D` vanishes off the ICO sets. -/
theorem D_of_not {U : Set X} (hU : ¬ IsIcoSet U) : D U = ∅ := by
  ext y; simp only [mem_D, mem_empty_iff_false, iff_false]
  exact fun h ↦ hU (y.prop.supp U h)

/-- `D` preserves meets of ICO sets. -/
theorem D_inter {U V : Set X} (hU : IsIcoSet U) (hV : IsIcoSet V) :
    D U ∩ D V = D (U ∩ V) := by
  ext y; simp only [mem_inter_iff, mem_D, y.prop.inter U V hU hV, Bool.and_eq_true]

/-- `D` preserves joins of ICO sets. -/
theorem D_union {U V : Set X} (hU : IsIcoSet U) (hV : IsIcoSet V) :
    D U ∪ D V = D (U ∪ V) := by
  ext y; simp only [mem_union, mem_D, y.prop.union U V hU hV, Bool.or_eq_true]

/-- The basic sets form a basis of the spectral topology. -/
theorem isTopologicalBasis_D : IsTopologicalBasis (range (D (X := X))) where
  exists_subset_inter := by
    rintro _ ⟨U, rfl⟩ _ ⟨V, rfl⟩ y ⟨hU, hV⟩
    have h := D_inter (y.prop.supp U hU) (y.prop.supp V hV)
    exact ⟨D (U ∩ V), ⟨_, rfl⟩, by rw [← h]; exact ⟨hU, hV⟩, h.symm.subset⟩
  sUnion_eq := sUnion_eq_univ_iff.2 fun y ↦ ⟨D univ, ⟨_, rfl⟩, y.prop.univ⟩
  eq_generateFrom := rfl

/-- Basic sets are open. -/
theorem isOpen_D (U : Set X) : IsOpen (D U) := isTopologicalBasis_D.isOpen ⟨U, rfl⟩

instance : T0Space (Sp X) := by
  rw [t0Space_iff_inseparable]
  intro x y h
  rw [isTopologicalBasis_D.inseparable_iff] at h
  ext U
  exact Bool.eq_iff_iff.2 (h _ ⟨U, rfl⟩)

/-- The points form a closed subset of the product `Bool ^ Set X`. -/
theorem isClosed_setOf_isPt : IsClosed {h : Set X → Bool | IsPt h} := by
  have e : {h : Set X → Bool | IsPt h} =
      (⋂ U, ⋂ (_ : ¬ IsIcoSet U), {h : Set X → Bool | h U = false}) ∩
        {h | h ∅ = false} ∩ {h | h univ = true} ∩
        (⋂ U, ⋂ V, ⋂ (_ : IsIcoSet U ∧ IsIcoSet V), {h | h (U ∩ V) = (h U && h V)}) ∩
        (⋂ U, ⋂ V, ⋂ (_ : IsIcoSet U ∧ IsIcoSet V), {h | h (U ∪ V) = (h U || h V)}) := by
    ext h
    simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter]
    constructor
    · intro hp
      refine ⟨⟨⟨⟨fun U hU ↦ ?_, hp.empty⟩, hp.univ⟩, fun U V hUV ↦ hp.inter U V hUV.1 hUV.2⟩,
        fun U V hUV ↦ hp.union U V hUV.1 hUV.2⟩
      cases hhU : h U
      · rfl
      · exact absurd (hp.supp U hhU) hU
    · rintro ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩
      refine ⟨fun U hU ↦ ?_, h2, h3, fun U V hU hV ↦ h4 U V ⟨hU, hV⟩,
        fun U V hU hV ↦ h5 U V ⟨hU, hV⟩⟩
      by_contra hn
      rw [h1 U hn] at hU
      exact Bool.false_ne_true hU
  rw [e]
  have hc : ∀ U : Set X, Continuous fun h : Set X → Bool ↦ h U := fun U ↦ continuous_apply U
  refine ((((isClosed_iInter fun U ↦ isClosed_iInter fun _ ↦
    isClosed_eq (hc U) continuous_const).inter (isClosed_eq (hc _) continuous_const)).inter
    (isClosed_eq (hc _) continuous_const)).inter ?_).inter ?_
  · exact isClosed_iInter fun U ↦ isClosed_iInter fun V ↦ isClosed_iInter fun _ ↦
      isClosed_eq (hc _) ((continuous_of_discreteTopology
        (f := fun p : Bool × Bool ↦ p.1 && p.2)).comp ((hc U).prodMk (hc V)))
  · exact isClosed_iInter fun U ↦ isClosed_iInter fun V ↦ isClosed_iInter fun _ ↦
      isClosed_eq (hc _) ((continuous_of_discreteTopology
        (f := fun p : Bool × Bool ↦ p.1 || p.2)).comp ((hc U).prodMk (hc V)))

/-- The identity from the product-topology subspace of points to the spectrum. -/
def toSp (h : {h : Set X → Bool | IsPt h}) : Sp X := ⟨h.val, h.property⟩

/-- The identity from the product topology to the spectral topology is continuous. -/
theorem continuous_toSp : Continuous (toSp (X := X)) := by
  refine isTopologicalBasis_D.continuous_iff.2 ?_
  rintro _ ⟨U, rfl⟩
  have := (isOpen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply U).comp (continuous_subtypeVal (p := fun h : Set X → Bool ↦ IsPt h)))
  exact this

/-- Basic sets are compact. -/
theorem isCompact_D (U : Set X) : IsCompact (D U) := by
  have : CompactSpace {h : Set X → Bool | IsPt h} :=
    isCompact_iff_compactSpace.1 isClosed_setOf_isPt.isCompact
  have hc : IsClosed ((fun h : {h : Set X → Bool | IsPt h} ↦ h.val U) ⁻¹' {true}) :=
    (isClosed_discrete _).preimage ((continuous_apply U).comp continuous_subtypeVal)
  convert hc.isCompact.image continuous_toSp using 1
  ext y
  exact ⟨fun hy ↦ ⟨⟨y.val, y.prop⟩, hy, rfl⟩, by rintro ⟨h, hh, rfl⟩; exact hh⟩

instance : CompactSpace (Sp X) := ⟨by simpa only [D_univ] using isCompact_D (univ : Set X)⟩

/-- Every compact open set of the spectrum is a basic set `D U` with `U` an ICO set. -/
theorem exists_eq_D {O : Set (Sp X)} (hc : IsCompact O) (ho : IsOpen O) :
    ∃ U, IsIcoSet U ∧ O = D U := by
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover
    (fun i : {U : Set X // IsIcoSet U ∧ D U ⊆ O} ↦ D i.val) (fun i ↦ isOpen_D _) (by
      intro y hy
      obtain ⟨_, ⟨U, rfl⟩, hyU, hUO⟩ := isTopologicalBasis_D.exists_subset_of_mem_open hy ho
      exact mem_iUnion.2 ⟨⟨U, y.prop.supp U hyU, hUO⟩, hyU⟩)
  obtain ⟨U, hU, hUe⟩ := finset_union (fun A ↦ ∃ U, IsIcoSet U ∧ A = D U)
    ⟨∅, isIcoSet_empty, D_empty.symm⟩
    (by
      rintro _ _ ⟨U, hU, rfl⟩ ⟨V, hV, rfl⟩
      exact ⟨U ∪ V, isIcoSet_union hU hV, D_union hU hV⟩)
    (fun i : {U : Set X // IsIcoSet U ∧ D U ⊆ O} ↦ D i.val)
    (fun i ↦ ⟨i.val, i.property.1, rfl⟩) t
  refine ⟨U, hU, Subset.antisymm (ht.trans hUe.subset) ?_⟩
  rw [← hUe]
  exact iUnion₂_subset fun i _ ↦ i.property.2

/-- The spectrum is a sober space. -/
theorem isSoberSpace_Sp : IsSoberSpace (Sp X) := by
  classical
  intro C hC hirr
  let g : Set X → Bool := fun U ↦ decide (C ∩ D U).Nonempty
  have hpt : IsPt g :=
    { supp := fun U hU ↦ by
        obtain ⟨y, -, hy⟩ := of_decide_eq_true hU
        exact y.prop.supp U hy
      empty := by simp only [D_empty, empty_subset, inf_of_le_right, Set.not_nonempty_empty,
          decide_false, g]
      univ := by simpa only [D_univ, subset_univ, inf_of_le_left, decide_eq_true_eq,
          g] using hirr.nonempty
      inter := fun U V hU hV ↦ by
        change decide (C ∩ D (U ∩ V)).Nonempty = (decide _ && decide _)
        rw [← D_inter hU hV, Bool.eq_iff_iff]
        simp only [Bool.and_eq_true, decide_eq_true_eq]
        exact ⟨fun ⟨y, hy, h1, h2⟩ ↦ ⟨⟨y, hy, h1⟩, ⟨y, hy, h2⟩⟩,
          fun ⟨h1, h2⟩ ↦ hirr.2 _ _ (isOpen_D U) (isOpen_D V) h1 h2⟩
      union := fun U V hU hV ↦ by
        change decide (C ∩ D (U ∪ V)).Nonempty = (decide _ || decide _)
        rw [← D_union hU hV, Bool.eq_iff_iff]
        simp only [Bool.or_eq_true, decide_eq_true_eq, inter_union_distrib_left,
          union_nonempty] }
  let y0 : Sp X := ⟨g, hpt⟩
  have hmem : ∀ U, y0 ∈ D U ↔ (C ∩ D U).Nonempty := fun U ↦ decide_eq_true_iff
  have hy0 : y0 ∈ C := by
    by_contra hn
    obtain ⟨_, ⟨U, rfl⟩, hyU, hsub⟩ :=
      isTopologicalBasis_D.exists_subset_of_mem_open (show y0 ∈ Cᶜ from hn) hC.isOpen_compl
    obtain ⟨c, hc, hcU⟩ := (hmem U).1 hyU
    exact hsub hcU hc
  have hcl : closure {y0} = C := by
    refine Subset.antisymm (closure_minimal (singleton_subset_iff.2 hy0) hC) fun c hc ↦ ?_
    refine isTopologicalBasis_D.mem_closure_iff.2 ?_
    rintro _ ⟨U, rfl⟩ hcU
    exact ⟨y0, (hmem U).2 ⟨c, hc, hcU⟩, rfl⟩
  exact ⟨y0, hcl, fun y hy ↦ (inseparable_iff_closure_eq.2 (hy.trans hcl.symm)).eq⟩

/-- The spectrum is a spectral space. -/
theorem isSpectralSpace_Sp : IsSpectralSpace (Sp X) := by
  refine ⟨isSoberSpace_Sp, inferInstance, ⟨range D, isTopologicalBasis_D, ?_⟩, ?_⟩
  · rintro _ ⟨U, rfl⟩
    exact ⟨isCompact_D U, isOpen_D U⟩
  · intro O O' hc ho hc' ho'
    obtain ⟨U, hU, rfl⟩ := exists_eq_D hc ho
    obtain ⟨V, hV, rfl⟩ := exists_eq_D hc' ho'
    rw [D_inter hU hV]
    exact isCompact_D _

/-! ### The map `e` -/

open scoped Classical in
/-- The canonical map `X → Sp X`: `e x` sends an ICO set to `true` iff it contains `x`. -/
noncomputable def e (x : X) : Sp X where
  val U := decide (x ∈ U ∧ IsIcoSet U)
  prop :=
    { supp := fun _ h ↦ (of_decide_eq_true h).2
      empty := by simp only [mem_empty_iff_false, false_and, decide_false]
      univ := by simp only [decide_eq_true_eq]; exact ⟨mem_univ x, isIcoSet_univ⟩
      inter := fun U V hU hV ↦ by
        rw [Bool.eq_iff_iff]
        simp only [Bool.and_eq_true, decide_eq_true_eq, mem_inter_iff]
        exact ⟨fun ⟨⟨a, b⟩, _⟩ ↦ ⟨⟨a, hU⟩, ⟨b, hV⟩⟩,
          fun ⟨⟨a, _⟩, ⟨b, _⟩⟩ ↦ ⟨⟨a, b⟩, isIcoSet_inter hU hV⟩⟩
      union := fun U V hU hV ↦ by
        rw [Bool.eq_iff_iff]
        simp only [Bool.or_eq_true, decide_eq_true_eq, mem_union]
        exact ⟨fun ⟨h, _⟩ ↦ h.imp (fun a ↦ ⟨a, hU⟩) (fun a ↦ ⟨a, hV⟩),
          fun h ↦ ⟨h.imp And.left And.left, isIcoSet_union hU hV⟩⟩ }

/-- The value of `e x` at a set. -/
theorem e_val (x : X) (U : Set X) : (e x).val U = true ↔ x ∈ U ∧ IsIcoSet U := by
  simp only [e, decide_eq_true_eq]

/-- The preimage of `D U` under `e` is `U`, for an ICO set `U`. -/
theorem preimage_e_D {U : Set X} (hU : IsIcoSet U) : e ⁻¹' D U = U := by
  ext x
  exact (e_val x U).trans (and_iff_left hU)

/-- The canonical map is spectral. -/
theorem isSpectralMap_e : Opit2Ch57To70.IsSpectralMap (e (X := X)) := by
  refine ⟨isTopologicalBasis_D.continuous_iff.2 ?_, fun W hW ↦ ?_⟩
  · rintro _ ⟨U, rfl⟩
    by_cases hU : IsIcoSet U
    · rw [preimage_e_D hU]; exact hU.1
    · rw [D_of_not hU, preimage_empty]; exact isOpen_empty
  · obtain ⟨hc, ho⟩ := (isIcoSet_iff_of_spectral isSpectralSpace_Sp).1 hW
    obtain ⟨U, hU, rfl⟩ := exists_eq_D hc ho
    rw [preimage_e_D hU]
    exact hU

/-! ### The universal property -/

section Lift

variable {Z : Type} [TopologicalSpace Z]

/-- A point of the spectrum is monotone on ICO sets. -/
theorem val_mono (y : Sp X) {A B : Set X} (hA : IsIcoSet A) (hB : IsIcoSet B) (hAB : A ⊆ B)
    (h : y.val A = true) : y.val B = true := by
  have := y.prop.union A B hA hB
  rw [union_eq_right.2 hAB] at this
  rw [this, h, Bool.true_or]

/-- Preimages of compact open sets under a spectral map to a spectral space are ICO sets. -/
theorem preimage_isIcoSet (hZ : IsSpectralSpace Z) {f : X → Z} (hf : Opit2Ch57To70.IsSpectralMap f)
    {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W) : IsIcoSet (f ⁻¹' W) :=
  hf.2 W ((isIcoSet_iff_of_spectral hZ).2 ⟨hW, hWo⟩)

/-- The closed set attached to a point `y` of the spectrum and a map `f : X → Z`: the
complement of the union of the compact open sets `W` with `y (f ⁻¹' W) = false`. -/
def F (f : X → Z) (y : Sp X) : Set Z :=
  (⋃₀ {W | IsCompact W ∧ IsOpen W ∧ y.val (f ⁻¹' W) = false})ᶜ

/-- The set `F f y` is closed. -/
theorem isClosed_F (f : X → Z) (y : Sp X) : IsClosed (F f y) :=
  (isOpen_sUnion (s := {W | IsCompact W ∧ IsOpen W ∧ y.val (f ⁻¹' W) = false})
    fun _ hW ↦ hW.2.1).isClosed_compl

/-- A compact open set containing a point of `F f y` is sent to `true`. -/
theorem val_of_mem_F {f : X → Z} {y : Sp X} {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W)
    {a : Z} (haF : a ∈ F f y) (haW : a ∈ W) : y.val (f ⁻¹' W) = true := by
  by_contra hn
  exact haF ⟨W, ⟨hW, hWo, Bool.not_eq_true _ ▸ hn⟩, haW⟩

/-- A compact open set sent to `true` meets `F f y`. -/
theorem nonempty_F_inter (hZ : IsSpectralSpace Z) {f : X → Z} (hf : Opit2Ch57To70.IsSpectralMap f)
    (y : Sp X) {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W)
    (hy : y.val (f ⁻¹' W) = true) : (F f y ∩ W).Nonempty := by
  by_contra hne
  have hsub : W ⊆ ⋃ i : {V : Set Z // IsCompact V ∧ IsOpen V ∧ y.val (f ⁻¹' V) = false},
      i.val := by
    intro z hz
    by_contra hz'
    refine hne ⟨z, ?_, hz⟩
    rintro ⟨V, hV, hzV⟩
    exact hz' (mem_iUnion.2 ⟨⟨V, hV⟩, hzV⟩)
  obtain ⟨t, ht⟩ := hW.elim_finite_subcover _ (fun i ↦ i.property.2.1) hsub
  obtain ⟨hVc, hVo, hVf⟩ := finset_union
    (fun V ↦ IsCompact V ∧ IsOpen V ∧ y.val (f ⁻¹' V) = false)
    ⟨isCompact_empty, isOpen_empty, by rw [preimage_empty]; exact y.prop.empty⟩
    (fun A B ⟨hA, hAo, hAf⟩ ⟨hB, hBo, hBf⟩ ↦ ⟨hA.union hB, hAo.union hBo, by
      rw [preimage_union, y.prop.union _ _ (preimage_isIcoSet hZ hf hA hAo)
        (preimage_isIcoSet hZ hf hB hBo), hAf, hBf]; rfl⟩)
    (fun i ↦ i.val) (fun i ↦ i.property) t
  have := val_mono y (preimage_isIcoSet hZ hf hW hWo) (preimage_isIcoSet hZ hf hVc hVo)
    (preimage_mono ht) hy
  rw [hVf] at this
  exact Bool.false_ne_true this

/-- The set `F f y` is irreducible. -/
theorem isIrreducible_F (hZ : IsSpectralSpace Z) {f : X → Z} (hf : Opit2Ch57To70.IsSpectralMap f)
    (y : Sp X) : IsIrreducible (F f y) := by
  have : CompactSpace Z := hZ.2.1
  obtain ⟨B, hB, hBc⟩ := hZ.2.2.1
  refine ⟨?_, ?_⟩
  · obtain ⟨z, hz, -⟩ := nonempty_F_inter hZ hf y isCompact_univ isOpen_univ
      (by rw [preimage_univ]; exact y.prop.univ)
    exact ⟨z, hz⟩
  · rintro u v hu hv ⟨a, haF, hau⟩ ⟨b, hbF, hbv⟩
    obtain ⟨W1, hW1B, haW1, hW1u⟩ := hB.exists_subset_of_mem_open hau hu
    obtain ⟨W2, hW2B, hbW2, hW2v⟩ := hB.exists_subset_of_mem_open hbv hv
    have h1 := val_of_mem_F (hBc _ hW1B).1 (hBc _ hW1B).2 haF haW1
    have h2 := val_of_mem_F (hBc _ hW2B).1 (hBc _ hW2B).2 hbF hbW2
    have hc := hZ.2.2.2 _ _ (hBc _ hW1B).1 (hBc _ hW1B).2 (hBc _ hW2B).1 (hBc _ hW2B).2
    have h12 : y.val (f ⁻¹' (W1 ∩ W2)) = true := by
      rw [preimage_inter, y.prop.inter _ _ (preimage_isIcoSet hZ hf (hBc _ hW1B).1
        (hBc _ hW1B).2) (preimage_isIcoSet hZ hf (hBc _ hW2B).1 (hBc _ hW2B).2), h1, h2]
      rfl
    obtain ⟨z, hzF, hz1, hz2⟩ :=
      nonempty_F_inter hZ hf y hc ((hBc _ hW1B).2.inter (hBc _ hW2B).2) h12
    exact ⟨z, hzF, hW1u hz1, hW2v hz2⟩

/-- The factorisation of a spectral map `f : X → Z` through the spectrum: `lift y` is the
generic point of `F f y`. -/
noncomputable def lift (hZ : IsSpectralSpace Z) {f : X → Z} (hf : Opit2Ch57To70.IsSpectralMap f)
    (y : Sp X) : Z :=
  (hZ.1 (F f y) (isClosed_F f y) (isIrreducible_F hZ hf y)).exists.choose

/-- `lift y` is a generic point of `F f y`. -/
theorem closure_lift (hZ : IsSpectralSpace Z) {f : X → Z} (hf : Opit2Ch57To70.IsSpectralMap f)
    (y : Sp X) : closure {lift hZ hf y} = F f y :=
  (hZ.1 (F f y) (isClosed_F f y) (isIrreducible_F hZ hf y)).exists.choose_spec

/-- `lift y` lies in a compact open set `W` iff `y` sends `f ⁻¹' W` to `true`. -/
theorem mem_lift_iff (hZ : IsSpectralSpace Z) {f : X → Z} (hf : Opit2Ch57To70.IsSpectralMap f)
    (y : Sp X) {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W) :
    lift hZ hf y ∈ W ↔ y.val (f ⁻¹' W) = true := by
  refine ⟨fun h ↦ val_of_mem_F hW hWo ?_ h, fun h ↦ ?_⟩
  · rw [← closure_lift hZ hf y]; exact subset_closure rfl
  · obtain ⟨z, hzF, hzW⟩ := nonempty_F_inter hZ hf y hW hWo h
    rw [← closure_lift hZ hf y] at hzF
    obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hzF W hWo hzW
    exact hw

/-- Preimages of compact open sets under `lift`. -/
theorem preimage_lift (hZ : IsSpectralSpace Z) {f : X → Z} (hf : Opit2Ch57To70.IsSpectralMap f)
    {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W) :
    lift hZ hf ⁻¹' W = D (f ⁻¹' W) := by
  ext y
  exact mem_lift_iff hZ hf y hW hWo

/-- Every spectral map from `X` to a spectral space factors uniquely through `e` by a spectral
map. -/
theorem existsUnique_lift (hZ : IsSpectralSpace Z) {f : X → Z}
    (hf : Opit2Ch57To70.IsSpectralMap f) :
    ∃! g : Sp X → Z, Opit2Ch57To70.IsSpectralMap g ∧ ∀ x : X, g (e x) = f x := by
  obtain ⟨B, hB, hBc⟩ := hZ.2.2.1
  refine ⟨lift hZ hf, ⟨⟨hB.continuous_iff.2 fun W hW ↦ ?_, fun W hW ↦ ?_⟩, fun x ↦ ?_⟩, ?_⟩
  · rw [preimage_lift hZ hf (hBc W hW).1 (hBc W hW).2]
    exact isOpen_D _
  · obtain ⟨hc, ho⟩ := (isIcoSet_iff_of_spectral hZ).1 hW
    rw [preimage_lift hZ hf hc ho, isIcoSet_iff_of_spectral isSpectralSpace_Sp]
    exact ⟨isCompact_D _, isOpen_D _⟩
  · refine eq_of_forall_compactOpen hZ fun W hW hWo ↦ ?_
    rw [mem_lift_iff hZ hf _ hW hWo, e_val]
    exact and_iff_left (preimage_isIcoSet hZ hf hW hWo)
  · rintro g' ⟨⟨-, hico⟩, hfac⟩
    funext y
    refine eq_of_forall_compactOpen hZ fun W hW hWo ↦ ?_
    have hI := hico W ((isIcoSet_iff_of_spectral hZ).2 ⟨hW, hWo⟩)
    obtain ⟨hc, ho⟩ := (isIcoSet_iff_of_spectral isSpectralSpace_Sp).1 hI
    obtain ⟨U, hU, hUe⟩ := exists_eq_D hc ho
    have hUf : U = f ⁻¹' W := by
      rw [← preimage_e_D hU, ← hUe]
      ext x
      change g' (e x) ∈ W ↔ f x ∈ W
      rw [hfac]
    subst hUf
    change y ∈ g' ⁻¹' W ↔ _
    rw [hUe, mem_lift_iff hZ hf y hW hWo]
    exact mem_D

end Lift

end TopologyByExample.OpenProblems.Solutions.TbeOp4110

end
end _Consolidated_008

-- Source: TbeOp4546.lean
section _Consolidated_009

/-!
# TBE-OP-4546: Jacobson spectral spaces are not reflective in `Top`

We disprove `Opit2Ch57To70.BstEveryTopSpaceJacspectralifiable`
(Echi, Open Problems in Topology II, Ch. 61, Problem BST 2, p. 671): the Sierpiński space
`X = (Bool, τ_𝕊)` admits no categorical reflection into the full subcategory of Jacobson spectral
(`jacspectral`) spaces and continuous maps.

## Counterexample

Let `Z₀ = Option ℕ` carry the `Spec ℤ` topology in which `U` is open iff `U = ∅` or
`none ∈ U ∧ Uᶜ.Finite`. Then `Z₀` is sober, compact, every open set is compact (so `Z₀` is
spectral), and every closed set is the closure of its closed points (so `Z₀` is Jacobson
spectral). Moreover, a map `h : W → Z₀` is continuous whenever `h ⁻¹' {some n}` is closed for
every `n : ℕ`.

Suppose `(Y, p : Bool → Y)` were a reflection of `(Bool, τ_𝕊)` into Jacobson spectral spaces.
Factoring the continuous map `f(false) = some 0, f(true) = none` through `p` forces
`y₀ := p false ≠ p true =: y₁`, while continuity of `p` gives `y₀ ∈ closure {y₁}` (so `{y₁}` is
not closed) and sobriety of `Y` gives `y₁ ∉ A := closure {y₀}`. Applying the Jacobson property to
`closure {y₁}` yields a closed point `c ∉ A` (hence `c ≠ y₁`). Defining `g₁, g₂ : Y → Z₀` that
both send `A` to `some 0` and all other points to `none`, except `g₂ c = some 1`, produces two
distinct continuous factorizations of `f` through `p`, contradicting uniqueness.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4546

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch57To70
open Set Topology

/-- The Sierpiński topology on `Bool`: open sets are `∅`, `{true}`, and `univ`. -/
@[instance_reducible]
def sierpTop : TopologicalSpace Bool where
  IsOpen U := U = ∅ ∨ true ∈ U
  isOpen_univ := Or.inr trivial
  isOpen_inter U V hU hV := by
    rcases hU with rfl | h1
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | h2
      · exact Or.inl (inter_empty U)
      · exact Or.inr ⟨h1, h2⟩
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, true ∈ U
    · obtain ⟨U, hUS, htU⟩ := h
      exact Or.inr (mem_sUnion.mpr ⟨U, hUS, htU⟩)
    · push Not at h
      refine Or.inl (eq_empty_iff_forall_notMem.mpr ?_)
      rintro b hb
      obtain ⟨U, hUS, hbU⟩ := mem_sUnion.mp hb
      rcases hS U hUS with rfl | htU
      · exact hbU
      · exact h U hUS htU

/-- The `Spec ℤ`-type topology on `Option ℕ`: `U` is open iff `U = ∅` or `none ∈ U ∧ Uᶜ.Finite`. -/
@[instance_reducible]
def specZTop : TopologicalSpace (Option ℕ) where
  IsOpen U := U = ∅ ∨ (none ∈ U ∧ Uᶜ.Finite)
  isOpen_univ := Or.inr ⟨trivial, by simp only [compl_univ, finite_empty]⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hn1, hf1⟩
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | ⟨hn2, hf2⟩
      · exact Or.inl (inter_empty U)
      · exact Or.inr ⟨⟨hn1, hn2⟩, by rw [compl_inter]; exact hf1.union hf2⟩
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, none ∈ U ∧ Uᶜ.Finite
    · obtain ⟨U, hUS, hnU, hfU⟩ := h
      refine Or.inr ⟨mem_sUnion.mpr ⟨U, hUS, hnU⟩, hfU.subset ?_⟩
      intro x hx hU
      exact hx (mem_sUnion.mpr ⟨U, hUS, hU⟩)
    · push Not at h
      refine Or.inl (eq_empty_iff_forall_notMem.mpr ?_)
      rintro x hx
      obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
      rcases hS U hUS with rfl | ⟨hnU, hfU⟩
      · exact hxU
      · exact h U hUS hnU hfU

lemma isClosed_specZ_iff {F : Set (Option ℕ)} :
    @IsClosed (Option ℕ) specZTop F ↔ F = univ ∨ (none ∉ F ∧ F.Finite) := by
  let : TopologicalSpace (Option ℕ) := specZTop
  rw [← isOpen_compl_iff]
  change Fᶜ = ∅ ∨ (none ∈ Fᶜ ∧ (Fᶜ)ᶜ.Finite) ↔ _
  simp only [compl_empty_iff, mem_compl_iff, compl_compl]

lemma isClosed_specZ_singleton_some (n : ℕ) :
    @IsClosed (Option ℕ) specZTop {some n} := by
  rw [isClosed_specZ_iff]
  exact Or.inr ⟨by rintro ⟨⟩, finite_singleton (some n)⟩

lemma closure_specZ_none :
    @closure (Option ℕ) specZTop {none} = univ := by
  let : TopologicalSpace (Option ℕ) := specZTop
  apply eq_univ_of_forall
  intro x
  have hcl : IsClosed (closure ({none} : Set (Option ℕ))) := isClosed_closure
  rcases isClosed_specZ_iff.mp hcl with huniv | ⟨hnot, _⟩
  · rw [huniv]; trivial
  · exact False.elim (hnot (subset_closure (mem_singleton none)))

lemma isSoberSpace_specZ : @IsSoberSpace (Option ℕ) specZTop := by
  let : TopologicalSpace (Option ℕ) := specZTop
  intro F hFc hFir
  rcases isClosed_specZ_iff.mp hFc with rfl | ⟨hnot, hFfin⟩
  · refine ⟨none, closure_specZ_none, ?_⟩
    intro x hx
    cases x with
    | none => rfl
    | some n =>
      rw [(isClosed_specZ_singleton_some n).closure_eq] at hx
      have hmem : (none : Option ℕ) ∈ ({some n} : Set (Option ℕ)) := hx.symm ▸ trivial
      cases hmem
  · obtain ⟨x, hxF⟩ := hFir.nonempty
    have hFsub : F = {x} := by
      ext y
      constructor
      · intro hyF
        by_contra hne
        have h1o : IsOpen ({x}ᶜ : Set (Option ℕ)) := by
          rw [isOpen_compl_iff]
          rw [isClosed_specZ_iff]
          exact Or.inr ⟨fun h ↦ hnot (h ▸ hxF), finite_singleton x⟩
        have h2o : IsOpen ((F \ {x})ᶜ : Set (Option ℕ)) := by
          rw [isOpen_compl_iff]
          rw [isClosed_specZ_iff]
          exact Or.inr ⟨fun h ↦ hnot h.1, hFfin.subset sdiff_subset⟩
        have h1ne : (F ∩ ({x}ᶜ : Set (Option ℕ))).Nonempty := ⟨y, hyF, hne⟩
        have h2ne : (F ∩ (F \ {x})ᶜ).Nonempty := ⟨x, hxF, fun h ↦ h.2 rfl⟩
        obtain ⟨z, hzF, hzx, hznot⟩ := hFir.isPreirreducible _ _ h1o h2o h1ne h2ne
        exact hznot ⟨hzF, hzx⟩
      · intro hy; rw [mem_singleton_iff.mp hy]; exact hxF
    subst hFsub
    have hxcl : IsClosed ({x} : Set (Option ℕ)) := by
      rw [isClosed_specZ_iff]
      exact Or.inr ⟨fun h ↦ hnot (h ▸ mem_singleton x), finite_singleton x⟩
    refine ⟨x, hxcl.closure_eq, ?_⟩
    intro z hz
    have hzmem : z ∈ ({x} : Set (Option ℕ)) := hz ▸ subset_closure (mem_singleton z)
    exact mem_singleton_iff.mp hzmem

lemma isCompact_of_isOpen_specZ {S : Set (Option ℕ)} (hSo : @IsOpen (Option ℕ) specZTop S) :
    @IsCompact (Option ℕ) specZTop S := by
  let : TopologicalSpace (Option ℕ) := specZTop
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hScov
  rcases hSo with rfl | ⟨hnS, _⟩
  · exact ⟨∅, by simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Std.le_refl]⟩
  · obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hScov hnS)
    have hU₀fin : (U i₀)ᶜ.Finite := by
      rcases hUo i₀ with h | ⟨_, hfin⟩
      · rw [h] at hi₀; exact False.elim hi₀
      · exact hfin
    have hrem_fin : (S \ U i₀).Finite := hU₀fin.subset fun x hx ↦ hx.2
    have hchoose : ∀ x : Option ℕ, x ∈ S \ U i₀ → ∃ i : ι, x ∈ U i :=
      fun x hx ↦ mem_iUnion.mp (hScov hx.1)
    choose f hf using hchoose
    classical
    refine ⟨insert i₀ (hrem_fin.toFinset.attach.image fun x ↦
      f x.val (hrem_fin.mem_toFinset.mp x.property)), ?_⟩
    intro x hxS
    by_cases hx0 : x ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self i₀ _, hx0⟩
    · have hxrem : x ∈ S \ U i₀ := ⟨hxS, hx0⟩
      refine mem_iUnion₂.mpr ⟨f x hxrem, Finset.mem_insert_of_mem ?_, hf x hxrem⟩
      refine Finset.mem_image.mpr ⟨⟨x, hrem_fin.mem_toFinset.mpr hxrem⟩,
        Finset.mem_attach _ _, rfl⟩

lemma isJacSpectralSpace_specZ : @IsJacSpectralSpace (Option ℕ) specZTop := by
  let : TopologicalSpace (Option ℕ) := specZTop
  refine ⟨⟨isSoberSpace_specZ, isCompact_univ_iff.mp (isCompact_of_isOpen_specZ isOpen_univ),
    ⟨{U : Set (Option ℕ) | IsOpen U}, TopologicalSpace.isTopologicalBasis_opens,
      fun U hUo ↦ ⟨isCompact_of_isOpen_specZ hUo, hUo⟩⟩,
    fun U V _ hUo _ hVo ↦ isCompact_of_isOpen_specZ (hUo.inter hVo)⟩, ?_⟩
  intro F hFc
  rcases isClosed_specZ_iff.mp hFc with rfl | ⟨hnot, hFfin⟩
  · apply Eq.symm
    have hcl : IsClosed (closure {x : Option ℕ | x ∈ univ ∧ IsClosed ({x} : Set (Option ℕ))}) :=
      isClosed_closure
    rcases isClosed_specZ_iff.mp hcl with huniv | ⟨_, hfin⟩
    · exact huniv
    · exfalso
      have hsub : range (some : ℕ → Option ℕ) ⊆
          closure {x : Option ℕ | x ∈ univ ∧ IsClosed ({x} : Set (Option ℕ))} := by
        rintro _ ⟨n, rfl⟩
        exact subset_closure ⟨trivial, isClosed_specZ_singleton_some n⟩
      exact Set.infinite_range_of_injective (Option.some_injective ℕ) (hfin.subset hsub)
  · have heq : {x ∈ F | IsClosed ({x} : Set (Option ℕ))} = F := by
      ext x
      simp only [mem_ofPred_eq, and_iff_left_iff_imp]
      intro hxF
      cases x with
      | none => exact False.elim (hnot hxF)
      | some n => exact isClosed_specZ_singleton_some n
    rw [heq, hFc.closure_eq]

/-- A map into `(Option ℕ, specZTop)` is continuous if every `{some n}` has closed preimage. -/
lemma continuous_to_specZ {W : Type} [TopologicalSpace W] (h : W → Option ℕ)
    (hclosed : ∀ n : ℕ, IsClosed (h ⁻¹' {some n})) :
    @Continuous W (Option ℕ) _ specZTop h := by
  let : TopologicalSpace (Option ℕ) := specZTop
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | ⟨hnU, hUfin⟩
  · exact isOpen_empty
  · rw [← isClosed_compl_iff, ← preimage_compl]
    have hsub : Uᶜ = ⋃ n ∈ (some ⁻¹' Uᶜ : Set ℕ), ({some n} : Set (Option ℕ)) := by
      ext x
      cases x with
      | none => simp [hnU]
      | some n => simp
    have hfinN : (some ⁻¹' Uᶜ : Set ℕ).Finite :=
      hUfin.preimage (Option.some_injective ℕ).injOn
    rw [hsub, preimage_iUnion₂]
    exact hfinN.isClosed_biUnion fun n _ ↦ hclosed n

/-- **TBE-OP-4546** is false: the Sierpiński space admits no reflection into Jacobson spectral
spaces and continuous maps. -/
theorem disproved : ¬ Opit2Ch57To70.BstEveryTopSpaceJacspectralifiable := by
  intro hRefl
  obtain ⟨Y, tY, p, hYjac, hpcont, huniv⟩ := @hRefl Bool sierpTop
  let : TopologicalSpace Y := tY
  let f : Bool → Option ℕ := fun b ↦ if b then none else some 0
  have hfcont : @Continuous Bool (Option ℕ) sierpTop specZTop f := by
    let : TopologicalSpace Bool := sierpTop
    refine continuous_to_specZ f fun n ↦ ?_
    cases n with
    | zero =>
      have heq : f ⁻¹' {some 0} = {false} := by
        ext b; cases b <;> simp [f]
      rw [heq, ← isOpen_compl_iff]
      exact Or.inr (by simp only [Bool.compl_singleton, Bool.not_false, mem_singleton_iff])
    | succ k =>
      have heq : f ⁻¹' {some (k + 1)} = ∅ := by
        ext b; cases b <;> simp [f]
      rw [heq]
      exact isClosed_empty
  obtain ⟨g₀, ⟨_, hg₀fac⟩, huniq⟩ :=
    @huniv (Option ℕ) specZTop isJacSpectralSpace_specZ f hfcont
  let y₀ : Y := p false
  let y₁ : Y := p true
  have hyne : y₀ ≠ y₁ := by
    intro heq
    have h0 : g₀ y₀ = some 0 := hg₀fac false
    have h1 : g₀ y₁ = none := hg₀fac true
    rw [heq, h1] at h0
    cases h0
  have hy₀_mem : y₀ ∈ closure ({y₁} : Set Y) := by
    let : TopologicalSpace Bool := sierpTop
    have hft : false ∈ closure ({true} : Set Bool) := by
      rw [mem_closure_iff]
      rintro U (rfl | htU) hfalse
      · exact False.elim hfalse
      · exact ⟨true, htU, rfl⟩
    have hmem : p false ∈ closure (p '' ({true} : Set Bool)) :=
      image_closure_subset_closure_image hpcont ⟨false, hft, rfl⟩
    simpa only [image_singleton] using hmem
  have hy₁_not_closed : ¬ IsClosed ({y₁} : Set Y) := by
    intro hcl
    rw [hcl.closure_eq] at hy₀_mem
    exact hyne (mem_singleton_iff.mp hy₀_mem)
  let A : Set Y := closure ({y₀} : Set Y)
  have hAc : IsClosed A := isClosed_closure
  have hy₁_not_A : y₁ ∉ A := by
    intro hy₁A
    have heqcl : closure ({y₀} : Set Y) = closure ({y₁} : Set Y) :=
      le_antisymm
        (closure_minimal (singleton_subset_iff.mpr hy₀_mem) isClosed_closure)
        (closure_minimal (singleton_subset_iff.mpr hy₁A) isClosed_closure)
    have hirr : IsIrreducible (closure ({y₀} : Set Y)) := isIrreducible_singleton.closure
    obtain ⟨z, _, hzuniq⟩ := hYjac.1.1 (closure ({y₀} : Set Y)) isClosed_closure hirr
    exact hyne ((hzuniq y₀ rfl).trans (hzuniq y₁ heqcl.symm).symm)
  let F : Set Y := closure ({y₁} : Set Y)
  let C : Set Y := {y ∈ F | IsClosed ({y} : Set Y)}
  have hFeq : F = closure C := hYjac.2 F isClosed_closure
  have hex_c : ∃ c ∈ C, c ∉ A := by
    by_contra hno
    push Not at hno
    have hsub : closure C ⊆ A := closure_minimal hno hAc
    exact hy₁_not_A (hsub (hFeq ▸ subset_closure (mem_singleton y₁)))
  obtain ⟨c, ⟨_, hc_closed⟩, hc_not_A⟩ := hex_c
  have hc_ne_y₁ : c ≠ y₁ := fun heq ↦ hy₁_not_closed (heq ▸ hc_closed)
  classical
  let g₁ : Y → Option ℕ := fun y ↦ if y ∈ A then some 0 else none
  let g₂ : Y → Option ℕ := fun y ↦ if y ∈ A then some 0 else if y = c then some 1 else none
  have hg₁_cont : @Continuous Y (Option ℕ) tY specZTop g₁ := by
    refine continuous_to_specZ g₁ fun n ↦ ?_
    cases n with
    | zero =>
      have heq : g₁ ⁻¹' {some 0} = A := by
        ext y; by_cases hy : y ∈ A <;> simp [g₁, hy]
      rw [heq]; exact hAc
    | succ k =>
      have heq : g₁ ⁻¹' {some (k + 1)} = ∅ := by
        ext y; by_cases hy : y ∈ A <;> simp [g₁, hy]
      rw [heq]; exact isClosed_empty
  have hg₂_cont : @Continuous Y (Option ℕ) tY specZTop g₂ := by
    refine continuous_to_specZ g₂ fun n ↦ ?_
    cases n with
    | zero =>
      have heq : g₂ ⁻¹' {some 0} = A := by
        ext y; by_cases hy : y ∈ A <;> by_cases hyc : y = c <;> simp [g₂, hy, hyc]
      rw [heq]; exact hAc
    | succ k =>
      cases k with
      | zero =>
        have heq : g₂ ⁻¹' {some 1} = {c} := by
          ext y
          by_cases hy : y ∈ A
          · exact iff_of_false (by simp [g₂, hy]) fun h ↦ hc_not_A (h ▸ hy)
          · by_cases hyc : y = c
            · subst hyc; simp only [mem_preimage, hc_not_A, ↓reduceIte, mem_singleton_iff, g₂]
            · simp only [mem_preimage, hy, ↓reduceIte, hyc, mem_singleton_iff, reduceCtorEq, g₂]
        rw [heq]; exact hc_closed
      | succ m =>
        have heq : g₂ ⁻¹' {some (m + 2)} = ∅ := by
          ext y
          by_cases hy : y ∈ A
          · simp only [mem_preimage, hy, ↓reduceIte, mem_singleton_iff, Option.some.injEq,
              Nat.right_eq_add, Nat.add_eq_zero_iff, OfNat.ofNat_ne_zero, and_false,
              mem_empty_iff_false, g₂]
          · by_cases hyc : y = c
            · subst hyc; simp only [mem_preimage, hc_not_A, ↓reduceIte, mem_singleton_iff,
                Option.some.injEq, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero, and_false,
                mem_empty_iff_false, g₂]
            · simp only [mem_preimage, hy, ↓reduceIte, hyc, mem_singleton_iff, reduceCtorEq,
                mem_empty_iff_false, g₂]
        rw [heq]; exact isClosed_empty
  have hg₁_fac : ∀ b : Bool, g₁ (p b) = f b := by
    intro b; cases b
    · simp only [subset_closure (mem_singleton y₀), ↓reduceIte, Bool.false_eq_true, g₁, A, y₀, f]
    · simp only [hy₁_not_A, ↓reduceIte, g₁, f, y₁]
  have hg₂_fac : ∀ b : Bool, g₂ (p b) = f b := by
    intro b; cases b
    · simp only [subset_closure (mem_singleton y₀), ↓reduceIte, Bool.false_eq_true, g₂, A, y₀, f]
    · simp only [hy₁_not_A, ↓reduceIte, hc_ne_y₁.symm, g₂, f, y₁]
  have hg₁₂ : g₁ = g₂ := (huniq g₁ ⟨hg₁_cont, hg₁_fac⟩).trans (huniq g₂ ⟨hg₂_cont, hg₂_fac⟩).symm
  have hval := congrFun hg₁₂ c
  simp only [hc_not_A, ↓reduceIte, reduceCtorEq, g₁, g₂] at hval

end TopologyByExample.OpenProblems.Solutions.TbeOp4546

end
end _Consolidated_009

-- Source: Bula/Assembly.lean
section _Consolidated_010

/-!
# Closed sections from a sequence of compatible covers

Property C gives a covering refinement with disjoint open sets at each level.
A locally finite shrinking of the total open cover leaves only finitely many
constraints at any point. Finite compatibility therefore gives a point of each
closed section over every point of the base.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Assemble disjoint closed subsets mapping onto the base using compatible
splittings at all finite stages. -/
theorem assemble [MetrizableSpace Y] (hf : Continuous f) (hc : Opit2Ch57To70.IsCSpace Y)
    (L : ℕ → Layer X Y) (hg : ∀ n, Good f L n) :
    ∃ F H : Set X, IsClosed F ∧ IsClosed H ∧ Disjoint F H ∧
      f '' F = univ ∧ f '' H = univ := by
  classical
  let _ := metrizableSpaceMetric Y
  let U (n : ℕ) := range (L n).base
  have hU (n : ℕ) : (∀ u ∈ U n, IsOpen u) ∧ ⋃₀ U n = univ := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨t,rfl⟩
      exact (L n).base_open t
    · exact (sUnion_range _).trans (L n).cover
  obtain ⟨W,hW,hcov⟩ := not_not.mp (hc U hU)
  let I := (n : ℕ) × W n
  let V (i : I) : Set Y := i.2.val
  have hsub (i : I) : ∃ t, V i ⊆ (L i.1).base t := by
    obtain ⟨_,⟨t,rfl⟩,hs⟩ := ((hW i.1).1 _ i.2.property).2
    exact ⟨t,hs⟩
  choose tag htag using hsub
  have hv : ⋃ i, V i = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨n,hy⟩ := mem_iUnion.mp (hcov ▸ mem_univ y)
    obtain ⟨w,hw,hy⟩ := mem_sUnion.mp hy
    exact mem_iUnion.mpr ⟨⟨n,⟨w,hw⟩⟩,hy⟩
  obtain ⟨O,ho,hO,hfin,hOV⟩ := precise_refinement V
    (fun i ↦ ((hW i.1).1 _ i.2.property).1) hv
  let key (i : I) : ℕ × Y := (i.1, tag i)
  let side (i : I) (c : Bool) := (L i.1).side (tag i) c
  let F (c : Bool) : Set X := ⋂ i, (f ⁻¹' O i)ᶜ ∪ closure (side i c)
  have hclosed (c : Bool) : IsClosed (F c) :=
    isClosed_iInter fun i ↦ ((ho i).preimage hf).isClosed_compl.union isClosed_closure
  have hdis : Disjoint (F false) (F true) := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hO ▸ mem_univ (f x))
    exact disjoint_left.mp ((L i.1).apart (tag i))
      ((mem_iInter.mp hx i).resolve_left fun h ↦ h hi)
      ((mem_iInter.mp hy i).resolve_left fun h ↦ h hi)
  refine ⟨F false,F true,hclosed _,hclosed _,hdis,?_⟩
  suffices onto : ∀ c, f '' F c = univ from ⟨onto false,onto true⟩
  intro c
  apply eq_univ_of_forall
  intro y
  let S := (hfin.point_finite y).toFinset
  have hs (i : I) : i ∈ S ↔ y ∈ O i := Set.Finite.mem_toFinset _
  have huniq {i j : I} (hi : i ∈ S) (hj : j ∈ S) (he : i.1 = j.1) : i = j := by
    rcases i with ⟨n,⟨w,hw⟩⟩
    rcases j with ⟨m,⟨v,hv'⟩⟩
    dsimp only at he
    subst m
    have hyw : y ∈ w := hOV _ ((hs _).mp hi)
    have hyv : y ∈ v := hOV _ ((hs _).mp hj)
    have : w = v := by
      by_contra h
      exact disjoint_left.mp ((hW n).2 hw hv' h) hyw hyv
    subst v
    rfl
  let T := S.image key
  have hinj : Set.InjOn Prod.fst (↑T : Set (ℕ × Y)) := by
    intro a ha b hb he
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hb
    exact congrArg key (huniq hi hj he)
  have hbase (p) (hp : p ∈ T) : y ∈ closure ((L p.1).base p.2) := by
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hp
    exact subset_closure (htag i (hOV i ((hs i).mp hi)))
  obtain ⟨x,hxy,hx⟩ := hg (T.sup Prod.fst + 1) T
    (fun _ hp ↦ Nat.lt_succ_of_le (Finset.le_sup hp)) hinj y hbase c
  refine ⟨x,mem_iInter.mpr ?_,hxy⟩
  intro i
  by_cases hy : y ∈ O i
  · exact Or.inr (subset_closure (hx (key i) (Finset.mem_image_of_mem _ ((hs i).mpr hy))))
  · exact Or.inl (fun h ↦ hy (hxy ▸ h))

end TopologyByExample.OpenProblems.Solutions.Bula

end
end _Consolidated_010

-- Source: TbeOp0587/Finite.lean
section _Consolidated_011

/-!
# Finite witnesses to failure of openness

A quotient of three points identifies two distinct compact sets but leaves their
intersection too small to lift nearby marks. For a single compact set the analogous
obstruction arises for the projections of a four-point square, where restricting to
the diagonal forces the two sequences of marks to agree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function
open TopologyByExample.OpenProblems.Opit2Ch57To70

private def marked (D : Type) (x : ℕ → Bool) : Obj D Bool :=
  ⟨(fun _ ↦ ⊤, x), fun _ _ ↦ mem_univ _⟩

private theorem continuous_marked (D : Type) : Continuous (marked D) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

private theorem exists_change {U : Set (ℕ → Bool)} (hu : IsOpen U)
    (hzero : (fun _ ↦ false) ∈ U) : ∃ x ∈ U, ∃ n, x n = true := by
  obtain ⟨_, ⟨G, F, _, rfl⟩, hz, hs⟩ := (isTopologicalBasis_pi (X := fun _ : ℕ ↦ Bool)
    fun _ ↦ isTopologicalBasis_opens).exists_subset_of_mem_open hzero hu
  obtain ⟨n, hn⟩ := F.exists_notMem
  refine ⟨fun k ↦ decide (k = n), hs ?_, n, by simp only [decide_true]⟩
  intro i hi
  have hne : i ≠ n := fun he ↦ hn (he ▸ hi)
  simpa only [hne, decide_false] using hz i hi

private theorem open_fixed {D X : Type} [Finite D] [TopologicalSpace X] [DiscreteTopology X]
    (A : D → NonemptyCompacts X) : IsOpen {z : Obj D X | z.val.1 = A} :=
  (isOpen_discrete {A}).preimage continuous_subtypeVal.fst

private def collapse (n : Fin 3) := decide (n ≠ 0)

private def pair (b : Bool) : NonemptyCompacts (Fin 3) :=
  ⟨⟨{0, if b then 1 else 2}, (Set.toFinite _).isCompact⟩, ⟨0, Or.inl rfl⟩⟩

private def shared : Obj Bool (Fin 3) :=
  ⟨(pair, fun _ ↦ 0), fun _ _ ↦ Or.inl rfl⟩

private theorem image_shared : act Bool collapse shared = marked Bool (fun _ ↦ false) := by
  have hc : Continuous collapse := continuous_of_discreteTopology
  refine Subtype.ext (Prod.ext (funext fun i ↦ ?_) (funext fun n ↦ ?_))
  · rw [act_sets hc]
    apply NonemptyCompacts.ext
    change collapse '' (pair i : Set (Fin 3)) = univ
    apply eq_univ_of_forall
    rintro (_ | _)
    · exact ⟨0, Or.inl rfl, rfl⟩
    · exact ⟨if i then 1 else 2, Or.inr rfl, by cases i <;> rfl⟩
  · exact act_marks hc shared n

private theorem common_mark {z : Obj Bool (Fin 3)} (hz : z.val.1 = pair) (n : ℕ) :
    z.val.2 n = 0 := by
  have h₁ := z.property true n
  have h₂ := z.property false n
  rw [hz] at h₁ h₂
  change z.val.2 n = 0 ∨ z.val.2 n = 1 at h₁
  change z.val.2 n = 0 ∨ z.val.2 n = 2 at h₂
  rcases h₁ with he | he
  · exact he
  exact h₂.resolve_right fun h ↦ (by decide : (1 : Fin 3) ≠ 2) (he.symm.trans h)

/-- The quotient of three points onto two gives a non-open map for two labels. -/
theorem not_isOpenFunctor : ¬ IsOpenFunctor (Obj Bool) (fun _ _ ↦ inferInstance) (@act Bool) := by
  intro h
  have hc : Continuous collapse := continuous_of_discreteTopology
  have hs : Surjective collapse := by
    rintro (_ | _)
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩
  have ho := h (Fin 3) Bool inferInstance inferInstance inferInstance inferInstance
    collapse hc (fun _ _ ↦ isOpen_discrete _) hs
  have hu := ho _ (open_fixed pair)
  obtain ⟨x, ⟨z, hz, he⟩, n, hx⟩ := exists_change (hu.preimage (continuous_marked Bool))
    ⟨shared, rfl, image_shared⟩
  have hm := congrArg (fun y : Obj Bool Bool ↦ y.val.2 n) he
  change (act Bool collapse z).val.2 n = x n at hm
  rw [act_marks hc, common_mark hz, hx] at hm
  exact Bool.false_ne_true hm

private def diag : NonemptyCompacts (Bool × Bool) :=
  ⟨⟨{p | p.1 = p.2}, (Set.toFinite _).isCompact⟩, ⟨(false, false), rfl⟩⟩

private def sharedDiag : Obj Unit (Bool × Bool) :=
  ⟨(fun _ ↦ diag, fun _ ↦ (false, false)), fun _ _ ↦ rfl⟩

private theorem image_diag (g : Bool × Bool → Bool) (hg : ∀ b, g (b, b) = b) :
    act Unit g sharedDiag = marked Unit (fun _ ↦ false) := by
  have hc : Continuous g := continuous_of_discreteTopology
  refine Subtype.ext (Prod.ext (funext fun i ↦ ?_) (funext fun n ↦ ?_))
  · rw [act_sets hc]
    apply NonemptyCompacts.ext
    change g '' (diag : Set (Bool × Bool)) = univ
    exact eq_univ_of_forall fun b ↦ ⟨(b, b), rfl, hg b⟩
  · exact (act_marks hc sharedDiag n).trans (hg false)

/-- Over a point the pullback of two copies of the two-point space is their product.
Preservation of openness of its characteristic map would allow varying one of the
two mark sequences on the image of the diagonal. -/
theorem not_isOpenBicommutativeFunctor :
    ¬ IsOpenBicommutativeFunctor (Obj Unit) (fun _ _ ↦ inferInstance) (@act Unit) := by
  intro h
  let c : Bool → Unit := fun _ ↦ ()
  have hsq := h (Bool × Bool) Bool Bool Unit inferInstance inferInstance inferInstance
    inferInstance inferInstance inferInstance inferInstance inferInstance Prod.fst Prod.snd
    c c continuous_fst continuous_snd continuous_const continuous_const (fun _ ↦ rfl)
    ⟨fun p ↦ ⟨p.val, rfl⟩, fun _ _ ↦ isOpen_discrete _⟩
  let FP := {p : Obj Unit Bool × Obj Unit Bool // act Unit c p.1 = act Unit c p.2}
  let q : (ℕ → Bool) → FP := fun x ↦
    ⟨(marked Unit (fun _ ↦ false), marked Unit x), Subsingleton.elim _ _⟩
  have hq : Continuous q :=
    (continuous_const.prodMk (continuous_marked Unit)).subtype_mk _
  have hu := hsq.2 _ (open_fixed (D := Unit) (fun _ ↦ diag))
  obtain ⟨x, ⟨z, hz, he₁, he₂⟩, n, hx⟩ := exists_change (hu.preimage hq)
    ⟨sharedDiag, rfl, image_diag Prod.fst (fun _ ↦ rfl), image_diag Prod.snd (fun _ ↦ rfl)⟩
  have hn := z.property () n
  rw [hz] at hn
  change (z.val.2 n).1 = (z.val.2 n).2 at hn
  have h₁ := congrArg (fun y : Obj Unit Bool ↦ y.val.2 n) he₁
  have h₂ := congrArg (fun y : Obj Unit Bool ↦ y.val.2 n) he₂
  change (act Unit Prod.fst z).val.2 n = false at h₁
  change (act Unit Prod.snd z).val.2 n = x n at h₂
  rw [act_marks continuous_fst] at h₁
  rw [act_marks continuous_snd, hx] at h₂
  exact Bool.false_ne_true (h₁.symm.trans (hn.trans h₂))

end TopologyByExample.OpenProblems.Solutions.TbeOp0587

end
end _Consolidated_011

-- Source: TbeOp0587/Limits.lean
section _Consolidated_012

/-!
# Inverse limits of marked compact sets

The spaces in the inverse system need no surjectivity hypothesis on their bonding maps.
A coherent family of compact sets does give surjections on those sets. Compactness then
supplies compatible points with any specified coordinate. Conversely each compact set of
threads is recovered from all of its coordinate projections.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function

variable {I : Type} [Preorder I] {X : I → Type}
  (p : ∀ i j : I, i ≤ j → X j → X i)

/-- The space of coherent points for the bonding maps `p`. -/
abbrev Thread := {x : ∀ i, X i // ∀ i j h, p i j h (x j) = x i}

/-- Projection from the space of coherent points to one stage. -/
def proj (i : I) (x : Thread p) : X i := x.val i

variable [∀ i, TopologicalSpace (X i)]

private theorem continuous_proj (i : I) : Continuous (proj p i) :=
  (continuous_apply i).comp continuous_subtypeVal

variable {p}
  (hI : ∀ i j : I, ∃ k, i ≤ k ∧ j ≤ k)
  (hp : ∀ i j h, Continuous (p i j h))
  (hc : ∀ i j k hij hjk, p i j hij ∘ p j k hjk = p i k (hij.trans hjk))

section

variable [∀ i, CompactSpace (X i)] [∀ i, T2Space (X i)]

include hp in
private theorem compact_thread : CompactSpace (Thread p) := by
  suffices h : IsClosed {x : ∀ i, X i | ∀ i j h, p i j h (x j) = x i} from
    h.isClosedEmbedding_subtypeVal.compactSpace
  simp only [Set.ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun h ↦
    isClosed_eq ((hp i j h).comp (continuous_apply j)) (continuous_apply i)

include hI hp hc in
private theorem lift_point (A : ∀ i, NonemptyCompacts (X i))
    (hA : ∀ i j h, p i j h '' (A j : Set (X j)) = (A i : Set (X i)))
    (j : I) (a : X j) (ha : a ∈ A j) :
    ∃ x : Thread p, (∀ i, x.val i ∈ A i) ∧ x.val j = a := by
  classical
  have : Nonempty I := ⟨j⟩
  let S (k : I) : Set (∀ i, X i) := {x | x j = a ∧
      ∀ l, l ≤ k → x l ∈ A l ∧ ∀ i (hil : i ≤ l), p i l hil (x l) = x i}
  have hs : ∀ k, IsClosed (S k) := by
    intro k
    simp only [S, Set.ofPred_and, Set.ofPred_forall]
    apply IsClosed.inter (isClosed_eq (continuous_apply j) continuous_const)
    refine isClosed_iInter fun l ↦ isClosed_iInter fun _ ↦ ?_
    apply IsClosed.inter ((A l).isCompact.isClosed.preimage (continuous_apply l))
    exact isClosed_iInter fun i ↦ isClosed_iInter fun h ↦
      isClosed_eq ((hp i l h).comp (continuous_apply l)) (continuous_apply i)
  have hanti : Antitone S := fun _ _ h _ hx ↦
    ⟨hx.1, fun l hl ↦ hx.2 l (hl.trans h)⟩
  have hd : Directed (· ⊇ ·) S := by
    intro k l
    obtain ⟨m, hkm, hlm⟩ := hI k l
    exact ⟨m, hanti hkm, hanti hlm⟩
  have hn : ∀ k, (S k).Nonempty := by
    intro k
    obtain ⟨m, hjm, hkm⟩ := hI j k
    have hal : a ∈ p j m hjm '' (A m : Set (X m)) := by rw [hA]; exact ha
    obtain ⟨b, hb, hba⟩ := hal
    let x (i : I) : X i := if h : i ≤ m then p i m h b else (A i).nonempty.choose
    refine ⟨x, ?_, fun l hl ↦ ?_⟩
    · exact (dite_eq_left hjm).trans hba
    have hlm := hl.trans hkm
    have hxl : x l = p l m hlm b := dite_eq_left hlm
    constructor
    · change x l ∈ (A l : Set (X l))
      rw [hxl, ← hA l m hlm]
      exact mem_image_of_mem _ hb
    · intro i hil
      have hxi : x i = p i m (hil.trans hlm) b := dite_eq_left _
      rw [hxi, hxl]
      exact congrFun (hc i l m hil hlm) b
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    S hd hn (fun k ↦ (hs k).isCompact) hs
  have h := mem_iInter.mp hx
  exact ⟨⟨x, fun i l hil ↦ ((h l).2 l le_rfl).2 i hil⟩,
    fun i ↦ ((h i).2 i le_rfl).1, (h j).1⟩

end

section

variable [∀ i, T2Space (X i)]

include hI in
private theorem mem_of_projections (K : NonemptyCompacts (Thread p)) (x : Thread p)
    (hx : ∀ i, x.val i ∈ proj p i '' (K : Set (Thread p))) : x ∈ K := by
  cases isEmpty_or_nonempty I with
  | inl h =>
    obtain ⟨y, hy⟩ := K.nonempty
    have hxy : x = y := Subtype.ext (funext fun i ↦ isEmptyElim i)
    exact hxy.symm ▸ hy
  | inr h =>
    let S (i : I) := (K : Set (Thread p)) ∩ {y | proj p i y = x.val i}
    have hs (i : I) : IsCompact (S i) :=
      K.isCompact.inter_right (isClosed_eq (continuous_proj p i) continuous_const)
    have hn (i : I) : (S i).Nonempty := by
      obtain ⟨y, hy, he⟩ := hx i
      exact ⟨y, hy, he⟩
    have hanti : Antitone S := by
      intro i j hij y hy
      have he : y.val j = x.val j := hy.2
      exact ⟨hy.1, (y.property i j hij).symm.trans
        ((congrArg (p i j hij) he).trans (x.property i j hij))⟩
    have hd : Directed (· ⊇ ·) S := by
      intro i j
      obtain ⟨k, hi, hj⟩ := hI i j
      exact ⟨k, hanti hi, hanti hj⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      S hd hn hs (fun i ↦ (hs i).isClosed)
    have hall := mem_iInter.mp hy
    have he : y = x := Subtype.ext (funext fun i ↦ (hall i).2)
    exact he ▸ (hall h.some).1

include hI in
private theorem injective_projections (D : Type) :
    Injective (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) := by
  intro z w h
  refine Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))
  · apply NonemptyCompacts.ext
    have he (i : I) : proj p i '' (z.val.1 d : Set (Thread p)) =
        proj p i '' (w.val.1 d : Set (Thread p)) := by
      have hi := congrArg (fun v : Obj D (X i) ↦ v.val.1 d) (congrFun h i)
      simp only [act_sets (continuous_proj p i)] at hi
      exact congrArg (fun K : NonemptyCompacts (X i) ↦ (K : Set (X i))) hi
    apply Set.Subset.antisymm
    · intro x hx
      apply mem_of_projections hI (w.val.1 d) x
      intro i
      rw [← he i]
      exact mem_image_of_mem _ hx
    · intro x hx
      apply mem_of_projections hI (z.val.1 d) x
      intro i
      rw [he i]
      exact mem_image_of_mem _ hx
  · refine Subtype.ext (funext fun i ↦ ?_)
    have hi := congrArg (fun v : Obj D (X i) ↦ v.val.2 n) (congrFun h i)
    simpa only [act_marks (continuous_proj p i), proj] using hi

end

/-- Direct images commute with composition. -/
theorem act_comp (D : Type) {M N P : Type} [TopologicalSpace M] [TopologicalSpace N]
    [TopologicalSpace P] {f : M → N} {g : N → P} (hf : Continuous f) (hg : Continuous g) :
    act D (g ∘ f) = act D g ∘ act D f := by
  funext z
  refine Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))
  · simp only [Function.comp_apply, act_sets (hg.comp hf), act_sets hf, act_sets hg,
      NonemptyCompacts.map_comp g f hg hf]
  · simp only [Function.comp_apply, act_marks (hg.comp hf), act_marks hg, act_marks hf]

variable [∀ i, CompactSpace (X i)] [∀ i, T2Space (X i)]

include hI hp hc in
private theorem range_projections (D : Type) :
    range (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) =
      {y : ∀ i, Obj D (X i) | ∀ i j h, act D (p i j h) (y j) = y i} := by
  ext y
  constructor
  · rintro ⟨z, rfl⟩ i j hij
    have he : p i j hij ∘ proj p j = proj p i := funext fun x ↦ x.property i j hij
    change (act D (p i j hij) ∘ act D (proj p j)) z = act D (proj p i) z
    rw [← act_comp D (continuous_proj p j) (hp i j hij), he]
  · intro hy
    have : CompactSpace (Thread p) := compact_thread hp
    let m (n : ℕ) : Thread p :=
      ⟨fun i ↦ (y i).val.2 n, fun i j h ↦ (act_marks (hp i j h) (y j) n).symm.trans
        (congrArg (fun w : Obj D (X i) ↦ w.val.2 n) (hy i j h))⟩
    let A (d : D) (i : I) := (y i).val.1 d
    have hA (d : D) (i j : I) (h : i ≤ j) :
        p i j h '' (A d j : Set (X j)) = (A d i : Set (X i)) := by
      have hK := (act_sets (hp i j h) (y j) d).symm.trans
        (congrArg (fun w : Obj D (X i) ↦ w.val.1 d) (hy i j h))
      exact congrArg (fun K : NonemptyCompacts (X i) ↦ (K : Set (X i))) hK
    let K (d : D) : NonemptyCompacts (Thread p) :=
      { carrier := {x | ∀ i, x.val i ∈ A d i}
        isCompact' := by
          simp only [Set.ofPred_forall]
          exact (isClosed_iInter fun i ↦
            (A d i).isCompact.isClosed.preimage (continuous_proj p i)).isCompact
        nonempty' := ⟨m 0, fun i ↦ (y i).property d 0⟩ }
    let z : Obj D (Thread p) := ⟨(K, m), fun d n i ↦ (y i).property d n⟩
    refine ⟨z, funext fun i ↦ Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))⟩
    · rw [act_sets (continuous_proj p i)]
      apply NonemptyCompacts.ext
      change proj p i '' (K d : Set (Thread p)) = (A d i : Set (X i))
      refine Set.Subset.antisymm ?_ (fun a ha ↦ ?_)
      · rintro _ ⟨x, hx, rfl⟩
        exact hx i
      · exact lift_point hI hp hc (A d) (hA d) i a ha
    · exact act_marks (continuous_proj p i) z n

include hI hp hc in
/-- The marked compact-set construction commutes with limits over directed preorders. -/
theorem preserves_limits (D : Type) :
    IsEmbedding (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) ∧
    range (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) =
      {y : ∀ i, Obj D (X i) | ∀ i j h, act D (p i j h) (y j) = y i} := by
  have : CompactSpace (Thread p) := compact_thread hp
  have := compactSpace_obj D (Thread p)
  have h : Continuous (fun z : Obj D (Thread p) ↦ fun i ↦ act D (proj p i) z) :=
    continuous_pi fun i ↦ continuous_act D (continuous_proj p i)
  exact ⟨(h.isClosedEmbedding (injective_projections hI D)).isEmbedding,
    range_projections hI hp hc D⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0587

end
end _Consolidated_012

-- Source: TbeOp0587/Open.lean
section _Consolidated_013

/-!
# Openness for a single marked compact set

Shrink the upper Vietoris condition to an open neighborhood with closure inside it.
Nearby target compact sets lift by taking the full preimage inside this closure. The
open map supplies lifts of the marks there satisfying any prescribed finite list of
open conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function Filter

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [T2Space X] [T2Space Y] {f : X → Y}

/-- A neighborhood of a compactum admits lifts containing every choice of lifts
of the marks inside a common open set. -/
private theorem lift_compacts (hf : Continuous f) (ho : IsOpenMap f)
    (K : NonemptyCompacts X) {U : Set (NonemptyCompacts X)} (hU : U ∈ 𝓝 K) :
    ∃ V : Set X, IsOpen V ∧ (K : Set X) ⊆ V ∧
      ∀ᶠ B : NonemptyCompacts Y in 𝓝 (NonemptyCompacts.map f hf K), (B : Set Y) ⊆ f '' V ∧
        ∃ A ∈ U, NonemptyCompacts.map f hf A = B ∧ V ∩ f ⁻¹' (B : Set Y) ⊆ A := by
  obtain ⟨_, ⟨u, ⟨hu, _, huopen⟩, rfl⟩, ⟨hsub, hmeet⟩, hle⟩ :=
    NonemptyCompacts.isTopologicalBasis.mem_nhds_iff.mp hU
  obtain ⟨V, hV, hKV, hcl⟩ :=
    normal_exists_closure_subset K.isCompact.isClosed (isOpen_sUnion huopen) hsub
  refine ⟨V, hV, hKV, ?_⟩
  have hUpper : ∀ᶠ B : NonemptyCompacts Y in 𝓝 (NonemptyCompacts.map f hf K),
      (B : Set Y) ⊆ f '' V :=
    (NonemptyCompacts.isOpen_subsets_of_isOpen (ho _ hV)).mem_nhds (image_mono (f := f) hKV)
  have hLower : ∀ᶠ B : NonemptyCompacts Y in 𝓝 (NonemptyCompacts.map f hf K),
      ∀ R ∈ u, ((B : Set Y) ∩ f '' (R ∩ V)).Nonempty := by
    refine hu.eventually_all.mpr fun R hR ↦
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen (ho _ ((huopen R hR).inter hV))).mem_nhds ?_
    obtain ⟨x, hx, hxR⟩ := hmeet R hR
    exact ⟨f x, ⟨x, hx, rfl⟩, x, ⟨hxR, hKV hx⟩, rfl⟩
  filter_upwards [hUpper, hLower] with B hB hmeetB
  let S := closure V ∩ f ⁻¹' (B : Set Y)
  have hS : IsCompact S := (isClosed_closure.inter (B.isCompact.isClosed.preimage hf)).isCompact
  have hSB : f '' S = B := by
    rw [image_inter_preimage, inter_eq_right.mpr (hB.trans (image_mono subset_closure))]
  have hne : S.Nonempty := by
    have : (f '' S).Nonempty := hSB.symm ▸ B.nonempty
    exact this.of_image
  refine ⟨hB, ⟨⟨S, hS⟩, hne⟩, hle ⟨inter_subset_left.trans hcl, ?_⟩,
    NonemptyCompacts.ext hSB, inter_subset_inter_left _ subset_closure⟩
  intro R hR
  obtain ⟨_, hy, x, ⟨hxR, hxV⟩, rfl⟩ := hmeetB R hR
  exact ⟨x, ⟨subset_closure hxV, hy⟩, hxR⟩

private theorem unit_embedding :
    IsEmbedding (fun z : Obj Unit X ↦ (z.val.1 (), z.val.2)) := by
  have := compactSpace_obj Unit X
  have hc : Continuous (fun z : Obj Unit X ↦ (z.val.1 (), z.val.2)) := by fun_prop
  have hi : Injective (fun z : Obj Unit X ↦ (z.val.1 (), z.val.2)) := by
    intro z w h
    obtain ⟨ha, hb⟩ := Prod.mk.inj h
    exact Subtype.ext (Prod.ext (funext fun i ↦ ha) hb)
  exact (hc.isClosedEmbedding hi).isEmbedding

/-- Direct image on compact sets carrying a sequence of marks preserves openness. -/
theorem isOpenMap_act_unit (hf : Continuous f) (ho : IsOpenMap f) :
    IsOpenMap (act Unit f) := by
  refine isOpenMap_iff_nhds_le.mpr fun z S hS ↦ ?_
  rw [Filter.mem_map, unit_embedding.isInducing.nhds_eq_comap] at hS
  obtain ⟨R, hR, hRS⟩ := Filter.mem_comap.mp hS
  rw [nhds_prod_eq] at hR
  obtain ⟨U, hU, W, hW, hUW⟩ := Filter.mem_prod_iff.mp hR
  obtain ⟨V, hV, hKV, hLift⟩ := lift_compacts hf ho (z.val.1 ()) hU
  obtain ⟨_, ⟨G, F, hG, rfl⟩, hzG, hGW⟩ :=
    (isTopologicalBasis_pi (X := fun _ : ℕ ↦ X)
      fun _ ↦ isTopologicalBasis_opens).mem_nhds_iff.mp hW
  have hset : Tendsto (fun y : Obj Unit Y ↦ y.val.1 ()) (𝓝 (act Unit f z))
      (𝓝 (NonemptyCompacts.map f hf (z.val.1 ()))) := by
    rw [← act_sets hf]
    exact (show Continuous (fun y : Obj Unit Y ↦ y.val.1 ()) by fun_prop).tendsto _
  have hm : ∀ᶠ y in 𝓝 (act Unit f z), ∀ n ∈ F, y.val.2 n ∈ f '' (V ∩ G n) := by
    refine F.eventually_all.mpr fun n hn ↦ ?_
    have hc : Continuous (fun y : Obj Unit Y ↦ y.val.2 n) := by fun_prop
    refine ((ho _ (hV.inter (hG n hn))).preimage hc).mem_nhds ?_
    exact ⟨z.val.2 n, ⟨hKV (z.property () n), hzG n hn⟩, (act_marks hf z n).symm⟩
  filter_upwards [hset.eventually hLift, hm] with y hy hyG
  obtain ⟨hB, A, hA, hAB, hAV⟩ := hy
  have hseq (n : ℕ) : ∃ x ∈ V, (n ∈ F → x ∈ G n) ∧ f x = y.val.2 n := by
    by_cases hn : n ∈ F
    · obtain ⟨x, ⟨hx, hxG⟩, he⟩ := hyG n hn
      exact ⟨x, hx, fun _ ↦ hxG, he⟩
    · obtain ⟨x, hx, he⟩ := hB (y.property () n)
      exact ⟨x, hx, fun h ↦ (hn h).elim, he⟩
  choose x hx hxG he using hseq
  let w : Obj Unit X := ⟨(fun _ ↦ A, x), fun _ n ↦ hAV ⟨hx n, show f (x n) ∈ y.val.1 () by
    rw [he n]; exact y.property () n⟩⟩
  have hw : act Unit f w = y := by
    refine Subtype.ext (Prod.ext (funext fun i ↦ ?_) (funext fun n ↦ ?_))
    · exact (act_sets hf w i).trans hAB
    · exact (act_marks hf w n).trans (he n)
  have hwS : act Unit f w ∈ S := hRS (show (w.val.1 (), w.val.2) ∈ R from
    hUW ⟨hA, hGW hxG⟩)
  exact hw ▸ hwS

end TopologyByExample.OpenProblems.Solutions.TbeOp0587

end
end _Consolidated_013

-- Source: TbeOp0786.lean
section _Consolidated_014

/-!
# TBE-OP-0786: a scattered compactum with no continuous mean

We disprove `Opit2Ch57To70.LvivScatteredCompactContinuousMean`: not every scattered compact
Hausdorff space carries a continuous commutative idempotent operation. A continuous operation is
continuous in each variable, so this follows from
`TopologyByExample.OpenProblems.Solutions.TbeOp1349.disproved` (the one-point compactification of
the Franklin–Rajagopalan space has no separately continuous mean), a result of Banakh, Bonnet and
Kubiś (*Means on scattered compacta*, Topol. Algebra Appl. 2 (2014), Corollary 1).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0786

/-- **Not every scattered compact Hausdorff space has a continuous mean.** -/
theorem disproved : ¬Opit2Ch57To70.LvivScatteredCompactContinuousMean := fun h ↦
  TbeOp1349.disproved fun X _ hc ht hs ↦
    let ⟨m, hm, hid, hcomm⟩ := h X hc ht hs
    ⟨m, fun x ↦ hm.comp (Continuous.prodMk_right x), hid, hcomm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0786

end
end _Consolidated_014

-- Source: TbeOp0587/Weight.lean
section _Consolidated_015

/-!
# Weight of the space of marked compact sets

A Vietoris basis is indexed by finite subfamilies of a basis of the underlying space.
We bound the weight of countable powers using embeddings into cubes, and get the reverse
bound by embedding the space as constant marks on singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function
open TopologyByExample.OpenProblems.Solutions.TbeOp3216
open scoped Cardinal

private theorem infinite_weight (X : Type) [TopologicalSpace X] [T1Space X] [Infinite X] :
    ℵ₀ ≤ topWeight X := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight X
  let f : X → Set B := fun x ↦ {U | x ∈ U.val}
  have hf : Injective f := by
    intro x y h
    by_contra hne
    obtain ⟨U, hU, hx, hu⟩ := hB.exists_subset_of_mem_open
      (mem_compl_singleton_iff.mpr hne) isClosed_singleton.isOpen_compl
    have hm : (⟨U, hU⟩ : B) ∈ f x := hx
    rw [h] at hm
    exact (hu hm) rfl
  rw [← he]
  by_contra! hlt
  have : Finite B := Cardinal.lt_aleph0_iff_finite.mp hlt
  exact (Cardinal.aleph0_le_mk X).not_gt
    (Cardinal.lt_aleph0_iff_finite.mpr (Finite.of_injective f hf))

private theorem weight_le_of_embedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) : topWeight X ≤ topWeight Y := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight Y
  exact (topWeight_le_of_isTopologicalBasis (hf.isInducing.isTopologicalBasis hB)).trans
    (Cardinal.mk_image_le.trans_eq he)

private theorem finite_subfamilies {X : Type} (B : Set X) [Infinite B] :
    #({u : Set X | u.Finite ∧ u.Nonempty ∧ u ⊆ B}) ≤ #B := by
  let A := {u : Set X | u.Finite ∧ u.Nonempty ∧ u ⊆ B}
  let f : A → Finset B := fun u ↦ (u.property.1.preimage Subtype.val_injective.injOn).toFinset
  have hf : Injective f := by
    intro u v h
    apply Subtype.ext
    ext x
    by_cases hx : x ∈ B
    · have he : (⟨x, hx⟩ : B) ∈ f u ↔ (⟨x, hx⟩ : B) ∈ f v := by rw [h]
      simpa only [f, Set.Finite.mem_toFinset, mem_preimage] using he
    · exact iff_of_false (fun hu ↦ hx (u.property.2.2 hu)) (fun hv ↦ hx (v.property.2.2 hv))
  exact (Cardinal.mk_le_of_injective hf).trans_eq (Cardinal.mk_finset_of_infinite B)

private theorem weight_nonemptyCompacts (X : Type) [TopologicalSpace X] [T1Space X] [Infinite X] :
    topWeight (NonemptyCompacts X) ≤ topWeight X := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight X
  have : Infinite B := Cardinal.aleph0_le_mk_iff.mp ((infinite_weight X).trans_eq he.symm)
  exact (topWeight_le_of_isTopologicalBasis hB.nonemptyCompacts).trans
    (Cardinal.mk_image_le.trans ((finite_subfamilies B).trans_eq he))

private theorem weight_prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hX : topWeight X ≤ κ) (hY : topWeight Y ≤ κ) :
    topWeight (X × Y) ≤ κ := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight X
  obtain ⟨C, hC, he'⟩ := exists_isTopologicalBasis_mk_eq_topWeight Y
  refine (topWeight_le_of_isTopologicalBasis (hB.prod hC)).trans
    (Cardinal.mk_image2_le.trans ?_)
  rw [he, he']
  exact (mul_le_mul' hX hY).trans_eq (Cardinal.mul_eq_self hκ)

private theorem weight_power (I : Type) [Countable I] {X : Type} [TopologicalSpace X]
    [T35Space X] {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hX : topWeight X ≤ κ) :
    topWeight (I → X) ≤ κ := by
  obtain ⟨J, e, hJ, he⟩ := exists_isEmbedding_pi_unitInterval hκ hX
  have hi : IsEmbedding (fun f : I → X ↦ fun i ↦ e (f i)) :=
    IsEmbedding.piMap (f := fun _ : I ↦ e) fun _ ↦ he
  have hc : (I → J → unitInterval) ≃ₜ (I × J → unitInterval) := Homeomorph.piCurry.symm
  refine (weight_le_of_embedding (hc.isEmbedding.comp hi)).trans
    (topWeight_pi_unitInterval_le hκ ?_)
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  exact (mul_le_mul' ((Cardinal.mk_le_aleph0_iff.mpr inferInstance).trans hκ) hJ).trans_eq
    (Cardinal.mul_eq_self hκ)

/-- Marking a finite family of compacta preserves the weight of an infinite compact
Hausdorff space. -/
theorem topWeight_obj (D X : Type) [Finite D] [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Infinite X] : topWeight (Obj D X) = topWeight X := by
  apply le_antisymm
  · have hκ := infinite_weight X
    exact (weight_le_of_embedding IsEmbedding.subtypeVal).trans
      (weight_prod hκ (weight_power D hκ (weight_nonemptyCompacts X))
        (weight_power ℕ hκ le_rfl))
  · let f : X → Obj D X := fun x ↦ ⟨(fun _ ↦ {x}, fun _ ↦ x), fun _ _ ↦ by simp⟩
    have hf : Continuous f := Continuous.subtype_mk
      ((continuous_pi fun _ ↦ NonemptyCompacts.continuous_singleton).prodMk
        (continuous_pi fun _ ↦ continuous_id)) _
    have hi : Injective f := fun _ _ h ↦ congrArg (fun z : Obj D X ↦ z.val.2 0) h
    exact weight_le_of_embedding (hf.isClosedEmbedding hi).isEmbedding

end TopologyByExample.OpenProblems.Solutions.TbeOp0587

end
end _Consolidated_015

-- Source: TbeOp4110.lean
section _Consolidated_016

/-!
# Every semispectral space is `S`-ifiable

We prove that every semispectral space `X` has an `S`-ification: a spectral map `e : X → Y` to a
spectral space through which every spectral map from `X` to a spectral space factors uniquely by
a spectral map. Here `Y` is the spectrum of the bounded lattice of ICO subsets of `X` (open sets
meeting every compact open set in a compact set), and `e x` is the lattice homomorphism sending
an ICO set to `true` iff it contains `x`. Semispectrality of `X` is not used: the construction
works for every topological space, so for the question as printed the answer is "always".

Source question: Problem BST 1 of Echi–Marzougui–Salhi, *Open Problems in Topology II*
(E. Pearl, ed., 2007), Ch. 61 (read): when is a semispectral space `S`-ifiable?

The construction (the spectrum of the lattice of ICO sets) and the argument were proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean. O. Echi and M. Oueld Abdallahi, "On the spectralification of a hemispectral
space", *J. Algebra Appl.* 10 (2011) 687–699, is reported to answer BST 1 by showing that
spectral spaces form a reflective subcategory of the hemispectral spaces (the paper was not read;
only a summary of its abstract was seen). Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set TopologicalSpace TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4110

/-- Every semispectral space (indeed every topological space) admits an `S`-ification: a
spectral map to a spectral space through which every spectral map to a spectral space factors
uniquely by a spectral map. -/
theorem proved : BstSemispectralSIfiableIsHSpectralifiable := by
  intro X _ _
  refine ⟨Sp X, inferInstance, e, isSpectralSpace_Sp, isSpectralMap_e, ?_⟩
  intro Z _ hZ f hf
  exact existsUnique_lift hZ hf

end TopologyByExample.OpenProblems.Solutions.TbeOp4110

end
end _Consolidated_016

-- Source: Bula/Sections.lean
section _Consolidated_017

/-!
# Two disjoint closed sections for an open map

This is the crowded metrizable case of the Buła property theorem of V. Gutev and
V. Valov, *Open maps having the Bula property*, Fund. Math. 205 (2009), Theorem 1.1.
Repeated finite splitting produces open covers with compatible choices over the fibers.
Applying property C to this sequence gives two disjoint closed sections.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem layers [T4Space X] [ParacompactSpace Y] [RegularSpace Y] (hf : IsOpenMap f)
    (hs : Function.Surjective f) (hc : CrowdedFibers f) :
    ∃ L : ℕ → Layer X Y, ∀ n, Good f L n := by
  classical
  obtain ⟨V,hV,hcov,hfin,_⟩ := precise_refinement (fun _ : Y ↦ (univ : Set Y))
    (fun _ ↦ isOpen_univ) (iUnion_eq_univ_iff.mpr fun y ↦ ⟨y,mem_univ _⟩)
  let blank : Layer X Y := ⟨V,fun _ _ ↦ ∅,hV,hcov,hfin,fun _ _ ↦ isOpen_empty,by simp⟩
  have hz : Good f (fun _ ↦ blank) 0 := by
    intro T ht _ y _ _
    obtain ⟨x,hx⟩ := hs y
    exact ⟨x,hx,fun p hp ↦ (Nat.not_lt_zero _ (ht p hp)).elim⟩
  let S (n : ℕ) := {L : ℕ → Layer X Y // Good f L n}
  choose next hkeep hgood using fun n (v : S n) ↦ extend hf hc v.val n v.property
  let seq : (n : ℕ) → S n := Nat.rec (⟨_,hz⟩ : S 0)
    (fun n v ↦ ⟨next n v,hgood n v⟩)
  let L (i : ℕ) := (seq (i+1)).val i
  have he (i k : ℕ) (hk : i+1 ≤ k) : (seq k).val i = L i := by
    induction k, hk using Nat.le_induction with
    | base => rfl
    | succ k hk ih => exact (hkeep k (seq k) i hk).trans ih
  refine ⟨L,?_⟩
  intro n T ht hi y hy c
  obtain ⟨x,hx,hsx⟩ := (seq n).property T ht hi y
    (fun p hp ↦ (he p.1 n (ht p hp)).symm ▸ hy p hp) c
  exact ⟨x,hx,fun p hp ↦ he p.1 n (ht p hp) ▸ hsx p hp⟩

/-- Two disjoint closed sets map onto the base of an open surjection between metrizable
spaces if the base is a C-space and each fiber has no isolated point. -/
theorem sections [MetrizableSpace X] [MetrizableSpace Y] (hcY : Opit2Ch57To70.IsCSpace Y)
    (hf : Continuous f) (ho : IsOpenMap f) (hs : Function.Surjective f) (hc : CrowdedFibers f) :
    ∃ F H : Set X, IsClosed F ∧ IsClosed H ∧ Disjoint F H ∧ f '' F = univ ∧ f '' H = univ := by
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  obtain ⟨L,hL⟩ := layers ho hs hc
  exact assemble hf hcY L hL

end TopologyByExample.OpenProblems.Solutions.Bula

end
end _Consolidated_017

-- Source: TbeOp2238.lean
section _Consolidated_018

/-!
# Countable regular spaces need not be `AM`-spaces

Problem TBE-OP-2238 (Open Problems in Topology II, Ch. 60, Lviv seminar, Question 3.9) asks
whether every countable regular space is an `AM`-space: whenever `x` is in the closure of `B` but
not in `B`, is `x` in the closure of some metrizable subspace of `B`? The answer is no.

The counterexample is `MaxSpace`, a countable regular space generated by a maximal algebra of
infinite subsets of `ℚ`. Every metrizable subspace of it is discrete, and some point `p` is not
in the closure of any discrete subset of `MaxSpace \ {p}`, while `p` is in the closure of
`MaxSpace \ {p}`. Taking `B = MaxSpace \ {p}` and `x = p` refutes the statement.

## References and sources

* A. Dow, M. G. Tkachenko, V. V. Tkachuk, R. G. Wilson, "Topologies generated by discrete
  subspaces", Glasnik Mat. 37(57) (2002) 187–210, Example 3.4 (countable regular spaces, built
  from van Douwen's countable maximal space, in which a point is not in the closure of any
  discrete subset of its complement); read.
* J. L. Verner, "Lonely points revisited", Comment. Math. Univ. Carolin. 54 (2013) 105–110,
  proof of Theorem 3.5 (first claim), whose recursion the proof that such a point exists follows;
  read.

`MaxSpace` plays the role of van Douwen's space in Example 3.4 of Dow, Tkachenko, Tkachuk and
Wilson, but it is not van Douwen's space: it is not shown to be maximal, only extremally
disconnected and irresolvable, which is what the argument uses. Van Douwen's original paper was
not read. Neither source states the answer to this question; Dow, Tkachenko, Tkachuk and Wilson
work with discrete rather than metrizable subspaces. The maximal-algebra construction and the
deduction that metrizable subspaces are discrete were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not claimed
as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238

open TopologyByExample.OpenProblems.Opit2Ch57To70

/-- **TBE-OP-2238.** Not every countable regular `T₁` space is an `AM`-space. -/
theorem disproved : ¬ LvivCountableRegularSpaceIsAmSpace := by
  intro h
  obtain ⟨p, hp⟩ := MaxSpace.exists_untouchable
  obtain ⟨C, hCB, hCm, hpC⟩ := h MaxSpace inferInstance inferInstance inferInstance {p}ᶜ p
    ⟨MaxSpace.mem_closure_compl_singleton p, fun h => h rfl⟩
  exact hp C hCB (MaxSpace.isDiscrete_of_metrizable C hCm) hpC

end TopologyByExample.OpenProblems.Solutions.TbeOp2238

end
end _Consolidated_018

-- Source: TbeOp2411.lean
section _Consolidated_019

/-!
# Countably tight topological groups need not be `AD`-spaces

Problem TBE-OP-2411 (Open Problems in Topology II, Ch. 60, Lviv seminar, Question 3.6) asks
whether every Hausdorff topological group of countable tightness is an `AD`-space: whenever `x`
is in the closure of `B` but not in `B`, is `x` in the closure of some discrete subspace of
`B`? The answer is no.

The countable regular space `MaxSpace` of TBE-OP-2238 has a clopen basis, every metrizable
subspace of it is discrete, and some point `p` lies in the closure of `MaxSpace \ {p}` but not
in the closure of any discrete subset of it. Embedding `MaxSpace` in the countable subgroup of a
power of the two-point group generated by its image gives a countable, hence countably tight,
Hausdorff topological group, and the image of `MaxSpace \ {p}` with the image of `p` refutes
the statement.

## References and sources

* A. Dow, M. G. Tkachenko, V. V. Tkachuk, R. G. Wilson, "Topologies generated by discrete
  subspaces", Glasnik Mat. 37(57) (2002) 187–210, Example 3.4 (van Douwen's countable maximal
  space) and Example 4.3(1) (it embeds in a power of the two-point group); read.
* J. L. Verner, "Lonely points revisited", Comment. Math. Univ. Carolin. 54 (2013) 105–110,
  proof of Theorem 3.5 (first claim); read.

Neither source states the answer to this question, and `MaxSpace` is not shown to be van Douwen's
maximal space. The construction of the space, and its embedding in a countable Boolean group,
were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2411

open TopologyByExample.OpenProblems.Opit2Ch57To70 TopologyByExample.OpenProblems.Solutions.TbeOp2238

/-- **TBE-OP-2411.** Not every countably tight Hausdorff topological group is an `AD`-space. -/
theorem disproved : ¬ LvivCountablyTightGroupIsAdSpace := by
  obtain ⟨p, hp⟩ := MaxSpace.exists_untouchable
  exact not_lvivCountablyTightGroupIsAdSpace_of MaxSpace.isTopologicalBasis_isClopen
    (MaxSpace.mem_closure_compl_singleton p) hp

end TopologyByExample.OpenProblems.Solutions.TbeOp2411

end
end _Consolidated_019

-- Source: TbeOp2840.lean
section _Consolidated_020

/-!
# Countably tight topological groups need not be `AM`-spaces

Problem TBE-OP-2840 (Open Problems in Topology II, Ch. 60, Lviv seminar, Question 3.6) asks
whether every Hausdorff topological group of countable tightness is an `AM`-space: whenever `x`
is in the closure of `B` but not in `B`, is `x` in the closure of some metrizable subspace of
`B`? The answer is no.

The countable regular space `MaxSpace` of TBE-OP-2238 has a clopen basis, every metrizable
subspace of it is discrete, and some point `p` lies in the closure of `MaxSpace \ {p}` but not
in the closure of any discrete subset of it. Embedding `MaxSpace` in the countable subgroup of a
power of the two-point group generated by its image gives a countable, hence countably tight,
Hausdorff topological group, and the image of `MaxSpace \ {p}` with the image of `p` refutes
the statement.

## References and sources

* A. Dow, M. G. Tkachenko, V. V. Tkachuk, R. G. Wilson, "Topologies generated by discrete
  subspaces", Glasnik Mat. 37(57) (2002) 187–210, Example 3.4 (van Douwen's countable maximal
  space) and Example 4.3(1) (it embeds in a power of the two-point group); read.
* J. L. Verner, "Lonely points revisited", Comment. Math. Univ. Carolin. 54 (2013) 105–110,
  proof of Theorem 3.5 (first claim); read.

Neither source states the answer to this question, and `MaxSpace` is not shown to be van Douwen's
maximal space. The construction of the space, and its embedding in a countable Boolean group,
were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2840

open TopologyByExample.OpenProblems.Opit2Ch57To70 TopologyByExample.OpenProblems.Solutions.TbeOp2238

/-- **TBE-OP-2840.** Not every countably tight Hausdorff topological group is an `AM`-space. -/
theorem disproved : ¬ LvivCountablyTightGroupIsAmSpace := by
  obtain ⟨p, hp⟩ := MaxSpace.exists_untouchable
  exact not_lvivCountablyTightGroupIsAmSpace_of MaxSpace.isTopologicalBasis_isClopen
    (MaxSpace.mem_closure_compl_singleton p) hp MaxSpace.isDiscrete_of_metrizable

end TopologyByExample.OpenProblems.Solutions.TbeOp2840

end
end _Consolidated_020

-- Source: TbeOp0587/Normal.lean
section _Consolidated_021

/-!
# Normality and bicommutativity of marked compact sets

For a continuous map of compacta the range is detected on the compact coordinates alone.
All the marks lift because they belong to every compact coordinate. For a square one
intersects two preimages in each coordinate and lifts the marks through the characteristic
map. This works even for diagrams whose individual arrows are not onto.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function

open Opit2Ch57To70

section

variable {D X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem act_id (D X : Type) [TopologicalSpace X] : act D (id : X → X) = id := by
  funext z
  refine Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))
  · exact (act_sets continuous_id z d).trans (NonemptyCompacts.map_id _)
  · exact act_marks continuous_id z n

private theorem act_injective (D : Type) (hf : IsEmbedding f) : Injective (act D f) := by
  intro z w h
  refine Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))
  · apply NonemptyCompacts.map_injective hf.continuous hf.injective
    rw [← act_sets hf.continuous, ← act_sets hf.continuous, h]
  · apply hf.injective
    rw [← act_marks hf.continuous, ← act_marks hf.continuous, h]

private theorem mem_range_act [Nonempty D] [CompactSpace X] [T2Space Y]
    (hf : Continuous f) (w : Obj D Y) :
    w ∈ range (act D f) ↔ ∀ d, (w.val.1 d : Set Y) ⊆ range f := by
  constructor
  · rintro ⟨z, rfl⟩ d
    rw [act_sets hf, NonemptyCompacts.coe_map]
    exact image_subset_range _ _
  · intro h
    obtain ⟨d₀⟩ := ‹Nonempty D›
    choose x hx using fun n ↦ h d₀ (w.property d₀ n)
    have hm (d : D) (n : ℕ) : x n ∈ f ⁻¹' (w.val.1 d : Set Y) := by
      rw [Set.mem_preimage, hx n]
      exact w.property d n
    let K (d : D) : NonemptyCompacts X :=
      { carrier := f ⁻¹' (w.val.1 d : Set Y)
        isCompact' := ((w.val.1 d).isCompact.isClosed.preimage hf).isCompact
        nonempty' := ⟨x 0, hm d 0⟩ }
    let z : Obj D X := ⟨(K, x), hm⟩
    refine ⟨z, Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))⟩
    · rw [act_sets hf]
      exact NonemptyCompacts.ext (image_preimage_eq_of_subset (h d))
    · exact (act_marks hf z n).trans (hx n)

private theorem mem_range_inclusion [Nonempty D] [CompactSpace X] [T2Space X]
    {A : Set X} (hA : IsClosed A) (w : Obj D X) :
    w ∈ range (act D (Subtype.val : A → X)) ↔ ∀ d, (w.val.1 d : Set X) ⊆ A := by
  have := hA.isClosedEmbedding_subtypeVal.compactSpace
  have he : range (Subtype.val : A → X) = A := by ext; simp only [Subtype.range_coe_subtype,
      ofPred_mem_eq]
  rw [mem_range_act continuous_subtypeVal, he]

end

/-- The functor of a finite nonempty family of compact sets sharing a sequence of marks
is normal in Shchepin's sense. -/
theorem isNormal (D : Type) [Finite D] [Nonempty D] :
    IsNormalCompFunctor (Obj D) (fun _ _ ↦ inferInstance) (@act D) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro X _ _ _
    exact ⟨compactSpace_obj D X, inferInstance⟩
  · intro X Y _ _ _ _ _ _ f hf
    exact continuous_act D hf
  · intro X _ _ _
    exact act_id D X
  · intro X Y Z _ _ _ _ _ _ _ _ _ f g hf hg
    exact act_comp D hf hg
  · intro X Y _ _ _ _ _ _ f hf
    have := compactSpace_obj D X
    exact ((continuous_act D hf.continuous).isClosedEmbedding (act_injective D hf)).isEmbedding
  · intro X Y _ _ _ _ _ _ f hf hs w
    exact (mem_range_act hf w).mpr (fun _ y _ ↦ hs y)
  · intro X _ _ _ _
    exact topWeight_obj D X
  · intro X _ _ _
    refine ⟨fun _ ↦ inferInstance, ?_, ?_⟩
    · intro _
      exact ⟨fun z ↦ isEmptyElim (z.val.2 0)⟩
    · rintro ⟨x⟩
      exact ⟨⟨(fun _ ↦ {x}, fun _ ↦ x), fun _ _ ↦ by simp only [NonemptyCompacts.mem_singleton]⟩⟩
  · intro X _ _ _ ι A hA
    ext w
    rw [mem_range_inclusion (isClosed_iInter hA), mem_iInter]
    constructor
    · intro h i
      exact (mem_range_inclusion (hA i) w).mpr fun d ↦
        (h d).trans (iInter_subset A i)
    · intro h d
      exact subset_iInter fun i ↦ (mem_range_inclusion (hA i) w).mp (h i) d
  · intro X Y _ _ _ _ _ _ f A hf hA
    ext w
    rw [mem_range_inclusion (hA.preimage hf), mem_preimage, mem_range_inclusion hA]
    simp only [act_sets hf, NonemptyCompacts.coe_map, image_subset_iff]
  · intro I _ hI X _ hX p hp _ hc
    have : ∀ i, CompactSpace (X i) := fun i ↦ (hX i).1
    have : ∀ i, T2Space (X i) := fun i ↦ (hX i).2
    exact preserves_limits hI hp hc D

/-- Tuples over matching sides of a bicommutative square lift simultaneously. -/
theorem isBicommutative (D : Type) : IsBicommutativeFunctor (Obj D) (@act D) := by
  intro X Y Z T _ _ _ _ _ _ _ _ _ _ _ _ f g h u hf hg hh hu _ hs y z he
  have hmarks (n : ℕ) : h (y.val.2 n) = u (z.val.2 n) := by
    rw [← act_marks hh, ← act_marks hu, he]
  choose x hx using fun n ↦ hs _ _ (hmarks n)
  have hsets (d : D) : h '' (y.val.1 d : Set Y) = u '' (z.val.1 d : Set Z) := by
    have eq := congrArg (fun w : Obj D T ↦ w.val.1 d) he
    simp only [act_sets hh, act_sets hu] at eq
    exact congrArg (fun K : NonemptyCompacts T ↦ (K : Set T)) eq
  let E (d : D) := f ⁻¹' (y.val.1 d : Set Y) ∩ g ⁻¹' (z.val.1 d : Set Z)
  have hE (d : D) (n : ℕ) : x n ∈ E d := by
    simp only [E, mem_inter_iff, mem_preimage, (hx n).1, (hx n).2]
    exact ⟨y.property d n, z.property d n⟩
  let K (d : D) : NonemptyCompacts X :=
    { carrier := E d
      isCompact' := (((y.val.1 d).isCompact.isClosed.preimage hf).inter
        ((z.val.1 d).isCompact.isClosed.preimage hg)).isCompact
      nonempty' := ⟨x 0, hE d 0⟩ }
  let w : Obj D X := ⟨(K, x), hE⟩
  refine ⟨w, Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_)),
    Subtype.ext (Prod.ext (funext fun d ↦ ?_) (funext fun n ↦ ?_))⟩
  · rw [act_sets hf]
    apply NonemptyCompacts.ext
    change f '' E d = (y.val.1 d : Set Y)
    refine Set.Subset.antisymm (image_subset_iff.mpr inter_subset_left) ?_
    intro a ha
    have ham : h a ∈ u '' (z.val.1 d : Set Z) := by
      rw [← hsets d]
      exact mem_image_of_mem _ ha
    obtain ⟨b, hb, hba⟩ := ham
    obtain ⟨v, hva, hvb⟩ := hs a b hba.symm
    exact ⟨v, ⟨show f v ∈ (y.val.1 d : Set Y) from hva.symm ▸ ha,
      show g v ∈ (z.val.1 d : Set Z) from hvb.symm ▸ hb⟩, hva⟩
  · exact (act_marks hf w n).trans (hx n).1
  · rw [act_sets hg]
    apply NonemptyCompacts.ext
    change g '' E d = (z.val.1 d : Set Z)
    refine Set.Subset.antisymm (image_subset_iff.mpr inter_subset_right) ?_
    intro b hb
    have hbm : u b ∈ h '' (y.val.1 d : Set Y) := by
      rw [hsets d]
      exact mem_image_of_mem _ hb
    obtain ⟨a, ha, hab⟩ := hbm
    obtain ⟨v, hva, hvb⟩ := hs a b hab
    exact ⟨v, ⟨show f v ∈ (y.val.1 d : Set Y) from hva.symm ▸ ha,
      show g v ∈ (z.val.1 d : Set Z) from hvb.symm ▸ hb⟩, hvb⟩
  · exact (act_marks hg w n).trans (hx n).2

end TopologyByExample.OpenProblems.Solutions.TbeOp0587

end
end _Consolidated_021

-- Source: Bula/IntervalOpen.lean
section _Consolidated_022

/-!
# Nested open sections for the interval lifting problem

Following the splitting step in Gutev and Valov, *Open maps having the Bula property*,
Corollary 5.4, each open set meeting every fiber contains two more such open sets
with disjoint closures contained in their parent.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Function
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem shrink_onto [MetrizableSpace X] [MetrizableSpace Y]
    (hf : Continuous f) (ho : IsOpenMap f) {U : Set X} (hU : IsOpen U) (hs : f '' U = univ) :
    ∃ V : Set X, IsOpen V ∧ f '' V = univ ∧ closure V ⊆ U := by
  classical
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  have ex (y : Y) : ∃ W : Set X, IsOpen W ∧ closure W ⊆ U ∧ y ∈ f '' W := by
    obtain ⟨x,hx,hxy⟩ := hs ▸ mem_univ y
    obtain ⟨W,ho,hxW,hWU⟩ := normal_exists_closure_subset
      (isClosed_singleton (x := x)) hU (singleton_subset_iff.mpr hx)
    exact ⟨W, ho, hWU, x, hxW (mem_singleton x), hxy⟩
  choose W hWo hWU hyW using ex
  have hcov : (⋃ y, f '' W y) = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hyW y⟩
  obtain ⟨O,hOo,hOc,hOf,hOs⟩ := precise_refinement (fun y ↦ f '' W y) (fun y ↦ ho _ (hWo y)) hcov
  obtain ⟨C,hCc,hCl,hCs⟩ := exists_iUnion_eq_closed_subset hOo hOf.point_finite hOc
  let K := ⋃ y, f ⁻¹' C y ∩ closure (W y)
  have hK : IsClosed K := ((hOf.preimage_continuous hf).subset
    (fun i ↦ inter_subset_left.trans (preimage_mono (hCs i)))).isClosed_iUnion
    fun i ↦ ((hCl i).preimage hf).inter isClosed_closure
  have hKU : K ⊆ U := iUnion_subset fun i ↦ inter_subset_right.trans (hWU i)
  obtain ⟨V,hV,hKV,hVU⟩ := normal_exists_closure_subset hK hU hKU
  refine ⟨V,hV,eq_univ_of_forall fun y ↦ ?_,hVU⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hCc ▸ mem_univ y)
  obtain ⟨x,hx,hxy⟩ := hOs i (hCs i hi)
  exact ⟨x,hKV (mem_iUnion.mpr ⟨i, show f x ∈ C i from hxy.symm ▸ hi, subset_closure hx⟩),hxy⟩

/-- An open set meeting every fiber contains two open sets meeting every fiber whose
closures are disjoint and contained in the given open set. -/
theorem split_open_onto [MetrizableSpace X] [MetrizableSpace Y] (hC : Opit2Ch57To70.IsCSpace Y)
    (hf : Continuous f) (ho : IsOpenMap f) (hc : CrowdedFibers f)
    {U : Set X} (hU : IsOpen U) (hs : f '' U = univ) :
    ∃ V : Bool → Set X, (∀ b, IsOpen (V b) ∧ f '' V b = univ ∧ closure (V b) ⊆ U) ∧
      Disjoint (closure (V false)) (closure (V true)) := by
  classical
  let r (x : U) := f x.val
  have hop : IsOpenMap ((↑) : U → X) := hU.isOpenMap_subtypeVal
  have hr : Surjective r := by
    intro y
    obtain ⟨x,hx,hxy⟩ := hs ▸ mem_univ y
    exact ⟨⟨x,hx⟩,hxy⟩
  have hcr : CrowdedFibers r := by
    intro x W hW hx
    obtain ⟨z,⟨a,ha,rfl⟩,he,hne⟩ := hc x.val _ (hop _ hW) ⟨x,hx,rfl⟩
    exact ⟨a,ha,he,fun h ↦ hne (congrArg Subtype.val h)⟩
  obtain ⟨A,B,hA,hB,hdis,hAf,hBf⟩ := sections hC (hf.comp continuous_subtypeVal)
    (ho.comp hop) hr hcr
  let _ := metrizableSpaceMetric X
  obtain ⟨P,Q,hP,hQ,hAP,hBQ,hPQ⟩ := normal_separation hA hB hdis
  have step (D K : Set U) (hD : IsOpen D) (hKD : K ⊆ D) (hKf : r '' K = univ) :
      ∃ V : Set X, IsOpen V ∧ f '' V = univ ∧ closure V ⊆ Subtype.val '' D := by
    apply shrink_onto hf ho (hop _ hD)
    apply eq_univ_of_forall
    intro y
    obtain ⟨x,hx,hxy⟩ := hKf ▸ mem_univ y
    exact ⟨_,⟨x,hKD hx,rfl⟩,hxy⟩
  obtain ⟨V,hV,hVf,hVP⟩ := step P A hP hAP hAf
  obtain ⟨W,hW,hWf,hWQ⟩ := step Q B hQ hBQ hBf
  refine ⟨fun b ↦ cond b W V, ?_, ?_⟩
  · intro b
    cases b
    · exact ⟨hV,hVf,hVP.trans (by rintro _ ⟨x,_,rfl⟩; exact x.property)⟩
    · exact ⟨hW,hWf,hWQ.trans (by rintro _ ⟨x,_,rfl⟩; exact x.property)⟩
  · exact (disjoint_image_of_injective Subtype.val_injective hPQ).mono hVP hWQ

end TopologyByExample.OpenProblems.Solutions.Bula

end
end _Consolidated_022

-- Source: TbeOp2507.lean
section _Consolidated_023

/-!
# A proper upper semicontinuous compact-valued selection

Project the graph of the given lower semicontinuous map onto the base. This is an
open map with compact crowded fibers. Of two disjoint closed sections, retain one
as a point to omit in each fiber. Its complement contains an upper semicontinuous
compact-valued section, as in Gutev and Valov, *Open maps having the Bula property*,
Fund. Math. 205 (2009), Corollary 4.3.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2507

/-- The proper upper semicontinuous selection asked for in Problem 3.4. -/
theorem proved : Opit2Ch57To70.NorthBayGutevLscPerfectCompactValuedProperUscSelection := by
  classical
  intro X Y _ _ _ _ hc φ hφ hp
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  let Z := {p : Y × X // p.2 ∈ φ p.1}
  let f (z : Z) := z.val.1
  let q (z : Z) := z.val.2
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hq : Continuous q := continuous_snd.comp continuous_subtypeVal
  have hs : Function.Surjective f := fun y ↦ by
    obtain ⟨x,hx⟩ := (hφ.1 y).2
    exact ⟨⟨(y,x),hx⟩,rfl⟩
  have ho : IsOpenMap f := by
    intro U hU
    obtain ⟨O,hO,rfl⟩ := isOpen_induced_iff.mp hU
    apply isOpen_iff_mem_nhds.mpr
    rintro _ ⟨z,hz,rfl⟩
    obtain ⟨V,W,hV,hW,hy,hx,hprod⟩ := isOpen_prod_iff.mp hO _ _ hz
    filter_upwards [hV.mem_nhds hy, (hφ.2 W hW).mem_nhds (show (φ (f z) ∩ W).Nonempty from
      ⟨q z,z.property,hx⟩)] with t ht h
    obtain ⟨u,hu,hw⟩ := h
    exact ⟨⟨(t,u),hu⟩,hprod ⟨ht,hw⟩,rfl⟩
  have hcrow : Bula.CrowdedFibers f := by
    intro z U hU hz
    obtain ⟨O,hO,rfl⟩ := isOpen_induced_iff.mp hU
    obtain ⟨V,W,_,hW,hy,hx,hprod⟩ := isOpen_prod_iff.mp hO _ _ hz
    obtain ⟨u,⟨hu,hw⟩,hne⟩ := hp (f z) (q z) z.property W hW hx
    exact ⟨⟨(f z,u),hu⟩,hprod ⟨hy,hw⟩,rfl,fun h ↦ hne (congrArg q h)⟩
  have hk (y : Y) : IsCompact (f ⁻¹' {y}) := by
    let e (a : φ y) : Z := ⟨(y,a.val),a.property⟩
    have he : Continuous e := (continuous_const.prodMk continuous_subtypeVal).subtype_mk _
    have heq : range e = f ⁻¹' {y} := by
      ext z
      constructor
      · rintro ⟨a,rfl⟩
        rfl
      · rcases z with ⟨⟨t,x⟩,hx⟩
        rintro (rfl : t = y)
        exact ⟨⟨x,hx⟩,rfl⟩
    have : CompactSpace (φ y) := isCompact_iff_compactSpace.mp (hφ.1 y).1
    exact heq ▸ isCompact_range he
  obtain ⟨F,H,_,hH,hd,hF,himg⟩ := Bula.sections hc hf ho hs hcrow
  have hs' : f '' Hᶜ = univ := eq_univ_of_subset (image_mono hd.subset_compl_right) hF
  obtain ⟨K,hK,hu⟩ := Bula.compact_section hf ho hk hH.isOpen_compl hs'
  refine ⟨fun y ↦ q '' K y,⟨fun y ↦ ⟨(hK y).1.image hq,(hK y).2.1.image q⟩,
    fun U hU ↦ ?_⟩,?_⟩
  · simpa only [image_subset_iff] using hu (q ⁻¹' U) (hU.preimage hq)
  · intro y
    constructor
    · rintro _ ⟨z,hz,rfl⟩
      have he : f z = y := ((hK y).2.2 hz).2
      exact he ▸ z.property
    · obtain ⟨z,hz,hy⟩ := eq_univ_iff_forall.mp himg y
      refine ⟨q z,?_,?_⟩
      · exact hy ▸ z.property
      · rintro ⟨w,hw,he⟩
        have hwy : f w = y := ((hK y).2.2 hw).2
        have eqw : w = z := Subtype.ext (Prod.ext (hwy.trans hy.symm) he)
        exact ((hK y).2.2 hw).1 (eqw ▸ hz)

end TopologyByExample.OpenProblems.Solutions.TbeOp2507

end
end _Consolidated_023

-- Source: TbeOp2508.lean
section _Consolidated_024

/-!
# Two closed sections for an open map with perfect compact fibers

Gutev and Valov, *Open maps having the Bula property*, Fund. Math. 205 (2009), Theorem 1.1,
implies the affirmative answer to Problem 3.3 of Chapter 65 of *Open Problems in Topology II*.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2508

/-- The two disjoint closed sets in Problem 3.3 exist. -/
public theorem proved :
    Opit2Ch57To70.NorthBayGutevOpenMapCspaceDisjointClosedSurjectiveSections := by
  intro X Y _ _ _ _ hc f hf ho hs hp
  apply Bula.sections hc hf ho hs
  intro x U hU hx
  obtain ⟨z,hz,hn⟩ := (hp (f x)).2 x rfl U hU hx
  exact ⟨z,hz.2,hz.1,hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2508

end _Consolidated_024

-- Source: TbeOp0587.lean
section _Consolidated_025

/-!
# Two negative answers about functors on compact Hausdorff spaces

TBE-OP-0587 and TBE-OP-3044 are Questions 5.1 and 5.2 in Banakh, Bokalo, Guran,
Radul and Zarichnyi, *Problems from the Lviv topological seminar*, in *Open Problems in
Topology II*, Chapter 60, §5.

Use the normal bicommutative functor of a finite family of nonempty compact sets sharing
a sequence of marked points. With two sets a quotient identifying two distinct points can
enlarge their intersection after taking images. This obstructs openness. With just one
set the functor is open, but restricting the compact set to the diagonal in a product of
two finite discrete spaces imposes infinitely many equalities on the projected marks.
Their joint image fails to be open.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function

open Opit2Ch57To70

/-- TBE-OP-0587. Normality and bicommutativity do not imply openness. -/
theorem disproved : ¬ LvivShchepinNormalBicommutativeFunctorIsOpen := by
  intro h
  exact not_isOpenFunctor
    (h (Obj Bool) (fun _ _ ↦ inferInstance) (@act Bool) (isNormal Bool) (isBicommutative Bool))

/-- TBE-OP-3044. A normal open functor can fail open-bicommutativity. -/
theorem disproved3044 : ¬ LvivNormalOpenFunctorIsOpenBicommutative := by
  intro h
  apply not_isOpenBicommutativeFunctor
  apply h (Obj Unit) (fun _ _ ↦ inferInstance) (@act Unit) (isNormal Unit)
  intro X Y _ _ _ _ _ _ f hf ho _
  exact isOpenMap_act_unit hf ho

end TopologyByExample.OpenProblems.Solutions.TbeOp0587

end
end _Consolidated_025

-- Source: Bula/Interval.lean
section _Consolidated_026

/-!
# Lifting an open map to the product with the unit interval

Iterate the splitting of an open set meeting every fiber as in Gutev and Valov,
*Open maps having the Bula property*, Theorem 5.1 and Corollary 5.4.
On a closed subset of the domain each point follows one branch of a binary tree.
Compactness of a fiber makes every branch occur in that fiber. Mapping binary
sequences onto the interval and applying the Tietze extension theorem gives a
single continuous interval coordinate on the domain.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Bula

private def Word : ℕ → Type
  | 0 => Unit
  | n+1 => Word n × Bool

private instance wordFinite (n : ℕ) : Finite (Word n) := by
  induction n with
  | zero => exact inferInstanceAs (Finite Unit)
  | succ n ih => exact inferInstanceAs (Finite (Word n × Bool))

private def level {A : Type} (a : A) (fork : A → Bool → A) : (n : ℕ) → Word n → A
  | 0, _ => a
  | n+1, (s,b) => fork (level a fork n s) b

private def prefixWord (b : ℕ → Bool) : (n : ℕ) → Word n
  | 0 => ()
  | n+1 => (prefixWord b n, b n)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- For compact crowded fibers, a single interval coordinate is surjective on every fiber. -/
theorem intervalLift [MetrizableSpace X] [MetrizableSpace Y] (hC : Opit2Ch57To70.IsCSpace Y)
    (hf : Continuous f) (ho : IsOpenMap f) (hs : Surjective f) (hc : CrowdedFibers f)
    (hk : ∀ y : Y, IsCompact (f ⁻¹' {y})) :
    ∃ g : X → Y × unitInterval, Continuous g ∧ Surjective g ∧ ∀ x, (g x).1 = f x := by
  classical
  let Ω := {U : Set X // IsOpen U ∧ f '' U = univ}
  let root : Ω := ⟨univ,isOpen_univ,by simpa only [image_univ] using hs.range_eq⟩
  have ex (s : Ω) : ∃ v : Bool → Ω, (∀ b, closure (v b).val ⊆ s.val) ∧
      Disjoint (closure (v false).val) (closure (v true).val) := by
    obtain ⟨V,hV,hdis⟩ := split_open_onto hC hf ho hc s.property.1 s.property.2
    exact ⟨fun b ↦ ⟨V b,(hV b).1,(hV b).2.1⟩,fun b ↦ (hV b).2.2,hdis⟩
  choose fork below apart using ex
  let tree (n : ℕ) (s : Word n) := level root fork n s
  let cell (n : ℕ) (s : Word n) := closure (tree n s).val
  have child (n : ℕ) (s : Word n) (b : Bool) :
      cell (n+1) (s,b) ⊆ cell n s := (below (tree n s) b).trans subset_closure
  have sep (n : ℕ) (s t : Word n) (hne : s ≠ t) : Disjoint (cell n s) (cell n t) := by
    induction n with
    | zero => exact (hne (Subsingleton.elim (α := Unit) _ _)).elim
    | succ n ih =>
      obtain ⟨s,a⟩ := s
      obtain ⟨t,b⟩ := t
      by_cases hst : s = t
      · subst t
        cases a <;> cases b
        · exact (hne rfl).elim
        · exact apart _
        · exact (apart _).symm
        · exact (hne rfl).elim
      · exact (ih s t hst).mono (child n s a) (child n t b)
  let digit (n : ℕ) (b : Bool) := ⋃ s : Word n, cell (n+1) (s,b)
  have hdigit (n : ℕ) (b : Bool) : IsClosed (digit n b) :=
    isClosed_iUnion_of_finite (fun _ ↦ isClosed_closure)
  have dd (n : ℕ) : Disjoint (digit n false) (digit n true) := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨s,hs⟩ := mem_iUnion.mp hx
    obtain ⟨t,ht⟩ := mem_iUnion.mp hy
    have hne : (s,false) ≠ (t,true) := fun h ↦ Bool.false_ne_true (congrArg Prod.snd h)
    exact disjoint_left.mp (sep (n+1) (s,false) (t,true) hne) hs ht
  let P := ⋂ n, digit n false ∪ digit n true
  have hP : IsClosed P := isClosed_iInter fun n ↦ (hdigit n false).union (hdigit n true)
  let D (n : ℕ) := (Subtype.val : P → X) ⁻¹' digit n true
  have hD (n : ℕ) : IsClopen (D n) := by
    refine ⟨(hdigit n true).preimage continuous_subtypeVal, ?_⟩
    have he : D n = ((Subtype.val : P → X) ⁻¹' digit n false)ᶜ := by
      ext x
      have hboth := mem_iInter.mp x.property n
      exact ⟨fun h1 h0 ↦ disjoint_left.mp (dd n) h0 h1,fun hn ↦ hboth.resolve_left hn⟩
    rw [he]
    exact ((hdigit n false).preimage continuous_subtypeVal).isOpen_compl
  let code (x : P) (n : ℕ) := (D n).boolIndicator x
  have hcode : Continuous code := continuous_pi fun n ↦
    (continuous_boolIndicator_iff_isClopen _).mpr (hD n)
  have branch (y : Y) (b : ℕ → Bool) : ∃ x : P, f x.val = y ∧ code x = b := by
    let K (n : ℕ) := (f ⁻¹' {y}) ∩ cell n (prefixWord b n)
    have hseq (n : ℕ) : K (n+1) ⊆ K n :=
      inter_subset_inter_right _ (child n (prefixWord b n) (b n))
    have hne (n : ℕ) : (K n).Nonempty := by
      obtain ⟨x,hx,hxy⟩ := (tree n (prefixWord b n)).property.2 ▸ mem_univ y
      exact ⟨x,hxy,subset_closure hx⟩
    obtain ⟨x,hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K hseq hne
      ((hk y).inter_right isClosed_closure)
      (fun _ ↦ (isClosed_singleton.preimage hf).inter isClosed_closure)
    have hxd (n : ℕ) : x ∈ digit n (b n) :=
      mem_iUnion.mpr ⟨prefixWord b n,(mem_iInter.mp hx (n+1)).2⟩
    have hxp : x ∈ P := by
      apply mem_iInter.mpr
      intro n
      cases h : b n
      · exact Or.inl (h ▸ hxd n)
      · exact Or.inr (h ▸ hxd n)
    refine ⟨⟨x,hxp⟩,(mem_iInter.mp hx 0).1,?_⟩
    funext n
    cases h : b n
    · apply (D n).notMem_iff_boolIndicator _ |>.mp
      exact fun h1 ↦ disjoint_left.mp (dd n) (h ▸ hxd n) h1
    · exact ((D n).mem_iff_boolIndicator _).mp (show x ∈ digit n true from h ▸ hxd n)
  let u : C(P,unitInterval) := ⟨Real.fromBinary ∘ code, Real.fromBinary_continuous.comp hcode⟩
  let _ := metrizableSpaceMetric X
  obtain ⟨v,hv⟩ := u.exists_restrict_eq hP
  refine ⟨fun x ↦ (f x,v x),hf.prodMk v.continuous,?_,fun _ ↦ rfl⟩
  rintro ⟨y,t⟩
  obtain ⟨b,hb⟩ := Real.fromBinary_surjective t
  obtain ⟨x,hxy,hxb⟩ := branch y b
  refine ⟨x.val, Prod.ext hxy ?_⟩
  have hvx : v x.val = u x := congrArg (fun w : C(P,unitInterval) ↦ w x) hv
  exact hvx.trans ((congrArg Real.fromBinary hxb).trans hb)

end TopologyByExample.OpenProblems.Solutions.Bula

end
end _Consolidated_026

-- Source: TbeOp2065.lean
section _Consolidated_027

/-!
# Lifting a surjection to the interval product

Gutev and Valov, *Open maps having the Bula property*, Fund. Math. 205 (2009),
Theorem 5.1, implies the positive answer to Problem 3.1 of Chapter 65 of
*Open Problems in Topology II*.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2065

/-- The surjection admits an interval coordinate which is onto on every fiber. -/
public theorem proved : Opit2Ch57To70.NorthBayGutevOpenMapCspaceLiftsToIntervalProduct := by
  intro X Y _ _ _ _ hc f hf ho hs hp
  apply Bula.intervalLift hc hf ho hs _ (fun y ↦ (hp y).1)
  intro x U hU hx
  obtain ⟨z,hz,hn⟩ := (hp (f x)).2 x rfl U hU hx
  exact ⟨z,hz.2,hz.1,hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2065

end _Consolidated_027
