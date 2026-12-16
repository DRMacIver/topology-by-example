/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallBridgeCube
public import TopologyByExample.Theorems.FanTestBouquet

/-!
# A closed subtree of the fan test tree

Restrict the labels and test sequences to the small cube. Every retained
test keeps its whole family of fans. Only the tokens change the multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Function TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne
open TopologyByExample.FanTests TopologyByExample.FanTests.Tree
open TopologyByExample.BiconnectedBridge TopologyByExample.LiphamBouquet

namespace TopologyByExample.SmallFanTree

instance : Infinite I := by
  change Infinite (OmegaOne × ℕ)
  infer_instance

theorem bound : #I ≤ 𝔠 := by
  change #(OmegaOne × ℕ) ≤ 𝔠
  simp only [lift_id, mk_prod, OrdinalCardinalities.omegaOne, mk_nat]
  exact (mul_le_mul' aleph_one_le_continuum aleph0_le_continuum).trans_eq continuum_mul_self

theorem below : BelowMeasurable I :=
  BelowMeasurable.two_continuum (bound.trans (cantor _).le)

/-- Retain only tests supported by the small cube. -/
def keep (t : Test) : Prop :=
  t.x ∈ SmallBridgeCube.core ultra ∧ (∀ n, (t.u n).val ∈ SmallBridgeCube.core ultra) ∧
    (t.token = ∅ ∨ ∃ s : Set ℝ, t.token = {{s}})

/-- The retained points, defined recursively from their parents. -/
def good : Tree → Prop
  | apex _ => True
  | child w z => good w ∧ z.val ∈ SmallBridgeCube.core ultra
  | Tree.inner w t _ _ => good w ∧ keep t

/-- The smaller tree with its subspace topology. -/
abbrev Small := {w : Tree // good w}

theorem arm_good {w : Tree} (hw : good w) {t : Test} (ht : keep t) (n : ℕ) (z : Z) :
    good (arm w t n z) := by
  unfold arm
  split
  · exact ⟨hw,ht.2.1 n⟩
  exact ⟨hw,ht⟩

theorem point_good {w : Tree} (hw : good w) {x : Cube} (hx : x ∈ SmallBridgeCube.core ultra) :
    good (point w x) := by
  unfold point
  split
  · exact ⟨hw,hx⟩
  split
  · trivial
  exact hw

theorem closed : IsClosed {w : Tree | good w} := by
  apply isOpen_compl_iff.mp
  rw [Tree.isOpen_iff]
  constructor
  · intro w t n
    rw [preimage_compl]
    apply isOpen_compl_iff.mpr
    by_cases h : good w ∧ keep t
    · have he : arm w t n ⁻¹' {w | good w} = univ :=
        eq_univ_of_forall fun z ↦ arm_good h.1 h.2 n z
      rw [he]
      exact isClosed_univ
    apply Set.Subsingleton.isClosed
    apply (show ({q} : Set Z).Subsingleton from subsingleton_singleton).anti
    intro z hz
    by_contra he
    change good (arm w t n z) at hz
    rw [arm_inner w t n ⟨z,he⟩] at hz
    exact h hz
  intro w t hw
  refine Eventually.of_forall fun n hn ↦ hw ?_
  change good (feet w t n) at hn
  rw [feet_eq] at hn
  exact point_good hn.1 hn.2.1

theorem emb : IsClosedEmbedding (Subtype.val : Small → Tree) := closed.isClosedEmbedding_subtypeVal

instance : SequentialSpace Small := PointExtension.sequential_closed emb
instance : T1Space Small := inferInstanceAs (T1Space ↥{w : Tree | good w})
instance : PerfectlyNormalSpace Small := emb.isInducing.perfectlyNormalSpace
instance : ParacompactSpace Small := emb.paracompactSpace

/-- The same family of shared ports. -/
def frame : Frame Small where
  free := FanTests.System.free
  a i := ⟨apex i,trivial⟩
  inj _ _ h := injective_apex (congrArg Subtype.val h)
  closed s hs := by
    have hsub : Subtype.val '' s ⊆ range apex := by
      rintro _ ⟨x,hx,rfl⟩
      obtain ⟨i,rfl⟩ := hs hx
      exact mem_range_self _
    rw [← preimage_image_eq s Subtype.val_injective]
    exact (tests.closed _ hsub).preimage continuous_subtypeVal
  large {C} hc hn := by
    have h := large_apex (hc.image _ continuous_subtypeVal.continuousOn)
      (fun hs ↦ hn (fun _ hx _ hy ↦ Subtype.ext (hs (mem_image_of_mem _ hx)
        (mem_image_of_mem _ hy))))
    refine mem_of_superset h ?_
    rintro i ⟨w,hw,he⟩
    change (⟨apex i,trivial⟩ : Small) ∈ C
    exact (show w = (⟨apex i,trivial⟩ : Small) from Subtype.ext he) ▸ hw

theorem connected {J : Set I} (hJ : J ∈ ultra) :
    IsPreconnected {w | good w ∧ root w ∈ J} := by
  classical
  let S := {w | good w ∧ root w ∈ J}
  change IsPreconnected S
  rw [isPreconnected_iff_preconnectedSpace]
  have visit {V : Set S} (hv : IsClopen V) (w : S) (hw : w ∈ V) :
      {i | ∃ hi : apex i ∈ S, (⟨apex i, hi⟩ : S) ∈ V} ∈ ultra := by
    let W := Subtype.val '' V
    let f (x : Cube) := W.boolIndicator (point w.val x)
    have he (a : S) : W.boolIndicator a.val = V.boolIndicator a := by
      apply Bool.eq_iff_iff.mpr
      rw [← mem_iff_boolIndicator,← mem_iff_boolIndicator]
      exact Subtype.val_injective.mem_set_image
    have hf (u : ℕ → Cube) (x : Cube)
        (hu : ∀ n, u n ∈ SmallBridgeCube.core ultra ∧ Bad (u n))
        (hx : x ∈ SmallBridgeCube.core ultra)
        (hk : x = centre ∨ (∃ i ∈ J, mark i = x) ∨ Bad x)
        (ht : Tendsto u atTop (𝓝 x)) : Tendsto (f ∘ u) atTop (𝓝 (f x)) := by
      have hx' : SequentialBridgeTree.Used x := by
        rcases hk with h|⟨i,_,h⟩|h
        · exact Or.inl h
        · exact Or.inr (Or.inl ⟨i,h.symm⟩)
        · exact Or.inr (Or.inr h)
      let t : Test := ⟨x,hx',fun n ↦ ⟨u n,(hu n).2⟩,ht,∅⟩
      have htk : keep t := ⟨hx,fun n ↦ (hu n).1,Or.inl rfl⟩
      have ha (n : ℕ) (z : Z) : arm w.val t n z ∈ S := by
        refine ⟨arm_good w.property.1 htk n z,?_⟩
        unfold arm
        split <;> exact w.property.2
      have hpx : point w.val x ∈ S := by
        refine ⟨point_good w.property.1 hx,?_⟩
        rcases hk with rfl|⟨i,hi,rfl⟩|h
        · rw [point_centre]; exact w.property.2
        · rw [point_mark]; exact hi
        · rw [point_bad _ h]; exact w.property.2
      let a (n : ℕ) (z : Z) : S := ⟨arm w.val t n z,ha n z⟩
      have hc (n : ℕ) : Continuous (a n) := (continuous_arm _ _ _).subtype_mk _
      have hr : Tendsto (fun n ↦ a n p) atTop (𝓝 (⟨_,hpx⟩ : S)) :=
        tendsto_subtype_rng.mpr (tendsto_feet w.val t)
      have hl := ((continuous_boolIndicator_iff_isClopen _).mpr hv).seqContinuous hr
      have eq : f ∘ u = fun n ↦ V.boolIndicator (a n p) := by
        funext n
        change W.boolIndicator (point w.val (u n)) = _
        rw [point_bad _ (hu n).2]
        change W.boolIndicator (child w.val (t.u n)) = _
        rw [← arm_q]
        refine (he (a n q)).trans ?_
        have hm : a n q ∈ V ↔ a n p ∈ V :=
          ⟨fun h ↦ KnasterKuratowski.mem_of_isClopen (hv.preimage (hc n)) (a := q) (b := p) rfl h,
           fun h ↦ KnasterKuratowski.mem_of_isClopen (hv.preimage (hc n)) (a := p) (b := q) rfl h⟩
        exact Bool.eq_iff_iff.mpr (by simpa only [← V.mem_iff_boolIndicator] using hm)
      rw [eq,show f x = _ from he ⟨_,hpx⟩]
      exact hl
    have hi := SmallBridgeCube.visit below centre mark centre_eq_true mark_eq_true
      tendsto_mark J hJ f hf
    have hw' : f centre = true := by
      unfold f
      rw [point_centre,he w]
      exact (V.mem_iff_boolIndicator _).mp hw
    refine mem_of_superset (ultra.inter_mem hJ hi) ?_
    rintro i ⟨hj,h⟩
    have ha : apex i ∈ S := ⟨trivial,hj⟩
    refine ⟨ha,(V.mem_iff_boolIndicator _).mpr ?_⟩
    rw [← he,← hw',← show f (mark i) = f centre from h]
    simp [f]
  apply preconnectedSpace_iff_clopen.mpr
  intro V hv
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨i, ⟨_, hi⟩, ⟨_, hi'⟩⟩ := ultra.nonempty_of_mem
    (ultra.inter_mem (visit hv x hx) (visit hv.compl y hy))
  exact hi' hi

instance : PreconnectedSpace Small := by
  apply isPreconnected_iff_preconnectedSpace.mp
  simpa only [mem_univ,and_true] using connected (J := univ) univ_mem

theorem noCountable : ¬HasCountableDispersionSet Small := by
  rintro ⟨D,hc,ht⟩
  let J := (root '' (Subtype.val '' D))ᶜ
  have hJ : J ∈ ultra :=
    mem_ultra_of_countable_compl (by simpa [J] using (hc.image Subtype.val).image root)
  let A := {w | good w ∧ root w ∈ J}
  have ha : A ⊆ {w | good w} := fun _ h ↦ h.1
  have hpre : IsPreconnected (Subtype.val ⁻¹' A : Set Small) :=
    emb.isInducing.isPreconnected_image.mp (by
      rw [image_preimage_eq_inter_range,inter_eq_left.mpr
        (show A ⊆ range (Subtype.val : Small → Tree) from fun z hz ↦ ⟨⟨z,ha hz⟩,rfl⟩)]
      exact connected hJ)
  have hsub : (Subtype.val ⁻¹' A : Set Small) ⊆ Dᶜ :=
    fun z hz h ↦ hz.2 (mem_image_of_mem _ (mem_image_of_mem _ h))
  apply notMem_ultra_of_countable _ hJ
  apply Set.Subsingleton.countable
  exact fun _ hi _ hj ↦ frame.inj (ht _ hsub hpre
    (show frame.a _ ∈ Subtype.val ⁻¹' A from ⟨trivial,hi⟩)
    (show frame.a _ ∈ Subtype.val ⁻¹' A from ⟨trivial,hj⟩))

theorem keep_shifts : keep shifts := by
  have hc := SmallBridgeCube.centre_mem (U := ultra) centre centre_eq_true
  exact ⟨hc,fun n ↦ SmallBridgeCube.shift_mem {(idx.1,n)} hc,Or.inl rfl⟩

/-- A copy of the fan in the retained subtree for decorating it. -/
def row : FanDecoration.Row frame where
  f z := ⟨testRow.f z,arm_good (w := apex idx) trivial keep_shifts 0 z⟩
  cont := testRow.cont.subtype_mk _
  inj _ _ h := testRow.inj (congrArg Subtype.val h)
  avoid z h := by
    obtain ⟨i,hi⟩ := h
    exact testRow.avoid z ⟨i,congrArg Subtype.val hi⟩
  closed s hs := by
    convert (testRow.closed s hs).preimage (continuous_subtypeVal (p := good)) using 1
    ext w
    constructor
    · rintro ⟨z,hz,rfl⟩
      exact ⟨z,hz,rfl⟩
    · rintro ⟨z,hz,he⟩
      exact ⟨z,hz,Subtype.ext he⟩

/-- The retained feet converging to each vertex. -/
def step (w : Small) (n : ℕ) : Small := ⟨feet w.val shifts n,arm_good w.property keep_shifts n p⟩

theorem step_limit (w : Small) : Tendsto (step w) atTop (𝓝 w) := by
  apply tendsto_subtype_rng.mpr
  simpa only [show shifts.x = centre from rfl,point_centre] using! tendsto_feet w.val shifts

theorem meagre : IsMeagre (univ : Set Small) := by
  refine (isMeagre_iUnion (f := fun k ↦ {w : Small | (height w.val) ≤ k}) fun k ↦ ?_).mono
    (fun w _ ↦ mem_iUnion.mpr ⟨(height w.val), le_refl (height w.val)⟩)
  apply IsNowhereDense.isMeagre
  have hc : IsClosed {w : Small | (height w.val) ≤ k} :=
    (closed_height (J := I) k).preimage continuous_subtypeVal
  rw [hc.isNowhereDense_iff]
  let V := interior {w : Small | (height w.val) ≤ k}
  apply eq_empty_of_forall_notMem
  intro w hw
  have hl (m : ℕ) : ∃ z ∈ V, m ≤ (height z.val) := by
    induction m with
    | zero => exact ⟨w,hw,Nat.zero_le _⟩
    | succ m ih =>
      obtain ⟨x,hx,hh⟩ := ih
      obtain ⟨n,hn⟩ := ((step_limit x).eventually (isOpen_interior.eventually_mem hx)).exists
      refine ⟨step x n,hn,?_⟩
      change m + 1 ≤ height (feet x.val shifts n)
      rw [feet_eq]
      exact Nat.succ_le_succ hh
  obtain ⟨z,hz,he⟩ := hl (k+1)
  exact Nat.not_succ_le_self _ (he.trans (interior_subset hz))

theorem notFrechet : ¬FrechetUrysohnSpace Small := by
  intro hf
  let x := frame.a idx
  let a := step x
  let A := {z | ∃ n m, z = step (a n) m}
  have ha : x ∈ closure A := by
    apply isClosed_closure.mem_of_tendsto (step_limit x)
    exact Eventually.of_forall fun n ↦ mem_closure_of_tendsto (step_limit (a n))
      (Eventually.of_forall fun m ↦ ⟨n,m,rfl⟩)
  obtain ⟨y,hy,ht⟩ := mem_closure_iff_seq_limit.mp ha
  choose N M hnm using hy
  have h (w : Tree) : ∃ b : ℕ, ∀ k ≥ b, (a (N k)).val ≠ w := by
    by_cases hw : w = apex idx
    · exact ⟨0,fun k _ ↦ by simp [a,x,step,feet_eq,hw]⟩
    have hc := (tendsto_feet w shifts).isCompact_insert_range.isClosed
    rw [show shifts.x = centre from rfl,point_centre] at hc
    have hn : apex idx ∉ insert w (range (feet w shifts)) := by simp [Ne.symm hw,feet_eq]
    obtain ⟨b,hb⟩ := eventually_atTop.1
      ((tendsto_subtype_rng.mp ht).eventually (hc.isOpen_compl.eventually_mem hn))
    refine ⟨b,fun k hk he ↦ hb k hk (Or.inr ⟨M k,?_⟩)⟩
    rw [hnm]
    exact congrArg (fun z ↦ feet z shifts (M k)) he.symm
  choose b hb using h
  let g (w : Tree) := ∑ k ∈ Finset.range (b w), M k
  have hn := (closed_short g).mem_of_tendsto (tendsto_subtype_rng.mp ht)
    (Eventually.of_forall fun k ↦ by
      refine ⟨(a (N k)).val,shifts,M k,?_,congrArg Subtype.val (hnm k)⟩
      exact Finset.single_le_sum (f := M) (fun _ _ ↦ Nat.zero_le _)
        (Finset.mem_range.mpr (lt_of_not_ge fun e ↦ hb _ k e rfl)))
  simp [x,frame,feet_eq] at hn

private abbrev E := ↥(SmallBridgeCube.core ultra)
private abbrev T := {t : Test // keep t}
private abbrev K := {s : Set (Set (Set ℝ)) // s = ∅ ∨ ∃ r : Set ℝ, s = {{r}}}

private theorem size_token : #K ≤ 2 ^ 𝔠 := by
  let f : Option (Set ℝ) → K
    | none => ⟨∅,Or.inl rfl⟩
    | some s => ⟨{{s}},Or.inr ⟨s,rfl⟩⟩
  have hf : Surjective f := by
    rintro ⟨_,rfl|⟨s,rfl⟩⟩
    · exact ⟨none,rfl⟩
    · exact ⟨some s,rfl⟩
  have h := aleph0_le_continuum.trans (cantor _).le
  refine (mk_le_of_surjective hf).trans ?_
  rw [mk_option,mk_set,mk_real,add_eq_left h (one_le_aleph0.trans h)]

private theorem size_E : #E ≤ 2 ^ 𝔠 :=
  (SmallBridgeCube.size ultra).trans (power_le_power_left two_ne_zero bound)

private theorem size_test : #T ≤ 2 ^ 𝔠 := by
  let f (t : T) : E × (ℕ → E) × K :=
    (⟨t.val.x,t.property.1⟩,fun n ↦ ⟨(t.val.u n).val,t.property.2.1 n⟩,
      ⟨t.val.token,t.property.2.2⟩)
  have hf : Injective f := by
    intro t u h
    have he := congrArg (fun z : E × (ℕ → E) × K ↦ z.1.val) h
    have hu : t.val.u = u.val.u :=
      funext fun n ↦ Subtype.ext (congrArg (fun z : E × (ℕ → E) × K ↦ (z.2.1 n).val) h)
    have hk := congrArg (fun z : E × (ℕ → E) × K ↦ z.2.2.val) h
    change t.val.x = u.val.x at he
    change t.val.token = u.val.token at hk
    apply Subtype.ext
    cases t with | mk t _ =>
      cases u with | mk u _ =>
        cases t; cases u
        simp only at he hu hk ⊢
        subst_vars
        rfl
  have h := aleph0_le_continuum.trans (cantor _).le
  refine (mk_le_of_injective hf).trans ?_
  simp only [mk_prod,mk_arrow,mk_nat,lift_id]
  refine (mul_le_mul' size_E ?_).trans_eq (mul_eq_self h)
  refine (mul_le_mul' ?_ size_token).trans_eq (mul_eq_self h)
  refine (power_le_power_right size_E).trans ?_
  rw [← power_mul,mul_eq_left aleph0_le_continuum aleph0_le_continuum aleph0_pos.ne']

private abbrev C := {z : {x : Cube // Bad x} // z.val ∈ SmallBridgeCube.core ultra}
private abbrev L := C ⊕ T × ℕ × {z : Z // z ≠ q}

private def grow (w : Small) : L → Small
  | .inl z => ⟨child w.val z.val,w.property,z.property⟩
  | .inr (t,n,z) => ⟨Tree.inner w.val t.val n z,w.property,t.property⟩

theorem size : #Small = 2 ^ 𝔠 := by
  let g (a : I × List L) := a.2.foldl grow (frame.a a.1)
  have hg : Surjective g := by
    rintro ⟨w,hw⟩
    induction w with
    | apex i => exact ⟨(i,[]),rfl⟩
    | child w z ih =>
      obtain ⟨⟨i,l⟩,he⟩ := ih hw.1
      refine ⟨(i,l ++ [.inl ⟨z,hw.2⟩]),?_⟩
      rw [show g (i, l ++ [.inl ⟨z,hw.2⟩]) = grow (g (i,l)) (.inl ⟨z,hw.2⟩) by
        simp [g,List.foldl_append],he]
      rfl
    | inner w t n z ih =>
      obtain ⟨⟨i,l⟩,he⟩ := ih hw.1
      let b : L := .inr (⟨t,hw.2⟩,n,z)
      refine ⟨(i,l ++ [b]),?_⟩
      rw [show g (i, l ++ [b]) = grow (g (i,l)) b by simp [g,List.foldl_append],he]
      rfl
  apply le_antisymm
  · have hc : #C ≤ 2 ^ 𝔠 := by
      let f (z : C) : E := ⟨z.val.val,z.property⟩
      exact (mk_le_of_injective (f := f) (fun _ _ e ↦ Subtype.ext
        (Subtype.ext (congrArg (fun a : E ↦ a.val) e)))).trans size_E
    have hz : #Z = 𝔠 :=
      (mk_congr KnasterKuratowski.paramsHomeomorph.symm.toEquiv).trans FanCardinality.punctured
    have h := aleph0_le_continuum.trans (cantor _).le
    refine (mk_le_of_surjective hg).trans ?_
    simp only [mk_prod,lift_id]
    refine (mul_le_mul' (bound.trans (cantor _).le)
      ((mk_list_le_max _).trans (max_le h ?_))).trans_eq (mul_eq_self h)
    simp only [L,mk_sum,mk_prod,lift_id,mk_nat]
    refine (add_le_add hc ?_).trans_eq (add_eq_self h)
    refine (mul_le_mul' size_test ?_).trans_eq (mul_eq_self h)
    exact (mul_le_mul' h ((mk_subtype_le _).trans (hz.le.trans (cantor _).le))).trans_eq
      (mul_eq_self h)
  · let t (s : Set ℝ) : Test := { shifts with token := {{s}} }
    have ht (s) : keep (t s) := ⟨keep_shifts.1,keep_shifts.2.1,Or.inr ⟨s,rfl⟩⟩
    let f (s : Set ℝ) : Small := ⟨feet (apex idx) (t s) 0,
      arm_good (w := apex idx) trivial (ht s) 0 p⟩
    have hf : Injective f := by
      intro s r e
      have h := congrArg Subtype.val e
      simp only [f,feet_eq,TreeOf.inner.injEq] at h
      exact singleton_injective (singleton_injective (congrArg TestOf.token h.2.1))
    simpa only [mk_set,mk_real] using mk_le_of_injective hf

instance : Nonempty Small := ⟨frame.a idx⟩

instance : BiconnectedSpace Small where
  partition_subsingleton A B hA hB hd _ := by
    by_contra! h
    obtain ⟨i,hi,hj⟩ := ultra.nonempty_of_mem
      (ultra.inter_mem (frame.large hA h.1.not_subsingleton) (frame.large hB h.2.not_subsingleton))
    exact disjoint_left.mp hd hi hj

theorem notLindelof : ¬LindelofSpace Small := by
  intro h
  have hd : IsDiscrete (range frame.a) := by
    apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
    intro s hs
    exact ⟨s,frame.closed s hs,by simp [inter_eq_self_of_subset_left hs]⟩
  have hc := (frame.closed _ Subset.rfl).isLindelof
  exact notMem_ultra_of_countable
    ((hc.countable_of_isDiscrete hd).preimage frame.inj) (by rw [preimage_range]; exact univ_mem)

theorem extra_size : #(FanDecoration.Space row) = 2 ^ 𝔠 := by
  apply le_antisymm
  · have hs : Surjective (Sum.elim ApexWedge.left ApexWedge.right :
        Small ⊕ Z → FanDecoration.Space row) := by
      intro x
      rcases (show x ∈ (range ApexWedge.left ∪ range ApexWedge.right :
        Set (FanDecoration.Space row)) by rw [ApexWedge.cover]; trivial)
        with ⟨y,rfl⟩ | ⟨z,rfl⟩
      · exact ⟨.inl y,rfl⟩
      exact ⟨.inr z,rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    have hz : #Z = 𝔠 :=
      (mk_congr KnasterKuratowski.paramsHomeomorph.symm.toEquiv).trans FanCardinality.punctured
    rw [mk_sum,lift_id,lift_id,size,hz,
      add_eq_left (aleph0_le_continuum.trans (cantor _).le) (cantor _).le]
  exact size.ge.trans (mk_le_of_injective (FanDecoration.leftClosed row).injective)

open PortBouquet

variable (B : Type*) [TopologicalSpace B]

/-- The small fan test bouquet. -/
abbrev Plain := Over frame B

/-- The decorated small fan test bouquet. -/
abbrev Extra := Over (FanDecoration.frame row) B

variable [Nonempty B]

omit [TopologicalSpace B] in
theorem over_size {Y : Type} [TopologicalSpace Y] (F : Frame Y) (h : #Y = 2 ^ 𝔠) :
    #(Over F B) = max #B (2 ^ 𝔠) := by
  apply le_antisymm
  · have hs : Surjective (fun a : B × Y ↦ copy B (port F) a.1 a.2) := by
      intro x
      obtain ⟨b,y,rfl⟩ := exists_copy B (port F) x
      exact ⟨(b,y),rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    simp only [mk_prod,lift_uzero,h,lift_power,lift_ofNat,lift_continuum]
    exact (mul_le_mul' (le_max_left _ _) (le_max_right _ _)).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans ((cantor _).le.trans (le_max_right _ _))))
  · refine max_le (mk_le_of_injective (f := PortBouquet.base B (port F)) ?_) ?_
    · exact fun _ _ e ↦ Sum.inl.inj (PortAdjunction.spine.inj e)
    simpa [h] using lift_mk_le_lift_mk_of_injective
      (injective_copy B (port F) (Classical.arbitrary B))

theorem obstructions {X : Type*} [TopologicalSpace X] {f : Small → X}
    (he : IsEmbedding f) : ¬HasCountableDispersionSet X ∧
      ¬FrechetUrysohnSpace X ∧ ¬SequentiallyDiscreteSpace X := by
  refine ⟨?_,fun _ ↦ notFrechet he.isInducing.frechetUrysohnSpace,?_⟩
  · rintro ⟨D,hc,ht⟩
    apply noCountable
    refine ⟨f ⁻¹' D,hc.preimage he.injective,?_⟩
    intro C hs hC x hx y hy
    exact he.injective (ht _ (image_subset_iff.mpr hs) (hC.image _ he.continuous.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  · intro h
    have ht := step_limit (frame.a idx)
    obtain ⟨n,hn⟩ := (h.eventually_eq_of_tendsto _ _ ((he.continuous.tendsto _).comp ht)).exists
    have heq := congrArg Subtype.val (he.injective hn)
    simp [step,frame,feet_eq] at heq

theorem plainProfile : ¬HasCountableDispersionSet (Plain B) ∧
    ¬FrechetUrysohnSpace (Plain B) ∧ ¬SequentiallyDiscreteSpace (Plain B) :=
  obstructions (PortBouquet.embedding B (port frame) (Classical.arbitrary B))

theorem extraProfile : ¬HasCountableDispersionSet (Extra B) ∧
    ¬FrechetUrysohnSpace (Extra B) ∧ ¬SequentiallyDiscreteSpace (Extra B) :=
  obstructions ((PortBouquet.embedding B (port (FanDecoration.frame row))
    (Classical.arbitrary B)).comp (FanDecoration.leftClosed row).isEmbedding)

end TopologyByExample.SmallFanTree
