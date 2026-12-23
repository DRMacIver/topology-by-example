/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GroupableSubcovers
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Basic.Denumerable
import Mathlib.Topology.MetricSpace.Polish

/-!
# Grouping ω-covers of compact-valued images of Baire space

A space is `CompactlyAnalytic` if it is covered by compact sets `K f`, indexed by the points `f`
of Baire space, such that each open set containing `K f` contains `K g` for all `g` close to `f`.
Polish spaces and σ-compact spaces have this property, and it passes to products and to
continuous images. We show that every ω-cover of such a space has a groupable ω-subcover. The
proof follows the one for Polish spaces in `TopologyByExample.Theorems.PairAlphaGroupable`, with
compactness of `K f` in place of continuity.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A space covered by an upper semicontinuous family of compact sets indexed by Baire space. -/
@[expose] def CompactlyAnalytic (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ K : (ℕ → ℕ) → Set X, (∀ f, IsCompact (K f)) ∧
    (∀ f U, IsOpen U → K f ⊆ U → ∀ᶠ g in 𝓝 f, K g ⊆ U) ∧ ∀ x, ∃ f, x ∈ K f

namespace CompactlyAnalytic

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous image of Baire space. -/
theorem of_surjective {g : (ℕ → ℕ) → X} (hg : Continuous g) (hs : Function.Surjective g) :
    CompactlyAnalytic X := by
  refine ⟨fun f ↦ {g f}, fun _ ↦ isCompact_singleton, fun f U hu hf ↦ ?_, fun x ↦ ?_⟩
  · filter_upwards [hg.continuousAt.preimage_mem_nhds (hu.mem_nhds (singleton_subset_iff.mp hf))]
      with a ha using singleton_subset_iff.mpr ha
  · obtain ⟨f, rfl⟩ := hs x
    exact ⟨f, rfl⟩

/-- A separable completely metrizable space. -/
theorem of_polish (h : SeparableSpace X ∧ IsCompletelyMetrizableSpace X) :
    CompactlyAnalytic X := by
  obtain ⟨_, _⟩ := h
  cases isEmpty_or_nonempty X
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, fun _ _ _ _ ↦ .of_forall fun _ ↦ empty_subset _,
      isEmptyElim⟩
  obtain ⟨g, hg, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective X
  exact of_surjective hg hs

/-- A σ-compact space. -/
theorem of_sigmaCompact [SigmaCompactSpace X] : CompactlyAnalytic X := by
  refine ⟨fun f ↦ compactCovering X (f 0), fun _ ↦ isCompact_compactCovering X _,
    fun f U _ hf ↦ ?_, fun x ↦ ?_⟩
  · filter_upwards [(continuous_apply 0).continuousAt.preimage_mem_nhds
      ((isOpen_discrete {f 0}).mem_nhds rfl)] with g hg
    rw [show g 0 = f 0 from hg]
    exact hf
  · obtain ⟨n, hn⟩ := exists_mem_compactCovering x
    exact ⟨fun _ ↦ n, hn⟩

/-- The property passes to continuous images. -/
theorem image (h : CompactlyAnalytic X) {p : X → Y} (hp : Continuous p)
    (hs : Function.Surjective p) : CompactlyAnalytic Y := by
  obtain ⟨K, hk, hu, hc⟩ := h
  refine ⟨fun f ↦ p '' K f, fun f ↦ (hk f).image hp, fun f U ho hf ↦ ?_, fun y ↦ ?_⟩
  · filter_upwards [hu f _ (ho.preimage hp) (image_subset_iff.mp hf)] with g hg
    exact image_subset_iff.mpr hg
  · obtain ⟨x, rfl⟩ := hs y
    obtain ⟨f, hf⟩ := hc x
    exact ⟨f, mem_image_of_mem p hf⟩

/-- The property passes to finite products. -/
theorem prod (h : CompactlyAnalytic X) (h' : CompactlyAnalytic Y) :
    CompactlyAnalytic (X × Y) := by
  obtain ⟨K, hk, hu, hc⟩ := h
  obtain ⟨L, hl, hv, hd⟩ := h'
  refine ⟨fun f ↦ K (fun n ↦ f (2 * n)) ×ˢ L (fun n ↦ f (2 * n + 1)), fun f ↦
    (hk _).prod (hl _), fun f W ho hf ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨U, V, hU, hV, hKU, hLV, hs⟩ := generalized_tube_lemma (hk _) (hl _) ho hf
    have h₁ : Continuous fun (f : ℕ → ℕ) n ↦ f (2 * n) :=
      continuous_pi fun n ↦ continuous_apply _
    have h₂ : Continuous fun (f : ℕ → ℕ) n ↦ f (2 * n + 1) :=
      continuous_pi fun n ↦ continuous_apply _
    filter_upwards [h₁.continuousAt.eventually (hu _ U hU hKU),
      h₂.continuousAt.eventually (hv _ V hV hLV)] with g hg hg'
    exact (prod_mono hg hg').trans hs
  · obtain ⟨f, hf⟩ := hc x.1
    obtain ⟨g, hg⟩ := hd x.2
    refine ⟨fun n ↦ if n % 2 = 0 then f (n / 2) else g (n / 2), ?_, ?_⟩
    · convert hf using 2
      ext n
      simp
    · convert hg using 2
      ext n
      simp [Nat.add_mod, show (2 * n + 1) / 2 = n by omega]

/-- The property passes to countable disjoint sums. -/
theorem sigma {Z : ℕ → Type*} [∀ n, TopologicalSpace (Z n)]
    (h : ∀ n, CompactlyAnalytic (Z n)) : CompactlyAnalytic (Σ n, Z n) := by
  choose K hk hu hc using h
  refine ⟨fun f ↦ Sigma.mk (f 0) '' K (f 0) fun n ↦ f (n + 1), fun f ↦
    (hk _ _).image continuous_sigmaMk, fun f W ho hf ↦ ?_, fun ⟨n, x⟩ ↦ ?_⟩
  · have hs : Continuous fun (f : ℕ → ℕ) n ↦ f (n + 1) :=
      continuous_pi fun n ↦ continuous_apply _
    filter_upwards [hs.continuousAt.eventually (hu (f 0) _ _ (ho.preimage continuous_sigmaMk)
        (image_subset_iff.mp hf)), (continuous_apply 0).continuousAt.preimage_mem_nhds
      ((isOpen_discrete {f 0}).mem_nhds rfl)] with g hg hg'
    rw [show g 0 = f 0 from hg']
    exact image_subset_iff.mpr hg
  · obtain ⟨f, hf⟩ := hc n x
    exact ⟨fun i ↦ Nat.casesOn i n f, mem_image_of_mem _ hf⟩

/-- The property passes to disjoint sums. -/
theorem sum (h : CompactlyAnalytic X) (h' : CompactlyAnalytic Y) : CompactlyAnalytic (X ⊕ Y) := by
  obtain ⟨K, hk, hu, hc⟩ := h
  obtain ⟨L, hl, hv, hd⟩ := h'
  have hs : Continuous fun (f : ℕ → ℕ) n ↦ f (n + 1) :=
    continuous_pi fun n ↦ continuous_apply _
  refine ⟨fun f ↦ if f 0 = 0 then Sum.inl '' K (fun n ↦ f (n + 1)) else
    Sum.inr '' L (fun n ↦ f (n + 1)), fun f ↦ ?_, fun f W ho hf ↦ ?_, ?_⟩
  · dsimp only
    split_ifs
    exacts [(hk _).image continuous_inl, (hl _).image continuous_inr]
  · have h0 : ∀ᶠ g : ℕ → ℕ in 𝓝 f, g 0 = f 0 :=
      (continuous_apply 0).continuousAt.preimage_mem_nhds ((isOpen_discrete {f 0}).mem_nhds rfl)
    dsimp only at hf
    split_ifs at hf with hz
    · filter_upwards [h0, hs.continuousAt.eventually (hu _ _ (ho.preimage continuous_inl)
        (image_subset_iff.mp hf))] with g hg hg'
      rw [ite_eq_left (hg.trans hz)]
      exact image_subset_iff.mpr hg'
    · filter_upwards [h0, hs.continuousAt.eventually (hv _ _ (ho.preimage continuous_inr)
        (image_subset_iff.mp hf))] with g hg hg'
      rw [ite_eq_right (hg.symm ▸ hz)]
      exact image_subset_iff.mpr hg'
  · rintro (x | y)
    · obtain ⟨f, hf⟩ := hc x
      exact ⟨fun i ↦ Nat.casesOn i 0 f, mem_image_of_mem _ hf⟩
    · obtain ⟨f, hf⟩ := hd y
      exact ⟨fun i ↦ Nat.casesOn i 1 f, mem_image_of_mem _ hf⟩

/-- The property passes to finite powers. -/
theorem pow (h : CompactlyAnalytic X) (n : ℕ) : CompactlyAnalytic (Fin n → X) := by
  induction n with
  | zero => exact of_sigmaCompact
  | succ n ih =>
    refine (h.prod ih).image (p := fun x ↦ Fin.cons x.1 x.2) ?_ fun x ↦
      ⟨(x 0, Fin.tail x), Fin.cons_self_tail x⟩
    refine continuous_pi fun i ↦ ?_
    cases i using Fin.cases with
    | zero => simpa using continuous_fst
    | succ i => simpa using (continuous_apply i).comp' continuous_snd

/-- The property passes to closed subspaces. -/
theorem of_isClosedEmbedding (h : CompactlyAnalytic Y) {i : X → Y} (hi : IsClosedEmbedding i) :
    CompactlyAnalytic X := by
  obtain ⟨K, hk, hu, hc⟩ := h
  refine ⟨fun f ↦ i ⁻¹' K f, fun f ↦ hi.isCompact_preimage (hk f), fun f U ho hf ↦ ?_,
    fun x ↦ hc (i x)⟩
  have hs : K f ⊆ (i '' Uᶜ)ᶜ := by
    rintro _ hy ⟨x, hx, rfl⟩
    exact hx (hf hy)
  filter_upwards [hu f _ (hi.isClosedMap _ ho.isClosed_compl).isOpen_compl hs] with g hg x hx
  exact not_not.mp fun hn ↦ hg hx (mem_image_of_mem i hn)

/-- The property is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : CompactlyAnalytic X ↔ CompactlyAnalytic Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective,
    fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

/-- A nonempty product has the property exactly when both factors do. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    CompactlyAnalytic (X × Y) ↔ CompactlyAnalytic X ∧ CompactlyAnalytic Y :=
  ⟨fun h ↦ ⟨h.image continuous_fst Prod.fst_surjective,
    h.image continuous_snd Prod.snd_surjective⟩, fun h ↦ h.1.prod h.2⟩

/-- A disjoint sum has the property exactly when both summands do. -/
theorem sum_iff : CompactlyAnalytic (X ⊕ Y) ↔ CompactlyAnalytic X ∧ CompactlyAnalytic Y :=
  ⟨fun h ↦ ⟨h.of_isClosedEmbedding .inl, h.of_isClosedEmbedding .inr⟩, fun h ↦ h.1.sum h.2⟩

/-- Such a space is Lindelöf. -/
theorem lindelofSpace (h : CompactlyAnalytic X) : LindelofSpace X := by
  classical
  obtain ⟨K, hk, hu, hc⟩ := h
  refine ⟨isLindelof_of_countable_subcover fun U ho hU ↦ ?_⟩
  choose t ht using fun f ↦ (hk f).elim_finite_subcover U ho
    ((subset_univ (K f)).trans hU)
  obtain ⟨s, hs, hs'⟩ := TopologicalSpace.countable_cover_nhds (fun f ↦
    hu f _ (isOpen_biUnion fun i _ ↦ ho i) (ht f))
  refine ⟨⋃ f ∈ s, {i | i ∈ t f},
    hs.biUnion fun f _ ↦ (t f).countable_toSet, fun x _ ↦ ?_⟩
  obtain ⟨g, hg⟩ := hc x
  obtain ⟨f, hf, hgf⟩ := mem_iUnion₂.mp (hs'.symm ▸ mem_univ g)
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hgf hg)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨f, hf, hi⟩, hx⟩

end CompactlyAnalytic

namespace SelectionPrinciples.OmegaChooseGroupable

open CoverGames

variable {Z : Type*} {T : ℕ → Set Z} {A : Set Z}

private def Bounded (T : ℕ → Set Z) (A : Set Z) : Prop :=
  ∃ f : ℕ → ℕ, ∀ x ∈ A, ∀ᶠ n in atTop, ∃ i ∈ Icc n (f n), x ∈ T i

private theorem bounded_of_countable {S : ℕ → Set Z} (h : ∀ i, Bounded T (S i))
    (ha : ∀ x ∈ A, ∃ i, x ∈ S i) : Bounded T A := by
  choose f hf using h
  refine ⟨fun n ↦ (Finset.Iic n).sup (fun i ↦ f i n), fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := ha x hx
  filter_upwards [hf i x hi, eventually_ge_atTop i] with n hn hni
  obtain ⟨j, ⟨hj, hj'⟩, hm⟩ := hn
  exact ⟨j, ⟨hj, hj'.trans (Finset.le_sup (f := fun i ↦ f i n) (Finset.mem_Iic.mpr hni))⟩, hm⟩

private def misses (T : ℕ → Set Z) (A : Set Z) (k m : ℕ) :=
  {x ∈ A | ∀ i ∈ Icc k m, x ∉ T i}

private theorem threshold (h : ¬Bounded T A) (l : ℕ) :
    ∃ k ≥ l, ∀ m, ¬Bounded T (misses T A k m) := by
  classical
  by_contra! he
  choose m hm using fun n ↦ he (max l n) (le_max_left _ _)
  obtain ⟨f, hf⟩ := bounded_of_countable hm
    (A := ⋃ n, misses T A (max l n) (m n)) (fun _ hx ↦ mem_iUnion.mp hx)
  apply h
  refine ⟨fun n ↦ max (m n) (f n), fun x hx ↦ ?_⟩
  by_cases hx' : x ∈ ⋃ n, misses T A (max l n) (m n)
  · filter_upwards [hf x hx'] with n hn
    obtain ⟨i, ⟨hi, hi'⟩, hm⟩ := hn
    exact ⟨i, ⟨hi, hi'.trans (le_max_right _ _)⟩, hm⟩
  filter_upwards with n
  by_contra! hn
  exact hx' (mem_iUnion.mpr ⟨n, hx, fun i hi ↦
    hn i ⟨(le_max_right _ _).trans hi.1, hi.2.trans (le_max_left _ _)⟩⟩)

private abbrev tests (T : ℕ → Set Z) (i : ℕ) : Set ((ℕ → ℕ) × Z) := Prod.snd ⁻¹' T i

private structure Region (T : ℕ → Set Z) (E : Set ((ℕ → ℕ) × Z)) where
  set : Set ((ℕ → ℕ) × Z)
  sub : set ⊆ E
  cut : ℕ
  large : ¬Bounded (tests T) set
  avoid : ∀ m, ¬Bounded (tests T) (misses (tests T) set cut m)

variable {E : Set ((ℕ → ℕ) × Z)}

private def Refines (n m : ℕ) (a b : Region T E) : Prop :=
  m < b.cut ∧ b.set ⊆ misses (tests T) a.set a.cut m ∧ ∃ j, ∀ x ∈ b.set, x.1 n = j

private theorem refine_region (n m : ℕ) (a : Region T E) : ∃ b, Refines n m a b := by
  classical
  let S j := {x ∈ misses (tests T) a.set a.cut m | x.1 n = j}
  have : ∃ j, ¬Bounded (tests T) (S j) := by
    by_contra! he
    exact a.avoid m (bounded_of_countable he (fun x hx ↦ ⟨x.1 n, hx, rfl⟩))
  obtain ⟨j, hj⟩ := this
  obtain ⟨k, hk, hf⟩ := threshold hj (m + 1)
  exact ⟨⟨S j, fun _ hx ↦ a.sub hx.1.1, k, hj, hf⟩, hk, fun _ hx ↦ hx.1, j, fun _ hx ↦ hx.2⟩

variable [TopologicalSpace Z] {K : (ℕ → ℕ) → Set Z}

private theorem exists_cluster {C : Set Z} (hc : IsCompact C) {z : ℕ → Z}
    (h : ∀ U, IsOpen U → C ⊆ U → ∀ᶠ j in atTop, z j ∈ U) : ∃ x, MapClusterPt x atTop z := by
  by_contra! hn
  have hd (x : Z) : ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ᶠ j in atTop, z j ∉ U := by
    have := hn x
    rw [mapClusterPt_iff_frequently] at this
    push Not at this
    obtain ⟨s, hs, hf⟩ := this
    obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hs
    exact ⟨U, ho, hx, hf.mono fun _ hj hu ↦ hj (hU hu)⟩
  choose U ho hx hU using hd
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U ho fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩
  obtain ⟨j, hj, hj'⟩ := ((h _ (isOpen_biUnion fun i _ ↦ ho i) ht).and
    ((eventually_all_finset t).mpr fun i _ ↦ hU i)).exists
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp hj
  exact hj' i hi hz

private theorem limit_point (hk : ∀ f, IsCompact (K f))
    (hu : ∀ f U, IsOpen U → K f ⊆ U → ∀ᶠ g in 𝓝 f, K g ⊆ U)
    (a : ℕ → Region T {p | p.2 ∈ K p.1}) (m : ℕ → ℕ)
    (h : ∀ n, Refines n (m n) (a n) (a (n + 1))) :
    ∃ x, ∀ n, x ∈ closure (Prod.snd '' (a (n + 1)).set) := by
  have hmono : Antitone (fun n ↦ (a n).set) :=
    antitone_nat_of_succ_le fun n _ hx ↦ ((h n).2.1 hx).1
  have hne (n : ℕ) : (a n).set.Nonempty := by
    by_contra hn
    exact (a n).large ⟨id, fun x hx ↦ (hn ⟨x, hx⟩).elim⟩
  choose x hx using hne
  choose y hy using fun n ↦ (h n).2.2
  have ht : Tendsto (fun n ↦ (x n).1) atTop (𝓝 y) := by
    refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop (n + 1)] with j hj
    exact (hy n (x j) (hmono hj (hx j))).symm
  obtain ⟨z, hz⟩ := exists_cluster (hk y) (z := fun n ↦ (x n).2) fun U ho hU ↦
    (ht.eventually (hu y U ho hU)).mono fun n hn ↦ hn ((a n).sub (hx n))
  refine ⟨z, fun n ↦ mem_closure_iff_nhds.mpr fun V hV ↦ ?_⟩
  obtain ⟨j, hj, hj'⟩ := ((mapClusterPt_iff_frequently.mp hz V hV).and_eventually
    (eventually_ge_atTop (n + 1))).exists
  exact ⟨_, hj, mem_image_of_mem _ (hmono hj' (hx j))⟩

private theorem bounded_of_pairs (hZ : CompactlyAnalytic Z) (ho : ∀ i, IsOpen (T i))
    (h : ∀ x y : Z, ∀ k, ∃ i ≥ k, x ∈ T i ∧ y ∈ T i) : Bounded T univ := by
  classical
  obtain ⟨K, hK, hu, hc⟩ := hZ
  by_contra hb
  have he : ¬Bounded (tests T) {p : (ℕ → ℕ) × Z | p.2 ∈ K p.1} := by
    rintro ⟨f, hf⟩
    refine hb ⟨f, fun z _ ↦ ?_⟩
    obtain ⟨g, hg⟩ := hc z
    exact hf (g, z) hg
  obtain ⟨k, -, hk⟩ := threshold he 0
  let R := Region T {p : (ℕ → ℕ) × Z | p.2 ∈ K p.1}
  let r : R := ⟨_, Subset.rfl, k, he, hk⟩
  choose step hs using fun (n : ℕ) (p : R × R) ↦
    show ∃ q : R × R,
      Refines n p.2.cut p.1 q.1 ∧ Refines n q.1.cut p.2 q.2 from by
        obtain ⟨a, ha⟩ := refine_region n p.2.cut p.1
        obtain ⟨b, hb⟩ := refine_region n a.cut p.2
        exact ⟨(a, b), ha, hb⟩
  let s : ℕ → R × R := Nat.rec (r, r) step
  let a n := (s n).1
  let b n := (s n).2
  have ha (n) : Refines n (b n).cut (a n) (a (n + 1)) := (hs n (s n)).1
  have hb (n) : Refines n (a (n + 1)).cut (b n) (b (n + 1)) := (hs n (s n)).2
  have hm : StrictMono (fun n ↦ (a n).cut) := by
    refine strictMono_nat_of_lt_succ fun n ↦ lt_of_le_of_lt ?_ (ha n).1
    cases n with
    | zero => exact le_rfl
    | succ n => exact (hb n).1.le
  obtain ⟨x, hx⟩ := limit_point hK hu a _ ha
  obtain ⟨y, hy⟩ := limit_point hK hu b _ hb
  obtain ⟨i, hi, hxi, hyi⟩ := h x y (a 0).cut
  obtain ⟨n, -, hn, hn'⟩ := hm.tendsto_atTop.exists_le_lt_succ (a := 0) hi
  rcases le_total i (b n).cut with hle | hle
  · obtain ⟨_, hz, ⟨z, hz', rfl⟩⟩ := mem_closure_iff.mp (hx n) (T i) (ho i) hxi
    exact ((ha n).2.1 hz').2 i ⟨hn, hle⟩ hz
  obtain ⟨_, hz, ⟨z, hz', rfl⟩⟩ := mem_closure_iff.mp (hy n) (T i) (ho i) hyi
  exact ((hb n).2.1 hz').2 i ⟨hle, hn'.le⟩ hz

variable {X : Type*} [TopologicalSpace X]

private theorem bounded_cover (h : CompactlyAnalytic X) (u : ℕ → Set X)
    (hu : range u ∈ omegaCovers X) :
    ∃ f : ℕ → ℕ, ∀ s : Finset X, ∀ᶠ n in atTop, ∃ i ∈ Icc n (f n), (s : Set X) ⊆ u i := by
  classical
  let Y := Σ k : ℕ, Fin k → X
  let D (i : ℕ) := {a : Y | ∀ j, a.2 j ∈ u i}
  have hd (i) : IsOpen (D i) := by
    refine isOpen_sigma_iff.mpr fun k ↦ ?_
    change IsOpen {a : Fin k → X | ∀ j, a j ∈ u i}
    simp only [Set.ofPred_forall]
    exact isOpen_iInter_of_finite fun j ↦
      (hu.1.isOpen (u i) (mem_range_self i)).preimage (continuous_apply j)
  have hp (x y : Y) (k : ℕ) :
      ∃ i ≥ k, x ∈ D i ∧ y ∈ D i := by
    let s := (Finset.univ.image x.2) ∪ (Finset.univ.image y.2)
    obtain ⟨v, ⟨⟨i, rfl⟩, hi⟩, hv⟩ :=
      hu.2.finite_subset_avoid s ((finite_Iio k).image u)
    exact ⟨i, le_of_not_gt (fun he ↦ hi (mem_image_of_mem u he)),
      fun j ↦ hv (Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ j))),
      fun j ↦ hv (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ j)))⟩
  obtain ⟨f, hf⟩ := bounded_of_pairs (.sigma fun k ↦ h.pow k) hd hp
  refine ⟨f, fun s ↦ ?_⟩
  let t : Y := ⟨s.card, fun j ↦ (s.equivFin.symm j).val⟩
  filter_upwards [hf t (mem_univ _)] with n hn
  obtain ⟨i, hi, hxi⟩ := hn
  refine ⟨i, hi, fun a ha ↦ ?_⟩
  simpa only [t, Equiv.symm_apply_apply] using hxi (s.equivFin ⟨a, ha⟩)

/-- A space covered by an upper semicontinuous family of compact sets indexed by Baire space
has groupable ω-subcovers. -/
theorem of_compactlyAnalytic (h : CompactlyAnalytic X) :
    OmegaChooseGroupable X := by
  classical
  have hl : CountableSubcover .omega X :=
    countableSubcover_omega_iff_lindelof_fin.mpr fun k ↦ (h.pow k).lindelofSpace
  intro U hu
  have hw : Legal .omega U := by
    refine ⟨hu.1.nonempty, hu.1.isOpen, fun _ ↦ hu.1.not_univ, fun s hs ↦ ?_⟩
    change s.Finite at hs
    simpa only [hs.coe_toFinset] using hu.2.finite_subset hs.toFinset
  obtain ⟨V, hv, hc, hcov⟩ := hl.out U hw
  have hw' : V ∈ omegaCovers X :=
    mem_omegaCovers_of_forall_finset_subset (fun v hm ↦ hu.1.isOpen v (hv hm))
      (fun he ↦ hu.1.not_univ (hv he)) (fun s ↦ hcov s s.finite_toSet)
  have : Infinite V := hw'.2.infinite.to_subtype
  have : Countable V := hc.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ V) := nonempty_equiv_of_countable
  let u (n : ℕ) := (e n).val
  have he : range u = V := by
    refine Subset.antisymm (range_subset_iff.mpr fun i ↦ (e i).property) fun v hm ↦ ?_
    exact ⟨e.symm ⟨v, hm⟩, by simp [u]⟩
  obtain ⟨f, hf⟩ := bounded_cover h u (he.symm ▸ hw')
  let k : ℕ → ℕ := Nat.rec 0 fun _ n ↦ max n (f n) + 1
  have hk (n) : k (n + 1) = max (k n) (f (k n)) + 1 := rfl
  have hm : StrictMono k := strictMono_nat_of_lt_succ fun _ ↦
    Nat.lt_succ_of_le (le_max_left _ _)
  let B (n : ℕ) := u '' Ico (k n) (k (n + 1))
  have hd {i j} (hij : i < j) : Disjoint (B i) (B j) := by
    refine Set.disjoint_left.mpr ?_
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, heq⟩
    have : b = a := e.injective (Subtype.ext heq)
    subst b
    exact ha.2.not_ge ((hm.monotone hij).trans hb.1)
  refine omegaGroupable_of_blocks hu B
    (fun n ↦ ⟨(finite_Ico _ _).image _, ⟨_, mem_image_of_mem u (left_mem_Ico.mpr
      (hm (Nat.lt_succ_self n)))⟩, image_subset_iff.mpr fun i _ ↦ hv (e i).property⟩)
    (fun _ _ h ↦ (lt_or_gt_of_ne h).elim hd (fun e ↦ (hd e).symm)) fun s ↦ ?_
  filter_upwards [hm.tendsto_atTop.eventually (hf s)] with n hn
  obtain ⟨i, ⟨hi, hi'⟩, hsi⟩ := hn
  exact ⟨_, mem_image_of_mem u (show i ∈ Ico (k n) (k (n + 1)) from
    ⟨hi, by rw [hk]; exact Nat.lt_succ_of_le (hi'.trans (le_max_right _ _))⟩), hsi⟩

end SelectionPrinciples.OmegaChooseGroupable

end TopologyByExample
