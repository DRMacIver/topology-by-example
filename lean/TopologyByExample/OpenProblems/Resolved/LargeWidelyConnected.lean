/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.TernaryContinua
import TopologyByExample.Theorems.TinyBundle045
import Mathlib.Tactic

/-!
# Widely connected spaces of large cardinality

For every cardinal there is a Tychonoff widely connected space of at least this cardinality. The
last space of the ternary tower over a suitable well-order is an indecomposable continuum with
`2 ^ λ` composants and at most `2 ^ λ` closed sets. A set with exactly one point in each of
`2 ^ λ` composants which meets every closed set separating the continuum is connected and dense,
and a connected subset with two points is dense because its closure meets two composants.

That such spaces exist is due to D. Lipham, *Large widely-connected spaces* (arXiv:1611.02303);
the construction here was found without that paper.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LargeWidelyConnected

/-! ### Transversals of composants -/

section Transversal

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A closed set whose complement splits into two nonempty open sets. -/
private def IsSep (F : Set X) : Prop :=
  IsClosed F ∧ ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧ Disjoint U V ∧
    Fᶜ = U ∪ V

private theorem exists_isSep [Nontrivial X] {O : Set X} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ F ⊆ O, IsSep F := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨N, hN, hNc, hNO⟩ := exists_mem_nhds_isClosed_subset
    ((hO.inter isOpen_compl_singleton).mem_nhds ⟨hx, fun h : x = y ↦ hy h.symm⟩)
  refine ⟨N \ interior N, fun z hz ↦ (hNO hz.1).1, hNc.sdiff isOpen_interior, interior N, Nᶜ,
    isOpen_interior, hNc.isOpen_compl, ⟨x, mem_interior_iff_mem_nhds.2 hN⟩,
    ⟨y, fun h ↦ (hNO h).2 rfl⟩, disjoint_left.2 fun z hz hz' ↦ hz' (interior_subset hz), ?_⟩
  ext z
  constructor
  · intro h
    by_cases hz : z ∈ N
    · exact Or.inl (by_contra fun h' ↦ h ⟨hz, h'⟩)
    · exact Or.inr hz
  · rintro (h | h) h'
    · exact h'.2 h
    · exact h h'.1

omit [CompactSpace X] [T2Space X] in
private theorem isPreconnected_composant (x : X) : IsPreconnected (composant x) := by
  refine isPreconnected_of_forall x fun y ⟨K, hK, hKc, hKu, hx, hy⟩ ↦
    ⟨K, fun z hz ↦ ⟨K, hK, hKc, hKu, hx, hz⟩, hx, hy, hKc⟩

private theorem sep_meets [ConnectedSpace X] [Nontrivial X] {F : Set X} (hF : IsSep F) (x : X) :
    (F ∩ composant x).Nonempty := by
  by_contra h
  obtain ⟨-, U, V, hU, hV, hUn, hVn, hUV, hcov⟩ := hF
  have hsub : composant x ⊆ U ∪ V := fun z hz ↦ by
    rw [← hcov]; exact fun h' ↦ h ⟨z, h', hz⟩
  have hd := dense_composant x
  obtain ⟨z, -, hz, hz'⟩ := isPreconnected_composant x U V hU hV hsub
    (inter_comm U _ ▸ hd.inter_open_nonempty U hU hUn)
    (inter_comm V _ ▸ hd.inter_open_nonempty V hV hVn)
  exact hUV.notMem_of_mem_left hz hz'

private theorem exists_widely [ConnectedSpace X] [Nontrivial X] (hX : IndecomposableSpace X)
    {J : Type} (p : J → X) (hp : ∀ i j, i ≠ j → ∀ M : Set X, IsClosed M → IsPreconnected M →
      p i ∈ M → p j ∈ M → M = Set.univ) (hJ : #{F : Set X // IsClosed F} ≤ #J) :
    ∃ W : Set X, #W = #J ∧ IsConnected W ∧
      ∀ M : Set X, IsClosed M → IsPreconnected M → (W ∩ M).Nontrivial → M = Set.univ := by
  obtain ⟨F₀, -, hF₀⟩ := exists_isSep (X := X) isOpen_univ univ_nonempty
  have : Nonempty {F : Set X // IsSep F} := ⟨⟨F₀, hF₀⟩⟩
  have hle : #{F : Set X // IsSep F} ≤ #J := (mk_subtype_mono fun F hF ↦ hF.1).trans hJ
  obtain ⟨e⟩ := hle
  let h : J → {F : Set X // IsSep F} := Function.invFun e
  have hh : Function.Surjective h := Function.invFun_surjective e.injective
  choose w hwF hwC using fun j ↦ sep_meets (h j).property (p j)
  have hwd (i j : J) (hij : i ≠ j) (M : Set X) (hM : IsClosed M) (hMc : IsPreconnected M)
      (hi : w i ∈ M) (hj : w j ∈ M) : M = Set.univ := by
    by_contra hMu
    have h1 : w j ∈ composant (w i) := ⟨M, hM.isCompact, hMc, hMu, hi, hj⟩
    obtain ⟨K, hK, hKc, hKu, hKi, hKj⟩ := hX.mem_composant_trans
      (hX.mem_composant_trans (hwC i) h1) (mem_composant_symm (hwC j))
    exact hKu (hp i j hij K hK.isClosed hKc hKi hKj)
  have hinj : Function.Injective w := fun i j hij ↦ by
    by_contra hne
    have := hwd i j hne {w i} isClosed_singleton isPreconnected_singleton rfl hij.symm
    obtain ⟨y, hy⟩ := exists_ne (w i)
    have : y ∈ ({w i} : Set X) := this ▸ mem_univ y
    exact hy this
  have hdense : Dense (range w) := by
    refine dense_iff_inter_open.2 fun O hO hOn ↦ ?_
    obtain ⟨F, hFO, hF⟩ := exists_isSep hO hOn
    obtain ⟨j, hj⟩ := hh ⟨F, hF⟩
    refine ⟨w j, hFO ?_, j, rfl⟩
    have := hwF j
    rwa [hj] at this
  refine ⟨range w, mk_range_eq w hinj, ⟨hdense.nonempty, fun U V hU hV hcov hUn hVn ↦ ?_⟩, ?_⟩
  · by_contra hne
    have hUV : U ∩ V = ∅ := by
      by_contra h'
      exact hne ((inter_comm _ _ ▸ hdense.inter_open_nonempty _ (hU.inter hV)
        (ne_empty_iff_nonempty.1 h')))
    obtain ⟨j, hj⟩ := hh ⟨(U ∪ V)ᶜ, (hU.union hV).isClosed_compl, U, V, hU, hV,
      hUn.mono inter_subset_right, hVn.mono inter_subset_right,
      disjoint_iff_inter_eq_empty.2 hUV, compl_compl _⟩
    have := hwF j
    rw [hj] at this
    exact this (hcov ⟨j, rfl⟩)
  · rintro M hM hMc ⟨_, ⟨⟨i, rfl⟩, hi⟩, _, ⟨⟨j, rfl⟩, hj⟩, hij⟩
    exact hwd i j (fun h ↦ hij (congrArg w h)) M hM hMc hi hj

end Transversal

/-! ### Counting closed sets -/

open TernaryTower

private abbrev Code (Λ : Type) : Type := ℚ × ℚ × Finset (Λ × Fin 3)

private def box {Λ : Type} (c : Code Λ) : Set (Cube Λ) :=
  {x | (c.1 : ℝ) < x.1 ∧ (x.1 : ℝ) < c.2.1 ∧ ∀ e ∈ c.2.2, x.2 e.1 = e.2}

private theorem exists_box {Λ : Type} {U : Set (Cube Λ)} (hU : IsOpen U) {x : Cube Λ}
    (hx : x ∈ U) : ∃ c : Code Λ, x ∈ box c ∧ box c ⊆ U := by
  classical
  obtain ⟨x, y⟩ := x
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 hU x y hx
  obtain ⟨ε, hε, hεu⟩ := Metric.isOpen_iff.1 hu x hxu
  obtain ⟨I, t, ht, hI⟩ := isOpen_pi_iff.1 hv y hyv
  obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show (x : ℝ) - ε < x by linarith)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show (x : ℝ) < x + ε by linarith)
  refine ⟨(p, q, I.image fun i ↦ (i, y i)), ⟨hp2, hq1, fun e he ↦ ?_⟩, fun z hz ↦ ?_⟩
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 he
    rfl
  · refine huv (mk_mem_prod (hεu ?_) (hI fun i hi ↦ ?_))
    · have h1 : (p : ℝ) < z.1 := hz.1
      have h2 : (z.1 : ℝ) < q := hz.2.1
      change |(z.1 : ℝ) - x| < ε
      exact abs_lt.2 ⟨by linarith, by linarith⟩
    · have : z.2 i = y i := hz.2.2 (i, y i) (Finset.mem_image_of_mem _ hi)
      rw [this]; exact (ht i hi).2

private theorem mk_closed_le {Λ : Type} [LinearOrder Λ] [Infinite Λ] :
    #{F : Set (Tower (⊤ : WithTop Λ)) // IsClosed F} ≤ 2 ^ #Λ := by
  let f (F : {F : Set (Tower (⊤ : WithTop Λ)) // IsClosed F}) : Set (Code Λ) :=
    {c | Disjoint (box c) (mk ⊤ ⁻¹' F.val)}
  have key (F G : {F : Set (Tower (⊤ : WithTop Λ)) // IsClosed F}) (h : f F = f G) :
      G.val ⊆ F.val := by
    intro z hz
    by_contra hzF
    obtain ⟨x, rfl⟩ := Quotient.exists_rep z
    obtain ⟨c, hxc, hc⟩ := exists_box
      ((F.property.isOpen_compl).preimage (continuous_mk (⊤ : WithTop Λ))) (x := x) hzF
    have : c ∈ f G := h ▸ (disjoint_left.2 fun w hw hw' ↦ hc hw hw' : c ∈ f F)
    exact this.notMem_of_mem_left hxc hz
  have hinj : Function.Injective f := fun F G h ↦
    Subtype.ext (subset_antisymm (key G F h.symm) (key F G h))
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_set]
  refine power_le_power_left two_ne_zero ?_
  have h1 : #(Λ × Fin 3) = #Λ := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_eq_left (aleph0_le_mk Λ) ((mk_le_aleph0).trans (aleph0_le_mk Λ)) (by simp)
  simp only [mk_prod, lift_id, mk_finset_of_infinite]
  rw [show #Λ * #(Fin 3) = #Λ by simpa only [mk_prod, lift_id] using h1]
  have h2 : #ℚ * #Λ ≤ #Λ := (mul_le_max_of_aleph0_le_right (aleph0_le_mk Λ)).trans
    (max_le (mk_le_aleph0.trans (aleph0_le_mk Λ)) le_rfl)
  exact (mul_le_mul_right h2 _).trans h2

/-! ### The space -/

/-- There are Tychonoff widely connected spaces of arbitrarily large cardinality. -/
public theorem op3327 : Opit2Ch18To37.BellamyWidelyConnectedArbitrarilyLargeCard := by
  intro κ
  let κ' : Cardinal.{0} := max κ ℵ₀
  let L : Type := κ'.ord.ToType
  have hL : #L = κ' := by simp [L]
  have : Infinite L := infinite_iff.2 (hL ▸ le_max_right _ _)
  let Λ : Type := ℕ ×ₗ L
  have hΛ : #Λ = κ' := by
    change #(ℕ × L) = κ'
    rw [mk_prod, lift_id, lift_id, hL, mk_nat]
    exact mul_eq_right (le_max_right _ _) (le_max_right _ _) aleph0_ne_zero
  have : Infinite Λ := infinite_iff.2 (hΛ ▸ le_max_right _ _)
  have : NoMaxOrder Λ := inferInstance
  have : WellFoundedLT Λ := inferInstance
  let X : Type := Tower (⊤ : WithTop Λ)
  have : PreconnectedSpace X := preconnectedSpace _
  have : ConnectedSpace X := { toNonempty := ⟨mk _ a⟩ }
  have : Nontrivial X := ⟨mk _ a, mk _ b, fun h ↦ zero_ne_one (mk_eq_iff.1 h).1⟩
  let p (ρ : L → Bool) : X := pt fun β : Λ ↦ ρ (ofLex β).2
  have hJ : #(L → Bool) = 2 ^ κ' := by simp [hL]
  obtain ⟨W, hW, hWc, hWM⟩ := exists_widely (X := X) indecomposableSpace p
    (fun ρ τ hρτ M hM hMc h1 h2 ↦ by
      obtain ⟨x, hx⟩ := Function.ne_iff.1 hρτ
      refine eq_univ_of_pt_mem (fun β ↦ ⟨toLex ((ofLex β).1 + 1, x), ?_, hx⟩) hM hMc h1 h2
      exact (Prod.Lex.lt_iff.2 (Or.inl (Nat.lt_succ_self _))).le)
    (mk_closed_le.trans (by rw [hJ, hΛ]))
  have hκ : κ ≤ #W := by
    rw [hW, hJ]; exact (le_max_left _ _).trans (cantor κ').le
  have hWn : Nontrivial W := by
    rw [← one_lt_iff_nontrivial, hW, hJ]
    exact (one_lt_aleph0.trans_le (le_max_right _ _)).trans (cantor κ')
  refine ⟨W, inferInstance, inferInstance, hWn, isConnected_iff_connectedSpace.1 hWc, hκ,
    fun C hC hCn ↦ ?_⟩
  rw [IsInducing.subtypeVal.dense_iff]
  intro z
  have hcl := hWM (closure (Subtype.val '' C)) isClosed_closure
    (hC.isPreconnected.image _ continuous_subtypeVal.continuousOn).closure (by
      obtain ⟨x, hx, y, hy, hxy⟩ := hCn
      exact ⟨x, ⟨x.property, subset_closure ⟨x, hx, rfl⟩⟩, y,
        ⟨y.property, subset_closure ⟨y, hy, rfl⟩⟩, fun h ↦ hxy (Subtype.ext h)⟩)
  exact hcl ▸ mem_univ _

end TopologyByExample.OpenProblems.Resolved.LargeWidelyConnected
