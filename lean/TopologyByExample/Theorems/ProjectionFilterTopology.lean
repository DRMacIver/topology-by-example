/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFilterArm
public import TopologyByExample.Theorems.ProjectionFilterScale
import Mathlib.Topology.Separation.Connected

/-!
# A star with neighbourhoods bounded by coherent scales

Keep a common radius at the centre and a strip of small heights on
all sufficiently late arms. On earlier arms remove a thin part of
the strip along the spine. The scale determining the thickness is
coherent modulo finite sets. Finitely many arms may therefore use
just the common radius.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.Bands

variable {X : Type} [TopologicalSpace X]

/-- One copy of each arm, with the chosen roots identified. -/
inductive Space (a : OmegaOne → Arm X)
  | hub
  | pt (i : OmegaOne) (y : {x : X // x ≠ (a i).o})

open Space

/-- Tag the star by a sphere at the hub. -/
abbrev Tagged (a : OmegaOne → Arm X) (s : Tag.S) := WedgeAt Tag.S (Space a) s hub

variable {a : OmegaOne → Arm X}

open Classical in
/-- Include an arm, sending its designated point to the centre. -/
def arm (i : OmegaOne) (x : X) : Space a :=
  if h : x = (a i).o then hub else pt i ⟨x, h⟩

@[simp] theorem arm_root (i : OmegaOne) : arm i (a i).o = (hub : Space a) := by simp [arm]

@[simp] theorem arm_ne (i : OmegaOne) {x : X} (h : x ≠ (a i).o) :
    arm i x = (pt i ⟨x, h⟩ : Space a) := by simp [arm, h]

theorem arm_inj {i j : OmegaOne} {x y : X} (hx : x ≠ (a i).o)
    (h : (arm i x : Space a) = arm j y) : i = j ∧ x = y := by
  rw [arm_ne i hx] at h
  by_cases hy : y = (a j).o
  · rw [hy, arm_root] at h
    contradiction
  rw [arm_ne j hy] at h
  obtain ⟨rfl, he⟩ := pt.inj h
  exact ⟨rfl, congrArg Subtype.val (eq_of_heq he)⟩

theorem radius_root (i : OmegaOne) : (a i).r (a i).o = 0 := ((a i).zero _).mpr rfl

theorem height_root (i : OmegaOne) : (a i).h (a i).o = 0 :=
  le_antisymm (((a i).hr _).trans_eq (radius_root _)) ((a i).hn _)

/-- A common ball and, outside a finite set, a band controlled by the scale. -/
def patch (a : OmegaOne → Arm X) (d : ℝ) (b : OmegaOne) (E : Set OmegaOne)
    (i : OmegaOne) (x : X) : Prop :=
  (a i).r x < d ∨ (a i).h x < d ∧ i ∉ E ∧
    (b ≤ i ∨ 1 < (rank b i : ℝ) * (a i).h x * d)

/-- The corresponding set in the star. -/
def ball (d : ℝ) (b : OmegaOne) (E : Set OmegaOne) : Set (Space a) :=
  {z | match z with
    | hub => True
    | pt i y => patch a d b E i y.val}

theorem arm_ball {d : ℝ} (hd : 0 < d) (b : OmegaOne) (E : Set OmegaOne) (i : OmegaOne) (x : X) :
    (arm i x : Space a) ∈ ball d b E ↔ patch a d b E i x := by
  by_cases h : x = (a i).o
  · subst x
    rw [arm_root]
    exact iff_of_true trivial (.inl (by rwa [radius_root]))
  rw [arm_ne i h]
  rfl

/-- Indices where the two scales on their common initial segment differ. -/
def bad (b c : OmegaOne) := {i | i < b ∧ i < c ∧ rank b i ≠ rank c i}

theorem smaller {d e : ℝ} {b c i : OmegaOne} {E D : Set OmegaOne} {x : X}
    (h : patch a e c D i x) (he : e ≤ d) (hs : E ⊆ D) (hb : bad b c ⊆ D)
    (hc : b ≤ c ∨ i < c) : patch a d b E i x := by
  rcases h with hr | ⟨hh, hi, h'⟩
  · exact .inl (hr.trans_le he)
  refine .inr ⟨hh.trans_le he, fun h ↦ hi (hs h), ?_⟩
  rcases le_or_gt b i with hbi | hbi
  · exact .inl hbi
  have hic := hc.elim (fun h ↦ hbi.trans_le h) id
  have eq : rank b i = rank c i := by_contra fun hn ↦ hi (hb ⟨hbi, hic, hn⟩)
  rw [eq]
  exact .inr ((h'.resolve_left hic.not_ge).trans_le (mul_le_mul_of_nonneg_left he
    (mul_nonneg (Nat.cast_nonneg _) ((a i).hn x))))

/-- The open sets have open traces and contain a basic neighbourhood
whenever they contain the centre. -/
def OpenSet (U : Set (Space a)) : Prop :=
  (∀ i, IsOpen (arm i ⁻¹' U)) ∧
    (hub ∈ U → ∃ d > 0, ∃ b E, E.Finite ∧ ball d b E ⊆ U)

instance : TopologicalSpace (Space a) where
  IsOpen := OpenSet
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦
    ⟨1, one_pos, Classical.arbitrary OmegaOne, ∅, finite_empty, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun h ↦ ?_⟩
    obtain ⟨d, hd, b, E, he, hs⟩ := hu.2 h.1
    obtain ⟨e, he', c, D, hf, ht⟩ := hv.2 h.2
    let M := max b c
    let G := (E ∪ bad b M) ∪ (D ∪ bad c M)
    have hg : G.Finite := (he.union (coherent b M)).union (hf.union (coherent c M))
    refine ⟨min d e, lt_min hd he', M, G, hg, ?_⟩
    rintro (_ | ⟨i, y⟩) hy
    · exact h
    exact ⟨hs (smaller hy (min_le_left _ _) (fun _ h ↦ .inl (.inl h))
      (fun _ h ↦ .inl (.inr h)) (.inl (le_max_left _ _))),
      ht (smaller hy (min_le_right _ _) (fun _ h ↦ .inr (.inl h))
        (fun _ h ↦ .inr (.inr h)) (.inl (le_max_right _ _)))⟩
  isOpen_sUnion S hs := by
    refine ⟨fun i ↦ ?_, fun ⟨U, hu, hh⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 i
    obtain ⟨d, hd, b, E, he, ht⟩ := (hs U hu).2 hh
    exact ⟨d, hd, b, E, he, ht.trans (subset_sUnion_of_mem hu)⟩

theorem ball_open {d : ℝ} (hd : 0 < d) (b : OmegaOne) {E : Set OmegaOne} (he : E.Finite) :
    IsOpen (ball d b E : Set (Space a)) := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ⟨_, hd, b, E, he, Subset.rfl⟩⟩
  have eq : arm i ⁻¹' (ball d b E : Set (Space a)) =
      {x | (a i).r x < d} ∪ ({x | (a i).h x < d} ∩
        ({_x : X | i ∉ E} ∩ ({_x : X | b ≤ i} ∪ {x | 1 < (rank b i : ℝ) * (a i).h x * d}))) :=
    Set.ext (arm_ball hd b E i)
  rw [eq]
  refine (isOpen_lt (a i).cr continuous_const).union
    ((isOpen_lt (a i).ch continuous_const).inter (IsOpen.inter ?_ (IsOpen.union ?_
      (isOpen_lt continuous_const ((continuous_const.mul (a i).ch).mul continuous_const)))))
  · by_cases h : i ∈ E <;> simp [h]
  by_cases h : b ≤ i <;> simp [h]

theorem at_hub {U : Set (Space a)} (hu : U ∈ 𝓝 hub) :
    ∃ d > 0, ∃ b E, E.Finite ∧ ball d b E ⊆ U := by
  obtain ⟨V, hv, ho, hh⟩ := mem_nhds_iff.mp hu
  obtain ⟨d, hd, b, E, he, hs⟩ := ho.2 hh
  exact ⟨d, hd, b, E, he, hs.trans hv⟩

theorem continuous_arm (i : OmegaOne) : Continuous (arm i : X → Space a) :=
  continuous_def.mpr fun _ h ↦ h.1 i

/-- Collapse every arm except the one indexed by i. -/
def retract (i : OmegaOne) : Space a → X
  | hub => (a i).o
  | pt j y => if i = j then y.val else (a i).o

@[simp] theorem retract_arm (i : OmegaOne) (x : X) : retract i (arm i x : Space a) = x := by
  by_cases h : x = (a i).o
  · subst x
    rw [arm_root]
    rfl
  simp [arm_ne i h, retract]

theorem retract_other {i j : OmegaOne} (h : i ≠ j) (x : X) :
    retract i (arm j x : Space a) = (a i).o := by
  by_cases hx : x = (a j).o
  · subst x
    rw [arm_root]
    rfl
  simp [arm_ne j hx, retract, h]

theorem open_arm (i : OmegaOne) {V : Set X} (hv : IsOpen V) (ho : (a i).o ∉ V) :
    IsOpen ((arm i : X → Space a) '' V) := by
  refine ⟨fun j ↦ ?_, ?_⟩
  · by_cases h : i = j
    · subst j
      have hi : Function.Injective (arm i : X → Space a) :=
        Function.LeftInverse.injective (g := retract i) (retract_arm i)
      rwa [preimage_image_eq _ hi]
    convert isOpen_empty (X := X) using 1
    refine eq_empty_of_forall_notMem ?_
    rintro x ⟨y, hy, he⟩
    exact h (arm_inj (show y ≠ (a i).o from fun h ↦ ho (h ▸ hy)) he).1
  rintro ⟨y, hy, he⟩
  rw [arm_ne _ (show y ≠ (a i).o from fun h ↦ ho (h ▸ hy))] at he
  contradiction

theorem open_punctured_arm [T1Space X] (i : OmegaOne) :
    IsOpen (range (pt i : _ → Space a)) := by
  convert open_arm (a := a) i (isOpen_compl_singleton (x := (a i).o)) (by simp) using 1
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨x.val, x.prop, arm_ne _ x.prop⟩
  rintro ⟨x, hx, rfl⟩
  exact ⟨⟨x, hx⟩, (arm_ne _ hx).symm⟩

theorem nhds_pt [T1Space X] (i : OmegaOne) (y : {y : X // y ≠ (a i).o}) :
    𝓝 (pt i y : Space a) = map (arm i) (𝓝 y.val) := by
  refine le_antisymm ?_ ?_
  · intro U hu
    obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp (mem_map.mp hu)
    exact mem_of_superset ((open_arm (a := a) i (ho.sdiff isClosed_singleton)
      (by simp)).mem_nhds ⟨y, ⟨hm, y.prop⟩, arm_ne i y.prop⟩)
      (image_subset_iff.mpr (sdiff_subset.trans hv))
  change Tendsto (arm i) (𝓝 y.val) (𝓝 (pt i y : Space a))
  simpa only [arm_ne i y.prop] using (continuous_arm (a := a) i).tendsto y.val

/-- The ordinary radii form a local base at the root of a compact arm. -/
theorem radius_basis [CompactSpace X] (i : OmegaOne) {V : Set X}
    (hv : IsOpen V) (ho : (a i).o ∈ V) : ∃ d > 0, ∀ x, (a i).r x < d → x ∈ V := by
  rcases (Vᶜ).eq_empty_or_nonempty with h | h
  · have : V = univ := by simpa using congrArg (fun s : Set X ↦ sᶜ) h
    exact ⟨1, one_pos, fun x _ ↦ this.symm ▸ mem_univ x⟩
  obtain ⟨y, hy, hmin⟩ := hv.isClosed_compl.isCompact.exists_isMinOn h (a i).cr.continuousOn
  refine ⟨_, lt_of_le_of_ne (((a i).hn y).trans ((a i).hr y)) ?_, fun x hx ↦ ?_⟩
  · exact fun he ↦ hy (((a i).zero y).mp he.symm ▸ ho)
  by_contra hn
  exact hx.not_ge (hmin hn)

theorem continuous_retract [CompactSpace X] (i : OmegaOne) :
    Continuous (retract i : Space a → X) := by
  refine continuous_def.mpr fun V hv ↦ ⟨fun j ↦ ?_, fun hh ↦ ?_⟩
  · by_cases h : i = j
    · subst j
      simp only [preimage_preimage, retract_arm, preimage_id']
      exact hv
    simp only [preimage_preimage, retract_other h]
    exact hv.preimage continuous_const
  obtain ⟨d, hd, hs⟩ := radius_basis (a := a) i hv hh
  refine ⟨_, hd, i, {i}, finite_singleton _, ?_⟩
  rintro (_ | ⟨j, y⟩) hy
  · exact hh
  rw [mem_preimage, ← arm_ne j y.prop]
  by_cases h : i = j
  · subst j
    rw [retract_arm]
    exact hs _ (Or.resolve_right hy fun h ↦ h.2.1 rfl)
  rw [retract_other h]
  exact hh

/-- Varying punctures in a metric sum. -/
abbrev Away (a : OmegaOne → Arm X) :=
  {z : WithDiscreteTopology OmegaOne × X // z.2 ≠ (a z.1.ofTopology).o}

/-- Include the punctured arms. -/
def away (z : Away a) : Space a := pt z.val.1.ofTopology ⟨z.val.2, z.prop⟩

theorem cover (z : Space a) : z = hub ∨ z ∈ range away := by
  cases z with
  | hub => exact .inl rfl
  | pt i y => exact .inr ⟨⟨(WithTopology.toTopology ⊥ i, y.val), y.prop⟩, rfl⟩

theorem away_open [T1Space X] : IsOpenEmbedding (away : Away a → Space a) := by
  have ho : IsOpen {z : WithDiscreteTopology OmegaOne × X | z.2 ≠ (a z.1.ofTopology).o} := by
    rw [isOpen_prod_iff]
    intro i x hx
    refine ⟨{i}, {(a i.ofTopology).o}ᶜ, isOpen_discrete _, isOpen_compl_singleton, rfl, hx, ?_⟩
    rintro ⟨j, y⟩ ⟨hj, hy⟩
    change j = i at hj
    subst j
    exact hy
  let f (z : WithDiscreteTopology OmegaOne × X) : Space a := arm z.1.ofTopology z.2
  have hf : Continuous f := continuous_prod_of_discrete_left.mpr fun i ↦
    continuous_arm (a := a) i.ofTopology
  have eq (z : Away a) : f z.val = away z := arm_ne _ z.prop
  refine .of_continuous_injective_isOpenMap ((hf.comp continuous_subtypeVal).congr eq) ?_ ?_
  · intro u v h
    obtain ⟨hi, he⟩ := arm_inj u.prop ((eq u).trans (h.trans (eq v).symm))
    exact Subtype.ext (Prod.ext (congrArg (WithTopology.toTopology ⊥) hi) he)
  intro U hu
  let V (i : WithDiscreteTopology OmegaOne) := Prod.mk i ⁻¹' (Subtype.val '' U)
  have he : away '' U = ⋃ i, (arm i.ofTopology : X → Space a) '' V i := by
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩
      exact mem_iUnion.mpr ⟨w.val.1, w.val.2, ⟨w, hw, rfl⟩, eq w⟩
    intro hz
    obtain ⟨i, y, ⟨w, hw, he⟩, rfl⟩ := mem_iUnion.mp hz
    exact ⟨w, hw, (eq w).symm.trans (congrArg f he)⟩
  rw [he]
  refine isOpen_iUnion fun i ↦ open_arm _ ((ho.isOpenMap_subtypeVal _ hu).preimage
    (continuous_const.prodMk continuous_id)) ?_
  rintro ⟨w, _, he⟩
  apply w.prop
  rw [he]

end TopologyByExample.IndependentProjection.Bands
