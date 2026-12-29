/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.Canopy

/-!
# Extending a tournament from dense words

Declare a comparison when two neighbourhoods compare uniformly on finite words. Density
makes the two possible comparisons mutually exclusive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

open Solutions.TbeOp0906

namespace Canopy

variable {P : Palette} {x y : Canopy P}

private theorem tree_irrefl (u : List Bool) : ¬ tree u u := by
  rw [tree_of_comparable (Or.inl (List.prefix_refl u))]
  simp [tau]

/-- Orientation on an entire rectangle of finite words. -/
def Arrow (x y : Canopy P) : Prop :=
  ∃ U ∈ 𝓝 x, ∃ V ∈ 𝓝 y, ∀ u v, word u ∈ U → word v ∈ V → tree u v

/-- Reverse comparisons contradict the tournament on a dense set. -/
theorem Arrow.asymm (h : Arrow x y) : ¬ Arrow y x := by
  obtain ⟨U, hU, V, hV, huv⟩ := h
  rintro ⟨W, hW, Z, hZ, hwz⟩
  obtain ⟨_, ⟨hu, hz⟩, u, rfl⟩ :=
    mem_closure_iff_nhds.mp (dense_words x) _ (inter_mem hU hZ)
  obtain ⟨_, ⟨hv, hw⟩, v, rfl⟩ :=
    mem_closure_iff_nhds.mp (dense_words y) _ (inter_mem hV hW)
  have h := huv u v hu hv
  have hn : u ≠ v := by rintro rfl; exact tree_irrefl _ h
  exact ((isTournament_tree u v hn).mp h) (hwz v u hw hz)

/-- Comparisons only hold between distinct points. -/
theorem Arrow.ne (h : Arrow x y) : x ≠ y := by
  rintro rfl
  exact h.asymm h

/-- The arrow relation is open on the product. -/
theorem Arrow.eventually (h : Arrow x y) :
    ∀ᶠ z : Canopy P × Canopy P in 𝓝 (x, y), Arrow z.1 z.2 := by
  obtain ⟨U, hU, V, hV, huv⟩ := h
  filter_upwards [prod_mem_nhds (eventually_eventually_nhds.mpr hU)
    (eventually_eventually_nhds.mpr hV)] with z hz using ⟨U, hz.1, V, hz.2, huv⟩

/-- Uniformly compared pairs are separated. -/
theorem Arrow.disjoint (h : Arrow x y) : Disjoint (𝓝 x) (𝓝 y) := by
  obtain ⟨U, hU, V, hV, huv⟩ := h
  refine Filter.disjoint_iff.mpr ⟨interior U, interior_mem_nhds.mpr hU,
    interior V, interior_mem_nhds.mpr hV, disjoint_left.mpr ?_⟩
  intro p hp hq
  obtain ⟨_, ⟨hu, hv⟩, u, rfl⟩ := mem_closure_iff_nhds.mp (dense_words p) _
    (inter_mem (mem_interior_iff_mem_nhds.mp hp) (mem_interior_iff_mem_nhds.mp hq))
  exact tree_irrefl u (huv u u hu hv)

/-- Incomparable prefixes determine the comparison of the extended words. -/
theorem tree_extend {u v w t : List Bool} (hne : ¬ (u <+: v ∨ v <+: u))
    (hu : u <+: w) (hv : v <+: t) : tree w t ↔ tree u v := by
  have h (a : List Bool) (ha : u <+: a) (hb : v <+: a) : False := by
    rcases le_total u.length v.length with h | h
    · exact hne (Or.inl (List.prefix_of_prefix_length_le ha hb h))
    · exact hne (Or.inr (List.prefix_of_prefix_length_le hb ha h))
  have ht : ¬ (w <+: t ∨ t <+: w) := by
    rintro (h' | h')
    · exact h t (hu.trans h') hv
    · exact h w hu (hv.trans h')
  rw [tree_of_incomparable ht, tree_of_incomparable hne]
  obtain ⟨a, ha⟩ := hu
  obtain ⟨b, hb⟩ := hv
  rw [← ha, ← hb]
  exact append_lt_append_iff _ _ _ _ (fun h => hne (Or.inl h)) (fun h => hne (Or.inr h))

/-- Match a finite prefix of a padded word. -/
theorem prefix_pad {w : List Bool} {f : Bits} {k : ℕ} (hk : k < w.length)
    (h : ∀ i < k, pad w i = f i) : pre f k <+: w := by
  rw [List.prefix_iff_eq_take, length_pre]
  apply List.ext_getElem
  · simp [hk.le]
  · intro i hi hi'
    have hik : i < k := by simpa using hi
    have hiw := hik.trans hk
    have he := h i hik
    rw [pad, dite_eq_left hiw] at he
    rw [getElem_pre, List.getElem_take]
    exact he.symm

/-- Near a branch point, finite words stabilize every finite branch prefix and every
comparison against a fixed length. -/
theorem near_head (hx : ∀ w, x ≠ word w) (k : ℕ) :
    ∃ U ∈ 𝓝 x, ∀ w, word w ∈ U → pre (tag x).1 k <+: w ∧ k < w.length ∧
      (tau k w.length ↔ (tag x).2 k = true) := by
  have eqb (b : Bool) : ∀ᶠ c in 𝓝 b, c = b := (isOpen_discrete {b}).mem_nhds rfl
  have hb (i : ℕ) : ∀ᶠ q : Label in 𝓝 (tag x), q.1 i = (tag x).1 i :=
    ((show Continuous (fun z : Label => z.1 i) by fun_prop).tendsto (tag x)).eventually
      (eqb _)
  have hc : ∀ᶠ q : Label in 𝓝 (tag x), q.2 k = (tag x).2 k :=
    ((show Continuous (fun z : Label => z.2 k) by fun_prop).tendsto (tag x)).eventually
      (eqb _)
  have ha : ∀ᶠ q : Label in 𝓝 (tag x), ∀ i < k, q.1 i = (tag x).1 i :=
    (eventually_all_finite (finite_Iio k)).mpr fun i _ => hb i
  refine ⟨_, window hx (ha.and hc) k, ?_⟩
  intro w hw
  have hi : (ink w).2 k = (tag x).2 k := hw.1.2
  exact ⟨prefix_pad hw.2 hw.1.1, hw.2, by rw [← hi]; simp [ink]⟩

end Canopy

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
