/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.OpenProblems.Resolved.ProfileApproxPermutations
import TopologyByExample.Cardinals.ProductWeight
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A zero-dimensional group of the same weight mapping openly onto a group

Label a dense set by the members of a base and repeat each label as
many times as the weight. Left translation can be approximated by a
permutation of this enlarged discrete set via Schröder–Bernstein.
The resulting group uses only as many coordinates as the weight.

The theorem is due to M. G. Tkachenko (Siberian Math. J. 32 (1991), 477–484,
Theorem 1.1), whose proof uses free topological groups of uniform spaces.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ZeroDimensionalCover

open TopologicalSpace
open scoped Pointwise

open TopologicalGroups
open Cardinal hiding univ

variable {G I X Y : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable [TopologicalSpace X] [TopologicalSpace Y]

private lemma approximate {p : I → G} (hp : DenseRange p)
    (tag : I × I ↪ I) (g : G) (v : Scale G) (n : ℕ) :
    ∃ σ : Equiv.Perm (I × I),
      ∀ d, (g * p d.1)⁻¹ * p (σ d).1 ∈ v.V n := by
  have pick (a : G) : ∃ f : I × I → I × I, Injective f ∧
      ∀ d, (a * p d.1)⁻¹ * p (f d).1 ∈ v.V n := by
    have choose_tag (i : I) : ∃ j : I, (a * p i)⁻¹ * p j ∈ v.V n :=
      hp.exists_mem_open (s := (fun x ↦ (a * p i)⁻¹ * x) ⁻¹' v.V n)
        ((v.opened n).preimage (continuous_const.mul continuous_id))
        ⟨a * p i, by simpa using v.center n⟩
    choose h hh using choose_tag
    exact ⟨fun d ↦ (h d.1, tag d), fun _ _ he ↦ tag.injective (congrArg Prod.snd he),
      fun d ↦ hh d.1⟩
  obtain ⟨f, hf, h₁⟩ := pick g
  obtain ⟨b, hb, h₂⟩ := pick g⁻¹
  obtain ⟨σ, hσ, h⟩ := Embedding.schroeder_bernstein_of_rel hf hb
    (fun x y ↦ (g * p x.1)⁻¹ * p y.1 ∈ v.V n) h₁ (fun y ↦ by
      simpa [mul_inv_rev, mul_assoc] using v.symm n _ (h₂ y))
  exact ⟨Equiv.ofBijective σ hσ, h⟩

omit [IsTopologicalGroup G] in
private lemma labels {B : Set (Set G)} (hb : IsTopologicalBasis B) :
    ∃ p : B → G, DenseRange p ∧ ∃ i, p i = 1 := by
  have pick (i : B) : ∃ x : G, (i.val.Nonempty → x ∈ i.val) ∧ (1 ∈ i.val → x = 1) := by
    by_cases h : 1 ∈ i.val
    · exact ⟨1, fun _ ↦ h, fun _ ↦ rfl⟩
    by_cases h' : i.val.Nonempty
    · exact ⟨h'.choose, fun _ ↦ h'.choose_spec, fun h₁ ↦ (h h₁).elim⟩
    exact ⟨1, fun h₁ ↦ (h' h₁).elim, fun _ ↦ rfl⟩
  choose p hp h₁ using pick
  obtain ⟨W, hw, ho, -⟩ := hb.exists_subset_of_mem_open (mem_univ (1 : G)) isOpen_univ
  refine ⟨p, fun x ↦ mem_closure_iff.mpr ?_, ⟨W, hw⟩, h₁ _ ho⟩
  intro V hv hx
  obtain ⟨U, hu, hm, hs⟩ := hb.exists_subset_of_mem_open hx hv
  exact ⟨_, hs (hp ⟨U, hu⟩ ⟨x, hm⟩), mem_range_self _⟩

private lemma scales {B : Set (Set G)} (hb : IsTopologicalBasis B) :
    ∃ v : B → Scale G, ∀ U ∈ 𝓝 (1 : G), ∃ i, (v i).V 0 ^ 5 ⊆ U := by
  have pick (i : B) : ∃ v : Scale G, 1 ∈ i.val → v.V 0 ^ 5 ⊆ i.val := by
    by_cases h : 1 ∈ i.val
    · obtain ⟨v, hv⟩ := Scale.exists_below ((hb.isOpen i.property).mem_nhds h)
      exact ⟨v, fun _ ↦ hv⟩
    obtain ⟨v, -⟩ := Scale.exists_below (univ_mem : univ ∈ 𝓝 (1 : G))
    exact ⟨v, fun he ↦ (h he).elim⟩
  choose v hv using pick
  refine ⟨v, fun U hu ↦ ?_⟩
  obtain ⟨V, h, h₀, hs⟩ := hb.mem_nhds_iff.mp hu
  exact ⟨⟨V, h⟩, (hv _ h₀).trans hs⟩

private lemma base (X : Type) [TopologicalSpace X] :
    ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = topWeight X := by
  have hn : {κ : Cardinal.{0} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  exact csInf_mem hn

private lemma large [T2Space X] [Infinite X] {B : Set (Set X)} (hb : IsTopologicalBasis B) :
    ℵ₀ ≤ #B := by
  rw [← infinite_iff]
  by_contra! h
  have hi : Injective (fun x : X ↦ {b : B | x ∈ b.val}) := by
    intro x y he
    exact (hb.inseparable_iff.mpr fun U hu ↦ Set.ext_iff.mp he ⟨U, hu⟩).eq
  exact not_finite_iff_infinite.mpr ‹Infinite X› (Finite.of_injective _ hi)

private lemma lower {q : X → Y} (hc : Continuous q) (ho : IsOpenMap q) (hs : Surjective q) :
    topWeight Y ≤ topWeight X := by
  obtain ⟨B, hb, he⟩ := base X
  have h : IsTopologicalBasis (image q '' B) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hu, rfl⟩
      exact ho U (hb.isOpen hu)
    intro y V hy hv
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨W, hw, hx, hi⟩ := hb.exists_subset_of_mem_open hy (hv.preimage hc)
    exact ⟨q '' W, mem_image_of_mem _ hw, mem_image_of_mem _ hx, image_subset_iff.mpr hi⟩
  refine le_trans ?_ (mk_image_le.trans_eq he : #(image q '' B) ≤ _)
  exact csInf_le (OrderBot.bddBelow _) ⟨_, h, rfl⟩

private lemma upper {D H : Type} [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace H] (hi : ℵ₀ ≤ #I) (hw : topWeight X = #I) (hd : #D = #I)
    {e : H → X × (I × ℕ × D → D)} (he : IsEmbedding e) : topWeight H ≤ #I := by
  have hs : IsTopologicalBasis (range (fun x : D ↦ ({x} : Set D))) := by
    simpa only [range, eq_comm] using isTopologicalBasis_singletons D
  have hb : Cardinals.weight D ≤ #I := (Cardinals.weight_le_iff hi).mpr
    ⟨_, hs, mk_range_le.trans_eq hd⟩
  have hj : #(I × ℕ × D) ≤ #I := by
    simp only [mk_prod, lift_id, mk_nat, hd]
    exact (mul_le_mul' le_rfl ((mul_le_mul' hi le_rfl).trans_eq
      (mul_eq_self hi))).trans_eq (mul_eq_self hi)
  have hc : Cardinals.weight (I × ℕ × D → D) ≤ #I := by
    refine (Cardinals.weight_power_le _ _).trans ?_
    rw [lift_id, lift_id]
    exact max_le (max_le hi hj) hb
  obtain ⟨B, hB, h₁⟩ := base X
  obtain ⟨C, hC, h₂⟩ := (Cardinals.weight_le_iff hi).mp hc
  have h := he.isInducing.isTopologicalBasis (hB.prod hC)
  have hH := (Cardinals.weight_le_of_isTopologicalBasis h).trans
    (max_le hi (mk_image_le.trans (mk_image2_le.trans
      ((mul_le_mul' (h₁.trans hw).le h₂).trans_eq (mul_eq_self hi)))))
  exact le_trans (le_max_right ℵ₀ (topWeight H)) hH

/-- Every infinite Hausdorff topological group is the open homomorphic
image of a zero-dimensional Hausdorff group of the same weight. -/
public theorem op0687 : BanakhChobanQuotientOfZeroDimSameWeight := by
  intro G _ _ _ _ _
  obtain ⟨B, hb, hB⟩ := base G
  have hi := large hb
  obtain ⟨p, hp, i₀, h₀⟩ := labels hb
  obtain ⟨v, hv⟩ := scales hb
  have hd : #(B × B) = #B := by rw [mk_prod, lift_id, mul_eq_self hi]
  obtain ⟨tag⟩ := (le_def _ _).mp hd.le
  let D := B × B
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  obtain ⟨H, _, _, q, ht, h₂, hz, hc, ho, hs, c, he⟩ :=
    extension_exists v (fun d : D ↦ p d.1) ⟨(i₀, i₀), h₀⟩ hv
      (fun g i n ↦ approximate hp tag g (v i) (2 * n))
  exact ⟨H, inferInstance, inferInstance, ht, h₂, hz,
    le_antisymm ((upper hi hB.symm hd he).trans_eq hB) (lower hc ho hs),
    q, hc, ho, hs⟩

assert_standard_axioms op0687

end TopologyByExample.OpenProblems.Resolved.ZeroDimensionalCover
