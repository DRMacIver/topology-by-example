/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Binary trees with countably many exceptional splits

A Boolean matrix indexed by branches and nodes of the binary tree determines
a compact topology when its off-branch values depend locally on finitely many
on-branch coordinates. This is the branch description of the spaces from
Dow's *Set-Theoretic update on Topology*, §4.

To obtain complete normality, we use a common countable subtree for two sets
of branches. When every split outside the subtree preserves accumulation of
the selected traces, the coordinate projection to the subtree preserves
separation. A recursion on countable ordinals supplies such matrices.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Function TopologicalSpace Topology Cardinal

namespace TopologyByExample.BinarySplitting

/-- A maximal branch of the binary tree. -/
structure Branch where
  /-- The choices along the branch. -/
  bit : OmegaOne → Bool

/-- A node records the choices strictly below its height. -/
abbrev Node := Σ i : OmegaOne, Iio i → Bool

/-- The node of height `i` on a given branch. -/
def path (x : Branch) (i : OmegaOne) : Node := ⟨i, fun j ↦ x.bit j.val⟩

/-- A Boolean matrix locally determined by the coordinates on each branch. -/
structure Chart where
  /-- The row assigned to each branch. -/
  read : Branch → Node → Bool
  /-- A node on the branch reads its next bit. -/
  along : ∀ x i, read x (path x i) = x.bit i
  /-- Every coordinate is determined locally by finitely many on-path tests. -/
  localRead : ∀ x t, ∃ F : Finset OmegaOne, ∀ y,
    (∀ i ∈ F, read y (path x i) = x.bit i) → read y t = read x t

namespace Chart

variable (V : Chart)

private theorem decode (u : Node → Bool) :
    ∃ x : Branch, ∀ i, u (path x i) = x.bit i := by
  let step (i : OmegaOne) (f : ∀ j : OmegaOne, j < i → Bool) :=
    u ⟨i, fun j ↦ f j.val j.property⟩
  refine ⟨⟨wellFounded_lt.fix step⟩, fun i ↦ ?_⟩
  exact (wellFounded_lt.fix_eq step i).symm

/-- Branches are distinguished by their first disagreement. -/
theorem injective : Injective V.read := by
  rintro ⟨x⟩ ⟨y⟩ he
  suffices x = y by rw [this]
  funext i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have hp : path ⟨x⟩ i = path ⟨y⟩ i := by
      unfold path
      exact congrArg (Sigma.mk i) (funext fun j ↦ ih j.val j.property)
    exact (V.along ⟨x⟩ i).symm.trans (by rw [he, hp, V.along])

private theorem open_tests {X : Type} [TopologicalSpace X] (f : OmegaOne → X → Bool)
    (hf : ∀ i, Continuous (f i)) (F : Finset OmegaOne) (x : Branch) :
    IsOpen {y | ∀ i ∈ F, f i y = x.bit i} := by
  have he : {y | ∀ i ∈ F, f i y = x.bit i} = ⋂ i ∈ F, f i ⁻¹' {x.bit i} := by
    ext y
    simp
  rw [he]
  exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (hf i)

/-- A limit of rows decodes to a branch. Local determination forces agreement
off the branch as well. -/
theorem isClosed_range : IsClosed (range V.read) := by
  apply isClosed_of_closure_subset
  intro u hu
  obtain ⟨x, hx⟩ := decode u
  refine ⟨x, funext fun t ↦ ?_⟩
  obtain ⟨F, hF⟩ := V.localRead x t
  have ho := open_tests (fun i (w : Node → Bool) ↦ w (path x i))
    (fun _ ↦ continuous_apply _) F x
  have ht : IsOpen {w : Node → Bool | w t = u t} :=
    (isOpen_discrete {u t}).preimage ((continuous_apply t) : Continuous (fun w : Node → Bool ↦ w t))
  obtain ⟨_, ⟨hwF, hwt⟩, y, rfl⟩ :=
    mem_closure_iff.mp hu _ (ho.inter ht) ⟨fun i _ ↦ hx i, rfl⟩
  exact (hF y hwF).symm.trans hwt

/-- The topology read by the matrix. -/
abbrev topology : TopologicalSpace Branch := induced V.read inferInstance

/-- The matrix gives a closed embedding. -/
theorem embedding : letI := V.topology
    IsEmbedding V.read :=
  by
    let _ := V.topology
    exact ⟨⟨rfl⟩, V.injective⟩

/-- The induced space is compact. -/
theorem compact : letI := V.topology
    CompactSpace Branch := by
  let _ := V.topology
  constructor
  rw [V.embedding.isCompact_iff, image_univ]
  exact V.isClosed_range.isCompact

/-- The trace of a finite test on the path of `x`. -/
def trace (C : Set Branch) (x : Branch) (F : Finset OmegaOne) : Set Branch :=
  {y ∈ C | ∀ i ∈ F, V.read y (path x i) = x.bit i}

/-- At any node off `K`, if every predecessor test is met infinitely often,
then either prescribed choice of the next bit still gives infinitely many hits. -/
def Splits (C : Set Branch) (K : Set Node) : Prop :=
  ∀ (x : Branch) (i : OmegaOne), path x i ∉ K →
    (∀ F : Finset OmegaOne, (∀ j ∈ F, j < i) → (V.trace C x F).Infinite) →
    ∀ F : Finset OmegaOne, (∀ j ∈ F, j < i) → ∀ e : Bool,
      {y ∈ V.trace C x F | V.read y (path x i) = e}.Infinite

/-- Accumulation for just the tests on `K`. -/
def Accumulates (C : Set Branch) (K : Set Node) (x : Branch) : Prop :=
  ∀ F : Finset OmegaOne, (∀ i ∈ F, path x i ∈ K) → (V.trace C x F).Infinite

/-- The countable part of a family retained by a projection. -/
structure Captures (A C : Set Branch) (K : Set Node) : Prop where
  /-- The selected part is countable. -/
  small : C.Countable
  /-- The selected points belong to the family. -/
  subset : C ⊆ A
  /-- All further splits preserve accumulation of the selected part. -/
  splits : V.Splits C K
  /-- The other branches of the family pass every finite test on the subtree. -/
  hits : ∀ x ∈ A, x ∉ C → V.Accumulates C K x

/-- Simultaneous countable reflection for any pair of branch families. -/
def Reflection : Prop :=
  ∀ A B : Set Branch, ∃ (C E : Set Branch) (K : Set Node),
    K.Countable ∧ (∀ x i j, path x i ∈ K → j < i → path x j ∈ K) ∧
    V.Captures A C K ∧ V.Captures B E K ∧
    ∀ x ∈ C, ∀ y ∈ E, (∀ t ∈ K, V.read x t = V.read y t) → x = y

private theorem lift_hits {C : Set Branch} {K : Set Node} {x : Branch}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hs : V.Splits C K) (hx : V.Accumulates C K x) (F : Finset OmegaOne) :
    (V.trace C x F).Infinite := by
  have step (i : OmegaOne) : ∀ G : Finset OmegaOne, (∀ j ∈ G, j < i) →
      (V.trace C x (insert i G)).Infinite := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      intro G hG
      by_cases hi : path x i ∈ K
      · apply hx
        intro j hj
        rcases Finset.mem_insert.mp hj with rfl | hj
        · exact hi
        · exact hdown x i j hi (hG j hj)
      have hpre (H : Finset OmegaOne) (hH : ∀ j ∈ H, j < i) :
          (V.trace C x H).Infinite := by
        induction H using Finset.induction_on_max with
        | empty => exact hx ∅ (by simp)
        | insert j S hS _ => exact ih j (hH j (by simp)) S hS
      apply (hs x i hi hpre G hG (x.bit i)).mono
      rintro y ⟨⟨hy, hyG⟩, hyi⟩
      refine ⟨hy, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact hyi
      · exact hyG j hj
  induction F using Finset.induction_on_max with
  | empty => exact hx ∅ (by simp)
  | insert i G hG _ => exact step i G hG

section

variable {τ : TopologicalSpace Branch} (hv : IsEmbedding V.read)
include hv

private theorem closure_of_hits {C : Set Branch} {K : Set Node} {x : Branch}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hs : V.Splits C K) (hx : V.Accumulates C K x) : x ∈ closure C := by
  rw [hv.closure_eq_preimage_closure_image, mem_preimage, mem_closure_iff]
  intro U ho hu
  obtain ⟨S, W, hW, hsU⟩ := isOpen_pi_iff.mp ho (V.read x) hu
  choose F hF using V.localRead x
  obtain ⟨y, hy, hyF⟩ := (V.lift_hits hdown hs hx (S.biUnion F)).nonempty
  refine ⟨V.read y, hsU ?_, mem_image_of_mem _ hy⟩
  intro t ht
  rw [hF t y (fun i hi ↦ hyF i (Finset.mem_biUnion.mpr ⟨t, ht, hi⟩))]
  exact (hW t ht).2

private theorem dense_part {A C : Set Branch} {K : Set Node}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hc : V.Captures A C K) : A ⊆ closure C := by
  intro x hx
  by_cases h : x ∈ C
  · exact subset_closure h
  exact V.closure_of_hits hv hdown hc.splits (hc.hits x hx h)

/-- Reflection gives hereditary separability. -/
theorem hereditarilySeparable (hr : V.Reflection) : HereditarilySeparableSpace Branch where
  out A := by
    obtain ⟨C, _, _, _, hdown, hc, _⟩ := hr A ∅
    refine ⟨Subtype.val ⁻¹' C, hc.small.preimage Subtype.val_injective, fun x ↦ ?_⟩
    rw [closure_subtype, image_preimage_eq_of_subset (by simpa using hc.subset)]
    exact V.dense_part hv hdown hc x.property

omit hv in
/-- The coordinates retained in the projection to a subtree. -/
def project (K : Set Node) (x : Branch) (t : K) : Bool :=
  V.read x t.val

private theorem continuous_project (K : Set Node) : Continuous (V.project K) :=
  continuous_pi fun t ↦ (continuous_apply t.val).comp hv.continuous

private theorem project_closure {C : Set Branch} {K : Set Node} {x : Branch}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hs : V.Splits C K) (hx : V.project K x ∈ closure (V.project K '' C)) :
    x ∈ closure C ∨ V.project K x ∈ V.project K '' C := by
  classical
  by_cases hm : V.project K x ∈ V.project K '' C
  · exact Or.inr hm
  left
  apply V.closure_of_hits hv hdown hs
  intro F hF hfin
  let f (i : OmegaOne) (z : K → Bool) :=
    if h : path x i ∈ K then z ⟨path x i, h⟩ else false
  have hf (i : OmegaOne) : Continuous (f i) := by
    unfold f
    by_cases h : path x i ∈ K
    · simp only [dite_eq_left h]
      exact continuous_apply _
    · simp only [dite_eq_right h]
      exact continuous_const
  have hxF : ∀ i ∈ F, f i (V.project K x) = x.bit i := by
    intro i hi
    simpa only [f, dite_eq_left (hF i hi), project] using V.along x i
  have hn : V.project K x ∉ V.project K '' (V.trace C x F) :=
    fun h ↦ hm (image_mono (show V.trace C x F ⊆ C from fun _ hy ↦ hy.1) h)
  obtain ⟨_, ⟨hyF, hyn⟩, y, hy, rfl⟩ := mem_closure_iff.mp hx _
    ((open_tests f hf F x).inter (hfin.image (V.project K)).isClosed.isOpen_compl) ⟨hxF, hn⟩
  apply hyn
  refine mem_image_of_mem _ ⟨hy, fun i hi ↦ ?_⟩
  simpa only [f, dite_eq_left (hF i hi), project] using hyF i hi

private theorem project_separated {A B C E : Set Branch} {K : Set Node}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hc : V.Captures A C K) (he : V.Captures B E K)
    (hd : ∀ x ∈ C, ∀ y ∈ E, (∀ t ∈ K, V.read x t = V.read y t) → x = y)
    (hab : Disjoint (closure A) B) (hba : Disjoint A (closure B)) :
    Disjoint (closure (V.project K '' A)) (V.project K '' B) := by
  have hp := V.continuous_project hv K
  rw [disjoint_left]
  rintro _ ha ⟨b, hb, rfl⟩
  have ha' : V.project K b ∈ closure (V.project K '' C) :=
    closure_minimal ((image_mono (V.dense_part hv hdown hc)).trans
      (image_closure_subset_closure_image hp)) isClosed_closure ha
  rcases V.project_closure hv hdown hc.splits ha' with h | ⟨c, hcC, heq⟩
  · exact disjoint_left.mp hab (closure_mono hc.subset h) hb
  have hb' : V.project K c ∈ closure (V.project K '' E) := by
    rw [heq]
    exact image_closure_subset_closure_image hp
      (mem_image_of_mem _ (V.dense_part hv hdown he hb))
  apply disjoint_left.mp hba (hc.subset hcC)
  rcases V.project_closure hv hdown he.splits hb' with h | ⟨e, heE, heq'⟩
  · exact closure_mono he.subset h
  have hce := hd c hcC e heE (fun t ht ↦ congrFun heq'.symm ⟨t, ht⟩)
  rw [hce]
  exact subset_closure (he.subset heE)

/-- Reflection gives complete normality by a metric projection preserving
the separation of the two original sets. -/
theorem completelyNormal (hr : V.Reflection) : CompletelyNormalSpace Branch where
  completely_normal {A B} hab hba := by
    obtain ⟨C, E, K, hk, hdown, hc, he, hd⟩ := hr A B
    have h₁ := V.project_separated hv hdown hc he hd hab hba
    have h₂ := (V.project_separated hv hdown he hc
      (fun x hx y hy h ↦ (hd y hy x hx (fun t ht ↦ (h t ht).symm)).symm)
      hba.symm hab.symm).symm
    have : Countable K := hk.to_subtype
    let _ : MetrizableSpace (K → Bool) :=
      TopologicalSpace.metrizableSpace_of_t3_secondCountable (K → Bool)
    obtain ⟨U, W, hu, hw, ha, hb, hd'⟩ := separatedNhds_iff_disjoint.mpr
      (CompletelyNormalSpace.completely_normal h₁ h₂)
    have hp := V.continuous_project hv K
    apply separatedNhds_iff_disjoint.mp
    exact ⟨V.project K ⁻¹' U, V.project K ⁻¹' W, hu.preimage hp, hw.preimage hp,
      fun _ h ↦ ha (mem_image_of_mem _ h), fun _ h ↦ hb (mem_image_of_mem _ h),
      hd'.preimage _⟩

private theorem eventually_in_trace {f : ℕ → Branch} {x : Branch}
    (ht : Tendsto f atTop (𝓝 x)) (F : Finset OmegaOne) :
    ∀ᶠ n in atTop, f n ∈ V.trace (range f) x F := by
  have ho := open_tests (fun i y ↦ V.read y (path x i))
    (fun _ ↦ (continuous_apply _).comp hv.continuous) F x
  filter_upwards [ht (ho.mem_nhds (fun i _ ↦ V.along x i))] with n hn
  exact ⟨mem_range_self _, hn⟩

/-- No injective sequence converges. Even an infinite subfamily selected
from its range would have to split at some later node on the limit path. -/
theorem noConvergentSequence (hr : V.Reflection) :
    ¬ HasNontrivialConvergentSequence Branch := by
  rintro ⟨f, x, hf, ht⟩
  obtain ⟨C, _, K, hk, _, hc, _⟩ := hr (range f) ∅
  have hcinf : C.Infinite := by
    by_cases h : range f ⊆ C
    · exact (infinite_range_of_injective hf).mono h
    obtain ⟨y, hy, hyc⟩ := not_subset.mp h
    exact (hc.hits y hy hyc ∅ (by simp)).mono (show V.trace C y ∅ ⊆ C from fun _ h ↦ h.1)
  obtain ⟨i, hi⟩ : ∃ i, path x i ∉ K := by
    by_contra! hall
    have hc' := (hk.image Sigma.fst).mono
      (show (univ : Set OmegaOne) ⊆ Sigma.fst '' K from
        fun i _ ↦ ⟨path x i, hall i, rfl⟩)
    exact not_countable (countable_univ_iff.mp hc')
  have hit (F : Finset OmegaOne) : (V.trace C x F).Infinite := by
    obtain ⟨n, hn⟩ := eventually_atTop.mp (V.eventually_in_trace hv ht F)
    apply (hcinf.sdiff ((finite_Iio n).image f)).mono
    rintro y ⟨hy, hyn⟩
    obtain ⟨m, rfl⟩ := hc.subset hy
    exact ⟨hy, (hn m (le_of_not_gt fun h ↦ hyn ⟨m, h, rfl⟩)).2⟩
  have ho := hc.splits x i hi (fun F _ ↦ hit F) ∅ (by simp) (!x.bit i)
  obtain ⟨n, hn⟩ := eventually_atTop.mp (V.eventually_in_trace hv ht {i})
  apply ho
  apply ((finite_Iio n).image f).subset
  rintro y ⟨⟨hy, _⟩, hyi⟩
  obtain ⟨m, rfl⟩ := hc.subset hy
  refine ⟨m, ?_, rfl⟩
  by_contra h
  have heq := (hn m (le_of_not_gt h)).2 i (by simp)
  simp [heq] at hyi

/-- Reflection precludes sequential compactness. -/
theorem not_seqCompact (hr : V.Reflection) : ¬ SeqCompactSpace Branch := by
  intro h
  let e := Infinite.natEmbedding OmegaOne
  let f (n : ℕ) : Branch := ⟨fun i ↦ decide (e n = i)⟩
  have hf : Injective f := by
    intro n m hnm
    have he := congrArg (fun y : Branch ↦ y.bit (e n)) hnm
    simp [f] at he
    exact he.symm
  obtain ⟨x, u, hu, ht⟩ := SeqCompactSpace.tendsto_subseq f
  exact V.noConvergentSequence hv hr ⟨f ∘ u, x, hf.comp hu.injective, ht⟩

end

end Chart

/-- The branch bound for any such construction. -/
theorem card_branch : #Branch = 2 ^ ℵ₁ := by
  let e : Branch ≃ (OmegaOne → Bool) :=
    ⟨Branch.bit, Branch.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have h : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  rw [Cardinal.mk_congr e, Cardinal.mk_arrow, h, Cardinal.mk_bool, lift_id, lift_id]

end TopologyByExample.BinarySplitting
