/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.StableField
public import TopologyByExample.Theorems.SparseTwin036

/-!
# Countable compact subsets of a generated real subfield

On a stable Cantor set, countability of compact subsets passes from a family of generators
to its field. Induct on the number of variables in an expression. A large compact set of
values avoiding all smaller arities can only come from tuples of the given generators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.RealFieldTerms

/-- Enumerate a finite subset of the real line. -/
theorem exists_tuple (F : Finset ℝ) : ∃ x : Fin F.card → ℝ, range x = (F : Set ℝ) := by
  let e := Fintype.equivFinOfCardEq (Fintype.card_coe F)
  refine ⟨(Subtype.val : F → ℝ) ∘ e.symm, ?_⟩
  rw [range_comp, e.symm.surjective.range_eq, image_univ]
  exact Subtype.range_coe

private noncomputable def values (C : Set ℝ) (n : ℕ) :=
  ⋃ u : Term (Fin n), u.eval '' Set.univ.pi fun _ ↦ C

private theorem mem_values {C : Set ℝ} {z : ℝ} {F : Finset ℝ}
    (hf : (F : Set ℝ) ⊆ C) (hz : z ∈ Subfield.closure (F : Set ℝ)) :
    z ∈ values C F.card := by
  obtain ⟨x, hx⟩ := exists_tuple F
  obtain ⟨u, hu⟩ := Term.exists_eval (x := x) (by rwa [hx])
  exact mem_iUnion.mpr ⟨u, x, fun i _ ↦ hf (hx ▸ mem_range_self i), hu⟩

variable {C H K : Set ℝ}

private theorem Stable.coordinates (h : Stable C) (hs : H ⊆ C) {n : ℕ} (u : Term (Fin n))
    {x : Fin n → ℝ} (hx : ∀ i, x i ∈ C) (hz : u.eval x ∈ Subfield.closure H)
    (hmin : ∀ m < n, u.eval x ∉ values C m) : ∀ i, x i ∈ H := by
  classical
  intro i
  by_contra hi
  obtain ⟨T, ht, hz'⟩ := exists_finite_generators hz
  let S := Finset.univ.image x
  have hs' : (S : Set ℝ) ⊆ C := by
    intro y hy
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hy
    exact hx j
  have he (j) : x j ∈ S := Finset.mem_image_of_mem _ (Finset.mem_univ j)
  have hu : u.eval x ∈ Subfield.closure (S : Set ℝ) :=
    u.eval_mem fun j ↦ Subfield.subset_closure (he j)
  have he' := h.mem_closure_erase hs' (ht.trans hs) hu hz' (he i) (fun hit ↦ hi (ht hit))
  have hcard : S.card ≤ n := by simpa only [Finset.card_univ, Fintype.card_fin] using
    (Finset.card_image_le (s := Finset.univ) (f := x))
  have hlt := (Finset.card_erase_lt_of_mem (he i)).trans_le hcard
  exact hmin _ hlt (mem_values ((Finset.coe_subset.mpr (Finset.erase_subset _ _)).trans hs') he')

private theorem term_countable (h : Stable C) (hc : IsCompact C) (hs : H ⊆ C)
    (hh : ∀ A : Set ℝ, IsCompact A → A ⊆ H → A.Countable)
    (hk : IsCompact K) (hks : K ⊆ Subfield.closure H) {n : ℕ}
    (ih : ∀ m < n, (K ∩ values C m).Countable) (u : Term (Fin n)) :
    (K ∩ u.eval '' (Set.univ.pi fun _ ↦ C)).Countable := by
  let D := Set.univ.pi fun _ : Fin n ↦ C
  have hd : IsCompact D := isCompact_univ_pi fun _ ↦ hc
  have ha := hk.inter (hd.image u.continuous_eval)
  by_contra hu
  obtain ⟨e, he, hec, hei⟩ := ha.isClosed.exists_nat_bool_injection_of_not_countable hu
  have hbad : (⋃ m < n, K ∩ values C m).Countable :=
    countable_iUnion fun m ↦ countable_iUnion (ih m)
  obtain ⟨j, hj, hji, hje, hdis⟩ :=
    ScaleSets.exists_cantor_copy_avoiding_countable e hec hei hbad
  have hsub := hje.trans he
  let T := D ∩ u.eval ⁻¹' range j
  have ht : IsCompact T :=
    hd.inter_right ((isCompact_range hj).isClosed.preimage u.continuous_eval)
  have hproj (i : Fin n) : ((fun x ↦ x i) '' T).Countable := by
    apply hh _ (ht.image (continuous_apply i))
    rintro _ ⟨x, ⟨hx, hmx⟩, rfl⟩
    have hz : u.eval x ∈ K := (hsub hmx).1
    exact h.coordinates hs u (fun l ↦ hx l (mem_univ _)) (hks hz) (fun m hm hv ↦
      disjoint_left.mp hdis hmx (mem_iUnion₂.mpr ⟨m, hm, hz, hv⟩)) i
  have hprod := countable_univ_pi (π := fun _ : Fin n ↦ ℝ)
    (s := fun i ↦ (fun x : Fin n → ℝ ↦ x i) '' T) hproj
  have htu : T.Countable := by
    apply hprod.mono
    intro x hx i _
    exact ⟨x, hx, rfl⟩
  have hjc : (range j).Countable := by
    apply (htu.image u.eval).mono
    intro y hy
    obtain ⟨x, hx, rfl⟩ := (hsub hy).2
    exact ⟨x, ⟨hx, hy⟩, rfl⟩
  have hpre := hjc.preimage hji
  rw [preimage_range, countable_univ_iff] at hpre
  exact ScaleSets.not_countable_cantor hpre

/-- If every compact subset of a family of stable generators is countable, the
same holds for the subfield they generate. -/
theorem Stable.countable_compact (h : Stable C) (hc : IsCompact C) (hs : H ⊆ C)
    (hh : ∀ A : Set ℝ, IsCompact A → A ⊆ H → A.Countable)
    (hk : IsCompact K) (hks : K ⊆ Subfield.closure H) : K.Countable := by
  have hind (n : ℕ) : (K ∩ values C n).Countable := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      rw [values, inter_iUnion]
      exact countable_iUnion (term_countable h hc hs hh hk hks ih)
  apply (countable_iUnion hind).mono
  intro z hz
  obtain ⟨F, hf, hz'⟩ := exists_finite_generators (hks hz)
  exact mem_iUnion.mpr ⟨F.card, hz, mem_values (hf.trans hs) hz'⟩

end TopologyByExample.RealFieldTerms
