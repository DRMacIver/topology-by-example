/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Constructions.SumProd

/-!
# Topological sums of copies of a space

This file has a form of Pełczyński's decomposition method for topological sums, and a gluing
lemma.

* If a space `A` is the sum of infinitely many clopen parts each of which has a clopen subset
  homeomorphic to `A`, then `A` is homeomorphic to `ℕ × A`.
* If `A` and `B` are homeomorphic to `ℕ × A` and `ℕ × B`, and each of them is homeomorphic to a
  clopen subset of the other, then they are homeomorphic.
* If the complements of a point `p` of `X` and a point `q` of `Y` are divided into sequences of
  copies of the same space which converge to these points, then there is a homeomorphism from `X`
  to `Y` which maps `p` to `q`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ClopenSums

variable {A B C D : Type} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace C]
  [TopologicalSpace D]

private theorem prodSum (A B : Type) [TopologicalSpace A] [TopologicalSpace B] :
    Nonempty (ℕ × (A ⊕ B) ≃ₜ ℕ × A ⊕ ℕ × B) := ⟨Homeomorph.prodSumDistrib⟩

private theorem natProdNat (A : Type) [TopologicalSpace A] : Nonempty (ℕ × ℕ × A ≃ₜ ℕ × A) :=
  ⟨(Homeomorph.prodAssoc ℕ ℕ A).symm.trans
    (Nat.pairEquiv.toHomeomorphOfDiscrete.prodCongr (Homeomorph.refl A))⟩

private theorem natProd (A : Type) [TopologicalSpace A] : Nonempty (ℕ × A ≃ₜ ℕ × A ⊕ A) :=
  ⟨(((Equiv.natEquivNatSumPUnit.{0}.toHomeomorphOfDiscrete).prodCongr
    (Homeomorph.refl A)).trans Homeomorph.sumProdDistrib).trans
      ((Homeomorph.refl _).sumCongr (Homeomorph.punitProd A))⟩

/-- A space is the sum of a clopen subset and its complement. -/
theorem sumCompl {S : Set A} (hS : IsClopen S) : Nonempty (S ⊕ (Sᶜ : Set A) ≃ₜ A) := by
  classical
  refine ⟨(Equiv.Set.sumCompl S).toHomeomorphOfContinuousOpen ?_ ?_⟩
  · have : ⇑(Equiv.Set.sumCompl S) = Sum.elim Subtype.val Subtype.val := by
      ext x
      cases x <;> simp
    rw [this]
    exact continuous_subtypeVal.sumElim continuous_subtypeVal
  · have : ⇑(Equiv.Set.sumCompl S) = Sum.elim Subtype.val Subtype.val := by
      ext x
      cases x <;> simp
    rw [this]
    exact hS.isOpen.isOpenMap_subtypeVal.sumElim hS.compl.isOpen.isOpenMap_subtypeVal

/-- If `A` is the sum of infinitely many parts each of which has a clopen subset homeomorphic to
`A`, then `A` is homeomorphic to `ℕ × A`. -/
theorem absorb {S : ℕ → Set A} (hS : ∀ k, IsOpen (S k)) (hcov : ∀ x, ∃ k, x ∈ S k)
    (hdisj : ∀ k l x, x ∈ S k → x ∈ S l → k = l) {T : ℕ → Set A} (hT : ∀ k, IsClopen (T k))
    (hTS : ∀ k, T k ⊆ S k) (he : ∀ k, Nonempty (A ≃ₜ T k)) : Nonempty (A ≃ₜ ℕ × A) := by
  let e (k : ℕ) : A ≃ₜ T k := (he k).some
  let f : ℕ × A → A := fun p => (e p.1 p.2).val
  have hf : IsOpenEmbedding f := by
    refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ ?_ ?_
    · exact continuous_prod_of_discrete_left.mpr fun k =>
        continuous_subtypeVal.comp (e k).continuous
    · rintro ⟨k, x⟩ ⟨l, y⟩ h
      obtain rfl : k = l := by
        refine hdisj k l (f (k, x)) (hTS k (e k x).property) ?_
        rw [h]
        exact hTS l (e l y).property
      exact congrArg (Prod.mk k) ((e k).injective (Subtype.ext h))
    · intro U hU
      have : f '' U = ⋃ k, (fun x => (e k x).val) '' (Prod.mk k ⁻¹' U) := by
        ext x
        constructor
        · rintro ⟨⟨k, y⟩, h, rfl⟩
          exact mem_iUnion.mpr ⟨k, y, h, rfl⟩
        · intro h
          obtain ⟨k, y, h', rfl⟩ := mem_iUnion.mp h
          exact ⟨(k, y), h', rfl⟩
      rw [this]
      refine isOpen_iUnion fun k => ?_
      exact ((hT k).isOpen.isOpenMap_subtypeVal.comp (e k).isOpenMap) _
        (hU.preimage (Continuous.prodMk_right k))
  have hr : IsClopen (range f) := by
    refine ⟨⟨?_⟩, hf.isOpen_range⟩
    have : (range f)ᶜ = ⋃ k, S k \ T k := by
      ext x
      constructor
      · intro hx
        obtain ⟨k, hk⟩ := hcov x
        refine mem_iUnion.mpr ⟨k, hk, fun h => hx ⟨(k, (e k).symm ⟨x, h⟩), ?_⟩⟩
        simp [f]
      · rintro hx ⟨⟨k, y⟩, rfl⟩
        obtain ⟨l, h1, h2⟩ := mem_iUnion.mp hx
        obtain rfl := hdisj k l _ (hTS k (e k y).property) h1
        exact h2 (e k y).property
    rw [this]
    exact isOpen_iUnion fun k => (hS k).sdiff (hT k).isClosed
  obtain ⟨i₁⟩ := sumCompl hr
  let R := ((range f)ᶜ : Set A)
  let i₂ : ℕ × A ⊕ R ≃ₜ A := (hf.isEmbedding.toHomeomorph.sumCongr (Homeomorph.refl R)).trans i₁
  obtain ⟨i₃⟩ := prodSum (ℕ × A) R
  obtain ⟨i₄⟩ := natProdNat A
  obtain ⟨i₅⟩ := natProd R
  let i₆ : ℕ × A ≃ₜ ℕ × A ⊕ ℕ × R := ((Homeomorph.refl ℕ).prodCongr i₂.symm).trans
    (i₃.trans (i₄.sumCongr (Homeomorph.refl _)))
  exact ⟨((i₆.trans (((Homeomorph.refl _).sumCongr i₅).trans
    ((Homeomorph.sumAssoc _ _ _).symm.trans (i₆.symm.sumCongr (Homeomorph.refl R))))).trans
      i₂).symm⟩

private theorem absorb_summand (hA : Nonempty (A ≃ₜ ℕ × A)) (hB : Nonempty (B ≃ₜ ℕ × B))
    (h : Nonempty (A ⊕ C ≃ₜ B)) : Nonempty (B ≃ₜ A ⊕ B) := by
  obtain ⟨a⟩ := hA
  obtain ⟨b⟩ := hB
  obtain ⟨c⟩ := h
  obtain ⟨i₁⟩ := prodSum A C
  obtain ⟨i₂⟩ := natProd A
  let i₃ : B ≃ₜ ℕ × A ⊕ ℕ × C := b.trans (((Homeomorph.refl ℕ).prodCongr c.symm).trans i₁)
  exact ⟨i₃.trans (((i₂.trans (Homeomorph.sumComm _ _)).sumCongr (Homeomorph.refl _)).trans
    ((Homeomorph.sumAssoc _ _ _).trans ((Homeomorph.refl A).sumCongr i₃.symm)))⟩

/-- Two spaces are homeomorphic if each of them is homeomorphic to a clopen subset of the other and
to the sum of countably many copies of itself. -/
theorem homeomorph_of_clopen (hA : Nonempty (A ≃ₜ ℕ × A)) (hB : Nonempty (B ≃ₜ ℕ × B))
    {S : Set B} (hS : IsClopen S) (hAS : Nonempty (A ≃ₜ S)) {T : Set A} (hT : IsClopen T)
    (hBT : Nonempty (B ≃ₜ T)) : Nonempty (A ≃ₜ B) := by
  obtain ⟨i₁⟩ := hAS
  obtain ⟨i₂⟩ := hBT
  obtain ⟨i₃⟩ := sumCompl hS
  obtain ⟨i₄⟩ := sumCompl hT
  obtain ⟨i₅⟩ := absorb_summand hA hB ⟨(i₁.sumCongr (Homeomorph.refl _)).trans i₃⟩
  obtain ⟨i₆⟩ := absorb_summand hB hA ⟨(i₂.sumCongr (Homeomorph.refl _)).trans i₄⟩
  exact ⟨i₆.trans ((Homeomorph.sumComm _ _).trans i₅.symm)⟩

/-- A space homeomorphic to the sum of countably many copies of itself is the sum of two copies. -/
theorem sum_self (hA : Nonempty (A ≃ₜ ℕ × A)) : Nonempty (A ⊕ A ≃ₜ A) := by
  obtain ⟨a⟩ := hA
  exact ⟨(a.sumCongr a).trans (Homeomorph.sumProdDistrib.symm.trans
    ((Equiv.natSumNatEquivNat.toHomeomorphOfDiscrete.prodCongr (Homeomorph.refl A)).trans
      a.symm))⟩

/-! ### Gluing -/

/-- The complement of `p` is the sum of a sequence of copies of `Z` which converges to `p`. -/
structure Rings (X : Type) [TopologicalSpace X] (p : X) (Z : Type) [TopologicalSpace Z]
    (j : ℕ → Z → X) : Prop where
  isOpenEmbedding : ∀ k, IsOpenEmbedding (j k)
  disjoint : ∀ k l z w, j k z = j l w → k = l
  ne : ∀ k z, j k z ≠ p
  cover : ∀ x, x = p ∨ ∃ k z, j k z = x
  tendsto : ∀ U : Set X, IsOpen U → p ∈ U → ∃ N, ∀ k, N ≤ k → ∀ z, j k z ∈ U
  isOpen_tail : ∀ N, IsOpen {x | x = p ∨ ∃ k, N ≤ k ∧ ∃ z, j k z = x}

section Glue

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {p : X} {q : Y} {j : ℕ → Z → X} {j' : ℕ → Z → Y}

open Classical in
private noncomputable def glue (j : ℕ → Z → X) (q : Y) (j' : ℕ → Z → Y) (x : X) : Y :=
  if h : ∃ s : ℕ × Z, j s.1 s.2 = x then j' h.choose.1 h.choose.2 else q

omit [TopologicalSpace Y] in
private theorem glue_center (h : Rings X p Z j) : glue j q j' p = q := by
  refine dite_eq_right ?_
  rintro ⟨s, hs⟩
  exact h.ne _ _ hs

omit [TopologicalSpace Y] in
private theorem glue_apply (h : Rings X p Z j) (k : ℕ) (z : Z) :
    glue j q j' (j k z) = j' k z := by
  have h1 : ∃ s : ℕ × Z, j s.1 s.2 = j k z := ⟨(k, z), rfl⟩
  have h2 := h1.choose_spec
  have h3 : h1.choose.1 = k := h.disjoint _ _ _ _ h2
  rw [h3] at h2
  rw [glue, dite_eq_left h1, h3, (h.isOpenEmbedding k).injective h2]

private theorem continuous_glue (h : Rings X p Z j) (h' : Rings Y q Z j') :
    Continuous (glue j q j') := by
  rw [continuous_iff_continuousAt]
  intro x
  rcases h.cover x with rfl | ⟨k, z, rfl⟩
  · rw [ContinuousAt, glue_center h]
    intro U hU
    obtain ⟨V, hVU, hV, hqV⟩ := mem_nhds_iff.mp hU
    obtain ⟨N, hN⟩ := h'.tendsto V hV hqV
    refine mem_map.mpr (mem_of_superset ((h.isOpen_tail N).mem_nhds (.inl rfl)) ?_)
    rintro y (rfl | ⟨k, hk, z, rfl⟩)
    · rw [mem_preimage, glue_center h]
      exact hVU hqV
    · rw [mem_preimage, glue_apply h]
      exact hVU (hN k hk z)
  · rw [← (h.isOpenEmbedding k).continuousAt_iff]
    have : glue j q j' ∘ j k = j' k := funext fun z => glue_apply h k z
    rw [this]
    exact (h'.isOpenEmbedding k).continuous.continuousAt

private theorem glue_glue (h : Rings X p Z j) (h' : Rings Y q Z j') (x : X) :
    glue j' p j (glue j q j' x) = x := by
  rcases h.cover x with rfl | ⟨k, z, rfl⟩
  · rw [glue_center h, glue_center h']
  · rw [glue_apply h, glue_apply h']

/-- Two points whose complements are divided in the same way can be mapped to each other. -/
theorem exists_homeomorph (h : Rings X p Z j) (h' : Rings Y q Z j') : ∃ f : X ≃ₜ Y, f p = q :=
  ⟨⟨⟨glue j q j', glue j' p j, glue_glue h h', glue_glue h' h⟩, continuous_glue h h',
    continuous_glue h' h⟩, glue_center h⟩

/-- A nested sequence of clopen neighbourhoods which form a base at a point gives such a
division. -/
theorem rings_of_nested [T1Space X] {U : ℕ → Set X} (hU : ∀ k, IsClopen (U k))
    (hU0 : U 0 = univ) (hanti : Antitone U) (hp : ∀ k, p ∈ U k)
    (hbase : ∀ V, IsOpen V → p ∈ V → ∃ k, U k ⊆ V) (hj : ∀ k, IsOpenEmbedding (j k))
    (hr : ∀ k, range (j k) = U k \ U (k + 1)) : Rings X p Z j := by
  classical
  have h1 (k : ℕ) (z : Z) : j k z ∈ U k \ U (k + 1) := hr k ▸ mem_range_self z
  have h2 (k l : ℕ) (z w : Z) (h : j k z = j l w) : ¬ k < l := fun hkl =>
    (h1 k z).2 (h ▸ hanti (Nat.succ_le_of_lt hkl) (h1 l w).1)
  have h3 (x : X) : x = p ∨ ∃ k z, j k z = x := by
    by_cases hx : x = p
    · exact .inl hx
    · obtain ⟨k, hk⟩ := hbase {x}ᶜ isOpen_compl_singleton fun h => hx h.symm
      have h4 : ∃ k, x ∉ U k := ⟨k, fun h => hk h rfl⟩
      obtain ⟨m, hm⟩ : ∃ m, Nat.find h4 = m + 1 := Nat.exists_eq_succ_of_ne_zero fun h0 => by
        have := Nat.find_spec h4
        rw [h0, hU0] at this
        exact this trivial
      have h5 : x ∈ range (j m) := by
        rw [hr]
        refine ⟨not_not.mp (Nat.find_min h4 (m := m) (by lia)), ?_⟩
        rw [← hm]
        exact Nat.find_spec h4
      obtain ⟨z, hz⟩ := h5
      exact .inr ⟨m, z, hz⟩
  refine ⟨hj, fun k l z w h => ?_, fun k z h => (h1 k z).2 (h ▸ hp _), h3, fun V hV hpV => ?_,
    fun N => ?_⟩
  · exact le_antisymm (not_lt.mp (h2 l k w z h.symm)) (not_lt.mp (h2 k l z w h))
  · obtain ⟨N, hN⟩ := hbase V hV hpV
    exact ⟨N, fun k hk z => hN (hanti hk (h1 k z).1)⟩
  · convert (hU N).isOpen with x
    constructor
    · rintro (rfl | ⟨k, hk, z, rfl⟩)
      · exact hp N
      · exact hanti hk (h1 k z).1
    · intro hx
      rcases h3 x with h | ⟨k, z, rfl⟩
      · exact .inl h
      · refine .inr ⟨k, ?_, z, rfl⟩
        by_contra! hk
        exact (h1 k z).2 (hanti (Nat.succ_le_of_lt hk) hx)

/-- The union of two disjoint clopen sets which are empty or copies of `Z`, but not both empty, is
a copy of `Z` if `Z` is the sum of two copies of itself. -/
theorem exists_openEmbedding (hZ : Nonempty (Z ⊕ Z ≃ₜ Z)) {P N : Set X} (hP : IsOpen P)
    (hN : IsOpen N) (hd : Disjoint P N) (hP' : P = ∅ ∨ Nonempty (Z ≃ₜ P))
    (hN' : N = ∅ ∨ Nonempty (Z ≃ₜ N)) (hne : P.Nonempty ∨ N.Nonempty) :
    ∃ j : Z → X, IsOpenEmbedding j ∧ range j = P ∪ N := by
  have key {P : Set X} (hP : IsOpen P) (h : Nonempty (Z ≃ₜ P)) :
      ∃ j : Z → X, IsOpenEmbedding j ∧ range j = P := by
    obtain ⟨i⟩ := h
    refine ⟨fun z => (i z).val, hP.isOpenEmbedding_subtypeVal.comp i.isOpenEmbedding, ?_⟩
    ext x
    refine ⟨fun ⟨z, hz⟩ => hz ▸ (i z).property, fun hx => ⟨i.symm ⟨x, hx⟩, by simp⟩⟩
  rcases hP' with rfl | hP'
  · rcases hN' with rfl | hN'
    · rcases hne with ⟨_, h⟩ | ⟨_, h⟩ <;> exact h.elim
    · simpa using key hN hN'
  · rcases hN' with rfl | hN'
    · simpa using key hP hP'
    · obtain ⟨j₁, h1, h2⟩ := key hP hP'
      obtain ⟨j₂, h3, h4⟩ := key hN hN'
      obtain ⟨i⟩ := hZ
      refine ⟨Sum.elim j₁ j₂ ∘ i.symm, IsOpenEmbedding.comp ?_ i.symm.isOpenEmbedding, ?_⟩
      · refine IsOpenEmbedding.of_continuous_injective_isOpenMap
          (h1.continuous.sumElim h3.continuous) ?_ (h1.isOpenMap.sumElim h3.isOpenMap)
        refine h1.injective.sumElim h3.injective fun z w h => ?_
        exact disjoint_left.mp hd (h2 ▸ mem_range_self z) (h ▸ h4 ▸ mem_range_self w)
      · rw [i.symm.surjective.range_comp, Sum.elim_range, h2, h4]

end Glue

end TopologyByExample.OpenProblems.Resolved.ClopenSums
