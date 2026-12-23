/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Forcing.FillingAxiom.Axiom
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Separation
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Compact spaces under Martin's axiom for filling posets

Under Martin's axiom for filling posets, a compact Hausdorff space is hereditarily separable if and
only if it is hereditarily Lindelöf. A space which has only one of the properties has a sequence of
points `x α`, for `α < ω₁`, with open neighbourhoods which miss all earlier points, or all later
points. We apply the axiom to the finite sets of indices whose points are separated by smaller
neighbourhoods. They can be amalgamated, by a choice of cluster points of the finite sequences of
points and by the countable tightness of the finite powers. This gives an uncountable discrete
subspace.

The posets are those of Z. Szentmiklóssy.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

universe u

namespace TopologyByExample.FillingAxiom

open CompactHausdorff

variable {X : Type u} [TopologicalSpace X]

/-- The points with these indices are not in the neighbourhoods of each other. -/
private def Sep (x : OmegaOne → X) (V : OmegaOne → Set X) (α β : OmegaOne) : Prop :=
  x β ∉ V α ∧ x α ∉ V β

omit [TopologicalSpace X] in
private theorem Sep.symm {x : OmegaOne → X} {V : OmegaOne → Set X} (α β : OmegaOne)
    (h : Sep x V α β) : Sep x V β α := ⟨h.2, h.1⟩

variable [CompactSpace X]

/-- Finite sequences of points with indices in an uncountable set have a cluster point which is
approached by sequences with large indices. -/
private theorem exists_cluster {m : ℕ} (x : OmegaOne → X) (a : OmegaOne → Fin m → OmegaOne)
    {E : Set OmegaOne} (hE : ¬ E.Countable) (ha : ∀ γ, {ξ ∈ E | ∃ j, a ξ j ≤ γ}.Countable) :
    ∃ z : Fin m → X, ∀ γ, z ∈ closure ((fun ξ j ↦ x (a ξ j)) '' {ξ ∈ E | ∀ j, γ < a ξ j}) := by
  have hne (γ : OmegaOne) : {ξ ∈ E | ∀ j, γ < a ξ j}.Nonempty := by
    by_contra! hn
    refine hE ((ha γ).mono fun ξ hξ ↦ ?_)
    by_contra h
    have hmem : ξ ∈ {ξ ∈ E | ∀ j, γ < a ξ j} :=
      ⟨hξ, fun j ↦ not_le.mp fun hj ↦ h ⟨hξ, j, hj⟩⟩
    exact notMem_empty ξ (hn ▸ hmem)
  have hmono {γ δ : OmegaOne} (h : γ ≤ δ) :
      {ξ ∈ E | ∀ j, δ < a ξ j} ⊆ {ξ ∈ E | ∀ j, γ < a ξ j} :=
    fun ξ hξ ↦ ⟨hξ.1, fun j ↦ h.trans_lt (hξ.2 j)⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun γ : OmegaOne ↦ closure ((fun ξ j ↦ x (a ξ j)) '' {ξ ∈ E | ∀ j, γ < a ξ j}))
    (fun γ δ ↦ ⟨max γ δ, closure_mono (image_mono (hmono (le_max_left _ _))),
      closure_mono (image_mono (hmono (le_max_right _ _)))⟩)
    (fun γ ↦ ((hne γ).image _).closure) (fun _ ↦ isClosed_closure.isCompact)
    fun _ ↦ isClosed_closure
  exact ⟨z, mem_iInter.mp hz⟩

omit [CompactSpace X] in
/-- Near a cluster point the sequences avoid finitely many small neighbourhoods. -/
private theorem exists_avoid {m : ℕ} {x : OmegaOne → X} {V : OmegaOne → Set X}
    {a : OmegaOne → Fin m → OmegaOne} {z : Fin m → X} {S : Set OmegaOne}
    (hz : z ∈ closure ((fun ξ j ↦ x (a ξ j)) '' S)) {A : Set OmegaOne} (hA : A.Finite)
    (hzA : ∀ α ∈ A, ∀ j, z j ∉ closure (V α)) : ∃ ξ ∈ S, ∀ α ∈ A, ∀ j, x (a ξ j) ∉ V α := by
  have hO : IsOpen (⋂ α ∈ A, ⋂ j : Fin m, (fun y : Fin m → X ↦ y j) ⁻¹' (closure (V α))ᶜ) :=
    hA.isOpen_biInter fun α _ ↦ isOpen_iInter_of_finite fun j ↦
      isClosed_closure.isOpen_compl.preimage (continuous_apply j)
  obtain ⟨-, hy, ξ, hξ, rfl⟩ := mem_closure_iff.mp hz _ hO
    (mem_iInter₂.mpr fun α hα ↦ mem_iInter.mpr fun j ↦ hzA α hα j)
  exact ⟨ξ, hξ, fun α hα j h ↦ mem_iInter.mp (mem_iInter₂.mp hy α hα) j (subset_closure h)⟩

/-- Homogeneous sets for a left separated sequence can be amalgamated. -/
private theorem amalgam_left [CountablyTightSpace X] {x : OmegaOne → X} {U V : OmegaOne → Set X}
    (hU : ∀ α, Disjoint (U α) (closure (x '' Iio α))) (hV : ∀ α, closure (V α) ⊆ U α) :
    Amalgam (Sep x V) := by
  refine amalgam_of_petals Sep.symm fun m a n E hE ↦ ?_
  have : Nonempty X := ⟨x ⊥⟩
  choose! z hz using fun v hv ↦ exists_cluster x a (hE v hv).1 (hE v hv).2
  have hbd (v : ℕ) (hv : v < n) (j : Fin m) : ∃ γ, ∀ α, γ < α → z v j ∉ closure (V α) := by
    have hzj : z v j ∈ closure (range x) := by
      have h := mem_image_of_mem (fun y : Fin m → X ↦ y j) (hz v hv ⊥)
      refine closure_mono ?_ (image_closure_subset_closure_image (continuous_apply j) h)
      rintro _ ⟨_, ⟨ξ, -, rfl⟩, rfl⟩
      exact mem_range_self _
    obtain ⟨C, hC, hCc, hzC⟩ := CountablyTightSpace.out _ _ hzj
    choose! g hg using fun c (hc : c ∈ C) ↦ hC hc
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hCc.image g)
    refine ⟨γ, fun α hα h ↦ disjoint_left.mp (hU α) (hV α h) (closure_mono (fun c hc ↦ ?_) hzC)⟩
    exact ⟨g c, (hγ (mem_image_of_mem g hc)).trans_lt hα, hg c hc⟩
  choose! g hg using hbd
  obtain ⟨γ₀, hγ₀⟩ : ∃ γ₀, ∀ v j, g v j ≤ γ₀ := by
    obtain ⟨γ₀, h⟩ := OmegaOne.bddAbove_of_countable (countable_range fun p : ℕ × Fin m ↦ g p.1 p.2)
    exact ⟨γ₀, fun v j ↦ h ⟨(v, j), rfl⟩⟩
  have key (k : ℕ) (hk : k ≤ n) : ∃ ξ : ℕ → OmegaOne, (∀ v < k, ξ v ∈ E v ∧ ∀ j, γ₀ < a (ξ v) j) ∧
      ∀ v w, v < w → w < k → ∀ i j, Sep x V (a (ξ v) i) (a (ξ w) j) := by
    induction k with
    | zero => exact ⟨fun _ ↦ ⊥, by simp, by simp⟩
    | succ k ih =>
      obtain ⟨ξ, hξ, hs⟩ := ih (by lia)
      let A : Set OmegaOne := ⋃ v ∈ Iio k, range fun i ↦ a (ξ v) i
      have hA : A.Finite := (finite_Iio k).biUnion fun v _ ↦ finite_range _
      have hAmem {v : ℕ} (hv : v < k) (i : Fin m) : a (ξ v) i ∈ A :=
        mem_iUnion₂.mpr ⟨v, hv, i, rfl⟩
      obtain ⟨δ, hδ⟩ := (hA.insert γ₀).bddAbove
      obtain ⟨η, ⟨hηE, hη⟩, hηA⟩ := exists_avoid (V := V) (hz k (by lia) δ) hA fun α hα j ↦ by
        obtain ⟨v, hv, i, rfl⟩ := mem_iUnion₂.mp hα
        exact hg k (by lia) j _ ((hγ₀ k j).trans_lt ((hξ v hv).2 i))
      refine ⟨Function.update ξ k η, fun v hv ↦ ?_, fun v w hvw hw i j ↦ ?_⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hv with hv | rfl
        · rw [Function.update_of_ne hv.ne]
          exact hξ v hv
        · rw [Function.update_self]
          exact ⟨hηE, fun j ↦ (hδ (mem_insert _ _)).trans_lt (hη j)⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hw with hw | rfl
        · rw [Function.update_of_ne hw.ne, Function.update_of_ne (hvw.trans hw).ne]
          exact hs v w hvw hw i j
        · rw [Function.update_self, Function.update_of_ne hvw.ne]
          refine ⟨hηA _ (hAmem hvw i) j, fun h ↦ ?_⟩
          refine disjoint_left.mp (hU _) (hV _ (subset_closure h)) (subset_closure ?_)
          exact ⟨_, (hδ (mem_insert_of_mem _ (hAmem hvw i))).trans_lt (hη j), rfl⟩
  obtain ⟨ξ, hξ, hs⟩ := key n le_rfl
  exact ⟨ξ, fun v hv ↦ (hξ v hv).1, hs⟩

/-- Homogeneous sets for a right separated sequence can be amalgamated. -/
private theorem amalgam_right [T2Space X] [CountablyTightSpace X] {x : OmegaOne → X}
    {U V : OmegaOne → Set X} (hUo : ∀ α, IsOpen (U α)) (hU : ∀ α β, α < β → x β ∉ U α)
    (hV : ∀ α, closure (V α) ⊆ U α) : Amalgam (Sep x V) := by
  refine amalgam_of_petals Sep.symm fun m a n E hE ↦ ?_
  have : CountablyTightSpace (Fin m → X) := pi_fin_countablyTight_of_compact_t2 m
  have : Nonempty X := ⟨x ⊥⟩
  choose! z hz using fun v hv ↦ exists_cluster x a (hE v hv).1 (hE v hv).2
  have hzV (v : ℕ) (hv : v < n) (j : Fin m) (α : OmegaOne) : z v j ∉ closure (V α) := fun h ↦ by
    have h' := mem_image_of_mem (fun y : Fin m → X ↦ y j) (hz v hv α)
    refine closure_minimal (t := (U α)ᶜ) ?_ (hUo α).isClosed_compl
      (image_closure_subset_closure_image (continuous_apply j) h') (hV α h)
    rintro _ ⟨_, ⟨ξ, hξ, rfl⟩, rfl⟩
    exact hU α _ (hξ.2 j)
  -- a bounded part of each set is enough
  have hbd (v : ℕ) (hv : v < n) (γ : OmegaOne) : ∃ δ, γ ≤ δ ∧ z v ∈
      closure ((fun ξ j ↦ x (a ξ j)) '' {ξ ∈ E v | ∀ j, γ < a ξ j ∧ a ξ j ≤ δ}) := by
    obtain ⟨C, hC, hCc, hzC⟩ := CountablyTightSpace.out _ _ (hz v hv γ)
    choose! g hg hgC using fun c (hc : c ∈ C) ↦ hC hc
    obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable
      (((hCc.image g).biUnion fun ξ _ ↦ countable_range (a ξ)).insert γ)
    refine ⟨δ, hδ (mem_insert _ _), closure_mono (fun c hc ↦ ?_) hzC⟩
    refine ⟨g c, ⟨(hg c hc).1, fun j ↦ ⟨(hg c hc).2 j, hδ (mem_insert_of_mem _ ?_)⟩⟩, hgC c hc⟩
    exact mem_iUnion₂.mpr ⟨g c, mem_image_of_mem g hc, mem_range_self j⟩
  have key (k : ℕ) (hk : k ≤ n) : ∀ γ, ∃ δ, γ ≤ δ ∧
      ∀ A : Set OmegaOne, A.Finite → (∀ α ∈ A, δ < α) →
        ∃ ξ : ℕ → OmegaOne, (∀ v < k, ξ v ∈ E v ∧ ∀ j, a (ξ v) j ≤ δ) ∧
        (∀ v < k, ∀ j, ∀ α ∈ A, x (a (ξ v) j) ∉ V α) ∧
        ∀ v w, v < w → w < k → ∀ i j, Sep x V (a (ξ v) i) (a (ξ w) j) := by
    induction k with
    | zero => exact fun γ ↦ ⟨γ, le_rfl, fun A _ _ ↦ ⟨fun _ ↦ ⊥, by simp, by simp, by simp⟩⟩
    | succ k ih =>
      intro γ
      obtain ⟨δ, hγδ, h⟩ := ih (by lia) γ
      obtain ⟨ε, hδε, hε⟩ := hbd k (by lia) δ
      refine ⟨ε, hγδ.trans hδε, fun A hA hAε ↦ ?_⟩
      obtain ⟨η, ⟨hηE, hη⟩, hηA⟩ := exists_avoid (V := V) hε hA fun α _ j ↦ hzV k (by lia) j α
      obtain ⟨ξ, hξ, hξA, hs⟩ := h (A ∪ range (a η)) (hA.union (finite_range _)) (by
        rintro α (hα | ⟨j, rfl⟩)
        · exact hδε.trans_lt (hAε α hα)
        · exact (hη j).1)
      refine ⟨Function.update ξ k η, fun v hv ↦ ?_, fun v hv j α hα ↦ ?_, fun v w hvw hw i j ↦ ?_⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hv with hv | rfl
        · rw [Function.update_of_ne hv.ne]
          exact ⟨(hξ v hv).1, fun j ↦ ((hξ v hv).2 j).trans hδε⟩
        · rw [Function.update_self]
          exact ⟨hηE, fun j ↦ (hη j).2⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hv with hv | rfl
        · rw [Function.update_of_ne hv.ne]
          exact hξA v hv j α (Or.inl hα)
        · rw [Function.update_self]
          exact hηA α hα j
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hw with hw | rfl
        · rw [Function.update_of_ne hw.ne, Function.update_of_ne (hvw.trans hw).ne]
          exact hs v w hvw hw i j
        · rw [Function.update_self, Function.update_of_ne hvw.ne]
          refine ⟨fun h ↦ hU _ _ (((hξ v hvw).2 i).trans_lt (hη j).1) (hV _ (subset_closure h)),
            hξA v hvw i _ (Or.inr (mem_range_self j))⟩
  obtain ⟨δ, -, h⟩ := key n le_rfl ⊥
  obtain ⟨ξ, hξ, -, hs⟩ := h ∅ finite_empty (by simp)
  exact ⟨ξ, fun v hv ↦ (hξ v hv).1, hs⟩

omit [CompactSpace X] in
/-- Smaller open neighbourhoods. -/
private theorem exists_shrink [RegularSpace X] {x : OmegaOne → X} {U : OmegaOne → Set X}
    (hU : ∀ α, IsOpen (U α) ∧ x α ∈ U α) :
    ∃ V : OmegaOne → Set X, ∀ α, IsOpen (V α) ∧ x α ∈ V α ∧ closure (V α) ⊆ U α := by
  refine Classical.axiomOfChoice (r := fun α V ↦ IsOpen V ∧ x α ∈ V ∧ closure V ⊆ U α) fun α ↦ ?_
  obtain ⟨K, hK, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset ((hU α).1.mem_nhds (hU α).2)
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hK,
    (closure_minimal interior_subset hKc).trans hKU⟩

omit [CompactSpace X] in
/-- An uncountable homogeneous set gives an uncountable discrete subspace. -/
private theorem exists_discrete {x : OmegaOne → X} {V : OmegaOne → Set X}
    (hV : ∀ α, IsOpen (V α) ∧ x α ∈ V α) {S : Set OmegaOne} (hS : ¬ S.Countable)
    (hp : S.Pairwise (Sep x V)) : ∃ D : Set X, ¬ D.Countable ∧ DiscreteTopology D := by
  have hinj : InjOn x S := by
    intro α hα β hβ h
    by_contra hne
    have h' := (hp hα hβ hne).1
    rw [← h] at h'
    exact h' (hV α).2
  refine ⟨x '' S, fun h ↦ hS (countable_of_injective_of_countable_image hinj h), ?_⟩
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨_, α, hα, rfl⟩
  refine isOpen_induced_iff.mpr ⟨V α, (hV α).1, ?_⟩
  ext ⟨_, β, hβ, rfl⟩
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · by_contra hne
    exact (hp hα hβ fun h ↦ hne (Subtype.ext (congrArg x h.symm))).1 h
  · have h : x β = x α := congrArg Subtype.val h
    change x β ∈ V α
    rw [h]
    exact (hV α).2

/-- **Hereditarily separable compact spaces under Martin's axiom for filling posets.** They are
perfectly normal. -/
theorem FillingMartinAxiom.perfectlyNormalSpace (h : FillingMartinAxiom) [T2Space X]
    [HereditarilySeparableSpace X] : PerfectlyNormalSpace X := by
  by_contra hn
  have hL : ¬ HereditarilyLindelofSpace X := fun _ ↦
    hn perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  obtain ⟨x, U, hU, hr⟩ := exists_rightSeparated_of_not_hereditarilyLindelof hL
  obtain ⟨V, hV⟩ := exists_shrink hU
  obtain ⟨S, hS, hp⟩ :=
    h.exists_pairwise (amalgam_right (fun α ↦ (hU α).1) hr fun α ↦ (hV α).2.2)
  obtain ⟨D, hD, _⟩ := exists_discrete (fun α ↦ ⟨(hV α).1, (hV α).2.1⟩) hS hp
  have : SeparableSpace D := HereditarilySeparableSpace.out D
  exact hD (countable_coe_iff.mp (separableSpace_iff_countable.mp this))

/-- **Perfectly normal compact spaces under Martin's axiom for filling posets.** They are
separable. -/
theorem FillingMartinAxiom.separableSpace (h : FillingMartinAxiom) [T2Space X]
    [PerfectlyNormalSpace X] : SeparableSpace X := by
  by_contra hn
  have hL : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have hd (C : Set X) (hC : C.Countable) : ∃ y, y ∉ closure C := by
    by_contra! h
    exact hn ⟨C, hC, h⟩
  -- a left separated sequence
  have : Nonempty X := (hd ∅ countable_empty).nonempty
  choose! g hg using hd
  let x : OmegaOne → X := wellFounded_lt.fix fun α x ↦ g (range fun β : Iio α ↦ x β.val β.property)
  have hx (α : OmegaOne) : x α ∉ closure (x '' Iio α) := by
    have he : x α = g (x '' Iio α) := by
      rw [image_eq_range]
      exact wellFounded_lt.fix_eq _ α
    exact he ▸ hg _ ((OmegaOne.countable_Iio α).image x)
  let U (α : OmegaOne) : Set X := (closure (x '' Iio α))ᶜ
  have hU (α : OmegaOne) : IsOpen (U α) ∧ x α ∈ U α := ⟨isClosed_closure.isOpen_compl, hx α⟩
  have : CountablyTightSpace X := by
    have : FirstCountableTopology X :=
      firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
    exact ⟨fun A y hy ↦ by
      obtain ⟨u, hu, hy⟩ := mem_closure_iff_seq_limit.mp hy
      exact ⟨range u, range_subset_iff.mpr hu, countable_range u,
        mem_closure_of_tendsto hy (Eventually.of_forall mem_range_self)⟩⟩
  obtain ⟨V, hV⟩ := exists_shrink hU
  obtain ⟨S, hS, hp⟩ :=
    h.exists_pairwise (amalgam_left (fun α ↦ disjoint_compl_left) fun α ↦ (hV α).2.2)
  obtain ⟨D, hD, _⟩ := exists_discrete (fun α ↦ ⟨(hV α).1, (hV α).2.1⟩) hS hp
  have : LindelofSpace D := isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof D)
  exact hD (countable_coe_iff.mp (countable_of_Lindelof_of_discrete (X := D)))

end TopologyByExample.FillingAxiom
