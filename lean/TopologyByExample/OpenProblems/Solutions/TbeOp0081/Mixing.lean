/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Thinning
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitFamily

/-!
# Mixing the horizontal coordinates

For a finite family, subtract an extension of the vertical coordinate on the union of the
compact graph supports. Set the corrected ordinate to zero over their projections even
away from the retained set. At each point, at most one distinct value of the resulting
observables lies outside a fixed countable set. Add a different positive multiple of the
sum of the horizontal coordinates to each observable on each slot. These rows have
countable projected pair fibers, so the simultaneous selection lemma supplies a shift.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {J X : Type} {k : ℕ}

/-- At a given point there is at most one distinct value outside the countable set. -/
def FewValues (v : J → ℝ × ℝ → ℝ) : Prop :=
  ∃ C : Set ℝ, C.Countable ∧
    ∀ p i j, v i p ∈ C ∨ v j p ∈ C ∨ v i p = v j p

private def total (x : Fin k → ℝ × ℝ) := ∑ i, (x i).1

private def mix (v : J → ℝ × ℝ → ℝ) (d : Fin k × J → ℝ) (x : Fin k → ℝ × ℝ)
    (i : Fin k × J) := v i.2 (x i.1) + d i * total x

private theorem total_strict (u : Fin k → Option (ℝ × ℝ)) (hu : ∃ i, u i = none) :
    StrictMono fun r : ℝ ↦ total (fill u (r, 0)) := by
  intro a b hab
  obtain ⟨i, hi⟩ := hu
  refine Finset.sum_lt_sum (fun j _ ↦ ?_) ⟨i, Finset.mem_univ _, ?_⟩
  · cases h : u j <;> simp [fill, h, hab.le]
  · simpa [fill, hi] using hab

private theorem total_eq (u : Fin k → Option (ℝ × ℝ)) (p : ℝ × ℝ) :
    total (fill u (p.1, 0)) = total (fill u p) := by
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  cases h : u i <;> simp [fill, h]

/-- Distinct nonzero mixing coefficients suffice. No generic choice of linear maps is
required. -/
private theorem mix_fibers {v : J → ℝ × ℝ → ℝ} (hv : FewValues v)
    (d : Fin k × J → ℝ) (hd : Injective d) (hd0 : ∀ i, d i ≠ 0) :
    PairFibers Prod.fst (mix v d) := by
  obtain ⟨C, hc, h⟩ := hv
  intro u hu i j hij a b
  let B (l : Fin k × J) := C ∪ {(u l.1).elim 0 (v l.2)}
  have hc' (l) : (B l).Countable := hc.union (countable_singleton _)
  let H := ((fun r ↦ (a - r) / d i) '' B i) ∪ ((fun r ↦ (b - r) / d j) '' B j) ∪
    {(a - b) / (d i - d j)}
  have hH : H.Countable := (((hc' i).image _).union ((hc' j).image _)).union
    (countable_singleton _)
  refine (hH.preimage (total_strict u hu).injective).mono ?_
  rintro _ ⟨p, ⟨hi, hj⟩, rfl⟩
  change total (fill u (p.1, 0)) ∈ H
  rw [total_eq]
  have cases' : v i.2 (fill u p i.1) ∈ B i ∨ v j.2 (fill u p j.1) ∈ B j ∨
      v i.2 (fill u p i.1) = v j.2 (fill u p j.1) := by
    cases h₁ : u i.1 with
    | some y => exact Or.inl (Or.inr (by simp [fill, h₁]))
    | none =>
      cases h₂ : u j.1 with
      | some z => exact Or.inr (Or.inl (Or.inr (by simp [fill, h₂])))
      | none =>
        simp only [fill, h₁, h₂, Option.elim_none]
        exact (h p _ _).imp (fun h ↦ Or.inl h) (Or.imp_left fun h ↦ Or.inl h)
  unfold mix at hi hj
  rcases cases' with h₁ | h₂ | h₃
  · exact Or.inl (Or.inl ⟨_, h₁, (div_eq_iff (hd0 i)).mpr (by linarith)⟩)
  · exact Or.inl (Or.inr ⟨_, h₂, (div_eq_iff (hd0 j)).mpr (by linarith)⟩)
  · right
    rw [mem_singleton_iff, eq_div_iff (sub_ne_zero.mpr (hd.ne hij))]
    linarith

private def rows (v : J → ℝ × ℝ → ℝ) (x : Fin k → ℝ × ℝ) :
    Fin k ⊕ (Fin k × J) → ℝ :=
  Sum.elim (fun i ↦ (x i).1) fun i ↦ v i.2 (x i.1)

private def shear (d : Fin k × J → ℝ) (b : ℝ)
    (w : Fin k ⊕ (Fin k × J) → ℝ) : Fin k ⊕ (Fin k × J) → ℝ :=
  Sum.elim (fun i ↦ w (.inl i)) fun i ↦ (w (.inr i) + d i * ∑ a, w (.inl a)) + b

private theorem embedding_shear (d : Fin k × J → ℝ) (b : ℝ) :
    IsEmbedding (shear d b) := by
  have hc (d' : Fin k × J → ℝ) (b' : ℝ) : Continuous (shear d' b') := by
    refine continuous_pi ?_
    rintro (i | i)
    · exact continuous_apply _
    · simp only [shear, Sum.elim_inr]
      fun_prop
  have hl : LeftInverse (shear (-d) (-b)) (shear d b) := by
    intro w
    funext i
    cases i <;> simp [shear]
    ring
  exact (hl.isClosedEmbedding (hc _ _) (hc _ _)).isEmbedding

/-- The corrected finite rows give the covering dimension bound. -/
private theorem dim_of_mixed_rows [Finite J] [TopologicalSpace X] {S : Set (ℝ × ℝ)}
    (h : AvoidsPairs S) {v : J → ℝ × ℝ → ℝ} (hv : FewValues v)
    (hm : ∀ i, Measurable (v i)) (x : X → Fin k → ℝ × ℝ)
    (hx : ∀ y i, x y i ∈ S) (hi : ∀ y i, Irrational (x y i).1)
    (he : IsEmbedding (rows v ∘ x)) : CoveringDimLe 1 X := by
  let := Fintype.ofFinite J
  let e := Fintype.equivFin (Fin k × J)
  let d (i : Fin k × J) := ((e i).val : ℝ) + 1
  have hd : Injective d := by
    intro i j hij
    exact e.injective (Fin.ext (Nat.cast_injective (add_right_cancel hij)))
  have hd0 (i) : d i ≠ 0 := by unfold d; positivity
  have hm' (i) : Measurable fun z ↦ mix v d z i :=
    ((hm _).comp (measurable_pi_apply _)).add (measurable_const.mul
      (Finset.measurable_fun_sum _ fun _ _ ↦ measurable_fst.comp (measurable_pi_apply _)))
  obtain ⟨b, hb⟩ := h _ hm' (mix_fibers hv d hd hd0)
  refine coveringDimLe_of_sparse ((embedding_shear d b).comp he) ?_
  intro y
  rintro (i | i) (j | j) a c ha hc
  · exact (hi y i ⟨a, ha.symm⟩).elim
  · exact (hi y i ⟨a, ha.symm⟩).elim
  · exact (hi y j ⟨c, hc.symm⟩).elim
  · exact congrArg Sum.inr (hb (x y) (hx y) i j a c ha hc)

private theorem extension {E : Set (ℝ × ℝ)} (hc : IsCompact E) (hi : InjOn Prod.fst E) :
    ∃ g : C(ℝ, ℝ), ∀ p ∈ E, g p.1 = p.2 := by
  have : CompactSpace E := isCompact_iff_compactSpace.mp hc
  let q : E → ℝ := fun x ↦ x.val.1
  have hq : IsClosedEmbedding q := (continuous_fst.comp continuous_subtypeVal).isClosedEmbedding
    fun x y he ↦ Subtype.ext (hi x.prop y.prop he)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension hq
    (⟨fun x ↦ x.val.2, continuous_snd.comp continuous_subtypeVal⟩ : C(E, ℝ))
  exact ⟨g, fun p hp ↦ DFunLike.congr_fun hg ⟨p, hp⟩⟩

/-- The data used for a finite family of graph coordinates. Each additional coordinate
has countable range away from its compact support. The supports lie on a common graph
and are disjoint. -/
structure GraphFamily (J : Type) where
  /-- Compact supports of graph coordinates. -/
  E : J → Set (ℝ × ℝ)
  /-- Borel extensions of the graph coordinates to all plane points. -/
  g : J → ℝ × ℝ → ℝ
  compact : ∀ i, IsCompact (E i)
  disjoint : Pairwise (Disjoint on E)
  horizontal : InjOn Prod.fst (⋃ i, E i)
  measurable : ∀ i, Measurable (g i)
  exceptions : ∀ i, (g i '' (E i)ᶜ).Countable

namespace GraphFamily

variable (P : GraphFamily J)

private theorem finite_correction [Finite J] :
    ∃ (w : C(ℝ, ℝ)) (v : Option J → ℝ × ℝ → ℝ), FewValues v ∧
      (∀ i, Measurable (v i)) ∧ (∀ i, v (some i) = P.g i) ∧
      ∀ z, (z.1 ∈ Prod.fst '' (⋃ i, P.E i) → z ∈ ⋃ i, P.E i) →
        v none z = z.2 - w z.1 := by
  classical
  let E := ⋃ i, P.E i
  have hE : IsCompact E := by
    simpa [E] using (finite_univ (α := J)).isCompact_biUnion (fun i _ ↦ P.compact i)
  obtain ⟨w, hw⟩ := extension hE P.horizontal
  let v : Option J → ℝ × ℝ → ℝ
    | none => fun z ↦ if z.1 ∈ Prod.fst '' E then 0 else z.2 - w z.1
    | some i => P.g i
  refine ⟨w, v, ?_, ?_, fun _ ↦ rfl, ?_⟩
  · let C := insert (0 : ℝ) (⋃ i, P.g i '' (P.E i)ᶜ)
    have hC : C.Countable := (countable_iUnion P.exceptions).insert _
    have hva (z : ℝ × ℝ) (i : Option J) (hi : v i z ∉ C) :
        (i = none ∧ z ∉ E) ∨ ∃ j, i = some j ∧ z ∈ P.E j := by
      cases i with
      | none =>
        refine Or.inl ⟨rfl, fun hz ↦ hi ?_⟩
        have hze := mem_image_of_mem Prod.fst hz
        exact Or.inl (ite_eq_left hze)
      | some i =>
        exact Or.inr ⟨i, rfl, by_contra fun hn ↦
          hi (Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hn⟩))⟩
    refine ⟨C, hC, fun z i j ↦ or_iff_not_imp_left.mpr fun hi ↦
      or_iff_not_imp_left.mpr fun hj ↦ ?_⟩
    rcases hva z i hi with ⟨rfl, hn⟩ | ⟨i, rfl, hzi⟩ <;>
      rcases hva z j hj with ⟨rfl, hn'⟩ | ⟨j, rfl, hzj⟩
    · rfl
    · exact (hn (mem_iUnion.mpr ⟨j, hzj⟩)).elim
    · exact (hn' (mem_iUnion.mpr ⟨i, hzi⟩)).elim
    · have heq : i = j := by_contra fun he ↦ disjoint_left.mp (P.disjoint he) hzi hzj
      rw [heq]
  · rintro (_ | i)
    · exact Measurable.ite ((hE.image continuous_fst).isClosed.measurableSet.preimage
        measurable_fst) measurable_const (measurable_snd.sub (w.continuous.measurable.comp
          measurable_fst))
    · exact P.measurable i
  · intro z hz
    by_cases ha : z.1 ∈ Prod.fst '' E
    · simp only [v, ite_eq_left ha, hw z (hz ha), sub_self]
    · exact ite_eq_right ha

/-- Simultaneous graph of all coordinates on a tuple of planar points. -/
def view (x : Fin k → ℝ × ℝ) (i : J) (a : Fin k) := (x a, P.g i (x a))

private theorem finite_dim [Finite J] [Nonempty J] [TopologicalSpace X]
    {S : Set (ℝ × ℝ)} (h : AvoidsPairs S) (x : X → Fin k → ℝ × ℝ)
    (hx : ∀ y i, x y i ∈ S) (hi : ∀ y i, Irrational (x y i).1)
    (hs : ∀ y i, (x y i).1 ∈ Prod.fst '' (⋃ j, P.E j) → x y i ∈ ⋃ j, P.E j)
    (he : IsEmbedding (P.view ∘ x)) : CoveringDimLe 1 X := by
  obtain ⟨w, v, hv, hm, hv', hw⟩ := P.finite_correction
  obtain ⟨j₀⟩ := ‹Nonempty J›
  have ct (j : J) (a : Fin k) : Continuous fun y ↦ (x y a, P.g j (x y a)) :=
    (continuous_apply a).comp ((continuous_apply j).comp he.continuous)
  have ht (a : Fin k) : Continuous fun y ↦ x y a := (ct j₀ a).fst
  let m := rows v ∘ x
  let r (z : Fin k ⊕ (Fin k × Option J) → ℝ) (j : J) (a : Fin k) :=
    ((z (.inl a), z (.inr (a, none)) + w (z (.inl a))), z (.inr (a, some j)))
  have hc : Continuous m := by
    refine continuous_pi ?_
    rintro (a | ⟨a, _ | j⟩)
    · exact (ht a).fst
    · change Continuous (fun y ↦ v none (x y a))
      simp_rw [fun y ↦ hw _ (hs y a)]
      exact (ht a).snd.sub (w.continuous.comp (ht a).fst)
    · change Continuous (fun y ↦ v (some j) (x y a))
      rw [hv']
      exact (ct j a).snd
  have hr : Continuous r := by unfold r; fun_prop
  have heq : r ∘ m = P.view ∘ x := by
    funext y j a
    simp only [r, m, rows, view, comp_apply, Sum.elim_inl, Sum.elim_inr, hv',
      hw _ (hs y a), sub_add_cancel]
  exact dim_of_mixed_rows h hv hm x hx hi (.of_comp hc hr (heq.symm ▸ he))


/-- Restrict the graph family to a set of labels. -/
def restrict (A : Set J) : GraphFamily A where
  E i := P.E i.val
  g i := P.g i.val
  compact i := P.compact i.val
  disjoint _ _ h := P.disjoint (Subtype.val_injective.ne h)
  horizontal := P.horizontal.mono (iUnion_subset fun i ↦ subset_iUnion P.E i.val)
  measurable i := P.measurable i.val
  exceptions i := P.exceptions i.val

private theorem stage_embedding (A : Set J) (hne : A.Nonempty)
    {x : X → Fin k → ℝ × ℝ} (hx : Injective x) :
    @IsEmbedding X _ (⨅ j ∈ A, induced (fun y ↦ P.view (x y) j) inferInstance) _
      ((P.restrict A).view ∘ x) := by
  let t : TopologicalSpace X := ⨅ j ∈ A, induced (fun y ↦ P.view (x y) j) inferInstance
  refine ⟨⟨?_⟩, fun y z h ↦ hx ?_⟩
  · change _ = induced _ (⨅ i : A, induced (fun w : A → Fin k → (ℝ × ℝ) × ℝ ↦ w i)
      inferInstance)
    rw [induced_iInf]
    simp_rw [induced_compose]
    exact le_antisymm (le_iInf fun i ↦ iInf₂_le i.val i.prop)
      (le_iInf₂ fun j hj ↦ iInf_le _ (⟨j, hj⟩ : A))
  · funext a
    exact congrArg Prod.fst (congrFun (congrFun h ⟨hne.some, hne.some_mem⟩) a)

private theorem dim_of_view [Nonempty J] [TopologicalSpace X] [HereditarilyLindelofSpace X]
    {S : Set (ℝ × ℝ)} (h : AvoidsPairs S) (x : X → Fin k → ℝ × ℝ)
    (hx : ∀ y i, x y i ∈ S) (hi : ∀ y i, Irrational (x y i).1)
    (hs : ∀ y i, x y i ∈ ⋃ j, P.E j)
    (he : IsEmbedding (P.view ∘ x)) : CoveringDimLe 1 X := by
  let σ (i : J) := induced (fun y ↦ P.view (x y) i) inferInstance
  have htop : ‹TopologicalSpace X› = ⨅ i, σ i := by
    rw [he.isInducing.eq_induced]
    change induced _ (⨅ i : J, induced (fun w : J → Fin k → (ℝ × ℝ) × ℝ ↦ w i)
      inferInstance) = _
    rw [induced_iInf]
    simp_rw [induced_compose]
    rfl
  have hinj : Injective x := Injective.of_comp he.injective
  have hl : @HereditarilyLindelofSpace X (⨅ i, σ i) := htop ▸ ‹HereditarilyLindelofSpace X›
  rw [htop]
  refine coveringDimLe_one_iInf_family σ ?_ ?_ hl
  · intro s hne
    let t : TopologicalSpace X := ⨅ i ∈ s, σ i
    have : Nonempty (s : Set J) := (show (s : Set J).Nonempty from hne).to_subtype
    have he' : IsEmbedding ((P.restrict (s : Set J)).view ∘ x) :=
      P.stage_embedding s hne hinj
    refine ⟨he'.metrizableSpace, (P.restrict (s : Set J)).finite_dim h x hx hi ?_ he'⟩
    rintro y i ⟨z, hz, heq⟩
    have hz' : z ∈ ⋃ j, P.E j := (iUnion_subset
      (fun j : (s : Set J) ↦ subset_iUnion P.E j.val)) hz
    exact P.horizontal hz' (hs y i) heq ▸ hz
  · intro A hc hn
    let t : TopologicalSpace X := ⨅ i ∈ A, σ i
    have := hc.to_subtype
    have := (P.stage_embedding A hn hinj).metrizableSpace
    exact inferInstanceAs (NormalSpace X)

/-- All finite powers satisfy the covering dimension bound if the original topology is
induced by the simultaneous graph and the retained points lie in the compact supports. -/
theorem dim_powers [Nonempty J] [TopologicalSpace X] (hc : IsCosmicSpace X)
    {S : Set (ℝ × ℝ)} (h : AvoidsPairs S) (p : X → ℝ × ℝ)
    (hx : ∀ y, p y ∈ S) (hi : ∀ y, Irrational (p y).1)
    (hs : ∀ y, p y ∈ ⋃ j, P.E j)
    (he : IsEmbedding fun y i ↦ (p y, P.g i (p y))) (k : ℕ) :
    CoveringDimLe 1 (Fin k → X) := by
  have := hereditarilyLindelofSpace_of_isCosmicSpace (cosmic_power hc k)
  refine P.dim_of_view h (fun x i ↦ p (x i)) (fun _ _ ↦ hx _) (fun _ _ ↦ hi _)
    (fun _ _ ↦ hs _) ?_
  have hpow := IsEmbedding.piMap (ι := Fin k) fun _ ↦ he
  let r := fun w : J → Fin k → (ℝ × ℝ) × ℝ ↦ fun a i ↦ w i a
  apply IsEmbedding.of_comp (g := r) _ _ hpow
  · exact continuous_pi fun i ↦ continuous_pi fun a ↦
      (continuous_apply i).comp ((continuous_apply a).comp hpow.continuous)
  · exact continuous_pi fun a ↦ continuous_pi fun i ↦ (continuous_apply a).comp (continuous_apply i)

end GraphFamily

end TopologyByExample.OpenProblems.TierS.Op0081
