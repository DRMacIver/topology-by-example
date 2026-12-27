/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable
public import TopologyByExample.OpenProblems.Resolved.MeasurableGroup
import TopologyByExample.Theorems.RaikovCompleteAbelian
import TopologyByExample.Theorems.SparseTwin008
import TopologyByExample.OpenProblems.Resolved.MoscowCompletion

/-!
# Extremally disconnected groups from a measurable cardinal

Let `U` be a normal ultrafilter on `I`, let `G` be the Boolean group with basis `I` and the topology
of `U`, and let `E` be the dense subgroup of the vectors with even support. Both groups are
extremally disconnected, and `G` is a P-space.

* The square of `G` is not a Moscow space and does not have countable o-tightness: compare the least
  elements of the supports of the two coordinates.
* A basis vector `v` is in the `G_δ`-closure of `E` in its Raĭkov completion. The locally constant
  function on `E` that sends `x` to the least element of the support of `x + v` does not extend to
  `v`. So `E` is not completion friendly, and the square of `E` is not a PT-group in the sense that
  continuous real functions extend to the `G_δ`-closure.

A supercompact cardinal gives a normal ultrafilter, and the existence of a supercompact cardinal has
a certificate relative to a model with a supercompact cardinal. The questions are from
A. Arhangel'skii and M. Tkachenko, *Topological Groups and Related Structures*, Sections 6.4
and 6.5, and from Arhangel'skii's list in *Recent Progress in General Topology II*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MeasurableGroup

open NormalUltrafilter Forcing

/-- The Raĭkov completion of a dense subgroup of an abelian group `M`. If countable intersections
of neighbourhoods in `M` are neighbourhoods, `M` lies in the `G_δ`-closure of the subgroup. -/
theorem exists_completion {M D : Type} [AddCommGroup M] [TopologicalSpace M]
    [IsTopologicalAddGroup M] [T2Space M] [Group D] [TopologicalSpace D] (i : D →* Multiplicative M)
    (hi : IsEmbedding i) (hd : DenseRange i) (hP : ∀ m : M, CountableInterFilter (𝓝 m)) :
    ∃ (R : Type) (_ : Group R) (_ : TopologicalSpace R) (k : M → R) (j : D →* R),
      RecentProgress2.IsRaikovCompletion D R j ∧ Continuous k ∧
        (∀ x, j x = k (i x).toAdd) ∧ ∀ m, k m ∈ RecentProgress2.gDeltaClosure (range j) := by
  let _ : UniformSpace M := IsTopologicalAddGroup.rightUniformSpace M
  have : IsUniformAddGroup M := isUniformAddGroup_of_addCommGroup
  let c : Multiplicative M →* Multiplicative (UniformSpace.Completion M) :=
    AddMonoidHom.toMultiplicative UniformSpace.Completion.toCompl
  have hc : IsEmbedding c := (UniformSpace.Completion.isUniformEmbedding_coe M).isEmbedding
  have hcd : DenseRange c :=
    (UniformSpace.Completion.denseRange_coe : DenseRange ((↑) : M → UniformSpace.Completion M))
  refine ⟨Multiplicative (UniformSpace.Completion M), inferInstance, inferInstance,
    fun m ↦ c (.ofAdd m), c.comp i, ⟨raikovCompleteGroup_multiplicative _, hc.comp hi,
      hcd.comp hd hc.continuous⟩, hc.continuous, fun _ ↦ rfl, fun m S hS hm ↦ ?_⟩
  obtain ⟨O, hO, rfl⟩ := isGδ_iff_eq_iInter_nat.1 hS
  have := hP m
  have h1 : (⋂ n, c ⁻¹' O n) ∈ 𝓝 m := countable_iInter_mem.2 fun n ↦
    (hc.continuous.tendsto (.ofAdd m)) ((hO n).mem_nhds (mem_iInter.1 hm n))
  obtain ⟨x, hx, y, rfl⟩ := mem_closure_iff_nhds.1 (hd (.ofAdd m)) _ h1
  exact ⟨c (i y), mem_iInter.2 fun n ↦ mem_iInter.1 hx n, y, rfl⟩

variable {I : Type} [LinearOrder I] {U : Ultrafilter I}

/-! ### The square of the large group -/

theorem countableInter_prod (hU : IsNormal U) (p : Gr U × Gr U) : CountableInterFilter (𝓝 p) := by
  have := countableInter hU p.1
  have := countableInter hU p.2
  rw [show p = (p.1, p.2) from rfl, nhds_prod_eq]
  exact inferInstanceAs (CountableInterFilter
    (comap Prod.fst (𝓝 p.1) ⊓ comap Prod.snd (𝓝 p.2)))

theorem isOpen_lt (hU : IsNormal U) : IsOpen {p : Gr U × Gr U | mn p.1 < mn p.2 ∧ p.2 ≠ 0} := by
  refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
  have h1 : p.1 ≠ 0 := fun h ↦ by
    have h2 := hp.1
    rw [h, mn_zero] at h2
    exact not_top_lt h2
  have := t2Space hU
  filter_upwards [continuous_fst.continuousAt.eventually (eventually_mn hU h1),
    continuous_snd.continuousAt.eventually (eventually_mn hU hp.2),
    continuous_snd.continuousAt.eventually (isOpen_ne.mem_nhds hp.2)] with q h3 h4 h5
  exact ⟨by rw [h3, h4]; exact hp.1, h5⟩

theorem e_ne_zero (i : I) : e U i ≠ 0 := fun h ↦ by
  have h1 := mn_e (U := U) i
  rw [h, mn_zero] at h1
  exact WithTop.top_ne_coe h1

/-- Neighbourhoods of zero in the square contain pairs of basis vectors in both orders. -/
theorem exists_pair (hU : IsNormal U) {O : Set (Gr U × Gr U)} (hO : O ∈ 𝓝 0) :
    ∃ i j, i < j ∧ (e U i, e U j) ∈ O ∧ (e U j, e U i) ∈ O := by
  obtain ⟨O₁, h₁, O₂, h₂, h⟩ := mem_nhds_prod_iff.1 hO
  obtain ⟨A, hA, hAs⟩ := mem_nhds_zero.1 (inter_mem h₁ h₂)
  obtain ⟨i, hi⟩ := U.nonempty_of_mem hA
  obtain ⟨j, hj, hij⟩ := U.nonempty_of_mem (inter_mem hA (hU.unbounded i))
  have h3 := hAs (e_mem (U := U) hi)
  have h4 := hAs (e_mem (U := U) hj)
  exact ⟨i, j, hij, h ⟨h3.1, h4.2⟩, h ⟨h4.1, h3.2⟩⟩

theorem not_moscow (hU : IsNormal U) : ¬ IsMoscowSpace (Gr U × Gr U) := by
  intro h
  let V : Set (Gr U × Gr U) := {p | mn p.1 < mn p.2 ∧ p.2 ≠ 0}
  have h0 : (0 : Gr U × Gr U) ∈ closure V := mem_closure_iff_nhds.2 fun O hO ↦ by
    obtain ⟨i, j, hij, h1, -⟩ := exists_pair hU hO
    refine ⟨_, h1, ?_, e_ne_zero _⟩
    change mn (e U i) < mn (e U j)
    rw [mn_e, mn_e]
    exact WithTop.coe_lt_coe.2 hij
  obtain ⟨S, hS, h0S, hSV⟩ := h V (isOpen_lt hU) 0 h0
  have hSn : S ∈ 𝓝 (0 : Gr U × Gr U) := by
    obtain ⟨O, hO, rfl⟩ := isGδ_iff_eq_iInter_nat.1 hS
    have := countableInter_prod hU 0
    exact countable_iInter_mem.2 fun n ↦ (hO n).mem_nhds (mem_iInter.1 h0S n)
  obtain ⟨i, j, hij, -, h2⟩ := exists_pair hU hSn
  have h3 : IsOpen (Prod.swap ⁻¹' V) := (isOpen_lt hU).preimage continuous_swap
  obtain ⟨p, hp, hp'⟩ := mem_closure_iff.1 (hSV h2) _ h3 ⟨by
    change mn (e U i) < mn (e U j)
    rw [mn_e, mn_e]
    exact WithTop.coe_lt_coe.2 hij, e_ne_zero _⟩
  exact lt_asymm (show mn p.2 < mn p.1 from hp.1) (show mn p.1 < mn p.2 from hp'.1)

theorem not_oTight (hU : IsNormal U) : ¬ RecentProgress2.HasCountableOTightness (Gr U × Gr U) := by
  intro h
  let O (i : I) : Set (Gr U × Gr U) := {p | mn p.1 = i}
  have hO (i : I) : IsOpen (O i) := by
    refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
    have h1 : p.1 ≠ 0 := fun h ↦ by
      have h2 : mn p.1 = i := hp
      rw [h, mn_zero] at h2
      exact WithTop.top_ne_coe h2
    filter_upwards [continuous_fst.continuousAt.eventually (eventually_mn hU h1)] with q hq
    exact hq.trans hp
  obtain ⟨𝒱, h𝒱, hc, h1⟩ := h (range O) (forall_mem_range.2 hO) 0
    (mem_closure_iff_nhds.2 fun T hT ↦ by
      obtain ⟨i, j, -, h1, -⟩ := exists_pair hU hT
      exact ⟨_, h1, _, ⟨i, rfl⟩, mn_e i⟩)
  have := hU.countable
  let C : Set I := {i | O i ∈ 𝒱}
  have hC : C.Countable := hc.preimage_of_injOn fun i _ j _ hij ↦ by
    have h2 : ((e U i, 0) : Gr U × Gr U) ∈ O j := hij ▸ (mn_e i : mn (e U i) = i)
    exact WithTop.coe_injective ((mn_e i).symm.trans h2)
  have hA : (⋂ i ∈ C, {m | i < m}) ∈ U := (countable_bInter_mem hC).2 fun i _ ↦ hU.unbounded i
  obtain ⟨p, hp, _, hV, hpV⟩ := mem_closure_iff_nhds.1 h1 _
    (prod_mem_nhds (mem_nhds_zero.2 ⟨_, hA, Subset.rfl⟩) univ_mem)
  obtain ⟨i, rfl⟩ := h𝒱 hV
  have h2 : i ∈ ⋂ i ∈ C, {m | i < m} := mn_mem hp.1 hpV
  exact lt_irrefl i (mem_iInter₂.1 h2 i hV)

/-! ### The even subgroup -/

/-- The parity of the support. -/
noncomputable def par (U : Ultrafilter I) : Gr U →+ ZMod 2 :=
  Finsupp.liftAddHom (M := ZMod 2) fun _ ↦ AddMonoidHom.id (ZMod 2)

omit [LinearOrder I] in
theorem par_e (i : I) : par U (e U i) = 1 :=
  Finsupp.liftAddHom_apply_single (M := ZMod 2) (fun _ ↦ AddMonoidHom.id (ZMod 2)) i 1

/-- The subgroup of the vectors with even support. -/
noncomputable def Ev (U : Ultrafilter I) : AddSubgroup (Gr U) := (par U).ker

theorem dense_Ev : Dense (Ev U : Set (Gr U)) := by
  refine fun g ↦ mem_closure_iff_nhds.2 fun O hO ↦ ?_
  by_cases hg : par U g = 0
  · exact ⟨g, mem_of_mem_nhds hO, hg⟩
  · obtain ⟨A, hA, h⟩ := mem_nhds.1 hO
    obtain ⟨i, hi⟩ := U.nonempty_of_mem hA
    refine ⟨_, h _ (e_mem hi), ?_⟩
    have h1 : ∀ z : ZMod 2, z ≠ 0 → z + 1 = 0 := by decide
    change par U (g + e U i) = 0
    rw [map_add, par_e]
    exact h1 _ hg

/-- The least element of the support of `x + v`, for even `x` and the basis vector `v`. -/
noncomputable def fn (c : I) (x : Ev U) : WithTop I := mn (x.val + e U c)

theorem eventually_fn (hU : IsNormal U) (c : I) (x : Ev U) : ∀ᶠ y in 𝓝 x, fn c y = fn c x := by
  have h1 : x.val + e U c ≠ 0 := fun h ↦ by
    have h2 : par U (x.val + e U c) = 1 := by
      rw [map_add, par_e, show par U x.val = 0 from x.property, zero_add]
    rw [h, map_zero] at h2
    exact zero_ne_one h2
  have h2 : Continuous fun y : Ev U ↦ y.val + e U c := by fun_prop
  exact h2.continuousAt.eventually (eventually_mn hU h1)

/-- The even vector `v + e i`. -/
noncomputable def ev (c i : I) : Ev U := ⟨e U c + e U i, by
  change par U (e U c + e U i) = 0
  rw [map_add, par_e, par_e]
  decide⟩

theorem fn_ev (c i : I) : fn c (ev (U := U) c i) = i := by
  change mn (e U c + e U i + e U c) = i
  rw [add_right_comm, add_self, zero_add, mn_e]

theorem eventually_ev {c : I} {O : Set (Gr U)} (hO : O ∈ 𝓝 (e U c)) :
    ∀ᶠ i in U, (ev (U := U) c i).val ∈ O := by
  obtain ⟨A, hA, h⟩ := mem_nhds.1 hO
  exact mem_of_superset hA fun i hi ↦ h _ (e_mem hi)

/-- The even subgroup in multiplicative notation. -/
abbrev H (U : Ultrafilter I) : Type := Multiplicative (Ev U)

/-- The inclusion of the even subgroup. -/
noncomputable def inc (U : Ultrafilter I) : H U →* Multiplicative (Gr U) :=
  AddMonoidHom.toMultiplicative (Ev U).subtype

theorem isEmbedding_inc : IsEmbedding (inc U) :=
  (IsEmbedding.subtypeVal : IsEmbedding (Subtype.val : Ev U → Gr U))

theorem denseRange_inc : DenseRange (inc U) := by
  have h : DenseRange (Subtype.val : Ev U → Gr U) := dense_Ev.denseRange_subtypeVal
  exact h

theorem extremallyDisconnected_H (hU : IsNormal U) : ExtremallyDisconnected (H U) := by
  have := extremallyDisconnected hU
  have h : ExtremallyDisconnected (Ev U) := ExtremallyDisconnected.of_dense dense_Ev
  exact ⟨h.open_closure⟩

theorem moscow_H (hU : IsNormal U) : IsMoscowSpace (H U) := fun V hV _ hx ↦
  ⟨closure V, ((extremallyDisconnected_H hU).open_closure V hV).isGδ, hx, Subset.rfl⟩

theorem t2Space_H (hU : IsNormal U) : T2Space (H U) :=
  have := t2Space hU
  inferInstanceAs (T2Space (Ev U))

omit [LinearOrder I] in
theorem index_nonempty (U : Ultrafilter I) : Nonempty I :=
  (U.nonempty_of_mem univ_mem).nonempty

/-- The even subgroup is a PT-group. -/
theorem isPTGroup_H (hU : IsNormal U) : RecentProgress2.IsPTGroup (H U) := by
  refine ⟨inferInstance, t2Space_H hU, fun R _ _ j ⟨hR, hj, hjd⟩ f hf ↦ ?_⟩
  have := hR.1
  exact MoscowCompletion.exists_real_extension (moscow_H hU) hj hjd hf

/-- The square of the even subgroup is not a PT-group. -/
theorem not_isPTGroup (hU : IsNormal U) : ¬ RecentProgress2.IsPTGroup (H U × H U) := by
  classical
  rintro ⟨-, -, h⟩
  obtain ⟨c⟩ := index_nonempty U
  have := t2Space hU
  let i : H U × H U →* Multiplicative (Gr U × Gr U) :=
    { toFun := fun p ↦ .ofAdd ((inc U p.1).toAdd, (inc U p.2).toAdd)
      map_one' := rfl
      map_mul' := fun _ _ ↦ rfl }
  have hi : IsEmbedding i := isEmbedding_inc.prodMap isEmbedding_inc
  have hd : DenseRange i := (denseRange_inc (U := U)).prodMap denseRange_inc
  obtain ⟨R, _, _, k, j, hj, hk, hjk, hkR⟩ :=
    exists_completion i hi hd (countableInter_prod hU)
  let F (p : H U × H U) : ℝ := if fn c p.1.toAdd < fn c p.2.toAdd then 1 else 0
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.2 fun p ↦ ?_
    refine (continuousAt_const (y := F p)).congr ?_
    have h1 : ∀ᶠ q : H U × H U in 𝓝 p, fn c q.1.toAdd = fn c p.1.toAdd :=
      continuous_fst.continuousAt.eventually (eventually_fn hU c p.1.toAdd)
    have h2 : ∀ᶠ q : H U × H U in 𝓝 p, fn c q.2.toAdd = fn c p.2.toAdd :=
      continuous_snd.continuousAt.eventually (eventually_fn hU c p.2.toAdd)
    filter_upwards [h1, h2] with q h3 h4
    change F p = if fn c q.1.toAdd < fn c q.2.toAdd then 1 else 0
    rw [h3, h4]
  obtain ⟨g, hg, hgF⟩ := h R j hj F hF
  let K (m : Gr U × Gr U) : RecentProgress2.gDeltaClosure (range j) := ⟨k m, hkR m⟩
  have hK : Continuous (g ∘ K) := hg.comp (hk.subtype_mk _)
  have hval (a b : I) : (g ∘ K) ((ev (U := U) c a).val, (ev (U := U) c b).val) =
      if a < b then 1 else 0 := by
    have h1 := hgF (.ofAdd (ev c a), .ofAdd (ev c b))
    have h2 : F (.ofAdd (ev c a), .ofAdd (ev c b)) = if a < b then 1 else 0 := by
      change (if fn c (ev (U := U) c a) < fn c (ev (U := U) c b) then (1 : ℝ) else 0) = _
      rw [fn_ev, fn_ev]
      exact if_congr WithTop.coe_lt_coe rfl rfl
    rw [← h2, ← h1]
    exact congrArg g (Subtype.ext (hjk (.ofAdd (ev c a), .ofAdd (ev c b))).symm)
  have hnear : ∀ᶠ q in 𝓝 ((e U c, e U c) : Gr U × Gr U),
      dist ((g ∘ K) q) ((g ∘ K) (e U c, e U c)) < 1 / 2 :=
    Metric.tendsto_nhds.1 (hK.tendsto _) _ (by norm_num)
  obtain ⟨O₁, h₁, O₂, h₂, hO⟩ := mem_nhds_prod_iff.1 hnear
  have hev := (eventually_ev h₁).and (eventually_ev h₂)
  obtain ⟨a, ha⟩ := hev.exists
  obtain ⟨b, hb, hab⟩ := (hev.and (hU.unbounded a)).exists
  have h3 : dist _ _ < _ := hO (mk_mem_prod ha.1 hb.2)
  have h4 : dist _ _ < _ := hO (mk_mem_prod hb.1 ha.2)
  rw [hval, ite_eq_left hab, Real.dist_eq, abs_lt] at h3
  rw [hval, ite_eq_right hab.not_gt, Real.dist_eq, abs_lt] at h4
  linarith [h3.2, h4.1]

/-- The even subgroup is not completion friendly. -/
theorem not_completionFriendly (hU : IsNormal U) :
    ¬ ArhangelskiiTkachenkoGroups2.IsCompletionFriendly (H U) := by
  classical
  rintro ⟨-, -, h⟩
  obtain ⟨c⟩ := index_nonempty U
  have := t2Space hU
  obtain ⟨R, _, _, k, j, hj, hk, hjk, hkR⟩ :=
    exists_completion (inc U) isEmbedding_inc denseRange_inc (countableInter hU)
  obtain ⟨-, -, -, -, h1⟩ := h R j hj.1 hj.2.1 hj.2.2
  let d (x y : H U) : ℝ := if fn c x.toAdd = fn c y.toAdd then 0 else 1
  obtain ⟨d', hd', h0, -, -, hdd⟩ := h1 d (by
    refine continuous_iff_continuousAt.2 fun p ↦ ?_
    refine (continuousAt_const (y := d p.1 p.2)).congr ?_
    have h1 : ∀ᶠ q : H U × H U in 𝓝 p, fn c q.1.toAdd = fn c p.1.toAdd :=
      continuous_fst.continuousAt.eventually (eventually_fn hU c p.1.toAdd)
    have h2 : ∀ᶠ q : H U × H U in 𝓝 p, fn c q.2.toAdd = fn c p.2.toAdd :=
      continuous_snd.continuousAt.eventually (eventually_fn hU c p.2.toAdd)
    filter_upwards [h1, h2] with q h3 h4
    change d p.1 p.2 = if fn c q.1.toAdd = fn c q.2.toAdd then 0 else 1
    rw [h3, h4]) (fun _ ↦ ite_eq_left rfl) (fun x y ↦ by simp only [d, eq_comm])
    fun x y z ↦ by
      change (if fn c x.toAdd = fn c z.toAdd then (0 : ℝ) else 1) ≤
        (if fn c x.toAdd = fn c y.toAdd then 0 else 1) +
          if fn c y.toAdd = fn c z.toAdd then 0 else 1
      split_ifs with h1 h2 h3 h3 h2 h3 h3 <;> first | exact absurd (h2.trans h3) h1 | norm_num
  let K (m : Gr U) : {x : R | ∀ S : Set R, IsGδ S → x ∈ S → (S ∩ range j).Nonempty} := ⟨k m, hkR m⟩
  have hK : Continuous K := hk.subtype_mk _
  have hK' : Continuous fun q : Gr U × Gr U ↦ d' (K q.1) (K q.2) :=
    hd'.comp (hK.prodMap hK)
  have hnear : ∀ᶠ q : Gr U × Gr U in 𝓝 (e U c, e U c), d' (K q.1) (K q.2) < 1 :=
    hK'.continuousAt.eventually (gt_mem_nhds (by
      change d' (K (e U c)) (K (e U c)) < 1
      rw [h0]
      exact zero_lt_one))
  obtain ⟨O₁, h₁, O₂, h₂, hO⟩ := mem_nhds_prod_iff.1 hnear
  have hev := (eventually_ev h₁).and (eventually_ev h₂)
  obtain ⟨a, ha⟩ := hev.exists
  obtain ⟨b, hb, hab⟩ := (hev.and (hU.unbounded a)).exists
  have h3 : d' (K (ev c a).val) (K (ev c b).val) < 1 := hO (mk_mem_prod ha.1 hb.2)
  have h4 := hdd (.ofAdd (ev c a)) (.ofAdd (ev c b))
  have h5 : d (.ofAdd (ev c a)) (.ofAdd (ev c b)) = 1 := by
    change (if fn c (ev (U := U) c a) = fn c (ev (U := U) c b) then (0 : ℝ) else 1) = 1
    rw [fn_ev, fn_ev]
    exact ite_eq_right fun h ↦ hab.ne (WithTop.coe_injective h)
  have h6 (a : I) : K (ev (U := U) c a).val = ⟨j (.ofAdd (ev c a)), fun _ _ h ↦ ⟨_, h, _, rfl⟩⟩ :=
    Subtype.ext (hjk (.ofAdd (ev c a))).symm
  rw [h6, h6, h4, h5] at h3
  exact lt_irrefl _ h3

/-- The `G_δ`-closure of the even subgroup in its Raĭkov completion is not its Dieudonné
completion. -/
theorem not_dieudonne (hU : IsNormal U) :
    ¬ RecentProgress2.ArhangelskiiMoscowGroupDieudonneEqGDeltaClosureRaikov := by
  intro h
  obtain ⟨c⟩ := index_nonempty U
  have := t2Space hU
  obtain ⟨R, _, _, k, j, hj, hk, hjk, hkR⟩ :=
    exists_completion (inc U) isEmbedding_inc denseRange_inc (countableInter hU)
  obtain ⟨-, -, -, h1⟩ := h (H U) R j inferInstance (t2Space_H hU) (moscow_H hU) hj
  let _ : TopologicalSpace (WithTop I) := ⊥
  have : DiscreteTopology (WithTop I) := ⟨rfl⟩
  obtain ⟨g, hg, hgf⟩ := h1 (WithTop I) (fun x ↦ fn c x.toAdd)
    ⟨inferInstance, ⊥, rfl,
      @DiscreteUniformity.instCompleteSpace _ ⊥ (@DiscreteUniformity.mk _ ⊥ rfl)⟩
    (continuous_iff_continuousAt.2 fun x ↦ (continuousAt_const (y := fn c x.toAdd)).congr
      ((eventually_fn hU c x.toAdd).mono fun _ h ↦ h.symm))
  let K (m : Gr U) : RecentProgress2.gDeltaClosure (range j) := ⟨k m, hkR m⟩
  have hK : Continuous (g ∘ K) := hg.comp (hk.subtype_mk _)
  have hval (a : I) : (g ∘ K) (ev (U := U) c a).val = a := by
    have h1 := hgf (.ofAdd (ev c a))
    refine Eq.trans ?_ (h1.trans (fn_ev c a))
    exact congrArg g (Subtype.ext (hjk (.ofAdd (ev c a))).symm)
  have hnear : ∀ᶠ q in 𝓝 (e U c), (g ∘ K) q = (g ∘ K) (e U c) :=
    hK.continuousAt.eventually (mem_nhds_discrete.2 (mem_singleton _))
  have hev := eventually_ev hnear
  obtain ⟨a, ha⟩ := hev.exists
  obtain ⟨b, hb, hab⟩ := (hev.and (hU.unbounded a)).exists
  have h3 : (g ∘ K) (ev c a).val = (g ∘ K) (ev c b).val := Eq.trans ha (Eq.symm hb)
  rw [hval, hval] at h3
  exact hab.ne (WithTop.coe_injective h3)

/-! ### The problems -/

section Final

variable (h : ∃ κ : ZFSet.{0}, IsSupercompactIn univ κ)
include h

theorem exists_normal_of_supercompact :
    ∃ (I : Type) (_ : LinearOrder I) (U : Ultrafilter I), IsNormal U := by
  obtain ⟨κ, hκ⟩ := h
  obtain ⟨A, hA⟩ := SupercompactMeasurable.exists_not_belowMeasurable hκ
  obtain ⟨I, _, _, U, hU⟩ := exists_isNormal hA
  exact ⟨I, _, U, hU⟩

/-- TBE-OP-0867, the negative side: with a supercompact cardinal some Moscow group is not completion
friendly. -/
theorem op0867_not_of_supercompact :
    ¬ ArhangelskiiTkachenkoGroups2.MoscowGroupCompletionFriendly := by
  obtain ⟨I, _, U, hU⟩ := exists_normal_of_supercompact h
  exact fun H' ↦ not_completionFriendly hU (H' (H U) inferInstance (t2Space_H hU) (moscow_H hU))

/-- TBE-OP-3287, the negative side: with a supercompact cardinal there is a Moscow group whose
Dieudonné completion is not its `G_δ`-closure in the Raĭkov completion. -/
theorem op3287_not_of_supercompact :
    ¬ RecentProgress2.ArhangelskiiMoscowGroupDieudonneEqGDeltaClosureRaikov := by
  obtain ⟨I, _, U, hU⟩ := exists_normal_of_supercompact h
  exact not_dieudonne hU

/-- TBE-OP-3929, the negative side: with a supercompact cardinal there is an extremally disconnected
group whose square is not a Moscow space. -/
theorem op3929_not_of_supercompact :
    ¬ ArhangelskiiTkachenkoGroups2.ExtremallyDisconnectedGroupSquareMoscow := by
  obtain ⟨I, _, U, hU⟩ := exists_normal_of_supercompact h
  exact fun H' ↦ not_moscow hU (H' (Multiplicative (Gr U)) inferInstance
    (have := t2Space hU; inferInstanceAs (T2Space (Gr U)))
    ⟨(extremallyDisconnected hU).open_closure⟩)

/-- TBE-OP-4579, the negative side: with a supercompact cardinal there is an extremally disconnected
group whose square does not have countable o-tightness. -/
theorem op4579_not_of_supercompact :
    ¬ RecentProgress2.ArhangelskiiExtremallyDisconnectedGroupSquareCountableOTightness := by
  obtain ⟨I, _, U, hU⟩ := exists_normal_of_supercompact h
  exact fun H' ↦ not_oTight hU (H' (Multiplicative (Gr U)) inferInstance
    (have := t2Space hU; inferInstanceAs (T2Space (Gr U)))
    ⟨(extremallyDisconnected hU).open_closure⟩)

/-- TBE-OP-4580, the negative side: with a supercompact cardinal there is an extremally disconnected
group whose square is not a PT-group. -/
theorem op4580_not_of_supercompact :
    ¬ RecentProgress2.ArhangelskiiExtremallyDisconnectedGroupSquarePT := by
  obtain ⟨I, _, U, hU⟩ := exists_normal_of_supercompact h
  exact fun H' ↦ not_isPTGroup hU
    (H' (H U) inferInstance (t2Space_H hU) (extremallyDisconnected_H hU))

/-- TBE-OP-4186, the negative side: with a supercompact cardinal there is a Moscow group whose
square is not a PT-group. -/
theorem op4186_not_of_supercompact :
    ¬ RecentProgress2.ArhangelskiiMoscowGroupSquareIsPT := by
  obtain ⟨I, _, U, hU⟩ := exists_normal_of_supercompact h
  exact fun H' ↦ not_isPTGroup hU (H' (H U) inferInstance (t2Space_H hU) (moscow_H hU))

/-- TBE-OP-4187, the negative side: with a supercompact cardinal there is a PT-group whose square is
not a PT-group. -/
theorem op4187_not_of_supercompact :
    ¬ RecentProgress2.ArhangelskiiPTGroupSquareIsPT := by
  obtain ⟨I, _, U, hU⟩ := exists_normal_of_supercompact h
  exact fun H' ↦ not_isPTGroup hU (H' (H U) (isPTGroup_H hU))

end Final

end TopologyByExample.OpenProblems.Resolved.MeasurableGroup
