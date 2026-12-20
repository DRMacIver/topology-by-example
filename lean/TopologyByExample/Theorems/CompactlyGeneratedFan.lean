/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CpFan
import Mathlib.Topology.Ultrafilter
import Mathlib.Order.Filter.Finite
import Mathlib.Data.Nat.Pairing
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Cardinals.SpacesCore

/-!
# Strong fan tightness in compactly generated spaces

An independent family of subsets of the natural numbers gives a family
of cluster points of a sequence in a compact space. Countable tightness of a
continuous image allows a single point of the image to be reached along
infinitely many pairwise disjoint sets of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.FanTightness

/-! ## Combining selections at finitely many limits -/

section

variable {X : Type*} [TopologicalSpace X]

/-- A single selection approaches the given point on infinitely many disjoint index sets. -/
private def Rich (A : ℕ → Set X) (y : X) : Prop :=
  ∃ (S : ℕ → Set ℕ) (a : ℕ → X), (∀ n, a n ∈ A n) ∧ Pairwise (Disjoint on S) ∧
    ∀ i, y ∈ closure (a '' S i)

/-- Separate finitely many distinct ultrafilters by disjoint sets of indices. -/
private theorem disjoint_support {ι : Type*} [Finite ι] {f : ι → Ultrafilter ℕ}
    (hinj : Function.Injective f) :
    ∃ S : ι → Set ℕ, Pairwise (Disjoint on S) ∧ ∀ i, S i ∈ (f i : Filter ℕ) := by
  have hd : Pairwise (Disjoint on fun i ↦ (f i : Filter ℕ)) := fun _ _ h ↦
    Ultrafilter.disjoint_iff_not_le.mpr fun hl ↦ h (hinj (Ultrafilter.eq_of_le hl))
  obtain ⟨S, hs, hp⟩ := hd.exists_mem_filter_of_disjoint
  exact ⟨S, hp, hs⟩

/-- Each of the disjoint index sets supplies a distinct convergent ultrafilter. -/
private theorem rich_filters {A : ℕ → Set X} {y : X} (h : Rich A y) :
    ∃ (a : ℕ → X) (f : ℕ → Ultrafilter ℕ), (∀ n, a n ∈ A n) ∧
      Function.Injective f ∧ ∀ i, Tendsto a (f i : Filter ℕ) (𝓝 y) := by
  obtain ⟨S, a, ha, hd, hy⟩ := h
  have hc (i : ℕ) : MapClusterPt y (𝓟 (S i)) a := by
    rw [MapClusterPt, map_principal, ← mem_closure_iff_clusterPt]
    exact hy i
  choose f hf ht using fun i ↦ mapClusterPt_iff_ultrafilter.mp (hc i)
  refine ⟨a, f, ha, ?_, ht⟩
  intro i j he
  by_contra hne
  have hi := le_principal_iff.mp (hf i)
  rw [he] at hi
  obtain ⟨_, h₁, h₂⟩ := Filter.nonempty_of_mem (inter_mem hi (le_principal_iff.mp (hf j)))
  exact disjoint_left.mp (hd hne) h₁ h₂

private theorem distinct_choices {ι Y : Type*} [Finite ι] (f : ι → ℕ → Y)
    (hf : ∀ i, Function.Injective (f i)) :
    ∃ k : ι → ℕ, Function.Injective fun i ↦ f i (k i) := by
  classical
  suffices ∀ s : Set ι, s.Finite → ∃ k : ι → ℕ, InjOn (fun i ↦ f i (k i)) s by
    obtain ⟨k, hk⟩ := this univ (finite_univ)
    exact ⟨k, injOn_univ.mp hk⟩
  intro s hs
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨fun _ ↦ 0, injOn_empty _⟩
  | @insert i s hi hs ih =>
    obtain ⟨k, hk⟩ := ih
    let g (j : ι) := f j (k j)
    obtain ⟨l, hl⟩ : ∃ l, f i l ∉ g '' s := by
      by_contra! h
      exact infinite_range_of_injective (hf i) ((hs.image g).subset (range_subset_iff.mpr h))
    let k' (j : ι) := if j = i then l else k j
    have he (j : ι) (hj : j ∈ s) : f j (k' j) = g j := by
      have hji : j ≠ i := fun h ↦ hi (h ▸ hj)
      simp only [k', ite_eq_right hji, g]
    refine ⟨k', (injOn_insert hi).mpr ⟨fun j hj t ht h ↦ ?_, ?_⟩⟩
    · exact hk hj ht ((he j hj).symm.trans (h.trans (he t ht)))
    · rintro ⟨j, hj, h⟩
      apply hl
      exact ⟨j, hj, (he j hj).symm.trans (by simpa only [k', ite_eq_left] using h)⟩

private theorem retain_limits {A : ℕ → Set X} (ha : ∀ n, (A n).Nonempty)
    {F : Set X} (hF : F.Finite) (hr : ∀ y ∈ F, Rich A y) :
    ∃ b : ℕ → X, (∀ n, b n ∈ A n) ∧ F ⊆ closure (range b) := by
  classical
  have : Finite F := hF.to_subtype
  choose a f ha' hf ht using fun y : F ↦ rich_filters (hr y y.property)
  obtain ⟨k, hk⟩ := distinct_choices f hf
  obtain ⟨S, hS, hm⟩ := disjoint_support hk
  choose d hd using ha
  let b (n : ℕ) := if h : ∃ y, n ∈ S y then a h.choose n else d n
  have hb (y : F) (n : ℕ) (hn : n ∈ S y) : b n = a y n := by
    have h : ∃ z, n ∈ S z := ⟨y, hn⟩
    have he : h.choose = y := by
      by_contra hne
      exact disjoint_left.mp (hS hne) h.choose_spec hn
    simp only [b, dite_eq_left h, he]
  refine ⟨b, fun n ↦ ?_, fun y hy ↦ ?_⟩
  · unfold b
    split
    · exact ha' _ _
    exact hd _
  let z : F := ⟨y, hy⟩
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem (hm z) (ht z (k z) hu))
  exact ⟨b n, (hb z n hn).symm ▸ (show a z n ∈ U from hn'), mem_range_self _⟩

/-- Countable fan tightness gives strong fan tightness when every family of rows with a
common closure point either has a singleton witness or admits rich limits accumulating
at that point. -/
private theorem strong_of_rich (hf : FanTightness .fin X)
    (hx : ∀ (x : X) (A : ℕ → Set X), (∀ n, x ∈ closure (A n)) →
      (∃ n, ∃ b ∈ A n, x ∈ closure ({b} : Set X)) ∨ x ∈ closure {y | Rich A y}) :
    FanTightness .one X := by
  constructor
  intro x A ha
  have hn (n : ℕ) : (A n).Nonempty := by
    obtain ⟨y, -, hy⟩ := mem_closure_iff.mp (ha n) univ isOpen_univ (mem_univ x)
    exact ⟨y, hy⟩
  suffices ∃ b : ℕ → X, (∀ n, b n ∈ A n) ∧ x ∈ closure (range b) by
    obtain ⟨b, hb, ht⟩ := this
    refine ⟨fun n ↦ {b n}, fun n ↦ singleton_subset_iff.mpr (hb n),
      fun _ ↦ CoverGames.Size.allows_singleton _ _, ?_⟩
    exact closure_mono (range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, rfl⟩) ht
  by_cases h : ∃ n, ∃ b ∈ A n, x ∈ closure ({b} : Set X)
  · obtain ⟨n, y, hy, ht⟩ := h
    choose d hd using hn
    refine ⟨fun i ↦ if i = n then y else d i, fun i ↦ ?_, closure_mono ?_ ht⟩
    · change (if i = n then y else d i) ∈ A i
      split
      · subst i
        exact hy
      exact hd _
    exact singleton_subset_iff.mpr ⟨n, by simp⟩
  let C (i : ℕ) := {y | Rich (A ∘ Nat.pair i) y}
  have hc (i : ℕ) : x ∈ closure (C i) := by
    refine (hx x _ (fun j ↦ ha (Nat.pair i j))).resolve_left ?_
    rintro ⟨j, y, hy, ht⟩
    exact h ⟨_, y, hy, ht⟩
  obtain ⟨F, hF, hfin, ht⟩ := hf.out x C hc
  choose b hb hs using fun i ↦ retain_limits (A := A ∘ Nat.pair i)
    (fun j ↦ hn _) (F := F i) (hfin i) fun _ hy ↦ hF i hy
  let t (n : ℕ) := b (Nat.unpair n).1 (Nat.unpair n).2
  refine ⟨t, fun n ↦ ?_, closure_minimal (iUnion_subset fun i ↦ ?_) isClosed_closure ht⟩
  · simpa only [t, Function.comp_apply, Nat.pair_unpair] using
      hb (Nat.unpair n).1 (Nat.unpair n).2
  exact (hs i).trans (closure_mono (range_subset_iff.mpr fun j ↦
    ⟨Nat.pair i j, by simp only [t, Nat.unpair_pair]⟩))

end

/-! ## Disjoint sets of indices in compact spaces -/

open Cardinals

private abbrev Bit := ℕ × Set ℕ

private def pattern (b : Bit → Set ℕ) (A : Set Bit) (F : Finset Bit) : Set ℕ :=
  {n | ∀ p ∈ F, n ∈ b p ↔ p ∈ A}

private theorem patterns : ∃ b : Bit → Set ℕ, ∀ A F, (pattern b A F).Nonempty := by
  classical
  let e (p : Bit) : Set (ℕ ⊕ ℕ) := {Sum.inl p.1} ∪ Sum.inr '' p.2
  have he : Injective e := by
    intro p q h
    have h₁ : Sum.inl p.1 ∈ e q := h ▸ (show Sum.inl p.1 ∈ e p by simp [e])
    refine Prod.ext (by simpa [e] using h₁) (Set.ext fun a ↦ ?_)
    have h₂ : Sum.inr a ∈ e p ↔ Sum.inr a ∈ e q := by rw [h]
    simpa [e] using h₂
  obtain ⟨g, hg⟩ := exists_surjective_nat (IndepCarrier (ℕ ⊕ ℕ))
  refine ⟨fun p ↦ g ⁻¹' indepSet (e p), fun A F ↦ ?_⟩
  let P := (F.filter (· ∈ A)).image e
  let N := (F.filter (· ∉ A)).image e
  have hd : Disjoint P N := by
    rw [Finset.disjoint_left]
    intro t ht ht'
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp ht
    obtain ⟨q, hq, hh⟩ := Finset.mem_image.mp ht'
    obtain rfl := he hh
    exact (Finset.mem_filter.mp hq).2 (Finset.mem_filter.mp hp).2
  obtain ⟨a, ha, hn⟩ := (indepSet_bool_comb_infinite P N hd).nonempty
  obtain ⟨n, rfl⟩ := hg a
  refine ⟨n, fun p hp ↦ ⟨fun h ↦ by_contra fun h' ↦ ?_, fun h ↦ ?_⟩⟩
  · exact mem_iInter₂.mp hn (e p) (Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨hp, h'⟩)) h
  exact mem_iInter₂.mp ha (e p) (Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨hp, h⟩))

variable {K X : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace X]
  {u : ℕ → K}

private def realizes (b : Bit → Set ℕ) (u : ℕ → K) (A : Set Bit) (z : K) : Prop :=
  ∀ F, z ∈ closure (u '' pattern b A F)

private theorem realize {b : Bit → Set ℕ} {C : Set K} (hc : IsClosed C) {A : Set Bit}
    (h : ∀ F, (C ∩ closure (u '' pattern b A F)).Nonempty) :
    ∃ z ∈ C, realizes b u A z := by
  classical
  suffices (C ∩ ⋂ F, closure (u '' pattern b A F)).Nonempty by
    obtain ⟨z, hz, h'⟩ := this
    exact ⟨z, hz, mem_iInter.mp h'⟩
  apply hc.isCompact.inter_iInter_nonempty _ (fun _ ↦ isClosed_closure)
  intro G
  obtain ⟨z, hz, h'⟩ := h (G.biUnion id)
  refine ⟨z, hz, mem_iInter₂.mpr fun F hf ↦ closure_mono (image_mono ?_) h'⟩
  exact fun _ hn p hp ↦ hn p (Finset.mem_biUnion.mpr ⟨F, hf, hp⟩)

private def filled (i : ℕ) (A : Set Bit) := ∀ j < i, ∀ t, (j, t) ∈ A

private def stage (b : Bit → Set ℕ) (u : ℕ → K) (i : ℕ) (C : Set K) : Set K :=
  {z | z ∈ C ∧ ∃ A, filled i A ∧ {t | (i, t) ∈ A}.Countable ∧ realizes b u A z}

private theorem many_limits {b : Bit → Set ℕ} (hb : ∀ A F, (pattern b A F).Nonempty) (u : ℕ → K) :
    ∃ z, ∀ i, z ∈ closure (stage b u i univ) := by
  classical
  let C : ℕ → Set K := Nat.rec univ fun i c ↦ closure (stage b u i c)
  have hc (i : ℕ) : IsClosed (C i) := by
    cases i
    · exact isClosed_univ
    · exact isClosed_closure
  have hdec (i : ℕ) : C (i + 1) ⊆ C i := closure_minimal (fun _ h ↦ h.1) (hc i)
  have hreal (i : ℕ) (A : Set Bit) (ha : filled i A) : ∃ z ∈ C i, realizes b u A z := by
    induction i generalizing A with
    | zero =>
      refine realize (hc 0) fun F ↦ ?_
      obtain ⟨n, hn⟩ := hb A F
      exact ⟨u n, mem_univ _, subset_closure (mem_image_of_mem _ hn)⟩
    | succ i ih =>
      refine realize (hc (i + 1)) fun F ↦ ?_
      let B := {p ∈ A | p.1 ≠ i ∨ p ∈ F}
      have hB : filled i B :=
        fun j hj t ↦ ⟨ha j (Nat.lt_succ_of_lt hj) t, Or.inl hj.ne⟩
      obtain ⟨z, hz, hR⟩ := ih B hB
      have ht : {t | (i, t) ∈ B}.Countable := by
        refine (F.finite_toSet.image Prod.snd).countable.mono fun t h ↦ ?_
        exact ⟨(i, t), h.2.resolve_left (not_not.mpr rfl), rfl⟩
      refine ⟨z, subset_closure (s := stage b u i (C i)) ⟨hz, B, hB, ht, hR⟩,
        closure_mono (image_mono ?_) (hR F)⟩
      intro n hn p hp
      exact (hn p hp).trans ⟨fun h ↦ h.1, fun h ↦ ⟨h, Or.inr hp⟩⟩
  have hne (i : ℕ) : (C i).Nonempty := by
    obtain ⟨z, hz, -⟩ := hreal i univ (fun _ _ _ ↦ mem_univ _)
    exact ⟨z, hz⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    C hdec hne (hc 0).isCompact hc
  refine ⟨z, fun i ↦ closure_mono (s := stage b u i (C i)) ?_ (mem_iInter.mp hz (i + 1))⟩
  exact fun _ h ↦ ⟨mem_univ _, h.2⟩

section
variable [CountablyTightSpace X]

private theorem splits {f : K → X} (hf : Continuous f) (u : ℕ → K) :
    ∃ (z : K) (S : ℕ → Set ℕ), Pairwise (Disjoint on S) ∧
      ∀ i, f z ∈ closure ((f ∘ u) '' S i) := by
  classical
  obtain ⟨b, hb⟩ := patterns
  obtain ⟨z, hz⟩ := many_limits hb u
  have step (i : ℕ) : ∃ t : Set ℕ, ∀ r : ℕ → Set ℕ,
      f z ∈ closure ((f ∘ u) '' {n | n ∉ b (i, t) ∧ ∀ j < i, n ∈ b (j, r j)}) := by
    have h : f z ∈ closure (f '' stage b u i univ) :=
      image_closure_subset_closure_image hf ⟨z, hz i, rfl⟩
    obtain ⟨C, hc, hcc, hcl⟩ := CountablyTightSpace.out _ _ h
    have : Countable C := hcc
    have choices (y : C) : ∃ (v : K) (A : Set Bit), filled i A ∧
        {t | (i, t) ∈ A}.Countable ∧ realizes b u A v ∧ f v = y := by
      obtain ⟨v, ⟨-, A, ha, ht, hv⟩, he⟩ := hc y.property
      exact ⟨v, A, ha, ht, hv, he⟩
    choose v A ha ht hv he using choices
    have hct := countable_iUnion ht
    have hn : ¬ (univ : Set (Set ℕ)).Countable := by
      intro hh
      have : Countable (Set ℕ) := countable_univ_iff.mp hh
      obtain ⟨e, h⟩ := Countable.exists_injective_nat (Set ℕ)
      exact cantor_injective e h
    obtain ⟨t, -, hnt⟩ := not_subset.mp (fun h ↦ hn (hct.mono h))
    refine ⟨t, fun r ↦ closure_minimal ?_ isClosed_closure hcl⟩
    intro w hw
    let y : C := ⟨w, hw⟩
    let F := insert (i, t) ((Finset.range i).image fun j ↦ (j, r j))
    have hm : pattern b (A y) F ⊆ {n | n ∉ b (i, t) ∧ ∀ j < i, n ∈ b (j, r j)} := by
      intro n h
      refine ⟨fun h' ↦ hnt (mem_iUnion.mpr ⟨y, (h _ (Finset.mem_insert_self _ _)).mp h'⟩),
        fun j hj ↦ (h (j, r j) ?_).mpr (ha y j hj _)⟩
      exact Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hj))
    rw [image_comp]
    exact image_closure_subset_closure_image hf
      ⟨v y, closure_mono (image_mono hm) (hv y F), he y⟩
  choose t ht using step
  let S (i : ℕ) := {n | n ∉ b (i, t i) ∧ ∀ j < i, n ∈ b (j, t j)}
  refine ⟨z, S, ?_, fun i ↦ ht i t⟩
  intro i j hij
  apply Set.disjoint_left.mpr
  intro n hi hj
  rcases lt_or_gt_of_ne hij with h | h
  · exact hi.1 (hj.2 i h)
  exact hj.1 (hi.2 j h)

private theorem rich_of_sequence {f : K → X} (hf : Continuous f)
    {A : ℕ → Set X} (d : ℕ → X) (hd : ∀ n, d n ∈ A n)
    (u : ℕ → K) (r : ℕ → ℕ) (hr : Injective r)
    (a : ℕ → X) (ha : ∀ n, a n ∈ A (r n))
    (hu : ∀ n, f (u n) ∈ closure ({a n} : Set X)) :
    ∃ z, Rich A (f z) := by
  obtain ⟨z, S, hdis, hs⟩ := splits hf u
  let g := Function.extend r a d
  refine ⟨z, fun i ↦ r '' S i, g, ?_, fun _ _ h ↦ disjoint_image_of_injective hr (hdis h), ?_⟩
  · intro n
    by_cases h : ∃ k, r k = n
    · obtain ⟨k, rfl⟩ := h
      rw [show g (r k) = a k from hr.extend_apply _ _ _]
      exact ha k
    rw [show g n = d n from Function.extend_apply' _ _ _ h]
    exact hd n
  intro i
  refine closure_minimal ?_ isClosed_closure (hs i)
  rintro _ ⟨n, hn, rfl⟩
  refine closure_mono (singleton_subset_iff.mpr ?_) (hu n)
  exact ⟨r n, mem_image_of_mem _ hn, hr.extend_apply _ _ _⟩

end

/-! ## Testing closedness on compact sets -/

private theorem strong_of_local_test (hf : FanTightness .fin X)
    (test : ∀ (U : Set X) (D : ℕ → Set X), IsOpen U → (∀ n, IsClosed (D n)) →
      (∀ L ⊆ U, IsCompact L → {n | (L ∩ D n).Nonempty}.Finite) →
        IsClosed (Uᶜ ∪ ⋃ n, D n)) : FanTightness .one X := by
  have := hf.countablyTight
  apply strong_of_rich hf
  intro x A ha
  refine or_iff_not_imp_left.mpr fun h ↦ mem_closure_iff.mpr fun U hu hxu ↦ ?_
  obtain ⟨B, hb, hfin, hcl⟩ := hf.out x A ha
  let D (n : ℕ) := ⋃ a ∈ B n, closure ({a} : Set X)
  have hc (n : ℕ) : IsClosed (D n) :=
    Set.Finite.isClosed_biUnion (hfin n) fun _ _ ↦ isClosed_closure
  by_contra hn
  have hx : x ∈ Uᶜ ∪ ⋃ n, D n := by
    refine closure_minimal ?_ (test U D hu hc ?_) hcl
    · intro a haa
      obtain ⟨i, hi⟩ := mem_iUnion.mp haa
      exact Or.inr (mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨a, hi, subset_closure rfl⟩⟩)
    intro L hl hlc
    by_contra hinf
    let J := {n | (L ∩ D n).Nonempty}
    have : Infinite J := infinite_coe_iff.mpr hinf
    let e := Infinite.natEmbedding J
    let r (k : ℕ) := (e k).val
    have hr : Injective r := Subtype.val_injective.comp e.injective
    have pick (k : ℕ) : ∃ (z : L) (a : X), a ∈ A (r k) ∧
        z.val ∈ closure ({a} : Set X) := by
      obtain ⟨z, hz, hzd⟩ := (e k).property
      obtain ⟨a, ha, hc⟩ := mem_iUnion₂.mp hzd
      exact ⟨⟨z, hz⟩, a, hb _ ha, hc⟩
    choose u a ha' hu' using pick
    choose d hd using fun n ↦ mem_closure_iff.mp (ha n) univ isOpen_univ (mem_univ x)
    have : CompactSpace L := isCompact_iff_compactSpace.mp hlc
    obtain ⟨z, hz⟩ := rich_of_sequence continuous_subtypeVal d (fun n ↦ (hd n).2) u r hr a ha' hu'
    exact hn ⟨z.val, hl z.property, hz⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hx.resolve_left (not_not.mpr hxu))
  obtain ⟨a, ha, hc⟩ := mem_iUnion₂.mp hn
  exact h ⟨n, a, hb _ ha, hc⟩

/-- Countable fan tightness implies countable strong fan tightness in a
compactly generated space. -/
theorem strong_of_compactlyGenerated [CompactlyGeneratedSpace X] (hf : FanTightness .fin X) :
    FanTightness .one X := by
  refine strong_of_local_test hf fun U D hu hd h ↦ CompactlyGeneratedSpace.isClosed'
    fun K _ _ _ f hf ↦ isClosed_of_closure_subset fun t ht ↦ ?_
  by_cases htu : f t ∈ U
  · obtain ⟨L, hn, hc, hl⟩ := exists_mem_nhds_isClosed_subset
      ((hu.preimage hf).mem_nhds htu)
    let I := {n | (f '' L ∩ D n).Nonempty}
    have hfin : I.Finite := h _ (image_subset_iff.mpr hl) (hc.isCompact.image hf)
    have hcl : IsClosed (⋃ i ∈ I, D i) := hfin.isClosed_biUnion fun i _ ↦ hd i
    have hft : f t ∈ ⋃ i ∈ I, D i := by
      have hm : t ∈ closure (f ⁻¹' (Uᶜ ∪ ⋃ n, D n) ∩ L) :=
        ((mem_closure_iff_frequently.mp ht).and_eventually
          (show ∀ᶠ z in 𝓝 t, z ∈ L from hn)).mem_closure
      refine closure_minimal ?_ (hcl.preimage hf) hm
      rintro z ⟨hz, hzl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (Or.resolve_left hz (not_not.mpr (hl hzl)))
      exact mem_iUnion₂.mpr ⟨i, ⟨f z, mem_image_of_mem f hzl, hi⟩, hi⟩
    exact Or.inr (iUnion₂_subset_iUnion _ _ hft)
  exact Or.inl htu

/-- Countable fan tightness implies countable strong fan tightness in a
compactly coherent KC space. -/
theorem strong_of_compactlyCoherent [CompactlyCoherentSpace X] [KCSpace X]
    (hf : FanTightness .fin X) : FanTightness .one X := by
  classical
  refine strong_of_local_test hf fun U D hu hd h ↦
    (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_
  have hcomp : IsCompact (K ∩ (Uᶜ ∪ ⋃ n, D n)) := by
    refine isCompact_of_finite_subcover fun V hv hcov ↦ ?_
    obtain ⟨F, hF⟩ := (hk.inter_right hu.isClosed_compl).elim_finite_subcover V hv
      (fun _ hx ↦ hcov ⟨hx.1, Or.inl hx.2⟩)
    let L := K ∩ (⋃ i ∈ F, V i)ᶜ
    have hl : IsCompact L :=
      hk.inter_right (isOpen_biUnion fun i _ ↦ hv i).isClosed_compl
    have hlu : L ⊆ U := fun _ hx ↦ by_contra fun hn ↦ hx.2 (hF ⟨hx.1, hn⟩)
    let I := {n | (L ∩ D n).Nonempty}
    have hc : IsClosed (⋃ i ∈ I, D i) := (h L hlu hl).isClosed_biUnion fun i _ ↦ hd i
    obtain ⟨G, hG⟩ := (hl.inter_right hc).elim_finite_subcover V hv
      (fun _ hx ↦ hcov ⟨hx.1.1, Or.inr (iUnion₂_subset_iUnion _ _ hx.2)⟩)
    refine ⟨F ∪ G, fun x hx ↦ ?_⟩
    by_cases hm : x ∈ ⋃ i ∈ F, V i
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hxi⟩
    have hxl : x ∈ L := ⟨hx.1, hm⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hx.2.resolve_left (not_not.mpr (hlu hxl)))
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hG ⟨hxl, mem_iUnion₂.mpr ⟨n, ⟨x, hxl, hn⟩, hn⟩⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hxi⟩
  simpa using (KCSpace.isClosed_of_isCompact _ hcomp).preimage
    (continuous_subtypeVal (p := (· ∈ K)))

end TopologyByExample.FanTightness
