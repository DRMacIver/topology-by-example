/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Matrix
import all TopologyByExample.OpenProblems.Solutions.TbeOp1724

/-!
# A copy of the convergent sequences on a countable set of branches

For the operator decomposition of Koszmider and Laustsen, we give a direct embedding
into the functions on the compactification. Its image contains all functions
whose branch values agree with the value at infinity off a fixed countable family.
Coordinates for the isolated points and for the selected branches use disjoint sets
of integers. Each coordinate map has clopen fibers over the integers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology OnePoint TbeOp1724
open TopologyByExample.CardinalCharacteristics
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace Copy

/-- A pairwise disjoint family of clopen sets with distinct integer labels induces a
continuous map to the one-point compactification, taking the remaining points to infinity. -/
public theorem label_clopens {X I : Type} [TopologicalSpace X] (j : I → ℕ)
    (hj : Function.Injective j) (U : I → Set X) (hU : ∀ i, IsClopen (U i))
    (hd : Pairwise fun i k => Disjoint (U i) (U k)) :
    ∃ p : C(X, OnePoint ℕ), (∀ i, ∀ x ∈ U i, p x = ↑(j i)) ∧
      ∀ x, (∀ i, x ∉ U i) → p x = ∞ := by
  classical
  let p (x : X) : OnePoint ℕ := if h : ∃ i, x ∈ U i then ↑(j h.choose) else ∞
  have hp (i : I) (x : X) (hx : x ∈ U i) : p x = ↑(j i) := by
    have h : ∃ i, x ∈ U i := ⟨i, hx⟩
    have he : h.choose = i := by
      by_contra hne
      exact disjoint_left.mp (hd hne) h.choose_spec hx
    rw [show p x = ↑(j h.choose) from dite_eq_left h, he]
  have hn (x : X) (hx : ∀ i, x ∉ U i) : p x = ∞ :=
    dite_eq_right (not_exists.mpr hx)
  refine ⟨⟨p, continuous_def.mpr ?_⟩, hp, hn⟩
  intro V hV
  by_cases hinf : ∞ ∈ V
  · let s : Set I := {i | (↑(j i) : OnePoint ℕ) ∉ V}
    have hs : s.Finite :=
      (isCompact_iff_finite.mp ((OnePoint.isOpen_iff_of_mem hinf).mp hV).2).preimage hj.injOn
    rw [← isClosed_compl_iff]
    have he : (p ⁻¹' V)ᶜ = ⋃ i ∈ s, U i := by
      ext x
      constructor
      · intro hx
        by_cases h : ∃ i, x ∈ U i
        · obtain ⟨i, hi⟩ := h
          exact mem_iUnion₂.mpr ⟨i, fun hmem => hx (show p x ∈ V by rw [hp i x hi]; exact hmem), hi⟩
        · exact False.elim (hx (show p x ∈ V by rw [hn x (not_exists.mp h)]; exact hinf))
      · intro hx
        obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
        change p x ∉ V
        rw [hp i x hxi]
        exact hi
    rw [he]
    exact hs.isClosed_biUnion fun i _ => (hU i).1
  · refine isOpen_iff_forall_mem_open.mpr fun x hx => ?_
    have h : ∃ i, x ∈ U i := by
      by_contra h
      exact hinf ((hn x (not_exists.mp h)) ▸ (show p x ∈ V from hx))
    obtain ⟨i, hi⟩ := h
    refine ⟨U i, ?_, (hU i).2, hi⟩
    intro y hy
    change p y ∈ V
    rw [hp i y hy, ← hp i x hi]
    exact hx

variable {A : Set (Set ℕ)} {s : Set A}

lemma disjoint_patches (hA : IsAlmostDisjointFamily A) (j : s → ℕ)
    (hj : Function.Injective j) :
    ∃ F : s → Finset ℕ, Pairwise fun a b =>
      Disjoint (clopenAd a.val (F a)) (clopenAd b.val (F b)) := by
  let bad (a : s) := ⋃ b ∈ j ⁻¹' Iio (j a), (a.val.val ∩ b.val.val)
  have hbad (a : s) : (bad a).Finite := by
    apply ((finite_Iio _).preimage hj.injOn).biUnion
    intro b hb
    apply hA.2 _ a.val.property _ b.val.property
    intro he
    have hab : a = b := Subtype.ext (Subtype.ext he)
    exact (ne_of_lt (show j b < j a from hb)) (congrArg j hab.symm)
  let F (a : s) := (hbad a).toFinset
  have hd (a b : s) (hab : j b < j a) :
      Disjoint (clopenAd a.val (F a)) (clopenAd b.val (F b)) := by
    apply Set.disjoint_image_image
    intro x hx y hy hxy
    obtain rfl : x = y := OnePoint.coe_injective hxy
    rcases hx with ha | ⟨n, ⟨hna, hn⟩, rfl⟩
    · rcases hy with hb | ⟨n, _, he⟩
      · have he : a = b := Subtype.ext (Psi.inr_injective (ha.symm.trans hb))
        exact (ne_of_lt hab) (congrArg j he.symm)
      · exact Psi.inl_ne_inr n a.val (he.trans ha)
    · rcases hy with hb | ⟨m, ⟨hmb, _⟩, he⟩
      · exact Psi.inl_ne_inr n b.val hb
      obtain rfl : m = n := Psi.inl_injective he
      exact hn ((hbad a).mem_toFinset.mpr (mem_iUnion₂.mpr ⟨b, hab, hna, hmb⟩))
  refine ⟨F, fun a b hab => ?_⟩
  rcases lt_or_gt_of_ne (hj.ne hab) with h | h
  · exact (hd b a h).symm
  · exact hd a b h

/-- An enumeration of the two sets of coordinates and the two continuous maps selecting them. -/
structure Coordinates (A : Set (Set ℕ)) (s : Set A) where
  e : (ℕ ⊕ ↥s) ≃ ℕ
  p : C(OnePoint (Psi A), OnePoint ℕ)
  q : C(OnePoint (Psi A), OnePoint ℕ)
  p_inf : p ∞ = ∞
  q_inf : q ∞ = ∞
  p_nat : ∀ n, p (natPt A n) = ↑(e (.inl n))
  p_branch : ∀ a : A, p ↑(Psi.inr a) = ∞
  q_member : ∀ b : s, q ↑(Psi.inr b.val) = ↑(e (.inr b))
  q_other : ∀ a : A, a ∉ s → q ↑(Psi.inr a) = ∞
  q_range : ∀ x, q x = ∞ ∨ ∃ b : s, q x = ↑(e (.inr b))

lemma exists_coordinates (hA : IsAlmostDisjointFamily A) (hs : s.Countable) :
    Nonempty (Coordinates A s) := by
  let _ := hs.toEncodable
  let _ := Denumerable.ofEncodableOfInfinite (ℕ ⊕ ↥s)
  let e := Denumerable.eqv (ℕ ⊕ ↥s)
  have hin : Function.Injective (fun n : ℕ => e (.inl n)) := e.injective.comp Sum.inl_injective
  have hib : Function.Injective (fun b : s => e (.inr b)) := e.injective.comp Sum.inr_injective
  obtain ⟨p, hp, hp'⟩ := label_clopens _ hin (fun n => {natPt A n}) isClopen_singleton_natPt
    (fun n m h => disjoint_singleton.mpr fun he => h
      (Psi.inl_injective (OnePoint.coe_injective he)))
  obtain ⟨F, hF⟩ := disjoint_patches hA _ hib
  obtain ⟨q, hq, hq'⟩ := label_clopens _ hib (fun b => clopenAd b.val (F b))
    (fun b => isClopen_clopenAd hA b.val (F b)) hF
  refine ⟨⟨e, p, q, hp' ∞ (fun n he => OnePoint.coe_ne_infty (Psi.inl n) (Eq.symm he)),
    ?_, fun n => hp n _ rfl, ?_, ?_, ?_, ?_⟩⟩
  · apply hq'
    rintro b ⟨x, _, hx⟩
    exact OnePoint.coe_ne_infty x hx
  · intro a
    exact hp' _ fun n he => Psi.inr_ne_inl a n (OnePoint.coe_injective he)
  · intro b
    exact hq b _ ⟨Psi.inr b.val, mem_insert _ _, rfl⟩
  · intro a ha
    apply hq'
    rintro b ⟨y, hy, he⟩
    obtain rfl : y = Psi.inr a := OnePoint.coe_injective he
    rcases hy with h | ⟨n, _, h⟩
    · exact ha ((Psi.inr_injective h).symm ▸ b.property)
    · exact Psi.inl_ne_inr n a h
  · intro x
    by_cases h : ∃ b : s, x ∈ clopenAd b.val (F b)
    · exact Or.inr ⟨h.choose, hq h.choose x h.choose_spec⟩
    · exact Or.inl (hq' x (not_exists.mp h))

namespace Coordinates

variable (d : Coordinates A s)

/-- Combine the isolated coordinates with the selected branch values. -/
def embed (g : C(OnePoint ℕ, ℝ)) : C(OnePoint (Psi A), ℝ) :=
  g.comp d.p + g.comp d.q - ContinuousMap.const _ (g ∞)

lemma embed_apply (g : C(OnePoint ℕ, ℝ)) (x : OnePoint (Psi A)) :
    d.embed g x = g (d.p x) + g (d.q x) - g ∞ := rfl

lemma embed_bounded : IsBoundedLinearCK d.embed := by
  refine ⟨fun f g x => ?_, fun c f x => ?_, 3, by norm_num, fun f r _ hf x => ?_⟩
  · simp only [embed_apply, ContinuousMap.coe_mk]
    ring
  · simp only [embed_apply, ContinuousMap.coe_mk]
    ring
  · rw [embed_apply]
    refine (abs_sub _ _).trans ((add_le_add (abs_add_le _ _) (hf ∞)).trans ?_)
    linarith [hf (d.p x), hf (d.q x)]

lemma embed_lower (g : C(OnePoint ℕ, ℝ)) (r : ℝ) (hr : 0 ≤ r)
    (h : ∀ x, |d.embed g x| ≤ r) (y : OnePoint ℕ) : 1 / 3 * |g y| ≤ r := by
  have h₀ : |g ∞| ≤ r := by
    simpa only [embed_apply, d.p_inf, d.q_inf, add_sub_cancel_right] using h ∞
  have h₁ (b : s) : |g ↑(d.e (.inr b))| ≤ r := by
    simpa only [embed_apply, d.p_branch, d.q_member, add_sub_cancel_left] using h ↑(Psi.inr b.val)
  cases y with
  | infty => linarith
  | coe n =>
    obtain ⟨i, rfl⟩ := d.e.surjective n
    rcases i with m | b
    · let x := natPt A m
      have hq : |g (d.q x)| ≤ r := by
        rcases d.q_range x with hq | ⟨b, hq⟩
        · rw [hq]
          exact h₀
        · rw [hq]
          exact h₁ b
      have he : g ↑(d.e (.inl m)) = d.embed g x + g ∞ - g (d.q x) := by
        rw [embed_apply, show d.p x = ↑(d.e (.inl m)) from d.p_nat m]
        ring
      rw [he]
      have hle := (abs_sub (d.embed g x + g ∞) (g (d.q x))).trans
        (add_le_add ((abs_add_le _ _).trans (add_le_add (h x) h₀)) hq)
      linarith
    · linarith [h₁ b]

end Coordinates

/-! ### Recovering the coordinates of a function -/

/-- Two families with a common limit can be combined into one convergent sequence. -/
lemma join_families {I : Type} (e : (ℕ ⊕ I) ≃ ℕ) (b : ℝ) (u : ℕ → ℝ) (v : I → ℝ)
    (hu : Tendsto u cofinite (𝓝 b)) (hv : Tendsto v cofinite (𝓝 b)) :
    ∃ g : C(OnePoint ℕ, ℝ), g ∞ = b ∧
      (∀ n, g ↑(e (.inl n)) = u n) ∧ ∀ a, g ↑(e (.inr a)) = v a := by
  let w : ℕ → ℝ := (Sum.elim u v) ∘ e.symm
  have hw : Tendsto w cofinite (𝓝 b) := by
    refine tendsto_nhds.mpr fun V hV hb => mem_cofinite.mpr ?_
    have h₁ := mem_cofinite.mp (hu (hV.mem_nhds hb))
    have h₂ := mem_cofinite.mp (hv (hV.mem_nhds hb))
    refine ((h₁.image fun n => e (.inl n)).union (h₂.image fun a => e (.inr a))).subset ?_
    intro n hn
    obtain ⟨i, rfl⟩ := e.surjective n
    rcases i with k | a
    · exact Or.inl ⟨k, by simpa [w] using hn, rfl⟩
    · exact Or.inr ⟨a, by simpa [w] using hn, rfl⟩
  refine ⟨OnePoint.continuousMapMkDiscrete w b hw, rfl, fun n => ?_, fun a => ?_⟩
  · change w (e (.inl n)) = _
    simp [w]
  · change w (e (.inr a)) = _
    simp [w]

lemma branch_tendsto (s : Set A) (f : C(OnePoint (Psi A), ℝ)) :
    Tendsto (fun b : s => f ↑(Psi.inr b.val)) cofinite (𝓝 (f ∞)) := by
  refine tendsto_nhds.mpr fun V hV hb => mem_cofinite.mpr ?_
  have hcomp := ((OnePoint.isOpen_iff_of_mem (s := f ⁻¹' V) hb).mp
    (hV.preimage f.continuous)).2
  exact (finite_inr_of_isCompact hcomp).preimage Subtype.val_injective.injOn

lemma isolated_tendsto (f : C(OnePoint (Psi A), ℝ))
    (hf : ∀ a : A, f ↑(Psi.inr a) = f ∞) :
    Tendsto (fun n => f (natPt A n)) cofinite (𝓝 (f ∞)) := by
  refine tendsto_nhds.mpr fun V hV hb => mem_cofinite.mpr ?_
  have hcomp := ((OnePoint.isOpen_iff_of_mem (s := f ⁻¹' V) hb).mp
    (hV.preimage f.continuous)).2
  have hbad := finite_inl_outside_of_isCompact hcomp ∅ (fun a h =>
    (h (show f ↑(Psi.inr a) ∈ V from (hf a).symm ▸ hb)).elim)
  exact hbad.subset fun _ hn => ⟨hn, by simp⟩

lemma Coordinates.embed_surj (d : Coordinates A s) (f : C(OnePoint (Psi A), ℝ))
    (hf : ∀ a : A, a ∉ s → f ↑(Psi.inr a) = f ∞) :
    ∃ g : C(OnePoint ℕ, ℝ), ∀ x, f x = d.embed g x := by
  -- First recover the branch coordinates, using the value at infinity as a placeholder.
  obtain ⟨j, hj, _, hjb⟩ := join_families d.e (f ∞) (fun _ => f ∞)
    (fun b : s => f ↑(Psi.inr b.val)) tendsto_const_nhds (branch_tendsto s f)
  have hbase (a : A) : j (d.q ↑(Psi.inr a)) = f ↑(Psi.inr a) := by
    by_cases ha : a ∈ s
    · rw [d.q_member ⟨a, ha⟩, hjb]
    · rw [d.q_other a ha, hj, hf a ha]
  -- Subtracting this baseline leaves a convergent sequence of isolated coordinates.
  let r := f - j.comp d.q + ContinuousMap.const _ (f ∞)
  have hr : r ∞ = f ∞ := by simp [r, d.q_inf, hj]
  have hr' (a : A) : r ↑(Psi.inr a) = r ∞ := by
    rw [hr]
    simp [r, hbase]
  have ht := isolated_tendsto r hr'
  rw [hr] at ht
  obtain ⟨g, hg, hgn, hgb⟩ := join_families d.e (f ∞) _ _ ht (branch_tendsto s f)
  have hq (x) : g (d.q x) = j (d.q x) := by
    rcases d.q_range x with h | ⟨b, h⟩
    · rw [h, hg, hj]
    · rw [h, hgb, hjb]
  refine ⟨g, fun x => ?_⟩
  rw [d.embed_apply, hq, hg]
  cases x with
  | infty => simp [d.p_inf, d.q_inf, hg, hj]
  | coe y =>
    rcases y with ⟨n | a⟩
    · change f (natPt A n) = g (d.p (natPt A n)) + j (d.q (natPt A n)) - f ∞
      rw [d.p_nat, hgn]
      simp only [r, ContinuousMap.add_apply, ContinuousMap.sub_apply, ContinuousMap.comp_apply,
        ContinuousMap.const_apply]
      ring
    · change f ↑(Psi.inr a) = g (d.p ↑(Psi.inr a)) + j (d.q ↑(Psi.inr a)) - f ∞
      rw [d.p_branch a, hg, hbase]
      ring

end Copy

/-- There is a bounded embedding of the convergent sequences containing all functions
that agree with their value at infinity outside the selected countable set of branches. -/
theorem copy (A : Set (Set ℕ)) (hA : IsAlmostDisjointFamily A) (s : Set A) (hs : s.Countable) :
    ∃ i : C(OnePoint ℕ, ℝ) → C(OnePoint (Psi A), ℝ), IsBoundedLinearCK i ∧
      (∃ a : ℝ, 0 < a ∧ ∀ (g : C(OnePoint ℕ, ℝ)) (r : ℝ), 0 ≤ r →
        (∀ x, |i g x| ≤ r) → ∀ y, a * |g y| ≤ r) ∧
      ∀ f : C(OnePoint (Psi A), ℝ), (∀ a : A, a ∉ s → f ↑(Psi.inr a) = f ∞) →
        ∃ g : C(OnePoint ℕ, ℝ), ∀ x, f x = i g x := by
  obtain ⟨d⟩ := Copy.exists_coordinates hA hs
  exact ⟨d.embed, d.embed_bounded, ⟨1 / 3, by norm_num, d.embed_lower⟩, d.embed_surj⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
