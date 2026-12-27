/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.ConeCharts
import TopologyByExample.OpenProblems.Resolved.GraphSpaces
import TopologyByExample.OpenProblems.Resolved.Stars
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import Mathlib.Tactic

/-!
# Finite graphs whose symmetric products are cones

Let `n ≥ 3` and let `X` be a finite graph whose `n`-th symmetric product is homeomorphic to the cone
over a metric continuum. Then `X` is an arc or a simple `m`-od (`op4453`). This answers a question
of A. Illanes in the affirmative.

The cone is contractible, so `X` contains no simple closed curve and is a dendrite. The apex `A` of
the cone lies in the closure of every nonempty open and closed part of the set of the points with a
Euclidean neighbourhood. If `b` is a point of `X` where an arc through `b` is not a neighbourhood of
`b`, then no element of such a part contains `b`. So the closure of each component of the complement
of `b` meets `A`, for each such part. Hence `A` contains no point different from `b`, for each
branching point `b`, and there is at most one branching point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval OnePoint
open TopologyByExample.DendriteTheory TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.OpenProblems.Resolved.SymmetricProducts

namespace TopologyByExample.OpenProblems.Resolved.GraphCones

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- A point with a neighbourhood which is an open arc is ordinary. -/
theorem ordinary_of_openArc {b : X} {J : ℝ → X} (hJ : IsOpenEmbedding J) (hJb : J 0 = b) :
    Ordinary b := by
  intro K hK hKi hKb
  let e := Homeomorph.funUnique (Fin 1) ℝ
  have h1 : b ∈ euc 1 X := ⟨J ∘ e, hJ.comp e.isOpenEmbedding, e.symm 0, by
    rw [Function.comp_apply, e.apply_symm_apply, hJb]⟩
  refine mem_of_superset (range_mem_nhds h1 (hK.comp e.continuous) (hKi.comp e.injective)
    (e.symm 0) (by rw [Function.comp_apply, e.apply_symm_apply, hKb])) ?_
  exact range_comp_subset_range _ _

/-- Disjoint open intervals of the line. -/
theorem exists_lines (n : ℕ) : ∃ f : Fin n → ℝ → ℝ, (∀ i, IsOpenEmbedding (f i)) ∧
    Pairwise fun i j ↦ Disjoint (range (f i)) (range (f j)) := by
  choose f hf hfr h using fun i : Fin n ↦ exists_line
    (isOpen_Ioo (a := (i : ℝ)) (b := (i : ℝ) + 1)) (t := (i : ℝ) + 1 / 2)
    (by constructor <;> linarith)
  refine ⟨f, hf, fun i j hij ↦ disjoint_left.2 fun x hx hy ↦ hij ?_⟩
  have h1 := hfr i hx
  have h2 := hfr j hy
  have h3 : (i : ℝ) < (j : ℝ) + 1 := h1.1.trans h2.2
  have h4 : (j : ℝ) < (i : ℝ) + 1 := h2.1.trans h1.2
  norm_cast at h3 h4
  exact Fin.ext (by omega)

/-- **Finite graphs whose symmetric products are cones** (the question of A. Illanes, for `n ≥ 3`):
such a graph is an arc or a simple `m`-od. -/
public theorem op4453 : IllanesHigherSymmetricProductGraphIsCone := by
  intro X _ n hn hX ⟨Y, _, hY, ⟨h⟩⟩
  obtain ⟨hlc, hrim, F, hF, hFe, harc⟩ := exists_vertices hX
  obtain ⟨⟨⟨hnt, hcpt, hconn, hT2⟩, hmet⟩, -⟩ := hX
  obtain ⟨⟨hntY, hcptY, -, hT2Y⟩, -⟩ := hY
  have : NeZero n := ⟨by omega⟩
  have hFo : IsOpen Fᶜ := hF.isClosed.isOpen_compl
  have hinf : ∀ U : Set X, IsOpen U → U.Nonempty → U.Infinite := fun U hU hne ↦ by
    obtain ⟨x, hx⟩ := hne
    exact infinite_of_mem_nhds x (hU.mem_nhds hx)
  have hopen : ∀ U : Set X, IsOpen U → U.Nonempty →
      ∃ J : ℝ → X, IsOpenEmbedding J ∧ range J ⊆ U := fun U hU hne ↦ by
    obtain ⟨x, hx⟩ := ((hinf U hU hne).sdiff hF).nonempty
    obtain ⟨J, h1, h2, -⟩ := harc x hx.2 U hU hx.1
    exact ⟨J, h1, h2⟩
  have harcs : HasArcs X := fun U hU hne ↦ by
    obtain ⟨J, h1, h2⟩ := hopen U hU hne
    exact ⟨J, h1.continuous, h1.injective, h2⟩
  -- the graph is a dendrite
  have : ContractibleSpace (OnePoint (Y × Ico (0 : ℝ) 1)) := contractibleSpace_cone
  have : ContractibleSpace (SymmetricProductSpace X n) := h.contractibleSpace
  have hD : DendriteSpace X := ⟨hcpt, hmet, hconn, hlc, noSimpleClosedCurve hrim (n := n)⟩
  have := TreeMaps.injPath hD
  have := TreeMaps.locPath hD
  -- the branching points
  let B : Set X := {b | ¬ Ordinary b}
  have hBF : B ⊆ F := fun b hb ↦ by
    by_contra hbF
    obtain ⟨J, h1, -, h2⟩ := harc b hbF univ isOpen_univ trivial
    exact hb (ordinary_of_openArc h1 h2)
  have hB : B.Finite := hF.subset hBF
  let A := h.symm ∞
  have hA : ∀ V V' : Set X, IsOpen V → IsOpen V' → Disjoint V V' → Bᶜ ⊆ V ∪ V' → V.Nonempty →
      pts A ⊆ closure V := by
    intro V V' hV hV' hd hc hne
    have hcl : closure ({A | pts A ⊆ V} ∩ euc n (SymmetricProductSpace X n)) ⊆
        {A | pts A ⊆ closure V} :=
      closure_minimal (fun A hA ↦ hA.1.trans subset_closure) (isClosed_subset isClosed_closure)
    refine hcl (apex_mem_closure h ((isOpen_subset hV).inter isOpen_euc) (isOpen_meets hV')
      (disjoint_left.2 ?_) ?_ inter_subset_right ?_)
    · rintro C ⟨hC, -⟩ ⟨x, hx, hxV⟩
      exact disjoint_left.1 hd (hC hx) hxV
    · intro C hC
      by_cases hCV : pts C ⊆ V
      · exact Or.inl ⟨hCV, hC⟩
      · obtain ⟨x, hx, hxV⟩ := not_subset.1 hCV
        have h1 : x ∈ Bᶜ := fun h ↦ h (ordinary_of_mem_euc harcs hC hx)
        exact Or.inr ⟨x, hx, (hc h1).resolve_left hxV⟩
    · obtain ⟨J, hJ, hJV⟩ := hopen V hV hne
      obtain ⟨f, hf, hfd⟩ := exists_lines n
      refine ⟨tuple fun i ↦ J (f i 0), ?_, _, isOpenEmbedding_tuple (J := fun i ↦ J ∘ f i)
        (fun i ↦ hJ.comp (hf i)) (fun i j hij ↦ ?_), 0, rfl⟩
      · rintro _ ⟨i, rfl⟩
        exact hJV (mem_range_self _)
      · dsimp only
        rw [range_comp, range_comp]
        exact (disjoint_image_iff hJ.injective).2 (hfd hij)
  obtain ⟨a, haA⟩ := pts_nonempty A
  refine arc_or_star hD (hF.subset hFe) (a := a) fun b hb ↦ ?_
  -- a branching point `b` different from `a`
  by_contra hbB
  have hbB' : b ∈ B := hbB
  obtain ⟨J, hJ, hJi, hJb, -⟩ : ∃ J : ℝ → X, Continuous J ∧ Function.Injective J ∧ J 0 = b ∧
      range J ∉ 𝓝 b := by
    unfold Ordinary at hbB
    push Not at hbB
    exact hbB
  obtain ⟨c, hcb, hac⟩ : ∃ c, c ≠ b ∧ a ∉ connectedComponentIn {b}ᶜ c := by
    have h1 : J (-1) ≠ b := fun h ↦ by simpa using hJi (h.trans hJb.symm)
    have h2 : J 1 ≠ b := fun h ↦ by simpa using hJi (h.trans hJb.symm)
    by_contra h3
    push Not at h3
    have h4 : connectedComponentIn {b}ᶜ (J (-1)) = connectedComponentIn {b}ᶜ (J 1) :=
      (connectedComponentIn_eq (h3 _ h1)).trans (connectedComponentIn_eq (h3 _ h2)).symm
    let p : Path (J (-1)) (J 1) :=
      ⟨⟨fun t ↦ J (2 * (t : ℝ) - 1), by fun_prop⟩, by norm_num, by norm_num⟩
    have hp : Function.Injective p := fun s t h ↦ Subtype.ext (by
      have := hJi h
      linarith)
    have h5 : b ∈ arcHull (J (-1)) (J 1) := by
      rw [← range_eq_arcHull hD.2.2.2.2 p hp]
      exact ⟨⟨1 / 2, by norm_num, by norm_num⟩, by
        change J (2 * (1 / 2 : ℝ) - 1) = b
        rw [← hJb]
        norm_num⟩
    exact connectedComponentIn_subset _ _ (arcHull_subset isPreconnected_connectedComponentIn
      (mem_connectedComponentIn (F := {b}ᶜ) h1)
      (h4 ▸ mem_connectedComponentIn (F := {b}ᶜ) h2) h5) rfl
  let C := connectedComponentIn {b}ᶜ c
  have hCo : IsOpen C := isOpen_compl_singleton.connectedComponentIn
  let C' := ⋃ x ∈ {b}ᶜ \ C, connectedComponentIn {b}ᶜ x
  have hCo' : IsOpen C' := isOpen_biUnion fun x _ ↦ isOpen_compl_singleton.connectedComponentIn
  have hCC : Disjoint C C' := disjoint_left.2 fun z hz hz' ↦ by
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 hz'
    refine hx.2 ?_
    change x ∈ connectedComponentIn {b}ᶜ c
    rw [connectedComponentIn_eq hz, ← connectedComponentIn_eq hzx]
    exact mem_connectedComponentIn hx.1
  have hmem : ∀ x, x ≠ b → x ∉ C → x ∈ C' := fun x h1 h2 ↦
    mem_iUnion₂.2 ⟨x, ⟨h1, h2⟩, mem_connectedComponentIn h1⟩
  have hBo : IsOpen Bᶜ := hB.isClosed.isOpen_compl
  have h1 := hA (C ∩ Bᶜ) (C' ∩ Bᶜ) (hCo.inter hBo) (hCo'.inter hBo)
    (hCC.mono inter_subset_left inter_subset_left) (fun x hx ↦ by
      by_cases hxC : x ∈ C
      · exact Or.inl ⟨hxC, hx⟩
      · exact Or.inr ⟨hmem x (fun h ↦ hx (h ▸ hbB')) hxC, hx⟩)
    ((hinf C hCo ⟨c, mem_connectedComponentIn hcb⟩).sdiff hB).nonempty haA
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 h1 C' hCo' (hmem a hb.symm hac)
  exact disjoint_left.1 hCC hz'.1 hz

end TopologyByExample.OpenProblems.Resolved.GraphCones
