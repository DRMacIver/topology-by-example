/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreePoset
public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.Cardinals.CountableFunctions
import TopologyByExample.Forcing.OpenColouring.Statement
import TopologyByExample.Forcing.Square.Bound

/-!
# The generic tree of subsets of `ω₁`

A generic filter of countable approximations defines a matrix with `κ` rows of length `ω₁`. Its rows
are different, every initial part of a row is an initial part of a row with countable index, and
below the height of a condition in the filter all rows are given by the rows of the condition.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.LuzinTree

open Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}} {A δ s a b c η : ZFSet.{u}}

/-- A new index can be added with a copy of an old row. -/
theorem exists_copy (hκ : κ ∈ M) (h : IsCond M κ A δ s) (ha : a ∈ A) (hc : c ∈ κ) (hcA : c ∉ A) :
    ∃ A' s', IsCond M κ A' δ s' ∧ Ext A' δ s' A δ s ∧ c ∈ A' ∧ Agr s' δ a c := by
  have hA := h.mem hκ
  have hδ := h.height_mem
  have hs := h.2.2.2.1
  have haM := TransitiveModel.trans hA ha
  have hcM := TransitiveModel.trans hκ hc
  have hA' : insert c A ∈ M := TransitiveModel.insert_mem hcM hA
  let s' := ZFSet.sep (fun z ↦ z ∈ s ∨ ∃ ξ ∈ δ, z = ZFSet.pair c ξ ∧ ZFSet.pair a ξ ∈ s)
    (ZFSet.prod (insert c A) δ)
  have hs' : s' ∈ M := TransitiveModel.sep_mem_of_definable (by zfdef)
    (TransitiveModel.prod_mem hA' hδ)
  have h1 (x) (hx : x ∈ A) (ξ) (hξ : ξ ∈ δ) : ZFSet.pair x ξ ∈ s' ↔ ZFSet.pair x ξ ∈ s := by
    refine ZFSet.mem_sep.trans ⟨fun h' ↦ h'.2.elim id ?_, fun h' ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr (.inr hx), hξ⟩, .inl h'⟩⟩
    rintro ⟨ζ, -, he, -⟩
    exact (hcA ((ZFSet.pair_inj.mp he).1 ▸ hx)).elim
  have h2 (ξ) (hξ : ξ ∈ δ) : ZFSet.pair c ξ ∈ s' ↔ ZFSet.pair a ξ ∈ s := by
    refine ZFSet.mem_sep.trans ⟨fun h' ↦ h'.2.elim (fun h' ↦ (hcA (h.pair_mem h').1).elim) ?_,
      fun h' ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hξ⟩, .inr ⟨ξ, hξ, rfl, h'⟩⟩⟩
    rintro ⟨ζ, -, he, h'⟩
    exact (ZFSet.pair_inj.mp he).2 ▸ h'
  refine ⟨insert c A, s', ⟨(mem_cntSubsetsIn hκ).mpr ⟨hA', fun x hx ↦ ?_,
    isCountableIn_insert hcM hA (h.countable hκ)⟩, ZFSet.mem_insert_iff.mpr (.inr h.2.1), h.2.2.1,
    hs', fun z hz ↦ ?_⟩, ⟨fun x hx ↦ ZFSet.mem_insert_iff.mpr (.inr hx), fun _ hx ↦ hx, h1,
      fun x hx ↦ ?_⟩, ZFSet.mem_insert _ _, fun ξ hξ ↦ (h1 a ha ξ hξ).trans (h2 ξ hξ).symm⟩
  · rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact hc
    · exact h.sub hκ hx
  · obtain ⟨x, hx, ξ, hξ, he⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ⟨x, hx, ξ, hξ, he⟩
  · rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact ⟨a, ha, fun ξ hξ ↦ (h1 a ha ξ hξ).trans (h2 ξ hξ).symm⟩
    · exact ⟨x, hx, .refl _ _ _⟩

/-- Every index can be added to a condition. -/
theorem exists_index (hκ : κ ∈ M) (h : IsCond M κ A δ s) (hc : c ∈ κ) :
    ∃ A' s', IsCond M κ A' δ s' ∧ Ext A' δ s' A δ s ∧ c ∈ A' := by
  by_cases hcA : c ∈ A
  · exact ⟨A, s, h, .refl _ _ _, hcA⟩
  · obtain ⟨A', s', h1, h2, h3, -⟩ := exists_copy hκ h h.2.1 hc hcA
    exact ⟨A', s', h1, h2, h3⟩

/-- The height of a condition can be increased. -/
theorem exists_height (h : IsCond M κ A δ s) (hη : η ∈ aleph1In M) :
    ∃ δ', IsCond M κ A δ' s ∧ Ext A δ' s A δ s ∧ η ∈ δ' := by
  have hη' : insert η η ∈ aleph1In M := (isLimitOrdinal_aleph1In (M := M)).2.2 η hη
  refine ⟨δ ∪ insert η η, ⟨h.1, h.2.1, union_mem_aleph1In h.2.2.1 hη', h.2.2.2.1, fun z hz ↦ ?_⟩,
    ⟨fun _ hx ↦ hx, fun x hx ↦ ZFSet.mem_union.mpr (.inl hx), fun _ _ _ _ ↦ Iff.rfl,
      fun x hx ↦ ⟨x, hx, .refl _ _ _⟩⟩, ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _))⟩
  obtain ⟨a, ha, ξ, hξ, rfl⟩ := h.2.2.2.2 z hz
  exact ⟨a, ha, ξ, ZFSet.mem_union.mpr (.inl hξ), rfl⟩

/-- Two rows of a condition can be made different. -/
theorem exists_split (hκ : κ ∈ M) (h : IsCond M κ A δ s) (ha : a ∈ A) (hab : a ≠ b) :
    ∃ δ' s', IsCond M κ A δ' s' ∧ Ext A δ' s' A δ s ∧
      ∃ ξ ∈ δ', ¬ (ZFSet.pair a ξ ∈ s' ↔ ZFSet.pair b ξ ∈ s') := by
  have hδ' : insert δ δ ∈ aleph1In M := (isLimitOrdinal_aleph1In (M := M)).2.2 δ h.2.2.1
  have hz : ZFSet.pair a δ ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.trans (h.mem hκ) ha) h.height_mem
  have h1 (x ξ) (hξ : ξ ∈ δ) : ZFSet.pair x ξ ∈ insert (ZFSet.pair a δ) s ↔ ZFSet.pair x ξ ∈ s := by
    refine ZFSet.mem_insert_iff.trans (or_iff_right fun he ↦ ?_)
    exact ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp he).2 ▸ hξ)
  refine ⟨insert δ δ, insert (ZFSet.pair a δ) s, ⟨h.1, h.2.1, hδ',
    TransitiveModel.insert_mem hz h.2.2.2.1, fun z hz ↦ ?_⟩, ⟨fun _ hx ↦ hx,
      fun x hx ↦ ZFSet.mem_insert_iff.mpr (.inr hx), fun x _ ξ hξ ↦ h1 x ξ hξ,
      fun x hx ↦ ⟨x, hx, .refl _ _ _⟩⟩, δ, ZFSet.mem_insert _ _, fun h' ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ⟨a, ha, δ, ZFSet.mem_insert _ _, rfl⟩
    · obtain ⟨x, hx, ξ, hξ, rfl⟩ := h.2.2.2.2 z hz
      exact ⟨x, hx, ξ, ZFSet.mem_insert_iff.mpr (.inr hξ), rfl⟩
  · rcases ZFSet.mem_insert_iff.mp (h'.mp (ZFSet.mem_insert _ _)) with he | he
    · exact hab (ZFSet.pair_inj.mp he).1.symm
    · exact ZFSet.mem_irrefl δ (h.pair_mem he).2

/-- The union of the sets of positions of the conditions in the filter. -/
def InGen (G : Set ZFSet.{u}) (z : ZFSet.{u}) : Prop := ∃ A δ s, tr A δ s ∈ G ∧ z ∈ s

variable {hκ : κ ∈ M} {h0 : ∅ ∈ κ} {G : Set ZFSet.{u}} {E : ZFSet.{u}}

/-- A condition in the filter determines the generic matrix on its domain. -/
theorem gen_iff (hG : IsFilter (treePoset M κ hκ h0) G) (hE : ∀ z, z ∈ E ↔ InGen G z)
    (hp : tr A δ s ∈ G) (ha : a ∈ A) (hη : η ∈ δ) :
    ZFSet.pair a η ∈ E ↔ ZFSet.pair a η ∈ s := by
  rw [hE]
  refine ⟨fun ⟨A', δ', s', hq, hz⟩ ↦ ?_, fun h ↦ ⟨A, δ, s, hp, h⟩⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  obtain ⟨A'', δ'', s'', rfl, -⟩ := exists_of_mem_P hκ h0 (hG.subset hr)
  obtain ⟨-, -, h1⟩ := (le_iff hκ h0).mp hrp
  obtain ⟨-, h', h2⟩ := (le_iff hκ h0).mp hrq
  obtain ⟨ha', hη'⟩ := h'.pair_mem hz
  exact (h1.2.2.1 a ha η hη).mp ((h2.2.2.1 a ha' η hη').mpr hz)

/-- Below every condition in the filter there is one with a given index and a given height. -/
theorem gen_cover (hG : IsGeneric (treePoset M κ hκ h0) G) {p : ZFSet.{u}} (hp : p ∈ G)
    (hb : b ∈ κ) (hη : η ∈ aleph1In M) :
    ∃ A δ s, tr A δ s ∈ G ∧ (treePoset M κ hκ h0).Le (tr A δ s) p ∧ b ∈ A ∧ η ∈ δ := by
  have hbM := TransitiveModel.trans hκ hb
  have hηM := TransitiveModel.trans aleph1In_mem hη
  obtain ⟨r, hr, A, -, δ, -, s, -, rfl, hbA, hηδ⟩ := CohenSymmetry.meets_of_cofinal hG
    (Q := fun r ↦ ∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M, r = tr A δ s ∧ b ∈ A ∧ η ∈ δ)
    (by unfold tr; zfdef) fun q hq ↦ by
      obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_P hκ h0 (hG.subset hq)
      obtain ⟨A', s', h1, h2, h3⟩ := exists_index hκ h hb
      obtain ⟨δ', h4, h5, h6⟩ := exists_height h1 hη
      exact ⟨_, (mem_P hκ h0).mpr h4, (le_iff hκ h0).mpr ⟨h4, h, h5.trans h2⟩, A', h4.mem hκ, δ',
        h4.height_mem, s', h4.2.2.2.1, rfl, h3, h6⟩
  obtain ⟨t, ht, htp, htr⟩ := hG.directed hp hr
  obtain ⟨A', δ', s', rfl, -⟩ := exists_of_mem_P hκ h0 (hG.subset ht)
  have h' := ((le_iff hκ h0).mp htr).2.2
  exact ⟨A', δ', s', ht, htp, h'.1 hbA, h'.2.1 hηδ⟩

/-- Below the height of a condition in the filter every row agrees with a row of the condition. -/
theorem gen_row (hG : IsGeneric (treePoset M κ hκ h0) G) (hE : ∀ z, z ∈ E ↔ InGen G z)
    (hp : tr A δ s ∈ G) (hb : b ∈ κ) : ∃ a ∈ A, Agr E δ a b := by
  obtain ⟨A', δ', s', hq, hle, hbA, -⟩ :=
    gen_cover hG hp hb (omega_subset_aleph1In ZFSet.omega_zero)
  have h := ((le_iff hκ h0).mp hle).2.2
  obtain ⟨a, ha, hab⟩ := h.2.2.2 b hbA
  refine ⟨a, ha, fun ξ hξ ↦ ?_⟩
  rw [gen_iff hG.toIsFilter hE hq (h.1 ha) (h.2.1 hξ), gen_iff hG.toIsFilter hE hq hbA (h.2.1 hξ)]
  exact hab ξ hξ

/-- Every initial part of a row is an initial part of a row with a countable index. -/
theorem gen_rep (hG : IsGeneric (treePoset M κ hκ h0) G) (hE : ∀ z, z ∈ E ↔ InGen G z)
    (h1 : aleph1In M ⊆ κ) (hb : b ∈ κ) (hη : η ∈ aleph1In M) : ∃ a ∈ aleph1In M, Agr E η a b := by
  have hbM := TransitiveModel.trans hκ hb
  have hηM := TransitiveModel.trans aleph1In_mem hη
  have hω : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨r, hr, A, -, δ, -, s, -, rfl, hbA, hηδ, a, ha, haA, hab⟩ :=
    CohenSymmetry.meets_of_cofinal hG (Q := fun r ↦ ∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M, r = tr A δ s ∧
      b ∈ A ∧ η ∈ δ ∧ ∃ a ∈ aleph1In M, a ∈ A ∧ Agr s δ a b)
    (by unfold tr Agr; zfdef) fun q hq ↦ by
      obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_P hκ h0 (hG.subset hq)
      obtain ⟨A', s', h1, h2, h3⟩ := exists_index hκ h hb
      obtain ⟨δ', h4, h5, h6⟩ := exists_height h1 hη
      obtain ⟨a, ha, haA⟩ : ∃ a ∈ aleph1In M, a ∉ A' := by
        by_contra! hsub
        exact not_isCountableIn_aleph1In (isCountableIn_of_subset hω (h4.mem hκ) hsub
          (h4.countable hκ))
      obtain ⟨A'', s'', h7, h8, h9, h10⟩ := exists_copy hκ h4 h3 (‹aleph1In M ⊆ κ› ha) haA
      exact ⟨_, (mem_P hκ h0).mpr h7, (le_iff hκ h0).mpr ⟨h7, h, h8.trans (h5.trans h2)⟩, A'',
        h7.mem hκ, δ', h7.height_mem, s'', h7.2.2.2.1, rfl, h8.1 h3, h6, a, ha, h9, h10.symm⟩
  have hc := (mem_P hκ h0).mp (hG.subset hr)
  refine ⟨a, ha, fun ξ hξ ↦ ?_⟩
  have hξδ := (isOrdinal_aleph1In.mem hc.2.2.1).isTransitive _ hηδ hξ
  rw [gen_iff hG.toIsFilter hE hr haA hξδ, gen_iff hG.toIsFilter hE hr hbA hξδ]
  exact hab ξ hξδ

/-- The rows of the generic matrix are different. -/
theorem gen_split (hG : IsGeneric (treePoset M κ hκ h0) G) (hE : ∀ z, z ∈ E ↔ InGen G z)
    (ha : a ∈ κ) (hb : b ∈ κ) (hab : a ≠ b) :
    ∃ ξ ∈ aleph1In M, ¬ (ZFSet.pair a ξ ∈ E ↔ ZFSet.pair b ξ ∈ E) := by
  have haM := TransitiveModel.trans hκ ha
  have hbM := TransitiveModel.trans hκ hb
  obtain ⟨r, hr, A, -, δ, -, s, -, rfl, haA, hbA, ξ, hξ, hne⟩ :=
    CohenSymmetry.meets_of_cofinal hG (Q := fun r ↦ ∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M, r = tr A δ s ∧
      a ∈ A ∧ b ∈ A ∧ ∃ ξ ∈ δ, ¬ (ZFSet.pair a ξ ∈ s ↔ ZFSet.pair b ξ ∈ s))
    (by unfold tr; zfdef) fun q hq ↦ by
      obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_P hκ h0 (hG.subset hq)
      obtain ⟨A₁, s₁, h1, h2, h3⟩ := exists_index hκ h ha
      obtain ⟨A₂, s₂, h4, h5, h6⟩ := exists_index hκ h1 hb
      obtain ⟨δ', s', h7, h8, h9⟩ := exists_split hκ h4 (h5.1 h3) hab
      exact ⟨_, (mem_P hκ h0).mpr h7, (le_iff hκ h0).mpr ⟨h7, h, h8.trans (h5.trans h2)⟩, A₂,
        h7.mem hκ, δ', h7.height_mem, s', h7.2.2.2.1, rfl, h5.1 h3, h6, h9⟩
  have hc := (mem_P hκ h0).mp (hG.subset hr)
  refine ⟨ξ, hc.sub_height hξ, fun h' ↦ hne ?_⟩
  rwa [gen_iff hG.toIsFilter hE hr haA hξ, gen_iff hG.toIsFilter hE hr hbA hξ] at h'

/-- The generic matrix belongs to every model which contains the filter. -/
theorem exists_matrix (hG : IsGeneric (treePoset M κ hκ h0) G) {V : Set ZFSet.{u}}
    [TransitiveModel V] (hV : genericSet (treePoset M κ hκ h0) G ∈ V) (hκV : κ ∈ V)
    (h1V : aleph1In M ∈ V) : ∃ E ∈ V, ∀ z, z ∈ E ↔ InGen G z := by
  refine ⟨ZFSet.sep (fun z ↦ ∃ p ∈ genericSet (treePoset M κ hκ h0) G, ∃ A ∈ V, ∃ δ ∈ V, ∃ s ∈ V,
    p = tr A δ s ∧ z ∈ s) (ZFSet.prod κ (aleph1In M)), TransitiveModel.sep_mem_of_definable
      (by unfold tr; zfdef) (TransitiveModel.prod_mem hκV h1V), fun z ↦ ZFSet.mem_sep.trans ?_⟩
  constructor
  · rintro ⟨-, p, hp, A, -, δ, -, s, -, rfl, hz⟩
    exact ⟨A, δ, s, (mem_genericSet hG.subset).mp hp, hz⟩
  · rintro ⟨A, δ, s, hp, hz⟩
    have hc := (mem_P hκ h0).mp (hG.subset hp)
    have hp' := (mem_genericSet hG.subset).mpr hp
    have hV' := TransitiveModel.trans hV hp'
    have h1 := oca_fst_mem_of_pair_mem hV'
    obtain ⟨a, ha, ξ, hξ, rfl⟩ := hc.2.2.2.2 z hz
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hc.sub hκ ha, hc.sub_height hξ⟩, _, hp', A,
      oca_fst_mem_of_pair_mem h1, δ, oca_snd_mem_of_pair_mem h1, s, oca_snd_mem_of_pair_mem hV',
      rfl, hz⟩

end TopologyByExample.OpenProblems.Resolved.LuzinTree
