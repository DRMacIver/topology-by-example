/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Maps on a nerve by skeletal induction

Let `𝒩` be a family of finite subsets of a set `J` which contains all subsets of its members. The
simplex of `σ ∈ 𝒩` is the set of all families `t ≥ 0` of real numbers indexed by `J` which vanish
outside `σ` and have sum one over `σ`. Suppose that for every `σ ∈ 𝒩` a class `P σ` of admissible
subsets of a space `Y` is given in such a way that, whenever the faces of `σ` are mapped into
admissible sets, maps of the boundary into the union of these sets extend to maps of the simplex
into an admissible set for `σ`. Then there is a map of the nerve to `Y` which is continuous on
every simplex and maps it into an admissible set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.NerveExtension

open QagtPartQ2 (StdSimplex StdSimplexBoundary)

/-- The simplex of a finite set `σ` of vertices, as a set of functions on all vertices. -/
@[expose] def Simp {J : Type} (σ : Finset J) : Set (J → ℝ) :=
  {t | (∀ j, 0 ≤ t j) ∧ (∀ j ∉ σ, t j = 0) ∧ σ.sum t = 1}

/-- Continuous maps of the boundary of a standard simplex into `W` extend to continuous maps of the
simplex into `G`. -/
@[expose] def Ext {Y : Type} [TopologicalSpace Y] (W G : Set Y) : Prop :=
  ∀ (n : ℕ) (f : StdSimplexBoundary n → Y), Continuous f → (∀ x, f x ∈ W) →
    ∃ g : StdSimplex n → Y, Continuous g ∧ (∀ x, g x ∈ G) ∧
      ∀ x : StdSimplexBoundary n, g x.val = f x

section

variable {J Y : Type}

private theorem mem_of_subset {σ τ : Finset J} {t : J → ℝ} (ht : t ∈ Simp σ)
    (h : ∀ j ∉ τ, t j = 0) : t ∈ Simp τ := by
  classical
  refine ⟨ht.1, h, ?_⟩
  rw [← ht.2.2, Finset.sum_subset (Finset.subset_union_left (s₁ := τ) (s₂ := σ)) fun j _ => h j,
    ← Finset.sum_subset (Finset.subset_union_right (s₁ := τ) (s₂ := σ)) fun j _ => ht.2.1 j]

private theorem nonempty_of_mem {σ : Finset J} {t : J → ℝ} (ht : t ∈ Simp σ) : σ.Nonempty := by
  by_contra! h
  subst h
  simpa using ht.2.2

private theorem isClosed_simp (σ : Finset J) : IsClosed (Simp σ) := by
  have h1 : IsClosed {t : J → ℝ | ∀ w, 0 ≤ t w} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun w => isClosed_le continuous_const (continuous_apply w)
  have h2 : IsClosed {t : J → ℝ | ∀ w ∉ σ, t w = 0} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun w => isClosed_iInter fun _ =>
      isClosed_eq (continuous_apply w) continuous_const
  have h3 : IsClosed {t : J → ℝ | σ.sum t = 1} :=
    isClosed_eq (continuous_finsetSum _ fun w _ => continuous_apply w) continuous_const
  exact h1.inter (h2.inter h3)

private theorem exists_glue [Nonempty Y] (S : Set (Finset J)) (g : Finset J → (J → ℝ) → Y)
    (h : ∀ τ ∈ S, τ.Nonempty → ∀ ρ ⊂ τ, EqOn (g τ) (g ρ) (Simp ρ)) :
    ∃ b : (J → ℝ) → Y, ∀ τ ∈ S, EqOn b (g τ) (Simp τ) := by
  classical
  refine ⟨fun t => if H : ∃ τ ∈ S, t ∈ Simp τ then g H.choose t else Classical.arbitrary Y,
    fun τ hτ t ht => ?_⟩
  have H : ∃ τ ∈ S, t ∈ Simp τ := ⟨τ, hτ, ht⟩
  have h1 (ρ : Finset J) (hρ : ρ ∈ S) (hρ' : t ∈ Simp ρ) (π : Finset J) (hπ : t ∈ Simp π) :
      g ρ t = g (ρ ∩ π) t := by
    have h2 : t ∈ Simp (ρ ∩ π) := mem_of_subset ht fun j hj => by
      by_cases h3 : j ∈ ρ
      · exact hπ.2.1 j fun h4 => hj (Finset.mem_inter.mpr ⟨h3, h4⟩)
      · exact hρ'.2.1 j h3
    rcases (Finset.inter_subset_left (s₁ := ρ) (s₂ := π)).eq_or_ssubset with h3 | h3
    · rw [h3]
    · exact h ρ hρ (nonempty_of_mem hρ') _ h3 h2
  simp only [dite_eq_left H]
  rw [h1 _ H.choose_spec.1 H.choose_spec.2 τ ht, h1 τ hτ ht _ H.choose_spec.2,
    Finset.inter_comm]

variable [TopologicalSpace Y]

private theorem exists_step [DecidableEq J] [Nonempty Y] (P : Finset J → Set Y → Prop)
    (σ : Finset J)
    (h0 : ∀ j, σ = {j} → ∃ G, P σ G ∧ G.Nonempty)
    (h1 : 2 ≤ σ.card → ∀ G : J → Set Y, (∀ j ∈ σ, P (σ.erase j) (G j)) →
      ∃ W G', P σ G' ∧ (∀ j ∈ σ, G j ⊆ W) ∧ Ext W G')
    (g : Finset J → (J → ℝ) → Y) (hσ : σ.Nonempty)
    (hg : ∀ τ ⊂ σ, τ.Nonempty → ContinuousOn (g τ) (Simp τ) ∧
      (∃ G, P τ G ∧ MapsTo (g τ) (Simp τ) G) ∧ ∀ ρ ⊂ τ, EqOn (g τ) (g ρ) (Simp ρ)) :
    ∃ g' : (J → ℝ) → Y, ContinuousOn g' (Simp σ) ∧
      (∃ G, P σ G ∧ MapsTo g' (Simp σ) G) ∧ ∀ ρ ⊂ σ, EqOn g' (g ρ) (Simp ρ) := by
  classical
  obtain ⟨n, hn⟩ : ∃ n, σ.card = n + 1 := ⟨σ.card - 1, by have := hσ.card_pos; lia⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn0
  · obtain ⟨j, hj⟩ := Finset.card_eq_one.mp hn
    obtain ⟨G, hG, y, hy⟩ := h0 j hj
    refine ⟨fun _ => y, continuousOn_const, ⟨G, hG, fun _ _ => hy⟩, fun ρ hρ t ht => ?_⟩
    have := Finset.card_lt_card hρ
    have := (nonempty_of_mem ht).card_pos
    lia
  have he {j : J} (hj : j ∈ σ) : (σ.erase j).Nonempty := by
    rw [← Finset.card_pos, Finset.card_erase_of_mem hj]
    lia
  have hG (j : J) : ∃ G, j ∈ σ → P (σ.erase j) G ∧ MapsTo (g (σ.erase j)) (Simp (σ.erase j)) G := by
    by_cases hj : j ∈ σ
    · obtain ⟨-, ⟨G, hG⟩, -⟩ := hg _ (Finset.erase_ssubset hj) (he hj)
      exact ⟨G, fun _ => hG⟩
    · exact ⟨∅, fun h => absurd h hj⟩
  choose G hG using hG
  obtain ⟨W, G', hG', hW, hext⟩ := h1 (by lia) G fun j hj => (hG j hj).1
  obtain ⟨b, hb⟩ := exists_glue {τ | τ ⊂ σ} g fun τ hτ hτ' => (hg τ hτ hτ').2.2
  have hb1 : ContinuousOn b (⋃ j : σ, Simp (σ.erase j)) := by
    refine (locallyFinite_of_finite _).continuousOn_iUnion (fun j => isClosed_simp _) fun j => ?_
    exact (hg _ (Finset.erase_ssubset j.property) (he j.property)).1.congr
      (hb _ (Finset.erase_ssubset j.property))
  let e : σ ≃ Fin (n + 1) := σ.equivFinOfCardEq hn
  let φ (s : StdSimplex n) : J → ℝ := fun j => if h : j ∈ σ then s.val (e ⟨j, h⟩) else 0
  have hφ : Continuous φ := by
    refine continuous_pi fun j => ?_
    by_cases h : j ∈ σ
    · simp only [φ, dite_eq_left h]
      exact (continuous_apply _).comp continuous_subtypeVal
    · simp only [φ, dite_eq_right h]
      exact continuous_const
  have hsum (t : J → ℝ) : σ.sum t = ∑ i, t (e.symm i) := by
    rw [← Finset.sum_coe_sort σ t]
    exact (Equiv.sum_comp e.symm fun j : σ => t j).symm
  have hφe (s : StdSimplex n) (i : Fin (n + 1)) : φ s (e.symm i) = s.val i := by
    simp only [φ, dite_eq_left (e.symm i).property, Subtype.coe_eta, Equiv.apply_symm_apply]
  have hφ1 (s : StdSimplex n) : φ s ∈ Simp σ := by
    refine ⟨fun j => ?_, fun j hj => dite_eq_right hj, ?_⟩
    · by_cases h : j ∈ σ
      · simp only [φ, dite_eq_left h]
        exact s.property.1 _
      · simp only [φ, dite_eq_right h, le_refl]
    · rw [hsum]
      simp only [hφe]
      exact s.property.2
  have hφ2 (s : StdSimplexBoundary n) : ∃ j ∈ σ, φ s.val ∈ Simp (σ.erase j) := by
    obtain ⟨i, hi⟩ := s.property
    refine ⟨e.symm i, (e.symm i).property, mem_of_subset (hφ1 s.val) fun j hj => ?_⟩
    by_cases h : j = e.symm i
    · rw [h, hφe, hi]
    · exact (hφ1 s.val).2.1 j fun h' => hj (Finset.mem_erase.mpr ⟨h, h'⟩)
  obtain ⟨f, hf, hf1, hf2⟩ := hext n (fun s => b (φ s.val))
    (hb1.comp_continuous (hφ.comp continuous_subtypeVal) fun s => by
      obtain ⟨j, hj, h⟩ := hφ2 s
      exact mem_iUnion.mpr ⟨⟨j, hj⟩, h⟩) fun s => by
      obtain ⟨j, hj, h⟩ := hφ2 s
      rw [hb _ (Finset.erase_ssubset hj) h]
      exact hW j hj ((hG j hj).2 h)
  let ψ (t : Simp σ) : StdSimplex n :=
    ⟨fun i => t.val (e.symm i), fun i => t.property.1 _, (hsum _).symm.trans t.property.2.2⟩
  have hψ : Continuous ψ := by
    have h : Continuous fun (t : Simp σ) (i : Fin (n + 1)) => t.val (e.symm i) :=
      continuous_pi fun i => (continuous_apply _).comp continuous_subtypeVal
    exact h.subtype_mk _
  have hφψ (t : Simp σ) : φ (ψ t) = t.val := by
    funext j
    by_cases h : j ∈ σ
    · simp only [φ, ψ, dite_eq_left h, Equiv.symm_apply_apply]
    · simp only [φ, dite_eq_right h, t.property.2.1 j h]
  refine ⟨fun t => if h : t ∈ Simp σ then f (ψ ⟨t, h⟩) else Classical.arbitrary Y, ?_,
    ⟨G', hG', fun t ht => ?_⟩, fun ρ hρ t ht => ?_⟩
  · refine continuousOn_iff_continuous_domRestrict.mpr ((hf.comp hψ).congr fun t => ?_)
    simp only [domRestrict_apply, dite_eq_left t.property, Function.comp_apply]
  · simp only [dite_eq_left ht]
    exact hf1 _
  · have ht' : t ∈ Simp σ := mem_of_subset ht fun j hj => ht.2.1 j fun h => hj (hρ.1 h)
    obtain ⟨j, hj, hj'⟩ := Finset.exists_of_ssubset hρ
    have h2 : ψ ⟨t, ht'⟩ ∈ StdSimplexBoundary n := by
      refine ⟨e ⟨j, hj⟩, ?_⟩
      simp only [ψ, Equiv.symm_apply_apply]
      exact ht.2.1 j hj'
    simp only [dite_eq_left ht']
    rw [hf2 ⟨_, h2⟩, hφψ]
    exact hb ρ hρ ht

/-- Skeletal induction on a nerve: a map which is continuous on every simplex and maps it into an
admissible set exists as soon as maps extend from the boundary of a simplex. -/
theorem exists_map [Nonempty Y] (𝒩 : Set (Finset J)) (P : Finset J → Set Y → Prop)
    (h𝒩 : ∀ σ ∈ 𝒩, ∀ τ ⊆ σ, τ ∈ 𝒩)
    (h0 : ∀ j, {j} ∈ 𝒩 → ∃ G, P {j} G ∧ G.Nonempty)
    (h1 : ∀ σ ∈ 𝒩, 2 ≤ σ.card → ∀ G : J → Set Y, (∀ τ ⊆ σ, ∀ j ∈ σ, j ∉ τ →
      τ.card + 1 = σ.card → P τ (G j)) → ∃ W G', P σ G' ∧ (∀ j ∈ σ, G j ⊆ W) ∧ Ext W G') :
    ∃ h : (J → ℝ) → Y, ∀ σ ∈ 𝒩, σ.Nonempty →
      ContinuousOn h (Simp σ) ∧ ∃ G, P σ G ∧ MapsTo h (Simp σ) G := by
  classical
  let Good (σ : Finset J) (prev : ∀ τ ⊂ σ, (J → ℝ) → Y) (g' : (J → ℝ) → Y) : Prop :=
    ContinuousOn g' (Simp σ) ∧ (∃ G, P σ G ∧ MapsTo g' (Simp σ) G) ∧
      ∀ ρ, ∀ h : ρ ⊂ σ, EqOn g' (prev ρ h) (Simp ρ)
  let g : Finset J → (J → ℝ) → Y := Finset.strongInduction (p := fun _ => (J → ℝ) → Y)
    fun σ prev => if H : ∃ g', Good σ prev g' then H.choose else fun _ => Classical.arbitrary Y
  have hg (σ : Finset J) (H : ∃ g', Good σ (fun τ _ => g τ) g') :
      Good σ (fun τ _ => g τ) (g σ) := by
    have h2 : g σ = H.choose := by
      rw [show g σ = _ from Finset.strongInduction_eq _ _]
      exact dite_eq_left H
    rw [h2]
    exact H.choose_spec
  have hgood (σ : Finset J) : σ ∈ 𝒩 → σ.Nonempty → Good σ (fun τ _ => g τ) (g σ) := by
    induction σ using Finset.strongInduction with
    | H σ ih =>
      intro hσ hσ'
      refine hg σ (exists_step P σ (fun j hj => ?_) (fun h2 G hG => ?_) g hσ' fun τ hτ hτ' =>
        ih τ hτ (h𝒩 σ hσ τ hτ.1) hτ')
      · subst hj
        exact h0 j hσ
      · refine h1 σ hσ h2 G fun τ hτ j hj hj' h3 => ?_
        have h4 : τ = σ.erase j := by
          refine Finset.eq_of_subset_of_card_le (fun i hi => Finset.mem_erase.mpr
            ⟨fun h => hj' (h ▸ hi), hτ hi⟩) ?_
          rw [Finset.card_erase_of_mem hj]
          lia
        rw [h4]
        exact hG j hj
  obtain ⟨b, hb⟩ := exists_glue 𝒩 g fun τ hτ hτ' => (hgood τ hτ hτ').2.2
  refine ⟨b, fun σ hσ hσ' => ?_⟩
  obtain ⟨h2, ⟨G, hG, h3⟩, -⟩ := hgood σ hσ hσ'
  exact ⟨h2.congr (hb σ hσ), G, hG, h3.congr (hb σ hσ).symm⟩

end

end TopologyByExample.OpenProblems.Resolved.NerveExtension
