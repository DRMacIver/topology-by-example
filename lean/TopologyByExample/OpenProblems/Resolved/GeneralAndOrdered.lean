/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

import Mathlib.Data.Fintype.Order
import Mathlib.Data.Set.Card
public import Mathlib.Order.TeichmullerTukey
import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.SetTheory.Ordinal.Arithmetic
import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactness.NhdsKer
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Topology.Order.Separable
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.GeneralAndOrdered`

Consolidated from 15 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: LSigmaGroup/GdeltaPoint.lean
section _Consolidated_001

/-!
# A `G_δ` point in an `LΣ(≤ n)`-space

Let `X` be a completely regular `T₁` space, and let `Φ : M → Set X` be an upper semicontinuous
map from a second-countable space `M` whose values are finite and cover `X`. If the values have at
most `n` points, then every nonempty `X` has a point `x` with `{x}` a `G_δ` set.

The proof is by induction on the bound `k` for the sizes of the traces `Φ m ∩ H` on a nonempty
closed `G_δ` set `H`. A countable family of continuous functions, indexed by pairs of basic open
sets of `M`, separates any two disjoint traces. A fibre `H₁` of this family is again a closed
`G_δ` set; either it is finite (and then a point of it is `G_δ`), or one can pass to a closed
`G_δ` subset on which every trace is strictly smaller.

O. Okunev and A. Hernández Rendón (Topology Appl. 157 (2010) 1491–1494, Theorem 3 and
Corollary 5) prove more, by a different induction: an `LΣ(≤ n)`-space is a union of `n` subspaces
of countable pseudocharacter and has a dense set of `G_δ` points. The argument here was proposed by
an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.LSigmaGroup

universe u v

variable {X : Type u} [TopologicalSpace X] {M : Type v} [TopologicalSpace M]
  [SecondCountableTopology M]

/-- Upper semicontinuity through a countable base: if `Φ m ⊆ U` with `U` open, some basic open
set of `M` containing `m` maps into `U`. -/
theorem exists_basis_of_usc {Φ : M → Set X} (hΦ : ∀ U : Set X, IsOpen U → IsOpen {m | Φ m ⊆ U})
    {U : Set X} (hU : IsOpen U) {m : M} (hm : Φ m ⊆ U) :
    ∃ B ∈ countableBasis M, m ∈ B ∧ ∀ m' ∈ B, Φ m' ⊆ U := by
  obtain ⟨B, hB, hmB, hBU⟩ :=
    (isBasis_countableBasis M).exists_subset_of_mem_open (show m ∈ {m | Φ m ⊆ U} from hm)
      (hΦ U hU)
  exact ⟨B, hB, hmB, fun m' hm' => hBU hm'⟩

/-- In a completely regular `T₁` space, two disjoint finite sets are separated by a continuous
real function, below `1 / 3` on the first and above `2 / 3` on the second. -/
theorem exists_continuous_sep_of_finite [T1Space X] [CompletelyRegularSpace X] {A A' : Set X}
    (hA : A.Finite) (hA' : A'.Finite) (h : Disjoint A A') :
    ∃ g : X → ℝ, Continuous g ∧ (∀ a ∈ A, g a < 1 / 3) ∧ ∀ b ∈ A', 2 / 3 < g b := by
  have key : ∀ a ∈ A, ∃ f : X → unitInterval, Continuous f ∧ f a = 0 ∧ EqOn f 1 A' :=
    fun a ha => CompletelyRegularSpace.completely_regular a A' hA'.isClosed
      (Set.disjoint_left.1 h ha)
  choose! f hfc hfa hf1 using key
  refine ⟨fun y => ∏ a ∈ hA.toFinset, (f a y : ℝ), ?_, ?_, ?_⟩
  · exact continuous_finsetProd _ fun a ha =>
      continuous_subtypeVal.comp (hfc a (hA.mem_toFinset.1 ha))
  · intro a ha
    simp only
    rw [Finset.prod_eq_zero (i := a) (hA.mem_toFinset.2 ha) (by simp only [hfa a ha, Icc.coe_zero])]
    norm_num
  · intro b hb
    simp only
    rw [Finset.prod_eq_one fun a ha => by simp [hf1 a (hA.mem_toFinset.1 ha) hb]]
    norm_num

variable {Φ : M → Set X}

/-- The inductive step of the `G_δ`-point lemma: for every nonempty closed `G_δ` set `H` on which
all traces `Φ m ∩ H` have at most `k` points, some point of `H` is a `G_δ` point of `X`. -/
theorem exists_isGδ_singleton_aux [T1Space X] [CompletelyRegularSpace X]
    (hcover : ⋃ m, Φ m = univ) (hfin : ∀ m, (Φ m).Finite)
    (husc : ∀ U : Set X, IsOpen U → IsOpen {m | Φ m ⊆ U}) (k : ℕ) :
    ∀ H : Set X, IsClosed H → IsGδ H → H.Nonempty → (∀ m, (Φ m ∩ H).ncard ≤ k) →
      ∃ x ∈ H, IsGδ ({x} : Set X) := by
  classical
  induction k with
  | zero =>
    rintro H - - ⟨y, hy⟩ hk
    have hy' : y ∈ ⋃ m, Φ m := hcover ▸ mem_univ y
    obtain ⟨m, hm⟩ := mem_iUnion.1 hy'
    have h0 := hk m
    rw [Nat.le_zero, Set.ncard_eq_zero ((hfin m).inter_of_left H)] at h0
    exact absurd (h0 ▸ ⟨hm, hy⟩ : y ∈ (∅ : Set X)) (notMem_empty y)
  | succ k ih =>
    rintro H hHc hHg ⟨x₀, hx₀⟩ hk
    let ι := ↥(countableBasis M) × ↥(countableBasis M)
    let P : ι → Prop := fun i => ∃ f : X → ℝ, Continuous f ∧
      (∀ m ∈ (i.1 : Set M), ∀ y ∈ Φ m ∩ H, f y < 1 / 3) ∧
      (∀ m ∈ (i.2 : Set M), ∀ y ∈ Φ m ∩ H, 2 / 3 < f y)
    let f : ι → X → ℝ := fun i => if h : P i then h.choose else 0
    have hfc : ∀ i, Continuous (f i) := by
      intro i
      by_cases h : P i
      · rw [show f i = h.choose from dite_eq_left h]
        exact h.choose_spec.1
      · rw [show f i = 0 from dite_eq_right h]
        exact continuous_const
    have hf : ∀ i (h : P i), (∀ m ∈ (i.1 : Set M), ∀ y ∈ Φ m ∩ H, f i y < 1 / 3) ∧
        (∀ m ∈ (i.2 : Set M), ∀ y ∈ Φ m ∩ H, 2 / 3 < f i y) := by
      intro i h
      rw [show f i = h.choose from dite_eq_left h]
      exact h.choose_spec.2
    have hfin' : ∀ m (S : Set X), (Φ m ∩ S).Finite := fun m S => (hfin m).inter_of_left S
    -- The family `f` separates disjoint traces.
    have claim : ∀ m m', Disjoint (Φ m ∩ H) (Φ m' ∩ H) →
        ∃ i, ∀ y ∈ Φ m ∩ H, ∀ z ∈ Φ m' ∩ H, f i y ≠ f i z := by
      intro m m' hd
      obtain ⟨g, hgc, hg1, hg2⟩ := exists_continuous_sep_of_finite (hfin' m H) (hfin' m' H) hd
      have hU₁ : IsOpen ({y | g y < 1 / 3} ∪ Hᶜ) :=
        (isOpen_lt hgc continuous_const).union hHc.isOpen_compl
      have hU₂ : IsOpen ({y | 2 / 3 < g y} ∪ Hᶜ) :=
        (isOpen_lt continuous_const hgc).union hHc.isOpen_compl
      obtain ⟨B, hB, hmB, hBU⟩ := exists_basis_of_usc husc hU₁ (m := m) fun y hy => by
        by_cases hyH : y ∈ H
        · exact Or.inl (hg1 y ⟨hy, hyH⟩)
        · exact Or.inr hyH
      obtain ⟨C, hC, hmC, hCU⟩ := exists_basis_of_usc husc hU₂ (m := m') fun y hy => by
        by_cases hyH : y ∈ H
        · exact Or.inl (hg2 y ⟨hy, hyH⟩)
        · exact Or.inr hyH
      let i : ι := (⟨B, hB⟩, ⟨C, hC⟩)
      have hPi : P i := by
        refine ⟨g, hgc, fun m'' hm'' y hy => ?_, fun m'' hm'' y hy => ?_⟩
        · exact (hBU m'' hm'' hy.1).resolve_right (not_not.2 hy.2)
        · exact (hCU m'' hm'' hy.1).resolve_right (not_not.2 hy.2)
      refine ⟨i, fun y hy z hz => ?_⟩
      have h1 := (hf i hPi).1 m hmB y hy
      have h2 := (hf i hPi).2 m' hmC z hz
      exact ne_of_lt (by linarith)
    -- The fibre of the family through `x₀`.
    set H₁ : Set X := H ∩ ⋂ i, f i ⁻¹' {f i x₀} with hH₁
    have hH₁c : IsClosed H₁ :=
      hHc.inter (isClosed_iInter fun i => isClosed_singleton.preimage (hfc i))
    have hH₁g : IsGδ H₁ := hHg.inter (IsGδ.iInter fun i => (IsGδ.singleton _).preimage (hfc i))
    have hx₀H₁ : x₀ ∈ H₁ := ⟨hx₀, mem_iInter.2 fun i => rfl⟩
    have hH₁H : H₁ ⊆ H := inter_subset_left
    by_cases hA : ∃ m₀, (Φ m₀ ∩ H).Nonempty ∧ Φ m₀ ∩ H ⊆ H₁
    · obtain ⟨m₀, ⟨w, hw⟩, hsub⟩ := hA
      by_cases hx : ∃ x ∈ H₁, x ∉ Φ m₀ ∩ H
      · obtain ⟨x, hxH₁, hxF⟩ := hx
        obtain ⟨g, hgc, hgx, hg1⟩ :=
          CompletelyRegularSpace.completely_regular x (Φ m₀ ∩ H) (hfin' m₀ H).isClosed hxF
        set H₂ : Set X := H₁ ∩ g ⁻¹' {0} with hH₂
        have hH₂H : H₂ ⊆ H := inter_subset_left.trans hH₁H
        have hb : ∀ m, (Φ m ∩ H₂).ncard ≤ k := by
          intro m
          rcases (Φ m ∩ H₂).eq_empty_or_nonempty with h | ⟨z, hz⟩
          · simp only [h, ncard_empty, zero_le]
          have hnd : ¬ Disjoint (Φ m ∩ H) (Φ m₀ ∩ H) := by
            intro hd
            obtain ⟨i, hi⟩ := claim m m₀ hd
            refine hi z ⟨hz.1, hH₂H hz.2⟩ w hw ?_
            have hz' := mem_iInter.1 hz.2.1.2 i
            have hw' := mem_iInter.1 (hsub hw).2 i
            simp only [mem_preimage, mem_singleton_iff] at hz' hw'
            rw [hz', hw']
          obtain ⟨y, hy1, hy2⟩ := Set.not_disjoint_iff.1 hnd
          have hss : Φ m ∩ H₂ ⊂ Φ m ∩ H := by
            refine ⟨inter_subset_inter_right _ hH₂H, fun hle => ?_⟩
            have hyH₂ := (hle hy1).2
            have hgy : g y = 0 := hyH₂.2
            have := hg1 hy2
            rw [hgy] at this
            exact zero_ne_one this
          have := Set.ncard_lt_ncard hss (hfin' m H)
          have := hk m
          omega
        obtain ⟨y, hy, hyG⟩ := ih H₂ (hH₁c.inter (isClosed_singleton.preimage hgc))
          (hH₁g.inter ((IsGδ.singleton _).preimage hgc)) ⟨x, hxH₁, hgx⟩ hb
        exact ⟨y, hH₂H hy, hyG⟩
      · push Not at hx
        refine ⟨x₀, hx₀, ?_⟩
        have hH₁fin : H₁.Finite := (hfin' m₀ H).subset hx
        have heq : ({x₀} : Set X) = H₁ ∩ (H₁ \ {x₀})ᶜ := by
          ext y
          simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, mem_sdiff, not_and, not_not]
          constructor
          · rintro rfl
            exact ⟨hx₀H₁, fun _ => rfl⟩
          · rintro ⟨hy, h⟩
            exact h hy
        rw [heq]
        exact hH₁g.inter hH₁fin.sdiff.isClosed.isOpen_compl.isGδ
    · push Not at hA
      have hb : ∀ m, (Φ m ∩ H₁).ncard ≤ k := by
        intro m
        rcases (Φ m ∩ H).eq_empty_or_nonempty with h | hne
        · have : Φ m ∩ H₁ = ∅ := subset_empty_iff.1 (h ▸ inter_subset_inter_right _ hH₁H)
          simp only [this, ncard_empty, zero_le]
        have hss : Φ m ∩ H₁ ⊂ Φ m ∩ H := by
          refine ⟨inter_subset_inter_right _ hH₁H, fun hle => hA m hne ?_⟩
          exact fun y hy => (hle hy).2
        have := Set.ncard_lt_ncard hss (hfin' m H)
        have := hk m
        omega
      obtain ⟨y, hy, hyG⟩ := ih H₁ hH₁c hH₁g ⟨x₀, hx₀H₁⟩ hb
      exact ⟨y, hH₁H hy, hyG⟩

/-- **`G_δ` point.** A nonempty completely regular `T₁` space that is the image of a
second-countable space under an upper semicontinuous map with values of at most `n` points has a
point `x` with `{x}` a `G_δ` set. -/
theorem exists_isGδ_singleton [T1Space X] [CompletelyRegularSpace X] [Nonempty X] {n : ℕ}
    (hcover : ⋃ m, Φ m = univ) (hfin : ∀ m, (Φ m).Finite) (hcard : ∀ m, (Φ m).ncard ≤ n)
    (husc : ∀ U : Set X, IsOpen U → IsOpen {m | Φ m ⊆ U}) :
    ∃ x : X, IsGδ ({x} : Set X) := by
  obtain ⟨x, -, hx⟩ := exists_isGδ_singleton_aux hcover hfin husc n univ isClosed_univ
    isOpen_univ.isGδ univ_nonempty (fun m => by simpa using hcard m)
  exact ⟨x, hx⟩

end TopologyByExample.OpenProblems.Solutions.LSigmaGroup

end
end _Consolidated_001

-- Source: TbeOp0075.lean
section _Consolidated_002

/-!
# A connected irresolvable subspace of a cube

We construct an array of points, one coordinate for each two-colouring of the rows. A
nonempty open set in the cube picks out rows of a single colour. For connectedness, we
construct an auxiliary connected dense set in the cube and ensure that on every countable
set of coordinates each of its points agrees with some row.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0075

/-! ## The initial array -/

private abbrev Label := Set ℝ
private abbrev Row := (ℕ → ℝ) × (ℕ → Set ℕ × unitInterval)
private abbrev Index := (2 ^ 𝔠 : Cardinal.{0}).ord.ToType
private abbrev Cube := Index → unitInterval

private theorem mk_row : #Row = 𝔠 := by
  simp only [Row, mk_prod, mk_arrow, mk_set, mk_nat, mk_unitInterval, mk_real, lift_id,
    two_power_aleph0, continuum_power_aleph0, mul_eq_self aleph0_lt_continuum.le]

private theorem enumerate : ∃ f : Index → Set Row, Surjective f := by
  have h : #Index = #(Set Row) := by rw [mk_set, mk_row, mk_ord_toType]
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨e, e.surjective⟩

/-- Look up the trace of a label on a sequence of reals in the row's table. -/
private def raw (r : Row) (s : Label) : unitInterval :=
  (r.2 (invFun (fun n ↦ (r.2 n).1) (r.1 ⁻¹' s))).2

private theorem raw_independent (K : Set Label) (hK : K.Countable) (z : Label → unitInterval) :
    ∃ r : Row, EqOn (raw r) z K := by
  rcases K.eq_empty_or_nonempty with h | hn
  · subst K
    exact ⟨(fun _ ↦ 0, fun _ ↦ (∅, 0)), eqOn_empty _ _⟩
  obtain ⟨a, ha⟩ := hK.exists_eq_range hn
  have hdiff (q : ℕ × ℕ) : ∃ x : ℝ, (x ∈ a q.1 ↔ x ∈ a q.2) → a q.1 = a q.2 := by
    by_contra! h
    exact (h 0).2 (Set.ext fun x ↦ (h x).1)
  choose d hd using hdiff
  obtain ⟨b, hb⟩ := (countable_range d).exists_eq_range (range_nonempty d)
  let t (n : ℕ) := b ⁻¹' a n
  have ht (i j : ℕ) (h : t i = t j) : a i = a j := by
    apply hd (i, j)
    obtain ⟨k, hk⟩ := show d (i, j) ∈ range b by rw [← hb]; exact mem_range_self _
    rw [← hk]
    exact show k ∈ t i ↔ k ∈ t j by rw [h]
  refine ⟨(b, fun n ↦ (t n, z (a n))), ?_⟩
  rw [ha]
  rintro _ ⟨i, rfl⟩
  change z (a (invFun t (t i))) = z (a i)
  exact congrArg z (ht _ _ (invFun_eq ⟨i, rfl⟩))

/-! ## Connectedness from countable projections -/

section Cube

variable {ι : Type}
local notation "Y" => ι → unitInterval

private theorem cube_ccc (S : Set (Set (Y))) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  have h : DyadicSpace unitInterval := CompactHausdorff.compact_metrizable_dyadic
  obtain ⟨_, _, hem | ⟨B, f, hf, hs⟩⟩ := h.out
  · exact (hem.false 0).elim
  have : DyadicSpace (Y) := by
    refine ⟨inferInstance, inferInstance, Or.inr ⟨ι × B, fun x i ↦ f fun b ↦ x (i, b),
      continuous_pi fun i ↦ hf.comp (continuous_pi fun b ↦ continuous_apply (i, b)), ?_⟩⟩
    intro y
    choose g hg using fun i ↦ hs (y i)
    exact ⟨fun p ↦ g p.1 p.2, funext hg⟩
  exact CompactHausdorff.dyadic_ccc S hS hd

/-- A set whose membership only depends on the coordinates from `J`. -/
private def Fixed (J : Set ι) (U : Set (Y)) : Prop :=
  ∀ ⦃x y : Y⦄, EqOn x y J → x ∈ U → y ∈ U

private theorem finite_box {U : Set (Y)} (hU : IsOpen U) {x : Y} (hx : x ∈ U) :
    ∃ V ⊆ U, x ∈ V ∧ IsOpen V ∧ ∃ J : Set ι, J.Finite ∧ Fixed J V := by
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp hU x hx
  refine ⟨(s : Set ι).pi u, hs, fun i hi ↦ (hu i hi).2,
    isOpen_set_pi s.finite_toSet (fun i hi ↦ (hu i hi).1), s, s.finite_toSet, ?_⟩
  intro y z e hy i hi
  change z i ∈ u i
  rw [← e hi]
  exact hy i hi

open Classical in
private theorem continuous_patch (J : Set ι) (y : Y) :
    Continuous (fun x : Y ↦ J.piecewise x y) := by
  apply continuous_pi
  intro i
  by_cases hi : i ∈ J
  · simp only [piecewise_eq_of_mem _ _ _ hi]
    exact continuous_apply i
  · simp only [piecewise_eq_of_notMem _ _ _ hi]
    exact continuous_const

private theorem Fixed.on_closure {J : Set ι} {U : Set (Y)} (h : Fixed J U) :
    Fixed J (closure U) := by
  classical
  intro x y e hx
  have hm : MapsTo (fun z : Y ↦ J.piecewise z y) U U :=
    fun z hz ↦ h (J.piecewise_eqOn z y).symm hz
  have hxy : J.piecewise x y = y := by
    funext i
    by_cases hi : i ∈ J
    · exact (J.piecewise_eqOn x y hi).trans (e hi)
    · exact J.piecewise_eq_of_notMem _ _ hi
  exact hxy ▸ (hm.closure (continuous_patch J y) hx : J.piecewise x y ∈ closure U)

private theorem closure_fixed_countable {U : Set (Y)} (hU : IsOpen U) :
    ∃ J : Set ι, J.Countable ∧ Fixed J (closure U) := by
  let boxes : Set (Set (Y)) :=
    {V | V ⊆ U ∧ IsOpen V ∧ V.Nonempty ∧ ∃ J : Set ι, J.Finite ∧ Fixed J V}
  obtain ⟨M, ⟨hM, hd⟩, hmax⟩ :=
    zorn_subset {N : Set (Set (Y)) | N ⊆ boxes ∧ N.PairwiseDisjoint id} fun c hc hc' ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset (fun N hN ↦ (hc hN).1), ?_⟩,
        fun N hN ↦ subset_sUnion_of_mem hN⟩
      intro A hA B hB hne
      obtain ⟨N, hN, ha⟩ := mem_sUnion.mp hA
      obtain ⟨P, hP, hb⟩ := mem_sUnion.mp hB
      rcases hc'.total hN hP with h | h
      · exact (hc hP).2 (h ha) hb hne
      · exact (hc hN).2 ha (h hb) hne
  have hcount : M.Countable := cube_ccc M (fun V hV ↦
    ⟨(hM hV).2.1, (hM hV).2.2.1⟩) hd
  have hc : closure U = closure (⋃₀ M) := by
    refine le_antisymm (closure_minimal ?_ isClosed_closure)
      (closure_mono (sUnion_subset fun V hV ↦ (hM hV).1))
    intro x hx
    apply mem_closure_iff.mpr
    intro W hW hxW
    obtain ⟨V, hV, hxV, hVo, hVf⟩ := finite_box (hW.inter hU) ⟨hxW, hx⟩
    by_contra hn
    have hv : V ∈ boxes := ⟨hV.trans inter_subset_right, hVo, ⟨x, hxV⟩, hVf⟩
    have disj : (insert V M).PairwiseDisjoint id := by
      refine hd.insert fun T hT _ ↦ disjoint_left.mpr ?_
      exact fun y hy hy' ↦ hn ⟨y, (hV hy).1, mem_sUnion.mpr ⟨T, hT, hy'⟩⟩
    have hm : V ∈ M := hmax ⟨insert_subset hv hM, disj⟩ (subset_insert V M) (mem_insert V M)
    exact hn ⟨x, hxW, mem_sUnion.mpr ⟨V, hm, hxV⟩⟩
  choose s hs hfix using fun V (hV : V ∈ M) ↦ (hM hV).2.2.2
  refine ⟨⋃ V, ⋃ hV : V ∈ M, s V hV, hcount.biUnion (fun V hV ↦ (hs V hV).countable), ?_⟩
  rw [hc]
  apply Fixed.on_closure
  intro x y he hx
  obtain ⟨V, hV, hxV⟩ := mem_sUnion.mp hx
  exact mem_sUnion.mpr ⟨V, hV, hfix V hV
    (he.mono (fun _ hi ↦ mem_iUnion₂.mpr ⟨V, hV, hi⟩)) hxV⟩

/-- A set reproducing all countable projections of a connected dense subset of a cube is
itself connected and dense. -/
theorem connected_dense_of_countable_projections {C X : Set (Y)}
    (hC : Dense C) (hc : IsPreconnected C)
    (hproj : ∀ p ∈ C, ∀ J : Set ι, J.Countable → ∃ x ∈ X, EqOn p x J) :
    IsConnected X ∧ Dense X := by
  have hX : Dense X := by
    apply dense_iff_inter_open.mpr
    intro U hU hne
    obtain ⟨p, hp, hpC⟩ := hC.inter_open_nonempty U hU hne
    obtain ⟨V, hV, hpV, _, J, hJ, hfix⟩ := finite_box hU hp
    obtain ⟨x, hx, hpx⟩ := hproj p hpC J hJ.countable
    exact ⟨x, hV (hfix hpx hpV), hx⟩
  refine ⟨⟨hX.nonempty, ?_⟩, hX⟩
  intro U V hU hV hcover hu hv
  by_contra hn
  have hem : ¬ (U ∩ V).Nonempty := by
    intro h
    obtain ⟨x, hx, hxX⟩ := hX.inter_open_nonempty _ (hU.inter hV) h
    exact hn ⟨x, hxX, hx⟩
  have hUV : U ⊆ (closure V)ᶜ := by
    intro x hx hxV
    exact hem (mem_closure_iff.mp hxV U hU hx)
  have hVU : V ⊆ (closure U)ᶜ := by
    intro x hx hxU
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hxU V hV hx
    exact hem ⟨y, hy', hy⟩
  obtain ⟨J, hJ, huJ⟩ := closure_fixed_countable hU
  obtain ⟨K, hK, hvK⟩ := closure_fixed_countable hV
  have hcov : C ⊆ (closure V)ᶜ ∪ (closure U)ᶜ := by
    intro p hp
    obtain ⟨x, hx, he⟩ := hproj p hp _ (hJ.union hK)
    rcases hcover hx with hxU | hxV
    · exact Or.inl fun hpV ↦ hUV hxU (hvK (he.mono subset_union_right) hpV)
    · exact Or.inr fun hpU ↦ hVU hxV (huJ (he.mono subset_union_left) hpU)
  obtain ⟨a, ha, hac⟩ := hC.inter_open_nonempty U hU (hu.mono inter_subset_right)
  obtain ⟨b, hb, hbc⟩ := hC.inter_open_nonempty V hV (hv.mono inter_subset_right)
  obtain ⟨x, _, hx⟩ := hc _ _ isClosed_closure.isOpen_compl isClosed_closure.isOpen_compl hcov
    ⟨a, hac, hUV ha⟩ ⟨b, hbc, hVU hb⟩
  obtain ⟨y, hy, hyX⟩ := hX.inter_open_nonempty _
    (isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl) ⟨x, hx⟩
  exact (hcover hyX).elim (fun hyU ↦ hy.2 (subset_closure hyU))
    (fun hyV ↦ hy.1 (subset_closure hyV))

end Cube

/-! ## Realization at an initial segment -/

/-- A column uses a raw label, possibly replacing some values by zero. -/
private structure Column where
  label : Label
  spent : Set Label
  mem : label ∈ spent
  value : Row → unitInterval
  zero : ∀ r, raw r label = 0 → value r = 0

private abbrev ArrayData := Index → Column

private def point (g : ArrayData) (r : Row) : Cube := fun i ↦ (g i).value r

private def used (g : ArrayData) (I : Set Index) : Set Label := ⋃ i ∈ I, (g i).spent

private theorem used_of_mem {g : ArrayData} {I : Set Index} {i : Index} (hi : i ∈ I) :
    (g i).label ∈ used g I :=
  mem_iUnion₂.mpr ⟨i, hi, (g i).mem⟩

private theorem used_mono {g : ArrayData} {I L : Set Index} (h : I ⊆ L) :
    used g I ⊆ used g L := by
  intro s hs
  obtain ⟨i, hi, hsi⟩ := mem_iUnion₂.mp hs
  exact mem_iUnion₂.mpr ⟨i, h hi, hsi⟩

/-- Prescribe the point on countably many old coordinates and arbitrary raw data on
countably many labels outside `T`. -/
private def Realizes (g : ArrayData) (I : Set Index) (T : Set Label) (A : Set Row) (p : Cube) :
    Prop :=
  ∀ J : Set Index, J.Countable → J ⊆ I →
    ∀ K : Set Label, K.Countable → Disjoint K T → ∀ z : Label → unitInterval,
    ∃ r ∈ A, EqOn (point g r) p J ∧ EqOn (raw r) z K

private theorem Realizes.mono {g : ArrayData} {I : Set Index} {T T' : Set Label}
    {A : Set Row} {p : Cube} (h : Realizes g I T A p) (ht : T ⊆ T') :
    Realizes g I T' A p :=
  fun J hJ hj K hK hk ↦ h J hJ hj K hK (hk.mono_right ht)

/-- Only finitely supported points of the old cube, extended by zeros. -/
private def seeds (g : ArrayData) (I : Set Index) : Set Cube :=
  {p | (support p).Finite ∧ support p ⊆ I ∧ Realizes g I (used g I) univ p}

private def core (g : ArrayData) (I : Set Index) := connectedComponentIn (seeds g I) 0

private theorem core_sub (g : ArrayData) (I : Set Index) : core g I ⊆ seeds g I :=
  connectedComponentIn_subset _ _

private theorem core_empty (g : ArrayData) : (0 : Cube) ∈ core g ∅ := by
  apply mem_connectedComponentIn
  refine ⟨by simp only [support_zero, finite_empty], by simp only [support_zero, Std.le_refl], ?_⟩
  intro J _ hj K hK _ z
  obtain ⟨r, hr⟩ := raw_independent K hK z
  exact ⟨r, mem_univ _, fun _ hi ↦ (hj hi).elim, hr⟩

/-- Extending by zero preserves earlier connected components, even when the added
coordinates have countable cofinality. -/
private theorem core_mono {g : ArrayData} {I L : Set Index} (h : I ⊆ L)
    (hfree : ∀ i ∈ L, i ∉ I → (g i).label ∉ used g I) :
    core g I ⊆ core g L := by
  classical
  apply connectedComponentIn_mono
  rintro p ⟨hfin, hsub, hp⟩
  refine ⟨hfin, hsub.trans h, ?_⟩
  intro J hJ hj K hK hk z
  let D := (fun i ↦ (g i).label) '' (J \ I)
  have hD : D.Countable := (hJ.mono (show J \ I ⊆ J from sdiff_subset)).image _
  have hd : Disjoint (K ∪ D) (used g I) := by
    refine disjoint_union_left.mpr ⟨hk.mono_right (used_mono h), disjoint_left.mpr ?_⟩
    rintro _ ⟨i, ⟨hi, hi'⟩, rfl⟩
    exact hfree i (hj hi) hi'
  obtain ⟨r, _, he, hr⟩ := hp (J ∩ I) (hJ.mono inter_subset_left) inter_subset_right
    (K ∪ D) (hK.union hD) hd (K.piecewise z 0)
  refine ⟨r, mem_univ _, ?_, (hr.mono subset_union_left).trans (K.piecewise_eqOn z 0)⟩
  intro i hi
  by_cases hiI : i ∈ I
  · exact he ⟨hi, hiI⟩
  have hm : (g i).label ∉ K := fun hK' ↦ disjoint_left.mp hk hK' (used_of_mem (hj hi))
  have hz : raw r (g i).label = 0 :=
    (hr (Or.inr ⟨i, ⟨hi, hiI⟩, rfl⟩)).trans (K.piecewise_eq_of_notMem _ _ hm)
  exact ((g i).zero r hz).trans (notMem_support.mp (mt (@hsub i) hiI)).symm

/-! ## Keeping enough labels available -/

private def bound (I : Set Index) := max 𝔠 #I

private theorem bound_ge (I : Set Index) : ℵ₀ ≤ bound I :=
  aleph0_lt_continuum.le.trans (le_max_left _ _)

private theorem bound_mono {I L : Set Index} (h : I ⊆ L) : bound I ≤ bound L :=
  max_le_max le_rfl (mk_le_mk_of_subset h)

private theorem bound_lt (i : Index) : bound (Iio i) < #Label := by
  have hi : #(Iio i) < #Index := mk_Iio_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
  rw [mk_ord_toType] at hi
  rw [bound, mk_set, mk_real]
  exact max_lt (Cardinal.cantor _) hi

private theorem mk_core (g : ArrayData) (I : Set Index) : #(core g I) ≤ bound I := by
  let graph (p : core g I) : Set (I × unitInterval) :=
    (fun i : I ↦ (i, p.val i)) '' (Subtype.val ⁻¹' support p.val)
  have hfin (p : core g I) : (graph p).Finite :=
    ((core_sub g I p.property).1.preimage Subtype.val_injective.injOn).image _
  have hle (p q : core g I) (e : (hfin p).toFinset = (hfin q).toFinset)
      (i : Index) (hi : p.val i ≠ 0) : p.val i = q.val i := by
    let j : I := ⟨i, (core_sub g I p.property).2.1 hi⟩
    have hm : (j, p.val i) ∈ (hfin p).toFinset :=
      (hfin p).mem_toFinset.mpr ⟨j, hi, rfl⟩
    rw [e] at hm
    obtain ⟨k, _, hk⟩ := (hfin q).mem_toFinset.mp hm
    obtain ⟨rfl, h⟩ := Prod.mk.inj hk
    exact h.symm
  have hinj : Injective (fun p ↦ (hfin p).toFinset) := by
    intro p q e
    apply Subtype.ext
    funext i
    by_cases hp : p.val i = 0
    · by_cases hq : q.val i = 0
      · exact hp.trans hq.symm
      · exact (hle q p e.symm i hq).symm
    exact hle p q e i hp
  refine (mk_le_of_injective hinj).trans ((mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le (bound_ge I) ?_)))
  rw [mk_prod, lift_id, lift_id, mk_unitInterval]
  exact (mul_le_mul' (le_max_right _ _) (le_max_left _ _)).trans_eq (mul_eq_self (bound_ge I))

private theorem mk_used {g : ArrayData} {I : Set Index}
    (hI : IsLowerSet I) (hc : ∀ i ∈ I, #((g i).spent) ≤ bound (Iio i)) :
    #(used g I) ≤ bound I := by
  refine (mk_biUnion_le (fun i ↦ (g i).spent) I).trans ?_
  have hh (i : I) := (hc i i.property).trans (bound_mono (hI.Iio_subset i.property))
  exact (mul_le_mul' (le_max_right _ _) (ciSup_le' hh)).trans_eq (mul_eq_self (bound_ge I))

/-- If red fails a request, force that failure along with any further request
on the remaining labels. The resulting row is blue. -/
private theorem choose_colour {g : ArrayData} {I : Set Index} {T : Set Label}
    {p : Cube} (hp : Realizes g I T univ p) (A : Set Row) :
    ∃ B : Set Label, B.Countable ∧
      (Realizes g I (T ∪ B) A p ∨ Realizes g I (T ∪ B) Aᶜ p) := by
  classical
  by_cases h : Realizes g I T A p
  · exact ⟨∅, countable_empty, Or.inl (h.mono subset_union_left)⟩
  unfold Realizes at h
  push Not at h
  obtain ⟨J, hJ, hj, K, hK, hk, z, bad⟩ := h
  refine ⟨K, hK, Or.inr ?_⟩
  intro L hL hl D hD hd y
  obtain ⟨hdt, hdk⟩ := disjoint_union_right.mp hd
  obtain ⟨r, _, he, hr⟩ := hp (J ∪ L) (hJ.union hL) (union_subset hj hl) (K ∪ D)
    (hK.union hD) (disjoint_union_left.mpr ⟨hk, hdt⟩) (K.piecewise z y)
  refine ⟨r, fun hrA ↦ bad r hrA (he.mono subset_union_left)
    ((hr.mono subset_union_left).trans (K.piecewise_eqOn z y)), he.mono subset_union_right, ?_⟩
  exact (hr.mono subset_union_right).trans
    ((K.piecewise_eqOn_compl z y).mono (fun _ hx ↦ disjoint_left.mp hdk hx))

private theorem prepare {g : ArrayData} {i : Index}
    (hu : #(used g (Iio i)) ≤ bound (Iio i)) (A : Set Row) :
    ∃ T : Set Label, used g (Iio i) ⊆ T ∧ #T ≤ bound (Iio i) ∧
      ∀ p ∈ core g (Iio i), Realizes g (Iio i) T A p ∨ Realizes g (Iio i) T Aᶜ p := by
  let I := Iio i
  choose B hB hcol using fun p : core g I ↦ choose_colour (core_sub g I p.property).2.2 A
  have hsize : #(⋃ p, B p) ≤ bound I :=
    (mk_iUnion_le B).trans ((mul_le_mul' (mk_core g I)
      (ciSup_le' fun p ↦ (mk_le_aleph0_iff.mpr (hB p).to_subtype).trans (bound_ge I))).trans_eq
        (mul_eq_self (bound_ge I)))
  refine ⟨used g I ∪ ⋃ p, B p, subset_union_left, (mk_union_le _ _).trans
    ((add_le_add hu hsize).trans_eq (add_eq_self (bound_ge I))), ?_⟩
  intro p hp
  have hsub := union_subset_union_right (used g I) (subset_iUnion B ⟨p, hp⟩)
  exact (hcol ⟨p, hp⟩).imp (fun h ↦ h.mono hsub) (fun h ↦ h.mono hsub)

/-! ## Density and the choice of a region -/

/-- The projection of `P` is dense in the coordinates in `I`. -/
private def DenseOn (I : Set Index) (P : Set Cube) : Prop :=
  Dense {x | ∃ p ∈ P, EqOn x p I}

private theorem DenseOn.mono {P Q : Set Cube} {I : Set Index} (h : DenseOn I P) (hp : P ⊆ Q) :
    DenseOn I Q := by
  apply Dense.mono _ h
  rintro x ⟨p, hP, e⟩
  exact ⟨p, hp hP, e⟩

private theorem prefix_dense {g : ArrayData} {I : Set Index} (hI : IsLowerSet I)
    (hf : ∀ i ∈ I, (g i).label ∉ used g (Iio i))
    (hd : ∀ i ∈ I, DenseOn (Iic i) (core g (Iic i))) :
    DenseOn I (core g I) := by
  classical
  apply dense_iff_inter_open.mpr
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hV, hxV, hVo, F, hF, hfix⟩ := finite_box hU hx
  have hmatch : ∃ y ∈ V, ∃ p ∈ core g I, EqOn y p (F ∩ I) := by
    rcases (F ∩ I).eq_empty_or_nonempty with h | h
    · have h0 : core g ∅ ⊆ core g I := core_mono (empty_subset _) (by simp [used])
      exact ⟨x, hxV, 0, h0 (core_empty g), by rw [h]; exact eqOn_empty _ _⟩
    obtain ⟨i, hi, hmax⟩ := (hF.inter_of_left I).exists_maximal h
    have hm : core g (Iic i) ⊆ core g I := by
      refine core_mono (hI.Iic_subset hi.2) ?_
      intro j hj hji
      exact fun hs ↦ hf j hj (used_mono (Iic_subset_Iio.mpr (lt_of_not_ge hji)) hs)
    obtain ⟨y, hy, p, hp, he⟩ := Dense.inter_open_nonempty (hd i hi.2) V hVo ⟨x, hxV⟩
    exact ⟨y, hy, p, hm hp, he.mono (fun j hj ↦ (le_total j i).elim id (hmax hj))⟩
  obtain ⟨y, hy, p, hp, he⟩ := hmatch
  refine ⟨I.piecewise p y, hV (hfix ?_ hy), p, hp, I.piecewise_eqOn p y⟩
  intro j hj
  by_cases h : j ∈ I
  · exact (he ⟨hj, h⟩).trans (I.piecewise_eqOn p y h).symm
  · exact (I.piecewise_eq_of_notMem _ _ h).symm

private theorem pivot {P : Set Cube} {I : Set Index} (h : ¬ DenseOn I P) :
    ∃ V : Set Cube, IsOpen V ∧ V.Nonempty ∧ ∃ F : Set Index,
      F.Countable ∧ F ⊆ I ∧ Fixed F V ∧ ∀ p ∈ P, p ∉ V := by
  classical
  unfold DenseOn Dense at h
  push Not at h
  obtain ⟨x, hx⟩ := h
  obtain ⟨W, hW, hxW, hWo, J, hJ, hfix⟩ :=
    finite_box isClosed_closure.isOpen_compl (mem_compl hx)
  refine ⟨(fun y : Cube ↦ I.piecewise y x) ⁻¹' W, hWo.preimage (continuous_patch I x),
    ⟨x, by simpa using hxW⟩, J ∩ I, hJ.countable.mono inter_subset_left, inter_subset_right, ?_, ?_⟩
  · intro y z e hy
    refine hfix ?_ (show I.piecewise y x ∈ W from hy)
    intro j hj
    by_cases hij : j ∈ I
    · exact (I.piecewise_eqOn y x hij).trans ((e ⟨hj, hij⟩).trans (I.piecewise_eqOn z x hij).symm)
    · exact (I.piecewise_eq_of_notMem _ _ hij).trans (I.piecewise_eq_of_notMem _ _ hij).symm
  · intro p hp hpV
    exact hW hpV (subset_closure ⟨p, hp, I.piecewise_eqOn p x⟩)

private theorem choose_region {g : ArrayData} {I : Set Index} {A : Set Row} {T : Set Label}
    (hd : DenseOn I (core g I))
    (hc : ∀ p ∈ core g I, Realizes g I T A p ∨ Realizes g I T Aᶜ p) :
    ∃ B : Set Row, (B = A ∨ B = Aᶜ) ∧ ∃ V : Set Cube, IsOpen V ∧ V.Nonempty ∧
      ∃ F : Set Index, F.Countable ∧ F ⊆ I ∧ Fixed F V ∧
      DenseOn I {p ∈ core g I | p ∈ V → Realizes g I T B p} := by
  by_cases h : DenseOn I {p ∈ core g I | Realizes g I T A p}
  · exact ⟨A, Or.inl rfl, univ, isOpen_univ, univ_nonempty, ∅, countable_empty, empty_subset _,
      fun _ _ _ _ ↦ mem_univ _, h.mono fun _ hp ↦ ⟨hp.1, fun _ ↦ hp.2⟩⟩
  obtain ⟨V, hV, hne, F, hF, hf, hfix, hmiss⟩ := pivot h
  refine ⟨Aᶜ, Or.inr rfl, V, hV, hne, F, hF, hf, hfix, hd.mono ?_⟩
  intro p hp
  exact ⟨hp, fun hV' ↦ (hc p hp).resolve_left fun hA ↦ hmiss p ⟨hp, hA⟩ hV'⟩

/-! ## Attaching vertical intervals -/

private theorem attach_seeds {g : ArrayData} {i : Index} {B : Set Row} {T : Set Label}
    {V : Set Cube} {F : Set Index} (hF : F.Countable) (hf : F ⊆ Iio i) (hfix : Fixed F V)
    (ht : used g (Iio i) ⊆ T) (hs : (g i).label ∉ T) (hspent : T ⊆ (g i).spent)
    (hv : ∀ r, (point g r ∈ V → r ∈ B) → (g i).value r = raw r (g i).label)
    {p : Cube} (hp : p ∈ core g (Iio i)) (hc : p ∈ V → Realizes g (Iio i) T B p)
    (t : unitInterval) : update p i t ∈ seeds g (Iic i) := by
  obtain ⟨hfin, hsub, hr⟩ := core_sub g (Iio i) hp
  have hsup : support (update p i t) ⊆ insert i (support p) := by
    intro j hj
    rcases eq_or_ne j i with h | h
    · exact Or.inl h
    · exact Or.inr fun hz ↦ hj ((update_of_ne h t p).trans hz)
  refine ⟨(hfin.insert i).subset hsup,
    hsup.trans (insert_subset self_mem_Iic (hsub.trans Iio_subset_Iic_self)), ?_⟩
  intro J hJ hj K hK hk z
  have hkt : Disjoint K T :=
    hk.mono_right fun s hst ↦ mem_iUnion₂.mpr ⟨i, self_mem_Iic, hspent hst⟩
  have hd : Disjoint (insert (g i).label K) T := by
    apply disjoint_left.mpr
    rintro _ (rfl | h)
    · exact hs
    · exact disjoint_left.mp hkt h
  have hg : Realizes g (Iio i) T {r | p ∈ V → r ∈ B} p := by
    by_cases h : p ∈ V
    · simpa only [h, forall_const, ofPred_mem_eq] using hc h
    · simpa only [h, IsEmpty.forall_iff, ofPred_true] using hr.mono ht
  obtain ⟨r, hcol, he, hraw⟩ := hg ((J ∩ Iio i) ∪ F)
    ((hJ.mono inter_subset_left).union hF) (union_subset inter_subset_right hf)
    (insert (g i).label K) (hK.insert _) hd (update z (g i).label t)
  have hval := hv r (fun h ↦ hcol (hfix (he.mono subset_union_right) h))
  refine ⟨r, mem_univ _, ?_, ?_⟩
  · intro j h
    rcases (show j ≤ i from hj h).eq_or_lt with rfl | hlt
    · rw [update_self]
      exact hval.trans ((hraw (mem_insert _ _)).trans (update_self _ _ _))
    · exact (he (Or.inl ⟨h, hlt⟩)).trans (update_of_ne hlt.ne t p).symm
  · intro s h
    have hne : s ≠ (g i).label := disjoint_iff_forall_ne.mp hk h (used_of_mem self_mem_Iic)
    exact (hraw (Or.inr h)).trans (update_of_ne hne _ _)

private theorem attach_dense {g : ArrayData} {i : Index} {B : Set Row} {T : Set Label}
    {V : Set Cube} {F : Set Index} (hF : F.Countable) (hf : F ⊆ Iio i) (hfix : Fixed F V)
    (ht : used g (Iio i) ⊆ T) (hs : (g i).label ∉ T) (hspent : T ⊆ (g i).spent)
    (hv : ∀ r, (point g r ∈ V → r ∈ B) → (g i).value r = raw r (g i).label)
    (hd : DenseOn (Iio i) {p ∈ core g (Iio i) | p ∈ V → Realizes g (Iio i) T B p}) :
    DenseOn (Iic i) (core g (Iic i)) := by
  have hm : core g (Iio i) ⊆ core g (Iic i) := by
    refine core_mono Iio_subset_Iic_self ?_
    intro j hj hj'
    have heq : j = i := le_antisymm hj (le_of_not_gt hj')
    subst j
    exact fun h ↦ hs (ht h)
  apply dense_iff_inter_open.mpr
  intro W hW hn
  obtain ⟨y, hy, p, ⟨hp, hc⟩, he⟩ := Dense.inter_open_nonempty hd W hW hn
  let line (t : unitInterval) : Cube := update p i t
  have hcont : Continuous line :=
    (continuous_update (A := fun _ : Index ↦ unitInterval) i).comp
      ((continuous_const (y := p)).prodMk continuous_id)
  have hline : range line ⊆ seeds g (Iic i) := by
    rintro _ ⟨t, rfl⟩
    exact attach_seeds hF hf hfix ht hs hspent hv hp hc t
  have hsub : range line ⊆ core g (Iic i) := by
    unfold core
    rw [connectedComponentIn_eq (hm hp)]
    exact (isPreconnected_range hcont).subset_connectedComponentIn ⟨p i, update_eq_self i p⟩ hline
  refine ⟨y, hy, line (y i), hsub (mem_range_self _), ?_⟩
  intro j hj
  rcases (show j ≤ i from hj).eq_or_lt with rfl | h
  · simp only [update_self, line]
  · exact (he h).trans (update_of_ne h.ne (y i) p).symm

/-! ## The recursive step -/

private theorem point_congr {g g' : ArrayData} {I : Set Index} (h : EqOn g g' I) (r : Row) :
    EqOn (point g r) (point g' r) I :=
  fun _ hi ↦ congrArg (fun c ↦ Column.value c r) (h hi)

private theorem used_congr {g g' : ArrayData} {I : Set Index} (h : EqOn g g' I) :
    used g I = used g' I := by
  unfold used
  exact iUnion₂_congr fun i hi ↦ congrArg Column.spent (h hi)

private theorem Realizes.congr {g g' : ArrayData} {I : Set Index} {A : Set Row} {T : Set Label}
    {p : Cube} (h : Realizes g I T A p) (he : EqOn g g' I) : Realizes g' I T A p := by
  intro J hJ hj K hK hk z
  obtain ⟨r, ha, hp, hz⟩ := h J hJ hj K hK hk z
  exact ⟨r, ha, ((point_congr he r).symm.mono hj).trans hp, hz⟩

private theorem core_congr {g g' : ArrayData} {I : Set Index} (h : EqOn g g' I) :
    core g I = core g' I := by
  have e : seeds g I = seeds g' I := by
    unfold seeds
    rw [used_congr h]
    ext p
    exact and_congr_right fun _ ↦ and_congr_right fun _ ↦
      ⟨fun hp ↦ hp.congr h, fun hp ↦ hp.congr h.symm⟩
  rw [core, core, e]

private structure Good (f : Index → Set Row) (g : ArrayData) (i : Index) : Prop where
  fresh : (g i).label ∉ used g (Iio i)
  size : #((g i).spent) ≤ bound (Iio i)
  dense : DenseOn (Iic i) (core g (Iic i))
  region : ∃ W : Set Cube, IsOpen W ∧ W.Nonempty ∧
    ∃ B : Set Row, (B = f i ∨ B = (f i)ᶜ) ∧ ∀ r, point g r ∈ W → r ∈ B

private theorem next_column (f : Index → Set Row) (g : ArrayData) (i : Index)
    (h : ∀ j < i, Good f g j) :
    ∃ c : Column, ∀ g' : ArrayData, EqOn g g' (Iio i) → g' i = c → Good f g' i := by
  classical
  have hd := prefix_dense (g := g) (IsLowerSet.Iio i)
    (fun j hj ↦ (h j hj).fresh) (fun j hj ↦ (h j hj).dense)
  have hu := mk_used (g := g) (IsLowerSet.Iio i) (fun j hj ↦ (h j hj).size)
  obtain ⟨T, ht, hT, hc⟩ := prepare hu (f i)
  obtain ⟨B, hB, V, hV, hn, F, hF, hf, hfix, hD⟩ := choose_region hd hc
  obtain ⟨s, hs⟩ := (ne_univ_iff_exists_notMem T).mp (by
    intro hT'
    rw [hT', mk_univ] at hT
    exact (bound_lt i).not_ge hT)
  let c : Column := {
    label := s
    spent := insert s T
    mem := mem_insert _ _
    value := fun r ↦ if point g r ∈ V ∧ r ∉ B then 0 else raw r s
    zero := fun r hzero ↦ by simp only [hzero, ite_self] }
  refine ⟨c, ?_⟩
  intro g' e he
  have eqv (r : Row) : point g r ∈ V ↔ point g' r ∈ V :=
    ⟨hfix ((point_congr e r).mono hf), hfix ((point_congr e r).symm.mono hf)⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [he, ← used_congr e]
    exact fun h' ↦ hs (ht h')
  · rw [he]
    have h1 : 1 ≤ bound (Iio i) := one_le_aleph0.trans (bound_ge _)
    exact mk_insert_le.trans ((add_le_add hT h1).trans_eq (add_eq_self (bound_ge _)))
  · refine attach_dense (B := B) hF hf hfix ((used_congr e) ▸ ht) ?_ ?_ ?_ ?_
    · rw [he]
      exact hs
    · rw [he]
      exact subset_insert s T
    · intro r hr
      rw [he]
      exact ite_eq_right fun h' ↦ h'.2 (hr ((eqv r).mp h'.1))
    · apply hD.mono
      rintro p ⟨hp, hpr⟩
      exact ⟨core_congr e ▸ hp, fun hv ↦ (hpr hv).congr e⟩
  · let W : Set Cube := V ∩ {x | x i ≠ 0}
    refine ⟨W, hV.inter (isClosed_singleton.isOpen_compl.preimage (continuous_apply i)),
      ?_, B, hB, ?_⟩
    · obtain ⟨x, hx⟩ := hn
      refine ⟨update x i 1, hfix ?_ hx, by simp⟩
      intro j hj
      exact (update_of_ne (show j < i from hf hj).ne _ _).symm
    · rintro r ⟨hrV, hr⟩
      by_contra hrB
      apply hr
      change (g' i).value r = 0
      rw [he]
      exact ite_eq_left ⟨(eqv r).mpr hrV, hrB⟩

/-- Recursion on the initial ordinal of the number of colourings. The inductive assertion
at `i` applies to every completion of the columns through `i`. -/
private theorem build (f : Index → Set Row) : ∃ g : ArrayData, ∀ i, Good f g i := by
  classical
  let blank : Column := ⟨∅, univ, mem_univ _, fun _ ↦ 0, fun _ _ ↦ rfl⟩
  have pick (i : Index) (g : ArrayData) :
      ∃ c : Column, (∀ j < i, Good f g j) →
        ∀ g' : ArrayData, EqOn g g' (Iio i) → g' i = c → Good f g' i := by
    by_cases h : ∀ j < i, Good f g j
    · obtain ⟨c, hc⟩ := next_column f g i h
      exact ⟨c, fun _ ↦ hc⟩
    · exact ⟨blank, fun h' ↦ (h h').elim⟩
  choose next hnext using pick
  let fill (i : Index) (u : ∀ j, j < i → Column) : ArrayData :=
    fun j ↦ if h : j < i then u j h else blank
  let step (i : Index) (u : ∀ j, j < i → Column) := next i (fill i u)
  let g : ArrayData := wellFounded_lt.fix (C := fun _ ↦ Column) step
  have hs (i : Index) : ∀ g' : ArrayData, EqOn g g' (Iic i) → Good f g' i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      intro g' he
      let a := fill i (fun j _ ↦ g j)
      have e : EqOn g a (Iio i) := by
        intro j hj
        simp only [dite_eq_ite, show j < i from hj, ↓reduceIte, a, fill]
      refine hnext i a (fun j hj ↦ ih j hj a (e.mono (Iic_subset_Iio.mpr hj))) g'
        (e.symm.trans (he.mono Iio_subset_Iic_self)) ((he self_mem_Iic).symm.trans ?_)
      exact wellFounded_lt.fix_eq (C := fun _ ↦ Column) step i
  exact ⟨g, fun i ↦ hs i g (fun _ _ ↦ rfl)⟩

/-! ## The subspace of rows -/

private theorem connected_rows {f : Index → Set Row} {g : ArrayData} (h : ∀ i, Good f g i) :
    IsConnected (range (point g)) ∧ Dense (range (point g)) := by
  have hd : Dense (core g univ) := by
    apply Dense.mono _ (prefix_dense (g := g) isLowerSet_univ
      (fun i _ ↦ (h i).fresh) (fun i _ ↦ (h i).dense))
    rintro x ⟨p, hp, e⟩
    exact (eqOn_univ _ _).mp e ▸ hp
  refine connected_dense_of_countable_projections hd isPreconnected_connectedComponentIn ?_
  intro p hp J hJ
  obtain ⟨r, _, he, _⟩ := (core_sub g univ hp).2.2 J hJ (subset_univ _) ∅ countable_empty
    (by simp only [empty_disjoint]) 0
  exact ⟨point g r, mem_range_self _, he.symm⟩

private theorem irresolvable_rows {f : Index → Set Row} {g : ArrayData} (hf : Surjective f)
    (h : ∀ i, Good f g i) (hd : Dense (range (point g))) :
    ¬ IsResolvableSpace (range (point g)) := by
  rintro ⟨A, B, ha, hb, hab⟩
  let q := rangeFactorization (point g)
  obtain ⟨i, hi⟩ := hf (q ⁻¹' A)
  obtain ⟨W, hW, hn, D, hD, hcol⟩ := (h i).region
  obtain ⟨x, hx, hxr⟩ := hd.inter_open_nonempty W hW hn
  have hmeet (T : Set (range (point g))) (ht : Dense T) : ∃ r ∈ D, q r ∈ T := by
    obtain ⟨y, hy, hyt⟩ := ht.inter_open_nonempty _
      (hW.preimage continuous_subtypeVal) ⟨⟨x, hxr⟩, hx⟩
    obtain ⟨r, rfl⟩ := (show Surjective q from rangeFactorization_surjective) y
    exact ⟨r, hcol r hy, hyt⟩
  rw [hi] at hD
  rcases hD with hD | hD
  · obtain ⟨r, hr, hrb⟩ := hmeet B hb
    rw [hD] at hr
    exact disjoint_left.mp hab hr hrb
  · obtain ⟨r, hr, hra⟩ := hmeet A ha
    rw [hD] at hr
    exact hr hra

/-- There exists an infinite regular connected `T₁` space with no pair of disjoint dense
subsets, as asked by Pavlov, Comfort and García-Ferreira. -/
theorem pavlovRegularConnectedIrresolvable :
    GeneralAndOrdered.PavlovRegularConnectedIrresolvable := by
  obtain ⟨f, hf⟩ := enumerate
  obtain ⟨g, h⟩ := build f
  obtain ⟨hc, hd⟩ := connected_rows h
  obtain ⟨i, _⟩ := hf ∅
  have : Nonempty Index := ⟨i⟩
  exact ⟨range (point g), inferInstance, infinite_coe_iff.mpr hd.infinite, inferInstance,
    inferInstance, isConnected_iff_connectedSpace.mp hc, irresolvable_rows hf h hd⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0075

end
end _Consolidated_002

-- Source: TbeOp0798.lean
section _Consolidated_003

/-!
# TBE-OP-0798 (and TBE-OP-0297): regular metacompact and subparacompact non-D-spaces under CH

Eisworth's Question 3 (*Open Problems in Topology II*, Ch. 13) asks for a regular `T₁` space that
is metacompact (`EisworthMetacompactNonDSpace`, `TBE-OP-0798`), respectively subparacompact
(`EisworthSubparacompactNonDSpace`, `TBE-OP-0297`), but not a D-space. Under CH, Tsaban's space
(Boaz Tsaban, *A consistent solution of the D-space Problem*, arXiv:2609.08039, 2026) is such a
space: it is regular, Hausdorff and Lindelöf, hence paracompact, hence metacompact, and
subparacompact, and it is not a D-space. Together with the consistency of CH
(`Forcing.chIndependentOfZFC`) this shows that both existence statements are consistent with ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0798

open GeneralAndOrdered Forcing

/-- Under CH, Tsaban's space is a regular `T₁` metacompact non-D-space, so
`EisworthMetacompactNonDSpace` (`TBE-OP-0798`) holds. -/
theorem eisworthMetacompactNonDSpace_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    EisworthMetacompactNonDSpace := by
  have := TsabanSpace.hereditarilyLindelofSpace hCH
  exact ⟨TsabanSpace, inferInstance, inferInstance, inferInstance, inferInstance,
    TsabanSpace.not_vanDouwenDSpace hCH⟩

/-- Under CH, Tsaban's space is a regular `T₁` subparacompact non-D-space, so
`EisworthSubparacompactNonDSpace` (`TBE-OP-0297`) holds. -/
theorem eisworthSubparacompactNonDSpace_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    EisworthSubparacompactNonDSpace := by
  have := TsabanSpace.hereditarilyLindelofSpace hCH
  exact ⟨TsabanSpace, inferInstance, inferInstance, inferInstance,
    SigmaDiscreteClosedRefinable.of_regularSpace_of_lindelofSpace TsabanSpace,
    TsabanSpace.not_vanDouwenDSpace hCH⟩

/-- Certified consistency of CH (`𝔠 = ℵ₁`), the hypothesis under which both existence statements
above hold. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TbeOp0798

end
end _Consolidated_003

-- Source: TbeOp1375.lean
section _Consolidated_004

/-!
TBE-OP-1375: a countably compact space that is a countable union of D-subspaces is compact
(Gerlits–Juhász–Szentmiklóssy 2005, Theorem 2.1 with κ = ω).  Only T₁ and countable compactness
are used (T₁ for closedness of derived sets).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology
open scoped Cardinal
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1375

variable {X : Type} [TopologicalSpace X]

/-- A closed discrete subset `D` of a subspace `Y`: no point of `Y` is an accumulation point
(in `X`) of any subset of the image of `D`. -/
lemma not_accPt_of_closed_discrete {Y : Set X} {D : Set Y} (hDc : IsClosed D)
    (hDd : IsDiscrete D) {E : Set X} (hE : E ⊆ Subtype.val '' D) (y : Y) :
    ¬ AccPt (y : X) (𝓟 E) := by
  have h := (isClosed_and_discrete_iff.1 ⟨hDc, hDd⟩) y
  rw [disjoint_principal_right, mem_nhdsWithin] at h
  obtain ⟨u, hu, hyu, hsub⟩ := h
  obtain ⟨u', hu', rfl⟩ := isOpen_induced_iff.1 hu
  rw [accPt_iff_nhds]
  intro hacc
  obtain ⟨x, ⟨hxu, hxE⟩, hxy⟩ := hacc u' (hu'.mem_nhds hyu)
  obtain ⟨d, hdD, rfl⟩ := hE hxE
  have : d ∈ Dᶜ := hsub ⟨hxu, fun h => hxy (congrArg Subtype.val h)⟩
  exact this hdD

variable {ι : Type} [LinearOrder ι] [WellFoundedLT ι]

/-- The key lemma (Lemma 2.2 of Gerlits–Juhász–Szentmiklóssy, for an increasing well-ordered
open cover). -/
lemma key [T1Space X] [CountablyCompactSpace X] [Nonempty ι] (V : ι → Set X)
    (hVo : ∀ i, IsOpen (V i)) (hVm : Monotone V) (hcov : ∀ x, ∃ i, x ∈ V i)
    {F : Set X} (hF : IsClosed F) (hbad : ∀ i, ¬ F ⊆ V i) {Y : Set X} (hY : IsDSpace Y) :
    ∃ Z, IsClosed Z ∧ Z ⊆ F ∧ Disjoint Z Y ∧ ∀ i, ¬ Z ⊆ V i := by
  classical
  by_cases hcase : ∃ i, Y ∩ F ⊆ V i
  · obtain ⟨i, hi⟩ := hcase
    refine ⟨F \ V i, hF.sdiff (hVo i), sdiff_subset, ?_, ?_⟩
    · rw [Set.disjoint_left]
      rintro x ⟨hxF, hxV⟩ hxY
      exact hxV (hi ⟨hxY, hxF⟩)
    · intro j hj
      apply hbad (max i j)
      intro x hx
      by_cases hxi : x ∈ V i
      · exact hVm (le_max_left _ _) hxi
      · exact hVm (le_max_right _ _) (hj ⟨hx, hxi⟩)
  push Not at hcase
  let a : X → ι := fun x => wellFounded_lt.min {i | x ∈ V i} (hcov x)
  have ha : ∀ x, x ∈ V (a x) := fun x => wellFounded_lt.min_mem {i | x ∈ V i} (hcov x)
  have ha_le : ∀ x i, x ∈ V i → a x ≤ i := fun x i h =>
    le_of_not_gt (wellFounded_lt.not_lt_min {i | x ∈ V i} h)
  let N : Y → Set Y := fun y =>
    if (y : X) ∈ F then Subtype.val ⁻¹' V (a y) else Subtype.val ⁻¹' Fᶜ
  have hN : ∀ y, y ∈ N y ∧ IsOpen (N y) := by
    intro y
    by_cases hy : (y : X) ∈ F
    · simp only [N, hy, ↓reduceIte]
      exact ⟨ha y, (hVo _).preimage continuous_subtypeVal⟩
    · simp only [N, hy, ↓reduceIte]
      exact ⟨hy, hF.isOpen_compl.preimage continuous_subtypeVal⟩
  obtain ⟨D, hDc, hDd, hDcov⟩ := hY N hN
  let E : Set X := Subtype.val '' {d | d ∈ D ∧ (d : X) ∈ F}
  have hEF : E ⊆ F := by rintro _ ⟨d, ⟨_, hd⟩, rfl⟩; exact hd
  have hEcov : ∀ y ∈ Y ∩ F, ∃ e ∈ E, y ∈ V (a e) := by
    rintro y ⟨hyY, hyF⟩
    have : (⟨y, hyY⟩ : Y) ∈ ⋃ d ∈ D, N d := by rw [hDcov]; trivial
    simp only [mem_iUnion] at this
    obtain ⟨d, hdD, hd⟩ := this
    by_cases hdF : (d : X) ∈ F
    · simp only [N, hdF, ↓reduceIte] at hd
      exact ⟨d, ⟨d, ⟨hdD, hdF⟩, rfl⟩, hd⟩
    · simp only [N, hdF, ↓reduceIte] at hd
      exact absurd hyF hd
  refine ⟨derivedSet E, isClosed_derivedSet E, ?_, ?_, ?_⟩
  · exact (derivedSet_subset_closure E).trans (closure_minimal hEF hF)
  · rw [Set.disjoint_left]
    intro x hxZ hxY
    exact not_accPt_of_closed_discrete hDc hDd
      (by rintro _ ⟨d, ⟨hd, _⟩, rfl⟩; exact ⟨d, hd, rfl⟩) ⟨x, hxY⟩ hxZ
  · intro i hi
    have hfin : (E \ V i).Finite := by
      by_contra hinf
      obtain ⟨z, -, hz⟩ :=
        (CountablyCompactSpace.isCountablyCompact_univ (E := X)).exists_accPt_of_infinite
        (subset_univ _) hinf
      have hzV : z ∈ V i := hi (derivedSet_mono _ _ sdiff_subset hz)
      have hzcl : z ∈ closure (E \ V i) := derivedSet_subset_closure _ hz
      have : closure (E \ V i) ⊆ (V i)ᶜ :=
        closure_minimal (fun x hx => hx.2) (hVo i).isClosed_compl
      exact this hzcl hzV
    obtain ⟨b, hb⟩ := (hfin.image a).bddAbove
    apply hcase (max i b)
    intro y hy
    obtain ⟨e, heE, hye⟩ := hEcov y hy
    by_cases heV : e ∈ V i
    · exact hVm ((ha_le e i heV).trans (le_max_left _ _)) hye
    · exact hVm ((hb ⟨e, ⟨heE, heV⟩, rfl⟩).trans (le_max_right _ _)) hye

/-- No increasing well-ordered open cover without a member equal to `X` exists in a countably
compact `T₁` space that is a countable union of D-subspaces. -/
lemma main_chain [T1Space X] [CountablyCompactSpace X] [Nonempty ι] (V : ι → Set X)
    (hVo : ∀ i, IsOpen (V i)) (hVm : Monotone V) (hcov : ∀ x, ∃ i, x ∈ V i)
    (hbad : ∀ i, ¬ univ ⊆ V i) (A : ℕ → Set X) (hA : ⋃ n, A n = univ)
    (hD : ∀ n, IsDSpace (A n)) : False := by
  let P : Set X → Prop := fun F => IsClosed F ∧ ∀ i, ¬ F ⊆ V i
  have step : ∀ (n : ℕ) (F : {F // P F}),
      ∃ Z : {F // P F}, Z.val ⊆ F.val ∧ Disjoint Z.val (A n) := by
    rintro n ⟨F, hFc, hFb⟩
    obtain ⟨Z, hZc, hZF, hZd, hZb⟩ := key V hVo hVm hcov hFc hFb (hD n)
    exact ⟨⟨Z, hZc, hZb⟩, hZF, hZd⟩
  choose g hg using step
  let Z : ℕ → {F // P F} := fun n =>
    Nat.rec (motive := fun _ => {F // P F}) ⟨univ, isClosed_univ, hbad⟩ (fun n F => g n F) n
  have hZsucc : ∀ n, Z (n + 1) = g n (Z n) := fun n => rfl
  have hanti : Antitone (fun n => (Z n).val) :=
    antitone_nat_of_succ_le (fun n => by rw [hZsucc]; exact (hg n (Z n)).1)
  have hne : ∀ n, ((Z n).val).Nonempty := by
    intro n
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    obtain ⟨i⟩ := ‹Nonempty ι›
    exact (Z n).property.2 i (by rw [h]; exact empty_subset _)
  obtain ⟨x, hx⟩ : (⋂ n, (Z n).val).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    obtain ⟨n, hn⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).elim_directed_cover
      (fun n => ((Z n).val)ᶜ) (fun n => (Z n).property.1.isOpen_compl)
      (by rw [← compl_iInter, hempty, compl_empty])
      (Monotone.directed_le (fun a b h => compl_subset_compl.2 (hanti h)))
    obtain ⟨y, hy⟩ := hne n
    exact hn (mem_univ y) hy
  have hxA : x ∈ ⋃ n, A n := by rw [hA]; trivial
  obtain ⟨n, hn⟩ := mem_iUnion.1 hxA
  have hx1 : x ∈ (Z (n + 1)).val := mem_iInter.1 hx (n + 1)
  rw [hZsucc] at hx1
  exact Set.disjoint_left.1 (hg n (Z n)).2 hx1 hn

end TopologyByExample.OpenProblems.Solutions.TbeOp1375

open TopologyByExample.OpenProblems.Solutions.TbeOp1375 in
/-- Verified resolution of TBE-OP-1375. -/
public theorem TopologyByExample.OpenProblems.Solutions.TbeOp1375.proved :
    EisworthCountablyCompactCountableUnionDSpaces := by
  classical
  intro X _ _ hT1 hcc ⟨A, hA, hD⟩
  by_contra hnc
  let S : Set Cardinal.{0} := {c | ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧
    (∀ 𝒱 ⊆ 𝒰, 𝒱.Finite → ⋃₀ 𝒱 ≠ univ) ∧ #𝒰 = c}
  have hSne : S.Nonempty := by
    by_contra hS
    apply hnc
    refine ⟨isCompact_of_finite_subcover fun {ι} U hUo hcov => ?_⟩
    by_contra hno
    apply hS
    refine ⟨_, range U, ?_, ?_, ?_, rfl⟩
    · rintro _ ⟨i, rfl⟩; exact hUo i
    · rw [sUnion_range]; exact univ_subset_iff.1 hcov
    · intro 𝒱 h𝒱 hfin hcov'
      apply hno
      have := hfin.to_subtype
      have hpre : ∀ V : 𝒱, ∃ i, U i = V := fun V => h𝒱 V.property
      choose f hf using hpre
      have := Fintype.ofFinite 𝒱
      refine ⟨Finset.univ.image f, ?_⟩
      intro x _
      have : x ∈ ⋃₀ 𝒱 := by rw [hcov']; trivial
      obtain ⟨V, hV, hxV⟩ := this
      simp only [mem_iUnion]
      refine ⟨f ⟨V, hV⟩, Finset.mem_image.2 ⟨⟨V, hV⟩, Finset.mem_univ _, rfl⟩, ?_⟩
      rw [hf]; exact hxV
  obtain ⟨𝒰, h𝒰o, h𝒰cov, h𝒰bad, h𝒰card⟩ := csInf_mem hSne
  set κ := sInf S with hκ
  have hinf : ℵ₀ ≤ κ := by
    by_contra hlt
    push Not at hlt
    rw [← h𝒰card, Cardinal.mk_lt_aleph0_iff] at hlt
    exact h𝒰bad 𝒰 subset_rfl (Set.toFinite 𝒰) h𝒰cov
  let ι := κ.ord.ToType
  have : NoMaxOrder ι := Cardinal.noMaxOrder hinf
  have : Nonempty ι := Cardinal.nonempty_ord_toType (by
    intro h; rw [h] at hinf; exact absurd hinf (by simp))
  have hιcard : #ι = κ := Cardinal.mk_ord_toType κ
  obtain ⟨e⟩ : Nonempty (ι ≃ 𝒰) := Cardinal.eq.1 (by rw [hιcard, h𝒰card])
  let V : ι → Set X := fun i => ⋃ (j : ι) (_ : j < i), (e j : Set X)
  have hVo : ∀ i, IsOpen (V i) := fun i =>
    isOpen_iUnion fun j => isOpen_iUnion fun _ => h𝒰o _ (e j).property
  have hVm : Monotone V := by
    intro i i' h x hx
    simp only [V, mem_iUnion] at hx ⊢
    obtain ⟨j, hj, hx⟩ := hx
    exact ⟨j, hj.trans_le h, hx⟩
  have hcov : ∀ x, ∃ i, x ∈ V i := by
    intro x
    have : x ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
    obtain ⟨U, hU, hxU⟩ := this
    obtain ⟨i, hi⟩ := exists_gt (e.symm ⟨U, hU⟩)
    refine ⟨i, ?_⟩
    simp only [V, mem_iUnion]
    exact ⟨e.symm ⟨U, hU⟩, hi, by simpa only [Equiv.apply_symm_apply] using hxU⟩
  have hbad : ∀ i, ¬ univ ⊆ V i := by
    intro i hi
    let 𝒰' : Set (Set X) := (fun j => (e j : Set X)) '' Iio i
    have hlt : #𝒰' < κ := by
      refine (Cardinal.mk_image_le).trans_lt ?_
      have := Cardinal.mk_Iio_lt (α := ι) i (by rw [hιcard, Ordinal.type_toType])
      rwa [hιcard] at this
    by_cases hgood : ∀ 𝒱 ⊆ 𝒰', 𝒱.Finite → ⋃₀ 𝒱 ≠ univ
    · have hmem : #𝒰' ∈ S := by
        refine ⟨𝒰', ?_, ?_, hgood, rfl⟩
        · rintro _ ⟨j, -, rfl⟩; exact h𝒰o _ (e j).property
        · apply univ_subset_iff.1
          intro x _
          have hx := hi (mem_univ x)
          simp only [V, mem_iUnion] at hx
          obtain ⟨j, hj, hx⟩ := hx
          exact ⟨_, ⟨j, hj, rfl⟩, hx⟩
      exact absurd (csInf_le' hmem) (not_le.2 hlt)
    · push Not at hgood
      obtain ⟨𝒱, h𝒱, hfin, hcov'⟩ := hgood
      refine h𝒰bad 𝒱 (h𝒱.trans ?_) hfin hcov'
      rintro _ ⟨j, -, rfl⟩
      exact (e j).property
  exact main_chain V hVo hVm hcov hbad A hA hD

end _Consolidated_004

-- Source: TbeOp2659.lean
section _Consolidated_005

/-!
# TBE-OP-2659: Hereditary equality of Lindelöf degree and extent does not imply D-space

We disprove `EisworthEqualLindelofExtentHereditaryIsDSpace` (Eisworth, *Open Problems in Topology
II*, Ch. 13, Question 7, p. 130) in ZFC, following P. J. Nyikos, *D-spaces, trees, and an answer
to a problem of Buzyakova*, Topology Proceedings 38 (2011), 361–373 (Example 1.4, Theorems
1.9–1.11, Corollary 1.12).

Fixing a stationary, co-stationary subset `E ⊆ ω₁` (constructed via an Ulam matrix), the
counterexample is the tree `T(E)` of nonempty closed bounded subsets of `E`, ordered by
end-extension and endowed with the interval topology generated by `{x | x ≤ t}` and
`{x | s < x ∧ x ≤ t}`:

* Every basic open set is clopen, so `T(E)` is regular and `T₁`.
* By a countable-chain / club-intersection Baire argument using stationarity of `E`, every
  countable intersection of cofinal upward-closed sets is nonempty, which implies `T(E)` is not a
  D-space (for the neighborhood assignment `t ↦ {x | x ≤ t}`).
* Every antichain in `T(E)` is closed discrete. Using co-stationarity of `E`, every uncountable
  subspace `S ⊆ T(E)` of cardinality `ℵ₁` has an uncountable `S`-level (an antichain), while every
  subspace of cardinality `κ > ℵ₁` is partitioned by `max` into `ℵ₁` antichains; hence
  `topLindelofDegree S = topExtent S = #S` for every subspace `S ⊆ T(E)`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2659

open Set Filter Topology TopologicalSpace Function Order
open scoped Ordinal Cardinal
open TopologyByExample
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.GeneralAndOrdered

/-! ### Section 1: General `T₁` cardinal invariant bookkeeping -/

section Bookkeeping

/-- Every closed discrete subset has cardinality at most the Lindelöf degree. -/
private theorem mk_le_of_isClosed_isDiscrete {Y : Type} [TopologicalSpace Y]
    {D : Set Y} (hDc : IsClosed D) (hDd : IsDiscrete D)
    {κ : Cardinal.{0}}
    (hκ : ∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ) : #D ≤ κ := by
  classical
  have hU : ∀ d : D, ∃ U : Set Y, IsOpen U ∧ U ∩ D = {d.val} := by
    intro d
    have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hDd
    have hopen : IsOpen ({d} : Set D) := isOpen_discrete {d}
    rw [isOpen_induced_iff] at hopen
    obtain ⟨U, hUo, hUeq⟩ := hopen
    refine ⟨U, hUo, ?_⟩
    ext x
    constructor
    · rintro ⟨hxU, hxD⟩
      have hmem : (⟨x, hxD⟩ : D) ∈ Subtype.val ⁻¹' U := hxU
      rw [hUeq] at hmem
      exact congrArg Subtype.val hmem
    · rintro rfl
      have hmem : d ∈ ({d} : Set D) := rfl
      rw [← hUeq] at hmem
      exact ⟨hmem, d.property⟩
  choose U hUo hUeq using hU
  let 𝒰 : Set (Set Y) := insert Dᶜ (range U)
  have h𝒰o : ∀ V ∈ 𝒰, IsOpen V := by
    rintro V (rfl | ⟨d, rfl⟩)
    · exact hDc.isOpen_compl
    · exact hUo d
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hx : x ∈ D
    · refine ⟨U ⟨x, hx⟩, Or.inr ⟨⟨x, hx⟩, rfl⟩, ?_⟩
      have : x ∈ U ⟨x, hx⟩ ∩ D := by rw [hUeq ⟨x, hx⟩]; rfl
      exact this.1
    · exact ⟨Dᶜ, Or.inl rfl, hx⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱card, h𝒱cov⟩ := hκ 𝒰 h𝒰o h𝒰cov
  have hmem𝒱 : ∀ d : D, U d ∈ 𝒱 := by
    intro d
    have hd : d.val ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
    obtain ⟨V, hV𝒱, hdV⟩ := mem_sUnion.mp hd
    rcases h𝒱sub hV𝒱 with rfl | ⟨d', rfl⟩
    · exact (hdV d.property).elim
    · have hmem : d.val ∈ U d' ∩ D := ⟨hdV, d.property⟩
      rw [hUeq d'] at hmem
      have hdd' : d = d' := Subtype.ext hmem
      rwa [hdd']
  let f : D → 𝒱 := fun d => ⟨U d, hmem𝒱 d⟩
  have hf : Injective f := by
    intro d₁ d₂ hEq
    have hUeq' : U d₁ = U d₂ := congrArg Subtype.val hEq
    have h1 : d₁.val ∈ U d₁ ∩ D := by rw [hUeq d₁]; rfl
    rw [hUeq', hUeq d₂] at h1
    exact Subtype.ext h1
  exact (Cardinal.mk_le_of_injective hf).trans h𝒱card

private theorem bddAbove_extentSet (Y : Type) [TopologicalSpace Y] :
    BddAbove {κ : Cardinal.{0} | ∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ #D = κ} := by
  refine ⟨#Y, ?_⟩
  rintro κ ⟨D, -, -, rfl⟩
  exact Cardinal.mk_set_le D

private theorem mk_mem_lindelofSet (Y : Type) [TopologicalSpace Y] :
    #Y ∈ {κ : Cardinal.{0} | ∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ} := by
  intro 𝒰 _ hcov
  have hpick : ∀ y : Y, ∃ U ∈ 𝒰, y ∈ U := fun y =>
    mem_sUnion.mp (by rw [hcov]; trivial)
  choose f hf𝒰 hfy using hpick
  refine ⟨range f, ?_, Cardinal.mk_range_le, ?_⟩
  · rintro _ ⟨y, rfl⟩; exact hf𝒰 y
  · ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    exact ⟨f y, ⟨y, rfl⟩, hfy y⟩

private theorem topExtent_le_topLindelofDegree (Y : Type) [TopologicalSpace Y] :
    topExtent Y ≤ topLindelofDegree Y := by
  unfold topExtent topLindelofDegree
  refine le_csInf ⟨#Y, mk_mem_lindelofSet Y⟩ ?_
  intro κ hκ
  refine csSup_le ⟨0, ∅, isClosed_empty,
    isDiscrete_iff_discreteTopology.mpr inferInstance, by simp only [Cardinal.mk_eq_zero]⟩ ?_
  rintro μ ⟨D, hDc, hDd, rfl⟩
  exact mk_le_of_isClosed_isDiscrete hDc hDd hκ

private theorem topLindelofDegree_le_mk (Y : Type) [TopologicalSpace Y] :
    topLindelofDegree Y ≤ #Y :=
  csInf_le (OrderBot.bddBelow _) (mk_mem_lindelofSet Y)

private theorem mk_le_topExtent_of_isClosed_isDiscrete {Y : Type} [TopologicalSpace Y]
    {D : Set Y} (hDc : IsClosed D) (hDd : IsDiscrete D) : #D ≤ topExtent Y :=
  le_csSup (bddAbove_extentSet Y) ⟨D, hDc, hDd, rfl⟩

private theorem mk_le_topExtent_of_countable {Y : Type} [TopologicalSpace Y] [T1Space Y]
    (hcnt : #Y ≤ ℵ₀) : #Y ≤ topExtent Y := by
  by_cases hfin : Finite Y
  · have : DiscreteTopology Y := Finite.instDiscreteTopology
    have hD : #((univ : Set Y)) ≤ topExtent Y :=
      mk_le_topExtent_of_isClosed_isDiscrete isClosed_univ
        (isDiscrete_iff_discreteTopology.mpr inferInstance)
    simpa only [ge_iff_le, Cardinal.mk_univ] using hD
  · have : Infinite Y := not_finite_iff_infinite.mp hfin
    have hEq : #Y = ℵ₀ := le_antisymm hcnt (Cardinal.aleph0_le_mk Y)
    rw [hEq]
    have hnat : ∀ n : ℕ, (n : Cardinal.{0}) ≤ topExtent Y := by
      intro n
      obtain ⟨s, hs⟩ := Infinite.exists_subset_card_eq Y n
      have hsc : IsClosed (s : Set Y) := s.finite_toSet.isClosed
      have hsd : IsDiscrete (s : Set Y) := by
        rw [isDiscrete_iff_discreteTopology]
        exact Finite.instDiscreteTopology
      have hle := mk_le_topExtent_of_isClosed_isDiscrete hsc hsd
      simpa only [ge_iff_le, SetLike.coe_sort_coe, Cardinal.mk_fintype, Fintype.card_coe,
          hs] using hle
    exact Cardinal.aleph0_le.mpr hnat

private theorem topLindelofDegree_eq_topExtent_of_uncountable_step
    {Y : Type} [TopologicalSpace Y] [T1Space Y]
    (hunc : ℵ₀ < #Y → #Y ≤ topExtent Y) :
    topLindelofDegree Y = topExtent Y := by
  apply le_antisymm _ (topExtent_le_topLindelofDegree Y)
  refine (topLindelofDegree_le_mk Y).trans ?_
  by_cases h : #Y ≤ ℵ₀
  · exact mk_le_topExtent_of_countable h
  · exact hunc (lt_of_not_ge h)

end Bookkeeping

/-! ### Section 2: Clubs, stationary sets, and a bistationary subset of `ω₁` -/

section ClubStationary

/-- A subset of `ω₁` is a club if it is closed and unbounded. -/
private def IsClub (C : Set OmegaOne) : Prop :=
  IsClosed C ∧ ¬BddAbove C

/-- A subset of `ω₁` is stationary if it intersects every club. -/
private def IsStationary (S : Set OmegaOne) : Prop :=
  ∀ C : Set OmegaOne, IsClub C → (C ∩ S).Nonempty

/-- A nonzero countable ordinal that is not a successor. -/
private def IsLimitOrd (γ : OmegaOne) : Prop :=
  γ ≠ ⊥ ∧ ∀ η < γ, Order.succ η < γ

private theorem succ_ne_bot (η : OmegaOne) : Order.succ η ≠ ⊥ :=
  ne_of_gt (bot_le.trans_lt (Order.lt_succ η))

private theorem succ_injective : Injective (Order.succ : OmegaOne → OmegaOne) := by
  intro a b hab
  rcases lt_trichotomy a b with h | rfl | h
  · exact ((Order.succ_le_of_lt h).trans_lt (Order.lt_succ b)).ne hab |>.elim
  · rfl
  · exact ((Order.succ_le_of_lt h).trans_lt (Order.lt_succ a)).ne hab.symm |>.elim

private theorem isClub_Ioi (α : OmegaOne) : IsClub (Ioi α) := by
  refine ⟨?_, fun ⟨M, hM⟩ => ?_⟩
  · have heq : Ioi α = (Iic α)ᶜ := by ext x; simp only [mem_Ioi, compl_Iic]
    rw [heq]
    exact (OmegaOne.isOpen_Iic α).isClosed_compl
  · obtain ⟨β, hβ⟩ := exists_gt (max α M)
    exact not_lt_of_ge (hM ((le_max_left α M).trans_lt hβ)) ((le_max_right α M).trans_lt hβ)

private theorem not_bddAbove_of_stationary {S : Set OmegaOne} (hS : IsStationary S) :
    ¬BddAbove S := by
  rintro ⟨M, hM⟩
  obtain ⟨x, hx1, hx2⟩ := hS (Ioi M) (isClub_Ioi M)
  exact not_lt_of_ge (hM hx2) hx1

private theorem isClub_iInter_nat {C : ℕ → Set OmegaOne} (hC : ∀ n, IsClub (C n)) :
    IsClub (⋂ n : ℕ, C n) := by
  refine ⟨isClosed_iInter fun n => (hC n).1, ?_⟩
  rw [not_bddAbove_iff]
  intro α₀
  have hnext : ∀ (k : ℕ) (x : OmegaOne), ∃ y ∈ C (Nat.unpair k).1, x < y := fun k x =>
    not_bddAbove_iff.1 (hC (Nat.unpair k).1).2 x
  let seq : ℕ → OmegaOne := Nat.rec α₀ fun k prev => Classical.choose (hnext k prev)
  have hseq_gt : ∀ k, seq k < seq (k + 1) := fun k => (Classical.choose_spec (hnext k (seq k))).2
  have hseq_mem : ∀ k, seq (k + 1) ∈ C (Nat.unpair k).1 := fun k =>
    (Classical.choose_spec (hnext k (seq k))).1
  have hseq_mono : StrictMono seq := strictMono_nat_of_lt_succ hseq_gt
  have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
  let δ : OmegaOne := ⨆ k, seq k
  have hlim : Tendsto seq atTop (𝓝 δ) := tendsto_atTop_ciSup hseq_mono.monotone hbdd
  refine ⟨δ, mem_iInter.2 fun n => ?_, (hseq_gt 0).trans_le (le_ciSup hbdd 1)⟩
  have hsub_atTop : Tendsto (fun j : ℕ => Nat.pair n j + 1) atTop atTop :=
    tendsto_atTop_atTop.2 fun N => ⟨N, fun j hj => by
      have hle : j ≤ Nat.pair n j := Nat.right_le_pair n j
      omega⟩
  refine (hC n).1.mem_of_tendsto (hlim.comp hsub_atTop) (Eventually.of_forall fun j => ?_)
  simpa only [Function.comp_apply, Nat.unpair_pair] using hseq_mem (Nat.pair n j)

private theorem exists_stationary_of_club_subset_iUnion {S : ℕ → Set OmegaOne} {C₀ : Set OmegaOne}
    (hC₀ : IsClub C₀) (hsub : C₀ ⊆ ⋃ n : ℕ, S n) : ∃ n : ℕ, IsStationary (S n) := by
  by_contra hnone
  push Not at hnone
  have hex : ∀ n : ℕ, ∃ C : Set OmegaOne, IsClub C ∧ Disjoint C (S n) := fun n => by
    have hn : ¬IsStationary (S n) := hnone n
    simp only [IsStationary, not_forall] at hn
    obtain ⟨C, hC, hempty⟩ := hn
    exact ⟨C, hC, Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hempty)⟩
  choose C hC hdisj using hex
  let F : ℕ → Set OmegaOne := fun k => match k with | 0 => C₀ | n + 1 => C n
  have hD : IsClub (⋂ k : ℕ, F k) :=
    isClub_iInter_nat fun k => by cases k with | zero => exact hC₀ | succ n => exact hC n
  obtain ⟨x, hx, _⟩ := not_bddAbove_iff.1 hD.2 ⊥
  have hx0 : x ∈ C₀ := mem_iInter.1 hx 0
  obtain ⟨n, hxn⟩ := mem_iUnion.1 (hsub hx0)
  exact disjoint_left.1 (hdisj n) (mem_iInter.1 hx (n + 1)) hxn

/-- Ulam's splitting theorem on `ω₁`: there exists a stationary, co-stationary subset of `ω₁`. -/
private theorem exists_bistationary :
    ∃ E : Set OmegaOne, IsStationary E ∧ IsStationary Eᶜ := by
  classical
  have hinj_ex : ∀ β : OmegaOne, ∃ f : Iio β → ℕ, Injective f := fun β => by
    have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
    exact exists_injective_nat (Iio β)
  choose f hf using hinj_ex
  let U : OmegaOne → ℕ → Set OmegaOne := fun α n =>
    {β : OmegaOne | ∃ h : α < β, f β ⟨α, h⟩ = n}
  have hU_disj : ∀ n : ℕ, Pairwise fun α₁ α₂ => Disjoint (U α₁ n) (U α₂ n) := by
    intro n α₁ α₂ hne
    rw [disjoint_left]
    rintro β ⟨h1, heq1⟩ ⟨h2, heq2⟩
    exact hne (congrArg Subtype.val (hf β (heq1.trans heq2.symm)))
  have hU_stat : ∀ α : OmegaOne, ∃ n : ℕ, IsStationary (U α n) := fun α =>
    exists_stationary_of_club_subset_iUnion (isClub_Ioi α) fun β hβ =>
      mem_iUnion.2 ⟨f β ⟨α, hβ⟩, hβ, rfl⟩
  choose nOf hnOf using hU_stat
  have hex_two : ∃ α₁ α₂ : OmegaOne, α₁ ≠ α₂ ∧ nOf α₁ = nOf α₂ := by
    by_contra h
    push Not at h
    have hinj : Injective nOf := fun a b hab => by_contra fun hne => h a b hne hab
    exact not_countable_univ (Set.countable_univ_iff.mpr (Function.Injective.countable hinj))
  obtain ⟨α₁, α₂, hne, heq⟩ := hex_two
  refine ⟨U α₁ (nOf α₁), hnOf α₁, ?_⟩
  intro C hC
  obtain ⟨x, hxC, hx2⟩ := hnOf α₂ C hC
  rw [← heq] at hx2
  exact ⟨x, hxC, fun hx1 => disjoint_left.1 (hU_disj (nOf α₁) hne) hx1 hx2⟩

/-- In `ω₁`, if `γ ≠ ⊥` and `s` meets `(α, γ]` for every `α < γ`, then `γ ∈ closure s`. -/
private theorem mem_closure_of_forall_exists_Ioc {s : Set OmegaOne} {γ : OmegaOne}
    (hγ : γ ≠ ⊥) (h : ∀ α < γ, ∃ β ∈ s, α < β ∧ β ≤ γ) : γ ∈ closure s := by
  have hne : (Iio γ).Nonempty := ⟨⊥, bot_lt_iff_ne_bot.mpr hγ⟩
  have hgt : (Ioi γ).Nonempty := exists_gt γ
  rw [mem_closure_iff]
  intro U hUo hγU
  have hnhds : U ∈ 𝓝 γ := hUo.mem_nhds hγU
  obtain ⟨⟨l, u⟩, ⟨hl, hu⟩, hlu⟩ :=
    (nhds_basis_Ioo' hne hgt).mem_iff.mp hnhds
  obtain ⟨β, hβs, hlβ, hβγ⟩ := h l hl
  exact ⟨β, hlu ⟨hlβ, hβγ.trans_lt hu⟩, hβs⟩

/-- If `γ ∈ closure C` and `γ ∉ C` in `ω₁`, then `γ ≠ ⊥` and `C` meets `(α, γ)` for every
`α < γ`. -/
private theorem exists_between_of_mem_closure_not_mem {C : Set OmegaOne} {γ : OmegaOne}
    (hmem : γ ∈ closure C) (hnot : γ ∉ C) :
    γ ≠ ⊥ ∧ ∀ α < γ, ∃ μ ∈ C, α < μ ∧ μ < γ := by
  have hγ : γ ≠ ⊥ := by
    rintro rfl
    have hopen : IsOpen ({(⊥ : OmegaOne)} : Set OmegaOne) := by
      have heq : ({(⊥ : OmegaOne)} : Set OmegaOne) = Iic ⊥ := by
        ext x; simp only [mem_singleton_iff, Iic_bot]
      rw [heq]; exact OmegaOne.isOpen_Iic ⊥
    obtain ⟨x, hx1, hx2⟩ := mem_closure_iff.mp hmem _ hopen rfl
    exact hnot (hx1 ▸ hx2)
  refine ⟨hγ, fun α hα => ?_⟩
  have hopen : IsOpen (Ioc α γ) := by
    have heq : Ioc α γ = Ioi α ∩ Iic γ := rfl
    rw [heq]; exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic γ)
  obtain ⟨μ, ⟨hαμ, hμγ⟩, hμC⟩ := mem_closure_iff.mp hmem _ hopen ⟨hα, le_rfl⟩
  exact ⟨μ, hμC, hαμ, lt_of_le_of_ne hμγ (fun h => hnot (h ▸ hμC))⟩

/-- Every limit ordinal `γ` in `ω₁` is the supremum of a strictly increasing `ℕ`-sequence `< γ`. -/
private theorem exists_cofinal_seq_of_isLimitOrd {γ : OmegaOne} (hγ : IsLimitOrd γ) :
    ∃ α : ℕ → OmegaOne, (∀ k, α k < γ) ∧ StrictMono α ∧ ⨆ k, α k = γ := by
  have hne : (Iio γ).Nonempty := ⟨⊥, bot_lt_iff_ne_bot.mpr hγ.1⟩
  let e : ℕ → OmegaOne := OmegaOne.enumIio γ
  have he_lt : ∀ k, e k < γ := fun k => OmegaOne.enumIio_lt hne k
  let α : ℕ → OmegaOne := Nat.rec (e 0) fun k prev => Order.succ (max prev (e (k + 1)))
  have hα_lt : ∀ k, α k < γ := by
    intro k
    induction k with
    | zero => exact he_lt 0
    | succ k ih => exact hγ.2 _ (max_lt ih (he_lt (k + 1)))
  have hα_strict : StrictMono α := strictMono_nat_of_lt_succ fun k =>
    (le_max_left _ _).trans_lt (Order.lt_succ _)
  have he_le : ∀ k, e k ≤ α k := by
    intro k
    cases k with
    | zero => exact le_rfl
    | succ k => exact (le_max_right _ _).trans (Order.le_succ _)
  have hbdd : BddAbove (range α) := ⟨γ, by rintro _ ⟨k, rfl⟩; exact (hα_lt k).le⟩
  refine ⟨α, hα_lt, hα_strict, le_antisymm ?_ ?_⟩
  · exact ciSup_le fun k => (hα_lt k).le
  · by_contra hlt
    have hsup_lt : ⨆ k, α k < γ := lt_of_not_ge hlt
    have hsucc_lt : Order.succ (⨆ k, α k) < γ := hγ.2 _ hsup_lt
    obtain ⟨j, hj⟩ := OmegaOne.exists_enumIio_eq hsucc_lt
    have hle : Order.succ (⨆ k, α k) ≤ ⨆ k, α k :=
      hj.symm.le.trans ((he_le j).trans (le_ciSup hbdd j))
    exact (Order.lt_succ _).not_ge hle

end ClubStationary

/-! ### Section 3: The tree `Node E` of nonempty closed bounded subsets of `E` -/

section Tree

/-- A node of Nyikos's tree `T(E)`: a nonempty closed bounded subset of `ω₁` contained in `E`. -/
private structure Node (E : Set OmegaOne) where
  set : Set OmegaOne
  nonempty : set.Nonempty
  isClosed : IsClosed set
  bddAbove : BddAbove set
  subset_E : set ⊆ E

namespace Node

variable {E : Set OmegaOne}

@[ext]
private theorem ext {c d : Node E} (h : c.set = d.set) : c = d := by
  cases c; cases d; simpa only [mk.injEq] using h

/-- The maximum element of a node `c ∈ T(E)`. -/
private noncomputable def max (c : Node E) : OmegaOne := sSup c.set

private theorem max_mem (c : Node E) : c.max ∈ c.set :=
  c.isClosed.csSup_mem c.nonempty c.bddAbove

private theorem le_max (c : Node E) {α : OmegaOne} (h : α ∈ c.set) : α ≤ c.max :=
  le_csSup c.bddAbove h

private theorem max_mem_E (c : Node E) : c.max ∈ E :=
  c.subset_E c.max_mem

private theorem set_subset_Iic (c : Node E) : c.set ⊆ Iic c.max :=
  fun _ h => c.le_max h

private theorem max_eq_of_isGreatest {c : Node E} {m : OmegaOne}
    (hm : m ∈ c.set) (hle : ∀ α ∈ c.set, α ≤ m) : c.max = m :=
  le_antisymm (csSup_le c.nonempty hle) (c.le_max hm)

/-- End-extension partial order on `T(E)`. -/
private noncomputable instance : PartialOrder (Node E) where
  le c d := c.set = d.set ∩ Iic c.max
  le_refl c := by
    ext α
    exact ⟨fun h => ⟨h, c.le_max h⟩, fun h => h.1⟩
  le_trans c d e hcd hde := by
    have hcm : c.max ≤ d.max := by
      have : c.max ∈ d.set := by
        have h1 := c.max_mem; rw [hcd] at h1; exact h1.1
      exact d.le_max this
    rw [hcd, hde, inter_assoc, inter_eq_right.mpr (Iic_subset_Iic.mpr hcm)]
  le_antisymm c d hcd hdc := by
    have h1 : c.max ≤ d.max := d.le_max (by have := c.max_mem; rw [hcd] at this; exact this.1)
    have h2 : d.max ≤ c.max := c.le_max (by have := d.max_mem; rw [hdc] at this; exact this.1)
    have hmax : c.max = d.max := le_antisymm h1 h2
    apply Node.ext
    rw [hcd, hmax]
    ext α
    exact ⟨fun h => h.1, fun h => ⟨h, d.le_max h⟩⟩

private theorem subset_of_le {c d : Node E} (h : c ≤ d) : c.set ⊆ d.set := by
  rw [h]; exact inter_subset_left

private theorem max_le_max {c d : Node E} (h : c ≤ d) : c.max ≤ d.max :=
  d.le_max (subset_of_le h c.max_mem)

private theorem lt_iff_le_and_max_lt {c d : Node E} : c < d ↔ c ≤ d ∧ c.max < d.max := by
  constructor
  · intro h
    refine ⟨h.le, lt_of_le_of_ne (max_le_max h.le) ?_⟩
    intro heq
    apply h.ne
    apply Node.ext
    rw [h.le, heq]
    ext α
    exact ⟨fun h => h.1, fun h => ⟨h, d.le_max h⟩⟩
  · rintro ⟨hle, hlt⟩
    exact lt_of_le_of_ne hle (fun heq => hlt.ne (congrArg Node.max heq))

private theorem max_lt_max {c d : Node E} (h : c < d) : c.max < d.max :=
  (lt_iff_le_and_max_lt.mp h).2

private theorem le_of_le_of_le_of_max_le {c₁ c₂ d : Node E}
    (h1 : c₁ ≤ d) (h2 : c₂ ≤ d) (hmax : c₁.max ≤ c₂.max) : c₁ ≤ c₂ := by
  change c₁.set = c₂.set ∩ Iic c₁.max
  rw [h1, h2, inter_assoc, inter_eq_right.mpr (Iic_subset_Iic.mpr hmax)]

private theorem lt_of_le_of_le_of_max_lt {c₁ c₂ d : Node E}
    (h1 : c₁ ≤ d) (h2 : c₂ ≤ d) (hmax : c₁.max < c₂.max) : c₁ < c₂ :=
  lt_iff_le_and_max_lt.mpr ⟨le_of_le_of_le_of_max_le h1 h2 hmax.le, hmax⟩

private theorem comparable_of_le {c₁ c₂ d : Node E} (h1 : c₁ ≤ d) (h2 : c₂ ≤ d) :
    c₁ ≤ c₂ ∨ c₂ ≤ c₁ := by
  rcases le_total c₁.max c₂.max with h | h
  · exact Or.inl (le_of_le_of_le_of_max_le h1 h2 h)
  · exact Or.inr (le_of_le_of_le_of_max_le h2 h1 h)

private theorem eq_of_le_and_max_eq {c d : Node E} (h : c ≤ d) (hm : c.max = d.max) : c = d := by
  by_contra hne
  exact (max_lt_max (lt_of_le_of_ne h hne)).ne hm

private theorem eq_of_le_of_le_of_max_eq {c₁ c₂ d : Node E}
    (h1 : c₁ ≤ d) (h2 : c₂ ≤ d) (hm : c₁.max = c₂.max) : c₁ = c₂ :=
  le_antisymm (le_of_le_of_le_of_max_le h1 h2 hm.le) (le_of_le_of_le_of_max_le h2 h1 hm.ge)

/-- Restrict a node `d` to an initial segment `d.set ∩ Iic β` for `β ∈ d.set`. -/
private noncomputable def restrict (d : Node E) (β : OmegaOne) (hβ : β ∈ d.set) : Node E where
  set := d.set ∩ Iic β
  nonempty := ⟨β, hβ, mem_Iic.mpr le_rfl⟩
  isClosed := d.isClosed.inter isClosed_Iic
  bddAbove := ⟨β, fun _ h => mem_Iic.mp h.2⟩
  subset_E := inter_subset_left.trans d.subset_E

private theorem restrict_max (d : Node E) (β : OmegaOne) (hβ : β ∈ d.set) :
    (d.restrict β hβ).max = β :=
  max_eq_of_isGreatest (show β ∈ d.set ∩ Iic β from ⟨hβ, mem_Iic.mpr le_rfl⟩)
    (fun _ h => mem_Iic.mp h.2)

private theorem restrict_le (d : Node E) (β : OmegaOne) (hβ : β ∈ d.set) :
    d.restrict β hβ ≤ d := by
  change d.set ∩ Iic β = d.set ∩ Iic (d.restrict β hβ).max
  rw [restrict_max]

private theorem restrict_lt (d : Node E) (β : OmegaOne) (hβ : β ∈ d.set) (hlt : β < d.max) :
    d.restrict β hβ < d :=
  lt_iff_le_and_max_lt.mpr ⟨restrict_le d β hβ, by rwa [restrict_max]⟩

/-- Extend a node `c` by adjoining a single point `β ∈ E` strictly above `c.max`. -/
private noncomputable def extend (c : Node E) (β : OmegaOne) (hβE : β ∈ E) (hgt : c.max < β) :
    Node E where
  set := insert β c.set
  nonempty := ⟨β, mem_insert _ _⟩
  isClosed := by rw [Set.insert_eq]; exact isClosed_singleton.union c.isClosed
  bddAbove := ⟨β, by
    rintro α (rfl | h)
    · exact le_rfl
    · exact (c.le_max h).trans hgt.le⟩
  subset_E := insert_subset hβE c.subset_E

private theorem extend_max (c : Node E) (β : OmegaOne) (hβE : β ∈ E) (hgt : c.max < β) :
    (c.extend β hβE hgt).max = β :=
  max_eq_of_isGreatest (mem_insert _ _) (by
    rintro α (rfl | h)
    · exact le_rfl
    · exact (c.le_max h).trans hgt.le)

private theorem lt_extend (c : Node E) (β : OmegaOne) (hβE : β ∈ E) (hgt : c.max < β) :
    c < c.extend β hβE hgt := by
  rw [lt_iff_le_and_max_lt, extend_max]
  refine ⟨?_, hgt⟩
  change c.set = insert β c.set ∩ Iic c.max
  ext α
  constructor
  · intro h; exact ⟨Or.inr h, c.le_max h⟩
  · rintro ⟨rfl | h, hle⟩
    · exact (hgt.not_ge hle).elim
    · exact h

/-- Singleton node `{α}` for `α ∈ E`. -/
private noncomputable def singleton (α : OmegaOne) (hα : α ∈ E) : Node E where
  set := {α}
  nonempty := singleton_nonempty α
  isClosed := isClosed_singleton
  bddAbove := bddAbove_singleton
  subset_E := singleton_subset_iff.mpr hα

/-- Weak robustness: every node has a strict extension with arbitrarily large maximum. -/
private theorem exists_gt_max_ge (hE : IsStationary E) (c : Node E) (α : OmegaOne) :
    ∃ d : Node E, c < d ∧ α ≤ d.max := by
  obtain ⟨β, hβE, hgt⟩ :=
    not_bddAbove_iff.mp (not_bddAbove_of_stationary hE) (Max.max c.max α)
  refine ⟨c.extend β hβE ((le_max_left c.max α).trans_lt hgt),
    lt_extend c β hβE _, ?_⟩
  rw [extend_max]
  exact ((le_max_right c.max α).trans_lt hgt).le

end Node
end Tree

/-! ### Section 4: The Hausdorff tree topology on `Node E` -/

section TreeTopology

variable {E : Set OmegaOne}

/-- Basic open sets of the tree topology on `Node E`: down-cones `Iic t` and intervals `Ioc s t`. -/
private def TreeBasis (E : Set OmegaOne) : Set (Set (Node E)) :=
  {U | (∃ t : Node E, U = Iic t) ∨ (∃ s t : Node E, U = Ioc s t)}

private noncomputable instance instTopologicalSpaceNode : TopologicalSpace (Node E) :=
  TopologicalSpace.generateFrom (TreeBasis E)

private theorem isTopologicalBasis_treeBasis :
    IsTopologicalBasis (TreeBasis E) where
  exists_subset_inter := by
    rintro B₁ hB₁ B₂ hB₂ x ⟨hx1, hx2⟩
    rcases hB₁ with ⟨t₁, rfl⟩ | ⟨s₁, t₁, rfl⟩ <;> rcases hB₂ with ⟨t₂, rfl⟩ | ⟨s₂, t₂, rfl⟩
    · refine ⟨Iic x, Or.inl ⟨x, rfl⟩, mem_Iic.mpr le_rfl,
        fun y hy => ⟨(mem_Iic.mp hy).trans hx1, (mem_Iic.mp hy).trans hx2⟩⟩
    · refine ⟨Ioc s₂ x, Or.inr ⟨s₂, x, rfl⟩, ⟨hx2.1, le_rfl⟩,
        fun y hy => ⟨hy.2.trans hx1, ⟨hy.1, hy.2.trans hx2.2⟩⟩⟩
    · refine ⟨Ioc s₁ x, Or.inr ⟨s₁, x, rfl⟩, ⟨hx1.1, le_rfl⟩,
        fun y hy => ⟨⟨hy.1, hy.2.trans hx1.2⟩, hy.2.trans hx2⟩⟩
    · rcases Node.comparable_of_le hx1.1.le hx2.1.le with h12 | h21
      · refine ⟨Ioc s₂ x, Or.inr ⟨s₂, x, rfl⟩, ⟨hx2.1, le_rfl⟩,
          fun y hy => ⟨⟨h12.trans_lt hy.1, hy.2.trans hx1.2⟩, ⟨hy.1, hy.2.trans hx2.2⟩⟩⟩
      · refine ⟨Ioc s₁ x, Or.inr ⟨s₁, x, rfl⟩, ⟨hx1.1, le_rfl⟩,
          fun y hy => ⟨⟨hy.1, hy.2.trans hx1.2⟩, ⟨h21.trans_lt hy.1, hy.2.trans hx2.2⟩⟩⟩
  sUnion_eq := by
    ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    exact ⟨Iic x, Or.inl ⟨x, rfl⟩, mem_Iic.mpr le_rfl⟩
  eq_generateFrom := rfl

private theorem isOpen_Iic_node (t : Node E) : IsOpen (Iic t) :=
  isTopologicalBasis_treeBasis.isOpen (Or.inl ⟨t, rfl⟩)

private theorem isOpen_Ioc_node (s t : Node E) : IsOpen (Ioc s t) :=
  isTopologicalBasis_treeBasis.isOpen (Or.inr ⟨s, t, rfl⟩)

/-- A node `x` is a limit node if `x.max > ⊥` and `x.max` is a limit of elements of `x.set`
strictly below `x.max`. -/
private def IsLimitNode (x : Node E) : Prop :=
  x.max ≠ ⊥ ∧ ∀ β < x.max, ∃ α ∈ x.set, β < α ∧ α < x.max

/-- Hausdorffness at limit nodes: if every strict predecessor of a limit node `x` is `≤ y`,
then `x ≤ y`. -/
private theorem le_of_forall_lt_le_of_isLimitNode {x y : Node E} (hx : IsLimitNode x)
    (hpred : ∀ z < x, z ≤ y) : x ≤ y := by
  have hx_lt_sub : ∀ α ∈ x.set, α < x.max → α ∈ y.set := fun α hα hlt => by
    have hle := hpred (x.restrict α hα) (x.restrict_lt α hα hlt)
    exact Node.subset_of_le hle (show α ∈ x.set ∩ Iic α from ⟨hα, mem_Iic.mpr le_rfl⟩)
  have hmax_mem_y : x.max ∈ y.set := by
    refine y.isClosed.closure_subset (mem_closure_of_forall_exists_Ioc hx.1 fun β hβ => ?_)
    obtain ⟨α, hαx, hβα, hαlt⟩ := hx.2 β hβ
    exact ⟨α, hx_lt_sub α hαx hαlt, hβα, hαlt.le⟩
  change x.set = y.set ∩ Iic x.max
  ext α
  constructor
  · intro hαx
    refine ⟨?_, x.le_max hαx⟩
    rcases eq_or_lt_of_le (x.le_max hαx) with rfl | hlt
    · exact hmax_mem_y
    · exact hx_lt_sub α hαx hlt
  · rintro ⟨hαy, hαle⟩
    rcases eq_or_lt_of_le (mem_Iic.mp hαle) with rfl | hlt
    · exact x.max_mem
    · obtain ⟨γ, hγx, hαγ, hγlt⟩ := hx.2 α hlt
      have hle : x.restrict γ hγx ≤ y := hpred (x.restrict γ hγx) (x.restrict_lt γ hγx hγlt)
      have hmem : α ∈ (x.restrict γ hγx).set := by
        rw [hle, Node.restrict_max]
        exact ⟨hαy, mem_Iic.mpr hαγ.le⟩
      exact hmem.1

/-- Non-limit nodes are isolated: `{x}` belongs to `TreeBasis E`. -/
private theorem singleton_mem_treeBasis_of_not_isLimitNode {x : Node E} (hx : ¬IsLimitNode x) :
    ({x} : Set (Node E)) ∈ TreeBasis E := by
  by_cases hne : (x.set ∩ Iio x.max).Nonempty
  · have hmax_ne : x.max ≠ ⊥ := by
      obtain ⟨α, -, hαlt⟩ := hne
      exact ne_of_gt (bot_le.trans_lt hαlt)
    have hnot : ¬∀ β < x.max, ∃ α ∈ x.set, β < α ∧ α < x.max :=
      fun h => hx ⟨hmax_ne, h⟩
    push Not at hnot
    obtain ⟨β, hβlt, hβbound⟩ := hnot
    have heq : x.set ∩ Iio x.max = x.set ∩ Iic β := by
      ext α
      constructor
      · rintro ⟨hαx, hαlt⟩
        refine ⟨hαx, mem_Iic.mpr (le_of_not_gt fun hβα => ?_)⟩
        exact (hβbound α hαx hβα).not_gt (mem_Iio.mp hαlt)
      · rintro ⟨hαx, hαle⟩
        exact ⟨hαx, mem_Iio.mpr ((mem_Iic.mp hαle).trans_lt hβlt)⟩
    have hcl : IsClosed (x.set ∩ Iio x.max) := by
      rw [heq]; exact x.isClosed.inter isClosed_Iic
    have hbdd : BddAbove (x.set ∩ Iio x.max) := ⟨β, fun α h => by rw [heq] at h; exact h.2⟩
    let m : OmegaOne := sSup (x.set ∩ Iio x.max)
    have hm_mem : m ∈ x.set ∩ Iio x.max := hcl.csSup_mem hne hbdd
    let p : Node E := x.restrict m hm_mem.1
    have hpx : p < x := x.restrict_lt m hm_mem.1 hm_mem.2
    refine Or.inr ⟨p, x, ?_⟩
    ext y
    simp only [mem_singleton_iff, mem_Ioc]
    constructor
    · rintro rfl; exact ⟨hpx, le_rfl⟩
    · rintro ⟨hpy, hyx⟩
      by_contra hne'
      have hylt : y < x := lt_of_le_of_ne hyx hne'
      have hymax_mem : y.max ∈ x.set ∩ Iio x.max :=
        ⟨Node.subset_of_le hyx y.max_mem, Node.max_lt_max hylt⟩
      have hle_m : y.max ≤ m := le_csSup hbdd hymax_mem
      have hlt_m : m < y.max := by
        have := Node.max_lt_max hpy
        rwa [Node.restrict_max] at this
      exact hlt_m.not_ge hle_m
  · refine Or.inl ⟨x, ?_⟩
    ext y
    simp only [mem_singleton_iff, mem_Iic]
    constructor
    · rintro rfl; exact le_rfl
    · intro hyx
      by_contra hne'
      have hylt : y < x := lt_of_le_of_ne hyx hne'
      exact hne ⟨y.max, Node.subset_of_le hyx y.max_mem, Node.max_lt_max hylt⟩

/-- Any point outside `Iic t` has a basic open neighborhood disjoint from `Iic t`. -/
private theorem exists_basic_disjoint_Iic {x t : Node E} (h : ¬x ≤ t) :
    ∃ U ∈ TreeBasis E, x ∈ U ∧ Disjoint U (Iic t) := by
  by_cases hx : IsLimitNode x
  · have hpred : ¬∀ z < x, z ≤ t := fun hp => h (le_of_forall_lt_le_of_isLimitNode hx hp)
    push Not at hpred
    obtain ⟨z, hzx, hzt⟩ := hpred
    refine ⟨Ioc z x, Or.inr ⟨z, x, rfl⟩, ⟨hzx, le_rfl⟩, ?_⟩
    rw [disjoint_left]
    intro y hyU hyt
    exact hzt (hyU.1.le.trans hyt)
  · refine ⟨{x}, singleton_mem_treeBasis_of_not_isLimitNode hx, rfl, ?_⟩
    rw [disjoint_singleton_left]
    exact h

private theorem isClosed_Iic_node (t : Node E) : IsClosed (Iic t) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨U, hUB, hxU, hdisj⟩ := exists_basic_disjoint_Iic hx
  exact ⟨U, hdisj.subset_compl_right, isTopologicalBasis_treeBasis.isOpen hUB, hxU⟩

private theorem isClosed_Ioc_node (s t : Node E) : IsClosed (Ioc s t) := by
  by_cases hst : s ≤ t
  · have heq : Ioc s t = Iic t ∩ (Iic s)ᶜ := by
      ext x
      simp only [mem_Ioc, mem_inter_iff, mem_Iic, mem_compl_iff]
      constructor
      · rintro ⟨hsx, hxt⟩; exact ⟨hxt, hsx.not_ge⟩
      · rintro ⟨hxt, hns⟩
        rcases Node.comparable_of_le hst hxt with hle | hle
        · exact ⟨lt_of_le_of_ne hle (fun heq => hns heq.ge), hxt⟩
        · exact (hns hle).elim
    rw [heq]
    exact (isClosed_Iic_node t).inter (isOpen_Iic_node s).isClosed_compl
  · have hemp : Ioc s t = ∅ := by
      ext x; simp only [mem_Ioc, mem_empty_iff_false, iff_false, not_and]
      intro hsx hxt; exact hst (hsx.le.trans hxt)
    rw [hemp]; exact isClosed_empty

private theorem isClosed_of_mem_treeBasis {B : Set (Node E)} (hB : B ∈ TreeBasis E) :
    IsClosed B := by
  rcases hB with ⟨t, rfl⟩ | ⟨s, t, rfl⟩
  · exact isClosed_Iic_node t
  · exact isClosed_Ioc_node s t

private instance instT1SpaceNode : T1Space (Node E) where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    have hne : y ≠ x := hy
    by_cases hyx : y ≤ x
    · refine ⟨Iic y, ?_, isOpen_Iic_node y, mem_Iic.mpr le_rfl⟩
      intro z hzy hzx
      rw [mem_singleton_iff] at hzx
      subst hzx
      exact hne (le_antisymm hyx hzy)
    · obtain ⟨U, hUB, hyU, hdisj⟩ := exists_basic_disjoint_Iic hyx
      refine ⟨U, ?_, isTopologicalBasis_treeBasis.isOpen hUB, hyU⟩
      intro z hzU hzx
      rw [mem_singleton_iff] at hzx
      subst hzx
      exact disjoint_left.mp hdisj hzU (mem_Iic.mpr le_rfl)

private instance instRegularSpaceNode : RegularSpace (Node E) :=
  RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => by
    obtain ⟨B, hBB, hxB, hBs⟩ := isTopologicalBasis_treeBasis.mem_nhds_iff.mp hs
    exact ⟨B, (isTopologicalBasis_treeBasis.isOpen hBB).mem_nhds hxB,
      isClosed_of_mem_treeBasis hBB, hBs⟩

end TreeTopology

/-! ### Section 5: Closed discrete sets and antichains -/

section ClosedDiscrete

variable {E : Set OmegaOne}

/-- In a closed discrete subset `D` of `Node E`, every element has only finitely many strict
predecessors in `D`. -/
private theorem finite_pred_of_isClosed_isDiscrete {D : Set (Node E)}
    (hDc : IsClosed D) (hDd : IsDiscrete D) {d : Node E} :
    {x ∈ D | x < d}.Finite := by
  classical
  by_contra hinf
  let P : Set (Node E) := {x ∈ D | x < d}
  have hPinf : P.Infinite := hinf
  let M : Set OmegaOne := Node.max '' P
  have hMinj : InjOn Node.max P := fun x hx y hy hm =>
    Node.eq_of_le_of_le_of_max_eq hx.2.le hy.2.le hm
  have hMinf : M.Infinite := hPinf.image hMinj
  let rem : ℕ → Set OmegaOne := Nat.rec M fun _ prev =>
    if h : prev.Nonempty then prev \ {wellFounded_lt.min prev h} else ∅
  have hrem : ∀ n, (rem n).Infinite ∧ rem n ⊆ M := by
    intro n
    induction n with
    | zero => exact ⟨hMinf, Subset.rfl⟩
    | succ n ih =>
      have hne : (rem n).Nonempty := ih.1.nonempty
      have hrem_eq : rem (n + 1) = rem n \ {wellFounded_lt.min (rem n) hne} :=
        dite_eq_left hne
      rw [hrem_eq]
      exact ⟨ih.1.sdiff (finite_singleton _), sdiff_subset.trans ih.2⟩
  let α : ℕ → OmegaOne := fun n => wellFounded_lt.min (rem n) (hrem n).1.nonempty
  have hα_rem : ∀ n, α n ∈ rem n := fun n => wellFounded_lt.min_mem (rem n) (hrem n).1.nonempty
  have hα_M : ∀ n, α n ∈ M := fun n => (hrem n).2 (hα_rem n)
  have hα_lt : ∀ n, α n < α (n + 1) := by
    intro n
    have hne : (rem n).Nonempty := (hrem n).1.nonempty
    have hrem_eq : rem (n + 1) = rem n \ {wellFounded_lt.min (rem n) hne} :=
      dite_eq_left hne
    have hmem : α (n + 1) ∈ rem n \ {α n} := hrem_eq ▸ hα_rem (n + 1)
    have hnotlt : ¬α (n + 1) < α n := fun hlt =>
      wellFounded_lt.not_lt_min (rem n) hmem.1 hlt
    exact lt_of_le_of_ne (le_of_not_gt hnotlt) (Ne.symm hmem.2)
  have hα_mono : StrictMono α := strictMono_nat_of_lt_succ hα_lt
  have hx_ex : ∀ n, ∃ x ∈ P, x.max = α n := fun n => hα_M n
  choose x hxP hx_max using hx_ex
  have hα_d : ∀ n, α n ∈ d.set := fun n =>
    hx_max n ▸ Node.subset_of_le (hxP n).2.le (x n).max_mem
  have hbdd : BddAbove (range α) := ⟨d.max, by rintro _ ⟨n, rfl⟩; exact d.le_max (hα_d n)⟩
  let β : OmegaOne := ⨆ n, α n
  have hβ_mem : β ∈ d.set :=
    d.isClosed.mem_of_tendsto (tendsto_atTop_ciSup hα_mono.monotone hbdd)
      (Eventually.of_forall hα_d)
  let y : Node E := d.restrict β hβ_mem
  have hy_max : y.max = β := Node.restrict_max d β hβ_mem
  have hxy : ∀ n, x n < y := fun n => by
    refine Node.lt_of_le_of_le_of_max_lt (hxP n).2.le (Node.restrict_le d β hβ_mem) ?_
    rw [hx_max n, hy_max]
    exact (hα_lt n).trans_le (le_ciSup hbdd (n + 1))
  have hlim : ∀ U : Set (Node E), IsOpen U → y ∈ U → ∃ n, x n ∈ U := by
    intro U hUo hyU
    obtain ⟨B, hBB, hyB, hBU⟩ := isTopologicalBasis_treeBasis.exists_subset_of_mem_open hyU hUo
    rcases hBB with ⟨t, rfl⟩ | ⟨s, t, rfl⟩
    · exact ⟨0, hBU ((hxy 0).le.trans hyB)⟩
    · have hs_lt : s.max < β := hy_max ▸ Node.max_lt_max hyB.1
      have hnotle : ¬β ≤ s.max := hs_lt.not_ge
      have hex : ∃ n, s.max < α n := by
        by_contra hall
        push Not at hall
        exact hnotle (ciSup_le hall)
      obtain ⟨n, hn⟩ := hex
      have hsx : s < x n := by
        refine Node.lt_of_le_of_le_of_max_lt hyB.1.le (hxy n).le ?_
        rwa [hx_max n]
      exact ⟨n, hBU ⟨hsx, (hxy n).le.trans hyB.2⟩⟩
  have hyD : y ∈ D := by
    rw [← hDc.closure_eq, mem_closure_iff]
    intro U hUo hyU
    obtain ⟨n, hn⟩ := hlim U hUo hyU
    exact ⟨x n, hn, (hxP n).1⟩
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hDd
  have hopen : IsOpen ({(⟨y, hyD⟩ : D)} : Set D) := isOpen_discrete _
  rw [isOpen_induced_iff] at hopen
  obtain ⟨U, hUo, hUeq⟩ := hopen
  have hyU : y ∈ U := by
    have : (⟨y, hyD⟩ : D) ∈ ({(⟨y, hyD⟩ : D)} : Set D) := rfl
    rwa [← hUeq] at this
  obtain ⟨n, hnU⟩ := hlim U hUo hyU
  have hmem : (⟨x n, (hxP n).1⟩ : D) ∈ Subtype.val ⁻¹' U := hnU
  rw [hUeq, mem_singleton_iff] at hmem
  exact (hxy n).ne (congrArg Subtype.val hmem)

/-- Every antichain in `Node E` is closed and discrete. -/
private theorem isClosed_and_isDiscrete_of_antichain {A : Set (Node E)}
    (hA : ∀ x ∈ A, ∀ y ∈ A, x ≤ y → x = y) :
    IsClosed A ∧ IsDiscrete A := by
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    by_cases hbelow : ∃ a ∈ A, a ≤ x
    · obtain ⟨a, haA, hax⟩ := hbelow
      have hlt : a < x := lt_of_le_of_ne hax (fun heq => hx (heq ▸ haA))
      refine ⟨Ioc a x, ?_, isOpen_Ioc_node a x, ⟨hlt, le_rfl⟩⟩
      intro y hy hyA
      exact hy.1.ne (hA a haA y hyA hy.1.le)
    · push Not at hbelow
      refine ⟨Iic x, ?_, isOpen_Iic_node x, mem_Iic.mpr le_rfl⟩
      intro y hy hyA
      exact hbelow y hyA hy
  · rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨a, haA⟩
    rw [isOpen_induced_iff]
    refine ⟨Iic a, isOpen_Iic_node a, ?_⟩
    ext ⟨b, hbA⟩
    simp only [mem_preimage, mem_Iic, mem_singleton_iff, Subtype.mk.injEq]
    exact ⟨fun hba => hA b hbA a haA hba, fun h => h ▸ le_rfl⟩

/-- Any antichain inside a subspace `S ⊆ Node E` has cardinality at most `topExtent S`. -/
private theorem mk_le_topExtent_of_antichain_subspace {S : Set (Node E)} {A : Set S}
    (hA : ∀ x ∈ A, ∀ y ∈ A, x.val ≤ y.val → x = y) : #A ≤ topExtent S := by
  let A' : Set (Node E) := Subtype.val '' A
  have hA' : ∀ x ∈ A', ∀ y ∈ A', x ≤ y → x = y := by
    rintro _ ⟨x, hxA, rfl⟩ _ ⟨y, hyA, rfl⟩ hxy
    exact congrArg Subtype.val (hA x hxA y hyA hxy)
  obtain ⟨hA'c, hA'd⟩ := isClosed_and_isDiscrete_of_antichain hA'
  have hpre : (Subtype.val : S → Node E) ⁻¹' A' = A := preimage_image_eq A Subtype.val_injective
  have hAc : IsClosed A := hpre ▸ hA'c.preimage continuous_subtypeVal
  have hAd : IsDiscrete A := by
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hxA⟩
    have : DiscreteTopology A' := isDiscrete_iff_discreteTopology.mp hA'd
    have hopen : IsOpen ({(⟨x.val, ⟨x, hxA, rfl⟩⟩ : A')} : Set A') := isOpen_discrete _
    rw [isOpen_induced_iff] at hopen
    obtain ⟨U, hUo, hUeq⟩ := hopen
    rw [isOpen_induced_iff]
    refine ⟨Subtype.val ⁻¹' U, hUo.preimage continuous_subtypeVal, ?_⟩
    ext ⟨y, hyA⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq]
    have hiff : (⟨y.val, ⟨y, hyA, rfl⟩⟩ : A') ∈ Subtype.val ⁻¹' U ↔
        (⟨y.val, ⟨y, hyA, rfl⟩⟩ : A') = ⟨x.val, ⟨x, hxA, rfl⟩⟩ := by
      rw [hUeq, mem_singleton_iff]
    simpa only [Subtype.ext_iff, mem_preimage] using hiff
  exact mk_le_topExtent_of_isClosed_isDiscrete hAc hAd

end ClosedDiscrete

/-! ### Section 6: Baire property for cofinal upward-closed sets and `¬ IsDSpace (Node E)` -/

section NotDSpace

/-- Countable intersection of cofinal upward-closed subsets of `Node E` is nonempty
(for stationary `E`). -/
private theorem exists_mem_iInter_of_cofinal_upward {E : Set OmegaOne} (hE : IsStationary E)
    (O : ℕ → Set (Node E))
    (hup : ∀ n, ∀ x ∈ O n, ∀ y, x ≤ y → y ∈ O n)
    (hcof : ∀ n, ∀ x : Node E, ∃ y ∈ O n, x ≤ y)
    (t : Node E) : ∃ c : Node E, t ≤ c ∧ ∀ n, c ∈ O n := by
  classical
  have hF_ex : ∀ (n : ℕ) (c : Node E) (α : OmegaOne),
      ∃ d ∈ O n, c ≤ d ∧ α ≤ d.max := fun n c α => by
    obtain ⟨c', hcc', hα⟩ := Node.exists_gt_max_ge hE c α
    obtain ⟨d, hdO, hc'd⟩ := hcof n c'
    exact ⟨d, hdO, hcc'.le.trans hc'd, hα.trans (Node.max_le_max hc'd)⟩
  choose F hFO hFle hFmax using hF_ex
  let X : OmegaOne → Set (Node E) :=
    WellFoundedLT.fix fun ξ rec =>
      if h : ∃ η, ξ = Order.succ η then
        let η := h.choose
        have hlt : η < ξ := h.choose_spec ▸ Order.lt_succ η
        rec η hlt ∪ {d | ∃ n : ℕ, ∃ c ∈ rec η hlt, ∃ α ≤ η, d = F n c α}
      else if ξ = ⊥ then
        {t}
      else
        ⋃ η : Iio ξ, rec η.val η.property
  have hX_bot : X ⊥ = {t} := by
    dsimp only [X]
    rw [WellFoundedLT.fix_eq]
    have hnot : ¬∃ η : OmegaOne, (⊥ : OmegaOne) = Order.succ η := by
      rintro ⟨η, hη⟩; exact succ_ne_bot η hη.symm
    rw [dite_eq_right_iff.mpr fun h => (hnot h).elim, ite_eq_left rfl]
  have hX_succ : ∀ η : OmegaOne,
      X (Order.succ η) = X η ∪ {d | ∃ n : ℕ, ∃ c ∈ X η, ∃ α ≤ η, d = F n c α} := by
    intro η
    conv_lhs => dsimp only [X]; rw [WellFoundedLT.fix_eq]
    have hex : ∃ η', Order.succ η = Order.succ η' := ⟨η, rfl⟩
    rw [dite_eq_left hex]
    have hch : hex.choose = η := succ_injective hex.choose_spec.symm
    change X hex.choose ∪ {d | ∃ n : ℕ, ∃ c ∈ X hex.choose, ∃ α ≤ hex.choose, d = F n c α} = _
    rw [hch]
  have hX_lim : ∀ ξ : OmegaOne, IsLimitOrd ξ → X ξ = ⋃ η : Iio ξ, X η.val := by
    intro ξ hξ
    conv_lhs => dsimp only [X]; rw [WellFoundedLT.fix_eq]
    have hnot : ¬∃ η, ξ = Order.succ η := by
      rintro ⟨η, rfl⟩
      exact (hξ.2 η (Order.lt_succ η)).ne rfl
    rw [dite_eq_right_iff.mpr fun h => (hnot h).elim, ite_eq_right hξ.1]
  have hX_cnt : ∀ ξ : OmegaOne, (X ξ).Countable := by
    intro ξ
    refine WellFoundedLT.induction (motive := fun ξ => (X ξ).Countable) ξ fun ξ ih => ?_
    by_cases hsucc : ∃ η, ξ = Order.succ η
    · obtain ⟨η, rfl⟩ := hsucc
      rw [hX_succ]
      refine (ih η (Order.lt_succ η)).union ?_
      have : Countable (X η) := (ih η (Order.lt_succ η)).to_subtype
      have : Countable (Iic η) := (OmegaOne.countable_Iic η).to_subtype
      let g : ℕ × X η × Iic η → Node E := fun p => F p.1 p.2.1.val p.2.2.val
      refine (countable_range g).mono ?_
      rintro d ⟨n, c, hc, α, hα, rfl⟩
      exact ⟨(n, ⟨c, hc⟩, ⟨α, hα⟩), rfl⟩
    · by_cases hbot : ξ = ⊥
      · subst hbot; rw [hX_bot]; exact countable_singleton t
      · have hlim : IsLimitOrd ξ := ⟨hbot, fun η hη =>
          lt_of_le_of_ne (Order.succ_le_of_lt hη) (fun h => hsucc ⟨η, h.symm⟩)⟩
        rw [hX_lim ξ hlim]
        have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
        exact countable_iUnion fun η => ih η.val η.property
  have hX_mono : Monotone X := by
    intro a b hab
    refine WellFoundedLT.induction b (motive := fun b => a ≤ b → X a ⊆ X b) (fun b ih hab => ?_) hab
    rcases eq_or_lt_of_le hab with rfl | hlt
    · exact Subset.rfl
    · by_cases hsucc : ∃ η, b = Order.succ η
      · obtain ⟨η, rfl⟩ := hsucc
        have haη : a ≤ η := Order.le_of_lt_succ hlt
        rw [hX_succ]
        exact (ih η (Order.lt_succ η) haη).trans subset_union_left
      · have hbot : b ≠ ⊥ := ne_of_gt (bot_le.trans_lt hlt)
        have hlim : IsLimitOrd b := ⟨hbot, fun η hη =>
          lt_of_le_of_ne (Order.succ_le_of_lt hη) (fun h => hsucc ⟨η, h.symm⟩)⟩
        rw [hX_lim b hlim]
        exact subset_iUnion_of_subset ⟨a, hlt⟩ Subset.rfl
  let C : Set OmegaOne := {γ : OmegaOne | IsLimitOrd γ ∧ ∀ η < γ, ∀ c ∈ X η, c.max < γ}
  have hC_club : IsClub C := by
    refine ⟨?_, ?_⟩
    · rw [← closure_subset_iff_isClosed]
      intro γ hγcl
      by_contra hnot
      obtain ⟨hγne, hbet⟩ := exists_between_of_mem_closure_not_mem hγcl hnot
      refine hnot ⟨⟨hγne, fun η hη => ?_⟩, fun η hη c hc => ?_⟩
      · obtain ⟨μ, hμC, hημ, hμγ⟩ := hbet η hη
        exact (hμC.1.2 η hημ).trans hμγ
      · obtain ⟨μ, hμC, hημ, hμγ⟩ := hbet η hη
        exact (hμC.2 η hημ c hc).trans hμγ
    · rw [not_bddAbove_iff]
      intro α₀
      let step : OmegaOne → OmegaOne := fun α =>
        Order.succ (max α (sSup (Node.max '' X α)))
      have hstep_gt : ∀ α, α < step α := fun α =>
        (le_max_left _ _).trans_lt (Order.lt_succ _)
      have hstep_max : ∀ α, ∀ c ∈ X α, c.max < step α := fun α c hc => by
        have hbdd : BddAbove (Node.max '' X α) :=
          OmegaOne.bddAbove_of_countable ((hX_cnt α).image Node.max)
        exact ((le_csSup hbdd ⟨c, hc, rfl⟩).trans (le_max_right _ _)).trans_lt (Order.lt_succ _)
      let β : ℕ → OmegaOne := Nat.rec (Order.succ α₀) fun _ prev => step prev
      have hβ_lt : ∀ k, β k < β (k + 1) := fun k => hstep_gt (β k)
      have hβ_mono : StrictMono β := strictMono_nat_of_lt_succ hβ_lt
      have hbdd : BddAbove (range β) := OmegaOne.bddAbove_of_countable (countable_range β)
      let γ : OmegaOne := ⨆ k, β k
      have hα₀_lt : α₀ < γ := (Order.lt_succ α₀).trans_le (le_ciSup hbdd 0)
      have hγ_lim : IsLimitOrd γ := by
        refine ⟨ne_of_gt (bot_le.trans_lt hα₀_lt), fun η hη => ?_⟩
        obtain ⟨k, hk⟩ := (lt_ciSup_iff hbdd).mp hη
        exact ((Order.succ_le_of_lt hk).trans_lt (hβ_lt k)).trans_le (le_ciSup hbdd (k + 1))
      refine ⟨γ, ⟨hγ_lim, fun η hη c hc => ?_⟩, hα₀_lt⟩
      obtain ⟨k, hk⟩ := (lt_ciSup_iff hbdd).mp hη
      have hcβ : c ∈ X (β k) := hX_mono hk.le hc
      exact (hstep_max (β k) c hcβ).trans_le (le_ciSup hbdd (k + 1))
  obtain ⟨γ, hγC, hγE⟩ := hE C hC_club
  obtain ⟨α, hα_lt, _, hα_sup⟩ := exists_cofinal_seq_of_isLimitOrd hγC.1
  let pairSeq : ℕ → Node E × OmegaOne :=
    Nat.rec (t, ⊥) fun k prev =>
      let μ := max prev.2 (α k)
      (F k prev.1 (α k), Order.succ μ)
  let tn : ℕ → Node E := fun k => (pairSeq k).1
  let ηn : ℕ → OmegaOne := fun k => (pairSeq k).2
  have hinv : ∀ k, tn k ∈ X (ηn k) ∧ ηn k < γ := by
    intro k
    induction k with
    | zero =>
      refine ⟨?_, bot_lt_iff_ne_bot.mpr hγC.1.1⟩
      change t ∈ X ⊥
      rw [hX_bot]; rfl
    | succ k ih =>
      let μ := max (ηn k) (α k)
      have hμlt : μ < γ := max_lt ih.2 (hα_lt k)
      have htn_mem : tn k ∈ X μ := hX_mono (le_max_left _ _) ih.1
      refine ⟨?_, hγC.1.2 μ hμlt⟩
      change F k (tn k) (α k) ∈ X (Order.succ μ)
      rw [hX_succ]
      exact Or.inr ⟨k, tn k, htn_mem, α k, le_max_right _ _, rfl⟩
  have htn_le : ∀ k, tn k ≤ tn (k + 1) := fun k => hFle k (tn k) (α k)
  have htn_mono : Monotone tn := monotone_nat_of_le_succ htn_le
  have htn_O : ∀ k, tn (k + 1) ∈ O k := fun k => hFO k (tn k) (α k)
  have htn_max_lt : ∀ k, (tn k).max < γ := fun k => hγC.2 (ηn k) (hinv k).2 (tn k) (hinv k).1
  have htn_max_ge : ∀ k, α k ≤ (tn (k + 1)).max := fun k => hFmax k (tn k) (α k)
  let cset : Set OmegaOne := insert γ (⋃ k, (tn k).set)
  have hcset_inter : ∀ k, cset ∩ Iic (tn k).max = (tn k).set := by
    intro k
    ext x
    simp only [cset, mem_inter_iff, mem_insert_iff, mem_iUnion, mem_Iic]
    constructor
    · rintro ⟨rfl | ⟨j, hxj⟩, hxk⟩
      · exact ((htn_max_lt k).not_ge hxk).elim
      · rcases le_total j k with hjk | hkj
        · exact Node.subset_of_le (htn_mono hjk) hxj
        · have hle : tn k ≤ tn j := htn_mono hkj
          rw [hle]
          exact ⟨hxj, hxk⟩
    · intro hxk
      exact ⟨Or.inr ⟨k, hxk⟩, (tn k).le_max hxk⟩
  have hcset_bdd : ∀ x ∈ cset, x ≤ γ := by
    rintro x (rfl | ⟨_, ⟨k, rfl⟩, hxk⟩)
    · exact le_rfl
    · exact ((tn k).le_max hxk).trans (htn_max_lt k).le
  have hcset_closed : IsClosed cset := by
    rw [← closure_subset_iff_isClosed]
    intro x hxcl
    have hxle : x ≤ γ := mem_Iic.mp ((isClosed_Iic (a := γ)).closure_subset
      (closure_mono (show cset ⊆ Iic γ from hcset_bdd) hxcl))
    rcases eq_or_lt_of_le hxle with rfl | hxlt
    · exact mem_insert _ _
    · have hex : ∃ k, x < α k := by
        by_contra hall
        push Not at hall
        have hle : γ ≤ x := hα_sup ▸ ciSup_le hall
        exact hxlt.not_ge hle
      obtain ⟨k, hk⟩ := hex
      have hx_le_tn : x ≤ (tn (k + 1)).max := hk.le.trans (htn_max_ge k)
      have hxcl_inter : x ∈ closure (cset ∩ Iic (tn (k + 1)).max) := by
        rw [mem_closure_iff] at hxcl ⊢
        intro U hUo hxU
        obtain ⟨y, ⟨hyU, hyIic⟩, hyc⟩ :=
          hxcl (U ∩ Iic (tn (k + 1)).max) (hUo.inter (OmegaOne.isOpen_Iic _)) ⟨hxU, hx_le_tn⟩
        exact ⟨y, hyU, hyc, hyIic⟩
      rw [hcset_inter (k + 1), (tn (k + 1)).isClosed.closure_eq] at hxcl_inter
      exact Or.inr (mem_iUnion.mpr ⟨k + 1, hxcl_inter⟩)
  let c : Node E :=
    { set := cset
      nonempty := ⟨γ, mem_insert _ _⟩
      isClosed := hcset_closed
      bddAbove := ⟨γ, hcset_bdd⟩
      subset_E := by
        rintro x (rfl | ⟨_, ⟨k, rfl⟩, hxk⟩)
        · exact hγE
        · exact (tn k).subset_E hxk }
  have htn_le_c : ∀ k, tn k ≤ c := fun k => (hcset_inter k).symm
  refine ⟨c, htn_le_c 0, fun n => hup n (tn (n + 1)) (htn_O n) c (htn_le_c (n + 1))⟩

/-- `Node E` is not a D-space when `E` is stationary. -/
private theorem not_isDSpace_node {E : Set OmegaOne} (hE : IsStationary E) :
    ¬IsDSpace (Node E) := by
  classical
  intro hD
  obtain ⟨D, hDc, hDd, hDcov⟩ :=
    hD (fun x => Iic x) (fun x => ⟨mem_Iic.mpr le_rfl, isOpen_Iic_node x⟩)
  have hDcof : ∀ x : Node E, ∃ d ∈ D, x ≤ d := fun x => by
    have hx : x ∈ ⋃ d ∈ D, Iic d := by rw [hDcov]; trivial
    simpa only [mem_iUnion, mem_Iic, exists_prop] using hx
  let predD (d : Node E) : Set (Node E) := {x ∈ D | x < d}
  have hpred_fin : ∀ d : Node E, (predD d).Finite := fun _ =>
    finite_pred_of_isClosed_isDiscrete hDc hDd
  let A : ℕ → Set (Node E) := fun n => {d ∈ D | (predD d).ncard = n}
  have hA_anti : ∀ n, ∀ a ∈ A n, ∀ b ∈ A n, a ≤ b → a = b := by
    intro n a ha b hb hab
    by_contra hne
    have hlt : a < b := lt_of_le_of_ne hab hne
    have hss : predD a ⊂ predD b := by
      refine ⟨fun x hx => ⟨hx.1, hx.2.trans hlt⟩, ?_⟩
      intro hsub
      exact (hsub ⟨ha.1, hlt⟩).2.ne rfl
    have hcard_lt : (predD a).ncard < (predD b).ncard :=
      Set.ncard_lt_ncard hss (hpred_fin b)
    rw [ha.2, hb.2] at hcard_lt
    exact lt_irrefl n hcard_lt
  let O : ℕ → Set (Node E) := fun n =>
    {x : Node E | (∃ a ∈ A n, a < x) ∨ (∀ a ∈ A n, ¬x ≤ a ∧ ¬a ≤ x)}
  have hO_up : ∀ n, ∀ x ∈ O n, ∀ y, x ≤ y → y ∈ O n := by
    intro n x hx y hxy
    rcases hx with ⟨a, ha, hax⟩ | hinc
    · exact Or.inl ⟨a, ha, hax.trans_le hxy⟩
    · by_cases hex : ∃ a ∈ A n, a ≤ y
      · obtain ⟨a, ha, hay⟩ := hex
        refine Or.inl ⟨a, ha, lt_of_le_of_ne hay ?_⟩
        rintro rfl
        exact (hinc a ha).1 hxy
      · push Not at hex
        refine Or.inr fun a ha => ⟨fun hya => (hinc a ha).1 (hxy.trans hya), hex a ha⟩
  have hO_cof : ∀ n, ∀ x : Node E, ∃ y ∈ O n, x ≤ y := by
    intro n x
    by_cases hle : ∃ a ∈ A n, x ≤ a
    · obtain ⟨a, ha, hxa⟩ := hle
      obtain ⟨y, hay, -⟩ := Node.exists_gt_max_ge hE a ⊥
      exact ⟨y, Or.inl ⟨a, ha, hay⟩, hxa.trans hay.le⟩
    · push Not at hle
      by_cases hge : ∃ a ∈ A n, a ≤ x
      · obtain ⟨a, ha, hax⟩ := hge
        obtain ⟨y, hxy, -⟩ := Node.exists_gt_max_ge hE x ⊥
        exact ⟨y, Or.inl ⟨a, ha, hax.trans_lt hxy⟩, hxy.le⟩
      · push Not at hge
        exact ⟨x, Or.inr fun a ha => ⟨hle a ha, hge a ha⟩, le_rfl⟩
  obtain ⟨α₀, hα₀E, -⟩ := not_bddAbove_iff.mp (not_bddAbove_of_stationary hE) ⊥
  obtain ⟨x, -, hxO⟩ :=
    exists_mem_iInter_of_cofinal_upward hE O hO_up hO_cof (Node.singleton α₀ hα₀E)
  obtain ⟨d, hdD, hxd⟩ := hDcof x
  let m : ℕ := (predD d).ncard
  have hdAm : d ∈ A m := ⟨hdD, rfl⟩
  have hdOm : d ∈ O m := hO_up m x (hxO m) d hxd
  rcases hdOm with ⟨a, haAm, had⟩ | hinc
  · exact had.ne (hA_anti m a haAm d hdAm had.le)
  · exact (hinc d hdAm).1 le_rfl

end NotDSpace

/-! ### Section 7: Hereditary equality `topLindelofDegree S = topExtent S` -/

section HereditaryEquality

variable {E : Set OmegaOne}

private theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change Cardinal.mk (ω₁ : Ordinal.{0}).ToType = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- For subspaces of cardinality strictly greater than `ℵ₁`, the `max`-fibres are `ℵ₁` antichains
whose cardinalities must have supremum at least `#S`. -/
private theorem mk_le_topExtent_of_aleph1_lt {S : Set (Node E)} (hS : ℵ₁ < #S) :
    #S ≤ topExtent S := by
  let fibre (γ : OmegaOne) : Set S := {x : S | x.val.max = γ}
  have hfib_le : ∀ γ : OmegaOne, #(fibre γ) ≤ topExtent S := fun γ =>
    mk_le_topExtent_of_antichain_subspace fun x hx y hy hxy =>
      Subtype.ext (Node.eq_of_le_and_max_eq hxy (hx.trans hy.symm))
  let φ : S → Σ γ : OmegaOne, fibre γ := fun x => ⟨x.val.max, ⟨x, rfl⟩⟩
  have hφ : Injective φ := fun x y hxy => by
    have h1 : x.val.max = y.val.max := congrArg Sigma.fst hxy
    have h2 : (⟨x, rfl⟩ : fibre x.val.max).val = (⟨y, rfl⟩ : fibre y.val.max).val := by
      have := congrArg (fun p : Σ γ : OmegaOne, fibre γ => p.2.val) hxy
      exact this
    exact h2
  have hsum : #S ≤ Cardinal.sum (fun γ : OmegaOne => #(fibre γ)) := by
    rw [← Cardinal.mk_sigma]
    exact Cardinal.mk_le_of_injective hφ
  have hmul : Cardinal.sum (fun γ : OmegaOne => #(fibre γ)) ≤ ℵ₁ * topExtent S := by
    calc Cardinal.sum (fun γ : OmegaOne => #(fibre γ))
        ≤ Cardinal.sum (fun _ : OmegaOne => topExtent S) := Cardinal.sum_le_sum _ _ hfib_le
      _ = #OmegaOne * topExtent S := by simp only [Cardinal.sum_const, Cardinal.lift_eq_id, id_eq]
      _ = ℵ₁ * topExtent S := by rw [mk_omegaOne]
  have hle_mul : #S ≤ ℵ₁ * topExtent S := hsum.trans hmul
  by_contra hlt
  have hext_lt : topExtent S < #S := lt_of_not_ge hlt
  have hprod_lt : ℵ₁ * topExtent S < #S := by
    by_cases hle1 : topExtent S ≤ ℵ₁
    · calc ℵ₁ * topExtent S ≤ ℵ₁ * ℵ₁ := mul_le_mul_right hle1 ℵ₁
        _ = ℵ₁ := Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
        _ < #S := hS
    · have hinf : ℵ₀ ≤ topExtent S :=
        Cardinal.aleph0_lt_aleph_one.le.trans (le_of_not_ge hle1)
      rw [Cardinal.mul_eq_max Cardinal.aleph0_lt_aleph_one.le hinf]
      exact max_lt hS hext_lt
  exact hprod_lt.not_ge hle_mul

/-- The set of maxima of strict `S`-predecessors of `x : S`, as a subset of `ω₁`. -/
private def predSet {S : Set (Node E)} (x : S) : Set OmegaOne :=
  {α : OmegaOne | ∃ y : S, y.val < x.val ∧ y.val.max = α}

private theorem predSet_subset_Iio {S : Set (Node E)} (x : S) :
    predSet x ⊆ Iio x.val.max := by
  rintro α ⟨y, hyx, rfl⟩
  exact Node.max_lt_max hyx

private theorem type_Iio_omegaOne (a : OmegaOne) :
    Ordinal.type ((· < ·) : Iio a → Iio a → Prop) = OmegaOne.toOrd a := by
  let e : ((· < ·) : Iio a → Iio a → Prop) ≃r
      ((· < ·) : Iio (OmegaOne.toOrd a) → Iio (OmegaOne.toOrd a) → Prop) :=
    { toFun := fun x => ⟨OmegaOne.toOrd x.val, OmegaOne.toOrd_lt_toOrd.mpr x.property⟩
      invFun := fun o => ⟨OmegaOne.mk ⟨o.val, o.property.trans (OmegaOne.toOrd_lt_omega_one a)⟩,
        mem_Iio.mpr (by rw [← OmegaOne.toOrd_lt_toOrd, OmegaOne.toOrd_mk]; exact o.property)⟩
      left_inv := fun x => Subtype.ext (OmegaOne.mk_toOrd x.val)
      right_inv := fun o => Subtype.ext (OmegaOne.toOrd_mk _)
      map_rel_iff' := fun {_ _} => OmegaOne.toOrd_lt_toOrd }
  rw [← Ordinal.lift_inj.{1, 0}, e.ordinal_lift_type_eq, Ordinal.lift_id'.{0, 1},
    Ordinal.type_lt_Iio]

private theorem type_predSet_le_toOrd {S : Set (Node E)} (x : S) :
    Ordinal.type ((· < ·) : predSet x → predSet x → Prop) ≤ OmegaOne.toOrd x.val.max := by
  let emb : ((· < ·) : predSet x → predSet x → Prop) ↪r
      ((· < ·) : Iio x.val.max → Iio x.val.max → Prop) :=
    { toFun := fun α => ⟨α.val, predSet_subset_Iio x α.property⟩
      inj' := fun _ _ h => Subtype.ext (Subtype.mk.inj h)
      map_rel_iff' := Iff.rfl }
  exact (RelEmbedding.ordinal_type_le emb).trans_eq (type_Iio_omegaOne x.val.max)

/-- The `S`-height of `x : S`, as an element of `ω₁`. -/
private noncomputable def heightS {S : Set (Node E)} (x : S) : OmegaOne :=
  OmegaOne.mk ⟨Ordinal.type ((· < ·) : predSet x → predSet x → Prop),
    (type_predSet_le_toOrd x).trans_lt (OmegaOne.toOrd_lt_omega_one x.val.max)⟩

private theorem toOrd_heightS {S : Set (Node E)} (x : S) :
    OmegaOne.toOrd (heightS x) = Ordinal.type ((· < ·) : predSet x → predSet x → Prop) :=
  OmegaOne.toOrd_mk _

private theorem heightS_le_max {S : Set (Node E)} (x : S) : heightS x ≤ x.val.max := by
  rw [← OmegaOne.toOrd_le_toOrd, toOrd_heightS]
  exact type_predSet_le_toOrd x

private theorem predSet_eq_Iio_of_lt {S : Set (Node E)} {y x : S} (hyx : y.val < x.val) :
    predSet y = {α ∈ predSet x | α < y.val.max} := by
  ext α
  constructor
  · rintro ⟨z, hzy, rfl⟩
    exact ⟨⟨z, hzy.trans hyx, rfl⟩, Node.max_lt_max hzy⟩
  · rintro ⟨⟨z, hzx, rfl⟩, hlt⟩
    exact ⟨z, Node.lt_of_le_of_le_of_max_lt hzx.le hyx.le hlt, rfl⟩

private theorem toOrd_heightS_eq_typein {S : Set (Node E)} {y x : S} (hyx : y.val < x.val) :
    OmegaOne.toOrd (heightS y) =
      Ordinal.typein ((· < ·) : predSet x → predSet x → Prop)
        ⟨y.val.max, (show y.val.max ∈ predSet x from ⟨y, hyx, rfl⟩)⟩ := by
  rw [toOrd_heightS, ← Ordinal.type_Iio_lt]
  let top : predSet x := ⟨y.val.max, show y.val.max ∈ predSet x from ⟨y, hyx, rfl⟩⟩
  let e : ((· < ·) : predSet y → predSet y → Prop) ≃r
      ((· < ·) : Iio top → Iio top → Prop) :=
    { toFun := fun α =>
        have h : α.val ∈ predSet x ∧ α.val < y.val.max :=
          (Set.ext_iff.mp (predSet_eq_Iio_of_lt hyx) α.val).mp α.property
        ⟨⟨α.val, h.1⟩, h.2⟩
      invFun := fun a =>
        ⟨a.val.val,
          (Set.ext_iff.mp (predSet_eq_Iio_of_lt hyx) a.val.val).mpr ⟨a.val.property, a.property⟩⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_rel_iff' := Iff.rfl }
  exact Ordinal.type_eq.mpr ⟨e⟩

private theorem heightS_strictMono {S : Set (Node E)} {y x : S} (hyx : y.val < x.val) :
    heightS y < heightS x := by
  rw [← OmegaOne.toOrd_lt_toOrd, toOrd_heightS_eq_typein hyx, toOrd_heightS]
  exact Ordinal.typein_lt_type _ _

private theorem exists_pred_heightS {S : Set (Node E)} {x : S} {η : OmegaOne}
    (hη : η < heightS x) : ∃ y : S, y.val < x.val ∧ heightS y = η := by
  have hlt : OmegaOne.toOrd η < Ordinal.type ((· < ·) : predSet x → predSet x → Prop) := by
    rw [← toOrd_heightS]; exact OmegaOne.toOrd_lt_toOrd.mpr hη
  let a : predSet x := Ordinal.enum ((· < ·) : predSet x → predSet x → Prop) ⟨OmegaOne.toOrd η, hlt⟩
  obtain ⟨y, hyx, hy_max⟩ := a.property
  refine ⟨y, hyx, OmegaOne.toOrd_injective ?_⟩
  rw [toOrd_heightS_eq_typein hyx]
  have ha_eq : (⟨y.val.max, show y.val.max ∈ predSet x from ⟨y, hyx, rfl⟩⟩ : predSet x) = a :=
    Subtype.ext hy_max
  rw [ha_eq]
  exact Ordinal.typein_enum _ _

/-- The `ξ`-th level of `S`. -/
private def levelS (S : Set (Node E)) (ξ : OmegaOne) : Set S :=
  {x : S | heightS x = ξ}

private theorem levelS_antichain (S : Set (Node E)) (ξ : OmegaOne) :
    ∀ x ∈ levelS S ξ, ∀ y ∈ levelS S ξ, x.val ≤ y.val → x = y := by
  intro x hx y hy hxy
  by_contra hne
  have hlt : x.val < y.val := lt_of_le_of_ne hxy (fun heq => hne (Subtype.ext heq))
  have h := heightS_strictMono hlt
  rw [hx, hy] at h
  exact lt_irrefl ξ h

/-- Using co-stationarity of `E`, every uncountable subspace `S ⊆ Node E` has an uncountable
level. -/
private theorem exists_uncountable_levelS {S : Set (Node E)} (hEc : IsStationary Eᶜ)
    (hSunc : ℵ₀ < #S) : ∃ ξ : OmegaOne, ¬(levelS S ξ).Countable := by
  by_contra hall
  push Not at hall
  have hS_not_cnt : ¬(univ : Set S).Countable := by
    rw [Set.countable_univ_iff, ← Cardinal.mk_le_aleph0_iff]
    exact hSunc.not_ge
  have hne_level : ∀ ξ : OmegaOne, (levelS S ξ).Nonempty := by
    intro ξ
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hlt_all : ∀ x : S, heightS x < ξ := by
      intro x
      by_contra hge
      rcases eq_or_lt_of_le (le_of_not_gt hge) with heq | hlt
      · have : x ∈ levelS S ξ := heq.symm
        rw [hemp] at this; exact this
      · obtain ⟨y, -, hy⟩ := exists_pred_heightS hlt
        have : y ∈ levelS S ξ := hy
        rw [hemp] at this; exact this
    have huniv : (univ : Set S) = ⋃ η : Iio ξ, levelS S η.val := by
      ext x
      simp only [mem_univ, mem_iUnion, true_iff]
      exact ⟨⟨heightS x, hlt_all x⟩, rfl⟩
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    exact hS_not_cnt (huniv ▸ countable_iUnion fun η => hall η.val)
  let C : Set OmegaOne :=
    {γ : OmegaOne | IsLimitOrd γ ∧ ∀ ξ < γ, ∀ x ∈ levelS S ξ, x.val.max < γ}
  have hC_club : IsClub C := by
    refine ⟨?_, ?_⟩
    · rw [← closure_subset_iff_isClosed]
      intro γ hγcl
      by_contra hnot
      obtain ⟨hγne, hbet⟩ := exists_between_of_mem_closure_not_mem hγcl hnot
      refine hnot ⟨⟨hγne, fun η hη => ?_⟩, fun ξ hξ x hx => ?_⟩
      · obtain ⟨μ, hμC, hημ, hμγ⟩ := hbet η hη
        exact (hμC.1.2 η hημ).trans hμγ
      · obtain ⟨μ, hμC, hξμ, hμγ⟩ := hbet ξ hξ
        exact (hμC.2 ξ hξμ x hx).trans hμγ
    · rw [not_bddAbove_iff]
      intro α₀
      let below (α : OmegaOne) : Set S := ⋃ ξ : Iio α, levelS S ξ.val
      have hbelow_cnt : ∀ α, (below α).Countable := fun α => by
        have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact countable_iUnion fun ξ => hall ξ.val
      let step (α : OmegaOne) : OmegaOne :=
        Order.succ (max α (sSup ((fun x : S => x.val.max) '' below α)))
      have hstep_gt : ∀ α, α < step α := fun α =>
        (le_max_left _ _).trans_lt (Order.lt_succ _)
      have hstep_max : ∀ α, ∀ ξ < α, ∀ x ∈ levelS S ξ, x.val.max < step α := fun α ξ hξ x hx => by
        have hbdd : BddAbove ((fun x : S => x.val.max) '' below α) :=
          OmegaOne.bddAbove_of_countable ((hbelow_cnt α).image _)
        have hxmem : x ∈ below α := mem_iUnion.mpr ⟨⟨ξ, hξ⟩, hx⟩
        exact ((le_csSup hbdd ⟨x, hxmem, rfl⟩).trans (le_max_right _ _)).trans_lt (Order.lt_succ _)
      let β : ℕ → OmegaOne := Nat.rec (Order.succ α₀) fun _ prev => step prev
      have hβ_lt : ∀ k, β k < β (k + 1) := fun k => hstep_gt (β k)
      have hbdd : BddAbove (range β) := OmegaOne.bddAbove_of_countable (countable_range β)
      let γ : OmegaOne := ⨆ k, β k
      have hα₀_lt : α₀ < γ := (Order.lt_succ α₀).trans_le (le_ciSup hbdd 0)
      have hγ_lim : IsLimitOrd γ := by
        refine ⟨ne_of_gt (bot_le.trans_lt hα₀_lt), fun η hη => ?_⟩
        obtain ⟨k, hk⟩ := (lt_ciSup_iff hbdd).mp hη
        exact ((Order.succ_le_of_lt hk).trans_lt (hβ_lt k)).trans_le (le_ciSup hbdd (k + 1))
      refine ⟨γ, ⟨hγ_lim, fun ξ hξ x hx => ?_⟩, hα₀_lt⟩
      obtain ⟨k, hk⟩ := (lt_ciSup_iff hbdd).mp hξ
      exact (hstep_max (β k) ξ hk x hx).trans_le (le_ciSup hbdd (k + 1))
  obtain ⟨γ, hγC, hγEc⟩ := hEc C hC_club
  obtain ⟨c, hc⟩ := hne_level γ
  have hγ_mem_c : γ ∈ c.val.set := by
    refine c.val.isClosed.closure_subset (mem_closure_of_forall_exists_Ioc hγC.1.1 fun α hα => ?_)
    have hsucc_lt : Order.succ α < heightS c := hc.symm ▸ hγC.1.2 α hα
    obtain ⟨y, hyc, hyh⟩ := exists_pred_heightS hsucc_lt
    refine ⟨y.val.max, Node.subset_of_le hyc.le y.val.max_mem, ?_, ?_⟩
    · exact (Order.lt_succ α).trans_le (hyh ▸ heightS_le_max y)
    · exact (hγC.2 (Order.succ α) (hγC.1.2 α hα) y hyh).le
  exact hγEc (c.val.subset_E hγ_mem_c)

/-- Every subspace `S` of `Node E` satisfies `topLindelofDegree S = topExtent S`
(when `E` is co-stationary). -/
private theorem topLindelofDegree_eq_topExtent_subspace (hEc : IsStationary Eᶜ)
    (S : Set (Node E)) : topLindelofDegree S = topExtent S := by
  refine topLindelofDegree_eq_topExtent_of_uncountable_step fun hSunc => ?_
  by_cases hbig : ℵ₁ < #S
  · exact mk_le_topExtent_of_aleph1_lt hbig
  · have hS_eq : #S = ℵ₁ := by
      refine le_antisymm (le_of_not_gt hbig) ?_
      exact Cardinal.aleph_one_le_iff.mpr hSunc
    obtain ⟨ξ, hξunc⟩ := exists_uncountable_levelS hEc hSunc
    have hlevel_ge : ℵ₁ ≤ #(levelS S ξ) := by
      rw [Cardinal.aleph_one_le_iff, Cardinal.aleph0_lt_mk_iff, not_countable_iff.symm]
      exact fun h => hξunc (Set.countable_coe_iff.mp h)
    exact hS_eq.le.trans (hlevel_ge.trans
      (mk_le_topExtent_of_antichain_subspace (levelS_antichain S ξ)))

end HereditaryEquality

/-! ### Section 8: Main theorem -/

/-- Verified disproof of **TBE-OP-2659**: there exists a regular `T₁` space `X` (Nyikos's
stationary-set tree `T(E)` for a bistationary `E ⊆ ω₁`) satisfying
`topLindelofDegree Y = topExtent Y` for every subspace `Y ⊆ X` that is not a D-space. -/
public theorem disproved : ¬EisworthEqualLindelofExtentHereditaryIsDSpace := by
  intro h
  obtain ⟨E, hE, hEc⟩ := exists_bistationary
  exact not_isDSpace_node hE
    (h (Node E) inferInstance inferInstance (topLindelofDegree_eq_topExtent_subspace hEc))

end TopologyByExample.OpenProblems.Solutions.TbeOp2659

end _Consolidated_005

-- Source: TbeOp2661.lean
section _Consolidated_006

/-!
# TBE-OP-2661: iterated de Groot duals are eventually periodic

We prove `GeneralAndOrdered.LawsonMisloveIteratedDualTopologyStabilizes`: for every topology `t`,
`dualTopology^[4] t = dualTopology^[2] t`, where the dual topology `tᵈ` has the compact saturated
sets of `t` as a closed subbase. The `T₀` hypothesis of the problem is not needed. This is a
theorem of Kovár (2001; journal version 2003).

## Proof

Write `𝒦(t)` for the family of compact saturated sets of `t` (`compactSaturated t`).

* A set is saturated exactly when it is closed under generalization, and `x ⤳ y` holds in `tᵈ`
  iff `y ⤳ x` holds in `t` (`specializes_dual_iff`). Hence `t` and `tᵈᵈ` have the same saturated
  sets, and every closure of a point in `t` is compact and saturated in `tᵈ`.
* (Burdick) If `C` is compact in `t` and `P ∈ 𝒦(tᵈ)`, then `C ∩ P` is compact in `t`
  (`isCompact_inter_of_mem_compactSaturated_dual`).
* If `C` is compact in `t` and a subfamily of `𝒦(tᵈ)` has the finite intersection property
  relative to `C`, then it meets `C` (`inter_sInter_nonempty`). Enlarge the family to a maximal
  one with this property (Teichmüller–Tukey). For each member `M`, compactness of `M` in `tᵈ`
  gives a point `ξ ∈ M` whose closure may be added to the family, hence already belongs to it;
  compactness of `C` in `t` then gives a point of `C` in all these closures, which lie in the
  respective members since the members are closed under specialization in `t`.
* By Alexander's subbase theorem, `𝒦(t) ⊆ 𝒦(tᵈᵈ)` (`compactSaturated_subset_dual_dual`).
  Applied to `t` this gives that `tᵈᵈᵈ` is finer than `tᵈ`, so `𝒦(tᵈᵈᵈ) ⊆ 𝒦(tᵈ)`; applied to `tᵈ`
  it gives the reverse inclusion. Equal subbases give `tᵈᵈᵈᵈ = tᵈᵈ`.

The argument follows Lemmas 2.1–2.3, Theorem 2.4 and Corollaries 2.5–2.6 of J. Kovár, *Sequence
of dualizations of topological spaces is finite*, Proc. Ninth Prague Topological Symposium
(2001), with a maximality argument in place of the transfinite construction of Lemma 2.3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2661

universe u

variable {X : Type u}

/-! ### Saturated sets -/

/-- A set is saturated iff it equals its neighbourhood kernel. -/
theorem isSaturatedSet_iff_nhdsKer [TopologicalSpace X] {K : Set X} :
    IsSaturatedSet K ↔ nhdsKer K = K := by
  rw [nhdsKer_def]
  exact eq_comm

/-- A set is saturated iff it is closed under generalization. -/
theorem isSaturatedSet_iff_specializes [TopologicalSpace X] {K : Set X} :
    IsSaturatedSet K ↔ ∀ ⦃x y : X⦄, x ⤳ y → y ∈ K → x ∈ K := by
  rw [isSaturatedSet_iff_nhdsKer]
  refine ⟨fun h x y hxy hy => h ▸ mem_nhdsKer_iff_specializes.2 ⟨y, hy, hxy⟩, fun h => ?_⟩
  refine (Subset.antisymm (fun x hx => ?_) subset_nhdsKer)
  obtain ⟨y, hy, hxy⟩ := mem_nhdsKer_iff_specializes.1 hx
  exact h hxy hy

/-- The neighbourhood kernel of any set is saturated. -/
theorem isSaturatedSet_nhdsKer [TopologicalSpace X] (s : Set X) : IsSaturatedSet (nhdsKer s) :=
  isSaturatedSet_iff_nhdsKer.2 (nhdsKer_nhdsKer s)

/-- The compact saturated subsets of `(X, t)`: the closed subbase of `dualTopology t`. -/
def compactSaturated (t : TopologicalSpace X) : Set (Set X) :=
  {K | @IsCompact X t K ∧ @IsSaturatedSet X t K}

/-- The dual topology depends only on the family of compact saturated sets. -/
theorem dualTopology_congr {t s : TopologicalSpace X}
    (h : compactSaturated t = compactSaturated s) : dualTopology t = dualTopology s := by
  have h' : ∀ K, (@IsCompact X t K ∧ @IsSaturatedSet X t K) ↔
      (@IsCompact X s K ∧ @IsSaturatedSet X s K) := fun K => Set.ext_iff.1 h K
  unfold dualTopology
  congr 1
  ext U
  constructor
  · rintro ⟨K, hK, hKs, rfl⟩
    exact ⟨K, ((h' K).1 ⟨hK, hKs⟩).1, ((h' K).1 ⟨hK, hKs⟩).2, rfl⟩
  · rintro ⟨K, hK, hKs, rfl⟩
    exact ⟨K, ((h' K).2 ⟨hK, hKs⟩).1, ((h' K).2 ⟨hK, hKs⟩).2, rfl⟩

/-- Every compact saturated set of `t` is closed in the dual topology. -/
theorem isClosed_dual_of_mem {t : TopologicalSpace X} {K : Set X}
    (hK : K ∈ compactSaturated t) : IsClosed[dualTopology t] K :=
  @IsClosed.mk X (dualTopology t) K (isOpen_generateFrom_of_mem ⟨K, hK.1, hK.2, rfl⟩)

/-! ### Specialization in the dual topology -/

/-- The dual topology reverses the specialization preorder. -/
theorem specializes_dual_iff {t : TopologicalSpace X} {x y : X} :
    @Specializes X (dualTopology t) x y ↔ @Specializes X t y x := by
  constructor
  · intro h
    have hK : nhdsKer {x} ∈ compactSaturated t :=
      ⟨isCompact_singleton.nhdsKer, isSaturatedSet_nhdsKer _⟩
    have hy : y ∈ nhdsKer {x} :=
      @Specializes.mem_closed X (dualTopology t) _ _ _ h (isClosed_dual_of_mem hK)
        (subset_nhdsKer rfl)
    exact mem_nhdsKer_singleton.1 hy
  · intro h
    rw [@specializes_iff_forall_open X (dualTopology t)]
    intro s hs hys
    induction hs with
    | basic s hs =>
      obtain ⟨K, -, hKs, rfl⟩ := hs
      exact fun hxK => hys (isSaturatedSet_iff_specializes.1 hKs h hxK)
    | univ => trivial
    | inter s₁ s₂ _ _ ih₁ ih₂ => exact ⟨ih₁ hys.1, ih₂ hys.2⟩
    | sUnion S _ ih =>
      obtain ⟨s, hs, hys⟩ := hys
      exact ⟨s, hs, ih s hs hys⟩

/-- A set is saturated in the second dual topology iff it is saturated in the original one. -/
theorem isSaturatedSet_dual_dual_iff {t : TopologicalSpace X} {K : Set X} :
    @IsSaturatedSet X (dualTopology (dualTopology t)) K ↔ @IsSaturatedSet X t K := by
  rw [@isSaturatedSet_iff_specializes X (dualTopology (dualTopology t)),
    @isSaturatedSet_iff_specializes X t]
  simp only [specializes_dual_iff]

/-- A set saturated in the dual topology is closed under specialization in `t`. -/
theorem mem_of_specializes_of_isSaturatedSet_dual {t : TopologicalSpace X} {P : Set X}
    (hP : @IsSaturatedSet X (dualTopology t) P) {x y : X} (hxy : @Specializes X t x y)
    (hx : x ∈ P) : y ∈ P :=
  (@isSaturatedSet_iff_specializes X (dualTopology t) P).1 hP (specializes_dual_iff.2 hxy) hx

/-- The closure of a point is compact and saturated in the dual topology. -/
theorem closure_singleton_mem_compactSaturated_dual (t : TopologicalSpace X) (x : X) :
    @closure X t {x} ∈ compactSaturated (dualTopology t) := by
  have h : @closure X t {x} = @nhdsKer X (dualTopology t) {x} := by
    ext y
    rw [@mem_nhdsKer_singleton X (dualTopology t), specializes_dual_iff,
      @specializes_iff_mem_closure X t]
  rw [h]
  exact ⟨@IsCompact.nhdsKer X (dualTopology t) _ (@isCompact_singleton X (dualTopology t) x),
    @isSaturatedSet_nhdsKer X (dualTopology t) _⟩

/-! ### Compactness -/

/-- A compact set meets the intersection of a nonempty directed family of closed sets if it meets
every member. -/
theorem inter_iInter_nonempty_of_directed (τ : TopologicalSpace X) {ι : Type*} [Nonempty ι]
    {s : Set X} (hs : @IsCompact X τ s) (f : ι → Set X) (hf : ∀ i, IsClosed[τ] (f i))
    (hd : Directed (· ⊇ ·) f) (hne : ∀ i, (s ∩ f i).Nonempty) : (s ∩ ⋂ i, f i).Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty] at h
  obtain ⟨i, hi⟩ := @IsCompact.elim_directed_family_closed X τ _ ι _ hs f hf h hd
  exact (disjoint_iff_inter_eq_empty.1 hi ▸ hne i).ne_empty rfl

/-- **Burdick's lemma.** The intersection of a compact set with a set that is compact and
saturated in the dual topology is compact. -/
theorem isCompact_inter_of_mem_compactSaturated_dual {t : TopologicalSpace X} {C P : Set X}
    (hC : @IsCompact X t C) (hP : P ∈ compactSaturated (dualTopology t)) :
    @IsCompact X t (C ∩ P) := by
  intro f hf hfCP
  have hfC : C ∈ f := mem_of_superset (le_principal_iff.1 hfCP) inter_subset_left
  have hfP : P ∈ f := mem_of_superset (le_principal_iff.1 hfCP) inter_subset_right
  have hne : Nonempty f.sets := ⟨⟨univ, univ_mem⟩⟩
  -- A point of `P` above some point of `C ∩ closure A` for every `A ∈ f`.
  obtain ⟨x, hxP, hx⟩ : (P ∩ ⋂ A : f.sets, @nhdsKer X t (C ∩ @closure X t A.val)).Nonempty := by
    refine inter_iInter_nonempty_of_directed (dualTopology t) hP.1 _ (fun A => ?_) ?_ ?_
    · exact isClosed_dual_of_mem ⟨(hC.inter_right (@isClosed_closure X t _)).nhdsKer,
        @isSaturatedSet_nhdsKer X t _⟩
    · intro A B
      refine ⟨⟨A.val ∩ B.val, inter_mem A.property B.property⟩, ?_, ?_⟩ <;>
        refine @nhdsKer_mono X t _ _ (inter_subset_inter_right _ (@closure_mono X t _ _ ?_))
      exacts [inter_subset_left, inter_subset_right]
    · intro A
      obtain ⟨z, hz⟩ := hf.nonempty_of_mem (inter_mem (inter_mem hfC hfP) A.property)
      exact ⟨z, hz.1.2, @subset_nhdsKer X t _ _ ⟨hz.1.1, @subset_closure X t _ _ hz.2⟩⟩
  rw [mem_iInter] at hx
  obtain ⟨y, hyC, hy⟩ : (C ∩ ⋂ A : f.sets, @closure X t A.val ∩ @closure X t {x}).Nonempty := by
    refine inter_iInter_nonempty_of_directed t hC _
      (fun A => (@isClosed_closure X t _).inter (@isClosed_closure X t _)) ?_ ?_
    · intro A B
      refine ⟨⟨A.val ∩ B.val, inter_mem A.property B.property⟩, ?_, ?_⟩ <;>
        refine inter_subset_inter_left _ (@closure_mono X t _ _ ?_)
      exacts [inter_subset_left, inter_subset_right]
    · intro A
      obtain ⟨b, ⟨hbC, hbA⟩, hxb⟩ := (@mem_nhdsKer_iff_specializes X t _ _).1 (hx A)
      exact ⟨b, hbC, hbA, (@specializes_iff_mem_closure X t _ _).1 hxb⟩
  rw [mem_iInter] at hy
  have hyx : @Specializes X t x y :=
    (@specializes_iff_mem_closure X t _ _).2 (hy ⟨univ, univ_mem⟩).2
  refine ⟨y, ⟨hyC, mem_of_specializes_of_isSaturatedSet_dual hP.2 hyx hxP⟩, ?_⟩
  exact (@clusterPt_iff_forall_mem_closure X t _ _).2 fun A hA => (hy ⟨A, hA⟩).1

/-- Burdick's lemma for finitely many sets. -/
theorem isCompact_inter_sInter {t : TopologicalSpace X} {C : Set X} (hC : @IsCompact X t C)
    {F : Set (Set X)} (hF : F.Finite) (hFK : F ⊆ compactSaturated (dualTopology t)) :
    @IsCompact X t (C ∩ ⋂₀ F) := by
  induction F, hF using Set.Finite.induction_on with
  | empty => simpa only [sInter_empty, subset_univ, inf_of_le_left] using hC
  | @insert a s _ _ ih =>
    rw [sInter_insert, inter_left_comm, inter_comm]
    exact isCompact_inter_of_mem_compactSaturated_dual (ih ((subset_insert a s).trans hFK))
      (hFK (mem_insert a s))

/-- A subfamily of the compact saturated sets of the dual topology with the finite intersection
property relative to a compact set `C` has a point of `C` in its intersection. -/
theorem inter_sInter_nonempty {t : TopologicalSpace X} {C : Set X} (hC : @IsCompact X t C)
    {Ps : Set (Set X)} (hPs : Ps ⊆ compactSaturated (dualTopology t))
    (hfip : ∀ F ⊆ Ps, F.Finite → (C ∩ ⋂₀ F).Nonempty) : (C ∩ ⋂₀ Ps).Nonempty := by
  set S : Set (Set (Set X)) := {Qs | Qs ⊆ compactSaturated (dualTopology t) ∧
    ∀ F ⊆ Qs, F.Finite → (C ∩ ⋂₀ F).Nonempty} with hSdef
  have hS : Order.IsOfFiniteCharacter S := by
    intro Qs
    refine ⟨fun h F hF _ => ⟨hF.trans h.1, fun G hG hGf => h.2 G (hG.trans hF) hGf⟩,
      fun h => ⟨fun Q hQ => ?_, fun F hF hFf => (h F hF hFf).2 F subset_rfl hFf⟩⟩
    exact (h {Q} (singleton_subset_iff.2 hQ) (finite_singleton Q)).1 rfl
  obtain ⟨Qs, hPsQs, hQsmax⟩ := hS.exists_maximal (x := Ps) ⟨hPs, hfip⟩
  have hQs : Qs ∈ S := hQsmax.prop
  -- Every member of `Qs` contains a point whose closure belongs to `Qs`.
  have step : ∀ M : Qs, ∃ ξ ∈ M.val, @closure X t {ξ} ∈ Qs := by
    rintro ⟨M, hM⟩
    obtain ⟨ξ, hξM, hξ⟩ : (M ∩ ⋂ F : {F : Set (Set X) // F ⊆ Qs ∧ F.Finite},
        @nhdsKer X t (C ∩ ⋂₀ F.val)).Nonempty := by
      have : Nonempty {F : Set (Set X) // F ⊆ Qs ∧ F.Finite} :=
        ⟨⟨∅, empty_subset _, finite_empty⟩⟩
      refine inter_iInter_nonempty_of_directed (dualTopology t) (hQs.1 hM).1 _
        (fun F => ?_) ?_ ?_
      · exact isClosed_dual_of_mem ⟨(isCompact_inter_sInter hC F.property.2
          (F.property.1.trans hQs.1)).nhdsKer, @isSaturatedSet_nhdsKer X t _⟩
      · intro F G
        refine ⟨⟨F.val ∪ G.val, union_subset F.property.1 G.property.1,
          F.property.2.union G.property.2⟩, ?_, ?_⟩ <;>
          refine @nhdsKer_mono X t _ _ (inter_subset_inter_right _ (sInter_subset_sInter ?_))
        exacts [subset_union_left, subset_union_right]
      · intro F
        obtain ⟨z, hzC, hz⟩ :=
          hQs.2 (insert M F.val) (insert_subset hM F.property.1) (F.property.2.insert M)
        rw [sInter_insert] at hz
        exact ⟨z, hz.1, @subset_nhdsKer X t _ _ ⟨hzC, hz.2⟩⟩
    rw [mem_iInter] at hξ
    refine ⟨ξ, hξM, ?_⟩
    have hins : insert (@closure X t {ξ}) Qs ∈ S := by
      refine ⟨insert_subset (closure_singleton_mem_compactSaturated_dual t ξ) hQs.1,
        fun G hG hGf => ?_⟩
      have hF : G \ {@closure X t {ξ}} ⊆ Qs := sdiff_singleton_subset_iff.2 hG
      obtain ⟨b, ⟨hbC, hbF⟩, hξb⟩ := (@mem_nhdsKer_iff_specializes X t _ _).1
        (hξ ⟨G \ {@closure X t {ξ}}, hF, hGf.sdiff⟩)
      refine ⟨b, hbC, fun g hg => ?_⟩
      by_cases hgc : g = @closure X t {ξ}
      · exact hgc ▸ (@specializes_iff_mem_closure X t _ _).1 hξb
      · exact hbF g ⟨hg, hgc⟩
    exact hQsmax.2 hins (subset_insert _ _) (mem_insert _ _)
  choose ξ hξM hξQ using step
  obtain ⟨y, hyC, hy⟩ := hC.inter_iInter_nonempty (fun M : Qs => @closure X t {ξ M})
    (fun _ => @isClosed_closure X t _) fun u => by
      have h := hQs.2 ((fun M : Qs => @closure X t {ξ M}) '' (u : Set Qs))
        (image_subset_iff.2 fun M _ => hξQ M) ((u.finite_toSet).image _)
      rwa [sInter_image] at h
  rw [mem_iInter] at hy
  refine ⟨y, hyC, fun P hP => ?_⟩
  have hPQ : P ∈ Qs := hPsQs hP
  exact mem_of_specializes_of_isSaturatedSet_dual (hQs.1 hPQ).2
    ((@specializes_iff_mem_closure X t _ _).2 (hy ⟨P, hPQ⟩)) (hξM ⟨P, hPQ⟩)

/-- **Kovár's theorem.** Every compact saturated set of `t` is compact and saturated in the
second dual topology. -/
theorem compactSaturated_subset_dual_dual (t : TopologicalSpace X) :
    compactSaturated t ⊆ compactSaturated (dualTopology (dualTopology t)) := by
  intro C hC
  refine ⟨?_, isSaturatedSet_dual_dual_iff.2 hC.2⟩
  refine @isCompact_generateFrom X (dualTopology (dualTopology t)) _ rfl C fun Us hUs hCUs => ?_
  by_contra hne
  push Not at hne
  have hPs : compl ⁻¹' Us ⊆ compactSaturated (dualTopology t) := by
    intro P hP
    obtain ⟨K, hK, hKs, hPK⟩ := hUs hP
    rw [compl_inj_iff.1 hPK]
    exact ⟨hK, hKs⟩
  obtain ⟨y, hyC, hy⟩ := inter_sInter_nonempty hC.1 hPs fun F hF hFf => by
    obtain ⟨c, hcC, hc⟩ := not_subset.1 (hne (compl '' F) (image_subset_iff.2 hF) (hFf.image _))
    rw [← compl_sInter] at hc
    exact ⟨c, hcC, not_not.1 hc⟩
  obtain ⟨U, hU, hyU⟩ := hCUs hyC
  exact hy Uᶜ (by simpa only [mem_preimage, compl_compl] using hU) hyU

/-- The third and first dual topologies have the same compact saturated sets. -/
theorem compactSaturated_dual_three (t : TopologicalSpace X) :
    compactSaturated (dualTopology (dualTopology (dualTopology t))) =
      compactSaturated (dualTopology t) := by
  refine Subset.antisymm (fun K hK => ?_) (compactSaturated_subset_dual_dual (dualTopology t))
  have hle : dualTopology (dualTopology (dualTopology t)) ≤ dualTopology t := by
    refine generateFrom_anti ?_
    rintro U ⟨K, hK, hKs, rfl⟩
    have h := compactSaturated_subset_dual_dual t ⟨hK, hKs⟩
    exact ⟨K, h.1, h.2, rfl⟩
  refine ⟨?_, isSaturatedSet_dual_dual_iff.1 hK.2⟩
  simpa using @IsCompact.image X X (dualTopology (dualTopology (dualTopology t)))
    (dualTopology t) K id hK.1 (continuous_id_of_le hle)

/-- Four dualizations agree with two. -/
theorem dualTopology_iterate_four (t : TopologicalSpace X) :
    dualTopology^[2 + 2] t = dualTopology^[2] t :=
  dualTopology_congr (compactSaturated_dual_three t)

/-- **TBE-OP-2661.** Iterating the dual topology on any (`T₀`) space reaches a mutually dual
pair after two steps. -/
theorem proved : LawsonMisloveIteratedDualTopologyStabilizes :=
  fun _ t _ => ⟨2, dualTopology_iterate_four t⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2661

end
end _Consolidated_006

-- Source: TbeOp3053.lean
section _Consolidated_007

/-!
# TBE-OP-3053: a screenable Tychonoff non-D-space under CH

Eisworth asks whether every screenable Tychonoff space is a D-space
(`EisworthScreenableTychonoffIsDSpace`). Every Lindelöf space is screenable: enumerating a
countable subcover gives a `σ`-disjoint open refinement with one set at each level. Under CH,
Tsaban's space (Boaz Tsaban, *A consistent solution of the D-space Problem*, arXiv:2609.08039,
2026) is a Lindelöf, regular, hence normal and Tychonoff space that is not a D-space, so the answer
is consistently negative (CH is consistent with ZFC: `Forcing.chIndependentOfZFC`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3053

open GeneralAndOrdered Forcing

/-- Every Lindelöf space is screenable. -/
theorem isScreenable_of_lindelofSpace (X : Type*) [TopologicalSpace X] [LindelofSpace X] :
    IsScreenable X := by
  intro 𝒰 h𝒰o h𝒰
  obtain ⟨𝒱, h𝒱, hcov⟩ := LindelofSpace.exists_seq_subsingleton_subcover 𝒰 h𝒰o h𝒰
  refine ⟨𝒱, fun n => ⟨fun V hV => ⟨h𝒰o V ((h𝒱 n).1 hV), V, (h𝒱 n).1 hV, subset_rfl⟩,
    (h𝒱 n).2.pairwise _⟩, hcov⟩

/-- Under CH, `EisworthScreenableTychonoffIsDSpace` (`TBE-OP-3053`) fails: Tsaban's space is a
screenable Tychonoff space that is not a D-space. -/
theorem not_eisworthScreenableTychonoffIsDSpace_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ EisworthScreenableTychonoffIsDSpace := by
  have := TsabanSpace.hereditarilyLindelofSpace hCH
  intro h
  exact TsabanSpace.not_vanDouwenDSpace hCH
    (h TsabanSpace inferInstance (isScreenable_of_lindelofSpace TsabanSpace))

/-- Certified consistency of CH (`𝔠 = ℵ₁`), the hypothesis of the refutation above. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TbeOp3053

end
end _Consolidated_007

-- Source: TbeOp3455.lean
section _Consolidated_008

/-!
# Monotonically compact Hausdorff spaces are metrizable

Problem TBE-OP-3455 (Bennett–Lutzer, *Open Problems in Topology II*, Ch. 1, Question 10(c)) asks
whether every first-countable monotonically compact linearly ordered topological space is
metrizable. The answer is yes; Gruenhage proved it for every monotonically compact LOTS (2008) and
then for every monotonically compact Hausdorff space (2009). We prove the Hausdorff version, so
neither the order nor first countability is used beyond the Hausdorff property.

A *monotone compactness operator* `r` assigns to every open cover a finite open refinement covering
the space, such that whenever an open cover refines another, so do their images.

## Proof outline

* Monotone compactness gives compactness, so the space is completely regular; for each ordered
  pair `a = (x, y)` of distinct points fix a continuous `g a : X → ℝ` with `g a x = 0` and
  `g a y = 1`.
* `exists_finset_refine`: for any family of two-set open covers `{U i, V i}` there is a finite set
  `E` of indices such that every member of every `r {U i, V i}` lies in `U j` or `V j` for some
  `j ∈ E` (apply monotonicity to the union of all the covers).
* `false_of_seq`: there are no points `p n` with open neighbourhoods `W n`, `p n ∉ W i` for `i < n`,
  and members `B n ∈ r {W n, {p n}ᶜ}` containing all earlier points.
* Sorting the pairs into countably many classes by the sizes of two refinements, the infinite
  Ramsey theorem for pairs (`exists_strictMono_const`) and `false_of_seq` show that finitely many
  `g a` separate the pairs of each class. Countably many continuous real functions then separate
  the points, so `X` embeds into a countable power of `ℝ`.

Question 10(c) (p. 5), Gruenhage's 2008 Theorem 4.1 and his 2009 Theorem 0.1 with its proof
(whose Claim 2 is the finite-refinement step above) were read directly, the papers in the author's
manuscript versions.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3455

open Set Function Topology TopologicalSpace

/-! ### The infinite Ramsey theorem for pairs -/

/-- The infinite Ramsey theorem for pairs: a colouring of the pairs of natural numbers with finitely
many colours has an infinite homogeneous set, given as a strictly increasing sequence. -/
theorem exists_strictMono_const {κ : Type*} [Finite κ] (c : ℕ → ℕ → κ) :
    ∃ (φ : ℕ → ℕ) (k : κ), StrictMono φ ∧ ∀ i j, i < j → c (φ i) (φ j) = k := by
  classical
  have : Nonempty κ := ⟨c 0 0⟩
  have step : ∀ A : Set ℕ, A.Infinite → ∃ B : Set ℕ, ∃ k : κ, B.Infinite ∧
      (∀ n ∈ B, n ∈ A ∧ sInf A < n) ∧ ∀ n ∈ B, c (sInf A) n = k := by
    intro A hA
    have hA' : {n ∈ A | sInf A < n}.Infinite :=
      (hA.sdiff (finite_Iic (sInf A))).mono fun n (hn : n ∈ A \ Iic (sInf A)) =>
        ⟨hn.1, not_le.1 hn.2⟩
    obtain ⟨k, hk⟩ : ∃ k, {n ∈ {n ∈ A | sInf A < n} | c (sInf A) n = k}.Infinite := by
      by_contra! h
      exact hA' ((finite_iUnion h).subset fun n hn => mem_iUnion.2 ⟨c (sInf A) n, hn, rfl⟩)
    exact ⟨_, k, hk, fun n hn => hn.1, fun n hn => hn.2⟩
  choose! B col hBinf hBsub hBcol using step
  set A : ℕ → Set ℕ := fun n => B^[n] univ
  have hAsucc : ∀ n, A (n + 1) = B (A n) := fun n => iterate_succ_apply' B n univ
  have hAinf : ∀ n, (A n).Infinite := by
    intro n
    induction n with
    | zero => exact infinite_univ
    | succ n ih => rw [hAsucc]; exact hBinf _ ih
  have hAanti : Antitone A := antitone_nat_of_succ_le fun n x hx => by
    rw [hAsucc] at hx
    exact (hBsub _ (hAinf n) x hx).1
  set m : ℕ → ℕ := fun n => sInf (A n)
  have hmem : ∀ n, m n ∈ A n := fun n => Nat.sInf_mem (hAinf n).nonempty
  have hlt : ∀ i j, i < j → m j ∈ B (A i) := fun i j hij => by
    rw [← hAsucc]
    exact hAanti (Nat.succ_le_of_lt hij) (hmem j)
  obtain ⟨k, hk⟩ := Finite.exists_infinite_fiber (fun n => col (A n))
  have hF : (Set.ofPred (· ∈ (fun n => col (A n)) ⁻¹' {k})).Infinite := infinite_coe_iff.1 hk
  refine ⟨m ∘ Nat.nth (· ∈ (fun n => col (A n)) ⁻¹' {k}), k, fun i j hij => ?_, fun i j hij => ?_⟩
  · have h := Nat.nth_strictMono hF hij
    exact (hBsub _ (hAinf _) _ (hlt _ _ h)).2
  · have h := Nat.nth_strictMono hF hij
    have hcol : col (A (Nat.nth _ i)) = k := Nat.nth_mem_of_infinite hF i
    exact (hBcol _ (hAinf _) _ (hlt _ _ h)).trans hcol

/-! ### Monotone compactness operators -/

variable {X : Type*} [TopologicalSpace X]

/-- `r` is a *monotone compactness operator*: it assigns to every open cover a finite open
refinement covering the space, and preserves refinement between open covers. -/
def IsMonoCompactOp (r : Set (Set X) → Set (Set X)) : Prop :=
  (∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      (r 𝒰).Finite ∧ (∀ V ∈ r 𝒰, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ (r 𝒰) = univ) ∧
    (∀ 𝒰 𝒱 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ → (∀ V ∈ 𝒱, IsOpen V) → ⋃₀ 𝒱 = univ →
      (∀ U ∈ 𝒰, ∃ V ∈ 𝒱, U ⊆ V) → ∀ W ∈ r 𝒰, ∃ W' ∈ r 𝒱, W ⊆ W')

/-- A pair of open sets consists of open sets. -/
theorem forall_mem_pair_isOpen {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) :
    ∀ W ∈ ({U, V} : Set (Set X)), IsOpen W := by
  rintro W (rfl | rfl) <;> assumption

omit [TopologicalSpace X] in
/-- A pair of sets whose union is everything covers the space. -/
theorem sUnion_pair_eq_univ {U V : Set X} (h : U ∪ V = univ) : ⋃₀ ({U, V} : Set (Set X)) = univ :=
  by rw [sUnion_pair]; exact h

omit [TopologicalSpace X] in
/-- An open neighbourhood of a point together with the complement of the point covers the
space. -/
theorem union_compl_singleton_eq_univ {U : Set X} {x : X} (hx : x ∈ U) : U ∪ {x}ᶜ = univ :=
  eq_univ_of_forall fun y => by
    by_cases h : y = x
    · exact Or.inl (h ▸ hx)
    · exact Or.inr h

variable {r : Set (Set X) → Set (Set X)}

/-- A space with a monotone compactness operator is compact. -/
theorem compactSpace_of_isMonoCompactOp (hr : IsMonoCompactOp r) : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hsub => ?_⟩
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨∅, hsub.trans (by simp only [iUnion_of_empty, Finset.notMem_empty, Std.le_refl])⟩
  have hcov : ⋃₀ range U = univ := by
    rw [sUnion_range]; exact univ_subset_iff.1 hsub
  obtain ⟨hfin, hsub', hunion⟩ := hr.1 (range U) (forall_mem_range.2 hU) hcov
  have : ∀ V ∈ r (range U), ∃ i, V ⊆ U i := fun V hV => by
    obtain ⟨-, _, ⟨i, rfl⟩, h⟩ := hsub' V hV
    exact ⟨i, h⟩
  choose! j hj using this
  refine ⟨hfin.toFinset.image j, fun x _ => ?_⟩
  obtain ⟨V, hV, hxV⟩ := mem_sUnion.1 (hunion.symm ▸ mem_univ x)
  exact mem_iUnion₂.2 ⟨j V, Finset.mem_image_of_mem _ (hfin.mem_toFinset.2 hV), hj V hV hxV⟩

/-- The finite-refinement lemma: for a family of two-set open covers `{U i, V i}` there is a finite
set `E` of indices such that every member of every `r {U i, V i}` is contained in `U j` or in `V j`
for some `j ∈ E`. -/
theorem exists_finset_refine (hr : IsMonoCompactOp r) {ι : Type*} (U V : ι → Set X)
    (hU : ∀ i, IsOpen (U i)) (hV : ∀ i, IsOpen (V i)) (hUV : ∀ i, U i ∪ V i = univ) :
    ∃ E : Finset ι, ∀ i, ∀ B ∈ r {U i, V i}, ∃ j ∈ E, B ⊆ U j ∨ B ⊆ V j := by
  classical
  rcases isEmpty_or_nonempty ι with hι | ⟨⟨i₀⟩⟩
  · exact ⟨∅, fun i => isEmptyElim i⟩
  have : Nonempty ι := ⟨i₀⟩
  set C : Set (Set X) := ⋃ i, {U i, V i}
  have hCo : ∀ W ∈ C, IsOpen W := by
    intro W hW
    obtain ⟨i, hi⟩ := mem_iUnion.1 hW
    exact forall_mem_pair_isOpen (hU i) (hV i) W hi
  have hCu : ⋃₀ C = univ := by
    refine univ_subset_iff.1 ((hUV i₀).symm.subset.trans ?_)
    rintro x (hx | hx)
    · exact ⟨U i₀, mem_iUnion.2 ⟨i₀, Or.inl rfl⟩, hx⟩
    · exact ⟨V i₀, mem_iUnion.2 ⟨i₀, Or.inr rfl⟩, hx⟩
  obtain ⟨hfin, hsub, -⟩ := hr.1 C hCo hCu
  have : ∀ B ∈ r C, ∃ j, B ⊆ U j ∨ B ⊆ V j := by
    intro B hB
    obtain ⟨-, W, hW, hBW⟩ := hsub B hB
    obtain ⟨j, hj⟩ := mem_iUnion.1 hW
    rcases hj with rfl | rfl
    · exact ⟨j, Or.inl hBW⟩
    · exact ⟨j, Or.inr hBW⟩
  choose! j hj using this
  refine ⟨hfin.toFinset.image j, fun i B hB => ?_⟩
  obtain ⟨B', hB', hBB'⟩ := hr.2 {U i, V i} C (forall_mem_pair_isOpen (hU i) (hV i))
    (sUnion_pair_eq_univ (hUV i)) hCo hCu (fun W hW => ⟨W, mem_iUnion.2 ⟨i, hW⟩, le_rfl⟩) B hB
  exact ⟨j B', Finset.mem_image_of_mem _ (hfin.mem_toFinset.2 hB'),
    (hj B' hB').imp hBB'.trans hBB'.trans⟩

/-- There is no sequence of points `p n` with open neighbourhoods `W n` such that `p n ∉ W i` for
`i < n`, together with members `B n ∈ r {W n, {p n}ᶜ}` containing every earlier point `p i`. -/
theorem false_of_seq [T1Space X] (hr : IsMonoCompactOp r) (p : ℕ → X) (W B : ℕ → Set X)
    (hW : ∀ n, IsOpen (W n)) (hpW : ∀ n, p n ∈ W n) (hlt : ∀ i n, i < n → p n ∉ W i)
    (hB : ∀ i n, i < n → B n ∈ r {W n, {p n}ᶜ} ∧ p i ∈ B n) : False := by
  obtain ⟨E, hE⟩ := exists_finset_refine hr W (fun n => {p n}ᶜ) hW
    (fun _ => isOpen_compl_singleton) (fun n => union_compl_singleton_eq_univ (hpW n))
  set m := E.sup id + 1
  obtain ⟨j, hjE, hj⟩ := hE (m + 1) (B (m + 1)) (hB m (m + 1) (lt_add_one m)).1
  have hjm : j < m := Nat.lt_succ_of_le (Finset.le_sup (f := id) hjE)
  rcases hj with h | h
  · exact hlt j m hjm (h (hB m (m + 1) (lt_add_one m)).2)
  · exact h (hB j (m + 1) (by omega)).2 rfl

/-- In a cover by finitely many sets listed by `e`, every point lies in some listed member. -/
theorem exists_index_mem (hr : IsMonoCompactOp r) {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) {N : ℕ} {e : Fin N → Set X} (he : r {U, V} ⊆ range e) (x : X) :
    ∃ j, e j ∈ r {U, V} ∧ x ∈ e j := by
  obtain ⟨-, -, hunion⟩ := hr.1 _ (forall_mem_pair_isOpen hU hV) (sUnion_pair_eq_univ hUV)
  obtain ⟨B, hB, hxB⟩ := mem_sUnion.1 (hunion.symm ▸ mem_univ x)
  obtain ⟨j, rfl⟩ := he hB
  exact ⟨j, hB, hxB⟩

/-- Ordered pairs of distinct points. -/
abbrev Pairs (X : Type*) : Type _ := {a : X × X // a.1 ≠ a.2}

/-- A Hausdorff space with a monotone compactness operator is metrizable. -/
theorem metrizableSpace_of_isMonoCompactOp [T2Space X] (hr : IsMonoCompactOp r) :
    MetrizableSpace X := by
  classical
  have := compactSpace_of_isMonoCompactOp hr
  -- Urysohn functions for ordered pairs of distinct points
  have hsep : ∀ a : Pairs X, ∃ g : X → ℝ, Continuous g ∧ g a.val.1 = 0 ∧
      g a.val.2 = 1 := by
    intro a
    obtain ⟨f, hf, hf0, hf1⟩ :=
      CompletelyRegularSpace.completely_regular a.val.1 {a.val.2} isClosed_singleton a.property
    exact ⟨fun x => (f x : ℝ), continuous_subtypeVal.comp hf, by simp [hf0],
      by simp only [ne_eq, hf1 (mem_singleton _), Pi.one_apply, Icc.coe_one]⟩
  choose g hgc hg0 hg1 using hsep
  set U : Pairs X → Set X := fun a => g a ⁻¹' Iio (1 / 3) with hUdef
  set V : Pairs X → Set X := fun a => g a ⁻¹' Ioi (2 / 3) with hVdef
  have hUo : ∀ a, IsOpen (U a) := fun a => isOpen_Iio.preimage (hgc a)
  have hVo : ∀ a, IsOpen (V a) := fun a => isOpen_Ioi.preimage (hgc a)
  have hxU : ∀ a : Pairs X, a.val.1 ∈ U a := fun a => by
    simp only [hUdef, mem_preimage, mem_Iio, hg0]; norm_num
  have hyV : ∀ a : Pairs X, a.val.2 ∈ V a := fun a => by
    simp only [hVdef, mem_preimage, mem_Ioi, hg1]; norm_num
  have hcov1 : ∀ a : Pairs X, U a ∪ {a.val.1}ᶜ = univ := fun a =>
    union_compl_singleton_eq_univ (hxU a)
  have hcov2 : ∀ a : Pairs X, V a ∪ {a.val.2}ᶜ = univ := fun a =>
    union_compl_singleton_eq_univ (hyV a)
  -- the classes of pairs
  set inK : ℕ × ℕ → Pairs X → Prop := fun N a =>
    (∃ e : Fin N.1 → Set X, r {U a, {a.val.1}ᶜ} ⊆ range e) ∧
      ∃ e : Fin N.2 → Set X, r {V a, {a.val.2}ᶜ} ⊆ range e
  have hclass : ∀ N : ℕ × ℕ, ∃ S : Finset (Pairs X), ∀ b, inK N b →
      ∃ a ∈ S, g a b.val.1 ≠ g a b.val.2 := by
    intro N
    by_contra! h
    obtain ⟨a, ha, hrel⟩ := exists_seq_of_forall_finset_exists (inK N)
      (fun a b => g a b.val.1 = g a b.val.2) (fun S _ => h S)
    have ha' : ∀ n, (∃ e : Fin N.1 → Set X, r {U (a n), {(a n).val.1}ᶜ} ⊆ range e) ∧
        ∃ e : Fin N.2 → Set X, r {V (a n), {(a n).val.2}ᶜ} ⊆ range e := ha
    choose e₁ he₁ using fun n => (ha' n).1
    choose e₂ he₂ using fun n => (ha' n).2
    choose j₁ hj₁ using fun i n => exists_index_mem hr (hUo (a n)) isOpen_compl_singleton
      (hcov1 (a n)) (he₁ n) (a i).val.1
    choose j₂ hj₂ using fun i n => exists_index_mem hr (hVo (a n)) isOpen_compl_singleton
      (hcov2 (a n)) (he₂ n) (a i).val.2
    obtain ⟨φ, ⟨b, k₁, k₂⟩, hφ, hc⟩ := exists_strictMono_const
      (fun i n => (decide ((a n).val.1 ∈ U (a i)), j₁ i n, j₂ i n))
    simp only [Prod.mk.injEq] at hc
    cases b with
    | false =>
      refine false_of_seq hr (fun n => (a (φ n)).val.1) (fun n => U (a (φ n)))
        (fun n => e₁ (φ n) k₁) (fun n => hUo _) (fun n => hxU _) (fun i n hin => ?_)
        (fun i n hin => ?_)
      · simpa only [ne_eq, decide_eq_false_iff_not] using (hc i n hin).1
      · rw [← (hc i n hin).2.1]
        exact hj₁ (φ i) (φ n)
    | true =>
      refine false_of_seq hr (fun n => (a (φ n)).val.2) (fun n => V (a (φ n)))
        (fun n => e₂ (φ n) k₂) (fun n => hVo _) (fun n => hyV _) (fun i n hin => ?_)
        (fun i n hin => ?_)
      · have h1 : g (a (φ i)) (a (φ n)).val.1 < 1 / 3 := by simpa only [ne_eq, one_div, hUdef,
          mem_preimage, mem_Iio, decide_eq_true_eq] using (hc i n hin).1
        rw [hrel _ _ (hφ hin)] at h1
        simp only [hVdef, mem_preimage, mem_Ioi, not_lt]
        linarith
      · rw [← (hc i n hin).2.2]
        exact hj₂ (φ i) (φ n)
  choose S hS using hclass
  -- every pair lies in some class
  have hall : ∀ b : Pairs X, ∃ N, inK N b := by
    intro b
    obtain ⟨hfin₁, -, -⟩ := hr.1 _ (forall_mem_pair_isOpen (hUo b) isOpen_compl_singleton)
      (sUnion_pair_eq_univ (hcov1 b))
    obtain ⟨hfin₂, -, -⟩ := hr.1 _ (forall_mem_pair_isOpen (hVo b) isOpen_compl_singleton)
      (sUnion_pair_eq_univ (hcov2 b))
    obtain ⟨N₁, e₁, he₁⟩ := hfin₁.fin_embedding
    obtain ⟨N₂, e₂, he₂⟩ := hfin₂.fin_embedding
    exact ⟨(N₁, N₂), ⟨e₁, he₁.symm.subset⟩, ⟨e₂, he₂.symm.subset⟩⟩
  -- embed into a countable power of `ℝ`
  set T : Set (Pairs X) := ⋃ N, (S N : Set (Pairs X))
  have : Countable T := (countable_iUnion fun N => (S N).countable_toSet).to_subtype
  let Φ : X → T → ℝ := fun x t => g t x
  have hΦc : Continuous Φ := continuous_pi fun t => hgc t
  have hΦi : Injective Φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨N, hN⟩ := hall ⟨(x, y), hne⟩
    obtain ⟨a, haS, ha⟩ := hS N _ hN
    exact ha (congrFun hxy ⟨a, mem_iUnion.2 ⟨N, haS⟩⟩)
  exact (hΦc.isClosedEmbedding hΦi).isEmbedding.metrizableSpace

/-- **TBE-OP-3455** holds: every first-countable monotonically compact LOTS is metrizable (indeed
every monotonically compact Hausdorff space is). -/
theorem proved : GeneralAndOrdered.BennettLutzerFirstCountableMonotonicallyCompactLOTS := by
  intro X _ hX _ hmc
  obtain ⟨o, ho⟩ := hX
  obtain ⟨r, hr⟩ := hmc
  let := o
  have := ho
  exact metrizableSpace_of_isMonoCompactOp (r := r) hr

end TopologyByExample.OpenProblems.Solutions.TbeOp3455

end
end _Consolidated_008

-- Source: TbeOp4104.lean
section _Consolidated_009

/-!
# TBE-OP-4104: the square of the double arrow is an `LΣ(4)`-space

We prove `proved : LSigmaDoubleArrowSquare`: the square of the double arrow is `LΣ(≤ 4)` but
not `LΣ(≤ 3)`.

The projection of the double arrow square onto the ordinary square is irreducible.
The Baire category theorem forces a value of any second-countably parametrized upper
semicontinuous compact cover to contain a whole fibre over an interior point.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Topology TopologicalSpace Function
open TopologyByExample.DoubleArrow
open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4104

private abbrev A := DoubleArrow × DoubleArrow
private abbrev Q := unitInterval × unitInterval
private def π : A → Q := Prod.map proj proj

private theorem hπ : Continuous π := continuous_proj.prodMap continuous_proj

private theorem surjπ : Surjective π := surjective_proj.prodMap surjective_proj

private theorem fibers (p : Q) :
    π ⁻¹' {p} = (proj ⁻¹' {p.1}) ×ˢ (proj ⁻¹' {p.2}) := by
  ext z
  simp only [π, mem_preimage, mem_singleton_iff, Prod.ext_iff, Prod.map_fst, Prod.map_snd, mem_prod]

private theorem fiber_card {x : unitInterval} (hx : x ∈ Ioo 0 1) :
    (proj ⁻¹' {x}).ncard = 2 := by
  rw [proj_preimage_singleton hx.1 hx.2, ncard_pair lower_ne_upper]

private theorem fiber_le_two (x : unitInterval) : (proj ⁻¹' {x}).ncard ≤ 2 := by
  rcases (unitInterval.nonneg' (t := x)).eq_or_lt with rfl | hx
  · simp only [proj_preimage_zero, ncard_singleton, Nat.one_le_ofNat]
  rcases (unitInterval.le_one' (t := x)).eq_or_lt with rfl | hx'
  · simp only [proj_preimage_one, ncard_singleton, Nat.one_le_ofNat]
  exact (fiber_card ⟨hx, hx'⟩).le

private theorem upper_bound : IsLSigmaLeFin A 4 := by
  refine ⟨Q, inferInstance, inferInstance, fun p => π ⁻¹' {p}, ?_, ?_, ?_⟩
  · exact eq_univ_of_forall fun z => mem_iUnion.2 ⟨π z, rfl⟩
  · intro p
    dsimp only
    rw [fibers]
    have hf := (finite_proj_preimage_singleton p.1).prod (finite_proj_preimage_singleton p.2)
    refine ⟨hf.isCompact, hf, ?_⟩
    rw [ncard_prod]
    exact Nat.mul_le_mul (fiber_le_two _) (fiber_le_two _)
  · intro U hU
    have h : {p | π ⁻¹' {p} ⊆ U} = (π '' Uᶜ)ᶜ := by
      ext p
      constructor
      · rintro hs ⟨z, hz, he⟩
        exact hz (hs he)
      · intro hn z hz
        by_contra hc
        exact hn ⟨z, hc, hz⟩
    rw [h]
    exact (hπ.isClosedMap _ hU.isClosed_compl).isOpen_compl

private theorem fiber_in_open {U : Set DoubleArrow} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ t : unitInterval, proj ⁻¹' {t} ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  induction x using DoubleArrow.induction with
  | lower t ht =>
    obtain ⟨a, ha, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hx)
      ⟨upper 0 zero_lt_one, by simpa only [upper_lt_lower] using ht⟩
    have hat : proj a < t := by induction a using DoubleArrow.induction <;> simpa using ha
    obtain ⟨s, has, hst⟩ := exists_between hat
    refine ⟨s, fun z (hz : proj z = s) => hsub ⟨lt_of_proj_lt (hz ▸ has), ?_⟩⟩
    exact (lt_of_proj_lt (by simpa only [hz, proj_lower] using hst)).le
  | upper t ht =>
    obtain ⟨a, ha, hsub⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hx)
      ⟨lower 1 zero_lt_one, by simpa only [upper_lt_lower] using ht⟩
    have hta : t < proj a := by induction a using DoubleArrow.induction <;> simpa using ha
    obtain ⟨s, hts, hsa⟩ := exists_between hta
    refine ⟨s, fun z (hz : proj z = s) => hsub ⟨?_, lt_of_proj_lt (hz ▸ hsa)⟩⟩
    exact (lt_of_proj_lt (by simpa only [proj_upper, hz] using hts)).le

private theorem fiber_in_open_square {U : Set A} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ p : Q, π ⁻¹' {p} ⊆ U := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hne
  obtain ⟨V, W, hV, hW, hx, hy, hsub⟩ := isOpen_prod_iff.1 hU x y hxy
  obtain ⟨r, hr⟩ := fiber_in_open hV ⟨x, hx⟩
  obtain ⟨s, hs⟩ := fiber_in_open hW ⟨y, hy⟩
  exact ⟨(r, s), (fibers _).symm ▸ (prod_mono hr hs).trans hsub⟩

private theorem fiber_over_interior {F : Set A} (hF : IsClosed F) {p : Q}
    (hp : p ∈ interior (π '' F)) : π ⁻¹' {p} ⊆ F := by
  intro z (hz : π z = p)
  by_contra hn
  obtain ⟨r, hr⟩ := fiber_in_open_square
    (hF.isOpen_compl.inter (isOpen_interior.preimage hπ)) ⟨z, hn, hz ▸ hp⟩
  obtain ⟨w, hw⟩ := surjπ r
  obtain ⟨v, hv, hv'⟩ := interior_subset (hr hw).2
  exact (hr (hv'.trans hw)).1 hv

private theorem lower_bound : ¬ IsLSigmaLeFin A 3 := by
  classical
  rintro ⟨M, tM, hsc, Φ, hcov, hcard, husc⟩
  let B := countableBasis M
  let F (b : B) : Set A := closure (⋃ m ∈ b.val, Φ m)
  let : Countable B := (countable_countableBasis M).to_subtype
  have hF (b : B) : IsClosed (π '' F b) := hπ.isClosedMap _ isClosed_closure
  have hd : Dense (⋂ b : B, (frontier (π '' F b))ᶜ) := dense_iInter_of_isOpen
    (fun _ => isClosed_frontier.isOpen_compl)
    (fun b => interior_eq_empty_iff_dense_compl.1 (interior_frontier (hF b)))
  let V : Set unitInterval := Ioo 0 1
  have hV : V.Nonempty := nonempty_Ioo.2 zero_lt_one
  obtain ⟨p, hp, hpV⟩ := hd.exists_mem_open (isOpen_Ioo.prod isOpen_Ioo) (hV.prod hV)
  obtain ⟨z, hz⟩ := surjπ p
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov ▸ mem_univ z : z ∈ ⋃ m, Φ m)
  have hwhole : π ⁻¹' {p} ⊆ Φ m := by
    intro w hw
    by_contra hn
    have hs : Φ m ⊆ ({w} : Set A)ᶜ := by simpa only [subset_compl_singleton_iff] using hn
    obtain ⟨U, hU, hsub, hclose⟩ := normal_exists_closure_subset
      (hcard m).1.isClosed isClosed_singleton.isOpen_compl hs
    obtain ⟨b, hb, hmb, hbU⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open hsub
      (husc U hU)
    let i : B := ⟨b, hb⟩
    have hzF : z ∈ F i := subset_closure (mem_iUnion₂.2 ⟨m, hmb, hm⟩)
    have hpF : p ∈ π '' F i := ⟨z, hzF, hz⟩
    have hpi : p ∈ interior (π '' F i) := by
      by_contra h
      exact (mem_iInter.1 hp i) ⟨subset_closure hpF, h⟩
    have hwF := fiber_over_interior (F := F i) isClosed_closure hpi hw
    have hi : (⋃ j ∈ b, Φ j) ⊆ U := iUnion₂_subset fun j hj => hbU hj
    exact hclose ((closure_mono hi) hwF) rfl
  have hfour : (π ⁻¹' {p}).ncard = 4 := by
    rw [fibers, ncard_prod, fiber_card hpV.1, fiber_card hpV.2]
  have hle := ncard_le_ncard hwhole (hcard m).2.1
  have hthree := (hcard m).2.2
  omega

/-- The square of Alexandroff's double arrow has finite-valued Lindelöf Σ degree four. -/
theorem proved : LSigmaDoubleArrowSquare := ⟨upper_bound, lower_bound⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4104

end
end _Consolidated_009

-- Source: TbeOp4637.lean
section _Consolidated_010

/-!
# TBE-OP-4637: regular `LΣ(≤ n)`-spaces have countable tightness

Problem 11 of O. Okunev's chapter *`LΣ(κ)`-spaces* in *Open Problems in Topology II*
(E. Pearl, ed.), p. 49, asks whether an `LΣ(n)`-space, for some `n ∈ ω`, can have uncountable
tightness (all spaces there are Tychonoff). The answer is no: every regular `LΣ(≤ n)`-space has
countable tightness.

The proof is by induction on `n`. Let `Φ : M → Set X` be the upper semicontinuous map, `M` second
countable, and let `x ∈ closure A`. The indices `S` of the sets `Φ m` meeting `A` form a second
countable space; choosing a point of `A` in `Φ s` for one `s` in each basic open set of `S` gives
a countable `D₀ ⊆ A`, and upper semicontinuity shows that every `Φ s` with `s ∈ S` meets
`F = closure D₀`. If `x ∉ F`, regularity gives a closed neighbourhood `H` of `x` missing `F`, so
each `Φ s ∩ H` has fewer than `n + 1` points, and the sets `Φ s ∩ H`, together with `{x}`, make
the subspace they cover an `LΣ(≤ n)`-space containing `A ∩ interior H` with `x` in its closure.
The induction hypothesis then finishes the proof.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. O. Okunev and A. Hernández Rendón, *On
`LΣ(n)`-spaces: `G_δ`-points and tightness*, Topology Appl. 157 (2010) 1491–1494, read directly,
prove the answer as their Theorem 9 (p. 1493), stated there as the negative answer to this problem.
Their proof is also by induction on `n`, and its first case likewise restricts to a closed
neighbourhood on which the fibres have fewer points; in the remaining case it builds an uncountable
left-separated sequence in `M`, which the single countable choice of `D₀` above avoids. Not checked
by a human. Not claimed as new.

## Main results

* `countable_tightness`: in a regular `LΣ(≤ n)`-space, a point in the closure of a set is in
  the closure of a countable subset.
* `TbeOp4637.disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4637

open TopologyByExample.OpenProblems GeneralAndOrdered

/-- In a regular `LΣ(≤ n)`-space, every point in the closure of a set `A` is in the closure of a
countable subset of `A`. -/
theorem countable_tightness (n : ℕ) :
    ∀ (X : Type) [TopologicalSpace X] [RegularSpace X], IsLSigmaLeFin X n →
      ∀ (A : Set X) (x : X), x ∈ closure A → ∃ D ⊆ A, D.Countable ∧ x ∈ closure D := by
  induction n with
  | zero =>
    intro X _ _ ⟨M, _, _, Φ, hcov, hfin, _⟩ A x _
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov ▸ mem_univ x)
    have h0 : Φ m = ∅ := (ncard_eq_zero (hfin m).2.1).1 (Nat.le_zero.1 (hfin m).2.2)
    simp only [h0, mem_empty_iff_false] at hm
  | succ n ih =>
    intro X _ _ ⟨M, _, _, Φ, hcov, hfin, husc⟩ A x hx
    let S : Set M := {m | (Φ m ∩ A).Nonempty}
    let f : S → X := fun s => s.property.some
    have hfA : ∀ s : S, f s ∈ Φ s ∩ A := fun s => s.property.some_mem
    have hne : ∀ B ∈ countableBasis S, B.Nonempty := fun B hB =>
      ne_empty_iff_nonempty.1 fun h => empty_notMem_countableBasis S (h ▸ hB)
    choose g hg using hne
    have : Countable (countableBasis S) := (countable_countableBasis S).to_subtype
    let D₀ : Set X := range fun B : countableBasis S => f (g B B.property)
    have hD₀A : D₀ ⊆ A := by rintro _ ⟨B, rfl⟩; exact (hfA _).2
    have hD₀ : D₀.Countable := countable_range _
    by_cases hxF : x ∈ closure D₀
    · exact ⟨D₀, hD₀A, hD₀, hxF⟩
    -- every `Φ s` with `s ∈ S` meets `closure D₀`
    have hmeet : ∀ s : S, (Φ s ∩ closure D₀).Nonempty := by
      intro s
      by_contra h'
      have h : Φ s ⊆ (closure D₀)ᶜ := fun y hy hyF => h' ⟨y, hy, hyF⟩
      have hO : IsOpen ((↑) ⁻¹' {m | Φ m ⊆ (closure D₀)ᶜ} : Set S) :=
        (husc _ isClosed_closure.isOpen_compl).preimage continuous_subtypeVal
      obtain ⟨B, hB, hsB, hBO⟩ := (isBasis_countableBasis S).exists_subset_of_mem_open h hO
      exact hBO (hg B hB) (hfA _).1 (subset_closure ⟨⟨B, hB⟩, rfl⟩)
    obtain ⟨H, hHx, hH, hHF⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.compl_mem_nhds hxF)
    set W := interior H
    have hWH : W ⊆ H := interior_subset
    have hxW : x ∈ closure (W ∩ A) :=
      isOpen_interior.inter_closure ⟨mem_interior_iff_mem_nhds.2 hHx, hx⟩
    have hcard : ∀ s : S, (Φ s ∩ H).ncard ≤ n := fun s => by
      obtain ⟨y, hy, hyF⟩ := hmeet s
      have := ncard_lt_ncard (inter_subset_left.ssubset_of_not_subset fun h => hHF (h hy).2 hyF)
        (hfin s).2.1
      have := (hfin s).2.2
      omega
    have hcov' : W ∩ A ⊆ ⋃ s : S, Φ s ∩ H := fun a ha => by
      obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov ▸ mem_univ a)
      exact mem_iUnion.2 ⟨⟨m, a, hm, ha.2⟩, hm, hWH ha.1⟩
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have : W ∩ A = ∅ := eq_empty_of_subset_empty fun a ha => by
        obtain ⟨s, hs⟩ := mem_iUnion.1 (hcov' ha)
        rwa [(ncard_eq_zero ((hfin s).2.1.subset inter_subset_left)).1 (Nat.le_zero.1 (hcard s))]
          at hs
      simp only [this, isClosed_empty, IsClosed.closure_eq, mem_empty_iff_false] at hxW
    -- the subspace covered by `{x}` and the sets `Φ s ∩ H`
    let Y : Set X := {y | y = x ∨ ∃ s : S, y ∈ Φ s ∩ H}
    have hΦY : ∀ s : S, Φ s ∩ H ⊆ Y := fun s y hy => Or.inr ⟨s, hy⟩
    let x' : Y := ⟨x, Or.inl rfl⟩
    let Φ' : S ⊕ Unit → Set Y
      | .inl s => (↑) ⁻¹' (Φ s ∩ H)
      | .inr _ => {x'}
    have hY : IsLSigmaLeFin Y n := by
      refine ⟨S ⊕ Unit, inferInstance, inferInstance, Φ', ?_, ?_, ?_⟩
      · refine eq_univ_of_forall fun ⟨y, hy⟩ => ?_
        rcases hy with rfl | ⟨s, hs⟩
        · exact mem_iUnion.2 ⟨.inr (), rfl⟩
        · exact mem_iUnion.2 ⟨.inl s, hs⟩
      · rintro (s | _)
        · have hf : (Φ s ∩ H).Finite := (hfin s).2.1.subset inter_subset_left
          have hpf : (((↑) : Y → X) ⁻¹' (Φ s ∩ H)).Finite :=
            hf.preimage Subtype.val_injective.injOn
          refine ⟨hpf.isCompact, hpf, le_trans ?_ (hcard s)⟩
          rw [← ncard_image_of_injective _ Subtype.val_injective]
          exact ncard_le_ncard (image_preimage_subset _ _) hf
        · refine ⟨(finite_singleton x').isCompact, finite_singleton x', ?_⟩
          rw [ncard_singleton]
          exact hn
      · intro U hU
        obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
        refine isOpen_sum_iff.2 ⟨?_, isOpen_discrete _⟩
        convert (husc _ (hO.union hH.isOpen_compl)).preimage continuous_subtypeVal using 1
        ext s
        simp only [mem_preimage, mem_ofPred_eq, Φ']
        constructor
        · intro h y hy
          by_cases hyH : y ∈ H
          · exact Or.inl (h (show (⟨y, hΦY s ⟨hy, hyH⟩⟩ : Y).val ∈ Φ s ∩ H from ⟨hy, hyH⟩))
          · exact Or.inr hyH
        · intro h y hy
          exact (h hy.1).resolve_right (not_not.2 hy.2)
    have hWAY : W ∩ A ⊆ Y := fun a ha => by
      obtain ⟨s, hs⟩ := mem_iUnion.1 (hcov' ha)
      exact hΦY s hs
    have hx' : x' ∈ closure (((↑) : Y → X) ⁻¹' (W ∩ A)) := by
      rw [closure_subtype, Subtype.image_preimage_coe, inter_eq_right.2 hWAY]
      exact hxW
    obtain ⟨D', hD'A, hD', hxD'⟩ := ih Y hY _ x' hx'
    refine ⟨(↑) '' D', ?_, hD'.image _, closure_subtype.1 hxD'⟩
    rintro _ ⟨y, hy, rfl⟩
    exact (hD'A hy).2

/-- The answer to Problem 11: no Tychonoff `LΣ(≤ n)`-space has uncountable tightness. -/
theorem disproved : ¬ LSigmaCountableTightness := by
  rintro ⟨X, _, n, _, hL, hlt⟩
  refine hlt.not_ge (csInf_le' fun A x hx => ?_)
  obtain ⟨D, hDA, hD, hxD⟩ := countable_tightness n X hL A x hx
  exact ⟨D, hDA, le_aleph0_iff_set_countable.2 hD, hxD⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4637

end
end _Consolidated_010

-- Source: TbeOp4722.lean
section _Consolidated_011

/-!
# TBE-OP-4722: a nonseparable GO-space with a dense Lindelöf subspace off the diagonal

We prove `disproved : ¬ BennettLutzerGODenseLindelofOffDiagonal`, the first part of Bennett and
Lutzer's Question 11 in *Open Problems in Topology II* (Ch. 1, p. 5): a GO-space `X` such that
`X² \ Δ` has a dense Lindelöf subspace need not be separable.

The example is the lexicographic product `[0, 1] ×ₗ {0, 1, 2}` with its order topology, a compact
LOTS. Each middle point `(t, 1)` is isolated, so the space is not separable. Let `π` be the
projection to `[0, 1]`. The pairs `(x, y)` with `π x ≠ π y` form a σ-compact set (the union of the
compact sets `|π x - π y| ≥ 1 / (n + 1)`); adding the finitely many distinct pairs in the fibres
over `0` and `1` gives a σ-compact, hence Lindelöf, subspace of `X² \ Δ`. It is dense: if an open
rectangle around a pair of distinct points misses it, `π` is constant on both sides with an interior
value `t`, and only the isolated point `(t, 1)` has a neighbourhood inside its fibre, so both points
would equal `(t, 1)`. The answer is elementary for the question as printed; the second part of the
question, about Souslin spaces, is not addressed.

The example and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

open Set Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4722

private abbrev Arrow := unitInterval ×ₗ Fin 3

private instance : TopologicalSpace Arrow := Preorder.topology _
private instance : OrderTopology Arrow := ⟨rfl⟩

private abbrev base (p : Arrow) : unitInterval := (ofLex p).1

private theorem continuous_base : Continuous base :=
  monotone_fst_ofLex.continuous_of_surjective fun x ↦ ⟨toLex (x, 0), rfl⟩

private abbrev Off := {p : Arrow × Arrow // p.1 ≠ p.2}

private def different : Set (Arrow × Arrow) := {p | base p.1 ≠ base p.2}

private def ends : Set (Arrow × Arrow) :=
  {p | p.1 ≠ p.2 ∧ base p.1 = base p.2 ∧ (base p.1 = 0 ∨ base p.1 = 1)}

private def witness : Set Off := Subtype.val ⁻¹' (different ∪ ends)

private theorem sigmaCompact_different : IsSigmaCompact different := by
  let d (p : Arrow × Arrow) := dist (base p.1) (base p.2)
  have hd : Continuous d :=
    (continuous_base.comp continuous_fst).dist (continuous_base.comp continuous_snd)
  let K (n : ℕ) : Set (Arrow × Arrow) := {p | 1 / (n + 1 : ℝ) ≤ d p}
  have hK (n) : IsCompact (K n) := (isClosed_le continuous_const hd).isCompact
  refine ⟨K, hK, ?_⟩
  ext p
  simp only [mem_iUnion, K, different, mem_ofPred_eq]
  constructor
  · rintro ⟨n, hn⟩
    exact dist_pos.mp (lt_of_lt_of_le (by positivity) hn)
  · intro hp
    exact (exists_nat_one_div_lt (dist_pos.mpr hp)).imp fun _ hn ↦ hn.le

private theorem finite_ends : ends.Finite := by
  let points (t : unitInterval) : Set Arrow := range fun i : Fin 3 ↦ toLex (t, i)
  have hpoints (t) : (points t).Finite := finite_range _
  let E := points 0 ∪ points 1
  have hE : E.Finite := (hpoints 0).union (hpoints 1)
  apply (hE.prod hE).subset
  rintro ⟨x, y⟩ ⟨_, hxy, h | h⟩
  · exact ⟨Or.inl ⟨_, Prod.ext (by exact h.symm) rfl⟩,
      Or.inl ⟨_, Prod.ext (by exact h.symm.trans hxy) rfl⟩⟩
  · exact ⟨Or.inr ⟨_, Prod.ext (by exact h.symm) rfl⟩,
      Or.inr ⟨_, Prod.ext (by exact h.symm.trans hxy) rfl⟩⟩

private theorem lindelof_witness : LindelofSpace witness := by
  have sub : different ∪ ends ⊆ {p : Arrow × Arrow | p.1 ≠ p.2} := by
    rintro p (h | h)
    · exact fun e ↦ h (congrArg base e)
    · exact h.1
  have hr : different ∪ ends ⊆ range (Subtype.val : Off → Arrow × Arrow) :=
    fun {p} hp ↦ ⟨⟨p, sub hp⟩, rfl⟩
  have : SigmaCompactSpace witness := by
    apply isSigmaCompact_iff_sigmaCompactSpace.mp
    rw [Subtype.isSigmaCompact_iff, witness, image_preimage_eq_inter_range, inter_eq_left.mpr hr]
    obtain ⟨K, hK, hcov⟩ := sigmaCompact_different
    exact ⟨fun n ↦ K n ∪ ends, fun n ↦ (hK n).union finite_ends.isCompact,
      by rw [← iUnion_union, hcov]⟩
  infer_instance

private theorem middle_of_constant {p : Arrow} {U : Set Arrow} (hU : U ∈ 𝓝 p)
    (h0 : 0 < base p) (h1 : base p < 1) (hc : ∀ q ∈ U, base q = base p) :
    (ofLex p).2 = 1 := by
  obtain ⟨⟨x, i⟩, rfl⟩ := toLex.surjective p
  change i = 1
  fin_cases i
  · obtain ⟨l, hl, hsub⟩ := exists_Ioc_subset_of_mem_nhds hU
      ⟨toLex (0, 0), toLex_lt_toLex.mpr (Or.inl h0)⟩
    have hleft : base l < x := (lt_iff.mp hl).resolve_right (by simp)
    obtain ⟨z, hlz, hzx⟩ := exists_between hleft
    have hm : toLex (z, (0 : Fin 3)) ∈ U :=
      hsub ⟨lt_iff.mpr (Or.inl hlz), (toLex_lt_toLex.mpr (Or.inl hzx)).le⟩
    exact (hzx.ne (hc _ hm)).elim
  · rfl
  · obtain ⟨r, hr, hsub⟩ := exists_Ico_subset_of_mem_nhds hU
      ⟨toLex (1, 2), toLex_lt_toLex.mpr (Or.inl h1)⟩
    have hright : x < base r := (lt_iff.mp hr).resolve_right (by
      rintro ⟨_, hi⟩
      exact (not_lt_of_ge (Fin.le_last _)) hi)
    obtain ⟨z, hxz, hzr⟩ := exists_between hright
    have hm : toLex (z, (0 : Fin 3)) ∈ U :=
      hsub ⟨(toLex_lt_toLex.mpr (Or.inl hxz)).le, lt_iff.mpr (Or.inl hzr)⟩
    exact (hxz.ne' (hc _ hm)).elim

private theorem dense_witness : Dense witness := by
  apply dense_iff_inter_open.mpr
  rintro O hO ⟨⟨⟨x, y⟩, hxy⟩, hp⟩
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨U, V, hU, hV, hx, hy, hsub⟩ := isOpen_prod_iff.mp hW x y hp
  by_contra hn
  have miss {a b : Arrow} (ha : a ∈ U) (hb : b ∈ V) (hab : a ≠ b) :
      (a, b) ∉ different ∪ ends := fun hd ↦ hn ⟨⟨(a, b), hab⟩, hsub ⟨ha, hb⟩, hd⟩
  have same {a b : Arrow} (ha : a ∈ U) (hb : b ∈ V) : base a = base b := by
    by_contra h
    exact miss ha hb (fun e ↦ h (congrArg base e)) (Or.inl h)
  have he := same hx hy
  have interior : base x ≠ 0 ∧ base x ≠ 1 := by
    constructor <;> intro h
    · exact miss hx hy hxy (Or.inr ⟨hxy, he, Or.inl h⟩)
    · exact miss hx hy hxy (Or.inr ⟨hxy, he, Or.inr h⟩)
  have h0 : 0 < base x := lt_of_le_of_ne unitInterval.nonneg' interior.1.symm
  have h1 : base x < 1 := lt_of_le_of_ne unitInterval.le_one' interior.2
  have mx := middle_of_constant (hU.mem_nhds hx) h0 h1 fun a ha ↦ (same ha hy).trans he.symm
  have my := middle_of_constant (hV.mem_nhds hy) (he ▸ h0) (he ▸ h1)
    fun b hb ↦ (same hx hb).symm.trans he
  exact hxy (ofLex.injective (Prod.ext he (mx.trans my.symm)))

/-- The triple arrow is a nonseparable ordered space with a dense Lindelöf subspace
in the complement of the diagonal of its square. -/
public theorem disproved : ¬ GeneralAndOrdered.BennettLutzerGODenseLindelofOffDiagonal := by
  intro h
  have hgo : IsGOSpace Arrow :=
    ⟨inferInstance, inferInstance, _, isTopologicalBasis_isOpen_ordConnected, fun _ hU ↦ hU.2⟩
  exact ProdLex.not_separableSpace (show (0 : Fin 3) < 1 by decide)
    (show (1 : Fin 3) < 2 by decide) (h Arrow hgo ⟨witness, dense_witness, lindelof_witness⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp4722

end _Consolidated_011

-- Source: TbeOp4756/JonesA.lean
section _Consolidated_012

/-!
# Matveev's `(a)`-version of Jones's lemma

A separable space with property `(a)` has no closed discrete subset of cardinality at least the
continuum (`mk_lt_continuum_of_hasPropertyA`).

The argument is the proof of Theorem 4.1 (the relative version of Matveev's `(a)`-Jones lemma)
in S. Gomes da Silva, *Closed discrete subsets of separable spaces and relative versions of
normality, countable paracompactness and property (a)*, Comment. Math. Univ. Carolin. 52 (2011),
no. 3, 435–444, specialised to spaces with property `(a)`. Fix a countable dense set `D` and a
closed discrete set `H` with `|H| ≥ 𝔠`, which after removing `D` misses `D`. Index the subsets
of `D` that are closed and discrete in `X` by the points `x ∈ H` as `G x`, and cover `X` by
`X \ H` and the open sets `U x = X \ ((H \ {x}) ∪ G x)`. Each `x ∈ H` lies in no member of the
cover other than `U x`, which misses `G x`; so no closed discrete subset of `D` has star equal to
the whole space. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4756

open TopologyByExample.OpenProblems.GeneralAndOrdered

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every subset of a closed discrete set is closed. -/
theorem isClosed_of_subset_of_isDiscrete {H A : Set X} (hHc : IsClosed H) (hHd : IsDiscrete H)
    (hAH : A ⊆ H) : IsClosed A := by
  have := isDiscrete_iff_discreteTopology.1 hHd
  have h := hHc.isClosedMap_subtypeVal _ (isClosed_discrete (Subtype.val ⁻¹' A : Set H))
  rwa [image_preimage_eq_of_subset (by simpa using hAH)] at h

/-- **Matveev's `(a)`-Jones lemma.** In a separable space with property `(a)`, every closed
discrete subset has cardinality less than the continuum. -/
theorem mk_lt_continuum_of_hasPropertyA [SeparableSpace X] (ha : HasPropertyA X) {H : Set X}
    (hHc : IsClosed H) (hHd : IsDiscrete H) : #H < 𝔠 := by
  classical
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  by_contra hlt
  push Not at hlt
  have hDle : #D ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 hDc.to_subtype
  -- Remove `D` from `H`.
  set H' : Set X := H \ D with hH'
  have hH'c : IsClosed H' := isClosed_of_subset_of_isDiscrete hHc hHd sdiff_subset
  have hH'big : 𝔠 ≤ #H' := by
    by_contra h
    push Not at h
    have hsub : H ⊆ H' ∪ D := fun x hx ↦ by
      by_cases hxD : x ∈ D
      · exact Or.inr hxD
      · exact Or.inl ⟨hx, hxD⟩
    have : #H < 𝔠 := (Cardinal.mk_le_mk_of_subset hsub).trans_lt
      ((Cardinal.mk_union_le _ _).trans_lt
        (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum h
          (hDle.trans_lt Cardinal.aleph0_lt_continuum)))
    exact this.not_ge hlt
  -- The closed discrete subsets of `D`.
  let 𝒮 : Set (Set X) := {G | G ⊆ D ∧ IsClosed G ∧ IsDiscrete G}
  have h𝒮 : #𝒮 ≤ #H' := by
    refine le_trans ?_ hH'big
    have hinj : Function.Injective fun G : 𝒮 ↦ (Subtype.val ⁻¹' G.val : Set D) := by
      intro G G' h
      apply Subtype.ext
      have e1 := image_preimage_eq_of_subset (f := (Subtype.val : D → X))
        (s := G.val) (by simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using G.property.1)
      have e2 := image_preimage_eq_of_subset (f := (Subtype.val : D → X))
        (s := G'.val) (by simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using G'.property.1)
      rw [← e1, ← e2]
      exact congrArg _ h
    calc #𝒮 ≤ #(Set D) := Cardinal.mk_le_of_injective hinj
      _ = 2 ^ #D := Cardinal.mk_set
      _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero hDle
      _ = 𝔠 := Cardinal.two_power_aleph0
  have h𝒮ne : Nonempty 𝒮 := ⟨⟨∅, empty_subset _, isClosed_empty,
    isDiscrete_iff_discreteTopology.2 inferInstance⟩⟩
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.1 h𝒮
  let g : H' → 𝒮 := Function.invFun e
  have hg : Function.Surjective g := Function.invFun_surjective e.injective
  let U : H' → Set X := fun x ↦ ((H' \ {x.val}) ∪ (g x).val)ᶜ
  let 𝒰 : Set (Set X) := insert H'ᶜ (range U)
  have hopen : ∀ V ∈ 𝒰, IsOpen V := by
    rintro V (rfl | ⟨x, rfl⟩)
    · exact hH'c.isOpen_compl
    · exact ((isClosed_of_subset_of_isDiscrete hHc hHd
        (sdiff_subset.trans sdiff_subset)).union (g x).property.2.1).isOpen_compl
  have hcover : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ H'
    · refine mem_sUnion.2 ⟨U ⟨y, hy⟩, Or.inr ⟨_, rfl⟩, ?_⟩
      rintro (⟨-, hne⟩ | hyG)
      · exact hne rfl
      · exact hy.2 ((g ⟨y, hy⟩).property.1 hyG)
    · exact mem_sUnion.2 ⟨H'ᶜ, Or.inl rfl, hy⟩
  obtain ⟨E, hED, hEc, hEd, hstar⟩ := ha 𝒰 hopen hcover D hDd
  obtain ⟨z, hz⟩ := hg ⟨E, hED, hEc, hEd⟩
  have hzE : (g z).val = E := congrArg Subtype.val hz
  have hzmem : z.val ∈ starSet E 𝒰 := hstar.symm ▸ mem_univ _
  obtain ⟨V, ⟨hV, hEV⟩, hzV⟩ := mem_sUnion.1 hzmem
  rcases hV with rfl | ⟨x, rfl⟩
  · exact hzV z.property
  · have hxz : x = z := by
      by_contra hne
      exact hzV (Or.inl ⟨z.property, fun h ↦ hne (Subtype.ext h.symm)⟩)
    subst hxz
    obtain ⟨w, hwE, hwU⟩ := hEV
    exact hwU (Or.inr (hzE ▸ hwE))

end TopologyByExample.OpenProblems.Solutions.TbeOp4756

end
end _Consolidated_012

-- Source: TbeOp4756/PsiPropertyA.lean
section _Consolidated_013

/-!
# Property `(a)` for Ψ-spaces of size `ℵ₁` under `MA(ℵ₁)`

For an almost disjoint family `𝒜` of infinite subsets of `ℕ` with `#𝒜 ≤ ℵ₁`, Martin's axiom for
`ℵ₁` makes the Ψ-space `PsiSpace 𝒜` satisfy Matveev's property `(a)`: for every open cover `𝒰`
and every dense set `D` there is a closed discrete `E ⊆ D` whose star with respect to `𝒰` is the
whole space.

The combinatorial core (`exists_finite_inter_and_meets`) is a set `C ⊆ ℕ` that is almost
disjoint from every member `a` of `𝒜` and still meets a prescribed cofinite part `T a` of each
member. It comes from a `σ`-centred forcing whose conditions are a finite set of naturals and a
finite subfamily of `𝒜`, each member of which the finite set already meets inside `T`; a stronger
condition may add only numbers outside the members of the subfamily.

## Main results

* `exists_finite_inter_and_meets`: the combinatorial core, from `MA(ℵ₁)`.
* `hasPropertyA_psiSpace`: under `MA(ℵ₁)`, `PsiSpace 𝒜` has property `(a)` when `#𝒜 ≤ ℵ₁`.
* `exists_almostDisjointFamily_mk_eq_aleph_one`: an almost disjoint family of size `ℵ₁` (in ZFC).

## References

That `Ψ(𝒜)` has property `(a)` whenever `|𝒜| < 𝔭` is Proposition 1.3 of S. Gomes da Silva,
*Closed discrete subsets of separable spaces and relative versions of normality, countable
paracompactness and property (a)*, Comment. Math. Univ. Carolin. 52 (2011), no. 3, 435–444,
where it is quoted from the literature without proof. The direct forcing argument here, for
`|𝒜| ≤ ℵ₁` under `MA(ℵ₁)`, is the agents' own and has not been checked by a human; it is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4756

open TopologyByExample.SetTheory TopologyByExample.OpenProblems.GeneralAndOrdered

variable {𝒜 : Set (Set ℕ)}

/-- Conditions of the forcing: a finite set of naturals `s` and a finite subfamily `F` of `𝒜`,
such that `s` meets `T a` for every `a ∈ F`. -/
structure MeetCond (𝒜 : Set (Set ℕ)) (T : 𝒜 → Set ℕ) where
  /-- The finite approximation of the generic set. -/
  s : Finset ℕ
  /-- The members of `𝒜` that the generic set must henceforth avoid. -/
  F : Finset 𝒜
  /-- The approximation already meets `T a` for each promised member `a`. -/
  meets : ∀ a ∈ F, ((s : Set ℕ) ∩ T a).Nonempty

/-- A condition `q` extends `p` when it enlarges both parts and adds only numbers lying outside
every member of `p`'s subfamily. -/
instance (T : 𝒜 → Set ℕ) : Preorder (MeetCond 𝒜 T) where
  le p q := p.s ⊆ q.s ∧ p.F ⊆ q.F ∧ ∀ n ∈ q.s, n ∉ p.s → ∀ a ∈ p.F, n ∉ (a : Set ℕ)
  le_refl _ := ⟨subset_rfl, subset_rfl, fun _ hn hn' ↦ absurd hn hn'⟩
  le_trans _ q _ h1 h2 :=
    ⟨h1.1.trans h2.1, h1.2.1.trans h2.2.1, fun n hn hnp a ha ↦ by
      by_cases hnq : n ∈ q.s
      · exact h1.2.2 n hnq hnp a ha
      · exact h2.2.2 n hn hnq a (h1.2.1 ha)⟩

instance (T : 𝒜 → Set ℕ) : Nonempty (MeetCond 𝒜 T) :=
  ⟨⟨∅, ∅, fun a ha ↦ absurd ha (Finset.notMem_empty a)⟩⟩

/-- The forcing is `σ`-centred: conditions with the same finite set are compatible. -/
theorem meetCond_sigmaCentred (T : 𝒜 → Set ℕ) : IsSigmaCentred (MeetCond 𝒜 T) := by
  classical
  refine ⟨range (fun s : Finset ℕ ↦ {p : MeetCond 𝒜 T | p.s = s}), countable_range _, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩ G hG
    have hqs : ∀ q ∈ G, q.s = s := fun q hq ↦ hG (Finset.mem_coe.2 hq)
    refine ⟨⟨s, G.biUnion (fun q ↦ q.F), fun a ha ↦ ?_⟩, fun q hq ↦
      ⟨(hqs q hq).subset, Finset.subset_biUnion_of_mem _ hq, ?_⟩⟩
    · obtain ⟨q, hq, haq⟩ := Finset.mem_biUnion.1 ha
      simpa only [hqs q hq] using q.meets a haq
    · intro m hm hmq _ _; exact (hmq (by rw [hqs q hq]; exact hm)).elim
  · exact eq_univ_of_forall fun p ↦
      mem_sUnion.2 ⟨{q : MeetCond 𝒜 T | q.s = p.s}, ⟨p.s, rfl⟩, rfl⟩

/-- **The combinatorial core.** Under `MA(ℵ₁)`, for an almost disjoint family `𝒜` with
`#𝒜 ≤ ℵ₁` and cofinite parts `T a` of its members, there is a set of naturals almost disjoint
from every member `a` and meeting every `T a`. -/
theorem exists_finite_inter_and_meets (hMA : MartinsAxiomKappa ℵ₁)
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hcard : #𝒜 ≤ ℵ₁) (T : 𝒜 → Set ℕ)
    (hT : ∀ a : 𝒜, ((a : Set ℕ) \ T a).Finite) :
    ∃ C : Set ℕ, ∀ a : 𝒜, (C ∩ a).Finite ∧ (C ∩ T a).Nonempty := by
  classical
  let D : Set (Set (MeetCond 𝒜 T)) := range (fun a : 𝒜 ↦ {p : MeetCond 𝒜 T | a ∈ p.F})
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨a, rfl⟩
    refine ⟨fun p q hpq hp ↦ hpq.2.1 hp, fun p ↦ ?_⟩
    by_cases hap : a ∈ p.F
    · exact ⟨p, hap, le_rfl⟩
    -- Choose `n ∈ T a` outside every member of `p.F`.
    have hfin : (((a : Set ℕ) \ T a) ∪ ⋃ b ∈ p.F, ((a : Set ℕ) ∩ b)).Finite := by
      refine (hT a).union (p.F.finite_toSet.biUnion fun b hb ↦ ?_)
      have hba : b ≠ a := fun h ↦ hap (h ▸ hb)
      exact h𝒜.finite_inter a.property b.property fun h ↦ hba (Subtype.ext h.symm)
    obtain ⟨n, hna, hn⟩ := ((h𝒜.infinite_members a a.property).sdiff hfin).nonempty
    have hnT : n ∈ T a := by
      by_contra h; exact hn (Or.inl ⟨hna, h⟩)
    have hnb : ∀ b ∈ p.F, n ∉ (b : Set ℕ) := fun b hb hnb ↦
      hn (Or.inr (mem_iUnion₂.2 ⟨b, hb, hna, hnb⟩))
    refine ⟨⟨insert n p.s, insert a p.F, fun b hb ↦ ?_⟩, Finset.mem_insert_self _ _,
      Finset.subset_insert _ _, Finset.subset_insert _ _, fun m hm hmp b hb ↦ ?_⟩
    · rcases Finset.mem_insert.1 hb with rfl | hb
      · exact ⟨n, by simp only [Finset.coe_insert, mem_insert_iff, SetLike.mem_coe, true_or], hnT⟩
      · obtain ⟨k, hk, hkT⟩ := p.meets b hb
        exact ⟨k, by simp [Finset.mem_coe.1 hk], hkT⟩
    · rcases Finset.mem_insert.1 hm with rfl | hm
      · exact hnb b hb
      · exact (hmp hm).elim
  have hDcard : #D ≤ ℵ₁ := Cardinal.mk_range_le.trans hcard
  obtain ⟨G, ⟨-, hGdir, -⟩, hmeet⟩ :=
    hMA (MeetCond 𝒜 T) (isSigmaCentred_ccc (meetCond_sigmaCentred T)) D hD hDcard
  refine ⟨{n | ∃ p ∈ G, n ∈ p.s}, fun a ↦ ?_⟩
  obtain ⟨p, hpG, hpa⟩ := hmeet _ ⟨a, rfl⟩
  constructor
  · refine p.s.finite_toSet.subset fun n ⟨⟨r, hrG, hnr⟩, hna⟩ ↦ ?_
    by_contra hnp
    obtain ⟨q, -, hpq, hrq⟩ := hGdir p hpG r hrG
    exact hpq.2.2 n (hrq.1 hnr) (fun h ↦ hnp (Finset.mem_coe.2 h)) a hpa hna
  · obtain ⟨n, hn, hnT⟩ := p.meets a hpa
    exact ⟨n, ⟨p, hpG, hn⟩, hnT⟩

/-- **Property `(a)` for small Ψ-spaces under `MA(ℵ₁)`.** If `𝒜` is an almost disjoint family
with `#𝒜 ≤ ℵ₁`, then under `MA(ℵ₁)` the space `PsiSpace 𝒜` has property `(a)`. -/
theorem hasPropertyA_psiSpace (hMA : MartinsAxiomKappa ℵ₁) (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hcard : #𝒜 ≤ ℵ₁) : HasPropertyA (PsiSpace 𝒜) := by
  classical
  intro 𝒰 hopen hcover D hD
  have hcov : ∀ x : PsiSpace 𝒜, ∃ U ∈ 𝒰, x ∈ U := fun x ↦
    mem_sUnion.1 (hcover.symm ▸ mem_univ x)
  choose U hU𝒰 haU using fun a : 𝒜 ↦ hcov (PsiSpace.point a)
  obtain ⟨C, hC⟩ := exists_finite_inter_and_meets hMA h𝒜 hcard
    (fun a ↦ PsiSpace.nat ⁻¹' U a) (fun a ↦ hopen _ (hU𝒰 a) a (haU a))
  let W : Set ℕ := {n | ∀ a : 𝒜, PsiSpace.nat n ∉ U a}
  let E : Set (PsiSpace 𝒜) := PsiSpace.nat '' (C ∪ W)
  have hmemE : ∀ n, PsiSpace.nat n ∈ E ↔ n ∈ C ∪ W := fun n ↦
    ⟨fun ⟨m, hm, hmn⟩ ↦ PsiSpace.nat.inj hmn ▸ hm, fun h ↦ ⟨n, h, rfl⟩⟩
  -- Each `U a` meets `E`.
  have hUE : ∀ a : 𝒜, (E ∩ U a).Nonempty := fun a ↦ by
    obtain ⟨n, hnC, hnU⟩ := (hC a).2
    exact ⟨PsiSpace.nat n, ⟨n, Or.inl hnC, rfl⟩, hnU⟩
  refine ⟨E, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨n, -, rfl⟩
    obtain ⟨y, hy, hyD⟩ := hD.inter_open_nonempty {PsiSpace.nat n}
      (PsiSpace.isOpen_singleton_nat n) ⟨_, rfl⟩
    exact (mem_singleton_iff.1 hy) ▸ hyD
  · rw [← isOpen_compl_iff, PsiSpace.isOpen_iff]
    intro a _
    refine ((hC a).1.union ((hopen _ (hU𝒰 a) a (haU a)))).subset ?_
    rintro n ⟨hna, hnE⟩
    have hnE' : n ∈ C ∪ W := (hmemE n).1 (not_not.1 hnE)
    rcases hnE' with hnC | hnW
    · exact Or.inl ⟨hnC, hna⟩
    · exact Or.inr ⟨hna, hnW a⟩
  · refine isDiscrete_iff_discreteTopology.2 (discreteTopology_iff_isOpen_singleton.2 ?_)
    rintro ⟨_, n, -, rfl⟩
    have := (PsiSpace.isOpen_singleton_nat (𝒜 := 𝒜) n).preimage
      (continuous_subtypeVal (p := (· ∈ E)))
    convert this using 1
    ext ⟨y, hy⟩
    simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage]
  · refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | point a => exact mem_sUnion.2 ⟨U a, ⟨hU𝒰 a, hUE a⟩, haU a⟩
    | nat n =>
      by_cases hnW : n ∈ W
      · obtain ⟨V, hV, hnV⟩ := hcov (PsiSpace.nat n)
        exact mem_sUnion.2 ⟨V, ⟨hV, PsiSpace.nat n, (hmemE n).2 (Or.inr hnW), hnV⟩, hnV⟩
      · obtain ⟨a, ha⟩ : ∃ a : 𝒜, PsiSpace.nat n ∈ U a := by
          by_contra h; push Not at h; exact hnW h
        exact mem_sUnion.2 ⟨U a, ⟨hU𝒰 a, hUE a⟩, ha⟩

/-- There is an almost disjoint family of infinite subsets of `ℕ` of cardinality exactly `ℵ₁`:
a subfamily of the continuum-sized family of binary-branch codes. -/
theorem exists_almostDisjointFamily_mk_eq_aleph_one :
    ∃ 𝒜 : Set (Set ℕ), IsAlmostDisjointFamily 𝒜 ∧ #𝒜 = ℵ₁ := by
  have hc : #binaryBranchFamily = 𝔠 := by
    rw [binaryBranchFamily, Cardinal.mk_range_eq _ injective_binaryBranch]
    simp only [Cardinal.mk_pi, Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
        Cardinal.prod_const, Cardinal.lift_eq_id, id_eq, Cardinal.mk_eq_aleph0,
        Cardinal.two_power_aleph0]
  obtain ⟨𝒜, h𝒜, hcard⟩ := Cardinal.le_mk_iff_exists_subset.1
    (hc.symm ▸ Cardinal.aleph_one_le_continuum : ℵ₁ ≤ #binaryBranchFamily)
  exact ⟨𝒜, ⟨fun A hA ↦ almostDisjoint_binaryBranchFamily.infinite_members A (h𝒜 hA),
    almostDisjoint_binaryBranchFamily.finite_inter.mono h𝒜⟩, hcard⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4756

end
end _Consolidated_013

-- Source: LSigmaGroup/Network.lean
section _Consolidated_014

/-!
# Lindelöfness and networks for images of upper semicontinuous finite-valued maps

Let `Φ : M → Set X` be an upper semicontinuous map from a second-countable space `M` whose values
are finite and cover `X`.

* Every cover of `X` by open neighbourhoods `U x ∋ x` has a countable subcover
  (`exists_countable_cover`); in particular `X` is Lindelöf.
* If a countable family `𝒲` of subsets of `X` separates points in the sense that for `x ≠ y` some
  `W ∈ 𝒲` contains `x` and has `y` outside its closure, then `X` has a countable network
  (`exists_countable_network`): the finite intersections of members of `𝒲`, each intersected with
  the union of the values of `Φ` over a basic open set of `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.LSigmaGroup

universe u v

variable {X : Type u} [TopologicalSpace X] {M : Type v} [TopologicalSpace M]
  [SecondCountableTopology M] {Φ : M → Set X}

/-- **Lindelöfness.** A cover of `X` by open neighbourhoods `U x ∋ x` has a countable
subcover. -/
theorem exists_countable_cover (hcover : ⋃ m, Φ m = univ) (hfin : ∀ m, (Φ m).Finite)
    (husc : ∀ U : Set X, IsOpen U → IsOpen {m | Φ m ⊆ U}) (U : X → Set X)
    (hUo : ∀ x, IsOpen (U x)) (hxU : ∀ x, x ∈ U x) :
    ∃ S : Set X, S.Countable ∧ ⋃ s ∈ S, U s = univ := by
  let V : M → Set X := fun m => ⋃ y ∈ Φ m, U y
  have hVo : ∀ m, IsOpen (V m) := fun m => isOpen_biUnion fun y _ => hUo y
  obtain ⟨r, hr, hrcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun m => {m' | Φ m' ⊆ V m}) (fun m => husc _ (hVo m))
    (fun m _ => mem_iUnion.2 ⟨m, fun y hy => mem_biUnion hy (hxU y)⟩)
  refine ⟨⋃ m ∈ r, Φ m, hr.biUnion fun m _ => (hfin m).countable, eq_univ_of_forall fun x => ?_⟩
  have hx : x ∈ ⋃ m, Φ m := hcover ▸ mem_univ x
  obtain ⟨m', hm'⟩ := mem_iUnion.1 hx
  obtain ⟨m, hmr, hm⟩ := mem_iUnion₂.1 (hrcov (mem_univ m'))
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hm hm')
  exact mem_biUnion (mem_biUnion hmr hy) hxy

/-- **Network from a separating family.** If a countable family `𝒲` of subsets of `X` is such
that for all `x ≠ y` some `W ∈ 𝒲` contains `x` and has `y` outside its closure, then `X` has a
countable network. -/
theorem exists_countable_network (hcover : ⋃ m, Φ m = univ) (hfin : ∀ m, (Φ m).Finite)
    (husc : ∀ U : Set X, IsOpen U → IsOpen {m | Φ m ⊆ U}) {𝒲 : Set (Set X)}
    (h𝒲 : 𝒲.Countable) (hsep : ∀ x y, x ≠ y → ∃ W ∈ 𝒲, x ∈ W ∧ y ∉ closure W) :
    ∃ 𝒩 : Set (Set X), 𝒩.Countable ∧ IsNetwork 𝒩 := by
  refine ⟨image2 (fun s B => ⋂₀ s ∩ ⋃ m ∈ B, Φ m) {s | s.Finite ∧ s ⊆ 𝒲} (countableBasis M),
    (countable_ofPred_finite_subset h𝒲).image2 (countable_countableBasis M) _, ?_⟩
  intro O hO x hxO
  have hx : x ∈ ⋃ m, Φ m := hcover ▸ mem_univ x
  obtain ⟨m, hxm⟩ := mem_iUnion.1 hx
  choose! Wf hWf using (fun y hy => hsep x y hy : ∀ y, x ≠ y → ∃ W ∈ 𝒲, x ∈ W ∧ y ∉ closure W)
  set s : Set (Set X) := Wf '' (Φ m \ {x}) with hs
  have hs𝒲 : s ⊆ 𝒲 := by
    rintro _ ⟨y, hy, rfl⟩
    exact (hWf y fun h => hy.2 h.symm).1
  have hsfin : s.Finite := ((hfin m).sdiff).image _
  have hxW : x ∈ ⋂₀ s := by
    rintro _ ⟨y, hy, rfl⟩
    exact (hWf y fun h => hy.2 h.symm).2.1
  have hV : IsOpen (O ∪ (closure (⋂₀ s))ᶜ) := hO.union isClosed_closure.isOpen_compl
  obtain ⟨B, hB, hmB, hBU⟩ := exists_basis_of_usc husc hV (m := m) fun y hy => by
    by_cases hyx : y = x
    · exact Or.inl (hyx ▸ hxO)
    · refine Or.inr fun hcl => (hWf y (Ne.symm hyx)).2.2 ?_
      have hsub : ⋂₀ s ⊆ Wf y :=
        sInter_subset_of_mem (mem_image_of_mem Wf (show y ∈ Φ m \ {x} from ⟨hy, hyx⟩))
      exact closure_mono hsub hcl
  refine ⟨_, mem_image2_of_mem ⟨hsfin, hs𝒲⟩ hB, ⟨hxW, mem_biUnion hmB hxm⟩, ?_⟩
  rintro z ⟨hzW, hz⟩
  obtain ⟨m', hm'B, hzm'⟩ := mem_iUnion₂.1 hz
  rcases hBU m' hm'B hzm' with h | h
  · exact h
  · exact absurd (subset_closure hzW) h

end TopologyByExample.OpenProblems.Solutions.LSigmaGroup

end
end _Consolidated_014

-- Source: TbeOp4756.lean
section _Consolidated_015

/-!
# TBE-OP-4756: separable `(a)`-spaces with an uncountable closed discrete subset

TBE-OP-4756 (Bonanzinga and Matveev, in *Open Problems in Topology II*, Ch. 2, Question 9) asks
whether there is a separable Tychonoff space with Matveev's property `(a)` containing an
uncountable closed discrete subset. This file packages a `SplitByConsistentHypotheses`
certificate with positive hypothesis Martin's axiom for `ℵ₁` and negative hypothesis the
continuum hypothesis.

* Under `MA(ℵ₁)`, the Ψ-space of an almost disjoint family of size `ℵ₁` is such a space
  (`of_maAlephOne`): it is Hausdorff, zero-dimensional and separable, its added points form an
  uncountable closed discrete set, and it has property `(a)` (`hasPropertyA_psiSpace`).
* Under CH there is no such space (`not_of_ch`): in a separable space with property `(a)` every
  closed discrete set has cardinality below `𝔠 = ℵ₁` (`mk_lt_continuum_of_hasPropertyA`), so it is
  countable.
* Both hypotheses are certified consistent with ZFC, as set-theoretic sentences faithful to the
  Lean propositions when read in the ambient universe `ZFSet.{0}` (`split`).

What the certificate licenses is exactly this: the statement holds under `MA(ℵ₁)` and fails under
CH, and each of the two hypotheses is certified consistent with ZFC. It is **not** a proof that
any set-theoretic sentence expressing the statement is independent of ZFC: the two implications
are theorems of Lean's type theory about Lean's one universe, not derivations in ZFC. Nor does it
show that Lean leaves the statement undecided, since a sentence true in a countable transitive
model can fail in `ZFSet.{0}`.

The question as posed in the source asks more: whether it is consistent with `2^ℵ₀ < 2^ℵ₁` that
a separable `(a)`-space contains an uncountable closed discrete subspace. The catalogue
statement `BonanzingaMatveevSeparablePropertyAUncountableClosedDiscrete` has since been updated
to include that hypothesis; the certificate here (`split`) applies only to the unconstrained
existence statement `UnconstrainedStatement` below and says nothing about the question under
`2^ℵ₀ < 2^ℵ₁` (which fails under `MA(ℵ₁)`).

The two sides follow S. Gomes da Silva, *Closed discrete subsets of separable spaces and
relative versions of normality, countable paracompactness and property (a)*, Comment. Math.
Univ. Carolin. 52 (2011), no. 3, 435–444, which records this undecidability for the relative
version of property `(a)`. The CH side is the proof of its Theorem 4.1, specialised to spaces
with property `(a)`. The `MA(ℵ₁)` side takes the route of its Proposition 1.5, a Ψ-space
`Ψ(𝒜)` with `|𝒜| = ℵ₁`; the paper quotes property `(a)` for `Ψ(𝒜)` with `|𝒜| < 𝔭` from the
literature without proof (its Proposition 1.3), and the direct `σ`-centred forcing argument
from `MA(ℵ₁)` given here is the agents' own. The Ψ-space, its separation properties and the
continuum-sized almost disjoint family are existing library material. The agents' arguments
have not been checked by a human. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4756

open TopologyByExample.Forcing TopologyByExample.OpenProblems.GeneralAndOrdered Cardinal
open scoped Cardinal

/-- The unconstrained version of TBE-OP-4756 (dropping the `2^{ℵ₀} < 2^{ℵ₁}` hypothesis of
Bonanzinga–Matveev Question 9): existence of a separable Tychonoff `(a)`-space containing an
uncountable closed discrete subset. -/
abbrev UnconstrainedStatement : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ TopologicalSpace.SeparableSpace X ∧ HasPropertyA X ∧
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ¬ D.Countable

/-- The unconstrained version of TBE-OP-4756 holds under `MA(ℵ₁)`: the Ψ-space of an almost
disjoint family of size `ℵ₁` is a separable Tychonoff space with property `(a)` whose added points
form an uncountable closed discrete set. -/
theorem of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa (aleph 1)) :
    UnconstrainedStatement := by
  obtain ⟨𝒜, h𝒜, hcard⟩ := exists_almostDisjointFamily_mk_eq_aleph_one
  have := PsiSpace.t2Space h𝒜.finite_inter
  have := PsiSpace.zeroDimensionalSpace h𝒜.finite_inter
  refine ⟨PsiSpace 𝒜, inferInstance, inferInstance, PsiSpace.separableSpace h𝒜.infinite_members,
    hasPropertyA_psiSpace hMA h𝒜 hcard.le, PsiSpace.addedPoints, PsiSpace.isClosed_addedPoints,
    isDiscrete_iff_discreteTopology.2 inferInstance, fun hc ↦ ?_⟩
  have hmk : #(PsiSpace.addedPoints (𝒜 := 𝒜)) = #𝒜 :=
    mk_range_eq _ fun _ _ h ↦ PsiSpace.point.inj h
  have hle := Cardinal.mk_le_aleph0_iff.2 hc.to_subtype
  rw [hmk, hcard] at hle
  exact (aleph0_lt_aleph_one.trans_le hle).false

/-- The unconstrained version of TBE-OP-4756 fails under the continuum hypothesis: in a separable
space with property `(a)`, every closed discrete set has cardinality below `𝔠 = ℵ₁`, so it is
countable. -/
theorem not_of_ch (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬ UnconstrainedStatement := by
  rintro ⟨X, _, -, _, ha, D, hDc, hDd, hDu⟩
  have hlt := mk_lt_continuum_of_hasPropertyA ha hDc hDd
  rw [hCH, ← succ_aleph0, Order.lt_succ_iff] at hlt
  exact hDu (Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hlt))

/-- The unconstrained version of TBE-OP-4756 (a separable Tychonoff space with property `(a)` and
an uncountable closed discrete subset, without `2^{ℵ₀} < 2^{ℵ₁}`) holds under `MA(ℵ₁)` and fails
under CH; both hypotheses are certified consistent with ZFC as sentences faithful at the ambient
universe. This is not a proof that the statement is independent of ZFC, nor that Lean leaves it
undecided. -/
def split :
    SplitByConsistentHypotheses UnconstrainedStatement where
  pos := SetTheory.MartinsAxiomKappa (aleph 1)
  neg := Cardinal.continuum.{0} = aleph 1
  posConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := of_maAlephOne
  not_of_neg := not_of_ch

end TopologyByExample.OpenProblems.Solutions.TbeOp4756

end
end _Consolidated_015
