/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Data.Set.Card
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.Topology.Order.T5

/-!
# The square of a linearly ordered `LΣ(3)`-space

Replace each point `a` of a set `A` of `ℵ₁` reals by three consecutive points. The line `X` obtained
in this way is an `LΣ(≤ 3)`-space and not an `LΣ(≤ 2)`-space. Its square is an `LΣ(≤ 7)`-space: the
pairs of two middle points are covered by countably many graphs of functions `A → A`, and at a
point of such a graph the middle point of the first fibre is needed only once.

This answers a question of O. Okunev (Problem 2 of *LΣ(κ)-spaces* in *Open Problems in Topology
II*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TripledLine

open Opit2Ch01To17

/-! ### Partial covers by finite-valued maps -/

/-- The set `S` is covered by an upper semicontinuous map whose values have at most `n` points. -/
private def Cov {Y : Type} [TopologicalSpace Y] (S : Set Y) (n : ℕ) : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M), SecondCountableTopology M ∧
    ∃ Φ : M → Set Y, (S ⊆ ⋃ m, Φ m) ∧ (∀ m, (Φ m).Finite ∧ (Φ m).ncard ≤ n) ∧
      ∀ m U, IsOpen U → Φ m ⊆ U → ∀ᶠ m' in 𝓝 m, Φ m' ⊆ U

section Cov

variable {Y : Type} [TopologicalSpace Y] {n : ℕ}

private theorem Cov.isLSigmaLeFin (h : Cov (univ : Set Y) n) : IsLSigmaLeFin Y n := by
  obtain ⟨M, _, hM, Φ, hc, hf, hu⟩ := h
  exact ⟨M, _, hM, Φ, univ_subset_iff.mp hc, fun m ↦ ⟨(hf m).1.isCompact, hf m⟩,
    fun U hU ↦ isOpen_iff_mem_nhds.mpr fun m hm ↦ hu m U hU hm⟩

private theorem Cov.iUnion {ι : Type} [Countable ι] {S : ι → Set Y} (h : ∀ i, Cov (S i) n) :
    Cov (⋃ i, S i) n := by
  choose M τ hM Φ hc hf hu using h
  refine ⟨Σ i, M i, inferInstance, inferInstance, fun m ↦ Φ m.1 m.2, ?_, fun m ↦ hf m.1 m.2, ?_⟩
  · refine iUnion_subset fun i y hy ↦ ?_
    obtain ⟨m, hm⟩ := mem_iUnion.mp (hc i hy)
    exact mem_iUnion.mpr ⟨⟨i, m⟩, hm⟩
  · rintro ⟨i, m⟩ U hU hm
    rw [Sigma.nhds_mk]
    exact (hu i m U hU hm).filter_mono le_rfl

private theorem Cov.swap {Z : Type} [TopologicalSpace Z] {S : Set (Y × Z)} (h : Cov S n) :
    Cov (Prod.swap ⁻¹' S) n := by
  obtain ⟨M, _, hM, Φ, hc, hf, hu⟩ := h
  refine ⟨M, _, hM, fun m ↦ Prod.swap ⁻¹' Φ m, ?_, fun m ↦ ⟨?_, ?_⟩, fun m U hU hm ↦ ?_⟩
  · rw [← preimage_iUnion]
    exact preimage_mono hc
  · exact (hf m).1.preimage Prod.swap_injective.injOn
  · rw [← image_swap_eq_preimage_swap, ncard_image_of_injective _ Prod.swap_injective]
    exact (hf m).2
  · refine (hu m (Prod.swap ⁻¹' U) (hU.preimage continuous_swap) ?_).mono fun m' hm' z hz ↦ ?_
    · exact fun z hz ↦ hm (show z.swap.swap ∈ Φ m by simpa using hz)
    · simpa using hm' hz

end Cov

/-! ### The space -/

variable (A : Set ℝ)

/-- The real line with the points of `A` replaced by three points. -/
private abbrev X : Type := {p : ℝ ×ₗ Fin 3 // (ofLex p).2 = 1 ∨ (ofLex p).1 ∈ A}

private instance : TopologicalSpace (X A) := Preorder.topology (X A)

private instance : OrderTopology (X A) := ⟨rfl⟩

variable {A}

/-- The first coordinate. -/
private def pr (x : X A) : ℝ := (ofLex x.val).1

/-- The position in the fibre. -/
private def pos (x : X A) : Fin 3 := (ofLex x.val).2

/-- The point with given coordinates. -/
private def pt (t : ℝ) (i : Fin 3) (h : i = 1 ∨ t ∈ A) : X A := ⟨toLex (t, i), h⟩

@[simp] private theorem pr_pt (t : ℝ) (i : Fin 3) (h : i = 1 ∨ t ∈ A) : pr (pt t i h) = t := rfl

@[simp] private theorem pos_pt (t : ℝ) (i : Fin 3) (h : i = 1 ∨ t ∈ A) : pos (pt t i h) = i := rfl

private theorem lt_iff {x y : X A} : x < y ↔ pr x < pr y ∨ pr x = pr y ∧ pos x < pos y :=
  Prod.Lex.lt_iff

private theorem ext {x y : X A} (h : pr x = pr y) (h' : pos x = pos y) : x = y :=
  Subtype.ext (ofLex.injective (Prod.ext h h'))

private theorem pos_eq_one {x : X A} (h : pr x ∉ A) : pos x = 1 := x.property.resolve_right h

private theorem near_left {x : X A} (hx : ∀ y : X A, pr y = pr x → pos x ≤ pos y) {U : Set (X A)}
    (hU : U ∈ 𝓝 x) : ∃ q < pr x, ∀ y : X A, q < pr y → pr y < pr x → y ∈ U := by
  have h0 : pt (A := A) (pr x - 1) 1 (.inl rfl) < x := lt_iff.mpr (.inl (by simp))
  obtain ⟨l, hl, hs⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨_, h0⟩
  have hlx : pr l < pr x := (lt_iff.mp hl).resolve_right fun h ↦ (hx l h.1).not_gt h.2
  exact ⟨pr l, hlx, fun y h1 h2 ↦ hs ⟨lt_iff.mpr (.inl h1), (lt_iff.mpr (.inl h2)).le⟩⟩

private theorem near_right {x : X A} (hx : ∀ y : X A, pr y = pr x → pos y ≤ pos x) {U : Set (X A)}
    (hU : U ∈ 𝓝 x) : ∃ q > pr x, ∀ y : X A, pr x < pr y → pr y < q → y ∈ U := by
  have h0 : x < pt (A := A) (pr x + 1) 1 (.inl rfl) := lt_iff.mpr (.inl (by simp))
  obtain ⟨l, hl, hs⟩ := exists_Ico_subset_of_mem_nhds hU ⟨_, h0⟩
  have hlx : pr x < pr l := (lt_iff.mp hl).resolve_right fun h ↦ (hx l h.1.symm).not_gt h.2
  exact ⟨pr l, hlx, fun y h1 h2 ↦ hs ⟨(lt_iff.mpr (.inl h1)).le, lt_iff.mpr (.inl h2)⟩⟩

variable (A) in
/-- The fibre over a real. -/
private def fib (t : ℝ) : Set (X A) := {x | pr x = t}

variable (A) in
/-- The points of the fibre that are not isolated. -/
private def ends (t : ℝ) : Set (X A) := {x | pr x = t ∧ (t ∈ A → pos x ≠ 1)}

private theorem ends_subset (t : ℝ) : ends A t ⊆ fib A t := fun _ hx ↦ hx.1

private theorem injOn_pos (t : ℝ) : InjOn pos (fib A t) := fun _ hx _ hy h ↦
  ext (Eq.trans hx (Eq.symm hy)) h

private theorem finite_fib (t : ℝ) : (fib A t).Finite :=
  .of_finite_image (toFinite _) (injOn_pos t)

private theorem ncard_fib (t : ℝ) : (fib A t).ncard ≤ 3 := by
  rw [← (injOn_pos t).ncard_image]
  refine (ncard_le_ncard (subset_univ _)).trans ?_
  simp

private theorem ncard_ends (t : ℝ) : (ends A t).ncard ≤ 2 := by
  rw [← ((injOn_pos t).mono (ends_subset t)).ncard_image]
  by_cases ht : t ∈ A
  · refine (ncard_le_ncard (t := {0, 2}) ?_).trans (ncard_pair (by decide)).le
    rintro _ ⟨x, hx, rfl⟩
    have h := hx.2 ht
    revert h
    generalize pos x = i
    revert i
    decide
  · refine (ncard_le_ncard (t := {1}) ?_).trans (by simp)
    rintro _ ⟨x, hx, rfl⟩
    exact pos_eq_one (hx.1 ▸ ht)

/-- An open set that contains the ends of a fibre contains the nearby fibres. -/
private theorem eventually_fib {t : ℝ} {U : Set (X A)} (hU : IsOpen U) (h : ends A t ⊆ U) :
    ∀ᶠ s in 𝓝 t, s ≠ t → fib A s ⊆ U := by
  obtain ⟨x, hx, hxt, hxl⟩ : ∃ x ∈ U, pr x = t ∧ ∀ y, pr y = pr x → pos x ≤ pos y := by
    by_cases ht : t ∈ A
    · exact ⟨pt t 0 (.inr ht), h ⟨rfl, fun _ ↦ by simp⟩, rfl, fun y _ ↦ Fin.zero_le _⟩
    · exact ⟨pt t 1 (.inl rfl), h ⟨rfl, fun h ↦ (ht h).elim⟩, rfl, fun y hy ↦
        (pos_eq_one (show pr y ∉ A from hy.symm ▸ ht)).ge⟩
  obtain ⟨z, hz, hzt, hzl⟩ : ∃ x ∈ U, pr x = t ∧ ∀ y, pr y = pr x → pos y ≤ pos x := by
    by_cases ht : t ∈ A
    · exact ⟨pt t 2 (.inr ht), h ⟨rfl, fun _ ↦ by simp⟩, rfl, fun y _ ↦ Fin.le_last _⟩
    · exact ⟨pt t 1 (.inl rfl), h ⟨rfl, fun h ↦ (ht h).elim⟩, rfl, fun y hy ↦
        (pos_eq_one (show pr y ∉ A from hy.symm ▸ ht)).le⟩
  obtain ⟨p, hp, hpU⟩ := near_left hxl (hU.mem_nhds hx)
  obtain ⟨q, hq, hqU⟩ := near_right hzl (hU.mem_nhds hz)
  rw [hxt] at hp hpU
  rw [hzt] at hq hqU
  filter_upwards [Ioo_mem_nhds hp hq] with s hs hst y hy
  have hy : pr y = s := hy
  rcases lt_or_gt_of_ne hst with h | h
  · exact hpU y (hy ▸ hs.1) (hy ▸ h)
  · exact hqU y (hy ▸ h) (hy ▸ hs.2)

private theorem eventually_fib' {t : ℝ} {U : Set (X A)} (hU : IsOpen U) (h : fib A t ⊆ U) :
    ∀ᶠ s in 𝓝 t, fib A s ⊆ U := by
  filter_upwards [eventually_fib hU ((ends_subset t).trans h)] with s hs
  by_cases hst : s = t
  · exact hst ▸ h
  · exact hs hst

private theorem cov_three : Cov (univ : Set (X A)) 3 :=
  ⟨ℝ, _, inferInstance, fib A, fun x _ ↦ mem_iUnion.mpr ⟨pr x, rfl⟩,
    fun t ↦ ⟨finite_fib t, ncard_fib t⟩, fun _ _ hU h ↦ eventually_fib' hU h⟩

/-! ### The square -/

private theorem ncard_prod_le (s t : ℝ) : (ends A s ×ˢ fib A t).ncard ≤ 6 := by
  rw [ncard_prod]
  exact Nat.mul_le_mul (ncard_ends s) (ncard_fib t)

private theorem finite_prod (s t : ℝ) : (ends A s ×ˢ fib A t).Finite :=
  ((finite_fib s).subset (ends_subset s)).prod (finite_fib t)

private theorem exists_tube {s t : ℝ} {U : Set (X A × X A)} (hU : IsOpen U)
    (h : ends A s ×ˢ fib A t ⊆ U) : ∃ V W, IsOpen V ∧ IsOpen W ∧ ends A s ⊆ V ∧ fib A t ⊆ W ∧
      V ×ˢ W ⊆ U :=
  generalized_tube_lemma ((finite_fib s).subset (ends_subset s)).isCompact (finite_fib t).isCompact
    hU h

/-- The pairs whose first point is not isolated. -/
private theorem cov_ends : Cov {z : X A × X A | z.1 ∈ ends A (pr z.1)} 7 := by
  refine ⟨ℝ × ℝ, _, inferInstance, fun m ↦ ends A m.1 ×ˢ fib A m.2,
    fun z hz ↦ mem_iUnion.mpr ⟨(pr z.1, pr z.2), hz, rfl⟩,
    fun m ↦ ⟨finite_prod _ _, (ncard_prod_le _ _).trans (by norm_num)⟩, fun ⟨s, t⟩ U hU h ↦ ?_⟩
  obtain ⟨V, W, hV, hW, hsV, htW, hVW⟩ := exists_tube hU h
  rw [nhds_prod_eq]
  filter_upwards [(eventually_fib hV hsV).prod_mk (eventually_fib' hW htW)] with ⟨s', t'⟩ ⟨h1, h2⟩
  refine (prod_mono ?_ h2).trans hVW
  by_cases hs : s' = s
  · exact hs ▸ hsV
  · exact (ends_subset s').trans (h1 hs)

/-- The middle point over a point of `A`. -/
private def mid (a : A) : X A := pt a.val 1 (.inl rfl)

/-- The pairs of middle points over the graph of a function. -/
private theorem cov_graph (g : A → A) : Cov (range fun a ↦ (mid a, mid (g a))) 7 := by
  let f : A → ℝ × ℝ := fun a ↦ (a.val, (g a).val)
  let τ : TopologicalSpace A := induced f inferInstance
  have hτ : @SecondCountableTopology A τ := secondCountableTopology_induced A (ℝ × ℝ) f
  refine ⟨A, τ, hτ, fun a ↦ insert (mid a, mid (g a)) (ends A a ×ˢ fib A (g a)), ?_, fun a ↦
    ⟨(finite_prod _ _).insert _,
      (ncard_insert_le _ _).trans (Nat.succ_le_succ (ncard_prod_le _ _))⟩, fun a U hU h ↦ ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact mem_iUnion.mpr ⟨a, mem_insert _ _⟩
  obtain ⟨V, W, hV, hW, hsV, htW, hVW⟩ := exists_tube hU ((subset_insert _ _).trans h)
  have key : ∀ᶠ p in 𝓝 (f a), (p.1 ≠ a.val → fib A p.1 ⊆ V) ∧ fib A p.2 ⊆ W := by
    rw [nhds_prod_eq]
    exact (eventually_fib hV hsV).prod_mk (eventually_fib' hW htW)
  rw [nhds_induced]
  filter_upwards [preimage_mem_comap key] with b hb
  by_cases hab : b = a
  · exact hab ▸ h
  · have h1 : fib A b ⊆ V := hb.1 fun h ↦ hab (Subtype.ext h)
    exact (insert_subset (mk_mem_prod rfl rfl) (prod_mono_left (ends_subset b.val))).trans
      ((prod_mono h1 hb.2).trans hVW)

/-- Countably many functions whose graphs cover the square of a set of size `ℵ₁`. -/
private theorem exists_functions {A : Type} (hA : #A = ℵ₁) :
    ∃ g : ℕ → A → A, ∀ a b, ∃ n, g n a = b ∨ g n b = a := by
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt A
  have hc (a : A) : (Iic a).Countable := by
    have h : #(Iio a) < ℵ₁ := hA ▸ mk_Iio_lt a hord
    rw [← insert_Iio]
    exact (le_aleph0_iff_set_countable.mp (by
      rwa [← succ_aleph0, Order.lt_succ_iff] at h)).insert a
  choose e he using fun a ↦ (hc a).exists_eq_range ⟨a, mem_Iic.mpr le_rfl⟩
  refine ⟨fun n a ↦ e a n, fun a b ↦ ?_⟩
  rcases le_total a b with h | h
  · obtain ⟨n, hn⟩ := (he b).le (mem_Iic.mpr h)
    exact ⟨n, .inr hn⟩
  · obtain ⟨n, hn⟩ := (he a).le (mem_Iic.mpr h)
    exact ⟨n, .inl hn⟩

private theorem mem_ends_or (x : X A) : x ∈ ends A (pr x) ∨ ∃ a : A, x = mid a := by
  by_cases h : pr x ∈ A ∧ pos x = 1
  · exact .inr ⟨⟨pr x, h.1⟩, ext rfl h.2⟩
  · exact .inl ⟨rfl, fun ha hp ↦ h ⟨ha, hp⟩⟩

private theorem cov_square (hA : #A = ℵ₁) : Cov (univ : Set (X A × X A)) 7 := by
  obtain ⟨g, hg⟩ := exists_functions hA
  let S : Option ℕ → Set (X A × X A)
    | none => {z | z.1 ∈ ends A (pr z.1)}
    | some n => range fun a ↦ (mid a, mid (g n a))
  have hS (i : Option ℕ) : Cov (S i) 7 := by
    cases i with
    | none => exact cov_ends
    | some n => exact cov_graph (g n)
  have h := Cov.iUnion (ι := Bool) (S := fun b ↦ cond b (⋃ i, S i) (Prod.swap ⁻¹' ⋃ i, S i)) <|
    Bool.forall_bool.mpr ⟨(Cov.iUnion hS).swap, Cov.iUnion hS⟩
  convert h
  refine (eq_univ_of_forall fun ⟨x, y⟩ ↦ ?_).symm
  have h1 (i : Option ℕ) (hi : (x, y) ∈ S i) :
      (x, y) ∈ ⋃ b, cond b (⋃ i, S i) (Prod.swap ⁻¹' ⋃ i, S i) :=
    mem_iUnion.mpr ⟨true, mem_iUnion.mpr ⟨i, hi⟩⟩
  have h2 (i : Option ℕ) (hi : (y, x) ∈ S i) :
      (x, y) ∈ ⋃ b, cond b (⋃ i, S i) (Prod.swap ⁻¹' ⋃ i, S i) :=
    mem_iUnion.mpr ⟨false, show (y, x) ∈ ⋃ i, S i from mem_iUnion.mpr ⟨i, hi⟩⟩
  rcases mem_ends_or x with hx | ⟨a, rfl⟩
  · exact h1 none hx
  rcases mem_ends_or y with hy | ⟨b, rfl⟩
  · exact h2 none hy
  obtain ⟨n, rfl | rfl⟩ := hg a b
  · exact h1 (some n) ⟨a, rfl⟩
  · exact h2 (some n) ⟨b, rfl⟩

/-! ### The lower bound -/

section Lower

variable {M : Type} [TopologicalSpace M] [SecondCountableTopology M]

/-- For all but countably many `a`, the points `m b` for `b < a` near `a` accumulate at `m a`. -/
private theorem countable_bad (m : A → M) (r : ℝ → ℝ → Prop) (hr : ∀ a b, a ≠ b → r a b ∨ r b a) :
    {a : A | ∃ V ∈ countableBasis M, m a ∈ V ∧ ∃ q : ℚ, r q a ∧
      ∀ b : A, r q b → r b a → m b ∉ V}.Countable := by
  have : {a : A | ∃ V ∈ countableBasis M, m a ∈ V ∧ ∃ q : ℚ, r q a ∧
      ∀ b : A, r q b → r b a → m b ∉ V} ⊆ ⋃ V ∈ countableBasis M, ⋃ q : ℚ,
      {a : A | m a ∈ V ∧ r q a ∧ ∀ b : A, r q b → r b a → m b ∉ V} := by
    rintro a ⟨V, hV, ha, q, hq, h⟩
    exact mem_iUnion₂.mpr ⟨V, hV, mem_iUnion.mpr ⟨q, ha, hq, h⟩⟩
  refine ((countable_countableBasis M).biUnion fun V _ ↦ countable_iUnion fun q ↦ ?_).mono this
  refine Subsingleton.countable fun a ha b hb ↦ ?_
  by_contra hne
  rcases hr a b fun h ↦ hne (Subtype.ext h) with h | h
  · exact hb.2.2 a ha.2.1 h ha.1
  · exact ha.2.2 b hb.2.1 h hb.1

private theorem not_isLSigmaLeFin (hA : ¬ A.Countable) : ¬ IsLSigmaLeFin (X A) 2 := by
  rintro ⟨M, _, _, Φ, hc, hf, hu⟩
  choose m hm using fun a : A ↦ mem_iUnion.mp (hc.ge (mem_univ (mid a)))
  have h1 := countable_bad m (· < ·) fun a b h ↦ lt_or_gt_of_ne h
  have h2 := countable_bad m (· > ·) fun a b h ↦ (lt_or_gt_of_ne h).symm
  obtain ⟨a, ha⟩ : ∃ a, a ∉ _ := by
    by_contra! hall
    have := (h1.union h2).mono fun a (_ : a ∈ Set.univ) ↦ hall a
    exact hA (countable_coe_iff.mp (countable_univ_iff.mp this))
  rw [mem_union, not_or] at ha
  have key (x : X A) (hx : x ∉ Φ (m a)) : ∃ V ∈ countableBasis M, m a ∈ V ∧
      {y | ∀ b, m b ∈ V → y ≠ mid b} ∈ 𝓝 x := by
    obtain ⟨C, hC, hCc, hCs⟩ := exists_mem_nhds_isClosed_subset
      ((hf (m a)).2.1.isClosed.isOpen_compl.mem_nhds hx)
    obtain ⟨V, hV, haV, hVC⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open
      (show m a ∈ {m | Φ m ⊆ Cᶜ} from subset_compl_comm.mp hCs) (hu _ hCc.isOpen_compl)
    refine ⟨V, hV, haV, mem_of_superset hC fun y hy b hb hyb ↦ ?_⟩
    exact hVC hb (hyb ▸ hm b) hy
  have h0 : pt a.val 0 (.inr a.property) ∈ Φ (m a) := by
    by_contra hx
    obtain ⟨V, hV, haV, hn⟩ := key _ hx
    obtain ⟨q, hq, hqs⟩ := near_left (fun y _ ↦ Fin.zero_le _) hn
    obtain ⟨p, hqp, hpa⟩ := exists_rat_btwn hq
    refine ha.1 ⟨V, hV, haV, p, hpa, fun b hb hba hbV ↦ ?_⟩
    exact hqs (mid b) (hqp.trans hb) hba b hbV rfl
  have h2 : pt a.val 2 (.inr a.property) ∈ Φ (m a) := by
    by_contra hx
    obtain ⟨V, hV, haV, hn⟩ := key _ hx
    obtain ⟨q, hq, hqs⟩ := near_right (fun y _ ↦ Fin.le_last _) hn
    obtain ⟨p, hap, hpq⟩ := exists_rat_btwn hq
    refine ha.2 ⟨V, hV, haV, p, hap, fun b hb hba hbV ↦ ?_⟩
    exact hqs (mid b) hba (hb.trans hpq) b hbV rfl
  have h3 : ({pt a.val 0 (.inr a.property), mid a, pt a.val 2 (.inr a.property)} : Set (X A)).ncard
      = 3 := by
    refine ncard_eq_three.mpr ⟨_, _, _, ?_, ?_, ?_, rfl⟩ <;> intro h <;>
      simpa [mid] using congrArg pos h
  have h4 := ncard_le_ncard (insert_subset h0 (insert_subset (hm a) (singleton_subset_iff.mpr h2)))
    (hf (m a)).2.1
  have := (hf (m a)).2.2
  omega

end Lower

public section

/-- TBE-OP-3826: the square of a linearly ordered space of exact `LΣ`-degree `n` may be an
`LΣ(≤ n² - 1)`-space. -/
theorem op3826 : ¬ OkunevOrderedLSigmaSquareBound := by
  intro h
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp (show ℵ₁ ≤ #ℝ from mk_real ▸ aleph_one_le_continuum)
  have hc : ¬ A.Countable := fun h ↦
    (hA ▸ le_aleph0_iff_set_countable.mpr h : ℵ₁ ≤ ℵ₀).not_gt aleph0_lt_aleph_one
  obtain ⟨M, τ, hM, Φ, h1, h2, h3⟩ := (cov_square hA).isLSigmaLeFin
  exact h 3 (X A) (by norm_num) ⟨inferInstance, inferInstance⟩ cov_three.isLSigmaLeFin
    (not_isLSigmaLeFin hc) ⟨M, τ, hM, Φ, h1, fun m ↦ ⟨(h2 m).1, (h2 m).2.1, (h2 m).2.2.trans
      (by norm_num)⟩, h3⟩

end

end TopologyByExample.OpenProblems.Resolved.TripledLine
