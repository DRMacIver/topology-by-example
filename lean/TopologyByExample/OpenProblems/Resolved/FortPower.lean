/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# A subspace of a countable power of a one-point compactification that is not metacompact

Let `A` be the one-point compactification of a discrete space of cardinality `ℵ₁`. The countable
power of `A` without the point all of whose coordinates are infinite is covered by the clopen sets
`{x | x n = a}`. A `Δ`-system argument for the supports of basic neighbourhoods shows that this
cover has no point-finite open refinement.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FortPower

/-- A discrete space of cardinality `ℵ₁`. -/
@[expose] public def T : Type := OmegaOne

public instance : TopologicalSpace T := ⊥

public instance : DiscreteTopology T := ⟨rfl⟩

/-- The countable power without the point at infinity. -/
@[expose] public def S : Set (ℕ → OnePoint T) := {x | ∃ n, ∃ a : T, x n = a}

/-- The point with one finite coordinate. -/
private noncomputable def e (n : ℕ) (a : T) : S :=
  ⟨Function.update (fun _ ↦ OnePoint.infty) n a, n, a, by simp⟩

private theorem e_same (n : ℕ) (a : T) : (e n a).val n = a := by simp [e]

private theorem e_other {n m : ℕ} (a : T) (h : m ≠ n) : (e n a).val m = OnePoint.infty := by
  simp [e, h]

/-- A neighbourhood of a point with one finite coordinate excludes only finitely many values of
the other coordinates. -/
private theorem exists_support {W : Set S} (hW : IsOpen W) {n : ℕ} {a : T} (h : e n a ∈ W) :
    ∃ F : Finset T, ∀ x : S, x.val n = a → (∀ i ≠ n, ∀ c : T, c ∈ F → x.val i ≠ c) →
      x ∈ W := by
  classical
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hW
  obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.mp hO _ h
  have hfin (i : ℕ) (hi : i ∈ I) (hin : i ≠ n) : {c : T | (c : OnePoint T) ∉ u i}.Finite := by
    have h1 := hu i hi
    rw [e_other a hin] at h1
    exact ((OnePoint.isOpen_iff_of_mem h1.2).mp h1.1).2.finite_of_discrete
  choose! G hG using fun i (h : i ∈ I ∧ i ≠ n) ↦ (hfin i h.1 h.2).exists_finset_coe
  refine ⟨(I.filter (· ≠ n)).biUnion G, fun x hx hF ↦ hs fun i hi ↦ ?_⟩
  by_cases hin : i = n
  · subst hin
    rw [hx]
    have := (hu i hi).2
    rwa [e_same] at this
  · have h1 := (hu i hi).2
    rw [e_other a hin] at h1
    by_contra hn
    by_cases hx' : x.val i = OnePoint.infty
    · exact hn (hx' ▸ h1)
    · obtain ⟨c, hc⟩ := OnePoint.ne_infty_iff_exists.mp hx'
      refine hF i hin c ?_ hc.symm
      refine Finset.mem_biUnion.mpr ⟨i, by simp [Finset.mem_coe.mp hi, hin], ?_⟩
      have : c ∈ {c : T | (c : OnePoint T) ∉ u i} := by rwa [mem_ofPred_eq, hc]
      rw [← hG i ⟨hi, hin⟩] at this
      exact this

/-- Finite sets attached to the elements of `ω₁` have an uncountable `Δ`-system. -/
private theorem delta_aux (F : OmegaOne → Finset OmegaOne) : ∃ (Δ : Finset OmegaOne)
    (a : OmegaOne → OmegaOne), Function.Injective a ∧
      ∀ c ∉ Δ, {ξ | c ∈ F (a ξ)}.Subsingleton := by
  classical
  have hA : ¬ (range fun a ↦ insert a (F a)).Countable := by
    intro h
    refine not_countable_univ ((h.biUnion fun s _ ↦ s.countable_toSet).mono fun a _ ↦ ?_)
    exact mem_biUnion (mem_range_self a) (Finset.mem_insert_self a (F a))
  obtain ⟨Δ, n, p, hp, hpA, -, -, hblock⟩ := Szentmiklossy.exists_delta_block_sequence _ hA
  choose a ha using hpA
  refine ⟨Δ, a, fun ξ ζ h ↦ hp (by rw [← ha ξ, ← ha ζ, h]), fun c hc ξ hξ ζ hζ ↦ ?_⟩
  have hm (ξ : OmegaOne) (h : c ∈ F (a ξ)) : c ∈ p ξ \ Δ :=
    Finset.mem_sdiff.mpr ⟨by rw [← ha ξ]; exact Finset.mem_insert_of_mem h, hc⟩
  rcases lt_trichotomy ξ ζ with h | h | h
  · exact (lt_irrefl c (hblock _ _ h c (hm ξ hξ) c (hm ζ hζ))).elim
  · exact h
  · exact (lt_irrefl c (hblock _ _ h c (hm ζ hζ) c (hm ξ hξ))).elim

private theorem delta (F : T → Finset T) : ∃ (Δ : Finset T) (a : OmegaOne → T),
    Function.Injective a ∧ ∀ c ∉ Δ, {ξ | c ∈ F (a ξ)}.Subsingleton := delta_aux F

/-- The countable power without the point at infinity is not metacompact. -/
public theorem not_metacompactSpace : ¬ MetacompactSpace S := by
  classical
  intro hm
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := hm.pointFinite_refinement
    (range fun p : ℕ × T ↦ {x : S | x.val p.1 = p.2}) (by
      rintro _ ⟨p, rfl⟩
      have h1 : IsOpen {(p.2 : OnePoint T)} := by
        have := OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete {p.2})
        rwa [image_singleton] at this
      exact h1.preimage (f := fun x : S ↦ x.val p.1)
        ((continuous_apply p.1).comp continuous_subtypeVal)) (by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨n, a, h⟩ := x.property
      exact mem_sUnion.mpr ⟨_, ⟨(n, a), rfl⟩, h⟩)
  choose W hWV hW using fun (n : ℕ) (a : T) ↦
    mem_sUnion.mp (hV.symm ▸ mem_univ (e n a) : e n a ∈ ⋃₀ V)
  have hsub (n : ℕ) (a : T) : W n a ⊆ {x : S | x.val n = a} := by
    obtain ⟨_, ⟨⟨m, b⟩, rfl⟩, h⟩ := hVU _ (hWV n a)
    have h1 := h (hW n a)
    simp only [mem_ofPred_eq] at h1
    by_cases hmn : m = n
    · subst hmn
      rw [e_same] at h1
      rw [← OnePoint.coe_injective h1] at h
      exact h
    · rw [e_other a hmn] at h1
      exact (OnePoint.infty_ne_coe b h1).elim
  choose F hF using fun (n : ℕ) (a : T) ↦ exists_support (hVo _ (hWV n a)) (hW n a)
  choose Δ a ha hΔ using fun n ↦ delta (F n)
  let R : Set T := ⋃ n, (Δ n : Set T)
  have hR : R.Countable := countable_iUnion fun n ↦ (Δ n).countable_toSet
  let v : ℕ × OmegaOne → T := fun q ↦ a q.1 q.2
  obtain ⟨f, hfP, hfr⟩ := exists_seq_of_forall_finset_exists (α := ℕ × OmegaOne)
    (fun q ↦ v q ∉ R)
    (fun q r ↦ q.1 < r.1 ∧ v r ∉ F q.1 (v q) ∧ v q ∉ F r.1 (v r)) (by
      intro s hs
      let n := s.sup Prod.fst + 1
      have hc : ({ξ | a n ξ ∈ R} ∪ (⋃ q ∈ s, {ξ | a n ξ ∈ F q.1 (v q)}) ∪
          ⋃ q ∈ s, {ξ | v q ∈ F n (a n ξ)}).Countable := by
        refine ((hR.preimage (ha n)).union (s.countable_toSet.biUnion fun q _ ↦
          (F q.1 (v q)).countable_toSet.preimage (ha n))).union
          (s.countable_toSet.biUnion fun q hq ↦ (hΔ n (v q) fun h ↦ ?_).finite.countable)
        exact hs q hq (mem_iUnion.mpr ⟨n, h⟩)
      obtain ⟨ξ, hξ⟩ := SetTheory.exists_notMem_omegaOne_of_countable hc
      simp only [mem_union, mem_iUnion, not_or, not_exists] at hξ
      refine ⟨(n, ξ), hξ.1.1, fun q hq ↦ ⟨?_, hξ.1.2 q hq, hξ.2 q hq⟩⟩
      exact Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hq))
  have hmono : StrictMono fun k ↦ (f k).1 := fun j k h ↦ (hfr j k h).1
  let y : ℕ → OnePoint T := fun i ↦
    if h : ∃ k, (f k).1 = i then (v (f h.choose) : OnePoint T) else OnePoint.infty
  have hy (k : ℕ) : y (f k).1 = (v (f k) : OnePoint T) := by
    have h : ∃ j, (f j).1 = (f k).1 := ⟨k, rfl⟩
    have h1 : h.choose = k := hmono.injective h.choose_spec
    simp only [y]
    rw [dite_eq_left h, h1]
  let x : S := ⟨y, (f 0).1, v (f 0), hy 0⟩
  have hx (k : ℕ) : x ∈ W (f k).1 (v (f k)) := by
    refine hF _ _ x (hy k) fun i hi c hc h ↦ ?_
    by_cases hj : ∃ j, (f j).1 = i
    · obtain ⟨j, rfl⟩ := hj
      have h1 : v (f j) = c := OnePoint.coe_injective ((hy j).symm.trans h)
      subst h1
      rcases lt_trichotomy j k with h | h | h
      · exact (hfr j k h).2.2 hc
      · exact hi (by rw [h])
      · exact (hfr k j h).2.1 hc
    · have h1 : y i = OnePoint.infty := by
        simp only [y]
        rw [dite_eq_right hj]
      exact OnePoint.infty_ne_coe c (h1.symm.trans h)
  have hinj : Function.Injective fun k ↦ (⟨W (f k).1 (v (f k)), hWV _ _⟩ : V) := by
    intro j k h
    by_contra hne
    have h1 : e (f j).1 (v (f j)) ∈ W (f k).1 (v (f k)) := by
      rw [← show W (f j).1 (v (f j)) = W (f k).1 (v (f k)) from congrArg Subtype.val h]
      exact hW _ _
    have h2 := hsub _ _ h1
    simp only [mem_ofPred_eq] at h2
    rw [e_other _ (hmono.injective.ne fun h ↦ hne h.symm)] at h2
    exact OnePoint.infty_ne_coe _ h2
  exact Set.infinite_of_injective_forall_mem hinj hx (hVf x)

end TopologyByExample.OpenProblems.Resolved.FortPower
