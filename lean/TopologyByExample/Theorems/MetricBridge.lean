/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanBridgeTreeLabels
public import TopologyByExample.Theorems.SmallFanTree
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.LeafBundle015
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PLimitClosure
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle019

/-!
# Metric bridges on the small cube

Retain the tests and children whose labels belong to the small cube.
Sequences are carried by blocks of rows. The subspace inherits a metric,
and the clopen test still reaches a large set of apexes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MetricBridge
open FanBridgeTree BiconnectedBridge FanTests
open PrunedFan (Scale)
open LiphamBouquet (IndexedFrame)

variable {A : Type} [FanTests.System A] [Infinite A] [Scale A]

local notation "U₀" => system A
local notation "i₀" => LiphamBouquet.index (system A)

/-- A test supported by the small cube. -/
def keep (t : TrialOf A) : Prop :=
  t.x ∈ SmallBridgeCube.core U₀ ∧ ∀ n, t.u n ∈ SmallBridgeCube.core U₀

/-- Retain a row precisely when its parent and its entire test are retained. -/
def good : MetricTree A → Prop
  | apex _ => True
  | child w z => good w ∧ z.val ∈ SmallBridgeCube.core U₀
  | port w t _ _ => good w ∧ keep t

/-- The metric subtree. -/
abbrev Space (A : Type) [FanTests.System A] [Infinite A] :=
  {w : MetricTree A // good w}

local notation "Model" => Space A

instance : MetrizableSpace Model := by
  let : SigmaLocallyFiniteBase (MetricTree A) := sigmaBase
  let : MetrizableSpace (MetricTree A) := metrizableSpace_of_sigmaLocallyFiniteBase
  exact IsEmbedding.subtypeVal.metrizableSpace

omit [Scale A] in
theorem point_good {w : MetricTree A} (hw : good w) {x : (Set A → Bool)}
    (hx : x ∈ SmallBridgeCube.core U₀) : good (point w x) := by
  unfold point
  split
  · exact ⟨hw,hx⟩
  split
  · trivial
  exact hw

/-- The same family of shared ports. -/
def ports : IndexedFrame U₀ Model where
  free := FanTests.System.free
  a i := ⟨apex i,trivial⟩
  inj _ _ h := by
    have e := congrArg Subtype.val h
    cases e
    rfl
  closed s hs := by
    have hsub : Subtype.val '' s ⊆ range (apex (ι := A)) := by
      rintro _ ⟨x,hx,rfl⟩
      obtain ⟨i,rfl⟩ := hs hx
      exact mem_range_self _
    rw [← preimage_image_eq s Subtype.val_injective]
    apply IsClosed.preimage continuous_subtypeVal
    rw [← image_preimage_eq_of_subset hsub]
    exact isOpen_compl_iff.mp (open_domain _)
  large {C} hc hn := by
    have h := large_apex (hc.image _ continuous_subtypeVal.continuousOn)
      (fun hs ↦ hn (fun _ hx _ hy ↦ Subtype.ext (hs (mem_image_of_mem _ hx)
        (mem_image_of_mem _ hy))))
    refine mem_of_superset h ?_
    rintro i ⟨w,hw,he⟩
    change (⟨apex i,trivial⟩ : Model) ∈ C
    exact (show w = (⟨apex i,trivial⟩ : Model) from Subtype.ext he) ▸ hw

theorem connected {J : Set A} (hJ : J ∈ U₀) :
    IsPreconnected {w | good w ∧ root w ∈ J} := by
  classical
  let S := {w | good w ∧ root w ∈ J}
  change IsPreconnected S
  rw [isPreconnected_iff_preconnectedSpace]
  have visit {V : Set S} (hv : IsClopen V) (w : S) (hw : w ∈ V) :
      {i | ∃ hi : apex i ∈ S, (⟨apex i, hi⟩ : S) ∈ V} ∈ U₀ := by
    let W := Subtype.val '' V
    let f (x : (Set A → Bool)) := W.boolIndicator (point w.val x)
    have he (a : S) : W.boolIndicator a.val = V.boolIndicator a := by
      apply Bool.eq_iff_iff.mpr
      rw [← mem_iff_boolIndicator,← mem_iff_boolIndicator]
      exact Subtype.val_injective.mem_set_image
    have hf (u : ℕ → (Set A → Bool)) (x : (Set A → Bool))
        (hu : ∀ n, u n ∈ SmallBridgeCube.core U₀ ∧ Defect (u n))
        (hx : x ∈ SmallBridgeCube.core U₀)
        (hk : x = origin ∨ (∃ i ∈ J, evalAt i = x) ∨ Defect x)
        (ht : Tendsto u atTop (𝓝 x)) : Tendsto (f ∘ u) atTop (𝓝 (f x)) := by
      have hx' : Allowed x := by
        rcases hk with h|⟨i,_,h⟩|h
        · exact Or.inl h
        · exact Or.inr (Or.inl ⟨i,h.symm⟩)
        · exact Or.inr (Or.inr h)
      let t : TrialOf A := ⟨u,x,fun n ↦ (hu n).2,hx',ht⟩
      have htk : keep t := ⟨hx,fun n ↦ (hu n).1⟩
      have ha (j : Option ℕ) (z : Tip) : port w.val t j z ∈ S :=
        ⟨⟨w.property.1,htk⟩,w.property.2⟩
      have htgt (j : Option ℕ) : target w.val t j ∈ S := by
        cases j with
        | some n =>
          change point w.val (u n) ∈ S
          rw [point,dite_eq_left (hu n).2]
          exact ⟨⟨w.property.1,(hu n).1⟩,w.property.2⟩
        | none =>
          change point w.val x ∈ S
          refine ⟨point_good w.property.1 hx,?_⟩
          rcases hk with rfl|⟨i,hi,rfl⟩|h
          · rw [at_origin]; exact w.property.2
          · rw [at_evalAt]; exact hi
          · rw [point,dite_eq_left h]; exact w.property.2
      have h := tendsto_label w.val t ha htgt
        ((continuous_boolIndicator_iff_isClopen _).mpr hv)
      simp only [← he] at h
      exact h
    have hi := SmallBridgeCube.visit PrunedFan.below origin evalAt origin_true evalAt_true
      PrunedFan.tendsto_evalAt J hJ f hf
    have hw' : f origin = true := by
      unfold f
      rw [at_origin,he w]
      exact (V.mem_iff_boolIndicator _).mp hw
    refine mem_of_superset ((U₀).inter_mem hJ hi) ?_
    rintro i ⟨hj,h⟩
    have ha : apex i ∈ S := ⟨trivial,hj⟩
    refine ⟨ha,(V.mem_iff_boolIndicator _).mpr ?_⟩
    rw [← he,← hw',← show f (evalAt i) = f origin from h]
    simp [f,at_evalAt]
  apply preconnectedSpace_iff_clopen.mpr
  intro V hv
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨i, ⟨_, hi⟩, ⟨_, hi'⟩⟩ := (U₀).nonempty_of_mem
    ((U₀).inter_mem (visit hv x hx) (visit hv.compl y hy))
  exact hi' hi

instance : PreconnectedSpace Model := by
  change PreconnectedSpace ↥{w : MetricTree A | good w}
  apply isPreconnected_iff_preconnectedSpace.mp
  simpa only [mem_univ,and_true] using connected (J := (univ : Set A)) univ_mem

local notation "ports₀" => ports (A := A)

instance : Nonempty Model := ⟨(ports₀).a i₀⟩

instance : BiconnectedSpace Model where
  partition_subsingleton A B hA hB hd _ := by
    by_contra! h
    obtain ⟨i,hi,hj⟩ := (U₀).nonempty_of_mem
      ((U₀).inter_mem ((ports₀).large hA h.1.not_subsingleton)
        ((ports₀).large hB h.2.not_subsingleton))
    exact disjoint_left.mp hd hi hj

/-- A dispersion set must meet branches over a large set of roots. -/
theorem roots_large {D : Set Model} (ht : IsTotallyDisconnected Dᶜ) :
    root '' (Subtype.val '' D) ∈ U₀ := by
  by_contra hn
  let J := (root '' (Subtype.val '' D))ᶜ
  have hJ : J ∈ U₀ := Ultrafilter.compl_mem_iff_notMem.mpr hn
  let S := {w | good w ∧ root w ∈ J}
  have ha : S ⊆ {w | good w} := fun _ h ↦ h.1
  have hpre : IsPreconnected (Subtype.val ⁻¹' S : Set Model) :=
    IsEmbedding.subtypeVal.isInducing.isPreconnected_image.mp (by
      rw [image_preimage_eq_inter_range,inter_eq_left.mpr
        (show S ⊆ range (Subtype.val : Model → MetricTree A) from fun z hz ↦ ⟨⟨z,ha hz⟩,rfl⟩)]
      exact connected hJ)
  have hsub : (Subtype.val ⁻¹' S : Set Model) ⊆ Dᶜ :=
    fun z hz h ↦ hz.2 (mem_image_of_mem _ (mem_image_of_mem _ h))
  obtain ⟨i,hi⟩ := (U₀).nonempty_of_mem hJ
  apply FanTests.System.free i
  refine mem_of_superset hJ fun j hj ↦ (ports₀).inj (ht _ hsub hpre
    (show (ports₀).a j ∈ Subtype.val ⁻¹' S from ⟨trivial,hj⟩)
    (show (ports₀).a i ∈ Subtype.val ⁻¹' S from ⟨trivial,hi⟩))

/-- No embedding into a space with a dispersion point is possible. -/
theorem noPoint {X : Type*} [TopologicalSpace X] {f : Model → X} (he : IsEmbedding f) :
    ¬HasDispersionPoint X := by
  intro hpoint
  obtain ⟨x,ht⟩ := hpoint.exists_point
  have hd : IsTotallyDisconnected (f ⁻¹' {x})ᶜ := by
    intro C hs hC y hy z hz
    exact he.injective (ht _ (image_subset_iff.mpr hs) (hC.image _ he.continuous.continuousOn)
      (mem_image_of_mem _ hy) (mem_image_of_mem _ hz))
  have h := roots_large hd
  obtain ⟨i,hi⟩ := (U₀).nonempty_of_mem h
  apply FanTests.System.free i
  have hs := (((show ({x} : Set X).Subsingleton from subsingleton_singleton).preimage
    he.injective).image Subtype.val).image root
  exact mem_of_superset h fun _ hj ↦ hs hj hi

theorem noCountable : ¬HasCountableDispersionSet (Space SequentialBridge.I) := by
  rintro ⟨D,hc,ht⟩
  exact UniformUltrafilterOmegaOne.notMem_ultra_of_countable
    ((hc.image Subtype.val).image root) (roots_large ht)

theorem disperse : HasCountableDispersionSet (Space ℕ) := by
  let F := ports (A := ℕ)
  refine ⟨range F.a,countable_range _,?_⟩
  intro C hs hc
  by_contra hn
  obtain ⟨i,hi⟩ := (system ℕ).nonempty_of_mem (F.large hc hn)
  exact hs hi (mem_range_self _)


omit [Infinite A] [Scale A] in
private def asTest (s : TrialOf A) : TestOf A :=
  ⟨s.x,s.used,fun n ↦ ⟨s.u n,s.bad n⟩,s.conv,∅⟩

omit [Infinite A] [Scale A] in
private theorem asTest_inj : Injective (asTest (A := A)) := by
  rintro ⟨u,x,_,_,_⟩ ⟨v,y,_,_,_⟩ h
  have hx : x = y := congrArg TestOf.x h
  have hu : u = v := funext fun n ↦ congrArg (fun t : TestOf A ↦ (t.u n).val) h
  subst y v
  rfl

private def serial : Option ℕ → ℕ
  | none => 0
  | some n => n + 1

private theorem serial_inj : Injective serial := by
  intro a b
  cases a <;> cases b <;> simp [serial]

private def code : MetricTree A → TreeOf A
  | apex i => .apex i
  | child w z => .child (code w) z
  | port w s j t => .inner (code w) (asTest s) (serial j) t

omit [Infinite A] [Scale A] in
private theorem code_inj : Injective (code (A := A)) := by
  intro w
  induction w with
  | apex i => intro v; cases v <;> simp [code]
  | child w z ih =>
    intro v
    cases v <;> simp only [code, reduceCtorEq, imp_self, TreeOf.child.injEq,
      MetricTree.child.injEq, and_imp]
    exact fun e h ↦ ⟨ih e,h⟩
  | port w s j t ih =>
    intro v
    cases v <;> simp only [code, reduceCtorEq, imp_self, TreeOf.inner.injEq,
      asTest_inj.eq_iff, serial_inj.eq_iff, ne_eq, MetricTree.port.injEq, and_imp]
    exact fun e a b c ↦ ⟨ih e,a,b,c⟩

private theorem good_code (w : MetricTree A) (h : good w) : PrunedFan.good (code w) := by
  induction w with
  | apex => trivial
  | child w z ih => exact ⟨ih h.1,h.2⟩
  | port w s j t ih => exact ⟨ih h.1,h.2.1,h.2.2,Or.inl rfl⟩

theorem size_le : #Model ≤ 2 ^ Scale.exponent (A := A) := by
  let f (w : Model) : PrunedFan.Pruned A := ⟨code w.val,good_code w.val w.property⟩
  have hf : Injective f := fun _ _ h ↦ Subtype.ext (code_inj (congrArg Subtype.val h))
  exact (mk_le_of_injective hf).trans_eq PrunedFan.size

omit [Infinite A] [Scale A] in
private theorem closed_levels (k : ℕ) : IsClosed {w : MetricTree A | rank w ≤ k} := by
  apply isOpen_compl_iff.mp
  apply Good.isOpen
  refine ⟨⟨?_,?_⟩,1,one_pos,?_⟩
  · intro w s j
    by_cases h : rank w + 2 ≤ k <;> simp [preimage, rank, h]
  · intro w s h
    exact ⟨1,one_pos,Eventually.of_forall fun _ _ _ ↦ h⟩
  intro w s j h t _
  exact fun he ↦ h ((rank_target_lt w s j t).le.trans he)

/-- Test for a sequence of shifts converging to the centre. -/
def centreTrial : TrialOf A :=
  ⟨fun n ↦ (PrunedFan.shifted (A := A) |>.u n).val, origin,
    fun n ↦ (PrunedFan.shifted (A := A) |>.u n).property,
    Or.inl rfl,PrunedFan.shifted.ht⟩

theorem kept : keep (centreTrial (A := A)) :=
  ⟨PrunedFan.keep_shifts.1,PrunedFan.keep_shifts.2.1⟩

/-- A full row rooted at each retained point. -/
def branch (w : Model) (z : Z) : Model := by
  refine ⟨fan w.val centreTrial none z,?_⟩
  unfold fan
  split
  · change good (point w.val origin)
    rw [at_origin]
    exact w.property
  exact ⟨w.property,kept⟩

theorem branch_q (w : Model) : branch w q = w := by
  apply Subtype.ext
  change fan w.val centreTrial none q = w.val
  rw [fan_q]
  exact at_origin _

theorem cont_branch (w : Model) : Continuous (branch w) :=
  (continuous_fan _ _ _).subtype_mk _

theorem higher {w : Model} {V : Set Model} (ho : IsOpen V) (hw : w ∈ V) :
    ∃ y ∈ V, rank w.val < rank y.val ∧ y.val ∉ range (apex (ι := A)) := by
  have hq : q ∈ branch w ⁻¹' V := by simpa [branch_q] using hw
  obtain ⟨z,hz,hn⟩ : ∃ z ∈ branch w ⁻¹' V, z ≠ q := by
    by_contra! h
    have hc : IsClopen (branch w ⁻¹' V) :=
      ⟨Set.Subsingleton.isClosed
        (fun _ hx _ hy ↦ (h _ hx).trans (h _ hy).symm),ho.preimage (cont_branch w)⟩
    exact p_ne_q (h p (KnasterKuratowski.mem_of_isClopen hc (a := q) (b := p) rfl hq))
  refine ⟨branch w z,hz,?_⟩
  change rank w.val < rank (fan w.val centreTrial none z) ∧
    fan w.val centreTrial none z ∉ range (apex (ι := A))
  rw [fan,dite_eq_right hn]
  exact ⟨by simp [rank],by rintro ⟨_,e⟩; cases e⟩

theorem meagre : IsMeagre (univ : Set Model) := by
  refine (isMeagre_iUnion (f := fun k ↦ {w : Model | rank w.val ≤ k}) fun k ↦ ?_).mono
    (fun w _ ↦ mem_iUnion.mpr ⟨rank w.val,le_refl (rank w.val)⟩)
  apply IsNowhereDense.isMeagre
  have hc : IsClosed {w : Model | rank w.val ≤ k} :=
    (closed_levels k).preimage continuous_subtypeVal
  rw [hc.isNowhereDense_iff]
  let V := interior {w : Model | rank w.val ≤ k}
  apply eq_empty_of_forall_notMem
  intro w hw
  have hl (m : ℕ) : ∃ z ∈ V, m ≤ rank z.val := by
    induction m with
    | zero => exact ⟨w,hw,Nat.zero_le _⟩
    | succ m ih =>
      obtain ⟨x,hx,hh⟩ := ih
      obtain ⟨y,hy,ht,_⟩ := higher isOpen_interior hx
      exact ⟨y,hy,lt_of_le_of_lt hh ht⟩
  obtain ⟨z,hz,he⟩ := hl (k+1)
  exact Nat.not_succ_le_self _ (he.trans (interior_subset hz))

open Classical in
omit [Scale A] in
private theorem many : ∃ f : Set A → Model, Injective f ∧
    ∀ S ⊆ range f, IsClosed S := by
  let v (D : Set A) := ({D} : Set (Set A)).boolIndicator
  have hd (D : Set A) : Defect (v D) := by
    obtain ⟨E,hE⟩ := (Set.toFinite ({D,Dᶜ} : Set (Set A))).exists_notMem
    simp only [mem_insert_iff, mem_singleton_iff,not_or] at hE
    refine ⟨E,?_⟩
    have he : Eᶜ ≠ D := fun h ↦ hE.2 (by rw [← h,compl_compl])
    exact ((notMem_iff_boolIndicator ({D} : Set (Set A)) _).mp hE.1).trans
      ((notMem_iff_boolIndicator ({D} : Set (Set A)) _).mp he).symm
  have hm (D : Set A) : v D ∈ SmallBridgeCube.core U₀ := by
    let : MeasurableSpace (Set A) := SmallBridgeCube.masks U₀
    let : MeasurableSingletonClass (Set A) := SmallBridgeCube.atomic U₀
    change MeasurableSet {i | v D i = true}
    simp [v, ← mem_iff_boolIndicator]
  let f (D : Set A) : Model := ⟨child (apex i₀) ⟨v D,hd D⟩,trivial,hm D⟩
  refine ⟨f,?_,?_⟩
  case refine_2 =>
    intro S hs
    rw [← preimage_image_eq S Subtype.val_injective]
    apply IsClosed.preimage continuous_subtypeVal
    apply isOpen_compl_iff.mp
    have safe (w : MetricTree A) (s : TrialOf A) (j : Option ℕ) (z : Tip) :
        port w s j z ∈ (Subtype.val '' S)ᶜ := by
      rintro ⟨x,hx,e⟩
      obtain ⟨D,rfl⟩ := hs hx
      cases e
    apply Good.isOpen
    refine ⟨⟨?_,fun w s _ ↦ ⟨1,one_pos,Eventually.of_forall fun _ _ _ ↦ safe _ _ _ _⟩⟩,
      1,one_pos,fun _ _ _ _ _ _ ↦ safe _ _ _ _⟩
    intro w s j
    rw [eq_univ_of_forall (s := port w s j ⁻¹' (Subtype.val '' S)ᶜ) (safe w s j)]
    exact isOpen_univ
  intro D E h
  have hval := congrArg Subtype.val h
  simp only [f,MetricTree.child.injEq] at hval
  have he : v D = v E := congrArg Subtype.val hval.2
  exact (show D ∈ ({E} : Set (Set A)) from
    (mem_iff_boolIndicator _ _).mpr (by
      change v E D = true
      rw [← he]
      exact (mem_iff_boolIndicator _ _).mp rfl))

theorem size_nat : #(Space ℕ) = 𝔠 := by
  refine le_antisymm ((size_le (A := ℕ)).trans_eq two_power_aleph0) ?_
  obtain ⟨f,hf,_⟩ := many (A := ℕ)
  simpa only [mk_set,mk_nat,two_power_aleph0] using mk_le_of_injective hf

theorem size_uniform : #(Space SequentialBridge.I) ≤ 2 ^ 𝔠 := size_le

omit [Scale A] in
theorem notLindelof : ¬LindelofSpace Model := by
  intro h
  obtain ⟨f,hf,hc⟩ := many (A := A)
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s,hc _ hs,inter_eq_left.mpr hs⟩
  have hu := ((hc _ Subset.rfl).isLindelof.countable_of_isDiscrete hd).preimage hf
  rw [preimage_range] at hu
  let : Countable (Set A) := countable_univ_iff.mp hu
  have hm : #(Set A) ≤ ℵ₀ := mk_le_aleph0
  rw [mk_set] at hm
  exact (cantor #A).not_ge (hm.trans (aleph0_le_mk A))


open FanDecoration (marks closed_marks)

omit [Infinite A] [Scale A] in
private theorem fan_closed (w : MetricTree A) (t : TrialOf A) (s : Set Z) (hs : s ⊆ marks) :
    IsClosed (fan w t (some 0) '' s) := by
  have h : IsClosed (s \ {q}) := closed_marks _ (sdiff_subset.trans hs)
  obtain ⟨r,hr,hb⟩ := Metric.isOpen_iff.mp h.isOpen_compl q (by simp)
  have eq (u : MetricTree A) (v : TrialOf A) (j : Option ℕ) (z : Tip) :
      port u v j z ∈ fan w t (some 0) '' s ↔ w = u ∧ t = v ∧ some 0 = j ∧ z.val ∈ s := by
    constructor
    · rintro ⟨x,hx,e⟩
      by_cases he : x = q
      · rw [he,fan_q] at e
        change point w (t.u 0) = _ at e
        rw [point,dite_eq_left (t.bad 0)] at e
        cases e
      rw [fan,dite_eq_right he] at e
      cases e
      exact ⟨rfl,rfl,rfl,hx⟩
    rintro ⟨rfl,rfl,rfl,hz⟩
    exact ⟨z.val,hz,by simp [fan,z.property]⟩
  apply isOpen_compl_iff.mp
  apply Good.isOpen
  refine ⟨⟨?_,?_⟩,r,hr,?_⟩
  · intro u v j
    by_cases he : w = u ∧ t = v ∧ some 0 = j
    · obtain ⟨rfl,rfl,rfl⟩ := he
      convert (closed_marks s hs).isOpen_compl.preimage
        (continuous_subtypeVal (p := fun x : Z ↦ x ≠ q)) using 1
      ext z
      simp [eq]
    apply (show (port u v j ⁻¹' (fan w t (some 0) '' s)ᶜ) = univ → _ from
      fun e ↦ e.symm ▸ isOpen_univ)
    apply eq_univ_of_forall
    intro z hz
    exact he (by obtain ⟨a,b,c,_⟩ := (eq _ _ _ _).mp hz; exact ⟨a,b,c⟩)
  · intro u v _
    refine ⟨1,one_pos,?_⟩
    filter_upwards [eventually_gt_atTop 0] with n hn
    intro z _ hz
    exact hn.ne (Option.some.inj ((eq _ _ _ _).mp hz).2.2.1)
  intro u v j _ z hz hin
  exact hb hz ⟨((eq _ _ _ _).mp hin).2.2.2,z.property⟩

/-- Map the punctured fan into the first finite row at the distinguished apex. -/
def markedRow (z : Z) : Model := by
  refine ⟨fan (apex i₀) centreTrial (some 0) z,?_⟩
  unfold fan
  split
  · change good (point (apex i₀) (centreTrial.u 0))
    exact point_good (w := apex i₀) trivial (kept.2 _)
  exact ⟨trivial,kept⟩

/-- The first finite row of a test carries the marks of the additional fan. -/
def row : FanDecoration.Row ports₀ where
  f := markedRow
  cont := (continuous_fan _ _ _).subtype_mk _
  inj := by
    intro x y e
    have h := congrArg Subtype.val e
    change fan (apex i₀) centreTrial (some 0) x = fan (apex i₀) centreTrial (some 0) y at h
    have ht : target (apex i₀) centreTrial (some 0) =
        child (apex i₀) ⟨centreTrial.u 0,centreTrial.bad 0⟩ :=
      dite_eq_left (centreTrial.bad 0)
    by_cases hx : x = q <;> by_cases hy : y = q <;>
      simp only [fan, hx, ↓reduceDIte, ne_eq, hy, ht, reduceCtorEq, MetricTree.port.injEq,
        Subtype.mk.injEq, true_and] at h ⊢
    assumption
  avoid z hz := by
    by_cases he : z = q
    · exact Or.inl he
    obtain ⟨i,hi⟩ := hz
    have e := congrArg Subtype.val hi
    change apex i = fan (apex i₀) centreTrial (some 0) z at e
    rw [fan,dite_eq_right he] at e
    cases e
  closed s hs := by
    convert (fan_closed (apex i₀) centreTrial s hs).preimage
      (continuous_subtypeVal (p := good)) using 1
    ext w
    constructor
    · rintro ⟨z,hz,rfl⟩
      exact ⟨z,hz,rfl⟩
    · rintro ⟨z,hz,he⟩
      exact ⟨z,hz,Subtype.ext he⟩

end TopologyByExample.MetricBridge
