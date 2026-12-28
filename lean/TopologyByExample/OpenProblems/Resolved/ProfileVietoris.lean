/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.CountableDiagonal
import TopologyByExample.Spaces.TreePiWeights.PPoints
import Mathlib.Tactic

/-!
# Pseudocompact Vietoris hyperspaces of Ψ-spaces under CH

Fix a free P-point ultrafilter. Build a maximal almost disjoint family
meeting every free image of this ultrafilter. Every sequence of isolated
points of the resulting Ψ-space has a limit along the fixed ultrafilter.
We show that the same holds for the corresponding finite sets in the
Vietoris hyperspace, which gives pseudocompactness by density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SetTheory TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.ProfileVietoris

open RecentProgress3Part2

section Hyperspace

variable {X : Type} [TopologicalSpace X] {D : Set X} {p : Ultrafilter ℕ}

private theorem approximate (hd : Dense D) {O : Set (VietorisHyperspace X)} (ho : IsOpen O) :
    ∀ K ∈ O, ∃ V : Set X, IsOpen V ∧ K.val ⊆ V ∧
      ∀ W ⊆ V, IsOpen W → K.val ⊆ W → ∃ F ⊆ W ∩ D, F.Finite ∧ F.Nonempty ∧
        ∀ L : VietorisHyperspace X, F ⊆ L.val → L.val ⊆ W → L ∈ O := by
  induction ho with
  | basic O h =>
    intro K hk
    rcases h with ⟨U, hu, rfl⟩ | ⟨U, hu, rfl⟩
    · refine ⟨U, hu, hk, fun W hw hw' kw ↦ ?_⟩
      obtain ⟨x, hx⟩ := hd.inter_open_nonempty W hw' (K.property.2.mono kw)
      exact ⟨{x}, singleton_subset_iff.mpr hx, finite_singleton x, singleton_nonempty x,
        fun _ _ hl ↦ hl.trans hw⟩
    refine ⟨univ, isOpen_univ, subset_univ _, fun W _ hw kw ↦ ?_⟩
    obtain ⟨x, hx⟩ := hd.inter_open_nonempty _ (hw.inter hu)
      (Set.Nonempty.mono (inter_subset_inter kw (Subset.refl U)) hk)
    exact ⟨{x}, singleton_subset_iff.mpr ⟨hx.1.1, hx.2⟩, finite_singleton x,
      singleton_nonempty x, fun _ hl _ ↦ ⟨x, hl rfl, hx.1.2⟩⟩
  | univ =>
    refine fun K _ ↦ ⟨univ, isOpen_univ, subset_univ _, fun W _ hw kw ↦ ?_⟩
    obtain ⟨x, hx⟩ := hd.inter_open_nonempty W hw (K.property.2.mono kw)
    exact ⟨{x}, singleton_subset_iff.mpr hx, finite_singleton x, singleton_nonempty x,
      fun _ _ _ ↦ mem_univ _⟩
  | inter O O' _ _ h h' =>
    rintro K ⟨hk, hk'⟩
    obtain ⟨V, hv, kv, hh⟩ := h K hk
    obtain ⟨V', hv', kv', hh'⟩ := h' K hk'
    refine ⟨V ∩ V', hv.inter hv', subset_inter kv kv', fun W hw ho kw ↦ ?_⟩
    obtain ⟨F, hf, fi, ne, hl⟩ := hh W (hw.trans inter_subset_left) ho kw
    obtain ⟨F', hf', fi', _, hl'⟩ := hh' W (hw.trans inter_subset_right) ho kw
    exact ⟨F ∪ F', union_subset hf hf', fi.union fi', ne.mono subset_union_left,
      fun L hL hw ↦ ⟨hl L (subset_union_left.trans hL) hw,
        hl' L (subset_union_right.trans hL) hw⟩⟩
  | sUnion S _ h =>
    rintro K ⟨O, ho, hk⟩
    obtain ⟨V, hv, kv, hh⟩ := h O ho K hk
    refine ⟨V, hv, kv, fun W hw hw' kw ↦ ?_⟩
    obtain ⟨F, hf, fi, ne, hl⟩ := hh W hw hw' kw
    exact ⟨F, hf, fi, ne, fun L hL hLW ↦ ⟨O, ho, hl L hL hLW⟩⟩

private theorem dense [T1Space X] (hd : Dense D) :
    Dense {K : VietorisHyperspace X | K.val ⊆ D} := by
  intro K
  rw [mem_closure_iff]
  intro O ho hk
  obtain ⟨V, hv, kv, hh⟩ := approximate hd ho K hk
  obtain ⟨F, hf, fi, ne, hl⟩ := hh V Subset.rfl hv kv
  let L : VietorisHyperspace X := ⟨F, fi.isClosed, ne⟩
  exact ⟨L, hl L Subset.rfl (hf.trans inter_subset_left), hf.trans inter_subset_right⟩

private theorem limits (h : ∀ f : ℕ → X, (∀ n, f n ∈ D) →
    ∃ x, Tendsto f (p : Filter ℕ) (𝓝 x))
    (K : ℕ → VietorisHyperspace X) (hk : ∀ n, (K n).val ⊆ D) :
    ∃ L : VietorisHyperspace X, Tendsto K (p : Filter ℕ) (𝓝 L) := by
  let S := {x : X | ∃ f : ℕ → X, (∀ n, f n ∈ (K n).val) ∧ Tendsto f (p : Filter ℕ) (𝓝 x)}
  have hi (f : ℕ → X) (hf : ∀ n, f n ∈ (K n).val) :
      ∃ x ∈ S, Tendsto f (p : Filter ℕ) (𝓝 x) := by
    obtain ⟨x, hx⟩ := h f (fun n ↦ hk n (hf n))
    exact ⟨x, ⟨f, hf, hx⟩, hx⟩
  choose f hf using fun n ↦ (K n).property.2
  obtain ⟨x, hx, _⟩ := hi f hf
  refine ⟨⟨closure S, isClosed_closure, x, subset_closure hx⟩, tendsto_nhds_generateFrom_iff.mpr ?_⟩
  rintro _ (⟨U, hu, rfl⟩ | ⟨U, hu, rfl⟩) hU
  · change closure S ⊆ U at hU
    change ∀ᶠ n in (p : Filter ℕ), (K n).val ⊆ U
    by_contra hn
    have bad : ∀ᶠ n in (p : Filter ℕ), ¬(K n).val ⊆ U :=
      (show ∃ᶠ n in (p : Filter ℕ), ¬(K n).val ⊆ U from by simpa using hn).eventually
    have choose_bad (n) : ∃ y ∈ (K n).val, (¬(K n).val ⊆ U → y ∉ U) := by
      by_cases hv : (K n).val ⊆ U
      · exact ⟨f n, hf n, fun h ↦ (h hv).elim⟩
      obtain ⟨y, hy, hy'⟩ := not_subset.mp hv
      exact ⟨y, hy, fun _ ↦ hy'⟩
    choose g hg hg' using choose_bad
    obtain ⟨y, hy, ht⟩ := hi g hg
    obtain ⟨n, hn, hn'⟩ :=
      (bad.and (ht.eventually (hu.eventually_mem (hU (subset_closure hy))))).exists
    exact hg' n hn hn'
  obtain ⟨y, hy, hy'⟩ := hU
  obtain ⟨z, hz, f, hf, ht⟩ := mem_closure_iff.mp hy U hu hy'
  exact (ht.eventually (hu.eventually_mem hz)).mono fun n hn ↦ ⟨f n, hf n, hn⟩

/-- Pseudocompactness of the Vietoris hyperspace from ultrafilter limits on a dense set. -/
public theorem pseudocompact [T1Space X] (hd : Dense D) (hp : IsFreeUltrafilter p)
    (h : ∀ f : ℕ → X, (∀ n, f n ∈ D) → ∃ x, Tendsto f (p : Filter ℕ) (𝓝 x)) :
    PseudocompactSpace (VietorisHyperspace X) := by
  constructor
  intro f
  suffices ∃ n : ℕ, ∀ K, |f K| ≤ n by
    obtain ⟨n, hn⟩ := this
    exact ⟨⟨n, forall_mem_range.mpr fun K ↦ (abs_le.mp (hn K)).2⟩,
      ⟨-(n : ℝ), forall_mem_range.mpr fun K ↦ (abs_le.mp (hn K)).1⟩⟩
  by_contra! hn
  have step (n : ℕ) : ∃ K : VietorisHyperspace X, K.val ⊆ D ∧ n < |f K| := by
    obtain ⟨L, hl⟩ := hn n
    obtain ⟨K, hk, hk'⟩ := (dense hd).inter_open_nonempty _
      (isOpen_lt (continuous_const (y := (n : ℝ))) f.continuous.abs) ⟨L, hl⟩
    exact ⟨K, hk', hk⟩
  choose K hk hn using step
  obtain ⟨L, ht⟩ := limits h K hk
  obtain ⟨m, hm⟩ := exists_nat_gt |f L|
  have hv : ∀ᶠ n in (p : Filter ℕ), m ≤ n :=
    hp (by rw [Nat.cofinite_eq_atTop]; exact eventually_ge_atTop m)
  have hw : ∀ᶠ n in (p : Filter ℕ), |f (K n)| < m :=
    ((f.continuous.abs.tendsto L).comp ht).eventually (gt_mem_nhds hm)
  obtain ⟨n, hmn, hnm⟩ := (hv.and hw).exists
  exact (not_lt_of_ge (Nat.cast_le.mpr hmn : (m : ℝ) ≤ n)) ((hn n).trans hnm)

end Hyperspace

section Combinatorics

variable {p : Ultrafilter ℕ}

private def Compatible (x y : Set ℕ) : Prop :=
  (x = y → x.Infinite) ∧ (x ≠ y → (x ∩ y).Finite)

private lemma flip (x y : Set ℕ) (h : Compatible x y) : Compatible y x := by
  refine ⟨fun he ↦ he.symm ▸ h.1 he.symm, fun hn ↦ ?_⟩
  rw [inter_comm]
  exact h.2 hn.symm

private lemma seed : ∃ A : Set (Set ℕ), A.Countable ∧ A.Infinite ∧
    ∀ x ∈ A, ∀ y ∈ A, Compatible x y := by
  obtain ⟨M, hm, _⟩ := exists_mad_family_card_continuum
  let e := hm.1.natEmbedding M
  let f := fun n ↦ (e n).val
  refine ⟨range f, countable_range f,
    infinite_range_of_injective (Subtype.val_injective.comp e.injective), ?_⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  exact ⟨fun _ ↦ hm.2.1.1 _ (e i).property, hm.2.1.2 _ (e i).property _ (e j).property⟩

private lemma large {f : ℕ → ℕ} (hf : Tendsto f (p : Filter ℕ) cofinite)
    {S : Set ℕ} (hs : f ⁻¹' S ∈ p) : S.Infinite := by
  intro h
  exact (Filter.nonempty_of_mem (inter_mem (show f ⁻¹' S ∈ (p : Filter ℕ) from hs)
    (hf (h.compl_mem_cofinite)))).elim fun _ hx ↦ hx.2 hx.1

private def Traces (p : Ultrafilter ℕ) (A : Set (Set ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, Tendsto f (p : Filter ℕ) cofinite → ∃ a ∈ A, f ⁻¹' a ∈ p

private lemma family (ch : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (hp : IsPPointUltrafilter p) : ∃ A, IsMADFamily A ∧ Traces p A := by
  classical
  obtain ⟨B, hc, hi, hb⟩ := seed
  let P (f : ℕ → ℕ) (A : Set (Set ℕ)) :=
    Tendsto f (p : Filter ℕ) cofinite ∧ ∀ a ∈ A, f ⁻¹' a ∉ p
  have step (f : ℕ → ℕ) (A : Set (Set ℕ)) (hs : B ⊆ A) (ha : A.Countable)
      (hf : P f A) : ∃ x, f ⁻¹' x ∈ p ∧ Compatible x x ∧ ∀ y ∈ A, Compatible x y := by
    obtain ⟨e, he⟩ := ha.exists_surjective (hi.nonempty.mono hs)
    obtain ⟨S, hS, hd⟩ := (TreePiWeights.pPoint_iff hp.1).mp hp
      (fun n ↦ (f ⁻¹' (e n).val)ᶜ)
      (fun n ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hf.2 _ (e n).property))
    have hm : f ⁻¹' (f '' S) ∈ p :=
      mem_of_superset (show S ∈ (p : Filter ℕ) from hS) (subset_preimage_image f S)
    have ht := large hf.1 hm
    refine ⟨f '' S, hm, ⟨fun _ ↦ ht, fun hn ↦ (hn rfl).elim⟩, fun y hy ↦ ⟨fun _ ↦ ht, ?_⟩⟩
    obtain ⟨n, hn⟩ := he ⟨y, hy⟩
    specialize hd n
    rw [hn] at hd
    intro _
    apply (hd.image f).subset
    rintro _ ⟨⟨k, hk, rfl⟩, h⟩
    exact ⟨k, ⟨hk, fun hm ↦ hm h⟩, rfl⟩
  have ht : #(ℕ → ℕ) ≤ 𝔠 := by rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
  obtain ⟨A, hs, ha, hf⟩ := CountableDiagonal.build ch ht hc Compatible flip hb P
    (fun f a ↦ f ⁻¹' a ∈ p)
    (fun _ _ _ h he ↦ ⟨he.1, fun a hA ↦ he.2 a (h hA)⟩) step
  have hit : Traces p A := by
    intro f h
    by_contra! hn
    obtain ⟨a, ha, he⟩ := hf f ⟨h, hn⟩
    exact hn _ ha he
  refine ⟨A, ⟨hi.mono hs, ⟨fun x hx ↦ (ha _ hx _ hx).1 rfl,
    fun x hx y hy ↦ (ha _ hx _ hy).2⟩, ?_⟩, hit⟩
  intro C hC hsub
  refine Subset.antisymm (fun x hx ↦ ?_) hsub
  let e := (hC.1 x hx).natEmbedding x
  let f := fun n ↦ (e n).val
  have he : Function.Injective f := Subtype.val_injective.comp e.injective
  have htf : Tendsto f (p : Filter ℕ) cofinite := he.tendsto_cofinite.mono_left hp.1
  obtain ⟨a, hA, hm⟩ := hit f htf
  by_contra hn
  apply large htf (S := a ∩ x) _ (hC.2 a (hsub hA) x hx (by rintro rfl; contradiction))
  exact mem_of_superset (show f ⁻¹' a ∈ (p : Filter ℕ) from hm) fun n h ↦ ⟨h, (e n).property⟩

end Combinatorics

private lemma psi_t1 (A : Set (Set ℕ)) : @T1Space (ℕ ⊕ A) (psiTopology A) := by
  let := psiTopology A
  constructor
  intro x
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_forall_mem_open]
  rintro (n | a) h
  · exact ⟨_, singleton_subset_iff.mpr h, isOpen_generateFrom_of_mem (Or.inl ⟨n, rfl⟩), rfl⟩
  cases x with
  | inl n =>
    refine ⟨_, ?_, isOpen_generateFrom_of_mem (Or.inr ⟨a, {n}, rfl⟩), Or.inl rfl⟩
    rintro _ (rfl | ⟨m, hm, rfl⟩)
    · exact h
    simpa using hm.2
  | inr b =>
    refine ⟨_, ?_, isOpen_generateFrom_of_mem (Or.inr ⟨a, ∅, rfl⟩), Or.inl rfl⟩
    rintro _ (rfl | ⟨m, _, rfl⟩)
    · exact h
    simp

private lemma tip {A : Set (Set ℕ)} (a : A) {p : Filter ℕ} {f : ℕ → ℕ}
    (hf : Tendsto f p cofinite) (hm : f ⁻¹' a.val ∈ p) :
    Tendsto (fun n ↦ Sum.inl (f n)) p (@nhds _ (psiTopology A) (Sum.inr a)) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro _ (⟨i, rfl⟩ | ⟨b, F, rfl⟩) h
  · simp at h
  obtain rfl : a = b := by simpa using h
  exact mem_of_superset (inter_mem hm (hf F.finite_toSet.compl_mem_cofinite))
    fun n hn ↦ Or.inr ⟨f n, hn, rfl⟩

/-- Under CH some Mrówka–Isbell space of a MAD family has pseudocompact Vietoris
hyperspace. -/
public theorem op1723 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HrusakZfcMadFamilyPseudocompactVietorisHyperspace := by
  obtain ⟨p, hp⟩ := existsPPointUltrafilter_of_ch ch
  obtain ⟨A, ha, h⟩ := family ch hp
  let := psiTopology A
  let : T1Space (ℕ ⊕ A) := psi_t1 A
  have hd : Dense (range (Sum.inl : ℕ → ℕ ⊕ A)) := by
    rintro (n | a)
    · exact subset_closure (mem_range_self n)
    let e := (ha.2.1.1 a.val a.property).natEmbedding a.val
    let f := fun n ↦ (e n).val
    have ht : Tendsto f cofinite cofinite :=
      (Subtype.val_injective.comp e.injective).tendsto_cofinite
    exact mem_closure_of_tendsto (tip a ht (univ_mem' fun n ↦ (e n).property))
      (Eventually.of_forall fun n ↦ mem_range_self (f n))
  refine ⟨A, ha, pseudocompact hd hp.1 ?_⟩
  intro u hu
  choose f hf using hu
  have eq : (fun n ↦ Sum.inl (f n)) = u := funext hf
  rw [← eq]
  rcases (p.map f).le_cofinite_or_eq_pure with hfr | ⟨n, hn⟩
  · obtain ⟨a, ha, hm⟩ := h f hfr
    exact ⟨_, tip ⟨a, ha⟩ hfr hm⟩
  refine ⟨Sum.inl n, tendsto_const_nhds.congr' ?_⟩
  have hm : f ⁻¹' {n} ∈ p := Ultrafilter.mem_map.mp (by rw [hn]; simp)
  exact (show ∀ᶠ i in (p : Filter ℕ), f i = n from hm).mono fun _ hi ↦ congrArg _ hi.symm

assert_standard_axioms op1723

end TopologyByExample.OpenProblems.Resolved.ProfileVietoris
