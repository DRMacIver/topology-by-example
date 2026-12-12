/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0067.Extension
public import TopologyByExample.Spaces.OmegaOne

/-!
# A splitting construction under CH

We use a version of the trace construction of Carvalho and Rodrigues
(arXiv:2612.09821, §§3–4). At each countable ordinal we split countably many
tests. They include the countable sets coded below this stage and both pieces
of every earlier split. Thus after entering a trace an infinite test can still
avoid any prescribed finite collection of later traces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.SeparableDowker.Trace

local notation "Ω" => OmegaOne

/-- Choose distinct representatives of countably many infinite sets. -/
private theorem transversal {ι : Type} [Countable ι] (S : ι → Set Ω)
    (hS : ∀ i, (S i).Infinite) : ∃ f : ι → Ω, Injective f ∧ ∀ i, f i ∈ S i := by
  obtain ⟨r, hr⟩ := exists_injective_nat ι
  have pick (i : ι) (prev : ∀ j, r j < r i → Ω) :
      ∃ x ∈ S i, ∀ j (h : r j < r i), x ≠ prev j h := by
    have : Finite {j // r j < r i} := ((finite_Iio (r i)).preimage hr.injOn).to_subtype
    obtain ⟨x, hx, hn⟩ := (hS i).exists_notMem_finite
      (finite_range (fun j : {j // r j < r i} ↦ prev j.val j.property))
    exact ⟨x, hx, fun j h e ↦ hn ⟨⟨j, h⟩, e.symm⟩⟩
  choose step hstep hd using pick
  let f := (measure r).wf.fix (C := fun _ ↦ Ω) step
  have hf (i) : f i = step i (fun j _ ↦ f j) := WellFounded.fix_eq _ _ _
  have hne {i j} (h : r j < r i) : f i ≠ f j := by
    rw [hf i]
    exact hd i _ j h
  refine ⟨f, fun i j h ↦ hr ?_, fun i ↦ ?_⟩
  · exact le_antisymm (le_of_not_gt fun H ↦ hne H h) (le_of_not_gt fun H ↦ hne H h.symm)
  · rw [hf]
    exact hstep _ _

private theorem split_tests {T : Set (Set Ω)} (hT : T.Countable) (δ : Ω) :
    ∃ A ⊆ Iio δ, ∀ S ∈ T, S ⊆ Iio δ → S.Infinite →
      (S ∩ A).Infinite ∧ (S \ A).Infinite := by
  let I := {S : Set Ω // S ∈ T ∧ S ⊆ Iio δ ∧ S.Infinite}
  have : Countable I := (hT.mono (show {S | S ∈ T ∧ S ⊆ Iio δ ∧ S.Infinite} ⊆ T
    from fun _ h ↦ h.1)).to_subtype
  obtain ⟨f, hf, hm⟩ := transversal (fun t : I × Bool × ℕ ↦ t.1.val) fun t ↦ t.1.property.2.2
  let A : Set Ω := {x | ∃ i n, f (i, true, n) = x}
  refine ⟨A, ?_, fun S hS hs hi ↦ ?_⟩
  · rintro _ ⟨i, n, rfl⟩
    exact i.property.2.1 (hm (i, true, n))
  · let i : I := ⟨S, hS, hs, hi⟩
    have hinf (b : Bool) : (range fun n ↦ f (i, b, n)).Infinite :=
      infinite_range_of_injective fun _ _ e ↦ congrArg (fun t ↦ t.2.2) (hf e)
    constructor
    · refine (hinf true).mono ?_
      rintro _ ⟨n, rfl⟩
      exact ⟨hm (i, true, n), i, n, rfl⟩
    · refine (hinf false).mono ?_
      rintro _ ⟨n, rfl⟩
      refine ⟨hm (i, false, n), ?_⟩
      rintro ⟨j, k, e⟩
      cases hf e

private structure Stage (δ : Ω) where
  tests : Set (Set Ω)
  small : tests.Countable
  cut : Set Ω
  below : cut ⊆ Iio δ
  split : ∀ S ∈ tests, S ⊆ Iio δ → S.Infinite →
    (S ∩ cut).Infinite ∧ (S \ cut).Infinite

private def pieces {δ : Ω} (s : Stage δ) : Set (Set Ω) :=
  ((fun S ↦ S ∩ s.cut) '' s.tests) ∪ ((fun S ↦ S \ s.cut) '' s.tests)

private theorem pieces_countable {δ : Ω} (s : Stage δ) : (pieces s).Countable :=
  (s.small.image _).union (s.small.image _)

variable (B : Ω → Set Ω)

private def step (δ : Ω) (prev : ∀ η, η < δ → Stage η) : Stage δ := by
  let T : Set (Set Ω) := B '' Iio δ ∪ ⋃ η, ⋃ h : η < δ, pieces (prev η h)
  have h := OmegaOne.countable_Iio δ
  have ht : T.Countable := (h.image B).union (h.biUnion fun η hη ↦ pieces_countable (prev η hη))
  exact ⟨T, ht, (split_tests ht δ).choose, (split_tests ht δ).choose_spec.1,
    (split_tests ht δ).choose_spec.2⟩

private def stage : ∀ δ, Stage δ := wellFounded_lt.fix (step B)

private theorem tests_eq (δ : Ω) :
    (stage B δ).tests = B '' Iio δ ∪ ⋃ η < δ, pieces (stage B η) := by
  unfold stage
  rw [WellFounded.fix_eq]
  rfl

private def cut (δ : Ω) : Set Ω := (stage B δ).cut

/-- After entering one cut, removing finitely many later cuts leaves infinitely
many points, and the remainder is a test at every subsequent stage. -/
private theorem survives {δ i : Ω} (hi : i < δ) (hb : B i ⊆ Iio δ) (hinf : (B i).Infinite)
    (F : Finset Ω) (hf : ∀ η ∈ F, δ < η) :
    ∃ S ⊆ B i ∩ cut B δ, S.Infinite ∧ (∀ η ∈ F, Disjoint S (cut B η)) ∧
      ∀ ζ, δ < ζ → (∀ η ∈ F, η < ζ) → S ∈ (stage B ζ).tests := by
  induction F using Finset.induction_on_max with
  | empty =>
    have ht : B i ∈ (stage B δ).tests := by
      rw [tests_eq]
      exact Or.inl (mem_image_of_mem B hi)
    refine ⟨_, Subset.rfl, ((stage B δ).split _ ht hb hinf).1, by simp, fun ζ hζ _ ↦ ?_⟩
    rw [tests_eq]
    exact Or.inr (mem_iUnion₂.mpr ⟨δ, hζ, Or.inl ⟨B i, ht, rfl⟩⟩)
  | insert η F hmax ih =>
    have hη := hf η (Finset.mem_insert_self _ _)
    obtain ⟨S, hs, hsi, hd, ht⟩ := ih fun j hj ↦ hf j (Finset.mem_insert_of_mem hj)
    have htest := ht η hη hmax
    have hsub : S ⊆ Iio η := fun _ hx ↦ lt_trans (hb (hs hx).1) hη
    refine ⟨S \ cut B η, sdiff_subset.trans hs,
      ((stage B η).split _ htest hsub hsi).2, ?_, fun ζ _ hζ ↦ ?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact disjoint_sdiff_left
      · exact (hd j hj).mono_left sdiff_subset
    · rw [tests_eq]
      exact Or.inr (mem_iUnion₂.mpr ⟨η, hζ η (Finset.mem_insert_self _ _),
        Or.inr ⟨S, htest, rfl⟩⟩)

/-- A countable ordinal above a prescribed starting point, closed under a
countable-valued correspondence. -/
private theorem close_under (T : Ω → Set Ω) (ht : ∀ θ, (T θ).Countable) (b : Ω) :
    ∃ δ, b < δ ∧ ∀ θ < δ, T θ ⊆ Iio δ := by
  have hnext (a : Ω) : ∃ u, a < u ∧ ∀ θ ≤ a, T θ ⊆ Iio u := by
    obtain ⟨v, hv⟩ := OmegaOne.bddAbove_of_countable
      ((OmegaOne.countable_Iic a).biUnion fun θ _ ↦ ht θ)
    obtain ⟨u, hu⟩ := exists_gt (max a v)
    exact ⟨u, (le_max_left _ _).trans_lt hu, fun θ hθ _ hx ↦
      (hv (mem_iUnion₂.mpr ⟨θ, hθ, hx⟩)).trans_lt ((le_max_right _ _).trans_lt hu)⟩
  choose next hlt hstep using hnext
  let t (n : ℕ) : Ω := Nat.rec b (fun _ a ↦ next a) n
  have hbound := OmegaOne.bddAbove_of_countable (countable_range t)
  refine ⟨⨆ n, t n, (hlt b).trans_le (le_ciSup hbound 1), fun θ hθ x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hθ
  exact lt_of_lt_of_le (hstep (t n) θ hn.le hx) (le_ciSup hbound (n + 1))

/-- Cardinality of the first uncountable ordinal. -/
theorem mk_omega : #Ω = ℵ₁ := by
  change #(Ordinal.omega (1 : Ordinal.{0})).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

private theorem enumerate (h : continuum.{0} = ℵ₁) :
    ∃ B : Ω → Set Ω, (∀ i, (B i).Countable) ∧ ∀ S : Set Ω, S.Countable → ∃ i, B i = S := by
  have he : Nonempty ({S : Set Ω // S.Countable} ↪ Ω) := by
    change #{S : Set Ω // S.Countable} ≤ #Ω
    exact (countableSubsets_le (mk_omega.le.trans aleph_one_le_continuum)).trans_eq
      (h.trans mk_omega.symm)
  obtain ⟨e⟩ := he
  have : Nonempty {S : Set Ω // S.Countable} := ⟨∅, countable_empty⟩
  exact ⟨fun i ↦ (invFun e i).val, fun i ↦ (invFun e i).property, fun S hS ↦
    ⟨e ⟨S, hS⟩, congrArg Subtype.val (leftInverse_invFun e.injective ⟨S, hS⟩)⟩⟩

private theorem test_above (hen : ∀ S : Set Ω, S.Countable → ∃ i, B i = S)
    {U : Set Ω} (hU : ¬BddAbove U) (θ : Ω) :
    ∃ i, B i ⊆ U ∩ Ioi θ ∧ (B i).Infinite := by
  have hi : (U ∩ Ioi θ).Infinite := by
    intro hf
    obtain ⟨b, hb⟩ := hf.bddAbove
    obtain ⟨x, hx, h⟩ := not_bddAbove_iff.mp hU (max b θ)
    exact (not_le.mpr ((le_max_left _ _).trans_lt h))
      (hb ⟨hx, (le_max_right _ _).trans_lt h⟩)
  let f := hi.natEmbedding _
  obtain ⟨i, h⟩ := hen _ (countable_range (fun n ↦ (f n).val))
  refine ⟨i, ?_⟩
  rw [h]
  exact ⟨range_subset_iff.mpr fun n ↦ (f n).property,
    infinite_range_of_injective (Subtype.val_injective.comp f.injective)⟩

/-- Every tail of the trace at δ meets U even after deleting finitely many
later traces. -/
def Hits (A : Ω → Set Ω) (δ : Ω) (U : Set Ω) : Prop :=
  ∀ θ < δ, ∀ F : Finset Ω, (∀ η ∈ F, δ < η) →
    ∃ ξ ∈ U, θ < ξ ∧ ξ ∈ A δ ∧ ∀ η ∈ F, ξ ∉ A η

private theorem hits_of_closed {U : Set Ω} (i : Ω → Ω)
    (hs : ∀ θ, B (i θ) ⊆ U ∩ Ioi θ) (hi : ∀ θ, (B (i θ)).Infinite)
    {δ : Ω} (hc : ∀ θ < δ, insert (i θ) (B (i θ)) ⊆ Iio δ) : Hits (cut B) δ U := by
  intro θ hθ F hF
  have hh := hc θ hθ
  obtain ⟨S, hsub, hinf, hd, _⟩ := survives B (show i θ < δ from hh (mem_insert _ _))
    (fun x hx ↦ hh (mem_insert_of_mem _ hx)) (hi θ) F hF
  obtain ⟨x, hx⟩ := hinf.nonempty
  obtain ⟨hB, hA⟩ := hsub hx
  exact ⟨x, (hs θ hB).1, (hs θ hB).2, hA, fun η hη ↦ disjoint_left.mp (hd η hη) hx⟩

/-- A system of traces that simultaneously meet any pair of unbounded sets. -/
structure System where
  /-- The trace assigned to an ordinal. -/
  A : Ω → Set Ω
  /-- The trace lies below the ordinal. -/
  below : ∀ δ, A δ ⊆ Iio δ
  /-- Simultaneous hits occur arbitrarily high. -/
  hits : ∀ U V : Set Ω, ¬BddAbove U → ¬BddAbove V → ∀ b, ∃ δ,
    b < δ ∧ Hits A δ U ∧ Hits A δ V

/-- The continuum hypothesis supplies the trace system. -/
theorem exists_system (h : continuum.{0} = ℵ₁) : Nonempty System := by
  obtain ⟨B, hc, he⟩ := enumerate h
  refine ⟨cut B, fun δ ↦ (stage B δ).below, fun U V hU hV b ↦ ?_⟩
  choose i hi hi' using test_above B he hU
  choose j hj hj' using test_above B he hV
  obtain ⟨δ, hδ, ht⟩ := close_under (fun θ ↦
    insert (i θ) (B (i θ)) ∪ insert (j θ) (B (j θ)))
    (fun _ ↦ ((hc _).insert _).union ((hc _).insert _)) b
  exact ⟨δ, hδ, hits_of_closed B i hi hi' (fun θ hθ ↦ subset_union_left.trans (ht θ hθ)),
    hits_of_closed B j hj hj' (fun θ hθ ↦ subset_union_right.trans (ht θ hθ))⟩

end TopologyByExample.SeparableDowker.Trace
