/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeGroup
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Covering.Quotient
import all TopologyByExample.OpenProblems.Resolved.TreeGroup

/-!
# A connected Polish group without nonconstant paths

The totally disconnected Polish group `G` of the previous files is generated topologically by
elements `g s`, one for each node `s`, and by an element `q` that clopen sets do not separate from
zero. Take the `ℓ¹` sum of copies of `G`, one for each finite sequence `k` of nodes. In this sum the
elements `g s` of the copy `k` minus the elements `q` of the copy `s :: k` generate a discrete
subgroup: in a nontrivial combination, consider a longest sequence `s :: k` that occurs.

The quotient by this subgroup is a Polish group. Clopen sets do not separate any of the generators
from zero, so the quotient is connected. Since the subgroup is discrete, paths lift to the sum,
which is totally disconnected. So all paths are constant. Translations have no fixed points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TreePolishGroup

/-! ### Elements that clopen sets do not separate from zero -/

section Quasi

variable {Y : Type*} [AddCommGroup Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y]

/-- The elements that no clopen set separates from zero. -/
private def quasi (Y : Type*) [AddCommGroup Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y] :
    AddSubgroup Y where
  carrier := {y | ∀ U : Set Y, IsClopen U → 0 ∈ U → y ∈ U}
  zero_mem' := fun _ _ h ↦ h
  add_mem' := fun {x y} hx hy U hU h0 ↦ by
    refine hx {z | z + y ∈ U} (hU.preimage (continuous_add_const y)) ?_
    change 0 + y ∈ U
    rw [zero_add]
    exact hy U hU h0
  neg_mem' := fun {x} hx U hU h0 ↦ by
    by_contra h
    have h1 : x ∈ {z | z + -x ∈ Uᶜ} := by
      refine hx _ (hU.compl.preimage (continuous_add_const (-x))) ?_
      change 0 + -x ∈ Uᶜ
      rwa [zero_add]
    have h2 : x + -x ∈ Uᶜ := h1
    rw [add_neg_cancel] at h2
    exact h2 h0

private theorem isClosed_quasi : IsClosed (quasi Y : Set Y) := by
  have : (quasi Y : Set Y) = ⋂ U : {U : Set Y // IsClopen U ∧ 0 ∈ U}, U.val := by
    ext y
    exact ⟨fun h ↦ mem_iInter.mpr fun U ↦ h _ U.property.1 U.property.2,
      fun h U hU h0 ↦ mem_iInter.mp h ⟨U, hU, h0⟩⟩
  rw [this]
  exact isClosed_iInter fun U ↦ U.property.1.isClosed

private theorem preconnectedSpace_of_quasi (h : ∀ y, y ∈ quasi Y) : PreconnectedSpace Y := by
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  rcases U.eq_empty_or_nonempty with h' | ⟨y, hy⟩
  · exact Or.inl h'
  · refine Or.inr (eq_univ_of_forall fun z ↦ ?_)
    have h1 : z - y ∈ {z | z + y ∈ U} := by
      refine h (z - y) _ (hU.preimage (continuous_add_const y)) ?_
      change 0 + y ∈ U
      rwa [zero_add]
    have h2 : z - y + y ∈ U := h1
    rwa [sub_add_cancel] at h2

end Quasi

/-- Closed subgroups that contain the generators contain everything. -/
private theorem mem_of_gen {S : AddSubgroup G} (hS : IsClosed (S : Set G)) (h : ∀ i, gen i ∈ S)
    (x : G) : x ∈ S := by
  induction x using QuotientAddGroup.induction_on with
  | H x =>
    choose m hm using x.property
    have h1 := lp.hasSum_single (p := 1) (by simp) x.val
    have h2 : HasSum (fun i ↦ m i • (⟨lp.single 1 i (wt i), single_mem i⟩ : intLat)) x := by
      refine (Topology.IsInducing.hasSum_iff (g := intLat.subtype) .subtypeVal _ _).1 ?_
      refine h1.congr_fun fun i ↦ ?_
      have h3 : x.val i = m i * wt i := by
        have : (m i : ℝ) = x.val i / wt i := hm i
        rw [this, div_mul_cancel₀ _ (wt_pos i).ne']
      ext j
      by_cases hj : j = i
      · subst hj; simp [h3]
      · simp [Pi.single_eq_of_ne hj]
    have h4 := h2.map (QuotientAddGroup.mk' ker) continuous_quotient_mk'
    refine hS.mem_of_tendsto h4 (.of_forall fun t ↦ sum_mem fun i _ ↦ ?_)
    rw [Function.comp_apply, map_zsmul]
    exact S.zsmul_mem (h i) _

/-- Points outside a node are combinations of `q` and the nodes. -/
private theorem mem_of_nodes {S : AddSubgroup G} (hS : IsClosed (S : Set G)) (hq : q ∈ S)
    (h : ∀ s, gen (.inl s) ∈ S) (x : G) : x ∈ S := by
  refine mem_of_gen hS ?_ x
  rintro (s | b)
  · exact h s
  · rw [← q_sub_pt]
    exact S.sub_mem hq (sum_mem fun n _ ↦ h _)

/-! ### The sum of the copies -/

/-- Copies are indexed by finite sequences of nodes. -/
private abbrev Copies := lp (fun _ : List Node ↦ G) 1

/-- The element `g s` of the copy `k` minus the element `q` of the copy `s :: k`. -/
private def rel (p : List Node × Node) : Copies :=
  lp.single 1 p.1 (gen (.inl p.2)) - lp.single 1 (p.2 :: p.1) q

/-- Combinations of the relations. -/
private def comb : (List Node × Node →₀ ℤ) →+ Copies :=
  Finsupp.liftAddHom fun p ↦ zmultiplesHom Copies (rel p)

/-- The last functional on one copy. -/
private def coord (j : List Node) : Copies →+ ℝ where
  toFun x := phiG (x j)
  map_zero' := by simp
  map_add' x y := by simp

private theorem phiG_q : phiG q = 1 := by simp [q, phiG_inr, len]

private theorem coord_rel {k j : List Node} {s : Node} (h : j ≠ k) :
    coord j (rel (k, s)) = if j = s :: k then -1 else 0 := by
  change phiG ((rel (k, s) : Copies) j) = _
  rw [rel, lp.coeFn_sub, Pi.sub_apply, lp.single_apply_ne _ _ _ h, zero_sub, map_neg]
  split_ifs with h'
  · subst h'
    rw [lp.single_apply_self, phiG_q]
  · rw [lp.single_apply_ne _ _ _ h', map_zero, neg_zero]

/-- Nontrivial combinations have a large coordinate in a copy with a nonempty index. -/
private theorem exists_coord {m : List Node × Node →₀ ℤ} (hm : m ≠ 0) :
    ∃ j ≠ [], 1 ≤ |coord j (comb m)| := by
  obtain ⟨⟨k, s⟩, hp, hmax⟩ := Finset.exists_max_image m.support (fun p ↦ p.1.length)
    (Finsupp.support_nonempty_iff.mpr hm)
  refine ⟨s :: k, List.cons_ne_nil _ _, ?_⟩
  have h1 : coord (s :: k) (comb m) = - (m (k, s) : ℝ) := by
    rw [comb, Finsupp.liftAddHom_apply, Finsupp.sum, map_sum, Finset.sum_eq_single (k, s)]
    · rw [zmultiplesHom_apply, map_zsmul, coord_rel (List.cons_ne_self _ _), ite_eq_left rfl]
      simp
    · rintro ⟨k', s'⟩ hp' hne
      have hk : s :: k ≠ k' := by
        rintro rfl
        have := hmax _ hp'
        simp at this
      rw [zmultiplesHom_apply, map_zsmul, coord_rel hk, ite_eq_right, smul_zero]
      intro h
      obtain ⟨rfl, rfl⟩ := List.cons.inj h
      exact hne rfl
    · exact fun h ↦ absurd hp h
  rw [h1, abs_neg]
  have h2 : m (k, s) ≠ 0 := Finsupp.mem_support_iff.mp hp
  exact_mod_cast Int.one_le_abs h2

/-- The group of the relations. -/
private def relations : AddSubgroup Copies := comb.range

private theorem isDiscrete_relations : IsDiscrete (relations : Set Copies) := by
  obtain ⟨δ, hδ, h⟩ := Metric.continuousAt_iff.mp (continuous_phiG.continuousAt (x := 0)) 1 one_pos
  refine ⟨discreteTopology_of_isOpen_singleton_zero ?_⟩
  have h1 : ({0} : Set relations) = Subtype.val ⁻¹' Metric.ball (0 : Copies) δ := by
    ext ⟨x, m, rfl⟩
    refine ⟨fun h' ↦ ?_, fun h' ↦ ?_⟩
    · have h2 : comb m = 0 := congrArg Subtype.val h'
      change comb m ∈ Metric.ball (0 : Copies) δ
      rw [h2]
      exact Metric.mem_ball_self hδ
    · by_cases hm : m = 0
      · exact Subtype.ext (by rw [hm]; exact map_zero _)
      · obtain ⟨j, -, hj⟩ := exists_coord hm
        have h2 : ‖comb m‖ < δ := mem_ball_zero_iff.mp h'
        have h3 : ‖(comb m : Copies) j‖ < δ :=
          (lp.norm_apply_le_norm one_ne_zero _ j).trans_lt h2
        have h4 := h (x := (comb m : Copies) j) (by rwa [dist_zero_right])
        rw [map_zero, Real.dist_eq, sub_zero] at h4
        exact absurd h4 hj.not_gt
  rw [h1]
  exact Metric.isOpen_ball.preimage continuous_subtypeVal

private instance : IsClosed (relations : Set Copies) := by
  have : DiscreteTopology relations := isDiscrete_relations.to_subtype
  exact AddSubgroup.isClosed_of_discreteTopology

/-- The connected group. -/
private abbrev Conn := Copies ⧸ relations

/-- One copy in the quotient. -/
private def copy (k : List Node) : G →+ Conn :=
  (QuotientAddGroup.mk' relations).comp (lp.singleAddMonoidHom (E := fun _ ↦ G) 1 k)

private theorem continuous_copy (k : List Node) : Continuous (copy k) :=
  continuous_quotient_mk'.comp (lp.isometry_single (E := fun _ ↦ G) (p := 1) k).continuous

private theorem copy_gen (k : List Node) (s : Node) : copy k (gen (.inl s)) = copy (s :: k) q := by
  rw [← sub_eq_zero]
  refine (QuotientAddGroup.eq_zero_iff (rel (k, s))).mpr ⟨Finsupp.single (k, s) 1, ?_⟩
  simp [comb]

private theorem copy_mem (k : List Node) (x : G) : copy k x ∈ quasi Conn := by
  have hq (k) : copy k q ∈ quasi Conn := fun U hU h0 ↦ by
    refine q_mem_of_isClopen (hU.preimage (continuous_copy k)) ?_
    change copy k 0 ∈ U
    rwa [map_zero]
  refine mem_of_nodes (S := (quasi Conn).comap (copy k))
    (isClosed_quasi.preimage (continuous_copy k)) (hq k) (fun s ↦ ?_) x
  change copy k _ ∈ quasi Conn
  rw [copy_gen]
  exact hq _

private theorem mem_of_copy {S : AddSubgroup Conn} (hS : IsClosed (S : Set Conn))
    (h : ∀ k x, copy k x ∈ S) (y : Conn) : y ∈ S := by
  induction y using QuotientAddGroup.induction_on with
  | H y =>
    have h1 := (lp.hasSum_single (p := 1) (by simp) y).map (QuotientAddGroup.mk' relations)
      continuous_quotient_mk'
    exact hS.mem_of_tendsto h1 (.of_forall fun t ↦ sum_mem fun i _ ↦ h i _)

private instance : PreconnectedSpace Conn :=
  preconnectedSpace_of_quasi (mem_of_copy isClosed_quasi copy_mem)

/-! ### Properties of the group -/

private instance : TotallyPathDisconnectedSpace Conn := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  have hc := (relations.isAddQuotientCoveringMap_of_comm isDiscrete_relations).isCoveringMap
  obtain ⟨e, he⟩ := QuotientAddGroup.mk_surjective (s := relations) x
  obtain ⟨Γ, h1, h2⟩ := hc.exists_path_lifts γ.toContinuousMap e (γ.source.trans he.symm)
  have h3 : Γ 1 = Γ 0 := by
    refine lp.ext (funext fun j ↦ ?_)
    have h4 : Continuous fun t ↦ (Γ t : Copies) j :=
      (lp.lipschitzWith_one_eval 1 j).continuous.comp Γ.continuous
    exact (isPreconnected_range h4).subsingleton (mem_range_self 1) (mem_range_self 0)
  have h5 (t) : QuotientAddGroup.mk (Γ t) = γ t := congrFun h1 t
  exact γ.source.symm.trans ((h5 0).symm.trans ((congrArg _ h3.symm).trans
    ((h5 1).trans γ.target)))

private instance : CompleteSpace Conn := inferInstance

private instance : SeparableSpace Conn := by
  let f : (List Node × Idx →₀ ℤ) →+ Conn :=
    Finsupp.liftAddHom fun p ↦ zmultiplesHom Conn (copy p.1 (gen p.2))
  let S : AddSubgroup Conn := f.range
  have h1 : (S : Set Conn).Countable := countable_range f
  refine ⟨S, h1, fun y ↦ ?_⟩
  change y ∈ S.topologicalClosure
  refine mem_of_copy S.isClosed_topologicalClosure (fun k x ↦ ?_) y
  refine mem_of_gen (S := S.topologicalClosure.comap (copy k))
    (S.isClosed_topologicalClosure.preimage (continuous_copy k)) (fun i ↦ ?_) x
  exact S.le_topologicalClosure ⟨Finsupp.single (k, i) 1, by simp [f]⟩

private instance : IsCompletelyMetrizableSpace Conn := ⟨inferInstance, rfl, inferInstance⟩

private instance : HomogeneousSpace Conn := ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by simp⟩⟩

private theorem copy_q_ne : copy [] q ≠ 0 := by
  intro h
  obtain ⟨m, hm⟩ := (QuotientAddGroup.eq_zero_iff (lp.single 1 [] q : Copies)).mp h
  by_cases h0 : m = 0
  · rw [h0, map_zero] at hm
    have h1 := congrArg (coord []) hm
    rw [map_zero] at h1
    change 0 = phiG ((lp.single 1 [] q : Copies) []) at h1
    rw [lp.single_apply_self, phiG_q] at h1
    exact zero_ne_one h1
  · obtain ⟨j, hj, h1⟩ := exists_coord h0
    rw [hm] at h1
    change 1 ≤ |phiG ((lp.single 1 [] q : Copies) j)| at h1
    rw [lp.single_apply_ne _ _ _ hj, map_zero, abs_zero] at h1
    exact absurd h1 (by norm_num)

private theorem not_fixedPoint : ¬ FixedPointProperty Conn := by
  intro h
  obtain ⟨x, hx⟩ := h.out (fun x ↦ x + copy [] q) (by fun_prop)
  exact copy_q_ne (by simpa using hx)

private theorem not_zeroDimensional : ¬ ZeroDimensionalSpace Conn := by
  intro h
  obtain ⟨U, hU, h0, hUs⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_compl_singleton (x := copy [] q)) (x := 0) copy_q_ne.symm
  exact hUs (copy_mem [] q U hU h0) rfl

/-- **TBE-OP-11606.** There is a connected Polish group without nonconstant paths. It is
homogeneous and has no fixed-point property. -/
public theorem op11606 : FrontierMined.PolishObstructionRowMUA11606 :=
  ⟨Conn, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    not_zeroDimensional, not_fixedPoint, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.TreePolishGroup
