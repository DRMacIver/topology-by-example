/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.PushoutI
public import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Group
import Mathlib.Tactic.Push

/-!
# Free subgroups and torsion in amalgamated products

Let `P = Monoid.PushoutI φ` be the amalgamated product of groups `G i` over a group `H`, with
every `φ i : H →* G i` injective. Building on Mathlib's normal form for `P`
(`Monoid.PushoutI.Reduced.eq_empty_of_mem_range`), this file proves two standard facts.

* `PushoutI.lift_comp_injective`: if `f i : M i →* G i` are injective homomorphisms whose ranges
  meet the range of `φ i` trivially, then the induced map from the free product of the `M i` into
  `P` is injective: the images generate their free product.
* `PushoutI.isMulTorsionFree`: if every factor is torsion-free (and there is at least one factor),
  so is `P`. The proof is the usual cyclic-reduction argument: every element of `P` is conjugate
  either into a factor or to the product of a reduced word whose first and last letters lie in
  different factors, and the powers of such a word are again reduced and nonempty. This is the
  argument for the torsion theorem for free products with amalgamation (Lyndon–Schupp,
  *Combinatorial Group Theory*, Ch. IV, §2, Theorem 2.7): every element of finite order is
  conjugate into a factor.

Words are handled as lists of letters `Σ i, G i`, with `IsReducedList φ l` saying that no letter
lies in the image of `H` and that adjacent letters come from different factors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupTheory.PushoutI

open Monoid Monoid.PushoutI Function

variable {ι : Type*} {G : ι → Type*} {H : Type*} [∀ i, Group (G i)] [Group H]
  {φ : ∀ i, H →* G i}

variable (φ) in
/-- A list of letters is *reduced* when no letter lies in the image of the base group and
adjacent letters come from different factors. -/
structure IsReducedList (l : List (Σ i, G i)) : Prop where
  not_mem_range : ∀ p ∈ l, p.2 ∉ (φ p.1).range
  isChain : (l.map Sigma.fst).IsChain (· ≠ ·)

/-- The product in the amalgamated product of a list of letters. -/
def listProd (l : List (Σ i, G i)) : PushoutI φ :=
  (l.map fun p => of p.1 p.2).prod

@[simp]
theorem listProd_nil : listProd (φ := φ) [] = 1 := rfl

@[simp]
theorem listProd_cons (p : Σ i, G i) (l : List (Σ i, G i)) :
    listProd (φ := φ) (p :: l) = of p.1 p.2 * listProd l := by
  simp [listProd]

@[simp]
theorem listProd_append (l l' : List (Σ i, G i)) :
    listProd (φ := φ) (l ++ l') = listProd l * listProd l' := by
  simp [listProd]

/-- A nonempty reduced list does not multiply out to an element of the base group. -/
theorem IsReducedList.listProd_not_mem_range (hφ : ∀ i, Injective (φ i))
    {l : List (Σ i, G i)} (hl : IsReducedList φ l) (hne : l ≠ []) :
    listProd (φ := φ) l ∉ (base φ).range := by
  intro hmem
  let w : CoprodI.Word G :=
    ⟨l, fun p hp h1 => hl.not_mem_range p hp (by rw [h1]; exact one_mem _),
      (List.isChain_map _).1 hl.isChain⟩
  have hw : Reduced φ w := hl.not_mem_range
  have hprod : ofCoprodI w.prod = listProd (φ := φ) l := by
    simp [w, CoprodI.Word.prod, listProd, map_list_prod, Function.comp_def]
  have := hw.eq_empty_of_mem_range hφ (hprod ▸ hmem)
  exact hne (congrArg CoprodI.Word.toList this)

theorem IsReducedList.listProd_ne_one (hφ : ∀ i, Injective (φ i))
    {l : List (Σ i, G i)} (hl : IsReducedList φ l) (hne : l ≠ []) :
    listProd (φ := φ) l ≠ 1 := fun h =>
  hl.listProd_not_mem_range hφ hne ⟨1, by rw [map_one, h]⟩

/-! ### Free subgroups -/

/-- If `f i : M i →* G i` are injective and the range of each `f i` meets the range of `φ i`
trivially, then the free product of the `M i` embeds in the amalgamated product. -/
theorem lift_comp_injective {M : ι → Type*} [∀ i, Group (M i)] (f : ∀ i, M i →* G i)
    (hφ : ∀ i, Injective (φ i)) (hf : ∀ i, Injective (f i))
    (hdisj : ∀ i, (f i).range ⊓ (φ i).range = ⊥) :
    Injective (CoprodI.lift fun i => (of (φ := φ) i).comp (f i)) := by
  classical
  rw [injective_iff_map_eq_one]
  intro x hx
  set w := CoprodI.Word.equiv x
  have hxw : x = w.prod := (CoprodI.Word.equiv.symm_apply_apply x).symm
  let l : List (Σ i, G i) := w.toList.map fun p => ⟨p.1, f p.1 p.2⟩
  have hl : IsReducedList φ l := by
    refine ⟨?_, ?_⟩
    · simp only [l, List.mem_map]
      rintro _ ⟨p, hp, rfl⟩ hmem
      have : f p.1 p.2 ∈ (f p.1).range ⊓ (φ p.1).range := ⟨⟨_, rfl⟩, hmem⟩
      rw [hdisj, Subgroup.mem_bot, ← map_one (f p.1)] at this
      exact w.ne_one p hp (hf _ this)
    · simpa [l, Function.comp_def] using (List.isChain_map Sigma.fst).2 w.chain_ne
  have hprod : CoprodI.lift (fun i => (of (φ := φ) i).comp (f i)) w.prod = listProd l := by
    simp [l, CoprodI.Word.prod, listProd, map_list_prod, Function.comp_def]
  by_contra hne
  have hlne : l ≠ [] := by
    intro hl0
    simp only [l, List.map_eq_nil_iff] at hl0
    apply hne
    rw [hxw, CoprodI.Word.prod, hl0, List.map_nil, List.prod_nil]
  exact hl.listProd_ne_one hφ hlne (by rw [← hprod, ← hxw, hx])

/-! ### Torsion -/

/-- The powers of a cyclically reduced list are reduced and nonempty, so it has infinite order. -/
theorem listProd_pow_ne_one (hφ : ∀ i, Injective (φ i)) {p q : Σ i, G i}
    {m : List (Σ i, G i)} (hl : IsReducedList φ (p :: (m ++ [q]))) (hpq : p.1 ≠ q.1) {N : ℕ}
    (hN : N ≠ 0) : listProd (φ := φ) (p :: (m ++ [q])) ^ N ≠ 1 := by
  set l := p :: (m ++ [q]) with hl_def
  let L := (List.replicate N l).flatten
  have hprod : ∀ N, listProd (φ := φ) (List.replicate N l).flatten = listProd l ^ N := by
    intro N
    induction N with
    | zero => simp
    | succ N ih => rw [List.replicate_succ, List.flatten_cons, listProd_append, ih, pow_succ']
  have hfst : ∀ N, ((List.replicate (N + 1) l).flatten.map Sigma.fst).IsChain (· ≠ ·) := by
    intro N
    induction N with
    | zero => simpa using hl.isChain
    | succ N ih =>
      rw [List.replicate_succ, List.flatten_cons, List.map_append, List.isChain_append]
      refine ⟨hl.isChain, ih, ?_⟩
      intro x hx y hy
      rw [List.replicate_succ, List.flatten_cons, List.map_append, List.head?_append] at hy
      simp only [hl_def, List.map_cons, List.head?_cons, Option.some_or, Option.mem_def,
        Option.some.injEq] at hy
      simp only [hl_def, List.map_cons, List.map_append, List.map_nil, ← List.cons_append,
        List.getLast?_append, List.getLast?_singleton, Option.some_or, Option.mem_def,
        Option.some.injEq] at hx
      rw [← hx, ← hy]
      exact hpq.symm
  obtain ⟨N, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hN
  rw [← hprod]
  refine IsReducedList.listProd_ne_one hφ ⟨?_, hfst N⟩ ?_
  · intro r hr
    simp only [List.mem_flatten, List.mem_replicate] at hr
    obtain ⟨_, ⟨-, rfl⟩, hr⟩ := hr
    exact hl.not_mem_range r hr
  · simp [List.replicate_succ, hl_def]

theorem not_mem_range_of_mul_mem {i : ι} {x : G i} (hx : x ∉ (φ i).range) (h : H) :
    φ i h * x ∉ (φ i).range ∧ x * φ i h ∉ (φ i).range := by
  refine ⟨fun hm => hx ?_, fun hm => hx ?_⟩
  · have := mul_mem (inv_mem (⟨h, rfl⟩ : φ i h ∈ (φ i).range)) hm
    rwa [inv_mul_cancel_left] at this
  · have := mul_mem hm (inv_mem (⟨h, rfl⟩ : φ i h ∈ (φ i).range))
    rwa [mul_inv_cancel_right] at this

/-- Every element of the amalgamated product lies in a factor or is the product of a reduced list
of length at least two. -/
theorem mem_factor_or_exists_reducedList [Nonempty ι] (hφ : ∀ i, Injective (φ i))
    (g : PushoutI φ) :
    (∃ i x, g = of i x) ∨
      ∃ l : List (Σ i, G i), IsReducedList φ l ∧ 2 ≤ l.length ∧ g = listProd l := by
  classical
  obtain ⟨d⟩ := NormalWord.transversal_nonempty φ hφ
  set w := NormalWord.equiv (d := d) g
  have hg : g = base φ w.head * listProd w.toList := by
    have : (NormalWord.equiv (d := d)).symm w = g := (NormalWord.equiv (d := d)).symm_apply_apply g
    rw [← this]
    change w.prod = _
    simp [NormalWord.prod, CoprodI.Word.prod, listProd, map_list_prod, Function.comp_def]
  have hnot : ∀ p ∈ w.toList, p.2 ∉ (φ p.1).range := by
    intro p hp hmem
    apply w.ne_one p hp
    have hset : p.2 ∈ d.set p.1 := w.normalized p.1 p.2 hp
    have hc := (d.compl p.1).1 (a₁ := (⟨p.2, hmem⟩, ⟨1, d.one_mem p.1⟩))
      (a₂ := (⟨1, one_mem _⟩, ⟨p.2, hset⟩)) (by simp)
    simpa using congrArg (fun z => (z.1 : G p.1)) hc
  have hchain : (w.toList.map Sigma.fst).IsChain (· ≠ ·) :=
    (List.isChain_map Sigma.fst).2 w.chain_ne
  rcases hw : w.toList with _ | ⟨p, _ | ⟨q, r⟩⟩
  · left
    obtain ⟨i⟩ := ‹Nonempty ι›
    exact ⟨i, φ i w.head, by rw [hg, hw, listProd_nil, mul_one, of_apply_eq_base]⟩
  · left
    refine ⟨p.1, φ p.1 w.head * p.2, ?_⟩
    rw [hg, hw, listProd_cons, listProd_nil, mul_one, map_mul, of_apply_eq_base]
  · right
    refine ⟨⟨p.1, φ p.1 w.head * p.2⟩ :: q :: r, ⟨?_, ?_⟩, by simp, ?_⟩
    · rintro x (_ | ⟨_, hx⟩)
      · exact (not_mem_range_of_mul_mem (hnot p (by simp [hw])) _).1
      · exact hnot x (by rw [hw]; exact List.mem_cons_of_mem _ hx)
    · simpa [hw] using hchain
    · rw [hg, hw]
      simp only [listProd_cons, map_mul, of_apply_eq_base, mul_assoc]

/-- Cyclic reduction: every product of a reduced list of length at least two is conjugate into a
factor or to the product of a reduced list whose first and last letters lie in different
factors. -/
theorem exists_conj_cyclicallyReduced :
    ∀ n, ∀ l : List (Σ i, G i), l.length = n → IsReducedList φ l → 2 ≤ n →
      ∃ c : PushoutI φ, (∃ i x, c * listProd l * c⁻¹ = of i x) ∨
        ∃ p q m, IsReducedList φ (p :: (m ++ [q])) ∧ p.1 ≠ q.1 ∧
          c * listProd l * c⁻¹ = listProd (p :: (m ++ [q])) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro l hlen hl hn
  rcases l with _ | ⟨p, t⟩
  · simp at hlen; omega
  rcases List.eq_nil_or_concat t with rfl | ⟨m, q, rfl⟩
  · simp at hlen; omega
  rw [List.concat_eq_append] at hl hlen ⊢
  by_cases hpq : p.1 ≠ q.1
  · exact ⟨1, Or.inr ⟨p, q, m, hl, hpq, by simp⟩⟩
  push Not at hpq
  obtain ⟨i, x⟩ := p
  obtain ⟨j, y⟩ := q
  simp only at hpq
  subst hpq
  have hchain := hl.isChain
  simp only [List.map_cons, List.map_append, List.map_nil] at hchain
  have hnot := hl.not_mem_range
  rcases m with _ | ⟨r0, m1⟩
  · simp at hchain
  have hr0 : i ≠ r0.1 := by
    simp only [List.cons_append, List.map_cons, List.isChain_cons_cons] at hchain
    exact hchain.1
  have htail := hchain.tail
  simp only [List.tail_cons] at htail
  have hconj : (of (φ := φ) i x)⁻¹ * listProd (⟨i, x⟩ :: (r0 :: m1 ++ [⟨i, y⟩])) *
      (of (φ := φ) i x)⁻¹⁻¹ = listProd (r0 :: m1) * of i (y * x) := by
    simp only [listProd_cons, listProd_append, listProd_nil, map_mul, inv_inv]
    group
  by_cases hz : y * x ∈ (φ i).range
  · obtain ⟨h, hh⟩ := hz
    -- absorb the base element into the last letter of `r0 :: m1`
    obtain ⟨m', ⟨k, z⟩, hm'⟩ : ∃ m' r, r0 :: m1 = m' ++ [r] := by
      rcases List.eq_nil_or_concat (r0 :: m1) with h0 | ⟨m', r, h1⟩
      · simp at h0
      · exact ⟨m', r, by simpa using h1⟩
    have hnotm : ∀ r ∈ m' ++ [⟨k, z⟩], r.2 ∉ (φ r.1).range := by
      rw [← hm']
      exact fun r hr => hnot r (List.mem_cons_of_mem _ (List.mem_append_left _ hr))
    have hz' : z ∉ (φ k).range := hnotm ⟨k, z⟩ (by simp)
    set l' : List (Σ i, G i) := m' ++ [⟨k, z * φ k h⟩] with hl'
    have hl'red : IsReducedList φ l' := by
      refine ⟨?_, ?_⟩
      · intro r hr
        rcases List.mem_append.1 hr with hr | hr
        · exact hnotm r (List.mem_append_left _ hr)
        · simp only [List.mem_singleton] at hr
          subst hr
          exact (not_mem_range_of_mul_mem hz' h).2
      · have : (l'.map Sigma.fst) = ((r0 :: m1).map Sigma.fst) := by simp [hl', hm']
        rw [this]
        exact (List.isChain_append.1 htail).1
    have hprod : (of (φ := φ) i x)⁻¹ * listProd (⟨i, x⟩ :: (r0 :: m1 ++ [⟨i, y⟩])) *
        (of (φ := φ) i x)⁻¹⁻¹ = listProd l' := by
      rw [hconj, hm', ← hh, of_apply_eq_base, hl']
      simp only [listProd_append, listProd_cons, listProd_nil, mul_one, map_mul,
        of_apply_eq_base, mul_assoc]
    have hlen' : l'.length + 2 = n := by
      rw [← hlen]
      have := congrArg List.length hm'
      simp [hl'] at this ⊢
      omega
    rcases m' with _ | ⟨r1, m''⟩
    · exact ⟨_, Or.inl ⟨k, z * φ k h, by rw [hprod, hl']; simp⟩⟩
    · obtain ⟨c, hc⟩ := ih l'.length (by omega) l' rfl hl'red (by simp [hl'])
      refine ⟨c * (of (φ := φ) i x)⁻¹, ?_⟩
      have : c * (of (φ := φ) i x)⁻¹ * listProd (⟨i, x⟩ :: (r0 :: m1 ++ [⟨i, y⟩])) *
          (c * (of (φ := φ) i x)⁻¹)⁻¹ = c * listProd l' * c⁻¹ := by
        rw [← hprod]; group
      rw [this]
      exact hc
  · refine ⟨(of (φ := φ) i x)⁻¹, Or.inr ⟨r0, ⟨i, y * x⟩, m1, ⟨?_, ?_⟩, hr0.symm, ?_⟩⟩
    · intro r hr
      simp only [List.mem_cons, List.mem_append, List.not_mem_nil, or_false] at hr
      rcases hr with rfl | hr | rfl
      · exact hnot _ (by simp)
      · exact hnot _ (by simp [hr])
      · exact hz
    · simpa using htail
    · rw [hconj]; simp [mul_assoc]

/-- An amalgamated product of torsion-free groups along injective maps is torsion-free. -/
theorem isMulTorsionFree [Nonempty ι] (hφ : ∀ i, Injective (φ i))
    [∀ i, IsMulTorsionFree (G i)] : IsMulTorsionFree (PushoutI φ) := by
  rw [isMulTorsionFree_iff_not_isOfFinOrder]
  intro g hg hfin
  obtain ⟨N, hNpos, hN⟩ := isOfFinOrder_iff_pow_eq_one.1 hfin
  have hfactor : ∀ i (x : G i), of (φ := φ) i x ^ N = 1 → of (φ := φ) i x = 1 := by
    intro i x hx
    rw [← map_pow, ← map_one (of (φ := φ) i)] at hx
    rw [(pow_eq_one_iff_left hNpos.ne').1 (of_injective hφ i hx), map_one]
  rcases mem_factor_or_exists_reducedList hφ g with ⟨i, x, rfl⟩ | ⟨l, hl, hlen, rfl⟩
  · exact hg (hfactor i x hN)
  obtain ⟨c, hc⟩ := exists_conj_cyclicallyReduced l.length l rfl hl hlen
  have hconj : (c * listProd (φ := φ) l * c⁻¹) ^ N = 1 := by
    rw [conj_pow, hN, mul_one, mul_inv_cancel]
  rcases hc with ⟨i, x, hx⟩ | ⟨p, q, m, hred, hpq, hx⟩
  · rw [hx] at hconj
    have := hfactor i x hconj
    rw [← hx, mul_inv_eq_one, mul_eq_left] at this
    exact hg this
  · rw [hx] at hconj
    exact listProd_pow_ne_one hφ hred hpq hNpos.ne' hconj

end TopologyByExample.GroupTheory.PushoutI
