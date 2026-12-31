/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Monoid

/-!
# Remote points in separable spaces under CH

Separability gives a family of at most continuum many dense open sets
refining all dense open sets. With an unbounded continuous function as a
guide, thin these sets to cozero sets whose finite intersections still
witness unboundedness. At each countable stage a locally finite product
gives the required separation. A cluster point at infinity then misses
the closure of every nowhere dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter Cardinal TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.RemoteCH

variable {X : Type} [TopologicalSpace X] [T35Space X]

private theorem refine_dense (X : Type) [TopologicalSpace X] [T35Space X] [SeparableSpace X] :
    ∃ (J : Type) (V : J → Set X), #J ≤ 𝔠 ∧ (∀ j, IsOpen (V j)) ∧ (∀ j, Dense (V j)) ∧
      ∀ A : Set X, IsNowhereDense A → ∃ j, Disjoint (V j) A := by
  classical
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let W (f : D → C(X, I)) := {x | ∃ d, f d x ≠ 1}
  let J := {f : D → C(X, I) // Dense (W f)}
  have hD := le_aleph0_iff_set_countable.mpr hc
  have emb : Function.Injective (fun f : D → C(X, I) ↦ fun p : D × D ↦ f p.1 p.2.val) := by
    intro f g h
    funext d
    apply ContinuousMap.ext
    exact congrFun (Continuous.ext_on hd (f d).continuous (g d).continuous
      (fun x hx ↦ congrFun h (d, ⟨x, hx⟩)))
  refine ⟨J, fun j ↦ W j.val, ?_, ?_, fun j ↦ j.property, ?_⟩
  · have hJ : #J ≤ #(D → C(X, I)) := mk_le_of_injective
      (show Function.Injective (fun j : J ↦ j.val) from Subtype.val_injective)
    apply (hJ.trans (mk_le_of_injective emb)).trans
    simp only [mk_arrow, mk_prod, lift_id, mk_unitInterval]
    exact (power_le_power_left continuum_ne_zero
      ((mul_le_mul' hD hD).trans_eq (mul_eq_self le_rfl))).trans_eq continuum_power_aleph0
  · intro j
    have he : W j.val = ⋃ d, {x | j.val d x ≠ 1} := by ext; simp [W]
    change IsOpen (W j.val)
    rw [he]
    exact isOpen_iUnion fun d ↦ isOpen_ne_fun (j.val d).continuous continuous_const
  intro A ha
  let U := (closure A)ᶜ
  have hu : Dense U := interior_eq_empty_iff_dense_compl.mp ha
  have aux (d : D) : ∃ f : C(X, I), (d.val ∈ U → f d = 0) ∧ ∀ x ∈ A, f x = 1 := by
    by_cases h : d.val ∈ U
    · obtain ⟨g, hg, h0, h1⟩ := CompletelyRegularSpace.completely_regular d.val
        (closure A) isClosed_closure h
      exact ⟨⟨g, hg⟩, fun _ ↦ h0, fun _ hx ↦ h1 (subset_closure hx)⟩
    exact ⟨1, fun h' ↦ (h h').elim, fun _ _ ↦ rfl⟩
  choose f hf h1 using aux
  have hwd : Dense (W f) := by
    refine dense_iff_inter_open.mpr fun B hb hn ↦ ?_
    obtain ⟨x, ⟨hx, hx'⟩, hxd⟩ := hd.inter_open_nonempty _
      (hb.inter isClosed_closure.isOpen_compl) (hu.inter_open_nonempty B hb hn)
    exact ⟨x, hx, ⟨x, hxd⟩, (hf ⟨x, hxd⟩ hx') ▸ zero_ne_one⟩
  refine ⟨⟨f, hwd⟩, disjoint_left.mpr ?_⟩
  rintro x ⟨d, hd⟩ hx
  exact hd (h1 d x hx)

private def large (g : C(X, ℝ)) (S : Set X) : Prop :=
  ∀ n : ℕ, ∃ x ∈ S, (n : ℝ) < g x

private def low (f : C(X, I)) : Set X := {x | (f x : ℝ) < 1 / 2}

private theorem thin (g : C(X, ℝ)) (V : Set X) (ho : IsOpen V) (hd : Dense V)
    {J : Type} [Countable J] (F : J → C(X, I)) :
    ∃ f : C(X, I), (∀ x ∉ V, f x = 1) ∧
      ∀ S : Finset J, large g (⋂ j ∈ S, low (F j)) →
        large g ((⋂ j ∈ S, low (F j)) ∩ low f) := by
  classical
  let B (S : Finset J) := ⋂ j ∈ S, low (F j)
  have hb (S) : IsOpen (B S) := isOpen_biInter_finset fun j _ ↦
    isOpen_lt (F j).continuous.subtypeVal continuous_const
  let K := {S : Finset J // large g (B S)} × ℕ
  obtain ⟨e, he⟩ := Countable.exists_injective_nat K
  have aux (k : K) : ∃ x ∈ B k.1.val, x ∈ V ∧ (e k : ℝ) < g x ∧ (k.2 : ℝ) < g x := by
    obtain ⟨x, hx, hxg⟩ := k.1.property (max (e k) k.2)
    rw [Nat.cast_max, max_lt_iff] at hxg
    obtain ⟨y, ⟨hy, h₁, h₂⟩, hy'⟩ := hd.inter_open_nonempty _
      ((hb k.1.val).inter ((isOpen_lt continuous_const g.continuous).inter
        (isOpen_lt continuous_const g.continuous))) ⟨x, hx, hxg⟩
    exact ⟨y, hy, hy', h₁, h₂⟩
  choose x hx hxv he' hn using aux
  let U (k : K) := V ∩ {y | (e k : ℝ) < g y}
  choose f hf h0 h1 using fun k ↦ CompletelyRegularSpace.completely_regular_isOpen (x k)
    (U k) (ho.inter (isOpen_lt continuous_const g.continuous)) ⟨hxv k, he' k⟩
  have hl : LocallyFinite fun k ↦ Function.mulSupport (f k) := by
    intro y
    obtain ⟨n, hn⟩ := exists_nat_gt (g y)
    refine ⟨{z | g z < (n : ℝ)}, (isOpen_lt g.continuous continuous_const).mem_nhds hn,
      ((finite_Iio n).preimage he.injOn).subset ?_⟩
    rintro k ⟨z, hz, hz'⟩
    have hzU : z ∈ U k := by_contra fun h ↦ hz (h1 k h)
    exact_mod_cast (show (e k : ℝ) < n from hzU.2.trans hz')
  let q : C(X, I) := ⟨fun y ↦ ∏ᶠ k, f k y, continuous_finprod hf hl⟩
  refine ⟨q, fun y hy ↦ finprod_eq_one_of_forall_eq_one fun k ↦ h1 k (fun h ↦ hy h.1), ?_⟩
  intro S hs n
  let k : K := (⟨S, hs⟩, n)
  refine ⟨x k, ⟨hx k, ?_⟩, hn k⟩
  have heq : q (x k) = 0 := finprod_eq_zero _ k (h0 k) (hl.point_finite _)
  change (q (x k) : ℝ) < 1 / 2
  rw [heq]
  change (0 : ℝ) < 1 / 2
  norm_num

private theorem select (g : C(X, ℝ)) (hg : large g univ) {J : Type} (hj : #J ≤ ℵ₁)
    (V : J → Set X) (ho : ∀ i, IsOpen (V i)) (hd : ∀ i, Dense (V i)) :
    ∃ F : J → C(X, I), (∀ i x, x ∉ V i → F i x = 1) ∧
      ∀ S : Finset J, large g (⋂ i ∈ S, low (F i)) := by
  classical
  obtain ⟨lo, wf, hl⟩ := exists_ord_eq_type_lt J
  have ht (i : J) : Countable (Iio i) :=
    mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((mk_Iio_lt i hl).trans_le hj))
  choose f hf hgood using fun i (p : ∀ j < i, C(X, I)) ↦
    thin g (V i) (ho i) (hd i) (fun j : Iio i ↦ p j.val j.property)
  let F : J → C(X, I) := WellFoundedLT.fix f
  have he (i : J) : F i = f i (fun j _ ↦ F j) := by
    conv_lhs => unfold F; rw [WellFoundedLT.fix_eq]
  refine ⟨F, fun i x h ↦ by rw [he]; exact hf i _ x h, ?_⟩
  intro S
  induction S using Finset.induction_on_max with
  | empty => simpa using hg
  | insert i S hlt ih =>
    let a (j : S) : Iio i := ⟨j.val, hlt _ j.property⟩
    let T := S.attach.image a
    have hT : (⋂ j ∈ T, low (F j.val)) = ⋂ j ∈ S, low (F j) := by
      ext x
      constructor
      · exact fun h ↦ mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp h (a ⟨j, hj⟩)
          (Finset.mem_image_of_mem a (Finset.mem_attach _ _))
      intro h
      refine mem_iInter₂.mpr fun k hk ↦ ?_
      obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hk
      exact mem_iInter₂.mp h j.val j.property
    have hs := hgood i (fun j _ ↦ F j) T (hT.symm ▸ ih)
    rw [hT, ← he i] at hs
    rw [Finset.set_biInter_insert, inter_comm]
    exact hs

omit [T35Space X] in
private theorem unbounded (h : ¬ PseudocompactSpace X) : ∃ g : C(X, ℝ), large g univ := by
  by_contra hn
  have hb (f : C(X, ℝ)) : BddAbove (range f) := by
    by_contra hf
    apply hn
    refine ⟨f, fun n ↦ ?_⟩
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_bddAbove_iff.mp hf (n : ℝ)
    exact ⟨x, mem_univ _, hx⟩
  apply h
  refine ⟨fun f ↦ ⟨hb f, ?_⟩⟩
  obtain ⟨b, hb'⟩ := hb (-f)
  refine ⟨-b, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact neg_le.mp (hb' (mem_range_self x))

private theorem limit_point {J : Type} (g : C(X, ℝ)) (F : J → C(X, I))
    (h : ∀ S : Finset J, large g (⋂ i ∈ S, low (F i))) :
    ∃ p : StoneCech X, p ∉ range stoneCechUnit ∧
      ∀ i, (stoneCechExtend (F i).continuous p).val ≤ 1 / 2 := by
  classical
  let K := Finset J × ℕ
  choose x hx hgt using fun k : K ↦ h k.1 k.2
  let u (k : K) := stoneCechUnit (x k)
  obtain ⟨p, -, hp⟩ := isCompact_univ.exists_mapClusterPt (u := u) (f := atTop)
    (le_principal_iff.mpr univ_mem)
  have ht := mapClusterPt_atTop_iff_forall_mem_closure.mp hp
  refine ⟨p, ?_, ?_⟩
  · rintro ⟨y, rfl⟩
    obtain ⟨n, hn⟩ := exists_nat_gt (g y)
    let A := {z | (n : ℝ) ≤ g z}
    have hy : y ∈ closure A := by
      rw [isEmbedding_stoneCechUnit.closure_eq_preimage_closure_image]
      refine closure_mono ?_ (ht (∅, n))
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨x k, (Nat.cast_le.mpr hk.2).trans (hgt k).le, rfl⟩
    have hc : IsClosed A := isClosed_le continuous_const g.continuous
    exact hn.not_ge (hc.closure_subset hy)
  intro i
  have hc := (continuous_stoneCechExtend (F i).continuous).subtypeVal
  refine closure_minimal ?_ (isClosed_le hc continuous_const) (ht ({i}, 0))
  rintro _ ⟨k, hk, rfl⟩
  have hlow : ((F i) (x k) : ℝ) < 1 / 2 :=
    mem_iInter₂.mp (hx k) i (hk.1 (Finset.mem_singleton_self i))
  change (stoneCechExtend (F i).continuous (stoneCechUnit (x k))).val ≤ 1 / 2
  rw [stoneCechExtend_stoneCechUnit]
  exact hlow.le

/-- Under CH every separable nonpseudocompact Tychonoff space admits a remote point. -/
public theorem of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.SeparableNonPseudocompactHasRemotePoint := by
  intro X _ _ _ hn
  obtain ⟨g, hg⟩ := unbounded hn
  obtain ⟨J, V, hj, ho, hd, hv⟩ := refine_dense X
  obtain ⟨F, hf, hgood⟩ := select g hg (hj.trans_eq hch) V ho hd
  obtain ⟨p, hp, hle⟩ := limit_point g F hgood
  refine ⟨p, hp, ?_⟩
  intro A ha h
  obtain ⟨i, hi⟩ := hv A ha
  have he : stoneCechExtend (F i).continuous p = 1 := by
    refine closure_minimal ?_ (isClosed_eq (continuous_stoneCechExtend (F i).continuous)
      continuous_const) h
    rintro _ ⟨x, hx, rfl⟩
    exact (stoneCechExtend_stoneCechUnit _ _).trans (hf i x (hi.notMem_of_mem_right hx))
  specialize hle i
  rw [he] at hle
  exact (by norm_num : ¬(1 : ℝ) ≤ 1 / 2) hle

end TopologyByExample.OpenProblems.Resolved.RemoteCH
