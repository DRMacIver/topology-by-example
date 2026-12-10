/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered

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
    rw [Finset.prod_eq_zero (i := a) (hA.mem_toFinset.2 ha) (by simp [hfa a ha])]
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
          · simp [h]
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
          simp [this]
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
