/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4200.Concrete
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# The key lemma of Brandenburg and Mysior

Let `Z` split the sequences `ℕ → α` into classes so that every set of the family `fam R` of full
cardinality `λ = #(ℕ → α)` meets every class in `λ` points, and suppose `#R` is below the
cofinality of `λ`. If `g` maps the neighbourhood data `nd Z` continuously into a Hausdorff space
`R`, with limit `ya` at the lower end and `yb` at the upper end, then `ya = yb` (`key`).

This is Lemma 2 of H. Brandenburg and A. Mysior, *For every Hausdorff space Y there exists a
non-trivial Moore space on which all continuous functions into Y are constant*, Pacific J. Math.
111 (1984) 1–8 (read in full), whose argument we follow: a pigeonhole step in a class near the
lower end gives a value `y0` taken on `λ` diagonal points of that class, and an induction carries
this to every later class, using the separation of `y0` from each other value by disjoint open
sets. The paper concludes through `f(+∞) ∈ V` for every neighbourhood `V` of `f(-∞)`; here the
same contradiction is reached from disjoint neighbourhoods of `ya` and `yb`. In place of the
paper's family of intersections of at most `κ` sets of type `F_σ`, the partition is taken for the
family `fam R` of intersections, indexed by `R`, of countable unions of closed sets described by
sets of finite prefixes, which is all the induction uses.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.BrandenburgMysior

section Prefix

variable {α : Type}

/-- The finite prefixes of the members of a set of sequences. -/
def prefixes (S : Set (ℕ → α)) : Set (List α) := {L | ∃ x ∈ S, L = prefixList L.length x}

/-- A set lies in the closed set described by its prefixes. -/
theorem subset_closedOf_prefixes (S : Set (ℕ → α)) : S ⊆ closedOf (prefixes S) :=
  fun x hx k => ⟨x, hx, by simp [prefixList]⟩

/-- A point of the closure of `S` agrees with some member of `S` on any initial segment. -/
theorem agree_of_mem_closedOf_prefixes {S : Set (ℕ → α)} {z : ℕ → α}
    (hz : z ∈ closedOf (prefixes S)) (k : ℕ) : ∃ x ∈ S, Agree k z x := by
  obtain ⟨x, hx, he⟩ := hz k
  refine ⟨x, hx, fun i hi => ?_⟩
  simp only [prefixList, List.length_ofFn] at he
  have := congrFun (List.ofFn_inj.1 he) ⟨i, hi⟩
  simpa using this

/-- A set of infinite cardinality is nonempty. -/
theorem nonempty_of_mk_eq {S : Set α} {c : Cardinal} (h : #S = c) (hc : ℵ₀ ≤ c) :
    S.Nonempty := by
  rw [← Set.nonempty_coe_sort, ← Cardinal.mk_ne_zero_iff, h]
  exact (aleph0_pos.trans_le hc).ne'

end Prefix

variable {α R : Type} [TopologicalSpace R] [T2Space R] {Z : (ℕ → α) → ℤ}

/-- The induction step of the key lemma. -/
theorem key_step
    (hZ : ∀ c : R → ℕ → Set (List α), #(fam R c) = #(ℕ → α) →
      ∀ l : ℤ, #(↥(fam R c ∩ Z ⁻¹' {l})) = #(ℕ → α))
    (g : (ℕ → α) × (ℕ → α) → R)
    (hii : ∀ s, ∀ V ∈ 𝓝 (g s), ∃ n, ∀ t ∈ (nd Z).B n s, g t ∈ V)
    (y0 : R) (l : ℤ) (h : #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {l})) = #(ℕ → α)) :
    #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {l + 1})) = #(ℕ → α) := by
  classical
  -- disjoint open sets separating `y0` from each other value
  have hsep : ∀ y, y ≠ y0 → ∃ W W' : Set R, IsOpen W ∧ IsOpen W' ∧ y0 ∈ W ∧ y ∈ W' ∧
      Disjoint W W' := fun y hy => by
    obtain ⟨W, W', hW, hW', h0, h1, hd⟩ := t2_separation (Ne.symm hy)
    exact ⟨W, W', hW, hW', h0, h1, hd⟩
  choose! W W' hW hW' hW0 hW'1 hWd using hsep
  let A0 : Set (ℕ → α) := {x | g (x, x) = y0} ∩ Z ⁻¹' {l}
  let An : R → ℕ → Set (ℕ → α) := fun y n => {x | x ∈ A0 ∧ ∀ t ∈ U Z n x, g t ∈ W y}
  let c : R → ℕ → Set (List α) := fun y n => if y = y0 then univ else prefixes (An y n)
  have hA0 : A0 ⊆ fam R c := by
    intro x hx
    refine mem_iInter.2 fun y => ?_
    by_cases hy : y = y0
    · exact mem_iUnion.2 ⟨0, fun k => by simp [c, hy]⟩
    · have hgx : g (x, x) = y0 := hx.1
      obtain ⟨n, hn⟩ := hii (x, x) (W y) ((hW y hy).mem_nhds (hgx ▸ hW0 y hy))
      refine mem_iUnion.2 ⟨n, ?_⟩
      simp only [c, hy, ↓reduceIte]
      refine subset_closedOf_prefixes _ ⟨hx, fun t ht => hn t ?_⟩
      rwa [nd_B_diag]
  have hG : #(fam R c) = #(ℕ → α) :=
    le_antisymm (mk_set_le _) (h ▸ mk_le_mk_of_subset hA0)
  have hsub : fam R c ∩ Z ⁻¹' {l + 1} ⊆ {x | g (x, x) = y0} ∩ Z ⁻¹' {l + 1} := by
    rintro z ⟨hzG, hzl⟩
    refine ⟨?_, hzl⟩
    by_contra hy
    set y := g (z, z) with hydef
    have hy' : y ≠ y0 := hy
    have hzc := mem_iInter.1 hzG y
    obtain ⟨n, hn⟩ := mem_iUnion.1 hzc
    simp only [c, hy', ↓reduceIte] at hn
    obtain ⟨m, hm⟩ := hii (z, z) (W' y) ((hW' y hy').mem_nhds (hW'1 y hy'))
    obtain ⟨x, ⟨⟨hx0, hxl⟩, hxW⟩, hxz⟩ :=
      agree_of_mem_closedOf_prefixes hn (max m n)
    have hZx : Z x = l := hxl
    have hZz : Z z = l + 1 := hzl
    have h1 : g (x, z) ∈ W y :=
      hxW _ (horiz_mem_U (by omega) (hxz.symm.mono (le_max_right _ _)))
    have h2 : g (x, z) ∈ W' y := hm _ (by
      rw [nd_B_diag]
      exact vert_mem_U (by omega) (hxz.mono (le_max_left _ _)))
    exact disjoint_left.1 (hWd y hy') h1 h2
  exact le_antisymm (mk_set_le _) ((hZ c hG (l + 1)).symm.le.trans (mk_le_mk_of_subset hsub))

/-- Lemma 2 of Brandenburg and Mysior, for the neighbourhood data `nd Z`. -/
theorem key (hlam : ℵ₀ ≤ #(ℕ → α)) (hcof : #R < (#(ℕ → α)).ord.cof)
    (hZ : ∀ c : R → ℕ → Set (List α), #(fam R c) = #(ℕ → α) →
      ∀ l : ℤ, #(↥(fam R c ∩ Z ⁻¹' {l})) = #(ℕ → α))
    (g : (ℕ → α) × (ℕ → α) → R) (ya yb : R)
    (hi : ∀ V ∈ 𝓝 ya, ∃ n, ∀ s ∈ (nd Z).Um n, g s ∈ V)
    (hii : ∀ s, ∀ V ∈ 𝓝 (g s), ∃ n, ∀ t ∈ (nd Z).B n s, g t ∈ V)
    (hiii : ∀ V ∈ 𝓝 yb, ∃ n, ∀ s ∈ (nd Z).Up n, g s ∈ V) : ya = yb := by
  by_contra hab
  obtain ⟨V, V', hV, hV', ha, hb, hd⟩ := t2_separation hab
  obtain ⟨n, hn⟩ := hi V (hV.mem_nhds ha)
  obtain ⟨n', hn'⟩ := hiii V' (hV'.mem_nhds hb)
  set i0 : ℤ := -(n : ℤ) - 1
  have hfam : fam R (fun _ _ => (Set.univ : Set (List α))) = Set.univ := by
    ext z
    simp [fam, closedOf]
  have hZi0 : #(↥(Z ⁻¹' {i0})) = #(ℕ → α) := by
    have := hZ (fun _ _ => Set.univ) (by rw [hfam, mk_univ]) i0
    rwa [hfam, univ_inter] at this
  obtain ⟨y0, hy0⟩ := infinite_pigeonhole_card (fun x : ↥(Z ⁻¹' {i0}) => g (x.val, x.val))
    (#(ℕ → α)) hZi0.ge hlam hcof
  have hA : #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {i0})) = #(ℕ → α) := by
    refine le_antisymm (mk_set_le _) (hy0.trans ?_)
    exact mk_le_of_injective (f := fun x => ⟨x.val.val, x.property, x.val.property⟩)
      fun x y he => Subtype.ext (Subtype.ext (by simpa using congrArg Subtype.val he))
  have hall : ∀ k : ℕ, #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {i0 + k})) = #(ℕ → α) := by
    intro k
    induction k with
    | zero => simpa using hA
    | succ k ih =>
      have := key_step hZ g hii y0 _ ih
      rwa [Nat.cast_succ, ← add_assoc]
  obtain ⟨x, hx1, hx2⟩ := nonempty_of_mk_eq hA hlam
  have hy0V : y0 ∈ V := by
    rw [← (hx1 : g (x, x) = y0)]
    exact hn _ (diag_mem_nd_Um (by rw [(hx2 : Z x = i0)]; omega))
  obtain ⟨x', hx1', hx2'⟩ := nonempty_of_mk_eq (hall (n' + n + 2)) hlam
  have hy0V' : y0 ∈ V' := by
    rw [← (hx1' : g (x', x') = y0)]
    refine hn' _ (diag_mem_nd_Up ?_)
    rw [(hx2' : Z x' = i0 + ((n' + n + 2 : ℕ) : ℤ))]
    push_cast
    omega
  exact disjoint_left.1 hd hy0V hy0V'

end TopologyByExample.BrandenburgMysior
