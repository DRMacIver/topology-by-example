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
test keeps its whole family of fans. The labels give a closed discrete family of first feet.
A dispersion set
must meet a large set of branches, which allows countable dispersion
for the countably indexed tree while ruling out a single dispersion point.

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

end TopologyByExample.SmallFanTree

namespace TopologyByExample.PrunedFan

/-- The index set controls the size of the small cube. Labels supply as
many independent copies of each test as the desired cardinality. -/
class Scale (A : Type) where
  /-- Indices used for the distinguished sequence of shifts. -/
  seq : ℕ ↪ A
  /-- Exponent in the size bound. -/
  exponent : Cardinal.{0}
  /-- The exponent dominates the index set. -/
  lower : #A ≤ exponent
  /-- The exponent is at most the continuum. -/
  upper : exponent ≤ 𝔠
  /-- Labels of the repeated tests. -/
  Label : Type
  /-- The number of labels attains the bound. -/
  card : #Label = 2 ^ exponent
  /-- Encode a label by a test token. -/
  code : Label ↪ Set (Set (Set ℝ))

instance : Scale I where
  seq := ⟨fun n ↦ (idx.1,n),fun _ _ h ↦ congrArg Prod.snd h⟩
  exponent := 𝔠
  lower := SmallFanTree.bound
  upper := le_rfl
  Label := Set ℝ
  card := by rw [mk_set,mk_real]
  code := ⟨fun s ↦ {{s}},fun _ _ h ↦ singleton_injective (singleton_injective h)⟩

instance : Scale ℕ where
  seq := Embedding.refl ℕ
  exponent := ℵ₀
  lower := mk_nat.le
  upper := aleph0_le_continuum
  Label := ℝ
  card := by rw [mk_real,two_power_aleph0]
  code := ⟨fun s ↦ {{{s}}},fun _ _ h ↦
    singleton_injective (singleton_injective (singleton_injective h))⟩

variable {A : Type} [FanTests.System A] [Infinite A] [Scale A]

local notation "U₀" => system A
local notation "i₀" => index (system A)
local notation "κ" => Scale.exponent (A := A)
local notation "encode" => Scale.code (A := A)

omit [FanTests.System A] [Infinite A] in
private theorem bound : #A ≤ 𝔠 := (Scale.lower (A := A)).trans Scale.upper

omit [FanTests.System A] [Infinite A] in
theorem below : BelowMeasurable A :=
  BelowMeasurable.two_continuum (bound.trans (cantor _).le)

omit [Infinite A] [Scale A] in
theorem tendsto_evalAt : Tendsto evalAt (U₀ : Filter A) (𝓝 origin) := by
  apply tendsto_pi_nhds.mpr
  intro D
  apply tendsto_nhds_of_eventually_eq
  rcases (U₀).mem_or_compl_mem D with h | h
  · filter_upwards [show D ∈ (U₀ : Filter A) from h] with i hi
    rw [(evalAt_true _ _).mpr hi, (origin_true _).mpr h]
  · filter_upwards [show Dᶜ ∈ (U₀ : Filter A) from h] with i hi
    have hi' : i ∉ D := hi
    simp only [evalAt, hi', decide_false, origin, Ultrafilter.compl_mem_iff_notMem.mp h]

/-- Retain only tests supported by the small cube. -/
def keep (t : (TestOf A)) : Prop :=
  t.x ∈ SmallBridgeCube.core U₀ ∧ (∀ n, (t.u n).val ∈ SmallBridgeCube.core U₀) ∧
    (t.token = ∅ ∨ ∃ s, t.token = encode s)

/-- The retained points, defined recursively from their parents. -/
def good : (TreeOf A) → Prop
  | apex _ => True
  | child w z => good w ∧ z.val ∈ SmallBridgeCube.core U₀
  | Tree.inner w t _ _ => good w ∧ keep t

/-- The smaller tree with its subspace topology. -/
abbrev Pruned (A : Type) [FanTests.System A] [Infinite A] [Scale A] :=
  {w : TreeOf A // good w}

local notation "Model" => Pruned A

theorem arm_good {w : (TreeOf A)} (hw : good w) {t : (TestOf A)} (ht : keep t) (n : ℕ) (z : Z) :
    good (arm w t n z) := by
  unfold arm
  split
  · exact ⟨hw,ht.2.1 n⟩
  exact ⟨hw,ht⟩

theorem point_good {w : (TreeOf A)} (hw : good w) {x : (Set A → Bool)}
    (hx : x ∈ SmallBridgeCube.core U₀) : good (point w x) := by
  unfold point
  split
  · exact ⟨hw,hx⟩
  split
  · trivial
  exact hw

theorem closed : IsClosed {w : (TreeOf A) | good w} := by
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

theorem emb : IsClosedEmbedding (Subtype.val : Model → (TreeOf A)) :=
  closed.isClosedEmbedding_subtypeVal

instance : SequentialSpace Model := PointExtension.sequential_closed emb
instance : T1Space Model := inferInstanceAs (T1Space ↥{w : (TreeOf A) | good w})
instance : PerfectlyNormalSpace Model := emb.isInducing.perfectlyNormalSpace
instance : ParacompactSpace Model := emb.paracompactSpace

/-- The same family of shared ports. -/
def ports : IndexedFrame U₀ Model where
  free := FanTests.System.free
  a i := ⟨apex i,trivial⟩
  inj _ _ h := injective_apex (congrArg Subtype.val h)
  closed s hs := by
    have hsub : Subtype.val '' s ⊆ range (apex (J := A)) := by
      rintro _ ⟨x,hx,rfl⟩
      obtain ⟨i,rfl⟩ := hs hx
      exact mem_range_self _
    rw [← preimage_image_eq s Subtype.val_injective]
    exact ((treeFrame A).closed _ hsub).preimage continuous_subtypeVal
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
      let t : (TestOf A) := ⟨x,hx',fun n ↦ ⟨u n,(hu n).2⟩,ht,∅⟩
      have htk : keep t := ⟨hx,fun n ↦ (hu n).1,Or.inl rfl⟩
      have ha (n : ℕ) (z : Z) : arm w.val t n z ∈ S := by
        refine ⟨arm_good w.property.1 htk n z,?_⟩
        unfold arm
        split <;> exact w.property.2
      have hpx : point w.val x ∈ S := by
        refine ⟨point_good w.property.1 hx,?_⟩
        rcases hk with rfl|⟨i,hi,rfl⟩|h
        · rw [point_origin]; exact w.property.2
        · rw [point_evalAt]; exact hi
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
    have hi := SmallBridgeCube.visit below origin evalAt origin_true evalAt_true
      tendsto_evalAt J hJ f hf
    have hw' : f origin = true := by
      unfold f
      rw [point_origin,he w]
      exact (V.mem_iff_boolIndicator _).mp hw
    refine mem_of_superset ((U₀).inter_mem hJ hi) ?_
    rintro i ⟨hj,h⟩
    have ha : apex i ∈ S := ⟨trivial,hj⟩
    refine ⟨ha,(V.mem_iff_boolIndicator _).mpr ?_⟩
    rw [← he,← hw',← show f (evalAt i) = f origin from h]
    simp only [point_evalAt, f]
  apply preconnectedSpace_iff_clopen.mpr
  intro V hv
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨i, ⟨_, hi⟩, ⟨_, hi'⟩⟩ := (U₀).nonempty_of_mem
    ((U₀).inter_mem (visit hv x hx) (visit hv.compl y hy))
  exact hi' hi

instance : PreconnectedSpace Model := by
  change PreconnectedSpace ↥{w : TreeOf A | good w}
  apply isPreconnected_iff_preconnectedSpace.mp
  simpa only [mem_univ,and_true] using connected (J := (univ : Set A)) univ_mem

/-- Shift one complementary pair at each stage. -/
def shifted : TestOf A where
  x := origin
  hx := Or.inl rfl
  u n := ⟨SmallBridgeCube.shift {Scale.seq (A := A) n} origin,
    ⟨{Scale.seq (A := A) n},by simp [SmallBridgeCube.shift]⟩⟩
  ht := SmallBridgeCube.shift_limit
    (singleton_injective.comp (Scale.seq (A := A)).injective) _

theorem keep_shifts : keep (shifted (A := A)) := by
  have hc := SmallBridgeCube.centre_mem (U := U₀) origin origin_true
  exact ⟨hc,fun n ↦ SmallBridgeCube.shift_mem {Scale.seq (A := A) n} hc,Or.inl rfl⟩

local notation "fanRow" => firstRow i₀ (shifted (A := A))
local notation "ports₀" => ports (A := A)

/-- A copy of the fan in the retained subtree for decorating it. -/
def row : FanDecoration.Row ports₀ where
  f z := ⟨(fanRow).f z,arm_good (w := apex i₀) trivial keep_shifts 0 z⟩
  cont := (fanRow).cont.subtype_mk _
  inj _ _ h := (fanRow).inj (congrArg Subtype.val h)
  avoid z h := by
    obtain ⟨i,hi⟩ := h
    exact (fanRow).avoid z ⟨i,congrArg Subtype.val hi⟩
  closed s hs := by
    convert ((fanRow).closed s hs).preimage (continuous_subtypeVal (p := good)) using 1
    ext w
    constructor
    · rintro ⟨z,hz,rfl⟩
      exact ⟨z,hz,rfl⟩
    · rintro ⟨z,hz,he⟩
      exact ⟨z,hz,Subtype.ext he⟩

/-- The retained feet converging to each vertex. -/
def step (w : Model) (n : ℕ) : Model := ⟨feet w.val shifted n,arm_good w.property keep_shifts n p⟩

theorem step_limit (w : Model) : Tendsto (step w) atTop (𝓝 w) := by
  apply tendsto_subtype_rng.mpr
  simpa only [show (shifted (A := A)).x = origin from rfl,point_origin] using!
    tendsto_feet w.val shifted

theorem meagre : IsMeagre (univ : Set Model) := by
  refine (isMeagre_iUnion (f := fun k ↦ {w : Model | (height w.val) ≤ k}) fun k ↦ ?_).mono
    (fun w _ ↦ mem_iUnion.mpr ⟨(height w.val), le_refl (height w.val)⟩)
  apply IsNowhereDense.isMeagre
  have hc : IsClosed {w : Model | (height w.val) ≤ k} :=
    (closed_height (J := A) k).preimage continuous_subtypeVal
  rw [hc.isNowhereDense_iff]
  let V := interior {w : Model | (height w.val) ≤ k}
  apply eq_empty_of_forall_notMem
  intro w hw
  have hl (m : ℕ) : ∃ z ∈ V, m ≤ (height z.val) := by
    induction m with
    | zero => exact ⟨w,hw,Nat.zero_le _⟩
    | succ m ih =>
      obtain ⟨x,hx,hh⟩ := ih
      obtain ⟨n,hn⟩ := ((step_limit x).eventually (isOpen_interior.eventually_mem hx)).exists
      refine ⟨step x n,hn,?_⟩
      change m + 1 ≤ height (feet x.val shifted n)
      rw [feet_eq]
      exact Nat.succ_le_succ hh
  obtain ⟨z,hz,he⟩ := hl (k+1)
  exact Nat.not_succ_le_self _ (he.trans (interior_subset hz))

theorem notFrechet : ¬FrechetUrysohnSpace Model := by
  intro hf
  let x := (ports₀).a i₀
  let a := step x
  let D := {z | ∃ n m, z = step (a n) m}
  have ha : x ∈ closure D := by
    apply isClosed_closure.mem_of_tendsto (step_limit x)
    exact Eventually.of_forall fun n ↦ mem_closure_of_tendsto (step_limit (a n))
      (Eventually.of_forall fun m ↦ ⟨n,m,rfl⟩)
  obtain ⟨y,hy,ht⟩ := mem_closure_iff_seq_limit.mp ha
  choose N M hnm using hy
  have h (w : (TreeOf A)) : ∃ b : ℕ, ∀ k ≥ b, (a (N k)).val ≠ w := by
    by_cases hw : w = apex i₀
    · exact ⟨0,fun k _ ↦ by simp [a,x,step,feet_eq,hw]⟩
    have hc := (tendsto_feet w shifted).isCompact_insert_range.isClosed
    rw [show (shifted (A := A)).x = origin from rfl,point_origin] at hc
    have hn : apex i₀ ∉ insert w (range (feet w shifted)) := by simp only [mem_insert_iff,
        Ne.symm hw, mem_range, feet_eq, reduceCtorEq, exists_const, or_self, not_false_eq_true]
    obtain ⟨b,hb⟩ := eventually_atTop.1
      ((tendsto_subtype_rng.mp ht).eventually (hc.isOpen_compl.eventually_mem hn))
    refine ⟨b,fun k hk he ↦ hb k hk (Or.inr ⟨M k,?_⟩)⟩
    rw [hnm]
    exact congrArg (fun z ↦ feet z shifted (M k)) he.symm
  choose b hb using h
  let g (w : (TreeOf A)) := ∑ k ∈ Finset.range (b w), M k
  have hn := (closed_short g).mem_of_tendsto (tendsto_subtype_rng.mp ht)
    (Eventually.of_forall fun k ↦ by
      refine ⟨(a (N k)).val,shifted,M k,?_,congrArg Subtype.val (hnm k)⟩
      exact Finset.single_le_sum (f := M) (fun _ _ ↦ Nat.zero_le _)
        (Finset.mem_range.mpr (lt_of_not_ge fun e ↦ hb _ k e rfl)))
  simp only [feet_eq, ne_eq, ports, mem_ofPred_eq, reduceCtorEq, and_false, exists_const,
      exists_false, x] at hn

omit [FanTests.System A] in
private theorem big : ℵ₀ ≤ κ := (aleph0_le_mk A).trans Scale.lower

omit [FanTests.System A] in
private theorem wide : 𝔠 ≤ 2 ^ κ := by
  rw [← two_power_aleph0]
  exact power_le_power_left two_ne_zero big

local notation "Λ" => Scale.Label A
private abbrev Tokens := {s : Set (Set (Set ℝ)) // s = ∅ ∨ ∃ r, s = encode r}
local notation "K₀" => Tokens (A := A)

omit [FanTests.System A] in
private theorem size_token : #K₀ ≤ 2 ^ κ := by
  let f : Option Λ → K₀
    | none => ⟨∅,Or.inl rfl⟩
    | some s => ⟨encode s,Or.inr ⟨s,rfl⟩⟩
  have hf : Surjective f := by
    rintro ⟨_,rfl|⟨s,rfl⟩⟩
    · exact ⟨none,rfl⟩
    · exact ⟨some s,rfl⟩
  have h := aleph0_le_continuum.trans (wide (A := A))
  refine (mk_le_of_surjective hf).trans ?_
  rw [mk_option,Scale.card,add_eq_left h (one_le_aleph0.trans h)]

private abbrev E := ↥(SmallBridgeCube.core U₀)
local notation "E₀" => E (A := A)
private abbrev T := {t : (TestOf A) // keep t}
local notation "T₀" => T (A := A)
private theorem size_E : #E₀ ≤ 2 ^ κ :=
  (SmallBridgeCube.size U₀).trans (power_le_power_left two_ne_zero Scale.lower)

private theorem size_test : #T₀ ≤ 2 ^ κ := by
  let f (t : T₀) : E₀ × (ℕ → E₀) × K₀ :=
    (⟨t.val.x,t.property.1⟩,fun n ↦ ⟨(t.val.u n).val,t.property.2.1 n⟩,
      ⟨t.val.token,t.property.2.2⟩)
  have hf : Injective f := by
    intro t u h
    have he := congrArg (fun z : E₀ × (ℕ → E₀) × K₀ ↦ z.1.val) h
    have hu : t.val.u = u.val.u :=
      funext fun n ↦ Subtype.ext (congrArg (fun z : E₀ × (ℕ → E₀) × K₀ ↦ (z.2.1 n).val) h)
    have hk := congrArg (fun z : E₀ × (ℕ → E₀) × K₀ ↦ z.2.2.val) h
    change t.val.x = u.val.x at he
    change t.val.token = u.val.token at hk
    apply Subtype.ext
    cases t with | mk t _ =>
      cases u with | mk u _ =>
        cases t; cases u
        simp only at he hu hk ⊢
        subst_vars
        rfl
  have h := aleph0_le_continuum.trans (wide (A := A))
  refine (mk_le_of_injective hf).trans ?_
  simp only [mk_prod,mk_arrow,mk_nat,lift_id]
  refine (mul_le_mul' size_E ?_).trans_eq (mul_eq_self h)
  refine (mul_le_mul' ?_ size_token).trans_eq (mul_eq_self h)
  refine (power_le_power_right size_E).trans ?_
  rw [← power_mul,mul_eq_left big big aleph0_pos.ne']

private abbrev C := {z : {x : (Set A → Bool) // Defect x} // z.val ∈ SmallBridgeCube.core U₀}
local notation "C₀" => C (A := A)
private abbrev L := C₀ ⊕ T₀ × ℕ × {z : Z // z ≠ q}
local notation "L₀" => L (A := A)

private def grow (w : Model) : L₀ → Model
  | .inl z => ⟨child w.val z.val,w.property,z.property⟩
  | .inr (t,n,z) => ⟨Tree.inner w.val t.val n z,w.property,t.property⟩

private def repeated (s : Λ) : TestOf A := { shifted with token := encode s }

private theorem kept (s : Λ) : keep (repeated s) :=
  ⟨keep_shifts.1,keep_shifts.2.1,Or.inr ⟨s,rfl⟩⟩

private def firstFoot (s : Λ) : Model := ⟨feet (apex i₀) (repeated s) 0,
  arm_good (w := apex i₀) trivial (kept s) 0 p⟩

private theorem firstFoot_injective : Injective (firstFoot (A := A)) := by
  intro s r e
  have he := congrArg Subtype.val e
  simp only [firstFoot,feet_eq,TreeOf.inner.injEq] at he
  exact (encode).injective (congrArg TestOf.token he.2.1)

theorem size : #Model = 2 ^ κ := by
  let g (a : A × List L₀) := a.2.foldl grow ((ports₀).a a.1)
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
      let b : L₀ := .inr (⟨t,hw.2⟩,n,z)
      refine ⟨(i,l ++ [b]),?_⟩
      rw [show g (i, l ++ [b]) = grow (g (i,l)) b by simp [g,List.foldl_append],he]
      rfl
  apply le_antisymm
  · have hc : #C₀ ≤ 2 ^ κ := by
      let f (z : C₀) : E₀ := ⟨z.val.val,z.property⟩
      exact (mk_le_of_injective (f := f) (fun _ _ e ↦ Subtype.ext
        (Subtype.ext (congrArg (fun a : E₀ ↦ a.val) e)))).trans size_E
    have hz : #Z = 𝔠 :=
      (mk_congr KnasterKuratowski.paramsHomeomorph.symm.toEquiv).trans FanCardinality.punctured
    have h := aleph0_le_continuum.trans (wide (A := A))
    refine (mk_le_of_surjective hg).trans ?_
    simp only [mk_prod,lift_id]
    refine (mul_le_mul' (bound.trans (wide (A := A)))
      ((mk_list_le_max _).trans (max_le h ?_))).trans_eq (mul_eq_self h)
    simp only [L,mk_sum,mk_prod,lift_id,mk_nat]
    refine (add_le_add hc ?_).trans_eq (add_eq_self h)
    refine (mul_le_mul' size_test ?_).trans_eq (mul_eq_self h)
    exact (mul_le_mul' h ((mk_subtype_le _).trans (hz.le.trans (wide (A := A))))).trans_eq
      (mul_eq_self h)
  · exact (Scale.card (A := A)).ge.trans (mk_le_of_injective firstFoot_injective)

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
    emb.isInducing.isPreconnected_image.mp (by
      rw [image_preimage_eq_inter_range,inter_eq_left.mpr
        (show S ⊆ range (Subtype.val : Model → TreeOf A) from fun z hz ↦ ⟨⟨z,ha hz⟩,rfl⟩)]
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

omit [Infinite A] [Scale A] in
/-- Any selection of first feet is closed. -/
theorem closed_feet (S : Set (TreeOf A))
    (hs : ∀ x ∈ S, ∃ w t, x = feet w t 0) : IsClosed S := by
  apply isOpen_compl_iff.mp
  rw [Tree.isOpen_iff]
  constructor
  · intro w t n
    rw [preimage_compl]
    apply isOpen_compl_iff.mpr
    apply Set.Subsingleton.isClosed
    apply (show ({p} : Set Z).Subsingleton from subsingleton_singleton).anti
    intro z hz
    obtain ⟨v,u,h⟩ := hs _ hz
    by_cases he : z = q
    · rw [he,arm_q,feet_eq] at h
      cases h
    rw [arm_inner _ _ _ ⟨z,he⟩,feet_eq] at h
    exact congrArg Subtype.val (TreeOf.inner.inj h).2.2.2
  intro w t _
  filter_upwards [eventually_gt_atTop 0] with n hn
  intro h
  obtain ⟨v,u,he⟩ := hs _ h
  rw [feet_eq,feet_eq] at he
  exact hn.ne (TreeOf.inner.inj he).2.2.1.symm

/-- Repeating the first fan gives a closed discrete set of full size. -/
theorem notLindelof : ¬LindelofSpace Model := by
  intro h
  let f := firstFoot (A := A)
  have hf := firstFoot_injective (A := A)
  have hc (S : Set Model) (hs : S ⊆ range f) : IsClosed S := by
    rw [← preimage_image_eq S Subtype.val_injective]
    apply IsClosed.preimage continuous_subtypeVal
    apply closed_feet
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨s,rfl⟩ := hs hx
    exact ⟨_,repeated s,rfl⟩
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s,hc _ hs,inter_eq_left.mpr hs⟩
  have hu := ((hc _ Subset.rfl).isLindelof.countable_of_isDiscrete hd).preimage hf
  rw [preimage_range] at hu
  let : Countable Λ := countable_univ_iff.mp hu
  exact (not_le_of_gt aleph0_lt_continuum) ((wide (A := A)).trans
    ((Scale.card (A := A)).ge.trans mk_le_aleph0))

end TopologyByExample.PrunedFan

namespace TopologyByExample.SmallFanTree
open PrunedFan

/-- The uniform pruned tree. -/
abbrev Small := Pruned I

/-- Uniform apexes of the pruned tree. -/
abbrev frame := ports (A := I)

/-- The marked fan retained at the distinguished apex. -/
abbrev row := PrunedFan.row (A := I)

theorem meagre : IsMeagre (univ : Set Small) := PrunedFan.meagre
theorem notFrechet : ¬FrechetUrysohnSpace Small := PrunedFan.notFrechet
theorem size : #Small = 2 ^ 𝔠 := PrunedFan.size
theorem notLindelof : ¬LindelofSpace Small := PrunedFan.notLindelof

theorem noCountable : ¬HasCountableDispersionSet Small := by
  rintro ⟨D,hc,ht⟩
  exact notMem_ultra_of_countable ((hc.image Subtype.val).image root) (roots_large ht)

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
    simp only [step, frame, ports, feet_eq, ne_eq, reduceCtorEq] at heq

theorem plainProfile : ¬HasCountableDispersionSet (Plain B) ∧
    ¬FrechetUrysohnSpace (Plain B) ∧ ¬SequentiallyDiscreteSpace (Plain B) :=
  obstructions (PortBouquet.embedding B (port frame) (Classical.arbitrary B))

theorem extraProfile : ¬HasCountableDispersionSet (Extra B) ∧
    ¬FrechetUrysohnSpace (Extra B) ∧ ¬SequentiallyDiscreteSpace (Extra B) :=
  obstructions ((PortBouquet.embedding B (port (FanDecoration.frame row))
    (Classical.arbitrary B)).comp (FanDecoration.leftClosed row).isEmbedding)

end TopologyByExample.SmallFanTree

namespace TopologyByExample.CountableFanTree
open PrunedFan PortBouquet

/-- Prune the tree over the natural numbers to continuum size. -/
abbrev Tree := Pruned ℕ

/-- Its countable set of ports. -/
abbrev frame := ports (A := ℕ)

/-- The fan used for the decoration. -/
abbrev row := PrunedFan.row (A := ℕ)

theorem size : #Tree = 𝔠 := (PrunedFan.size (A := ℕ)).trans two_power_aleph0
theorem meagre : IsMeagre (univ : Set Tree) := PrunedFan.meagre
theorem notFrechet : ¬FrechetUrysohnSpace Tree := PrunedFan.notFrechet
theorem notLindelof : ¬LindelofSpace Tree := PrunedFan.notLindelof
theorem noPoint : ¬HasDispersionPoint Tree :=
  PrunedFan.noPoint (f := id) IsEmbedding.id

theorem disperse : HasCountableDispersionSet Tree := by
  refine ⟨range frame.a,countable_range _,?_⟩
  intro C hs hc
  by_contra hn
  obtain ⟨i,hi⟩ := (system ℕ).nonempty_of_mem (frame.large hc hn)
  exact hs hi (mem_range_self _)

theorem extra_size : #(FanDecoration.Space row) = 𝔠 := FanDecoration.size row size

variable (B : Type*) [TopologicalSpace B]

/-- Bouquet with countably many shared apexes. -/
abbrev Plain := Over frame B

/-- Bouquet with countably many shared apexes and an added fan. -/
abbrev Extra := Over (FanDecoration.frame row) B

variable [Nonempty B]

theorem obstructions {X : Type*} [TopologicalSpace X] {f : Tree → X}
    (he : IsEmbedding f) : ¬HasDispersionPoint X ∧
      ¬FrechetUrysohnSpace X ∧ ¬SequentiallyDiscreteSpace X := by
  refine ⟨PrunedFan.noPoint he,fun _ ↦ notFrechet he.isInducing.frechetUrysohnSpace,?_⟩
  intro h
  have ht := step_limit (frame.a 0)
  obtain ⟨n,hn⟩ := (h.eventually_eq_of_tendsto _ _ ((he.continuous.tendsto _).comp ht)).exists
  have heq := congrArg Subtype.val (he.injective hn)
  simp only [step, frame, ports, feet_eq, ne_eq, reduceCtorEq] at heq

theorem plainProfile : ¬HasDispersionPoint (Plain B) ∧
    ¬FrechetUrysohnSpace (Plain B) ∧ ¬SequentiallyDiscreteSpace (Plain B) :=
  obstructions (PortBouquet.embedding B (port frame) (Classical.arbitrary B))

theorem extraProfile : ¬HasDispersionPoint (Extra B) ∧
    ¬FrechetUrysohnSpace (Extra B) ∧ ¬SequentiallyDiscreteSpace (Extra B) :=
  obstructions ((PortBouquet.embedding B (port (FanDecoration.frame row))
    (Classical.arbitrary B)).comp (FanDecoration.leftClosed row).isEmbedding)

theorem plainNotLindelof : ¬LindelofSpace (Plain B) := by
  intro h
  exact notLindelof (LindelofSpace.of_continuous_surjective
    (continuous_project B (port frame))
    (fun y ↦ ⟨_,project_copy B (port frame) (Classical.arbitrary B) y⟩))

theorem extraNotLindelof : ¬LindelofSpace (Extra B) := by
  intro h
  let p := port (FanDecoration.frame row)
  apply notLindelof
  apply LindelofSpace.of_continuous_surjective
    ((FanDecoration.continuous_fold row).comp (continuous_project B p))
  intro y
  refine ⟨copy B p (Classical.arbitrary B) (ApexWedge.left y),?_⟩
  rw [Function.comp_apply,project_copy]
  rfl

end TopologyByExample.CountableFanTree
