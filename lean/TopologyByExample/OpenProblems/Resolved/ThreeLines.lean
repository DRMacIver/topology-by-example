/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.Dilworth
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic

/-!
# No universal Alexandroff space of countable weight and quasi covering dimension two

For `θ` between one and two let `P θ` be the union of three copies of the countable group
`ℚ + ℚ θ`, where a point `s` of one copy lies below a point `t` of another copy if `t - s` is at
least the distance of the two copies; these distances are `1`, `1` and `θ`. With a greatest
element added, `P θ` is a countable Alexandroff `T₀`-space of quasi covering dimension at most
two. In an Alexandroff `T₀`-space of dimension at most two the points below a given point contain
no antichain of four points. If a countable space of this kind contained all the spaces `P θ`, two
of them would be embedded with the same greatest point and the same points `0` on the three lines.
Walking up along two lines in both of them at the same time shows that this is impossible.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ThreeLines

/-- The distances of the three lines. -/
private noncomputable def d (θ : ℝ) (i j : Fin 3) : ℝ :=
  if i = j then 0 else if i = 1 ∨ j = 1 then 1 else θ

private theorem d_self (θ : ℝ) (i : Fin 3) : d θ i i = 0 := by simp [d]

private theorem one_le_d {θ : ℝ} (h : 1 < θ) {i j : Fin 3} (hij : i ≠ j) : 1 ≤ d θ i j := by
  unfold d
  rw [ite_eq_right hij]
  split_ifs
  · exact le_rfl
  · exact h.le

private theorem d_comm (θ : ℝ) (i j : Fin 3) : d θ i j = d θ j i := by
  fin_cases i <;> fin_cases j <;> simp [d]

private theorem d_triangle {θ : ℝ} (h : 1 < θ) (h' : θ < 2) (i j k : Fin 3) :
    d θ i k ≤ d θ i j + d θ j k := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [d] <;> linarith

section Walk

variable {T : Type*} [PartialOrder T] {w : T}

/-- A map of the three lines into a partial order, below the point `w`, that respects the order
at the multiples of `c / 2`. -/
private def Good (θ c : ℝ) (w : T) (f : ℝ → Fin 3 → T) : Prop :=
  (∀ (m n : ℕ) (i j : Fin 3), f (m * (c / 2)) i ≤ f (n * (c / 2)) j ↔
    m * (c / 2) + d θ i j ≤ n * (c / 2)) ∧ ∀ s i, f s i ≤ w

/-- The colour does not change along a line. -/
private theorem colour_eq {θ c : ℝ} (hθ : 1 < θ) (hc : 0 < c) (hc2 : c < 2) {f : ℝ → Fin 3 → T}
    (hf : Good θ c w f) {N : ℕ} {col : T → ℕ} (h3 : ∀ n ≤ N, ∀ i, col (f (n * (c / 2)) i) < 3)
    (hcol : ∀ m ≤ N, ∀ n ≤ N, ∀ i j, col (f (m * (c / 2)) i) = col (f (n * (c / 2)) j) →
      f (m * (c / 2)) i ≤ f (n * (c / 2)) j ∨ f (n * (c / 2)) j ≤ f (m * (c / 2)) i)
    (n : ℕ) (hn : n ≤ N) (i : Fin 3) : col (f (n * (c / 2)) i) = col (f 0 i) := by
  have hne (m n : ℕ) (hm : m ≤ N) (hn : n ≤ N) (hmn : m ≤ n + 1) (hnm : n ≤ m + 1) (i j : Fin 3)
      (hij : i ≠ j) : col (f (m * (c / 2)) i) ≠ col (f (n * (c / 2)) j) := by
    have h1 : (m : ℝ) ≤ n + 1 := by exact_mod_cast hmn
    have h2 : (n : ℝ) ≤ m + 1 := by exact_mod_cast hnm
    intro h
    rcases hcol m hm n hn i j h with h | h
    · have h4 := (hf.1 m n i j).1 h
      nlinarith [one_le_d hθ hij]
    · have h4 := (hf.1 n m j i).1 h
      nlinarith [one_le_d hθ hij.symm]
  induction n with
  | zero => simp
  | succ n ih =>
    rw [← ih (by omega)]
    obtain ⟨j, k, hj, hk, hjk⟩ : ∃ j k : Fin 3, i ≠ j ∧ i ≠ k ∧ j ≠ k := by
      fin_cases i
      · exact ⟨1, 2, by decide, by decide, by decide⟩
      · exact ⟨0, 2, by decide, by decide, by decide⟩
      · exact ⟨0, 1, by decide, by decide, by decide⟩
    have hn' : n ≤ N := by omega
    have e1 := hne (n + 1) n hn hn' (by omega) (by omega) i j hj
    have e2 := hne (n + 1) n hn hn' (by omega) (by omega) i k hk
    have e3 := hne n n hn' hn' (by omega) (by omega) i j hj
    have e4 := hne n n hn' hn' (by omega) (by omega) i k hk
    have e5 := hne n n hn' hn' (by omega) (by omega) j k hjk
    have b1 := h3 (n + 1) hn i
    have b2 := h3 n hn' i
    have b3 := h3 n hn' j
    have b4 := h3 n hn' k
    omega

/-- Of two walks that start at the same place, the one that goes up stays above the one whose
consecutive points are incomparable. -/
private theorem walk (hw : ∀ t : Finset T, (∀ x ∈ t, x ≤ w) → IsAntichain (· ≤ ·) (t : Set T) →
      t.card ≤ 3) {θ θ' c c' : ℝ} (hθ : 1 < θ) (hθ' : 1 < θ') (hc : 0 < c) (hc2 : c < 2)
    (hc' : 0 < c') (hc2' : c' < 2) {f f' : ℝ → Fin 3 → T} (hf : Good θ c w f)
    (hf' : Good θ' c' w f') (h0 : ∀ i, f 0 i = f' 0 i) {l : Fin 3}
    (h1 : c < d θ 0 l) (h2 : d θ' 0 l ≤ c') {N : ℕ} (hN : 0 < N) :
    f ((2 * (2 * N) : ℕ) * (c / 2)) 0 < f' ((2 * (2 * N) : ℕ) * (c' / 2)) 0 := by
  classical
  let S (g : ℝ → Fin 3 → T) (b : ℝ) : Finset T :=
    ((Finset.range (4 * N + 1)) ×ˢ (Finset.univ : Finset (Fin 3))).image
      fun p ↦ g (p.1 * (b / 2)) p.2
  have hS (g : ℝ → Fin 3 → T) (b : ℝ) (n : ℕ) (hn : n ≤ 4 * N) (i : Fin 3) :
      g (n * (b / 2)) i ∈ S g b :=
    Finset.mem_image.2 ⟨(n, i), by simp; omega, rfl⟩
  obtain ⟨col, h3, hcol⟩ := Dilworth.exists_colouring 3 (S f c ∪ S f' c') fun t ht hat ↦ by
    refine hw t (fun x hx ↦ ?_) hat
    rcases Finset.mem_union.1 (ht hx) with h | h <;>
      obtain ⟨p, -, rfl⟩ := Finset.mem_image.1 h
    · exact hf.2 _ _
    · exact hf'.2 _ _
  have hl' (n : ℕ) (hn : n ≤ 4 * N) (i : Fin 3) := Finset.mem_union_left (S f' c') (hS f c n hn i)
  have hr' (n : ℕ) (hn : n ≤ 4 * N) (i : Fin 3) := Finset.mem_union_right (S f c) (hS f' c' n hn i)
  have e1 := colour_eq hθ hc hc2 hf (N := 4 * N) (fun n hn i ↦ h3 _ (hl' n hn i))
    fun m hm n hn i j ↦ hcol _ (hl' m hm i) _ (hl' n hn j)
  have e2 := colour_eq hθ' hc' hc2' hf' (N := 4 * N) (fun n hn i ↦ h3 _ (hr' n hn i))
    fun m hm n hn i j ↦ hcol _ (hr' m hm i) _ (hr' n hn j)
  let alt (n : ℕ) : Fin 3 := if n % 2 = 0 then 0 else l
  have halt (n : ℕ) (θ : ℝ) : d θ (alt n) (alt (n + 1)) = d θ 0 l := by
    simp only [alt]
    rcases Nat.mod_two_eq_zero_or_one n with h | h
    · rw [ite_eq_left h, ite_eq_right (by omega)]
    · rw [ite_eq_right (by omega), ite_eq_left (by omega), d_comm]
  have key (n : ℕ) (hn : n ≤ 2 * N) :
      f ((2 * n : ℕ) * (c / 2)) (alt n) ≤ f' ((2 * n : ℕ) * (c' / 2)) (alt n) ∧
      (0 < n → f ((2 * n : ℕ) * (c / 2)) (alt n) < f' ((2 * n : ℕ) * (c' / 2)) (alt n)) := by
    induction n with
    | zero =>
      refine ⟨?_, fun h ↦ absurd h (lt_irrefl _)⟩
      simp only [mul_zero, Nat.cast_zero, zero_mul]
      exact (h0 _).le
    | succ n ih =>
      have ih := (ih (by omega)).1
      have a1 : f' ((2 * n : ℕ) * (c' / 2)) (alt n) ≤
          f' ((2 * (n + 1) : ℕ) * (c' / 2)) (alt (n + 1)) := by
        rw [hf'.1, halt]; push_cast; linarith
      have a2 : ¬ f ((2 * n : ℕ) * (c / 2)) (alt n) ≤
          f ((2 * (n + 1) : ℕ) * (c / 2)) (alt (n + 1)) := by
        rw [hf.1, halt]; push_cast; intro h; linarith
      have a3 : f ((2 * (n + 1) : ℕ) * (c / 2)) (alt (n + 1)) <
          f' ((2 * (n + 1) : ℕ) * (c' / 2)) (alt (n + 1)) := by
        rcases hcol _ (hl' (2 * (n + 1)) (by omega) (alt (n + 1))) _
          (hr' (2 * (n + 1)) (by omega) (alt (n + 1))) (by
            rw [e1 _ (by omega), e2 _ (by omega), h0]) with h | h
        · exact lt_of_le_of_ne h fun he ↦ a2 ((ih.trans a1).trans he.ge)
        · exact absurd ((ih.trans a1).trans h) a2
      exact ⟨a3.le, fun _ ↦ a3⟩
  have h := (key (2 * N) le_rfl).2 (by omega)
  have h4 : alt (2 * N) = 0 := by simp [alt]
  rwa [h4] at h

end Walk

/-- The parameters. -/
private abbrev Par : Type := ↥(Ioo (1 : ℝ) 2)

/-- The countable group of the parameter `θ`. -/
private def G (θ : ℝ) : Set ℝ := range fun p : ℚ × ℚ ↦ (p.1 + p.2 * θ : ℝ)

private theorem countable_G (θ : ℝ) : (G θ).Countable := countable_range _

private theorem rat_mem (θ : ℝ) (q : ℚ) : (q : ℝ) ∈ G θ := ⟨(q, 0), by simp⟩

private theorem mul_mem (θ : ℝ) (q : ℚ) : (q : ℝ) * θ ∈ G θ := ⟨(0, q), by simp⟩

/-- Three lines. -/
private def P (θ : Par) : Type := {p : ℝ × Fin 3 // p.1 ∈ G θ.val}

private noncomputable instance (θ : Par) : PartialOrder (P θ) where
  le p q := p.val.1 + d θ.val p.val.2 q.val.2 ≤ q.val.1
  le_refl p := by rw [d_self]; exact (add_zero _).le
  le_trans p q r h1 h2 := by
    have := d_triangle θ.property.1 θ.property.2 p.val.2 q.val.2 r.val.2
    change _ + _ ≤ _ at h1
    change _ + _ ≤ _ at h2
    linarith
  le_antisymm p q h1 h2 := by
    change _ + _ ≤ _ at h1
    change _ + _ ≤ _ at h2
    have h3 : p.val.2 = q.val.2 := by
      by_contra h
      linarith [one_le_d θ.property.1 h, one_le_d θ.property.1 (Ne.symm h)]
    rw [h3, d_self] at h1 h2
    exact Subtype.ext (Prod.ext (by linarith) h3)

private theorem le_iff {θ : Par} {p q : P θ} :
    p ≤ q ↔ p.val.1 + d θ.val p.val.2 q.val.2 ≤ q.val.1 := Iff.rfl

private instance (θ : Par) : Countable (P θ) := by
  have : ({p : ℝ × Fin 3 | p.1 ∈ G θ.val}).Countable :=
    ((countable_G θ.val).prod (countable_univ (α := Fin 3))).mono fun p hp ↦ mk_mem_prod hp trivial
  exact this.to_subtype

/-- The space with a greatest point. -/
private abbrev X (θ : Par) : Type := WithUpperSet (WithTop (P θ))

private theorem isAlexandroff_X (θ : Par) : QagtPartQ3.IsAlexandroffSpace (X θ) :=
  fun _ h ↦ isOpen_sInter h

private noncomputable instance (θ : Par) : PartialOrder (X θ) :=
  inferInstanceAs (PartialOrder (WithTop (P θ)))

private theorem t0Space_X (θ : Par) : T0Space (X θ) := by
  refine ⟨fun x y h ↦ ?_⟩
  exact le_antisymm (Topology.IsUpperSet.specializes_iff_le.1 h.specializes')
    (Topology.IsUpperSet.specializes_iff_le.1 h.specializes)

private theorem weight_X (θ : Par) : topWeight (X θ) ≤ ℵ₀ := by
  have hB : IsTopologicalBasis (range fun x : X θ ↦ Ici x) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ⟨Ici x, ⟨x, rfl⟩, self_mem_Ici,
      fun y hy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hy hx⟩
    rintro _ ⟨x, rfl⟩
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x)
  have : Countable (X θ) := inferInstanceAs (Countable (WithTop (P θ)))
  exact (csInf_le' ⟨_, hB, rfl⟩ : topWeight (X θ) ≤ _).trans
    (Cardinal.le_aleph0_iff_set_countable.2 (countable_range _))

/-- Three chains and a greatest element have dimension at most two. -/
private theorem dim_X (θ : Par) : QagtPartQ3.QuasiCoveringDimLe 2 (X θ) := by
  classical
  intro r U hU _
  have hup (j : Fin r) : IsUpperSet (U j) := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hU j)
  rcases r.eq_zero_or_pos with rfl | hr
  · exact ⟨0, U, fun j ↦ j.elim0, rfl, fun x ↦ by
      rw [eq_empty_of_isEmpty {j : Fin 0 | x ∈ U j}, ncard_empty]; exact Nat.zero_le _⟩
  let L (i : Fin 3) : Set (X θ) :=
    {x | (∃ p : P θ, p.val.2 = i ∧ x = (p : WithTop (P θ))) ∨ x = (⊤ : WithTop (P θ))}
  -- one member of the family is the largest one on a given line
  have hbig (i : Fin 3) : ∃ j, ∀ j', U j' ∩ L i ⊆ U j := by
    have htot (j j' : Fin r) : U j ∩ L i ⊆ U j' ∩ L i ∨ U j' ∩ L i ⊆ U j ∩ L i := by
      by_contra h
      push Not at h
      obtain ⟨⟨x, hx, hx'⟩, ⟨y, hy, hy'⟩⟩ := And.intro (not_subset.1 h.1) (not_subset.1 h.2)
      have hxy : x ≤ y ∨ y ≤ x := by
        rcases hx.2 with ⟨p, hp, rfl⟩ | rfl
        · rcases hy.2 with ⟨q, hq, rfl⟩ | rfl
          · have hpq : d θ.val p.val.2 q.val.2 = 0 := by rw [hp, hq, d_self]
            have hqp : d θ.val q.val.2 p.val.2 = 0 := by rw [hp, hq, d_self]
            rcases le_total p.val.1 q.val.1 with h | h
            · exact Or.inl (WithTop.coe_le_coe.2 (le_iff.2 (by rw [hpq, add_zero]; exact h)))
            · exact Or.inr (WithTop.coe_le_coe.2 (le_iff.2 (by rw [hqp, add_zero]; exact h)))
          · exact Or.inl (le_top (α := WithTop (P θ)))
        · exact Or.inr (le_top (α := WithTop (P θ)))
      rcases hxy with h | h
      · exact hy' ⟨hup j h hx.1, hy.2⟩
      · exact hx' ⟨hup j' h hy.1, hx.2⟩
    have : Nonempty (Fin r) := ⟨⟨0, hr⟩⟩
    obtain ⟨j, hj⟩ := Finite.exists_max fun j ↦ (Finset.univ.filter fun j' ↦
      U j' ∩ L i ⊆ U j ∩ L i).card
    refine ⟨j, fun j' ↦ ?_⟩
    rcases htot j' j with h | h
    · exact h.trans inter_subset_left
    · by_contra hcon
      refine absurd (hj j') (not_le.2 (Finset.card_lt_card ?_))
      refine Finset.ssubset_iff_of_subset (fun k hk ↦ ?_) |>.2 ⟨j', ?_, fun hk ↦ ?_⟩
      · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk ⊢
        exact hk.trans h
      · simp
      · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
        exact hcon (hk.trans inter_subset_left)
  choose j hj using hbig
  refine ⟨3, fun i ↦ U (j i), fun i ↦ ⟨hU _, j i, subset_rfl⟩, ?_, fun x ↦ ?_⟩
  · refine (iUnion_subset fun i ↦ subset_iUnion U (j i)).antisymm ?_
    refine iUnion_subset fun j' x hx ↦ ?_
    obtain ⟨i, hi⟩ : ∃ i, x ∈ L i := by
      rcases h : (x : WithTop (P θ)) with _ | p
      · exact ⟨0, Or.inr rfl⟩
      · exact ⟨p.val.2, Or.inl ⟨p, rfl, rfl⟩⟩
    exact mem_iUnion.2 ⟨i, hj i j' ⟨hx, hi⟩⟩
  · refine (ncard_le_ncard (subset_univ _) finite_univ).trans ?_
    rw [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin]

/-- In a space of dimension at most two the points below a point contain no antichain of four
points. -/
private theorem card_antichain {T : Type} [TopologicalSpace T]
    (hT : QagtPartQ3.IsAlexandroffSpace T) (hdim : QagtPartQ3.QuasiCoveringDimLe 2 T) (w : T)
    (t : Finset T) (htw : ∀ x ∈ t, w ⤳ x) (hat : ∀ x ∈ t, ∀ y ∈ t, x ⤳ y → x = y) :
    t.card ≤ 3 := by
  classical
  let m (x : T) : Set T := ⋂₀ {U | IsOpen U ∧ x ∈ U}
  have hmo (x : T) : IsOpen (m x) := hT _ fun U hU ↦ hU.1
  have hmx (x : T) : x ∈ m x := fun U hU ↦ hU.2
  have hms {x y : T} : y ∈ m x ↔ y ⤳ x := by
    rw [specializes_iff_forall_open]
    exact ⟨fun h U hU hx ↦ h U ⟨hU, hx⟩, fun h U hU ↦ h U hU.1 hU.2⟩
  let e := t.equivFin
  let U : Fin (t.card + 1) → Set T :=
    Fin.cons (α := fun _ ↦ Set T) (closure (⋃ x ∈ t, m x))ᶜ fun i ↦ m (e.symm i).val
  have hU0 : U 0 = (closure (⋃ x ∈ t, m x))ᶜ := rfl
  have hUs (i : Fin t.card) : U i.succ = m (e.symm i).val := rfl
  have hUo (i : Fin (t.card + 1)) : IsOpen (U i) := by
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · rw [hU0]; exact isClosed_closure.isOpen_compl
    · rw [hUs]; exact hmo _
  have hmem {x : T} (hx : x ∈ t) : U (e ⟨x, hx⟩).succ = m x := by
    rw [hUs, Equiv.symm_apply_apply]
  have hdense : Dense (⋃ i, U i) := by
    rw [dense_iff_closure_eq, eq_univ_iff_forall]
    intro x
    by_cases hx : x ∈ closure (⋃ x ∈ t, m x)
    · refine closure_mono (iUnion₂_subset fun y hy ↦ ?_) hx
      rw [← hmem hy]; exact subset_iUnion U _
    · exact subset_closure (mem_iUnion.2 ⟨0, hx⟩)
  obtain ⟨n, V, hV, hVU, hcard⟩ := hdim _ U hUo hdense
  -- the minimal neighbourhoods of the points of the antichain are members of the refinement
  have hex (x : T) (hx : x ∈ t) : ∃ j, V j = m x := by
    have h1 : x ∈ ⋃ j, V j := by
      rw [hVU]; exact mem_iUnion.2 ⟨(e ⟨x, hx⟩).succ, by rw [hmem hx]; exact hmx x⟩
    obtain ⟨j, hj⟩ := mem_iUnion.1 h1
    refine ⟨j, Subset.antisymm ?_ fun y hy ↦ hy _ ⟨(hV j).1, hj⟩⟩
    obtain ⟨i, hi⟩ := (hV j).2
    revert hi
    refine Fin.cases (fun h ↦ ?_) (fun k h ↦ ?_) i
    · exact absurd (subset_closure (mem_iUnion₂.2 ⟨x, hx, hmx x⟩)) (h hj)
    · rw [hUs] at h
      have h2 := hat x hx _ (e.symm k).property (hms.1 (h hj))
      rwa [← h2] at h
  have hne : Nonempty (Fin n) ∨ t = ∅ := by
    rcases t.eq_empty_or_nonempty with h | ⟨x, hx⟩
    · exact Or.inr h
    · exact Or.inl ⟨(hex x hx).choose⟩
  rcases hne with hne | rfl
  swap
  · simp
  choose! j hj using hex
  have h1 : (j '' (t : Set T)).ncard = t.card := by
    rw [InjOn.ncard_image, ncard_coe_finset]
    intro x hx y hy hxy
    refine hat x hx y hy (hms.1 ?_)
    rw [← hj y hy, ← hxy, hj x hx]; exact hmx x
  rw [← h1]
  refine (ncard_le_ncard ?_ (toFinite _)).trans (hcard w)
  rintro _ ⟨x, hx, rfl⟩
  change w ∈ V (j x)
  rw [hj x hx, hms]; exact htw x hx

/-- An Alexandroff `T₀`-space of countable weight is countable. -/
private theorem countable_of_weight {T : Type} [TopologicalSpace T] [T0Space T]
    (hT : QagtPartQ3.IsAlexandroffSpace T) (h : topWeight T ≤ ℵ₀) : Countable T := by
  have hne : {κ : Cardinal | ∃ B : Set (Set T), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hB, hBk⟩ := csInf_mem hne
  have hc : B.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, hBk]; exact h
  let m (x : T) : Set T := ⋂₀ {U | IsOpen U ∧ x ∈ U}
  have hmo (x : T) : IsOpen (m x) := hT _ fun U hU ↦ hU.1
  have hmx (x : T) : x ∈ m x := fun U hU ↦ hU.2
  have hmB (x : T) : m x ∈ B := by
    obtain ⟨V, hV, hxV, hVm⟩ := hB.exists_subset_of_mem_open (hmx x) (hmo x)
    rwa [hVm.antisymm fun y hy ↦ hy _ ⟨hB.isOpen hV, hxV⟩] at hV
  have : Countable ↥B := hc.to_subtype
  refine Function.Injective.countable (f := fun x ↦ (⟨m x, hmB x⟩ : ↥B)) fun x y hxy ↦ ?_
  have hxy' : m x = m y := congrArg Subtype.val hxy
  have h1 : x ⤳ y := specializes_iff_forall_open.2 fun U hU hy ↦
    (hxy' ▸ hmx x : x ∈ m y) U ⟨hU, hy⟩
  have h2 : y ⤳ x := specializes_iff_forall_open.2 fun U hU hx ↦
    (hxy' ▸ hmx y : y ∈ m x) U ⟨hU, hx⟩
  exact (h1.antisymm h2).eq

/-- **TBE-OP-4785.** There is no universal space among the Alexandroff `T₀`-spaces of countable
weight and quasi covering dimension at most two. -/
public theorem op4785 : ¬ QagtPartQ3.GeorgiouUniversalAlexandroffT0QuasiDimLeK := by
  intro H
  obtain ⟨T, _, hT, _, hwT, hdim, huniv⟩ := H 2 ℵ₀ le_rfl
  have hcount := countable_of_weight hT hwT
  let _ : PartialOrder T := specializationOrder T
  have hle {x y : T} : x ≤ y ↔ y ⤳ x := Iff.rfl
  have hw (w : T) (t : Finset T) (h : ∀ x ∈ t, x ≤ w)
      (hat : IsAntichain (· ≤ ·) (t : Set T)) : t.card ≤ 3 :=
    card_antichain hT hdim w t (fun x hx ↦ hle.1 (h x hx)) fun x hx y hy hxy ↦
      (hat.eq hy hx (hle.2 hxy)).symm
  -- the embeddings, extended to all pairs
  have hemb (θ : Par) : ∃ (w : T) (f : ℝ → Fin 3 → T), (∀ s i, f s i ≤ w) ∧
      ∀ s ∈ G θ.val, ∀ t ∈ G θ.val, ∀ i j, f s i ≤ f t j ↔ s + d θ.val i j ≤ t := by
    classical
    obtain ⟨e, he⟩ := huniv (X θ) (isAlexandroff_X θ) (t0Space_X θ) (weight_X θ) (dim_X θ)
    have hee (x y : X θ) : e x ≤ e y ↔ x ≤ y := by
      rw [hle, he.isInducing.specializes_iff, Topology.IsUpperSet.specializes_iff_le]
    refine ⟨e (⊤ : WithTop (P θ)), fun s i ↦ if h : s ∈ G θ.val then
      e (WithTop.some (⟨(s, i), h⟩ : P θ)) else e (⊤ : WithTop (P θ)), fun s i ↦ ?_,
      fun s hs t ht i j ↦ ?_⟩
    · have h (x : X θ) : e x ≤ e (⊤ : WithTop (P θ)) := (hee _ _).2 (le_top (α := WithTop (P θ)))
      by_cases hs : s ∈ G θ.val
      · simp only [hs, dite_true]; exact h _
      · simp only [hs, dite_false]; exact h _
    · simp only [hs, ht, dite_true]
      refine (hee _ _).trans ?_
      exact WithTop.coe_le_coe.trans (le_iff (p := ⟨(s, i), hs⟩) (q := ⟨(t, j), ht⟩))
  choose w f hfw hf using hemb
  have hunc : ¬ Countable Par := by
    rw [countable_coe_iff, Cardinal.Real.Ioo_countable_iff]
    norm_num
  have hninj : ¬ Function.Injective fun θ : Par ↦ (w θ, f θ 0) := fun h ↦ hunc h.countable
  simp only [Function.Injective, not_forall] at hninj
  obtain ⟨θ, θ', heq, hne⟩ := hninj
  -- the asymmetric part
  have main (θ θ' : Par) (h1 : w θ = w θ') (h2 : f θ 0 = f θ' 0) (h : θ.val < θ'.val) :
      False := by
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn h
    have hr0 : (0 : ℝ) < r := by linarith [θ.property.1]
    have hrq : (0 : ℚ) < r := by exact_mod_cast hr0
    obtain ⟨q, p, hq, hp, hrat⟩ : ∃ q p : ℕ, 0 < q ∧ 0 < p ∧ (r : ℝ) = p / q := by
      refine ⟨r.den, r.num.toNat, r.den_pos, ?_, ?_⟩
      · have := Rat.num_pos.2 hrq; omega
      · have h3 : ((r.num.toNat : ℤ) : ℝ) = r.num := by
          rw [Int.toNat_of_nonneg (Rat.num_pos.2 hrq).le]
        rw [← Int.cast_natCast, h3]
        exact_mod_cast (Rat.num_div_den r).symm
    have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
    have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
    have hθ := θ.property
    have hθ' := θ'.property
    have good (θ : Par) (c : ℝ) (hc : ∀ n : ℕ, n * (c / 2) ∈ G θ.val) :
        Good θ.val c (w θ) (f θ) :=
      ⟨fun m n i j ↦ hf θ _ (hc m) _ (hc n) i j, hfw θ⟩
    have a1 : Good θ.val (θ.val / r) (w θ) (f θ) := good θ _ fun n ↦ by
      convert! mul_mem θ.val (n / 2 / r) using 1
      push_cast; ring
    have a2 : Good θ'.val 1 (w θ) (f θ') := h1 ▸ good θ' _ fun n ↦ by
      convert! rat_mem θ'.val (n / 2) using 1
      push_cast; ring
    have a3 : Good θ'.val r (w θ) (f θ') := h1 ▸ good θ' _ fun n ↦ by
      convert! rat_mem θ'.val (n * r / 2) using 1
      push_cast; ring
    have a4 : Good θ.val θ.val (w θ) (f θ) := good θ _ fun n ↦ by
      convert! mul_mem θ.val (n / 2) using 1
      push_cast; ring
    have hc1 : θ.val / r < 1 := (div_lt_one hr0).2 hr
    have hd1 (θ : ℝ) : d θ 0 1 = 1 := by simp [d]
    have hd2 (θ : ℝ) : d θ 0 2 = θ := by simp [d]
    have b1 := walk (hw (w θ)) hθ.1 hθ'.1 (div_pos (by linarith [hθ.1]) hr0) (by linarith)
      one_pos one_lt_two a1 a2 (fun i ↦ congrFun h2 i) (l := 1)
      (by rw [hd1]; exact hc1) (hd1 _).le hp
    have b2 := walk (hw (w θ)) hθ'.1 hθ.1 hr0 (by linarith [hθ'.2]) (by linarith [hθ.1]) hθ.2
      a3 a4 (fun i ↦ (congrFun h2 i).symm) (l := 2) (by rw [hd2]; exact hr')
      (hd2 _).le hq
    have c1 : ((2 * (2 * p) : ℕ) : ℝ) * (θ.val / r / 2) = (2 * (2 * q) : ℕ) * (θ.val / 2) := by
      rw [hrat]; push_cast; field_simp
    have c2 : ((2 * (2 * p) : ℕ) : ℝ) * (1 / 2) = (2 * (2 * q) : ℕ) * (r / 2) := by
      rw [hrat]; push_cast; field_simp
    rw [c1, c2] at b1
    exact lt_asymm b1 b2
  have h1 : w θ = w θ' := congrArg Prod.fst heq
  have h2 : f θ 0 = f θ' 0 := congrArg Prod.snd heq
  rcases lt_or_gt_of_ne (fun h ↦ hne (Subtype.ext h) : θ.val ≠ θ'.val) with h | h
  · exact main θ θ' h1 h2 h
  · exact main θ' θ h1.symm h2.symm h

end TopologyByExample.OpenProblems.Resolved.ThreeLines
