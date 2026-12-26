/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Iterands.Grid
public import TopologyByExample.Forcing.Cichon.Preparation.Pattern
public import TopologyByExample.Forcing.Cichon.Preparation.Fresh
public import TopologyByExample.Forcing.Cichon.Preparation.Profile

/-!
# Preserving a strongly unbounded family of Cohen reals

A common eventual upper bound on many conditions would give a sequence of
conditions forcing one fixed entry of the upper bound to exceed arbitrarily
large integers. Arrange a finite common root before changing that entry.
The matrix ultralimit then witnesses that the bound cannot have a finite
value there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I L A R ι : Type u} [Zero L] [LinearOrder A] [WellFoundedLT A] [LinearOrder R]
variable {D : Schedule I A R} {E : Engine D.layout L} {κ : Cardinal.{u}}

/-- Pick a sequence whose conditions admit a common limit even after each
is altered at its own distinguished coordinate. -/
theorem relative_limit (E : Engine D.layout L) (hκ : κ.IsRegular) (hu : ℵ₀ < κ)
    (hc : ∀ i, (E.atStep i).Converges κ) (hsize : κ ≤ #ι)
    (f : ι → I) (hf : Function.Injective f) (p : ι → Assignment I L) (length : ι → ℕ) :
    ∃ (u : ℕ → ι) (k : ℕ), (∀ n, length (u n) = k) ∧
      ∀ q : ℕ → Assignment I L, (∀ n i, i ≠ f (u n) → q n i = p (u n) i) →
      ∃ (z : Assignment I L) (T : Ultra (E.Val ⊤)),
        E.basic ⊤ z ≤ T (fun n => E.basic ⊤ (q n)) := by
  let S (j : ι) := insert (f j) (p j).supp
  obtain ⟨J, _, hJ, r, hr, _, hd⟩ := Thinning.delta_system hκ hu
    (s := Set.univ) (by simpa only [mk_univ] using hsize) S
    (fun j _ => (p j).supp_finite.insert _)
  obtain ⟨k, K, hK, hK', he⟩ := infinite_pigeonhole_set
    (fun j : J => ULift.up (length j) : J → ULift.{u} ℕ)
    κ hJ hu.le (mk_le_aleph0.trans_lt (hu.trans_le hκ.le_cof_ord))
  choose key few hlim using fun i => (hc i).color hu
  obtain ⟨M, hM, hM', hkey⟩ := Thinning.homogeneous hκ hu hK' hr
    (fun j i => key i (p j i)) (fun i _ => lt_of_le_of_lt
      (mk_le_mk_of_subset (by rintro _ ⟨j, _, rfl⟩; exact ⟨p j i, rfl⟩)) (few i))
  have hminf : M.Infinite := Set.infinite_coe_iff.mp
    (aleph0_le_mk_iff.mp (hu.le.trans hM'))
  let a := (hminf.sdiff (hr.preimage hf.injOn)).natEmbedding _
  let u (n : ℕ) := (a n).val
  have hm (n : ℕ) : u n ∈ M := (a n).property.1
  have hnew (n : ℕ) : f (u n) ∉ r := (a n).property.2
  refine ⟨u, k.down, fun n => congrArg ULift.down (he (hM (hm n))), ?_⟩
  intro q hq
  have hs (n : ℕ) : (q n).supp ⊆ S (u n) := by
    intro i hi
    by_cases h : i = f (u n)
    · exact Or.inl h
    · exact Or.inr (show p (u n) i ≠ 0 from (hq n i h) ▸ (show q n i ≠ 0 from hi))
  refine E.matrix_limit q r hr ?_ ?_
  · intro m n hmn
    have hne : u m ≠ u n := fun h => hmn (a.injective (Subtype.ext h))
    exact (Set.inter_subset_inter (hs m) (hs n)).trans
      (hd (hK (hM (hm m))) (hK (hM (hm n))) hne)
  · intro i hi T
    refine hlim i T.toBoundedLatticeHom T.const (fun n => q n i) ?_
    intro m n
    have hn (j : ℕ) : i ≠ f (u j) := fun h => hnew j (h ▸ hi)
    rw [hq m i (hn m), hq n i (hn n)]
    exact hkey _ (hm m) _ (hm n) i hi

private theorem no_unbounded_integer {B : Type u} [CompleteBooleanAlgebra B]
    (T : Ultra B) (y : NatName B) (a : ℕ → B)
    (h : ∀ n m, m ≤ n → a n ≤ (y.val m)ᶜ) : T a = ⊥ := by
  rw [← inf_top_eq (T a), ← y.total, inf_iSup_eq]
  refine bot_unique (iSup_le fun m => ?_)
  by_contra hn
  have ht : T (fun n => a n ⊓ y.val m) ≠ ⊥ := by
    rw [T.inf a (fun _ => y.val m), T.const_apply]
    exact ne_of_not_le hn
  obtain ⟨n, hn, hne⟩ := T.positive ht m
  exact hne (disjoint_iff.mp (le_compl_iff_disjoint_right.mp (h n m hn)))

theorem cohen_dom (hκ : κ.IsRegular) (hu : ℵ₀ < κ)
    (hc : ∀ i, (E.atStep i).Converges κ)
    (f : κ.ord.ToType → I) (hf : Function.Injective f) (c : ∀ j, E.Cohen (f j)) :
    Thinning.Escape (escape 2) κ (Set.univ : Set (RealName (E.Val ⊤))) := by
  let x (j : κ.ord.ToType) := (c j).read (show f j ∈ (⊤ : Window D.layout) from trivial)
  refine escape_of_few hκ 2 x fun y => ?_
  by_contra hn
  obtain ⟨N, J, hsize, htail⟩ := uniform_tail hκ hu
    (fun j n => NatName.test (· ≤ ·) (x j n) (y n)) (le_of_not_gt hn)
  choose p hp using fun j : J => exists_basic (htail j j.property)
  let length (j : J) := ((c j).word (p j (f j))).length
  obtain ⟨u, k, hk, hlim⟩ := E.relative_limit hκ hu hc hsize
    (fun j : J => f j) (fun _ _ he => Subtype.ext (hf he)) p length
  let l := max N k
  have hlen (n : ℕ) : length (u n) ≤ l := (hk n).le.trans (le_max_right _ _)
  choose a ha hword using fun n : ℕ =>
    (c (u n)).extend_at (t := ⊤) (p (u n)) l (hlen n) (n + 1)
  let q (n : ℕ) := (p (u n)).put (f (u n)) (a n)
  obtain ⟨z, T, hz⟩ := hlim q (fun n _ hi => Assignment.put_of_ne _ hi _)
  have hb : T (fun n => E.basic ⊤ (q n)) = ⊥ := by
    refine no_unbounded_integer T (y l) _ fun n m hmn => ?_
    have hpos : E.basic ⊤ (q n) ≤ (x (u n) l).val (n + 1) := by
      obtain ⟨h₁, h₂⟩ := hword n
      exact (c (u n)).certifies (by simp only [q, Assignment.put_at]; exact h₁)
        (by simpa only [q, Assignment.put_at] using h₂)
    have hdom := ((ha n).basic.trans (hp (u n))).trans (iInf₂_le l (le_max_left _ _))
    exact (le_inf hpos hdom).trans
      (test_le_compl _ _ (· ≤ ·) (show ¬ n + 1 ≤ m from by omega))
  exact E.basic_ne_bot _ _ (bot_unique (hz.trans hb.le))

end TopologyByExample.Forcing.Preparation.Engine
