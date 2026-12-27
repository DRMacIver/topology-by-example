/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.FilterSpace
public import Mathlib.Order.Filter.Ultrafilter.Basic
import TopologyByExample.OpenProblems.Resolved.UltrafilterChoice

/-!
# Filters on a set of rows, and a function on its square

The set `D` consists of the terms `(s, k)` of the strictly increasing sequences `s : ℕ → ℕ` and of
the pairs `(i, n)` of natural numbers. The term `(s, k)` lies in the row `s k`, and `(i, n)` lies in
the row `n`. For both truth values `b` there are filters on `D`: one for each row, one for each
sequence `s`, and one for each pair of sequences in `ℕ × ℕ` that go through disjoint sets of rows,
where `b` selects one sequence of the pair. The last two kinds of filters are images of free
ultrafilters on `ℕ`, chosen so that their images under the row map are distinct. The function
`f₀` on `D × D` has a limit along each product of two of these filters for different values of `b`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.LinkedRows

open FilterSpace

/-- Strictly increasing sequences. -/
abbrev Seq : Type := {s : ℕ → ℕ // StrictMono s}

/-- The isolated points: the terms of the strictly increasing sequences, and pairs of numbers. -/
abbrev D : Type := (Seq × ℕ) ⊕ (ℕ × ℕ)

/-- The row of a point. -/
def rho : D → ℕ
  | Sum.inl p => p.1.val p.2
  | Sum.inr p => p.2

/-- The number that tends to infinity when the points of a row approach the limit of the row. -/
def nu : D → ℕ
  | Sum.inl p => p.1.val (p.2 + 1)
  | Sum.inr p => p.1

/-- Two points are linked if they are terms of the same sequence. -/
def Linked : D → D → Prop
  | Sum.inl p, Sum.inl q => p.1 = q.1
  | _, _ => False

/-- Pairs of sequences of pairs of numbers going through disjoint sets of rows. -/
abbrev Phi : Type := {α : Bool → ℕ → ℕ × ℕ // (∀ b, StrictMono fun k ↦ (α b k).2) ∧
  Disjoint (range fun k ↦ (α true k).2) (range fun k ↦ (α false k).2)}

/-- The sequence of isolated points belonging to an index. -/
def sq (b : Bool) : Phi ⊕ Seq → ℕ → D
  | Sum.inl φ => fun k ↦ Sum.inr (φ.val b k)
  | Sum.inr s => fun k ↦ Sum.inl (s, k)

/-- The filters. -/
def fil (u : Phi ⊕ Seq → Ultrafilter ℕ) (b : Bool) : ℕ ⊕ (Phi ⊕ Seq) → Filter D
  | Sum.inl n => 𝓟 {p | rho p = n} ⊓ comap nu atTop
  | Sum.inr l => map (sq b l) (u l)

/-- The conditions on the ultrafilters: they are free, and their images on the set of rows are
distinct. -/
structure Adm (u : Phi ⊕ Seq → Ultrafilter ℕ) : Prop where
  free : ∀ l, (u l : Filter ℕ) ≤ cofinite
  sep : ∀ l l' b b', l ≠ l' → (u l).map (rho ∘ sq b l) ≠ (u l').map (rho ∘ sq b' l')
  sep' : ∀ φ : Phi, ∀ b b', b ≠ b' →
    (u (Sum.inl φ)).map (rho ∘ sq b (Sum.inl φ)) ≠ (u (Sum.inl φ)).map (rho ∘ sq b' (Sum.inl φ))

theorem strictMono_sq (b : Bool) (l : Phi ⊕ Seq) : StrictMono (rho ∘ sq b l) := by
  rcases l with φ | s
  · exact φ.property.1 b
  · exact s.property

theorem exists_adm : ∃ u, Adm u := by
  let κ : Phi ⊕ Seq → Type := Sum.elim (fun _ ↦ Bool) fun _ ↦ Unit
  have hκ (l) : Finite (κ l) := by
    rcases l with φ | s
    · exact inferInstanceAs (Finite Bool)
    · exact inferInstanceAs (Finite Unit)
  let r : ∀ l, κ l → ℕ → ℕ := fun l ↦ match l with
    | Sum.inl φ => fun b ↦ rho ∘ sq b (Sum.inl φ)
    | Sum.inr s => fun _ ↦ s.val
  have hcard : #(Phi ⊕ Seq) ≤ 𝔠 := by
    have h1 : #Phi ≤ 𝔠 := by
      refine (mk_subtype_le _).trans ?_
      have h : #(Bool → ℕ → ℕ × ℕ) = 𝔠 ^ (2 : Cardinal) := by simp
      rw [h]
      exact (power_le_power_left continuum_ne_zero (ofNat_lt_aleph0 (n := 2)).le).trans_eq
        continuum_power_aleph0
    have h2 : #Seq ≤ 𝔠 := (mk_subtype_le _).trans (by simp)
    rw [mk_sum, lift_id, lift_id]
    exact add_le_of_le aleph0_le_continuum h1 h2
  obtain ⟨u, hu, h1, h2⟩ := UltrafilterChoice.exists_ultrafilters hcard r (fun l k ↦ by
      rcases l with φ | s
      · exact (strictMono_sq k (Sum.inl φ)).injective
      · exact s.property.injective) (fun l k k' hkk' ↦ by
      rcases l with φ | s
      · rcases k with _ | _ <;> rcases k' with _ | _
        · exact absurd rfl hkk'
        · exact φ.property.2.symm
        · exact φ.property.2
        · exact absurd rfl hkk'
      · exact absurd rfl hkk')
  refine ⟨u, hu, fun l l' b b' hne h ↦ ?_, fun φ b b' hne h ↦ hne (h2 (Sum.inl φ) b b' h)⟩
  rcases l with φ | s <;> rcases l' with φ' | s'
  · exact hne (h1 _ _ b b' h)
  · exact hne (h1 _ _ b () h)
  · exact hne (h1 _ _ () b' h)
  · exact hne (h1 _ _ () () h)

variable {u : Phi ⊕ Seq → Ultrafilter ℕ}

/-- The membership in the filter of a row. -/
theorem mem_fil_inl {b : Bool} {n : ℕ} {Q : Set D} :
    Q ∈ fil u b (Sum.inl n) ↔ ∃ j, ∀ p, rho p = n → j ≤ nu p → p ∈ Q := by
  simp only [fil, mem_inf_principal, mem_comap, mem_atTop_sets, inf_comm (𝓟 _)]
  constructor
  · rintro ⟨V, ⟨j, hj⟩, hV⟩
    exact ⟨j, fun p hp hjp ↦ hV (hj _ hjp) hp⟩
  · rintro ⟨j, hj⟩
    exact ⟨Ici j, ⟨j, fun _ h ↦ h⟩, fun p hjp hp ↦ hj p hp hjp⟩

/-- The rows tend to infinity along the images of the ultrafilters. -/
theorem Adm.tendsto_rho (hu : Adm u) (b : Bool) (l : Phi ⊕ Seq) :
    Tendsto rho (fil u b (Sum.inr l)) atTop := by
  refine tendsto_map'_iff.mpr ((strictMono_sq b l).tendsto_atTop.mono_left ?_)
  rw [← Nat.cofinite_eq_atTop]
  exact hu.free l

/-- The points `(i, n)` tend to the limit of the row `n`. -/
theorem tendsto_inr (b : Bool) (n : ℕ) :
    Tendsto (fun i ↦ (Sum.inr (i, n) : D)) atTop (fil u b (Sum.inl n)) := fun Q hQ ↦ by
  obtain ⟨j, hj⟩ := mem_fil_inl.mp hQ
  exact mem_atTop_sets.mpr ⟨j, fun i hi ↦ hj _ rfl hi⟩

/-- Distinct ultrafilters on the set of rows give disjoint sets of rows. -/
theorem exists_rows {b b' : Bool} {l l' : Phi ⊕ Seq}
    (h : (u l).map (rho ∘ sq b l) ≠ (u l').map (rho ∘ sq b' l')) :
    ∃ Q : Set ℕ, rho ⁻¹' Q ∈ fil u b (Sum.inr l) ∧ rho ⁻¹' Qᶜ ∈ fil u b' (Sum.inr l') := by
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q ∈ (u l).map (rho ∘ sq b l), Q ∉ (u l').map (rho ∘ sq b' l') := by
    by_contra! hcon
    exact h (Ultrafilter.eq_of_le fun Q hQ ↦ by
      by_contra hQ'
      exact (Ultrafilter.compl_mem_iff_notMem.mp
        (hcon _ (Ultrafilter.compl_mem_iff_notMem.mpr hQ'))) hQ)
  exact ⟨Q, hQ, Ultrafilter.compl_mem_iff_notMem.mpr hQ'⟩

/-- The filters satisfy the hypotheses for the construction of a space. -/
theorem Adm.admissible (hu : Adm u) (b : Bool) : Admissible (fil u b) where
  neBot := by
    rintro (n | l)
    · exact (tendsto_inr b n).neBot
    · exact map_neBot
  free := by
    rintro (n | l) p
    · refine mem_fil_inl.mpr ⟨nu p + 1, fun q _ hq h ↦ ?_⟩
      have h : q = p := h
      rw [h] at hq
      omega
    · refine mem_map.mpr (mem_of_superset (hu.free l
        ((finite_singleton (rho p)).preimage
          (strictMono_sq b l).injective.injOn).compl_mem_cofinite) fun k hk h ↦ hk ?_)
      exact congrArg rho (show sq b l k = p from h)
  disj := by
    have key (n : ℕ) (l) : Disjoint (fil u b (Sum.inl n)) (fil u b (Sum.inr l)) := by
      refine Filter.disjoint_iff.mpr ⟨{p | rho p = n}, mem_fil_inl.mpr ⟨0, fun p hp _ ↦ hp⟩,
        {p | n < rho p}, (hu.tendsto_rho b l).eventually_gt_atTop n, ?_⟩
      exact Set.disjoint_left.mpr fun p (hp : rho p = n) (hp' : n < rho p) ↦ by omega
    rintro (n | l) (m | l') hne
    · refine Filter.disjoint_iff.mpr ⟨{p | rho p = n}, mem_fil_inl.mpr ⟨0, fun p hp _ ↦ hp⟩,
        {p | rho p = m}, mem_fil_inl.mpr ⟨0, fun p hp _ ↦ hp⟩, ?_⟩
      exact Set.disjoint_left.mpr fun p (hp : rho p = n) (hp' : rho p = m) ↦
        hne (by rw [← hp, ← hp'])
    · exact key n l'
    · exact (key m l).symm
    · obtain ⟨Q, hQ, hQ'⟩ := exists_rows (hu.sep l l' b b fun h ↦ hne (by rw [h]))
      exact Filter.disjoint_iff.mpr ⟨_, hQ, _, hQ', disjoint_compl_right⟩
  good := by
    rintro (n | l) Q hQ
    · refine ⟨Q ∩ {p | rho p = n}, inter_subset_left, ?_,
        inter_mem hQ (mem_fil_inl.mpr ⟨0, fun p hp _ ↦ hp⟩)⟩
      rintro (m | l)
      · by_cases hm : m = n
        · subst hm
          exact Or.inl (inter_mem hQ (mem_fil_inl.mpr ⟨0, fun p hp _ ↦ hp⟩))
        · exact Or.inr (mem_fil_inl.mpr ⟨0, fun p hp _ h ↦ hm (hp.symm.trans h.2)⟩)
      · exact Ultrafilter.mem_or_compl_mem ((u l).map (sq b l)) _
    · have hr : range (sq b l) ∈ fil u b (Sum.inr l) := range_mem_map
      refine ⟨Q ∩ range (sq b l), inter_subset_left, ?_, inter_mem hQ hr⟩
      rintro (m | l')
      · refine Or.inr (mem_fil_inl.mpr ?_)
        by_cases h : ∃ k, rho (sq b l k) = m
        · obtain ⟨k, hk⟩ := h
          refine ⟨nu (sq b l k) + 1, ?_⟩
          rintro _ hp hj ⟨-, ⟨i, rfl⟩⟩
          have : i = k := (strictMono_sq b l).injective (hp.trans hk.symm)
          rw [this] at hj
          omega
        · refine ⟨0, ?_⟩
          rintro _ hp - ⟨-, ⟨i, rfl⟩⟩
          exact h ⟨i, hp⟩
      · exact Ultrafilter.mem_or_compl_mem ((u l').map (sq b l')) _

end TopologyByExample.OpenProblems.Resolved.LinkedRows
