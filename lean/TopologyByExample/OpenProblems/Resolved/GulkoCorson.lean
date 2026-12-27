/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Resolved.CorsonSplitting
import TopologyByExample.OpenProblems.Resolved.CorsonGluing
import TopologyByExample.OpenProblems.Resolved.GulkoNetworks

/-!
# Gul'ko compact spaces are Corson compact

We prove the theorem of S. P. Gul'ko that every Gul'ko compact space `X` is Corson compact. We use
sets `N` of points of `X` and continuous functions on `X` which are closed under a finitary
operation with countable values. The system of functions of a Gul'ko compact space can be included
in the operation, so that the functions in `N` separate the points of the closure of `N ∩ X`. The
proof is by induction on the density `κ` of `X`: if `κ` is uncountable, the closed sets generated
by the initial segments of a dense set of order type `κ` form a continuous chain, and
point-countable separating families can be glued along such a chain.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GulkoCorson

open ClosingOff Models CorsonSplitting CorsonGluing Retractions

/-- The space of continuous functions with the topology of pointwise convergence is Tychonoff. -/
theorem t35Space_cpSpace (X : Type) [TopologicalSpace X] : T35Space (CpSpace X) :=
  inferInstanceAs (T35Space {f : X → ℝ // Continuous f})

/-- A closed subspace of a Gul'ko compact space is Gul'ko compact. -/
theorem isGulkoCompact_subtype {X : Type} [TopologicalSpace X] (hX : IsGulkoCompact X) {Z : Set X}
    (hZ : IsClosed Z) : IsGulkoCompact Z := by
  obtain ⟨_, _, -, C, M, _, _, F, φ, hC, hC', hs, hm, hF, hφ, hsurj⟩ := hX
  refine ⟨isCompact_iff_compactSpace.1 hZ.isCompact, inferInstance, t35Space_cpSpace Z, C, M, _, _,
    F, fun p ↦ ⟨fun z ↦ (φ p).val z, (φ p).property.comp continuous_subtypeVal⟩, hC, hC', hs, hm,
    hF, ?_, fun g ↦ ?_⟩
  · refine Continuous.subtype_mk (continuous_pi fun z ↦ ?_) _
    exact (continuous_apply z.val).comp (continuous_subtypeVal.comp hφ)
  · obtain ⟨h, hh⟩ := ContinuousMap.exists_restrict_eq hZ ⟨g.val, g.property⟩
    obtain ⟨p, hp⟩ := hsurj ⟨h, h.continuous⟩
    refine ⟨p, Subtype.ext (funext fun z ↦ ?_)⟩
    change (φ p).val z = _
    rw [hp]
    exact DFunLike.congr_fun hh z

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

omit [CompactSpace X] [T2Space X] in
/-- A countable part of `A` which approximates the values of finitely many functions at any point
of `A`. -/
private theorem exists_countable_dense_in (A : Set X) (E : Finset (X ⊕ C(X, ℝ))) :
    ∃ D ⊆ A, D.Countable ∧
      ∀ x ∈ closure A, ∀ ε > 0, ∃ d ∈ D, ∀ g, Sum.inr g ∈ E → |g d - g x| < ε := by
  rcases A.eq_empty_or_nonempty with rfl | ⟨a₀, -⟩
  · exact ⟨∅, Subset.rfl, countable_empty, fun x hx ↦ by simp at hx⟩
  have : Nonempty X := ⟨a₀⟩
  let f : X → (E → ℝ) := fun x s ↦ Sum.elim (fun _ ↦ 0) (fun g ↦ g x) s.val
  have hf : Continuous f := continuous_pi fun ⟨s, _⟩ ↦ by
    rcases s with _ | g
    · exact continuous_const
    · exact g.continuous
  obtain ⟨c, hcs, hcc, hcd⟩ := (TopologicalSpace.IsSeparable.of_separableSpace
    (f '' A)).exists_countable_dense_subset
  choose! u huA hu using fun y (hy : y ∈ f '' A) ↦ hy
  refine ⟨u '' c, ?_, hcc.image u, fun x hx ε hε ↦ ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact huA y (hcs hy)
  have h0 : f x ∈ closure c := by
    have h1 : f x ∈ closure (f '' A) :=
      image_closure_subset_closure_image hf (mem_image_of_mem f hx)
    exact closure_minimal hcd isClosed_closure h1
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.1 h0 ε hε
  refine ⟨u y, mem_image_of_mem u hy, fun t ht ↦ ?_⟩
  have h1 := (dist_pi_lt_iff hε).1 hxy ⟨_, ht⟩
  rw [← hu y (hcs hy), dist_comm, Real.dist_eq] at h1
  exact h1

/-- The points in a finite set of points and functions. -/
private def fpts (P : Finset (X ⊕ C(X, ℝ))) : Set X := {x | Sum.inl x ∈ P}

/-- The operation, for a system of functions and a set `A` of points. -/
private noncomputable def op' (𝒮 : System X) (A : Set X) (P : Finset (X ⊕ C(X, ℝ))) :
    Set (X ⊕ C(X, ℝ)) :=
  op P ∪ (Sum.inl '' (exists_countable_dense_in A P).choose ∪
    (fun t ↦ Sum.inr ⟨𝒮.fn t, 𝒮.continuous_fn t⟩) '' {t | (𝒮.supp t : Set X) ⊆ fpts P})

omit [CompactSpace X] [T2Space X] in
private theorem countable_op' (𝒮 : System X) (A : Set X) (P : Finset (X ⊕ C(X, ℝ))) :
    (op' 𝒮 A P).Countable := by
  classical
  refine (countable_op P).union (((exists_countable_dense_in A P).choose_spec.2.1.image _).union
    (Countable.image ?_ _))
  have hfin : (fpts P).Finite := P.finite_toSet.preimage Sum.inl_injective.injOn
  refine (𝒮.countable hfin.toFinset).mono fun t ht ↦ ?_
  change (𝒮.supp t) ⊆ hfin.toFinset
  intro x hx
  exact hfin.mem_toFinset.2 (ht hx)

omit [CompactSpace X] [T2Space X] in
private theorem isModel (𝒮 : System X) (A : Set X) {N : Set (X ⊕ C(X, ℝ))}
    (hN : Closed (op' 𝒮 A) N) : IsModel N := by
  classical
  refine ⟨fun P hP ↦ subset_union_left.trans (hN P hP), fun x hx y hy h ↦ ?_⟩
  refine 𝒮.separates (pts N) x y hx hy fun t ht ↦ ?_
  refine h ⟨𝒮.fn t, 𝒮.continuous_fn t⟩ (hN ((𝒮.supp t).image Sum.inl) ?_ (Or.inr (Or.inr ?_)))
  · intro s hs
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.1 hs
    exact ht hz
  · exact ⟨t, fun z hz ↦ Finset.mem_image_of_mem _ hz, rfl⟩

omit [T2Space X] in
/-- Closures are described by convergent sequences. -/
private theorem exists_seq (𝒮 : System X) (A : Set X) (x : X) (hx : x ∈ closure A) :
    ∃ a : ℕ → X, (∀ n, a n ∈ A) ∧ Tendsto a atTop (𝓝 x) := by
  classical
  let N := hull (op' 𝒮 A) {Sum.inl x}
  have hNc : N.Countable := by
    rw [← le_aleph0_iff_set_countable]
    exact (mk_hull_le (countable_op' 𝒮 A) _).trans (by simp)
  have hNcl : Closed (op' 𝒮 A) N := closed_hull _
  have hN := isModel 𝒮 A hNcl
  have hxN : x ∈ pts N := subset_hull (op := op' 𝒮 A) {Sum.inl x} rfl
  have hf : (fns N).Countable := hNc.preimage_of_injOn Sum.inr_injective.injOn
  obtain ⟨g, hg⟩ := (hf.insert 0).exists_eq_range (insert_nonempty _ _)
  have hgen (n : ℕ) : ∃ a ∈ A ∩ pts N, ∀ i ≤ n, |g i a - g i x| < 1 / ((n : ℝ) + 1) := by
    let E : Finset (X ⊕ C(X, ℝ)) :=
      ((Finset.range (n + 1)).image fun i ↦ Sum.inr (g i)).filter (· ∈ N)
    obtain ⟨a, ha, h⟩ := (exists_countable_dense_in A E).choose_spec.2.2 x hx
      (1 / ((n : ℝ) + 1)) (by positivity)
    refine ⟨a, ⟨(exists_countable_dense_in A E).choose_spec.1 ha, hNcl E (fun s hs ↦
      (Finset.mem_filter.1 hs).2) (Or.inr (Or.inl (mem_image_of_mem _ ha)))⟩, fun i hi ↦ ?_⟩
    have hgi : g i ∈ insert 0 (fns N) := hg ▸ mem_range_self i
    rcases hgi with h0 | hgi
    · rw [h0]
      simp only [ContinuousMap.zero_apply, sub_self, abs_zero]
      positivity
    · exact h _ (Finset.mem_filter.2 ⟨Finset.mem_image_of_mem (fun i ↦ Sum.inr (g i))
        (Finset.mem_range_succ_iff.2 hi), hgi⟩)
  choose a ha hag using hgen
  refine ⟨a, fun n ↦ (ha n).1, tendsto_iff_ultrafilter _ _ _ |>.2 fun 𝒰 h𝒰 ↦ ?_⟩
  obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds' (𝒰.map a) univ_mem
  have hy' : Tendsto a 𝒰 (𝓝 y) := hy
  have h1 : y ∈ closure (pts N) :=
    mem_closure_of_tendsto hy' (Eventually.of_forall fun n ↦ (ha n).2)
  have h2 : y = x := hN.good y h1 x (subset_closure hxN) fun f hf ↦ by
    obtain ⟨i, rfl⟩ : f ∈ range g := hg ▸ Or.inr hf
    have h3 : Tendsto (fun n ↦ g i (a n)) 𝒰 (𝓝 (g i x)) := by
      refine Tendsto.mono_left ?_ h𝒰
      rw [tendsto_iff_dist_tendsto_zero]
      refine squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_
        (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
      filter_upwards [eventually_ge_atTop i] with n hn
      rw [Real.dist_eq]
      exact (hag n i hn).le
    exact tendsto_nhds_unique (((g i).continuous.tendsto y).comp hy') h3
  exact h2 ▸ hy

/-- A Gul'ko compact space has a point-countable separating family of continuous functions. -/
private theorem hasFamily (κ : Cardinal.{0}) : ∀ (X : Type) [TopologicalSpace X],
    IsGulkoCompact X → ∀ A : Set X, #A = κ → Dense A → HasFamily (Set.univ : Set X) := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro X _ hX A hAκ hA
    obtain ⟨_, _, -⟩ := id hX
    obtain ⟨N₀, hN₀⟩ := exists_network hX
    obtain ⟨𝒮⟩ := hN₀.nonempty_system
    let H (S : Set (X ⊕ C(X, ℝ))) := hull (op' 𝒮 ∅) S
    have hH (S) : IsModel (H S) := isModel 𝒮 ∅ (closed_hull S)
    have IH (B : Set X) (hB : #B < κ) : HasFamily (closure B) := by
      have hBc : CompactSpace (closure B) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
      refine hasFamily_of_corsonCompactSpace isClosed_closure (corsonCompactSpace_of_hasFamily ?_)
      let B' : Set (closure B) := Subtype.val ⁻¹' B
      have hB' : #B' ≤ #B := mk_preimage_of_injective _ _ Subtype.val_injective
      refine ih _ (hB'.trans_lt hB) _ (isGulkoCompact_subtype hX isClosed_closure) B' rfl
        fun x ↦ ?_
      rw [closure_subtype, Subtype.image_preimage_coe, inter_eq_right.2 subset_closure]
      exact x.property
    have hpts (S : Set (X ⊕ C(X, ℝ))) : #(pts S) ≤ #S :=
      mk_le_of_injective (f := fun x : pts S ↦ (⟨Sum.inl x.val, x.property⟩ : S)) fun _ _ hxy ↦
        Subtype.ext (Sum.inl_injective (congrArg Subtype.val hxy))
    by_cases hω : ℵ₀ < κ
    · let Λ := κ.ord.ToType
      have hΛ : #Λ = κ := by simp [Λ]
      have hne : Nonempty Λ := mk_ne_zero_iff.1 (hΛ ▸ (aleph0_pos.trans hω).ne')
      obtain ⟨φ⟩ : Nonempty (Λ ≃ A) := Cardinal.eq.1 (hΛ.trans hAκ.symm)
      let d (i : Λ) : X ⊕ C(X, ℝ) := Sum.inl (φ i).val
      have hI (i : Λ) : #(Iio i) < κ := by simpa [Λ] using mk_Iio_lt i (by simp [Λ])
      have hsmall (S : Set Λ) (hS : #S < κ) : HasFamily (closure (pts (H (d '' S)))) := by
        refine IH _ ((hpts _).trans_lt ((mk_hull_le (countable_op' 𝒮 ∅) _).trans_lt ?_))
        exact max_lt (mk_image_le.trans_lt hS) hω
      have hmono : Monotone fun i : Λ ↦ H (d '' Iic i) := fun i j hij ↦
        hull_mono (image_mono (Iic_subset_Iic.2 hij))
      have hU : IsModel (⋃ i, H (d '' Iic i)) :=
        isModel 𝒮 ∅ (closed_iUnion (fun i ↦ closed_hull _) hmono.directed_le)
      have hdense (x) : x ∈ closure (pts (⋃ i, H (d '' Iic i))) := by
        refine closure_mono (fun a ha ↦ ?_) (hA x)
        refine mem_iUnion.2 ⟨φ.symm ⟨a, ha⟩, subset_hull _ ⟨φ.symm ⟨a, ha⟩, mem_Iic.2 le_rfl, ?_⟩⟩
        simp [d]
      let C : Chain X :=
        { I := Λ
          Z := H (d '' ∅)
          L := fun i ↦ H (d '' Iio i)
          R := fun i ↦ H (d '' Iic i)
          model_Z := hH _
          model_L := fun i ↦ hH _
          model_R := fun i ↦ hH _
          Z_subset_L := fun i ↦ hull_mono (image_mono (empty_subset _))
          L_subset_R := fun i ↦ hull_mono (image_mono Iio_subset_Iic_self)
          R_subset_L := fun h ↦ hull_mono (image_mono (Iic_subset_Iio.2 h))
          mem_L := fun i s hs ↦ by
            rcases (Iio i).eq_empty_or_nonempty with h | h
            · rw [h] at hs
              exact Or.inl hs
            · right
              have := h.to_subtype
              have h1 : Closed (op' 𝒮 ∅) (⋃ j : Iio i, H (d '' Iic j.val)) :=
                closed_iUnion (fun j ↦ closed_hull _)
                  (Monotone.directed_le fun j k hjk ↦ hmono hjk)
              have h2 : H (d '' Iio i) ⊆ ⋃ j : Iio i, H (d '' Iic j.val) := by
                refine hull_subset h1 ?_
                rintro _ ⟨j, hj, rfl⟩
                exact mem_iUnion.2 ⟨⟨j, hj⟩, subset_hull _ ⟨j, mem_Iic.2 le_rfl, rfl⟩⟩
              obtain ⟨j, hj⟩ := mem_iUnion.1 (h2 hs)
              exact ⟨j.val, j.property, hj⟩
          dense := fun x ↦ by
            refine closure_mono (fun a ha ↦ Or.inr ?_) (hdense x)
            obtain ⟨i, hi⟩ := mem_iUnion.1 ha
            exact mem_iUnion.2 ⟨i, hi⟩
          separates := fun x y _ h ↦ hU.good x (hdense x) y (hdense y) fun g hg ↦ by
            obtain ⟨i, hi⟩ := mem_iUnion.1 hg
            exact h i g hi }
      refine C.hasFamily (fun B x hx ↦ exists_seq 𝒮 B x hx) (hsmall _ ?_) fun i ↦ hsmall _ ?_
      · simpa using aleph0_pos.trans hω
      · rw [← insert_Iio]
        exact mk_insert_le.trans_lt (add_lt_of_lt hω.le (hI i) (one_lt_aleph0.trans hω))
    · have hc : (H (Sum.inl '' A)).Countable := by
        rw [← le_aleph0_iff_set_countable]
        exact (mk_hull_le (countable_op' 𝒮 ∅) _).trans
          (max_le (mk_image_le.trans (hAκ.trans_le (not_lt.1 hω))) le_rfl)
      have hcl (x) : x ∈ closure (pts (H (Sum.inl '' A))) :=
        by
        refine closure_mono (fun a ha ↦ ?_) (hA x)
        exact subset_hull (op := op' 𝒮 ∅) _ (mem_image_of_mem Sum.inl ha)
      have hc' : (fns (H (Sum.inl '' A))).Countable :=
        hc.preimage_of_injOn Sum.inr_injective.injOn
      have := hc'.to_subtype
      exact ⟨fns (H (Sum.inl '' A)), fun g ↦ g.val, fun g ↦ g.val.continuous,
        fun x _ ↦ to_countable _,
        fun x _ y _ hxy ↦ (hH _).good x (hcl x) y (hcl y) fun g hg ↦ hxy ⟨g, hg⟩⟩

/-- Every Gul'ko compact space is Corson compact (S. P. Gul'ko). -/
theorem corsonCompactSpace_of_isGulkoCompact {X : Type} [TopologicalSpace X]
    (hX : IsGulkoCompact X) : CorsonCompactSpace X := by
  obtain ⟨_, _, -⟩ := id hX
  exact corsonCompactSpace_of_hasFamily (hasFamily _ X hX Set.univ rfl dense_univ)

end TopologyByExample.OpenProblems.Resolved.GulkoCorson
