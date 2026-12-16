/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCubeQuotient.Properties
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
import TopologyByExample.Spaces.PuncturedRigidSquareSum
import TopologyByExample.Theorems.HajnalFreeSet
import TopologyByExample.Theorems.TriageBatch10Theorems

/-!
# Removing the origin from the rigid interval quotient

The origin has a singleton fiber. Removing its image leaves a rigid, locally compact,
arc-connected, locally arc-connected space. The images of the unit vectors in the free
coordinates form a closed discrete subspace. Each row has countably many distinguished unit
vectors, and a choice of basic neighborhoods of all of them uses only countably many other rows.
Hajnal's free-set lemma chooses one row per level so that the chosen neighborhoods impose
compatible requirements; this shows that the puncture is neither normal nor countably
metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Topology Set Function Filter TopologicalSpace Cardinal

namespace TopologyByExample.RigidCubeQuotient.Puncture

open RigidCellLabels CompactHausdorff

/-- The point removed from the quotient. -/
def origin : RigidCubeQuotient.Continuum := endpoints.proj (fun _ ↦ 0)

/-- The open complement of the image of the origin. -/
abbrev X := ↥({origin}ᶜ : Set RigidCubeQuotient.Continuum)

/-- The puncture is an open subspace of a compact Hausdorff space. -/
theorem locallyCompactSpace : LocallyCompactSpace X :=
  isClosed_singleton.isOpen_compl.locallyCompactSpace

/-- Every homeomorphism of the puncture extends to the compact quotient. -/
theorem rigidSpace : RigidSpace X := by
  have : RigidSpace RigidCubeQuotient.Continuum := Continuum.rigid
  exact ⟨fun h ↦ Homeomorph.ext fun x ↦
    Subtype.ext ((RigidSpace.puncture_homeomorph h).2 x)⟩

/-- Raising all coordinates to a common lower bound joins any nonzero vector to the top
of the cube through nonzero vectors. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace X := by
  suffices PathConnectedSpace X from injectivelyPathConnectedSpace_of_t2_pathPreconnected
  apply isPathConnected_iff_pathConnectedSpace.mp
  have ht : endpoints.proj (fun _ ↦ 1) ≠ origin := by
    intro h
    exact one_ne_zero (congrFun (endpoints.zero_fiber _ h) (.inl (a₀, 0)))
  refine ⟨_, ht, ?_⟩
  rintro y hy
  obtain ⟨x, rfl⟩ := endpoints.surjective_proj y
  let f (t : unitInterval) (i : Coord) := max (x i) t
  have hc : Continuous f := continuous_pi fun _ ↦ continuous_const.max continuous_id
  have h0 : f 0 = x := funext fun _ ↦ max_eq_left (unitInterval.nonneg _)
  have h1 : f 1 = fun _ ↦ 1 := funext fun _ ↦ max_eq_right (unitInterval.le_one _)
  apply JoinedIn.symm
  refine ⟨⟨⟨endpoints.proj ∘ f, endpoints.continuous_proj.comp hc⟩,
    congrArg endpoints.proj h0, congrArg endpoints.proj h1⟩, ?_⟩
  intro t he
  have hzero := endpoints.zero_fiber (f t) he
  apply hy
  apply congrArg endpoints.proj
  funext i
  exact le_antisymm ((le_max_left _ _).trans_eq (congrFun hzero i)) (unitInterval.nonneg _)

/-- Local injective path connectedness survives the puncture. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace X := by
  have : LocallyPathConnectedSpace RigidCubeQuotient.Continuum := Continuum.locallyPathConnected
  have : LocallyPathConnectedSpace X := isClosed_singleton.isOpen_compl.locallyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- Removing a point still leaves a copy of the Stone–Čech compactification of the naturals. -/
theorem containsBetaNat : ContainsBetaNat X := by
  have : DyadicSpace RigidCubeQuotient.Continuum := Continuum.dyadic
  let e : OnePoint X ≃ₜ RigidCubeQuotient.Continuum :=
    OnePoint.equivOfIsEmbeddingOfRangeEq origin Subtype.val IsEmbedding.subtypeVal Subtype.range_val
  exact onePoint_containsBetaNat_reflects ((Homeomorph.containsBetaNat_iff e).mpr
    (dyadic_not_weightAtMostContinuum_containsBetaNat Continuum.not_weightAtMostContinuum))

/-- A countable dense subset of the puncture would give one in the full space. -/
theorem not_separableSpace : ¬SeparableSpace X := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have : SeparableSpace RigidCubeQuotient.Continuum := by
    refine ⟨insert origin (Subtype.val '' D), (hc.image _).insert _, fun x ↦ ?_⟩
    by_cases he : x = origin
    · exact subset_closure (mem_insert_iff.mpr (.inl he))
    have hm := image_closure_subset_closure_image continuous_subtypeVal
      (mem_image_of_mem Subtype.val (hd (⟨x, he⟩ : X)))
    exact closure_mono (subset_insert _ _) hm
  exact Continuum.not_weightAtMostContinuum separable_regular_weightAtMostContinuum

open Classical in
/-- The unit vector on a marked row. -/
def spike (s : CellIndex × ℕ) : Coord → unitInterval :=
  fun i ↦ if i = .inl s then 1 else 0

/-- Project a unit vector into the puncture. -/
def point (s : CellIndex × ℕ) : X :=
  ⟨endpoints.proj (spike s), fun h ↦ one_ne_zero (α := unitInterval)
    ((show (1 : unitInterval) = spike s (.inl s) by simp [spike]).trans
      (congrFun (endpoints.zero_fiber _ h) (.inl s)))⟩

/-- Unit vectors lie in distinct classes. -/
theorem point_injective : Injective point := by
  intro s t h
  have e := endpoints.row (x := spike s) (y := spike t) (congrArg Subtype.val h) s.1 s.2
  by_contra hn
  simp [spike, hn] at e

/-- Adding the origin closes any set of unit vectors in the cube. -/
private theorem closed_spikes (S : Set (CellIndex × ℕ)) :
    IsClosed (insert (fun _ ↦ 0) (spike '' S)) := by
  apply isClosed_iff_frequently.mpr
  intro x hx
  by_cases he : x = fun _ ↦ 0
  · exact .inl he
  obtain ⟨i, hi⟩ := Function.ne_iff.mp he
  have hn : ∀ᶠ y : Coord → unitInterval in 𝓝 x, y i ≠ 0 :=
    (isOpen_ne_fun (continuous_apply i) continuous_const).mem_nhds hi
  have hz {y : Coord → unitInterval} (hy : y ∈ insert (fun _ ↦ 0) (spike '' S))
      (hyi : y i ≠ 0) : ∃ s ∈ S, y = spike s ∧ i = .inl s := by
    rcases hy with rfl | ⟨s, hs, rfl⟩
    · exact (hyi rfl).elim
    exact ⟨s, hs, rfl, by_contra fun h ↦ hyi (ite_eq_right h)⟩
  obtain ⟨y, hy, hyi⟩ := (hx.and_eventually hn).exists
  obtain ⟨s, hs, -, his⟩ := hz hy hyi
  refine .inr ⟨s, hs, Eq.symm ?_⟩
  apply isClosed_iff_frequently.mp (isClosed_singleton (x := spike s))
  apply (hx.and_eventually hn).mono
  rintro y ⟨hy, hyi⟩
  obtain ⟨t, -, rfl, hit⟩ := hz hy hyi
  exact congrArg spike (Sum.inl.inj (hit.symm.trans his))

/-- Every subfamily of the projected unit vectors is closed in the puncture. -/
theorem closed_points (S : Set (CellIndex × ℕ)) : IsClosed (point '' S) := by
  have he : point '' S = (Subtype.val : X → RigidCubeQuotient.Continuum) ⁻¹'
      (endpoints.proj '' insert (fun _ ↦ 0) (spike '' S)) := by
    ext x
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact ⟨spike s, .inr ⟨s, hs, rfl⟩, rfl⟩
    · rintro ⟨y, rfl | ⟨s, hs, rfl⟩, e⟩
      · exact (x.property e.symm).elim
      exact ⟨s, hs, Subtype.ext e⟩
  rw [he]
  exact (endpoints.continuous_proj.isClosedMap _ (closed_spikes S)).preimage continuous_subtypeVal

/-- The closed discrete set of unit vectors witnesses failure of limit point compactness. -/
theorem not_limitPointCompact : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have : Nonempty CellIndex := ⟨a₀⟩
  obtain ⟨x, hx⟩ := h (range point) (infinite_range_of_injective point_injective)
  let S := {s | point s ≠ x}
  have hne : x ∉ point '' S := fun ⟨_, hn, he⟩ ↦ hn he
  obtain ⟨_, ⟨hn, ⟨s, rfl⟩⟩, he⟩ :=
    accPt_iff_nhds.mp hx _ ((closed_points S).isOpen_compl.mem_nhds hne)
  exact hn ⟨s, he, rfl⟩


/-- Choose a sequence of rows so no selected row occurs among the coordinates used at
another selected row. -/
private theorem free_rows (F : CellIndex → ℕ → Finset Coord) :
    ∃ r : ℕ → CellIndex, ∀ n m, n ≠ m → Sum.inl (r m, m) ∉ F (r n) n := by
  let labelOf : Coord → CellIndex := Sum.elim Prod.fst Sigma.fst
  let H (a : CellIndex) := ⋃ n, labelOf '' (F a n : Set Coord)
  have hc (a : CellIndex) : #(H a) ≤ ℵ₀ := mk_le_aleph0_iff.mpr
    (countable_iUnion fun n ↦ (F a n).countable_toSet.image labelOf).to_subtype
  obtain ⟨S, hS, hfree⟩ := Hajnal.regular_free_subset (I := ℝ) H ℵ₀ (Order.succ 𝔠)
    le_rfl (by rw [mk_real]; exact aleph0_lt_continuum)
    (by rw [mk_real]; exact Order.lt_succ _)
    (isRegular_succ aleph0_le_continuum) (Order.succ_le_of_lt continuum_lt_index) hc
  have : Infinite S := infinite_iff.mpr
    (aleph0_le_continuum.trans ((Order.lt_succ _).le.trans_eq hS.symm))
  let f := Infinite.natEmbedding S
  refine ⟨fun n ↦ (f n).val, fun n m hnm hm ↦ ?_⟩
  exact hfree (f n).property (f m).property
    (fun he ↦ hnm (f.injective (Subtype.ext he)))
    (mem_iUnion.mpr ⟨n, ⟨_, hm, rfl⟩⟩)

/-- If the nth open set contains the nth level, these open sets have a common point. -/
private theorem common_point (G : ℕ → Set X) (ho : ∀ n, IsOpen (G n))
    (hg : ∀ a n, point (a, n) ∈ G n) : ∃ x, ∀ n, x ∈ G n := by
  classical
  let U (n : ℕ) := endpoints.proj ⁻¹' (Subtype.val '' G n)
  have hu (n : ℕ) : IsOpen (U n) :=
    (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal _ (ho n)).preimage
      endpoints.continuous_proj
  have hbas (a : CellIndex) (n : ℕ) :
      ∃ F : Finset Coord, ∀ x : Coord → unitInterval,
        (∀ i ∈ F, x i = spike (a, n) i) → x ∈ U n := by
    obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp (hu n) (spike (a, n)) ⟨_, hg a n, rfl⟩
    exact ⟨F, fun x hx ↦ hsub fun i hi ↦ (hx i hi).symm ▸ (hv i hi).2⟩
  choose F hF using hbas
  obtain ⟨r, hr⟩ := free_rows F
  let x (i : Coord) : unitInterval := if ∃ m, i = .inl (r m, m) then 1 else 0
  have hx (n : ℕ) : x ∈ U n := by
    apply hF (r n) n
    intro i hi
    by_cases h : i = .inl (r n, n)
    · simp [x, spike, h]
    · have he : ¬∃ m, i = .inl (r m, m) := by
        rintro ⟨m, rfl⟩
        exact hr n m (fun e ↦ h (e ▸ rfl)) hi
      simp [x, he, spike, h]
  obtain ⟨z, _, hz⟩ := hx 0
  refine ⟨z, fun n ↦ ?_⟩
  obtain ⟨w, hw, he⟩ := hx n
  exact (show w = z from Subtype.ext (he.trans hz.symm)) ▸ hw

/-- The zeroth level cannot be separated from the other levels. -/
theorem not_normalSpace : ¬NormalSpace X := by
  intro h
  let S := {s : CellIndex × ℕ | s.2 = 0}
  have hd : Disjoint (point '' S) (point '' Sᶜ) := by
    apply disjoint_left.mpr
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
    exact hb (point_injective he ▸ ha)
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ :=
    normal_separation (closed_points S) (closed_points Sᶜ) hd
  let G (n : ℕ) := if n = 0 then U else V
  have ho (n : ℕ) : IsOpen (G n) := by unfold G; split <;> assumption
  have hg (a : CellIndex) (n : ℕ) : point (a, n) ∈ G n := by
    unfold G
    split
    · exact hU (mem_image_of_mem point ‹n = 0›)
    · exact hV (mem_image_of_mem point ‹n ≠ 0›)
  obtain ⟨x, hx⟩ := common_point G ho hg
  exact disjoint_left.mp huv (show x ∈ U from hx 0) (show x ∈ V from hx 1)

/-- The tails of the levels form a decreasing sequence of closed sets with empty intersection
for which every choice of open supersets has nonempty intersection. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace X := by
  intro h
  let F (n : ℕ) := point '' {s : CellIndex × ℕ | n ≤ s.2}
  have hm : Antitone F := fun _ _ hnm ↦ image_mono fun _ hs ↦ hnm.trans hs
  have he : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨s, _, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨t, ht, hts⟩ := mem_iInter.mp hx (s.2 + 1)
    obtain rfl := point_injective hts
    exact Nat.not_succ_le_self _ ht
  obtain ⟨G, ho, hg, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace
    F (fun n ↦ closed_points _) hm he
  obtain ⟨x, hx⟩ := common_point G ho (fun a n ↦ hg n ⟨(a, n), le_refl n, rfl⟩)
  exact eq_empty_iff_forall_notMem.mp hG x (mem_iInter.mpr hx)

end TopologyByExample.RigidCubeQuotient.Puncture
