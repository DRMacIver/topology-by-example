/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.NovakProducts
import Mathlib.SetTheory.Cardinal.Free
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Topology.Ultrafilter

/-!
# Countably compact homogeneous envelopes

We answer Comfort's Questions 1B.3, 1B.4(b) and 1B.6 in *Open Problems in
Topology* (1990), pp. 323–324. Every countably compact Tychonoff space Y is a
retract of a countably compact homogeneous Tychonoff space. Taking Y to be
Novák's space gives such a homogeneous space whose square fails pseudocompactness.

For context see W. W. Comfort and J. van Mill, *On the product of homogeneous
spaces*, Topology Appl. 21 (1985), 297–308. Their work on homogeneous envelopes
and products motivated this construction.

## The orbit

We label a free group G by a function f into Y and take the subspace of Y^G
consisting of the rows x ↦ f(gx). Left multiplication permutes the columns
and acts transitively on the rows. The initial generator for y has label y,
and its row agrees with the identity row away from the identity column.
Thus the assignment of these rows is a continuous section of evaluation.

## Adding limits

For every nonidentity δ we maintain the rule

    f(gδ) = f(δ)  or  f(g) = f(δ⁻¹).

Thus if one column is injective on a subsequence, every other column takes
only finitely many values there. Countable compactness of Y now supplies a
free ultrafilter along which all columns converge. We adjoin one generator
for each requested sequence of rows to realize such a limit row h.

To label a reduced word, read its last new letter and the old suffix x.
For a positive new letter use its chosen h(x). For a negative one use f(x).
This preserves the rule for old differences by taking limits. For new δ
either its last new letter survives in the product or the inverse of that
letter and its preceding prefix form a suffix of the multiplier. In both
cases the rule follows. New columns are constant across the old rows and
the new positive generator rows, so all requested limits hold there too.

We assign generators in advance at each countable ordinal. The largest
ordinal in a reduced word determines its stage. Every sequence of words
lies below a common countable ordinal and receives a limit row.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Filter Set Topology TopologicalSpace FreeGroup
namespace TopologyByExample.OpenProblems.Solutions.HomogeneousSquare

section Words

variable {A Y : Type} [DecidableEq A]

/-- In a product of two reduced words only the boundary cancels. -/
private theorem split_reduce (u v : List (A × Bool)) (hu : IsReduced u) (hv : IsReduced v) :
    ∃ a b c, u = a ++ invRev c ∧ v = c ++ b ∧ reduce (u ++ v) = a ++ b := by
  induction u with
  | nil => exact ⟨[], v, [], rfl, rfl, hv.reduce_eq⟩
  | cons x l ih =>
    obtain ⟨a, b, c, e, rfl, h⟩ := ih (hu.infix ⟨[x], [], by simp⟩)
    rw [List.cons_append, reduce.cons, h]
    cases a with
    | nil =>
      simp only [List.nil_append] at e ⊢
      subst l
      cases b with
      | nil => exact ⟨[x], [], c, rfl, rfl, rfl⟩
      | cons y b =>
        by_cases he : x.1 = y.1 ∧ x.2 = !y.2
        · refine ⟨[], b, c ++ [y], ?_, by simp, ite_eq_left he⟩
          rw [invRev_append, List.nil_append]
          exact congrArg (· :: invRev c) (Prod.ext he.1 he.2)
        · exact ⟨[x], y :: b, c, rfl, rfl, ite_eq_right he⟩
    | cons y a =>
      subst l
      have he : ¬(x.1 = y.1 ∧ x.2 = !y.2) := by
        intro hxy
        have h₂ := (isReduced_cons_cons.mp hu).1 hxy.1
        have heq := h₂.symm.trans hxy.2
        simp at heq
      exact ⟨x :: y :: a, b, c, rfl, rfl, ite_eq_right he⟩

private theorem split_mul (u v : FreeGroup A) :
    ∃ a b c, u.toWord = a ++ invRev c ∧ v.toWord = c ++ b ∧ (u * v).toWord = a ++ b := by
  rw [toWord_mul]
  exact split_reduce _ _ isReduced_toWord isReduced_toWord

section
omit [DecidableEq A]

variable (old : A → Prop)

/-- A word using only earlier generators. -/
private def Early (l : List (A × Bool)) := ∀ t ∈ l, old t.1

private theorem early_append {l r : List (A × Bool)} :
    Early old (l ++ r) ↔ Early old l ∧ Early old r := by
  simp only [Early, List.mem_append, or_imp, forall_and]

private theorem early_inv {l : List (A × Bool)} : Early old (invRev l) ↔ Early old l := by
  simp [Early, invRev, and_comm]

variable (f : FreeGroup A → Y) (H : A → FreeGroup A → Y)

open scoped Classical in
/-- Read the last new letter, interpreting the old suffix in the appropriate row. -/
private def read : List (A × Bool) → Y
  | [] => f 1
  | t :: l => if Early old l then
      if old t.1 then f (mk (t :: l))
      else if t.2 then H t.1 (mk l) else f (mk l)
    else read l

private theorem read_early {l : List (A × Bool)} (hl : Early old l) :
    read old f H l = f (mk l) := by
  cases l with
  | nil => rfl
  | cons t l =>
    have ht := hl t (by simp)
    have h : Early old l := fun z hz ↦ hl z (List.mem_cons_of_mem _ hz)
    simp only [read, ite_eq_left ht, ite_eq_left h]

private theorem read_suffix (a : List (A × Bool)) {b : List (A × Bool)} (hb : ¬Early old b) :
    read old f H (a ++ b) = read old f H b := by
  induction a with
  | nil => rfl
  | cons t a ih =>
    rw [List.cons_append, read, ite_eq_right (fun h ↦ hb ((early_append old).mp h).2)]
    exact ih

variable {old f H}

end
variable {old : A → Prop} {f : FreeGroup A → Y} {H : A → FreeGroup A → Y}
private theorem early_mk {l : List (A × Bool)} (hl : Early old l) :
    Early old (mk l).toWord :=
  fun t ht ↦ hl t (FreeGroup.reduce.red.sublist.subset ht)

private theorem early_mul {a b : FreeGroup A} (ha : Early old a.toWord)
    (hb : Early old b.toWord) : Early old (a * b).toWord :=
  fun t ht ↦ ((early_append old).mpr ⟨ha, hb⟩) t (toWord_mul_sublist a b |>.subset ht)

private theorem early_inv_word {a : FreeGroup A} (ha : Early old a.toWord) :
    Early old a⁻¹.toWord := by rwa [toWord_inv, early_inv]

private def extend (old : A → Prop) (f : FreeGroup A → Y) (H : A → FreeGroup A → Y)
    (g : FreeGroup A) : Y := read old f H g.toWord

private theorem extend_early {g : FreeGroup A} (hg : Early old g.toWord) :
    extend old f H g = f g := by
  rw [extend, read_early _ _ _ hg, mk_toWord]

/-- For a new difference either its last new letter survives, or the multiplier
ends in exactly the inverse suffix responsible for the cancellation. -/
private theorem extend_new {δ : FreeGroup A} (hδ : ¬Early old δ.toWord) (g : FreeGroup A) :
    extend old f H (g * δ) = extend old f H δ ∨ extend old f H g = extend old f H δ⁻¹ := by
  obtain ⟨a, b, c, hg, hd, hp⟩ := split_mul g δ
  unfold extend
  by_cases hb : Early old b
  · have hc : ¬Early old (invRev c) := by
      rw [hd, early_append] at hδ
      rw [early_inv]
      exact fun h ↦ hδ ⟨h, hb⟩
    right
    rw [hg, toWord_inv, hd, invRev_append, read_suffix _ _ _ _ hc, read_suffix _ _ _ _ hc]
  · left
    rw [hp, hd, read_suffix _ _ _ _ hb, read_suffix _ _ _ _ hb]

private theorem extend_left {g z : FreeGroup A} (hg : Early old g.toWord)
    (hz : ¬Early old z.toWord) : extend old f H (g * z) = extend old f H z := by
  obtain ⟨a, b, c, hg', hd, hp⟩ := split_mul g z
  rw [hg', early_append, early_inv] at hg
  have hb : ¬ Early old b := by
    rw [hd, early_append] at hz
    exact fun h ↦ hz ⟨hg.2, h⟩
  rw [extend, extend, hp, hd, read_suffix _ _ _ _ hb, read_suffix _ _ _ _ hb]

private theorem extend_gen_new {z : FreeGroup A} (hz : ¬Early old z.toWord)
    (s : A) : extend old f H (of s * z) = extend old f H z := by
  rw [extend, extend, of, toWord_mk_mul_eq]
  cases hl : z.toWord with
  | nil => exact (hz (hl ▸ by simp [Early])).elim
  | cons t l =>
    rw [hl] at hz
    by_cases he : t = (s, false)
    · subst t
      have hs : Early old l → ¬old s := fun h ho ↦ hz (by simpa [Early, ho] using h)
      simp only [List.head?_cons, Bool.not_true, ite_true, List.tail_cons]
      by_cases h : Early old l
      · rw [read_early _ _ _ h, read, ite_eq_left h, ite_eq_right (hs h)]
        rfl
      · rw [read, ite_eq_right h]
    · simp only [List.head?_cons, Bool.not_true, Option.some.injEq, ite_eq_right he]
      rw [read, ite_eq_right hz]

private theorem extend_gen_old {s : A} (hs : ¬old s) {z : FreeGroup A} (hz : Early old z.toWord) :
    extend old f H (of s * z) = H s z := by
  have hne : z.toWord.head? ≠ some (s, false) :=
    fun h ↦ hs (hz _ (List.mem_of_mem_head? h))
  rw [extend, of, toWord_mk_mul_eq, Bool.not_true, ite_eq_right hne, read, ite_eq_left hz,
    ite_eq_right hs, mk_toWord]
  rfl

omit [DecidableEq A] in
private theorem split_last {a : List (A × Bool)} (ha : ¬Early old a) :
    ∃ u t v, a = u ++ t :: v ∧ ¬old t.1 ∧ Early old v := by
  induction a with
  | nil => exact (ha (by simp [Early])).elim
  | cons x l ih =>
    by_cases h : Early old l
    · exact ⟨[], x, l, rfl, fun ho ↦ ha (by simpa [Early, ho] using h), h⟩
    obtain ⟨u, t, v, heq, ht, hv⟩ := ih h
    exact ⟨x :: u, t, v, by rw [heq, List.cons_append], ht, hv⟩

omit [DecidableEq A] in
private theorem read_last (u : List (A × Bool)) {t : A × Bool} (ht : ¬old t.1)
    {v : List (A × Bool)} (hv : Early old v) :
    read old f H (u ++ t :: v) = (if t.2 then H t.1 else f) (mk v) := by
  have h : ¬Early old (t :: v) := fun h' ↦ ht (h' t (by simp))
  rw [read_suffix _ _ _ _ h, read, ite_eq_left hv, ite_eq_right ht]
  split <;> rfl

/-- For an old difference and a new multiplier, both values come from one
of the chosen rows, at two old arguments differing by the same element. -/
private theorem extend_right {δ g : FreeGroup A} (hδ : Early old δ.toWord)
    (hg : ¬Early old g.toWord) :
    ∃ t : A × Bool, ¬old t.1 ∧ ∃ x : FreeGroup A, Early old x.toWord ∧
      extend old f H g = (if t.2 then H t.1 else f) x ∧
      extend old f H (g * δ) = (if t.2 then H t.1 else f) (x * δ) := by
  obtain ⟨a, b, c, h₁, h₂, h₃⟩ := split_mul g δ
  rw [h₂, early_append] at hδ
  have hc := (early_inv old).mpr hδ.1
  rw [h₁, early_append] at hg
  obtain ⟨u, t, v, rfl, ht, hv⟩ := split_last (fun h ↦ hg ⟨h, hc⟩)
  have hv' := (early_append old).mpr ⟨hv, hc⟩
  refine ⟨t, ht, mk (v ++ invRev c), early_mk hv', ?_, ?_⟩
  · rw [extend, h₁, List.append_assoc, List.cons_append, read_last _ ht hv']
  · have he : mk (v ++ invRev c) * δ = mk (v ++ b) := by
      have hd : δ = mk (c ++ b) := by rw [← h₂, mk_toWord]
      rw [hd, ← mul_mk, ← mul_mk, ← mul_mk, ← inv_mk, mul_assoc, inv_mul_cancel_left]
    rw [extend, h₃, List.append_assoc, List.cons_append, he,
      read_last _ ht ((early_append old).mpr ⟨hv, hδ.2⟩)]

end Words

private theorem finite_limit {Y : Type} [TopologicalSpace Y] (p : Ultrafilter ℕ)
    (a : ℕ → Y) {E : Set Y} (hE : E.Finite) (ha : ∀ᶠ n in p, a n ∈ E) :
    ∃ y, Tendsto a p (𝓝 y) := by
  obtain ⟨y, _, hy⟩ := hE.isCompact.ultrafilter_le_nhds' (p.map a) ha
  exact ⟨y, hy⟩

/-- If two distinct columns cannot simultaneously avoid a fixed finite set, there
is a free ultrafilter along which all the columns have limits. -/
private theorem row_limits {Y G : Type} [TopologicalSpace Y] [CountablyCompactSpace Y] [Group G]
    (f : G → Y) (v : ℕ → G)
    (hv : ∀ x y : G, x ≠ y → ∃ E : Set Y, E.Finite ∧
      ∀ n : ℕ, f (v n * x) ∈ E ∨ f (v n * y) ∈ E) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧
      ∀ x, ∃ y, Tendsto (fun n ↦ f (v n * x)) p (𝓝 y) := by
  classical
  let a : G → ℕ → Y := fun x n ↦ f (v n * x)
  by_cases h : ∀ x, (range (a x)).Finite
  · obtain ⟨p, hp⟩ := exists_ultrafilter_iff.mpr (inferInstance : (atTop : Filter ℕ).NeBot)
    exact ⟨p, hp, fun x ↦ finite_limit p (a x) (h x)
      (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  push Not at h
  obtain ⟨x, hx⟩ := h
  let e := Set.Infinite.natEmbedding (range (a x)) hx
  choose u hu using fun n : ℕ ↦ (e n).property
  have hi : Function.Injective (a x ∘ u) := by
    intro n m he
    apply e.injective
    exact Subtype.ext ((hu n).symm.trans (he.trans (hu m)))
  have hu' : Function.Injective u := fun _ _ he ↦ hi (congrArg (a x) he)
  obtain ⟨b, _, hb⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (a x ∘ u) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨p, hp, hpb⟩ := mapClusterPt_iff_ultrafilter.mp hb
  have htop : Tendsto u atTop atTop := by
    simpa only [Nat.cofinite_eq_atTop] using hu'.tendsto_cofinite
  refine ⟨p.map u, (htop.mono_left hp), fun z ↦ ?_⟩
  by_cases hz : x = z
  · subst z
    exact ⟨b, tendsto_map'_iff.mpr hpb⟩
  obtain ⟨E, hE, he⟩ := hv x z hz
  apply finite_limit (p.map u) (a z) hE
  have hn : ∀ᶠ n in (p : Filter ℕ), (a x ∘ u) n ∉ E := by
    have ht : Tendsto (a x ∘ u) atTop cofinite := by
      simpa only [Nat.cofinite_eq_atTop] using hi.tendsto_cofinite
    exact (ht.mono_left hp).eventually hE.compl_mem_cofinite
  exact hn.mono fun n hn' ↦ (he (u n)).resolve_left hn'

section Limits
variable {A Y : Type} [DecidableEq A] [TopologicalSpace Y] [T2Space Y]
  [CountablyCompactSpace Y]

private def Strip (old : A → Prop) (f h : FreeGroup A → Y) : Prop :=
  ∀ δ : FreeGroup A, δ ≠ 1 → Early old δ.toWord →
    ∀ g : FreeGroup A, Early old g.toWord → h (g * δ) = f δ ∨ h g = f δ⁻¹

omit [TopologicalSpace Y] [T2Space Y] [CountablyCompactSpace Y] in
private theorem strip_extend {old : A → Prop} {f : FreeGroup A → Y}
    {H : A → FreeGroup A → Y} (hf : Strip old f f) (hH : ∀ s, Strip old f (H s))
    (δ : FreeGroup A) (hδ : δ ≠ 1) (g : FreeGroup A) :
    extend old f H (g * δ) = extend old f H δ ∨
    extend old f H g = extend old f H δ⁻¹ := by
  by_cases hd : Early old δ.toWord
  · rw [extend_early hd, extend_early (early_inv_word hd)]
    by_cases hg : Early old g.toWord
    · rw [extend_early hg, extend_early (early_mul hg hd)]
      exact hf δ hδ hd g hg
    obtain ⟨t, -, x, hx, h₁, h₂⟩ := extend_right (f := f) (H := H) hd hg
    rw [h₁, h₂]
    split
    · exact hH _ δ hδ hd x hx
    · exact hf δ hδ hd x hx
  exact extend_new hd g

private def Realizes (old : A → Prop) (f : FreeGroup A → Y) (v : ℕ → FreeGroup A)
    (h : FreeGroup A → Y) : Prop :=
  (∀ n, Early old (v n).toWord) →
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧
      ∀ x : FreeGroup A, Early old x.toWord → Tendsto (fun n ↦ f (v n * x)) p (𝓝 (h x))

private theorem select_row {old : A → Prop} {f : FreeGroup A → Y} (v : ℕ → FreeGroup A)
    (hf : Strip old f f) :
    ∃ h : FreeGroup A → Y, Strip old f h ∧ Realizes old f v h := by
  classical
  by_cases hv : ∀ n, Early old (v n).toWord
  swap
  · exact ⟨f, hf, fun h ↦ (hv h).elim⟩
  let F (x : FreeGroup A) := if Early old x.toWord then f x else f 1
  have he (n : ℕ) (x : FreeGroup A) (hx : Early old x.toWord) :
      F (v n * x) = f (v n * x) := ite_eq_left (early_mul (hv n) hx)
  have hn (n : ℕ) (x : FreeGroup A) (hx : ¬Early old x.toWord) : F (v n * x) = f 1 := by
    apply ite_eq_right
    intro h
    apply hx
    simpa only [inv_mul_cancel_left] using early_mul (early_inv_word (hv n)) h
  obtain ⟨p, hp, hlim⟩ := row_limits F v (by
    intro x y hxy
    by_cases hx : Early old x.toWord
    swap
    · exact ⟨{f 1}, finite_singleton _, fun n ↦ Or.inl (hn n x hx)⟩
    by_cases hy : Early old y.toWord
    swap
    · exact ⟨{f 1}, finite_singleton _, fun n ↦ Or.inr (hn n y hy)⟩
    let δ := x⁻¹ * y
    refine ⟨{f δ, f δ⁻¹}, (finite_singleton _).insert _, fun n ↦ ?_⟩
    rw [he n x hx, he n y hy]
    have h : δ ≠ 1 := mt inv_mul_eq_one.mp hxy
    have h' := hf δ h (early_mul (early_inv_word hx) hy) _ (early_mul (hv n) hx)
    rw [mul_assoc, show x * δ = y from mul_inv_cancel_left _ _] at h'
    exact h'.symm.imp (fun h ↦ mem_insert_of_mem _ h) (fun h ↦ Or.inl h))
  choose H hH using hlim
  have ht (x : FreeGroup A) (hx : Early old x.toWord) :
      Tendsto (fun n ↦ f (v n * x)) p (𝓝 (H x)) := by
    simpa only [he _ x hx] using hH x
  refine ⟨H, ?_, fun _ ↦ ⟨p, hp, ht⟩⟩
  intro δ hδ hd g hg
  have hp' := (ht (g * δ) (early_mul hg hd)).prodMk_nhds (ht g hg)
  have hc : IsClosed {z : Y × Y | z.1 = f δ ∨ z.2 = f δ⁻¹} :=
    (isClosed_eq continuous_fst continuous_const).union
      (isClosed_eq continuous_snd continuous_const)
  apply hc.mem_of_tendsto hp'
  exact Eventually.of_forall fun n ↦ by
    simpa only [mul_assoc, mem_ofPred_eq] using hf δ hδ hd _ (early_mul (hv n) hg)

end Limits

open Cardinal in
/-- A common index type for the initial labels and all requests for sequence limits.
Taking sequences once suffices, since a sequence of sequences can be flattened. -/
private theorem exists_codes (Y : Type) [Nonempty Y] :
    ∃ (K : Type) (_ : Nonempty K) (base : K → Y)
      (code : K → ℕ → FreeGroup (OmegaOne × K)),
      Function.Surjective base ∧ Function.Surjective code := by
  classical
  let K := ℕ → OmegaOne × Y
  have ho : #OmegaOne ≤ #K :=
    mk_le_of_injective (f := fun x _ ↦ (x, Classical.arbitrary Y))
      (fun _ _ h ↦ congrArg Prod.fst (congrFun h 0))
  have hi : ℵ₀ ≤ #K := (aleph0_le_mk OmegaOne).trans ho
  have hpow : #K ^ ℵ₀ = #K := by
    unfold K
    rw [mk_arrow, lift_id, lift_id, mk_nat, ← power_mul,
      mul_eq_left le_rfl le_rfl aleph0_ne_zero]
  have he : #(ℕ → FreeGroup (OmegaOne × K)) = #K := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_freeGroup, mk_prod, lift_id, lift_id,
      mul_eq_right hi ho (mk_ne_zero _), max_eq_left hi, hpow]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  exact ⟨K, inferInstance, fun k ↦ (k 0).2, e, fun y ↦ ⟨fun _ ↦ (⊥, y), rfl⟩, e.surjective⟩

section Construction

variable {K Y : Type} [DecidableEq K]
private abbrev Word (K : Type) := FreeGroup (OmegaOne × K)

private def rank (x : Word K) : OmegaOne :=
  x.toWord.toFinset.sup fun t ↦ t.1.1

private def prior (α : OmegaOne) (t : OmegaOne × K) : Prop := t.1 < α

private theorem early_iff {x : Word K} {α : OmegaOne} (hα : ⊥ < α) :
    Early (prior α) x.toWord ↔ rank x < α := by
  simp only [rank, Finset.sup_lt_iff hα, List.mem_toFinset, Early, prior]

private theorem early_bot {x : Word K} :
    Early (prior ⊥) x.toWord ↔ x = 1 := by
  rw [← toWord_eq_nil_iff]
  simp [Early, prior, List.eq_nil_iff_forall_not_mem]

private theorem not_early_rank {x : Word K} (hx : x ≠ 1) :
    ¬Early (prior (rank x)) x.toWord := by
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ rank x) with h | h
  · rwa [← h, early_bot]
  · rw [early_iff h]
    exact lt_irrefl _

private theorem rank_one : rank (1 : Word K) = ⊥ := by simp [rank]

private theorem rank_of (s : OmegaOne × K) : rank (of s) = s.1 := by
  simp [rank, of]

private theorem rank_mul (x y : Word K) : rank (x * y) ≤ max (rank x) (rank y) := by
  rw [rank]
  refine Finset.sup_le fun t ht ↦ ?_
  rcases List.mem_append.mp ((toWord_mul_sublist x y).subset (List.mem_toFinset.mp ht))
    with hx | hy
  · exact le_max_of_le_left (Finset.le_sup (f := fun t ↦ t.1.1) (List.mem_toFinset.mpr hx))
  · exact le_max_of_le_right (Finset.le_sup (f := fun t ↦ t.1.1) (List.mem_toFinset.mpr hy))

private theorem rank_inv (x : Word K) : rank x⁻¹ ≤ rank x := by
  rw [rank, toWord_inv]
  refine Finset.sup_le fun t ht ↦ ?_
  have h := List.mem_toFinset.mp ht
  simp only [invRev, List.mem_map, List.mem_reverse] at h
  obtain ⟨u, hu, rfl⟩ := h
  exact Finset.le_sup (f := fun t ↦ t.1.1) (List.mem_toFinset.mpr hu)

variable [TopologicalSpace Y] [T2Space Y] [CountablyCompactSpace Y]
  (d : Y) (base : K → Y) (codes : K → ℕ → FreeGroup (OmegaOne × K))

open scoped Classical in
/-- At stage zero the new rows are the labels. At all later stages they
realize sequence limits chosen in the old columns. -/
private def entries (requests : K → ℕ → Word K) (α : OmegaOne) (f : Word K → Y)
    (s : OmegaOne × K) : Word K → Y :=
  if α = ⊥ then fun _ ↦ base s.2
  else if hf : Strip (prior α) f f then (select_row (requests s.2) hf).choose
  else f

private theorem entries_strip (α : OmegaOne) {f : Word K → Y}
    (hf : Strip (prior α) f f) (s : OmegaOne × K) :
    Strip (prior α) f (entries base codes α f s) := by
  by_cases ha : α = ⊥
  · subst α
    exact fun _ hδ hd ↦ (hδ (early_bot.mp hd)).elim
  rw [entries, ite_eq_right ha, dite_eq_left hf]
  exact (select_row (codes s.2) hf).choose_spec.1

private def stage : OmegaOne → Word K → Y :=
  wellFounded_lt.fix fun α rec ↦
    let f := fun x : Word K ↦ if h : rank x < α then rec (rank x) h x else d
    extend (prior α) f (entries base codes α f)

private def label (x : Word K) := stage d base codes (rank x) x

private def previous (α : OmegaOne) (x : Word K) : Y :=
  if rank x < α then label d base codes x else d

private theorem stage_eq (α : OmegaOne) :
    stage d base codes α = extend (prior α) (previous d base codes α)
      (entries base codes α (previous d base codes α)) := by
  rw [stage, WellFounded.fix_eq]
  simp only [dite_eq_ite]
  rfl

private theorem stage_stable {x : Word K} {α : OmegaOne} (hx : rank x ≤ α) :
    stage d base codes α x = label d base codes x := by
  rcases hx.eq_or_lt with h | h
  · rw [label, h]
  rw [stage_eq, extend_early ((early_iff (bot_le.trans_lt h)).mpr h),
    previous, ite_eq_left h]

private theorem previous_stable {x : Word K} {β α : OmegaOne}
    (hβα : β < α) (hx : rank x ≤ β) :
    previous d base codes α x = stage d base codes β x := by
  rw [previous, ite_eq_left (hx.trans_lt hβα), stage_stable d base codes hx]

private theorem previous_strip (α : OmegaOne) :
    Strip (prior α) (previous d base codes α) (previous d base codes α) := by
  induction α using (wellFounded_lt (α := OmegaOne)).induction with
  | h α ih =>
    intro δ hδ hd g hg
    have hα : ⊥ < α := bot_lt_iff_ne_bot.mpr fun h ↦
      hδ (early_bot.mp (h ▸ hd))
    let β := max (rank g) (rank δ)
    have hb : β < α := max_lt ((early_iff hα).mp hg) ((early_iff hα).mp hd)
    have hg' : rank g ≤ β := le_max_left _ _
    have hd' : rank δ ≤ β := le_max_right _ _
    rw [previous_stable d base codes hb (rank_mul g δ), previous_stable d base codes hb hd',
      previous_stable d base codes hb hg', previous_stable d base codes hb ((rank_inv δ).trans hd'),
      stage_eq]
    exact strip_extend (ih β hb) (entries_strip base codes β (ih β hb)) δ hδ g

private theorem label_old_new {g z : Word K} (h : rank g < rank z) :
    label d base codes (g * z) = label d base codes z := by
  have hz : z ≠ 1 := fun he ↦ by
    rw [he, rank_one] at h
    exact not_lt_of_ge bot_le h
  rw [← stage_stable d base codes ((rank_mul g z).trans (max_le h.le le_rfl)),
    label, stage_eq]
  exact extend_left ((early_iff (bot_le.trans_lt h)).mpr h) (not_early_rank hz)

private theorem label_gen_new (s : OmegaOne × K) {z : Word K} (hz : z ≠ 1)
    (h : s.1 ≤ rank z) : label d base codes (of s * z) = label d base codes z := by
  have hs : rank (of s) ≤ rank z := by rwa [rank_of]
  rw [← stage_stable d base codes ((rank_mul (of s) z).trans (max_le hs le_rfl)),
    label, stage_eq]
  exact extend_gen_new (not_early_rank hz) s

private theorem label_base (k : K) : label d base codes (of (⊥, k)) = base k := by
  rw [label, rank_of, stage_eq]
  conv_lhs => arg 4; rw [← mul_one (of (⊥, k))]
  rw [extend_gen_old (old := prior ⊥) (not_lt.mpr le_rfl) (early_bot.mpr rfl)]
  simp only [entries, ite_true]

private theorem realizes_sequence (α : OmegaOne) (hα : ⊥ < α)
    (k : K) (hv : ∀ n, rank (codes k n) < α) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧ ∀ x : Word K,
      Tendsto (fun n ↦ label d base codes (codes k n * x)) p
        (𝓝 (label d base codes (of (α, k) * x))) := by
  let f := previous d base codes α
  have hf := previous_strip d base codes α
  have hr : Realizes (prior α) f (codes k) (entries base codes α f (α, k)) := by
    rw [entries, ite_eq_right hα.ne', dite_eq_left hf]
    exact (select_row (codes k) hf).choose_spec.2
  obtain ⟨p, hp, hx⟩ := hr (fun n ↦ (early_iff hα).mpr (hv n))
  refine ⟨p, hp, fun x ↦ ?_⟩
  rcases lt_or_ge (rank x) α with h | h
  · have hl : rank (of (α, k) * x) ≤ α :=
      (rank_mul _ _).trans (max_le (rank_of _).le h.le)
    rw [← stage_stable d base codes hl, stage_eq,
      extend_gen_old (old := prior α) (not_lt.mpr le_rfl) ((early_iff hα).mpr h)]
    apply (hx x ((early_iff hα).mpr h)).congr'
    exact Eventually.of_forall fun n ↦ ite_eq_left ((rank_mul (codes k n) x).trans_lt
      (max_lt (hv n) h))
  · have hne : x ≠ 1 := fun he ↦ by
      rw [he, rank_one] at h
      exact hα.not_ge h
    rw [label_gen_new d base codes _ hne h]
    exact tendsto_const_nhds.congr' (Eventually.of_forall fun n ↦
      (label_old_new d base codes ((hv n).trans_le h)).symm)

end Construction

private theorem exists_labelling (Y : Type) [TopologicalSpace Y] [T2Space Y]
    [CountablyCompactSpace Y] [Nonempty Y] :
    ∃ (G : Type) (_ : Group G) (f : G → Y) (s : Y → G), (∀ y, f (s y) = y) ∧
      (∀ y (x : G), x ≠ 1 → f (s y * x) = f x) ∧
      ∀ v : ℕ → G, ∃ (p : Ultrafilter ℕ) (g : G), (p : Filter ℕ) ≤ atTop ∧
        ∀ x, Tendsto (fun n ↦ f (v n * x)) p (𝓝 (f (g * x))) := by
  classical
  obtain ⟨K, _, base, codes, hb, hc⟩ := exists_codes Y
  let d := Classical.arbitrary Y
  choose i hi using hb
  refine ⟨Word K, inferInstance, label d base codes, fun y ↦ of (⊥, i y),
    fun y ↦ (label_base d base codes _).trans (hi y),
    fun y x hx ↦ label_gen_new d base codes _ hx bot_le, ?_⟩
  intro v
  obtain ⟨k, rfl⟩ := hc v
  obtain ⟨α, hα, hv⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ (fun n ↦ rank (codes k n))
  obtain ⟨p, hp, ht⟩ := realizes_sequence d base codes α hα k hv
  exact ⟨p, of (α, k), hp, ht⟩

section Orbit

variable {G Y : Type} [Group G] [TopologicalSpace Y]

private def row (f : G → Y) (g x : G) : Y := f (g * x)

/-- Left multiplication permutes the columns and hence translates the rows. -/
private def shift (f : G → Y) (k : G) (z : range (row f)) : range (row f) :=
  ⟨fun x ↦ z.val (k * x), by
    obtain ⟨g, hg⟩ := z.property
    exact ⟨g * k, by rw [← hg]; funext x; simp [row, mul_assoc]⟩⟩

private theorem continuous_shift (f : G → Y) (k : G) : Continuous (shift f k) := by
  refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
  exact (continuous_apply (k * x)).comp continuous_subtypeVal

private theorem homogeneous (f : G → Y) : IsHomogeneousSpace (range (row f)) := by
  rintro ⟨_, g, rfl⟩ ⟨_, h, rfl⟩
  let k := g⁻¹ * h
  let e : range (row f) ≃ₜ range (row f) :=
    { toFun := shift f k
      invFun := shift f k⁻¹
      left_inv := fun z ↦ Subtype.ext (funext fun x ↦ by simp [shift])
      right_inv := fun z ↦ Subtype.ext (funext fun x ↦ by simp [shift])
      continuous_toFun := continuous_shift f k
      continuous_invFun := continuous_shift f k⁻¹ }
  refine ⟨e, Subtype.ext (funext fun x ↦ ?_)⟩
  change f (g * (k * x)) = f (h * x)
  simp [← mul_assoc, k]

private theorem compact_rows (f : G → Y) (hv : ∀ v : ℕ → G,
    ∃ (p : Ultrafilter ℕ) (g : G), (p : Filter ℕ) ≤ atTop ∧
      ∀ x, Tendsto (fun n ↦ f (v n * x)) p (𝓝 (f (g * x)))) :
    CountablyCompactSpace (range (row f)) := by
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun z _ ↦ ?_)
  choose v h using fun n ↦ (z n).property
  obtain ⟨p, g, hp, hg⟩ := hv v
  refine ⟨⟨row f g, g, rfl⟩, mem_univ _, mapClusterPt_iff_ultrafilter.mpr
    ⟨p, hp, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩⟩
  exact (hg x).congr (fun n ↦ congrFun (h n) x)

end Orbit

open TopologicalGroups Opit1GeneralContinuaAlgCp

/-- TBE-OP-3985. A countably compact Tychonoff space is a retract of such a
space that is homogeneous. The section varies only at the identity column. -/
public theorem op3985 : ComfortCountablyCompactRetractOfHomogeneous := by
  intro Y _ _ _
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨Y, inferInstance, inferInstance, fun y ↦ isEmptyElim y, inferInstance,
      id, id, continuous_id, continuous_id, fun _ ↦ rfl⟩
  obtain ⟨G, _, f, s, hs, hc, hv⟩ := exists_labelling Y
  let i : Y → range (row f) := fun y ↦ ⟨row f (s y), s y, rfl⟩
  refine ⟨range (row f), inferInstance, inferInstance, homogeneous f, compact_rows f hv,
    i, fun z ↦ z.val 1, ?_, (continuous_apply 1).comp continuous_subtypeVal,
    fun y ↦ by simp [i, row, hs]⟩
  refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
  change Continuous (fun y ↦ f (s y * x))
  by_cases hx : x = 1
  · simp only [hx, mul_one, hs]
    exact continuous_id
  · simp only [fun y ↦ hc y x hx]
    exact continuous_const

/-- TBE-OP-0781. Evaluation maps the square continuously onto Novák's square. -/
public theorem op0781 : ComfortCountablyCompactHomogeneousNonPseudocompactSquareZfc := by
  obtain ⟨X, _, hT, hH, hC, i, r, _, hr, hi⟩ :=
    op3985 NovakSpace.Carrier inferInstance inferInstance
  refine ⟨X, inferInstance, hT, hH, hC, fun h ↦ NovakSpace.not_pseudocompactSpace_square ?_⟩
  have hs : Function.Surjective r := fun y ↦ ⟨i y, hi y⟩
  exact PseudocompactSpace.of_surjective (hr.prodMap hr) (hs.prodMap hs)

/-- TBE-OP-0897. The countably compact example is itself pseudocompact. -/
public theorem op0897 : ComfortPseudocompactHomogeneousNonPseudocompactSquare := by
  obtain ⟨X, _, hT, hH, hC, hn⟩ := op0781
  exact ⟨X, inferInstance, hT, hH, inferInstance, hn⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneousSquare
