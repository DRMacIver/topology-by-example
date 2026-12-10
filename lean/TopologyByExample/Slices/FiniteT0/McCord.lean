/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.AlgebraicTopology.SingularHomology.HomologyZero
public import Mathlib.Analysis.Convex.PathConnected
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.DimensionGroup
public import TopologyByExample.Slices.FiniteT0.McCordGluing

/-!
# McCord's comparison map for finite partial orders

The order complex is represented by nonnegative barycentric coordinates with
chain support and total mass one. For the upper-set topology, the comparison
map sends each point to its greatest supported vertex. The inverse image of a
principal upper set is contracted by normalizing its mass on that set and then
moving linearly to the principal vertex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.McCord

universe u

variable {α : Type u} [PartialOrder α] [Fintype α]

/-- The realization of the order complex using barycentric coordinates in the
product Euclidean topology. -/
@[expose] def Realization (α : Type u) [PartialOrder α] [Fintype α] :=
  { w : α → ℝ // (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
    ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a }

instance : TopologicalSpace (Realization α) :=
  inferInstanceAs (TopologicalSpace {w : α → ℝ //
    (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
      ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a})

/-- The geometric order realization is a compact subspace of the coordinate cube. -/
theorem compactSpace_realization : CompactSpace (Realization α) := by
  classical
  let S : Set (α → ℝ) := {w | (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
    ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a}
  suffices h : IsCompact S from isCompact_iff_compactSpace.mp h
  have hclosed : IsClosed S := by
    have h₁ : IsClosed {w : α → ℝ | ∀ a, 0 ≤ w a} := by
      rw [show {w : α → ℝ | ∀ a, 0 ≤ w a} = ⋂ a, {w | 0 ≤ w a} by ext; simp]
      exact isClosed_iInter fun a ↦ isClosed_le continuous_const (continuous_apply a)
    have h₂ : IsClosed {w : α → ℝ | (∑ a, w a) = 1} :=
      isClosed_eq (continuous_finsetSum _ fun a _ ↦ continuous_apply a) continuous_const
    have h₃ : IsClosed {w : α → ℝ |
        ∀ a b, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a} := by
      rw [show {w : α → ℝ | ∀ a b, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a} =
        ⋂ a, ⋂ b, {w | 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a} by ext; simp]
      refine isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ ?_
      by_cases hab : a ≤ b ∨ b ≤ a
      · simp [hab]
      · have ha : IsOpen {w : α → ℝ | 0 < w a} :=
          isOpen_lt continuous_const (continuous_apply a)
        have hb : IsOpen {w : α → ℝ | 0 < w b} :=
          isOpen_lt continuous_const (continuous_apply b)
        rw [show {w : α → ℝ | 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a} =
          ({w | 0 < w a} ∩ {w | 0 < w b})ᶜ by
            ext w
            simp only [mem_ofPred_eq, hab, mem_compl_iff, mem_inter_iff]
            tauto]
        exact (ha.inter hb).isClosed_compl
    exact h₁.inter (h₂.inter h₃)
  apply (isCompact_Icc (a := (0 : α → ℝ)) (b := (1 : α → ℝ))).of_isClosed_subset hclosed
  intro w hw
  exact ⟨hw.1, fun a ↦ calc
    w a ≤ ∑ b, w b := Finset.single_le_sum (fun b _ ↦ hw.1 b) (Finset.mem_univ a)
    _ = 1 := hw.2.1⟩

namespace Realization

/-- The barycentric weight of a vertex. -/
@[expose] def weight (w : Realization α) (a : α) : ℝ := w.val a

theorem weight_nonneg (w : Realization α) (a : α) : 0 ≤ w.weight a :=
  w.property.1 a

theorem sum_weight (w : Realization α) : ∑ a, w.weight a = 1 :=
  w.property.2.1

theorem weight_comparable (w : Realization α) {a b : α}
    (ha : 0 < w.weight a) (hb : 0 < w.weight b) : a ≤ b ∨ b ≤ a :=
  w.property.2.2 ha hb

@[fun_prop]
theorem continuous_weight (a : α) : Continuous (fun w : Realization α ↦ w.weight a) :=
  (continuous_apply a).comp continuous_subtypeVal

/-- Every point has at least one positive coordinate. -/
theorem exists_pos_weight (w : Realization α) : ∃ a, 0 < w.weight a := by
  classical
  by_contra! h
  have hzero (a : α) : w.weight a = 0 := le_antisymm (h a) (w.weight_nonneg a)
  have hsum := w.sum_weight
  simp only [hzero, Finset.sum_const_zero, zero_ne_one] at hsum

/-- Every barycentric point has a greatest supported vertex. -/
theorem exists_greatest_vertex (w : Realization α) :
    ∃ a, 0 < w.weight a ∧ ∀ b, 0 < w.weight b → b ≤ a := by
  obtain ⟨a, ha⟩ := w.exists_pos_weight
  obtain ⟨b, _, hb⟩ := Finite.exists_le_maximal (p := fun c ↦ 0 < w.weight c) ha
  refine ⟨b, hb.1, fun c hc ↦ ?_⟩
  exact (w.weight_comparable hc hb.1).elim id (hb.2 hc)

/-- The largest vertex of the support of a barycentric point. -/
def greatestVertex (w : Realization α) : α := w.exists_greatest_vertex.choose

theorem weight_greatestVertex_pos (w : Realization α) :
    0 < w.weight w.greatestVertex :=
  w.exists_greatest_vertex.choose_spec.1

theorem le_greatestVertex (w : Realization α) {a : α} (ha : 0 < w.weight a) :
    a ≤ w.greatestVertex :=
  w.exists_greatest_vertex.choose_spec.2 a ha

/-- For an upper set, the greatest vertex lies in that set exactly when the
support meets it. -/
theorem greatestVertex_mem_iff (w : Realization α) {s : Set α} (hs : IsUpperSet s) :
    w.greatestVertex ∈ s ↔ ∃ a ∈ s, 0 < w.weight a :=
  ⟨fun h ↦ ⟨_, h, w.weight_greatestVertex_pos⟩,
    fun ⟨_, ha, hp⟩ ↦ hs (w.le_greatestVertex hp) ha⟩

/-- McCord's comparison map to the finite partial order with the upper-set topology. -/
@[expose] def comparison : C(Realization α, WithUpperSet α) where
  toFun w := WithUpperSet.toUpperSet w.greatestVertex
  continuous_toFun := by
    rw [continuous_def]
    intro s hs
    have heq : (fun w : Realization α ↦ WithUpperSet.toUpperSet w.greatestVertex) ⁻¹' s =
        ⋃ a : WithUpperSet.toUpperSet ⁻¹' s, {w | 0 < w.weight a.val} := by
      ext w
      change w.greatestVertex ∈ WithUpperSet.toUpperSet ⁻¹' s ↔ _
      rw [w.greatestVertex_mem_iff
        (WithUpperSet.isUpperSet_toUpperSet_preimage.mpr hs), Set.mem_iUnion]
      exact ⟨fun ⟨a, ha, hp⟩ ↦ ⟨⟨a, ha⟩, hp⟩, fun ⟨a, hp⟩ ↦ ⟨a, a.property, hp⟩⟩
    rw [heq]
    exact isOpen_iUnion fun a ↦ isOpen_lt continuous_const (continuous_weight a.val)

/-- The vertex at a given point has all barycentric mass there. -/
def vertex (a : α) : Realization α := by
  classical
  refine ⟨fun b ↦ if b = a then 1 else 0, ?_, ?_, ?_⟩
  · intro b
    by_cases h : b = a <;> simp [h]
  · simp
  · intro b c hb hc
    have hb' : b = a := by by_contra h; simp [h] at hb
    have hc' : c = a := by by_contra h; simp [h] at hc
    subst b
    subst c
    exact Or.inl le_rfl

@[simp]
theorem vertex_weight (a b : α) [DecidableEq α] :
    (vertex a).weight b = if b = a then 1 else 0 := by
  by_cases h : b = a
  · subst b
    simp [vertex, weight]
  · simp [vertex, weight, h]

@[simp]
theorem comparison_vertex (a : α) : comparison (vertex a) = WithUpperSet.toUpperSet a := by
  classical
  have ha := (vertex a).weight_greatestVertex_pos
  rw [vertex_weight] at ha
  have h : (vertex a).greatestVertex = a := by
    by_contra h
    simp [h] at ha
  exact congrArg WithUpperSet.toUpperSet h

/-- The comparison map hits every vertex of the finite space. -/
theorem comparison_surjective : Function.Surjective (comparison (α := α)) :=
  fun a ↦ ⟨vertex (WithUpperSet.ofUpperSet a), by simp⟩


/-- The inverse image of an upper set under the comparison. -/
abbrev OpenFiber (s : Set α) := {w : Realization α // w.greatestVertex ∈ s}

private noncomputable def onSet (s : Set α) (w : Realization α) (a : α) : ℝ := by
  classical
  exact if a ∈ s then w.weight a else 0

private theorem onSet_nonneg (s : Set α) (w : Realization α) (a : α) :
    0 ≤ onSet s w a := by
  classical
  by_cases ha : a ∈ s <;> simp [onSet, ha, w.weight_nonneg]

private theorem continuous_onSet (s : Set α) (a : α) :
    Continuous (fun w : Realization α ↦ onSet s w a) := by
  classical
  by_cases ha : a ∈ s
  · simpa [onSet, ha] using continuous_weight a
  · simpa [onSet, ha] using (continuous_const (y := (0 : ℝ)) :
      Continuous (fun _ : Realization α ↦ (0 : ℝ)))

private noncomputable def mass (s : Set α) (w : Realization α) : ℝ :=
  ∑ a, onSet s w a

private theorem mass_pos {s : Set α} (w : OpenFiber s) : 0 < mass s w.val := by
  classical
  have h : 0 < onSet s w.val w.val.greatestVertex := by
    simpa [onSet, w.property] using w.val.weight_greatestVertex_pos
  apply h.trans_le
  apply Finset.single_le_sum (fun a _ ↦ onSet_nonneg s w.val a) (Finset.mem_univ _)

private theorem continuous_mass (s : Set α) : Continuous (mass s : Realization α → ℝ) :=
  continuous_finsetSum _ fun a _ ↦ continuous_onSet s a

private theorem continuous_iff_weight {X : Type*} [TopologicalSpace X]
    {f : X → Realization α} : Continuous f ↔ ∀ a, Continuous (fun x ↦ (f x).weight a) := by
  let S : Set (α → ℝ) := {w | (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
    ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a}
  let g : X → S := f
  change Continuous g ↔ ∀ a, Continuous (fun x ↦ (g x).val a)
  exact (IsInducing.subtypeVal (t := S)).continuous_iff.trans
    (continuous_pi_iff (f := Subtype.val ∘ g))

private noncomputable def normalize {s : Set α} (w : OpenFiber s) : Realization α :=
  ⟨fun a ↦ onSet s w.val a / mass s w.val,
    fun a ↦ div_nonneg (onSet_nonneg s w.val a) (mass_pos w).le,
    by rw [← Finset.sum_div]; exact div_self (mass_pos w).ne',
    by
      intro a b ha hb
      have hpos (c : α) (hc : 0 < onSet s w.val c / mass s w.val) :
          0 < w.val.weight c := by
        classical
        by_cases hm : c ∈ s
        · simpa only [onSet, ite_eq_left hm, div_pos_iff_of_pos_right (mass_pos w)] using hc
        · simp [onSet, hm] at hc
      exact w.val.weight_comparable (hpos a ha) (hpos b hb)⟩

private theorem normalize_support {s : Set α} (w : OpenFiber s) {a : α}
    (ha : 0 < (normalize w).weight a) : a ∈ s ∧ 0 < w.val.weight a := by
  classical
  change 0 < onSet s w.val a / mass s w.val at ha
  by_cases hm : a ∈ s
  · refine ⟨hm, ?_⟩
    simpa only [onSet, ite_eq_left hm, div_pos_iff_of_pos_right (mass_pos w)] using ha
  · simp [onSet, hm] at ha

private theorem continuous_normalize (s : Set α) :
    Continuous (normalize : OpenFiber s → Realization α) := by
  rw [continuous_iff_weight]
  intro a
  exact ((continuous_onSet s a).comp continuous_subtypeVal).div
    ((continuous_mass s).comp continuous_subtypeVal) (fun w ↦ (mass_pos w).ne')

private noncomputable def normalizeFiber {s : Set α} (w : OpenFiber s) : OpenFiber s :=
  ⟨normalize w, (normalize_support w (normalize w).weight_greatestVertex_pos).1⟩

private theorem continuous_normalizeFiber (s : Set α) :
    Continuous (normalizeFiber : OpenFiber s → OpenFiber s) :=
  (continuous_normalize s).subtype_mk _

private def JointChain (w z : Realization α) : Prop :=
  ∀ ⦃a b⦄, 0 < w.weight a → 0 < z.weight b → a ≤ b ∨ b ≤ a

private theorem mix_pos_support (t : I) (w z : Realization α) {a : α}
    (ha : 0 < (1 - (t : ℝ)) * w.weight a + t * z.weight a) :
    0 < w.weight a ∨ 0 < z.weight a := by
  by_contra! hn
  have hw : w.weight a = 0 := le_antisymm hn.1 (w.weight_nonneg a)
  have hz : z.weight a = 0 := le_antisymm hn.2 (z.weight_nonneg a)
  simp [hw, hz] at ha

private noncomputable def mix (t : I) (w z : Realization α) (h : JointChain w z) :
    Realization α :=
  ⟨fun a ↦ (1 - (t : ℝ)) * w.weight a + t * z.weight a,
    fun a ↦ add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) (w.weight_nonneg a))
      (mul_nonneg t.property.1 (z.weight_nonneg a)),
    by simp only [Finset.sum_add_distrib, ← Finset.mul_sum, w.sum_weight, z.sum_weight,
      mul_one, sub_add_cancel],
    by
      intro a b ha hb
      rcases mix_pos_support t w z ha with ha | ha <;>
        rcases mix_pos_support t w z hb with hb | hb
      · exact w.weight_comparable ha hb
      · exact h ha hb
      · exact (h hb ha).symm
      · exact z.weight_comparable ha hb⟩

private theorem mix_zero (w z : Realization α) (h : JointChain w z) : mix 0 w z h = w := by
  apply Subtype.ext
  funext a
  change (1 - ((0 : I) : ℝ)) * w.weight a + ((0 : I) : ℝ) * z.weight a = w.weight a
  simp

private theorem mix_one (w z : Realization α) (h : JointChain w z) : mix 1 w z h = z := by
  apply Subtype.ext
  funext a
  change (1 - ((1 : I) : ℝ)) * w.weight a + ((1 : I) : ℝ) * z.weight a = z.weight a
  simp

private theorem continuous_mix {X : Type*} [TopologicalSpace X]
    {t : X → I} {w z : X → Realization α} (ht : Continuous t)
    (hw : Continuous w) (hz : Continuous z) (h : ∀ x, JointChain (w x) (z x)) :
    Continuous (fun x ↦ mix (t x) (w x) (z x) (h x)) := by
  rw [continuous_iff_weight]
  intro a
  change Continuous (fun x ↦ (1 - (t x : ℝ)) * (w x).weight a + t x * (z x).weight a)
  have ht' : Continuous (fun x ↦ (t x : ℝ)) := continuous_subtypeVal.comp ht
  exact ((continuous_const.sub ht').mul ((continuous_weight a).comp hw)).add
    (ht'.mul ((continuous_weight a).comp hz))

private theorem mix_mem_fiber {s : Set α} (hs : IsUpperSet s) (t : I)
    (w z : OpenFiber s) (h : JointChain w.val z.val) :
    (mix t w.val z.val h).greatestVertex ∈ s := by
  by_cases ht : t = 1
  · subst t
    rw [mix_one]
    exact z.property
  · rw [(mix t w.val z.val h).greatestVertex_mem_iff hs]
    refine ⟨w.val.greatestVertex, w.property, ?_⟩
    have ht' : (t : ℝ) < 1 :=
      lt_of_le_of_ne t.property.2 (fun heq ↦ ht (Subtype.ext heq))
    exact add_pos_of_pos_of_nonneg
      (mul_pos (sub_pos.mpr ht') w.val.weight_greatestVertex_pos)
      (mul_nonneg t.property.1 (z.val.weight_nonneg _))

private noncomputable def interpolateFiber {X : Type*} [TopologicalSpace X]
    {s : Set α} (hs : IsUpperSet s) (f g : C(X, OpenFiber s))
    (h : ∀ x, JointChain (f x).val (g x).val) : f.Homotopy g where
  toFun tx := ⟨mix tx.1 (f tx.2).val (g tx.2).val (h tx.2),
    mix_mem_fiber hs tx.1 (f tx.2) (g tx.2) (h tx.2)⟩
  continuous_toFun :=
    (continuous_mix continuous_fst
      ((continuous_subtypeVal.comp f.continuous).comp continuous_snd)
      ((continuous_subtypeVal.comp g.continuous).comp continuous_snd)
      (fun tx ↦ h tx.2)).subtype_mk _
  map_zero_left x := Subtype.ext (mix_zero (f x).val (g x).val (h x))
  map_one_left x := Subtype.ext (mix_one (f x).val (g x).val (h x))

/-- The inverse image of every principal open set under McCord's comparison
map is contractible. -/
theorem contractibleSpace_openFiber_Ici (a : α) : ContractibleSpace (OpenFiber (Ici a)) := by
  classical
  let b : OpenFiber (Ici a) := ⟨vertex a, by
    have h := comparison_vertex a
    change WithUpperSet.toUpperSet (vertex a).greatestVertex = WithUpperSet.toUpperSet a at h
    have heq : (vertex a).greatestVertex = a := congrArg WithUpperSet.ofUpperSet h
    rw [heq]
    exact le_rfl⟩
  let n : C(OpenFiber (Ici a), OpenFiber (Ici a)) :=
    ⟨normalizeFiber, continuous_normalizeFiber _⟩
  have h₁ : (ContinuousMap.id _).Homotopic n :=
    ⟨interpolateFiber (IsUpperSet.Ici (a := a)) _ _ (fun w _ _ ha hb ↦
      w.val.weight_comparable ha (normalize_support w hb).2)⟩
  have h₂ : n.Homotopic (ContinuousMap.const _ b) := by
    refine ⟨interpolateFiber (IsUpperSet.Ici (a := a)) _ _ (fun w c d hc hd ↦ ?_)⟩
    change 0 < (vertex a).weight d at hd
    rw [vertex_weight] at hd
    have hd' : d = a := by
      by_contra h
      simp [h] at hd
    subst d
    exact Or.inr (normalize_support w hc).1
  exact (contractible_iff_id_nullhomotopic _).2 ⟨b, h₁.trans h₂⟩


private theorem vertex_weight_pos_iff (a b : α) :
    0 < (vertex a).weight b ↔ b = a := by
  classical
  rw [vertex_weight]
  by_cases h : b = a <;> simp [h]

private theorem joined_of_jointChain (w z : Realization α) (h : JointChain w z) :
    Joined w z :=
  ⟨{ toFun := fun t ↦ mix t w z h
     continuous_toFun := continuous_mix continuous_id continuous_const continuous_const fun _ ↦ h
     source' := mix_zero _ _ _
     target' := mix_one _ _ _ }⟩

/-- A point lies in the same path component as its greatest supported vertex. -/
theorem joined_vertex_greatestVertex (w : Realization α) :
    Joined w (vertex w.greatestVertex) :=
  joined_of_jointChain _ _ fun _ _ ha hb ↦
    Or.inl ((vertex_weight_pos_iff _ _).mp hb ▸ w.le_greatestVertex ha)

/-- Comparable vertices are joined by an edge in the order complex. -/
theorem joined_vertex_vertex_of_le {a b : α} (h : a ≤ b) : Joined (vertex a) (vertex b) := by
  apply joined_of_jointChain
  intro c d hc hd
  rw [(vertex_weight_pos_iff _ _).mp hc, (vertex_weight_pos_iff _ _).mp hd]
  exact Or.inl h

omit [Fintype α] in
private theorem eqvGen_le_of_joined {a b : α}
    (h : Joined (WithUpperSet.toUpperSet a) (WithUpperSet.toUpperSet b)) :
    Relation.EqvGen (fun a b : α ↦ a ≤ b) a b := by
  let s : Set (WithUpperSet α) := {x | Relation.EqvGen (fun a b : α ↦ a ≤ b) a
    (WithUpperSet.ofUpperSet x)}
  have hs : IsOpen s := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    (fun _ _ hxy hx ↦ .trans _ _ _ hx (.rel _ _ hxy))
  have hc : IsOpen sᶜ := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    (fun _ _ hxy hx hy ↦ hx (.trans _ _ _ hy (.symm _ _ (.rel _ _ hxy))))
  obtain ⟨p⟩ := h
  have hp : IsClopen (p ⁻¹' s) :=
    ⟨(isOpen_compl_iff.mp hc).preimage p.continuous, hs.preimage p.continuous⟩
  have h0 : (0 : I) ∈ p ⁻¹' s := by
    change p 0 ∈ s
    rw [p.source]
    exact .refl a
  have h1 : (1 : I) ∈ p ⁻¹' s := by rw [hp.eq_univ ⟨0, h0⟩]; trivial
  change p 1 ∈ s at h1
  rwa [p.target] at h1

private theorem joined_vertices_of_eqvGen {a b : α}
    (h : Relation.EqvGen (fun a b : α ↦ a ≤ b) a b) : Joined (vertex a) (vertex b) := by
  induction h with
  | rel _ _ h => exact joined_vertex_vertex_of_le h
  | refl _ => exact Joined.refl _
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ hp hq => exact hp.trans hq

/-- The McCord map reflects and preserves which points are joined by paths. -/
theorem joined_iff_comparison_joined (w z : Realization α) :
    Joined w z ↔ Joined (comparison w) (comparison z) := by
  refine ⟨fun h ↦ h.map comparison.continuous, fun h ↦ ?_⟩
  have hverts := joined_vertices_of_eqvGen (eqvGen_le_of_joined h)
  exact w.joined_vertex_greatestVertex.trans (hverts.trans z.joined_vertex_greatestVertex.symm)

private noncomputable def comparisonZerothHomotopy :
    ZerothHomotopy (Realization α) → ZerothHomotopy (WithUpperSet α) :=
  ZerothHomotopy.lift (ZerothHomotopy.mk ∘ comparison) fun {_ _} p ↦
    ZerothHomotopy.sound (Path.map p comparison.continuous)

/-- The McCord map induces a bijection between path components. -/
noncomputable def zerothHomotopyEquiv :
    ZerothHomotopy (Realization α) ≃ ZerothHomotopy (WithUpperSet α) :=
  Equiv.ofBijective comparisonZerothHomotopy (by
    constructor
    · intro x y h
      induction x using ZerothHomotopy.rec with
      | mk w =>
        induction y using ZerothHomotopy.rec with
        | mk z =>
          apply Quotient.sound
          exact (joined_iff_comparison_joined w z).mpr (@Quotient.exact _ (pathSetoid _) _ _ h)
    · intro z
      induction z using ZerothHomotopy.rec with
      | mk a =>
        obtain ⟨w, hw⟩ := comparison_surjective a
        exact ⟨ZerothHomotopy.mk w, congrArg ZerothHomotopy.mk hw⟩)

@[simp]
theorem zerothHomotopyEquiv_mk (w : Realization α) :
    zerothHomotopyEquiv (ZerothHomotopy.mk w) = ZerothHomotopy.mk (comparison w) := by
  change comparisonZerothHomotopy (ZerothHomotopy.mk w) = _
  rw [comparisonZerothHomotopy, ZerothHomotopy.lift_mk]
  rfl

open CategoryTheory CategoryTheory.Limits AlgebraicTopology in
/-- The order complex and the finite space have isomorphic zeroth singular homology. -/
noncomputable def singularHomologyZeroIso {C : Type*} [Category C] [HasCoproducts.{u} C]
    [Preadditive C] [CategoryWithHomology C] (R : C) :
    ((singularHomologyFunctor C 0).obj R).obj (TopCat.of (Realization α)) ≅
    ((singularHomologyFunctor C 0).obj R).obj (TopCat.of (WithUpperSet α)) :=
  (TopCat.of (Realization α)).singularHomology₀Iso R ≪≫
    (sigmaConst.obj R).mapIso zerothHomotopyEquiv.toIso ≪≫
    ((TopCat.of (WithUpperSet α)).singularHomology₀Iso R).symm

/-- McCord's comparison map induces a quasi-isomorphism on concrete singular chains. -/
theorem comparison_quasiIso (R : Type) [CommRing R] :
    QuasiIso (concreteSingularChainMap R (comparison (α := α))) := by
  let : PartialOrder (WithUpperSet α) := ‹PartialOrder α›
  let : Finite (WithUpperSet α) := Finite.of_equiv α WithUpperSet.toUpperSet
  refine quasiIso_of_principalOpen R comparison (fun a ↦ ?_)
  let : ContractibleSpace (comparison (α := α) ⁻¹' Ici a : Set (Realization α)) :=
    contractibleSpace_openFiber_Ici (WithUpperSet.ofUpperSet a)
  let : ContractibleSpace (Ici a) := FinitePoset.contractibleSpace_Ici a
  exact quasiIso_concreteSingularChainMap_of_contractible R _

/-- McCord's comparison map induces an isomorphism on singular homology in every degree. -/
theorem isIso_singularHomologyMap_comparison (R : Type) [CommRing R] (n : ℕ) :
    CategoryTheory.IsIso (singularHomologyMap R (comparison (α := α)) n) :=
  (quasiIso_concreteSingularChainMap_iff R _).mp (comparison_quasiIso R) n

assert_standard_axioms comparison_quasiIso
assert_standard_axioms isIso_singularHomologyMap_comparison

end Realization

end TopologyByExample.McCord

namespace TopologyByExample.FiniteT0

open CategoryTheory

/-- The geometric realization of the specialization order of a finite T₀ space. -/
abbrev OrderRealization (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X] :=
  @McCord.Realization X (specializationOrder X) (Fintype.ofFinite X)

/-- The order realization of a path-connected finite space is path-connected. -/
theorem orderRealization_pathConnected (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X]
    [PathConnectedSpace X] : PathConnectedSpace (OrderRealization X) := by
  let : PartialOrder X := specializationOrder X
  let : Fintype X := Fintype.ofFinite X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := X)
  let : PathConnectedSpace (WithUpperSet X) :=
    e.symm.surjective.pathConnectedSpace e.symm.continuous
  let w := McCord.Realization.vertex (Classical.choice (inferInstance : Nonempty X))
  exact pathConnectedSpace_iff_zerothHomotopy.mpr
    ⟨⟨ZerothHomotopy.mk w⟩, McCord.Realization.zerothHomotopyEquiv.subsingleton⟩

/-- The order realization and the original finite T₀ topology have isomorphic
singular homology with any commutative ring of coefficients. -/
noncomputable def singularHomologyOrderRealizationEquiv (X : Type*)
    [TopologicalSpace X] [Finite X] [T0Space X] (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R (OrderRealization X) n ≃ₗ[R] SingularHomology R X n := by
  let : PartialOrder X := specializationOrder X
  let : Fintype X := Fintype.ofFinite X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let f := McCord.Realization.comparison (α := X)
  let : IsIso (singularHomologyMap R f n) :=
    McCord.Realization.isIso_singularHomologyMap_comparison R n
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := X)
  exact (asIso (singularHomologyMap R f n)).toLinearEquiv.trans
    (homotopyEquivSingularHomologyEquiv R e.toHomotopyEquiv n)

assert_standard_axioms singularHomologyOrderRealizationEquiv

end TopologyByExample.FiniteT0
