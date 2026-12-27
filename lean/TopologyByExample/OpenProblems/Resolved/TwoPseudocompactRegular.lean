/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# 2-pseudocompactness is a three-space property of regular paratopological groups

A regular 2-pseudocompact paratopological group is a topological group; this is Lemma 3.12 in
*On feebly compact paratopological groups* by Banakh and Ravsky (arXiv:1003.5343). Let `N` be the
kernel of a continuous open homomorphism `π` from `G` onto `Q`, and let `N` and `Q` be
2-pseudocompact. If `N` is regular, then it is a topological group in which every decreasing
sequence of nonempty open sets has a common cluster point. So `N` is precompact and balanced. If
open symmetric sets `J k` with `J (k + 1) * J (k + 1) ⊆ J k` have the intersection `M`, then for
every neighbourhood `V` of the identity some `J k` is contained in `M * V`.

For a decreasing sequence of nonempty open sets `U n` in `G` we choose `u n * O n * O n ⊆ U n`, a
point `x₀` such that `π x₀` is a cluster point of the images, and `J` such that the conjugates of
`M` by `(u n)⁻¹ * x₀` are contained in `O n`. A limit point `y` in `N` of the points `ν` for which
`x₀ * ν` is close to some `u m * O m`, taken with respect to the sequence `J`, gives the required
cluster point `x₀ * y`.

This proves TBE-OP-4586, the regular case of Problem 5.7 of Tkachenko's survey of paratopological
groups in *Recent Progress in General Topology III*. The Hausdorff case is false (TBE-OP-4585).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.TwoPseudocompactRegular

private theorem exists_seq {α : Type} {P : α → Prop} {R : ℕ → α → α → Prop} {a₀ : α} (h₀ : P a₀)
    (h : ∀ n a, P a → ∃ b, P b ∧ R n a b) :
    ∃ f : ℕ → α, f 0 = a₀ ∧ ∀ n, P (f n) ∧ R n (f n) (f (n + 1)) := by
  choose! g hg using h
  let f : ℕ → α := fun n ↦ Nat.rec (motive := fun _ ↦ α) a₀ g n
  have hf (n) : P (f n) := by
    induction n with
    | zero => exact h₀
    | succ n ih => exact (hg n _ ih).1
  exact ⟨f, rfl, fun n ↦ ⟨hf n, (hg n _ (hf n)).2⟩⟩

/-! ### The definition in terms of neighbourhoods of the identity -/

section Paratopological

variable {G : Type} [Group G] [tG : TopologicalSpace G] [ContinuousMul G]

private theorem exists_cluster (h : IsTwoPseudocompact G) {U : ℕ → Set G} (hU : Antitone U)
    (hU' : ∀ n, IsOpen (U n) ∧ (U n).Nonempty) :
    ∃ x, ∀ n, ∀ P ∈ 𝓝 (1 : G), (∃ p ∈ P, x * p⁻¹ ∈ U n) ∧ ∃ p ∈ P, p⁻¹ * x ∈ U n := by
  obtain ⟨x, hx⟩ := h.1 U hU hU'
  refine ⟨x, fun n P hP ↦ ?_⟩
  obtain ⟨O, hOP, hO, h1⟩ := mem_nhds_iff.1 hP
  have hxn := (@mem_closure_iff _ (_) _ _).1 (mem_iInter.1 hx n)
  constructor
  · obtain ⟨y, hy, hyU⟩ := hxn ((fun g ↦ g⁻¹) ⁻¹' ((fun g ↦ g * x) ⁻¹' O))
      ⟨_, hO.preimage (continuous_mul_const x), rfl⟩ (by simpa using h1)
    exact ⟨y⁻¹ * x, hOP hy, by simpa using hyU⟩
  · obtain ⟨y, hy, hyU⟩ := hxn ((fun g ↦ g⁻¹) ⁻¹' ((fun g ↦ x * g) ⁻¹' O))
      ⟨_, hO.preimage (continuous_const_mul x), rfl⟩ (by simpa using h1)
    exact ⟨x * y⁻¹, hOP hy, by simpa using hyU⟩

private theorem exists_cluster' (h : IsTwoPseudocompact G) {V : ℕ → Set G} (hV : Antitone V)
    (hV' : ∀ n, IsOpen ((fun g ↦ g⁻¹) ⁻¹' V n) ∧ (V n).Nonempty) :
    ∃ x, ∀ n, ∀ P ∈ 𝓝 (1 : G), ∃ p ∈ P, p * x ∈ V n := by
  obtain ⟨x, hx⟩ := h.2 V hV fun n ↦ ⟨⟨_, (hV' n).1, by ext; simp⟩, (hV' n).2⟩
  refine ⟨x, fun n P hP ↦ ?_⟩
  have h1 : (fun g ↦ g * x⁻¹) ⁻¹' P ∈ 𝓝 x :=
    (continuous_mul_const x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hP)
  obtain ⟨y, hy, hyV⟩ := mem_closure_iff_nhds.1 (mem_iInter.1 hx n) _ h1
  exact ⟨y * x⁻¹, hy, by simpa using hyV⟩

private theorem isTwoPseudocompact_of (h : ∀ U : ℕ → Set G, Antitone U →
    (∀ n, IsOpen (U n) ∧ (U n).Nonempty) → ∃ x, ∀ n, ∀ P ∈ 𝓝 (1 : G), ∃ p ∈ P, x * p⁻¹ ∈ U n) :
    IsTwoPseudocompact G := by
  constructor
  · intro U hU hU'
    obtain ⟨x, hx⟩ := h U hU hU'
    refine ⟨x, mem_iInter.2 fun n ↦ (@mem_closure_iff _ (_) _ _).2 ?_⟩
    rintro _ ⟨t, ht, rfl⟩ hxt
    obtain ⟨p, hp, hpU⟩ := hx n ((fun g ↦ g * x⁻¹) ⁻¹' t)
      ((ht.preimage (continuous_mul_const x⁻¹)).mem_nhds (by simpa using hxt))
    exact ⟨_, by simpa using hp, hpU⟩
  · intro V hV hV'
    obtain ⟨x, hx⟩ := h (fun n ↦ (fun g ↦ g⁻¹) ⁻¹' V n) (fun m n hmn ↦ preimage_mono (hV hmn))
      fun n ↦ by
        obtain ⟨⟨t, ht, htV⟩, y, hy⟩ := hV' n
        refine ⟨?_, y⁻¹, by rwa [mem_preimage, inv_inv]⟩
        have : (fun g ↦ g⁻¹) ⁻¹' V n = t := by
          rw [← htV]
          ext g
          simp
        exact this ▸ ht
    refine ⟨x⁻¹, mem_iInter.2 fun n ↦ mem_closure_iff.2 fun o ho hxo ↦ ?_⟩
    obtain ⟨p, hp, hpU⟩ := hx n ((fun g ↦ g * x⁻¹) ⁻¹' o)
      ((ho.preimage (continuous_mul_const x⁻¹)).mem_nhds (by simpa using hxo))
    exact ⟨_, hp, by simpa using hpU⟩

end Paratopological

/-! ### Regular groups -/

section Regular

variable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G]

private theorem exists_nhds_mul {A : Set G} (hA : A ∈ 𝓝 1) :
    ∃ B ∈ 𝓝 (1 : G), IsOpen B ∧ ∀ a ∈ B, ∀ b ∈ B, a * b ∈ A := by
  have h : Tendsto (fun p : G × G ↦ p.1 * p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
    simpa [nhds_prod_eq] using (continuous_mul (M := G)).tendsto (1, 1)
  obtain ⟨B, hB, hBA⟩ := mem_prod_same_iff.1 (h hA)
  obtain ⟨O, hOB, hO, h1⟩ := mem_nhds_iff.1 hB
  exact ⟨O, hO.mem_nhds h1, hO, fun a ha b hb ↦ hBA (mk_mem_prod (hOB ha) (hOB hb))⟩

private theorem exists_nhds_mul₃ {A : Set G} (hA : A ∈ 𝓝 1) :
    ∃ B ∈ 𝓝 (1 : G), IsOpen B ∧ ∀ a ∈ B, ∀ b ∈ B, ∀ c ∈ B, a * b * c ∈ A := by
  obtain ⟨B, hB, -, hBA⟩ := exists_nhds_mul hA
  obtain ⟨D, hD, hDo, hDB⟩ := exists_nhds_mul hB
  refine ⟨D, hD, hDo, fun a ha b hb c hc ↦ hBA _ (hDB a ha b hb) c ?_⟩
  simpa using hDB 1 (mem_of_mem_nhds hD) c hc

private theorem inv_mem_iInter (h2 : IsTwoPseudocompact G) {O : ℕ → Set G}
    (hO : ∀ n, O n ∈ 𝓝 1) (hcl : ∀ n, closure (O (n + 1)) ⊆ O n)
    (hmul : ∀ n, ∀ a ∈ O (n + 1), ∀ b ∈ O (n + 1), a * b ∈ O n) {h : G} (hh : ∀ n, h ∈ O n) (k) :
    h⁻¹ ∈ O k := by
  by_contra hk
  have h1 : (closure (O (k + 1)))ᶜ ∈ 𝓝 h⁻¹ :=
    isClosed_closure.isOpen_compl.mem_nhds fun h' ↦ hk (hcl k h')
  have h3 : {r | h⁻¹ * r ∈ (closure (O (k + 1)))ᶜ} ∈ 𝓝 (1 : G) :=
    (continuous_const_mul h⁻¹).continuousAt.preimage_mem_nhds (by simpa using h1)
  obtain ⟨R, hR, hRo, hRR⟩ := exists_nhds_mul (inter_mem h3 (hO (k + 2)))
  have hpow (n : ℕ) : ∀ m, h ^ n ∈ O m := by
    induction n with
    | zero => exact fun m ↦ by simpa using mem_of_mem_nhds (hO m)
    | succ n ih => exact fun m ↦ by rw [pow_succ]; exact hmul m _ (ih _) _ (hh _)
  obtain ⟨z, hz⟩ := exists_cluster' h2 (V := fun n ↦ ⋃ j ≥ n, {g | h ^ j * g⁻¹ ∈ R})
    (fun m n hmn ↦ iUnion_mono fun k ↦ iUnion_mono' fun hk ↦ ⟨hmn.trans hk, subset_rfl⟩)
    fun n ↦ by
      refine ⟨?_, h ^ n, mem_iUnion₂.2 ⟨n, le_rfl, by simpa using mem_of_mem_nhds hR⟩⟩
      simp only [preimage_iUnion]
      refine isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ?_
      have : (fun g : G ↦ g⁻¹) ⁻¹' {g | h ^ j * g⁻¹ ∈ R} = (fun g ↦ h ^ j * g) ⁻¹' R := by
        ext g
        simp
      rw [this]
      exact hRo.preimage (continuous_const_mul _)
  have key (n : ℕ) : ∃ j ≥ n, h⁻¹ * (h ^ j * z⁻¹) ∉ O (k + 1) ∧ h ^ j * z⁻¹ ∈ O (k + 2) := by
    obtain ⟨p, hp, hpz⟩ := hz n R hR
    obtain ⟨j, hj, hr⟩ := mem_iUnion₂.1 hpz
    have h4 := hRR _ hr _ hp
    rw [show h ^ j * (p * z)⁻¹ * p = h ^ j * z⁻¹ by group] at h4
    exact ⟨j, hj, fun h' ↦ h4.1 (subset_closure h'), h4.2⟩
  obtain ⟨i, -, -, hi⟩ := key 0
  obtain ⟨j, hj, hj', -⟩ := key (i + 1)
  obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hj
  refine hj' ?_
  rw [show h⁻¹ * (h ^ (i + 1 + l) * z⁻¹) = h ^ l * (h ^ i * z⁻¹) by group]
  exact hmul _ _ (hpow l _) _ hi

private theorem tendsto_inv [RegularSpace G] (h2 : IsTwoPseudocompact G) :
    Tendsto (fun g : G ↦ g⁻¹) (𝓝 1) (𝓝 1) := by
  by_contra hinv
  obtain ⟨W, hW, hWi⟩ : ∃ W ∈ 𝓝 (1 : G), (fun g ↦ g⁻¹) ⁻¹' W ∉ 𝓝 1 := by
    simpa only [Tendsto, Filter.le_def, not_forall, exists_prop, mem_map] using hinv
  obtain ⟨O, rfl, hO'⟩ := exists_seq (P := fun O : Set G ↦ O ∈ 𝓝 1)
    (R := fun _ O O' ↦ IsOpen O' ∧ closure O' ⊆ O ∧
      ∀ a ∈ O', ∀ b ∈ O', ∀ c ∈ O', a * b * c ∈ O) hW fun _ A hA ↦ by
    obtain ⟨B, hB, hBo, hBA⟩ := exists_nhds_mul₃ hA
    obtain ⟨D, hD, hDc, hDB⟩ := exists_mem_nhds_isClosed_subset (inter_mem hB hA)
    obtain ⟨E, hED, hE, h1⟩ := mem_nhds_iff.1 hD
    exact ⟨E, hE.mem_nhds h1, hE, (hDc.closure_subset_iff.2 hED).trans fun x hx ↦ (hDB hx).2,
      fun a ha b hb c hc ↦ hBA a (hDB (hED ha)).1 b (hDB (hED hb)).1 c (hDB (hED hc)).1⟩
  have hO (n) : O n ∈ 𝓝 1 := (hO' n).1
  have hone (n) : 1 ∈ O n := mem_of_mem_nhds (hO n)
  have hcl (n) : closure (O (n + 1)) ⊆ O n := (hO' n).2.2.1
  have hmul₃ (n) : ∀ a ∈ O (n + 1), ∀ b ∈ O (n + 1), ∀ c ∈ O (n + 1), a * b * c ∈ O n :=
    (hO' n).2.2.2
  have hmul (n) : ∀ a ∈ O (n + 1), ∀ b ∈ O (n + 1), a * b ∈ O n := fun a ha b hb ↦ by
    simpa using hmul₃ n a ha b hb 1 (hone _)
  have hanti : Antitone O := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hcl n)
  have hu (n) : ∃ u ∈ O n, u⁻¹ ∉ O 0 := by
    by_contra! h
    exact hWi (mem_of_superset (hO n) h)
  choose u hu huW using hu
  let s : ℕ → G := fun n ↦ Nat.rec (motive := fun _ ↦ G) 1 (fun n g ↦ g * u (n + 1)) n
  have hs (n) : s (n + 1) = s n * u (n + 1) := rfl
  have tail {k n : ℕ} (hkn : k ≤ n) : ∀ o ∈ O n, (s k)⁻¹ * s n * o ∈ O k := by
    induction n, hkn using Nat.le_induction with
    | base => simp
    | succ n _ ih =>
      intro o ho
      have := ih _ (hmul n _ (hu _) o ho)
      rwa [show (s k)⁻¹ * s n * (u (n + 1) * o) = (s k)⁻¹ * s (n + 1) * o by rw [hs]; group]
        at this
  have hOo (n) : IsOpen (O (n + 1)) := (hO' n).2.1
  obtain ⟨x, hx⟩ := exists_cluster h2 (U := fun n ↦ ⋃ m ≥ n, {g | (s (m + 1))⁻¹ * g ∈ O (m + 1)})
    (fun m n hmn ↦ iUnion_mono fun k ↦ iUnion_mono' fun hk ↦ ⟨hmn.trans hk, subset_rfl⟩)
    fun n ↦ ⟨isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦
      (hOo m).preimage (continuous_const_mul _),
      s (n + 1), mem_iUnion₂.2 ⟨n, le_rfl, by simpa using hone _⟩⟩
  obtain ⟨y, hy⟩ := exists_cluster h2 (U := fun n ↦ ⋃ m ≥ n, {g | g * s (m + 1) ∈ O (m + 1)})
    (fun m n hmn ↦ iUnion_mono fun k ↦ iUnion_mono' fun hk ↦ ⟨hmn.trans hk, subset_rfl⟩)
    fun n ↦ ⟨isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦
      (hOo m).preimage (continuous_mul_const _),
      (s (n + 1))⁻¹, mem_iUnion₂.2 ⟨n, le_rfl, by simpa using hone _⟩⟩
  have hx' (k) : (s (k + 1))⁻¹ * x ∈ O k := by
    obtain ⟨p, hp, hpx⟩ := (hx k _ (hO (k + 1))).1
    obtain ⟨m, hm, ho⟩ := mem_iUnion₂.1 hpx
    have := hmul k _ (tail (Nat.succ_le_succ hm) _ ho) p hp
    rwa [show (s (k + 1))⁻¹ * s (m + 1) * ((s (m + 1))⁻¹ * (x * p⁻¹)) * p = (s (k + 1))⁻¹ * x
      by group] at this
  have hy' (k) : ∃ m, ∀ n ≥ m, y * s n ∈ O k := by
    obtain ⟨p, hp, hpy⟩ := (hy k _ (hO (k + 1))).2
    obtain ⟨m, hm, ho⟩ := mem_iUnion₂.1 hpy
    refine ⟨m + 1, fun n hn ↦ ?_⟩
    have h3 := tail hn 1 (hone n)
    have h4 := hanti (Nat.succ_le_succ hm)
    have := hmul₃ k p hp _ (h4 ho) _ (h4 h3)
    rwa [show p * (p⁻¹ * y * s (m + 1)) * ((s (m + 1))⁻¹ * s n * 1) = y * s n by group] at this
  have hyx (k) : y * x ∈ O k := by
    obtain ⟨m, hm⟩ := hy' (k + 1)
    have h3 := hm (max m (k + 1) + 1) (by omega)
    have h4 := hanti (le_max_right m (k + 1)) (hx' (max m (k + 1)))
    have := hmul k _ h3 _ h4
    rwa [mul_assoc, mul_inv_cancel_left] at this
  have hyx' := inv_mem_iInter h2 hO hcl hmul hyx 1
  obtain ⟨m, hm⟩ := hy' 1
  have h3 := hanti (le_max_right m 1) (hx' (max m 1))
  have := hmul₃ 0 _ h3 _ hyx' _ (hm (max m 1) (le_max_left _ _))
  refine huW (max m 1 + 1) ?_
  rwa [show (s (max m 1 + 1))⁻¹ * x * (y * x)⁻¹ * (y * s (max m 1)) = (u (max m 1 + 1))⁻¹ by
    rw [hs]; group] at this

private theorem isTopologicalGroup [RegularSpace G] (h2 : IsTwoPseudocompact G) :
    IsTopologicalGroup G where
  continuous_inv := by
    refine continuous_iff_continuousAt.2 fun x ↦ ?_
    have h1 : Tendsto (fun y ↦ x⁻¹ * y) (𝓝 x) (𝓝 1) := by
      simpa using (continuous_const_mul x⁻¹).tendsto x
    have h3 := ((tendsto_inv h2).comp h1).mul_const x⁻¹
    rw [one_mul] at h3
    exact h3.congr fun y ↦ by simp

end Regular

/-! ### Topological groups in which decreasing sequences of open sets have cluster points -/

section Feeble

variable {N : Type} [Group N] [TopologicalSpace N] [IsTopologicalGroup N]

/-- Every decreasing sequence of nonempty open sets has a common cluster point. -/
private def Feeble (N : Type) [TopologicalSpace N] : Prop :=
  ∀ U : ℕ → Set N, Antitone U → (∀ n, IsOpen (U n) ∧ (U n).Nonempty) → ∃ x, ∀ n, x ∈ closure (U n)

private theorem feeble (h : IsTwoPseudocompact N) : Feeble N := fun U hU hU' ↦ by
  obtain ⟨x, hx⟩ := h.2 U hU fun n ↦
    ⟨⟨_, (hU' n).1.preimage continuous_inv, by ext; simp⟩, (hU' n).2⟩
  exact ⟨x, mem_iInter.1 hx⟩

private theorem exists_symm {J : Set N} (hJ : J ∈ 𝓝 1) : ∃ V ∈ 𝓝 (1 : N), IsOpen V ∧
    (∀ a ∈ V, a⁻¹ ∈ V) ∧ ∀ a ∈ V, ∀ b ∈ V, a * b ∈ J := by
  obtain ⟨B, hB, hBo, hBJ⟩ := exists_nhds_mul hJ
  refine ⟨B ∩ (fun g ↦ g⁻¹) ⁻¹' B, inter_mem hB (inv_mem_nhds_one N hB),
    hBo.inter (hBo.preimage continuous_inv), fun a ha ↦ ⟨ha.2, ?_⟩,
    fun a ha b hb ↦ hBJ a ha.1 b hb.1⟩
  rw [mem_preimage, inv_inv]
  exact ha.1

/-- The group is precompact. -/
private theorem exists_finset (hN : Feeble N) {J : Set N} (hJ : J ∈ 𝓝 1) :
    ∃ F : Finset N, ∀ a, ∃ b ∈ F, b⁻¹ * a ∈ J := by
  by_contra! h
  obtain ⟨B, hB, -, hBs, hBJ⟩ := exists_symm hJ
  obtain ⟨V, hV, hVo, hVs, hVB⟩ := exists_symm hB
  classical
  obtain ⟨x, hx⟩ := exists_seq_of_forall_finset_exists (P := fun _ : N ↦ True)
    (r := fun b a ↦ b⁻¹ * a ∉ J) fun F _ ↦ by
      obtain ⟨a, ha⟩ := h F
      exact ⟨a, trivial, ha⟩
  obtain ⟨z, hz⟩ := hN (fun n ↦ ⋃ m ≥ n, {g | (x m)⁻¹ * g ∈ V})
    (fun m n hmn ↦ iUnion_mono fun k ↦ iUnion_mono' fun hk ↦ ⟨hmn.trans hk, subset_rfl⟩)
    fun n ↦ ⟨isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ hVo.preimage (continuous_const_mul _),
      x n, mem_iUnion₂.2 ⟨n, le_rfl, by simpa using mem_of_mem_nhds hV⟩⟩
  have hz' : {g | z⁻¹ * g ∈ V} ∈ 𝓝 z :=
    (continuous_const_mul z⁻¹).continuousAt.preimage_mem_nhds (by simpa using hV)
  have key (n) : ∃ m ≥ n, (x m)⁻¹ * z ∈ B := by
    obtain ⟨y, hy, hyn⟩ := mem_closure_iff_nhds.1 (hz n) _ hz'
    obtain ⟨m, hm, hym⟩ := mem_iUnion₂.1 hyn
    have := hVB _ hym _ (hVs _ hy)
    exact ⟨m, hm, by simpa [mul_assoc] using this⟩
  obtain ⟨m, -, hm⟩ := key 0
  obtain ⟨n, hn, hn'⟩ := key (m + 1)
  have := hBJ _ hm _ (hBs _ hn')
  refine hx.2 m n hn ?_
  rwa [show (x m)⁻¹ * z * ((x n)⁻¹ * z)⁻¹ = (x m)⁻¹ * x n by group] at this

/-- The group is balanced. -/
private theorem exists_balanced (hN : Feeble N) {J : Set N} (hJ : J ∈ 𝓝 1) :
    ∃ V ∈ 𝓝 (1 : N), ∀ a, ∀ j ∈ V, a⁻¹ * j * a ∈ J := by
  obtain ⟨K, hK, hKJ⟩ : ∃ K ∈ 𝓝 (1 : N), ∀ a ∈ K, ∀ b ∈ K, a⁻¹ * b * a ∈ J := by
    have h : Tendsto (fun p : N × N ↦ p.1⁻¹ * p.2 * p.1) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
      have : Continuous fun p : N × N ↦ p.1⁻¹ * p.2 * p.1 := by fun_prop
      simpa [nhds_prod_eq] using this.tendsto (1, 1)
    obtain ⟨K, hK, hKJ⟩ := mem_prod_same_iff.1 (h hJ)
    exact ⟨K, hK, fun a ha b hb ↦ hKJ (mk_mem_prod ha hb)⟩
  obtain ⟨F, hF⟩ := exists_finset hN hK
  refine ⟨⋂ b ∈ F, {j | b⁻¹ * j * b ∈ K}, (biInter_finset_mem F).2 fun b _ ↦ ?_, fun a j hj ↦ ?_⟩
  · have : Continuous fun j : N ↦ b⁻¹ * j * b := by fun_prop
    exact this.continuousAt.preimage_mem_nhds (by simpa using hK)
  · obtain ⟨b, hb, hba⟩ := hF a
    have := hKJ _ hba _ (mem_iInter₂.1 hj b hb)
    rwa [show (b⁻¹ * a)⁻¹ * (b⁻¹ * j * b) * (b⁻¹ * a) = a⁻¹ * j * a by group] at this

variable {J : ℕ → Set N}

private theorem closure_subset {A B : Set N} (hB : B ∈ 𝓝 1) (hs : ∀ a ∈ B, a⁻¹ ∈ B)
    (h : ∀ a ∈ B, ∀ b ∈ B, a * b ∈ A) : closure B ⊆ A := fun x hx ↦ by
  have h1 : {g | x⁻¹ * g ∈ B} ∈ 𝓝 x :=
    (continuous_const_mul x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hB)
  obtain ⟨y, hy, hyB⟩ := mem_closure_iff_nhds.1 hx _ h1
  simpa using h y hyB _ (hs _ hy)

/-- Some member of the sequence is contained in the product of the intersection and `V`. -/
private theorem exists_subset_mul (hN : Feeble N) (hJ : ∀ n, J n ∈ 𝓝 1) (hJo : ∀ n, IsOpen (J n))
    (hJs : ∀ n, ∀ a ∈ J n, a⁻¹ ∈ J n) (hJm : ∀ n, ∀ a ∈ J (n + 1), ∀ b ∈ J (n + 1), a * b ∈ J n)
    {V : Set N} (hV : V ∈ 𝓝 1) : ∃ k, ∀ z ∈ J k, ∃ μ, (∀ n, μ ∈ J n) ∧ ∃ j ∈ V, z = μ * j := by
  have hcl (n) : closure (J (n + 1)) ⊆ J n := closure_subset (hJ _) (hJs _) (hJm n)
  have hanti : Antitone J := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hcl n)
  obtain ⟨B, hB, -, hBs, hBV⟩ := exists_symm hV
  let S : Set N := {g | ∃ μ, (∀ n, μ ∈ J n) ∧ ∃ j ∈ B, g = μ * j}
  have hS (x) (hx : x ∈ closure S) : ∃ μ, (∀ n, μ ∈ J n) ∧ ∃ j ∈ V, x = μ * j := by
    have h1 : {g | x⁻¹ * g ∈ B} ∈ 𝓝 x :=
      (continuous_const_mul x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hB)
    obtain ⟨_, hy, μ, hμ, j, hj, rfl⟩ := mem_closure_iff_nhds.1 hx _ h1
    refine ⟨μ, hμ, _, hBV _ hj _ (hBs _ hy), by group⟩
  by_contra! h
  obtain ⟨z, hz⟩ := hN (fun n ↦ J n \ closure S)
    (fun m n hmn ↦ sdiff_subset_sdiff_left (hanti hmn)) fun n ↦
      ⟨(hJo n).sdiff isClosed_closure, by
        obtain ⟨x, hx, hx'⟩ := h n
        exact ⟨x, hx, fun h' ↦ by
          obtain ⟨μ, hμ, j, hj, h''⟩ := hS x h'
          exact hx' μ hμ j hj h''⟩⟩
  have hzJ (n) : z ∈ J n := hcl n (closure_mono sdiff_subset (hz (n + 1)))
  have h1 : {g | z⁻¹ * g ∈ B} ∈ 𝓝 z :=
    (continuous_const_mul z⁻¹).continuousAt.preimage_mem_nhds (by simpa using hB)
  obtain ⟨y, hy, hyn⟩ := mem_closure_iff_nhds.1 (hz 0) _ h1
  exact hyn.2 (subset_closure ⟨z, hzJ, _, hy, by group⟩)

/-- An ultrafilter has a limit point with respect to the sequence. -/
private theorem exists_limit (hN : Feeble N) (hJ : ∀ n, J n ∈ 𝓝 1) (hJo : ∀ n, IsOpen (J n))
    (hJs : ∀ n, ∀ a ∈ J n, a⁻¹ ∈ J n) (hJm : ∀ n, ∀ a ∈ J (n + 1), ∀ b ∈ J (n + 1), a * b ∈ J n)
    (𝒰 : Ultrafilter N) : ∃ y, ∀ k, ∀ A ∈ 𝒰, ∃ a ∈ A, y * a⁻¹ ∈ J k := by
  have hcl (n) : closure (J (n + 1)) ⊆ J n := closure_subset (hJ _) (hJs _) (hJm n)
  have hanti : Antitone J := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hcl n)
  have h1 (k) : ∃ b : N, {a | a * b ∈ J k} ∈ 𝒰 := by
    obtain ⟨F, hF⟩ := exists_finset hN (hJ k)
    have h2 : (⋃ b ∈ (F : Set N), {a : N | a * b ∈ J k}) ∈ 𝒰 := by
      refine univ_mem' fun a ↦ ?_
      obtain ⟨b, hb, hba⟩ := hF a⁻¹
      have := hJs k _ hba
      rw [mul_inv_rev, inv_inv, inv_inv] at this
      exact mem_iUnion₂.2 ⟨b, hb, this⟩
    obtain ⟨b, -, hb⟩ := (Ultrafilter.finite_biUnion_mem_iff F.finite_toSet).1 h2
    exact ⟨b, hb⟩
  choose b hb using h1
  obtain ⟨y, hy⟩ := hN (fun n ↦ ⋂ k ∈ Iic n, {a | a * b k ∈ J k})
    (fun m n hmn ↦ biInter_subset_biInter_left (Iic_subset_Iic.2 hmn)) fun n ↦
      ⟨(finite_Iic n).isOpen_biInter fun k _ ↦ (hJo k).preimage (continuous_mul_const _),
        𝒰.nonempty_of_mem ((biInter_mem (finite_Iic n)).2 fun k _ ↦ hb k)⟩
  refine ⟨y, fun k A hA ↦ ?_⟩
  obtain ⟨a, haA, ha⟩ := 𝒰.nonempty_of_mem (inter_mem hA (hb (k + 2)))
  have h2 : y * b (k + 2) ∈ closure (J (k + 2)) := by
    refine map_mem_closure (f := (· * b (k + 2))) (continuous_mul_const _) (hy (k + 2))
      fun c hc ↦ ?_
    exact mem_iInter₂.1 hc (k + 2) (mem_Iic.2 le_rfl)
  refine ⟨a, haA, ?_⟩
  have := hJm k _ (hcl _ h2) _ (hJs _ _ (hanti (Nat.le_succ (k + 1)) ha))
  rwa [show y * b (k + 2) * (a * b (k + 2))⁻¹ = y * a⁻¹ by group] at this

end Feeble

/-! ### The extension -/

/-- TBE-OP-4586: 2-pseudocompactness is a three-space property in the class of regular
paratopological groups. -/
public theorem op4586 : TkachenkoTwoPseudocompactThreeSpaceRegularParatop := by
  intro G Q _ _ _ _ N π hG _ _ hQ hπ hπo hπs hker _ hN hQ2
  have : ContinuousMul G := ⟨hG⟩
  have : ContinuousMul Q := ⟨hQ⟩
  have : ContinuousMul N := N.toSubmonoid.continuousMul
  have : IsTopologicalGroup N := isTopologicalGroup hN
  have hf := feeble hN
  refine isTwoPseudocompact_of fun U hU hU' ↦ ?_
  choose u hu using fun n ↦ (hU' n).2
  have h1 (n) : ∃ O ∈ 𝓝 (1 : G), IsOpen O ∧ ∀ a ∈ O, ∀ b ∈ O, u n * (a * b) ∈ U n := by
    have : {g | u n * g ∈ U n} ∈ 𝓝 1 := (continuous_const_mul (u n)).continuousAt.preimage_mem_nhds
      (by simpa using (hU' n).1.mem_nhds (hu n))
    exact exists_nhds_mul this
  choose O hO hOo hOU using h1
  -- the point `x₀`
  let U' (n : ℕ) : Set G := ⋃ m ≥ n, {g | (u m)⁻¹ * g ∈ O m}
  obtain ⟨q, hq⟩ := exists_cluster hQ2 (U := fun n ↦ π '' U' n)
    (fun m n hmn ↦ image_mono (iUnion_mono fun k ↦ iUnion_mono' fun hk ↦
      ⟨hmn.trans hk, subset_rfl⟩)) fun n ↦
      ⟨hπo _ (isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦
        (hOo m).preimage (continuous_const_mul _)),
        Nonempty.image _ ⟨u n, mem_iUnion₂.2 ⟨n, le_rfl, by simpa using mem_of_mem_nhds (hO n)⟩⟩⟩
  obtain ⟨x₀, rfl⟩ := hπs q
  let A (i : ℕ × {P : Set G // P ∈ 𝓝 1}) : Set N :=
    {ν | ∃ m ≥ i.1, ∃ o ∈ O m, ∃ p ∈ i.2.val, x₀ * ν = u m * o * p}
  have hA (i) : (A i).Nonempty := by
    obtain ⟨_, ⟨p, hp, rfl⟩, g, hg, hgx⟩ :=
      (hq i.1 (π '' i.2.val) (map_one π ▸ hπo.image_mem_nhds i.2.property)).1
    obtain ⟨m, hm, ho⟩ := mem_iUnion₂.1 hg
    refine ⟨⟨x₀⁻¹ * (g * p), (hker _).2 ?_⟩, m, hm, _, ho, p, hp, by group⟩
    rw [map_mul, map_mul, hgx, map_inv]
    group
  have hAa {i j} (h1 : i.1 ≤ j.1) (h2 : j.2.val ⊆ i.2.val) : A j ⊆ A i := by
    rintro ν ⟨m, hm, o, ho, p, hp, h⟩
    exact ⟨m, h1.trans hm, o, ho, p, h2 hp, h⟩
  have : (⨅ i, 𝓟 (A i)).NeBot := by
    have : Nonempty (ℕ × {P : Set G // P ∈ 𝓝 1}) := ⟨(0, ⟨univ, univ_mem⟩)⟩
    refine iInf_neBot_of_directed' (fun i j ↦ ?_) fun i ↦ principal_neBot_iff.2 (hA i)
    refine ⟨(max i.1 j.1, ⟨i.2.val ∩ j.2.val, inter_mem i.2.property j.2.property⟩), ?_, ?_⟩
    · exact principal_mono.2 (hAa (le_max_left _ _) inter_subset_left)
    · exact principal_mono.2 (hAa (le_max_right _ _) inter_subset_right)
  let 𝒰 := Ultrafilter.of (⨅ i, 𝓟 (A i))
  have h𝒰 (i) : A i ∈ 𝒰 := Ultrafilter.of_le _ (mem_iInf_of_mem i (mem_principal_self _))
  -- the sequence `J`
  let E (m : ℕ) : Set N := {ν | (u m)⁻¹ * x₀ * ν * ((u m)⁻¹ * x₀)⁻¹ ∈ O m}
  have hE (m) : E m ∈ 𝓝 1 := by
    have h2 : Continuous fun ν : N ↦ (u m)⁻¹ * x₀ * ν * ((u m)⁻¹ * x₀)⁻¹ :=
      (continuous_const.mul continuous_subtypeVal).mul continuous_const
    exact h2.continuousAt.preimage_mem_nhds (by simpa using hO m)
  obtain ⟨J, -, hJ⟩ := exists_seq (P := fun J : Set N ↦ J ∈ 𝓝 1)
    (R := fun n J J' ↦ (IsOpen J' ∧ (∀ a ∈ J', a⁻¹ ∈ J') ∧ J' ⊆ E n) ∧
      ∀ a ∈ J', ∀ b ∈ J', a * b ∈ J) (univ_mem (f := 𝓝 (1 : N))) fun n J hJ ↦ by
    obtain ⟨V, hV, hVo, hVs, hVJ⟩ := exists_symm (inter_mem hJ (hE n))
    refine ⟨V, hV, ⟨hVo, hVs, fun a ha ↦ ?_⟩, fun a ha b hb ↦ (hVJ a ha b hb).1⟩
    simpa using (hVJ a ha 1 (mem_of_mem_nhds hV)).2
  have hJ1 (n) : J (n + 1) ∈ 𝓝 1 := (hJ _).1
  have hJ2 (n) : IsOpen (J (n + 1)) := (hJ n).2.1.1
  have hJ3 (n) : ∀ a ∈ J (n + 1), a⁻¹ ∈ J (n + 1) := (hJ n).2.1.2.1
  have hJ4 (n) : ∀ a ∈ J (n + 1 + 1), ∀ b ∈ J (n + 1 + 1), a * b ∈ J (n + 1) := (hJ (n + 1)).2.2
  obtain ⟨y, hy⟩ := exists_limit (J := fun n ↦ J (n + 1)) hf hJ1 hJ2 hJ3 hJ4 𝒰
  refine ⟨x₀ * y, fun n P hP ↦ ?_⟩
  obtain ⟨P', hP', -, hPP⟩ := exists_nhds_mul hP
  obtain ⟨V, hV, hVP⟩ := exists_balanced hf (J := {j : N | (j : G) ∈ P'})
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds (by simpa using hP'))
  obtain ⟨k, hk⟩ := exists_subset_mul (J := fun n ↦ J (n + 1)) hf hJ1 hJ2 hJ3 hJ4 hV
  obtain ⟨a, ⟨m, hm, o, ho, p, hp, hx⟩, ha⟩ := hy k _ (h𝒰 (n, ⟨P', hP'⟩))
  obtain ⟨μ, hμ, j, hj, hya⟩ := hk _ ha
  refine ⟨p * (a⁻¹ * j * a : N), hPP p hp _ (hVP a j hj), hU hm ?_⟩
  have h2 := hOU m _ ((hJ m).2.1.2.2 (hμ m)) o ho
  have h3 : y = μ * j * a := by rw [← hya, inv_mul_cancel_right]
  have h4 : (o : G) = (u m)⁻¹ * x₀ * a * p⁻¹ := by
    rw [mul_assoc (u m)⁻¹, hx]
    group
  convert h2 using 1
  rw [h3, h4]
  push_cast
  group

end TopologyByExample.OpenProblems.Resolved.TwoPseudocompactRegular
