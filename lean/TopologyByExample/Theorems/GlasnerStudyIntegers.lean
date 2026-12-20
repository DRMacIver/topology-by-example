/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlasnerStudyMinimal

/-!
# Integer topologies and differences of syndetic sets

We use the integer formulation of Glasner's question and the return-time
argument discussed by V. Pestov in *Forty-plus annotated questions about
large topological groups*, Questions 1–3. Simultaneous rotation limits give
a direct proof at every Bohr centre. The Bohr topology is induced by all
homomorphisms from the integers to the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set TopologicalSpace Topology Katznelson Katznelson.Glasner

namespace TopologyByExample.GlasnerStudy

/-- Characters of the discrete integers. -/
abbrev IntegerCharacter := {f : ℤ → Circle // ∀ x y : ℤ, f (x + y) = f x * f y}

/-- The Bohr topology on the integers. -/
noncomputable abbrev integerBohr : TopologicalSpace ℤ :=
  ⨅ χ : IntegerCharacter, TopologicalSpace.induced χ.val inferInstance

private theorem angle (χ : IntegerCharacter) :
    ∃ a : Torus, ∀ n : ℤ, χ.val n = AddCircle.toCircle (n • a) := by
  obtain ⟨a, ha⟩ := (AddCircle.homeomorphCircle (T := 1) one_ne_zero).surjective (χ.val 1)
  rw [AddCircle.homeomorphCircle_apply] at ha
  refine ⟨a, fun n ↦ ?_⟩
  rw [AddCircle.toCircle_zsmul, ha]
  induction n using Int.induction_on with
  | zero => simpa using (mul_left_cancel (show χ.val 0 * χ.val 0 = χ.val 0 * 1 by
      rw [← χ.property, add_zero, mul_one]))
  | succ i ih => rw [χ.property, ih, zpow_add, zpow_one]
  | pred i ih =>
    apply mul_right_cancel (b := χ.val 1)
    rw [← χ.property, sub_add_cancel, ih, zpow_sub, zpow_one, inv_mul_cancel_right]

/-- Countably many simultaneous tests at each integer suffice for Bohr density. -/
theorem bohr_dense_of_limits {A : Set ℤ}
    (h : ∀ (α : ℕ → Torus) (m : ℤ), ∃ v : ℕ → ℤ, (∀ᶠ k in atTop, v k ∈ A) ∧
      ∀ j, Tendsto (fun k ↦ v k • α j) atTop (𝓝 (m • α j))) :
    @Dense ℤ integerBohr A := by
  let : TopologicalSpace ℤ := integerBohr
  intro m
  apply mem_closure_iff_nhds.mpr
  intro U hU
  rw [integerBohr, nhds_iInf] at hU
  obtain ⟨I, hI, V, hv, rfl⟩ := Filter.mem_iInf.mp hU
  have : Finite I := hI
  choose a ha using fun i : I ↦ angle i.val
  obtain ⟨α, hα⟩ := countable_iff_exists_subset_range.mp (countable_range a)
  obtain ⟨v, hA, ht⟩ := h α m
  have hev (i : I) : ∀ᶠ k in atTop, v k ∈ V i := by
    obtain ⟨j, hj⟩ := hα (mem_range_self i)
    have hc : Tendsto (fun k ↦ i.val.val (v k)) atTop (𝓝 (i.val.val m)) := by
      simp_rw [ha, ← hj]
      exact (AddCircle.continuous_toCircle.tendsto _).comp (ht j)
    obtain ⟨W, hW, hw⟩ := (mem_nhds_induced _ _ _).mp (hv i)
    exact (hc.eventually hW).mono fun _ hk ↦ hw hk
  obtain ⟨k, hk, hmem⟩ := (hA.and (eventually_all.mpr hev)).exists
  exact ⟨v k, mem_iInter.mpr hmem, hk⟩

/-- Pulling back along an infinite cyclic subgroup with simultaneous rotation
limits gives a metrizable group topology without nontrivial characters. -/
theorem integer_topology {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [MetrizableSpace G] {t : G}
    (hs : Simultaneous t) (hi : Function.Injective (fun n : ℤ ↦ t ^ n)) :
    ∃ τ : TopologicalSpace ℤ, @IsTopologicalAddGroup ℤ τ _ ∧ @MetrizableSpace ℤ τ ∧
      @IsEmbedding ℤ G τ _ (fun n ↦ t ^ n) ∧
      ∀ χ : IntegerCharacter, @Continuous ℤ Circle τ _ χ.val → ∀ n, χ.val n = 1 := by
  let f (n : ℤ) := t ^ n
  let τ : TopologicalSpace ℤ := TopologicalSpace.induced f inferInstance
  have hf : IsEmbedding f := ⟨⟨rfl⟩, hi⟩
  refine ⟨τ, ?_, hf.metrizableSpace, hf, ?_⟩
  · refine { continuous_add := ?_, continuous_neg := ?_ }
    · apply hf.continuous_iff.mpr
      simp only [Function.comp_def, f, zpow_add]
      exact
        (hf.continuous.comp continuous_fst).mul (hf.continuous.comp continuous_snd)
    · apply hf.continuous_iff.mpr
      simp only [Function.comp_def, f, zpow_neg]
      exact hf.continuous.inv
  intro χ hc n
  obtain ⟨a, ha⟩ := angle χ
  obtain ⟨u, hu, ht⟩ := hs (fun _ ↦ a)
  have h : Tendsto u atTop (𝓝 1) := hf.tendsto_nhds_iff.mpr (by
    change Tendsto (fun k ↦ t ^ u k) atTop (𝓝 (t ^ (1 : ℤ)))
    rwa [zpow_one])
  have he : χ.val 1 = 1 := by
    apply tendsto_nhds_unique ((hc.tendsto _).comp h)
    simp_rw [Function.comp_def, ha]
    simpa [Function.comp_def] using (AddCircle.continuous_toCircle.tendsto _).comp (ht 0)
  rw [ha, AddCircle.toCircle_zsmul, ← one_smul ℤ a, ← ha, he, one_zpow]

/-- Syndetic means that finitely many translates cover all the integers. -/
@[expose] def Syndetic (A : Set ℤ) : Prop :=
  ∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ A

/-- Differences of elements of a set of integers. -/
@[expose] def differences (A : Set ℤ) : Set ℤ :=
  {d : ℤ | ∃ a ∈ A, ∃ b ∈ A, d = a - b}

/-- In a minimal system with simultaneous rotation limits, each moved point
supplies a syndetic return set with Bohr-dense complement of its differences. -/
theorem syndetic_returns {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (T : Katznelson.System X) (hm : T.Minimal) (hs : Simultaneous (T.homeo 1))
    (x : X) (hx : T 1 x ≠ x) :
    ∃ A : Set ℤ, Syndetic A ∧ @Dense ℤ integerBohr (differences A)ᶜ ∧
      ∀ (α : ℕ → Torus) (m : ℤ), ∃ v : ℕ → ℤ, (∀ᶠ k in atTop, v k ∉ differences A) ∧
        ∀ j, Tendsto (fun k ↦ v k • α j) atTop (𝓝 (m • α j)) := by
  obtain ⟨V, W, hv, hw, hvx, hwx, hd⟩ := t2_separation hx
  obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
    (inter_mem (hw.mem_nhds hwx) ((T.cont 1).continuousAt.preimage_mem_nhds (hv.mem_nhds hvx)))
  let A := {n : ℤ | T n x ∈ interior K}
  have hA : Syndetic A := by
    obtain ⟨F, hF⟩ := Katznelson.System.finite_cover hm isOpen_interior
      ⟨x, mem_interior_iff_mem_nhds.mpr hk⟩
    refine ⟨F.image Neg.neg, fun n ↦ ?_⟩
    obtain ⟨j, hj, h⟩ := hF (T n x)
    exact ⟨-j, Finset.mem_image_of_mem _ hj, by
      change T (n - -j) x ∈ interior K
      rwa [sub_neg_eq_add, add_comm, T.add]⟩
  suffices H : ∀ (α : ℕ → Torus) (m : ℤ), ∃ v : ℕ → ℤ,
      (∀ᶠ k in atTop, v k ∉ differences A) ∧
        ∀ j, Tendsto (fun k ↦ v k • α j) atTop (𝓝 (m • α j)) from
    ⟨A, hA, bohr_dense_of_limits H, H⟩
  intro α m
  obtain ⟨v, hv', ha⟩ := hs.translate α m 1
  simp_rw [powers] at hv'
  have ht := (graph_emb.toIsInducing.tendsto_nhds_iff.mp hv').fst_nhds
  refine ⟨v, ?_, ha⟩
  filter_upwards [ContinuousMap.tendsto_nhds_compactOpen.mp ht K hc.isCompact V hv
    (fun _ hy ↦ (hsub hy).2)] with k he
  rintro ⟨a, ha', b, hb, hab⟩
  have h : T (v k) (T b x) ∈ V := he (interior_subset (show T b x ∈ interior K from hb))
  rw [← T.add, hab, sub_add_cancel] at h
  exact Set.disjoint_left.mp hd h (hsub (interior_subset ha')).1

end TopologyByExample.GlasnerStudy
