/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Nearly metacompact spaces without a fixed dense set

Let `κ` be an infinite cardinal, let `Q` be a set of cardinality `κ` with a well-order whose proper
initial segments are smaller than `κ`, and let `c : Q → ℕ` have fibres of cardinality `κ`. The space
consists of the points `e r q`, for `r` in a set of cardinality greater than `κ` and `q : Q`, of
points `p k ξ` for `k : ℕ` and `ξ : Q`, and of one more point. A neighbourhood of `p k ξ` contains
almost all points `e r q` for which `q` lies outside a set of fewer than `κ` points of
`{q | k ≤ c q}`, and a neighbourhood of the last point contains almost all points except those of
finitely many of the sets `{p k ξ | ξ : Q}`.

The space is a `T₁` space. Every open cover has an open refinement such that each point of a dense
set `{e r q | j ≤ c q}`, where `j` depends on the cover, is in fewer than `κ` members of the
refinement. No dense set serves for all covers. For `κ = ℵ₀` and `κ = ℵ₁` this answers two questions
of Arhangel'skii (recorded by Tartir) about nearly metacompact and nearly meta-Lindelöf spaces for
`T₁` spaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.NearlyMetacompact

open QagtPartQ2

/-- The index set of cardinality `κ`. -/
private abbrev Idx (κ : Cardinal.{0}) : Type := κ.ord.ToType

/-- The points of the space. -/
private inductive Pt (κ : Cardinal.{0}) : Type
  | e (r : Set (Idx κ)) (q : Idx κ)
  | p (k : ℕ) (ξ : Idx κ)
  | inf

variable {κ : Cardinal.{0}} {c : Idx κ → ℕ}

open Pt

/-- The open sets of the space. -/
private def Opn (c : Idx κ → ℕ) (U : Set (Pt κ)) : Prop :=
  (∀ r q, e r q ∈ U → #{q' | e r q' ∉ U} < κ) ∧
  (∀ k ξ, p k ξ ∈ U → ∃ Z : Set (Idx κ), #Z < κ ∧ (∀ q ∈ Z, k ≤ c q) ∧
    {x : Set (Idx κ) × Idx κ | x.2 ∉ Z ∧ e x.1 x.2 ∉ U}.Finite) ∧
  (inf ∈ U → ∃ j, {x : Pt κ | x ∉ U ∧ ∀ k ξ, x = p k ξ → j ≤ k}.Finite)

private theorem small_union (hκ : ℵ₀ ≤ κ) {S T : Set (Idx κ)} (hS : #S < κ) (hT : #T < κ) :
    #(S ∪ T : Set (Idx κ)) < κ := (mk_union_le S T).trans_lt (add_lt_of_lt hκ hS hT)

private theorem small_mono {S T : Set (Idx κ)} (hT : #T < κ) (h : S ⊆ T) : #S < κ :=
  (mk_le_mk_of_subset h).trans_lt hT

private theorem small_finite (hκ : ℵ₀ ≤ κ) {S : Set (Idx κ)} (hS : S.Finite) : #S < κ :=
  hS.lt_aleph0.trans_le hκ

/-- The topology. -/
@[instance_reducible]
private def top (hκ : ℵ₀ ≤ κ) (c : Idx κ → ℕ) : TopologicalSpace (Pt κ) where
  IsOpen := Opn c
  isOpen_univ := by
    refine ⟨fun r q _ ↦ ?_, fun k ξ _ ↦ ⟨∅, ?_, by simp, by simp⟩, fun _ ↦ ⟨0, by simp⟩⟩
    · exact small_finite hκ (by simp)
    · exact small_finite hκ finite_empty
  isOpen_inter U V hU hV := by
    refine ⟨fun r q h ↦ ?_, fun k ξ h ↦ ?_, fun h ↦ ?_⟩
    · refine small_mono (small_union hκ (hU.1 r q h.1) (hV.1 r q h.2)) fun q' hq' ↦ ?_
      by_contra hcon
      have h1 := not_or.mp hcon
      exact hq' ⟨not_not.mp h1.1, not_not.mp h1.2⟩
    · obtain ⟨Z, hZ, hZc, hF⟩ := hU.2.1 k ξ h.1
      obtain ⟨Z', hZ', hZc', hF'⟩ := hV.2.1 k ξ h.2
      refine ⟨Z ∪ Z', small_union hκ hZ hZ', fun q hq ↦ hq.elim (hZc q) (hZc' q),
        (hF.union hF').subset ?_⟩
      rintro x ⟨hx, hx'⟩
      by_cases h1 : e x.1 x.2 ∈ U
      · exact Or.inr ⟨fun h ↦ hx (Or.inr h), fun h2 ↦ hx' ⟨h1, h2⟩⟩
      · exact Or.inl ⟨fun h ↦ hx (Or.inl h), h1⟩
    · obtain ⟨j, hj⟩ := hU.2.2 h.1
      obtain ⟨j', hj'⟩ := hV.2.2 h.2
      refine ⟨max j j', (hj.union hj').subset ?_⟩
      rintro x ⟨hx, hx'⟩
      by_cases h1 : x ∈ U
      · exact Or.inr ⟨fun h2 ↦ hx ⟨h1, h2⟩, fun k ξ h ↦ (le_max_right _ _).trans (hx' k ξ h)⟩
      · exact Or.inl ⟨h1, fun k ξ h ↦ (le_max_left _ _).trans (hx' k ξ h)⟩
  isOpen_sUnion 𝒰 h𝒰 := by
    refine ⟨?_, ?_, ?_⟩
    · rintro r q ⟨U, hU, h⟩
      exact small_mono ((h𝒰 U hU).1 r q h) fun q' hq' h' ↦ hq' ⟨U, hU, h'⟩
    · rintro k ξ ⟨U, hU, h⟩
      obtain ⟨Z, hZ, hZc, hF⟩ := (h𝒰 U hU).2.1 k ξ h
      exact ⟨Z, hZ, hZc, hF.subset fun x hx ↦ ⟨hx.1, fun h' ↦ hx.2 ⟨U, hU, h'⟩⟩⟩
    · rintro ⟨U, hU, h⟩
      obtain ⟨j, hj⟩ := (h𝒰 U hU).2.2 h
      exact ⟨j, hj.subset fun x hx ↦ ⟨fun h' ↦ hx.1 ⟨U, hU, h'⟩, hx.2⟩⟩

private theorem small_Iio (ξ : Idx κ) : #(Iio ξ) < κ :=
  (mk_Iio_lt ξ (by simp)).trans_eq (mk_ord_toType κ)

private theorem small_Iic (hκ : ℵ₀ ≤ κ) (ξ : Idx κ) : #(Iic ξ) < κ := by
  rw [← insert_Iio]
  exact (mk_insert_le).trans_lt (add_lt_of_lt hκ (small_Iio ξ)
    (one_lt_aleph0.trans_le hκ))

/-- There is a function to the natural numbers with large fibres. -/
private theorem exists_fibres (hκ : ℵ₀ ≤ κ) :
    ∃ c : Idx κ → ℕ, ∀ n, #{q | c q = n} = κ := by
  have h1 : #(Idx κ) = #(Idx κ × ℕ) := by
    rw [mk_prod, lift_id, lift_id, mk_ord_toType, mk_nat, mul_aleph0_eq hκ]
  obtain ⟨f⟩ := Cardinal.eq.mp h1
  refine ⟨fun q ↦ (f q).2, fun n ↦ le_antisymm ((mk_set_le _).trans_eq (mk_ord_toType κ)) ?_⟩
  have hinj : Function.Injective
      (fun a : Idx κ ↦ (⟨f.symm (a, n), by simp⟩ : {q | (f q).2 = n})) := fun a b h ↦ by
    have := f.symm.injective (congrArg Subtype.val h)
    exact (Prod.mk.inj this).1
  exact (mk_ord_toType κ).symm.trans_le (mk_le_of_injective hinj)

private theorem t1Space (hκ : ℵ₀ ≤ κ) : @T1Space (Pt κ) (top hκ c) := by
  let _ := top hκ c
  refine ⟨fun x ↦ ⟨?_⟩⟩
  have hfin : ({x}ᶜᶜ : Set (Pt κ)).Finite := by
    rw [compl_compl]
    exact finite_singleton x
  refine ⟨fun r q _ ↦ ?_, fun k ξ _ ↦ ⟨∅, small_finite hκ finite_empty, by simp, ?_⟩, fun _ ↦
    ⟨0, hfin.subset fun y hy ↦ hy.1⟩⟩
  · exact small_finite hκ (hfin.preimage (f := e r) fun a _ b _ h ↦ (e.inj h).2)
  · refine (hfin.preimage (f := fun x : Set (Idx κ) × Idx κ ↦ (e x.1 x.2 : Pt κ)) ?_).subset
      fun y hy ↦ hy.2
    exact fun a _ b _ h ↦ Prod.ext (e.inj h).1 (e.inj h).2

/-- Each open cover has an open refinement that is small at the points of a dense set. -/
private theorem exists_refinement (hκ : ℵ₀ ≤ κ) (hc : ∀ n, #{q | c q = n} = κ)
    (𝒰 : Set (Set (Pt κ))) (h𝒰 : ∀ U ∈ 𝒰, Opn c U) (hcov : ⋃₀ 𝒰 = Set.univ) :
    ∃ (D : Set (Pt κ)) (𝒱 : Set (Set (Pt κ))), @Dense _ (top hκ c) D ∧
      (∀ V ∈ 𝒱, Opn c V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = Set.univ ∧
      ∀ x ∈ D, #{V ∈ 𝒱 | x ∈ V} < κ := by
  choose W hW hxW using fun x ↦ mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  obtain ⟨j, hj⟩ := (h𝒰 _ (hW inf)).2.2 (hxW inf)
  let T : Set (Pt κ) := {x | x ∉ W inf ∧ ∀ k ξ, x = p k ξ → j ≤ k}
  let V (k : ℕ) (ξ : Idx κ) : Set (Pt κ) :=
    {x ∈ W (p k ξ) | x = p k ξ ∨ ∃ r q, x = e r q ∧ (k ≤ c q → ξ < q)}
  have hV (k ξ) : Opn c (V k ξ) := by
    refine ⟨fun r q h ↦ ?_, fun k' ξ' h ↦ ?_, fun h ↦ ?_⟩
    · refine small_mono (small_union hκ ((h𝒰 _ (hW (p k ξ))).1 r q h.1) (small_Iic hκ ξ))
        fun q' hq' ↦ ?_
      by_contra hcon
      have h1 := not_or.mp hcon
      exact hq' ⟨not_not.mp h1.1, Or.inr ⟨r, q', rfl, fun _ ↦ not_le.mp h1.2⟩⟩
    · obtain ⟨-, h | ⟨r, q, h, -⟩⟩ := h
      · obtain ⟨rfl, rfl⟩ := p.inj h
        obtain ⟨Z, hZ, hZc, hF⟩ := (h𝒰 _ (hW (p k' ξ'))).2.1 k' ξ' (hxW _)
        refine ⟨Z ∪ {q ∈ Iic ξ' | k' ≤ c q}, small_union hκ hZ
          (small_mono (small_Iic hκ ξ') fun q hq ↦ hq.1), fun q hq ↦ hq.elim (hZc q) And.right,
          hF.subset ?_⟩
        rintro x ⟨hx, hx'⟩
        refine ⟨fun h ↦ hx (Or.inl h), fun h ↦ hx' ⟨h, Or.inr ⟨_, _, rfl, fun hk ↦ ?_⟩⟩⟩
        by_contra hle
        exact hx (Or.inr ⟨not_lt.mp hle, hk⟩)
      · cases h
    · obtain ⟨-, h | ⟨r, q, h, -⟩⟩ := h <;> cases h
  let 𝒱 : Set (Set (Pt κ)) := {W inf} ∪ W '' T ∪
    (fun a : ℕ × Idx κ ↦ V a.1 a.2) '' (Iio j ×ˢ Set.univ)
  refine ⟨{x | ∃ r q, x = e r q ∧ j ≤ c q}, 𝒱, ?_, ?_, ?_, ?_⟩
  · let _ := top hκ c
    have hlarge (r : Set (Idx κ)) {U : Set (Pt κ)} (h : #{q' | e r q' ∉ U} < κ) (n : ℕ) :
        ∃ q, c q = n ∧ e r q ∈ U := by
      by_contra! hcon
      exact absurd (small_mono h (S := {q | c q = n}) fun q hq ↦ hcon q hq) (hc n).not_lt
    refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
    have hU : Opn c U := hU
    obtain ⟨r, q, hrq⟩ : ∃ r q, e r q ∈ U := by
      cases x with
      | e r q => exact ⟨r, q, hx⟩
      | p k ξ =>
        obtain ⟨Z, hZ, -, hF⟩ := hU.2.1 k ξ hx
        have h1 : #(Z ∪ Prod.snd '' {x : Set (Idx κ) × Idx κ | x.2 ∉ Z ∧ e x.1 x.2 ∉ U} :
            Set (Idx κ)) < κ := small_union hκ hZ (small_finite hκ (hF.image _))
        obtain ⟨q, -, hq⟩ : ∃ q, c q = 0 ∧ q ∉ (Z ∪ Prod.snd ''
            {x : Set (Idx κ) × Idx κ | x.2 ∉ Z ∧ e x.1 x.2 ∉ U}) := by
          by_contra! hcon
          exact absurd (small_mono h1 (S := {q | c q = 0}) fun q hq ↦ hcon q hq) (hc 0).not_lt
        refine ⟨∅, q, ?_⟩
        by_contra hcon
        exact hq (Or.inr ⟨(∅, q), ⟨fun h ↦ hq (Or.inl h), hcon⟩, rfl⟩)
      | inf =>
        obtain ⟨i, hi⟩ := hU.2.2 hx
        have h1 : {q | e ∅ q ∉ U}.Finite := by
          refine (hi.preimage (f := e ∅) fun a _ b _ h ↦ (e.inj h).2).subset fun q hq ↦ ?_
          exact ⟨hq, fun k ξ h ↦ by cases h⟩
        obtain ⟨q, -, hq⟩ := hlarge ∅ (small_finite hκ h1) 0
        exact ⟨∅, q, hq⟩
    obtain ⟨q', hq', hq''⟩ := hlarge r (hU.1 r q hrq) j
    exact ⟨e r q', hq'', r, q', rfl, hq'.ge⟩
  · rintro _ ((rfl | ⟨x, -, rfl⟩) | ⟨a, -, rfl⟩)
    · exact ⟨h𝒰 _ (hW _), _, hW _, Subset.rfl⟩
    · exact ⟨h𝒰 _ (hW _), _, hW _, Subset.rfl⟩
    · exact ⟨hV _ _, _, hW (p a.1 a.2), fun x hx ↦ hx.1⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases h1 : x ∈ W inf
    · exact ⟨_, Or.inl (Or.inl rfl), h1⟩
    by_cases h2 : ∀ k ξ, x = p k ξ → j ≤ k
    · exact ⟨_, Or.inl (Or.inr ⟨x, ⟨h1, h2⟩, rfl⟩), hxW x⟩
    · push Not at h2
      obtain ⟨k, ξ, rfl, hk⟩ := h2
      exact ⟨_, Or.inr ⟨(k, ξ), ⟨hk, mem_univ _⟩, rfl⟩, hxW _, Or.inl rfl⟩
  · rintro _ ⟨r, q, rfl, hq⟩
    have h1 : {V' ∈ 𝒱 | e r q ∈ V'} ⊆ ({W inf} ∪ W '' T) ∪
        (fun a : ℕ × Idx κ ↦ V a.1 a.2) '' (Iio j ×ˢ Iio q) := by
      rintro _ ⟨h | ⟨⟨k, ξ⟩, hk, rfl⟩, h2⟩
      · exact Or.inl h
      · obtain ⟨-, h | ⟨r', q', h, h'⟩⟩ := h2
        · cases h
        · obtain ⟨rfl, rfl⟩ := e.inj h
          have hk : k < j := hk.1
          exact Or.inr ⟨(k, ξ), ⟨hk, h' (hk.le.trans hq)⟩, rfl⟩
    refine (mk_le_mk_of_subset h1).trans_lt ((mk_union_le _ _).trans_lt (add_lt_of_lt hκ ?_ ?_))
    · exact (((finite_singleton _).union (hj.image W)).lt_aleph0).trans_le hκ
    · refine mk_image_le.trans_lt ?_
      rw [mk_setProd]
      exact mul_lt_of_lt hκ ((finite_Iio j).lt_aleph0.trans_le hκ) (small_Iio q)

/-- For each dense set there is an open cover such that no open refinement is small at all points of
the dense set. -/
private theorem no_dense_set (hκ : ℵ₀ ≤ κ) (D : Set (Pt κ)) (hD : @Dense _ (top hκ c) D) :
    ∃ 𝒰 : Set (Set (Pt κ)), (∀ U ∈ 𝒰, Opn c U) ∧ ⋃₀ 𝒰 = Set.univ ∧ ∀ 𝒱 : Set (Set (Pt κ)),
      (∀ V ∈ 𝒱, Opn c V ∧ ∃ U ∈ 𝒰, V ⊆ U) → ⋃₀ 𝒱 = Set.univ → ∃ x ∈ D, κ ≤ #{V ∈ 𝒱 | x ∈ V} := by
  have hne : Nonempty (Idx κ) := by
    rw [← mk_ne_zero_iff, mk_ord_toType]
    exact (aleph0_pos.trans_le hκ).ne'
  have hb (r : Set (Idx κ)) : ∃ q, e r q ∈ D := by
    let _ := top hκ c
    have ho : IsOpen {x : Pt κ | ∃ q, x = e r q} := by
      refine ⟨?_, ?_, ?_⟩
      · rintro r' q ⟨q', h⟩
        obtain ⟨rfl, -⟩ := e.inj h
        refine small_finite hκ (finite_empty.subset fun a ha ↦ ha ⟨a, rfl⟩)
      · rintro k ξ ⟨q, h⟩
        cases h
      · rintro ⟨q, h⟩
        cases h
    obtain ⟨_, ⟨q, rfl⟩, hq⟩ := hD.inter_open_nonempty _ ho ⟨_, hne.some, rfl⟩
    exact ⟨q, hq⟩
  choose b hb using hb
  obtain ⟨i, hi⟩ : ∃ i, κ < #{r | c (b r) = i} := by
    by_contra! hcon
    have h1 : #(Set (Idx κ)) ≤ ℵ₀ * κ := by
      have h2 : (⋃ i : ℕ, {r | c (b r) = i}) = Set.univ :=
        eq_univ_of_forall fun r ↦ mem_iUnion.mpr ⟨_, rfl⟩
      rw [← mk_univ, ← h2]
      refine (mk_iUnion_le _).trans ?_
      rw [mk_nat]
      exact mul_le_mul_right (ciSup_le' hcon) _
    rw [mk_set, mk_ord_toType, aleph0_mul_eq hκ] at h1
    exact absurd h1 (not_le.mpr (cantor κ))
  let G : Set (Pt κ) := {x | ∀ k ξ, x = p k ξ → i + 1 < k}
  let O (k : ℕ) (ξ : Idx κ) : Set (Pt κ) := {x | x = p k ξ ∨ ∃ r q, x = e r q}
  have hG : Opn c G := by
    refine ⟨fun r q _ ↦ small_finite hκ (finite_empty.subset fun a ha ↦ ha ?_), fun k ξ _ ↦
      ⟨∅, small_finite hκ finite_empty, by simp, finite_empty.subset fun x hx ↦ hx.2 ?_⟩, fun _ ↦
      ⟨i + 2, finite_empty.subset fun x hx ↦ hx.1 fun k ξ h ↦ hx.2 k ξ h⟩⟩
    · intro k ξ h
      cases h
    · intro k ξ h
      cases h
  have hO (k ξ) : Opn c (O k ξ) := by
    refine ⟨fun r q _ ↦ small_finite hκ (finite_empty.subset fun a ha ↦ ha (Or.inr ⟨_, _, rfl⟩)),
      fun k ξ _ ↦ ⟨∅, small_finite hκ finite_empty, by simp,
        finite_empty.subset fun x hx ↦ hx.2 (Or.inr ⟨_, _, rfl⟩)⟩, ?_⟩
    rintro (h | ⟨r, q, h⟩) <;> cases h
  refine ⟨{G} ∪ {U | ∃ k ≤ i + 1, ∃ ξ, U = O k ξ}, ?_, ?_, fun 𝒱 h𝒱 hcov ↦ ?_⟩
  · rintro _ (rfl | ⟨k, -, ξ, rfl⟩)
    · exact hG
    · exact hO k ξ
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : x ∈ G
    · exact ⟨G, Or.inl rfl, h⟩
    · have h : ¬ ∀ k ξ, x = p k ξ → i + 1 < k := h
      push Not at h
      obtain ⟨k, ξ, rfl, hk⟩ := h
      exact ⟨_, Or.inr ⟨k, hk, ξ, rfl⟩, Or.inl rfl⟩
  · choose V hV hpV using fun ξ ↦
      mem_sUnion.mp (hcov.symm ▸ mem_univ (p (i + 1) ξ) : p (i + 1) ξ ∈ ⋃₀ 𝒱)
    have hVO (ξ) : V ξ ⊆ O (i + 1) ξ := by
      obtain ⟨-, U, hU, hVU⟩ := h𝒱 _ (hV ξ)
      rcases hU with rfl | ⟨k, -, ξ', rfl⟩
      · exact absurd (hVU (hpV ξ) _ _ rfl) (lt_irrefl _)
      · rcases hVU (hpV ξ) with h | ⟨r, q, h⟩
        · obtain ⟨rfl, rfl⟩ := p.inj h
          exact hVU
        · cases h
    have hinj : Function.Injective V := fun ξ η h ↦ by
      rcases hVO η (h ▸ hpV ξ) with h | ⟨r, q, h⟩
      · exact (p.inj h).2
      · cases h
    choose Z hZ hZc hF using fun ξ ↦ (h𝒱 _ (hV ξ)).1.2.1 _ _ (hpV ξ)
    let B : Set (Set (Idx κ)) := ⋃ ξ, Prod.fst ''
      {x : Set (Idx κ) × Idx κ | x.2 ∉ Z ξ ∧ e x.1 x.2 ∉ V ξ}
    have hB : #B ≤ κ := by
      refine (mk_iUnion_le _).trans ?_
      rw [mk_ord_toType]
      exact (mul_le_mul_right (ciSup_le' fun ξ ↦ ((hF ξ).image _).lt_aleph0.le) _).trans_eq
        (mul_aleph0_eq hκ)
    obtain ⟨r, hr, hrB⟩ : ∃ r, c (b r) = i ∧ r ∉ B := by
      by_contra! hcon
      exact absurd ((mk_le_mk_of_subset (s := {r | c (b r) = i}) (t := B)
        fun r hr ↦ hcon r hr).trans hB) (not_le.mpr hi)
    refine ⟨e r (b r), hb r, ?_⟩
    have hmem (ξ) : e r (b r) ∈ V ξ := by
      by_contra hcon
      refine hrB (mem_iUnion.mpr ⟨ξ, (r, b r), ⟨fun h ↦ ?_, hcon⟩, rfl⟩)
      have h1 : i + 1 ≤ c (b r) := hZc ξ _ h
      omega
    have hinj' : Function.Injective
        (fun ξ ↦ (⟨V ξ, hV ξ, hmem ξ⟩ : {V ∈ 𝒱 | e r (b r) ∈ V})) := fun ξ η h ↦
      hinj (congrArg Subtype.val h)
    exact (mk_ord_toType κ).symm.trans_le (mk_le_of_injective hinj')

/-- There is a `T₁` space that is nearly metacompact, but not on any fixed dense set. -/
public theorem exists_nearly_metacompact : ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧
    IsNearlyMetacompact X ∧ ¬ ∃ D : Set X, IsNearlyMetacompactOn X D := by
  obtain ⟨c, hc⟩ := exists_fibres le_rfl
  refine ⟨Pt ℵ₀, top le_rfl c, t1Space le_rfl, fun 𝒰 h𝒰 hcov ↦ ?_, ?_⟩
  · obtain ⟨D, 𝒱, h1, h2, h3, h4⟩ := exists_refinement le_rfl hc 𝒰 h𝒰 hcov
    exact ⟨D, 𝒱, h1, h2, h3, fun x hx ↦ lt_aleph0_iff_set_finite.mp (h4 x hx)⟩
  · rintro ⟨D, hD, h⟩
    obtain ⟨𝒰, h𝒰, hcov, h1⟩ := no_dense_set le_rfl D hD
    obtain ⟨𝒱, h𝒱, hcov', h2⟩ := h 𝒰 h𝒰 hcov
    obtain ⟨x, hx, h3⟩ := h1 𝒱 h𝒱 hcov'
    exact absurd (h2 x hx).lt_aleph0 (not_lt.mpr h3)

/-- There is a `T₁` space that is nearly meta-Lindelöf, but not on any fixed dense set. -/
public theorem exists_nearly_metaLindelof : ∃ (X : Type) (_ : TopologicalSpace X), T1Space X ∧
    IsNearlyMetaLindelof X ∧ ¬ ∃ D : Set X, IsNearlyMetaLindelofOn X D := by
  have hκ : ℵ₀ ≤ ℵ₁ := aleph0_lt_aleph_one.le
  have hlt {S : Set (Set (Pt ℵ₁))} : #S < ℵ₁ ↔ S.Countable := by
    rw [lt_aleph_one_iff, le_aleph0_iff_set_countable]
  obtain ⟨c, hc⟩ := exists_fibres hκ
  refine ⟨Pt ℵ₁, top hκ c, t1Space hκ, fun 𝒰 h𝒰 hcov ↦ ?_, ?_⟩
  · obtain ⟨D, 𝒱, h1, h2, h3, h4⟩ := exists_refinement hκ hc 𝒰 h𝒰 hcov
    exact ⟨D, 𝒱, h1, h2, h3, fun x hx ↦ hlt.mp (h4 x hx)⟩
  · rintro ⟨D, hD, h⟩
    obtain ⟨𝒰, h𝒰, hcov, h1⟩ := no_dense_set hκ D hD
    obtain ⟨𝒱, h𝒱, hcov', h2⟩ := h 𝒰 h𝒰 hcov
    obtain ⟨x, hx, h3⟩ := h1 𝒱 h𝒱 hcov'
    exact absurd (hlt.mpr (h2 x hx)) (not_lt.mpr h3)

/-- A nearly metacompact space need not be nearly metacompact on a fixed dense set. -/
public theorem op4126 : ¬ TartirNearlyMetacompactUniformDenseSubset := fun H ↦ by
  obtain ⟨X, _, -, h, h'⟩ := exists_nearly_metacompact
  exact h' (H X h)

/-- A nearly meta-Lindelöf space need not be nearly meta-Lindelöf on a fixed dense set. -/
public theorem op4359 : ¬ TartirNearlyMetaLindelofUniformDenseSubset := fun H ↦ by
  obtain ⟨X, _, -, h, h'⟩ := exists_nearly_metaLindelof
  exact h' (H X h)

end TopologyByExample.OpenProblems.Resolved.NearlyMetacompact
