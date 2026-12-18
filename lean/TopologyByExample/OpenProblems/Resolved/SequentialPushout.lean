/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.KCSquare

/-!
# A common obstruction for sequentially discrete spaces

Failure of KC for the square forces an infinite compact subspace. Choose a countably
infinite subset of that subspace and glue two copies of the ambient space along it.
The fold map has finite fibres, so convergence still forces eventual equality.
The two compact images meet in the chosen subset, which cannot be compact. This
forces failure of coherence. The construction preserves both the cardinality of
an infinite space and hereditary separability. Splitting just one accumulation
point preserves hereditary paracompactness and suffices to rule out KC.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology Filter TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SequentialPushout

open FrontierMined CompactHausdorff CoherentTotallyDisconnected

variable {X : Type}

/-- Points in the overlap have one representative, all other points have two. -/
private inductive Double (A : Set X)
  | first (x : X)
  | extra (x : X) (hx : x ∉ A)

variable (A : Set X)

private noncomputable def second (x : X) : Double A := by
  classical
  exact if hx : x ∈ A then .first x else .extra x hx

private noncomputable def glue : X ⊕ X → Double A := Sum.elim .first (second A)

private def fold : Double A → X
  | .first x => x
  | .extra x _ => x

private theorem fold_second (x : X) : fold A (second A x) = x := by
  unfold second
  split <;> rfl

private theorem onto : Function.Surjective (glue A) := by
  rintro (x | ⟨x, hx⟩)
  · exact ⟨Sum.inl x, rfl⟩
  · exact ⟨Sum.inr x, show second A x = _ by simp [second, hx]⟩

variable [TopologicalSpace X]

private noncomputable instance : TopologicalSpace (Double A) := coinduced (glue A) inferInstance

private theorem cont : Continuous (glue A) := continuous_coinduced_rng

private theorem cont_fold : Continuous (fold A) := by
  apply continuous_coinduced_dom.mpr
  have he : fold A ∘ glue A = Sum.elim id id := by
    funext z
    cases z with
    | inl x => rfl
    | inr x => exact fold_second A x
  rw [he]
  exact continuous_id.sumElim continuous_id

private instance [T1Space X] : T1Space (Double A) where
  t1 y := by
    apply isClosed_coinduced.mpr
    apply Set.Finite.isClosed
    apply ((finite_singleton (Sum.inr (fold A y) : X ⊕ X)).insert (Sum.inl (fold A y))).subset
    rintro (x | x) hx
    · left
      exact congrArg Sum.inl (congrArg (fold A) (show glue A (.inl x) = y from hx))
    · right
      exact congrArg Sum.inr ((fold_second A x).symm.trans
        (congrArg (fold A) (show glue A (.inr x) = y from hx)))

private theorem seq [SequentiallyDiscreteSpace X] : SequentiallyDiscreteSpace (Double A) := by
  have : T1Space X := SequentiallyDiscreteSpace.t1Space
  refine ⟨fun u y hu ↦ ?_⟩
  have he := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    (((cont_fold A).tendsto y).comp hu)
  have hf : (fold A ⁻¹' {fold A y}).Finite := by
    apply ((finite_singleton (second A (fold A y))).insert (.first (fold A y))).subset
    rintro (x | ⟨x, hx⟩) hz
    · left
      exact congrArg Double.first (show x = fold A y from hz)
    · right
      change Double.extra x hx = second A (fold A y)
      rw [← show x = fold A y from hz]
      simp [second, hx]
  have ho := (hf.sdiff (t := {y})).isClosed.isOpen_compl
  filter_upwards [he, hu (ho.mem_nhds (show y ∈ _ by simp))] with n hn hn'
  by_contra h
  exact hn' ⟨hn, h⟩

private theorem noncoherent [T1Space X] {K : Set X} (hk : IsCompact K)
    (ha : A ⊆ K) (hn : ¬ IsCompact A) : ¬ CoherentSpace (Double A) := by
  intro h
  have h₁ : Continuous (Double.first (A := A)) := (cont A).comp continuous_inl
  have h₂ : Continuous (second A) := (cont A).comp continuous_inr
  have hc := h.isCompact_inter _ _ (hk.image h₁) (isSaturated_of_t1 _)
    (hk.image h₂) (isSaturated_of_t1 _)
  have he : fold A '' (Double.first '' K ∩ second A '' K) = A := by
    ext x
    constructor
    · rintro ⟨_, ⟨⟨z, _, rfl⟩, ⟨w, _, hw⟩⟩, rfl⟩
      by_cases hwa : w ∈ A
      · have hwz : w = z := (fold_second A w).symm.trans (congrArg (fold A) hw)
        exact hwz ▸ hwa
      · simp [second, hwa] at hw
    · intro hx
      exact ⟨.first x, ⟨⟨x, ha hx, rfl⟩, ⟨x, ha hx, by simp [second, hx]⟩⟩, rfl⟩
  exact hn (he ▸ hc.image (cont_fold A))

private theorem obstruction [SequentiallyDiscreteSpace X] (h : ¬ KCSquare X) :
    ∃ B : Set X, ¬ CoherentSpace (Double B) := by
  have : T1Space X := SequentiallyDiscreteSpace.t1Space
  have hi : ∃ K : Set X, IsCompact K ∧ K.Infinite := by
    by_contra! hn
    have : AnticompactSpace X := ⟨hn⟩
    exact h kcSquare_of_t1Space_of_anticompactSpace
  obtain ⟨K, hk, hi⟩ := hi
  have : Infinite K := infinite_coe_iff.mpr hi
  let f : ℕ → X := Subtype.val ∘ Infinite.natEmbedding K
  have hf : Function.Injective f := Subtype.val_injective.comp (Infinite.natEmbedding K).injective
  have hsub : range f ⊆ K := by
    rintro _ ⟨n, rfl⟩
    exact (Infinite.natEmbedding K n).prop
  refine ⟨range f, noncoherent _ hk hsub ?_⟩
  intro hc
  have : Countable (range f) := (countable_range f).to_subtype
  have := SequentiallyDiscreteSpace.subtype (range f)
  have := isCompact_iff_compactSpace.mp hc
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := range f)
  exact (infinite_range_of_injective hf) (finite_coe_iff.mp
    (finite_univ_iff.mp (AnticompactSpace.finite_of_isCompact _ isCompact_univ)))

omit [TopologicalSpace X] in
private theorem size (h : Cardinal.mk X = continuum) : Cardinal.mk (Double A) = continuum := by
  apply le_antisymm
  · apply (mk_le_of_surjective (onto A)).trans
    rw [Cardinal.mk_sum, Cardinal.lift_id, h, Cardinal.add_eq_self
      aleph0_le_continuum]
  · rw [← h]
    exact mk_le_of_injective (show Function.Injective (Double.first (A := A)) from
      fun _ _ he ↦ congrArg (fold A) he)

private theorem hs [HereditarilySeparableSpace X] : HereditarilySeparableSpace (Double A) := by
  have : HereditarilySeparableSpace (X ⊕ X) := hereditarilySeparableSpace_sum_iff.mpr
    ⟨inferInstance, inferInstance⟩
  refine ⟨fun S ↦ ?_⟩
  have : SeparableSpace (glue A ⁻¹' S) := HereditarilySeparableSpace.out _
  let g : (glue A ⁻¹' S) → S := fun x ↦ ⟨glue A x.val, x.prop⟩
  have hg : Function.Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := onto A y
    exact ⟨⟨x, hy⟩, rfl⟩
  exact hg.denseRange.separableSpace (((cont A).comp continuous_subtypeVal).subtype_mk _)

/-- TBE-OP-7443 and 7308 agree by the compact-intersection obstruction. -/
public theorem op7443_iff_op7308 : Curated100Frontier7443 ↔ Curated100Frontier7308 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    refine ⟨X, t, hc, hd, fun _ ↦ hn ?_⟩
    have : KCSpace X := kcSpace_of_kcSquare
    exact coherentSpace_of_kcSpace
  · rintro ⟨X, t, hc, hd, hn⟩
    obtain ⟨B, hb⟩ := obstruction hn
    exact ⟨Double B, inferInstance, size B hc, seq B, hb⟩

/-- TBE-OP-7446 lies between 7443 and 7308. -/
public theorem op7446_iff_op7308 : Curated100Frontier7446 ↔ Curated100Frontier7308 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, fun _ ↦ hn kcSpace_of_kcSquare⟩
  · intro h
    obtain ⟨X, t, hc, hd, hn⟩ := op7443_iff_op7308.mpr h
    exact ⟨X, t, hc, hd, fun _ ↦ hn coherentSpace_of_kcSpace⟩

/-- TBE-OP-8468 and 7970 agree since the gluing preserves hereditary separability. -/
public theorem op8468_iff_op7970 : Curated100Frontier8468 ↔ Curated100Frontier7970 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    obtain ⟨B, hb⟩ := obstruction hn
    exact ⟨Double B, inferInstance, hs B, seq B, hb⟩
  · rintro ⟨X, t, hc, hd, hn⟩
    refine ⟨X, t, hc, hd, fun _ ↦ hn ?_⟩
    have : KCSpace X := kcSpace_of_kcSquare
    exact coherentSpace_of_kcSpace

/-- TBE-OP-8039 lies between 7970 and 8468. -/
public theorem op8039_iff_op7970 : Curated100Frontier8039 ↔ Curated100Frontier7970 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    exact op8468_iff_op7970.mp ⟨X, t, hc, hd, fun _ ↦ hn kcSpace_of_kcSquare⟩
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, fun _ ↦ hn coherentSpace_of_kcSpace⟩

/-! ## Splitting a single point

For hereditary paracompactness take the overlap to be the complement of a single
accumulation point. On each subspace, two continuous sections of the restricted fold
jointly cover the domain. Refine the cover on the base using both sections at once.
-/

private theorem two_sections {Y B : Type} [TopologicalSpace Y] [TopologicalSpace B]
    [ParacompactSpace B] (f : Y → B) (hf : Continuous f)
    (g h : B → Y) (hg : Continuous g) (hh : Continuous h)
    (he : ∀ y, g (f y) = y ∨ h (f y) = y) : ParacompactSpace Y := by
  refine ⟨fun α U ho hu ↦ ?_⟩
  let V := fun i : α × α ↦ (g ⁻¹' U i.1) ∩ (h ⁻¹' U i.2)
  have hv : ⋃ i, V i = Set.univ := by
    refine eq_univ_of_forall fun b ↦ ?_
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hu (g b)
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hu (h b)
    exact mem_iUnion.mpr ⟨(i, j), hi, hj⟩
  obtain ⟨W, hw, hcov, hlf, hsub⟩ := precise_refinement V
    (fun i ↦ ((ho i.1).preimage hg).inter ((ho i.2).preimage hh)) hv
  let L := fun i : α × α ↦ f ⁻¹' W i ∩ U i.1
  let R := fun i : α × α ↦ f ⁻¹' W i ∩ U i.2
  have hl := hlf.preimage_continuous hf
  refine ⟨_, Sum.elim L R, ?_, ?_, LocallyFinite.sumElim
    (hl.subset (g := L) fun _ ↦ inter_subset_left)
    (hl.subset (g := R) fun _ ↦ inter_subset_left), ?_⟩
  · rintro (i | i)
    · exact ((hw i).preimage hf).inter (ho i.1)
    · exact ((hw i).preimage hf).inter (ho i.2)
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov (f y)
    have hgi : g (f y) ∈ U i.1 := (hsub i hi).1
    have hhi : h (f y) ∈ U i.2 := (hsub i hi).2
    rcases he y with h | h
    · exact mem_iUnion.mpr ⟨.inl i, hi, h ▸ hgi⟩
    · exact mem_iUnion.mpr ⟨.inr i, hi, h ▸ hhi⟩
  · rintro (i | i)
    · exact ⟨i.1, inter_subset_right⟩
    · exact ⟨i.2, inter_subset_right⟩

private theorem hpc [HereditarilyParacompactSpace X] (p : X) :
    HereditarilyParacompactSpace (Double ({p}ᶜ : Set X)) := by
  classical
  let A := ({p}ᶜ : Set X)
  let l : X → Double A := Double.first
  let r : X → Double A := second A
  have hl : Continuous l := (cont A).comp continuous_inl
  have hr : Continuous r := (cont A).comp continuous_inr
  have eq (x : X) (hx : x ≠ p) : r x = l x := by
    have ha : x ∈ A := hx
    simp [r, second, l, ha]
  have both (y : Double A) : l (fold A y) = y ∨ r (fold A y) = y := by
    obtain ⟨x | x, rfl⟩ := onto A y
    · exact Or.inl rfl
    · right
      change r (fold A (second A x)) = r x
      rw [fold_second]
  refine ⟨fun S ↦ ?_⟩
  let B := fold A '' S
  have : ParacompactSpace B := HereditarilyParacompactSpace.out _
  let f : S → B := fun y ↦ ⟨fold A y, mem_image_of_mem _ y.prop⟩
  have hf : Continuous f := ((cont_fold A).comp continuous_subtypeVal).subtype_mk _
  let g : X → Double A := if l p ∈ S then l else r
  let h : X → Double A := if r p ∈ S then r else l
  have hg : Continuous g := by unfold g; split <;> assumption
  have hh : Continuous h := by unfold h; split <;> assumption
  have good (y : S) : g (fold A y) ∈ S ∧ h (fold A y) ∈ S ∧
      (g (fold A y) = y ∨ h (fold A y) = y) := by
    by_cases e : fold A y = p
    · have hb := both y
      rw [e] at hb ⊢
      rcases hb with hy | hy
      · have hm : l p ∈ S := hy.symm ▸ y.prop
        refine ⟨by simp [g, hm], ?_, Or.inl (by simp [g, hy])⟩
        unfold h
        split <;> assumption
      · have hm : r p ∈ S := hy.symm ▸ y.prop
        refine ⟨?_, by simp [h, hm], Or.inr (by simp [h, hy])⟩
        unfold g
        split <;> assumption
    · have he := eq _ e
      have hl' : l (fold A y) = y := (both y).elim id (fun t ↦ he.symm.trans t)
      have hg' : g (fold A y) = y := by unfold g; split <;> simp only [he, hl']
      have hh' : h (fold A y) = y := by unfold h; split <;> simp only [he, hl']
      exact ⟨hg'.symm ▸ y.prop, hh'.symm ▸ y.prop, Or.inl hg'⟩
  have hsub (x : B) : g x.val ∈ S ∧ h x.val ∈ S := by
    obtain ⟨x, y, hy, rfl⟩ := x
    exact ⟨(good ⟨y, hy⟩).1, (good ⟨y, hy⟩).2.1⟩
  exact two_sections f hf (fun x ↦ ⟨g x.val, (hsub x).1⟩) (fun x ↦ ⟨h x.val, (hsub x).2⟩)
    ((hg.comp continuous_subtypeVal).subtype_mk _) ((hh.comp continuous_subtypeVal).subtype_mk _)
    fun y ↦ (good y).2.2.imp Subtype.ext Subtype.ext

private theorem split_point {K : Set X} (hk : IsCompact K) (hi : K.Infinite) :
    ∃ p : X, ¬ KCSpace (Double ({p}ᶜ : Set X)) := by
  obtain ⟨p, -, hp⟩ := hi.exists_accPt_of_subset_isCompact hk subset_rfl
  let A := ({p}ᶜ : Set X)
  refine ⟨p, fun h ↦ ?_⟩
  have hl : Continuous (Double.first (A := A)) := (cont A).comp continuous_inl
  have hr : Continuous (second A) := (cont A).comp continuous_inr
  have hc := (h.isClosed_of_isCompact _ (hk.image hl)).preimage hr
  have hn : p ∉ second A ⁻¹' (Double.first '' K) := by
    rintro ⟨x, _, he⟩
    have ha : p ∉ A := fun h ↦ h rfl
    simp [second, ha] at he
  obtain ⟨y, ⟨hy, hyK⟩, hyne⟩ := accPt_iff_nhds.mp hp _ (hc.isOpen_compl.mem_nhds hn)
  have hya : y ∈ A := hyne
  exact hy ⟨y, hyK, by simp [second, hya]⟩

/-- TBE-OP-9701 reduces to 7979 by splitting one accumulation point. -/
public theorem op9701_iff_op7979 : Curated100Frontier9701 ↔ Curated100Frontier7979 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    have hi : ∃ K : Set X, IsCompact K ∧ K.Infinite := by
      by_contra! h
      exact hn ⟨h⟩
    obtain ⟨K, hk, hi⟩ := hi
    obtain ⟨p, hp⟩ := split_point hk hi
    exact ⟨_, inferInstance, hpc p, seq _, hp⟩
  · rintro ⟨X, t, hc, hd, hn⟩
    have : T1Space X := SequentiallyDiscreteSpace.t1Space
    exact ⟨X, t, hc, hd, fun _ ↦ hn ⟨fun K hk ↦
      (AnticompactSpace.finite_of_isCompact K hk).isClosed⟩⟩

/-- TBE-OP-8167 lies between 9701 and 7979. -/
public theorem op8167_iff_op7979 : Curated100Frontier8167 ↔ Curated100Frontier7979 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    have : T1Space X := SequentiallyDiscreteSpace.t1Space
    exact op9701_iff_op7979.mp ⟨X, t, hc, hd, fun _ ↦ hn kcSquare_of_t1Space_of_anticompactSpace⟩
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, fun _ ↦ hn kcSpace_of_kcSquare⟩

assert_standard_axioms op7443_iff_op7308
assert_standard_axioms op7446_iff_op7308
assert_standard_axioms op8468_iff_op7970
assert_standard_axioms op8039_iff_op7970
assert_standard_axioms op9701_iff_op7979
assert_standard_axioms op8167_iff_op7979

end TopologyByExample.OpenProblems.Solutions.SequentialPushout
