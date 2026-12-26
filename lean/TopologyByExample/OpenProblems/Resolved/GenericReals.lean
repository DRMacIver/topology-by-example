/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Axioms.Diamond
import TopologyByExample.OpenProblems.Resolved.CoherentFinite
import TopologyByExample.OpenProblems.Resolved.GenericColouring

/-!
# Generic points of a power of the line

Under the continuum hypothesis we construct points `x ξ`, for `ξ < ω₁`, of the product `ℝ ^ ω₁`.
Every infinite set `E` of indices contains, for some coordinate `j`, all `ξ` with `x ξ j = 0`. For
every coordinate `j` the points with `x ξ j = 0` have generic later coordinates, and all countable
sequences of nonzero numbers occur as initial parts of points `x ξ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GenericReals

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The nonzero rational numbers. -/
private abbrev Rat0 : Type := {q : ℚ // q ≠ 0}

/-- An infinite sequence of ordinals and two ordinals which do not occur in it. -/
private abbrev Task : Type := {q : (ℕ → Ω₁) × Ω₁ × Ω₁ // Function.Injective q.1 ∧
  q.2.1 ≠ q.2.2 ∧ q.2.1 ∉ range q.1 ∧ q.2.2 ∉ range q.1}

/-- The ordinals which occur in a task. -/
private def Task.supp (q : Task) : Set Ω₁ := insert q.val.2.1 (insert q.val.2.2 (range q.val.1))

private theorem Task.countable_supp (q : Task) : q.supp.Countable :=
  ((countable_range _).insert _).insert _

/-- A generic function on a set of ordinals. -/
private theorem exists_step {ι : Type} [Countable ι] (M : ι → Set Ω₁) (q : Task) {K : Set Ω₁}
    (hK : q.supp ⊆ K) :
    ∃ g : Ω₁ → ℝ, g q.val.2.1 < 0 ∧ 0 < g q.val.2.2 ∧ (∀ ξ, g ξ = 0 → ξ ∈ range q.val.1) ∧
      {ξ ∈ K | g ξ = 0}.Infinite ∧
      ∀ i, (M i).Infinite → ∀ t : Rat0, {ξ ∈ M i | g ξ = (t.val : ℝ)}.Infinite := by
  classical
  obtain ⟨⟨s, a, b⟩, hs, hab, ha, hb⟩ := q
  dsimp only at hs hab ha hb ⊢
  let κ := {i : ι // (M i).Infinite} × Rat0
  let m : Option κ → ℕ → Ω₁ := fun k ↦
    k.elim s fun k ↦ fun n ↦ (k.1.property.natEmbedding _ n).val
  have hm : ∀ k, Function.Injective (m k) := by
    rintro (- | k)
    · exact hs
    · exact Subtype.val_injective.comp (k.1.property.natEmbedding _).injective
  obtain ⟨c, hc, hdis⟩ := GenericColouring.exists_choice (ι := Option κ) (X := Ω₁)
    (S := fun k n ↦ {m k n}) (N := fun _ ↦ univ) (fun _ ↦ infinite_univ)
    (fun k i j hij ↦ Finset.disjoint_singleton.2 fun h ↦ hij (hm k h))
  let z : Option κ × ℕ → Ω₁ := fun p ↦ m p.1 (c p)
  have hz : Function.Injective z := fun p p' h ↦ by
    by_contra hne
    exact Finset.disjoint_singleton.1 (hdis p p' hne) h
  have hinf (k) : (range fun n ↦ z (k, n)).Infinite :=
    infinite_range_of_injective fun n n' h ↦ congrArg Prod.snd (hz h)
  let v : Option κ × ℕ → ℝ := fun p ↦ p.1.elim 0 fun k ↦ (k.2.val : ℝ)
  let g : Ω₁ → ℝ := fun ξ ↦ if ξ = a then -1 else if ξ = b then 1 else
    if h : ∃ p, ξ = z p then v h.choose else 1
  have hg (p) (h1 : z p ≠ a) (h2 : z p ≠ b) : g (z p) = v p := by
    have h : ∃ p', z p = z p' := ⟨p, rfl⟩
    dsimp only [g]
    rw [ite_eq_right h1, ite_eq_right h2, dite_eq_left h, ← hz h.choose_spec]
  refine ⟨g, by simp [g], by simp [g, hab.symm], fun ξ hξ ↦ ?_, ?_, fun i hi t ↦ ?_⟩
  · dsimp only [g] at hξ
    split_ifs at hξ with h1 h2 h3
    · norm_num at hξ
    · norm_num at hξ
    · have h4 := h3.choose_spec
      revert h4 hξ
      generalize h3.choose = p
      obtain ⟨- | k, n⟩ := p
      · rintro - rfl
        exact ⟨_, rfl⟩
      · intro h5
        have h6 : (k.2.val : ℝ) = 0 := h5
        exact (k.2.property (by exact_mod_cast h6)).elim
    · norm_num at hξ
  · refine (hinf none).mono ?_
    rintro _ ⟨n, rfl⟩
    have h1 : z (none, n) ∈ range s := ⟨_, rfl⟩
    refine ⟨hK (mem_insert_of_mem _ (mem_insert_of_mem _ h1)), ?_⟩
    exact hg _ (fun h ↦ ha (h ▸ h1)) fun h ↦ hb (h ▸ h1)
  · refine ((hinf (some (⟨i, hi⟩, t))).sdiff (toFinite {a, b})).mono ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    have h1 : z (some (⟨i, hi⟩, t), n) ≠ a ∧ z (some (⟨i, hi⟩, t), n) ≠ b := by simpa using hn
    exact ⟨(hi.natEmbedding _ _).property, hg _ h1.1 h1.2⟩

private theorem mk_ordinals (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : #Ω₁ = 𝔠 := by
  change #(RudinDowker.Index 0) = _
  rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add, hCH]

/-- Each element of a set of size at most `𝔠` occurs uncountably often in some sequence. -/
private theorem exists_list (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) {T : Type} [Nonempty T]
    (hT : #T ≤ 𝔠) :
    ∃ D : Ω₁ → T, ∀ t, ∀ A : Set Ω₁, A.Countable → {j | D j = t ∧ j ∉ A}.Infinite := by
  have hΩ := mk_ordinals hCH
  have h1 : #(Ω₁ × T) = #Ω₁ := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hΩ]
    exact Cardinal.mul_eq_left Cardinal.aleph0_le_continuum hT (Cardinal.mk_ne_zero T)
  obtain ⟨φ⟩ := Cardinal.eq.1 h1
  refine ⟨fun j ↦ (φ.symm j).2, fun t A hA hfin ↦ ?_⟩
  have h2 : (univ : Set Ω₁).Countable := by
    refine ((hfin.countable.union hA).preimage (f := fun i : Ω₁ ↦ φ (i, t))
      (φ.injective.comp fun i j h ↦ congrArg Prod.fst h)).mono fun i _ ↦ ?_
    by_cases h : φ (i, t) ∈ A
    · exact Or.inr h
    · exact Or.inl ⟨by simp, h⟩
  have h3 := (Cardinal.le_aleph0_iff_set_countable (s := (univ : Set Ω₁))).2 h2
  rw [Cardinal.mk_univ, hΩ] at h3
  exact not_lt.2 h3 Cardinal.aleph0_lt_continuum

/-- The points with prescribed values. -/
private def cyl {I : Type} (h : I → Ω₁ → ℝ) (G : Finset (I × Rat0)) : Set Ω₁ :=
  {ξ | ∀ p ∈ G, h p.1 ξ = (p.2.val : ℝ)}

/-- Generic functions on countable sets. -/
private theorem exists_functions (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (K : Ω₁ → Set Ω₁) (h : Ω₁ → Ω₁ → ℝ), (∀ j, (K j).Countable) ∧ Monotone K ∧
      (∀ q : Task, ∃ j, h j q.val.2.1 < 0 ∧ 0 < h j q.val.2.2 ∧ q.supp ⊆ K j ∧
        ∀ ξ, h j ξ = 0 → ξ ∈ range q.val.1) ∧
      ∀ j, ∀ G : Finset (Ω₁ × Rat0), (∀ p ∈ G, ∀ p' ∈ G, p.1 = p'.1 → p = p') →
        (∀ p ∈ G, j < p.1) → ({ξ ∈ K j | h j ξ = 0} ∩ cyl h G).Infinite := by
  classical
  have hinfΩ : Infinite Ω₁ := Cardinal.aleph0_le_mk_iff.1
    (mk_ordinals hCH ▸ Cardinal.aleph0_le_continuum)
  let e₀ : ℕ ↪ Ω₁ := Infinite.natEmbedding _
  let q₀ : Task := ⟨(fun n ↦ e₀ (n + 2), e₀ 0, e₀ 1), fun m n h ↦ by simpa using h,
    fun h ↦ by simpa using e₀.injective h, by simp, by simp⟩
  let K : Ω₁ → Set Ω₁ := fun j ↦ q₀.supp ∪ Iic j
  have hKmono : Monotone K := fun i j hij ↦ union_subset_union_right _ (Iic_subset_Iic.2 hij)
  have hKc (j) : (K j).Countable := by
    obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_singleton j)
    exact q₀.countable_supp.union
      ((to_countable (Iio b)).mono fun i hi ↦ (mem_Iic.1 hi).trans_lt (hb rfl))
  have hTask : #Task ≤ 𝔠 := by
    refine (Cardinal.mk_subtype_le _).trans ?_
    rw [Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.mk_arrow]
    simp [mk_ordinals hCH]
  have : Nonempty Task := ⟨q₀⟩
  obtain ⟨D, hD⟩ := exists_list hCH hTask
  let D' (j : Ω₁) : Task := if (D j).supp ⊆ K j then D j else q₀
  have hD' (j) : (D' j).supp ⊆ K j := by
    dsimp only [D']
    split_ifs with h
    · exact h
    · exact subset_union_left
  let star (h : Ω₁ → Ω₁ → ℝ) (j : Ω₁) : Set Ω₁ := {ξ ∈ K j | h j ξ = 0}
  let M (j : Ω₁) (h : Ω₁ → Ω₁ → ℝ) (k : Iio j × Finset (Iio j × Rat0)) : Set Ω₁ :=
    star h k.1 ∩ cyl (fun i : Iio j ↦ h i) k.2
  have hM (j h h') (hh : ∀ c < j, h c = h' c) : M j h = M j h' := by
    funext k
    have h1 : (fun i : Iio j ↦ h i) = fun i : Iio j ↦ h' i := funext fun i ↦ hh i i.property
    have h2 : star h k.1 = star h' k.1 := by
      dsimp only [star]
      rw [hh k.1 k.1.property]
    dsimp only [M]
    rw [h1, h2]
  obtain ⟨h, hh⟩ := CoherentFinite.exists_rec (I := Ω₁) (T := Ω₁ → ℝ)
    (fun j h ↦ h j (D' j).val.2.1 < 0 ∧ 0 < h j (D' j).val.2.2 ∧
      (∀ ξ, h j ξ = 0 → ξ ∈ range (D' j).val.1) ∧ (star h j).Infinite ∧
      ∀ k, (M j h k).Infinite → ∀ t : Rat0, {ξ ∈ M j h k | h j ξ = (t.val : ℝ)}.Infinite)
    (fun j h h' hhh H ↦ by
      have h1 : star h' j = star h j := by
        dsimp only [star]
        rw [hhh j le_rfl]
      rwa [← hM j h h' fun c hc ↦ hhh c hc.le, h1, ← hhh j le_rfl])
    (fun j h _ ↦ by
      obtain ⟨g, hg⟩ := exists_step (M j h) (D' j) (hD' j)
      refine ⟨g, ?_⟩
      have h1 : star (Function.update h j g) j = {ξ ∈ K j | g ξ = 0} := by
        dsimp only [star]
        rw [Function.update_self]
      rw [hM j (Function.update h j g) h fun c hc ↦ Function.update_of_ne hc.ne _ _, h1,
        Function.update_self]
      exact hg)
  refine ⟨K, h, hKc, hKmono, fun q ↦ ?_, fun j G ↦ ?_⟩
  · obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable q.countable_supp
    obtain ⟨j, hj, hjb⟩ := (hD q (Iio b) (to_countable _)).nonempty
    have h1 : q.supp ⊆ K j := fun ξ hξ ↦ Or.inr
      ((mem_Iio.1 (hb hξ)).le.trans (not_lt.1 hjb))
    have h2 : D' j = q := by
      dsimp only [D']
      rw [hj, ite_eq_left h1]
    have h3 := hh j
    rw [h2] at h3
    exact ⟨j, h3.1, h3.2.1, h1, h3.2.2.1⟩
  · induction hn : G.card generalizing G with
    | zero =>
      intro _ _
      obtain rfl := Finset.card_eq_zero.1 hn
      simpa [cyl] using (hh j).2.2.2.1
    | succ n ih =>
      intro hG hj
      have hGne : G.Nonempty := Finset.card_pos.1 (by omega)
      obtain ⟨⟨m, t⟩, hm, hmax⟩ := G.exists_max_image Prod.fst hGne
      have h1 := ih (G.erase (m, t)) (by rw [Finset.card_erase_of_mem hm]; omega)
        (fun p hp p' hp' ↦ hG p (Finset.mem_of_mem_erase hp) p' (Finset.mem_of_mem_erase hp'))
        fun p hp ↦ hj p (Finset.mem_of_mem_erase hp)
      have hlt : ∀ p ∈ G.erase (m, t), p.1 < m := by
        intro p hp
        obtain ⟨hne, hpG⟩ := Finset.mem_erase.1 hp
        exact (hmax p hpG).lt_of_ne fun h ↦ hne (hG p hpG _ hm h)
      let G' : Finset (Iio m × Rat0) := (G.erase (m, t)).attach.image fun p ↦
        (⟨p.val.1, hlt _ p.property⟩, p.val.2)
      have h2 : M m h (⟨j, hj _ hm⟩, G') = star h j ∩ cyl h (G.erase (m, t)) := by
        refine congrArg₂ (fun A B : Set Ω₁ ↦ A ∩ B) rfl ?_
        ext x
        refine ⟨fun hx p hp ↦ hx (⟨p.1, hlt p hp⟩, p.2) (Finset.mem_image.2
          ⟨⟨p, hp⟩, Finset.mem_attach _ _, rfl⟩), fun hx p hp ↦ ?_⟩
        obtain ⟨p, -, rfl⟩ := Finset.mem_image.1 hp
        exact hx p.val p.property
      refine ((hh m).2.2.2.2 (⟨j, hj _ hm⟩, G') (h2 ▸ h1) t).mono fun x hx ↦ ?_
      have hx1 := h2.subset hx.1
      refine ⟨hx1.1, fun p hp ↦ ?_⟩
      by_cases hpe : p = (m, t)
      · rw [hpe]
        exact hx.2
      · exact hx1.2 p (Finset.mem_erase.2 ⟨hpe, hp⟩)

/-- Generic points of the product of `ω₁` lines. -/
theorem exists_points (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ x : Ω₁ → Ω₁ → ℝ,
      (∀ E : Set Ω₁, E.Infinite → ∀ a b, a ≠ b → a ∉ E → b ∉ E →
        ∃ j, x a j < 0 ∧ 0 < x b j ∧ ∀ ξ, x ξ j = 0 → ξ ∈ E) ∧
      (∀ j, ∀ J : Finset Ω₁, (∀ i ∈ J, j < i) → ∀ (t : Ω₁ → ℝ) (ε : ℝ), 0 < ε →
        {ξ | x ξ j = 0 ∧ ∀ i ∈ J, |x ξ i - t i| < ε}.Infinite) ∧
      ∀ α, ∀ y : Ω₁ → ℝ, (∀ i, y i ≠ 0) → {ξ | ∀ i < α, x ξ i = y i}.Infinite := by
  classical
  obtain ⟨K, h, hKc, hKmono, htask, hstar⟩ := exists_functions hCH
  have hΩ := mk_ordinals hCH
  have hcode (α : Ω₁) : ∃ c : Ω₁ → ℕ, InjOn c (Iio α) :=
    countable_iff_exists_injOn.1 (to_countable (Iio α))
  choose c hc using hcode
  have : Nonempty Ω₁ := (Cardinal.mk_ne_zero_iff (α := Ω₁)).1 (hΩ ▸ Cardinal.continuum_ne_zero)
  obtain ⟨D, hD⟩ := exists_list hCH (T := Ω₁ × (ℕ → ℝ)) (by
    rw [Cardinal.mk_prod, Cardinal.mk_arrow]
    simp [hΩ, Cardinal.mk_real])
  let y (ξ i : Ω₁) : ℝ := if (D ξ).2 (c (D ξ).1 i) = 0 then 1 else (D ξ).2 (c (D ξ).1 i)
  have hy (ξ i) : y ξ i ≠ 0 := by
    dsimp only [y]
    split_ifs with h
    · exact one_ne_zero
    · exact h
  let x (ξ j : Ω₁) : ℝ := if ξ ∈ K j then h j ξ else y ξ j
  have hx {ξ j} (hξ : ξ ∈ K j) : x ξ j = h j ξ := ite_eq_left hξ
  refine ⟨x, fun E hE a b hab ha hb ↦ ?_, fun j J hJ t ε hε ↦ ?_, fun α u hu ↦ ?_⟩
  · let s : ℕ → Ω₁ := fun n ↦ (hE.natEmbedding _ n).val
    have hs : range s ⊆ E := range_subset_iff.2 fun n ↦ (hE.natEmbedding _ n).property
    obtain ⟨j, h1, h2, h3, h4⟩ := htask ⟨(s, a, b),
      Subtype.val_injective.comp (hE.natEmbedding _).injective, hab, fun h ↦ ha (hs h),
      fun h ↦ hb (hs h)⟩
    refine ⟨j, ?_, ?_, fun ξ hξ ↦ ?_⟩
    · rwa [hx (h3 (mem_insert _ _))]
    · rwa [hx (h3 (mem_insert_of_mem _ (mem_insert _ _)))]
    · by_cases hK : ξ ∈ K j
      · rw [hx hK] at hξ
        exact hs (h4 ξ hξ)
      · exact (hy ξ j ((ite_eq_right hK).symm.trans hξ)).elim
  · have hq (i : Ω₁) : ∃ q : Rat0, |(q.val : ℝ) - t i| < ε := by
      rcases le_or_gt 0 (t i) with h1 | h1
      · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show t i < t i + ε by linarith)
        have h2 : q ≠ 0 := fun h ↦ by
          rw [h, Rat.cast_zero] at hq1
          linarith
        exact ⟨⟨q, h2⟩, abs_lt.2 (show -ε < (q : ℝ) - t i ∧ (q : ℝ) - t i < ε from
          ⟨by linarith, by linarith⟩)⟩
      · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show t i - ε < t i by linarith)
        have h2 : q ≠ 0 := fun h ↦ by
          rw [h, Rat.cast_zero] at hq2
          linarith
        exact ⟨⟨q, h2⟩, abs_lt.2 (show -ε < (q : ℝ) - t i ∧ (q : ℝ) - t i < ε from
          ⟨by linarith, by linarith⟩)⟩
    choose q hq using hq
    refine (hstar j (J.image fun i ↦ (i, q i)) ?_ ?_).mono fun ξ hξ ↦ ?_
    · intro p hp p' hp' hpp
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
      obtain ⟨i', -, rfl⟩ := Finset.mem_image.1 hp'
      have hpp : i = i' := hpp
      rw [hpp]
    · intro p hp
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
      exact hJ i hi
    · refine ⟨(hx hξ.1.1).trans hξ.1.2, fun i hi ↦ ?_⟩
      have h1 : h i ξ = ((q i).val : ℝ) := hξ.2 (i, q i) (Finset.mem_image_of_mem _ hi)
      rw [hx (hKmono (hJ i hi).le hξ.1.1), h1]
      exact hq i
  · let s : ℕ → ℝ := fun n ↦ if h : ∃ i < α, c α i = n then u h.choose else 0
    have hs (i) (hi : i < α) : s (c α i) = u i := by
      have h : ∃ i' < α, c α i' = c α i := ⟨i, hi, rfl⟩
      dsimp only [s]
      rw [dite_eq_left h, hc α h.choose_spec.1 hi h.choose_spec.2]
    refine (hD (α, s) (⋃ i ∈ Iio α, K i)
      ((to_countable _).biUnion fun i _ ↦ hKc i)).mono fun ξ hξ i hi ↦ ?_
    have h1 : ξ ∉ K i := fun h ↦ hξ.2 (mem_biUnion (mem_Iio.2 hi) h)
    have h2 : D ξ = (α, s) := hξ.1
    refine (ite_eq_right h1).trans ?_
    dsimp only [y]
    rw [h2]
    change (if s (c α i) = 0 then 1 else s (c α i)) = u i
    rw [hs i hi, ite_eq_right (hu i)]

end TopologyByExample.OpenProblems.Resolved.GenericReals
