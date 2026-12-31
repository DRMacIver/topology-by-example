/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LuzinLevels.Traces

/-!
# Realizing the countable Borel orders under CH

A positive additive set of level i almost contains a cylinder supported
strictly below i. This is incompatible with testing a color at rank i.
Together with the approximation by open sets in the full coloring space,
this proves the exact order.

The argument follows Miller's Luzin set construction in *Descriptive Set
Theory and Forcing*, Theorem 13.3. Taking a forest with a root of each
smaller rank allows the same argument at successors and limits.

The result under CH is due to Kunen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.LuzinLevels

open Set TopologicalSpace Cardinal PorterWoodsMonkSetTheory

namespace Sample

variable {ι : Type} [LinearOrder ι] [Countable ι] [WellFoundedLT ι] {a : ι}
  (S : Sample a) {L : ι → Set (Set S.Space)} (hL : Hierarchy L)

private lemma refine_cylinder {V : Set (proper a)}
    {A : Set S.Space} (ha : IsBorelSet A)
    (h : ¬ (S.coloring ⁻¹' V ∩ A).Countable) :
    ∃ x ∈ V, ∃ D : Set (Node ι), D.Finite ∧ (S.coloring ⁻¹' cyl x D \ A).Countable := by
  obtain ⟨U, hu, h₁, h₂⟩ := S.approximate ha
  have hn : (U ∩ V).Nonempty := by
    by_contra he
    refine h (h₂.mono ?_)
    exact fun y hy ↦ ⟨hy.2, fun hy' ↦ he ⟨_, hy', hy.1⟩⟩
  obtain ⟨x, hx, hxv⟩ := hn
  obtain ⟨D, hd, sub⟩ := cyl_basis hu hx
  refine ⟨x, hxv, D, hd, h₁.mono ?_⟩
  exact fun _ hy ↦ ⟨sub hy.1, hy.2⟩

include hL

/-- A positive trace at an additive level admits a cylinder using only lower
ranks, contained in the trace up to a countable set. -/
lemma low_cylinder {i : ι} {A : Set S.Space} (ha : A ∈ L i)
    {V : Set (proper a)} (h : ¬ (S.coloring ⁻¹' V ∩ A).Countable) :
    ∃ x ∈ V, ∃ D : Set (Node ι), D.Finite ∧ (∀ s ∈ D, rank a s < i) ∧
      (S.coloring ⁻¹' cyl x D \ A).Countable := by
  induction i using WellFoundedLT.induction generalizing A V with
  | ind i ih =>
    rcases (hL i A).mp ha with ho | ⟨f, hf, rfl⟩
    · obtain ⟨x, hx, hxa⟩ := (show (S.coloring ⁻¹' V ∩ A).Infinite from
        fun hf ↦ h hf.countable).nonempty
      obtain ⟨D, hd, he, hsub⟩ := S.leaf_basis ho hxa
      exact ⟨_, hx, D, hd, fun s hs ↦ (he s hs).trans_lt (WithBot.bot_lt_coe i),
        (sdiff_eq_empty.mpr hsub).symm ▸ countable_empty⟩
    · obtain ⟨n, hn⟩ : ∃ n, ¬ (S.coloring ⁻¹' V ∩ f n).Countable := by
        by_contra! he
        rw [inter_iUnion] at h
        exact h (countable_iUnion he)
      obtain ⟨j, hj, hmem⟩ := hf n
      have hb : IsBorelSet (f n) := by
        intro M ho hc hu
        simpa only [compl_compl] using hc _ (hL.borel hmem M ho hc hu)
      obtain ⟨x, hx, D, hd, hh⟩ := S.refine_cylinder hb hn
      obtain ⟨E, he, hle, hcomp⟩ := restrict_cyl x hd j
      refine ⟨x, hx, E, he, fun s hs ↦ (hle s hs).trans_lt (WithBot.coe_lt_coe.mpr hj), ?_⟩
      suffices hc : (S.coloring ⁻¹' cyl x E ∩ (f n)ᶜ).Countable by
        apply hc.mono
        exact fun _ hy ↦ ⟨hy.1, fun h' ↦ hy.2 (mem_iUnion.mpr ⟨n, h'⟩)⟩
      by_contra hbad
      obtain ⟨z, hz, F, hfin, hr, hcount⟩ := ih j hj hmem (V := cyl x E) hbad
      apply S.many ((cyl_open x hd).inter (cyl_open z hfin)) (hcomp z hz F hfin hr)
      refine (hh.union hcount).mono fun y hy ↦ ?_
      by_cases hy' : y ∈ f n
      · exact .inr ⟨hy.2, fun h' ↦ h' hy'⟩
      · exact .inl ⟨hy.1, hy'⟩

/-- The color at a vertex is Borel but cannot be tested at its own additive
level. A strictly lower cylinder still permits a different color there. -/
lemma lower {j : ι} (hj : j < a) : ∃ A : Set S.Space, IsBorelSet A ∧ A ∉ L j := by
  obtain ⟨s, hs⟩ := rank_exists a hj
  obtain ⟨x, -⟩ := extend (a := a) finite_empty (fun _ ↦ 0) (by simp)
  let k := x.val s
  let V (n : ℕ) := {y : proper a | y.val s = n}
  have ho (n) : IsOpen (V n) :=
    (isOpen_discrete {n}).preimage (show Continuous (fun y : proper a ↦ y.val s) from
      (continuous_apply s).comp continuous_subtypeVal)
  refine ⟨S.test s k, ?_, fun hm ↦ ?_⟩
  · intro M hop hc hu
    simpa only [compl_compl] using hc _ (hL.borel (S.test_rank hL s k hs.le) M hop hc hu)
  have h : ¬ (S.coloring ⁻¹' V k ∩ S.test s k).Countable := by
    change ¬ (S.test s k ∩ S.test s k).Countable
    rw [inter_self]
    exact S.many (ho k) ⟨x, rfl⟩
  obtain ⟨y, -, D, hd, hl, he⟩ := S.low_cylinder hL hm h
  have hsd : s ∉ D := fun hmem ↦ (hl s hmem).ne hs
  obtain ⟨z, hz, hn⟩ := cyl_variation y hd hsd k
  apply S.many ((cyl_open y hd).inter (ho (z.val s))) ⟨z, hz, rfl⟩
  apply he.mono
  exact fun _ ht ↦ ⟨ht.1, fun h' ↦ hn (Eq.trans (Eq.symm ht.2) h')⟩

end Sample

/-- Under CH the spectrum has no gap at any countable level with at least
two predecessors. -/
theorem op0767 (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ BorelOrderSpectrumOmitsIntermediateCountableOrdinal := by
  rintro ⟨ι, o, wf, a, b, hc, -, ⟨i, j, hi, hj⟩, -, h⟩
  have : Countable ι := mk_le_aleph0_iff.mp hc
  obtain ⟨S⟩ := sample_exists a hch
  obtain ⟨L, hL⟩ := hierarchy_exists ι S.Space
  exact h S.Space inferInstance inferInstance L hL
    ⟨fun _ hb ↦ S.upper hL hi hj hb, fun _ hja ↦ S.lower hL hja⟩

/-- The construction at index three has exact finite Borel order four. -/
theorem order_four (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X), SecondCountableTopology X ∧ MetrizableSpace X ∧
      HasExactFiniteBorelOrder X 4 := by
  obtain ⟨S⟩ := sample_exists (3 : ℕ) hch
  refine ⟨S.Space, inferInstance, inferInstance, inferInstance, by decide, ?_, ?_⟩
  · exact fun _ hb ↦ S.upper nat_hierarchy (show 0 < 1 by decide) (by decide) hb
  · exact fun _ hj ↦ S.lower nat_hierarchy hj

/-- Under CH the finite Borel order spectrum does not stop at three. -/
theorem op1760 (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ BorelOrderSpectrumFiniteWithMaxThree := by
  obtain ⟨Y, t, hs, hm, hy⟩ := order_four hch
  exact fun h ↦ h.2 Y 4 le_rfl hs hm hy

end TopologyByExample.OpenProblems.Resolved.LuzinLevels
