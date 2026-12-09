/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Theorems.ClosedImageNormality
public import Mathlib.Topology.LocalAtTarget

/-!
# A compact completely normal space does not map onto the cube `[0, 1]^{ω₁}`

The Tychonoff plank `[0, ω₁] × [0, ω]` is compact, Hausdorff and has `ℵ₁` clopen sets separating
its points (the sets `[0, α] × [0, ω]` for countable `α` and `[0, ω₁] × {n}` for natural `n`).
Their indicators give a continuous injection of the plank into the cube `[0, 1]^{ω₁ ⊔ ω}`, which
is an embedding because the plank is compact. So the cube `[0, 1]^I`, for any index set `I` of
cardinality `ℵ₁`, contains a copy of the deleted Tychonoff plank, which is not normal.

If `f : X → [0, 1]^I` is a continuous surjection from a compact space, `f` is a closed map, and
for every subset `Y` of the cube the restriction `f⁻¹(Y) → Y` is again a closed continuous
surjection. When `X` is completely normal, `f⁻¹(Y)` is normal, hence so is `Y`. Taking `Y` the
copy of the deleted plank gives a contradiction
(`not_exists_continuous_surjective_cube_of_completelyNormalSpace`). This is a standard argument;
the particular embedding of the plank is written out here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Cardinal OnePoint Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1126

/-- The point `1` or `0` of `[0, 1]`, according to a Boolean. -/
noncomputable def boolToUnit (t : Bool) : Icc (0 : ℝ) 1 := bif t then 1 else 0

/-- `boolToUnit` is injective. -/
theorem boolToUnit_injective : Injective boolToUnit := by
  intro s t h
  cases s <;> cases t <;> first
    | rfl
    | (exfalso; have := congrArg Subtype.val h; norm_num [boolToUnit] at this)

/-- The indicator of a clopen set, as a map into `[0, 1]`, is continuous. -/
theorem continuous_boolToUnit_boolIndicator {X : Type*} [TopologicalSpace X] {S : Set X}
    (hS : IsClopen S) : Continuous fun x ↦ boolToUnit (S.boolIndicator x) :=
  (continuous_of_discreteTopology (f := boolToUnit)).comp
    ((continuous_boolIndicator_iff_isClopen S).2 hS)

/-- Equal indicator values mean equal membership. -/
theorem mem_iff_of_boolToUnit_eq {X : Type*} {S : Set X} {x y : X}
    (h : boolToUnit (S.boolIndicator x) = boolToUnit (S.boolIndicator y)) : x ∈ S ↔ y ∈ S := by
  have h' := boolToUnit_injective h
  simp only [Set.boolIndicator] at h'
  by_cases hx : x ∈ S <;> by_cases hy : y ∈ S <;> simp_all

/-- The clopen set `[0, α]` of `[0, ω₁]`. -/
noncomputable def lowerClopen (α : OmegaOne) : Set (OnePoint OmegaOne) := (↑) '' Iic α

/-- Each `[0, α]` is clopen in `[0, ω₁]`. -/
theorem isClopen_lowerClopen (α : OmegaOne) : IsClopen (lowerClopen α) :=
  ⟨isClosed_image_coe.2 ⟨isClosed_Iic, OmegaOne.isCompact_Iic α⟩,
    isOpen_image_coe.2 (OmegaOne.isOpen_Iic α)⟩

/-- Each finite point is isolated in `[0, ω]`. -/
theorem isClopen_singleton_coe_nat (n : ℕ) : IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  rw [← image_singleton]
  exact ⟨isClosed_image_coe.2 ⟨isClosed_discrete _, isCompact_singleton⟩,
    isOpen_image_coe.2 (isOpen_discrete _)⟩

/-- The embedding of the Tychonoff plank into the cube `[0, 1]^{ω₁ ⊔ ω}`. -/
noncomputable def plankToCube (p : OnePoint OmegaOne × OnePoint ℕ) :
    OmegaOne ⊕ ℕ → Icc (0 : ℝ) 1 :=
  Sum.elim (fun α ↦ boolToUnit ((lowerClopen α).boolIndicator p.1))
    (fun n ↦ boolToUnit (({(n : OnePoint ℕ)} : Set (OnePoint ℕ)).boolIndicator p.2))

/-- The map of the plank into the cube is continuous. -/
theorem continuous_plankToCube : Continuous plankToCube := by
  refine continuous_pi fun i ↦ ?_
  rcases i with α | n
  · exact (continuous_boolToUnit_boolIndicator (isClopen_lowerClopen α)).comp continuous_fst
  · exact (continuous_boolToUnit_boolIndicator (isClopen_singleton_coe_nat n)).comp
      continuous_snd

/-- A countable ordinal `b` lies in `[0, a]` iff `b ≤ a`. -/
theorem coe_mem_lowerClopen {a b : OmegaOne} : (b : OnePoint OmegaOne) ∈ lowerClopen a ↔ b ≤ a := by
  simp [lowerClopen]

/-- The point `ω₁` lies in no `[0, a]`. -/
theorem infty_notMem_lowerClopen (a : OmegaOne) : (∞ : OnePoint OmegaOne) ∉ lowerClopen a := by
  simp [lowerClopen]

/-- The sets `[0, α]` separate the points of `[0, ω₁]`. -/
theorem eq_of_forall_mem_lowerClopen_iff {x y : OnePoint OmegaOne}
    (h : ∀ α, x ∈ lowerClopen α ↔ y ∈ lowerClopen α) : x = y := by
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe b => exact absurd ((h b).2 (coe_mem_lowerClopen.2 le_rfl)) (infty_notMem_lowerClopen b)
  | coe a =>
    induction y using OnePoint.rec with
    | infty => exact absurd ((h a).1 (coe_mem_lowerClopen.2 le_rfl)) (infty_notMem_lowerClopen a)
    | coe b =>
      exact congrArg _ (le_antisymm (coe_mem_lowerClopen.1 ((h b).2 (coe_mem_lowerClopen.2 le_rfl)))
        (coe_mem_lowerClopen.1 ((h a).1 (coe_mem_lowerClopen.2 le_rfl))))

/-- The finite singletons separate the points of `[0, ω]`. -/
theorem eq_of_forall_mem_singleton_iff {x y : OnePoint ℕ}
    (h : ∀ n : ℕ, x ∈ ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) ↔
      y ∈ ({(n : OnePoint ℕ)} : Set (OnePoint ℕ))) : x = y := by
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe m => exact absurd ((h m).2 rfl) (by simp)
  | coe n => exact ((h n).1 rfl).symm

/-- The map of the plank into the cube is injective. -/
theorem injective_plankToCube : Injective plankToCube := by
  rintro ⟨x₁, x₂⟩ ⟨y₁, y₂⟩ h
  refine Prod.ext (eq_of_forall_mem_lowerClopen_iff fun α ↦ ?_)
    (eq_of_forall_mem_singleton_iff fun n ↦ ?_)
  · exact mem_iff_of_boolToUnit_eq (congrFun h (Sum.inl α))
  · exact mem_iff_of_boolToUnit_eq (congrFun h (Sum.inr n))

/-- The plank is embedded as a closed subset of the cube. -/
theorem isClosedEmbedding_plankToCube : IsClosedEmbedding plankToCube :=
  continuous_plankToCube.isClosedEmbedding injective_plankToCube

/-- The type `OmegaOne` of countable ordinals has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = aleph 1 := by
  change #(Ordinal.omega 1).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- The index set `ω₁ ⊔ ω` has cardinality `ℵ₁`. -/
theorem mk_omegaOne_sum_nat : #(OmegaOne ⊕ ℕ) = aleph 1 := by
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, mk_nat]
  exact add_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1)

/-- For every index set `I` of cardinality `ℵ₁` the Tychonoff plank embeds in `[0, 1]^I`. -/
theorem exists_isEmbedding_plank_cube (I : Type) (hI : #I = aleph 1) :
    ∃ φ : OnePoint OmegaOne × OnePoint ℕ → (I → Icc (0 : ℝ) 1), IsEmbedding φ := by
  obtain ⟨e⟩ := Cardinal.eq.1 (hI.trans mk_omegaOne_sum_nat.symm)
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ : I ↦ Icc (0 : ℝ) 1) e.symm) ∘ plankToCube,
    (Homeomorph.isEmbedding _).comp isClosedEmbedding_plankToCube.isEmbedding⟩

/-- If `f : X → Y` is a closed continuous surjection from a completely normal space, every
subspace of `Y` is normal. -/
theorem normalSpace_subset_of_closed_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompletelyNormalSpace X] {f : X → Y} (hc : Continuous f)
    (hf : IsClosedMap f) (hs : Surjective f) (S : Set Y) : NormalSpace S :=
  normalSpace_of_closed_continuous_surjective (hc.restrictPreimage (s := S))
    (IsClosedMap.restrictPreimage hf S) (S.restrictPreimage_surjective hs)

/-- **A compact completely normal space admits no continuous surjection onto `[0, 1]^{ω₁}`.**
The cube contains a copy of the deleted Tychonoff plank, which is not normal, while every
subspace of a closed continuous image of a completely normal space is normal. -/
theorem not_exists_continuous_surjective_cube_of_completelyNormalSpace (X : Type*)
    [TopologicalSpace X] [CompactSpace X] [CompletelyNormalSpace X] (I : Type)
    (hI : #I = aleph 1) :
    ¬ ∃ f : X → (I → Icc (0 : ℝ) 1), Continuous f ∧ Surjective f := by
  rintro ⟨f, hc, hs⟩
  obtain ⟨φ, hφ⟩ := exists_isEmbedding_plank_cube I hI
  set D : Set (OnePoint OmegaOne × OnePoint ℕ) := {(∞, ∞)}ᶜ
  have hψ : IsEmbedding (φ ∘ ((↑) : D → OnePoint OmegaOne × OnePoint ℕ)) :=
    hφ.comp IsEmbedding.subtypeVal
  have hY := normalSpace_subset_of_closed_surjective hc hc.isClosedMap hs
    (range (φ ∘ ((↑) : D → OnePoint OmegaOne × OnePoint ℕ)))
  exact TychonoffPlank.not_normalSpace_deleted_onePoint
    hψ.toHomeomorph.isClosedEmbedding.normalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp1126
