/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Blocks
public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Basis

/-!
# Overlapping subspaces by almost disjoint permutations

We adapt the pigeonhole argument of Tsankov, *Automatic continuity for the unitary
group*, Lemma 6, using almost disjoint permutations. A countable cover yields a second
small subgroup. Its fixed subspace lies in the sum of a half of the first block and a
finite-dimensional subspace of the complement.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

private def code (s : Set ℕ) (n : ℕ) : ℕ := by
  classical
  exact 2 * Nat.pair n (Encodable.encode ((Finset.range n).filter (· ∈ s)))

private theorem code_eq {s t : Set ℕ} {n m : ℕ} (h : code s n = code t m) :
    n = m ∧ ∀ k < n, k ∈ s ↔ k ∈ t := by
  classical
  unfold code at h
  obtain ⟨h₁, h₂⟩ := Nat.pair_eq_pair.mp (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) h)
  subst m
  have he := Encodable.encode_injective h₂
  exact ⟨rfl, fun k hk => by simpa [hk] using (Finset.ext_iff.mp he k)⟩

private def flip (s : Set ℕ) : ℕ ⊕ ℕ → ℕ ⊕ ℕ := by
  classical
  exact Sum.elim (fun n => Sum.inr (code s n)) fun m =>
    if h : m ∈ range (code s) then Sum.inl h.choose else Sum.inr m

private theorem flip_code (s : Set ℕ) (n : ℕ) : flip s (.inr (code s n)) = .inl n := by
  have h : code s n ∈ range (code s) := mem_range_self n
  simp [flip, h, (code_eq h.choose_spec).1]

private theorem invol (s : Set ℕ) : Function.Involutive (flip s) := by
  rintro (n | m)
  · exact flip_code s n
  · by_cases h : m ∈ range (code s)
    · obtain ⟨n, rfl⟩ := h
      rw [flip_code]; rfl
    · simp [flip, h]

private theorem throw (s t : Set ℕ) (k : ℕ) (hk : ¬(k ∈ s ↔ k ∈ t)) (n : ℕ) :
    (flip s (flip t (.inl n)) = .inl n ∧ n ≤ k) ∨
      ∃ m, flip s (flip t (.inl n)) = .inr (2 * m) := by
  change (flip s (.inr (code t n)) = .inl n ∧ _) ∨
    ∃ m, flip s (.inr (code t n)) = .inr (2 * m)
  by_cases h : code t n ∈ range (code s)
  · obtain ⟨m, hm⟩ := h
    obtain ⟨rfl, he⟩ := code_eq hm
    exact Or.inl ⟨by rw [← hm, flip_code], le_of_not_gt fun hl => hk (he _ hl)⟩
  · right
    rw [show flip s (.inr (code t n)) = .inr (code t n) by simp [flip, h]]
    unfold code
    exact ⟨_, rfl⟩

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

private theorem basis_le (A B : Submodule ℂ H) (b : HilbertBasis ℕ ℂ A)
    (hB : IsClosed (B : Set H)) (h : ∀ i, (b i : H) ∈ B) : A ≤ B := by
  let C := B.comap A.subtype
  have hc : IsClosed (C : Set A) := hB.preimage continuous_subtypeVal
  have hx : Submodule.span ℂ (range b) ≤ C := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    exact h i
  have ht := Submodule.topologicalClosure_minimal _ hx hc
  rw [b.dense_span] at ht
  exact fun x hx => ht (show (⟨x, hx⟩ : A) ∈ (⊤ : Submodule ℂ A) from trivial)

private theorem combined [CompleteSpace H] (A : Submodule ℂ H) (a : HilbertBasis ℕ ℂ A)
    (b : HilbertBasis ℕ ℂ Aᗮ) : ∃ c : HilbertBasis (ℕ ⊕ ℕ) ℂ H,
      (∀ i, c (.inl i) = (b i : H)) ∧ (∀ i, c (.inr i) = (a i : H)) := by
  let v : ℕ ⊕ ℕ → H := Sum.elim (fun i => (b i : H)) (fun i => (a i : H))
  have hv : Orthonormal ℂ v := by
    constructor
    · rintro (i | i)
      · exact b.orthonormal.norm_eq_one _
      · exact a.orthonormal.norm_eq_one _
    · rintro (i | i) (j | j) h
      · exact b.orthonormal.inner_eq_zero fun he => h (congrArg Sum.inl he)
      · exact inner_eq_zero_symm.mp ((b i).property _ (a j).property)
      · exact (b j).property _ (a i).property
      · exact a.orthonormal.inner_eq_zero fun he => h (congrArg Sum.inr he)
  have ht : (Submodule.span ℂ (range v))ᗮ = ⊥ := by
    refine eq_bot_iff.mpr fun x hx => ?_
    have h (i) : inner ℂ (v i) x = 0 :=
      hx _ (Submodule.subset_span (mem_range_self i))
    have hA := basis_le A (ℂ ∙ x)ᗮ a (Submodule.isClosed_orthogonal _) fun i =>
      Submodule.mem_orthogonal_singleton_iff_inner_left.mpr (h (.inr i))
    have hB := basis_le Aᗮ (ℂ ∙ x)ᗮ b (Submodule.isClosed_orthogonal _) fun i =>
      Submodule.mem_orthogonal_singleton_iff_inner_left.mpr (h (.inl i))
    have he : x ∈ Aᗮ := fun y hy =>
      Submodule.mem_orthogonal_singleton_iff_inner_left.mp (hA hy)
    exact inner_self_eq_zero.mp (Submodule.mem_orthogonal_singleton_iff_inner_left.mp (hB he))
  refine ⟨HilbertBasis.mkOfOrthogonalEqBot hv ht, ?_⟩
  rw [HilbertBasis.coe_mkOfOrthogonalEqBot]
  exact ⟨fun _ => rfl, fun _ => rfl⟩

private theorem perm_unitary [CompleteSpace H] (c : HilbertBasis (ℕ ⊕ ℕ) ℂ H) (s : Set ℕ) :
    ∃ g : UnitarySOT H, ∀ i, g (c i) = c (flip s i) := by
  let d := c.reindex (invol s).toPerm
  refine ⟨c.repr.trans d.repr.symm, fun i => ?_⟩
  change d.repr.symm (c.repr (c i)) = _
  rw [HilbertBasis.repr_self, HilbertBasis.repr_symm_single, HilbertBasis.reindex_apply]
  rfl

private theorem inf_of_seq {v : ℕ → H} (hv : Orthonormal ℂ v) (D : Submodule ℂ H)
    (h : ∀ i, v i ∈ D) : ¬FiniteDimensional ℂ D := by
  intro hd
  let w : ℕ → D := fun i => ⟨v i, h i⟩
  have hw : Orthonormal ℂ w := D.subtypeₗᵢ.orthonormal_comp_iff.mp hv
  have := hw.linearIndependent.finite
  exact not_finite ℕ

private theorem fixed_on_basis (A : Submodule ℂ H) (b : HilbertBasis ℕ ℂ A)
    (g : UnitarySOT H) (h : ∀ i, g (b i) = (b i : H)) : ∀ x ∈ A, g x = x := by
  let F := LinearMap.ker ((toLIE g).toLinearEquiv.toLinearMap - LinearMap.id)
  have hF : IsClosed (F : Set H) :=
    isClosed_eq ((toLIE g).continuous.sub continuous_id) continuous_const
  have ha := basis_le A F b hF fun i => sub_eq_zero.mpr (h i)
  exact fun x hx => sub_eq_zero.mp (ha hx)

variable [CompleteSpace H] [TopologicalSpace.SeparableSpace H]

/-- Two small subgroups have transverse supports modulo a finite-dimensional space.
The complementary parts within the original support are both infinite-dimensional. -/
theorem overlap (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε)
    (A : Submodule ℂ H) (hA : IsClosed (A : Set H)) (ha : ¬ FiniteDimensional ℂ A)
    (hb : ¬ FiniteDimensional ℂ Aᗮ)
    (h : ∀ g : UnitarySOT H, (∀ x ∈ Aᗮ, g x = x) → L.len g ≤ ε) :
    ∃ D E : Submodule ℂ H, IsClosed (D : Set H) ∧ D ≤ A ∧ E ≤ Aᗮ ∧
      FiniteDimensional ℂ E ∧ ¬ FiniteDimensional ℂ D ∧
      ¬ FiniteDimensional ℂ (A ⊓ Dᗮ : Submodule ℂ H) ∧
      ∀ g : UnitarySOT H, (∀ x ∈ D ⊔ E, g x = x) → L.len g ≤ 3 * ε := by
  classical
  have : CompleteSpace A := hA.completeSpace_coe
  obtain ⟨a⟩ := countable_basis ha
  obtain ⟨b⟩ := countable_basis hb
  obtain ⟨c, hc, hc'⟩ := combined A a b
  choose P hp using perm_unitary c
  obtain ⟨s, t, hst, hl⟩ := L.pair P hε
  obtain ⟨k, hk⟩ := not_forall.mp (mt Set.ext hst)
  let w := (P s)⁻¹ * P t
  let e : ℕ → H := fun i => (a (2 * i) : H)
  let r : ℕ → H := fun i => (a (2 * i + 1) : H)
  let D := (Submodule.span ℂ (range e)).topologicalClosure
  let E := Submodule.span ℂ ((fun i => (b i : H)) '' (Finset.range (k+1) : Set ℕ))
  have hD : D ≤ A := by
    refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr ?_) hA
    rintro _ ⟨i, rfl⟩
    exact (a _).property
  have hE : E ≤ Aᗮ := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨i, _, rfl⟩
    exact (b i).property
  have hdim : FiniteDimensional ℂ E :=
    FiniteDimensional.span_of_finite _ ((Finset.finite_toSet _).image _)
  have he (i : ℕ) : e i ∈ D :=
    Submodule.le_topologicalClosure _ (Submodule.subset_span (mem_range_self i))
  have hr (i : ℕ) : r i ∈ A ⊓ Dᗮ := by
    have hd : D ≤ (ℂ ∙ r i)ᗮ := by
      refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr ?_)
        (Submodule.isClosed_orthogonal _)
      rintro _ ⟨j, rfl⟩
      exact Submodule.mem_orthogonal_singleton_iff_inner_left.mpr
        (a.orthonormal.inner_eq_zero (i := 2 * j) (j := 2 * i + 1) (by omega))
    exact ⟨(a _).property, fun y hy => Submodule.mem_orthogonal_singleton_iff_inner_left.mp (hd hy)⟩
  have h' := a.orthonormal.comp_linearIsometry A.subtypeₗᵢ
  refine ⟨D, E, Submodule.isClosed_topologicalClosure _, hD, hE, hdim,
    inf_of_seq (v := e) (h'.comp (fun i => 2 * i) (by intro i j h; dsimp at h; omega)) _ he,
    inf_of_seq (v := r) (h'.comp (fun i => 2 * i + 1) (by intro i j h; dsimp at h; omega)) _ hr, ?_⟩
  have hw (n : ℕ) : w (b n) ∈ D ⊔ E := by
    have hps (i) : (P s)⁻¹ (c i) = c (flip s i) := by
      simpa only [hp, invol s i] using inv_apply_self (P s) (c (flip s i))
    rw [← hc]
    change ((P s)⁻¹ * P t) _ ∈ _
    rw [UnitarySOT.mul_apply, hp, hps]
    rcases throw s t k hk n with ⟨hle, hn⟩ | ⟨m, hm⟩
    · rw [hle, hc]
      exact (show E ≤ D ⊔ E from le_sup_right)
        (Submodule.subset_span ⟨n, Finset.mem_range.mpr (by omega), rfl⟩)
    · rw [hm, hc']
      exact (show D ≤ D ⊔ E from le_sup_left) (he m)
  intro g hg
  have hfix := fixed_on_basis Aᗮ b (w⁻¹ * g * w) fun i => by
    rw [UnitarySOT.mul_apply, UnitarySOT.mul_apply, hg _ (hw i), inv_apply_self]
  have h₁ := h _ hfix
  have h₂ := L.mul w (w⁻¹ * g * w)
  have h₃ := L.mul (w * (w⁻¹ * g * w)) w⁻¹
  rw [L.inv, show w * (w⁻¹ * g * w) * w⁻¹ = g by group] at h₃
  change L.len w ≤ ε at hl
  linarith

end TopologyByExample.OpenProblems.Solutions.PestovUnitary
