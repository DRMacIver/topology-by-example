/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Data.Rat.Encodable
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Instances.Rat
import Mathlib.Topology.MetricSpace.Cauchy
import Mathlib.Topology.MetricSpace.Gluing
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.DispersionPoint

/-!
# `TopologyByExample.Theorems.SparseTwin045`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClosedSetMetricCollapse
section _Consolidated_001

/-!+# Metric identification of a closed set

The shortcut distance identifies a nonempty closed subset of a metric space
to one point. The resulting metric space is complete when the original space
is complete, and its puncture is homeomorphic to the original complement.
The identification is continuous; no quotient-topology assertion is made.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter TopologicalSpace

namespace TopologyByExample.ClosedSetMetricCollapse

universe u

variable {X : Type u} [MetricSpace X] (S : Set X)

/-- The shortcut distance before identifying the collapsed set. -/
def shortcut (x y : X) : ℝ := min (dist x y) (infDist x S + infDist y S)

/-- The shortcut formula satisfies the triangle inequality. -/
theorem shortcut_triangle (x y z : X) :
    shortcut S x z ≤ shortcut S x y + shortcut S y z := by
  have hxy := infDist_le_infDist_add_dist (x := x) (y := y) (s := S)
  have hzy := infDist_le_infDist_add_dist (x := z) (y := y) (s := S)
  have hy : 0 ≤ infDist y S := infDist_nonneg
  have htri := dist_triangle x y z
  have ha : shortcut S x z ≤ dist x z := min_le_left _ _
  have hb : shortcut S x z ≤ infDist x S + infDist z S := min_le_right _ _
  simp only [dist_comm z y] at hzy
  change shortcut S x z ≤ _
  simp only [shortcut, min_add, add_min]
  exact le_min
    (le_min (ha.trans htri) (hb.trans (by linarith)))
    (le_min (hb.trans (by linarith)) (hb.trans (by linarith)))

/-- The pseudometric whose zero-distance classes identify the closed set. -/
@[instance_reducible]
def premetric : PseudoMetricSpace X where
  dist := shortcut S
  dist_self x := by simp [shortcut, infDist_nonneg]
  dist_comm x y := by simp [shortcut, dist_comm, add_comm]
  dist_triangle := shortcut_triangle S

/-- The metric space obtained by identifying the zero-distance classes. -/
def Space : Type u := @SeparationQuotient X (premetric S).toUniformSpace.toTopologicalSpace

instance : MetricSpace (Space S) := @SeparationQuotient.instMetricSpace X (premetric S)

/-- The continuous identification map. -/
def mk (x : X) : Space S := Quotient.mk'' x

/-- The quotient metric has the explicit shortcut formula. -/
theorem dist_mk (x y : X) :
    dist (mk S x) (mk S y) = min (dist x y) (infDist x S + infDist y S) := rfl

/-- Every point has a representative in the original metric space. -/
theorem surjective_mk : Function.Surjective (mk S) := by
  intro z
  induction z using Quotient.inductionOn with
  | h x => exact ⟨x, rfl⟩

/-- Identification cannot increase distances. -/
theorem lipschitz_mk : LipschitzWith 1 (mk S) :=
  LipschitzWith.of_dist_le_mul fun x y ↦ by simp [dist_mk]

/-- The identification map is continuous for the shortcut metric. -/
theorem continuous_mk : Continuous (mk S) := (lipschitz_mk S).continuous

/-- The point representing the nonempty collapsed set. -/
def apex (hS : S.Nonempty) : Space S := mk S hS.choose

/-- Distance to the apex is distance to the collapsed set. -/
theorem dist_apex (hS : S.Nonempty) (x : X) :
    dist (mk S x) (apex S hS) = infDist x S := by
  rw [apex, dist_mk, infDist_zero_of_mem hS.choose_spec, add_zero,
    min_eq_right (infDist_le_dist_of_mem hS.choose_spec)]

/-- A representative maps to the apex exactly when it belongs to the closed set. -/
theorem mk_eq_apex_iff (hSc : IsClosed S) (hS : S.Nonempty) (x : X) :
    mk S x = apex S hS ↔ x ∈ S := by
  rw [← dist_eq_zero, dist_apex, hSc.mem_iff_infDist_zero hS]

/-- Away from the collapsed set the identification map is injective. -/
theorem mk_injective_on_compl (hSc : IsClosed S) (hS : S.Nonempty) :
    InjOn (mk S) Sᶜ := by
  intro x hx y hy hxy
  have h0 : min (dist x y) (infDist x S + infDist y S) = 0 := by
    rw [← dist_mk, hxy, dist_self]
  have hxpos := (hSc.notMem_iff_infDist_pos hS).mp hx
  have hypos := (hSc.notMem_iff_infDist_pos hS).mp hy
  have hd : dist x y = 0 := by
    by_contra hn
    have hdpos := lt_of_le_of_ne dist_nonneg (Ne.symm hn)
    have : 0 < min (dist x y) (infDist x S + infDist y S) :=
      lt_min hdpos (add_pos hxpos hypos)
    linarith
  exact dist_eq_zero.mp hd

/-- A sufficiently short shortcut distance away from the apex is an original distance. -/
theorem dist_lt_of_mk_dist_lt {x y : X} {ε : ℝ}
    (h : dist (mk S x) (mk S y) < min ε (infDist x S)) : dist x y < ε := by
  rw [dist_mk, min_lt_iff] at h
  rcases h with h | h
  · exact h.trans_le (min_le_left _ _)
  · have h' := h.trans_le (min_le_right _ _)
    have : 0 ≤ infDist y S := infDist_nonneg
    linarith

instance [SeparableSpace X] : SeparableSpace (Space S) :=
  (surjective_mk S).denseRange.separableSpace (continuous_mk S)

/-- Completeness is preserved by metric identification of a nonempty set. -/
theorem completeSpace [CompleteSpace X] (hS : S.Nonempty) : CompleteSpace (Space S) := by
  apply Metric.complete_of_cauchySeq_tendsto
  intro u hu
  let a := apex S hS
  have hrc : CauchySeq (fun n ↦ dist (u n) a) := by
    apply Metric.cauchySeq_iff.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
    exact ⟨N, fun m hm n hn ↦ (dist_dist_dist_le_left _ _ _).trans_lt (hN m hm n hn)⟩
  obtain ⟨r, hr⟩ := cauchySeq_tendsto_of_complete hrc
  have hr0 : 0 ≤ r := le_of_tendsto_of_tendsto tendsto_const_nhds hr
    (Eventually.of_forall fun _ ↦ dist_nonneg)
  by_cases hz : r = 0
  · refine ⟨a, Metric.tendsto_nhds.mpr fun ε hε ↦ ?_⟩
    subst r
    exact hr.eventually (gt_mem_nhds hε)
  have hrpos : 0 < r := lt_of_le_of_ne hr0 (Ne.symm hz)
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hr.eventually (lt_mem_nhds (show r / 2 < r by linarith)))
  choose v hv using fun n ↦ surjective_mk S (u n)
  have hvc : CauchySeq v := by
    apply Metric.cauchySeq_iff.mpr
    intro ε hε
    obtain ⟨M, hM⟩ := Metric.cauchySeq_iff.mp hu (min ε (r / 2))
      (lt_min hε (half_pos hrpos))
    refine ⟨max N M, fun m hm n hn ↦ ?_⟩
    apply dist_lt_of_mk_dist_lt S
    have hmheight : r / 2 < infDist (v m) S := by
      simpa only [Function.comp_apply, ← hv m, a, dist_apex] using
        hN m (le_trans (le_max_left _ _) hm)
    have hmn := hM m (le_trans (le_max_right _ _) hm) n
      (le_trans (le_max_right _ _) hn)
    rw [hv m, hv n]
    exact hmn.trans_le (min_le_min le_rfl hmheight.le)
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hvc
  refine ⟨mk S x, ?_⟩
  have he : mk S ∘ v = u := funext hv
  rw [← he]
  exact ((continuous_mk S).tendsto x).comp hx

/-- The metric identification of a nonempty set in a complete separable space is Polish. -/
theorem polishSpace [CompleteSpace X] [SeparableSpace X] (hS : S.Nonempty) :
    PolishSpace (Space S) := by
  let : CompleteSpace (Space S) := completeSpace S hS
  infer_instance

/-- The identification restricted away from the apex is a homeomorphism. -/
def punctureHomeomorph (hSc : IsClosed S) (hS : S.Nonempty) :
    (Sᶜ : Set X) ≃ₜ {z : Space S // z ≠ apex S hS} := by
  let f : (Sᶜ : Set X) → {z : Space S // z ≠ apex S hS} := fun x ↦
    ⟨mk S x.val, fun h ↦ x.property ((mk_eq_apex_iff S hSc hS x.val).mp h)⟩
  have hf : Function.Bijective f := by
    refine ⟨fun x y h ↦ Subtype.ext (mk_injective_on_compl S hSc hS
      x.property y.property (congrArg Subtype.val h)), ?_⟩
    intro z
    obtain ⟨x, hx⟩ := surjective_mk S z.val
    have hxS : x ∈ Sᶜ := fun hxS ↦ z.property
      (hx.symm.trans ((mk_eq_apex_iff S hSc hS x).mpr hxS))
    exact ⟨⟨x, hxS⟩, Subtype.ext hx⟩
  let e := Equiv.ofBijective f hf
  refine ⟨e, ?_, ?_⟩
  · exact ((continuous_mk S).comp continuous_subtypeVal).subtype_mk _
  · apply Metric.continuous_iff.mpr
    intro b ε hε
    have hbpos : 0 < infDist (e.symm b).val S :=
      (hSc.notMem_iff_infDist_pos hS).mp (e.symm b).property
    refine ⟨min ε (infDist (e.symm b).val S), lt_min hε hbpos, fun a hab ↦ ?_⟩
    have ha : mk S (e.symm a).val = a.val := congrArg Subtype.val (e.apply_symm_apply a)
    have hb : mk S (e.symm b).val = b.val := congrArg Subtype.val (e.apply_symm_apply b)
    have hdist : dist (mk S (e.symm b).val) (mk S (e.symm a).val) <
        min ε (infDist (e.symm b).val S) := by
      simpa only [ha, hb, dist_comm b.val a.val, Subtype.dist_eq] using hab
    change dist (e.symm a).val (e.symm b).val < ε
    simpa only [dist_comm (e.symm b).val (e.symm a).val] using dist_lt_of_mk_dist_lt S hdist

/-- On the complement, the homeomorphism is the original identification map. -/
@[simp]
theorem punctureHomeomorph_apply (hSc : IsClosed S) (hS : S.Nonempty) (x : (Sᶜ : Set X)) :
    (punctureHomeomorph S hSc hS x).val = mk S x.val := rfl

/-- Collapsing a clopen transversal gives a preconnected metric space. -/
theorem preconnectedSpace_of_transversal (hSc : IsClosed S) (hS : S.Nonempty)
    (htrans : ∀ U : Set X, IsClopen U → U.Nonempty → (U ∩ S).Nonempty) :
    PreconnectedSpace (Space S) := by
  have hit (U : Set (Space S)) (hU : IsClopen U) (hne : U.Nonempty) : apex S hS ∈ U := by
    obtain ⟨z, hz⟩ := hne
    obtain ⟨x, hx⟩ := surjective_mk S z
    obtain ⟨y, hyU, hyS⟩ := htrans (mk S ⁻¹' U) (hU.preimage (continuous_mk S))
      ⟨x, by simpa only [mem_preimage, hx] using hz⟩
    change mk S y ∈ U at hyU
    rwa [(mk_eq_apex_iff S hSc hS y).mpr hyS] at hyU
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases he : U = ∅
  · exact Or.inl he
  · right
    apply Set.eq_univ_of_forall
    intro x
    by_contra hx
    exact hit Uᶜ hU.compl ⟨x, hx⟩ (hit U hU (Set.ne_empty_iff_nonempty.mp he))

/-- A clopen transversal in a totally disconnected space becomes a dispersion point. -/
theorem hasDispersionPoint_of_transversal [TotallyDisconnectedSpace X]
    (hSc : IsClosed S) (hS : S.Nonempty)
    (htrans : ∀ U : Set X, IsClopen U → U.Nonempty → (U ∩ S).Nonempty) :
    HasDispersionPoint (Space S) := by
  let : PreconnectedSpace (Space S) := preconnectedSpace_of_transversal S hSc hS htrans
  refine ⟨⟨apex S hS, ?_⟩⟩
  let e := punctureHomeomorph S hSc hS
  have htd : IsTotallyDisconnected (univ : Set {z : Space S // z ≠ apex S hS}) :=
    isTotallyDisconnected_of_image e.symm.continuous.continuousOn e.symm.injective
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)
  have hset : ({apex S hS}ᶜ : Set (Space S)) = {z | z ≠ apex S hS} := by ext; simp
  rw [hset]
  exact totallyDisconnectedSpace_subtype_iff.mp ⟨htd⟩

end TopologyByExample.ClosedSetMetricCollapse

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.RationalCone
section _Consolidated_002

/-!
# Rational cones over spaces with a dispersion point

Let `F` be a metric space with a dispersion point `p` that is not isolated. The *rational cone*
over `(F, p)` is the subspace of `F × ℝ` of the points `(y, q · d(y, p))` with `q` rational. It is
the union of the copies `{(y, q · d(y, p))}` of `F`, one for each rational `q`, all passing through
`(p, 0)`, so it is connected. Off `(p, 0)` the point `(y, s)` is determined by `y ≠ p` and the
rational `s / d(y, p)`, and both depend continuously on the point, so `(p, 0)` is a dispersion
point. Each copy is closed and has empty interior, since `(y, r · d(y, p))` with `y ≠ p` and `r`
a rational near `q` other than `q` lies nearby and off the copy; hence the space is meagre. It is
metrizable, hence perfectly normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.RationalCone

/-- A preconnected set of reals consisting of rationals has at most one point. -/
theorem subsingleton_of_subset_range_ratCast {s : Set ℝ} (hs : IsPreconnected s)
    (hq : s ⊆ range ((↑) : ℚ → ℝ)) : s.Subsingleton := by
  intro a ha b hb
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨x, hx, hax, hxb⟩ := exists_irrational_btwn h
    exact hx (hq (hs.Icc_subset ha hb ⟨hax.le, hxb.le⟩))
  · obtain ⟨x, hx, hbx, hxa⟩ := exists_irrational_btwn h
    exact hx (hq (hs.Icc_subset hb ha ⟨hbx.le, hxa.le⟩))

variable {F : Type*} [MetricSpace F] (p : F)

/-- The points `(y, q · d(y, p))` of `F × ℝ`, `q` rational. -/
def coneSet : Set (F × ℝ) := {z | ∃ q : ℚ, z.2 = q * dist z.1 p}

/-- The rational cone over `(F, p)`. -/
abbrev Cone : Type _ := coneSet p

/-- The point `(y, q · d(y, p))` of the cone. -/
def incl (w : F × ℚ) : Cone p := ⟨(w.1, w.2 * dist w.1 p), w.2, rfl⟩

/-- The parametrisation of the cone is continuous. -/
theorem continuous_incl : Continuous (incl p) :=
  (continuous_fst.prodMk ((Rat.continuous_coe_real.comp continuous_snd).mul
    (continuous_fst.dist continuous_const))).subtype_mk _

/-- The vertex `(p, 0)` of the cone. -/
def vertex : Cone p := ⟨(p, 0), 0, by simp⟩

/-- Every copy of `F` passes through the vertex. -/
theorem incl_center (q : ℚ) : incl p (p, q) = vertex p :=
  Subtype.ext (by simp [incl, vertex])

/-- The cone is preconnected when `F` is. -/
theorem preconnectedSpace [PreconnectedSpace F] : PreconnectedSpace (Cone p) := by
  refine ⟨?_⟩
  have h : (univ : Set (Cone p)) = ⋃ q : ℚ, range fun y : F => incl p (y, q) := by
    refine (eq_univ_of_forall fun z => ?_).symm
    obtain ⟨q, hq⟩ := z.property
    exact mem_iUnion.2 ⟨q, z.val.1, Subtype.ext (Prod.ext rfl hq.symm)⟩
  rw [h]
  refine isPreconnected_iUnion ⟨vertex p, mem_iInter.2 fun q => ⟨p, incl_center p q⟩⟩
    fun q => isPreconnected_range ((continuous_incl p).comp (continuous_id.prodMk
      continuous_const))

/-- A point of the cone over `p` is the vertex. -/
theorem eq_vertex {z : Cone p} (h : z.val.1 = p) : z = vertex p := by
  obtain ⟨q, hq⟩ := z.property
  exact Subtype.ext (Prod.ext h (by simp [vertex, hq, h]))

/-- The vertex is a dispersion point of the cone when `p` is one of `F`. -/
theorem isTotallyDisconnected_compl_vertex (hF : IsTotallyDisconnected ({p}ᶜ : Set F)) :
    IsTotallyDisconnected ({vertex p}ᶜ : Set (Cone p)) := by
  intro t ht htc
  have h1 : (fun z : Cone p => z.val.1) '' t ⊆ {p}ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ hzp
    exact ht hz (eq_vertex p hzp)
  have hs1 := hF _ h1 (htc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
  have hd : ∀ z ∈ t, dist (z : F × ℝ).1 p ≠ 0 := fun z hz =>
    dist_ne_zero.2 (h1 ⟨z, hz, rfl⟩)
  let r : Cone p → ℝ := fun z => z.val.2 / dist z.val.1 p
  have hcont : ContinuousOn r t :=
    (continuous_snd.comp continuous_subtypeVal).continuousOn.div
      ((continuous_fst.comp continuous_subtypeVal).dist continuous_const).continuousOn hd
  have hs2 : (r '' t).Subsingleton := by
    refine subsingleton_of_subset_range_ratCast (htc.image r hcont) ?_
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨q, hq⟩ := z.property
    exact ⟨q, by simp only [r, hq]; field_simp [hd z hz]⟩
  intro z hz w hw
  have e1 : z.val.1 = w.val.1 := hs1 ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  have e2 : r z = r w := hs2 ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  simp only [r, e1] at e2
  exact Subtype.ext (Prod.ext e1 ((div_left_inj₀ (e1 ▸ hd z hz)).1 e2))

/-- The copy of `F` of slope `q` in the cone. -/
def slice (q : ℚ) : Set (Cone p) := {z | z.val.2 = q * dist z.val.1 p}

/-- Each copy is nowhere dense when `p` is not isolated. -/
theorem isNowhereDense_slice [(𝓝[≠] p).NeBot] (q : ℚ) : IsNowhereDense (slice p q) := by
  have hcl : IsClosed (slice p q) :=
    isClosed_eq (continuous_snd.comp continuous_subtypeVal)
      (continuous_const.mul ((continuous_fst.comp continuous_subtypeVal).dist continuous_const))
  rw [hcl.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨q₀, hq₀⟩ := z.property
  have hz' : incl p (z.val.1, q₀) = z := Subtype.ext (Prod.ext rfl hq₀.symm)
  have hU : incl p ⁻¹' interior (slice p q) ∈ 𝓝 (z.val.1, q₀) :=
    (continuous_incl p).continuousAt.preimage_mem_nhds
      (by rw [hz']; exact isOpen_interior.mem_nhds hz)
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 hU
  obtain ⟨y, hyA, hyp⟩ : ∃ y ∈ A, y ≠ p := by
    by_cases h : z.val.1 = p
    · rw [h] at hA
      obtain ⟨y, hyp, hyA⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin {p}ᶜ hA)
      exact ⟨y, hyA, hyp⟩
    · exact ⟨_, mem_of_mem_nhds hA, h⟩
  have hq : ({q}ᶜ : Set ℚ) ∈ 𝓝[≠] q₀ := by
    by_cases h : q₀ = q
    · exact h ▸ self_mem_nhdsWithin
    · exact mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds h)
  obtain ⟨r, hrB, hrq⟩ := Filter.nonempty_of_mem (inter_mem (mem_nhdsWithin_of_mem_nhds hB) hq)
  have hmem := interior_subset (hAB (show (y, r) ∈ A ×ˢ B from ⟨hyA, hrB⟩))
  simp only [slice, incl, mem_ofPred_eq] at hmem
  exact hrq (Rat.cast_injective (mul_right_cancel₀ (dist_ne_zero.2 hyp) hmem))

/-- The cone is meagre in itself when `p` is not isolated. -/
theorem isMeagre_univ [(𝓝[≠] p).NeBot] : IsMeagre (univ : Set (Cone p)) := by
  have h : (univ : Set (Cone p)) = ⋃ q : ℚ, slice p q := by
    refine (eq_univ_of_forall fun z => ?_).symm
    obtain ⟨q, hq⟩ := z.property
    exact mem_iUnion.2 ⟨q, hq⟩
  rw [h]
  exact isMeagre_iUnion fun q => (isNowhereDense_slice p q).isMeagre

end TopologyByExample.RationalCone

end
end _Consolidated_002
