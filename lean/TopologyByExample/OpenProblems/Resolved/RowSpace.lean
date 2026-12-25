/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GridSpace
import Mathlib.LinearAlgebra.StdBasis

/-!
# A quadratic function which is not continuous

Pairs of finitely supported families indexed by `ℕ × L` are given the topology of uniform
convergence on each row, and the product topology over the rows. The coordinatewise product of the
two members of a pair is a quadratic function with values in the finitely supported families with
the supremum norm. It is not continuous, but its polar form is separately continuous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace BoundedContinuousFunction unitInterval Cardinal

namespace TopologyByExample.SharpGraphs

variable (F : Type) [NormedField F] [TrivialNorm F]
  (D L : Type) [TopologicalSpace D] [DiscreteTopology D] [TopologicalSpace L] [DiscreteTopology L]

/-- Families indexed by `ℕ × L`, with uniform convergence on each row. -/
abbrev Rows : Type := ℕ → Grid F L

/-- The families of rows with finite support. -/
def finRows : Submodule F (Rows F L) where
  carrier := {f | {p : ℕ × L | f p.1 p.2 ≠ 0}.Finite}
  zero_mem' := by simp
  add_mem' := fun {f g} hf hg ↦ (hf.union hg).subset fun d hd ↦ by
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hd (by simp [h.1, h.2])
  smul_mem' := fun c f hf ↦ hf.subset fun d hd h ↦ hd (by simp [h])

/-- The complete space containing the domain of the quadratic function. -/
abbrev Pairs : Type := Grid F D × (Rows F L × Rows F L)

/-- The domain of the quadratic function. -/
noncomputable def finPairs : Submodule F (Pairs F D L) :=
  (⊤ : Submodule F (Grid F D)).prod ((finRows F L).prod (finRows F L))

variable {F D L}

omit [TrivialNorm F] [DiscreteTopology D] [DiscreteTopology L] in
theorem mem_finPairs {a : Pairs F D L} :
    a ∈ finPairs F D L ↔ a.2.1 ∈ finRows F L ∧ a.2.2 ∈ finRows F L := by
  simp [finPairs, Submodule.mem_prod]

/-! ### Cutting, separability and cardinality -/

theorem Rows.cut_mem (t : I) {f : Rows F L} (hf : f ∈ finRows F L) :
    (fun n ↦ Grid.cut t (f n)) ∈ finRows F L :=
  Set.Finite.subset hf fun _ hd h ↦ hd (Grid.cut_apply_eq_zero t h)

instance : PathConnectedSpace (finPairs F D L) :=
  pathConnected_of_cut
    (fun t a ↦ ⟨(Grid.cut t a.val.1, fun n ↦ Grid.cut t (a.val.2.1 n),
      fun n ↦ Grid.cut t (a.val.2.2 n)), mem_finPairs.mpr
        ⟨Rows.cut_mem t (mem_finPairs.mp a.property).1,
          Rows.cut_mem t (mem_finPairs.mp a.property).2⟩⟩)
    (fun _ ↦ ((Grid.continuous_cut _).prodMk
      ((continuous_pi fun _ ↦ Grid.continuous_cut _).prodMk
        (continuous_pi fun _ ↦ Grid.continuous_cut _))).subtype_mk _)
    (fun _ ↦ Subtype.ext (Prod.ext (Grid.cut_zero _)
      (Prod.ext (funext fun _ ↦ Grid.cut_zero _) (funext fun _ ↦ Grid.cut_zero _))))
    (fun _ ↦ Subtype.ext (Prod.ext (Grid.cut_one _)
      (Prod.ext (funext fun _ ↦ Grid.cut_one _) (funext fun _ ↦ Grid.cut_one _))))

/-- The family of rows with a single entry. -/
noncomputable def Rows.unit (p : ℕ × L) (r : Base F) : Rows F L := by
  classical exact Pi.single p.1 (Grid.unit p.2 r)

theorem Rows.unit_self (p : ℕ × L) (r : Base F) : Rows.unit p r p.1 p.2 = r := by
  classical
  unfold Rows.unit
  rw [Pi.single_eq_same, Grid.unit_self]

theorem Rows.unit_of_ne {p q : ℕ × L} (h : q ≠ p) (r : Base F) :
    Rows.unit p r q.1 q.2 = 0 := by
  classical
  unfold Rows.unit
  by_cases h1 : q.1 = p.1
  · rw [h1, Pi.single_eq_same, Grid.unit_of_ne]
    exact fun h2 ↦ h (Prod.ext h1 h2)
  · rw [Pi.single_eq_of_ne h1]
    rfl

theorem Rows.unit_row_ne {p : ℕ × L} {n : ℕ} (h : n ≠ p.1) (r : Base F) :
    Rows.unit p r n = 0 := by
  classical
  unfold Rows.unit
  rw [Pi.single_eq_of_ne h]

theorem Rows.unit_mem (p : ℕ × L) (r : Base F) : Rows.unit p r ∈ finRows F L :=
  (finite_singleton p).subset fun q hq ↦ by
    by_contra h
    exact hq (Rows.unit_of_ne h r)

theorem Rows.continuous_unit (p : ℕ × L) : Continuous fun r : Base F ↦ Rows.unit p r := by
  classical
  exact (continuous_single (A := fun _ : ℕ ↦ Grid F L) p.1).comp (Grid.continuous_unit p.2)

theorem Rows.eq_sum_unit {f : Rows F L} {s : Finset (ℕ × L)}
    (hs : ∀ p, p ∉ s → f p.1 p.2 = 0) : f = ∑ p ∈ s, Rows.unit p (f p.1 p.2) := by
  classical
  funext n
  ext1 l
  rw [Finset.sum_apply, _root_.sum_apply]
  by_cases h : (n, l) ∈ s
  · rw [Finset.sum_eq_single_of_mem _ h fun d _ hd ↦ Rows.unit_of_ne (q := (n, l)) hd.symm _]
    exact (Rows.unit_self (n, l) _).symm
  · rw [hs _ h, Finset.sum_eq_zero fun d hd ↦
      Rows.unit_of_ne (q := (n, l)) (ne_of_mem_of_not_mem hd h).symm _]

instance [Countable F] [Countable L] : SeparableSpace (finRows F L) := by
  refine separable_of_sums (fun p r ↦ ⟨Rows.unit p r, Rows.unit_mem p r⟩)
    (fun d ↦ (Rows.continuous_unit d).subtype_mk _) fun x ↦ ?_
  have hx : {p : ℕ × L | x.val p.1 p.2 ≠ 0}.Finite := x.property
  refine ⟨hx.toFinset, fun p ↦ x.val p.1 p.2, Subtype.ext ?_⟩
  rw [AddSubmonoidClass.coe_finsetSum]
  exact Rows.eq_sum_unit fun d hd ↦ by
    by_contra h
    exact hd (hx.mem_toFinset.mpr h)

omit [DiscreteTopology D] in
theorem separableSpace_finPairs [Countable F] [Countable L] [SeparableSpace (Grid F D)] :
    SeparableSpace (finPairs F D L) := by
  let f (x : Grid F D × (finRows F L × finRows F L)) : finPairs F D L :=
    ⟨(x.1, x.2.1.val, x.2.2.val), mem_finPairs.mpr ⟨x.2.1.property, x.2.2.property⟩⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_fst.prodMk ?_) _
    exact (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)).prodMk
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))
  refine (Surjective.denseRange fun x ↦ ?_ : DenseRange f).separableSpace hf
  exact ⟨(x.val.1, ⟨_, (mem_finPairs.mp x.property).1⟩, ⟨_, (mem_finPairs.mp x.property).2⟩), rfl⟩

omit [TrivialNorm F] [DiscreteTopology D] [DiscreteTopology L] in
theorem not_separableSpace_finPairs (h : ¬ SeparableSpace (Grid F D)) :
    ¬ SeparableSpace (finPairs F D L) := by
  intro hs
  refine h ((Surjective.denseRange fun x ↦ ?_ : DenseRange fun a : finPairs F D L ↦
    a.val.1).separableSpace (continuous_fst.comp continuous_subtypeVal))
  exact ⟨⟨(x, 0, 0), mem_finPairs.mpr ⟨zero_mem _, zero_mem _⟩⟩, rfl⟩

omit [TrivialNorm F] [DiscreteTopology D] [DiscreteTopology L] in
theorem mk_pairs_le [Countable F] [Countable D] [Countable L] : #(Pairs F D L) ≤ 𝔠 := by
  have h : #(Rows F L) ≤ 𝔠 := by
    rw [mk_pi, prod_const, lift_id, lift_id, mk_nat]
    exact (power_le_power_right mk_grid_le).trans continuum_power_aleph0.le
  simp only [mk_prod, lift_id]
  exact mul_le_of_le aleph0_le_continuum mk_grid_le (mul_le_of_le aleph0_le_continuum h h)

omit [TrivialNorm F] [DiscreteTopology D] in
theorem mk_finSupp_le [Countable F] [Countable D] : #(finSupp F D) ≤ 𝔠 :=
  (mk_le_of_injective Subtype.val_injective).trans mk_grid_le

/-! ### The quadratic function -/

/-- The coordinatewise product of a finite family and a family. -/
noncomputable def rowMul (f g : Rows F L) : Grid F (ℕ × L) :=
  Grid.ofFun fun p ↦ Base.mul (f p.1 p.2) (g p.1 p.2)

@[simp] theorem rowMul_apply (f g : Rows F L) (p : ℕ × L) :
    rowMul f g p = Base.mul (f p.1 p.2) (g p.1 p.2) := rfl

theorem rowMul_comm (f g : Rows F L) : rowMul f g = rowMul g f := by
  ext1 p
  exact Base.mul_comm _ _

theorem rowMul_mem {f : Rows F L} (hf : f ∈ finRows F L) (g : Rows F L) :
    rowMul f g ∈ finSupp F (ℕ × L) :=
  Set.Finite.subset hf fun p hp h ↦ hp (by simp [h])

theorem continuous_rowMul {f : Rows F L} (hf : f ∈ finRows F L) :
    Continuous fun g ↦ rowMul f g := by
  have hf' : {p : ℕ × L | f p.1 p.2 ≠ 0}.Finite := hf
  have h (g : Rows F L) : rowMul f g =
      ∑ p ∈ hf'.toFinset, Grid.unit p (Base.mul (f p.1 p.2) (g p.1 p.2)) :=
    Grid.eq_sum_unit fun p hp ↦ by
      have : f p.1 p.2 = 0 := by
        by_contra h
        exact hp (hf'.mem_toFinset.mpr h)
      simp [this]
  refine Continuous.congr (continuous_finsetSum _ fun p _ ↦ ?_) fun g ↦ (h g).symm
  exact (Grid.continuous_unit p).comp ((Base.continuous_mul_left _).comp
    ((continuous_eval_const p.2).comp (continuous_apply p.1)))

variable (F D L) in
/-- The quadratic function: the product of the two members of a pair. -/
noncomputable def rowQuadratic : Quadratic F (finPairs F D L) (finSupp F (ℕ × L)) where
  Q a := ⟨rowMul a.val.2.1 a.val.2.2, rowMul_mem (mem_finPairs.mp a.property).1 _⟩
  polar a c := ⟨rowMul a.val.2.1 c.val.2.2, rowMul_mem (mem_finPairs.mp a.property).1 _⟩ +
    ⟨rowMul a.val.2.2 c.val.2.1, rowMul_mem (mem_finPairs.mp a.property).2 _⟩
  continuous_polar a := by
    have h1 : Continuous fun c : finPairs F D L ↦ c.val.2 :=
      continuous_snd.comp continuous_subtypeVal
    exact (((continuous_rowMul (mem_finPairs.mp a.property).1).comp
      (continuous_snd.comp h1)).subtype_mk _).add
        (((continuous_rowMul (mem_finPairs.mp a.property).2).comp
          (continuous_fst.comp h1)).subtype_mk _)
  map_add a c := by
    refine Subtype.ext ?_
    ext1 p
    change Base.mul (a.val.2.1 p.1 p.2 + c.val.2.1 p.1 p.2)
      (a.val.2.2 p.1 p.2 + c.val.2.2 p.1 p.2) = Base.mul (a.val.2.1 p.1 p.2) (a.val.2.2 p.1 p.2) +
      Base.mul (c.val.2.1 p.1 p.2) (c.val.2.2 p.1 p.2) +
      (Base.mul (a.val.2.1 p.1 p.2) (c.val.2.2 p.1 p.2) +
        Base.mul (a.val.2.2 p.1 p.2) (c.val.2.1 p.1 p.2))
    rw [_root_.map_add, _root_.map_add, LinearMap.add_apply, LinearMap.add_apply,
      Base.mul_comm (a.val.2.2 p.1 p.2)]
    abel
  map_smul t a := by
    refine Subtype.ext ?_
    ext1 p
    change Base.mul (t • a.val.2.1 p.1 p.2) (t • a.val.2.2 p.1 p.2) =
      (t * t) • Base.mul (a.val.2.1 p.1 p.2) (a.val.2.2 p.1 p.2)
    rw [_root_.map_smul, _root_.map_smul, LinearMap.smul_apply, smul_smul]

omit [DiscreteTopology D] in
theorem polar_apply (a c : finPairs F D L) (p : ℕ × L) :
    ((rowQuadratic F D L).polar a c).val p =
      Base.mul (a.val.2.1 p.1 p.2) (c.val.2.2 p.1 p.2) +
        Base.mul (a.val.2.2 p.1 p.2) (c.val.2.1 p.1 p.2) := rfl

omit [DiscreteTopology D] in
theorem Q_apply (a : finPairs F D L) (p : ℕ × L) :
    ((rowQuadratic F D L).Q a).val p = Base.mul (a.val.2.1 p.1 p.2) (a.val.2.2 p.1 p.2) := rfl

end TopologyByExample.SharpGraphs
