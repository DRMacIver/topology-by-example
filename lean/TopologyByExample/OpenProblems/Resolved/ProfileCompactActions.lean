/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileIntervalAction
import TopologyByExample.Cardinals.ProductWeight
import TopologyByExample.Theorems.SparseTwin049
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# No weight-preserving universal compact action for every ω-narrow group

Let G be a product of τ discrete copies of the integers for a suitable
cardinal τ of countable cofinality. Continuous real functions on compact
G-spaces have countable coordinate supports. A family of at most τ such
supports misses a prescribed sequence in the sense that none contains
the entire sequence. The associated compact metrizable action then has
two points which no member of the family can separate.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactActions

open Opit2Ch38To55 TopologicalSpace

open Cardinal hiding univ
open Solutions.CompactAbelian

private def level : ℕ → Type
  | 0 => ℕ
  | n + 1 => Set (level n × ℕ)

private abbrev Index := Σ n : ℕ, level n

private lemma index_bound : ℵ₀ ≤ #Index := by
  rw [← mk_nat]
  exact mk_le_of_injective (f := fun n : ℕ ↦ (⟨0, n⟩ : Index)) (by
    intro n m h
    exact Sigma.mk.inj_iff.mp h |>.2 |>.eq)

private lemma diagonal {J : Type} (hj : #J ≤ #Index)
    (S : J → Set Index) (hs : ∀ j, (S j).Countable) :
    ∃ σ : ℕ → Index, ∀ j, ∃ n, σ n ∉ S j := by
  obtain ⟨e⟩ := (le_def _ _).mp hj
  choose f hf using fun j ↦ @Countable.exists_injective_nat _ (hs j).to_subtype
  have step (n : ℕ) : ∃ i : Index, ∀ j, ∀ t : level n, e j = ⟨n, t⟩ → i ∉ S j := by
    by_contra! h
    let u (s : Set (level n × ℕ)) : Index := ⟨n + 1, s⟩
    choose j t he hm using fun s ↦ h (u s)
    apply cantor_injective (fun s ↦ (t s, f (j s) ⟨u s, hm s⟩))
    intro a b hab
    obtain ⟨ht, h'⟩ := Prod.mk.inj hab
    have hJ := e.injective ((he a).trans ((congrArg (Sigma.mk n) ht).trans (he b).symm))
    have hU : u a = u b := by
      revert h'
      generalize hm a = ha
      generalize j a = w at hJ ha ⊢
      subst w
      exact fun h ↦ congrArg Subtype.val (hf _ h)
    exact (Sigma.mk.inj_iff.mp hU).2.eq
  choose σ hσ using step
  exact ⟨σ, fun j ↦ ⟨(e j).1, hσ _ j (e j).2 rfl⟩⟩

variable {I X : Type} [TopologicalSpace X]

private lemma narrow (I : Type) : IsOmegaNarrowGroup (I → Multiplicative ℤ) := by
  classical
  refine ⟨inferInstance, fun U hu ho ↦ ?_⟩
  have hn := hu.mem_nhds ho
  rw [nhds_pi] at hn
  obtain ⟨S, hS, V, hv, hs⟩ := Filter.mem_pi.mp hn
  have : Finite S := hS.to_subtype
  have : Countable (Multiplicative ℤ) := inferInstanceAs (Countable ℤ)
  let ext (v : S → Multiplicative ℤ) (i : I) := if h : i ∈ S then v ⟨i, h⟩ else 1
  refine ⟨range ext, countable_range _, eq_univ_of_forall fun g ↦ ?_⟩
  let v : S → Multiplicative ℤ := fun i ↦ g i
  refine mem_iUnion₂.mpr ⟨ext v, mem_range_self _, (ext v)⁻¹ * g, hs ?_, mul_inv_cancel_left _ _⟩
  intro i hi
  simpa [ext, v, hi] using mem_of_mem_nhds (hv i)

private lemma weight_bound (h : ℵ₀ ≤ #I) : topWeight (I → Multiplicative ℤ) ≤ #I := by
  have h₁ := Cardinals.weight_power_le I (Multiplicative ℤ)
  have h₂ : topWeight (Multiplicative ℤ) ≤ ℵ₀ :=
    lt_aleph_one_iff.mp (topWeight_lt_aleph_one_iff.mpr inferInstance)
  change max ℵ₀ (topWeight (I → Multiplicative ℤ)) ≤
    max (lift (max ℵ₀ #I)) (lift (max ℵ₀ (topWeight (Multiplicative ℤ)))) at h₁
  rw [lift_id, lift_id, max_eq_right h, max_eq_left h₂, max_eq_left h] at h₁
  exact le_trans (le_max_right _ _) h₁

variable [CompactSpace X]

private lemma support {a : (I → Multiplicative ℤ) → X → X} (ha : IsGAction a)
    (f : X → ℝ) (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ ∀ g : I → Multiplicative ℤ,
      (∀ i ∈ S, g i = 1) → ∀ x, f (a g x) = f x := by
  have step (n : ℕ) : ∃ S : Set I, S.Finite ∧ ∀ g : I → Multiplicative ℤ,
      (∀ i ∈ S, g i = 1) → ∀ x, dist (f (a g x)) (f x) < 1 / ((n : ℝ) + 1) := by
    let U := {p : (I → Multiplicative ℤ) × X |
      dist (f (a p.1 p.2)) (f p.2) < 1 / ((n : ℝ) + 1)}
    have hu : IsOpen U := isOpen_lt
      ((hf.comp ha.1).dist (hf.comp continuous_snd)) continuous_const
    have hs : ({1} : Set (I → Multiplicative ℤ)) ×ˢ univ ⊆ U := by
      rintro ⟨g, x⟩ ⟨hg, -⟩
      change g = 1 at hg
      simp only [U, mem_ofPred_eq, hg, ha.2.1, dist_self]
      positivity
    obtain ⟨V, W, hv, -, h₁, h₂, h₃⟩ :=
      generalized_tube_lemma isCompact_singleton isCompact_univ hu hs
    have hn := hv.mem_nhds (h₁ (mem_singleton 1))
    rw [nhds_pi] at hn
    obtain ⟨S, hS, Z, hz, he⟩ := Filter.mem_pi.mp hn
    refine ⟨S, hS, fun g h x ↦ h₃ (show (g, x) ∈ V ×ˢ W from
      ⟨he fun i hi ↦ ?_, h₂ (mem_univ x)⟩)⟩
    change g i ∈ Z i
    rw [h i hi]
    exact mem_of_mem_nhds (hz i)
  choose S hs hd using step
  refine ⟨⋃ n, S n, countable_iUnion fun n ↦ (hs n).countable, fun g h x ↦ ?_⟩
  apply dist_eq_zero.mp
  apply le_antisymm _ dist_nonneg
  exact ge_of_tendsto' (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) fun n ↦
    (hd n g (fun i hi ↦ h i (mem_iUnion.mpr ⟨n, hi⟩)) x).le

variable [T2Space X]

private lemma separating (h : ℵ₀ ≤ #I) (hw : topWeight X ≤ #I) :
    ∃ (J : Type) (f : J → X → ℝ), #J ≤ #I ∧ (∀ j, Continuous (f j)) ∧
      ∀ x y, x ≠ y → ∃ j, f j x ≠ f j y := by
  have hn : {κ : Cardinal.{0} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hb, hcard⟩ := csInf_mem hn
  have step (j : B × B) : ∃ f : X → ℝ, Continuous f ∧
      (closure j.1.val ⊆ j.2.val → ∀ x ∈ j.1.val, ∀ y ∉ j.2.val, f x ≠ f y) := by
    by_cases hs : closure j.1.val ⊆ j.2.val
    · obtain ⟨f, h₁, h₂, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
        (hb.isOpen j.2.property).isClosed_compl (disjoint_compl_right.mono_left hs)
      exact ⟨f, f.continuous, fun _ _ hx _ hy ↦
        (h₁ (subset_closure hx)).trans_ne (zero_ne_one.trans_eq (h₂ hy).symm)⟩
    exact ⟨fun _ ↦ 0, continuous_const, fun h ↦ (hs h).elim⟩
  choose f hf hd using step
  refine ⟨B × B, f, ?_, hf, fun x y hxy ↦ ?_⟩
  · rw [mk_prod, lift_id, hcard]
    exact (mul_le_mul' hw hw).trans_eq (mul_eq_self h)
  obtain ⟨V, hv, hx, hy⟩ := hb.exists_subset_of_mem_open
    (show x ∈ ({y} : Set X)ᶜ from hxy) isClosed_singleton.isOpen_compl
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset ((hb.isOpen hv).mem_nhds hx)
  obtain ⟨U, hu, hx', hs'⟩ := hb.mem_nhds_iff.mp hk
  exact ⟨(⟨U, hu⟩, ⟨V, hv⟩), hd _ ((closure_minimal hs' hc).trans hs) x hx' y
    (fun h' ↦ hy h' rfl)⟩

/-- For the specified product of discrete integer groups even the compact
metrizable actions cannot all embed in a compact action of weight ≤ τ. -/
public theorem op1536 : ¬ AntonyanOmegaNarrowUniversalCompactGSpace := by
  intro h
  obtain ⟨X, _, a, _, _, hw, ha, hu⟩ := h #Index (Index → Multiplicative ℤ)
    index_bound (narrow Index) inferInstance (weight_bound index_bound)
  obtain ⟨J, f, hj, hf, sep⟩ := separating index_bound hw
  choose S hs hinv using fun j ↦ support ha (f j) (hf j)
  obtain ⟨σ, hσ⟩ := diagonal hj S hs
  obtain ⟨Y, _, b, _, _, hy, hb, u, v, hne, hend⟩ := intervalAction σ
  have hwy : topWeight Y ≤ ℵ₀ := lt_aleph_one_iff.mp (topWeight_lt_aleph_one_iff.mpr hy)
  obtain ⟨e, he, heq⟩ := hu Y b inferInstance inferInstance (hwy.trans index_bound) hb
  obtain ⟨j, hd⟩ := sep (e u) (e v) (he.injective.ne hne)
  obtain ⟨n, hn⟩ := hσ j
  apply hd
  apply hend n (f j ∘ e) ((hf j).comp he.continuous)
  intro g hg y
  dsimp only [comp_apply]
  rw [heq]
  exact hinv j g (fun i hi ↦ hg i (fun he' ↦ hn (he' ▸ hi))) _

assert_standard_axioms op1536

end TopologyByExample.OpenProblems.Resolved.CompactActions
