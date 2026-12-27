/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrpTreeGroup

/-!
# A first-countable paratopological group that is a `p`-space but not a Moore space

The group of `GrpTreeGroup`, the free abelian group on a tree-like space, is a `p`-space. For a
point `g` and `k : ℕ` one takes the neighbourhood `g + P m`, with `m ≥ k` larger than the lengths
of certain entries of the points in the support of `g`. If a point `h` belongs to the `k`-th
neighbourhood of `g k` for all `k`, then every neighbourhood of `h` contains the intersection of two
of these sets. The proof combines two matchings into chains and uses the description of the walks
in the tree-like space. Open extensions to the Stone–Čech compactification then give a feathering.
This refutes TBE-OP-2355 and TBE-OP-2796.

The questions are the two cases of Open Problem 5.7.4 of A. V. Arhangel'skii and M. G. Tkachenko,
*Topological Groups and Related Structures* (2008).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace Relation
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Resolved.TreeGroup

open TreeSpace Arrows

/-! ### Combining two matchings -/

section Chains

variable {X : Type*} {F₁ F₂ G : X → X → Prop}

/-- Alternating chains from `u` to `v`, with the multisets of intermediate sources and targets. -/
private inductive Ch (F₁ F₂ : X → X → Prop) : X → Multiset X → Multiset X → X → Prop
  | last {u w v : X} : F₁ u w → F₂ v w → Ch F₁ F₂ u 0 {w} v
  | cons {u w c v : X} {E W : Multiset X} : F₁ u w → F₂ c w → Ch F₁ F₂ c E W v →
      Ch F₁ F₂ u (c ::ₘ E) (w ::ₘ W) v

private theorem Ch.rel_right {u v : X} {E W : Multiset X} (h : Ch F₁ F₂ u E W v) :
    Multiset.Rel F₂ (v ::ₘ E) W := by
  induction h with
  | last _ h2 => exact .cons h2 .zero
  | cons _ h2 _ ih =>
    rw [Multiset.cons_swap]
    exact .cons h2 ih

private theorem Ch.rel_left {u v : X} {E W : Multiset X} (h : Ch F₁ F₂ u E W v) :
    Multiset.Rel F₁ (u ::ₘ E) W := by
  induction h with
  | last h1 _ => exact .cons h1 .zero
  | cons h1 _ _ ih => exact .cons h1 ih

private theorem Ch.rel_mem (hG : ∀ x, G x x) (h₁ : ∀ x y, F₁ x y → G x y)
    (h₂ : ∀ x y, F₂ x y → G x y) {u v : X} {E W : Multiset X} (h : Ch F₁ F₂ u E W v) {y : X}
    (hy : y ∈ W) : Multiset.Rel G (y ::ₘ E) W := by
  induction h with
  | last _ _ =>
    rw [Multiset.mem_singleton.1 hy]
    exact .cons (hG _) .zero
  | cons _ h2 hc ih =>
    rcases Multiset.mem_cons.1 hy with rfl | hy
    · exact .cons (hG _) (hc.rel_left.mono fun _ _ _ _ ↦ h₁ _ _)
    · rw [Multiset.cons_swap]
      exact .cons (h₂ _ _ h2) (ih hy)

/-- A chain can be split off from two matchings with the same targets. -/
private theorem exists_chain (n : ℕ) : ∀ (u : X) (U V E W : Multiset X), E.card = n →
    Multiset.Rel F₁ (u ::ₘ (U + E)) W → Multiset.Rel F₂ (V + E) W →
    ∃ v V' E₁ E₂ W₁ W₂, V = v ::ₘ V' ∧ E = E₁ + E₂ ∧ W = W₁ + W₂ ∧ Ch F₁ F₂ u E₁ W₁ v ∧
      Multiset.Rel F₁ (U + E₂) W₂ ∧ Multiset.Rel F₂ (V' + E₂) W₂ := by
  induction n with
  | zero =>
    intro u U V E W hE h1 h2
    obtain rfl := Multiset.card_eq_zero.1 hE
    obtain ⟨w, W₂, huw, h1', rfl⟩ := Multiset.rel_cons_left.1 h1
    rw [add_zero] at h2
    obtain ⟨v, V', hvw, h2', rfl⟩ := Multiset.rel_cons_right.1 h2
    exact ⟨v, V', 0, 0, {w}, W₂, rfl, rfl, rfl, .last huw hvw, h1', by rwa [add_zero]⟩
  | succ n ih =>
    intro u U V E W hE h1 h2
    obtain ⟨w, W₂, huw, h1', rfl⟩ := Multiset.rel_cons_left.1 h1
    obtain ⟨v, B, hvw, h2', he⟩ := Multiset.rel_cons_right.1 h2
    have hv : v ∈ V + E := he ▸ Multiset.mem_cons_self v B
    rcases Multiset.mem_add.1 hv with hv | hv
    · obtain ⟨V', rfl⟩ := Multiset.exists_cons_of_mem hv
      rw [Multiset.cons_add, Multiset.cons_inj_right] at he
      exact ⟨v, V', 0, E, {w}, W₂, rfl, (zero_add E).symm, rfl, .last huw hvw, h1',
        he ▸ h2'⟩
    · obtain ⟨E', rfl⟩ := Multiset.exists_cons_of_mem hv
      rw [Multiset.add_cons, Multiset.cons_inj_right] at he
      rw [Multiset.card_cons, Nat.succ_inj] at hE
      rw [Multiset.add_cons] at h1'
      obtain ⟨v', V', E₁, E₂, W₁, W₃, rfl, rfl, rfl, hc, h3, h4⟩ :=
        ih v U V E' W₂ hE h1' (he ▸ h2')
      exact ⟨v', V', v ::ₘ E₁, E₂, w ::ₘ W₁, W₃, rfl, (Multiset.cons_add _ _ _).symm,
        (Multiset.cons_add _ _ _).symm, .cons huw hvw hc, h3, h4⟩

/-- **Combination of two matchings.** -/
private theorem combine (h₁ : ∀ x y, F₁ x y → G x y) {Θ : X → X → Prop} (U : Multiset X) :
    ∀ V Y E W : Multiset X,
    (∀ u ∈ U, ∀ v ∈ V, ∀ y ∈ Y, ∀ E₁ W₁, Θ v y → Ch F₁ F₂ u E₁ W₁ v →
      Multiset.Rel G (y ::ₘ E₁) W₁) →
    Multiset.Rel F₁ (U + E) W → Multiset.Rel F₂ (V + E) W → Multiset.Rel Θ V Y →
    Multiset.Rel G (Y + E) W := by
  induction U using Multiset.induction_on with
  | empty =>
    intro V Y E W _ h1 h2 h3
    have hc := (Multiset.card_eq_card_of_rel h1).trans (Multiset.card_eq_card_of_rel h2).symm
    rw [Multiset.card_add, Multiset.card_add, Multiset.card_zero, Nat.add_right_cancel_iff,
      eq_comm, Multiset.card_eq_card_of_rel h3, Multiset.card_eq_zero] at hc
    rw [hc]
    exact h1.mono fun _ _ _ _ ↦ h₁ _ _
  | cons u U ih =>
    intro V Y E W hch h1 h2 h3
    rw [Multiset.cons_add] at h1
    obtain ⟨v, V', E₁, E₂, W₁, W₂, rfl, rfl, rfl, hc, h4, h5⟩ :=
      exists_chain _ u U V E W rfl h1 h2
    obtain ⟨y, Y', hvy, h6, rfl⟩ := Multiset.rel_cons_left.1 h3
    have h7 := hch u (Multiset.mem_cons_self _ _) v (Multiset.mem_cons_self _ _) y
      (Multiset.mem_cons_self _ _) E₁ W₁ hvy hc
    have h8 := ih V' Y' E₂ W₂ (fun u hu v hv y hy ↦ hch u (Multiset.mem_cons_of_mem hu) v
      (Multiset.mem_cons_of_mem hv) y (Multiset.mem_cons_of_mem hy)) h4 h5 h6
    have := h7.add h8
    rwa [show y ::ₘ E₁ + (Y' + E₂) = y ::ₘ Y' + (E₁ + E₂) by
      rw [Multiset.cons_add, Multiset.cons_add, add_left_comm]] at this

/-- Splitting a matching whose sources and targets are separated. -/
private theorem split {U H Y N : Multiset X} (h : Multiset.Rel G (U + H) (Y + N))
    (h1 : ∀ x ∈ H, ∀ y ∈ Y, ¬ G x y) (h2 : ∀ x ∈ H, ∀ z ∈ N, G x z → x = z)
    (h3 : ∀ x ∈ U, ∀ z ∈ N, ¬ G x z) : N = H ∧ Multiset.Rel G U Y := by
  classical
  obtain ⟨B₀, B₁, h4, h5, he⟩ := Multiset.rel_add_left.1 h
  have h6 : ∀ z ∈ B₀, z ∉ N := fun z hz hN ↦ by
    obtain ⟨x, hx, hxz⟩ := Multiset.exists_mem_of_rel_of_mem (Multiset.rel_flip.2 h4) hz
    exact h3 x hx z hN hxz
  have h7 : ∀ z ∈ B₁, z ∉ Y := fun z hz hY ↦ by
    obtain ⟨x, hx, hxz⟩ := Multiset.exists_mem_of_rel_of_mem (Multiset.rel_flip.2 h5) hz
    exact h1 x hx z hY hxz
  have h8 : Y = B₀ ∧ N = B₁ := by
    have (z : X) : Y.count z = B₀.count z ∧ N.count z = B₁.count z := by
      have hc := congrArg (Multiset.count z) he
      rw [Multiset.count_add, Multiset.count_add] at hc
      by_cases hz : z ∈ B₀
      · have e1 := Multiset.count_eq_zero.2 (h6 z hz)
        have e2 := Multiset.count_pos.2 hz
        by_cases hz' : z ∈ B₁
        · have e3 := Multiset.count_eq_zero.2 (h7 z hz')
          omega
        · have e3 := Multiset.count_eq_zero.2 hz'
          omega
      · have e2 := Multiset.count_eq_zero.2 hz
        by_cases hz' : z ∈ B₁
        · have e3 := Multiset.count_eq_zero.2 (h7 z hz')
          omega
        · have e3 := Multiset.count_eq_zero.2 hz'
          omega
    exact ⟨Multiset.ext.2 fun z ↦ (this z).1, Multiset.ext.2 fun z ↦ (this z).2⟩
  refine ⟨?_, h8.1 ▸ h4⟩
  rw [← h8.2] at h5
  exact (Multiset.rel_eq.1 (h5.mono h2)).symm

end Chains

/-! ### Far points -/

/-- The point has a long common part with the chain `a`. -/
private def Far (J : ℕ) (a : A) (e : D) : Prop :=
  (∀ l < lv a, e.val.row l = (mem a 0).val.row l) ∧
    ∀ i ≤ J, (e.val.row (lv a))[i]? = some (mem a i).val

/-- The chain has a long common part with the chain `a`. -/
private def FarA (J : ℕ) (a b : A) : Prop :=
  lv a ≤ lv b ∧ (∀ l < lv a, (mem b 0).val.row l = (mem a 0).val.row l) ∧
    (lv a < lv b → ∀ i ≤ J, ((mem b 0).val.row (lv a))[i]? = some (mem a i).val) ∧
    (lv b = lv a → ∀ i ≤ J, mem b i = mem a i)

private theorem row_get (b : A) (i j : ℕ) (hj : j < i) :
    ((mem b i).val.row (lv b))[j]? = some (mem b j).val := by
  rw [row_lv]
  simp [hj]

private theorem far_forward {J : ℕ} {a b : A} (h : FarA J a b) (i : ℕ) :
    (i ≤ J ∧ mem b i = mem a i) ∨ Far J a (mem b i) := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  rcases h1.lt_or_eq with hlt | heq
  · refine Or.inr ⟨fun l hl ↦ (row_lt b i (hl.trans hlt)).trans (h2 l hl), fun j hj ↦ ?_⟩
    rw [row_lt b i hlt]
    exact h3 hlt j hj
  · by_cases hiJ : i ≤ J
    · exact Or.inl ⟨hiJ, h4 heq.symm i hiJ⟩
    · refine Or.inr ⟨fun l hl ↦ (row_lt b i (heq ▸ hl)).trans (h2 l hl), fun j hj ↦ ?_⟩
      rw [heq, row_get b i j (by omega), h4 heq.symm j hj]

private theorem far_backward {J M : ℕ} {a b : A} (hJM : J < M)
    (ha : ∀ l < lv a, ((mem a 0).val.row l).length < M) {i : ℕ} (hi : M ≤ i)
    (h : Far J a (mem b i)) : FarA J a b := by
  obtain ⟨h1, h2⟩ := h
  have hle : lv a ≤ lv b := by
    by_contra! hlt
    have h5 := ha _ hlt
    rw [← h1 _ hlt, length_row] at h5
    omega
  refine ⟨hle, fun l hl ↦ (row_lt b i (hl.trans_le hle)).symm.trans (h1 l hl), fun hlt j hj ↦ ?_,
    fun heq j hj ↦ ?_⟩
  · rw [← row_lt b i hlt]
    exact h2 j hj
  · have h6 := h2 j hj
    rw [← heq, row_get b i j (by omega)] at h6
    exact Subtype.ext (Option.some_injective _ h6)

private theorem R_inr {k : ℕ} {b : A} {y : X} (h : R k (Sum.inr b) y) :
    y = Sum.inr b ∨ ∃ i ≥ k, y = Sum.inl (mem b i) := by
  rcases h with rfl | ⟨b', i, hi, h1, rfl⟩
  · exact Or.inl rfl
  · obtain rfl := Sum.inr_injective h1
    exact Or.inr ⟨i, hi, rfl⟩

private theorem R_inl {k : ℕ} {d : D} {y : X} (h : R k (Sum.inl d) y) : y = Sum.inl d := by
  rcases h with rfl | ⟨b', i, hi, h1, rfl⟩
  · rfl
  · simp at h1

/-- The two kinds of far points. -/
private def FarX (J : ℕ) (a : A) : X → Prop := Sum.elim (Far J a) (FarA J a)

private theorem farX_forward {J k : ℕ} {a : A} {x y : X} (h : FarX J a x) (hxy : R k x y) :
    (∃ i, k ≤ i ∧ i ≤ J ∧ y = Sum.inl (mem a i)) ∨ FarX J a y := by
  rcases x with d | b
  · rw [R_inl hxy]
    exact Or.inr h
  · rcases R_inr hxy with rfl | ⟨i, hi, rfl⟩
    · exact Or.inr h
    · rcases far_forward h i with ⟨hJ, he⟩ | hf
      · exact Or.inl ⟨i, hi, hJ, by rw [he]⟩
      · exact Or.inr hf

private theorem farX_backward {J M : ℕ} {a : A} (hJM : J < M)
    (ha : ∀ l < lv a, ((mem a 0).val.row l).length < M) {x y : X} (h : FarX J a x)
    (hxy : R M y x) : FarX J a y := by
  rcases y with d | b
  · rwa [← R_inl hxy]
  · rcases R_inr hxy with rfl | ⟨i, hi, rfl⟩
    · exact h
    · exact far_backward hJM ha hi h

private theorem step_forward {κ M : ℕ} {x y : X} (h : R κ x y) :
    ReflTransGen (Step κ M) x y := .single (Or.inl h)

private theorem step_backward {κ M : ℕ} {x y : X} (h : R M y x) :
    ReflTransGen (Step κ M) x y := .single (Or.inr h)

private theorem Ch.walk {κ M : ℕ} {u v : X} {E W : Multiset X} (h : Ch (R κ) (R M) u E W v) :
    ReflTransGen (Step κ M) u v := by
  induction h with
  | last h1 h2 => exact (step_forward h1).trans (step_backward h2)
  | cons h1 h2 _ ih => exact ((step_forward h1).trans (step_backward h2)).trans ih

/-- A chain between points of a finite set that ends with a proper step passes through the final
point. -/
private theorem exists_through {F : Set X} (hF : F.Finite) : ∃ M₀, ∀ M ≥ M₀, ∀ κ ≤ M, ∀ u ∈ F,
    ∀ y ∈ F, ∀ v E W, v ≠ y → R M v y → Ch (R κ) (R M) u E W v → y ∈ W := by
  obtain ⟨J, N, M₀, F', hDF, hAF, hJ1, -, -, hlv, hN, hJM₀, hM₀⟩ := exists_constants hF
  refine ⟨M₀, fun M hMM κ hκ u hu y hy v E W hvy hRy hc ↦ ?_⟩
  have hJM : J < M := hJM₀.trans_le hMM
  have hM : ∀ d ∈ F', ∀ l ≤ N, (d.val.row l).length < M := fun d hd l hl ↦
    (hM₀ d hd l hl).trans_le hMM
  have hlast : Step κ M v y := Or.inl (R_mono hκ hRy)
  obtain ⟨e, rfl⟩ : ∃ e, y = Sum.inl e := by
    rcases hRy with h | ⟨_, _, _, _, h⟩
    · exact absurd h hvy
    · exact ⟨_, h⟩
  have hD (d : D) (hd : d ∈ F') (h : ReflTransGen (Step κ M) (Sum.inl d) (Sum.inl e)) :
      (Sum.inl e : X) = Sum.inl d := walk_D hlv hN hM hDF hd hy h
  rcases u with d | a
  · have he := hD d (hDF d hu) (hc.walk.tail hlast)
    cases hc with
    | last h1 _ => rw [he, ← R_inl h1]; exact Multiset.mem_singleton_self _
    | cons h1 _ _ => rw [he, ← R_inl h1]; exact Multiset.mem_cons_self _ _
  have ha : ∀ l < lv a, ((mem a 0).val.row l).length < M := fun l hl ↦
    hM _ (hAF a hu 0 (Nat.zero_le _)) l (hl.trans (hlv a hu)).le
  have hnotfar : ¬ Far J a e := fun h ↦ by
    have h1 := h.2 J le_rfl
    rw [List.getElem?_eq_none (hJ1 e a hy hu)] at h1
    simp at h1
  have hstart : FarX J a (Sum.inr a) :=
    ⟨le_rfl, fun _ _ ↦ rfl, fun h ↦ absurd h (lt_irrefl _), fun _ _ _ ↦ rfl⟩
  have haF := hAF a hu
  clear hu
  generalize (Sum.inr a : X) = u at hc hstart
  induction hc with
  | last h1 h2 =>
    rcases farX_forward hstart h1 with ⟨i, _, hiJ, rfl⟩ | h3
    · rw [hD _ (haF i hiJ) ((step_backward h2).tail hlast)]
      exact Multiset.mem_singleton_self _
    · rcases farX_forward (farX_backward hJM ha h3 h2) hRy with ⟨i, hi, hiJ, -⟩ | h4
      · omega
      · exact absurd h4 hnotfar
  | cons h1 h2 hc ih =>
    rcases farX_forward hstart h1 with ⟨i, _, hiJ, rfl⟩ | h3
    · rw [hD _ (haF i hiJ) (((step_backward h2).trans hc.walk).tail hlast)]
      exact Multiset.mem_cons_self _ _
    · exact Multiset.mem_cons_of_mem (ih hvy hRy hlast (farX_backward hJM ha h3 h2))

/-! ### The covers -/

/-- The indices of the neighbourhoods. -/
private theorem exists_index (g : X →₀ ℤ) (k : ℕ) : ∃ m ≥ k,
    (∀ z, g (Sum.inl z) ≠ 0 → ∀ l ≤ k, (z.val.row l).length < m) ∧
    ∀ z a, g (Sum.inl z) ≠ 0 → g (Sum.inr a) ≠ 0 → (z.val.row (lv a)).length < m := by
  have hD : {z : D | g (Sum.inl z) ≠ 0}.Finite :=
    (g.support.finite_toSet.preimage Sum.inl_injective.injOn).subset
      fun _ hz ↦ Finsupp.mem_support_iff.2 hz
  have hA : {a : A | g (Sum.inr a) ≠ 0}.Finite :=
    (g.support.finite_toSet.preimage Sum.inr_injective.injOn).subset
      fun _ hz ↦ Finsupp.mem_support_iff.2 hz
  obtain ⟨m₁, h1⟩ := ((hD.prod (finite_Iic k)).image
    fun p : D × ℕ ↦ (p.1.val.row p.2).length).bddAbove
  obtain ⟨m₂, h2⟩ := ((hD.prod hA).image
    fun p : D × A ↦ (p.1.val.row (lv p.2)).length).bddAbove
  refine ⟨k + m₁ + m₂ + 1, by omega, fun z hz l hl ↦ ?_, fun z a hz ha ↦ ?_⟩
  · have := h1 ⟨(z, l), ⟨hz, hl⟩, rfl⟩
    simp only at this
    omega
  · have := h2 ⟨(z, a), ⟨hz, ha⟩, rfl⟩
    simp only at this
    omega

/-- The index of the `k`-th neighbourhood of `g`. -/
private noncomputable def idx (g : X →₀ ℤ) (k : ℕ) : ℕ := (exists_index g k).choose

private theorem le_idx (g : X →₀ ℤ) (k : ℕ) : k ≤ idx g k := (exists_index g k).choose_spec.1

private theorem idx_level {g : X →₀ ℤ} {k : ℕ} {z : D} (hz : g (Sum.inl z) ≠ 0) {l : ℕ}
    (hl : l ≤ k) : (z.val.row l).length < idx g k := (exists_index g k).choose_spec.2.1 z hz l hl

private theorem idx_support {g : X →₀ ℤ} {k : ℕ} {z : D} (hz : g (Sum.inl z) ≠ 0) {a : A}
    (ha : g (Sum.inr a) ≠ 0) : (z.val.row (lv a)).length < idx g k :=
  (exists_index g k).choose_spec.2.2 z a hz ha

private theorem R_ne {k : ℕ} {x y : X} (h : R k x y) (hne : x ≠ y) :
    ∃ a z, x = Sum.inr a ∧ y = Sum.inl z ∧ k ≤ (z.val.row (lv a)).length := by
  rcases h with h | ⟨a, i, hi, rfl, rfl⟩
  · exact absurd h hne
  · exact ⟨a, _, rfl, rfl, by rwa [length_row]⟩

/-- If a point belongs to the `k`-th neighbourhoods of `g k`, then for large `k` the negative parts
are equal and the positive parts are matched. -/
private theorem eventually_match (h : X →₀ ℤ) : ∃ I, ∀ k ≥ I, ∀ g : X →₀ ℤ,
    h - g ∈ mon (R (idx g k)) →
      neg g = neg h ∧ Multiset.Rel (R (idx g k)) (pos g) (pos h) := by
  classical
  obtain ⟨m, hm, h1, h2⟩ := exists_index h 0
  have hA : {a : A | h (Sum.inr a) ≠ 0}.Finite :=
    (h.support.finite_toSet.preimage Sum.inr_injective.injOn).subset
      fun _ hz ↦ Finsupp.mem_support_iff.2 hz
  obtain ⟨m', hm'⟩ := (hA.image lv).bddAbove
  refine ⟨m + m', fun k hk g hg ↦ ?_⟩
  have hrel : Multiset.Rel (R (idx g k)) (pos g + neg h) (pos h + neg g) := by
    refine rel_of_mem (R_refl _) (R_trans _) hg _ _ ?_
    rw [map_add, map_add]
    nth_rw 3 [← cnt_pos_sub_neg g]
    nth_rw 3 [← cnt_pos_sub_neg h]
    abel
  refine split hrel (fun x hx y hy hxy ↦ ?_) (fun x hx z hz hxz ↦ ?_) fun x hx z hz hxz ↦ ?_
  · rw [Arrows.mem_neg] at hx
    rw [mem_pos] at hy
    obtain ⟨a, z, rfl, rfl, hle⟩ := R_ne hxy (by rintro rfl; omega)
    have := h2 z a hy.ne' hx.ne
    have := le_idx g k
    omega
  · by_contra hne
    rw [Arrows.mem_neg] at hx hz
    obtain ⟨a, z, rfl, rfl, hle⟩ := R_ne hxz hne
    have h3 : lv a ≤ m' := hm' ⟨a, hx.ne, rfl⟩
    have := idx_level (k := k) hz.ne (l := lv a) (by omega)
    omega
  · rw [Arrows.mem_neg] at hz
    rw [mem_pos] at hx
    obtain ⟨a, z, rfl, rfl, hle⟩ := R_ne hxz (by rintro rfl; omega)
    have := idx_support (k := k) hz.ne hx.ne'
    omega

/-- **Main proposition.** Every neighbourhood of a point that belongs to the `k`-th neighbourhood of
`g k` for all `k` contains the intersection of two of them. -/
private theorem exists_two (h : X →₀ ℤ) (g : ℕ → X →₀ ℤ)
    (hg : ∀ k, h - g k ∈ mon (R (idx (g k) k))) (j : ℕ) :
    ∃ i₁ i₂, ∀ e, e - g i₁ ∈ mon (R (idx (g i₁) i₁)) → e - g i₂ ∈ mon (R (idx (g i₂) i₂)) →
      e - h ∈ mon (R j) := by
  obtain ⟨I, hI⟩ := eventually_match h
  set i₁ := max I j
  obtain ⟨hH₁, -⟩ := hI i₁ (le_max_left _ _) _ (hg i₁)
  set κ := idx (g i₁) i₁
  have hjκ : j ≤ κ := (le_max_right I j).trans (le_idx _ _)
  obtain ⟨M₀, hM₀⟩ := exists_through (h.support.finite_toSet.union (g i₁).support.finite_toSet)
  set i₂ := max I (max M₀ κ)
  obtain ⟨hH₂, hΘ⟩ := hI i₂ (le_max_left _ _) _ (hg i₂)
  set M := idx (g i₂) i₂
  have hM : max M₀ κ ≤ M := (le_max_right _ _).trans (le_idx _ _)
  have hκM : κ ≤ M := (le_max_right _ _).trans hM
  have hjM : j ≤ M := hjκ.trans hκM
  refine ⟨i₁, i₂, fun e h1 h2 ↦ ?_⟩
  have key (g : X →₀ ℤ) (hH : neg g = neg h) (k : ℕ) (hk : e - g ∈ mon (R k)) :
      Multiset.Rel (R k) (pos g + neg e) (pos e + neg h) := by
    refine rel_of_mem (R_refl _) (R_trans _) hk _ _ ?_
    rw [map_add, map_add, ← hH]
    nth_rw 3 [← cnt_pos_sub_neg g]
    nth_rw 3 [← cnt_pos_sub_neg e]
    abel
  have h3 : Multiset.Rel (R j) (pos h + neg e) (pos e + neg h) := by
    refine combine (F₁ := R κ) (F₂ := R M) (Θ := R M) (fun _ _ ↦ R_mono hjκ) (pos (g i₁))
      (pos (g i₂)) (pos h) (neg e) _ (fun u hu v hv y hy E W hvy hc ↦ ?_) (key _ hH₁ κ h1)
      (key _ hH₂ M h2) hΘ
    by_cases hne : v = y
    · rw [← hne]
      exact hc.rel_right.mono fun _ _ _ _ ↦ R_mono hjM
    · refine hc.rel_mem (R_refl _) (fun _ _ ↦ R_mono hjκ) (fun _ _ ↦ R_mono hjM) ?_
      exact hM₀ M ((le_max_left _ _).trans hM) κ hκM u
        (Or.inr (Finsupp.mem_support_iff.2 (mem_pos.1 hu).ne')) y
        (Or.inl (Finsupp.mem_support_iff.2 (mem_pos.1 hy).ne')) v E W hne hvy hc
  have h4 := mem_of_rel h3
  rw [map_add, map_add] at h4
  have h5 : cnt (pos e) + cnt (neg h) - (cnt (pos h) + cnt (neg e)) = e - h := by
    nth_rw 3 [← cnt_pos_sub_neg e]
    nth_rw 3 [← cnt_pos_sub_neg h]
    abel
  rwa [h5] at h4

/-! ### The group is a `p`-space but not a Moore space -/

attribute [local instance] topX topG

private theorem isArhangelskiiPSpace : IsArhangelskiiPSpace (X →₀ ℤ) := by
  have h35 : T35Space (X →₀ ℤ) := t35
  have hind : IsInducing (stoneCechUnit : (X →₀ ℤ) → StoneCech (X →₀ ℤ)) := isInducing_stoneCechUnit
  have hO (g : X →₀ ℤ) (k : ℕ) : ∃ O : Set (StoneCech (X →₀ ℤ)), IsOpen O ∧
      stoneCechUnit ⁻¹' O = {y | y - g ∈ S.U (idx g k)} :=
    hind.isOpen_iff.1 (S.isOpen_translate g _)
  choose O hOo hO using hO
  have hmem (g y : X →₀ ℤ) (k : ℕ) : stoneCechUnit y ∈ O g k ↔ y - g ∈ mon (R (idx g k)) := by
    change y ∈ stoneCechUnit ⁻¹' O g k ↔ _
    rw [hO]
    rfl
  refine ⟨h35, fun k ↦ range fun g ↦ O g k, fun k ↦ ⟨?_, ?_⟩, fun h z hz ↦ ?_⟩
  · rintro _ ⟨g, rfl⟩
    exact hOo g k
  · rintro _ ⟨g, rfl⟩
    refine ⟨_, ⟨g, rfl⟩, (hmem g g k).2 ?_⟩
    rw [sub_self]
    exact zero_mem _
  · by_contra hne
    have hzh : z ≠ stoneCechUnit h := fun h' ↦ hne ⟨h, h'.symm⟩
    have hz' (k : ℕ) : ∃ g, stoneCechUnit h ∈ O g k ∧ z ∈ O g k := by
      obtain ⟨_, ⟨⟨g, rfl⟩, h1⟩, h2⟩ := mem_iInter.1 hz k
      exact ⟨g, h1, h2⟩
    choose g h1 h2 using hz'
    obtain ⟨A₁, B₁, hA, hB, hzA, hhB, hAB⟩ := t2_separation hzh
    obtain ⟨j, hj⟩ := S.mem_nhds_iff.1 ((hB.preimage continuous_stoneCechUnit).mem_nhds hhB)
    obtain ⟨i₁, i₂, hi⟩ := exists_two h g (fun k ↦ (hmem _ _ _).1 (h1 k)) j
    obtain ⟨_, ⟨⟨h3, h4⟩, h5⟩, e, rfl⟩ := denseRange_stoneCechUnit.inter_open_nonempty
      ((O (g i₁) i₁ ∩ O (g i₂) i₂) ∩ A₁) (((hOo _ _).inter (hOo _ _)).inter hA)
      ⟨z, ⟨h2 _, h2 _⟩, hzA⟩
    have h6 := hj _ (hi e ((hmem _ _ _).1 h3) ((hmem _ _ _).1 h4))
    rw [add_sub_cancel] at h6
    exact disjoint_left.1 hAB h5 h6

private theorem not_isMooreSpace : ¬ IsMooreSpace (X →₀ ℤ) := by
  rintro ⟨-, -, 𝒢, h𝒢, hst⟩
  let ι : X → X →₀ ℤ := fun x ↦ Finsupp.single x 1
  have hι : IsClosedEmbedding ι := closedEmbedding
  refine not_sigma (fun n ↦ {d | ∀ U ∈ 𝒢 n, ∀ a, ι (Sum.inr a) ∈ U → ι (Sum.inl d) ∉ U})
    (fun d ↦ ?_) fun a n ↦ ?_
  · have h1 : IsOpen {y | R 0 (Sum.inl d) y} := fun y hy ↦ ⟨0, fun z hz ↦ R_trans 0 _ y z hy hz⟩
    obtain ⟨O, hO, hO'⟩ := hι.isInducing.isOpen_iff.1 h1
    have h2 (y : X) : ι y ∈ O ↔ R 0 (Sum.inl d) y := by
      change y ∈ ι ⁻¹' O ↔ _
      rw [hO']
      rfl
    obtain ⟨n, hn⟩ := hst (ι (Sum.inl d)) O hO ((h2 _).2 (R_refl _ _))
    refine ⟨n, fun U hU a ha hd ↦ ?_⟩
    have := R_inl ((h2 _).1 (hn ⟨U, ⟨hU, hd⟩, ha⟩))
    simp at this
  · obtain ⟨U, hU, haU⟩ : ∃ U ∈ 𝒢 n, ι (Sum.inr a) ∈ U := by
      have := mem_univ (ι (Sum.inr a))
      rwa [← (h𝒢 n).2] at this
    have h1 := hι.continuous.continuousAt.preimage_mem_nhds
      (((h𝒢 n).1 U hU).mem_nhds haU)
    obtain ⟨k, hk⟩ := (mem_nhds_space R_refl R_trans _ _).1 h1
    exact ⟨k, fun i hi h ↦ h U hU a haU (hk _ (Or.inr ⟨a, i, hi, rfl, rfl⟩))⟩

/-- **TBE-OP-2355** is refuted: a first-countable paratopological group that is a `p`-space need not
be a Moore space. -/
theorem op2355 : ¬ At574FirstCountableParaPSpaceIsMoore := fun h ↦
  not_isMooreSpace (h (Multiplicative (X →₀ ℤ)) para firstCountable isArhangelskiiPSpace)

/-- **TBE-OP-2796** is refuted: a first-countable semitopological group that is a `p`-space need not
be a Moore space. -/
theorem op2796 : ¬ At574FirstCountableSemiPSpaceIsMoore := fun h ↦
  not_isMooreSpace (h (Multiplicative (X →₀ ℤ)) S.isSemitopologicalGroup firstCountable
    isArhangelskiiPSpace)

end TopologyByExample.OpenProblems.Resolved.TreeGroup
