/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NovakMatching
import TopologyByExample.OpenProblems.Resolved.TwoLimits
import TopologyByExample.Spaces.NovakSuffixLevels
import TopologyByExample.Cardinals.CountableExtent
import TopologyByExample.Cardinals.SparseTwin002

/-!
# A selection in Novák's construction with countable extent

The points of Novák's space can be selected so that every sequence in the countable power of the
set of selected points has a cluster point in this power. We list all sequences in the countable
power of the space of ultrafilters on `ℕ`, each of them after every stage of a recursion of
length `2 ^ 𝔠`, and add the coordinates of a suitable cluster point at each stage.

The countable power of the resulting space has countable extent: an uncountable subset contains
distinct points `b n` such that in each coordinate the points `b n` are finally equal to a fixed
natural number or finally nonprincipal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Filter Topology
open TopologyByExample.NovakAccumulation TopologyByExample.NovakInvolution

namespace TopologyByExample.OpenProblems.Resolved.NovakCountableExtent

open NovakMatching

/-- There are at most `2 ^ 𝔠` sequences in the countable power. -/
private theorem mk_sequences : #(ℕ → ℕ → Ultrafilter ℕ) ≤ κ := by
  rw [← power_def, ← power_def, mk_nat, ← power_mul, aleph0_mul_aleph0, cardinal_ambient,
    ← power_mul, mul_aleph0_eq aleph0_le_continuum]

/-- A fresh eligible point can be added to a small set. -/
theorem exists_fresh {Q : Set (Ultrafilter ℕ)} (hQ : #Q < κ) (a : Stage) :
    ∃ x ∈ eligible (enumeration a), x ∉ Q := by
  refine not_subset.mp fun h ↦ hQ.not_ge ?_
  exact (cardinal_eligible (enumeration a)).ge.trans (mk_le_mk_of_subset h)

/-- A set of points with cluster points for all sequences in its countable power. -/
private theorem exists_points : ∃ P : Set (Ultrafilter ℕ), (∀ p ∈ P, p ∉ principals) ∧
    (∀ p ∈ P, ∀ q ∈ P, p ≠ extension q) ∧
    (∃ f : Stage → Ultrafilter ℕ, Function.Injective f ∧ (∀ a, f a ∈ P) ∧
      ∀ a, f a ∈ eligible (enumeration a)) ∧
    ∀ s : ℕ → ℕ → Ultrafilter ℕ, (∀ n k, s n k ∈ P) →
      ∃ y : ℕ → Ultrafilter ℕ, MapClusterPt y atTop s ∧ ∀ k, y k ∈ P := by
  obtain ⟨e, he⟩ := exists_listing mk_sequences
  obtain ⟨Z, hZ, hrel⟩ := exists_stages (B := ∅)
    (rel := fun x y : Ultrafilter ℕ ↦ x ∉ principals ∧ x ≠ extension y)
    (Req := fun a R Z ↦ (∃ x ∈ Z, x ∉ R ∧ x ∈ eligible (enumeration a)) ∧
      ((∀ n k, e a n k ∈ R) → ∃ y : ℕ → Ultrafilter ℕ, MapClusterPt y atTop (e a) ∧
        ∀ k, y k ∈ Z))
    ((mk_eq_zero _).trans_lt (aleph0_pos.trans aleph0_lt_kappa))
    (fun x hx ↦ absurd hx (notMem_empty x)) (fun a R _ hR hr ↦ by
      obtain ⟨x, hx, hxR⟩ := exists_fresh (Q := R ∪ extension '' R) ((mk_union_le _ _).trans_lt
        (add_lt_of_lt aleph0_lt_kappa.le hR (mk_image_le.trans_lt hR))) a
      have hxp : x ∉ principals := fun h ↦ hx.2 (Or.inr h)
      have h1 : ∀ p ∈ insert x R, ∀ q ∈ insert x R, p ∉ principals ∧ p ≠ extension q := by
        rintro p (rfl | hp) q (rfl | hq)
        · exact ⟨hxp, (extension_ne _).symm⟩
        · exact ⟨hxp, fun h ↦ hxR (Or.inr ⟨q, hq, h.symm⟩)⟩
        · refine ⟨(hr p hp p hp).1, fun h ↦ hxR (Or.inr ⟨p, hp, ?_⟩)⟩
          rw [h, extension_involutive]
        · exact hr p hp q hq
      by_cases hs : ∀ n k, e a n k ∈ R
      · have h2 : #(insert x R : Set (Ultrafilter ℕ)) < κ := (mk_insert_le).trans_lt
          (add_lt_of_lt aleph0_lt_kappa.le hR (one_lt_aleph0.trans aleph0_lt_kappa))
        obtain ⟨y, hy, hyp, hyR, hyy⟩ := TwoLimits.exists_cluster h2
          (fun p hp ↦ (h1 p hp p hp).1) (fun p hp q hq ↦ (h1 p hp q hq).2)
          (s := e a) fun n k ↦ Or.inr (hs n k)
        refine ⟨insert x (range y), (countable_range y).insert x, ?_,
          ⟨x, mem_insert _ _, fun h ↦ hxR (Or.inl h), hx⟩,
          fun _ ↦ ⟨y, hy, fun k ↦ Or.inr (mem_range_self k)⟩⟩
        have h3 : R ∪ insert x (range y) = insert x R ∪ range y := by
          rw [union_insert, insert_union]
        rw [h3]
        rintro p (hp | ⟨k, rfl⟩) q (hq | ⟨l, rfl⟩)
        · exact h1 p hp q hq
        · refine ⟨(h1 p hp p hp).1, fun h ↦ hyR l p hp ?_⟩
          rw [h, extension_involutive]
        · exact ⟨hyp k, hyR k q hq⟩
        · exact ⟨hyp k, hyy k l⟩
      · refine ⟨{x}, countable_singleton x, ?_,
          ⟨x, rfl, fun h ↦ hxR (Or.inl h), hx⟩, fun h ↦ absurd h hs⟩
        rw [union_singleton]
        exact h1)
  rw [empty_union] at hrel
  choose f hfZ hfR hfe using fun a ↦ (hZ a).1
  refine ⟨⋃ a, Z a, fun p hp ↦ (hrel p hp p hp).1, fun p hp q hq ↦ (hrel p hp q hq).2,
    ⟨f, fun a b hab ↦ ?_, fun a ↦ mem_iUnion.mpr ⟨a, hfZ a⟩, hfe⟩, fun s hs ↦ ?_⟩
  · by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hfR b (mem_before h (hab ▸ hfZ a))
    · exact hfR a (mem_before h (hab ▸ hfZ b))
  · choose b hb using fun p : ℕ × ℕ ↦ mem_iUnion.mp (hs p.1 p.2)
    obtain ⟨a, ha⟩ := exists_forall_lt b
    obtain ⟨c, hac, rfl⟩ := he s a
    obtain ⟨y, hy, hyZ⟩ := (hZ c).2 fun n k ↦
      mem_before ((ha (n, k)).trans hac) (hb (n, k))
    exact ⟨y, hy, fun k ↦ mem_iUnion.mpr ⟨c, hyZ k⟩⟩

/-- An uncountable set of points of a countable power contains distinct points `b n` which agree
with a fixed point `a` of the set in the first `n` coordinates, up to a countable coding. -/
private theorem exists_convergent {X C : Type} [Countable C] (c : X → C) {A : Set (ℕ → X)}
    (hA : ¬ A.Countable) : ∃ a ∈ A, ∃ b : ℕ → ℕ → X, Function.Injective b ∧ (∀ n, b n ∈ A) ∧
      ∀ n, ∀ k < n, c (b n k) = c (a k) := by
  let r (n : ℕ) (a : ℕ → X) : Fin n → C := fun k ↦ c (a k)
  let bad : Set (ℕ → X) := ⋃ p : Σ n : ℕ, (Fin n → C),
    {a | a ∈ A ∧ r p.1 a = p.2 ∧ {b | b ∈ A ∧ r p.1 b = p.2}.Countable}
  have hbad : bad.Countable := countable_iUnion fun p ↦ by
    by_cases h : {b | b ∈ A ∧ r p.1 b = p.2}.Countable
    · exact h.mono fun a (ha : _ ∧ _ ∧ _) ↦ And.intro ha.1 ha.2.1
    · exact countable_empty.mono fun a (ha : _ ∧ _ ∧ _) ↦ (h ha.2.2).elim
  obtain ⟨a, ha, hab⟩ := not_subset.mp fun h ↦ hA (hbad.mono h)
  have hinf (n : ℕ) : {b | b ∈ A ∧ r n b = r n a}.Infinite := fun h ↦
    hab (mem_iUnion.mpr ⟨⟨n, r n a⟩, ha, rfl, h.countable⟩)
  obtain ⟨b, hb, hbA⟩ := NovakSuffixLevels.exists_injective_choice _ hinf
  exact ⟨a, ha, b, hb, fun n ↦ (hbA n).1, fun n k hk ↦ congrFun (hbA n).2 ⟨k, hk⟩⟩

/-- There is a selection for which the countable power of the space has countable extent. -/
theorem exists_selection_countable : ∃ f, Cardinals.Standard.NovakSelection f ∧
    Cardinals.extent (ℕ → ↥(principals ∪ range f)) = ℵ₀ := by
  classical
  obtain ⟨P, hP, hd, ⟨f₀, hf₀, hfP, hfe⟩, hcl⟩ := exists_points
  obtain ⟨f, hf, rfl⟩ := exists_selection hP hd hf₀ hfP hfe
  refine ⟨f, hf, Cardinals.extent_eq_aleph0_iff.mpr fun A hA ↦ ?_⟩
  let X := ↥(principals ∪ range f)
  have : Countable principals := principals_countable.to_subtype
  let c : X → Option principals := fun x ↦
    if h : x.val ∈ principals then some ⟨x.val, h⟩ else none
  have hc₁ {x y : X} (hx : x.val ∈ principals) (h : c x = c y) : x = y := by
    by_cases hy : y.val ∈ principals
    · simp only [c, dite_eq_left hx, dite_eq_left hy, Option.some.injEq, Subtype.mk.injEq] at h
      exact Subtype.ext h
    · simp only [c, dite_eq_left hx, dite_eq_right hy, reduceCtorEq] at h
  obtain ⟨a, -, b, hbi, hbA, hba⟩ := exists_convergent c hA
  have p₀ : Stage := (exists_forall_lt (Empty.elim : Empty → Stage)).choose
  let s (n k : ℕ) : Ultrafilter ℕ := if (b n k).val ∈ range f then (b n k).val else f p₀
  obtain ⟨y, hy, hyP⟩ := hcl s fun n k ↦ by
    by_cases h : (b n k).val ∈ range f
    · simp only [s, ite_eq_left h]
      exact h
    · simp only [s, ite_eq_right h]
      exact mem_range_self p₀
  let z : ℕ → X := fun k ↦ if (a k).val ∈ principals then a k else ⟨y k, Or.inr (hyP k)⟩
  obtain ⟨u, hu, hut⟩ := mapClusterPt_iff_ultrafilter.mp hy
  have hlim : Tendsto b u (𝓝 z) := by
    refine tendsto_pi_nhds.mpr fun k ↦ ?_
    have hk : ∀ᶠ n in (u : Filter ℕ), k < n := (eventually_gt_atTop k).filter_mono hu
    by_cases ha : (a k).val ∈ principals
    · have hz : z k = a k := ite_eq_left ha
      rw [hz]
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [hk] with n hn
      exact hc₁ ha (hba n k hn).symm
    · have hz : (z k).val = y k := congrArg Subtype.val (ite_eq_right ha)
      refine tendsto_subtype_rng.mpr ?_
      rw [hz]
      refine (tendsto_pi_nhds.mp hut k).congr' ?_
      filter_upwards [hk] with n hn
      have h1 : (b n k).val ∉ principals := fun h ↦ ha (hc₁ h (hba n k hn) ▸ h)
      exact ite_eq_left ((b n k).property.resolve_left h1)
  refine ⟨z, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
  have h1 : ∀ᶠ n in (u : Filter ℕ), b n ≠ z := by
    by_cases h : ∃ m, b m = z
    · obtain ⟨m, hm⟩ := h
      exact ((eventually_gt_atTop m).filter_mono hu).mono fun n hn ↦ hm ▸ hbi.ne hn.ne'
    · exact Eventually.of_forall fun n hn ↦ h ⟨n, hn⟩
  obtain ⟨n, hnU, hnz⟩ := ((hlim.eventually hU).and h1).exists
  exact ⟨b n, ⟨hnU, hbA n⟩, hnz⟩

/-- The extent of the square is at most that of the countable power. -/
theorem extent_square_le (X : Type) [TopologicalSpace X] [T2Space X] :
    Cardinals.extent (X × X) ≤ Cardinals.extent (ℕ → X) := by
  let g : X × X → ℕ → X := fun p n ↦ if n = 0 then p.1 else p.2
  have hg : Continuous g := continuous_pi fun n ↦ by
    by_cases h : n = 0
    · simpa only [g, ite_eq_left h] using continuous_fst
    · simpa only [g, ite_eq_right h] using continuous_snd
  have h : Function.LeftInverse (fun x : ℕ → X ↦ (x 0, x 1)) g := fun p ↦ rfl
  exact Cardinals.extent_le_of_isClosedEmbedding
    (h.isClosedEmbedding ((continuous_apply 0).prodMk (continuous_apply 1)) hg)

end TopologyByExample.OpenProblems.Resolved.NovakCountableExtent
