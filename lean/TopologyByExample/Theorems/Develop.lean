/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.WithTopology
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Spaces.SparseTwin027
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Theorems.SparseTwin053
import Mathlib.Tactic.TypeStar

/-!
# Developments and symmetric neighbourhood systems

Use a sequence of symmetric relations as the balls of a symmetric distance.
For a decreasing sequence the first failed relation, at index n, corresponds
to distance 1/(n+1). For neighbourhood bases one may first take successive
finite intersections. A development is recorded by choosing one cover
member at each point at each level, which can only shrink the stars.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
namespace TopologyByExample.Develop

/-- Neighbourhood bases coming from symmetric relations on a T₁ space. -/
class Semi (X : Type*) [TopologicalSpace X] : Prop where
  /-- Separation and a symmetric local base. -/
  out : T1Space X ∧ ∃ B : ℕ → X → Set X, (∀ n x y, y ∈ B n x → x ∈ B n y) ∧
    ∀ x, (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ B n x)

/-- Decreasing symmetric balls testing openness. -/
class Symmetrizable (X : Type*) [TopologicalSpace X] : Prop where
  /-- A symmetric system with intersection the diagonal. -/
  out : ∃ B : ℕ → X → Set X, (∀ n x, x ∈ B n x) ∧ (∀ n x y, y ∈ B n x → x ∈ B n y) ∧
    (∀ x, Antitone fun n ↦ B n x) ∧ (∀ x y, (∀ n, y ∈ B n x) → x = y) ∧
    ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B n x ⊆ U

/-- A development by open covers indexed by their chosen centres. -/
class Developable (X : Type*) [TopologicalSpace X] : Prop where
  /-- Each point has an assigned open set at each level and the stars refine neighbourhoods. -/
  out : ∃ V : ℕ → X → Set X, (∀ n x, IsOpen (V n x) ∧ x ∈ V n x) ∧
    ∀ x U, U ∈ 𝓝 x → ∃ n, ∀ y, x ∈ V n y → V n y ⊆ U

/-- A regular Hausdorff developable space. -/
class Moore (X : Type*) [TopologicalSpace X] : Prop where
  /-- The defining conditions. -/
  out : (RegularSpace X ∧ T2Space X) ∧ Developable X

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Semimetrizability is hereditary. -/
theorem semi_embedding [Semi Y] {f : X → Y} (hf : IsEmbedding f) : Semi X := by
  obtain ⟨h, B, hs, hb⟩ := Semi.out (X := Y)
  refine ⟨hf.t1Space, fun n x ↦ f ⁻¹' B n (f x), fun n x y ↦ hs n (f x) (f y), ?_⟩
  intro x
  rw [hf.isInducing.nhds_eq_comap]
  exact (hb _).comap _

/-- Semimetrizability is invariant under homeomorphisms. -/
theorem semi_iff (e : X ≃ₜ Y) : Semi X ↔ Semi Y :=
  ⟨fun _ ↦ semi_embedding e.symm.isEmbedding, fun _ ↦ semi_embedding e.isEmbedding⟩

private theorem symm_map (e : X ≃ₜ Y) (h : Symmetrizable Y) : Symmetrizable X := by
  obtain ⟨B, hr, hs, ha, hd, ho⟩ := h.out
  refine ⟨fun n x ↦ e ⁻¹' B n (e x), fun n x ↦ hr n _, fun n x y ↦ hs n _ _,
    fun x _ _ h ↦ preimage_mono (ha _ h), fun x y h ↦ e.injective (hd _ _ h), ?_⟩
  intro U
  rw [← e.isOpen_image, ho]
  constructor
  · intro hu x hx
    obtain ⟨n, hn⟩ := hu _ (mem_image_of_mem e hx)
    exact ⟨n, fun _ hy ↦ (e.injective.mem_set_image).mp (hn hy)⟩
  · rintro hu _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := hu x hx
    refine ⟨n, ?_⟩
    intro y hy
    obtain ⟨z, rfl⟩ := e.surjective y
    exact mem_image_of_mem e (hn hy)

/-- Symmetrizability is invariant under homeomorphisms. -/
theorem symm_iff (e : X ≃ₜ Y) : Symmetrizable X ↔ Symmetrizable Y :=
  ⟨symm_map e.symm, symm_map e⟩

/-- Developability is hereditary. -/
theorem embedding [Developable Y] {f : X → Y} (hf : IsEmbedding f) : Developable X := by
  obtain ⟨V, ho, hb⟩ := Developable.out (X := Y)
  refine ⟨fun n x ↦ f ⁻¹' V n (f x), fun n x ↦
    ⟨(ho n _).1.preimage hf.continuous, (ho n _).2⟩, ?_⟩
  intro x U hu
  rw [hf.isInducing.nhds_eq_comap] at hu
  obtain ⟨W, hw, hwu⟩ := hu
  obtain ⟨n, hn⟩ := hb (f x) W hw
  exact ⟨n, fun y hy ↦ (preimage_mono (hn (f y) hy)).trans hwu⟩

/-- Developability is invariant under homeomorphisms. -/
theorem dev_iff (e : X ≃ₜ Y) : Developable X ↔ Developable Y :=
  ⟨fun _ ↦ embedding e.symm.isEmbedding, fun _ ↦ embedding e.isEmbedding⟩

/-- The Moore property is invariant under homeomorphisms. -/
theorem moore_iff (e : X ≃ₜ Y) : Moore X ↔ Moore Y := by
  exact ⟨fun h ↦ ⟨(PropertyCombinations.RegularHausdorff.invariant e).mp h.out.1,
    (dev_iff e).mp h.out.2⟩, fun h ↦ ⟨(PropertyCombinations.RegularHausdorff.invariant e).mpr
      h.out.1, (dev_iff e).mpr h.out.2⟩⟩

/-- The two defining conditions of Moore spaces. -/
theorem moore (h : RegularSpace X ∧ T2Space X) [Developable X] : Moore X :=
  ⟨h, inferInstance⟩

/-- A Moore space is regular Hausdorff. -/
theorem regular [h : Moore X] : RegularSpace X ∧ T2Space X := h.out.1

/-- A Moore space has a development. -/
theorem developable [h : Moore X] : Developable X := h.out.2

/-- Stars give a symmetric neighbourhood basis. -/
theorem stars [Developable X] : ∃ B : ℕ → X → Set X, (∀ n x y, y ∈ B n x → x ∈ B n y) ∧
    ∀ x, (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ B n x) := by
  obtain ⟨V, ho, hb⟩ := Developable.out (X := X)
  refine ⟨fun n x ↦ {z | ∃ y, x ∈ V n y ∧ z ∈ V n y}, ?_, ?_⟩
  · rintro n x z ⟨y, hx, hz⟩
    exact ⟨y, hz, hx⟩
  · intro x
    apply hasBasis_iff.mpr
    intro U
    constructor
    · intro hu
      obtain ⟨n, hn⟩ := hb x U hu
      exact ⟨n, trivial, fun _ ⟨y, hy, hz⟩ ↦ hn y hy hz⟩
    · rintro ⟨n, -, hn⟩
      exact mem_of_superset ((ho n x).1.mem_nhds (ho n x).2)
        fun _ hz ↦ hn ⟨x, (ho n x).2, hz⟩

/-- Every developable space is first countable. -/
theorem first [Developable X] : FirstCountableTopology X := by
  obtain ⟨_, _, hb⟩ := stars (X := X)
  exact ⟨fun x ↦ (hb x).isCountablyGenerated⟩

/-- Every T₁ developable space is semimetrizable. -/
theorem semi [Developable X] [T1Space X] : Semi X := ⟨inferInstance, stars⟩

/-- Semimetrizable spaces are first countable. -/
theorem semi_first [Semi X] : FirstCountableTopology X := by
  obtain ⟨_, _, _, hb⟩ := Semi.out (X := X)
  exact ⟨fun x ↦ (hb x).isCountablyGenerated⟩

/-- The usual distance formulation, without any triangle inequality. -/
def IsSymmetricDistance {Z : Type*} (d : Z → Z → ℝ) : Prop :=
  (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = d y x) ∧ (∀ x y, d x y = 0 ↔ x = y)

private theorem distance {Z : Type*} (B : ℕ → Z → Set Z) (hr : ∀ n x, x ∈ B n x)
    (hs : ∀ n x y, y ∈ B n x → x ∈ B n y)
    (ha : ∀ x, Antitone fun n ↦ B n x) (hd : ∀ x y, (∀ n, y ∈ B n x) → x = y) :
    ∃ d : Z → Z → ℝ, IsSymmetricDistance d ∧
      ∀ (n : ℕ) x y, d x y < 1 / (n + 1 : ℝ) ↔ y ∈ B n x := by
  classical
  have h (x y : Z) (hne : x ≠ y) : ∃ n, y ∉ B n x :=
    not_forall.mp (mt (hd x y) hne)
  let d (x y : Z) := if he : x = y then (0 : ℝ) else 1 / (Nat.find (h x y he) + 1 : ℝ)
  refine ⟨d, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro x y
    unfold d
    split <;> positivity
  · intro x y
    by_cases he : x = y
    · rw [he]
    have heq : Nat.find (h x y he) = Nat.find (h y x (Ne.symm he)) :=
      le_antisymm (Nat.find_min' _ (mt (hs _ _ _) (Nat.find_spec (h y x (Ne.symm he)))))
        (Nat.find_min' _ (mt (hs _ _ _) (Nat.find_spec (h x y he))))
    simp only [d, dite_eq_right he, dite_eq_right (Ne.symm he), heq]
  · intro x y
    by_cases he : x = y
    · simp only [one_div, he, ↓reduceDIte, d]
    · simp only [d, dite_eq_right he, iff_false_intro he]
      simp only [iff_false]
      positivity
  · intro n x y
    by_cases he : x = y
    · subst y
      simp only [d, dite_eq_left rfl, hr, iff_true]
      positivity
    unfold d
    rw [dite_eq_right he]
    constructor
    · intro ht
      by_contra hn
      exact ht.not_ge (one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast Nat.add_le_add_right (Nat.find_min' (h x y he) hn) 1))
    · intro hy
      have hk : n < Nat.find (h x y he) :=
        lt_of_not_ge fun hl ↦ Nat.find_spec (h x y he) (ha x hl hy)
      exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.add_lt_add_right hk 1)

omit [TopologicalSpace X] in
private theorem separated (d : X → X → ℝ) (h : IsSymmetricDistance d) (x y : X)
    (hd : ∀ n : ℕ, d x y < 1 / (n + 1 : ℝ)) : x = y := by
  apply (h.2.2 _ _).mp
  by_contra he
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt ((h.1 x y).lt_of_ne (Ne.symm he))
  exact hn.not_ge (hd n).le

/-- Equivalence with the symmetric distance test for openness. -/
theorem symmetrizable_distance : Symmetrizable X ↔ ∃ d : X → X → ℝ,
    IsSymmetricDistance d ∧ ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, {y | d x y < r} ⊆ U := by
  constructor
  · rintro ⟨B, hr, hs, ha, hd, ho⟩
    obtain ⟨d, h, he⟩ := distance B hr hs ha hd
    refine ⟨d, h, fun U ↦ ?_⟩
    rw [ho]
    constructor
    · intro hu x hx
      obtain ⟨n, hn⟩ := hu x hx
      exact ⟨1 / (n + 1 : ℝ), by positivity, fun y hy ↦ hn ((he n x y).mp hy)⟩
    · intro hu x hx
      obtain ⟨r, hr, hu⟩ := hu x hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact ⟨n, fun y hy ↦ hu (((he n x y).mpr hy).trans hn)⟩
  · rintro ⟨d, h, ho⟩
    refine ⟨fun n x ↦ {y | d x y < 1 / (n + 1 : ℝ)}, ?_, ?_, ?_, separated d h, ?_⟩
    · intro n x
      exact ((h.2.2 x x).mpr rfl).trans_lt (by positivity)
    · intro n x y hy
      exact (h.2.1 y x).trans_lt hy
    · intro x n m h y hy
      change d x y < 1 / (n + 1 : ℝ)
      change d x y < 1 / (m + 1 : ℝ) at hy
      exact lt_of_lt_of_le hy (one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast Nat.add_le_add_right h 1))
    · intro U
      rw [ho]
      constructor
      · intro hu x hx
        obtain ⟨r, hr, hu⟩ := hu x hx
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
        exact ⟨n, fun _ hy ↦ hu (lt_trans hy hn)⟩
      · intro hu x hx
        obtain ⟨n, hn⟩ := hu x hx
        exact ⟨1 / (n + 1 : ℝ), by positivity, hn⟩

/-- Equivalence with the symmetric distance formulation of semimetrizability. -/
theorem semi_distance : Semi X ↔ ∃ d : X → X → ℝ,
    IsSymmetricDistance d ∧ ∀ x, (𝓝 x).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦
      {y | d x y < r} := by
  constructor
  · rintro ⟨h, B, hs, hb⟩
    let R := fun n x ↦ {y | ∀ i ≤ n, y ∈ B i x}
    have hR (n : ℕ) (x : X) : R n x ∈ 𝓝 x := by
      refine mem_of_superset ((biInter_mem (finite_Iic n)).mpr
        (fun i _ ↦ (hb x).mem_of_mem (i := i) trivial)) ?_
      exact fun _ hy i hi ↦ mem_iInter₂.mp hy i hi
    have hd (x y) (hy : ∀ n, y ∈ R n x) : x = y := by
      by_contra hxy
      obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp (isOpen_compl_singleton.mem_nhds hxy)
      exact hn (hy n n le_rfl) rfl
    obtain ⟨d, hd, he⟩ := distance R (fun n x ↦ mem_of_mem_nhds (hR n x))
      (fun n x y hy i hi ↦ hs i _ _ (hy i hi))
      (fun x _ _ h _ hy i hi ↦ hy i (hi.trans h)) hd
    refine ⟨d, hd, fun x ↦ hasBasis_iff.mpr fun U ↦ ?_⟩
    constructor
    · intro hu
      obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp hu
      exact ⟨1 / (n + 1 : ℝ), by positivity, fun y hy ↦ hn ((he n x y).mp hy n le_rfl)⟩
    · rintro ⟨r, hr, hu⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact mem_of_superset (hR n x) fun y hy ↦ hu (((he n x y).mpr hy).trans hn)
  · rintro ⟨d, h, hb⟩
    refine ⟨?_, fun n x ↦ {y | d x y < 1 / (n + 1 : ℝ)},
      fun _ x y hy ↦ (h.2.1 y x).trans_lt hy, ?_⟩
    · constructor
      intro y
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro x hx
      exact (hb x).mem_iff.mpr ⟨d x y, (h.1 _ _).lt_of_ne
        (Ne.symm (mt (h.2.2 _ _).mp hx)), subset_compl_singleton_iff.mpr (lt_irrefl (d x y))⟩
    · intro x
      refine hasBasis_iff.mpr fun U ↦ ?_
      rw [(hb x).mem_iff]
      constructor
      · rintro ⟨r, hr, hu⟩
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
        exact ⟨n, trivial, fun _ hy ↦ hu (lt_trans hy hn)⟩
      · rintro ⟨n, -, hn⟩
        exact ⟨1 / (n + 1 : ℝ), by positivity, hn⟩


/-- A symmetric neighbourhood basis gives a symmetric test for openness. -/
theorem symm [Semi X] : Symmetrizable X := by
  obtain ⟨d, hd, hb⟩ := semi_distance.mp (inferInstance : Semi X)
  refine symmetrizable_distance.mpr ⟨d, hd, fun U ↦ ?_⟩
  simp only [isOpen_iff_mem_nhds, (hb _).mem_iff]

/-- Singletons are closed in a symmetrizable space. -/
theorem t1 [Symmetrizable X] : T1Space X := by
  obtain ⟨B, _, _, _, hd, ho⟩ := Symmetrizable.out (X := X)
  constructor
  intro y
  rw [← isOpen_compl_iff, ho]
  intro x hx
  obtain ⟨n, hn⟩ := not_forall.mp (mt (hd x y) hx)
  exact ⟨n, subset_compl_singleton_iff.mpr hn⟩

/-- Small pseudometric balls give a development. -/
theorem pseudometric [PseudoMetrizableSpace X] : Developable X := by
  let := pseudoMetrizableSpacePseudoMetric X
  refine ⟨fun n x ↦ Metric.ball x (1 / (n + 1 : ℝ)), fun n x ↦
    ⟨Metric.isOpen_ball, Metric.mem_ball_self (by positivity)⟩, ?_⟩
  intro x U hu
  obtain ⟨ε, hε, hs⟩ := Metric.mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  refine ⟨n, fun y hy z hz ↦ hs ?_⟩
  rw [Metric.mem_ball, dist_comm] at hy
  rw [Metric.mem_ball] at hz ⊢
  exact (dist_triangle _ y _).trans_lt (by linarith)

/-- Every metrizable space is developable. -/
theorem metric [MetrizableSpace X] : Developable X := pseudometric

private theorem indexed {ι : Type*} [Countable ι] [Nonempty ι] (V : ι → X → Set X)
    (ho : ∀ i x, IsOpen (V i x) ∧ x ∈ V i x)
    (hb : ∀ x U, U ∈ 𝓝 x → ∃ i, ∀ y, x ∈ V i y → V i y ⊆ U) :
    Developable X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ι
  refine ⟨fun n ↦ V (f n), fun n ↦ ho _, ?_⟩
  intro x U hu
  obtain ⟨i, hi⟩ := hb x U hu
  obtain ⟨n, rfl⟩ := hf i
  exact ⟨n, hi⟩

/-- Every second-countable space in which open sets are F-sigma has a development. -/
theorem of_closed_pieces [SecondCountableTopology X]
    (h : ∀ U : Set X, IsOpen U → ∃ F : ℕ → Set X,
      (∀ i, IsClosed (F i) ∧ F i ⊆ U) ∧ ∀ x ∈ U, ∃ i, x ∈ F i) :
    Developable X := by
  classical
  obtain ⟨B, hb⟩ := exists_seq_basis X
  choose F hf hx using fun n ↦ h (B n) (hb.isOpen (mem_range_self n))
  apply indexed (fun p : ℕ × ℕ ↦ fun y ↦ if y ∈ B p.1 then B p.1 else (F p.1 p.2)ᶜ)
  · intro p y
    split
    · exact ⟨hb.isOpen (mem_range_self _), by assumption⟩
    · exact ⟨(hf _ _).1.isOpen_compl, mt (@(hf _ _).2 y) (by assumption)⟩
  · intro x U hu
    obtain ⟨_, ⟨n, rfl⟩, hn, hs⟩ := hb.mem_nhds_iff.mp hu
    obtain ⟨i, hi⟩ := hx n x hn
    refine ⟨(n, i), fun y hy ↦ ?_⟩
    split at *
    · rw [ite_eq_left (by assumption)]
      exact hs
    · exact (hy hi).elim

/-- A countable cover by closed images of perfectly normal spaces suffices here. -/
theorem of_closed_maps [SecondCountableTopology X]
    {Z : ℕ → Type*} [∀ n, TopologicalSpace (Z n)] [∀ n, PerfectlyNormalSpace (Z n)]
    (f : ∀ n, Z n → X) (hc : ∀ n, Continuous (f n)) (hf : ∀ n, IsClosedMap (f n))
    (hs : ∀ x, ∃ n z, f n z = x) : Developable X := by
  apply of_closed_pieces
  intro U hu
  choose G hg he using fun n ↦
    ((hu.isClosed_compl.preimage (hc n)).isGδ).eq_iInter_nat
  let F (p : ℕ × ℕ) := f p.1 '' (G p.1 p.2)ᶜ
  refine ⟨F ∘ Nat.pairEquiv.symm, ?_, ?_⟩
  · intro i
    obtain ⟨⟨n, k⟩, rfl⟩ := Nat.pairEquiv.surjective i
    rw [Function.comp_apply, Equiv.symm_apply_apply]
    refine ⟨hf n _ (hg n k).isClosed_compl, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    by_contra h
    exact hz (mem_iInter.mp (he n ▸ (show z ∈ f n ⁻¹' Uᶜ from h)) k)
  · intro x hx
    obtain ⟨n, z, rfl⟩ := hs x
    have h : z ∉ f n ⁻¹' Uᶜ := fun hn ↦ hn hx
    rw [he, mem_iInter] at h
    obtain ⟨k, hk⟩ := not_forall.mp h
    refine ⟨Nat.pairEquiv (n, k), ?_⟩
    rw [Function.comp_apply, Equiv.symm_apply_apply]
    exact ⟨z, hk, rfl⟩

/-- Compact subspaces are metrizable here, so can be used as closed pieces. -/
theorem sigma [SecondCountableTopology X] [T2Space X] [SigmaCompactSpace X] :
    Developable X := by
  have (n : ℕ) : CompactSpace (compactCovering X n) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
  apply of_closed_maps (Z := fun n ↦ compactCovering X n) (fun _ ↦ Subtype.val)
    (fun _ ↦ continuous_subtypeVal)
    (fun n ↦ (isCompact_compactCovering X n).isClosed.isClosedMap_subtypeVal)
  intro x
  obtain ⟨n, hn⟩ := exists_mem_compactCovering x
  exact ⟨n, ⟨x, hn⟩, rfl⟩

open CompactComplement in
/-- Compact intervals have their usual topology when mapped into the compact complement. -/
theorem compactComplement : Developable CompactComplement := by
  apply of_closed_maps (Z := fun n ↦ compactCovering ℝ n) (fun _ ↦ ofReal ∘ Subtype.val)
    (fun _ ↦ continuous_ofReal.comp continuous_subtypeVal)
  · intro n s hs
    have : CompactSpace (compactCovering ℝ n) :=
      isCompact_iff_compactSpace.mp (isCompact_compactCovering ℝ n)
    apply CompactComplement.isClosed_iff.mpr
    right
    rw [image_comp, Set.preimage_image_eq _ (show Function.Injective ofReal from
      toReal.symm.injective)]
    exact hs.isCompact.image continuous_subtypeVal
  · intro x
    obtain ⟨n, hn⟩ := exists_mem_compactCovering (toReal x)
    exact ⟨n, ⟨toReal x, hn⟩, rfl⟩

/-- A family of neighbourhoods containing no mutual pair is countable when the
space is hereditarily Lindelöf and semimetrizable. -/
theorem asymmetric [HereditarilyLindelofSpace X] [Semi X] (D : Set X) (U : X → Set X)
    (ho : ∀ x ∈ D, U x ∈ 𝓝 x)
    (ha : ∀ x ∈ D, ∀ y ∈ D, x ∈ U y → y ∈ U x → x = y) : D.Countable := by
  obtain ⟨_, B, hs, hb⟩ := Semi.out (X := X)
  let S (n : ℕ) := {x ∈ D | B n x ⊆ U x}
  have hc (n : ℕ) : (S n).Countable := by
    apply (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    obtain ⟨V, hu, hv, hxv⟩ := mem_nhds_iff.mp ((hb x).mem_of_mem (i := n) trivial)
    refine ⟨V, hv, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hxv, hx⟩)⟩
    rintro y ⟨hy, hys⟩
    exact ha y hys.1 x hx.1 (hx.2 (hu hy)) (hys.2 (hs n _ _ (hu hy)))
  refine (countable_iUnion hc).mono ?_
  intro x hx
  obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp (ho x hx)
  exact mem_iUnion.mpr ⟨n, hx, hn⟩

/-- Only countably many points can have a closed upper ray as a neighbourhood. -/
theorem right_countable [PartialOrder X] [HereditarilyLindelofSpace X] [Semi X] :
    {x : X | Ici x ∈ 𝓝 x}.Countable :=
  asymmetric _ Ici (fun _ h ↦ h) (fun _ _ _ _ h g ↦ le_antisymm g h)

/-- All closed upper rays are open in the Sorgenfrey line. -/
theorem sorgenfrey : ¬Semi SorgenfreyLine := by
  intro _
  have h := right_countable (X := SorgenfreyLine)
  apply (not_countable_univ (α := ℝ))
  apply (h.image SorgenfreyLine.toReal).mono
  intro y _
  exact ⟨_, (SorgenfreyLine.isOpen_Ici _).mem_nhds self_mem_Ici,
    SorgenfreyLine.toReal.apply_symm_apply y⟩

/-- A horizontal copy obstructs semimetrizability. -/
theorem sorgenfreyPlane : ¬Semi (SorgenfreyLine × SorgenfreyLine) := by
  intro _
  exact sorgenfrey (semi_embedding
    (isEmbedding_graph (continuous_const (y := (0 : SorgenfreyLine)))))

open DoubleArrow in
/-- The upper point of each split pair has an open closed upper ray. -/
theorem doubleArrow : ¬Semi DoubleArrow := by
  intro _
  have hc := right_countable (X := DoubleArrow)
  have huniv : (univ : Set unitInterval).Countable := by
    refine ((hc.image proj).union ((countable_singleton (1 : unitInterval)).insert 0)).mono
      fun x _ ↦ ?_
    rcases (unitInterval.nonneg' (t := x)).lt_or_eq with h0 | rfl
    · rcases (unitInterval.le_one' (t := x)).lt_or_eq with h1 | rfl
      · have he : Ioi (lower x h0) = Ici (upper x h1) := lower_covBy_upper.Ioi_eq
        exact .inl ⟨upper x h1, (he ▸ isOpen_Ioi : IsOpen (Ici (upper x h1))).mem_nhds
          self_mem_Ici, rfl⟩
      · exact .inr (.inr rfl)
    · exact .inr (.inl rfl)
  have := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 huniv)
  rw [Cardinal.mk_Icc_real zero_lt_one] at this
  exact Cardinal.aleph0_lt_continuum.not_ge this

/-- A countable first-countable T₁ space has a development. -/
theorem countable [Countable X] [FirstCountableTopology X] [T1Space X] : Developable X := by
  apply of_closed_pieces
  intro U _
  obtain ⟨G, hg, he⟩ := (Set.to_countable U).isGδ_compl.eq_iInter_nat
  refine ⟨fun n ↦ (G n)ᶜ, fun n ↦ ⟨(hg n).isClosed_compl, ?_⟩, ?_⟩
  · intro x hx
    by_contra h
    exact hx (mem_iInter.mp (he ▸ (show x ∈ Uᶜ from h)) n)
  · intro x hx
    have hn : x ∉ Uᶜ := fun h ↦ h hx
    rw [he, mem_iInter] at hn
    exact not_forall.mp hn

/-- Adjoining a closed discrete G-delta to an open developable subspace. -/
theorem extension [FirstCountableTopology X] [Developable Y] {f : Y → X}
    (hf : IsOpenEmbedding f) (hd : IsDiscrete (range f)ᶜ) (hg : IsGδ (range f)ᶜ) :
    Developable X := by
  classical
  obtain ⟨V, hv, hb⟩ := Developable.out (X := Y)
  obtain ⟨G, ho, he⟩ := hg.eq_iInter_nat
  choose B hx hu using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  have h (x : X) (h : x ∉ range f) : ∃ U : Set X, IsOpen U ∧ U ∩ (range f)ᶜ = {x} :=
    isDiscrete_iff_forall_mem_exists_isOpen.mp hd x h
  choose W hw hw' using h
  let A (p : ℕ × ℕ) (x : X) : Set X :=
    if t : x ∈ range f then f '' V p.1 t.choose else B x p.1 ∩ W x t ∩ G p.2
  apply indexed A
  · intro p x
    unfold A
    split
    next t => exact ⟨hf.isOpenMap _ (hv _ _).1, _, (hv _ _).2, t.choose_spec⟩
    next t =>
      have ht : x ∈ W x t ∩ (range f)ᶜ := (hw' x t).symm ▸ mem_singleton _
      have hm : x ∈ ⋂ i, G i := he ▸ (show x ∈ (range f)ᶜ from t)
      exact ⟨((hx x _).2.inter (hw x t)).inter (ho _), ⟨(hx x _).1, ht.1⟩, mem_iInter.mp hm _⟩
  intro x U hU
  by_cases hxf : x ∈ range f
  · obtain ⟨z, rfl⟩ := hxf
    obtain ⟨n, hn⟩ := hb z (f ⁻¹' U) (hf.continuous.continuousAt hU)
    have ht : f z ∉ (range f)ᶜ := fun h ↦ h (mem_range_self _)
    rw [he, mem_iInter] at ht
    obtain ⟨k, hk⟩ := not_forall.mp ht
    refine ⟨(n, k), fun y hy ↦ ?_⟩
    unfold A at *
    split at *
    · rw [dite_eq_left (by assumption)]
      obtain ⟨w, hw, he⟩ := hy
      cases hf.injective he
      exact image_subset_iff.mpr (hn _ hw)
    · exact (hk hy.2).elim
  · obtain ⟨n, hn⟩ := (hu x).mem_iff.mp hU
    refine ⟨(n, 0), fun y hy ↦ ?_⟩
    unfold A at *
    split at *
    · exact (hxf (image_subset_range _ _ hy)).elim
    next t =>
      rw [dite_eq_right t]
      have hxy : x ∈ ({y} : Set X) :=
        (hw' y t) ▸ (show x ∈ W y t ∩ (range f)ᶜ from ⟨hy.1.2, hxf⟩)
      change x = y at hxy
      subst y
      exact fun _ hz ↦ hn hz.1.1

/-- In a first-countable T₁ space, a closed discrete set with countable complement suffices. -/
theorem of_countable_open [FirstCountableTopology X] [T1Space X] {S : Set X} (ho : IsOpen S)
    (hc : S.Countable) (hd : IsDiscrete Sᶜ) : Developable X := by
  have := hc.to_subtype
  have : Developable S := countable
  apply extension ho.isOpenEmbedding_subtypeVal
  · rwa [Subtype.range_coe]
  · rw [Subtype.range_coe]
    exact hc.isGδ_compl

open RationalSequence in
/-- The irrational points are closed discrete with countable complement. -/
theorem rationalSequence : Developable RationalSequence := by
  apply of_countable_open isOpen_compl_irrationals countable_compl_irrationals
  rw [compl_compl]
  exact isDiscrete_irrationals

open PointedExtension in
/-- Each exceptional point can be separated from all the others by deleting them. -/
theorem pointed : Developable PointedRationalExtension := by
  apply of_countable_open (S := toReal ⁻¹' range ((↑) : ℚ → ℝ)) isOpen_preimage
    ((countable_range _).preimage toReal.injective)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨_, isOpen_preimage_insert isOpen_univ (mem_univ (toReal x)), ?_⟩
  ext y
  exact ⟨fun ⟨h, hy⟩ ↦ toReal.injective (h.resolve_right fun h ↦ hy h.1),
    fun h ↦ h.symm ▸ (show toReal x ∈ insert (toReal x) (range ((↑) : ℚ → ℝ) ∩ univ) ∧
      x ∈ (toReal ⁻¹' range ((↑) : ℚ → ℝ))ᶜ from ⟨Or.inl rfl, hx⟩)⟩

open RationalExtensionPlane in
/-- In the plane with rational traces, the rational pairs are countable and open. -/
theorem rationalPlane : Developable RationalExtensionPlane := by
  apply of_countable_open isOpen_preimage_rationalPoints
    (countable_rationalPoints.preimage toPlane.injective)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  refine ⟨_, isOpen_preimage_insert isOpen_univ (mem_univ (toPlane x)), ?_⟩
  ext y
  constructor
  · rintro ⟨h, hy⟩
    exact toPlane.injective (h.resolve_right fun h ↦ hy h.1)
  · rintro rfl
    exact ⟨Or.inl rfl, hx⟩

open Niemytzki in
/-- The upper half-plane is open metrizable and its complement is a discrete G-delta. -/
theorem niemytzki : Developable Niemytzki := by
  have : Developable {q : ℝ × ℝ // 0 < q.2} := metric
  apply extension isOpenEmbedding_ofUpper
  · rw [range_ofUpper, compl_compl]
    exact isDiscrete_iff_discreteTopology.mpr discreteTopology_axis
  · rw [range_ofUpper, compl_compl]
    exact isClosed_singleton.isGδ.preimage (continuous_snd.comp continuous_toPlane)

open WithOrigins in
/-- Replacing a point of a metrizable space by arbitrarily many origins. -/
theorem origins [MetrizableSpace X] {I : Type*} [Nonempty I] {p : X} :
    Developable (WithOrigins X p I) := by
  let i : I := Classical.choice inferInstance
  have : Developable ({p}ᶜ : Set X) := metric
  let f : ({p}ᶜ : Set X) → WithOrigins X p I := chart i ∘ Subtype.val
  have he : (range f)ᶜ = proj ⁻¹' {p} := by
    ext q
    obtain ⟨x, j, rfl⟩ := exists_mk q
    constructor
    · intro hx
      by_contra h
      exact hx ⟨⟨x, h⟩, mk_eq_mk_of_ne h i j⟩
    · rintro hx ⟨y, hy⟩
      exact y.property ((mk_eq_mk_iff.mp hy).1.trans hx)
  have hf : IsOpenEmbedding f :=
    (isOpenEmbedding_chart i).comp isOpen_compl_singleton.isOpenEmbedding_subtypeVal
  apply extension hf
  · rw [he]
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro q hq
    obtain ⟨x, j, rfl⟩ := exists_mk q
    change x = p at hq
    subst x
    refine ⟨_, isOpen_range_chart j, ?_⟩
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨⟨p, rfl⟩, rfl⟩)
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    change y = p at hy
    rw [hy]
    rfl
  · rw [he]
    exact isClosed_singleton.isGδ.preimage continuous_proj

/-- Lines with several origins are developable. -/
theorem lines {I : Type*} : Developable (LineWithOrigins I) := by
  cases isEmpty_or_nonempty I with
  | inl h => exact ⟨fun _ _ ↦ univ, fun _ _ ↦ ⟨isOpen_univ, trivial⟩, fun x ↦ isEmptyElim x⟩
  | inr h => exact origins

/-- A split endpoint does not obstruct a development. -/
theorem telophase : Developable Telophase := origins

/-- A circle with two origins is developable. -/
theorem circle : Developable CircleTwoOrigins := origins

open MysiorPlane in
/-- The axis is discrete and is the intersection of the shrinking open strips. -/
theorem mysior : Developable MysiorPlane := by
  let S := {x : MysiorPlane | vertical x ≠ 0}
  have ho : IsOpen S := isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨{x}, singleton_subset_iff.mpr hx, isOpen_singleton hx, rfl⟩
  have : DiscreteTopology S := (isDiscrete_of_vertical_ne_zero (fun _ h ↦ h)).to_subtype
  have : Developable S := metric
  apply extension ho.isOpenEmbedding_subtypeVal
  · rw [Subtype.range_coe]
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    have h : vertical x = 0 := not_not.mp hx
    rw [eq_axis_of_vertical_eq_zero h]
    refine ⟨_, isOpen_basic (horizontal x) zero_lt_one, ?_⟩
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨axis_mem_basic _ zero_lt_one, fun hn ↦ hn rfl⟩)
    rintro y ⟨hy, hn⟩
    rw [eq_axis_of_vertical_eq_zero (not_not.mp hn)] at hy ⊢
    rw [(axis_mem_basic_iff zero_lt_one).mp hy]
    rfl
  · rw [Subtype.range_coe]
    let F (n : ℕ) := {p : MysiorPlane | 1 / (n + 1 : ℝ) ≤ |vertical p|}
    have he : Sᶜ = ⋂ n, (F n)ᶜ := by
      ext x
      rw [mem_iInter]
      constructor
      · intro h n hn
        have he : vertical x = 0 := not_not.mp h
        exact (show 0 < 1 / (n + 1 : ℝ) by positivity).not_ge (by simpa [F, he] using hn)
      · intro h hn
        obtain ⟨n, hh⟩ := exists_nat_one_div_lt (abs_pos.mpr hn)
        exact h n hh.le
    rw [he]
    exact IsGδ.iInter fun n ↦
      (isClosed_of_vertical_bound (s := F n) (δ := 1 / (n + 1 : ℝ)) (by positivity)
        (fun _ h ↦ h)).isOpen_compl.isGδ

open ArensSpace

private def edge (n : ℕ) : ArensSpace → ArensSpace → Prop
  | .top, .lim m => n ≤ m
  | .lim m, .pt i j => i = m ∧ n ≤ j
  | _, _ => False

/-- Symmetrize the edges along the two levels of convergent sequences. -/
theorem arens : Symmetrizable ArensSpace := by
  let B (n : ℕ) (x : ArensSpace) := {y | x = y ∨ edge n x y ∨ edge n y x}
  refine ⟨B, fun n x ↦ Or.inl rfl, ?_, ?_, ?_, ?_⟩
  · rintro n x y (h | h | h)
    · exact Or.inl h.symm
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
  · intro x n m h y
    cases x <;> cases y <;> simp [B, edge] <;> omega
  · intro x y h
    let level : ArensSpace → ℕ
      | .top => 0
      | .lim i => i
      | .pt _ j => j
    specialize h (level x + level y + 1)
    cases x <;> cases y <;> simp [B, edge, level] at h ⊢ <;> omega
  · intro U
    rw [ArensSpace.isOpen_iff, Nat.cofinite_eq_atTop]
    constructor
    · rintro ⟨hs, ht⟩ x hx
      cases x with
      | pt i j =>
        refine ⟨j + 1, fun y hy ↦ ?_⟩
        cases y <;> simp [B, edge] at hy
        grind
      | lim i =>
        obtain ⟨k, hk⟩ := eventually_atTop.1 (hs i hx)
        refine ⟨max k (i + 1), fun y hy ↦ ?_⟩
        cases y <;> simp [B, edge] at hy <;> grind
      | top =>
        obtain ⟨k, hk⟩ := eventually_atTop.1 (ht hx)
        refine ⟨k, fun y hy ↦ ?_⟩
        cases y <;> simp [B, edge] at hy <;> grind
    · intro h
      constructor
      · intro i hi
        obtain ⟨n, hn⟩ := h _ hi
        exact eventually_atTop.2 ⟨n, fun j hj ↦ hn (Or.inr (Or.inl ⟨rfl, hj⟩))⟩
      · intro hx
        obtain ⟨n, hn⟩ := h _ hx
        exact eventually_atTop.2 ⟨n, fun i hi ↦ hn (Or.inr (Or.inl hi))⟩

open IndiscreteExtension in
/-- The ordinary interior of each open set misses at most countably many of its points. -/
theorem indiscrete : Developable IndiscreteRationalExtension := by
  let D := range ((↑) : ℚ → ℝ)
  let f : IndiscreteRationalExtension ≃ ℝ := toReal
  apply of_closed_pieces
  intro U hu
  let V := interior (f.symm ⁻¹' U)
  have hs : (U \ f ⁻¹' V).Countable := by
    refine ((countable_range ((↑) : ℚ → ℝ)).preimage f.injective).mono ?_
    rintro x ⟨hx, hv⟩
    by_contra h
    have he : 𝓝 x = comap f (𝓝 (f x)) := by
      refine (nhds_inf (t₁ := induced f inferInstance)
        (t₂ := generateFrom {f ⁻¹' D})).trans ?_
      rw [nhds_induced, nhds_generateFrom]
      change f x ∉ D at h
      simp [h]
    have hm := hu.mem_nhds hx
    rw [he] at hm
    obtain ⟨s, hs, hsu⟩ := hm
    apply hv
    change f x ∈ interior (f.symm ⁻¹' U)
    exact mem_interior_iff_mem_nhds.mpr (mem_of_superset hs fun y hy ↦
      hsu (show f.symm y ∈ f ⁻¹' s by simpa only [mem_preimage, Equiv.apply_symm_apply] using hy))
  have he : U = f ⁻¹' V ∪ (U \ f ⁻¹' V) := by
    have h : f ⁻¹' V ⊆ U := fun x hx ↦ by
      change f x ∈ interior (f.symm ⁻¹' U) at hx
      have hy : f x ∈ f.symm ⁻¹' U := interior_subset hx
      simpa only [mem_preimage, Equiv.symm_apply_apply] using hy
    exact (union_sdiff_self.trans (union_eq_self_of_subset_left h)).symm
  have hg : IsGδ Uᶜ := by
    rw [he, compl_union, ← preimage_compl]
    exact ((isOpen_interior.isClosed_compl.isGδ.preimage continuous_toReal).inter
      hs.isGδ_compl)
  obtain ⟨G, hg, he⟩ := hg.eq_iInter_nat
  refine ⟨fun n ↦ (G n)ᶜ, fun n ↦ ⟨(hg n).isClosed_compl, ?_⟩, ?_⟩
  · intro x hx
    by_contra h
    exact hx (mem_iInter.mp (he ▸ (show x ∈ Uᶜ from h)) n)
  · intro x hx
    have hn : x ∉ Uᶜ := fun h ↦ h hx
    rw [he, mem_iInter] at hn
    exact not_forall.mp hn

open Cardinal in
/-- In the cofinite topology group the points into countably many copies of the unit interval.
An open set for the symmetric test contains all high levels, then misses only finitely many
coordinates, by compactness. -/
theorem cofiniteReal : Symmetrizable (_root_.CofiniteTopology ℝ) := by
  have he : #ℝ = #(ℕ × unitInterval) := by
    rw [mk_real, mk_prod, lift_id, lift_id, mk_nat, mk_Icc_real zero_lt_one, aleph0_mul_continuum]
  obtain ⟨g⟩ := Cardinal.eq.mp he
  let e := _root_.CofiniteTopology.of.symm.trans g
  let l (x : _root_.CofiniteTopology ℝ) := (e x).1
  let c (x : _root_.CofiniteTopology ℝ) := (e x).2
  let B (n : ℕ) (x : _root_.CofiniteTopology ℝ) :=
    {y | x = y ∨ n ≤ l x ∨ n ≤ l y ∨ (c x ≠ c y ∧ dist (c x) (c y) < 1 / (n + 1 : ℝ))}
  have ha (x) : Antitone fun n ↦ B n x := by
    rintro n m h y (hxy | hx | hy | ⟨hne, hd⟩)
    · exact Or.inl hxy
    · exact Or.inr (Or.inl (h.trans hx))
    · exact Or.inr (Or.inr (Or.inl (h.trans hy)))
    · exact Or.inr (Or.inr (Or.inr ⟨hne, hd.trans_le
        (one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right h 1))⟩))
  have hd (x y) (h : ∀ n, y ∈ B n x) : x = y := by
    by_contra hxy
    have ht (k : ℕ) : c x ≠ c y ∧ dist (c x) (c y) < 1 / (k + 1 : ℝ) := by
      have hh := h (l x + l y + k + 1)
      have hh' := (hh.resolve_left hxy).resolve_left (by omega)
      have hh'' := hh'.resolve_left (by omega)
      exact ⟨hh''.1, hh''.2.trans_le (one_div_le_one_div_of_le (by positivity)
        (add_le_add_left (by exact_mod_cast (show k ≤ l x + l y + k + 1 by omega)) _))⟩
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.mpr (ht 0).1)
    exact hk.not_ge (ht k).2.le
  refine ⟨B, fun _ _ ↦ Or.inl rfl, ?_, ha, hd, ?_⟩
  · rintro n x y (h | h | h | ⟨h, ht⟩)
    · exact Or.inl h.symm
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inr ⟨h.symm, (dist_comm _ _).trans_lt ht⟩))
  · intro U
    rw [_root_.CofiniteTopology.isOpen_iff]
    constructor
    · intro hu x hx
      have hev : ∀ᶠ n in atTop, ∀ y ∈ Uᶜ, y ∉ B n x := by
        apply (eventually_all_finite (hu ⟨x, hx⟩)).mpr
        intro y hy
        obtain ⟨n, hn⟩ := not_forall.mp (mt (hd x y) (fun h ↦ hy (h ▸ hx)))
        exact (eventually_ge_atTop n).mono fun _ h hk ↦ hn (ha x h hk)
      obtain ⟨n, hn⟩ := hev.exists
      exact ⟨n, fun y hy ↦ by_contra fun h ↦ hn y h hy⟩
    · rintro hu ⟨x, hx⟩
      obtain ⟨n, hn⟩ := hu x hx
      have hf : (c '' Uᶜ).Finite := by
        by_contra hi
        obtain ⟨z, hz⟩ := Set.Infinite.exists_accPt_principal hi
        obtain ⟨w, hw⟩ := e.surjective (n, z)
        have hl : l w = n := congrArg Prod.fst hw
        have hc : c w = z := congrArg Prod.snd hw
        obtain ⟨k, hk⟩ := hu w (hn (Or.inr (Or.inr (Or.inl hl.ge))))
        obtain ⟨_, ⟨hne, ⟨y, hy, rfl⟩⟩, ht⟩ := ((accPt_iff_frequently.mp hz).and_eventually
          (Metric.ball_mem_nhds z (show 0 < 1 / (k + 1 : ℝ) by positivity))).exists
        rw [dist_comm, ← hc] at ht
        rw [← hc] at hne
        exact hy (hk (Or.inr (Or.inr (Or.inr ⟨hne.symm, ht⟩))))
      apply (((finite_Iio n).prod hf).preimage e.injective.injOn).subset
      intro y hy
      exact ⟨lt_of_not_ge fun h ↦ hy (hn (Or.inr (Or.inr (Or.inl h)))), y, hy, rfl⟩

open DeletedDiscPlane in
/-- Every basic disc misses the horizontal radius to its right. -/
theorem radius : ¬Semi DeletedRadius := by
  intro _
  have := DeletedRadius.hereditarilyLindelofSpace
  let D := {x : DeletedRadius | (toPlane x).2 = 0}
  let B (x : DeletedRadius) : Set DeletedRadius :=
    ofPlane '' nbhd (Ioi (0 : ℝ)) (toPlane x) 1
  have hb (x) (_ : x ∈ D) : B x ∈ 𝓝 x :=
    (hasBasis_nhds DeletedRadius.zero_notMem DeletedRadius.add_notMem x).mem_of_mem one_pos
  have hl {x y : DeletedRadius} (hx : x ∈ D) (hy : y ∈ D) (h : x ∈ B y) :
      (toPlane x).1 ≤ (toPlane y).1 := by
    obtain ⟨z, hz, rfl⟩ := h
    exact le_of_not_gt fun ht ↦ hz.2 ⟨hx.trans hy.symm, sub_pos.mpr ht⟩
  have hc := asymmetric D B hb (fun x hx y hy h g ↦ toPlane_injective
    (Prod.ext (le_antisymm (hl hx hy h) (hl hy hx g)) (hx.trans hy.symm)))
  apply (not_countable_univ (α := ℝ))
  apply (hc.image (fun x ↦ (toPlane x).1)).mono
  exact fun r _ ↦ ⟨ofPlane (r, 0), rfl, rfl⟩

open DeletedDiscPlane in
/-- Deleted diameters are symmetric in the two points. -/
theorem diameter : Semi DeletedDiameter := by
  let S := {a : ℝ | a ≠ 0}
  let B (n : ℕ) (x : DeletedDiameter) : Set DeletedDiameter :=
    ofPlane '' nbhd S (toPlane x) (1 / (n + 1 : ℝ))
  refine ⟨inferInstance, B, ?_, ?_⟩
  · rintro n x _ ⟨z, ⟨hz, hd⟩, rfl⟩
    refine ⟨toPlane x, ⟨?_, ?_⟩, rfl⟩
    · change (z.1 - (toPlane x).1)^2 + (z.2 - (toPlane x).2)^2 < _ at hz
      rw [← neg_sub, ← neg_sub (toPlane x).2 z.2, neg_sq, neg_sq] at hz
      exact hz
    · exact fun h ↦ hd ⟨h.1.symm, sub_ne_zero.mpr (sub_ne_zero.mp h.2).symm⟩
  · intro x
    have hb := hasBasis_nhds DeletedDiameter.zero_notMem DeletedDiameter.add_notMem x
    apply hasBasis_iff.mpr
    intro U
    constructor
    · intro hu
      obtain ⟨r, hr, hs⟩ := hb.mem_iff.mp hu
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact ⟨n, trivial, (image_mono (nbhd_mono (by positivity) hn.le)).trans hs⟩
    · rintro ⟨n, -, hn⟩
      exact hb.mem_iff.mpr ⟨1 / (n + 1 : ℝ), by positivity, hn⟩

open DeletedDiscPlane in
/-- Euclidean interiors of each cover form a dense union, so some point is in such
interiors at every level and its stars cannot avoid the rest of its horizontal line. -/
theorem diameter_not_dev : ¬Developable DeletedDiameter := by
  rintro ⟨V, ho, hb⟩
  let f : ℝ × ℝ → DeletedDiameter := ofPlane
  let D (n : ℕ) := ⋃ y, interior (f ⁻¹' V n y)
  have hd (n : ℕ) : Dense (D n) := by
    apply dense_iff_inter_open.mpr
    rintro U hu ⟨x, hx⟩
    have hs : IsOpen (V n (f x) ∩ toPlane ⁻¹' U) :=
      (ho n _).1.inter (isOpen_preimage_toPlane hu)
    obtain ⟨W, hw, ⟨z, hz⟩, hsub⟩ :=
      exists_isOpen_subset hs ⟨f x, (ho n _).2, hx⟩
    exact ⟨z, (hsub ⟨z, hz, rfl⟩).2, mem_iUnion.mpr ⟨f x, interior_maximal
      (fun y hy ↦ (hsub ⟨y, hy, rfl⟩).1) hw hz⟩⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat
    (fun n ↦ isOpen_iUnion fun _ ↦ isOpen_interior) hd).nonempty
  have h := hasBasis_nhds DeletedDiameter.zero_notMem DeletedDiameter.add_notMem (f x)
  obtain ⟨n, hn⟩ := hb _ _ (h.mem_of_mem one_pos)
  obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp hx n)
  let g (t : ℝ) := (t, x.2)
  have hg : Continuous g := continuous_id.prodMk continuous_const
  have hm : g ⁻¹' (f ⁻¹' V n y) ∈ 𝓝 x.1 :=
    hg.continuousAt (mem_interior_iff_mem_nhds.mp hy)
  obtain ⟨t, ht, hne⟩ := Filter.nonempty_of_mem
    (inter_mem (mem_nhdsWithin_of_mem_nhds hm) (self_mem_nhdsWithin (s := {x.1}ᶜ)))
  have hxy : x ∈ f ⁻¹' V n y := interior_subset hy
  obtain ⟨w, hw, he⟩ := hn y hxy (show f (g t) ∈ V n y from ht)
  change w = g t at he
  subst w
  exact hw.2 ⟨rfl, sub_ne_zero.mpr hne⟩

open EverywhereDoubledLine in
/-- The lower copies that miss the upper line at one fixed scale form a discrete set. -/
theorem doubled : ¬Symmetrizable EverywhereDoubledLine := by
  rintro ⟨B, _, hs, _, _, ho⟩
  let A (n : ℕ) := {x : ℝ | B n (lower x) ⊆ upperᶜ}
  have hclosed (n : ℕ) (C : Set ℝ) (hc : IsClosed C) (ha : C ⊆ A n) :
      IsClosed (lower '' C) := by
    rw [← isOpen_compl_iff, ho]
    intro q hq
    by_cases h : q ∈ EverywhereDoubledLine.upper
    · refine ⟨n, fun z hz hmem ↦ ?_⟩
      obtain ⟨y, hy, rfl⟩ := hmem
      exact ha hy (hs n _ _ hz) h
    · have ht : lower (coord q) = q := by
        have he : (toProd q).2 = false := by
          cases hi : (toProd q).2
          · rfl
          · exact (h ⟨coord q, by simpa only [hi] using pt_coord q⟩).elim
        simpa only [he, EverywhereDoubledLine.lower] using pt_coord q
      have hn : coord q ∉ C := fun hy ↦ hq ⟨_, hy, ht⟩
      obtain ⟨k, hk⟩ := (ho _).mp (hc.isOpen_compl.preimage continuous_coord) q hn
      refine ⟨k, fun z hz hmem ↦ ?_⟩
      obtain ⟨y, hy, rfl⟩ := hmem
      exact hk hz hy
  have hd (n : ℕ) : IsDiscrete (A n) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    have hn : x ∉ closure (A n \ {x}) := by
      intro h
      obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
      have hc := hclosed n _ ht.isCompact_insert_range.isClosed (insert_subset hx
        (range_subset_iff.mpr fun i ↦ (hu i).1))
      have hq : pt x true ∉ lower '' insert x (range u) := by
        rintro ⟨z, -, hz⟩
        exact Bool.false_ne_true (pt_injective.mp hz).2
      have hm := hc.isOpen_compl.mem_nhds hq
      rw [nhds_eq, coord_pt] at hm
      obtain ⟨i, hi⟩ := (ht.eventually (show ∀ᶠ t in 𝓝 x,
        chart (pt x true) t ∉ lower '' insert x (range u) from hm)).exists
      rw [chart_of_ne (show u i ≠ coord (pt x true) from (hu i).2)] at hi
      exact hi ⟨u i, Or.inr (mem_range_self _), rfl⟩
    refine ⟨_, isClosed_closure.isOpen_compl, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨hn, hx⟩)⟩
    exact fun _ h ↦ by_contra fun he ↦ h.1 (subset_closure ⟨h.2, he⟩)
  apply (not_countable_univ (α := ℝ))
  apply (countable_iUnion fun n ↦
    (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete (hd n)).mono
  intro x _
  apply mem_iUnion.mpr
  exact (ho _).mp isClosed_upper.isOpen_compl _ fun ⟨_, h⟩ ↦
    Bool.false_ne_true (pt_injective.mp h.symm).2

end TopologyByExample.Develop
