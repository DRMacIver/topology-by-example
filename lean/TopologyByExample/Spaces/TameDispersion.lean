/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ErdosSplit
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SeqDiscreteTransfers

/-!
# Tame-ball dispersion extension of sequence-split Erdős space

We define `TameDispersion.Space`, a one-point extension `ErdosSplit.Erdos ∪ {∞}` in which open
neighbourhoods of `∞` are complements of preimages of locally finite, summable-radius unions of
closed `ℓ²`-balls in `ErdosSpace`.

The space is Hausdorff, regular, Lindelöf, separable, paracompact, normal, sequentially discrete,
connected with dispersion point `∞`, meagre, contains `βℕ`, has cardinality at most `2^𝔠`, and
crucially is **locally connected at `∞`**: every basic open neighbourhood of `∞` is connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace MeasureTheory
open TopologyByExample.ErdosSplit
open scoped Cardinal ENNReal

namespace TopologyByExample.TameDispersion

/-! ### 1. Dyadic-weight prefix avoidance -/

private def prefixWeight (pref : ℕ → Option (List Bool)) (p : List Bool) : ℝ :=
  ∑' n : ℕ, match pref n with
    | none => 0
    | some s => if p <+: s then (1 / 2 : ℝ) ^ s.length else 0

private theorem summable_prefixWeight_term (pref : ℕ → Option (List Bool))
    (hsum : Summable fun n : ℕ ↦ match pref n with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length)
    (p : List Bool) :
    Summable fun n : ℕ ↦ match pref n with
      | none => (0 : ℝ)
      | some s => if p <+: s then (1 / 2 : ℝ) ^ s.length else 0 := by
  refine Summable.of_nonneg_of_le (fun n ↦ ?_) (fun n ↦ ?_) hsum
  · cases pref n with
    | none => exact le_rfl
    | some s => dsimp only; split_ifs <;> positivity
  · cases pref n with
    | none => exact le_rfl
    | some s => dsimp only; split_ifs <;> [exact le_rfl; positivity]

private theorem prefixWeight_split (pref : ℕ → Option (List Bool))
    (hsum : Summable fun n : ℕ ↦ match pref n with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length)
    (p : List Bool) (hnone : ∀ n, pref n ≠ some p) :
    prefixWeight pref (p ++ [false]) + prefixWeight pref (p ++ [true]) = prefixWeight pref p := by
  unfold prefixWeight
  rw [← (summable_prefixWeight_term pref hsum _).tsum_add
    (summable_prefixWeight_term pref hsum _)]
  congr 1; funext n
  cases hpn : pref n with
  | none => simp only [add_zero]
  | some s =>
    by_cases hp : p <+: s
    · obtain ⟨t, rfl⟩ := hp
      cases t with
      | nil =>
        exfalso; apply hnone n; simpa only [List.append_nil] using hpn
      | cons b rest =>
        cases b
        · have h1 : p ++ [false] <+: p ++ false :: rest := ⟨rest, by simp⟩
          have h2 : ¬ (p ++ [true] <+: p ++ false :: rest) := by
            rintro ⟨r, hr⟩
            rw [List.append_assoc] at hr
            have := List.append_cancel_left hr
            simp only [List.cons_append, List.nil_append, List.cons.injEq, Bool.true_eq_false,
                false_and] at this
          simp only [h1, ↓reduceIte, one_div, List.length_append, List.length_cons, inv_pow, h2,
              add_zero, List.prefix_append]
        · have h1 : ¬ (p ++ [false] <+: p ++ true :: rest) := by
            rintro ⟨r, hr⟩
            rw [List.append_assoc] at hr
            have := List.append_cancel_left hr
            simp only [List.cons_append, List.nil_append, List.cons.injEq, Bool.false_eq_true,
                false_and] at this
          have h2 : p ++ [true] <+: p ++ true :: rest := ⟨rest, by simp⟩
          simp only [h1, ↓reduceIte, h2, one_div, List.length_append, List.length_cons, inv_pow,
              zero_add, List.prefix_append]
    · have h1 : ¬ (p ++ [false] <+: s) := fun h ↦ hp ((List.prefix_append p [false]).trans h)
      have h2 : ¬ (p ++ [true] <+: s) := fun h ↦ hp ((List.prefix_append p [true]).trans h)
      simp only [h1, ↓reduceIte, h2, add_zero, hp]

private theorem not_eq_of_prefixWeight_lt (pref : ℕ → Option (List Bool))
    (hsum : Summable fun n : ℕ ↦ match pref n with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length)
    (p : List Bool) (hlt : prefixWeight pref p < (1 / 2 : ℝ) ^ p.length) :
    ∀ n, pref n ≠ some p := by
  intro n hpn
  have hle : (1 / 2 : ℝ) ^ p.length ≤ prefixWeight pref p := by
    unfold prefixWeight
    have hterm := (summable_prefixWeight_term pref hsum p).le_tsum n (fun m _ ↦ by
      cases pref m with
      | none => exact le_rfl
      | some s => dsimp only; split_ifs <;> positivity)
    simpa only [one_div, inv_pow, ge_iff_le, hpn, List.prefix_rfl, ↓reduceIte] using hterm
  linarith

private theorem hasSum_sum_elim {α β : Type*} {f : α → ℝ} {g : β → ℝ}
    (hf : Summable f) (hg : Summable g) :
    HasSum (Sum.elim f g) ((∑' a, f a) + (∑' b, g b)) := by
  have h1 : HasSum (Sum.elim f (fun _ : β ↦ (0 : ℝ))) (∑' a, f a) := by
    refine (Sum.inl_injective.hasSum_iff (f := Sum.elim f (fun _ : β ↦ (0 : ℝ))) ?_).mp hf.hasSum
    rintro (a | b) h
    · exact (h ⟨a, rfl⟩).elim
    · rfl
  have h2 : HasSum (Sum.elim (fun _ : α ↦ (0 : ℝ)) g) (∑' b, g b) := by
    refine (Sum.inr_injective.hasSum_iff (f := Sum.elim (fun _ : α ↦ (0 : ℝ)) g) ?_).mp hg.hasSum
    rintro (a | b) h
    · rfl
    · exact (h ⟨b, rfl⟩).elim
  convert h1.add h2 using 1
  ext (a | b) <;> simp

/-- If a countable family of forbidden finite bit-prefixes has total dyadic weight `< 1`, there
exists an infinite bit-sequence `a : ℕ → Bool` avoiding every forbidden prefix. -/
private theorem exists_avoiding_prefixes (pref : ℕ → Option (List Bool))
    (hsum : Summable fun n : ℕ ↦ match pref n with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length)
    (hlt : (∑' n : ℕ, match pref n with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length) < 1) :
    ∃ a : ℕ → Bool, ∀ n s, pref n = some s →
      ∃ i : Fin s.length, a i.val ≠ s[i.val] := by
  have hstep : ∀ p : List Bool, prefixWeight pref p < (1 / 2 : ℝ) ^ p.length →
      ∃ b : Bool, prefixWeight pref (p ++ [b]) < (1 / 2 : ℝ) ^ (p ++ [b]).length := by
    intro p hp
    have hnone := not_eq_of_prefixWeight_lt pref hsum p hp
    have hsp := prefixWeight_split pref hsum p hnone
    have hlen_f : (p ++ [false]).length = p.length + 1 := by simp
    have hlen_t : (p ++ [true]).length = p.length + 1 := by simp
    have hhalf : (1 / 2 : ℝ) ^ p.length =
        (1 / 2 : ℝ) ^ (p.length + 1) + (1 / 2 : ℝ) ^ (p.length + 1) := by
      rw [pow_succ]; ring
    by_cases hf : prefixWeight pref (p ++ [false]) < (1 / 2 : ℝ) ^ (p.length + 1)
    · exact ⟨false, hlen_f ▸ hf⟩
    · refine ⟨true, hlen_t ▸ ?_⟩
      linarith
  let build : (k : ℕ) → {p : List Bool // p.length = k ∧
      prefixWeight pref p < (1 / 2 : ℝ) ^ k} :=
    Nat.rec ⟨[], rfl, by
        simp only [prefixWeight, List.nil_prefix, ↓reduceIte, pow_zero]
        exact hlt⟩ fun k prev ↦
      have hprev : prefixWeight pref prev.val < (1 / 2 : ℝ) ^ prev.val.length := by
        rw [prev.property.1]; exact prev.property.2
      let b := Classical.choose (hstep prev.val hprev)
      let hb := Classical.choose_spec (hstep prev.val hprev)
      ⟨prev.val ++ [b], by simp [prev.property.1], by
        convert hb using 2; simp [prev.property.1]⟩
  have hbuild_prefix : ∀ k m, k ≤ m → (build k).val <+: (build m).val := by
    intro k m hkm
    induction hkm with
    | refl => exact List.prefix_rfl
    | @step m _ ih => exact ih.trans (List.prefix_append (build m).val _)
  let a : ℕ → Bool := fun i ↦ (build (i + 1)).val[i]'(by rw [(build (i + 1)).property.1]; omega)
  have ha_eq : ∀ k (i : Fin k), a i.val = (build k).val[i.val]'(by
      rw [(build k).property.1]; exact i.isLt) := by
    intro k i
    have hpref := hbuild_prefix (i.val + 1) k i.isLt
    obtain ⟨t, ht⟩ := hpref
    dsimp only [a]
    have hlt1 : i.val < (build (i.val + 1)).val.length := by
      rw [(build (i.val + 1)).property.1]; omega
    calc (build (i.val + 1)).val[i.val]'hlt1
        = ((build (i.val + 1)).val ++ t)[i.val]'(by rw [List.length_append]; omega) :=
          (List.getElem_append_left hlt1).symm
      _ = (build k).val[i.val]'(by rw [(build k).property.1]; exact i.isLt) := by
          congr 1
  refine ⟨a, fun n s hns ↦ ?_⟩
  by_contra hall
  push Not at hall
  have hseq : s = (build s.length).val := by
    apply List.ext_getElem (by rw [(build s.length).property.1])
    intro i hi1 hi2
    exact (hall ⟨i, hi1⟩).symm.trans (ha_eq s.length ⟨i, hi1⟩)
  have hnone := not_eq_of_prefixWeight_lt pref hsum (build s.length).val
    (by rw [(build s.length).property.1]; exact (build s.length).property.2)
  exact hnone n (hseq ▸ hns)

/-! ### 2. Locally finite summable-radius ball families in `ErdosSpace` -/

/-- A locally finite, summable-radius family of closed `ℓ²`-balls in `ErdosSpace`, with a uniform
fattening margin `r > 1`. -/
structure GoodFamily where
  /-- Active index set. -/
  I : Set ℕ
  /-- Ball centres. -/
  q : ℕ → ErdosSpace
  /-- Ball radii (strictly positive on `I`). -/
  δ : ℕ → ℝ
  /-- Fattening factor strictly greater than `1`. -/
  r : ℝ
  hr : 1 < r
  hδ_pos : ∀ j ∈ I, 0 < δ j
  hδ_sum : Summable fun j : I ↦ δ j.val
  hlf : LocallyFinite fun j : I ↦ Metric.closedBall (q j.val) (r * δ j.val)

namespace GoodFamily

/-- The union of the closed balls of a `GoodFamily`. -/
def cover (F : GoodFamily) : Set ErdosSpace :=
  ⋃ j : F.I, Metric.closedBall (F.q j.val) (F.δ j.val)

theorem isClosed_cover (F : GoodFamily) : IsClosed F.cover := by
  have hlf' : LocallyFinite fun j : F.I ↦ Metric.closedBall (F.q j.val) (F.δ j.val) :=
    F.hlf.subset fun j ↦ Metric.closedBall_subset_closedBall
      (le_mul_of_one_le_left (F.hδ_pos j.val j.property).le F.hr.le)
  exact hlf'.isClosed_iUnion fun _ ↦ Metric.isClosed_closedBall

/-- The empty family (covering `∅`). -/
def empty : GoodFamily where
  I := ∅
  q _ := 0
  δ _ := 1
  r := 2
  hr := by norm_num
  hδ_pos _ h := h.elim
  hδ_sum := by have : Finite (∅ : Set ℕ) := Set.finite_empty; exact Summable.of_finite
  hlf _ := ⟨univ, univ_mem, by simp⟩

@[simp] theorem cover_empty : empty.cover = ∅ := by
  ext x; simp only [cover, empty, iUnion_of_empty, mem_empty_iff_false]

/-- A single closed ball of positive radius. -/
def single (x : ErdosSpace) (ε : ℝ) (hε : 0 < ε) : GoodFamily where
  I := {0}
  q _ := x
  δ _ := ε
  r := 2
  hr := by norm_num
  hδ_pos _ _ := hε
  hδ_sum := by have : Finite ({0} : Set ℕ) := Set.finite_singleton 0; exact Summable.of_finite
  hlf _ := ⟨univ, univ_mem, Set.toFinite _⟩

theorem cover_single (x : ErdosSpace) (ε : ℝ) (hε : 0 < ε) :
    (single x ε hε).cover = Metric.closedBall x ε := by
  ext y; simp only [cover, single, iUnion_coe_set, mem_singleton_iff, iUnion_iUnion_eq_left,
      Metric.mem_closedBall]

/-- Disjoint union of two good families (encoded on even and odd indices). -/
def union (F₁ F₂ : GoodFamily) : GoodFamily where
  I := (fun n ↦ 2 * n) '' F₁.I ∪ (fun n ↦ 2 * n + 1) '' F₂.I
  q k := if k % 2 = 0 then F₁.q (k / 2) else F₂.q (k / 2)
  δ k := if k % 2 = 0 then F₁.δ (k / 2) else F₂.δ (k / 2)
  r := min F₁.r F₂.r
  hr := lt_min F₁.hr F₂.hr
  hδ_pos k hk := by
    rcases hk with ⟨n, hn, rfl⟩ | ⟨n, hn, rfl⟩
    · simp only [Nat.mul_mod_right, ↓reduceIte, Nat.mul_div_right _ (by norm_num : 0 < 2)]
      exact F₁.hδ_pos n hn
    · have hmod : (2 * n + 1) % 2 ≠ 0 := by omega
      have hdiv : (2 * n + 1) / 2 = n := by omega
      simp only [hmod, ↓reduceIte, hdiv]
      exact F₂.hδ_pos n hn
  hδ_sum := by
    let e : (F₁.I ⊕ F₂.I) ≃
        ↥((fun n ↦ 2 * n) '' F₁.I ∪ (fun n ↦ 2 * n + 1) '' F₂.I) :=
      { toFun := Sum.elim (fun j ↦ ⟨2 * j.val, Or.inl ⟨j.val, j.property, rfl⟩⟩)
          (fun j ↦ ⟨2 * j.val + 1, Or.inr ⟨j.val, j.property, rfl⟩⟩)
        invFun := fun ⟨k, hk⟩ ↦ if h : k % 2 = 0 then
          Sum.inl ⟨k / 2, by
            rcases hk with ⟨n, hn, heq⟩ | ⟨n, _, heq⟩
            · dsimp only at heq
              have : k / 2 = n := by omega
              exact this ▸ hn
            · dsimp only at heq; omega⟩
          else Sum.inr ⟨k / 2, by
            rcases hk with ⟨n, _, heq⟩ | ⟨n, hn, heq⟩
            · dsimp only at heq; omega
            · dsimp only at heq
              have : k / 2 = n := by omega
              exact this ▸ hn⟩
        left_inv := by
          rintro (j | j)
          · simp only [Sum.elim_inl, Nat.mul_mod_right, ↓reduceDIte, ne_eq, OfNat.ofNat_ne_zero,
              not_false_eq_true, mul_div_cancel_left₀, Subtype.coe_eta]
          · have h2 : (2 * j.val + 1) / 2 = j.val := by omega
            simp only [Sum.elim_inr, Nat.mul_add_mod_self_left, Nat.mod_succ, one_ne_zero,
                ↓reduceDIte, h2, Subtype.coe_eta]
        right_inv := by
          rintro ⟨k, hk⟩
          by_cases h : k % 2 = 0
          · ext; simp only [h, ↓reduceDIte, Sum.elim_inl]; omega
          · ext; simp only [h, ↓reduceDIte, Sum.elim_inr]; omega }
    rw [← e.summable_iff]
    have h1 : Summable (Sum.elim (fun j : F₁.I ↦ F₁.δ j.val) (fun j : F₂.I ↦ F₂.δ j.val)) :=
      (hasSum_sum_elim F₁.hδ_sum F₂.hδ_sum).summable
    convert h1 using 1
    ext (j | j)
    · simp only [Equiv.coe_fn_mk, Function.comp_apply, Sum.elim_inl, Nat.mul_mod_right, ↓reduceIte,
        ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, mul_div_cancel_left₀, e]
    · have h2' : (2 * j.val + 1) / 2 = j.val := by omega
      simp only [Equiv.coe_fn_mk, Function.comp_apply, Sum.elim_inr, Nat.mul_add_mod_self_left,
          Nat.mod_succ, one_ne_zero, ↓reduceIte, h2', e]
  hlf x := by
    obtain ⟨U₁, hU₁, hfin₁⟩ := F₁.hlf x
    obtain ⟨U₂, hU₂, hfin₂⟩ := F₂.hlf x
    refine ⟨U₁ ∩ U₂, inter_mem hU₁ hU₂, ?_⟩
    refine ((hfin₁.image fun j : F₁.I ↦
        (⟨2 * j.val, Or.inl ⟨j.val, j.property, rfl⟩⟩ :
          ↥((fun n ↦ 2 * n) '' F₁.I ∪ (fun n ↦ 2 * n + 1) '' F₂.I))).union
      (hfin₂.image fun j : F₂.I ↦
        (⟨2 * j.val + 1, Or.inr ⟨j.val, j.property, rfl⟩⟩ :
          ↥((fun n ↦ 2 * n) '' F₁.I ∪ (fun n ↦ 2 * n + 1) '' F₂.I)))).subset ?_
    rintro ⟨k, hk⟩ ⟨y, hyB, hyU₁, hyU₂⟩
    rcases hk with ⟨n, hn, rfl⟩ | ⟨n, hn, rfl⟩
    · refine Or.inl ⟨⟨n, hn⟩, ⟨y, ?_, hyU₁⟩, rfl⟩
      simp only [Nat.mul_mod_right, ↓reduceIte, Nat.mul_div_right _ (by norm_num : 0 < 2)] at hyB
      exact Metric.closedBall_subset_closedBall
        (mul_le_mul_of_nonneg_right (min_le_left _ _) (F₁.hδ_pos n hn).le) hyB
    · refine Or.inr ⟨⟨n, hn⟩, ⟨y, ?_, hyU₂⟩, rfl⟩
      have h1 : (2 * n + 1) % 2 ≠ 0 := by omega
      have h2 : (2 * n + 1) / 2 = n := by omega
      simp only [h1, ↓reduceIte, h2] at hyB
      exact Metric.closedBall_subset_closedBall
        (mul_le_mul_of_nonneg_right (min_le_right _ _) (F₂.hδ_pos n hn).le) hyB

theorem cover_union (F₁ F₂ : GoodFamily) : (F₁.union F₂).cover = F₁.cover ∪ F₂.cover := by
  ext x; simp only [cover, union, mem_iUnion, mem_union]; constructor
  · rintro ⟨⟨k, hk⟩, hmem⟩
    rcases hk with ⟨n, hn, rfl⟩ | ⟨n, hn, rfl⟩
    · simp only [Nat.mul_mod_right, ↓reduceIte, Nat.mul_div_right _ (by norm_num : 0 < 2)] at hmem
      exact Or.inl ⟨⟨n, hn⟩, hmem⟩
    · have h1 : (2 * n + 1) % 2 ≠ 0 := by omega
      have h2 : (2 * n + 1) / 2 = n := by omega
      simp only [h1, ↓reduceIte, h2] at hmem
      exact Or.inr ⟨⟨n, hn⟩, hmem⟩
  · rintro (⟨⟨n, hn⟩, hmem⟩ | ⟨⟨n, hn⟩, hmem⟩)
    · refine ⟨⟨2 * n, Or.inl ⟨n, hn, rfl⟩⟩, ?_⟩
      simpa only [Nat.mul_mod_right, ↓reduceIte, Nat.mul_div_right _ (by norm_num : 0 < 2),
          Metric.mem_closedBall] using hmem
    · refine ⟨⟨2 * n + 1, Or.inr ⟨n, hn, rfl⟩⟩, ?_⟩
      have h1 : (2 * n + 1) % 2 ≠ 0 := by omega
      have h2 : (2 * n + 1) / 2 = n := by omega
      simpa only [Nat.mul_add_mod_self_left, Nat.mod_succ, one_ne_zero, ↓reduceIte, h2,
          Metric.mem_closedBall, ge_iff_le] using hmem

/-- Fattening a `GoodFamily` strictly enlarges every ball while keeping a margin `> 1`. -/
def fatten (F : GoodFamily) : GoodFamily where
  I := F.I
  q := F.q
  δ k := ((1 + F.r) / 2) * F.δ k
  r := 2 * F.r / (1 + F.r)
  hr := by
    have hpos : 0 < 1 + F.r := by linarith [F.hr]
    rw [lt_div_iff₀ hpos]; linarith [F.hr]
  hδ_pos k hk := mul_pos (by linarith [F.hr]) (F.hδ_pos k hk)
  hδ_sum := F.hδ_sum.mul_left _
  hlf := by
    intro x
    obtain ⟨U, hU, hfin⟩ := F.hlf x
    refine ⟨U, hU, hfin.subset ?_⟩
    rintro j ⟨y, hyB, hyU⟩
    refine ⟨y, ?_, hyU⟩
    have hne : 1 + F.r ≠ 0 := by linarith [F.hr]
    have hmul : 2 * F.r / (1 + F.r) * ((1 + F.r) / 2 * F.δ j.val) = F.r * F.δ j.val := by
      field_simp [hne]
    change y ∈ Metric.closedBall (F.q j.val) (2 * F.r / (1 + F.r) * ((1 + F.r) / 2 * F.δ j.val))
      at hyB
    rwa [hmul] at hyB

theorem cover_subset_interior_fatten (F : GoodFamily) :
    F.cover ⊆ interior F.fatten.cover := by
  let W : Set ErdosSpace := ⋃ j : F.I, Metric.ball (F.q j.val) (((1 + F.r) / 2) * F.δ j.val)
  have hWo : IsOpen W := isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  have h1 : F.cover ⊆ W := by
    rintro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx
    refine mem_iUnion.mpr ⟨j, Metric.closedBall_subset_ball ?_ hj⟩
    have hlt : 1 < (1 + F.r) / 2 := by linarith [F.hr]
    nlinarith [F.hδ_pos j.val j.property]
  have h2 : W ⊆ F.fatten.cover := by
    rintro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨j, Metric.ball_subset_closedBall hj⟩
  exact h1.trans (interior_maximal h2 hWo)

/-- Any closed discrete sequence in `ErdosSpace` is covered by a `GoodFamily`. -/
theorem exists_of_discrete_seq (x : ℕ → ErdosSpace)
    (hdisc : ∀ z : ErdosSpace, ∃ η > 0, {j : ℕ | x j ∈ Metric.ball z η}.Finite) :
    ∃ F : GoodFamily, ∀ n, x n ∈ F.cover := by
  let F : GoodFamily :=
    { I := Set.univ
      q := x
      δ := fun n ↦ (1 / 2 : ℝ) ^ (n + 1)
      r := 2
      hr := by norm_num
      hδ_pos := fun _ _ ↦ by positivity
      hδ_sum := by
        have h : Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1) :=
          (summable_geometric_of_lt_one (by norm_num) (by norm_num)).comp_injective
            Nat.succ_injective
        exact h.comp_injective Subtype.val_injective
      hlf := fun z ↦ by
        obtain ⟨η, hη, hfin⟩ := hdisc z
        obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < η / 4 by linarith)
          (by norm_num : (1 / 2 : ℝ) < 1)
        refine ⟨Metric.ball z (η / 2), Metric.ball_mem_nhds z (by linarith), ?_⟩
        have hsub : {j : (Set.univ : Set ℕ) |
            (Metric.closedBall (x j.val) (2 * (1 / 2 : ℝ) ^ (j.val + 1)) ∩
              Metric.ball z (η / 2)).Nonempty} ⊆
            (Subtype.val ⁻¹' (Set.Iio N ∪ {j : ℕ | x j ∈ Metric.ball z η})) := by
          rintro ⟨j, _⟩ ⟨y, hyB, hyZ⟩
          by_cases hjN : j < N
          · exact Or.inl hjN
          · right
            change x j ∈ Metric.ball z η
            rw [Metric.mem_closedBall] at hyB
            rw [Metric.mem_ball] at hyZ ⊢
            have hpow : (1 / 2 : ℝ) ^ j ≤ (1 / 2 : ℝ) ^ N :=
              pow_le_pow_of_le_one (by norm_num) (by norm_num) (not_lt.mp hjN)
            have hrad : 2 * (1 / 2 : ℝ) ^ (j + 1) = (1 / 2 : ℝ) ^ j := by rw [pow_succ]; ring
            calc dist (x j) z ≤ dist (x j) y + dist y z := dist_triangle _ _ _
              _ = dist y (x j) + dist y z := by rw [dist_comm]
              _ ≤ 2 * (1 / 2 : ℝ) ^ (j + 1) + dist y z := add_le_add hyB le_rfl
              _ < η / 4 + η / 2 := by linarith
              _ < η := by linarith
        exact ((Set.finite_Iio N).union hfin).preimage Subtype.val_injective.injOn |>.subset hsub }
  refine ⟨F, fun n ↦ mem_iUnion.mpr ⟨⟨n, trivial⟩, ?_⟩⟩
  exact Metric.mem_closedBall_self (by positivity)

/-- The radial projection of `F.cover` has finite Lebesgue measure. -/
theorem measure_norm_image_lt_top (F : GoodFamily) :
    volume ((fun x : ErdosSpace ↦ ‖x‖) '' F.cover) < ∞ := by
  have hsub : (fun x : ErdosSpace ↦ ‖x‖) '' F.cover ⊆
      ⋃ j : F.I, Icc (‖F.q j.val‖ - F.δ j.val) (‖F.q j.val‖ + F.δ j.val) := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx
    refine mem_iUnion.mpr ⟨j, ?_⟩
    rw [Metric.mem_closedBall, dist_eq_norm] at hj
    have h1 : |‖x‖ - ‖F.q j.val‖| ≤ F.δ j.val := (abs_norm_sub_norm_le x (F.q j.val)).trans hj
    rw [abs_le] at h1
    exact ⟨by linarith, by linarith⟩
  calc volume ((fun x : ErdosSpace ↦ ‖x‖) '' F.cover)
      ≤ volume (⋃ j : F.I, Icc (‖F.q j.val‖ - F.δ j.val) (‖F.q j.val‖ + F.δ j.val)) :=
        measure_mono hsub
    _ ≤ ∑' j : F.I, volume (Icc (‖F.q j.val‖ - F.δ j.val) (‖F.q j.val‖ + F.δ j.val)) :=
        measure_iUnion_le _
    _ = ∑' j : F.I, ENNReal.ofReal (2 * F.δ j.val) := by
        congr 1; funext j
        rw [Real.volume_Icc]
        congr 1; ring
    _ = ENNReal.ofReal (∑' j : F.I, 2 * F.δ j.val) := by
        rw [ENNReal.ofReal_tsum_of_nonneg (fun j ↦ by linarith [F.hδ_pos j.val j.property])
          (F.hδ_sum.mul_left 2)]
    _ < ∞ := ENNReal.ofReal_lt_top

end GoodFamily

/-! ### 3. The tame-ball dispersion extension `TameDispersion.Space` -/

/-- Underlying points of `TameDispersion.Space`: `ErdosSplit.Erdos` together with a dispersion
point `∞`. -/
inductive Space : Type
  /-- A point of `ErdosSplit.Erdos`. -/
  | embed (y : Erdos)
  /-- The dispersion point at infinity. -/
  | infty

/-- Continuous projection from `ErdosSplit.Erdos` to `ErdosSpace`. -/
abbrev projE : C(Erdos, ErdosSpace) := SplitIter.proj ratSeqBasis erdosCoordMap

/-- Basic open neighbourhood of `∞` determined by a `GoodFamily`. -/
def basicNhds (F : GoodFamily) : Set Space :=
  {z | match z with
    | .infty => True
    | .embed y => projE y ∉ F.cover}

instance : TopologicalSpace Space where
  IsOpen U :=
    IsOpen (Space.embed ⁻¹' U) ∧
      (Space.infty ∈ U → ∃ F : GoodFamily, basicNhds F ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨GoodFamily.empty, subset_univ _⟩⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun h ↦ by
    obtain ⟨F₁, hF₁⟩ := hU.2 h.1
    obtain ⟨F₂, hF₂⟩ := hV.2 h.2
    refine ⟨F₁.union F₂, fun z hz ↦ ⟨hF₁ ?_, hF₂ ?_⟩⟩
    · cases z with
      | infty => trivial
      | embed y => intro hy; exact hz (by rw [GoodFamily.cover_union]; exact Or.inl hy)
    · cases z with
      | infty => trivial
      | embed y => intro hy; exact hz (by rw [GoodFamily.cover_union]; exact Or.inr hy)⟩
  isOpen_sUnion 𝒮 h𝒮 :=
    ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (h𝒮 U hU).1,
     fun h ↦ by
      obtain ⟨U, hU, hinf⟩ := mem_sUnion.mp h
      obtain ⟨F, hF⟩ := (h𝒮 U hU).2 hinf
      exact ⟨F, hF.trans (subset_sUnion_of_mem hU)⟩⟩

theorem isOpen_basicNhds (F : GoodFamily) : IsOpen (basicNhds F) := by
  refine ⟨?_, fun _ ↦ ⟨F, Subset.rfl⟩⟩
  change IsOpen (projE ⁻¹' F.coverᶜ)
  exact F.isClosed_cover.isOpen_compl.preimage projE.continuous

theorem isOpenEmbedding_embed : IsOpenEmbedding Space.embed := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1)
    (fun _ _ h ↦ Space.embed.inj h)
    fun U hU ↦ ⟨?_, fun h ↦ by rcases h with ⟨_, _, hc⟩; cases hc⟩
  rwa [preimage_image_eq _ fun _ _ h ↦ Space.embed.inj h]

instance : Nonempty Space := ⟨.infty⟩

instance : Nontrivial Space :=
  ⟨.infty, .embed (Classical.arbitrary Erdos), fun h ↦ by cases h⟩

instance : T1Space Space where
  t1 z := by
    rw [← isOpen_compl_iff]
    cases z with
    | infty =>
      refine ⟨by convert isOpen_univ; ext y; simp, fun h ↦ (h rfl).elim⟩
    | embed y =>
      refine ⟨?_, fun _ ↦ ⟨GoodFamily.single (projE y) 1 zero_lt_one, fun w hw hEq ↦ ?_⟩⟩
      · convert (isClosed_singleton (x := y)).isOpen_compl
        ext y'; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff,
            Space.embed.injEq]
      · subst hEq
        exact hw (by rw [GoodFamily.cover_single]; exact Metric.mem_closedBall_self zero_le_one)

instance : RegularSpace Space := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun z U hU ↦ ?_
  obtain ⟨W, hWU, hWo, hzW⟩ := mem_nhds_iff.mp hU
  cases z with
  | embed y =>
    obtain ⟨V, hVnhds, hVcl, hVsub⟩ :=
      exists_mem_nhds_isClosed_subset ((hWo.1).mem_nhds hzW)
    let K : Set Erdos := V ∩ projE ⁻¹' Metric.closedBall (projE y) 1
    have hK_nhds : K ∈ 𝓝 y :=
      inter_mem hVnhds (projE.continuous.continuousAt.preimage_mem_nhds
        (Metric.closedBall_mem_nhds (projE y) zero_lt_one))
    have hK_closed_in_E : IsClosed K :=
      hVcl.inter (Metric.isClosed_closedBall.preimage projE.continuous)
    refine ⟨Space.embed '' K, isOpenEmbedding_embed.isOpenMap.image_mem_nhds hK_nhds, ?_, ?_⟩
    · rw [← isOpen_compl_iff]
      refine ⟨?_, fun _ ↦ ⟨GoodFamily.single (projE y) 1 zero_lt_one, fun w hw hmem ↦ ?_⟩⟩
      · rw [preimage_compl, preimage_image_eq _ fun _ _ h ↦ Space.embed.inj h]
        exact hK_closed_in_E.isOpen_compl
      · obtain ⟨y', hy'K, rfl⟩ := hmem
        exact hw (by rw [GoodFamily.cover_single]; exact hy'K.2)
    · rintro _ ⟨y', hy'K, rfl⟩
      exact hWU (hVsub hy'K.1)
  | infty =>
    obtain ⟨F, hFsub⟩ := hWo.2 hzW
    let F' := F.fatten
    let C : Set Space := {w | match w with
      | .infty => True
      | .embed y => projE y ∉ interior F'.cover}
    have hC_closed : IsClosed C := by
      rw [← isOpen_compl_iff]
      refine ⟨?_, fun h ↦ (h trivial).elim⟩
      have heq : Space.embed ⁻¹' Cᶜ = projE ⁻¹' interior F'.cover := by
        ext y; simp only [preimage_compl, preimage_ofPred_eq, mem_compl_iff, mem_ofPred_eq,
            not_not, mem_preimage, C]
      rw [heq]
      exact isOpen_interior.preimage projE.continuous
    refine ⟨C, Filter.mem_of_superset ((isOpen_basicNhds F').mem_nhds trivial) ?_, hC_closed, ?_⟩
    · intro w hw
      cases w with
      | infty => trivial
      | embed y => exact fun hi ↦ hw (interior_subset hi)
    · intro w hw
      apply hWU; apply hFsub
      cases w with
      | infty => trivial
      | embed y => exact fun hcov ↦ hw (F.cover_subset_interior_fatten hcov)

instance : T2Space Space := inferInstance

instance : LindelofSpace Space := by
  have huniv : (Set.univ : Set Space) = range Space.embed ∪ {.infty} := by
    ext z; cases z <;> simp
  refine isLindelof_univ_iff.mp ?_
  rw [huniv]
  exact (isLindelof_range isOpenEmbedding_embed.continuous).union isLindelof_singleton

instance : SeparableSpace Space := by
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense Erdos
  refine ⟨⟨Space.embed '' D ∪ {.infty}, (hDcnt.image _).union (countable_singleton _), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨z, hzU⟩ := hUne
  cases z with
  | infty => exact ⟨.infty, hzU, Or.inr rfl⟩
  | embed y =>
    obtain ⟨d, hdU, hdD⟩ := hDdense.inter_open_nonempty (Space.embed ⁻¹' U) hUo.1 ⟨y, hzU⟩
    exact ⟨.embed d, hdU, Or.inl ⟨d, hdD, rfl⟩⟩

instance : ParacompactSpace Space := paracompactSpace_of_regularSpace_of_lindelofSpace

instance : NormalSpace Space := normalSpace_of_paracompactSpace_of_t2Space

instance : SequentiallyDiscreteSpace Space := by
  classical
  refine ⟨fun u z hconv ↦ ?_⟩
  cases z with
  | embed y =>
    have hev : ∀ᶠ n in atTop, u n ∈ range Space.embed :=
      hconv.eventually (isOpenEmbedding_embed.isOpen_range.mem_nhds ⟨y, rfl⟩)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hex : ∀ k, ∃ w : Erdos, u (N + k) = .embed w := fun k ↦ by
      obtain ⟨w, hw⟩ := hN (N + k) (Nat.le_add_right _ _)
      exact ⟨w, hw.symm⟩
    choose w hw using hex
    have hw_conv : Tendsto w atTop (𝓝 y) := by
      refine isOpenEmbedding_embed.isInducing.tendsto_nhds_iff.mpr ?_
      have hfun : Space.embed ∘ w = fun k ↦ u (k + N) :=
        funext fun k ↦ by rw [Nat.add_comm]; exact (hw k).symm
      rw [hfun]
      exact hconv.comp (tendsto_add_atTop_nat N)
    obtain ⟨M, hM⟩ := eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto w y hw_conv)
    refine eventually_atTop.mpr ⟨N + M, fun n hn ↦ ?_⟩
    have h1 := hw (n - N)
    rw [Nat.add_sub_cancel' (by omega)] at h1
    rw [h1, hM (n - N) (by omega)]
  | infty =>
    by_contra hnot
    have hfreq : ∃ᶠ n in atTop, u n ≠ .infty := Filter.not_eventually.mp hnot
    obtain ⟨φ, hφ_mono, hφ_ne⟩ := Filter.extraction_of_frequently_atTop hfreq
    have hex : ∀ k, ∃ w : Erdos, u (φ k) = .embed w := fun k ↦ by
      cases h : u (φ k) with
      | embed w => exact ⟨w, rfl⟩
      | infty => exact (hφ_ne k h).elim
    choose w hw using hex
    have hconv' : Tendsto (fun k ↦ Space.embed (w k)) atTop (𝓝 .infty) := by
      have : (fun k ↦ Space.embed (w k)) = u ∘ φ := funext fun k ↦ (hw k).symm
      rw [this]
      exact hconv.comp hφ_mono.tendsto_atTop
    let x : ℕ → ErdosSpace := fun k ↦ projE (w k)
    by_cases hcl : ∃ z : ErdosSpace, ∀ η > 0, {k : ℕ | x k ∈ Metric.ball z η}.Infinite
    · obtain ⟨z, hz⟩ := hcl
      have hev := hconv'.eventually ((isOpen_basicNhds (GoodFamily.single z 1 zero_lt_one)).mem_nhds
        trivial)
      obtain ⟨K, hK⟩ := eventually_atTop.mp hev
      obtain ⟨k, hk_ball, hk_ge⟩ := (hz 1 zero_lt_one).exists_gt K
      exact hK k hk_ge.le (by
        rw [GoodFamily.cover_single]
        exact Metric.ball_subset_closedBall hk_ball)
    · push Not at hcl
      have hdisc : ∀ z : ErdosSpace, ∃ η > 0, {k : ℕ | x k ∈ Metric.ball z η}.Finite := hcl
      have hfin_eq : ∀ z : ErdosSpace, {k : ℕ | x k = z}.Finite := fun z ↦ by
        obtain ⟨η, hη, hfin⟩ := hdisc z
        exact hfin.subset fun k hk ↦ by
          rw [mem_ofPred_eq] at hk; rw [mem_ofPred_eq, hk]; exact Metric.mem_ball_self hη
      have hpick_ex : ∀ (l : List ℕ), ∃ m, ∀ i ∈ l, x m ≠ x i := fun l ↦ by
        have hS : (⋃ i ∈ l.toFinset, {m : ℕ | x m = x i}).Finite :=
          (Finset.finite_toSet _).biUnion fun i _ ↦ hfin_eq _
        obtain ⟨m, hm⟩ := (Set.infinite_univ.sdiff hS).nonempty
        refine ⟨m, fun i hi heq ↦ hm.2 ?_⟩
        exact mem_biUnion (List.mem_toFinset.mpr hi) heq
      let pickList : ℕ → List ℕ :=
        Nat.rec [] fun _ prev ↦ prev ++ [Classical.choose (hpick_ex prev)]
      have hlen : ∀ k, (pickList k).length = k := fun k ↦ by
        induction k with
        | zero => rfl
        | succ k ih =>
          change (pickList k ++ [Classical.choose (hpick_ex (pickList k))]).length = k + 1
          simp [ih]
      have hpref_pick : ∀ k m, k ≤ m → pickList k <+: pickList m := fun k m hkm ↦ by
        induction hkm with
        | refl => exact List.prefix_rfl
        | @step m _ ih => exact ih.trans (List.prefix_append (pickList m) _)
      let pick : ℕ → ℕ := fun k ↦ (pickList (k + 1))[k]'(by rw [hlen (k + 1)]; omega)
      have hpick_get : ∀ k (i : Fin k), pick i.val = (pickList k)[i.val]'(by
          rw [hlen k]; exact i.isLt) := fun k i ↦ by
        obtain ⟨t, ht⟩ := hpref_pick (i.val + 1) k i.isLt
        have hlt1 : i.val < (pickList (i.val + 1)).length := by rw [hlen (i.val + 1)]; omega
        calc (pickList (i.val + 1))[i.val]'hlt1
            = (pickList (i.val + 1) ++ t)[i.val]'(by rw [List.length_append]; omega) :=
              (List.getElem_append_left hlt1).symm
          _ = (pickList k)[i.val]'(by rw [hlen k]; exact i.isLt) := by congr 1
      have hpick_mem : ∀ {i j : ℕ}, i < j → pick i ∈ pickList j := fun {i j} hij ↦ by
        rw [hpick_get j ⟨i, hij⟩]
        exact List.getElem_mem _
      have hpick_last : ∀ k, pick k = Classical.choose (hpick_ex (pickList k)) := fun k ↦ by
        have h1 : (pickList k).length = k := hlen k
        change (pickList k ++ [Classical.choose (hpick_ex (pickList k))])[k]'_ = _
        rw [List.getElem_append_right (by omega : (pickList k).length ≤ k)]
        simp only [ne_eq, h1, tsub_self, List.getElem_cons_zero]
      have hpick_inj : Function.Injective (x ∘ pick) := by
        intro i j heq
        by_contra hne
        rcases lt_or_gt_of_ne hne with hij | hji
        · have hspec := Classical.choose_spec (hpick_ex (pickList j)) (pick i) (hpick_mem hij)
          rw [← hpick_last j] at hspec
          exact hspec heq.symm
        · have hspec := Classical.choose_spec (hpick_ex (pickList i)) (pick j) (hpick_mem hji)
          rw [← hpick_last i] at hspec
          exact hspec heq
      have hdisc_sub : ∀ z : ErdosSpace, ∃ η > 0,
          {k : ℕ | (x ∘ pick) k ∈ Metric.ball z η}.Finite := fun z ↦ by
        obtain ⟨η, hη, hfin⟩ := hdisc z
        refine ⟨η, hη, ?_⟩
        have hpinj : Function.Injective pick := fun a b h ↦ hpick_inj (congrArg x h)
        exact hfin.preimage (f := pick) hpinj.injOn
      obtain ⟨F, hF⟩ := GoodFamily.exists_of_discrete_seq (x ∘ pick) hdisc_sub
      have hev := hconv'.eventually ((isOpen_basicNhds F).mem_nhds trivial)
      obtain ⟨K, hK⟩ := eventually_atTop.mp hev
      have hpick_inf : (range pick).Infinite := by
        intro hfin
        exact Set.infinite_univ ((hfin.image x).preimage hpick_inj.injOn |>.subset fun k _ ↦
          ⟨pick k, ⟨k, rfl⟩, rfl⟩)
      obtain ⟨_, ⟨k, rfl⟩, hk_gt⟩ := hpick_inf.exists_gt K
      exact hK (pick k) hk_gt.le (hF k)

/-! ### 4. Connectedness of every basic neighbourhood of `∞` -/

private theorem isLindelof_preimage_open (O : Set ErdosSpace) (hO : IsOpen O) :
    IsLindelof (projE ⁻¹' O) := by
  by_cases hne : Oᶜ.Nonempty
  · have hO_eq' : O = ⋃ n : ℕ, {x : ErdosSpace | (1 / (n + 1 : ℝ)) ≤ Metric.infDist x Oᶜ} := by
      ext x; simp only [mem_iUnion, mem_ofPred_eq]; constructor
      · intro hxO
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO x hxO
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        refine ⟨n, le_trans hn.le ((Metric.le_infDist hne).mpr fun y hy ↦ ?_)⟩
        by_contra hlt; push Not at hlt
        exact hy (hball (Metric.mem_ball'.mpr hlt))
      · rintro ⟨n, hn⟩
        by_contra hnot
        have h0 : Metric.infDist x Oᶜ = 0 := Metric.infDist_zero_of_mem hnot
        rw [h0] at hn
        linarith [show (0 : ℝ) < 1 / (n + 1 : ℝ) by positivity]
    rw [hO_eq', preimage_iUnion]
    refine isLindelof_iUnion fun n ↦ ?_
    have hcl : IsClosed {x : ErdosSpace | (1 / (n + 1 : ℝ)) ≤ Metric.infDist x Oᶜ} :=
      isClosed_Ici.preimage (Metric.continuous_infDist_pt Oᶜ)
    exact (hcl.preimage projE.continuous).isLindelof
  · have hOu : O = Set.univ := compl_empty_iff.mp (Set.not_nonempty_iff_eq_empty.mp hne)
    rw [hOu, preimage_univ]
    exact isLindelof_univ

private theorem tail_norm_tendsto_zero (x : ErdosSpace) :
    Tendsto (fun L ↦ ‖ErdosSpace.inclusion x -
      ErdosSpace.inclusion (ErdosSpace.initialSum (ErdosSpace.coordinate x) L)‖) atTop (𝓝 0) := by
  have h := (lp.hasSum_single (p := 2) (by norm_num) (ErdosSpace.inclusion x)).tendsto_sum_nat
  have hsub : Tendsto (fun L ↦ ErdosSpace.inclusion x -
      ∑ i ∈ Finset.range L, lp.single 2 i (ErdosSpace.inclusion x i)) atTop (𝓝 0) := by
    simpa only [sub_self] using (tendsto_const_nhds (x := ErdosSpace.inclusion x)).sub h
  have hnorm := hsub.norm
  simp only [norm_zero] at hnorm
  convert hnorm using 1
  ext L
  congr 2
  simp [ErdosSpace.initialSum, ErdosSpace.inclusion_sum, ErdosSpace.inclusion_single,
    ErdosSpace.coordinate_cast]

/-- Projection onto the first `L` coordinates cannot increase the `ℓ²` norm. -/
private theorem norm_prefix_le_norm (L : ℕ) (p q : lp (fun _ : ℕ ↦ ℝ) 2)
    (hp : ∀ k ≥ L, p k = 0) (v : lp (fun _ : ℕ ↦ ℝ) 2)
    (hv : ∀ k < L, v k = p k) :
    ‖p - (∑ i ∈ Finset.range L, lp.single 2 i (q i))‖ ≤ ‖v - q‖ := by
  have hp2 : (0 : ℝ) < (2 : ℝ≥0∞).toReal := by norm_num
  have hsq : ‖p - (∑ i ∈ Finset.range L, lp.single 2 i (q i))‖ ^ 2 ≤ ‖v - q‖ ^ 2 := by
    have h1 := lp.norm_rpow_eq_tsum hp2 (p - (∑ i ∈ Finset.range L, lp.single 2 i (q i)))
    have h2 := lp.norm_rpow_eq_tsum hp2 (v - q)
    simp only [ENNReal.toReal_ofNat, Real.rpow_two] at h1 h2
    rw [h1, h2]
    refine Summable.tsum_le_tsum (fun k ↦ ?_) ?_ ?_
    · by_cases hk : k < L
      · have hqL : (∑ i ∈ Finset.range L, lp.single 2 i (q i)) k = q k := by
          rw [lp.coeFn_sum, Finset.sum_apply]
          simp only [lp.single_apply, Finset.sum_pi_single, Finset.mem_range, hk, ↓reduceIte]
        change ‖p k - (∑ i ∈ Finset.range L, lp.single 2 i (q i)) k‖ ^ 2 ≤ ‖v k - q k‖ ^ 2
        rw [hqL, hv k hk]
      · have hqL : (∑ i ∈ Finset.range L, lp.single 2 i (q i)) k = 0 := by
          simp only [lp.coeFn_sum, Finset.sum_apply]
          refine Finset.sum_eq_zero fun i hi ↦ ?_
          have hiL : i < L := Finset.mem_range.mp hi
          simp only [lp.single_apply, ne_eq, show k ≠ i by omega, not_false_eq_true,
              Pi.single_eq_of_ne]
        change ‖p k - (∑ i ∈ Finset.range L, lp.single 2 i (q i)) k‖ ^ 2 ≤ ‖v k - q k‖ ^ 2
        rw [hp k (not_lt.mp hk), hqL, sub_zero, norm_zero, zero_pow (by norm_num)]
        positivity
    · simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using
        (lp.memℓp (p - (∑ i ∈ Finset.range L, lp.single 2 i (q i)))).summable hp2
    · simpa only [ENNReal.toReal_ofNat, Real.rpow_two] using (lp.memℓp (v - q)).summable hp2
  nlinarith [norm_nonneg (p - (∑ i ∈ Finset.range L, lp.single 2 i (q i))), norm_nonneg (v - q)]

/-- If `ball x₀ d₀` misses `F.cover`, every ball centre `F.q j` (`j ∈ F.I`) has
`F.δ j + d₀ ≤ ‖x₀ - F.q j‖`. -/
private theorem dist_ge_add_of_ball_disjoint (F : GoodFamily) {x₀ : ErdosSpace} {d₀ : ℝ}
    (hx₀ : x₀ ∉ F.cover) (hball : Metric.ball x₀ d₀ ⊆ F.coverᶜ)
    {j : ℕ} (hjI : j ∈ F.I) : F.δ j + d₀ ≤ ‖x₀ - F.q j‖ := by
  by_contra hlt; push Not at hlt
  have hpos : 0 < ‖x₀ - F.q j‖ := by
    rw [norm_pos_iff, sub_ne_zero]
    intro heq
    exact hx₀ (heq ▸ mem_iUnion.mpr ⟨⟨j, hjI⟩, Metric.mem_closedBall_self (F.hδ_pos j hjI).le⟩)
  have hlt' : ‖x₀ - F.q j‖ - F.δ j < d₀ := by linarith
  have hnn : 0 ≤ ‖x₀ - F.q j‖ - F.δ j := by
    have hnot : x₀ ∉ Metric.closedBall (F.q j) (F.δ j) := fun h ↦
      hx₀ (mem_iUnion.mpr ⟨⟨j, hjI⟩, h⟩)
    rw [Metric.mem_closedBall, dist_eq_norm] at hnot
    linarith
  have hgap : (‖x₀ - F.q j‖ - F.δ j) / ‖x₀ - F.q j‖ < min 1 (d₀ / ‖x₀ - F.q j‖) := by
    refine lt_min ?_ ?_
    · rw [div_lt_one hpos]; linarith [F.hδ_pos j hjI]
    · exact div_lt_div_of_pos_right hlt' hpos
  obtain ⟨θ, hθ1, hθ2⟩ := exists_rat_btwn hgap
  have hθ_nn : (0 : ℝ) ≤ (θ : ℝ) := le_trans (div_nonneg hnn hpos.le) hθ1.le
  have hθ_lt1 : (θ : ℝ) < 1 := lt_of_lt_of_le hθ2 (min_le_left _ _)
  have hθ_d0 : (θ : ℝ) * ‖x₀ - F.q j‖ < d₀ :=
    (lt_div_iff₀ hpos).mp (lt_of_lt_of_le hθ2 (min_le_right _ _))
  have h1mθ : (1 - (θ : ℝ)) * ‖x₀ - F.q j‖ < F.δ j := by
    have := (div_lt_iff₀ hpos).mp hθ1
    linarith
  let w : ErdosSpace :=
    ⟨(1 - (θ : ℝ)) • ErdosSpace.inclusion x₀ + (θ : ℝ) • ErdosSpace.inclusion (F.q j),
      fun k ↦ by
        obtain ⟨q₁, hq₁⟩ := x₀.property k
        obtain ⟨q₂, hq₂⟩ := (F.q j).property k
        refine ⟨(1 - θ) * q₁ + θ * q₂, ?_⟩
        have h1 : ErdosSpace.inclusion x₀ k = (q₁ : ℝ) := hq₁
        have h2 : ErdosSpace.inclusion (F.q j) k = (q₂ : ℝ) := hq₂
        change (1 - (θ : ℝ)) * ErdosSpace.inclusion x₀ k +
            (θ : ℝ) * ErdosSpace.inclusion (F.q j) k = _
        rw [h1, h2]; push_cast; ring⟩
  have hw_ball : w ∈ Metric.ball x₀ d₀ := by
    rw [Metric.mem_ball, ← ErdosSpace.isometry_inclusion.dist_eq, dist_eq_norm]
    have heq : ErdosSpace.inclusion w - ErdosSpace.inclusion x₀ =
        -((θ : ℝ) • (ErdosSpace.inclusion x₀ - ErdosSpace.inclusion (F.q j))) := by
      apply lp.ext; funext k
      change ((1 - (θ : ℝ)) * ErdosSpace.inclusion x₀ k +
          (θ : ℝ) * ErdosSpace.inclusion (F.q j) k) - ErdosSpace.inclusion x₀ k =
        -((θ : ℝ) * (ErdosSpace.inclusion x₀ k - ErdosSpace.inclusion (F.q j) k))
      ring
    rw [heq, norm_neg, norm_smul, Real.norm_eq_abs, abs_of_nonneg hθ_nn]
    exact hθ_d0
  have hw_cov : w ∈ Metric.closedBall (F.q j) (F.δ j) := by
    rw [Metric.mem_closedBall, ← ErdosSpace.isometry_inclusion.dist_eq, dist_eq_norm]
    have heq : ErdosSpace.inclusion w - ErdosSpace.inclusion (F.q j) =
        (1 - (θ : ℝ)) • (ErdosSpace.inclusion x₀ - ErdosSpace.inclusion (F.q j)) := by
      apply lp.ext; funext k
      change ((1 - (θ : ℝ)) * ErdosSpace.inclusion x₀ k +
          (θ : ℝ) * ErdosSpace.inclusion (F.q j) k) - ErdosSpace.inclusion (F.q j) k =
        (1 - (θ : ℝ)) * (ErdosSpace.inclusion x₀ k - ErdosSpace.inclusion (F.q j) k)
      ring
    rw [heq, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith)]
    exact h1mθ.le
  exact hball hw_ball (mem_iUnion.mpr ⟨⟨j, hjI⟩, hw_cov⟩)

open Classical in
/-- For any `GoodFamily` and dyadic scale `M'`, there is a cutoff `J` past which the tail radii
sum to `< 1 / (8 * 2^(M' + 1))`. -/
private theorem exists_tail_split (F : GoodFamily) (M' : ℕ) :
    ∃ J : ℕ, Summable (fun j : ℕ ↦ if J ≤ j ∧ j ∈ F.I then F.δ j else 0) ∧
      (∑' j : ℕ, if J ≤ j ∧ j ∈ F.I then F.δ j else 0) < 1 / (8 * (2 : ℝ) ^ (M' + 1)) := by
  classical
  let δExt : ℕ → ℝ := fun j ↦ if j ∈ F.I then F.δ j else 0
  have hδExt_nn : ∀ j, 0 ≤ δExt j := fun j ↦ by
    dsimp only [δExt]; split_ifs with h
    · exact (F.hδ_pos j h).le
    · exact le_rfl
  have hδExt_sum : Summable δExt := by
    have h1 : Summable (Function.extend (Subtype.val : F.I → ℕ) (fun j : F.I ↦ F.δ j.val)
        (fun _ ↦ (0 : ℝ))) := by
      rw [← Subtype.val_injective.summable_iff (fun k hk ↦ Function.extend_apply' _ _ k hk)]
      simpa only [Function.comp_def, Subtype.val_injective.extend_apply] using F.hδ_sum
    convert h1 using 1; ext j
    dsimp only [δExt]
    by_cases hj : j ∈ F.I
    · rw [ite_eq_left hj]
      exact (Subtype.val_injective.extend_apply (fun i : F.I ↦ F.δ i.val) (fun _ ↦ 0) ⟨j, hj⟩).symm
    · rw [ite_eq_right hj]
      refine (Function.extend_apply' (f := (Subtype.val : F.I → ℕ))
        (g := fun i : F.I ↦ F.δ i.val) (e' := fun _ ↦ (0 : ℝ)) j ?_).symm
      rintro ⟨⟨i, hi⟩, rfl⟩; exact hj hi
  have hε_tail : (0 : ℝ) < 1 / (8 * (2 : ℝ) ^ (M' + 1)) := by positivity
  obtain ⟨Sfin, hSfin⟩ := eventually_atTop.mp
    (hδExt_sum.hasSum (Metric.ball_mem_nhds (∑' i, δExt i) hε_tail))
  let J : ℕ := (Sfin.sup id) + 1
  have hfun_eq : (fun j : ℕ ↦ if J ≤ j ∧ j ∈ F.I then F.δ j else 0) =
      fun j : ℕ ↦ if J ≤ j then δExt j else 0 := by
    funext j; dsimp only [δExt]; split_ifs <;> tauto
  have htail_sum : Summable fun j : ℕ ↦ if J ≤ j then δExt j else 0 :=
    Summable.of_nonneg_of_le (fun i ↦ by split_ifs <;> [exact hδExt_nn i; exact le_rfl])
      (fun i ↦ by split_ifs <;> [exact le_rfl; exact hδExt_nn i]) hδExt_sum
  refine ⟨J, hfun_eq ▸ htail_sum, ?_⟩
  rw [hfun_eq]
  have hsubS : Sfin ⊆ Finset.range J := fun j hj ↦
    Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) hj))
  have hballJ := Metric.mem_ball.mp (hSfin (Finset.range J) hsubS)
  rw [Real.dist_eq, abs_lt] at hballJ
  have hsplit := hδExt_sum.sum_add_tsum_nat_add J
  have heq : (∑' k : ℕ, δExt (k + J)) = ∑' j : ℕ, if J ≤ j then δExt j else 0 := by
    have h1 : (fun k : ℕ ↦ if J ≤ k + J then δExt (k + J) else 0) = fun k ↦ δExt (k + J) := by
      funext k; exact ite_eq_left (by omega)
    rw [← h1]
    refine (add_left_injective J).tsum_eq (f := fun j : ℕ ↦ if J ≤ j then δExt j else 0)
      fun j hj ↦ ?_
    have hge : J ≤ j := by by_contra h; exact hj (ite_eq_right h)
    exact ⟨j - J, Nat.sub_add_cancel hge⟩
  rw [← heq]; linarith

open Classical in
/-- Choose an even-coordinate dyadic selector `a : ℕ → Bool` avoiding all tail balls `j ≥ J` of `F`
and every point of a countable coordinate set `T`. -/
private theorem exists_avoiding_bool_tail (F : GoodFamily) (T : Set (ℕ → ℚ)) (hTcnt : T.Countable)
    (L M' J : ℕ)
    (htail_sum : Summable fun j : ℕ ↦ if J ≤ j ∧ j ∈ F.I then F.δ j else 0)
    (htail_lt : (∑' j : ℕ, if J ≤ j ∧ j ∈ F.I then F.δ j else 0) <
      1 / (8 * (2 : ℝ) ^ (M' + 1))) :
    ∃ a : ℕ → Bool,
      (∀ (p : ErdosSpace) (hp : ∀ k ≥ L, ErdosSpace.inclusion p k = 0) (z : CompleteErdosSpace),
        (∀ j, J ≤ j → j ∈ F.I →
          spliceErdos L M' p hp a z ∉ Metric.closedBall (F.q j) (F.δ j)) ∧
        erdosCoordMap (spliceErdos L M' p hp a z) ∉ T) := by
  classical
  let δTail : ℕ → ℝ := fun j ↦ if J ≤ j ∧ j ∈ F.I then F.δ j else 0
  have hδTail_nn : ∀ j, 0 ≤ δTail j := fun j ↦ by
    dsimp only [δTail]; split_ifs with h
    · exact (F.hδ_pos j h.2).le
    · exact le_rfl
  obtain ⟨enumT, henumT⟩ : ∃ g : ℕ → Option (ℕ → ℚ), ∀ c ∈ T, ∃ n, g n = some c := by
    by_cases hTe : T.Nonempty
    · obtain ⟨f, hf⟩ := hTcnt.exists_eq_range hTe
      exact ⟨fun n ↦ some (f n), fun c hc ↦ by
        rw [hf] at hc; obtain ⟨n, rfl⟩ := hc; exact ⟨n, rfl⟩⟩
    · exact ⟨fun _ ↦ none, fun c hc ↦ (hTe ⟨c, hc⟩).elim⟩
  have hexK : ∀ j, J ≤ j → j ∈ F.I →
      ∃ K : ℕ, (1 / 2 : ℝ) ^ (K + M') ≤ 2 * F.δ j ∧
        ∀ i < K, 2 * F.δ j < (1 / 2 : ℝ) ^ (i + M') := fun j hjJ hjI ↦ by
    have hex : ∃ k : ℕ, (1 / 2 : ℝ) ^ (k + M') ≤ 2 * F.δ j := by
      obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < 2 * F.δ j by
        linarith [F.hδ_pos j hjI]) (by norm_num : (1 / 2 : ℝ) < 1)
      refine ⟨k, le_trans ?_ hk.le⟩
      exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
    exact ⟨Nat.find hex, Nat.find_spec hex, fun i hi ↦ not_le.mp (Nat.find_min hex hi)⟩
  let prefBall : ℕ → Option (List Bool) := fun j ↦
    if h : J ≤ j ∧ j ∈ F.I then
      let K := Classical.choose (hexK j h.1 h.2)
      some (List.ofFn fun i : Fin K ↦
        decide (F.δ j < |ErdosSpace.inclusion (F.q j) (L + 2 * i.val)|))
    else none
  let prefT : ℕ → Option (List Bool) := fun n ↦
    match enumT n with
    | none => none
    | some c => some (List.ofFn fun i : Fin (n + 3) ↦ decide (c (L + 2 * i.val) ≠ 0))
  let pref : ℕ → Option (List Bool) := fun k ↦
    if k % 2 = 0 then prefBall (k / 2) else prefT (k / 2)
  have hball_w_le : ∀ j, (match prefBall j with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length) ≤
      2 * (2 : ℝ) ^ M' * δTail j := fun j ↦ by
    by_cases h : J ≤ j ∧ j ∈ F.I
    · simp only [prefBall, dite_eq_left h, List.length_ofFn]
      have hK := (Classical.choose_spec (hexK j h.1 h.2)).1
      have hδe : δTail j = F.δ j := ite_eq_left h
      rw [hδe]
      rw [pow_add] at hK
      have h2m : (2 : ℝ) ^ M' * (1 / 2 : ℝ) ^ M' = 1 := by
        rw [one_div, inv_pow, mul_inv_cancel₀ (by positivity)]
      calc (1 / 2 : ℝ) ^ Classical.choose (hexK j h.1 h.2)
          = (2 : ℝ) ^ M' *
              ((1 / 2 : ℝ) ^ Classical.choose (hexK j h.1 h.2) * (1 / 2 : ℝ) ^ M') := by
            rw [mul_left_comm, h2m, mul_one]
        _ ≤ (2 : ℝ) ^ M' * (2 * F.δ j) := mul_le_mul_of_nonneg_left hK (by positivity)
        _ = 2 * (2 : ℝ) ^ M' * F.δ j := by ring
    · simp only [prefBall, dite_eq_right h]
      exact mul_nonneg (by positivity) (hδTail_nn j)
  have hsum_ball : Summable fun j : ℕ ↦ match prefBall j with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length :=
    Summable.of_nonneg_of_le (fun j ↦ by cases prefBall j <;> [exact le_rfl; positivity])
      hball_w_le (htail_sum.mul_left _)
  have htsum_ball_lt : (∑' j : ℕ, match prefBall j with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length) < 1 / 4 := by
    have hle := hsum_ball.tsum_le_tsum hball_w_le (htail_sum.mul_left _)
    rw [tsum_mul_left] at hle
    have hmul : 2 * (2 : ℝ) ^ M' * (1 / (8 * (2 : ℝ) ^ (M' + 1))) = 1 / 8 := by
      rw [pow_succ]; field_simp
    have hlt2 : 2 * (2 : ℝ) ^ M' * (∑' j : ℕ, δTail j) < 1 / 8 := by
      rw [← hmul]; exact mul_lt_mul_of_pos_left htail_lt (by positivity)
    linarith
  have hT_w_le : ∀ n, (match prefT n with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length) ≤ (1 / 2 : ℝ) ^ (n + 3) := fun n ↦ by
    dsimp only [prefT]; cases enumT n <;> [positivity; simp]
  have hsum_geom3 : Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 3) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).comp_injective (fun _ _ h ↦ by omega)
  have hsum_T : Summable fun n : ℕ ↦ match prefT n with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length :=
    Summable.of_nonneg_of_le (fun n ↦ by cases prefT n <;> [exact le_rfl; positivity])
      hT_w_le hsum_geom3
  have htsum_T_le : (∑' n : ℕ, match prefT n with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length) ≤ 1 / 4 := by
    refine (hsum_T.tsum_le_tsum hT_w_le hsum_geom3).trans ?_
    have h3 : (∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 3)) = (1 / 8 : ℝ) * ∑' n : ℕ, (1 / 2 : ℝ) ^ n := by
      rw [← tsum_mul_left]; congr 1; funext n; rw [pow_add]; ring
    rw [h3, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; norm_num
  let eNat : ℕ ⊕ ℕ ≃ ℕ :=
    { toFun := Sum.elim (fun n ↦ 2 * n) (fun n ↦ 2 * n + 1)
      invFun := fun k ↦ if k % 2 = 0 then Sum.inl (k / 2) else Sum.inr (k / 2)
      left_inv := by
        rintro (n | n); · simp only [Sum.elim_inl, Nat.mul_mod_right, ↓reduceIte, ne_eq,
            OfNat.ofNat_ne_zero, not_false_eq_true, mul_div_cancel_left₀]
        have h2 : (2 * n + 1) / 2 = n := by omega
        simp only [Sum.elim_inr, Nat.mul_add_mod_self_left, Nat.mod_succ, one_ne_zero, ↓reduceIte,
            h2]
      right_inv := fun k ↦ by by_cases h : k % 2 = 0 <;> simp [h] <;> omega }
  have hhas_pref : HasSum (fun k : ℕ ↦ match pref k with
      | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length)
      ((∑' n : ℕ, match prefBall n with | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length) +
       (∑' n : ℕ, match prefT n with | none => (0 : ℝ) | some s => (1 / 2 : ℝ) ^ s.length)) := by
    rw [← eNat.hasSum_iff]
    convert hasSum_sum_elim hsum_ball hsum_T using 1
    ext (n | n); · simp only [one_div, inv_pow, Equiv.coe_fn_mk, Function.comp_apply, Sum.elim_inl,
        Nat.mul_mod_right, ↓reduceIte, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
        mul_div_cancel_left₀, pref, eNat]
    have h2 : (2 * n + 1) / 2 = n := by omega
    simp only [one_div, inv_pow, Equiv.coe_fn_mk, Function.comp_apply, Sum.elim_inr,
        Nat.mul_add_mod_self_left, Nat.mod_succ, one_ne_zero, ↓reduceIte, h2, pref, eNat]
  obtain ⟨a, ha⟩ := exists_avoiding_prefixes pref hhas_pref.summable
    (by rw [hhas_pref.tsum_eq]; linarith)
  refine ⟨a, fun p hp z ↦ ?_⟩
  let φz := spliceErdos L M' p hp a z
  have hcoord : ∀ i : ℕ, ErdosSpace.inclusion φz (L + 2 * i) =
      if a i then (1 / 2 : ℝ) ^ (i + M') else 0 := fun i ↦ by
    change ErdosSpace.inclusion p (L + 2 * i) + evenTailFun L M' a (L + 2 * i) +
        oddShiftFun L z.val (L + 2 * i) = _
    have hp0 : ErdosSpace.inclusion p (L + 2 * i) = 0 := hp (L + 2 * i) (by omega)
    have h1 : L ≤ L + 2 * i ∧ (L + 2 * i - L) % 2 = 0 := ⟨by omega, by omega⟩
    have h2 : ¬ (L ≤ L + 2 * i ∧ (L + 2 * i - L) % 2 = 1) := by omega
    have hdiv : (L + 2 * i - L) / 2 = i := by omega
    simp only [hp0, zero_add, evenTailFun, ite_eq_left h1, oddShiftFun, ite_eq_right h2, add_zero,
      hdiv]
  refine ⟨fun j hjge hjI hjball ↦ ?_, fun hcT ↦ ?_⟩
  · rw [Metric.mem_closedBall, dist_eq_norm] at hjball
    have hpref_eq : pref (2 * j) = some (List.ofFn
        fun i : Fin (Classical.choose (hexK j hjge hjI)) ↦
          decide (F.δ j < |ErdosSpace.inclusion (F.q j) (L + 2 * i.val)|)) := by
      simp only [one_div, inv_pow, Fin.val_cast, Nat.mul_mod_right, ↓reduceIte, ne_eq,
          OfNat.ofNat_ne_zero, not_false_eq_true, mul_div_cancel_left₀, hjge, hjI, and_self,
          ↓reduceDIte, pref, prefBall]
    obtain ⟨i, hi_ne⟩ := ha (2 * j) _ hpref_eq
    have hi_lt : i.val < Classical.choose (hexK j hjge hjI) := by simpa only [one_div, inv_pow,
        Fin.val_cast, List.length_ofFn] using i.isLt
    have hgap := (Classical.choose_spec (hexK j hjge hjI)).2 i.val hi_lt
    have hcoord_le : |ErdosSpace.inclusion φz (L + 2 * i.val) -
        ErdosSpace.inclusion (F.q j) (L + 2 * i.val)| ≤ ‖φz - F.q j‖ := by
      have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
        (ErdosSpace.inclusion φz - ErdosSpace.inclusion (F.q j)) (L + 2 * i.val)
      change |ErdosSpace.inclusion φz (L + 2 * i.val) -
          ErdosSpace.inclusion (F.q j) (L + 2 * i.val)| ≤
        ‖ErdosSpace.inclusion φz - ErdosSpace.inclusion (F.q j)‖
      simpa only [lp.coeFn_sub, Pi.sub_apply, Real.norm_eq_abs] using h
    rw [hcoord i.val] at hcoord_le
    simp only [List.getElem_ofFn] at hi_ne
    cases hai : a i.val
    · simp only [hai, Bool.false_eq_true, ↓reduceIte, zero_sub, abs_neg] at hcoord_le
      have hlt_abs : F.δ j < |ErdosSpace.inclusion (F.q j) (L + 2 * i.val)| := by
        by_contra hle; exact hi_ne (by simp only [hai, hle, decide_false])
      linarith
    · simp only [hai, ↓reduceIte] at hcoord_le
      have hle_abs : |ErdosSpace.inclusion (F.q j) (L + 2 * i.val)| ≤ F.δ j := by
        by_contra hlt; exact hi_ne (by simp only [hai, not_le.mp hlt, decide_true])
      have hrev : (1 / 2 : ℝ) ^ (i.val + M') - |ErdosSpace.inclusion (F.q j) (L + 2 * i.val)| ≤
          |(1 / 2 : ℝ) ^ (i.val + M') - ErdosSpace.inclusion (F.q j) (L + 2 * i.val)| := by
        have := abs_sub_abs_le_abs_sub ((1 / 2 : ℝ) ^ (i.val + M'))
          (ErdosSpace.inclusion (F.q j) (L + 2 * i.val))
        rw [abs_of_nonneg (by positivity)] at this; exact this
      linarith
  · obtain ⟨n, hn⟩ := henumT _ hcT
    have h2 : (2 * n + 1) / 2 = n := by omega
    have hpref_eq : pref (2 * n + 1) = some (List.ofFn fun i : Fin (n + 3) ↦
        decide (erdosCoordMap φz (L + 2 * i.val) ≠ 0)) := by
      simp only [ne_eq, decide_not, List.ofFn_succ, Fin.coe_ofNat_eq_mod, Nat.zero_mod, mul_zero,
          add_zero, Fin.val_succ, zero_add, mul_one, Nat.reduceAdd, Nat.reduceMul,
          Nat.mul_add_mod_self_left, Nat.mod_succ, one_ne_zero, ↓reduceIte, h2, hn, Fin.val_cast,
          pref, prefT, φz]
    obtain ⟨i, hi_ne⟩ := ha (2 * n + 1) _ hpref_eq
    simp only [List.getElem_ofFn] at hi_ne
    have hcast : ((erdosCoordMap φz (L + 2 * i.val) : ℚ) : ℝ) =
        if a i.val then (1 / 2 : ℝ) ^ (i.val + M') else 0 := by
      rw [← hcoord i.val]; exact ErdosSpace.coordinate_cast φz (L + 2 * i.val)
    cases hai : a i.val
    · rw [hai, ite_eq_right (by decide)] at hcast
      exact hi_ne (by simp [hai, Rat.cast_eq_zero.mp hcast])
    · rw [hai, ite_eq_left rfl] at hcast
      have hqne : erdosCoordMap φz (L + 2 * i.val) ≠ 0 := fun h0 ↦ by
        rw [h0, Rat.cast_zero] at hcast
        linarith [show (0 : ℝ) < (1 / 2 : ℝ) ^ (i.val + M') by positivity]
      exact hi_ne (by simp only [ne_eq, hai, hqne, not_false_eq_true, decide_true])

/-- Every basic open neighbourhood `basicNhds F` of `∞` is connected. -/
theorem isPreconnected_basicNhds (F : GoodFamily) : IsPreconnected (basicNhds F) := by
  classical
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  rintro A B hAcl hBcl hsub hdisj
  have hinf : Space.infty ∈ A ∨ Space.infty ∈ B :=
    hsub (show Space.infty ∈ basicNhds F from trivial)
  suffices h : ∀ {A₁ B₁ : Set Space}, IsClosed A₁ → IsClosed B₁ →
      basicNhds F ⊆ A₁ ∪ B₁ → Disjoint (basicNhds F) (A₁ ∩ B₁) →
      Space.infty ∈ A₁ → basicNhds F ⊆ A₁ by
    have hdisj' : Disjoint (basicNhds F) (A ∩ B) := Set.disjoint_iff_inter_eq_empty.mpr hdisj
    rcases hinf with hA | hB
    · exact Or.inl (h hAcl hBcl hsub hdisj' hA)
    · exact Or.inr (h hBcl hAcl (by rwa [union_comm]) (by rwa [inter_comm]) hB)
  intro A₁ B₁ hA₁cl hB₁cl hcov hdisj₁ hinfA₁
  by_contra hnot
  obtain ⟨z₀, hz₀F, hz₀notA₁⟩ := not_subset.mp hnot
  have hz₀B₁ : z₀ ∈ B₁ := (hcov hz₀F).resolve_left hz₀notA₁
  have hA₁_open_nb : IsOpen (basicNhds F ∩ B₁ᶜ) := (isOpen_basicNhds F).inter hB₁cl.isOpen_compl
  have hinf_notB₁ : Space.infty ∉ B₁ := fun h ↦
    Set.disjoint_left.mp hdisj₁ (show Space.infty ∈ basicNhds F from trivial) ⟨hinfA₁, h⟩
  obtain ⟨F', hF'sub⟩ := hA₁_open_nb.2 ⟨trivial, hinf_notB₁⟩
  let O : Set ErdosSpace := F.coverᶜ
  have hO_open : IsOpen O := F.isClosed_cover.isOpen_compl
  let B_E : Set Erdos := Space.embed ⁻¹' (B₁ ∩ basicNhds F)
  have hBE_sub : B_E ⊆ projE ⁻¹' O := fun _ hy ↦ hy.2
  have hBE_open : IsOpen B_E := by
    have heq : B_E = Space.embed ⁻¹' (basicNhds F ∩ A₁ᶜ) := by
      ext y; exact ⟨fun ⟨hb, hf⟩ ↦ ⟨hf, fun ha ↦ Set.disjoint_left.mp hdisj₁ hf ⟨ha, hb⟩⟩,
        fun ⟨hf, hna⟩ ↦ ⟨(hcov hf).resolve_left hna, hf⟩⟩
    rw [heq]
    exact ((isOpen_basicNhds F).inter hA₁cl.isOpen_compl).preimage isOpenEmbedding_embed.continuous
  have hBE_compl_open : IsOpen (projE ⁻¹' O \ B_E) := by
    have heq : projE ⁻¹' O \ B_E = Space.embed ⁻¹' (basicNhds F ∩ B₁ᶜ) := by
      ext y; constructor
      · rintro ⟨hyO, hnot⟩; exact ⟨hyO, fun hyB₁ ↦ hnot ⟨hyB₁, hyO⟩⟩
      · rintro ⟨hyF, hyNotB₁⟩; exact ⟨hyF, fun h ↦ hyNotB₁ h.1⟩
    rw [heq]
    exact hA₁_open_nb.preimage isOpenEmbedding_embed.continuous
  have hBE_ne : B_E.Nonempty := by
    cases z₀ with
    | infty => exact (hz₀notA₁ hinfA₁).elim
    | embed y₀ => exact ⟨y₀, hz₀B₁, hz₀F⟩
  obtain ⟨T, hTcnt, W, hWcl, hWiff⟩ := SplitIter.relClopen_factors_off_countable ratSeqBasis
    erdosCoordMap erdosCoordMap_finite_fibres erdos_open_uncountable
    (isLindelof_preimage_open O hO_open) hBE_sub hBE_open hBE_compl_open
  have hdenseT := SplitIter.dense_preimage_compl_countable ratSeqBasis erdosCoordMap
    erdosCoordMap_finite_fibres erdos_open_uncountable hTcnt
  obtain ⟨y₁, hy₁BE, hy₁T⟩ := hdenseT.inter_open_nonempty B_E hBE_open hBE_ne
  let x₀ : ErdosSpace := projE y₁
  have hx₀O : x₀ ∈ O := hBE_sub hy₁BE
  have hx₀W : (⟨x₀, hx₀O, hy₁T⟩ : {b : ErdosSpace // b ∈ O ∧ erdosCoordMap b ∉ T}) ∈ W :=
    (hWiff y₁ hx₀O hy₁T).mp hy₁BE
  obtain ⟨U₀, hU₀_open, hU₀_eq⟩ := isOpen_induced_iff.mp hWcl.isOpen
  have hx₀U₀ : x₀ ∈ U₀ := show (⟨x₀, hx₀O, hy₁T⟩ : _) ∈ Subtype.val ⁻¹' U₀ from hU₀_eq.symm ▸ hx₀W
  obtain ⟨d₀, hd₀_pos, hball_d₀⟩ := Metric.isOpen_iff.mp (hO_open.inter hU₀_open) x₀ ⟨hx₀O, hx₀U₀⟩
  have hlim_p : Tendsto (fun M ↦ ErdosSpace.initialSum (ErdosSpace.coordinate x₀) M) atTop
      (𝓝 x₀) := by
    rw [ErdosSpace.isometry_inclusion.isEmbedding.tendsto_nhds_iff]
    simpa only [Function.comp_def, ErdosSpace.initialSum, ErdosSpace.inclusion_sum,
      ErdosSpace.inclusion_single, ErdosSpace.coordinate_cast] using
      (lp.hasSum_single (p := 2) (by norm_num) (ErdosSpace.inclusion x₀)).tendsto_sum_nat
  obtain ⟨M, hM⟩ := eventually_atTop.mp
    (hlim_p (Metric.ball_mem_nhds x₀ (by linarith : 0 < d₀ / 4)))
  let p : ErdosSpace := ErdosSpace.initialSum (ErdosSpace.coordinate x₀) M
  have hp_dist : dist p x₀ < d₀ / 4 := Metric.mem_ball.mp (hM M le_rfl)
  have hp_supp : ∀ k ≥ M, ErdosSpace.inclusion p k = 0 := fun k hk ↦ by
    simp only [p, ErdosSpace.initialSum, ErdosSpace.inclusion_sum, ErdosSpace.inclusion_single,
      lp.coeFn_sum, Finset.sum_apply]
    exact Finset.sum_eq_zero fun i hi ↦ by
      simp [lp.single_apply, show k ≠ i by have := Finset.mem_range.mp hi; omega]
  obtain ⟨M', hM'⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < d₀ / 8 by linarith)
    (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨J, htail_sum, htail_lt⟩ := exists_tail_split F M'
  have htail_J : ∀ j ∈ Finset.range J, ∃ L₀ : ℕ, ∀ L ≥ L₀,
      ‖ErdosSpace.inclusion (F.q j) -
        ErdosSpace.inclusion (ErdosSpace.initialSum (ErdosSpace.coordinate (F.q j)) L)‖ <
          d₀ / 4 := fun j _ ↦ by
    obtain ⟨L₀, hL₀⟩ := eventually_atTop.mp
      ((tail_norm_tendsto_zero (F.q j)) (Metric.ball_mem_nhds 0 (by linarith : 0 < d₀ / 4)))
    exact ⟨L₀, fun L hL ↦ by
      have h := Metric.mem_ball.mp (hL₀ L hL)
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg (norm_nonneg _)] at h⟩
  choose L₀ hL₀ using htail_J
  let L : ℕ := max M ((Finset.range J).attach.sup fun j ↦ L₀ j.val j.property)
  have hp_supp_L : ∀ k ≥ L, ErdosSpace.inclusion p k = 0 :=
    fun k hk ↦ hp_supp k ((le_max_left _ _).trans hk)
  have htail_L : ∀ j < J, ‖ErdosSpace.inclusion (F.q j) -
      ErdosSpace.inclusion (ErdosSpace.initialSum (ErdosSpace.coordinate (F.q j)) L)‖ <
        d₀ / 4 := fun j hj ↦
    hL₀ j (Finset.mem_range.mpr hj) L ((Finset.le_sup (f := fun i : {i // i ∈ Finset.range J} ↦
      L₀ i.val i.property) (Finset.mem_attach _ ⟨j, Finset.mem_range.mpr hj⟩)).trans
      (le_max_right _ _))
  obtain ⟨a, ha_avoid⟩ := exists_avoiding_bool_tail F T hTcnt L M' J htail_sum htail_lt
  let φ : CompleteErdosSpace → ErdosSpace := spliceErdos L M' p hp_supp_L a
  have hφ_prefix : ∀ z, ∀ k < L, ErdosSpace.inclusion (φ z) k = ErdosSpace.inclusion p k := by
    intro z k hk
    change ErdosSpace.inclusion p k + evenTailFun L M' a k + oddShiftFun L z.val k = _
    have h1 : ¬ (L ≤ k ∧ (k - L) % 2 = 0) := by omega
    have h2 : ¬ (L ≤ k ∧ (k - L) % 2 = 1) := by omega
    simp only [evenTailFun, h1, ↓reduceIte, add_zero, oddShiftFun, h2]
  have hφ_O : ∀ z, φ z ∈ O := fun z hmem ↦ by
    obtain ⟨⟨j, hjI⟩, hjball⟩ := mem_iUnion.mp hmem
    by_cases hjJ : j < J
    · rw [Metric.mem_closedBall, dist_eq_norm] at hjball
      have hx0_far := dist_ge_add_of_ball_disjoint F hx₀O (hball_d₀.trans inter_subset_left) hjI
      have htri : ‖x₀ - F.q j‖ ≤ ‖x₀ - p‖ + ‖p - F.q j‖ := by
        simpa only [sub_add_sub_cancel] using norm_add_le (x₀ - p) (p - F.q j)
      have hpx : ‖x₀ - p‖ < d₀ / 4 := by rw [← dist_eq_norm, dist_comm]; exact hp_dist
      let qjL := ErdosSpace.initialSum (ErdosSpace.coordinate (F.q j)) L
      have hqL_eq : ErdosSpace.inclusion qjL =
          ∑ i ∈ Finset.range L, lp.single 2 i (ErdosSpace.inclusion (F.q j) i) := by
        simp [qjL, ErdosSpace.initialSum, ErdosSpace.inclusion_sum, ErdosSpace.inclusion_single,
          ErdosSpace.coordinate_cast]
      have hpref_le := norm_prefix_le_norm L (ErdosSpace.inclusion p)
        (ErdosSpace.inclusion (F.q j)) hp_supp_L (ErdosSpace.inclusion (φ z)) (hφ_prefix z)
      rw [← hqL_eq] at hpref_le
      have htri2 : ‖ErdosSpace.inclusion p - ErdosSpace.inclusion (F.q j)‖ ≤
          ‖ErdosSpace.inclusion p - ErdosSpace.inclusion qjL‖ +
            ‖ErdosSpace.inclusion qjL - ErdosSpace.inclusion (F.q j)‖ := by
        simpa only [sub_add_sub_cancel] using
          norm_add_le (ErdosSpace.inclusion p - ErdosSpace.inclusion qjL)
            (ErdosSpace.inclusion qjL - ErdosSpace.inclusion (F.q j))
      have htail_sym : ‖ErdosSpace.inclusion qjL - ErdosSpace.inclusion (F.q j)‖ < d₀ / 4 := by
        rw [norm_sub_rev]; exact htail_L j hjJ
      linarith [show ‖ErdosSpace.inclusion p - ErdosSpace.inclusion (F.q j)‖ = ‖p - F.q j‖ from rfl,
        show ‖ErdosSpace.inclusion (φ z) - ErdosSpace.inclusion (F.q j)‖ = ‖φ z - F.q j‖ from rfl]
    · exact (ha_avoid p hp_supp_L z).1 j (not_lt.mp hjJ) hjI hjball
  have hφ_T : ∀ z, erdosCoordMap (φ z) ∉ T := fun z ↦ (ha_avoid p hp_supp_L z).2
  let ψ : CompleteErdosSpace → {b : ErdosSpace // b ∈ O ∧ erdosCoordMap b ∉ T} :=
    fun z ↦ ⟨φ z, hφ_O z, hφ_T z⟩
  have hψ_cont : Continuous ψ :=
    (isometry_spliceErdos L M' p hp_supp_L a).continuous.subtype_mk _
  let W₀ : Set CompleteErdosSpace := ψ ⁻¹' W
  have hW₀_clopen : IsClopen W₀ := hWcl.preimage hψ_cont
  have h0_mem : (0 : CompleteErdosSpace) ∈ W₀ := by
    change ψ 0 ∈ W
    rw [← hU₀_eq]
    refine (hball_d₀ ?_).2
    rw [Metric.mem_ball]
    have hdist0 : dist (φ 0) p = ‖evenTail L M' a‖ := by
      rw [← ErdosSpace.isometry_inclusion.dist_eq, dist_eq_norm]
      change ‖(ErdosSpace.inclusion p + evenTail L M' a + oddShift L 0) -
        ErdosSpace.inclusion p‖ = ‖evenTail L M' a‖
      rw [oddShift_zero, add_zero, add_sub_cancel_left]
    calc dist (φ 0) x₀ ≤ dist (φ 0) p + dist p x₀ := dist_triangle _ _ _
      _ = ‖evenTail L M' a‖ + dist p x₀ := by rw [hdist0]
      _ ≤ 2 * (1 / 2 : ℝ) ^ M' + dist p x₀ := add_le_add (norm_evenTail_le L M' a) le_rfl
      _ < d₀ / 4 + d₀ / 4 := by linarith
      _ < d₀ := by linarith
  have hW₀_norm : ∀ z ∈ W₀, ‖φ z‖ ∈ (fun x : ErdosSpace ↦ ‖x‖) '' F'.cover := fun z hz ↦ by
    obtain ⟨y, hyproj⟩ := SplitIter.proj_surjective ratSeqBasis erdosCoordMap
      erdosCoordMap_finite_fibres erdos_open_uncountable (φ z)
    have hyO : projE y ∈ O := hyproj ▸ hφ_O z
    have hyT : erdosCoordMap (projE y) ∉ T := hyproj ▸ hφ_T z
    have hyBE : y ∈ B_E := (hWiff y hyO hyT).mpr (by
      have heq : (⟨projE y, hyO, hyT⟩ : {b : ErdosSpace // b ∈ O ∧ erdosCoordMap b ∉ T}) = ψ z :=
        Subtype.ext hyproj
      exact heq.symm ▸ hz)
    have hyF' : projE y ∈ F'.cover := by
      by_contra hnot
      exact (hF'sub (show Space.embed y ∈ basicNhds F' from hnot)).2 hyBE.1
    exact ⟨φ z, hyproj ▸ hyF', rfl⟩
  obtain ⟨R, hRgt, hRnot⟩ : ∃ R : ℝ, ‖φ 0‖ < R ∧ R ∉ (fun x : ErdosSpace ↦ ‖x‖) '' F'.cover := by
    by_contra hall; push Not at hall
    have hinf : volume (Ioi ‖φ 0‖) ≤ volume ((fun x : ErdosSpace ↦ ‖x‖) '' F'.cover) :=
      measure_mono fun r hr ↦ hall r hr
    rw [Real.volume_Ioi] at hinf
    exact not_lt_of_ge hinf F'.measure_norm_image_lt_top
  let WL : Set CompleteErdosSpace := W₀ ∩ {z | ‖φ z‖ < R}
  have hfnorm_cont : Continuous fun z : CompleteErdosSpace ↦ ‖φ z‖ :=
    continuous_norm.comp (isometry_spliceErdos L M' p hp_supp_L a).continuous
  have hWL_open : IsOpen WL := hW₀_clopen.isOpen.inter (isOpen_Iio.preimage hfnorm_cont)
  have hWL_eq : WL = W₀ ∩ {z | ‖φ z‖ ≤ R} := by
    ext z; constructor
    · rintro ⟨hz, hlt⟩; exact ⟨hz, show ‖φ z‖ ≤ R from le_of_lt hlt⟩
    · rintro ⟨hz, hle⟩
      refine ⟨hz, show ‖φ z‖ < R from lt_of_le_of_ne hle fun heq ↦ ?_⟩
      exact hRnot (by rw [← heq]; exact hW₀_norm z hz)
  have hWL_closed : IsClosed WL := by
    rw [hWL_eq]
    exact hW₀_clopen.isClosed.inter (isClosed_Iic.preimage hfnorm_cont)
  refine CompleteErdosSpace.not_clopen_bounded_zero ⟨hWL_closed, hWL_open⟩ ⟨h0_mem, hRgt⟩
    (R + ‖p‖ + 2 * (1 / 2 : ℝ) ^ M') fun z hz ↦ ?_
  have hlt_R : ‖φ z‖ < R := hz.2
  change ‖z.val‖ ≤ R + ‖p‖ + 2 * (1 / 2 : ℝ) ^ M'
  rw [← norm_oddShift L z.val]
  have heq : oddShift L z.val =
      ErdosSpace.inclusion (φ z) - (ErdosSpace.inclusion p + evenTail L M' a) := by
    change oddShift L z.val =
      (ErdosSpace.inclusion p + evenTail L M' a + oddShift L z.val) -
        (ErdosSpace.inclusion p + evenTail L M' a)
    abel
  rw [heq]
  have h1 : ‖ErdosSpace.inclusion (φ z)‖ = ‖φ z‖ ∧ ‖ErdosSpace.inclusion p‖ = ‖p‖ := ⟨rfl, rfl⟩
  linarith [h1.1, h1.2, norm_sub_le (ErdosSpace.inclusion (φ z))
    (ErdosSpace.inclusion p + evenTail L M' a),
    norm_add_le (ErdosSpace.inclusion p) (evenTail L M' a), norm_evenTail_le L M' a]

instance : PreconnectedSpace Space := by
  have huniv : (Set.univ : Set Space) = basicNhds GoodFamily.empty := by
    ext z; cases z <;> simp [basicNhds]
  exact ⟨huniv ▸ isPreconnected_basicNhds GoodFamily.empty⟩

instance : ConnectedSpace Space := ConnectedSpace.mk inferInstance

/-- Every open neighbourhood of `∞` contains a connected open neighbourhood of `∞`. -/
theorem exists_connected_nhds_infty {U : Set Space} (hU : U ∈ 𝓝 Space.infty) :
    ∃ V : Set Space, IsOpen V ∧ Space.infty ∈ V ∧ IsPreconnected V ∧ V ⊆ U := by
  obtain ⟨W, hWU, hWo, hinfW⟩ := mem_nhds_iff.mp hU
  obtain ⟨F, hFsub⟩ := hWo.2 hinfW
  exact ⟨basicNhds F, isOpen_basicNhds F, trivial, isPreconnected_basicNhds F, hFsub.trans hWU⟩

theorem isTotallyDisconnected_compl_infty :
    IsTotallyDisconnected ({Space.infty}ᶜ : Set Space) := by
  have hrange : ({Space.infty}ᶜ : Set Space) = range Space.embed := by
    ext z; cases z <;> simp
  rw [hrange]
  exact isOpenEmbedding_embed.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

theorem containsBetaNat : ContainsBetaNat Space := by
  obtain ⟨e, he⟩ := Erdos.containsBetaNat.out
  exact ⟨⟨_, isOpenEmbedding_embed.isEmbedding.comp he⟩⟩

theorem card_le : #Space ≤ 2 ^ 𝔠 := by
  have h1 : #Space ≤ #(Option Erdos) :=
    Cardinal.mk_le_of_surjective (f := Option.elim' Space.infty Space.embed) fun z ↦ by
      cases z with
      | infty => exact ⟨none, rfl⟩
      | embed y => exact ⟨some y, rfl⟩
  rw [Cardinal.mk_option] at h1
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  exact h1.trans ((add_le_add Erdos.card_le (Cardinal.one_le_aleph0.trans hinf)).trans_eq
    (Cardinal.add_eq_self hinf))

theorem isMeagre_univ : IsMeagre (Set.univ : Set Space) := by
  have huniv : (Set.univ : Set Space) = Space.embed '' Set.univ ∪ {.infty} := by
    ext z; cases z <;> simp
  rw [huniv]
  refine (isOpenEmbedding_embed.isInducing.isMeagre_image Erdos.isMeagre_univ).union ?_
  refine IsNowhereDense.isMeagre ?_
  rw [isClosed_singleton.isNowhereDense_iff]
  apply eq_empty_of_forall_notMem
  intro z hz
  have hzeq : z = .infty := interior_subset hz
  subst hzeq
  have ho : IsOpen ({Space.infty} : Set Space) := by
    convert isOpen_interior (s := ({Space.infty} : Set Space))
    ext w; constructor
    · rintro rfl; exact hz
    · exact fun h ↦ interior_subset h
  have hu := (isClopen_iff.mp ⟨isClosed_singleton, ho⟩).resolve_left
    (singleton_nonempty _).ne_empty
  exact nontrivial_univ.not_subset_singleton (subset_of_eq hu.symm)

end TopologyByExample.TameDispersion
