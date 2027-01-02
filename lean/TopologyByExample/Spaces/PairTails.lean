/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.DenseOpenTopology.Topology
import TopologyByExample.Theorems.Category
import TopologyByExample.Operators.Product
import Mathlib.Topology.MetricSpace.Polish

/-!
# Sequences of pairs of integers with a condition on the tails

Consider sequences of pairs of integers. Let `X` be the set of all sequences in which infinitely
many of the first coordinates are nonzero or only finitely many of the second coordinates are
nonzero. If two sequences differ in finitely many places only, then `X` contains both or neither.

Let `p` and `q` be points of `X`. Given a sequence `x` different from `p`, translate its terms by
the difference of `q` and `p` up to the first place where `x` differs from `p`. This is a
homeomorphism that maps `p` to `q`, and it preserves `X`. So `X` is homogeneous. As `X` is zero-
dimensional, it is strongly 2-homogeneous.

Let `P` be the set of sequences in which infinitely many of the first coordinates are nonzero. It
is a dense Polish subspace of `X`, so `X` is a Baire space. Let `K` be the set of all points of `X`
with vanishing first coordinates. It is a countable closed subset without isolated points. If `X`
were a topological group, then some translate of `K` would be a subset of `P`, as `K` is countable.
This translate would be a closed subset of `P`, hence a countable Polish space without isolated
points, which is impossible. For the same reason no homeomorphism of `X` maps a countable dense set
that contains `K` onto a countable dense subset of `P`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace PairTails

/-- The sequences of pairs of integers. -/
abbrev Seq : Type := ℕ → ℤ × ℤ

private def P : Set Seq := {x | ∃ᶠ n in atTop, (x n).1 ≠ 0}

/-- The sequences in which infinitely many first coordinates are nonzero or only finitely many
second coordinates are nonzero. -/
@[expose] def carrier : Set Seq := {x | (∃ᶠ n in atTop, (x n).1 ≠ 0) ∨ ∀ᶠ n in atTop, (x n).2 = 0}

private abbrev T := carrier

private theorem mem_of_tail {x y : Seq} (h : x =ᶠ[atTop] y) (hx : x ∈ T) : y ∈ T := by
  rcases hx with hx | hx
  · exact .inl ((hx.and_eventually h).mono fun n hn ↦ hn.2 ▸ hn.1)
  · exact .inr ((hx.and h).mono fun n hn ↦ hn.2 ▸ hn.1)

/-! ### Homogeneity -/

open Classical in
private noncomputable def shift (p q x : Seq) : Seq :=
  fun n ↦ if ∀ m < n, x m = p m then x n + (q n - p n) else x n

private theorem shift_agree (p q x : Seq) (n : ℕ) :
    (∀ m < n, shift p q x m = q m) ↔ ∀ m < n, x m = p m := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.forall_lt_succ_right, Nat.forall_lt_succ_right, ih]
    refine and_congr_right fun h ↦ ?_
    simp only [shift, ite_eq_left h]
    rw [add_sub, sub_eq_iff_eq_add, add_comm (q n), add_left_inj]

private theorem shift_shift (p q x : Seq) : shift q p (shift p q x) = x := by
  funext n
  by_cases h : ∀ m < n, x m = p m
  · rw [shift, ite_eq_left ((shift_agree p q x n).2 h), shift, ite_eq_left h]
    abel
  · rw [shift, ite_eq_right (mt (shift_agree p q x n).1 h), shift, ite_eq_right h]

private theorem shift_self (p q : Seq) : shift p q p = q := by
  funext n
  simp [shift]

open Classical in
private theorem continuous_shift (p q : Seq) : Continuous (shift p q) := by
  refine continuous_pi fun n ↦ ?_
  let g (c : Fin (n + 1) → ℤ × ℤ) : ℤ × ℤ :=
    if ∀ m : Fin n, c m.castSucc = p m then c (Fin.last n) + (q n - p n) else c (Fin.last n)
  have h : (fun x ↦ shift p q x n) = g ∘ fun x i ↦ x i := by
    funext x
    simp [shift, g, Fin.forall_iff]
  rw [h]
  exact continuous_of_discreteTopology.comp (by fun_prop)

private theorem shift_tail {p q x : Seq} (h : x ≠ p) : x =ᶠ[atTop] shift p q x := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 h
  filter_upwards [eventually_gt_atTop k] with n hn
  rw [shift, ite_eq_right fun h ↦ hk (h k hn)]

private theorem shift_mem {p q x : Seq} (hq : q ∈ T) (hx : x ∈ T) : shift p q x ∈ T := by
  by_cases h : x = p
  · rw [h, shift_self]
    exact hq
  · exact mem_of_tail (shift_tail h) hx

private instance : HomogeneousSpace T := ⟨fun p q ↦
  ⟨{ toFun x := ⟨shift p q x, shift_mem q.property x.property⟩
     invFun x := ⟨shift q p x, shift_mem p.property x.property⟩
     left_inv _ := Subtype.ext (shift_shift _ _ _)
     right_inv _ := Subtype.ext (shift_shift _ _ _)
     continuous_toFun := ((continuous_shift _ _).comp continuous_subtypeVal).subtype_mk _
     continuous_invFun := ((continuous_shift _ _).comp continuous_subtypeVal).subtype_mk _ },
    Subtype.ext (shift_self _ _)⟩⟩

private instance : ZeroDimensionalSpace T := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun x U hx ho ↦ ?_
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 ho
  have hz : ZeroDimensionalSpace Seq := inferInstance
  have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hz
  obtain ⟨C, hC, hxC, hCV⟩ := hb.exists_subset_of_mem_open (show x.val ∈ V from hx) hV
  exact ⟨Subtype.val ⁻¹' C, IsClopen.preimage hC continuous_subtypeVal, hxC, preimage_mono hCV⟩

private theorem stronglyTwoHomogeneousSpace {X : Type} [TopologicalSpace X] [T2Space X]
    [ZeroDimensionalSpace X] [HomogeneousSpace X] : StronglyTwoHomogeneousSpace X := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨h, hh⟩ := HomogeneousSpace.out x₁ y₁
  have hne : h x₂ ≠ y₁ := fun h' ↦ hx (h.injective (hh.trans h'.symm))
  by_cases h2 : h x₂ = y₂
  · exact ⟨h, hh, h2⟩
  obtain ⟨e, he, he'⟩ := DenseOpen.exists_exchange h2 isOpen_compl_singleton
    isOpen_compl_singleton hne hy.symm
  refine ⟨h.trans e, ?_, he⟩
  change e (h x₁) = y₁
  rw [hh]
  rcases he' y₁ with h' | h' | h'
  · exact h'
  · exact (h'.1 rfl).elim
  · exact (h'.1 rfl).elim

/-! ### No compatible group structure -/

private theorem isGδ_P : IsGδ P := by
  have h : P = ⋂ m : ℕ, {x | ∃ n ≥ m, (x n).1 ≠ 0} := by
    ext x
    simp [P, frequently_atTop]
  rw [h]
  refine IsGδ.iInter_of_isOpen fun m ↦ ?_
  simp only [ofPred_exists, ← exists_prop]
  refine isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ?_
  exact (isOpen_discrete {c : ℤ × ℤ | c.1 ≠ 0}).preimage
    (continuous_apply (A := fun _ : ℕ ↦ ℤ × ℤ) n)

/-- The points of `P` in `T`. -/
private def P' : Set T := (↑) ⁻¹' P

private theorem isGδ_P' : IsGδ P' := isGδ_P.preimage continuous_subtypeVal

/-- Every neighbourhood of a point contains all points that agree with it in the first places. -/
private theorem exists_agree {U : Set T} {x : T} (hU : U ∈ 𝓝 x) :
    ∃ k, ∀ y : T, (∀ m < k, y.val m = x.val m) → y ∈ U := by
  obtain ⟨V, hV, hVU⟩ := mem_nhds_subtype _ _ _ |>.1 hU
  rw [nhds_pi, mem_pi'] at hV
  obtain ⟨I, t, ht, h⟩ := hV
  refine ⟨I.sup id + 1, fun y hy ↦ hVU (h fun i hi ↦ ?_)⟩
  rw [hy i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))]
  exact mem_of_mem_nhds (ht i)

private theorem dense_P' : Dense P' := by
  refine fun x ↦ mem_closure_iff_nhds.2 fun U hU ↦ ?_
  obtain ⟨k, hk⟩ := exists_agree hU
  let y : Seq := fun n ↦ if n < k then x.val n else (1, 0)
  have hy : y ∈ P := by
    refine Eventually.frequently ?_
    filter_upwards [eventually_ge_atTop k] with n hn
    simp [y, hn.not_gt]
  exact ⟨⟨y, .inl hy⟩, hk _ fun m hm ↦ by simp [y, hm], hy⟩

private instance : BaireSpace T := by
  have : PolishSpace P := isGδ_P.polishSpace
  have h : BaireSpace P' := by
    let e : P' ≃ₜ P :=
      { toFun := fun x ↦ ⟨x.val.val, x.property⟩
        invFun := fun x ↦ ⟨⟨x.val, .inl x.property⟩, x.property⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := by fun_prop
        continuous_invFun := by fun_prop }
    exact e.isOpenEmbedding.baireSpace
  exact baireSpace_of_dense dense_P'

private def K : Set T := {x | ∀ n, (x.val n).1 = 0}

private theorem isClosed_K : IsClosed K := by
  simp only [K, ofPred_forall]
  refine isClosed_iInter fun n ↦ (isClosed_discrete {c : ℤ × ℤ | c.1 = 0}).preimage
    ((continuous_apply (A := fun _ : ℕ ↦ ℤ × ℤ) n).comp continuous_subtypeVal)

private theorem countable_K : K.Countable := by
  have h : K ⊆ ⋃ k : ℕ, {x : T | ∀ n, k ≤ n → x.val n = 0} := by
    intro x hx
    rcases x.property with h | h
    · exact (h.exists.choose_spec (hx _)).elim
    · obtain ⟨k, hk⟩ := eventually_atTop.1 h
      exact mem_iUnion.2 ⟨k, fun n hn ↦ Prod.ext (hx n) (hk n hn)⟩
  refine (countable_iUnion fun k ↦ ?_).mono h
  refine countable_of_injective_of_countable_image (f := fun x : T ↦ fun i : Fin k ↦ x.val i)
    (fun x hx y hy hxy ↦ Subtype.ext (funext fun n ↦ ?_)) (to_countable _)
  by_cases hn : n < k
  · exact congrFun hxy ⟨n, hn⟩
  · rw [hx n (not_lt.1 hn), hy n (not_lt.1 hn)]

private theorem crowded_K {x : T} (hx : x ∈ K) {U : Set T} (hU : U ∈ 𝓝 x) :
    ∃ y ∈ K, y ∈ U ∧ y ≠ x := by
  obtain ⟨k, hk⟩ := exists_agree hU
  let y : Seq := Function.update x.val k (0, (x.val k).2 + 1)
  have hy : y =ᶠ[atTop] x.val := by
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [y, hn.ne']
  refine ⟨⟨y, mem_of_tail hy.symm x.property⟩, fun n ↦ ?_, hk _ fun m hm ↦ ?_, fun h ↦ ?_⟩
  · by_cases hn : n = k
    · subst hn
      simp [y]
    · simpa [y, hn] using hx n
  · simp [y, hm.ne]
  · have := congrArg (fun z : T ↦ (z.val k).2) h
    simp [y] at this

/-- A nonempty countable closed set without isolated points is not contained in `P`. -/
private theorem not_subset_P' {L : Set T} (hL : IsClosed L) (hLc : L.Countable) (hne : L.Nonempty)
    (hcrowd : ∀ x ∈ L, ∀ U ∈ 𝓝 x, ∃ y ∈ L, y ∈ U ∧ y ≠ x) : ¬L ⊆ P' := by
  intro hLP
  obtain ⟨C, hC, hCL⟩ := isClosed_induced_iff.1 hL
  have hG : IsGδ (C ∩ P) := hC.isGδ.inter isGδ_P
  have : PolishSpace ↥(C ∩ P) := hG.polishSpace
  have hval (x : ↥(C ∩ P)) : (⟨x.val, .inl x.property.2⟩ : T) ∈ L := by
    rw [← hCL]
    exact x.property.1
  have : Countable ↥(C ∩ P) := by
    have := hLc.to_subtype
    exact Function.Injective.countable (f := fun x : ↥(C ∩ P) ↦ (⟨_, hval x⟩ : L))
      fun x y h ↦ Subtype.ext (congrArg (fun z : L ↦ z.val.val) h)
  have hmem (x : T) (hx : x ∈ L) : x.val ∈ C ∩ P := ⟨by rw [← hCL] at hx; exact hx, hLP hx⟩
  have : Nonempty ↥(C ∩ P) := ⟨⟨_, hmem _ hne.some_mem⟩⟩
  obtain ⟨x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun x : ↥(C ∩ P) ↦ {x}) (fun _ ↦ isClosed_singleton) (iUnion_of_singleton _)
  have hxo : IsOpen {x} := by
    rw [← hx.subset_singleton_iff.1 interior_subset]
    exact isOpen_interior
  obtain ⟨V, hV, hVx⟩ := isOpen_induced_iff.1 hxo
  have hxV : x.val ∈ V := (hVx ▸ rfl : x ∈ (Subtype.val ⁻¹' V : Set ↥(C ∩ P)))
  obtain ⟨y, hy, hyV, hyx⟩ := hcrowd _ (hval x) (Subtype.val ⁻¹' V)
    ((hV.preimage continuous_subtypeVal).mem_nhds hxV)
  have h₂ : (⟨y.val, hmem _ hy⟩ : ↥(C ∩ P)) ∈ (Subtype.val ⁻¹' V : Set ↥(C ∩ P)) := hyV
  rw [hVx, mem_singleton_iff] at h₂
  exact hyx (Subtype.ext (congrArg (fun z : ↥(C ∩ P) ↦ z.val) h₂))

private theorem zero_mem_K : (⟨0, .inr (Eventually.of_forall fun _ ↦ rfl)⟩ : T) ∈ K := fun _ ↦ rfl

/-- No homeomorphism maps `K` into `P`. -/
private theorem not_image_subset_P' (h : T ≃ₜ T) : ¬h '' K ⊆ P' := by
  refine not_subset_P' (h.isClosedMap _ isClosed_K) (countable_K.image _)
    ⟨_, mem_image_of_mem _ zero_mem_K⟩ ?_
  rintro _ ⟨x, hx, rfl⟩ U hU
  obtain ⟨y, hy, hyU, hne⟩ := crowded_K hx (h.continuous.continuousAt hU)
  exact ⟨h y, mem_image_of_mem _ hy, hyU, h.injective.ne hne⟩

private theorem not_admits : ¬AdmitsTopologicalGroupStructure T := by
  rintro ⟨_, _⟩
  have h₁ : Dense (⋂ d ∈ K, (fun g : T ↦ g * d) ⁻¹' P') := by
    refine dense_biInter_of_Gδ (fun d _ ↦ isGδ_P'.preimage (continuous_mul_const d)) countable_K
      fun d _ ↦ dense_P'.preimage (Homeomorph.mulRight d).isOpenMap
  obtain ⟨g, hg⟩ := h₁.nonempty
  refine not_image_subset_P' (Homeomorph.mulLeft g) ?_
  rintro _ ⟨d, hd, rfl⟩
  exact mem_iInter₂.1 hg d hd

private theorem not_cdh : ¬CountableDenseHomogeneousSpace T := by
  intro hc
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense T
  obtain ⟨E, hEP, hEc, hE⟩ := dense_P'.exists_countable_dense_subset
  obtain ⟨h, hh⟩ := hc.out (K ∪ D) E (countable_K.union hDc) (hD.mono subset_union_right) hEc hE
  exact not_image_subset_P' h ((image_mono subset_union_left).trans (hh.trans_subset hEP))

/-- Adding a constant to the first term of the sequences. -/
private def addFirst (c : ℤ × ℤ) (x : T) : T :=
  ⟨Function.update x.val 0 (x.val 0 + c), mem_of_tail (by
    filter_upwards [eventually_gt_atTop 0] with n hn
    exact (Function.update_of_ne hn.ne' _ _).symm) x.property⟩

private theorem addFirst_addFirst {c d : ℤ × ℤ} (h : c + d = 0) (x : T) :
    addFirst d (addFirst c x) = x := by
  refine Subtype.ext ?_
  simp only [addFirst, Function.update_self, Function.update_idem, add_assoc, h, add_zero,
    Function.update_eq_self]

private theorem continuous_addFirst (c : ℤ × ℤ) : Continuous (addFirst c) := by
  refine Continuous.subtype_mk (continuous_subtypeVal.update 0 ?_) _
  exact ((continuous_apply (A := fun _ : ℕ ↦ ℤ × ℤ) 0).comp continuous_subtypeVal).add_const c

private theorem not_hfpp : ¬HomeomorphismFixedPointProperty T := by
  intro hF
  let h : T ≃ₜ T :=
    { toFun := addFirst (1, 0)
      invFun := addFirst (-1, 0)
      left_inv := addFirst_addFirst (by simp)
      right_inv := addFirst_addFirst (by simp)
      continuous_toFun := continuous_addFirst _
      continuous_invFun := continuous_addFirst _ }
  obtain ⟨x, hx⟩ := hF.out h
  have h1 : x.val 0 + (1, 0) = x.val 0 := by
    have := congrArg (fun z : T ↦ z.val 0) hx
    exact (Function.update_self (f := x.val) 0 (x.val 0 + (1, 0))).symm.trans this
  simpa using congrArg Prod.fst (add_eq_left.1 h1)

private theorem not_preconnected : ¬PreconnectedSpace T := by
  intro h
  have hc : IsClopen {x : T | (x.val 0).1 = 0} := (isClopen_discrete {c : ℤ × ℤ | c.1 = 0}).preimage
    ((continuous_apply (A := fun _ : ℕ ↦ ℤ × ℤ) 0).comp continuous_subtypeVal)
  let y : T := ⟨fun _ ↦ (1, 0), .inr (Eventually.of_forall fun _ ↦ rfl)⟩
  let z : T := ⟨0, .inr (Eventually.of_forall fun _ ↦ rfl)⟩
  rcases isClopen_iff.1 hc with h' | h'
  · exact notMem_empty z (h' ▸ (rfl : (z.val 0).1 = 0))
  · have hy : y ∈ {x : T | (x.val 0).1 = 0} := h'.symm ▸ mem_univ y
    exact one_ne_zero (α := ℤ) hy

end PairTails

/-- The space of sequences of pairs of integers in which infinitely many first coordinates are
nonzero or only finitely many second coordinates are nonzero. -/
@[expose] def PairTails : Type := PairTails.carrier

namespace PairTails

/-- The topology of pointwise convergence, with the discrete topology on the pairs. -/
instance : TopologicalSpace PairTails := inferInstanceAs (TopologicalSpace carrier)

/-- The space is metrizable. -/
instance metrizableSpace : MetrizableSpace PairTails := inferInstanceAs (MetrizableSpace carrier)

/-- The space has two points. -/
instance nontrivial : Nontrivial PairTails :=
  ⟨⟨⟨fun _ ↦ (1, 0), .inr (Eventually.of_forall fun _ ↦ rfl)⟩,
    ⟨fun _ ↦ (0, 0), .inr (Eventually.of_forall fun _ ↦ rfl)⟩, fun h ↦
      one_ne_zero (congrArg (fun z : carrier ↦ (z.val 0).1) h)⟩⟩

/-- The space is zero-dimensional. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace PairTails :=
  inferInstanceAs (ZeroDimensionalSpace T)

/-- Any two distinct points can be moved to any two distinct points. -/
instance stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace PairTails :=
  stronglyTwoHomogeneousSpace (X := T)

/-- The complete metrizable dense subset and the closed copy of the rationals rule out a compatible
group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure PairTails :=
  not_admits

/-- A countable dense set may contain a closed copy of the rationals or lie in a completely
metrizable set. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace PairTails := not_cdh

/-- Adding a constant to the first term has no fixed points. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty PairTails :=
  not_hfpp

/-- The first term of the sequences separates the space. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace PairTails := not_preconnected

end PairTails

end TopologyByExample
