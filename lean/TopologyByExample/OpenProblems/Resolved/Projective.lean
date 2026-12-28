/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Tactic

/-!
# The projective hierarchy

For a second countable space `X` we define the classes `Sig n X` by induction. The class `Sig 0 X`
consists of the Borel sets, and `Sig (n + 1) X` consists of the projections of the sets in
`X × (ℕ → ℕ)` whose complement belongs to `Sig n`. We prove the usual closure properties and find
for each `n ≥ 1` a set in the Cantor space that belongs to `Sig n` and whose complement does not.
These facts are classical (A. S. Kechris, *Classical Descriptive Set Theory*, Section 37).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function MeasureTheory TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpProjectiveClass

/-- The projective classes. Level zero is the class of Borel sets, and the sets of level `n + 1` are
the projections of complements of sets of level `n`. -/
def Sig : ℕ → ∀ (X : Type) [TopologicalSpace X], Set X → Prop
  | 0, X, _, A => MeasurableSet[borel X] A
  | n + 1, X, _, A => ∃ B : Set (X × (ℕ → ℕ)), Sig n (X × (ℕ → ℕ)) Bᶜ ∧ A = Prod.fst '' B

variable {X Y Z : Type} [TopologicalSpace X] [SecondCountableTopology X] [MeasurableSpace X]
  [BorelSpace X] [TopologicalSpace Y] [SecondCountableTopology Y] [MeasurableSpace Y]
  [BorelSpace Y] [TopologicalSpace Z] [SecondCountableTopology Z] [MeasurableSpace Z]
  [BorelSpace Z] {n : ℕ}

omit [SecondCountableTopology X] in
/-- Level zero is the class of Borel sets. -/
theorem sig_zero {A : Set X} : Sig 0 X A ↔ MeasurableSet A := by
  rw [BorelSpace.measurable_eq (α := X)]
  rfl

/-- Preimages under Borel maps stay in the class. -/
theorem Sig.preimage {f : X → Y} (hf : Measurable f) {A : Set Y} (hA : Sig n Y A) :
    Sig n X (f ⁻¹' A) := by
  induction n generalizing X Y with
  | zero => exact sig_zero.2 (hf (sig_zero.1 hA))
  | succ n ih =>
    obtain ⟨B, hB, rfl⟩ := hA
    refine ⟨Prod.map f id ⁻¹' B, ih (hf.prodMap measurable_id) hB, ?_⟩
    ext x
    constructor
    · rintro ⟨⟨y, w⟩, hy, h⟩
      refine ⟨(x, w), ?_, rfl⟩
      change (f x, w) ∈ B
      rwa [← show y = f x from h]
    · rintro ⟨⟨y, w⟩, hy, rfl⟩
      exact ⟨(f y, w), hy, rfl⟩

/-- A set whose complement has level `n` has level `n + 1`. -/
theorem Sig.of_compl {A : Set X} (hA : Sig n X Aᶜ) : Sig (n + 1) X A :=
  ⟨Prod.fst ⁻¹' A, hA.preimage measurable_fst, (image_preimage_eq A Prod.fst_surjective).symm⟩

/-- Borel sets belong to every class. -/
theorem Sig.of_measurable {A : Set X} (hA : MeasurableSet A) : Sig n X A := by
  induction n generalizing X with
  | zero => exact sig_zero.2 hA
  | succ n ih => exact Sig.of_compl (ih hA.compl)

/-- The classes increase. -/
theorem Sig.succ {A : Set X} (hA : Sig n X A) : Sig (n + 1) X A := by
  induction n generalizing X with
  | zero => exact Sig.of_measurable (sig_zero.1 hA)
  | succ n ih =>
    obtain ⟨B, hB, rfl⟩ := hA
    exact ⟨B, ih hB, rfl⟩

omit [SecondCountableTopology X] [MeasurableSpace X] [BorelSpace X] in
private theorem union_of_iUnion
    (h : ∀ A : ℕ → Set X, (∀ i, Sig n X (A i)) → Sig n X (⋃ i, A i)) {A B : Set X}
    (hA : Sig n X A) (hB : Sig n X B) : Sig n X (A ∪ B) := by
  have h1 := h (fun i ↦ if i = 0 then A else B) fun i ↦ by
    by_cases hi : i = 0
    · simpa only [hi, ite_eq_left] using hA
    · simpa only [ite_eq_right hi] using hB
  convert h1
  ext x
  refine ⟨fun hx ↦ hx.elim (fun hx ↦ mem_iUnion.2 ⟨0, by simpa using hx⟩)
    fun hx ↦ mem_iUnion.2 ⟨1, by simpa using hx⟩, fun hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 hx
  by_cases h0 : i = 0
  · exact .inl (by simpa [h0] using hi)
  · exact .inr (by simpa [h0] using hi)

private theorem closure_aux (n : ℕ) : ∀ (X : Type) [TopologicalSpace X]
    [SecondCountableTopology X] [MeasurableSpace X] [BorelSpace X],
    (∀ A : ℕ → Set X, (∀ i, Sig n X (A i)) → Sig n X (⋃ i, A i)) ∧
      ∀ A C : Set X, Sig n X A → MeasurableSet C → Sig n X (A ∩ C) := by
  induction n with
  | zero =>
    intro X _ _ _ _
    exact ⟨fun A hA ↦ sig_zero.2 (.iUnion fun i ↦ sig_zero.1 (hA i)),
      fun A C hA hC ↦ sig_zero.2 ((sig_zero.1 hA).inter hC)⟩
  | succ n ih =>
    intro X _ _ _ _
    obtain ⟨hU, hI⟩ := ih (X × (ℕ → ℕ))
    refine ⟨fun A hA ↦ ?_, fun A C hA hC ↦ ?_⟩
    · choose B hB hAB using hA
      let τ : X × (ℕ → ℕ) → X × (ℕ → ℕ) := fun p ↦ (p.1, fun i ↦ p.2 (i + 1))
      have hτ : Measurable τ := by fun_prop
      refine ⟨{p | τ p ∈ B (p.2 0)}, ?_, ?_⟩
      · have h := hU (fun i ↦ τ ⁻¹' (B i)ᶜ ∩ {p | p.2 0 = i}) fun i ↦
          hI _ _ ((hB i).preimage hτ) (measurableSet_eq_fun (by fun_prop) measurable_const)
        convert h
        ext p
        simp
      · ext x
        constructor
        · intro hx
          obtain ⟨i, hi⟩ := mem_iUnion.1 hx
          rw [hAB i] at hi
          obtain ⟨⟨y, w⟩, hy, rfl⟩ := hi
          exact ⟨(y, fun k ↦ Nat.casesOn k i w), hy, rfl⟩
        · rintro ⟨⟨y, w⟩, hy, rfl⟩
          refine mem_iUnion.2 ⟨w 0, ?_⟩
          rw [hAB]
          exact ⟨_, hy, rfl⟩
    · obtain ⟨B, hB, rfl⟩ := hA
      refine ⟨B ∩ Prod.fst ⁻¹' C, ?_, (image_inter_preimage _ _ _).symm⟩
      rw [compl_inter]
      exact union_of_iUnion hU hB (Sig.of_measurable (measurable_fst hC).compl)

/-- The classes are closed under countable unions. -/
theorem Sig.iUnion {A : ℕ → Set X} (hA : ∀ i, Sig n X (A i)) : Sig n X (⋃ i, A i) :=
  (closure_aux n X).1 A hA

/-- The classes are closed under unions of two sets. -/
theorem Sig.union {A B : Set X} (hA : Sig n X A) (hB : Sig n X B) : Sig n X (A ∪ B) :=
  union_of_iUnion (closure_aux n X).1 hA hB

/-- The intersection with a Borel set stays in the class. -/
theorem Sig.inter {A C : Set X} (hA : Sig n X A) (hC : MeasurableSet C) : Sig n X (A ∩ C) :=
  (closure_aux n X).2 A C hA hC

omit [SecondCountableTopology Z] in
/-- The classes of positive level are closed under projections along Polish spaces. -/
theorem Sig.proj [PolishSpace Z] {A : Set (X × Z)} (hA : Sig (n + 1) (X × Z) A) :
    Sig (n + 1) X (Prod.fst '' A) := by
  rcases isEmpty_or_nonempty Z with hZ | hZ
  · have : A = ∅ := eq_empty_of_forall_notMem fun p _ ↦ hZ.elim p.2
    rw [this, image_empty]
    exact Sig.of_measurable .empty
  obtain ⟨g, hg, hgs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Z
  obtain ⟨B, hB, rfl⟩ := hA
  let e : (ℕ → ℕ) → (ℕ → ℕ) × (ℕ → ℕ) := fun w ↦ (fun i ↦ w (2 * i), fun i ↦ w (2 * i + 1))
  have he : Surjective e := fun p ↦ by
    refine ⟨fun i ↦ if i % 2 = 0 then p.1 (i / 2) else p.2 (i / 2), Prod.ext ?_ ?_⟩
    · funext i
      simp [e]
    · funext i
      have h1 : (2 * i + 1) % 2 = 1 := by lia
      have h2 : (2 * i + 1) / 2 = i := by lia
      simp [e, h1, h2]
  have h1 : Measurable fun w : ℕ → ℕ ↦ (e w).1 := by fun_prop
  have h2 : Measurable fun w : ℕ → ℕ ↦ (e w).2 := by fun_prop
  refine ⟨(fun p : X × (ℕ → ℕ) ↦ ((p.1, g (e p.2).1), (e p.2).2)) ⁻¹' B, ?_, ?_⟩
  · exact hB.preimage ((measurable_fst.prodMk (hg.measurable.comp (h1.comp measurable_snd))).prodMk
      (h2.comp measurable_snd))
  · ext x
    constructor
    · rintro ⟨_, ⟨⟨⟨y, z⟩, w⟩, hy, rfl⟩, rfl⟩
      obtain ⟨v, rfl⟩ := hgs z
      obtain ⟨u, hu⟩ := he (v, w)
      refine ⟨(y, u), ?_, rfl⟩
      change ((y, g (e u).1), (e u).2) ∈ B
      rwa [hu]
    · rintro ⟨⟨y, u⟩, hy, rfl⟩
      exact ⟨_, ⟨_, hy, rfl⟩, rfl⟩

omit [SecondCountableTopology X] in
/-- Sets of level one in Polish spaces are projections of closed sets. -/
theorem Sig.exists_closed [PolishSpace X] {A : Set X} (hA : Sig 1 X A) :
    ∃ C : Set (X × (ℕ → ℕ)), IsClosed C ∧ A = Prod.fst '' C := by
  obtain ⟨B, hB, rfl⟩ := hA
  have h : AnalyticSet (Prod.fst '' B) :=
    ((sig_zero.1 hB).of_compl.analyticSet).image_of_continuous continuous_fst
  obtain ⟨W, _, _, k, hk, hr⟩ := analyticSet_iff_exists_polishSpace_range.1 h
  rcases isEmpty_or_nonempty W with hW | hW
  · exact ⟨∅, isClosed_empty, by rw [← hr, range_eq_empty, image_empty]⟩
  · obtain ⟨u, hu, hus⟩ := PolishSpace.exists_nat_nat_continuous_surjective W
    obtain ⟨f, hf, hr⟩ : ∃ f : (ℕ → ℕ) → X, Continuous f ∧ range f = Prod.fst '' B :=
      ⟨k ∘ u, hk.comp hu, by rw [hus.range_comp, hr]⟩
    refine ⟨{p | f p.2 = p.1}, isClosed_eq (hf.comp continuous_snd) continuous_fst, ?_⟩
    rw [← hr]
    ext x
    exact ⟨fun ⟨w, hw⟩ ↦ ⟨(x, w), hw, rfl⟩, fun ⟨p, hp, hx⟩ ↦ ⟨p.2, hx ▸ hp⟩⟩

/-- A second countable space has a base of open sets indexed by the natural numbers. -/
theorem exists_basis (X : Type) [TopologicalSpace X] [SecondCountableTopology X] :
    ∃ O : ℕ → Set X, (∃ i, O i = ∅) ∧ (∀ i, IsOpen (O i)) ∧
      ∀ U, IsOpen U → ∀ x ∈ U, ∃ i, x ∈ O i ∧ O i ⊆ U := by
  have hb := isBasis_countableBasis X
  obtain ⟨O, hO⟩ := ((countable_countableBasis X).insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨O, ?_, fun i ↦ ?_, fun U hU x hx ↦ ?_⟩
  · have h : ∅ ∈ range O := hO ▸ mem_insert _ _
    exact h
  · have h : O i ∈ insert ∅ (countableBasis X) := hO ▸ mem_range_self i
    rcases h with h | h
    · rw [h]
      exact isOpen_empty
    · exact hb.isOpen h
  · obtain ⟨V, hV, hxV, hVU⟩ := hb.exists_subset_of_mem_open hx hU
    have h : V ∈ range O := hO ▸ mem_insert_of_mem _ hV
    obtain ⟨i, rfl⟩ := h
    exact ⟨i, hxV, hVU⟩

/-- There are universal sets of every positive level. -/
theorem exists_universal (n : ℕ) : ∀ (X : Type) [TopologicalSpace X] [PolishSpace X]
    [MeasurableSpace X] [BorelSpace X],
    ∃ U : Set ((ℕ → ℕ) × X), Sig (n + 1) ((ℕ → ℕ) × X) U ∧
      ∀ A, Sig (n + 1) X A → ∃ y, ∀ x, (y, x) ∈ U ↔ x ∈ A := by
  induction n with
  | zero =>
    intro X _ _ _ _
    obtain ⟨O, ⟨i₀, h₀⟩, hO, hOb⟩ := exists_basis (X × (ℕ → ℕ))
    let W : Set (((ℕ → ℕ) × X) × (ℕ → ℕ)) := {p | ∀ k, (p.1.2, p.2) ∉ O (p.1.1 k)}
    have hW : MeasurableSet Wᶜ := by
      have : Wᶜ = ⋃ k, ⋃ i, {p | p.1.1 k = i} ∩ (fun p ↦ (p.1.2, p.2)) ⁻¹' O i := by
        ext p
        simp [W]
      rw [this]
      refine .iUnion fun k ↦ .iUnion fun i ↦ (measurableSet_eq_fun (by fun_prop)
        measurable_const).inter ((hO i).measurableSet.preimage (by fun_prop))
    refine ⟨Prod.fst '' W, ⟨W, sig_zero.2 hW, rfl⟩, fun A hA ↦ ?_⟩
    obtain ⟨C, hC, rfl⟩ := hA.exists_closed
    obtain ⟨y, hy⟩ := (to_countable {i | O i ⊆ Cᶜ}).exists_eq_range
      ⟨i₀, by simp only [mem_ofPred_eq, h₀, empty_subset]⟩
    refine ⟨y, fun x ↦ ⟨?_, ?_⟩⟩
    · rintro ⟨⟨⟨y', x'⟩, w⟩, hw, h⟩
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
      refine ⟨(x', w), ?_, rfl⟩
      by_contra hx
      obtain ⟨i, hi, hiC⟩ := hOb Cᶜ hC.isOpen_compl _ hx
      have h1 : i ∈ range y' := hy ▸ hiC
      obtain ⟨k, rfl⟩ := h1
      exact hw k hi
    · rintro ⟨⟨x', w⟩, hw, rfl⟩
      refine ⟨((y, x'), w), fun k hk ↦ ?_, rfl⟩
      have h1 : y k ∈ {i | O i ⊆ Cᶜ} := hy ▸ mem_range_self k
      exact h1 hk hw
  | succ n ih =>
    intro X _ _ _ _
    obtain ⟨V, hV, hVu⟩ := ih (X × (ℕ → ℕ))
    have hm : Measurable fun p : ((ℕ → ℕ) × X) × (ℕ → ℕ) ↦ (p.1.1, (p.1.2, p.2)) := by fun_prop
    refine ⟨Prod.fst '' {p : ((ℕ → ℕ) × X) × (ℕ → ℕ) | (p.1.1, (p.1.2, p.2)) ∉ V}, ⟨_, ?_, rfl⟩,
      fun A hA ↦ ?_⟩
    · have h := hV.preimage hm
      convert h
      ext p
      simp
    · obtain ⟨B, hB, rfl⟩ := hA
      obtain ⟨y, hy⟩ := hVu Bᶜ hB
      refine ⟨y, fun x ↦ ⟨?_, ?_⟩⟩
      · rintro ⟨⟨⟨y', x'⟩, w⟩, hw, h⟩
        obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
        exact ⟨(x', w), by_contra fun hx ↦ hw ((hy _).2 hx), rfl⟩
      · rintro ⟨⟨x', w⟩, hw, rfl⟩
        exact ⟨((y, x'), w), fun hx ↦ (hy _).1 hx hw, rfl⟩

/-- A continuous injection of the Baire space into the Cantor space. -/
def code (y : ℕ → ℕ) : ℕ → ℕ → Bool := fun i j ↦ decide (y i = j)

/-- The code is continuous. -/
theorem continuous_code : Continuous code :=
  continuous_pi fun i ↦ continuous_pi fun j ↦
    (continuous_of_discreteTopology (f := fun k : ℕ ↦ decide (k = j))).comp (continuous_apply i)

/-- The code is injective. -/
theorem code_injective : Injective code := fun y z h ↦ by
  funext i
  have h1 := congrFun (congrFun h i) (y i)
  simp only [code, decide_true] at h1
  exact (of_decide_eq_true h1.symm).symm

/-- The code has a Borel left inverse. -/
theorem exists_decode : ∃ g : (ℕ → ℕ → Bool) → ℕ → ℕ, Measurable g ∧ ∀ y, g (code y) = y := by
  obtain ⟨g, hg, hgc⟩ :=
    (continuous_code.measurableEmbedding code_injective).exists_measurable_extend measurable_id
      fun _ ↦ inferInstance
  exact ⟨g, hg, congrFun hgc⟩

/-- For every positive level there is a set in the Cantor space of this level whose complement does
not have this level. -/
theorem exists_not_compl (n : ℕ) : ∃ R : Set (ℕ → ℕ → Bool),
    Sig (n + 1) (ℕ → ℕ → Bool) R ∧ ¬ Sig (n + 1) (ℕ → ℕ → Bool) Rᶜ := by
  have : SeparableSpace (ℕ → ℕ → Bool) := SecondCountableTopology.to_separableSpace
  obtain ⟨U, hU, hUu⟩ := exists_universal n (ℕ → ℕ → Bool)
  obtain ⟨g, hg, hgc⟩ := exists_decode
  refine ⟨{k | (g k, k) ∈ U}, hU.preimage (hg.prodMk measurable_id), fun h ↦ ?_⟩
  obtain ⟨y, hy⟩ := hUu _ h
  have h1 := hy (code y)
  simp only [mem_compl_iff, mem_ofPred_eq, hgc] at h1
  exact iff_not_self h1

end TopologyByExample.OpenProblems.Resolved.CpProjectiveClass
