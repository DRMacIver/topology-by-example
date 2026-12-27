/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonSystem
public import TopologyByExample.OpenProblems.Resolved.SetClosingOff

/-!
# Retractions which respect the fibres of a map

Let `φ` be a continuous map of a compact space `X` with a system of functions to a Hausdorff space.
If a closed set `A` of the system is also closed under a second countable-valued operation, which
approximates pairs of points with the same image, then the retraction onto the closure of `A` maps
fibres of `φ` into fibres of `φ`. We show that chains of such sets exist, and that the retractions
of a chain determine the retraction of the union up to the fibres of `φ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Retractions

namespace System

variable {X Y : Type} [TopologicalSpace X] (𝒮 : System X) (φ : X → Y)

/-- Countably many pairs of points in the same fibre approximate the values of finitely many
functions at all such pairs. -/
theorem exists_countable_dense_pairs (E : Finset 𝒮.T) : ∃ D : Set (X × X), D.Countable ∧
    (∀ d ∈ D, φ d.1 = φ d.2) ∧ ∀ x y, φ x = φ y → ∀ ε > 0, ∃ d ∈ D, ∀ t ∈ E,
      |𝒮.fn t d.1 - 𝒮.fn t x| < ε ∧ |𝒮.fn t d.2 - 𝒮.fn t y| < ε := by
  let f : X × X → (E → ℝ) × (E → ℝ) := fun p ↦ (fun t ↦ 𝒮.fn t p.1, fun t ↦ 𝒮.fn t p.2)
  obtain ⟨c, hcs, hcc, hcd⟩ := (TopologicalSpace.IsSeparable.of_separableSpace
    (f '' {p | φ p.1 = φ p.2})).exists_countable_dense_subset
  choose g hg using fun y : c ↦ hcs y.property
  have := hcc.to_subtype
  refine ⟨range g, countable_range g, ?_, fun x y hxy ε hε ↦ ?_⟩
  · rintro _ ⟨y, rfl⟩
    exact (hg y).1
  · obtain ⟨z, hz, h1⟩ := Metric.mem_closure_iff.1
      (hcd (mem_image_of_mem f (show (x, y) ∈ {p : X × X | φ p.1 = φ p.2} from hxy))) ε hε
    refine ⟨g ⟨z, hz⟩, mem_range_self _, fun t ht ↦ ?_⟩
    rw [dist_comm, show z = f (g ⟨z, hz⟩) from (hg ⟨z, hz⟩).2.symm, Prod.dist_eq, max_lt_iff] at h1
    have h2 := (dist_pi_lt_iff hε).1 h1.1 ⟨t, ht⟩
    have h3 := (dist_pi_lt_iff hε).1 h1.2 ⟨t, ht⟩
    rw [Real.dist_eq] at h2 h3
    exact ⟨h2, h3⟩

/-- The pairs attached to a finite set of functions. -/
noncomputable def pairs (E : Finset 𝒮.T) : Set (X × X) :=
  (𝒮.exists_countable_dense_pairs φ E).choose

/-- The combined operation. -/
noncomputable def fibreOp (P : Finset X) : Set X :=
  𝒮.op P ∪ ⋃ E ∈ {E : Finset 𝒮.T | (E : Set 𝒮.T) ⊆ {t | 𝒮.supp t ⊆ P}},
    (Prod.fst '' 𝒮.pairs φ E ∪ Prod.snd '' 𝒮.pairs φ E)

theorem countable_fibreOp (P : Finset X) : (𝒮.fibreOp φ P).Countable := by
  refine (𝒮.countable_op P).union (Countable.biUnion ?_ fun E _ ↦ ?_)
  · refine ((Set.countable_ofPred_finite_subset (𝒮.countable P)).preimage_of_injOn
      (f := fun E : Finset 𝒮.T ↦ (E : Set 𝒮.T)) Finset.coe_injective.injOn).mono fun E hE ↦ ?_
    exact ⟨E.finite_toSet, hE⟩
  · have h := (𝒮.exists_countable_dense_pairs φ E).choose_spec.1
    exact (h.image _).union (h.image _)

/-- The sets closed under the combined operation. -/
def FibreClosed (A : Set X) : Prop := ClosingOff.Closed (𝒮.fibreOp φ) A

variable {𝒮 φ}

theorem FibreClosed.closed {A : Set X} (hA : 𝒮.FibreClosed φ A) : 𝒮.Closed A := fun P hP ↦
  subset_union_left.trans (hA P hP)

/-- An uncountable set closed under the combined operation is the union of a chain of such sets. -/
theorem FibreClosed.exists_chain {A : Set X} (hA : 𝒮.FibreClosed φ A) (hu : ℵ₀ < #A) :
    ∃ C : 𝒮.Chain A, 𝒮.FibreClosed φ C.Z ∧ (∀ β, 𝒮.FibreClosed φ (C.L β)) ∧
      ∀ β, 𝒮.FibreClosed φ (C.R β) := by
  let H : Set X → Set X := ClosingOff.hull (𝒮.fibreOp φ)
  have hcl (S : Set X) : 𝒮.FibreClosed φ (H S) := ClosingOff.closed_hull S
  have hmk (S : Set X) : #(H S) ≤ max #S ℵ₀ := ClosingOff.mk_hull_le (𝒮.countable_fibreOp φ) S
  have hmono {S S' : Set X} (h : S ⊆ S') : H S ⊆ H S' := ClosingOff.hull_mono h
  have hsub {S B : Set X} (hB : 𝒮.FibreClosed φ B) (h : S ⊆ B) : H S ⊆ B :=
    ClosingOff.hull_subset hB h
  have hself (S : Set X) : S ⊆ H S := ClosingOff.subset_hull S
  let I := (#A).ord.ToType
  obtain ⟨e⟩ : Nonempty (I ≃ A) := Cardinal.eq.1 (by simp [I])
  let v : I → X := fun i ↦ e i
  have hvA (s : Set I) : v '' s ⊆ A := by
    rintro _ ⟨i, -, rfl⟩
    exact (e i).property
  have hsmall (s : Set I) (hs : #s < #A) : #(H (v '' s)) < #A :=
    (hmk _).trans_lt (max_lt (mk_image_le.trans_lt hs) hu)
  have hIic (i : I) : #(Iic i) < #A := by
    rw [← insert_Iio]
    refine (mk_insert_le).trans_lt (add_lt_of_lt hu.le ?_ (one_lt_aleph0.trans hu))
    simpa [I] using mk_Iio_lt i (by simp [I])
  have hU (s : Set I) (P : Finset X) (hP : (P : Set X) ⊆ H (v '' s)) :
      (P : Set X) ⊆ H ∅ ∨ ∃ β ∈ s, (P : Set X) ⊆ H (v '' Iic β) := by
    rcases s.eq_empty_or_nonempty with rfl | hs
    · left
      simpa using hP
    right
    have : Nonempty s := hs.to_subtype
    have hmono' : Monotone fun β : s ↦ H (v '' Iic (β : I)) := fun β γ h ↦
      hmono (image_mono (Iic_subset_Iic.2 h))
    have hcl' := ClosingOff.closed_iUnion (fun β : s ↦ hcl (v '' Iic (β : I))) hmono'.directed_le
    have hsub' : H (v '' s) ⊆ ⋃ β : s, H (v '' Iic (β : I)) := by
      refine hsub hcl' ?_
      rintro _ ⟨i, hi, rfl⟩
      exact mem_iUnion.2 ⟨⟨i, hi⟩, hself _ (mem_image_of_mem v (mem_Iic.2 le_rfl))⟩
    obtain ⟨β, hβ⟩ := hmono'.directed_le.exists_mem_subset_of_finset_subset_biUnion
      (hP.trans hsub')
    exact ⟨β, β.property, hβ⟩
  have hAu : A ⊆ H (v '' univ) := by
    refine Subset.trans (fun a ha ↦ ?_) (hself _)
    exact ⟨e.symm ⟨a, ha⟩, mem_univ _, by simp [v]⟩
  exact ⟨{
    I := I
    Z := H ∅
    L := fun β ↦ H (v '' Iio β)
    R := fun β ↦ H (v '' Iic β)
    countable_Z := by
      rw [← le_aleph0_iff_set_countable]
      simpa using hmk ∅
    closed_Z := (hcl _).closed
    closed_L := fun _ ↦ (hcl _).closed
    closed_R := fun _ ↦ (hcl _).closed
    Z_subset_L := fun _ ↦ hmono (empty_subset _)
    L_subset_R := fun _ ↦ hmono (image_mono Iio_subset_Iic_self)
    R_subset_L := fun h ↦ hmono (image_mono fun _ hx ↦ (mem_Iic.1 hx).trans_lt h)
    R_subset := fun _ ↦ hsub hA (hvA _)
    Z_subset := hsub hA (empty_subset _)
    subset_L := fun α P hP ↦ hU _ P hP
    subset_A := fun P hP ↦ by simpa using hU univ P (hP.trans hAu)
    mk_R_lt := fun β ↦ hsmall _ (hIic β) }, hcl _, fun _ ↦ hcl _, fun _ ↦ hcl _⟩

variable [CompactSpace X] [TopologicalSpace Y] [T2Space Y]

/-- Limits of points of the closure of `A` whose values approach the values at `x` are equal to the
image of `x` under the retraction. -/
theorem ret_eq_of_tendsto {A : Set X} (hA : 𝒮.Closed A) {ι : Type} {𝒲 : Ultrafilter ι} {d : ι → X}
    {x y : X} (hd : Tendsto d 𝒲 (𝓝 y)) (hdA : ∀ᶠ i in 𝒲, d i ∈ closure A)
    (hfn : ∀ t, (𝒮.supp t : Set X) ⊆ A → Tendsto (fun i ↦ 𝒮.fn t (d i)) 𝒲 (𝓝 (𝒮.fn t x))) :
    𝒮.ret A x = y :=
  ret_eq hA (isClosed_closure.mem_of_tendsto hd hdA) fun t ht ↦
    tendsto_nhds_unique (((𝒮.continuous_fn t).tendsto y).comp hd) (hfn t ht)

/-- The retraction for a set closed under the combined operation maps fibres into fibres. -/
theorem FibreClosed.map_ret {A : Set X} (hA : 𝒮.FibreClosed φ A) (hφ : Continuous φ) {x y : X}
    (h : φ x = φ y) : φ (𝒮.ret A x) = φ (𝒮.ret A y) := by
  classical
  let J := Finset {t // (𝒮.supp t : Set X) ⊆ A} × ℕ
  have hex (j : J) : ∃ d : X × X, d.1 ∈ A ∧ d.2 ∈ A ∧ φ d.1 = φ d.2 ∧ ∀ t ∈ j.1,
      |𝒮.fn t d.1 - 𝒮.fn t x| < 1 / ((j.2 : ℝ) + 1) ∧
        |𝒮.fn t d.2 - 𝒮.fn t y| < 1 / ((j.2 : ℝ) + 1) := by
    let E : Finset 𝒮.T := j.1.map (Function.Embedding.subtype _)
    have hspec := (𝒮.exists_countable_dense_pairs φ E).choose_spec
    obtain ⟨d, hd, h1⟩ := hspec.2.2 x y h (1 / ((j.2 : ℝ) + 1)) (by positivity)
    have hP : ((E.biUnion 𝒮.supp : Finset X) : Set X) ⊆ A := by
      intro z hz
      obtain ⟨t, ht, hzt⟩ := Finset.mem_biUnion.1 hz
      obtain ⟨t', -, rfl⟩ := Finset.mem_map.1 ht
      exact t'.property hzt
    have hE : E ∈ {E' : Finset 𝒮.T | (E' : Set 𝒮.T) ⊆ {t | 𝒮.supp t ⊆ E.biUnion 𝒮.supp}} :=
      fun t ht ↦ Finset.subset_biUnion_of_mem 𝒮.supp ht
    refine ⟨d, hA _ hP (Or.inr (mem_iUnion₂.2 ⟨E, hE, Or.inl (mem_image_of_mem _ hd)⟩)),
      hA _ hP (Or.inr (mem_iUnion₂.2 ⟨E, hE, Or.inr (mem_image_of_mem _ hd)⟩)), hspec.2.1 d hd,
      fun t ht ↦ h1 t (Finset.mem_map.2 ⟨t, ht, rfl⟩)⟩
  choose d hdA hdA' hdφ hd using hex
  let 𝒲 : Ultrafilter J := Ultrafilter.of atTop
  have h𝒲 : (𝒲 : Filter J) ≤ atTop := Ultrafilter.of_le atTop
  have hlim (f : J → X) : ∃ z, Tendsto f 𝒲 (𝓝 z) := by
    obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (𝒲.map f) (by simp)
    exact ⟨z, hz⟩
  obtain ⟨a, ha⟩ := hlim fun j ↦ (d j).1
  obtain ⟨b, hb⟩ := hlim fun j ↦ (d j).2
  have hsmall (f : J → ℝ) (r : ℝ) (t : {t // (𝒮.supp t : Set X) ⊆ A})
      (hf : ∀ j : J, t ∈ j.1 → |f j - r| < 1 / ((j.2 : ℝ) + 1)) : Tendsto f 𝒲 (𝓝 r) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
    filter_upwards [h𝒲 (eventually_ge_atTop ({t}, m))] with j hj
    rw [Real.dist_eq]
    exact ((hf j (hj.1 (Finset.mem_singleton_self _))).trans_le
      (Nat.one_div_le_one_div hj.2)).trans hm
  rw [ret_eq_of_tendsto hA.closed ha (Eventually.of_forall fun j ↦ subset_closure (hdA j))
    fun t ht ↦ hsmall _ _ ⟨t, ht⟩ fun j hj ↦ (hd j _ hj).1,
    ret_eq_of_tendsto hA.closed hb (Eventually.of_forall fun j ↦ subset_closure (hdA' j))
    fun t ht ↦ hsmall _ _ ⟨t, ht⟩ fun j hj ↦ (hd j _ hj).2]
  exact tendsto_nhds_unique ((hφ.tendsto a).comp ha)
    (((hφ.tendsto b).comp hb).congr fun j ↦ (hdφ j).symm)

/-- If every finite subset of `A` is contained in a closed subset of `A` whose retraction maps `u`
and `v` into one fibre, then the retraction for `A` maps `u` and `v` into one fibre. -/
theorem map_ret_eq_of_directed {A : Set X} (hA : 𝒮.Closed A) (hφ : Continuous φ) {u v : X}
    (h : ∀ P : Finset X, (P : Set X) ⊆ A → ∃ B, 𝒮.Closed B ∧ (P : Set X) ⊆ B ∧ B ⊆ A ∧
      φ (𝒮.ret B u) = φ (𝒮.ret B v)) : φ (𝒮.ret A u) = φ (𝒮.ret A v) := by
  classical
  let J := Finset A
  let Q : J → Finset X := fun j ↦ j.map (Function.Embedding.subtype _)
  have hQ (j : J) : (Q j : Set X) ⊆ A := by
    intro x hx
    obtain ⟨y, -, rfl⟩ := Finset.mem_map.1 hx
    exact y.property
  choose B hB hQB hBA hBφ using fun j : J ↦ h (Q j) (hQ j)
  let 𝒲 : Ultrafilter J := Ultrafilter.of atTop
  have h𝒲 : (𝒲 : Filter J) ≤ atTop := Ultrafilter.of_le atTop
  have hlim (w : X) : Tendsto (fun j ↦ 𝒮.ret (B j) w) 𝒲 (𝓝 (𝒮.ret A w)) := by
    obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (𝒲.map fun j ↦ 𝒮.ret (B j) w) (by simp)
    have hz' : Tendsto (fun j ↦ 𝒮.ret (B j) w) 𝒲 (𝓝 z) := hz
    rw [ret_eq_of_tendsto hA hz' (Eventually.of_forall fun j ↦
      closure_mono (hBA j) (ret_mem (hB j) w)) fun t ht ↦ ?_]
    · exact hz'
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [h𝒲 (eventually_ge_atTop ((𝒮.supp t).subtype (· ∈ A)))] with j hj
      refine (fn_ret (hB j) (fun x hx ↦ hQB j ?_) w).symm
      exact Finset.mem_map.2 ⟨⟨x, ht hx⟩, hj (by simpa using hx), rfl⟩
  exact tendsto_nhds_unique ((hφ.tendsto _).comp (hlim u))
    (((hφ.tendsto _).comp (hlim v)).congr fun j ↦ (hBφ j).symm)

end System

end TopologyByExample.OpenProblems.Resolved.Retractions

end
