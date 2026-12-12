/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.TbeOp3576.Construction

/-!
# Small involutions in the isometry group of the Urysohn sphere

Pestov asked whether the isometry group of the Urysohn sphere `U₁` (the Urysohn universal metric
space of diameter `1`) with the uniform topology has a neighbourhood of the identity containing no
nontrivial subgroup (Pestov's Question 11 in Ch. 44 of *Open Problems in Topology II*; the
question was read in the arXiv version of the chapter, arXiv:math/0512564). The answer is no.

For a complete separable metric space of diameter at most `1` with the extension property for
finite Katětov functions, a back-and-forth argument along a dense sequence gives finite
ultrahomogeneity and universality for finite spaces of diameter at most `1`, so the space
`UU` of `TbeOp3576.Construction` is a Urysohn sphere. A variant of the forth step keeps the
partial isometry symmetric and moves every point by at most a given `r > 0`: a new point `x` is
sent to a point `y` with `d(y, σ a) = d(x, a)` for the points `a` already matched and
`d(x, y) = max_a |d(x, σ a) - d(x, a)| ≤ r`, and the pair `(y, x)` is added as well. Starting from
two points at distance `r` and extending the limit partial isometry to the completion gives an
involution `σ ≠ 1` with `d(x, σ x) ≤ r` for all `x`; the subgroup `{1, σ}` lies in the ball of
radius `2r` about the identity.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3576

open Finset TopologicalSpace
open scoped BoundedContinuousFunction
open TopologyByExample.OpenProblems.Opit2Ch38To55 (IsUrysohnSphere)

/-! ### Part D: back and forth. -/

section BF

variable {X : Type*} [MetricSpace X]

/-- A set of pairs that is a partial isometry. -/
def IsPI (P : Set (X × X)) : Prop := ∀ p ∈ P, ∀ p' ∈ P, dist p.1 p'.1 = dist p.2 p'.2

lemma IsPI.snd_inj {P : Set (X × X)} (hP : IsPI P) {p p' : X × X} (hp : p ∈ P) (hp' : p' ∈ P)
    (h : p.2 = p'.2) : p.1 = p'.1 := by
  have := hP p hp p' hp'
  rw [h, dist_self] at this
  exact dist_eq_zero.1 this

lemma IsPI.fst_inj {P : Set (X × X)} (hP : IsPI P) {p p' : X × X} (hp : p ∈ P) (hp' : p' ∈ P)
    (h : p.1 = p'.1) : p.2 = p'.2 := by
  have := hP p hp p' hp'
  rw [h, dist_self] at this
  exact dist_eq_zero.1 this.symm

/-- A partial isometry with dense domain and range extends to a surjective isometry. -/
theorem exists_extend [CompleteSpace X] {Γ : Set (X × X)} (hΓ : IsPI Γ)
    (hD : Dense (Prod.fst '' Γ)) (hR : Dense (Prod.snd '' Γ)) :
    ∃ φ : X → X, Isometry φ ∧ Function.Surjective φ ∧ ∀ p ∈ Γ, φ p.1 = p.2 := by
  set D := Prod.fst '' Γ
  let g : D → X := fun x ↦ (Classical.choose x.property).2
  have hg : ∀ x : D, ∃ p ∈ Γ, p.1 = x ∧ p.2 = g x := fun x ↦
    ⟨_, (Classical.choose_spec x.property).1, (Classical.choose_spec x.property).2, rfl⟩
  have giso : Isometry g := Isometry.of_dist_eq fun x y ↦ by
    obtain ⟨p, hp, h1, h2⟩ := hg x
    obtain ⟨p', hp', h1', h2'⟩ := hg y
    rw [← h2, ← h2', ← hΓ p hp p' hp', h1, h1']
    rfl
  have hui : IsUniformInducing (Subtype.val : D → X) :=
    isUniformEmbedding_subtypeVal.isUniformInducing
  have hdr : DenseRange (Subtype.val : D → X) := hD.denseRange_subtypeVal
  set φ := (hui.isDenseInducing hdr).extend g
  have hφg : ∀ x : D, φ x = g x := uniformly_extend_of_ind hui hdr giso.uniformContinuous
  have hφc : Continuous φ :=
    (uniformContinuous_uniformly_extend hui hdr giso.uniformContinuous).continuous
  have hiso : Isometry φ := Isometry.of_dist_eq fun x y ↦
    hdr.induction_on₂ (p := fun x y ↦ dist (φ x) (φ y) = dist x y)
      (isClosed_eq ((hφc.comp continuous_fst).dist (hφc.comp continuous_snd))
        (continuous_fst.dist continuous_snd))
      (fun a b ↦ by rw [hφg, hφg, giso.dist_eq]; rfl) x y
  have hΓφ : ∀ p ∈ Γ, φ p.1 = p.2 := fun p hp ↦ by
    have := hφg ⟨p.1, ⟨p, hp, rfl⟩⟩
    obtain ⟨p', hp', h1, h2⟩ := hg ⟨p.1, ⟨p, hp, rfl⟩⟩
    rw [this, ← h2]
    exact (hΓ.fst_inj hp hp' h1.symm).symm
  refine ⟨φ, hiso, fun y ↦ ?_, hΓφ⟩
  have hclosed : IsClosed (Set.range φ) := hiso.isClosedEmbedding.isClosed_range
  have hdense : Dense (Set.range φ) :=
    hR.mono (by rintro _ ⟨p, hp, rfl⟩; exact ⟨p.1, hΓφ p hp⟩)
  have : y ∈ closure (Set.range φ) := hdense.closure_eq ▸ Set.mem_univ y
  rwa [hclosed.closure_eq] at this

lemma isPI_iUnion {P : ℕ → Set (X × X)} (hmono : ∀ k, P k ⊆ P (k + 1)) (hP : ∀ k, IsPI (P k)) :
    IsPI (⋃ k, P k) := by
  intro p hp p' hp'
  obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hp
  obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hp'
  have hm : Monotone P := monotone_nat_of_le_succ hmono
  exact hP (max i j) p (hm (le_max_left i j) hi) p' (hm (le_max_right i j) hj)

lemma isPI_swap {P : Set (X × X)} (hP : IsPI P) : IsPI (Prod.swap '' P) := by
  rintro _ ⟨p, hp, rfl⟩ _ ⟨p', hp', rfl⟩
  exact (hP p hp p' hp').symm

variable [DecidableEq X] (hE : HasExt X) (hdiam : ∀ x y : X, dist x y ≤ 1)
include hE hdiam

/-- One forth step. -/
lemma forth {P : Finset (X × X)} (hP : IsPI (P : Set (X × X))) (x : X) :
    ∃ y, IsPI (↑(insert (x, y) P) : Set (X × X)) := by
  classical
  let f : X → ℝ := fun b ↦ if h : ∃ p ∈ P, p.2 = b then dist x (Classical.choose h).1 else 0
  have hf : ∀ p ∈ P, f p.2 = dist x p.1 := by
    intro p hp
    have h : ∃ p' ∈ P, p'.2 = p.2 := ⟨p, hp, rfl⟩
    simp only [f, h, ↓reduceDIte]
    rw [hP.snd_inj (Classical.choose_spec h).1 hp (Classical.choose_spec h).2]
  obtain ⟨y, hy⟩ := hE (P.image Prod.snd) f (by
    refine ⟨fun a ha b hb ↦ ?_, fun a ha ↦ ?_⟩
    · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha
      obtain ⟨p', hp', rfl⟩ := mem_image.1 hb
      rw [hf p hp, hf p' hp', ← hP p hp p' hp']
      refine ⟨?_, by linarith [dist_triangle p.1 x p'.1, dist_comm x p.1]⟩
      have := abs_dist_sub_le p.1 p'.1 x
      rwa [dist_comm p.1 x, dist_comm p'.1 x] at this
    · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha
      rw [hf p hp]
      exact ⟨dist_nonneg, hdiam _ _⟩)
  refine ⟨y, fun p hp p' hp' ↦ ?_⟩
  have key : ∀ q ∈ P, dist x q.1 = dist y q.2 := fun q hq ↦ by
    rw [hy q.2 (mem_image_of_mem _ hq), hf q hq]
  rcases mem_insert.1 hp with rfl | hp <;> rcases mem_insert.1 hp' with rfl | hp'
  · simp
  · exact key p' hp'
  · rw [dist_comm, key p hp, dist_comm]
  · exact hP p hp p' hp'

/-- One back step. -/
lemma back {P : Finset (X × X)} (hP : IsPI (P : Set (X × X))) (y : X) :
    ∃ x, IsPI (↑(insert (x, y) P) : Set (X × X)) := by
  classical
  obtain ⟨x, hx⟩ := forth hE hdiam (P := P.image Prod.swap)
    (by rw [coe_image]; exact isPI_swap hP) y
  refine ⟨x, ?_⟩
  have := isPI_swap hx
  convert this using 1
  ext q
  simp only [coe_insert, coe_image, Set.mem_insert_iff, Set.mem_image]
  constructor
  · rintro (rfl | hq)
    · exact ⟨(y, x), Or.inl rfl, rfl⟩
    · exact ⟨q.swap, Or.inr ⟨q, hq, rfl⟩, Prod.swap_swap q⟩
  · rintro ⟨r, hr | ⟨q', hq', rfl⟩, rfl⟩
    · left; rw [hr]; rfl
    · right; simpa using hq'


omit [DecidableEq X] in
/-- One step of the involution construction. -/
lemma invStep {P : Finset (X × X)} (hP : IsPI (P : Set (X × X))) (hsym : ∀ p ∈ P, p.swap ∈ P)
    (hne : P.Nonempty) {r : ℝ} (hr : ∀ p ∈ P, dist p.1 p.2 ≤ r) (x : X) :
    ∃ Q : Finset (X × X), P ⊆ Q ∧ IsPI (Q : Set (X × X)) ∧ (∀ p ∈ Q, p.swap ∈ Q) ∧
      (∀ p ∈ Q, dist p.1 p.2 ≤ r) ∧ ∃ y, (x, y) ∈ Q := by
  classical
  by_cases hx : ∃ p ∈ P, p.1 = x
  · obtain ⟨p, hp, rfl⟩ := hx
    exact ⟨P, subset_rfl, hP, hsym, hr, p.2, hp⟩
  push Not at hx
  obtain ⟨p0, hp0⟩ := id hne
  have hx2 : ∀ p ∈ P, p.2 ≠ x := fun p hp h ↦ hx p.swap (hsym p hp) h
  set t := P.sup' hne fun p ↦ |dist x p.2 - dist x p.1| with ht
  have ht0 : 0 ≤ t := by
    rw [ht, Finset.le_sup'_iff]
    exact ⟨p0, hp0, abs_nonneg _⟩
  have ht1 : t ≤ 1 := by
    rw [ht, Finset.sup'_le_iff]
    intro p _
    rw [abs_le]
    constructor <;> linarith [hdiam x p.1, hdiam x p.2, dist_nonneg (x := x) (y := p.1),
      dist_nonneg (x := x) (y := p.2)]
  have htr : t ≤ r := by
    rw [ht, Finset.sup'_le_iff]
    intro p hp
    have := abs_dist_sub_le p.2 p.1 x
    rw [dist_comm p.2 x, dist_comm p.1 x, dist_comm p.2 p.1] at this
    exact this.trans (hr p hp)
  let g : X → ℝ := fun b ↦ if h : ∃ p ∈ P, p.2 = b then dist x (Classical.choose h).1 else 0
  have hg : ∀ p ∈ P, g p.2 = dist x p.1 := by
    intro p hp
    have h : ∃ p' ∈ P, p'.2 = p.2 := ⟨p, hp, rfl⟩
    simp only [g, h, ↓reduceDIte]
    rw [hP.snd_inj (Classical.choose_spec h).1 hp (Classical.choose_spec h).2]
  let f : X → ℝ := fun z ↦ if z = x then t else g z
  have hfx : f x = t := by simp [f]
  have hfp : ∀ p ∈ P, f p.2 = dist x p.1 := fun p hp ↦ by
    simp only [f, hx2 p hp, ↓reduceIte]; exact hg p hp
  -- the pair condition between `x` and the old points
  have hpair : ∀ p ∈ P, |t - dist x p.1| ≤ dist x p.2 ∧ dist x p.2 ≤ t + dist x p.1 := by
    intro p hp
    have hle : |dist x p.2 - dist x p.1| ≤ t := by
      rw [ht, Finset.le_sup'_iff]; exact ⟨p, hp, le_rfl⟩
    rw [abs_le] at hle
    refine ⟨abs_le.2 ⟨by linarith, ?_⟩, by linarith⟩
    obtain ⟨q, hq, hqe⟩ := P.exists_mem_eq_sup' hne fun p ↦ |dist x p.2 - dist x p.1|
    rw [ht, hqe]
    -- `d(p.1, q.2) = d(p.2, q.1)` from the pairs `p` and `q.swap`
    have hiso := hP p hp q.swap (hsym q hq)
    simp only [Prod.fst_swap, Prod.snd_swap] at hiso
    rcases abs_cases (dist x q.2 - dist x q.1) with ⟨e, -⟩ | ⟨e, -⟩ <;> rw [e]
    · linarith [dist_triangle x p.1 q.2, dist_triangle p.2 x q.1, dist_comm p.2 x]
    · have hiso' := hP p hp q (hq)
      have hiso2 := hP p.swap (hsym p hp) q hq
      simp only [Prod.fst_swap, Prod.snd_swap] at hiso2
      linarith [dist_triangle x p.2 q.1, dist_triangle p.1 x q.2, dist_comm p.1 x]
  obtain ⟨y, hy⟩ := hE (insert x (P.image Prod.snd)) f (by
    refine ⟨fun a ha b hb ↦ ?_, fun a ha ↦ ?_⟩
    · rcases mem_insert.1 ha with rfl | ha1 <;> rcases mem_insert.1 hb with rfl | hb1
      · simp [hfx, ht0]
      · obtain ⟨p, hp, rfl⟩ := mem_image.1 hb1
        rw [hfx, hfp p hp]; exact hpair p hp
      · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha1
        rw [hfx, hfp p hp, abs_sub_comm, add_comm, dist_comm p.2]
        exact hpair p hp
      · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha1
        obtain ⟨p', hp', rfl⟩ := mem_image.1 hb1
        rw [hfp p hp, hfp p' hp', ← hP p hp p' hp']
        refine ⟨?_, by linarith [dist_triangle p.1 x p'.1, dist_comm x p.1]⟩
        have := abs_dist_sub_le p.1 p'.1 x
        rwa [dist_comm p.1 x, dist_comm p'.1 x] at this
    · rcases mem_insert.1 ha with rfl | ha
      · rw [hfx]; exact ⟨ht0, ht1⟩
      · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha
        rw [hfp p hp]; exact ⟨dist_nonneg, hdiam _ _⟩)
  have hyx : dist y x = t := by rw [hy x (mem_insert_self _ _), hfx]
  have hyp : ∀ p ∈ P, dist x p.1 = dist y p.2 := fun p hp ↦ by
    rw [hy p.2 (mem_insert_of_mem (mem_image_of_mem _ hp)), hfp p hp]
  refine ⟨insert (x, y) (insert (y, x) P), fun p hp ↦ mem_insert_of_mem (mem_insert_of_mem hp),
    ?_, ?_, ?_, y, mem_insert_self _ _⟩
  · -- isometry
    have key : ∀ q ∈ insert (x, y) (insert (y, x) P), ∀ p ∈ P, dist q.1 p.1 = dist q.2 p.2 := by
      intro q hq p hp
      rcases mem_insert.1 hq with rfl | hq
      · exact hyp p hp
      rcases mem_insert.1 hq with rfl | hq
      · have := hyp p.swap (hsym p hp)
        simp only [Prod.fst_swap, Prod.snd_swap] at this
        exact this.symm
      · exact hP q hq p hp
    intro q hq q' hq'
    rcases mem_insert.1 hq' with rfl | hq''
    · rcases mem_insert.1 hq with rfl | hq'''
      · simp
      rcases mem_insert.1 hq''' with rfl | hq4
      · exact dist_comm _ _
      · rw [dist_comm, key (x, y) (mem_insert_self _ _) q hq4, dist_comm]
    rcases mem_insert.1 hq'' with rfl | hq5
    · rcases mem_insert.1 hq with rfl | hq'''
      · exact dist_comm _ _
      rcases mem_insert.1 hq''' with rfl | hq4
      · simp
      · rw [dist_comm, key (y, x) (mem_insert_of_mem (mem_insert_self _ _)) q hq4, dist_comm]
    · exact key q hq q' hq5
  · intro p hp
    rcases mem_insert.1 hp with rfl | hp
    · exact mem_insert_of_mem (mem_insert_self _ _)
    rcases mem_insert.1 hp with rfl | hp
    · exact mem_insert_self _ _
    · exact mem_insert_of_mem (mem_insert_of_mem (hsym p hp))
  · intro p hp
    rcases mem_insert.1 hp with rfl | hp
    · simp only; rw [dist_comm, hyx]; exact htr
    rcases mem_insert.1 hp with rfl | hp
    · simp only; rw [hyx]; exact htr
    · exact hr p hp


/-- The bundled state of the involution construction. -/
def InvState (X : Type*) [MetricSpace X] (r : ℝ) : Type _ :=
  {P : Finset (X × X) // IsPI (P : Set (X × X)) ∧ (∀ p ∈ P, p.swap ∈ P) ∧ P.Nonempty ∧
    ∀ p ∈ P, dist p.1 p.2 ≤ r}

omit [DecidableEq X] in
/-- A small involution with a moved point. -/
theorem exists_small_involution [CompleteSpace X] [SeparableSpace X] [Nonempty X] {r : ℝ}
    (hr0 : 0 < r) (hr1 : r ≤ 1) :
    ∃ φ : X → X, Isometry φ ∧ Function.Surjective φ ∧ (∀ x, φ (φ x) = x) ∧
      (∀ x, dist x (φ x) ≤ r) ∧ ∃ x, φ x ≠ x := by
  classical
  obtain ⟨u, hu⟩ := exists_dense_seq X
  obtain ⟨b, hb⟩ := hE {u 0} (fun _ ↦ r) ⟨fun a ha c hc ↦ by
    rw [mem_singleton.1 ha, mem_singleton.1 hc]; simp [hr0.le], fun _ _ ↦ ⟨hr0.le, hr1⟩⟩
  have hb' : dist b (u 0) = r := hb _ (mem_singleton_self _)
  set a := u 0
  let P0 : Finset (X × X) := {(a, b), (b, a)}
  have hP0 : IsPI (P0 : Set (X × X)) := by
    intro p hp q hq
    simp only [P0, coe_insert, coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff] at hp hq
    rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> simp [dist_comm]
  let s0 : InvState X r := ⟨P0, hP0, by
    intro p hp
    simp only [P0, mem_insert, mem_singleton] at hp ⊢
    rcases hp with rfl | rfl <;> simp, ⟨(a, b), mem_insert_self _ _⟩, by
    intro p hp
    simp only [P0, mem_insert, mem_singleton] at hp
    rcases hp with rfl | rfl
    · rw [dist_comm, hb']
    · rw [hb']⟩
  have hstep : ∀ (s : InvState X r) (x : X), ∃ s' : InvState X r, s.val ⊆ s'.val ∧
      ∃ y, (x, y) ∈ s'.val := fun s x ↦ by
    obtain ⟨h1, h2, h3, h4⟩ := s.property
    obtain ⟨Q, hPQ, hQ, hsym, hr, y, hy⟩ := invStep hE hdiam h1 h2 h3 h4 x
    exact ⟨⟨Q, hQ, hsym, ⟨_, hy⟩, hr⟩, hPQ, y, hy⟩
  choose nxt hnxt using hstep
  let S : ℕ → InvState X r := fun k ↦ Nat.rec s0 (fun k s ↦ nxt s (u k)) k
  have hS : ∀ k, S (k + 1) = nxt (S k) (u k) := fun _ ↦ rfl
  set Γ : Set (X × X) := ⋃ k, ((S k).val : Set (X × X))
  have hmono : ∀ k, ((S k).val : Set (X × X)) ⊆ (S (k + 1)).val := fun k ↦ by
    rw [hS]; exact_mod_cast (hnxt _ _).1
  have hΓ : IsPI Γ := isPI_iUnion hmono fun k ↦ (S k).property.1
  have hsymΓ : ∀ p ∈ Γ, p.swap ∈ Γ := fun p hp ↦ by
    obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hp
    exact Set.mem_iUnion.2 ⟨k, (S k).property.2.1 p hk⟩
  have hrΓ : ∀ p ∈ Γ, dist p.1 p.2 ≤ r := fun p hp ↦ by
    obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hp
    exact (S k).property.2.2.2 p hk
  have hdom : Set.range u ⊆ Prod.fst '' Γ := by
    rintro _ ⟨k, rfl⟩
    obtain ⟨y, hy⟩ := (hnxt (S k) (u k)).2
    exact ⟨(u k, y), Set.mem_iUnion.2 ⟨k + 1, by rw [hS]; exact_mod_cast hy⟩, rfl⟩
  have hD : Dense (Prod.fst '' Γ) := hu.mono hdom
  have hR : Dense (Prod.snd '' Γ) := hD.mono (by
    rintro _ ⟨p, hp, rfl⟩; exact ⟨p.swap, hsymΓ p hp, rfl⟩)
  obtain ⟨φ, hiso, hsurj, hφ⟩ := exists_extend hΓ hD hR
  have hφc := hiso.continuous
  have hab : (a, b) ∈ Γ := Set.mem_iUnion.2 ⟨0, by
    change (a, b) ∈ (P0 : Set (X × X)); simp [P0]⟩
  refine ⟨φ, hiso, hsurj, fun x ↦ ?_, fun x ↦ ?_, a, ?_⟩
  · have : φ ∘ φ = id := Continuous.ext_on hD (hφc.comp hφc) continuous_id (by
      rintro _ ⟨p, hp, rfl⟩
      simp only [Function.comp_apply, id, hφ p hp]
      exact hφ p.swap (hsymΓ p hp))
    exact congrFun this x
  · have hcl : IsClosed {x | dist x (φ x) ≤ r} := isClosed_le (continuous_id.dist hφc)
      continuous_const
    have hsub : Prod.fst '' Γ ⊆ {x | dist x (φ x) ≤ r} := by
      rintro _ ⟨p, hp, rfl⟩
      simp only [Set.mem_ofPred_eq, hφ p hp]
      exact hrΓ p hp
    exact hcl.closure_subset_iff.2 hsub (hD.closure_eq ▸ Set.mem_univ x)
  · rw [hφ _ hab]
    intro h
    simp only at h
    rw [h, dist_self] at hb'
    exact hr0.ne hb'

omit [DecidableEq X] in
/-- Finite ultrahomogeneity. -/
theorem homogeneous [CompleteSpace X] [SeparableSpace X] [Nonempty X] (F : Finset X)
    (f : F → X) (hf : ∀ a b : F, dist (f a) (f b) = dist a.val b.val) :
    ∃ φ : X → X, Function.Bijective φ ∧ Isometry φ ∧ ∀ a : F, φ a.val = f a := by
  classical
  obtain ⟨u, hu⟩ := exists_dense_seq X
  let St := {P : Finset (X × X) // IsPI (P : Set (X × X))}
  let P0 : Finset (X × X) := F.attach.image fun a ↦ (a.val, f a)
  have hP0 : IsPI (P0 : Set (X × X)) := by
    intro p hp q hq
    simp only [P0, coe_image, Set.mem_image, mem_coe, mem_attach, true_and] at hp hq
    obtain ⟨a, rfl⟩ := hp
    obtain ⟨c, rfl⟩ := hq
    exact (hf a c).symm
  have hstep : ∀ (s : St) (x : X), ∃ s' : St, s.val ⊆ s'.val ∧ (∃ y, (x, y) ∈ s'.val) ∧
      ∃ y, (y, x) ∈ s'.val := fun s x ↦ by
    obtain ⟨y, hy⟩ := forth hE hdiam s.property x
    obtain ⟨z, hz⟩ := back hE hdiam hy x
    exact ⟨⟨_, hz⟩, fun p hp ↦ mem_insert_of_mem (mem_insert_of_mem hp),
      ⟨y, mem_insert_of_mem (mem_insert_self _ _)⟩, z, mem_insert_self _ _⟩
  choose nxt hnxt using hstep
  let S : ℕ → St := fun k ↦ Nat.rec ⟨P0, hP0⟩ (fun k s ↦ nxt s (u k)) k
  have hS : ∀ k, S (k + 1) = nxt (S k) (u k) := fun _ ↦ rfl
  set Γ : Set (X × X) := ⋃ k, ((S k).val : Set (X × X))
  have hmono : ∀ k, ((S k).val : Set (X × X)) ⊆ (S (k + 1)).val := fun k ↦ by
    rw [hS]; exact_mod_cast (hnxt _ _).1
  have hΓ : IsPI Γ := isPI_iUnion hmono fun k ↦ (S k).property
  have hD : Dense (Prod.fst '' Γ) := hu.mono (by
    rintro _ ⟨k, rfl⟩
    obtain ⟨y, hy⟩ := (hnxt (S k) (u k)).2.1
    exact ⟨(u k, y), Set.mem_iUnion.2 ⟨k + 1, by rw [hS]; exact_mod_cast hy⟩, rfl⟩)
  have hR : Dense (Prod.snd '' Γ) := hu.mono (by
    rintro _ ⟨k, rfl⟩
    obtain ⟨y, hy⟩ := (hnxt (S k) (u k)).2.2
    exact ⟨(y, u k), Set.mem_iUnion.2 ⟨k + 1, by rw [hS]; exact_mod_cast hy⟩, rfl⟩)
  obtain ⟨φ, hiso, hsurj, hφ⟩ := exists_extend hΓ hD hR
  refine ⟨φ, ⟨hiso.injective, hsurj⟩, hiso, fun a ↦ ?_⟩
  have : (a.val, f a) ∈ Γ := Set.mem_iUnion.2 ⟨0, by
    change (a.val, f a) ∈ (P0 : Set (X × X)); simp [P0]⟩
  exact hφ _ this

omit [DecidableEq X] hdiam in
/-- Universality for finite metric spaces of diameter at most `1`. -/
theorem universal (M : Type*) [MetricSpace M] [Finite M] (hM : ∀ x y : M, dist x y ≤ 1)
    [Nonempty X] : ∃ e : M → X, Isometry e := by
  classical
  have key : ∀ S : Finset M, ∃ e : M → X, ∀ a ∈ S, ∀ b ∈ S, dist (e a) (e b) = dist a b := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨fun _ ↦ Classical.arbitrary X, by simp⟩
    | insert m S hm ih =>
      obtain ⟨e, he⟩ := ih
      let g : X → ℝ := fun z ↦ if h : ∃ s ∈ S, e s = z then dist m (Classical.choose h) else 0
      have hg : ∀ s ∈ S, g (e s) = dist m s := by
        intro s hs
        have h : ∃ s' ∈ S, e s' = e s := ⟨s, hs, rfl⟩
        simp only [g, h, ↓reduceDIte]
        have h1 := (Classical.choose_spec h).1
        have h2 := he _ h1 s hs
        rw [(Classical.choose_spec h).2, dist_self] at h2
        rw [dist_eq_zero.1 h2.symm]
      obtain ⟨y, hy⟩ := hE (S.image e) g (by
        refine ⟨fun a ha c hc ↦ ?_, fun a ha ↦ ?_⟩
        · obtain ⟨s, hs, rfl⟩ := mem_image.1 ha
          obtain ⟨t, ht, rfl⟩ := mem_image.1 hc
          rw [hg s hs, hg t ht, he s hs t ht]
          refine ⟨?_, by linarith [dist_triangle s m t, dist_comm m s]⟩
          have := abs_dist_sub_le s t m
          rwa [dist_comm s m, dist_comm t m] at this
        · obtain ⟨s, hs, rfl⟩ := mem_image.1 ha
          rw [hg s hs]; exact ⟨dist_nonneg, hM _ _⟩)
      have hy' : ∀ s ∈ S, dist y (e s) = dist m s := fun s hs ↦ by
        rw [hy _ (mem_image_of_mem _ hs), hg s hs]
      refine ⟨Function.update e m y, fun a ha c hc ↦ ?_⟩
      have hne : ∀ s ∈ S, s ≠ m := fun s hs h ↦ hm (h ▸ hs)
      rcases mem_insert.1 ha with rfl | ha1 <;> rcases mem_insert.1 hc with rfl | hc1
      · simp
      · rw [Function.update_self, Function.update_of_ne (hne c hc1)]; exact hy' c hc1
      · rw [Function.update_self, Function.update_of_ne (hne a ha1), dist_comm, hy' a ha1,
          dist_comm]
      · rw [Function.update_of_ne (hne a ha1), Function.update_of_ne (hne c hc1)]
        exact he a ha1 c hc1
  have := Fintype.ofFinite M
  obtain ⟨e, he⟩ := key univ
  exact ⟨e, Isometry.of_dist_eq fun a b ↦ he a (mem_univ _) b (mem_univ _)⟩

end BF

/-! ### Part E: the space `UU` is a Urysohn sphere. -/

instance : Nonempty UU := ⟨cU 0⟩

theorem isUrysohnSphere_UU : IsUrysohnSphere UU := by
  classical
  refine ⟨inferInstance, inferInstance, dist_le_one_UU, fun F f hf ↦ ?_, fun M _ _ hM ↦ ?_⟩
  · exact homogeneous hasExt_UU dist_le_one_UU F f hf
  · exact universal hasExt_UU M hM


/-! ### Part F: the isometry group with the uniform metric. -/

/-- The isometry group of `UU`. -/
def IsoG : Type := UU ≃ᵢ UU

noncomputable instance : Group IsoG := inferInstanceAs (Group (UU ≃ᵢ UU))

instance : FunLike IsoG UU UU := inferInstanceAs (FunLike (UU ≃ᵢ UU) UU UU)

lemma isoG_mul_apply (g h : IsoG) (x : UU) : (g * h) x = g (h x) := rfl

lemma isoG_isometry (g : IsoG) : Isometry g := IsometryEquiv.isometry (show UU ≃ᵢ UU from g)

/-- `g` as a bounded continuous function. -/
noncomputable def toBCF (g : IsoG) : UU →ᵇ UU :=
  BoundedContinuousFunction.mkOfBound ⟨g, (isoG_isometry g).continuous⟩ 1
    fun _ _ ↦ dist_le_one_UU _ _

lemma toBCF_injective : Function.Injective toBCF := fun g h hgh ↦ by
  have : ∀ x, g x = h x := fun x ↦ DFunLike.congr_fun hgh x
  exact IsometryEquiv.ext (α := UU) (β := UU) this

noncomputable instance : MetricSpace IsoG := MetricSpace.induced toBCF toBCF_injective inferInstance

lemma isoG_dist_apply_le (g h : IsoG) (x : UU) : dist (g x) (h x) ≤ dist g h := by
  have := BoundedContinuousFunction.dist_coe_le_dist (f := toBCF g) (g := toBCF h) x
  exact this

lemma isoG_dist_le {g h : IsoG} {C : ℝ} (hC : 0 ≤ C) (H : ∀ x, dist (g x) (h x) ≤ C) :
    dist g h ≤ C := by
  have := (BoundedContinuousFunction.dist_le (f := toBCF g) (g := toBCF h) hC).2 H
  exact this

lemma isoG_inv_apply (g : IsoG) (x : UU) : g (g⁻¹ x) = x :=
  IsometryEquiv.apply_inv_self (α := UU) g x

instance : IsTopologicalGroup IsoG where
  continuous_mul := by
    refine (LipschitzWith.of_dist_le_mul (K := 2) fun p q ↦ ?_).continuous
    rw [Prod.dist_eq]
    push_cast
    refine isoG_dist_le (by positivity) fun x ↦ ?_
    rw [isoG_mul_apply, isoG_mul_apply]
    have h1 := dist_triangle (p.1 (p.2 x)) (p.1 (q.2 x)) (q.1 (q.2 x))
    have h2 := (isoG_isometry p.1).dist_eq (p.2 x) (q.2 x)
    have h3 := isoG_dist_apply_le p.2 q.2 x
    have h4 := isoG_dist_apply_le p.1 q.1 (q.2 x)
    have h5 := le_max_left (dist p.1 q.1) (dist p.2 q.2)
    have h6 := le_max_right (dist p.1 q.1) (dist p.2 q.2)
    linarith
  continuous_inv := by
    refine (LipschitzWith.of_dist_le_mul (K := 1) fun g h ↦ ?_).continuous
    push_cast
    rw [one_mul]
    refine isoG_dist_le dist_nonneg fun x ↦ ?_
    have h1 := (isoG_isometry h).dist_eq (g⁻¹ x) (h⁻¹ x)
    rw [isoG_inv_apply] at h1
    have h2 := isoG_dist_apply_le g h (g⁻¹ x)
    rw [isoG_inv_apply] at h2
    rw [← h1, dist_comm]
    exact h2

/-- The identification of `IsoG` with bijective isometries. -/
noncomputable def isoE : IsoG ≃ {φ : UU → UU // Function.Bijective φ ∧ Isometry φ} where
  toFun g := ⟨g, (show UU ≃ᵢ UU from g).bijective, isoG_isometry g⟩
  invFun φ := (⟨Equiv.ofBijective φ.val φ.property.1, φ.property.2⟩ : UU ≃ᵢ UU)
  left_inv _ := IsometryEquiv.ext (α := UU) (β := UU) fun _ ↦ rfl
  right_inv _ := rfl

lemma isOpen_iff_isoG (S : Set IsoG) : IsOpen S ↔ ∀ g ∈ S, ∃ ε : ℝ, 0 < ε ∧
    ∀ h : IsoG, (∀ x : UU, dist ((isoE g).val x) ((isoE h).val x) < ε) → h ∈ S := by
  rw [Metric.isOpen_iff]
  constructor
  · intro H g hg
    obtain ⟨ε, hε, hb⟩ := H g hg
    refine ⟨ε / 2, by positivity, fun h hh ↦ hb ?_⟩
    rw [Metric.mem_ball, dist_comm]
    have := isoG_dist_le (g := g) (h := h) (by positivity) fun x ↦ (hh x).le
    linarith
  · intro H g hg
    obtain ⟨ε, hε, hb⟩ := H g hg
    refine ⟨ε, hε, fun h hh ↦ hb h fun x ↦ ?_⟩
    rw [Metric.mem_ball, dist_comm] at hh
    exact (isoG_dist_apply_le g h x).trans_lt hh

/-- The answer to Pestov's question is negative. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.PestovUrysohnSphereIsometryNoSmallSubgroups := by
  intro H
  obtain ⟨V, hV, h1, hsub⟩ := H UU isUrysohnSphere_UU IsoG isoE inferInstance (fun _ ↦ rfl)
    (fun _ _ _ ↦ rfl) isOpen_iff_isoG
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV 1 h1
  classical
  obtain ⟨φ, hiso, hsurj, hinv, hsmall, x0, hx0⟩ := exists_small_involution hasExt_UU
    dist_le_one_UU (r := min (ε / 2) 1) (by positivity) (min_le_right _ _)
  let σ : IsoG := isoE.symm ⟨φ, ⟨hiso.injective, hsurj⟩, hiso⟩
  have hσ : ∀ x, σ x = φ x := fun _ ↦ rfl
  have hσσ : σ * σ = 1 := IsometryEquiv.ext (α := UU) (β := UU) fun x ↦ hinv x
  have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσσ
  have hpow : ∀ k : ℤ, σ ^ k = 1 ∨ σ ^ k = σ := by
    intro k
    induction k using Int.induction_on with
    | zero => left; simp
    | succ k ih =>
      rw [zpow_add_one]
      rcases ih with h | h <;> rw [h]
      · right; exact one_mul σ
      · left; exact hσσ
    | pred k ih =>
      rw [zpow_sub_one, hσinv]
      rcases ih with h | h <;> rw [h]
      · right; exact one_mul σ
      · left; exact hσσ
  have hσV : σ ∈ V := hball (by
    rw [Metric.mem_ball]
    have : dist σ 1 ≤ min (ε / 2) 1 := isoG_dist_le (by positivity) fun x ↦ by
      rw [hσ, dist_comm]; exact hsmall x
    linarith [min_le_left (ε / 2) 1])
  have hsubV : ((Subgroup.zpowers σ : Subgroup IsoG) : Set IsoG) ⊆ V := by
    rintro _ ⟨k, rfl⟩
    rcases hpow k with h | h
    · simp only [h]; exact h1
    · simp only [h]; exact hσV
  have := hsub _ hsubV ⟨σ, Subgroup.mem_zpowers σ⟩
  apply hx0
  rw [← hσ]
  simp only at this
  rw [this]
  rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3576
