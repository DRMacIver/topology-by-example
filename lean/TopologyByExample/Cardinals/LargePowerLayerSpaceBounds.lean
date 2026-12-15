/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerLayerSpace

/-!
# Chain conditions and covers of the layered space

Two compatible finite vectors of conditions give a point in both basic
open sets one layer later. For a cover, first choose one set at each
special label. At most κ points can remain in any one layer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers.Point

variable {κ μ : Cardinal.{0}}

variable {s : Scheme κ μ}

/-- A vector extending the tests in a given layer gives a point of every
basic open set of that intensity whose conditions it extends. -/
theorem next_layer (t : List ℕ) (n : ℕ) (f : Fin (t.length + 1) → s.P) :
    ∃ y : Point s, ∀ x : Point s, x.tag = t →
      (∀ i : Fin (t.length + 1), x.condition n i ≤ f i) → y ∈ x.basic n := by
  obtain ⟨a, ha⟩ := record_surjective s (List.ofFn f)
  let y : Point s := ⟨t ++ [n], .inl a⟩
  refine ⟨y, ?_⟩
  rintro ⟨u, b⟩ rfl h
  change ∀ i : Fin (u.length + 1), (Point.mk u b : Point s).condition n i ≤ f i at h
  refine ⟨0, by simp [level, y], ?_, ?_, ?_⟩
  · intro i hi
    change i < u.length at hi
    simp [intensity, y, List.getElem?_append_left hi, List.getElem?_eq_getElem hi]
  · simp [intensity, y, level]
  · intro i hi
    change i ≤ u.length at hi
    have hy : i < y.level := by simpa [level, y] using hi
    have he : y.condition 0 i = f ⟨i, Nat.lt_succ_of_le hi⟩ := by
      rw [condition, ite_eq_left hy]
      change (record s a)[i]?.getD s.bot = _
      rw [ha, List.getElem?_eq_getElem (by simpa using hi), List.getElem_ofFn]
      rfl
    rw [he]
    exact h ⟨i, Nat.lt_succ_of_le hi⟩

private theorem bound_cells {I : Type} (t : List ℕ) (n : ℕ) (x : I → Point s)
    (ht : ∀ i, (x i).tag = t)
    (hd : ∀ i j, (∃ y, y ∈ (x i).basic n ∧ y ∈ (x j).basic n) → i = j) : #I ≤ κ := by
  let F (i : I) (a : Fin (t.length + 1)) := (x i).condition n a
  have he (i j : I) (h : ∀ a, ∃ p, F i a ≤ p ∧ F j a ≤ p) : i = j := by
    choose f hf hg using h
    obtain ⟨y, hy⟩ := next_layer t n f
    exact hd i j ⟨y, hy _ (ht i) hf, hy _ (ht j) hg⟩
  have hi : Injective F := by
    intro i j hij
    exact he i j fun a ↦ ⟨F j a, (congrFun hij a).le, le_rfl⟩
  rw [← mk_range_eq F hi]
  by_contra! h
  obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, hne, hj⟩ := s.merge _ h
  exact hne (congrArg F (he i j hj))

theorem cellularity_le (s : Scheme κ μ) : cellularity (Point s) ≤ κ := by
  rw [cellularity_le_iff s.countable_le]
  intro U ho hd
  have hv (u : U) : ∃ x : Point s, ∃ n, x.basic n ⊆ u.val := by
    obtain ⟨x, hx⟩ := (ho _ u.property).2
    exact ⟨x, open_iff.mp (ho _ u.property).1 x hx⟩
  choose x n h using hv
  let f (u : U) := ((x u).tag, n u)
  refine (mk_le_mk_mul_of_mk_preimage_le (c := κ) f ?_).trans
    ((mul_le_mul' (mk_le_aleph0.trans s.countable_le) le_rfl).trans_eq
      (Cardinal.mul_eq_self s.countable_le))
  rintro ⟨t, k⟩
  let I := ↥(f ⁻¹' {(t, k)})
  have hf (u : I) : f u.val = (t, k) := u.property
  apply bound_cells t k (fun u : I ↦ x u.val) (fun u ↦ congrArg Prod.fst (hf u))
  rintro u v ⟨y, hy, hz⟩
  by_contra hne
  have hsub (w : I) : (x w.val).basic k ⊆ w.val.val := by
    have he : n w.val = k := congrArg Prod.snd (hf w)
    exact (basic_mono _ he.le).trans (h w.val)
  have hdisj := hd u.val.property v.val.property
    (fun he ↦ hne (Subtype.ext (Subtype.ext he)))
  exact Set.disjoint_left.mp hdisj (hsub u hy) (hsub v hz)

private theorem captured {t : List ℕ} {b : s.S} {a : s.A} {n m : ℕ}
    (h : s.test (.inr b) n ≤ s.test (.inl a) m) :
    (⟨t, .inl a⟩ : Point s) ∈ basic (⟨t, .inr b⟩ : Point s) n := by
  let k := max n m
  refine ⟨k, le_rfl, fun i hi ↦ ?_, ?_, ?_⟩
  · simp [intensity, List.getElem?_eq_getElem (show i < t.length from hi)]
  · simp [intensity, level, k]
  · intro i hi
    change i ≤ t.length at hi
    rcases hi.eq_or_lt with rfl | hl
    · simpa [condition, level] using h.trans (s.mono _ (le_max_right n m))
    · simpa [condition, level, hl] using s.least ((record s a)[i]?.getD s.bot)

theorem lindelofDegree_le (s : Scheme κ μ) : lindelofDegree (Point s) ≤ κ := by
  rw [lindelofDegree_le_iff s.countable_le]
  intro U ho hcov
  have hp (p : Point s) : ∃ u ∈ U, p ∈ u := mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose u hu hm using hp
  let v (p : List ℕ × s.S) := u ⟨p.1, .inr p.2⟩
  let R (t : List ℕ) : Set s.A :=
    {a | ∀ b : s.S, (⟨t, .inl a⟩ : Point s) ∉ v (t, b)}
  have hr (t : List ℕ) : #(R t) ≤ κ := by
    by_contra! hi
    obtain ⟨b, hb⟩ := s.capture _ hi
    obtain ⟨n, hn⟩ := open_iff.mp (ho _ (hu _)) _ (hm (⟨t, .inr b⟩ : Point s))
    obtain ⟨a, ha, m, he⟩ := hb n
    exact ha b (hn (captured he))
  let w (p : Σ t, R t) := u ⟨p.1, .inl p.2.val⟩
  refine ⟨range v ∪ range w, union_subset (range_subset_iff.mpr fun _ ↦ hu _)
    (range_subset_iff.mpr fun _ ↦ hu _), ?_, ?_⟩
  · have hv : #(List ℕ × s.S) ≤ κ := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' (mk_le_aleph0.trans s.countable_le) s.mk_S).trans_eq
        (Cardinal.mul_eq_self s.countable_le)
    have hw : #(Σ t, R t) ≤ κ := by
      rw [mk_sigma]
      exact (sum_le_mk_mul_iSup _).trans (Cardinal.mul_le_of_le s.countable_le
        (mk_le_aleph0.trans s.countable_le) (ciSup_le' hr))
    exact (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans hv)
      (mk_range_le.trans hw)).trans_eq (Cardinal.add_eq_self s.countable_le))
  · refine eq_univ_of_forall ?_
    rintro ⟨t, a | b⟩
    · by_cases ha : a ∈ R t
      · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨t, a, ha⟩ : Σ t, R t)), hm _⟩
      obtain ⟨b, hb⟩ := not_forall.mp ha
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self (t, b)), not_not.mp hb⟩
    exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self (t, b)), hm _⟩

end TopologyByExample.Cardinals.Layers.Point
