/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# The open colouring axiom for second countable spaces and monotone injections

The open colouring axiom for subsets of Baire space of size at most `ℵ₁` implies the same statement
for all second countable `T₀` spaces of that size: enumerate, for every point, the members of a
countable base containing it; the inverse of this map is continuous.

Two consequences are recorded in the form in which they are used. Finitely many open symmetric
relations on such a space, none of which holds between all pairs from some uncountable set, fail
simultaneously between all pairs from some uncountable set. And between any two uncountable sets of
reals, the first of size `ℵ₁`, there is a strictly monotone or strictly antitone injection defined
on an uncountable subset of the first.

The open colouring axiom and these applications are due to S. Todorcevic.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.OpenColouring

open SetTheory

/-- The open colouring axiom for second countable `T₀` spaces of size at most `ℵ₁`. -/
theorem ocaAleph1_secondCountable (hOCA : OCAAleph1) {S : Type} [TopologicalSpace S]
    [SecondCountableTopology S] [T0Space S] (hS : #S ≤ ℵ₁) {K : Set (S × S)} (hK : IsOpen K)
    (hsymm : ∀ x y, (x, y) ∈ K → (y, x) ∈ K) :
    (∃ H : Set S, ¬H.Countable ∧ ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K) ∨
      ∃ C : ℕ → Set S, (∀ x, ∃ n, x ∈ C n) ∧ ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, x ≠ y → (x, y) ∉ K := by
  classical
  obtain ⟨B, hBne, hB⟩ : ∃ B : ℕ → Set S, (∀ x, ∃ n, x ∈ B n) ∧
      ∀ x, ∀ U : Set S, IsOpen U → x ∈ U → ∃ n, x ∈ B n ∧ B n ⊆ U := by
    have hc := countable_countableBasis S
    by_cases hne : (countableBasis S).Nonempty
    · obtain ⟨f, hf⟩ := hc.exists_eq_range hne
      have hbase (x : S) (U : Set S) (hU : IsOpen U) (hx : x ∈ U) : ∃ n, x ∈ f n ∧ f n ⊆ U := by
        obtain ⟨V, hV, hxV, hVU⟩ := (isBasis_countableBasis S).exists_subset_of_mem_open hx hU
        rw [hf] at hV
        obtain ⟨n, rfl⟩ := hV
        exact ⟨n, hxV, hVU⟩
      refine ⟨f, fun x ↦ ?_, hbase⟩
      obtain ⟨n, hn, _⟩ := hbase x _ isOpen_univ (mem_univ x)
      exact ⟨n, hn⟩
    · refine ⟨fun _ ↦ Set.univ, fun x ↦ ⟨0, mem_univ x⟩, fun x U hU hx ↦ ?_⟩
      obtain ⟨V, hV, -⟩ := (isBasis_countableBasis S).exists_subset_of_mem_open hx hU
      exact (hne ⟨V, hV⟩).elim
  have hcode (x : S) : ∃ f : ℕ → ℕ, {n | x ∈ B n} = range f :=
    (to_countable _).exists_eq_range (hBne x)
  choose φ hφ using hcode
  have hmem (x : S) (n : ℕ) : x ∈ B (φ x n) := by
    have : φ x n ∈ {n | x ∈ B n} := hφ x ▸ mem_range_self n
    exact this
  have hinj : Function.Injective φ := by
    intro x y hxy
    refine (inseparable_iff_forall_isOpen.2 fun U hU ↦ ?_).eq
    have key {x y : S} (hxy : φ x = φ y) (hx : x ∈ U) : y ∈ U := by
      obtain ⟨n, hn, hnU⟩ := hB x U hU hx
      have : n ∈ {n | x ∈ B n} := hn
      rw [hφ, hxy, ← hφ] at this
      exact hnU this
    exact ⟨key hxy, key hxy.symm⟩
  let K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ)) :=
    {p | ∃ i j, B (p.1 i) ×ˢ B (p.2 j) ⊆ K}
  have hK₀ (x y : S) : (φ x, φ y) ∈ K₀ ↔ (x, y) ∈ K := by
    constructor
    · rintro ⟨i, j, h⟩
      exact h ⟨hmem x i, hmem y j⟩
    · intro h
      obtain ⟨U, V, hU, hV, hx, hy, hUV⟩ := isOpen_prod_iff.1 hK x y h
      obtain ⟨n, hn, hnU⟩ := hB x U hU hx
      obtain ⟨m, hm, hmV⟩ := hB y V hV hy
      obtain ⟨i, rfl⟩ : n ∈ range (φ x) := hφ x ▸ hn
      obtain ⟨j, rfl⟩ : m ∈ range (φ y) := hφ y ▸ hm
      exact ⟨i, j, (prod_mono hnU hmV).trans hUV⟩
  have hopen : IsOpen K₀ := by
    have : K₀ = ⋃ i, ⋃ j, {p : (ℕ → ℕ) × (ℕ → ℕ) | B (p.1 i) ×ˢ B (p.2 j) ⊆ K} := by
      ext p
      simp [K₀]
    rw [this]
    refine isOpen_iUnion fun i ↦ isOpen_iUnion fun j ↦ ?_
    have hc : Continuous fun p : (ℕ → ℕ) × (ℕ → ℕ) ↦ (p.1 i, p.2 j) := by fun_prop
    exact (isOpen_discrete {q : ℕ × ℕ | B q.1 ×ˢ B q.2 ⊆ K}).preimage hc
  have hs (f g : ℕ → ℕ) (h : (f, g) ∈ K₀) : (g, f) ∈ K₀ := by
    obtain ⟨i, j, h⟩ := h
    exact ⟨j, i, fun p hp ↦ hsymm _ _ (h ⟨hp.2, hp.1⟩)⟩
  rcases hOCA (range φ) (mk_range_le.trans hS) K₀ hopen hs with ⟨H, hH, hHc, hHK⟩ | ⟨C, hC, hCK⟩
  · refine Or.inl ⟨φ ⁻¹' H, fun hc ↦ hHc ?_, fun x hx y hy hne ↦
      (hK₀ x y).1 (hHK _ hx _ hy (hinj.ne hne))⟩
    rw [← image_preimage_eq_of_subset hH]
    exact hc.image φ
  · refine Or.inr ⟨fun n ↦ φ ⁻¹' C n, fun x ↦ ?_,
      fun n x hx y hy hne h ↦ hCK n _ hx _ hy (hinj.ne hne) ((hK₀ x y).2 h)⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hC (mem_range_self x))
    exact ⟨n, hn⟩

/-- An uncountable set has an uncountable subset on which an open symmetric relation holds between
all distinct points or between none. -/
theorem exists_homogeneous (hOCA : OCAAleph1) {S : Type} [TopologicalSpace S]
    [SecondCountableTopology S] [T0Space S] (hS : #S ≤ ℵ₁) {K : Set (S × S)} (hK : IsOpen K)
    (hsymm : ∀ x y, (x, y) ∈ K → (y, x) ∈ K) {A : Set S} (hA : ¬A.Countable) :
    ∃ H ⊆ A, ¬H.Countable ∧ ((∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K) ∨
      ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∉ K) := by
  have hc : Continuous fun p : A × A ↦ ((p.1 : S), (p.2 : S)) := by fun_prop
  rcases ocaAleph1_secondCountable hOCA (S := A) ((mk_set_le A).trans hS) (hK.preimage hc)
    (fun x y h ↦ hsymm _ _ h) with ⟨H, hH, hHK⟩ | ⟨C, hC, hCK⟩
  · refine ⟨Subtype.val '' H, Subtype.coe_image_subset _ _, fun h ↦ hH ?_, Or.inl ?_⟩
    · exact countable_of_injective_of_countable_image Subtype.val_injective.injOn h
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
      exact hHK x hx y hy fun h ↦ hne (congrArg Subtype.val h)
  · obtain ⟨n, hn⟩ : ∃ n, ¬(C n).Countable := by
      by_contra! h
      have hu : (⋃ n, C n) = Set.univ := eq_univ_of_forall fun x ↦ mem_iUnion.2 (hC x)
      exact hA (countable_univ_iff.1 (hu ▸ countable_iUnion h)).to_set
    refine ⟨Subtype.val '' C n, Subtype.coe_image_subset _ _, fun h ↦ hn ?_, Or.inr ?_⟩
    · exact countable_of_injective_of_countable_image Subtype.val_injective.injOn h
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne
      exact hCK n x hx y hy fun h ↦ hne (congrArg Subtype.val h)

/-- Finitely many open symmetric relations without uncountable complete sets have a common
uncountable independent set. -/
theorem exists_independent (hOCA : OCAAleph1) {S ι : Type} [TopologicalSpace S]
    [SecondCountableTopology S] [T0Space S] (hS : #S ≤ ℵ₁) {A : Set S} (hA : ¬A.Countable)
    (T : Finset ι) (K : ι → Set (S × S)) (hK : ∀ i ∈ T, IsOpen (K i))
    (hsymm : ∀ i ∈ T, ∀ x y, (x, y) ∈ K i → (y, x) ∈ K i)
    (hno : ∀ i ∈ T, ∀ H ⊆ A, ¬H.Countable → ¬∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K i) :
    ∃ H ⊆ A, ¬H.Countable ∧ ∀ i ∈ T, ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∉ K i := by
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨A, Subset.rfl, hA, by simp⟩
  | insert i T _ ih =>
    obtain ⟨H, hHA, hH, hHT⟩ := ih (fun j hj ↦ hK j (Finset.mem_insert_of_mem hj))
      (fun j hj ↦ hsymm j (Finset.mem_insert_of_mem hj))
      (fun j hj ↦ hno j (Finset.mem_insert_of_mem hj))
    obtain ⟨H', hH'H, hH', h | h⟩ := exists_homogeneous hOCA hS
      (hK i (Finset.mem_insert_self i T)) (hsymm i (Finset.mem_insert_self i T)) hH
    · exact (hno i (Finset.mem_insert_self i T) H' (hH'H.trans hHA) hH' h).elim
    · refine ⟨H', hH'H.trans hHA, hH', fun j hj x hx y hy hne ↦ ?_⟩
      rcases Finset.mem_insert.1 hj with rfl | hj
      · exact h x hx y hy hne
      · exact hHT j hj x (hH'H hx) y (hH'H hy) hne

/-! ### Monotone injections between sets of reals -/

theorem exists_split {P : Set ℝ} (hP : ¬P.Countable) :
    ∃ r, ¬(P ∩ Iio r).Countable ∧ ¬(P ∩ Ioi r).Countable := by
  let Q : Set ℝ := {x ∈ P | ∀ U : Set ℝ, IsOpen U → x ∈ U → ¬(P ∩ U).Countable}
  have hQ : ¬Q.Countable := by
    intro hc
    have hrest : (P \ Q).Countable := by
      have hex (x : ↥(P \ Q)) : ∃ V ∈ countableBasis ℝ, (x : ℝ) ∈ V ∧ (P ∩ V).Countable := by
        have hx : ¬∀ U : Set ℝ, IsOpen U → (x : ℝ) ∈ U → ¬(P ∩ U).Countable :=
          fun h ↦ x.property.2 ⟨x.property.1, h⟩
        push Not at hx
        obtain ⟨U, hU, hxU, hUc⟩ := hx
        obtain ⟨V, hV, hxV, hVU⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hxU hU
        exact ⟨V, hV, hxV, hUc.mono (inter_subset_inter_right P hVU)⟩
      have hcov : P \ Q ⊆ ⋃ V ∈ {V ∈ countableBasis ℝ | (P ∩ V).Countable}, P ∩ V := by
        intro x hx
        obtain ⟨V, hV, hxV, hVc⟩ := hex ⟨x, hx⟩
        exact mem_iUnion₂.2 ⟨V, ⟨hV, hVc⟩, hx.1, hxV⟩
      refine Countable.mono hcov (Countable.biUnion ?_ fun V hV ↦ hV.2)
      exact (countable_countableBasis ℝ).mono fun V hV ↦ hV.1
    refine hP ((hrest.union hc).mono fun x hx ↦ ?_)
    by_cases h : x ∈ Q
    · exact Or.inr h
    · exact Or.inl ⟨hx, h⟩
  obtain ⟨x, hx, y, hy, hxy⟩ : Q.Nontrivial := by
    by_contra h
    exact hQ (not_nontrivial_iff.1 h).countable
  wlog hlt : x < y generalizing x y
  · exact this y hy x hx hxy.symm (lt_of_le_of_ne (not_lt.1 hlt) hxy.symm)
  exact ⟨(x + y) / 2, hx.2 _ isOpen_Iio (show x < (x + y) / 2 by linarith),
    hy.2 _ isOpen_Ioi (show (x + y) / 2 < y by linarith)⟩

theorem mk_of_not_countable {P : Set ℝ} (hP : ¬P.Countable) : ℵ₁ ≤ #P := by
  rw [← succ_aleph0, Order.succ_le_iff]
  exact not_le.1 fun h ↦ hP (le_aleph0_iff_set_countable.1 h)

/-- Between two uncountable sets of reals, the first of size at most `ℵ₁`, there is an injection
on an uncountable subset of the first that is strictly monotone or strictly antitone. -/
theorem exists_monotone (hOCA : OCAAleph1) {P Q : Set ℝ} (hP : ¬P.Countable) (hP₁ : #P ≤ ℵ₁)
    (hQ : ¬Q.Countable) :
    ∃ A ⊆ P, ¬A.Countable ∧ ∃ h : ℝ → ℝ, MapsTo h A Q ∧
      (StrictMonoOn h A ∨ StrictAntiOn h A) := by
  classical
  obtain ⟨g⟩ : #P ≤ #Q := hP₁.trans (mk_of_not_countable hQ)
  let G : P → ℝ × ℝ := fun x ↦ (x, g x)
  let _ : TopologicalSpace P := induced G inferInstance
  have hG : IsInducing G := ⟨rfl⟩
  have hGi : Function.Injective G := fun x y h ↦ Subtype.ext (congrArg Prod.fst h)
  have : T0Space P := (IsEmbedding.mk hG hGi).t0Space
  have : SecondCountableTopology P := hG.secondCountableTopology
  let K : Set (P × P) := {p | 0 < ((p.1 : ℝ) - p.2) * ((g p.1 : ℝ) - g p.2)}
  have hc₁ : Continuous fun x : P ↦ (x : ℝ) := continuous_fst.comp hG.continuous
  have hc₂ : Continuous fun x : P ↦ (g x : ℝ) := continuous_snd.comp hG.continuous
  have hK : IsOpen K := isOpen_lt continuous_const
    (((hc₁.comp continuous_fst).sub (hc₁.comp continuous_snd)).mul
      ((hc₂.comp continuous_fst).sub (hc₂.comp continuous_snd)))
  have hs (x y : P) (h : (x, y) ∈ K) : (y, x) ∈ K := by
    change 0 < _ at h ⊢
    simp only at h ⊢
    nlinarith
  obtain ⟨H, -, hH, hhom⟩ := exists_homogeneous hOCA hP₁ hK hs (A := Set.univ)
    (fun h ↦ hP (countable_univ_iff.1 h).to_set)
  let h : ℝ → ℝ := fun x ↦ if hx : x ∈ P then g ⟨x, hx⟩ else 0
  have hh (x : P) : h x = g x := dite_eq_left x.property
  refine ⟨Subtype.val '' H, Subtype.coe_image_subset _ _, fun hc ↦ hH ?_, h, ?_, ?_⟩
  · exact countable_of_injective_of_countable_image Subtype.val_injective.injOn hc
  · rintro _ ⟨x, _, rfl⟩
    rw [hh]
    exact (g x).property
  · rcases hhom with hhom | hhom
    · left
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
      have hK : 0 < ((x : ℝ) - y) * ((g x : ℝ) - g y) :=
        hhom x hx y hy fun h ↦ hxy.ne (congrArg Subtype.val h)
      rw [hh, hh]
      by_contra hn
      nlinarith
    · right
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
      have hne : x ≠ y := fun h ↦ hxy.ne (congrArg Subtype.val h)
      have hK : ¬0 < ((x : ℝ) - y) * ((g x : ℝ) - g y) := hhom x hx y hy hne
      rw [hh, hh]
      refine lt_of_le_of_ne ?_ fun h ↦ hne (g.injective (Subtype.ext h)).symm
      by_contra hn
      exact hK (mul_pos_of_neg_of_neg (by linarith) (by linarith))

/-- An uncountable set of `ℵ₁` reals has an uncountable subset with an increasing injection into
the set all of whose values lie above the subset. -/
theorem exists_shift (hOCA : OCAAleph1) {P : Set ℝ} (hP : ¬P.Countable) (hP₁ : #P ≤ ℵ₁) :
    ∃ A ⊆ P, ¬A.Countable ∧ ∃ h : ℝ → ℝ, MapsTo h A P ∧ StrictMonoOn h A ∧
      ∀ a ∈ A, ∀ b ∈ A, a < h b := by
  obtain ⟨r, h₁, h₂⟩ := exists_split hP
  obtain ⟨s, h₃, h₄⟩ := exists_split h₂
  have hle {Q : Set ℝ} (h : Q ⊆ P) : #Q ≤ ℵ₁ := (mk_le_mk_of_subset h).trans hP₁
  obtain ⟨A, hA, hAc, g, hg, hmono | hanti⟩ :=
    exists_monotone hOCA h₁ (hle inter_subset_left) h₃
  · exact ⟨A, hA.trans inter_subset_left, hAc, g, fun x hx ↦ (hg hx).1.1, hmono,
      fun a ha b hb ↦ (hA ha).2.trans (hg hb).1.2⟩
  have hinj : InjOn g A := hanti.injOn
  have hB : ¬(g '' A).Countable := fun h ↦ hAc (countable_of_injective_of_countable_image hinj h)
  have hBs : g '' A ⊆ P ∩ Ioi r ∩ Iio s := image_subset_iff.2 hg
  obtain ⟨B, hBA, hBc, k, hk, hmono' | hanti'⟩ := exists_monotone hOCA hB
    (hle (hBs.trans (inter_subset_left.trans inter_subset_left))) h₄
  · exact ⟨B, (hBA.trans hBs).trans (inter_subset_left.trans inter_subset_left), hBc, k,
      fun x hx ↦ (hk hx).1.1, hmono', fun a ha b hb ↦ (hBs (hBA ha)).2.trans (hk hb).2⟩
  · refine ⟨A ∩ g ⁻¹' B, inter_subset_left.trans (hA.trans inter_subset_left), fun h ↦ hBc ?_,
      k ∘ g, fun x hx ↦ (hk hx.2).1.1, fun x hx y hy hxy ↦ ?_, fun a ha b hb ↦ ?_⟩
    · refine (h.image g).mono fun y hy ↦ ?_
      obtain ⟨x, hx, rfl⟩ := hBA hy
      exact ⟨x, ⟨hx, hy⟩, rfl⟩
    · exact hanti' hy.2 hx.2 (hanti hx.1 hy.1 hxy)
    · exact (hA ha.1).2.trans (hk hb.2).1.2

end TopologyByExample.OpenProblems.Resolved.OpenColouring
