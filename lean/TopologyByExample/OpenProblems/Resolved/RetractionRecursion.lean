/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GenRetractions
import TopologyByExample.OpenProblems.Resolved.GraphSubgroups
import Mathlib.Data.Finsupp.Encodable

/-!
# Existence of good systems of retractions

If all earlier stages are good, the new elements `x n` of a stage `b` are chosen one after the
other as generic limits. The requirements for `x n` are the genericity conditions for the sums
`g + x N + x n` with `g` in `Below b` and a finite set `N` of numbers below `n`, where `x N` is the
sum of the `x m` with `m` in `N`. If the stage itself is active, `x n` is in addition chosen close
to a suitable element of `Below b`, so that all sums `x N + x n` satisfy the condition for `b`.

By recursion along a well-order with countable initial segments all stages can be made good.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.Retractions

variable {I : Type} [LinearOrder I] {f : I → ℕ → I → Gp I} {S : I → Set (Gp I)}

theorem countable_below {b : I} (hb : (Iio b).Countable) : Countable (Below b) := by
  have := hb.to_subtype
  let r (g : Below b) : (Iio b × ℕ) →₀ ZMod 2 :=
    g.val.comapDomain (fun p ↦ (p.1.val, p.2)) (by
      rintro ⟨a, n⟩ - ⟨c, m⟩ - h
      have h1 : a.val = c.val := congrArg Prod.fst h
      have h2 : n = m := congrArg Prod.snd h
      rw [Subtype.ext h1, h2])
  refine Function.Injective.countable (f := r) fun g h hgh ↦ Subtype.ext (Finsupp.ext fun p ↦ ?_)
  rcases lt_or_ge p.1 b with hp | hp
  · exact DFunLike.congr_fun hgh (⟨p.1, hp⟩, p.2)
  · rw [g.property p hp, h.property p hp]

theorem Limit.add {b : I} {v w : I → Gp I} (hv : Limit f b v) (hw : Limit f b w) :
    Limit f b fun c ↦ v c + w c := by
  intro F hF
  obtain ⟨g, hg, h1⟩ := hv F hF
  obtain ⟨h, hh, h2⟩ := hw F hF
  exact ⟨g + h, add_mem hg hh, fun c hc ↦ by rw [map_add, h1 c hc, h2 c hc]⟩

theorem limit_proj {b : I} {g : Gp I} (hg : g ∈ Below b) : Limit f b fun c ↦ proj f c g :=
  fun _ _ ↦ ⟨g, hg, fun _ _ ↦ rfl⟩

theorem limit_sum {b : I} {x : ℕ → I → Gp I} {N : Finset ℕ} (h : ∀ n ∈ N, Limit f b (x n)) :
    Limit f b fun c ↦ ∑ n ∈ N, x n c := by
  classical
  induction N using Finset.induction_on with
  | empty => exact fun F _ ↦ ⟨0, zero_mem _, fun c _ ↦ by simp⟩
  | insert a N ha ih =>
    have h1 := (h a (Finset.mem_insert_self _ _)).add
      (ih fun n hn ↦ h n (Finset.mem_insert_of_mem hn))
    simpa only [Finset.sum_insert ha] using h1

/-- The conditions on the new element with number `n`. -/
structure Next (f : I → ℕ → I → Gp I) (S : I → Set (Gp I)) (b : I) (e : I → ℕ) (n : ℕ)
    (x : ℕ → I → Gp I) (v : I → Gp I) : Prop where
  /-- it is a limit -/
  limit : Limit f b v
  /-- it is small -/
  small : ∀ c < b, e c < n → v c = 0
  /-- it is generic -/
  generic : ∀ a < b, Active f S a → ∀ g ∈ Below b, ∀ N ⊆ Finset.range n,
    proj f a g + ∑ m ∈ N, x m a + v a = 0 → Hat f S a fun c ↦ proj f c g + ∑ m ∈ N, x m c + v c
  /-- it satisfies the condition for the new stage -/
  active : Active f S b → ∀ N ⊆ Finset.range n, Hat f S b fun c ↦ ∑ m ∈ N, x m c + v c

theorem exists_next {b : I} (hb : (Iio b).Countable) (H : ∀ j < b, Good S f j) {e : I → ℕ}
    (he : InjOn e (Iio b)) (n : ℕ) (x : ℕ → I → Gp I) (hx : ∀ j < n, Next f S b e j x (x j)) :
    ∃ v, Next f S b e n x v := by
  classical
  have := hb.to_subtype
  have := countable_below hb
  -- the finite set of stages where the new element has to be small
  have hfin : {c : I | c < b ∧ e c < n}.Finite :=
    Set.Finite.of_finite_image ((finite_Iio n).subset (by rintro _ ⟨c, hc, rfl⟩; exact hc.2))
      fun c hc c' hc' h ↦ he hc.1 hc'.1 h
  let E : Finset I := hfin.toFinset
  have hE {c : I} : c ∈ E ↔ c < b ∧ e c < n := hfin.mem_toFinset
  -- the starting condition
  obtain ⟨g₀, hg₀, F₀, hF₀, hEF, hgE, hst⟩ : ∃ g₀ ∈ Below b, ∃ F₀ : Finset I, (∀ c ∈ F₀, c < b) ∧
      E ⊆ F₀ ∧ (∀ c ∈ E, proj f c g₀ = 0) ∧ (Active f S b → ∀ v : I → Gp I,
        (∀ c ∈ F₀, v c = proj f c g₀) → ∀ N ⊆ Finset.range n,
          Hat f S b fun c ↦ ∑ m ∈ N, x m c + v c) := by
    by_cases hA : Active f S b
    swap
    · exact ⟨0, zero_mem _, E, fun c hc ↦ (hE.1 hc).1, Finset.Subset.refl _,
        fun c _ ↦ map_zero _, fun h ↦ (hA h).elim⟩
    have h1 (N : Finset ℕ) : ∃ F : Finset I, (∀ c ∈ F, c < b) ∧ (N.Nonempty → N ⊆ Finset.range n →
        ∀ h ∈ Below b, (∀ c ∈ F, proj f c h = ∑ m ∈ N, x m c) → h ∈ S b) := by
      by_cases hN : N.Nonempty ∧ N ⊆ Finset.range n
      swap
      · exact ⟨∅, by simp, fun h h' ↦ (hN ⟨h, h'⟩).elim⟩
      have hm := N.max'_mem hN.1
      obtain ⟨F, hF, hs⟩ := (hx _ (Finset.mem_range.1 (hN.2 hm))).active hA (N.erase (N.max' hN.1))
        fun k hk ↦ Finset.mem_range.2 ((N.le_max' k (Finset.mem_of_mem_erase hk)).lt_of_ne
          (Finset.ne_of_mem_erase hk))
      refine ⟨F, hF, fun _ _ h hh hv ↦ hs h hh fun c hc ↦ (hv c hc).trans ?_⟩
      exact (Finset.sum_erase_add _ _ hm).symm
    choose F hF hFs using h1
    let F₁ := E ∪ (Finset.range n).powerset.biUnion F
    have hF₁ : ∀ c ∈ F₁, c < b := fun c hc ↦ by
      rcases Finset.mem_union.1 hc with h | h
      · exact (hE.1 h).1
      · obtain ⟨N, -, h⟩ := Finset.mem_biUnion.1 h
        exact hF N c h
    obtain ⟨g₀, hg₀, ⟨F₂, hF₂, hs⟩, h0⟩ := hA F₁ hF₁
    refine ⟨g₀, hg₀, F₁ ∪ F₂, fun c hc ↦ (Finset.mem_union.1 hc).elim (hF₁ c) (hF₂ c),
      Finset.subset_union_left.trans Finset.subset_union_left,
      fun c hc ↦ h0 c (Finset.mem_union_left _ hc), fun _ v hv N hN ↦ ?_⟩
    rcases N.eq_empty_or_nonempty with rfl | hNe
    · refine ⟨F₂, hF₂, fun h hh hhv ↦ hs h hh fun c hc ↦ (hhv c hc).trans ?_⟩
      change ∑ m ∈ ∅, x m c + v c = proj f c g₀
      rw [Finset.sum_empty, zero_add, hv c (Finset.mem_union_right _ hc)]
    · refine ⟨F N, hF N, fun h hh hhv ↦ hFs N hNe hN h hh fun c hc ↦ (hhv c hc).trans ?_⟩
      have hc' : c ∈ F₁ :=
        Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨N, Finset.mem_powerset.2 hN, hc⟩)
      change ∑ m ∈ N, x m c + v c = _
      rw [hv c (Finset.mem_union_left _ hc'), h0 c hc', add_zero]
  -- the requirements
  let ι : Type := {a : Iio b // Active f S a} × Below b × {N : Finset ℕ // N ⊆ Finset.range n}
  obtain ⟨v, hv, hv0, hvW⟩ := exists_generic (f := f) hb
    (fun i : ι ↦ {v | proj f i.1.val.val i.2.1.val + ∑ m ∈ i.2.2.val, x m i.1.val.val +
      v i.1.val.val = 0 →
        Hat f S i.1.val.val fun c ↦ proj f c i.2.1.val + ∑ m ∈ i.2.2.val, x m c + v c})
    (by
      rintro ⟨⟨a, hA⟩, g, N, hN⟩ h hh F hF
      exact dense_requirement H a.property hA ((limit_proj g.property).add
        (limit_sum fun m hm ↦ (hx m (Finset.mem_range.1 (hN hm))).limit)) hh hF) hg₀ hF₀
  exact ⟨v, hv, fun c hc hcn ↦ (hv0 c (hEF (hE.2 ⟨hc, hcn⟩))).trans (hgE c (hE.2 ⟨hc, hcn⟩)),
    fun a ha hA g hg N hN ↦ hvW ⟨⟨⟨a, ha⟩, hA⟩, ⟨g, hg⟩, ⟨N, hN⟩⟩, fun hA N hN ↦ hst hA v hv0 N hN⟩

/-- An element whose largest index is `b` is the sum of an element of `Below b` and new basis
vectors. -/
theorem exists_decomposition {b : I} {g : Gp I} (hg : ∀ p, g p ≠ 0 → p.1 ≤ b) (hgb : g ∉ Below b) :
    ∃ h ∈ Below b, ∃ N : Finset ℕ, N.Nonempty ∧
      g = h + ∑ n ∈ N, Finsupp.single (b, n) (1 : ZMod 2) := by
  classical
  let N : Finset ℕ := (g.support.filter (·.1 = b)).image Prod.snd
  have hN (n : ℕ) : n ∈ N ↔ g (b, n) ≠ 0 := by
    constructor
    · intro h
      obtain ⟨⟨a, m⟩, hp, rfl⟩ := Finset.mem_image.1 h
      obtain ⟨h1, rfl⟩ := Finset.mem_filter.1 hp
      exact Finsupp.mem_support_iff.1 h1
    · exact fun h ↦ Finset.mem_image.2
        ⟨(b, n), Finset.mem_filter.2 ⟨Finsupp.mem_support_iff.2 h, rfl⟩, rfl⟩
  have hs (p : I × ℕ) : (∑ n ∈ N, Finsupp.single (b, n) (1 : ZMod 2)) p =
      if p.1 = b then g p else 0 := by
    obtain ⟨a, m⟩ := p
    rw [Finsupp.finsetSum_apply]
    split_ifs with h
    · obtain rfl : a = b := h
      by_cases hm : m ∈ N
      · rw [Finset.sum_eq_single_of_mem m hm fun k _ hk ↦ Finsupp.single_eq_of_ne fun h ↦
          hk (congrArg Prod.snd h).symm, Finsupp.single_eq_same]
        have h2 : ∀ z : ZMod 2, z ≠ 0 → 1 = z := by decide
        exact h2 _ ((hN m).1 hm)
      · rw [Finset.sum_eq_zero fun k hk ↦ Finsupp.single_eq_of_ne fun h ↦ by
          obtain rfl : m = k := congrArg Prod.snd h
          exact hm hk]
        exact (not_not.1 fun h ↦ hm ((hN m).2 h)).symm
    · exact Finset.sum_eq_zero fun k _ ↦ Finsupp.single_eq_of_ne fun h' ↦ h (congrArg Prod.fst h')
  refine ⟨g - ∑ n ∈ N, Finsupp.single (b, n) (1 : ZMod 2), fun p hp ↦ ?_, N, ?_,
    (sub_add_cancel _ _).symm⟩
  · rw [Finsupp.sub_apply, hs]
    split_ifs with h
    · exact sub_self _
    · rw [sub_zero]
      exact by_contra fun h1 ↦ h ((hg p h1).antisymm hp)
  · by_contra h
    refine hgb fun p hp ↦ by_contra fun h1 ↦ h ⟨p.2, (hN _).2 ?_⟩
    rwa [← (hg p h1).antisymm hp]

/-- The next stage of the recursion. -/
theorem exists_stage {b : I} (hb : (Iio b).Countable) (H : ∀ j < b, Good S f j) :
    ∃ x, Good S (Function.update f b x) b := by
  classical
  obtain ⟨e, he⟩ : ∃ e : I → ℕ, InjOn e (Iio b) := countable_iff_exists_injOn.1 hb
  obtain ⟨x, hx⟩ := GraphSubgroups.exists_recursion (fun n x v ↦ Next f S b e n x v)
    (fun n x y v hxy h ↦ by
      have hs {N : Finset ℕ} (hN : N ⊆ Finset.range n) (c : I) :
          ∑ m ∈ N, x m c = ∑ m ∈ N, y m c :=
        Finset.sum_congr rfl fun m hm ↦ congrFun (hxy m (Finset.mem_range.1 (hN hm))) c
      refine ⟨h.limit, h.small, fun a ha hA g hg N hN ↦ ?_, fun hA N hN ↦ ?_⟩
      · have h1 := h.generic a ha hA g hg N hN
        simpa only [hs hN] using h1
      · have h1 := h.active hA N hN
        simpa only [hs hN] using h1)
    fun n x hx ↦ exists_next hb H he n x hx
  let f' := Function.update f b x
  have hf' : ∀ j < b, f j = f' j := fun j hj ↦ (Function.update_of_ne hj.ne _ _).symm
  have hf'b : f' b = x := Function.update_self _ _ _
  refine ⟨x, fun n ↦ ?_, fun F hF ↦ ?_, fun a ha hA g hg hgb h0 ↦ ?_⟩
  · change Limit f' b (f' b n)
    rw [hf'b]
    exact limit_congr hf' (hx n).limit
  · refine ⟨F.sup e + 1, fun c hc ↦ ?_⟩
    change f' b _ c = 0
    rw [hf'b]
    exact (hx _).small c (hF c hc) (Nat.lt_succ_of_le (Finset.le_sup (f := e) hc))
  · change proj f' a g = 0 at h0
    obtain ⟨h, hh, N, hN, rfl⟩ := exists_decomposition hg hgb
    have hm := N.max'_mem hN
    have hr : N.erase (N.max' hN) ⊆ Finset.range (N.max' hN) := fun k hk ↦
      Finset.mem_range.2 ((N.le_max' k (Finset.mem_of_mem_erase hk)).lt_of_ne
        (Finset.ne_of_mem_erase hk))
    have h1 (c : I) (hc : c < b) : proj f' c (h + ∑ n ∈ N, Finsupp.single (b, n) 1) =
        proj f c h + ∑ n ∈ N.erase (N.max' hN), x n c + x (N.max' hN) c := by
      rw [map_add, map_sum, add_assoc, Finset.sum_erase_add _ _ hm,
        proj_congr_below hf' hh]
      refine congrArg _ (Finset.sum_congr rfl fun n _ ↦ ?_)
      rw [proj_single, val, ite_eq_right hc.not_gt, ite_eq_right hc.ne', hf'b]
    rcases ha.eq_or_lt with rfl | hab
    · have h2 : h = 0 := by
        have h3 : proj f' a (∑ n ∈ N, Finsupp.single (a, n) 1) = 0 := by
          rw [map_sum]
          refine Finset.sum_eq_zero fun n _ ↦ ?_
          rw [proj_single, val, ite_eq_right (lt_irrefl a), ite_eq_left rfl]
        rwa [map_add, h3, add_zero, proj_of_mem hh] at h0
      obtain ⟨F, hF, hs⟩ := (hx _).active (active_congr (fun j hj ↦ (hf' j hj).symm) hA) _ hr
      refine hat_congr hf' _ ⟨F, hF, fun k hk hkv ↦ hs k hk fun c hc ↦ (hkv c hc).trans ?_⟩
      refine (h1 c (hF c hc)).trans ?_
      rw [h2, map_zero, zero_add]
    · have hfa : ∀ j < a, f j = f' j := fun j hj ↦ hf' j (hj.trans hab)
      rw [h1 a hab] at h0
      obtain ⟨F, hF, hs⟩ := (hx _).generic a hab
        (active_congr (fun j hj ↦ (hfa j hj).symm) hA) h hh _ hr h0
      exact hat_congr hfa _ ⟨F, hF, fun k hk hkv ↦ hs k hk fun c hc ↦ (hkv c hc).trans
        (h1 c ((hF c hc).trans hab))⟩

/-- All stages can be made good. -/
theorem exists_good [WellFoundedLT I] (hI : ∀ b : I, (Iio b).Countable) (S : I → Set (Gp I)) :
    ∃ f : I → ℕ → I → Gp I, ∀ b, Good S f b := by
  classical
  obtain ⟨f, hf⟩ := GraphSubgroups.exists_recursion
    (fun b (f : I → ℕ → I → Gp I) x ↦ Good S (Function.update f b x) b)
    (fun b f f' x h H ↦ H.congr fun j hj ↦ by
      rcases hj.eq_or_lt with rfl | hj
      · rw [Function.update_self, Function.update_self]
      · rw [Function.update_of_ne hj.ne, Function.update_of_ne hj.ne, h j hj])
    fun b f h ↦ exists_stage (hI b) fun j hj ↦ by
      have := h j hj
      rwa [Function.update_eq_self] at this
  refine ⟨f, fun b ↦ ?_⟩
  have := hf b
  rwa [Function.update_eq_self] at this

end TopologyByExample.OpenProblems.Resolved.Retractions
