/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeriodicFrequencies
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Countable approximation along finite samples

Suppose a family of continuous functions on a compact space has only
finitely many distinguishable points per fibre of a second-countable factor,
with a uniform finite bound. Then the functions admit countable approximating
families in the eventual mean over samples with convergent frequencies
in the factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups.AbelianOrbit

open Filter
open scoped BigOperators

variable {X G H M L R : Type*}

section Graphs

variable [TopologicalSpace X] [CompactSpace X] [TopologicalSpace L] [T2Space L]
  [SecondCountableTopology L]

private theorem graph_approximation [Nonempty G] (q : X → L) (hq : Continuous q)
    (u : G → X → ℝ) (hu : ∀ g, Continuous (u g))
    (hu1 : ∀ g x, u g x ∈ Icc (0 : ℝ) 1) (A : Set X) (hA : IsClosed A) {δ : ℝ} :
    ∃ S : Set G, S.Countable ∧ ∀ g : G,
      (∀ x ∈ A, ∀ y ∈ A, q x = q y → dist (u g x) (u g y) < δ) →
        ∃ b ∈ S, ∀ x ∈ A, dist (u g x) (u b x) < δ := by
  classical
  obtain ⟨B, -, htest⟩ := exists_open_tests (L × ℝ)
  let P (j : Finset ℕ) (b : G) := ∀ x ∈ A, (q x, u b x) ∈ B j
  have ex (j : Finset ℕ) : ∃ b, (∃ c, P j c) → P j b := by
    by_cases h : ∃ c, P j c
    · exact ⟨_, fun _ ↦ h.choose_spec⟩
    · exact ⟨Classical.arbitrary _, fun h' ↦ (h h').elim⟩
  choose b hb using ex
  refine ⟨range b, countable_range _, fun g hg ↦ ?_⟩
  let D := {z : X × Icc (0 : ℝ) 1 | z.1 ∈ A ∧ δ ≤ dist (u g z.1) (z.2 : ℝ)}
  have hd : IsClosed D := (hA.preimage continuous_fst).inter
    (isClosed_le continuous_const (((hu g).comp continuous_fst).dist
      (continuous_subtypeVal.comp continuous_snd)))
  let bad := (fun z : X × Icc (0 : ℝ) 1 ↦ (q z.1, (z.2 : ℝ))) '' D
  have hbad : IsClosed bad := (hd.isCompact.image
    ((hq.comp continuous_fst).prodMk (continuous_subtypeVal.comp continuous_snd))).isClosed
  let C := (fun x ↦ (q x, u g x)) '' A
  have hc : IsCompact C := hA.isCompact.image (hq.prodMk (hu g))
  have hsub : C ⊆ badᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨⟨y, z⟩, ⟨hy, hdist⟩, heq⟩
    obtain ⟨hqx, hu'⟩ := Prod.mk.inj heq
    have he := hg y hy x hx hqx
    rw [← hu'] at he
    exact he.not_ge hdist
  obtain ⟨j, hj, hj'⟩ := htest _ _ hc hbad.isOpen_compl hsub
  refine ⟨b j, mem_range_self _, fun x hx ↦ ?_⟩
  have hp := hb j ⟨g, fun y hy ↦ hj (mem_image_of_mem _ hy)⟩
  by_contra! hge
  exact hj' (hp x hx) ⟨(x, ⟨_, hu1 (b j) x⟩), ⟨hx, hge⟩, rfl⟩

end Graphs
private def ambiguity (p : X → M) (u : G → X → ℝ) (g : ℕ → G) (δ : ℝ) (i : ℕ) : Set M :=
  {z | ∃ x y, p x = z ∧ p y = z ∧ (∀ j < i, u (g j) x = u (g j) y) ∧
    δ ≤ dist (u (g i) x) (u (g i) y)}

private theorem compact_ambiguity [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace M] [T2Space M] (p : X → M) (hp : Continuous p)
    (u : G → X → ℝ) (hu : ∀ a, Continuous (u a)) (g : ℕ → G) (δ : ℝ) (i : ℕ) :
    IsCompact (ambiguity p u g δ i) := by
  let D := {z : X × X | p z.1 = p z.2 ∧
    (∀ j < i, u (g j) z.1 = u (g j) z.2) ∧ δ ≤ dist (u (g i) z.1) (u (g i) z.2)}
  have hd : IsClosed D := by
    simp only [D, ofPred_and, ofPred_forall]
    refine (isClosed_eq (hp.comp continuous_fst) (hp.comp continuous_snd)).inter
      (IsClosed.inter ?_ (isClosed_le continuous_const
        (((hu _).comp continuous_fst).dist ((hu _).comp continuous_snd))))
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((hu _).comp continuous_fst) ((hu _).comp continuous_snd)
  have he : ambiguity p u g δ i = (p ∘ Prod.fst) '' D := by
    ext z
    constructor
    · rintro ⟨x, y, rfl, hy, hprev, hdist⟩
      exact ⟨(x, y), ⟨hy.symm, hprev, hdist⟩, rfl⟩
    · rintro ⟨⟨x, y⟩, ⟨hy, hprev, hdist⟩, rfl⟩
      exact ⟨x, y, rfl, hy.symm, hprev, hdist⟩
  rw [he]
  exact hd.isCompact.image (hp.comp continuous_fst)

open Classical in
private theorem ambiguity_bound [Fintype R] (c : X → R)
    (p : X → M) (u : G → X → ℝ)
    (hsep : ∀ x y, c x = c y → p x = p y → ∀ a, u a x = u a y)
    (g : ℕ → G) {δ : ℝ} (hδ : 0 < δ) (N : ℕ) (z : M) :
    ((Finset.range N).filter fun i ↦ z ∈ ambiguity p u g δ i).card ≤
      Fintype.card (R × R) := by
  let I := (Finset.range N).filter fun i ↦ z ∈ ambiguity p u g δ i
  have hi (i : I) : z ∈ ambiguity p u g δ i := (Finset.mem_filter.mp i.property).2
  choose x y hx hy hp hd using hi
  have hne (i j : I) (hij : i.val < j.val) :
      (c (x i), c (y i)) ≠ (c (x j), c (y j)) := by
    intro h
    have he := (hsep _ _ (congrArg Prod.fst h) ((hx i).trans (hx j).symm) (g i)).trans
      ((hp j _ hij).trans (hsep _ _ (congrArg Prod.snd h) ((hy i).trans (hy j).symm) (g i)).symm)
    exact (dist_pos.mp (hδ.trans_le (hd i))) he
  have hinj : Function.Injective (fun i : I ↦ (c (x i), c (y i))) := by
    intro i j h
    rcases lt_trichotomy i.val j.val with hlt | he | hgt
    · exact (hne i j hlt h).elim
    · exact Subtype.ext he
    · exact (hne j i hgt h.symm).elim
  simpa only [Fintype.card_coe] using Fintype.card_le_of_injective _ hinj
private theorem eventual_approximation (F : ℕ → Finset H) (hne : ∀ n, (F n).Nonempty)
    (x : H → X) (p : X → M) (U : Set M) {a ε : ℝ}
    (ha : Tendsto (fun n ↦ frequency (F n) (p ∘ x) U) atTop (𝓝 a))
    (hlt : a < ε / 2)
    (v w : X → ℝ) (hv : ∀ y, v y ∈ Icc (0 : ℝ) 1) (hw : ∀ y, w y ∈ Icc (0 : ℝ) 1)
    (hε : 0 < ε) (hclose : ∀ y, p y ∉ U → dist (v y) (w y) < ε / 2) :
    ∀ᶠ n in atTop, (𝔼 h ∈ F n, dist (v (x h)) (w (x h))) ≤ ε := by
  filter_upwards [ha.eventually (gt_mem_nhds hlt)] with n hn
  calc
    _ ≤ 𝔼 h ∈ F n, (ε / 2 + U.indicator (fun _ ↦ (1 : ℝ)) (p (x h))) := by
      refine Finset.expect_le_expect fun h _ ↦ ?_
      by_cases hm : p (x h) ∈ U
      · rw [indicator_of_mem hm, Real.dist_eq, abs_le]
        obtain ⟨hl, hr⟩ := hv (x h)
        obtain ⟨hl', hr'⟩ := hw (x h)
        constructor <;> linarith
      · rw [indicator_of_notMem hm, add_zero]
        exact (hclose _ hm).le
    _ = ε / 2 + frequency (F n) (p ∘ x) U := by
      rw [Finset.expect_add_distrib, Finset.expect_const (hne n)]
      rfl
    _ ≤ ε := by linarith [show frequency (F n) (p ∘ x) U < ε / 2 from hn]

/-- Continuous observations with uniformly finitely many distinguishable lifts
above a second-countable factor admit countable approximations in mean along
every sequence of finite samples with convergent test frequencies. -/
theorem countable_mean_approximations [Nonempty G] [TopologicalSpace X]
    [CompactSpace X] [TopologicalSpace M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [Finite R] (p : X → M) (hp : Continuous p)
    (u : G → X → ℝ) (hu : ∀ a, Continuous (u a)) (hu1 : ∀ g x, u g x ∈ Icc (0 : ℝ) 1)
    (c : X → R) (hsep : ∀ x y, c x = c y → p x = p y → ∀ a, u a x = u a y)
    (B : Finset ℕ → Set M) (hbo : ∀ j, IsOpen (B j))
    (hB : ∀ D U : Set M, IsCompact D → IsOpen U → D ⊆ U → ∃ j, D ⊆ B j ∧ B j ⊆ U)
    (F : ℕ → Finset H) (hne : ∀ n, (F n).Nonempty) (x : H → X)
    (a : Finset ℕ → ℝ)
    (ha : ∀ j, Tendsto (fun n ↦ frequency (F n) (p ∘ x) (B j)) atTop (𝓝 (a j)))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ S : Set G, S.Countable ∧ ∀ g : G, ∃ b ∈ S, ∀ᶠ n in atTop,
      (𝔼 h ∈ F n, dist (u g (x h)) (u b (x h))) ≤ ε := by
  classical
  let := Fintype.ofFinite R
  by_contra hno
  have hchoose (i : ℕ) (v : Fin i → G) : ∃ g : G, ∀ j, a j < ε / 2 →
      ∃ y z, p y ∉ B j ∧ p y = p z ∧ (∀ k : Fin i, u (v k) y = u (v k) z) ∧
        ε / 2 ≤ dist (u g y) (u g z) := by
    let q (y : X) := (p y, fun k : Fin i ↦ u (v k) y)
    have hq : Continuous q := hp.prodMk (continuous_pi fun _ ↦ hu _)
    choose S hc hs using fun j ↦ graph_approximation q hq u hu hu1
      ((p ⁻¹' B j)ᶜ) ((hbo j).preimage hp).isClosed_compl (δ := ε / 2)
    by_contra! hfail
    apply hno
    refine ⟨⋃ j, S j, countable_iUnion hc, fun g ↦ ?_⟩
    obtain ⟨j, hj, hgj⟩ := hfail g
    obtain ⟨b, hb, hclose⟩ := hs j g fun y hy z _ hyz ↦ hgj y z hy
      (congrArg Prod.fst hyz) (congrFun (congrArg Prod.snd hyz))
    exact ⟨b, mem_iUnion.mpr ⟨j, hb⟩, eventual_approximation F hne x p _ (ha j) hj
      _ _ (hu1 g) (hu1 b) hε hclose⟩
  choose t ht using hchoose
  let step (n : ℕ) (w : ∀ i, i < n → G) := t n (fun k ↦ w k k.isLt)
  let g := Nat.strongRec (motive := fun _ ↦ G) step
  have hg (n : ℕ) : g n = t n (fun k ↦ g k.val) := Nat.strongRec_eq ..
  obtain ⟨i, j, hsub, hj⟩ := small_frequency B hB F hne (p ∘ x) a ha
    (ambiguity p u g (ε / 2)) (compact_ambiguity p hp u hu g _) _
    (ambiguity_bound c p u hsep g (half_pos hε)) (half_pos hε)
  obtain ⟨y, z, hy, hyz, hprev, hgap⟩ := ht i (fun k ↦ g k.val) j hj
  rw [← hg i] at hgap
  exact hy (hsub ⟨y, z, rfl, hyz.symm, fun k hk ↦ hprev ⟨k, hk⟩, hgap⟩)

end TopologyByExample.HomeoGroups.AbelianOrbit
