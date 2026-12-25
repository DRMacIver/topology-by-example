/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.SetTheory.Ordinal.Basic
import TopologyByExample.Theorems.LayeredPairingExistence

/-!
# A colouring of the countable subsets of a set

We colour the countable subsets of an arbitrary set `Λ` by sets of natural numbers. There are
continuum many operations that assign an element of `Λ` to each sequence in `Λ`, such that `b` and
`b ∩ A` have different colours whenever `A` is closed under the operations and the countable set `b`
is not a subset of `A`. The proof is by induction along a well-order of `Λ`: if each countable set
is bounded, the colour of `b` consists of the order type of `b` and of its colour with respect to
the initial segment given by the least strict upper bound of `b`.

Let `X` be a compact space of points with countable support in a product of lines, and colour each
point by its support. If `F` is a closed subset of `X` and all points of `F` have the same colour,
then `F` has at most continuum many points. In fact, there is a set `A` of size at most continuum,
closed under the operations, such that `F` contains with each point `z` the point which agrees with
`z` on `A` and vanishes elsewhere; so all supports of points of `F` are subsets of `A`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.SupportColouring

variable {Λ : Type}

/-- The existence of a colouring for the countable subsets of `S`. -/
private def Col (S : Set Λ) : Prop :=
  ∃ (χ : Set Λ → Set ℕ) (T : Set ℕ → (ℕ → Λ) → Λ), ∀ A : Set Λ,
    (∀ i e, (∀ n, e n ∈ A) → T i e ∈ A) →
      ∀ b ⊆ S, b.Countable → ¬ b ⊆ A → χ b ≠ χ (b ∩ A)

private theorem col_of {S : Set Λ} {C I : Type} (hC : #C ≤ 𝔠) (hI : #I ≤ 𝔠) (χ : Set Λ → C)
    (T : I → (ℕ → Λ) → Λ) (h : ∀ A : Set Λ, (∀ i e, (∀ n, e n ∈ A) → T i e ∈ A) →
      ∀ b ⊆ S, b.Countable → ¬ b ⊆ A → χ b ≠ χ (b ∩ A)) : Col S := by
  classical
  rw [← mk_set_nat] at hC hI
  obtain ⟨j⟩ := Cardinal.le_def _ _ |>.1 hC
  obtain ⟨k⟩ := Cardinal.le_def _ _ |>.1 hI
  refine ⟨fun b ↦ j (χ b), fun s e ↦ if H : ∃ i, k i = s then T H.choose e else e 0,
    fun A hA b hb hbc hbA hχ ↦ h A (fun i e he ↦ ?_) b hb hbc hbA (j.injective hχ)⟩
  have h1 := hA (k i) e he
  have H : ∃ i', k i' = k i := ⟨i, rfl⟩
  have h2 : (if H : ∃ i', k i' = k i then T H.choose e else e 0) = T i e := by
    rw [dite_eq_left H, k.injective H.choose_spec]
  exact h2 ▸ h1

private theorem col_singleton (x : Λ) : Col {x} := by
  refine col_of (C := Set ℕ) (I := Empty) mk_set_nat.le (by simp) (fun b ↦ {_n | x ∈ b})
    (fun i ↦ i.elim) fun A _ b hb _ hbA h ↦ ?_
  obtain ⟨y, hy, hyA⟩ := not_subset.1 hbA
  obtain rfl : y = x := hb hy
  have h1 : (0 : ℕ) ∈ {_n : ℕ | y ∈ b ∩ A} := h ▸ hy
  exact hyA h1.2

private theorem col_iUnion {S : Set Λ} {S' : ℕ → Set Λ} (h : ∀ n, Col (S' n))
    (hS : S ⊆ ⋃ n, S' n) : Col S := by
  choose χ T hT using h
  refine col_of (C := ℕ → Set ℕ) (I := ℕ × Set ℕ) (by simp) (by simp)
    (fun b n ↦ χ n (b ∩ S' n)) (fun i ↦ T i.1 i.2) fun A hA b hb hbc hbA hχ ↦ ?_
  obtain ⟨y, hy, hyA⟩ := not_subset.1 hbA
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hS (hb hy))
  refine hT n A (fun i ↦ hA (n, i)) (b ∩ S' n) inter_subset_right (hbc.mono inter_subset_left)
    (fun h ↦ hyA (h ⟨hy, hn⟩)) ?_
  rw [inter_right_comm]
  exact congrFun hχ n

section Order

variable [LinearOrder Λ] [WellFoundedLT Λ]

/-- A code of the order type of a countable set. -/
private theorem exists_code : ∃ ρ : Set Λ → Set ℕ, ∀ a b : Set Λ, b.Countable → a ⊆ b →
    ρ b = ρ a → ¬ ∃ y ∈ b, ∀ x ∈ a, x < y := by
  classical
  obtain ⟨j⟩ : Nonempty (Iio (ℵ₁ : Cardinal.{0}).ord ↪ Set ℕ) := by
    rw [← Cardinal.lift_mk_le', Ordinal.cardinalMk_Iio, card_ord, mk_set_nat, Cardinal.lift_lift,
      Cardinal.lift_le]
    exact aleph_one_le_continuum
  let τ (b : Set Λ) : Ordinal.{0} := Ordinal.type ((· < ·) : b → b → Prop)
  have hτ {b : Set Λ} (hb : b.Countable) : τ b < (ℵ₁ : Cardinal.{0}).ord := by
    rw [lt_ord, Ordinal.card_type]
    exact (le_aleph0_iff_set_countable.2 hb).trans_lt aleph0_lt_aleph_one
  refine ⟨fun b ↦ if h : τ b < (ℵ₁ : Cardinal.{0}).ord then j ⟨τ b, h⟩ else ∅,
    fun a b hb hab h ↦ ?_⟩
  have h0 : j ⟨τ b, hτ hb⟩ = j ⟨τ a, hτ (hb.mono hab)⟩ := by
    simpa only [dite_eq_left (hτ hb), dite_eq_left (hτ (hb.mono hab))] using h
  have h1 : τ b = τ a := congrArg Subtype.val (j.injective h0)
  obtain ⟨f⟩ := Ordinal.type_eq.1 h1
  rintro ⟨y, hy, hay⟩
  let g : b → b := fun x ↦ ⟨(f x).val, hab (f x).property⟩
  have hg : StrictMono g := fun x x' hx ↦ f.map_rel_iff.2 hx
  exact (hay _ (f ⟨y, hy⟩).property).not_ge (hg.le_apply (x := ⟨y, hy⟩))

private theorem col_step (S : Set Λ) (h : ∀ δ ∈ S, Col (Iio δ)) : Col S := by
  classical
  rcases isEmpty_or_nonempty Λ with hΛ | hΛ
  · exact ⟨fun _ ↦ ∅, fun _ e ↦ e 0, fun A _ b _ _ h ↦ (h fun x ↦ (hΛ.false x).elim).elim⟩
  by_cases hS : ∃ a : ℕ → Λ, (∀ n, a n ∈ S) ∧ ∀ x ∈ S, ∃ n, x ≤ a n
  · obtain ⟨a, ha, haS⟩ := hS
    refine col_iUnion (S' := fun n ↦ Iic (a n)) (fun n ↦ ?_) fun x hx ↦ mem_iUnion.2 (haS x hx)
    refine col_iUnion (S' := fun k ↦ if k = 0 then Iio (a n) else {a n}) (fun k ↦ ?_)
      fun x hx ↦ ?_
    · split_ifs
      · exact h _ (ha n)
      · exact col_singleton _
    · rcases (mem_Iic.1 hx).lt_or_eq with h1 | h1
      · exact mem_iUnion.2 ⟨0, by simpa using h1⟩
      · exact mem_iUnion.2 ⟨1, by simpa using h1⟩
  push Not at hS
  have hu (b : Set Λ) : ∃ u, b ⊆ S → b.Countable → b.Nonempty →
      u ∈ S ∧ (∀ y ∈ b, y < u) ∧ ∀ x ∈ S, (∀ y ∈ b, y < x) → u ≤ x := by
    by_cases H : b ⊆ S ∧ b.Countable ∧ b.Nonempty
    · obtain ⟨hb, hbc, hne⟩ := H
      obtain ⟨a, rfl⟩ := hbc.exists_eq_range hne
      obtain ⟨x, hx, hax⟩ := hS a fun n ↦ hb (mem_range_self n)
      let B : Set Λ := {x | x ∈ S ∧ ∀ y ∈ range a, y < x}
      have hB : B.Nonempty := ⟨x, hx, forall_mem_range.2 hax⟩
      have h1 : wellFounded_lt.min B hB ∈ B := wellFounded_lt.min_mem B hB
      exact ⟨wellFounded_lt.min B hB, fun _ _ _ ↦ ⟨h1.1, h1.2, fun x hx hxb ↦
        not_lt.1 (wellFounded_lt.not_lt_min B (x := x) ⟨hx, hxb⟩)⟩⟩
    · rcases b.eq_empty_or_nonempty with rfl | ⟨y, -⟩
      · exact ⟨Classical.arbitrary Λ, fun _ _ h ↦ (not_nonempty_empty h).elim⟩
      · exact ⟨y, fun h1 h2 h3 ↦ (H ⟨h1, h2, h3⟩).elim⟩
  choose u hu using hu
  have h' (δ : Λ) : ∃ (χ : Set Λ → Set ℕ) (T : Set ℕ → (ℕ → Λ) → Λ), δ ∈ S → ∀ A : Set Λ,
      (∀ i e, (∀ n, e n ∈ A) → T i e ∈ A) →
        ∀ b ⊆ Iio δ, b.Countable → ¬ b ⊆ A → χ b ≠ χ (b ∩ A) := by
    by_cases hδ : δ ∈ S
    · obtain ⟨χ, T, h1⟩ := h δ hδ
      exact ⟨χ, T, fun _ ↦ h1⟩
    · exact ⟨fun _ ↦ ∅, fun _ e ↦ e 0, fun h ↦ (hδ h).elim⟩
  choose χ T hT using h'
  obtain ⟨ρ, hρ⟩ := exists_code (Λ := Λ)
  refine col_of (C := Set ℕ × Set ℕ) (I := Option (Set ℕ)) (by simp) (by
      rw [mk_option, mk_set_nat]
      exact add_le_of_le aleph0_le_continuum le_rfl (one_le_aleph0.trans aleph0_le_continuum))
    (fun b ↦ (ρ b, χ (u b) b))
    (fun i e ↦ i.elim (u (range e)) fun i ↦ T (e 0) i fun k ↦ e (k + 1))
    fun A hA b hb hbc hbA hχ ↦ ?_
  have h1 := hρ (b ∩ A) b hbc inter_subset_left (congrArg Prod.fst hχ)
  obtain ⟨y, hy, hyA⟩ := not_subset.1 hbA
  have hane : (b ∩ A).Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    exact h1 ⟨y, hy, by simp [hne]⟩
  have hac : (b ∩ A).Countable := hbc.mono inter_subset_left
  obtain ⟨hbS, hbu, hbl⟩ := hu b hb hbc ⟨y, hy⟩
  obtain ⟨haS, hau, hal⟩ := hu (b ∩ A) (inter_subset_left.trans hb) hac hane
  have hub : u b = u (b ∩ A) := by
    refine le_antisymm (hbl _ haS fun z hz ↦ ?_) (hal _ hbS fun z hz ↦ hbu z hz.1)
    by_contra! hle
    exact h1 ⟨z, hz, fun x hx ↦ (hau x hx).trans_le hle⟩
  have huA : u b ∈ A := by
    rw [hub]
    obtain ⟨a, ha⟩ := hac.exists_eq_range hane
    rw [ha]
    refine hA none a fun n ↦ ?_
    have : a n ∈ b ∩ A := ha ▸ mem_range_self n
    exact this.2
  refine hT (u b) hbS A (fun i e he ↦ ?_) b hbu hbc hbA ?_
  · exact hA (some i) (fun k ↦ k.casesOn (u b) e) fun k ↦ by
      cases k
      exacts [huA, he _]
  · have h2 : χ (u b) b = χ (u (b ∩ A)) (b ∩ A) := congrArg Prod.snd hχ
    rwa [← hub] at h2

end Order

/-- Every set has a colouring of its countable subsets by sets of natural numbers and continuum many
operations, such that `b` and `b ∩ A` have different colours if `A` is closed under the operations
and `b` is not a subset of `A`. -/
theorem exists_colouring (Λ : Type) :
    ∃ (χ : Set Λ → Set ℕ) (T : Set ℕ → (ℕ → Λ) → Λ), ∀ A : Set Λ,
      (∀ i e, (∀ n, e n ∈ A) → T i e ∈ A) →
        ∀ b : Set Λ, b.Countable → ¬ b ⊆ A → χ b ≠ χ (b ∩ A) := by
  obtain ⟨_, _⟩ := exists_wellFoundedLT Λ
  have h1 (δ : Λ) : Col (Iio δ) := by
    induction δ using WellFoundedLT.induction with
    | ind δ ih => exact col_step _ ih
  obtain ⟨χ, T, h⟩ := col_step (Set.univ : Set Λ) fun δ _ ↦ h1 δ
  exact ⟨χ, T, fun A hA b ↦ h A hA b (subset_univ b)⟩

/-- A compact space of points with countable supports has a colouring by sets of natural numbers
such that each closed set of points of the same colour has at most continuum many points. -/
theorem exists_colouring_points {X Γ : Type} [TopologicalSpace X] [CompactSpace X]
    {v : X → Γ → ℝ} (hv : Continuous v) (hinj : Function.Injective v)
    (hc : ∀ x, {γ | v x γ ≠ 0}.Countable) :
    ∃ c : X → Set ℕ, ∀ F : Set X, IsClosed F → (∀ x ∈ F, ∀ y ∈ F, c x = c y) → #F ≤ 𝔠 := by
  classical
  obtain ⟨χ, T, hT⟩ := exists_colouring Γ
  refine ⟨fun x ↦ χ {γ | v x γ ≠ 0}, fun F hF hcF ↦ ?_⟩
  rcases isEmpty_or_nonempty Γ with hΓ | ⟨⟨γ₀⟩⟩
  · have : Subsingleton X := ⟨fun x y ↦ hinj (Subsingleton.elim _ _)⟩
    exact (mk_le_one_iff_set_subsingleton.2 (subsingleton_of_subsingleton)).trans
      (one_le_aleph0.trans aleph0_le_continuum)
  choose s hs using fun x ↦ ((hc x).insert γ₀).exists_eq_range (insert_nonempty _ _)
  let P (e : ℕ → Γ) (w : ℕ → ℝ) (x : X) : Prop := x ∈ F ∧ ∀ n, v x (e n) = w n
  let op (i : Set ℕ ⊕ ((ℕ → ℝ) × ℕ)) (e : ℕ → Γ) : Γ :=
    i.elim (fun i ↦ T i e) fun j ↦ if h : ∃ x, P e j.1 x then s h.choose j.2 else e 0
  obtain ⟨A, hγ₀, hA, hop⟩ := exists_closed_under_operations op (by
      rw [mk_sum, lift_id, lift_id]
      exact add_le_of_le aleph0_le_continuum (by simp) (by
        rw [mk_prod, lift_id, lift_id, mk_arrow, lift_id, lift_id, mk_nat, mk_real,
          continuum_power_aleph0]
        exact mul_le_of_le aleph0_le_continuum le_rfl aleph0_le_continuum)) (D := {γ₀}) (by
    rw [mk_singleton]
    exact one_le_aleph0.trans aleph0_le_continuum)
  rw [singleton_subset_iff] at hγ₀
  -- the restriction of a point of `F` to `A` is in `F`
  have hres (z : X) (hz : z ∈ F) : ∃ z' ∈ F, {γ | v z' γ ≠ 0} = {γ | v z γ ≠ 0} ∩ A := by
    let q : Γ → ℝ := fun γ ↦ if γ ∈ A then v z γ else 0
    have hq : q ∈ closure (v '' F) := by
      rw [mem_closure_iff_nhds]
      intro N hN
      rw [nhds_pi, Filter.mem_pi'] at hN
      obtain ⟨I, t, ht, hIt⟩ := hN
      have hfin : (insert γ₀ ((I : Set Γ) ∩ A)).Countable :=
        ((I.finite_toSet.inter_of_left A).insert γ₀).countable
      obtain ⟨e, he⟩ := hfin.exists_eq_range (insert_nonempty _ _)
      have heA (n) : e n ∈ A := by
        have h1 : e n ∈ insert γ₀ ((I : Set Γ) ∩ A) := he ▸ mem_range_self n
        rcases h1 with h1 | h1
        · exact h1 ▸ hγ₀
        · exact h1.2
      have hex : ∃ x, P e (fun n ↦ v z (e n)) x := ⟨z, hz, fun _ ↦ rfl⟩
      obtain ⟨h1, h2⟩ := hex.choose_spec
      have h3 (k) : s hex.choose k ∈ A := by
        have h4 := hop (Sum.inr (fun n ↦ v z (e n), k)) e heA
        have h5 : op (Sum.inr (fun n ↦ v z (e n), k)) e = s hex.choose k := dite_eq_left hex
        rwa [h5] at h4
      refine ⟨v hex.choose, hIt fun i hi ↦ ?_, mem_image_of_mem v h1⟩
      have h6 : v hex.choose i = q i := by
        by_cases hiA : i ∈ A
        · obtain ⟨n, rfl⟩ : i ∈ range e := he ▸ Or.inr ⟨hi, hiA⟩
          rw [h2 n]
          exact (ite_eq_left hiA).symm
        · refine Eq.trans ?_ (ite_eq_right hiA).symm
          by_contra h7
          obtain ⟨k, hk⟩ : i ∈ range (s hex.choose) := hs hex.choose ▸ Or.inr h7
          exact hiA (hk ▸ h3 k)
      rw [h6]
      exact mem_of_mem_nhds (ht i)
    rw [(hF.isCompact.image hv).isClosed.closure_eq] at hq
    obtain ⟨z', hz', hzq⟩ := hq
    refine ⟨z', hz', ?_⟩
    ext γ
    simp only [hzq, q, mem_ofPred_eq, mem_inter_iff]
    by_cases h : γ ∈ A <;> simp [h]
  have hsub (z : X) (hz : z ∈ F) : {γ | v z γ ≠ 0} ⊆ A := by
    by_contra h
    obtain ⟨z', hz', h1⟩ := hres z hz
    have h2 := hT A (fun i e he ↦ hop (Sum.inl i) e he) _ (hc z) h
    rw [← h1] at h2
    exact h2 (hcF z hz z' hz')
  have hsA (z : F) (n) : s z.val n ∈ A := by
    have h1 : s z.val n ∈ insert γ₀ {γ | v z.val γ ≠ 0} := hs z.val ▸ mem_range_self n
    rcases h1 with h1 | h1
    · exact h1 ▸ hγ₀
    · exact hsub z.val z.property h1
  let j (z : F) : (ℕ → A) × (ℕ → ℝ) := (fun n ↦ ⟨s z.val n, hsA z n⟩, fun n ↦ v z.val (s z.val n))
  have hj : Function.Injective j := by
    intro z z' h
    have h1 : s z.val = s z'.val := funext fun n ↦
      congrArg Subtype.val (congrFun (congrArg Prod.fst h) n)
    have h2 (n) : v z.val (s z.val n) = v z'.val (s z.val n) := by
      have := congrFun (congrArg Prod.snd h) n
      change v z.val (s z.val n) = v z'.val (s z'.val n) at this
      rwa [← h1] at this
    refine Subtype.ext (hinj (funext fun γ ↦ ?_))
    by_cases h3 : γ ∈ range (s z.val)
    · obtain ⟨n, rfl⟩ := h3
      exact h2 n
    · have h4 : v z.val γ = 0 := by
        by_contra h5
        exact h3 (hs z.val ▸ Or.inr h5)
      have h5 : v z'.val γ = 0 := by
        by_contra h5
        rw [h1] at h3
        exact h3 (hs z'.val ▸ Or.inr h5)
      rw [h4, h5]
  refine (mk_le_of_injective hj).trans ?_
  rw [mk_prod, lift_id, lift_id]
  refine mul_le_of_le aleph0_le_continuum ?_ (by
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_real, continuum_power_aleph0])
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right hA).trans continuum_power_aleph0.le

end TopologyByExample.OpenProblems.Resolved.SupportColouring
