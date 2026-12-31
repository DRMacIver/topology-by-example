/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Diagonal

/-!
# Adding almost disjoint members

Near a free ultrafilter, keep an infinite set on which all the
recorded coordinates have the desired limits. Split this set in two
to keep a representative for the same projected point after adding
the other piece to the family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.PsiRemainder

open Set Filter Topology

variable {K : Type} {c : K → OmegaOne → unitInterval}
  {d e : Frame} {p q : Ultrafilter ℕ} {A B : Set ℕ} {x : K}

private theorem pick {J : Type} [Countable J] (hp : Free p) (hA : A ∈ p)
    (S : J → Set ℕ) (hS : ∀ j, S j ∈ p) :
    ∃ D ⊆ A, D.Infinite ∧ ∀ q, Free q → D ∈ q → ∀ j, S j ∈ q := by
  obtain ⟨a, hm, hf, ha⟩ := agenda J
  have hv (i : ℕ) : ∃ n ≥ i, n ∈ A ∧ ∀ j ∈ a i, n ∈ S j := by
    have hn : ∀ᶠ n in (p : Filter ℕ), i ≤ n := hp.atTop_le (eventually_ge_atTop i)
    have ha : ∀ᶠ n in (p : Filter ℕ), n ∈ A := hA
    have h : ∀ᶠ n in (p : Filter ℕ), ∀ j ∈ a i, n ∈ S j :=
      (eventually_all_finite (hf i)).mpr (fun j _ ↦ hS j)
    exact (hn.and (ha.and h)).exists
  choose f hb hA' hv' using hv
  refine ⟨range f, range_subset_iff.mpr hA', ?_, ?_⟩
  · intro h
    obtain ⟨m, hm⟩ := h.bddAbove
    exact Nat.not_succ_le_self m ((hb _).trans (hm (mem_range_self (m + 1))))
  · intro q hq hD j
    obtain ⟨i, hi⟩ := ha j
    filter_upwards [hD, hq ((finite_Iio i).image f).compl_mem_cofinite] with n hn hni
    obtain ⟨l, rfl⟩ := hn
    exact hv' l j (hm (le_of_not_gt fun hn ↦ hni ⟨l, hn, rfl⟩) hi)

/-- All free ultrafilters containing `A` avoid the old sets and have target `x`. -/
def Section (c : K → OmegaOne → unitInterval) (d : Frame) (A : Set ℕ) (x : K) :=
  ∀ q, Free q → A ∈ q → Avoids d q ∧ Matches c d q x

theorem section_at (hs : Small d) (hp : Free p) (ha : Avoids d p)
    (hm : Matches c d p x) (hA : A ∈ p) (f : ℕ → unitInterval) :
    ∃ D ⊆ A, D.Infinite ∧ Section c d D x ∧
      ∀ q, Free q → D ∈ q → Ultrafilter.extend f q = Ultrafilter.extend f p := by
  let F := insert f (Prod.snd '' d.coords)
  have hF : F.Countable := (hs.2.image Prod.snd).insert _
  have : Countable d.sets := hs.1.to_subtype
  have : Countable F := hF.to_subtype
  let S : d.sets ⊕ (F × ℕ) → Set ℕ :=
    Sum.elim (fun a ↦ a.valᶜ)
      (fun u ↦ {n | Close (u.1.val n) (Ultrafilter.extend u.1.val p) u.2})
  have hS (j) : S j ∈ p := by
    rcases j with a | ⟨g, m⟩
    · exact Ultrafilter.compl_mem_iff_notMem.mpr (ha a.val a.prop)
    · exact close_of_tendsto (ext_lim g.val p) m
  obtain ⟨D, hD, hi, H⟩ := pick hp hA S hS
  have he (q) (hq : Free q) (hd : D ∈ q) (g : F) :
      Ultrafilter.extend g.val q = Ultrafilter.extend g.val p := by
    apply ultrafilter_extend_eq_iff.mpr
    change Tendsto g.val (q : Filter ℕ) _
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨m, hm'⟩ := exists_nat_one_div_lt hε
    filter_upwards [H q hq hd (.inr (g, m))] with n hn
    exact lt_trans hn hm'
  refine ⟨D, hD, hi, fun q hq hd ↦ ⟨?_, ?_⟩, fun q hq hd ↦
    he q hq hd ⟨f, mem_insert ..⟩⟩
  · intro B hB
    exact Ultrafilter.compl_mem_iff_notMem.mp (H q hq hd (.inl ⟨B, hB⟩))
  · intro t ht
    exact (he q hq hd ⟨t.2, mem_insert_of_mem f (mem_image_of_mem Prod.snd ht)⟩).trans (hm t ht)

theorem split_infinite (hi : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ ∃ D ⊆ A, D.Infinite ∧ Disjoint B D := by
  have : Infinite A := hi.to_subtype
  let f (n : ℕ) := (Infinite.natEmbedding A n).val
  have hf : Function.Injective f := Subtype.val_injective.comp (Infinite.natEmbedding A).injective
  have hs (g : ℕ → ℕ) : range (f ∘ g) ⊆ A :=
    range_subset_iff.mpr fun n ↦ (Infinite.natEmbedding A (g n)).prop
  let g := fun n : ℕ ↦ 2 * n
  let r := fun n : ℕ ↦ 2 * n + 1
  refine ⟨_, hs g, infinite_range_of_injective (hf.comp ?_),
    _, hs r, infinite_range_of_injective (hf.comp ?_), ?_⟩
  · exact fun i j h ↦ by unfold g at h; omega
  · exact fun i j h ↦ by unfold r at h; omega
  · rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have he : 2 * j + 1 = 2 * i := hf hj
    omega

theorem Section.mono (h : Section c d A x) (hs : B ⊆ A) : Section c d B x :=
  fun q hq hB ↦ h q hq (mem_of_superset hB hs)

theorem Section.union (h : Section c d A x) (h' : Section c d B x) :
    Section c d (A ∪ B) x := by
  intro q hq hu
  rcases Ultrafilter.eventually_or.mp hu with ha | hb
  · exact h q hq ha
  · exact h' q hq hb

/-- Include one more set while retaining all the chosen coordinates. -/
def adjoin (d : Frame) (A : Set ℕ) : Frame := ⟨insert A d.sets, d.coords⟩

theorem small_adjoin (hd : Small d) (A) : Small (adjoin d A) :=
  ⟨hd.1.insert _, hd.2⟩

theorem grows_adjoin (d : Frame) (A) : Grows d (adjoin d A) :=
  ⟨subset_insert .., Subset.rfl⟩

theorem valid_adjoin (hd : Valid c d) (ha : A.Infinite) (hs : Section c d A x)
    (hp : Free p) (hp' : Avoids d p) (hm : Matches c d p x) (hn : A ∉ p) :
    Valid c (adjoin d A) := by
  have had (B) (hb : B ∈ d.sets) : (A ∩ B).Finite := by
    by_contra h
    obtain ⟨q, hq, hi⟩ := free_mem h
    exact (hs q hq (mem_of_superset hi inter_subset_left)).1 B hb
      (mem_of_superset hi inter_subset_right)
  constructor
  · rintro B (rfl | hb)
    · exact ha
    · exact hd.inf _ hb
  · rintro B (rfl | hb) C (rfl | hc) hne
    · exact (hne rfl).elim
    · exact had _ hc
    · rw [inter_comm]; exact had _ hb
    · exact hd.ad _ hb _ hc hne
  · rintro B (rfl | hb) u v hu hv hbu hbv t ht
    · exact ((hs u hu hbu).2 t ht).trans ((hs v hv hbv).2 t ht).symm
    · exact hd.agrees _ hb _ _ hu hv hbu hbv t ht
  · exact hd.total
  · intro y
    obtain ⟨q, hq, hq', hy⟩ := hd.onto y
    have hv {r} (hr : Avoids d r) (hr' : A ∉ r) : Avoids (adjoin d A) r := by
      rintro B (rfl | hb)
      · exact hr'
      · exact hr _ hb
    by_cases hA : A ∈ q
    · refine ⟨p, hp, hv hp' hn, ?_⟩
      intro t ht
      exact (hm t ht).trans (((hs q hq hA).2 t ht).symm.trans (hy t ht))
    · exact ⟨q, hq, hv hq' hA, hy⟩

end TopologyByExample.OpenProblems.Resolved.PsiRemainder
