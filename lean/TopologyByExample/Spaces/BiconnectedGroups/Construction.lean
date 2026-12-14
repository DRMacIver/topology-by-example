/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Recursion

/-!
# A biconnected rational subgroup from a dense trace and extension conditions

Every element introduced in the transfinite recursion has a last generator in
an expression for it. Its stage supplies the requested signs, and the avoidance
condition at that stage preserves the trace on every coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

variable {X : Type} [AddCommGroup X] [Module ℚ X]

/-- The span of the seed and the selected generators indexed by a set of stages. -/
def generated (d : ℕ → Coordinate → X) (p : Stage → Coordinate → X) (J : Set Stage) :
    Space X := Submodule.span ℚ (range d ∪ p '' J)

private theorem generated_mono (d : ℕ → Coordinate → X) (p : Stage → Coordinate → X)
    {J K : Set Stage} (h : J ⊆ K) : generated d p J ≤ generated d p K :=
  Submodule.span_mono (union_subset_union_right _ (image_mono h))

private theorem prior_eq (d : ℕ → Coordinate → X) (p : Stage → Coordinate → X)
    (a : Stage) : prior d a (fun b _ ↦ p b) = generated d p (Iio a) := by
  unfold prior generated
  rw [← image_eq_range]

private theorem generated_bound {d : ℕ → Coordinate → X} {p : Stage → Coordinate → X}
    {J : Set Stage} {x : Coordinate → X} (hx : x ∈ generated d p J) :
    x ∈ Submodule.span ℚ (range d) ∨ ∃ a ∈ J, x ∈ generated d p (Iic a) := by
  have hs (a : Stage) : Submodule.span ℚ (range d) ≤ generated d p (Iic a) :=
    Submodule.span_mono subset_union_left
  induction hx using Submodule.span_induction with
  | mem x h =>
    rcases h with h | ⟨a, ha, rfl⟩
    · exact Or.inl (Submodule.subset_span h)
    exact Or.inr ⟨a, ha, Submodule.subset_span (Or.inr ⟨a, by simp, rfl⟩)⟩
  | zero => exact Or.inl (Submodule.zero_mem _)
  | add x y _ _ hx hy =>
    rcases hx with hx | ⟨a, ha, hx⟩ <;> rcases hy with hy | ⟨b, hb, hy⟩
    · exact Or.inl (Submodule.add_mem _ hx hy)
    · exact Or.inr ⟨b, hb, Submodule.add_mem _ (hs b hx) hy⟩
    · exact Or.inr ⟨a, ha, Submodule.add_mem _ hx (hs a hy)⟩
    rcases le_total a b with h | h
    · exact Or.inr ⟨b, hb, Submodule.add_mem _
        (generated_mono _ _ (Iic_subset_Iic.mpr h) hx) hy⟩
    · exact Or.inr ⟨a, ha, Submodule.add_mem _ hx
        (generated_mono _ _ (Iic_subset_Iic.mpr h) hy)⟩
  | smul r x _ hx =>
    rcases hx with hx | ⟨a, ha, hx⟩
    · exact Or.inl (Submodule.smul_mem _ r hx)
    exact Or.inr ⟨a, ha, Submodule.smul_mem _ r hx⟩

private theorem generated_last {d : ℕ → Coordinate → X} {p : Stage → Coordinate → X}
    {x : Coordinate → X} (hx : x ∈ generated d p univ)
    (hn : x ∉ Submodule.span ℚ (range d)) :
    ∃ a, ∃ q : ℚ, q ≠ 0 ∧ ∃ y ∈ generated d p (Iio a), x = q • p a + y := by
  let J := {a | x ∈ generated d p (Iic a)}
  obtain ⟨a', _, ha'⟩ := (generated_bound hx).resolve_left hn
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min J ⟨a', ha'⟩
  have hprior : x ∉ generated d p (Iio a) := by
    intro h
    obtain ⟨b, hb, hxb⟩ := (generated_bound h).resolve_left hn
    exact hmin _ hxb hb
  have he : range d ∪ p '' Iic a = insert (p a) (range d ∪ p '' Iio a) := by
    rw [show Iic a = insert a (Iio a) by ext; simp [le_iff_eq_or_lt],
      image_insert_eq, union_insert]
  change x ∈ Submodule.span ℚ (range d ∪ p '' Iic a) at ha
  rw [he, Submodule.mem_span_insert] at ha
  obtain ⟨q, y, hy, heq⟩ := ha
  refine ⟨a, q, ?_, y, hy, heq⟩
  rintro rfl
  exact hprior (by simpa [heq] using (show y ∈ generated d p (Iio a) from hy))

private theorem small_through (d : ℕ → Coordinate → X) (p : Stage → Coordinate → X)
    (a : Stage) : #(generated d p (Iic a)) < 𝔠 := by
  have hc : #(Iic a) < 𝔠 := by
    rw [show Iic a = insert a (Iio a) by ext; simp [le_iff_eq_or_lt]]
    exact mk_insert_le.trans_lt <| add_one_lt_of_lt aleph0_lt_continuum.le
      (BernsteinRecursion.cardinal_initial a)
  let u := Sum.elim d (fun b : Iic a ↦ p b)
  have he : generated d p (Iic a) = LinearMap.range (Finsupp.linearCombination ℚ u) := by
    rw [Finsupp.range_linearCombination, generated, image_eq_range]
    simp [u, Set.Sum.elim_range]
  rw [he]
  change #(range (Finsupp.linearCombination ℚ u)) < 𝔠
  refine mk_range_le.trans_lt ?_
  rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, mk_sum, lift_id, lift_id]
  exact max_lt (add_lt_of_lt aleph0_lt_continuum.le (by simpa using aleph0_lt_continuum) hc)
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)

variable [TopologicalSpace X] [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X]
  {f : X → ℝ} {d : ℕ → Coordinate → X}

omit [AddCommGroup X] [Module ℚ X] [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X] in
private theorem dense_nontrivial (hd : DenseRange d) (hf : Continuous f)
    (hs : ∀ b, ∃ x, Sign b (f x)) : ¬(range d).Subsingleton := by
  have : Nonempty Coordinate := mk_ne_zero_iff.mp (cardinal_coordinate.symm ▸ continuum_pos.ne')
  obtain ⟨i⟩ := this
  have h (b : Bool) : ∃ n, Sign b (f (d n i)) := by
    obtain ⟨z, hz⟩ := hs b
    refine hd.exists_mem_open (s := {x | Sign b (f (x i))}) ?_ ⟨fun _ ↦ z, hz⟩
    cases b
    · exact isOpen_lt (hf.comp (continuous_apply _)) continuous_const
    · exact isOpen_lt continuous_const (hf.comp (continuous_apply _))
  intro hn
  obtain ⟨n, hn'⟩ := h false
  obtain ⟨m, hm⟩ := h true
  rw [hn (mem_range_self n) (mem_range_self m)] at hn'
  exact (show f (d m i) < 0 from hn').not_ge (le_of_lt (show 0 < f (d m i) from hm))

omit [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X] [AddCommGroup X] [Module ℚ X] in
private theorem cuts_surjection (hd : DenseRange d) (hf : Continuous f)
    (hs : ∀ b, ∃ x, Sign b (f x))
    (hsep : ∀ x y : X, x ≠ y → ∃ g : X → ℝ, Continuous g ∧ g x ≠ g y) :
    ∃ F : Stage → Cut Coordinate X, Surjective F := by
  classical
  have hne : Nonempty (Cut Coordinate X) := by
    by_contra hn
    have hp := preconnected_of_cuts (G := range d) hd
      (fun C ↦ (hn ⟨C⟩).elim)
    have hle := continuum_le_of_connected hsep hp (dense_nontrivial hd hf hs)
    exact aleph0_lt_continuum.not_ge (hle.trans <| mk_range_le.trans_eq mk_nat)
  have hc : #(Cut Coordinate X) ≤ #Stage :=
    (Cut.cardinal_bound hd).trans_eq BernsteinRecursion.cardinal_index.symm
  obtain ⟨e⟩ := hc
  exact ⟨invFun e, invFun_surjective e.injective⟩

variable {A : Type}

private structure Step (f : X → ℝ) (U : A → Coordinate → Set X)
    (T : Cut Coordinate X ⊕ A) (a : Stage) (H : Space X) (x : Coordinate → X) : Prop where
  fresh : ∀ i, Fresh f H i (x i)
  signs : ∀ y ∈ H, ∀ q : ℚ, q ≠ 0 → ∃ r, Honours f (q • x + y) a r
  cut : ∀ C, T = Sum.inl C →
    (∃ z ∈ H, z ∉ C.left ∧ z ∉ C.right) ∨ (x ∉ C.left ∧ x ∉ C.right)
  free : ∀ b, T = Sum.inr b → ∀ i, wish i a = none → x i ∈ U b i

private theorem step_exists (h : Supply f d) (hd : DenseRange d)
    (hf : Continuous f) (hs : ∀ b, ∃ x, Sign b (f x)) (C₀ : Cut Coordinate X)
    (U : A → Coordinate → Set X) (ho : ∀ t i, IsOpen (U t i)) (hn : ∀ t i, (U t i).Nonempty)
    (T : Cut Coordinate X ⊕ A) (a : Stage) (H : Space X) (hH : #H < 𝔠) (hdH : ∀ n, d n ∈ H) :
    ∃ x, Step f U T a H x := by
  classical
  cases T with
  | inl C =>
    obtain ⟨x, hx, hhon, hcut⟩ := h.extend hd hf hs H hH hdH a C
    exact ⟨x, hx, hhon, fun _ he ↦ (Sum.inl.inj he) ▸ hcut, fun _ he ↦ nomatch he⟩
  | inr b =>
    obtain ⟨x, hx, hhon, -⟩ := h.extend hd hf hs H hH hdH a C₀
    choose y hy hyf using fun i ↦ h.free H hH i _ (ho b i) (hn b i)
    let z (i : Coordinate) := if wish i a = none then y i else x i
    refine ⟨z, ?_, ?_, (fun _ he ↦ nomatch he), ?_⟩
    · intro i
      unfold z
      split
      · exact hyf i
      exact hx i
    · intro u hu q hq
      obtain ⟨r, E, he, hsign⟩ := hhon u hu q hq
      refine ⟨r, E, he, fun i hi c hc ↦ ?_⟩
      simpa [z, hc] using hsign i hi c hc
    · intro b' he i hi
      obtain rfl := Sum.inr.inj he
      simpa [z, hi] using hy i

private theorem stage_points (h : Supply f d) (hd : DenseRange d)
    (hf : Continuous f) (hs : ∀ b, ∃ x, Sign b (f x)) (C₀ : Cut Coordinate X)
    (U : A → Coordinate → Set X) (ho : ∀ t i, IsOpen (U t i)) (hn : ∀ t i, (U t i).Nonempty)
    (T : Stage → Cut Coordinate X ⊕ A) :
    ∃ p : Stage → Coordinate → X, ∀ a, Step f U (T a) a (generated d p (Iio a)) (p a) := by
  let next (a : Stage) (old : ∀ b, b < a → Coordinate → X) :=
    step_exists h hd hf hs C₀ U ho hn (T a) a (prior d a old) (prior_small d a old)
      (fun n ↦ Submodule.subset_span (Or.inl (mem_range_self n)))
  let p : Stage → Coordinate → X :=
    wellFounded_lt.fix (C := fun _ : Stage ↦ Coordinate → X) fun a old ↦ (next a old).choose
  refine ⟨p, fun a ↦ ?_⟩
  have hh := (next a (fun b _ ↦ p b)).choose_spec
  have he : p a = (next a (fun b _ ↦ p b)).choose := by
    unfold p
    rw [WellFounded.fix_eq]
  rw [← he, prior_eq] at hh
  exact hh

/-- The geometric extension hypotheses and a seed with the trace property yield
a dense biconnected subgroup of size continuum. Additional stages can prescribe
open constraints wherever no sign request is made. -/
theorem Supply.exists_group (h : Supply f d) (hd : DenseRange d)
    (hf : Continuous f) (hs : ∀ b, ∃ x, Sign b (f x))
    (hsep : ∀ x y : X, x ≠ y → ∃ g : X → ℝ, Continuous g ∧ g x ≠ g y)
    (ht : Trace f d (Submodule.span ℚ (range d))) (hA : #A ≤ 𝔠)
    (U : A → Coordinate → Set X) (ho : ∀ t i, IsOpen (U t i)) (hn : ∀ t i, (U t i).Nonempty) :
    ∃ G : Space X, BiconnectedSpace G ∧ #G = 𝔠 ∧ range d ⊆ (G : Set (Coordinate → X)) ∧
      Trace f d G ∧ (∀ x : G, x.val ∈ Submodule.span ℚ (range d) ∨ ∃ a r, Honours f x.val a r) ∧
      ∃ (s : A ↪ Stage) (v : A → G), (∀ b, ∃ r, Honours f (v b).val (s b) r) ∧
        ∀ b i, wish i (s b) = none → (v b).val i ∈ U b i := by
  classical
  obtain ⟨C, -⟩ := cuts_surjection hd hf hs hsep
  obtain ⟨a₀⟩ := exists_stage
  have : Nonempty (Cut Coordinate X ⊕ A) := ⟨Sum.inl (C a₀)⟩
  have htcard : #(Cut Coordinate X ⊕ A) ≤ #Stage := by
    rw [mk_sum, lift_id, lift_id, BernsteinRecursion.cardinal_index]
    exact (add_le_add (Cut.cardinal_bound hd) hA).trans_eq continuum_add_self
  obtain ⟨e⟩ := htcard
  obtain ⟨p, hp⟩ := stage_points h hd hf hs (C a₀) U ho hn (invFun e)
  let G := generated d p univ
  have hseed : range d ⊆ (G : Set (Coordinate → X)) :=
    fun _ hmem ↦ Submodule.subset_span (Or.inl hmem)
  have hpre : IsPreconnected (G : Set (Coordinate → X)) := by
    apply preconnected_of_cuts ((show Dense (range d) from hd).mono hseed)
    intro D
    let a := e (Sum.inl D)
    rcases (hp a).cut D (leftInverse_invFun e.injective _) with ⟨z, hz, hzl, hzr⟩ | ⟨hl, hr⟩
    · exact ⟨z, generated_mono d p (subset_univ _) hz, hzl, hzr⟩
    · exact ⟨p a, Submodule.subset_span (Or.inr ⟨a, trivial, rfl⟩), hl, hr⟩
  have htrace : Trace f d G := by
    intro i
    obtain ⟨P, hP⟩ := ht i
    refine ⟨P, fun x hx hx' ↦ ?_⟩
    by_cases hseed' : x ∈ Submodule.span ℚ (range d)
    · exact hP x hseed' hx'
    obtain ⟨a, q, hq, y, hy, rfl⟩ := generated_last hx hseed'
    exact ((hp a).fresh i _ hy q hq hx').elim
  have hr : Rich f G := by
    intro a
    refine ⟨generated d p (Iic a), small_through _ _ _, fun x hx hx' ↦ ?_⟩
    have hn : x ∉ Submodule.span ℚ (range d) :=
      fun he ↦ hx' (Submodule.span_mono subset_union_left he)
    obtain ⟨b, q, hq, y, hy, rfl⟩ := generated_last hx hn
    refine ⟨b, ?_, (hp b).signs y hy q hq⟩
    by_contra! hba
    apply hx'
    refine Submodule.add_mem _ (Submodule.smul_mem _ _
      (Submodule.subset_span (Or.inr ⟨b, hba, rfl⟩))) ?_
    exact generated_mono d p (Iio_subset_Iic_self.trans (Iic_subset_Iic.mpr hba)) hy
  have hle : #G ≤ 𝔠 := by
    let u := Sum.elim d p
    have he : G = LinearMap.range (Finsupp.linearCombination ℚ u) := by
      rw [Finsupp.range_linearCombination]
      simp [G, generated, u, Set.Sum.elim_range]
    rw [he]
    change #(range (Finsupp.linearCombination ℚ u)) ≤ 𝔠
    refine mk_range_le.trans ?_
    rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, mk_sum, lift_id, lift_id,
      BernsteinRecursion.cardinal_index, mk_nat]
    exact max_le ((add_le_add_left aleph0_lt_continuum.le _).trans_eq continuum_add_self)
      (mk_le_aleph0.trans aleph0_lt_continuum.le)
  refine ⟨G, biconnected_of_trace hf hsep htrace hr hpre, le_antisymm hle ?_, hseed, htrace, ?_, ?_⟩
  · exact continuum_le_of_connected hsep hpre (by
      intro ht'
      exact dense_nontrivial hd hf hs fun _ hx _ hy ↦ ht' (hseed hx) (hseed hy))
  · intro x
    refine or_iff_not_imp_left.mpr fun hx ↦ ?_
    obtain ⟨a, q, hq, y, hy, he⟩ := generated_last (show x.val ∈ generated d p univ from x.prop) hx
    rw [he]
    exact ⟨a, (hp a).signs y hy q hq⟩
  · let s : A ↪ Stage := ⟨fun b ↦ e (Sum.inr b), fun _ _ he ↦ Sum.inr.inj (e.injective he)⟩
    let v (b : A) : G := ⟨p (s b), Submodule.subset_span (Or.inr ⟨_, trivial, rfl⟩)⟩
    refine ⟨s, v, ?_, fun b ↦ (hp (s b)).free b (leftInverse_invFun e.injective _)⟩
    intro b
    simpa [v] using (hp (s b)).signs 0 (Submodule.zero_mem _) 1 one_ne_zero

end TopologyByExample.BiconnectedGroups
