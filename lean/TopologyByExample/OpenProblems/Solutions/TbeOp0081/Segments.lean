/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Separator
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.ThmOne.Essential
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.LowerPolish

/-!
# Thinning the vertical segment construction

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

/-- The retained points meet every copy of the Cantor set in their closure. -/
def HitsCantor (S : Set (ℝ × ℝ)) : Prop :=
  ∀ f : (ℕ → Bool) → ℝ × ℝ, Continuous f → Injective f →
    range f ⊆ closure S → ∃ t, f t ∈ S

/-- A countable relatively closed subset of the retained points has countable closure.
The remaining part of the closure would otherwise contain an entire copy of Cantor space. -/
theorem HitsCantor.countable_closure {S : Set (ℝ × ℝ)} (h : HitsCantor S)
    (Q : Set S) (hc : Q.Countable) (hcl : IsClosed Q) :
    (closure (Subtype.val '' Q : Set (ℝ × ℝ))).Countable := by
  let A := (Subtype.val '' Q : Set (ℝ × ℝ))
  let B := closure A ∩ Aᶜ
  have hA : A.Countable := hc.image _
  have : PolishSpace B := (isClosed_closure.isGδ.inter hA.isGδ_compl).polishSpace
  have hB : B.Countable := by
    by_contra hn
    have hu : ¬ (univ : Set B).Countable := fun h' ↦ hn (by simpa using h'.image Subtype.val)
    obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
    have hsub : closure A ⊆ closure S := closure_mono (by rintro _ ⟨x, _, rfl⟩; exact x.prop)
    obtain ⟨t, ht⟩ := h (Subtype.val ∘ f) (continuous_subtypeVal.comp hf)
      (Subtype.val_injective.comp hi) (range_subset_iff.mpr fun t ↦ hsub (f t).prop.1)
    refine (f t).prop.2 ⟨⟨_, ht⟩, hcl.closure_subset ?_, rfl⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact (f t).prop.1
  exact (hA.union hB).mono fun x hx ↦ or_iff_not_imp_left.mpr fun ha ↦ ⟨hx, ha⟩

/-- Countable nonempty closed sets in the retained subspace have isolated points. -/
theorem HitsCantor.isolated {S : Set (ℝ × ℝ)} (h : HitsCantor S) (Q : Set S)
    (hc : Q.Countable) (hn : Q.Nonempty) (hcl : IsClosed Q) :
    ∃ x ∈ Q, ∃ U : Set S, IsOpen U ∧ U ∩ Q = {x} := by
  obtain ⟨y, hy, V, ho, hv⟩ := exists_isolated_of_polish (h.countable_closure Q hc hcl)
    (hn.image _).closure isClosed_closure
  have hyV : y ∈ V :=
    (show y ∈ V ∩ closure (Subtype.val '' Q) by rw [hv]; exact rfl).1
  obtain ⟨_, hxV, x, hx, rfl⟩ := mem_closure_iff.mp hy V ho hyV
  refine ⟨x, hx, _, ho.preimage continuous_subtypeVal, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨hxV, hx⟩)⟩
  rintro z ⟨hzV, hz⟩
  have key (w : S) (hwV : w.val ∈ V) (hw : w ∈ Q) : w.val = y := by
    have hw' : w.val ∈ V ∩ closure (Subtype.val '' Q) :=
      ⟨hwV, subset_closure (mem_image_of_mem _ hw)⟩
    rw [hv] at hw'
    exact hw'
  exact Subtype.val_injective ((key z hzV hz).trans (key x hxV hx).symm)

/-- The vertical segments over retained nodes and the sequences realizing their two
halves. The closure and convergence here are for the ordinary Euclidean subspace. -/
structure Segments (S : Set (ℝ × ℝ)) (g : S → ℝ) where
  /-- Nodes at which the vertical fiber is allowed to be nontrivial. -/
  D : Set S
  /-- A closed relation containing the vertical segments. -/
  T : Set (S × ℝ)
  /-- Left endpoint. -/
  l : S → ℝ
  /-- Right endpoint. -/
  r : S → ℝ
  /-- The children of each node. -/
  seq : S → ℕ → S
  countable : D.Countable
  closed : IsClosed T
  bounded : T ⊆ univ ×ˢ Icc 0 1
  unique : ∀ p ∈ T, p.1 ∈ D ∨ p.2 = g p.1
  segment : ∀ y ∈ D, {y} ×ˢ Icc (l y) (r y) ⊆ T
  lower : ∀ y ∈ D, l y ≤ g y
  upper : ∀ y ∈ D, g y ≤ r y
  children : ∀ y ∈ D, ∀ n, seq y n ∈ D
  distinct : ∀ y ∈ D, ∀ n, seq y n ≠ y
  even : ∀ y ∈ D, ∀ n, l (seq y (2 * n)) = g y ∧ r (seq y (2 * n)) = r y
  odd : ∀ y ∈ D, ∀ n, l (seq y (2 * n + 1)) = l y ∧ r (seq y (2 * n + 1)) = g y
  converges : ∀ y ∈ D, Tendsto (seq y) atTop (𝓝 y)
  root : ∃ d ∈ D, g d < r d

variable {X I : Type} [TopologicalSpace X]

/-- The graph obstruction survives thinning, even when the retained set is no longer Polish.
On the trace all coordinates other than the designated one are Euclidean continuous. -/
theorem nonzero_of_segments {e : X → I → ℝ} (he : IsInducing e)
    {p : X → ℝ × ℝ} (hp : Continuous p)
    {K S : Set (ℝ × ℝ)} (hs : S ⊆ K) (h : HitsCantor S)
    (f : S → X) (hf : ∀ x, p (f x) = x.val) (i : I)
    (hc : ∀ j, j ≠ i → Continuous fun x ↦ e (f x) j)
    (data : Segments S (fun x ↦ e (f x) i)) : ¬ ZeroDimensionalSpace (p ⁻¹' K) := by
  let g : S → ℝ := fun x ↦ e (f x) i
  obtain ⟨d, hd, hrd⟩ := data.root
  have hneg := not_largeInductiveDimLe_zero data.D univ g data.T data.l data.r data.seq
    data.countable (subset_univ _) data.closed data.bounded
    (fun q hq ↦ (data.unique q hq).imp_right fun heq ↦ ⟨trivial, heq⟩)
    data.segment data.lower data.upper data.children data.distinct data.even data.odd
    data.converges h.isolated d hd hrd
  let A := (univ : Set S)
  let tA : TopologicalSpace A := @instTopologicalSpaceSubtype S (· ∈ A)
    ((inferInstance : TopologicalSpace S) ⊓ induced g inferInstance)
  have hg : IsInducing (fun x : A ↦ (x.val, g x.val)) := isInducing_graph_map A g
  have := hg.secondCountableTopology
  let m (x : A) := f x.val
  have hm : Continuous m := by
    apply he.continuous_iff.mpr
    refine continuous_pi fun j ↦ ?_
    by_cases hj : j = i
    · subst j
      exact continuous_snd.comp hg.continuous
    · exact (hc j hj).comp (continuous_fst.comp hg.continuous)
  let r (x : X) := (p x, e x i)
  have hr : Continuous r := hp.prodMk ((continuous_apply i).comp he.continuous)
  have heq : r ∘ m = (fun z : S × ℝ ↦ (z.1.val, z.2)) ∘ (fun x : A ↦ (x.val, g x.val)) := by
    funext x
    exact Prod.ext (hf _) rfl
  have hi : IsInducing m := by
    apply IsInducing.of_comp hm hr
    rw [heq]
    exact (IsInducing.subtypeVal.prodMap IsInducing.id).comp hg
  intro hz
  have : ZeroDimensionalSpace A :=
    zeroDimensionalSpace_of_isInducing (hi.codRestrict (s := p ⁻¹' K) fun x ↦
      show p (f x.val) ∈ K by rw [hf]; exact hs x.val.prop)
  exact hneg largeInductiveDimLe_zero_of_lindelof

end TopologyByExample.OpenProblems.TierS.Op0081
