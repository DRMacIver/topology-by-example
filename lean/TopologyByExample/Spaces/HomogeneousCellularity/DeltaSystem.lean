/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Data.Finset.Card
public import Mathlib.Order.Zorn

/-!
# General finite Δ-system lemma

For any regular uncountable cardinal `θ` and any family `(F i)_{i ∈ I}` of finite sets
indexed by a set `I` of cardinality at least `θ`, there exists a subset `J ⊆ I` of
cardinality at least `θ` and a finite root `Δ` such that `F i ∩ F j = Δ` for all distinct
`i, j ∈ J`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.HomogeneousCellularity

universe u

/-- Pigeonhole principle for a regular cardinal `θ`: if `f : ι → α` with `#α < θ` and `θ ≤ #ι`,
then some fiber has cardinality at least `θ`. -/
theorem exists_fiber_card_ge_of_isRegular {ι α : Type u} {θ : Cardinal.{u}}
    (hθ : θ.IsRegular) (hα : #α < θ) (hι : θ ≤ #ι) (f : ι → α) :
    ∃ a : α, θ ≤ #{i : ι // f i = a} := by
  by_contra h
  push Not at h
  have hlt : Cardinal.sum (fun a : α => #{i : ι // f i = a}) < θ :=
    Cardinal.sum_lt_of_isRegular hθ hα h
  have hsum : Cardinal.sum (fun a : α => #{i : ι // f i = a}) = #ι := by
    rw [← Cardinal.mk_sigma]
    exact Cardinal.mk_congr (Equiv.sigmaFiberEquiv f)
  exact not_le_of_gt (hsum ▸ hlt) hι

/-- Finite Δ-system lemma for any regular uncountable cardinal `θ` (uniform cardinality bound). -/
private theorem exists_delta_system_le {ι R : Type u} [DecidableEq R] {θ : Cardinal.{u}}
    (hθ : θ.IsRegular) (hθ_unc : ℵ₀ < θ) :
    ∀ n : ℕ, ∀ (I : Set ι) (F : ι → Finset R),
      θ ≤ #I → (∀ i ∈ I, (F i).card ≤ n) →
      ∃ J ⊆ I, θ ≤ #J ∧ ∃ Δ : Finset R, ∀ i ∈ J, ∀ j ∈ J, i ≠ j → F i ∩ F j = Δ
  | 0, I, F, hI, hcard => by
    refine ⟨I, Subset.rfl, hI, ∅, fun i hi j _ _ => ?_⟩
    have hi0 : F i = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hcard i hi))
    simp [hi0]
  | n + 1, I, F, hI, hcard => by
    -- Take a maximal subset `M ⊆ I` whose images under `F` are pairwise disjoint.
    let P : Set (Set ι) :=
      {M | M ⊆ I ∧ ∀ i ∈ M, ∀ j ∈ M, i ≠ j → Disjoint (F i) (F j)}
    have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ ub ∈ P, ∀ s ∈ c, s ⊆ ub := by
      intro c hc hch
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
      · exact sUnion_subset fun s hs => (hc hs).1
      · intro i hi j hj hij
        obtain ⟨s₁, hs₁, his₁⟩ := mem_sUnion.mp hi
        obtain ⟨s₂, hs₂, hjs₂⟩ := mem_sUnion.mp hj
        rcases hch.total hs₁ hs₂ with h12 | h21
        · exact (hc hs₂).2 i (h12 his₁) j hjs₂ hij
        · exact (hc hs₁).2 i his₁ j (h21 hjs₂) hij
    obtain ⟨M, hMP, hMmax⟩ := zorn_subset P hchain
    by_cases hM : θ ≤ #M
    · refine ⟨M, hMP.1, hM, ∅, fun i hi j hj hij => ?_⟩
      exact Finset.disjoint_iff_inter_eq_empty.mp (hMP.2 i hi j hj hij)
    · push Not at hM
      -- `U = ⋃ i ∈ M, F i` has cardinality `< θ`.
      let U : Set R := ⋃ i : M, (F i.val : Set R)
      have hU_lt : #U < θ := by
        have hle : #U ≤ Cardinal.sum (fun i : M => #(F i.val : Set R)) :=
          Cardinal.mk_iUnion_le_sum_mk
        have hfin : ∀ i : M, #(F i.val : Set R) ≤ (n + 1 : Cardinal.{u}) := by
          intro i
          have hmk : #(F i.val : Set R) = ((F i.val).card : Cardinal.{u}) := by simp
          rw [hmk]
          exact_mod_cast hcard i.val (hMP.1 i.property)
        have hsum_le : Cardinal.sum (fun i : M => #(F i.val : Set R)) ≤
            #M * (n + 1 : Cardinal.{u}) := by
          calc Cardinal.sum (fun i : M => #(F i.val : Set R))
              ≤ Cardinal.sum (fun _i : M => (n + 1 : Cardinal.{u})) :=
                Cardinal.sum_le_sum _ _ hfin
            _ = #M * (n + 1 : Cardinal.{u}) := by simp
        refine lt_of_le_of_lt (hle.trans hsum_le) ?_
        exact Cardinal.mul_lt_of_lt hθ.aleph0_le hM (by exact_mod_cast hθ.nat_lt (n + 1))
      -- Split off empty `F i` if there are `θ` of them.
      let I₀ : Set ι := {i ∈ I | F i = ∅}
      by_cases hI₀ : θ ≤ #I₀
      · refine ⟨I₀, fun _ h => h.1, hI₀, ∅, fun i hi j _ _ => ?_⟩
        simp [hi.2]
      · push Not at hI₀
        let I₁ : Set ι := {i ∈ I | (F i).Nonempty}
        have hI₁ : θ ≤ #I₁ := by
          by_contra hlt
          push Not at hlt
          have hcov : I ⊆ I₀ ∪ I₁ := fun i hi => by
            by_cases hne : (F i).Nonempty
            · exact Or.inr ⟨hi, hne⟩
            · exact Or.inl ⟨hi, Finset.not_nonempty_iff_eq_empty.mp hne⟩
          have hle : #I ≤ #I₀ + #I₁ :=
            (Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_union_le I₀ I₁)
          exact not_le_of_gt (Cardinal.add_lt_of_lt hθ.aleph0_le hI₀ hlt) (hI.trans hle)
        -- Every `i ∈ I₁` intersects `U` by maximality of `M`.
        have hinter : ∀ i : I₁, ∃ u : U, u.val ∈ F i.val := by
          intro ⟨i, hiI, hiNe⟩
          by_contra hno
          push Not at hno
          have hdisj : ∀ j ∈ M, Disjoint (F i) (F j) := by
            intro j hjM
            rw [Finset.disjoint_left]
            intro r hri hrj
            have hrU : r ∈ U := mem_iUnion.mpr ⟨⟨j, hjM⟩, hrj⟩
            exact hno ⟨r, hrU⟩ hri
          have hiM : i ∈ M := by
            have hP' : insert i M ∈ P := by
              refine ⟨insert_subset hiI hMP.1, fun a ha b hb hab => ?_⟩
              rcases mem_insert_iff.mp ha with rfl | haM <;>
              rcases mem_insert_iff.mp hb with rfl | hbM
              · exact (hab rfl).elim
              · exact hdisj b hbM
              · exact (hdisj a haM).symm
              · exact hMP.2 a haM b hbM hab
            exact hMmax hP' (subset_insert i M) (mem_insert i M)
          obtain ⟨r, hri⟩ := hiNe
          exact hno ⟨r, mem_iUnion.mpr ⟨⟨i, hiM⟩, hri⟩⟩ hri
        choose pick hpick using hinter
        obtain ⟨⟨u, _⟩, hu⟩ := exists_fiber_card_ge_of_isRegular hθ hU_lt hI₁ pick
        let I₂ : Set ι := {i ∈ I₁ | u ∈ F i}
        have hI₂ : θ ≤ #I₂ := by
          refine hu.trans (Cardinal.mk_le_of_injective
            (f := fun x : {i : I₁ // pick i = ⟨u, _⟩} => ⟨x.val.val, x.val.property, ?_⟩) ?_)
          · have hx := hpick x.val
            rwa [x.property] at hx
          · intro a b hab
            dsimp only at hab
            exact Subtype.ext (Subtype.ext (Subtype.mk.inj hab))
        let G : ι → Finset R := fun i => (F i).erase u
        have hGcard : ∀ i ∈ I₂, (G i).card ≤ n := by
          intro i hi
          have hle := hcard i hi.1.1
          have hpos : (F i).card = (G i).card + 1 := (Finset.card_erase_add_one hi.2).symm
          omega
        obtain ⟨J, hJI₂, hJθ, Δ, hΔ⟩ :=
          exists_delta_system_le hθ hθ_unc n I₂ G hI₂ hGcard
        refine ⟨J, hJI₂.trans fun _ h => h.1.1, hJθ, insert u Δ, fun i hi j hj hij => ?_⟩
        have hui : u ∈ F i := (hJI₂ hi).2
        have huj : u ∈ F j := (hJI₂ hj).2
        ext r
        simp only [Finset.mem_inter, Finset.mem_insert]
        by_cases hru : r = u
        · subst hru; simp [hui, huj]
        · have hmem := Finset.ext_iff.mp (hΔ i hi j hj hij) r
          simp only [G, Finset.mem_inter, Finset.mem_erase, hru, ne_eq, not_false_eq_true,
            true_and] at hmem
          simp [hru, hmem]

/-- The finite Δ-system lemma for any regular uncountable cardinal `θ`:
given a family `(F i)_{i ∈ I}` of finite sets with `θ ≤ #I`, there is `J ⊆ I`
with `θ ≤ #J` and a finite root `Δ` such that `F i ∩ F j = Δ` for all distinct `i, j ∈ J`. -/
theorem exists_delta_system {ι R : Type u} [DecidableEq R] {θ : Cardinal.{u}}
    (hθ : θ.IsRegular) (hθ_unc : ℵ₀ < θ) (I : Set ι) (F : ι → Finset R) (hI : θ ≤ #I) :
    ∃ J ⊆ I, θ ≤ #J ∧ ∃ Δ : Finset R, ∀ i ∈ J, ∀ j ∈ J, i ≠ j → F i ∩ F j = Δ := by
  have hnat : #(ULift.{u} ℕ) < θ := by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact hθ_unc
  obtain ⟨⟨n⟩, hn⟩ :=
    exists_fiber_card_ge_of_isRegular hθ hnat hI (fun i : I => ULift.up (F i.val).card)
  let Iₙ : Set ι := {i ∈ I | (F i).card = n}
  have hIₙ : θ ≤ #Iₙ := by
    refine hn.trans (Cardinal.mk_le_of_injective
      (f := fun x : {i : I // ULift.up (F i.val).card = ULift.up n} =>
        ⟨x.val.val, x.val.property, ?_⟩) ?_)
    · exact congrArg ULift.down x.property
    · intro a b hab
      dsimp only at hab
      exact Subtype.ext (Subtype.ext (Subtype.mk.inj hab))
  obtain ⟨J, hJsub, hJθ, Δ, hΔ⟩ :=
    exists_delta_system_le hθ hθ_unc n Iₙ F hIₙ (fun i hi => le_of_eq hi.2)
  exact ⟨J, hJsub.trans fun _ h => h.1, hJθ, Δ, hΔ⟩

end TopologyByExample.HomogeneousCellularity
