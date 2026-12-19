/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTwinExtension
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.LeafBundle003

/-!
# A shrinking bouquet of spheres of increasing dimensions

Use the subspace of a product in which at most one coordinate differs
from its pole. A map from a finite-dimensional compactum which lands
close to the poles in the first few coordinates contracts relative to
the inverse image of the common point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval
namespace TopologyByExample.IndependentProjection.Twin

open CWComplexes CWManifolds

/-- The spheres start in dimension two. -/
abbrev S (n : ℕ) := EuclSphere (n + 2)

/-- Mark one pole of each sphere. -/
def b (n : ℕ) : S n := (euclSphere_pathConnected (n + 1)).nonempty.some

/-- The compact bouquet. -/
def E := {x : ∀ n, S n // ∀ i j, x i ≠ b i → x j ≠ b j → i = j}

instance : TopologicalSpace E := inferInstanceAs (TopologicalSpace (Subtype _))

instance : T2Space E := inferInstanceAs (T2Space (Subtype _))

instance : SecondCountableTopology E := by
  have : ∀ n, SecondCountableTopology (S n) := by
    intro n
    have := euclSphere_cwComplexSpace (n + 2) (by omega)
    have := cw_compact_separable (X := S n)
    exact UniformSpace.secondCountable_of_separable _
  exact IsEmbedding.subtypeVal.isInducing.secondCountableTopology

instance : CompactSpace E := by
  have h : IsClosed {x : ∀ n, S n | ∀ i j, x i ≠ b i → x j ≠ b j → i = j} := by
    simp only [ofPred_forall]
    refine isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ ?_
    by_cases hij : i = j
    · simp [hij]
    · convert (isClosed_eq (continuous_apply i) (continuous_const (y := b i))).union
        (isClosed_eq (continuous_apply j) (continuous_const (y := b j))) using 1
      ext x
      simp [hij, imp_iff_not_or]
  exact isCompact_iff_compactSpace.mp h.isCompact

/-- The marked point of the bouquet. -/
def o : E := ⟨b, fun _ _ h ↦ (h rfl).elim⟩

/-- Inclusion of one sphere. -/
def arm (n : ℕ) (z : S n) : E := by
  refine ⟨Function.update b n z, ?_⟩
  intro i j hi hj
  have hin : i = n := by_contra fun h ↦ hi (Function.update_of_ne h _ _)
  have hjn : j = n := by_contra fun h ↦ hj (Function.update_of_ne h _ _)
  exact hin.trans hjn.symm

theorem arm_self (n : ℕ) (z : S n) : (arm n z).val n = z := Function.update_self _ _ _

theorem arm_other {n m : ℕ} (h : m ≠ n) (z : S n) : (arm n z).val m = b m :=
  Function.update_of_ne h _ _

theorem arm_b (n : ℕ) : arm n (b n) = o := Subtype.ext (Function.update_eq_self _ _)

theorem eq_arm (x : E) {n : ℕ} (h : x.val n ≠ b n) : arm n (x.val n) = x := by
  apply Subtype.ext
  funext i
  by_cases hi : i = n
  · subst i
    exact arm_self _ _
  · rw [arm_other hi]
    exact (by_contra fun he ↦ hi (x.prop i n (Ne.symm he) h))

theorem exists_coord {x : E} (h : x ≠ o) : ∃ n, x.val n ≠ b n := by
  by_contra! h'
  exact h (Subtype.ext (funext h'))

theorem continuous_coord (n : ℕ) : Continuous (fun x : E ↦ x.val n) :=
  (continuous_apply n).comp continuous_subtypeVal

theorem continuous_arm (n : ℕ) : Continuous (arm n) := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  by_cases h : i = n
  · subst i
    simp only [Function.update_self]
    exact continuous_id
  · simp only [Function.update_of_ne h]
    exact continuous_const

theorem eventual_arm {U : Set E} (hu : U ∈ 𝓝 o) :
    ∀ᶠ n in cofinite, ∀ z, arm n z ∈ U := by
  have hi : IsInducing (fun x : E ↦ x.val) := IsEmbedding.subtypeVal.isInducing
  rw [hi.nhds_eq_comap, mem_comap] at hu
  obtain ⟨W, hw, hwu⟩ := hu
  rw [nhds_pi] at hw
  obtain ⟨J, hj, V, hv, hV⟩ := Filter.mem_pi.mp hw
  filter_upwards [hj.compl_mem_cofinite] with n hn
  intro z
  apply hwu
  apply hV
  intro m hm
  change (arm n z).val m ∈ V m
  rw [arm_other (show m ≠ n from fun e ↦ hn (e ▸ hm))]
  exact mem_of_mem_nhds (hv m)

private theorem open_of_traces {U : Set E} (hu : ∀ n, IsOpen (arm n ⁻¹' U))
    (ho : o ∈ U → ∀ᶠ n in cofinite, ∀ z, arm n z ∈ U) : IsOpen U := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  by_cases he : x = o
  · subst x
    let J := {n | ¬ ∀ z, arm n z ∈ U}
    have hj : J.Finite := ho hx
    have hg (n : ℕ) : {y : E | arm n (y.val n) ∈ U} ∈ 𝓝 o := by
      apply ((hu n).preimage (continuous_coord n)).mem_nhds
      simpa only [mem_preimage, show o.val n = b n from rfl, arm_b] using hx
    refine mem_of_superset ((biInter_mem hj).mpr (fun n _ ↦ hg n)) ?_
    intro y hy
    by_cases e : y = o
    · exact e.symm ▸ hx
    obtain ⟨i, hi⟩ := exists_coord e
    rw [← eq_arm y hi]
    by_cases h : i ∈ J
    · exact mem_iInter₂.mp hy i h
    · exact not_not.mp h _
  · obtain ⟨n, hn⟩ := exists_coord he
    have hv := (isOpen_ne_fun (continuous_coord n) (continuous_const (y := b n))).mem_nhds hn
    have hw := ((hu n).preimage (continuous_coord n)).mem_nhds
      (show arm n (x.val n) ∈ U by rwa [eq_arm x hn])
    exact mem_of_superset (inter_mem hv hw)
      fun y hy ↦ (eq_arm y hy.1) ▸ (show arm n (y.val n) ∈ U from hy.2)

instance : LocallyPathConnectedSpace E := by
  rw [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
  intro x U hu
  apply open_of_traces
  · intro n
    have := euclSphere_cwComplexSpace (n + 2) (by omega)
    have := cw_locallyPathConnected (X := S n)
    refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
    have hh : JoinedIn U x (arm n z) := hz
    exact mem_of_superset (pathComponentIn_mem_nhds
      ((hu.preimage (continuous_arm n)).mem_nhds hh.target_mem))
      fun _ h ↦ hh.trans ((JoinedIn.map h (continuous_arm n).continuousOn).mono
        (image_preimage_subset _ _))
  · intro hx
    have hh : JoinedIn U x o := hx
    filter_upwards [eventual_arm (hu.mem_nhds hh.target_mem)] with n hn
    intro z
    have := euclSphere_pathConnected (n + 1)
    obtain ⟨p⟩ := PathConnectedSpace.joined (b n) z
    refine hh.trans ?_
    rw [← arm_b n]
    exact ⟨p.map (continuous_arm n), fun t ↦ hn (p t)⟩

instance : CountableDimensionalSpace E := by
  apply CountableDimensionalSpace.of_cover (fun n ↦ range (arm n))
  · intro x _
    by_cases he : x = o
    · exact mem_iUnion.mpr ⟨0, b 0, (arm_b 0).trans he.symm⟩
    obtain ⟨n, hn⟩ := exists_coord he
    exact mem_iUnion.mpr ⟨n, _, eq_arm _ hn⟩
  · intro n
    have := euclSphere_cwComplexSpace (n + 2) (by omega)
    have h := (continuous_arm n).isClosedEmbedding
      (show Function.LeftInverse (fun x : E ↦ x.val n) (arm n) from arm_self n).injective
    exact (Homeomorph.countableDimensionalSpace_iff h.isEmbedding.toHomeomorph).mp
      CWComplexes.countableDimensional

/-- A closed neighbourhood that only constrains finitely many coordinates. -/
def cap (d : ℕ) : Set E :=
  {x | ∀ n < d, ‖(x.val n).val - (b n).val‖ ≤ 1 / 2}

theorem closed_cap (d : ℕ) : IsClosed (cap d) := by
  unfold cap
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    isClosed_le (((continuous_coord n).subtypeVal.sub continuous_const).norm) continuous_const

theorem cap_mem (d : ℕ) : cap d ∈ 𝓝 o := by
  have h (n : ℕ) : {x : E | ‖(x.val n).val - (b n).val‖ ≤ 1 / 2} ∈ 𝓝 o := by
    have ho := isOpen_lt (((continuous_coord n).subtypeVal.sub
      (continuous_const (y := (b n).val))).norm) (continuous_const (y := (1 / 2 : ℝ)))
    exact mem_of_superset (ho.mem_nhds
      (show ‖(b n).val - (b n).val‖ < 1 / 2 by norm_num)) fun _ he ↦ le_of_lt he
  exact mem_of_superset ((biInter_mem (finite_Iio d)).mpr (fun n _ ↦ h n))
    fun _ he n hn ↦ mem_iInter₂.mp he n hn

/-- The coordinate contractions fit together since none of them changes a pole. -/
theorem contract_cap {X : Type} [TopologicalSpace X] [NormalSpace (I × X)] {d : ℕ}
    (hd : CoveringDimLe (I × X) d) (f : C(X, E)) (hf : ∀ x, f x ∈ cap d) :
    ∃ H : C(I × X, E), (∀ x, H (0, x) = f x) ∧ (∀ x, H (1, x) = o) ∧
      ∀ t x, f x = o → H (t, x) = o := by
  let p (n : ℕ) : C(X, S n) :=
    ⟨fun x ↦ (f x).val n, (continuous_coord n).comp f.continuous⟩
  have hn (n : ℕ) : CoveringDimLe (I × X) (n + 2) ∨
      ∀ x, ‖(p n x).val - (b n).val‖ ≤ 1 / 2 := by
    by_cases h : n < d
    · exact Or.inr fun x ↦ hf x n h
    · exact Or.inl (hd.mono (by omega))
  choose H h0 h1 hb using fun n ↦ to_pole (p n) (b n) (hn n)
  have h (a : I × X) (i : ℕ) (hi : H i a ≠ b i) : (f a.2).val i ≠ b i :=
    fun he ↦ hi (hb i a.1 a.2 he)
  refine ⟨⟨fun a ↦ ⟨fun i ↦ H i a, fun i j hi hj ↦
    (f a.2).prop i j (h a i hi) (h a j hj)⟩,
    (continuous_pi (fun n ↦ (H n).continuous)).subtype_mk _⟩,
    fun x ↦ Subtype.ext (funext fun n ↦ h0 n x),
    fun x ↦ Subtype.ext (funext fun n ↦ h1 n x),
    fun t x he ↦ Subtype.ext (funext fun n ↦ hb n t x ?_)⟩
  exact congrArg (fun e : E ↦ e.val _) he

end TopologyByExample.IndependentProjection.Twin
