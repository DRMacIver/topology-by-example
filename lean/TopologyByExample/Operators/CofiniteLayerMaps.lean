/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Operators.CofiniteLayer
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Maps and permutations of the cofinite layer extension

Every permutation of the additional points in Deklan Webster's cofinite
layer extension acts by a homeomorphism fixing the old space pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CofiniteLayer

universe u v w t

variable {X : Type u} {Y : Type v} {X' : Type w} {Y' : Type t}

/-- Apply the given maps separately to the old and fresh points. -/
def map (f : X → X') (g : Y → Y') : CofiniteLayer X Y → CofiniteLayer X' Y'
  | old x => old (f x)
  | fresh y => fresh (g y)

variable [TopologicalSpace X]

/-- Continuous maps of the original spaces extend along injections of added layers. -/
theorem continuous_map [TopologicalSpace X'] {f : X → X'} {g : Y → Y'}
    (hf : Continuous f) (hg : Function.Injective g) : Continuous (map f g) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu.1.preimage hf, ?_⟩
  rcases hu.2 with rfl | h
  · exact Or.inl rfl
  · exact Or.inr (h.preimage hg.injOn)

/-- Extend a permutation of the added layer by the identity. -/
def permute (e : Equiv.Perm Y) : CofiniteLayer X Y ≃ₜ CofiniteLayer X Y where
  toFun := map id e
  invFun := map id e.symm
  left_inv := by rintro (x | y) <;> simp [map]
  right_inv := by rintro (x | y) <;> simp [map]
  continuous_toFun := continuous_map continuous_id e.injective
  continuous_invFun := continuous_map continuous_id e.symm.injective

/-- The extension acts by the given permutation on fresh points. -/
theorem permute_fresh (e : Equiv.Perm Y) (y : Y) :
    permute (X := X) e (fresh y) = fresh (e y) := rfl

/-- At each point one can transpose two other fresh points. -/
theorem nontrivial_stabilizers [Infinite Y] (z : CofiniteLayer X Y) :
    ∃ e : CofiniteLayer X Y ≃ₜ CofiniteLayer X Y, e z = z ∧ e ≠ Homeomorph.refl _ := by
  classical
  have hi : Function.Injective (fresh : Y → CofiniteLayer X Y) := fun _ _ h ↦ fresh.inj h
  have hf := (finite_singleton z).preimage hi.injOn
  obtain ⟨a, ha⟩ := hf.exists_notMem
  obtain ⟨b, hb⟩ := (hf.insert a).exists_notMem
  refine ⟨permute (Equiv.swap a b), ?_, ?_⟩
  · cases z with
    | old _ => rfl
    | fresh y =>
      exact congrArg fresh (Equiv.swap_apply_of_ne_of_ne
        (fun h ↦ ha (congrArg fresh h.symm)) (fun h ↦ hb (Or.inr (congrArg fresh h.symm))))
  · intro h
    have he := congrArg (fun e : CofiniteLayer X Y ≃ₜ CofiniteLayer X Y ↦ e (fresh a)) h
    rw [permute_fresh, Equiv.swap_apply_left, Homeomorph.refl_apply] at he
    exact hb (Or.inl (fresh.inj he))

/-- Distinct translations give distinct homeomorphisms. -/
theorem not_countableHomeomorphismGroup :
    ¬ CountableHomeomorphismGroup (CofiniteLayer X ℝ) := by
  intro h
  let f : ℝ → CofiniteLayer X ℝ ≃ₜ CofiniteLayer X ℝ := fun r ↦ permute (Equiv.addRight r)
  have hi : Function.Injective f := by
    intro r s he
    have h0 : (fresh (0 + r) : CofiniteLayer X ℝ) = fresh (0 + s) :=
      congrArg (fun e : CofiniteLayer X ℝ ≃ₜ CofiniteLayer X ℝ ↦ e (fresh 0)) he
    exact add_left_cancel (fresh.inj h0)
  let := h.out
  exact (not_countable_iff.mpr (inferInstance : Uncountable ℝ)) hi.countable

/-- Translation and negation of the added points do not commute. -/
theorem not_abelianHomeomorphismGroup :
    ¬ AbelianHomeomorphismGroup (CofiniteLayer X ℝ) := by
  intro h
  have he := h.out (permute (Equiv.addRight 1)) (permute (Equiv.neg ℝ))
  have h0 : (fresh (-(0 + 1)) : CofiniteLayer X ℝ) = fresh (-0 + 1) :=
    congrArg (fun e : CofiniteLayer X ℝ ≃ₜ CofiniteLayer X ℝ ↦ e (fresh 0)) he
  norm_num at h0

/-- Translation of the added points has infinite order. -/
theorem not_torsionHomeomorphismGroup :
    ¬ TorsionHomeomorphismGroup (CofiniteLayer X ℝ) := by
  intro h
  let e := permute (X := X) (Equiv.addRight (1 : ℝ))
  have hi (n : ℕ) : e^[n] (fresh 0) = fresh (n : ℝ) := by
    induction n with
    | zero => rw [Function.iterate_zero_apply, Nat.cast_zero]
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, Nat.cast_succ]
      rfl
  obtain ⟨n, hn, he⟩ := h.out e
  have hn' := hi n
  rw [he, id_eq] at hn'
  exact (Nat.cast_ne_zero.mpr hn.ne' : (n : ℝ) ≠ 0) (fresh.inj hn'.symm)

open scoped unitInterval
open Cardinal

/-- An injection of the interval with only finitely many values off the layer is continuous. -/
theorem continuous_of_finite_exception {f : I → CofiniteLayer X Y} (hi : Function.Injective f)
    (he : (f ⁻¹' (range fresh)ᶜ).Finite) : Continuous f := by
  refine continuous_def.mpr fun U hu ↦ ?_
  rcases U.eq_empty_or_nonempty with rfl | hn
  · exact isOpen_empty
  apply isClosed_compl_iff.mp
  apply Set.Finite.isClosed
  refine (he.union (((misses_finite hu hn).image fresh).preimage hi.injOn)).subset ?_
  intro t ht
  by_cases hm : f t ∈ range fresh
  · obtain ⟨y, hy⟩ := hm
    exact Or.inr ⟨y, fun h ↦ ht (show f t ∈ U by rw [← hy]; exact h), hy⟩
  · exact Or.inl hm

/-- Every open subset of the extension by a real layer is injectively path connected. -/
theorem injectivelyPathConnected_of_open {U : Set (CofiniteLayer X ℝ)} (hu : IsOpen U) :
    InjectivelyPathConnectedSpace U := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  let F := (fresh ⁻¹' U)ᶜ ∪ fresh ⁻¹' {x.val, y.val}
  have hi : Function.Injective (fresh : ℝ → CofiniteLayer X ℝ) := fun _ _ h ↦ fresh.inj h
  have hf : F.Finite := (misses_finite hu ⟨_, x.property⟩).union
    ((toFinite _).preimage hi.injOn)
  have hcard := mk_compl_of_infinite F
    (hf.lt_aleph0.trans_le (aleph0_le_continuum.trans mk_real.ge))
  obtain ⟨e⟩ : Nonempty (I ↪ (Fᶜ : Set ℝ)) := by
    rw [← lift_mk_le', mk_unitInterval, lift_continuum, hcard, lift_uzero]
    exact mk_real.ge
  let g (t : I) : CofiniteLayer X ℝ := fresh (e t)
  have hg : Function.Injective g := hi.comp (Subtype.val_injective.comp e.injective)
  have he (t : I) : g t ∈ U ∧ g t ≠ x.val ∧ g t ≠ y.val := by
    simpa only [F, mem_compl_iff, mem_union, mem_preimage, not_or, not_not, mem_insert_iff,
      mem_singleton_iff, g] using (e t).property
  let f (t : I) := if t = 0 then x.val else if t = 1 then y.val else g t
  have hxy' : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  have hfi : Function.Injective f := by
    intro s t h
    have hs := he s
    have ht := he t
    simp only [f] at h
    split_ifs at h <;> first | exact hg h | grind
  have hfc : Continuous f := by
    apply continuous_of_finite_exception hfi
    refine (toFinite ({0, 1} : Set I)).subset fun t ht ↦ ?_
    by_contra hn
    have h0 : t ≠ 0 := fun h ↦ hn (Or.inl h)
    have h1 : t ≠ 1 := fun h ↦ hn (Or.inr h)
    exact ht ⟨(e t).val, (show f t = g t by simp only [f, h0, h1, ↓reduceIte]).symm⟩
  have hm (t : I) : f t ∈ U := by
    simp only [f]
    split_ifs
    exacts [x.property, y.property, (he t).1]
  refine ⟨⟨⟨_, hfc.subtype_mk hm⟩, ?_, ?_⟩, fun _ _ h ↦ hfi (congrArg Subtype.val h)⟩
  · exact Subtype.ext (by simp [f])
  · exact Subtype.ext (by simp [f])

/-- The extension by a real layer has injective paths between distinct points. -/
theorem injectivelyPathConnected : InjectivelyPathConnectedSpace (CofiniteLayer X ℝ) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp
    (injectivelyPathConnected_of_open isOpen_univ)

/-- Injectively path-connected open sets form a basis in the extension by a real layer. -/
theorem locallyInjectivelyPathConnected :
    LocallyInjectivelyPathConnectedSpace (CofiniteLayer X ℝ) :=
  ⟨fun _ U hu hx ↦ ⟨U, hu, hx, subset_rfl, injectivelyPathConnected_of_open hu⟩⟩

end TopologyByExample.CofiniteLayer
