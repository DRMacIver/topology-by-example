/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SouslinResolution.Labels
import Mathlib.Topology.Separation.Hausdorff
import TopologyByExample.Theorems.SouslinResolution.Step

/-!
# The limit space of a Souslin tree

We carry out the resolutions at all countable stages. The limit is a compact Hausdorff space, and no
countable set of coordinates determines a point. If the tree is a Souslin tree, then the space has
countable tightness.

For suppose that a set `A` is closed under limits of countable subsets, and that `x` is in its
closure but not in `A`. Then for each countable stage some member of `A` agrees with `x` below this
stage. The labels of these members with respect to `x` form an uncountable set of nodes. Hence there
are a node `u` and uncountably many levels such that below each node `t` of the level above `u`
there are labels on cofinally many levels. So `A` meets the cell of `x` that belongs to `t`. The
cells of infinitely many levels accumulate at `x`, so `x` is a limit of a countable subset of `A`, a
contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SouslinResolution

variable {Ω : Type*} [LinearOrder Ω] [WellFoundedLT Ω]

namespace Levels

variable {T : Levels Ω} {F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞}

/-- Each uncountable set of nodes has, above some node `n` of a level `b`, members cofinally below
all nodes of all sufficiently closed levels. -/
@[expose] def IsSouslin (T : Levels Ω) : Prop :=
  ∀ s : Set (Ω × ℕ), ¬ s.Countable → ∃ b n, ∀ e, ∃ g, ∀ c, g ≤ c → b ≤ c → ∀ t, T.res b c t = n →
    ∃ p ∈ s, e < p.1 ∧ p.1 ≤ c ∧ T.res p.1 c t = p.2

/-- **The resolutions at all stages.** -/
theorem exists_isStep_all (T : Levels Ω) (hc : ∀ g : Ω, (Iio g).Countable) :
    ∃ F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞, ∀ g, T.IsStep F g (F g) := by
  refine exists_forall_of_step (fun g F f ↦ T.IsStep F g f) (fun g F F' f h hf ↦ ?_)
    fun g F hF ↦ exists_isStep (hc g) hF
  have hn : nhdsAt F (Iio g) = nhdsAt F' (Iio g) := by
    funext z
    rw [nhdsAt, nhdsAt, stage_congr h]
  exact ⟨⟨hf.congr, fun x z hz ↦ hn ▸ hf.continuousAt x z hz⟩, hf.eq_node, hf.eq_zero,
    fun x b hb n m N O hO ↦ hf.finite x b hb n m N O (hn ▸ hO)⟩

variable (hF : ∀ g, T.IsStep F g (F g))

include hF

theorem compactSpace_univ : @CompactSpace _ (stage F univ) :=
  compactSpace_stage isLowerSet_univ fun d _ ↦ (hF d).toIsResolving

omit hF in
theorem t2Space_univ : @T2Space _ (stage F univ) := by
  let _ := stage F univ
  refine t2_iff_ultrafilter.mpr fun {x y} 𝓕 hx hy ↦ funext fun d ↦ ?_
  exact eqOn_of_le_nhdsAt (F := F) isLowerSet_univ hx hy (mem_univ d)

/-- The map which resolves a point depends only on the earlier values. -/
theorem coord_congr {x y z : Ω → ℕ∞} {d : Ω} (h : EqOn y z (Iic d)) :
    coord F d x y = coord F d x z := by
  have h' : EqOn y z (Iio d) := h.mono Iio_subset_Iic_self
  by_cases hx : EqOn x y (Iio d)
  · rw [coord_of_eqOn hx, coord_of_eqOn (hx.trans h'), h (mem_Iic.mpr le_rfl)]
  · rw [coord_of_not_eqOn hx, coord_of_not_eqOn fun hz ↦ hx (hz.trans h'.symm)]
    have ht := (hF d).continuousAt x y hx
    have hp : pure z ≤ nhdsAt F (Iio d) y := fun O hO ↦
      mem_of_eqOn (IsLowerSet.Iio d) (fun e _ ↦ (hF e).toIsResolving) hO h'
    exact (tendsto_nhds_unique (tendsto_pure_nhds (F d x) z) (ht.mono_left hp)).symm

/-- **No countable set of coordinates determines a point.** -/
theorem exists_ne_forall_coord_eq [NoMaxOrder Ω] (hb : ∀ s : Set Ω, s.Countable → BddAbove s)
    {J : Set (Ω × (Ω → ℕ∞))} (hJ : J.Countable) (r : Ω → ℕ∞) :
    ∃ r', r' ≠ r ∧ ∀ p ∈ J, coord F p.1 p.2 r' = coord F p.1 p.2 r := by
  classical
  obtain ⟨b, hb⟩ := hb _ (hJ.image Prod.fst)
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨m, hm⟩ := _root_.exists_ne (r c)
  refine ⟨Function.update r c m, fun h ↦ hm ?_, fun p hp ↦ coord_congr hF fun e he ↦ ?_⟩
  · rw [← h, Function.update_self]
  · exact Function.update_of_ne
      (((mem_Iic.mp he).trans (hb (mem_image_of_mem _ hp))).trans_lt hc).ne _ _

/-- A sequence which converges to `x` at a countable stage has a limit which agrees with `x` at this
stage. -/
private theorem exists_limit {c : Ω} (hc : (Iio c).Countable) (x : Ω → ℕ∞)
    {A : Set (Ω → ℕ∞)} {P : (Ω → ℕ∞) → Prop}
    (h : ∀ O ∈ nhdsAt F (Iio c) x, ∃ y ∈ A, y ∈ O ∧ P y) :
    ∃ y : ℕ → Ω → ℕ∞, (∀ k, y k ∈ A ∧ P (y k)) ∧ ∃ a ∈ @closure _ (stage F univ) (range y),
      EqOn x a (Iio c) ∧ ∀ m, (∀ k, coord F c x (y k) = m) → a c = m := by
  have hF' (S : Set Ω) : ∀ d ∈ S, IsResolving F d (F d) := fun d _ ↦ (hF d).toIsResolving
  obtain ⟨O, hanti, -, -, hO, hbase⟩ := exists_antitone_isClopen (IsLowerSet.Iio c) (hF' _) hc x
  choose y hyA hyO hyP using fun k ↦ h (O k) (hO k)
  refine ⟨y, fun k ↦ ⟨hyA k, hyP k⟩, ?_⟩
  let _ := stage F univ
  have := compactSpace_univ hF
  let 𝓕 : Ultrafilter (Ω → ℕ∞) := (hyperfilter ℕ).map y
  obtain ⟨a, -, ha⟩ := isCompact_univ.ultrafilter_le_nhds 𝓕 (by simp)
  have hx : ↑𝓕 ≤ nhdsAt F (Iio c) x := fun U hU ↦ by
    obtain ⟨k, hk⟩ := hbase U hU
    have : ∀ᶠ i in (hyperfilter ℕ : Filter ℕ), k ≤ i :=
      Nat.hyperfilter_le_atTop (eventually_ge_atTop k)
    exact this.mono fun i hi ↦ hk (hanti hi (hyO i))
  have hxa : EqOn x a (Iio c) := eqOn_of_le_nhdsAt (F := F) (IsLowerSet.Iio c) hx
    (le_trans (b := nhdsAt F univ a) ha (nhdsAt_mono (subset_univ _) a))
  refine ⟨a, mem_closure_iff_ultrafilter.mpr ⟨𝓕, ?_, ha⟩, hxa, fun m hm ↦ ?_⟩
  · exact Ultrafilter.mem_map.mpr (univ_mem' fun k ↦ mem_range_self k)
  · have h1 : Tendsto (coord F c x) 𝓕 (𝓝 (coord F c x a)) :=
      (tendsto_coord (F := F) (mem_univ c) x a).mono_left ha
    rw [coord_of_eqOn hxa] at h1
    have h2 : Tendsto (coord F c x) 𝓕 (𝓝 m) := by
      refine tendsto_const_nhds.congr' ?_
      exact (Eventually.of_forall fun k ↦ (hm k).symm :
        ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), m = coord F c x (y k))
    exact tendsto_nhds_unique h1 h2

omit hF in
/-- The levels which are closed under a function are unbounded. -/
theorem exists_closed [NoMaxOrder Ω] (hc : ∀ g : Ω, (Iio g).Countable)
    (hb : ∀ s : Set Ω, s.Countable → BddAbove s) (g : Ω → Ω) (a : Ω) :
    ∃ c, a < c ∧ ∀ e < c, g e < c := by
  have h (a : Ω) : ∃ b, a < b ∧ ∀ e < a, g e < b := by
    obtain ⟨b, hb⟩ := hb _ (((hc a).image g).insert a)
    obtain ⟨b', hb'⟩ := exists_gt b
    exact ⟨b', (hb (mem_insert _ _)).trans_lt hb',
      fun e he ↦ (hb (mem_insert_of_mem _ (mem_image_of_mem _ he))).trans_lt hb'⟩
  choose u hu1 hu2 using h
  let s (n : ℕ) : Ω := u^[n] a
  have hs (n : ℕ) : s (n + 1) = u (s n) := Function.iterate_succ_apply' _ _ _
  have hne : {y | ∀ n, s n ≤ y}.Nonempty := by
    obtain ⟨b, hb⟩ := hb _ (countable_range s)
    exact ⟨b, fun n ↦ hb (mem_range_self n)⟩
  let c := wellFounded_lt.min _ hne
  have hle : ∀ n, s n ≤ c := wellFounded_lt.min_mem _ hne
  have hlt (n : ℕ) : s n < c := (hu1 (s n)).trans_le (hs n ▸ hle (n + 1))
  refine ⟨c, hlt 0, fun e he ↦ ?_⟩
  obtain ⟨n, hn⟩ : ∃ n, e < s n := by
    by_contra! hn
    exact wellFounded_lt.not_lt_min {y | ∀ n, s n ≤ y} hn he
  exact (hu2 (s n) e hn).trans (hs n ▸ hlt (n + 1))

/-- **The limit space of a Souslin tree has countable tightness.** -/
theorem countablyTightSpace_univ [NoMaxOrder Ω] [Nonempty Ω] (hc : ∀ g : Ω, (Iio g).Countable)
    (hb : ∀ s : Set Ω, s.Countable → BddAbove s) (hT : T.IsSouslin) :
    @CountablyTightSpace _ (stage F univ) := by
  let _ := stage F univ
  refine ⟨fun A₀ x hx ↦ ?_⟩
  by_contra hno
  let A : Set (Ω → ℕ∞) := {z | ∃ C ⊆ A₀, C.Countable ∧ z ∈ closure C}
  have hA {E : Set (Ω → ℕ∞)} (hE : E ⊆ A) (hEc : E.Countable) : closure E ⊆ A := by
    have hE' : ∀ z : E, ∃ C ⊆ A₀, C.Countable ∧ z.val ∈ closure C := fun z ↦ hE z.property
    choose C h1 h2 h3 using hE'
    have := hEc.to_subtype
    refine fun z hz ↦ ⟨⋃ z, C z, iUnion_subset h1, countable_iUnion h2,
      closure_minimal (fun w hw ↦ ?_) isClosed_closure hz⟩
    exact closure_mono (subset_iUnion C ⟨w, hw⟩) (h3 ⟨w, hw⟩)
  have hAA : A₀ ⊆ A := fun z hz ↦
    ⟨{z}, singleton_subset_iff.mpr hz, countable_singleton z, subset_closure rfl⟩
  have hxA : x ∉ A := hno
  have hrange {y : ℕ → Ω → ℕ∞} (hy : ∀ k, y k ∈ A) : closure (range y) ⊆ A :=
    hA (range_subset_iff.mpr hy) (countable_range y)
  -- members of `A` which agree with `x` on long initial segments
  have hz (c : Ω) : ∃ z ∈ A, EqOn x z (Iio c) := by
    obtain ⟨y, hy, a, ha, hxa, -⟩ := exists_limit hF (hc c) x (A := A) (P := fun _ ↦ True)
      fun O hO ↦ by
        obtain ⟨y, hy1, hy2⟩ := mem_closure_iff_nhds.mp hx O (nhdsAt_mono (subset_univ _) x hO)
        exact ⟨y, hAA hy2, hy1, trivial⟩
    exact ⟨a, hrange (fun k ↦ (hy k).1) ha, hxa⟩
  choose z hzA hz using hz
  have hsplit (c : Ω) : ∃ d, SplitAt x (z c) d := by
    obtain ⟨d, -, hd⟩ := exists_splitAt (S := univ) (x := x) (y := z c) isLowerSet_univ fun h ↦
      hxA (by
        have : x = z c := funext fun a ↦ h (mem_univ a)
        rw [this]
        exact hzA c)
    exact ⟨d, hd⟩
  choose D hD using hsplit
  have hcD (c : Ω) : c ≤ D c := not_lt.mp fun h ↦ (hD c).2 (hz c h)
  let s : Set (Ω × ℕ) := range fun c ↦ (D c, T.label x (D c) (z c (D c)))
  have hs : ¬ s.Countable := fun hs ↦ by
    obtain ⟨b, hb⟩ := hb _ (hs.image Prod.fst)
    obtain ⟨c, hc⟩ := exists_gt b
    exact ((hcD c).trans (hb (mem_image_of_mem _ (mem_range_self c)))).not_gt hc
  obtain ⟨b, n, hbn⟩ := hT s hs
  choose g hg using hbn
  -- `A` meets the cells of the closed levels
  let L : Set Ω := {c | b < c ∧ ∀ e < c, g e < c}
  have hcell (c : Ω) (hcL : c ∈ L) (t : ℕ) (ht : T.res b c t = n) :
      ∃ a ∈ A, a ∈ cell x c (node t) := by
    obtain ⟨e₀, he₀, hF₀⟩ := (hF c).eq_node ⟨b, hcL.1⟩ x t
    obtain ⟨y, hy, a, ha, hxa, hm⟩ := exists_limit hF (hc c) x (A := A)
      (P := fun y ↦ coord F c x y = node t) fun O hO ↦ by
        obtain ⟨e₁, he₁, hO₁⟩ := exists_forall_eqOn_mem (IsLowerSet.Iio c)
          (fun d _ ↦ (hF d).toIsResolving) ⟨b, hcL.1⟩ hO
        have he : max e₀ e₁ < c := max_lt he₀ he₁
        have hg' : max (g (max e₀ e₁)) b < c := max_lt (hcL.2 _ he) hcL.1
        obtain ⟨_, ⟨v, rfl⟩, h1, h2, h3⟩ := hg (max e₀ e₁) (max (g (max e₀ e₁)) b)
          (le_max_left _ _) (le_max_right _ _) (T.res _ c t)
          (by rw [T.res_res _ (le_max_right _ _) (le_of_lt hg'), ht])
        rw [T.res_res _ h2 (le_of_lt hg')] at h3
        have hvc : D v < c := lt_of_le_of_lt h2 hg'
        have hbr : z v ∈ T.branch x c t e₀ :=
          ⟨D v, (le_max_left _ _).trans_lt h1, hvc, hD v, h3.symm⟩
        refine ⟨z v, hzA v, hO₁ _ ((hD v).1.mono
          (Iic_subset_Iio.mpr ((le_max_right _ _).trans_lt h1))), ?_⟩
        rw [coord_of_not_eqOn ((hD v).not_eqOn hvc), hF₀ _ hbr]
    exact ⟨a, hrange (fun k ↦ (hy k).1) ha, hxa, hm _ fun k ↦ (hy k).2⟩
  -- the cells accumulate at `x`
  have hL : L.Infinite := by
    refine infinite_of_not_bddAbove fun ⟨a, ha⟩ ↦ ?_
    obtain ⟨c, h1, h2⟩ := exists_closed hc hb g (max a b)
    exact (ha ⟨(le_max_right _ _).trans_lt h1, h2⟩).not_gt ((le_max_left _ _).trans_lt h1)
  let u := hL.natEmbedding
  have hw (k t : ℕ) : ∃ a ∈ A, T.res b (u k) t = n → a ∈ cell x (u k) (node t) := by
    by_cases ht : T.res b (u k) t = n
    · obtain ⟨a, ha, h⟩ := hcell _ (u k).property t ht
      exact ⟨a, ha, fun _ ↦ h⟩
    · exact ⟨z (u k), hzA _, fun h ↦ (ht h).elim⟩
  choose w hwA hw using hw
  refine hxA (hA (E := range fun p : ℕ × ℕ ↦ w p.1 p.2)
    (range_subset_iff.mpr fun p ↦ hwA _ _) (countable_range _) ?_)
  refine mem_closure_iff_nhds.mpr fun O hO ↦ ?_
  have hfin := finite_cells (F := F) isLowerSet_univ (fun d _ ↦ hF d) x b n 1 hO
  obtain ⟨k, hk⟩ : ∃ k, (u k : Ω) ∉ {d | d ∈ univ ∧ b < d ∧ ¬ ((1 : ℕ) : ℕ∞) ≤
      {t | T.res b d t = n ∧ node t ≠ x d ∧ cell x d (node t) ⊆ O}.encard} := by
    by_contra hall
    exact infinite_univ (hfin.preimage (f := fun k ↦ (u k : Ω))
      (Subtype.val_injective.comp u.injective).injOn |>.subset fun k _ ↦
        not_not.mp fun h ↦ hall ⟨k, h⟩)
  have hk' : ((1 : ℕ) : ℕ∞) ≤ {t | T.res b (u k) t = n ∧ node t ≠ x (u k) ∧
      cell x (u k) (node t) ⊆ O}.encard := by
    by_contra hn
    exact hk ⟨mem_univ _, (u k).property.1, hn⟩
  obtain ⟨t, h1, -, h3⟩ := one_le_encard_iff_nonempty.mp (by simpa using hk')
  exact ⟨w k t, h3 (hw k t h1), (k, t), rfl⟩

end Levels

end TopologyByExample.SouslinResolution
