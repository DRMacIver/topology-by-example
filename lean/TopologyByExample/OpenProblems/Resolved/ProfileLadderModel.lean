/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Small
import all TopologyByExample.OpenProblems.Resolved.ProfileLabelGraph
import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.GraphSeparation
import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Tactic

/-!
# First-countable completely normal Eberlein compacta from ladders

At each branching in the compact trees, replace a single point at infinity by a Cantor
remainder, and do the same at the last compactification. The selections for sets of tips
extend their labels one bit at a time. The new separating family of clopens is a countable
union of point-finite families.

The tree and ladder arguments adapt Deklan Webster's `LadderCones.Tree` and
`LadderCones.Answer`, written by Codex (OpenAI's AI model) and Claude Opus 5.6
(Anthropic's AI model) respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace OnePoint
open Cardinal hiding univ
namespace TopologyByExample.LadderCones
open GruenhageKoszmider (Layer)
open CompactHausdorff OpenProblems.CompactProfiles

noncomputable section

structure CodesFor (A : Type) where
  val : A → Bits
  thin : ∀ F : Set Bits, IsClosed F → IsNowhereDense F → (val ⁻¹' F).Countable

namespace CodesFor

variable {A : Type}

theorem of_ch (h : continuum.{0} = aleph 1) (ha : #A ≤ 𝔠) : Nonempty (CodesFor A) := by
  have : PerfectSpace Bits := perfectSpace_pi_of_infinite
  obtain ⟨L, hL⟩ := LuzinCH.exists_isLuzinSet (X := Bits) h
  obtain ⟨e⟩ := ha.trans (hL.cardinalityContinuum_of_ch h).ge
  refine ⟨Subtype.val ∘ e, fun F _ hf ↦ ?_⟩
  have hpre := (hL.countable_inter F hf.isMeagre).preimage
    (Subtype.val_injective.comp e.injective)
  exact hpre.mono fun a ha ↦ show (e a).val ∈ L ∩ F from ⟨(e a).property, ha⟩

def flip (s : Finset ℕ) : Bits ≃ₜ Bits where
  toFun x n := if n ∈ s then !(x n) else x n
  invFun x n := if n ∈ s then !(x n) else x n
  left_inv x := by ext n; by_cases h : n ∈ s <;> simp [h]
  right_inv x := by ext n; by_cases h : n ∈ s <;> simp [h]
  continuous_toFun := by
    refine continuous_pi fun n ↦ ?_
    by_cases h : n ∈ s
    · simpa only [h, ↓reduceIte, Function.comp_def] using
        (continuous_of_discreteTopology (f := Bool.not)).comp
          (continuous_apply n (A := fun _ ↦ Bool))
    · simpa only [h, ↓reduceIte] using continuous_apply n (A := fun _ ↦ Bool)
  continuous_invFun := by
    refine continuous_pi fun n ↦ ?_
    by_cases h : n ∈ s
    · simpa only [h, ↓reduceIte, Function.comp_def] using
        (continuous_of_discreteTopology (f := Bool.not)).comp
          (continuous_apply n (A := fun _ ↦ Bool))
    · simpa only [h, ↓reduceIte] using continuous_apply n (A := fun _ ↦ Bool)

def edit (q : CodesFor A) (r : A → ℕ) (p : A → Bits) : CodesFor A where
  val a n := if n < r a then p a n else q.val a n
  thin F hc hf := by
    have hthin : ∀ s, (q.val ⁻¹' (flip s ⁻¹' F)).Countable := by
      intro s
      refine q.thin _ (hc.preimage (flip s).continuous) ?_
      rw [IsNowhereDense, (hc.preimage (flip s).continuous).closure_eq,
        ← (flip s).preimage_interior]
      rw [IsNowhereDense, hc.closure_eq] at hf
      rw [hf, preimage_empty]
    refine (countable_iUnion hthin).mono fun a ha ↦ mem_iUnion.2
      ⟨(Finset.range (r a)).filter (fun n ↦ p a n ≠ q.val a n), ?_⟩
    have he : flip ((Finset.range (r a)).filter (fun n ↦ p a n ≠ q.val a n)) (q.val a) =
        fun n ↦ if n < r a then p a n else q.val a n := by
      ext n
      by_cases h : n < r a
      · cases h₁ : p a n <;> cases h₂ : q.val a n <;> simp [flip, h, h₁, h₂]
      · simp [flip, h]
    exact show flip _ (q.val a) ∈ F from he.symm ▸ ha

def paint (q : CodesFor A) (B : Type) [TopologicalSpace B] [CompactSpace B] :
    Paint (Σ _ : A, B) where
  val x := q.val x.1
  cont := continuous_sigma_iff.2 fun a ↦ continuous_const (y := q.val a)
  thin F hc hf := by
    have he : (fun x : Σ _ : A, B ↦ q.val x.1) ⁻¹' F =
        ⋃ a ∈ q.val ⁻¹' F, range (Sigma.mk (β := fun _ : A ↦ B) a) := by
      refine Subset.antisymm ?_ ?_
      · rintro ⟨a, b⟩ h
        exact mem_iUnion₂.2 ⟨a, h, b, rfl⟩
      · intro x hx
        obtain ⟨a, h, b, rfl⟩ := mem_iUnion₂.1 hx
        exact h
    rw [he]
    exact isSigmaCompact_biUnion (q.thin _ hc hf)
      fun _ _ ↦ (isCompact_range continuous_sigmaMk).isSigmaCompact

end CodesFor

structure Tree (A : Type) (n : ℕ) where
  L : Layer (List A × ℕ)
  first : FirstCountableTopology L.Pt
  root : L.cone ([], 0) = univ
  inhabited : ∀ w : List A, w.length ≤ n → (L.cone (w, 0)).Nonempty
  nested : ∀ w t, L.cone (w ++ t, 0) ⊆ L.cone (w, 0)
  finite : ∀ x k, {w | x ∈ L.cone (w, k)}.Finite

namespace Tree

variable {A : Type} {n : ℕ} (q : CodesFor A) (T : Tree A n)

attribute [local instance] Tree.first

local instance {B : Type} [TopologicalSpace B] [CompactSpace B] :
    WeaklyLocallyCompactSpace (Σ _ : A, B) where
  exists_compact_mem_nhds
    | ⟨a, x⟩ =>
      ⟨range (Sigma.mk (β := fun _ : A ↦ B) a), isCompact_range continuous_sigmaMk,
        IsOpenEmbedding.sigmaMk.isOpen_range.mem_nhds (mem_range_self x)⟩

def branch (a : A) (x : T.L.Pt) : (q.paint T.L.Pt).graph :=
  (q.paint T.L.Pt).old ⟨a, x⟩

theorem branch_open (a : A) : IsOpenEmbedding (branch q T a) :=
  (q.paint T.L.Pt).old_embedding.comp .sigmaMk

def nextCone : List A → ℕ → Set (q.paint T.L.Pt).graph
  | [], 0 => univ
  | [], k + 1 => {z | z.val.2 k = true}
  | a :: w, k => branch q T a '' T.L.cone (w, k)

theorem branch_mem (a : A) (x : T.L.Pt) (w : List A) (k : ℕ) :
    branch q T a x ∈ nextCone q T (a :: w) k ↔ x ∈ T.L.cone (w, k) :=
  (branch_open q T a).injective.mem_set_image

theorem branch_eq {a b : A} {x : T.L.Pt} {w : List A} {k : ℕ}
    (h : branch q T a x ∈ nextCone q T (b :: w) k) : a = b := by
  obtain ⟨y, -, hy⟩ := h
  exact congrArg Sigma.fst ((q.paint T.L.Pt).old_embedding.injective hy.symm)

theorem extra_notMem (p : Bits) (a : A) (w : List A) (k : ℕ) :
    (q.paint T.L.Pt).extra p ∉ nextCone q T (a :: w) k := by
  rintro ⟨y, -, hy⟩
  exact (q.paint T.L.Pt).old_ne _ _ hy

theorem branch_root (a : A) (x : T.L.Pt) : branch q T a x ∈ nextCone q T [a] 0 :=
  (branch_mem q T a x [] 0).2 (T.root.symm ▸ mem_univ x)

def succ : Tree A (n + 1) where
  L := {
    Pt := (q.paint T.L.Pt).graph
    normal := (q.paint T.L.Pt).completelyNormal
    cone := fun p ↦ nextCone q T p.1 p.2
    clopen := by
      rintro ⟨_ | ⟨a, w⟩, k⟩
      · cases k with
        | zero => exact isClopen_univ
        | succ k =>
          exact (show IsClopen ({true} : Set Bool) from
            ⟨isClosed_singleton, isOpen_discrete _⟩).preimage
              ((continuous_apply k).comp continuous_subtypeVal.snd)
      · exact ⟨((T.L.clopen (w, k)).isClosed.isCompact.image
          (branch_open q T a).continuous).isClosed,
          (branch_open q T a).isOpenMap _ (T.L.clopen (w, k)).isOpen⟩
    base := ([], 0)
    root := rfl
    separates := by
      intro x y h
      rcases (q.paint T.L.Pt).cases_graph x with ⟨⟨a, x⟩, rfl⟩ | ⟨p, rfl⟩ <;>
        rcases (q.paint T.L.Pt).cases_graph y with ⟨⟨b, y⟩, rfl⟩ | ⟨r, rfl⟩
      · have he : b = a := branch_eq q T (w := []) (k := 0) (x := y)
          ((h ([a], 0)).1 (branch_root q T a x))
        subst b
        exact congrArg (branch q T a) (T.L.separates x y fun ⟨w, k⟩ ↦
          (branch_mem q T a x w k).symm.trans
            ((h (a :: w, k)).trans (branch_mem q T a y w k)))
      · exact (extra_notMem q T r a [] 0 ((h ([a], 0)).1 (branch_root q T a x))).elim
      · exact (extra_notMem q T p b [] 0 ((h ([b], 0)).2 (branch_root q T b y))).elim
      · refine congrArg (q.paint T.L.Pt).extra (funext fun k ↦ ?_)
        have he : p k = true ↔ r k = true := h ([], k + 1)
        exact Bool.eq_iff_iff.mpr he }
  first := (q.paint T.L.Pt).firstCountable fun ⟨a, x⟩ ↦
    Paint.image_gdelta IsOpenEmbedding.sigmaMk.isOpenMap IsOpenEmbedding.sigmaMk.injective
      (IsGδ.singleton x)
  root := rfl
  inhabited
    | [], _ => ⟨(q.paint T.L.Pt).extra (fun _ ↦ false), mem_univ _⟩
    | a :: w, h => (T.inhabited w (Nat.le_of_succ_le_succ h)).image (branch q T a)
  nested
    | [], _ => subset_univ _
    | a :: w, t => image_mono (T.nested w t)
  finite := by
    intro z k
    rcases (q.paint T.L.Pt).cases_graph z with ⟨⟨a, x⟩, rfl⟩ | ⟨p, rfl⟩
    · refine (((T.finite x k).image (List.cons a)).insert []).subset ?_
      rintro (_ | ⟨b, w⟩) h
      · exact mem_insert _ _
      · have he : a = b := branch_eq q T (x := x) (w := w) (k := k) h
        subst b
        exact Or.inr ⟨w, (branch_mem q T a x w k).1 h, rfl⟩
    · refine (finite_singleton ([] : List A)).subset ?_
      rintro (_ | ⟨a, w⟩) h
      · rfl
      · exact (extra_notMem q T p a w k h).elim

def zero (A : Type) : Tree A 0 where
  L := {
    Pt := Unit
    cone := fun p ↦ {_x : Unit | p.1 = []}
    clopen := fun _ ↦ ⟨isClosed_discrete _, isOpen_discrete _⟩
    base := ([], 0)
    root := by ext; simp
    separates := fun _ _ _ ↦ Subsingleton.elim _ _ }
  first := (inferInstance : FirstCountableTopology Unit)
  root := by ext; simp
  inhabited w h := ⟨(), by change w = []; simpa using h⟩
  nested w t _ h := (List.append_eq_nil_iff.mp h).1
  finite _ _ := finite_singleton []

def level : ∀ n, Tree A n
  | 0 => zero A
  | n + 1 => succ q (level n)

end Tree


namespace LadderGraph

variable {A B : Type} {R : A → A → B → ℕ → ℕ → Prop} (h : Ladders A B R) (q : CodesFor A)

open Ladders

def system : LSys A (B × ℕ) where
  Label := List A × ℕ
  L i := (Tree.level q i.2).L
  p := Prod.snd
  X a := {i | ∃ n, R a a i.1 i.2 n}
  low a k := by
    refine Finite.of_finite_image (f := Prod.snd) ((finite_lt_nat k).subset ?_) ?_
    · rintro _ ⟨i, hi, rfl⟩
      exact hi.2
    · rintro ⟨β, m⟩ hi ⟨β', m'⟩ hi' he
      change m = m' at he
      subst he
      exact congrArg (·, m) (h.func hi'.1 hi.1)
  unbounded a k := by
    obtain ⟨β, m, hm, hn⟩ := h.unb a k
    exact ⟨(β, m), hn, hm⟩
  word a i := (Ladders.word R a i, 0)
  nonempty a i _ := (Tree.level q i.2).inhabited _ (word_length a i)
  inj i a ha b hb hab := by
    have h₁ := h.word_last ha
    have h₂ := h.word_last hb
    have he : word R a i = word R b i := congrArg Prod.fst hab
    rw [he] at h₁
    exact Option.some.inj (h₁.symm.trans h₂)
  select S := by
    obtain ⟨F, hF, hF'⟩ := h.sel S
    refine ⟨fun i ↦ {b | F i.1 i.2 b ∧ b ∈ S ∧ ∃ n, R b b i.1 i.2 n}, fun i ↦ ?_,
      fun i b hb ↦ hb.2, fun a ↦ ?_⟩
    · exact Set.Subsingleton.finite fun b hb b' hb' ↦ hF _ _ _ _ hb'.1 hb.1
    · obtain ⟨l, hl⟩ := hF' a
      refine ⟨l, fun i hi hli ↦ ⟨fun ha x hx ↦ ?_, fun ha ↦ ?_⟩⟩
      · obtain ⟨b, hb, hf, n, hn⟩ := (hl i.1 i.2 hli hi).1 ha
        obtain ⟨-, t, ht⟩ := h.word_eq hn
        refine mem_iUnion₂.2 ⟨b, ⟨hf, hb, n, h.self hn⟩, ?_⟩
        change x ∈ (Tree.level q i.2).L.cone (word R a i, 0) at hx
        rw [ht] at hx
        exact (Tree.level q i.2).nested _ _ hx
      · exact eq_empty_of_forall_notMem fun b hb ↦ (hl i.1 i.2 hli hi).2 ha b hb.1
  crowded := h.crowded

open Sp

local notation "G₀" => system h q

def height : Index G₀ → ℕ
  | .inl _ => 0
  | .inr (_, _, k) => k

theorem finite_low (z : OnePoint (Sp G₀)) (N : ℕ) :
    {i | z ∈ clopens G₀ i ∧ height h q i ≤ N}.Finite := by
  induction z using OnePoint.rec with
  | infty => exact finite_empty.subset fun i hi ↦ (infty_notMem i hi.1).elim
  | coe x =>
    suffices {i | x ∈ patch G₀ i ∧ height h q i ≤ N}.Finite from
      this.subset fun i hi ↦ ⟨(clopens_mem _ _).1 hi.1, hi.2⟩
    rcases x with a | ⟨j, y⟩
    · exact (patch_tip a).subset fun _ h ↦ h.1
    let T := Tree.level q j.2
    have hf : {a | node (G := G₀) j y ∈ tail G₀ a 0}.Finite := by
      refine Finite.of_finite_image (f := fun a ↦ word R a j) ((T.finite y 0).subset ?_) ?_
      · rintro _ ⟨a, ha, rfl⟩
        exact ha.2.2
      · intro a ha b hb he
        exact (system h q).inj j ha.2.1 hb.2.1 (congrArg (·, 0) he)
    refine ((hf.image Sum.inl).union ((finite_le_nat N).biUnion
      (t := fun k ↦ (fun w ↦ Sum.inr (j, w, k)) '' {w | y ∈ T.L.cone (w, k)})
      fun k _ ↦ (T.finite y k).image _)).subset ?_
    rintro (a | ⟨i, w, k⟩) ⟨hi, hk⟩
    · exact Or.inl ⟨a, hi, rfl⟩
    · obtain ⟨z, hz, he⟩ := hi
      cases he
      exact Or.inr (mem_iUnion₂.2 ⟨k, hk, w, hz, rfl⟩)

theorem weighted : EberleinCompactSpace (OnePoint (Sp G₀)) := by
  classical
  let w := fun i ↦ (1 : ℝ) / (height h q i + 1)
  let f := fun (z : OnePoint (Sp G₀)) (i : Index G₀) ↦
    (clopens G₀ i).indicator (fun _ ↦ w i) z
  have hw (i) : 0 < w i := by unfold w; positivity
  have hc : Continuous f :=
    continuous_pi fun i ↦ (clopens_isClopen i).continuous_indicator continuous_const
  have hm (x : OnePoint (Sp G₀)) (i : Index G₀) : f x i ≠ 0 ↔ x ∈ clopens G₀ i := by
    by_cases hi : x ∈ clopens G₀ i <;> simp [f, hi, (hw i).ne']
  refine ⟨inferInstance, inferInstance, Index G₀, f, (hc.isClosedEmbedding ?_).isEmbedding,
    fun x ε hε ↦ ?_⟩
  · intro x y he
    refine clopens_separate x y fun i ↦ ?_
    rw [← hm, ← hm, he]
  · obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine (finite_low h q x N).subset fun i hi ↦ ?_
    change ε ≤ |f x i| at hi
    have hx := (hm x i).1 (abs_pos.1 (hε.trans_le hi))
    refine ⟨hx, le_of_not_gt fun hgt ↦ ?_⟩
    rw [show f x i = w i from indicator_of_mem hx _, abs_of_pos (hw i)] at hi
    exact hN.not_ge (hi.trans (one_div_le_one_div_of_le (by positivity)
      (by exact_mod_cast Nat.succ_le_succ hgt.le)))

theorem zeroDim : ZeroDimensionalSpace (OnePoint (Sp G₀)) := by
  have : TotallySeparatedSpace (OnePoint (Sp G₀)) := by
    refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
    by_contra h'
    refine hxy (clopens_separate x y fun i ↦ ⟨fun hx ↦ ?_, fun hy ↦ ?_⟩)
    · by_contra hy
      exact h' ⟨_, clopens_isClopen i, hx, hy⟩
    · by_contra hx
      exact h' ⟨_, (clopens_isClopen i).compl, hx, fun hc ↦ hc hy⟩
  infer_instance

theorem exists_paint {I : Type} (S : LSys A I) (r : CodesFor I) (q' : CodesFor A) :
    Nonempty (Paint (Sp S)) := by
  classical
  choose F _ _ hs using fun m ↦ S.select {a | q'.val a m = true}
  let d := r.edit S.p fun i m ↦ decide (F m i ≠ ∅)
  let f : Sp S → Bits
    | tip a => q'.val a
    | node i _ => d.val i
  refine ⟨f, continuous_pi fun m ↦ continuous_def.2 fun U hU ↦
    Sp.isOpen_iff.2 ⟨fun i ↦ ?_, fun a ha ↦ ?_⟩, fun C hc hn ↦ ?_⟩
  · exact (show Continuous (fun _ : (S.L i).Pt ↦ d.val i m) from
      continuous_const).isOpen_preimage _ hU
  · obtain ⟨l, hl⟩ := hs m a
    refine ⟨max l (m + 1), ?_⟩
    rintro (b | ⟨i, x⟩) hx
    · rw [(tip_mem _ _ _).1 hx]
      exact ha
    have h := hl i hx.2.1 ((le_max_left _ _).trans hx.1)
    have he : F m i ≠ ∅ ↔ q'.val a m = true := by
      refine ⟨fun hn ↦ by_contra fun hh ↦ hn (h.2 hh), fun hh hem ↦ ?_⟩
      obtain ⟨b, hb, -⟩ := mem_iUnion₂.1 (h.1 hh hx.2.2)
      exact (show b ∈ (∅ : Set A) from hem ▸ hb).elim
    change d.val i m ∈ U
    have hlt : m < S.p i := (le_max_right _ _).trans hx.1
    have hq : decide (F m i ≠ ∅) = q'.val a m :=
      Bool.eq_iff_iff.mpr (decide_eq_true_iff.trans he)
    simpa only [d, CodesFor.edit, hlt, ↓reduceIte, hq] using (show q'.val a m ∈ U from ha)
  · have he : f ⁻¹' C = (⋃ a ∈ q'.val ⁻¹' C, {tip a}) ∪
        ⋃ i ∈ d.val ⁻¹' C, range (node (G := S) i) := by
      refine Subset.antisymm ?_ ?_
      · rintro (a | ⟨i, x⟩) hx
        · exact Or.inl (mem_iUnion₂.2 ⟨a, hx, rfl⟩)
        · exact Or.inr (mem_iUnion₂.2 ⟨i, hx, x, rfl⟩)
      · rintro z (hz | hz)
        · obtain ⟨a, ha, rfl⟩ := mem_iUnion₂.1 hz
          exact ha
        · obtain ⟨i, hi, x, rfl⟩ := mem_iUnion₂.1 hz
          exact hi
    rw [he]
    suffices ∀ P Q : Set (Sp S), IsSigmaCompact P → IsSigmaCompact Q →
        IsSigmaCompact (P ∪ Q) from
      this _ _ (isSigmaCompact_biUnion (q'.thin C hc hn)
        fun _ _ ↦ isCompact_singleton.isSigmaCompact)
        (isSigmaCompact_biUnion (d.thin C hc hn) fun i _ ↦
          (level_compact i).isSigmaCompact)
    rintro _ _ ⟨K, hk, rfl⟩ ⟨L, hl, rfl⟩
    exact ⟨fun n ↦ K n ∪ L n, fun n ↦ (hk n).union (hl n), iUnion_union_distrib K L⟩

theorem old_singleton (x : Sp G₀) : IsGδ ({x} : Set (Sp G₀)) := by
  rcases x with a | ⟨i, x⟩
  · have he : ({tip a} : Set (Sp G₀)) = ⋂ k, tail G₀ a k := by
      refine Subset.antisymm (singleton_subset_iff.2 (mem_iInter.2 fun _ ↦ rfl)) ?_
      rintro (b | ⟨j, y⟩) hx
      · exact congrArg tip ((tip_mem _ _ _).1 (mem_iInter.1 hx 0))
      · exact (Nat.not_succ_le_self _ (mem_iInter.1 hx ((system h q).p j + 1)).1).elim
    rw [he]
    exact IsGδ.iInter_of_isOpen fun _ ↦ tail_open _ _
  · have : FirstCountableTopology ((system h q).L i).Pt := (Tree.level q i.2).first
    exact Paint.image_gdelta (node_open i) (node_inj i) (IsGδ.singleton x)

include h q in
theorem example_of_labels (r : CodesFor (B × ℕ)) :
    CompactProfile0011000111111100010010000110 := by
  obtain ⟨D⟩ := exists_paint G₀ r q
  have := zeroDim h q
  have := weighted h q
  have : EberleinCompactSpace Bits := compact_metrizable_eberleinCompact
  obtain ⟨_, _, Γ, e, he, hs⟩ :=
    (eberleinCompactSpace_prod (A := OnePoint (Sp G₀)) (B := Bits)).out
  refine ⟨D.graph, inferInstance, inferInstance, inferInstance,
    D.firstCountable (old_singleton h q), ?_, D.completelyNormal, inferInstance,
    ⟨inferInstance, inferInstance, Γ, e ∘ Subtype.val, he.comp .subtypeVal, fun z ↦ hs z⟩⟩
  intro h'
  exact Sp.not_paracompact (D.old_embedding.isEmbedding.toHomeomorph.paracompactSpace_iff.mpr
    (h'.out _))

end LadderGraph

/-- The coded ladder principle and CH give the first-countable zero-dimensional example. -/
public theorem op5883_of_codedLadder_ch (hl : CodedLadderPrinciple)
    (h : continuum.{0} = aleph 1) :
    CompactProfile0011000111111100010010000110 := by
  obtain ⟨w, -, rfl, O, -, Q, -, hQ, J, -, hc⟩ := hl
  obtain ⟨A, R, ⟨e⟩, hR⟩ := exists_ladders_at hQ
  obtain ⟨q⟩ := CodesFor.of_ch h ((mk_le_of_injective e.injective).trans hc.card_le)
  have hi : #(Shrink.{0} O × ℕ) ≤ 𝔠 := by
    simp only [mk_prod, mk_nat, lift_id]
    exact mul_le_of_le aleph0_le_continuum hc.card_le aleph0_le_continuum
  obtain ⟨r⟩ := CodesFor.of_ch h hi
  exact LadderGraph.example_of_labels hR q r

/-- An interval summand gives the disconnected positive-dimensional example. -/
public theorem op5880_of_codedLadder_ch (hl : CodedLadderPrinciple)
    (h : continuum.{0} = aleph 1) :
    CompactProfile0011000111111100010000000110 := by
  obtain ⟨X, _, _, _, hf, hn, hc, _, he⟩ := op5883_of_codedLadder_ch hl h
  have : Nonempty X := by
    by_contra! hempty
    exact hn hereditarilyLindelof_regular_hereditarilyParacompact
  have hi : ¬ ZeroDimensionalSpace unitInterval := by
    intro _
    exact not_subsingleton unitInterval subsingleton_of_preconnected_totallyDisconnected
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance, inferInstance,
    fun hp ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hp).1,
    completelyNormalSpace_sum_iff.mpr ⟨hc, inferInstance⟩,
    fun hz ↦ hi (zeroDimensionalSpace_sum_iff.mp hz).2,
    eberleinCompactSpace_sum_iff.mpr ⟨he, compact_metrizable_eberleinCompact⟩,
    not_preconnectedSpace_sum⟩

end
end TopologyByExample.LadderCones
