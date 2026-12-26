/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.Order.Ideal

/-!
# Systems of retractions of a Boolean group

Let `I` be a well-ordered set and let `Gp I` be the vector space over the field with two elements
with the basis `I × ℕ`. For `a` in `I` let `Below a` be the span of the basis vectors `(j, n)` with
`j < a`. A function `f` gives for each `a` a linear map `proj f a` that fixes `Below a`, kills the
vectors `(a, n)`, and has the value `f j n a` at `(j, n)` for `j > a`.

The kernels of these maps generate a group topology. A stage `b` is good if the values `f b n` are
limits of elements of `Below b`, finitely many of them vanish for some `n`, and a genericity
condition with respect to a sequence of sets `S a ⊆ Below a` holds.

This file has the definitions, the dependence of the notions on `f`, and a lemma on the existence of
generic limits.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.Retractions

/-- The vector space with basis `I × ℕ`. -/
abbrev Gp (I : Type) : Type := (I × ℕ) →₀ ZMod 2

variable {I : Type} [LinearOrder I]

/-- The span of the basis vectors with first index below `a`. -/
def Below (a : I) : AddSubgroup (Gp I) where
  carrier := {g | ∀ p, a ≤ p.1 → g p = 0}
  zero_mem' _ _ := rfl
  add_mem' h h' p hp := by rw [Finsupp.add_apply, h p hp, h' p hp, add_zero]
  neg_mem' h p hp := by rw [Finsupp.neg_apply, h p hp, neg_zero]

theorem below_mono {a b : I} (h : a ≤ b) : Below a ≤ Below b := fun _ hg p hp ↦ hg p (h.trans hp)

theorem single_mem {a j : I} (h : j < a) (n : ℕ) : Finsupp.single (j, n) 1 ∈ Below a :=
  fun _ hp ↦ Finsupp.single_eq_of_ne fun he ↦ (he ▸ hp).not_gt h

/-- The values of the retraction at the basis vectors. -/
noncomputable def val (f : I → ℕ → I → Gp I) (a : I) (p : I × ℕ) : Gp I :=
  if p.1 < a then Finsupp.single p 1 else if p.1 = a then 0 else f p.1 p.2 a

/-- The retraction to `Below a`. -/
noncomputable def proj (f : I → ℕ → I → Gp I) (a : I) : Gp I →ₗ[ZMod 2] Gp I :=
  Finsupp.linearCombination (ZMod 2) (val f a)

variable {f f' : I → ℕ → I → Gp I}

theorem proj_single (a j : I) (n : ℕ) : proj f a (Finsupp.single (j, n) 1) = val f a (j, n) := by
  rw [proj, Finsupp.linearCombination_single, one_smul]

theorem proj_of_mem {a : I} {g : Gp I} (hg : g ∈ Below a) : proj f a g = g := by
  rw [proj, Finsupp.linearCombination_apply]
  conv_rhs => rw [← Finsupp.sum_single g]
  refine Finsupp.sum_congr fun p hp ↦ ?_
  have h : p.1 < a := not_le.1 fun h ↦ (Finsupp.mem_support_iff.1 hp) (hg p h)
  rw [val, ite_eq_left h, Finsupp.smul_single, smul_eq_mul, mul_one]

theorem proj_congr {g : Gp I} (h : ∀ p, g p ≠ 0 → f p.1 = f' p.1) (a : I) :
    proj f a g = proj f' a g := by
  rw [proj, proj, Finsupp.linearCombination_apply, Finsupp.linearCombination_apply]
  refine Finsupp.sum_congr fun p hp ↦ ?_
  rw [val, val, h p (Finsupp.mem_support_iff.1 hp)]

/-- Every non-zero vector has a largest first index. -/
theorem exists_index {g : Gp I} (hg : g ≠ 0) :
    ∃ j n, g (j, n) ≠ 0 ∧ ∀ p, g p ≠ 0 → p.1 ≤ j := by
  obtain ⟨p, hp, hm⟩ := g.support.exists_max_image Prod.fst (Finsupp.support_nonempty_iff.2 hg)
  exact ⟨p.1, p.2, Finsupp.mem_support_iff.1 hp, fun q hq ↦ hm q (Finsupp.mem_support_iff.2 hq)⟩

/-- The elements of `Below a` with the given values of finitely many retractions are in `S a`. -/
def Hat (f : I → ℕ → I → Gp I) (S : I → Set (Gp I)) (a : I) (v : I → Gp I) : Prop :=
  ∃ F : Finset I, (∀ c ∈ F, c < a) ∧ ∀ h ∈ Below a, (∀ c ∈ F, proj f c h = v c) → h ∈ S a

/-- The set `S a` contains open sets that accumulate at zero. -/
def Active (f : I → ℕ → I → Gp I) (S : I → Set (Gp I)) (a : I) : Prop :=
  ∀ F : Finset I, (∀ c ∈ F, c < a) → ∃ g ∈ Below a, Hat f S a (fun c ↦ proj f c g) ∧
    ∀ c ∈ F, proj f c g = 0

/-- A function is a limit of elements of `Below b`. -/
def Limit (f : I → ℕ → I → Gp I) (b : I) (v : I → Gp I) : Prop :=
  ∀ F : Finset I, (∀ c ∈ F, c < b) → ∃ g ∈ Below b, ∀ c ∈ F, proj f c g = v c

/-- The properties of the stage `b`. -/
structure Good (S : I → Set (Gp I)) (f : I → ℕ → I → Gp I) (b : I) : Prop where
  /-- the new elements are limits -/
  limit : ∀ n, Limit f b (f b n)
  /-- some new elements are small -/
  small : ∀ F : Finset I, (∀ c ∈ F, c < b) → ∃ n, ∀ c ∈ F, f b n c = 0
  /-- the new elements are generic -/
  generic : ∀ a ≤ b, Active f S a → ∀ g : Gp I, (∀ p, g p ≠ 0 → p.1 ≤ b) → g ∉ Below b →
    proj f a g = 0 → Hat f S a fun c ↦ proj f c g

variable {S : I → Set (Gp I)}

theorem proj_congr_below {b : I} (h : ∀ j < b, f j = f' j) {g : Gp I} (hg : g ∈ Below b) (a : I) :
    proj f a g = proj f' a g :=
  proj_congr (fun p hp ↦ h _ (not_le.1 fun hb ↦ hp (hg p hb))) a

theorem hat_congr {b : I} (h : ∀ j < b, f j = f' j) (v : I → Gp I) (H : Hat f S b v) :
    Hat f' S b v := by
  obtain ⟨F, hF, hs⟩ := H
  exact ⟨F, hF, fun g hg hv ↦ hs g hg fun c hc ↦ (proj_congr_below h hg c).trans (hv c hc)⟩

theorem active_congr {b : I} (h : ∀ j < b, f j = f' j) (H : Active f S b) : Active f' S b := by
  intro F hF
  obtain ⟨g, hg, hs, h0⟩ := H F hF
  refine ⟨g, hg, hat_congr h _ ?_, fun c hc ↦ (proj_congr_below h hg c).symm.trans (h0 c hc)⟩
  have : (fun c ↦ proj f' c g) = fun c ↦ proj f c g :=
    funext fun c ↦ (proj_congr_below h hg c).symm
  rwa [this]

theorem limit_congr {b : I} (h : ∀ j < b, f j = f' j) {v : I → Gp I} (H : Limit f b v) :
    Limit f' b v := by
  intro F hF
  obtain ⟨g, hg, hv⟩ := H F hF
  exact ⟨g, hg, fun c hc ↦ (proj_congr_below h hg c).symm.trans (hv c hc)⟩

theorem Good.congr {b : I} (h : ∀ j ≤ b, f j = f' j) (H : Good S f b) : Good S f' b := by
  have h' : ∀ j < b, f j = f' j := fun j hj ↦ h j hj.le
  refine ⟨fun n ↦ ?_, fun F hF ↦ ?_, fun a ha hA g hg hgb h0 ↦ ?_⟩
  · rw [← h b le_rfl]
    exact limit_congr h' (H.limit n)
  · rw [← h b le_rfl]
    exact H.small F hF
  · have h1 : ∀ j < a, f j = f' j := fun j hj ↦ h j (hj.le.trans ha)
    have h2 (c) : proj f c g = proj f' c g := proj_congr (fun p hp ↦ h _ (hg p hp)) c
    have h3 := H.generic a ha (active_congr (fun j hj ↦ (h1 j hj).symm) hA) g hg hgb
      ((h2 a).trans h0)
    simp only [h2] at h3
    exact hat_congr h1 _ h3

/-- Elements of `Below b` that are killed by an earlier retraction. -/
theorem hat_of_good {b : I} (H : ∀ j < b, Good S f j) {a : I} (hA : Active f S a) {g : Gp I}
    (hg : g ∈ Below b) (h0 : g ≠ 0) (hag : proj f a g = 0) : Hat f S a fun c ↦ proj f c g := by
  obtain ⟨j, n, hj, hm⟩ := exists_index h0
  have hjb : j < b := not_le.1 fun h ↦ hj (hg _ h)
  rcases lt_or_ge j a with h | h
  · refine (h0 ?_).elim
    rw [← hag, proj_of_mem]
    exact fun p hp ↦ by_contra fun h1 ↦ ((hm p h1).trans_lt h).not_ge hp
  · exact (H j hjb).generic a h hA g hm (fun h1 ↦ hj (h1 _ le_rfl)) hag

/-- There are non-zero elements killed by finitely many earlier retractions. -/
theorem exists_small {b : I} (H : ∀ j < b, Good S f j) {F : Finset I} (hF : ∀ c ∈ F, c < b)
    (hne : F.Nonempty) : ∃ g ∈ Below b, g ≠ 0 ∧ ∀ c ∈ F, proj f c g = 0 := by
  let d := F.max' hne
  have hd := hF d (F.max'_mem hne)
  obtain ⟨n, hn⟩ := (H d hd).small (F.filter (· < d)) fun c hc ↦ (Finset.mem_filter.1 hc).2
  refine ⟨Finsupp.single (d, n) 1, single_mem hd n, Finsupp.single_ne_zero.2 one_ne_zero,
    fun c hc ↦ ?_⟩
  rw [proj_single, val, ite_eq_right (F.le_max' c hc).not_gt]
  rcases (F.le_max' c hc).eq_or_lt with h | h
  · rw [ite_eq_left h.symm]
  · rw [ite_eq_right h.ne']
    exact hn c (Finset.mem_filter.2 ⟨hc, h⟩)

/-- A condition that approximates a limit. -/
def Cond (_ : I → ℕ → I → Gp I) (b : I) : Type :=
  {p : Gp I × Finset I // p.1 ∈ Below b ∧ ∀ c ∈ p.2, c < b}

instance (f : I → ℕ → I → Gp I) (b : I) : Preorder (Cond f b) where
  le p q := p.val.2 ⊆ q.val.2 ∧ ∀ c ∈ p.val.2, proj f c q.val.1 = proj f c p.val.1
  le_refl p := ⟨Finset.Subset.refl _, fun _ _ ↦ rfl⟩
  le_trans p q r h h' := ⟨h.1.trans h'.1, fun c hc ↦ (h'.2 c (h.1 hc)).trans (h.2 c hc)⟩

/-- Generic limits exist for countably many dense requirements. -/
theorem exists_generic {b : I} (hb : (Iio b).Countable) {ι : Type} [Countable ι]
    (W : ι → Set (I → Gp I))
    (hW : ∀ i, ∀ g ∈ Below b, ∀ F : Finset I, (∀ c ∈ F, c < b) → ∃ g' ∈ Below b, ∃ F' : Finset I,
      (∀ c ∈ F', c < b) ∧ F ⊆ F' ∧ (∀ c ∈ F, proj f c g' = proj f c g) ∧
        ∀ v : I → Gp I, (∀ c ∈ F', v c = proj f c g') → v ∈ W i)
    {g₀ : Gp I} (hg₀ : g₀ ∈ Below b) {F₀ : Finset I} (hF₀ : ∀ c ∈ F₀, c < b) :
    ∃ v, Limit f b v ∧ (∀ c ∈ F₀, v c = proj f c g₀) ∧ ∀ i, v ∈ W i := by
  classical
  have := hb.to_subtype
  let _ : Encodable (ι ⊕ Iio b) := Encodable.ofCountable _
  let 𝒟 : ι ⊕ Iio b → Order.Cofinal (Cond f b) := Sum.elim
    (fun i ↦ ⟨{q | ∀ v : I → Gp I, (∀ c ∈ q.val.2, v c = proj f c q.val.1) → v ∈ W i}, fun p ↦ by
      obtain ⟨g', hg', F', hF', h1, h2, h3⟩ := hW i p.val.1 p.property.1 p.val.2 p.property.2
      exact ⟨⟨(g', F'), hg', hF'⟩, h3, h1, h2⟩⟩)
    fun a ↦ ⟨{q | a.val ∈ q.val.2}, fun p ↦ ⟨⟨(p.val.1, insert a.val p.val.2), p.property.1,
      fun c hc ↦ (Finset.mem_insert.1 hc).elim (fun h ↦ h ▸ a.property) (p.property.2 c)⟩,
      Finset.mem_insert_self _ _, Finset.subset_insert _ _, fun _ _ ↦ rfl⟩⟩
  let p₀ : Cond f b := ⟨(g₀, F₀), hg₀, hF₀⟩
  let J := Order.idealOfCofinals p₀ 𝒟
  let v (c : I) : Gp I := if h : ∃ p ∈ J, c ∈ p.val.2 then proj f c h.choose.val.1 else 0
  have hv (p : Cond f b) (hp : p ∈ J) (c : I) (hc : c ∈ p.val.2) : v c = proj f c p.val.1 := by
    have h : ∃ p ∈ J, c ∈ p.val.2 := ⟨p, hp, hc⟩
    obtain ⟨r, -, h1, h2⟩ := J.directed _ hp _ h.choose_spec.1
    change (if h : ∃ p ∈ J, c ∈ p.val.2 then proj f c h.choose.val.1 else 0) = _
    rw [dite_eq_left h, ← h1.2 c hc, ← h2.2 c h.choose_spec.2]
  have hcov (F : Finset I) (hF : ∀ c ∈ F, c < b) : ∃ p ∈ J, F ⊆ p.val.2 := by
    induction F using Finset.induction_on with
    | empty => exact ⟨p₀, Order.mem_idealOfCofinals _ _, Finset.empty_subset _⟩
    | insert a F _ ih =>
      obtain ⟨p, hp, hs⟩ := ih fun c hc ↦ hF c (Finset.mem_insert_of_mem hc)
      obtain ⟨q, hq, hqJ⟩ := Order.cofinal_meets_idealOfCofinals p₀ 𝒟
        (.inr ⟨a, hF a (Finset.mem_insert_self _ _)⟩)
      obtain ⟨r, hr, h1, h2⟩ := J.directed _ hp _ hqJ
      exact ⟨r, hr, Finset.insert_subset (h2.1 hq) (hs.trans h1.1)⟩
  refine ⟨v, fun F hF ↦ ?_, hv p₀ (Order.mem_idealOfCofinals _ _), fun i ↦ ?_⟩
  · obtain ⟨p, hp, hs⟩ := hcov F hF
    exact ⟨p.val.1, p.property.1, fun c hc ↦ (hv p hp c (hs hc)).symm⟩
  · obtain ⟨q, hq, hqJ⟩ := Order.cofinal_meets_idealOfCofinals p₀ 𝒟 (.inl i)
    exact hq v (hv q hqJ)

/-- The genericity requirement for a limit is dense. -/
theorem dense_requirement {b : I} (H : ∀ j < b, Good S f j) {a : I} (hab : a < b)
    (hA : Active f S a) {t : I → Gp I} (ht : Limit f b t) {g : Gp I} (hg : g ∈ Below b)
    {F : Finset I} (hF : ∀ c ∈ F, c < b) : ∃ g' ∈ Below b, ∃ F' : Finset I,
      (∀ c ∈ F', c < b) ∧ F ⊆ F' ∧ (∀ c ∈ F, proj f c g' = proj f c g) ∧
        ∀ v : I → Gp I, (∀ c ∈ F', v c = proj f c g') → t a + v a = 0 →
          Hat f S a fun c ↦ t c + v c := by
  classical
  have hF₂ : ∀ c ∈ insert a F, c < b := fun c hc ↦
    (Finset.mem_insert.1 hc).elim (fun h ↦ h ▸ hab) (hF c)
  obtain ⟨g₂, hg₂, h₂⟩ := ht _ hF₂
  by_cases h0 : proj f a (g₂ + g) = 0
  swap
  · refine ⟨g, hg, insert a F, hF₂, Finset.subset_insert _ _, fun _ _ ↦ rfl, fun v hv hva ↦ ?_⟩
    refine (h0 ?_).elim
    rw [map_add, h₂ a (Finset.mem_insert_self _ _), ← hv a (Finset.mem_insert_self _ _), hva]
  obtain ⟨y, hy, hy0, hys⟩ : ∃ y ∈ Below b, y ≠ 0 ∧
      ∀ c ∈ insert a F, proj f c y = proj f c (g₂ + g) := by
    by_cases h : g₂ + g = 0
    · obtain ⟨y, hy, hy0, hys⟩ := exists_small H hF₂ (Finset.insert_nonempty _ _)
      exact ⟨y, hy, hy0, fun c hc ↦ by rw [hys c hc, h, map_zero]⟩
    · exact ⟨_, add_mem hg₂ hg, h, fun _ _ ↦ rfl⟩
  obtain ⟨E, hE, hEs⟩ := hat_of_good H hA hy hy0 ((hys a (Finset.mem_insert_self _ _)).trans h0)
  have hF₃ : ∀ c ∈ insert a F ∪ E, c < b := fun c hc ↦
    (Finset.mem_union.1 hc).elim (hF₂ c) fun h ↦ (hE c h).trans hab
  obtain ⟨g₃, hg₃, h₃⟩ := ht _ hF₃
  refine ⟨y - g₃, sub_mem hy hg₃, _, hF₃,
    (Finset.subset_insert _ _).trans Finset.subset_union_left, fun c hc ↦ ?_, fun v hv _ ↦ ?_⟩
  · have hc' : c ∈ insert a F := Finset.mem_insert_of_mem hc
    rw [map_sub, hys c hc', h₃ c (Finset.mem_union_left _ hc'), map_add, h₂ c hc',
      add_sub_cancel_left]
  · refine ⟨E, hE, fun h hh hhv ↦ hEs h hh fun c hc ↦ ?_⟩
    have hc' := Finset.mem_union_right (insert a F) hc
    refine (hhv c hc).trans ?_
    change t c + v c = proj f c y
    rw [hv c hc', map_sub, h₃ c hc', add_sub_cancel]

end TopologyByExample.OpenProblems.Resolved.Retractions
